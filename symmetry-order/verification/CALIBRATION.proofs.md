# 参考钟、空间极限与引力能量 · Lean theorem index

[完整运行记录 · Full run](CALIBRATION.txt) · [核验程序 · Checker](check_calibration.py) · [内核重放 · Replay](CalibrationAudit.lean) · [精确算例 · Exact cases](calibration_cases.py)

命名空间为 `SymmetryOrder.Controller`。每一行依次链接到定理声明和公理依赖报告。星号标注依赖图核查的 97 个根结论。章节号对应第 5.5 版中英文补论。为方便按行查看，公理记录原样摘取完整输出中重放开始以前的所有行，行号一致。

Each row links the declaration in `SymmetryOrder.Controller` to its axiom report. A star marks one of 97 audited roots. Sections refer to the two parallel editions of the 5.5 supplement. For line browsing the axiom excerpt reproduces every line before replay, keeping the line numbers of the full log.

## 导航 · Guide

| Lean | 章节 · Sections | 主要内容 · Focus | 定理 · Results |
|---|---|---|---:|
| [PhaseChord](#phasechord) | 4–7 | 半弦演化与不相交 · Half chords and nonintersection | 11 |
| [ChordDetector](#chorddetector) | 8–11 | 归一化对比度 · Normalized contrast | 14 |
| [ReferenceMotion](#referencemotion) | 10–13 | 参考钟与场 · Reference clocks and fields | 10 |
| [ClosingClocks](#closingclocks) | 14–16 | 对比度和分辨率 · Contrast and resolution | 12 |
| [WeightedMarker](#weightedmarker) | 20–21 | 量子标记的两支 · Two marked quantum states | 8 |
| [ClockCode](#clockcode) | 21–24 | 编码和源反演 · Encoding and source inversion | 10 |
| [DoublingTest](#doublingtest) | 39–42 | 方向倍增检验 · Doubling test | 9 |
| [ClockTerminal](#clockterminal) | 24–26 | 末端读数与源传递 · Terminal readings and transfer | 4 |
| [SectionWork](#sectionwork) | 46–47 | 曲率矩阵与行程 · Curvature matrix and stroke | 8 |
| [ClockEnergy](#clockenergy) | 48–50 | 预报与差分 · Prediction and change | 8 |
| [ClockRulers](#clockrulers) | 52–56 | 方向标尺与静态单元 · Rulers and static cells | 6 |
| [ClockBulk](#clockbulk) | 57–60 | 总量与可积性 · Totals and integrability | 8 |
| [BulkLaw](#bulklaw) | 26, 49, 59 | 场判据与全空间预报 · Field test and global prediction | 5 |
| [VirtualPressure](#virtualpressure) | 61–62 | 虚拟压缩 · Virtual compression | 7 |
| [PowerFlow](#powerflow) | 68 | 固有时动力学 · Proper time dynamics | 13 |
| [RoundCell](#roundcell) | 63–64 | 各向同性与法向约束 · Isotropy and normal constraint | 8 |
| [ClosedStandards](#closedstandards) | 65–66 | 三球面和三环面 · Three-sphere and three-torus | 8 |
| [ExpansionWork](#expansionwork) | 64, 69 | 功率与场方程 · Power and field equations | 7 |
| [ExpansionSigns](#expansionsigns) | 70–71 | 相同数据与三种符号 · Equal data and three signs | 8 |
| [DetectorTails](#detectortails) | 28–30 | 探测器与尾重 · Detectors and tail weights | 9 |
| [DetectorTest](#detectortest) | 29–31 | 紧性的充要判据 · Tightness criterion | 4 |
| [CausalScan](#causalscan) | 32–34 | 传播预算与覆盖 · Propagation budget and coverage | 5 |
| [ClockScanner](#clockscanner) | 27, 35–36 | 阵列积分 · Array averages | 10 |
| [PhysicalReception](#physicalreception) | 36–37 | 实际接收与误差 · Reception and error | 5 |
| [GraphClock](#graphclock) | 81–82 | 全局同步图面 · Global clock graphs | 12 |
| [ProductGravity](#productgravity) | 83–84 | 直积几何与应力 · Product geometry and stress | 6 |
| [GraphStrain](#graphstrain) | 84 | 法向弯曲与余子式 · Bending and cofactors | 7 |
| [GraphLength](#graphlength) | 85 | 周长界 · Circumference bounds | 10 |
| [LeafTotals](#leaftotals) | 86–88 | 切片障碍与参考方向 · Slice obstruction and reference | 8 |
| [BiaxialMetric](#biaxialmetric) | 72 | 双轴度规与钟速 · Biaxial metric and lapse | 12 |
| [BiaxialBand](#biaxialband) | 73–74 | 材料与压力界 · Material and pressure bound | 9 |
| [BiaxialField](#biaxialfield) | 75 | 截面与场方程 · Sections and field equations | 9 |
| [BiaxialWork](#biaxialwork) | 76–78 | 双轴做功与导数 · Biaxial work and derivative | 9 |
| [BiaxialSigns](#biaxialsigns) | 77–80 | 方向反例与抵消 · Directional example and cancellation | 6 |
| [DoubleQubit](#doublequbit) | 43–44 | 双探针倍增实验 · Two pilot measurements | 7 |
| [CalibratedWork](#calibratedwork) | 45, 49, 56 | 探针、端点与校准 · Pilot and endpoints | 5 |
| [FrameTensor](#frametensor) | 67, 69, 75 | 十六个张量分量 · Sixteen tensor components | 8 |
| [ProductConnection](#productconnection) | 83–86 | 从球对称联络到叶 · From spherical connection to leaves | 4 |
| [TensorReading](#tensorreading) | 65, 76–80 | 含引力的总量与反例 · Gravitational totals and obstruction | 4 |
| **合计 · Total** | | | **313** |

## PhaseChord

§§ 4–7 · 半弦演化与不相交 · Half chords and nonintersection

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 1 | [`Calibration.local_slope`](PhaseChord.lean#L24) | [L201](CALIBRATION.axioms.txt#L201) |
| 2 | [`Calibration.small`](PhaseChord.lean#L26) | [L202](CALIBRATION.axioms.txt#L202) |
| 3 | [`Calibration.rate_bound`](PhaseChord.lean#L34) | [L203](CALIBRATION.axioms.txt#L203) |
| 4 | [`Calibration.harmonic`](PhaseChord.lean#L38) | [L204](CALIBRATION.axioms.txt#L204) |
| 5 | [`Calibration.identity`](PhaseChord.lean#L51) | [L205](CALIBRATION.axioms.txt#L205) |
| 6 | [`Calibration.change`](PhaseChord.lean#L70) | [L206](CALIBRATION.axioms.txt#L206) |
| 7 | [`Calibration.bound`](PhaseChord.lean#L80) | [L207](CALIBRATION.axioms.txt#L207) |
| 8 | [`Calibration.persistent`](PhaseChord.lean#L109) ★ | [L208](CALIBRATION.axioms.txt#L208) |
| 9 | [`Calibration.ordered`](PhaseChord.lean#L117) | [L209](CALIBRATION.axioms.txt#L209) |
| 10 | [`Calibration.turns`](PhaseChord.lean#L135) | [L210](CALIBRATION.axioms.txt#L210) |
| 11 | [`Calibration.nearby`](PhaseChord.lean#L142) ★ | [L211](CALIBRATION.axioms.txt#L211) |

## ChordDetector

§§ 8–11 · 归一化对比度 · Normalized contrast

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 12 | [`Calibration.antisymmetry`](ChordDetector.lean#L21) ★ | [L214](CALIBRATION.axioms.txt#L214) |
| 13 | [`Calibration.square`](ChordDetector.lean#L24) | [L215](CALIBRATION.axioms.txt#L215) |
| 14 | [`Calibration.Reference.area`](ChordDetector.lean#L51) | [L216](CALIBRATION.axioms.txt#L216) |
| 15 | [`Calibration.Reference.positive`](ChordDetector.lean#L57) | [L217](CALIBRATION.axioms.txt#L217) |
| 16 | [`Calibration.Reference.live`](ChordDetector.lean#L70) | [L218](CALIBRATION.axioms.txt#L218) |
| 17 | [`Calibration.Reference.unit`](ChordDetector.lean#L72) | [L219](CALIBRATION.axioms.txt#L219) |
| 18 | [`Calibration.Reference.counts`](ChordDetector.lean#L79) | [L220](CALIBRATION.axioms.txt#L220) |
| 19 | [`Calibration.Reference.zero`](ChordDetector.lean#L84) | [L221](CALIBRATION.axioms.txt#L221) |
| 20 | [`Calibration.Reference.spin`](ChordDetector.lean#L99) | [L222](CALIBRATION.axioms.txt#L222) |
| 21 | [`Calibration.Reference.range`](ChordDetector.lean#L117) | [L223](CALIBRATION.axioms.txt#L223) |
| 22 | [`Calibration.Reference.symmetry`](ChordDetector.lean#L124) ★ | [L224](CALIBRATION.axioms.txt#L224) |
| 23 | [`Calibration.Reference.separates`](ChordDetector.lean#L130) ★ | [L225](CALIBRATION.axioms.txt#L225) |
| 24 | [`Calibration.Reference.detects`](ChordDetector.lean#L145) | [L226](CALIBRATION.axioms.txt#L226) |
| 25 | [`Calibration.Reference.stable`](ChordDetector.lean#L149) ★ | [L227](CALIBRATION.axioms.txt#L227) |

## ReferenceMotion

§§ 10–13 · 参考钟与场 · Reference clocks and fields

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 26 | [`Calibration.normalized`](ReferenceMotion.lean#L23) | [L230](CALIBRATION.axioms.txt#L230) |
| 27 | [`Calibration.Standards.first_arm`](ReferenceMotion.lean#L64) | [L231](CALIBRATION.axioms.txt#L231) |
| 28 | [`Calibration.Standards.second_arm`](ReferenceMotion.lean#L71) | [L232](CALIBRATION.axioms.txt#L232) |
| 29 | [`Calibration.Standards.outputs`](ReferenceMotion.lean#L78) | [L233](CALIBRATION.axioms.txt#L233) |
| 30 | [`Calibration.Standards.conserved`](ReferenceMotion.lean#L92) ★ | [L234](CALIBRATION.axioms.txt#L234) |
| 31 | [`Calibration.Standards.equal`](ReferenceMotion.lean#L104) | [L235](CALIBRATION.axioms.txt#L235) |
| 32 | [`Calibration.Standards.detectable`](ReferenceMotion.lean#L109) | [L236](CALIBRATION.axioms.txt#L236) |
| 33 | [`Calibration.Standards.local_comparison`](ReferenceMotion.lean#L122) | [L237](CALIBRATION.axioms.txt#L237) |
| 34 | [`Calibration.Standards.entire`](ReferenceMotion.lean#L127) ★ | [L238](CALIBRATION.axioms.txt#L238) |
| 35 | [`Calibration.Standards.physical`](ReferenceMotion.lean#L132) ★ | [L239](CALIBRATION.axioms.txt#L239) |

## ClosingClocks

§§ 14–16 · 对比度和分辨率 · Contrast and resolution

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 36 | [`Calibration.Closing.read`](ClosingClocks.lean#L25) | [L242](CALIBRATION.axioms.txt#L242) |
| 37 | [`Calibration.Closing.speed`](ClosingClocks.lean#L38) | [L243](CALIBRATION.axioms.txt#L243) |
| 38 | [`Calibration.Closing.rest`](ClosingClocks.lean#L50) | [L244](CALIBRATION.axioms.txt#L244) |
| 39 | [`Calibration.Closing.flow`](ClosingClocks.lean#L58) | [L245](CALIBRATION.axioms.txt#L245) |
| 40 | [`Calibration.Closing.operates`](ClosingClocks.lean#L75) | [L246](CALIBRATION.axioms.txt#L246) |
| 41 | [`Calibration.Closing.initial`](ClosingClocks.lean#L78) | [L247](CALIBRATION.axioms.txt#L247) |
| 42 | [`Calibration.Closing.separate`](ClosingClocks.lean#L81) | [L248](CALIBRATION.axioms.txt#L248) |
| 43 | [`Calibration.Closing.approaching`](ClosingClocks.lean#L87) | [L249](CALIBRATION.axioms.txt#L249) |
| 44 | [`Calibration.Closing.closer`](ClosingClocks.lean#L95) | [L250](CALIBRATION.axioms.txt#L250) |
| 45 | [`Calibration.Closing.obstruction`](ClosingClocks.lean#L100) ★ | [L251](CALIBRATION.axioms.txt#L251) |
| 46 | [`Calibration.Closing.comparison`](ClosingClocks.lean#L127) | [L252](CALIBRATION.axioms.txt#L252) |
| 47 | [`Calibration.Closing.instability`](ClosingClocks.lean#L137) ★ | [L253](CALIBRATION.axioms.txt#L253) |

## WeightedMarker

§§ 20–21 · 量子标记的两支 · Two marked quantum states

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 48 | [`Calibration.PairSource.common`](WeightedMarker.lean#L47) | [L256](CALIBRATION.axioms.txt#L256) |
| 49 | [`Calibration.PairSource.marked`](WeightedMarker.lean#L55) | [L257](CALIBRATION.axioms.txt#L257) |
| 50 | [`Calibration.PairSource.weight`](WeightedMarker.lean#L64) | [L258](CALIBRATION.axioms.txt#L258) |
| 51 | [`Calibration.PairSource.column`](WeightedMarker.lean#L67) | [L259](CALIBRATION.axioms.txt#L259) |
| 52 | [`Calibration.PairSource.accessible`](WeightedMarker.lean#L72) ★ | [L260](CALIBRATION.axioms.txt#L260) |
| 53 | [`Calibration.PairSource.information`](WeightedMarker.lean#L82) | [L261](CALIBRATION.axioms.txt#L261) |
| 54 | [`Calibration.PairSource.fraction`](WeightedMarker.lean#L86) | [L262](CALIBRATION.axioms.txt#L262) |
| 55 | [`Calibration.PairSource.normal`](WeightedMarker.lean#L90) | [L263](CALIBRATION.axioms.txt#L263) |

## ClockCode

§§ 21–24 · 编码和源反演 · Encoding and source inversion

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 56 | [`Calibration.fraction`](ClockCode.lean#L32) | [L266](CALIBRATION.axioms.txt#L266) |
| 57 | [`Calibration.modulus`](ClockCode.lean#L38) ★ | [L267](CALIBRATION.axioms.txt#L267) |
| 58 | [`Calibration.nonnegative`](ClockCode.lean#L49) | [L268](CALIBRATION.axioms.txt#L268) |
| 59 | [`Calibration.Trial.range`](ClockCode.lean#L66) | [L269](CALIBRATION.axioms.txt#L269) |
| 60 | [`Calibration.Trial.observed`](ClockCode.lean#L77) | [L270](CALIBRATION.axioms.txt#L270) |
| 61 | [`Calibration.Trial.identifies`](ClockCode.lean#L83) ★ | [L271](CALIBRATION.axioms.txt#L271) |
| 62 | [`Calibration.Trial.conserved`](ClockCode.lean#L96) ★ | [L272](CALIBRATION.axioms.txt#L272) |
| 63 | [`Calibration.Trial.load`](ClockCode.lean#L101) | [L273](CALIBRATION.axioms.txt#L273) |
| 64 | [`Calibration.Trial.transfer`](ClockCode.lean#L106) ★ | [L274](CALIBRATION.axioms.txt#L274) |
| 65 | [`Calibration.Trial.same_spectrum`](ClockCode.lean#L112) ★ | [L275](CALIBRATION.axioms.txt#L275) |

## DoublingTest

§§ 39–42 · 方向倍增检验 · Doubling test

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 66 | [`Calibration.Scale.measured`](DoublingTest.lean#L33) | [L278](CALIBRATION.axioms.txt#L278) |
| 67 | [`Calibration.Scale.offset`](DoublingTest.lean#L44) | [L279](CALIBRATION.axioms.txt#L279) |
| 68 | [`Calibration.Scale.selects`](DoublingTest.lean#L48) | [L280](CALIBRATION.axioms.txt#L280) |
| 69 | [`Calibration.Scale.all_scales`](DoublingTest.lean#L52) ★ | [L281](CALIBRATION.axioms.txt#L281) |
| 70 | [`Calibration.Scale.absolute`](DoublingTest.lean#L60) ★ | [L282](CALIBRATION.axioms.txt#L282) |
| 71 | [`Calibration.Scale.unique`](DoublingTest.lean#L65) ★ | [L283](CALIBRATION.axioms.txt#L283) |
| 72 | [`Calibration.Scale.uniform`](DoublingTest.lean#L71) | [L284](CALIBRATION.axioms.txt#L284) |
| 73 | [`Calibration.Scale.possible`](DoublingTest.lean#L91) | [L285](CALIBRATION.axioms.txt#L285) |
| 74 | [`Calibration.Scale.independent`](DoublingTest.lean#L95) | [L286](CALIBRATION.axioms.txt#L286) |

## ClockTerminal

§§ 24–26 · 末端读数与源传递 · Terminal readings and transfer

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 75 | [`Calibration.Trial.receives`](ClockTerminal.lean#L32) | [L289](CALIBRATION.axioms.txt#L289) |
| 76 | [`Calibration.Trial.intact`](ClockTerminal.lean#L42) ★ | [L290](CALIBRATION.axioms.txt#L290) |
| 77 | [`Calibration.Trial.factors`](ClockTerminal.lean#L46) | [L291](CALIBRATION.axioms.txt#L291) |
| 78 | [`Calibration.Trial.spatial`](ClockTerminal.lean#L68) ★ | [L292](CALIBRATION.axioms.txt#L292) |

## SectionWork

§§ 46–47 · 曲率矩阵与行程 · Curvature matrix and stroke

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 79 | [`Calibration.Patch.positive`](SectionWork.lean#L38) | [L295](CALIBRATION.axioms.txt#L295) |
| 80 | [`Calibration.Patch.scaling`](SectionWork.lean#L46) | [L296](CALIBRATION.axioms.txt#L296) |
| 81 | [`Calibration.Patch.value`](SectionWork.lean#L55) | [L297](CALIBRATION.axioms.txt#L297) |
| 82 | [`Calibration.Patch.unique`](SectionWork.lean#L63) | [L298](CALIBRATION.axioms.txt#L298) |
| 83 | [`Calibration.Patch.dominates`](SectionWork.lean#L66) | [L299](CALIBRATION.axioms.txt#L299) |
| 84 | [`Calibration.Patch.square`](SectionWork.lean#L70) | [L300](CALIBRATION.axioms.txt#L300) |
| 85 | [`Calibration.Patch.silent`](SectionWork.lean#L73) ★ | [L301](CALIBRATION.axioms.txt#L301) |
| 86 | [`Calibration.Patch.drift`](SectionWork.lean#L89) | [L302](CALIBRATION.axioms.txt#L302) |

## ClockEnergy

§§ 48–50 · 预报与差分 · Prediction and change

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 87 | [`Calibration.Trial.signal`](ClockEnergy.lean#L44) | [L305](CALIBRATION.axioms.txt#L305) |
| 88 | [`Calibration.Trial.spectroscopy`](ClockEnergy.lean#L48) | [L306](CALIBRATION.axioms.txt#L306) |
| 89 | [`Calibration.Trial.strict`](ClockEnergy.lean#L52) | [L307](CALIBRATION.axioms.txt#L307) |
| 90 | [`Calibration.Trial.transports`](ClockEnergy.lean#L60) ★ | [L308](CALIBRATION.axioms.txt#L308) |
| 91 | [`Calibration.Trial.universal`](ClockEnergy.lean#L65) ★ | [L309](CALIBRATION.axioms.txt#L309) |
| 92 | [`Calibration.Trial.law`](ClockEnergy.lean#L77) ★ | [L310](CALIBRATION.axioms.txt#L310) |
| 93 | [`Calibration.Trial.recovered`](ClockEnergy.lean#L82) ★ | [L311](CALIBRATION.axioms.txt#L311) |
| 94 | [`Calibration.Trial.change_sq`](ClockEnergy.lean#L94) ★ | [L312](CALIBRATION.axioms.txt#L312) |

## ClockRulers

§§ 52–56 · 方向标尺与静态单元 · Rulers and static cells

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 95 | [`Calibration.Frame.correct`](ClockRulers.lean#L40) | [L315](CALIBRATION.axioms.txt#L315) |
| 96 | [`Calibration.Frame.fixed`](ClockRulers.lean#L52) | [L316](CALIBRATION.axioms.txt#L316) |
| 97 | [`Calibration.Frame.rest`](ClockRulers.lean#L62) | [L317](CALIBRATION.axioms.txt#L317) |
| 98 | [`Calibration.Frame.intrinsic`](ClockRulers.lean#L68) ★ | [L318](CALIBRATION.axioms.txt#L318) |
| 99 | [`Calibration.Frame.directional`](ClockRulers.lean#L82) | [L319](CALIBRATION.axioms.txt#L319) |
| 100 | [`Calibration.Frame.static`](ClockRulers.lean#L92) ★ | [L320](CALIBRATION.axioms.txt#L320) |

## ClockBulk

§§ 57–60 · 总量与可积性 · Totals and integrability

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 101 | [`Calibration.Patch.bounds`](ClockBulk.lean#L31) | [L323](CALIBRATION.axioms.txt#L323) |
| 102 | [`Calibration.Patch.measurable`](ClockBulk.lean#L49) | [L324](CALIBRATION.axioms.txt#L324) |
| 103 | [`Calibration.Patch.charged`](ClockBulk.lean#L56) | [L325](CALIBRATION.axioms.txt#L325) |
| 104 | [`Calibration.Patch.exists_one`](ClockBulk.lean#L64) ★ | [L326](CALIBRATION.axioms.txt#L326) |
| 105 | [`Calibration.Patch.finite`](ClockBulk.lean#L67) ★ | [L327](CALIBRATION.axioms.txt#L327) |
| 106 | [`Calibration.Patch.zero`](ClockBulk.lean#L87) ★ | [L328](CALIBRATION.axioms.txt#L328) |
| 107 | [`Calibration.Frame.geometric`](ClockBulk.lean#L104) | [L329](CALIBRATION.axioms.txt#L329) |
| 108 | [`Calibration.Frame.control`](ClockBulk.lean#L115) ★ | [L330](CALIBRATION.axioms.txt#L330) |

## BulkLaw

§§ 26, 49, 59 · 场判据与全空间预报 · Field test and global prediction

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 109 | [`Calibration.Standards.measured`](BulkLaw.lean#L28) | [L333](CALIBRATION.axioms.txt#L333) |
| 110 | [`Calibration.Standards.complete`](BulkLaw.lean#L33) ★ | [L334](CALIBRATION.axioms.txt#L334) |
| 111 | [`Calibration.Standards.forecast`](BulkLaw.lean#L46) ★ | [L335](CALIBRATION.axioms.txt#L335) |
| 112 | [`Calibration.Frame.predict`](BulkLaw.lean#L69) ★ | [L336](CALIBRATION.axioms.txt#L336) |
| 113 | [`Calibration.Frame.conserved`](BulkLaw.lean#L87) ★ | [L337](CALIBRATION.axioms.txt#L337) |

## VirtualPressure

§§ 61–62 · 虚拟压缩 · Virtual compression

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 114 | [`Calibration.Trial.line_pos`](VirtualPressure.lean#L26) | [L340](CALIBRATION.axioms.txt#L340) |
| 115 | [`Calibration.Trial.standardizes`](VirtualPressure.lean#L30) ★ | [L341](CALIBRATION.axioms.txt#L341) |
| 116 | [`Calibration.Trial.attained`](VirtualPressure.lean#L42) | [L342](CALIBRATION.axioms.txt#L342) |
| 117 | [`Calibration.Trial.calibrated`](VirtualPressure.lean#L47) | [L343](CALIBRATION.axioms.txt#L343) |
| 118 | [`Calibration.Trial.line_response`](VirtualPressure.lean#L50) | [L344](CALIBRATION.axioms.txt#L344) |
| 119 | [`Calibration.Trial.pressure_value`](VirtualPressure.lean#L60) ★ | [L345](CALIBRATION.axioms.txt#L345) |
| 120 | [`Calibration.Trial.trial_work`](VirtualPressure.lean#L65) | [L346](CALIBRATION.axioms.txt#L346) |

## PowerFlow

§§ 68 · 固有时动力学 · Proper time dynamics

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 121 | [`Calibration.Expansion.start`](PowerFlow.lean#L29) | [L349](CALIBRATION.axioms.txt#L349) |
| 122 | [`Calibration.Expansion.Index.bounds`](PowerFlow.lean#L39) | [L350](CALIBRATION.axioms.txt#L350) |
| 123 | [`Calibration.Expansion.Index.length_pos`](PowerFlow.lean#L43) | [L351](CALIBRATION.axioms.txt#L351) |
| 124 | [`Calibration.Expansion.Index.initial`](PowerFlow.lean#L45) | [L352](CALIBRATION.axioms.txt#L352) |
| 125 | [`Calibration.Expansion.Index.derivative`](PowerFlow.lean#L48) | [L353](CALIBRATION.axioms.txt#L353) |
| 126 | [`Calibration.Expansion.Index.good`](PowerFlow.lean#L53) | [L354](CALIBRATION.axioms.txt#L354) |
| 127 | [`Calibration.Expansion.Index.scale`](PowerFlow.lean#L58) | [L355](CALIBRATION.axioms.txt#L355) |
| 128 | [`Calibration.Expansion.Index.speed`](PowerFlow.lean#L60) | [L356](CALIBRATION.axioms.txt#L356) |
| 129 | [`Calibration.Expansion.Index.clock`](PowerFlow.lean#L62) | [L357](CALIBRATION.axioms.txt#L357) |
| 130 | [`Calibration.Expansion.Index.accel`](PowerFlow.lean#L69) | [L358](CALIBRATION.axioms.txt#L358) |
| 131 | [`Calibration.Expansion.Index.volume`](PowerFlow.lean#L75) | [L359](CALIBRATION.axioms.txt#L359) |
| 132 | [`Calibration.Expansion.Index.normal`](PowerFlow.lean#L87) | [L360](CALIBRATION.axioms.txt#L360) |
| 133 | [`Calibration.Expansion.Index.expanding`](PowerFlow.lean#L94) ★ | [L361](CALIBRATION.axioms.txt#L361) |

## RoundCell

§§ 63–64 · 各向同性与法向约束 · Isotropy and normal constraint

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 134 | [`Calibration.lines`](RoundCell.lean#L25) | [L364](CALIBRATION.axioms.txt#L364) |
| 135 | [`Calibration.curvature`](RoundCell.lean#L30) | [L365](CALIBRATION.axioms.txt#L365) |
| 136 | [`Calibration.isotropic`](RoundCell.lean#L34) | [L366](CALIBRATION.axioms.txt#L366) |
| 137 | [`Calibration.Round.bands`](RoundCell.lean#L78) | [L367](CALIBRATION.axioms.txt#L367) |
| 138 | [`Calibration.Round.velocity`](RoundCell.lean#L83) | [L368](CALIBRATION.axioms.txt#L368) |
| 139 | [`Calibration.Round.shape`](RoundCell.lean#L87) | [L369](CALIBRATION.axioms.txt#L369) |
| 140 | [`Calibration.Round.match_field`](RoundCell.lean#L92) | [L370](CALIBRATION.axioms.txt#L370) |
| 141 | [`Calibration.Round.energy`](RoundCell.lean#L102) ★ | [L371](CALIBRATION.axioms.txt#L371) |

## ClosedStandards

§§ 65–66 · 三球面和三环面 · Three-sphere and three-torus

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 142 | [`Calibration.Closed.volume_pos`](ClosedStandards.lean#L26) | [L374](CALIBRATION.axioms.txt#L374) |
| 143 | [`Calibration.Closed.field`](ClosedStandards.lean#L42) | [L375](CALIBRATION.axioms.txt#L375) |
| 144 | [`Calibration.Closed.still`](ClosedStandards.lean#L54) | [L376](CALIBRATION.axioms.txt#L376) |
| 145 | [`Calibration.Closed.energy`](ClosedStandards.lean#L59) | [L377](CALIBRATION.axioms.txt#L377) |
| 146 | [`Calibration.Closed.conserved`](ClosedStandards.lean#L66) ★ | [L378](CALIBRATION.axioms.txt#L378) |
| 147 | [`Calibration.Closed.flat`](ClosedStandards.lean#L78) | [L379](CALIBRATION.axioms.txt#L379) |
| 148 | [`Calibration.Closed.vacuum`](ClosedStandards.lean#L85) ★ | [L380](CALIBRATION.axioms.txt#L380) |
| 149 | [`Calibration.Closed.unmarked`](ClosedStandards.lean#L90) ★ | [L381](CALIBRATION.axioms.txt#L381) |

## ExpansionWork

§§ 64, 69 · 功率与场方程 · Power and field equations

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 150 | [`Calibration.Round.expansion`](ExpansionWork.lean#L29) | [L384](CALIBRATION.axioms.txt#L384) |
| 151 | [`Calibration.Round.nearby`](ExpansionWork.lean#L37) | [L385](CALIBRATION.axioms.txt#L385) |
| 152 | [`Calibration.Round.mechanical`](ExpansionWork.lean#L43) ★ | [L386](CALIBRATION.axioms.txt#L386) |
| 153 | [`Calibration.Round.growth`](ExpansionWork.lean#L49) | [L387](CALIBRATION.axioms.txt#L387) |
| 154 | [`Calibration.Expansion.Index.material`](ExpansionWork.lean#L76) | [L388](CALIBRATION.axioms.txt#L388) |
| 155 | [`Calibration.Expansion.Index.field`](ExpansionWork.lean#L84) ★ | [L389](CALIBRATION.axioms.txt#L389) |
| 156 | [`Calibration.Expansion.Index.dominant`](ExpansionWork.lean#L96) ★ | [L390](CALIBRATION.axioms.txt#L390) |

## ExpansionSigns

§§ 70–71 · 相同数据与三种符号 · Equal data and three signs

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 157 | [`Calibration.Expansion.visible`](ExpansionSigns.lean#L28) ★ | [L393](CALIBRATION.axioms.txt#L393) |
| 158 | [`Calibration.Expansion.Index.accepted`](ExpansionSigns.lean#L41) | [L394](CALIBRATION.axioms.txt#L394) |
| 159 | [`Calibration.Expansion.Index.common_band`](ExpansionSigns.lean#L46) | [L395](CALIBRATION.axioms.txt#L395) |
| 160 | [`Calibration.Expansion.Index.common_signal`](ExpansionSigns.lean#L51) | [L396](CALIBRATION.axioms.txt#L396) |
| 161 | [`Calibration.Expansion.Index.equal_data`](ExpansionSigns.lean#L55) | [L397](CALIBRATION.axioms.txt#L397) |
| 162 | [`Calibration.Expansion.Index.slope`](ExpansionSigns.lean#L61) | [L398](CALIBRATION.axioms.txt#L398) |
| 163 | [`Calibration.Expansion.three`](ExpansionSigns.lean#L75) ★ | [L399](CALIBRATION.axioms.txt#L399) |
| 164 | [`Calibration.Expansion.impossible`](ExpansionSigns.lean#L80) ★ | [L400](CALIBRATION.axioms.txt#L400) |

## DetectorTails

§§ 28–30 · 探测器与尾重 · Detectors and tail weights

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 165 | [`Calibration.Sampling.binary`](DetectorTails.lean#L26) | [L403](CALIBRATION.axioms.txt#L403) |
| 166 | [`Calibration.Sampling.Detector.exists_sum`](DetectorTails.lean#L42) | [L404](CALIBRATION.axioms.txt#L404) |
| 167 | [`Calibration.Sampling.Detector.positive`](DetectorTails.lean#L47) | [L405](CALIBRATION.axioms.txt#L405) |
| 168 | [`Calibration.Sampling.Detector.compare`](DetectorTails.lean#L50) | [L406](CALIBRATION.axioms.txt#L406) |
| 169 | [`Calibration.Sampling.Detector.const`](DetectorTails.lean#L55) ★ | [L407](CALIBRATION.axioms.txt#L407) |
| 170 | [`Calibration.Sampling.Detector.diff`](DetectorTails.lean#L58) | [L408](CALIBRATION.axioms.txt#L408) |
| 171 | [`Calibration.Sampling.Detector.truncate`](DetectorTails.lean#L64) | [L409](CALIBRATION.axioms.txt#L409) |
| 172 | [`Calibration.Sampling.Detector.normal`](DetectorTails.lean#L80) | [L410](CALIBRATION.axioms.txt#L410) |
| 173 | [`Calibration.Sampling.Detector.sample`](DetectorTails.lean#L99) | [L411](CALIBRATION.axioms.txt#L411) |

## DetectorTest

§§ 29–31 · 紧性的充要判据 · Tightness criterion

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 174 | [`Calibration.Sampling.fixed`](DetectorTest.lean#L31) | [L414](CALIBRATION.axioms.txt#L414) |
| 175 | [`Calibration.Sampling.stable`](DetectorTest.lean#L36) | [L415](CALIBRATION.axioms.txt#L415) |
| 176 | [`Calibration.Sampling.necessary`](DetectorTest.lean#L51) | [L416](CALIBRATION.axioms.txt#L416) |
| 177 | [`Calibration.Sampling.criterion`](DetectorTest.lean#L86) ★ | [L417](CALIBRATION.axioms.txt#L417) |

## CausalScan

§§ 32–34 · 传播预算与覆盖 · Propagation budget and coverage

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 178 | [`Calibration.Sampling.atomic`](CausalScan.lean#L32) | [L420](CALIBRATION.axioms.txt#L420) |
| 179 | [`Calibration.Sampling.uniform`](CausalScan.lean#L37) | [L421](CALIBRATION.axioms.txt#L421) |
| 180 | [`Calibration.Sampling.transport`](CausalScan.lean#L56) | [L422](CALIBRATION.axioms.txt#L422) |
| 181 | [`Calibration.Sampling.lost`](CausalScan.lean#L63) | [L423](CALIBRATION.axioms.txt#L423) |
| 182 | [`Calibration.Sampling.equivalent`](CausalScan.lean#L72) ★ | [L424](CALIBRATION.axioms.txt#L424) |

## ClockScanner

§§ 27, 35–36 · 阵列积分 · Array averages

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 183 | [`Calibration.Trial.secure`](ClockScanner.lean#L31) | [L427](CALIBRATION.axioms.txt#L427) |
| 184 | [`Calibration.Trial.at_rest`](ClockScanner.lean#L42) | [L428](CALIBRATION.axioms.txt#L428) |
| 185 | [`Calibration.Trial.total`](ClockScanner.lean#L45) | [L429](CALIBRATION.axioms.txt#L429) |
| 186 | [`Calibration.Trial.score_range`](ClockScanner.lean#L49) | [L430](CALIBRATION.axioms.txt#L430) |
| 187 | [`Calibration.Trial.interval`](ClockScanner.lean#L53) | [L431](CALIBRATION.axioms.txt#L431) |
| 188 | [`Calibration.Trial.off`](ClockScanner.lean#L68) | [L432](CALIBRATION.axioms.txt#L432) |
| 189 | [`Calibration.Trial.limited`](ClockScanner.lean#L78) | [L433](CALIBRATION.axioms.txt#L433) |
| 190 | [`Calibration.Trial.quiet`](ClockScanner.lean#L83) | [L434](CALIBRATION.axioms.txt#L434) |
| 191 | [`Calibration.Trial.balance_scan`](ClockScanner.lean#L88) | [L435](CALIBRATION.axioms.txt#L435) |
| 192 | [`Calibration.Trial.tail_bound`](ClockScanner.lean#L94) ★ | [L436](CALIBRATION.axioms.txt#L436) |

## PhysicalReception

§§ 36–37 · 实际接收与误差 · Reception and error

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 193 | [`Calibration.Trial.retained`](PhysicalReception.lean#L32) ★ | [L439](CALIBRATION.axioms.txt#L439) |
| 194 | [`Calibration.Trial.from_one`](PhysicalReception.lean#L42) ★ | [L440](CALIBRATION.axioms.txt#L440) |
| 195 | [`Calibration.Trial.precision`](PhysicalReception.lean#L48) ★ | [L441](CALIBRATION.axioms.txt#L441) |
| 196 | [`Calibration.Trial.escapes`](PhysicalReception.lean#L55) ★ | [L442](CALIBRATION.axioms.txt#L442) |
| 197 | [`Calibration.Trial.impossible_flash`](PhysicalReception.lean#L59) ★ | [L443](CALIBRATION.axioms.txt#L443) |

## GraphClock

§§ 81–82 · 全局同步图面 · Global clock graphs

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 198 | [`Calibration.Tilt.clock`](GraphClock.lean#L28) | [L446](CALIBRATION.axioms.txt#L446) |
| 199 | [`Calibration.Tilt.spatial`](GraphClock.lean#L31) ★ | [L447](CALIBRATION.axioms.txt#L447) |
| 200 | [`Calibration.Tilt.slope_change`](GraphClock.lean#L34) | [L448](CALIBRATION.axioms.txt#L448) |
| 201 | [`Calibration.Tilt.small`](GraphClock.lean#L38) | [L449](CALIBRATION.axioms.txt#L449) |
| 202 | [`Calibration.Tilt.future`](GraphClock.lean#L43) | [L450](CALIBRATION.axioms.txt#L450) |
| 203 | [`Calibration.Tilt.global`](GraphClock.lean#L49) ★ | [L451](CALIBRATION.axioms.txt#L451) |
| 204 | [`Calibration.Tilt.periodic`](GraphClock.lean#L58) ★ | [L452](CALIBRATION.axioms.txt#L452) |
| 205 | [`Calibration.Tilt.speed`](GraphClock.lean#L63) | [L453](CALIBRATION.axioms.txt#L453) |
| 206 | [`Calibration.Tilt.spacelike`](GraphClock.lean#L68) | [L454](CALIBRATION.axioms.txt#L454) |
| 207 | [`Calibration.Tilt.length`](GraphClock.lean#L70) | [L455](CALIBRATION.axioms.txt#L455) |
| 208 | [`Calibration.Tilt.induced`](GraphClock.lean#L72) | [L456](CALIBRATION.axioms.txt#L456) |
| 209 | [`Calibration.Tilt.bounds`](GraphClock.lean#L74) | [L457](CALIBRATION.axioms.txt#L457) |

## ProductGravity

§§ 83–84 · 直积几何与应力 · Product geometry and stress

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 210 | [`Calibration.Tilt.trace`](ProductGravity.lean#L44) | [L460](CALIBRATION.axioms.txt#L460) |
| 211 | [`Calibration.Tilt.stress`](ProductGravity.lean#L46) | [L461](CALIBRATION.axioms.txt#L461) |
| 212 | [`Calibration.Tilt.ortho`](ProductGravity.lean#L55) | [L462](CALIBRATION.axioms.txt#L462) |
| 213 | [`Calibration.Tilt.projection`](ProductGravity.lean#L65) ★ | [L463](CALIBRATION.axioms.txt#L463) |
| 214 | [`Calibration.Tilt.fixed`](ProductGravity.lean#L89) | [L464](CALIBRATION.axioms.txt#L464) |
| 215 | [`Calibration.Tilt.density`](ProductGravity.lean#L93) | [L465](CALIBRATION.axioms.txt#L465) |

## GraphStrain

§§ 84 · 法向弯曲与余子式 · Bending and cofactors

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 216 | [`Calibration.Tilt.bending`](GraphStrain.lean#L30) ★ | [L468](CALIBRATION.axioms.txt#L468) |
| 217 | [`Calibration.Tilt.differs`](GraphStrain.lean#L45) ★ | [L469](CALIBRATION.axioms.txt#L469) |
| 218 | [`Calibration.Tilt.flat_compound`](GraphStrain.lean#L49) | [L470](CALIBRATION.axioms.txt#L470) |
| 219 | [`Calibration.Tilt.gauss`](GraphStrain.lean#L57) | [L471](CALIBRATION.axioms.txt#L471) |
| 220 | [`Calibration.Tilt.positive`](GraphStrain.lean#L62) | [L472](CALIBRATION.axioms.txt#L472) |
| 221 | [`Calibration.Tilt.unit`](GraphStrain.lean#L64) | [L473](CALIBRATION.axioms.txt#L473) |
| 222 | [`Calibration.Tilt.work`](GraphStrain.lean#L71) ★ | [L474](CALIBRATION.axioms.txt#L474) |

## GraphLength

§§ 85 · 周长界 · Circumference bounds

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 223 | [`Calibration.Tilt.regular`](GraphLength.lean#L25) | [L477](CALIBRATION.axioms.txt#L477) |
| 224 | [`Calibration.Tilt.bounded`](GraphLength.lean#L29) | [L478](CALIBRATION.axioms.txt#L478) |
| 225 | [`Calibration.Tilt.derivative`](GraphLength.lean#L35) | [L479](CALIBRATION.axioms.txt#L479) |
| 226 | [`Calibration.Tilt.test`](GraphLength.lean#L43) | [L480](CALIBRATION.axioms.txt#L480) |
| 227 | [`Calibration.Tilt.total`](GraphLength.lean#L47) | [L481](CALIBRATION.axioms.txt#L481) |
| 228 | [`Calibration.Tilt.range`](GraphLength.lean#L56) | [L482](CALIBRATION.axioms.txt#L482) |
| 229 | [`Calibration.Tilt.first`](GraphLength.lean#L69) | [L483](CALIBRATION.axioms.txt#L483) |
| 230 | [`Calibration.Tilt.later`](GraphLength.lean#L74) | [L484](CALIBRATION.axioms.txt#L484) |
| 231 | [`Calibration.Tilt.less`](GraphLength.lean#L81) | [L485](CALIBRATION.axioms.txt#L485) |
| 232 | [`Calibration.Tilt.physical`](GraphLength.lean#L84) | [L486](CALIBRATION.axioms.txt#L486) |

## LeafTotals

§§ 86–88 · 切片障碍与参考方向 · Slice obstruction and reference

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 233 | [`Calibration.Tilt.factor`](LeafTotals.lean#L28) | [L489](CALIBRATION.axioms.txt#L489) |
| 234 | [`Calibration.Tilt.obstruction`](LeafTotals.lean#L34) ★ | [L490](CALIBRATION.axioms.txt#L490) |
| 235 | [`Calibration.Tilt.all_zero`](LeafTotals.lean#L39) ★ | [L491](CALIBRATION.axioms.txt#L491) |
| 236 | [`Calibration.Tilt.nonzero`](LeafTotals.lean#L48) | [L492](CALIBRATION.axioms.txt#L492) |
| 237 | [`Calibration.Tilt.read`](LeafTotals.lean#L54) | [L493](CALIBRATION.axioms.txt#L493) |
| 238 | [`Calibration.Tilt.unique`](LeafTotals.lean#L65) ★ | [L494](CALIBRATION.axioms.txt#L494) |
| 239 | [`Calibration.Tilt.discrepancy`](LeafTotals.lean#L69) ★ | [L495](CALIBRATION.axioms.txt#L495) |
| 240 | [`Calibration.Tilt.compensated`](LeafTotals.lean#L81) ★ | [L496](CALIBRATION.axioms.txt#L496) |

## BiaxialMetric

§§ 72 · 双轴度规与钟速 · Biaxial metric and lapse

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 241 | [`Calibration.Biaxial.proper`](BiaxialMetric.lean#L32) | [L499](CALIBRATION.axioms.txt#L499) |
| 242 | [`Calibration.Biaxial.transverse`](BiaxialMetric.lean#L35) | [L500](CALIBRATION.axioms.txt#L500) |
| 243 | [`Calibration.Biaxial.velocity`](BiaxialMetric.lean#L38) | [L501](CALIBRATION.axioms.txt#L501) |
| 244 | [`Calibration.Biaxial.change`](BiaxialMetric.lean#L42) | [L502](CALIBRATION.axioms.txt#L502) |
| 245 | [`Calibration.Biaxial.Mix.length_rate`](BiaxialMetric.lean#L59) | [L503](CALIBRATION.axioms.txt#L503) |
| 246 | [`Calibration.Biaxial.Mix.slope_rate`](BiaxialMetric.lean#L65) | [L504](CALIBRATION.axioms.txt#L504) |
| 247 | [`Calibration.Biaxial.Mix.initial`](BiaxialMetric.lean#L70) | [L505](CALIBRATION.axioms.txt#L505) |
| 248 | [`Calibration.Biaxial.Mix.joint`](BiaxialMetric.lean#L74) | [L506](CALIBRATION.axioms.txt#L506) |
| 249 | [`Calibration.Biaxial.Mix.positive`](BiaxialMetric.lean#L80) | [L507](CALIBRATION.axioms.txt#L507) |
| 250 | [`Calibration.Biaxial.Mix.vol`](BiaxialMetric.lean#L89) | [L508](CALIBRATION.axioms.txt#L508) |
| 251 | [`Calibration.Biaxial.Mix.longitudinal`](BiaxialMetric.lean#L93) | [L509](CALIBRATION.axioms.txt#L509) |
| 252 | [`Calibration.Biaxial.Mix.acceleration`](BiaxialMetric.lean#L97) | [L510](CALIBRATION.axioms.txt#L510) |

## BiaxialBand

§§ 73–74 · 材料与压力界 · Material and pressure bound

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 253 | [`Calibration.Biaxial.Mix.tuned`](BiaxialBand.lean#L27) | [L513](CALIBRATION.axioms.txt#L513) |
| 254 | [`Calibration.Biaxial.Mix.variation`](BiaxialBand.lean#L29) | [L514](CALIBRATION.axioms.txt#L514) |
| 255 | [`Calibration.Biaxial.Mix.present`](BiaxialBand.lean#L34) | [L515](CALIBRATION.axioms.txt#L515) |
| 256 | [`Calibration.Biaxial.Mix.derivative`](BiaxialBand.lean#L43) | [L516](CALIBRATION.axioms.txt#L516) |
| 257 | [`Calibration.Biaxial.Mix.current`](BiaxialBand.lean#L57) | [L517](CALIBRATION.axioms.txt#L517) |
| 258 | [`Calibration.Biaxial.Mix.loaded`](BiaxialBand.lean#L62) | [L518](CALIBRATION.axioms.txt#L518) |
| 259 | [`Calibration.Biaxial.Mix.measured`](BiaxialBand.lean#L70) | [L519](CALIBRATION.axioms.txt#L519) |
| 260 | [`Calibration.Biaxial.Mix.elastic`](BiaxialBand.lean#L76) | [L520](CALIBRATION.axioms.txt#L520) |
| 261 | [`Calibration.Biaxial.Mix.dominant`](BiaxialBand.lean#L87) | [L521](CALIBRATION.axioms.txt#L521) |

## BiaxialField

§§ 75 · 截面与场方程 · Sections and field equations

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 262 | [`Calibration.Biaxial.Mix.integral`](BiaxialField.lean#L33) | [L524](CALIBRATION.axioms.txt#L524) |
| 263 | [`Calibration.Biaxial.Mix.spectrum`](BiaxialField.lean#L39) | [L525](CALIBRATION.axioms.txt#L525) |
| 264 | [`Calibration.Biaxial.Mix.constraint`](BiaxialField.lean#L44) | [L526](CALIBRATION.axioms.txt#L526) |
| 265 | [`Calibration.Biaxial.Mix.transverse`](BiaxialField.lean#L50) | [L527](CALIBRATION.axioms.txt#L527) |
| 266 | [`Calibration.Biaxial.Mix.longitudinal_pressure`](BiaxialField.lean#L59) | [L528](CALIBRATION.axioms.txt#L528) |
| 267 | [`Calibration.Biaxial.Mix.einstein`](BiaxialField.lean#L64) ★ | [L529](CALIBRATION.axioms.txt#L529) |
| 268 | [`Calibration.Biaxial.Mix.sectionals`](BiaxialField.lean#L70) | [L530](CALIBRATION.axioms.txt#L530) |
| 269 | [`Calibration.Biaxial.Mix.normal`](BiaxialField.lean#L75) | [L531](CALIBRATION.axioms.txt#L531) |
| 270 | [`Calibration.Biaxial.Mix.deviation`](BiaxialField.lean#L84) | [L532](CALIBRATION.axioms.txt#L532) |

## BiaxialWork

§§ 76–78 · 双轴做功与导数 · Biaxial work and derivative

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 271 | [`Calibration.Biaxial.Mix.earlier`](BiaxialWork.lean#L27) | [L535](CALIBRATION.axioms.txt#L535) |
| 272 | [`Calibration.Biaxial.Mix.actual`](BiaxialWork.lean#L35) ★ | [L536](CALIBRATION.axioms.txt#L536) |
| 273 | [`Calibration.Biaxial.Mix.pressure_work`](BiaxialWork.lean#L41) ★ | [L537](CALIBRATION.axioms.txt#L537) |
| 274 | [`Calibration.Biaxial.Mix.displacement`](BiaxialWork.lean#L48) | [L538](CALIBRATION.axioms.txt#L538) |
| 275 | [`Calibration.Biaxial.Mix.initial_change`](BiaxialWork.lean#L52) | [L539](CALIBRATION.axioms.txt#L539) |
| 276 | [`Calibration.Biaxial.Mix.first`](BiaxialWork.lean#L61) | [L540](CALIBRATION.axioms.txt#L540) |
| 277 | [`Calibration.Biaxial.Mix.rate`](BiaxialWork.lean#L65) | [L541](CALIBRATION.axioms.txt#L541) |
| 278 | [`Calibration.Biaxial.Mix.still_positive`](BiaxialWork.lean#L73) | [L542](CALIBRATION.axioms.txt#L542) |
| 279 | [`Calibration.Biaxial.Mix.slope_work`](BiaxialWork.lean#L77) | [L543](CALIBRATION.axioms.txt#L543) |

## BiaxialSigns

§§ 77–80 · 方向反例与抵消 · Directional example and cancellation

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 280 | [`Calibration.Biaxial.Mix.matched`](BiaxialSigns.lean#L40) | [L546](CALIBRATION.axioms.txt#L546) |
| 281 | [`Calibration.Biaxial.Mix.faithful`](BiaxialSigns.lean#L47) ★ | [L547](CALIBRATION.axioms.txt#L547) |
| 282 | [`Calibration.Biaxial.Mix.response`](BiaxialSigns.lean#L56) | [L548](CALIBRATION.axioms.txt#L548) |
| 283 | [`Calibration.Biaxial.speeds`](BiaxialSigns.lean#L67) | [L549](CALIBRATION.axioms.txt#L549) |
| 284 | [`Calibration.Biaxial.independent`](BiaxialSigns.lean#L74) ★ | [L550](CALIBRATION.axioms.txt#L550) |
| 285 | [`Calibration.Biaxial.no_formula`](BiaxialSigns.lean#L82) ★ | [L551](CALIBRATION.axioms.txt#L551) |

## DoubleQubit

§§ 43–44 · 双探针倍增实验 · Two pilot measurements

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 286 | [`Calibration.Pilot.actual`](DoubleQubit.lean#L46) | [L554](CALIBRATION.axioms.txt#L554) |
| 287 | [`Calibration.Pilot.live`](DoubleQubit.lean#L49) | [L555](CALIBRATION.axioms.txt#L555) |
| 288 | [`Calibration.Pilot.read`](DoubleQubit.lean#L70) ★ | [L556](CALIBRATION.axioms.txt#L556) |
| 289 | [`Calibration.Pilot.test`](DoubleQubit.lean#L78) ★ | [L557](CALIBRATION.axioms.txt#L557) |
| 290 | [`Calibration.Pilot.bias`](DoubleQubit.lean#L81) | [L558](CALIBRATION.axioms.txt#L558) |
| 291 | [`Calibration.Pilot.possible`](DoubleQubit.lean#L86) ★ | [L559](CALIBRATION.axioms.txt#L559) |
| 292 | [`Calibration.Pilot.rejects`](DoubleQubit.lean#L89) ★ | [L560](CALIBRATION.axioms.txt#L560) |

## CalibratedWork

§§ 45, 49, 56 · 探针、端点与校准 · Pilot and endpoints

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 293 | [`Calibration.Pilot.residual`](CalibratedWork.lean#L28) ★ | [L563](CALIBRATION.axioms.txt#L563) |
| 294 | [`Calibration.Pilot.calibrated`](CalibratedWork.lean#L38) | [L564](CALIBRATION.axioms.txt#L564) |
| 295 | [`Calibration.Pilot.one_trial`](CalibratedWork.lean#L46) ★ | [L565](CALIBRATION.axioms.txt#L565) |
| 296 | [`Calibration.Pilot.source`](CalibratedWork.lean#L51) ★ | [L566](CALIBRATION.axioms.txt#L566) |
| 297 | [`Calibration.Pilot.static`](CalibratedWork.lean#L61) ★ | [L567](CALIBRATION.axioms.txt#L567) |

## FrameTensor

§§ 67, 69, 75 · 十六个张量分量 · Sixteen tensor components

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 298 | [`Calibration.Tensor.components`](FrameTensor.lean#L28) ★ | [L570](CALIBRATION.axioms.txt#L570) |
| 299 | [`Calibration.Tensor.flat`](FrameTensor.lean#L35) | [L571](CALIBRATION.axioms.txt#L571) |
| 300 | [`Calibration.Tensor.isotropic`](FrameTensor.lean#L40) | [L572](CALIBRATION.axioms.txt#L572) |
| 301 | [`Calibration.Tensor.round`](FrameTensor.lean#L46) | [L573](CALIBRATION.axioms.txt#L573) |
| 302 | [`Calibration.Tensor.static`](FrameTensor.lean#L54) ★ | [L574](CALIBRATION.axioms.txt#L574) |
| 303 | [`Calibration.Tensor.expanding`](FrameTensor.lean#L63) ★ | [L575](CALIBRATION.axioms.txt#L575) |
| 304 | [`Calibration.Tensor.shearing`](FrameTensor.lean#L70) ★ | [L576](CALIBRATION.axioms.txt#L576) |
| 305 | [`Calibration.Tensor.gravity`](FrameTensor.lean#L76) ★ | [L577](CALIBRATION.axioms.txt#L577) |

## ProductConnection

§§ 83–86 · 从球对称联络到叶 · From spherical connection to leaves

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 306 | [`Calibration.Tensor.archived`](ProductConnection.lean#L32) | [L580](CALIBRATION.axioms.txt#L580) |
| 307 | [`Calibration.Tensor.angular`](ProductConnection.lean#L39) | [L581](CALIBRATION.axioms.txt#L581) |
| 308 | [`Calibration.Tensor.projection`](ProductConnection.lean#L50) ★ | [L582](CALIBRATION.axioms.txt#L582) |
| 309 | [`Calibration.Tensor.separated`](ProductConnection.lean#L60) ★ | [L583](CALIBRATION.axioms.txt#L583) |

## TensorReading

§§ 65, 76–80 · 含引力的总量与反例 · Gravitational totals and obstruction

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 310 | [`Calibration.Tensor.realized`](TensorReading.lean#L39) ★ | [L586](CALIBRATION.axioms.txt#L586) |
| 311 | [`Calibration.Tensor.fails`](TensorReading.lean#L45) ★ | [L587](CALIBRATION.axioms.txt#L587) |
| 312 | [`Calibration.Tensor.calibrated`](TensorReading.lean#L50) ★ | [L588](CALIBRATION.axioms.txt#L588) |
| 313 | [`Calibration.Tensor.fixed_radius`](TensorReading.lean#L71) ★ | [L589](CALIBRATION.axioms.txt#L589) |
