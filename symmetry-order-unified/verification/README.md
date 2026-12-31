# Lean 4 形式化与复验 · Formal proofs and verification

[论文 / Paper](../README.md) · [证明索引 / Proof index](PROOFS.md) · [主定理 / Master theorem](formal/Unified/MinimumOverlap.lean#L84) · [声明签名 / Signatures](SIGNATURES.txt)

[中文审校](../REVIEW.md) · [English review](../REVIEW.en.md) · [逐项对应 / Cross-reference data](review.json) · [签名查询 / Signature queries](Signatures.lean)

[原稿第 17 节逐步对照](../REVIEW.md#orbit-audit) · [Source §17 comparison](../REVIEW.en.md#orbit-audit) · `review.json` 中的 `orbitSteps` 列出 12 步和 40 条声明 / `orbitSteps` in `review.json` maps the 12 steps to 40 declarations.

[Paper.lean](formal/Unified/Paper.lean) 核对 D1–D3、T1–T11，[PaperExtension.lean](formal/Unified/PaperExtension.lean) 核对 D4–D7、T12–T27。[PaperOrbit.lean](formal/Unified/PaperOrbit.lean)、[PaperSamples.lean](formal/Unified/PaperSamples.lean) 和 [PaperPeriods.lean](formal/Unified/PaperPeriods.lean) 分别核对 T28–T33、T34–T36 和 T37–T38。所有声明均在 [Signatures.lean](Signatures.lean) 中查询。输出见 [SIGNATURES.txt](SIGNATURES.txt)。

The five modules above state the seven definition checks and 38 numbered theorems. Each derives its conclusions from the proof library. The signature transcript covers 1,033 theorem statements and 147 printed definitions or other declarations. It includes every newly added definition, structure, abbreviation and inductive type.

| 编号 / Claims | 重点核对的前提 / Hypotheses to check | 对应源码 / Source |
|---|---|---|
| T12–T14 | 任意历史允许跳变 / Arbitrary paths may jump | [Threshold](formal/Unified/Threshold.lean) · [Sharp](formal/Unified/Sharp.lean) |
| T15–T16 | 可逐对收缩或仅逼近两个时刻 / Pairwise steps or two-time limits | [Adaptive](formal/Unified/Adaptive.lean) · [Limiting pairs](formal/Unified/LimitingPairs.lean) |
| T17–T18 | 正定解析反例与单条实线性轨道的区别 / Positive definite examples versus one linear orbit | [Independent failures](formal/Unified/Threshold.lean) · [Autonomous orbit](formal/Unified/Autonomous.lean) |
| T19–T21 | 清单先选还是历史族先固定 / Lists fixed first versus a family fixed first | [Selective variation](formal/Unified/Realize.lean) · [Exceptions](formal/Unified/Exceptions.lean) |
| T22–T24 | 至多两种谱，连通性排除切换 / At most two spectra, with connectedness excluding switches | [Two spectra](formal/Unified/TwoSpectra.lean) · [Jump](formal/Unified/Joint.lean) |
| T25–T27 | 允许混用标签与仅允许连续历史 / Mixed labels and continuous histories | [Any list](formal/Unified/AnyList.lean) · [Components](formal/Unified/Components.lean) · [Greatest relation](formal/Unified/Greatest.lean) |
| T28–T29 | 完整时间轴、固定的实线性方程 / Full real time and a fixed real-linear equation per path | [Circle reduction](formal/Unified/EntropyCircles.lean) · [Family](formal/Unified/EntropyOrbit.lean) |
| T30–T31 | 正则域内的连续路径、带标号返回 / Continuous regular paths and labelled returns | [Unique lift](formal/Unified/UniquePathLift.lean) · [Entropy](formal/Unified/EntropyPeriod.lean) · [Sphere](formal/Unified/SphereExtension.lean) |
| T32 | 正实解析芽在同一个单生成域上代数 / Positive real analytic germs algebraic over one common simple extension | [Change of variable](formal/Unified/ProductParameter.lean) · [Products](formal/Unified/LoopFisher.lean) |
| T33 | 不可数等熵集 / Uncountable entropy level | [Germs](formal/Unified/GermRigidity.lean) · [Elimination](formal/Unified/LogRows.lean) · [Norms](formal/Unified/BranchNorm.lean) |
| T34 | 有限实列表的每个幂和均解析 / Every power sum of a finite real tuple is analytic | [Projection](formal/Unified/MomentProjection.lean) · [Multiset](formal/Unified/AnalyticSplitting.lean) |
| T35–T36 | 有限聚点与无界返回 / Finite cluster point and unbounded recurrence | [Logarithm](formal/Unified/LogSingularGerm.lean) · [Rank](formal/Unified/RankEntropy.lean) · [Levels](formal/Unified/OrbitLevelSets.lean) |
| T37–T38 | 恒定乘积的精确判据与同一路径分支内的正实根组 / Exact monomial criterion and positive tuples in one path component | [Converse](formal/Unified/ConstantExponent.lean) · [Periods](formal/Unified/PeriodSpace.lean) · [Endpoints](formal/Unified/PositiveReturn.lean) |

第 11–13 节的形式化中 `true` 表示预测，`false` 表示熵。方向参数 `b` 对应从 `b` 到 `!b`。历史的参数类型为实数，混合比例在 $(0,1]$ 中，比例一表示原态。概率谱非负且总和为一，重复值和零值计入维数。若定理另需满秩或连续性，声明会明确列出。

For §§11–13, `true` denotes prediction and `false` denotes entropy. The direction parameter `b` goes from `b` to `!b`. Time is real. Dilution fractions are in $(0,1]$, with one leaving the state unchanged. Probability vectors include repeated and zero levels. The statements specify any additional full-rank or continuity conditions.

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
lake env lean -DwarningAsError=true --run ../ProofPaths.lean
```

缓存步骤用于减少 mathlib 的编译时间。最后一条命令输出关键定义和定理的类型。编译入口是 [Unified.lean](formal/Unified.lean)，审计入口是 [Audit.lean](formal/Audit.lean)。

The cache step reduces mathlib compilation time. The last command prints the key definitions and theorem types using [Signatures.lean](Signatures.lean). The proof library and audit have separate entry points.

| 项目 / Item | 固定版本或结果 / Version or result |
|---|---|
| Lean | [v4.24.0](formal/lean-toolchain) · 797c613eb9b6d4ec95db23e3e00af9ac6657f24b |
| mathlib | [f897ebcf72cd16f89ab4577d0c826cd14afaafc7](https://github.com/leanprover-community/mathlib4/tree/f897ebcf72cd16f89ab4577d0c826cd14afaafc7) |
| 依赖 / Dependencies | [9 pinned packages](formal/lake-manifest.json) |
| 构建 / Build | [BUILD.txt](BUILD.txt) · 3,201 jobs completed · warnings treated as errors |
| 内核重放 / Kernel replay | [REPLAY.txt](REPLAY.txt) · 242 modules · 3,235 distinct declarations |
| 指定结论 / Named results | [968 Unified theorems and 65 selected upstream results](PROOFS.md) |

本次发布检查在 Windows x86-64 上运行。构建使用新建的项目构建目录、固定提交的本地依赖副本和 mathlib 官方缓存。通过 Lake 的 `--packages` 选项指定这些本地副本，不改变所附清单。表中任务数量包括依赖，可能随缓存和平台变化。

This release was checked on Windows x86-64 using a fresh project build directory, local dependency sources extracted from the pinned revisions and the official mathlib cache. The Lake `--packages` option resolved those local copies without changing the distributed manifest. Job counts include dependencies and can vary with caches and platforms.

## 2　审计检查什么 · What replay checks

重放程序从三个项目命名空间收集声明，在仅导入外部依赖的新环境中用 Lean 内核重新检查。它拒绝项目内的公理、不安全声明和部分定义，检查重复生成的同名等式引理是否具有相同类型和证明项，再检查每个声明的传递公理依赖和 1,033 个指定名称是否互异且均为定理。重放记录末尾应为

The auditor collects declarations from the three project namespaces and rechecks them with Lean’s kernel in an environment containing only external dependencies. It rejects local axioms, unsafe declarations and partial definitions. Repeated generated equation lemmas must have the same type and proof term. It checks transitive axioms for every replayed declaration and requires all 1,033 names to be distinct theorem declarations. The expected end of the transcript is

```text
axioms #[Classical.choice, Quot.sound, propext]
PASS   modules 242   kernel declarations 3235   roots 1033
```

这些是 Lean 的经典选择、商类型相容性和命题外延。项目源码没有证明占位符。该结果依赖 Lean 内核与外部库，断言的是正式陈述在给定前提下成立。具体系统是否满足物理假设，须另行核实。

The three permitted axioms are classical choice, quotient soundness and propositional extensionality. There are no proof placeholders in the project. The result relies on the Lean kernel and imported libraries. It establishes the formal propositions under their hypotheses. Applicability of the physical hypotheses to a particular system requires separate evidence.

[审校清单](review.json)中，namedTheorem 表示该名称是否另列入审计程序的定理名单。定义和其他辅助引理通过所在模块重放。重放名单的数量与正文定理编号相互独立。检索原始声明时请同时查看上下文中的类型、局部变量和前提。

In the [review map](review.json), namedTheorem indicates inclusion in the additional list of theorem names. Other helper results and definitions are checked through module replay. The list is independent of the paper's theorem numbering. The surrounding types, variables and hypotheses are part of each source declaration.

### 证明路线的核查 · Checking the proof routes

[Audit.lean](formal/Audit.lean) 对 14 个入口沿项目常量的类型与证明项作传递搜索。每行 `route` 的 `includes` 列出必须出现的声明，`excludes` 列出不得出现的声明。共检验 109 项包含与 28 项排除。仅导入某模块不足以通过包含检验。核查限于列出的依赖关系。三条证明共享部分基础构造。

The auditor traverses the types and proof terms of project constants from 14 entry points. In each `route` record, `includes` specifies required dependencies and `excludes` specifies forbidden dependencies. There are 109 positive and 28 negative tests. An import alone cannot provide a term dependency. Tests concern the listed declarations and the proofs share some preliminaries.

- **T28_source · T28_compact** 在 [PaperOrbit.lean](formal/Unified/PaperOrbit.lean) 中，先证自伴曲线的实时间导数自伴，再证谱块迹为实值。前者把逐时矩匹配的称序和接到 T28，后者对紧群平均证明支撑包含及两项相对熵和的有限性，并给出完整复迹判据。  
  **T28_source · T28_compact** use Hermiticity of the real-time velocity and reality of the spectral block trace. The first connects the original sum under moment matching to T28. The second proves support inclusion and finiteness of the relative entropy sum for compact averages. Both give the full complex trace criterion.
- **T28** 经由 `Phases.monodromy_rigidity`，包括幂覆盖、零极阶、穿孔极限、无穷远点和整数正交补。它不调用下列替代证明。  
  **T28** uses `Phases.monodromy_rigidity`, including the power cover, orders, puncture limits, infinity and the integral orthogonal complement. It excludes the alternative rigidity results below.
- **T32** 及 `Phases.loop_rigidity` 以非恒定乘积为参数，在一条正则圆周上迭代对数返回。  
  **T32** and `Phases.loop_rigidity` use the putative nonconstant product as a parameter and repeat logarithmic returns around one regular circle.
- **T33** 在原时间中使用 `Germs.rigidity`。**T29** 逐条历史应用同一微分代数路线。**T35** 先用解析分解与零项控制，再调用正芽刚性。  
  **T33** uses `Germs.rigidity` in the original time. **T29** applies this differential algebra route to each member of the family. **T35** uses analytic splitting and control of zeros before invoking positive germ rigidity.
- **T30–T31、T34、T36–T38** 分别核查路径提升、周期约束、含重数的分解、周期反例及乘积条件的两个方向和正根唯一性。  
  **T30–T31, T34 and T36–T38** check path lifting, return identities, analytic splitting with multiplicity, periodic recurrence, both directions of the product criterion and uniqueness of positive tuples.

在第 19 节的声明中，`∃ᶠ t in 𝓝[≠] a, P t` 表示每个去心邻域内都有满足条件的点。`∀ᶠ t in 𝓝 a, ∀ n, …` 表示一个共同邻域内的所有幂次均满足等式。量词次序决定后者能否同时给出全部谱重数。

In §19, `∃ᶠ t in 𝓝[≠] a, P t` means that each punctured neighborhood of the finite point contains a sample. The order in `∀ᶠ t in 𝓝 a, ∀ n, …` places all powers on one common neighborhood, allowing simultaneous recovery of all multiplicities.

### 原稿第 17 节的实际引用 · Tracing the source proof

[ProofPaths.lean](ProofPaths.lean) · [原始输出 / Transcript](PROOF_PATHS.txt) · [按公式展开 / Browse the paths](PROOFS.md#orbit-paths)

脚本读取已编译模块，在项目声明的类型和证明项中沿常量引用广度优先搜索。每个目标先从 T28 查起，再按脚本中的入口顺序检查其他命题。在第一个可到达的入口内，列出一条边数最少的路径。同层按名字排序，长度为零表示入口本身。这里的“最少”只指编译后引用图中的边数，不能据此断定所列假设在数学上不可去掉。

The script reads the compiled modules and searches references in the types and proof terms of project declarations breadth first. It tries T28 first, then the other entries in the indicated order. For each target it prints a shortest path within the first successful search. Successors are ordered by name. Zero edges mean the entry point itself. Shortest refers to the number of edges in this graph. It says nothing about mathematical necessity of assumptions.

40 个目标中，T28 本身及 34 个实际依赖从 T28 到达。其余五个目标包括两种原始表述 `T28_source`、`T28_compact`，从前者到达的 `full_trace_iff`，独立的 T30，以及从 T37 经 `returns_iff` 到达的 `chain_iff_joined`。T28 中用有限延拓链处理返回。T30 和 T37 另行证明连续提升与拓扑刻画。40 条路径共含 67 个不同声明与 62 条不同引用边。

Of 40 targets, T28 and 34 dependencies are reached from T28. The other five are the two source formulations `T28_source` and `T28_compact`, the lemma `full_trace_iff` reached from the former, the separate T30 and the lemma `chain_iff_joined` reached from T37 via `returns_iff`. T28 works with finite continuation chains. T30 and T37 establish lifting and the topological description separately. The paths contain 67 distinct declarations and 62 distinct reference edges.

## 3　源码来源 · Source provenance

| 目录 / Directory | 模块数 / Modules | 内容 / Contents |
|---|---:|---|
| [Unified](formal/Unified/) | 189 | 统一理论证明 / Unified proofs |
| [Unified.lean](formal/Unified.lean) | 1 | 汇总导入 / Root imports |
| [SymmetryOrder](formal/SymmetryOrder/) | 36 | [第一篇原稿 / First preprint](https://github.com/beiyu252/papers/tree/aa3e8eb364126bd4de329bddc9659ed24ab9f5aa/symmetry-order/verification/formal) |
| [SymmetryOrderLaw](formal/SymmetryOrderLaw/) | 16 | [第二篇原稿 / Second preprint](https://github.com/beiyu252/papers/tree/aa3e8eb364126bd4de329bddc9659ed24ab9f5aa/symmetry-order-conservation-law/verification/formal) |

[UPSTREAM.txt](UPSTREAM.txt) 列出的 52 个源码文件与表中固定提交的 Git 对象逐一比对相同。审计程序与签名查询脚本单独运行，不计入 242 个证明模块。

The 52 files in [UPSTREAM.txt](UPSTREAM.txt) match the Git blobs of the pinned upstream commit byte for byte. The audit and signature scripts run separately from the 242 proof modules.

## 4　文稿、图和完整性 · Papers, figures and integrity

从论文根目录可执行以下两项独立检查，只需 Node.js 20 或更高版本。第一项复算六幅图、谱差与权重、三维等增益曲线、整数关系、三维重构、端点、混合公式、卡方散度以及先验和尺度积分。第二项复查 SHA-256、源码行和重放名单，并将 371 项审校记录及 219 个显示公式与两种正文逐项比对。两项检查均独立于 Lean 证明。

From the paper directory run the following independent checks with Node.js 20 or later. The first recomputes all six figures, spectral weights, the three-dimensional constant-gain arc, the integer comparisons, the cubic example, endpoints, mixture identities, chi-squared relation and both numerical integrals. The second checks the [SHA-256 manifest](../SHA256SUMS), links, source lines, replay coverage and agreement of both manuscripts with all 371 review entries and 219 displays. Neither replaces the Lean proof check.

```shell
node verification/figures.mjs --check
node verification/check.mjs
```

图 5 示意两条提升的平移和反向拼接。图 6 对式（59）的一个周期取 513 个等距点（含两端）。脚本以 Jacobi 旋转求谱，除以 18 前把绝对值小于 $10^{-13}$ 的对角元按零处理。在四个平移参数上复核行列式恒等式（绝对容差 $10^{-11}$），并以 $10^{-12}$ 的绝对容差核对增益及熵的半周期性。严格反例见 T18 和 T36。

Figure 5 sketches translation and reversal of the lifts. Figure 6 samples one period of (59) at 513 evenly spaced points including both ends. The script uses Jacobi rotations and treats diagonal entries below $10^{-13}$ in magnitude as zero before division by 18. It tests the determinant identity at four shifts with absolute tolerance $10^{-11}$, and the gain and half-period entropy identity with tolerance $10^{-12}$. The exact counterexample is proved in T18 and T36.

重新生成六张矢量图和两版 PDF 可使用以下命令。所用排版工具为 Typst 0.14.2。主要字体为 Libertinus Serif、New Computer Modern Math、Arial、Microsoft YaHei、SimSun、Corbel 和 DejaVu Sans Mono。字体版本可能影响换行和分页。若只需阅读，请直接使用随附的 PDF。

To regenerate the vector figures and both PDFs, run the following commands. The published editions use Typst 0.14.2 with Libertinus Serif, New Computer Modern Math, Arial, Microsoft YaHei, SimSun, Corbel and DejaVu Sans Mono. Font versions can affect line and page breaks. Use the included PDFs to read the published layout.

```shell
node verification/figures.mjs
typst compile --creation-timestamp 1798718400 paper.typ paper.pdf
typst compile --creation-timestamp 1798718400 paper.en.typ paper.en.pdf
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

默认绝对误差容限为 $2\times 10^{-11}$。近似端点便于复算，不可用它们的有限小数替代定理中的精确等式。定理 18 的显式反例说明 $G$ 守恒不能推出 $E$ 守恒。第 14–16 节和定理 28 证明反方向，解析延拓的各步骤均纳入 Lean 工程。

The default absolute tolerance is $2\times 10^{-11}$. Finite decimals illustrate exact statements. Theorem 18 disproves conservation of $E$ from conservation of $G$. Theorem 28 and §§14–16 prove the opposite implication, including the analytic continuation argument, in Lean.
