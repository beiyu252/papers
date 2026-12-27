# 称序守恒、引力质量与空间尺度

*Symmetry–order conservation, gravitational mass and spatial scale*

第 5.0 版预印本，2026 年 12 月 27 日。中英文各 259 页，页码对应，未经同行评议。

Preprint 5.0, 27 December 2026. Two page-aligned editions of 259 pages each. Not peer reviewed.

| 版本 · Edition | 正文 · Article | 排版源文件 · Source | 复查 · Review | 证明索引 · Proofs | 复验指南 · Guide |
| --- | --- | --- | --- | --- | --- |
| 中文 | [PDF](paper.pdf) · [在线阅读](paper.md) | [Typst](paper.typ) | [原始问题](REVIEW.md) | [1,019 项](verification/PROOFS.md) | [中文说明](verification/README.md) |
| English | [PDF](paper.en.pdf) · [Read online](paper.en.md) | [Typst](paper.en.typ) | [Original questions](REVIEW.en.md) | [1,019 entries](verification/PROOFS.en.md) | [English guide](verification/README.en.md) |

[双语证明导读 · Bilingual proof guide](verification/proof-map.html)　下载后在浏览器中打开，按 30 个主题逐步检查前提与依赖。Follow 30 topics in a downloaded copy to inspect the assumptions behind each proof.

[26 组离线实验 · 26 offline experiments](verification/explore.html)　第 17 组演示剪切如何改变两项增益，第 22 组展示电磁场变化而空间尺度固定的闭宇宙，第 24 至 26 组比较真空反例与三阶反演。Try shear in case 17, the static closed universe in 22 and the vacuum counterexample and inversion in 24–26. Keep the directory structure for links to the local PDFs.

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

## 第四部分的阅读顺序 · Reading Part IV

| 页 · Pages | 问题 · Topic | 源码 · Source | 依赖 · Paths |
| --- | --- | --- | --- |
| 152–153 | 无源标量引力分叉 · Isolated Einstein–scalar branching | [`Branch.isolated_pair`](verification/formal/SymmetryOrder/Directional/ScalarRicci.lean#L38) | [14](verification/PATHS.txt#L1644) |
| 154–156 | 任意闭子代数的精确阈值 · Sharp threshold for closed subalgebras | [`Response.real_test`](verification/formal/SymmetryOrder/Directional/OptimalTime.lean#L32) | [13](verification/PATHS.txt#L1693) |
| 157 | 由输入隔离生成全部历史 · Generating the full history in isolation | [`Response.Network.full`](verification/formal/SymmetryOrder/Directional/Histories.lean#L44) | [5](verification/PATHS.txt#L1708) |
| 158 | 有局部耦合界的量子演化 · Quantum evolution with local coupling bounds | [`Response.Spin.tomography`](verification/formal/SymmetryOrder/Directional/Quantum.lean#L61) | [5](verification/PATHS.txt#L1722) |
| 160–162 | 膨胀与剪切的两个增益 · Expansion and shear in the two gains | [`Axes.shear_gain`](verification/formal/SymmetryOrder/Directional/Gains.lean#L40) | [4](verification/PATHS.txt#L1765) |
| 163 | 有参照的七组读数 · Seven settings with a reference | [`Axes.seven`](verification/formal/SymmetryOrder/Directional/Gains.lean#L66) | [3](verification/PATHS.txt#L1786) |
| 164 | 标定误差的最优上界 · Sharp calibrated error bound | [`Axes.sharp`](verification/formal/SymmetryOrder/Directional/Noise.lean#L32) | [4](verification/PATHS.txt#L1810) |
| 165–166 | 隔离、称序守恒与总量 · Isolation, conserved gains and the total | [`Survey.closed_system`](verification/formal/SymmetryOrder/Directional/Total.lean#L60) | [15](verification/PATHS.txt#L1846) |
| 166–167 | 从实际长度读数到整体能量 · Measured lengths to whole-sweep energy | [`Survey.from_rods`](verification/formal/SymmetryOrder/Directional/ReadingChain.lean#L81) | [16](verification/PATHS.txt#L1960) |
| 169–170 | 量子可达区间 · Attainable quantum interval | [`Filtered.Twin.exact_range`](verification/formal/SymmetryOrder/Directional/SharpInterval.lean#L49) | [5](verification/PATHS.txt#L1917) |
| 171–172 | 量子滤波到含引力总量 · Filtered quantum measurements to the total | [`Filtered.chain`](verification/formal/SymmetryOrder/Directional/QuantumChain.lean#L38) | [10](verification/PATHS.txt#L1948) |
| 173–174 | 同一圆三球的两种总量 · Two totals on a single round three-sphere | [`Hopf.two_totals`](verification/formal/SymmetryOrder/Directional/PathChoice.lean#L39) | [5](verification/PATHS.txt#L1987) |
| 175–177 | 封闭真空解的全过程 · Closed vacuum measurement chain | [`Berger.Ensemble.chain`](verification/formal/SymmetryOrder/Directional/VacuumMeter.lean#L27) | [18](verification/PATHS.txt#L2017) |
| 178–179 | 标量预测没有统一倍数界 · No bounded-factor scalar prediction | [`Taub.no_factor`](verification/formal/SymmetryOrder/Directional/Unbounded.lean#L31) | [8](verification/PATHS.txt#L2061) |
| 180 | 非平直真空中的零点与尖点 · Zero and cusp in a nonflat vacuum | [`Taub.crossing`](verification/formal/SymmetryOrder/Directional/Crossing.lean#L52) | [10](verification/PATHS.txt#L2177) |
| 181–182 | 从物理分量方程到常微分方程 · Physical equations to evolution equations | [`Berger.Matter.Path.reduce`](verification/formal/SymmetryOrder/Directional/Physical.lean#L41) | [9](verification/PATHS.txt#L2078) |
| 183 | 剪切、电磁场与总量变化 · Shear, electromagnetic field and total change | [`Berger.Matter.Path.forecast`](verification/formal/SymmetryOrder/Directional/MatterTransport.lean#L81) | [6](verification/PATHS.txt#L2106) |
| 184 | 含物质和引力的完整推导 · Full chain for matter and gravity | [`Berger.Matter.Laboratory.full`](verification/formal/SymmetryOrder/Directional/Complete.lean#L30) | [21](verification/PATHS.txt#L2121) |
| 185–186 | 电磁场变化的静态闭宇宙 · Static closed universe with evolving fields | [`Berger.Matter.Standing.realized`](verification/formal/SymmetryOrder/Directional/Realization.lean#L38) | [16](verification/PATHS.txt#L2159) |
| 187 | 相同守恒参照与不同空间收敛性 · One reference with finite and divergent totals | [`Outer.compare`](verification/formal/SymmetryOrder/Directional/EndsPair.lean#L41) | [12](verification/PATHS.txt#L2204) |
| 189 | 直接检验仪器总量恒定 · Constancy of the complete instrument | [`Berger.Matter.Laboratory.power_test`](verification/formal/SymmetryOrder/Directional/PowerMeter.lean#L38) | [13](verification/PATHS.txt#L2234) |
| 190–191 | 守恒参照与任意短时间内的总量变化 · Conserved contrast and arbitrarily nearby change | [`Berger.Ensemble.drift`](verification/formal/SymmetryOrder/Directional/VacuumDrift.lean#L52) | [10](verification/PATHS.txt#L2274) |
| 191 | 同一制备空间上的运动真空反例 · Moving vacuum pair on a common population | [`Taub.two_histories`](verification/formal/SymmetryOrder/Directional/MovingPair.lean#L46) | [11](verification/PATHS.txt#L2294) |
| 192–194 | 单个标量时间记录恢复含引力总量 · One scalar time series through to the total | [`Berger.Trace.timed`](verification/formal/SymmetryOrder/Directional/TemporalMeter.lean#L28) | [14](verification/PATHS.txt#L2334) |
| 195–196 | 同一对真空解的精确时间阶数 · Sharp temporal order on the same physical pair | [`Taub.optimal`](verification/formal/SymmetryOrder/Directional/TemporalLimit.lean#L30) | [18](verification/PATHS.txt#L2368) |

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
| 23–25 | 称序守恒到引力能量 · Gravitational implication | [`gravitational_energy`](verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L58) | [20](verification/PATHS.txt#L503) |
| 37–42 | 预测分解、量子和引力演化 · Prediction and dynamics | [`decompose`](verification/formal/SymmetryOrder/Prediction/Risk.lean#L113) · [`quantum`](verification/formal/SymmetryOrder/Prediction/States.lean#L121) · [`histories`](verification/formal/SymmetryOrder/Prediction/Histories.lean#L22) | [量子 · Quantum](verification/PATHS.txt#L232) · [引力 · Gravity](verification/PATHS.txt#L240) |
| 43–45 | 固定参照量子判据 · Fixed-reference quantum test | [`criterion`](verification/formal/SymmetryOrder/Prediction/ThreeStates.lean#L28) | [路径 · Paths](verification/PATHS.txt#L252) |
| 48–49 | 静态引力能量、发散反例 · Static energy and divergence | [`fixed_prediction`](verification/formal/SymmetryOrder/Gravity/PredictionEnergy.lean#L124) · [`infinite_prediction`](verification/formal/SymmetryOrder/Gravity/PredictionExamples.lean#L40) | [22](verification/PATHS.txt#L269) |
| 50–53 | 非球形曲面与伸缩 · Surfaces and scale | [`family`](verification/formal/SymmetryOrder/Gravity/SurfaceScale.lean#L35) · [`compare`](verification/formal/SymmetryOrder/Gravity/SurfaceScale.lean#L108) · [`moving_readout`](verification/formal/SymmetryOrder/Gravity/Deformation.lean#L94) | [曲面 · Surfaces](verification/PATHS.txt#L335) |
| 54–56 | 粒子记录到引力质量 · Particle records to gravitational mass | [`particles_to_gravity`](verification/formal/SymmetryOrder/Gravity/GasFromTracks.lean#L43) | [21](verification/PATHS.txt#L351) |
| 57–60 | 同一历史的反例 · Single-history obstruction | [`counterexample`](verification/formal/SymmetryOrder/Gravity/ObservedCycle.lean#L50) · [`error_bound`](verification/formal/SymmetryOrder/Gravity/Return.lean#L73) | [25](verification/PATHS.txt#L382) |
| 61–62 | 静态压力标定 · Pressure-sensitive calibration | [`static_choice`](verification/formal/SymmetryOrder/Gravity/TidalChoice.lean#L140) | [路径 · Paths](verification/PATHS.txt#L299) |
| 65–72 | 全制备判据 · All preparations | [`Test.iff_all`](verification/formal/SymmetryOrder/Rate/Scope.lean#L72) | [15](verification/PATHS.txt#L885) |
| 73–80 | 独立曲率标定 · Curvature calibration | [`Directions.Tests.unique`](verification/formal/SymmetryOrder/Rate/Directions.lean#L142) | [9](verification/PATHS.txt#L950) |
| 81–84 | 静态守恒 · Static conservation | [`whole`](verification/formal/SymmetryOrder/Rate/Bridge.lean#L53) | [28](verification/PATHS.txt#L973) |
| 83 | 变化界 · Moving totals | [`moving`](verification/formal/SymmetryOrder/Rate/Bridge.lean#L61) | [11](verification/PATHS.txt#L1003) |
| 85–87 | 粒子预报 · Particle forecast | [`predict`](verification/formal/SymmetryOrder/Rate/Prediction.lean#L29) | [20](verification/PATHS.txt#L1045) |
| 88–93 | 剪切解 · Sheared solution | [`Shape.counterexample`](verification/formal/SymmetryOrder/Rate/Solution.lean#L52) | [24](verification/PATHS.txt#L1074) |
| 94–96 | 扫描依赖 · Sweep dependence | [`Ripple.unbounded`](verification/formal/SymmetryOrder/Rate/Selection.lean#L56) | [5](verification/PATHS.txt#L1067) |
| 97–102 | 量子几何 · Quantum geometry | [`QShape.conservation`](verification/formal/SymmetryOrder/Rate/QuantumHistory.lean#L75) | [14](verification/PATHS.txt#L1163) |
| 103–107 | 历史可辨识性 · Identifiability | [`Tomography.cstar_iff`](verification/formal/SymmetryOrder/Rate/CStarScope.lean#L31) | [10](verification/PATHS.txt#L1210) |
| 108 | 由可辨识性到总量 · From states to totals | [`Tomography.stationary`](verification/formal/SymmetryOrder/Rate/Physical.lean#L46) | [23](verification/PATHS.txt#L1236) |
| 109–113 | 经典伸缩 · Classical rescaling | [`Stretch.spatial`](verification/formal/SymmetryOrder/Rate/TwoScales.lean#L33) | [14](verification/PATHS.txt#L1298) |
| 110–111 | 量子伸缩 · Quantum rescaling | [`Stretch.quantum`](verification/formal/SymmetryOrder/Rate/TwoScales.lean#L47) | [15](verification/PATHS.txt#L1314) |
| 114–116 | 半体积曲面的面积 · Separator bound | [`Ripple.sampled_bound`](verification/formal/SymmetryOrder/Rate/ArcTest.lean#L80) | [10](verification/PATHS.txt#L1355) |
| 117–121 | 优化后反例 · Optimized counterexample | [`Shape.Lens.Scans.counterexample`](verification/formal/SymmetryOrder/Rate/Separated.lean#L72) | [20](verification/PATHS.txt#L1400) |
| 122 | 读取优化差 · Measuring the gap | [`Shape.Lens.Scans.gap_from_gains`](verification/formal/SymmetryOrder/Rate/Minimized.lean#L65) | [19](verification/PATHS.txt#L1422) |
| 123–125, 135 | 双速率定律 · Two rates | [`Sharp.Family.two_speed`](verification/formal/SymmetryOrder/Rate/OptimalPair.lean#L65) | [14](verification/PATHS.txt#L1513) |
| 126–127 | 高度矩 · Height moments | [`Sharp.Sampling.even`](verification/formal/SymmetryOrder/Rate/Deficit.lean#L81) | [10](verification/PATHS.txt#L1443) |
| 128–130 | 切平面比较 · Tangent planes | [`Sharp.Rates.compare`](verification/formal/SymmetryOrder/Rate/FaceBound.lean#L76) | [5](verification/PATHS.txt#L1472) |
| 131–132 | 体积偏差 · Volume bias | [`Sharp.Sampling.bias_bound`](verification/formal/SymmetryOrder/Rate/VolumeBias.lean#L52) | [8](verification/PATHS.txt#L1455) |
| 133 | 平分界 · Separators | [`Sharp.separator`](verification/formal/SymmetryOrder/Rate/SharpLeaf.lean#L74) | [12](verification/PATHS.txt#L1479) |
| 134–135 | 取等扫描 · Attainment | [`Sharp.Family.Axes.costs`](verification/formal/SymmetryOrder/Rate/OptimalPair.lean#L47) | [10](verification/PATHS.txt#L1501) |
| 136 | 优化差 · Exact gap | [`Sharp.optimized_gap`](verification/formal/SymmetryOrder/Rate/ExactVisits.lean#L68) | [9](verification/PATHS.txt#L1529) |
| 137 | 体积历史的误差 · Volume-history error | [`Sharp.minimax`](verification/formal/SymmetryOrder/Rate/ExactVisits.lean#L74) | [5](verification/PATHS.txt#L1540) |
| 138–140 | 双标尺反演 · Two rods | [`Sharp.physical`](verification/formal/SymmetryOrder/Rate/TwoRods.lean#L50) | [16](verification/PATHS.txt#L1558) |
| 141–142 | 最佳系数 · Sharp stability | [`Sharp.Stability.optimal`](verification/formal/SymmetryOrder/Rate/SharpConstant.lean#L35) | [8](verification/PATHS.txt#L1625) |
| 143 | 增益误差 · Gain error | [`Sharp.Stability.normalized`](verification/formal/SymmetryOrder/Rate/SharpConstant.lean#L77) | [7](verification/PATHS.txt#L1635) |
| 144–146 | 四次访问的解 · Four-visit solution | [`Sharp.Rod.fields`](verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L71) | [11](verification/PATHS.txt#L1576) |
| 147 | 信号和总量 · Signals and totals | [`Sharp.Rod.table`](verification/formal/SymmetryOrder/Rate/VisitTable.lean#L40) | [9](verification/PATHS.txt#L1589) |
| 148 | 单标尺下界 · One-rod floor | [`Sharp.Rod.obstruction`](verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L80) | [15](verification/PATHS.txt#L1600) |
| 149 | 最优方向 · Optimal orientation | [`Sharp.Rod.attains`](verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L55) | [6](verification/PATHS.txt#L1617) |
| 199–240 | 证明摘录与结果 · Extracts and audit | [77 项外部应用 · Applications](verification/Applications.lean) | [完整记录 · Full trace](verification/PATHS.txt) |
| 241–252 | 附录 D 的模型复查 · Models in Appendix D | [复查 · Review](REVIEW.md) · [English](REVIEW.en.md) | [复算 · Checks](verification/MOVING.txt) |

## Lean 与复验 · Reproduction

[Lean 4.24.0](verification/formal/) · [证明版本 · Proof revision](https://github.com/beiyu252/papers/commit/a97184e52f0bb7c60bd2a2df2f80421de73680d2) · [运行记录 · Run log](verification/RESULTS.txt) · [预测复算 · Prediction](verification/PREDICTION.txt) · [回归测试 · Tests](verification/TESTS.txt) · [文件清单 · Checksums](verification/paper.sha256) · [速率与曲率复算 · Rate checks](verification/RATE.txt) · [双速率复算 · Two-rate checks](verification/SHARP.txt) · [方向与引力复算 · Directional checks](verification/DIRECTIONAL.txt)

Lean 内核重验了 458 个项目模块、9,935 条声明。6,957 个定理常量含生成的辅助项。审计核对 214 个入口、1,734 条路径、176 组依赖排除条件和 77 个库外调用。另有 77 项回归测试。路径数表示被检查的依赖关系，物理前提须单独审查。

Lean replays 9,935 declarations in 458 project modules. Its 6,957 theorem constants include generated lemmas. The audit checks 1,734 paths from 214 roots, 176 dependency exclusions and 77 external applications. The suite includes 77 regression tests. These checks certify the stated implications under their hypotheses. See the [version 3.0 snapshot](https://github.com/beiyu252/papers/tree/4a7457f9bbc7e803c9730c376422728715bbca8c/symmetry-order) for the earlier questions and definitions.

[上一版 · Previous edition 4.1](https://github.com/beiyu252/papers/tree/8c87353e070e00673acd89ac069f5db4dab44b67/symmetry-order) · [本次复验记录存档 · Archived run](https://github.com/beiyu252/papers/blob/32485ad2380e9f1d8de715f257891e615dc33306/symmetry-order/verification/RESULTS.txt)

安装 Git、elan 与 Python 3.10 或以上版本，在仓库根目录运行。首次运行需要下载工具链与锁定的依赖。

From the repository root with Git, elan and Python 3.10 or later, run the following. First use downloads the pinned dependencies.

```sh
cd symmetry-order/verification
python -m pip install -r requirements.txt
python check_lean.py --fetch
python verify.py --check-files --lean
python check_lean.py --trace Directional.Survey.from_rods
python check_lean.py --trace Directional.Berger.Matter.Laboratory.full
python check_lean.py --trace Directional.Taub.optimal
python proof_map.py --check
cd formal
lake env python ../test_check_lean.py --kernel
```

### 重新排版 · Typesetting

在 `symmetry-order` 目录使用 Typst 0.15.2 和[二十八幅共用矢量图](figures/)。保留原版 PDF 供校验。

From `symmetry-order` use Typst 0.15.2 and the [twenty-eight local SVGs](figures/). Fonts include Libertinus Serif, Segoe UI, Consolas, SimSun and Microsoft YaHei. Font substitution can change pagination. Keep the submitted PDFs for checksum verification.

```sh
typst compile paper.typ rebuilt.pdf
typst compile paper.en.typ rebuilt-en.pdf
```
