"""Regression checks for the proof index and the Lean kernel replay driver.

Use 'python -m unittest' for fast checks. To run the additional negative tests
after a build, use 'lake env python ../test_check_lean.py --kernel' in formal/.
All intentionally invalid Lean sources and binaries stay in a temporary folder.
"""

from __future__ import annotations

import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile
import unittest
from unittest.mock import patch

import check_lean as check

KERNEL = "--kernel" in sys.argv


class InventoryTests(unittest.TestCase):
    def setUp(self) -> None:
        # A small synthetic inventory tests only parsing and rejection logic.
        self.paths = {"SymmetryOrder": check.FORMAL / "SymmetryOrder.lean"}
        self.report = "\n".join(
            [
                "MODULE SymmetryOrder",
                "Read 1 project modules, 2 declarations",
                "THEOREM SymmetryOrder SymmetryOrder.exampleProof",
                *(
                    f"Proof links: SymmetryOrder.{check.ENTRY[name]} ({count} required theorems)"
                    for name, count in check.PROOF_LINKS.items()
                ),
                "Separation checks passed: 20 dependency sets",
                "Kernel replay passed: 2 declarations (1 theorem constants)",
                "Transitive axioms: #[Classical.choice, Quot.sound, propext]",
                "AUDIT OK",
            ]
        )

    def test_consistent(self) -> None:
        self.assertEqual(
            check.inventory(self.report, self.paths),
            {"SymmetryOrder.exampleProof": "formal/SymmetryOrder.lean"},
        )

    def test_dependency_paths(self) -> None:
        label = "度规总定理"
        root = f"SymmetryOrder.{check.ENTRY[label]}"
        line = f"PATH {root}\tstep\tlemma"
        owners = {root: "a.lean", "lemma": "b.lean"}
        with patch.dict(check.PROOF_LINKS, {label: 1}, clear=True):
            paths = check.dependency_paths(line, owners)
            self.assertEqual(
                paths[check.ENTRY[label]], [[check.ENTRY[label], "step", "lemma"]]
            )
            with self.assertRaisesRegex(ValueError, "Incomplete proof paths"):
                check.dependency_paths("", owners)
            for damaged in [
                line + "\n" + line,
                line + "\tunknown",
                line + "\tstep\tlemma",
            ]:
                with self.assertRaisesRegex(ValueError, "Invalid proof path"):
                    check.dependency_paths(damaged, owners)

    def test_orphan_source(self) -> None:
        self.paths["SymmetryOrder.Orphan"] = check.FORMAL / "SymmetryOrder/Orphan.lean"
        with self.assertRaisesRegex(ValueError, "Module mismatch"):
            check.inventory(self.report, self.paths)

    def test_corrupted_report(self) -> None:
        for token, change, failure in [
            (
                "MODULE SymmetryOrder",
                "MODULE SymmetryOrder\nMODULE SymmetryOrder",
                "Module mismatch",
            ),
            ("THEOREM SymmetryOrder ", "THEOREM Unrelated ", "Inconsistent theorem"),
            ("THEOREM ", "OMITTED ", "Incomplete kernel"),
            ("passed: 2 declarations", "passed: 1 declarations", "Incomplete kernel"),
            ("propext]", "propext, sorryAx]", "axiom"),
            ("Transitive axioms:", "Deleted:", "axiom"),
            ("Proof links:", "Removed:", "dependency check"),
            ("20 dependency sets", "8 dependency sets", "separation"),
            ("AUDIT OK", "", "Incomplete kernel"),
        ]:
            with self.subTest(token=token):
                self.assertIn(token, self.report)
                with self.assertRaisesRegex(ValueError, failure):
                    check.inventory(self.report.replace(token, change, 1), self.paths)


class IndexTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls) -> None:
        cls.paper = check.PAPER.read_text("utf-8")
        cls.index = (check.ROOT / "PROOFS.md").read_text("utf-8")
        # Fake ownership isolates the cross-reference parser. The production
        # verifier obtains the owners exclusively from the actual .olean files.
        cls.owners = {
            f"{check.PROJECT}.{n}": p for n, p, _ in check.LINK.findall(cls.index)
        }

    def test_source_links(self) -> None:
        _, n = check.proof_index(self.index, self.paper, self.owners)
        self.assertEqual(n, len(self.owners))

    def test_omitted_claims(self) -> None:
        for label in [
            "稀疏尺度守恒",
            "稀疏尺度稳定性",
            "误差常数最优",
            "定理 4",
            "命题 6",
            "式（24）",
            "§6.1 两类反例",
            "引力总定理",
            "三类限制",
            "陀螺总定理",
            "坐标时实现",
            "算符共轭群平均",
        ]:
            with self.subTest(claim=label):
                index = "\n".join(
                    line
                    for line in self.index.splitlines()
                    if not line.startswith(f"| {label} |")
                )
                with self.assertRaisesRegex(ValueError, "Missing paper entries"):
                    check.proof_index(index, self.paper, self.owners)

    def test_incorrect_line(self) -> None:
        index = re.sub(r"#L\d+", "#L1", self.index, count=1)
        with self.assertRaisesRegex(ValueError, "Source line mismatch"):
            check.proof_index(index, self.paper, self.owners)

    def test_missing_theorem(self) -> None:
        owners = self.owners.copy()
        del owners["SymmetryOrder.Radial.Operational.from_signal"]
        with self.assertRaisesRegex(ValueError, "Unverified reference"):
            check.proof_index(self.index, self.paper, owners)

    def test_renumbered_paper(self) -> None:
        paper = self.paper.replace(r"\tag{24}", r"\tag{42}")
        with self.assertRaisesRegex(ValueError, "numbering"):
            check.proof_index(self.index, paper, self.owners)


@unittest.skipUnless(KERNEL, "opt in with --kernel under lake env")
class KernelTests(unittest.TestCase):
    def reject(self, source: str, diagnostic: str) -> None:
        # The temporary root overrides only the aggregator, never the checked-in
        # sources or build tree. Run the unmodified Audit.lean on each fixture.
        env = os.environ.copy()
        search = [
            str(Path(p).resolve()) for p in env["LEAN_PATH"].split(os.pathsep) if p
        ]
        with tempfile.TemporaryDirectory(prefix="lean-replay-test-") as tmp:
            folder = Path(tmp)
            env["LEAN_PATH"] = os.pathsep.join([tmp, *search])
            (folder / "lean-toolchain").write_bytes(
                (check.FORMAL / "lean-toolchain").read_bytes()
            )
            (folder / "SymmetryOrder.lean").write_text(source, encoding="utf-8")

            if "import SymmetryOrder." in source:
                # Lean chooses a directory for the entire package at once.
                # Populate that directory beside the shadow aggregator.
                lib = check.FORMAL / ".lake" / "build" / "lib" / "lean"
                for src in (lib / check.PROJECT).rglob("*.olean"):
                    dest = folder / src.relative_to(lib)
                    dest.parent.mkdir(parents=True, exist_ok=True)
                    shutil.copyfile(src, dest)

            def call(*args: str) -> subprocess.CompletedProcess[str]:
                return subprocess.run(
                    ["lean", *args],
                    cwd=tmp,
                    env=env,
                    text=True,
                    encoding="utf-8",
                    stdout=subprocess.PIPE,
                    stderr=subprocess.STDOUT,
                    check=False,
                )

            compiled = call("-o", "SymmetryOrder.olean", "SymmetryOrder.lean")
            self.assertEqual(compiled.returncode, 0, compiled.stdout)
            audited = call(
                "-DwarningAsError=true", "--run", str(check.FORMAL / "Audit.lean")
            )
            self.assertNotEqual(audited.returncode, 0, audited.stdout)
            self.assertIn(diagnostic, audited.stdout)
            self.assertNotIn("AUDIT OK", audited.stdout)

    def test_local_axiom(self) -> None:
        self.reject("axiom fabricated : False\n", "Project axiom fabricated")

    def test_unsafe_definition(self) -> None:
        self.reject("unsafe def hidden : Nat := 1\n", "Uncheckable declaration hidden")

    def test_unproven_lemma_in_project(self) -> None:
        root = (check.FORMAL / "SymmetryOrder.lean").read_text("utf-8")
        self.reject(
            root + "\ntheorem hiddenGap : False := by sorry\n",
            "Unexpected axiom: sorryAx",
        )


if __name__ == "__main__":
    if KERNEL:
        sys.argv.remove("--kernel")
    unittest.main(verbosity=2)
