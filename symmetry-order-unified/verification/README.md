# Lean 4 形式化与复验 · Formal proofs and verification

[论文 / Paper](../README.md) · [证明索引 / Proof index](PROOFS.md) · [主定理 / Master theorem](formal/Unified/MinimumOverlap.lean#L84) · [声明签名 / Signatures](SIGNATURES.txt)

[中文审校](../REVIEW.md) · [English review](../REVIEW.en.md) · [逐项对应 / Cross-reference data](review.json) · [签名查询 / Signature queries](Signatures.lean)

[有限时间主定理 / Finite interval](formal/Unified/PaperWindow.lean) · [110 组证明依赖 / Proof dependencies](ROUTES.md) · [路径查询 / Path query](RoutePaths.lean) · [802 条路径 / All paths](ROUTE_PATHS.txt)

[原稿第 17 节逐步对照](../REVIEW.md#orbit-audit) · [Source §17 comparison](../REVIEW.en.md#orbit-audit) · `review.json` 中的 `orbitSteps` 列出 12 步和 40 条声明 / `orbitSteps` in `review.json` maps the 12 steps to 40 declarations.

[Paper.lean](formal/Unified/Paper.lean) 核对 D1–D3、T1–T11，[PaperExtension.lean](formal/Unified/PaperExtension.lean) 核对 D4–D7、T12–T27。[PaperOrbit.lean](formal/Unified/PaperOrbit.lean)、[PaperSamples.lean](formal/Unified/PaperSamples.lean) 和 [PaperPeriods.lean](formal/Unified/PaperPeriods.lean) 分别核对 T28–T33、T34–T36 和 T37–T38。所有声明均在 [Signatures.lean](Signatures.lean) 中查询。输出见 [SIGNATURES.txt](SIGNATURES.txt)。

以下八个模块核对有限时间定理及采样判据。[PaperWindow](formal/Unified/PaperWindow.lean) 和 [PaperDynamics](formal/Unified/PaperDynamics.lean) 对应 T39–T50。[PaperSampling](formal/Unified/PaperSampling.lean)、[PaperSlice](formal/Unified/PaperSlice.lean) 和 [PaperBounds](formal/Unified/PaperBounds.lean) 对应 T51–T60。[PaperTolerance](formal/Unified/PaperTolerance.lean) 与 [PaperNearby](formal/Unified/PaperNearby.lean) 对应 T61–T67。[PaperCritical](formal/Unified/PaperCritical.lean) 对应 T68–T70，含允许零特征值的全轴延拓版本。

[PaperCosmos](formal/Unified/PaperCosmos.lean) 核对 D8–D10、T71–T94，[PaperClosure](formal/Unified/PaperClosure.lean) 核对 T95–T96，[PaperSignal](formal/Unified/PaperSignal.lean) 核对 T97，[PaperSources](formal/Unified/PaperSources.lean) 核对 T98。全部 17 个入口模块覆盖 10 个定义核对项和 98 个编号定理，另含若干变体。2,258 个定理签名与 621 个定义等声明的查询结果包含本次新增的 539 个定理和 222 个其他声明。

The seventeen modules above state ten definition checks and 98 numbered theorems, including variants. The transcript has 2,258 theorem statements and 621 printed definitions and other declarations. Its 1,719 earlier statements and 399 earlier printouts agree with [v1.5](https://github.com/beiyu252/papers/tree/684635f8b47061894afec816da3b0e0613ef7cf5/symmetry-order-unified/verification).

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
| T39–T41 | 先证解析延拓处处合法 / Establish validity before using global rigidity | [WindowFlow](formal/Unified/WindowFlow.lean) · [EntropyContact](formal/Unified/EntropyContact.lean) · [ReadingPropagation](formal/Unified/ReadingPropagation.lean) · [PartialOrbit](formal/Unified/PartialOrbit.lean) |
| T42–T44 | 漂移只需一个合法时刻，称序和使用矩匹配 / A valid anchor for drift, moment matching for the sum | [DriftSamples](formal/Unified/DriftSamples.lean) · [IntervalDifferential](formal/Unified/IntervalDifferential.lean) · [WindowTotals](formal/Unified/WindowTotals.lean) |
| T45–T46 | 固定实线性方程的判定与最优长度 / Testing a generator and optimal relation lengths | [LinearConsistency](formal/Unified/LinearConsistency.lean) · [IntervalGenerator](formal/Unified/IntervalGenerator.lean) · [RelationOptimal](formal/Unified/RelationOptimal.lean) |
| T47–T48 | 内部变量无须有界 / Hidden variables need no bound | [BoundedPart](formal/Unified/BoundedPart.lean) · [TranslateCriterion](formal/Unified/TranslateCriterion.lean) · [RankRigidity](formal/Unified/RankRigidity.lean) · [HiddenExample](formal/Unified/HiddenExample.lean) |
| T49–T50 | 聚点为内点，只约束谱矩 / Interior cluster point and spectral data only | [MomentGerms](formal/Unified/MomentGerms.lean) · [SpectralContact](formal/Unified/SpectralContact.lean) · [ExactTrace](formal/Unified/ExactTrace.lean) |
| T51–T52 | 维数不限，有限样本匹配状态与速度 / Across dimensions, match both state and velocity | [ExactSampling](formal/Unified/ExactSampling.lean) · [ObservationFailure](formal/Unified/ObservationFailure.lean) · [FiniteSchedule](formal/Unified/FiniteSchedule.lean) |
| T53 | 完整谱或漂移，有限个时间 / Full spectra or block drift at finitely many times | [MomentTests](formal/Unified/MomentTests.lean) · [TestPrefix](formal/Unified/TestPrefix.lean) · [WindowCertificate](formal/Unified/WindowCertificate.lean) |
| T54–T56 | 逐参数孤立与例外集维数 / Isolated zeros and exceptional dimension | [IsolatedDimension](formal/Unified/IsolatedDimension.lean) · [ReadingEquation](formal/Unified/ReadingEquation.lean) · [SliceBound](formal/Unified/SliceBound.lean) · [KnownBound](formal/Unified/KnownBound.lean) |
| T57–T60 | 已知生成元的下界和无聚点的决定集 / Lower bounds and determining sets without real accumulation | [SamplingLowerBound](formal/Unified/SamplingLowerBound.lean) · [ScheduleBounds](formal/Unified/ScheduleBounds.lean) · [SparseSchedule](formal/Unified/SparseSchedule.lean) |
| T61–T62 | 误差逐阶变小的充要条件 / Exact order-by-order tolerance condition | [FlatLog](formal/Unified/FlatLog.lean) · [ExactContact](formal/Unified/ExactContact.lean) · [ToleranceCriterion](formal/Unified/ToleranceCriterion.lean) |
| T63–T64 | 合法见证与真实样本分开 / Distinguish measured states and actual samples | [StateModulus](formal/Unified/StateModulus.lean) · [NegativeCost](formal/Unified/NegativeCost.lean) · [NearbyReadings](formal/Unified/NearbyReadings.lean) |
| T65–T67 | 联合误差、反例及解析性 / Joint errors, witnesses and analyticity | [JointCriterion](formal/Unified/JointCriterion.lean) · [PolynomialTolerance](formal/Unified/PolynomialTolerance.lean) · [AnalyticTolerance](formal/Unified/AnalyticTolerance.lean) · [RapidTolerance](formal/Unified/RapidTolerance.lean) |
| T68 | 三相位、临界微分与正定窗口 / Three phases, critical differential and positive definite window | [EntropyChart](formal/Unified/EntropyChart.lean) · [RadialFrame](formal/Unified/RadialFrame.lean) · [SampleEvolution](formal/Unified/SampleEvolution.lean) · [SamplingInverse](formal/Unified/SamplingInverse.lean) · [SamplingWindow](formal/Unified/SamplingWindow.lean) |
| T69–T70 | 最小采样数与半正定推广 / Minimum counts and semidefinite extension | [CriticalWindows](formal/Unified/CriticalWindows.lean) · [SharpSampling](formal/Unified/SharpSampling.lean) · [PaperCritical](formal/Unified/PaperCritical.lean) |
| T71–T72 | 张成制备的前驱 / Predecessors of spanning preparations | [DeepHistories](formal/Unified/DeepHistories.lean) · [Calibration](formal/Unified/Calibration.lean) · [FiniteCosmos](formal/Unified/FiniteCosmos.lean) · [ClockExamples](formal/Unified/ClockExamples.lean) |
| T73–T75 | 误差上集、有限性、两种平方 / Upper cost set, finiteness and the two squares | [ErrorComparison](formal/Unified/ErrorComparison.lean) · [PriorLaws](formal/Unified/PriorLaws.lean) · [QuantumComparison](formal/Unified/QuantumComparison.lean) |
| T76–T78 | 参照与切片拉回 / Reference and pullback | [IntrinsicTrace](formal/Unified/IntrinsicTrace.lean) · [MatrixSplit](formal/Unified/MatrixSplit.lean) · [CovariantSlice](formal/Unified/CovariantSlice.lean) |
| T79–T80 | 非负积分与谱表示 / Nonnegative integrals and spectrum | [SpectralEntropy](formal/Unified/SpectralEntropy.lean) · [PencilMeasure](formal/Unified/PencilMeasure.lean) · [PencilRepresentation](formal/Unified/PencilRepresentation.lean) · [VariationalEntropy](formal/Unified/VariationalEntropy.lean) |
| T81–T83 | 聚点与有限清单 / Limit points and finite lists | [SparseSpectrum](formal/Unified/SparseSpectrum.lean) · [SparseRecovery](formal/Unified/SparseRecovery.lean) · [FiniteBlindSpots](formal/Unified/FiniteBlindSpots.lean) |
| T84–T86 | 规范纤维、波动解、紧支 / Gauge fibers, wave data and compact support | [RelationalGravity](formal/Unified/RelationalGravity.lean) · [GreenCut](formal/Unified/GreenCut.lean) · [FlatEinstein](formal/Unified/FlatEinstein.lean) · [GravitySystem](formal/Unified/GravitySystem.lean) · [QuantumGravity](formal/Unified/QuantumGravity.lean) |
| T87–T89 | 连续系数与物理解标签 / Continuous coefficients and solution labels | [LinearSlab](formal/Unified/LinearSlab.lean) · [SlabDynamics](formal/Unified/SlabDynamics.lean) · [FLRWModes](formal/Unified/FLRWModes.lean) · [CosmicField](formal/Unified/CosmicField.lean) |
| T90–T92 | 高斯表示和端点反证 / Gaussian representation and endpoint obstruction | [GaussianHilbert](formal/Unified/GaussianHilbert.lean) · [WeylRelations](formal/Unified/WeylRelations.lean) · [NoImplementer](formal/Unified/NoImplementer.lean) · [ExpandingWeyl](formal/Unified/ExpandingWeyl.lean) |
| T93–T94 | 辐射背景、张量偏振与参照 / Radiation, polarizations and reference | [RadiationBackground](formal/Unified/RadiationBackground.lean) · [TensorTrace](formal/Unified/TensorTrace.lean) · [PhysicalSector](formal/Unified/PhysicalSector.lean) · [HalfBit](formal/Unified/HalfBit.lean) |
| T95–T96 | 双交换子和同一向量族 / Bicommutant and the same vector families | [JointOrbit](formal/Unified/JointOrbit.lean) · [StrongStar](formal/Unified/StrongStar.lean) · [NormalCosts](formal/Unified/NormalCosts.lean) · [ClosedTorus](formal/Unified/ClosedTorus.lean) |
| T97 | 同一探针及积分界 / A common probe and integral bounds | [SignalBounds](formal/Unified/SignalBounds.lean) · [ProbeAmplitude](formal/Unified/ProbeAmplitude.lean) · [SignalIntegral](formal/Unified/SignalIntegral.lean) |
| T98 | 场方程与纯规范消去 / Field equations and pure gauges | [TracePair](formal/Unified/TracePair.lean) · [TraceDivergence](formal/Unified/TraceDivergence.lean) · [FormalAdjoint](formal/Unified/FormalAdjoint.lean) · [SolutionGravity](formal/Unified/SolutionGravity.lean) · [TestExtension](formal/Unified/TestExtension.lean) · [PaperSources](formal/Unified/PaperSources.lean) |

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
lake env lean -DwarningAsError=true --run ../RoutePaths.lean
```

缓存用于减少 mathlib 编译时间。编译入口是 [Unified.lean](formal/Unified.lean)，审计入口是 [Audit.lean](formal/Audit.lean)。构建后的四条命令依次产生 [REPLAY.txt](REPLAY.txt)、[SIGNATURES.txt](SIGNATURES.txt)、[PROOF_PATHS.txt](PROOF_PATHS.txt) 和 [ROUTE_PATHS.txt](ROUTE_PATHS.txt)。

The cache shortens mathlib compilation. After building, the four commands run the kernel audit, print signatures, trace the 40 targets in the source comparison and trace all 802 required dependencies. The two path queries are separate from kernel replay.

| 项目 / Item | 固定版本或结果 / Version or result |
|---|---|
| Lean | [v4.24.0](formal/lean-toolchain) · 797c613eb9b6d4ec95db23e3e00af9ac6657f24b |
| mathlib | [f897ebcf72cd16f89ab4577d0c826cd14afaafc7](https://github.com/leanprover-community/mathlib4/tree/f897ebcf72cd16f89ab4577d0c826cd14afaafc7) |
| 依赖 / Dependencies | [9 pinned packages](formal/lake-manifest.json) |
| 构建 / Build | [BUILD.txt](BUILD.txt) · 3,493 jobs completed · warnings treated as errors |
| 内核重放 / Kernel replay | [REPLAY.txt](REPLAY.txt) · 497 modules · 6,143 distinct declarations |
| 指定结论 / Named results | [2,193 Unified theorems and 65 selected upstream results](PROOFS.md) |

本次发布检查在 Windows x86-64 上运行。构建使用新建的项目构建目录、固定提交的本地依赖副本和 mathlib 官方缓存。通过 Lake 的 `--packages` 选项指定这些本地副本，不改变所附清单。表中任务数量包括依赖，可能随缓存和平台变化。

This release was checked on Windows x86-64 using a fresh project build directory, local dependency sources extracted from the pinned revisions and the official mathlib cache. The Lake `--packages` option resolved those local copies without changing the distributed manifest. Job counts include dependencies and can vary with caches and platforms.

[两次构建记录](BUILD.txt)按时间顺序合并。第一次从空的项目构建目录开始，第二次在同一目录补齐最后 21 个模块并重建汇总模块。表中采用第二次的任务数。内核重放、签名、证明路径和独立示例均针对完整的最终源码。

[The build transcript](BUILD.txt) contains two successive runs. The first started with an empty project build directory. The second added the last 21 modules and rebuilt the root in that directory. The table uses the job count from the second run. Kernel replay, signatures, dependency paths and standalone examples all use the complete final source.

### 从制备到宇宙实例 · From preparations to the cosmological example

在同一构建目录中运行联合检验。Run this joint test from the same build directory.

```shell
lake env lean -DwarningAsError=true ../CosmosCheck.lean
```

[源文件 / Source](CosmosCheck.lean) · [预期输出 / Expected output](CosmosCheck.txt) · [范围 / Scope](../paper.en.md#sec-45-1)

- [**half_prior**](CosmosCheck.lean#L28) 核对定理 71 在等先验时的两个方向，不要求预设逆映射。  
  Specializes both directions of Theorem 71 to the equal prior, with no assumed inverse.
- [**injective_loss**](CosmosCheck.lean#L35) 证明同一个二能级噪声合法、保单位、单射，且不保持全部态的等先验增益。  
  The same qubit noise is legal, unital and injective, yet fails to preserve gain on all states.
- [**radiation_test**](CosmosCheck.lean#L46) 由定理 96 取一个固定见证，再以定理 97 取得逐时刻双边界。展开陈述可直接看到无穷维、正则性、解关系、端点无幺正实现、Weyl 关系、闭代数守恒、点值与积分界。  
  Take one witness from Theorem 96 and apply Theorem 97 to it at each time. The expanded statement exposes infinite dimension, regularity, the solution law, lack of endpoint implementation, Weyl relations, conservation on the closed algebra and bounds on both the pointwise and integrated readings.

这里每个 Weyl 算符仍是幺正的。排除的是在指定表示中用同一幺正算符对所有原始标签实现整个端点变换。独立检验与下列教学例子在主审计之外编译，不计入 2,258 个名称。

Each individual Weyl operator is unitary. The obstruction concerns one unitary implementing the endpoint change for every original label in the specified representation. This test and the teaching examples below are compiled separately from the main audit and excluded from the 2,258 names.

**适用边界。** 变分读数与模理论定义的相对熵等同见文献 [12](../paper.md#ref-12) 和 [13](../paper.md#ref-13)。时带定理给定单侧解和辅助唯一性。膨胀例子在约化作用量给定后才开始，并证明模解存在唯一。内核没有检验完整非线性量子引力或当前宇宙满足这些前提。

**Scope.** Identification with modular relative entropy uses references [12](../paper.en.md#ref-12) and [13](../paper.en.md#ref-13). The band theorem takes one-sided solutions and auxiliary uniqueness as inputs. The expanding example starts with a reduced action and proves existence and uniqueness of the mode solutions. The kernel does not establish these assumptions for full nonlinear quantum gravity or our universe.

本版在同一个新建的项目构建目录先构建已有模块和首批新模块，补入末批模块与汇总导入后增量构建。两次 Lake 原始记录按顺序保存在 [BUILD.txt](BUILD.txt)。表中为最终图的任务数，重复的汇总导入不重复计入模块。最终核验使用更新完成的工程。

The build started in a fresh project directory. A second Lake invocation added the last modules and updated the root import in that same directory. [BUILD.txt](BUILD.txt) contains both logs in order. The table counts jobs in the final graph. The repeated root import counts once. All final checks use the completed project.

<a id="one-sided"></a>

### 单侧采样例子 · One-sided example

[第 21.1 节](../paper.md#sec-21-1)中的样本时刻为 $t_n=a+(b-a)/(n+2)$。[独立例子](OneSidedCheck.lean#L27)先从微分方程得到开区间上的连续性，再验证样本全在区间内且互不相同，最后应用 [`Paper.T39_bounded`](formal/Unified/PaperWindow.lean#L31)。只在样本时刻使用合法性和熵读数。两端均无需预设数值。

The [standalone example](OneSidedCheck.lean#L27) for [§21.1](../paper.en.md#sec-21-1) derives continuity on the open interval from the equation and proves that all sample times are distinct and lie in the interval. It applies [`Paper.T39_bounded`](formal/Unified/PaperWindow.lean#L31) using validity and entropy only at the samples. Neither endpoint is prescribed.

构建完成后，在 `verification/formal` 执行下列命令。此例独立于 497 个项目模块，末行打印所依赖的三个公理。

After the build, run this from `verification/formal`. The example is separate from the 497 project modules. The final line prints its three axiom dependencies.

```shell
lake env lean -DwarningAsError=true ../OneSidedCheck.lean
```

```text
'OneSidedCheck.sample' depends on axioms: [propext, Classical.choice, Quot.sound]
```


<a id="critical-check"></a>

### 在指定时间段选点 · Choosing in prescribed intervals

[CriticalCheck.lean](CriticalCheck.lean) 在统一模块之外直接调用公开定理，验证两条窗口等价式和三个具体例子，逐项打印公理依赖。构建后从 `verification/formal` 运行。  
[CriticalCheck.lean](CriticalCheck.lean) uses the public theorems outside the project modules and prints the axiom dependencies of two interval criteria and three examples. After building, run it from `verification/formal`.

```shell
lake env lean -DwarningAsError=true ../CriticalCheck.lean
```

- [**bounded**](CriticalCheck.lean#L36) 在有界非退化区间上，固定水平的合法读数命中无穷多次、在整个区间成立、存在具有该读数的唯一全轴等谱延拓，这三条等价。  
  On a nontrivial bounded interval, infinitely many hits at a fixed valid level, that reading everywhere and a unique global isospectral extension at that level are equivalent.
- [**rigid_iff_many**](CriticalCheck.lean#L55) 不预先指定读数时，刚性延拓存在且唯一当且仅当某个水平命中无穷多次。  
  Without specifying the level, a unique rigid extension exists if and only if some level has infinitely many hits.
- [**five**](CriticalCheck.lean#L77) 给定二维生成元后，在 $(j/5,(j+1)/5)$ 中各选一个时刻，证明五个时刻严格递增并足以判定。只假定样本处合法。  
  Given a two-dimensional generator, choose a strictly increasing tuple with one time in each open fifth. Validity only at samples suffices.
- [**four**](CriticalCheck.lean#L96) 二维时某个生成元有四个开放时间窗口，任意选点都有全区间正定的反例。  
  In dimension two some generator admits four open sets where every selection has a positive definite counterexample.
- [**ten**](CriticalCheck.lean#L109) 证明三维的最小统一保证为十。  
  In dimension three the least uniform guarantee after learning the generator is ten.

## 2　审计检查什么 · What replay checks

重放程序从三个项目命名空间收集声明，在仅导入外部依赖的新环境中用 Lean 内核重新检查。它拒绝项目内的公理、不安全声明和部分定义，检查重复生成的同名等式引理是否具有相同类型和证明项，再检查每个声明的传递公理依赖和 2,258 个指定名称是否互异且均为定理。重放记录末尾应为

The auditor collects declarations from the three project namespaces and rechecks them with Lean’s kernel in an environment containing only external dependencies. It rejects local axioms, unsafe declarations and partial definitions. Repeated generated equation lemmas must have the same type and proof term. It checks transitive axioms for every replayed declaration and requires all 2,258 names to be distinct theorem declarations. The expected end of the transcript is

```text
axioms #[Classical.choice, Quot.sound, propext]
PASS   modules 497   kernel declarations 6143   roots 2258
```

这些是 Lean 的经典选择、商类型相容性和命题外延。项目源码没有证明占位符。该结果依赖 Lean 内核与外部库，断言的是正式陈述在给定前提下成立。具体系统是否满足物理假设，须另行核实。

The three permitted axioms are classical choice, quotient soundness and propositional extensionality. There are no proof placeholders in the project. The result relies on the Lean kernel and imported libraries. It establishes the formal propositions under their hypotheses. Applicability of the physical hypotheses to a particular system requires separate evidence.

[审校清单](review.json)中，namedTheorem 表示该名称是否另列入审计程序的定理名单。定义和其他辅助引理通过所在模块重放。重放名单的数量与正文定理编号相互独立。检索原始声明时请同时查看上下文中的类型、局部变量和前提。

In the [review map](review.json), namedTheorem indicates inclusion in the additional list of theorem names. Other helper results and definitions are checked through module replay. The list is independent of the paper's theorem numbering. The surrounding types, variables and hypotheses are part of each source declaration.

### 证明路线的核查 · Checking the proof routes

[Audit.lean](formal/Audit.lean) 对 110 个入口沿项目常量的类型与证明项作传递搜索。每行 `route` 的 `includes` 列出必须出现的声明，`excludes` 列出不得出现的声明。共检验 802 项包含与 197 项排除。仅导入某模块不足以通过包含检验。核查限于列出的依赖关系。三条证明共享部分基础构造。

The auditor traverses the types and proof terms of project constants from 110 entry points. In each `route` record, `includes` specifies required dependencies and `excludes` specifies forbidden dependencies. There are 802 positive and 197 negative tests. An import alone cannot provide a term dependency. Tests concern the listed declarations and the proofs share some preliminaries.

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
- **T39** 先由区间方程和样本推出全轴合法与等熵，然后使用 T28。恢复解析读数的入口 [Contact.profile](ROUTES.md#route-59) 排除了 T28 和两条正谱刚性引理。  
  **T39** recovers validity and constant readings before using T28. The [Contact.profile](ROUTES.md#route-59) check excludes T28 and the two alternative positive-spectrum rigidity lemmas.
- **T47–T50** 分别核验局部平移秩的实现、无界内部变量与谱矩芽的判据。**T51–T60** 包括有限采样反例、未知生成元的降维界以及已知生成元时的上下界。  
  **T47–T50** cover realization, unbounded hidden states and the moment criterion. **T51–T60** include finite counterexamples, a reduced bound for unknown generators and bounds for known generators.
- **T61–T67** 同时检验充分性与反例的依赖。T64 的解析读数变式只恢复全轴合法、精确读数与恒秩。T65 才在常数读数下给出联合误差的完整判据。  
  **T61–T67** test the dependencies for sufficiency and counterexamples. The analytic profile variant of T64 concludes validity, exact readings and constant rank. T65 gives the full joint tolerance criterion for constant readings.
- **T68–T70** 由相位共轭、实解析逆、幂和分离与紧性得到临界样本数的开盒反例。T69 分别核验任意非空开集内选点和坏集零测的阈值。T70 核验整个窗口正定时的最小数。  
  **T68–T70** use phase conjugation, analytic inversion, separation of power sums and compactness to produce a box of counterexamples at the critical count. T69 treats open-set selection and nullity of the bad set. T70 treats positive definite windows.
- **T70_extension · T70_states · T70_state_one** 在 [PaperCritical](formal/Unified/PaperCritical.lean#L51) 核对允许集、半正定及一维的全轴延拓。每个样本须同时具有合法性和共同读数。  
  **T70_extension · T70_states · T70_state_one** check global extensions for a general admissible set, semidefinite states and a valid scalar window in [PaperCritical](formal/Unified/PaperCritical.lean#L51). Each reading includes both sample validity and the common level.

在第 19 节的声明中，`∃ᶠ t in 𝓝[≠] a, P t` 表示每个去心邻域内都有满足条件的点。`∀ᶠ t in 𝓝 a, ∀ n, …` 表示一个共同邻域内的所有幂次均满足等式。量词次序决定后者能否同时给出全部谱重数。

In §19, `∃ᶠ t in 𝓝[≠] a, P t` means that each punctured neighborhood of the finite point contains a sample. The order in `∀ᶠ t in 𝓝 a, ∀ n, …` places all powers on one common neighborhood, allowing simultaneous recovery of all multiplicities.

[RoutePaths.lean](RoutePaths.lean) 对 [Audit.lean](formal/Audit.lean) 的每个必含项输出一条最短引用路径。共 775 个不同节点，最长 14 条边。排除关系须在全部传递依赖上检查。[双语路径索引](ROUTES.md)保留 Lean 自动产生的简化引理和定义中的辅助证明名，链接到对应声明。

The [bilingual index](ROUTES.md) gives a shortest dependency path for each required inclusion, with 775 distinct nodes and up to 14 edges. It retains the generated simplifier lemma and the two proof helpers, linking to their parents. Exclusions require checking the full transitive closure.

### 原稿第 17 节的实际引用 · Tracing the source proof

[ProofPaths.lean](ProofPaths.lean) · [原始输出 / Transcript](PROOF_PATHS.txt) · [按公式展开 / Browse the paths](PROOFS.md#orbit-paths)

脚本读取已编译模块，在项目声明的类型和证明项中沿常量引用广度优先搜索。每个目标先从 T28 查起，再按脚本中的入口顺序检查其他命题。在第一个可到达的入口内，列出一条边数最少的路径。同层按名字排序，长度为零表示入口本身。这里的“最少”只指编译后引用图中的边数，不能据此断定所列假设在数学上不可去掉。

The script reads the compiled modules and searches references in the types and proof terms of project declarations breadth first. It tries T28 first, then the other entries in the indicated order. For each target it prints a shortest path within the first successful search. Successors are ordered by name. Zero edges mean the entry point itself. Shortest refers to the number of edges in this graph. It says nothing about mathematical necessity of assumptions.

40 个目标中，T28 本身及 34 个实际依赖从 T28 到达。其余五个目标包括两种原始表述 `T28_source`、`T28_compact`，从前者到达的 `full_trace_iff`，独立的 T30，以及从 T37 经 `returns_iff` 到达的 `chain_iff_joined`。T28 中用有限延拓链处理返回。T30 和 T37 另行证明连续提升与拓扑刻画。40 条路径共含 67 个不同声明与 62 条不同引用边。

Of 40 targets, T28 and 34 dependencies are reached from T28. The other five are the two source formulations `T28_source` and `T28_compact`, the lemma `full_trace_iff` reached from the former, the separate T30 and the lemma `chain_iff_joined` reached from T37 via `returns_iff`. T28 works with finite continuation chains. T30 and T37 establish lifting and the topological description separately. The paths contain 67 distinct declarations and 62 distinct reference edges.

## 3　源码来源 · Source provenance

| 目录 / Directory | 模块数 / Modules | 内容 / Contents |
|---|---:|---|
| [Unified](formal/Unified/) | 444 | 统一理论证明 / Unified proofs |
| [Unified.lean](formal/Unified.lean) | 1 | 汇总导入 / Root imports |
| [SymmetryOrder](formal/SymmetryOrder/) | 36 | [第一篇原稿 / First preprint](https://github.com/beiyu252/papers/tree/aa3e8eb364126bd4de329bddc9659ed24ab9f5aa/symmetry-order/verification/formal) |
| [SymmetryOrderLaw](formal/SymmetryOrderLaw/) | 16 | [第二篇原稿 / Second preprint](https://github.com/beiyu252/papers/tree/aa3e8eb364126bd4de329bddc9659ed24ab9f5aa/symmetry-order-conservation-law/verification/formal) |

[UPSTREAM.txt](UPSTREAM.txt) 列出的 52 个源码文件与表中固定提交的 Git 对象逐一比对相同。审计、签名和两份路径脚本单独运行，不计入 497 个证明模块。

The 52 files in [UPSTREAM.txt](UPSTREAM.txt) match the Git blobs of the pinned upstream commit byte for byte. The audit, signature and two path scripts run separately from the 497 proof modules.

## 4　文稿、图和完整性 · Papers, figures and integrity

从论文根目录可执行以下两项独立检查，只需 Node.js 20 或更高版本。第一项复算十幅图、谱差与权重、三维等增益曲线、整数关系、三维重构、端点、混合公式、卡方散度以及先验和尺度积分。第二项复查 SHA-256、源码行和重放名单，并将 854 项审校记录及 501 个显示公式与两种正文逐项比对。两项检查均独立于 Lean 证明。

From the paper directory run the following independent checks with Node.js 20 or later. The first recomputes all ten figures, spectral weights, the three-dimensional constant-gain arc, the integer comparisons, the cubic example, endpoints, mixture identities, chi-squared relation and both numerical integrals. The second checks the [SHA-256 manifest](../SHA256SUMS), links, source lines, replay coverage and agreement of both manuscripts with all 854 review entries and 501 displays. Neither replaces the Lean proof check.

```shell
node verification/figures.mjs --check
node verification/check.mjs
```

图 5 示意两条提升的平移和反向拼接。图 6 对式（59）的一个周期取 513 个等距点（含两端）。脚本以 Jacobi 旋转求谱，除以 18 前把绝对值小于 $10^{-13}$ 的对角元按零处理。在四个平移参数上复核行列式恒等式（绝对容差 $10^{-11}$），并以 $10^{-12}$ 的绝对容差核对增益及熵的半周期性。严格反例见 T18 和 T36。

Figure 5 sketches translation and reversal of the lifts. Figure 6 samples one period of (59) at 513 evenly spaced points including both ends. The script uses Jacobi rotations and treats diagonal entries below $10^{-13}$ in magnitude as zero before division by 18. It tests the determinant identity at four shifts with absolute tolerance $10^{-11}$, and the gain and half-period entropy identity with tolerance $10^{-12}$. The exact counterexample is proved in T18 and T36.

图 10 在 241 个等距点绘制解析界。脚本逐点比较内部的三个界并核对比特换算。式（472）–（475）的证明在 [PaperSignal](formal/Unified/PaperSignal.lean)。

Figure 10 draws the three analytic envelopes on 241 equally spaced points. The script compares them at interior points and checks conversion to bits. See [PaperSignal](formal/Unified/PaperSignal.lean) for the proofs of (472)–(475).

图 7 验算 385 个线性解样本，只在合法区间计算二元熵。图 8 的十二维例子取 513 个时间点，把多项式读数及其导数与三角公式比较，独立求十二个本征值的平方和。公式（256）给出精确纯度差。

Figure 7 checks the linear path at 385 points and evaluates binary entropy only on the valid interval. Figure 8 samples the twelve-dimensional example at 513 times, testing the trigonometric form of the polynomial reading, the derivative at the sampled phases, and the sum of twelve squared eigenvalues. Equation (256) gives the exact purity difference.

图 9 在 513 个相位上分别用平面坐标和三角恒等式复算半径。核对四次命中的本征值 $3/4,1/4$，以及 $3\pi/2$ 处的本征值 $11/20,9/20$。开盒上的存在断言由 Lean 验证。

For Figure 9, 513 phase samples compare the plane radius with the trigonometric identity. The eigenvalues are checked at the four hits and at $3\pi/2$. The existence result for an open box of schedules is verified in Lean.

<a id="shifted"></a>

### 四个时刻的有理区间检验 · Rational interval check of the shifted times

在论文根目录，用 Python 3.10 或以上版本运行 [critical.py](critical.py)。它只使用标准库。请保留断言。  
Run [critical.py](critical.py) from the paper directory with Python 3.10 or newer. Only the standard library is needed. Leave assertions enabled.

```shell
python verification/critical.py
```

这是[第 35.13 节](../paper.md#sec-35-13)的独立复算。将四个时刻取为 $\pi(1,158,323,636)/320$。用 $q$ 表示共同的半径平方，令 $F_i=X_i^2+Y_i^2+Z_i^2-q$。待定量是 $(u,v,z,q)$。矩阵的实迹为 $T$，沿轨道 $T=1$。令 $\lambda=\ln(2)/(2\pi)$，则 $X'=-2(Y-3T)+\lambda Z$，$Y'=(X-Z)/2$，$Z'=\lambda Z$，$T'=0$，所以所有初值使用同一个实线性方程。

The [§35.13](../paper.en.md#sec-35-13) check uses $\pi(1,158,323,636)/320$. Set $F_i=X_i^2+Y_i^2+Z_i^2-q$, where $q$ is the common squared radius. Solve for $(u,v,z,q)$. Writing $T$ for the real trace, equal to one along the path, and $\lambda=\ln(2)/(2\pi)$ gives $X'=-2(Y-3T)+\lambda Z$, $Y'=(X-Z)/2$, $Z'=\lambda Z$ and $T'=0$. The real-linear equation is fixed before the initial value varies.

1. **包含区间。** 用 Machin 公式和反正切交错级数夹住 $\pi$。把三角函数约化到绝对值小于 $1/20$ 的小角，用至 14 阶的泰勒多项式及 15 阶余项界。指数的有理次幂用整数幂比较。  
   **Enclosures.** Bound $\pi$ with Machin’s identity and alternating arctangent sums. Reduce the trigonometric arguments to magnitude below $1/20$ and use degree 14 Taylor polynomials with a degree 15 remainder bound. Enclose rational powers of two by integer comparisons.
2. **存在性。** 在脚本给出的有理中心 $p$ 处取半径 $r=10^{-10}$ 的闭立方体。以 $B$ 为中心雅可比矩阵的有理近似的精确逆。残差是参数的二次多项式，故单位步长的对称差分精确等于相应偏导。脚本用差分独立检查手写雅可比矩阵，并用差分得到的区间检验 $\|BF(p)\|_\infty<10^{-12}$ 与全立方体上 $\|I-BDF\|_\infty<10^{-6}$。由于 $10^{-12}+10^{-6}r<r$，映射 $x\mapsto x-BF(x)$ 把立方体压缩到自身。不动点就是 $F$ 的零点。  
   **Existence.** Use the closed cube of radius $r=10^{-10}$ at the rational centre $p$ in the script. Let $B$ be the exact inverse of a rational approximation to the centre Jacobian. Each residual is quadratic in the parameters. Centred differences with step one therefore give exact derivatives. They check the hand Jacobian independently and provide the derivative enclosure. The checks give $\|BF(p)\|_\infty<10^{-12}$ and $\|I-BDF\|_\infty<10^{-6}$ throughout the cube for the second bound. Since $10^{-12}+10^{-6}r<r$, the map $x\mapsto x-BF(x)$ contracts the cube into itself. Its fixed point solves $F=0$.
3. **全窗口。** 在 $[0,9\pi/4]$ 上，旋转坐标的模长小于 $21/20$，增长因子小于 $9/4$。由三个坐标的一致界得半径平方小于 49，故两本征值均大于 $3/20$。在四个时刻有 $25<q<26$，在 $3\pi/2$ 处半径平方小于 2。  
   **Whole window.** On $[0,9\pi/4]$ the norm of the rotating pair is below $21/20$ and growth below $9/4$. The uniform coordinate bounds give squared radius below 49 and both eigenvalues above $3/20$. At the four times $25<q<26$. At $3\pi/2$ the squared radius is below 2.

这些具体数值的区间算术独立于 Lean 内核重放。一般维数的定理 68–70 不依赖此脚本。  
The interval arithmetic for these particular numbers is separate from Lean replay. Theorems 68–70 in arbitrary dimension do not depend on the script.


重新生成十张矢量图和两版 PDF 可使用以下命令。所用排版工具为 Typst 0.14.2。主要字体为 Libertinus Serif、New Computer Modern Math、Arial、Microsoft YaHei、SimSun、Corbel 和 DejaVu Sans Mono。字体版本可能影响换行和分页。若只需阅读，请直接使用随附的 PDF。

To regenerate the vector figures and both PDFs, run the following commands. The published editions use Typst 0.14.2 with Libertinus Serif, New Computer Modern Math, Arial, Microsoft YaHei, SimSun, Corbel and DejaVu Sans Mono. Font versions can affect line and page breaks. Use the included PDFs to read the published layout.

```shell
node verification/figures.mjs
typst compile --creation-timestamp 1798761600 paper.typ paper.pdf
typst compile --creation-timestamp 1798761600 paper.en.typ paper.en.pdf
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
