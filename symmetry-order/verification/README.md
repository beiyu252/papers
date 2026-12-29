# 称序守恒定律的机器验证

[中文正文](../paper.md) · [中文 PDF](../paper.pdf) · [英文正文](../paper.en.md) · [英文 PDF](../paper.en.pdf) · [证明对照](PROOFS.md) · [运行记录](RESULTS.txt) · [English guide](README.en.md)

第 5.5 版预印本，2026 年 12 月 29 日，中英文各 480 页，页码对应。第一部分讨论尺度探针与爱因斯坦星团。第二部分在第 36 至 63 页检验预测增益。第三部分在第 64 至 150 页研究方向速率、历史态判据和优化总量。第 199 至 240 页给出证明摘录和运行记录，第 241 至 252 页为附录 D，第 253 至 283 页为附录 E，第 284 至 352 页为附录 F，第 353 至 406 页为附录 G，第 407 至 422 页为附录 H，第 423 至 445 页为附录 I，第 446 至 470 页为附录 J，参考文献在第 471 至 480 页。此前的反例见[第 3.0 版](https://github.com/beiyu252/papers/tree/4a7457f9bbc7e803c9730c376422728715bbca8c/symmetry-order)。历史版本见[第一版预印本](https://github.com/beiyu252/papers/tree/1423d65a78c8a25e9d61aac1372bbfe6c42c4f26/symmetry-order)和[第一批完整 Lean 证明](https://github.com/beiyu252/papers/tree/aa9e4b1cb4982b5a3d5333570e51bf24f15d5d26/symmetry-order/verification)。

第 4.1 版在第 123 至 150 页给出双速率定律和单标尺反例。[第 4.0 版](https://github.com/beiyu252/papers/tree/5d8c63860b126d5043bd7091b249b24a64ce706d/symmetry-order)保留最初的下界与证明。

**第一部分**　在论文第 12 节的球对称爱因斯坦星团中，称序总量逐尺度守恒，推出经独立标定的、包含引力结合效应的总能量守恒。推导允许总量为正无穷。实数存在、严格正性、标定的适用范围都须分别检验。论文中的反例排除了将这一结论无条件推广到所有静态孤立系统的推论。

[从原始读数计算总量](#从实际输入到指定扫描) · [20 项接收端证明](Readout.lean)

## 附录 I、J 的复验顺序

[逐项对照](APPENDICES-IJ.md)将 43 个定理、11 个反例、123 个公式连到对应的论证。表中的 D 表示设置或定义，M 表示还需要正文的代数步骤或物理识别。正文的 223 处新增引用逐个核对目标，不能只在两种语言中同时换成另一条定理来通过检查。

| 复验范围 | 网络与读出 | 标定与尺度 |
|---|---|---|
| 正文及补论 | I.1–I.23 · [网络补论](NETWORK.md) | J.1–J.25 · [标定补论](CALIBRATION.md) |
| 证明索引 | [42 个模块、745 个命名定理](NETWORK.proofs.md) | [新增 39 个模块、313 个命名定理](CALIBRATION.proofs.md) |
| 累计重放 | [815 个模块，21,052 个声明](NETWORK.txt) | [854 个模块，22,148 个声明](CALIBRATION.txt) |
| 图检验 | 143 个根结论，10,611 条路径，4,949 项排除 | 97 个根结论，3,104 条路径，4,671 项排除 |
| 故障注入 | [拒绝 41 项](check_network.py) | [拒绝 370 项](check_calibration.py) |
| 独立复算 | [5,374 项正例，460 项负例](network_cases.py) | [1,969 项正例，292 项负例](calibration_cases.py) |

从已构建主库的 `verification` 目录运行以下命令。安装 SymPy 和 PyMuPDF。离线图示可分别在浏览器打开 [network.html](network.html) 与 [calibration.html](calibration.html)。Node 脚本复算图示。最后两条命令才启动 Lean。它们在独立临时目录中编译补论并做内核重放，两次重放共享大量声明，统计量不应相加。

```text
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
```

**重点复核的依赖。** 对照[因果覆盖](ClockNetwork.lean#L160)、[局部强度](ClockNetwork.lean#L581)和[恢复](ClockNetwork.lean#L658)。有运动几何时还须检验[载流识别](Carriers.lean#L98)。标定部分检查了 [参考组](ReferenceMotion.lean#L78)、[称序和跨时传输](ClockCode.lean#L96)、[源读出](ClockEnergy.lean#L60)、[能量等价式](ClockEnergy.lean#L77)和[静态积分](BulkLaw.lean#L87)。切断 83 组必须经过的联系，并插入绕行连接，另核对 10 个直接引用。[几何对照](ClockBulk.lean#L115)不依赖参考组读数。

**边界。** 核验程序检查精确的数学命题以及它们实际调用的引理。对可观测量的解释、材料选择、爱因斯坦方程所用的标架和测量误差仍须独立判断。以下各节保留较早版本的复验路线。

## 先复查附录 H 和时钟补论

[主文逐式对照](APPENDIX-H.md) · [中文补论](CONTROL.md) · [PDF](CONTROL.pdf) · [英文补论](CONTROL.en.md) · [595 条证明](CONTROL.proofs.md) · [完整日志](CONTROL.txt) · [交互实验](control.html)

主文第 407–422 页有定理 245–257、式（709）至（754）、反例 H.1–H.5 和图 47–51。补论另行编号，共 80 页。以下命令从本目录执行。首次运行需要 Git、elan、Python 3.10 以上版本及网络，离线网页测试使用 Node.js。本次运行用 Lean 4.24.0 和项目锁定的 Mathlib 版本。

```sh
python -m pip install -r requirements.txt
cd formal
lake exe cache get
lake build SymmetryOrder
cd ..
python check_control.py --lean
python check_appendix_h.py
python editions.py
python control_plot.py --check
node check_control.mjs
python check_control_editions.py
```

**需要哪一种验证？** [check_control.py](check_control.py) 不带选项时只做源码清单与有限精确算例检查。加上 `--lean` 才会逐模块编译、检查公理、重新交给内核并核查证明依赖。可在有 PyMuPDF 的环境运行 `python check_control_editions.py --pdf`，另查两份补论 PDF 的书签、页边、公式编号及链接。只在有意修改对应表时使用 `python check_appendix_h.py --write`。

| 从哪一步开始 | 复核内容 | 证明入口 |
| --- | --- | --- |
| 联合源读数 | 检查同一合源由四个仪器臂组成，两个增益通过独立优化得到。 | [接线](Controller.lean#L114) · [两路优化](Controller.lean#L221) · [协方差](Controller.lean#L245) |
| 从物理隔离到作用界 | 正待机系数、响应和偏置关闭控制固有速率。初始面的因果覆盖给出有限站点。 | [接触](Controller.lean#L306) · [因果来路](Capture.lean#L70) · [共同上界](Capture.lean#L308) |
| 取空间极限 | 双向切口与局部探针稠密性给出历史恢复。两个级数都可和时，构造相同源的交换协议。 | [精确判据](OpticalChain.lean#L223) · [外逃](Throat.lean#L749) · [对照](UniformTube.lean#L290) |
| 从实际标记到合源 | 核对传输、内积守恒、标记保持和两个源谱线的标定。 | [实际记录](Capture.lean#L368) · [投影保持](QuantumRecord.lean#L229) · [双向检验](QuantumRecord.lean#L492) |
| 含引力总量 | 先看式（752）中间两个量为什么相等，再看实际标记如何给出外侧等号。 | [固定输入](Capture.lean#L453) · [静态定理](Capture.lean#L466) · [三向预报](Capture.lean#L417) |
| 反例 | 完整时钟不排除历史汇合。空间可辨不保证积分有限。 | [相同未来](ClockBranch.lean#L558) · [一般障碍](ClockBranch.lean#L577) · [积分判据](ClockAxes.lean#L917) |

**核查范围。** [ControlAudit.lean](ControlAudit.lean) 在只预装上游依赖的环境中重放 773 个项目模块，覆盖主库 757 个、此前三个补论模块和新增 13 个。18,533 条声明中有 12,781 个定理常量，包含辅助项。一条与上游一致的同名定理改名重放。传递公理只有 `propext`、`Classical.choice`、`Quot.sound`。不把不同批次中重放的同一条声明重复相加。

[核验程序](check_control.py)核对 105 个根结论、3,909 条依赖路径和 39 组共 1,630 项排除关系。对 35 项关键结论另指定 121 项必经依赖。16 处故意修改均被拒绝。[独立算例](control_cases.py)分 96 组核对 6,282 项标量或矩阵元，另分 16 组识别 105 个被改动的预言。图形和数值测试的覆盖面不能代替无限维证明。内核也不把仪器响应假说变成自然定律。

**主库与补论分别复验。** `python verify.py --check-files --lean` 运行主库与历次主体算例，核查主文的两个证明索引和附录 H 的对应表。重放控制器模块仍需上面的 `python check_control.py --lean`。附录 C 的数字对应主库。附录 H 与新补论另列总数。

## 附录 G 与补论的三项验证

主论文第 353–384 页有定理 188–244、式（587）至式（708）和图 38–46。第 385–406 页收录 44 段证明摘录，列出附录 G 的 186 个核查起点。主库新增的 110 个模块共含 611 条具名定理。新增 3,344 条路径，另有 230 组共 1,303 项排除检查和 70 个库外应用。补论单独导入主库，使用相同的 Lean 和 Mathlib。

**从短时实验到能量读数。** [中文补论](CHANNEL.md) · [PDF](CHANNEL.pdf) · [Typst](CHANNEL.typ) · [English](CHANNEL.en.md) · [短时验证](CHANNEL.txt)

1. [检验分支振幅](ClosedChannel.lean#L1046)。短步不放大概率。检查未返回的概率、各分支与对易参考之间的平方距离。两项除以步长后在紧时间段上一致趋零，给出 [所需的仪器条件](ClosedChannel.lean#L1077)。这些是假设，不能仅由无外边界得出。
2. [传播单位效应](ClosedChannel.lean#L1155)，再[传播平方读数](ClosedChannel.lean#L1193)。通过二分复合和收缩性推出精确的有限时间结论。[复极化](ClosedChannel.lean#L1246)和[短步求逆](ClosedChannel.lean#L1174)给出全体有界读数的双向对应。[历史判据](ClosedChannel.lean#L1311)和[完整称序和](ClosedChannel.lean#L1291)不使用引力标定。另有独立的[范数可微过程判据](ClosedChannel.lean#L515)。
3. 对可区分的制备，使用同一正参照，[两次扫描的总定理](ClosedChannel.lean#L1326)连接四次发送、局部非负性、体积覆盖和空间静态条件。这个总量取扩展非负实数值。只有积分有限时才得到实值守恒。比较[无穷圆柱](formal/SymmetryOrder/Reaction/Counterweight.lean#L51)和[零总量环面](formal/SymmetryOrder/Reaction/Counterweight.lean#L68)。
4. 以[双向作用](ClosedChannel.lean#L1482)和[不同时段的不同作用](ClosedChannel.lean#L1506)检验正面条件。以[退相位的短时障碍](ClosedChannel.lean#L1529)和[有源圆球解](ClosedChannel.lean#L941)检验反面。后者检验保概率这个较弱条件，不把约化通道等同于孤立整体。

先按下文构建主库。随后在本目录执行

```sh
python check_lean.py --trace Reaction.Cell.Family.chain
python check_lean.py --trace Reaction.Closed.Orbit.from_information
python check_lean.py --trace Reaction.Coherent.Motion.stationary
python check_lean.py --trace Reaction.Spectrum.Radius.counterexample
python check_channel.py --lean
python check_limit.py --lean
python check_propagation.py --lean
python check_channel_editions.py
python channel_plot.py
node check_channel.mjs
python chain_plot.py
node check_chain.mjs
python propagation_plot.py
node check_propagation.mjs
```

[补论程序](check_channel.py)以警告为错误编译 [ClosedChannel.lean](ClosedChannel.lean)，逐条检查 117 份公理输出。[ChannelAudit.lean](ChannelAudit.lean) 从只含上游依赖的环境重放主库和补论共 758 个模块、15,532 个声明和 10,890 个定理常量。这里包含主库，计数不相加。22 个起点的 401 条路径中，356 条在补论内，45 条通往主库。另查 10 组 69 项排除条件，做四项故障注入。检查路径能发现指定依赖，不能判断假设在物理上是否等价。

去掉 `--lean` 只核对源码清单和七组 235 个精确标量残差。[补论文件检查](check_channel_editions.py)只需 Python 标准库，另装 PyMuPDF 后加 `--pdf` 可查每页公式编号、书签和链接。[解析曲线](channel_plot.py)直接生成[图 C1](channel.svg)。[双语离线实验](channel.html)比较同一几何上的退相位与两种误差，也可固定体积和总膨胀率后改变方向伸缩率。[Node.js 测试](check_channel.mjs)独立取六个方向的平方平均，复核 63 个退相位和 9,216 个环面样例，共 38,445 处标量比较。

### 空间极限与局部传播

**补论第 19–32 页。** 从[最坏误差](SpatialLimit.lean#L314)读到[空间判据](SpatialLimit.lean#L346)和[引力测量](SpatialLimit.lean#L782)。比较[无穷交换反例](SpatialLimit.lean#L1279)与[有限范围的最优评分](Propagation.lean#L1225)。[空间程序](check_limit.py)增加 126 条具名定理，连同短时证明及主库重放 759 个模块、15,874 个声明和 11,119 个定理常量。核查 18 个起点的 461 条路径和 250 项排除关系，六项故障均被检出。另验 55,317 个精确残差。[记录](LIMIT.txt) · [图 C2](chain.svg) · [离线实验](chain.html) · [42,000 组输入与 462,000 次比较](check_chain.mjs)

**补论第 33–46 页。** [正逆双向的衰减](Propagation.lean#L196)、[换序](Propagation.lean#L867)和[预测误差](Propagation.lean#L1011)不要求全空间能量收敛。[两次测量](Propagation.lean#L686)才用到体积覆盖和几何标定。用[作用强度下界](Propagation.lean#L1089)与[同一装置的两份脉冲表](Propagation.lean#L1510)检验时间条件。[传播程序](check_propagation.py)增加 134 条具名定理，逐条核对补论共 377 份公理报告。最终联合重放含主库在内的 760 个项目模块、16,340 个声明和 11,432 个定理常量。复查前两份路径和排除条件，再验 21 个起点的 639 条路径、23 组共 484 项排除关系及十一项故障。三次重放的计数互有包含。

[联合记录](PROPAGATION.txt)另含 14,650 个精确残差及 191 次高精度比较。无须联网即可打开[传播误差实验](propagation.html)，比较估计参数对所需格数的影响，再看逐次减半的脉冲怎样在远处留下非零响应。[图 C3](propagation.svg) · [532,628 次比较及十二组无效输入](check_propagation.mjs)

扩展只依赖同一套 Lean、Mathlib、SymPy 和 mpmath。图表和网页的复算命令见上。运行 `python check_channel_editions.py --pdf` 复查两版补论各 46 页、99 个编号公式和 138 个证明位置。

### 附录 G 的 40 个核查入口

| 页 | 物理问题 | 源文件 | 依赖路径数 |
| --- | --- | --- | --- |
| G.2 · 353 | 量子比特评分 | [`Pauli.contrast`](formal/SymmetryOrder/Reaction/Contrast.lean#L40) | [18](PATHS.txt#L6571) |
| G.3 · 354 | 局部称序和变化 | [`Pauli.local_drift`](formal/SymmetryOrder/Reaction/Rate.lean#L62) | [26](PATHS.txt#L6619) |
| G.4 · 354 | 装置反作用的两项收益 | [`partition`](formal/SymmetryOrder/Reaction/Gains.lean#L64) | [23](PATHS.txt#L6703) |
| G.5 · 355 | 五次测量的反演 | [`extract`](formal/SymmetryOrder/Reaction/Five.lean#L59) | [16](PATHS.txt#L6754) |
| G.6 · 355 | 旧参照检验 | [`bridge`](formal/SymmetryOrder/Reaction/Bridge.lean#L21) | [21](PATHS.txt#L6832) |
| G.8 · 356 | 零输入与解唯一性 | [`Flow.isolated`](formal/SymmetryOrder/Reaction/Flow.lean#L44) | [2](PATHS.txt#L6930) |
| G.10 · 357 | 装置与引力约束的局部解 | [`Cell.local_solution`](formal/SymmetryOrder/Reaction/Constraint.lean#L63) | [26](PATHS.txt#L6983) |
| G.12 · 358 | 有限阶记录辨识的充要条件 | [`Cell.iff_test`](formal/SymmetryOrder/Reaction/Rank.lean#L49) | [26](PATHS.txt#L7193) |
| G.15 · 360 | 从历史到引力总量 | [`Cell.Family.chain`](formal/SymmetryOrder/Reaction/Pipeline.lean#L44) | [26](PATHS.txt#L7123) |
| G.15 · 360 | 三方向长度和伸缩率 | [`Cell.Family.law3`](formal/SymmetryOrder/Reaction/Anisotropy.lean#L36) | [26](PATHS.txt#L7316) |
| G.17 · 361 | 功率与方向压力 | [`Cell.energyD`](formal/SymmetryOrder/Reaction/Power.lean#L41) | [21](PATHS.txt#L7358) |
| G.19 · 362 | 单份量子态的预报限制 | [`Cell.Ensemble.minimax`](formal/SymmetryOrder/Reaction/Preparation.lean#L77) | [26](PATHS.txt#L7465) |
| G.22 · 363 | 有源的平滑分支 | [`Release.coupled`](formal/SymmetryOrder/Reaction/Torque.lean#L51) | [26](PATHS.txt#L7519) |
| G.24 · 364 | 对忠实因果评分的限制 | [`Release.faithful`](formal/SymmetryOrder/Reaction/Obstruction.lean#L29) | [21](PATHS.txt#L7596) |
| G.24 · 364 | 过去相同，最优读数改变 | [`Release.failure`](formal/SymmetryOrder/Reaction/Obstruction.lean#L45) | [26](PATHS.txt#L7619) |
| G.26 · 365 | 从镜像实验恢复纵向源 | [`Closed.Orbit.longitudinal`](formal/SymmetryOrder/Reaction/Orbit.lean#L71) | [26](PATHS.txt#L7851) |
| G.27 · 366 | 封闭圆球的尺度律 | [`Closed.Orbit.from_information`](formal/SymmetryOrder/Reaction/Closure.lean#L37) | [26](PATHS.txt#L7963) |
| G.28 · 366 | 称序和与半径相同、能量不同 | [`Closed.Event.distinct`](formal/SymmetryOrder/Reaction/Pointwise.lean#L80) | [26](PATHS.txt#L7795) |
| G.33 · 369 | 没有类时等距流 | [`Pulse.obstruction`](formal/SymmetryOrder/Reaction/Rigid.lean#L39) | [10](PATHS.txt#L8613) |
| G.33 · 369 | 压力改变而总量恒定 | [`Pulse.constant`](formal/SymmetryOrder/Reaction/RigidGain.lean#L51) | [26](PATHS.txt#L8681) |
| G.36 · 370 | 读出几何与应力关联 | [`Joint.extracted`](formal/SymmetryOrder/Reaction/Six.lean#L73) | [13](PATHS.txt#L8095) |
| G.38 · 371 | 相干模型的可逆性 | [`Coherent.Motion.onto`](formal/SymmetryOrder/Reaction/Defect.lean#L42) | [11](PATHS.txt#L8215) |
| G.39 · 372 | 完整的联合可辨识性 | [`Coherent.Motion.closed_system`](formal/SymmetryOrder/Reaction/Backwards.lean#L71) | [26](PATHS.txt#L8253) |
| G.40 · 372 | 固定空间的两次扫描 | [`Coherent.Motion.stationary`](formal/SymmetryOrder/Reaction/Unbroken.lean#L44) | [26](PATHS.txt#L8332) |
| G.42 · 373 | 两个比特间的相位记录 | [`Kick.complete`](formal/SymmetryOrder/Reaction/Bell.lean#L18) | [26](PATHS.txt#L8402) |
| G.43 · 374 | 有限样本的误差下界 | [`Copies.density_bound`](formal/SymmetryOrder/Reaction/Projective.lean#L52) | [25](PATHS.txt#L8523) |
| G.44 · 374 | 引力结合能 | [`Material.binding`](formal/SymmetryOrder/Reaction/Star.lean#L71) | [9](PATHS.txt#L8728) |
| G.46 · 375 | 非静态尘埃球的守恒质量 | [`Cloud.internal`](formal/SymmetryOrder/Reaction/CloudLaw.lean#L36) | [26](PATHS.txt#L8813) |
| G.48 · 376 | 无穷远的加权测量 | [`Tail.Profile.iff_weighted`](formal/SymmetryOrder/Reaction/TailTest.lean#L38) | [26](PATHS.txt#L8995) |
| G.51 · 378 | 平移不变的圆柱与有限可加性 | [`Support.cannot_extend`](formal/SymmetryOrder/Reaction/Replication.lean#L42) | [26](PATHS.txt#L9534) |
| G.54 · 379 | 非线性能谱下的引力总量 | [`Spectrum.Path.transport`](formal/SymmetryOrder/Reaction/SpectrumLaw.lean#L33) | [26](PATHS.txt#L9618) |
| G.54 · 379 | 两次能量的比值 | [`Spectrum.Path.ratio`](formal/SymmetryOrder/Reaction/SpectrumLaw.lean#L47) | [26](PATHS.txt#L9654) |
| G.55 · 380 | 功率与虚功 | [`Spectrum.Path.power`](formal/SymmetryOrder/Reaction/SpectrumLaw.lean#L58) | [26](PATHS.txt#L9710) |
| G.55 · 380 | 由法向约束推出空间方程 | [`Spectrum.Path.einstein`](formal/SymmetryOrder/Reaction/SpectrumField.lean#L46) | [26](PATHS.txt#L9738) |
| G.57 · 381 | 固定扇区内的唯一演化 | [`Spectrum.Radius.deterministic`](formal/SymmetryOrder/Reaction/RegularPair.lean#L48) | [25](PATHS.txt#L10193) |
| G.58 · 381 | 所有时间导数相同 | [`Spectrum.Radius.equal_jets`](formal/SymmetryOrder/Reaction/EqualJets.lean#L54) | [18](PATHS.txt#L9910) |
| G.59 · 382 | 无法仅据过去记录预报能量 | [`Spectrum.Radius.no_future_reader`](formal/SymmetryOrder/Reaction/Signals.lean#L39) | [26](PATHS.txt#L10081) |
| G.61 · 383 | 观测量合成的充要条件 | [`Spectrum.available`](formal/SymmetryOrder/Reaction/Threshold.lean#L32) | [12](PATHS.txt#L9948) |
| G.62 · 383 | 良定反例与三种读数 | [`Spectrum.Radius.counterexample`](formal/SymmetryOrder/Reaction/RegularPair.lean#L60) | [26](PATHS.txt#L10220) |
| G.63 · 384 | 误差容限的严格界 | [`Spectrum.threshold_noise`](formal/SymmetryOrder/Reaction/Sensitivity.lean#L41) | [3](PATHS.txt#L10039) |

## 附录 F 的复验路线

第 284 至 331 页提出定理 107 至 187 和式（401）至（586）。第 332 至 352 页给出 42 段摘录和全部新增入口。下表选取其中 27 条，最后一栏链接到对应入口的实测依赖路径。其余见[完整索引](PROOFS.md)。第 5.2 版新增 154 个库模块、177 个依赖入口、3,114 条路径和 225 组共 943 项排除检查。

**审阅推理时先分开两个方向。** 定理 111 从可独立检验的内部响应、代数生成和零端口得到历史辨识。定理 114 给出没有足够响应控制时的无边界反例。定理 125 使用固定空间几何与指定体积标定。在物质球上，先看定理 177 和 179 的空间与时间方程，最后看定理 180 怎样让称序仪器读到该质量。定理 182 还检验旧参照是否有效。把三条入口逐一追到声明的类型，可以检查哪一步要求的是可辨识、质量标定或动力学。

| 节 · 页 | 检查 | Lean 声明 | 路径 |
| --- | --- | --- | --- |
| F.85 · 326 | 整体定理 | [`Body.Model.whole`](formal/SymmetryOrder/Intrinsic/Whole.lean#L57) | [53](PATHS.txt#L6015) |
| F.3 · 285 | 非线性称序 | [`sum`](formal/SymmetryOrder/Intrinsic/Nonlinear.lean#L32) | [15](PATHS.txt#L3266) |
| F.4 · 286 | 速率符号 | [`Shift.two`](formal/SymmetryOrder/Intrinsic/Shift.lean#L73) | [24](PATHS.txt#L3315) |
| F.6 · 287 | 逐尺度传播 | [`Precision.isolated`](formal/SymmetryOrder/Intrinsic/LocalChange.lean#L37) | [6](PATHS.txt#L3069) |
| F.7 · 287 | 历史制备 | [`Precision.Device.reference`](formal/SymmetryOrder/Intrinsic/Instant.lean#L138) | [32](PATHS.txt#L3096) |
| F.11 · 289 | 光滑分支 | [`Delay.faithful`](formal/SymmetryOrder/Intrinsic/BlindPast.lean#L46) | [15](PATHS.txt#L3172) |
| F.15 · 291 | 环境记录 | [`Exchange.Dilation.criterion`](formal/SymmetryOrder/Intrinsic/Resolved.lean#L79) | [32](PATHS.txt#L3989) |
| F.17 · 292 | 可逆推的损失 | [`Exchange.Flip.reduced`](formal/SymmetryOrder/Intrinsic/Flip.lean#L67) | [23](PATHS.txt#L3940) |
| F.52 · 310 | 量子仪器 | [`Exchange.Dilation.protocol`](formal/SymmetryOrder/Intrinsic/Protocol.lean#L27) | [46](PATHS.txt#L5526) |
| F.24 · 296 | 静态结论 | [`full`](formal/SymmetryOrder/Intrinsic/Complete.lean#L53) | [32](PATHS.txt#L3458) |
| F.22 · 295 | 扫描判据 | [`scan_iff`](formal/SymmetryOrder/Intrinsic/Cells.lean#L56) | [3](PATHS.txt#L3448) |
| F.28 · 298 | 方向公式 | [`pair_signal`](formal/SymmetryOrder/Intrinsic/Principal.lean#L37) | [2](PATHS.txt#L3523) |
| F.30 · 299 | 压力功 | [`Homogeneous.work`](formal/SymmetryOrder/Intrinsic/Work.lean#L33) | [6](PATHS.txt#L3537) |
| F.34 · 301 | 换时预报 | [`Torus.record`](formal/SymmetryOrder/Intrinsic/Forecast.lean#L53) | [32](PATHS.txt#L3642) |
| F.59 · 313 | 恒星束缚 | [`Star.Body.overcounts`](formal/SymmetryOrder/Intrinsic/Binding.lean#L95) | [5](PATHS.txt#L4596) |
| F.63 · 315 | 无穷总量 | [`divergent`](formal/SymmetryOrder/Intrinsic/Cylinder.lean#L55) | [22](PATHS.txt#L4628) |
| F.68 · 318 | 球帽误差 | [`Balls.Cone.minimax`](formal/SymmetryOrder/Intrinsic/Sky.lean#L60) | [33](PATHS.txt#L4740) |
| F.69 · 318 | 最优分布 | [`Balls.Cone.optimum_iff`](formal/SymmetryOrder/Intrinsic/Rigidity.lean#L86) | [32](PATHS.txt#L4809) |
| F.71 · 319 | 单点障碍 | [`Star.Twins.impossible`](formal/SymmetryOrder/Intrinsic/Twins.lean#L42) | [5](PATHS.txt#L5726) |
| F.72 · 320 | 曲率标尺 | [`Tidal.exact_mass`](formal/SymmetryOrder/Intrinsic/Tidal.lean#L77) | [10](PATHS.txt#L5588) |
| F.75 · 321 | 真空测线 | [`Tidal.recovered`](formal/SymmetryOrder/Intrinsic/VacuumScan.lean#L71) | [37](PATHS.txt#L5648) |
| F.82 · 325 | 空间收敛 | [`Body.Line.integrable`](formal/SymmetryOrder/Intrinsic/Layer.lean#L136) | [13](PATHS.txt#L5868) |
| F.84 · 326 | 时变物质 | [`Body.Model.conserved`](formal/SymmetryOrder/Intrinsic/SourceMotion.lean#L66) | [20](PATHS.txt#L5993) |
| F.86 · 327 | 一个读数 | [`Radio.one_gain`](formal/SymmetryOrder/Intrinsic/GainMass.lean#L65) | [44](PATHS.txt#L6070) |
| F.87 · 327 | 反向检验 | [`Radio.reference_test`](formal/SymmetryOrder/Intrinsic/RatioLaw.lean#L63) | [32](PATHS.txt#L6150) |
| F.91 · 329 | 动态尘埃 | [`Dust.observed`](formal/SymmetryOrder/Intrinsic/DustEvery.lean#L51) | [87](PATHS.txt#L6311) |
| F.92 · 330 | 严格交换 | [`Dust.trade`](formal/SymmetryOrder/Intrinsic/DustSignal.lean#L57) | [32](PATHS.txt#L6400) |

在本目录安装依赖并构建后，可以分别复查静态读数、物质总质量与膨胀解。

~~~sh
python check_lean.py --trace Intrinsic.full
python check_lean.py --trace Intrinsic.Spherical.Body.Model.whole
python check_lean.py --trace Intrinsic.Spherical.Dust.observed
python intrinsic_checks.py
python check_two_sphere.py --lean
python check_scale.py --lean
cd formal
lake build Mathlib.Analysis.CStarAlgebra.Matrix
cd ..
python check_laboratory.py --lean
~~~

[两球实验](TWO-SPHERE.md)在同一时刻读两次对称收益，无需预存称序和。[独立程序](two_sphere.py)输出相容性、当下称序和、质量平方与质量的向外舍入区间。[验证记录](TWO-SPHERE.txt)包括 13 项测试和 [36 个 Lean 命题](TwoSphere.lean)。这些命题单独编译，未计入下面的正式库或 221 个应用。另可下载[离线图](two-sphere.html)，用 `node check_spheres.mjs` 逐项核对 1,296 组网页与程序的输出。通过有限样本的接收检验不能替代全制备判据。

[守恒推论与尺度补证](SCALE.md)将不变量的逻辑判据用于恒星的整个相对半径剖面。另有 [32 项 Lean 证明](ScaleTest.lean) 和 [6 项测试](check_scale.py)，见[运行记录](SCALE.txt)。

[量子参照与尘埃球](LABORATORY.md)给出可复算的端到端实例。两个正交制备、时变装置、静态恒星与膨胀尘埃的源积分和外部读数均已指定。见 [24 个 Lean 命题](Laboratory.lean)、[5 项有理数检验](check_laboratory.py)与[单独记录](LABORATORY.txt)。

## 附录 E 的复验路线

第 5.1 版第 253 至 270 页给出定理 92 至 106。第 271 至 283 页逐段摘录证明。先检查[收缩标尺](formal/SymmetryOrder/Kasner/Snapshots.lean#L57)如何恢复固定轴序的真空历史概率律，再比较[普通增益](formal/SymmetryOrder/Kasner/Indistinguishable.lean#L35)和[一次非线性补测](formal/SymmetryOrder/Kasner/Signals.lean#L57)。读数相同与历史相同是两个不同的断言。

从[点上标定](formal/SymmetryOrder/Kasner/Plane.lean#L64)到[整周变差](formal/SymmetryOrder/Kasner/Shape.lean#L77)，保留同一切片上两个相等且非零的端点质量。接着改用[平行环面](formal/SymmetryOrder/Kasner/FlatSweep.lean#L57)。这个试验保持时空、起始质量和局部规则完全相同，单独改变扫描。再固定起伏扫描，检查[两时刻幂界](formal/SymmetryOrder/Kasner/Bounds.lean#L45)和[全记录的精度下界](formal/SymmetryOrder/Kasner/WorstCase.lean#L47)。

以下相对路径以本目录为起点。路径数表示在内核重放后查到的指定依赖。所有入口加前缀 `Kasner.`。

| 页 | 要验证的结论 | 入口 | 已核对的路径数 |
| --- | --- | --- | --- |
| 253 | 由三个增益恢复特征多项式 | [`Spectrum.characteristic`](formal/SymmetryOrder/Kasner/ThreeGains.lean#L57) | [9](PATHS.txt#L2782) |
| 254 | 三个读数在正交共轭下不变 | [`Spectrum.invariant`](formal/SymmetryOrder/Kasner/Rotations.lean#L47) | [4](PATHS.txt#L2793) |
| 254 | 相同主速率谱与不同的定向截面 | [`Spectrum.orientation`](formal/SymmetryOrder/Kasner/Rotations.lean#L55) | [5](PATHS.txt#L2799) |
| 255 | 三轴时空的真空方程 | [`Powers.vacuum`](formal/SymmetryOrder/Kasner/Metric.lean#L45) | [4](PATHS.txt#L2806) |
| 255 | 三轴真空中的非零曲率 | [`Powers.curved`](formal/SymmetryOrder/Kasner/Metric.lean#L63) | [3](PATHS.txt#L2812) |
| 256 | 收缩方向的标尺与跨时刻称序参照 | [`transfer`](formal/SymmetryOrder/Kasner/Snapshots.lean#L57) | [10](PATHS.txt#L2817) |
| 257 | 非线性探测器的三阶不变量 | [`Powers.moment`](formal/SymmetryOrder/Kasner/Moments.lean#L58) | [7](PATHS.txt#L2829) |
| 257 | 全部时刻的标量记录相同 | [`coincide`](formal/SymmetryOrder/Kasner/Indistinguishable.lean#L35) | [7](PATHS.txt#L2838) |
| 257 | 三轴族的一次非线性补测 | [`single`](formal/SymmetryOrder/Kasner/Signals.lean#L57) | [8](PATHS.txt#L2847) |
| 258 | 周期图面的唯一覆盖 | [`Graph.covers`](formal/SymmetryOrder/Kasner/Foliation.lean#L49) | [3](PATHS.txt#L2870) |
| 258 | 倾斜图面的面积元 | [`Surface.metric`](formal/SymmetryOrder/Kasner/Plane.lean#L32) | [3](PATHS.txt#L2875) |
| 259 | 倾斜切平面的时空曲率 | [`Surface.spatial`](formal/SymmetryOrder/Kasner/Plane.lean#L51) | [1](PATHS.txt#L2880) |
| 259 | 图面上的局部标定 | [`Surface.calibrated`](formal/SymmetryOrder/Kasner/Plane.lean#L64) | [4](PATHS.txt#L2883) |
| 259 | 从逐点测试到周期质量曲线 | [`entire`](formal/SymmetryOrder/Kasner/Meter.lean#L42) | [7](PATHS.txt#L2889) |
| 260 | 无退化端点的整周变差 | [`variation`](formal/SymmetryOrder/Kasner/Shape.lean#L77) | [11](PATHS.txt#L2898) |
| 260 | 三条标尺确定的正扫描总量 | [`reading`](formal/SymmetryOrder/Kasner/Meter.lean#L58) | [6](PATHS.txt#L2911) |
| 261 | 在同一三轴真空中比较两种正则扫描 | [`FlatSweep.distinct`](formal/SymmetryOrder/Kasner/FlatSweep.lean#L57) | [8](PATHS.txt#L3054) |
| 261 | 由一个读数预报任意正时刻的标定扫描 | [`calibrated_forecast`](formal/SymmetryOrder/Kasner/Recovery.lean#L48) | [11](PATHS.txt#L2857) |
| 262 | 面积函数的全局支撑不等式 | [`Leaf.tangent`](formal/SymmetryOrder/Kasner/Area.lean#L73) | [6](PATHS.txt#L2919) |
| 263 | 总量在两个时刻之间的幂界 | [`Powers.bound`](formal/SymmetryOrder/Kasner/Bounds.lean#L45) | [10](PATHS.txt#L2927) |
| 263 | 三轴真空扫描总量严格下降 | [`Powers.decreasing`](formal/SymmetryOrder/Kasner/Bounds.lean#L57) | [6](PATHS.txt#L2939) |
| 264 | 小斜率极限与早期幂次 | [`Powers.early_limit`](formal/SymmetryOrder/Kasner/FirstPower.lean#L33) | [8](PATHS.txt#L2947) |
| 264 | 大斜率极限与晚期幂次 | [`Powers.late_limit`](formal/SymmetryOrder/Kasner/LastPower.lean#L56) | [7](PATHS.txt#L2957) |
| 266 | 同一完整标量记录下总量比无上界 | [`all_times`](formal/SymmetryOrder/Kasner/Indistinguishable.lean#L55) | [10](PATHS.txt#L2966) |
| 266 | 标量时间记录的倍数估计障碍 | [`no_factor`](formal/SymmetryOrder/Kasner/Indistinguishable.lean#L44) | [7](PATHS.txt#L2978) |
| 267 | 跨时刻和补测参数的一致误差界 | [`Noise.uniform`](formal/SymmetryOrder/Kasner/Uniform.lean#L50) | [5](PATHS.txt#L2987) |
| 267 | 非线性补测在有限精度下的相对误差障碍 | [`Noise.indistinguishable`](formal/SymmetryOrder/Kasner/Precision.lean#L54) | [8](PATHS.txt#L2994) |
| 268 | 由行列式控制两个非负坐标 | [`Noise.controls`](formal/SymmetryOrder/Kasner/Modulus.lean#L79) | [6](PATHS.txt#L3004) |
| 269 | 单个带误差的补测给出全局绝对误差上界 | [`Noise.upper`](formal/SymmetryOrder/Kasner/WorstCase.lean#L37) | [9](PATHS.txt#L3012) |
| 270 | 任意全记录估计器的绝对误差下界 | [`Noise.unavoidable`](formal/SymmetryOrder/Kasner/WorstCase.lean#L47) | [7](PATHS.txt#L3023) |
| 283 | 三轴真空的辨识、测量与演化 | [`full`](formal/SymmetryOrder/Kasner/Conclusion.lean#L26) | [20](PATHS.txt#L3032) |

```sh
python check_lean.py --trace Kasner.full
python check_lean.py --trace Kasner.FlatSweep.distinct
python check_lean.py --trace Kasner.Noise.unavoidable
python kasner_checks.py
```

## 第四部分的复验路线

第 5.0 版在第 151 至 196 页加入方向、剪切和逐层内部响应。第 197 页是结论。[前一版](https://github.com/beiyu252/papers/tree/8c87353e070e00673acd89ac069f5db4dab44b67/symmetry-order)保留双速率阶段的原文。

### 怎样从结论回查物理假设

1. 从 [无外源分叉](formal/SymmetryOrder/Directional/ScalarRicci.lean#L38)开始。固定同一个标量势，比较相同过去和不同未来。此时不能从隔离推出历史态可辨识性。[更一般的结论](formal/SymmetryOrder/Directional/NoGo.lean#L26)只要求忠实区分不同的过去记录。
2. 查看 [内部方程](formal/SymmetryOrder/Directional/Histories.lean#L25)的输入。当前切片能读出当前场，所有时刻的场一起生成历史代数。逐层增量由下一层的读数和外部输入控制。隔离将输入置零。[阈值定理](formal/SymmetryOrder/Directional/OptimalTime.lean#L32)同时检查充分性和反向反例。[稠密性](formal/SymmetryOrder/Directional/Histories.lean#L44)和[态的唯一性](formal/SymmetryOrder/Directional/Histories.lean#L54)是结论。
3. [读数判据](formal/SymmetryOrder/Directional/Conservation.lean#L49)对所有制备和偏置量化。正参照还要求制备可区分。查看 [由标尺到总量](formal/SymmetryOrder/Directional/ReadingChain.lean#L81) 时，先核对标记、时间换算、参考长度、曲面局部几何与独立的引力标定。只有选好同一组扫描才可比较不同时刻的总量。“固定”约束所有方向的长度。
4. 对[含尘埃和电磁场的完整推导](formal/SymmetryOrder/Directional/Complete.lean#L30)，从 [Laboratory](formal/SymmetryOrder/Directional/Laboratory.lean#L21) 出发。相同的全部时间记录分离标签。场方程先给出轨道唯一性，才允许用一个时刻代替整个历史。比较[静态实例](formal/SymmetryOrder/Directional/Realization.lean#L38)和[一般功率判据](formal/SymmetryOrder/Directional/PowerMeter.lean#L38)。后者等价于整个开区间上总量恒定。
5. [标量记录反演](formal/SymmetryOrder/Directional/TemporalMeter.lean#L28)和[二阶不足](formal/SymmetryOrder/Directional/TemporalLimit.lean#L30)使用同一个固有时钟、零宇宙学常数和已知的圆切片条件。反演时未输入半径。比较两条轨道时，参照来自相同的制备对。定理 91 的形式化版本还返回每条轨道的反演等式。

**证明边界。** 内核检查数学蕴含、声明依赖和指定排除项。标架、曲面面积及扫描数据与物理几何的对应需要单独检查。独立的 [坐标复算](directional_checks.py) 从显式度规和微分形式核对分量，不代替流形拼接或物理实验。量子部分以给定代数与滤波实验为前提。未建立一套普适的量子引力能量定义。

| 页 | 要验证的结论 | 入口 | 已核对的路径数 |
| --- | --- | --- | --- |
| 152–153 | 无源标量引力分叉 | [`Branch.isolated_pair`](formal/SymmetryOrder/Directional/ScalarRicci.lean#L38) | [14](PATHS.txt#L2038) |
| 154–156 | 任意闭子代数的精确阈值 | [`Response.real_test`](formal/SymmetryOrder/Directional/OptimalTime.lean#L32) | [13](PATHS.txt#L2087) |
| 157 | 由输入隔离生成全部历史 | [`Response.Network.full`](formal/SymmetryOrder/Directional/Histories.lean#L44) | [5](PATHS.txt#L2102) |
| 158 | 有局部耦合界的量子演化 | [`Response.Spin.tomography`](formal/SymmetryOrder/Directional/Quantum.lean#L61) | [5](PATHS.txt#L2116) |
| 160–162 | 膨胀与剪切的两个增益 | [`Axes.shear_gain`](formal/SymmetryOrder/Directional/Gains.lean#L40) | [4](PATHS.txt#L2159) |
| 163 | 有参照的七组读数 | [`Axes.seven`](formal/SymmetryOrder/Directional/Gains.lean#L66) | [3](PATHS.txt#L2180) |
| 164 | 标定误差的最优上界 | [`Axes.sharp`](formal/SymmetryOrder/Directional/Noise.lean#L32) | [4](PATHS.txt#L2204) |
| 165–166 | 隔离、称序守恒与总量 | [`Survey.closed_system`](formal/SymmetryOrder/Directional/Total.lean#L60) | [15](PATHS.txt#L2240) |
| 166–167 | 从实际长度读数到整体能量 | [`Survey.from_rods`](formal/SymmetryOrder/Directional/ReadingChain.lean#L81) | [16](PATHS.txt#L2354) |
| 169–170 | 量子可达区间 | [`Filtered.Twin.exact_range`](formal/SymmetryOrder/Directional/SharpInterval.lean#L49) | [5](PATHS.txt#L2311) |
| 171–172 | 量子滤波到含引力总量 | [`Filtered.chain`](formal/SymmetryOrder/Directional/QuantumChain.lean#L38) | [10](PATHS.txt#L2342) |
| 173–174 | 同一圆三球的两种总量 | [`Hopf.two_totals`](formal/SymmetryOrder/Directional/PathChoice.lean#L39) | [5](PATHS.txt#L2381) |
| 175–177 | 封闭真空解的全过程 | [`Berger.Ensemble.chain`](formal/SymmetryOrder/Directional/VacuumMeter.lean#L27) | [18](PATHS.txt#L2411) |
| 178–179 | 标量预测没有统一倍数界 | [`Taub.no_factor`](formal/SymmetryOrder/Directional/Unbounded.lean#L31) | [8](PATHS.txt#L2455) |
| 180 | 非平直真空中的零点与尖点 | [`Taub.crossing`](formal/SymmetryOrder/Directional/Crossing.lean#L52) | [10](PATHS.txt#L2571) |
| 181–182 | 从物理分量方程到常微分方程 | [`Berger.Matter.Path.reduce`](formal/SymmetryOrder/Directional/Physical.lean#L41) | [9](PATHS.txt#L2472) |
| 183 | 剪切、电磁场与总量变化 | [`Berger.Matter.Path.forecast`](formal/SymmetryOrder/Directional/MatterTransport.lean#L81) | [6](PATHS.txt#L2500) |
| 184 | 含物质和引力的完整推导 | [`Berger.Matter.Laboratory.full`](formal/SymmetryOrder/Directional/Complete.lean#L30) | [21](PATHS.txt#L2515) |
| 185–186 | 电磁场变化的静态闭宇宙 | [`Berger.Matter.Standing.realized`](formal/SymmetryOrder/Directional/Realization.lean#L38) | [16](PATHS.txt#L2553) |
| 187 | 相同守恒参照与不同空间收敛性 | [`Outer.compare`](formal/SymmetryOrder/Directional/EndsPair.lean#L41) | [12](PATHS.txt#L2598) |
| 189 | 直接检验仪器总量恒定 | [`Berger.Matter.Laboratory.power_test`](formal/SymmetryOrder/Directional/PowerMeter.lean#L38) | [13](PATHS.txt#L2628) |
| 190–191 | 守恒参照与任意短时间内的总量变化 | [`Berger.Ensemble.drift`](formal/SymmetryOrder/Directional/VacuumDrift.lean#L52) | [10](PATHS.txt#L2668) |
| 191 | 同一制备空间上的运动真空反例 | [`Taub.two_histories`](formal/SymmetryOrder/Directional/MovingPair.lean#L46) | [11](PATHS.txt#L2688) |
| 192–194 | 单个标量时间记录恢复含引力总量 | [`Berger.Trace.timed`](formal/SymmetryOrder/Directional/TemporalMeter.lean#L28) | [14](PATHS.txt#L2728) |
| 195–196 | 同一对真空解的精确时间阶数 | [`Taub.optimal`](formal/SymmetryOrder/Directional/TemporalLimit.lean#L30) | [18](PATHS.txt#L2762) |

在本目录配置好依赖后，可以选择目标检查。每次调用都会先做完整的内核重验。若只需查看依赖，请打开[存档](PATHS.txt)或[交互导读](proof-map.html)。

```sh
python check_lean.py --trace Directional.Response.Network.full
python check_lean.py --trace Directional.Survey.from_rods
python check_lean.py --trace Directional.Berger.Matter.Laboratory.full
python check_lean.py --trace Directional.Berger.Matter.Laboratory.power_test
python check_lean.py --trace Directional.Berger.Trace.timed
python check_lean.py --trace Directional.Taub.optimal
```

## 第三部分的复验路线

先复核两项预测实验。法向应变率确定反射，两次优化之和等于同一时刻的合并增益。要证明跨时刻守恒，再检查切片能否区分完整历史代数上的态。这项判据不涉及能量和时间平移群。两张切片如果丢失同一部分信息，彼此增益仍可相等，所以比较基准要包括完整历史。

再读声明中关于制备、标定与扫描的条件。可区分的制备给出正参照，独立的局部试验给出质量尺度。各向长度固定时，标定后的总变差及其在固定扫描族上的下确界都不变。量子分支还规定算符、滤波和独立副本。无穷端是否有限、整体定义是否由物理唯一选定，都须另作检验。

| 页码 | 复核对象 | Lean 声明 | 依赖条数 |
| --- | --- | --- | --- |
| 65–72 | 反射与残差的独立优化 | [`Experiment.characterize`](formal/SymmetryOrder/Rate/Readings.lean#L76) | [4](PATHS.txt#L1236) |
| 73–80 | 面片混合、平直检验与归一化 | [`Directions.Tests.unique`](formal/SymmetryOrder/Rate/Directions.lean#L142) | [9](PATHS.txt#L1344) |
| 81–84 | 从正参照和各向固定到扫描总量 | [`whole`](formal/SymmetryOrder/Rate/Bridge.lean#L53) | [28](PATHS.txt#L1367) |
| 88–93 | 同一解的两次访问，固定扫描 | [`Shape.counterexample`](formal/SymmetryOrder/Rate/Solution.lean#L52) | [24](PATHS.txt#L1468) |
| 97–102 | 量子方向读数与固定几何 | [`QShape.conservation`](formal/SymmetryOrder/Rate/QuantumHistory.lean#L75) | [14](PATHS.txt#L1557) |
| 103–107 | 全体历史态的可辨识性判据 | [`Tomography.cstar_iff`](formal/SymmetryOrder/Rate/CStarScope.lean#L31) | [10](PATHS.txt#L1604) |
| 103–107 | 逐层传播的充分条件 | [`Tomography.Propagation.conserve`](formal/SymmetryOrder/Rate/Propagation.lean#L59) | [5](PATHS.txt#L1616) |
| 108 | 直接从可辨识性到静态总量 | [`Tomography.stationary`](formal/SymmetryOrder/Rate/Physical.lean#L46) | [23](PATHS.txt#L1630) |
| 108 | 一般形变的变化界 | [`Tomography.evolution`](formal/SymmetryOrder/Rate/Physical.lean#L56) | [11](PATHS.txt#L1655) |
| 108 | 量子分支的静态总量 | [`Tomography.quantum_fixed`](formal/SymmetryOrder/Rate/Physical.lean#L75) | [12](PATHS.txt#L1668) |
| 109–113 | 经典同比例伸缩 | [`Stretch.spatial`](formal/SymmetryOrder/Rate/TwoScales.lean#L33) | [14](PATHS.txt#L1692) |
| 109–113 | 量子同比例伸缩 | [`Stretch.quantum`](formal/SymmetryOrder/Rate/TwoScales.lean#L47) | [15](PATHS.txt#L1708) |
| 109–113 | 例外速率和无穷端 | [`Stretch.exceptional`](formal/SymmetryOrder/Rate/FiniteSpeeds.lean#L78) | [4](PATHS.txt#L1728) |
| 114–116 | 随机弧线与分割面的面积界 | [`Ripple.sampled_bound`](formal/SymmetryOrder/Rate/ArcTest.lean#L80) | [10](PATHS.txt#L1749) |
| 117–121 | 扫描优化后仍有严格差距 | [`Shape.Lens.Scans.counterexample`](formal/SymmetryOrder/Rate/Separated.lean#L72) | [20](PATHS.txt#L1794) |
| 122 | 由方向和参照读出差距 | [`Shape.Lens.Scans.gap_from_gains`](formal/SymmetryOrder/Rate/Minimized.lean#L65) | [19](PATHS.txt#L1816) |
| 123–125, 135 | 双速率定律 | [`Sharp.Family.two_speed`](formal/SymmetryOrder/Rate/OptimalPair.lean#L65) | [14](PATHS.txt#L1907) |
| 126–127 | 高度矩 | [`Sharp.Sampling.even`](formal/SymmetryOrder/Rate/Deficit.lean#L81) | [10](PATHS.txt#L1837) |
| 128–130 | 切平面比较 | [`Sharp.Rates.compare`](formal/SymmetryOrder/Rate/FaceBound.lean#L76) | [5](PATHS.txt#L1866) |
| 131–132 | 体积偏差 | [`Sharp.Sampling.bias_bound`](formal/SymmetryOrder/Rate/VolumeBias.lean#L52) | [8](PATHS.txt#L1849) |
| 133 | 平分界 | [`Sharp.separator`](formal/SymmetryOrder/Rate/SharpLeaf.lean#L74) | [12](PATHS.txt#L1873) |
| 134–135 | 取等扫描 | [`Sharp.Family.Axes.costs`](formal/SymmetryOrder/Rate/OptimalPair.lean#L47) | [10](PATHS.txt#L1895) |
| 136 | 优化差 | [`Sharp.optimized_gap`](formal/SymmetryOrder/Rate/ExactVisits.lean#L68) | [9](PATHS.txt#L1923) |
| 137 | 体积历史的误差 | [`Sharp.minimax`](formal/SymmetryOrder/Rate/ExactVisits.lean#L74) | [5](PATHS.txt#L1934) |
| 138–140 | 双标尺反演 | [`Sharp.physical`](formal/SymmetryOrder/Rate/TwoRods.lean#L50) | [16](PATHS.txt#L1952) |
| 141–142 | 最佳系数 | [`Sharp.Stability.optimal`](formal/SymmetryOrder/Rate/SharpConstant.lean#L35) | [8](PATHS.txt#L2019) |
| 143 | 增益误差 | [`Sharp.Stability.normalized`](formal/SymmetryOrder/Rate/SharpConstant.lean#L77) | [7](PATHS.txt#L2029) |
| 144–146 | 四次访问的解 | [`Sharp.Rod.fields`](formal/SymmetryOrder/Rate/SingleSignal.lean#L71) | [11](PATHS.txt#L1970) |
| 147 | 信号和总量 | [`Sharp.Rod.table`](formal/SymmetryOrder/Rate/VisitTable.lean#L40) | [9](PATHS.txt#L1983) |
| 148 | 单标尺下界 | [`Sharp.Rod.obstruction`](formal/SymmetryOrder/Rate/SingleSignal.lean#L80) | [15](PATHS.txt#L1994) |
| 149 | 最优方向 | [`Sharp.Rod.attains`](formal/SymmetryOrder/Rate/SingleSignal.lean#L55) | [6](PATHS.txt#L2011) |

在 `verification` 目录中逐条追查。前两条分别核对静态推导与优化后的反例，最后一条独立复算坐标恒等式。

```sh
python check_lean.py --trace Rate.Tomography.stationary
python check_lean.py --trace Rate.Shape.Lens.Scans.counterexample
python rate_checks.py
python check_lean.py --trace Rate.Shape.Sharp.Family.two_speed
python check_lean.py --trace Rate.Shape.Sharp.physical
python check_lean.py --trace Rate.Shape.Sharp.Rod.obstruction
```

[路径记录](PATHS.txt)列出内核重验后的依赖。[符号复算](RATE.txt)另核对剪切坐标中的 16 个混合爱因斯坦张量分量和 4 个物质方程。Lean 的定理类型列明几何输入，管状坐标和换元等几何论证见正文。

第 48 至 53 节有三条可以分别核对的推理。

1. 从任意光滑半体积分割面的加权高度矩出发，控制辅助映射的体积偏差，证明曲率积分下界。再用两条实际扫描取等。此步不使用预测守恒。
2. 两根标尺的增益通过同一个早期参照反演。把方向速率代回已经独立求出的几何最优值。稳定性常数对应平方速率误差，增益误差另有一个换算因子。
3. 先选定一根标尺，再计算一条闭合历史上的四个事件，检验场方程、读数重合和误差下界。方向变化时允许更换构造。取等证明与下界分开。

[符号复算](sharp_checks.py)核对面积和体积雅可比、两条质量曲线、折点两侧的割线恒等式、四次访问和最优系数。Lean 对抽象扫描数据证明积分不等式。连续流形的实现、旋转平均和面积换元由正文给出。

## 第二部分的复验路线

先看第 36 至 42 页的实验前提，再读第 48、56 和 59 页。附录 B.4、B.5 分别摘录静态和运动推导。证明核对使用固定的[源码版本](https://github.com/beiyu252/papers/commit/d39af03d54c07c7d1863c5fee811ed8c6d101dab)和[本次运行记录版本](https://github.com/beiyu252/papers/commit/7679352dd210395ced713d586c1d1c4ba0f6acf9)。

| 问题 | 从哪一条声明开始 | 需要检查的输入 |
| --- | --- | --- |
| 两项是否独立定义 | [`best_residual`](formal/SymmetryOrder/Prediction/Risk.lean#L70) → [`decompose`](formal/SymmetryOrder/Prediction/Risk.lean#L113) · [跨尺度](PATHS.txt#L620) | 标签均值、二阶矩、交叉矩和对称读数子群。两个最优值均可不取到。 |
| 封闭量子过程 | [`quantum`](formal/SymmetryOrder/Prediction/States.lean#L121) · [证明路径](PATHS.txt#L626) | 搬运两个制备的幺正算符。允许各时刻间的演化不同。固定迹参照的[三态判据](PATHS.txt#L646)另需同维的完全正保迹通道。 |
| 引力与物质 | [`histories`](formal/SymmetryOrder/Prediction/Histories.lean#L22) · [经典记录](PATHS.txt#L634) · [联合观测](PATHS.txt#L641) | 物理解空间上两种制备的测度及各时刻完整数据的可测等价。可逆性需要物理根据。这里没有形式化一般爱因斯坦方程的适定性。 |
| 静态引力能量 | [`fixed_prediction`](formal/SymmetryOrder/Gravity/PredictionEnergy.lean#L124) · [22 条路径](PATHS.txt#L663) | 星团输入、共同的固有径向坐标和半径平方固定。不要预填能量相等。 |
| 外端和静态曲面 | [`infinite_prediction`](formal/SymmetryOrder/Gravity/PredictionExamples.lean#L40) · [`family`](formal/SymmetryOrder/Gravity/SurfaceScale.lean#L35) · [有限性反例](PATHS.txt#L687) | 未加尺度权重的积分有界仍允许无穷能量。固定曲面族需要正则邻域、指定面积测度和合法导数。 |
| 一般形变 | [`measured_end`](formal/SymmetryOrder/Gravity/Deformation.lean#L115) · [两种刻度](PATHS.txt#L702) · [非球形伸缩](PATHS.txt#L729) | 存储的参考几何、当前倍率和相应导数。给定一个有限外端后才能应用第二个极限的判据。 |
| 无碰撞尺度界 | [`particles_to_gravity`](formal/SymmetryOrder/Gravity/GasFromTracks.lean#L43) · [21 条路径](PATHS.txt#L745) | 粒子配对、权重、自由粒子的质量壳、测地线时间分量和两个时刻的法向约束。 |
| 闭合反例 | [`counterexample`](formal/SymmetryOrder/Gravity/ObservedCycle.lean#L50) · [25 条路径](PATHS.txt#L776) · [最优误差](PATHS.txt#L809) | 守恒标签可取任意类型。当前内禀距离和膨胀符号在两次事件中完全一致。 |
| 标定的限制 | [`static_choice`](formal/SymmetryOrder/Gravity/TidalChoice.lean#L140) · [压力检验](PATHS.txt#L693) | 两种局部曲率读数在零径压类中重合。混合峰值只检验延拓歧义。 |

### 定理 10 的推理顺序

1. 在同一个球的邻域内，固定半径平方和正半径给出同一半径函数及空间导数。[`same_planes`](formal/SymmetryOrder/Gravity/PredictionEnergy.lean#L61) 和 [`fixed_trials`](formal/SymmetryOrder/Gravity/PredictionEnergy.lean#L82) 建立实验等价。
2. [`predict`](formal/SymmetryOrder/Gravity/PredictionEnergy.lean#L89) 经由双向模拟及两次预测优化推出局部总量相等。[`accumulate`](formal/SymmetryOrder/Gravity/PredictionEnergy.lean#L55) 在每一时刻分别证明逐点反解与原空间积分相同。[`sum_of_information`](formal/SymmetryOrder/Gravity/PredictionEnergy.lean#L93) 才把不同时刻联系起来。
3. [`information_energy`](formal/SymmetryOrder/Gravity/PredictionEnergy.lean#L110) 调用第 15 节的度规总定理，得到局部仪器极限与含引力结合修正的能量。[`finite_prediction`](formal/SymmetryOrder/Gravity/PredictionExamples.lean#L29) 给出正的有限实例。实数存在、正性判据与无穷反例分别检查。

审计还检查特定的反向依赖。例如，`sameTotals` 不能引用引力能量、总积分的守恒或尾部有界条件。粒子占据实验和法向场约束不能调用最后的质量预测式。标量场解不能调用质量差反例及压力功定理。这种检查可发现列出的循环依赖。把某一数学对象认定为自然界的绝对总能量，仍需要独立的物理依据。

## 先读引力证明

[度规总定理](formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L58) 从原始测量出发。[四种读数的相合性](formal/SymmetryOrder/Gravity/ConservationTheorem.lean#L90) 把式（24）、有限性判据和结合修正放在一个声明中。时刻可以取自任意有指定基准时刻的集合。两项证明都没有假设时间平移群。

1. **度规与场方程**　[输入](formal/SymmetryOrder/Gravity/EinsteinInput.lean) 包含正的引力常数、固有距离坐标、规则中心、非负密度、正向半径分支和 $q^2>2/3$，以及法向和径向两个爱因斯坦方程。这里 $q=dr/d\xi$。在这个分支上，约束给出 $Gm/r<1/6$。[度规求导](formal/SymmetryOrder/Gravity/MetricDerivatives.lean) 和[张量计算](formal/SymmetryOrder/Gravity/MetricCurvature.lean) 允许钟速依赖时间。
2. **三种独立定义**　[原坐标中的测量](formal/SymmetryOrder/Gravity/DirectReadings.lean) 从曲率构造两条读数曲线，从自旋或双向潮汐实验定义局部读数，从物质密度与几何权重定义引力能量。标准体的外轨道一致性、弱场惯性能量比及平直极限的连续性决定仪器刻度。采用沿增大半径取共同极限的延拓。没有使用正则哈密顿量、净引力通量或无穷远的光线散射。
3. **由称序守恒取极限**　令 $D_t(s)=D_{S,t}(s)+D_{O,t}(s)$。唯一的演化条件是每个正尺度上 $D_t(s)=D_{t_0}(s)$。若固定空间各方向的长度，在固有距离坐标中固定 $r^2$ 就足够。[空间固定推论](formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L35) 提供这个条件。另一个[较弱条件](formal/SymmetryOrder/Gravity/ConservedSignal.lean) 只要求足够大的尺度上原始信号的平方范数积分相等。
4. **实数判据与结合修正**　先分别证明有限和无界质量两种极限，再用极限唯一性比较时刻。无需交换时间导数和无穷极限。只有在两项均已证明有限后才转成实数做减法。

取光速为 1，记 $M$ 为全部合格局部仪器的共同极限。Lean 所检验的恢复公式及实数形式为

$$
M=\lim_{s\to\infty}\frac{3sD_t(s)}{2\sqrt{2}\,\pi^2 G}
=\int_\Sigma q\epsilon\,dV_h ,
\qquad
M<\infty \ \Longrightarrow\
M=\int_\Sigma\epsilon\,dV_h-\int_\Sigma(1-q)\epsilon\,dV_h .
$$

| 要检验的量 | 已证条件 |
| --- | --- |
| 扩充非负实数读数 | 每时刻均存在，曲线之和守恒使其相等 |
| 唯一有限实数读数 | 当且仅当基准时刻的 $sD_{t_0}(s)$ 在充分大的尺度有界 |
| 严格正性 | 在上述有限性条件下，当且仅当任取一个指定的 $s_*>0$ 有 $D_{t_0}(s_*)\ne0$，也等价于某处密度为正 |

### 稀疏尺度和误差

新增的[采样定理](formal/SymmetryOrder/Gravity/SampledScales.lean#L98)允许任意尺度序列 $s_n\to\infty$。记 $X_t(n)=s_n D_t(s_n)$。只要最终有 $X_t(n)\le X_0(n)+e_t(n)$ 和 $X_0(n)\le X_t(n)+e_t(n)$，其中非负误差 $e_t(n)\to0$，就可推出含引力能量相等。基准序列最终有有限上界等价于总能量有限。两条单向不等式在读数无穷时仍有意义。

在基准有界、误差界趋于有限 $\delta\ge0$ 时，两个实际仪器极限都存在，[相差至多](formal/SymmetryOrder/Gravity/SampledScales.lean#L78) $3\delta/(2\sqrt2\,\pi^2G)$。读数为 1 和 2 的两组 Plummer 度规在[等号例](formal/SymmetryOrder/Gravity/SampledScales.lean#L185)中达到该系数。若两个读数均有限，[放大后的曲线差的绝对值](formal/SymmetryOrder/Gravity/SampledScales.lean#L155)趋于读数差的绝对值除以恢复系数。故沿一列这样的尺度差趋零，等价于总能量相等。有限前缀本身无法检验这个极限条件。

### 怎样从一圈的实测角度得到读数

[陀螺总定理](formal/SymmetryOrder/Gravity/SpinLimit.lean#L90) 给出只用自旋实验的独立检验。沿圆轨道连续跟踪方位角和自旋角，保留跨过整圈的转数。在方位角累计到 $2π$ 时读取自旋相位 $β$，仪器的输入为 $r$ 和 $(β/(2π))^2$。定义里没有使用待求的转速比。真空区域仍可用前面的双向潮汐仪器。

- [从平行移动到相位](formal/SymmetryOrder/Gravity/Gyroscope.lean#L69) 用两个方向的自旋分量求相位导数，证明任意合格记录的一圈角度比。给定正的球内质量，还能反向构造完整记录。
- [沿轨道取样](formal/SymmetryOrder/Gravity/OrbitReadings.lean#L34) 只用固定空间和径向场方程，允许不同半径和固有时对应不同的取样时刻。若在中心用连续且归一的钟计时，[坐标时实现](formal/SymmetryOrder/Gravity/TimedOrbit.lean#L93) 另行证明钟速相等，再求出满足 $dt/dτ=γ/N$ 的严格递增时钟。这个附加步骤没有进入总能量恢复证明。
- [两组实际度规](formal/SymmetryOrder/Gravity/SpinExamples.lean#L25) 共用任意一台符合标准体条件的仪器。两组都有足够远的整圈读数。Plummer 星团的读数趋于 $a/(16G)$，式（28）星团的读数趋于正无穷。

### 哪些推广被反例排除

- [有限星团与无界星团](formal/SymmetryOrder/Gravity/MetricExamples.lean) 使用同一度规和仪器定义。前者读数为 $a/(16G)$，结合修正为正。后者在所有正尺度上有共同有限上界，两个对数尺度积分均严格正且有限，但 $sD(s)$ 仍发散。
- [三类限制](formal/SymmetryOrder/Gravity/EnergyObstructions.lean#L85) 同时给出完备非紧的正密度解、读数为零的平直真空、容许不同正实数延拓的闭合解。
- [闭合宇宙](formal/SymmetryOrder/Gravity/KillingEquation.lean#L110) 的空间是紧致无边界三球面。度规的空间系数固定。由四坐标的 Lie 导数公式推出三条必要的 Killing 方程，排除了处处类时的 $C^2$ Killing 场。在所有合格星团上给出相同结果的两种全曲线规则，在这个宇宙上给出不同的有限正值。星团中的唯一性只针对给定标定类及延拓方式。
- 负质量应力解、平移不变圆柱、尖层剖面和任何逐步扩大有限观测区域的程序所遇到的反例，分别见[对照表的第 17 至 20 节](PROOFS.md#非紧空间闭合宇宙和附录)。

## 附录 D 的新证明

- **一个观测量。** [交换实验](formal/SymmetryOrder/Quantum/Swap.lean#L67)对有限群幺正表示证明两次测量期望给出纯度和对称分量，差给出有序分量。[重建判据](formal/SymmetryOrder/Quantum/Swap.lean#L93)适用于任意两个映射，限定在实际取得的读数上。
- **不同制备。** 固定单位和牛顿常数，[稀疏尾部判据](formal/SymmetryOrder/Gravity/ScaleLaw.lean#L92)决定两个有限读数是否按长度成比例。[相似星团](formal/SymmetryOrder/Gravity/ScaleLaw.lean#L114)的两个对数积分均相等。[同时固定原探测长度](formal/SymmetryOrder/Gravity/ScaleLaw.lean#L64)会在正有限读数下强制伸缩比为一。
- **运动切片。** 从 $-N^2dt^2+X^2dx^2+Y^2f^2d\Omega^2$ 求[唯一联络](formal/SymmetryOrder/Gravity/Separated.lean#L129)和[场张量](formal/SymmetryOrder/Gravity/Separated.lean#L238)。前三个系数只依赖时间，$f$ 只依赖径向坐标。[恢复球质量](formal/SymmetryOrder/Gravity/LocalRecovery.lean#L80)所用的额外数据是两个符号、面积半径和角向膨胀率。用的是积分前的两个响应。
- **物理尺寸。** [径向端平衡](formal/SymmetryOrder/Gravity/LocalRecovery.lean#L88)先在有限球上积分，再取空间极限。在共用固有时间的模型中，[尺度判据](formal/SymmetryOrder/Gravity/DilationEnd.lean#L58)给出速度条件。邻近时刻的极限有限时，[两种零向量收缩](formal/SymmetryOrder/Gravity/DilationEnd.lean#L287)给出方向相反的界。[运动外层例子](formal/SymmetryOrder/Gravity/DilationExamples.lean#L113)检验哪些前提可以同时成立。
- **反例。** [扩张圆周的场与读数](formal/SymmetryOrder/Gravity/DynamicExamples.lean#L49)、[两项同时增长](formal/SymmetryOrder/Gravity/GrowingCircle.lean#L146)、[相同半径的两套闭合解](formal/SymmetryOrder/Gravity/ExpandingExamples.lean#L24)、[平直辐射的零读数](formal/SymmetryOrder/Gravity/ExpandingExamples.lean#L110)分别检验输入假设。场方程证明在规则坐标片上进行。球面极点的光滑拼接、把时空取为整体孤立系统的解释与总能量的物理选择仍由读者评估。

## 量子部分

[算子总定理](formal/SymmetryOrder/Quantum/DensityTheorem.lean#L30) 从复希尔伯特空间上的正有界算子和一组基中的迹为 1 出发。证明给出紧性、正交本征基、非零谱的可数性、探针公式中正逆平方根的存在与唯一性及全尺度积分公式。零本征空间可以不可分。

[算符共轭群平均](formal/SymmetryOrder/Quantum/HaarSignal.lean#L69) 从原空间上的强连续幺正表示出发，用平方可和的列重建有界算子，证明 $X\mapsto U_g X U_g^\dagger$ 是希尔伯特–施密特空间上的等距作用。强连续性由有限列逼近得到。随后应用[定理 1](formal/SymmetryOrder/Quantum/Projection.lean) 的紧群平均，同时得到距离公式、谱和及演化下的守恒。

[定理 2 与定理 3](formal/SymmetryOrder/Quantum/Choi.lean) 的输入为同维有限量子通道。证明从完全正性构造 Kraus 表示，给出三输入判据及适用于一切有限辅助维数的钻石范数界。另有正交基变换下的等距扩张证明。对每个 $c>4/3$ 有通道反例。删去任一输入的反例、平方根与四次根阶的最优性和能量观测反例可在[量子证明索引](PROOFS.md#量子判据尺度约束与反例)查找。

量子态和经典空间曲率在文中给出两种实现。它们共享正交分解的思路。此处没有把幺正演化下的守恒当作经典引力场的动力学方程。

## 运行 Lean 检查

安装 Git 和 [elan](https://github.com/leanprover/elan)，使 `lake` 可运行。项目使用 [Lean 4.24.0](formal/lean-toolchain) 和 [Mathlib 的固定提交](https://github.com/leanprover-community/mathlib4/commit/f897ebcf72cd16f89ab4577d0c826cd14afaafc7)。[依赖清单](formal/lake-manifest.json) 固定其余依赖。请保留清单。首次下载工具链和数学库需要联网并预留数 GB 磁盘空间。后续构建可复用已准备的缓存。

**只检查形式证明**　在仓库根目录执行。这个入口仅使用 Python 标准库。`--fetch` 会先从导入列表选择所需的 Mathlib 缓存。已有依赖时可去掉该选项。

```sh
cd symmetry-order/verification
python check_lean.py --fetch
```

**同时检查论文文件、代数、数值和 Lean**　在同一目录中用 Python 3.10 或更高版本运行。保存的记录使用 Python 3.12。

```sh
python -m pip install -r requirements.txt
python verify.py --check-files --lean
```

**直接使用 Lean**　以下命令依次执行编译、内核重验与依赖审计、应用示例检查。Markdown 对照表及独立源码文件清单由 Python 入口额外检查。

```sh
cd formal
lake build SymmetryOrder
lake env lean -DwarningAsError=true --run Audit.lean
lake env lean -DwarningAsError=true ../Applications.lean
```

### 跟踪一条证明

下载并打开[双语证明导读](proof-map.html)。从定理 180 检查物质总量为何守恒，或在定理 125 比较静态读数。可选 110 个主题。页面可离线阅读与搜索。下划线链接打开 GitHub 上的固定版本。

“依赖路径”根据 [PATHS.txt](PATHS.txt) 展示 608 个入口与 8,412 条指定路径。“排除检查”根据 [Audit.lean](formal/Audit.lean) 展示本次审计通过的 660 组清单，共 3,312 项，含跨组重复。排除某个名称不能保证不会通过别的前提引入同一内容。页面中的物理解释仍需同论文和原始类型对照。

使用 Python 3.10 或以上版本在本目录运行 `python proof_map.py --check` 可检查导读能否由存档重建。运行 `python proof_map.py` 可重新生成。这两项操作只处理记录。实际的内核重验和依赖遍历由上述 Lean 命令执行。

### 离线交互示例

下载 [explore.html](explore.html) 后用浏览器打开。前八组中英文实验依次展示量子交换、星团有限尺度估计、伸缩外层、闭合切片、四结果预测、粒子伸缩界、同一历史上的两个事件和静态压力标定。第七组可把两次事件的时刻对调，使质量差变号。第八组可固定测站，单独观察压力引起的潮汐响应。第九至十二组可检验有符号速率、剪切、无穷端的例外速率和滤波次序。第十三组对照双标尺反演与几何总量，第十四组比较固定方向的两对读数。剪切实验同时给出原轴差和允许两轴时的优化差。第十五至二十组检验物理隔离、响应阈值、两项增益、测量误差、量子歧义和非紧尾部。第二十一至二十六组比较两种扫描、静态空间内的场演化、真空尖点、相反剪切、半径反演和时间导数。第二十七至三十组在三轴真空中比较线性和非线性张量设置、两族环面、幂界和有限精度。第 31 至 42 组可检验历史分支、扫描权重、静态闭合空间、恒星、球帽和膨胀尘埃的读数。

页面采用双精度和独立的对数半径辛普森积分。打开时按 10⁻¹⁰ 的绝对误差阈值核对附录 A.1 及所列特例，结果见“计算方法和适用条件”。这些数值演示单独运行，未计入形式化证明、主体 30 组复算或 126 项回归测试。误差阈值只用于所列检验值，不给出整条曲线的误差界。

还可用 Node.js 运行 [`node check_explore.mjs`](check_explore.mjs)，复验第 27 至 30 组的浏览器计算模型。检查覆盖 76,000 组正设置、1,900 次普通设置拒绝反演、2,005 个时间样本和 4,550 对带误差读数。记录的最大差只针对该网格。 对新增实验还复查两组各 2,121 个参数组合和 12 项独立积分。

### 用 221 个例子检验正式证明的用法

[Applications.lean](Applications.lean) 从已构建的 `SymmetryOrder` 库导入定理。前三个例子共用同一个度规输入类型和同一种报告谓词。它们分别对应正文的第 15.3、15.5 和 17 节。

- [固定空间的正实数结论](Applications.lean#L24) 从各方向空间长度固定、基准时刻的放大读数在大尺度有界、一个正尺度读数非零出发。先推称序守恒，再证明存在唯一正实数，使各时刻仪器报告该数，两个积分有限，差等于该数，大尺度估计趋于该数。
- [稀疏判据的两个方向](Applications.lean#L44) 在有两个实数报告的条件下证明它们相等当且仅当放大的曲线差的绝对值沿指定的趋于无穷的尺度序列趋零。
- [不能省去尺度因子](Applications.lean#L60) 将式（28）代入全称命题。即使空间固定、处处正密度、称序守恒且未放大的信号全尺度一致有界，也不保证存在共同实数报告。
- [相似制备](Applications.lean#L76) 给定一次正实数报告，推得各制备的能量比例，并检验同时满足固定探测长度条件时的刚性。
- [两个相同半径的宇宙](Applications.lean#L88) 排除由半径与两条空间响应唯一重建指定球面的质量。
- [径向端守恒](Applications.lean#L103) 用两时刻的带符号局部读数检验累计边界项是否趋零。
- [有限性的速度判据](Applications.lean#L112) 给定初始实数极限，检验另一时刻的有限极限存在性，无需输入末态值。
- [伸缩真空](Applications.lean#L128) 在同一实例上检验单位尺度速度、两个零能量条件、正则球面零质量与爱因斯坦张量为零。
- [增长的有限正质量](Applications.lean#L152) 在同一速度下构造质量增长的外层，核验径向条件失败、切向条件成立。
- [称序总增益与有限引力能量](Applications.lean#L169)
- [有界局部读数与无穷质量](Applications.lean#L177)
- [固定参照的三态判据](Applications.lean#L184)
- [静态非球形曲面](Applications.lean#L192)
- [同一闭合宇宙的总变差](Applications.lean#L201)
- [两半球的粒子伸缩界](Applications.lean#L211)
- [压力响应与延拓](Applications.lean#L218)
- [全制备判据](Applications.lean#L230)
- [弱扰动极限](Applications.lean#L234)
- [由面片标定到静态总量](Applications.lean#L248)
- [运动时的单侧界](Applications.lean#L255)
- [两能级互补读数](Applications.lean#L261)
- [扫描选择的影响](Applications.lean#L268)
- [固定扫描的剪切差](Applications.lean#L271)
- [物质场方程与能量条件](Applications.lean#L279)
- [历史态可辨识性](Applications.lean#L298)
- [最坏制备对](Applications.lean#L301)
- [导出正参照](Applications.lean#L308)
- [由历史态判据到静态守恒](Applications.lean#L312)
- [经典伸缩](Applications.lean#L322)
- [量子伸缩](Applications.lean#L332)
- [无穷端的例外速率](Applications.lean#L352)
- [滤波次序](Applications.lean#L358)
- [随机弧线面积界](Applications.lean#L371)
- [优化后两次访问的差](Applications.lean#L375)
- [体积预报的误差下界](Applications.lean#L379)
- [方向实测与最小总量](Applications.lean#L385)
- [高度矩取等](Applications.lean#L404)
- [像区域的体积平分](Applications.lean#L409)
- [任意切面的比较](Applications.lean#L414)
- [两种极轴的代价](Applications.lean#L418)
- [完全确定的两次访问](Applications.lean#L426)
- [完整体积记录的误差](Applications.lean#L431)
- [双标尺的收缩分支](Applications.lean#L438)
- [一根标尺的误差](Applications.lean#L452)
- [最优的单一方向](Applications.lean#L460)
- [跨分支的扰动](Applications.lean#L465)
- [最佳稳定性系数](Applications.lean#L470)
- [增益稳定性](Applications.lean#L477)
- [线性响应与恢复](Applications.lean#L490)
- [几何级数的反例](Applications.lean#L494)
- [有限时长的容差](Applications.lean#L506)
- [延迟释放](Applications.lean#L512)
- [纯剪切的两项增益](Applications.lean#L519)
- [六组设置的碰撞](Applications.lean#L527)
- [补测参照](Applications.lean#L532)
- [误差取等](Applications.lean#L537)
- [斜向余子式投影](Applications.lean#L544)
- [相同的两个算符组合](Applications.lean#L556)
- [量子区间的端点](Applications.lean#L565)
- [任意估计器的误差下界](Applications.lean#L571)
- [一般态的半径上界](Applications.lean#L579)
- [九倍差](Applications.lean#L593)
- [十倍保证失败](Applications.lean#L598)
- [静态空间的两种扫描](Applications.lean#L603)
- [剪切为零时的输运源](Applications.lean#L609)
- [零尘埃时两主速率不能同时恒为零](Applications.lean#L613)
- [变化的电磁源](Applications.lean#L631)
- [静态有限总量](Applications.lean#L641)
- [非平直真空的尖点](Applications.lean#L649)
- [单半径识别](Applications.lean#L656)
- [共同参照与空间发散](Applications.lean#L660)
- [真空总量没有恒定区间](Applications.lean#L675)
- [零剪切功率](Applications.lean#L680)
- [实际读数的充要判据](Applications.lean#L684)
- [未给半径时的求解](Applications.lean#L691)
- [三阶数据的两种反演](Applications.lean#L697)
- [千倍差](Applications.lean#L703)
- [由三个读数求行列式](Applications.lean#L715)
- [截面读数四与零](Applications.lean#L721)
- [三条尺度相乘](Applications.lean#L728)
- [一个周期的覆盖](Applications.lean#L734)
- [非零端点质量](Applications.lean#L738)
- [两个时刻的严格比较](Applications.lean#L743)
- [初期幂次与系数](Applications.lean#L748)
- [单位切片百倍差](Applications.lean#L758)
- [平行环面的零总量](Applications.lean#L765)
- [全部普通记录相同](Applications.lean#L775)
- [用一个补测预报第三时刻](Applications.lean#L778)
- [百倍估计的障碍](Applications.lean#L782)
- [任意正误差下的一万倍差](Applications.lean#L787)
- [一次测量的绝对误差](Applications.lean#L794)
- [使用全部设置的误差下界](Applications.lean#L800)

### 新增的 59 个库外应用

- 完全相同的过去 · [`all_orders`](Applications.lean#L815) · [`no_jet_forecast`](Applications.lean#L818) · [`late_geometry`](Applications.lean#L822) · [`broken_reference`](Applications.lean#L827)
- 移位张量与秩一速率 · [`arbitrary_bias`](Applications.lean#L836) · [`minus_reflection`](Applications.lean#L839) · [`rank_one_recovered`](Applications.lean#L844) · [`chosen_bias`](Applications.lean#L851)
- 标定、圆柱和扫描 · [`meter_scale`](Applications.lean#L855) · [`strict_bias`](Applications.lean#L861) · [`total_on_zero`](Applications.lean#L864) · [`two_cylinders`](Applications.lean#L868) · [`graph_shorter`](Applications.lean#L874)
- 恒星、外部与层贡献 · [`star_outer`](Applications.lean#L881) · [`core_lower`](Applications.lean#L886) · [`no_added_energy`](Applications.lean#L891) · [`same_infinity`](Applications.lean#L895) · [`radial_reversal`](Applications.lean#L899) · [`nonnegative_shell`](Applications.lean#L903)
- 球帽与误差界 · [`cap_optimum`](Applications.lean#L908) · [`reject_quarter`](Applications.lean#L912) · [`new_vacuum`](Applications.lean#L919) · [`sharp_limit`](Applications.lean#L925)
- 算符、量子输出与下界 · [`unbiased_radius`](Applications.lean#L930) · [`actual_flat`](Applications.lean#L936) · [`spin_signal`](Applications.lean#L939) · [`qubit_eighth`](Applications.lean#L943) · [`ports_only`](Applications.lean#L952) · [`operator_check`](Applications.lean#L954) · [`lost_quarter`](Applications.lean#L959) · [`two_arms`](Applications.lean#L964) · [`sharp_floor`](Applications.lean#L967) · [`floor_everywhere`](Applications.lean#L973)
- 静态标尺与有限档设置 · [`remote_flat_iff`](Applications.lean#L977) · [`no_finite_report`](Applications.lean#L983) · [`flat_universal`](Applications.lean#L987) · [`static_diagnosis`](Applications.lean#L996) · [`steps64`](Applications.lean#L1002) · [`unbiased_steps`](Applications.lean#L1006)
- 封闭回路、变换和局部反演 · [`admissible_control`](Applications.lean#L1009) · [`closed_loop`](Applications.lean#L1012) · [`boost_handshake`](Applications.lean#L1021) · [`point_only_fails`](Applications.lean#L1028) · [`eightfold`](Applications.lean#L1033) · [`remote_unbounded`](Applications.lean#L1042)
- 局部控制和极限 · [`adaptive_tail`](Applications.lean#L1047) · [`moving_bias`](Applications.lean#L1050) · [`sharp_corner`](Applications.lean#L1054) · [`two_intervals`](Applications.lean#L1060) · [`center_unique`](Applications.lean#L1069) · [`same_mean`](Applications.lean#L1075) · [`no_tail_bound`](Applications.lean#L1086)
- 物质外部的质量 · [`measured_outer`](Applications.lean#L1091) · [`some_source`](Applications.lean#L1096) · [`varies_inside`](Applications.lean#L1101)
- 尘埃精确解 · [`dust_positive`](Applications.lean#L1107) · [`net_normalized`](Applications.lean#L1110) · [`rate_signs`](Applications.lean#L1115) · [`two_dust_times`](Applications.lean#L1120)

**附录 G 的 70 项应用**

- 自旋与应力 · [`reaction_jump`](Applications.lean#L1130) · [`moving_inside`](Applications.lean#L1135) · [`response_zero`](Applications.lean#L1141) · [`estimate_both`](Applications.lean#L1147) · [`change_stress_only`](Applications.lean#L1154)
- 历史记录与预报 · [`axes_sufficient`](Applications.lean#L1161) · [`no_geometry_test`](Applications.lean#L1164) · [`zero_precession`](Applications.lean#L1169) · [`separated_slopes`](Applications.lean#L1174) · [`same_ensemble`](Applications.lean#L1180) · [`reference_does_not_fix_branch`](Applications.lean#L1185)
- 算符关联与有限样本 · [`first_cost`](Applications.lean#L1193) · [`shift_slope`](Applications.lean#L1196) · [`entangled_change`](Applications.lean#L1201) · [`positive_jordan_record`](Applications.lean#L1207) · [`copies_needed`](Applications.lean#L1212) · [`attains_four`](Applications.lean#L1218)
- 相干端口与能量 · [`invertible_amplitude`](Applications.lean#L1236) · [`restore_joint`](Applications.lean#L1240) · [`complete_access`](Applications.lean#L1244) · [`stress_present`](Applications.lean#L1248) · [`lack_of_commutation`](Applications.lean#L1254) · [`two_readings`](Applications.lean#L1259) · [`gravitational_units`](Applications.lean#L1272)
- 闭宇宙中的尺度与速度 · [`two_ratios`](Applications.lean#L1278) · [`unit_reference`](Applications.lean#L1282) · [`model_positive`](Applications.lean#L1286) · [`at_rest_once`](Applications.lean#L1289) · [`noise_invariant`](Applications.lean#L1293) · [`round_work`](Applications.lean#L1298) · [`same_information`](Applications.lean#L1303) · [`different_backgrounds`](Applications.lean#L1309)
- 固定空间与时变压力 · [`phase_at_start`](Applications.lean#L1320) · [`time_dependent`](Applications.lean#L1323) · [`invariant_slope`](Applications.lean#L1326) · [`restless`](Applications.lean#L1333) · [`fixed_volume`](Applications.lean#L1336)
- 紧致物体和束缚 · [`small_body`](Applications.lean#L1340) · [`small_G`](Applications.lean#L1344) · [`weighed`](Applications.lean#L1346) · [`deficit_detected`](Applications.lean#L1351) · [`binding_amount`](Applications.lean#L1356) · [`spin_prepared`](Applications.lean#L1367)
- 尘埃云与无穷远 · [`first_slice`](Applications.lean#L1369) · [`cloud_initial`](Applications.lean#L1371) · [`cloud_conservation`](Applications.lean#L1375) · [`external_reception`](Applications.lean#L1379) · [`thin_and_thick`](Applications.lean#L1388) · [`decay_only`](Applications.lean#L1393)
- 非紧静态空间 · [`uniform_device`](Applications.lean#L1403) · [`measured_cylinder`](Applications.lean#L1408) · [`uniform_flat_read`](Applications.lean#L1412) · [`no_finite_cylinder`](Applications.lean#L1419) · [`additive_cylinder`](Applications.lean#L1426)
- 受应变影响的能谱 · [`laboratory_law`](Applications.lean#L1436) · [`laboratory_cycle`](Applications.lean#L1442) · [`levels_visible`](Applications.lean#L1447) · [`levels_hidden`](Applications.lean#L1450) · [`gate_closed`](Applications.lean#L1453) · [`spin_removal`](Applications.lean#L1456)
- 分辨率 · [`exact_gate`](Applications.lean#L1459) · [`gate_margin`](Applications.lean#L1463) · [`midpoint_ambiguity`](Applications.lean#L1467) · [`near_failure`](Applications.lean#L1471)
- 可见记录与扇区标记 · [`same_high_order`](Applications.lean#L1476) · [`restricted_start`](Applications.lean#L1479) · [`joint_start`](Applications.lean#L1483) · [`restricted_later`](Applications.lean#L1487) · [`changed_total`](Applications.lean#L1491) · [`cannot_forecast`](Applications.lean#L1495)

运行 `python check_lean.py` 或 `python verify.py --check-files --lean` 时，程序会另行编译这份文件，检查 221 项声明的名称及各自的 `#print axioms` 输出。它们不计入库的 757 个模块和 15,221 条重验声明。[运行记录](RESULTS.txt)单列 221 项结果。

### 内核和公理检查

[总入口](formal/SymmetryOrder.lean) 导入项目各分支。[检查程序](check_lean.py) 把实际的 Lean 导入图与整个 `formal/SymmetryOrder/` 源码清单比对，拒绝漏导入。项目启用警告即错误。程序遇到失败会以非零状态退出。

[重验器](formal/Audit.lean) 将项目 `.olean` 作为数据读入，在只导入外部依赖的环境中调用 `Lean.Environment.replay`。它要求每条项目声明都通过 Lean 内核，并在重验后检查其存在。这个步骤复用了 Lean 自身的内核和锁定版本的数学库。它不构成另一套独立内核或对上游数学库的重新证明。

- 拒绝项目自加公理、`unsafe` 及 `partial` 声明。遍历全部证明及定义的传递公理依赖，只允许 `propext`、`Classical.choice` 与 `Quot.sound`。任何 `sorryAx` 都会导致失败。
- Lean 有时在不同导入分支生成同名辅助引理。只接受类型、证明项等整条定理记录完全相同的情况。若上游已存在同一条记录，仍将本地证明用新名字送入内核。另查不同内部名称在去掉私有前缀后是否重名。发现冲突即拒绝重验。
- 从 608 个主要声明的类型和证明项遍历项目依赖，核对 8,412 条依赖路径，另做 660 组排除检查。例如，守恒条件不能引用总能量、局部仪器的共同极限或尾部有界条件。度规总定理不能引用从空间固定出发的证明。陀螺记录的定义不能调用已算出的自旋转速比或能量恢复公式。这样可以发现证明改动引入的特定依赖。审查概念定义和物理假设仍需阅读原文及声明的类型。另查径向界和切向界不相互调用，并检查显式实例的证明不调用任一符号界。另核对双标尺公式没有调用目标总量、场方程证明不使用优化值、取等证明不依赖单标尺下界。
- 主库共 757 个项目模块，重验 15,221 条声明，其中 10,659 个定理常量包含编译器生成的辅助引理。对照表有 2,219 项、3,457 个不同的证明引用。每个链接都核对所属模块、声明名称与源文件行号。该数量不表示论文中有数千个独立定理。
- [双语核对](editions.py)要求[中文索引](PROOFS.md)与[英文索引](PROOFS.en.md)逐行给出相同的证明引用。两版的 4,477 处行内公式和 1,106 处独立排版公式按原始数学源码比对。正文共 1,520 处引用，定位到 1,310 个不同的 Lean 源码位置。205 段 Lean 代码按行同原文件核对，附录 C 的统计表还要与实时计数一致。检查公式和链接有助于发现转录差异，译文语义仍需审阅。第 249 页表格还逐项核对质量与两个方向的收缩符号。另用有理数重算两个事件的速度、质量差、总变差之差和最优误差，避免两版同步转录错误。新增测试还核对速率平方判据、方向反演式、压缩系数以及精确差与下界的区分。另核对至式（877）的数学源码，并逐条比对 877 个编号公式的 Typst 转录摘要，测试通过故意改动系数、分支和符号来检查拒绝机制。

### 追查引力证明

在 `verification` 目录中可以打印重验后的实际依赖路径。也可直接查看[完整记录](PATHS.txt)、[度规总定理](PATHS.txt#L897)、[陀螺实验](PATHS.txt#L843)和[稀疏采样](PATHS.txt#L814)。默认显示度规总定理的 20 条路径。整圈陀螺实验和从曲率信号恢复质量各有 18 条路径，可按声明名选取。用 `--trace all` 查看全部路径。

附录 D 的路径记录可直达[尺寸判据](PATHS.txt#L1074)、[径向端平衡](PATHS.txt#L1127)、[伸缩速度](PATHS.txt#L1148)、[相反的符号界](PATHS.txt#L1153)、[显式剖面](PATHS.txt#L1171)、[真空](PATHS.txt#L1186)、[同半径比较](PATHS.txt#L1202)和[平直辐射](PATHS.txt#L1218)。

```sh
python check_lean.py --trace
python check_lean.py --trace Radial.EinsteinInput.gyroscope_energy
python check_lean.py --trace Radial.Operational.from_signal
python check_lean.py --trace Radial.EinsteinInput.sampled_energy
```

每条路径从主声明出发，箭头指向它引用的项目声明。重验器按广度优先查找一条最短路径并逐边核实。中间节点可以是定义或自动生成的辅助引理。路径说明形式依赖，完整的论证和量词请读相应源码。

### 反向测试

在 `verification` 目录运行 `python -m unittest`，执行 122 项常规测试，另有 4 项需使用 Lean。可以检出遗漏条目、错行、缺失模块、异常公理、公式改动、印刷代码差异、表格数值或统计错误。完成构建后，在 `formal` 目录运行以下命令以执行全部 126 项测试。

```sh
lake env python ../test_check_lean.py --kernel
```

[测试程序](test_check_lean.py) 在临时目录中分别编译含伪造公理、不安全定义、未完成证明或重名私有声明的测试文件，要求原重验器按预期原因拒绝。测试文件不会写入正式证明目录。[测试记录](TESTS.txt)列出每项结果。

## 从实际输入到指定扫描

[接收程序](readout.py)单独读取一对早期原始增益与后期读数，不接收历史编号、初始质量或目标能量。先按上面的说明安装依赖并构建库，再在本目录运行。运行记录和数值测试另列于[接收端记录](READOUT.txt)。

```sh
python check_readout.py --lean
python readout.py --pair 1/4 1/4 hopf 1/2 3/7 3/7 3/7 3/7 3/7 3/7 --geometry 1 1/2 1
python readout.py --pair 1/4 1/4 kasner 1715/5694 --setting 1 1 1 --target 3 --G 1
python readout.py --pair 1/4 1/4 kasner 0.301194 --setting 1 1 1 --target 1 --G 1 --error 0.000001
```

早期读数的和是正参照 $i$。本例两种制备可区分，$i=1/2$。早期可用 $D=1$ 的设置。程序检查数值范围，跨切片使用这一参照要求满足定理 61 的条件。单凭输入文件无法验证隔离、场表完整性、局部标定或解族选择。

1. **固定空间的闭宇宙。** 第二行使用定理 84 的 $a=1,b=1/2,G=1$。输入先给零偏置，再按式（242）的 $12^+,12^-,23^+,23^-,31^+,31^-$ 顺序给六个单位偏置的原始对称增益。依式（250）、（244）精确解出 $K=0$。式（286）给中心质量 $\pi^{3/2}/64$，霍普夫扫描总变差 $\pi^{3/2}/32$。一次测量的零速率只适用于当时。在整个区间使用固定尺度的解，才有跨时守恒。
2. **三轴真空的预报。** 第三行的设置依次是 $t,L,\lambda$。由单个原始增益得 $-pqr=36/343$。求根后恢复 $u=2$，把三个尺度与速率推进到时刻 3。式（375）给起伏扫描总量约 0.166017290001531331，平行扫描给零。离线实验 27 把增益除以 $i$ 展示，此处输入的是增益原值。
3. **精度与不相容数据。** 第四行提供舍入读数和原始增益的绝对容差。只在定理 105 的单位设置和单位目标时刻使用这一选项。将容差区间和精确值域相交，选取中点。只碰到开区间端点时程序拒收。二分区间使用有理数，覆盖负根的相反数。随后的开方、幂及面积积分是数值近似。输出的定理 105 界针对未舍入的数学估计器，未计程序的数值误差。

`tensor` 接受与 `hopf` 相同的七个增益，不用 `--geometry`。这时只返回局部张量、平均值和剪切范数平方。`hopf` 要求在中心环面的面积半径上测量，主轴依次为水平、水平、纤维。七项可以是精确分数或 `a,b` 形式的 $a+b\sqrt5$。十进制按精确分数解析，带舍入的七项未必通过等式检查。`kasner` 要求固定轴序、正时刻、正探测长度、正非线性系数及给定的引力单位。极端输入若在 2,048 次二分内达不到所选相对分辨率，程序会报告数值限制。

**检验的边界。** [Readout.lean](Readout.lean) 是库外程序。它另查 20 个实数定理和公理依赖，10 项 [Python 测试](check_readout.py)包含非对角张量示例、符号、边界和第 265 页全部九个数。两组均独立于 757 个库模块、221 项库外应用和 126 项回归测试。Lean 未验证 Python 解释器、浮点实现或数值积分误差。

[七个增益是否相容](Readout.lean#L53) · [霍普夫扫描](Readout.lean#L73) · [静态数值例](Readout.lean#L85) · [有序扇区的行列式值域](Readout.lean#L163) · [二分区间界](Readout.lean#L186) · [补测值域](Readout.lean#L251) · [从一次读数到实测变差](Readout.lean#L280) · [三轴数值例](Readout.lean#L297) · [相容中点与误差界](Readout.lean#L328)

## 复算代数和附录

`python verify.py` 默认运行代数与数值复算。加 `--check-files` 会按[校验清单](paper.sha256)核对两版各三种格式及六十二幅共用图，共 68 个文件，读取两种语言中附录 A 与 E.13 各九个印刷值，并校验双语公式、声明链接和源码摘录。重复数值只计一次。加 `--lean` 才会启动 Lean。已有依赖时，单独运行代数及数值部分无需网络。文本校验基于 LF 换行。

另有九项独立复算。程序每次在新进程中运行，核对分组编号和每组的标量数。加 `--check-files` 时还逐行比对记录与附录 C 的统计，按[图 6 至 8](prediction_plots.py)、[图 9 至 15](rate_plots.py)、[图 16 至 18](sharp_plots.py)、[图 19 至 27](directional_plots.py)、[图 28](size_plot.py)、[图 29 至 31](kasner_plots.py)、[图 32 至 37](intrinsic_plots.py)和[图 38 至 46](reaction_plots.py)的公式重新生成矢量图并核对字节。

| 核对对象 | 检验方法 |
| --- | --- |
| 式（1）至（10） | 群平均与尺度响应、符号导数、主序分部求和、两个有理恒等式和给定输入的通道反例 |
| 式（11）至（16）及（32）相关步骤 | 具体复 Kraus 矩阵的交换子与 Gram 矩阵、非幺正误差族的两个解析极限、极化恒等式 |
| 式（17）至（23）、（29）至（31） | 由含时钟速的度规构造联络、曲率和爱因斯坦张量，计算局部自旋、双向潮汐探针、闭合空间约束场和计数差异 |
| 式（24）至（28） | 三种积分核的常数、阈值不等式的代数余项、反例剖面的导数与渐近量 |
| 附录 A | 用两套网格复算有限星团的质量估计，用两种变量代换积分非紧星团尾部，对误差族作精确极限运算 |
| [原始目标](review_checks.py) | [11 组、90 项精确残差](REVIEW.txt)，包括量子交换、相似伸缩与三个具体度规 |
| [运动度规](moving_checks.py) | [9 组、80 项精确残差](MOVING.txt)，从一般对角度规复算 16 个混合场张量分量和压力功、能流、两种零向量收缩、伸缩外层实例与平直辐射等结果 |
| [第二部分](prediction_checks.py) | [13 组、86 项精确残差](PREDICTION.txt)，包括两次优化、不可交换的量子制备、曲面运动、红移、标量场解和压力标定 |
| [第三部分](rate_checks.py) | [32 组、194 项精确残差](RATE.txt)，含速率实验、几何、物质方程、预报误差、滤波和扫描优化 |
| [双速率](sharp_checks.py) | [27 组、130 项精确残差](SHARP.txt)，含分割面、曲率比较、反演误差和单标尺极值 |
| [第四部分](directional_checks.py) | [36 组、341 项精确残差](DIRECTIONAL.txt)，含分叉、剪切、量子界、曲面收缩、耦合场方程和固有时间记录反演 |
| [附录 E](kasner_checks.py) | [15 组、96 项精确残差](KASNER.txt)，含曲率、谱、端点、幂次和误差估计，另有 9 项积分比较 |
| [附录 F](intrinsic_checks.py) | [39 组、520 项精确残差](INTRINSIC.txt)，另有 34 项数值比较，工作精度 70 位，缩放容差 10⁻⁴⁰ |
| [附录 G](reaction_checks.py) | [37 组、481 项精确残差](REACTION.txt)，另有 57 项数值比较，工作精度 75 位，缩放容差 10⁻⁴⁰ |

附录 E 使用 46 位十进制工作精度。对式（371）作面积积分，再按式（375）用完全椭圆积分独立求值。九项比较的相对误差阈值为 $10^{-34}$。另从记录读取第 265 页的九个数，检查印刷舍入。严格的极限、幂界和误差阶来自 Lean 证明。

附录 A 的数值计算采用 42 位十进制工作精度。两个有限星团网格的比较阈值为绝对误差 $10^{-18}$，反例全尺度积分的比较阈值为 $10^{-24}$。附录保留十位小数，逐项允许半个末位单位的差。数值一致性没有给出严格的积分误差包络。

[实际复算记录](RESULTS.txt) 中的 30 组检查含 181 项精确标量余项、56 项条件检查和 21 项数值比较。图形、印刷小数的舍入误差、实验标定是否适合现实仪器及物质模型的稳定性不在 Lean 证明范围内。广义相对论部分使用论文指定坐标图和正交标架的张量分量约定。场方程、测量规程、物质条件以及观测程序的局部性均以各自的明示数学假设为准。
