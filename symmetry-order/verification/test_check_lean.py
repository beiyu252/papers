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
from editions import PROOF_REVISION, compare, supplement_counts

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
                "Separation checks passed: 58 dependency sets",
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
            ("58 dependency sets", "8 dependency sets", "separation"),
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
            "D.1 交换实验",
            "D.4 解码球质量",
            "D.5 端点平衡",
            "D.6 伸缩判据",
            "D.7 外层方向",
            "D.7 尺度加速度",
            "D.7 径向界",
            "D.7 切向界",
            "D.7 双向零能量条件",
            "D.7 伸缩端的剖面",
            "D.7 有限质量族",
            "D.7 方向符号",
            "D.7 真空实现",
            "D.10 平直辐射",
            "定理 7",
            "定理 10",
            "定理 13",
            "命题 14",
            "式（34）",
            "式（41）",
            "式（48）",
            "式（51）",
            "式（52）",
            "非球形伸缩律",
            "静态标定检验",
            "同一宇宙反例",
            "完备历史数据",
            "粒子到引力质量",
            "称序预测与引力能量",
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
        self.assertEqual((stats.rows, stats.citations, stats.sources), (235, 256, 238))
        self.assertEqual((stats.displays, stats.inline), (213, 1256))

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
            self.compare(eng=self.eng.replace("| Eq. (24) |", "| Eq. (124) |", 1))

    def test_proof_revision_and_line(self) -> None:
        for old, new in [
            ("GravitationalEnergy.lean#L58", "GravitationalEnergy.lean#L57"),
            (PROOF_REVISION, "main"),
        ]:
            with self.subTest(old=old):
                with self.assertRaisesRegex(ValueError, "Unindexed or unpinned"):
                    self.compare(en=self.en.replace(old, new, 1))

        for line in (348, 294, 265, 114, 196, 227):
            with self.subTest(path=line):
                anchor = f"PATHS.txt#L{line}"
                self.assertIn(anchor, self.en)
                with self.assertRaisesRegex(ValueError, "misdirected dependency"):
                    self.compare(en=self.en.replace(anchor, f"PATHS.txt#L{line - 2}"))
        trace = (check.ROOT / "PATHS.txt").read_text("utf-8")
        from editions import check_run_links

        with self.assertRaisesRegex(ValueError, "Wrong path count"):
            check_run_links(
                self.en,
                trace.replace(
                    "Radial.EinsteinInput.fixed_prediction\n  -> ",
                    "Radial.EinsteinInput.fixed_prediction\n  missing ",
                    1,
                ),
                "Markdown",
            )

    def test_printed_lean(self) -> None:
        for token in [
            "law S t₀ h",
            "tendsto_nhds_unique_of_eventuallyEq",
            "def conserved",
            "theorem predict (h : sameTrials",
            "have hp := predict S t₀",
            "b.tracking e u v h hu hv",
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
        for number in [
            "5,354",
            "3,997",
            "490 paths",
            "181 exact",
            "90 exact",
            "80 exact",
            "86 exact",
        ]:
            with self.subTest(number=number):
                self.assertIn(number, self.en)
                with self.assertRaisesRegex(ValueError, "verification counts"):
                    self.compare(en=self.en.replace(number, "999", 1))

    def test_missing_size_section(self) -> None:
        pieces = self.en.strip().split("\n\n---\n\n")
        self.assertIn("D.6　", pieces[75])
        with self.assertRaisesRegex(ValueError, "85 aligned"):
            self.compare(en="\n\n---\n\n".join(pieces[:75] + pieces[76:]))

    def test_motion_equation(self) -> None:
        for old, new in [
            (r"-pU+jQ", r"-pU-jQ"),
            (r"K_t+H^2", r"K_t-H^2"),
            (r"\dot a_1^2", r"\dot a_1^3"),
        ]:
            with self.subTest(factor=old):
                self.assertIn(old, self.en)
                with self.assertRaisesRegex(ValueError, "Mathematical expressions"):
                    self.compare(en=self.en.replace(old, new, 1))

    def test_null_directions(self) -> None:
        for old, change in [
            (
                r"\mathcal N_r\ge0\ \Longrightarrow\ E_*\le0",
                r"\mathcal N_r\ge0\ \Longrightarrow\ E_*\ge0",
            ),
            (r"\partial_x(mR)", r"\partial_x(m/R)"),
            (r"-6b y^2", r"6b y^2"),
            (r"\frac{3bt}{G}", r"\frac{3b}{G}"),
        ]:
            with self.subTest(factor=old):
                self.assertIn(old, self.en)
                with self.assertRaisesRegex(ValueError, "Mathematical expressions"):
                    self.compare(en=self.en.replace(old, change, 1))

    def test_sign_table(self) -> None:
        for old, new in [
            ("Negative | Positive", "Positive | Negative"),
            ("Identically zero", "Positive, increasing"),
            ("Negative, decreasing", "Negative, increasing"),
        ]:
            with self.subTest(entry=old):
                self.assertIn(old, self.en)
                with self.assertRaisesRegex(ValueError, "Inconsistent signs"):
                    self.compare(en=self.en.replace(old, new, 1))

    def test_moving_witnesses(self) -> None:
        # These consumers check existence independently of the sign implications.
        source = (check.ROOT / "Applications.lean").read_text("utf-8")
        for name in ("moving_zero", "moving_positive"):
            self.assertIn(name, check.APPLICATIONS)
            self.assertIn(f"theorem {name} ", source)
            self.assertIn(f"#print axioms {name}", source)
        for label in ("D.7 双向零能量条件", "D.7 方向符号", "D.7 真空实现"):
            self.assertIn(label, check.PROOF_LINKS)

    def test_size_figure(self) -> None:
        from size_plot import OUTPUT, figure

        self.assertEqual(OUTPUT.read_bytes(), figure().encode("utf-8"))
        with self.assertRaisesRegex(ValueError, "figure"):
            self.compare(
                en=self.en.replace("figures/size.svg", "figures/closed.svg", 1)
            )

    def test_supplement_records(self) -> None:
        for name, expected in [
            ("REVIEW.txt", (11, 90)),
            ("MOVING.txt", (9, 80)),
            ("PREDICTION.txt", (13, 86)),
        ]:
            record = (check.ROOT / name).read_text("utf-8")
            self.assertEqual(supplement_counts(record), expected)
            for damaged in [
                record.replace("  01  ", "  02  ", 1),
                record.replace("PASS:", "FAIL:"),
                record.replace("groups,", "groups, 999", 1),
                record + record,
            ]:
                with self.subTest(name=name):
                    with self.assertRaisesRegex(ValueError, "supplemental counts"):
                        supplement_counts(damaged)

    def test_motion_proof_links(self) -> None:
        for source in [
            "SphericalWork",
            "DilationEnd",
            "DilationExamples",
            "ExpandingExamples",
        ]:
            with self.subTest(source=source):
                self.assertIn(f"{source}.lean#L", self.en)
                damaged = re.sub(
                    rf"{source}\.lean#L\d+", f"{source}.lean#L1", self.en, count=1
                )
                with self.assertRaisesRegex(ValueError, "Unindexed or unpinned"):
                    self.compare(en=damaged)

    def test_cycle_both_editions(self) -> None:
        from editions import check_cycle

        for old, new in [
            ("v(0)=1/32", "v(0)=2/32"),
            (r"v(\pi)=3/32", r"v(\pi)=-3/32"),
            ("1033", "1031"),
            (r"\frac1{256G}", r"\frac1{257G}"),
            ("1/(128G)", "1/(127G)"),
            ("1/(512G)", "1/(516G)"),
        ]:
            for text in (self.zh, self.en):
                with self.subTest(old=old):
                    self.assertIn(old, text)
                    with self.assertRaisesRegex(ValueError, "scalar-cycle values"):
                        check_cycle(text.replace(old, new))

    def test_forecast_and_shape_formulas(self) -> None:
        for old, new in [
            (r"\mathcal D(I_{i,r})", r"\mathcal D(I_{i,t})"),
            (r"U_t^2-U_u^2+Q_u^2-Q_t^2", r"U_t^2-U_u^2-Q_u^2+Q_t^2"),
            (r"R_0^3}{2G}(v_t^2-v_u^2)", r"R_0^2}{2G}(v_t^2-v_u^2)"),
            (r"\mathcal D(I_{t,\xi,s})", r"\mathcal D(I_{0,\xi,s})"),
            (r"m_{\mathrm{act}}-m=4\pi", r"m_{\mathrm{act}}-m=-4\pi"),
        ]:
            with self.subTest(old=old):
                self.assertIn(old, self.en)
                with self.assertRaisesRegex(
                    ValueError, "Mathematical expressions differ"
                ):
                    self.compare(en=self.en.replace(old, new, 1))

    def test_prediction_definitions(self) -> None:
        for old in [r"2[L(A)-B(C,A)]-Q(A)", r"2\tau^2(x-y)^2", r"O_V=O_W+\Delta(V,W)"]:
            with self.subTest(old=old):
                self.assertIn(old, self.en)
                with self.assertRaisesRegex(
                    ValueError, "Mathematical expressions differ"
                ):
                    self.compare(en=self.en.replace(old, "0", 1))

    def test_prediction_plots(self) -> None:
        import xml.etree.ElementTree as ET
        from prediction_plots import figures

        graphics = figures()
        self.assertEqual({p.stem for p in graphics}, {"analyzer", "kinetic", "cycle"})
        for path, svg in graphics.items():
            with self.subTest(name=path.name):
                self.assertEqual(path.read_bytes(), svg.encode("utf-8"))
                self.assertTrue(ET.fromstring(svg).tag.endswith("}svg"))
                self.assertNotIn("nan", svg.lower())
                with self.assertRaisesRegex(ValueError, "figure"):
                    self.compare(
                        en=self.en.replace(
                            f"figures/{path.name}", "figures/size.svg", 1
                        )
                    )

    def test_scalar_samples(self) -> None:
        from math import pi
        from prediction_plots import state

        for t, excess in [(0, 1), (pi, 9)]:
            scale, motion = state(t)
            self.assertAlmostEqual(scale, 1, places=13)
            self.assertAlmostEqual(motion, excess, places=12)
        for j in range(-300, 901):
            a, y = state(pi * j / 600)
            self.assertTrue(61 / 64 <= a <= 67 / 64)
            self.assertGreaterEqual(y, 0)

    def test_prediction_proof_links(self) -> None:
        for source in [
            "Risk",
            "PredictionEnergy",
            "GasFromTracks",
            "ObservedCycle",
            "TidalChoice",
        ]:
            with self.subTest(source=source):
                self.assertIn(f"/{source}.lean#L", self.en)
                changed = re.sub(
                    rf"/{source}\.lean#L\d+", f"/{source}.lean#L1", self.en, count=1
                )
                with self.assertRaisesRegex(ValueError, "Unindexed or unpinned"):
                    self.compare(en=changed)

    def test_prediction_records(self) -> None:
        for record in ["PREDICTION.txt", "RESULTS.txt", "TESTS.txt"]:
            self.assertIn(record, self.en)
            with self.assertRaisesRegex(ValueError, "missing archived run record"):
                self.compare(en=self.en.replace(record, "report.txt"))

    def test_typst_drift(self) -> None:
        for old, new in [
            ('numberedeq("24")', 'numberedeq("42")'),
            ("PATHS.txt#L348", "PATHS.txt#L346"),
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
