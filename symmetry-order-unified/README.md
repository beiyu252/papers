# 称序信息的统一定义与守恒定理

**二元预测、相对熵与守恒律互推的最弱条件**

**A Unified Definition and Conservation Law for Symmetry–Order Information**  
Binary prediction, relative entropy and the weakest conditions for mutual implication

预印本 1.2 · 2026 年 12 月 31 日 · 未经同行评议  
Preprint 1.2 · 31 December 2026 · Not peer reviewed

| 版本 / Edition | PDF · 52 页 / pages | 在线阅读 / Read online | 排版源文件 / Source |
|---|---|---|---|
| 中文 | [中文 PDF](paper.pdf) | [中文全文](paper.md) | [中文 Typst](paper.typ) |
| English | [English PDF](paper.en.pdf) | [Full text](paper.en.md) | [English Typst](paper.en.typ) |

[Lean 4 工程 / Project](verification/formal/) · [按节查证明 / Proof index](verification/PROOFS.md) · [复验 / Verification](verification/) · [内核重放 / Kernel replay](verification/REPLAY.txt)

## 最弱条件 · Sharp conditions

[第 11 节](paper.md#sec-11) · [Section 11](paper.en.md#sec-11) · [新增定理 / New statements](verification/formal/Unified/PaperExtension.lean) · [中文逐式审校](REVIEW.md) · [English review](REVIEW.en.md) · [1.1 版 / Previous edition](https://github.com/beiyu252/papers/tree/ba03670cb50b7c0967bc62c7c6627c18d74f3172/symmetry-order-unified)

**可以同时去掉两项制备假设，但三维起需要其他限制。** 这里的两项假设是历史族对逐时凸混合封闭，以及至少一条历史曾到达最大混合态。对固定维数的完整态，记 $G$ 为等先验预测增益，$E$ 为以比特计的熵亏损。守恒要求每条历史上的读数各自恒定。

- **只用维数。** 每个方向对所有历史族成立的充要条件是 $d\le 2$。三维起，只保留其中一个假设时，两个方向都有满秩、实解析、周期的反例。
- **指定问题的范围。** 对一个固定族、它的每个子族、所有服从端点限制的历史族，分别看[式（45）至（47）](paper.md#sec-11-3)。只允许连续历史时，用[式（88）](paper.md#eq-88)检查等值集的道路连通分支。三维起不存在包含一切安全端点关系的最大安全关系。
- **可操作的替代条件。** [定理 15](paper.md#thm-15) 用谱可比较性或跨历史的有限比较。一个可重复的固定收缩已足够。[定理 16](paper.md#thm-16) 允许只在两个时刻取极限。[三维旋转族](paper.md#sec-11-7) 不凸、从不到达最大混合态，甚至没有统一收缩比例。
- **检验数量。** 先选比例再要求对任意族有效时，同类读数需要且只需 $d-1$ 个不同的正比例。原始读数算一个。先固定非等谱族，每类至多有 $d-2$ 个例外比例。若允许搭配两类读数，以连续历史等谱为目标的最短清单也有 $d-1$ 项。
- **同时守恒。** 连续历史中 $G,E$ 同时守恒必推等谱当且仅当 $d\le 3$。三维可有两种满秩谱具有相同的两个读数，允许跳变即能构成反例。

**Both preparation assumptions can be replaced.** For complete states in fixed dimension, conservation means a constant reading on each history separately. For all families, either direction between equal-prior gain and entropy deficit holds exactly through dimension two. From dimension three, retaining convexity alone or reachability of the maximally mixed state alone admits positive definite analytic counterexamples in each direction.

For [arbitrary paths](paper.en.md#sec-11-3), the answer depends on whether the quantifier ranges over one family, all subfamilies or every family obeying a pair restriction. For [continuous paths](paper.en.md#sec-13-7), check path components of source levels. No greatest safe pair relation then exists from dimension three. Finite chains and [two-time limits](paper.en.md#sec-11-6) give practical sufficient conditions. The rotation in §11.7 meets neither original preparation assumption.

A uniform test requires $d-1$ fixed fractions of one reading. A fixed non-isospectral family has at most $d-2$ passing fractions of each type. The minimum number of labels for detecting isospectrality of continuous paths remains $d-1$ across all allocations. [Joint conservation](paper.en.md#sec-13-3) forces a constant spectrum on continuous histories exactly through dimension three. A jump can already invalidate this conclusion in dimension three.

### 一种容易操作的替代条件 · A single repeatable operation

固定一个 $0<s<1$，只要求对每条允许历史 $\rho$，逐时施加 $D_s$ 后仍是一条允许历史。在 $d\ge 2$ 时，迭代的结果为

$
D_s X=sX+(1-s)I/d,\qquad D_s^j X=D_{s^j}X,\qquad 0\le j\le d-2.
$

若任一种读数在全族守恒，则原历史上任意两个时刻在 $1,s,\ldots,s^{d-2}$ 这 $d-1$ 个比例下的该读数逐一相等。[定理 5](paper.md#thm-5)给出等谱，故另一种也守恒。这是[定理 15 的特例](paper.md#sec-11-5)。它只用到一次操作的有限次复用。该条件充分，未必必要。

Fix $0<s<1$ such that applying $D_s$ pointwise to any allowed history gives an allowed history. In dimension $d\ge 2$, conservation throughout the family then gives equality of the same reading at every pair of times for the $d-1$ distinct fractions $1,s,\ldots,s^{d-2}$. [Theorem 5](paper.en.md#thm-5) forces equal spectra, hence the other conservation law. This [special case of Theorem 15](paper.en.md#sec-11-5) is sufficient and need not be necessary.

For a fixed family, a logical equivalence can also hold because both conservation claims fail. The operational criterion above gives the stronger pair of equivalences with isospectrality.  
对一个固定族，两个守恒命题都假也能使逻辑等价成立。上面的操作条件给出更强的结果，使每种守恒分别等价于逐条等谱。

## 两篇原稿的联系

第一篇原稿的单态预测实验以最优增益定义称与序，第二篇原稿从紧群平均前后的量子相对熵定义它们。固定最大混合参照 $u=I/d$ 与共同的不变评分空间，把第一种实验的制备先验推广到 $0<t<1$。称 $S_t$ 是受限最优增益，序 $O_t$ 是优化模板后留下的最大额外增益，$G_t=S_t+O_t$。

令 $\nu$ 为实轴上对紧集有限的非负 Borel 测度。在开区间上定义

$$
\mathcal I_\nu(\rho,U)=
\left(\int_{(0,1)}\frac{S_t}{t}\,d\nu(t),\quad
      \int_{(0,1)}\frac{O_t}{t}\,d\nu(t)\right),\qquad
C_\nu=\int_{(0,1)}\frac{G_t}{t}\,d\nu(t).
$$

- 取 $\nu=\tfrac12\delta_{1/2}$，逐项恢复第一篇的等先验预测定义。
- 取 $d\nu=dt/\ln 2$，逐项恢复第二篇的 $D_2(\sigma\Vert u)$ 和 $D_2(\rho\Vert\sigma)$，其中 $\sigma$ 是群平均态。总量为 $\log_2d-S_{\mathrm{vN}}(\rho)$ 比特。
- 在固定维数下，等谱保持全部这些总量。若历史族对统计混合封闭且曾达到 $u$，等先验增益和熵亏损在全族守恒可以互推，也都等价于每条历史全程等谱。若仅检查两个态，三维就有双向反例。

## What the paper proves

With the maximally mixed reference and the same invariant scores, the prediction experiment recovers both components in either definition after suitable weighting. A weighted point mass reads the equal-prior prediction gain. A continuous prior weight gives both quantum relative entropies in bits. Their sum is independent of the symmetry group, while the components can change under a unitary rotation.

Exact gains at any $d-1$ distinct interior priors determine spectral equality with multiplicities. So do entropy deficits at $d-1$ distinct positive mixing fractions with the maximally mixed state. A convex family reaching that state converts either scalar conservation law on the entire family into isospectrality of every history. Under the separate hypotheses of Theorem 7, approximation of the minimum overlap gives conservation directly. The paper also treats scales, unital channels and three inputs for a single channel.

![Two pairs of three-dimensional spectra distinguish equal midpoint height from equal integral](figures/separation.svg)

图 2 · 两条增益密度曲线可以等面积而中点不等，也可以中点相同而面积不同。  
Figure 2 · For arbitrary pairs of three-dimensional states, equal integrals need not imply equal midpoint values. The converse also fails. See [§10](paper.en.md#sec-10).

## 阅读导航 · Reading guide

| 问题 / Question | 定理与页码 / Theorem and pages | 主要证明 / Lean |
|---|---|---|
| 定义如何逐项对应 / Componentwise correspondence | 1–3 · 4–10 | [Prediction](verification/formal/Unified/Information.lean#L42) · [Relative entropy](verification/formal/Unified/RelativeEntropy.lean#L122) |
| 有限读数能否判定等谱 / Finite spectral tests | 4–5 · 11–13 | [Priors](verification/formal/Unified/Master.lean#L31) · [Mixtures](verification/formal/Unified/Mixture.lean#L72) · [Reconstruction](verification/formal/Unified/Reconstruction.lean#L70) |
| 守恒何时互推 / Family equivalence | 6 · 14 | [family_total_iff](verification/formal/Unified/Correspondence.lean#L74) |
| 哪些假设推出守恒 / Preparation hypotheses | 7 · 15–17 | [conservation_from_overlap](verification/formal/Unified/MinimumOverlap.lean#L84) |
| 尺度信息怎样换算 / Scale transform | 8–9 · 18–19 | [Scales](verification/formal/Unified/Scales.lean) · [Integral](verification/formal/Unified/ScaleIntegral.lean) |
| 通道与反例 / Channels and separations | 10–11 · 20–22 | [One input](verification/formal/Unified/OneInput.lean#L86) · [Three](verification/formal/Unified/Master.lean#L86) · [Examples](verification/formal/Unified/ExactExamples.lean#L40) |
| 两个方向的维数界 / Threshold for either direction | 12 · 23 | [Dimension](verification/formal/Unified/Threshold.lean) |
| 有限谱判据和最弱关系 / Finite balance and pair restrictions | 13–14 · 24–26 | [Cuts](verification/formal/Unified/Balance.lean) · [Quantifiers](verification/formal/Unified/Sharp.lean) |
| 去掉两项制备假设 / Weaker preparation assumptions | 15–16 · 27–30 | [Chains](verification/formal/Unified/Adaptive.lean) · [Limits](verification/formal/Unified/Approximate.lean) · [Rotation](verification/formal/Unified/StrictExample.lean) |
| 单项假设和线性轨道 / Separate hypotheses and a linear orbit | 17–18 · 31–34 | [Analytic paths](verification/formal/Unified/AnalyticPaths.lean) · [Orbit](verification/formal/Unified/Autonomous.lean) |
| 指定读数与例外集 / Selective variation and exceptions | 19–21 · 35–40 | [Inverse](verification/formal/Unified/Control.lean) · [Optimal size](verification/formal/Unified/Cost.lean) · [Exceptions](verification/formal/Unified/Exceptions.lean) |
| 两谱界与同时守恒 / Two-spectrum bound and joint conservation | 22–24 · 41–46 | [Rigidity](verification/formal/Unified/StrictPolynomial.lean) · [Two spectra](verification/formal/Unified/TwoSpectra.lean) · [Jump](verification/formal/Unified/Joint.lean) |
| 任意清单和连续端点限制 / Arbitrary lists and continuous paths | 25–27 · 47–49 | [Lists](verification/formal/Unified/AnyList.lean) · [Components](verification/formal/Unified/Components.lean) · [Largest relation](verification/formal/Unified/Greatest.lean) |

[审校清单](verification/review.json)覆盖 7 项定义、27 条定理、90 个编号公式、17 个未编号公式及 27 个附加论证。Lean 4.24.0 重放 140 个模块的 2,422 个不同声明，另核验 583 个不同定理名。两版 PDF 公式和页码一一对应。参见[第 14 节](paper.md#sec-14)和[第 15 节](paper.md#sec-15)。

The [review map](verification/review.json) covers 7 definitions, 27 theorems, 90 numbered and 17 unnumbered displays, and 27 further arguments. Lean 4.24.0 replays 2,422 distinct declarations in 140 modules and checks 583 distinct theorem names. Both PDFs share equation numbers and pagination. See [Sections 14](paper.en.md#sec-14) and [15](paper.en.md#sec-15).

本文讨论精确守恒，未给出有限时间采样或噪声下的统计保证。定理 18 的轨道反例已形式化。该节反方向引用第二篇原稿第 17 节的独立解析延拓论证，未计入本工程重放。

Conservation is exact. The results do not give a statistical guarantee under noise or finite time sampling. The orbit counterexample of Theorem 18 is formalized. Its converse discussion cites the separate continuation argument in §17 of the second paper, outside the scope of this replay.

## 原稿与复现 · Sources and reproduction

1. [称序守恒、引力质量与空间尺度 / Symmetry–order conservation, gravitational mass and spatial scale](https://github.com/beiyu252/papers/tree/aa3e8eb364126bd4de329bddc9659ed24ab9f5aa/symmetry-order) · v5.5
2. [称序守恒定律 / The Symmetry–Order Conservation Law](https://github.com/beiyu252/papers/tree/aa3e8eb364126bd4de329bddc9659ed24ab9f5aa/symmetry-order-conservation-law) · v1.1

两篇原稿的 52 个 Lean 源文件按固定版本随附，文件名见 [UPSTREAM.txt](verification/UPSTREAM.txt)。[复验说明](verification/README.md) 提供构建、内核重放、绘图和 [SHA-256](SHA256SUMS) 检查命令。另附[可选复矩阵测试](verification/matrices.py)，用条件损失和独立求解的评分核对谱公式。

The project includes 52 unchanged Lean modules from the pinned sources. See the [verification guide](verification/README.md) for the build, replay, figure and checksum commands. The [optional matrix checks](verification/matrices.py) compare the spectral formulas with conditional losses at independently optimized scores. Both editions share [layout.typ](layout.typ).


[新增算例 / New numerical checks](verification/protocols.py) · 谱差、解析反例的端点、指定混合比例、三维线性轨道和乘积恒等式 / Spectral gaps, example endpoints, prescribed fractions, the three-dimensional orbit and the product identity.
