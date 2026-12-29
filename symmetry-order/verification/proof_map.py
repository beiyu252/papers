"""Build or verify the self-contained bilingual proof reader.

Run "python proof_map.py --check" to compare the published HTML with the
checked-in audit and proof indices. This compares records and presentation.
The actual dependency traversal takes place in Lean (formal/Audit.lean).
"""

from __future__ import annotations

import argparse
import json
from pathlib import Path
import re

import check_lean as check
import editions

ROOT = Path(__file__).resolve().parent


def ensure(ok: bool, message: str) -> None:
    if not ok:
        raise ValueError(message)


TOPICS = [
    [
        "Reaction.Pauli.contrast",
        "Reaction.Pauli.all",
        "最优预测",
        "Optimal score",
        "G.2 · 353",
        "由密度矩阵出发，允许偏置，检查混合态和边界态。",
        "Optimize over biased scores, including mixed states and the edge of the ball.",
    ],
    [
        "Reaction.Pauli.local_drift",
        "Reaction.Pauli.instant",
        "自旋漂移",
        "Spin drift",
        "G.3 · 354",
        "两支反作用不同时，局部称序和的变化率含两个生成元之差。",
        "Different backreactions enter the local rate through the difference of two generators.",
    ],
    [
        "Reaction.partition",
        "Prediction.Trial.decompose",
        "应力涨落",
        "Stress noise",
        "G.4 · 354",
        "分别优化两个通道。装置的应力二阶矩和几何都改变分配。",
        "Optimize the channels separately. The second stress moment and geometry change the split.",
    ],
    [
        "Reaction.extract",
        "Reaction.Sample.variance",
        "五次发送",
        "Five readings",
        "G.5 · 355",
        "从五个非零增益的实验恢复参照、几何及应力矩。",
        "Five nonzero-coupling trials recover the reference, geometry and stress moments.",
    ],
    [
        "Reaction.transport",
        "Reaction.calibrated",
        "沿用旧参照",
        "Stored reference",
        "G.6 · 355",
        "先检验旧参照，再检查怎样消去仪表对应的代价。",
        "Test the stored reference and follow elimination of the meter cost.",
    ],
    [
        "Reaction.Flow.isolated",
        "Reaction.Flow.near",
        "隔离与解",
        "Closed inputs",
        "G.8 · 356",
        "零外端口使同一内部方程适用。解的唯一性另用局部正则性。",
        "Closing the port gives a common internal equation. Local regularity supplies uniqueness.",
    ],
    [
        "Reaction.Cell.local_solution",
        "Reaction.Cell.exists_local",
        "约束传播",
        "Constraint",
        "G.10 · 357",
        "检查初值的引力约束如何在带装置的演化下传播。",
        "Follow propagation of the gravitational constraint in the presence of the apparatus.",
    ],
    [
        "Reaction.Cell.iff_test",
        "Reaction.Cell.realize_blind",
        "辨识判据",
        "Rank criterion",
        "G.12 · 358",
        "将必要性追到能实现的两条不同解。",
        "Trace necessity to two distinct realizable solutions.",
    ],
    [
        "Reaction.Cell.Family.law3",
        "Reaction.Cell.Family.source_recovery",
        "三向尺度律",
        "Three scales",
        "G.15 · 360",
        "由实际装置、各方向伸缩和跨时参照恢复标定总量。",
        "Recover a calibrated total from the apparatus, directional rates and an earlier reference.",
    ],
    [
        "Reaction.Cell.Ensemble.minimax",
        "Reaction.Cell.Ensemble.gap",
        "制备歧义",
        "Preparations",
        "G.19 · 362",
        "单份密度矩阵相同，分支引力的事件统计仍不同。",
        "A single-copy density matrix can mask different event statistics under branch gravity.",
    ],
    [
        "Reaction.Release.faithful",
        "Reaction.Release.equal",
        "历史分支",
        "Branching",
        "G.24 · 364",
        "高阶导数相同仍可能有不止一个未来。检查忠实读数的限制。",
        "Even agreement of derivatives can allow multiple futures. Check the limit on faithful records.",
    ],
    [
        "Reaction.Release.failure",
        "Reaction.Release.measured",
        "反作用反例",
        "Active source",
        "G.24 · 364",
        "验证两个时刻的实际最优预测和仍在进动的源。",
        "Check the two optimal scores and the precessing source.",
    ],
    [
        "Reaction.Closed.Orbit.longitudinal",
        "Reaction.Closed.Orbit.so",
        "纵向源",
        "Polarization",
        "G.26 · 365",
        "由镜像实验与自旋模得到纵向平方，法向约束确定符号。",
        "The spin norm and mirror score give the longitudinal square. Gravity fixes its sign.",
    ],
    [
        "Reaction.Closed.Orbit.from_information",
        "Reaction.Closed.Orbit.factor",
        "圆球尺度律",
        "Round law",
        "G.27 · 366",
        "检查几何体积、法向方程和称序参照如何在此相遇。",
        "Locate the volume, normal equation and reference in the same derivation.",
    ],
    [
        "Reaction.Closed.Orbit.static",
        "Reaction.Closed.Orbit.affine",
        "静止初值",
        "Rest data",
        "G.29 · 367",
        "这个特定能谱的一个静止时刻已足够。",
        "For this level curve a single instant of rest suffices.",
    ],
    [
        "Reaction.Pulse.constant",
        "Reaction.Pulse.filled",
        "静态守恒",
        "Fixed lengths",
        "G.33 · 369",
        "压力和称收益变化，配平总量仍保持不变。",
        "Pressure and one gain change while the calibrated total stays fixed.",
    ],
    [
        "Reaction.Pulse.obstruction",
        "Reaction.Pulse.changing",
        "类时对称",
        "Timelike flow",
        "G.33 · 369",
        "沿时曲线求曲率导数，排除该处的类时等距流。",
        "A curvature derivative obstructs timelike isometries at the event.",
    ],
    [
        "Reaction.Material.binding",
        "Intrinsic.Star.Body.overcounts",
        "恒星束缚差",
        "Binding gap",
        "G.44 · 374",
        "比较外部质量和内部固有体积积分。",
        "Compare exterior mass with a proper interior integral.",
    ],
    [
        "Reaction.Cloud.separation",
        "Reaction.Cloud.energy",
        "质量分离",
        "Dust masses",
        "G.46 · 375",
        "相同读数设置可以检出不同极化导致的质量差。",
        "A fixed readout protocol detects a mass difference across polarizations.",
    ],
    [
        "Reaction.Tail.Profile.iff_weighted",
        "Reaction.Tail.Profile.weighted",
        "无穷远",
        "Infinity",
        "G.48 · 376",
        "局部信息衰减需要加上半径权重才给出这里的收敛判据。",
        "A power of radius turns local decay into a convergence test in these models.",
    ],
    [
        "Reaction.Coherent.Motion.skew",
        "Reaction.Coherent.trial",
        "振幅导数",
        "Local generator",
        "G.38 · 371",
        "由全部短时探测的概率缺额推得反自伴条件。",
        "Use short-time probability deficits on all probes to get skew adjointness.",
    ],
    [
        "Reaction.Coherent.Motion.onto",
        "Reaction.Coherent.Motion.isometry",
        "逆演化",
        "Inverse motion",
        "G.38 · 371",
        "等距性还需要满射。投影的连续性补上这一步。",
        "Continuity of the defect projection supplies surjectivity in addition to isometry.",
    ],
    [
        "Reaction.Coherent.Motion.closed_system",
        "Reaction.Coherent.detected",
        "联合辨识",
        "Joint access",
        "G.39 · 372",
        "允许全部联合评分时，逆搬运保证两个初始态可以区分。",
        "With all joint scores available, inverse transport separates the initial states.",
    ],
    [
        "Reaction.Coherent.Motion.stationary",
        "Intrinsic.Operator.Geometry.static",
        "刚性扫描",
        "Rigid scans",
        "G.40 · 372",
        "比较两组扫描。要求空间长度算符固定，允许装置演化。",
        "Compare scans with fixed spatial length operators and an evolving apparatus.",
    ],
    [
        "Reaction.Kick.measured",
        "Reaction.Kick.prices",
        "量子关联",
        "Correlations",
        "G.42 · 373",
        "在相互作用后用两档耦合符号测非对易关联。",
        "Measure a joint correlation after interaction using two signs of the coupling.",
    ],
    [
        "Reaction.Copies.density_bound",
        "Reaction.Copies.Instrument.limit",
        "有限样本",
        "Sampling",
        "G.43 · 374",
        "追踪密度无偏估计的方差下界。",
        "Trace the variance bound for an unbiased density estimate.",
    ],
    [
        "Reaction.Joint.drift",
        "Reaction.Joint.polynomial",
        "联合功率",
        "Operator power",
        "G.41 · 373",
        "检验联合测量中几何与应力的相关项。",
        "Track correlations of geometry and stress in the joint reading.",
    ],
    [
        "Reaction.Kick.invisible",
        "Reaction.Kick.local_state",
        "边缘态",
        "Marginal",
        "G.42 · 373",
        "局部装置看不到的相位差仍在联合态中。",
        "A phase hidden in the local state remains present in the joint state.",
    ],
    [
        "Reaction.Support.cannot_extend",
        "Reaction.Support.no_positive",
        "有限性障碍",
        "Finite total",
        "G.51 · 378",
        "平移等价和有限可加性限制非紧圆柱的总量。",
        "Translation equivalence and finite additivity constrain the cylinder total.",
    ],
    [
        "Reaction.Coherent.Motion.closed_system",
        "",
        "检查前提",
        "Premises",
        "G.39 · 372",
        "复核联合称序定理没有引用哪些标定结论。",
        "Inspect which calibration results are excluded from the joint conservation proof.",
    ],
    [
        "Reaction.Spectrum.Path.transport",
        "Reaction.Spectrum.Path.recover",
        "能谱倍率",
        "Level curve",
        "G.54 · 379",
        "从称序与纯度恢复极化，代入具有独立能谱的法向约束。",
        "Use the measured contrast and purity to recover the source in a strain-dependent spectrum.",
    ],
    [
        "Reaction.Spectrum.Path.ratio",
        "Reaction.Spectrum.Path.transport",
        "能量比",
        "Energy ratio",
        "G.54 · 379",
        "两次能量比由实际的能级曲线决定。",
        "The occupied level curve fixes the ratio of the two energies.",
    ],
    [
        "Reaction.Spectrum.Path.power",
        "Reaction.Spectrum.virtual",
        "虚功",
        "Virtual work",
        "G.55 · 380",
        "由固定态导数推得真实轨道上的做功率。",
        "Pass from the derivative at fixed state to power along a trajectory.",
    ],
    [
        "Reaction.Spectrum.Path.einstein",
        "Reaction.Spectrum.Path.reduced",
        "加速度",
        "Acceleration",
        "G.55 · 380",
        "从法向约束恢复空间方程时，约去速度必须有理由。",
        "Check the nonzero speed required to recover the spatial equation.",
    ],
    [
        "Reaction.Spectrum.Radius.smooth_test",
        "Reaction.Spectrum.Radius.sameDeriv",
        "全阶记录",
        "All orders",
        "G.58 · 381",
        "用所有过去的导数也看不到初态中的扇区标记。",
        "Even all past derivatives can miss the initial sector.",
    ],
    [
        "Reaction.Spectrum.available",
        "Reaction.Spectrum.synthesize",
        "合成观测量",
        "Synthesis",
        "G.61 · 383",
        "从给定的装置仪表构造任意双块读数。",
        "Synthesize an arbitrary two-block score from the available meters.",
    ],
    [
        "Reaction.Spectrum.threshold_noise",
        "Reaction.Spectrum.signed_gap",
        "精度界",
        "Resolution",
        "G.63 · 384",
        "只要两段容许读数有重叠，就无法保证判别。",
        "Overlap of the two error intervals precludes a guaranteed decision.",
    ],
    [
        "Reaction.Spectrum.Radius.contrasts",
        "Reaction.Spectrum.Radius.indistinct",
        "三种称序和",
        "Three contrasts",
        "G.62 · 383",
        "同一装置上的三个实验有各自的最优值。",
        "Three tests on one apparatus have different optima.",
    ],
    [
        "Reaction.Spectrum.Radius.no_future_reader",
        "Reaction.Spectrum.Radius.energy_gap",
        "能量预报",
        "Forecast",
        "G.59 · 382",
        "不同的未来总量可以匹配完全相同的可见过去。",
        "Different future totals can match an identical visible past.",
    ],
    [
        "Reaction.Spectrum.Radius.counterexample",
        "Reaction.Spectrum.Radius.coupled",
        "良定反例",
        "Regular pair",
        "G.62 · 383",
        "把完整场方程、可见历史、能量排序和三种辨识放在一起。",
        "Inspect field equations, visible records, energy ordering and three contrasts together.",
    ],
    [
        "Intrinsic.Spherical.Body.Model.whole",
        "Intrinsic.Spherical.Body.Model.conserved",
        "整体定理",
        "Full theorem",
        "F.85 · 326",
        "定理 180 将制备、标尺、壳层与外部读数放进同一命题。沿本路径检查不同时刻的物理质量为何相等。",
        "Theorem 180 brings preparations, rulers, shells and exterior readings into one statement. Follow this path to check equality of physical masses at different times.",
    ],
    [
        "Intrinsic.sum",
        "Prediction.Trial.decompose",
        "非线性称序",
        "Nonlinear gains",
        "F.3 · 285",
        "固定制备对，用同一平方损失优化两项。速率的余子式决定其分配。参照能否跨时使用另需检验。",
        "Optimize both gains for one preparation pair and the same quadratic loss. Rate cofactors determine their split. Reuse of a reference is a separate test.",
    ],
    [
        "Intrinsic.Shift.two",
        "Intrinsic.Shift.invert",
        "速率符号",
        "Rate signs",
        "F.4 · 286",
        "余子式保留了二次信息，也产生符号简并。两组预偏置消除歧义并恢复矩阵。",
        "Cofactors retain quadratic information and admit sign ambiguity. Two pre-shifts remove the ambiguity and recover the matrix.",
    ],
    [
        "Intrinsic.Precision.isolated",
        "Intrinsic.Precision.digits",
        "逐尺度传播",
        "Propagation",
        "F.6 · 287",
        "同一状态的两个解若能分开就要跨越无穷多个阈值。检查下界和发散的作用。",
        "Two solutions separating from a common state must cross infinitely many thresholds. Check where divergence of the summed lower bounds enters.",
    ],
    [
        "Intrinsic.Precision.Device.reference",
        "Intrinsic.Precision.Device.identifies",
        "历史制备",
        "History states",
        "F.7 · 287",
        "由封闭端口和内部响应控制导出切片的辨认能力，再转移制备参照。",
        "Control internal response with the external port closed. Infer slice identification and then transport the reference.",
    ],
    [
        "Intrinsic.Delay.faithful",
        "Intrinsic.Delay.all_jets",
        "光滑分支",
        "Smooth branches",
        "F.11 · 289",
        "两条解的全部过去连同任意阶导数都相同。若以后可辨，忠实的因果收益不可能恒定。",
        "The complete past including all derivatives agrees. If later observations distinguish the histories, a faithful causal gain cannot remain constant.",
    ],
    [
        "Intrinsic.Exchange.Dilation.criterion",
        "Intrinsic.Exchange.Dilation.defect",
        "环境记录",
        "Port records",
        "F.15 · 291",
        "在等距扩张中，输出通道的平方代价有一个正缺项。它使相干泄漏可检验。",
        "For an isometric dilation a positive defect enters the squared output cost. It makes coherent leakage testable.",
    ],
    [
        "Intrinsic.Exchange.Flip.reduced",
        "Intrinsic.Exchange.partial_score",
        "可逆推的损失",
        "Identifiable loss",
        "F.17 · 292",
        "一个可由统计反推的量子通道仍可严格损失制备判别收益。",
        "A channel whose input is identifiable from output statistics can strictly reduce the discrimination gain.",
    ],
    [
        "Intrinsic.Exchange.Dilation.protocol",
        "Intrinsic.Exchange.Dilation.finite_total",
        "量子仪器",
        "Quantum protocol",
        "F.52 · 310",
        "只用各个端口的强度检验与有限次运算逼近非对易的体积总量，极限单独证明。",
        "Port intensities and finite operations approximate a noncommutative volume total. Convergence is proved separately.",
    ],
    [
        "Intrinsic.Precision.Device",
        "",
        "检验隔离前提",
        "Isolation premises",
        "F.7 · 287",
        "内部响应的定义不得借用待证的可辨识性或总收益。检查排除清单中的具体声明。",
        "Inspect the exclusions to ensure the response model does not invoke the target identification or total gain.",
    ],
    [
        "Intrinsic.full",
        "Intrinsic.Rulers.unchanged",
        "静态结论",
        "Static theorem",
        "F.24 · 296",
        "逐方向长度持续不变使局部几何固定。称序守恒另行转移正参照。",
        "Persistent directional rigidity fixes the local geometry. Gain conservation independently transfers the positive reference.",
    ],
    [
        "Intrinsic.scan_iff",
        "Intrinsic.valid",
        "扫描判据",
        "Scan criterion",
        "F.22 · 295",
        "对全部正信号都要一致时，可用区域指示函数反推仪器对体积的处理。",
        "To require agreement on all positive signals, test indicators and infer how the instrument treats volume.",
    ],
    [
        "Intrinsic.pair_signal",
        "Intrinsic.principal",
        "方向公式",
        "Directional law",
        "F.28 · 298",
        "计算各对主伸缩率的乘积，再与内禀曲率合并。总量取决于体积和截面。",
        "Take pairwise products of the principal rates and combine them with intrinsic curvature. Both volume and sectional data enter the total.",
    ],
    [
        "Intrinsic.Homogeneous.work",
        "Intrinsic.Homogeneous.identity",
        "压力功",
        "Pressure work",
        "F.30 · 299",
        "逐项微分尺度公式。用空间场方程确定剩余的压力功。",
        "Differentiate the scale formula term by term. The spatial field equation identifies the remaining pressure work.",
    ],
    [
        "Intrinsic.Torus.record",
        "Intrinsic.Torus.recover",
        "换时预报",
        "Forecasting",
        "F.34 · 301",
        "在给定的真空族上，一次非线性设置和已知参照足以恢复标记参数。",
        "In this vacuum family a nonlinear setting and a known reference suffice for the marked parameter.",
    ],
    [
        "Intrinsic.Star.Body.overcounts",
        "Intrinsic.Star.Body.comparison",
        "恒星束缚",
        "Stellar binding",
        "F.59 · 313",
        "固有体积读数在星内已经超过外部球面质量。正的外部贡献无法消去超额。",
        "The proper-volume reading exceeds spherical mass inside the star. Positive exterior contributions cannot cancel the excess.",
    ],
    [
        "Intrinsic.Spherical.divergent",
        "Intrinsic.Spherical.cost",
        "无穷总量",
        "Divergence",
        "F.63 · 315",
        "无净流的静态圆柱有处处相同的正值，沿直线积分发散。",
        "A static cylinder without net flux repeats one positive value along a line. Its integral diverges.",
    ],
    [
        "Intrinsic.Balls.Cone.minimax",
        "Intrinsic.Balls.Cone.fraction_fan",
        "球帽误差",
        "Cap errors",
        "F.68 · 318",
        "要求一个正可加分布符合全部球帽质量。即使在全部有限正测度中取最优，误差仍有严格正下界。",
        "Fit all cap masses with one positive additive distribution. A strictly positive error remains even after optimizing over finite positive measures.",
    ],
    [
        "Intrinsic.Balls.Cone.optimum_iff",
        "Intrinsic.Balls.Cone.stability",
        "最优分布",
        "Optimal measure",
        "F.69 · 318",
        "把小球的要求推广到任意可测集，从而限制奇异部分并证明最优标定唯一。",
        "Pass from small balls to arbitrary measurable sets to control the singular part and prove uniqueness at the optimum.",
    ],
    [
        "Intrinsic.physical",
        "",
        "检查标定",
        "Test calibration",
        "F.20 · 294",
        "检查平衡仪所读数值能否在不调用称序反演公式的情况下确定。",
        "Check which dependencies are excluded when the balance instrument is calibrated independently of gain inversion.",
    ],
    [
        "Intrinsic.Star.Twins.impossible",
        "Intrinsic.Star.Twins.identical",
        "单点障碍",
        "Point data",
        "F.71 · 319",
        "两个完整恒星模型的单点张量相同，质量相差八倍。任何只用这些数据的估计器都会失败。",
        "Two complete stellar models agree on local tensors but have masses in ratio eight. No estimator of these data alone can recover both.",
    ],
    [
        "Intrinsic.Spherical.Tidal.exact_mass",
        "Intrinsic.Spherical.Tidal.ruler",
        "曲率标尺",
        "Tidal ruler",
        "F.72 · 320",
        "用截面及其两个导数恢复面积半径。平直分支单独处理。",
        "Recover areal radius from a section and two derivatives. The flat branch is treated separately.",
    ],
    [
        "Intrinsic.Spherical.Tidal.recovered",
        "Intrinsic.Spherical.Tidal.across",
        "真空测线",
        "Vacuum paths",
        "F.75 · 321",
        "在同一个连通的球对称真空区内，不同测线上的实测质量相同，任意概率重加权也给同一值。",
        "Readings agree along admissible paths in a connected spherical vacuum region. Any probability weighting gives the same value.",
    ],
    [
        "Intrinsic.Spherical.Body.Line.integrable",
        "Intrinsic.Spherical.Body.Line.origin",
        "空间收敛",
        "Integrability",
        "F.82 · 325",
        "由中心极限、局部源的符号和外部真空，推出整个正半轴上层信号可积。",
        "Central limits, source signs and exterior vacuum imply integrability of the shell signal over the positive half-line.",
    ],
    [
        "Intrinsic.Spherical.Body.Model.conserved",
        "Intrinsic.Spherical.Body.Line.temporal",
        "时变物质",
        "Moving matter",
        "F.84 · 326",
        "各时刻可用不同的外部比较球面。场方程先给出局部恒定，再利用时间区间连通性。",
        "Comparison spheres can vary with time. Field equations yield local constancy and connectedness gives equality on the interval.",
    ],
    [
        "Intrinsic.Spherical.Radio.one_gain",
        "Intrinsic.Spherical.Radio.source_mass",
        "一个读数",
        "One gain",
        "F.86 · 327",
        "旧参照、当前对称收益和面积半径足以恢复这个物质系统的含引力质量。",
        "A stored reference, a current symmetry gain and an areal radius recover the gravitational mass of the body.",
    ],
    [
        "Intrinsic.Spherical.Radio.reference_test",
        "Intrinsic.Spherical.Radio.discrepancy",
        "反向检验",
        "Residual test",
        "F.87 · 327",
        "同时有两项读数时可以消掉参照。只送一项时，余项为零当且仅当旧参照仍准确。",
        "Simultaneous gains eliminate the reference. With one gain the residual vanishes exactly when the stored reference still agrees.",
    ],
    [
        "Intrinsic.Spherical.Dust.observed",
        "Intrinsic.Spherical.Body.Model.whole",
        "动态尘埃",
        "Moving dust",
        "F.91 · 329",
        "由显式解检验正规中心、外层、仪器和空间积分。所有正时刻的质量相同。",
        "The exact solution tests the centre, exterior, instrument and spatial integral. All positive times give one mass.",
    ],
    [
        "Intrinsic.Spherical.Dust.trade",
        "Intrinsic.predictions",
        "严格交换",
        "Strict exchange",
        "F.92 · 330",
        "固定外部标记。对称收益严格增加，有序收益严格减少，两者的比由标尺决定。",
        "At a fixed exterior label symmetry increases and order decreases strictly. The ruler determines their ratio.",
    ],
    [
        "Intrinsic.Spherical.Radio.meter",
        "",
        "检查读出器",
        "Audit the meter",
        "F.86 · 327",
        "读出器不能调用目标总质量、壳层积分或另一种推断方案。此处可逐项查看被排除的调用。",
        "Check the exclusions for total mass, the layer integral and a second reconstruction scheme in the single-gain receiver.",
    ],
] + [
    [
        "Directional.Branch.isolated_pair",
        "Directional.Branch.identical",
        "隔离的反例",
        "Branching",
        "§56 · 152",
        "无外源的两条标量引力解先完全相同，再分开。只看相同的过去，任何能够区分后来记录的忠实增益都无法始终守恒。",
        "Two source-free scalar gravity solutions share a past and then separate. Any faithful gain based on the past and capable of telling the later records apart must change.",
    ],
    [
        "Directional.Response.real_test",
        "Directional.Response.Binary.escaped",
        "响应阈值",
        "Threshold",
        "§57 · 156",
        "逐层限制内部耦合。倒数和发散保证差异不能从无穷深处传入。若收敛，二点代数已允许一个反例。阈值针对上界容许的全部演化。",
        "Bound the couplings level by level. Divergence of the reciprocal sum prevents a difference arriving from infinity. Convergence permits a two-point example. This is a uniform test over the allowed dynamics.",
    ],
    [
        "Directional.Response.Network.full",
        "Directional.Response.propagate",
        "辨识历史",
        "Histories",
        "§58 · 157",
        "以切片可测代数的闭包取商，把无输入方程变成差异的逐层估计。这一步给出稠密性，再用连续性分辨全部历史态。",
        "Pass to the quotient by the closed observable space on one slice. The zero-input equations bound successive errors. Density then identifies all history states by continuity.",
    ],
    [
        "Directional.Axes.shear_gain",
        "Rate.pair_mean",
        "称序分解",
        "Two gains",
        "§60 · 162",
        "六条正二十面体轴线均匀采样。一次共同模板和一次残差预测分别给出两项增益。剪切与平均伸缩共同决定它们的比。跨时守恒另需历史辨识。",
        "Sample six icosahedral axes uniformly. A shared template and a residual prediction give the two gains. Mean rate and shear fix their ratio. Persistence also requires identification.",
    ],
    [
        "Directional.Axes.seven",
        "Directional.Axes.inverse",
        "七组读数",
        "Seven settings",
        "§60.3 · 163",
        "用先前保存的正参照把对称增益换成距离平方。零偏置和六个坐标偏置确定全部六个张量分量。若没有参照，再加一个相反偏置。",
        "A saved positive reference converts symmetry gains to squared distances. Zero and six coordinate offsets determine the tensor. Without a reference add an opposite offset.",
    ],
    [
        "Directional.Survey.closed_system",
        "Directional.Survey.stationary",
        "静态守恒",
        "Static total",
        "§61 · 166",
        "内部耦合与隔离给出称序守恒，传递正参照。各方向长度固定使伸缩为零。还需要同一空间几何、独立曲面标定和固定扫描族。此处允许无穷总量。",
        "Isolation and the response bound transport a positive reference. Fixed lengths make all rates vanish. Retain the geometry, independent surface calibration and a fixed sweep family. This theorem allows infinite totals.",
    ],
    [
        "Directional.Survey.from_rods",
        "Directional.Axes.all_lengths",
        "实际标尺",
        "Rod readings",
        "§61.3 · 166",
        "测量方向长度的对数导数。标尺须有固定标记、可微度规、正时间换算因子及正交标架。分解切平面曲率后才能积分到总量。",
        "Measure logarithmic length rates. Rods require fixed labels, a differentiable metric, positive lapse and orthonormal frames. Resolve tangential curvature before integrating.",
    ],
    [
        "Directional.Filtered.Twin.minimax",
        "Directional.Filtered.Twin.reach",
        "量子歧义",
        "Quantum range",
        "§62.4 · 170",
        "全部经典偏置也不能解出一般量子平面曲率。在中心化曲线族上，区间两端均可实现，中点的最坏误差恰为三倍二阶矩。",
        "All classical offsets can leave quantum plane curvature unresolved. In the centered family both endpoints are attained and the midpoint error is exactly three times the second moment.",
    ],
    [
        "Directional.Filtered.chain",
        "Directional.Filtered.decode",
        "量子补测",
        "Quantum taps",
        "§63.3 · 172",
        "先把方向算符作三个线性组合，再分别测量。滤波权重须为正。这里核对的是给定算符与标定规则下的读数。",
        "Combine direction operators in three ways before measurement. Filter weights must be positive. The result concerns the specified operators and calibration.",
    ],
    [
        "Directional.Response.Network",
        "",
        "检查前提",
        "Check premises",
        "§58 · 157",
        "查看内部耦合的登记表是否调用了可辨识性、称序律或总量结论。排除清单只检验指定名称，仍需人工审查假设的含义。",
        "Inspect the network definition for selected dependencies on identifiability, the law or the total. Exclusion checks test names. Review the meaning of each premise separately.",
    ],
    [
        "Directional.Hopf.two_totals",
        "Directional.Hopf.factor_gt",
        "两种总量",
        "Two sweeps",
        "§64 · 174",
        "同一圆三球上，两种扫描得到严格不同的有限正值。局部质量标定还不能唯一选择如何覆盖整个空间。",
        "Two sweeps on a common round three-sphere give strictly different positive finite totals. Local mass calibration leaves a choice of global coverage.",
    ],
    [
        "Directional.Taub.no_factor",
        "Directional.Taub.ratio",
        "真空简并",
        "Vacuum twins",
        "§66 · 179",
        "单位圆切片上，相反剪切的两支共享全部无偏置曲线，真值之比却可任意大。一个水平方向的补测可在该族中恢复总量。",
        "At a unit round slice two opposite shears agree in all unbiased readings. Their totals can have arbitrarily large ratio. A horizontal measurement suffices in this family.",
    ],
    [
        "Directional.Berger.Matter.Path.forecast",
        "Directional.Berger.Matter.Path.transport",
        "尺度变化",
        "Transport",
        "§68 · 183",
        "两个方向尺度和主速率决定瞬时几何。跨时预报还需剪切、尘埃和电磁场沿轨道的积分。先输运有符号量，最后取绝对值。",
        "Two lengths and principal rates fix instantaneous geometry. Transport integrates shear, dust and electromagnetic sources along the orbit. Take the absolute value at the end.",
    ],
    [
        "Directional.Berger.Matter.Laboratory.full",
        "Directional.Berger.Matter.Path.reduce",
        "完整推导",
        "Coupled system",
        "§68.2 · 184",
        "从几何和无源电磁分量方程出发，以六个量确定轨道。制备对给出正参照，霍普夫扫描给出含引力总量。空间固定时证明正性、有限性与守恒。",
        "Start from geometry and the source-free Maxwell equations. Six values fix the orbit. A preparation pair supplies the reference. The Hopf total is positive, finite and conserved at spatial rest.",
    ],
    [
        "Directional.Berger.Matter.Standing.realized",
        "Directional.Berger.Matter.Standing.moving",
        "静态闭宇宙",
        "Static example",
        "§69 · 186",
        "两尺度固定的闭宇宙里，电场导数可以非零。两条场历史的应力完全相同。分别保留电场和磁场才能检验这里的历史辨识。",
        "In a closed universe the electric field changes while both lengths stay fixed. Two field histories have identical stress. Record electric and magnetic fields separately to test identification.",
    ],
    [
        "Directional.Outer.compare",
        "Radial.LogStar.infinite_metric",
        "非紧星团",
        "Spatial infinity",
        "§70 · 187",
        "同一有限半径的测量能区分两条星团历史。两者共用正的称序参照和相同的伸缩读数，一个总量有限，另一个发散。",
        "Measurements at a finite radius separate two cluster histories. They share the positive reference and strain data. One total is finite and the other diverges.",
    ],
    [
        "Directional.Berger.Matter.Laboratory.power_test",
        "Directional.Berger.Output.test",
        "功率判据",
        "Power test",
        "§71 · 189",
        "开区间上，仪器总量恒定当且仅当功率式在整个区间为零。证明处理了有符号曲率过零的情形。",
        "On an open interval the measured total is constant exactly when power vanishes everywhere. The proof includes zeros of the signed curvature.",
    ],
    [
        "Directional.Berger.Ensemble.drift",
        "Directional.Berger.Output.maximum",
        "真空变化",
        "Vacuum drift",
        "§71.3 · 190",
        "零宇宙学常数的双轴真空中，零点是尖点极小值，可微驻点是严格极大值。即使称序参照恒定，总量也不会在任何开区间上恒定。",
        "In biaxial vacuum with zero cosmological constant, zeros are cusp minima and differentiable stationary points are strict maxima. A constant reference permits no plateau here.",
    ],
    [
        "Directional.Berger.Trace.timed",
        "Directional.Berger.Trace.unique_root",
        "三阶反演",
        "Time inversion",
        "§72 · 194",
        "圆事件处的一条标量记录通过两阶导数解出尺度。三阶中的奇项再解出剪切符号。依赖共同的固有时钟和真空动力学。",
        "At a round event a single scalar record through second order recovers scale. The odd term at third order resolves shear sign. This needs a common proper clock and vacuum dynamics.",
    ],
    [
        "Directional.Taub.optimal",
        "Directional.Taub.third_gap",
        "二阶不足",
        "Order limit",
        "§72.7 · 195",
        "同一制备对和时钟下，二阶数据可完全相同，总量比值却任意大。三阶区分这对历史，并在同一次实验上恢复两个真值。",
        "On a common clock with shared preparations identical data through order two permit arbitrary ratios of totals. Order three distinguishes the histories and recovers both values.",
    ],
    [
        "Kasner.Spectrum.characteristic",
        "Kasner.Spectrum.response",
        "三个读数",
        "Three gains",
        "E.1 · 253",
        "三个对称增益恢复特征多项式。仪器需先取得完整张量。传输量减少，原始测量要求仍在。",
        "Three symmetry gains determine the characteristic polynomial. The device starts from the whole tensor. The saving is in transmission.",
    ],
    [
        "Kasner.transfer",
        "Kasner.detects",
        "单根标尺",
        "One ruler",
        "E.4 · 256",
        "一根收缩方向标尺的有符号速率确定当前解族中的历史。在标准博雷尔空间上，这个单射还辨认全部概率制备。",
        "One signed contracting rate identifies the marked history. Measurable embedding then separates all probability laws.",
    ],
    [
        "Kasner.single",
        "Kasner.Powers.moment",
        "非线性补测",
        "Nonlinear probe",
        "E.5 · 257",
        "已知时钟和正参照时，一个正非线性设置解出行列式。负根及轴标记确定三条尺度和速率。",
        "For a known clock and positive reference, one nonlinear gain gives the determinant. A cubic equation has one negative root, which fixes all rates and scales in the marked family.",
    ],
    [
        "Kasner.full",
        "Kasner.Surface.calibrated",
        "全程推导",
        "Full chain",
        "E.31 · 283",
        "同一条定理把真空、切片可辨识、正参照、精确恢复、标定变差和衰减合在一起。逐点标定仍是独立输入。",
        "Vacuum, slice identification, the reference, exact recovery, calibrated variation and decay appear in one theorem. Local tests remain independent inputs.",
    ],
    [
        "Kasner.FlatSweep.distinct",
        "Kasner.variation",
        "两种扫描",
        "Two sweeps",
        "E.9 · 261",
        "两种正则扫描的起始质量相同。平行面的总变差为零，起伏扫描在每个正时刻都有正变差。",
        "The two regular sweeps agree in starting mass. The parallel variation is zero. The corrugated sweep is positive at all positive times.",
    ],
    [
        "Kasner.Powers.decreasing",
        "Kasner.Leaf.tangent",
        "严格衰减",
        "Strict decay",
        "E.11 · 263",
        "沿起伏扫描，面积函数的支撑不等式限制斜率效应，实际总量严格下降。",
        "For corrugated tori a supporting inequality bounds the effect of tilt, giving strict decay of the measured total.",
    ],
    [
        "Kasner.all_times",
        "Kasner.blind",
        "全时记录",
        "Full histories",
        "E.14 · 266",
        "固定制备和时钟，体积、平均速率与普通增益的完整记录相同，单位切片总量之比仍无上界。",
        "With shared preparations and clock, identical histories of volume, mean rate and ordinary gains allow unbounded ratios at unit time.",
    ],
    [
        "Kasner.Noise.indistinguishable",
        "Kasner.Noise.uniform",
        "精度极限",
        "Precision limit",
        "E.15 · 267",
        "任意小的固定绝对误差都允许两条历史与同一份全时刻全设置记录相容。总量比可以任意大。",
        "Arbitrarily small fixed absolute error permits a common record at all times and settings even for unbounded ratios.",
    ],
    [
        "Kasner.Noise.upper",
        "Kasner.Noise.controls",
        "误差上界",
        "Upper rate",
        "E.17 · 269",
        "相容候选选择器只看一个固定探测设置。单位切片总量的绝对误差有统一平方根界。",
        "A selector using one fixed sample gives a uniform square-root bound for absolute error at unit time.",
    ],
    [
        "Kasner.Noise.unavoidable",
        "Kasner.Noise.separation",
        "误差下界",
        "Lower rate",
        "E.18 · 270",
        "允许使用所有读数的任意确定性估计器，最坏绝对误差仍不可能优于平方根阶。",
        "Even with all settings, no deterministic estimator improves the worst-case square-root rate for absolute error.",
    ],
]


def data() -> dict:
    def read(f: str) -> str:
        return (ROOT / f).read_text("utf-8")

    report = read("PATHS.txt")
    lines = report.splitlines()
    audit = read("formal/Audit.lean")
    zh, en = read("PROOFS.md"), read("PROOFS.en.md")
    editions.paired_index(zh, en)
    rows = list(zip(editions.index_rows(zh), editions.index_rows(en), strict=True))
    labels = {key: (key, english) for (key, _), (english, _) in rows}
    locations = {}
    for (_, links), _ in rows:
        for th, path, number in links:
            line = int(number)
            ensure(path.startswith("formal/SymmetryOrder/") and line > 0, th)
            mark = path.removeprefix("formal/SymmetryOrder/") + "#L" + str(line)
            ensure(locations.setdefault(th, mark) == mark, f"Two locations for {th}")
    ordered = [check.ENTRY[k] for k in check.PROOF_LINKS]
    roots = []
    all_names = set(ordered)
    for key, expected in check.PROOF_LINKS.items():
        root = check.ENTRY[key]
        ensure(lines.count(root) == 1 and root in locations, root)
        num = lines.index(root) + 1
        targets = set()
        branches = []
        for j in range(num, len(lines)):
            if not lines[j].startswith("  -> "):
                break
            path = lines[j][5:].split(" -> ")
            ensure(all(path) and root not in path and len(path) == len(set(path)), root)
            ensure(path[-1] not in targets, path[-1])
            targets.add(path[-1])
            all_names.update(path)
            branches.append([j + 1, path])
        ensure(len(branches) == expected and key in labels, key)
        ensure(
            f"Proof links: SymmetryOrder.{root} ({expected} required theorems)"
            in lines,
            root,
        )
        roots.append([root, num, labels[key], branches])
    size = sum(len(k[3]) for k in roots)
    ensure(
        len(set(ordered)) == len(roots) and size == report.count("\n  -> "),
        "path coverage",
    )
    ensure(
        f"Validated {size} proof paths across {len(roots)} roots." in lines
        and lines[-1] == "AUDIT OK",
        "audit status",
    )
    begin = audit.index("def checkSeparation")
    end = audit.index("for (root, blocked)", begin)
    fragment = audit[begin:end]
    exclusions = []
    pairs = 0
    for hit in re.finditer(
        r"\(\x60SymmetryOrder\.([^,\s]+),\s*#\[(.*?)\]\)", fragment, re.S
    ):
        root = hit[1]
        forbidden = re.findall(r"\x60SymmetryOrder\.([^,\s\]]+)", hit[2])
        ensure(forbidden and len(forbidden) == len(set(forbidden)), root)
        loc = audit.count("\n", 0, begin + hit.start()) + 1
        exclusions.append([root, loc, forbidden])
        pairs += len(forbidden)
    ensure(
        pairs + len(exclusions) == fragment.count("\x60SymmetryOrder."),
        "exclusion coverage",
    )
    ensure(
        f"Separation checks passed: {len(exclusions)} dependency sets" in lines,
        "exclusion total",
    )
    # A trace witnessing any of the forbidden subpaths would contradict the report.
    for node, _, ban in exclusions:
        for root, _, _, branches in roots:
            for _, tail in branches:
                route = [root, *tail]
                if node in route:
                    ensure(set(ban).isdisjoint(route[route.index(node) + 1 :]), node)
    relevant = all_names | {q for k, _, items in exclusions for q in [k, *items]}

    required, trails = set(), {}
    for root, _, _, paths in roots:
        trails[root] = {path[-1] for _, path in paths}
    negative = {root for root, _, _ in exclusions}
    descriptors = []
    for item in TOPICS:
        root, target, zh, en, section, cn_note, en_note = item
        absent = not target
        if absent:
            ensure(root in negative, f"Missing exclusion group for {root}")
        else:
            required.add(root)
            ensure(
                target in trails.get(root, set()),
                f"Missing topic path {root} to {target}",
            )
        descriptors.append(
            [int(absent), root, zh, en, section, cn_note, en_note, target]
        )
    ensure(len(required) == 95 and len(descriptors) == 100, "topic coverage")
    return {
        "topics": descriptors,
        "proof": editions.PROOF_REVISION,
        "run": editions.RUN_REVISION,
        "source": {k: locations[k] for k in sorted(relevant & locations.keys())},
        "paths": roots,
        "exclusions": exclusions,
        "count": size,
        "pairs": pairs,
    }


def render() -> str:
    packed = json.dumps(data(), ensure_ascii=False, separators=(",", ":")).replace(
        "<", r"\u003c"
    )
    ensure(TEMPLATE.count("%%DATA%%") == 1, "template")
    return TEMPLATE.replace("%%DATA%%", packed)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--check", action="store_true", help="check the stored file without writing it"
    )
    args = parser.parse_args()
    out = ROOT / "proof-map.html"
    body = render().encode("utf-8")
    if args.check:
        ensure(out.read_bytes() == body, "proof-map.html differs from its sources")
    else:
        out.write_bytes(body)
    print(f"{out.name} matches the trace, exclusion lists and both proof indices.")


TEMPLATE = r"""<!doctype html>
<html lang="zh-CN">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<meta name="color-scheme" content="light">
<meta http-equiv="Content-Security-Policy" content="default-src 'none'; script-src 'unsafe-inline'; style-src 'unsafe-inline'; base-uri 'none'; form-action 'none'">
<title>称序守恒 · Lean 证明导读</title>
<style>
*{box-sizing:border-box}
:root{--ink:#153548;--mute:#486270;--accent:#006c63;--soft:#e8f4ef;--edge:#c7d7d7;--paper:#f5f5f0;--gold:#924527}
body{margin:0;color:var(--ink);font:16px/1.55 system-ui,"Segoe UI","Microsoft YaHei",sans-serif;background:var(--paper)}
main{max-width:1250px;padding:clamp(14px,4vw,52px);margin:auto}
h1,h2,p{margin:0}
h1{font:600 clamp(1.76rem,3vw,2.6rem)/1.22 Cambria,Georgia,"SimSun",serif;margin:.65em 0 .24em;letter-spacing:-.012em}
h2{font-size:1.3rem;line-height:1.38;margin:.28em 0}
button,input,select{color:inherit;font:inherit;min-width:0}
button,a,select{cursor:pointer}
a{color:var(--accent);text-decoration-thickness:1px;text-underline-offset:.18em}
a:hover{color:var(--gold)}
button{background:none;border:1px solid var(--edge);border-radius:6px;padding:.5rem .87rem;line-height:1.28;font-size:.93rem}
button:hover{background:var(--soft)}
button[aria-pressed="true"]{color:white;background:var(--ink);border-color:var(--ink)}
:focus-visible{outline:3px solid #b64f1e;outline-offset:3px}
.flex{display:flex;gap:.62rem;align-items:center;flex-wrap:wrap}
.between{justify-content:space-between}
.eyebrow{font-size:.82rem;font-weight:680;color:var(--accent);letter-spacing:.07em}
#lead{color:var(--mute);max-width:83ch}
#groups{margin:1rem 0 .76rem}#groups button{flex:1 1 auto}#note a{font-weight:620;margin-left:.67rem;white-space:nowrap}
#guide{margin:0 0 1rem;display:grid;grid-template-columns:repeat(5,minmax(0,1fr));gap:.42rem}
#guide button{text-align:left;display:flex;align-items:center;gap:.62rem;padding:.68rem .65rem;font-weight:620}
#guide button span{font:normal .76rem Consolas,monospace;color:var(--accent)}
#guide button[aria-pressed=true] span{color:#89ded3}
#note{border-left:4px solid var(--accent);background:#e7f0ec;padding:1.04rem 1.25rem;line-height:1.74}
#note b{margin-right:.7rem;color:var(--accent)}
.board{margin-top:1.42rem;display:grid;grid-template-columns:minmax(0,33fr) minmax(0,67fr);border:1px solid var(--edge);background:white;border-radius:10px;overflow:hidden}
.board>*{padding:1.35rem;min-width:0}
aside{background:#f8fbfa;border-right:1px solid var(--edge)}
.small{font-size:.86rem;color:var(--mute);line-height:1.58}
code{font: .88rem/1.42 Consolas,"Courier New",monospace;overflow-wrap:anywhere}
#tabs{display:grid;grid-template-columns:1fr 1fr;gap:.25rem;margin:.18rem 0 1rem}
#tabs button{padding:.52rem .3rem;font-weight:600}
input,select{padding:.62rem .68rem;width:100%;border:1px solid #94b1b8;border-radius:6px;background:white;max-width:100%}
input{margin:.45rem 0}
#list{margin-top:.65rem;overflow:auto;max-height:492px;scrollbar-color:#9bb7b9 transparent}
#list button{border:1px solid transparent;border-bottom-color:#dae4e3;background:none;display:block;width:100%;text-align:left;padding:.65rem .4rem;overflow-wrap:anywhere}
#list button:hover{background:#e6f1ed}
#list button[aria-pressed=true]{background:#dfeee9;color:var(--ink);border-left:3px solid var(--accent);font-weight:640}
#list code{display:block;color:var(--mute);font-size:.78rem;margin-top:.27rem}
#mainname{display:block;font-size:1rem;margin:.5rem 0}
#how{margin:1.18rem 0}
#caption{font-weight:660;font-size:.91rem}
.options{display:flex;gap:.37rem;margin:.36rem 0 .68rem}
.options select{font-family:Consolas,monospace;font-size:.9rem;flex:1}
.options button{width:2.25rem;padding:0}
button:disabled{opacity:.42;cursor:default}
ol{list-style:none;margin:1rem 0 .72rem;padding:0}
li{position:relative;display:flex;align-items:baseline;gap:.93rem;padding:.49rem 0 .56rem}
li em{flex:0 0 1.74rem;width:1.74rem;height:1.74rem;position:relative;z-index:2;background:#f6faf9;border-radius:50%;border:1px solid #95acb4;text-align:center;font:600 .78rem/1.62rem system-ui;color:var(--mute)}
li em+div{flex:1;min-width:0}
li:first-child em{background:var(--ink);border-color:var(--ink);color:white}
li:last-child em{background:var(--accent);border-color:var(--accent);color:white}
li:not(:last-child):before{content:"";position:absolute;top:1.38rem;bottom:-1.4rem;left:.84rem;border-left:1.8px solid #9cb8bb}
li code{font-size:.93rem}
#trail[data-absent=true] li:last-child em{background:var(--gold);border-color:var(--gold)}
#trail[data-absent=true] li:before{border-left:1.8px dashed var(--gold)}
#record{font-size:.88rem}
.bottom{margin-top:1.02rem;padding-top:1.03rem;border-top:1px solid var(--edge)}
details{margin-top:1.4rem}
summary{color:var(--ink);font-weight:640;cursor:pointer}
details p{margin:.65rem 0;max-width:90ch}
#all{padding-left:1.25rem;max-height:270px;overflow:auto;margin:.8rem 0 0}
#all button{padding:.35rem .58rem;font: .83rem/1.36 Consolas,monospace;text-align:left;display:block;max-width:100%;overflow-wrap:anywhere;margin-bottom:.35rem;background:white}
#all button[aria-pressed=true]{background:var(--ink)}
@media(max-width:920px){#guide{grid-template-columns:repeat(3,minmax(0,1fr))}.board{grid-template-columns:36fr 64fr}.board>*{padding:1rem}}
@media(max-width:680px){#guide{grid-template-columns:repeat(2,minmax(0,1fr))}#guide button{gap:.36rem;font-size:.85rem}main{padding:17px 13px}.board{display:flex;flex-direction:column-reverse}.board>*{padding:1rem .94rem}aside{border-right:0;border-top:1px solid var(--edge)}#list{max-height:300px}#note{font-size:.94rem;padding:.8rem 1rem}li{gap:.52rem}.options select{font-size:.83rem}.eyebrow{letter-spacing:0;font-size:.77rem}#all{padding:0}}
@media print{body{background:white}.board{display:block;border:0}.board>*{padding:0}a{color:inherit}aside,button,input,#all,.options,#guide,#groups{display:none!important}}
</style>
</head>
<body>
<main>
<header class="flex between"><div class="eyebrow" id="series"></div><button id="language" type="button">English</button></header>
<h1 id="title"></h1>
<p id="lead"></p>
<nav id="groups" class="flex"></nav>
<nav id="guide"></nav>
<div id="note" aria-live="polite"></div>
<div class="board">
<aside>
<div id="tabs"><button id="yes"></button><button id="no"></button></div>
<label for="search" id="filter" class="small"></label>
<input id="search" type="search" autocapitalize="off" spellcheck="false">
<div id="hits" class="small" role="status"></div>
<div id="list"></div>
</aside>
<section>
<div class="eyebrow" id="kind"></div>
<h2 id="headline"></h2>
<code id="mainname"></code>
<p class="small" id="how"></p>
<div class="flex between"><label for="pick" id="caption"></label><span class="small" id="counter"></span></div>
<div class="options"><button type="button" id="prev">←</button><select id="pick"></select><button type="button" id="next">→</button></div>
<ol id="trail" aria-live="polite"></ol>
<a id="record" target="_blank" rel="noopener noreferrer"></a>
<details class="bottom"><summary id="alltitle"></summary><div id="all"></div></details>
</section>
</div>
<details class="small" open><summary id="limits"></summary><p id="limits1"></p><p id="limits2"></p></details>
<footer class="flex between small bottom"><span id="totals"></span><div class="flex" id="pins"></div></footer>
</main>
<script id="report" type="application/json">%%DATA%%</script>
<script>
"use strict";
const get=id=>document.getElementById(id);
const D=JSON.parse(get('report').textContent);
const base='https://github.com/beiyu252/papers/blob/';
const proof=base+D.proof+'/symmetry-order/verification/formal/';
const archive=base+D.run+'/symmetry-order/verification/';
let lang=0,mode=0,index=0,path=0,group=0;
const tr=(zh,en)=>lang?en:zh;
const write=(id,v)=>{get(id).textContent=v};
function node(type,t=''){let n=document.createElement(type);n.textContent=t;return n}
function link(t,u){const n=node('a',t);n.href=u;n.target='_blank';n.rel='noopener noreferrer';return n}
function press(n,yes){n.setAttribute('aria-pressed',String(yes))}
function btn(title,act,yes){const n=node('button',title);n.type='button';n.onclick=act;press(n,yes);return n}
function declaration(k){const code=node('code');code.append(D.source[k]?link(k,proof+'SymmetryOrder/'+D.source[k]):document.createTextNode(k));return code}
const short=k=>k.replace(/^(?:Directional|Kasner|Intrinsic)\./,"").replace(/^Rate\.Shape\.Sharp\./,'').replace(/^Rate\.Tomography\./,'').replace(/^Radial\.EinsteinInput\./,'');
const explain={
 'Tomography.Propagation.conserve':['把演化条件接到全制备守恒判据。','Pass from propagation to conservation for all preparation pairs.'],
 'Tomography.Propagation.unique':['用共同的逼近序列和极限唯一性区分历史。','Use a common approximating sequence and uniqueness of limits.'],
 'Tomography.Propagation.forward':['初层读数相同，则逐层更新的读数相同。','Agreement at the initial layer propagates to every subsequent layer.'],
 'Tomography.cstar_iff':['在带单位的 C* 代数上建立等价。','Establish equivalence on unital C* algebras.'],
 'Tomography.equivalent':['把可辨识性转成读数的逼近条件。','Connect identifiability with approximation of observables.'],
 'Test.iff_all':['比较切片增益与完整历史增益。','Compare slice gain with full-history gain.'],
 'Tomography.stationary':['组合可辨识性、非零参照、标定与空间固定。','Combine identifiability, a positive reference, calibration and rigidity.'],
 'Tomography.anchor':['可区分制备给出正的早期参照。','Distinguishable preparations give a positive early reference.'],
 'whole':['得到各条扫描及其下确界在两时刻的相等关系。','Obtain equality at two times for each sweep and the infimum.'],
 'all_times':['每个时刻和倍率使用同一个称序和。','A common sum holds at all times and gains.'],
 'Directions.constant':['把逐面相等传给每一剖分，再取上确界与下确界。','Transfer pointwise equality through partitions, suprema and infima.'],
 'Directions.Rods.conservation':['固定全部方向的长度，比较同一曲面在两时刻的质量。','Fix lengths in all directions and compare the mass of one surface at two times.'],
 'Directions.Screen.local_rule':['以早期参照反演后期增益，使实测质量与局部标定一致。','Decode later gains with the early reference to match the calibrated mass.'],
 'Directions.Tests.resolve':['独立局部检验确定切平面曲率中的行列式组合。','Independent local tests fix the determinant terms in the sectional response.'],
 'Directions.six':['由六个方向增益恢复所需的两组二次型信息。','Recover the relevant data of two quadratic forms from six gains.'],
 'Tomography.quantum_fixed':['在给定量子读数规则下比较两次总量。','Compare two totals under the chosen quantum readout rule.'],
 'QShape.conservation':['把相同的量子读数传到剖面和整体。','Pass equality of quantum readings to profiles and totals.'],
 'QShape.same_data':['比较各次滤波、内禀几何和方向测量。','Compare filters, intrinsic geometry and directional measurements.'],
 'QShape.Geometry.frozen':['在长度观测量固定时，时间支路的响应为零。','With fixed length observables, the temporal response vanishes.'],
 'Stretch.spatial':['在经典同比伸缩中应用已标定的质量公式。','Apply calibrated masses to classical rescaling.'],
 'Stretch.combine':['把逐个面片的分解合并成整套扫描。','Combine patch decompositions over the sweep family.'],
 'Stretch.split':['将正尺度提出，保留速率平方项。','Extract the positive scale and retain the squared-rate term.'],
 'Stretch.multiply':['总变差随常数倍的绝对值缩放。','Variation scales by the absolute value of a constant multiplier.'],
 'Shape.Sharp.Family.two_speed':['求出正负两支各自的确值。','Compute both branch values.'],
 'Shape.Sharp.Family.exact_pair':['合并任意扫描的下界与两种极轴的取等例。','Combine a bound for all sweeps with two attaining axes.'],
 'Shape.Sharp.Family.lower':['各条扫描服从共同下界，取下确界后仍成立。','A common lower bound survives the infimum.'],
 'Shape.Sharp.Family.sweep':['连续体积扫描必经过一张平分体积的曲面。','A continuous volume sweep passes a bisection.'],
 'Shape.Sharp.separator':['由面积和曲率比较控制平分曲面的质量。','Control a separator mass by area and curvature comparisons.'],
 'Shape.Sharp.physical':['把早期参照和两项后期增益连到几何最优值。','Link an early reference and two later gains to the geometric optimum.'],
 'Shape.Sharp.two_rods':['在赤道取径向投影平方为 1/3 和 0 的两个方向。','Use equatorial rods with squared radial projections 1/3 and 0.'],
 'Shape.Sharp.rod_read':['沿标尺方向投影，把伸缩率写成体积与剪切的组合。','Project onto a rod to combine volume rate and shear.'],
 'Shape.Sharp.Rod.obstruction':['同一解既满足场方程又有严格正的单标尺误差。','The same solution satisfies the field equations and has a positive one-rod error floor.'],
 'Shape.Sharp.Rod.one_probe':['将相同预测与两对总量间距比较。','Compare identical predictions against the gaps for the two pairs.'],
 'Shape.Sharp.Rod.paired':['输入相同，同一个函数只能给出相同的预测。','Identical inputs force identical predictions.'],
 'Shape.Sharp.Rod.repeats':['四次访问给出两对重复的有符号标尺读数。','The signed reading repeats in pairs on the four visits.']
};
const featured=['forward','iff_all','resolve','frozen','multiply','separator','rod_read','repeats'];
const route=[...D.topics,
  [0,'Rate.Tomography.Propagation.conserve','分层演化','Propagation','§44.5 · 107',
    '先检查局部更新以及对整段历史读数的逼近。每层规则允许不同。这两个动力学条件可推出切片可辨识性，未要求时间平移对称性。',
    'Check local updates and approximation of history observables. Update rules may vary with the layer. These conditions imply identifiability without a time translation symmetry.'],
  [0,'Rate.Tomography.cstar_iff','称序守恒','Conservation','§44.1 · 103',
    '在带单位的 C* 代数全体态上，切片区分历史态与所有制备相对历史的总增益守恒等价。对一般系统，物理隔离本身还没有给出这个条件。',
    'On all states of a unital C* algebra, distinguishing history states is equivalent to preserving total gain relative to history for every preparation pair. Isolation alone has not supplied this condition.'],
  [0,'Rate.Tomography.stationary','静态总量','Static total','§44.6 · 108',
    '守恒传递正参照。各向长度不变使规定的几何读数固定。独立标定给出曲面质量，再对固定扫描取总变差及下确界。审查时需分别看这几项假设。',
    'Conservation transports a positive reference. Rigidity fixes the prescribed geometric readings. Independent calibration gives surface mass. The total uses variation and an infimum over fixed sweeps. Inspect each assumption separately.'],
  [0,'Rate.Tomography.quantum_fixed','量子静态','Quantum case','§43.8 · 102',
    '量子分支还要给出共同的历史代数、独立几何副本和正的滤波权重。长度观测量本身应固定，固定均值可能遗漏涨落。',
    'This branch also requires a common history algebra, independent geometry copies and positive filter weights. Fix the length observables themselves. Means alone may miss fluctuations.'],
  [0,'Rate.Stretch.spatial','同比伸缩','Rescaling','§45.3 · 111',
    '形状固定的同比例伸缩给出 E* = a H(ȧ²)。H 由参考曲面及扫描类决定。另查 Rate.Stretch.quantum 可见带滤波的量子版本。',
    'A fixed shape rescaled uniformly gives E* = a H(ȧ²). Reference surfaces and the sweep class determine H. Search for Rate.Stretch.quantum for the filtered quantum version.'],
  [0,'Rate.Shape.Sharp.Family.two_speed','两种速率','Two rates','§48–50 · 125',
    '在指定形变族的圆切片上，先求任意平分体积曲面的质量下界，再用两种极轴的扫描取到下界。几何计算保留了体积速率和剪切的相对符号。',
    'On round visits in the specified shape family, a lower bound on every volume bisection is attained using two axes. The geometric calculation keeps the relative sign of expansion and shear.'],
  [0,'Rate.Shape.Sharp.physical','双标尺反演','Two rods','§51.2 · 139',
    '利用早期称序和、半径、两个方向的后期对称增益和已标定的 G 恢复优化总量。换用其他形变族时，局部读数未必能确定整体。',
    'Use an early sum, radius, two later symmetric gains and calibrated G to recover the optimized total. In other shape families local readings may fail to determine it.'],
  [0,'Rate.Shape.Sharp.Rod.obstruction','单标尺反例','One rod','§53.4 · 148',
    '先选固定方向，再按该方向构造一个解。比较同一解的四次访问。相同的内禀度规与成对相同的读数造成严格正的误差下界。',
    'Fix the direction first and construct a solution for it. Four visits in this solution have the same intrinsic metric and pairwise equal readings. A strictly positive error floor follows.'],
  [1,'Rate.Tomography.Propagation.rule','检查演化前提','Test premises','§44.5 · 107',
    '审计逐项检查演化规则是否调用了指定的守恒命题、总增益或能量构造。用下拉框逐一查看所排除的声明。',
    'The auditor checks the propagation rule against selected conservation, total gain and energy declarations. Use the selector to inspect the excluded names.'],
  [1,'Rate.Shape.Sharp.report','检查循环依赖','Test decoder','§51.2 · 139',
    '反演函数可使用增益、半径和单位。此组检查排除对目标总量和相关定理的依赖。即使检查通过，仍要判断模型是否有实验依据。',
    'The decoder may use gains, radius and units. This group excludes dependencies on the target total and selected theorems. Experimental support for the model is a separate question.']
];
const glossary = new Map(D.paths.filter(([key])=>(key.startsWith('Directional.')||key.startsWith('Kasner.')||key.startsWith('Intrinsic.')||key.startsWith('Reaction.'))).map(([key,_,labels])=>[key,labels]));
const table=()=>mode?D.exclusions:D.paths;
const current=()=>table()[index];
const items=()=>mode?current()[2]:current()[3];
const ending=row=>mode?row:row[1].at(-1);
const preset=(m,name)=>route.find(r=>r[0]===m&&r[1]===name);
function go(m,i,h=0,reset=true){
  mode=m;index=i;path=h;
  if(reset)get('search').value='';
  render();
}
function choose(j){
  const [m,name]=route[j];
  const idx=(m?D.exclusions:D.paths).findIndex(r=>r[0]===name);
  if(idx<0)throw Error(name);
  const h=m?0:D.paths[idx][3].findIndex(item=>j<D.topics.length?item[1].at(-1)===route[j][7]:item[1].at(-1).endsWith('.'+featured[j-D.topics.length]));
  if(h<0)throw Error('No guide target for '+name);
  group=Math.floor(j/10);
  go(m,idx,h);
}
function list(){
  const q=get('search').value.trim().toLowerCase();
  const el=get('list');
  const old=el.scrollTop;
  const hits=[];
  table().forEach((row,i)=>{
    const [k,num,labels,branches]=row;
    const own=(!mode?[k,...labels]:[k]).join(' ').toLowerCase().includes(q);
    const which=own?0:(mode?labels.findIndex(x=>x.toLowerCase().includes(q)):branches.findIndex(x=>x[1].some(t=>t.toLowerCase().includes(q))));
    if(which<0)return;
    const title=mode?short(k):labels[lang];
    const b=btn(title,()=>{
      go(mode,i,which,false);
      if(window.innerWidth<=680)get('kind').scrollIntoView({block:'start'});
      get('pick').focus({preventScroll:true});
    },i===index);
    b.append(node('code',mode?'Audit.lean · L'+num:k));hits.push(b);
  });
  el.replaceChildren(...hits);
  el.scrollTop=old;
  write('hits',hits.length+' / '+table().length+tr(' 项匹配',' matches'));
  return hits;
}
function locate(){
  const box=get('list'),b=box.querySelector('button[aria-pressed="true"]');
  if(!b)return;
  const o=box.getBoundingClientRect(),i=b.getBoundingClientRect();
  if(i.top<o.top||i.bottom>o.bottom)box.scrollTop+=i.top-o.top-26;
}
function branch(n){
  path=n;
  const line=items()[path],start=current()[0];
  const steps=mode?[start,line]:[start,...line[1]];
  get('pick').selectedIndex=path;
  write('counter',(path+1)+' / '+items().length);
  get('prev').disabled=path===0;get('next').disabled=path===items().length-1;
  const list=get('trail');list.dataset.absent=String(!!mode);
  list.replaceChildren(...steps.map((k,i)=>{
    const li=node('li'),div=node('div');
    const label=!i?tr('检查起点','Starting declaration'):mode?tr('已排除该项依赖','Dependency excluded'):
      i===steps.length-1?tr('指定依赖','Required dependency'):tr('中间声明','Intermediate declaration');
    const sub=node('span',label);sub.className='small';
    div.append(sub,node('br'),declaration(k));
    const meaning=explain[k.replace(/^Rate\./,'')] || (glossary.get(k));
    if(meaning && (i>0||mode)){const words=node('p',meaning[lang]);words.className='small';div.append(words)}
    li.append(node('em',mode&&i?'×':String(i+1)),div);
    return li;
  }));
  const ln=mode?current()[1]:line[0];
  get('record').href=mode?proof+'Audit.lean#L'+ln:archive+'PATHS.txt#L'+ln;
  write('record',tr('查看原始记录','View source record')+'  ↗  '+(mode?'Audit.lean':'PATHS.txt')+' · L'+ln);
  Array.from(get('all').children).forEach((b,j)=>press(b,j===path));
}
function render(){
  const k=current()[0],ref=preset(mode,k);
  if(ref)group=Math.floor(route.indexOf(ref)/10);
  document.documentElement.lang=lang?'en':'zh-CN';
  document.title=tr('称序守恒 · Lean 证明导读','Symmetry and order · Lean proof guide');
  write('series',tr('称序守恒　/　证明审查　5.3','SYMMETRY AND ORDER   /   PROOF AUDIT  5.3'));
  write('language',tr('English','中文'));
  write('title',tr('从称序守恒到引力总量，证明用了什么？','Which assumptions lead to the gravitational total?'));
  write('lead',tr('按主题阅读核查路径，或搜索声明名称。点击带下划线的名称可在 GitHub 查看源码。','Follow checked Lean paths by topic or search a root or path name. Underlined names open the pinned source on GitHub.'));
  get('guide').setAttribute('aria-label',tr('按主题阅读','Reading topics'));
  get('groups').setAttribute('aria-label',tr('证明主题组','Groups of topics'));
  const tabs=[
    [tr('装置反作用','Backreaction'),8],
    [tr('闭宇宙与物质','Closed space and matter'),15],
    [tr('相干演化','Coherent motion'),22],
    [tr('能谱与辨识','Spectra and access'),30],
    [tr('非线性读数与隔离','Gains and isolation'),40],
    [tr('扫描与标定','Scans and calibration'),50],
    [tr('物质球的整体质量','Mass of a body'),65],
    [tr('方向测量','Directional tests'),75],
    [tr('演化与时间反演','Evolution and inversion'),83],
    [tr('三轴真空','Triaxial vacuum'),93],
    [tr('早期证明','Prior results'),102]];
  get('groups').replaceChildren(...tabs.map(([label,n],j)=>btn(label,()=>choose(n),j===group)));
  get('guide').replaceChildren(...route.slice(10*group,10*group+10).map((r,offset)=>{
    const j=10*group+offset;
    const b=btn(r[2+lang],()=>choose(j),r===ref);
    b.prepend(node('span',String(j+1).padStart(2,'0')));return b;
  }));
  get('note').replaceChildren(node('b',ref?ref[4]:tr('阅读提示','Reading note')),document.createTextNode(ref?ref[5+lang]:tr('下方给出选定声明的核查记录。入口标题来自双语证明索引。逐项阅读所链接的类型和假设，才能判断该证明的适用范围。','The record below concerns the selected declaration. Root labels come from the bilingual proof index. Inspect the linked types and hypotheses to judge the scope.')));
  if(ref){
    const page=Number(ref[4].split(' · ').at(-1));
    if(Number.isFinite(page))get('note').append(link(tr('论文第 '+page+' 页','Paper p. '+page)+' ↗',(lang?'../paper.en.pdf':'../paper.pdf')+'#page='+page));
  }
  write('yes',tr('依赖路径','Paths')+' '+D.paths.length);press(get('yes'),!mode);
  write('no',tr('排除检查','Exclusions')+' '+D.exclusions.length);press(get('no'),mode);
  write('filter',tr('搜索入口或依赖','Search roots or dependencies'));
  get('search').placeholder=mode?'report, rule, probe…':tr('标尺、量子、stationary…','Rods, quantum, stationary…');
  list();locate();
  write('kind',mode?tr('已检查排除的依赖','CHECKED EXCLUSIONS'):tr('已核对的依赖路径','VERIFIED PROOF PATHS'));
  write('headline',mode?tr('排除检查组 ','Exclusion group ')+(index+1):current()[2][lang]);
  get('mainname').replaceChildren(declaration(k));
  write('how',mode?tr('Lean 从起点的类型和证明或定义出发，遍历项目依赖，确认没有到所选名称的路径。虚线表示这项排除检查。','Lean traversed project dependencies from the type and body. It found no path to the selected name. The dashed line marks this exclusion test.'):tr('从上往下读。相邻声明之间存在 Lean 检查过的依赖。对每个指定目标，记录保留一条最短路径。','Read from top to bottom. Each step is a checked dependency. The report retains one shortest path to each requested target.'));
  write('caption',mode?tr('选择被排除的名称','Excluded name'):tr('选择要追踪的依赖','Required dependency'));
  get('pick').replaceChildren(...items().map((r,j)=>new Option(short(ending(r)),String(j))));
  get('prev').setAttribute('aria-label',tr('上一项','Previous'));
  get('next').setAttribute('aria-label',tr('下一项','Next'));
  write('alltitle',tr('本组全部目标','All targets in this group')+' ('+items().length+')');
  get('all').replaceChildren(...items().map((r,j)=>btn(ending(r),()=>{
    branch(j);get('caption').scrollIntoView({block:'nearest'});get('pick').focus({preventScroll:true});
  },path===j)));
  branch(path);
  write('limits',tr('怎样理解这些记录','How to interpret the records'));
  write('limits1',tr('这份离线导读展示 5.3 版存档。它读取 Lean 生成的指定路径和通过审计的排除清单。路径覆盖所列依赖，未列出所有可能的调用。无下划线的名称仍保留在路径中，双语索引没有为其指定源码行。','This offline guide presents the v5.3 archive. It uses requested paths from Lean and lists that passed the exclusion audit. The paths cover named dependencies, leaving other calls unlisted. Names without underlines lack a source line in the bilingual index.'));
  write('limits2',tr('排除某个名称不能证明两个物理命题逻辑独立，也不能排除把同一内容改写成别的假设。几何模型、标定和整体计数规则的物理依据请独立复核。重新运行须使用仓库中的 Lean 程序。','Excluding a name does not establish logical independence or rule out an equivalent premise under another name. Review the geometry, calibration and aggregation assumptions separately. Use the Lean programs in the repository for a new audit.'));
  write('totals',D.count+tr(' 条指定路径',' requested paths')+'  ·  '+D.pairs+tr(' 项排除目标（含重复）',' exclusion entries including repeats'));
  get('pins').replaceChildren(link('Audit.lean',proof+'Audit.lean'),link('PATHS.txt',archive+'PATHS.txt'),link('RESULTS.txt',archive+'RESULTS.txt'));
}
get('language').onclick=()=>{lang=1-lang;render()};
get('yes').onclick=()=>choose(8);
get('no').onclick=()=>choose(29);
get('search').oninput=()=>{get('list').scrollTop=0;list()};
get('search').onkeydown=e=>{if(e.key==='Enter')get('list').querySelector('button')?.click()};
get('pick').onchange=()=>branch(get('pick').selectedIndex);
get('prev').onclick=()=>branch(path-1);
get('next').onclick=()=>branch(path+1);
function fromHash(){
  const [code,kind,name,n]=location.hash.slice(1).split('/');
  const m=kind==='exclude'?1:0;
  const found=(m?D.exclusions:D.paths).findIndex(r=>r[0]===name);
  if(code==='en'||code==='zh')lang=Number(code==='en');
  if(found<0){choose(8);return}
  const size=m?D.exclusions[found][2].length:D.paths[found][3].length;
  const j=Number(n)-1;
  go(m,found,Number.isInteger(j)&&j>=0&&j<size?j:0);
}
window.addEventListener('hashchange',fromHash);
fromHash();
</script>
</body>
</html>
"""


if __name__ == "__main__":
    main()
