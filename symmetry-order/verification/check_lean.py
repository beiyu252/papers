#!/usr/bin/env python3
"""Build, replay, and cross-check the Lean project. Only Python's standard library is needed."""

from __future__ import annotations

import argparse
from pathlib import Path
import re
import shutil
import subprocess

from editions import INDEX_LINK as LINK, check_editions, match_counts

ROOT = Path(__file__).resolve().parent
FORMAL = ROOT / "formal"
PROJECT = "SymmetryOrder"
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}
PAPER = ROOT.parent / "paper.md"
ENTRY = {
    "跨尺度增量": "Prediction.Trial.chain",
    "幺正演化": "Prediction.State.quantum",
    "完备历史数据": "Prediction.Classical.histories",
    "联合观测代数": "Prediction.Joint.conservation",
    "新三态判据": "Prediction.MatrixStates.criterion",
    "称序预测与引力能量": "Radial.EinsteinInput.fixed_prediction",
    "新标定非紧反例": "Radial.infinite_prediction",
    "静态标定检验": "Radial.Closed.World.static_choice",
    "双设置伸缩律": "Radial.Rods.Motion.moving_readout",
    "伸缩余项极限": "Radial.Rods.Motion.measured_end",
    "非球形静态判据": "Radial.Surface.family",
    "非球形伸缩律": "Radial.Surface.Tracked.mass_law",
    "非球形外端": "Radial.Surface.Reference.end_iff",
    "粒子到引力质量": "Radial.Kinetic.Gas.particles_to_gravity",
    "闭合双半球": "Radial.ProperRound.gas",
    "同一宇宙反例": "Radial.ScalarCycle.counterexample",
    "全切片齐次规则": "Radial.ScalarCycle.whole",
    "同尺度误差下界": "Radial.ScalarCycle.error_bound",
    "稀疏尺度守恒": "Radial.EinsteinInput.sampled_energy",
    "稀疏尺度稳定性": "Radial.EinsteinInput.sampled_stability",
    "误差常数最优": "Radial.EinsteinInput.sampled_sharp",
    "陀螺总定理": "Radial.EinsteinInput.gyroscope_energy",
    "坐标时实现": "Radial.EinsteinInput.timed_limit",
    "同一陀螺的两次检验": "Radial.spin_examples",
    "算符共轭群平均": "Density.HS.haar_signal",
    "度规总定理": "Radial.EinsteinInput.gravitational_energy",
    "由空间固定得到守恒": "Radial.EinsteinInput.static_law",
    "四维闭合反例": "Radial.Closed.World.full_counterexample",
    "度规有限例": "Radial.Plummer.finite_metric",
    "度规无界例": "Radial.LogStar.infinite_metric",
    "定理 1": "Projection.Action.sum",
    "定理 2": "Kraus.theorem2",
    "引理 1": "Probe.eq8",
    "定理 3": "Kraus.theorem3",
    "定理 4": "Radial.Data.theorem4",
    "命题 5": "Radial.LogStar.proposition5",
    "闭合反例": "Radial.Closed.counterexample",
    "命题 6": "Radial.Shell.Stream.finite_observer",
    "总读数守恒": "Radial.Operational.from_signal",
    "实数形式": "Radial.Operational.physical_energy",
    "任意正交归一基": "Kraus.Extension.any_basis",
    "固定空间": "Radial.Operational.fixed_energy",
    "全称命题的否定": "Radial.no_universal_assignment",
    "§6.1 两类反例": "Kraus.Qubit.sharp_boundary",
    "§6.2 删项反例": "Kraus.omit_mixed",
    "§9.2 指数反例": "Kraus.Qubit.optimal_fourth_root",
    "§10.2 有限维反例": "Kraus.Qubit.energy_counter",
    "§10.2 无限维反例": "Excitation.unbounded_pure",
    "§17.1 尖层反例": "Radial.Shell.Spike.no_pointwise_limit",
    "§18 静态反例": "Radial.Closed.World.KillingEntries.not_timelike",
    "§19.1 全曲线反例": "Radial.Closed.World.two_rules",
    "§19.1 实数不唯一": "Radial.Closed.World.not_unique",
    "§20.1 平直真空": "Radial.Vacuum.zero",
    "§20.1 负号反例": "Radial.SignedExample.Body.negative_example",
    "§20.2 完备空间": "Radial.Cylinder.counterexample",
    "§20.2 可加测度反例": "Radial.Cylinder.no_finite_nonzero",
    "§3.1 非线性反例": "Density.nonlinear_sum",
    "引力总定理": "Radial.Operational.conservation_theorem",
    "量子算子总定理": "Density.density_theorem",
    "三类限制": "Radial.energy_obstructions",
    "D.1 交换观测量": "Kraus.Swap.exchange",
    "D.1 交换实验": "Kraus.Swap.readings",
    "D.1 可重建性": "factor_iff",
    "D.2 探测长度伸缩": "Radial.EinsteinInput.report_scales",
    "D.2 伸缩刚性": "Radial.EinsteinInput.scale_rigid",
    "D.2 比例判据": "Radial.EinsteinInput.proportional_iff",
    "D.2 相似星团": "Radial.Cluster.similar_clusters",
    "D.3 运动标架": "Radial.Frame.Separated.bracket_eq",
    "D.3 联络唯一性": "Radial.Frame.Separated.connection",
    "D.3 联络的微分": "Radial.Frame.Separated.D_gamma",
    "D.3 曲率与场方程": "Radial.Frame.Separated.einstein_eq",
    "D.4 运动球面": "Radial.Frame.Separated.sphere_mass",
    "D.4 两个符号": "Radial.LocalRecovery.lost_sign",
    "D.4 解码球质量": "Radial.LocalRecovery.sphere",
    "D.5 质量微分": "Radial.Frame.Separated.mass_deriv",
    "D.5 压力与能流": "Radial.Frame.Separated.change",
    "D.5 端点平衡": "Radial.LocalRecovery.balance",
    "D.5 必要的曲率极限": "Radial.Frame.Separated.tail_curvature",
    "D.6 伸缩判据": "Radial.DilationEnd.scale_iff",
    "D.7 零能量条件": "Radial.DilationEnd.no_positive_coasting",
    "D.7 外层方向": "Radial.DilationEnd.outward",
    "D.7 尺度加速度": "Radial.DilationEnd.zero_accel",
    "D.7 径向界": "Radial.DilationEnd.nonpositive",
    "D.7 切向界": "Radial.DilationEnd.nonnegative",
    "D.7 双向零能量条件": "Radial.DilationEnd.vanishing",
    "D.7 伸缩端的剖面": "Radial.DilationEnd.Example.regular",
    "D.7 有限质量族": "Radial.DilationEnd.Example.limit",
    "D.7 方向符号": "Radial.DilationEnd.Example.family",
    "D.7 真空实现": "Radial.DilationEnd.Example.vacuum",
    "D.8 几何与源": "Radial.GrowingCircle.source",
    "D.8 基本域": "Radial.GrowingCircle.components",
    "D.8 同时增长": "Radial.GrowingCircle.counterexample",
    "D.8 全尺度积分": "Radial.GrowingCircle.log_value",
    "D.8 实际空间读数": "Radial.GrowingCircle.actual",
    "D.9 圆切片读数": "Radial.Friedmann.logs",
    "D.9 两种膨胀解": "Radial.Friedmann.radiation_solution",
    "D.9 圆三球度规": "Radial.Friedmann.spherical_mass",
    "D.9 场方程等价性": "Radial.Friedmann.radiation_field",
    "D.10 功与球内质量": "Radial.Friedmann.quasi_local",
    "D.10 物质能量不可重建": "Radial.Friedmann.no_matter_rule",
    "D.10 度规上的比较": "Radial.Friedmann.comparison",
    "D.10 平直辐射": "Radial.FlatRadiation.counterexample",
    "双臂最优分解": "Rate.Experiment.residual",
    "带符号反演": "Rate.Experiment.characterize",
    "反射对称": "Rate.pooled_invariant",
    "自伴代数反射条件": "Rate.polar",
    "完整切片": "Rate.Slice.full",
    "量子切片": "Rate.quantum",
    "经典切片": "Rate.classical_data",
    "合并反例": "Rate.erase",
    "全制备判据": "Rate.Test.iff_all",
    "微弱制备": "Rate.Test.iff_weak",
    "弱场标定": "Rate.Standard.unique",
    "受困区反例": "Rate.beyond",
    "面积率静态总量": "Rate.from_information",
    "面积率整体变化": "Rate.whole_change",
    "方向标定唯一性": "Rate.Directions.Tests.unique",
    "方向曲率": "Rate.Directions.gauss",
    "六路歧义": "Rate.Directions.sparse",
    "方向静态总定理": "Rate.whole",
    "方向动态总定理": "Rate.moving",
    "单端束缚": "Rate.binding",
    "变化率非紧反例": "Rate.divergent",
    "闭合切片": "Rate.closed",
    "两次膨胀": "Rate.resolve",
    "轨迹到称序预测": "Rate.predict",
    "扫描无上界": "Rate.Ripple.unbounded",
    "剪切反例": "Rate.Shape.counterexample",
    "物质场方程": "Rate.Shape.material_equation",
    "剪切修复": "Rate.Shape.repair",
    "量子图空间": "Rate.quantum_graph",
    "量子算符极限": "Rate.operator_limit",
    "无界定义域": "Rate.Representation.domain_limit",
    "两能级盲点": "Rate.Spin.example_spin",
    "独立量子读数": "Rate.calibrated_copy",
    "量子方向静态": "Rate.QShape.conservation",
    "量子方向变化": "Rate.QShape.change",
    "固定制备的极小极大见证": "Rate.Tomography.minimax",
    "切片丢失增益的量化": "Rate.Tomography.failure",
    "C 星代数可辨识性": "Rate.Tomography.cstar_iff",
    "分层传播的充分条件": "Rate.Tomography.Propagation.conserve",
    "可区分与正参照": "Rate.Tomography.reference_iff",
    "从态可辨识到静态总量": "Rate.Tomography.stationary",
    "从态可辨识到运动边界": "Rate.Tomography.evolution",
    "从态可辨识到量子整体": "Rate.Tomography.quantum_fixed",
    "从态可辨识到量子余项": "Rate.Tomography.quantum_change",
    "经典同比例伸缩": "Rate.Stretch.spatial",
    "量子同比例伸缩": "Rate.Stretch.quantum",
    "两次观测预报第三次": "Rate.Stretch.third",
    "非紧端的例外速率": "Rate.Stretch.exceptional",
    "连续体积扫描的选择": "Rate.Ripple.optimal",
    "平直面片的负读数": "Rate.Cut.negative",
    "随机弧线与面积下界": "Rate.Ripple.sampled_bound",
    "极向压缩下的逐点比较": "Rate.Shape.Lens.comparison",
    "平分体积曲面的积分界": "Rate.Shape.Lens.Leaf.integrated",
    "扫描下确界的两侧界": "Rate.Shape.Lens.Scans.bounds",
    "优化后仍不同的同一宇宙": "Rate.Shape.Lens.Scans.counterexample",
    "由参照和方向增益读出优化差": "Rate.Shape.Lens.Scans.gap_from_gains",
    "分割面高度矩": "Rate.Shape.Sharp.Sampling.even",
    "变形后的两侧体积差": "Rate.Shape.Sharp.Sampling.bias_bound",
    "新映射的切平面与空间因子": "Rate.Shape.Sharp.Rates.gram",
    "新映射的曲率比较": "Rate.Shape.Sharp.Rates.compare",
    "平分体积的精确下界": "Rate.Shape.Sharp.separator",
    "任意连续体积扫描的加强下界": "Rate.Shape.Sharp.Family.lower",
    "转轴扫描的代价": "Rate.Shape.Sharp.Family.Axes.costs",
    "各向异性的双速率定律": "Rate.Shape.Sharp.Family.two_speed",
    "原反例的精确优化差": "Rate.Shape.Sharp.optimized_gap",
    "完整体积记录下的最优误差": "Rate.Shape.Sharp.minimax",
    "两路增益恢复两种最优值": "Rate.Shape.Sharp.from_two",
    "两根标尺从历史态到物理读数": "Rate.Shape.Sharp.physical",
    "四次访问的场方程与能量条件": "Rate.Shape.Sharp.Rod.fields",
    "同一历史的四个优化总量": "Rate.Shape.Sharp.Rod.table",
    "单标尺的全方向误差下界": "Rate.Shape.Sharp.Rod.obstruction",
    "单标尺试验中的取等方向": "Rate.Shape.Sharp.Rod.attains",
    "平方速率的最优误差系数": "Rate.Shape.Sharp.Stability.optimal",
    "归一化增益的误差界": "Rate.Shape.Sharp.Stability.normalized",
}

# Guard the coverage of the independent proof-term traversal in Audit.lean.
PROOF_LINKS = {
    "跨尺度增量": 4,
    "幺正演化": 6,
    "完备历史数据": 5,
    "联合观测代数": 3,
    "新三态判据": 15,
    "称序预测与引力能量": 22,
    "新标定非紧反例": 4,
    "静态标定检验": 7,
    "双设置伸缩律": 8,
    "伸缩余项极限": 5,
    "非球形静态判据": 8,
    "非球形伸缩律": 9,
    "非球形外端": 3,
    "粒子到引力质量": 21,
    "闭合双半球": 6,
    "同一宇宙反例": 25,
    "全切片齐次规则": 4,
    "同尺度误差下界": 3,
    "稀疏尺度守恒": 13,
    "稀疏尺度稳定性": 6,
    "误差常数最优": 4,
    "陀螺总定理": 18,
    "坐标时实现": 6,
    "同一陀螺的两次检验": 5,
    "算符共轭群平均": 17,
    "度规总定理": 20,
    "由空间固定得到守恒": 3,
    "四维闭合反例": 9,
    "度规有限例": 4,
    "度规无界例": 5,
    "引力总定理": 17,
    "三类限制": 7,
    "总读数守恒": 18,
    "固定空间": 5,
    "全称命题的否定": 3,
    "实数形式": 7,
    "命题 5": 3,
    "闭合反例": 5,
    "任意正交归一基": 4,
    "定理 3": 8,
    "量子算子总定理": 14,
    "D.1 交换实验": 3,
    "D.2 伸缩刚性": 6,
    "D.2 比例判据": 3,
    "D.2 相似星团": 3,
    "D.8 同时增长": 8,
    "D.8 全尺度积分": 3,
    "D.9 圆切片读数": 3,
    "D.10 物质能量不可重建": 4,
    "D.3 联络唯一性": 6,
    "D.4 解码球质量": 7,
    "D.5 端点平衡": 19,
    "D.6 伸缩判据": 3,
    "D.7 双向零能量条件": 16,
    "D.7 方向符号": 13,
    "D.7 真空实现": 5,
    "D.8 实际空间读数": 7,
    "D.10 度规上的比较": 14,
    "D.10 平直辐射": 8,
    "双臂最优分解": 6,
    "带符号反演": 4,
    "反射对称": 3,
    "自伴代数反射条件": 3,
    "完整切片": 5,
    "量子切片": 6,
    "经典切片": 5,
    "合并反例": 3,
    "全制备判据": 15,
    "微弱制备": 4,
    "弱场标定": 5,
    "受困区反例": 3,
    "面积率静态总量": 19,
    "面积率整体变化": 7,
    "方向标定唯一性": 9,
    "方向曲率": 4,
    "六路歧义": 4,
    "方向静态总定理": 28,
    "方向动态总定理": 11,
    "单端束缚": 5,
    "变化率非紧反例": 4,
    "闭合切片": 7,
    "两次膨胀": 5,
    "轨迹到称序预测": 20,
    "扫描无上界": 5,
    "剪切反例": 24,
    "物质场方程": 12,
    "剪切修复": 5,
    "量子图空间": 6,
    "量子算符极限": 9,
    "无界定义域": 5,
    "两能级盲点": 5,
    "独立量子读数": 7,
    "量子方向静态": 14,
    "量子方向变化": 7,
    "固定制备的极小极大见证": 12,
    "切片丢失增益的量化": 6,
    "C 星代数可辨识性": 10,
    "分层传播的充分条件": 5,
    "可区分与正参照": 5,
    "从态可辨识到静态总量": 23,
    "从态可辨识到运动边界": 11,
    "从态可辨识到量子整体": 12,
    "从态可辨识到量子余项": 8,
    "经典同比例伸缩": 14,
    "量子同比例伸缩": 15,
    "两次观测预报第三次": 1,
    "非紧端的例外速率": 4,
    "连续体积扫描的选择": 7,
    "平直面片的负读数": 4,
    "随机弧线与面积下界": 10,
    "极向压缩下的逐点比较": 5,
    "平分体积曲面的积分界": 10,
    "扫描下确界的两侧界": 12,
    "优化后仍不同的同一宇宙": 20,
    "由参照和方向增益读出优化差": 19,
    "分割面高度矩": 10,
    "变形后的两侧体积差": 8,
    "新映射的切平面与空间因子": 5,
    "新映射的曲率比较": 5,
    "平分体积的精确下界": 12,
    "任意连续体积扫描的加强下界": 6,
    "转轴扫描的代价": 10,
    "各向异性的双速率定律": 14,
    "原反例的精确优化差": 9,
    "完整体积记录下的最优误差": 5,
    "两路增益恢复两种最优值": 9,
    "两根标尺从历史态到物理读数": 16,
    "四次访问的场方程与能量条件": 11,
    "同一历史的四个优化总量": 9,
    "单标尺的全方向误差下界": 15,
    "单标尺试验中的取等方向": 6,
    "平方速率的最优误差系数": 8,
    "归一化增益的误差界": 7,
}


def source_paths() -> dict[str, Path]:
    files = [FORMAL / (PROJECT + ".lean"), *(FORMAL / PROJECT).rglob("*.lean")]
    return {
        ".".join(file.relative_to(FORMAL).with_suffix("").parts): file
        for file in sorted(files)
    }


def run(lake: str, *args: str) -> str:
    result = subprocess.run(
        [lake, "--no-ansi", *args],
        cwd=FORMAL,
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
        text=True,
        encoding="utf-8",
        errors="replace",
        check=False,
    )
    if result.returncode:
        # Keep the actual diagnostics while omitting the theorem inventory.
        lines = [
            line
            for line in result.stdout.splitlines()
            if not line.startswith(("MODULE ", "THEOREM ", "PATH "))
        ]
        raise RuntimeError(
            f"Lake {args[0]} failed ({result.returncode})\n" + "\n".join(lines)
        )
    return result.stdout


def fetch_cache(lake: str) -> None:
    imports = {
        name
        for path in source_paths().values()
        for name in re.findall(
            r"^import\s+(Mathlib(?:\.\w+)+)", path.read_text("utf-8"), re.MULTILINE
        )
    }
    if not imports:
        raise RuntimeError("No direct Mathlib imports found")
    print(f"Preparing cache for {len(imports)} direct Mathlib imports.", flush=True)
    print(run(lake, "exe", "cache", "get", *sorted(imports)).strip())


def inventory(report: str, paths: dict[str, Path]) -> dict[str, str]:
    """Require an exact import graph and a complete replay, including private results."""
    lines = report.splitlines()
    modules = [line[7:] for line in lines if line.startswith("MODULE ")]
    if set(modules) != set(paths) or len(modules) != len(paths):
        missing = sorted(set(paths) - set(modules))
        unexpected = sorted(set(modules) - set(paths))
        raise ValueError(
            f"Module mismatch or duplicate. Missing {missing}, unexpected {unexpected}"
        )

    owners = {}
    for line in lines:
        if line.startswith("THEOREM "):
            _, module, name = line.split(" ", 2)
            if module not in paths or name in owners:
                raise ValueError(f"Inconsistent theorem inventory at {line}")
            owners[name] = paths[module].relative_to(ROOT).as_posix()

    read = re.findall(r"^Read (\d+) project modules, (\d+) declarations$", report, re.M)
    replay = re.findall(
        r"^Kernel replay passed: (\d+) declarations \((\d+) theorem constants\)$",
        report,
        re.M,
    )
    if (
        len(read) != 1
        or len(replay) != 1
        or int(read[0][0]) != len(modules)
        or read[0][1] != replay[0][0]
        or int(replay[0][1]) != len(owners)
        or int(replay[0][0]) < len(owners)
        or not owners
        or not lines
        or lines[-1] != "AUDIT OK"
    ):
        raise ValueError("Incomplete kernel replay")
    axioms = re.findall(r"^Transitive axioms: #\[(.*?)\]$", report, re.M)
    if len(axioms) != 1 or not set(axioms[0].split(", ")) <= ALLOWED:
        raise ValueError("Unexpected or missing transitive axiom report")
    for label, count in PROOF_LINKS.items():
        line = f"Proof links: {PROJECT}.{ENTRY[label]} ({count} required theorems)"
        if lines.count(line) != 1:
            raise ValueError(f"Missing or changed dependency check for {ENTRY[label]}")
    if lines.count("Separation checks passed: 120 dependency sets") != 1:
        raise ValueError("Missing or changed dependency separation checks")
    return owners


def dependency_paths(report: str, owners: dict[str, str]) -> dict[str, list[list[str]]]:
    """Validate the paths emitted by the Lean traversal. Interior nodes can be definitions."""
    expected = {ENTRY[label]: count for label, count in PROOF_LINKS.items()}
    paths: dict[str, list[list[str]]] = {name: [] for name in expected}
    seen = set()
    for line in report.splitlines():
        if not line.startswith("PATH "):
            continue
        nodes = line[5:].split("\t")
        root, end = nodes[0], nodes[-1]
        key = root.removeprefix(PROJECT + ".")
        if (
            len(nodes) < 2
            or len(nodes) != len(set(nodes))
            or "" in nodes
            or root not in owners
            or end not in owners
            or key not in paths
            or (root, end) in seen
        ):
            raise ValueError(f"Invalid proof path: {line}")
        seen.add((root, end))
        paths[key].append([name.removeprefix(PROJECT + ".") for name in nodes])
    for key, count in expected.items():
        if len(paths[key]) != count:
            raise ValueError(f"Incomplete proof paths for {key}")
    return paths


def show_paths(paths: dict[str, list[list[str]]], root: str) -> None:
    for key, chains in paths.items():
        if root in ("all", key):
            print(f"\n{key}")
            for chain in chains:
                print("  -> " + " -> ".join(chain[1:]))


def proof_index(index: str, paper: str, owners: dict[str, str]) -> tuple[int, int]:
    """Check the cross-reference as an index. Semantic review still requires a reader."""
    equations = re.findall(r"\\tag\{(\d+)\}", paper)
    if equations != [str(n) for n in range(1, 220)]:
        raise ValueError("Unexpected equation numbering in the paper")
    labels = set(re.findall(r"\*\*((?:定理|引理|命题) \d+)", paper))
    required = labels | set(ENTRY) | {f"式（{n}）" for n in equations}
    rows = set()
    cited = set()
    sources = {}
    for line in index.splitlines():
        if not line.startswith("| "):
            continue
        cells = [cell.strip() for cell in line.strip("|").split("|")]
        if cells[0] in {"正文", "---"}:
            continue
        label = cells[0]
        if len(cells) != 3 or not all(cells) or label in rows:
            raise ValueError(f"Invalid or duplicate row: {line}")
        rows.add(label)
        links = LINK.findall(cells[2])
        if not links or len(links) != cells[2].count("]("):
            raise ValueError(f"Malformed or missing proof link: {label}")
        if label in ENTRY and ENTRY[label] not in {name for name, _, _ in links}:
            raise ValueError(f"Missing main proof of {label}")
        for name, path, number in links:
            if owners.get(f"{PROJECT}.{name}") != path:
                raise ValueError(f"Unverified reference in {label}: {name} in {path}")
            if path not in sources:
                sources[path] = (ROOT / path).read_text("utf-8").splitlines()
            start = int(number) - 1
            if not 0 <= start < len(sources[path]):
                raise ValueError(f"Source link outside file for {name}")
            token = re.search(r"^(?:lemma|theorem)\s+([^\s(:{]+)", sources[path][start])
            if not token or not ("." + name).endswith("." + token[1]):
                raise ValueError(f"Source line mismatch for {name} in {path}#{number}")
            cited.add(name)
    if missing := required - rows:
        raise ValueError(f"Missing paper entries: {sorted(missing)}")
    return len(rows), len(cited)


APPLICATIONS = (
    "fixed_report",
    "equal_iff_gap",
    "no_uniform_rule",
    "family_scale",
    "no_sphere_rule",
    "end_conservation",
    "finite_iff_speed",
    "moving_zero",
    "moving_positive",
    "predictive_report",
    "bounded_but_infinite",
    "new_probes",
    "surface_fixed",
    "changing_whole",
    "cap_band",
    "pressure_choice",
    "universal_test",
    "weak_states",
    "first_principles",
    "moving_profile",
    "spin_controls",
    "sweep_dependence",
    "shear_test",
    "shear_fields",
    "history_test",
    "worst_pair",
    "derived_reference",
    "identified_total",
    "spatial_response",
    "quantum_response",
    "exceptional_rate",
    "filter_order",
    "arc_area",
    "separation_of_visits",
    "no_volume_forecast",
    "measured_minima",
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
)


def application_report(report: str) -> None:
    """Check the independent uses of the built library, including their axioms."""
    results = re.findall(
        r"^'ApplicationCheck\.(\w+)' depends on axioms: \[([^\]]*)\]$",
        report,
        re.MULTILINE,
    )
    if tuple(name for name, _ in results) != APPLICATIONS or len(
        report.strip().splitlines()
    ) != len(APPLICATIONS):
        raise ValueError("Missing or unexpected application check")
    for name, raw in results:
        axioms = [token.strip() for token in raw.split(",")]
        if set(axioms) != ALLOWED or len(axioms) != len(ALLOWED):
            raise ValueError(f"Unexpected application axioms for {name}: {raw}")


def check_lean(fetch: bool = False, trace: str | None = None) -> None:
    lake = shutil.which("lake")
    if not lake:
        raise RuntimeError("Lake is missing. See verification/README.md.")
    if fetch:
        fetch_cache(lake)
    paths = source_paths()
    print(f"Building {len(paths)} Lean modules with warnings as errors.", flush=True)
    run(lake, "build", PROJECT)
    print("Replaying project declarations and auditing proof dependencies.", flush=True)
    report = run(
        lake, "env", "lean", "-DwarningAsError=true", "--run", "Audit.lean", "--list"
    )
    owners = inventory(report, paths)
    chains = dependency_paths(report, owners)
    index = (ROOT / "PROOFS.md").read_text("utf-8")
    rows, cited = proof_index(index, PAPER.read_text("utf-8"), owners)
    edition = check_editions()
    replayed = re.search(
        r"^Kernel replay passed: (\d+) declarations \((\d+) theorem constants\)$",
        report,
        re.M,
    )
    separated = re.search(
        r"^Separation checks passed: (\d+) dependency sets$", report, re.M
    )
    if not replayed or not separated:
        raise ValueError("Kernel totals unavailable")
    match_counts(
        {
            0: [len(paths), int(replayed[1]), int(replayed[2])],
            1: [len(chains), sum(map(len, chains.values())), int(separated[1])],
            2: [rows, 219, cited],
        }
    )
    if edition.rows != rows:
        raise ValueError("Proof index row count disagrees with the bilingual check")
    for line in report.splitlines():
        if line.startswith(
            (
                "Read ",
                "Proof links: ",
                "Identical upstream ",
                "Kernel replay ",
                "Transitive axioms: ",
                "Separation checks passed:",
            )
        ):
            print(line)
    print(
        f"Checked {rows} proof-index entries, 219 numbered equations, {cited} distinct citations."
    )
    print(
        f"Validated {sum(map(len, chains.values()))} proof paths across {len(chains)} roots."
    )
    print(
        f"Bilingual check: {edition.inline} inline and {edition.displays} display formulas, "
        f"{edition.citations} paper citations to {edition.sources} Lean source locations."
    )
    if trace:
        show_paths(chains, trace)
    usage = run(lake, "env", "lean", "-DwarningAsError=true", "../Applications.lean")
    application_report(usage)
    print(usage.strip())
    print(
        f"Application checks passed: {len(APPLICATIONS)} outside the replayed library."
    )
    print("AUDIT OK")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--fetch", action="store_true", help="prepare the Mathlib cache first"
    )
    parser.add_argument(
        "--trace",
        nargs="?",
        const=ENTRY["度规总定理"],
        choices=["all", *(ENTRY[key] for key in PROOF_LINKS)],
        help="display shortest project dependencies after verification (default: gravitational energy)",
    )
    args = parser.parse_args()
    check_lean(args.fetch, args.trace)
