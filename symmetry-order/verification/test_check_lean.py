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
                "Separation checks passed: 660 dependency sets",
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
            ("660 dependency sets", "8 dependency sets", "separation"),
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
            *(f"定理 {n}" for n in range(52, 245)),
            *(f"式（{n}）" for n in range(1, 709)),
            "扫描下确界的两侧界",
            "由参照和方向增益读出优化差",
            "从态可辨识到静态总量",
            "经典同比例伸缩",
            "量子同比例伸缩",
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
        self.assertEqual(
            (stats.rows, stats.citations, stats.sources), (2219, 1520, 1310)
        )
        self.assertEqual((stats.displays, stats.inline), (1106, 4477))

    def test_controller_label_coverage(self) -> None:
        from check_appendix_h import audit, check_labels, split_article

        audit()
        for paper in (self.zh, self.en):
            _, pages = split_article(paper)
            for key in (
                "定理 257" if paper is self.zh else "Theorem 257",
                "反例 H.3" if paper is self.zh else "Counterexample H.3",
                r"\tag{725}",
            ):
                changed = [s.replace(key, key + "9" if key[0] != "\\" else "") for s in pages]
                self.assertNotEqual(changed, pages)
                with self.assertRaisesRegex(ValueError, "Appendix H label"):
                    check_labels(changed)

    def test_controller_correspondence(self) -> None:
        import check_appendix_h as guide

        original = guide.ROUTES
        entries = original.splitlines()
        self.assertEqual(len(entries), 64)
        for n, row in enumerate(entries):
            mutated = "\n".join(entries[:n] + entries[n + 1:])
            with patch.object(guide, "ROUTES", mutated):
                with self.assertRaisesRegex(ValueError, "Unmatched Appendix H"):
                    guide.audit()
        for before, after, reason in [
            ("Tag.Sphere.rigid", "Tag.Sphere.work", "differs"),
            ("L 两次优化", "M 两次优化", "differs"),
            ("T251 L", "T252 L", "label"),
        ]:
            self.assertIn(before, original)
            with patch.object(guide, "ROUTES", original.replace(before, after, 1)):
                with self.assertRaisesRegex(ValueError, reason):
                    guide.audit()

    def test_controller_display_mutations(self) -> None:
        from editions import check_rates, check_displays

        for text in (self.zh, self.en):
            for number in range(709, 755):
                marker = rf"\tag{{{number}}}"
                self.assertEqual(text.count(marker), 1)
                with self.assertRaisesRegex(ValueError, rf"transcription in \({number}\)"):
                    check_rates(text.replace(marker, "+1" + marker))
        for text in self.typ:
            for number in range(709, 755):
                marker = f'#numberedeq("{number}")['
                self.assertEqual(text.count(marker), 1)
                with self.assertRaisesRegex(ValueError, rf"changed in \({number}\)"):
                    check_displays(text.replace(marker, marker + "-"))

    def test_controller_valid_but_unrelated_proof(self) -> None:
        from editions import controller_targets, check_control_page, CONTROL_THEOREMS

        targets = controller_targets()
        self.assertEqual(len(targets), 595)
        for doc in (self.zh, self.en):
            pages = doc.strip().split("\n\n---\n\n")[406:422]
            for n, (page, names) in enumerate(zip(pages, CONTROL_THEOREMS, strict=True), 1):
                urls = [targets[name] for name in names]
                check_control_page(n, page, urls, targets)
                for at in range(len(urls)):
                    bad = urls.copy()
                    bad[at] = targets["Source.cancellation"]
                    self.assertNotEqual(bad[at], urls[at])
                    with self.assertRaisesRegex(ValueError, "Misdirected"):
                        check_control_page(n, page, bad, targets)
        before = targets["Cone.Recorder.static"]
        after = targets["Cone.Recorder.actual"]
        with self.assertRaisesRegex(ValueError, "Misdirected"):
            compare(self.zh.replace(before, after), self.en.replace(before, after), self.idx, self.eng)

    def test_controller_unpinned_sources_and_missing_counts(self) -> None:
        from editions import CONTROL_PROOF_REVISION

        for before, after, reason in [
            (CONTROL_PROOF_REVISION, "main", "Unindexed or unpinned"),
            ("12,781", "12,782", "verification count"),
            ("control-clocks.svg", "control-ramp.svg", "controller figure"),
        ]:
            self.assertIn(before, self.en)
            with self.assertRaisesRegex(ValueError, reason):
                self.compare(en=self.en.replace(before, after, 1))

    def test_controller_archived_guides(self) -> None:
        from editions import check_run_links, CONTROL_REVISION

        trace = (check.ROOT / "PATHS.txt").read_text("utf-8")
        for doc, kind in (
            (self.en, "Markdown"), (self.zh, "Markdown"),
            (self.typ[1], "Typst"), (self.typ[0], "Typst"),
        ):
            self.assertEqual(doc.count(CONTROL_REVISION), 6)
            for part in doc.split(CONTROL_REVISION)[1:]:
                file = re.match(r"/symmetry-order/verification/[\w.]+", part)[0]
                mutated = doc.replace(CONTROL_REVISION + file, "main" + file)
                with self.assertRaisesRegex(ValueError, "controller"):
                    check_run_links(mutated, trace, kind)

    def test_circuit_display_mutations(self) -> None:
        from editions import check_rates, check_displays

        for text in (self.zh, self.en):
            for number in range(755, 878):
                marker = rf"\tag{{{number}}}"
                self.assertEqual(text.count(marker), 1)
                with self.assertRaisesRegex(ValueError, rf"transcription in \({number}\)"):
                    check_rates(text.replace(marker, "+1" + marker))
        for text in self.typ:
            for number in range(755, 878):
                marker = f'#numberedeq("{number}")['
                self.assertEqual(text.count(marker), 1)
                with self.assertRaisesRegex(ValueError, rf"changed in \({number}\)"):
                    check_displays(text.replace(marker, marker + "-"))

    def test_circuit_targets_and_totals(self) -> None:
        from editions import circuit_targets, check_circuit_page, CIRCUIT_THEOREMS

        targets = circuit_targets()
        self.assertEqual(len(targets), 1058)
        self.assertEqual(sum(map(len, CIRCUIT_THEOREMS)), 223)
        for doc in (self.zh, self.en):
            pages = doc.strip().split("\n\n---\n\n")[422:470]
            for i, (page, keys) in enumerate(zip(pages, CIRCUIT_THEOREMS, strict=True), 1):
                urls = [targets[key] for key in keys]
                check_circuit_page(i, page, urls, targets)
                for k, target in enumerate(urls):
                    bad = urls.copy()
                    bad[k] = next(t for t in targets.values() if t != target)
                    with self.assertRaisesRegex(ValueError, "Misdirected"):
                        check_circuit_page(i, page, bad, targets)

    def test_circuit_counts_and_revision_pins(self) -> None:
        from editions import (
            check_run_links, CIRCUIT_REVISION, NETWORK_PROOF_REVISION, CALIBRATION_PROOF_REVISION
        )

        for old, new, message in [
            (NETWORK_PROOF_REVISION, "main", "Unindexed or unpinned"),
            (CALIBRATION_PROOF_REVISION, "main", "Unindexed or unpinned"),
            ("21,052", "21,053", "verification count"),
            ("15,143", "15,144", "verification count"),
            ("network-tails.svg", "network-noise.svg", "circuit figure"),
            ("calibration-power.svg", "network-noise.svg", "circuit figure"),
        ]:
            self.assertIn(old, self.zh)
            self.assertIn(old, self.en)
            with self.assertRaisesRegex(ValueError, message):
                compare(self.zh.replace(old, new), self.en.replace(old, new), self.idx, self.eng)
        for article, kind in zip((self.zh, self.en, *self.typ), ("Markdown", "Markdown", "Typst", "Typst")):
            self.assertEqual(article.count(CIRCUIT_REVISION), 12)
            for part in article.split(CIRCUIT_REVISION)[1:]:
                name = re.match(r"/symmetry-order/verification/[\w.]+", part)[0]
                mutated = article.replace(CIRCUIT_REVISION + name, "main" + name)
                with self.assertRaisesRegex(ValueError, "circuit"):
                    check_run_links(mutated, (check.ROOT / "PATHS.txt").read_text("utf-8"), kind)

    def test_circuit_claims(self) -> None:
        from check_appendices_ij import check_labels, labels

        for text in (self.zh, self.en):
            pages = text.strip().split("\n\n---\n\n")[422:470]
            check_labels(pages)
            count = 0
            for i, page in enumerate(pages):
                for key in labels(page):
                    if key.startswith("X"):
                        code = r"((?:反例|Counterexample) )" + re.escape(key[1:]) + r"\b"
                    elif key.startswith("T"):
                        code = r"((?:定理|Theorem) )" + key[1:] + r"\b"
                    else:
                        code = r"(\\tag\{)" + key + r"\}"
                    bad = pages.copy()
                    bad[i] = re.sub(code, r"\g<1>BAD", page)
                    with self.assertRaisesRegex(ValueError, "numbered claims"):
                        check_labels(bad)
                    count += 1
            self.assertEqual(count, 177)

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
            self.compare(eng=self.eng.replace("| Eq. (24) |", "| Eq. (9024) |", 1))

    def test_proof_revision_and_line(self) -> None:
        for old, new in [
            ("GravitationalEnergy.lean#L58", "GravitationalEnergy.lean#L57"),
            (PROOF_REVISION, "main"),
        ]:
            with self.subTest(old=old):
                with self.assertRaisesRegex(ValueError, "Unindexed or unpinned"):
                    self.compare(en=self.en.replace(old, new, 1))

        from editions import check_run_links

        trace = (check.ROOT / "PATHS.txt").read_text("utf-8")
        for line in (
            897,
            843,
            814,
            663,
            745,
            776,
            1279,
            1367,
            1397,
            1439,
            1468,
            1557,
            1582,
            1604,
            1630,
            1692,
            1708,
            1734,
            1749,
            1768,
            1780,
            1794,
            1816,
            1873,
            1907,
            1923,
            1934,
            1952,
            2019,
            2029,
            1970,
            1994,
            2011,
            2038,
            2054,
            2062,
            2068,
            2078,
            2087,
            2102,
            2109,
            2116,
            2123,
            2135,
            2142,
            2153,
            2159,
            2165,
            2171,
            2176,
            2180,
            2185,
            2191,
            2196,
            2204,
            2210,
            2215,
            2222,
            2229,
            2235,
            2240,
            2257,
            2267,
            2277,
            2283,
            2288,
            2296,
            2304,
            2311,
            2318,
            2325,
            2336,
            2342,
            2354,
            2372,
            2381,
            2388,
            2392,
            2399,
            2411,
            2431,
            2442,
            2450,
            2455,
            2465,
            2472,
            2483,
            2492,
            2500,
            2508,
            2515,
            2538,
            2545,
            2553,
            2571,
            2583,
            2589,
            2598,
            2612,
            2620,
            2628,
            2643,
            2651,
            2658,
            2668,
            2680,
            2688,
            2701,
            2711,
            2719,
            2728,
            2744,
            2753,
            2762,
            2782,
            2793,
            2799,
            2806,
            2812,
            2817,
            2829,
            2838,
            2847,
            2870,
            2875,
            2880,
            2883,
            2889,
            2898,
            2911,
            3054,
            2919,
            2927,
            2939,
            2947,
            2957,
            2966,
            2978,
            2987,
            2994,
            3004,
            3012,
            3023,
            2857,
            3032,
            3266,
            3283,
            6529,
            3308,
            3315,
            3064,
            3069,
            3077,
            3130,
            3083,
            3096,
            3157,
            3172,
            3189,
            3223,
            3230,
            3749,
            3762,
            3773,
            3789,
            3824,
            3855,
            3893,
            4850,
            4884,
            3940,
            3965,
            3984,
            3989,
            4023,
            3341,
            3347,
            3381,
            3400,
            3413,
            3419,
            3422,
            5143,
            5146,
            3448,
            3453,
            3458,
            3504,
            3492,
            4619,
            4628,
            4652,
            5155,
            5160,
            5190,
            5224,
            5258,
            5292,
            5326,
            3523,
            3527,
            3531,
            3537,
            4922,
            3545,
            4918,
            3557,
            3561,
            3595,
            3629,
            3642,
            5109,
            3676,
            3682,
            6523,
            5091,
            5099,
            5105,
            6520,
            3687,
            3720,
            3736,
            3742,
            4066,
            4100,
            4119,
            4154,
            4182,
            4215,
            4224,
            4930,
            4981,
            5006,
            4241,
            4275,
            5012,
            6494,
            4292,
            4326,
            4360,
            4947,
            4996,
            5360,
            5374,
            5382,
            5395,
            6491,
            5424,
            5458,
            5492,
            5526,
            4405,
            4411,
            4445,
            4448,
            4482,
            4520,
            5047,
            4559,
            4563,
            4705,
            4843,
            4568,
            4571,
            4581,
            5070,
            5073,
            6517,
            4589,
            4593,
            4596,
            5077,
            4603,
            5059,
            5687,
            5691,
            5712,
            4672,
            4676,
            5055,
            4712,
            4740,
            4775,
            4809,
            5726,
            5733,
            5755,
            5781,
            5574,
            5577,
            5588,
            5600,
            5634,
            5648,
            5810,
            5818,
            5826,
            5830,
            5868,
            5883,
            5899,
            5933,
            5953,
            5972,
            5993,
            6015,
            6070,
            6116,
            6150,
            6184,
            6189,
            6200,
            6212,
            6507,
            6225,
            6254,
            6297,
            6513,
            6311,
            6400,
            6434,
            6497,
            6532,
            6539,
            6543,
            6551,
            6571,
            6591,
            6619,
            6647,
            6669,
            9371,
            6692,
            6703,
            6728,
            9353,
            6754,
            6772,
            6790,
            6806,
            6832,
            6855,
            6882,
            6906,
            6930,
            6934,
            6937,
            6946,
            6958,
            6961,
            6968,
            6983,
            7011,
            7019,
            7025,
            7046,
            7049,
            7067,
            7095,
            7123,
            7221,
            7151,
            7165,
            7193,
            7249,
            9079,
            7277,
            7288,
            7316,
            9089,
            7344,
            7358,
            9085,
            7381,
            7409,
            7437,
            7465,
            7493,
            7506,
            7519,
            7547,
            9327,
            7575,
            7596,
            7619,
            7647,
            9303,
            7667,
            7679,
            7683,
            7711,
            7739,
            7767,
            7795,
            9140,
            7823,
            7851,
            7879,
            9168,
            7907,
            7935,
            7963,
            7991,
            8001,
            8029,
            8057,
            9112,
            8550,
            8578,
            8590,
            9295,
            9299,
            8613,
            8625,
            8653,
            8681,
            8085,
            8095,
            8110,
            8122,
            9224,
            8139,
            8155,
            8173,
            9243,
            8201,
            8205,
            8215,
            8228,
            8253,
            8281,
            8304,
            8332,
            8360,
            8366,
            9189,
            8381,
            8389,
            8402,
            8430,
            9271,
            9278,
            8458,
            8473,
            8499,
            8523,
            9205,
            8709,
            8728,
            8739,
            9286,
            8767,
            8785,
            9171,
            9177,
            9184,
            8813,
            8841,
            8869,
            8890,
            8912,
            8926,
            8939,
            9339,
            8967,
            8995,
            9023,
            9051,
            9394,
            9422,
            9450,
            9478,
            9506,
            9534,
            9562,
            9590,
            9618,
            9646,
            9654,
            9682,
            9710,
            9738,
            9766,
            9770,
            9784,
            9791,
            9799,
            9804,
            9821,
            9849,
            9893,
            9910,
            9930,
            9948,
            9962,
            9983,
            10007,
            10035,
            10039,
            10044,
            9865,
            10053,
            10081,
            10109,
            10137,
            10165,
            10193,
            10220,
        ):
            with self.subTest(path=line):
                anchor = f"PATHS.txt#L{line}"
                self.assertIn(anchor, self.en)
                with self.assertRaisesRegex(ValueError, "misdirected dependency"):
                    check_run_links(
                        self.en.replace(anchor, f"PATHS.txt#L{line - 2}"),
                        trace,
                        "Markdown",
                    )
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
            "theorem isolated_pair {s b c",
            "theorem propagate (h",
            "theorem real_test",
            "theorem shear_gain (K",
            "theorem from_rods",
            "theorem closed_system",
            "theorem realized (hg",
            "theorem power_test",
            "theorem two_histories",
            "theorem timed {G",
            "theorem optimal {G",
            "theorem characteristic (K",
            "theorem transfer (s t : Time)",
            "theorem single (s t : Time)",
            "theorem distinct {G : ℝ}",
            "theorem early_limit (G",
            "theorem no_factor (h : p",
            "theorem indistinguishable {ε",
            "theorem unavoidable {G",
            "theorem full (s t : Time)",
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
            "15,221",
            "10,659",
            "8,412 paths",
            "181 exact",
            "/ 90",
            "/ 80",
            "/ 86",
            "/ 194",
            "/ 130",
            "/ 341",
            "/ 96",
            "/ 520",
            "/ 481",
        ]:
            with self.subTest(number=number):
                self.assertIn(number, self.en)
                with self.assertRaisesRegex(ValueError, "verification counts"):
                    self.compare(en=self.en.replace(number, "999", 1))

    def test_missing_size_section(self) -> None:
        pieces = self.en.strip().split("\n\n---\n\n")
        self.assertIn("D.6　", pieces[245])
        with self.assertRaisesRegex(ValueError, "480 aligned"):
            self.compare(en="\n\n---\n\n".join(pieces[:245] + pieces[246:]))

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
            ("DIRECTIONAL.txt", (36, 341)),
            ("KASNER.txt", (15, 96)),
            ("INTRINSIC.txt", (39, 520)),
            ("REACTION.txt", (37, 481)),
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
            "DIRECTIONAL.txt",
            "KASNER.txt",
            "INTRINSIC.txt",
            "REACTION.txt",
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

    def test_directional_shared_mutations(self) -> None:
        """Reject identical errors in both languages, including a quantifier."""
        from editions import check_rates, FORMULA

        defects = {
            221: ("192", "191"),
            224: ("1/2", "1/3"),
            226: (r"\infty.", "0."),
            229: ("8C", "4C"),
            233: (r"\overline", r"\underline"),
            243: (r"\tfrac2{15}", r"\tfrac4{15}"),
            248: ("D_c I_s", "I_s"),
            250: ("D_0-D_", "D_0+D_"),
            251: ("3\\left", "6\\left"),
            253: ("225", "224"),
            259: (r"-\det", r"+\det"),
            262: (r"\inf", r"\sup"),
            269: (r"\le3q", r"\le2q"),
            275: ("-(i/s_1", "+(i/s_1"),
            286: (r"|\Psi|", r"\Psi"),
            287: ("3/2", "1/2"),
            296: ("V-U", "U-V"),
            305: ("r^2E", "rE"),
            311: ("-W", "+W"),
            317: ("-UW", "+UW"),
            320: ("J(s)+", "J(s)-"),
            323: ("2y^2", "3y^2"),
            331: (r"+\infty", "0"),
            333: (r"\Lambda-W", r"\Lambda+W"),
            334: (r"\forall t", r"\exists t"),
            337: ("7V-5U", "5V-7U"),
            343: ("16Y-X", "16Y+X"),
            345: ("189", "188"),
            346: ("31q", "32q"),
            349: ("160", "159"),
            350: ("128", "129"),
            351: ("128", "256"),
            353: ("256", "128"),
            354: ("158879", "158878"),
        }
        for doc in (self.zh, self.en):
            tags = {
                int(m[1]): v
                for v in FORMULA.findall(doc)
                if (m := re.search(r"\\tag\{(\d+)\}", v))
            }
            for n, (old, new) in defects.items():
                with self.subTest(eq=n):
                    self.assertIn(old, tags[n])
                    bad = tags[n].replace(old, new, 1)
                    with self.assertRaisesRegex(
                        ValueError, rf"transcription in \({n}\)"
                    ):
                        check_rates(doc.replace(tags[n], bad))

    def test_directional_paths_and_counts(self) -> None:
        from editions import TRACE_ROOTS, check_run_links

        trace = (check.ROOT / "PATHS.txt").read_text("utf-8")
        added = dict(TRACE_ROOTS[33:114])
        self.assertEqual(len(added), 81)
        self.assertEqual(
            added,
            {
                check.ENTRY[k]: n
                for k, n in check.PROOF_LINKS.items()
                if check.ENTRY[k].startswith("Directional.")
            },
        )
        for language, label in ((self.en, "21 paths"), (self.zh, "21 条路径")):
            old = f"[{label}]"
            new = old.replace("21", "20")
            self.assertIn(old, language)
            with self.assertRaisesRegex(ValueError, "printed path count"):
                check_run_links(language.replace(old, new), trace, "Markdown")

    def test_directional_consumers(self) -> None:
        apps = (check.ROOT / "Applications.lean").read_text("utf-8")
        additional = (
            "bounded_contacts",
            "geometric_cascade",
            "one_bit",
            "delayed_branch",
            "trace_free_record",
            "six_settings",
            "without_reference",
            "error_one_tenth",
            "oblique_projector",
            "same_filter",
            "band_example",
            "no_precision",
            "worst_filter",
            "vacuum_ratio_nine",
            "no_tenfold_bound",
            "static_two_scans",
            "shear_source_is_zero",
            "no_vacuum_rest",
            "nonstationary_source",
            "static_finite",
            "finite_cusp",
            "single_radius",
            "same_saved_sum",
            "no_interval",
            "zero_shear_power",
            "constancy_from_readings",
            "radius_blind",
            "third_reading",
            "temporal_factor",
        )
        self.assertEqual(check.APPLICATIONS[48:77], additional)
        for name in additional:
            with self.subTest(example=name):
                self.assertEqual(apps.count(f"#print axioms {name}\n"), 1)
                self.assertRegex(apps, rf"theorem {name}\b")

    def test_directional_figures(self) -> None:
        import xml.etree.ElementTree as ET
        from directional_plots import figures

        output = figures()
        expected = (
            "branch",
            "cascade",
            "frame",
            "quantum",
            "scans",
            "pair",
            "zero",
            "static",
            "temporal",
        )
        self.assertEqual(
            [p.stem for p in output], ["directional-" + s for s in expected]
        )
        for path, svg in output.items():
            self.assertEqual(path.read_bytes(), svg.encode("utf-8"))
            root = ET.fromstring(svg)
            self.assertTrue(root.tag.endswith("}svg"))
            self.assertNotRegex(svg.lower(), r"\b(?:nan|inf)\b")
            with self.assertRaisesRegex(ValueError, "figure"):
                self.compare(en=self.en.replace(path.name, "gate.svg"))

    def test_branch_force_at_delay(self) -> None:
        from fractions import Fraction as Q

        for u in [Q(0), Q(1, 10000), Q(1, 20), Q(1), Q(7, 2)]:
            h, y = -1 - Q(8, 7) * u**7, 4 * u**3
            potential = 3 * h * h - 8 * u**6
            floor = Q(192, 49) * u**14 + Q(8, 7) * (u - 1) ** 2 * sum(
                (j + 1) * u**j for j in range(6)
            )
            self.assertEqual(potential - Q(13, 7), floor)
            self.assertGreaterEqual(floor, 0)
            self.assertEqual(y * y / 2 + potential, 3 * h * h)
            # For u>0 use dV/dφ = (dV/du)/(4u³), extended by zero.
            force = -12 * h * u**3 - 12 * u**2
            self.assertEqual(-3 * h * y - force, 12 * u**2)
            self.assertEqual(-8 * u**6, -y * y / 2)
        for k in (100, 1000, 10000):
            u = Q(1, k)
            force = -12 * (-1 - Q(8, 7) * u**7) * u**3 - 12 * u**2
            self.assertGreater(abs(force) / u**4, k**2)

    def test_response_budget_tails(self) -> None:
        from fractions import Fraction as Q

        # Dyadic blocks of a linear budget each contribute at least 1/2.
        # The quadratic budget used here telescopes to a finite total.
        elapsed = Q(0)
        for k in range(10):
            p = 2**k
            self.assertGreaterEqual(sum(Q(1, j) for j in range(p, 2 * p)), Q(1, 2))
            elapsed += sum(Q(1, j * (j + 1)) for j in range(p, 2 * p))
            self.assertEqual(elapsed, 1 - Q(1, 2 * p))
        for n, m in [(1, 5), (7, 3), (11, 2)]:
            initial = n * 2**m
            self.assertEqual(initial // 2**m, n)
            total = sum(Q(1, 4 * j) for j in range(n + 1, initial + 1))
            self.assertGreaterEqual(total, Q(m, 8))

    def test_calibration_and_sharp_noise(self) -> None:
        from fractions import Fraction as Q

        for eps in (Q(0), Q(1, 1009), Q(1, 3), Q(13)):
            x = [Q(1, 10) + 3 * eps] * 5 + [Q(0)]
            y = [Q(1, 10) - 3 * eps] * 5 + [Q(0)]

            def distance(z, index=-1, sign=1):
                return (
                    sum((t - (sign if j == index else 0)) ** 2 for j, t in enumerate(z))
                    / 6
                )

            for i in range(-1, 6):
                self.assertEqual(abs(distance(x, i) - distance(y, i)), eps)
            diff = [a - b for a, b in zip(x, y)]
            squared_norm = Q(5, 4) * sum(u * u for u in diff) - sum(diff) ** 2 / 8
            self.assertEqual(squared_norm, Q(225, 2) * eps**2)
            for z in (x, y):
                base = Q(7, 19)

                def signal(k, s=1):
                    return base / (1 + distance(z, k, s))

                inverse = 3 * (1 / signal(0) + 1 / signal(0, -1) - 2 / signal(-1))
                self.assertEqual(inverse, 1 / base)
                decoded = [
                    (1 + 6 * base * (1 / signal(-1) - 1 / signal(j))) / 2
                    for j in range(6)
                ]
                self.assertEqual(decoded, z)

    def test_exact_quantum_endpoints(self) -> None:
        from fractions import Fraction as Q

        for q in (Q(0), Q(7, 10), Q(29, 16), Q(1025)):
            lower, upper = -15 * q / 4, 9 * q / 4
            for j in range(31):
                d = lower + Q(j, 30) * (upper - lower)
                u, v = (45 * q + 12 * d) / 32, (45 * q - 20 * d) / 32
                self.assertGreaterEqual(min(u, v), 0)
                self.assertEqual(Q(20, 3) * u + 4 * v, 15 * q)
                self.assertEqual(u - v, d)
            midpoint = (lower + upper) / 2
            for guess in (lower - 1, lower, midpoint, upper, upper + 1):
                worst = max(abs(guess - upper), abs(guess - lower))
                self.assertEqual(worst, 3 * q + abs(guess - midpoint))

    def test_static_sources_and_rates(self) -> None:
        from fractions import Fraction as Q

        for a, b in [(Q(2), Q(1)), (Q(3, 2), Q(3, 2)), (Q(6), Q(1, 9))]:
            x, y = 1 / a, b / a**2
            dust, light, lam = 2 * y**2, 2 * (x * x - y * y), 2 * x * x - y * y
            self.assertEqual(dust / 2 - lam + light, 0)
            self.assertEqual(4 * x * x - 2 * y * y, dust / 2 + lam + light)
            self.assertEqual(2 * y * y, dust / 2 + lam - light)
            self.assertGreater(y * y, 0)
            self.assertEqual(light == 0, a == b)
            self.assertEqual((a * b / 2) ** 3 * y**4, b**7 / (8 * a**5))
            if a == 2:
                self.assertEqual((dust, light, lam), (Q(1, 8), Q(3, 8), Q(7, 16)))

    def test_power_from_field_equations(self) -> None:
        from fractions import Fraction as Q
        from itertools import product

        for x, y, u, v, lam, light in product(
            [Q(1), Q(3, 2)],
            [Q(1, 3), Q(1)],
            [Q(-1), Q(0), Q(2)],
            [Q(-2), Q(0), Q(2)],
            [Q(0), Q(2, 3)],
            [Q(0), Q(7, 6)],
        ):
            dust = 4 * x * x - y * y + u * u + 2 * u * v - lam - light
            h, psi = 2 * u + v, y * y + u * v
            du = lam - 4 * x * x + 2 * y * y - h * u + dust / 2 + light
            dv = lam - 2 * y * y - h * v + dust / 2 - light
            dy = y * (v - 2 * u)
            change = 2 * y * dy + du * v + u * dv
            result = Q(3, 2) * (u + v) * psi + change
            power = u * (lam - light) + (v - u) * (Q(3, 2) * psi + 3 * y * y - dust / 2)
            self.assertEqual(result, power)

    def test_vacuum_critical_cases(self) -> None:
        from fractions import Fraction as Q

        # (x², y², U, V) on the constraint. Each stationary branch
        # and a genuine cusp occur. g controls the derivative of E².
        for x, y, u, v in [
            (Q(1), Q(7), Q(1), Q(1)),
            (Q(3, 2), Q(1), Q(1), Q(-3)),
            (Q(1, 2), Q(1), Q(1), Q(-1)),
        ]:
            self.assertEqual(4 * x - y + u * u + 2 * u * v, 0)
            psi, delta, level = y + u * v, v - u, 3 * y + u * v
            dp = -3 * u * psi + 3 * delta * y
            dd = 4 * (x - y) - (2 * u + v) * delta
            dl = -3 * u * level + (7 * v - 5 * u) * y
            dg = dp * delta * level + psi * dd * level + psi * delta * dl
            self.assertEqual(psi * delta * level, 0)
            if psi == 0:
                self.assertNotEqual(dp, 0)
                self.assertGreater(dg, 0)
            else:
                self.assertLess(dg, 0)

    def test_proper_time_inversion(self) -> None:
        """Build a Taylor jet directly from both vacuum accelerations."""
        from fractions import Fraction as Q
        from math import isqrt

        def coefficients(scale, r):
            # Lists store Taylor coefficients, with factorials divided out.
            x, y = [1 / scale**2], [1 / scale**2]
            u, v = [r / scale], [-(3 + r * r) / (2 * r * scale)]

            def mul(a, b, k):
                return sum(a[m] * b[k - m] for m in range(k + 1))

            for k in range(3):
                j = k + 1
                uv = mul(u, v, k)
                du = -4 * x[k] + 2 * y[k] - 2 * mul(u, u, k) - uv
                dv = -2 * y[k] - 2 * uv - mul(v, v, k)
                dx = -2 * mul(u, x, k)
                dy = 2 * mul(v, y, k) - 4 * mul(u, y, k)
                for seq, value in zip((x, y, u, v), (dx, dy, du, dv)):
                    seq.append(value / j)
            mean = [(2 * a + b) / 3 for a, b in zip(u, v)]
            shear = [(a - b) / 3 for a, b in zip(u, v)]
            return [
                j * (mul(mean, mean, k) + Q(4, 5) * mul(shear, shear, k))
                for k, j in enumerate((1, 1, 2, 6))
            ]

        seen = set()
        for scale in (Q(1), Q(2), Q(3, 7)):
            for r in (Q(1), Q(2), Q(-3, 7), Q(6), Q(24)):
                values = coefficients(scale, r)
                q, f, g, third = values
                twin = coefficients(scale, -1 / r)
                self.assertEqual(values[:3], twin[:3])
                # Keep the 1/a² factor in (350). Equation (353) fixes a = 1.
                gap = 256 * ((r + 1 / r) / (2 * scale)) ** 3 / scale**2
                self.assertEqual(third - twin[3], gap)
                if r == 1 and scale == 2:
                    self.assertEqual(gap, 8)
                mid = 31 * q / 63
                disc = mid**2 + (15 * q * q - 2 * g) / 189
                root = Q(isqrt(disc.numerator), isqrt(disc.denominator))
                self.assertEqual(root * root, disc)
                candidates = {
                    v for v in (mid + root, mid - root) if 0 <= v and 9 * v < 5 * q
                }
                if r == 6 and scale == 1:
                    self.assertEqual(q, Q(1289, 80))
                    self.assertEqual(candidates, {Q(1225, 144), Q(37043, 5040)})
                seen.add(len(candidates))
                squares = [v for v in candidates if v * (11 * q - 9 * v) ** 2 == f * f]
                self.assertEqual(len(squares), 1)
                u = squares[0]
                x, t = (5 * q - 9 * u) / 4, -f / (11 * q - 9 * u)
                w = u + x
                t1, w1 = -u - 2 * w, -6 * t * w
                t2 = -2 * t * t1 - 2 * w1
                w2 = -16 * w * x - 6 * (t1 * w + t * w1)
                t3 = -2 * (t1 * t1 + t * t2) - 2 * w2
                even = 208 * t * w * x - 6 * (t2 * w + 2 * t1 * w1 + t * w2)
                base = 6 * t1 * t2 + 2 * t * t3 + Q(4, 5) * even
                z = (third - base) / (128 * x * w)
                self.assertEqual(x, 1 / scale**2)
                self.assertEqual(t + z, r / scale)
                self.assertEqual(t - 2 * z, -(3 + r * r) / (2 * r * scale))
                self.assertEqual(abs(x + (t + z) * (t - 2 * z)), x * (1 + r * r) / 2)
                if scale == 1 and r == 2:
                    self.assertEqual(
                        values, [Q(29, 16), Q(-357, 32), Q(11463, 128), Q(-94879, 128)]
                    )
                    self.assertEqual(twin[-1], Q(-158879, 128))
        self.assertEqual(seen, {1, 2})

    def test_temporal_plot_against_derivatives(self) -> None:
        from directional_plots import trajectory

        for r, third in ((2, -94879 / 128), (-0.5, -158879 / 128)):
            rows = trajectory(r)
            self.assertEqual(len(rows), 201)
            self.assertEqual(rows, sorted(rows))
            h, f, residual = rows[100]
            self.assertEqual((h, f, residual), (0, 29 / 16, third / 6))
            # Central differences use the two sides. Ignore the plotted center.
            t = rows[101][0]
            self.assertAlmostEqual(rows[99][0], -t)
            slope = (rows[101][1] - rows[99][1]) / (2 * t)
            self.assertAlmostEqual(slope, -357 / 32, delta=0.0001)
            d3 = 3 * (rows[99][2] + rows[101][2])
            self.assertAlmostEqual(d3, third, delta=0.02)
            self.assertTrue(all(1.15 < q < 2.7 and -270 < e < -80 for _, q, e in rows))

    def test_kasner_shared_formula_drift(self) -> None:
        """A matched change in both translations must still fail."""
        from editions import FORMULA, check_rates

        defects = {
            356: ("12", "6"),
            362: ("pq", "pr"),
            366: ("3+2", "3-2"),
            367: (r"<S_\lambda", r"\le S_\lambda"),
            371: ("+rs", "-rs"),
            375: ("H_3-H_1", "H_3+H_1"),
            376: ("0<E_u", "0=E_u"),
            383: ("4r-p", "4r+p"),
            391: ("u^2", "u^3"),
            398: ("72", "36"),
            400: ("36", "18"),
        }
        for doc in (self.zh, self.en):
            tags = {
                int(m[1]): token
                for token in FORMULA.findall(doc)
                if (m := re.search(r"\\tag\{(\d+)\}", token))
            }
            for n in range(355, 401):
                with self.subTest(eq=n):
                    text = tags[n]
                    source, replacement = defects.get(n, ("$$\n", "$$\n-"))
                    self.assertIn(source, text)
                    with self.assertRaisesRegex(
                        ValueError, rf"transcription in \({n}\)"
                    ):
                        check_rates(
                            doc.replace(text, text.replace(source, replacement, 1))
                        )

    def test_kasner_dependencies(self) -> None:
        from editions import TRACE_ROOTS, check_run_links

        paths = dict(TRACE_ROOTS[114:145])
        self.assertEqual(len(paths), 31)
        self.assertEqual(sum(paths.values()), 220)
        self.assertEqual(
            paths,
            {
                check.ENTRY[k]: n
                for k, n in check.PROOF_LINKS.items()
                if check.ENTRY[k].startswith("Kasner.")
            },
        )
        trace = (check.ROOT / "PATHS.txt").read_text("utf-8")
        self.assertEqual(paths["Kasner.full"], 20)
        for doc, label in ((self.zh, "20 条路径"), (self.en, "20 paths")):
            start = doc.index("### E.31　")
            damaged = doc[:start] + doc[start:].replace(label, "19", 1)
            with self.assertRaisesRegex(ValueError, "printed path count"):
                check_run_links(damaged, trace, "Markdown")

            for name in ("Readout.lean", "readout.py", "READOUT.txt"):
                damaged = doc.replace("/" + name, "/missing-" + name)
                with self.assertRaisesRegex(ValueError, "receiver reference"):
                    check_run_links(damaged, trace, "Markdown")

    def test_kasner_consumers(self) -> None:
        expected = (
            "three_scalars",
            "orientation_at_two",
            "proper_scales",
            "graph_coverage",
            "endpoint_value",
            "vacuum_decay",
            "initial_power",
            "hundredfold",
            "parallel_at_one",
            "every_time",
            "one_more_signal",
            "no_estimate",
            "precision_limit",
            "one_sample_bound",
            "all_samples_lower",
        )
        self.assertEqual(check.APPLICATIONS[77:92], expected)
        source = (check.ROOT / "Applications.lean").read_text("utf-8")
        for name in expected:
            self.assertEqual(source.count(f"#print axioms {name}\n"), 1)
            self.assertRegex(source, rf"theorem {name}\b")

    def test_kasner_rounding(self) -> None:
        from editions import kasner_table

        log = (check.ROOT / "KASNER.txt").read_text("utf-8")
        for doc in (self.zh, self.en):
            kasner_table(doc, log)
            for old, new in [
                ("0.51920540", "0.51920539"),
                ("42.775847", "42.775846"),
                ("$E_u(100)$", "$E_u(200)$"),
                ("| 1000 | 0.00280635", "| 2000 | 0.00280635"),
            ]:
                with self.subTest(old=old):
                    self.assertIn(old, doc)
                    with self.assertRaisesRegex(ValueError, "triaxial"):
                        kasner_table(doc.replace(old, new), log)
            with self.assertRaisesRegex(ValueError, "triaxial"):
                kasner_table(doc, log.replace("0.002339", "0.003339", 1))

    def test_kasner_figures_and_period(self) -> None:
        from math import pi
        import xml.etree.ElementTree as ET
        from kasner_plots import energy, figures, mass

        output = figures()
        self.assertEqual(
            [p.stem for p in output],
            ["kasner-graphs", "kasner-time", "kasner-precision"],
        )
        for name, content in output.items():
            self.assertEqual(name.read_bytes(), content.encode("utf-8"))
            self.assertTrue(ET.fromstring(content).tag.endswith("svg"))
        for u in (1.001, 2, 10, 1000):
            values = [mass(u, k * pi / 32) for k in range(65)]
            self.assertEqual(values[0], values[-1])
            self.assertEqual(min(values), values[32])
            self.assertLess(max(values), 0)
            self.assertAlmostEqual(
                sum(abs(b - a) for a, b in zip(values, values[1:])),
                energy(u, 1),
                places=12,
            )

    def test_kasner_moment_and_negative_root(self) -> None:
        from fractions import Fraction as F
        from kasner_plots import powers

        for u in (F(101, 100), F(2), F(5, 2), F(1000)):
            p, q, r = powers(u)
            self.assertTrue(q < 0 < p < r < 1)
            self.assertEqual(r / p, u)
            self.assertEqual(p * q * r, q**3 - q**2)
            for x in (F(1, 17), F(1), F(100)):
                for coeff in (0, F(1, 3), 1, F(1000)):
                    h = [x * k + coeff * (x * k) ** 2 for k in (p, q, r)]
                    value = (sum(h) ** 2 + 2 * sum(k * k for k in h)) / 15
                    b = x * x * (1 + coeff * x) ** 2 / 5
                    c = 4 * coeff * x**3 * (3 + 2 * coeff * x) / 15
                    self.assertEqual(value, b + c * p * q * r)
                    self.assertTrue(
                        0 <= 1 / (1 + value) - 1 / (1 + b) <= F(8, 3) / u**2
                    )
                    if coeff:
                        self.assertEqual((value - b) / c, q**3 - q**2)
                    else:
                        self.assertEqual(value, x * x / 5)

    def test_kasner_time_comparison(self) -> None:
        from kasner_plots import powers, energy

        for u in (1.001, 2, 5, 200):
            p, q, r = powers(u)
            gamma = (1 - r + 4 * p) / 2
            d = (1 + 3 * r) / 2
            self.assertLess(0, gamma)
            self.assertAlmostEqual(d - gamma, 2 * (r - p), places=13)
            for s, t in [(0.1, 0.4), (0.4, 1), (1, 13), (13, 50)]:
                ratio = energy(u, t) / energy(u, s)
                self.assertLess(ratio, 1)
                self.assertGreaterEqual(ratio + 1e-12, (s / t) ** d)
                self.assertLessEqual(ratio - 1e-12, (s / t) ** gamma)

    def test_kasner_absolute_and_relative_precision(self) -> None:
        from math import pi, sqrt
        from kasner_plots import powers, energy, factors

        a, b = factors(1)
        common = pi**1.5 * (a + b)
        floor = pi**1.5 * b / 18
        for eps in (0.75, 1e-3, 1e-8, 1e-16):
            u = sqrt(3 / eps)
            eu = energy(u, 1)
            v = max(u + 1, 100 * common / eu)
            ev = energy(v, 1)
            self.assertGreater(eu, 99 * ev)
            self.assertGreater(eu - ev, floor / 2 * sqrt(eps / 3))
            self.assertLessEqual(eu - ev, 2 * common * sqrt(5 * eps))
            for k in (u, v):
                p, q, r = powers(k)
                loss = -4 * p * q * r / 3
                # Evaluate the difference without subtracting near-equal numbers.
                self.assertLess(loss / ((9 / 5) * (9 / 5 - loss)), eps)

    def test_intrinsic_all_displays(self) -> None:
        """A common transcription error should fail even in parallel editions."""
        from editions import FORMULA, check_rates

        changes = {
            403: ("-H", "+H"),
            405: ("1+D_c", "2+D_c"),
            407: ("-D", "+D"),
            438: ("6", "7"),
            561: ("-u", "+u"),
            572: ("59", "95"),
            574: ("R^6", "R^5"),
            575: ("i-I_t", "i+I_t"),
            582: ("30375", "30376"),
            585: ("R(t,", "A(t,"),
        }
        for article in (self.zh, self.en):
            formulas = {
                int(m[1]): t
                for t in FORMULA.findall(article)
                if (m := re.search(r"\\tag\{(\d+)\}", t))
            }
            for n in range(401, 587):
                with self.subTest(equation=n):
                    token = formulas[n]
                    old, new = changes.get(n, ("$$\n", "$$\n-"))
                    self.assertIn(old, token)
                    with self.assertRaisesRegex(
                        ValueError, rf"transcription in \({n}\)"
                    ):
                        check_rates(article.replace(token, token.replace(old, new, 1)))

        from editions import check_displays

        for typ in self.typ:
            check_displays(typ)
            for i in (1, 245, 400, 401, 414, 438, 458, 506, 543, 572, 575, 586):
                before = f'#numberedeq("{i}")[$ '
                self.assertIn(before, typ)
                with self.assertRaisesRegex(
                    ValueError, rf"Typst transcription changed in \({i}\)"
                ):
                    check_displays(typ.replace(before, before + "-", 1))

    def test_intrinsic_dependency_roots(self) -> None:
        from editions import TRACE_ROOTS, check_run_links

        expected = {
            check.ENTRY[k]: n
            for k, n in check.PROOF_LINKS.items()
            if check.ENTRY[k].startswith("Intrinsic.")
        }
        self.assertEqual(len(expected), 177)
        self.assertEqual(sum(expected.values()), 3114)
        self.assertEqual(expected, dict(TRACE_ROOTS[145:322]))
        self.assertEqual(expected["Intrinsic.Spherical.Body.Model.whole"], 53)
        self.assertEqual(expected["Intrinsic.Spherical.Dust.observed"], 87)
        trace = (check.ROOT / "PATHS.txt").read_text("utf-8")
        for doc, lang in [(self.zh, "条路径"), (self.en, "paths")]:
            pos = doc.index("### F.137　")
            mutation = doc[:pos] + doc[pos:].replace("87 " + lang, "86 " + lang)
            with self.assertRaisesRegex(ValueError, "printed path count"):
                check_run_links(mutation, trace, "Markdown")
            for filename in (
                "TwoSphere.lean",
                "two_sphere.py",
                "two-sphere.html",
                "TWO-SPHERE.txt",
                "TWO-SPHERE.md" if doc == self.zh else "TWO-SPHERE.en.md",
            ):
                self.assertEqual(doc.count("/" + filename), 1)
                mutation = doc.replace("/" + filename, "/moved_" + filename)
                with self.assertRaisesRegex(ValueError, "two-sphere"):
                    check_run_links(mutation, trace, "Markdown")
            for filename in (
                "ScaleTest.lean",
                "SCALE.txt",
                "SCALE.md" if doc == self.zh else "SCALE.en.md",
            ):
                self.assertEqual(doc.count("/" + filename), 1)
                mutation = doc.replace("/" + filename, "/moved_" + filename)
                with self.assertRaisesRegex(ValueError, "scale supplement"):
                    check_run_links(mutation, trace, "Markdown")
            for filename in (
                "Laboratory.lean",
                "LABORATORY.txt",
                "LABORATORY.md" if doc == self.zh else "LABORATORY.en.md",
            ):
                self.assertEqual(doc.count("/verification/" + filename), 1)
                mutation = doc.replace(
                    "/verification/" + filename, "/verification/moved_" + filename
                )
                with self.assertRaisesRegex(ValueError, "laboratory supplement"):
                    check_run_links(mutation, trace, "Markdown")
            zh_name, en_name = "TWO-SPHERE.md", "TWO-SPHERE.en.md"
            bad = (
                doc.replace(zh_name, en_name)
                if doc == self.zh
                else doc.replace(en_name, zh_name)
            )
            with self.assertRaisesRegex(ValueError, "two-sphere guide"):
                check_run_links(bad, trace, "Markdown")

    def test_intrinsic_outside_library(self) -> None:
        expected = (
            "all_orders",
            "no_jet_forecast",
            "late_geometry",
            "broken_reference",
            "arbitrary_bias",
            "minus_reflection",
            "rank_one_recovered",
            "chosen_bias",
            "meter_scale",
            "strict_bias",
            "total_on_zero",
            "two_cylinders",
            "graph_shorter",
            "star_outer",
            "core_lower",
            "no_added_energy",
            "same_infinity",
            "radial_reversal",
            "nonnegative_shell",
            "cap_optimum",
            "reject_quarter",
            "new_vacuum",
            "sharp_limit",
            "unbiased_radius",
            "actual_flat",
            "spin_signal",
            "qubit_eighth",
            "ports_only",
            "operator_check",
            "lost_quarter",
            "two_arms",
            "sharp_floor",
            "floor_everywhere",
            "remote_flat_iff",
            "no_finite_report",
            "flat_universal",
            "static_diagnosis",
            "steps64",
            "unbiased_steps",
            "admissible_control",
            "closed_loop",
            "boost_handshake",
            "point_only_fails",
            "eightfold",
            "remote_unbounded",
            "adaptive_tail",
            "moving_bias",
            "sharp_corner",
            "two_intervals",
            "center_unique",
            "same_mean",
            "no_tail_bound",
            "measured_outer",
            "some_source",
            "varies_inside",
            "dust_positive",
            "net_normalized",
            "rate_signs",
            "two_dust_times",
        )
        self.assertEqual(check.APPLICATIONS[92:151], expected)
        self.assertEqual(len(expected), 59)
        self.assertEqual(len(check.APPLICATIONS), len(set(check.APPLICATIONS)))

    def test_intrinsic_rounding(self) -> None:
        from editions import intrinsic_values

        log = (check.ROOT / "INTRINSIC.txt").read_text("utf-8")
        for article in (self.zh, self.en):
            intrinsic_values(article, log)
            for old in (
                "0.495966",
                "0.961103",
                "0.991406",
                "0.3788",
                "0.0337119341563786",
            ):
                with self.subTest(value=old):
                    with self.assertRaisesRegex(ValueError, "Numerical mismatch"):
                        intrinsic_values(article.replace(old, "0"), log)
            for t in ("0.1", "1.0", "10.0"):
                for method in ("Whole dust", "Cubic label scan", "Exterior sphere"):
                    label = f"{method} at time {t}  "
                    damaged = log.replace(label + "0.", label + "1.")
                    with self.assertRaisesRegex(ValueError, "dust archive"):
                        intrinsic_values(article, damaged)

    def test_intrinsic_figures(self) -> None:
        from xml.etree import ElementTree as XML
        from intrinsic_plots import figures

        images = figures()
        self.assertEqual(len(images), 6)
        for filename, data in images.items():
            tree = XML.fromstring(data)
            self.assertEqual(tree.attrib["viewBox"], "0 0 720 246")
            self.assertTrue(tree.findtext("{*}desc"))
            self.assertEqual(filename.read_bytes(), data.encode("utf-8"))
            self.assertNotIn("nan", data.lower())
            for node in tree.findall(".//{*}polyline"):
                for pair in node.attrib["points"].split():
                    x, y = map(float, pair.split(","))
                    self.assertTrue(0 <= x <= 720 and 0 <= y <= 246, (filename, pair))

    def test_intrinsic_caps_endpoint_cost(self) -> None:
        from math import pi

        optimum = 12 * pi / (3 * pi + 4)
        delta = (3 * pi - 4) / (3 * pi + 4)

        def penalty(w):
            return max(abs(w * 2 / (3 * pi) - 1), abs(w / 2 - 1))

        self.assertAlmostEqual(1 - optimum * 2 / (3 * pi), delta)
        self.assertAlmostEqual(optimum / 2 - 1, delta)
        for i in range(-500, 501):
            if i:
                self.assertGreater(penalty(optimum + i / 10000), delta)

    def test_intrinsic_shell_differentiation(self) -> None:
        """An independent exact radial calculation on rational samples."""
        from fractions import Fraction as Q

        for i in range(1, 10):
            x = Q(i, 10)
            f = x - 2 * x**3 / 3 + x**5 / 5
            fp = (1 - x * x) ** 2
            for w in (Q(1), Q(4, 3), Q(10)):
                r = f * w * w
                u = Q(2, 3) / w**3
                a = fp * w * w + 2 * x * r * u
                h = u - 3 * x * r * u * u / a
                cost = a * r * r * (u * u + 2 * h * u) / 2
                self.assertEqual(cost, 2 * f * f * fp / 3)
                self.assertGreater(cost, 0)
                self.assertEqual(r**3 * u * u / 2, 2 * f**3 / 9)

    def test_intrinsic_reference_residual(self) -> None:
        """Perturb a stored reference without changing the present experiment."""
        from fractions import Fraction as Q

        for r in (Q(1, 8), Q(2), Q(64)):
            for e in (Q(0), Q(2, 15), Q(3)):
                for g in (Q(1), Q(2, 5)):
                    p = 2 * g * e / r**3
                    current = Q(3, 8)
                    s = current / (1 + Q(9, 5) * p * p)
                    o = current - s
                    self.assertEqual(r**6 * o / s, Q(36, 5) * (g * e) ** 2)
                    for i in (current / 2, current, current * 2):
                        lhs = r**6 * (i / s - 1) - Q(36, 5) * (g * e) ** 2
                        self.assertEqual(lhs, r**6 * (i - current) / s)
                        self.assertEqual(lhs == 0, i == current)

    def test_intrinsic_counterexample_projector(self) -> None:
        """Rank-one signals coincide at zero shift. A second shift separates."""
        from fractions import Fraction as Q

        def cofactor(h):
            a, b, c = h
            return (b * c, a * c, a * b)

        for s in (Q(-2), Q(1), Q(9, 5)):
            h = (s, Q(0), Q(0))
            self.assertEqual(cofactor(h), cofactor((0, 0, 0)))
            adjusted = [x - 1 for x in cofactor([x + 1 for x in h])]
            self.assertEqual(tuple(sum(adjusted) / 2 - x for x in adjusted), h)

    def test_intrinsic_comparator_standards(self) -> None:
        from math import sqrt

        for m in (-4, -1, 0, 1, 4):
            for v in (0, 1, 5):

                def reading(k):
                    return sqrt((abs(m) + k) ** 2 + v) - k

                for k in (1, 2, 3):
                    self.assertGreaterEqual(reading(k), 0)
                    if v:
                        self.assertLess(reading(k), reading(0))
                    else:
                        self.assertEqual(reading(k), abs(m))

    def test_intrinsic_vacuum_length_obstruction(self) -> None:
        """At fixed tidal section the masses need not agree."""
        from fractions import Fraction as Q

        p = Q(1, 20)
        masses = []
        for r in (Q(1), Q(2)):
            m = r**3 * p / 2
            q2 = 1 - 2 * m / r
            dx2 = 9 * p**2 * q2 / r**2
            recovered = p + dx2 / (9 * p**2)
            self.assertEqual(recovered, 1 / r**2)
            masses.append(m)
        self.assertEqual(masses[1], 8 * masses[0])

    def test_intrinsic_rectangular_reports(self) -> None:
        from fractions import Fraction as Q

        lo, hi = Q(4, 100), Q(48, 100)
        c = (lo + hi) / 2
        for ip in range(8, 13):
            for iden in range(5, 11):
                p = Q(ip, 100)
                d = Q(iden, 10)
                mass = p / (2 * d**3)
                self.assertLessEqual(2 * p, d * d)
                self.assertLessEqual(abs(mass - c), Q(22, 100))
        self.assertEqual(c, Q(26, 100))

    def test_intrinsic_bias_tail(self) -> None:
        """The rationalized expression keeps the small vacuum tail visible."""
        from math import sqrt

        def cost(r, k):
            v = 36 / 5 * (0.25 / r**3) ** 2
            return r * r * v / (2 * sqrt(1 - 0.5 / r) * (sqrt(k * k + v) + k))

        r = 2**20
        for k, power in [(0, 1), (1, 4)]:
            self.assertAlmostEqual(cost(r, k) / cost(2 * r, k), 2**power, places=5)
        self.assertAlmostEqual(
            cost(r, 1 / r**2) / cost(2 * r, 1 / (2 * r) ** 2), 4, places=5
        )

    def test_intrinsic_changed_register(self) -> None:
        """Dropping a Jacobian can change a scan even at full coverage."""
        from fractions import Fraction as Q

        plain = sum(Q(2 * i - 1, 2 * 128**2) for i in range(1, 129))
        relabeled = sum(Q(i**6 - (i - 1) ** 6, 2 * 128**6) for i in range(1, 129))
        wrong = Q(1, 4)
        self.assertEqual(plain, relabeled)
        self.assertNotEqual(plain, wrong)

    def test_reaction_dependency_roots(self) -> None:
        from editions import TRACE_ROOTS, check_run_links

        expected = {
            check.ENTRY[k]: n
            for k, n in check.PROOF_LINKS.items()
            if check.ENTRY[k].startswith("Reaction.")
        }
        self.assertEqual(len(expected), 186)
        self.assertEqual(sum(expected.values()), 3344)
        self.assertEqual(dict(TRACE_ROOTS[322:]), expected)
        trace = (check.ROOT / "PATHS.txt").read_text("utf-8")
        for title in (
            "Cell.iff_test",
            "Cell.Family.chain",
            "Closed.Orbit.from_information",
            "Coherent.Motion.stationary",
            "Release.failure",
            "Tail.comparison",
        ):
            self.assertEqual(expected["Reaction." + title], 26)
        for doc, unit in ((self.zh, "条路径"), (self.en, "paths")):
            pos = doc.index("### G.65　")
            before = "26 " + unit
            self.assertIn(before, doc[pos:])
            changed = doc[:pos] + doc[pos:].replace(before, "25 " + unit, 1)
            with self.assertRaisesRegex(ValueError, "printed path count"):
                check_run_links(changed, trace, "Markdown")
            with self.assertRaisesRegex(ValueError, "REACTION.txt"):
                check_run_links(
                    doc.replace("REACTION.txt", "other.txt"), trace, "Markdown"
                )

    def test_reaction_applications(self) -> None:
        expected = (
            "reaction_jump",
            "moving_inside",
            "response_zero",
            "estimate_both",
            "change_stress_only",
            "axes_sufficient",
            "no_geometry_test",
            "zero_precession",
            "separated_slopes",
            "same_ensemble",
            "reference_does_not_fix_branch",
            "first_cost",
            "shift_slope",
            "entangled_change",
            "positive_jordan_record",
            "copies_needed",
            "attains_four",
            "invertible_amplitude",
            "restore_joint",
            "complete_access",
            "stress_present",
            "lack_of_commutation",
            "two_readings",
            "gravitational_units",
            "two_ratios",
            "unit_reference",
            "model_positive",
            "at_rest_once",
            "noise_invariant",
            "round_work",
            "same_information",
            "different_backgrounds",
            "phase_at_start",
            "time_dependent",
            "invariant_slope",
            "restless",
            "fixed_volume",
            "small_body",
            "small_G",
            "weighed",
            "deficit_detected",
            "binding_amount",
            "spin_prepared",
            "first_slice",
            "cloud_initial",
            "cloud_conservation",
            "external_reception",
            "thin_and_thick",
            "decay_only",
            "uniform_device",
            "measured_cylinder",
            "uniform_flat_read",
            "no_finite_cylinder",
            "additive_cylinder",
            "laboratory_law",
            "laboratory_cycle",
            "levels_visible",
            "levels_hidden",
            "gate_closed",
            "spin_removal",
            "exact_gate",
            "gate_margin",
            "midpoint_ambiguity",
            "near_failure",
            "same_high_order",
            "restricted_start",
            "joint_start",
            "restricted_later",
            "changed_total",
            "cannot_forecast",
        )
        self.assertEqual(len(expected), 70)
        self.assertEqual(check.APPLICATIONS[151:], expected)
        source = (check.ROOT / "Applications.lean").read_text("utf-8")
        for name in expected:
            self.assertEqual(source.count("#print axioms " + name + "\n"), 1)

    def test_reaction_display_mutations(self) -> None:
        from editions import check_rates, check_displays

        for text in (self.en, self.zh):
            for i in range(587, 709):
                marker = rf"\tag{{{i}}}"
                self.assertEqual(text.count(marker), 1)
                with self.assertRaisesRegex(ValueError, rf"transcription in \({i}\)"):
                    check_rates(text.replace(marker, "+1" + marker))
        for text in self.typ:
            for i in range(587, 709):
                marker = f'#numberedeq("{i}")['
                self.assertEqual(text.count(marker), 1)
                with self.assertRaisesRegex(ValueError, rf"changed in \({i}\)"):
                    check_displays(text.replace(marker, marker + "-"))

    def test_reaction_numerical_mutations(self) -> None:
        from editions import reaction_values

        log = (check.ROOT / "REACTION.txt").read_text("utf-8")
        for doc in (self.zh, self.en):
            reaction_values(doc, log)
            for before, after in [
                ("0.00104683", "0.00104684"),
                ("4.01757997", "4.01757996"),
                ("0.136711", "0.136710"),
                ("0.067424", "0.067425"),
                ("Z_t>1", "Z_t>2"),
            ]:
                self.assertIn(before, doc)
                with self.assertRaises(ValueError):
                    reaction_values(doc.replace(before, after), log)
            for old in ("57 numerical", "4.01600599948824", "0.084279835390", "axial-"):
                self.assertIn(old, log)
                with self.assertRaises(ValueError):
                    reaction_values(doc, log.replace(old, "removed"))

    def test_reaction_rk_against_independent_log(self) -> None:
        from reaction_plots import trajectory, energy
        from math import sqrt

        log = (check.ROOT / "REACTION.txt").read_text("utf-8")
        for tag, data in [
            ("axial+", (0, 1)),
            ("axial-", (0, -1)),
            ("tilted+", (1 / sqrt(2), 0)),
            ("tilted-", (-1 / sqrt(2), 0)),
        ]:
            row = next(s.split() for s in log.splitlines() if s.strip().startswith(tag))
            xs = list(trajectory(*data, 0.00001, 100))
            t, state = xs[-1]
            val = energy(state)
            event = ((val - 9 / sqrt(5)) / t + 4 * sqrt(5)) ** 2
            self.assertAlmostEqual(val, float(row[2]), places=12)
            self.assertAlmostEqual(event, float(row[-1]), places=9)
            self.assertEqual(event > 1, tag.startswith("tilted"))

    def test_reaction_ode_invariants(self) -> None:
        from reaction_plots import trajectory
        from math import sqrt

        for d, z in [(0, 1), (0, -1), (0.25, sqrt(7 / 8)), (-0.25, -sqrt(7 / 8))]:
            for t, state in trajectory(d, z, 0.00025, 640):
                a, b, c, x, y, w, r, s, u = state
                self.assertGreater(min(a, b, c), 0)
                self.assertLess(abs(r * r + s * s + u * u - 1), 3e-10)
                self.assertLess(
                    abs(
                        x * y
                        + x * w
                        + w * y
                        - a * b * c * (a * (1 + r) + b * (1 + s) + c)
                    ),
                    3e-10,
                )

    def test_reaction_gain_decoder(self) -> None:
        from fractions import Fraction as Q

        for i in (Q(1, 2), Q(1, 40000)):
            for m in (-7, 0, Q(2, 5)):
                force, noise, shape = Q(11, 8), Q(1, 7), Q(44, 9)

                def sample(a, gain, b):
                    return i / (
                        1
                        + (a + m) ** 2
                        + shape
                        + gain * gain * (noise + (force - b) ** 2)
                    )

                base = sample(0, 1, 0)
                ref = 2 / (1 / sample(1, 1, 0) + 1 / sample(-1, 1, 0) - 2 / base)
                self.assertEqual(ref, i)
                recovered = (1 + ref / base - ref / sample(0, 1, 1)) / 2
                moment = (ref / sample(0, 2, 0) - ref / base) / 3
                self.assertEqual(recovered, force)
                self.assertEqual(moment - force**2, noise)
                self.assertEqual(ref / base - 1 - moment - m * m, shape)
                for k in (0, 1, 10):
                    W = max(
                        (4 / sample(a, 1, 2) - 1 / sample(a, 2, 2)) / 3 for a in (k, -k)
                    )
                    self.assertEqual(i * W, 1 + (k + abs(m)) ** 2 + shape)

    def test_reaction_joint_covariance(self) -> None:
        from fractions import Fraction as Q

        for c in (Q(-1), Q(0), Q(1)):
            x, force, i = Q(3, 2), Q(-2, 5), Q(7, 16)

            def read(a, gain):
                return i / (
                    1 + (x + a + gain * force) ** 2 + 1 + gain * gain + 2 * gain * c
                )

            def price(a, gain):
                return i / read(a, gain) - 1

            recovered = (price(0, 1) - price(0, -1)) / 4 - x * force
            self.assertEqual(recovered, c)
            for stored in (i, 3 * i):
                estimate = (
                    stored
                    * sum(1 / read(1, gain) - 1 / read(-1, gain) for gain in (-1, 1))
                    / 8
                )
                self.assertEqual(estimate, x * stored / i)

    def test_reaction_rank_and_purity(self) -> None:
        # Equal transverse components, distinct admissible normal slopes.
        from fractions import Fraction as Q

        for v in (Q(0), Q(1, 4), Q(1, 2)):
            z = 3 * v**2
            purity = Q(1, 4) + z * z
            self.assertLessEqual(purity, 1)
            self.assertEqual((purity - z**2) / 2, Q(1, 8))
            self.assertEqual(3 * (1 + v**2), 3 + z)

        # Branch-dependent readings in the explicit torus example.
        def response(d, z):
            return (1 + d, 1 - d, 1, 2 * z, -2 * z, 0)

        self.assertEqual(response(0, 1)[:3], response(0, -1)[:3])
        self.assertNotEqual(response(0, 1), response(0, -1))

    def test_reaction_static_readings(self) -> None:
        from fractions import Fraction as Q

        for N, expected in ((Q(1), Q(2, 65)), (Q(5, 4), Q(50, 1481))):
            pressure = -3 + 2 / N
            cost = 3**2 + (3 + pressure) ** 2 + Q(9, 4)
            self.assertEqual(Q(1, 2) / (1 + cost), expected)
            self.assertEqual((3 + pressure) * N, 2)
        self.assertEqual(Q(1, 2) / (1 + 1 + Q(4, 5) + Q(5, 4)), Q(10, 81))

    def test_reaction_falloff_constants(self) -> None:
        from fractions import Fraction as Q

        for z in (Q(-1), Q(-3, 4), Q(-1, 2), Q(0), Q(1)):
            for d in (Q(0), Q(1, 11), Q(1, 2), Q(1)):
                norm = (
                    9 * d * d * (1 + (5 + 4 * z) / (2 + z) ** 2)
                    + Q(9, 5) * (1 - d) ** 2
                )
                self.assertGreaterEqual(norm, Q(18, 11))
                self.assertLessEqual(norm, 21)
                self.assertEqual(norm == Q(18, 11), d == Q(1, 11) and z * z == 1)
                self.assertEqual(norm == 21, d == 1 and z == Q(-1, 2))

    def test_spectrum_sector_readings(self) -> None:
        from editions import reaction_values

        log = (check.ROOT / "REACTION.txt").read_text("utf-8")
        for doc in (self.zh, self.en):
            for before in ("0.00053141", "0.03794819", "a=1.12,1.24"):
                self.assertIn(before, doc)
                with self.assertRaisesRegex(ValueError, "G.64"):
                    reaction_values(doc.replace(before, "changed"), log)
            for before in ("0.9999519261047161", "0.03794819163", "0.0003174772936"):
                self.assertIn(before, log)
                with self.assertRaisesRegex(ValueError, "sector"):
                    reaction_values(doc, log.replace(before, "0.0"))

    def test_spectrum_sectors_against_decimal(self) -> None:
        from decimal import Decimal as D, localcontext

        # Independent inversion by summing the positive series for elapsed time.
        # The exponential integral evaluates each term independently.
        import mpmath as mp

        log = (check.ROOT / "REACTION.txt").read_text("utf-8")
        rows = [line.split() for line in log.splitlines() if line.startswith("   a ")]
        self.assertEqual(len(rows), 5)
        with localcontext() as ctx, mp.workdps(40):
            ctx.prec = 40
            for line in rows:
                a, offset = map(D, (line[1], line[3]))
                b = (-1 / (a - 1)).exp()
                self.assertEqual(D(line[-1]) > D("0.001"), a >= D("1.24"))
                self.assertLess(abs(D(line[-3]) - (1 - b / 5)), D("6e-16"))
                z = mp.mpf(str(a - 1))
                # Integral of exp(-n/(a-1)) from the threshold to this radius.
                gap = z * sum(
                    mp.binomial(2 * k, k) * mp.expint(2, k / z) / (4**k)
                    for k in range(1, 26)
                )
                self.assertLess(abs(gap / mp.mpf(str(offset)) - 1), mp.mpf("1e-9"))

    def test_spectrum_block_synthesis(self) -> None:
        from fractions import Fraction as Q

        # Linearity separates the real and imaginary parts of every entry.
        for j, base in enumerate((4, 2)):
            x0, x1 = 5, Q(21, 5)
            for pair in ((7, 3), (-2, 3), (1, 0), (0, -1)):
                target = (Q(pair[0]), Q(pair[1]))
                inv = Q(1, base) / (x1 - x0)
                for i, x in enumerate((x0, x1)):
                    made = target[0] + (x - x0) * base * inv * (target[1] - target[0])
                    self.assertEqual(made, target[i], (j, i))
            self.assertEqual((x0 * base - x1 * base) / base, x0 - x1)

    def test_spectrum_error_boundary(self) -> None:
        from fractions import Fraction as Q

        for delta in (Q(7, 12), Q(1, 10**58)):
            center = Q(1)
            for half in (delta / 3, delta / 2, delta):
                low, high = center - delta / 2, center + delta / 2
                if 2 * half < delta:
                    self.assertLess(low + half, center)
                    self.assertGreater(high - half, center)
                else:
                    self.assertLessEqual(max(center - low, high - center), half)

    def test_spectrum_normal_power(self) -> None:
        from fractions import Fraction as Q

        for b in (Q(0), Q(1, 4), Q(3, 4), Q(24, 25)):
            a = Q(7, 4)
            f2 = (1 - b) / 4
            g = a * (1 - b / 5)
            self.assertEqual(3 * a * (1 + f2), g * (3 + Q(3, 4)))
            for slope in (Q(0), Q(2, 7), Q(1)):
                gp = 1 - (b + a * slope) / 5
                acceleration = -slope / 8
                pressure = -gp * (3 + Q(3, 4)) / (3 * a * a)
                self.assertEqual(pressure, -(1 + f2 + 2 * a * acceleration) / a**2)
                self.assertEqual(-pressure * 3 * a * a, Q(15, 4) * gp)
                self.assertLess(pressure, 0)
                self.assertGreaterEqual(pressure, -(1 + f2) / a**2)

    def test_spectrum_information_ledger(self) -> None:
        from fractions import Fraction as Q

        # The two halves sum to their specified contrast, including a closed gate.
        for gain in (Q(0), Q(7, 32), Q(1, 2)):
            for cost in (Q(1, 4), Q(12), Q(10**30)):
                sym = gain / (1 + cost)
                ordered = cost * sym
                self.assertEqual(sym + ordered, gain)
                self.assertLessEqual(ordered, Q(1, 2))

    def test_typst_drift(self) -> None:
        for old, new in [
            ('numberedeq("24")', 'numberedeq("42")'),
            ("PATHS.txt#L897", "PATHS.txt#L895"),
            ("GravitationalEnergy.lean#L58", "GravitationalEnergy.lean#L57"),
            ("figures/closed.svg", "figures/tail.svg"),
        ]:
            with self.subTest(old=old):
                with self.assertRaisesRegex(ValueError, "Typst"):
                    self.compare(typ=(self.typ[0], self.typ[1].replace(old, new, 1)))


@unittest.skipUnless(KERNEL, "opt in with --kernel under lake env")
class KernelTests(unittest.TestCase):
    def reject(self, source: str, diagnostic: str, private_pair: bool = False) -> None:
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

            if "import SymmetryOrder." in source and not private_pair:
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

            if private_pair:
                # Distinct internal names, same public spelling. These modules
                # compile separately but would collide in the replay trie.
                (folder / "SymmetryOrder").mkdir()
                for name in ("East", "West"):
                    stem = f"SymmetryOrder/{name}"
                    (folder / f"{stem}.lean").write_text(
                        "private def twinName : Nat := 1\n", encoding="utf-8"
                    )
                    result = call("-o", f"{stem}.olean", f"{stem}.lean")
                    self.assertEqual(result.returncode, 0, result.stdout)

            compiled = call("-o", "SymmetryOrder.olean", "SymmetryOrder.lean")
            self.assertEqual(compiled.returncode, 0, compiled.stdout)
            audited = call(
                "-DwarningAsError=true", "--run", str(check.FORMAL / "Audit.lean")
            )
            self.assertNotEqual(audited.returncode, 0, audited.stdout)
            self.assertIn(diagnostic, audited.stdout)
            self.assertNotIn("AUDIT OK", audited.stdout)

    def test_private_normalization_collision(self) -> None:
        self.reject(
            "import SymmetryOrder.East\nimport SymmetryOrder.West\n",
            "Normalized name collision: twinName",
            private_pair=True,
        )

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
