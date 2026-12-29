"""Verify the reviewed correspondence for Appendices I and J.

This script checks section numbers, occurrences of labels and Lean paths.
Actual elaboration and kernel replay are separate, reproducible tests.
"""
from __future__ import annotations

import argparse
from pathlib import Path
import re

import editions

ROOT = Path(__file__).resolve().parent
GUIDE = ROOT / "APPENDICES-IJ.md"

# Section in the 48-page addition, printed claim, category, title | Lean keys
ROWS = """\
1 755 D 二元损失与归一化 · Binary loss and normalization|Moving.Hybrid.sum Moving.Hybrid.gain
1 756 D 二臂试验 · Two-arm trial|Moving.Hybrid.gain
1 757 D 受限和剩余收益 · Restricted and residual gains|Moving.Hybrid.sum Moving.Hybrid.split
1 T258 L 镜像子空间上的分解 · Splitting on the mirror subspace|Moving.Hybrid.sum Moving.Hybrid.gain Moving.Hybrid.split
1 758 L 含代价的两份信息 · Both gains with a measured cost|Moving.Hybrid.sum Moving.Hybrid.split Moving.Hybrid.Family.weighted
2 759 M 接线和指针 · Wiring and detector|Source.contact Source.expand Pointer.Meter.coherent Pointer.Meter.normal
2 760 L 工作源与频率 · Normal load and frequency|Source.expand Source.measured
2 T259 L 按分辨度约束速率 · Resolution controls rate|Pointer.Trials.visibility Pointer.Trials.residual Pointer.Trials.bound
2 761 L 局部作用强度 · Local strength|Pointer.Trials.bound
2 762 M 干涉估计 · Interference estimate|Pointer.Trials.visibility Pointer.Trials.residual Source.expand
3 763 L 实际源的剪切响应 · Shear response of the actual source|Elastic.series Elastic.reverse
3 764 D 横向波实验 · Transverse mode experiment|Elastic.dispersion
3 T260 L 因果传播限制 · Causal speed bound|Elastic.dispersion Elastic.local_rate Elastic.certificate
3 765 L 弹性响应给出的速率界 · Elastic rate bound|Elastic.certificate Elastic.local_rate
3 766 L 测量与刚度 · Measurement and rigidity|Elastic.rate Elastic.series
4 XI.1 X 有端口封闭而无极限 · Closed port without an endpoint|Pointer.Endpoint.calibration Pointer.Endpoint.angle Pointer.Endpoint.jump Pointer.Endpoint.failure Elastic.Edge.failure
4 767 D 连续区间内的脉冲 · Pulses in a finite interval|Pointer.Endpoint.calibration Pointer.Endpoint.angle
4 768 L 分辨率趋零与旋转 · Vanishing resolution and the resulting turn|Pointer.Endpoint.calibration Pointer.Endpoint.angle Pointer.Endpoint.jump Pointer.Endpoint.failure
5 769 D 有限预算的来路 · Backtracking with a finite budget|Network.Layout.wellFounded
5 T261 L 无穷来路判据 · Coverage criterion|Network.Layout.wellFounded Network.Layout.coverage_iff Network.Layout.witnessed
5 770 L 局部延迟与有限子水平集 · Local delays and finite sublevel sets|Network.Layout.bound Network.Layout.witnessed Network.Layout.edge
5 771 D 光程函数 · Optical distance function|Network.Layout.bound Network.Layout.witnessed
6 772 D 有限步转动 · Single turn|Contact.read_pulse Network.Array.reverse
6 T262 L 双向可达区域 · Reachable region in both directions|Network.Array.reverse Network.Layer.pass Network.Array.two_scans
6 773 L 足够的有限接线 · A sufficient finite set of links|Network.Array.two_scans Network.Array.finite_near
6 774 M 逆作用在同一区域 · Inverse action in the same region|Network.Local.restore Network.Layer.pass
7 T263 L 全阵列极限与恢复 · Global limit and recovery|Network.Array.strength Network.Array.direct Network.Array.bijective Network.Array.interchange Network.Array.conservation
7 775 L 两个钟速下的强度 · Bounds in both clocks|Network.Array.ceiling Network.Array.strength
7 776 M 有限截断的尾差 · Tail error at finite cutoff|Network.Array.single Network.Array.regular_cut Network.Array.direct
7 777 M 极限互逆 · Mutually inverse limits|Network.Array.bijective Network.Array.reversed
8 778 D 径向标架 · Radial frame|Elastic.Response.equivalence
8 779 D 三方向虚形变 · Virtual strain in three directions|Elastic.Response.equivalence
8 T264 L 应力与光程 · Stress and optical path|Elastic.Response.equivalence Elastic.Medium.control Material.Timeline.gravitational Material.Wiring.use
8 780 L 局部爱因斯坦检验 · Local Einstein test|Elastic.Response.equivalence
8 781 M 由斜率推得钟速增长界 · Growth from a slope estimate|Elastic.Medium.control Material.Timeline.gravitational
9 782 D 脉冲与钟速 · Pulses and lapse|Lattice.saturated Lattice.sonic
9 783 D 共同向量与局部标签 · Common vector and local tags|Lattice.fixed Lattice.portion Lattice.prepared
9 T265 L 两种制备供给同一介质 · One medium fed by two preparations|Lattice.portion Lattice.saturated Lattice.sonic Lattice.prepared
9 784 M 振幅与法向源 · Amplitudes and normal load|Lattice.portion Lattice.saturated Lattice.sonic Lattice.normal
10 XI.2 X 移动探测器 · Moving detector|Lattice.each_cell Lattice.flash_limit Lattice.nonuniform Lattice.Tube.combined
10 785 L 方差与收益 · Variance and gains|Lattice.variance Lattice.readout
10 T266 L 逐点与非一致极限 · Pointwise and nonuniform limits|Lattice.explosion Lattice.each_cell Lattice.flash_limit Lattice.nonuniform
10 786 L 闪光序列与噪声 · Flash sequence and noise|Lattice.explosion Lattice.flash_limit Lattice.Tube.combined
11 787 D 流与因果界 · Current and causal bound|Moving.Carriers.speed Moving.Carriers.no_entry
11 T267 L 单杆场约化 · Reduction to a single rod|Moving.Meridian.explicit Moving.LineField.local_phase Moving.Carriers.velocity Moving.Carriers.speed Moving.Carriers.no_entry
11 788 L 平移族与载流 · Translated profiles and currents|Moving.Meridian.explicit Moving.Carriers.velocity Moving.Carriers.speed Moving.Carriers.no_entry
11 789 L 局部反演 · Local inversion|Moving.LineField.local_phase Moving.Carriers.velocity
12 XI.3 X 任意光滑度仍允许历史汇合 · Smooth histories that merge|Moving.smooth_pair Moving.germ Moving.geometric Moving.loss Moving.Matter.coupled
12 790 D 平坦端点轨迹 · Path flat at the endpoint|Moving.smooth_pair Moving.germ
12 T268 L 只用瞬时字段的矛盾 · Obstruction for instantaneous fields|Moving.germ Moving.geometric Moving.loss
12 791 M 曲率梯度的区别 · Curvature gradient discriminant|Moving.geometric
13 792 D 两端口正响应 · Positive two-port response|Moving.Drive.shift Moving.Drive.bound
13 T269 L 由单杆判别整条轨迹 · One rod distinguishes whole paths|Moving.Carriers.identifies Moving.Drive.compare Moving.Drive.same
13 793 L 双向稳定性 · Two-sided stability|Moving.Drive.compare
13 794 L 导数与移相 · Derivative by phase shift|Moving.Drive.shift Moving.Drive.bound
14 795 D 正归一化态 · Positive normalized states|Moving.Hybrid.Family.determines Moving.Hybrid.Family.conservation
14 T270 L 带反馈的共同守恒 · Joint conservation under feedback|Moving.Rig.strength Moving.Hybrid.Family.track Moving.Hybrid.Family.inversion Moving.Hybrid.Family.determines Moving.Hybrid.Family.conservation
14 796 L 传输后的两种得分 · Transported scores|Moving.Hybrid.Family.conservation Moving.Hybrid.Family.weighted
14 797 M 标号与量子作用 · Label and quantum action|Moving.Hybrid.Family.track Moving.Hybrid.Family.inversion
15 T271 L 反馈在阵列中的实现 · Implementation on a feedback array|Moving.Instrument.actual Moving.Instrument.passage Moving.Instrument.distinct Moving.Instrument.held Moving.Instrument.complete
15 798 M 实际固有时与相位 · Actual proper time and phase|Moving.Instrument.actual Moving.Instrument.passage Moving.Instrument.distinct
16 799 D 最优算符与接口误差 · Optimal operator and interface error|Network.Resolution.best Network.Port.exact
16 T272 L 受限接口的最优值 · Optimal restricted gain|Network.Resolution.best Network.Resolution.pythagoras Network.Port.exact Network.Port.iff_value
16 800 L 理想值与实际值之差 · Full and accessible gains|Network.Port.exact Network.Port.iff_value Moving.Hybrid.Meter.two Tag.value
16 801 M 自伴性恒等式 · Self-adjointness identity|Tag.upper
17 802 D 标记接线 · Marker wiring|Tag.Plate.parts Tag.Plate.measured
17 T273 L 标记反演与误差 · Marker inversion and error|Network.Decoder.transmit Network.Decoder.exact_source Network.Decoder.identity Moving.Hybrid.Meter.error Moving.Instrument.excess
17 803 L 同标签源 · Same-label source|Network.Decoder.transmit Network.Decoder.exact_source Tag.Reading.prediction
17 804 L 由两列误差限制源偏差 · Bounding the source error|Network.Decoder.identity Network.Decoder.limit Network.Decoder.cost
18 XI.4 M 对角接口的具体算例见正文 · Explicit diagonal example worked out in the text|Network.Port.smaller Network.Decoder.sharp Network.Decoder.source_interval
18 805 M 二次式在正文中配方 · Quadratic completed in the text|Network.Port.smaller Network.Decoder.any
18 806 M 显式差额为纸笔计算 · Explicit deficit by hand|Network.Port.smaller Network.Decoder.sharp Network.Decoder.source_interval
19 807 D 归一化力计响应 · Normalized instrument response|Force.Needle.slope Force.Needle.offset
19 808 D 校准行程 · Calibration stroke|Force.Needle.slope
19 T274 L 偏移与标准族 · Offset and standard family|Force.Needle.slope Force.Needle.offset Force.Needle.vector Force.Standard.test Force.Standard.calibration
19 809 L 偏移力的方向 · Direction of the offset force|Force.Needle.offset Force.Needle.vector Force.Needle.nonnegative
20 XI.5 X 法向标定不唯一 · Nonuniqueness of the normal calibration|Force.Needle.reference_matters Force.Assay.unchanged
20 810 D 行程积分 · Stroke integral|Force.Stroke.difference
20 T275 L 路径无关的读数 · Path independence|Force.Stroke.difference Force.Stroke.independent Force.Needle.absolute
20 811 L 位移标准 · Offset standard|Force.Needle.absolute Force.Needle.reference_matters
21 812 D 用六个方向重建的几何量 · Geometric data from six directions|Force.Optics.read Force.Plate.value
21 813 L 双偏移恢复 · Recovery at two offsets|Force.Optics.read
21 T276 L 标记、方向和功 · Marker, directions and work|Force.Plate.value Moving.Hybrid.Meter.actual Moving.Hybrid.Survey.static Moving.Hybrid.Survey.motion
21 814 L 由早期信息重建总读数 · Reconstructing work from earlier information|Force.Plate.value Moving.Hybrid.Meter.actual Moving.Hybrid.Survey.static Moving.Hybrid.Survey.motion
22 XI.6 X 有限钟数不能保证有限功 · Finite count does not imply finite work|Moving.Reading.scan Moving.Instrument.conclusion Moving.Population.exact_count Moving.Population.coexist
22 T277 L 全空间积分的判据 · Criterion for a finite integral|Force.Plate.convergence Moving.Population.coexist
22 815 M 两种非负贡献 · Two nonnegative contributions|Force.Plate.convergence
22 816 L 有界段计数与极限 · Count on a segment and its limit|Moving.Population.exact_count Moving.Population.derivative
24 817 D 有向半弦与速率 · Oriented half chord and rate|Calibration.identity Calibration.change
24 T278 L 半弦的传递与圈数 · Chord transport and winding|Calibration.identity Calibration.change Calibration.persistent Calibration.turns
24 818 L 半弦演化与估计 · Evolution and estimates|Calibration.identity Calibration.change Calibration.persistent
24 819 L 整圈比较 · Comparison across a full turn|Calibration.turns
25 820 D 归一化方向 · Normalized direction|Calibration.Reference.positive
25 821 D 参考对比度 · Reference contrast|Calibration.Reference.stable Calibration.Reference.range
25 T279 L 由当前方向识别历史 · Histories from current directions|Calibration.Reference.stable Calibration.Standards.outputs Calibration.Standards.conserved Calibration.Standards.physical
25 822 L 两臂的有向面积 · Oriented area of the arms|Calibration.Reference.area
26 XJ.1 X 两条接近的轨道 · Two approaching trajectories|Calibration.Closing.approaching Calibration.Closing.obstruction Calibration.Closing.comparison Calibration.Closing.instability
26 823 L 解的核查 · Verification of the solution|Calibration.Closing.flow Calibration.Closing.operates
26 T280 M 二钟限制与参考钟判别 · Two-clock obstruction and reference test|Calibration.Closing.approaching Calibration.Closing.obstruction Calibration.Closing.comparison Calibration.Closing.instability
26 824 M 精确数值由文中代入得到 · Value by substitution in the text|Calibration.Closing.comparison Calibration.Closing.initial
27 825 D 由五钟读数制备 · Preparation from five clocks|Calibration.PairSource.information Calibration.fraction
27 T281 L 由参考钟接到读出末端 · From reference clocks to the receiver|Calibration.PairSource.information Calibration.Trial.conserved Calibration.Trial.universal Calibration.Standards.complete Calibration.Trial.transports
27 826 L 传输的和与标记源 · Transmitted sum and marker source|Calibration.PairSource.information Calibration.Trial.conserved Calibration.Trial.universal Calibration.Trial.transports Calibration.Trial.spectroscopy
28 827 D 概率尾 · Probability tails|Calibration.Sampling.Detector.truncate
28 T282 L 一致紧性的充要判据 · Exact uniform tightness criterion|Calibration.Sampling.stable Calibration.Sampling.necessary Calibration.Sampling.criterion
28 828 L 逐点到平均 · Pointwise to average|Calibration.Sampling.criterion
28 829 M 逃逸权重的试验函数 · Test for escaping mass|Calibration.Sampling.necessary
29 T283 L 有限时取样与覆盖 · Bounded-time sampling and coverage|Calibration.Sampling.uniform Calibration.Sampling.transport Calibration.Sampling.lost Calibration.Sampling.equivalent
29 830 L 可达集限制概率尾 · Reach limits the tail|Calibration.Sampling.uniform Calibration.Sampling.transport
29 831 L 固定原子的逃逸 · Escape from a fixed atom|Calibration.Sampling.atomic Calibration.Sampling.lost
30 T284 L 物理接收极限 · Limit at the physical receiver|Calibration.Trial.off Calibration.Trial.retained Calibration.Trial.from_one Calibration.Trial.precision Calibration.Trial.impossible_flash
30 832 L 接收到的两份收益 · Two received gains|Calibration.Trial.retained Calibration.Trial.from_one
30 833 L 有限预算误差 · Finite-budget error|Calibration.Trial.off Calibration.Trial.precision
31 834 D 倍增检验 · Doubling test|Calibration.Scale.measured
31 T285 L 类内标定与独立性 · Calibration and independence within the class|Calibration.Scale.measured Calibration.Scale.offset Calibration.Scale.selects Calibration.Scale.absolute Calibration.Scale.independent
31 835 L 零偏移标准 · Zero-offset standard|Calibration.Scale.absolute
31 836 L 双点偏移量 · Offset from two points|Calibration.Scale.measured Calibration.Scale.offset
32 T286 L 量子读出上的校准 · Calibration by quantum readout|Calibration.Pilot.actual Calibration.Pilot.live Calibration.Pilot.read Calibration.Pilot.test Calibration.Pilot.residual
32 837 L 反转的交叉项 · Cross term by reversals|Calibration.Pilot.actual Calibration.Pilot.read
32 838 L 偏差上界 · Error bound|Calibration.Pilot.residual
33 839 D 法向与剪切 · Normal and shear terms|Calibration.Patch.value
33 T287 L 唯一性与零点 · Uniqueness and zero|Calibration.Patch.value Calibration.Patch.unique Calibration.Patch.dominates Calibration.Patch.silent
33 840 L 单元功与界 · Cell work and bounds|Calibration.Patch.value Calibration.Patch.dominates Calibration.Patch.silent Calibration.Patch.bounds
34 T288 L 早期和与当下总量 · Past sum and current work|Calibration.Trial.transports Calibration.Trial.law Calibration.Trial.change_sq Calibration.Pilot.calibrated Calibration.Pilot.source
34 841 D 标记源反演 · Marker inversion|Calibration.Trial.transports
34 842 L 读数与下界 · Reading and lower bound|Calibration.Trial.law Calibration.Trial.recovered
34 843 L 平方差 · Difference of squares|Calibration.Trial.change_sq
35 844 D 谱线的材料响应 · Constitutive response of spectral lines|Calibration.Frame.fixed
35 845 M 六方向测量设置 · Six directional settings|Calibration.Frame.correct
35 T289 L 各方向变化与静态判据 · Directional rates and the static test|Calibration.Frame.correct Calibration.Frame.fixed Calibration.Frame.rest Calibration.Frame.directional Calibration.Frame.static
35 846 L 由杆长和早期信息求功 · Work from rods and earlier information|Calibration.Frame.directional
36 T290 L 固定测度下的守恒 · Conservation at fixed measure|Calibration.Patch.charged Calibration.Patch.finite Calibration.Patch.zero Calibration.Frame.predict Calibration.Frame.conserved
36 847 L 积分预报 · Integrated prediction|Calibration.Frame.predict
36 848 L 静态等式 · Static equality|Calibration.Frame.conserved
36 849 L 可积性充要条件 · Integrability criterion|Calibration.Patch.finite
37 T291 L 两条证明路线的对照 · Independent proof route|Calibration.Frame.geometric Calibration.Frame.control
37 850 L 无量子输入的几何验证 · Geometric check without the quantum input|Calibration.Frame.geometric Calibration.Frame.control
38 851 D 材料标定与参考线 · Material calibration and reference line|Calibration.Trial.standardizes
38 852 M 法向与压强方程 · Normal and pressure equations|Calibration.Trial.pressure_value Calibration.Round.match_field
38 T292 L 材料响应与实功率 · Material response and physical power|Calibration.Trial.standardizes Calibration.Trial.pressure_value Calibration.Round.energy Calibration.Round.mechanical Calibration.Round.growth
38 853 L 功、压强和变化率 · Work, pressure and rate|Calibration.Trial.pressure_value Calibration.Round.energy Calibration.Round.mechanical Calibration.Round.growth
38 854 L 从虚行程到实路径 · From a virtual stroke to the actual path|Calibration.Trial.standardizes Calibration.Round.nearby
39 T293 L 封闭球面解 · Closed sphere solution|Calibration.Closed.energy Calibration.Closed.conserved Calibration.Tensor.fixed_radius
39 855 M 半径与标定 · Radius and calibration|Calibration.Closed.energy Calibration.Closed.field
39 856 L 全张量与做功读数 · Full tensor and work|Calibration.Tensor.fixed_radius Calibration.Tensor.static
39 XJ.2 X 无标记真空的零点 · Zero in the unmarked vacuum|Calibration.Closed.vacuum Calibration.Closed.unmarked
39 857 M 平直三环面的曲率读数 · Flat torus curvature reading|Calibration.Closed.vacuum Calibration.Closed.unmarked Calibration.Closed.flat
40 XJ.3 X 各向同性下的反例 · Isotropic counterexample|Calibration.Expansion.Index.field Calibration.Tensor.expanding Calibration.Expansion.Index.common_band Calibration.Expansion.three Calibration.Expansion.impossible
40 858 L 膨胀解与应力 · Expanding solution and stress|Calibration.Expansion.Index.field Calibration.Tensor.expanding
40 T294 L 同一读数不能给出功率 · Underdetermined power|Calibration.Expansion.Index.common_band Calibration.Expansion.three Calibration.Expansion.impossible
40 859 L 初始数据及三种功率 · Initial data and three powers|Calibration.Expansion.Index.common_band Calibration.Expansion.three
41 860 M 双轴度规与固有时 · Biaxial metric and proper time|Calibration.Biaxial.proper Calibration.Biaxial.Mix.longitudinal
41 861 D 预置材料响应 · Prescribed material response|Calibration.Biaxial.Mix.loaded
41 T295 L 物质与定向压强 · Matter and directional pressure|Calibration.Biaxial.proper Calibration.Biaxial.Mix.longitudinal Calibration.Biaxial.Mix.loaded Calibration.Biaxial.Mix.dominant Calibration.Biaxial.Mix.pressure_work
41 862 L 密度与压强条件 · Density and pressure tests|Calibration.Biaxial.Mix.loaded Calibration.Biaxial.Mix.dominant
41 863 L 压力做功 · Pressure work|Calibration.Biaxial.proper Calibration.Biaxial.Mix.longitudinal Calibration.Biaxial.Mix.pressure_work
42 864 M 辅助几何量 · Auxiliary geometric quantities|Calibration.Biaxial.Mix.einstein
42 T296 L 场方程与读数 · Field equations and readout|Calibration.Biaxial.Mix.einstein Calibration.Tensor.gravity Calibration.Tensor.shearing Calibration.Biaxial.Mix.actual Calibration.Tensor.calibrated
42 865 L 整个爱因斯坦张量 · Complete Einstein tensor|Calibration.Biaxial.Mix.einstein Calibration.Tensor.gravity Calibration.Tensor.shearing
42 866 L 法向检验与预报 · Normal test and prediction|Calibration.Biaxial.Mix.einstein Calibration.Biaxial.Mix.actual Calibration.Tensor.calibrated
42 867 L 横向方程 · Transverse equation|Calibration.Biaxial.Mix.einstein Calibration.Tensor.shearing
43 XJ.4 X 相同方向数据与相反功率 · Matched directions and opposite powers|Calibration.Biaxial.Mix.matched Calibration.Biaxial.Mix.faithful Calibration.Biaxial.Mix.slope_work Calibration.Tensor.realized Calibration.Tensor.fails
43 T297 L 排除统一快照函数 · No universal snapshot function|Calibration.Biaxial.Mix.matched Calibration.Biaxial.Mix.faithful Calibration.Tensor.realized Calibration.Tensor.fails
43 868 L 共同瞬时数据 · Common instantaneous data|Calibration.Biaxial.Mix.matched Calibration.Biaxial.Mix.faithful
43 869 L 初始导数 · Initial derivatives|Calibration.Biaxial.Mix.slope_work
44 870 L 压力与几何的贡献 · Pressure and geometry contributions|Calibration.Biaxial.Mix.response Calibration.Biaxial.Mix.rate
44 T298 L 独立的两个零点 · Independent zeros|Calibration.Biaxial.Mix.rate Calibration.Biaxial.independent Calibration.Biaxial.speeds
44 871 L 临界材料的区分 · Distinguishing the critical media|Calibration.Biaxial.independent Calibration.Biaxial.speeds
45 XJ.5 X 切片依赖 · Dependence on the slicing|Calibration.Tilt.global Calibration.Tilt.projection Calibration.Tilt.bending Calibration.Tilt.gauss Calibration.Tensor.projection Calibration.Tilt.obstruction
45 872 M 时空与全局图像 · Spacetime and global graph|Calibration.Tilt.global
45 T299 L 切片上的投影 · Projections on a slice|Calibration.Tilt.projection Calibration.Tilt.bending Calibration.Tilt.gauss Calibration.Tensor.projection
45 873 L 方向速率和余子式 · Directional rate and cofactor|Calibration.Tilt.bending Calibration.Tilt.gauss
45 874 L 法向与切向标架 · Normal and tangent frame|Calibration.Tilt.projection Calibration.Tensor.projection
46 T300 L 局部积分的不变性障碍 · Obstruction to invariance of local integrals|Calibration.Tilt.range Calibration.Tilt.obstruction Calibration.Tilt.discrepancy Calibration.Tilt.compensated Calibration.Tensor.separated
46 875 L 相等的充要条件 · Criterion for equality|Calibration.Tilt.obstruction Calibration.Tensor.separated
46 876 M 体积积分 · Proper volume integral|Calibration.Tilt.range Calibration.Tilt.obstruction
46 877 L 长度界与差额 · Length bounds and deficit|Calibration.Tilt.range Calibration.Tilt.discrepancy
"""


def entries():
    found = set()
    for row in ROWS.splitlines():
        left, right = row.split("|")
        n, key, kind, title = left.split(" ", 3)
        names = right.split()
        if key in found or kind not in ("L", "X", "D", "M") or " · " not in title:
            raise ValueError("Ambiguous row " + row)
        if not 1 <= int(n) <= 48 or not names or len(set(names)) != len(names):
            raise ValueError("Malformed proof list for " + key)
        found.add(key)
        yield int(n), key, kind, title, names
    expected = ({str(n) for n in range(755, 878)}
                | {"T" + str(n) for n in range(258, 301)}
                | {"XI." + str(n) for n in range(1, 7)}
                | {"XJ." + str(n) for n in range(1, 6)})
    if found != expected:
        raise ValueError("Incomplete numbered coverage")


def labels(page: str) -> list[str]:
    equations = re.findall(r"\\tag\{(\d+)\}", page)
    statements = re.findall(r"^\*\*(?:Theorem|定理) (\d+)", page, re.M)
    examples = re.findall(r"^(?:\*\*|### [IJ]\.\d+　)(?:Counterexample|反例) ([IJ]\.\d+)", page, re.M)
    return sorted(equations + ["T" + n for n in statements] + ["X" + n for n in examples])


def check_labels(pages: list[str]) -> None:
    rows = list(entries())
    if len(pages) != 48:
        raise ValueError("Expected 48 sections for I and J")
    for n, page in enumerate(pages, 1):
        lab = ("I." + str(n)) if n <= 23 else ("J." + str(n - 23))
        expected = sorted(key for i, key, *_ in rows if i == n)
        if not re.search(rf"^### {re.escape(lab)}　", page, re.M) or labels(page) != expected:
            raise ValueError("Incorrect numbered claims in " + lab)


def guide() -> str:
    title = """# 附录 I、J 逐项对照 · Appendices I and J

[中文正文](../paper.md) · [English paper](../paper.en.md) · [网络补论](NETWORK.md) · [Calibration](CALIBRATION.en.md)

涵盖第 423 至 470 页的 43 条定理、11 个反例及 123 个编号公式。每行列出推导的主要依据。原文中的实验前提、量纲和观测解释保留其条件性。交叉引用不能代替证明检查。

This guide covers 43 theorems, 11 counterexamples and 123 numbered equations on pages 423–470. Each row names the main supporting results. The operational interpretation and physical input laws remain conditional. A link check cannot certify a proof.

|记号 · Key|含义 · Meaning|
|---|---|
|L|模型内的 Lean 结论，可能由多条合取或换记号得到 · Lean results in the model, sometimes combined or written in other notation|
|X|有形式化见证或具体障碍的反例 · Formal witness or obstruction|
|D|定义或试验设置。链接给出使用它的结果 · Definition or test setup, with results using it|
|M|结合形式化步骤和正文推导或物理识别 · Argument also uses the text or a physical identification|

式（805）、（806）中的对角接口最优化和式（824）的特定根式在本版由正文推算。相应链接给出一般差额判据和轨线守恒。读者可分别核对[早期接线](CONTROL.proofs.md)、[网络](NETWORK.proofs.md)与[标定](CALIBRATION.proofs.md)的逐条证明和公理依赖。

In this edition the diagonal optimum in (805)–(806) and the particular radical in (824) are worked out in the text. The links give the general deficit and trajectory results. The [control](CONTROL.proofs.md), [network](NETWORK.proofs.md) and [calibration](CALIBRATION.proofs.md) indices link to individual declarations and their axiom reports.

|页 · Page|编号 · Label|类别 · Key|论点 · Claim|Lean|
|---:|---|:---:|---|---|
"""
    targets = editions.controller_targets() | editions.circuit_targets()
    files = {}
    used = []
    for n, key, kind, topic, names in entries():
        anchors = []
        for name in names:
            target = targets[name].split("/verification/", 1)[1]
            path, line = target.split("#L")
            if path not in files:
                files[path] = (ROOT / path).read_text("utf-8").splitlines()
            end = re.escape(name.split(".")[-1])
            if not re.match(rf"^(?:theorem|lemma) (?:[\w.]+\.)?{end}\b", files[path][int(line) - 1]):
                raise ValueError("Stale source position " + name)
            used.append(target)
            anchors.append(f"[\x60{name}\x60]({target})")
        label = key[1:] if key.startswith("X") else key if key.startswith("T") else f"({key})"
        title += f"| {422+n} | {label} | {kind} | {topic} | {'<br>'.join(anchors)} |\n"
    if (len(used), len(set(used))) != (462, 248):
        raise ValueError("Unexpected theorem reference totals")
    return title + "\n[对应表检查 · Check this guide](check_appendices_ij.py) · [复现 · Reproduction](README.en.md)\n"


def audit():
    for file in ("paper.md", "paper.en.md"):
        parts = (ROOT.parent / file).read_text("utf-8").strip().split("\n\n---\n\n")
        check_labels(parts[422:470])
    if GUIDE.read_text("utf-8") != guide():
        raise ValueError("Appendix guide drift")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true", help="build the reviewed guide")
    if parser.parse_args().write:
        GUIDE.write_text(guide(), encoding="utf-8", newline="\n")
    audit()
    print("Verified I and J: 43 theorems, 11 counterexamples, 123 equations, 462 links.")


if __name__ == "__main__":
    main()
