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
    "无源标量引力分叉": "Directional.Branch.isolated_pair",
    "任意忠实的过去读数": "Directional.Branch.faithful",
    "力场缺少局部利普希茨界": "Directional.Branch.steep",
    "逐层消去初始差异": "Directional.Response.propagate",
    "有限精度与截断阶数": "Directional.Response.finite",
    "任意闭子代数的精确阈值": "Directional.Response.real_test",
    "由输入隔离生成全部历史": "Directional.Response.Network.full",
    "历史态可辨识性": "Directional.Response.Network.identifies",
    "有局部耦合界的量子演化": "Directional.Response.Spin.tomography",
    "非交换二次方程的可辨识性": "Directional.Response.Quadratic.tomography",
    "光滑场的局部响应": "Directional.Response.cauchy",
    "引力四变量的算符推广": "Directional.Field.Model.isolate",
    "由各方向长度变化读出张量": "Directional.Axes.all_lengths",
    "膨胀与剪切的两个增益": "Directional.Axes.shear_gain",
    "有序通道的静止判据": "Directional.Axes.rest",
    "转动标架下的客观性": "Directional.Axes.rotate",
    "六条直线的最优条件数": "Directional.Axes.optimal",
    "有参照的七组读数": "Directional.Axes.seven",
    "有参照的六组反例": "Directional.Axes.necessary",
    "无参照的第八组读数": "Directional.Axes.independent",
    "无参照的七组反例": "Directional.Axes.dark_seven",
    "标定误差的最优上界": "Directional.Axes.sharp",
    "两个真实张量达到误差界": "Directional.Axes.saturation",
    "六个标记方向的长度": "Directional.Axes.rods",
    "新实验的必要充分条件": "Directional.Survey.criterion",
    "由长度恢复曲面引力质量": "Directional.Survey.gravity",
    "固定各方向空间长度": "Directional.Survey.stationary",
    "隔离、称序守恒与总量": "Directional.Survey.closed_system",
    "二次场的含引力总量": "Directional.Survey.field_system",
    "局域量子系统的标定链": "Directional.Survey.quantum_system",
    "四次回访中的平均读数简并": "Directional.Revisit.blind",
    "用方向信息消除回访简并": "Directional.Revisit.resolves",
    "含涨落的算符剪切": "Directional.Filtered.shear_gain",
    "泡利对的全部偏置曲线": "Directional.Filtered.Pauli.blind",
    "量子曲率项的误差半径": "Directional.Filtered.radius",
    "量子可达区间": "Directional.Filtered.Twin.exact_range",
    "全部偏置的最坏误差": "Directional.Filtered.Twin.minimax",
    "三组固定量子测量的最小性": "Directional.Filtered.Twin.minimum",
    "带滤波的局部尺度关系": "Directional.Filtered.change",
    "量子滤波到含引力总量": "Directional.Filtered.chain",
    "从实际长度读数到整体能量": "Directional.Survey.from_rods",
    "环面扫描的精确变差": "Directional.Hopf.whole",
    "同一圆三球的两种总量": "Directional.Hopf.two_totals",
    "真空里奇张量的所有分量": "Directional.Berger.At.full",
    "含剪切源的真空输运": "Directional.Berger.forecast",
    "同一时钟的真空解唯一性": "Directional.Berger.Orbit.predict",
    "封闭真空解的全过程": "Directional.Berger.Ensemble.chain",
    "Taub 解的场方程": "Directional.Taub.vacuum",
    "两个单位半径的真空切片": "Directional.Taub.anchor_pair",
    "无偏置称序读数完全相同": "Directional.Taub.equal",
    "标量预测没有统一倍数界": "Directional.Taub.no_factor",
    "一个水平方向恢复真空总量": "Directional.Taub.axis",
    "从物理分量方程到常微分方程": "Directional.Berger.Matter.Path.reduce",
    "推出两条物质密度方程": "Directional.Berger.Matter.Path.comoving",
    "六个瞬时量确定耦合轨道": "Directional.Berger.Matter.same",
    "剪切、电磁场与总量变化": "Directional.Berger.Matter.Path.forecast",
    "静态物质源的必要条件": "Directional.Berger.Matter.Laboratory.forced",
    "含物质和引力的完整推导": "Directional.Berger.Matter.Laboratory.full",
    "相同应力下的不同场历史": "Directional.Berger.Matter.Standing.stress_same",
    "显式参照与静态总量": "Directional.Berger.Matter.Standing.observe_all",
    "电磁场变化的静态闭宇宙": "Directional.Berger.Matter.Standing.realized",
    "非平直真空中的零点与尖点": "Directional.Taub.crossing",
    "以有限半径识别非紧星团": "Directional.Outer.separates",
    "从方向增益恢复径向引力总量": "Directional.Outer.radial",
    "相同守恒参照与不同空间收敛性": "Directional.Outer.compare",
    "含物质的带符号总量变化率": "Directional.Berger.Output.coupled",
    "开区间上恒定的充要条件": "Directional.Berger.Output.test",
    "直接检验仪器总量恒定": "Directional.Berger.Matter.Laboratory.power_test",
    "两支临界点的导数符号": "Directional.Berger.Output.descends",
    "任意双轴真空零点的尖点": "Directional.Berger.Output.zero_crossing",
    "真空可微驻点必为严格极大值": "Directional.Berger.Output.maximum",
    "守恒参照与任意短时间内的总量变化": "Directional.Berger.Ensemble.drift",
    "两条相反剪切解的固有时同步": "Directional.Taub.synchronized",
    "同一制备空间上的运动真空反例": "Directional.Taub.two_histories",
    "标量时间记录的前三阶导数": "Directional.Berger.Trace.reads",
    "圆切片上三阶项恢复剪切符号": "Directional.Berger.Trace.invert",
    "两个低阶导数恢复未知半径": "Directional.Berger.Trace.found",
    "单个标量时间记录恢复含引力总量": "Directional.Berger.Trace.timed",
    "圆切片的三阶数据确定真空历史": "Directional.Berger.Trace.identifies",
    "相反剪切的三阶差": "Directional.Taub.third_gap",
    "同一对真空解的精确时间阶数": "Directional.Taub.optimal",
    "由三个增益恢复特征多项式": "Kasner.Spectrum.characteristic",
    "三个读数在正交共轭下不变": "Kasner.Spectrum.invariant",
    "相同主速率谱与不同的定向截面": "Kasner.Spectrum.orientation",
    "三轴时空的真空方程": "Kasner.Powers.vacuum",
    "三轴真空中的非零曲率": "Kasner.Powers.curved",
    "收缩方向的标尺与跨时刻称序参照": "Kasner.transfer",
    "非线性探测器的三阶不变量": "Kasner.Powers.moment",
    "全部时刻的标量记录相同": "Kasner.coincide",
    "三轴族的一次非线性补测": "Kasner.single",
    "由一个读数预报任意正时刻的标定扫描": "Kasner.calibrated_forecast",
    "周期图面的唯一覆盖": "Kasner.Graph.covers",
    "倾斜图面的面积元": "Kasner.Surface.metric",
    "倾斜切平面的时空曲率": "Kasner.Surface.spatial",
    "图面上的局部标定": "Kasner.Surface.calibrated",
    "从逐点测试到周期质量曲线": "Kasner.entire",
    "无退化端点的整周变差": "Kasner.variation",
    "三条标尺确定的正扫描总量": "Kasner.reading",
    "面积函数的全局支撑不等式": "Kasner.Leaf.tangent",
    "总量在两个时刻之间的幂界": "Kasner.Powers.bound",
    "三轴真空扫描总量严格下降": "Kasner.Powers.decreasing",
    "小斜率极限与早期幂次": "Kasner.Powers.early_limit",
    "大斜率极限与晚期幂次": "Kasner.Powers.late_limit",
    "同一完整标量记录下总量比无上界": "Kasner.all_times",
    "标量时间记录的倍数估计障碍": "Kasner.no_factor",
    "跨时刻和补测参数的一致误差界": "Kasner.Noise.uniform",
    "非线性补测在有限精度下的相对误差障碍": "Kasner.Noise.indistinguishable",
    "由行列式控制两个非负坐标": "Kasner.Noise.controls",
    "单个带误差的补测给出全局绝对误差上界": "Kasner.Noise.upper",
    "任意全记录估计器的绝对误差下界": "Kasner.Noise.unavoidable",
    "三轴真空的辨识、测量与演化": "Kasner.full",
    "在同一三轴真空中比较两种正则扫描": "Kasner.FlatSweep.distinct",
    "逐级穿越给出有限位预测界": "Intrinsic.Precision.digits",
    "无外端口及发散级数下的双向唯一性": "Intrinsic.Precision.isolated",
    "有界线性响应通过逐级检验": "Intrinsic.Precision.lipschitz",
    "经典切片辨认历史概率律": "Intrinsic.Precision.Lab.identifies",
    "封闭的算符动力学辨认完整制备": "Intrinsic.Precision.Device.reference",
    "标量扰动检验的精确阈值": "Intrinsic.Precision.sharp",
    "分岔前的全部导数不能预报释放时间": "Intrinsic.Delay.prediction",
    "忠实的因果信息在分岔时严格增加": "Intrinsic.Delay.faithful",
    "同一势下光滑过去与非线性读数反例": "Intrinsic.Delay.obstruction",
    "单一标量势的全局一阶连续可微性": "Intrinsic.Delay.regular",
    "物理约束面上的发散条件失效": "Intrinsic.Delay.failure",
    "余子式称序实验的单次优化和": "Intrinsic.sum",
    "非线性读数的迹与各向异性分量": "Intrinsic.predictions",
    "任一单次预移位保留反射歧义": "Intrinsic.Shift.one_fails",
    "两个预移位恢复任意有符号速率张量": "Intrinsic.Shift.two",
    "六路平方平衡的唯一性": "Intrinsic.unique",
    "独立配平值与称序反演相同": "Intrinsic.agreement",
    "空间曲率块非零时单元正性": "Intrinsic.positive",
    "正交换架不改变单元读数": "Intrinsic.covariant",
    "一次各向异性读数选定偏置": "Intrinsic.exact_scale",
    "长度缩放下的偏置与总体积读数": "Intrinsic.volume_scale",
    "不同偏置给出不同的引力读数": "Intrinsic.nonunique",
    "所有正场扫描一致的充要条件": "Intrinsic.scan_iff",
    "两次合格覆盖的单元累计一致": "Intrinsic.two_scans",
    "从端口扰动检验到固定长度场的总体读数": "Intrinsic.full",
    "偏置体积读数的精确可积判据": "Intrinsic.Tails.iff_finite",
    "平行与起伏扫描对同一体积标定一致": "Intrinsic.Torus.matched",
    "任意主伸缩率与非对角空间曲率": "Intrinsic.pair_signal",
    "不同切片间有限变化的有理化公式": "Intrinsic.finite_change",
    "各向同性空间的尺度与速率公式": "Intrinsic.friedmann",
    "从空间方程推出流体压力功": "Intrinsic.Homogeneous.work",
    "平均标尺固定而平均总量变化": "Intrinsic.FluidPair.counter",
    "双轴闭宇宙的完整空间曲率块": "Intrinsic.Squashed.geometric",
    "爱因斯坦麦克斯韦尘埃解的双尺度关系": "Intrinsic.Squashed.measured",
    "电场变化而非球形闭宇宙读数固定": "Intrinsic.Squashed.example_closed",
    "三个真空尺度与新标定的联系": "Intrinsic.Torus.scales",
    "单个非线性读数分辨三轴历史并预报各时刻": "Intrinsic.Torus.record",
    "任意偏置下真空总体曲线的比较": "Intrinsic.Torus.comparison",
    "三轴真空能量的对数斜率": "Intrinsic.Torus.elasticity",
    "闭参数扇区的实际归一化输入": "Intrinsic.Torus.Closure.input",
    "有误差单次读数的最优预测区间": "Intrinsic.Torus.Closure.minimax",
    "近平直无偏置预测的平方根误差": "Intrinsic.Torus.Closure.zero_radius",
    "正偏置最优半径的一阶系数": "Intrinsic.Torus.Closure.sensitivity",
    "有限辅助输出下的二次判别收缩": "Intrinsic.Exchange.Packet.contracts",
    "有限振幅族的共同可观测量恢复": "Intrinsic.Exchange.multiplex",
    "辅助寄存器无记录时的历史辨识": "Intrinsic.Exchange.Packet.identifies",
    "辅助寄存器无记录等价于所有实验保持最优增益": "Intrinsic.Exchange.Packet.criterion",
    "环境留下记录时的定量损失界": "Intrinsic.Exchange.Packet.loss_witness",
    "有限寄存器系统端的逐级体积分": "Intrinsic.Exchange.Packet.integrates",
    "从单路与两路强度到引力量测": "Intrinsic.Exchange.full",
    "单量子比特的统计可逆推与严格信息损失": "Intrinsic.Exchange.Flip.reduced",
    "任意支路数下有界恢复算符的构造": "Intrinsic.Exchange.Span.implement",
    "等距嵌入的二次代价差额": "Intrinsic.Exchange.Dilation.defect",
    "任意多个输出支路的隔离判别与称序守恒": "Intrinsic.Exchange.Dilation.criterion",
    "任意支路强度检验到含非对易体积的总量": "Intrinsic.Exchange.Dilation.full",
    "非对易算符的平均平方反演": "Intrinsic.Operator.decode",
    "非交换泡利速率的非线性强度": "Intrinsic.Operator.Spin.intensity",
    "用余子式的两次预移位恢复六个算符均值": "Intrinsic.Operator.twelve",
    "均方根读数不满足制备混合律": "Intrinsic.Operator.Spin.impossible",
    "算符方向信号的正交协变性": "Intrinsic.Operator.frame",
    "非对易正算符平方根的显式逼近界": "Intrinsic.Series.bounds",
    "两次算符配平唯一确定正标度": "Intrinsic.Operator.linked",
    "多项式增益序列收敛到谱标定": "Intrinsic.Operator.converges",
    "标量算符与经典体积读数吻合": "Intrinsic.Operator.sharp_mass",
    "逐点界经单调穷竭给出量子总量": "Intrinsic.Operator.integrate",
    "当前切片可及读数的误差证书": "Intrinsic.Operator.certificate",
    "稠密切片算符的可测选择与非对易总量": "Intrinsic.Operator.full",
    "球对称的截面与爱因斯坦张量读数": "Intrinsic.Spherical.Jet.actual_values",
    "由隔离端口及非线性读数恢复指定球面质量": "Intrinsic.Spherical.measured",
    "同一球面质量的径向洛伦兹不变性": "Intrinsic.Spherical.Frame.invariant",
    "无径向流时从壳层积分恢复球面量": "Intrinsic.Spherical.Curve.agreement",
    "含压力与动量的球面演化": "Intrinsic.Spherical.Curve.moving",
    "静态球面的质量恒定": "Intrinsic.Spherical.Curve.constant",
    "跨赤道的径向权重唯一性": "Intrinsic.Spherical.shell_iff",
    "非负径向规则的赤道障碍": "Intrinsic.Spherical.obstruction",
    "恒密度星内部的主导能量条件": "Intrinsic.Star.Body.dominant",
    "恒密度星内部场与截面曲率": "Intrinsic.Star.Body.interior",
    "恒星外部真空的爱因斯坦张量": "Intrinsic.Star.Body.exterior",
    "任意外部球面读出同一颗恒星的质量": "Intrinsic.Star.Body.sphere_mass",
    "带径向权重的星内积分恰等于标记质量": "Intrinsic.Star.Body.weighted",
    "任意非负外部补项保留星内超额": "Intrinsic.Star.Body.overcounts",
    "同一真空外部的收敛与发散分界": "Intrinsic.Star.Body.precise",
    "静态圆柱的主导源及零动量流": "Intrinsic.Spherical.source",
    "静态非紧圆柱在所有偏置下发散": "Intrinsic.Spherical.divergent",
    "平直静态空间读数为零": "Intrinsic.Spherical.flat",
    "紧致乘积上平滑图切片的全局覆盖": "Intrinsic.Spherical.Leaves.slicing",
    "同一时空不同切片的严格体积差额": "Intrinsic.Spherical.Leaves.distinct",
    "八个小球与两个半球的有限矛盾": "Intrinsic.Eight.impossible",
    "四维实球截面导出的三球面帽体积": "Intrinsic.Balls.Cone.fraction_fan",
    "任意有限正测度相对球面质量的尖锐误差": "Intrinsic.Balls.Cone.minimax",
    "近最优测度在任意可测区域的稳定界": "Intrinsic.Balls.Cone.stability",
    "最优常数下均匀测度的唯一性": "Intrinsic.Balls.Cone.optimum_iff",
    "有限球帽样本给出的相对误差下界": "Intrinsic.Eight.error_floor",
    "仅用正交纯态实施必要性检验": "Intrinsic.Exchange.Packet.diagnostic",
    "逐时刻输出强度判别条件的必要性": "Intrinsic.Exchange.necessary",
    "固定均值反例中两条流体解的方程": "Intrinsic.FluidPair.equations",
    "正曲率三球面的整体读数": "Intrinsic.Homogeneous.sphere",
    "算符标度在纯数值输入上的退化": "Intrinsic.Operator.agreement",
    "单位体积权下的单调恢复": "Intrinsic.Operator.exhaust",
    "谱标度的非负性": "Intrinsic.Operator.nonneg",
    "稠密像中的有限精度可达性": "Intrinsic.Operator.possible",
    "非对易离散项的非负性": "Intrinsic.Operator.scatter_nn",
    "无算符涨落时的经典极限": "Intrinsic.Operator.sharp_agrees",
    "球对称零流下的压力项": "Intrinsic.Spherical.Jet.radial_pressure",
    "倾斜切片上轴向伸缩的消去": "Intrinsic.Spherical.Leaves.field",
    "外部真空单位半径读数": "Intrinsic.Star.Body.exterior_price",
    "内区标架数据与径向导数": "Intrinsic.Star.Body.inside_valid",
    "外区标架数据与径向导数": "Intrinsic.Star.Body.outside_valid",
    "恒星内部的实际单位半径读数": "Intrinsic.Star.Body.readout",
    "含两个端点的三轴体积标定": "Intrinsic.Torus.Closure.meter",
    "闭参数区间上的真空约束": "Intrinsic.Torus.Closure.vacuum",
    "闭参数区间上的体积演化": "Intrinsic.Torus.Closure.volume",
    "盲接收端对另一真空切片的精确预测": "Intrinsic.Torus.predicts",
    "常场的总读数与单元体积": "Intrinsic.constant_field",
    "固定偏置下尺度协变的必要条件": "Intrinsic.scale_free",
    "误读下界的精确取等点": "Intrinsic.Transfer.realizes",
    "参照损失的非线性传播": "Intrinsic.Transfer.over",
    "一点读出正确当且仅当参照保真": "Intrinsic.Transfer.faithful",
    "误差在无穷体积上的累积": "Intrinsic.Transfer.infinite",
    "有限实物检验的必要性与充分性": "Intrinsic.Transfer.finite_test",
    "固定实物和所有正交探针对应称序守恒": "Intrinsic.Exchange.Dilation.witness",
    "从单个实物到全部输入及其他几何": "Intrinsic.Exchange.Dilation.transfer_all",
    "不对易输入的逐步误差传播": "Intrinsic.Series.perturb",
    "从原始量程到外层平方上界": "Intrinsic.Operator.ceiling",
    "用有限次平方替代迹的绝对值": "Intrinsic.Operator.raw_error",
    "嵌套多项式和联合体积的显式精度": "Intrinsic.Operator.accuracy",
    "只依赖有限目标的切片选择及积分": "Intrinsic.Operator.finite_scan",
    "出射端的有限级误差证书": "Intrinsic.Exchange.Dilation.finite_error",
    "多项式测量在任意校正扫描上的总量极限": "Intrinsic.Exchange.Dilation.finite_total",
    "从出射强度到双偏置有限测量和静态守恒": "Intrinsic.Exchange.Dilation.protocol",
    "三个数在法向标架变换下的引力读数": "Intrinsic.Spherical.Tidal.boost",
    "真空中的迹与无迹信号": "Intrinsic.Spherical.Tidal.spread_eq",
    "由曲率梯度反推出面积半径与质量": "Intrinsic.Spherical.Tidal.exact_mass",
    "实测角向信号的法向与径向导数": "Intrinsic.Spherical.Tidal.Probe.read",
    "沿任意运动学测线的质量一致": "Intrinsic.Spherical.Tidal.across",
    "从切片辨识到任意概率扫描的球面质量": "Intrinsic.Spherical.Tidal.recovered",
    "用当地偏置保持缩放律": "Intrinsic.Star.Body.covariance",
    "从曲率反求的偏置与真空积分元": "Intrinsic.Star.Body.observable",
    "变偏置在无穷外部的可积性": "Intrinsic.Star.Body.finite",
    "完整的单点空间张量对仍不足以定质量": "Intrinsic.Star.Twins.impossible",
    "角向梯度精确分辨两颗恒星": "Intrinsic.Star.Twins.resolve",
    "三个微弱信号的任意估计器误差无界": "Intrinsic.Star.Distant.failure",
    "可实现的区间读数与最优质量报告": "Intrinsic.Star.Box.minimax",
    "任意径向间距的场源导数": "Intrinsic.Spherical.Body.Line.radial",
    "任意钟速下的径向功和能流": "Intrinsic.Spherical.Body.Line.temporal",
    "用局部物质与几何测试判定球壳符号": "Intrinsic.Spherical.Body.Line.nonnegative",
    "带局部动量修正的两次偏置读数": "Intrinsic.Spherical.Body.Line.decoded",
    "从正规中心和真空外部推出空间可积性": "Intrinsic.Spherical.Body.Line.integrable",
    "整个物质区积分等于外部球面质量": "Intrinsic.Spherical.Body.Line.total",
    "任意合格重排扫描的有限读数": "Intrinsic.Spherical.Body.Line.tested",
    "整体积分与外部弱源标准一致": "Intrinsic.Spherical.Body.Line.compare",
    "严格正性等价于至少一层有源信号": "Intrinsic.Spherical.Body.Line.detects",
    "可随时间改变的真空比较测线": "Intrinsic.Spherical.Body.Model.witness",
    "时变物质源的总质量守恒": "Intrinsic.Spherical.Body.Model.conserved",
    "从历史辨识、称序参照、局部场到整体守恒": "Intrinsic.Spherical.Body.Model.whole",
    "用一个对称读数恢复任意时刻的总质量": "Intrinsic.Spherical.Radio.one_gain",
    "同刻比值与六次尺度的乘积": "Intrinsic.Spherical.Radio.scale",
    "跨时参照准确性的反向实验": "Intrinsic.Spherical.Radio.reference_test",
    "光滑拼接与两条正标尺": "Intrinsic.Spherical.Dust.geometry",
    "径向伸缩率的时间导数": "Intrinsic.Spherical.Dust.dt_H",
    "交界处径向伸缩率的可微性": "Intrinsic.Spherical.Dust.strain",
    "时变尘埃的爱因斯坦张量收缩": "Intrinsic.Spherical.Dust.matter",
    "中心条件和全部时间与空间运动学检验": "Intrinsic.Spherical.Dust.active",
    "非紧切片上的正质量常数": "Intrinsic.Spherical.Dust.net",
    "标记尺度与有质量球壳的关系": "Intrinsic.Spherical.Dust.local_scales",
    "从称序信号到显式尘埃积分的实测值": "Intrinsic.Spherical.Dust.observed",
    "同一质量下两项收益严格反向变化": "Intrinsic.Spherical.Dust.trade",
    "膨胀尘埃的单增益总质量": "Intrinsic.Spherical.Dust.recovered",
    "存在统一的双层谱界": "Intrinsic.Operator.control",
    "单位振幅重现密度": "Intrinsic.Operator.unit",
    "外层的两个伸缩符号与曲率": "Intrinsic.Spherical.Dust.moving",
    "内部每点均有物质": "Intrinsic.Spherical.Dust.nonempty",
    "固定正时刻的无穷远极限": "Intrinsic.Spherical.Dust.unbounded",
    "恒星表面的度规与加速度": "Intrinsic.Star.Body.surface",
    "开参数区间的物理解": "Intrinsic.Torus.Closure.interior",
    "非平直环面的潮汐振幅为正": "Intrinsic.Torus.pos",
    "任意二维截面的速率行列式": "Intrinsic.sectional_value",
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
    "无源标量引力分叉": 14,
    "任意忠实的过去读数": 6,
    "力场缺少局部利普希茨界": 4,
    "逐层消去初始差异": 8,
    "有限精度与截断阶数": 7,
    "任意闭子代数的精确阈值": 13,
    "由输入隔离生成全部历史": 5,
    "历史态可辨识性": 5,
    "有局部耦合界的量子演化": 5,
    "非交换二次方程的可辨识性": 10,
    "光滑场的局部响应": 5,
    "引力四变量的算符推广": 9,
    "由各方向长度变化读出张量": 4,
    "膨胀与剪切的两个增益": 4,
    "有序通道的静止判据": 4,
    "转动标架下的客观性": 3,
    "六条直线的最优条件数": 2,
    "有参照的七组读数": 3,
    "有参照的六组反例": 4,
    "无参照的第八组读数": 3,
    "无参照的七组反例": 6,
    "标定误差的最优上界": 4,
    "两个真实张量达到误差界": 3,
    "六个标记方向的长度": 5,
    "新实验的必要充分条件": 5,
    "由长度恢复曲面引力质量": 4,
    "固定各方向空间长度": 3,
    "隔离、称序守恒与总量": 15,
    "二次场的含引力总量": 8,
    "局域量子系统的标定链": 8,
    "四次回访中的平均读数简并": 4,
    "用方向信息消除回访简并": 3,
    "含涨落的算符剪切": 6,
    "泡利对的全部偏置曲线": 6,
    "量子曲率项的误差半径": 5,
    "量子可达区间": 5,
    "全部偏置的最坏误差": 5,
    "三组固定量子测量的最小性": 9,
    "带滤波的局部尺度关系": 4,
    "量子滤波到含引力总量": 10,
    "从实际长度读数到整体能量": 16,
    "环面扫描的精确变差": 7,
    "同一圆三球的两种总量": 5,
    "真空里奇张量的所有分量": 2,
    "含剪切源的真空输运": 5,
    "同一时钟的真空解唯一性": 10,
    "封闭真空解的全过程": 18,
    "Taub 解的场方程": 9,
    "两个单位半径的真空切片": 6,
    "无偏置称序读数完全相同": 3,
    "标量预测没有统一倍数界": 8,
    "一个水平方向恢复真空总量": 5,
    "从物理分量方程到常微分方程": 9,
    "推出两条物质密度方程": 7,
    "六个瞬时量确定耦合轨道": 6,
    "剪切、电磁场与总量变化": 6,
    "静态物质源的必要条件": 5,
    "含物质和引力的完整推导": 21,
    "相同应力下的不同场历史": 5,
    "显式参照与静态总量": 6,
    "电磁场变化的静态闭宇宙": 16,
    "非平直真空中的零点与尖点": 10,
    "以有限半径识别非紧星团": 4,
    "从方向增益恢复径向引力总量": 7,
    "相同守恒参照与不同空间收敛性": 12,
    "含物质的带符号总量变化率": 6,
    "开区间上恒定的充要条件": 6,
    "直接检验仪器总量恒定": 13,
    "两支临界点的导数符号": 6,
    "任意双轴真空零点的尖点": 5,
    "真空可微驻点必为严格极大值": 8,
    "守恒参照与任意短时间内的总量变化": 10,
    "两条相反剪切解的固有时同步": 6,
    "同一制备空间上的运动真空反例": 11,
    "标量时间记录的前三阶导数": 8,
    "圆切片上三阶项恢复剪切符号": 6,
    "两个低阶导数恢复未知半径": 7,
    "单个标量时间记录恢复含引力总量": 14,
    "圆切片的三阶数据确定真空历史": 7,
    "相反剪切的三阶差": 7,
    "同一对真空解的精确时间阶数": 18,
    "由三个增益恢复特征多项式": 9,
    "三个读数在正交共轭下不变": 4,
    "相同主速率谱与不同的定向截面": 5,
    "三轴时空的真空方程": 4,
    "三轴真空中的非零曲率": 3,
    "收缩方向的标尺与跨时刻称序参照": 10,
    "非线性探测器的三阶不变量": 7,
    "全部时刻的标量记录相同": 7,
    "三轴族的一次非线性补测": 8,
    "由一个读数预报任意正时刻的标定扫描": 11,
    "周期图面的唯一覆盖": 3,
    "倾斜图面的面积元": 3,
    "倾斜切平面的时空曲率": 1,
    "图面上的局部标定": 4,
    "从逐点测试到周期质量曲线": 7,
    "无退化端点的整周变差": 11,
    "三条标尺确定的正扫描总量": 6,
    "面积函数的全局支撑不等式": 6,
    "总量在两个时刻之间的幂界": 10,
    "三轴真空扫描总量严格下降": 6,
    "小斜率极限与早期幂次": 8,
    "大斜率极限与晚期幂次": 7,
    "同一完整标量记录下总量比无上界": 10,
    "标量时间记录的倍数估计障碍": 7,
    "跨时刻和补测参数的一致误差界": 5,
    "非线性补测在有限精度下的相对误差障碍": 8,
    "由行列式控制两个非负坐标": 6,
    "单个带误差的补测给出全局绝对误差上界": 9,
    "任意全记录估计器的绝对误差下界": 7,
    "三轴真空的辨识、测量与演化": 20,
    "在同一三轴真空中比较两种正则扫描": 8,
    "逐级穿越给出有限位预测界": 3,
    "无外端口及发散级数下的双向唯一性": 6,
    "有界线性响应通过逐级检验": 4,
    "经典切片辨认历史概率律": 11,
    "封闭的算符动力学辨认完整制备": 32,
    "标量扰动检验的精确阈值": 25,
    "分岔前的全部导数不能预报释放时间": 13,
    "忠实的因果信息在分岔时严格增加": 15,
    "同一势下光滑过去与非线性读数反例": 32,
    "单一标量势的全局一阶连续可微性": 5,
    "物理约束面上的发散条件失效": 34,
    "余子式称序实验的单次优化和": 15,
    "非线性读数的迹与各向异性分量": 23,
    "任一单次预移位保留反射歧义": 5,
    "两个预移位恢复任意有符号速率张量": 24,
    "六路平方平衡的唯一性": 4,
    "独立配平值与称序反演相同": 32,
    "空间曲率块非零时单元正性": 17,
    "正交换架不改变单元读数": 11,
    "一次各向异性读数选定偏置": 4,
    "长度缩放下的偏置与总体积读数": 1,
    "不同偏置给出不同的引力读数": 24,
    "所有正场扫描一致的充要条件": 3,
    "两次合格覆盖的单元累计一致": 3,
    "从端口扰动检验到固定长度场的总体读数": 32,
    "偏置体积读数的精确可积判据": 10,
    "平行与起伏扫描对同一体积标定一致": 17,
    "任意主伸缩率与非对角空间曲率": 2,
    "不同切片间有限变化的有理化公式": 2,
    "各向同性空间的尺度与速率公式": 4,
    "从空间方程推出流体压力功": 6,
    "平均标尺固定而平均总量变化": 10,
    "双轴闭宇宙的完整空间曲率块": 2,
    "爱因斯坦麦克斯韦尘埃解的双尺度关系": 32,
    "电场变化而非球形闭宇宙读数固定": 32,
    "三个真空尺度与新标定的联系": 11,
    "单个非线性读数分辨三轴历史并预报各时刻": 32,
    "任意偏置下真空总体曲线的比较": 4,
    "三轴真空能量的对数斜率": 3,
    "闭参数扇区的实际归一化输入": 31,
    "有误差单次读数的最优预测区间": 14,
    "近平直无偏置预测的平方根误差": 4,
    "正偏置最优半径的一阶系数": 5,
    "有限辅助输出下的二次判别收缩": 11,
    "有限振幅族的共同可观测量恢复": 9,
    "辅助寄存器无记录时的历史辨识": 14,
    "辅助寄存器无记录等价于所有实验保持最优增益": 33,
    "环境留下记录时的定量损失界": 29,
    "有限寄存器系统端的逐级体积分": 36,
    "从单路与两路强度到引力量测": 45,
    "单量子比特的统计可逆推与严格信息损失": 23,
    "任意支路数下有界恢复算符的构造": 17,
    "等距嵌入的二次代价差额": 3,
    "任意多个输出支路的隔离判别与称序守恒": 32,
    "任意支路强度检验到含非对易体积的总量": 41,
    "非对易算符的平均平方反演": 32,
    "非交换泡利速率的非线性强度": 17,
    "用余子式的两次预移位恢复六个算符均值": 33,
    "均方根读数不满足制备混合律": 26,
    "算符方向信号的正交协变性": 31,
    "非对易正算符平方根的显式逼近界": 7,
    "两次算符配平唯一确定正标度": 15,
    "多项式增益序列收敛到谱标定": 32,
    "标量算符与经典体积读数吻合": 15,
    "逐点界经单调穷竭给出量子总量": 32,
    "当前切片可及读数的误差证书": 32,
    "稠密切片算符的可测选择与非对易总量": 43,
    "球对称的截面与爱因斯坦张量读数": 4,
    "由隔离端口及非线性读数恢复指定球面质量": 32,
    "同一球面质量的径向洛伦兹不变性": 1,
    "无径向流时从壳层积分恢复球面量": 32,
    "含压力与动量的球面演化": 36,
    "静态球面的质量恒定": 37,
    "跨赤道的径向权重唯一性": 2,
    "非负径向规则的赤道障碍": 3,
    "恒密度星内部的主导能量条件": 1,
    "恒密度星内部场与截面曲率": 8,
    "恒星外部真空的爱因斯坦张量": 6,
    "任意外部球面读出同一颗恒星的质量": 2,
    "带径向权重的星内积分恰等于标记质量": 1,
    "任意非负外部补项保留星内超额": 5,
    "同一真空外部的收敛与发散分界": 14,
    "静态圆柱的主导源及零动量流": 7,
    "静态非紧圆柱在所有偏置下发散": 22,
    "平直静态空间读数为零": 18,
    "紧致乘积上平滑图切片的全局覆盖": 2,
    "同一时空不同切片的严格体积差额": 27,
    "八个小球与两个半球的有限矛盾": 5,
    "四维实球截面导出的三球面帽体积": 26,
    "任意有限正测度相对球面质量的尖锐误差": 33,
    "近最优测度在任意可测区域的稳定界": 32,
    "最优常数下均匀测度的唯一性": 32,
    "有限球帽样本给出的相对误差下界": 5,
    "仅用正交纯态实施必要性检验": 32,
    "逐时刻输出强度判别条件的必要性": 32,
    "固定均值反例中两条流体解的方程": 2,
    "正曲率三球面的整体读数": 6,
    "算符标度在纯数值输入上的退化": 15,
    "单位体积权下的单调恢复": 32,
    "谱标度的非负性": 13,
    "稠密像中的有限精度可达性": 8,
    "非对易离散项的非负性": 4,
    "无算符涨落时的经典极限": 33,
    "球对称零流下的压力项": 6,
    "倾斜切片上轴向伸缩的消去": 2,
    "外部真空单位半径读数": 9,
    "内区标架数据与径向导数": 1,
    "外区标架数据与径向导数": 2,
    "恒星内部的实际单位半径读数": 12,
    "含两个端点的三轴体积标定": 6,
    "闭参数区间上的真空约束": 4,
    "闭参数区间上的体积演化": 2,
    "盲接收端对另一真空切片的精确预测": 32,
    "常场的总读数与单元体积": 1,
    "固定偏置下尺度协变的必要条件": 7,
    "误读下界的精确取等点": 3,
    "参照损失的非线性传播": 28,
    "一点读出正确当且仅当参照保真": 32,
    "误差在无穷体积上的累积": 32,
    "有限实物检验的必要性与充分性": 32,
    "固定实物和所有正交探针对应称序守恒": 32,
    "从单个实物到全部输入及其他几何": 32,
    "不对易输入的逐步误差传播": 12,
    "从原始量程到外层平方上界": 6,
    "用有限次平方替代迹的绝对值": 11,
    "嵌套多项式和联合体积的显式精度": 27,
    "只依赖有限目标的切片选择及积分": 32,
    "出射端的有限级误差证书": 32,
    "多项式测量在任意校正扫描上的总量极限": 32,
    "从出射强度到双偏置有限测量和静态守恒": 46,
    "三个数在法向标架变换下的引力读数": 1,
    "真空中的迹与无迹信号": 9,
    "由曲率梯度反推出面积半径与质量": 10,
    "实测角向信号的法向与径向导数": 32,
    "沿任意运动学测线的质量一致": 12,
    "从切片辨识到任意概率扫描的球面质量": 37,
    "用当地偏置保持缩放律": 2,
    "从曲率反求的偏置与真空积分元": 19,
    "变偏置在无穷外部的可积性": 12,
    "完整的单点空间张量对仍不足以定质量": 5,
    "角向梯度精确分辨两颗恒星": 20,
    "三个微弱信号的任意估计器误差无界": 24,
    "可实现的区间读数与最优质量报告": 27,
    "任意径向间距的场源导数": 6,
    "任意钟速下的径向功和能流": 6,
    "用局部物质与几何测试判定球壳符号": 2,
    "带局部动量修正的两次偏置读数": 36,
    "从正规中心和真空外部推出空间可积性": 13,
    "整个物质区积分等于外部球面质量": 14,
    "任意合格重排扫描的有限读数": 32,
    "整体积分与外部弱源标准一致": 18,
    "严格正性等价于至少一层有源信号": 17,
    "可随时间改变的真空比较测线": 19,
    "时变物质源的总质量守恒": 20,
    "从历史辨识、称序参照、局部场到整体守恒": 53,
    "用一个对称读数恢复任意时刻的总质量": 44,
    "同刻比值与六次尺度的乘积": 32,
    "跨时参照准确性的反向实验": 32,
    "光滑拼接与两条正标尺": 3,
    "径向伸缩率的时间导数": 9,
    "交界处径向伸缩率的可微性": 10,
    "时变尘埃的爱因斯坦张量收缩": 11,
    "中心条件和全部时间与空间运动学检验": 27,
    "非紧切片上的正质量常数": 41,
    "标记尺度与有质量球壳的关系": 12,
    "从称序信号到显式尘埃积分的实测值": 87,
    "同一质量下两项收益严格反向变化": 32,
    "膨胀尘埃的单增益总质量": 55,
    "存在统一的双层谱界": 1,
    "单位振幅重现密度": 1,
    "外层的两个伸缩符号与曲率": 8,
    "内部每点均有物质": 4,
    "固定正时刻的无穷远极限": 2,
    "恒星表面的度规与加速度": 1,
    "开参数区间的物理解": 1,
    "非平直环面的潮汐振幅为正": 4,
    "任意二维截面的速率行列式": 1,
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
    if lines.count("Separation checks passed: 430 dependency sets") != 1:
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
    if equations != [str(n) for n in range(1, 587)]:
        raise ValueError("Unexpected equation numbering in the paper")
    labels = set(re.findall(r"\*\*((?:定理|引理|命题) \d+)", paper))
    required = labels | set(ENTRY) | {f"式（{n}）" for n in equations}
    rows = set()
    entries: list[tuple[str, str]] = []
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
        entries.append((label, cells[2]))
    # A missing claim is a structural error. Detect it before opening hundreds
    # of files, especially when testing each mandatory row independently.
    if missing := required - rows:
        raise ValueError(f"Missing paper entries: {sorted(missing)}")
    for label, cell in entries:
        links = LINK.findall(cell)
        if not links or len(links) != cell.count("]("):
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
            token = re.search(
                r"^(?:@\[simp\] )?(?:lemma|theorem)\s+([^\s(:{]+)", sources[path][start]
            )
            if not token or not ("." + name).endswith("." + token[1]):
                raise ValueError(f"Source line mismatch for {name} in {path}#{number}")
            cited.add(name)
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
            2: [rows, 586, cited],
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
        f"Checked {rows} proof-index entries, 586 numbered equations, {cited} distinct citations."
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
