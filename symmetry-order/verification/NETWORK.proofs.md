# 从时钟涨落到引力做功 · Lean theorem index

[完整运行记录 · Full run](NETWORK.txt) · [核验程序 · Checker](check_network.py) · [内核重放 · Replay](NetworkAudit.lean) · [精确算例 · Exact cases](network_cases.py)

命名空间为 `SymmetryOrder.Controller`。每一行依次链接到定理声明和公理依赖报告。星号标注依赖图核查的 143 个根结论。章节号对应第 5.5 版中英文补论。为方便按行查看，公理记录原样摘取完整输出中重放开始以前的所有行，行号一致。

Each row links the declaration in `SymmetryOrder.Controller` to its axiom report. A star marks one of 143 audited roots. Sections refer to the two parallel editions of the 5.5 supplement. For line browsing the axiom excerpt reproduces every line before replay, keeping the line numbers of the full log.

## 导航 · Guide

| Lean | 章节 · Sections | 主要内容 · Focus | 定理 · Results |
|---|---|---|---:|
| [PointerMeter](#pointermeter) | 6–11 | 指针与紧区间下界 · Pointer and compact lower bound | 39 |
| [ElasticClock](#elasticclock) | 14–17 | 反向形变与传播锥 · Opposite strain and propagation | 20 |
| [ClockNetwork](#clocknetwork) | 18–31 | 因果覆盖与无限可逆积 · Causal coverage and inverse limits | 64 |
| [BlindClock](#blindclock) | 12–13, 17 | 终点处的失效 · Failure at an endpoint | 35 |
| [NetworkEnergy](#networkenergy) | 86–89, 92, 97, 118–123 | 两列判据与误差带 · Two-column criterion and bounds | 46 |
| [CausalCylinder](#causalcylinder) | 42–47 | 钟速、光程和时延 · Lapse, flight and delay | 34 |
| [LatticePair](#latticepair) | 48–49, 94 | 格点与两种供给态 · Lattice and paired preparations | 41 |
| [LatticePulse](#latticepulse) | 46–51 | 同时接触与反射 · Concurrent contacts and reflections | 22 |
| [CylinderArray](#cylinderarray) | 52–53 | 孤立阵列及读出 · Isolated array and readout | 13 |
| [FarNoise](#farnoise) | 54–55 | 远处站点的涨落 · Fluctuations at distant sites | 27 |
| [ClockMaterial](#clockmaterial) | 32–34 | 圆柱物质与曲率 · Cylindrical matter and curvature | 11 |
| [LapseBounds](#lapsebounds) | 35–39 | 增长率与比较 · Growth and comparison | 26 |
| [MaterialLaw](#materiallaw) | 37–39 | 物理隔离的阈值 · Isolation threshold | 15 |
| [ClockRouting](#clockrouting) | 40–41 | 沿光锥传输 · Transmission along cones | 18 |
| [PlaneFlow](#planeflow) | 35 | 平面流的延拓 · Continuation of a planar flow | 10 |
| [RadialFlow](#radialflow) | 35–36, 42–45 | 径向解与钟场 · Radial solution and lapse | 17 |
| [TubeExperiment](#tubeexperiment) | 43, 46–53 | 管道与格点的耦合 · Coupling the tube and lattice | 21 |
| [ForceStandard](#forcestandard) | 98–101 | 力针响应的分类 · Classification of balances | 16 |
| [StrokeWork](#strokework) | 102–105 | 虚功和空载基准 · Virtual work and zero | 15 |
| [ForceReading](#forcereading) | 105–108 | 端点项、探针与误差 · Endpoints, probe and error | 11 |
| [FieldWork](#fieldwork) | 109–112, 119–124 | 方向测量及总量 · Directional measurement and total | 12 |
| [DirectionalWork](#directionalwork) | 115–118 | 三轴做功区间 · Three-axis work interval | 8 |
| [StrainClosure](#strainclosure) | 14–17, 51 | 反向形变的阈值 · Strain threshold | 13 |
| [StressField](#stressfield) | 33–36 | 应力与闭合条件 · Stress and closure | 12 |
| [Unmarked](#unmarked) | 41, 51 | 不使用分辨度的强度界 · Strength without resolution | 11 |
| [SealedSystem](#sealedsystem) | 51–53 | 传播与实验复原 · Propagation and recovery | 6 |
| [MovingTube](#movingtube) | 56–58 | 平移的引力管道 · Translating cylinder | 15 |
| [SmoothLoss](#smoothloss) | 58, 62–65 | 光滑历史汇合 · Smooth merger | 18 |
| [HarmonicServo](#harmonicservo) | 66–71 | 干涉与反馈 · Interferometric feedback | 17 |
| [LineField](#linefield) | 57–60 | 整线场的还原 · Recovering the line field | 16 |
| [Carriers](#carriers) | 59–61, 68–69 | 载流、因果性与历史 · Current, causality and history | 12 |
| [DriftingArray](#driftingarray) | 72–73 | 平移阵列 · Moving array | 12 |
| [HybridHistory](#hybridhistory) | 74–78 | 联合历史与可逆性 · Joint histories and reversibility | 12 |
| [MirrorSignal](#mirrorsignal) | 79–80 | 镜像通道 · Mirror channel | 10 |
| [PhaseField](#phasefield) | 81–82 | 几何与固有时长 · Geometric duration | 6 |
| [TwoHistories](#twohistories) | 82–83 | 两段历史的操作 · Operation on two histories | 8 |
| [SelfConsistent](#selfconsistent) | 84 | 供给自洽性 · Supply consistency | 8 |
| [JointMirror](#jointmirror) | 2–5, 78–80, 85 | 称序联合评分 · Joint gain | 10 |
| [HybridEnergy](#hybridenergy) | 89, 92, 115, 120–122 | 从末端到含引力的做功 · Terminal to gravitational work | 10 |
| [HybridTest](#hybridtest) | 95–96 | 同标签与跨标签实验 · Within and across labels | 8 |
| [HybridWork](#hybridwork) | 125 | 圆柱积分和体积 · Cylinder integral and volume | 11 |
| [FiniteClock](#finiteclock) | 126 | 有限钟粒子数 · Finite clock count | 9 |
| **合计 · Total** | | | **745** |

## PointerMeter

§§ 6–11 · 指针与紧区间下界 · Pointer and compact lower bound

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 1 | [`Pointer.quadratic`](PointerMeter.lean#L24) | [L138](NETWORK.axioms.txt#L138) |
| 2 | [`Pointer.fringe`](PointerMeter.lean#L38) | [L139](NETWORK.axioms.txt#L139) |
| 3 | [`Pointer.sa_sum`](PointerMeter.lean#L56) | [L140](NETWORK.axioms.txt#L140) |
| 4 | [`Pointer.Meter.resolution`](PointerMeter.lean#L63) | [L141](NETWORK.axioms.txt#L141) |
| 5 | [`Pointer.Meter.totals`](PointerMeter.lean#L68) | [L142](NETWORK.axioms.txt#L142) |
| 6 | [`Pointer.Meter.coherent`](PointerMeter.lean#L74) | [L143](NETWORK.axioms.txt#L143) |
| 7 | [`Pointer.sum_ave`](PointerMeter.lean#L81) | [L144](NETWORK.axioms.txt#L144) |
| 8 | [`Pointer.Law.difference`](PointerMeter.lean#L98) | [L145](NETWORK.axioms.txt#L145) |
| 9 | [`Pointer.Law.nonneg`](PointerMeter.lean#L104) | [L146](NETWORK.axioms.txt#L146) |
| 10 | [`Pointer.Law.zero`](PointerMeter.lean#L110) | [L147](NETWORK.axioms.txt#L147) |
| 11 | [`Pointer.Law.positive`](PointerMeter.lean#L124) | [L148](NETWORK.axioms.txt#L148) |
| 12 | [`Pointer.Trials.split`](PointerMeter.lean#L143) | [L149](NETWORK.axioms.txt#L149) |
| 13 | [`Pointer.Trials.each`](PointerMeter.lean#L149) | [L150](NETWORK.axioms.txt#L150) |
| 14 | [`Pointer.Trials.visibility`](PointerMeter.lean#L158) | [L151](NETWORK.axioms.txt#L151) |
| 15 | [`Pointer.Trials.residual`](PointerMeter.lean#L164) | [L152](NETWORK.axioms.txt#L152) |
| 16 | [`Pointer.Trials.bound`](PointerMeter.lean#L176) ★ | [L153](NETWORK.axioms.txt#L153) |
| 17 | [`Pointer.Meter.sum_channels`](PointerMeter.lean#L195) | [L154](NETWORK.axioms.txt#L154) |
| 18 | [`Pointer.Meter.normal`](PointerMeter.lean#L206) | [L155](NETWORK.axioms.txt#L155) |
| 19 | [`Pointer.Meter.gains`](PointerMeter.lean#L210) ★ | [L156](NETWORK.axioms.txt#L156) |
| 20 | [`Pointer.Sharp.size`](PointerMeter.lean#L231) | [L157](NETWORK.axioms.txt#L157) |
| 21 | [`Pointer.Sharp.pairing`](PointerMeter.lean#L238) | [L158](NETWORK.axioms.txt#L158) |
| 22 | [`Pointer.Sharp.twice`](PointerMeter.lean#L247) | [L159](NETWORK.axioms.txt#L159) |
| 23 | [`Pointer.Sharp.unit`](PointerMeter.lean#L250) | [L160](NETWORK.axioms.txt#L160) |
| 24 | [`Pointer.Sharp.self`](PointerMeter.lean#L252) | [L161](NETWORK.axioms.txt#L161) |
| 25 | [`Pointer.Sharp.sends`](PointerMeter.lean#L262) | [L162](NETWORK.axioms.txt#L162) |
| 26 | [`Pointer.Sharp.mean`](PointerMeter.lean#L285) | [L163](NETWORK.axioms.txt#L163) |
| 27 | [`Pointer.Sharp.coordinate`](PointerMeter.lean#L294) | [L164](NETWORK.axioms.txt#L164) |
| 28 | [`Pointer.Sharp.projector`](PointerMeter.lean#L298) | [L165](NETWORK.axioms.txt#L165) |
| 29 | [`Pointer.Sharp.reads`](PointerMeter.lean#L319) | [L166](NETWORK.axioms.txt#L166) |
| 30 | [`Pointer.Sharp.equality`](PointerMeter.lean#L328) | [L167](NETWORK.axioms.txt#L167) |
| 31 | [`Pointer.Sharp.extract`](PointerMeter.lean#L340) | [L168](NETWORK.axioms.txt#L168) |
| 32 | [`Pointer.Sharp.maximal`](PointerMeter.lean#L364) ★ | [L169](NETWORK.axioms.txt#L169) |
| 33 | [`Pointer.Law.coarser`](PointerMeter.lean#L385) ★ | [L170](NETWORK.axioms.txt#L170) |
| 34 | [`Pointer.Law.continuous`](PointerMeter.lean#L401) | [L171](NETWORK.axioms.txt#L171) |
| 35 | [`Pointer.Log.minimum`](PointerMeter.lean#L426) | [L172](NETWORK.axioms.txt#L172) |
| 36 | [`Pointer.Log.physical`](PointerMeter.lean#L437) | [L173](NETWORK.axioms.txt#L173) |
| 37 | [`Pointer.Log.positive`](PointerMeter.lean#L445) | [L174](NETWORK.axioms.txt#L174) |
| 38 | [`Pointer.Log.rate`](PointerMeter.lean#L447) ★ | [L175](NETWORK.axioms.txt#L175) |
| 39 | [`Pointer.Trials.from_component`](PointerMeter.lean#L478) ★ | [L176](NETWORK.axioms.txt#L176) |

## ElasticClock

§§ 14–17 · 反向形变与传播锥 · Opposite strain and propagation

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 40 | [`Elastic.reflect`](ElasticClock.lean#L26) | [L179](NETWORK.axioms.txt#L179) |
| 41 | [`Elastic.cross`](ElasticClock.lean#L28) | [L180](NETWORK.axioms.txt#L180) |
| 42 | [`Elastic.normal`](ElasticClock.lean#L42) | [L181](NETWORK.axioms.txt#L181) |
| 43 | [`Elastic.series`](ElasticClock.lean#L46) | [L182](NETWORK.axioms.txt#L182) |
| 44 | [`Elastic.reverse`](ElasticClock.lean#L52) | [L183](NETWORK.axioms.txt#L183) |
| 45 | [`Elastic.positive`](ElasticClock.lean#L65) | [L184](NETWORK.axioms.txt#L184) |
| 46 | [`Elastic.rate`](ElasticClock.lean#L72) | [L185](NETWORK.axioms.txt#L185) |
| 47 | [`Elastic.stress`](ElasticClock.lean#L78) | [L186](NETWORK.axioms.txt#L186) |
| 48 | [`Elastic.modulus_read`](ElasticClock.lean#L87) ★ | [L187](NETWORK.axioms.txt#L187) |
| 49 | [`Elastic.step`](ElasticClock.lean#L101) | [L188](NETWORK.axioms.txt#L188) |
| 50 | [`Elastic.acceleration`](ElasticClock.lean#L106) | [L189](NETWORK.axioms.txt#L189) |
| 51 | [`Elastic.motion`](ElasticClock.lean#L113) | [L190](NETWORK.axioms.txt#L190) |
| 52 | [`Elastic.gradient`](ElasticClock.lean#L120) | [L191](NETWORK.axioms.txt#L191) |
| 53 | [`Elastic.dispersion`](ElasticClock.lean#L139) | [L192](NETWORK.axioms.txt#L192) |
| 54 | [`Elastic.exists_mode`](ElasticClock.lean#L151) | [L193](NETWORK.axioms.txt#L193) |
| 55 | [`Elastic.cone`](ElasticClock.lean#L156) | [L194](NETWORK.axioms.txt#L194) |
| 56 | [`Elastic.certificate`](ElasticClock.lean#L179) | [L195](NETWORK.axioms.txt#L195) |
| 57 | [`Elastic.local_rate`](ElasticClock.lean#L183) ★ | [L196](NETWORK.axioms.txt#L196) |
| 58 | [`Pointer.Certificate.positive`](ElasticClock.lean#L216) | [L197](NETWORK.axioms.txt#L197) |
| 59 | [`Pointer.Certificate.rate`](ElasticClock.lean#L221) ★ | [L198](NETWORK.axioms.txt#L198) |

## ClockNetwork

§§ 18–31 · 因果覆盖与无限可逆积 · Causal coverage and inverse limits

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 60 | [`Network.Layout.finite_links`](ClockNetwork.lean#L35) | [L201](NETWORK.axioms.txt#L201) |
| 61 | [`Network.Layout.wellFounded`](ClockNetwork.lean#L48) | [L202](NETWORK.axioms.txt#L202) |
| 62 | [`Network.Layout.Reach.time`](ClockNetwork.lean#L61) | [L203](NETWORK.axioms.txt#L203) |
| 63 | [`Network.Layout.Reach.mono`](ClockNetwork.lean#L66) | [L204](NETWORK.axioms.txt#L204) |
| 64 | [`Network.Layout.Reach.follow`](ClockNetwork.lean#L71) | [L205](NETWORK.axioms.txt#L205) |
| 65 | [`Network.Layout.within`](ClockNetwork.lean#L84) | [L206](NETWORK.axioms.txt#L206) |
| 66 | [`Network.Layout.more`](ClockNetwork.lean#L87) | [L207](NETWORK.axioms.txt#L207) |
| 67 | [`Network.Layout.extend`](ClockNetwork.lean#L91) ★ | [L208](NETWORK.axioms.txt#L208) |
| 68 | [`Network.Layout.finite_from`](ClockNetwork.lean#L98) | [L209](NETWORK.axioms.txt#L209) |
| 69 | [`Network.Layout.finite_ball`](ClockNetwork.lean#L116) | [L210](NETWORK.axioms.txt#L210) |
| 70 | [`Network.Layout.delay_floor`](ClockNetwork.lean#L124) | [L211](NETWORK.axioms.txt#L211) |
| 71 | [`Network.Layout.coverage`](ClockNetwork.lean#L132) | [L212](NETWORK.axioms.txt#L212) |
| 72 | [`Network.Layout.coverage_iff`](ClockNetwork.lean#L160) ★ | [L213](NETWORK.axioms.txt#L213) |
| 73 | [`Network.Layout.test`](ClockNetwork.lean#L169) | [L214](NETWORK.axioms.txt#L214) |
| 74 | [`Network.Layout.available`](ClockNetwork.lean#L185) | [L215](NETWORK.axioms.txt#L215) |
| 75 | [`Network.Layout.floor`](ClockNetwork.lean#L188) | [L216](NETWORK.axioms.txt#L216) |
| 76 | [`Network.Layout.bound`](ClockNetwork.lean#L195) | [L217](NETWORK.axioms.txt#L217) |
| 77 | [`Network.Layout.edge`](ClockNetwork.lean#L204) | [L218](NETWORK.axioms.txt#L218) |
| 78 | [`Network.Layout.witnessed`](ClockNetwork.lean#L212) ★ | [L219](NETWORK.axioms.txt#L219) |
| 79 | [`Network.Local.invariant`](ClockNetwork.lean#L231) | [L220](NETWORK.axioms.txt#L220) |
| 80 | [`Network.Local.restore`](ClockNetwork.lean#L241) | [L221](NETWORK.axioms.txt#L221) |
| 81 | [`Network.Layer.sweep`](ClockNetwork.lean#L267) | [L222](NETWORK.axioms.txt#L222) |
| 82 | [`Network.Layer.switch`](ClockNetwork.lean#L301) | [L223](NETWORK.axioms.txt#L223) |
| 83 | [`Network.Layer.scan`](ClockNetwork.lean#L311) | [L224](NETWORK.axioms.txt#L224) |
| 84 | [`Network.Array.physical`](ClockNetwork.lean#L371) | [L225](NETWORK.axioms.txt#L225) |
| 85 | [`Network.Array.supported`](ClockNetwork.lean#L375) | [L226](NETWORK.axioms.txt#L226) |
| 86 | [`Network.Array.fixed`](ClockNetwork.lean#L381) | [L227](NETWORK.axioms.txt#L227) |
| 87 | [`Network.Array.stable`](ClockNetwork.lean#L386) | [L228](NETWORK.axioms.txt#L228) |
| 88 | [`Network.Array.brief`](ClockNetwork.lean#L390) | [L229](NETWORK.axioms.txt#L229) |
| 89 | [`Network.Array.swap`](ClockNetwork.lean#L395) | [L230](NETWORK.axioms.txt#L230) |
| 90 | [`Network.spans_nn`](ClockNetwork.lean#L429) | [L231](NETWORK.axioms.txt#L231) |
| 91 | [`Network.span_steps`](ClockNetwork.lean#L434) | [L232](NETWORK.axioms.txt#L232) |
| 92 | [`Network.span_reverse`](ClockNetwork.lean#L445) | [L233](NETWORK.axioms.txt#L233) |
| 93 | [`Network.sees_rev`](ClockNetwork.lean#L453) | [L234](NETWORK.axioms.txt#L234) |
| 94 | [`Network.Layer.pass`](ClockNetwork.lean#L464) | [L235](NETWORK.axioms.txt#L235) |
| 95 | [`Network.Array.finite_near`](ClockNetwork.lean#L497) | [L236](NETWORK.axioms.txt#L236) |
| 96 | [`Network.Array.reverse`](ClockNetwork.lean#L500) | [L237](NETWORK.axioms.txt#L237) |
| 97 | [`Network.Array.two_scans`](ClockNetwork.lean#L510) ★ | [L238](NETWORK.axioms.txt#L238) |
| 98 | [`Network.Array.positive`](ClockNetwork.lean#L529) | [L239](NETWORK.axioms.txt#L239) |
| 99 | [`Network.Array.ceiling`](ClockNetwork.lean#L534) | [L240](NETWORK.axioms.txt#L240) |
| 100 | [`Network.Array.jump`](ClockNetwork.lean#L546) | [L241](NETWORK.axioms.txt#L241) |
| 101 | [`Network.Array.single`](ClockNetwork.lean#L556) | [L242](NETWORK.axioms.txt#L242) |
| 102 | [`Network.Array.regular_cut`](ClockNetwork.lean#L570) ★ | [L243](NETWORK.axioms.txt#L243) |
| 103 | [`Network.Array.strength`](ClockNetwork.lean#L581) ★ | [L244](NETWORK.axioms.txt#L244) |
| 104 | [`Network.grows`](ClockNetwork.lean#L604) | [L245](NETWORK.axioms.txt#L245) |
| 105 | [`Network.eventual_copy`](ClockNetwork.lean#L610) | [L246](NETWORK.axioms.txt#L246) |
| 106 | [`Network.Array.stable_cut`](ClockNetwork.lean#L625) | [L247](NETWORK.axioms.txt#L247) |
| 107 | [`Network.Array.direct`](ClockNetwork.lean#L633) | [L248](NETWORK.axioms.txt#L248) |
| 108 | [`Network.Array.reversed`](ClockNetwork.lean#L640) | [L249](NETWORK.axioms.txt#L249) |
| 109 | [`Network.Array.bijective`](ClockNetwork.lean#L649) ★ | [L250](NETWORK.axioms.txt#L250) |
| 110 | [`Network.Array.forward`](ClockNetwork.lean#L654) | [L251](NETWORK.axioms.txt#L251) |
| 111 | [`Network.Array.history`](ClockNetwork.lean#L658) | [L252](NETWORK.axioms.txt#L252) |
| 112 | [`Network.Array.past`](ClockNetwork.lean#L662) | [L253](NETWORK.axioms.txt#L253) |
| 113 | [`Network.Array.locality`](ClockNetwork.lean#L676) | [L254](NETWORK.axioms.txt#L254) |
| 114 | [`Network.Array.together`](ClockNetwork.lean#L693) | [L255](NETWORK.axioms.txt#L255) |
| 115 | [`Network.Array.simultaneous`](ClockNetwork.lean#L704) ★ | [L256](NETWORK.axioms.txt#L256) |
| 116 | [`Network.Array.conservation`](ClockNetwork.lean#L712) ★ | [L257](NETWORK.axioms.txt#L257) |
| 117 | [`Network.Array.across`](ClockNetwork.lean#L736) | [L258](NETWORK.axioms.txt#L258) |
| 118 | [`Network.Array.across_back`](ClockNetwork.lean#L744) | [L259](NETWORK.axioms.txt#L259) |
| 119 | [`Network.Array.spatial`](ClockNetwork.lean#L755) | [L260](NETWORK.axioms.txt#L260) |
| 120 | [`Network.Array.temporal`](ClockNetwork.lean#L765) | [L261](NETWORK.axioms.txt#L261) |
| 121 | [`Network.Array.full_space`](ClockNetwork.lean#L768) | [L262](NETWORK.axioms.txt#L262) |
| 122 | [`Network.Array.full_time`](ClockNetwork.lean#L781) | [L263](NETWORK.axioms.txt#L263) |
| 123 | [`Network.Array.interchange`](ClockNetwork.lean#L792) ★ | [L264](NETWORK.axioms.txt#L264) |

## BlindClock

§§ 12–13, 17 · 终点处的失效 · Failure at an endpoint

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 124 | [`Pointer.Endpoint.zero`](BlindClock.lean#L29) | [L267](NETWORK.axioms.txt#L267) |
| 125 | [`Pointer.Endpoint.one`](BlindClock.lean#L30) | [L268](NETWORK.axioms.txt#L268) |
| 126 | [`Pointer.Endpoint.undo`](BlindClock.lean#L32) | [L269](NETWORK.axioms.txt#L269) |
| 127 | [`Pointer.Endpoint.component`](BlindClock.lean#L47) | [L270](NETWORK.axioms.txt#L270) |
| 128 | [`Pointer.Endpoint.twice`](BlindClock.lean#L49) | [L271](NETWORK.axioms.txt#L271) |
| 129 | [`Pointer.Endpoint.self`](BlindClock.lean#L54) | [L272](NETWORK.axioms.txt#L272) |
| 130 | [`Pointer.Endpoint.invol`](BlindClock.lean#L64) | [L273](NETWORK.axioms.txt#L273) |
| 131 | [`Pointer.Endpoint.bounds`](BlindClock.lean#L69) | [L274](NETWORK.axioms.txt#L274) |
| 132 | [`Pointer.Endpoint.radius`](BlindClock.lean#L74) | [L275](NETWORK.axioms.txt#L275) |
| 133 | [`Pointer.Endpoint.within`](BlindClock.lean#L78) | [L276](NETWORK.axioms.txt#L276) |
| 134 | [`Pointer.Endpoint.product`](BlindClock.lean#L91) | [L277](NETWORK.axioms.txt#L277) |
| 135 | [`Pointer.Endpoint.distance`](BlindClock.lean#L99) | [L278](NETWORK.axioms.txt#L278) |
| 136 | [`Pointer.Endpoint.continuous_ctl`](BlindClock.lean#L105) | [L279](NETWORK.axioms.txt#L279) |
| 137 | [`Pointer.Endpoint.continuous_clk`](BlindClock.lean#L114) ★ | [L280](NETWORK.axioms.txt#L280) |
| 138 | [`Pointer.Endpoint.sends`](BlindClock.lean#L117) | [L281](NETWORK.axioms.txt#L281) |
| 139 | [`Pointer.Endpoint.mean`](BlindClock.lean#L123) | [L282](NETWORK.axioms.txt#L282) |
| 140 | [`Pointer.Endpoint.pos`](BlindClock.lean#L132) | [L283](NETWORK.axioms.txt#L283) |
| 141 | [`Pointer.Endpoint.small`](BlindClock.lean#L133) | [L284](NETWORK.axioms.txt#L284) |
| 142 | [`Pointer.Endpoint.next`](BlindClock.lean#L134) | [L285](NETWORK.axioms.txt#L285) |
| 143 | [`Pointer.Endpoint.increment`](BlindClock.lean#L144) | [L286](NETWORK.axioms.txt#L286) |
| 144 | [`Pointer.Endpoint.finite`](BlindClock.lean#L150) | [L287](NETWORK.axioms.txt#L287) |
| 145 | [`Pointer.Endpoint.law`](BlindClock.lean#L156) | [L288](NETWORK.axioms.txt#L288) |
| 146 | [`Pointer.Endpoint.present`](BlindClock.lean#L161) ★ | [L289](NETWORK.axioms.txt#L289) |
| 147 | [`Pointer.Endpoint.blind`](BlindClock.lean#L169) ★ | [L290](NETWORK.axioms.txt#L290) |
| 148 | [`Pointer.Endpoint.calibration`](BlindClock.lean#L180) | [L291](NETWORK.axioms.txt#L291) |
| 149 | [`Pointer.Endpoint.rate`](BlindClock.lean#L222) | [L292](NETWORK.axioms.txt#L292) |
| 150 | [`Pointer.Endpoint.unbounded`](BlindClock.lean#L225) | [L293](NETWORK.axioms.txt#L293) |
| 151 | [`Pointer.Endpoint.angle`](BlindClock.lean#L232) | [L294](NETWORK.axioms.txt#L294) |
| 152 | [`Pointer.Endpoint.actual`](BlindClock.lean#L242) ★ | [L295](NETWORK.axioms.txt#L295) |
| 153 | [`Pointer.Endpoint.exchange`](BlindClock.lean#L246) | [L296](NETWORK.axioms.txt#L296) |
| 154 | [`Pointer.Endpoint.different`](BlindClock.lean#L254) | [L297](NETWORK.axioms.txt#L297) |
| 155 | [`Pointer.Endpoint.jump`](BlindClock.lean#L266) | [L298](NETWORK.axioms.txt#L298) |
| 156 | [`Pointer.Endpoint.unsettled`](BlindClock.lean#L271) | [L299](NETWORK.axioms.txt#L299) |
| 157 | [`Pointer.Endpoint.no_terminal`](BlindClock.lean#L276) | [L300](NETWORK.axioms.txt#L300) |
| 158 | [`Pointer.Endpoint.failure`](BlindClock.lean#L283) ★ | [L301](NETWORK.axioms.txt#L301) |

## NetworkEnergy

§§ 86–89, 92, 97, 118–123 · 两列判据与误差带 · Two-column criterion and bounds

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 159 | [`Network.Resolution.critical`](NetworkEnergy.lean#L26) | [L304](NETWORK.axioms.txt#L304) |
| 160 | [`Network.Resolution.pythagoras`](NetworkEnergy.lean#L34) | [L305](NETWORK.axioms.txt#L305) |
| 161 | [`Network.Resolution.best`](NetworkEnergy.lean#L48) | [L306](NETWORK.axioms.txt#L306) |
| 162 | [`Network.Port.physical`](NetworkEnergy.lean#L89) | [L307](NETWORK.axioms.txt#L307) |
| 163 | [`Network.Port.optimal`](NetworkEnergy.lean#L99) | [L308](NETWORK.axioms.txt#L308) |
| 164 | [`Network.Port.exact`](NetworkEnergy.lean#L104) ★ | [L309](NETWORK.axioms.txt#L309) |
| 165 | [`Network.Port.smaller`](NetworkEnergy.lean#L125) | [L310](NETWORK.axioms.txt#L310) |
| 166 | [`Network.Port.nonneg`](NetworkEnergy.lean#L128) | [L311](NETWORK.axioms.txt#L311) |
| 167 | [`Network.Port.test`](NetworkEnergy.lean#L132) | [L312](NETWORK.axioms.txt#L312) |
| 168 | [`Network.Port.iff_zero`](NetworkEnergy.lean#L143) | [L313](NETWORK.axioms.txt#L313) |
| 169 | [`Network.Port.iff_value`](NetworkEnergy.lean#L155) | [L314](NETWORK.axioms.txt#L314) |
| 170 | [`Network.Port.implement`](NetworkEnergy.lean#L159) | [L315](NETWORK.axioms.txt#L315) |
| 171 | [`Network.Decoder.transmit`](NetworkEnergy.lean#L208) | [L316](NETWORK.axioms.txt#L316) |
| 172 | [`Network.Decoder.resolved`](NetworkEnergy.lean#L212) | [L317](NETWORK.axioms.txt#L317) |
| 173 | [`Network.Decoder.fair`](NetworkEnergy.lean#L217) | [L318](NETWORK.axioms.txt#L318) |
| 174 | [`Network.Decoder.limited`](NetworkEnergy.lean#L221) | [L319](NETWORK.axioms.txt#L319) |
| 175 | [`Network.baseline`](NetworkEnergy.lean#L229) | [L320](NETWORK.axioms.txt#L320) |
| 176 | [`Network.Decoder.nonnegative`](NetworkEnergy.lean#L240) | [L321](NETWORK.axioms.txt#L321) |
| 177 | [`Network.Decoder.identity`](NetworkEnergy.lean#L243) | [L322](NETWORK.axioms.txt#L322) |
| 178 | [`Network.Decoder.limit`](NetworkEnergy.lean#L249) | [L323](NETWORK.axioms.txt#L323) |
| 179 | [`Network.Decoder.any`](NetworkEnergy.lean#L257) ★ | [L324](NETWORK.axioms.txt#L324) |
| 180 | [`Network.Decoder.sharp`](NetworkEnergy.lean#L262) | [L325](NETWORK.axioms.txt#L325) |
| 181 | [`Network.Decoder.cost`](NetworkEnergy.lean#L268) | [L326](NETWORK.axioms.txt#L326) |
| 182 | [`Network.Decoder.exact_source`](NetworkEnergy.lean#L273) | [L327](NETWORK.axioms.txt#L327) |
| 183 | [`Network.Decoder.source_interval`](NetworkEnergy.lean#L281) ★ | [L328](NETWORK.axioms.txt#L328) |
| 184 | [`Network.response`](NetworkEnergy.lean#L294) | [L329](NETWORK.axioms.txt#L329) |
| 185 | [`Network.calibrated`](NetworkEnergy.lean#L327) | [L330](NETWORK.axioms.txt#L330) |
| 186 | [`Network.Decoder.compare`](NetworkEnergy.lean#L347) ★ | [L331](NETWORK.axioms.txt#L331) |
| 187 | [`Network.Decoder.round`](NetworkEnergy.lean#L352) | [L332](NETWORK.axioms.txt#L332) |
| 188 | [`Network.Decoder.rigid`](NetworkEnergy.lean#L371) ★ | [L333](NETWORK.axioms.txt#L333) |
| 189 | [`Network.Decoder.load`](NetworkEnergy.lean#L377) | [L334](NETWORK.axioms.txt#L334) |
| 190 | [`Network.Decoder.directional`](NetworkEnergy.lean#L397) ★ | [L335](NETWORK.axioms.txt#L335) |
| 191 | [`Network.Field.absolute`](NetworkEnergy.lean#L430) | [L336](NETWORK.axioms.txt#L336) |
| 192 | [`Network.Field.ratio`](NetworkEnergy.lean#L444) | [L337](NETWORK.axioms.txt#L337) |
| 193 | [`Network.Field.bracket`](NetworkEnergy.lean#L451) | [L338](NETWORK.axioms.txt#L338) |
| 194 | [`Network.Field.equality`](NetworkEnergy.lean#L474) | [L339](NETWORK.axioms.txt#L339) |
| 195 | [`Network.Field.amount`](NetworkEnergy.lean#L479) | [L340](NETWORK.axioms.txt#L340) |
| 196 | [`Network.Field.static`](NetworkEnergy.lean#L483) ★ | [L341](NETWORK.axioms.txt#L341) |
| 197 | [`Network.Field.prediction`](NetworkEnergy.lean#L491) | [L342](NETWORK.axioms.txt#L342) |
| 198 | [`Network.Field.change`](NetworkEnergy.lean#L516) | [L343](NETWORK.axioms.txt#L343) |
| 199 | [`Network.Field.local_bound`](NetworkEnergy.lean#L530) | [L344](NETWORK.axioms.txt#L344) |
| 200 | [`Network.Field.integrated`](NetworkEnergy.lean#L553) ★ | [L345](NETWORK.axioms.txt#L345) |
| 201 | [`Network.Field.same_domain`](NetworkEnergy.lean#L566) ★ | [L346](NETWORK.axioms.txt#L346) |
| 202 | [`Network.Field.relative`](NetworkEnergy.lean#L574) | [L347](NETWORK.axioms.txt#L347) |
| 203 | [`Network.Field.comparison`](NetworkEnergy.lean#L591) | [L348](NETWORK.axioms.txt#L348) |
| 204 | [`Network.Field.finiteness`](NetworkEnergy.lean#L603) ★ | [L349](NETWORK.axioms.txt#L349) |

## CausalCylinder

§§ 42–47 · 钟速、光程和时延 · Lapse, flight and delay

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 205 | [`Cylinder.pos`](CausalCylinder.lean#L23) | [L352](NETWORK.axioms.txt#L352) |
| 206 | [`Cylinder.size`](CausalCylinder.lean#L25) | [L353](NETWORK.axioms.txt#L353) |
| 207 | [`Cylinder.square`](CausalCylinder.lean#L29) | [L354](NETWORK.axioms.txt#L354) |
| 208 | [`Cylinder.minimum`](CausalCylinder.lean#L31) | [L355](NETWORK.axioms.txt#L355) |
| 209 | [`Cylinder.derivative`](CausalCylinder.lean#L34) | [L356](NETWORK.axioms.txt#L356) |
| 210 | [`Cylinder.exposed`](CausalCylinder.lean#L43) | [L357](NETWORK.axioms.txt#L357) |
| 211 | [`Cylinder.reflected`](CausalCylinder.lean#L45) | [L358](NETWORK.axioms.txt#L358) |
| 212 | [`Cylinder.slope`](CausalCylinder.lean#L49) | [L359](NETWORK.axioms.txt#L359) |
| 213 | [`Cylinder.far`](CausalCylinder.lean#L65) | [L360](NETWORK.axioms.txt#L360) |
| 214 | [`Cylinder.captures`](CausalCylinder.lean#L69) ★ | [L361](NETWORK.axioms.txt#L361) |
| 215 | [`Cylinder.both`](CausalCylinder.lean#L71) | [L362](NETWORK.axioms.txt#L362) |
| 216 | [`Cylinder.gradients`](CausalCylinder.lean#L79) | [L363](NETWORK.axioms.txt#L363) |
| 217 | [`Cylinder.tensor`](CausalCylinder.lean#L94) ★ | [L364](NETWORK.axioms.txt#L364) |
| 218 | [`Cylinder.mass`](CausalCylinder.lean#L116) | [L365](NETWORK.axioms.txt#L365) |
| 219 | [`Cylinder.belongs`](CausalCylinder.lean#L121) | [L366](NETWORK.axioms.txt#L366) |
| 220 | [`Cylinder.priced`](CausalCylinder.lean#L134) | [L367](NETWORK.axioms.txt#L367) |
| 221 | [`Cylinder.covered`](CausalCylinder.lean#L148) | [L368](NETWORK.axioms.txt#L368) |
| 222 | [`Cylinder.lower_rate`](CausalCylinder.lean#L154) | [L369](NETWORK.axioms.txt#L369) |
| 223 | [`Cylinder.lower`](CausalCylinder.lean#L161) | [L370](NETWORK.axioms.txt#L370) |
| 224 | [`Cylinder.future`](CausalCylinder.lean#L164) | [L371](NETWORK.axioms.txt#L371) |
| 225 | [`Cylinder.redshift`](CausalCylinder.lean#L167) ★ | [L372](NETWORK.axioms.txt#L372) |
| 226 | [`Cylinder.step`](CausalCylinder.lean#L180) | [L373](NETWORK.axioms.txt#L373) |
| 227 | [`Cylinder.length`](CausalCylinder.lean#L186) ★ | [L374](NETWORK.axioms.txt#L374) |
| 228 | [`Cylinder.many`](CausalCylinder.lean#L198) | [L375](NETWORK.axioms.txt#L375) |
| 229 | [`Cylinder.apart`](CausalCylinder.lean#L203) | [L376](NETWORK.axioms.txt#L376) |
| 230 | [`Cylinder.period`](CausalCylinder.lean#L211) | [L377](NETWORK.axioms.txt#L377) |
| 231 | [`Cylinder.proper`](CausalCylinder.lean#L218) | [L378](NETWORK.axioms.txt#L378) |
| 232 | [`Cylinder.step_pos`](CausalCylinder.lean#L223) | [L379](NETWORK.axioms.txt#L379) |
| 233 | [`Cylinder.speed`](CausalCylinder.lean#L227) | [L380](NETWORK.axioms.txt#L380) |
| 234 | [`Cylinder.flight`](CausalCylinder.lean#L239) | [L381](NETWORK.axioms.txt#L381) |
| 235 | [`Cylinder.travel`](CausalCylinder.lean#L253) ★ | [L382](NETWORK.axioms.txt#L382) |
| 236 | [`Cylinder.vanishing`](CausalCylinder.lean#L258) ★ | [L383](NETWORK.axioms.txt#L383) |
| 237 | [`Cylinder.line`](CausalCylinder.lean#L273) | [L384](NETWORK.axioms.txt#L384) |
| 238 | [`Cylinder.infinite`](CausalCylinder.lean#L281) ★ | [L385](NETWORK.axioms.txt#L385) |

## LatticePair

§§ 48–49, 94 · 格点与两种供给态 · Lattice and paired preparations

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 239 | [`Lattice.single`](LatticePair.lean#L29) | [L388](NETWORK.axioms.txt#L388) |
| 240 | [`Lattice.more`](LatticePair.lean#L32) | [L389](NETWORK.axioms.txt#L389) |
| 241 | [`Lattice.finite_matrix`](LatticePair.lean#L38) | [L390](NETWORK.axioms.txt#L390) |
| 242 | [`Lattice.product_zero`](LatticePair.lean#L52) | [L391](NETWORK.axioms.txt#L391) |
| 243 | [`Lattice.disjoint`](LatticePair.lean#L57) | [L392](NETWORK.axioms.txt#L392) |
| 244 | [`Lattice.compatible`](LatticePair.lean#L70) | [L393](NETWORK.axioms.txt#L393) |
| 245 | [`Lattice.adj`](LatticePair.lean#L96) | [L394](NETWORK.axioms.txt#L394) |
| 246 | [`Lattice.hermitian`](LatticePair.lean#L98) | [L395](NETWORK.axioms.txt#L395) |
| 247 | [`Lattice.idempotent`](LatticePair.lean#L100) | [L396](NETWORK.axioms.txt#L396) |
| 248 | [`Lattice.length_sq`](LatticePair.lean#L111) | [L397](NETWORK.axioms.txt#L397) |
| 249 | [`Lattice.expansion`](LatticePair.lean#L115) | [L398](NETWORK.axioms.txt#L398) |
| 250 | [`Lattice.supported`](LatticePair.lean#L125) | [L399](NETWORK.axioms.txt#L399) |
| 251 | [`Lattice.inD`](LatticePair.lean#L134) | [L400](NETWORK.axioms.txt#L400) |
| 252 | [`Lattice.location`](LatticePair.lean#L141) | [L401](NETWORK.axioms.txt#L401) |
| 253 | [`Lattice.self`](LatticePair.lean#L143) | [L402](NETWORK.axioms.txt#L402) |
| 254 | [`Lattice.image`](LatticePair.lean#L148) | [L403](NETWORK.axioms.txt#L403) |
| 255 | [`Lattice.invol`](LatticePair.lean#L151) | [L404](NETWORK.axioms.txt#L404) |
| 256 | [`Lattice.sends`](LatticePair.lean#L160) | [L405](NETWORK.axioms.txt#L405) |
| 257 | [`Lattice.overlap`](LatticePair.lean#L166) | [L406](NETWORK.axioms.txt#L406) |
| 258 | [`Lattice.series`](LatticePair.lean#L182) | [L407](NETWORK.axioms.txt#L407) |
| 259 | [`Lattice.sample`](LatticePair.lean#L188) | [L408](NETWORK.axioms.txt#L408) |
| 260 | [`Lattice.first`](LatticePair.lean#L195) | [L409](NETWORK.axioms.txt#L409) |
| 261 | [`Lattice.values`](LatticePair.lean#L199) | [L410](NETWORK.axioms.txt#L410) |
| 262 | [`Lattice.exists_tail`](LatticePair.lean#L205) | [L411](NETWORK.axioms.txt#L411) |
| 263 | [`Lattice.no_mark`](LatticePair.lean#L216) | [L412](NETWORK.axioms.txt#L412) |
| 264 | [`Lattice.local_value`](LatticePair.lean#L219) | [L413](NETWORK.axioms.txt#L413) |
| 265 | [`Lattice.geometric`](LatticePair.lean#L223) | [L414](NETWORK.axioms.txt#L414) |
| 266 | [`Lattice.half_sq`](LatticePair.lean#L233) | [L415](NETWORK.axioms.txt#L415) |
| 267 | [`Lattice.fixed`](LatticePair.lean#L248) | [L416](NETWORK.axioms.txt#L416) |
| 268 | [`Lattice.funded`](LatticePair.lean#L260) | [L417](NETWORK.axioms.txt#L417) |
| 269 | [`Lattice.portion`](LatticePair.lean#L268) | [L418](NETWORK.axioms.txt#L418) |
| 270 | [`Lattice.local_column`](LatticePair.lean#L282) | [L419](NETWORK.axioms.txt#L419) |
| 271 | [`Lattice.tail_column`](LatticePair.lean#L285) | [L420](NETWORK.axioms.txt#L420) |
| 272 | [`Lattice.common`](LatticePair.lean#L293) | [L421](NETWORK.axioms.txt#L421) |
| 273 | [`Lattice.complete`](LatticePair.lean#L298) | [L422](NETWORK.axioms.txt#L422) |
| 274 | [`Lattice.projection`](LatticePair.lean#L303) | [L423](NETWORK.axioms.txt#L423) |
| 275 | [`Lattice.accessible`](LatticePair.lean#L315) ★ | [L424](NETWORK.axioms.txt#L424) |
| 276 | [`Lattice.received`](LatticePair.lean#L330) | [L425](NETWORK.axioms.txt#L425) |
| 277 | [`Lattice.marked`](LatticePair.lean#L337) | [L426](NETWORK.axioms.txt#L426) |
| 278 | [`Lattice.weight`](LatticePair.lean#L346) | [L427](NETWORK.axioms.txt#L427) |
| 279 | [`Lattice.index`](LatticePair.lean#L349) | [L428](NETWORK.axioms.txt#L428) |

## LatticePulse

§§ 46–51 · 同时接触与反射 · Concurrent contacts and reflections

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 280 | [`Lattice.projection_read`](LatticePulse.lean#L34) | [L431](NETWORK.axioms.txt#L431) |
| 281 | [`Lattice.projection_phase`](LatticePulse.lean#L38) | [L432](NETWORK.axioms.txt#L432) |
| 282 | [`Lattice.transmitted`](LatticePulse.lean#L46) | [L433](NETWORK.axioms.txt#L433) |
| 283 | [`Lattice.evaluate`](LatticePulse.lean#L55) | [L434](NETWORK.axioms.txt#L434) |
| 284 | [`Lattice.gap`](LatticePulse.lean#L74) | [L435](NETWORK.axioms.txt#L435) |
| 285 | [`Lattice.live`](LatticePulse.lean#L80) | [L436](NETWORK.axioms.txt#L436) |
| 286 | [`Lattice.binary_read`](LatticePulse.lean#L89) | [L437](NETWORK.axioms.txt#L437) |
| 287 | [`Lattice.duration_pos`](LatticePulse.lean#L124) | [L438](NETWORK.axioms.txt#L438) |
| 288 | [`Lattice.drive_pos`](LatticePulse.lean#L127) | [L439](NETWORK.axioms.txt#L439) |
| 289 | [`Lattice.drive_le`](LatticePulse.lean#L132) | [L440](NETWORK.axioms.txt#L440) |
| 290 | [`Lattice.count`](LatticePulse.lean#L140) | [L441](NETWORK.axioms.txt#L441) |
| 291 | [`Lattice.rest`](LatticePulse.lean#L147) | [L442](NETWORK.axioms.txt#L442) |
| 292 | [`Lattice.no_light`](LatticePulse.lean#L154) | [L443](NETWORK.axioms.txt#L443) |
| 293 | [`Lattice.normal`](LatticePulse.lean#L167) | [L444](NETWORK.axioms.txt#L444) |
| 294 | [`Lattice.frequency`](LatticePulse.lean#L203) | [L445](NETWORK.axioms.txt#L445) |
| 295 | [`Lattice.saturated`](LatticePulse.lean#L207) ★ | [L446](NETWORK.axioms.txt#L446) |
| 296 | [`Lattice.idle`](LatticePulse.lean#L221) | [L447](NETWORK.axioms.txt#L447) |
| 297 | [`Lattice.exact_angle`](LatticePulse.lean#L226) | [L448](NETWORK.axioms.txt#L448) |
| 298 | [`Lattice.gate`](LatticePulse.lean#L233) | [L449](NETWORK.axioms.txt#L449) |
| 299 | [`Lattice.moved`](LatticePulse.lean#L243) | [L450](NETWORK.axioms.txt#L450) |
| 300 | [`Lattice.reflected`](LatticePulse.lean#L261) | [L451](NETWORK.axioms.txt#L451) |
| 301 | [`Lattice.unchanged`](LatticePulse.lean#L269) | [L452](NETWORK.axioms.txt#L452) |

## CylinderArray

§§ 52–53 · 孤立阵列及读出 · Isolated array and readout

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 302 | [`Lattice.isolated`](CylinderArray.lean#L77) | [L455](NETWORK.axioms.txt#L455) |
| 303 | [`Lattice.parallel`](CylinderArray.lean#L80) ★ | [L456](NETWORK.axioms.txt#L456) |
| 304 | [`Lattice.redshift`](CylinderArray.lean#L87) | [L457](NETWORK.axioms.txt#L457) |
| 305 | [`Lattice.unbounded`](CylinderArray.lean#L97) ★ | [L458](NETWORK.axioms.txt#L458) |
| 306 | [`Lattice.run_fixed`](CylinderArray.lean#L109) | [L459](NETWORK.axioms.txt#L459) |
| 307 | [`Lattice.prepared`](CylinderArray.lean#L116) | [L460](NETWORK.axioms.txt#L460) |
| 308 | [`Lattice.continuous_read`](CylinderArray.lean#L126) | [L461](NETWORK.axioms.txt#L461) |
| 309 | [`Lattice.terminal`](CylinderArray.lean#L134) ★ | [L462](NETWORK.axioms.txt#L462) |
| 310 | [`Lattice.recovered`](CylinderArray.lean#L141) | [L463](NETWORK.axioms.txt#L463) |
| 311 | [`Lattice.resolved`](CylinderArray.lean#L165) | [L464](NETWORK.axioms.txt#L464) |
| 312 | [`Lattice.reference`](CylinderArray.lean#L173) | [L465](NETWORK.axioms.txt#L465) |
| 313 | [`Lattice.agreement`](CylinderArray.lean#L181) | [L466](NETWORK.axioms.txt#L466) |
| 314 | [`Lattice.direct`](CylinderArray.lean#L193) ★ | [L467](NETWORK.axioms.txt#L467) |

## FarNoise

§§ 54–55 · 远处站点的涨落 · Fluctuations at distant sites

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 315 | [`Lattice.unity`](FarNoise.lean#L37) | [L470](NETWORK.axioms.txt#L470) |
| 316 | [`Lattice.projector`](FarNoise.lean#L42) | [L471](NETWORK.axioms.txt#L471) |
| 317 | [`Lattice.resolved_load`](FarNoise.lean#L47) | [L472](NETWORK.axioms.txt#L472) |
| 318 | [`Lattice.dark_load`](FarNoise.lean#L52) | [L473](NETWORK.axioms.txt#L473) |
| 319 | [`Lattice.price_factor`](FarNoise.lean#L60) | [L474](NETWORK.axioms.txt#L474) |
| 320 | [`Lattice.centered`](FarNoise.lean#L67) | [L475](NETWORK.axioms.txt#L475) |
| 321 | [`Lattice.standby`](FarNoise.lean#L74) | [L476](NETWORK.axioms.txt#L476) |
| 322 | [`Lattice.algebra`](FarNoise.lean#L78) | [L477](NETWORK.axioms.txt#L477) |
| 323 | [`Lattice.price_def`](FarNoise.lean#L86) | [L478](NETWORK.axioms.txt#L478) |
| 324 | [`Lattice.variance`](FarNoise.lean#L92) | [L479](NETWORK.axioms.txt#L479) |
| 325 | [`Lattice.balance`](FarNoise.lean#L102) | [L480](NETWORK.axioms.txt#L480) |
| 326 | [`Lattice.off`](FarNoise.lean#L107) | [L481](NETWORK.axioms.txt#L481) |
| 327 | [`Lattice.flash`](FarNoise.lean#L116) | [L482](NETWORK.axioms.txt#L482) |
| 328 | [`Lattice.later`](FarNoise.lean#L123) | [L483](NETWORK.axioms.txt#L483) |
| 329 | [`Lattice.further`](FarNoise.lean#L126) | [L484](NETWORK.axioms.txt#L484) |
| 330 | [`Lattice.upper`](FarNoise.lean#L129) | [L485](NETWORK.axioms.txt#L485) |
| 331 | [`Lattice.intense`](FarNoise.lean#L140) | [L486](NETWORK.axioms.txt#L486) |
| 332 | [`Lattice.thinning`](FarNoise.lean#L150) | [L487](NETWORK.axioms.txt#L487) |
| 333 | [`Lattice.explosion`](FarNoise.lean#L169) | [L488](NETWORK.axioms.txt#L488) |
| 334 | [`Lattice.split`](FarNoise.lean#L198) | [L489](NETWORK.axioms.txt#L489) |
| 335 | [`Lattice.recorded`](FarNoise.lean#L204) | [L490](NETWORK.axioms.txt#L490) |
| 336 | [`Lattice.cost`](FarNoise.lean#L213) | [L491](NETWORK.axioms.txt#L491) |
| 337 | [`Lattice.readout`](FarNoise.lean#L221) | [L492](NETWORK.axioms.txt#L492) |
| 338 | [`Lattice.quiet`](FarNoise.lean#L227) | [L493](NETWORK.axioms.txt#L493) |
| 339 | [`Lattice.each_cell`](FarNoise.lean#L233) | [L494](NETWORK.axioms.txt#L494) |
| 340 | [`Lattice.flash_limit`](FarNoise.lean#L240) ★ | [L495](NETWORK.axioms.txt#L495) |
| 341 | [`Lattice.nonuniform`](FarNoise.lean#L254) ★ | [L496](NETWORK.axioms.txt#L496) |

## ClockMaterial

§§ 32–34 · 圆柱物质与曲率 · Cylindrical matter and curvature

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 342 | [`Material.positive`](ClockMaterial.lean#L26) | [L499](NETWORK.axioms.txt#L499) |
| 343 | [`Material.dominant`](ClockMaterial.lean#L28) | [L500](NETWORK.axioms.txt#L500) |
| 344 | [`Material.Sample.scale`](ClockMaterial.lean#L49) | [L501](NETWORK.axioms.txt#L501) |
| 345 | [`Material.Sample.variation`](ClockMaterial.lean#L53) | [L502](NETWORK.axioms.txt#L502) |
| 346 | [`Material.Sample.directions`](ClockMaterial.lean#L61) | [L503](NETWORK.axioms.txt#L503) |
| 347 | [`Material.Sample.tensor`](ClockMaterial.lean#L68) | [L504](NETWORK.axioms.txt#L504) |
| 348 | [`Material.Sample.readings`](ClockMaterial.lean#L72) ★ | [L505](NETWORK.axioms.txt#L505) |
| 349 | [`Material.curvature`](ClockMaterial.lean#L87) | [L506](NETWORK.axioms.txt#L506) |
| 350 | [`Material.reduction`](ClockMaterial.lean#L96) | [L507](NETWORK.axioms.txt#L507) |
| 351 | [`Material.Profile.chart`](ClockMaterial.lean#L122) | [L508](NETWORK.axioms.txt#L508) |
| 352 | [`Material.Profile.equivalent`](ClockMaterial.lean#L135) | [L509](NETWORK.axioms.txt#L509) |

## LapseBounds

§§ 35–39 · 增长率与比较 · Growth and comparison

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 353 | [`Material.compare`](LapseBounds.lean#L23) | [L512](NETWORK.axioms.txt#L512) |
| 354 | [`Material.step`](LapseBounds.lean#L42) | [L513](NETWORK.axioms.txt#L513) |
| 355 | [`Material.ceiling`](LapseBounds.lean#L50) | [L514](NETWORK.axioms.txt#L514) |
| 356 | [`Material.formula`](LapseBounds.lean#L60) | [L515](NETWORK.axioms.txt#L515) |
| 357 | [`Material.Profile.convex`](LapseBounds.lean#L69) | [L516](NETWORK.axioms.txt#L516) |
| 358 | [`Material.Profile.speeds`](LapseBounds.lean#L73) | [L517](NETWORK.axioms.txt#L517) |
| 359 | [`Material.Profile.out`](LapseBounds.lean#L78) | [L518](NETWORK.axioms.txt#L518) |
| 360 | [`Material.Profile.increase`](LapseBounds.lean#L81) | [L519](NETWORK.axioms.txt#L519) |
| 361 | [`Material.Profile.one`](LapseBounds.lean#L86) | [L520](NETWORK.axioms.txt#L520) |
| 362 | [`Material.Profile.weak`](LapseBounds.lean#L89) | [L521](NETWORK.axioms.txt#L521) |
| 363 | [`Material.Profile.strong`](LapseBounds.lean#L94) | [L522](NETWORK.axioms.txt#L522) |
| 364 | [`Material.factor_gt`](LapseBounds.lean#L104) | [L523](NETWORK.axioms.txt#L523) |
| 365 | [`Material.ruler_pos`](LapseBounds.lean#L108) | [L524](NETWORK.axioms.txt#L524) |
| 366 | [`Material.Profile.last`](LapseBounds.lean#L116) | [L525](NETWORK.axioms.txt#L525) |
| 367 | [`Material.Profile.linear`](LapseBounds.lean#L123) | [L526](NETWORK.axioms.txt#L526) |
| 368 | [`Material.Profile.logarithm`](LapseBounds.lean#L128) | [L527](NETWORK.axioms.txt#L527) |
| 369 | [`Material.Profile.slow`](LapseBounds.lean#L144) | [L528](NETWORK.axioms.txt#L528) |
| 370 | [`Material.Profile.moderate`](LapseBounds.lean#L158) | [L529](NETWORK.axioms.txt#L529) |
| 371 | [`Material.exponent_pos`](LapseBounds.lean#L180) | [L530](NETWORK.axioms.txt#L530) |
| 372 | [`Material.cost_gt`](LapseBounds.lean#L183) | [L531](NETWORK.axioms.txt#L531) |
| 373 | [`Material.Profile.attained`](LapseBounds.lean#L189) | [L532](NETWORK.axioms.txt#L532) |
| 374 | [`Material.Profile.at_least`](LapseBounds.lean#L200) | [L533](NETWORK.axioms.txt#L533) |
| 375 | [`Material.Profile.baseline`](LapseBounds.lean#L203) | [L534](NETWORK.axioms.txt#L534) |
| 376 | [`Material.Profile.boot`](LapseBounds.lean#L208) | [L535](NETWORK.axioms.txt#L535) |
| 377 | [`Material.Profile.accelerating`](LapseBounds.lean#L223) | [L536](NETWORK.axioms.txt#L536) |
| 378 | [`Material.Profile.steep`](LapseBounds.lean#L240) | [L537](NETWORK.axioms.txt#L537) |

## MaterialLaw

§§ 37–39 · 物理隔离的阈值 · Isolation threshold

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 379 | [`Material.distance_deriv`](MaterialLaw.lean#L23) | [L540](NETWORK.axioms.txt#L540) |
| 380 | [`Material.distant`](MaterialLaw.lean#L31) | [L541](NETWORK.axioms.txt#L541) |
| 381 | [`Material.Timeline.solve`](MaterialLaw.lean#L48) | [L542](NETWORK.axioms.txt#L542) |
| 382 | [`Material.Timeline.bounded`](MaterialLaw.lean#L59) | [L543](NETWORK.axioms.txt#L543) |
| 383 | [`Material.Timeline.gradient`](MaterialLaw.lean#L65) | [L544](NETWORK.axioms.txt#L544) |
| 384 | [`Material.Timeline.monotone`](MaterialLaw.lean#L73) | [L545](NETWORK.axioms.txt#L545) |
| 385 | [`Material.Timeline.length`](MaterialLaw.lean#L80) | [L546](NETWORK.axioms.txt#L546) |
| 386 | [`Material.Timeline.complete`](MaterialLaw.lean#L97) | [L547](NETWORK.axioms.txt#L547) |
| 387 | [`Material.stream_deriv`](MaterialLaw.lean#L113) | [L548](NETWORK.axioms.txt#L548) |
| 388 | [`Material.stream_pos`](MaterialLaw.lean#L122) | [L549](NETWORK.axioms.txt#L549) |
| 389 | [`Material.stream_limit`](MaterialLaw.lean#L125) ★ | [L550](NETWORK.axioms.txt#L550) |
| 390 | [`Material.Timeline.entry`](MaterialLaw.lean#L134) | [L551](NETWORK.axioms.txt#L551) |
| 391 | [`Material.Timeline.escape`](MaterialLaw.lean#L149) | [L552](NETWORK.axioms.txt#L552) |
| 392 | [`Material.Timeline.threshold`](MaterialLaw.lean#L156) ★ | [L553](NETWORK.axioms.txt#L553) |
| 393 | [`Material.Timeline.gravitational`](MaterialLaw.lean#L159) ★ | [L554](NETWORK.axioms.txt#L554) |

## ClockRouting

§§ 40–41 · 沿光锥传输 · Transmission along cones

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 394 | [`Material.Timeline.C_pos`](ClockRouting.lean#L28) | [L557](NETWORK.axioms.txt#L557) |
| 395 | [`Material.Timeline.envelope`](ClockRouting.lean#L31) | [L558](NETWORK.axioms.txt#L558) |
| 396 | [`Material.Timeline.rate`](ClockRouting.lean#L38) | [L559](NETWORK.axioms.txt#L559) |
| 397 | [`Material.Timeline.grows`](ClockRouting.lean#L42) | [L560](NETWORK.axioms.txt#L560) |
| 398 | [`Material.Timeline.strict`](ClockRouting.lean#L45) | [L561](NETWORK.axioms.txt#L561) |
| 399 | [`Material.Timeline.included`](ClockRouting.lean#L59) | [L562](NETWORK.axioms.txt#L562) |
| 400 | [`Material.Timeline.project`](ClockRouting.lean#L62) | [L563](NETWORK.axioms.txt#L563) |
| 401 | [`Material.Wiring.measured`](ClockRouting.lean#L109) | [L564](NETWORK.axioms.txt#L564) |
| 402 | [`Material.Wiring.cover`](ClockRouting.lean#L124) | [L565](NETWORK.axioms.txt#L565) |
| 403 | [`Material.Wiring.use`](ClockRouting.lean#L126) | [L566](NETWORK.axioms.txt#L566) |
| 404 | [`Material.ordered`](ClockRouting.lean#L174) | [L567](NETWORK.axioms.txt#L567) |
| 405 | [`Material.Installation.field`](ClockRouting.lean#L183) | [L568](NETWORK.axioms.txt#L568) |
| 406 | [`Material.Installation.mass`](ClockRouting.lean#L185) | [L569](NETWORK.axioms.txt#L569) |
| 407 | [`Material.Installation.positive`](ClockRouting.lean#L193) | [L570](NETWORK.axioms.txt#L570) |
| 408 | [`Material.Installation.estimate`](ClockRouting.lean#L198) | [L571](NETWORK.axioms.txt#L571) |
| 409 | [`Material.Installation.isolated`](ClockRouting.lean#L228) | [L572](NETWORK.axioms.txt#L572) |
| 410 | [`Material.Installation.strength`](ClockRouting.lean#L231) ★ | [L573](NETWORK.axioms.txt#L573) |
| 411 | [`Material.Installation.history`](ClockRouting.lean#L241) ★ | [L574](NETWORK.axioms.txt#L574) |

## PlaneFlow

§§ 35 · 平面流的延拓 · Continuation of a planar flow

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 412 | [`Material.Plane.limited`](PlaneFlow.lean#L31) | [L577](NETWORK.axioms.txt#L577) |
| 413 | [`Material.Plane.clipped`](PlaneFlow.lean#L36) | [L578](NETWORK.axioms.txt#L578) |
| 414 | [`Material.Plane.bound`](PlaneFlow.lean#L40) | [L579](NETWORK.axioms.txt#L579) |
| 415 | [`Material.Plane.same`](PlaneFlow.lean#L47) | [L580](NETWORK.axioms.txt#L580) |
| 416 | [`Material.Plane.smaller`](PlaneFlow.lean#L54) | [L581](NETWORK.axioms.txt#L581) |
| 417 | [`Material.Plane.localPath`](PlaneFlow.lean#L58) | [L582](NETWORK.axioms.txt#L582) |
| 418 | [`Material.Plane.growth`](PlaneFlow.lean#L76) | [L583](NETWORK.axioms.txt#L583) |
| 419 | [`Material.Plane.existsPath`](PlaneFlow.lean#L81) | [L584](NETWORK.axioms.txt#L584) |
| 420 | [`Material.Plane.stability`](PlaneFlow.lean#L107) | [L585](NETWORK.axioms.txt#L585) |
| 421 | [`Material.Plane.globalPath`](PlaneFlow.lean#L121) | [L586](NETWORK.axioms.txt#L586) |

## RadialFlow

§§ 35–36, 42–45 · 径向解与钟场 · Radial solution and lapse

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 422 | [`Material.Radial.derivative`](RadialFlow.lean#L26) | [L589](NETWORK.axioms.txt#L589) |
| 423 | [`Material.Radial.finite`](RadialFlow.lean#L33) | [L590](NETWORK.axioms.txt#L590) |
| 424 | [`Material.Radial.clip`](RadialFlow.lean#L45) | [L591](NETWORK.axioms.txt#L591) |
| 425 | [`Material.Radial.lipschitz`](RadialFlow.lean#L52) | [L592](NETWORK.axioms.txt#L592) |
| 426 | [`Material.Radial.positive`](RadialFlow.lean#L64) | [L593](NETWORK.axioms.txt#L593) |
| 427 | [`Material.Radial.solve`](RadialFlow.lean#L67) | [L594](NETWORK.axioms.txt#L594) |
| 428 | [`Material.Profile.equation`](RadialFlow.lean#L100) | [L595](NETWORK.axioms.txt#L595) |
| 429 | [`Material.Profile.comparison`](RadialFlow.lean#L107) | [L596](NETWORK.axioms.txt#L596) |
| 430 | [`Material.Profile.unique`](RadialFlow.lean#L116) | [L597](NETWORK.axioms.txt#L597) |
| 431 | [`Material.Timeline.exists_all`](RadialFlow.lean#L128) ★ | [L598](NETWORK.axioms.txt#L598) |
| 432 | [`Material.Timeline.continuous_clock`](RadialFlow.lean#L136) | [L599](NETWORK.axioms.txt#L599) |
| 433 | [`Material.admissible`](RadialFlow.lean#L152) | [L600](NETWORK.axioms.txt#L600) |
| 434 | [`Material.domain`](RadialFlow.lean#L179) ★ | [L601](NETWORK.axioms.txt#L601) |
| 435 | [`Material.average`](RadialFlow.lean#L188) | [L602](NETWORK.axioms.txt#L602) |
| 436 | [`Material.integrated`](RadialFlow.lean#L200) ★ | [L603](NETWORK.axioms.txt#L603) |
| 437 | [`Material.changing`](RadialFlow.lean#L206) ★ | [L604](NETWORK.axioms.txt#L604) |
| 438 | [`Material.invariant`](RadialFlow.lean#L225) ★ | [L605](NETWORK.axioms.txt#L605) |

## TubeExperiment

§§ 43, 46–53 · 管道与格点的耦合 · Coupling the tube and lattice

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 439 | [`Lattice.Tube.slope`](TubeExperiment.lean#L35) | [L608](NETWORK.axioms.txt#L608) |
| 440 | [`Lattice.Tube.law`](TubeExperiment.lean#L52) | [L609](NETWORK.axioms.txt#L609) |
| 441 | [`Lattice.Tube.dynamics`](TubeExperiment.lean#L56) | [L610](NETWORK.axioms.txt#L610) |
| 442 | [`Lattice.Tube.mean_lapse`](TubeExperiment.lean#L78) | [L611](NETWORK.axioms.txt#L611) |
| 443 | [`Lattice.Tube.passage`](TubeExperiment.lean#L84) | [L612](NETWORK.axioms.txt#L612) |
| 444 | [`Lattice.Tube.current`](TubeExperiment.lean#L103) | [L613](NETWORK.axioms.txt#L613) |
| 445 | [`Lattice.Tube.epoch`](TubeExperiment.lean#L111) | [L614](NETWORK.axioms.txt#L614) |
| 446 | [`Lattice.Tube.terminal`](TubeExperiment.lean#L114) ★ | [L615](NETWORK.axioms.txt#L615) |
| 447 | [`Lattice.Tube.distributed`](TubeExperiment.lean#L125) | [L616](NETWORK.axioms.txt#L616) |
| 448 | [`Lattice.Tube.coupled`](TubeExperiment.lean#L129) | [L617](NETWORK.axioms.txt#L617) |
| 449 | [`Lattice.Tube.threshold`](TubeExperiment.lean#L165) | [L618](NETWORK.axioms.txt#L618) |
| 450 | [`Lattice.Tube.closed`](TubeExperiment.lean#L169) | [L619](NETWORK.axioms.txt#L619) |
| 451 | [`Lattice.Tube.same_scan`](TubeExperiment.lean#L172) | [L620](NETWORK.axioms.txt#L620) |
| 452 | [`Lattice.Tube.recovery`](TubeExperiment.lean#L175) ★ | [L621](NETWORK.axioms.txt#L621) |
| 453 | [`Lattice.Tube.combined`](TubeExperiment.lean#L191) ★ | [L622](NETWORK.axioms.txt#L622) |
| 454 | [`Material.Timeline.constant`](TubeExperiment.lean#L220) | [L623](NETWORK.axioms.txt#L623) |
| 455 | [`Material.Timeline.actual`](TubeExperiment.lean#L225) ★ | [L624](NETWORK.axioms.txt#L624) |
| 456 | [`Material.Timeline.count`](TubeExperiment.lean#L234) | [L625](NETWORK.axioms.txt#L625) |
| 457 | [`Material.Timeline.finite`](TubeExperiment.lean#L239) ★ | [L626](NETWORK.axioms.txt#L626) |
| 458 | [`Material.Timeline.distant`](TubeExperiment.lean#L246) | [L627](NETWORK.axioms.txt#L627) |
| 459 | [`Material.Timeline.any_scan`](TubeExperiment.lean#L251) ★ | [L628](NETWORK.axioms.txt#L628) |

## ForceStandard

§§ 98–101 · 力针响应的分类 · Classification of balances

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 460 | [`Force.Needle.along`](ForceStandard.lean#L51) | [L631](NETWORK.axioms.txt#L631) |
| 461 | [`Force.Needle.slope`](ForceStandard.lean#L78) | [L632](NETWORK.axioms.txt#L632) |
| 462 | [`Force.Needle.offset`](ForceStandard.lean#L92) | [L633](NETWORK.axioms.txt#L633) |
| 463 | [`Force.Needle.origin`](ForceStandard.lean#L101) | [L634](NETWORK.axioms.txt#L634) |
| 464 | [`Force.Needle.nonnegative`](ForceStandard.lean#L112) | [L635](NETWORK.axioms.txt#L635) |
| 465 | [`Force.Needle.law`](ForceStandard.lean#L116) | [L636](NETWORK.axioms.txt#L636) |
| 466 | [`Force.positive`](ForceStandard.lean#L125) | [L637](NETWORK.axioms.txt#L637) |
| 467 | [`Force.alignment`](ForceStandard.lean#L133) | [L638](NETWORK.axioms.txt#L638) |
| 468 | [`Force.Needle.vector`](ForceStandard.lean#L149) | [L639](NETWORK.axioms.txt#L639) |
| 469 | [`Force.Needle.identifies`](ForceStandard.lean#L155) | [L640](NETWORK.axioms.txt#L640) |
| 470 | [`Force.Standard.unit_shear`](ForceStandard.lean#L178) | [L641](NETWORK.axioms.txt#L641) |
| 471 | [`Force.Standard.ratio`](ForceStandard.lean#L181) | [L642](NETWORK.axioms.txt#L642) |
| 472 | [`Force.Standard.fixed`](ForceStandard.lean#L187) | [L643](NETWORK.axioms.txt#L643) |
| 473 | [`Force.Standard.static`](ForceStandard.lean#L214) | [L644](NETWORK.axioms.txt#L644) |
| 474 | [`Force.Standard.test`](ForceStandard.lean#L219) | [L645](NETWORK.axioms.txt#L645) |
| 475 | [`Force.Standard.calibration`](ForceStandard.lean#L256) | [L646](NETWORK.axioms.txt#L646) |

## StrokeWork

§§ 102–105 · 虚功和空载基准 · Virtual work and zero

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 476 | [`Force.Stroke.continuous`](StrokeWork.lean#L48) | [L649](NETWORK.axioms.txt#L649) |
| 477 | [`Force.Stroke.away`](StrokeWork.lean#L54) | [L650](NETWORK.axioms.txt#L650) |
| 478 | [`Force.Stroke.relation`](StrokeWork.lean#L58) | [L651](NETWORK.axioms.txt#L651) |
| 479 | [`Force.Stroke.derivative`](StrokeWork.lean#L64) | [L652](NETWORK.axioms.txt#L652) |
| 480 | [`Force.Stroke.regular`](StrokeWork.lean#L75) | [L653](NETWORK.axioms.txt#L653) |
| 481 | [`Force.Stroke.speed`](StrokeWork.lean#L83) | [L654](NETWORK.axioms.txt#L654) |
| 482 | [`Force.Stroke.integrable`](StrokeWork.lean#L98) | [L655](NETWORK.axioms.txt#L655) |
| 483 | [`Force.Stroke.difference`](StrokeWork.lean#L105) | [L656](NETWORK.axioms.txt#L656) |
| 484 | [`Force.Stroke.independent`](StrokeWork.lean#L109) ★ | [L657](NETWORK.axioms.txt#L657) |
| 485 | [`Force.Needle.absolute`](StrokeWork.lean#L151) ★ | [L658](NETWORK.axioms.txt#L658) |
| 486 | [`Force.Needle.unique`](StrokeWork.lean#L170) | [L659](NETWORK.axioms.txt#L659) |
| 487 | [`Force.Needle.positive_work`](StrokeWork.lean#L173) ★ | [L660](NETWORK.axioms.txt#L660) |
| 488 | [`Force.Needle.anisotropic`](StrokeWork.lean#L179) | [L661](NETWORK.axioms.txt#L661) |
| 489 | [`Force.Needle.same_unit`](StrokeWork.lean#L187) ★ | [L662](NETWORK.axioms.txt#L662) |
| 490 | [`Force.Needle.reference_matters`](StrokeWork.lean#L193) ★ | [L663](NETWORK.axioms.txt#L663) |

## ForceReading

§§ 105–108 · 端点项、探针与误差 · Endpoints, probe and error

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 491 | [`Force.Assay.unchanged`](ForceReading.lean#L40) | [L666](NETWORK.axioms.txt#L666) |
| 492 | [`Force.Assay.work`](ForceReading.lean#L43) ★ | [L667](NETWORK.axioms.txt#L667) |
| 493 | [`Force.Assay.measured`](ForceReading.lean#L46) ★ | [L668](NETWORK.axioms.txt#L668) |
| 494 | [`Force.Qubit.pure`](ForceReading.lean#L66) | [L669](NETWORK.axioms.txt#L669) |
| 495 | [`Force.Qubit.axes`](ForceReading.lean#L73) | [L670](NETWORK.axioms.txt#L670) |
| 496 | [`Force.Qubit.observed`](ForceReading.lean#L85) | [L671](NETWORK.axioms.txt#L671) |
| 497 | [`Force.Qubit.calibrates`](ForceReading.lean#L91) ★ | [L672](NETWORK.axioms.txt#L672) |
| 498 | [`Force.Trial.certified`](ForceReading.lean#L117) | [L673](NETWORK.axioms.txt#L673) |
| 499 | [`Force.Trial.exact`](ForceReading.lean#L134) ★ | [L674](NETWORK.axioms.txt#L674) |
| 500 | [`Force.range`](ForceReading.lean#L142) | [L675](NETWORK.axioms.txt#L675) |
| 501 | [`Force.forecast`](ForceReading.lean#L157) ★ | [L676](NETWORK.axioms.txt#L676) |

## FieldWork

§§ 109–112, 119–124 · 方向测量及总量 · Directional measurement and total

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 502 | [`Force.Optics.sum`](FieldWork.lean#L39) | [L679](NETWORK.axioms.txt#L679) |
| 503 | [`Force.Optics.scalar`](FieldWork.lean#L41) | [L680](NETWORK.axioms.txt#L680) |
| 504 | [`Force.Optics.angular`](FieldWork.lean#L52) | [L681](NETWORK.axioms.txt#L681) |
| 505 | [`Force.Optics.mean`](FieldWork.lean#L55) | [L682](NETWORK.axioms.txt#L682) |
| 506 | [`Force.Optics.rest`](FieldWork.lean#L59) | [L683](NETWORK.axioms.txt#L683) |
| 507 | [`Force.Optics.read`](FieldWork.lean#L63) | [L684](NETWORK.axioms.txt#L684) |
| 508 | [`Force.Plate.value`](FieldWork.lean#L84) | [L685](NETWORK.axioms.txt#L685) |
| 509 | [`Force.Plate.unique`](FieldWork.lean#L95) ★ | [L686](NETWORK.axioms.txt#L686) |
| 510 | [`Force.Plate.packet`](FieldWork.lean#L103) | [L687](NETWORK.axioms.txt#L687) |
| 511 | [`Force.Plate.static`](FieldWork.lean#L107) ★ | [L688](NETWORK.axioms.txt#L688) |
| 512 | [`Force.Plate.convergence`](FieldWork.lean#L115) ★ | [L689](NETWORK.axioms.txt#L689) |
| 513 | [`Force.Plate.instrument`](FieldWork.lean#L132) ★ | [L690](NETWORK.axioms.txt#L690) |

## DirectionalWork

§§ 115–118 · 三轴做功区间 · Three-axis work interval

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 514 | [`Force.Dynamic.value`](DirectionalWork.lean#L36) | [L693](NETWORK.axioms.txt#L693) |
| 515 | [`Force.Dynamic.unique`](DirectionalWork.lean#L46) ★ | [L694](NETWORK.axioms.txt#L694) |
| 516 | [`Force.Dynamic.relation`](DirectionalWork.lean#L51) | [L695](NETWORK.axioms.txt#L695) |
| 517 | [`Force.Dynamic.meter`](DirectionalWork.lean#L70) | [L696](NETWORK.axioms.txt#L696) |
| 518 | [`Force.Dynamic.prediction`](DirectionalWork.lean#L80) | [L697](NETWORK.axioms.txt#L697) |
| 519 | [`Force.Dynamic.drift`](DirectionalWork.lean#L102) | [L698](NETWORK.axioms.txt#L698) |
| 520 | [`Force.Dynamic.interval`](DirectionalWork.lean#L116) ★ | [L699](NETWORK.axioms.txt#L699) |
| 521 | [`Force.Dynamic.calibrated`](DirectionalWork.lean#L138) ★ | [L700](NETWORK.axioms.txt#L700) |

## StrainClosure

§§ 14–17, 51 · 反向形变的阈值 · Strain threshold

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 522 | [`Elastic.Edge.zero_mean`](StrainClosure.lean#L30) | [L703](NETWORK.axioms.txt#L703) |
| 523 | [`Elastic.Edge.values`](StrainClosure.lean#L37) | [L704](NETWORK.axioms.txt#L704) |
| 524 | [`Elastic.Edge.sharp`](StrainClosure.lean#L45) | [L705](NETWORK.axioms.txt#L705) |
| 525 | [`Elastic.Edge.necessary`](StrainClosure.lean#L57) ★ | [L706](NETWORK.axioms.txt#L706) |
| 526 | [`Elastic.Edge.failure`](StrainClosure.lean#L67) ★ | [L707](NETWORK.axioms.txt#L707) |
| 527 | [`Elastic.matched`](StrainClosure.lean#L87) | [L708](NETWORK.axioms.txt#L708) |
| 528 | [`Elastic.readback`](StrainClosure.lean#L105) ★ | [L709](NETWORK.axioms.txt#L709) |
| 529 | [`Elastic.pressure`](StrainClosure.lean#L117) | [L710](NETWORK.axioms.txt#L710) |
| 530 | [`Elastic.installed`](StrainClosure.lean#L124) | [L711](NETWORK.axioms.txt#L711) |
| 531 | [`Lattice.response`](StrainClosure.lean#L147) | [L712](NETWORK.axioms.txt#L712) |
| 532 | [`Lattice.small`](StrainClosure.lean#L167) | [L713](NETWORK.axioms.txt#L713) |
| 533 | [`Lattice.sonic`](StrainClosure.lean#L173) | [L714](NETWORK.axioms.txt#L714) |
| 534 | [`Lattice.full`](StrainClosure.lean#L187) | [L715](NETWORK.axioms.txt#L715) |

## StressField

§§ 33–36 · 应力与闭合条件 · Stress and closure

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 535 | [`Elastic.Response.general`](StressField.lean#L27) | [L718](NETWORK.axioms.txt#L718) |
| 536 | [`Elastic.Response.equal`](StressField.lean#L54) | [L719](NETWORK.axioms.txt#L719) |
| 537 | [`Elastic.Response.difference`](StressField.lean#L60) | [L720](NETWORK.axioms.txt#L720) |
| 538 | [`Elastic.Response.balance`](StressField.lean#L65) | [L721](NETWORK.axioms.txt#L721) |
| 539 | [`Elastic.Response.equivalence`](StressField.lean#L74) | [L722](NETWORK.axioms.txt#L722) |
| 540 | [`Elastic.Response.test`](StressField.lean#L86) | [L723](NETWORK.axioms.txt#L723) |
| 541 | [`Elastic.Medium.coupled`](StressField.lean#L113) | [L724](NETWORK.axioms.txt#L724) |
| 542 | [`Elastic.Medium.fitted`](StressField.lean#L116) | [L725](NETWORK.axioms.txt#L725) |
| 543 | [`Elastic.Medium.physical`](StressField.lean#L120) | [L726](NETWORK.axioms.txt#L726) |
| 544 | [`Elastic.Medium.realizes`](StressField.lean#L127) | [L727](NETWORK.axioms.txt#L727) |
| 545 | [`Elastic.Medium.control`](StressField.lean#L134) ★ | [L728](NETWORK.axioms.txt#L728) |
| 546 | [`Elastic.Medium.threshold`](StressField.lean#L139) | [L729](NETWORK.axioms.txt#L729) |

## Unmarked

§§ 41, 51 · 不使用分辨度的强度界 · Strength without resolution

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 547 | [`Elastic.Machine.law`](Unmarked.lean#L53) ★ | [L732](NETWORK.axioms.txt#L732) |
| 548 | [`Elastic.Machine.balance`](Unmarked.lean#L55) ★ | [L733](NETWORK.axioms.txt#L733) |
| 549 | [`Elastic.Machine.bound`](Unmarked.lean#L61) | [L734](NETWORK.axioms.txt#L734) |
| 550 | [`Elastic.Machine.exponent`](Unmarked.lean#L101) | [L735](NETWORK.axioms.txt#L735) |
| 551 | [`Elastic.Machine.isolated`](Unmarked.lean#L105) | [L736](NETWORK.axioms.txt#L736) |
| 552 | [`Elastic.Machine.strength`](Unmarked.lean#L108) ★ | [L737](NETWORK.axioms.txt#L737) |
| 553 | [`Elastic.Machine.history`](Unmarked.lean#L118) ★ | [L738](NETWORK.axioms.txt#L738) |
| 554 | [`Elastic.Machine.past`](Unmarked.lean#L125) ★ | [L739](NETWORK.axioms.txt#L739) |
| 555 | [`Elastic.Machine.strength_at`](Unmarked.lean#L131) ★ | [L740](NETWORK.axioms.txt#L740) |
| 556 | [`Elastic.Machine.read`](Unmarked.lean#L154) | [L741](NETWORK.axioms.txt#L741) |
| 557 | [`Elastic.Machine.source`](Unmarked.lean#L158) ★ | [L742](NETWORK.axioms.txt#L742) |

## SealedSystem

§§ 51–53 · 传播与实验复原 · Propagation and recovery

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 558 | [`Lattice.Tube.secure`](SealedSystem.lean#L72) | [L745](NETWORK.axioms.txt#L745) |
| 559 | [`Lattice.Tube.agreement`](SealedSystem.lean#L75) | [L746](NETWORK.axioms.txt#L746) |
| 560 | [`Lattice.Tube.restoration`](SealedSystem.lean#L78) ★ | [L747](NETWORK.axioms.txt#L747) |
| 561 | [`Lattice.Tube.signal`](SealedSystem.lean#L102) | [L748](NETWORK.axioms.txt#L748) |
| 562 | [`Lattice.Tube.calibration`](SealedSystem.lean#L107) | [L749](NETWORK.axioms.txt#L749) |
| 563 | [`Lattice.Tube.instrument`](SealedSystem.lean#L115) ★ | [L750](NETWORK.axioms.txt#L750) |

## MovingTube

§§ 56–58 · 平移的引力管道 · Translating cylinder

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 564 | [`Moving.mark`](MovingTube.lean#L33) | [L753](NETWORK.axioms.txt#L753) |
| 565 | [`Moving.mark_pos`](MovingTube.lean#L41) | [L754](NETWORK.axioms.txt#L754) |
| 566 | [`Moving.id_peak`](MovingTube.lean#L43) | [L755](NETWORK.axioms.txt#L755) |
| 567 | [`Moving.Path.derivs`](MovingTube.lean#L58) | [L756](NETWORK.axioms.txt#L756) |
| 568 | [`Moving.Path.metric`](MovingTube.lean#L72) ★ | [L757](NETWORK.axioms.txt#L757) |
| 569 | [`Moving.Path.causal`](MovingTube.lean#L82) | [L758](NETWORK.axioms.txt#L758) |
| 570 | [`Moving.Path.clock`](MovingTube.lean#L93) | [L759](NETWORK.axioms.txt#L759) |
| 571 | [`Moving.Path.diminishes`](MovingTube.lean#L104) | [L760](NETWORK.axioms.txt#L760) |
| 572 | [`Moving.Path.upper`](MovingTube.lean#L122) | [L761](NETWORK.axioms.txt#L761) |
| 573 | [`Moving.Path.segment`](MovingTube.lean#L137) | [L762](NETWORK.axioms.txt#L762) |
| 574 | [`Moving.Path.confined`](MovingTube.lean#L165) | [L763](NETWORK.axioms.txt#L763) |
| 575 | [`Moving.Path.closed`](MovingTube.lean#L172) ★ | [L764](NETWORK.axioms.txt#L764) |
| 576 | [`Moving.Matter.input`](MovingTube.lean#L207) | [L765](NETWORK.axioms.txt#L765) |
| 577 | [`Moving.Matter.test`](MovingTube.lean#L216) | [L766](NETWORK.axioms.txt#L766) |
| 578 | [`Moving.Matter.coupled`](MovingTube.lean#L226) ★ | [L767](NETWORK.axioms.txt#L767) |

## SmoothLoss

§§ 58, 62–65 · 光滑历史汇合 · Smooth merger

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 579 | [`Moving.Path.spatial`](SmoothLoss.lean#L35) | [L770](NETWORK.axioms.txt#L770) |
| 580 | [`Moving.Path.inverse`](SmoothLoss.lean#L42) | [L771](NETWORK.axioms.txt#L771) |
| 581 | [`Moving.Path.invariant`](SmoothLoss.lean#L46) | [L772](NETWORK.axioms.txt#L772) |
| 582 | [`Moving.Path.local_read`](SmoothLoss.lean#L64) | [L773](NETWORK.axioms.txt#L773) |
| 583 | [`Moving.Path.read`](SmoothLoss.lean#L70) | [L774](NETWORK.axioms.txt#L774) |
| 584 | [`Moving.Path.witness`](SmoothLoss.lean#L74) | [L775](NETWORK.axioms.txt#L775) |
| 585 | [`Moving.rate`](SmoothLoss.lean#L82) | [L776](NETWORK.axioms.txt#L776) |
| 586 | [`Moving.modest`](SmoothLoss.lean#L86) | [L777](NETWORK.axioms.txt#L777) |
| 587 | [`Moving.smooth`](SmoothLoss.lean#L118) | [L778](NETWORK.axioms.txt#L778) |
| 588 | [`Moving.end_match`](SmoothLoss.lean#L122) | [L779](NETWORK.axioms.txt#L779) |
| 589 | [`Moving.flow`](SmoothLoss.lean#L125) | [L780](NETWORK.axioms.txt#L780) |
| 590 | [`Moving.late`](SmoothLoss.lean#L131) | [L781](NETWORK.axioms.txt#L781) |
| 591 | [`Moving.germ`](SmoothLoss.lean#L141) ★ | [L782](NETWORK.axioms.txt#L782) |
| 592 | [`Moving.early`](SmoothLoss.lean#L145) | [L783](NETWORK.axioms.txt#L783) |
| 593 | [`Moving.geometric`](SmoothLoss.lean#L155) ★ | [L784](NETWORK.axioms.txt#L784) |
| 594 | [`Moving.loss`](SmoothLoss.lean#L165) ★ | [L785](NETWORK.axioms.txt#L785) |
| 595 | [`Moving.regularity`](SmoothLoss.lean#L174) ★ | [L786](NETWORK.axioms.txt#L786) |
| 596 | [`Moving.smooth_pair`](SmoothLoss.lean#L189) ★ | [L787](NETWORK.axioms.txt#L787) |

## HarmonicServo

§§ 66–71 · 干涉与反馈 · Interferometric feedback

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 597 | [`Moving.Port.phase`](HarmonicServo.lean#L34) | [L790](NETWORK.axioms.txt#L790) |
| 598 | [`Moving.Drive.light`](HarmonicServo.lean#L54) | [L791](NETWORK.axioms.txt#L791) |
| 599 | [`Moving.Drive.shift`](HarmonicServo.lean#L59) | [L792](NETWORK.axioms.txt#L792) |
| 600 | [`Moving.Drive.small`](HarmonicServo.lean#L74) | [L793](NETWORK.axioms.txt#L793) |
| 601 | [`Moving.Drive.bound`](HarmonicServo.lean#L80) | [L794](NETWORK.axioms.txt#L794) |
| 602 | [`Moving.Drive.equation`](HarmonicServo.lean#L90) | [L795](NETWORK.axioms.txt#L795) |
| 603 | [`Moving.Drive.compare`](HarmonicServo.lean#L99) | [L796](NETWORK.axioms.txt#L796) |
| 604 | [`Moving.Drive.diff`](HarmonicServo.lean#L112) | [L797](NETWORK.axioms.txt#L797) |
| 605 | [`Moving.Drive.later`](HarmonicServo.lean#L117) | [L798](NETWORK.axioms.txt#L798) |
| 606 | [`Moving.Drive.same`](HarmonicServo.lean#L136) | [L799](NETWORK.axioms.txt#L799) |
| 607 | [`Moving.Drive.past`](HarmonicServo.lean#L149) ★ | [L800](NETWORK.axioms.txt#L800) |
| 608 | [`Moving.Pair.output`](HarmonicServo.lean#L164) | [L801](NETWORK.axioms.txt#L801) |
| 609 | [`Moving.Pair.control`](HarmonicServo.lean#L178) | [L802](NETWORK.axioms.txt#L802) |
| 610 | [`Moving.Pair.follows`](HarmonicServo.lean#L189) | [L803](NETWORK.axioms.txt#L803) |
| 611 | [`Moving.Pair.parallel`](HarmonicServo.lean#L195) | [L804](NETWORK.axioms.txt#L804) |
| 612 | [`Moving.Pair.distinct`](HarmonicServo.lean#L198) | [L805](NETWORK.axioms.txt#L805) |
| 613 | [`Moving.Pair.visible`](HarmonicServo.lean#L201) | [L806](NETWORK.axioms.txt#L806) |

## LineField

§§ 57–60 · 整线场的还原 · Recovering the line field

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 614 | [`Moving.transverse`](LineField.lean#L23) | [L809](NETWORK.axioms.txt#L809) |
| 615 | [`Moving.constant`](LineField.lean#L28) | [L810](NETWORK.axioms.txt#L810) |
| 616 | [`Moving.Meridian.positive`](LineField.lean#L42) | [L811](NETWORK.axioms.txt#L811) |
| 617 | [`Moving.Meridian.resting`](LineField.lean#L44) | [L812](NETWORK.axioms.txt#L812) |
| 618 | [`Moving.Meridian.integral`](LineField.lean#L48) | [L813](NETWORK.axioms.txt#L813) |
| 619 | [`Moving.Meridian.momentum`](LineField.lean#L59) | [L814](NETWORK.axioms.txt#L814) |
| 620 | [`Moving.Meridian.explicit`](LineField.lean#L70) | [L815](NETWORK.axioms.txt#L815) |
| 621 | [`Moving.Meridian.shape`](LineField.lean#L83) | [L816](NETWORK.axioms.txt#L816) |
| 622 | [`Moving.LineField.positive`](LineField.lean#L115) | [L817](NETWORK.axioms.txt#L817) |
| 623 | [`Moving.LineField.read`](LineField.lean#L117) | [L818](NETWORK.axioms.txt#L818) |
| 624 | [`Moving.LineField.control`](LineField.lean#L129) ★ | [L819](NETWORK.axioms.txt#L819) |
| 625 | [`Moving.LineField.time_deriv`](LineField.lean#L149) | [L820](NETWORK.axioms.txt#L820) |
| 626 | [`Moving.LineField.lapse`](LineField.lean#L153) | [L821](NETWORK.axioms.txt#L821) |
| 627 | [`Moving.LineField.count`](LineField.lean#L155) | [L822](NETWORK.axioms.txt#L822) |
| 628 | [`Moving.LineField.grad`](LineField.lean#L160) | [L823](NETWORK.axioms.txt#L823) |
| 629 | [`Moving.LineField.local_phase`](LineField.lean#L167) ★ | [L824](NETWORK.axioms.txt#L824) |

## Carriers

§§ 59–61, 68–69 · 载流、因果性与历史 · Current, causality and history

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 630 | [`Moving.Carriers.trace`](Carriers.lean#L31) | [L827](NETWORK.axioms.txt#L827) |
| 631 | [`Moving.Carriers.parallel`](Carriers.lean#L37) | [L828](NETWORK.axioms.txt#L828) |
| 632 | [`Moving.Carriers.outside`](Carriers.lean#L49) | [L829](NETWORK.axioms.txt#L829) |
| 633 | [`Moving.Carriers.transport_far`](Carriers.lean#L71) | [L830](NETWORK.axioms.txt#L830) |
| 634 | [`Moving.Carriers.velocity`](Carriers.lean#L78) | [L831](NETWORK.axioms.txt#L831) |
| 635 | [`Moving.Carriers.speed`](Carriers.lean#L88) ★ | [L832](NETWORK.axioms.txt#L832) |
| 636 | [`Moving.Carriers.identifies`](Carriers.lean#L98) | [L833](NETWORK.axioms.txt#L833) |
| 637 | [`Moving.Carriers.same`](Carriers.lean#L107) | [L834](NETWORK.axioms.txt#L834) |
| 638 | [`Moving.Carriers.no_entry`](Carriers.lean#L112) ★ | [L835](NETWORK.axioms.txt#L835) |
| 639 | [`Moving.Carriers.ends`](Carriers.lean#L117) ★ | [L836](NETWORK.axioms.txt#L836) |
| 640 | [`Moving.Carriers.sensitivity`](Carriers.lean#L124) ★ | [L837](NETWORK.axioms.txt#L837) |
| 641 | [`Moving.Carriers.all_times`](Carriers.lean#L130) ★ | [L838](NETWORK.axioms.txt#L838) |

## DriftingArray

§§ 72–73 · 平移阵列 · Moving array

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 642 | [`Moving.Rods.scale_pos`](DriftingArray.lean#L41) | [L841](NETWORK.axioms.txt#L841) |
| 643 | [`Moving.Rods.monotone`](DriftingArray.lean#L43) | [L842](NETWORK.axioms.txt#L842) |
| 644 | [`Moving.Rods.delay`](DriftingArray.lean#L53) | [L843](NETWORK.axioms.txt#L843) |
| 645 | [`Moving.Rods.proper`](DriftingArray.lean#L70) | [L844](NETWORK.axioms.txt#L844) |
| 646 | [`Moving.Rods.secure`](DriftingArray.lean#L96) | [L845](NETWORK.axioms.txt#L845) |
| 647 | [`Moving.Rig.mass`](DriftingArray.lean#L130) | [L846](NETWORK.axioms.txt#L846) |
| 648 | [`Moving.Rig.act`](DriftingArray.lean#L138) ★ | [L847](NETWORK.axioms.txt#L847) |
| 649 | [`Moving.Rig.positive`](DriftingArray.lean#L147) | [L848](NETWORK.axioms.txt#L848) |
| 650 | [`Moving.Rig.estimate`](DriftingArray.lean#L155) | [L849](NETWORK.axioms.txt#L849) |
| 651 | [`Moving.Rig.isolated`](DriftingArray.lean#L200) | [L850](NETWORK.axioms.txt#L850) |
| 652 | [`Moving.Rig.strength`](DriftingArray.lean#L203) | [L851](NETWORK.axioms.txt#L851) |
| 653 | [`Moving.Rig.history`](DriftingArray.lean#L213) ★ | [L852](NETWORK.axioms.txt#L852) |

## HybridHistory

§§ 74–78 · 联合历史与可逆性 · Joint histories and reversibility

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 654 | [`Moving.Hybrid.sum`](HybridHistory.lean#L43) | [L855](NETWORK.axioms.txt#L855) |
| 655 | [`Moving.Hybrid.Family.reads`](HybridHistory.lean#L67) | [L856](NETWORK.axioms.txt#L856) |
| 656 | [`Moving.Hybrid.Family.runs`](HybridHistory.lean#L71) | [L857](NETWORK.axioms.txt#L857) |
| 657 | [`Moving.Hybrid.Family.unique`](HybridHistory.lean#L74) ★ | [L858](NETWORK.axioms.txt#L858) |
| 658 | [`Moving.Hybrid.Family.value`](HybridHistory.lean#L87) | [L859](NETWORK.axioms.txt#L859) |
| 659 | [`Moving.Hybrid.Family.track`](HybridHistory.lean#L89) | [L860](NETWORK.axioms.txt#L860) |
| 660 | [`Moving.Hybrid.Family.estimates`](HybridHistory.lean#L93) ★ | [L861](NETWORK.axioms.txt#L861) |
| 661 | [`Moving.Hybrid.Family.operation`](HybridHistory.lean#L112) | [L862](NETWORK.axioms.txt#L862) |
| 662 | [`Moving.Hybrid.Family.inversion`](HybridHistory.lean#L118) | [L863](NETWORK.axioms.txt#L863) |
| 663 | [`Moving.Hybrid.Family.limit`](HybridHistory.lean#L129) ★ | [L864](NETWORK.axioms.txt#L864) |
| 664 | [`Moving.Hybrid.Family.determines`](HybridHistory.lean#L141) ★ | [L865](NETWORK.axioms.txt#L865) |
| 665 | [`Moving.Hybrid.Family.conservation`](HybridHistory.lean#L149) ★ | [L866](NETWORK.axioms.txt#L866) |

## MirrorSignal

§§ 79–80 · 镜像通道 · Mirror channel

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 666 | [`Moving.Hybrid.eval`](MirrorSignal.lean#L31) ★ | [L869](NETWORK.axioms.txt#L869) |
| 667 | [`Moving.Hybrid.win`](MirrorSignal.lean#L53) | [L870](NETWORK.axioms.txt#L870) |
| 668 | [`Moving.Hybrid.full`](MirrorSignal.lean#L61) | [L871](NETWORK.axioms.txt#L871) |
| 669 | [`Moving.Hybrid.free`](MirrorSignal.lean#L69) | [L872](NETWORK.axioms.txt#L872) |
| 670 | [`Moving.Hybrid.linked`](MirrorSignal.lean#L80) | [L873](NETWORK.axioms.txt#L873) |
| 671 | [`Moving.Hybrid.equal`](MirrorSignal.lean#L99) | [L874](NETWORK.axioms.txt#L874) |
| 672 | [`Moving.Hybrid.hidden`](MirrorSignal.lean#L106) | [L875](NETWORK.axioms.txt#L875) |
| 673 | [`Moving.Hybrid.separate`](MirrorSignal.lean#L114) | [L876](NETWORK.axioms.txt#L876) |
| 674 | [`Moving.Hybrid.Family.at_output`](MirrorSignal.lean#L129) | [L877](NETWORK.axioms.txt#L877) |
| 675 | [`Moving.Hybrid.Family.exchange`](MirrorSignal.lean#L143) ★ | [L878](NETWORK.axioms.txt#L878) |

## PhaseField

§§ 81–82 · 几何与固有时长 · Geometric duration

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 676 | [`Moving.Instrument.stamp`](PhaseField.lean#L39) | [L881](NETWORK.axioms.txt#L881) |
| 677 | [`Moving.Instrument.bound`](PhaseField.lean#L41) | [L882](NETWORK.axioms.txt#L882) |
| 678 | [`Moving.Instrument.assay`](PhaseField.lean#L55) | [L883](NETWORK.axioms.txt#L883) |
| 679 | [`Moving.Instrument.realize`](PhaseField.lean#L93) | [L884](NETWORK.axioms.txt#L884) |
| 680 | [`Moving.Instrument.agree`](PhaseField.lean#L99) | [L885](NETWORK.axioms.txt#L885) |
| 681 | [`Moving.Instrument.actual`](PhaseField.lean#L116) | [L886](NETWORK.axioms.txt#L886) |

## TwoHistories

§§ 82–83 · 两段历史的操作 · Operation on two histories

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 682 | [`Moving.Instrument.passage`](TwoHistories.lean#L54) | [L889](NETWORK.axioms.txt#L889) |
| 683 | [`Moving.Instrument.frequency`](TwoHistories.lean#L84) | [L890](NETWORK.axioms.txt#L890) |
| 684 | [`Moving.Instrument.rests`](TwoHistories.lean#L87) | [L891](NETWORK.axioms.txt#L891) |
| 685 | [`Moving.Instrument.closed`](TwoHistories.lean#L119) | [L892](NETWORK.axioms.txt#L892) |
| 686 | [`Moving.Instrument.local_test`](TwoHistories.lean#L121) | [L893](NETWORK.axioms.txt#L893) |
| 687 | [`Moving.Instrument.first`](TwoHistories.lean#L137) | [L894](NETWORK.axioms.txt#L894) |
| 688 | [`Moving.Instrument.last`](TwoHistories.lean#L138) ★ | [L895](NETWORK.axioms.txt#L895) |
| 689 | [`Moving.Instrument.switch`](TwoHistories.lean#L140) ★ | [L896](NETWORK.axioms.txt#L896) |

## SelfConsistent

§§ 84 · 供给自洽性 · Supply consistency

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 690 | [`Moving.Instrument.magnitude`](SelfConsistent.lean#L37) | [L899](NETWORK.axioms.txt#L899) |
| 691 | [`Moving.Instrument.eigen`](SelfConsistent.lean#L42) | [L900](NETWORK.axioms.txt#L900) |
| 692 | [`Moving.Instrument.held`](SelfConsistent.lean#L49) | [L901](NETWORK.axioms.txt#L901) |
| 693 | [`Moving.Instrument.same`](SelfConsistent.lean#L61) | [L902](NETWORK.axioms.txt#L902) |
| 694 | [`Moving.Instrument.finite`](SelfConsistent.lean#L74) | [L903](NETWORK.axioms.txt#L903) |
| 695 | [`Moving.Instrument.complete`](SelfConsistent.lean#L84) ★ | [L904](NETWORK.axioms.txt#L904) |
| 696 | [`Moving.Instrument.distinct`](SelfConsistent.lean#L93) | [L905](NETWORK.axioms.txt#L905) |
| 697 | [`Moving.Instrument.clocks`](SelfConsistent.lean#L106) ★ | [L906](NETWORK.axioms.txt#L906) |

## JointMirror

§§ 2–5, 78–80, 85 · 称序联合评分 · Joint gain

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 698 | [`Moving.Hybrid.symmetric`](JointMirror.lean#L38) | [L909](NETWORK.axioms.txt#L909) |
| 699 | [`Moving.Hybrid.gain`](JointMirror.lean#L47) | [L910](NETWORK.axioms.txt#L910) |
| 700 | [`Moving.Hybrid.contraction`](JointMirror.lean#L56) | [L911](NETWORK.axioms.txt#L911) |
| 701 | [`Moving.Hybrid.amount`](JointMirror.lean#L77) ★ | [L912](NETWORK.axioms.txt#L912) |
| 702 | [`Moving.Hybrid.split`](JointMirror.lean#L81) ★ | [L913](NETWORK.axioms.txt#L913) |
| 703 | [`Moving.Hybrid.fibre`](JointMirror.lean#L91) | [L914](NETWORK.axioms.txt#L914) |
| 704 | [`Moving.Hybrid.distinct`](JointMirror.lean#L106) | [L915](NETWORK.axioms.txt#L915) |
| 705 | [`Moving.Hybrid.Family.weighted`](JointMirror.lean#L114) | [L916](NETWORK.axioms.txt#L916) |
| 706 | [`Moving.Hybrid.Family.nn`](JointMirror.lean#L126) | [L917](NETWORK.axioms.txt#L917) |
| 707 | [`Moving.Hybrid.Family.measured`](JointMirror.lean#L129) ★ | [L918](NETWORK.axioms.txt#L918) |

## HybridEnergy

§§ 89, 92, 115, 120–122 · 从末端到含引力的做功 · Terminal to gravitational work

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 708 | [`Moving.Hybrid.Meter.counts`](HybridEnergy.lean#L71) ★ | [L921](NETWORK.axioms.txt#L921) |
| 709 | [`Moving.Hybrid.Meter.two`](HybridEnergy.lean#L76) | [L922](NETWORK.axioms.txt#L922) |
| 710 | [`Moving.Hybrid.Meter.matched`](HybridEnergy.lean#L79) ★ | [L923](NETWORK.axioms.txt#L923) |
| 711 | [`Moving.Hybrid.Meter.error`](HybridEnergy.lean#L85) ★ | [L924](NETWORK.axioms.txt#L924) |
| 712 | [`Moving.Hybrid.Meter.relation`](HybridEnergy.lean#L96) ★ | [L925](NETWORK.axioms.txt#L925) |
| 713 | [`Moving.Hybrid.Meter.actual`](HybridEnergy.lean#L107) ★ | [L926](NETWORK.axioms.txt#L926) |
| 714 | [`Moving.Hybrid.Meter.rigid`](HybridEnergy.lean#L124) ★ | [L927](NETWORK.axioms.txt#L927) |
| 715 | [`Moving.Hybrid.Survey.values`](HybridEnergy.lean#L149) | [L928](NETWORK.axioms.txt#L928) |
| 716 | [`Moving.Hybrid.Survey.static`](HybridEnergy.lean#L153) ★ | [L929](NETWORK.axioms.txt#L929) |
| 717 | [`Moving.Hybrid.Survey.motion`](HybridEnergy.lean#L160) ★ | [L930](NETWORK.axioms.txt#L930) |

## HybridTest

§§ 95–96 · 同标签与跨标签实验 · Within and across labels

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 718 | [`Moving.Instrument.ready`](HybridTest.lean#L53) | [L933](NETWORK.axioms.txt#L933) |
| 719 | [`Moving.Instrument.setting`](HybridTest.lean#L56) | [L934](NETWORK.axioms.txt#L934) |
| 720 | [`Moving.Instrument.same_label`](HybridTest.lean#L65) | [L935](NETWORK.axioms.txt#L935) |
| 721 | [`Moving.Instrument.signal`](HybridTest.lean#L72) | [L936](NETWORK.axioms.txt#L936) |
| 722 | [`Moving.Instrument.compare`](HybridTest.lean#L94) | [L937](NETWORK.axioms.txt#L937) |
| 723 | [`Moving.Instrument.limits`](HybridTest.lean#L102) ★ | [L938](NETWORK.axioms.txt#L938) |
| 724 | [`Moving.Instrument.response`](HybridTest.lean#L114) | [L939](NETWORK.axioms.txt#L939) |
| 725 | [`Moving.Instrument.excess`](HybridTest.lean#L120) ★ | [L940](NETWORK.axioms.txt#L940) |

## HybridWork

§§ 125 · 圆柱积分和体积 · Cylinder integral and volume

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 726 | [`Moving.Reading.spread_value`](HybridWork.lean#L31) | [L943](NETWORK.axioms.txt#L943) |
| 727 | [`Moving.Reading.physical`](HybridWork.lean#L35) | [L944](NETWORK.axioms.txt#L944) |
| 728 | [`Moving.Reading.absolute`](HybridWork.lean#L54) | [L945](NETWORK.axioms.txt#L945) |
| 729 | [`Moving.Reading.positive`](HybridWork.lean#L73) | [L946](NETWORK.axioms.txt#L946) |
| 730 | [`Moving.Reading.convergence`](HybridWork.lean#L80) | [L947](NETWORK.axioms.txt#L947) |
| 731 | [`Moving.Reading.unbounded`](HybridWork.lean#L90) | [L948](NETWORK.axioms.txt#L948) |
| 732 | [`Moving.Reading.static`](HybridWork.lean#L94) ★ | [L949](NETWORK.axioms.txt#L949) |
| 733 | [`Moving.Reading.scan`](HybridWork.lean#L99) ★ | [L950](NETWORK.axioms.txt#L950) |
| 734 | [`Moving.Instrument.density`](HybridWork.lean#L140) | [L951](NETWORK.axioms.txt#L951) |
| 735 | [`Moving.Instrument.forecast`](HybridWork.lean#L146) | [L952](NETWORK.axioms.txt#L952) |
| 736 | [`Moving.Instrument.conclusion`](HybridWork.lean#L152) ★ | [L953](NETWORK.axioms.txt#L953) |

## FiniteClock

§§ 126 · 有限钟粒子数 · Finite clock count

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 737 | [`Moving.Population.derivative`](FiniteClock.lean#L29) | [L956](NETWORK.axioms.txt#L956) |
| 738 | [`Moving.Population.finite`](FiniteClock.lean#L36) | [L957](NETWORK.axioms.txt#L957) |
| 739 | [`Moving.Population.top`](FiniteClock.lean#L46) | [L958](NETWORK.axioms.txt#L958) |
| 740 | [`Moving.Population.bot`](FiniteClock.lean#L57) | [L959](NETWORK.axioms.txt#L959) |
| 741 | [`Moving.Population.exact_count`](FiniteClock.lean#L61) | [L960](NETWORK.axioms.txt#L960) |
| 742 | [`Moving.Population.conserved`](FiniteClock.lean#L69) | [L961](NETWORK.axioms.txt#L961) |
| 743 | [`Moving.Population.calibrated`](FiniteClock.lean#L73) ★ | [L962](NETWORK.axioms.txt#L962) |
| 744 | [`Moving.Population.no_upper`](FiniteClock.lean#L81) | [L963](NETWORK.axioms.txt#L963) |
| 745 | [`Moving.Population.coexist`](FiniteClock.lean#L94) ★ | [L964](NETWORK.axioms.txt#L964) |
