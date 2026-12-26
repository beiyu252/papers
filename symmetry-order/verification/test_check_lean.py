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
from editions import PROOF_REVISION, compare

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

    def test_application_output(self) -> None:
        rows = [
            f"'ApplicationCheck.{name}' depends on axioms: [propext, Classical.choice, Quot.sound]"
            for name in check.APPLICATIONS
        ]
        record = "\n".join(rows)
        check.application_report(record)
        for broken in [
            "\n".join(rows[:-1]),
            record + "\n" + rows[0],
            record.replace("fixed_report", "changed"),
            record.replace("Quot.sound", "Quot.sound, sorryAx", 1),
            record.replace("Classical.choice", "fabricated", 1),
        ]:
            with self.subTest(broken=broken):
                with self.assertRaisesRegex(ValueError, "application"):
                    check.application_report(broken)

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


class EditionTests(unittest.TestCase):
    """Independent mutations for formulas, references and numerical tables."""

    @classmethod
    def setUpClass(cls) -> None:
        def read(path: str) -> str:
            return (check.ROOT / path).read_text("utf-8")

        cls.zh = read("../paper.md")
        cls.en = read("../paper.en.md")
        cls.idx = read("PROOFS.md")
        cls.eng = read("PROOFS.en.md")
        cls.typ = read("../paper.typ"), read("../paper.en.typ")

    def compare(self, en=None, eng=None, typ=None):
        return compare(
            self.zh,
            self.en if en is None else en,
            self.idx,
            self.eng if eng is None else eng,
            self.typ if typ is None else typ,
        )

    def test_full_editions(self) -> None:
        stats = self.compare()
        self.assertEqual((stats.rows, stats.citations, stats.sources), (131, 114, 99))
        self.assertEqual((stats.displays, stats.inline), (103, 827))

    def test_formula_drift(self) -> None:
        # Exercise display and inline math separately without touching the labels.
        for old, new in [
            (r"\lim_{s\to\infty} C_G", r"\lim_{s\to\infty} 2C_G"),
            (r"$q^2>2/3$", r"$q^2>1/3$"),
        ]:
            with self.subTest(old=old):
                self.assertIn(old, self.en)
                with self.assertRaisesRegex(
                    ValueError, "Mathematical expressions differ"
                ):
                    self.compare(en=self.en.replace(old, new, 1))

    def test_numbering_and_figure_order(self) -> None:
        for old, new in [
            ("**Theorem 4", "**Theorem 7"),
            (r"\tag{24}", r"\tag{25}"),
            ("figures/closed.svg", "figures/tail.svg"),
        ]:
            with self.subTest(old=old):
                with self.assertRaisesRegex(ValueError, "numbering|figure"):
                    self.compare(en=self.en.replace(old, new, 1))

    def test_changed_physical_value(self) -> None:
        for old, new in [
            ("1.0459589281", "1.0459589282"),
            ("0.1726790658", "0.1726790659"),
        ]:
            with self.subTest(old=old):
                with self.assertRaisesRegex(ValueError, "appendix values"):
                    self.compare(en=self.en.replace(old, new, 1))

    def test_mislinked_proof_table(self) -> None:
        changed = re.sub(r"#L\d+", "#L1", self.eng, count=1)
        with self.assertRaisesRegex(ValueError, "Different proof references"):
            self.compare(eng=changed)
        with self.assertRaisesRegex(ValueError, "English label"):
            self.compare(eng=self.eng.replace("| Eq. (24) |", "| Eq. (42) |", 1))

    def test_proof_revision_and_line(self) -> None:
        for old, new in [
            ("GravitationalEnergy.lean#L58", "GravitationalEnergy.lean#L57"),
            (PROOF_REVISION, "main"),
        ]:
            with self.subTest(old=old):
                with self.assertRaisesRegex(ValueError, "Unindexed or unpinned"):
                    self.compare(en=self.en.replace(old, new, 1))

    def test_printed_lean(self) -> None:
        for token in [
            "law S t₀ h",
            "tendsto_nhds_unique_of_eventuallyEq",
            "def conserved",
        ]:
            with self.subTest(token=token):
                self.assertIn(token, self.en)
                with self.assertRaisesRegex(ValueError, "Lean source extract changed"):
                    self.compare(en=self.en.replace(token, token + " ", 1))
                with self.assertRaisesRegex(ValueError, "Lean source extract changed"):
                    self.compare(
                        typ=(self.typ[0].replace(token, token + " ", 1), self.typ[1])
                    )

    def test_published_counts(self) -> None:
        for number in ["3,992", "3,048", "201 paths", "181 exact"]:
            with self.subTest(number=number):
                self.assertIn(number, self.en)
                with self.assertRaisesRegex(ValueError, "verification counts"):
                    self.compare(en=self.en.replace(number, "999", 1))

    def test_typst_drift(self) -> None:
        for old, new in [
            ('numberedeq("24")', 'numberedeq("42")'),
            ("GravitationalEnergy.lean#L58", "GravitationalEnergy.lean#L57"),
            ("figures/closed.svg", "figures/tail.svg"),
        ]:
            with self.subTest(old=old):
                with self.assertRaisesRegex(ValueError, "Typst"):
                    self.compare(typ=(self.typ[0], self.typ[1].replace(old, new, 1)))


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
