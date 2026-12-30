# 称序信息的统一定义与守恒定理

**从二元预测增益到量子相对熵**

**A Unified Definition and Conservation Law for Symmetry–Order Information**  
From binary prediction gain to quantum relative entropy

预印本 1.1 · 2026 年 12 月 30 日 · 未经同行评议  
Preprint 1.1 · 30 December 2026 · Not peer reviewed

| 版本 / Edition | PDF · 25 页 / pages | 在线阅读 / Read online | 排版源文件 / Source |
|---|---|---|---|
| 中文 | [中文 PDF](paper.pdf) | [中文全文](paper.md) | [中文 Typst](paper.typ) |
| English | [English PDF](paper.en.pdf) | [Full text](paper.en.md) | [English Typst](paper.en.typ) |

[Lean 4 工程 / Project](verification/formal/) · [按节查证明 / Proof index](verification/PROOFS.md) · [复验 / Verification](verification/) · [内核重放 / Kernel replay](verification/REPLAY.txt)

## 本次修订 · Revision 1.1

[直接按编号读 Lean / Theorems by number](verification/formal/Unified/Paper.lean) · [中文逐式审校](REVIEW.md) · [English review](REVIEW.en.md) · [核对清单 / Review map](verification/review.json) · [1.0 版 / Prior edition](https://github.com/beiyu252/papers/tree/09a3ef140704608257896d3db63350aab4475c88/symmetry-order-unified)

对照两种语言的 3 项定义、11 条定理、38 个编号公式、13 个未编号公式及 12 个关键步骤，逐项链接 Lean 源码。修订补齐最优评分的唯一性、奇异态的支撑条件和相对熵、线性重构唯一性、最低重叠与置换判据。混合采样网格统一采用 $j/d$。尺度总量与两项分解的区别见[第 8.1 节](paper.md#sec-8-1)。

The review maps both editions to Lean for 3 definitions, 11 theorems, 38 numbered and 13 unnumbered displays, plus 12 additional steps. New proofs cover uniqueness of the optimal score, support and relative entropy for singular states, unique reconstruction, minimum overlap and the spectral permutation criterion. The common mixing grid is $j/d$. See [Section 8.1](paper.en.md#sec-8-1) for the distinction between scale totals and their components.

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
- 在固定维数下，等谱保持全部这些总量。若历史族对统计混合封闭且曾达到 $u$，等先验增益和熵亏损在全族守恒可以互推，也都等价于每条历史全程等谱。只比较任意两个时刻时，三维已有双向反例。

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

两版的 38 个公式编号、图和页码一致。核心数学命题以 Lean 4.24.0 形式化。重放检查了 91 个模块和 1,742 个不同声明，核实 315 个不同定理名。形式化范围见[第 11 节](paper.md#sec-11)和[第 12 节](paper.md#sec-12)。实验假设的适用性、含噪反演和单条常系数轨道的独立解析论证不在该检查范围内。

Both editions share the same 38 equation numbers, figures and pagination. Lean 4.24.0 replay checked 1,742 distinct declarations across 91 modules, including 315 named theorems. [Sections 11](paper.en.md#sec-11) and [12](paper.en.md#sec-12) distinguish the formal statements from empirical assumptions, noisy reconstruction and a separate analytic argument for a single constant-generator trajectory.

## 原稿与复现 · Sources and reproduction

1. [称序守恒、引力质量与空间尺度 / Symmetry–order conservation, gravitational mass and spatial scale](https://github.com/beiyu252/papers/tree/aa3e8eb364126bd4de329bddc9659ed24ab9f5aa/symmetry-order) · v5.5
2. [称序守恒定律 / The Symmetry–Order Conservation Law](https://github.com/beiyu252/papers/tree/aa3e8eb364126bd4de329bddc9659ed24ab9f5aa/symmetry-order-conservation-law) · v1.1

两篇原稿的 52 个 Lean 源文件按固定版本随附，文件名见 [UPSTREAM.txt](verification/UPSTREAM.txt)。[复验说明](verification/README.md) 提供构建、内核重放、绘图和 [SHA-256](SHA256SUMS) 检查命令。另附[可选复矩阵测试](verification/matrices.py)，用条件损失和独立求解的评分核对谱公式。

The project includes 52 unchanged Lean modules from the pinned sources. See the [verification guide](verification/README.md) for the build, replay, figure and checksum commands. The [optional matrix checks](verification/matrices.py) compare the spectral formulas with conditional losses at independently optimized scores. Both editions share [layout.typ](layout.typ).
