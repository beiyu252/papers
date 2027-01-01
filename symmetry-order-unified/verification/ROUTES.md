# 证明依赖的核验路径 · Verified proof dependencies

[复验 / Rebuild](README.md) · [索引 / Index](PROOFS.md) · [Audit.lean](formal/Audit.lean) · [REPLAY.txt](REPLAY.txt) · [RoutePaths.lean](RoutePaths.lean) · [ROUTE_PATHS.txt](ROUTE_PATHS.txt)

共 70 个入口，507 个要求出现的依赖，111 个指定排除项。展开各行查看从入口到依赖的路径。每个箭头都表示前一声明的证明项或类型直接引用后一声明。取一条最短路径，不表示引用途径唯一。排除项检查的是整个依赖闭包。

The 70 entries have 507 required dependencies and 111 specified exclusions. Expand a group to see one shortest path per target. Arrows follow direct references in values or types. A path need not be unique. Exclusions are tested on the whole dependency closure.

路径保留 Lean 生成的 `Incidence.residual_zero._simp_1_5`，链接指向产生它的声明。未显示的公共命名空间前缀为 `Unified.`。

The generated helper `Incidence.residual_zero._simp_1_5` links to its parent declaration. Labels omit the common prefix `Unified.`.

## 导航 · Navigation

| # | 入口 / Entry | 中文 · English | 必含 / Required | 排除 / Excluded |
|---:|---|---|---:|---:|
| 1 | [`Paper.T28`](#route-1) | [§14](../paper.md#sec-14) · [EN](../paper.en.md#sec-14) | 28 | 3 |
| 2 | [`Paper.T29`](#route-2) | [§14.1](../paper.md#sec-14-1) · [EN](../paper.en.md#sec-14-1) | 2 | 1 |
| 3 | [`Paper.T30`](#route-3) | [§15.2](../paper.md#sec-15-2) · [EN](../paper.en.md#sec-15-2) | 5 | 1 |
| 4 | [`Paper.T31`](#route-4) | [§15.5](../paper.md#sec-15-5) · [EN](../paper.en.md#sec-15-5) | 4 | 2 |
| 5 | [`Paper.T32`](#route-5) | [§17](../paper.md#sec-17) · [EN](../paper.en.md#sec-17) | 6 | 2 |
| 6 | [`Phases.loop_rigidity`](#route-6) | [§14](../paper.md#sec-14) · [EN](../paper.en.md#sec-14) | 5 | 2 |
| 7 | [`Paper.T33`](#route-7) | [§18](../paper.md#sec-18) · [EN](../paper.en.md#sec-18) | 11 | 3 |
| 8 | [`Paper.T34`](#route-8) | [§19](../paper.md#sec-19) · [EN](../paper.en.md#sec-19) | 8 | 2 |
| 9 | [`Paper.T35`](#route-9) | [§19.7](../paper.md#sec-19-7) · [EN](../paper.en.md#sec-19-7) | 8 | 4 |
| 10 | [`Paper.T36`](#route-10) | [§19.10](../paper.md#sec-19-10) · [EN](../paper.en.md#sec-19-10) | 2 | 1 |
| 11 | [`Paper.T37`](#route-11) | [§20](../paper.md#sec-20) · [EN](../paper.en.md#sec-20) | 6 | 1 |
| 12 | [`Paper.T38`](#route-12) | [§20.1](../paper.md#sec-20-1) · [EN](../paper.en.md#sec-20-1) | 7 | 2 |
| 13 | [`Paper.T28_source`](#route-13) | [§14](../paper.md#sec-14) · [EN](../paper.en.md#sec-14) | 7 | 2 |
| 14 | [`Paper.T28_compact`](#route-14) | [§14](../paper.md#sec-14) · [EN](../paper.en.md#sec-14) | 10 | 2 |
| 15 | [`Paper.T39`](#route-15) | [§21](../paper.md#sec-21) · [EN](../paper.en.md#sec-21) | 13 | 2 |
| 16 | [`Paper.T39_samples`](#route-16) | [§21](../paper.md#sec-21) · [EN](../paper.en.md#sec-21) | 13 | 2 |
| 17 | [`Paper.T39_bounded`](#route-17) | [§21](../paper.md#sec-21) · [EN](../paper.en.md#sec-21) | 5 | 1 |
| 18 | [`Paper.T40`](#route-18) | [§22](../paper.md#sec-22) · [EN](../paper.en.md#sec-22) | 8 | 2 |
| 19 | [`Paper.T40_local`](#route-19) | [§22](../paper.md#sec-22) · [EN](../paper.en.md#sec-22) | 4 | 1 |
| 20 | [`Paper.T41`](#route-20) | [§22.4](../paper.md#sec-22-4) · [EN](../paper.en.md#sec-22-4) | 6 | 1 |
| 21 | [`Paper.T42`](#route-21) | [§23](../paper.md#sec-23) · [EN](../paper.en.md#sec-23) | 4 | 3 |
| 22 | [`Paper.T43`](#route-22) | [§23.1](../paper.md#sec-23-1) · [EN](../paper.en.md#sec-23-1) | 3 | 2 |
| 23 | [`Paper.T43_linear`](#route-23) | [§23.1](../paper.md#sec-23-1) · [EN](../paper.en.md#sec-23-1) | 4 | 1 |
| 24 | [`Paper.T44`](#route-24) | [§23.2](../paper.md#sec-23-2) · [EN](../paper.en.md#sec-23-2) | 4 | 1 |
| 25 | [`Paper.T45`](#route-25) | [§24](../paper.md#sec-24) · [EN](../paper.en.md#sec-24) | 4 | 1 |
| 26 | [`Paper.T46`](#route-26) | [§24.2](../paper.md#sec-24-2) · [EN](../paper.en.md#sec-24-2) | 6 | 1 |
| 27 | [`Paper.T47`](#route-27) | [§25](../paper.md#sec-25) · [EN](../paper.en.md#sec-25) | 9 | 2 |
| 28 | [`Paper.T48`](#route-28) | [§25.3](../paper.md#sec-25-3) · [EN](../paper.en.md#sec-25-3) | 7 | 2 |
| 29 | [`Paper.T48_family`](#route-29) | [§25.3](../paper.md#sec-25-3) · [EN](../paper.en.md#sec-25-3) | 4 | 1 |
| 30 | [`Paper.T49`](#route-30) | [§26](../paper.md#sec-26) · [EN](../paper.en.md#sec-26) | 10 | 3 |
| 31 | [`Paper.T50`](#route-31) | [§26.3](../paper.md#sec-26-3) · [EN](../paper.en.md#sec-26-3) | 5 | 2 |
| 32 | [`Paper.T51`](#route-32) | [§27](../paper.md#sec-27) · [EN](../paper.en.md#sec-27) | 12 | 1 |
| 33 | [`Paper.T52`](#route-33) | [§27.1](../paper.md#sec-27-1) · [EN](../paper.en.md#sec-27-1) | 7 | 1 |
| 34 | [`Paper.T53`](#route-34) | [§28](../paper.md#sec-28) · [EN](../paper.en.md#sec-28) | 10 | 2 |
| 35 | [`Paper.T54`](#route-35) | [§29](../paper.md#sec-29) · [EN](../paper.en.md#sec-29) | 7 | 1 |
| 36 | [`Paper.T55`](#route-36) | [§30](../paper.md#sec-30) · [EN](../paper.en.md#sec-30) | 11 | 1 |
| 37 | [`Paper.T55_refined`](#route-37) | [§30](../paper.md#sec-30) · [EN](../paper.en.md#sec-30) | 14 | 1 |
| 38 | [`Paper.T56`](#route-38) | [§30.4](../paper.md#sec-30-4) · [EN](../paper.en.md#sec-30-4) | 7 | 1 |
| 39 | [`Paper.T57`](#route-39) | [§31](../paper.md#sec-31) · [EN](../paper.en.md#sec-31) | 8 | 1 |
| 40 | [`Paper.T58`](#route-40) | [§31](../paper.md#sec-31) · [EN](../paper.en.md#sec-31) | 5 | 1 |
| 41 | [`Paper.T59`](#route-41) | [§31.3](../paper.md#sec-31-3) · [EN](../paper.en.md#sec-31-3) | 5 | 1 |
| 42 | [`Paper.T60`](#route-42) | [§31.4](../paper.md#sec-31-4) · [EN](../paper.en.md#sec-31-4) | 7 | 1 |
| 43 | [`Window.analytic_only`](#route-43) | [§23.3](../paper.md#sec-23-3) · [EN](../paper.en.md#sec-23-3) | 2 | 1 |
| 44 | [`ShortExamples.finite_lifetime`](#route-44) | [§21.3](../paper.md#sec-21-3) · [EN](../paper.en.md#sec-21-3) | 1 | 1 |
| 45 | [`ShortExamples.strict`](#route-45) | [§25.4](../paper.md#sec-25-4) · [EN](../paper.en.md#sec-25-4) | 4 | 1 |
| 46 | [`Paper.T61`](#route-46) | [§32](../paper.md#sec-32) · [EN](../paper.en.md#sec-32) | 9 | 1 |
| 47 | [`Paper.T61_sequence`](#route-47) | [§32](../paper.md#sec-32) · [EN](../paper.en.md#sec-32) | 1 | 1 |
| 48 | [`Paper.T62`](#route-48) | [§32.2](../paper.md#sec-32-2) · [EN](../paper.en.md#sec-32-2) | 14 | 1 |
| 49 | [`Paper.T63`](#route-49) | [§33](../paper.md#sec-33) · [EN](../paper.en.md#sec-33) | 9 | 1 |
| 50 | [`Paper.T64`](#route-50) | [§33.2](../paper.md#sec-33-2) · [EN](../paper.en.md#sec-33-2) | 12 | 1 |
| 51 | [`Paper.T64_hidden`](#route-51) | [§33.2](../paper.md#sec-33-2) · [EN](../paper.en.md#sec-33-2) | 7 | 1 |
| 52 | [`Paper.T64_profile`](#route-52) | [§33.2](../paper.md#sec-33-2) · [EN](../paper.en.md#sec-33-2) | 5 | 1 |
| 53 | [`Paper.T65`](#route-53) | [§34](../paper.md#sec-34) · [EN](../paper.en.md#sec-34) | 12 | 1 |
| 54 | [`Paper.T65_pair`](#route-54) | [§34](../paper.md#sec-34) · [EN](../paper.en.md#sec-34) | 7 | 1 |
| 55 | [`Paper.T66`](#route-55) | [§34.1](../paper.md#sec-34-1) · [EN](../paper.en.md#sec-34-1) | 6 | 1 |
| 56 | [`Paper.T67`](#route-56) | [§34.2](../paper.md#sec-34-2) · [EN](../paper.en.md#sec-34-2) | 3 | 1 |
| 57 | [`Paper.T67_positive`](#route-57) | [§34.2](../paper.md#sec-34-2) · [EN](../paper.en.md#sec-34-2) | 3 | 1 |
| 58 | [`Paper.T67_power`](#route-58) | [§34.2](../paper.md#sec-34-2) · [EN](../paper.en.md#sec-34-2) | 3 | 1 |
| 59 | [`Contact.profile`](#route-59) | [§22.2](../paper.md#sec-22-2) · [EN](../paper.en.md#sec-22-2) | 7 | 4 |
| 60 | [`Window.compact_samples`](#route-60) | [§23.2](../paper.md#sec-23-2) · [EN](../paper.en.md#sec-23-2) | 6 | 1 |
| 61 | [`Paper.T68`](#route-61) | [§35](../paper.md#sec-35) · [EN](../paper.en.md#sec-35) | 29 | 2 |
| 62 | [`Paper.T69`](#route-62) | [§35.1](../paper.md#sec-35-1) · [EN](../paper.en.md#sec-35-1) | 9 | 3 |
| 63 | [`Paper.T69_minimum`](#route-63) | [§35.1](../paper.md#sec-35-1) · [EN](../paper.en.md#sec-35-1) | 5 | 2 |
| 64 | [`Paper.T70`](#route-64) | [§35.1](../paper.md#sec-35-1) · [EN](../paper.en.md#sec-35-1) | 5 | 2 |
| 65 | [`Paper.T70_one`](#route-65) | [§35.1](../paper.md#sec-35-1) · [EN](../paper.en.md#sec-35-1) | 3 | 3 |
| 66 | [`Paper.T70_extension`](#route-66) | [§35.1](../paper.md#sec-35-1) · [EN](../paper.en.md#sec-35-1) | 5 | 2 |
| 67 | [`Paper.T70_states`](#route-67) | [§35.1](../paper.md#sec-35-1) · [EN](../paper.en.md#sec-35-1) | 5 | 2 |
| 68 | [`Paper.T70_state_one`](#route-68) | [§35.1](../paper.md#sec-35-1) · [EN](../paper.en.md#sec-35-1) | 3 | 2 |
| 69 | [`SharpSamples.bad_open`](#route-69) | [§35.9](../paper.md#sec-35-9) · [EN](../paper.en.md#sec-35-9) | 18 | 2 |
| 70 | [`SharpSamples.sharp_volume`](#route-70) | [§35.1](../paper.md#sec-35-1) · [EN](../paper.en.md#sec-35-1) | 3 | 2 |

<a id="route-1"></a>

### 1 · [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22)

排除 / Excluded　[`Germs.rigidity`](formal/Unified/GermRigidity.lean#L51) · [`ProductParameter.rigidity`](formal/Unified/LoopFisher.lean#L51) · [`EntropyOrbit.accumulating`](formal/Unified/OrbitLevelSets.lean#L58)

<details>
<summary>展开路径 · Show paths (28)</summary>

**1.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18)

**2.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Phases.from_criterion`](formal/Unified/EntropyCircles.lean#L43) → [`Phases.expansion`](formal/Unified/MatrixPhases.lean#L29)

**3.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Phases.from_criterion`](formal/Unified/EntropyCircles.lean#L43) → [`Phases.expansion`](formal/Unified/MatrixPhases.lean#L29) → [`Phases.expand`](formal/Unified/Oscillations.lean#L55) → [`BoundedChain.finite_modes`](formal/Unified/BoundedModes.lean#L43) → [`BoundedChain.no_chain`](formal/Unified/BoundedModes.lean#L16) → [`BoundedChain.reflection`](formal/Unified/BoundedChain.lean#L35)

**4.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Phases.from_criterion`](formal/Unified/EntropyCircles.lean#L43) → [`Phases.phase_moments`](formal/Unified/EntropyCircles.lean#L31) → [`Phases.moments_of_circles`](formal/Unified/EntropyCircles.lean#L19) → [`Phases.reaches`](formal/Unified/PhaseReduction.lean#L15)

**5.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Phases.from_criterion`](formal/Unified/EntropyCircles.lean#L43) → [`Phases.phase_moments`](formal/Unified/EntropyCircles.lean#L31) → [`Phases.moments_of_circles`](formal/Unified/EntropyCircles.lean#L19) → [`Phases.reaches`](formal/Unified/PhaseReduction.lean#L15) → [`Phases.impossible`](formal/Unified/FiniteTranslates.lean#L28)

**6.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Phases.from_criterion`](formal/Unified/EntropyCircles.lean#L43) → [`Phases.phase_moments`](formal/Unified/EntropyCircles.lean#L31) → [`Phases.transfer`](formal/Unified/PhaseReduction.lean#L46)

**7.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Phases.from_criterion`](formal/Unified/EntropyCircles.lean#L43) → [`Phases.phase_moments`](formal/Unified/EntropyCircles.lean#L31) → [`Phases.moments_of_circles`](formal/Unified/EntropyCircles.lean#L19) → [`Phases.circle_of`](formal/Unified/LaurentCircle.lean#L55) → [`TimeContinuation.via_criterion`](formal/Unified/TimeContinuation.lean#L38) → [`SpectralChart.select`](formal/Unified/LocalBranches.lean#L38)

**8.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Phases.from_criterion`](formal/Unified/EntropyCircles.lean#L43) → [`Phases.phase_moments`](formal/Unified/EntropyCircles.lean#L31) → [`Phases.moments_of_circles`](formal/Unified/EntropyCircles.lean#L19) → [`Phases.circle_of`](formal/Unified/LaurentCircle.lean#L55) → [`TimeContinuation.via_criterion`](formal/Unified/TimeContinuation.lean#L38) → [`DeterminantGerm.algebraic`](formal/Unified/DeterminantGerm.lean#L63)

**9.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Phases.from_criterion`](formal/Unified/EntropyCircles.lean#L43) → [`Phases.phase_moments`](formal/Unified/EntropyCircles.lean#L31) → [`Phases.moments_of_circles`](formal/Unified/EntropyCircles.lean#L19) → [`Phases.circle_of`](formal/Unified/LaurentCircle.lean#L55) → [`TimeContinuation.via_criterion`](formal/Unified/TimeContinuation.lean#L38) → [`TimeContinuation.continue_spectrum`](formal/Unified/TimeContinuation.lean#L23)

**10.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Monodromy.rigidity`](formal/Unified/MonodromyRigidity.lean#L16)

**11.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Monodromy.rigidity`](formal/Unified/MonodromyRigidity.lean#L16) → [`Monodromy.positive_arc`](formal/Unified/CircleProducts.lean#L16)

**12.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Monodromy.rigidity`](formal/Unified/MonodromyRigidity.lean#L16) → [`Monodromy.positive_arc`](formal/Unified/CircleProducts.lean#L16) → [`Monodromy.positive_points`](formal/Unified/PeriodSpace.lean#L60)

**13.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Monodromy.rigidity`](formal/Unified/MonodromyRigidity.lean#L16) → [`Monodromy.positive_arc`](formal/Unified/CircleProducts.lean#L16) → [`Monodromy.positive_points`](formal/Unified/PeriodSpace.lean#L60) → [`Monodromy.simultaneous_relations`](formal/Unified/PeriodSpace.lean#L31)

**14.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Monodromy.rigidity`](formal/Unified/MonodromyRigidity.lean#L16) → [`Monodromy.positive_arc`](formal/Unified/CircleProducts.lean#L16) → [`Monodromy.positive_points`](formal/Unified/PeriodSpace.lean#L60) → [`Monodromy.simultaneous_relations`](formal/Unified/PeriodSpace.lean#L31) → [`Monodromy.period_relation`](formal/Unified/EntropyPeriod.lean#L56)

**15.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Monodromy.rigidity`](formal/Unified/MonodromyRigidity.lean#L16) → [`Monodromy.positive_arc`](formal/Unified/CircleProducts.lean#L16) → [`ProductParameter.enter`](formal/Unified/RealSheet.lean#L14) → [`BranchModel.log_chart`](formal/Unified/HolomorphicRoot.lean#L64)

**16.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Monodromy.rigidity`](formal/Unified/MonodromyRigidity.lean#L16) → [`Monodromy.positive_arc`](formal/Unified/CircleProducts.lean#L16) → [`Monodromy.positive_points`](formal/Unified/PeriodSpace.lean#L60) → [`Monodromy.simultaneous_products`](formal/Unified/PeriodSpace.lean#L41) → [`Monodromy.on_chain`](formal/Unified/ClosedProducts.lean#L42) → [`Monodromy.finite_choices`](formal/Unified/ClosedProducts.lean#L21) → [`Monodromy.branchPoly_constant`](formal/Unified/ClosedProducts.lean#L17)

**17.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Monodromy.rigidity`](formal/Unified/MonodromyRigidity.lean#L16) → [`Monodromy.positive_arc`](formal/Unified/CircleProducts.lean#L16) → [`Monodromy.positive_points`](formal/Unified/PeriodSpace.lean#L60) → [`Monodromy.simultaneous_products`](formal/Unified/PeriodSpace.lean#L41) → [`Monodromy.on_chain`](formal/Unified/ClosedProducts.lean#L42) → [`Monodromy.finite_choices`](formal/Unified/ClosedProducts.lean#L21) → [`Monodromy.branchPoly_constant`](formal/Unified/ClosedProducts.lean#L17) → [`Monodromy.value_constant`](formal/Unified/SphereExtension.lean#L69) → [`Monodromy.analytic_value`](formal/Unified/ReachablePolynomial.lean#L52) → [`Monodromy.Region.frame`](formal/Unified/TupleEnumeration.lean#L37) → [`Monodromy.lift_convex`](formal/Unified/ConvexLift.lean#L16)

**18.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Monodromy.rigidity`](formal/Unified/MonodromyRigidity.lean#L16) → [`Monodromy.positive_arc`](formal/Unified/CircleProducts.lean#L16) → [`Monodromy.positive_points`](formal/Unified/PeriodSpace.lean#L60) → [`Monodromy.simultaneous_products`](formal/Unified/PeriodSpace.lean#L41) → [`Monodromy.on_chain`](formal/Unified/ClosedProducts.lean#L42) → [`Monodromy.finite_choices`](formal/Unified/ClosedProducts.lean#L21) → [`Monodromy.branchPoly_constant`](formal/Unified/ClosedProducts.lean#L17) → [`Monodromy.value_constant`](formal/Unified/SphereExtension.lean#L69) → [`Monodromy.finite_center`](formal/Unified/SphereExtension.lean#L41) → [`Monodromy.puncture_limit`](formal/Unified/BranchLimits.lean#L51) → [`Monodromy.covered_unit`](formal/Unified/PunctureUnit.lean#L52) → [`Monodromy.first_return`](formal/Unified/FiniteReturn.lean#L55)

**19.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Monodromy.rigidity`](formal/Unified/MonodromyRigidity.lean#L16) → [`Monodromy.positive_arc`](formal/Unified/CircleProducts.lean#L16) → [`Monodromy.positive_points`](formal/Unified/PeriodSpace.lean#L60) → [`Monodromy.simultaneous_products`](formal/Unified/PeriodSpace.lean#L41) → [`Monodromy.on_chain`](formal/Unified/ClosedProducts.lean#L42) → [`Monodromy.finite_choices`](formal/Unified/ClosedProducts.lean#L21) → [`Monodromy.branchPoly_constant`](formal/Unified/ClosedProducts.lean#L17) → [`Monodromy.value_constant`](formal/Unified/SphereExtension.lean#L69) → [`Monodromy.finite_center`](formal/Unified/SphereExtension.lean#L41) → [`Monodromy.puncture_limit`](formal/Unified/BranchLimits.lean#L51) → [`Monodromy.covered_unit`](formal/Unified/PunctureUnit.lean#L52) → [`Monodromy.root_after_power`](formal/Unified/PunctureUnit.lean#L16) → [`Monodromy.Repeats.holomorphic`](formal/Unified/PowerDescent.lean#L64)

**20.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Monodromy.rigidity`](formal/Unified/MonodromyRigidity.lean#L16) → [`Monodromy.positive_arc`](formal/Unified/CircleProducts.lean#L16) → [`Monodromy.positive_points`](formal/Unified/PeriodSpace.lean#L60) → [`Monodromy.simultaneous_products`](formal/Unified/PeriodSpace.lean#L41) → [`Monodromy.on_chain`](formal/Unified/ClosedProducts.lean#L42) → [`Monodromy.finite_choices`](formal/Unified/ClosedProducts.lean#L21) → [`Monodromy.branchPoly_constant`](formal/Unified/ClosedProducts.lean#L17) → [`Monodromy.value_constant`](formal/Unified/SphereExtension.lean#L69) → [`Monodromy.finite_center`](formal/Unified/SphereExtension.lean#L41) → [`Monodromy.puncture_limit`](formal/Unified/BranchLimits.lean#L51) → [`Monodromy.covered_unit`](formal/Unified/PunctureUnit.lean#L52) → [`Monodromy.root_after_power`](formal/Unified/PunctureUnit.lean#L16) → [`Monodromy.algebraic_pole`](formal/Unified/MeromorphicRoots.lean#L64)

**21.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Monodromy.rigidity`](formal/Unified/MonodromyRigidity.lean#L16) → [`Monodromy.positive_arc`](formal/Unified/CircleProducts.lean#L16) → [`Monodromy.positive_points`](formal/Unified/PeriodSpace.lean#L60) → [`Monodromy.simultaneous_products`](formal/Unified/PeriodSpace.lean#L41) → [`Monodromy.on_chain`](formal/Unified/ClosedProducts.lean#L42) → [`Monodromy.finite_choices`](formal/Unified/ClosedProducts.lean#L21) → [`Monodromy.branchPoly_constant`](formal/Unified/ClosedProducts.lean#L17) → [`Monodromy.value_constant`](formal/Unified/SphereExtension.lean#L69) → [`Monodromy.finite_center`](formal/Unified/SphereExtension.lean#L41) → [`Monodromy.puncture_limit`](formal/Unified/BranchLimits.lean#L51) → [`Monodromy.covered_unit`](formal/Unified/PunctureUnit.lean#L52) → [`Monodromy.unit_after_power`](formal/Unified/PunctureUnit.lean#L34) → [`Monodromy.order_zero`](formal/Unified/LogOrder.lean#L50)

**22.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Monodromy.rigidity`](formal/Unified/MonodromyRigidity.lean#L16) → [`Monodromy.positive_arc`](formal/Unified/CircleProducts.lean#L16) → [`Monodromy.positive_points`](formal/Unified/PeriodSpace.lean#L60) → [`Monodromy.simultaneous_products`](formal/Unified/PeriodSpace.lean#L41) → [`Monodromy.on_chain`](formal/Unified/ClosedProducts.lean#L42) → [`Monodromy.finite_choices`](formal/Unified/ClosedProducts.lean#L21) → [`Monodromy.branchPoly_constant`](formal/Unified/ClosedProducts.lean#L17) → [`Monodromy.value_constant`](formal/Unified/SphereExtension.lean#L69) → [`Monodromy.finite_center`](formal/Unified/SphereExtension.lean#L41) → [`Monodromy.puncture_limit`](formal/Unified/BranchLimits.lean#L51)

**23.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Monodromy.rigidity`](formal/Unified/MonodromyRigidity.lean#L16) → [`Monodromy.positive_arc`](formal/Unified/CircleProducts.lean#L16) → [`Monodromy.positive_points`](formal/Unified/PeriodSpace.lean#L60) → [`Monodromy.simultaneous_products`](formal/Unified/PeriodSpace.lean#L41) → [`Monodromy.on_chain`](formal/Unified/ClosedProducts.lean#L42) → [`Monodromy.finite_choices`](formal/Unified/ClosedProducts.lean#L21) → [`Monodromy.branchPoly_constant`](formal/Unified/ClosedProducts.lean#L17) → [`Monodromy.value_constant`](formal/Unified/SphereExtension.lean#L69) → [`Monodromy.infinite_center`](formal/Unified/SphereExtension.lean#L56)

**24.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Monodromy.rigidity`](formal/Unified/MonodromyRigidity.lean#L16) → [`Monodromy.positive_arc`](formal/Unified/CircleProducts.lean#L16) → [`Monodromy.positive_points`](formal/Unified/PeriodSpace.lean#L60) → [`Monodromy.simultaneous_products`](formal/Unified/PeriodSpace.lean#L41) → [`Monodromy.on_chain`](formal/Unified/ClosedProducts.lean#L42) → [`Monodromy.finite_choices`](formal/Unified/ClosedProducts.lean#L21) → [`Monodromy.branchPoly_constant`](formal/Unified/ClosedProducts.lean#L17) → [`Monodromy.value_constant`](formal/Unified/SphereExtension.lean#L69) → [`Monodromy.sphere`](formal/Unified/SphereExtension.lean#L14)

**25.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Monodromy.rigidity`](formal/Unified/MonodromyRigidity.lean#L16) → [`Monodromy.positive_arc`](formal/Unified/CircleProducts.lean#L16) → [`Monodromy.positive_points`](formal/Unified/PeriodSpace.lean#L60) → [`IntegralSpace.separate`](formal/Unified/PeriodPairing.lean#L45) → [`IntegralSpace.log_difference`](formal/Unified/PeriodPairing.lean#L35) → [`IntegralSpace.integral_span`](formal/Unified/IntegralOrthogonal.lean#L68)

**26.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Monodromy.rigidity`](formal/Unified/MonodromyRigidity.lean#L16) → [`Monodromy.positive_arc`](formal/Unified/CircleProducts.lean#L16) → [`Monodromy.positive_points`](formal/Unified/PeriodSpace.lean#L60) → [`IntegralSpace.separate`](formal/Unified/PeriodPairing.lean#L45) → [`IntegralSpace.log_difference`](formal/Unified/PeriodPairing.lean#L35) → [`IntegralSpace.twice`](formal/Unified/PeriodPairing.lean#L16)

**27.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Monodromy.rigidity`](formal/Unified/MonodromyRigidity.lean#L16) → [`Monodromy.positive_arc`](formal/Unified/CircleProducts.lean#L16) → [`Monodromy.positive_points`](formal/Unified/PeriodSpace.lean#L60) → [`IntegralSpace.separate`](formal/Unified/PeriodPairing.lean#L45) → [`IntegralSpace.log_difference`](formal/Unified/PeriodPairing.lean#L35)

**28.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Monodromy.rigidity`](formal/Unified/MonodromyRigidity.lean#L16) → [`Monodromy.positive_arc`](formal/Unified/CircleProducts.lean#L16) → [`Monodromy.positive_points`](formal/Unified/PeriodSpace.lean#L60) → [`IntegralSpace.separate`](formal/Unified/PeriodPairing.lean#L45) → [`Monodromy.strict_pairing`](formal/Unified/StrictLogPairing.lean#L22)

</details>

<a id="route-2"></a>

### 2 · [`Paper.T29`](formal/Unified/PaperOrbit.lean#L34)

排除 / Excluded　[`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18)

<details>
<summary>展开路径 · Show paths (2)</summary>

**29.** [`Paper.T29`](formal/Unified/PaperOrbit.lean#L34) → [`EntropyOrbit.family`](formal/Unified/EntropyOrbit.lean#L48)

**30.** [`Paper.T29`](formal/Unified/PaperOrbit.lean#L34) → [`EntropyOrbit.family`](formal/Unified/EntropyOrbit.lean#L48) → [`EntropyOrbit.rigidity`](formal/Unified/EntropyOrbit.lean#L27) → [`EntropyOrbit.uncountable`](formal/Unified/EntropyOrbit.lean#L16)

</details>

<a id="route-3"></a>

### 3 · [`Paper.T30`](formal/Unified/PaperOrbit.lean#L42)

排除 / Excluded　[`Monodromy.order_zero`](formal/Unified/LogOrder.lean#L50)

<details>
<summary>展开路径 · Show paths (5)</summary>

**31.** [`Paper.T30`](formal/Unified/PaperOrbit.lean#L42) → [`Monodromy.unique_path`](formal/Unified/UniquePathLift.lean#L52)

**32.** [`Paper.T30`](formal/Unified/PaperOrbit.lean#L42) → [`Monodromy.FollowsLog.germs`](formal/Unified/UniquePathLift.lean#L37)

**33.** [`Paper.T30`](formal/Unified/PaperOrbit.lean#L42) → [`Monodromy.unique_path`](formal/Unified/UniquePathLift.lean#L52) → [`Monodromy.FollowsLog.unique`](formal/Unified/UniquePathLift.lean#L21)

**34.** [`Paper.T30`](formal/Unified/PaperOrbit.lean#L42) → [`Monodromy.unique_path`](formal/Unified/UniquePathLift.lean#L52) → [`Monodromy.path_lift`](formal/Unified/PathLifting.lean#L56)

**35.** [`Paper.T30`](formal/Unified/PaperOrbit.lean#L42) → [`Monodromy.FollowsLog.germs`](formal/Unified/UniquePathLift.lean#L37) → [`Monodromy.Good.disk`](formal/Unified/RegularDisks.lean#L32) → [`BranchModel.neighborhood`](formal/Unified/RootNeighborhood.lean#L50)

</details>

<a id="route-4"></a>

### 4 · [`Paper.T31`](formal/Unified/PaperOrbit.lean#L51)

排除 / Excluded　[`ProductParameter.rigidity`](formal/Unified/LoopFisher.lean#L51) · [`Germs.rigidity`](formal/Unified/GermRigidity.lean#L51)

<details>
<summary>展开路径 · Show paths (4)</summary>

**36.** [`Paper.T31`](formal/Unified/PaperOrbit.lean#L51) → [`Monodromy.period_relation`](formal/Unified/EntropyPeriod.lean#L56)

**37.** [`Paper.T31`](formal/Unified/PaperOrbit.lean#L51) → [`Monodromy.on_chain`](formal/Unified/ClosedProducts.lean#L42)

**38.** [`Paper.T31`](formal/Unified/PaperOrbit.lean#L51) → [`Monodromy.on_chain`](formal/Unified/ClosedProducts.lean#L42) → [`Monodromy.finite_choices`](formal/Unified/ClosedProducts.lean#L21) → [`Monodromy.branchPoly_constant`](formal/Unified/ClosedProducts.lean#L17) → [`Monodromy.value_constant`](formal/Unified/SphereExtension.lean#L69) → [`Monodromy.finite_center`](formal/Unified/SphereExtension.lean#L41) → [`Monodromy.puncture_limit`](formal/Unified/BranchLimits.lean#L51) → [`Monodromy.covered_unit`](formal/Unified/PunctureUnit.lean#L52) → [`Monodromy.unit_after_power`](formal/Unified/PunctureUnit.lean#L34) → [`Monodromy.order_zero`](formal/Unified/LogOrder.lean#L50)

**39.** [`Paper.T31`](formal/Unified/PaperOrbit.lean#L51) → [`Monodromy.on_chain`](formal/Unified/ClosedProducts.lean#L42) → [`Monodromy.finite_choices`](formal/Unified/ClosedProducts.lean#L21) → [`Monodromy.branchPoly_constant`](formal/Unified/ClosedProducts.lean#L17)

</details>

<a id="route-5"></a>

### 5 · [`Paper.T32`](formal/Unified/PaperOrbit.lean#L60)

排除 / Excluded　[`Monodromy.order_zero`](formal/Unified/LogOrder.lean#L50) · [`LogObstruction.no_primitive`](formal/Unified/LogObstruction.lean#L45)

<details>
<summary>展开路径 · Show paths (6)</summary>

**40.** [`Paper.T32`](formal/Unified/PaperOrbit.lean#L60) → [`ProductParameter.rigidity`](formal/Unified/LoopFisher.lean#L51)

**41.** [`Paper.T32`](formal/Unified/PaperOrbit.lean#L60) → [`ProductParameter.rigidity`](formal/Unified/LoopFisher.lean#L51) → [`ProductParameter.constant_product`](formal/Unified/ConstantProducts.lean#L65)

**42.** [`Paper.T32`](formal/Unified/PaperOrbit.lean#L60) → [`ProductParameter.rigidity`](formal/Unified/LoopFisher.lean#L51) → [`ProductParameter.constant_product`](formal/Unified/ConstantProducts.lean#L65) → [`ProductParameter.obstruction`](formal/Unified/ConstantProducts.lean#L29)

**43.** [`Paper.T32`](formal/Unified/PaperOrbit.lean#L60) → [`ProductParameter.rigidity`](formal/Unified/LoopFisher.lean#L51) → [`ProductParameter.constant_product`](formal/Unified/ConstantProducts.lean#L65) → [`ProductParameter.obstruction`](formal/Unified/ConstantProducts.lean#L29) → [`LogPeriods.loop`](formal/Unified/ClosedLoop.lean#L44)

**44.** [`Paper.T32`](formal/Unified/PaperOrbit.lean#L60) → [`ProductParameter.rigidity`](formal/Unified/LoopFisher.lean#L51) → [`ProductParameter.constant_product`](formal/Unified/ConstantProducts.lean#L65) → [`ProductParameter.obstruction`](formal/Unified/ConstantProducts.lean#L29) → [`LogPeriods.loop`](formal/Unified/ClosedLoop.lean#L44) → [`LogPeriods.finite_heights`](formal/Unified/LogPeriods.lean#L81)

**45.** [`Paper.T32`](formal/Unified/PaperOrbit.lean#L60) → [`ProductParameter.rigidity`](formal/Unified/LoopFisher.lean#L51) → [`ProductParameter.fisher`](formal/Unified/LoopFisher.lean#L32)

</details>

<a id="route-6"></a>

### 6 · [`Phases.loop_rigidity`](formal/Unified/LoopOrbit.lean#L23)

排除 / Excluded　[`Monodromy.rigidity`](formal/Unified/MonodromyRigidity.lean#L16) · [`Germs.rigidity`](formal/Unified/GermRigidity.lean#L51)

<details>
<summary>展开路径 · Show paths (5)</summary>

**46.** [`Phases.loop_rigidity`](formal/Unified/LoopOrbit.lean#L23) → [`Phases.from_criterion`](formal/Unified/EntropyCircles.lean#L43) → [`Phases.expansion`](formal/Unified/MatrixPhases.lean#L29)

**47.** [`Phases.loop_rigidity`](formal/Unified/LoopOrbit.lean#L23) → [`Phases.from_criterion`](formal/Unified/EntropyCircles.lean#L43) → [`Phases.phase_moments`](formal/Unified/EntropyCircles.lean#L31) → [`Phases.moments_of_circles`](formal/Unified/EntropyCircles.lean#L19) → [`Phases.reaches`](formal/Unified/PhaseReduction.lean#L15)

**48.** [`Phases.loop_rigidity`](formal/Unified/LoopOrbit.lean#L23) → [`ProductParameter.rigidity`](formal/Unified/LoopFisher.lean#L51)

**49.** [`Phases.loop_rigidity`](formal/Unified/LoopOrbit.lean#L23) → [`ProductParameter.rigidity`](formal/Unified/LoopFisher.lean#L51) → [`ProductParameter.constant_product`](formal/Unified/ConstantProducts.lean#L65) → [`ProductParameter.obstruction`](formal/Unified/ConstantProducts.lean#L29) → [`LogPeriods.loop`](formal/Unified/ClosedLoop.lean#L44)

**50.** [`Phases.loop_rigidity`](formal/Unified/LoopOrbit.lean#L23) → [`Phases.from_criterion`](formal/Unified/EntropyCircles.lean#L43) → [`Phases.phase_moments`](formal/Unified/EntropyCircles.lean#L31) → [`Phases.moments_of_circles`](formal/Unified/EntropyCircles.lean#L19) → [`Phases.circle_of`](formal/Unified/LaurentCircle.lean#L55) → [`TimeContinuation.via_criterion`](formal/Unified/TimeContinuation.lean#L38)

</details>

<a id="route-7"></a>

### 7 · [`Paper.T33`](formal/Unified/PaperOrbit.lean#L65)

排除 / Excluded　[`Monodromy.order_zero`](formal/Unified/LogOrder.lean#L50) · [`LogPeriods.loop`](formal/Unified/ClosedLoop.lean#L44) · [`Splitting.analytic_splitting`](formal/Unified/AnalyticSplitting.lean#L15)

<details>
<summary>展开路径 · Show paths (11)</summary>

**51.** [`Paper.T33`](formal/Unified/PaperOrbit.lean#L65) → [`EntropyOrbit.uncountable`](formal/Unified/EntropyOrbit.lean#L16)

**52.** [`Paper.T33`](formal/Unified/PaperOrbit.lean#L65) → [`EntropyOrbit.uncountable`](formal/Unified/EntropyOrbit.lean#L16) → [`TimeContinuation.natural_entropy`](formal/Unified/TimeContinuation.lean#L74) → [`TimeContinuation.via_criterion`](formal/Unified/TimeContinuation.lean#L38) → [`SpectralChart.select`](formal/Unified/LocalBranches.lean#L38)

**53.** [`Paper.T33`](formal/Unified/PaperOrbit.lean#L65) → [`EntropyOrbit.uncountable`](formal/Unified/EntropyOrbit.lean#L16) → [`TimeContinuation.natural_entropy`](formal/Unified/TimeContinuation.lean#L74) → [`Germs.rigidity`](formal/Unified/GermRigidity.lean#L51)

**54.** [`Paper.T33`](formal/Unified/PaperOrbit.lean#L65) → [`EntropyOrbit.uncountable`](formal/Unified/EntropyOrbit.lean#L16) → [`TimeContinuation.natural_entropy`](formal/Unified/TimeContinuation.lean#L74) → [`Germs.rigidity`](formal/Unified/GermRigidity.lean#L51) → [`Germs.positive_rigidity`](formal/Unified/GermRigidity.lean#L36) → [`Germs.real_fisher`](formal/Unified/GermRigidity.lean#L27)

**55.** [`Paper.T33`](formal/Unified/PaperOrbit.lean#L65) → [`EntropyOrbit.uncountable`](formal/Unified/EntropyOrbit.lean#L16) → [`TimeContinuation.natural_entropy`](formal/Unified/TimeContinuation.lean#L74) → [`Germs.rigidity`](formal/Unified/GermRigidity.lean#L51) → [`AlgebraicModes.fisher`](formal/Unified/FisherIdentity.lean#L34)

**56.** [`Paper.T33`](formal/Unified/PaperOrbit.lean#L65) → [`EntropyOrbit.uncountable`](formal/Unified/EntropyOrbit.lean#L16) → [`TimeContinuation.natural_entropy`](formal/Unified/TimeContinuation.lean#L74) → [`Germs.rigidity`](formal/Unified/GermRigidity.lean#L51) → [`AlgebraicModes.fisher`](formal/Unified/FisherIdentity.lean#L34) → [`AlgebraicModes.in_cover`](formal/Unified/FisherIdentity.lean#L14) → [`LogRows.fisher`](formal/Unified/EntropyRows.lean#L50) → [`LogRows.annihilate`](formal/Unified/EntropyRows.lean#L35) → [`LogRows.eliminate`](formal/Unified/LogRows.lean#L28)

**57.** [`Paper.T33`](formal/Unified/PaperOrbit.lean#L65) → [`EntropyOrbit.uncountable`](formal/Unified/EntropyOrbit.lean#L16) → [`TimeContinuation.natural_entropy`](formal/Unified/TimeContinuation.lean#L74) → [`Germs.rigidity`](formal/Unified/GermRigidity.lean#L51) → [`AlgebraicModes.fisher`](formal/Unified/FisherIdentity.lean#L34) → [`AlgebraicModes.in_cover`](formal/Unified/FisherIdentity.lean#L14) → [`LogRows.fisher`](formal/Unified/EntropyRows.lean#L50) → [`LogRows.annihilate`](formal/Unified/EntropyRows.lean#L35) → [`Directions.primitive`](formal/Unified/ModeRigidity.lean#L66)

**58.** [`Paper.T33`](formal/Unified/PaperOrbit.lean#L65) → [`EntropyOrbit.uncountable`](formal/Unified/EntropyOrbit.lean#L16) → [`TimeContinuation.natural_entropy`](formal/Unified/TimeContinuation.lean#L74) → [`Germs.rigidity`](formal/Unified/GermRigidity.lean#L51) → [`AlgebraicModes.fisher`](formal/Unified/FisherIdentity.lean#L34) → [`AlgebraicModes.in_cover`](formal/Unified/FisherIdentity.lean#L14) → [`LogRows.fisher`](formal/Unified/EntropyRows.lean#L50) → [`LogRows.annihilate`](formal/Unified/EntropyRows.lean#L35) → [`Directions.primitive`](formal/Unified/ModeRigidity.lean#L66) → [`Directions.basis_vanish`](formal/Unified/ModeRigidity.lean#L22) → [`Directions.vanishes`](formal/Unified/CommutingDirections.lean#L57) → [`Directions.commutes`](formal/Unified/CommutingDirections.lean#L42)

**59.** [`Paper.T33`](formal/Unified/PaperOrbit.lean#L65) → [`EntropyOrbit.uncountable`](formal/Unified/EntropyOrbit.lean#L16) → [`TimeContinuation.natural_entropy`](formal/Unified/TimeContinuation.lean#L74) → [`Germs.rigidity`](formal/Unified/GermRigidity.lean#L51) → [`AlgebraicModes.fisher`](formal/Unified/FisherIdentity.lean#L34) → [`AlgebraicModes.in_cover`](formal/Unified/FisherIdentity.lean#L14) → [`LogRows.fisher`](formal/Unified/EntropyRows.lean#L50) → [`LogRows.annihilate`](formal/Unified/EntropyRows.lean#L35) → [`Directions.primitive`](formal/Unified/ModeRigidity.lean#L66) → [`Directions.basis_vanish`](formal/Unified/ModeRigidity.lean#L22) → [`Directions.vanishes`](formal/Unified/CommutingDirections.lean#L57) → [`LogObstruction.no_primitive`](formal/Unified/LogObstruction.lean#L45)

**60.** [`Paper.T33`](formal/Unified/PaperOrbit.lean#L65) → [`EntropyOrbit.uncountable`](formal/Unified/EntropyOrbit.lean#L16) → [`TimeContinuation.natural_entropy`](formal/Unified/TimeContinuation.lean#L74) → [`Germs.rigidity`](formal/Unified/GermRigidity.lean#L51) → [`AlgebraicModes.fisher`](formal/Unified/FisherIdentity.lean#L34) → [`AlgebraicModes.in_cover`](formal/Unified/FisherIdentity.lean#L14) → [`LogRows.fisher`](formal/Unified/EntropyRows.lean#L50) → [`LogRows.annihilate`](formal/Unified/EntropyRows.lean#L35) → [`Directions.primitive`](formal/Unified/ModeRigidity.lean#L66) → [`Directions.basis_vanish`](formal/Unified/ModeRigidity.lean#L22) → [`Directions.vanishes`](formal/Unified/CommutingDirections.lean#L57) → [`LogObstruction.no_primitive`](formal/Unified/LogObstruction.lean#L45) → [`LogObstruction.normalized`](formal/Unified/LogObstruction.lean#L17) → [`BranchNorm.descent`](formal/Unified/BranchNorm.lean#L42)

**61.** [`Paper.T33`](formal/Unified/PaperOrbit.lean#L65) → [`EntropyOrbit.uncountable`](formal/Unified/EntropyOrbit.lean#L16) → [`TimeContinuation.natural_entropy`](formal/Unified/TimeContinuation.lean#L74) → [`Germs.rigidity`](formal/Unified/GermRigidity.lean#L51) → [`AlgebraicModes.fisher`](formal/Unified/FisherIdentity.lean#L34) → [`AlgebraicModes.in_cover`](formal/Unified/FisherIdentity.lean#L14) → [`LogRows.fisher`](formal/Unified/EntropyRows.lean#L50) → [`LogRows.annihilate`](formal/Unified/EntropyRows.lean#L35) → [`Directions.primitive`](formal/Unified/ModeRigidity.lean#L66) → [`Directions.basis_vanish`](formal/Unified/ModeRigidity.lean#L22) → [`Directions.vanishes`](formal/Unified/CommutingDirections.lean#L57) → [`LogObstruction.no_primitive`](formal/Unified/LogObstruction.lean#L45) → [`LogObstruction.normalized`](formal/Unified/LogObstruction.lean#L17) → [`AtInfinity.rat_log`](formal/Unified/ProperFraction.lean#L84)

</details>

<a id="route-8"></a>

### 8 · [`Paper.T34`](formal/Unified/PaperSamples.lean#L16)

排除 / Excluded　[`Germs.rigidity`](formal/Unified/GermRigidity.lean#L51) · [`SpectralChart.select`](formal/Unified/LocalBranches.lean#L38)

<details>
<summary>展开路径 · Show paths (8)</summary>

**62.** [`Paper.T34`](formal/Unified/PaperSamples.lean#L16) → [`Splitting.local_spectrum`](formal/Unified/AnalyticSplitting.lean#L32) → [`Splitting.analytic_splitting`](formal/Unified/AnalyticSplitting.lean#L15)

**63.** [`Paper.T34`](formal/Unified/PaperSamples.lean#L16) → [`Splitting.local_spectrum`](formal/Unified/AnalyticSplitting.lean#L32) → [`Splitting.analytic_splitting`](formal/Unified/AnalyticSplitting.lean#L15) → [`Splitting.split_samples`](formal/Unified/SampleSplitting.lean#L45)

**64.** [`Paper.T34`](formal/Unified/PaperSamples.lean#L16) → [`Splitting.local_spectrum`](formal/Unified/AnalyticSplitting.lean#L32) → [`Splitting.analytic_splitting`](formal/Unified/AnalyticSplitting.lean#L15) → [`Splitting.split_samples`](formal/Unified/SampleSplitting.lean#L45) → [`Splitting.separated_branches`](formal/Unified/SampleSplitting.lean#L15) → [`Splitting.inverse_chart`](formal/Unified/SampleChart.lean#L35) → [`Splitting.remove_pole`](formal/Unified/SampleChart.lean#L15)

**65.** [`Paper.T34`](formal/Unified/PaperSamples.lean#L16) → [`Splitting.local_spectrum`](formal/Unified/AnalyticSplitting.lean#L32) → [`Splitting.analytic_splitting`](formal/Unified/AnalyticSplitting.lean#L15) → [`Splitting.split_samples`](formal/Unified/SampleSplitting.lean#L45) → [`Splitting.separator`](formal/Unified/SeparatingTuple.lean#L51) → [`Splitting.Frame.blocks`](formal/Unified/ProjectionBlocks.lean#L39)

**66.** [`Paper.T34`](formal/Unified/PaperSamples.lean#L16) → [`Splitting.local_spectrum`](formal/Unified/AnalyticSplitting.lean#L32) → [`Splitting.analytic_splitting`](formal/Unified/AnalyticSplitting.lean#L15) → [`Splitting.split_samples`](formal/Unified/SampleSplitting.lean#L45) → [`Splitting.separator`](formal/Unified/SeparatingTuple.lean#L51) → [`Splitting.Frame.blocks`](formal/Unified/ProjectionBlocks.lean#L39) → [`Splitting.Frame.commutes`](formal/Unified/MomentProjection.lean#L65)

**67.** [`Paper.T34`](formal/Unified/PaperSamples.lean#L16) → [`Splitting.local_spectrum`](formal/Unified/AnalyticSplitting.lean#L32) → [`Splitting.analytic_splitting`](formal/Unified/AnalyticSplitting.lean#L15) → [`Splitting.split_samples`](formal/Unified/SampleSplitting.lean#L45) → [`Splitting.separator`](formal/Unified/SeparatingTuple.lean#L51) → [`Splitting.maximal`](formal/Unified/OrthogonalFamily.lean#L74)

**68.** [`Paper.T34`](formal/Unified/PaperSamples.lean#L16) → [`Splitting.local_spectrum`](formal/Unified/AnalyticSplitting.lean#L32) → [`Splitting.analytic_splitting`](formal/Unified/AnalyticSplitting.lean#L15) → [`Splitting.split_samples`](formal/Unified/SampleSplitting.lean#L45) → [`Splitting.separator`](formal/Unified/SeparatingTuple.lean#L51) → [`Splitting.maximal`](formal/Unified/OrthogonalFamily.lean#L74) → [`Splitting.normalize`](formal/Unified/RealNormOrder.lean#L48) → [`Splitting.even_order`](formal/Unified/RealNormOrder.lean#L15)

**69.** [`Paper.T34`](formal/Unified/PaperSamples.lean#L16) → [`Splitting.local_spectrum`](formal/Unified/AnalyticSplitting.lean#L32) → [`Splitting.analytic_splitting`](formal/Unified/AnalyticSplitting.lean#L15) → [`Splitting.split_samples`](formal/Unified/SampleSplitting.lean#L45) → [`Splitting.separated_branches`](formal/Unified/SampleSplitting.lean#L15) → [`Splitting.inverse_chart`](formal/Unified/SampleChart.lean#L35) → [`SpectralChart.chart_inverse`](formal/Unified/LocalBranches.lean#L29)

</details>

<a id="route-9"></a>

### 9 · [`Paper.T35`](formal/Unified/PaperSamples.lean#L21)

排除 / Excluded　[`SpectralChart.select`](formal/Unified/LocalBranches.lean#L38) · [`EntropyOrbit.uncountable`](formal/Unified/EntropyOrbit.lean#L16) · [`Monodromy.order_zero`](formal/Unified/LogOrder.lean#L50) · [`LogPeriods.loop`](formal/Unified/ClosedLoop.lean#L44)

<details>
<summary>展开路径 · Show paths (8)</summary>

**70.** [`Paper.T35`](formal/Unified/PaperSamples.lean#L21) → [`EntropyOrbit.accumulating`](formal/Unified/OrbitLevelSets.lean#L58)

**71.** [`Paper.T35`](formal/Unified/PaperSamples.lean#L21) → [`EntropyOrbit.finite_on_compact`](formal/Unified/OrbitLevelSets.lean#L69)

**72.** [`Paper.T35`](formal/Unified/PaperSamples.lean#L21) → [`EntropyOrbit.accumulating`](formal/Unified/OrbitLevelSets.lean#L58) → [`EntropyOrbit.accumulating_natural`](formal/Unified/OrbitLevelSets.lean#L18) → [`Splitting.analytic_splitting`](formal/Unified/AnalyticSplitting.lean#L15)

**73.** [`Paper.T35`](formal/Unified/PaperSamples.lean#L21) → [`EntropyOrbit.accumulating`](formal/Unified/OrbitLevelSets.lean#L58) → [`EntropyOrbit.accumulating_natural`](formal/Unified/OrbitLevelSets.lean#L18) → [`Splitting.fixed_zeros`](formal/Unified/RankEntropy.lean#L43)

**74.** [`Paper.T35`](formal/Unified/PaperSamples.lean#L21) → [`EntropyOrbit.accumulating`](formal/Unified/OrbitLevelSets.lean#L58) → [`EntropyOrbit.accumulating_natural`](formal/Unified/OrbitLevelSets.lean#L18) → [`Splitting.fixed_zeros`](formal/Unified/RankEntropy.lean#L43) → [`Splitting.log_coefficients`](formal/Unified/LogSingularGerm.lean#L46) → [`Splitting.log_obstruction`](formal/Unified/LogSingularGerm.lean#L18)

**75.** [`Paper.T35`](formal/Unified/PaperSamples.lean#L21) → [`EntropyOrbit.accumulating`](formal/Unified/OrbitLevelSets.lean#L58) → [`EntropyOrbit.accumulating_natural`](formal/Unified/OrbitLevelSets.lean#L18) → [`Splitting.fixed_zeros`](formal/Unified/RankEntropy.lean#L43) → [`Splitting.log_term`](formal/Unified/RankEntropy.lean#L16)

**76.** [`Paper.T35`](formal/Unified/PaperSamples.lean#L21) → [`EntropyOrbit.accumulating`](formal/Unified/OrbitLevelSets.lean#L58) → [`EntropyOrbit.accumulating_natural`](formal/Unified/OrbitLevelSets.lean#L18) → [`SpectralChart.nonnegative_rigidity`](formal/Unified/ZeroBranches.lean#L81) → [`Germs.rigidity`](formal/Unified/GermRigidity.lean#L51)

**77.** [`Paper.T35`](formal/Unified/PaperSamples.lean#L21) → [`EntropyOrbit.accumulating`](formal/Unified/OrbitLevelSets.lean#L58) → [`EntropyOrbit.accumulating_natural`](formal/Unified/OrbitLevelSets.lean#L18) → [`SpectralChart.nonnegative_rigidity`](formal/Unified/ZeroBranches.lean#L81) → [`Germs.rigidity`](formal/Unified/GermRigidity.lean#L51) → [`AlgebraicModes.fisher`](formal/Unified/FisherIdentity.lean#L34) → [`AlgebraicModes.in_cover`](formal/Unified/FisherIdentity.lean#L14) → [`LogRows.fisher`](formal/Unified/EntropyRows.lean#L50) → [`LogRows.annihilate`](formal/Unified/EntropyRows.lean#L35) → [`Directions.primitive`](formal/Unified/ModeRigidity.lean#L66) → [`Directions.basis_vanish`](formal/Unified/ModeRigidity.lean#L22) → [`Directions.vanishes`](formal/Unified/CommutingDirections.lean#L57) → [`LogObstruction.no_primitive`](formal/Unified/LogObstruction.lean#L45)

</details>

<a id="route-10"></a>

### 10 · [`Paper.T36`](formal/Unified/PaperSamples.lean#L31)

排除 / Excluded　[`EntropyOrbit.accumulating`](formal/Unified/OrbitLevelSets.lean#L58)

<details>
<summary>展开路径 · Show paths (2)</summary>

**78.** [`Paper.T36`](formal/Unified/PaperSamples.lean#L31) → [`Paper.T18`](formal/Unified/PaperExtension.lean#L86)

**79.** [`Paper.T36`](formal/Unified/PaperSamples.lean#L31) → [`Orbit.periodic`](formal/Unified/Autonomous.lean#L60)

</details>

<a id="route-11"></a>

### 11 · [`Paper.T37`](formal/Unified/PaperPeriods.lean#L16)

排除 / Excluded　[`Monodromy.period_relation`](formal/Unified/EntropyPeriod.lean#L56)

<details>
<summary>展开路径 · Show paths (6)</summary>

**80.** [`Paper.T37`](formal/Unified/PaperPeriods.lean#L16) → [`Monodromy.returns_iff`](formal/Unified/PathMonodromy.lean#L56)

**81.** [`Paper.T37`](formal/Unified/PaperPeriods.lean#L16) → [`Monodromy.constant_iff`](formal/Unified/ConstantExponent.lean#L71)

**82.** [`Paper.T37`](formal/Unified/PaperPeriods.lean#L16) → [`Monodromy.constant_iff`](formal/Unified/ConstantExponent.lean#L71) → [`Monodromy.annihilates_of_constant`](formal/Unified/ConstantExponent.lean#L56)

**83.** [`Paper.T37`](formal/Unified/PaperPeriods.lean#L16) → [`Monodromy.constant_iff`](formal/Unified/ConstantExponent.lean#L71) → [`Monodromy.local_product`](formal/Unified/ClosedProducts.lean#L57)

**84.** [`Paper.T37`](formal/Unified/PaperPeriods.lean#L16) → [`Monodromy.spaces_exact`](formal/Unified/PeriodSpace.lean#L27)

**85.** [`Paper.T37`](formal/Unified/PaperPeriods.lean#L16) → [`IntegralSpace.finite_basis`](formal/Unified/IntegralOrthogonal.lean#L86)

</details>

<a id="route-12"></a>

### 12 · [`Paper.T38`](formal/Unified/PaperPeriods.lean#L29)

排除 / Excluded　[`Germs.rigidity`](formal/Unified/GermRigidity.lean#L51) · [`ProductParameter.rigidity`](formal/Unified/LoopFisher.lean#L51)

<details>
<summary>展开路径 · Show paths (7)</summary>

**86.** [`Paper.T38`](formal/Unified/PaperPeriods.lean#L29) → [`Monodromy.positive_connected`](formal/Unified/PositiveReturn.lean#L48)

**87.** [`Paper.T38`](formal/Unified/PaperPeriods.lean#L29) → [`Monodromy.positive_connected`](formal/Unified/PositiveReturn.lean#L48) → [`Monodromy.endpoint_perp`](formal/Unified/PositiveReturn.lean#L35)

**88.** [`Paper.T38`](formal/Unified/PaperPeriods.lean#L29) → [`Monodromy.positive_connected`](formal/Unified/PositiveReturn.lean#L48) → [`Monodromy.endpoint_perp`](formal/Unified/PositiveReturn.lean#L35) → [`Monodromy.Chain.relation`](formal/Unified/PositiveReturn.lean#L19)

**89.** [`Paper.T38`](formal/Unified/PaperPeriods.lean#L29) → [`Monodromy.positive_connected`](formal/Unified/PositiveReturn.lean#L48) → [`Monodromy.chain_of_joined`](formal/Unified/PathMonodromy.lean#L41)

**90.** [`Paper.T38`](formal/Unified/PaperPeriods.lean#L29) → [`Monodromy.positive_connected`](formal/Unified/PositiveReturn.lean#L48) → [`IntegralSpace.separate`](formal/Unified/PeriodPairing.lean#L45) → [`IntegralSpace.log_difference`](formal/Unified/PeriodPairing.lean#L35)

**91.** [`Paper.T38`](formal/Unified/PaperPeriods.lean#L29) → [`Monodromy.positive_connected`](formal/Unified/PositiveReturn.lean#L48) → [`Monodromy.on_chain`](formal/Unified/ClosedProducts.lean#L42)

**92.** [`Paper.T38`](formal/Unified/PaperPeriods.lean#L29) → [`Monodromy.positive_connected`](formal/Unified/PositiveReturn.lean#L48) → [`Monodromy.endpoint_perp`](formal/Unified/PositiveReturn.lean#L35) → [`Monodromy.period_relation`](formal/Unified/EntropyPeriod.lean#L56)

</details>

<a id="route-13"></a>

### 13 · [`Paper.T28_source`](formal/Unified/PaperOrbit.lean#L111)

排除 / Excluded　[`Germs.rigidity`](formal/Unified/GermRigidity.lean#L51) · [`ProductParameter.rigidity`](formal/Unified/LoopFisher.lean#L51)

<details>
<summary>展开路径 · Show paths (7)</summary>

**93.** [`Paper.T28_source`](formal/Unified/PaperOrbit.lean#L111) → [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22)

**94.** [`Paper.T28_source`](formal/Unified/PaperOrbit.lean#L111) → [`Paper.full_trace_iff`](formal/Unified/PaperOrbit.lean#L104)

**95.** [`Paper.T28_source`](formal/Unified/PaperOrbit.lean#L111) → [`Paper.full_trace_iff`](formal/Unified/PaperOrbit.lean#L104) → [`Paper.drift_trace`](formal/Unified/PaperOrbit.lean#L96)

**96.** [`Paper.T28_source`](formal/Unified/PaperOrbit.lean#L111) → [`Paper.full_trace_iff`](formal/Unified/PaperOrbit.lean#L104) → [`Paper.drift_trace`](formal/Unified/PaperOrbit.lean#L96) → [`hermitian_pair_real`](formal/Unified/Quadratic.lean#L38)

**97.** [`Paper.T28_source`](formal/Unified/PaperOrbit.lean#L111) → [`Paper.full_trace_iff`](formal/Unified/PaperOrbit.lean#L104) → [`Paper.drift_trace`](formal/Unified/PaperOrbit.lean#L96) → [`Paper.velocity_hermitian`](formal/Unified/PaperOrbit.lean#L83)

**98.** [`Paper.T28_source`](formal/Unified/PaperOrbit.lean#L111) → [`SymmetryOrderLaw.twirl_sum`](formal/SymmetryOrderLaw/Twirl.lean#L103)

**99.** [`Paper.T28_source`](formal/Unified/PaperOrbit.lean#L111) → [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18)

</details>

<a id="route-14"></a>

### 14 · [`Paper.T28_compact`](formal/Unified/PaperOrbit.lean#L127)

排除 / Excluded　[`Germs.rigidity`](formal/Unified/GermRigidity.lean#L51) · [`ProductParameter.rigidity`](formal/Unified/LoopFisher.lean#L51)

<details>
<summary>展开路径 · Show paths (10)</summary>

**100.** [`Paper.T28_compact`](formal/Unified/PaperOrbit.lean#L127) → [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22)

**101.** [`Paper.T28_compact`](formal/Unified/PaperOrbit.lean#L127) → [`Paper.full_trace_iff`](formal/Unified/PaperOrbit.lean#L104)

**102.** [`Paper.T28_compact`](formal/Unified/PaperOrbit.lean#L127) → [`Paper.full_trace_iff`](formal/Unified/PaperOrbit.lean#L104) → [`Paper.drift_trace`](formal/Unified/PaperOrbit.lean#L96) → [`Paper.velocity_hermitian`](formal/Unified/PaperOrbit.lean#L83)

**103.** [`Paper.T28_compact`](formal/Unified/PaperOrbit.lean#L127) → [`compact_average`](formal/Unified/Compact.lean#L47)

**104.** [`Paper.T28_compact`](formal/Unified/PaperOrbit.lean#L127) → [`WeakAverage.matching`](formal/Unified/Haar.lean#L63)

**105.** [`Paper.T28_compact`](formal/Unified/PaperOrbit.lean#L127) → [`supported_of_moments`](formal/Unified/Support.lean#L97)

**106.** [`Paper.T28_compact`](formal/Unified/PaperOrbit.lean#L127) → [`relative_uniform`](formal/Unified/RelativeEntropy.lean#L90)

**107.** [`Paper.T28_compact`](formal/Unified/PaperOrbit.lean#L127) → [`relative_finite`](formal/Unified/RelativeEntropy.lean#L48)

**108.** [`Paper.T28_compact`](formal/Unified/PaperOrbit.lean#L127) → [`SymmetryOrderLaw.twirl_sum`](formal/SymmetryOrderLaw/Twirl.lean#L103)

**109.** [`Paper.T28_compact`](formal/Unified/PaperOrbit.lean#L127) → [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18)

</details>

<a id="route-15"></a>

### 15 · [`Paper.T39`](formal/Unified/PaperWindow.lean#L16)

排除 / Excluded　[`Paper.T35`](formal/Unified/PaperSamples.lean#L21) · [`Germs.rigidity`](formal/Unified/GermRigidity.lean#L51)

<details>
<summary>展开路径 · Show paths (13)</summary>

**110.** [`Paper.T39`](formal/Unified/PaperWindow.lean#L16) → [`Window.closed_interval`](formal/Unified/WindowEquivalence.lean#L35)

**111.** [`Paper.T39`](formal/Unified/PaperWindow.lean#L16) → [`Window.Solves.constant`](formal/Unified/WindowSamples.lean#L65)

**112.** [`Paper.T39`](formal/Unified/PaperWindow.lean#L16) → [`Window.Solves.constant`](formal/Unified/WindowSamples.lean#L65) → [`Window.Solves.from_samples`](formal/Unified/WindowSamples.lean#L51)

**113.** [`Paper.T39`](formal/Unified/PaperWindow.lean#L16) → [`Window.Solves.constant`](formal/Unified/WindowSamples.lean#L65) → [`Window.Solves.from_samples`](formal/Unified/WindowSamples.lean#L51) → [`Window.Solves.unique`](formal/Unified/WindowFlow.lean#L82)

**114.** [`Paper.T39`](formal/Unified/PaperWindow.lean#L16) → [`Window.Solves.constant`](formal/Unified/WindowSamples.lean#L65) → [`Window.Solves.from_samples`](formal/Unified/WindowSamples.lean#L51) → [`Window.Solves.unique`](formal/Unified/WindowFlow.lean#L82) → [`Window.Solves.extend`](formal/Unified/WindowFlow.lean#L78) → [`Window.Solves.agree`](formal/Unified/WindowFlow.lean#L68) → [`Window.Solves.pair`](formal/Unified/WindowFlow.lean#L62)

**115.** [`Paper.T39`](formal/Unified/PaperWindow.lean#L16) → [`Window.Solves.constant`](formal/Unified/WindowSamples.lean#L65) → [`Window.Solves.from_samples`](formal/Unified/WindowSamples.lean#L51) → [`Contact.at_limit`](formal/Unified/PartialOrbit.lean#L32)

**116.** [`Paper.T39`](formal/Unified/PaperWindow.lean#L16) → [`Window.Solves.constant`](formal/Unified/WindowSamples.lean#L65) → [`Window.Solves.from_samples`](formal/Unified/WindowSamples.lean#L51) → [`Contact.at_limit`](formal/Unified/PartialOrbit.lean#L32) → [`Contact.level`](formal/Unified/ReadingPropagation.lean#L55)

**117.** [`Paper.T39`](formal/Unified/PaperWindow.lean#L16) → [`Window.Solves.constant`](formal/Unified/WindowSamples.lean#L65) → [`Window.Solves.from_samples`](formal/Unified/WindowSamples.lean#L51) → [`Contact.at_limit`](formal/Unified/PartialOrbit.lean#L32) → [`Contact.level`](formal/Unified/ReadingPropagation.lean#L55) → [`Contact.profile`](formal/Unified/ReadingPropagation.lean#L50)

**118.** [`Paper.T39`](formal/Unified/PaperWindow.lean#L16) → [`Window.Solves.constant`](formal/Unified/WindowSamples.lean#L65) → [`Window.Solves.from_samples`](formal/Unified/WindowSamples.lean#L51) → [`Contact.at_limit`](formal/Unified/PartialOrbit.lean#L32) → [`Contact.level`](formal/Unified/ReadingPropagation.lean#L55) → [`Contact.profile`](formal/Unified/ReadingPropagation.lean#L50) → [`Contact.open_profile`](formal/Unified/ReadingPropagation.lean#L38)

**119.** [`Paper.T39`](formal/Unified/PaperWindow.lean#L16) → [`Window.Solves.constant`](formal/Unified/WindowSamples.lean#L65) → [`Window.Solves.from_samples`](formal/Unified/WindowSamples.lean#L51) → [`Contact.at_limit`](formal/Unified/PartialOrbit.lean#L32) → [`Contact.level`](formal/Unified/ReadingPropagation.lean#L55) → [`Contact.profile`](formal/Unified/ReadingPropagation.lean#L50) → [`Contact.open_profile`](formal/Unified/ReadingPropagation.lean#L38) → [`Contact.neighborhood`](formal/Unified/EntropyContact.lean#L59) → [`Contact.analytic_sum`](formal/Unified/EntropyContact.lean#L48) → [`Contact.vanished`](formal/Unified/EntropyContact.lean#L18)

**120.** [`Paper.T39`](formal/Unified/PaperWindow.lean#L16) → [`Window.Solves.constant`](formal/Unified/WindowSamples.lean#L65) → [`Window.Solves.from_samples`](formal/Unified/WindowSamples.lean#L51) → [`Contact.at_limit`](formal/Unified/PartialOrbit.lean#L32) → [`Contact.level`](formal/Unified/ReadingPropagation.lean#L55) → [`Contact.profile`](formal/Unified/ReadingPropagation.lean#L50) → [`Contact.open_profile`](formal/Unified/ReadingPropagation.lean#L38) → [`Contact.neighborhood`](formal/Unified/EntropyContact.lean#L59) → [`Contact.analytic_sum`](formal/Unified/EntropyContact.lean#L48) → [`Contact.vanished`](formal/Unified/EntropyContact.lean#L18) → [`Splitting.log_coefficients`](formal/Unified/LogSingularGerm.lean#L46)

**121.** [`Paper.T39`](formal/Unified/PaperWindow.lean#L16) → [`Window.Solves.constant`](formal/Unified/WindowSamples.lean#L65) → [`Window.Solves.from_samples`](formal/Unified/WindowSamples.lean#L51) → [`Contact.at_limit`](formal/Unified/PartialOrbit.lean#L32) → [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22)

**122.** [`Paper.T39`](formal/Unified/PaperWindow.lean#L16) → [`Window.Solves.constant`](formal/Unified/WindowSamples.lean#L65) → [`Window.Solves.from_samples`](formal/Unified/WindowSamples.lean#L51) → [`Contact.at_limit`](formal/Unified/PartialOrbit.lean#L32) → [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18)

</details>

<a id="route-16"></a>

### 16 · [`Paper.T39_samples`](formal/Unified/PaperWindow.lean#L26)

排除 / Excluded　[`Contact.bounded_test`](formal/Unified/PartialOrbit.lean#L59) · [`EntropyOrbit.accumulating`](formal/Unified/OrbitLevelSets.lean#L58)

<details>
<summary>展开路径 · Show paths (13)</summary>

**123.** [`Paper.T39_samples`](formal/Unified/PaperWindow.lean#L26) → [`Window.Solves.from_samples`](formal/Unified/WindowSamples.lean#L51)

**124.** [`Paper.T39_samples`](formal/Unified/PaperWindow.lean#L26) → [`Window.Solves.from_samples`](formal/Unified/WindowSamples.lean#L51) → [`Window.Solves.unique`](formal/Unified/WindowFlow.lean#L82) → [`Window.Solves.extend`](formal/Unified/WindowFlow.lean#L78)

**125.** [`Paper.T39_samples`](formal/Unified/PaperWindow.lean#L26) → [`Window.Solves.from_samples`](formal/Unified/WindowSamples.lean#L51) → [`Window.Solves.unique`](formal/Unified/WindowFlow.lean#L82) → [`Window.Solves.extend`](formal/Unified/WindowFlow.lean#L78) → [`Window.Solves.agree`](formal/Unified/WindowFlow.lean#L68)

**126.** [`Paper.T39_samples`](formal/Unified/PaperWindow.lean#L26) → [`Window.Solves.from_samples`](formal/Unified/WindowSamples.lean#L51) → [`Contact.at_limit`](formal/Unified/PartialOrbit.lean#L32) → [`Contact.level`](formal/Unified/ReadingPropagation.lean#L55) → [`Contact.profile`](formal/Unified/ReadingPropagation.lean#L50) → [`Contact.open_profile`](formal/Unified/ReadingPropagation.lean#L38) → [`Contact.hermitian_global`](formal/Unified/AnalyticStates.lean#L30)

**127.** [`Paper.T39_samples`](formal/Unified/PaperWindow.lean#L26) → [`Window.Solves.from_samples`](formal/Unified/WindowSamples.lean#L51) → [`Contact.at_limit`](formal/Unified/PartialOrbit.lean#L32) → [`Contact.level`](formal/Unified/ReadingPropagation.lean#L55) → [`Contact.profile`](formal/Unified/ReadingPropagation.lean#L50) → [`Contact.open_profile`](formal/Unified/ReadingPropagation.lean#L38) → [`Contact.trace_global`](formal/Unified/AnalyticStates.lean#L42)

**128.** [`Paper.T39_samples`](formal/Unified/PaperWindow.lean#L26) → [`Window.Solves.from_samples`](formal/Unified/WindowSamples.lean#L51) → [`Contact.at_limit`](formal/Unified/PartialOrbit.lean#L32) → [`Contact.level`](formal/Unified/ReadingPropagation.lean#L55) → [`Contact.profile`](formal/Unified/ReadingPropagation.lean#L50) → [`Contact.open_profile`](formal/Unified/ReadingPropagation.lean#L38) → [`Contact.fit_iff`](formal/Unified/ReadingPropagation.lean#L17)

**129.** [`Paper.T39_samples`](formal/Unified/PaperWindow.lean#L26) → [`Window.Solves.from_samples`](formal/Unified/WindowSamples.lean#L51) → [`Contact.at_limit`](formal/Unified/PartialOrbit.lean#L32) → [`Contact.level`](formal/Unified/ReadingPropagation.lean#L55) → [`Contact.profile`](formal/Unified/ReadingPropagation.lean#L50) → [`Contact.open_profile`](formal/Unified/ReadingPropagation.lean#L38) → [`Contact.neighborhood`](formal/Unified/EntropyContact.lean#L59) → [`Contact.pattern`](formal/Unified/EntropyContact.lean#L37)

**130.** [`Paper.T39_samples`](formal/Unified/PaperWindow.lean#L26) → [`Window.Solves.from_samples`](formal/Unified/WindowSamples.lean#L51) → [`Contact.at_limit`](formal/Unified/PartialOrbit.lean#L32) → [`Contact.level`](formal/Unified/ReadingPropagation.lean#L55) → [`Contact.profile`](formal/Unified/ReadingPropagation.lean#L50) → [`Contact.propagates`](formal/Unified/AccumulationSets.lean#L24)

**131.** [`Paper.T39_samples`](formal/Unified/PaperWindow.lean#L26) → [`Window.Solves.from_samples`](formal/Unified/WindowSamples.lean#L51) → [`Contact.at_limit`](formal/Unified/PartialOrbit.lean#L32) → [`Contact.level`](formal/Unified/ReadingPropagation.lean#L55) → [`Contact.profile`](formal/Unified/ReadingPropagation.lean#L50) → [`Contact.open_profile`](formal/Unified/ReadingPropagation.lean#L38) → [`Splitting.analytic_splitting`](formal/Unified/AnalyticSplitting.lean#L15)

**132.** [`Paper.T39_samples`](formal/Unified/PaperWindow.lean#L26) → [`Window.Solves.from_samples`](formal/Unified/WindowSamples.lean#L51) → [`Contact.at_limit`](formal/Unified/PartialOrbit.lean#L32) → [`Contact.level`](formal/Unified/ReadingPropagation.lean#L55) → [`Contact.profile`](formal/Unified/ReadingPropagation.lean#L50) → [`Contact.open_profile`](formal/Unified/ReadingPropagation.lean#L38) → [`Contact.neighborhood`](formal/Unified/EntropyContact.lean#L59) → [`Contact.analytic_sum`](formal/Unified/EntropyContact.lean#L48) → [`Contact.vanished`](formal/Unified/EntropyContact.lean#L18) → [`Splitting.log_term`](formal/Unified/RankEntropy.lean#L16)

**133.** [`Paper.T39_samples`](formal/Unified/PaperWindow.lean#L26) → [`Window.Solves.from_samples`](formal/Unified/WindowSamples.lean#L51) → [`Contact.at_limit`](formal/Unified/PartialOrbit.lean#L32) → [`Contact.level`](formal/Unified/ReadingPropagation.lean#L55) → [`Contact.profile`](formal/Unified/ReadingPropagation.lean#L50) → [`Contact.open_profile`](formal/Unified/ReadingPropagation.lean#L38) → [`Contact.neighborhood`](formal/Unified/EntropyContact.lean#L59) → [`Contact.analytic_sum`](formal/Unified/EntropyContact.lean#L48) → [`Contact.vanished`](formal/Unified/EntropyContact.lean#L18) → [`Splitting.log_coefficients`](formal/Unified/LogSingularGerm.lean#L46) → [`Splitting.log_obstruction`](formal/Unified/LogSingularGerm.lean#L18)

**134.** [`Paper.T39_samples`](formal/Unified/PaperWindow.lean#L26) → [`Window.Solves.from_samples`](formal/Unified/WindowSamples.lean#L51) → [`Contact.at_limit`](formal/Unified/PartialOrbit.lean#L32)

**135.** [`Paper.T39_samples`](formal/Unified/PaperWindow.lean#L26) → [`Window.Solves.from_samples`](formal/Unified/WindowSamples.lean#L51) → [`Contact.at_limit`](formal/Unified/PartialOrbit.lean#L32) → [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22)

</details>

<a id="route-17"></a>

### 17 · [`Paper.T39_bounded`](formal/Unified/PaperWindow.lean#L31)

排除 / Excluded　[`Germs.rigidity`](formal/Unified/GermRigidity.lean#L51)

<details>
<summary>展开路径 · Show paths (5)</summary>

**136.** [`Paper.T39_bounded`](formal/Unified/PaperWindow.lean#L31) → [`Window.Solves.bounded`](formal/Unified/WindowSamples.lean#L60)

**137.** [`Paper.T39_bounded`](formal/Unified/PaperWindow.lean#L31) → [`Window.Solves.bounded`](formal/Unified/WindowSamples.lean#L60) → [`Contact.bounded_samples`](formal/Unified/AccumulationSets.lean#L14)

**138.** [`Paper.T39_bounded`](formal/Unified/PaperWindow.lean#L31) → [`Window.Solves.bounded`](formal/Unified/WindowSamples.lean#L60) → [`Window.Solves.from_samples`](formal/Unified/WindowSamples.lean#L51)

**139.** [`Paper.T39_bounded`](formal/Unified/PaperWindow.lean#L31) → [`Window.Solves.bounded`](formal/Unified/WindowSamples.lean#L60) → [`Window.Solves.from_samples`](formal/Unified/WindowSamples.lean#L51) → [`Contact.at_limit`](formal/Unified/PartialOrbit.lean#L32) → [`Contact.level`](formal/Unified/ReadingPropagation.lean#L55)

**140.** [`Paper.T39_bounded`](formal/Unified/PaperWindow.lean#L31) → [`Window.Solves.bounded`](formal/Unified/WindowSamples.lean#L60) → [`Window.Solves.from_samples`](formal/Unified/WindowSamples.lean#L51) → [`Contact.at_limit`](formal/Unified/PartialOrbit.lean#L32) → [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22)

</details>

<a id="route-18"></a>

### 18 · [`Paper.T40`](formal/Unified/PaperWindow.lean#L36)

排除 / Excluded　[`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) · [`Germs.rigidity`](formal/Unified/GermRigidity.lean#L51)

<details>
<summary>展开路径 · Show paths (8)</summary>

**141.** [`Paper.T40`](formal/Unified/PaperWindow.lean#L36) → [`Contact.profile`](formal/Unified/ReadingPropagation.lean#L50)

**142.** [`Paper.T40`](formal/Unified/PaperWindow.lean#L36) → [`Contact.profile_iff_rank`](formal/Unified/RankProfile.lean#L48)

**143.** [`Paper.T40`](formal/Unified/PaperWindow.lean#L36) → [`Contact.profile_iff_rank`](formal/Unified/RankProfile.lean#L48) → [`Contact.analytic_of_rank`](formal/Unified/RankProfile.lean#L14)

**144.** [`Paper.T40`](formal/Unified/PaperWindow.lean#L36) → [`Contact.profile_iff_rank`](formal/Unified/RankProfile.lean#L48) → [`Contact.rank_near`](formal/Unified/RankContact.lean#L27)

**145.** [`Paper.T40`](formal/Unified/PaperWindow.lean#L36) → [`Contact.profile_iff_rank`](formal/Unified/RankProfile.lean#L48) → [`Contact.analytic_of_rank`](formal/Unified/RankProfile.lean#L14) → [`Contact.rank_slots`](formal/Unified/RankContact.lean#L22) → [`Contact.active_count`](formal/Unified/RankContact.lean#L15)

**146.** [`Paper.T40`](formal/Unified/PaperWindow.lean#L36) → [`Contact.profile_iff_rank`](formal/Unified/RankProfile.lean#L48) → [`Contact.rank_near`](formal/Unified/RankContact.lean#L27) → [`Contact.pattern`](formal/Unified/EntropyContact.lean#L37)

**147.** [`Paper.T40`](formal/Unified/PaperWindow.lean#L36) → [`Contact.profile_iff_rank`](formal/Unified/RankProfile.lean#L48) → [`Contact.rank_near`](formal/Unified/RankContact.lean#L27) → [`Contact.pattern`](formal/Unified/EntropyContact.lean#L37) → [`Contact.vanished`](formal/Unified/EntropyContact.lean#L18)

**148.** [`Paper.T40`](formal/Unified/PaperWindow.lean#L36) → [`Contact.profile`](formal/Unified/ReadingPropagation.lean#L50) → [`Contact.propagates`](formal/Unified/AccumulationSets.lean#L24)

</details>

<a id="route-19"></a>

### 19 · [`Paper.T40_local`](formal/Unified/PaperWindow.lean#L41)

排除 / Excluded　[`Paper.T28`](formal/Unified/PaperOrbit.lean#L22)

<details>
<summary>展开路径 · Show paths (4)</summary>

**149.** [`Paper.T40_local`](formal/Unified/PaperWindow.lean#L41) → [`Contact.analytic_iff_rank`](formal/Unified/RankProfile.lean#L42)

**150.** [`Paper.T40_local`](formal/Unified/PaperWindow.lean#L41) → [`Contact.analytic_iff_rank`](formal/Unified/RankProfile.lean#L42) → [`Contact.analytic_of_rank`](formal/Unified/RankProfile.lean#L14) → [`Contact.fixed_slots`](formal/Unified/RankContact.lean#L45)

**151.** [`Paper.T40_local`](formal/Unified/PaperWindow.lean#L41) → [`Contact.analytic_iff_rank`](formal/Unified/RankProfile.lean#L42) → [`Contact.analytic_of_rank`](formal/Unified/RankProfile.lean#L14) → [`Contact.rank_slots`](formal/Unified/RankContact.lean#L22)

**152.** [`Paper.T40_local`](formal/Unified/PaperWindow.lean#L41) → [`Contact.analytic_iff_rank`](formal/Unified/RankProfile.lean#L42) → [`Contact.rank_near`](formal/Unified/RankContact.lean#L27) → [`Contact.pattern`](formal/Unified/EntropyContact.lean#L37) → [`Contact.vanished`](formal/Unified/EntropyContact.lean#L18)

</details>

<a id="route-20"></a>

### 20 · [`Paper.T41`](formal/Unified/PaperWindow.lean#L46)

排除 / Excluded　[`Paper.T35`](formal/Unified/PaperSamples.lean#L21)

<details>
<summary>展开路径 · Show paths (6)</summary>

**153.** [`Paper.T41`](formal/Unified/PaperWindow.lean#L46) → [`Contact.rigid_iff`](formal/Unified/PartialOrbit.lean#L47)

**154.** [`Paper.T41`](formal/Unified/PaperWindow.lean#L46) → [`Contact.accumulation_iff`](formal/Unified/PartialOrbit.lean#L39)

**155.** [`Paper.T41`](formal/Unified/PaperWindow.lean#L46) → [`Contact.finite_hits`](formal/Unified/PartialOrbit.lean#L55)

**156.** [`Paper.T41`](formal/Unified/PaperWindow.lean#L46) → [`Contact.finite_hits`](formal/Unified/PartialOrbit.lean#L55) → [`Contact.locally_finite`](formal/Unified/AccumulationSets.lean#L43)

**157.** [`Paper.T41`](formal/Unified/PaperWindow.lean#L46) → [`Contact.accumulation_iff`](formal/Unified/PartialOrbit.lean#L39) → [`Contact.at_limit`](formal/Unified/PartialOrbit.lean#L32)

**158.** [`Paper.T41`](formal/Unified/PaperWindow.lean#L46) → [`Contact.accumulation_iff`](formal/Unified/PartialOrbit.lean#L39) → [`Contact.at_limit`](formal/Unified/PartialOrbit.lean#L32) → [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22)

</details>

<a id="route-21"></a>

### 21 · [`Paper.T42`](formal/Unified/PaperWindow.lean#L52)

排除 / Excluded　[`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) · [`Contact.at_limit`](formal/Unified/PartialOrbit.lean#L32) · [`Splitting.log_term`](formal/Unified/RankEntropy.lean#L16)

<details>
<summary>展开路径 · Show paths (4)</summary>

**159.** [`Paper.T42`](formal/Unified/PaperWindow.lean#L52) → [`Window.Solves.drift`](formal/Unified/WindowSamples.lean#L39)

**160.** [`Paper.T42`](formal/Unified/PaperWindow.lean#L52) → [`Window.Solves.drift`](formal/Unified/WindowSamples.lean#L39) → [`Contact.drift_limit`](formal/Unified/DriftSamples.lean#L60)

**161.** [`Paper.T42`](formal/Unified/PaperWindow.lean#L52) → [`Window.Solves.drift`](formal/Unified/WindowSamples.lean#L39) → [`Contact.drift_limit`](formal/Unified/DriftSamples.lean#L60) → [`Contact.constant_moments`](formal/Unified/DriftSamples.lean#L42)

**162.** [`Paper.T42`](formal/Unified/PaperWindow.lean#L52) → [`Window.Solves.drift`](formal/Unified/WindowSamples.lean#L39) → [`Contact.drift_limit`](formal/Unified/DriftSamples.lean#L60) → [`Contact.rigid_of_spectrum`](formal/Unified/DriftSamples.lean#L19)

</details>

<a id="route-22"></a>

### 22 · [`Paper.T43`](formal/Unified/PaperWindow.lean#L57)

排除 / Excluded　[`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) · [`Contact.profile`](formal/Unified/ReadingPropagation.lean#L50)

<details>
<summary>展开路径 · Show paths (3)</summary>

**163.** [`Paper.T43`](formal/Unified/PaperWindow.lean#L57) → [`Window.differential_iff`](formal/Unified/IntervalDifferential.lean#L45)

**164.** [`Paper.T43`](formal/Unified/PaperWindow.lean#L57) → [`Window.differential_iff`](formal/Unified/IntervalDifferential.lean#L45) → [`Window.zero_interior`](formal/Unified/IntervalDifferential.lean#L18)

**165.** [`Paper.T43`](formal/Unified/PaperWindow.lean#L57) → [`Window.differential_iff`](formal/Unified/IntervalDifferential.lean#L45) → [`Window.hermitian_deriv`](formal/Unified/IntervalDifferential.lean#L34)

</details>

<a id="route-23"></a>

### 23 · [`Paper.T43_linear`](formal/Unified/PaperWindow.lean#L61)

排除 / Excluded　[`Paper.T35`](formal/Unified/PaperSamples.lean#L21)

<details>
<summary>展开路径 · Show paths (4)</summary>

**166.** [`Paper.T43_linear`](formal/Unified/PaperWindow.lean#L61) → [`Window.equivalences`](formal/Unified/WindowEquivalence.lean#L70)

**167.** [`Paper.T43_linear`](formal/Unified/PaperWindow.lean#L61) → [`Window.equivalences`](formal/Unified/WindowEquivalence.lean#L70) → [`Window.extended`](formal/Unified/WindowEquivalence.lean#L63)

**168.** [`Paper.T43_linear`](formal/Unified/PaperWindow.lean#L61) → [`Window.equivalences`](formal/Unified/WindowEquivalence.lean#L70) → [`Window.quiet_extension`](formal/Unified/WindowEquivalence.lean#L39)

**169.** [`Paper.T43_linear`](formal/Unified/PaperWindow.lean#L61) → [`Window.equivalences`](formal/Unified/WindowEquivalence.lean#L70) → [`Window.extended`](formal/Unified/WindowEquivalence.lean#L63) → [`Window.Solves.constant`](formal/Unified/WindowSamples.lean#L65) → [`Window.Solves.from_samples`](formal/Unified/WindowSamples.lean#L51) → [`Contact.at_limit`](formal/Unified/PartialOrbit.lean#L32)

</details>

<a id="route-24"></a>

### 24 · [`Paper.T44`](formal/Unified/PaperWindow.lean#L67)

排除 / Excluded　[`Paper.T35`](formal/Unified/PaperSamples.lean#L21)

<details>
<summary>展开路径 · Show paths (4)</summary>

**170.** [`Paper.T44`](formal/Unified/PaperWindow.lean#L67) → [`Window.bits_samples`](formal/Unified/WindowTotals.lean#L31)

**171.** [`Paper.T44`](formal/Unified/PaperWindow.lean#L67) → [`Window.bits_samples`](formal/Unified/WindowTotals.lean#L31) → [`Window.matching_bits`](formal/Unified/WindowTotals.lean#L25)

**172.** [`Paper.T44`](formal/Unified/PaperWindow.lean#L67) → [`Window.bits_samples`](formal/Unified/WindowTotals.lean#L31) → [`Window.Solves.from_samples`](formal/Unified/WindowSamples.lean#L51)

**173.** [`Paper.T44`](formal/Unified/PaperWindow.lean#L67) → [`Window.bits_samples`](formal/Unified/WindowTotals.lean#L31) → [`Window.Solves.from_samples`](formal/Unified/WindowSamples.lean#L51) → [`Contact.at_limit`](formal/Unified/PartialOrbit.lean#L32)

</details>

<a id="route-25"></a>

### 25 · [`Paper.T45`](formal/Unified/PaperDynamics.lean#L21)

排除 / Excluded　[`Paper.T28`](formal/Unified/PaperOrbit.lean#L22)

<details>
<summary>展开路径 · Show paths (4)</summary>

**174.** [`Paper.T45`](formal/Unified/PaperDynamics.lean#L21) → [`Relations.hermitian`](formal/Unified/IntervalGenerator.lean#L49)

**175.** [`Paper.T45`](formal/Unified/PaperDynamics.lean#L21) → [`Relations.hermitian`](formal/Unified/IntervalGenerator.lean#L49) → [`Relations.sufficient`](formal/Unified/LinearConsistency.lean#L38)

**176.** [`Paper.T45`](formal/Unified/PaperDynamics.lean#L21) → [`Relations.hermitian`](formal/Unified/IntervalGenerator.lean#L49) → [`Relations.sufficient`](formal/Unified/LinearConsistency.lean#L38) → [`Relations.extend_independent`](formal/Unified/LinearConsistency.lean#L25)

**177.** [`Paper.T45`](formal/Unified/PaperDynamics.lean#L21) → [`Relations.hermitian`](formal/Unified/IntervalGenerator.lean#L49) → [`Relations.forced`](formal/Unified/IntervalGenerator.lean#L32) → [`Relations.necessary`](formal/Unified/LinearConsistency.lean#L19)

</details>

<a id="route-26"></a>

### 26 · [`Paper.T46`](formal/Unified/PaperDynamics.lean#L25)

排除 / Excluded　[`Paper.T28`](formal/Unified/PaperOrbit.lean#L22)

<details>
<summary>展开路径 · Show paths (6)</summary>

**178.** [`Paper.T46`](formal/Unified/PaperDynamics.lean#L25) → [`Relations.sharp`](formal/Unified/RelationOptimal.lean#L36)

**179.** [`Paper.T46`](formal/Unified/PaperDynamics.lean#L25) → [`Relations.sharp`](formal/Unified/RelationOptimal.lean#L36) → [`Relations.moment_independent`](formal/Unified/RelationOptimal.lean#L17)

**180.** [`Paper.T46`](formal/Unified/PaperDynamics.lean#L25) → [`Relations.sharp`](formal/Unified/RelationOptimal.lean#L36) → [`Relations.impossible`](formal/Unified/FlatCurve.lean#L56)

**181.** [`Paper.T46`](formal/Unified/PaperDynamics.lean#L25) → [`Relations.sharp`](formal/Unified/RelationOptimal.lean#L36) → [`Relations.automatic`](formal/Unified/ShortRelations.lean#L18)

**182.** [`Paper.T46`](formal/Unified/PaperDynamics.lean#L25) → [`Relations.sharp`](formal/Unified/RelationOptimal.lean#L36) → [`Relations.cube_image`](formal/Unified/TraceEmbedding.lean#L47) → [`Relations.cube`](formal/Unified/PositiveCube.lean#L32)

**183.** [`Paper.T46`](formal/Unified/PaperDynamics.lean#L25) → [`Relations.sharp`](formal/Unified/RelationOptimal.lean#L36) → [`Relations.impossible`](formal/Unified/FlatCurve.lean#L56) → [`Relations.flat`](formal/Unified/FlatCurve.lean#L40)

</details>

<a id="route-27"></a>

### 27 · [`Paper.T47`](formal/Unified/PaperDynamics.lean#L33)

排除 / Excluded　[`Realization.rigidity`](formal/Unified/HiddenRigidity.lean#L42) · [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22)

<details>
<summary>展开路径 · Show paths (9)</summary>

**184.** [`Paper.T47`](formal/Unified/PaperDynamics.lean#L33) → [`Realization.criterion`](formal/Unified/TranslateCriterion.lean#L51)

**185.** [`Paper.T47`](formal/Unified/PaperDynamics.lean#L33) → [`Realization.criterion`](formal/Unified/TranslateCriterion.lean#L51) → [`Realization.glue`](formal/Unified/GlueModels.lean#L60)

**186.** [`Paper.T47`](formal/Unified/PaperDynamics.lean#L33) → [`Realization.criterion`](formal/Unified/TranslateCriterion.lean#L51) → [`Realization.glue`](formal/Unified/GlueModels.lean#L60) → [`Realization.local_model`](formal/Unified/LocalRealization.lean#L44)

**187.** [`Paper.T47`](formal/Unified/PaperDynamics.lean#L33) → [`Realization.criterion`](formal/Unified/TranslateCriterion.lean#L51) → [`Realization.glue`](formal/Unified/GlueModels.lean#L60) → [`Realization.local_model`](formal/Unified/LocalRealization.lean#L44) → [`Realization.local_system`](formal/Unified/LocalSystem.lean#L41)

**188.** [`Paper.T47`](formal/Unified/PaperDynamics.lean#L33) → [`Realization.criterion`](formal/Unified/TranslateCriterion.lean#L51) → [`Realization.glue`](formal/Unified/GlueModels.lean#L60) → [`Realization.local_model`](formal/Unified/LocalRealization.lean#L44) → [`Realization.local_system`](formal/Unified/LocalSystem.lean#L41) → [`Realization.factor`](formal/Unified/TranslateSpace.lean#L23)

**189.** [`Paper.T47`](formal/Unified/PaperDynamics.lean#L33) → [`Realization.criterion`](formal/Unified/TranslateCriterion.lean#L51) → [`Realization.glue`](formal/Unified/GlueModels.lean#L60) → [`Realization.local_model`](formal/Unified/LocalRealization.lean#L44) → [`Realization.local_system`](formal/Unified/LocalSystem.lean#L41) → [`Realization.good_of_average`](formal/Unified/DerivativeSubspace.lean#L42)

**190.** [`Paper.T47`](formal/Unified/PaperDynamics.lean#L33) → [`Realization.criterion`](formal/Unified/TranslateCriterion.lean#L51) → [`Realization.glue`](formal/Unified/GlueModels.lean#L60) → [`Realization.local_model`](formal/Unified/LocalRealization.lean#L44) → [`Realization.local_system`](formal/Unified/LocalSystem.lean#L41) → [`Realization.averaged`](formal/Unified/DerivativeSubspace.lean#L27) → [`Realization.window_derivative`](formal/Unified/MovingIntegral.lean#L15)

**191.** [`Paper.T47`](formal/Unified/PaperDynamics.lean#L33) → [`Realization.criterion`](formal/Unified/TranslateCriterion.lean#L51) → [`Realization.glue`](formal/Unified/GlueModels.lean#L60) → [`Realization.one_patch`](formal/Unified/GlueModels.lean#L50) → [`Realization.at_boundary`](formal/Unified/GlueModels.lean#L33)

**192.** [`Paper.T47`](formal/Unified/PaperDynamics.lean#L33) → [`Realization.criterion`](formal/Unified/TranslateCriterion.lean#L51) → [`Realization.finite_at`](formal/Unified/TranslateCriterion.lean#L35)

</details>

<a id="route-28"></a>

### 28 · [`Paper.T48`](formal/Unified/PaperDynamics.lean#L37)

排除 / Excluded　[`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) · [`Monodromy.rigidity`](formal/Unified/MonodromyRigidity.lean#L16)

<details>
<summary>展开路径 · Show paths (7)</summary>

**193.** [`Paper.T48`](formal/Unified/PaperDynamics.lean#L37) → [`Realization.from_samples`](formal/Unified/RankRigidity.lean#L24)

**194.** [`Paper.T48`](formal/Unified/PaperDynamics.lean#L37) → [`Realization.from_samples`](formal/Unified/RankRigidity.lean#L24) → [`Realization.criterion`](formal/Unified/TranslateCriterion.lean#L51)

**195.** [`Paper.T48`](formal/Unified/PaperDynamics.lean#L37) → [`Realization.from_samples`](formal/Unified/RankRigidity.lean#L24) → [`Realization.Model.rigid`](formal/Unified/LocalRealization.lean#L53)

**196.** [`Paper.T48`](formal/Unified/PaperDynamics.lean#L37) → [`Realization.from_samples`](formal/Unified/RankRigidity.lean#L24) → [`Realization.Model.rigid`](formal/Unified/LocalRealization.lean#L53) → [`Realization.rigidity`](formal/Unified/HiddenRigidity.lean#L42) → [`Realization.fields`](formal/Unified/HiddenRigidity.lean#L34)

**197.** [`Paper.T48`](formal/Unified/PaperDynamics.lean#L37) → [`Realization.from_samples`](formal/Unified/RankRigidity.lean#L24) → [`Realization.Model.rigid`](formal/Unified/LocalRealization.lean#L53) → [`Realization.rigidity`](formal/Unified/HiddenRigidity.lean#L42) → [`Realization.fields`](formal/Unified/HiddenRigidity.lean#L34) → [`Realization.time_operator`](formal/Unified/HiddenRigidity.lean#L17) → [`Realization.derivative`](formal/Unified/BoundedPart.lean#L49)

**198.** [`Paper.T48`](formal/Unified/PaperDynamics.lean#L37) → [`Realization.from_samples`](formal/Unified/RankRigidity.lean#L24) → [`Realization.Model.rigid`](formal/Unified/LocalRealization.lean#L53) → [`Realization.rigidity`](formal/Unified/HiddenRigidity.lean#L42) → [`Contact.level`](formal/Unified/ReadingPropagation.lean#L55)

**199.** [`Paper.T48`](formal/Unified/PaperDynamics.lean#L37) → [`Realization.from_samples`](formal/Unified/RankRigidity.lean#L24) → [`Realization.Model.rigid`](formal/Unified/LocalRealization.lean#L53) → [`Realization.rigidity`](formal/Unified/HiddenRigidity.lean#L42) → [`Germs.rigidity`](formal/Unified/GermRigidity.lean#L51)

</details>

<a id="route-29"></a>

### 29 · [`Paper.T48_family`](formal/Unified/PaperDynamics.lean#L42)

排除 / Excluded　[`Paper.T28`](formal/Unified/PaperOrbit.lean#L22)

<details>
<summary>展开路径 · Show paths (4)</summary>

**200.** [`Paper.T48_family`](formal/Unified/PaperDynamics.lean#L42) → [`Realization.equivalence`](formal/Unified/RankRigidity.lean#L31)

**201.** [`Paper.T48_family`](formal/Unified/PaperDynamics.lean#L42) → [`Realization.equivalence`](formal/Unified/RankRigidity.lean#L31) → [`Realization.from_samples`](formal/Unified/RankRigidity.lean#L24)

**202.** [`Paper.T48_family`](formal/Unified/PaperDynamics.lean#L42) → [`Realization.equivalence`](formal/Unified/RankRigidity.lean#L31) → [`Realization.from_samples`](formal/Unified/RankRigidity.lean#L24) → [`Realization.Model.rigid`](formal/Unified/LocalRealization.lean#L53) → [`Realization.rigidity`](formal/Unified/HiddenRigidity.lean#L42) → [`Realization.fields`](formal/Unified/HiddenRigidity.lean#L34)

**203.** [`Paper.T48_family`](formal/Unified/PaperDynamics.lean#L42) → [`Realization.equivalence`](formal/Unified/RankRigidity.lean#L31) → [`Realization.from_samples`](formal/Unified/RankRigidity.lean#L24) → [`Realization.Model.rigid`](formal/Unified/LocalRealization.lean#L53) → [`Realization.rigidity`](formal/Unified/HiddenRigidity.lean#L42) → [`Germs.rigidity`](formal/Unified/GermRigidity.lean#L51)

</details>

<a id="route-30"></a>

### 30 · [`Paper.T49`](formal/Unified/PaperDynamics.lean#L52)

排除 / Excluded　[`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) · [`Germs.rigidity`](formal/Unified/GermRigidity.lean#L51) · [`ProductParameter.rigidity`](formal/Unified/LoopFisher.lean#L51)

<details>
<summary>展开路径 · Show paths (10)</summary>

**204.** [`Paper.T49`](formal/Unified/PaperDynamics.lean#L52) → [`SpectralTest.exact_trace`](formal/Unified/ExactTrace.lean#L56)

**205.** [`Paper.T49`](formal/Unified/PaperDynamics.lean#L52) → [`SpectralTest.exact_trace`](formal/Unified/ExactTrace.lean#L56) → [`SpectralTest.rigid_of_test`](formal/Unified/ExactTrace.lean#L23)

**206.** [`Paper.T49`](formal/Unified/PaperDynamics.lean#L52) → [`SpectralTest.exact_trace`](formal/Unified/ExactTrace.lean#L56) → [`SpectralTest.rigid_of_test`](formal/Unified/ExactTrace.lean#L23) → [`SpectralTest.exact_test`](formal/Unified/SpectralContact.lean#L47)

**207.** [`Paper.T49`](formal/Unified/PaperDynamics.lean#L52) → [`SpectralTest.exact_trace`](formal/Unified/ExactTrace.lean#L56) → [`SpectralTest.rigid_of_test`](formal/Unified/ExactTrace.lean#L23) → [`SpectralTest.exact_test`](formal/Unified/SpectralContact.lean#L47) → [`SpectralTest.fixed_near`](formal/Unified/SpectralContact.lean#L25)

**208.** [`Paper.T49`](formal/Unified/PaperDynamics.lean#L52) → [`SpectralTest.exact_trace`](formal/Unified/ExactTrace.lean#L56) → [`SpectralTest.rigid_of_test`](formal/Unified/ExactTrace.lean#L23) → [`SpectralTest.exact_test`](formal/Unified/SpectralContact.lean#L47) → [`SpectralTest.fixed_near`](formal/Unified/SpectralContact.lean#L25) → [`SpectralTest.local_split`](formal/Unified/IntervalSplitting.lean#L16)

**209.** [`Paper.T49`](formal/Unified/PaperDynamics.lean#L52) → [`SpectralTest.exact_trace`](formal/Unified/ExactTrace.lean#L56) → [`SpectralTest.rigid_of_test`](formal/Unified/ExactTrace.lean#L23) → [`SpectralTest.exact_test`](formal/Unified/SpectralContact.lean#L47) → [`SpectralTest.fixed_near`](formal/Unified/SpectralContact.lean#L25) → [`SpectralTest.local_split`](formal/Unified/IntervalSplitting.lean#L16) → [`SpectralTest.time_chart`](formal/Unified/TimePatch.lean#L16)

**210.** [`Paper.T49`](formal/Unified/PaperDynamics.lean#L52) → [`SpectralTest.exact_trace`](formal/Unified/ExactTrace.lean#L56) → [`SpectralTest.rigid_of_test`](formal/Unified/ExactTrace.lean#L23) → [`SpectralTest.exact_test`](formal/Unified/SpectralContact.lean#L47) → [`SpectralTest.Moments.all`](formal/Unified/PowerRegularity.lean#L57)

**211.** [`Paper.T49`](formal/Unified/PaperDynamics.lean#L52) → [`SpectralTest.exact_trace`](formal/Unified/ExactTrace.lean#L56) → [`SpectralTest.rigid_of_test`](formal/Unified/ExactTrace.lean#L23) → [`SpectralTest.exact_test`](formal/Unified/SpectralContact.lean#L47) → [`SpectralTest.fixed_near`](formal/Unified/SpectralContact.lean#L25) → [`SpectralTest.algebraic_list`](formal/Unified/MomentGerms.lean#L47) → [`SpectralTest.newton_root`](formal/Unified/NewtonRoots.lean#L27)

**212.** [`Paper.T49`](formal/Unified/PaperDynamics.lean#L52) → [`SpectralTest.exact_trace`](formal/Unified/ExactTrace.lean#L56) → [`SpectralTest.rigid_of_test`](formal/Unified/ExactTrace.lean#L23) → [`SpectralTest.exact_test`](formal/Unified/SpectralContact.lean#L47) → [`SpectralTest.fixed_near`](formal/Unified/SpectralContact.lean#L25) → [`SpectralTest.algebraic_list`](formal/Unified/MomentGerms.lean#L47) → [`SpectralTest.newton_root`](formal/Unified/NewtonRoots.lean#L27) → [`SpectralTest.algebraic_slots`](formal/Unified/AlgebraicSlots.lean#L29)

**213.** [`Paper.T49`](formal/Unified/PaperDynamics.lean#L52) → [`SpectralTest.exact_trace`](formal/Unified/ExactTrace.lean#L56) → [`SpectralTest.rigid_of_test`](formal/Unified/ExactTrace.lean#L23) → [`SpectralTest.exact_test`](formal/Unified/SpectralContact.lean#L47) → [`SpectralTest.fixed_near`](formal/Unified/SpectralContact.lean#L25) → [`Contact.pattern`](formal/Unified/EntropyContact.lean#L37) → [`Contact.vanished`](formal/Unified/EntropyContact.lean#L18)

</details>

<a id="route-31"></a>

### 31 · [`Paper.T50`](formal/Unified/PaperDynamics.lean#L59)

排除 / Excluded　[`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) · [`Monodromy.rigidity`](formal/Unified/MonodromyRigidity.lean#L16)

<details>
<summary>展开路径 · Show paths (5)</summary>

**214.** [`Paper.T50`](formal/Unified/PaperDynamics.lean#L59) → [`Paper.T49`](formal/Unified/PaperDynamics.lean#L52)

**215.** [`Paper.T50`](formal/Unified/PaperDynamics.lean#L59) → [`SpectralTest.one_parameter`](formal/Unified/ExactTrace.lean#L63)

**216.** [`Paper.T50`](formal/Unified/PaperDynamics.lean#L59) → [`SpectralTest.many_modes`](formal/Unified/ExactTrace.lean#L67)

**217.** [`Paper.T50`](formal/Unified/PaperDynamics.lean#L59) → [`SpectralTest.one_parameter`](formal/Unified/ExactTrace.lean#L63) → [`ProductParameter.rigidity`](formal/Unified/LoopFisher.lean#L51)

**218.** [`Paper.T50`](formal/Unified/PaperDynamics.lean#L59) → [`SpectralTest.many_modes`](formal/Unified/ExactTrace.lean#L67) → [`Germs.rigidity`](formal/Unified/GermRigidity.lean#L51)

</details>

<a id="route-32"></a>

### 32 · [`Paper.T51`](formal/Unified/PaperSampling.lean#L18)

排除 / Excluded　[`Incidence.uniform_generic`](formal/Unified/UniformEntropy.lean#L77)

<details>
<summary>展开路径 · Show paths (12)</summary>

**219.** [`Paper.T51`](formal/Unified/PaperSampling.lean#L18) → [`Sampling.exact_bounded`](formal/Unified/ExactSampling.lean#L57)

**220.** [`Paper.T51`](formal/Unified/PaperSampling.lean#L18) → [`Sampling.exact_bounded`](formal/Unified/ExactSampling.lean#L57) → [`Sampling.entropy_decides`](formal/Unified/ExactSampling.lean#L37)

**221.** [`Paper.T51`](formal/Unified/PaperSampling.lean#L18) → [`Sampling.exact_bounded`](formal/Unified/ExactSampling.lean#L57) → [`Sampling.drift_decides`](formal/Unified/ExactSampling.lean#L41)

**222.** [`Paper.T51`](formal/Unified/PaperSampling.lean#L18) → [`Sampling.exact_bounded`](formal/Unified/ExactSampling.lean#L57) → [`Sampling.together_infinite`](formal/Unified/ExactSampling.lean#L50)

**223.** [`Paper.T51`](formal/Unified/PaperSampling.lean#L18) → [`Sampling.exact_bounded`](formal/Unified/ExactSampling.lean#L57) → [`Sampling.together_infinite`](formal/Unified/ExactSampling.lean#L50) → [`Sampling.finite_counter`](formal/Unified/FiniteSchedule.lean#L48)

**224.** [`Paper.T51`](formal/Unified/PaperSampling.lean#L18) → [`Sampling.exact_bounded`](formal/Unified/ExactSampling.lean#L57) → [`Sampling.together_infinite`](formal/Unified/ExactSampling.lean#L50) → [`Sampling.empty_counter`](formal/Unified/FiniteSchedule.lean#L58)

**225.** [`Paper.T51`](formal/Unified/PaperSampling.lean#L18) → [`Sampling.exact_bounded`](formal/Unified/ExactSampling.lean#L57) → [`Sampling.together_infinite`](formal/Unified/ExactSampling.lean#L50) → [`Sampling.empty_counter`](formal/Unified/FiniteSchedule.lean#L58) → [`Sampling.phases_counter`](formal/Unified/FiniteSchedule.lean#L32) → [`Sampling.witness`](formal/Unified/ObservationFailure.lean#L35)

**226.** [`Paper.T51`](formal/Unified/PaperSampling.lean#L18) → [`Sampling.exact_bounded`](formal/Unified/ExactSampling.lean#L57) → [`Sampling.together_infinite`](formal/Unified/ExactSampling.lean#L50) → [`Sampling.empty_counter`](formal/Unified/FiniteSchedule.lean#L58) → [`Sampling.phases_counter`](formal/Unified/FiniteSchedule.lean#L32)

**227.** [`Paper.T51`](formal/Unified/PaperSampling.lean#L18) → [`Sampling.exact_bounded`](formal/Unified/ExactSampling.lean#L57) → [`Sampling.together_infinite`](formal/Unified/ExactSampling.lean#L50) → [`Sampling.empty_counter`](formal/Unified/FiniteSchedule.lean#L58) → [`Sampling.phases_counter`](formal/Unified/FiniteSchedule.lean#L32) → [`Sampling.zero_jet`](formal/Unified/HarmonicPolynomial.lean#L51)

**228.** [`Paper.T51`](formal/Unified/PaperSampling.lean#L18) → [`Sampling.exact_bounded`](formal/Unified/ExactSampling.lean#L57) → [`Sampling.together_infinite`](formal/Unified/ExactSampling.lean#L50) → [`Sampling.empty_counter`](formal/Unified/FiniteSchedule.lean#L58) → [`Sampling.phases_counter`](formal/Unified/FiniteSchedule.lean#L32) → [`Sampling.witness`](formal/Unified/ObservationFailure.lean#L35) → [`Sampling.distinct`](formal/Unified/ObservationFailure.lean#L17)

**229.** [`Paper.T51`](formal/Unified/PaperSampling.lean#L18) → [`Sampling.exact_bounded`](formal/Unified/ExactSampling.lean#L57) → [`Sampling.entropy_decides`](formal/Unified/ExactSampling.lean#L37) → [`Contact.rigid_iff`](formal/Unified/PartialOrbit.lean#L47) → [`Contact.at_limit`](formal/Unified/PartialOrbit.lean#L32)

**230.** [`Paper.T51`](formal/Unified/PaperSampling.lean#L18) → [`Sampling.exact_bounded`](formal/Unified/ExactSampling.lean#L57) → [`Sampling.drift_decides`](formal/Unified/ExactSampling.lean#L41) → [`Contact.stationary_iff`](formal/Unified/DriftSamples.lean#L70) → [`Contact.drift_limit`](formal/Unified/DriftSamples.lean#L60)

</details>

<a id="route-33"></a>

### 33 · [`Paper.T52`](formal/Unified/PaperSampling.lean#L23)

排除 / Excluded　[`Contact.at_limit`](formal/Unified/PartialOrbit.lean#L32)

<details>
<summary>展开路径 · Show paths (7)</summary>

**231.** [`Paper.T52`](formal/Unified/PaperSampling.lean#L23) → [`Sampling.finite_counter`](formal/Unified/FiniteSchedule.lean#L48)

**232.** [`Paper.T52`](formal/Unified/PaperSampling.lean#L23) → [`Sampling.finite_counter`](formal/Unified/FiniteSchedule.lean#L48) → [`Sampling.phases_counter`](formal/Unified/FiniteSchedule.lean#L32) → [`Sampling.witness`](formal/Unified/ObservationFailure.lean#L35)

**233.** [`Paper.T52`](formal/Unified/PaperSampling.lean#L23) → [`Sampling.finite_counter`](formal/Unified/FiniteSchedule.lean#L48) → [`Sampling.phases_counter`](formal/Unified/FiniteSchedule.lean#L32) → [`Sampling.witness`](formal/Unified/ObservationFailure.lean#L35) → [`Sampling.equal_velocity`](formal/Unified/ObservationHits.lean#L42)

**234.** [`Paper.T52`](formal/Unified/PaperSampling.lean#L23) → [`Sampling.finite_counter`](formal/Unified/FiniteSchedule.lean#L48) → [`Sampling.phases_counter`](formal/Unified/FiniteSchedule.lean#L32) → [`Sampling.witness`](formal/Unified/ObservationFailure.lean#L35) → [`Sampling.definite`](formal/Unified/ObservationBlock.lean#L68)

**235.** [`Paper.T52`](formal/Unified/PaperSampling.lean#L23) → [`Sampling.finite_counter`](formal/Unified/FiniteSchedule.lean#L48) → [`Sampling.phases_counter`](formal/Unified/FiniteSchedule.lean#L32) → [`Sampling.witness`](formal/Unified/ObservationFailure.lean#L35) → [`Sampling.distinct`](formal/Unified/ObservationFailure.lean#L17) → [`Sampling.necessary`](formal/Unified/PairedPurity.lean#L36) → [`Sampling.purity`](formal/Unified/PairedPurity.lean#L22)

**236.** [`Paper.T52`](formal/Unified/PaperSampling.lean#L23) → [`Sampling.finite_counter`](formal/Unified/FiniteSchedule.lean#L48) → [`Sampling.phases_counter`](formal/Unified/FiniteSchedule.lean#L32) → [`Sampling.witness`](formal/Unified/ObservationFailure.lean#L35) → [`Sampling.reference`](formal/Unified/ObservationHits.lean#L31)

**237.** [`Paper.T52`](formal/Unified/PaperSampling.lean#L23) → [`Sampling.dimension_count`](formal/Unified/FiniteSchedule.lean#L28)

</details>

<a id="route-34"></a>

### 34 · [`Paper.T53`](formal/Unified/PaperSampling.lean#L29)

排除 / Excluded　[`Incidence.Isolated.dimension`](formal/Unified/IsolatedDimension.lean#L57) · [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22)

<details>
<summary>展开路径 · Show paths (10)</summary>

**238.** [`Paper.T53`](formal/Unified/PaperSampling.lean#L29) → [`FiniteTests.known`](formal/Unified/StepParameters.lean#L21)

**239.** [`Paper.T53`](formal/Unified/PaperSampling.lean#L29) → [`FiniteTests.known`](formal/Unified/StepParameters.lean#L21) → [`FiniteTests.finite_selection`](formal/Unified/FiniteCertificate.lean#L49)

**240.** [`Paper.T53`](formal/Unified/PaperSampling.lean#L29) → [`FiniteTests.known`](formal/Unified/StepParameters.lean#L21) → [`FiniteTests.finite_selection`](formal/Unified/FiniteCertificate.lean#L49) → [`FiniteTests.select_drift`](formal/Unified/MomentTests.lean#L63)

**241.** [`Paper.T53`](formal/Unified/PaperSampling.lean#L29) → [`FiniteTests.known`](formal/Unified/StepParameters.lean#L21) → [`FiniteTests.finite_selection`](formal/Unified/FiniteCertificate.lean#L49) → [`FiniteTests.select_spectrum`](formal/Unified/MomentTests.lean#L71)

**242.** [`Paper.T53`](formal/Unified/PaperSampling.lean#L29) → [`FiniteTests.known`](formal/Unified/StepParameters.lean#L21) → [`FiniteTests.finite_selection`](formal/Unified/FiniteCertificate.lean#L49) → [`FiniteTests.select_drift`](formal/Unified/MomentTests.lean#L63) → [`FiniteTests.select_tests`](formal/Unified/MatrixTests.lean#L62) → [`FiniteTests.compress`](formal/Unified/NoetherianTests.lean#L38)

**243.** [`Paper.T53`](formal/Unified/PaperSampling.lean#L29) → [`FiniteTests.known`](formal/Unified/StepParameters.lean#L21) → [`FiniteTests.finite_selection`](formal/Unified/FiniteCertificate.lean#L49) → [`FiniteTests.select_drift`](formal/Unified/MomentTests.lean#L63) → [`FiniteTests.select_tests`](formal/Unified/MatrixTests.lean#L62) → [`FiniteTests.compress`](formal/Unified/NoetherianTests.lean#L38) → [`FiniteTests.select`](formal/Unified/NoetherianTests.lean#L15)

**244.** [`Paper.T53`](formal/Unified/PaperSampling.lean#L29) → [`FiniteTests.prefix_bound`](formal/Unified/TestPrefix.lean#L72)

**245.** [`Paper.T53`](formal/Unified/PaperSampling.lean#L29) → [`FiniteTests.prefix_bound`](formal/Unified/TestPrefix.lean#L72) → [`FiniteTests.uniform`](formal/Unified/FixedDimension.lean#L65) → [`FiniteTests.two_steps`](formal/Unified/FixedDimension.lean#L21)

**246.** [`Paper.T53`](formal/Unified/PaperSampling.lean#L29) → [`FiniteTests.prefix_bound`](formal/Unified/TestPrefix.lean#L72) → [`FiniteTests.schedule_inj`](formal/Unified/FixedDimension.lean#L40)

**247.** [`Paper.T53`](formal/Unified/PaperSampling.lean#L29) → [`FiniteTests.prefix_bound`](formal/Unified/TestPrefix.lean#L72) → [`FiniteTests.rescale`](formal/Unified/TestPrefix.lean#L36)

</details>

<a id="route-35"></a>

### 35 · [`Paper.T54`](formal/Unified/PaperSampling.lean#L36)

排除 / Excluded　[`Contact.at_limit`](formal/Unified/PartialOrbit.lean#L32)

<details>
<summary>展开路径 · Show paths (7)</summary>

**248.** [`Paper.T54`](formal/Unified/PaperSampling.lean#L36) → [`Incidence.Isolated.dimension`](formal/Unified/IsolatedDimension.lean#L57)

**249.** [`Paper.T54`](formal/Unified/PaperSampling.lean#L36) → [`Incidence.Isolated.dimension`](formal/Unified/IsolatedDimension.lean#L57) → [`Incidence.isolated_bound`](formal/Unified/IsolatedDimension.lean#L26)

**250.** [`Paper.T54`](formal/Unified/PaperSampling.lean#L36) → [`Incidence.Isolated.dimension`](formal/Unified/IsolatedDimension.lean#L57) → [`Incidence.isolated_bound`](formal/Unified/IsolatedDimension.lean#L26) → [`Incidence.reduction`](formal/Unified/DimensionDrop.lean#L18)

**251.** [`Paper.T54`](formal/Unified/PaperSampling.lean#L36) → [`Incidence.Isolated.dimension`](formal/Unified/IsolatedDimension.lean#L57) → [`Incidence.isolated_bound`](formal/Unified/IsolatedDimension.lean#L26) → [`Incidence.reduction`](formal/Unified/DimensionDrop.lean#L18) → [`Incidence.pullback`](formal/Unified/FiberChart.lean#L38)

**252.** [`Paper.T54`](formal/Unified/PaperSampling.lean#L36) → [`Incidence.Isolated.dimension`](formal/Unified/IsolatedDimension.lean#L57) → [`Incidence.isolated_bound`](formal/Unified/IsolatedDimension.lean#L26) → [`Incidence.reduction`](formal/Unified/DimensionDrop.lean#L18) → [`Incidence.change_inverse`](formal/Unified/RegularGraph.lean#L54)

**253.** [`Paper.T54`](formal/Unified/PaperSampling.lean#L36) → [`Incidence.Isolated.dimension`](formal/Unified/IsolatedDimension.lean#L57) → [`Incidence.isolated_bound`](formal/Unified/IsolatedDimension.lean#L26) → [`Incidence.regular`](formal/Unified/DirectionalZeros.lean#L50)

**254.** [`Paper.T54`](formal/Unified/PaperSampling.lean#L36) → [`Incidence.Isolated.dimension`](formal/Unified/IsolatedDimension.lean#L57) → [`Incidence.isolated_bound`](formal/Unified/IsolatedDimension.lean#L26) → [`Incidence.regular`](formal/Unified/DirectionalZeros.lean#L50) → [`Incidence.flat_line`](formal/Unified/DirectionalZeros.lean#L37)

</details>

<a id="route-36"></a>

### 36 · [`Paper.T55`](formal/Unified/PaperSampling.lean#L42)

排除 / Excluded　[`Incidence.slice_bound`](formal/Unified/SliceBound.lean#L45)

<details>
<summary>展开路径 · Show paths (11)</summary>

**255.** [`Paper.T55`](formal/Unified/PaperSampling.lean#L42) → [`Incidence.succeeds_on`](formal/Unified/GenericEntropy.lean#L49)

**256.** [`Paper.T55`](formal/Unified/PaperSampling.lean#L42) → [`Incidence.uniform_generic`](formal/Unified/UniformEntropy.lean#L77)

**257.** [`Paper.T55`](formal/Unified/PaperSampling.lean#L42) → [`Incidence.uniform_generic`](formal/Unified/UniformEntropy.lean#L77) → [`Incidence.uniform_dimension`](formal/Unified/UniformEntropy.lean#L49) → [`Incidence.restricted_bound`](formal/Unified/AnalyticSubfamily.lean#L39)

**258.** [`Paper.T55`](formal/Unified/PaperSampling.lean#L42) → [`Incidence.uniform_generic`](formal/Unified/UniformEntropy.lean#L77) → [`Incidence.uniform_dimension`](formal/Unified/UniformEntropy.lean#L49) → [`Incidence.bad_subset`](formal/Unified/UniformEntropy.lean#L34) → [`Incidence.affine_of_samples`](formal/Unified/AffineDetection.lean#L51)

**259.** [`Paper.T55`](formal/Unified/PaperSampling.lean#L42) → [`Incidence.uniform_generic`](formal/Unified/UniformEntropy.lean#L77) → [`Incidence.uniform_dimension`](formal/Unified/UniformEntropy.lean#L49) → [`Incidence.bad_subset`](formal/Unified/UniformEntropy.lean#L34) → [`Incidence.affine_of_samples`](formal/Unified/AffineDetection.lean#L51) → [`Incidence.detect_constant`](formal/Unified/ScalarExceptions.lean#L71) → [`Incidence.scalar_representation`](formal/Unified/ScalarResponse.lean#L72)

**260.** [`Paper.T55`](formal/Unified/PaperSampling.lean#L42) → [`Incidence.uniform_generic`](formal/Unified/UniformEntropy.lean#L77) → [`Incidence.uniform_dimension`](formal/Unified/UniformEntropy.lean#L49) → [`Incidence.bad_subset`](formal/Unified/UniformEntropy.lean#L34) → [`Incidence.affine_of_samples`](formal/Unified/AffineDetection.lean#L51) → [`Incidence.detect_constant`](formal/Unified/ScalarExceptions.lean#L71) → [`Incidence.scalar_representation`](formal/Unified/ScalarResponse.lean#L72) → [`Incidence.recurrence`](formal/Unified/ScalarRecurrence.lean#L17)

**261.** [`Paper.T55`](formal/Unified/PaperSampling.lean#L42) → [`Incidence.uniform_generic`](formal/Unified/UniformEntropy.lean#L77) → [`Incidence.uniform_dimension`](formal/Unified/UniformEntropy.lean#L49) → [`Incidence.restricted_bound`](formal/Unified/AnalyticSubfamily.lean#L39) → [`Incidence.substitute_isolated`](formal/Unified/AnalyticSubfamily.lean#L28) → [`Incidence.isolated_incidence`](formal/Unified/IsolatedSamples.lean#L71)

**262.** [`Paper.T55`](formal/Unified/PaperSampling.lean#L42) → [`Incidence.uniform_generic`](formal/Unified/UniformEntropy.lean#L77) → [`Incidence.uniform_dimension`](formal/Unified/UniformEntropy.lean#L49) → [`Incidence.restricted_bound`](formal/Unified/AnalyticSubfamily.lean#L39) → [`Incidence.substitute_isolated`](formal/Unified/AnalyticSubfamily.lean#L28) → [`Incidence.isolated_incidence`](formal/Unified/IsolatedSamples.lean#L71) → [`Incidence.isolated_fit`](formal/Unified/IsolatedSamples.lean#L40) → [`Incidence.sound`](formal/Unified/ReadingEquation.lean#L59)

**263.** [`Paper.T55`](formal/Unified/PaperSampling.lean#L42) → [`Incidence.uniform_generic`](formal/Unified/UniformEntropy.lean#L77) → [`Incidence.uniform_dimension`](formal/Unified/UniformEntropy.lean#L49) → [`Incidence.restricted_bound`](formal/Unified/AnalyticSubfamily.lean#L39) → [`Incidence.substitute_isolated`](formal/Unified/AnalyticSubfamily.lean#L28) → [`Incidence.isolated_incidence`](formal/Unified/IsolatedSamples.lean#L71) → [`Incidence.isolated_fit`](formal/Unified/IsolatedSamples.lean#L40) → [`Incidence.sound`](formal/Unified/ReadingEquation.lean#L59) → [`Incidence.moment_zero`](formal/Unified/ReadingEquation.lean#L46) → [`Incidence.finite_powers`](formal/Unified/FinitePowers.lean#L42)

**264.** [`Paper.T55`](formal/Unified/PaperSampling.lean#L42) → [`Incidence.uniform_generic`](formal/Unified/UniformEntropy.lean#L77) → [`Incidence.uniform_dimension`](formal/Unified/UniformEntropy.lean#L49) → [`Incidence.restricted_bound`](formal/Unified/AnalyticSubfamily.lean#L39) → [`Incidence.complete`](formal/Unified/ReadingEquation.lean#L76) → [`Incidence.residual_zero`](formal/Unified/ReadingEquation.lean#L54) → [`Incidence.residual_zero._simp_1_5`](formal/Unified/ReadingEquation.lean#L54) → [`Incidence.log_zero`](formal/Unified/LogEquation.lean#L32)

**265.** [`Paper.T55`](formal/Unified/PaperSampling.lean#L42) → [`Incidence.uniform_generic`](formal/Unified/UniformEntropy.lean#L77) → [`Incidence.uniform_dimension`](formal/Unified/UniformEntropy.lean#L49) → [`Incidence.reduced_dimension`](formal/Unified/ReducedModel.lean#L48)

</details>

<a id="route-37"></a>

### 37 · [`Paper.T55_refined`](formal/Unified/PaperSlice.lean#L16)

排除 / Excluded　[`Incidence.uniform_generic`](formal/Unified/UniformEntropy.lean#L77)

<details>
<summary>展开路径 · Show paths (14)</summary>

**266.** [`Paper.T55_refined`](formal/Unified/PaperSlice.lean#L16) → [`Incidence.succeeds_on`](formal/Unified/GenericEntropy.lean#L49)

**267.** [`Paper.T55_refined`](formal/Unified/PaperSlice.lean#L16) → [`Incidence.slice_generic`](formal/Unified/SliceBound.lean#L63)

**268.** [`Paper.T55_refined`](formal/Unified/PaperSlice.lean#L16) → [`Incidence.slice_generic`](formal/Unified/SliceBound.lean#L63) → [`Incidence.slice_bound`](formal/Unified/SliceBound.lean#L45)

**269.** [`Paper.T55_refined`](formal/Unified/PaperSlice.lean#L16) → [`Incidence.slice_generic`](formal/Unified/SliceBound.lean#L63) → [`Incidence.slice_bound`](formal/Unified/SliceBound.lean#L45) → [`Incidence.slice_dimension`](formal/Unified/SliceCodimension.lean#L72)

**270.** [`Paper.T55_refined`](formal/Unified/PaperSlice.lean#L16) → [`Incidence.slice_generic`](formal/Unified/SliceBound.lean#L63) → [`Incidence.slice_bound`](formal/Unified/SliceBound.lean#L45) → [`Incidence.slice_dimension`](formal/Unified/SliceCodimension.lean#L72) → [`Incidence.gauge_onto`](formal/Unified/SliceCodimension.lean#L53)

**271.** [`Paper.T55_refined`](formal/Unified/PaperSlice.lean#L16) → [`Incidence.slice_generic`](formal/Unified/SliceBound.lean#L63) → [`Incidence.slice_bound`](formal/Unified/SliceBound.lean#L45) → [`Incidence.slice_cover`](formal/Unified/SliceBound.lean#L27) → [`Incidence.in_slice`](formal/Unified/SliceWitness.lean#L27)

**272.** [`Paper.T55_refined`](formal/Unified/PaperSlice.lean#L16) → [`Incidence.slice_generic`](formal/Unified/SliceBound.lean#L63) → [`Incidence.slice_bound`](formal/Unified/SliceBound.lean#L45) → [`Incidence.slice_cover`](formal/Unified/SliceBound.lean#L27) → [`Incidence.in_slice`](formal/Unified/SliceWitness.lean#L27) → [`Incidence.represent`](formal/Unified/SliceRepresentative.lean#L24)

**273.** [`Paper.T55_refined`](formal/Unified/PaperSlice.lean#L16) → [`Incidence.slice_generic`](formal/Unified/SliceBound.lean#L63) → [`Incidence.slice_bound`](formal/Unified/SliceBound.lean#L45) → [`Incidence.slice_cover`](formal/Unified/SliceBound.lean#L27) → [`Incidence.in_slice`](formal/Unified/SliceWitness.lean#L27) → [`Incidence.set_row`](formal/Unified/RowPhases.lean#L36)

**274.** [`Paper.T55_refined`](formal/Unified/PaperSlice.lean#L16) → [`Incidence.slice_generic`](formal/Unified/SliceBound.lean#L63) → [`Incidence.slice_bound`](formal/Unified/SliceBound.lean#L45) → [`Incidence.slice_cover`](formal/Unified/SliceBound.lean#L27) → [`Incidence.in_slice`](formal/Unified/SliceWitness.lean#L27) → [`Incidence.rotate_diag`](formal/Unified/UnitaryCoordinates.lean#L60)

**275.** [`Paper.T55_refined`](formal/Unified/PaperSlice.lean#L16) → [`Incidence.slice_generic`](formal/Unified/SliceBound.lean#L63) → [`Incidence.slice_bound`](formal/Unified/SliceBound.lean#L45) → [`Incidence.slice_cover`](formal/Unified/SliceBound.lean#L27) → [`Incidence.in_slice`](formal/Unified/SliceWitness.lean#L27) → [`Incidence.reduced_solution`](formal/Unified/ReducedModel.lean#L26)

**276.** [`Paper.T55_refined`](formal/Unified/PaperSlice.lean#L16) → [`Incidence.slice_generic`](formal/Unified/SliceBound.lean#L63) → [`Incidence.slice_bound`](formal/Unified/SliceBound.lean#L45) → [`Incidence.limit_parameters`](formal/Unified/SliceBound.lean#L37) → [`Incidence.restricted_bound`](formal/Unified/AnalyticSubfamily.lean#L39)

**277.** [`Paper.T55_refined`](formal/Unified/PaperSlice.lean#L16) → [`Incidence.slice_generic`](formal/Unified/SliceBound.lean#L63) → [`Incidence.slice_bound`](formal/Unified/SliceBound.lean#L45) → [`Incidence.slice_cover`](formal/Unified/SliceBound.lean#L27) → [`Incidence.affine_of_samples`](formal/Unified/AffineDetection.lean#L51) → [`Incidence.detect_constant`](formal/Unified/ScalarExceptions.lean#L71)

**278.** [`Paper.T55_refined`](formal/Unified/PaperSlice.lean#L16) → [`Incidence.slice_generic`](formal/Unified/SliceBound.lean#L63) → [`Incidence.slice_bound`](formal/Unified/SliceBound.lean#L45) → [`Incidence.scalar_bound`](formal/Unified/ScalarExceptions.lean#L60) → [`Incidence.Isolated.dimension`](formal/Unified/IsolatedDimension.lean#L57)

**279.** [`Paper.T55_refined`](formal/Unified/PaperSlice.lean#L16) → [`Incidence.slice_generic`](formal/Unified/SliceBound.lean#L63) → [`Incidence.slice_bound`](formal/Unified/SliceBound.lean#L45) → [`Incidence.limit_parameters`](formal/Unified/SliceBound.lean#L37) → [`Incidence.restricted_bound`](formal/Unified/AnalyticSubfamily.lean#L39) → [`Incidence.substitute_isolated`](formal/Unified/AnalyticSubfamily.lean#L28) → [`Incidence.isolated_incidence`](formal/Unified/IsolatedSamples.lean#L71) → [`Incidence.isolated_fit`](formal/Unified/IsolatedSamples.lean#L40) → [`Incidence.time_isolated`](formal/Unified/IsolatedSamples.lean#L31) → [`Contact.finite_hits`](formal/Unified/PartialOrbit.lean#L55)

</details>

<a id="route-38"></a>

### 38 · [`Paper.T56`](formal/Unified/PaperSampling.lean#L53)

排除 / Excluded　[`Incidence.scalar_representation`](formal/Unified/ScalarResponse.lean#L72)

<details>
<summary>展开路径 · Show paths (7)</summary>

**280.** [`Paper.T56`](formal/Unified/PaperSampling.lean#L53) → [`Incidence.fixed_window`](formal/Unified/KnownBound.lean#L55)

**281.** [`Paper.T56`](formal/Unified/PaperSampling.lean#L53) → [`Incidence.fixed_generic`](formal/Unified/KnownBound.lean#L49)

**282.** [`Paper.T56`](formal/Unified/PaperSampling.lean#L53) → [`Incidence.fixed_generic`](formal/Unified/KnownBound.lean#L49) → [`Incidence.fixed_dimension`](formal/Unified/KnownBound.lean#L41)

**283.** [`Paper.T56`](formal/Unified/PaperSampling.lean#L53) → [`Incidence.fixed_generic`](formal/Unified/KnownBound.lean#L49) → [`Incidence.fixed_dimension`](formal/Unified/KnownBound.lean#L41) → [`Incidence.fixed_subset`](formal/Unified/KnownBound.lean#L27) → [`Incidence.affine_from_anchor`](formal/Unified/FixedGenerator.lean#L59)

**284.** [`Paper.T56`](formal/Unified/PaperSampling.lean#L53) → [`Incidence.fixed_generic`](formal/Unified/KnownBound.lean#L49) → [`Incidence.fixed_dimension`](formal/Unified/KnownBound.lean#L41) → [`Incidence.family_bound`](formal/Unified/AnalyticFamily.lean#L34)

**285.** [`Paper.T56`](formal/Unified/PaperSampling.lean#L53) → [`Incidence.fixed_generic`](formal/Unified/KnownBound.lean#L49) → [`Incidence.fixed_dimension`](formal/Unified/KnownBound.lean#L41) → [`Incidence.restricted_bound`](formal/Unified/AnalyticSubfamily.lean#L39)

**286.** [`Paper.T56`](formal/Unified/PaperSampling.lean#L53) → [`Incidence.fixed_generic`](formal/Unified/KnownBound.lean#L49) → [`Incidence.fixed_dimension`](formal/Unified/KnownBound.lean#L41) → [`Incidence.restricted_bound`](formal/Unified/AnalyticSubfamily.lean#L39) → [`Incidence.substitute_isolated`](formal/Unified/AnalyticSubfamily.lean#L28) → [`Incidence.isolated_incidence`](formal/Unified/IsolatedSamples.lean#L71) → [`Incidence.isolated_fit`](formal/Unified/IsolatedSamples.lean#L40) → [`Incidence.time_isolated`](formal/Unified/IsolatedSamples.lean#L31) → [`Contact.finite_hits`](formal/Unified/PartialOrbit.lean#L55)

</details>

<a id="route-39"></a>

### 39 · [`Paper.T57`](formal/Unified/PaperBounds.lean#L16)

排除 / Excluded　[`Incidence.fixed_generic`](formal/Unified/KnownBound.lean#L49)

<details>
<summary>展开路径 · Show paths (8)</summary>

**287.** [`Paper.T57`](formal/Unified/PaperBounds.lean#L16) → [`Lower.lower`](formal/Unified/SamplingLowerBound.lean#L57)

**288.** [`Paper.T57`](formal/Unified/PaperBounds.lean#L16) → [`Lower.lower`](formal/Unified/SamplingLowerBound.lean#L57) → [`Lower.all_fail`](formal/Unified/SamplingLowerBound.lean#L36)

**289.** [`Paper.T57`](formal/Unified/PaperBounds.lean#L16) → [`Lower.lower`](formal/Unified/SamplingLowerBound.lean#L57) → [`Lower.all_fail`](formal/Unified/SamplingLowerBound.lean#L36) → [`Lower.counter`](formal/Unified/SamplingLowerBound.lean#L19) → [`Lower.invisible`](formal/Unified/Undersampling.lean#L45)

**290.** [`Paper.T57`](formal/Unified/PaperBounds.lean#L16) → [`Lower.lower`](formal/Unified/SamplingLowerBound.lean#L57) → [`Lower.all_fail`](formal/Unified/SamplingLowerBound.lean#L36) → [`Lower.counter`](formal/Unified/SamplingLowerBound.lean#L19) → [`Lower.invisible`](formal/Unified/Undersampling.lean#L45) → [`Lower.amplitude_zero`](formal/Unified/OffDiagonalSignal.lean#L33)

**291.** [`Paper.T57`](formal/Unified/PaperBounds.lean#L16) → [`Lower.lower`](formal/Unified/SamplingLowerBound.lean#L57) → [`Lower.all_fail`](formal/Unified/SamplingLowerBound.lean#L36) → [`Lower.counter`](formal/Unified/SamplingLowerBound.lean#L19) → [`Lower.invisible`](formal/Unified/Undersampling.lean#L45) → [`Lower.amplitude_zero`](formal/Unified/OffDiagonalSignal.lean#L33) → [`Lower.unique_gap`](formal/Unified/DistinctGaps.lean#L45)

**292.** [`Paper.T57`](formal/Unified/PaperBounds.lean#L16) → [`Lower.lower`](formal/Unified/SamplingLowerBound.lean#L57) → [`Lower.all_fail`](formal/Unified/SamplingLowerBound.lean#L36) → [`Lower.counter`](formal/Unified/SamplingLowerBound.lean#L19) → [`Lower.orbit_ode`](formal/Unified/SignalOrbit.lean#L48)

**293.** [`Paper.T57`](formal/Unified/PaperBounds.lean#L16) → [`Lower.lower`](formal/Unified/SamplingLowerBound.lean#L57) → [`Lower.all_fail`](formal/Unified/SamplingLowerBound.lean#L36) → [`Lower.counter`](formal/Unified/SamplingLowerBound.lean#L19) → [`Lower.not_rigid`](formal/Unified/SignalPurity.lean#L35)

**294.** [`Paper.T57`](formal/Unified/PaperBounds.lean#L16) → [`Lower.lower`](formal/Unified/SamplingLowerBound.lean#L57) → [`Lower.all_fail`](formal/Unified/SamplingLowerBound.lean#L36) → [`Lower.counter`](formal/Unified/SamplingLowerBound.lean#L19) → [`Lower.not_rigid`](formal/Unified/SignalPurity.lean#L35) → [`Lower.excess`](formal/Unified/SignalPurity.lean#L21)

</details>

<a id="route-40"></a>

### 40 · [`Paper.T58`](formal/Unified/PaperBounds.lean#L22)

排除 / Excluded　[`Incidence.fixed_generic`](formal/Unified/KnownBound.lean#L49)

<details>
<summary>展开路径 · Show paths (5)</summary>

**295.** [`Paper.T58`](formal/Unified/PaperBounds.lean#L22) → [`Lower.joint_fail`](formal/Unified/SamplingLowerBound.lean#L45)

**296.** [`Paper.T58`](formal/Unified/PaperBounds.lean#L22) → [`Lower.joint_fail`](formal/Unified/SamplingLowerBound.lean#L45) → [`Lower.counter`](formal/Unified/SamplingLowerBound.lean#L19)

**297.** [`Paper.T58`](formal/Unified/PaperBounds.lean#L22) → [`Lower.joint_fail`](formal/Unified/SamplingLowerBound.lean#L45) → [`Lower.counter`](formal/Unified/SamplingLowerBound.lean#L19) → [`Lower.drift_sample`](formal/Unified/SignalOrbit.lean#L64)

**298.** [`Paper.T58`](formal/Unified/PaperBounds.lean#L22) → [`Lower.joint_fail`](formal/Unified/SamplingLowerBound.lean#L45) → [`Lower.counter`](formal/Unified/SamplingLowerBound.lean#L19) → [`Lower.reference_rigid`](formal/Unified/SignalStates.lean#L54)

**299.** [`Paper.T58`](formal/Unified/PaperBounds.lean#L22) → [`Lower.joint_fail`](formal/Unified/SamplingLowerBound.lean#L45) → [`Lower.counter`](formal/Unified/SamplingLowerBound.lean#L19) → [`Lower.not_rigid`](formal/Unified/SignalPurity.lean#L35) → [`Lower.excess`](formal/Unified/SignalPurity.lean#L21)

</details>

<a id="route-41"></a>

### 41 · [`Paper.T59`](formal/Unified/PaperBounds.lean#L34)

排除 / Excluded　[`Incidence.uniform_generic`](formal/Unified/UniformEntropy.lean#L77)

<details>
<summary>展开路径 · Show paths (5)</summary>

**300.** [`Paper.T59`](formal/Unified/PaperBounds.lean#L34) → [`Incidence.bracket`](formal/Unified/ScheduleBounds.lean#L57)

**301.** [`Paper.T59`](formal/Unified/PaperBounds.lean#L34) → [`Incidence.bracket`](formal/Unified/ScheduleBounds.lean#L57) → [`Incidence.adequate`](formal/Unified/ScheduleBounds.lean#L44)

**302.** [`Paper.T59`](formal/Unified/PaperBounds.lean#L34) → [`Incidence.bracket`](formal/Unified/ScheduleBounds.lean#L57) → [`Incidence.adequate`](formal/Unified/ScheduleBounds.lean#L44) → [`Incidence.fixed_generic`](formal/Unified/KnownBound.lean#L49)

**303.** [`Paper.T59`](formal/Unified/PaperBounds.lean#L34) → [`Incidence.bracket`](formal/Unified/ScheduleBounds.lean#L57) → [`Incidence.necessary`](formal/Unified/ScheduleBounds.lean#L49)

**304.** [`Paper.T59`](formal/Unified/PaperBounds.lean#L34) → [`Incidence.bracket`](formal/Unified/ScheduleBounds.lean#L57) → [`Incidence.necessary`](formal/Unified/ScheduleBounds.lean#L49) → [`Lower.lower`](formal/Unified/SamplingLowerBound.lean#L57)

</details>

<a id="route-42"></a>

### 42 · [`Paper.T60`](formal/Unified/PaperBounds.lean#L39)

排除 / Excluded　[`Incidence.fixed_generic`](formal/Unified/KnownBound.lean#L49)

<details>
<summary>展开路径 · Show paths (7)</summary>

**305.** [`Paper.T60`](formal/Unified/PaperBounds.lean#L39) → [`Incidence.select_in`](formal/Unified/SparseSchedule.lean#L27)

**306.** [`Paper.T60`](formal/Unified/PaperBounds.lean#L39) → [`Incidence.sparse`](formal/Unified/SparseSchedule.lean#L70)

**307.** [`Paper.T60`](formal/Unified/PaperBounds.lean#L39) → [`Incidence.sparse`](formal/Unified/SparseSchedule.lean#L70) → [`Incidence.escape`](formal/Unified/SparseSchedule.lean#L55)

**308.** [`Paper.T60`](formal/Unified/PaperBounds.lean#L39) → [`Incidence.select_in`](formal/Unified/SparseSchedule.lean#L27) → [`Incidence.bad_transfer`](formal/Unified/ChangeBasis.lean#L87)

**309.** [`Paper.T60`](formal/Unified/PaperBounds.lean#L39) → [`Incidence.select_in`](formal/Unified/SparseSchedule.lean#L27) → [`Incidence.box`](formal/Unified/ScheduleBounds.lean#L34)

**310.** [`Paper.T60`](formal/Unified/PaperBounds.lean#L39) → [`Incidence.select_in`](formal/Unified/SparseSchedule.lean#L27) → [`Incidence.box`](formal/Unified/ScheduleBounds.lean#L34) → [`Incidence.uniform_generic`](formal/Unified/UniformEntropy.lean#L77)

**311.** [`Paper.T60`](formal/Unified/PaperBounds.lean#L39) → [`Sampling.exact_bounded`](formal/Unified/ExactSampling.lean#L57)

</details>

<a id="route-43"></a>

### 43 · [`Window.analytic_only`](formal/Unified/WindowExamples.lean#L33)

排除 / Excluded　[`Incidence.uniform_generic`](formal/Unified/UniformEntropy.lean#L77)

<details>
<summary>展开路径 · Show paths (2)</summary>

**312.** [`Window.analytic_only`](formal/Unified/WindowExamples.lean#L33) → [`Chart.analytic_paths`](formal/Unified/AnalyticPaths.lean#L36)

**313.** [`Window.analytic_only`](formal/Unified/WindowExamples.lean#L33) → [`Window.equivalences`](formal/Unified/WindowEquivalence.lean#L70)

</details>

<a id="route-44"></a>

### 44 · [`ShortExamples.finite_lifetime`](formal/Unified/FiniteLifetime.lean#L43)

排除 / Excluded　[`Paper.T28`](formal/Unified/PaperOrbit.lean#L22)

<details>
<summary>展开路径 · Show paths (1)</summary>

**314.** [`ShortExamples.finite_lifetime`](formal/Unified/FiniteLifetime.lean#L43) → [`ShortExamples.legal`](formal/Unified/FiniteLifetime.lean#L22)

</details>

<a id="route-45"></a>

### 45 · [`ShortExamples.strict`](formal/Unified/HiddenExample.lean#L28)

排除 / Excluded　[`Paper.T28`](formal/Unified/PaperOrbit.lean#L22)

<details>
<summary>展开路径 · Show paths (4)</summary>

**315.** [`ShortExamples.strict`](formal/Unified/HiddenExample.lean#L28) → [`ShortExamples.returns`](formal/Unified/HiddenExample.lean#L13)

**316.** [`ShortExamples.strict`](formal/Unified/HiddenExample.lean#L28) → [`ShortExamples.diverges`](formal/Unified/HiddenExample.lean#L16)

**317.** [`ShortExamples.strict`](formal/Unified/HiddenExample.lean#L28) → [`ShortExamples.loop_rigid`](formal/Unified/QubitLoop.lean#L21)

**318.** [`ShortExamples.strict`](formal/Unified/HiddenExample.lean#L28) → [`ShortExamples.loop_small`](formal/Unified/QubitLoop.lean#L55)

</details>

<a id="route-46"></a>

### 46 · [`Paper.T61`](formal/Unified/PaperTolerance.lean#L16)

排除 / Excluded　[`Tolerance.counter`](formal/Unified/ToleranceWitness.lean#L54)

<details>
<summary>展开路径 · Show paths (9)</summary>

**319.** [`Paper.T61`](formal/Unified/PaperTolerance.lean#L16) → [`Tolerance.exact_window`](formal/Unified/ExactContact.lean#L51)

**320.** [`Paper.T61`](formal/Unified/PaperTolerance.lean#L16) → [`Tolerance.exact_window`](formal/Unified/ExactContact.lean#L51) → [`Tolerance.exact_orbit`](formal/Unified/ExactContact.lean#L46)

**321.** [`Paper.T61`](formal/Unified/PaperTolerance.lean#L16) → [`Tolerance.exact_window`](formal/Unified/ExactContact.lean#L51) → [`Tolerance.exact_orbit`](formal/Unified/ExactContact.lean#L46) → [`Tolerance.exact_hits`](formal/Unified/ExactContact.lean#L19)

**322.** [`Paper.T61`](formal/Unified/PaperTolerance.lean#L16) → [`Tolerance.exact_window`](formal/Unified/ExactContact.lean#L51) → [`Tolerance.exact_orbit`](formal/Unified/ExactContact.lean#L46) → [`Tolerance.exact_hits`](formal/Unified/ExactContact.lean#L19) → [`Tolerance.flat_sum`](formal/Unified/FlatSamples.lean#L37)

**323.** [`Paper.T61`](formal/Unified/PaperTolerance.lean#L16) → [`Tolerance.exact_window`](formal/Unified/ExactContact.lean#L51) → [`Tolerance.exact_orbit`](formal/Unified/ExactContact.lean#L46) → [`Tolerance.exact_hits`](formal/Unified/ExactContact.lean#L19) → [`Tolerance.flat_sum`](formal/Unified/FlatSamples.lean#L37) → [`Tolerance.flat_log`](formal/Unified/FlatLog.lean#L19)

**324.** [`Paper.T61`](formal/Unified/PaperTolerance.lean#L16) → [`Tolerance.exact_window`](formal/Unified/ExactContact.lean#L51) → [`Tolerance.exact_orbit`](formal/Unified/ExactContact.lean#L46) → [`Tolerance.exact_hits`](formal/Unified/ExactContact.lean#L19) → [`Tolerance.flat_sum`](formal/Unified/FlatSamples.lean#L37) → [`Tolerance.flat_log`](formal/Unified/FlatLog.lean#L19) → [`Tolerance.minimum_power`](formal/Unified/NearLog.lean#L19)

**325.** [`Paper.T61`](formal/Unified/PaperTolerance.lean#L16) → [`Tolerance.exact_window`](formal/Unified/ExactContact.lean#L51) → [`Tolerance.exact_orbit`](formal/Unified/ExactContact.lean#L46) → [`Tolerance.exact_hits`](formal/Unified/ExactContact.lean#L19) → [`Tolerance.flat_sum`](formal/Unified/FlatSamples.lean#L37) → [`Tolerance.flat_log`](formal/Unified/FlatLog.lean#L19) → [`Tolerance.no_near_log`](formal/Unified/NearLog.lean#L32)

**326.** [`Paper.T61`](formal/Unified/PaperTolerance.lean#L16) → [`Tolerance.exact_window`](formal/Unified/ExactContact.lean#L51) → [`Tolerance.exact_orbit`](formal/Unified/ExactContact.lean#L46) → [`Contact.at_limit`](formal/Unified/PartialOrbit.lean#L32)

**327.** [`Paper.T61`](formal/Unified/PaperTolerance.lean#L16) → [`Tolerance.exact_window`](formal/Unified/ExactContact.lean#L51) → [`Tolerance.exact_orbit`](formal/Unified/ExactContact.lean#L46) → [`Contact.at_limit`](formal/Unified/PartialOrbit.lean#L32) → [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22)

</details>

<a id="route-47"></a>

### 47 · [`Paper.T61_sequence`](formal/Unified/PaperTolerance.lean#L21)

排除 / Excluded　[`Paper.T28`](formal/Unified/PaperOrbit.lean#L22)

<details>
<summary>展开路径 · Show paths (1)</summary>

**328.** [`Paper.T61_sequence`](formal/Unified/PaperTolerance.lean#L21) → [`Tolerance.sequence_iff`](formal/Unified/ToleranceSequence.lean#L21)

</details>

<a id="route-48"></a>

### 48 · [`Paper.T62`](formal/Unified/PaperTolerance.lean#L24)

排除 / Excluded　[`Incidence.uniform_generic`](formal/Unified/UniformEntropy.lean#L77)

<details>
<summary>展开路径 · Show paths (14)</summary>

**329.** [`Paper.T62`](formal/Unified/PaperTolerance.lean#L24) → [`Tolerance.criterion_on`](formal/Unified/ToleranceCriterion.lean#L67)

**330.** [`Paper.T62`](formal/Unified/PaperTolerance.lean#L24) → [`Tolerance.criterion_on`](formal/Unified/ToleranceCriterion.lean#L67) → [`Tolerance.necessary`](formal/Unified/ToleranceCriterion.lean#L57)

**331.** [`Paper.T62`](formal/Unified/PaperTolerance.lean#L24) → [`Tolerance.criterion_on`](formal/Unified/ToleranceCriterion.lean#L67) → [`Tolerance.sufficient`](formal/Unified/ToleranceCriterion.lean#L49)

**332.** [`Paper.T62`](formal/Unified/PaperTolerance.lean#L24) → [`Tolerance.criterion_on`](formal/Unified/ToleranceCriterion.lean#L67) → [`Tolerance.sufficient`](formal/Unified/ToleranceCriterion.lean#L49) → [`Tolerance.hidden_window`](formal/Unified/ToleranceCriterion.lean#L37)

**333.** [`Paper.T62`](formal/Unified/PaperTolerance.lean#L24) → [`Tolerance.criterion_on`](formal/Unified/ToleranceCriterion.lean#L67) → [`Tolerance.necessary`](formal/Unified/ToleranceCriterion.lean#L57) → [`Tolerance.counter`](formal/Unified/ToleranceWitness.lean#L54)

**334.** [`Paper.T62`](formal/Unified/PaperTolerance.lean#L24) → [`Tolerance.criterion_on`](formal/Unified/ToleranceCriterion.lean#L67) → [`Tolerance.necessary`](formal/Unified/ToleranceCriterion.lean#L57) → [`Tolerance.counter`](formal/Unified/ToleranceWitness.lean#L54) → [`Tolerance.small_clock`](formal/Unified/SmallClock.lean#L37)

**335.** [`Paper.T62`](formal/Unified/PaperTolerance.lean#L24) → [`Tolerance.criterion_on`](formal/Unified/ToleranceCriterion.lean#L67) → [`Tolerance.necessary`](formal/Unified/ToleranceCriterion.lean#L57) → [`Tolerance.counter`](formal/Unified/ToleranceWitness.lean#L54) → [`Tolerance.small_clock`](formal/Unified/SmallClock.lean#L37) → [`Tolerance.minorant`](formal/Unified/SmallClock.lean#L18) → [`Tolerance.power_cover`](formal/Unified/ToleranceCover.lean#L26)

**336.** [`Paper.T62`](formal/Unified/PaperTolerance.lean#L24) → [`Tolerance.criterion_on`](formal/Unified/ToleranceCriterion.lean#L67) → [`Tolerance.necessary`](formal/Unified/ToleranceCriterion.lean#L57) → [`Tolerance.counter`](formal/Unified/ToleranceWitness.lean#L54) → [`Tolerance.small_clock`](formal/Unified/SmallClock.lean#L37) → [`Tolerance.minorant`](formal/Unified/SmallClock.lean#L18)

**337.** [`Paper.T62`](formal/Unified/PaperTolerance.lean#L24) → [`Tolerance.criterion_on`](formal/Unified/ToleranceCriterion.lean#L67) → [`Tolerance.necessary`](formal/Unified/ToleranceCriterion.lean#L57) → [`Tolerance.counter`](formal/Unified/ToleranceWitness.lean#L54) → [`Tolerance.attenuated_orbit`](formal/Unified/ToleranceWitness.lean#L33)

**338.** [`Paper.T62`](formal/Unified/PaperTolerance.lean#L24) → [`Tolerance.criterion_on`](formal/Unified/ToleranceCriterion.lean#L67) → [`Tolerance.necessary`](formal/Unified/ToleranceCriterion.lean#L57) → [`Tolerance.counter`](formal/Unified/ToleranceWitness.lean#L54) → [`Tolerance.attenuated_orbit`](formal/Unified/ToleranceWitness.lean#L33) → [`Tolerance.gain_control`](formal/Unified/AmplitudeLine.lean#L43)

**339.** [`Paper.T62`](formal/Unified/PaperTolerance.lean#L24) → [`Tolerance.criterion_on`](formal/Unified/ToleranceCriterion.lean#L67) → [`Tolerance.necessary`](formal/Unified/ToleranceCriterion.lean#L57) → [`Tolerance.counter`](formal/Unified/ToleranceWitness.lean#L54) → [`Tolerance.attenuated_orbit`](formal/Unified/ToleranceWitness.lean#L33) → [`Tolerance.gain_control`](formal/Unified/AmplitudeLine.lean#L43) → [`Tolerance.small_reading`](formal/Unified/PositiveReading.lean#L53) → [`Tolerance.proxy`](formal/Unified/PositiveReading.lean#L19)

**340.** [`Paper.T62`](formal/Unified/PaperTolerance.lean#L24) → [`Tolerance.criterion_on`](formal/Unified/ToleranceCriterion.lean#L67) → [`Tolerance.necessary`](formal/Unified/ToleranceCriterion.lean#L57) → [`Tolerance.counter`](formal/Unified/ToleranceWitness.lean#L54) → [`Tolerance.attenuated_orbit`](formal/Unified/ToleranceWitness.lean#L33) → [`Sampling.distinct`](formal/Unified/ObservationFailure.lean#L17)

**341.** [`Paper.T62`](formal/Unified/PaperTolerance.lean#L24) → [`Tolerance.criterion_on`](formal/Unified/ToleranceCriterion.lean#L67) → [`Tolerance.sufficient`](formal/Unified/ToleranceCriterion.lean#L49) → [`Tolerance.hidden_window`](formal/Unified/ToleranceCriterion.lean#L37) → [`Tolerance.exact_hits`](formal/Unified/ExactContact.lean#L19) → [`Tolerance.flat_sum`](formal/Unified/FlatSamples.lean#L37) → [`Tolerance.flat_log`](formal/Unified/FlatLog.lean#L19)

**342.** [`Paper.T62`](formal/Unified/PaperTolerance.lean#L24) → [`Tolerance.criterion_on`](formal/Unified/ToleranceCriterion.lean#L67) → [`Tolerance.sufficient`](formal/Unified/ToleranceCriterion.lean#L49) → [`Tolerance.hidden_window`](formal/Unified/ToleranceCriterion.lean#L37) → [`Realization.Model.rigid`](formal/Unified/LocalRealization.lean#L53) → [`Realization.rigidity`](formal/Unified/HiddenRigidity.lean#L42) → [`Realization.fields`](formal/Unified/HiddenRigidity.lean#L34)

</details>

<a id="route-49"></a>

### 49 · [`Paper.T63`](formal/Unified/PaperTolerance.lean#L31)

排除 / Excluded　[`Paper.T28`](formal/Unified/PaperOrbit.lean#L22)

<details>
<summary>展开路径 · Show paths (9)</summary>

**343.** [`Paper.T63`](formal/Unified/PaperTolerance.lean#L31) → [`Nearby.comparison`](formal/Unified/StateModulus.lean#L23)

**344.** [`Paper.T63`](formal/Unified/PaperTolerance.lean#L31) → [`Nearby.comparison`](formal/Unified/StateModulus.lean#L23) → [`Nearby.distance_formula`](formal/Unified/SpectralDistance.lean#L42)

**345.** [`Paper.T63`](formal/Unified/PaperTolerance.lean#L31) → [`Nearby.comparison`](formal/Unified/StateModulus.lean#L23) → [`Nearby.distance_formula`](formal/Unified/SpectralDistance.lean#L42) → [`Nearby.cross_entry`](formal/Unified/SpectralDistance.lean#L34)

**346.** [`Paper.T63`](formal/Unified/PaperTolerance.lean#L31) → [`Nearby.comparison`](formal/Unified/StateModulus.lean#L23) → [`Nearby.discrepancy`](formal/Unified/OverlapAverage.lean#L28) → [`Nearby.weight_row`](formal/Unified/MatrixDistance.lean#L44)

**347.** [`Paper.T63`](formal/Unified/PaperTolerance.lean#L31) → [`Nearby.comparison`](formal/Unified/StateModulus.lean#L23) → [`Nearby.discrepancy`](formal/Unified/OverlapAverage.lean#L28) → [`Nearby.weight_column`](formal/Unified/MatrixDistance.lean#L52)

**348.** [`Paper.T63`](formal/Unified/PaperTolerance.lean#L31) → [`Nearby.comparison`](formal/Unified/StateModulus.lean#L23) → [`Nearby.square_root_average`](formal/Unified/OverlapAverage.lean#L36)

**349.** [`Paper.T63`](formal/Unified/PaperTolerance.lean#L31) → [`Nearby.comparison`](formal/Unified/StateModulus.lean#L23) → [`Nearby.scalar`](formal/Unified/EntropyModulus.lean#L54)

**350.** [`Paper.T63`](formal/Unified/PaperTolerance.lean#L31) → [`Nearby.comparison`](formal/Unified/StateModulus.lean#L23) → [`Nearby.scalar`](formal/Unified/EntropyModulus.lean#L54) → [`Nearby.scalar_ordered`](formal/Unified/EntropyModulus.lean#L38) → [`Nearby.log_small`](formal/Unified/EntropyModulus.lean#L15)

**351.** [`Paper.T63`](formal/Unified/PaperTolerance.lean#L31) → [`Nearby.comparison`](formal/Unified/StateModulus.lean#L23) → [`Nearby.scalar`](formal/Unified/EntropyModulus.lean#L54) → [`Nearby.scalar_ordered`](formal/Unified/EntropyModulus.lean#L38) → [`Nearby.log_ratio`](formal/Unified/EntropyModulus.lean#L26)

</details>

<a id="route-50"></a>

### 50 · [`Paper.T64`](formal/Unified/PaperTolerance.lean#L36)

排除 / Excluded　[`Realization.rigidity`](formal/Unified/HiddenRigidity.lean#L42)

<details>
<summary>展开路径 · Show paths (12)</summary>

**352.** [`Paper.T64`](formal/Unified/PaperTolerance.lean#L36) → [`Nearby.observed_window`](formal/Unified/JointCriterion.lean#L20)

**353.** [`Paper.T64`](formal/Unified/PaperTolerance.lean#L36) → [`Nearby.observed_window`](formal/Unified/JointCriterion.lean#L20) → [`Nearby.near_hits`](formal/Unified/NearbyReadings.lean#L42)

**354.** [`Paper.T64`](formal/Unified/PaperTolerance.lean#L36) → [`Nearby.observed_window`](formal/Unified/JointCriterion.lean#L20) → [`Nearby.near_hits`](formal/Unified/NearbyReadings.lean#L42) → [`Nearby.realized`](formal/Unified/NearbyReadings.lean#L17)

**355.** [`Paper.T64`](formal/Unified/PaperTolerance.lean#L36) → [`Nearby.observed_window`](formal/Unified/JointCriterion.lean#L20) → [`Nearby.near_hits`](formal/Unified/NearbyReadings.lean#L42) → [`Nearby.realized`](formal/Unified/NearbyReadings.lean#L17) → [`Nearby.negative`](formal/Unified/NegativeCost.lean#L16)

**356.** [`Paper.T64`](formal/Unified/PaperTolerance.lean#L36) → [`Nearby.observed_window`](formal/Unified/JointCriterion.lean#L20) → [`Nearby.near_hits`](formal/Unified/NearbyReadings.lean#L42) → [`Nearby.realized`](formal/Unified/NearbyReadings.lean#L17) → [`Nearby.power_gap`](formal/Unified/NegativeCost.lean#L39)

**357.** [`Paper.T64`](formal/Unified/PaperTolerance.lean#L36) → [`Nearby.observed_window`](formal/Unified/JointCriterion.lean#L20) → [`Nearby.near_hits`](formal/Unified/NearbyReadings.lean#L42) → [`Nearby.realized`](formal/Unified/NearbyReadings.lean#L17) → [`Nearby.affine`](formal/Unified/ApproximateStates.lean#L57)

**358.** [`Paper.T64`](formal/Unified/PaperTolerance.lean#L36) → [`Nearby.observed_window`](formal/Unified/JointCriterion.lean#L20) → [`Nearby.near_hits`](formal/Unified/NearbyReadings.lean#L42) → [`Nearby.realized`](formal/Unified/NearbyReadings.lean#L17) → [`Nearby.affine`](formal/Unified/ApproximateStates.lean#L57) → [`Nearby.linear_value`](formal/Unified/ApproximateStates.lean#L37)

**359.** [`Paper.T64`](formal/Unified/PaperTolerance.lean#L36) → [`Nearby.observed_window`](formal/Unified/JointCriterion.lean#L20) → [`Nearby.near_hits`](formal/Unified/NearbyReadings.lean#L42) → [`Nearby.transfer`](formal/Unified/NearbyReadings.lean#L35) → [`Nearby.comparison`](formal/Unified/StateModulus.lean#L23)

**360.** [`Paper.T64`](formal/Unified/PaperTolerance.lean#L36) → [`Nearby.observed_window`](formal/Unified/JointCriterion.lean#L20) → [`Nearby.near_hits`](formal/Unified/NearbyReadings.lean#L42) → [`Nearby.enlarged`](formal/Unified/SmallBudgets.lean#L40)

**361.** [`Paper.T64`](formal/Unified/PaperTolerance.lean#L36) → [`Nearby.observed_window`](formal/Unified/JointCriterion.lean#L20) → [`Nearby.near_hits`](formal/Unified/NearbyReadings.lean#L42) → [`Tolerance.exact_hits`](formal/Unified/ExactContact.lean#L19)

**362.** [`Paper.T64`](formal/Unified/PaperTolerance.lean#L36) → [`Nearby.observed_window`](formal/Unified/JointCriterion.lean#L20) → [`Contact.at_limit`](formal/Unified/PartialOrbit.lean#L32)

**363.** [`Paper.T64`](formal/Unified/PaperTolerance.lean#L36) → [`Nearby.observed_window`](formal/Unified/JointCriterion.lean#L20) → [`Contact.at_limit`](formal/Unified/PartialOrbit.lean#L32) → [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22)

</details>

<a id="route-51"></a>

### 51 · [`Paper.T64_hidden`](formal/Unified/PaperTolerance.lean#L44)

排除 / Excluded　[`Paper.T28`](formal/Unified/PaperOrbit.lean#L22)

<details>
<summary>展开路径 · Show paths (7)</summary>

**364.** [`Paper.T64_hidden`](formal/Unified/PaperTolerance.lean#L44) → [`Nearby.model_window`](formal/Unified/JointCriterion.lean#L33)

**365.** [`Paper.T64_hidden`](formal/Unified/PaperTolerance.lean#L44) → [`Nearby.model_window`](formal/Unified/JointCriterion.lean#L33) → [`Nearby.near_hits`](formal/Unified/NearbyReadings.lean#L42)

**366.** [`Paper.T64_hidden`](formal/Unified/PaperTolerance.lean#L44) → [`Nearby.model_window`](formal/Unified/JointCriterion.lean#L33) → [`Nearby.near_hits`](formal/Unified/NearbyReadings.lean#L42) → [`Nearby.transfer`](formal/Unified/NearbyReadings.lean#L35)

**367.** [`Paper.T64_hidden`](formal/Unified/PaperTolerance.lean#L44) → [`Nearby.model_window`](formal/Unified/JointCriterion.lean#L33) → [`Nearby.near_hits`](formal/Unified/NearbyReadings.lean#L42) → [`Nearby.transfer`](formal/Unified/NearbyReadings.lean#L35) → [`Nearby.comparison`](formal/Unified/StateModulus.lean#L23)

**368.** [`Paper.T64_hidden`](formal/Unified/PaperTolerance.lean#L44) → [`Nearby.model_window`](formal/Unified/JointCriterion.lean#L33) → [`Nearby.near_hits`](formal/Unified/NearbyReadings.lean#L42) → [`Tolerance.exact_hits`](formal/Unified/ExactContact.lean#L19) → [`Tolerance.flat_sum`](formal/Unified/FlatSamples.lean#L37) → [`Tolerance.flat_log`](formal/Unified/FlatLog.lean#L19)

**369.** [`Paper.T64_hidden`](formal/Unified/PaperTolerance.lean#L44) → [`Nearby.model_window`](formal/Unified/JointCriterion.lean#L33) → [`Realization.Model.rigid`](formal/Unified/LocalRealization.lean#L53)

**370.** [`Paper.T64_hidden`](formal/Unified/PaperTolerance.lean#L44) → [`Nearby.model_window`](formal/Unified/JointCriterion.lean#L33) → [`Realization.Model.rigid`](formal/Unified/LocalRealization.lean#L53) → [`Realization.rigidity`](formal/Unified/HiddenRigidity.lean#L42) → [`Germs.rigidity`](formal/Unified/GermRigidity.lean#L51)

</details>

<a id="route-52"></a>

### 52 · [`Paper.T64_profile`](formal/Unified/PaperTolerance.lean#L50)

排除 / Excluded　[`Paper.T28`](formal/Unified/PaperOrbit.lean#L22)

<details>
<summary>展开路径 · Show paths (5)</summary>

**371.** [`Paper.T64_profile`](formal/Unified/PaperTolerance.lean#L50) → [`Paper.T40`](formal/Unified/PaperWindow.lean#L36)

**372.** [`Paper.T64_profile`](formal/Unified/PaperTolerance.lean#L50) → [`Nearby.near_hits`](formal/Unified/NearbyReadings.lean#L42)

**373.** [`Paper.T64_profile`](formal/Unified/PaperTolerance.lean#L50) → [`Nearby.near_hits`](formal/Unified/NearbyReadings.lean#L42) → [`Nearby.realized`](formal/Unified/NearbyReadings.lean#L17)

**374.** [`Paper.T64_profile`](formal/Unified/PaperTolerance.lean#L50) → [`Nearby.near_hits`](formal/Unified/NearbyReadings.lean#L42) → [`Nearby.transfer`](formal/Unified/NearbyReadings.lean#L35)

**375.** [`Paper.T64_profile`](formal/Unified/PaperTolerance.lean#L50) → [`Nearby.near_hits`](formal/Unified/NearbyReadings.lean#L42) → [`Tolerance.exact_hits`](formal/Unified/ExactContact.lean#L19) → [`Tolerance.flat_sum`](formal/Unified/FlatSamples.lean#L37) → [`Tolerance.flat_log`](formal/Unified/FlatLog.lean#L19)

</details>

<a id="route-53"></a>

### 53 · [`Paper.T65`](formal/Unified/PaperNearby.lean#L15)

排除 / Excluded　[`Incidence.uniform_generic`](formal/Unified/UniformEntropy.lean#L77)

<details>
<summary>展开路径 · Show paths (12)</summary>

**376.** [`Paper.T65`](formal/Unified/PaperNearby.lean#L15) → [`Nearby.sharp`](formal/Unified/JointCriterion.lean#L46)

**377.** [`Paper.T65`](formal/Unified/PaperNearby.lean#L15) → [`Nearby.sharp`](formal/Unified/JointCriterion.lean#L46) → [`Nearby.model_window`](formal/Unified/JointCriterion.lean#L33)

**378.** [`Paper.T65`](formal/Unified/PaperNearby.lean#L15) → [`Nearby.sharp`](formal/Unified/JointCriterion.lean#L46) → [`Nearby.required`](formal/Unified/JointObstruction.lean#L48)

**379.** [`Paper.T65`](formal/Unified/PaperNearby.lean#L15) → [`Nearby.sharp`](formal/Unified/JointCriterion.lean#L46) → [`Nearby.required`](formal/Unified/JointObstruction.lean#L48) → [`Nearby.obstruction`](formal/Unified/JointObstruction.lean#L27)

**380.** [`Paper.T65`](formal/Unified/PaperNearby.lean#L15) → [`Nearby.sharp`](formal/Unified/JointCriterion.lean#L46) → [`Nearby.required`](formal/Unified/JointObstruction.lean#L48) → [`Nearby.obstruction`](formal/Unified/JointObstruction.lean#L27) → [`Nearby.choose_witness`](formal/Unified/JointBudget.lean#L29)

**381.** [`Paper.T65`](formal/Unified/PaperNearby.lean#L15) → [`Nearby.sharp`](formal/Unified/JointCriterion.lean#L46) → [`Nearby.required`](formal/Unified/JointObstruction.lean#L48) → [`Nearby.obstruction`](formal/Unified/JointObstruction.lean#L27) → [`Nearby.pair_control`](formal/Unified/JointBudget.lean#L40)

**382.** [`Paper.T65`](formal/Unified/PaperNearby.lean#L15) → [`Nearby.sharp`](formal/Unified/JointCriterion.lean#L46) → [`Nearby.required`](formal/Unified/JointObstruction.lean#L48) → [`Nearby.obstruction`](formal/Unified/JointObstruction.lean#L27) → [`Nearby.pair_control`](formal/Unified/JointBudget.lean#L40) → [`Nearby.amplitude_cost`](formal/Unified/ReferenceDistance.lean#L32)

**383.** [`Paper.T65`](formal/Unified/PaperNearby.lean#L15) → [`Nearby.sharp`](formal/Unified/JointCriterion.lean#L46) → [`Nearby.required`](formal/Unified/JointObstruction.lean#L48) → [`Nearby.obstruction`](formal/Unified/JointObstruction.lean#L27) → [`Tolerance.small_clock`](formal/Unified/SmallClock.lean#L37)

**384.** [`Paper.T65`](formal/Unified/PaperNearby.lean#L15) → [`Nearby.sharp`](formal/Unified/JointCriterion.lean#L46) → [`Nearby.model_window`](formal/Unified/JointCriterion.lean#L33) → [`Nearby.near_hits`](formal/Unified/NearbyReadings.lean#L42) → [`Nearby.realized`](formal/Unified/NearbyReadings.lean#L17) → [`Nearby.negative`](formal/Unified/NegativeCost.lean#L16)

**385.** [`Paper.T65`](formal/Unified/PaperNearby.lean#L15) → [`Nearby.sharp`](formal/Unified/JointCriterion.lean#L46) → [`Nearby.model_window`](formal/Unified/JointCriterion.lean#L33) → [`Nearby.near_hits`](formal/Unified/NearbyReadings.lean#L42) → [`Nearby.transfer`](formal/Unified/NearbyReadings.lean#L35) → [`Nearby.comparison`](formal/Unified/StateModulus.lean#L23)

**386.** [`Paper.T65`](formal/Unified/PaperNearby.lean#L15) → [`Nearby.sharp`](formal/Unified/JointCriterion.lean#L46) → [`Nearby.model_window`](formal/Unified/JointCriterion.lean#L33) → [`Realization.Model.rigid`](formal/Unified/LocalRealization.lean#L53)

**387.** [`Paper.T65`](formal/Unified/PaperNearby.lean#L15) → [`Nearby.sharp`](formal/Unified/JointCriterion.lean#L46) → [`Nearby.required`](formal/Unified/JointObstruction.lean#L48) → [`Window.extended`](formal/Unified/WindowEquivalence.lean#L63) → [`Window.Solves.constant`](formal/Unified/WindowSamples.lean#L65) → [`Window.Solves.from_samples`](formal/Unified/WindowSamples.lean#L51) → [`Contact.at_limit`](formal/Unified/PartialOrbit.lean#L32) → [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22)

</details>

<a id="route-54"></a>

### 54 · [`Paper.T65_pair`](formal/Unified/PaperNearby.lean#L21)

排除 / Excluded　[`Paper.T28`](formal/Unified/PaperOrbit.lean#L22)

<details>
<summary>展开路径 · Show paths (7)</summary>

**388.** [`Paper.T65_pair`](formal/Unified/PaperNearby.lean#L21) → [`Nearby.obstruction`](formal/Unified/JointObstruction.lean#L27)

**389.** [`Paper.T65_pair`](formal/Unified/PaperNearby.lean#L21) → [`Nearby.obstruction`](formal/Unified/JointObstruction.lean#L27) → [`Nearby.pair_control`](formal/Unified/JointBudget.lean#L40)

**390.** [`Paper.T65_pair`](formal/Unified/PaperNearby.lean#L21) → [`Nearby.obstruction`](formal/Unified/JointObstruction.lean#L27) → [`Nearby.choose_witness`](formal/Unified/JointBudget.lean#L29)

**391.** [`Paper.T65_pair`](formal/Unified/PaperNearby.lean#L21) → [`Nearby.obstruction`](formal/Unified/JointObstruction.lean#L27) → [`Nearby.pair_control`](formal/Unified/JointBudget.lean#L40) → [`Nearby.amplitude_cost`](formal/Unified/ReferenceDistance.lean#L32) → [`Nearby.pack_difference`](formal/Unified/ReferenceDistance.lean#L25)

**392.** [`Paper.T65_pair`](formal/Unified/PaperNearby.lean#L21) → [`Nearby.obstruction`](formal/Unified/JointObstruction.lean#L27) → [`Tolerance.small_clock`](formal/Unified/SmallClock.lean#L37) → [`Tolerance.minorant`](formal/Unified/SmallClock.lean#L18) → [`Tolerance.chord_time`](formal/Unified/ChordMinorant.lean#L38)

**393.** [`Paper.T65_pair`](formal/Unified/PaperNearby.lean#L21) → [`Nearby.obstruction`](formal/Unified/JointObstruction.lean#L27) → [`Nearby.pair_control`](formal/Unified/JointBudget.lean#L40) → [`Tolerance.gain_control`](formal/Unified/AmplitudeLine.lean#L43)

**394.** [`Paper.T65_pair`](formal/Unified/PaperNearby.lean#L21) → [`Nearby.obstruction`](formal/Unified/JointObstruction.lean#L27) → [`Nearby.pair_control`](formal/Unified/JointBudget.lean#L40) → [`Sampling.distinct`](formal/Unified/ObservationFailure.lean#L17)

</details>

<a id="route-55"></a>

### 55 · [`Paper.T66`](formal/Unified/PaperNearby.lean#L26)

排除 / Excluded　[`Incidence.fixed_generic`](formal/Unified/KnownBound.lean#L49)

<details>
<summary>展开路径 · Show paths (6)</summary>

**395.** [`Paper.T66`](formal/Unified/PaperNearby.lean#L26) → [`Paper.T65`](formal/Unified/PaperNearby.lean#L15)

**396.** [`Paper.T66`](formal/Unified/PaperNearby.lean#L26) → [`Nearby.polynomial_test`](formal/Unified/PolynomialTolerance.lean#L24)

**397.** [`Paper.T66`](formal/Unified/PaperNearby.lean#L26) → [`Nearby.analytic_test`](formal/Unified/PolynomialTolerance.lean#L49)

**398.** [`Paper.T66`](formal/Unified/PaperNearby.lean#L26) → [`Nearby.analytic_test`](formal/Unified/PolynomialTolerance.lean#L49) → [`Nearby.dominated`](formal/Unified/AnalyticTolerance.lean#L19)

**399.** [`Paper.T66`](formal/Unified/PaperNearby.lean#L26) → [`Nearby.polynomial_test`](formal/Unified/PolynomialTolerance.lean#L24) → [`Nearby.poly_bound`](formal/Unified/MinorantPolynomial.lean#L38)

**400.** [`Paper.T66`](formal/Unified/PaperNearby.lean#L26) → [`Nearby.polynomial_test`](formal/Unified/PolynomialTolerance.lean#L24) → [`Tolerance.power_cover`](formal/Unified/ToleranceCover.lean#L26)

</details>

<a id="route-56"></a>

### 56 · [`Paper.T67`](formal/Unified/PaperNearby.lean#L34)

排除 / Excluded　[`Nearby.polynomial_test`](formal/Unified/PolynomialTolerance.lean#L24)

<details>
<summary>展开路径 · Show paths (3)</summary>

**401.** [`Paper.T67`](formal/Unified/PaperNearby.lean#L34) → [`Paper.T65`](formal/Unified/PaperNearby.lean#L15)

**402.** [`Paper.T67`](formal/Unified/PaperNearby.lean#L34) → [`Nearby.analytic_zeros`](formal/Unified/AnalyticTolerance.lean#L40)

**403.** [`Paper.T67`](formal/Unified/PaperNearby.lean#L34) → [`Nearby.analytic_zeros`](formal/Unified/AnalyticTolerance.lean#L40) → [`Tolerance.analytic_tolerance`](formal/Unified/ToleranceSequence.lean#L48)

</details>

<a id="route-57"></a>

### 57 · [`Paper.T67_positive`](formal/Unified/PaperNearby.lean#L40)

排除 / Excluded　[`Nearby.polynomial_test`](formal/Unified/PolynomialTolerance.lean#L24)

<details>
<summary>展开路径 · Show paths (3)</summary>

**404.** [`Paper.T67_positive`](formal/Unified/PaperNearby.lean#L40) → [`Paper.T65`](formal/Unified/PaperNearby.lean#L15)

**405.** [`Paper.T67_positive`](formal/Unified/PaperNearby.lean#L40) → [`Nearby.positive_choice`](formal/Unified/RapidTolerance.lean#L43)

**406.** [`Paper.T67_positive`](formal/Unified/PaperNearby.lean#L40) → [`Nearby.positive_choice`](formal/Unified/RapidTolerance.lean#L43) → [`Nearby.rapid_small`](formal/Unified/RapidTolerance.lean#L23)

</details>

<a id="route-58"></a>

### 58 · [`Paper.T67_power`](formal/Unified/PaperNearby.lean#L47)

排除 / Excluded　[`Nearby.polynomial_test`](formal/Unified/PolynomialTolerance.lean#L24)

<details>
<summary>展开路径 · Show paths (3)</summary>

**407.** [`Paper.T67_power`](formal/Unified/PaperNearby.lean#L47) → [`Paper.T65`](formal/Unified/PaperNearby.lean#L15)

**408.** [`Paper.T67_power`](formal/Unified/PaperNearby.lean#L47) → [`Nearby.power_fails`](formal/Unified/AnalyticTolerance.lean#L31)

**409.** [`Paper.T67_power`](formal/Unified/PaperNearby.lean#L47) → [`Nearby.power_fails`](formal/Unified/AnalyticTolerance.lean#L31) → [`Nearby.dominated`](formal/Unified/AnalyticTolerance.lean#L19)

</details>

<a id="route-59"></a>

### 59 · [`Contact.profile`](formal/Unified/ReadingPropagation.lean#L50)

排除 / Excluded　[`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) · [`Germs.rigidity`](formal/Unified/GermRigidity.lean#L51) · [`ProductParameter.rigidity`](formal/Unified/LoopFisher.lean#L51) · [`Phases.expansion`](formal/Unified/MatrixPhases.lean#L29)

<details>
<summary>展开路径 · Show paths (7)</summary>

**410.** [`Contact.profile`](formal/Unified/ReadingPropagation.lean#L50) → [`Contact.propagates`](formal/Unified/AccumulationSets.lean#L24)

**411.** [`Contact.profile`](formal/Unified/ReadingPropagation.lean#L50) → [`Contact.open_profile`](formal/Unified/ReadingPropagation.lean#L38)

**412.** [`Contact.profile`](formal/Unified/ReadingPropagation.lean#L50) → [`Contact.open_profile`](formal/Unified/ReadingPropagation.lean#L38) → [`Contact.hermitian_global`](formal/Unified/AnalyticStates.lean#L30)

**413.** [`Contact.profile`](formal/Unified/ReadingPropagation.lean#L50) → [`Contact.open_profile`](formal/Unified/ReadingPropagation.lean#L38) → [`Contact.trace_global`](formal/Unified/AnalyticStates.lean#L42)

**414.** [`Contact.profile`](formal/Unified/ReadingPropagation.lean#L50) → [`Contact.open_profile`](formal/Unified/ReadingPropagation.lean#L38) → [`Contact.neighborhood`](formal/Unified/EntropyContact.lean#L59) → [`Contact.analytic_sum`](formal/Unified/EntropyContact.lean#L48) → [`Contact.vanished`](formal/Unified/EntropyContact.lean#L18)

**415.** [`Contact.profile`](formal/Unified/ReadingPropagation.lean#L50) → [`Contact.open_profile`](formal/Unified/ReadingPropagation.lean#L38) → [`Contact.neighborhood`](formal/Unified/EntropyContact.lean#L59) → [`Contact.analytic_sum`](formal/Unified/EntropyContact.lean#L48) → [`Contact.vanished`](formal/Unified/EntropyContact.lean#L18) → [`Splitting.log_coefficients`](formal/Unified/LogSingularGerm.lean#L46) → [`Splitting.log_obstruction`](formal/Unified/LogSingularGerm.lean#L18)

**416.** [`Contact.profile`](formal/Unified/ReadingPropagation.lean#L50) → [`Contact.open_profile`](formal/Unified/ReadingPropagation.lean#L38) → [`Splitting.analytic_splitting`](formal/Unified/AnalyticSplitting.lean#L15)

</details>

<a id="route-60"></a>

### 60 · [`Window.compact_samples`](formal/Unified/WindowTotals.lean#L44)

排除 / Excluded　[`Paper.T35`](formal/Unified/PaperSamples.lean#L21)

<details>
<summary>展开路径 · Show paths (6)</summary>

**417.** [`Window.compact_samples`](formal/Unified/WindowTotals.lean#L44) → [`Window.bits_samples`](formal/Unified/WindowTotals.lean#L31)

**418.** [`Window.compact_samples`](formal/Unified/WindowTotals.lean#L44) → [`Window.bits_samples`](formal/Unified/WindowTotals.lean#L31) → [`Window.matching_bits`](formal/Unified/WindowTotals.lean#L25)

**419.** [`Window.compact_samples`](formal/Unified/WindowTotals.lean#L44) → [`compact_average`](formal/Unified/Compact.lean#L47)

**420.** [`Window.compact_samples`](formal/Unified/WindowTotals.lean#L44) → [`WeakAverage.matching`](formal/Unified/Haar.lean#L63)

**421.** [`Window.compact_samples`](formal/Unified/WindowTotals.lean#L44) → [`Window.bits_samples`](formal/Unified/WindowTotals.lean#L31) → [`Window.Solves.from_samples`](formal/Unified/WindowSamples.lean#L51) → [`Contact.at_limit`](formal/Unified/PartialOrbit.lean#L32)

**422.** [`Window.compact_samples`](formal/Unified/WindowTotals.lean#L44) → [`Window.bits_samples`](formal/Unified/WindowTotals.lean#L31) → [`Window.Solves.from_samples`](formal/Unified/WindowSamples.lean#L51) → [`Contact.at_limit`](formal/Unified/PartialOrbit.lean#L32) → [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22)

</details>

<a id="route-61"></a>

### 61 · [`Paper.T68`](formal/Unified/PaperCritical.lean#L17)

排除 / Excluded　[`Incidence.fixed_generic`](formal/Unified/KnownBound.lean#L49) · [`Lower.lower`](formal/Unified/SamplingLowerBound.lean#L57)

<details>
<summary>展开路径 · Show paths (29)</summary>

**423.** [`Paper.T68`](formal/Unified/PaperCritical.lean#L17) → [`SharpSamples.critical_windows`](formal/Unified/CriticalWindows.lean#L45)

**424.** [`Paper.T68`](formal/Unified/PaperCritical.lean#L17) → [`SharpSamples.critical_windows`](formal/Unified/CriticalWindows.lean#L45) → [`SharpSamples.failure_box`](formal/Unified/CriticalWindows.lean#L20)

**425.** [`Paper.T68`](formal/Unified/PaperCritical.lean#L17) → [`SharpSamples.critical_windows`](formal/Unified/CriticalWindows.lean#L45) → [`SharpSamples.fit_window`](formal/Unified/SamplingClock.lean#L48)

**426.** [`Paper.T68`](formal/Unified/PaperCritical.lean#L17) → [`SharpSamples.critical_windows`](formal/Unified/CriticalWindows.lean#L45) → [`SharpSamples.fit_window`](formal/Unified/SamplingClock.lean#L48) → [`SharpSamples.retime`](formal/Unified/SamplingClock.lean#L20)

**427.** [`Paper.T68`](formal/Unified/PaperCritical.lean#L17) → [`SharpSamples.critical_windows`](formal/Unified/CriticalWindows.lean#L45) → [`SharpSamples.bad_open`](formal/Unified/SamplingWindow.lean#L165)

**428.** [`Paper.T68`](formal/Unified/PaperCritical.lean#L17) → [`SharpSamples.critical_windows`](formal/Unified/CriticalWindows.lean#L45) → [`SharpSamples.bad_open`](formal/Unified/SamplingWindow.lean#L165) → [`SharpSamples.full_system`](formal/Unified/SamplingWindow.lean#L94)

**429.** [`Paper.T68`](formal/Unified/PaperCritical.lean#L17) → [`SharpSamples.critical_windows`](formal/Unified/CriticalWindows.lean#L45) → [`SharpSamples.bad_open`](formal/Unified/SamplingWindow.lean#L165) → [`SharpSamples.full_system`](formal/Unified/SamplingWindow.lean#L94) → [`SharpSamples.full_frame`](formal/Unified/SamplingWindow.lean#L56)

**430.** [`Paper.T68`](formal/Unified/PaperCritical.lean#L17) → [`SharpSamples.critical_windows`](formal/Unified/CriticalWindows.lean#L45) → [`SharpSamples.bad_open`](formal/Unified/SamplingWindow.lean#L165) → [`SharpSamples.full_system`](formal/Unified/SamplingWindow.lean#L94) → [`SharpSamples.full_frame`](formal/Unified/SamplingWindow.lean#L56) → [`SharpSamples.all_phases`](formal/Unified/SamplingWindow.lean#L36)

**431.** [`Paper.T68`](formal/Unified/PaperCritical.lean#L17) → [`SharpSamples.critical_windows`](formal/Unified/CriticalWindows.lean#L45) → [`SharpSamples.bad_open`](formal/Unified/SamplingWindow.lean#L165) → [`SharpSamples.full_system`](formal/Unified/SamplingWindow.lean#L94) → [`SharpSamples.full_frame`](formal/Unified/SamplingWindow.lean#L56) → [`SharpSamples.all_phases`](formal/Unified/SamplingWindow.lean#L36) → [`SharpSamples.full_rank`](formal/Unified/SamplingWindow.lean#L22)

**432.** [`Paper.T68`](formal/Unified/PaperCritical.lean#L17) → [`SharpSamples.critical_windows`](formal/Unified/CriticalWindows.lean#L45) → [`SharpSamples.bad_open`](formal/Unified/SamplingWindow.lean#L165) → [`SharpSamples.full_system`](formal/Unified/SamplingWindow.lean#L94) → [`SharpSamples.full_frame`](formal/Unified/SamplingWindow.lean#L56) → [`SharpSamples.chart`](formal/Unified/EntropyChart.lean#L167)

**433.** [`Paper.T68`](formal/Unified/PaperCritical.lean#L17) → [`SharpSamples.critical_windows`](formal/Unified/CriticalWindows.lean#L45) → [`SharpSamples.bad_open`](formal/Unified/SamplingWindow.lean#L165) → [`SharpSamples.full_system`](formal/Unified/SamplingWindow.lean#L94) → [`SharpSamples.full_frame`](formal/Unified/SamplingWindow.lean#L56) → [`SharpSamples.chart`](formal/Unified/EntropyChart.lean#L167) → [`SharpSamples.local_log`](formal/Unified/EntropyChart.lean#L21)

**434.** [`Paper.T68`](formal/Unified/PaperCritical.lean#L17) → [`SharpSamples.critical_windows`](formal/Unified/CriticalWindows.lean#L45) → [`SharpSamples.bad_open`](formal/Unified/SamplingWindow.lean#L165) → [`SharpSamples.full_system`](formal/Unified/SamplingWindow.lean#L94) → [`SharpSamples.full_frame`](formal/Unified/SamplingWindow.lean#L56) → [`SharpSamples.chart`](formal/Unified/EntropyChart.lean#L167) → [`SharpSamples.normalized`](formal/Unified/EntropyChart.lean#L115)

**435.** [`Paper.T68`](formal/Unified/PaperCritical.lean#L17) → [`SharpSamples.critical_windows`](formal/Unified/CriticalWindows.lean#L45) → [`SharpSamples.bad_open`](formal/Unified/SamplingWindow.lean#L165) → [`SharpSamples.full_system`](formal/Unified/SamplingWindow.lean#L94) → [`SharpSamples.full_frame`](formal/Unified/SamplingWindow.lean#L56) → [`SharpSamples.scaled_hit`](formal/Unified/RadialFrame.lean#L134) → [`SharpSamples.polar`](formal/Unified/RadialFrame.lean#L79)

**436.** [`Paper.T68`](formal/Unified/PaperCritical.lean#L17) → [`SharpSamples.critical_windows`](formal/Unified/CriticalWindows.lean#L45) → [`SharpSamples.bad_open`](formal/Unified/SamplingWindow.lean#L165) → [`SharpSamples.full_system`](formal/Unified/SamplingWindow.lean#L94) → [`SharpSamples.full_frame`](formal/Unified/SamplingWindow.lean#L56) → [`SharpSamples.radius`](formal/Unified/RadialFrame.lean#L39)

**437.** [`Paper.T68`](formal/Unified/PaperCritical.lean#L17) → [`SharpSamples.critical_windows`](formal/Unified/CriticalWindows.lean#L45) → [`SharpSamples.bad_open`](formal/Unified/SamplingWindow.lean#L165) → [`SharpSamples.full_system`](formal/Unified/SamplingWindow.lean#L94) → [`SharpSamples.tilted`](formal/Unified/VisibleModes.lean#L65)

**438.** [`Paper.T68`](formal/Unified/PaperCritical.lean#L17) → [`SharpSamples.critical_windows`](formal/Unified/CriticalWindows.lean#L45) → [`SharpSamples.bad_open`](formal/Unified/SamplingWindow.lean#L165) → [`SharpSamples.full_system`](formal/Unified/SamplingWindow.lean#L94) → [`SharpSamples.tilted`](formal/Unified/VisibleModes.lean#L65) → [`SharpSamples.complement`](formal/Unified/VisibleModes.lean#L33)

**439.** [`Paper.T68`](formal/Unified/PaperCritical.lean#L17) → [`SharpSamples.critical_windows`](formal/Unified/CriticalWindows.lean#L45) → [`SharpSamples.bad_open`](formal/Unified/SamplingWindow.lean#L165) → [`SharpSamples.realize`](formal/Unified/SampleEvolution.lean#L86)

**440.** [`Paper.T68`](formal/Unified/PaperCritical.lean#L17) → [`SharpSamples.critical_windows`](formal/Unified/CriticalWindows.lean#L45) → [`SharpSamples.bad_open`](formal/Unified/SamplingWindow.lean#L165) → [`SharpSamples.realize`](formal/Unified/SampleEvolution.lean#L86) → [`SharpSamples.march_ode`](formal/Unified/SampleEvolution.lean#L44)

**441.** [`Paper.T68`](formal/Unified/PaperCritical.lean#L17) → [`SharpSamples.critical_windows`](formal/Unified/CriticalWindows.lean#L45) → [`SharpSamples.bad_open`](formal/Unified/SamplingWindow.lean#L165) → [`SharpSamples.local_failure`](formal/Unified/SamplingWindow.lean#L149) → [`SharpSamples.nonsingular`](formal/Unified/SamplingInverse.lean#L124) → [`SharpSamples.rows_separate`](formal/Unified/SamplingDirections.lean#L66) → [`SharpSamples.separate`](formal/Unified/SampleEvolution.lean#L150)

**442.** [`Paper.T68`](formal/Unified/PaperCritical.lean#L17) → [`SharpSamples.critical_windows`](formal/Unified/CriticalWindows.lean#L45) → [`SharpSamples.bad_open`](formal/Unified/SamplingWindow.lean#L165) → [`SharpSamples.local_failure`](formal/Unified/SamplingWindow.lean#L149)

**443.** [`Paper.T68`](formal/Unified/PaperCritical.lean#L17) → [`SharpSamples.critical_windows`](formal/Unified/CriticalWindows.lean#L45) → [`SharpSamples.bad_open`](formal/Unified/SamplingWindow.lean#L165) → [`SharpSamples.local_failure`](formal/Unified/SamplingWindow.lean#L149) → [`SharpSamples.vary`](formal/Unified/SamplingInverse.lean#L43)

**444.** [`Paper.T68`](formal/Unified/PaperCritical.lean#L17) → [`SharpSamples.critical_windows`](formal/Unified/CriticalWindows.lean#L45) → [`SharpSamples.bad_open`](formal/Unified/SamplingWindow.lean#L165) → [`SharpSamples.local_failure`](formal/Unified/SamplingWindow.lean#L149) → [`SharpSamples.vary`](formal/Unified/SamplingInverse.lean#L43) → [`SharpSamples.line_test`](formal/Unified/SamplingInverse.lean#L21)

**445.** [`Paper.T68`](formal/Unified/PaperCritical.lean#L17) → [`SharpSamples.critical_windows`](formal/Unified/CriticalWindows.lean#L45) → [`SharpSamples.bad_open`](formal/Unified/SamplingWindow.lean#L165) → [`SharpSamples.local_failure`](formal/Unified/SamplingWindow.lean#L149) → [`SharpSamples.nonsingular`](formal/Unified/SamplingInverse.lean#L124)

**446.** [`Paper.T68`](formal/Unified/PaperCritical.lean#L17) → [`SharpSamples.critical_windows`](formal/Unified/CriticalWindows.lean#L45) → [`SharpSamples.bad_open`](formal/Unified/SamplingWindow.lean#L165) → [`SharpSamples.local_failure`](formal/Unified/SamplingWindow.lean#L149) → [`SharpSamples.nonsingular`](formal/Unified/SamplingInverse.lean#L124) → [`SharpSamples.direction`](formal/Unified/SamplingInverse.lean#L106)

**447.** [`Paper.T68`](formal/Unified/PaperCritical.lean#L17) → [`SharpSamples.critical_windows`](formal/Unified/CriticalWindows.lean#L45) → [`SharpSamples.bad_open`](formal/Unified/SamplingWindow.lean#L165) → [`SharpSamples.local_failure`](formal/Unified/SamplingWindow.lean#L149) → [`SharpSamples.nonsingular`](formal/Unified/SamplingInverse.lean#L124) → [`SharpSamples.rows_separate`](formal/Unified/SamplingDirections.lean#L66)

**448.** [`Paper.T68`](formal/Unified/PaperCritical.lean#L17) → [`SharpSamples.critical_windows`](formal/Unified/CriticalWindows.lean#L45) → [`SharpSamples.bad_open`](formal/Unified/SamplingWindow.lean#L165) → [`SharpSamples.local_failure`](formal/Unified/SamplingWindow.lean#L149) → [`SharpSamples.usable`](formal/Unified/SamplingWindow.lean#L127) → [`SharpSamples.open_failure`](formal/Unified/SamplingDirections.lean#L126)

**449.** [`Paper.T68`](formal/Unified/PaperCritical.lean#L17) → [`SharpSamples.critical_windows`](formal/Unified/CriticalWindows.lean#L45) → [`SharpSamples.bad_open`](formal/Unified/SamplingWindow.lean#L165) → [`SharpSamples.local_failure`](formal/Unified/SamplingWindow.lean#L149) → [`SharpSamples.usable`](formal/Unified/SamplingWindow.lean#L127) → [`SharpSamples.open_failure`](formal/Unified/SamplingDirections.lean#L126) → [`SharpSamples.another_reading`](formal/Unified/SamplingDirections.lean#L116) → [`SharpSamples.cross_reading`](formal/Unified/SamplingDirections.lean#L102)

**450.** [`Paper.T68`](formal/Unified/PaperCritical.lean#L17) → [`SharpSamples.Failure.window`](formal/Unified/CriticalWindows.lean#L87)

**451.** [`Paper.T68`](formal/Unified/PaperCritical.lean#L17) → [`SharpSamples.Failure.window`](formal/Unified/CriticalWindows.lean#L87) → [`Contact.finite_hits`](formal/Unified/PartialOrbit.lean#L55)

</details>

<a id="route-62"></a>

### 62 · [`Paper.T69`](formal/Unified/PaperCritical.lean#L31)

排除 / Excluded　[`Incidence.bracket`](formal/Unified/ScheduleBounds.lean#L57) · [`Lower.lower`](formal/Unified/SamplingLowerBound.lean#L57) · [`Incidence.uniform_generic`](formal/Unified/UniformEntropy.lean#L77)

<details>
<summary>展开路径 · Show paths (9)</summary>

**452.** [`Paper.T69`](formal/Unified/PaperCritical.lean#L31) → [`SharpSamples.sharp_all`](formal/Unified/SharpSampling.lean#L47)

**453.** [`Paper.T69`](formal/Unified/PaperCritical.lean#L31) → [`SharpSamples.volume_all`](formal/Unified/SharpSampling.lean#L63)

**454.** [`Paper.T69`](formal/Unified/PaperCritical.lean#L31) → [`SharpSamples.volume_all`](formal/Unified/SharpSampling.lean#L63) → [`SharpSamples.sharp_volume`](formal/Unified/CriticalWindows.lean#L125)

**455.** [`Paper.T69`](formal/Unified/PaperCritical.lean#L31) → [`SharpSamples.sharp_all`](formal/Unified/SharpSampling.lean#L47) → [`SharpSamples.sharp`](formal/Unified/CriticalWindows.lean#L59)

**456.** [`Paper.T69`](formal/Unified/PaperCritical.lean#L31) → [`SharpSamples.sharp_all`](formal/Unified/SharpSampling.lean#L47) → [`SharpSamples.scalar_failure`](formal/Unified/SharpSampling.lean#L20)

**457.** [`Paper.T69`](formal/Unified/PaperCritical.lean#L31) → [`SharpSamples.sharp_all`](formal/Unified/SharpSampling.lean#L47) → [`SharpSamples.sharp`](formal/Unified/CriticalWindows.lean#L59) → [`SharpSamples.critical_windows`](formal/Unified/CriticalWindows.lean#L45)

**458.** [`Paper.T69`](formal/Unified/PaperCritical.lean#L31) → [`SharpSamples.sharp_all`](formal/Unified/SharpSampling.lean#L47) → [`Incidence.fixed_generic`](formal/Unified/KnownBound.lean#L49)

**459.** [`Paper.T69`](formal/Unified/PaperCritical.lean#L31) → [`SharpSamples.sharp_all`](formal/Unified/SharpSampling.lean#L47) → [`Incidence.fixed_generic`](formal/Unified/KnownBound.lean#L49) → [`Incidence.fixed_dimension`](formal/Unified/KnownBound.lean#L41)

**460.** [`Paper.T69`](formal/Unified/PaperCritical.lean#L31) → [`SharpSamples.sharp_all`](formal/Unified/SharpSampling.lean#L47) → [`Incidence.prescribed`](formal/Unified/ScheduleBounds.lean#L23)

</details>

<a id="route-63"></a>

### 63 · [`Paper.T69_minimum`](formal/Unified/PaperCritical.lean#L36)

排除 / Excluded　[`SharpSamples.volume_all`](formal/Unified/SharpSampling.lean#L63) · [`Incidence.bracket`](formal/Unified/ScheduleBounds.lean#L57)

<details>
<summary>展开路径 · Show paths (5)</summary>

**461.** [`Paper.T69_minimum`](formal/Unified/PaperCritical.lean#L36) → [`SharpSamples.sharp_all`](formal/Unified/SharpSampling.lean#L47)

**462.** [`Paper.T69_minimum`](formal/Unified/PaperCritical.lean#L36) → [`SharpSamples.sharp_all`](formal/Unified/SharpSampling.lean#L47) → [`SharpSamples.sharp`](formal/Unified/CriticalWindows.lean#L59)

**463.** [`Paper.T69_minimum`](formal/Unified/PaperCritical.lean#L36) → [`SharpSamples.sharp_all`](formal/Unified/SharpSampling.lean#L47) → [`SharpSamples.sharp`](formal/Unified/CriticalWindows.lean#L59) → [`SharpSamples.critical_windows`](formal/Unified/CriticalWindows.lean#L45)

**464.** [`Paper.T69_minimum`](formal/Unified/PaperCritical.lean#L36) → [`Incidence.adequate`](formal/Unified/ScheduleBounds.lean#L44)

**465.** [`Paper.T69_minimum`](formal/Unified/PaperCritical.lean#L36) → [`Incidence.adequate`](formal/Unified/ScheduleBounds.lean#L44) → [`Incidence.fixed_generic`](formal/Unified/KnownBound.lean#L49)

</details>

<a id="route-64"></a>

### 64 · [`Paper.T70`](formal/Unified/PaperCritical.lean#L40)

排除 / Excluded　[`Incidence.uniform_generic`](formal/Unified/UniformEntropy.lean#L77) · [`SharpSamples.one_window`](formal/Unified/SharpSampling.lean#L89)

<details>
<summary>展开路径 · Show paths (5)</summary>

**466.** [`Paper.T70`](formal/Unified/PaperCritical.lean#L40) → [`SharpSamples.sharp_window`](formal/Unified/CriticalWindows.lean#L105)

**467.** [`Paper.T70`](formal/Unified/PaperCritical.lean#L40) → [`SharpSamples.sharp_window`](formal/Unified/CriticalWindows.lean#L105) → [`SharpSamples.critical_windows`](formal/Unified/CriticalWindows.lean#L45)

**468.** [`Paper.T70`](formal/Unified/PaperCritical.lean#L40) → [`SharpSamples.sharp_window`](formal/Unified/CriticalWindows.lean#L105) → [`SharpSamples.Failure.window`](formal/Unified/CriticalWindows.lean#L87)

**469.** [`Paper.T70`](formal/Unified/PaperCritical.lean#L40) → [`SharpSamples.sharp_window`](formal/Unified/CriticalWindows.lean#L105) → [`Incidence.fixed_window`](formal/Unified/KnownBound.lean#L55)

**470.** [`Paper.T70`](formal/Unified/PaperCritical.lean#L40) → [`SharpSamples.sharp_window`](formal/Unified/CriticalWindows.lean#L105) → [`SharpSamples.sharp`](formal/Unified/CriticalWindows.lean#L59) → [`Incidence.fixed_generic`](formal/Unified/KnownBound.lean#L49)

</details>

<a id="route-65"></a>

### 65 · [`Paper.T70_one`](formal/Unified/PaperCritical.lean#L44)

排除 / Excluded　[`SharpSamples.critical_windows`](formal/Unified/CriticalWindows.lean#L45) · [`Incidence.fixed_generic`](formal/Unified/KnownBound.lean#L49) · [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22)

<details>
<summary>展开路径 · Show paths (3)</summary>

**471.** [`Paper.T70_one`](formal/Unified/PaperCritical.lean#L44) → [`SharpSamples.one_window`](formal/Unified/SharpSampling.lean#L89)

**472.** [`Paper.T70_one`](formal/Unified/PaperCritical.lean#L44) → [`SharpSamples.one_window`](formal/Unified/SharpSampling.lean#L89) → [`SharpSamples.one_state`](formal/Unified/SharpSampling.lean#L78)

**473.** [`Paper.T70_one`](formal/Unified/PaperCritical.lean#L44) → [`SharpSamples.one_window`](formal/Unified/SharpSampling.lean#L89) → [`SharpSamples.one_state`](formal/Unified/SharpSampling.lean#L78) → [`uniform_state`](formal/Unified/Family.lean#L34)

</details>

<a id="route-66"></a>

### 66 · [`Paper.T70_extension`](formal/Unified/PaperCritical.lean#L51)

排除 / Excluded　[`Incidence.uniform_generic`](formal/Unified/UniformEntropy.lean#L77) · [`Lower.lower`](formal/Unified/SamplingLowerBound.lean#L57)

<details>
<summary>展开路径 · Show paths (5)</summary>

**474.** [`Paper.T70_extension`](formal/Unified/PaperCritical.lean#L51) → [`Paper.T70`](formal/Unified/PaperCritical.lean#L40)

**475.** [`Paper.T70_extension`](formal/Unified/PaperCritical.lean#L51) → [`Paper.T69`](formal/Unified/PaperCritical.lean#L31)

**476.** [`Paper.T70_extension`](formal/Unified/PaperCritical.lean#L51) → [`Incidence.fixed_window`](formal/Unified/KnownBound.lean#L55)

**477.** [`Paper.T70_extension`](formal/Unified/PaperCritical.lean#L51) → [`Paper.T70`](formal/Unified/PaperCritical.lean#L40) → [`SharpSamples.sharp_window`](formal/Unified/CriticalWindows.lean#L105) → [`SharpSamples.critical_windows`](formal/Unified/CriticalWindows.lean#L45)

**478.** [`Paper.T70_extension`](formal/Unified/PaperCritical.lean#L51) → [`Paper.T69`](formal/Unified/PaperCritical.lean#L31) → [`SharpSamples.sharp_all`](formal/Unified/SharpSampling.lean#L47) → [`Incidence.fixed_generic`](formal/Unified/KnownBound.lean#L49)

</details>

<a id="route-67"></a>

### 67 · [`Paper.T70_states`](formal/Unified/PaperCritical.lean#L77)

排除 / Excluded　[`Incidence.uniform_generic`](formal/Unified/UniformEntropy.lean#L77) · [`SharpSamples.one_window`](formal/Unified/SharpSampling.lean#L89)

<details>
<summary>展开路径 · Show paths (5)</summary>

**479.** [`Paper.T70_states`](formal/Unified/PaperCritical.lean#L77) → [`Paper.T70_extension`](formal/Unified/PaperCritical.lean#L51)

**480.** [`Paper.T70_states`](formal/Unified/PaperCritical.lean#L77) → [`Paper.T70_extension`](formal/Unified/PaperCritical.lean#L51) → [`Paper.T70`](formal/Unified/PaperCritical.lean#L40)

**481.** [`Paper.T70_states`](formal/Unified/PaperCritical.lean#L77) → [`Paper.T70_extension`](formal/Unified/PaperCritical.lean#L51) → [`Paper.T69`](formal/Unified/PaperCritical.lean#L31)

**482.** [`Paper.T70_states`](formal/Unified/PaperCritical.lean#L77) → [`Paper.T70_extension`](formal/Unified/PaperCritical.lean#L51) → [`Incidence.fixed_window`](formal/Unified/KnownBound.lean#L55)

**483.** [`Paper.T70_states`](formal/Unified/PaperCritical.lean#L77) → [`Paper.T70_extension`](formal/Unified/PaperCritical.lean#L51) → [`Paper.T70`](formal/Unified/PaperCritical.lean#L40) → [`SharpSamples.sharp_window`](formal/Unified/CriticalWindows.lean#L105) → [`SharpSamples.Failure.window`](formal/Unified/CriticalWindows.lean#L87)

</details>

<a id="route-68"></a>

### 68 · [`Paper.T70_state_one`](formal/Unified/PaperCritical.lean#L88)

排除 / Excluded　[`SharpSamples.critical_windows`](formal/Unified/CriticalWindows.lean#L45) · [`Incidence.fixed_generic`](formal/Unified/KnownBound.lean#L49)

<details>
<summary>展开路径 · Show paths (3)</summary>

**484.** [`Paper.T70_state_one`](formal/Unified/PaperCritical.lean#L88) → [`SharpSamples.one_state`](formal/Unified/SharpSampling.lean#L78)

**485.** [`Paper.T70_state_one`](formal/Unified/PaperCritical.lean#L88) → [`Window.Solves.constant`](formal/Unified/WindowSamples.lean#L65)

**486.** [`Paper.T70_state_one`](formal/Unified/PaperCritical.lean#L88) → [`SharpSamples.one_state`](formal/Unified/SharpSampling.lean#L78) → [`uniform_state`](formal/Unified/Family.lean#L34)

</details>

<a id="route-69"></a>

### 69 · [`SharpSamples.bad_open`](formal/Unified/SamplingWindow.lean#L165)

排除 / Excluded　[`Incidence.fixed_generic`](formal/Unified/KnownBound.lean#L49) · [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22)

<details>
<summary>展开路径 · Show paths (18)</summary>

**487.** [`SharpSamples.bad_open`](formal/Unified/SamplingWindow.lean#L165) → [`SharpSamples.full_system`](formal/Unified/SamplingWindow.lean#L94)

**488.** [`SharpSamples.bad_open`](formal/Unified/SamplingWindow.lean#L165) → [`SharpSamples.full_system`](formal/Unified/SamplingWindow.lean#L94) → [`SharpSamples.full_frame`](formal/Unified/SamplingWindow.lean#L56)

**489.** [`SharpSamples.bad_open`](formal/Unified/SamplingWindow.lean#L165) → [`SharpSamples.full_system`](formal/Unified/SamplingWindow.lean#L94) → [`SharpSamples.full_frame`](formal/Unified/SamplingWindow.lean#L56) → [`SharpSamples.scaled_hit`](formal/Unified/RadialFrame.lean#L134)

**490.** [`SharpSamples.bad_open`](formal/Unified/SamplingWindow.lean#L165) → [`SharpSamples.full_system`](formal/Unified/SamplingWindow.lean#L94) → [`SharpSamples.full_frame`](formal/Unified/SamplingWindow.lean#L56) → [`SharpSamples.scaled_hit`](formal/Unified/RadialFrame.lean#L134) → [`SharpSamples.radial`](formal/Unified/RadialFrame.lean#L73) → [`SharpSamples.phase`](formal/Unified/CoherencePlane.lean#L118)

**491.** [`SharpSamples.bad_open`](formal/Unified/SamplingWindow.lean#L165) → [`SharpSamples.full_system`](formal/Unified/SamplingWindow.lean#L94) → [`SharpSamples.full_frame`](formal/Unified/SamplingWindow.lean#L56) → [`SharpSamples.scaled_hit`](formal/Unified/RadialFrame.lean#L134) → [`SharpSamples.radial`](formal/Unified/RadialFrame.lean#L73) → [`SharpSamples.phase`](formal/Unified/CoherencePlane.lean#L118) → [`SharpSamples.turn`](formal/Unified/CoherencePlane.lean#L87)

**492.** [`SharpSamples.bad_open`](formal/Unified/SamplingWindow.lean#L165) → [`SharpSamples.full_system`](formal/Unified/SamplingWindow.lean#L94) → [`SharpSamples.full_frame`](formal/Unified/SamplingWindow.lean#L56) → [`SharpSamples.radius`](formal/Unified/RadialFrame.lean#L39) → [`SharpSamples.away`](formal/Unified/RadialFrame.lean#L29)

**493.** [`SharpSamples.bad_open`](formal/Unified/SamplingWindow.lean#L165) → [`SharpSamples.full_system`](formal/Unified/SamplingWindow.lean#L94) → [`SharpSamples.full_frame`](formal/Unified/SamplingWindow.lean#L56) → [`SharpSamples.chart`](formal/Unified/EntropyChart.lean#L167) → [`SharpSamples.normalized`](formal/Unified/EntropyChart.lean#L115) → [`SharpSamples.normalized_sum`](formal/Unified/EntropyChart.lean#L104)

**494.** [`SharpSamples.bad_open`](formal/Unified/SamplingWindow.lean#L165) → [`SharpSamples.full_system`](formal/Unified/SamplingWindow.lean#L94) → [`SharpSamples.tilted`](formal/Unified/VisibleModes.lean#L65)

**495.** [`SharpSamples.bad_open`](formal/Unified/SamplingWindow.lean#L165) → [`SharpSamples.full_system`](formal/Unified/SamplingWindow.lean#L94) → [`SharpSamples.full_frame`](formal/Unified/SamplingWindow.lean#L56) → [`SharpSamples.all_phases`](formal/Unified/SamplingWindow.lean#L36) → [`SharpSamples.full_rank`](formal/Unified/SamplingWindow.lean#L22)

**496.** [`SharpSamples.bad_open`](formal/Unified/SamplingWindow.lean#L165) → [`SharpSamples.local_failure`](formal/Unified/SamplingWindow.lean#L149)

**497.** [`SharpSamples.bad_open`](formal/Unified/SamplingWindow.lean#L165) → [`SharpSamples.local_failure`](formal/Unified/SamplingWindow.lean#L149) → [`SharpSamples.zero_error`](formal/Unified/SamplingInverse.lean#L103)

**498.** [`SharpSamples.bad_open`](formal/Unified/SamplingWindow.lean#L165) → [`SharpSamples.local_failure`](formal/Unified/SamplingWindow.lean#L149) → [`SharpSamples.usable`](formal/Unified/SamplingWindow.lean#L127)

**499.** [`SharpSamples.bad_open`](formal/Unified/SamplingWindow.lean#L165) → [`SharpSamples.local_failure`](formal/Unified/SamplingWindow.lean#L149) → [`SharpSamples.nonsingular`](formal/Unified/SamplingInverse.lean#L124) → [`SharpSamples.rows_separate`](formal/Unified/SamplingDirections.lean#L66)

**500.** [`SharpSamples.bad_open`](formal/Unified/SamplingWindow.lean#L165) → [`SharpSamples.local_failure`](formal/Unified/SamplingWindow.lean#L149) → [`SharpSamples.nonsingular`](formal/Unified/SamplingInverse.lean#L124) → [`SharpSamples.rows_separate`](formal/Unified/SamplingDirections.lean#L66) → [`SharpSamples.row_return`](formal/Unified/SamplingDirections.lean#L52)

**501.** [`SharpSamples.bad_open`](formal/Unified/SamplingWindow.lean#L165) → [`SharpSamples.local_failure`](formal/Unified/SamplingWindow.lean#L149) → [`SharpSamples.nonsingular`](formal/Unified/SamplingInverse.lean#L124) → [`SharpSamples.rows_separate`](formal/Unified/SamplingDirections.lean#L66) → [`SharpSamples.returns`](formal/Unified/SampleEvolution.lean#L136) → [`SharpSamples.repeated`](formal/Unified/SampleEvolution.lean#L128)

**502.** [`SharpSamples.bad_open`](formal/Unified/SamplingWindow.lean#L165) → [`SharpSamples.local_failure`](formal/Unified/SamplingWindow.lean#L149) → [`SharpSamples.nonsingular`](formal/Unified/SamplingInverse.lean#L124) → [`SharpSamples.rows_separate`](formal/Unified/SamplingDirections.lean#L66) → [`SharpSamples.returns`](formal/Unified/SampleEvolution.lean#L136) → [`SharpSamples.repeated`](formal/Unified/SampleEvolution.lean#L128) → [`SharpSamples.growth_step`](formal/Unified/SampleEvolution.lean#L121)

**503.** [`SharpSamples.bad_open`](formal/Unified/SamplingWindow.lean#L165) → [`SharpSamples.local_failure`](formal/Unified/SamplingWindow.lean#L149) → [`SharpSamples.usable`](formal/Unified/SamplingWindow.lean#L127) → [`SharpSamples.open_failure`](formal/Unified/SamplingDirections.lean#L126)

**504.** [`SharpSamples.bad_open`](formal/Unified/SamplingWindow.lean#L165) → [`SharpSamples.local_failure`](formal/Unified/SamplingWindow.lean#L149) → [`SharpSamples.usable`](formal/Unified/SamplingWindow.lean#L127) → [`SharpSamples.open_failure`](formal/Unified/SamplingDirections.lean#L126) → [`SharpSamples.another_reading`](formal/Unified/SamplingDirections.lean#L116)

</details>

<a id="route-70"></a>

### 70 · [`SharpSamples.sharp_volume`](formal/Unified/CriticalWindows.lean#L125)

排除 / Excluded　[`Incidence.bracket`](formal/Unified/ScheduleBounds.lean#L57) · [`Lower.lower`](formal/Unified/SamplingLowerBound.lean#L57)

<details>
<summary>展开路径 · Show paths (3)</summary>

**505.** [`SharpSamples.sharp_volume`](formal/Unified/CriticalWindows.lean#L125) → [`SharpSamples.Failure.bad`](formal/Unified/CriticalWindows.lean#L83)

**506.** [`SharpSamples.sharp_volume`](formal/Unified/CriticalWindows.lean#L125) → [`SharpSamples.critical_windows`](formal/Unified/CriticalWindows.lean#L45)

**507.** [`SharpSamples.sharp_volume`](formal/Unified/CriticalWindows.lean#L125) → [`Incidence.fixed_generic`](formal/Unified/KnownBound.lean#L49)

</details>
