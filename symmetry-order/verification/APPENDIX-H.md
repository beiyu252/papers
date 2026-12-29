# 附录 H · Appendix H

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
| 407 | 定理 · Thm. 245 | L | 两次优化的共同归一化 · Joint normalization of the two optima | [`Bench.gains`](Controller.lean#L221)<br>[`Bench.decode`](Controller.lean#L231) |
| 407 | (709) | M | 公共与差异评分 · Common and difference scores | [`Bench.gains`](Controller.lean#L221)<br>[`Reaction.Joint.formulas`](formal/SymmetryOrder/Reaction/Joint.lean#L65) |
| 407 | (710) | L | 同一事件的分解 · Single-event decomposition | [`Bench.gains`](Controller.lean#L221)<br>[`Tag.value`](QuantumRecord.lean#L60)<br>[`Reaction.Joint.formulas`](formal/SymmetryOrder/Reaction/Joint.lean#L65) |
| 407 | (711) | M | 二次代价与可恢复的矩 · Quadratic cost and recoverable moments | [`Bench.first`](Controller.lean#L235)<br>[`Bench.second`](Controller.lean#L240)<br>[`Bench.covariance`](Controller.lean#L245)<br>[`Reaction.Joint.polynomial`](formal/SymmetryOrder/Reaction/Joint.lean#L41) |
| 408 | 定理 · Thm. 246 | L | 闭口接触的速率界 · Proper rate with the port closed | [`Source.reserve`](Controller.lean#L121)<br>[`Contact.local_bound`](Controller.lean#L306) |
| 408 | 反例 · Ex. H.1 | X | 去掉待机代价的可观测交换 · Observable swap without standby cost | [`Source.cancellation`](Controller.lean#L183)<br>[`Rail.unbounded`](ClockChain.lean#L471) |
| 408 | (712) | M | 四臂与法向源的比较 · Four arms and the normal source | [`Source.expand`](Controller.lean#L104)<br>[`Source.contact`](Controller.lean#L114)<br>[`Source.measured`](Controller.lean#L109) |
| 408 | (713) | M | 两次换接与相位约化 · Two trials and phase reduction | [`Bench.read_source`](Controller.lean#L254)<br>[`Contact.reduction`](Controller.lean#L359)<br>[`Contact.read_pulse`](Controller.lean#L369) |
| 408 | (714) | L | 由联合态的正性控制局部作用 · Positivity controls local action | [`mix_bound`](Controller.lean#L52)<br>[`Source.reserve`](Controller.lean#L121)<br>[`Contact.local_bound`](Controller.lean#L306) |
| 409 | 定理 · Thm. 247 | L | 正逆读出及同时取极限 · Recovery and simultaneous limits | [`Chart.budget`](CausalClock.lean#L229)<br>[`Windows.bijective`](Reach.lean#L310)<br>[`Windows.simultaneous`](Reach.lean#L432)<br>[`Windows.history`](Reach.lean#L371) |
| 409 | (715) | L | 钟速采样与真正的局部界 · Sampling the clock and bounding strength | [`Cone.Experiment.sample`](Capture.lean#L163)<br>[`Chart.local_bound`](CausalClock.lean#L214)<br>[`Chart.allowance`](CausalClock.lean#L222) |
| 409 | (716) | L | 加权时间与双向切口 · Time budget and both cut estimates | [`Chart.budget`](CausalClock.lean#L229)<br>[`Wire.barrier`](Reach.lean#L114)<br>[`Wire.reverse_barrier`](Reach.lean#L130)<br>[`Wire.screen`](Reach.lean#L212) |
| 410 | 定理 · Thm. 248 | L | 所有兼容协议的充要条件 · Criterion for every compatible protocol | [`Rail.Optical.criterion`](OpticalChain.lean#L223) |
| 410 | (717) | L | 两种保护及失败协议 · Two protections and a failing protocol | [`Cone.Relay.long`](CausalClock.lean#L794)<br>[`Rail.Optical.exact_profile`](OpticalChain.lean#L166)<br>[`Rail.Optical.criterion`](OpticalChain.lean#L223) |
| 410 | (718) | L | 反射共轭的逆多项式 · Inverse as a polynomial | [`Cone.back`](CausalClock.lean#L329)<br>[`Cone.rev`](CausalClock.lean#L395) |
| 410 | (719) | L | 同一站必须同时满足的时长 · Joint duration per site | [`Chart.minimum`](CausalClock.lean#L737)<br>[`Cone.Relay.forced`](CausalClock.lean#L824)<br>[`Cone.Relay.price`](CausalClock.lean#L833) |
| 411 | 定理 · Thm. 249 | L | 隔离、强度、制备可辨 · Isolation, strength and recoverability | [`Cone.Signals.exact_cut`](Capture.lean#L232)<br>[`Cone.Signals.strength`](Capture.lean#L308)<br>[`Cone.Signals.conservation`](Capture.lean#L332) |
| 411 | (720) | M | 径向度规与因果路径投影 · Radial metric and causal projection | [`Cone.EndChart.incoming`](Capture.lean#L44)<br>[`Cone.EndChart.projected`](Capture.lean#L112) |
| 411 | (721) | L | 覆盖与光程发散互推 · Coverage iff unbounded optical distance | [`Cone.EndChart.tends`](Capture.lean#L70)<br>[`Cone.EndChart.cauchy`](Capture.lean#L77) |
| 411 | (722) | L | 两向前缀偏差 · Two-sided temporal estimate | [`Cone.Signals.drift`](Capture.lean#L279)<br>[`Cone.Signals.strength`](Capture.lean#L308) |
| 412 | (723) | X | 两输入的共同反射均值 · Shared means for both inputs | [`Rail.populations`](ClockChain.lean#L364)<br>[`Rail.constant`](ClockChain.lean#L380) |
| 412 | (724) | X | 满足传播所需的交换时长 · Travel-compatible duration | [`Rail.Optical.runs`](OpticalChain.lean#L36)<br>[`Rail.Optical.price`](OpticalChain.lean#L45) |
| 412 | (725) | X | 振幅、源与转角 · Amplitudes, source and angle | [`Rail.Optical.equal_source`](OpticalChain.lean#L65)<br>[`Rail.Optical.area`](OpticalChain.lean#L106) |
| 412 | (726) | X | 极限为移位且丢失相位 · Shift limit and loss of phase | [`Rail.Exchanges.terminal`](ClockChain.lean#L184)<br>[`Rail.erased`](ClockChain.lean#L267)<br>[`Rail.record`](ClockChain.lean#L273) |
| 413 | 反例 · Ex. H.2 | X | 指数与均匀管道的终点区别 · Distinct endpoints in two tubes | [`Throat.obstruction`](Throat.lean#L749)<br>[`Throat.Plain.comparison`](UniformTube.lean#L290) |
| 413 | (727) | M | 乘积几何的约化张量及材料核对 · Reduced product tensor and material tests | [`Throat.tensor`](Throat.lean#L59)<br>[`Throat.all_cells`](Throat.lean#L570)<br>[`Throat.Plain.all_units`](UniformTube.lean#L277) |
| 413 | (728) | X | 同一算符既产生交换又供源 · Same operator drives and sources | [`Matched.derivative`](MatchedDrive.lean#L223)<br>[`Matched.joint`](MatchedDrive.lean#L114)<br>[`Matched.matched`](MatchedDrive.lean#L290)<br>[`Matched.reaction`](MatchedDrive.lean#L348) |
| 413 | (729) | X | 包括部分脉冲的终点极限 · Endpoint including partial pulses | [`Throat.actual_schedule`](Throat.lean#L722)<br>[`Throat.terminal`](Throat.lean#L696)<br>[`Throat.obstruction`](Throat.lean#L749) |
| 414 | 定理 · Thm. 250 | L | 任意维纯态与量子标记 · Pure states in any dimension and the marker | [`Tag.value`](QuantumRecord.lean#L60)<br>[`Tag.Run.gain`](QuantumRecord.lean#L106)<br>[`Tag.Plate.persistent`](QuantumRecord.lean#L229) |
| 414 | (730) | L | 最优评分与内积守恒 · Optimal score and overlap | [`Tag.exact_gain`](QuantumRecord.lean#L49)<br>[`Tag.value`](QuantumRecord.lean#L60)<br>[`Tag.Run.overlap`](QuantumRecord.lean#L97) |
| 414 | (731) | L | 标记保持与概率恢复 · Persistent marker and probability recovery | [`Tag.Plate.persistent`](QuantumRecord.lean#L229)<br>[`Tag.Plate.recover`](QuantumRecord.lean#L187) |
| 414 | (732) | L | 同一标记的两种读数 · Two readings of one marker | [`Tag.Plate.coincidence`](QuantumRecord.lean#L421)<br>[`Tag.Reading.sum`](QuantumRecord.lean#L473)<br>[`Tag.Reading.iff_transfer`](QuantumRecord.lean#L492) |
| 415 | 定理 · Thm. 251 | L | 闭球的能量预测 · Closed-sphere energy prediction | [`Cone.Recorder.round`](Capture.lean#L402)<br>[`Tag.Sphere.forecast`](QuantumRecord.lean#L624)<br>[`Tag.Sphere.rigid`](QuantumRecord.lean#L639) |
| 415 | (733) | M | 方向标定与测度 · Directional calibration and measure | [`Tag.Sphere.calibrate`](QuantumRecord.lean#L609)<br>[`Rulers.Periods.forecast`](ClockAxes.lean#L254)<br>[`Rulers.Survey.total`](ClockAxes.lean#L867)<br>[`Intrinsic.Rulers.formula`](formal/SymmetryOrder/Intrinsic/Rulers.lean#L46) |
| 415 | (734) | L | 法向约束与实测标记 · Normal constraint and measured marker | [`Tag.Sphere.calibrate`](QuantumRecord.lean#L609)<br>[`Cone.Recorder.round`](Capture.lean#L402) |
| 415 | (735) | L | 虚功与沿解微分 · Virtual work and derivative along the solution | [`Tag.Sphere.load`](QuantumRecord.lean#L673)<br>[`Tag.Sphere.work`](QuantumRecord.lean#L680) |
| 416 | 反例 · Ex. H.3 | X | 共同的整个未来 · Shared entire future | [`Fork.merge`](ClockBranch.lean#L558)<br>[`Fork.concrete`](ClockBranch.lean#L586)<br>[`Fork.no_history`](ClockBranch.lean#L568) |
| 416 | (736) | M | 低正则性材料及其导数 · Material curve and regularity | [`Fork.baseD`](ClockBranch.lean#L52)<br>[`Fork.virtual_force`](ClockBranch.lean#L718)<br>[`Fork.obstruction_at_rest`](ClockBranch.lean#L984) |
| 416 | (737) | X | 三条轨道及接合点 · Three trajectories and their join | [`Fork.smooth_join`](ClockBranch.lean#L71)<br>[`Fork.Direction.motion`](ClockBranch.lean#L139)<br>[`Fork.Direction.acceleration`](ClockBranch.lean#L144) |
| 416 | (738) | X | 约化场张量与严格能量条件 · Reduced field components and strict inequality | [`Fork.Direction.match_field`](ClockBranch.lean#L639)<br>[`Fork.Direction.margin`](ClockBranch.lean#L203)<br>[`Fork.Direction.dominant`](ClockBranch.lean#L212) |
| 416 | (739) | X | 相位、波函数和钟速 · Phases, wave functions and clock rate | [`Fork.Direction.response`](ClockBranch.lean#L243)<br>[`Fork.Direction.step`](ClockBranch.lean#L349)<br>[`Fork.Direction.run_cost`](ClockBranch.lean#L683) |
| 417 | 定理 · Thm. 252 | L | 因果且能分辨的总分的障碍 · Obstruction for a causal separating score | [`Fork.split`](ClockBranch.lean#L549)<br>[`Fork.obstruction`](ClockBranch.lean#L577) |
| 417 | 定理 · Thm. 253 | L | 正则压强下的双向唯一性 · Two-sided uniqueness with regular pressure | [`Tag.Sphere.reduce`](ClockBranch.lean#L776)<br>[`Tag.Sphere.history`](ClockBranch.lean#L847)<br>[`Tag.Sphere.same_time`](ClockBranch.lean#L870) |
| 417 | (740) | L | 整个发生元的强度 · Full generator bound | [`Tag.Sphere.strength`](ClockBranch.lean#L932)<br>[`Tag.Sphere.compact`](ClockBranch.lean#L947) |
| 417 | (741) | L | 空间方程到初值问题 · Spatial equation to initial-value system | [`Tag.Sphere.reduce`](ClockBranch.lean#L776)<br>[`Tag.Sphere.geometry`](ClockBranch.lean#L793)<br>[`Fork.rigid`](ClockBranch.lean#L1071) |
| 418 | 定理 · Thm. 254 | L | 局部构造、唯一性与约束传播 · Local construction, uniqueness and propagation | [`Rulers.Launch.solve`](ClockAxes.lean#L482)<br>[`Rulers.Periods.history`](ClockAxes.lean#L388)<br>[`Rulers.Periods.physical`](ClockAxes.lean#L180)<br>[`Rulers.Periods.einstein`](ClockAxes.lean#L211) |
| 418 | (742) | M | 倒周期材料响应 · Material response to inverse periods | [`Rulers.Rule.mean`](ClockAxes.lean#L54)<br>[`Rulers.Rule.derivative`](ClockAxes.lean#L68) |
| 418 | (743) | L | 主压强与源功率 · Principal pressures and source power | [`Rulers.Rule.virtual`](ClockAxes.lean#L88)<br>[`Rulers.Periods.work`](ClockAxes.lean#L227) |
| 418 | (744) | M | 三轴运动方程与初值 · Triaxial dynamics and initial data | [`Rulers.Periods.derivative`](ClockAxes.lean#L172)<br>[`Rulers.Launch.solve`](ClockAxes.lean#L482) |
| 418 | (745) | L | 约束的传播 · Constraint propagation | [`Rulers.Periods.physical`](ClockAxes.lean#L180)<br>[`Rulers.Periods.pair`](ClockAxes.lean#L199)<br>[`Reaction.Cell.constraintD`](formal/SymmetryOrder/Reaction/Constraint.lean#L26)<br>[`Reaction.Cell.stationary`](formal/SymmetryOrder/Reaction/Constraint.lean#L37)<br>[`Reaction.Cell.sourceD`](formal/SymmetryOrder/Reaction/Differentials.lean#L85) |
| 419 | 定理 · Thm. 255 | L | 方向能量及功率 · Directional energy and power | [`Cone.Recorder.directional`](Capture.lean#L417)<br>[`Rulers.Periods.forecast`](ClockAxes.lean#L254)<br>[`Rulers.Periods.power`](ClockAxes.lean#L311) |
| 419 | 反例 · Ex. H.4 | X | 实际解上的功率差 · Power discrepancy on a solution | [`Rulers.Launch.initial`](ClockAxes.lean#L681)<br>[`Rulers.Launch.triaxial`](ClockAxes.lean#L689)<br>[`Rulers.Launch.unequal`](ClockAxes.lean#L724) |
| 419 | (746) | L | 三轴合成 · Combining all three axes | [`Rulers.Periods.forecast`](ClockAxes.lean#L254)<br>[`Rulers.Periods.shear`](ClockAxes.lean#L266)<br>[`Reaction.Cell.dispersion`](formal/SymmetryOrder/Reaction/Shear.lean#L20) |
| 419 | (747) | L | 分解恒等式及标定 · Factorization and calibration | [`Rulers.Periods.shear`](ClockAxes.lean#L266)<br>[`Rulers.Periods.calibrator`](ClockAxes.lean#L771)<br>[`Rulers.Periods.separate`](ClockAxes.lean#L791) |
| 419 | (748) | L | 总量的时间导数 · Time derivative of the total | [`Rulers.Periods.power`](ClockAxes.lean#L311)<br>[`Reaction.Cell.energyD`](formal/SymmetryOrder/Reaction/Power.lean#L41) |
| 419 | (749) | X | 非零功率差的精确数值 · Exact nonzero power difference | [`Rulers.Launch.power`](ClockAxes.lean#L698)<br>[`Rulers.Launch.unequal`](ClockAxes.lean#L724) |
| 420 | 定理 · Thm. 256 | L | 从实际记录到静态整场 · Actual records to the static field | [`Cone.Recorder.actual`](Capture.lean#L368)<br>[`Cone.Recorder.all_directions`](Capture.lean#L448)<br>[`Cone.Recorder.static`](Capture.lean#L466) |
| 420 | (750) | M | 标尺场与方向速率 · Rulers and directional rates | [`Rulers.Survey.stationary`](ClockAxes.lean#L888)<br>[`Cone.Recorder.fixed_label`](Capture.lean#L453)<br>[`Intrinsic.Rulers.exact_tensor`](formal/SymmetryOrder/Intrinsic/Rulers.lean#L52)<br>[`Intrinsic.Rulers.stopped`](formal/SymmetryOrder/Intrinsic/Rulers.lean#L74) |
| 420 | (751) | L | 由一次标记预报迹 · Trace from one marker event | [`Rulers.Survey.source`](ClockAxes.lean#L851)<br>[`Rulers.Survey.trace`](ClockAxes.lean#L857)<br>[`Cone.Recorder.identity`](Capture.lean#L444) |
| 420 | (752) | L | 两端识别和中间几何恒等式 · Two identifications and the geometric identity | [`Cone.Recorder.all_directions`](Capture.lean#L448)<br>[`Cone.Recorder.fixed_label`](Capture.lean#L453)<br>[`Cone.Recorder.static`](Capture.lean#L466)<br>[`Intrinsic.Rulers.rigid`](formal/SymmetryOrder/Intrinsic/Rulers.lean#L87) |
| 421 | 定理 · Thm. 257 | L | 扫描与有限性判据 · Scans and the finiteness criterion | [`Rulers.Survey.scan`](ClockAxes.lean#L908)<br>[`Rulers.Survey.finite`](ClockAxes.lean#L917)<br>[`Intrinsic.Tails.iff_finite`](formal/SymmetryOrder/Intrinsic/Convergence.lean#L52) |
| 421 | 反例 · Ex. H.5 | X | 正、无穷与零 · Positive finite, infinite and zero | [`Fork.rigid`](ClockBranch.lean#L1071)<br>[`Rulers.Boundary.cylinder_test`](ClockAxes.lean#L1001)<br>[`Rulers.Boundary.torus_test`](ClockAxes.lean#L1026) |
| 421 | (753) | L | 两个可积量与充要判据 · Two integrals and the equivalence | [`Rulers.Survey.finite`](ClockAxes.lean#L917)<br>[`Intrinsic.Tails.estimate`](formal/SymmetryOrder/Intrinsic/Tail.lean#L32)<br>[`Intrinsic.Tails.bounds`](formal/SymmetryOrder/Intrinsic/Convergence.lean#L43) |
| 421 | (754) | X | 圆柱的非零单位贡献 · Nonzero contribution per unit length | [`Rulers.Boundary.axial`](ClockAxes.lean#L970)<br>[`Rulers.Boundary.active`](ClockAxes.lean#L977)<br>[`Rulers.Boundary.cylinder_test`](ClockAxes.lean#L1001) |

[检查对应表 · Check this guide](check_appendix_h.py) · [运行方法 · Reproduction](README.en.md)
