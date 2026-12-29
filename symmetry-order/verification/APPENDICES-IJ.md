# 附录 I、J 逐项对照 · Appendices I and J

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
| 423 | (755) | D | 二元损失与归一化 · Binary loss and normalization | [`Moving.Hybrid.sum`](HybridHistory.lean#L43)<br>[`Moving.Hybrid.gain`](JointMirror.lean#L47) |
| 423 | (756) | D | 二臂试验 · Two-arm trial | [`Moving.Hybrid.gain`](JointMirror.lean#L47) |
| 423 | (757) | D | 受限和剩余收益 · Restricted and residual gains | [`Moving.Hybrid.sum`](HybridHistory.lean#L43)<br>[`Moving.Hybrid.split`](JointMirror.lean#L81) |
| 423 | T258 | L | 镜像子空间上的分解 · Splitting on the mirror subspace | [`Moving.Hybrid.sum`](HybridHistory.lean#L43)<br>[`Moving.Hybrid.gain`](JointMirror.lean#L47)<br>[`Moving.Hybrid.split`](JointMirror.lean#L81) |
| 423 | (758) | L | 含代价的两份信息 · Both gains with a measured cost | [`Moving.Hybrid.sum`](HybridHistory.lean#L43)<br>[`Moving.Hybrid.split`](JointMirror.lean#L81)<br>[`Moving.Hybrid.Family.weighted`](JointMirror.lean#L114) |
| 424 | (759) | M | 接线和指针 · Wiring and detector | [`Source.contact`](Controller.lean#L114)<br>[`Source.expand`](Controller.lean#L104)<br>[`Pointer.Meter.coherent`](PointerMeter.lean#L74)<br>[`Pointer.Meter.normal`](PointerMeter.lean#L206) |
| 424 | (760) | L | 工作源与频率 · Normal load and frequency | [`Source.expand`](Controller.lean#L104)<br>[`Source.measured`](Controller.lean#L109) |
| 424 | T259 | L | 按分辨度约束速率 · Resolution controls rate | [`Pointer.Trials.visibility`](PointerMeter.lean#L158)<br>[`Pointer.Trials.residual`](PointerMeter.lean#L164)<br>[`Pointer.Trials.bound`](PointerMeter.lean#L176) |
| 424 | (761) | L | 局部作用强度 · Local strength | [`Pointer.Trials.bound`](PointerMeter.lean#L176) |
| 424 | (762) | M | 干涉估计 · Interference estimate | [`Pointer.Trials.visibility`](PointerMeter.lean#L158)<br>[`Pointer.Trials.residual`](PointerMeter.lean#L164)<br>[`Source.expand`](Controller.lean#L104) |
| 425 | (763) | L | 实际源的剪切响应 · Shear response of the actual source | [`Elastic.series`](ElasticClock.lean#L46)<br>[`Elastic.reverse`](ElasticClock.lean#L52) |
| 425 | (764) | D | 横向波实验 · Transverse mode experiment | [`Elastic.dispersion`](ElasticClock.lean#L139) |
| 425 | T260 | L | 因果传播限制 · Causal speed bound | [`Elastic.dispersion`](ElasticClock.lean#L139)<br>[`Elastic.local_rate`](ElasticClock.lean#L183)<br>[`Elastic.certificate`](ElasticClock.lean#L179) |
| 425 | (765) | L | 弹性响应给出的速率界 · Elastic rate bound | [`Elastic.certificate`](ElasticClock.lean#L179)<br>[`Elastic.local_rate`](ElasticClock.lean#L183) |
| 425 | (766) | L | 测量与刚度 · Measurement and rigidity | [`Elastic.rate`](ElasticClock.lean#L72)<br>[`Elastic.series`](ElasticClock.lean#L46) |
| 426 | I.1 | X | 有端口封闭而无极限 · Closed port without an endpoint | [`Pointer.Endpoint.calibration`](BlindClock.lean#L180)<br>[`Pointer.Endpoint.angle`](BlindClock.lean#L232)<br>[`Pointer.Endpoint.jump`](BlindClock.lean#L266)<br>[`Pointer.Endpoint.failure`](BlindClock.lean#L283)<br>[`Elastic.Edge.failure`](StrainClosure.lean#L67) |
| 426 | (767) | D | 连续区间内的脉冲 · Pulses in a finite interval | [`Pointer.Endpoint.calibration`](BlindClock.lean#L180)<br>[`Pointer.Endpoint.angle`](BlindClock.lean#L232) |
| 426 | (768) | L | 分辨率趋零与旋转 · Vanishing resolution and the resulting turn | [`Pointer.Endpoint.calibration`](BlindClock.lean#L180)<br>[`Pointer.Endpoint.angle`](BlindClock.lean#L232)<br>[`Pointer.Endpoint.jump`](BlindClock.lean#L266)<br>[`Pointer.Endpoint.failure`](BlindClock.lean#L283) |
| 427 | (769) | D | 有限预算的来路 · Backtracking with a finite budget | [`Network.Layout.wellFounded`](ClockNetwork.lean#L48) |
| 427 | T261 | L | 无穷来路判据 · Coverage criterion | [`Network.Layout.wellFounded`](ClockNetwork.lean#L48)<br>[`Network.Layout.coverage_iff`](ClockNetwork.lean#L160)<br>[`Network.Layout.witnessed`](ClockNetwork.lean#L212) |
| 427 | (770) | L | 局部延迟与有限子水平集 · Local delays and finite sublevel sets | [`Network.Layout.bound`](ClockNetwork.lean#L195)<br>[`Network.Layout.witnessed`](ClockNetwork.lean#L212)<br>[`Network.Layout.edge`](ClockNetwork.lean#L204) |
| 427 | (771) | D | 光程函数 · Optical distance function | [`Network.Layout.bound`](ClockNetwork.lean#L195)<br>[`Network.Layout.witnessed`](ClockNetwork.lean#L212) |
| 428 | (772) | D | 有限步转动 · Single turn | [`Contact.read_pulse`](Controller.lean#L369)<br>[`Network.Array.reverse`](ClockNetwork.lean#L500) |
| 428 | T262 | L | 双向可达区域 · Reachable region in both directions | [`Network.Array.reverse`](ClockNetwork.lean#L500)<br>[`Network.Layer.pass`](ClockNetwork.lean#L464)<br>[`Network.Array.two_scans`](ClockNetwork.lean#L510) |
| 428 | (773) | L | 足够的有限接线 · A sufficient finite set of links | [`Network.Array.two_scans`](ClockNetwork.lean#L510)<br>[`Network.Array.finite_near`](ClockNetwork.lean#L497) |
| 428 | (774) | M | 逆作用在同一区域 · Inverse action in the same region | [`Network.Local.restore`](ClockNetwork.lean#L241)<br>[`Network.Layer.pass`](ClockNetwork.lean#L464) |
| 429 | T263 | L | 全阵列极限与恢复 · Global limit and recovery | [`Network.Array.strength`](ClockNetwork.lean#L581)<br>[`Network.Array.direct`](ClockNetwork.lean#L633)<br>[`Network.Array.bijective`](ClockNetwork.lean#L649)<br>[`Network.Array.interchange`](ClockNetwork.lean#L792)<br>[`Network.Array.conservation`](ClockNetwork.lean#L712) |
| 429 | (775) | L | 两个钟速下的强度 · Bounds in both clocks | [`Network.Array.ceiling`](ClockNetwork.lean#L534)<br>[`Network.Array.strength`](ClockNetwork.lean#L581) |
| 429 | (776) | M | 有限截断的尾差 · Tail error at finite cutoff | [`Network.Array.single`](ClockNetwork.lean#L556)<br>[`Network.Array.regular_cut`](ClockNetwork.lean#L570)<br>[`Network.Array.direct`](ClockNetwork.lean#L633) |
| 429 | (777) | M | 极限互逆 · Mutually inverse limits | [`Network.Array.bijective`](ClockNetwork.lean#L649)<br>[`Network.Array.reversed`](ClockNetwork.lean#L640) |
| 430 | (778) | D | 径向标架 · Radial frame | [`Elastic.Response.equivalence`](StressField.lean#L74) |
| 430 | (779) | D | 三方向虚形变 · Virtual strain in three directions | [`Elastic.Response.equivalence`](StressField.lean#L74) |
| 430 | T264 | L | 应力与光程 · Stress and optical path | [`Elastic.Response.equivalence`](StressField.lean#L74)<br>[`Elastic.Medium.control`](StressField.lean#L134)<br>[`Material.Timeline.gravitational`](MaterialLaw.lean#L159)<br>[`Material.Wiring.use`](ClockRouting.lean#L126) |
| 430 | (780) | L | 局部爱因斯坦检验 · Local Einstein test | [`Elastic.Response.equivalence`](StressField.lean#L74) |
| 430 | (781) | M | 由斜率推得钟速增长界 · Growth from a slope estimate | [`Elastic.Medium.control`](StressField.lean#L134)<br>[`Material.Timeline.gravitational`](MaterialLaw.lean#L159) |
| 431 | (782) | D | 脉冲与钟速 · Pulses and lapse | [`Lattice.saturated`](LatticePulse.lean#L207)<br>[`Lattice.sonic`](StrainClosure.lean#L173) |
| 431 | (783) | D | 共同向量与局部标签 · Common vector and local tags | [`Lattice.fixed`](LatticePair.lean#L248)<br>[`Lattice.portion`](LatticePair.lean#L268)<br>[`Lattice.prepared`](CylinderArray.lean#L116) |
| 431 | T265 | L | 两种制备供给同一介质 · One medium fed by two preparations | [`Lattice.portion`](LatticePair.lean#L268)<br>[`Lattice.saturated`](LatticePulse.lean#L207)<br>[`Lattice.sonic`](StrainClosure.lean#L173)<br>[`Lattice.prepared`](CylinderArray.lean#L116) |
| 431 | (784) | M | 振幅与法向源 · Amplitudes and normal load | [`Lattice.portion`](LatticePair.lean#L268)<br>[`Lattice.saturated`](LatticePulse.lean#L207)<br>[`Lattice.sonic`](StrainClosure.lean#L173)<br>[`Lattice.normal`](LatticePulse.lean#L167) |
| 432 | I.2 | X | 移动探测器 · Moving detector | [`Lattice.each_cell`](FarNoise.lean#L233)<br>[`Lattice.flash_limit`](FarNoise.lean#L240)<br>[`Lattice.nonuniform`](FarNoise.lean#L254)<br>[`Lattice.Tube.combined`](TubeExperiment.lean#L191) |
| 432 | (785) | L | 方差与收益 · Variance and gains | [`Lattice.variance`](FarNoise.lean#L92)<br>[`Lattice.readout`](FarNoise.lean#L221) |
| 432 | T266 | L | 逐点与非一致极限 · Pointwise and nonuniform limits | [`Lattice.explosion`](FarNoise.lean#L169)<br>[`Lattice.each_cell`](FarNoise.lean#L233)<br>[`Lattice.flash_limit`](FarNoise.lean#L240)<br>[`Lattice.nonuniform`](FarNoise.lean#L254) |
| 432 | (786) | L | 闪光序列与噪声 · Flash sequence and noise | [`Lattice.explosion`](FarNoise.lean#L169)<br>[`Lattice.flash_limit`](FarNoise.lean#L240)<br>[`Lattice.Tube.combined`](TubeExperiment.lean#L191) |
| 433 | (787) | D | 流与因果界 · Current and causal bound | [`Moving.Carriers.speed`](Carriers.lean#L88)<br>[`Moving.Carriers.no_entry`](Carriers.lean#L112) |
| 433 | T267 | L | 单杆场约化 · Reduction to a single rod | [`Moving.Meridian.explicit`](LineField.lean#L70)<br>[`Moving.LineField.local_phase`](LineField.lean#L167)<br>[`Moving.Carriers.velocity`](Carriers.lean#L78)<br>[`Moving.Carriers.speed`](Carriers.lean#L88)<br>[`Moving.Carriers.no_entry`](Carriers.lean#L112) |
| 433 | (788) | L | 平移族与载流 · Translated profiles and currents | [`Moving.Meridian.explicit`](LineField.lean#L70)<br>[`Moving.Carriers.velocity`](Carriers.lean#L78)<br>[`Moving.Carriers.speed`](Carriers.lean#L88)<br>[`Moving.Carriers.no_entry`](Carriers.lean#L112) |
| 433 | (789) | L | 局部反演 · Local inversion | [`Moving.LineField.local_phase`](LineField.lean#L167)<br>[`Moving.Carriers.velocity`](Carriers.lean#L78) |
| 434 | I.3 | X | 任意光滑度仍允许历史汇合 · Smooth histories that merge | [`Moving.smooth_pair`](SmoothLoss.lean#L189)<br>[`Moving.germ`](SmoothLoss.lean#L141)<br>[`Moving.geometric`](SmoothLoss.lean#L155)<br>[`Moving.loss`](SmoothLoss.lean#L165)<br>[`Moving.Matter.coupled`](MovingTube.lean#L226) |
| 434 | (790) | D | 平坦端点轨迹 · Path flat at the endpoint | [`Moving.smooth_pair`](SmoothLoss.lean#L189)<br>[`Moving.germ`](SmoothLoss.lean#L141) |
| 434 | T268 | L | 只用瞬时字段的矛盾 · Obstruction for instantaneous fields | [`Moving.germ`](SmoothLoss.lean#L141)<br>[`Moving.geometric`](SmoothLoss.lean#L155)<br>[`Moving.loss`](SmoothLoss.lean#L165) |
| 434 | (791) | M | 曲率梯度的区别 · Curvature gradient discriminant | [`Moving.geometric`](SmoothLoss.lean#L155) |
| 435 | (792) | D | 两端口正响应 · Positive two-port response | [`Moving.Drive.shift`](HarmonicServo.lean#L59)<br>[`Moving.Drive.bound`](HarmonicServo.lean#L80) |
| 435 | T269 | L | 由单杆判别整条轨迹 · One rod distinguishes whole paths | [`Moving.Carriers.identifies`](Carriers.lean#L98)<br>[`Moving.Drive.compare`](HarmonicServo.lean#L99)<br>[`Moving.Drive.same`](HarmonicServo.lean#L136) |
| 435 | (793) | L | 双向稳定性 · Two-sided stability | [`Moving.Drive.compare`](HarmonicServo.lean#L99) |
| 435 | (794) | L | 导数与移相 · Derivative by phase shift | [`Moving.Drive.shift`](HarmonicServo.lean#L59)<br>[`Moving.Drive.bound`](HarmonicServo.lean#L80) |
| 436 | (795) | D | 正归一化态 · Positive normalized states | [`Moving.Hybrid.Family.determines`](HybridHistory.lean#L141)<br>[`Moving.Hybrid.Family.conservation`](HybridHistory.lean#L149) |
| 436 | T270 | L | 带反馈的共同守恒 · Joint conservation under feedback | [`Moving.Rig.strength`](DriftingArray.lean#L203)<br>[`Moving.Hybrid.Family.track`](HybridHistory.lean#L89)<br>[`Moving.Hybrid.Family.inversion`](HybridHistory.lean#L118)<br>[`Moving.Hybrid.Family.determines`](HybridHistory.lean#L141)<br>[`Moving.Hybrid.Family.conservation`](HybridHistory.lean#L149) |
| 436 | (796) | L | 传输后的两种得分 · Transported scores | [`Moving.Hybrid.Family.conservation`](HybridHistory.lean#L149)<br>[`Moving.Hybrid.Family.weighted`](JointMirror.lean#L114) |
| 436 | (797) | M | 标号与量子作用 · Label and quantum action | [`Moving.Hybrid.Family.track`](HybridHistory.lean#L89)<br>[`Moving.Hybrid.Family.inversion`](HybridHistory.lean#L118) |
| 437 | T271 | L | 反馈在阵列中的实现 · Implementation on a feedback array | [`Moving.Instrument.actual`](PhaseField.lean#L116)<br>[`Moving.Instrument.passage`](TwoHistories.lean#L54)<br>[`Moving.Instrument.distinct`](SelfConsistent.lean#L93)<br>[`Moving.Instrument.held`](SelfConsistent.lean#L49)<br>[`Moving.Instrument.complete`](SelfConsistent.lean#L84) |
| 437 | (798) | M | 实际固有时与相位 · Actual proper time and phase | [`Moving.Instrument.actual`](PhaseField.lean#L116)<br>[`Moving.Instrument.passage`](TwoHistories.lean#L54)<br>[`Moving.Instrument.distinct`](SelfConsistent.lean#L93) |
| 438 | (799) | D | 最优算符与接口误差 · Optimal operator and interface error | [`Network.Resolution.best`](NetworkEnergy.lean#L48)<br>[`Network.Port.exact`](NetworkEnergy.lean#L104) |
| 438 | T272 | L | 受限接口的最优值 · Optimal restricted gain | [`Network.Resolution.best`](NetworkEnergy.lean#L48)<br>[`Network.Resolution.pythagoras`](NetworkEnergy.lean#L34)<br>[`Network.Port.exact`](NetworkEnergy.lean#L104)<br>[`Network.Port.iff_value`](NetworkEnergy.lean#L155) |
| 438 | (800) | L | 理想值与实际值之差 · Full and accessible gains | [`Network.Port.exact`](NetworkEnergy.lean#L104)<br>[`Network.Port.iff_value`](NetworkEnergy.lean#L155)<br>[`Moving.Hybrid.Meter.two`](HybridEnergy.lean#L76)<br>[`Tag.value`](QuantumRecord.lean#L60) |
| 438 | (801) | M | 自伴性恒等式 · Self-adjointness identity | [`Tag.upper`](QuantumRecord.lean#L26) |
| 439 | (802) | D | 标记接线 · Marker wiring | [`Tag.Plate.parts`](QuantumRecord.lean#L388)<br>[`Tag.Plate.measured`](QuantumRecord.lean#L397) |
| 439 | T273 | L | 标记反演与误差 · Marker inversion and error | [`Network.Decoder.transmit`](NetworkEnergy.lean#L208)<br>[`Network.Decoder.exact_source`](NetworkEnergy.lean#L273)<br>[`Network.Decoder.identity`](NetworkEnergy.lean#L243)<br>[`Moving.Hybrid.Meter.error`](HybridEnergy.lean#L85)<br>[`Moving.Instrument.excess`](HybridTest.lean#L120) |
| 439 | (803) | L | 同标签源 · Same-label source | [`Network.Decoder.transmit`](NetworkEnergy.lean#L208)<br>[`Network.Decoder.exact_source`](NetworkEnergy.lean#L273)<br>[`Tag.Reading.prediction`](QuantumRecord.lean#L484) |
| 439 | (804) | L | 由两列误差限制源偏差 · Bounding the source error | [`Network.Decoder.identity`](NetworkEnergy.lean#L243)<br>[`Network.Decoder.limit`](NetworkEnergy.lean#L249)<br>[`Network.Decoder.cost`](NetworkEnergy.lean#L268) |
| 440 | I.4 | M | 对角接口的具体算例见正文 · Explicit diagonal example worked out in the text | [`Network.Port.smaller`](NetworkEnergy.lean#L125)<br>[`Network.Decoder.sharp`](NetworkEnergy.lean#L262)<br>[`Network.Decoder.source_interval`](NetworkEnergy.lean#L281) |
| 440 | (805) | M | 二次式在正文中配方 · Quadratic completed in the text | [`Network.Port.smaller`](NetworkEnergy.lean#L125)<br>[`Network.Decoder.any`](NetworkEnergy.lean#L257) |
| 440 | (806) | M | 显式差额为纸笔计算 · Explicit deficit by hand | [`Network.Port.smaller`](NetworkEnergy.lean#L125)<br>[`Network.Decoder.sharp`](NetworkEnergy.lean#L262)<br>[`Network.Decoder.source_interval`](NetworkEnergy.lean#L281) |
| 441 | (807) | D | 归一化力计响应 · Normalized instrument response | [`Force.Needle.slope`](ForceStandard.lean#L78)<br>[`Force.Needle.offset`](ForceStandard.lean#L92) |
| 441 | (808) | D | 校准行程 · Calibration stroke | [`Force.Needle.slope`](ForceStandard.lean#L78) |
| 441 | T274 | L | 偏移与标准族 · Offset and standard family | [`Force.Needle.slope`](ForceStandard.lean#L78)<br>[`Force.Needle.offset`](ForceStandard.lean#L92)<br>[`Force.Needle.vector`](ForceStandard.lean#L149)<br>[`Force.Standard.test`](ForceStandard.lean#L219)<br>[`Force.Standard.calibration`](ForceStandard.lean#L256) |
| 441 | (809) | L | 偏移力的方向 · Direction of the offset force | [`Force.Needle.offset`](ForceStandard.lean#L92)<br>[`Force.Needle.vector`](ForceStandard.lean#L149)<br>[`Force.Needle.nonnegative`](ForceStandard.lean#L112) |
| 442 | I.5 | X | 法向标定不唯一 · Nonuniqueness of the normal calibration | [`Force.Needle.reference_matters`](StrokeWork.lean#L193)<br>[`Force.Assay.unchanged`](ForceReading.lean#L40) |
| 442 | (810) | D | 行程积分 · Stroke integral | [`Force.Stroke.difference`](StrokeWork.lean#L105) |
| 442 | T275 | L | 路径无关的读数 · Path independence | [`Force.Stroke.difference`](StrokeWork.lean#L105)<br>[`Force.Stroke.independent`](StrokeWork.lean#L109)<br>[`Force.Needle.absolute`](StrokeWork.lean#L151) |
| 442 | (811) | L | 位移标准 · Offset standard | [`Force.Needle.absolute`](StrokeWork.lean#L151)<br>[`Force.Needle.reference_matters`](StrokeWork.lean#L193) |
| 443 | (812) | D | 用六个方向重建的几何量 · Geometric data from six directions | [`Force.Optics.read`](FieldWork.lean#L63)<br>[`Force.Plate.value`](FieldWork.lean#L84) |
| 443 | (813) | L | 双偏移恢复 · Recovery at two offsets | [`Force.Optics.read`](FieldWork.lean#L63) |
| 443 | T276 | L | 标记、方向和功 · Marker, directions and work | [`Force.Plate.value`](FieldWork.lean#L84)<br>[`Moving.Hybrid.Meter.actual`](HybridEnergy.lean#L107)<br>[`Moving.Hybrid.Survey.static`](HybridEnergy.lean#L153)<br>[`Moving.Hybrid.Survey.motion`](HybridEnergy.lean#L160) |
| 443 | (814) | L | 由早期信息重建总读数 · Reconstructing work from earlier information | [`Force.Plate.value`](FieldWork.lean#L84)<br>[`Moving.Hybrid.Meter.actual`](HybridEnergy.lean#L107)<br>[`Moving.Hybrid.Survey.static`](HybridEnergy.lean#L153)<br>[`Moving.Hybrid.Survey.motion`](HybridEnergy.lean#L160) |
| 444 | I.6 | X | 有限钟数不能保证有限功 · Finite count does not imply finite work | [`Moving.Reading.scan`](HybridWork.lean#L99)<br>[`Moving.Instrument.conclusion`](HybridWork.lean#L152)<br>[`Moving.Population.exact_count`](FiniteClock.lean#L61)<br>[`Moving.Population.coexist`](FiniteClock.lean#L94) |
| 444 | T277 | L | 全空间积分的判据 · Criterion for a finite integral | [`Force.Plate.convergence`](FieldWork.lean#L115)<br>[`Moving.Population.coexist`](FiniteClock.lean#L94) |
| 444 | (815) | M | 两种非负贡献 · Two nonnegative contributions | [`Force.Plate.convergence`](FieldWork.lean#L115) |
| 444 | (816) | L | 有界段计数与极限 · Count on a segment and its limit | [`Moving.Population.exact_count`](FiniteClock.lean#L61)<br>[`Moving.Population.derivative`](FiniteClock.lean#L29) |
| 446 | (817) | D | 有向半弦与速率 · Oriented half chord and rate | [`Calibration.identity`](PhaseChord.lean#L51)<br>[`Calibration.change`](PhaseChord.lean#L70) |
| 446 | T278 | L | 半弦的传递与圈数 · Chord transport and winding | [`Calibration.identity`](PhaseChord.lean#L51)<br>[`Calibration.change`](PhaseChord.lean#L70)<br>[`Calibration.persistent`](PhaseChord.lean#L109)<br>[`Calibration.turns`](PhaseChord.lean#L135) |
| 446 | (818) | L | 半弦演化与估计 · Evolution and estimates | [`Calibration.identity`](PhaseChord.lean#L51)<br>[`Calibration.change`](PhaseChord.lean#L70)<br>[`Calibration.persistent`](PhaseChord.lean#L109) |
| 446 | (819) | L | 整圈比较 · Comparison across a full turn | [`Calibration.turns`](PhaseChord.lean#L135) |
| 447 | (820) | D | 归一化方向 · Normalized direction | [`Calibration.Reference.positive`](ChordDetector.lean#L57) |
| 447 | (821) | D | 参考对比度 · Reference contrast | [`Calibration.Reference.stable`](ChordDetector.lean#L149)<br>[`Calibration.Reference.range`](ChordDetector.lean#L117) |
| 447 | T279 | L | 由当前方向识别历史 · Histories from current directions | [`Calibration.Reference.stable`](ChordDetector.lean#L149)<br>[`Calibration.Standards.outputs`](ReferenceMotion.lean#L78)<br>[`Calibration.Standards.conserved`](ReferenceMotion.lean#L92)<br>[`Calibration.Standards.physical`](ReferenceMotion.lean#L132) |
| 447 | (822) | L | 两臂的有向面积 · Oriented area of the arms | [`Calibration.Reference.area`](ChordDetector.lean#L51) |
| 448 | J.1 | X | 两条接近的轨道 · Two approaching trajectories | [`Calibration.Closing.approaching`](ClosingClocks.lean#L87)<br>[`Calibration.Closing.obstruction`](ClosingClocks.lean#L100)<br>[`Calibration.Closing.comparison`](ClosingClocks.lean#L127)<br>[`Calibration.Closing.instability`](ClosingClocks.lean#L137) |
| 448 | (823) | L | 解的核查 · Verification of the solution | [`Calibration.Closing.flow`](ClosingClocks.lean#L58)<br>[`Calibration.Closing.operates`](ClosingClocks.lean#L75) |
| 448 | T280 | M | 二钟限制与参考钟判别 · Two-clock obstruction and reference test | [`Calibration.Closing.approaching`](ClosingClocks.lean#L87)<br>[`Calibration.Closing.obstruction`](ClosingClocks.lean#L100)<br>[`Calibration.Closing.comparison`](ClosingClocks.lean#L127)<br>[`Calibration.Closing.instability`](ClosingClocks.lean#L137) |
| 448 | (824) | M | 精确数值由文中代入得到 · Value by substitution in the text | [`Calibration.Closing.comparison`](ClosingClocks.lean#L127)<br>[`Calibration.Closing.initial`](ClosingClocks.lean#L78) |
| 449 | (825) | D | 由五钟读数制备 · Preparation from five clocks | [`Calibration.PairSource.information`](WeightedMarker.lean#L82)<br>[`Calibration.fraction`](ClockCode.lean#L32) |
| 449 | T281 | L | 由参考钟接到读出末端 · From reference clocks to the receiver | [`Calibration.PairSource.information`](WeightedMarker.lean#L82)<br>[`Calibration.Trial.conserved`](ClockCode.lean#L96)<br>[`Calibration.Trial.universal`](ClockEnergy.lean#L65)<br>[`Calibration.Standards.complete`](BulkLaw.lean#L33)<br>[`Calibration.Trial.transports`](ClockEnergy.lean#L60) |
| 449 | (826) | L | 传输的和与标记源 · Transmitted sum and marker source | [`Calibration.PairSource.information`](WeightedMarker.lean#L82)<br>[`Calibration.Trial.conserved`](ClockCode.lean#L96)<br>[`Calibration.Trial.universal`](ClockEnergy.lean#L65)<br>[`Calibration.Trial.transports`](ClockEnergy.lean#L60)<br>[`Calibration.Trial.spectroscopy`](ClockEnergy.lean#L48) |
| 450 | (827) | D | 概率尾 · Probability tails | [`Calibration.Sampling.Detector.truncate`](DetectorTails.lean#L64) |
| 450 | T282 | L | 一致紧性的充要判据 · Exact uniform tightness criterion | [`Calibration.Sampling.stable`](DetectorTest.lean#L36)<br>[`Calibration.Sampling.necessary`](DetectorTest.lean#L51)<br>[`Calibration.Sampling.criterion`](DetectorTest.lean#L86) |
| 450 | (828) | L | 逐点到平均 · Pointwise to average | [`Calibration.Sampling.criterion`](DetectorTest.lean#L86) |
| 450 | (829) | M | 逃逸权重的试验函数 · Test for escaping mass | [`Calibration.Sampling.necessary`](DetectorTest.lean#L51) |
| 451 | T283 | L | 有限时取样与覆盖 · Bounded-time sampling and coverage | [`Calibration.Sampling.uniform`](CausalScan.lean#L37)<br>[`Calibration.Sampling.transport`](CausalScan.lean#L56)<br>[`Calibration.Sampling.lost`](CausalScan.lean#L63)<br>[`Calibration.Sampling.equivalent`](CausalScan.lean#L72) |
| 451 | (830) | L | 可达集限制概率尾 · Reach limits the tail | [`Calibration.Sampling.uniform`](CausalScan.lean#L37)<br>[`Calibration.Sampling.transport`](CausalScan.lean#L56) |
| 451 | (831) | L | 固定原子的逃逸 · Escape from a fixed atom | [`Calibration.Sampling.atomic`](CausalScan.lean#L32)<br>[`Calibration.Sampling.lost`](CausalScan.lean#L63) |
| 452 | T284 | L | 物理接收极限 · Limit at the physical receiver | [`Calibration.Trial.off`](ClockScanner.lean#L68)<br>[`Calibration.Trial.retained`](PhysicalReception.lean#L32)<br>[`Calibration.Trial.from_one`](PhysicalReception.lean#L42)<br>[`Calibration.Trial.precision`](PhysicalReception.lean#L48)<br>[`Calibration.Trial.impossible_flash`](PhysicalReception.lean#L59) |
| 452 | (832) | L | 接收到的两份收益 · Two received gains | [`Calibration.Trial.retained`](PhysicalReception.lean#L32)<br>[`Calibration.Trial.from_one`](PhysicalReception.lean#L42) |
| 452 | (833) | L | 有限预算误差 · Finite-budget error | [`Calibration.Trial.off`](ClockScanner.lean#L68)<br>[`Calibration.Trial.precision`](PhysicalReception.lean#L48) |
| 453 | (834) | D | 倍增检验 · Doubling test | [`Calibration.Scale.measured`](DoublingTest.lean#L33) |
| 453 | T285 | L | 类内标定与独立性 · Calibration and independence within the class | [`Calibration.Scale.measured`](DoublingTest.lean#L33)<br>[`Calibration.Scale.offset`](DoublingTest.lean#L44)<br>[`Calibration.Scale.selects`](DoublingTest.lean#L48)<br>[`Calibration.Scale.absolute`](DoublingTest.lean#L60)<br>[`Calibration.Scale.independent`](DoublingTest.lean#L95) |
| 453 | (835) | L | 零偏移标准 · Zero-offset standard | [`Calibration.Scale.absolute`](DoublingTest.lean#L60) |
| 453 | (836) | L | 双点偏移量 · Offset from two points | [`Calibration.Scale.measured`](DoublingTest.lean#L33)<br>[`Calibration.Scale.offset`](DoublingTest.lean#L44) |
| 454 | T286 | L | 量子读出上的校准 · Calibration by quantum readout | [`Calibration.Pilot.actual`](DoubleQubit.lean#L46)<br>[`Calibration.Pilot.live`](DoubleQubit.lean#L49)<br>[`Calibration.Pilot.read`](DoubleQubit.lean#L70)<br>[`Calibration.Pilot.test`](DoubleQubit.lean#L78)<br>[`Calibration.Pilot.residual`](CalibratedWork.lean#L28) |
| 454 | (837) | L | 反转的交叉项 · Cross term by reversals | [`Calibration.Pilot.actual`](DoubleQubit.lean#L46)<br>[`Calibration.Pilot.read`](DoubleQubit.lean#L70) |
| 454 | (838) | L | 偏差上界 · Error bound | [`Calibration.Pilot.residual`](CalibratedWork.lean#L28) |
| 455 | (839) | D | 法向与剪切 · Normal and shear terms | [`Calibration.Patch.value`](SectionWork.lean#L55) |
| 455 | T287 | L | 唯一性与零点 · Uniqueness and zero | [`Calibration.Patch.value`](SectionWork.lean#L55)<br>[`Calibration.Patch.unique`](SectionWork.lean#L63)<br>[`Calibration.Patch.dominates`](SectionWork.lean#L66)<br>[`Calibration.Patch.silent`](SectionWork.lean#L73) |
| 455 | (840) | L | 单元功与界 · Cell work and bounds | [`Calibration.Patch.value`](SectionWork.lean#L55)<br>[`Calibration.Patch.dominates`](SectionWork.lean#L66)<br>[`Calibration.Patch.silent`](SectionWork.lean#L73)<br>[`Calibration.Patch.bounds`](ClockBulk.lean#L31) |
| 456 | T288 | L | 早期和与当下总量 · Past sum and current work | [`Calibration.Trial.transports`](ClockEnergy.lean#L60)<br>[`Calibration.Trial.law`](ClockEnergy.lean#L77)<br>[`Calibration.Trial.change_sq`](ClockEnergy.lean#L94)<br>[`Calibration.Pilot.calibrated`](CalibratedWork.lean#L38)<br>[`Calibration.Pilot.source`](CalibratedWork.lean#L51) |
| 456 | (841) | D | 标记源反演 · Marker inversion | [`Calibration.Trial.transports`](ClockEnergy.lean#L60) |
| 456 | (842) | L | 读数与下界 · Reading and lower bound | [`Calibration.Trial.law`](ClockEnergy.lean#L77)<br>[`Calibration.Trial.recovered`](ClockEnergy.lean#L82) |
| 456 | (843) | L | 平方差 · Difference of squares | [`Calibration.Trial.change_sq`](ClockEnergy.lean#L94) |
| 457 | (844) | D | 谱线的材料响应 · Constitutive response of spectral lines | [`Calibration.Frame.fixed`](ClockRulers.lean#L52) |
| 457 | (845) | M | 六方向测量设置 · Six directional settings | [`Calibration.Frame.correct`](ClockRulers.lean#L40) |
| 457 | T289 | L | 各方向变化与静态判据 · Directional rates and the static test | [`Calibration.Frame.correct`](ClockRulers.lean#L40)<br>[`Calibration.Frame.fixed`](ClockRulers.lean#L52)<br>[`Calibration.Frame.rest`](ClockRulers.lean#L62)<br>[`Calibration.Frame.directional`](ClockRulers.lean#L82)<br>[`Calibration.Frame.static`](ClockRulers.lean#L92) |
| 457 | (846) | L | 由杆长和早期信息求功 · Work from rods and earlier information | [`Calibration.Frame.directional`](ClockRulers.lean#L82) |
| 458 | T290 | L | 固定测度下的守恒 · Conservation at fixed measure | [`Calibration.Patch.charged`](ClockBulk.lean#L56)<br>[`Calibration.Patch.finite`](ClockBulk.lean#L67)<br>[`Calibration.Patch.zero`](ClockBulk.lean#L87)<br>[`Calibration.Frame.predict`](BulkLaw.lean#L69)<br>[`Calibration.Frame.conserved`](BulkLaw.lean#L87) |
| 458 | (847) | L | 积分预报 · Integrated prediction | [`Calibration.Frame.predict`](BulkLaw.lean#L69) |
| 458 | (848) | L | 静态等式 · Static equality | [`Calibration.Frame.conserved`](BulkLaw.lean#L87) |
| 458 | (849) | L | 可积性充要条件 · Integrability criterion | [`Calibration.Patch.finite`](ClockBulk.lean#L67) |
| 459 | T291 | L | 两条证明路线的对照 · Independent proof route | [`Calibration.Frame.geometric`](ClockBulk.lean#L104)<br>[`Calibration.Frame.control`](ClockBulk.lean#L115) |
| 459 | (850) | L | 无量子输入的几何验证 · Geometric check without the quantum input | [`Calibration.Frame.geometric`](ClockBulk.lean#L104)<br>[`Calibration.Frame.control`](ClockBulk.lean#L115) |
| 460 | (851) | D | 材料标定与参考线 · Material calibration and reference line | [`Calibration.Trial.standardizes`](VirtualPressure.lean#L30) |
| 460 | (852) | M | 法向与压强方程 · Normal and pressure equations | [`Calibration.Trial.pressure_value`](VirtualPressure.lean#L60)<br>[`Calibration.Round.match_field`](RoundCell.lean#L92) |
| 460 | T292 | L | 材料响应与实功率 · Material response and physical power | [`Calibration.Trial.standardizes`](VirtualPressure.lean#L30)<br>[`Calibration.Trial.pressure_value`](VirtualPressure.lean#L60)<br>[`Calibration.Round.energy`](RoundCell.lean#L102)<br>[`Calibration.Round.mechanical`](ExpansionWork.lean#L43)<br>[`Calibration.Round.growth`](ExpansionWork.lean#L49) |
| 460 | (853) | L | 功、压强和变化率 · Work, pressure and rate | [`Calibration.Trial.pressure_value`](VirtualPressure.lean#L60)<br>[`Calibration.Round.energy`](RoundCell.lean#L102)<br>[`Calibration.Round.mechanical`](ExpansionWork.lean#L43)<br>[`Calibration.Round.growth`](ExpansionWork.lean#L49) |
| 460 | (854) | L | 从虚行程到实路径 · From a virtual stroke to the actual path | [`Calibration.Trial.standardizes`](VirtualPressure.lean#L30)<br>[`Calibration.Round.nearby`](ExpansionWork.lean#L37) |
| 461 | T293 | L | 封闭球面解 · Closed sphere solution | [`Calibration.Closed.energy`](ClosedStandards.lean#L59)<br>[`Calibration.Closed.conserved`](ClosedStandards.lean#L66)<br>[`Calibration.Tensor.fixed_radius`](TensorReading.lean#L71) |
| 461 | (855) | M | 半径与标定 · Radius and calibration | [`Calibration.Closed.energy`](ClosedStandards.lean#L59)<br>[`Calibration.Closed.field`](ClosedStandards.lean#L42) |
| 461 | (856) | L | 全张量与做功读数 · Full tensor and work | [`Calibration.Tensor.fixed_radius`](TensorReading.lean#L71)<br>[`Calibration.Tensor.static`](FrameTensor.lean#L54) |
| 461 | J.2 | X | 无标记真空的零点 · Zero in the unmarked vacuum | [`Calibration.Closed.vacuum`](ClosedStandards.lean#L85)<br>[`Calibration.Closed.unmarked`](ClosedStandards.lean#L90) |
| 461 | (857) | M | 平直三环面的曲率读数 · Flat torus curvature reading | [`Calibration.Closed.vacuum`](ClosedStandards.lean#L85)<br>[`Calibration.Closed.unmarked`](ClosedStandards.lean#L90)<br>[`Calibration.Closed.flat`](ClosedStandards.lean#L78) |
| 462 | J.3 | X | 各向同性下的反例 · Isotropic counterexample | [`Calibration.Expansion.Index.field`](ExpansionWork.lean#L84)<br>[`Calibration.Tensor.expanding`](FrameTensor.lean#L63)<br>[`Calibration.Expansion.Index.common_band`](ExpansionSigns.lean#L46)<br>[`Calibration.Expansion.three`](ExpansionSigns.lean#L75)<br>[`Calibration.Expansion.impossible`](ExpansionSigns.lean#L80) |
| 462 | (858) | L | 膨胀解与应力 · Expanding solution and stress | [`Calibration.Expansion.Index.field`](ExpansionWork.lean#L84)<br>[`Calibration.Tensor.expanding`](FrameTensor.lean#L63) |
| 462 | T294 | L | 同一读数不能给出功率 · Underdetermined power | [`Calibration.Expansion.Index.common_band`](ExpansionSigns.lean#L46)<br>[`Calibration.Expansion.three`](ExpansionSigns.lean#L75)<br>[`Calibration.Expansion.impossible`](ExpansionSigns.lean#L80) |
| 462 | (859) | L | 初始数据及三种功率 · Initial data and three powers | [`Calibration.Expansion.Index.common_band`](ExpansionSigns.lean#L46)<br>[`Calibration.Expansion.three`](ExpansionSigns.lean#L75) |
| 463 | (860) | M | 双轴度规与固有时 · Biaxial metric and proper time | [`Calibration.Biaxial.proper`](BiaxialMetric.lean#L32)<br>[`Calibration.Biaxial.Mix.longitudinal`](BiaxialMetric.lean#L93) |
| 463 | (861) | D | 预置材料响应 · Prescribed material response | [`Calibration.Biaxial.Mix.loaded`](BiaxialBand.lean#L62) |
| 463 | T295 | L | 物质与定向压强 · Matter and directional pressure | [`Calibration.Biaxial.proper`](BiaxialMetric.lean#L32)<br>[`Calibration.Biaxial.Mix.longitudinal`](BiaxialMetric.lean#L93)<br>[`Calibration.Biaxial.Mix.loaded`](BiaxialBand.lean#L62)<br>[`Calibration.Biaxial.Mix.dominant`](BiaxialBand.lean#L87)<br>[`Calibration.Biaxial.Mix.pressure_work`](BiaxialWork.lean#L41) |
| 463 | (862) | L | 密度与压强条件 · Density and pressure tests | [`Calibration.Biaxial.Mix.loaded`](BiaxialBand.lean#L62)<br>[`Calibration.Biaxial.Mix.dominant`](BiaxialBand.lean#L87) |
| 463 | (863) | L | 压力做功 · Pressure work | [`Calibration.Biaxial.proper`](BiaxialMetric.lean#L32)<br>[`Calibration.Biaxial.Mix.longitudinal`](BiaxialMetric.lean#L93)<br>[`Calibration.Biaxial.Mix.pressure_work`](BiaxialWork.lean#L41) |
| 464 | (864) | M | 辅助几何量 · Auxiliary geometric quantities | [`Calibration.Biaxial.Mix.einstein`](BiaxialField.lean#L64) |
| 464 | T296 | L | 场方程与读数 · Field equations and readout | [`Calibration.Biaxial.Mix.einstein`](BiaxialField.lean#L64)<br>[`Calibration.Tensor.gravity`](FrameTensor.lean#L76)<br>[`Calibration.Tensor.shearing`](FrameTensor.lean#L70)<br>[`Calibration.Biaxial.Mix.actual`](BiaxialWork.lean#L35)<br>[`Calibration.Tensor.calibrated`](TensorReading.lean#L50) |
| 464 | (865) | L | 整个爱因斯坦张量 · Complete Einstein tensor | [`Calibration.Biaxial.Mix.einstein`](BiaxialField.lean#L64)<br>[`Calibration.Tensor.gravity`](FrameTensor.lean#L76)<br>[`Calibration.Tensor.shearing`](FrameTensor.lean#L70) |
| 464 | (866) | L | 法向检验与预报 · Normal test and prediction | [`Calibration.Biaxial.Mix.einstein`](BiaxialField.lean#L64)<br>[`Calibration.Biaxial.Mix.actual`](BiaxialWork.lean#L35)<br>[`Calibration.Tensor.calibrated`](TensorReading.lean#L50) |
| 464 | (867) | L | 横向方程 · Transverse equation | [`Calibration.Biaxial.Mix.einstein`](BiaxialField.lean#L64)<br>[`Calibration.Tensor.shearing`](FrameTensor.lean#L70) |
| 465 | J.4 | X | 相同方向数据与相反功率 · Matched directions and opposite powers | [`Calibration.Biaxial.Mix.matched`](BiaxialSigns.lean#L40)<br>[`Calibration.Biaxial.Mix.faithful`](BiaxialSigns.lean#L47)<br>[`Calibration.Biaxial.Mix.slope_work`](BiaxialWork.lean#L77)<br>[`Calibration.Tensor.realized`](TensorReading.lean#L39)<br>[`Calibration.Tensor.fails`](TensorReading.lean#L45) |
| 465 | T297 | L | 排除统一快照函数 · No universal snapshot function | [`Calibration.Biaxial.Mix.matched`](BiaxialSigns.lean#L40)<br>[`Calibration.Biaxial.Mix.faithful`](BiaxialSigns.lean#L47)<br>[`Calibration.Tensor.realized`](TensorReading.lean#L39)<br>[`Calibration.Tensor.fails`](TensorReading.lean#L45) |
| 465 | (868) | L | 共同瞬时数据 · Common instantaneous data | [`Calibration.Biaxial.Mix.matched`](BiaxialSigns.lean#L40)<br>[`Calibration.Biaxial.Mix.faithful`](BiaxialSigns.lean#L47) |
| 465 | (869) | L | 初始导数 · Initial derivatives | [`Calibration.Biaxial.Mix.slope_work`](BiaxialWork.lean#L77) |
| 466 | (870) | L | 压力与几何的贡献 · Pressure and geometry contributions | [`Calibration.Biaxial.Mix.response`](BiaxialSigns.lean#L56)<br>[`Calibration.Biaxial.Mix.rate`](BiaxialWork.lean#L65) |
| 466 | T298 | L | 独立的两个零点 · Independent zeros | [`Calibration.Biaxial.Mix.rate`](BiaxialWork.lean#L65)<br>[`Calibration.Biaxial.independent`](BiaxialSigns.lean#L74)<br>[`Calibration.Biaxial.speeds`](BiaxialSigns.lean#L67) |
| 466 | (871) | L | 临界材料的区分 · Distinguishing the critical media | [`Calibration.Biaxial.independent`](BiaxialSigns.lean#L74)<br>[`Calibration.Biaxial.speeds`](BiaxialSigns.lean#L67) |
| 467 | J.5 | X | 切片依赖 · Dependence on the slicing | [`Calibration.Tilt.global`](GraphClock.lean#L49)<br>[`Calibration.Tilt.projection`](ProductGravity.lean#L65)<br>[`Calibration.Tilt.bending`](GraphStrain.lean#L30)<br>[`Calibration.Tilt.gauss`](GraphStrain.lean#L57)<br>[`Calibration.Tensor.projection`](ProductConnection.lean#L50)<br>[`Calibration.Tilt.obstruction`](LeafTotals.lean#L34) |
| 467 | (872) | M | 时空与全局图像 · Spacetime and global graph | [`Calibration.Tilt.global`](GraphClock.lean#L49) |
| 467 | T299 | L | 切片上的投影 · Projections on a slice | [`Calibration.Tilt.projection`](ProductGravity.lean#L65)<br>[`Calibration.Tilt.bending`](GraphStrain.lean#L30)<br>[`Calibration.Tilt.gauss`](GraphStrain.lean#L57)<br>[`Calibration.Tensor.projection`](ProductConnection.lean#L50) |
| 467 | (873) | L | 方向速率和余子式 · Directional rate and cofactor | [`Calibration.Tilt.bending`](GraphStrain.lean#L30)<br>[`Calibration.Tilt.gauss`](GraphStrain.lean#L57) |
| 467 | (874) | L | 法向与切向标架 · Normal and tangent frame | [`Calibration.Tilt.projection`](ProductGravity.lean#L65)<br>[`Calibration.Tensor.projection`](ProductConnection.lean#L50) |
| 468 | T300 | L | 局部积分的不变性障碍 · Obstruction to invariance of local integrals | [`Calibration.Tilt.range`](GraphLength.lean#L56)<br>[`Calibration.Tilt.obstruction`](LeafTotals.lean#L34)<br>[`Calibration.Tilt.discrepancy`](LeafTotals.lean#L69)<br>[`Calibration.Tilt.compensated`](LeafTotals.lean#L81)<br>[`Calibration.Tensor.separated`](ProductConnection.lean#L60) |
| 468 | (875) | L | 相等的充要条件 · Criterion for equality | [`Calibration.Tilt.obstruction`](LeafTotals.lean#L34)<br>[`Calibration.Tensor.separated`](ProductConnection.lean#L60) |
| 468 | (876) | M | 体积积分 · Proper volume integral | [`Calibration.Tilt.range`](GraphLength.lean#L56)<br>[`Calibration.Tilt.obstruction`](LeafTotals.lean#L34) |
| 468 | (877) | L | 长度界与差额 · Length bounds and deficit | [`Calibration.Tilt.range`](GraphLength.lean#L56)<br>[`Calibration.Tilt.discrepancy`](LeafTotals.lean#L69) |

[对应表检查 · Check this guide](check_appendices_ij.py) · [复现 · Reproduction](README.en.md)
