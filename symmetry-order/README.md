# 称序守恒、引力质量与空间尺度

*Symmetry–order conservation, gravitational mass and spatial scale*

第 5.5 版预印本，2026 年 12 月 29 日。中英文各 480 页，页码对应，未经同行评议。

Preprint 5.5, 29 December 2026. Two page-aligned editions of 480 pages each. Not peer reviewed.

| 版本 · Edition | 正文 · Article | 排版源文件 · Source | 复查 · Review | 证明索引 · Proofs | 复验指南 · Guide |
| --- | --- | --- | --- | --- | --- |
| 中文 | [PDF](paper.pdf) · [在线阅读](paper.md) | [Typst](paper.typ) | [原始问题](REVIEW.md) | [2,219 项](verification/PROOFS.md) | [中文说明](verification/README.md) |
| English | [PDF](paper.en.pdf) · [Read online](paper.en.md) | [Typst](paper.en.typ) | [Original questions](REVIEW.en.md) | [2,219 entries](verification/PROOFS.en.md) | [English guide](verification/README.en.md) |

[双语证明导读 · Bilingual proof guide](verification/proof-map.html)　下载后在浏览器中打开，按 110 个主题逐步检查前提与依赖。Follow 110 topics in a downloaded copy to inspect the assumptions behind each proof.

[42 组离线实验 · 42 offline experiments](verification/explore.html)　用第 31 至 42 组比较分支历史、扫描校正、球帽误差、尘埃球和旧参照偏差。Cases 31–42 explore branching, corrected weights, the cap error, dust and reference drift. Keep the directory structure for links to local PDFs.

## 第 5.5 版　空间极限和引力做功 · Spatial limits and gravitational work

**读数能否保留？** 在测得局部响应、信号没有有限时的无穷来路、载流服从受检反馈律时，有限区域有可计算的强度界，可以恢复历史。远处的探测器仍可能收到固定站看不见的信号。两制备的称序和与可逆传输相容。

**Can the record survive?** A measured local response, exclusion of infinite causal paths in finite time and a tested current law give local bounds and history recovery. Moving probes can still detect signals invisible to fixed sites. The symmetry and order gains sum to a quantity preserved by reversible transport.

**能量如何确定？** 由标记读数、引力约束和独立标定，可在指定材料与测度下预报静态守恒量和非静态尺度关系。相同的瞬时几何与信息可对应相反功率。封闭真空、非紧空间和不同同时面分别检验正性、可积性与切片选择。

**What determines the energy?** The marker, gravitational constraint and independent calibration give a static conservation law and a dynamical scale relation for specified materials and measures. Equal instantaneous geometry and information can coexist with opposite powers. Closed vacuum, noncompact space and different simultaneity surfaces test positivity, integrability and slicing.

| 补论 · Supplement | 中文 | English | 检查 · Checks |
|---|---|---|---|
| I · 423–445 | [网络与历史](verification/NETWORK.md) · [141 页](verification/NETWORK.pdf) · [排版](verification/NETWORK.typ) | [Network and history](verification/NETWORK.en.md) · [141 pp.](verification/NETWORK.en.pdf) · [Source](verification/NETWORK.en.typ) | [745 proofs](verification/NETWORK.proofs.md) · [Lean log](verification/NETWORK.txt) · [实验 · Lab](verification/network.html) |
| J · 446–470 | [标定与尺度](verification/CALIBRATION.md) · [104 页](verification/CALIBRATION.pdf) · [排版](verification/CALIBRATION.typ) | [Calibration and scale](verification/CALIBRATION.en.md) · [104 pp.](verification/CALIBRATION.en.pdf) · [Source](verification/CALIBRATION.en.typ) | [313 proofs](verification/CALIBRATION.proofs.md) · [Lean log](verification/CALIBRATION.txt) · [实验 · Lab](verification/calibration.html) |

[177 项逐式对照 · 177 numbered claims](verification/APPENDICES-IJ.md) · [网络程序 · Network checks](verification/check_network.py) · [标定程序 · Calibration checks](verification/check_calibration.py)

两份补论新增 1,058 条命名定理。最终重放覆盖 854 个项目模块、22,148 个声明，含 15,143 个定理常量。两次重放有重叠，不相加。下载 HTML 后即可离线操作。

The two supplements add 1,058 named theorems. The final replay covers 22,148 declarations in 854 project modules, including 15,143 theorem constants. Replay counts overlap. Download the HTML files for offline use.

## 第 5.4 版　隔离能推出什么？ · How far does isolation take us?

新增[附录 H 对照表](verification/APPENDIX-H.md)覆盖主文第 407–422 页的 13 条定理、5 个反例和 46 条公式。补论把仪器的动力学和引力源放到同一个实验里，分别检验外口、接线、光程、标记制备和能量标定。

The [Appendix H guide](verification/APPENDIX-H.md) covers the 13 theorems, 5 counterexamples and 46 equations on pp. 407–422. The new supplement tests the drive and its gravitational source in the same experiment, separating the port, wiring, optical paths, marker preparation and energy calibration.

| 时钟、引力与称序守恒 · Clocks, gravity and symmetry–order conservation | 80 页 · 80 pages | 复验 · Verify |
| --- | --- | --- |
| 中文 | [PDF](verification/CONTROL.pdf) · [在线阅读](verification/CONTROL.md) · [Typst](verification/CONTROL.typ) | [核查步骤](verification/README.md) · [逐项证明](verification/CONTROL.proofs.md) |
| English | [PDF](verification/CONTROL.en.pdf) · [Read online](verification/CONTROL.en.md) · [Typst](verification/CONTROL.en.typ) | [Guide](verification/README.en.md) · [Full log](verification/CONTROL.txt) |

**局部作用与历史。** 装置、控制器和时钟的四臂期望值可由称序实验读出。在标定成立且时钟有正待机代价时，关闭偏置使局部速率受合源控制。对指定的近邻串行链，令 $W_n$ 表示第 $n$ 站源与钟速上界之积，$d_n$ 为相邻光程。取补论第 26 节的单位及协议类，保证每个兼容协议在有限时间内保留制备可辨性和称序和的充要条件为

$$
\sum_n W_n^{-1}=\infty\quad\lor\quad\sum_n d_n=\infty .
$$

**Local action and history.** The gains recover the means of four arms of the apparatus, controller and clock. With calibrated response and positive clock standby cost, closing the bias bounds the proper rate by the joint source. In the serial nearest-neighbor chain of supplement Section 26, $W_n$ combines the source and lapse bounds at station $n$ and $d_n$ is the optical link length. The displayed criterion is necessary and sufficient to protect distinguishability and the sum for **every** compatible protocol in finite recording time.

**从信息到引力。** 量子标记把收益转成归一化源。结合独立谱线、方向标定和法向约束，可预报闭球及三轴环面的总量与功率。式（752）给出所有方向静止时的整场结论。仅有物理隔离仍不足以保证历史唯一、空间可积或严格正的绝对总能量。封闭宇宙中两条历史能在时钟持续运行时汇合。

**From information to gravity.** A quantum marker converts gain into a normalized source. Independently measured levels, directional calibration and the normal constraint yield total and power predictions on a closed sphere and triaxial torus. Equation (752) treats a field at rest in every direction. Isolation alone cannot guarantee history uniqueness, spatial integrability or a strictly positive absolute energy. In a closed universe two histories can merge while the clock keeps advancing.

[离线交互实验 · Interactive lab](verification/control.html)　下载单个 HTML 文件即可切换中英文，改变时钟、标记、三轴速率与标定参数。Download the single HTML file to explore clocks, the marker, directional rates and calibration in either language.

[Lean 源码版本 · Source revision](https://github.com/beiyu252/papers/commit/43e792b250b6a40b0dc092dc4326bd4ea5122b41) · [核验程序 · Checker](verification/check_control.py) · [内核重放 · Kernel replay](verification/ControlAudit.lean) · [精确算例 · Exact cases](verification/control_cases.py) · [记录 · Results](verification/CONTROL.txt)

新增 13 个模块有 595 条具名定理。连同主库及此前三个补论模块，Lean 内核共重放 773 个模块中的 18,533 条声明。对 105 个根结论另查 3,909 条依赖路径和 1,630 项排除关系。这些数字按不同口径统计。物理假说需经实验检验。

There are 595 named results in 13 new modules. Including the main library and three previous supplement modules, the kernel replay covers 18,533 declarations in 773 modules. An additional audit checks 3,909 dependency paths and 1,630 exclusions for 105 roots. These counts overlap. Physical hypotheses remain subject to experiment.

## 第 5.3 版的三个结论 · Three findings in version 5.3

**量子装置也参与引力作用时，哪些结论仍然成立？** 附录 G 在第 353–384 页讨论装置应力、量子涨落和标尺的双向作用。第 385–406 页给出证明摘录及逐项复验入口。[46 页补论](verification/CHANNEL.md)从短时响应和局部脉冲两条途径研究历史能否辨识，给出空间极限的判据和反例。

**What survives when the apparatus gravitates?** Pages 353–384 couple stress and fluctuations to the rulers. Pages 385–406 give proof extracts and dependency records. The [46-page supplement](verification/CHANNEL.en.md) tests history recovery using short steps and local pulses. It gives a criterion and a counterexample for the spatial limit.

| 问题 · Question | 结论 · Finding | 直接检查 · Check |
| --- | --- | --- |
| 称与序能否相加？<br>Can the gains be added? | 可以。两项是同一预测损失下分别优化的收益，装置应力及关联改变它们的分配。称序和属于给定制备对和允许的评分。<br>Yes. Two optimizations share one loss. Stress and correlations change the split. The sum depends on the pair and the allowed scores. | G.2–G.6, G.35–G.37 · [分解 · Split](verification/formal/SymmetryOrder/Reaction/Gains.lean#L64) |
| 物理隔离能否保证历史可辨？<br>Does isolation identify histories? | 无外部输入仍可容许历史分支，良定的演化也可能有观测不到的扇区。若可复合的联合仪器通过两项短时检验，并可用全部联合评分，历史可辨且称序和不变。<br>Zero drive still permits branching. Unique dynamics can hide a sector. Two short-step bounds, composition and full joint access give separation and conservation. | G.24, G.62 · [历史 · History](verification/ClosedChannel.lean#L1311) · [反例 · Counterexample](verification/formal/SymmetryOrder/Reaction/RegularPair.lean#L60) |
| 能否推出总能量规律？<br>Does an energy law follow? | 旧称序和可作解码参照。再给出独立引力标定，可推导空间静止时的总量守恒和非静态方向尺度律。一般的唯一性、严格正性和有限性没有从称序和推出。<br>The conserved reference enables decoding. A separate gravitational calibration gives static equality and moving-scale laws. The sum alone supplies no universal uniqueness, strict positivity or finiteness. | G.15, G.27, G.33, G.40, G.54 · [两次扫描 · Two scans](verification/ClosedChannel.lean#L1326) · [尺度比 · Ratio](verification/formal/SymmetryOrder/Reaction/SpectrumLaw.lean#L47) |

[补论中文 PDF](verification/CHANNEL.pdf) · [English PDF](verification/CHANNEL.en.pdf) · [离线实验 · Offline experiment](verification/channel.html) · [短时证明 · Short steps](verification/ClosedChannel.lean) · [短时记录 · Short-step log](verification/CHANNEL.txt)

**可直接检验的差别。** 保概率的有效退相位可以保持引力源不变，却使镜像实验的称序和下降。打开离线实验，试用“幅度减半”。使用初始称序和使四次解码高出三倍，初始纯度与当下称序和混用则高估约 5.17%。再切换至“当下同步参照”，两种误差都消失。

**A reproducible distinction.** Effective dephasing can preserve probability and the gravitational source while reducing the mirror gain. Select “Half amplitude” in the offline experiment. The initial gain gives four times the true reading. Pairing initial purity with the current sum gives a 5.17% excess. Both errors vanish with “Current values”.

### 无穷空间里的两种结果 · Two outcomes in infinite space

**为什么每一步可逆仍然不够？** 补论第 19–32 页给出[最坏的期望误差](verification/SpatialLimit.lean#L314)。一条量子链把记录逐格移向远处。每个有限截断都保留称序和，极限却从 $1/2$ 降到零。[先固定探测范围，再增加交换次数](verification/chain.html)，可看到两种取极限的次序为何给出不同结果。

**怎样恢复历史？** 第 33–46 页从局部对易、有限角速度与有限用时推出[双向衰减](verification/Propagation.lean#L196)。再结合局部探针稠密和各有限区域内的时间细分收敛，就能去掉空间截断，传递参照并[比较两次引力读数](verification/Propagation.lean#L686)。将同一链的转角逐次减半，即使任意远处都有响应，称序和仍为 $1/2$。[改变误差要求](verification/propagation.html)可估计要多读几格。这个估计不保证全空间能量可积。

**Why can reversible steps fail?** Pages 19–32 give the [largest hidden expectation difference](verification/SpatialLimit.lean#L314). A chain moves a record outward. Every finite cutoff preserves the sum, but the limit sends it from $1/2$ to zero. [Fix the probe range and increase the swaps](verification/chain.html) to see why the order of limits matters.

**How can a history survive?** Pages 33–46 derive [two-sided decay](verification/Propagation.lean#L196) from local commutation, bounded angular rates and finite time. With dense local probes and convergent time refinement at each finite cutoff, remove the spatial cutoff, transport the reference and [compare two gravitational surveys](verification/Propagation.lean#L686). Halving the angles at each step on the same chain preserves $1/2$ even with a response at every distance. [Change the tolerance](verification/propagation.html) to estimate the required reach. The estimate does not guarantee integrability of energy over all space.

[空间极限 · Spatial limit](verification/SpatialLimit.lean) · [记录 · Log](verification/LIMIT.txt) · [局部作用 · Local pulses](verification/Propagation.lean) · [联合重放 · Combined replay](verification/PROPAGATION.txt)

### 选择证明 · Selected proofs

| 页 · Page | 问题 · Question | Lean | 路径数 · Paths |
| --- | --- | --- | --- |
| G.2 · 353 | 量子比特评分 · Qubit scores | [`Pauli.contrast`](verification/formal/SymmetryOrder/Reaction/Contrast.lean#L40) | [18](verification/PATHS.txt#L6571) |
| G.3 · 354 | 局部称序和变化 · Changing local information | [`Pauli.local_drift`](verification/formal/SymmetryOrder/Reaction/Rate.lean#L62) | [26](verification/PATHS.txt#L6619) |
| G.4 · 354 | 装置反作用的两项收益 · Gains with apparatus backreaction | [`partition`](verification/formal/SymmetryOrder/Reaction/Gains.lean#L64) | [23](verification/PATHS.txt#L6703) |
| G.5 · 355 | 五次测量的反演 · Five-setting inversion | [`extract`](verification/formal/SymmetryOrder/Reaction/Five.lean#L59) | [16](verification/PATHS.txt#L6754) |
| G.6 · 355 | 旧参照检验 · Testing a stored reference | [`bridge`](verification/formal/SymmetryOrder/Reaction/Bridge.lean#L21) | [21](verification/PATHS.txt#L6832) |
| G.8 · 356 | 零输入与解唯一性 · Zero input and uniqueness | [`Flow.isolated`](verification/formal/SymmetryOrder/Reaction/Flow.lean#L44) | [2](verification/PATHS.txt#L6930) |
| G.10 · 357 | 装置与引力约束的局部解 · Local solutions with a gravitational constraint | [`Cell.local_solution`](verification/formal/SymmetryOrder/Reaction/Constraint.lean#L63) | [26](verification/PATHS.txt#L6983) |
| G.12 · 358 | 有限阶记录辨识的充要条件 · Observability of a finite record | [`Cell.iff_test`](verification/formal/SymmetryOrder/Reaction/Rank.lean#L49) | [26](verification/PATHS.txt#L7193) |
| G.15 · 360 | 从历史到引力总量 · From history to a gravitational total | [`Cell.Family.chain`](verification/formal/SymmetryOrder/Reaction/Pipeline.lean#L44) | [26](verification/PATHS.txt#L7123) |
| G.15 · 360 | 三方向长度和伸缩率 · Lengths and rates on three axes | [`Cell.Family.law3`](verification/formal/SymmetryOrder/Reaction/Anisotropy.lean#L36) | [26](verification/PATHS.txt#L7316) |
| G.17 · 361 | 功率与方向压力 · Power and directional pressures | [`Cell.energyD`](verification/formal/SymmetryOrder/Reaction/Power.lean#L41) | [21](verification/PATHS.txt#L7358) |
| G.19 · 362 | 单份量子态的预报限制 · Forecast limits from one copy | [`Cell.Ensemble.minimax`](verification/formal/SymmetryOrder/Reaction/Preparation.lean#L77) | [26](verification/PATHS.txt#L7465) |
| G.22 · 363 | 有源的平滑分支 · Smooth branches with an active source | [`Release.coupled`](verification/formal/SymmetryOrder/Reaction/Torque.lean#L51) | [26](verification/PATHS.txt#L7519) |
| G.24 · 364 | 对忠实因果评分的限制 · Limits on faithful causal scores | [`Release.faithful`](verification/formal/SymmetryOrder/Reaction/Obstruction.lean#L29) | [21](verification/PATHS.txt#L7596) |
| G.24 · 364 | 过去相同，最优读数改变 · Identical pasts and changing optimal scores | [`Release.failure`](verification/formal/SymmetryOrder/Reaction/Obstruction.lean#L45) | [26](verification/PATHS.txt#L7619) |
| G.26 · 365 | 从镜像实验恢复纵向源 · Recovering the longitudinal source | [`Closed.Orbit.longitudinal`](verification/formal/SymmetryOrder/Reaction/Orbit.lean#L71) | [26](verification/PATHS.txt#L7851) |
| G.27 · 366 | 封闭圆球的尺度律 · Round-universe scale law | [`Closed.Orbit.from_information`](verification/formal/SymmetryOrder/Reaction/Closure.lean#L37) | [26](verification/PATHS.txt#L7963) |
| G.28 · 366 | 称序和与半径相同、能量不同 · Equal gain sum and radius, different energies | [`Closed.Event.distinct`](verification/formal/SymmetryOrder/Reaction/Pointwise.lean#L80) | [26](verification/PATHS.txt#L7795) |
| G.33 · 369 | 没有类时等距流 · Timelike isometry obstruction | [`Pulse.obstruction`](verification/formal/SymmetryOrder/Reaction/Rigid.lean#L39) | [10](verification/PATHS.txt#L8613) |
| G.33 · 369 | 压力改变而总量恒定 · Changing pressure with fixed total | [`Pulse.constant`](verification/formal/SymmetryOrder/Reaction/RigidGain.lean#L51) | [26](verification/PATHS.txt#L8681) |
| G.36 · 370 | 读出几何与应力关联 · Measuring stress and geometry correlations | [`Joint.extracted`](verification/formal/SymmetryOrder/Reaction/Six.lean#L73) | [13](verification/PATHS.txt#L8095) |
| G.38 · 371 | 相干模型的可逆性 · Reversibility in the coherent model | [`Coherent.Motion.onto`](verification/formal/SymmetryOrder/Reaction/Defect.lean#L42) | [11](verification/PATHS.txt#L8215) |
| G.39 · 372 | 完整的联合可辨识性 · Joint identifiability | [`Coherent.Motion.closed_system`](verification/formal/SymmetryOrder/Reaction/Backwards.lean#L71) | [26](verification/PATHS.txt#L8253) |
| G.40 · 372 | 固定空间的两次扫描 · Two scans of a fixed space | [`Coherent.Motion.stationary`](verification/formal/SymmetryOrder/Reaction/Unbroken.lean#L44) | [26](verification/PATHS.txt#L8332) |
| G.42 · 373 | 两个比特间的相位记录 · Phase records shared between two bits | [`Kick.complete`](verification/formal/SymmetryOrder/Reaction/Bell.lean#L18) | [26](verification/PATHS.txt#L8402) |
| G.43 · 374 | 有限样本的误差下界 · Finite-sample lower bound | [`Copies.density_bound`](verification/formal/SymmetryOrder/Reaction/Projective.lean#L52) | [25](verification/PATHS.txt#L8523) |
| G.44 · 374 | 引力结合能 · Gravitational binding | [`Material.binding`](verification/formal/SymmetryOrder/Reaction/Star.lean#L71) | [9](verification/PATHS.txt#L8728) |
| G.46 · 375 | 非静态尘埃球的守恒质量 · Conserved mass in evolving dust | [`Cloud.internal`](verification/formal/SymmetryOrder/Reaction/CloudLaw.lean#L36) | [26](verification/PATHS.txt#L8813) |
| G.48 · 376 | 无穷远的加权测量 · Weighted observation at infinity | [`Tail.Profile.iff_weighted`](verification/formal/SymmetryOrder/Reaction/TailTest.lean#L38) | [26](verification/PATHS.txt#L8995) |
| G.51 · 378 | 平移不变的圆柱与有限可加性 · Translation and finite additivity | [`Support.cannot_extend`](verification/formal/SymmetryOrder/Reaction/Replication.lean#L42) | [26](verification/PATHS.txt#L9534) |
| G.54 · 379 | 非线性能谱下的引力总量 · Gravity with a nonlinear level curve | [`Spectrum.Path.transport`](verification/formal/SymmetryOrder/Reaction/SpectrumLaw.lean#L33) | [26](verification/PATHS.txt#L9618) |
| G.54 · 379 | 两次能量的比值 · Ratio of energies | [`Spectrum.Path.ratio`](verification/formal/SymmetryOrder/Reaction/SpectrumLaw.lean#L47) | [26](verification/PATHS.txt#L9654) |
| G.55 · 380 | 功率与虚功 · Power and virtual work | [`Spectrum.Path.power`](verification/formal/SymmetryOrder/Reaction/SpectrumLaw.lean#L58) | [26](verification/PATHS.txt#L9710) |
| G.55 · 380 | 由法向约束推出空间方程 · Recovering the spatial field equation | [`Spectrum.Path.einstein`](verification/formal/SymmetryOrder/Reaction/SpectrumField.lean#L46) | [26](verification/PATHS.txt#L9738) |
| G.57 · 381 | 固定扇区内的唯一演化 · Unique motion in a fixed sector | [`Spectrum.Radius.deterministic`](verification/formal/SymmetryOrder/Reaction/RegularPair.lean#L48) | [25](verification/PATHS.txt#L10193) |
| G.58 · 381 | 所有时间导数相同 · Agreement to all orders | [`Spectrum.Radius.equal_jets`](verification/formal/SymmetryOrder/Reaction/EqualJets.lean#L54) | [18](verification/PATHS.txt#L9910) |
| G.59 · 382 | 无法仅据过去记录预报能量 · No energy forecast from visible past alone | [`Spectrum.Radius.no_future_reader`](verification/formal/SymmetryOrder/Reaction/Signals.lean#L39) | [26](verification/PATHS.txt#L10081) |
| G.61 · 383 | 观测量合成的充要条件 · Exact observability threshold | [`Spectrum.available`](verification/formal/SymmetryOrder/Reaction/Threshold.lean#L32) | [12](verification/PATHS.txt#L9948) |
| G.62 · 383 | 良定反例与三种读数 · Regular counterexample and three scores | [`Spectrum.Radius.counterexample`](verification/formal/SymmetryOrder/Reaction/RegularPair.lean#L60) | [26](verification/PATHS.txt#L10220) |
| G.63 · 384 | 误差容限的严格界 · Sharp measurement tolerance | [`Spectrum.threshold_noise`](verification/formal/SymmetryOrder/Reaction/Sensitivity.lean#L41) | [3](verification/PATHS.txt#L10039) |

## 第 5.2 版的结论 · Findings in version 5.2

**能否把对称和有序放在同一把尺上？** 两个预测任务以同一平方损失为单位。把方向伸缩率张量的余子式和空间曲率送入测量后，对称收益与有序收益在每个时刻相加等于当下制备的可辨识度。跨时刻保持这个和需要额外的动力学与可读性条件。第 289 页给出一个无边界反例。同一物质理论中，两条光滑历史在分开前有完全相同的过去，两项之和随后从零变成二分之一。

**与引力总量的关系。** 第 296 页的定理 125 用全方向长度不变、固定体积标定与称序参照，得到静态守恒。第 298 页的式（458）给出方向尺度及其速率的关系。在球对称、正规中心和局域物质源等条件下，定理 180 还把称序读数连接到计入引力作用的总质量。质量的时间守恒由场方程和真空外部给出，称序守恒使旧参照可复用。没有预设时间平移对称性。闭合与非紧反例排除了对任意孤立系统都能这样得到唯一、有限、正能量的推断。

**Can symmetry and order use one scale?** Both prediction tasks use the same squared loss. Feeding in the cofactor of the directional rate tensor and spatial curvature gives a single-time sum equal to the present distinguishability of the preparation pair. Preservation across time needs dynamical control and access to the state. On p. 289 two smooth histories of one matter theory on a boundaryless space share their entire past before separating. The sum changes from zero to one half.

**Relation to gravitational energy.** Theorem 125 on p. 296 uses fixed directional lengths, a fixed volume standard and the gain reference to establish static constancy. Equation (458) on p. 298 relates all directional scales and rates. With spherical symmetry, a regular centre and confined sources under the specified conditions, Theorem 180 connects the readings to a total mass including gravity. The field equations and exterior give time conservation of mass. Conservation of the sum makes the stored reference reusable. No time-translation symmetry is assumed. Closed and noncompact examples prevent this argument from furnishing a unique finite positive energy for every isolated system.

[离线交互图 · Offline plot](verification/two-sphere.html) · [两球补测](verification/TWO-SPHERE.md) · [Two-sphere experiment](verification/TWO-SPHERE.en.md) · [Lean](verification/TwoSphere.lean) · [程序 · Receiver](verification/two_sphere.py) · [记录 · Log](verification/TWO-SPHERE.txt)

同一时刻只收两个球面的半径和对称增益，就能分开解出当下的称序和与引力质量。程序接受精确有理数和正增益区间。For simultaneous exterior radii and symmetry readings, the receiver estimates the current gain sum and mass separately. It accepts exact fractions and positive gain intervals.

[守恒推论与绝对尺度](verification/SCALE.md) · [Conservation and absolute scale](verification/SCALE.en.md) · [Lean](verification/ScaleTest.lean) · [记录 · Log](verification/SCALE.txt)

[量子参照与尘埃球](verification/LABORATORY.md) · [Qubit and dust](verification/LABORATORY.en.md) · [Lean](verification/Laboratory.lean) · [记录 · Log](verification/LABORATORY.txt)

只用恒星相对半径标记位置，即使保留整条曲率和伸缩率剖面，质量的最小最坏绝对误差仍是该剖面允许的最大质量的一半。A full curvature and rate profile indexed only by relative radius leaves a sharp absolute error of half the largest mass allowed by the profile.

### 附录 F 的阅读顺序 · Reading Appendix F

| 页 · Pages | 检验 · Question | 证明 · Lean | 路径 · Paths |
| --- | --- | --- | --- |
| 284–286 | 非线性分解与移位 · Nonlinear gains and shifts | [`sum`](verification/formal/SymmetryOrder/Intrinsic/Nonlinear.lean#L32) | [15](verification/PATHS.txt#L3266) |
| 286–288 | 内部响应与历史态 · Internal response and histories | [`Precision.Device.reference`](verification/formal/SymmetryOrder/Intrinsic/Instant.lean#L138) | [32](verification/PATHS.txt#L3096) |
| 288–289 | 相同过去的爱因斯坦解 · Einstein solutions with a common past | [`Delay.faithful`](verification/formal/SymmetryOrder/Intrinsic/BlindPast.lean#L46) | [15](verification/PATHS.txt#L3172) |
| 290–292 | 量子输出的记录检验 · Quantum output record test | [`Exchange.Dilation.criterion`](verification/formal/SymmetryOrder/Intrinsic/Resolved.lean#L79) | [32](verification/PATHS.txt#L3989) |
| 293–295 | 扫描权重与局部标定 · Survey weights and local calibration | [`scan_iff`](verification/formal/SymmetryOrder/Intrinsic/Cells.lean#L56) | [3](verification/PATHS.txt#L3448) |
| 296–297 | 静态守恒的前提 · Hypotheses for static constancy | [`full`](verification/formal/SymmetryOrder/Intrinsic/Complete.lean#L53) | [32](verification/PATHS.txt#L3458) |
| 298–299 | 三个主速率与压强功 · Three principal rates and pressure work | [`pair_signal`](verification/formal/SymmetryOrder/Intrinsic/Principal.lean#L37) | [2](verification/PATHS.txt#L3523) |
| 299–303 | 动态物质与真空三环面 · Moving matter and a vacuum three-torus | [`Torus.record`](verification/formal/SymmetryOrder/Intrinsic/Forecast.lean#L53) | [32](verification/PATHS.txt#L3642) |
| 303–310 | 有界算符与静态读数 · Bounded operators and static readings | [`Exchange.Dilation.protocol`](verification/formal/SymmetryOrder/Intrinsic/Protocol.lean#L27) | [46](verification/PATHS.txt#L5526) |
| 310–315 | 恒星束缚与无穷远 · Stellar binding and infinity | [`Star.Body.overcounts`](verification/formal/SymmetryOrder/Intrinsic/Binding.lean#L95) | [5](verification/PATHS.txt#L4596) |
| 316–319 | 闭合空间的最佳可加近似 · Optimal additive fit on a closed space | [`Balls.Cone.minimax`](verification/formal/SymmetryOrder/Intrinsic/Sky.lean#L60) | [33](verification/PATHS.txt#L4740) |
| 319–323 | 同点数据与邻域反演 · Point data and local inversion | [`Star.Twins.impossible`](verification/formal/SymmetryOrder/Intrinsic/Twins.lean#L42) | [5](verification/PATHS.txt#L5726) |
| 324–325 | 从中心极限到空间可积 · From central limits to integrability | [`Body.Line.integrable`](verification/formal/SymmetryOrder/Intrinsic/Layer.lean#L136) | [13](verification/PATHS.txt#L5868) |
| 325–326 | 含物质的引力总量 · Gravity with matter | [`Body.Model.whole`](verification/formal/SymmetryOrder/Intrinsic/Whole.lean#L57) | [53](verification/PATHS.txt#L6015) |
| 327 | 存储参照的反向检验 · Testing the stored reference | [`Radio.reference_test`](verification/formal/SymmetryOrder/Intrinsic/RatioLaw.lean#L63) | [32](verification/PATHS.txt#L6150) |
| 328–331 | 膨胀尘埃球与适用范围 · Expanding dust ball and scope | [`Dust.observed`](verification/formal/SymmetryOrder/Intrinsic/DustEvery.lean#L51) | [87](verification/PATHS.txt#L6311) |

第 332 至 352 页列出 42 段源码及附录 F 的全部 177 个审计入口。Pages 332–352 list 42 extracts and the 177 audited roots of Appendix F.

## 第 5.1 版新增的检验 · New in 5.1

**保留所有时刻的两个增益，能否推出含引力总量？** 在附录 E 的三轴真空中，一根带符号的收缩标尺就能辨认历史。把六方向汇成普通零偏置增益后，不同历史给出完全相同的两条时间曲线，包括所有探测长度。即使已知单位时刻的三条尺度、全部体积和平均伸缩，指定扫描在单位时刻的总量之比也无上界。第 265 页的 $u=2$ 与 $u=1000$ 两行数据给出约 222 倍的差别。

**改进实验能恢复什么？** 以同一正参照测量 $K$、$K-I_3$ 和 $\sigma+\sigma^2$ 的对称增益，可恢复任意实对称三阶矩阵 $K$ 的主速率谱。方向标记仍须保留。在固定轴序的解族，取 $\lambda>0$，用 $K+\lambda K^2$ 做一次精确补测便可预报指定扫描。式（375）给出三条尺度及其速率的关系，式（381）给出严格衰减界。平行环面与起伏环面使用相同局部标定、同一起始质量，却分别给出零和严格正的总量。

**Can two entire gain histories determine a gravitational total?** A signed ruler on the contracting axis identifies the history in the marked triaxial vacuum family of Appendix E. The ordinary unshifted gains coincide for every time and every probe length. Even adding the three unit-time scales, volume history and mean expansion leaves unbounded ratios of the totals for one specified sweep at unit time. The entries for $u=2$ and $u=1000$ on p. 265 differ by a factor of about 222 at that time.

**Which measurement helps?** With one positive reference, the symmetry gains for $K$, $K-I_3$ and $\sigma+\sigma^2$ recover the principal rates of a real symmetric $3\times3$ matrix. Orientation still requires marking. Within the ordered family, one exact additional gain for $K+\lambda K^2$ with $\lambda>0$ suffices to forecast the prescribed sweep. Equation (375) uses all three scales and their rates. Equation (381) bounds strict decay. Parallel and corrugated tori in one spacetime have the same local calibration and starting mass, yet give zero and a positive total respectively.

[三轴复算 · Calculations](verification/KASNER.txt) · [精度的上下界 · Precision bounds](verification/formal/SymmetryOrder/Kasner/) · [原始问题复查](REVIEW.md) · [Original questions](REVIEW.en.md)

离线实验 27 至 30 依次检验补测、扫描、时间演化和有限精度。正参照精确且只收到有界误差的增益时，任何固定倍数保证都可能失败。单位时刻最坏绝对误差的最优阶为 $\sqrt{\varepsilon}$。

Offline cases 27–30 cover the extra measurement, sweeps, time evolution and finite precision. With an exact positive reference and only the allowed gains subject to bounded errors, no fixed multiplicative guarantee survives a positive tolerance. The optimal worst-case absolute error at unit time has order $\sqrt{\varepsilon}$.

**从原始读数检验。** [接收程序](verification/readout.py)只读入早期增益、后期观测、测量设置和独立标定。[两个可执行算例](verification/README.md#从实际输入到指定扫描)分别给出静态闭宇宙的霍普夫总量和三轴真空中两个扫描的预报。[另附的 20 项 Lean 证明](verification/Readout.lean)检验输入判据、二分法和误差界。

**Testing the receiver.** [Two runnable examples](verification/README.en.md#from-supplied-readings-to-a-prescribed-sweep) use raw gains and instrument settings with independent calibration. They give the Hopf total in a static closed universe and a forecast for two sweeps in triaxial vacuum. The [separate report](verification/READOUT.txt) covers 20 Lean proofs and 10 numerical and algebraic tests.

## 第 5.0 版回答了什么

**对称和有序可以用同一单位测量。** 选择两种制备，以预测标签的均方损失下降为单位。在六条正二十面体轴线上测量长度的相对变化率。设无量纲对称伸缩张量为 $K$，平均速率为 $\theta=\operatorname{tr}K/3$，剪切为 $\sigma=K-\theta\mathbf 1$。零偏置下，共同模板和残差两次优化给出

$$
D=\theta^2+\tfrac{2}{15}\Vert\sigma\Vert_F^2,\qquad
S=\frac{I}{1+D},\qquad O=\frac{ID}{1+D}.
$$

**跨时守恒需要动力学。** 式中 $S+O=I$ 只说明每次实验的分解。两条孤立的标量引力解可以共享完整过去，之后分叉。若另行检验内部响应、当下场可测性和全历史生成，并对从第 $n$ 层到下一层的耦合上界 $w_n$ 有 $\sum_n 1/w_n=\infty$，则无外部输入可推出每个切片识别所有历史态。该阈值针对一类约束允许的全部演化。第 58 节给出局域量子与光滑场的应用。

**从称序到引力总量。** 先用守恒传递一次测得的正参照，再用七组对称增益解出经典方向速率。由独立标定的曲面质量构成剖面，对指定的空间扫描取总变差，允许多条扫描时再取下确界。各方向长度固定，几何和标定条件满足时，这个读数严格守恒。定理 82 和 84 给出含尘埃和电磁场的闭宇宙，读数有限且严格为正。推导未预设时间平移对称性或能量守恒。

**运动时要保留哪些量？** 在双轴闭宇宙的霍普夫环面扫描中，取 $a,b$ 为水平和竖直尺度，$U,V$ 为各自对数的固有时间导数。总量为

$$
E_{\mathrm H}=\frac{(\pi ab/2)^{3/2}}{G}\,\left|\frac{b^2}{a^4}+UV\right|.
$$

式（262）给一般方向的表达，式（317）至（320）给耦合输运关系，定理 86 给出区间守恒判据。零宇宙学常数的双轴真空中，在已确认为圆的切片上，一条标量记录及其前三阶固有时间导数能解出半径、主速率和总量。仅到二阶时，即使全部数据相同，两个总量的比也可以任意大。

**尚不能推出任意孤立系统的绝对能量。** 同一圆三球上的两种曲面扫描给出不同总量。非平直真空中总量可为零。两个静态非紧星团可以共享守恒参照，而只有一个总量有限。一般的量子方向算符还存在涨落引起的反演区间。详见[逐项复查](REVIEW.md)。

## What version 5.0 establishes

**One unit.** In two prediction experiments both symmetry and order are reductions in mean squared error. Uniform sampling over six icosahedral lines gives the formula above. The mean rate and shear both enter each gain. The sum at a single event is a decomposition. Its persistence in time requires dynamics.

**When isolation is sufficient.** Two isolated Einstein–scalar histories can agree throughout the past and then separate. We propose an independently testable condition on internal response. With slice access, generation by the registered fields, zero external input and divergent reciprocal coupling budget, any cut identifies the history states. The threshold is sharp for a uniform guarantee over this class. Applications include local quantum systems and smooth gravitational models.

**Where energy enters.** Conservation transports a measured positive reference. Seven offset gains recover the classical rates. Independently calibrated surface masses give a profile. We take variation along a specified sweep and, for a family of sweeps, its infimum. The reading is constant at fixed lengths in all directions under the stated geometric and calibration hypotheses. Theorems 82 and 84 obtain a positive finite value in a closed universe with dust and evolving electromagnetic fields. Neither time-translation symmetry nor energy conservation is assumed.

**Moving geometry.** In the biaxial Hopf formula above, $a,b$ are the horizontal and vertical scales and $U,V$ their logarithmic proper-time rates. See (262) for general directions, (317)–(320) for coupled transport and Theorem 86 for an exact constancy criterion. In biaxial vacuum with zero cosmological constant a scalar trace through the third derivative at a known round event determines radius, principal rates and total. Identical data through second order allow an arbitrarily large ratio of totals.

**Remaining limits.** Two sweeps on one round three-sphere give different totals. A curved vacuum permits a zero. Static noncompact clusters sharing a reference can have finite and divergent totals. Quantum fluctuations leave an interval even with every classical offset. The [review](REVIEW.en.md) distinguishes the conditional results from a universal absolute energy.

## 附录 E 的阅读顺序 · Reading Appendix E

| 页 · Pages | 问题 · Topic | 源码 · Source | 依赖 · Paths |
| --- | --- | --- | --- |
| 253 | 由三个增益恢复特征多项式 · Three gains determine the characteristic polynomial | [`Spectrum.characteristic`](verification/formal/SymmetryOrder/Kasner/ThreeGains.lean#L57) | [9](verification/PATHS.txt#L2782) |
| 254 | 相同主速率谱与不同的定向截面 · Same principal spectrum and different marked sections | [`Spectrum.orientation`](verification/formal/SymmetryOrder/Kasner/Rotations.lean#L55) | [5](verification/PATHS.txt#L2799) |
| 255 | 三轴时空的真空方程 · Triaxial vacuum field equations | [`Powers.vacuum`](verification/formal/SymmetryOrder/Kasner/Metric.lean#L45) | [4](verification/PATHS.txt#L2806) |
| 256 | 收缩方向的标尺与跨时刻称序参照 · A contracting ruler and transfer of the reference | [`transfer`](verification/formal/SymmetryOrder/Kasner/Snapshots.lean#L57) | [10](verification/PATHS.txt#L2817) |
| 257 | 三轴族的一次非线性补测 · One nonlinear setting on the marked family | [`single`](verification/formal/SymmetryOrder/Kasner/Signals.lean#L57) | [8](verification/PATHS.txt#L2847) |
| 259 | 从逐点测试到周期质量曲线 · The periodic mass curve from pointwise tests | [`entire`](verification/formal/SymmetryOrder/Kasner/Meter.lean#L42) | [7](verification/PATHS.txt#L2889) |
| 260 | 三条标尺确定的正扫描总量 · Positive sweep total in terms of three scales | [`reading`](verification/formal/SymmetryOrder/Kasner/Meter.lean#L58) | [6](verification/PATHS.txt#L2911) |
| 261 | 在同一三轴真空中比较两种正则扫描 · Two regular sweeps in a single triaxial vacuum | [`FlatSweep.distinct`](verification/formal/SymmetryOrder/Kasner/FlatSweep.lean#L57) | [8](verification/PATHS.txt#L3054) |
| 263 | 总量在两个时刻之间的幂界 · Power bounds between two proper times | [`Powers.bound`](verification/formal/SymmetryOrder/Kasner/Bounds.lean#L45) | [10](verification/PATHS.txt#L2927) |
| 264 | 大斜率极限与晚期幂次 · Large slopes and the late power law | [`Powers.late_limit`](verification/formal/SymmetryOrder/Kasner/LastPower.lean#L56) | [7](verification/PATHS.txt#L2957) |
| 266 | 同一完整标量记录下总量比无上界 · Unbounded ratios under identical complete scalar records | [`all_times`](verification/formal/SymmetryOrder/Kasner/Indistinguishable.lean#L55) | [10](verification/PATHS.txt#L2966) |
| 267 | 非线性补测在有限精度下的相对误差障碍 · Relative error obstruction for noisy nonlinear data | [`Noise.indistinguishable`](verification/formal/SymmetryOrder/Kasner/Precision.lean#L54) | [8](verification/PATHS.txt#L2994) |
| 270 | 任意全记录估计器的绝对误差下界 · Absolute error floor for every full-record estimator | [`Noise.unavoidable`](verification/formal/SymmetryOrder/Kasner/WorstCase.lean#L47) | [7](verification/PATHS.txt#L3023) |
| 283 | 三轴真空的辨识、测量与演化 · Identification, measurement and evolution in triaxial vacuum | [`full`](verification/formal/SymmetryOrder/Kasner/Conclusion.lean#L26) | [20](verification/PATHS.txt#L3032) |

## 第四部分的阅读顺序 · Reading Part IV

| 页 · Pages | 问题 · Topic | 源码 · Source | 依赖 · Paths |
| --- | --- | --- | --- |
| 152–153 | 无源标量引力分叉 · Isolated Einstein–scalar branching | [`Branch.isolated_pair`](verification/formal/SymmetryOrder/Directional/ScalarRicci.lean#L38) | [14](verification/PATHS.txt#L2038) |
| 154–156 | 任意闭子代数的精确阈值 · Sharp threshold for closed subalgebras | [`Response.real_test`](verification/formal/SymmetryOrder/Directional/OptimalTime.lean#L32) | [13](verification/PATHS.txt#L2087) |
| 157 | 由输入隔离生成全部历史 · Generating the full history in isolation | [`Response.Network.full`](verification/formal/SymmetryOrder/Directional/Histories.lean#L44) | [5](verification/PATHS.txt#L2102) |
| 158 | 有局部耦合界的量子演化 · Quantum evolution with local coupling bounds | [`Response.Spin.tomography`](verification/formal/SymmetryOrder/Directional/Quantum.lean#L61) | [5](verification/PATHS.txt#L2116) |
| 160–162 | 膨胀与剪切的两个增益 · Expansion and shear in the two gains | [`Axes.shear_gain`](verification/formal/SymmetryOrder/Directional/Gains.lean#L40) | [4](verification/PATHS.txt#L2159) |
| 163 | 有参照的七组读数 · Seven settings with a reference | [`Axes.seven`](verification/formal/SymmetryOrder/Directional/Gains.lean#L66) | [3](verification/PATHS.txt#L2180) |
| 164 | 标定误差的最优上界 · Sharp calibrated error bound | [`Axes.sharp`](verification/formal/SymmetryOrder/Directional/Noise.lean#L32) | [4](verification/PATHS.txt#L2204) |
| 165–166 | 隔离、称序守恒与总量 · Isolation, conserved gains and the total | [`Survey.closed_system`](verification/formal/SymmetryOrder/Directional/Total.lean#L60) | [15](verification/PATHS.txt#L2240) |
| 166–167 | 从实际长度读数到整体能量 · Measured lengths to whole-sweep energy | [`Survey.from_rods`](verification/formal/SymmetryOrder/Directional/ReadingChain.lean#L81) | [16](verification/PATHS.txt#L2354) |
| 169–170 | 量子可达区间 · Attainable quantum interval | [`Filtered.Twin.exact_range`](verification/formal/SymmetryOrder/Directional/SharpInterval.lean#L49) | [5](verification/PATHS.txt#L2311) |
| 171–172 | 量子滤波到含引力总量 · Filtered quantum measurements to the total | [`Filtered.chain`](verification/formal/SymmetryOrder/Directional/QuantumChain.lean#L38) | [10](verification/PATHS.txt#L2342) |
| 173–174 | 同一圆三球的两种总量 · Two totals on a single round three-sphere | [`Hopf.two_totals`](verification/formal/SymmetryOrder/Directional/PathChoice.lean#L39) | [5](verification/PATHS.txt#L2381) |
| 175–177 | 封闭真空解的全过程 · Closed vacuum measurement chain | [`Berger.Ensemble.chain`](verification/formal/SymmetryOrder/Directional/VacuumMeter.lean#L27) | [18](verification/PATHS.txt#L2411) |
| 178–179 | 标量预测没有统一倍数界 · No bounded-factor scalar prediction | [`Taub.no_factor`](verification/formal/SymmetryOrder/Directional/Unbounded.lean#L31) | [8](verification/PATHS.txt#L2455) |
| 180 | 非平直真空中的零点与尖点 · Zero and cusp in a nonflat vacuum | [`Taub.crossing`](verification/formal/SymmetryOrder/Directional/Crossing.lean#L52) | [10](verification/PATHS.txt#L2571) |
| 181–182 | 从物理分量方程到常微分方程 · Physical equations to evolution equations | [`Berger.Matter.Path.reduce`](verification/formal/SymmetryOrder/Directional/Physical.lean#L41) | [9](verification/PATHS.txt#L2472) |
| 183 | 剪切、电磁场与总量变化 · Shear, electromagnetic field and total change | [`Berger.Matter.Path.forecast`](verification/formal/SymmetryOrder/Directional/MatterTransport.lean#L81) | [6](verification/PATHS.txt#L2500) |
| 184 | 含物质和引力的完整推导 · Full chain for matter and gravity | [`Berger.Matter.Laboratory.full`](verification/formal/SymmetryOrder/Directional/Complete.lean#L30) | [21](verification/PATHS.txt#L2515) |
| 185–186 | 电磁场变化的静态闭宇宙 · Static closed universe with evolving fields | [`Berger.Matter.Standing.realized`](verification/formal/SymmetryOrder/Directional/Realization.lean#L38) | [16](verification/PATHS.txt#L2553) |
| 187 | 相同守恒参照与不同空间收敛性 · One reference with finite and divergent totals | [`Outer.compare`](verification/formal/SymmetryOrder/Directional/EndsPair.lean#L41) | [12](verification/PATHS.txt#L2598) |
| 189 | 直接检验仪器总量恒定 · Constancy of the complete instrument | [`Berger.Matter.Laboratory.power_test`](verification/formal/SymmetryOrder/Directional/PowerMeter.lean#L38) | [13](verification/PATHS.txt#L2628) |
| 190–191 | 守恒参照与任意短时间内的总量变化 · Conserved contrast and arbitrarily nearby change | [`Berger.Ensemble.drift`](verification/formal/SymmetryOrder/Directional/VacuumDrift.lean#L52) | [10](verification/PATHS.txt#L2668) |
| 191 | 同一制备空间上的运动真空反例 · Moving vacuum pair on a common population | [`Taub.two_histories`](verification/formal/SymmetryOrder/Directional/MovingPair.lean#L46) | [11](verification/PATHS.txt#L2688) |
| 192–194 | 单个标量时间记录恢复含引力总量 · One scalar time series through to the total | [`Berger.Trace.timed`](verification/formal/SymmetryOrder/Directional/TemporalMeter.lean#L28) | [14](verification/PATHS.txt#L2728) |
| 195–196 | 同一对真空解的精确时间阶数 · Sharp temporal order on the same physical pair | [`Taub.optimal`](verification/formal/SymmetryOrder/Directional/TemporalLimit.lean#L30) | [18](verification/PATHS.txt#L2762) |

<details>
<summary>此前的双速率结果 · Earlier two-rate result</summary>

## 第 4.1 版的主要结果

**速率如何进入称与序？** 沿单位法向 $n$ 测量标尺长度 $\ell$ 的相对变化率。面积半径 $R$ 给出无量纲设置 $x=R\,n(\log\ell)$。称与序都用相对零预测的均方损失下降量。两次实验分别优化反射不变读数和残差信号。由此得到

$$
S_x=\frac{I}{1+x^2},\qquad O_x=\frac{x^2I}{1+x^2},\qquad S_x+O_x=I .
$$

这是同一时刻的分解。跨时刻守恒还需要历史信息。在带单位的 $C^*$ 代数的全体态上，每张切片对每对制备都保留完整历史的总增益，当且仅当切片能区分不同历史态。命题 37 用分层传播与极限给出独立的动力学检验。判据可以包括物质和引力观测。孤立本身无法保证实际可用的时钟、态和代数满足判据。

**总量从哪里来？** 由可区分的标签制备得到正参照。用平直面片、混合试验和弱场轨道独立标定曲面质量。沿每条扫描取质量的总变差，再对指定扫描类取下确界 $E_*$。各向长度固定时，固定的几何记录和守恒参照使这个总量不变。量子分支另须规定滤波、算符和几何副本。证明没有预设时间平移对称性或能量守恒。量纲、标定与整体规则有独立的物理内容。

**运动时能推出什么？** 形状不变的同比例伸缩有

$$
E_*=aH(\dot a^2),\qquad
H(q)=\inf_{\sigma}\mathrm{Var}_\sigma(A_\sigma+qB_\sigma).
$$

参考曲面决定两组剖面。闭合圆宇宙的连续体积扫描给出 $E_*=a(1+\dot a^2)/G$，其中 $a$ 为物理半径。一般几何需保留方向变化率和曲率。第 47 节给出同一闭合解。即使体积历史、尺度及其速度相同，两次的最小化总量仍相差至少 $\epsilon^2/(4G)$。这一反例排除了普适的体积标量公式。没有推出每个孤立系统的唯一、有限、严格为正的绝对能量。

**增加速率后，还缺哪项信息？** 对式（169）的空间形变，取一次内禀几何为圆三球面的时刻。设半径为 $\rho$，体积尺度速率为 $V$，剪切参数为 $\Sigma$。在 $2|\Sigma|\le |V|\le1/100$ 且允许两种极轴的扫描时，定理 45 和 49 证明

$$
v=|V|=\sqrt{i/S_1-1},\qquad p=|V+\Sigma|=\sqrt{i/S_2-1},
$$

$$
\frac{GE_*}{\rho}=
\begin{cases}
1+p^2,&p\le v,\\
1+v^2-\frac23v(p-v)-\frac{16}{15}(p-v)^2,&p\ge v.
\end{cases}
$$

$i$ 是一对可区分制备的早期称序和。$S_1,S_2$ 是赤道同一点两个预定方向的后期对称增益。平分体积曲面的质量下界和取等扫描由曲率独立求出。定理 48 将原反例的优化差精确化为 $3\epsilon^2/(5G)$。定理 50 给出平方速率最优误差系数 $41/18$。

定理 51 对每个预先选定的单标尺方向构造一条闭合历史。一次只测该方向，即使掌握整个瞬时内禀度规和任意守恒标签，四个时刻上至少一次能量误差达到 $4329\epsilon^2/(3200G)$。系数在这组试验中可达。两根标尺的充分性依赖形变族。

## Findings in version 4.1

**Two measurements in one unit.** A rod’s normal rate of strain sets a reflection in a two-arm experiment. Both components measure reductions in mean square prediction loss. Equation (56) gives the split above. Conservation across time has a separate criterion. For the full state space of a unital C*-algebra, preserving the full history gain for all preparations is equivalent to distinguishing different history states on the slice. Proposition 37 gives a sufficient test based on propagation. Isolation alone does not establish its hypotheses.

**Static readings.** A distinguishable pair supplies a positive reference. Flat patches, independent mixing and weak-field orbits calibrate a surface mass. We take total variation along a sweep and the infimum over a specified class. Rigidity in every direction fixes these readings for fixed geometric protocols. The quantum version specifies filters, operators and an independent geometry copy. Neither time translations nor energy conservation enter as assumptions. Calibration and aggregation are additional physical choices.

**Changing scales.** Uniform rescaling yields the formula above. For a round closed universe with physical radius $a$, the minimum over continuous volume sweeps containing the latitude sweep is $a(1+\dot a^2)/G$. Section 47 exhibits two visits in one closed solution with matching scale, speed and relative volume history at every point. Even after optimizing over sweeps the totals differ by at least $\epsilon^2/(4G)$. Directional information resolves the gap. No unique, finite and strictly positive absolute energy for every isolated system follows.

**Which rate is missing?** At round visits of (169) take radius $\rho$, volume scale rate $V$ and shear parameter $\Sigma$. The formulas above hold for $2|\Sigma|\le |V|\le1/100$ with both sweep axes. The inputs are an early sum $i$ for distinguishable preparations and later symmetric gains $S_1,S_2$ on two preset rods at one equatorial point. Curvature gives a separate lower bound on every volume bisection and two attaining sweeps. Theorem 48 sharpens the earlier gap to $3\epsilon^2/(5G)$. Theorem 50 gives the best squared-rate error coefficient $41/18$.

For each preset single rod Theorem 51 constructs a closed history. Even with the full instantaneous intrinsic metric and any conserved tag, the worst error on four visits is at least $4329\epsilon^2/(3200G)$. The coefficient is attained for this test family. Sufficiency of two rods depends on the shape family.

</details>

## 从论文定位证明 · Reading paths

| 页 · Pages | 问题 · Topic | 源码 · Source | 依赖 · Paths |
| --- | --- | --- | --- |
| 6–11 | 原三态判据与稳定性 · Original three-state test and stability | [通道 · Channels](verification/formal/SymmetryOrder/Core.lean#L751) | [索引 · Index](verification/PROOFS.en.md) |
| 23–25 | 称序守恒到引力能量 · Gravitational implication | [`gravitational_energy`](verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L58) | [20](verification/PATHS.txt#L897) |
| 37–42 | 预测分解、量子和引力演化 · Prediction and dynamics | [`decompose`](verification/formal/SymmetryOrder/Prediction/Risk.lean#L113) · [`quantum`](verification/formal/SymmetryOrder/Prediction/States.lean#L121) · [`histories`](verification/formal/SymmetryOrder/Prediction/Histories.lean#L22) | [量子 · Quantum](verification/PATHS.txt#L626) · [引力 · Gravity](verification/PATHS.txt#L634) |
| 43–45 | 固定参照量子判据 · Fixed-reference quantum test | [`criterion`](verification/formal/SymmetryOrder/Prediction/ThreeStates.lean#L28) | [路径 · Paths](verification/PATHS.txt#L646) |
| 48–49 | 静态引力能量、发散反例 · Static energy and divergence | [`fixed_prediction`](verification/formal/SymmetryOrder/Gravity/PredictionEnergy.lean#L124) · [`infinite_prediction`](verification/formal/SymmetryOrder/Gravity/PredictionExamples.lean#L40) | [22](verification/PATHS.txt#L663) |
| 50–53 | 非球形曲面与伸缩 · Surfaces and scale | [`family`](verification/formal/SymmetryOrder/Gravity/SurfaceScale.lean#L35) · [`compare`](verification/formal/SymmetryOrder/Gravity/SurfaceScale.lean#L108) · [`moving_readout`](verification/formal/SymmetryOrder/Gravity/Deformation.lean#L94) | [曲面 · Surfaces](verification/PATHS.txt#L729) |
| 54–56 | 粒子记录到引力质量 · Particle records to gravitational mass | [`particles_to_gravity`](verification/formal/SymmetryOrder/Gravity/GasFromTracks.lean#L43) | [21](verification/PATHS.txt#L745) |
| 57–60 | 同一历史的反例 · Single-history obstruction | [`counterexample`](verification/formal/SymmetryOrder/Gravity/ObservedCycle.lean#L50) · [`error_bound`](verification/formal/SymmetryOrder/Gravity/Return.lean#L73) | [25](verification/PATHS.txt#L776) |
| 61–62 | 静态压力标定 · Pressure-sensitive calibration | [`static_choice`](verification/formal/SymmetryOrder/Gravity/TidalChoice.lean#L140) | [路径 · Paths](verification/PATHS.txt#L693) |
| 65–72 | 全制备判据 · All preparations | [`Test.iff_all`](verification/formal/SymmetryOrder/Rate/Scope.lean#L72) | [15](verification/PATHS.txt#L1279) |
| 73–80 | 独立曲率标定 · Curvature calibration | [`Directions.Tests.unique`](verification/formal/SymmetryOrder/Rate/Directions.lean#L142) | [9](verification/PATHS.txt#L1344) |
| 81–84 | 静态守恒 · Static conservation | [`whole`](verification/formal/SymmetryOrder/Rate/Bridge.lean#L53) | [28](verification/PATHS.txt#L1367) |
| 83 | 变化界 · Moving totals | [`moving`](verification/formal/SymmetryOrder/Rate/Bridge.lean#L61) | [11](verification/PATHS.txt#L1397) |
| 85–87 | 粒子预报 · Particle forecast | [`predict`](verification/formal/SymmetryOrder/Rate/Prediction.lean#L29) | [20](verification/PATHS.txt#L1439) |
| 88–93 | 剪切解 · Sheared solution | [`Shape.counterexample`](verification/formal/SymmetryOrder/Rate/Solution.lean#L52) | [24](verification/PATHS.txt#L1468) |
| 94–96 | 扫描依赖 · Sweep dependence | [`Ripple.unbounded`](verification/formal/SymmetryOrder/Rate/Selection.lean#L56) | [5](verification/PATHS.txt#L1461) |
| 97–102 | 量子几何 · Quantum geometry | [`QShape.conservation`](verification/formal/SymmetryOrder/Rate/QuantumHistory.lean#L75) | [14](verification/PATHS.txt#L1557) |
| 103–107 | 历史可辨识性 · Identifiability | [`Tomography.cstar_iff`](verification/formal/SymmetryOrder/Rate/CStarScope.lean#L31) | [10](verification/PATHS.txt#L1604) |
| 108 | 由可辨识性到总量 · From states to totals | [`Tomography.stationary`](verification/formal/SymmetryOrder/Rate/Physical.lean#L46) | [23](verification/PATHS.txt#L1630) |
| 109–113 | 经典伸缩 · Classical rescaling | [`Stretch.spatial`](verification/formal/SymmetryOrder/Rate/TwoScales.lean#L33) | [14](verification/PATHS.txt#L1692) |
| 110–111 | 量子伸缩 · Quantum rescaling | [`Stretch.quantum`](verification/formal/SymmetryOrder/Rate/TwoScales.lean#L47) | [15](verification/PATHS.txt#L1708) |
| 114–116 | 半体积曲面的面积 · Separator bound | [`Ripple.sampled_bound`](verification/formal/SymmetryOrder/Rate/ArcTest.lean#L80) | [10](verification/PATHS.txt#L1749) |
| 117–121 | 优化后反例 · Optimized counterexample | [`Shape.Lens.Scans.counterexample`](verification/formal/SymmetryOrder/Rate/Separated.lean#L72) | [20](verification/PATHS.txt#L1794) |
| 122 | 读取优化差 · Measuring the gap | [`Shape.Lens.Scans.gap_from_gains`](verification/formal/SymmetryOrder/Rate/Minimized.lean#L65) | [19](verification/PATHS.txt#L1816) |
| 123–125, 135 | 双速率定律 · Two rates | [`Sharp.Family.two_speed`](verification/formal/SymmetryOrder/Rate/OptimalPair.lean#L65) | [14](verification/PATHS.txt#L1907) |
| 126–127 | 高度矩 · Height moments | [`Sharp.Sampling.even`](verification/formal/SymmetryOrder/Rate/Deficit.lean#L81) | [10](verification/PATHS.txt#L1837) |
| 128–130 | 切平面比较 · Tangent planes | [`Sharp.Rates.compare`](verification/formal/SymmetryOrder/Rate/FaceBound.lean#L76) | [5](verification/PATHS.txt#L1866) |
| 131–132 | 体积偏差 · Volume bias | [`Sharp.Sampling.bias_bound`](verification/formal/SymmetryOrder/Rate/VolumeBias.lean#L52) | [8](verification/PATHS.txt#L1849) |
| 133 | 平分界 · Separators | [`Sharp.separator`](verification/formal/SymmetryOrder/Rate/SharpLeaf.lean#L74) | [12](verification/PATHS.txt#L1873) |
| 134–135 | 取等扫描 · Attainment | [`Sharp.Family.Axes.costs`](verification/formal/SymmetryOrder/Rate/OptimalPair.lean#L47) | [10](verification/PATHS.txt#L1895) |
| 136 | 优化差 · Exact gap | [`Sharp.optimized_gap`](verification/formal/SymmetryOrder/Rate/ExactVisits.lean#L68) | [9](verification/PATHS.txt#L1923) |
| 137 | 体积历史的误差 · Volume-history error | [`Sharp.minimax`](verification/formal/SymmetryOrder/Rate/ExactVisits.lean#L74) | [5](verification/PATHS.txt#L1934) |
| 138–140 | 双标尺反演 · Two rods | [`Sharp.physical`](verification/formal/SymmetryOrder/Rate/TwoRods.lean#L50) | [16](verification/PATHS.txt#L1952) |
| 141–142 | 最佳系数 · Sharp stability | [`Sharp.Stability.optimal`](verification/formal/SymmetryOrder/Rate/SharpConstant.lean#L35) | [8](verification/PATHS.txt#L2019) |
| 143 | 增益误差 · Gain error | [`Sharp.Stability.normalized`](verification/formal/SymmetryOrder/Rate/SharpConstant.lean#L77) | [7](verification/PATHS.txt#L2029) |
| 144–146 | 四次访问的解 · Four-visit solution | [`Sharp.Rod.fields`](verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L71) | [11](verification/PATHS.txt#L1970) |
| 147 | 信号和总量 · Signals and totals | [`Sharp.Rod.table`](verification/formal/SymmetryOrder/Rate/VisitTable.lean#L40) | [9](verification/PATHS.txt#L1983) |
| 148 | 单标尺下界 · One-rod floor | [`Sharp.Rod.obstruction`](verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L80) | [15](verification/PATHS.txt#L1994) |
| 149 | 最优方向 · Optimal orientation | [`Sharp.Rod.attains`](verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L55) | [6](verification/PATHS.txt#L2011) |
| 199–240, 271–283, 332–352, 385–406 | 证明摘录与结果 · Extracts and audit | [221 项外部应用 · Applications](verification/Applications.lean) | [完整记录 · Full trace](verification/PATHS.txt) |
| 241–252 | 附录 D 的模型复查 · Models in Appendix D | [复查 · Review](REVIEW.md) · [English](REVIEW.en.md) | [复算 · Checks](verification/MOVING.txt) |

## Lean 与复验 · Reproduction

[Lean 4.24.0](verification/formal/) · [证明版本 · Proof revision](https://github.com/beiyu252/papers/commit/d39af03d54c07c7d1863c5fee811ed8c6d101dab) · [运行记录 · Run log](verification/RESULTS.txt) · [预测复算 · Prediction](verification/PREDICTION.txt) · [回归测试 · Tests](verification/TESTS.txt) · [文件清单 · Checksums](verification/paper.sha256) · [速率与曲率复算 · Rate checks](verification/RATE.txt) · [双速率复算 · Two-rate checks](verification/SHARP.txt) · [方向与引力复算 · Directional checks](verification/DIRECTIONAL.txt) · [三轴真空 · Triaxial vacuum](verification/KASNER.txt) · [非线性与引力 · Nonlinear and gravitational checks](verification/INTRINSIC.txt) · [量子反作用 · Backreaction](verification/REACTION.txt) · [短步检验 · Short steps](verification/CHANNEL.txt)

主库单独重验了 757 个项目模块、15,221 条声明。10,659 个定理常量含生成的辅助项。审计核对 608 个入口、8,412 条路径、660 组共 3,312 条依赖排除条件和 221 个库外调用。另有 126 项回归测试。路径数表示被检查的依赖关系，物理前提须单独审查。

The main library replay covers 15,221 declarations in 757 project modules. Its 10,659 theorem constants include generated lemmas. The audit checks 8,412 paths from 608 roots, 3,312 exclusions in 660 groups and 221 external applications. The suite includes 126 regression tests. These checks certify the stated implications under their hypotheses. See the [version 3.0 snapshot](https://github.com/beiyu252/papers/tree/4a7457f9bbc7e803c9730c376422728715bbca8c/symmetry-order) for the earlier questions and definitions.

[上一版 · Previous edition 5.4](https://github.com/beiyu252/papers/tree/ba47a930966ff209b9bc9f33b2a6aaaeed544cc2/symmetry-order) · [第 5.3 版 · Edition 5.3](https://github.com/beiyu252/papers/tree/030f4582b2bbb55032a441e56a1af8e90ab354ca/symmetry-order) · [第 5.2 版 · Edition 5.2](https://github.com/beiyu252/papers/tree/7d837850411df66ee7de12ae3e678e7160cd10e0/symmetry-order) · [第 5.1 版 · Edition 5.1](https://github.com/beiyu252/papers/tree/e052af043cffc7b56fd4df3a21cf361b3dbb41de/symmetry-order) · [第 5.0 版 · Edition 5.0](https://github.com/beiyu252/papers/tree/af4c750458d3de8745ced7d02d23d6bdcac7e9fb/symmetry-order) · [第 4.1 版 · Edition 4.1](https://github.com/beiyu252/papers/tree/8c87353e070e00673acd89ac069f5db4dab44b67/symmetry-order) · [附录 G 的主库记录 · Archived Appendix G run](https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/RESULTS.txt)

安装 Git、elan 与 Python 3.10 或以上版本，在仓库根目录运行。首次运行需要下载工具链与锁定的依赖。 离线图表检查命令使用 Node.js。

From the repository root with Git, elan and Python 3.10 or later, run the following. First use downloads the pinned dependencies. The offline plot check uses Node.js.

```sh
cd symmetry-order/verification
python -m pip install -r requirements.txt
python check_lean.py --fetch
python verify.py --check-files --lean
python check_lean.py --trace Directional.Survey.from_rods
python check_lean.py --trace Directional.Berger.Matter.Laboratory.full
python check_lean.py --trace Directional.Taub.optimal
python check_lean.py --trace Kasner.full
python check_lean.py --trace Kasner.FlatSweep.distinct
python check_lean.py --trace Kasner.Noise.unavoidable
python check_lean.py --trace Intrinsic.full
python check_lean.py --trace Intrinsic.Spherical.Body.Model.whole
python check_lean.py --trace Intrinsic.Spherical.Dust.observed
python check_lean.py --trace Reaction.Cell.Family.chain
python check_lean.py --trace Reaction.Closed.Orbit.from_information
python check_lean.py --trace Reaction.Coherent.Motion.stationary
python check_lean.py --trace Reaction.Spectrum.Radius.counterexample
python proof_map.py --check
python check_readout.py --lean
python check_two_sphere.py --lean
python check_scale.py --lean
cd formal
lake build Mathlib.Analysis.CStarAlgebra.Matrix
cd ..
python check_laboratory.py --lean
python check_channel.py --lean
python check_limit.py --lean
python check_propagation.py --lean
python check_channel_editions.py
python check_control.py --lean
python check_appendix_h.py
python check_control_editions.py
python control_plot.py --check
node check_control.mjs
python check_appendices_ij.py
python check_network.py
python check_calibration.py
python check_network_editions.py --pdf
python check_calibration_editions.py --pdf
python network_plot.py --check
python calibration_plot.py --check
node check_network.mjs
node check_calibration.mjs
python check_network.py --lean
python check_calibration.py --lean
python channel_plot.py
node check_channel.mjs
python chain_plot.py
node check_chain.mjs
python propagation_plot.py
node check_propagation.mjs
node check_explore.mjs
node check_spheres.mjs
cd formal
lake env python ../test_check_lean.py --kernel
```

### 重新排版 · Typesetting

在 `symmetry-order` 目录使用 Typst 0.15.2。主文使用[原有四十六幅图](figures/)及验证目录中的十六幅新图。四份补论合用验证目录中的二十九幅 SVG。保留原版 PDF 供校验。

From `symmetry-order` use Typst 0.15.2 with [46 original SVGs](figures/) and 16 new figures from the verification directory. The four supplements use 29 SVGs in that directory. Fonts include Libertinus Serif, Segoe UI, Consolas, SimSun and Microsoft YaHei. Font substitution can change pagination. Keep the submitted PDFs for checksum verification.

```sh
typst compile paper.typ rebuilt.pdf
typst compile paper.en.typ rebuilt-en.pdf
typst compile verification/CHANNEL.typ rebuilt-supplement.pdf
typst compile verification/CHANNEL.en.typ rebuilt-supplement-en.pdf
typst compile verification/CONTROL.typ rebuilt-clocks.pdf
typst compile verification/CONTROL.en.typ rebuilt-clocks-en.pdf
typst compile verification/NETWORK.typ rebuilt-network.pdf
typst compile verification/NETWORK.en.typ rebuilt-network-en.pdf
typst compile verification/CALIBRATION.typ rebuilt-calibration.pdf
typst compile verification/CALIBRATION.en.typ rebuilt-calibration-en.pdf
```
