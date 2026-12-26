# 称序守恒、引力质量与空间尺度

*Symmetry–order conservation, gravitational mass and spatial scale*

第 4.1 版预印本，2026 年 12 月 27 日。中英文各 187 页，页码对应，未经同行评议。

Preprint 4.1, 27 December 2026. Two page-aligned editions of 187 pages each. Not peer reviewed.

| 版本 · Edition | 正文 · Article | 排版源文件 · Source | 复查 · Review | 证明索引 · Proofs | 复验指南 · Guide |
| --- | --- | --- | --- | --- | --- |
| 中文 | [PDF](paper.pdf) · [在线阅读](paper.md) | [Typst](paper.typ) | [原始问题](REVIEW.md) | [637 项](verification/PROOFS.md) | [中文说明](verification/README.md) |
| English | [PDF](paper.en.pdf) · [Read online](paper.en.md) | [Typst](paper.en.typ) | [Original questions](REVIEW.en.md) | [637 entries](verification/PROOFS.en.md) | [English guide](verification/README.en.md) |

[双语证明导读 · Bilingual proof guide](verification/proof-map.html)　下载并打开即可逐步跟踪静态总量的推导。可切换到量子情形、双标尺、反例和依赖排除检查。Open the downloaded file to trace the static total, the quantum case, two rods, counterexamples and exclusion checks.

[十四组离线实验 · Fourteen offline experiments](verification/explore.html)　下载后用浏览器打开。第 13 组用两个标尺读出总量，第 14 组让一根固定标尺经历四次访问。Open the download locally. Experiment 13 recovers the total with two rods. Experiment 14 tests one fixed rod on four visits.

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

## 从论文定位证明 · Reading paths

| 页 · Pages | 问题 · Topic | 源码 · Source | 依赖 · Paths |
| --- | --- | --- | --- |
| 6–11 | 原三态判据与稳定性 · Original three-state test and stability | [通道 · Channels](verification/formal/SymmetryOrder/Core.lean#L751) | [索引 · Index](verification/PROOFS.en.md) |
| 23–25 | 称序守恒到引力能量 · Gravitational implication | [`gravitational_energy`](verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L58) | [20](verification/PATHS.txt#L422) |
| 37–42 | 预测分解、量子和引力演化 · Prediction and dynamics | [`decompose`](verification/formal/SymmetryOrder/Prediction/Risk.lean#L113) · [`quantum`](verification/formal/SymmetryOrder/Prediction/States.lean#L121) · [`histories`](verification/formal/SymmetryOrder/Prediction/Histories.lean#L22) | [量子 · Quantum](verification/PATHS.txt#L151) · [引力 · Gravity](verification/PATHS.txt#L159) |
| 43–45 | 固定参照量子判据 · Fixed-reference quantum test | [`criterion`](verification/formal/SymmetryOrder/Prediction/ThreeStates.lean#L28) | [路径 · Paths](verification/PATHS.txt#L171) |
| 48–49 | 静态引力能量、发散反例 · Static energy and divergence | [`fixed_prediction`](verification/formal/SymmetryOrder/Gravity/PredictionEnergy.lean#L124) · [`infinite_prediction`](verification/formal/SymmetryOrder/Gravity/PredictionExamples.lean#L40) | [22](verification/PATHS.txt#L188) |
| 50–53 | 非球形曲面与伸缩 · Surfaces and scale | [`family`](verification/formal/SymmetryOrder/Gravity/SurfaceScale.lean#L35) · [`compare`](verification/formal/SymmetryOrder/Gravity/SurfaceScale.lean#L108) · [`moving_readout`](verification/formal/SymmetryOrder/Gravity/Deformation.lean#L94) | [曲面 · Surfaces](verification/PATHS.txt#L254) |
| 54–56 | 粒子记录到引力质量 · Particle records to gravitational mass | [`particles_to_gravity`](verification/formal/SymmetryOrder/Gravity/GasFromTracks.lean#L43) | [21](verification/PATHS.txt#L270) |
| 57–60 | 同一历史的反例 · Single-history obstruction | [`counterexample`](verification/formal/SymmetryOrder/Gravity/ObservedCycle.lean#L50) · [`error_bound`](verification/formal/SymmetryOrder/Gravity/Return.lean#L73) | [25](verification/PATHS.txt#L301) |
| 61–62 | 静态压力标定 · Pressure-sensitive calibration | [`static_choice`](verification/formal/SymmetryOrder/Gravity/TidalChoice.lean#L140) | [路径 · Paths](verification/PATHS.txt#L218) |
| 65–72 | 全制备判据 · All preparations | [`Test.iff_all`](verification/formal/SymmetryOrder/Rate/Scope.lean#L72) | [15](verification/PATHS.txt#L804) |
| 73–80 | 独立曲率标定 · Curvature calibration | [`Directions.Tests.unique`](verification/formal/SymmetryOrder/Rate/Directions.lean#L142) | [9](verification/PATHS.txt#L869) |
| 81–84 | 静态守恒 · Static conservation | [`whole`](verification/formal/SymmetryOrder/Rate/Bridge.lean#L53) | [28](verification/PATHS.txt#L892) |
| 83 | 变化界 · Moving totals | [`moving`](verification/formal/SymmetryOrder/Rate/Bridge.lean#L61) | [11](verification/PATHS.txt#L922) |
| 85–87 | 粒子预报 · Particle forecast | [`predict`](verification/formal/SymmetryOrder/Rate/Prediction.lean#L29) | [20](verification/PATHS.txt#L964) |
| 88–93 | 剪切解 · Sheared solution | [`Shape.counterexample`](verification/formal/SymmetryOrder/Rate/Solution.lean#L52) | [24](verification/PATHS.txt#L993) |
| 94–96 | 扫描依赖 · Sweep dependence | [`Ripple.unbounded`](verification/formal/SymmetryOrder/Rate/Selection.lean#L56) | [5](verification/PATHS.txt#L986) |
| 97–102 | 量子几何 · Quantum geometry | [`QShape.conservation`](verification/formal/SymmetryOrder/Rate/QuantumHistory.lean#L75) | [14](verification/PATHS.txt#L1082) |
| 103–107 | 历史可辨识性 · Identifiability | [`Tomography.cstar_iff`](verification/formal/SymmetryOrder/Rate/CStarScope.lean#L31) | [10](verification/PATHS.txt#L1129) |
| 108 | 由可辨识性到总量 · From states to totals | [`Tomography.stationary`](verification/formal/SymmetryOrder/Rate/Physical.lean#L46) | [23](verification/PATHS.txt#L1155) |
| 109–113 | 经典伸缩 · Classical rescaling | [`Stretch.spatial`](verification/formal/SymmetryOrder/Rate/TwoScales.lean#L33) | [14](verification/PATHS.txt#L1217) |
| 110–111 | 量子伸缩 · Quantum rescaling | [`Stretch.quantum`](verification/formal/SymmetryOrder/Rate/TwoScales.lean#L47) | [15](verification/PATHS.txt#L1233) |
| 114–116 | 半体积曲面的面积 · Separator bound | [`Ripple.sampled_bound`](verification/formal/SymmetryOrder/Rate/ArcTest.lean#L80) | [10](verification/PATHS.txt#L1274) |
| 117–121 | 优化后反例 · Optimized counterexample | [`Shape.Lens.Scans.counterexample`](verification/formal/SymmetryOrder/Rate/Separated.lean#L72) | [20](verification/PATHS.txt#L1319) |
| 122 | 读取优化差 · Measuring the gap | [`Shape.Lens.Scans.gap_from_gains`](verification/formal/SymmetryOrder/Rate/Minimized.lean#L65) | [19](verification/PATHS.txt#L1341) |
| 123–125, 135 | 双速率定律 · Two rates | [`Sharp.Family.two_speed`](verification/formal/SymmetryOrder/Rate/OptimalPair.lean#L65) | [14](verification/PATHS.txt#L1432) |
| 126–127 | 高度矩 · Height moments | [`Sharp.Sampling.even`](verification/formal/SymmetryOrder/Rate/Deficit.lean#L81) | [10](verification/PATHS.txt#L1362) |
| 128–130 | 切平面比较 · Tangent planes | [`Sharp.Rates.compare`](verification/formal/SymmetryOrder/Rate/FaceBound.lean#L76) | [5](verification/PATHS.txt#L1391) |
| 131–132 | 体积偏差 · Volume bias | [`Sharp.Sampling.bias_bound`](verification/formal/SymmetryOrder/Rate/VolumeBias.lean#L52) | [8](verification/PATHS.txt#L1374) |
| 133 | 平分界 · Separators | [`Sharp.separator`](verification/formal/SymmetryOrder/Rate/SharpLeaf.lean#L74) | [12](verification/PATHS.txt#L1398) |
| 134–135 | 取等扫描 · Attainment | [`Sharp.Family.Axes.costs`](verification/formal/SymmetryOrder/Rate/OptimalPair.lean#L47) | [10](verification/PATHS.txt#L1420) |
| 136 | 优化差 · Exact gap | [`Sharp.optimized_gap`](verification/formal/SymmetryOrder/Rate/ExactVisits.lean#L68) | [9](verification/PATHS.txt#L1448) |
| 137 | 体积历史的误差 · Volume-history error | [`Sharp.minimax`](verification/formal/SymmetryOrder/Rate/ExactVisits.lean#L74) | [5](verification/PATHS.txt#L1459) |
| 138–140 | 双标尺反演 · Two rods | [`Sharp.physical`](verification/formal/SymmetryOrder/Rate/TwoRods.lean#L50) | [16](verification/PATHS.txt#L1477) |
| 141–142 | 最佳系数 · Sharp stability | [`Sharp.Stability.optimal`](verification/formal/SymmetryOrder/Rate/SharpConstant.lean#L35) | [8](verification/PATHS.txt#L1544) |
| 143 | 增益误差 · Gain error | [`Sharp.Stability.normalized`](verification/formal/SymmetryOrder/Rate/SharpConstant.lean#L77) | [7](verification/PATHS.txt#L1554) |
| 144–146 | 四次访问的解 · Four-visit solution | [`Sharp.Rod.fields`](verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L71) | [11](verification/PATHS.txt#L1495) |
| 147 | 信号和总量 · Signals and totals | [`Sharp.Rod.table`](verification/formal/SymmetryOrder/Rate/VisitTable.lean#L40) | [9](verification/PATHS.txt#L1508) |
| 148 | 单标尺下界 · One-rod floor | [`Sharp.Rod.obstruction`](verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L80) | [15](verification/PATHS.txt#L1519) |
| 149 | 最优方向 · Optimal orientation | [`Sharp.Rod.attains`](verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L55) | [6](verification/PATHS.txt#L1536) |
| 153–170 | 证明摘录与结果 · Extracts and audit | [48 项外部应用 · Applications](verification/Applications.lean) | [完整记录 · Full trace](verification/PATHS.txt) |
| 171–182 | 附录 D 的模型复查 · Models in Appendix D | [复查 · Review](REVIEW.md) · [English](REVIEW.en.md) | [复算 · Checks](verification/MOVING.txt) |

## Lean 与复验 · Reproduction

[Lean 4.24.0](verification/formal/) · [证明版本 · Proof revision](https://github.com/beiyu252/papers/commit/e9792573447c3a8f91d0c865d3018624ddf43a16) · [运行记录 · Run log](verification/RESULTS.txt) · [预测复算 · Prediction](verification/PREDICTION.txt) · [回归测试 · Tests](verification/TESTS.txt) · [文件清单 · Checksums](verification/paper.sha256) · [速率与曲率复算 · Rate checks](verification/RATE.txt) · [双速率复算 · Two-rate checks](verification/SHARP.txt)

Lean 内核重验了 332 个项目模块、7,818 条声明。5,559 个定理常量含生成的辅助项。审计核对 133 个入口、1,152 条路径、120 组依赖排除条件和 48 个库外调用。另有 63 项回归测试。路径数表示被检查的依赖关系，物理前提须单独审查。

Lean replays 7,818 declarations in 332 project modules. Its 5,559 theorem constants include generated lemmas. The audit checks 1,152 paths from 133 roots, 120 dependency exclusions and 48 external applications. The suite includes 63 regression tests. These checks certify the stated implications under their hypotheses. See the [version 3.0 snapshot](https://github.com/beiyu252/papers/tree/4a7457f9bbc7e803c9730c376422728715bbca8c/symmetry-order) for the earlier questions and definitions.

[上一版 · Previous edition 4.0](https://github.com/beiyu252/papers/tree/5d8c63860b126d5043bd7091b249b24a64ce706d/symmetry-order) · [本次复验记录存档 · Archived run](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/RESULTS.txt)

安装 Git、elan 与 Python 3.10 或以上版本，在仓库根目录运行。首次运行需要下载工具链与锁定的依赖。

From the repository root with Git, elan and Python 3.10 or later, run the following. First use downloads the pinned dependencies.

```sh
cd symmetry-order/verification
python -m pip install -r requirements.txt
python check_lean.py --fetch
python verify.py --check-files --lean
python check_lean.py --trace Rate.Tomography.stationary
python check_lean.py --trace Rate.Shape.Lens.Scans.gap_from_gains
cd formal
lake env python ../test_check_lean.py --kernel
```

### 重新排版 · Typesetting

在 `symmetry-order` 目录使用 Typst 0.15.2 和[十九幅共用矢量图](figures/)。保留原版 PDF 供校验。

From `symmetry-order` use Typst 0.15.2 and the [nineteen local SVGs](figures/). Fonts include Libertinus Serif, Segoe UI, Consolas, SimSun and Microsoft YaHei. Font substitution can change pagination. Keep the submitted PDFs for checksum verification.

```sh
typst compile paper.typ rebuilt.pdf
typst compile paper.en.typ rebuilt-en.pdf
```
