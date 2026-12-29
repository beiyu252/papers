# 称序守恒定律

*The Symmetry–Order Conservation Law*

**整态谱投影、内部条件历史与孤立系统的结构信息**  
*Whole-system spectral projections, internal conditional histories and structural information in isolated systems*

预印本 1.1 · 2026-12-29 · 未经同行评议  
Preprint 1.1 · Not peer reviewed

| 正文 · Article | 排印版 · PDF | 在线阅读 · Read online | 源文件 · Source |
| --- | --- | --- | --- |
| 中文 | [paper.pdf](paper.pdf) | [目录与全文](paper.md) | [paper.typ](paper.typ) |
| English | [paper.en.pdf](paper.en.pdf) | [Contents and article](paper.en.md) | [paper.en.typ](paper.en.typ) |

两版各 119 页，章节、定理和页码一一对应。Both 119-page editions share the same section, theorem and page numbers.

[Lean 主定理](verification/formal/SymmetryOrderLaw/FullRank.lean) · [整台反例](verification/formal/SymmetryOrderLaw/Whole.lean) · [Verification guide](verification/) · [Replay](verification/REPLAY.txt) · [Exact computation](verification/exact.py) · [SHA-256](SHA256SUMS)

## 研究结论 · Findings

四项物理要求按第 1.1 节的操作含义理解。**它们不足以推出普遍守恒。** 在实际准备域上保正的自主装置可满足这些要求，含内部工作记录，并在一拍内使整台称序和增加约 0.41087 比特。该模型在所有数学输入上不保正。若额外要求每个正延迟都具有全空间正保迹延拓，则实际完整历史严格等谱。

按紧群幺正平均 $\mathcal T$ 和最大混合参照 $I_D/D$ 定义两项结构信息。$D_2$ 为以 2 为对数底的量子相对熵。对整态有

$$
I_{\rm sym}+I_{\rm ord}
=D_2(\mathcal T\rho\Vert I_D/D)+D_2(\rho\Vert\mathcal T\rho)
=\log_2 D-S_{\rm vN}(\rho).
$$

**充分条件。** 假设完整历史可微、可混合、同一整态的导数唯一。在共同支撑上，每个满秩非均匀实际输入若能达到最低谱层的重叠下界，则全部规范条件态都可以用有限混合恢复。只要求任意逼近这个下界，等谱和严格守恒依然成立。此时精确条件态可能只在闭包里。对一条有限维常系数线性方程的完整轨道，本文还证明熵恒定反过来强制等谱。

**Scope.** Under the operational definitions in Section 1.1, finite local capacity, absence of external boundary data, independent internal implementation of the specified local interventions and finite–infinite local consistency do not entail universal conservation. The autonomous example includes its clock, controllers and records. Its symmetry–order sum increases by approximately 0.41087 bits in one tick. The example is positive on its actual domain and fails positivity on the entire mathematical state space. A positive trace-preserving extension at each positive delay suffices for conservation on complete histories.

**Sufficient condition.** Assume differentiable complete histories, closure under mixing, and the same derivative at equal states. On the common support, attainment of the least overlap for every full-rank nonuniform actual input allows all canonical conditional states to be recovered by finite mixing. Arbitrary approximation suffices for isospectrality and conservation, even if the conditional states exist only in the closure. For a single complete trajectory of a finite-dimensional linear equation with constant coefficients, constant entropy already forces spectral constancy.

## 阅读路径 · Reading guide

| 问题 · Question | 中文 | English |
| --- | --- | --- |
| 谱分支与一阶统计 · Conditional histories and first derivatives | [第 2 节](paper.md#sec-02a) | [Section 2](paper.en.md#sec-02a) |
| 整台反例 · Countermodel with apparatus | [第 3 节](paper.md#sec-03a) | [Section 3](paper.en.md#sec-03a) |
| 一次延迟的误差界 · One-delay error margin | [第 3.8 节](paper.md#sec-03i) | [Section 3.8](paper.en.md#sec-03i) |
| 最低层恢复与共同哈密顿量 · Recovery and common Hamiltonian | [第 5–7 节](paper.md#sec-05a) | [Sections 5–7](paper.en.md#sec-05a) |
| 延迟读数与独立副本 · Delays and copies | [第 8–12 节](paper.md#sec-08a) | [Sections 8–12](paper.en.md#sec-08a) |
| 跳跃、局域作用、体积极限 · Jumps, local laws and volume limits | [第 13–16 节](paper.md#sec-13a) | [Sections 13–16](paper.en.md#sec-13a) |
| 熵、谱与两台相关抽样 · Entropy, spectra and correlated sampling | [第 17 节](paper.md#sec-17a) | [Section 17](paper.en.md#sec-17a) |
| 形式化范围与复现 · Formal coverage and reproduction | [第 18 节](paper.md#sec-18a) | [Section 18](paper.en.md#sec-18a) |

## 复验 · Reproduction

在本文目录内运行。The first command checks the package and computations. The last three use Lean 4.24.0 and the pinned mathlib revision.

~~~sh
python -B verification/check.py
cd verification/formal
lake exe cache get
lake build
lake env lean -DwarningAsError=true --run Audit.lean
~~~

[复验说明](verification/README.md)列出 Python、NumPy、PDF 检查工具和 Lean 依赖。内核重放覆盖主要条件定理、整台矩阵反例及一次延迟的误差界。控制器的具体接线、复分析论证、共同哈密顿量及无限系统的结论须阅读正文。

The [verification guide](verification/README.md) describes requirements, assumptions and coverage. The Lean project covers the conditional theorem, the joint matrix counterexample and the single-delay error bound. The physical wiring of the controller, analytic continuation, common Hamiltonian and infinite-system arguments rely on the mathematical text.

## 第 1.1 版 · Revision 1.1

[第 1.0 版](https://github.com/beiyu252/papers/tree/36c5b2789b4de8affb0a3f9a3434c0cc7d72fe0b/symmetry-order-conservation-law)的条件主定理和反例不变。本版把反例的矩阵验证推广到含任意有限维辅助的整台。对半拍最高谱投影，任意候选态在指定延迟后仍为正的必要条件是 $(2p-1)^2\le 41/45$。两端都可达到。延迟端概率容许两个百分点误差时，仍有 $1/300<p<299/300$。这是对该模型的约束。

The [first edition](https://github.com/beiyu252/papers/tree/36c5b2789b4de8affb0a3f9a3434c0cc7d72fe0b/symmetry-order-conservation-law) contains the same conditional theorem and counterexample. This revision checks the joint matrix obstruction with arbitrary finite auxiliaries. For the upper spectral projection at half a tick, positivity at the selected delay requires $(2p-1)^2\le 41/45$. Both endpoints are attained. Even with a probability error of two percentage points, $1/300<p<299/300$ in this model.

## 排印 · Typesetting

PDF 使用 Typst 0.15.2 排印。两种语言共用 [layout.typ](layout.typ) 及三幅 [SVG](figures/)。中文及界面字体需要 Noto Serif SC 和 Noto Sans SC，插图使用 Arial。公式和西文正文使用 Typst 随附字体。请将重编文件输出至其他文件名，以保留发布版的校验值。

Use Typst 0.15.2 with Noto Serif SC, Noto Sans SC and Arial for the figures. The mathematical and Latin body fonts are bundled with Typst. For a local rebuild, keep the published PDF files intact to preserve their checksums.

~~~sh
typst compile paper.typ local.zh.pdf
typst compile paper.en.typ local.en.pdf
~~~

本文使用单个整态的相对熵分解。[另一篇论文](https://github.com/beiyu252/papers/tree/main/symmetry-order)讨论两种制备的预测收益及其引力应用。两种操作定义应分别引用。

This article uses a relative-entropy decomposition for a single state. The [companion article](https://github.com/beiyu252/papers/tree/main/symmetry-order) studies prediction gain for a pair of preparations and its gravitational applications. The operational definitions differ.
