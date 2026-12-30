# 证明索引 · Proof index

[中文稿](../paper.md) · [English](../paper.en.md) · [复验 / Verification](README.md) · [Audit.lean](formal/Audit.lean) · [REPLAY.txt](REPLAY.txt)

正文页脚给出相关定理名。这里按节列出主要声明，再按源码列出全部 173 个审计名称。行号从 1 开始。数学推导与 Lean 证明可以使用不同的等价论证。

Each section links to its main declarations. The file index below accounts for all 173 audited names. Line numbers start at one. The mathematical exposition and Lean may use equivalent arguments in different orders.

## 核心定义 · Core definitions

| § | 对象 / Object | Lean |
|---|---|---|
| 2 | 二元制备与评分 · Binary trial | [`binaryTrial`](formal/Unified/Binary.lean#L61) |
| 3 | 残差优化 · Residual experiment | [`residuals`](formal/Unified/Residual.lean#L16) |
| 4 | 先验积分 · Prior integral | [`readPrior`](formal/Unified/Information.lean#L12) |
| 4 | 单点与连续权重 · Point and continuous weights | [`pointPrior`](formal/Unified/Information.lean#L15) · [`entropyPrior`](formal/Unified/Information.lean#L16) |
| 4 | 称序信息对与总量 · Information pair and sum | [`information`](formal/Unified/Information.lean#L34) · [`totalInfo`](formal/Unified/Information.lean#L39) |
| 4.1 | 单项增益和核 · Gain atom and kernel | [`atom`](formal/Unified/Integral.lean#L16) · [`kernel`](formal/Unified/Integral.lean#L19) |

## 分节导航 · By section

PDF 页码在两版中一致。每个定理链接直接指向 Lean 源码。

Both PDFs use the same pagination. Each theorem below links to its source line.

<a id="sec-1"></a>
### 1　问题、已有工作与主要结果 · Problem, background and main results

[中文，第 3 页](../paper.md#sec-1) · [English, p. 3](../paper.en.md#sec-1)

[`first_paper`](formal/Unified/Bridge.lean#L58) · [`second_paper`](formal/Unified/Bridge.lean#L64) · [`master_conservation`](formal/Unified/Master.lean#L64)

<a id="sec-2"></a>
### 2　二元预测实验 · The binary prediction experiment

[中文，第 4 页](../paper.md#sec-2) · [English, p. 4](../paper.en.md#sec-2)

[`standardized`](formal/Unified/Binary.lean#L14) · [`pair_risk`](formal/Unified/Binary.lean#L53) · [`binary_gain`](formal/Unified/Binary.lean#L84) · [`pair_conservation`](formal/Unified/Binary.lean#L97)

<a id="sec-2-1"></a>
### 2.1　最优读数与谱公式 · Optimal scores and the spectral formula

[中文，第 5 页](../paper.md#sec-2-1) · [English, p. 5](../paper.en.md#sec-2-1)

[`complete_square`](formal/Unified/Measurement.lean#L15) · [`measurement_optimum`](formal/Unified/Measurement.lean#L60) · [`value_bound`](formal/Unified/Twirl.lean#L82) · [`value_witness`](formal/Unified/Twirl.lean#L94) · [`first_paper`](formal/Unified/Bridge.lean#L58)

<a id="sec-3"></a>
### 3　从两个优化问题定义称与序 · Two optimizations for symmetry and order

[中文，第 6 页](../paper.md#sec-3) · [English, p. 6](../paper.en.md#sec-3)

[`compact_average`](formal/Unified/Compact.lean#L47) · [`invariant`](formal/Unified/Haar.lean#L27) · [`haar_optimum`](formal/Unified/Haar.lean#L68) · [`haar_minimax`](formal/Unified/Haar.lean#L82) · [`trial_parts`](formal/Unified/Operational.lean#L83)

<a id="sec-3-1"></a>
### 3.1　总量不变时，两项如何交换 · Redistribution at fixed total information

[中文，第 7 页](../paper.md#sec-3-1) · [English, p. 7](../paper.en.md#sec-3-1)

[`restricted_optimum`](formal/Unified/Twirl.lean#L148) · [`minimax_order`](formal/Unified/Residual.lean#L31) · [`integrated_components`](formal/Unified/Law.lean#L49)

<a id="sec-4"></a>
### 4　按先验测度统一两种定义 · One definition indexed by a prior measure

[中文，第 8 页](../paper.md#sec-4) · [English, p. 8](../paper.en.md#sec-4)

[`prediction_case`](formal/Unified/Information.lean#L42) · [`entropy_case`](formal/Unified/Information.lean#L61) · [`information_integrable`](formal/Unified/Information.lean#L79) · [`information_total`](formal/Unified/Information.lean#L95) · [`trial_parts`](formal/Unified/Operational.lean#L83) · [`operational_integrals`](formal/Unified/Operational.lean#L103)

<a id="sec-4-1"></a>
### 4.1　积分核与零本征值 · The integral kernel at the spectral boundary

[中文，第 9 页](../paper.md#sec-4-1) · [English, p. 9](../paper.en.md#sec-4-1)

[`kernel_continuous`](formal/Unified/Integral.lean#L46) · [`integrate_atom`](formal/Unified/Integral.lean#L55) · [`integrate_gain`](formal/Unified/Integral.lean#L97) · [`prior_integral`](formal/Unified/Law.lean#L21) · [`bits_deficit`](formal/Unified/Bridge.lean#L16)

<a id="sec-4-2"></a>
### 4.2　群平均后的两项相对熵 · Relative entropies after group averaging

[中文，第 10 页](../paper.md#sec-4-2) · [English, p. 10](../paper.en.md#sec-4-2)

[`matching`](formal/Unified/Haar.lean#L63) · [`averaging_identity`](formal/SymmetryOrderLaw/Twirl.lean#L33) · [`kernel_weight_zero`](formal/SymmetryOrderLaw/Twirl.lean#L60) · [`integrated_components`](formal/Unified/Law.lean#L49) · [`haar_components`](formal/Unified/Haar.lean#L93)

<a id="sec-5"></a>
### 5　有限个先验判定完整谱 · A finite test for the full spectrum

[中文，第 11 页](../paper.md#sec-5) · [English, p. 11](../paper.en.md#sec-5)

[`gain_shift`](formal/Unified/Sampling.lean#L34) · [`wr_zero`](formal/Unified/Rolle.lean#L71) · [`enough_shifts`](formal/Unified/Polynomial.lean#L94) · [`finite_test`](formal/Unified/Sampling.lean#L55) · [`finite_test_bits`](formal/Unified/Sampling.lean#L80) · [`universal_iff`](formal/Unified/Master.lean#L31)

<a id="sec-5-1"></a>
### 5.1　三维算例与线性重构 · Reconstruction in dimension three

[中文，第 12 页](../paper.md#sec-5-1) · [English, p. 12](../paper.en.md#sec-5-1)

[`log_deriv`](formal/Unified/Polynomial.lean#L58) · [`recover_shift`](formal/Unified/Sampling.lean#L45) · [`poly_roots`](formal/Unified/Polynomial.lean#L74) · [`finite_test`](formal/Unified/Sampling.lean#L55)

<a id="sec-6"></a>
### 6　有限次混合熵测量 · Finite entropy tests by mixing

[中文，第 13 页](../paper.md#sec-6) · [English, p. 13](../paper.en.md#sec-6)

[`slope_entropy`](formal/Unified/Dilution.lean#L73) · [`gain_curvature`](formal/Unified/Dilution.lean#L97) · [`rolle_anchored`](formal/Unified/Dilution.lean#L12) · [`entropy_samples`](formal/Unified/EntropySamples.lean#L11) · [`dilution`](formal/Unified/Law.lean#L30) · [`mixed_tests`](formal/Unified/Mixture.lean#L72)

<a id="sec-6-1"></a>
### 6.1　两种守恒何时可以互推 · When the two conservation laws imply each other

[中文，第 14 页](../paper.md#sec-6-1) · [English, p. 14](../paper.en.md#sec-6-1)

[`sampling_grid`](formal/Unified/Family.lean#L15) · [`white_prediction`](formal/Unified/Family.lean#L46) · [`white_entropy`](formal/Unified/Family.lean#L61) · [`white_path`](formal/Unified/Family.lean#L69) · [`convex_family_equivalence`](formal/Unified/Family.lean#L88)

<a id="sec-7"></a>
### 7　从实际准备条件推出统一守恒 · Conservation from preparation hypotheses

[中文，第 15 页](../paper.md#sec-7) · [English, p. 15](../paper.en.md#sec-7)

[`law_from_full_rank`](formal/SymmetryOrderLaw/FullRank.lean#L69) · [`unified_law`](formal/Unified/Bridge.lean#L89) · [`compact_conservation`](formal/Unified/Compact.lean#L65) · [`master_conservation`](formal/Unified/Master.lean#L64)

<a id="sec-7-1"></a>
### 7.1　从混合一致性到最低谱投影 · From mixtures to the lowest spectral projection

[中文，第 16 页](../paper.md#sec-7-1) · [English, p. 16](../paper.en.md#sec-7-1)

[`generator`](formal/SymmetryOrderLaw/Mixing.lean#L113) · [`minimum_layer`](formal/SymmetryOrderLaw/Minimum.lean#L77) · [`pairs_from_minimum`](formal/SymmetryOrderLaw/Recovery.lean#L106)

<a id="sec-7-2"></a>
### 7.2　逐层恢复与零漂移 · Recovering every layer and proving zero drift

[中文，第 17 页](../paper.md#sec-7-2) · [English, p. 17](../paper.en.md#sec-7-2)

[`all_layers`](formal/SymmetryOrderLaw/Lowest.lean#L142) · [`drift_iff_spectrum`](formal/SymmetryOrderLaw/Equivalence.lean#L91) · [`all_statistics`](formal/SymmetryOrderLaw/Moments.lean#L45) · [`drift_iff_samples`](formal/Unified/Law.lean#L79) · [`transfer_all`](formal/Unified/Master.lean#L20)

<a id="sec-8"></a>
### 8　尺度称序和的有限判据 · Finite tests for the scale family

[中文，第 18 页](../paper.md#sec-8) · [English, p. 18](../paper.en.md#sec-8)

[`scale_resolvent`](formal/Unified/Scales.lean#L9) · [`scale_test`](formal/Unified/Scales.lean#L21) · [`scales_iff_priors`](formal/Unified/Scales.lean#L62) · [`snapshot_iff`](formal/Unified/Law.lean#L69)

<a id="sec-8-1"></a>
### 8.1　从完整尺度曲线恢复熵亏损 · Recovering entropy from the scale curve

[中文，第 19 页](../paper.md#sec-8-1) · [English, p. 19](../paper.en.md#sec-8-1)

[`logMoment_integrable`](formal/Unified/ScaleIntegral.lean#L22) · [`logMoment_zero`](formal/Unified/ScaleIntegral.lean#L46) · [`scale_atom_integral`](formal/Unified/ScaleIntegral.lean#L55) · [`scale_entropy`](formal/Unified/ScaleIntegral.lean#L96) · [`scale_transform`](formal/Unified/ScaleIntegral.lean#L118) · [`scale_prior_identity`](formal/Unified/ScaleIntegral.lean#L146)

<a id="sec-9"></a>
### 9　保单位通道下的单输入判据 · One input through a unital channel

[中文，第 20 页](../paper.md#sec-9) · [English, p. 20](../paper.en.md#sec-9)

[`remainder`](formal/Unified/Strict.lean#L20) · [`strict_gain`](formal/Unified/Strict.lean#L33) · [`strict_bits`](formal/Unified/Strict.lean#L59) · [`majorization_iff`](formal/Unified/Strict.lean#L72) · [`unital_equivalence`](formal/Unified/Channels.lean#L70)

<a id="sec-9-1"></a>
### 9.1　同一通道的三态判据 · Three inputs for a single channel

[中文，第 21 页](../paper.md#sec-9-1) · [English, p. 21](../paper.en.md#sec-9-1)

[`entropy_white`](formal/Unified/Channels.lean#L82) · [`entropy_criterion`](formal/Unified/Probes.lean#L30) · [`criterion`](formal/SymmetryOrder/Prediction/ThreeStates.lean#L28) · [`three_iff`](formal/SymmetryOrder/Quantum/Exact.lean#L109) · [`three_tests`](formal/Unified/Master.lean#L86)

<a id="sec-10"></a>
### 10　三维中的两个精确反例 · Two exact counterexamples in dimension three

[中文，第 22 页](../paper.md#sec-10) · [English, p. 22](../paper.en.md#sec-10)

[`valid`](formal/Unified/Examples.lean#L18) · [`same_bits_different_gain`](formal/Unified/Examples.lean#L23) · [`same_gain_different_bits`](formal/Unified/Examples.lean#L48)

<a id="sec-11"></a>
### 11　形式化范围与复验 · Formalization and verification

[中文，第 23 页](../paper.md#sec-11) · [English, p. 23](../paper.en.md#sec-11)

[`all_formulas`](formal/Unified/Information.lean#L105) · [`universal_iff`](formal/Unified/Master.lean#L31) · [`convex_family_equivalence`](formal/Unified/Family.lean#L88) · [`master_conservation`](formal/Unified/Master.lean#L64) · [`three_tests`](formal/Unified/Master.lean#L86)

<a id="sec-12"></a>
### 12　讨论与结论 · Discussion and conclusions

[中文，第 24 页](../paper.md#sec-12) · [English, p. 24](../paper.en.md#sec-12)

[`pair_conservation`](formal/Unified/Binary.lean#L97) · [`transfer_all`](formal/Unified/Master.lean#L20) · [`mixed_tests`](formal/Unified/Mixture.lean#L72) · [`master_conservation`](formal/Unified/Master.lean#L64)

## 新增公开定理 · 155 new public theorems

### [Binary](formal/Unified/Binary.lean)

二元制备的标签、平方损失与共同幺正作用 · Binary labels, quadratic loss and common unitary action

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-standardized"></a>[`Unified.standardized`](formal/Unified/Binary.lean#L14) | [Binary.lean · L14](formal/Unified/Binary.lean#L14) |
| <a id="proof-unified-loss_expand"></a>[`Unified.loss_expand`](formal/Unified/Binary.lean#L33) | [Binary.lean · L33](formal/Unified/Binary.lean#L33) |
| <a id="proof-unified-loss_nonnegative"></a>[`Unified.loss_nonnegative`](formal/Unified/Binary.lean#L40) | [Binary.lean · L40](formal/Unified/Binary.lean#L40) |
| <a id="proof-unified-pair_risk"></a>[`Unified.pair_risk`](formal/Unified/Binary.lean#L53) | [Binary.lean · L53](formal/Unified/Binary.lean#L53) |
| <a id="proof-unified-binary_gain"></a>[`Unified.binary_gain`](formal/Unified/Binary.lean#L84) | [Binary.lean · L84](formal/Unified/Binary.lean#L84) |
| <a id="proof-unified-pair_rotate"></a>[`Unified.pair_rotate`](formal/Unified/Binary.lean#L92) | [Binary.lean · L92](formal/Unified/Binary.lean#L92) |
| <a id="proof-unified-pair_conservation"></a>[`Unified.pair_conservation`](formal/Unified/Binary.lean#L97) | [Binary.lean · L97](formal/Unified/Binary.lean#L97) |

### [Twirl](formal/Unified/Twirl.lean)

有限不变平均、幺正换基与受限最优读数 · Finite averaging and optimal invariant scores

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-diagonal_read"></a>[`Unified.diagonal_read`](formal/Unified/Twirl.lean#L17) | [Twirl.lean · L17](formal/Unified/Twirl.lean#L17) |
| <a id="proof-unified-diagonal_value"></a>[`Unified.diagonal_value`](formal/Unified/Twirl.lean#L21) | [Twirl.lean · L21](formal/Unified/Twirl.lean#L21) |
| <a id="proof-unified-rot_prod"></a>[`Unified.rot_prod`](formal/Unified/Twirl.lean#L33) | [Twirl.lean · L33](formal/Unified/Twirl.lean#L33) |
| <a id="proof-unified-rot_back"></a>[`Unified.rot_back`](formal/Unified/Twirl.lean#L39) | [Twirl.lean · L39](formal/Unified/Twirl.lean#L39) |
| <a id="proof-unified-rot_hermitian"></a>[`Unified.rot_hermitian`](formal/Unified/Twirl.lean#L46) | [Twirl.lean · L46](formal/Unified/Twirl.lean#L46) |
| <a id="proof-unified-value_rot"></a>[`Unified.value_rot`](formal/Unified/Twirl.lean#L51) | [Twirl.lean · L51](formal/Unified/Twirl.lean#L51) |
| <a id="proof-unified-diag_comm"></a>[`Unified.diag_comm`](formal/Unified/Twirl.lean#L57) | [Twirl.lean · L57](formal/Unified/Twirl.lean#L57) |
| <a id="proof-unified-spectral_comm"></a>[`Unified.spectral_comm`](formal/Unified/Twirl.lean#L68) | [Twirl.lean · L68](formal/Unified/Twirl.lean#L68) |
| <a id="proof-unified-value_bound"></a>[`Unified.value_bound`](formal/Unified/Twirl.lean#L82) | [Twirl.lean · L82](formal/Unified/Twirl.lean#L82) |
| <a id="proof-unified-value_witness"></a>[`Unified.value_witness`](formal/Unified/Twirl.lean#L94) | [Twirl.lean · L94](formal/Unified/Twirl.lean#L94) |
| <a id="proof-unified-average-matching"></a>[`Unified.Average.matching`](formal/Unified/Twirl.lean#L124) | [Twirl.lean · L124](formal/Unified/Twirl.lean#L124) |
| <a id="proof-unified-average-read"></a>[`Unified.Average.read`](formal/Unified/Twirl.lean#L128) | [Twirl.lean · L128](formal/Unified/Twirl.lean#L128) |
| <a id="proof-unified-average-same_value"></a>[`Unified.Average.same_value`](formal/Unified/Twirl.lean#L141) | [Twirl.lean · L141](formal/Unified/Twirl.lean#L141) |
| <a id="proof-unified-restricted_optimum"></a>[`Unified.restricted_optimum`](formal/Unified/Twirl.lean#L148) | [Twirl.lean · L148](formal/Unified/Twirl.lean#L148) |

### [Measurement](formal/Unified/Measurement.lean)

在本征基中配方并证明最优值 · Completing the square and attaining the optimum

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-complete_square"></a>[`Unified.complete_square`](formal/Unified/Measurement.lean#L15) | [Measurement.lean · L15](formal/Unified/Measurement.lean#L15) |
| <a id="proof-unified-diagonal_bound"></a>[`Unified.diagonal_bound`](formal/Unified/Measurement.lean#L33) | [Measurement.lean · L33](formal/Unified/Measurement.lean#L33) |
| <a id="proof-unified-experiment_le"></a>[`Unified.experiment_le`](formal/Unified/Measurement.lean#L47) | [Measurement.lean · L47](formal/Unified/Measurement.lean#L47) |
| <a id="proof-unified-measurement_optimum"></a>[`Unified.measurement_optimum`](formal/Unified/Measurement.lean#L60) | [Measurement.lean · L60](formal/Unified/Measurement.lean#L60) |

### [Integral](formal/Unified/Integral.lean)

含零谱层的积分公式及连续延拓 · Integral kernel and continuity at zero eigenvalues

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-mix_pos"></a>[`Unified.mix_pos`](formal/Unified/Integral.lean#L22) | [Integral.lean · L22](formal/Unified/Integral.lean#L22) |
| <a id="proof-unified-kernel_eq"></a>[`Unified.kernel_eq`](formal/Unified/Integral.lean#L26) | [Integral.lean · L26](formal/Unified/Integral.lean#L26) |
| <a id="proof-unified-denom_pos"></a>[`Unified.denom_pos`](formal/Unified/Integral.lean#L38) | [Integral.lean · L38](formal/Unified/Integral.lean#L38) |
| <a id="proof-unified-kernel_continuous"></a>[`Unified.kernel_continuous`](formal/Unified/Integral.lean#L46) | [Integral.lean · L46](formal/Unified/Integral.lean#L46) |
| <a id="proof-unified-integrate_atom"></a>[`Unified.integrate_atom`](formal/Unified/Integral.lean#L55) | [Integral.lean · L55](formal/Unified/Integral.lean#L55) |
| <a id="proof-unified-weight_pos"></a>[`Unified.weight_pos`](formal/Unified/Integral.lean#L83) | [Integral.lean · L83](formal/Unified/Integral.lean#L83) |
| <a id="proof-unified-density_eq"></a>[`Unified.density_eq`](formal/Unified/Integral.lean#L87) | [Integral.lean · L87](formal/Unified/Integral.lean#L87) |
| <a id="proof-unified-integrable_density"></a>[`Unified.integrable_density`](formal/Unified/Integral.lean#L91) | [Integral.lean · L91](formal/Unified/Integral.lean#L91) |
| <a id="proof-unified-integrate_gain"></a>[`Unified.integrate_gain`](formal/Unified/Integral.lean#L97) | [Integral.lean · L97](formal/Unified/Integral.lean#L97) |

### [Residual](formal/Unified/Residual.lean)

剩余增益的最小最大优化与非负性 · Minimax residual gain and positivity

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-best_increment"></a>[`Unified.best_increment`](formal/Unified/Residual.lean#L20) | [Residual.lean · L20](formal/Unified/Residual.lean#L20) |
| <a id="proof-unified-minimax_order"></a>[`Unified.minimax_order`](formal/Unified/Residual.lean#L31) | [Residual.lean · L31](formal/Unified/Residual.lean#L31) |
| <a id="proof-unified-gain_nonneg"></a>[`Unified.gain_nonneg`](formal/Unified/Residual.lean#L42) | [Residual.lean · L42](formal/Unified/Residual.lean#L42) |
| <a id="proof-unified-integral_nonnegative"></a>[`Unified.integral_nonnegative`](formal/Unified/Residual.lean#L47) | [Residual.lean · L47](formal/Unified/Residual.lean#L47) |
| <a id="proof-unified-components_nonnegative"></a>[`Unified.components_nonnegative`](formal/Unified/Residual.lean#L53) | [Residual.lean · L53](formal/Unified/Residual.lean#L53) |

### [Haar](formal/Unified/Haar.lean)

弱迹积分、左不变性和两项信息 · Weak trace integrals and left invariance

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-trace_rotation"></a>[`Unified.trace_rotation`](formal/Unified/Haar.lean#L23) | [Haar.lean · L23](formal/Unified/Haar.lean#L23) |
| <a id="proof-unified-weakaverage-invariant"></a>[`Unified.WeakAverage.invariant`](formal/Unified/Haar.lean#L27) | [Haar.lean · L27](formal/Unified/Haar.lean#L27) |
| <a id="proof-unified-weakaverage-pair"></a>[`Unified.WeakAverage.pair`](formal/Unified/Haar.lean#L46) | [Haar.lean · L46](formal/Unified/Haar.lean#L46) |
| <a id="proof-unified-weakaverage-same_value"></a>[`Unified.WeakAverage.same_value`](formal/Unified/Haar.lean#L54) | [Haar.lean · L54](formal/Unified/Haar.lean#L54) |
| <a id="proof-unified-weakaverage-matching"></a>[`Unified.WeakAverage.matching`](formal/Unified/Haar.lean#L63) | [Haar.lean · L63](formal/Unified/Haar.lean#L63) |
| <a id="proof-unified-haar_optimum"></a>[`Unified.haar_optimum`](formal/Unified/Haar.lean#L68) | [Haar.lean · L68](formal/Unified/Haar.lean#L68) |
| <a id="proof-unified-haar_minimax"></a>[`Unified.haar_minimax`](formal/Unified/Haar.lean#L82) | [Haar.lean · L82](formal/Unified/Haar.lean#L82) |
| <a id="proof-unified-haar_components"></a>[`Unified.haar_components`](formal/Unified/Haar.lean#L93) | [Haar.lean · L93](formal/Unified/Haar.lean#L93) |
| <a id="proof-unified-haar_nonnegative"></a>[`Unified.haar_nonnegative`](formal/Unified/Haar.lean#L112) | [Haar.lean · L112](formal/Unified/Haar.lean#L112) |
| <a id="proof-unified-haar_conservation"></a>[`Unified.haar_conservation`](formal/Unified/Haar.lean#L121) | [Haar.lean · L121](formal/Unified/Haar.lean#L121) |

### [Compact](formal/Unified/Compact.lean)

构造紧群 Haar 概率测度与平均态 · Existence of the compact group average

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-states_convex"></a>[`Unified.states_convex`](formal/Unified/Compact.lean#L16) | [Compact.lean · L16](formal/Unified/Compact.lean#L16) |
| <a id="proof-unified-compact_average"></a>[`Unified.compact_average`](formal/Unified/Compact.lean#L47) | [Compact.lean · L47](formal/Unified/Compact.lean#L47) |
| <a id="proof-unified-compact_conservation"></a>[`Unified.compact_conservation`](formal/Unified/Compact.lean#L65) | [Compact.lean · L65](formal/Unified/Compact.lean#L65) |

### [Bridge](formal/Unified/Bridge.lean)

对应原始统计量、相对熵与最低层条件 · Original statistics, relative entropy and minimum overlap

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-bits_deficit"></a>[`Unified.bits_deficit`](formal/Unified/Bridge.lean#L16) | [Bridge.lean · L16](formal/Unified/Bridge.lean#L16) |
| <a id="proof-unified-split_sum"></a>[`Unified.split_sum`](formal/Unified/Bridge.lean#L26) | [Bridge.lean · L26](formal/Unified/Bridge.lean#L26) |
| <a id="proof-unified-split_transport"></a>[`Unified.split_transport`](formal/Unified/Bridge.lean#L31) | [Bridge.lean · L31](formal/Unified/Bridge.lean#L31) |
| <a id="proof-unified-half_atom"></a>[`Unified.half_atom`](formal/Unified/Bridge.lean#L38) | [Bridge.lean · L38](formal/Unified/Bridge.lean#L38) |
| <a id="proof-unified-spectral_witness"></a>[`Unified.spectral_witness`](formal/Unified/Bridge.lean#L46) | [Bridge.lean · L46](formal/Unified/Bridge.lean#L46) |
| <a id="proof-unified-first_paper"></a>[`Unified.first_paper`](formal/Unified/Bridge.lean#L58) | [Bridge.lean · L58](formal/Unified/Bridge.lean#L58) |
| <a id="proof-unified-second_paper"></a>[`Unified.second_paper`](formal/Unified/Bridge.lean#L64) | [Bridge.lean · L64](formal/Unified/Bridge.lean#L64) |
| <a id="proof-unified-components"></a>[`Unified.components`](formal/Unified/Bridge.lean#L72) | [Bridge.lean · L72](formal/Unified/Bridge.lean#L72) |
| <a id="proof-unified-unified_law"></a>[`Unified.unified_law`](formal/Unified/Bridge.lean#L89) | [Bridge.lean · L89](formal/Unified/Bridge.lean#L89) |

### [Law](formal/Unified/Law.lean)

先验积分、稀释公式和微分判据 · Prior integral, mixing and differential tests

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-integral_open"></a>[`Unified.integral_open`](formal/Unified/Law.lean#L12) | [Law.lean · L12](formal/Unified/Law.lean#L12) |
| <a id="proof-unified-prior_integral"></a>[`Unified.prior_integral`](formal/Unified/Law.lean#L21) | [Law.lean · L21](formal/Unified/Law.lean#L21) |
| <a id="proof-unified-dilution"></a>[`Unified.dilution`](formal/Unified/Law.lean#L30) | [Law.lean · L30](formal/Unified/Law.lean#L30) |
| <a id="proof-unified-integrated_components"></a>[`Unified.integrated_components`](formal/Unified/Law.lean#L49) | [Law.lean · L49](formal/Unified/Law.lean#L49) |
| <a id="proof-unified-snapshot_iff"></a>[`Unified.snapshot_iff`](formal/Unified/Law.lean#L69) | [Law.lean · L69](formal/Unified/Law.lean#L69) |
| <a id="proof-unified-drift_iff_samples"></a>[`Unified.drift_iff_samples`](formal/Unified/Law.lean#L79) | [Law.lean · L79](formal/Unified/Law.lean#L79) |

### [Operational](formal/Unified/Operational.lean)

直接接入第一篇原稿的 Trial 的两个优化量 · Both optimizations in the original Trial formalism

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-white_state"></a>[`Unified.white_state`](formal/Unified/Operational.lean#L16) | [Operational.lean · L16](formal/Unified/Operational.lean#L16) |
| <a id="proof-unified-white_reading"></a>[`Unified.white_reading`](formal/Unified/Operational.lean#L22) | [Operational.lean · L22](formal/Unified/Operational.lean#L22) |
| <a id="proof-unified-trial_value"></a>[`Unified.trial_value`](formal/Unified/Operational.lean#L33) | [Operational.lean · L33](formal/Unified/Operational.lean#L33) |
| <a id="proof-unified-trial_total"></a>[`Unified.trial_total`](formal/Unified/Operational.lean#L38) | [Operational.lean · L38](formal/Unified/Operational.lean#L38) |
| <a id="proof-unified-trial_half"></a>[`Unified.trial_half`](formal/Unified/Operational.lean#L57) | [Operational.lean · L57](formal/Unified/Operational.lean#L57) |
| <a id="proof-unified-trial_parts"></a>[`Unified.trial_parts`](formal/Unified/Operational.lean#L83) | [Operational.lean · L83](formal/Unified/Operational.lean#L83) |
| <a id="proof-unified-operational_integrals"></a>[`Unified.operational_integrals`](formal/Unified/Operational.lean#L103) | [Operational.lean · L103](formal/Unified/Operational.lean#L103) |

### [Information](formal/Unified/Information.lean)

测度统一定义、两个原始特例和可积性 · The measure-indexed pair, special cases and integrability

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-read_point"></a>[`Unified.read_point`](formal/Unified/Information.lean#L18) | [Information.lean · L18](formal/Unified/Information.lean#L18) |
| <a id="proof-unified-read_entropy"></a>[`Unified.read_entropy`](formal/Unified/Information.lean#L24) | [Information.lean · L24](formal/Unified/Information.lean#L24) |
| <a id="proof-unified-prediction_case"></a>[`Unified.prediction_case`](formal/Unified/Information.lean#L42) | [Information.lean · L42](formal/Unified/Information.lean#L42) |
| <a id="proof-unified-information_nonnegative"></a>[`Unified.information_nonnegative`](formal/Unified/Information.lean#L49) | [Information.lean · L49](formal/Unified/Information.lean#L49) |
| <a id="proof-unified-entropy_case"></a>[`Unified.entropy_case`](formal/Unified/Information.lean#L61) | [Information.lean · L61](formal/Unified/Information.lean#L61) |
| <a id="proof-unified-density_integrable"></a>[`Unified.density_integrable`](formal/Unified/Information.lean#L71) | [Information.lean · L71](formal/Unified/Information.lean#L71) |
| <a id="proof-unified-information_integrable"></a>[`Unified.information_integrable`](formal/Unified/Information.lean#L79) | [Information.lean · L79](formal/Unified/Information.lean#L79) |
| <a id="proof-unified-information_total"></a>[`Unified.information_total`](formal/Unified/Information.lean#L95) | [Information.lean · L95](formal/Unified/Information.lean#L95) |
| <a id="proof-unified-all_formulas"></a>[`Unified.all_formulas`](formal/Unified/Information.lean#L105) | [Information.lean · L105](formal/Unified/Information.lean#L105) |

### [Master](formal/Unified/Master.lean)

统一守恒定理、等谱逆命题及三态判据 · Conservation, the spectral converse and three inputs

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-transfer_all"></a>[`Unified.transfer_all`](formal/Unified/Master.lean#L20) | [Master.lean · L20](formal/Unified/Master.lean#L20) |
| <a id="proof-unified-universal_iff"></a>[`Unified.universal_iff`](formal/Unified/Master.lean#L31) | [Master.lean · L31](formal/Unified/Master.lean#L31) |
| <a id="proof-unified-master_conservation"></a>[`Unified.master_conservation`](formal/Unified/Master.lean#L64) | [Master.lean · L64](formal/Unified/Master.lean#L64) |
| <a id="proof-unified-three_tests"></a>[`Unified.three_tests`](formal/Unified/Master.lean#L86) | [Master.lean · L86](formal/Unified/Master.lean#L86) |

### [Rolle](formal/Unified/Rolle.lean)

罗尔定理与多项式正轴零点界 · Rolle’s theorem and a positive-root bound

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-sampling-between"></a>[`Unified.Sampling.between`](formal/Unified/Rolle.lean#L13) | [Rolle.lean · L13](formal/Unified/Rolle.lean#L13) |
| <a id="proof-unified-sampling-positive_eval"></a>[`Unified.Sampling.positive_eval`](formal/Unified/Rolle.lean#L51) | [Rolle.lean · L51](formal/Unified/Rolle.lean#L51) |
| <a id="proof-unified-sampling-step_deriv"></a>[`Unified.Sampling.step_deriv`](formal/Unified/Rolle.lean#L58) | [Rolle.lean · L58](formal/Unified/Rolle.lean#L58) |
| <a id="proof-unified-sampling-wr_zero"></a>[`Unified.Sampling.wr_zero`](formal/Unified/Rolle.lean#L71) | [Rolle.lean · L71](formal/Unified/Rolle.lean#L71) |

### [Polynomial](formal/Unified/Polynomial.lean)

多项式系数、预解式与根的重数 · Coefficients, resolvents and root multiplicities

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-sampling-poly_insert"></a>[`Unified.Sampling.poly_insert`](formal/Unified/Polynomial.lean#L14) | [Polynomial.lean · L14](formal/Unified/Polynomial.lean#L14) |
| <a id="proof-unified-sampling-coeffs"></a>[`Unified.Sampling.coeffs`](formal/Unified/Polynomial.lean#L18) | [Polynomial.lean · L18](formal/Unified/Polynomial.lean#L18) |
| <a id="proof-unified-sampling-coeff_nonneg"></a>[`Unified.Sampling.coeff_nonneg`](formal/Unified/Polynomial.lean#L46) | [Polynomial.lean · L46](formal/Unified/Polynomial.lean#L46) |
| <a id="proof-unified-sampling-log_deriv"></a>[`Unified.Sampling.log_deriv`](formal/Unified/Polynomial.lean#L58) | [Polynomial.lean · L58](formal/Unified/Polynomial.lean#L58) |
| <a id="proof-unified-sampling-poly_roots"></a>[`Unified.Sampling.poly_roots`](formal/Unified/Polynomial.lean#L74) | [Polynomial.lean · L74](formal/Unified/Polynomial.lean#L74) |
| <a id="proof-unified-sampling-roots_card"></a>[`Unified.Sampling.roots_card`](formal/Unified/Polynomial.lean#L85) | [Polynomial.lean · L85](formal/Unified/Polynomial.lean#L85) |
| <a id="proof-unified-sampling-enough_shifts"></a>[`Unified.Sampling.enough_shifts`](formal/Unified/Polynomial.lean#L94) | [Polynomial.lean · L94](formal/Unified/Polynomial.lean#L94) |

### [Sampling](formal/Unified/Sampling.lean)

有限先验的充分必要条件 · A finite set of priors

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-shift_pos"></a>[`Unified.shift_pos`](formal/Unified/Sampling.lean#L11) | [Sampling.lean · L11](formal/Unified/Sampling.lean#L11) |
| <a id="proof-unified-shift_inj"></a>[`Unified.shift_inj`](formal/Unified/Sampling.lean#L14) | [Sampling.lean · L14](formal/Unified/Sampling.lean#L14) |
| <a id="proof-unified-atom_shift"></a>[`Unified.atom_shift`](formal/Unified/Sampling.lean#L21) | [Sampling.lean · L21](formal/Unified/Sampling.lean#L21) |
| <a id="proof-unified-gain_shift"></a>[`Unified.gain_shift`](formal/Unified/Sampling.lean#L34) | [Sampling.lean · L34](formal/Unified/Sampling.lean#L34) |
| <a id="proof-unified-recover_shift"></a>[`Unified.recover_shift`](formal/Unified/Sampling.lean#L45) | [Sampling.lean · L45](formal/Unified/Sampling.lean#L45) |
| <a id="proof-unified-finite_test"></a>[`Unified.finite_test`](formal/Unified/Sampling.lean#L55) | [Sampling.lean · L55](formal/Unified/Sampling.lean#L55) |
| <a id="proof-unified-finite_test_bits"></a>[`Unified.finite_test_bits`](formal/Unified/Sampling.lean#L80) | [Sampling.lean · L80](formal/Unified/Sampling.lean#L80) |

### [Dilution](formal/Unified/Dilution.lean)

混合熵曲率与带端点的罗尔定理 · Entropy curvature and endpoints

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-rolle_anchored"></a>[`Unified.rolle_anchored`](formal/Unified/Dilution.lean#L12) | [Dilution.lean · L12](formal/Unified/Dilution.lean#L12) |
| <a id="proof-unified-along_continuous"></a>[`Unified.along_continuous`](formal/Unified/Dilution.lean#L56) | [Dilution.lean · L56](formal/Unified/Dilution.lean#L56) |
| <a id="proof-unified-dilute_positive"></a>[`Unified.dilute_positive`](formal/Unified/Dilution.lean#L61) | [Dilution.lean · L61](formal/Unified/Dilution.lean#L61) |
| <a id="proof-unified-dilute_deriv"></a>[`Unified.dilute_deriv`](formal/Unified/Dilution.lean#L67) | [Dilution.lean · L67](formal/Unified/Dilution.lean#L67) |
| <a id="proof-unified-slope_entropy"></a>[`Unified.slope_entropy`](formal/Unified/Dilution.lean#L73) | [Dilution.lean · L73](formal/Unified/Dilution.lean#L73) |
| <a id="proof-unified-curvature_entropy"></a>[`Unified.curvature_entropy`](formal/Unified/Dilution.lean#L85) | [Dilution.lean · L85](formal/Unified/Dilution.lean#L85) |
| <a id="proof-unified-gain_curvature"></a>[`Unified.gain_curvature`](formal/Unified/Dilution.lean#L97) | [Dilution.lean · L97](formal/Unified/Dilution.lean#L97) |
| <a id="proof-unified-slope_zero"></a>[`Unified.slope_zero`](formal/Unified/Dilution.lean#L105) | [Dilution.lean · L105](formal/Unified/Dilution.lean#L105) |

### [EntropySamples](formal/Unified/EntropySamples.lean)

有限混合比例下两套测试的等价性 · Equivalence of finite mixture tests

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-entropy_samples"></a>[`Unified.entropy_samples`](formal/Unified/EntropySamples.lean#L11) | [EntropySamples.lean · L11](formal/Unified/EntropySamples.lean#L11) |
| <a id="proof-unified-equal_prior_samples"></a>[`Unified.equal_prior_samples`](formal/Unified/EntropySamples.lean#L52) | [EntropySamples.lean · L52](formal/Unified/EntropySamples.lean#L52) |
| <a id="proof-unified-diluted_equivalence"></a>[`Unified.diluted_equivalence`](formal/Unified/EntropySamples.lean#L83) | [EntropySamples.lean · L83](formal/Unified/EntropySamples.lean#L83) |

### [Mixture](formal/Unified/Mixture.lean)

把概率谱测试落实到物理密度矩阵 · Realization of mixtures by physical density matrices

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-blend_state"></a>[`Unified.blend_state`](formal/Unified/Mixture.lean#L17) | [Mixture.lean · L17](formal/Unified/Mixture.lean#L17) |
| <a id="proof-unified-blend_spectrum"></a>[`Unified.blend_spectrum`](formal/Unified/Mixture.lean#L20) | [Mixture.lean · L20](formal/Unified/Mixture.lean#L20) |
| <a id="proof-unified-spectrum_deficit"></a>[`Unified.spectrum_deficit`](formal/Unified/Mixture.lean#L49) | [Mixture.lean · L49](formal/Unified/Mixture.lean#L49) |
| <a id="proof-unified-mixed_readouts"></a>[`Unified.mixed_readouts`](formal/Unified/Mixture.lean#L64) | [Mixture.lean · L64](formal/Unified/Mixture.lean#L64) |
| <a id="proof-unified-mixed_tests"></a>[`Unified.mixed_tests`](formal/Unified/Mixture.lean#L72) | [Mixture.lean · L72](formal/Unified/Mixture.lean#L72) |

### [Family](formal/Unified/Family.lean)

混合封闭并达到最大混合态的历史族 · Convex families reaching the maximally mixed state

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-sampling_grid"></a>[`Unified.sampling_grid`](formal/Unified/Family.lean#L15) | [Family.lean · L15](formal/Unified/Family.lean#L15) |
| <a id="proof-unified-uniform_state"></a>[`Unified.uniform_state`](formal/Unified/Family.lean#L34) | [Family.lean · L34](formal/Unified/Family.lean#L34) |
| <a id="proof-unified-white_prediction"></a>[`Unified.white_prediction`](formal/Unified/Family.lean#L46) | [Family.lean · L46](formal/Unified/Family.lean#L46) |
| <a id="proof-unified-white_entropy"></a>[`Unified.white_entropy`](formal/Unified/Family.lean#L61) | [Family.lean · L61](formal/Unified/Family.lean#L61) |
| <a id="proof-unified-white_path"></a>[`Unified.white_path`](formal/Unified/Family.lean#L69) | [Family.lean · L69](formal/Unified/Family.lean#L69) |
| <a id="proof-unified-convex_family_equivalence"></a>[`Unified.convex_family_equivalence`](formal/Unified/Family.lean#L88) | [Family.lean · L88](formal/Unified/Family.lean#L88) |

### [Scales](formal/Unified/Scales.lean)

纯度和有限尺度与等谱的关系 · Purity, positive scales and spectra

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-scale_resolvent"></a>[`Unified.scale_resolvent`](formal/Unified/Scales.lean#L9) | [Scales.lean · L9](formal/Unified/Scales.lean#L9) |
| <a id="proof-unified-scale_test"></a>[`Unified.scale_test`](formal/Unified/Scales.lean#L21) | [Scales.lean · L21](formal/Unified/Scales.lean#L21) |
| <a id="proof-unified-scales_iff_priors"></a>[`Unified.scales_iff_priors`](formal/Unified/Scales.lean#L62) | [Scales.lean · L62](formal/Unified/Scales.lean#L62) |

### [ScaleIntegral](formal/Unified/ScaleIntegral.lean)

对数矩消去和第一篇原稿的尺度曲线的直接积分 · Logarithmic moments and the scale integral

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-inverse_moment"></a>[`Unified.inverse_moment`](formal/Unified/ScaleIntegral.lean#L12) | [ScaleIntegral.lean · L12](formal/Unified/ScaleIntegral.lean#L12) |
| <a id="proof-unified-logmoment_integrable"></a>[`Unified.logMoment_integrable`](formal/Unified/ScaleIntegral.lean#L22) | [ScaleIntegral.lean · L22](formal/Unified/ScaleIntegral.lean#L22) |
| <a id="proof-unified-logmoment_zero"></a>[`Unified.logMoment_zero`](formal/Unified/ScaleIntegral.lean#L46) | [ScaleIntegral.lean · L46](formal/Unified/ScaleIntegral.lean#L46) |
| <a id="proof-unified-scale_atom_integral"></a>[`Unified.scale_atom_integral`](formal/Unified/ScaleIntegral.lean#L55) | [ScaleIntegral.lean · L55](formal/Unified/ScaleIntegral.lean#L55) |
| <a id="proof-unified-scale_log_sum"></a>[`Unified.scale_log_sum`](formal/Unified/ScaleIntegral.lean#L84) | [ScaleIntegral.lean · L84](formal/Unified/ScaleIntegral.lean#L84) |
| <a id="proof-unified-scale_entropy"></a>[`Unified.scale_entropy`](formal/Unified/ScaleIntegral.lean#L96) | [ScaleIntegral.lean · L96](formal/Unified/ScaleIntegral.lean#L96) |
| <a id="proof-unified-scale_transform"></a>[`Unified.scale_transform`](formal/Unified/ScaleIntegral.lean#L118) | [ScaleIntegral.lean · L118](formal/Unified/ScaleIntegral.lean#L118) |
| <a id="proof-unified-scale_prior_identity"></a>[`Unified.scale_prior_identity`](formal/Unified/ScaleIntegral.lean#L146) | [ScaleIntegral.lean · L146](formal/Unified/ScaleIntegral.lean#L146) |

### [Strict](formal/Unified/Strict.lean)

双随机混合下严格性 · Strict loss under doubly stochastic mixing

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-slope_le"></a>[`Unified.slope_le`](formal/Unified/Strict.lean#L12) | [Strict.lean · L12](formal/Unified/Strict.lean#L12) |
| <a id="proof-unified-remainder"></a>[`Unified.remainder`](formal/Unified/Strict.lean#L20) | [Strict.lean · L20](formal/Unified/Strict.lean#L20) |
| <a id="proof-unified-strict_gain"></a>[`Unified.strict_gain`](formal/Unified/Strict.lean#L33) | [Strict.lean · L33](formal/Unified/Strict.lean#L33) |
| <a id="proof-unified-strict_bits"></a>[`Unified.strict_bits`](formal/Unified/Strict.lean#L59) | [Strict.lean · L59](formal/Unified/Strict.lean#L59) |
| <a id="proof-unified-majorization_iff"></a>[`Unified.majorization_iff`](formal/Unified/Strict.lean#L72) | [Strict.lean · L72](formal/Unified/Strict.lean#L72) |

### [Channels](formal/Unified/Channels.lean)

保单位通道的判据和最大混合态的刚性 · Unital channels and the unique zero

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-perm_bits"></a>[`Unified.perm_bits`](formal/Unified/Channels.lean#L23) | [Channels.lean · L23](formal/Unified/Channels.lean#L23) |
| <a id="proof-unified-perm_gain"></a>[`Unified.perm_gain`](formal/Unified/Channels.lean#L29) | [Channels.lean · L29](formal/Unified/Channels.lean#L29) |
| <a id="proof-unified-gain_stat"></a>[`Unified.gain_stat`](formal/Unified/Channels.lean#L33) | [Channels.lean · L33](formal/Unified/Channels.lean#L33) |
| <a id="proof-unified-bits_zero_uniform"></a>[`Unified.bits_zero_uniform`](formal/Unified/Channels.lean#L39) | [Channels.lean · L39](formal/Unified/Channels.lean#L39) |
| <a id="proof-unified-uniform_bits"></a>[`Unified.uniform_bits`](formal/Unified/Channels.lean#L59) | [Channels.lean · L59](formal/Unified/Channels.lean#L59) |
| <a id="proof-unified-unital_equivalence"></a>[`Unified.unital_equivalence`](formal/Unified/Channels.lean#L70) | [Channels.lean · L70](formal/Unified/Channels.lean#L70) |
| <a id="proof-unified-entropy_white"></a>[`Unified.entropy_white`](formal/Unified/Channels.lean#L82) | [Channels.lean · L82](formal/Unified/Channels.lean#L82) |

### [Probes](formal/Unified/Probes.lean)

同一通道上熵与预测的三态判据 · Entropy and gain on three inputs for one channel

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-unchanged_iff_entropy"></a>[`Unified.unchanged_iff_entropy`](formal/Unified/Probes.lean#L12) | [Probes.lean · L12](formal/Unified/Probes.lean#L12) |
| <a id="proof-unified-entropy_criterion"></a>[`Unified.entropy_criterion`](formal/Unified/Probes.lean#L30) | [Probes.lean · L30](formal/Unified/Probes.lean#L30) |

### [Examples](formal/Unified/Examples.lean)

三维反例，两个方向均由精确算术证明 · Two exact three-dimensional counterexamples

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-examples-valid"></a>[`Unified.Examples.valid`](formal/Unified/Examples.lean#L18) | [Examples.lean · L18](formal/Unified/Examples.lean#L18) |
| <a id="proof-unified-examples-same_bits_different_gain"></a>[`Unified.Examples.same_bits_different_gain`](formal/Unified/Examples.lean#L23) | [Examples.lean · L23](formal/Unified/Examples.lean#L23) |
| <a id="proof-unified-examples-same_gain_different_bits"></a>[`Unified.Examples.same_gain_different_bits`](formal/Unified/Examples.lean#L48) | [Examples.lean · L48](formal/Unified/Examples.lean#L48) |

## 两篇原稿的结论 · 18 selected upstream results

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-symmetryorder-prediction-trial-decompose"></a>[`SymmetryOrder.Prediction.Trial.decompose`](formal/SymmetryOrder/Prediction/Risk.lean#L113) | [Risk.lean · L113](formal/SymmetryOrder/Prediction/Risk.lean#L113) |
| <a id="proof-symmetryorder-prediction-trial-unit"></a>[`SymmetryOrder.Prediction.Trial.unit`](formal/SymmetryOrder/Prediction/Risk.lean#L115) | [Risk.lean · L115](formal/SymmetryOrder/Prediction/Risk.lean#L115) |
| <a id="proof-symmetryorder-prediction-state-quantum"></a>[`SymmetryOrder.Prediction.State.quantum`](formal/SymmetryOrder/Prediction/States.lean#L121) | [States.lean · L121](formal/SymmetryOrder/Prediction/States.lean#L121) |
| <a id="proof-symmetryorder-prediction-matrixstates-criterion"></a>[`SymmetryOrder.Prediction.MatrixStates.criterion`](formal/SymmetryOrder/Prediction/ThreeStates.lean#L28) | [ThreeStates.lean · L28](formal/SymmetryOrder/Prediction/ThreeStates.lean#L28) |
| <a id="proof-symmetryorder-prediction-matrixstates-physical_readings"></a>[`SymmetryOrder.Prediction.MatrixStates.physical_readings`](formal/SymmetryOrder/Prediction/ThreeStates.lean#L49) | [ThreeStates.lean · L49](formal/SymmetryOrder/Prediction/ThreeStates.lean#L49) |
| <a id="proof-symmetryorder-kraus-three_iff"></a>[`SymmetryOrder.Kraus.three_iff`](formal/SymmetryOrder/Quantum/Exact.lean#L109) | [Exact.lean · L109](formal/SymmetryOrder/Quantum/Exact.lean#L109) |
| <a id="proof-symmetryorderlaw-isospectral"></a>[`SymmetryOrderLaw.isospectral`](formal/SymmetryOrderLaw/Conservation.lean#L84) | [Conservation.lean · L84](formal/SymmetryOrderLaw/Conservation.lean#L84) |
| <a id="proof-symmetryorderlaw-drift_iff_spectrum"></a>[`SymmetryOrderLaw.drift_iff_spectrum`](formal/SymmetryOrderLaw/Equivalence.lean#L91) | [Equivalence.lean · L91](formal/SymmetryOrderLaw/Equivalence.lean#L91) |
| <a id="proof-symmetryorderlaw-law_from_full_rank"></a>[`SymmetryOrderLaw.law_from_full_rank`](formal/SymmetryOrderLaw/FullRank.lean#L69) | [FullRank.lean · L69](formal/SymmetryOrderLaw/FullRank.lean#L69) |
| <a id="proof-symmetryorderlaw-law_from_histories"></a>[`SymmetryOrderLaw.law_from_histories`](formal/SymmetryOrderLaw/Histories.lean#L69) | [Histories.lean · L69](formal/SymmetryOrderLaw/Histories.lean#L69) |
| <a id="proof-symmetryorderlaw-all_layers"></a>[`SymmetryOrderLaw.all_layers`](formal/SymmetryOrderLaw/Lowest.lean#L142) | [Lowest.lean · L142](formal/SymmetryOrderLaw/Lowest.lean#L142) |
| <a id="proof-symmetryorderlaw-minimum_layer"></a>[`SymmetryOrderLaw.minimum_layer`](formal/SymmetryOrderLaw/Minimum.lean#L77) | [Minimum.lean · L77](formal/SymmetryOrderLaw/Minimum.lean#L77) |
| <a id="proof-symmetryorderlaw-historydata-generator"></a>[`SymmetryOrderLaw.HistoryData.generator`](formal/SymmetryOrderLaw/Mixing.lean#L113) | [Mixing.lean · L113](formal/SymmetryOrderLaw/Mixing.lean#L113) |
| <a id="proof-symmetryorderlaw-all_statistics"></a>[`SymmetryOrderLaw.all_statistics`](formal/SymmetryOrderLaw/Moments.lean#L45) | [Moments.lean · L45](formal/SymmetryOrderLaw/Moments.lean#L45) |
| <a id="proof-symmetryorderlaw-pairs_from_minimum"></a>[`SymmetryOrderLaw.pairs_from_minimum`](formal/SymmetryOrderLaw/Recovery.lean#L106) | [Recovery.lean · L106](formal/SymmetryOrderLaw/Recovery.lean#L106) |
| <a id="proof-symmetryorderlaw-averaging_identity"></a>[`SymmetryOrderLaw.averaging_identity`](formal/SymmetryOrderLaw/Twirl.lean#L33) | [Twirl.lean · L33](formal/SymmetryOrderLaw/Twirl.lean#L33) |
| <a id="proof-symmetryorderlaw-kernel_weight_zero"></a>[`SymmetryOrderLaw.kernel_weight_zero`](formal/SymmetryOrderLaw/Twirl.lean#L60) | [Twirl.lean · L60](formal/SymmetryOrderLaw/Twirl.lean#L60) |
| <a id="proof-symmetryorderlaw-twirl_sum"></a>[`SymmetryOrderLaw.twirl_sum`](formal/SymmetryOrderLaw/Twirl.lean#L103) | [Twirl.lean · L103](formal/SymmetryOrderLaw/Twirl.lean#L103) |
