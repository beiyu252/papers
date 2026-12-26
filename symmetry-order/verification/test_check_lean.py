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
                "Separation checks passed: 120 dependency sets",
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
            ("120 dependency sets", "8 dependency sets", "separation"),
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
            "定理 15",
            "定理 17",
            "定理 23",
            "命题 24",
            "定理 27",
            "定理 34",
            "定理 35",
            "命题 37",
            "定理 38",
            "定理 39",
            "命题 40",
            "定理 41",
            "定理 42",
            "定理 43",
            "定理 44",
            "定理 45",
            "定理 46",
            "定理 47",
            "定理 48",
            "定理 49",
            "定理 50",
            "定理 51",
            "式（154）",
            "式（155）",
            "式（168）",
            "式（169）",
            "式（174）",
            "式（183）",
            "式（196）",
            "式（203）",
            "式（205）",
            "式（217）",
            "式（219）",
            "扫描下确界的两侧界",
            "由参照和方向增益读出优化差",
            "式（127）",
            "式（145）",
            "式（153）",
            "从态可辨识到静态总量",
            "经典同比例伸缩",
            "量子同比例伸缩",
            "式（56）",
            "式（66）",
            "式（87）",
            "式（92）",
            "式（102）",
            "式（126）",
            "全制备判据",
            "方向静态总定理",
            "量子方向变化",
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
        self.assertEqual((stats.rows, stats.citations, stats.sources), (637, 447, 399))
        self.assertEqual((stats.displays, stats.inline), (442, 2097))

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
            self.compare(eng=self.eng.replace("| Eq. (24) |", "| Eq. (424) |", 1))

    def test_proof_revision_and_line(self) -> None:
        for old, new in [
            ("GravitationalEnergy.lean#L58", "GravitationalEnergy.lean#L57"),
            (PROOF_REVISION, "main"),
        ]:
            with self.subTest(old=old):
                with self.assertRaisesRegex(ValueError, "Unindexed or unpinned"):
                    self.compare(en=self.en.replace(old, new, 1))

        for line in (
            422,
            368,
            339,
            188,
            270,
            301,
            804,
            892,
            922,
            964,
            993,
            1082,
            1107,
            1129,
            1155,
            1217,
            1233,
            1259,
            1274,
            1293,
            1305,
            1319,
            1341,
            1398,
            1432,
            1448,
            1459,
            1477,
            1544,
            1554,
            1495,
            1519,
            1536,
        ):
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
            "theorem iff_weak : law j",
            "have he := h.difference k",
            "theorem whole (loc",
            "theorem moving (t u : ℝ)",
            "theorem counterexample {Z : Type*}",
            "theorem conservation (fix",
            "theorem uniform (h : bounded A)",
            "theorem stationary (loc",
            "theorem spatial {X",
            "theorem integrated (half",
            "theorem gap_from_gains (hg",
            "theorem two_speed {ρ G",
            "theorem optimized_gap",
            "theorem physical (ha :",
            "theorem normalized {v p",
            "theorem obstruction :",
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
            "7,818",
            "5,559",
            "1,152 paths",
            "181 exact",
            "90 exact",
            "80 exact",
            "86 exact",
            "194 exact",
            "130 exact",
        ]:
            with self.subTest(number=number):
                self.assertIn(number, self.en)
                with self.assertRaisesRegex(ValueError, "verification counts"):
                    self.compare(en=self.en.replace(number, "999", 1))

    def test_missing_size_section(self) -> None:
        pieces = self.en.strip().split("\n\n---\n\n")
        self.assertIn("D.6　", pieces[175])
        with self.assertRaisesRegex(ValueError, "187 aligned"):
            self.compare(en="\n\n---\n\n".join(pieces[:175] + pieces[176:]))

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
            ("RATE.txt", (32, 194)),
            ("SHARP.txt", (27, 130)),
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
        for record in [
            "PREDICTION.txt",
            "RATE.txt",
            "SHARP.txt",
            "RESULTS.txt",
            "TESTS.txt",
        ]:
            self.assertIn(record, self.en)
            with self.assertRaisesRegex(ValueError, "missing archived run record"):
                self.compare(en=self.en.replace(record, "report.txt"))

    def test_shared_rate_mutations(self) -> None:
        from editions import check_rates

        # These are common-mode errors, invisible to translation comparison.
        changes = [
            (r"-2B_2(C,D)", r"+2B_2(C,D)"),
            (r"(2D_x-I)^2", r"(2D_x+I)^2"),
            (r"4\eta^2", r"2\eta^2"),
            (r"-\det Z", r"+\det Z"),
            (r"1+x^2-y^2", r"1+x^2+y^2"),
            (r"\Xi_t-\Xi_r", r"\Xi_t+\Xi_r"),
            (r"\frac{s_r}{s_t}", r"\frac{s_t}{s_r}"),
            ("{1024}{1033}", "{1024}{1025}"),
            (r"\frac{8\epsilon^2}{G}", r"\frac{4\epsilon^2}{G}"),
            (r"2\pm\sin^2\chi", r"2\pm\sin^3\chi"),
            (r"\ge4\epsilon^2/G", r"\ge5\epsilon^2/G"),
            (r"\frac{\omega}{32}", r"\frac{\omega}{16}"),
            (r"\|W\|^2 q_W", r"\|T\|^2 q_W"),
            (r"B^*(1+U^2-V^2)B", r"(1+U^2-V^2)B^*B"),
            (r"\mathcal Q(Y)-\mathcal Q(Z)", r"\mathcal Q(Y)+\mathcal Q(Z)"),
        ]
        for old, new in changes:
            for article in (self.zh, self.en):
                with self.subTest(token=old):
                    self.assertIn(old, article)
                    with self.assertRaisesRegex(ValueError, "rate transcription"):
                        check_rates(article.replace(old, new))

    def test_rate_proof_locations(self) -> None:
        for source in [
            "Scope",
            "Bridge",
            "Solution",
            "QuantumHistory",
            "Identify",
            "Physical",
            "TwoScales",
            "OptimalPair",
            "SharpLeaf",
            "SingleSignal",
            "TwoRods",
            "SharpConstant",
        ]:
            with self.subTest(source=source):
                old = rf"/Rate/{source}\.lean#L\d+"
                self.assertRegex(self.en, old)
                broken = re.sub(old, f"/Rate/{source}.lean#L1", self.en, count=1)
                with self.assertRaisesRegex(ValueError, "Unindexed or unpinned"):
                    self.compare(en=broken)

    def test_new_consumers(self) -> None:
        source = (check.ROOT / "Applications.lean").read_text("utf-8")
        for name in (
            "universal_test",
            "weak_states",
            "first_principles",
            "moving_profile",
            "spin_controls",
            "sweep_dependence",
            "shear_test",
            "shear_fields",
        ):
            self.assertIn(name, check.APPLICATIONS)
            self.assertRegex(source, rf"(theorem|example) {name}\b")
            self.assertIn(f"#print axioms {name}", source)
        for label in (
            "全制备判据",
            "方向静态总定理",
            "方向动态总定理",
            "剪切反例",
            "量子方向静态",
        ):
            self.assertIn(label, check.PROOF_LINKS)

    def test_rate_plots(self) -> None:
        import xml.etree.ElementTree as ET
        from rate_plots import figures

        graphics = figures()
        self.assertEqual(
            {p.stem for p in graphics},
            {"rate", "gate", "shear", "sweep", "spinrate", "profiles", "minimized"},
        )
        for path, svg in graphics.items():
            with self.subTest(name=path.name):
                self.assertEqual(path.read_bytes(), svg.encode("utf-8"))
                self.assertTrue(ET.fromstring(svg).tag.endswith("}svg"))
                self.assertIsNone(re.search(r"\b(?:nan|inf)\b", svg.lower()))
                with self.assertRaisesRegex(ValueError, "figure"):
                    self.compare(
                        en=self.en.replace(f"figures/{path.name}", "figures/size.svg")
                    )

    def test_sweep_samples(self) -> None:
        from math import pi, sin
        from rate_plots import nodes, ratio

        base, ripple = nodes(0), nodes(64)
        for i in range(25):
            r = i * pi / 24
            self.assertAlmostEqual(ratio(r, base), sin(r) ** 2, places=11)
            self.assertAlmostEqual(ratio(r, ripple), ratio(pi - r, ripple), places=10)
        middle = ratio(pi / 2, ripple)
        self.assertGreater(middle, 64 / 32)
        self.assertAlmostEqual(middle, ratio(pi / 2, nodes(64, 16384)), places=4)

    def test_circle_and_signed_inverse(self) -> None:
        from fractions import Fraction

        for x in map(Fraction, range(-15, 16)):
            x /= 7
            s = 1 / (1 + x * x)
            d = (1 + x) ** 2 / (2 * (1 + x * x))
            self.assertEqual((2 * s - 1) ** 2 + (2 * d - 1) ** 2, 1)
            self.assertEqual((2 * d - 1) / (2 * s), x)
            self.assertEqual(1 / s - 1, x * x)
            self.assertEqual(s + x * x * s, 1)

    def test_old_gaps_and_shear_gap(self) -> None:
        from fractions import Fraction

        # Compare endpoint variation totals for the two response pairs.
        for h in (Fraction(1, 200), Fraction(1, 512), Fraction(1, 10000)):
            speeds = (2 * h + h, 2 * h - h)
            gains = [1 / (1 + x * x) for x in speeds]
            self.assertEqual(1 / gains[0] - 1 / gains[1], 8 * h * h)
            self.assertEqual(max(1 / s for s in gains), 1 + 9 * h * h)
        self.assertEqual(Fraction(1033, 1024) - Fraction(1025, 1024), Fraction(1, 128))

    def test_rate_boundaries(self) -> None:
        # The three columns correspond to massless, cold and mixed momentum.
        from math import sqrt

        for x, rel in [
            (2, lambda t: 1 / t),
            (4, lambda t: 1),
            (sqrt(4 + sqrt(24)), lambda t: sqrt((1 + t**-2) / 2)),
        ]:
            self.assertAlmostEqual(x / (4 * rel(x)), 1)
            self.assertLess((x - 0.01) / (4 * rel(x - 0.01)), 1)
            self.assertGreater((x + 0.01) / (4 * rel(x + 0.01)), 1)

    def test_shared_identification_and_rescaling_errors(self) -> None:
        from editions import check_rates

        # Both editions can agree on the same incorrect sign or quantifier.
        changes = [
            (r"\forall B,\ p(jB)", r"\exists B,\ p(jB)"),
            (r"p((X-jB)^2)<\delta", r"p((X-jB)^2)>\delta"),
            (r"\exists m,\ \forall B", r"\forall m,\ \exists B"),
            ("p(X)-q(X)=2r", "p(X)-q(X)=r"),
            ("J(X)+rD", "J(X)-rD"),
            ("{r^2}{2L^2}", "{r^2}{L^2}"),
            ("=R_0v", "=R_0v^2"),
            ("{R_0^3}{2G}", "{R_0^2}{2G}"),
            (r"((LF)^*(LF))", r"((FL)^*(FL))"),
            (r"H_\sigma(v^2)", r"H_\sigma(v)"),
            (r"\inf_\sigma H_\sigma", r"\sup_\sigma H_\sigma"),
            (r"q_2-q_3", r"q_3-q_2"),
            ("v_t^2=v_u^2", "v_t=v_u"),
            (r"\pi a}{4V}", r"\pi a}{8V}"),
            (r"4z(1-z)", r"4z(1+z)"),
            (r"E_*=\frac{a(1+\dot a^2)}{G}", r"E_*=\frac{a(1-\dot a^2)}{G}"),
        ]
        for old, new in changes:
            for article in (self.zh, self.en):
                with self.subTest(token=old):
                    self.assertIn(old, article)
                    with self.assertRaisesRegex(ValueError, "rate transcription"):
                        check_rates(article.replace(old, new))

    def test_extended_consumers(self) -> None:
        source = (check.ROOT / "Applications.lean").read_text("utf-8")
        for name in (
            "history_test",
            "worst_pair",
            "derived_reference",
            "identified_total",
            "spatial_response",
            "quantum_response",
            "exceptional_rate",
            "filter_order",
        ):
            self.assertIn(name, check.APPLICATIONS)
            self.assertRegex(source, rf"(theorem|example) {name}\b")
            self.assertIn(f"#print axioms {name}", source)
        for label in (
            "从态可辨识到静态总量",
            "从态可辨识到量子整体",
            "经典同比例伸缩",
            "量子同比例伸缩",
            "连续体积扫描的选择",
        ):
            self.assertIn(label, check.PROOF_LINKS)

    def test_pooled_obstruction_is_sharp(self) -> None:
        from fractions import Fraction as F

        for h in (F(1, 1000), F(1), F(7, 3)):
            # Independent point states at ±h, only constant slice scores b.
            for b in (F(-1), F(0), F(1, 3), F(100)):
                loss = ((h - b) ** 2 + (-h - b) ** 2) / 2
                self.assertEqual(loss, h * h + b * b)
                self.assertGreaterEqual(loss, h * h)
            t = 1 / h
            self.assertEqual((2 * t * h - t * t * h * h) / 2, F(1, 2))

    def test_third_profile_before_variation(self) -> None:
        from fractions import Fraction as F

        def tv(a):
            return sum(abs(y - x) for x, y in zip(a, a[1:]))

        # A sign change on the middle shell defeats interpolation of totals.
        A, B = [0, -1, 2, 0], [0, 2, 1, 0]
        scales = [F(2), F(3, 2), F(5, 3)]
        p, q, w = F(0), F(1), F(1, 2)

        def profile(a, v2):
            return [a * (x + v2 * y) for x, y in zip(A, B)]

        u, v = profile(scales[0], p), profile(scales[1], q)

        def forecast(x, y):
            return (
                scales[2]
                * ((q - w) * x / scales[0] + (w - p) * y / scales[1])
                / (q - p)
            )

        new = [forecast(x, y) for x, y in zip(u, v)]
        self.assertEqual(new, profile(scales[2], w))
        self.assertNotEqual(tv(new), forecast(tv(u), tv(v)))

    def test_exceptional_squared_speed(self) -> None:
        from fractions import Fraction as F

        special = F(1, 4)
        for speed in (F(-1, 2), F(1, 2), F(0), F(3, 4)):
            for n in (1, 4, 1000):
                m = [(speed**2 - special) * i**3 for i in range(n + 1)]
                variation = sum(abs(y - x) for x, y in zip(m, m[1:]))
                self.assertEqual(variation, n**3 * abs(speed**2 - special))
                self.assertEqual(variation == 0, speed**2 == special)

    def test_separator_mutations(self) -> None:
        from editions import check_rates

        for old, new in [
            (r"\frac2\pi\, g_n", r"\frac4\pi\, g_n"),
            (r"\tfrac54\epsilon^2", r"\tfrac34\epsilon^2"),
            (r"\frac{\epsilon^2}{8G}", r"\frac{\epsilon^2}{6G}"),
            ("p-3k(u^2+v^2)", "p+3k(u^2+v^2)"),
            ("2x^2+3n^2", "2x^2-3n^2"),
            ("{13}{5}", "{11}{5}"),
            ("1-d+dn^2", "1-d-dn^2"),
            (r"\frac{20}{13}z", r"\frac{21}{13}z"),
            ("2z'-1", "2z'+1"),
            ("1+AB-C^2", "1+AB+C^2"),
            (r"\frac{\epsilon^2}{4G}", r"\frac{\epsilon^2}{2G}"),
        ]:
            for article in (self.zh, self.en):
                with self.subTest(token=old):
                    self.assertIn(old, article)
                    with self.assertRaisesRegex(ValueError, "rate transcription"):
                        check_rates(article.replace(old, new))

    def test_separator_consumers(self) -> None:
        source = (check.ROOT / "Applications.lean").read_text("utf-8")
        for name in (
            "arc_area",
            "separation_of_visits",
            "no_volume_forecast",
            "measured_minima",
        ):
            self.assertIn(name, check.APPLICATIONS)
            self.assertRegex(source, rf"theorem {name}\b")
            self.assertIn(f"#print axioms {name}", source)
        for label in (
            "极向压缩下的逐点比较",
            "平分体积曲面的积分界",
            "优化后仍不同的同一宇宙",
        ):
            self.assertIn(label, check.PROOF_LINKS)

    def test_compression_rational_grid(self) -> None:
        from fractions import Fraction as F

        for eps in (F(1, 200), F(1, 257), F(1, 10**6)):
            eta = eps**2
            d = F(13, 5) * eta
            for j in range(11):
                for k in range(11 - j):
                    # X = x², N = n². Squaring avoids rounding near equality.
                    X, N = F(j, 10), F(k, 10)
                    J2 = (1 - d + d * N) / (1 - d * X) ** 3
                    W2 = (1 - d) / (1 - d * X) ** 4
                    plus = 1 + eta * (3 - X) * (2 * X + 3 * N)
                    minus = 1 + eta * (1 + X) * (1 + X + 3 * (1 - X - N))
                    reserve = plus - F(13, 10) * eta
                    self.assertGreater(reserve, 0)
                    self.assertGreaterEqual(reserve**2, J2)
                    self.assertGreaterEqual(W2, (1 - d) ** 2)
                    self.assertGreaterEqual(minus, 1 + eta)
            self.assertGreaterEqual(1 - d * d + F(13, 10) * eta, 1 + F(5, 4) * eta)

    def test_minimized_gap_uses_lower_bound(self) -> None:
        from fractions import Fraction as F

        for G in (F(1), F(2, 7), F(100)):
            eta = F(1, 200) ** 2
            low, high, second = (
                (1 + F(5, 4) * eta) / G,
                (1 + 9 * eta) / G,
                (1 + eta) / G,
            )
            self.assertEqual(low - second, eta / (4 * G))
            self.assertEqual(high - second, 8 * eta / G)
            for first in (low, high, (low + high) / 2):
                for common in (second, first, (first + second) / 2, 0):
                    self.assertGreaterEqual(
                        max(abs(common - first), abs(common - second)), eta / (8 * G)
                    )

    def test_directional_patch_decoder(self) -> None:
        from fractions import Fraction as F

        for ref in (F(1, 100), F(1, 4), F(1, 2)):
            for a, b, c in (
                (F(1, 4), F(1, 2), F(-2)),
                (F(0), F(1), F(0)),
                (F(-7), F(-3), F(5)),
            ):
                gains = [ref / (1 + x * x) for x in ((a + b) / 2, (a - b) / 2, c)]
                p, q, r = [ref / g - 1 for g in gains]
                self.assertEqual(1 + p - q - r, 1 + a * b - c * c)

    def test_sharp_shared_mutations(self) -> None:
        """Mutating both languages can defeat a simple comparison."""
        from editions import check_rates

        for n, old, new in [
            (171, r"3ks(1-z-n^2)", r"3ks(1-z+n^2)"),
            (173, r"\tfrac{16}{15}s^2", r"\tfrac{15}{16}s^2"),
            (177, r"\sqrt{b-1}", r"\sqrt{b+1}"),
            (184, r"2a_1g_1-LT", r"2a_1g_1+LT"),
            (193, r"\tfrac4{15}", r"\tfrac1{15}"),
            (196, r"\frac{3\epsilon^2}{5G}", r"\frac{5\epsilon^2}{3G}"),
            (201, r"i/S_2-1", r"i/S_1-1"),
            (205, r"\tfrac{41}{18}", r"\tfrac{40}{18}"),
            (208, r"\tfrac{169}{6}", r"\tfrac{168}{6}"),
            (209, r"\frac{1001}{1000}", r"\frac{1000}{1001}"),
            (213, r"\lambda J(t)/2", r"\lambda J(t)/3"),
            (217, r"\frac{4329}{3200}", r"\frac{4328}{3200}"),
        ]:
            for doc in [self.zh, self.en]:
                with self.subTest(eq=n):
                    self.assertIn(old, doc)
                    with self.assertRaisesRegex(ValueError, "rate transcription"):
                        check_rates(doc.replace(old, new))

    def test_sharp_proof_consumers(self) -> None:
        apps = (check.ROOT / "Applications.lean").read_text("utf-8")
        for name in (
            "moment_equality",
            "equal_split",
            "compare_cut",
            "shear_cost",
            "sharper_visit",
            "fixed_information",
            "measured_round",
            "fails_at_a_rod",
            "best_angle",
            "mixed_signals",
            "no_smaller_constant",
            "gain_stability",
        ):
            self.assertIn(name, check.APPLICATIONS)
            self.assertEqual(apps.count(f"#print axioms {name}\n"), 1)
            self.assertRegex(apps, rf"theorem {name}\b")
        for key in (
            "分割面高度矩",
            "变形后的两侧体积差",
            "新映射的切平面与空间因子",
            "新映射的曲率比较",
            "平分体积的精确下界",
            "任意连续体积扫描的加强下界",
            "转轴扫描的代价",
            "各向异性的双速率定律",
            "原反例的精确优化差",
            "完整体积记录下的最优误差",
            "两路增益恢复两种最优值",
            "两根标尺从历史态到物理读数",
            "四次访问的场方程与能量条件",
            "同一历史的四个优化总量",
            "单标尺的全方向误差下界",
            "单标尺试验中的取等方向",
            "平方速率的最优误差系数",
            "归一化增益的误差界",
        ):
            self.assertIn(key, check.PROOF_LINKS)
            self.assertTrue(check.ENTRY[key].startswith("Rate.Shape.Sharp."))

    def test_sharp_figures(self) -> None:
        import xml.etree.ElementTree as ET
        from sharp_plots import figures

        output = figures()
        self.assertEqual({path.stem for path in output}, {"axes", "transfer", "visits"})
        for path, svg in output.items():
            self.assertEqual(path.read_bytes(), svg.encode("utf-8"))
            self.assertTrue(ET.fromstring(svg).tag.endswith("}svg"))
            self.assertNotRegex(svg.lower(), r"\b(?:nan|inf)\b")
            with self.assertRaisesRegex(ValueError, "figure"):
                self.compare(en=self.en.replace(path.name, "gate.svg"))

    def test_two_rods_including_reversal(self) -> None:
        from fractions import Fraction as Q
        from math import isqrt

        def root(x):
            y = Q(isqrt(x.numerator), isqrt(x.denominator))
            self.assertEqual(y * y, x)
            return y

        for tag in (Q(1), Q(3, 17)):
            for sign in (-1, 1):
                for V in [Q(-1, 100), Q(-3, 400), Q(0), Q(1, 100)]:
                    for j in range(6):
                        S = V * sign * j / 10
                        a, b = (tag / (1 + x * x) for x in (V, V + S))
                        v, p = (root(tag / g - 1) for g in (a, b))
                        recovered = (
                            1 + p * p
                            if p <= v
                            else 1 + (9 * v * v + 22 * v * p - 16 * p * p) / 15
                        )
                        polar = 1 + (V + S) ** 2
                        turned = 1 + V * V - Q(2, 3) * V * S - Q(16, 15) * S * S
                        self.assertEqual(recovered, min(polar, turned))
                        self.assertEqual(recovered, turned if sign == 1 else polar)

    def test_one_rod_pairs(self) -> None:
        from fractions import Fraction as Q

        k = Q(3, 40)
        for L in (Q(j, 40) for j in range(-80, 41)):
            r = (1 - L) / 3
            V = [2, 2, 2 + L, 2 - L]
            shear = [1, -1, 0, 0]
            x = [a + (1 - 3 * r) * b for a, b in zip(V, shear, strict=True)]
            h = [Q(8, 5), Q(1), (2 + L) ** 2, (2 - L) ** 2]
            self.assertEqual(x[:2], x[2:])

            # A single output must serve every visit sharing an input, including L=0.
            def best(y):
                vals = [a for a, b in zip(h, x, strict=True) if b == y]
                return (max(vals) + min(vals)) / 2

            risk = max(abs(best(y) - a) for a, y in zip(h, x, strict=True))
            self.assertGreaterEqual(risk, Q(4329, 3200))
            self.assertEqual(risk == Q(4329, 3200), L == k)

    def test_stability_between_branches(self) -> None:
        from fractions import Fraction as Q

        def reading(i, j):
            v, p = Q(i, 800), Q(j, 1600)
            value = (
                1 + (9 * v * v + 22 * v * p - 16 * p * p) / 15 if p >= v else 1 + p * p
            )
            return v * v, p * p, value

        pairs = [reading(i, j) for i in range(9) for j in range(i, 3 * i + 1)]
        for v, p, D in pairs:
            for u, q, E in pairs:
                e = max(abs(v - u), abs(p - q))
                a, b = abs(1 / (1 + v) - 1 / (1 + u)), abs(1 / (1 + p) - 1 / (1 + q))
                self.assertLessEqual(abs(D - E), Q(41, 18) * e)
                self.assertLessEqual(e, Q(1001, 1000) * max(a, b))

    def test_inward_displacement(self) -> None:
        from fractions import Fraction as Q

        a = Q(1, 300)

        def D(v, p):
            return 1 + v * v - Q(2, 3) * v * (p - v) - Q(16, 15) * (p - v) ** 2

        for j in [5, 10, 100, 10**6]:
            t = a / j
            u, q = 2 * a + 3 * t, 3 * a - 2 * t
            delta = max(abs(u * u - 4 * a * a), abs(q * q - 9 * a * a))
            self.assertEqual(delta, 12 * a * t + 9 * t * t)
            diff = D(u, q) - D(2 * a, 3 * a)
            self.assertEqual(diff / delta, Q(41, 18) - Q(169, 6) * t * t / delta)
        self.assertGreater(diff / delta, Q(41, 18) - Q(1, 100000))

    def test_sharp_moment_recurrence(self) -> None:
        from fractions import Fraction as Q

        # Parametrize a rational square B = 1+2zh-z(1-z)h².
        for z in (Q(1, 5), Q(1, 2), Q(9, 10)):
            t = z - Q(1, 100000)
            h = 2 * (z - t) / (t * t + z * (1 - z))
            q = Q(1, 20000)
            p = h + q * z
            self.assertTrue(0 <= q <= p <= Q(1, 1000))
            U = 4 * t * h
            self.assertEqual((1 + U / 4) ** 2, 1 + 2 * z * h - z * (1 - z) * h * h)
            cs = (
                4 * p - 2 * p * p,
                -4 * q + 2 * p * p + 4 * p * q,
                -4 * p * q - 2 * q * q,
                2 * q * q,
            )
            self.assertLessEqual(sum(map(abs, cs)), Q(1, 4))
            self.assertEqual(U + U * U / 8, sum(c * z**j for j, c in enumerate(cs, 1)))

    def test_typst_drift(self) -> None:
        for old, new in [
            ('numberedeq("24")', 'numberedeq("42")'),
            ("PATHS.txt#L422", "PATHS.txt#L420"),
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
