"""Build and verify the bilingual Appendix H guide from the two proof indices.

The table is a manually reviewed correspondence. A match to an index verifies a
cross-reference. Elaboration and kernel replay are separate checks.
"""
from __future__ import annotations

import argparse
from pathlib import Path
import re

import editions

ROOT = Path(__file__).resolve().parent
GUIDE = ROOT / "APPENDIX-H.md"

# Section, printed label, status, bilingual description | declaration names
ROUTES = """\
1 T245 L 两次优化的共同归一化 · Joint normalization of the two optima|Bench.gains Bench.decode
1 709 M 公共与差异评分 · Common and difference scores|Bench.gains Reaction.Joint.formulas
1 710 L 同一事件的分解 · Single-event decomposition|Bench.gains Tag.value Reaction.Joint.formulas
1 711 M 二次代价与可恢复的矩 · Quadratic cost and recoverable moments|Bench.first Bench.second Bench.covariance Reaction.Joint.polynomial
2 T246 L 闭口接触的速率界 · Proper rate with the port closed|Source.reserve Contact.local_bound
2 X1 X 去掉待机代价的可观测交换 · Observable swap without standby cost|Source.cancellation Rail.unbounded
2 712 M 四臂与法向源的比较 · Four arms and the normal source|Source.expand Source.contact Source.measured
2 713 M 两次换接与相位约化 · Two trials and phase reduction|Bench.read_source Contact.reduction Contact.read_pulse
2 714 L 由联合态的正性控制局部作用 · Positivity controls local action|mix_bound Source.reserve Contact.local_bound
3 T247 L 正逆读出及同时取极限 · Recovery and simultaneous limits|Chart.budget Windows.bijective Windows.simultaneous Windows.history
3 715 L 钟速采样与真正的局部界 · Sampling the clock and bounding strength|Cone.Experiment.sample Chart.local_bound Chart.allowance
3 716 L 加权时间与双向切口 · Time budget and both cut estimates|Chart.budget Wire.barrier Wire.reverse_barrier Wire.screen
4 T248 L 所有兼容协议的充要条件 · Criterion for every compatible protocol|Rail.Optical.criterion
4 717 L 两种保护及失败协议 · Two protections and a failing protocol|Cone.Relay.long Rail.Optical.exact_profile Rail.Optical.criterion
4 718 L 反射共轭的逆多项式 · Inverse as a polynomial|Cone.back Cone.rev
4 719 L 同一站必须同时满足的时长 · Joint duration per site|Chart.minimum Cone.Relay.forced Cone.Relay.price
5 T249 L 隔离、强度、制备可辨 · Isolation, strength and recoverability|Cone.Signals.exact_cut Cone.Signals.strength Cone.Signals.conservation
5 720 M 径向度规与因果路径投影 · Radial metric and causal projection|Cone.EndChart.incoming Cone.EndChart.projected
5 721 L 覆盖与光程发散互推 · Coverage iff unbounded optical distance|Cone.EndChart.tends Cone.EndChart.cauchy
5 722 L 两向前缀偏差 · Two-sided temporal estimate|Cone.Signals.drift Cone.Signals.strength
6 723 X 两输入的共同反射均值 · Shared means for both inputs|Rail.populations Rail.constant
6 724 X 满足传播所需的交换时长 · Travel-compatible duration|Rail.Optical.runs Rail.Optical.price
6 725 X 振幅、源与转角 · Amplitudes, source and angle|Rail.Optical.equal_source Rail.Optical.area
6 726 X 极限为移位且丢失相位 · Shift limit and loss of phase|Rail.Exchanges.terminal Rail.erased Rail.record
7 X2 X 指数与均匀管道的终点区别 · Distinct endpoints in two tubes|Throat.obstruction Throat.Plain.comparison
7 727 M 乘积几何的约化张量及材料核对 · Reduced product tensor and material tests|Throat.tensor Throat.all_cells Throat.Plain.all_units
7 728 X 同一算符既产生交换又供源 · Same operator drives and sources|Matched.derivative Matched.joint Matched.matched Matched.reaction
7 729 X 包括部分脉冲的终点极限 · Endpoint including partial pulses|Throat.actual_schedule Throat.terminal Throat.obstruction
8 T250 L 任意维纯态与量子标记 · Pure states in any dimension and the marker|Tag.value Tag.Run.gain Tag.Plate.persistent
8 730 L 最优评分与内积守恒 · Optimal score and overlap|Tag.exact_gain Tag.value Tag.Run.overlap
8 731 L 标记保持与概率恢复 · Persistent marker and probability recovery|Tag.Plate.persistent Tag.Plate.recover
8 732 L 同一标记的两种读数 · Two readings of one marker|Tag.Plate.coincidence Tag.Reading.sum Tag.Reading.iff_transfer
9 T251 L 闭球的能量预测 · Closed-sphere energy prediction|Cone.Recorder.round Tag.Sphere.forecast Tag.Sphere.rigid
9 733 M 方向标定与测度 · Directional calibration and measure|Tag.Sphere.calibrate Rulers.Periods.forecast Rulers.Survey.total Intrinsic.Rulers.formula
9 734 L 法向约束与实测标记 · Normal constraint and measured marker|Tag.Sphere.calibrate Cone.Recorder.round
9 735 L 虚功与沿解微分 · Virtual work and derivative along the solution|Tag.Sphere.load Tag.Sphere.work
10 X3 X 共同的整个未来 · Shared entire future|Fork.merge Fork.concrete Fork.no_history
10 736 M 低正则性材料及其导数 · Material curve and regularity|Fork.baseD Fork.virtual_force Fork.obstruction_at_rest
10 737 X 三条轨道及接合点 · Three trajectories and their join|Fork.smooth_join Fork.Direction.motion Fork.Direction.acceleration
10 738 X 约化场张量与严格能量条件 · Reduced field components and strict inequality|Fork.Direction.match_field Fork.Direction.margin Fork.Direction.dominant
10 739 X 相位、波函数和钟速 · Phases, wave functions and clock rate|Fork.Direction.response Fork.Direction.step Fork.Direction.run_cost
11 T252 L 因果且能分辨的总分的障碍 · Obstruction for a causal separating score|Fork.split Fork.obstruction
11 T253 L 正则压强下的双向唯一性 · Two-sided uniqueness with regular pressure|Tag.Sphere.reduce Tag.Sphere.history Tag.Sphere.same_time
11 740 L 整个发生元的强度 · Full generator bound|Tag.Sphere.strength Tag.Sphere.compact
11 741 L 空间方程到初值问题 · Spatial equation to initial-value system|Tag.Sphere.reduce Tag.Sphere.geometry Fork.rigid
12 T254 L 局部构造、唯一性与约束传播 · Local construction, uniqueness and propagation|Rulers.Launch.solve Rulers.Periods.history Rulers.Periods.physical Rulers.Periods.einstein
12 742 M 倒周期材料响应 · Material response to inverse periods|Rulers.Rule.mean Rulers.Rule.derivative
12 743 L 主压强与源功率 · Principal pressures and source power|Rulers.Rule.virtual Rulers.Periods.work
12 744 M 三轴运动方程与初值 · Triaxial dynamics and initial data|Rulers.Periods.derivative Rulers.Launch.solve
12 745 L 约束的传播 · Constraint propagation|Rulers.Periods.physical Rulers.Periods.pair Reaction.Cell.constraintD Reaction.Cell.stationary Reaction.Cell.sourceD
13 T255 L 方向能量及功率 · Directional energy and power|Cone.Recorder.directional Rulers.Periods.forecast Rulers.Periods.power
13 X4 X 实际解上的功率差 · Power discrepancy on a solution|Rulers.Launch.initial Rulers.Launch.triaxial Rulers.Launch.unequal
13 746 L 三轴合成 · Combining all three axes|Rulers.Periods.forecast Rulers.Periods.shear Reaction.Cell.dispersion
13 747 L 分解恒等式及标定 · Factorization and calibration|Rulers.Periods.shear Rulers.Periods.calibrator Rulers.Periods.separate
13 748 L 总量的时间导数 · Time derivative of the total|Rulers.Periods.power Reaction.Cell.energyD
13 749 X 非零功率差的精确数值 · Exact nonzero power difference|Rulers.Launch.power Rulers.Launch.unequal
14 T256 L 从实际记录到静态整场 · Actual records to the static field|Cone.Recorder.actual Cone.Recorder.all_directions Cone.Recorder.static
14 750 M 标尺场与方向速率 · Rulers and directional rates|Rulers.Survey.stationary Cone.Recorder.fixed_label Intrinsic.Rulers.exact_tensor Intrinsic.Rulers.stopped
14 751 L 由一次标记预报迹 · Trace from one marker event|Rulers.Survey.source Rulers.Survey.trace Cone.Recorder.identity
14 752 L 两端识别和中间几何恒等式 · Two identifications and the geometric identity|Cone.Recorder.all_directions Cone.Recorder.fixed_label Cone.Recorder.static Intrinsic.Rulers.rigid
15 T257 L 扫描与有限性判据 · Scans and the finiteness criterion|Rulers.Survey.scan Rulers.Survey.finite Intrinsic.Tails.iff_finite
15 X5 X 正、无穷与零 · Positive finite, infinite and zero|Fork.rigid Rulers.Boundary.cylinder_test Rulers.Boundary.torus_test
15 753 L 两个可积量与充要判据 · Two integrals and the equivalence|Rulers.Survey.finite Intrinsic.Tails.estimate Intrinsic.Tails.bounds
15 754 X 圆柱的非零单位贡献 · Nonzero contribution per unit length|Rulers.Boundary.axial Rulers.Boundary.active Rulers.Boundary.cylinder_test
"""


def split_article(paper: str) -> tuple[str, list[str]]:
    """Keep all legacy obligations and independently bind the new named labels."""
    parts = paper.strip().split("\n\n---\n\n")
    if len(parts) != 480:
        raise ValueError("Expected 480 aligned sections")
    tags = re.findall(r"\\tag\{(\d+)\}", paper)
    if tags != editions.TAGS:
        raise ValueError("Unexpected equation numbering in the paper")
    from check_appendices_ij import check_labels as verify_ij

    verify_ij(parts[422:470])
    pages = parts[406:422]
    for n, part in enumerate(pages, 1):
        if not re.search(rf"^### H\.{n}　", part, re.M):
            raise ValueError(f"Unexpected Appendix H section numbering in {n}")
    return "\n\n".join(parts[:406] + parts[470:]), pages


def references() -> dict[str, str]:
    targets = {name: url.removeprefix(editions.CONTROL_BLOB)
               for name, url in editions.controller_targets().items()}
    for file in ("PROOFS.md", "PROOFS.en.md"):
        for name, path, number in editions.INDEX_LINK.findall((ROOT / file).read_text("utf-8")):
            location = f"{path}#L{number}"
            if targets.setdefault(name, location) != location:
                raise ValueError(f"Ambiguous proof key {name}")
    return targets


def labels(page: str) -> set[str]:
    equations = re.findall(r"\\tag\{(\d+)\}", page)
    theorems = re.findall(r"^\*\*(?:Theorem|定理) (\d+)", page, re.M)
    examples = re.findall(r"^\*\*(?:Counterexample|反例) H\.(\d+)", page, re.M)
    items = equations + ["T" + n for n in theorems] + ["X" + n for n in examples]
    if len(items) != len(set(items)):
        raise ValueError("Duplicate Appendix H label")
    return set(items)


def check_labels(pages: list[str]) -> None:
    for n, page in enumerate(pages, 1):
        expected = {row.split()[1] for row in ROUTES.splitlines() if row.startswith(f"{n} ")}
        if labels(page) != expected:
            raise ValueError(f"Unmatched Appendix H label on page {406+n}")


def generate() -> str:
    from collections import Counter

    table = """# 附录 H · Appendix H

[中文主文](../paper.md) · [English paper](../paper.en.md) · [中文补论](CONTROL.md) · [English supplement](CONTROL.en.md) · [595 条证明 · Theorem index](CONTROL.proofs.md) · [核验记录 · Replay log](CONTROL.txt)

主文第 407–422 页的定理 245–257、反例 H.1–H.5 及式（709）–（754）共 64 项。页码属于主文。每行列出该项最相关的 Lean 入口。同一个论证可能分散在多条声明中。

The 64 entries cover Theorems 245–257, Counterexamples H.1–H.5 and equations (709)–(754) on pp. 407–422 of the main paper. Each row lists relevant Lean declarations. Some arguments combine several results.

| 标记 · Key | 核查范围 · Scope |
| --- | --- |
| M | 模型、定义或几何约化。链接检验其数学用法。<br>Model, definition or geometric reduction. Links check its use. |
| L | 给定模型内的推导。<br>Deduction within the stated model. |
| X | 显式构造或反例。<br>Explicit construction or counterexample. |

在式（720）、（727）与（738）等处，程序从指定坐标或正交标架中的公式出发。弯曲时空的物理解释、材料是否存在、标定是否等于绝对能量，都要独立判断。

For (720), (727), (738) and related formulas, the formal development starts with specified coordinate or frame expressions. Physical interpretation, material realizability and absolute energy calibration require separate assessment.

| 页 · Page | 项目 · Entry | 标记 · Key | 内容 · Result | Lean |
| ---: | --- | :---: | --- | --- |
"""
    targets = references()
    seen = set()
    sources = {}
    paths = Counter()
    for entry in ROUTES.splitlines():
        label, names = entry.split("|")
        section, number, kind, desc = label.split(" ", 3)
        if number in seen or kind not in {"M", "L", "X"} or not names.strip():
            raise ValueError("Invalid proof guide row " + label)
        seen.add(number)
        links = []
        for name in names.split():
            url = targets[name]
            path, index = url.split("#L")
            if path not in sources:
                sources[path] = (ROOT / path).read_text("utf-8").splitlines()
            line = sources[path][int(index) - 1]
            end = name.rsplit(".", 1)[-1]
            if not re.search(r"\b(?:theorem|lemma)\s+(?:\w+\.)*" + re.escape(end) + r"\b", line):
                raise ValueError(f"Unverified proof location for {name}")
            links.append(f"[\x60{name}\x60]({url})")
            paths[url] += 1
        key = {"T": "定理 · Thm. ", "X": "反例 · Ex. H."}.get(number[0])
        display = key + number[1:] if key else f"({number})"
        table += f"| {406+int(section)} | {display} | {kind} | {desc} | {'<br>'.join(links)} |\n"
    if seen != (
        {str(n) for n in range(709, 755)}
        | {"T" + str(n) for n in range(245, 258)}
        | {"X" + str(n) for n in range(1, 6)}
    ):
        raise ValueError("Incomplete Appendix H coverage")
    table += "\n[检查对应表 · Check this guide](check_appendix_h.py) · [运行方法 · Reproduction](README.en.md)\n"
    return table


def audit() -> None:
    for file in ("paper.md", "paper.en.md"):
        _, pages = split_article((ROOT.parent / file).read_text("utf-8"))
        check_labels(pages)
    if GUIDE.read_text("utf-8") != generate():
        raise ValueError("Appendix H guide differs from the reviewed correspondence")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true", help="regenerate the correspondence")
    if parser.parse_args().write:
        GUIDE.write_text(generate(), encoding="utf-8", newline="\n")
    audit()
    print("Checked Appendix H in both editions: 13 theorems, 5 counterexamples, 46 equations.")
