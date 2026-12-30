# Lean 4 形式化与复验 · Formal proofs and verification

[论文 / Paper](../README.md) · [证明索引 / Proof index](PROOFS.md) · [主定理 / Master theorem](formal/Unified/MinimumOverlap.lean#L84) · [声明签名 / Signatures](SIGNATURES.txt)

[中文审校](../REVIEW.md) · [English review](../REVIEW.en.md) · [逐项对应 / Cross-reference data](review.json) · [签名查询 / Signature queries](Signatures.lean)

[Paper.lean](formal/Unified/Paper.lean) 核对 D1–D3、T1–T11。[PaperExtension.lean](formal/Unified/PaperExtension.lean) 核对 D4–D7、T12–T27。两个模块直接陈述正文中的命题并由证明库推出。[SIGNATURES.txt](SIGNATURES.txt) 开头列出这些声明，随后给出关键定义与其他定理的类型。

[Paper.lean](formal/Unified/Paper.lean) covers D1–D3 and T1–T11. [PaperExtension.lean](formal/Unified/PaperExtension.lean) covers D4–D7 and T12–T27. Both state the claims directly and derive them from the proof library. Their signatures lead the transcript, followed by key definitions and the types of all remaining indexed theorems.

| 编号 / Claims | 重点核对的前提 / Hypotheses to check | 对应源码 / Source |
|---|---|---|
| T12–T14 | 任意历史允许跳变 / Arbitrary paths may jump | [Threshold](formal/Unified/Threshold.lean) · [Sharp](formal/Unified/Sharp.lean) |
| T15–T16 | 可逐对收缩或仅逼近两个时刻 / Pairwise steps or two-time limits | [Adaptive](formal/Unified/Adaptive.lean) · [Limiting pairs](formal/Unified/LimitingPairs.lean) |
| T17–T18 | 正定解析反例与单条实线性轨道的区别 / Positive definite examples versus one linear orbit | [Independent failures](formal/Unified/Threshold.lean) · [Autonomous orbit](formal/Unified/Autonomous.lean) |
| T19–T21 | 清单先选还是历史族先固定 / Lists fixed first versus a family fixed first | [Selective variation](formal/Unified/Realize.lean) · [Exceptions](formal/Unified/Exceptions.lean) |
| T22–T24 | 至多两种谱，连通性排除切换 / At most two spectra, with connectedness excluding switches | [Two spectra](formal/Unified/TwoSpectra.lean) · [Jump](formal/Unified/Joint.lean) |
| T25–T27 | 允许混用标签与仅允许连续历史 / Mixed labels and continuous histories | [Any list](formal/Unified/AnyList.lean) · [Components](formal/Unified/Components.lean) · [Greatest relation](formal/Unified/Greatest.lean) |

新证明中 `true` 表示预测，`false` 表示熵。方向参数 `b` 对应从 `b` 到 `!b`。历史的参数类型为实数，混合比例在 $(0,1]$ 中，比例一表示原态。概率谱非负且总和为一，重复值和零值计入维数。若定理另需满秩或连续性，声明会明确列出。

In the new proofs `true` denotes prediction and `false` denotes entropy. The direction parameter `b` goes from `b` to `!b`. Time is real. Dilution fractions are in $(0,1]$, with one leaving the state unchanged. Probability vectors include repeated and zero levels. The statements specify any additional full-rank or continuity conditions.

## 1　从源码复验 · Rebuild from source

在安装 [Elan](https://github.com/leanprover/elan) 和 Git 后，从本论文目录运行以下命令。首次使用需要网络下载工具链、依赖和 mathlib 缓存。保留 [lake-manifest.json](formal/lake-manifest.json) 中固定的版本。

With [Elan](https://github.com/leanprover/elan) and Git installed, start in the paper directory. A fresh build needs network access to obtain the toolchain, dependencies and mathlib cache. Keep the pinned manifest.

```shell
cd verification/formal
lean --version
lake exe cache get
lake --wfail build
lake env lean -DwarningAsError=true --run Audit.lean
lake env lean -DwarningAsError=true ../Signatures.lean
```

缓存步骤用于减少 mathlib 的编译时间。最后一条命令输出关键定义和定理的类型。编译入口是 [Unified.lean](formal/Unified.lean)，审计入口是 [Audit.lean](formal/Audit.lean)。

The cache step reduces mathlib compilation time. The last command prints the key definitions and theorem types using [Signatures.lean](Signatures.lean). The proof library and audit have separate entry points.

| 项目 / Item | 固定版本或结果 / Version or result |
|---|---|
| Lean | [v4.24.0](formal/lean-toolchain) · 797c613eb9b6d4ec95db23e3e00af9ac6657f24b |
| mathlib | [f897ebcf72cd16f89ab4577d0c826cd14afaafc7](https://github.com/leanprover-community/mathlib4/tree/f897ebcf72cd16f89ab4577d0c826cd14afaafc7) |
| 依赖 / Dependencies | [9 pinned packages](formal/lake-manifest.json) |
| 构建 / Build | [BUILD.txt](BUILD.txt) · 3,002 jobs completed · warnings treated as errors |
| 内核重放 / Kernel replay | [REPLAY.txt](REPLAY.txt) · 140 modules · 2,422 distinct declarations |
| 指定结论 / Named results | [518 Unified theorems and 65 selected upstream results](PROOFS.md) |

本次发布检查在 Windows x86-64 上运行。构建使用新建的项目构建目录、固定提交的本地依赖副本和 mathlib 官方缓存。通过 Lake 的 `--packages` 选项指定这些本地副本，不改变所附清单。表中任务数量包括依赖，可能随缓存和平台变化。

This release was checked on Windows x86-64 using a fresh project build directory, local dependency sources extracted from the pinned revisions and the official mathlib cache. The Lake `--packages` option resolved those local copies without changing the distributed manifest. Job counts include dependencies and can vary with caches and platforms.

## 2　审计检查什么 · What replay checks

重放程序从三个项目命名空间收集声明，在仅导入外部依赖的新环境中用 Lean 内核重新检查。它拒绝项目内的公理、不安全声明和部分定义，检查重复生成的同名等式引理是否具有相同类型和证明项，再检查每个声明的传递公理依赖和 583 个指定名称是否互异且均为定理。重放记录末尾应为

The auditor collects declarations from the three project namespaces and rechecks them with Lean’s kernel in an environment containing only external dependencies. It rejects local axioms, unsafe declarations and partial definitions. Repeated generated equation lemmas must have the same type and proof term. It checks transitive axioms for every replayed declaration and requires all 583 names to be distinct theorem declarations. The expected end of the transcript is

```text
axioms #[Classical.choice, Quot.sound, propext]
PASS   modules 140   kernel declarations 2422   roots 583
```

这些是 Lean 的经典选择、商类型相容性和命题外延。项目源码没有证明占位符。该结果依赖 Lean 内核与外部库，断言的是正式陈述在给定前提下成立。具体系统是否满足物理假设，须另行核实。

The three permitted axioms are classical choice, quotient soundness and propositional extensionality. There are no proof placeholders in the project. The result relies on the Lean kernel and imported libraries. It establishes the formal propositions under their hypotheses. Applicability of the physical hypotheses to a particular system requires separate evidence.

[审校清单](review.json)中，namedTheorem 表示该名称是否另列入审计程序的定理名单。定义和其他辅助引理通过所在模块重放。重放名单的数量与正文定理编号相互独立。检索原始声明时请同时查看上下文中的类型、局部变量和前提。

In the [review map](review.json), namedTheorem indicates inclusion in the additional list of theorem names. Other helper results and definitions are checked through module replay. The list is independent of the paper's theorem numbering. The surrounding types, variables and hypotheses are part of each source declaration.

## 3　源码来源 · Source provenance

| 目录 / Directory | 模块数 / Modules | 内容 / Contents |
|---|---:|---|
| [Unified](formal/Unified/) | 87 | 统一理论证明 / Unified proofs |
| [Unified.lean](formal/Unified.lean) | 1 | 汇总导入 / Root imports |
| [SymmetryOrder](formal/SymmetryOrder/) | 36 | [第一篇原稿 / First preprint](https://github.com/beiyu252/papers/tree/aa3e8eb364126bd4de329bddc9659ed24ab9f5aa/symmetry-order/verification/formal) |
| [SymmetryOrderLaw](formal/SymmetryOrderLaw/) | 16 | [第二篇原稿 / Second preprint](https://github.com/beiyu252/papers/tree/aa3e8eb364126bd4de329bddc9659ed24ab9f5aa/symmetry-order-conservation-law/verification/formal) |

[UPSTREAM.txt](UPSTREAM.txt) 列出的 52 个源码文件与表中固定提交的 Git 对象逐一比对相同。审计程序与签名查询脚本单独运行，不计入 140 个证明模块。

The 52 files in [UPSTREAM.txt](UPSTREAM.txt) match the Git blobs of the pinned upstream commit byte for byte. The audit and signature scripts run separately from the 140 proof modules.

## 4　文稿、图和完整性 · Papers, figures and integrity

从论文根目录可执行以下两项独立检查，只需 Node.js 20 或更高版本。第一项复算四幅图、谱差与权重、三维等增益曲线、整数关系、三维重构、端点、混合公式、卡方散度以及先验和尺度积分。第二项复查 SHA-256、源码行和重放名单，并将 168 项审校记录及 107 个显示公式与两种正文逐项比对。两项检查均独立于 Lean 证明。

From the paper directory run the following independent checks with Node.js 20 or later. The first recomputes all four figures, spectral weights, the three-dimensional constant-gain arc, the integer comparisons, the cubic example, endpoints, mixture identities, chi-squared relation and both numerical integrals. The second checks the [SHA-256 manifest](../SHA256SUMS), links, source lines, replay coverage and agreement of both manuscripts with all 168 review entries and 107 displays. Neither replaces the Lean proof check.

```shell
node verification/figures.mjs --check
node verification/check.mjs
```

重新生成四张矢量图和两版 PDF 可使用以下命令。所用排版工具为 Typst 0.14.2。主要字体为 Libertinus Serif、New Computer Modern Math、Arial、Microsoft YaHei、SimSun、Corbel 和 DejaVu Sans Mono。字体版本可能影响换行和分页。若只需阅读，请直接使用随附的 PDF。

To regenerate the vector figures and both PDFs, run the following commands. The published editions use Typst 0.14.2 with Libertinus Serif, New Computer Modern Math, Arial, Microsoft YaHei, SimSun, Corbel and DejaVu Sans Mono. Font versions can affect line and page breaks. Use the included PDFs to read the published layout.

```shell
node verification/figures.mjs
typst compile --creation-timestamp 1798675200 paper.typ paper.pdf
typst compile --creation-timestamp 1798675200 paper.en.typ paper.en.pdf
```

## 5　复矩阵算例复验 · Optional matrix checks

[矩阵测试 / Matrix checks](matrices.py) 可独立运行。安装 NumPy 后，从论文目录执行下面的命令。本次复验使用 Python 3.14.3 和 NumPy 2.6.0。Lean 工程和上述 Node.js 校验都不依赖 Python。

Run this optional test from the paper directory with NumPy installed. The release was tested with Python 3.14.3 and NumPy 2.6.0. Python is independent of the Lean and Node.js checks.

```shell
python verification/matrices.py
```

脚本在 1 至 8 维生成 96 个输入，固定随机种子。它在自伴矩阵空间与二元群的不变子空间分别求解实线性方程，以条件损失复算两个最优值，再与谱公式比较。另以 192 点高斯求积检查两项先验积分，核对支撑、相对熵的链式等式、支撑正交时的无穷相对熵和式（35）的加权余项。

这次运行中，58 个输入和 27 个平均态有非平凡的核，82 对原态和平均态不对易。双精度计算将绝对值低于 10⁻¹³ 的本征值视作零，积分的绝对误差容限为 10⁻⁸，其余等式为 10⁻¹⁰。这些容限只适用于本组算例。精确命题由 Lean 另行验证。

A fixed seed generates 96 inputs in dimensions 1–8. Separate real linear systems over Hermitian matrices and over the fixed subspace of a two-element group produce optimal scores. Conditional losses evaluated at those scores are compared with the spectral formulas. The script also checks the two prior integrals by 192-point Gauss quadrature, the support condition, the relative entropy chain rule, infinite relative entropy on orthogonal supports and the weighted remainder in (35).

In the release run, 58 inputs and 27 averages had nontrivial kernels. In 82 cases the input and its average did not commute. These double-precision checks treat eigenvalues below 10⁻¹³ in magnitude as zero. The absolute tolerances are 10⁻⁸ for quadrature and 10⁻¹⁰ for the remaining identities. The tolerances apply to these examples only. See the Lean proofs for the exact statements.


## 6　守恒判据的算例 · Additional examples

[protocols.py](protocols.py) 依赖同一版本的 NumPy。它独立计算第 11–13 节中的算例，既不读入 Lean 的结果，也不参与证明。

The optional [protocol examples](protocols.py) use the same NumPy environment. They independently evaluate examples from §§11–13. Their computations are separate from the Lean proofs.

```shell
python verification/protocols.py
```

- 检查 160 组 2 至 9 维的谱，包含重复值和零值。在共同网格重算式（43）及式（50）。  
  Recompute (43) and (50) on 160 pairs in dimensions 2–9, including zeros and multiplicities.
- 从 $(4,2,1)/7$ 出发，按实际读数的雅可比矩阵解出两个方向的近似端点，再按式（57）补齐到 3、4、8、17 维。  
  Solve locally for approximate endpoints in both directions at $(4,2,1)/7$, then test padding in dimensions 3, 4, 8 and 17.
- 在四维固定比例 0.48 和 0.93，改变另一种原始读数。另检验两类标签偏移重合时，逐个改变一个指定读数。  
  In dimension four, fix fractions 0.48 and 0.93 and vary the other raw reading. Test selective variation with coincident shifts across the two types.
- 取 97 个时刻，直接用矩阵本征值核对常系数轨道、生成元、特征多项式及式（74）至（76）。  
  Use matrix eigenvalues at 97 times to check the orbit, generator, characteristic polynomial and (74)–(76).

默认绝对误差容限为 $2\times 10^{-11}$。近似端点便于复算，不可用它们的有限小数替代定理中的精确等式。定理 18 形式化的是预测守恒不能反推熵守恒的单轨道反例。熵守恒的反向结论引用第二篇原稿第 17 节定理 18，其独立解析延拓证明不在重放范围内。

The default absolute tolerance is $2\times 10^{-11}$. The decimal endpoints illustrate exact statements and should not be substituted for exact equality. The formal result for Theorem 18 is the orbit counterexample to prediction implying entropy. The reverse direction invokes Theorem 18 in §17 of the second source. Its separate analytic continuation proof is outside replay.
