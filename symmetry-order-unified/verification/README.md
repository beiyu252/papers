# Lean 4 形式化与复验 · Formal proofs and verification

[论文 / Paper](../README.md) · [证明索引 / Proof index](PROOFS.md) · [主定理 / Master theorem](formal/Unified/MinimumOverlap.lean#L84) · [声明签名 / Signatures](SIGNATURES.txt)

[中文审校](../REVIEW.md) · [English review](../REVIEW.en.md) · [逐项对应 / Cross-reference data](review.json) · [签名查询 / Signature queries](Signatures.lean)

[Paper.lean](formal/Unified/Paper.lean) 中的 D1–D3、T1–T11 对应论文编号，逐条写明要检验的数学命题，并用证明库推出。这些声明与其他定理一起构建和重放。核对时可先查看 [SIGNATURES.txt](SIGNATURES.txt) 的开头。

[Paper.lean](formal/Unified/Paper.lean) restates the claims as D1–D3 and T1–T11 in manuscript order and derives them from the library. They participate in the same build and kernel replay. The beginning of [SIGNATURES.txt](SIGNATURES.txt) shows their types.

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
| 构建 / Build | [BUILD.txt](BUILD.txt) · 2,947 jobs completed |
| 内核重放 / Kernel replay | [REPLAY.txt](REPLAY.txt) · 91 modules · 1,742 distinct declarations |
| 指定结论 / Named results | [250 Unified theorems and 65 selected upstream results](PROOFS.md) |

本次发布检查在 Windows x86-64 上运行。构建使用新建的项目构建目录、固定提交的本地依赖副本和 mathlib 官方缓存。通过 Lake 的 `--packages` 选项指定这些本地副本，不改变所附清单。表中任务数量包括依赖，可能随缓存和平台变化。

This release was checked on Windows x86-64 using a fresh project build directory, local dependency sources extracted from the pinned revisions and the official mathlib cache. The Lake `--packages` option resolved those local copies without changing the distributed manifest. Job counts include dependencies and can vary with caches and platforms.

## 2　审计检查什么 · What replay checks

重放程序从三个项目命名空间收集声明，在仅导入外部依赖的新环境中用 Lean 内核重新检查。它拒绝项目内的公理、不安全声明和部分定义，检查重复生成的同名等式引理是否具有相同类型和证明项，再检查每个声明的传递公理依赖和 315 个指定名称是否互异且均为定理。重放记录末尾应为

The auditor collects declarations from the three project namespaces and rechecks them with Lean’s kernel in an environment containing only external dependencies. It rejects local axioms, unsafe declarations and partial definitions. Repeated generated equation lemmas must have the same type and proof term. It checks transitive axioms for every replayed declaration and requires all 315 names to be distinct theorem declarations. The expected end of the transcript is

```text
axioms #[Classical.choice, Quot.sound, propext]
PASS   modules 91   kernel declarations 1742   roots 315
```

这些是 Lean 的经典选择、商类型相容性和命题外延。项目源码没有证明占位符。该结果依赖 Lean 内核与外部库，断言的是正式陈述在给定前提下成立。具体系统是否满足物理假设，须另行核实。

The three permitted axioms are classical choice, quotient soundness and propositional extensionality. There are no proof placeholders in the project. The result relies on the Lean kernel and imported libraries. It establishes the formal propositions under their hypotheses. Applicability of the physical hypotheses to a particular system requires separate evidence.

[审校清单](review.json)中，namedTheorem 表示该名称是否另列入审计程序的定理名单。定义和其他辅助引理通过所在模块重放。重放名单的数量与正文定理编号相互独立。检索原始声明时请同时查看上下文中的类型、局部变量和前提。

In the [review map](review.json), namedTheorem indicates inclusion in the additional list of theorem names. Other helper results and definitions are checked through module replay. The list is independent of the paper's theorem numbering. The surrounding types, variables and hypotheses are part of each source declaration.

## 3　源码来源 · Source provenance

| 目录 / Directory | 模块数 / Modules | 内容 / Contents |
|---|---:|---|
| [Unified](formal/Unified/) | 38 | 统一理论证明 / Unified proofs |
| [Unified.lean](formal/Unified.lean) | 1 | 汇总导入 / Root imports |
| [SymmetryOrder](formal/SymmetryOrder/) | 36 | [第一篇原稿 / First preprint](https://github.com/beiyu252/papers/tree/aa3e8eb364126bd4de329bddc9659ed24ab9f5aa/symmetry-order/verification/formal) |
| [SymmetryOrderLaw](formal/SymmetryOrderLaw/) | 16 | [第二篇原稿 / Second preprint](https://github.com/beiyu252/papers/tree/aa3e8eb364126bd4de329bddc9659ed24ab9f5aa/symmetry-order-conservation-law/verification/formal) |

[UPSTREAM.txt](UPSTREAM.txt) 列出的 52 个源码文件与表中固定提交的 Git 对象逐一比对相同。审计程序与签名查询脚本单独运行，不计入 91 个证明模块。

The 52 files in [UPSTREAM.txt](UPSTREAM.txt) match the Git blobs of the pinned upstream commit byte for byte. The audit and signature scripts run separately from the 91 proof modules.

## 4　文稿、图和完整性 · Papers, figures and integrity

从论文根目录可执行以下两项独立检查，只需 Node.js 20 或更高版本。第一项复算两图、整数关系、三维重构、端点、混合公式、卡方散度以及先验和尺度积分。第二项复查 SHA-256、源码行和重放名单，并将 77 项审校记录及 51 个显示公式与两种正文逐项比对。两项检查均独立于 Lean 证明。

From the paper directory run the following independent checks with Node.js 20 or later. The first recomputes both figures, the integer comparisons, the cubic example, endpoints, mixture identities, chi-squared relation and both numerical integrals. The second checks the [SHA-256 manifest](../SHA256SUMS), links, source lines, replay coverage and agreement of both manuscripts with all 77 review entries and 51 displays. Neither replaces the Lean proof check.

```shell
node verification/figures.mjs --check
node verification/check.mjs
```

重新生成两张矢量图和两版 PDF 可使用以下命令。所用排版工具为 Typst 0.14.2。主要字体为 Libertinus Serif、New Computer Modern Math、Arial、Microsoft YaHei、SimSun 和 DejaVu Sans Mono。字体版本可能影响换行和分页。若只需阅读，请直接使用随附的 PDF。

To regenerate the vector figures and both PDFs, run the following commands. The published editions use Typst 0.14.2 with Libertinus Serif, New Computer Modern Math, Arial, Microsoft YaHei, SimSun and DejaVu Sans Mono. Font versions can affect line and page breaks. Use the included PDFs to read the published layout.

```shell
node verification/figures.mjs
typst compile --creation-timestamp 1798588800 paper.typ paper.pdf
typst compile --creation-timestamp 1798588800 paper.en.typ paper.en.pdf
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
