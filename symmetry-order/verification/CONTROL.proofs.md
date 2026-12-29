# 时钟、引力与称序守恒 · Lean theorem index

[完整运行记录 · Full run](CONTROL.txt) · [核验程序 · Checker](check_control.py) · [内核重放 · Replay](ControlAudit.lean) · [精确算例 · Exact cases](control_cases.py)

命名空间为 `SymmetryOrder.Controller`。每一行依次链接到定理声明和公理依赖报告。星号标注依赖图核查的 105 个根结论。章节号对应第 5.4 版中英文补论。链接均指向同一版本的文件。

Each row links the declaration in `SymmetryOrder.Controller` to its axiom report. A star marks one of 105 audited roots. Sections refer to the two parallel editions of the 5.4 supplement. All relative file links stay on the same revision.

## 导航 · Guide

| Lean | 章节 · Sections | 主要内容 · Focus | 定理 · Results |
|---|---|---|---:|
| [Controller](#controller) | 2–10 | 四臂、相位与局部作用界 · Four arms and a strength bound | 46 |
| [Reach](#reach) | 11–16, 68 | 切口、可逆极限与扫描 · Cut estimates, inverses and scans | 53 |
| [ClockChain](#clockchain) | 9, 17–20 | 反射链和单钟判据 · Exchange chain and the profile criterion | 34 |
| [ClockGravity](#clockgravity) | 42, 45, 48 | 量子比特与压强 · Qubit and pressure | 37 |
| [QuantumRecord](#quantumrecord) | 39–44, 47–48 | 标记、最优收益与圆球 · Marker, optimum and sphere | 60 |
| [ClockBranch](#clockbranch) | 48–54 | 闭合解的唯一性与分叉 · Closed solutions and branching | 74 |
| [ClockAxes](#clockaxes) | 55–67 | 三轴动力学、扫描与有限性 · Three axes, scans and integrability | 64 |
| [CausalClock](#causalclock) | 16, 21–25 | 钟速、传播与延迟 · Lapse, causal cuts and delay | 62 |
| [OpticalChain](#opticalchain) | 26 | 光程判据的必要性 · Optical converse | 16 |
| [Capture](#capture) | 27–29, 44, 47, 58, 64 | 隔离、记录和能量传递 · Isolation, records and totals | 25 |
| [MatchedDrive](#matcheddrive) | 32–35 | 同一驱动与作用源 · Matching drive and source | 41 |
| [Throat](#throat) | 30–38 | 指数钟速历程 · Exponential lapse history | 65 |
| [UniformTube](#uniformtube) | 30–38 | 均匀钟速对照 · Uniform lapse comparison | 18 |
| **合计 · Total** | | | **595** |

## Controller

§§ 2–10 · 四臂、相位与局部作用界 · Four arms and a strength bound

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 1 | [`ave_add`](Controller.lean#L33) | [L109](CONTROL.txt#L109) |
| 2 | [`ave_mul`](Controller.lean#L36) | [L110](CONTROL.txt#L110) |
| 3 | [`sq_add`](Controller.lean#L39) | [L111](CONTROL.txt#L111) |
| 4 | [`sq_scaled`](Controller.lean#L44) | [L112](CONTROL.txt#L112) |
| 5 | [`mix_scaled`](Controller.lean#L48) | [L113](CONTROL.txt#L113) |
| 6 | [`mix_bound`](Controller.lean#L52) | [L114](CONTROL.txt#L114) |
| 7 | [`Source.norm_clock`](Controller.lean#L99) | [L115](CONTROL.txt#L115) |
| 8 | [`Source.expand`](Controller.lean#L104) | [L116](CONTROL.txt#L116) |
| 9 | [`Source.measured`](Controller.lean#L109) | [L117](CONTROL.txt#L117) |
| 10 | [`Source.contact`](Controller.lean#L114) | [L118](CONTROL.txt#L118) |
| 11 | [`Source.reserve`](Controller.lean#L121) | [L119](CONTROL.txt#L119) |
| 12 | [`Source.positive`](Controller.lean#L132) ★ | [L120](CONTROL.txt#L120) |
| 13 | [`Source.sq_scalar`](Controller.lean#L143) | [L121](CONTROL.txt#L121) |
| 14 | [`Source.tested`](Controller.lean#L147) | [L122](CONTROL.txt#L122) |
| 15 | [`Source.eval_basic`](Controller.lean#L160) | [L123](CONTROL.txt#L123) |
| 16 | [`Source.sharp`](Controller.lean#L173) | [L124](CONTROL.txt#L124) |
| 17 | [`Source.cancellation`](Controller.lean#L183) ★ | [L125](CONTROL.txt#L125) |
| 18 | [`Bench.gains`](Controller.lean#L221) ★ | [L126](CONTROL.txt#L126) |
| 19 | [`Bench.decode`](Controller.lean#L231) | [L127](CONTROL.txt#L127) |
| 20 | [`Bench.first`](Controller.lean#L235) | [L128](CONTROL.txt#L128) |
| 21 | [`Bench.second`](Controller.lean#L240) | [L129](CONTROL.txt#L129) |
| 22 | [`Bench.covariance`](Controller.lean#L245) | [L130](CONTROL.txt#L130) |
| 23 | [`Bench.read_source`](Controller.lean#L254) | [L131](CONTROL.txt#L131) |
| 24 | [`Contact.zero_input`](Controller.lean#L302) | [L132](CONTROL.txt#L132) |
| 25 | [`Contact.local_bound`](Controller.lean#L306) | [L133](CONTROL.txt#L133) |
| 26 | [`Contact.velocity`](Controller.lean#L311) ★ | [L134](CONTROL.txt#L134) |
| 27 | [`Contact.advance`](Controller.lean#L316) | [L135](CONTROL.txt#L135) |
| 28 | [`Contact.signed`](Controller.lean#L320) | [L136](CONTROL.txt#L136) |
| 29 | [`ph_mul`](Controller.lean#L331) | [L137](CONTROL.txt#L137) |
| 30 | [`ph_star`](Controller.lean#L334) | [L138](CONTROL.txt#L138) |
| 31 | [`ph_unit`](Controller.lean#L337) | [L139](CONTROL.txt#L139) |
| 32 | [`branches`](Controller.lean#L341) | [L140](CONTROL.txt#L140) |
| 33 | [`Contact.reduction`](Controller.lean#L359) | [L141](CONTROL.txt#L141) |
| 34 | [`Contact.read_pulse`](Controller.lean#L369) ★ | [L142](CONTROL.txt#L142) |
| 35 | [`Ticks.nn`](Controller.lean#L387) ★ | [L143](CONTROL.txt#L143) |
| 36 | [`Ticks.resolution`](Controller.lean#L390) | [L144](CONTROL.txt#L144) |
| 37 | [`next_step`](Controller.lean#L421) | [L145](CONTROL.txt#L145) |
| 38 | [`elapsed`](Controller.lean#L423) | [L146](CONTROL.txt#L146) |
| 39 | [`row`](Controller.lean#L437) | [L147](CONTROL.txt#L147) |
| 40 | [`chronological`](Controller.lean#L448) | [L148](CONTROL.txt#L148) |
| 41 | [`signed_commute`](Controller.lean#L464) | [L149](CONTROL.txt#L149) |
| 42 | [`local_commute`](Controller.lean#L473) | [L150](CONTROL.txt#L150) |
| 43 | [`ArrayLab.finite_field`](Controller.lean#L500) | [L151](CONTROL.txt#L151) |
| 44 | [`ArrayLab.pulse`](Controller.lean#L543) | [L152](CONTROL.txt#L152) |
| 45 | [`ArrayLab.outer`](Controller.lean#L549) ★ | [L153](CONTROL.txt#L153) |
| 46 | [`ArrayLab.compact`](Controller.lean#L561) ★ | [L154](CONTROL.txt#L154) |

## Reach

§§ 11–16, 68 · 切口、可逆极限与扫描 · Cut estimates, inverses and scans

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 47 | [`Route.append`](Reach.lean#L31) | [L157](CONTROL.txt#L157) |
| 48 | [`Route.inverse`](Reach.lean#L37) | [L158](CONTROL.txt#L158) |
| 49 | [`Route.next`](Reach.lean#L45) | [L159](CONTROL.txt#L159) |
| 50 | [`Wire.backward`](Reach.lean#L81) | [L160](CONTROL.txt#L160) |
| 51 | [`Wire.back_first`](Reach.lean#L86) | [L161](CONTROL.txt#L161) |
| 52 | [`Wire.back_toll`](Reach.lean#L91) | [L162](CONTROL.txt#L162) |
| 53 | [`Wire.remote`](Reach.lean#L100) | [L163](CONTROL.txt#L163) |
| 54 | [`Wire.barrier`](Reach.lean#L114) | [L164](CONTROL.txt#L164) |
| 55 | [`Wire.reverse_barrier`](Reach.lean#L130) | [L165](CONTROL.txt#L165) |
| 56 | [`Wire.below`](Reach.lean#L161) | [L166](CONTROL.txt#L166) |
| 57 | [`Wire.finite_cut`](Reach.lean#L169) | [L167](CONTROL.txt#L167) |
| 58 | [`Wire.whole_cut`](Reach.lean#L185) | [L168](CONTROL.txt#L168) |
| 59 | [`Wire.accumulates`](Reach.lean#L194) | [L169](CONTROL.txt#L169) |
| 60 | [`Wire.screen`](Reach.lean#L212) | [L170](CONTROL.txt#L170) |
| 61 | [`Wire.long`](Reach.lean#L230) | [L171](CONTROL.txt#L171) |
| 62 | [`Wire.small`](Reach.lean#L240) | [L172](CONTROL.txt#L172) |
| 63 | [`near_cauchy`](Reach.lean#L254) | [L173](CONTROL.txt#L173) |
| 64 | [`Windows.direct`](Reach.lean#L290) | [L174](CONTROL.txt#L174) |
| 65 | [`Windows.reversed`](Reach.lean#L299) | [L175](CONTROL.txt#L175) |
| 66 | [`Windows.bijective`](Reach.lean#L310) | [L176](CONTROL.txt#L176) |
| 67 | [`Windows.forward`](Reach.lean#L314) | [L177](CONTROL.txt#L177) |
| 68 | [`Windows.inverse`](Reach.lean#L317) | [L178](CONTROL.txt#L178) |
| 69 | [`Windows.fixed`](Reach.lean#L326) | [L179](CONTROL.txt#L179) |
| 70 | [`Windows.fixed_back`](Reach.lean#L329) | [L180](CONTROL.txt#L180) |
| 71 | [`Windows.reach`](Reach.lean#L339) | [L181](CONTROL.txt#L181) |
| 72 | [`Windows.recover`](Reach.lean#L362) | [L182](CONTROL.txt#L182) |
| 73 | [`Windows.history`](Reach.lean#L371) | [L183](CONTROL.txt#L183) |
| 74 | [`Windows.past`](Reach.lean#L375) ★ | [L184](CONTROL.txt#L184) |
| 75 | [`Windows.predict`](Reach.lean#L381) ★ | [L185](CONTROL.txt#L185) |
| 76 | [`Windows.uniform`](Reach.lean#L399) | [L186](CONTROL.txt#L186) |
| 77 | [`Windows.together`](Reach.lean#L419) | [L187](CONTROL.txt#L187) |
| 78 | [`Windows.simultaneous`](Reach.lean#L432) ★ | [L188](CONTROL.txt#L188) |
| 79 | [`Windows.cutoff`](Reach.lean#L438) | [L189](CONTROL.txt#L189) |
| 80 | [`Windows.spatial`](Reach.lean#L447) | [L190](CONTROL.txt#L190) |
| 81 | [`Windows.interchange`](Reach.lean#L459) ★ | [L191](CONTROL.txt#L191) |
| 82 | [`Profile.positive`](Reach.lean#L489) | [L192](CONTROL.txt#L192) |
| 83 | [`Profile.before`](Reach.lean#L491) | [L193](CONTROL.txt#L193) |
| 84 | [`Line.full_gate`](Reach.lean#L521) | [L194](CONTROL.txt#L194) |
| 85 | [`Line.probes`](Reach.lean#L526) | [L195](CONTROL.txt#L195) |
| 86 | [`Wire.single`](Reach.lean#L540) | [L196](CONTROL.txt#L196) |
| 87 | [`Wire.charge`](Reach.lean#L550) | [L197](CONTROL.txt#L197) |
| 88 | [`Line.allowance`](Reach.lean#L576) | [L198](CONTROL.txt#L198) |
| 89 | [`Line.budget`](Reach.lean#L585) | [L199](CONTROL.txt#L199) |
| 90 | [`Line.finite_time`](Reach.lean#L593) | [L200](CONTROL.txt#L200) |
| 91 | [`Line.recover`](Reach.lean#L628) ★ | [L201](CONTROL.txt#L201) |
| 92 | [`Line.error`](Reach.lean#L638) ★ | [L202](CONTROL.txt#L202) |
| 93 | [`Line.decode`](Reach.lean#L655) ★ | [L203](CONTROL.txt#L203) |
| 94 | [`Profile.block`](Reach.lean#L677) | [L204](CONTROL.txt#L204) |
| 95 | [`Profile.linear`](Reach.lean#L691) | [L205](CONTROL.txt#L205) |
| 96 | [`Profile.gradient`](Reach.lean#L704) ★ | [L206](CONTROL.txt#L206) |
| 97 | [`Observer.survey`](Reach.lean#L741) ★ | [L207](CONTROL.txt#L207) |
| 98 | [`Line.test`](Reach.lean#L788) | [L208](CONTROL.txt#L208) |
| 99 | [`Line.loss`](Reach.lean#L813) ★ | [L209](CONTROL.txt#L209) |

## ClockChain

§§ 9, 17–20 · 反射链和单钟判据 · Exchange chain and the profile criterion

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 100 | [`CellData.sphere_mass`](ClockChain.lean#L30) | [L212](CONTROL.txt#L212) |
| 101 | [`CellData.radius_pos`](ClockChain.lean#L37) | [L213](CONTROL.txt#L213) |
| 102 | [`CellData.atRest_mass`](ClockChain.lean#L40) | [L214](CONTROL.txt#L214) |
| 103 | [`Ticks.increment`](ClockChain.lean#L58) | [L215](CONTROL.txt#L215) |
| 104 | [`Rail.interval`](ClockChain.lean#L72) | [L216](CONTROL.txt#L216) |
| 105 | [`Rail.range`](ClockChain.lean#L83) | [L217](CONTROL.txt#L217) |
| 106 | [`Rail.positive`](ClockChain.lean#L88) | [L218](CONTROL.txt#L218) |
| 107 | [`Rail.square`](ClockChain.lean#L92) | [L219](CONTROL.txt#L219) |
| 108 | [`Rail.duration`](ClockChain.lean#L99) | [L220](CONTROL.txt#L220) |
| 109 | [`Rail.frequency`](ClockChain.lean#L118) | [L221](CONTROL.txt#L221) |
| 110 | [`Rail.angle`](ClockChain.lean#L125) | [L222](CONTROL.txt#L222) |
| 111 | [`Rail.Exchanges.closed`](ClockChain.lean#L169) | [L223](CONTROL.txt#L223) |
| 112 | [`Rail.Exchanges.gate`](ClockChain.lean#L171) | [L224](CONTROL.txt#L224) |
| 113 | [`Rail.Exchanges.order`](ClockChain.lean#L176) | [L225](CONTROL.txt#L225) |
| 114 | [`Rail.Exchanges.terminal`](ClockChain.lean#L184) | [L226](CONTROL.txt#L226) |
| 115 | [`Rail.horizon`](ClockChain.lean#L206) | [L227](CONTROL.txt#L227) |
| 116 | [`Rail.exact_mass`](ClockChain.lean#L221) | [L228](CONTROL.txt#L228) |
| 117 | [`Rail.metered`](ClockChain.lean#L224) | [L229](CONTROL.txt#L229) |
| 118 | [`Rail.criterion`](ClockChain.lean#L231) ★ | [L230](CONTROL.txt#L230) |
| 119 | [`Rail.fixes`](ClockChain.lean#L258) | [L231](CONTROL.txt#L231) |
| 120 | [`Rail.erased`](ClockChain.lean#L267) | [L232](CONTROL.txt#L232) |
| 121 | [`Rail.record`](ClockChain.lean#L273) | [L233](CONTROL.txt#L233) |
| 122 | [`Rail.mirror`](ClockChain.lean#L285) | [L234](CONTROL.txt#L234) |
| 123 | [`Rail.r2`](ClockChain.lean#L306) | [L235](CONTROL.txt#L235) |
| 124 | [`Rail.d0`](ClockChain.lean#L309) | [L236](CONTROL.txt#L236) |
| 125 | [`Rail.d1`](ClockChain.lean#L314) | [L237](CONTROL.txt#L237) |
| 126 | [`Rail.intensity`](ClockChain.lean#L322) | [L238](CONTROL.txt#L238) |
| 127 | [`Rail.populations`](ClockChain.lean#L364) | [L239](CONTROL.txt#L239) |
| 128 | [`Rail.constant`](ClockChain.lean#L380) ★ | [L240](CONTROL.txt#L240) |
| 129 | [`Rail.paired`](ClockChain.lean#L403) ★ | [L241](CONTROL.txt#L241) |
| 130 | [`Rail.short`](ClockChain.lean#L421) ★ | [L242](CONTROL.txt#L242) |
| 131 | [`Rail.high`](ClockChain.lean#L454) | [L243](CONTROL.txt#L243) |
| 132 | [`Rail.full`](ClockChain.lean#L460) | [L244](CONTROL.txt#L244) |
| 133 | [`Rail.unbounded`](ClockChain.lean#L471) ★ | [L245](CONTROL.txt#L245) |

## ClockGravity

§§ 42, 45, 48 · 量子比特与压强 · Qubit and pressure

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 134 | [`Circuit.herm`](ClockGravity.lean#L28) | [L248](CONTROL.txt#L248) |
| 135 | [`Circuit.product`](ClockGravity.lean#L33) | [L249](CONTROL.txt#L249) |
| 136 | [`Circuit.plus`](ClockGravity.lean#L38) | [L250](CONTROL.txt#L250) |
| 137 | [`Circuit.real`](ClockGravity.lean#L43) | [L251](CONTROL.txt#L251) |
| 138 | [`Circuit.one`](ClockGravity.lean#L47) | [L252](CONTROL.txt#L252) |
| 139 | [`Circuit.operator`](ClockGravity.lean#L51) | [L253](CONTROL.txt#L253) |
| 140 | [`Circuit.average`](ClockGravity.lean#L58) | [L254](CONTROL.txt#L254) |
| 141 | [`Circuit.squares`](ClockGravity.lean#L80) | [L255](CONTROL.txt#L255) |
| 142 | [`Circuit.scaled`](ClockGravity.lean#L87) | [L256](CONTROL.txt#L256) |
| 143 | [`Circuit.sum`](ClockGravity.lean#L92) | [L257](CONTROL.txt#L257) |
| 144 | [`Circuit.shared`](ClockGravity.lean#L97) | [L258](CONTROL.txt#L258) |
| 145 | [`Circuit.parts`](ClockGravity.lean#L106) | [L259](CONTROL.txt#L259) |
| 146 | [`Circuit.together`](ClockGravity.lean#L124) | [L260](CONTROL.txt#L260) |
| 147 | [`Circuit.same_levels`](ClockGravity.lean#L131) | [L261](CONTROL.txt#L261) |
| 148 | [`Circuit.readings`](ClockGravity.lean#L137) | [L262](CONTROL.txt#L262) |
| 149 | [`Circuit.fluctuations`](ClockGravity.lean#L154) | [L263](CONTROL.txt#L263) |
| 150 | [`Circuit.noise`](ClockGravity.lean#L163) ★ | [L264](CONTROL.txt#L264) |
| 151 | [`Circuit.virtual`](ClockGravity.lean#L193) | [L265](CONTROL.txt#L265) |
| 152 | [`Circuit.Cosmos.torque`](ClockGravity.lean#L221) | [L266](CONTROL.txt#L266) |
| 153 | [`Circuit.Cosmos.norm`](ClockGravity.lean#L225) | [L267](CONTROL.txt#L267) |
| 154 | [`Circuit.Cosmos.legal`](ClockGravity.lean#L228) | [L268](CONTROL.txt#L268) |
| 155 | [`Circuit.Cosmos.latitude`](ClockGravity.lean#L233) | [L269](CONTROL.txt#L269) |
| 156 | [`Circuit.Cosmos.reading`](ClockGravity.lean#L255) | [L270](CONTROL.txt#L270) |
| 157 | [`Circuit.Cosmos.invariant`](ClockGravity.lean#L259) | [L271](CONTROL.txt#L271) |
| 158 | [`Circuit.Cosmos.law`](ClockGravity.lean#L266) ★ | [L272](CONTROL.txt#L272) |
| 159 | [`Circuit.Cosmos.signed`](ClockGravity.lean#L279) | [L273](CONTROL.txt#L273) |
| 160 | [`Circuit.Cosmos.balance`](ClockGravity.lean#L302) | [L274](CONTROL.txt#L274) |
| 161 | [`Circuit.Cosmos.match_source`](ClockGravity.lean#L310) | [L275](CONTROL.txt#L275) |
| 162 | [`Circuit.Cosmos.region`](ClockGravity.lean#L321) | [L276](CONTROL.txt#L276) |
| 163 | [`Circuit.Cosmos.forecast`](ClockGravity.lean#L326) | [L277](CONTROL.txt#L277) |
| 164 | [`Circuit.Cosmos.transfer`](ClockGravity.lean#L331) ★ | [L278](CONTROL.txt#L278) |
| 165 | [`Circuit.Cosmos.rigid`](ClockGravity.lean#L340) | [L279](CONTROL.txt#L279) |
| 166 | [`Circuit.Cosmos.work`](ClockGravity.lean#L344) ★ | [L280](CONTROL.txt#L280) |
| 167 | [`Circuit.trial`](ClockGravity.lean#L363) | [L281](CONTROL.txt#L281) |
| 168 | [`Circuit.calibration`](ClockGravity.lean#L371) ★ | [L282](CONTROL.txt#L282) |
| 169 | [`Circuit.Cosmos.speed`](ClockGravity.lean#L387) | [L283](CONTROL.txt#L283) |
| 170 | [`Circuit.Cosmos.experiment`](ClockGravity.lean#L402) ★ | [L284](CONTROL.txt#L284) |

## QuantumRecord

§§ 39–44, 47–48 · 标记、最优收益与圆球 · Marker, optimum and sphere

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 171 | [`Tag.upper`](QuantumRecord.lean#L26) | [L287](CONTROL.txt#L287) |
| 172 | [`Tag.exact_gain`](QuantumRecord.lean#L49) | [L288](CONTROL.txt#L288) |
| 173 | [`Tag.value`](QuantumRecord.lean#L60) | [L289](CONTROL.txt#L289) |
| 174 | [`Tag.Run.overlap`](QuantumRecord.lean#L97) | [L290](CONTROL.txt#L290) |
| 175 | [`Tag.Run.gain`](QuantumRecord.lean#L106) | [L291](CONTROL.txt#L291) |
| 176 | [`Tag.Run.history`](QuantumRecord.lean#L112) ★ | [L292](CONTROL.txt#L292) |
| 177 | [`Tag.Plate.twice`](QuantumRecord.lean#L152) | [L293](CONTROL.txt#L293) |
| 178 | [`Tag.Plate.symmetric`](QuantumRecord.lean#L155) | [L294](CONTROL.txt#L294) |
| 179 | [`Tag.Plate.orthogonal`](QuantumRecord.lean#L158) | [L295](CONTROL.txt#L295) |
| 180 | [`Tag.Plate.scalar`](QuantumRecord.lean#L161) | [L296](CONTROL.txt#L296) |
| 181 | [`Tag.Plate.bounds`](QuantumRecord.lean#L166) | [L297](CONTROL.txt#L297) |
| 182 | [`Tag.Plate.equal`](QuantumRecord.lean#L174) | [L298](CONTROL.txt#L298) |
| 183 | [`Tag.Plate.amplitude`](QuantumRecord.lean#L177) | [L299](CONTROL.txt#L299) |
| 184 | [`Tag.Plate.read`](QuantumRecord.lean#L183) | [L300](CONTROL.txt#L300) |
| 185 | [`Tag.Plate.recover`](QuantumRecord.lean#L187) | [L301](CONTROL.txt#L301) |
| 186 | [`Tag.Plate.mixed`](QuantumRecord.lean#L216) | [L302](CONTROL.txt#L302) |
| 187 | [`Tag.Plate.persistent`](QuantumRecord.lean#L229) | [L303](CONTROL.txt#L303) |
| 188 | [`Tag.Plate.acts`](QuantumRecord.lean#L263) | [L304](CONTROL.txt#L304) |
| 189 | [`Tag.Plate.self`](QuantumRecord.lean#L267) | [L305](CONTROL.txt#L305) |
| 190 | [`Tag.Plate.mean`](QuantumRecord.lean#L271) | [L306](CONTROL.txt#L306) |
| 191 | [`Tag.Plate.reduce`](QuantumRecord.lean#L278) | [L307](CONTROL.txt#L307) |
| 192 | [`Tag.Plate.diagonal`](QuantumRecord.lean#L287) | [L308](CONTROL.txt#L308) |
| 193 | [`Tag.Plate.infer_mean`](QuantumRecord.lean#L294) | [L309](CONTROL.txt#L309) |
| 194 | [`Tag.Plate.no_split`](QuantumRecord.lean#L299) | [L310](CONTROL.txt#L310) |
| 195 | [`Tag.Plate.product`](QuantumRecord.lean#L317) | [L311](CONTROL.txt#L311) |
| 196 | [`Tag.Plate.plus`](QuantumRecord.lean#L325) | [L312](CONTROL.txt#L312) |
| 197 | [`Tag.Plate.identity`](QuantumRecord.lean#L333) | [L313](CONTROL.txt#L313) |
| 198 | [`Tag.Plate.rescale`](QuantumRecord.lean#L335) | [L314](CONTROL.txt#L314) |
| 199 | [`Tag.Plate.sum`](QuantumRecord.lean#L345) | [L315](CONTROL.txt#L315) |
| 200 | [`Tag.Plate.squares`](QuantumRecord.lean#L349) | [L316](CONTROL.txt#L316) |
| 201 | [`Tag.Plate.scaled`](QuantumRecord.lean#L355) | [L317](CONTROL.txt#L317) |
| 202 | [`Tag.Plate.shared`](QuantumRecord.lean#L358) | [L318](CONTROL.txt#L318) |
| 203 | [`Tag.Plate.parts`](QuantumRecord.lean#L388) | [L319](CONTROL.txt#L319) |
| 204 | [`Tag.Plate.measured`](QuantumRecord.lean#L397) | [L320](CONTROL.txt#L320) |
| 205 | [`Tag.Plate.source`](QuantumRecord.lean#L403) | [L321](CONTROL.txt#L321) |
| 206 | [`Tag.Plate.split`](QuantumRecord.lean#L409) | [L322](CONTROL.txt#L322) |
| 207 | [`Tag.Plate.coincidence`](QuantumRecord.lean#L421) | [L323](CONTROL.txt#L323) |
| 208 | [`Tag.Plate.size`](QuantumRecord.lean#L425) | [L324](CONTROL.txt#L324) |
| 209 | [`Tag.Reading.equal`](QuantumRecord.lean#L466) | [L325](CONTROL.txt#L325) |
| 210 | [`Tag.Reading.intensity`](QuantumRecord.lean#L469) | [L326](CONTROL.txt#L326) |
| 211 | [`Tag.Reading.sum`](QuantumRecord.lean#L473) | [L327](CONTROL.txt#L327) |
| 212 | [`Tag.Reading.fraction`](QuantumRecord.lean#L477) | [L328](CONTROL.txt#L328) |
| 213 | [`Tag.Reading.prediction`](QuantumRecord.lean#L484) | [L329](CONTROL.txt#L329) |
| 214 | [`Tag.Reading.interval`](QuantumRecord.lean#L488) | [L330](CONTROL.txt#L330) |
| 215 | [`Tag.Reading.iff_transfer`](QuantumRecord.lean#L492) ★ | [L331](CONTROL.txt#L331) |
| 216 | [`Tag.Reading.iff_rigid`](QuantumRecord.lean#L506) | [L332](CONTROL.txt#L332) |
| 217 | [`Tag.Lab.marked`](QuantumRecord.lean#L539) | [L333](CONTROL.txt#L333) |
| 218 | [`Tag.Lab.gain`](QuantumRecord.lean#L547) | [L334](CONTROL.txt#L334) |
| 219 | [`Tag.Lab.law`](QuantumRecord.lean#L551) ★ | [L335](CONTROL.txt#L335) |
| 220 | [`Tag.Lab.ratio`](QuantumRecord.lean#L557) | [L336](CONTROL.txt#L336) |
| 221 | [`Tag.Lab.fixed`](QuantumRecord.lean#L561) | [L337](CONTROL.txt#L337) |
| 222 | [`Tag.Sphere.bound`](QuantumRecord.lean#L596) ★ | [L338](CONTROL.txt#L338) |
| 223 | [`Tag.Sphere.calibrate`](QuantumRecord.lean#L609) | [L339](CONTROL.txt#L339) |
| 224 | [`Tag.Sphere.positive`](QuantumRecord.lean#L618) | [L340](CONTROL.txt#L340) |
| 225 | [`Tag.Sphere.forecast`](QuantumRecord.lean#L624) ★ | [L341](CONTROL.txt#L341) |
| 226 | [`Tag.Sphere.transfer`](QuantumRecord.lean#L632) ★ | [L342](CONTROL.txt#L342) |
| 227 | [`Tag.Sphere.rigid`](QuantumRecord.lean#L639) | [L343](CONTROL.txt#L343) |
| 228 | [`Tag.Sphere.polarization`](QuantumRecord.lean#L663) | [L344](CONTROL.txt#L344) |
| 229 | [`Tag.Sphere.load`](QuantumRecord.lean#L673) | [L345](CONTROL.txt#L345) |
| 230 | [`Tag.Sphere.work`](QuantumRecord.lean#L680) | [L346](CONTROL.txt#L346) |

## ClockBranch

§§ 48–54 · 闭合解的唯一性与分叉 · Closed solutions and branching

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 231 | [`Fork.gainD`](ClockBranch.lean#L28) | [L349](CONTROL.txt#L349) |
| 232 | [`Fork.onset`](ClockBranch.lean#L31) | [L350](CONTROL.txt#L350) |
| 233 | [`Fork.baseD`](ClockBranch.lean#L52) | [L351](CONTROL.txt#L351) |
| 234 | [`Fork.smooth_join`](ClockBranch.lean#L71) | [L352](CONTROL.txt#L352) |
| 235 | [`Fork.Direction.sign`](ClockBranch.lean#L113) ★ | [L353](CONTROL.txt#L353) |
| 236 | [`Fork.Direction.size`](ClockBranch.lean#L115) | [L354](CONTROL.txt#L354) |
| 237 | [`Fork.Direction.square`](ClockBranch.lean#L117) | [L355](CONTROL.txt#L355) |
| 238 | [`Fork.Direction.jet`](ClockBranch.lean#L123) | [L356](CONTROL.txt#L356) |
| 239 | [`Fork.Direction.motion`](ClockBranch.lean#L139) | [L357](CONTROL.txt#L357) |
| 240 | [`Fork.Direction.acceleration`](ClockBranch.lean#L144) | [L358](CONTROL.txt#L358) |
| 241 | [`Fork.Direction.speed`](ClockBranch.lean#L149) | [L359](CONTROL.txt#L359) |
| 242 | [`Fork.Direction.onset`](ClockBranch.lean#L152) | [L360](CONTROL.txt#L360) |
| 243 | [`Fork.Direction.calibrated`](ClockBranch.lean#L155) | [L361](CONTROL.txt#L361) |
| 244 | [`Fork.Direction.energy`](ClockBranch.lean#L162) | [L362](CONTROL.txt#L362) |
| 245 | [`Fork.Direction.pressure`](ClockBranch.lean#L167) | [L363](CONTROL.txt#L363) |
| 246 | [`Fork.Direction.normal`](ClockBranch.lean#L191) | [L364](CONTROL.txt#L364) |
| 247 | [`Fork.Direction.tensor`](ClockBranch.lean#L198) | [L365](CONTROL.txt#L365) |
| 248 | [`Fork.Direction.margin`](ClockBranch.lean#L203) | [L366](CONTROL.txt#L366) |
| 249 | [`Fork.Direction.dominant`](ClockBranch.lean#L212) | [L367](CONTROL.txt#L367) |
| 250 | [`Fork.Direction.integrate`](ClockBranch.lean#L233) | [L368](CONTROL.txt#L368) |
| 251 | [`Fork.Direction.response`](ClockBranch.lean#L243) | [L369](CONTROL.txt#L369) |
| 252 | [`Fork.Direction.pace`](ClockBranch.lean#L254) | [L370](CONTROL.txt#L370) |
| 253 | [`Fork.Direction.advances`](ClockBranch.lean#L259) ★ | [L371](CONTROL.txt#L371) |
| 254 | [`Fork.Direction.modulus`](ClockBranch.lean#L267) | [L372](CONTROL.txt#L372) |
| 255 | [`Fork.Direction.phase`](ClockBranch.lean#L270) | [L373](CONTROL.txt#L373) |
| 256 | [`Fork.Direction.component`](ClockBranch.lean#L296) | [L374](CONTROL.txt#L374) |
| 257 | [`Fork.Direction.normalization`](ClockBranch.lean#L300) | [L375](CONTROL.txt#L375) |
| 258 | [`Fork.Direction.live`](ClockBranch.lean#L314) | [L376](CONTROL.txt#L376) |
| 259 | [`Fork.Direction.flagged`](ClockBranch.lean#L319) | [L377](CONTROL.txt#L377) |
| 260 | [`Fork.Direction.step`](ClockBranch.lean#L349) | [L378](CONTROL.txt#L378) |
| 261 | [`Fork.Direction.population`](ClockBranch.lean#L382) | [L379](CONTROL.txt#L379) |
| 262 | [`Fork.Direction.signal`](ClockBranch.lean#L386) | [L380](CONTROL.txt#L380) |
| 263 | [`Fork.Direction.load`](ClockBranch.lean#L393) | [L381](CONTROL.txt#L381) |
| 264 | [`Fork.Three.size`](ClockBranch.lean#L430) | [L382](CONTROL.txt#L382) |
| 265 | [`Fork.Three.orth`](ClockBranch.lean#L431) | [L383](CONTROL.txt#L383) |
| 266 | [`Fork.Three.project`](ClockBranch.lean#L458) | [L384](CONTROL.txt#L384) |
| 267 | [`Fork.Three.weight`](ClockBranch.lean#L465) | [L385](CONTROL.txt#L385) |
| 268 | [`Fork.Three.mark`](ClockBranch.lean#L470) | [L386](CONTROL.txt#L386) |
| 269 | [`Fork.Direction.dwell`](ClockBranch.lean#L515) | [L387](CONTROL.txt#L387) |
| 270 | [`Fork.Direction.departed`](ClockBranch.lean#L529) | [L388](CONTROL.txt#L388) |
| 271 | [`Fork.split`](ClockBranch.lean#L549) | [L389](CONTROL.txt#L389) |
| 272 | [`Fork.merge`](ClockBranch.lean#L558) | [L390](CONTROL.txt#L390) |
| 273 | [`Fork.no_history`](ClockBranch.lean#L568) | [L391](CONTROL.txt#L391) |
| 274 | [`Fork.obstruction`](ClockBranch.lean#L577) ★ | [L392](CONTROL.txt#L392) |
| 275 | [`Fork.concrete`](ClockBranch.lean#L586) ★ | [L393](CONTROL.txt#L393) |
| 276 | [`Fork.Direction.arm_variance`](ClockBranch.lean#L604) | [L394](CONTROL.txt#L394) |
| 277 | [`Fork.Direction.active`](ClockBranch.lean#L617) ★ | [L395](CONTROL.txt#L395) |
| 278 | [`Fork.Direction.signed`](ClockBranch.lean#L633) | [L396](CONTROL.txt#L396) |
| 279 | [`Fork.Direction.match_field`](ClockBranch.lean#L639) ★ | [L397](CONTROL.txt#L397) |
| 280 | [`Fork.Direction.mass`](ClockBranch.lean#L670) | [L398](CONTROL.txt#L398) |
| 281 | [`Fork.Direction.rate`](ClockBranch.lean#L675) ★ | [L399](CONTROL.txt#L399) |
| 282 | [`Fork.Direction.run_cost`](ClockBranch.lean#L683) ★ | [L400](CONTROL.txt#L400) |
| 283 | [`Fork.Direction.changes`](ClockBranch.lean#L700) ★ | [L401](CONTROL.txt#L401) |
| 284 | [`Fork.virtual_force`](ClockBranch.lean#L718) | [L402](CONTROL.txt#L402) |
| 285 | [`Fork.rough`](ClockBranch.lean#L725) ★ | [L403](CONTROL.txt#L403) |
| 286 | [`Tag.Sphere.regular`](ClockBranch.lean#L766) | [L404](CONTROL.txt#L404) |
| 287 | [`Tag.Sphere.reduce`](ClockBranch.lean#L776) | [L405](CONTROL.txt#L405) |
| 288 | [`Tag.Sphere.geometry`](ClockBranch.lean#L793) | [L406](CONTROL.txt#L406) |
| 289 | [`Tag.Sphere.drive`](ClockBranch.lean#L820) | [L407](CONTROL.txt#L407) |
| 290 | [`Tag.Sphere.records`](ClockBranch.lean#L841) | [L408](CONTROL.txt#L408) |
| 291 | [`Tag.Sphere.history`](ClockBranch.lean#L847) ★ | [L409](CONTROL.txt#L409) |
| 292 | [`Tag.Sphere.same_time`](ClockBranch.lean#L870) ★ | [L410](CONTROL.txt#L410) |
| 293 | [`Tag.Sphere.operator_cap`](ClockBranch.lean#L887) | [L411](CONTROL.txt#L411) |
| 294 | [`Tag.Sphere.lower`](ClockBranch.lean#L921) | [L412](CONTROL.txt#L412) |
| 295 | [`Tag.Sphere.strength`](ClockBranch.lean#L932) | [L413](CONTROL.txt#L413) |
| 296 | [`Tag.Sphere.compact`](ClockBranch.lean#L947) | [L414](CONTROL.txt#L414) |
| 297 | [`Fork.Direction.spatial`](ClockBranch.lean#L972) | [L415](CONTROL.txt#L415) |
| 298 | [`Fork.Direction.bounded`](ClockBranch.lean#L978) ★ | [L416](CONTROL.txt#L416) |
| 299 | [`Fork.obstruction_at_rest`](ClockBranch.lean#L984) ★ | [L417](CONTROL.txt#L417) |
| 300 | [`Fork.stationary`](ClockBranch.lean#L1020) | [L418](CONTROL.txt#L418) |
| 301 | [`Fork.linearD`](ClockBranch.lean#L1023) | [L419](CONTROL.txt#L419) |
| 302 | [`Fork.smooth`](ClockBranch.lean#L1040) | [L420](CONTROL.txt#L420) |
| 303 | [`Fork.fixed_spatial`](ClockBranch.lean#L1047) | [L421](CONTROL.txt#L421) |
| 304 | [`Fork.rigid`](ClockBranch.lean#L1071) ★ | [L422](CONTROL.txt#L422) |

## ClockAxes

§§ 55–67 · 三轴动力学、扫描与有限性 · Three axes, scans and integrability

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 305 | [`Rulers.Rule.recover`](ClockAxes.lean#L50) ★ | [L425](CONTROL.txt#L425) |
| 306 | [`Rulers.Rule.mean`](ClockAxes.lean#L54) | [L426](CONTROL.txt#L426) |
| 307 | [`Rulers.Rule.directions`](ClockAxes.lean#L59) | [L427](CONTROL.txt#L427) |
| 308 | [`Rulers.Rule.still`](ClockAxes.lean#L64) | [L428](CONTROL.txt#L428) |
| 309 | [`Rulers.Rule.derivative`](ClockAxes.lean#L68) | [L429](CONTROL.txt#L429) |
| 310 | [`Rulers.Rule.virtual`](ClockAxes.lean#L88) ★ | [L430](CONTROL.txt#L430) |
| 311 | [`Rulers.measured`](ClockAxes.lean#L109) | [L431](CONTROL.txt#L431) |
| 312 | [`Rulers.allowed`](ClockAxes.lean#L115) | [L432](CONTROL.txt#L432) |
| 313 | [`Rulers.Periods.read`](ClockAxes.lean#L153) | [L433](CONTROL.txt#L433) |
| 314 | [`Rulers.Periods.value`](ClockAxes.lean#L156) | [L434](CONTROL.txt#L434) |
| 315 | [`Rulers.Periods.predict`](ClockAxes.lean#L163) | [L435](CONTROL.txt#L435) |
| 316 | [`Rulers.Periods.normal_read`](ClockAxes.lean#L167) | [L436](CONTROL.txt#L436) |
| 317 | [`Rulers.Periods.derivative`](ClockAxes.lean#L172) | [L437](CONTROL.txt#L437) |
| 318 | [`Rulers.Periods.physical`](ClockAxes.lean#L180) | [L438](CONTROL.txt#L438) |
| 319 | [`Rulers.Periods.pair`](ClockAxes.lean#L199) | [L439](CONTROL.txt#L439) |
| 320 | [`Rulers.Periods.positive`](ClockAxes.lean#L205) | [L440](CONTROL.txt#L440) |
| 321 | [`Rulers.Periods.einstein`](ClockAxes.lean#L211) ★ | [L441](CONTROL.txt#L441) |
| 322 | [`Rulers.Periods.periods`](ClockAxes.lean#L221) ★ | [L442](CONTROL.txt#L442) |
| 323 | [`Rulers.Periods.work`](ClockAxes.lean#L227) | [L443](CONTROL.txt#L443) |
| 324 | [`Rulers.Periods.forecast`](ClockAxes.lean#L254) ★ | [L444](CONTROL.txt#L444) |
| 325 | [`Rulers.Periods.shear`](ClockAxes.lean#L266) | [L445](CONTROL.txt#L445) |
| 326 | [`Rulers.Periods.powered`](ClockAxes.lean#L278) ★ | [L446](CONTROL.txt#L446) |
| 327 | [`Rulers.Periods.no_rest`](ClockAxes.lean#L296) ★ | [L447](CONTROL.txt#L447) |
| 328 | [`Rulers.Periods.power`](ClockAxes.lean#L311) | [L448](CONTROL.txt#L448) |
| 329 | [`Rulers.Periods.velocity_bound`](ClockAxes.lean#L323) ★ | [L449](CONTROL.txt#L449) |
| 330 | [`Rulers.Periods.unique`](ClockAxes.lean#L350) | [L450](CONTROL.txt#L450) |
| 331 | [`Rulers.Periods.paths`](ClockAxes.lean#L372) | [L451](CONTROL.txt#L451) |
| 332 | [`Rulers.Periods.history`](ClockAxes.lean#L388) ★ | [L452](CONTROL.txt#L452) |
| 333 | [`Rulers.Launch.regular`](ClockAxes.lean#L432) | [L453](CONTROL.txt#L453) |
| 334 | [`Rulers.Launch.open_region`](ClockAxes.lean#L453) | [L454](CONTROL.txt#L454) |
| 335 | [`Rulers.Launch.solve`](ClockAxes.lean#L482) | [L455](CONTROL.txt#L455) |
| 336 | [`Rulers.Launch.unit`](ClockAxes.lean#L507) | [L456](CONTROL.txt#L456) |
| 337 | [`Rulers.Launch.rate`](ClockAxes.lean#L509) | [L457](CONTROL.txt#L457) |
| 338 | [`Rulers.Launch.Data.component`](ClockAxes.lean#L537) | [L458](CONTROL.txt#L458) |
| 339 | [`Rulers.Launch.Data.normalization`](ClockAxes.lean#L541) | [L459](CONTROL.txt#L459) |
| 340 | [`Rulers.Launch.Data.live`](ClockAxes.lean#L555) | [L460](CONTROL.txt#L460) |
| 341 | [`Rulers.Launch.Data.begins`](ClockAxes.lean#L561) | [L461](CONTROL.txt#L461) |
| 342 | [`Rulers.Launch.Data.step`](ClockAxes.lean#L568) | [L462](CONTROL.txt#L462) |
| 343 | [`Rulers.Launch.Data.sign`](ClockAxes.lean#L622) | [L463](CONTROL.txt#L463) |
| 344 | [`Rulers.Launch.Data.match_probe`](ClockAxes.lean#L625) | [L464](CONTROL.txt#L464) |
| 345 | [`Rulers.Launch.Data.ticking`](ClockAxes.lean#L633) ★ | [L465](CONTROL.txt#L465) |
| 346 | [`Rulers.Launch.balanced`](ClockAxes.lean#L672) | [L466](CONTROL.txt#L466) |
| 347 | [`Rulers.Launch.initial`](ClockAxes.lean#L681) | [L467](CONTROL.txt#L467) |
| 348 | [`Rulers.Launch.triaxial`](ClockAxes.lean#L689) | [L468](CONTROL.txt#L468) |
| 349 | [`Rulers.Launch.power`](ClockAxes.lean#L698) | [L469](CONTROL.txt#L469) |
| 350 | [`Rulers.Launch.unequal`](ClockAxes.lean#L724) ★ | [L470](CONTROL.txt#L470) |
| 351 | [`Rulers.Periods.calibrator`](ClockAxes.lean#L771) | [L471](CONTROL.txt#L471) |
| 352 | [`Rulers.Periods.separate`](ClockAxes.lean#L791) ★ | [L472](CONTROL.txt#L472) |
| 353 | [`Rulers.Survey.signal`](ClockAxes.lean#L848) | [L473](CONTROL.txt#L473) |
| 354 | [`Rulers.Survey.source`](ClockAxes.lean#L851) | [L474](CONTROL.txt#L474) |
| 355 | [`Rulers.Survey.trace`](ClockAxes.lean#L857) | [L475](CONTROL.txt#L475) |
| 356 | [`Rulers.Survey.local_value`](ClockAxes.lean#L861) | [L476](CONTROL.txt#L476) |
| 357 | [`Rulers.Survey.total`](ClockAxes.lean#L867) ★ | [L477](CONTROL.txt#L477) |
| 358 | [`Rulers.Survey.stationary`](ClockAxes.lean#L888) | [L478](CONTROL.txt#L478) |
| 359 | [`Rulers.Survey.static`](ClockAxes.lean#L892) ★ | [L479](CONTROL.txt#L479) |
| 360 | [`Rulers.Survey.scan`](ClockAxes.lean#L908) ★ | [L480](CONTROL.txt#L480) |
| 361 | [`Rulers.Survey.finite`](ClockAxes.lean#L917) ★ | [L481](CONTROL.txt#L481) |
| 362 | [`Rulers.Boundary.size`](ClockAxes.lean#L944) | [L482](CONTROL.txt#L482) |
| 363 | [`Rulers.Boundary.load`](ClockAxes.lean#L953) | [L483](CONTROL.txt#L483) |
| 364 | [`Rulers.Boundary.fraction`](ClockAxes.lean#L958) | [L484](CONTROL.txt#L484) |
| 365 | [`Rulers.Boundary.axial`](ClockAxes.lean#L970) | [L485](CONTROL.txt#L485) |
| 366 | [`Rulers.Boundary.active`](ClockAxes.lean#L977) | [L486](CONTROL.txt#L486) |
| 367 | [`Rulers.Boundary.cylinder_test`](ClockAxes.lean#L1001) ★ | [L487](CONTROL.txt#L487) |
| 368 | [`Rulers.Boundary.torus_test`](ClockAxes.lean#L1026) ★ | [L488](CONTROL.txt#L488) |

## CausalClock

§§ 16, 21–25 · 钟速、传播与延迟 · Lapse, causal cuts and delay

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 369 | [`Profile.estimate`](CausalClock.lean#L22) | [L491](CONTROL.txt#L491) |
| 370 | [`Profile.growth`](CausalClock.lean#L41) | [L492](CONTROL.txt#L492) |
| 371 | [`Profile.recurrent`](CausalClock.lean#L74) | [L493](CONTROL.txt#L493) |
| 372 | [`Profile.finite`](CausalClock.lean#L80) | [L494](CONTROL.txt#L494) |
| 373 | [`Line.necessary`](CausalClock.lean#L95) ★ | [L495](CONTROL.txt#L495) |
| 374 | [`Ticks.stamp_mem`](CausalClock.lean#L118) | [L496](CONTROL.txt#L496) |
| 375 | [`Ticks.positive`](CausalClock.lean#L124) | [L497](CONTROL.txt#L497) |
| 376 | [`Ticks.maximum`](CausalClock.lean#L127) | [L498](CONTROL.txt#L498) |
| 377 | [`Ticks.step_nn`](CausalClock.lean#L133) | [L499](CONTROL.txt#L499) |
| 378 | [`Ticks.total`](CausalClock.lean#L135) | [L500](CONTROL.txt#L500) |
| 379 | [`Chart.normal`](CausalClock.lean#L169) | [L501](CONTROL.txt#L501) |
| 380 | [`Chart.factor`](CausalClock.lean#L173) | [L502](CONTROL.txt#L502) |
| 381 | [`Chart.full_gate`](CausalClock.lean#L196) ★ | [L503](CONTROL.txt#L503) |
| 382 | [`Chart.probes`](CausalClock.lean#L201) | [L504](CONTROL.txt#L504) |
| 383 | [`Chart.local_bound`](CausalClock.lean#L214) | [L505](CONTROL.txt#L505) |
| 384 | [`Chart.allowance`](CausalClock.lean#L222) | [L506](CONTROL.txt#L506) |
| 385 | [`Chart.budget`](CausalClock.lean#L229) | [L507](CONTROL.txt#L507) |
| 386 | [`Chart.finite`](CausalClock.lean#L238) | [L508](CONTROL.txt#L508) |
| 387 | [`Chart.history`](CausalClock.lean#L274) ★ | [L509](CONTROL.txt#L509) |
| 388 | [`Chart.consequence`](CausalClock.lean#L279) | [L510](CONTROL.txt#L510) |
| 389 | [`Cone.reverse`](CausalClock.lean#L301) | [L511](CONTROL.txt#L511) |
| 390 | [`Cone.sum`](CausalClock.lean#L318) | [L512](CONTROL.txt#L512) |
| 391 | [`Cone.unit`](CausalClock.lean#L323) | [L513](CONTROL.txt#L513) |
| 392 | [`Cone.back`](CausalClock.lean#L329) | [L514](CONTROL.txt#L514) |
| 393 | [`Cone.time`](CausalClock.lean#L353) | [L515](CONTROL.txt#L515) |
| 394 | [`Cone.cut`](CausalClock.lean#L365) | [L516](CONTROL.txt#L516) |
| 395 | [`Cone.rev`](CausalClock.lean#L395) | [L517](CONTROL.txt#L517) |
| 396 | [`Cone.inert`](CausalClock.lean#L403) | [L518](CONTROL.txt#L518) |
| 397 | [`Cone.Relay.cone`](CausalClock.lean#L438) | [L519](CONTROL.txt#L519) |
| 398 | [`Cone.Relay.barrier`](CausalClock.lean#L445) ★ | [L520](CONTROL.txt#L520) |
| 399 | [`Cone.Relay.one`](CausalClock.lean#L456) | [L521](CONTROL.txt#L521) |
| 400 | [`Cone.Relay.stay`](CausalClock.lean#L470) | [L522](CONTROL.txt#L522) |
| 401 | [`Cone.Relay.equality`](CausalClock.lean#L491) | [L523](CONTROL.txt#L523) |
| 402 | [`Cone.Relay.precise`](CausalClock.lean#L520) ★ | [L524](CONTROL.txt#L524) |
| 403 | [`Cone.Relay.direct`](CausalClock.lean#L540) | [L525](CONTROL.txt#L525) |
| 404 | [`Cone.Relay.reverse`](CausalClock.lean#L551) | [L526](CONTROL.txt#L526) |
| 405 | [`Cone.Relay.history`](CausalClock.lean#L564) | [L527](CONTROL.txt#L527) |
| 406 | [`Cone.Relay.forward`](CausalClock.lean#L587) | [L528](CONTROL.txt#L528) |
| 407 | [`Cone.Relay.joint`](CausalClock.lean#L594) ★ | [L529](CONTROL.txt#L529) |
| 408 | [`Chart.more`](CausalClock.lean#L624) | [L530](CONTROL.txt#L530) |
| 409 | [`Chart.nonneg`](CausalClock.lean#L627) | [L531](CONTROL.txt#L531) |
| 410 | [`Chart.mono`](CausalClock.lean#L630) | [L532](CONTROL.txt#L532) |
| 411 | [`Chart.allocation`](CausalClock.lean#L638) | [L533](CONTROL.txt#L533) |
| 412 | [`Chart.shares`](CausalClock.lean#L650) | [L534](CONTROL.txt#L534) |
| 413 | [`Chart.under`](CausalClock.lean#L654) | [L535](CONTROL.txt#L535) |
| 414 | [`Chart.portion`](CausalClock.lean#L659) | [L536](CONTROL.txt#L536) |
| 415 | [`Chart.disjoint`](CausalClock.lean#L664) | [L537](CONTROL.txt#L537) |
| 416 | [`Chart.single`](CausalClock.lean#L675) | [L538](CONTROL.txt#L538) |
| 417 | [`Chart.preimage`](CausalClock.lean#L694) | [L539](CONTROL.txt#L539) |
| 418 | [`Chart.contrast`](CausalClock.lean#L724) | [L540](CONTROL.txt#L540) |
| 419 | [`Chart.minimum`](CausalClock.lean#L737) | [L541](CONTROL.txt#L541) |
| 420 | [`Cone.Relay.fits`](CausalClock.lean#L765) | [L542](CONTROL.txt#L542) |
| 421 | [`Cone.Relay.allotted`](CausalClock.lean#L772) | [L543](CONTROL.txt#L543) |
| 422 | [`Cone.Relay.accumulation`](CausalClock.lean#L785) | [L544](CONTROL.txt#L544) |
| 423 | [`Cone.Relay.long`](CausalClock.lean#L794) | [L545](CONTROL.txt#L545) |
| 424 | [`Cone.Relay.folded`](CausalClock.lean#L797) ★ | [L546](CONTROL.txt#L546) |
| 425 | [`Cone.Relay.localize`](CausalClock.lean#L800) | [L547](CONTROL.txt#L547) |
| 426 | [`Cone.Relay.forced`](CausalClock.lean#L824) | [L548](CONTROL.txt#L548) |
| 427 | [`Cone.Relay.price`](CausalClock.lean#L833) ★ | [L549](CONTROL.txt#L549) |
| 428 | [`Cone.Relay.loss`](CausalClock.lean#L859) ★ | [L550](CONTROL.txt#L550) |
| 429 | [`Cone.lorentz`](CausalClock.lean#L878) | [L551](CONTROL.txt#L551) |
| 430 | [`Cone.straight`](CausalClock.lean#L894) | [L552](CONTROL.txt#L552) |

## OpticalChain

§§ 26 · 光程判据的必要性 · Optical converse

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 431 | [`Rail.Optical.runs`](OpticalChain.lean#L36) | [L555](CONTROL.txt#L555) |
| 432 | [`Rail.Optical.short`](OpticalChain.lean#L39) | [L556](CONTROL.txt#L556) |
| 433 | [`Rail.Optical.price`](OpticalChain.lean#L45) | [L557](CONTROL.txt#L557) |
| 434 | [`Rail.Optical.load`](OpticalChain.lean#L58) | [L558](CONTROL.txt#L558) |
| 435 | [`Rail.Optical.equal_source`](OpticalChain.lean#L65) | [L559](CONTROL.txt#L559) |
| 436 | [`Rail.Optical.same_split`](OpticalChain.lean#L80) | [L560](CONTROL.txt#L560) |
| 437 | [`Rail.Optical.frequency`](OpticalChain.lean#L94) | [L561](CONTROL.txt#L561) |
| 438 | [`Rail.Optical.act`](OpticalChain.lean#L98) | [L562](CONTROL.txt#L562) |
| 439 | [`Rail.Optical.area`](OpticalChain.lean#L106) | [L563](CONTROL.txt#L563) |
| 440 | [`Rail.Optical.silent`](OpticalChain.lean#L138) | [L564](CONTROL.txt#L564) |
| 441 | [`Rail.Optical.stamp`](OpticalChain.lean#L140) | [L565](CONTROL.txt#L565) |
| 442 | [`Ticks.fixed`](OpticalChain.lean#L147) | [L566](CONTROL.txt#L566) |
| 443 | [`Rail.Optical.exact_profile`](OpticalChain.lean#L166) | [L567](CONTROL.txt#L567) |
| 444 | [`Rail.Optical.gates`](OpticalChain.lean#L201) | [L568](CONTROL.txt#L568) |
| 445 | [`Rail.Optical.criterion`](OpticalChain.lean#L223) ★ | [L569](CONTROL.txt#L569) |
| 446 | [`Rail.Optical.example_run`](OpticalChain.lean#L244) ★ | [L570](CONTROL.txt#L570) |

## Capture

§§ 27–29, 44, 47, 58, 64 · 隔离、记录和能量传递 · Isolation, records and totals

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 447 | [`Cone.EndChart.incoming`](Capture.lean#L44) | [L573](CONTROL.txt#L573) |
| 448 | [`Cone.EndChart.farther`](Capture.lean#L54) | [L574](CONTROL.txt#L574) |
| 449 | [`Cone.EndChart.increasing`](Capture.lean#L65) | [L575](CONTROL.txt#L575) |
| 450 | [`Cone.EndChart.tends`](Capture.lean#L70) | [L576](CONTROL.txt#L576) |
| 451 | [`Cone.EndChart.cauchy`](Capture.lean#L77) | [L577](CONTROL.txt#L577) |
| 452 | [`Cone.EndChart.projected`](Capture.lean#L112) | [L578](CONTROL.txt#L578) |
| 453 | [`Cone.EndChart.extreme`](Capture.lean#L126) | [L579](CONTROL.txt#L579) |
| 454 | [`Cone.Experiment.sample`](Capture.lean#L163) | [L580](CONTROL.txt#L580) |
| 455 | [`Cone.Signals.barriers`](Capture.lean#L222) | [L581](CONTROL.txt#L581) |
| 456 | [`Cone.Signals.exact_cut`](Capture.lean#L232) | [L582](CONTROL.txt#L582) |
| 457 | [`Cone.Signals.ceiling`](Capture.lean#L252) | [L583](CONTROL.txt#L583) |
| 458 | [`Cone.Signals.drift`](Capture.lean#L279) | [L584](CONTROL.txt#L584) |
| 459 | [`Cone.Signals.strength`](Capture.lean#L308) ★ | [L585](CONTROL.txt#L585) |
| 460 | [`Cone.Signals.conservation`](Capture.lean#L332) ★ | [L586](CONTROL.txt#L586) |
| 461 | [`Cone.Recorder.actual`](Capture.lean#L368) | [L587](CONTROL.txt#L587) |
| 462 | [`Cone.Recorder.decode`](Capture.lean#L376) | [L588](CONTROL.txt#L588) |
| 463 | [`Cone.Recorder.calibration`](Capture.lean#L379) ★ | [L589](CONTROL.txt#L589) |
| 464 | [`Cone.Recorder.direct`](Capture.lean#L383) | [L590](CONTROL.txt#L590) |
| 465 | [`Cone.Recorder.compare`](Capture.lean#L396) | [L591](CONTROL.txt#L591) |
| 466 | [`Cone.Recorder.round`](Capture.lean#L402) ★ | [L592](CONTROL.txt#L592) |
| 467 | [`Cone.Recorder.directional`](Capture.lean#L417) ★ | [L593](CONTROL.txt#L593) |
| 468 | [`Cone.Recorder.identity`](Capture.lean#L444) | [L594](CONTROL.txt#L594) |
| 469 | [`Cone.Recorder.all_directions`](Capture.lean#L448) | [L595](CONTROL.txt#L595) |
| 470 | [`Cone.Recorder.fixed_label`](Capture.lean#L453) | [L596](CONTROL.txt#L596) |
| 471 | [`Cone.Recorder.static`](Capture.lean#L466) ★ | [L597](CONTROL.txt#L597) |

## MatchedDrive

§§ 32–35 · 同一驱动与作用源 · Matching drive and source

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 472 | [`Matched.real`](MatchedDrive.lean#L32) | [L600](CONTROL.txt#L600) |
| 473 | [`Matched.prod`](MatchedDrive.lean#L35) | [L601](CONTROL.txt#L601) |
| 474 | [`Matched.times`](MatchedDrive.lean#L39) | [L602](CONTROL.txt#L602) |
| 475 | [`Matched.plus`](MatchedDrive.lean#L45) | [L603](CONTROL.txt#L603) |
| 476 | [`Matched.scale`](MatchedDrive.lean#L50) | [L604](CONTROL.txt#L604) |
| 477 | [`Matched.squares`](MatchedDrive.lean#L56) | [L605](CONTROL.txt#L605) |
| 478 | [`Matched.cross`](MatchedDrive.lean#L61) | [L606](CONTROL.txt#L606) |
| 479 | [`Matched.mean`](MatchedDrive.lean#L69) | [L607](CONTROL.txt#L607) |
| 480 | [`Matched.arms`](MatchedDrive.lean#L93) | [L608](CONTROL.txt#L608) |
| 481 | [`Matched.wired`](MatchedDrive.lean#L107) | [L609](CONTROL.txt#L609) |
| 482 | [`Matched.joint`](MatchedDrive.lean#L114) | [L610](CONTROL.txt#L610) |
| 483 | [`Matched.actual`](MatchedDrive.lean#L120) | [L611](CONTROL.txt#L611) |
| 484 | [`Matched.split`](MatchedDrive.lean#L125) | [L612](CONTROL.txt#L612) |
| 485 | [`Matched.levels`](MatchedDrive.lean#L138) | [L613](CONTROL.txt#L613) |
| 486 | [`Matched.trials`](MatchedDrive.lean#L155) | [L614](CONTROL.txt#L614) |
| 487 | [`Matched.match_driver`](MatchedDrive.lean#L162) ★ | [L615](CONTROL.txt#L615) |
| 488 | [`Matched.variance`](MatchedDrive.lean#L178) | [L616](CONTROL.txt#L616) |
| 489 | [`Matched.fluctuations`](MatchedDrive.lean#L185) | [L617](CONTROL.txt#L617) |
| 490 | [`Matched.live`](MatchedDrive.lean#L197) | [L618](CONTROL.txt#L618) |
| 491 | [`Matched.raised`](MatchedDrive.lean#L219) | [L619](CONTROL.txt#L619) |
| 492 | [`Matched.derivative`](MatchedDrive.lean#L223) | [L620](CONTROL.txt#L620) |
| 493 | [`Matched.delay`](MatchedDrive.lean#L229) | [L621](CONTROL.txt#L621) |
| 494 | [`Matched.end_phase`](MatchedDrive.lean#L232) | [L622](CONTROL.txt#L622) |
| 495 | [`Matched.shape`](MatchedDrive.lean#L236) | [L623](CONTROL.txt#L623) |
| 496 | [`Matched.midpoint`](MatchedDrive.lean#L246) | [L624](CONTROL.txt#L624) |
| 497 | [`Matched.allowed`](MatchedDrive.lean#L250) | [L625](CONTROL.txt#L625) |
| 498 | [`Matched.high`](MatchedDrive.lean#L260) | [L626](CONTROL.txt#L626) |
| 499 | [`Matched.low`](MatchedDrive.lean#L265) | [L627](CONTROL.txt#L627) |
| 500 | [`Matched.ticking`](MatchedDrive.lean#L272) | [L628](CONTROL.txt#L628) |
| 501 | [`Matched.differential`](MatchedDrive.lean#L282) | [L629](CONTROL.txt#L629) |
| 502 | [`Matched.matched`](MatchedDrive.lean#L290) ★ | [L630](CONTROL.txt#L630) |
| 503 | [`Matched.common`](MatchedDrive.lean#L304) | [L631](CONTROL.txt#L631) |
| 504 | [`Matched.read`](MatchedDrive.lean#L311) | [L632](CONTROL.txt#L632) |
| 505 | [`Matched.unitary`](MatchedDrive.lean#L316) | [L633](CONTROL.txt#L633) |
| 506 | [`Matched.early`](MatchedDrive.lean#L324) | [L634](CONTROL.txt#L634) |
| 507 | [`Matched.stable`](MatchedDrive.lean#L329) | [L635](CONTROL.txt#L635) |
| 508 | [`Matched.transfer`](MatchedDrive.lean#L343) | [L636](CONTROL.txt#L636) |
| 509 | [`Matched.reaction`](MatchedDrive.lean#L348) ★ | [L637](CONTROL.txt#L637) |
| 510 | [`Matched.finish`](MatchedDrive.lean#L362) | [L638](CONTROL.txt#L638) |
| 511 | [`Source.rescaled`](MatchedDrive.lean#L382) | [L639](CONTROL.txt#L639) |
| 512 | [`Source.principal`](MatchedDrive.lean#L392) | [L640](CONTROL.txt#L640) |

## Throat

§§ 30–38 · 指数钟速历程 · Exponential lapse history

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 513 | [`Throat.open_end`](Throat.lean#L31) | [L643](CONTROL.txt#L643) |
| 514 | [`Throat.escapes`](Throat.lean#L37) ★ | [L644](CONTROL.txt#L644) |
| 515 | [`Throat.lapse`](Throat.lean#L49) ★ | [L645](CONTROL.txt#L645) |
| 516 | [`Throat.tensor`](Throat.lean#L59) | [L646](CONTROL.txt#L646) |
| 517 | [`Throat.bounds`](Throat.lean#L80) | [L647](CONTROL.txt#L647) |
| 518 | [`Throat.positive`](Throat.lean#L86) | [L648](CONTROL.txt#L648) |
| 519 | [`Throat.size`](Throat.lean#L87) | [L649](CONTROL.txt#L649) |
| 520 | [`Throat.apart`](Throat.lean#L91) | [L650](CONTROL.txt#L650) |
| 521 | [`Throat.unbounded`](Throat.lean#L94) | [L651](CONTROL.txt#L651) |
| 522 | [`Throat.time`](Throat.lean#L97) | [L652](CONTROL.txt#L652) |
| 523 | [`Throat.position`](Throat.lean#L99) | [L653](CONTROL.txt#L653) |
| 524 | [`Throat.exact_gap`](Throat.lean#L103) ★ | [L654](CONTROL.txt#L654) |
| 525 | [`Throat.enclosed`](Throat.lean#L109) ★ | [L655](CONTROL.txt#L655) |
| 526 | [`Throat.cell_average`](Throat.lean#L117) ★ | [L656](CONTROL.txt#L656) |
| 527 | [`Throat.mass`](Throat.lean#L141) | [L657](CONTROL.txt#L657) |
| 528 | [`Throat.mean`](Throat.lean#L148) | [L658](CONTROL.txt#L658) |
| 529 | [`Throat.stress`](Throat.lean#L154) | [L659](CONTROL.txt#L659) |
| 530 | [`Throat.line`](Throat.lean#L170) ★ | [L660](CONTROL.txt#L660) |
| 531 | [`Throat.delay_pos`](Throat.lean#L188) | [L661](CONTROL.txt#L661) |
| 532 | [`Throat.half`](Throat.lean#L190) | [L662](CONTROL.txt#L662) |
| 533 | [`Throat.point`](Throat.lean#L193) | [L663](CONTROL.txt#L663) |
| 534 | [`Throat.progress`](Throat.lean#L198) | [L664](CONTROL.txt#L664) |
| 535 | [`Throat.limit`](Throat.lean#L209) | [L665](CONTROL.txt#L665) |
| 536 | [`Throat.road`](Throat.lean#L217) | [L666](CONTROL.txt#L666) |
| 537 | [`Throat.flight`](Throat.lean#L245) | [L667](CONTROL.txt#L667) |
| 538 | [`Throat.watch`](Throat.lean#L253) | [L668](CONTROL.txt#L668) |
| 539 | [`Throat.lasts`](Throat.lean#L257) | [L669](CONTROL.txt#L669) |
| 540 | [`Throat.warning`](Throat.lean#L263) ★ | [L670](CONTROL.txt#L670) |
| 541 | [`Throat.population`](Throat.lean#L291) | [L671](CONTROL.txt#L671) |
| 542 | [`Throat.available`](Throat.lean#L295) | [L672](CONTROL.txt#L672) |
| 543 | [`Throat.dual`](Throat.lean#L301) | [L673](CONTROL.txt#L673) |
| 544 | [`Throat.frequency`](Throat.lean#L314) | [L674](CONTROL.txt#L674) |
| 545 | [`Throat.effective`](Throat.lean#L318) | [L675](CONTROL.txt#L675) |
| 546 | [`Throat.active`](Throat.lean#L322) | [L676](CONTROL.txt#L676) |
| 547 | [`Throat.gate`](Throat.lean#L327) | [L677](CONTROL.txt#L677) |
| 548 | [`Throat.chronological`](Throat.lean#L383) | [L678](CONTROL.txt#L678) |
| 549 | [`Throat.position_rate`](Throat.lean#L394) | [L679](CONTROL.txt#L679) |
| 550 | [`Throat.opposite`](Throat.lean#L403) | [L680](CONTROL.txt#L680) |
| 551 | [`Throat.positive_area`](Throat.lean#L416) | [L681](CONTROL.txt#L681) |
| 552 | [`Throat.complete`](Throat.lean#L429) | [L682](CONTROL.txt#L682) |
| 553 | [`Throat.occupation`](Throat.lean#L439) | [L683](CONTROL.txt#L683) |
| 554 | [`Throat.driven`](Throat.lean#L461) | [L684](CONTROL.txt#L684) |
| 555 | [`Throat.real_time`](Throat.lean#L476) | [L685](CONTROL.txt#L685) |
| 556 | [`Throat.covering`](Throat.lean#L487) | [L686](CONTROL.txt#L686) |
| 557 | [`Throat.duration`](Throat.lean#L499) | [L687](CONTROL.txt#L687) |
| 558 | [`Throat.quiet`](Throat.lean#L505) | [L688](CONTROL.txt#L688) |
| 559 | [`Throat.dormant`](Throat.lean#L513) | [L689](CONTROL.txt#L689) |
| 560 | [`Throat.standby`](Throat.lean#L535) | [L690](CONTROL.txt#L690) |
| 561 | [`Throat.active_at_peak`](Throat.lean#L553) | [L691](CONTROL.txt#L691) |
| 562 | [`Throat.all_cells`](Throat.lean#L570) | [L692](CONTROL.txt#L692) |
| 563 | [`Throat.peak`](Throat.lean#L578) ★ | [L693](CONTROL.txt#L693) |
| 564 | [`Throat.outside`](Throat.lean#L582) ★ | [L694](CONTROL.txt#L694) |
| 565 | [`Throat.evolution`](Throat.lean#L605) ★ | [L695](CONTROL.txt#L695) |
| 566 | [`Throat.opening`](Throat.lean#L608) | [L696](CONTROL.txt#L696) |
| 567 | [`Throat.closing`](Throat.lean#L615) | [L697](CONTROL.txt#L697) |
| 568 | [`Throat.join`](Throat.lean#L624) ★ | [L698](CONTROL.txt#L698) |
| 569 | [`Throat.all_times`](Throat.lean#L629) | [L699](CONTROL.txt#L699) |
| 570 | [`Throat.stable_limit`](Throat.lean#L641) | [L700](CONTROL.txt#L700) |
| 571 | [`Throat.approaches`](Throat.lean#L667) | [L701](CONTROL.txt#L701) |
| 572 | [`Throat.valid`](Throat.lean#L690) | [L702](CONTROL.txt#L702) |
| 573 | [`Throat.terminal`](Throat.lean#L696) | [L703](CONTROL.txt#L703) |
| 574 | [`Throat.actual_schedule`](Throat.lean#L722) ★ | [L704](CONTROL.txt#L704) |
| 575 | [`Throat.finite_clock`](Throat.lean#L732) ★ | [L705](CONTROL.txt#L705) |
| 576 | [`Throat.optical_escape`](Throat.lean#L739) ★ | [L706](CONTROL.txt#L706) |
| 577 | [`Throat.obstruction`](Throat.lean#L749) ★ | [L707](CONTROL.txt#L707) |

## UniformTube

§§ 30–38 · 均匀钟速对照 · Uniform lapse comparison

| № | 定理 · Theorem | 公理 · Axioms |
|---:|---|---|
| 578 | [`Throat.Plain.captured`](UniformTube.lean#L30) | [L710](CONTROL.txt#L710) |
| 579 | [`Throat.Plain.early`](UniformTube.lean#L34) | [L711](CONTROL.txt#L711) |
| 580 | [`Throat.Plain.late`](UniformTube.lean#L38) | [L712](CONTROL.txt#L712) |
| 581 | [`Throat.Plain.length`](UniformTube.lean#L50) | [L713](CONTROL.txt#L713) |
| 582 | [`Throat.Plain.flight`](UniformTube.lean#L52) | [L714](CONTROL.txt#L714) |
| 583 | [`Throat.Plain.reflection`](UniformTube.lean#L87) | [L715](CONTROL.txt#L715) |
| 584 | [`Throat.Plain.turn`](UniformTube.lean#L91) | [L716](CONTROL.txt#L716) |
| 585 | [`Throat.Plain.silent`](UniformTube.lean#L103) | [L717](CONTROL.txt#L717) |
| 586 | [`Throat.Plain.isolated`](UniformTube.lean#L133) | [L718](CONTROL.txt#L718) |
| 587 | [`Throat.Plain.pilots`](UniformTube.lean#L167) | [L719](CONTROL.txt#L719) |
| 588 | [`Throat.Plain.finite_end`](UniformTube.lean#L184) | [L720](CONTROL.txt#L720) |
| 589 | [`Throat.Plain.pressure`](UniformTube.lean#L213) | [L721](CONTROL.txt#L721) |
| 590 | [`Throat.Plain.forever`](UniformTube.lean#L238) | [L722](CONTROL.txt#L722) |
| 591 | [`Throat.Plain.run`](UniformTube.lean#L241) | [L723](CONTROL.txt#L723) |
| 592 | [`Throat.Plain.continuous_limit`](UniformTube.lean#L247) | [L724](CONTROL.txt#L724) |
| 593 | [`Throat.Plain.resting`](UniformTube.lean#L255) | [L725](CONTROL.txt#L725) |
| 594 | [`Throat.Plain.all_units`](UniformTube.lean#L277) ★ | [L726](CONTROL.txt#L726) |
| 595 | [`Throat.Plain.comparison`](UniformTube.lean#L290) ★ | [L727](CONTROL.txt#L727) |
