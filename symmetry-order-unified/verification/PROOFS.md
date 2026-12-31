# 证明索引 · Proof index

[中文稿](../paper.md) · [English](../paper.en.md) · [复验 / Verification](README.md) · [审校表](../REVIEW.md) · [Audit tables](../REVIEW.en.md) · [Audit.lean](formal/Audit.lean) · [REPLAY.txt](REPLAY.txt)

正文页脚给出相关定理名。这里按节列出主要声明，再按源码列出全部 1,033 个审计名称。行号从 1 开始。数学推导与 Lean 证明可以使用不同的等价论证。

Each section links to its main declarations. The file index below accounts for all 1,033 audited names. Line numbers start at one. The mathematical exposition and Lean may use equivalent arguments in different orders.

[Paper.lean](formal/Unified/Paper.lean) · [PaperExtension.lean](formal/Unified/PaperExtension.lean) · [PaperOrbit.lean](formal/Unified/PaperOrbit.lean) · [PaperSamples.lean](formal/Unified/PaperSamples.lean) · [PaperPeriods.lean](formal/Unified/PaperPeriods.lean)

这五个模块按正文编号列出 7 个定义核对项和 38 条定理。检查各条证明依赖的方法与运行命令见[复验说明](README.md)。

The five modules above state the seven definition checks and 38 theorems in manuscript order. See the [rebuild guide](README.md) for proof dependency checks and commands.

[原稿第 17 节的证明路径 / Proof paths for the original §17](#orbit-paths) · [ProofPaths.lean](ProofPaths.lean)

## 核心定义 · Core definitions

| § | 对象 / Object | Lean |
|---|---|---|
| 2 | 二元制备与评分 · Binary trial | [`binaryTrial`](formal/Unified/Binary.lean#L61) |
| 3 | 残差优化 · Residual experiment | [`residuals`](formal/Unified/Residual.lean#L16) |
| 4 | 先验积分 · Prior integral | [`readPrior`](formal/Unified/Information.lean#L12) |
| 4 | 单点与连续权重 · Point and continuous weights | [`pointPrior`](formal/Unified/Information.lean#L15) · [`entropyPrior`](formal/Unified/Information.lean#L16) |
| 4 | 称序信息对与总量 · Information pair and sum | [`information`](formal/Unified/Information.lean#L34) · [`totalInfo`](formal/Unified/Information.lean#L39) |
| 4.1 | 单项增益和核 · Gain atom and kernel | [`atom`](formal/Unified/Integral.lean#L16) · [`kernel`](formal/Unified/Integral.lean#L19) |
| 4.2 | 支撑与谱对数 · Support and the spectral logarithm | [`SupportedIn`](formal/Unified/Support.lean#L17) · [`spectralOperator`](formal/Unified/Support.lean#L21) |
| 4.2 | 量子相对熵 · Quantum relative entropy | [`supportLog`](formal/Unified/RelativeEntropy.lean#L14) · [`relativeBits`](formal/Unified/RelativeEntropy.lean#L29) |
| 5.1 | 线性重构条件 · Reconstruction conditions | [`observedR`](formal/Unified/Reconstruction.lean#L34) · [`Fits`](formal/Unified/Reconstruction.lean#L54) · [`cubicEquation`](formal/Unified/Reconstruction.lean#L106) |
| 6.1 | 历史中的总读数 · Total along a history | [`measureRead`](formal/Unified/Correspondence.lean#L55) |
| 7 | 最低重叠 · Minimum overlap | [`bottomValue`](formal/Unified/MinimumOverlap.lean#L14) · [`MinimumOverlap`](formal/Unified/MinimumOverlap.lean#L45) |
| 8.1 | 相位平均与尺度变换 · Phase average and scale map | [`phaseMean`](formal/Unified/ScaleSplit.lean#L13) · [`scaleImage`](formal/Unified/ScaleSplit.lean#L16) |
| 11 | 按历史比较 · Histories and implications | [`admissible`](formal/Unified/Threshold.lean#L15) · [`visits`](formal/Unified/Threshold.lean#L16) · [`regularPath`](formal/Unified/Threshold.lean#L18) · [`implication`](formal/Unified/Threshold.lean#L25) |
| 11.1 | 共同网格 · Common grid | [`fits`](formal/Unified/Interpolation.lean#L20) · [`hinge`](formal/Unified/Interpolation.lean#L56) · [`secant`](formal/Unified/Interpolation.lean#L57) · [`bend`](formal/Unified/Interpolation.lean#L59) · [`gap`](formal/Unified/Interpolation.lean#L99) · [`test`](formal/Unified/Interpolation.lean#L102) |
| 11.2 | 平衡与可比较性 · Balance and comparison | [`balanced`](formal/Unified/Balance.lean#L46) · [`common`](formal/Unified/Balance.lean#L70) · [`dominates`](formal/Unified/Balance.lean#L111) |
| 11.3 | 失衡与最大关系 · Failure and largest relation | [`source`](formal/Unified/Sharp.lean#L13) · [`level`](formal/Unified/Sharp.lean#L14) · [`balance`](formal/Unified/Sharp.lean#L16) · [`witness`](formal/Unified/Sharp.lean#L30) · [`allowed`](formal/Unified/Sharp.lean#L74) |
| 11.4 | 比较链 · Comparison chains | [`linked`](formal/Unified/Connections.lean#L15) · [`witnessed`](formal/Unified/Connections.lean#L31) · [`completeTests`](formal/Unified/Connections.lean#L34) |
| 11.5 | 自适应比例 · Adaptive fractions | [`refines`](formal/Unified/Adaptive.lean#L15) · [`adaptive`](formal/Unified/Adaptive.lean#L20) · [`one_step`](formal/Unified/Adaptive.lean#L71) · [`if_stationary`](formal/Unified/Adaptive.lean#L89) |
| 11.6 | 可见态与端点 · Visited states and pairs | [`observed`](formal/Unified/NearWhite.lean#L18) · [`pairs`](formal/Unified/NearWhite.lean#L21) · [`nearWhite`](formal/Unified/NearWhite.lean#L24) |
| 11.6 | 极限对 · Limiting pairs | [`shrinks`](formal/Unified/LimitingPairs.lean#L13) · [`localContraction`](formal/Unified/LimitingPairs.lean#L48) · [`ifWhite`](formal/Unified/LimitingPairs.lean#L61) |
| 11.6 | 两时刻逼近 · Two-time approximation | [`twoTimeMix`](formal/Unified/Approximate.lean#L18) |
| 11.7 | 无理比例 · Irrational fractions | [`allowed`](formal/Unified/Rays.lean#L15) · [`family`](formal/Unified/Rays.lean#L55) |
| 11.10 | 实线性方程 · Real-linear orbit | [`osc`](formal/Unified/Autonomous.lean#L11) · [`generator`](formal/Unified/Autonomous.lean#L25) |
| 12 | 清单与读数 · Labels and readings | [`Label`](formal/Unified/Labels.lean#L10) · [`valid`](formal/Unified/Labels.lean#L11) · [`offset`](formal/Unified/Labels.lean#L12) · [`term`](formal/Unified/Labels.lean#L13) · [`sample`](formal/Unified/Labels.lean#L42) |
| 12 | 混合后恒定 · Constancy at a fraction | [`testPath`](formal/Unified/Realize.lean#L22) · [`fixed`](formal/Unified/Realize.lean#L26) · [`isDiagonal`](formal/Unified/Realize.lean#L29) |
| 12.3 | 迹与读数映射 · Trace and readings | [`record`](formal/Unified/Control.lean#L16) |
| 12.4 | 固定清单 · Fixed tests | [`batch`](formal/Unified/Cost.lean#L12) |
| 12.5 | 通过的比例 · Passing fractions | [`passing`](formal/Unified/Exceptions.lean#L13) |
| 13 | 本征值乘积 · Diluted product | [`product`](formal/Unified/Profile.lean#L13) |
| 13.1 | 混合读数 · Hybrid constraints | [`Common`](formal/Unified/TwoSpectra.lean#L16) · [`readGain`](formal/Unified/TwoSpectra.lean#L14) |
| 13.3 | 等增益谱弧 · Constant-gain arc | [`disc`](formal/Unified/Arc.lean#L10) · [`lo`](formal/Unified/Arc.lean#L11) · [`hi`](formal/Unified/Arc.lean#L12) · [`law`](formal/Unified/Arc.lean#L13) |
| 13.6 | 判定等谱的清单 · Detection by fixed lists | [`detects`](formal/Unified/AnyList.lean#L51) |
| 13.7 | 道路连通分支 · Path components | [`protects`](formal/Unified/Components.lean#L14) · [`components`](formal/Unified/Components.lean#L18) |
| 13.8 | 安全关系与最大关系 · Safety and largest relation | [`edge`](formal/Unified/Greatest.lean#L12) · [`safe`](formal/Unified/Greatest.lean#L45) · [`greatest`](formal/Unified/Greatest.lean#L48) |
| 14.2 | 轨道矩阵元及其有限维观测空间 · Matrix entries and the finite dimensional observation space | [`observe`](formal/Unified/OrbitObservations.lean#L17) · [`Space`](formal/Unified/OrbitObservations.lean#L22) |
| 14.2 | 时间反射排除非平凡若尔当链 · Time reflection excludes nontrivial Jordan chains | [`Bounded`](formal/Unified/BoundedChain.lean#L14) |
| 14.3 | 从相位空间恢复矩阵轨道 · Reconstruction of the matrix orbit from phases | [`evaluate`](formal/Unified/MatrixPhases.lean#L18) · [`natural`](formal/Unified/MatrixPhases.lean#L40) |
| 14.4 | 有限生成实数加法子群中的整数坐标 · Integral coordinates in finitely generated additive subgroups | [`Perp`](formal/Unified/IntegralCoordinates.lean#L17) |
| 14.4 | 紧相位闭包与平移不变性 · Compact phase closure and translation invariance | [`orbit`](formal/Unified/PhaseClosure.lean#L16) · [`direction`](formal/Unified/PhaseClosure.lean#L17) · [`joint`](formal/Unified/PhaseClosure.lean#L19) |
| 14.4 | 相位波、平移与有限线性组合 · Phase waves, translations and finite linear combinations | [`angle`](formal/Unified/Waves.lean#L13) · [`wave`](formal/Unified/Waves.lean#L39) |
| 14.4 | 整数共振与相容方向 · Integral resonances and compatible directions | [`harmonic`](formal/Unified/Resonance.lean#L18) · [`poly`](formal/Unified/Resonance.lean#L21) |
| 14.5 | 有限复指数和零均值项的有界原函数 · Bounded primitives of finite exponential sums with zero frequency terms removed | [`Primitive`](formal/Unified/BoundedPrimitive.lean#L13) |
| 14.5 | 在指定相位取峰值的多项式 · A polynomial peaking at a prescribed phase | [`peak`](formal/Unified/PhasePeak.lean#L16) |
| 14.6 | 圆周的洛朗多项式表示和代数芽 · Laurent representation and algebraic germs of a circle | [`arc`](formal/Unified/LaurentCircle.lean#L18) · [`CircleCriterion`](formal/Unified/LaurentCircle.lean#L50) |
| 14.6 | 从圆周刚性返回轨道的幂和 · From circle rigidity to orbital power sums | [`observable`](formal/Unified/EntropyCircles.lean#L17) |
| 14.7 | 不可数样本上重复出现的零标记与重合型 · Recurring zero and equality patterns on uncountable samples | [`pattern`](formal/Unified/RecurringPattern.lean#L47) |
| 14.8 | 重根块上的插值多项式和单位雅可比矩阵 · Interpolation on repeated root blocks and an identity Jacobian | [`correction`](formal/Unified/SpectralCoordinates.lean#L38) · [`chart`](formal/Unified/SpectralCoordinates.lean#L74) |
| 14.8 | 局部逆选择与样本相符的解析标号 · Local inversion selects analytic labels agreeing on samples | [`MomentAnalytic`](formal/Unified/LocalBranches.lean#L16) |
| 14.9 | 固定零分支与正分支的约化 · Reduction from fixed zeros to positive branches | [`positivePart`](formal/Unified/ZeroBranches.lean#L14) · [`PositiveCriterion`](formal/Unified/ZeroBranches.lean#L40) |
| 15 | 清去最小多项式和贝祖等式的分母 · Clearing denominators of minimal polynomials and Bézout identities | [`Certificate`](formal/Unified/ClearBranches.lean#L17) |
| 15 | 代数曲线的正则点与非零根 · Regular points and nonzero roots of algebraic curves | [`Curve`](formal/Unified/BranchModel.lean#L39) · [`fiber`](formal/Unified/BranchModel.lean#L41) · [`atPoint`](formal/Unified/BranchModel.lean#L43) |
| 15.1 | 正则纤维上的根数和简单性 · Root counts and simplicity in a regular fiber | [`Regular`](formal/Unified/RegularFiber.lean#L10) · [`rootsAt`](formal/Unified/RegularFiber.lean#L58) |
| 15.1 | 由全纯逆函数定理构造对数分支 · Logarithmic branches from holomorphic local inversion | [`system`](formal/Unified/HolomorphicRoot.lean#L18) |
| 15.2 | 同一正则纤维上的公共分支邻域 · Common branch neighborhoods over a regular fiber | [`Extends`](formal/Unified/RootNeighborhood.lean#L40) |
| 15.2 | 正则圆盘上的延拓与初值 · Continuation and initial data on regular disks | [`Good`](formal/Unified/RegularDisks.lean#L15) · [`Disk`](formal/Unified/RegularDisks.lean#L17) |
| 15.2 | 连续正则路径上提升的存在性 · Existence of lifts along continuous regular paths | [`LiftTo`](formal/Unified/PathLifting.lean#L15) |
| 15.2 | 提升的唯一性与局部全纯解表示 · Uniqueness of lifts and representation by local holomorphic sections | [`FollowsLog`](formal/Unified/UniquePathLift.lean#L15) |
| 15.3 | 有限图链、反向、平移与可达性 · Finite chains of charts, reversal, translation and reachability | [`Reg`](formal/Unified/ContinuationChain.lean#L15) · [`Root`](formal/Unified/ContinuationChain.lean#L16) · [`logs`](formal/Unified/ContinuationChain.lean#L19) · [`vals`](formal/Unified/ContinuationChain.lean#L21) · [`translate`](formal/Unified/ContinuationChain.lean#L23) · [`Chain`](formal/Unified/ContinuationChain.lean#L25) · [`Returns`](formal/Unified/ContinuationChain.lean#L57) · [`Annihilates`](formal/Unified/ContinuationChain.lean#L62) |
| 15.3 | 延拓链等价于对数解空间中的道路 · Chains are equivalent to paths in the logarithmic solution space | [`totalSpace`](formal/Unified/PathMonodromy.lean#L15) |
| 15.4 | 熵恒等式的传递与逐标号返回关系 · Transport of entropy identities and labelled return relations | [`Element`](formal/Unified/EntropyPeriod.lean#L16) · [`Entropic`](formal/Unified/EntropyPeriod.lean#L21) |
| 15.6 | 对数解的限制、拼接与一致性 · Restriction, pasting and agreement of logarithmic sections | [`LogSection`](formal/Unified/LogSection.lean#L16) · [`LocalLift`](formal/Unified/LogSection.lean#L20) |
| 15.6 | 凸参数域中线段周围的延拓邻域 · Continuation neighborhoods around segments in a convex domain | [`Tube`](formal/Unified/ConvexTubes.lean#L13) |
| 15.7 | 正则纤维中可达根组的有限性 · Finiteness of reachable tuples in regular fibers | [`accessible`](formal/Unified/ReachableTuples.lean#L40) · [`tuples`](formal/Unified/ReachableTuples.lean#L56) |
| 15.7 | 逐分支无重复枚举可达根组 · Enumeration of reachable tuples without repetitions | [`Origin`](formal/Unified/TupleEnumeration.lean#L15) · [`Region`](formal/Unified/TupleEnumeration.lean#L20) · [`Labels`](formal/Unified/TupleEnumeration.lean#L26) · [`Frame`](formal/Unified/TupleEnumeration.lean#L28) · [`Frame.atLabel`](formal/Unified/TupleEnumeration.lean#L52) |
| 15.8 | 由可达乘积构造全纯首一多项式 · A holomorphic monic polynomial from reachable products | [`monomialValue`](formal/Unified/ReachablePolynomial.lean#L16) · [`branchPoly`](formal/Unified/ReachablePolynomial.lean#L18) · [`atValue`](formal/Unified/ReachablePolynomial.lean#L21) |
| 16 | 对数半平面上的有限次返回 · Finite returns on the logarithmic half-plane | [`half`](formal/Unified/FiniteReturn.lean#L15) · [`Repeats`](formal/Unified/FiniteReturn.lean#L33) |
| 16.1 | 周期解经幂覆盖降到穿孔圆盘 · Descent of periodic sections to the punctured disk under a power cover | [`descend`](formal/Unified/PowerDescent.lean#L30) |
| 16.4 | 从覆盖上的极限回到原参数 · Returning from limits on a cover to the original parameter | [`pickRoot`](formal/Unified/BranchLimits.lean#L14) |
| 16.6 | 整数向量生成的实空间及其正交补 · Real spans of integer vectors and their orthogonal complements | [`vector`](formal/Unified/IntegralOrthogonal.lean#L22) · [`space`](formal/Unified/IntegralOrthogonal.lean#L24) · [`perp`](formal/Unified/IntegralOrthogonal.lean#L26) · [`orthogonal`](formal/Unified/IntegralOrthogonal.lean#L36) |
| 16.7 | 周期空间、恒定指数与正实点的局部唯一性 · Period spaces, constant exponents and local uniqueness of positive tuples | [`periodsOf`](formal/Unified/PeriodSpace.lean#L18) · [`exponentsOf`](formal/Unified/PeriodSpace.lean#L21) |
| 17 | 用乘积作为代数参数的换元 · Change of algebraic parameter to a monomial | [`coord`](formal/Unified/ProductParameter.lean#L33) |
| 17.2 | 整数周期和有限加权对数集合 · Integral periods and finite sets of weighted logarithms | [`period`](formal/Unified/LogPeriods.lean#L15) · [`height`](formal/Unified/LogPeriods.lean#L21) · [`moment`](formal/Unified/LogPeriods.lean#L23) · [`entropy`](formal/Unified/LogPeriods.lean#L26) · [`Sheet`](formal/Unified/LogPeriods.lean#L28) · [`Lift`](formal/Unified/LogPeriods.lean#L35) |
| 17.3 | 正则圆周上的无限次绕行 · Repeated turns along a regular circle | [`RegularCircle`](formal/Unified/ClosedLoop.lean#L28) |
| 18.1 | 单侧解析分式芽域的构造 · Construction of the field of one-sided analytic fractions | [`Raw`](formal/Unified/AnalyticFractions.lean#L16) · [`Fraction`](formal/Unified/AnalyticFractions.lean#L18) · [`fractions`](formal/Unified/AnalyticFractions.lean#L70) · [`G`](formal/Unified/AnalyticFractions.lean#L78) · [`analytic`](formal/Unified/AnalyticFractions.lean#L100) · [`constant`](formal/Unified/AnalyticFractions.lean#L102) |
| 18.1 | 芽代表的逐点计算与解析唯一性 · Pointwise calculus of representatives and analytic uniqueness | [`Rep`](formal/Unified/GermValues.lean#L12) |
| 18.1 | 由代表的导数构造时间导子 · The time derivation from derivatives of representatives | [`Rate`](formal/Unified/GermDerivative.lean#L20) · [`time`](formal/Unified/GermDerivative.lean#L63) |
| 18.1 | 实解析对数、导数与常数域 · Real analytic logarithms, derivatives and the field of constants | [`realGerm`](formal/Unified/GermLogarithm.lean#L51) |
| 18.2 | 子域上导子的限制与代数元的导数 · Restriction of derivations and differentiation of algebraic elements | [`Stable`](formal/Unified/DifferentialFields.lean#L18) · [`restrictD`](formal/Unified/DifferentialFields.lean#L47) |
| 18.3 | 对数关系的归一化与有限支集消元 · Pivot normalization and elimination on supports of logarithmic relations | [`Rel`](formal/Unified/LogRows.lean#L16) |
| 18.4 | 从有理函数的一阶导数构造欧拉导子 · Construction of Euler derivations from first derivatives of rational functions | [`Jet`](formal/Unified/RationalDirection.lean#L14) |
| 18.5 | 交换导子及对数导数的常数差 · Commuting derivations and the constant discrepancy of logarithmic derivatives | [`Constants`](formal/Unified/CommutingDirections.lean#L16) |
| 18.7 | 有理对数导数在无穷远处的真分式表示 · Proper fractions at infinity for rational logarithmic derivatives | [`Proper`](formal/Unified/ProperFraction.lean#L18) |
| 18.7 | 由逐方向消去恢复时间导数为零 · Vanishing of the time derivative from coordinatewise vanishing | [`Mode`](formal/Unified/ModeRigidity.lean#L15) |
| 19 | 实亚纯系数多项式及其标量配对 · Polynomial expressions with meromorphic coefficients and their pairings | [`Tuple`](formal/Unified/MomentPolynomials.lean#L14) · [`Expr`](formal/Unified/MomentPolynomials.lean#L18) · [`pair`](formal/Unified/MomentPolynomials.lean#L91) |
| 19.1 | 平方范数的偶阶和归一化 · Even order and normalization of the squared norm | [`Normal`](formal/Unified/RealNormOrder.lean#L41) |
| 19.1 | 单点维数界与最大正交表达式族 · Dimension bound at one point and maximal orthogonal families | [`Frame`](formal/Unified/OrthogonalFamily.lean#L17) · [`Complete`](formal/Unified/OrthogonalFamily.lean#L70) |
| 19.2 | 投影恒等式与逐项乘法的交换 · Projection identities and commutation with entrywise multiplication | [`project`](formal/Unified/MomentProjection.lean#L16) · [`kernel`](formal/Unified/MomentProjection.lean#L44) · [`weighted`](formal/Unified/MomentProjection.lean#L47) |
| 19.3 | 超滤子上的共同极限与正质量 · Simultaneous ultrafilter limits and positive limiting mass | [`mass`](formal/Unified/LimitingFrame.lean#L64) |
| 19.5 | 由有限极限消除极点并反演局部坐标 · Removing poles by finite limits and inverting local coordinates | [`Branches`](formal/Unified/SampleChart.lean#L31) |
| 20 | 恒定乘积反推返回正交性 · Constant products imply orthogonality to returns | [`ConstantProduct`](formal/Unified/ConstantExponent.lean#L18) · [`FixedHeight`](formal/Unified/ConstantExponent.lean#L37) |
| 20.1 | 传递线性关系并比较同一道路分支的正实端点 · Transport of relations and comparison of positive endpoints in a path component | [`RelationAt`](formal/Unified/PositiveReturn.lean#L16) |

## 分节导航 · By section

PDF 页码在两版中一致。每个定理链接直接指向 Lean 源码。

Both PDFs use the same pagination. Each theorem below links to its source line.

<a id="sec-1"></a>
### 1　问题、已有工作与主要结果 · Problem, background and main results

[中文，第 3 页](../paper.md#sec-1) · [English, p. 3](../paper.en.md#sec-1)

[`first_paper`](formal/Unified/Bridge.lean#L58) · [`prediction_case`](formal/Unified/Information.lean#L42) · [`compact_relative`](formal/Unified/RelativeEntropy.lean#L122) · [`conservation_from_overlap`](formal/Unified/MinimumOverlap.lean#L84) · [`T28`](formal/Unified/PaperOrbit.lean#L22) · [`T35`](formal/Unified/PaperSamples.lean#L21)

<a id="sec-2"></a>
### 2　二元预测实验 · The binary prediction experiment

[中文，第 4 页](../paper.md#sec-2) · [English, p. 4](../paper.en.md#sec-2)

[`D1`](formal/Unified/Paper.lean#L28) · [`label_formulas`](formal/Unified/Quadratic.lean#L10) · [`standardized`](formal/Unified/Binary.lean#L14) · [`constant_risk`](formal/Unified/Quadratic.lean#L26) · [`risk_by_levels`](formal/Unified/Quadratic.lean#L47) · [`hermitian_pair_real`](formal/Unified/Quadratic.lean#L38) · [`pair_risk`](formal/Unified/Binary.lean#L53) · [`binary_gain`](formal/Unified/Binary.lean#L84) · [`pair_conservation`](formal/Unified/Binary.lean#L97)

<a id="sec-2-1"></a>
### 2.1　最优读数与谱公式 · Optimal scores and the spectral formula

[中文，第 5 页](../paper.md#sec-2-1) · [English, p. 5](../paper.en.md#sec-2-1)

[`T1`](formal/Unified/Paper.lean#L55) · [`diagonal_value`](formal/Unified/Twirl.lean#L21) · [`experiment_gap`](formal/Unified/Quadratic.lean#L80) · [`unique_value_optimum`](formal/Unified/Quadratic.lean#L131) · [`value_witness`](formal/Unified/Twirl.lean#L94) · [`half_atom`](formal/Unified/Bridge.lean#L38) · [`first_paper`](formal/Unified/Bridge.lean#L58) · [`gain_zero_iff`](formal/Unified/Correspondence.lean#L30)

<a id="sec-3"></a>
### 3　从两个优化问题定义称与序 · Two optimizations for symmetry and order

[中文，第 6 页](../paper.md#sec-3) · [English, p. 6](../paper.en.md#sec-3)

[`D2`](formal/Unified/Paper.lean#L38) · [`T2`](formal/Unified/Paper.lean#L81) · [`compact_average`](formal/Unified/Compact.lean#L47) · [`invariant`](formal/Unified/Haar.lean#L27) · [`same_value`](formal/Unified/Haar.lean#L54) · [`haar_optimum`](formal/Unified/Haar.lean#L68) · [`haar_minimax`](formal/Unified/Haar.lean#L82) · [`trial_parts`](formal/Unified/Operational.lean#L83)

<a id="sec-3-1"></a>
### 3.1　总量不变时，两项如何交换 · Redistribution at fixed total information

[中文，第 7 页](../paper.md#sec-3-1) · [English, p. 7](../paper.en.md#sec-3-1)

[`rotation_coordinates`](formal/Unified/Qubit.lean#L181) · [`average`](formal/Unified/Qubit.lean#L61) · [`rotation_gain`](formal/Unified/Qubit.lean#L196) · [`rotation_entropy`](formal/Unified/Qubit.lean#L215) · [`distinct_crossings`](formal/Unified/Qubit.lean#L167)

<a id="sec-4"></a>
### 4　按先验测度统一两种定义 · One definition indexed by a prior measure

[中文，第 8 页](../paper.md#sec-4) · [English, p. 8](../paper.en.md#sec-4)

[`D3`](formal/Unified/Paper.lean#L49) · [`T3`](formal/Unified/Paper.lean#L96) · [`point_information`](formal/Unified/Correspondence.lean#L22) · [`prediction_case`](formal/Unified/Information.lean#L42) · [`information_nonnegative`](formal/Unified/Information.lean#L49) · [`information_integrable`](formal/Unified/Information.lean#L79) · [`information_total`](formal/Unified/Information.lean#L95) · [`compact_relative`](formal/Unified/RelativeEntropy.lean#L122)

<a id="sec-4-1"></a>
### 4.1　积分核与零本征值 · The integral kernel at the spectral boundary

[中文，第 9 页](../paper.md#sec-4-1) · [English, p. 9](../paper.en.md#sec-4-1)

[`density_eq`](formal/Unified/Integral.lean#L87) · [`density_continuous`](formal/Unified/Endpoints.lean#L11) · [`density_at_zero`](formal/Unified/Endpoints.lean#L16) · [`density_at_one`](formal/Unified/Endpoints.lean#L33) · [`integrate_atom`](formal/Unified/Integral.lean#L55) · [`prior_integral`](formal/Unified/Law.lean#L21) · [`chi_square_identity`](formal/Unified/Endpoints.lean#L39)

<a id="sec-4-2"></a>
### 4.2　群平均后的两项相对熵 · Relative entropies after group averaging

[中文，第 10 页](../paper.md#sec-4-2) · [English, p. 10](../paper.en.md#sec-4-2)

[`matching`](formal/Unified/Haar.lean#L63) · [`averaging_identity`](formal/SymmetryOrderLaw/Twirl.lean#L33) · [`zero_block_sqrt`](formal/Unified/Support.lean#L82) · [`supported_of_moments`](formal/Unified/Support.lean#L97) · [`relative_uniform`](formal/Unified/RelativeEntropy.lean#L90) · [`relative_twirl`](formal/Unified/RelativeEntropy.lean#L59) · [`compact_relative`](formal/Unified/RelativeEntropy.lean#L122)

<a id="sec-5"></a>
### 5　有限个先验判定完整谱 · A finite test for the full spectrum

[中文，第 11 页](../paper.md#sec-5) · [English, p. 11](../paper.en.md#sec-5)

[`T4`](formal/Unified/Paper.lean#L116) · [`gain_resolvent`](formal/Unified/Reconstruction.lean#L13) · [`step_deriv`](formal/Unified/Rolle.lean#L58) · [`wr_zero_above`](formal/Unified/Rolle.lean#L72) · [`enough_shifts`](formal/Unified/Polynomial.lean#L94) · [`finite_test`](formal/Unified/Sampling.lean#L55) · [`universal_iff`](formal/Unified/Master.lean#L31)

<a id="sec-5-1"></a>
### 5.1　三维算例与线性重构 · Reconstruction in dimension three

[中文，第 12 页](../paper.md#sec-5-1) · [English, p. 12](../paper.en.md#sec-5-1)

[`polynomial_fits`](formal/Unified/Reconstruction.lean#L59) · [`unique_reconstruction`](formal/Unified/Reconstruction.lean#L70) · [`cubic_data`](formal/Unified/Reconstruction.lean#L127) · [`cubic_equation_iff`](formal/Unified/Reconstruction.lean#L109) · [`cubic_solution`](formal/Unified/Reconstruction.lean#L115) · [`cubic_recovery`](formal/Unified/Reconstruction.lean#L137)

<a id="sec-6"></a>
### 6　有限次混合熵测量 · Finite entropy tests by mixing

[中文，第 13 页](../paper.md#sec-6) · [English, p. 13](../paper.en.md#sec-6)

[`T5`](formal/Unified/Paper.lean#L133) · [`blend_spectrum`](formal/Unified/Mixture.lean#L20) · [`slope_entropy`](formal/Unified/Dilution.lean#L73) · [`curvature_entropy`](formal/Unified/Dilution.lean#L85) · [`gain_curvature`](formal/Unified/Dilution.lean#L97) · [`rolle_anchored`](formal/Unified/Dilution.lean#L12) · [`entropy_samples`](formal/Unified/EntropySamples.lean#L11) · [`dilution`](formal/Unified/Law.lean#L30) · [`mixed_tests`](formal/Unified/Mixture.lean#L72)

<a id="sec-6-1"></a>
### 6.1　两种守恒何时可以互推 · When the two laws imply each other

[中文，第 14 页](../paper.md#sec-6-1) · [English, p. 14](../paper.en.md#sec-6-1)

[`T6`](formal/Unified/Paper.lean#L147) · [`sampling_grid`](formal/Unified/Family.lean#L15) · [`white_prediction`](formal/Unified/Family.lean#L46) · [`white_entropy`](formal/Unified/Family.lean#L61) · [`white_path`](formal/Unified/Family.lean#L69) · [`convex_family_equivalence`](formal/Unified/Family.lean#L88) · [`family_total_iff`](formal/Unified/Correspondence.lean#L74)

<a id="sec-7"></a>
### 7　从实际准备条件推出统一守恒 · Conservation from preparation hypotheses

[中文，第 15 页](../paper.md#sec-7) · [English, p. 15](../paper.en.md#sec-7)

[`T7`](formal/Unified/Paper.lean#L159) · [`nonscalar_iff`](formal/Unified/MinimumOverlap.lean#L26) · [`bottom_le`](formal/Unified/MinimumOverlap.lean#L17) · [`minimum_iff`](formal/Unified/MinimumOverlap.lean#L49) · [`minimum_glb`](formal/Unified/MinimumOverlap.lean#L62) · [`law_from_full_rank`](formal/SymmetryOrderLaw/FullRank.lean#L69) · [`conservation_from_overlap`](formal/Unified/MinimumOverlap.lean#L84)

<a id="sec-7-1"></a>
### 7.1　从混合一致性到最低谱投影 · From mixtures to the lowest spectral projection

[中文，第 16 页](../paper.md#sec-7-1) · [English, p. 16](../paper.en.md#sec-7-1)

[`generator`](formal/SymmetryOrderLaw/Mixing.lean#L113) · [`flow`](formal/SymmetryOrderLaw/Histories.lean#L56) · [`full_rank_dense`](formal/SymmetryOrderLaw/FullRank.lean#L27) · [`closure_trials`](formal/SymmetryOrderLaw/Approximation.lean#L28) · [`beats_of_dense`](formal/SymmetryOrderLaw/Minimum.lean#L97) · [`minimum_layer`](formal/SymmetryOrderLaw/Minimum.lean#L77) · [`recover_face`](formal/SymmetryOrderLaw/Density.lean#L144)

<a id="sec-7-2"></a>
### 7.2　逐层恢复与零漂移 · Recovering every layer and proving zero drift

[中文，第 17 页](../paper.md#sec-7-2) · [English, p. 17](../paper.en.md#sec-7-2)

[`raised_ray`](formal/SymmetryOrderLaw/Lowest.lean#L41) · [`all_layers`](formal/SymmetryOrderLaw/Lowest.lean#L142) · [`pairs_from_minimum`](formal/SymmetryOrderLaw/Recovery.lean#L106) · [`branch_rate_zero`](formal/SymmetryOrderLaw/Branches.lean#L41) · [`block_power_rate`](formal/Unified/MinimumOverlap.lean#L76) · [`drift_iff_spectrum`](formal/SymmetryOrderLaw/Equivalence.lean#L91) · [`drift_iff_every_total`](formal/Unified/Correspondence.lean#L98)

<a id="sec-8"></a>
### 8　尺度称序和的有限判据 · Finite tests for the scale family

[中文，第 18 页](../paper.md#sec-8) · [English, p. 18](../paper.en.md#sec-8)

[`T8`](formal/Unified/Paper.lean#L179) · [`purity_zero_scale`](formal/Unified/Endpoints.lean#L51) · [`scale_resolvent`](formal/Unified/Scales.lean#L9) · [`enough_shifts`](formal/Unified/Polynomial.lean#L94) · [`scale_test`](formal/Unified/Scales.lean#L21) · [`scales_iff_priors`](formal/Unified/Scales.lean#L62)

<a id="sec-8-1"></a>
### 8.1　从完整尺度曲线恢复熵亏损 · Recovering entropy from the scale curve

[中文，第 19 页](../paper.md#sec-8-1) · [English, p. 19](../paper.en.md#sec-8-1)

[`T9`](formal/Unified/Paper.lean#L197) · [`uniform_scale`](formal/Unified/Endpoints.lean#L57) · [`logMoment_zero`](formal/Unified/ScaleIntegral.lean#L46) · [`scale_atom_integral`](formal/Unified/ScaleIntegral.lean#L55) · [`scale_entropy`](formal/Unified/ScaleIntegral.lean#L96) · [`scale_transform`](formal/Unified/ScaleIntegral.lean#L118) · [`scale_counterexample`](formal/Unified/ScaleSplit.lean#L89)

<a id="sec-9"></a>
### 9　保单位通道下的单输入判据 · One input through a unital channel

[中文，第 20 页](../paper.md#sec-9) · [English, p. 20](../paper.en.md#sec-9)

[`T10`](formal/Unified/Paper.lean#L208) · [`representation`](formal/SymmetryOrder/Quantum/Choi.lean#L63) · [`transition_doubly`](formal/SymmetryOrder/Core.lean#L656) · [`atom_hasDerivAt`](formal/Unified/OneInput.lean#L11) · [`remainder`](formal/Unified/Strict.lean#L20) · [`transfer_remainder`](formal/Unified/OneInput.lean#L26) · [`transition_equality`](formal/Unified/OneInput.lean#L50) · [`unital_spectrum`](formal/Unified/OneInput.lean#L86)

<a id="sec-9-1"></a>
### 9.1　同一通道的三态判据 · Three inputs for a single channel

[中文，第 21 页](../paper.md#sec-9-1) · [English, p. 21](../paper.en.md#sec-9-1)

[`T11`](formal/Unified/Paper.lean#L224) · [`entropy_white`](formal/Unified/Channels.lean#L82) · [`entropy_criterion`](formal/Unified/Probes.lean#L30) · [`criterion`](formal/SymmetryOrder/Prediction/ThreeStates.lean#L28) · [`three_iff`](formal/SymmetryOrder/Quantum/Exact.lean#L109) · [`three_tests`](formal/Unified/Master.lean#L86)

<a id="sec-10"></a>
### 10　三维中的两个精确反例 · Two exact counterexamples in dimension three

[中文，第 22 页](../paper.md#sec-10) · [English, p. 22](../paper.en.md#sec-10)

[`integer_checks`](formal/Unified/ExactExamples.lean#L26) · [`common_third`](formal/Unified/ExactExamples.lean#L11) · [`same_bits_different_gain`](formal/Unified/Examples.lean#L23) · [`same_gain_different_bits`](formal/Unified/Examples.lean#L48) · [`matrix_separations`](formal/Unified/ExactExamples.lean#L40)

<a id="sec-11"></a>
### 11　去掉制备假设后，什么仍然成立 · What survives without preparation assumptions?

[中文，第 23 页](../paper.md#sec-11) · [English, p. 23](../paper.en.md#sec-11)

[`T12`](formal/Unified/PaperExtension.lean#L24) · [`dimension_iff`](formal/Unified/Threshold.lean#L134) · [`small_family`](formal/Unified/Threshold.lean#L38) · [`all_measures`](formal/Unified/Comparison.lean#L113) · [`separate_failures`](formal/Unified/Threshold.lean#L108)

<a id="sec-11-1"></a>
### 11.1　把守恒写成有限个谱差的平衡 · Conservation as a finite balance of spectral gaps

[中文，第 24 页](../paper.md#sec-11-1) · [English, p. 24](../paper.en.md#sec-11-1)

[`D4`](formal/Unified/PaperExtension.lean#L28) · [`exists_grid`](formal/Unified/Interpolation.lean#L22) · [`gain_secant`](formal/Unified/Balance.lean#L20) · [`gain_bend`](formal/Unified/Balance.lean#L31) · [`log_bend`](formal/Unified/Balance.lean#L13) · [`interpolation`](formal/Unified/Interpolation.lean#L78)

<a id="sec-11-2"></a>
### 11.2　精确分解与谱的可比较性 · Exact decomposition and comparable spectra

[中文，第 25 页](../paper.md#sec-11-2) · [English, p. 25](../paper.en.md#sec-11-2)

[`T13`](formal/Unified/PaperExtension.lean#L33) · [`deltas`](formal/Unified/Balance.lean#L77) · [`cancel_iff`](formal/Unified/Balance.lean#L50) · [`balances`](formal/Unified/Balance.lean#L88) · [`all_cuts`](formal/Unified/Balance.lean#L96) · [`ordered_test`](formal/Unified/Balance.lean#L114) · [`finite_order`](formal/Unified/FiniteOrder.lean#L30) · [`convex_order`](formal/Unified/FiniteOrder.lean#L34)

<a id="sec-11-3"></a>
### 11.3　三种量词下的最弱条件 · Weakest conditions for three quantifiers

[中文，第 26 页](../paper.md#sec-11-3) · [English, p. 26](../paper.en.md#sec-11-3)

[`T14`](formal/Unified/PaperExtension.lean#L40) · [`family_both`](formal/Unified/Sharp.lean#L49) · [`every_subfamily`](formal/Unified/Sharp.lean#L63) · [`allowed_iff`](formal/Unified/Sharp.lean#L77) · [`jump_read`](formal/Unified/Sharp.lean#L123) · [`largest`](formal/Unified/Sharp.lean#L134)

<a id="sec-11-4"></a>
### 11.4　跨历史的有限次比较 · Finite comparisons across histories

[中文，第 27 页](../paper.md#sec-11-4) · [English, p. 27](../paper.en.md#sec-11-4)

[`D5`](formal/Unified/PaperExtension.lean#L48) · [`T15`](formal/Unified/PaperExtension.lean#L54) · [`linked_value`](formal/Unified/Connections.lean#L18) · [`connected_tests`](formal/Unified/Connections.lean#L39) · [`mixed_tests`](formal/Unified/Mixture.lean#L72)

<a id="sec-11-5"></a>
### 11.5　一次收缩何时足够 · When one contraction rule suffices

[中文，第 28 页](../paper.md#sec-11-5) · [English, p. 28](../paper.en.md#sec-11-5)

[`scaled_cut`](formal/Unified/Connections.lean#L79) · [`dominates_reflect`](formal/Unified/Connections.lean#L88) · [`descending`](formal/Unified/Adaptive.lean#L26) · [`adaptive_complete`](formal/Unified/Adaptive.lean#L61) · [`one_step_iff`](formal/Unified/Adaptive.lean#L82) · [`original_implies`](formal/Unified/Adaptive.lean#L92) · [`stationary_iff`](formal/Unified/Adaptive.lean#L102)

<a id="sec-11-6"></a>
### 11.6　只在两个时刻逼近 · Approximation at two times

[中文，第 29 页](../paper.md#sec-11-6) · [English, p. 29](../paper.en.md#sec-11-6)

[`D6`](formal/Unified/PaperExtension.lean#L65) · [`T16`](formal/Unified/PaperExtension.lean#L69) · [`pair_equal`](formal/Unified/NearWhite.lean#L38) · [`simultaneous`](formal/Unified/NearWhite.lean#L47) · [`local_suffices`](formal/Unified/Approximate.lean#L39) · [`approximate`](formal/Unified/Approximate.lean#L50)

<a id="sec-11-7"></a>
### 11.7　连续性与严格削弱的实例 · Continuity and a strict weakening

[中文，第 30 页](../paper.md#sec-11-7) · [English, p. 30](../paper.en.md#sec-11-7)

[`continuous_reading`](formal/Unified/Continuity.lean#L37) · [`level_continuous`](formal/Unified/Continuity.lean#L60) · [`dense`](formal/Unified/Rays.lean#L22) · [`no_step`](formal/Unified/Rays.lean#L72) · [`not_convex`](formal/Unified/DenseFamily.lean#L14) · [`two_time`](formal/Unified/DenseFamily.lean#L68) · [`strict_example`](formal/Unified/StrictExample.lean#L30) · [`rotation_unitary`](formal/Unified/Rotation.lean#L18) · [`changes`](formal/Unified/Rotation.lean#L65) · [`rotation_gain`](formal/Unified/Rotation.lean#L54)

<a id="sec-11-8"></a>
### 11.8　只保留一个原假设为何不够 · Why neither original hypothesis suffices alone

[中文，第 31 页](../paper.md#sec-11-8) · [English, p. 31](../paper.en.md#sec-11-8)

[`T17`](formal/Unified/PaperExtension.lean#L78) · [`nonsingular`](formal/Unified/LocalChart.lean#L22) · [`log_ratios`](formal/Unified/LocalChart.lean#L54) · [`derivative`](formal/Unified/LocalChart.lean#L67) · [`independent`](formal/Unified/LocalChart.lean#L115) · [`trace_bound`](formal/Unified/AnalyticPaths.lean#L15)

<a id="sec-11-9"></a>
### 11.9　升维与两类反例族 · Lifting the paths to every higher dimension

[中文，第 32 页](../paper.md#sec-11-9) · [English, p. 32](../paper.en.md#sec-11-9)

[`pad_density`](formal/Unified/Padding.lean#L58) · [`pad_read`](formal/Unified/Padding.lean#L72) · [`analytic_paths`](formal/Unified/AnalyticPaths.lean#L36) · [`analytic_counter`](formal/Unified/Threshold.lean#L53) · [`insert_constant`](formal/Unified/Threshold.lean#L84) · [`separate_failures`](formal/Unified/Threshold.lean#L108)

<a id="sec-11-10"></a>
### 11.10　常系数线性轨道上的不对称性 · Asymmetry on an autonomous linear orbit

[中文，第 33 页](../paper.md#sec-11-10) · [English, p. 33](../paper.en.md#sec-11-10)

[`T18`](formal/Unified/PaperExtension.lean#L86) · [`shifted`](formal/Unified/Orbit.lean#L28) · [`state`](formal/Unified/Orbit.lean#L55) · [`resolvent`](formal/Unified/Orbit.lean#L74) · [`autonomous`](formal/Unified/Autonomous.lean#L52) · [`exact_failure`](formal/Unified/Autonomous.lean#L66) · [`T28`](formal/Unified/PaperOrbit.lean#L22) · [`T35`](formal/Unified/PaperSamples.lean#L21)

<a id="sec-11-11"></a>
### 11.11　两个失衡见证的逐项核算 · Checking two failures knot by knot

[中文，第 34 页](../paper.md#sec-11-11) · [English, p. 34](../paper.en.md#sec-11-11)

[`common_third`](formal/Unified/ExactExamples.lean#L11) · [`same_gain_different_bits`](formal/Unified/Examples.lean#L48) · [`gain_secant`](formal/Unified/Balance.lean#L20) · [`T13`](formal/Unified/PaperExtension.lean#L33) · [`T14`](formal/Unified/PaperExtension.lean#L40) · [`plotted_cuts`](formal/Unified/FiniteOrder.lean#L45) · [`plotted_weights`](formal/Unified/FiniteOrder.lean#L55)

<a id="sec-12"></a>
### 12　混合比例最少需要几个 · How many fractions are necessary?

[中文，第 35 页](../paper.md#sec-12) · [English, p. 35](../paper.en.md#sec-12)

[`D7`](formal/Unified/PaperExtension.lean#L93) · [`T19`](formal/Unified/PaperExtension.lean#L97) · [`sample_iff`](formal/Unified/Labels.lean#L73) · [`log_sample`](formal/Unified/Labels.lean#L53) · [`gain_shift`](formal/Unified/Sampling.lean#L34) · [`selective_matrix`](formal/Unified/Realize.lean#L75)

<a id="sec-12-1"></a>
### 12.1　导数的独立性 · Independence of the derivatives

[中文，第 36 页](../paper.md#sec-12-1) · [English, p. 36](../paper.en.md#sec-12-1)

[`extend_list`](formal/Unified/Selective.lean#L12) · [`first_exists`](formal/Unified/Encode.lean#L15) · [`make_plan`](formal/Unified/Encode.lean#L40) · [`curvature`](formal/Unified/Sensors.lean#L86) · [`inverse_powers`](formal/Unified/Poles.lean#L11) · [`separating`](formal/Unified/Sensors.lean#L104) · [`replace_row`](formal/Unified/Evaluation.lean#L31) · [`small_nodes`](formal/Unified/Evaluation.lean#L71)

<a id="sec-12-2"></a>
### 12.2　迹为一的约束 · Enforcing the trace constraint

[中文，第 37 页](../paper.md#sec-12-2) · [English, p. 37](../paper.en.md#sec-12-2)

[`log_obstruction`](formal/Unified/LogEdge.lean#L10) · [`log_continuation`](formal/Unified/Normalize.lean#L43) · [`probability_nodes`](formal/Unified/Normalize.lean#L66) · [`clearing_analytic`](formal/Unified/Sensors.lean#L141) · [`boundary_analytic`](formal/Unified/Sensors.lean#L148) · [`singular_split`](formal/Unified/Sensors.lean#L164) · [`nonsingular_nodes`](formal/Unified/Sensors.lean#L178)

<a id="sec-12-3"></a>
### 12.3　让一个读数独立变化 · Changing a single reading

[中文，第 38 页](../paper.md#sec-12-3) · [English, p. 38](../paper.en.md#sec-12-3)

[`record_derivative`](formal/Unified/Control.lean#L28) · [`local_control`](formal/Unified/Control.lean#L48) · [`prescribe`](formal/Unified/Control.lean#L74) · [`selective`](formal/Unified/Selective.lean#L33) · [`diag_regular`](formal/Unified/Realize.lean#L58) · [`fixed_iff`](formal/Unified/Realize.lean#L67) · [`selective_matrix`](formal/Unified/Realize.lean#L75)

<a id="sec-12-4"></a>
### 12.4　两个方向共用的精确下界 · A sharp bound for both directions

[中文，第 39 页](../paper.md#sec-12-4) · [English, p. 39](../paper.en.md#sec-12-4)

[`T20`](formal/Unified/PaperExtension.lean#L105) · [`batch_iff`](formal/Unified/Cost.lean#L15) · [`enough`](formal/Unified/Cost.lean#L46) · [`few_nonempty`](formal/Unified/LowerBound.lean#L18) · [`few_settings`](formal/Unified/LowerBound.lean#L47) · [`fixed_cost`](formal/Unified/Cost.lean#L65)

<a id="sec-12-5"></a>
### 12.5　固定历史族后的例外集合 · Exceptional fractions for a fixed family

[中文，第 40 页](../paper.md#sec-12-5) · [English, p. 40](../paper.en.md#sec-12-5)

[`T21`](formal/Unified/PaperExtension.lean#L110) · [`exceptional`](formal/Unified/Exceptions.lean#L16) · [`prescribed_exceptions`](formal/Unified/Exceptions.lean#L31) · [`almost_every`](formal/Unified/Exceptions.lean#L57) · [`countable_tests`](formal/Unified/Exceptions.lean#L77)

<a id="sec-13"></a>
### 13　多项式线段上的熵等号条件 · Entropy equality on a polynomial segment

[中文，第 41 页](../paper.md#sec-13) · [English, p. 41](../paper.en.md#sec-13)

[`T22`](formal/Unified/PaperExtension.lean#L120) · [`entropy_product`](formal/Unified/Profile.lean#L41) · [`log_gap`](formal/Unified/LogGap.lean#L10) · [`quotient_rigidity`](formal/Unified/LogGap.lean#L37) · [`product_unique`](formal/Unified/Profile.lean#L30) · [`strict_polynomial`](formal/Unified/StrictPolynomial.lean#L12)

<a id="sec-13-1"></a>
### 13.1　混合读数最多留下两种谱 · At most two spectra for mixed readings

[中文，第 42 页](../paper.md#sec-13-1) · [English, p. 42](../paper.en.md#sec-13-1)

[`T23`](formal/Unified/PaperExtension.lean#L127) · [`barycenter`](formal/Unified/Between.lean#L10) · [`observed_increases`](formal/Unified/Between.lean#L23) · [`polynomial_between`](formal/Unified/Between.lean#L34) · [`no_middle`](formal/Unified/Between.lean#L70) · [`at_most_two`](formal/Unified/TwoSpectra.lean#L46)

<a id="sec-13-2"></a>
### 13.2　一项熵与多项预测的最优配比 · One entropy setting and several gain settings

[中文，第 43 页](../paper.md#sec-13-2) · [English, p. 43](../paper.en.md#sec-13-2)

[`matrix_data`](formal/Unified/HybridLaw.lean#L15) · [`connected`](formal/Unified/TwoSpectra.lean#L77) · [`hybrid_suffices`](formal/Unified/HybridLaw.lean#L41) · [`hybrid_lower`](formal/Unified/HybridCost.lean#L13) · [`hybrid_cost`](formal/Unified/HybridCost.lean#L48)

<a id="sec-13-3"></a>
### 13.3　两种原始读数同时守恒 · Joint conservation of the original readings

[中文，第 44 页](../paper.md#sec-13-3) · [English, p. 44](../paper.en.md#sec-13-3)

[`T24`](formal/Unified/PaperExtension.lean#L134) · [`three_continuous`](formal/Unified/HybridLaw.lean#L51) · [`both_without_iso`](formal/Unified/Both.lean#L12) · [`three_jump`](formal/Unified/Joint.lean#L37) · [`joint_threshold`](formal/Unified/Joint.lean#L53)

<a id="sec-13-4"></a>
### 13.4　三维等值曲线的两次取值 · Two points on a three-dimensional level curve

[中文，第 45 页](../paper.md#sec-13-4) · [English, p. 45](../paper.en.md#sec-13-4)

[`bounds`](formal/Unified/Arc.lean#L17) · [`least`](formal/Unified/Arc.lean#L29) · [`inverse_sum`](formal/Unified/Arc.lean#L48) · [`constant_gain`](formal/Unified/Arc.lean#L59) · [`log_small`](formal/Unified/Dip.lean#L15) · [`falls`](formal/Unified/Dip.lean#L28) · [`two_hits`](formal/Unified/Dip.lean#L59)

<a id="sec-13-5"></a>
### 13.5　从曲线辨认三个门槛 · Reading the three thresholds

[中文，第 46 页](../paper.md#sec-13-5) · [English, p. 46](../paper.en.md#sec-13-5)

[`entropy_continuous`](formal/Unified/Dip.lean#L51) · [`two_hits`](formal/Unified/Dip.lean#L59) · [`distinct`](formal/Unified/Joint.lean#L16) · [`T12`](formal/Unified/PaperExtension.lean#L24) · [`T20`](formal/Unified/PaperExtension.lean#L105) · [`T24`](formal/Unified/PaperExtension.lean#L134)

<a id="sec-13-6"></a>
### 13.6　两类读数任意搭配的总数下界 · Minimum total size across all allocations

[中文，第 47 页](../paper.md#sec-13-6) · [English, p. 47](../paper.en.md#sec-13-6)

[`T25`](formal/Unified/PaperExtension.lean#L139) · [`omitted_label`](formal/Unified/AnyList.lean#L13) · [`short_list`](formal/Unified/AnyList.lean#L42) · [`optimal_list`](formal/Unified/AnyList.lean#L55)

<a id="sec-13-7"></a>
### 13.7　连续历史的最弱端点条件 · The weakest pair condition for continuous paths

[中文，第 48 页](../paper.md#sec-13-7) · [English, p. 48](../paper.en.md#sec-13-7)

[`T26`](formal/Unified/PaperExtension.lean#L143) · [`curves_iff`](formal/Unified/Components.lean#L23) · [`components_iff`](formal/Unified/Components.lean#L55)

<a id="sec-13-8"></a>
### 13.8　连续情形为何没有最大允许关系 · Why there need not be a largest relation

[中文，第 49 页](../paper.md#sec-13-8) · [English, p. 49](../paper.en.md#sec-13-8)

[`T27`](formal/Unified/PaperExtension.lean#L146) · [`edge_pair`](formal/Unified/Greatest.lean#L16) · [`edge_three`](formal/Unified/Greatest.lean#L24) · [`edge_protects`](formal/Unified/Greatest.lean#L29) · [`greatest_full`](formal/Unified/Greatest.lean#L51) · [`greatest_iff`](formal/Unified/Greatest.lean#L57)

<a id="sec-14"></a>
### 14　一条完整轨道上的熵刚性 · Entropy rigidity on one complete orbit

[中文，第 50 页](../paper.md#sec-14) · [English, p. 50](../paper.en.md#sec-14)

[`T28`](formal/Unified/PaperOrbit.lean#L22) · [`T28_source`](formal/Unified/PaperOrbit.lean#L111) · [`T28_compact`](formal/Unified/PaperOrbit.lean#L127) · [`full_trace_iff`](formal/Unified/PaperOrbit.lean#L104) · [`monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) · [`loop_rigidity`](formal/Unified/LoopOrbit.lean#L23) · [`equivalence`](formal/Unified/EntropyOrbit.lean#L38)

<a id="sec-14-1"></a>
### 14.1　守恒的方向与适用范围 · Implications for families of orbits

[中文，第 51 页](../paper.md#sec-14-1) · [English, p. 51](../paper.en.md#sec-14-1)

[`T29`](formal/Unified/PaperOrbit.lean#L34) · [`family`](formal/Unified/EntropyOrbit.lean#L48) · [`prediction`](formal/Unified/EntropyOrbit.lean#L59) · [`T17`](formal/Unified/PaperExtension.lean#L78) · [`T18`](formal/Unified/PaperExtension.lean#L86)

<a id="sec-14-2"></a>
### 14.2　对标量观测求导 · Differentiating scalar observations

[中文，第 52 页](../paper.md#sec-14-2) · [English, p. 52](../paper.en.md#sec-14-2)

[`time_operator`](formal/Unified/OrbitObservations.lean#L37) · [`bounded`](formal/Unified/OrbitObservations.lean#L52) · [`orbit_analytic`](formal/Unified/OrbitObservations.lean#L61) · [`reflection`](formal/Unified/BoundedChain.lean#L35) · [`no_chain`](formal/Unified/BoundedModes.lean#L16)

<a id="sec-14-3"></a>
### 14.3　频率与相位闭包 · Frequencies and the phase closure

[中文，第 53 页](../paper.md#sec-14-3) · [English, p. 53](../paper.en.md#sec-14-3)

[`finite_modes`](formal/Unified/BoundedModes.lean#L43) · [`solution`](formal/Unified/Oscillations.lean#L15) · [`pure_frequency`](formal/Unified/Oscillations.lean#L27) · [`expansion`](formal/Unified/MatrixPhases.lean#L29) · [`joint_compact`](formal/Unified/PhaseClosure.lean#L44) · [`extend_level`](formal/Unified/MatrixPhases.lean#L64)

<a id="sec-14-4"></a>
### 14.4　允许的整数方向 · Admissible integer directions

[中文，第 54 页](../paper.md#sec-14-4) · [English, p. 54](../paper.en.md#sec-14-4)

[`decompose`](formal/Unified/IntegralCoordinates.lean#L22) · [`product_form`](formal/Unified/PhaseReduction.lean#L33) · [`joint_mul`](formal/Unified/PhaseClosure.lean#L50) · [`translated`](formal/Unified/Resonance.lean#L51) · [`wave_primitive`](formal/Unified/Waves.lean#L56)

<a id="sec-14-5"></a>
### 14.5　为何整条圆周都在闭包中 · Why each whole circle lies in the closure

[中文，第 55 页](../paper.md#sec-14-5) · [English, p. 55](../paper.en.md#sec-14-5)

[`cover`](formal/Unified/PhasePeak.lean#L52) · [`peak_mem`](formal/Unified/PeakCombination.lean#L35) · [`translate_nonpos`](formal/Unified/FiniteTranslates.lean#L14) · [`impossible`](formal/Unified/FiniteTranslates.lean#L28) · [`reaches`](formal/Unified/PhaseReduction.lean#L15)

<a id="sec-14-6"></a>
### 14.6　只需证明一个圆周命题 · Reduction to a single circle

[中文，第 56 页](../paper.md#sec-14-6) · [English, p. 56](../paper.en.md#sec-14-6)

[`transfer`](formal/Unified/PhaseReduction.lean#L46) · [`arc_field`](formal/Unified/LaurentCircle.lean#L30) · [`circle_of`](formal/Unified/LaurentCircle.lean#L55) · [`phase_moments`](formal/Unified/EntropyCircles.lean#L31) · [`from_criterion`](formal/Unified/EntropyCircles.lean#L43)

<a id="sec-14-7"></a>
### 14.7　在同一重数类型上取聚点 · Accumulation with fixed multiplicities

[中文，第 57 页](../paper.md#sec-14-7) · [English, p. 57](../paper.en.md#sec-14-7)

[`moments`](formal/Unified/TimeContinuation.lean#L17) · [`graph`](formal/Unified/RecurringPattern.lean#L15) · [`recurring`](formal/Unified/RecurringPattern.lean#L50) · [`same_zero`](formal/Unified/RecurringPattern.lean#L65) · [`polynomials`](formal/Unified/SpectralCoordinates.lean#L49)

<a id="sec-14-8"></a>
### 14.8　重根处的解析坐标 · Analytic coordinates at a repeated root

[中文，第 58 页](../paper.md#sec-14-8) · [English, p. 58](../paper.en.md#sec-14-8)

[`polynomials`](formal/Unified/SpectralCoordinates.lean#L49) · [`identity_jacobian`](formal/Unified/SpectralCoordinates.lean#L85) · [`chart_inverse`](formal/Unified/LocalBranches.lean#L29) · [`select`](formal/Unified/LocalBranches.lean#L38)

<a id="sec-14-9"></a>
### 14.9　从局部正根回到全部谱 · From local positive roots to the entire spectrum

[中文，第 59 页](../paper.md#sec-14-9) · [English, p. 59](../paper.en.md#sec-14-9)

[`continues`](formal/Unified/DeterminantGerm.lean#L40) · [`algebraic`](formal/Unified/DeterminantGerm.lean#L63) · [`via_positive`](formal/Unified/ZeroBranches.lean#L46) · [`via_criterion`](formal/Unified/TimeContinuation.lean#L38) · [`continue_spectrum`](formal/Unified/TimeContinuation.lean#L23)

<a id="sec-15"></a>
### 15　代数根与对数的解析延拓 · Continuing algebraic roots and logarithms

[中文，第 60 页](../paper.md#sec-15) · [English, p. 60](../paper.en.md#sec-15)

[`angle_trans`](formal/Unified/CircleElement.lean#L30) · [`parameter_model`](formal/Unified/BranchModel.lean#L14) · [`model`](formal/Unified/ClearBranches.lean#L51) · [`bezout`](formal/Unified/ClearBranches.lean#L27) · [`local_equation`](formal/Unified/BranchModel.lean#L72)

<a id="sec-15-1"></a>
### 15.1　正则基点与局部对数 · Regular points and local logarithms

[中文，第 61 页](../paper.md#sec-15-1) · [English, p. 61](../paper.en.md#sec-15-1)

[`regular_cofinite`](formal/Unified/RegularFiber.lean#L19) · [`simple`](formal/Unified/RegularFiber.lean#L49) · [`invertible`](formal/Unified/HolomorphicRoot.lean#L38) · [`log_chart`](formal/Unified/HolomorphicRoot.lean#L64) · [`angle_avoid`](formal/Unified/CircleElement.lean#L24)

<a id="sec-15-2"></a>
### 15.2　统一邻域与任意路径的提升 · Uniform charts and lifts of continuous paths

[中文，第 62 页](../paper.md#sec-15-2) · [English, p. 62](../paper.en.md#sec-15-2)

[`T30`](formal/Unified/PaperOrbit.lean#L42) · [`neighborhood`](formal/Unified/RootNeighborhood.lean#L50) · [`disk`](formal/Unified/RegularDisks.lean#L32) · [`path_lift`](formal/Unified/PathLifting.lean#L56) · [`unique`](formal/Unified/UniquePathLift.lean#L21) · [`germs`](formal/Unified/UniquePathLift.lean#L37)

<a id="sec-15-3"></a>
### 15.3　延拓链与带标号的返回 · Continuation chains and labelled returns

[中文，第 63 页](../paper.md#sec-15-3) · [English, p. 63](../paper.en.md#sec-15-3)

[`shift`](formal/Unified/ContinuationChain.lean#L42) · [`along`](formal/Unified/ReachableTuples.lean#L15) · [`chain_iff_joined`](formal/Unified/PathMonodromy.lean#L52) · [`returns_iff`](formal/Unified/PathMonodromy.lean#L56)

<a id="sec-15-4"></a>
### 15.4　把实熵等式变成全纯恒等式 · From real entropy to a holomorphic identity

[中文，第 64 页](../paper.md#sec-15-4) · [English, p. 64](../paper.en.md#sec-15-4)

[`enter`](formal/Unified/RealSheet.lean#L14) · [`angle_separate`](formal/Unified/CircleElement.lean#L15) · [`extend`](formal/Unified/RegularStart.lean#L58) · [`positive_arc`](formal/Unified/CircleProducts.lean#L16) · [`entropic`](formal/Unified/EntropyPeriod.lean#L44)

<a id="sec-15-5"></a>
### 15.5　返回周期给出的约束 · Constraints from return periods

[中文，第 65 页](../paper.md#sec-15-5) · [English, p. 65](../paper.en.md#sec-15-5)

[`T31`](formal/Unified/PaperOrbit.lean#L51) · [`period_relation`](formal/Unified/EntropyPeriod.lean#L56) · [`agree_height`](formal/Unified/ContinuationChain.lean#L65) · [`on_chain`](formal/Unified/ClosedProducts.lean#L42) · [`simultaneous_relations`](formal/Unified/PeriodSpace.lean#L31)

<a id="sec-15-6"></a>
### 15.6　凸参数域上的单值延拓 · Single-valued continuation on convex domains

[中文，第 66 页](../paper.md#sec-15-6) · [English, p. 66](../paper.en.md#sec-15-6)

[`uniform`](formal/Unified/LogSection.lean#L26) · [`thicken`](formal/Unified/ConvexTubes.lean#L18) · [`slide`](formal/Unified/ConvexTubes.lean#L37) · [`radial`](formal/Unified/ConvexTubes.lean#L50) · [`lift_convex`](formal/Unified/ConvexLift.lean#L16)

<a id="sec-15-7"></a>
### 15.7　可达根组的有限枚举 · Enumerating reachable root tuples

[中文，第 67 页](../paper.md#sec-15-7) · [English, p. 67](../paper.en.md#sec-15-7)

[`accessible_finite`](formal/Unified/ReachableTuples.lean#L43) · [`frame`](formal/Unified/TupleEnumeration.lean#L37) · [`reached`](formal/Unified/TupleEnumeration.lean#L45) · [`inj`](formal/Unified/TupleEnumeration.lean#L56) · [`bij`](formal/Unified/TupleEnumeration.lean#L65)

<a id="sec-15-8"></a>
### 15.8　消去分支标号的首一多项式 · A monic polynomial independent of labelling

[中文，第 68 页](../paper.md#sec-15-8) · [English, p. 68](../paper.en.md#sec-15-8)

[`monic_branches`](formal/Unified/ReachablePolynomial.lean#L27) · [`vanishes`](formal/Unified/ReachablePolynomial.lean#L34) · [`formula`](formal/Unified/ReachablePolynomial.lean#L44) · [`analytic_value`](formal/Unified/ReachablePolynomial.lean#L52)

<a id="sec-16"></a>
### 16　穿孔圆盘与有限次绕行 · Punctured disks and finite returns

[中文，第 69 页](../paper.md#sec-16) · [English, p. 69](../paper.en.md#sec-16)

[`small_exp`](formal/Unified/LogOrder.lean#L15) · [`first_return`](formal/Unified/FiniteReturn.lean#L55) · [`height_repeats`](formal/Unified/FiniteReturn.lean#L74) · [`finite_center`](formal/Unified/SphereExtension.lean#L41) · [`infinite_center`](formal/Unified/SphereExtension.lean#L56)

<a id="sec-16-1"></a>
### 16.1　用幂映射消去多值性 · Removing branching by a power map

[中文，第 70 页](../paper.md#sec-16-1) · [English, p. 70](../paper.en.md#sec-16-1)

[`local_log`](formal/Unified/PowerDescent.lean#L15) · [`on_exp`](formal/Unified/PowerDescent.lean#L34) · [`holomorphic`](formal/Unified/PowerDescent.lean#L64) · [`root_after_power`](formal/Unified/PunctureUnit.lean#L16)

<a id="sec-16-2"></a>
### 16.2　由根界排除本性奇点 · A root bound excludes essential singularities

[中文，第 71 页](../paper.md#sec-16-2) · [English, p. 71](../paper.en.md#sec-16-2)

[`common_exponent`](formal/Unified/ScaledCauchy.lean#L43) · [`scaled_cauchy`](formal/Unified/ScaledCauchy.lean#L16) · [`root_limit`](formal/Unified/MeromorphicRoots.lean#L14) · [`meromorphic_root`](formal/Unified/MeromorphicRoots.lean#L39) · [`algebraic_pole`](formal/Unified/MeromorphicRoots.lean#L64)

<a id="sec-16-3"></a>
### 16.3　一次绕行如何决定零极阶 · How one turn determines the order

[中文，第 72 页](../paper.md#sec-16-3) · [English, p. 72](../paper.en.md#sec-16-3)

[`exp_constant`](formal/Unified/LogOrder.lean#L22) · [`order_zero`](formal/Unified/LogOrder.lean#L50) · [`unit_after_power`](formal/Unified/PunctureUnit.lean#L34) · [`covered_unit`](formal/Unified/PunctureUnit.lean#L52)

<a id="sec-16-4"></a>
### 16.4　从覆盖回到原坐标 · Returning to the original coordinate

[中文，第 73 页](../paper.md#sec-16-4) · [English, p. 73](../paper.en.md#sec-16-4)

[`pickRoot_limit`](formal/Unified/BranchLimits.lean#L16) · [`from_cover`](formal/Unified/BranchLimits.lean#L34) · [`puncture_limit`](formal/Unified/BranchLimits.lean#L51) · [`infinite_center`](formal/Unified/SphereExtension.lean#L56)

<a id="sec-16-5"></a>
### 16.5　球面延拓与乘积恒定 · Extension to the sphere and constant products

[中文，第 74 页](../paper.md#sec-16-5) · [English, p. 74](../paper.en.md#sec-16-5)

[`sphere`](formal/Unified/SphereExtension.lean#L14) · [`value_constant`](formal/Unified/SphereExtension.lean#L69) · [`branchPoly_constant`](formal/Unified/ClosedProducts.lean#L17) · [`finite_choices`](formal/Unified/ClosedProducts.lean#L21) · [`on_chain`](formal/Unified/ClosedProducts.lean#L42)

<a id="sec-16-6"></a>
### 16.6　正交补的整数坐标 · Integer coordinates in the orthogonal complement

[中文，第 75 页](../paper.md#sec-16-6) · [English, p. 75](../paper.en.md#sec-16-6)

[`orthogonality`](formal/Unified/IntegralOrthogonal.lean#L39) · [`lattice`](formal/Unified/IntegralOrthogonal.lean#L58) · [`integral_span`](formal/Unified/IntegralOrthogonal.lean#L68) · [`finite_basis`](formal/Unified/IntegralOrthogonal.lean#L86) · [`twice`](formal/Unified/PeriodPairing.lean#L16)

<a id="sec-16-7"></a>
### 16.7　严格单调性逐项固定正根 · Strict monotonicity fixes each positive root

[中文，第 76 页](../paper.md#sec-16-7) · [English, p. 76](../paper.en.md#sec-16-7)

[`simultaneous_products`](formal/Unified/PeriodSpace.lean#L41) · [`real_perp`](formal/Unified/PeriodSpace.lean#L51) · [`log_difference`](formal/Unified/PeriodPairing.lean#L35) · [`strict_pairing`](formal/Unified/StrictLogPairing.lean#L22) · [`positive_points`](formal/Unified/PeriodSpace.lean#L60)

<a id="sec-16-8"></a>
### 16.8　从圆弧返回物理时间 · From an arc back to physical time

[中文，第 77 页](../paper.md#sec-16-8) · [English, p. 77](../paper.en.md#sec-16-8)

[`rigidity`](formal/Unified/MonodromyRigidity.lean#L16) · [`positive_arc`](formal/Unified/CircleProducts.lean#L16) · [`travel`](formal/Unified/RegularStart.lean#L39) · [`circle_of`](formal/Unified/LaurentCircle.lean#L55) · [`monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) · [`T28`](formal/Unified/PaperOrbit.lean#L22)

<a id="sec-17"></a>
### 17　以乘积为参数的第二种证明 · A second proof using the product as parameter

[中文，第 78 页](../paper.md#sec-17) · [English, p. 78](../paper.en.md#sec-17)

[`T32`](formal/Unified/PaperOrbit.lean#L60) · [`constant_product`](formal/Unified/ConstantProducts.lean#L65) · [`exchange`](formal/Unified/ProductParameter.lean#L16) · [`rigidity`](formal/Unified/LoopFisher.lean#L51) · [`loop_rigidity`](formal/Unified/LoopOrbit.lean#L23)

<a id="sec-17-1"></a>
### 17.1　选取整条正则圆周 · Choosing a regular circle

[中文，第 79 页](../paper.md#sec-17-1) · [English, p. 79](../paper.en.md#sec-17-1)

[`avoid`](formal/Unified/RegularStart.lean#L26) · [`ordinary`](formal/Unified/RegularStart.lean#L33) · [`accumulate`](formal/Unified/RegularStart.lean#L46) · [`from_real`](formal/Unified/RealSheet.lean#L35) · [`circles`](formal/Unified/ClosedLoop.lean#L31)

<a id="sec-17-2"></a>
### 17.2　固定基点只有有限个加权对数值 · Finitely many weighted log values at one point

[中文，第 80 页](../paper.md#sec-17-2) · [English, p. 80](../paper.en.md#sec-17-2)

[`periods`](formal/Unified/LogPeriods.lean#L45) · [`return_value`](formal/Unified/LogPeriods.lean#L72) · [`finite_heights`](formal/Unified/LogPeriods.lean#L81) · [`propagate`](formal/Unified/SheetContinuation.lean#L46) · [`local_transport`](formal/Unified/HeightTransport.lean#L58)

<a id="sec-17-3"></a>
### 17.3　无限多次绕行与导数平方和 · Repeated turns and a sum of squares

[中文，第 81 页](../paper.md#sec-17-3) · [English, p. 81](../paper.en.md#sec-17-3)

[`path`](formal/Unified/ClosedLoop.lean#L16) · [`loop`](formal/Unified/ClosedLoop.lean#L44) · [`constant_product`](formal/Unified/ConstantProducts.lean#L65) · [`fisher`](formal/Unified/LoopFisher.lean#L32) · [`positive_rigidity`](formal/Unified/GermRigidity.lean#L36)

<a id="sec-18"></a>
### 18　原时间上的微分代数证明 · Differential algebra in the original time

[中文，第 82 页](../paper.md#sec-18) · [English, p. 82](../paper.en.md#sec-18)

[`T33`](formal/Unified/PaperOrbit.lean#L65) · [`uncountable`](formal/Unified/EntropyOrbit.lean#L16) · [`fibers`](formal/Unified/EntropyOrbit.lean#L32) · [`matrix_modes`](formal/Unified/OrbitModes.lean#L59) · [`rigidity`](formal/Unified/GermRigidity.lean#L51)

<a id="sec-18-1"></a>
### 18.1　解析分式与常数域 · Analytic fractions and the constant field

[中文，第 83 页](../paper.md#sec-18-1) · [English, p. 83](../paper.en.md#sec-18-1)

[`nonzero`](formal/Unified/AnalyticFractions.lean#L51) · [`rep_iff`](formal/Unified/GermValues.lean#L22) · [`rate_exists`](formal/Unified/GermDerivative.lean#L36) · [`constants`](formal/Unified/GermLogarithm.lean#L33) · [`log_rate`](formal/Unified/GermLogarithm.lean#L65)

<a id="sec-18-2"></a>
### 18.2　把导子限制在代数扩张中 · Restricting differentiation to the extension

[中文，第 84 页](../paper.md#sec-18-2) · [English, p. 84](../paper.en.md#sec-18-2)

[`stable_generated`](formal/Unified/DifferentialFields.lean#L21) · [`simple_root`](formal/Unified/DifferentialFields.lean#L58) · [`algebraic_rate`](formal/Unified/DifferentialFields.lean#L70) · [`stable_cover`](formal/Unified/AlgebraicModes.lean#L57) · [`cover_constants`](formal/Unified/AlgebraicModes.lean#L64)

<a id="sec-18-3"></a>
### 18.3　对数关系的消元 · Eliminating logarithmic relations

[中文，第 85 页](../paper.md#sec-18-3) · [English, p. 85](../paper.en.md#sec-18-3)

[`scale`](formal/Unified/LogRows.lean#L19) · [`sub`](formal/Unified/LogRows.lean#L23) · [`differentiate`](formal/Unified/EntropyRows.lean#L17) · [`closed`](formal/Unified/EntropyRows.lean#L27) · [`eliminate`](formal/Unified/LogRows.lean#L28)

<a id="sec-18-4"></a>
### 18.4　选择独立模态与欧拉导子 · Independent modes and Euler derivations

[中文，第 86 页](../paper.md#sec-18-4) · [English, p. 86](../paper.en.md#sec-18-4)

[`minimal`](formal/Unified/DirectionBasis.lean#L51) · [`remove_one`](formal/Unified/DirectionBasis.lean#L43) · [`unique`](formal/Unified/RationalDirection.lean#L33) · [`euler_exists`](formal/Unified/RationalDirection.lean#L79) · [`commutes`](formal/Unified/CommutingDirections.lean#L42)

<a id="sec-18-5"></a>
### 18.5　消去常数差并交换参数 · Absorbing a constant and exchanging parameters

[中文，第 87 页](../paper.md#sec-18-5) · [English, p. 87](../paper.en.md#sec-18-5)

[`mixed`](formal/Unified/CommutingDirections.lean#L20) · [`discrepancy`](formal/Unified/CommutingDirections.lean#L26) · [`kills_algebraic`](formal/Unified/DifferentialFields.lean#L63) · [`exchange`](formal/Unified/DirectionBasis.lean#L15) · [`change_parameter`](formal/Unified/DirectionBasis.lean#L33)

<a id="sec-18-6"></a>
### 18.6　由共轭求和降到有理函数域 · Descent to rational functions by conjugation

[中文，第 88 页](../paper.md#sec-18-6) · [English, p. 88](../paper.en.md#sec-18-6)

[`sum_branches`](formal/Unified/BranchNorm.lean#L18) · [`galois_descent`](formal/Unified/BranchNorm.lean#L28) · [`descent`](formal/Unified/BranchNorm.lean#L42) · [`normalized`](formal/Unified/LogObstruction.lean#L17)

<a id="sec-18-7"></a>
### 18.7　无穷远处的次数障碍 · The degree obstruction at infinity

[中文，第 89 页](../paper.md#sec-18-7) · [English, p. 89](../paper.en.md#sec-18-7)

[`rat_log`](formal/Unified/ProperFraction.lean#L84) · [`sum_terms`](formal/Unified/ProperFraction.lean#L47) · [`excludes_constant`](formal/Unified/ProperFraction.lean#L54) · [`no_primitive`](formal/Unified/LogObstruction.lean#L45) · [`primitive`](formal/Unified/ModeRigidity.lean#L66)

<a id="sec-18-8"></a>
### 18.8　从平方和返回全局谱 · From a sum of squares to the global spectrum

[中文，第 90 页](../paper.md#sec-18-8) · [English, p. 90](../paper.en.md#sec-18-8)

[`annihilate`](formal/Unified/EntropyRows.lean#L35) · [`fisher`](formal/Unified/EntropyRows.lean#L50) · [`fisher`](formal/Unified/FisherIdentity.lean#L34) · [`positive_rigidity`](formal/Unified/GermRigidity.lean#L36) · [`continue_spectrum`](formal/Unified/TimeContinuation.lean#L23)

<a id="sec-19"></a>
### 19　从幂和恢复局部解析标号 · Local analytic labels from power sums

[中文，第 91 页](../paper.md#sec-19) · [English, p. 91](../paper.en.md#sec-19)

[`T34`](formal/Unified/PaperSamples.lean#L16) · [`pairing`](formal/Unified/MomentPolynomials.lean#L93) · [`split_samples`](formal/Unified/SampleSplitting.lean#L45) · [`local_spectrum`](formal/Unified/AnalyticSplitting.lean#L32)

<a id="sec-19-1"></a>
### 19.1　利用双侧非负性归一化 · Normalization by two-sided nonnegativity

[中文，第 92 页](../paper.md#sec-19-1) · [English, p. 92](../paper.en.md#sec-19-1)

[`even_order`](formal/Unified/RealNormOrder.lean#L15) · [`normalize`](formal/Unified/RealNormOrder.lean#L48) · [`bound`](formal/Unified/OrthogonalFamily.lean#L29) · [`enlarge`](formal/Unified/OrthogonalFamily.lean#L50) · [`maximal`](formal/Unified/OrthogonalFamily.lean#L74)

<a id="sec-19-2"></a>
### 19.2　投影与逐项乘法可交换 · The projection commutes with multiplication

[中文，第 93 页](../paper.md#sec-19-2) · [English, p. 93](../paper.en.md#sec-19-2)

[`project_expr`](formal/Unified/MomentProjection.lean#L19) · [`projects`](formal/Unified/MomentProjection.lean#L26) · [`weighted_symm`](formal/Unified/MomentProjection.lean#L50) · [`commutes`](formal/Unified/MomentProjection.lean#L65)

<a id="sec-19-3"></a>
### 19.3　选择极限标号并识别重合 · Selecting limits and identifying collisions

[中文，第 94 页](../paper.md#sec-19-3) · [English, p. 94](../paper.en.md#sec-19-3)

[`tuple_limit`](formal/Unified/LimitingFrame.lean#L23) · [`base_limit`](formal/Unified/LimitingFrame.lean#L45) · [`limits`](formal/Unified/LimitingFrame.lean#L53) · [`support`](formal/Unified/ProjectionBlocks.lean#L16) · [`blocks`](formal/Unified/ProjectionBlocks.lean#L39)

<a id="sec-19-4"></a>
### 19.4　用一个表达式分离极限块 · Separating limit blocks with one expression

[中文，第 95 页](../paper.md#sec-19-4) · [English, p. 95](../paper.en.md#sec-19-4)

[`combine`](formal/Unified/SeparatingTuple.lean#L14) · [`compress`](formal/Unified/SeparatingTuple.lean#L29) · [`separator`](formal/Unified/SeparatingTuple.lean#L51) · [`same`](formal/Unified/MomentPolynomials.lean#L49) · [`separated_branches`](formal/Unified/SampleSplitting.lean#L15)

<a id="sec-19-5"></a>
### 19.5　去除对称统计量的极点 · Removing poles of symmetric statistics

[中文，第 96 页](../paper.md#sec-19-5) · [English, p. 96](../paper.en.md#sec-19-5)

[`remove_pole`](formal/Unified/SampleChart.lean#L15) · [`inverse_chart`](formal/Unified/SampleChart.lean#L35) · [`separated_branches`](formal/Unified/SampleSplitting.lean#L15) · [`split_samples`](formal/Unified/SampleSplitting.lean#L45)

<a id="sec-19-6"></a>
### 19.6　同一邻域上的所有幂和 · All power sums on one neighborhood

[中文，第 97 页](../paper.md#sec-19-6) · [English, p. 97](../paper.en.md#sec-19-6)

[`analytic_splitting`](formal/Unified/AnalyticSplitting.lean#L15) · [`local_spectrum`](formal/Unified/AnalyticSplitting.lean#L32) · [`locate`](formal/Unified/AnalyticSplitting.lean#L39) · [`T34`](formal/Unified/PaperSamples.lean#L16)

<a id="sec-19-7"></a>
### 19.7　一个有限聚点已足够 · One finite accumulation point suffices

[中文，第 98 页](../paper.md#sec-19-7) · [English, p. 98](../paper.en.md#sec-19-7)

[`T35`](formal/Unified/PaperSamples.lean#L21) · [`accumulating`](formal/Unified/OrbitLevelSets.lean#L58) · [`log_term`](formal/Unified/RankEntropy.lean#L16) · [`fixed_zeros`](formal/Unified/RankEntropy.lean#L43)

<a id="sec-19-8"></a>
### 19.8　解析项无法抵消对数奇性 · Analytic terms cannot cancel the logarithm

[中文，第 99 页](../paper.md#sec-19-8) · [English, p. 99](../paper.en.md#sec-19-8)

[`refine_samples`](formal/Unified/LimitingFrame.lean#L16) · [`remove_pole`](formal/Unified/SampleChart.lean#L15) · [`log_obstruction`](formal/Unified/LogSingularGerm.lean#L18) · [`log_coefficients`](formal/Unified/LogSingularGerm.lean#L46) · [`fixed_zeros`](formal/Unified/RankEntropy.lean#L43)

<a id="sec-19-9"></a>
### 19.9　全局延拓与紧集上的有限性 · Global continuation and local finiteness

[中文，第 100 页](../paper.md#sec-19-9) · [English, p. 100](../paper.en.md#sec-19-9)

[`accumulating_natural`](formal/Unified/OrbitLevelSets.lean#L18) · [`accumulating`](formal/Unified/OrbitLevelSets.lean#L58) · [`finite_on_compact`](formal/Unified/OrbitLevelSets.lean#L69) · [`nonnegative_rigidity`](formal/Unified/ZeroBranches.lean#L81)

<a id="sec-19-10"></a>
### 19.10　无限次返回仍可能变谱 · Infinite recurrence can coexist with spectral change

[中文，第 101 页](../paper.md#sec-19-10) · [English, p. 101](../paper.en.md#sec-19-10)

[`T36`](formal/Unified/PaperSamples.lean#L31) · [`T18`](formal/Unified/PaperExtension.lean#L86) · [`periodic`](formal/Unified/Autonomous.lean#L60) · [`autonomous`](formal/Unified/Autonomous.lean#L52) · [`equivalence`](formal/Unified/EntropyOrbit.lean#L38)

<a id="sec-20"></a>
### 20　哪些整数乘积恰好恒定 · Exactly which monomials are constant

[中文，第 102 页](../paper.md#sec-20) · [English, p. 102](../paper.en.md#sec-20)

[`T37`](formal/Unified/PaperPeriods.lean#L16) · [`returns_iff`](formal/Unified/PathMonodromy.lean#L56) · [`constant_iff`](formal/Unified/ConstantExponent.lean#L71) · [`spaces_exact`](formal/Unified/PeriodSpace.lean#L27) · [`finite_basis`](formal/Unified/IntegralOrthogonal.lean#L86)

<a id="sec-20-1"></a>
### 20.1　同一道路分支中的正实根组 · Positive tuples in one path component

[中文，第 103 页](../paper.md#sec-20-1) · [English, p. 103](../paper.en.md#sec-20-1)

[`T38`](formal/Unified/PaperPeriods.lean#L29) · [`relation`](formal/Unified/PositiveReturn.lean#L19) · [`endpoint_perp`](formal/Unified/PositiveReturn.lean#L35) · [`positive_connected`](formal/Unified/PositiveReturn.lean#L48) · [`separate`](formal/Unified/PeriodPairing.lean#L45)

<a id="sec-21"></a>
### 21　形式化范围与复验 · Formalization and verification

[中文，第 104 页](../paper.md#sec-21) · [English, p. 104](../paper.en.md#sec-21)

[`D1`](formal/Unified/Paper.lean#L28) · [`T18`](formal/Unified/PaperExtension.lean#L86) · [`T28`](formal/Unified/PaperOrbit.lean#L22) · [`T30`](formal/Unified/PaperOrbit.lean#L42) · [`T33`](formal/Unified/PaperOrbit.lean#L65) · [`T35`](formal/Unified/PaperSamples.lean#L21) · [`T38`](formal/Unified/PaperPeriods.lean#L29)

<a id="sec-22"></a>
### 22　讨论与结论 · Discussion and conclusions

[中文，第 105 页](../paper.md#sec-22) · [English, p. 105](../paper.en.md#sec-22)

[`T14`](formal/Unified/PaperExtension.lean#L40) · [`T20`](formal/Unified/PaperExtension.lean#L105) · [`T24`](formal/Unified/PaperExtension.lean#L134) · [`T27`](formal/Unified/PaperExtension.lean#L146) · [`T28`](formal/Unified/PaperOrbit.lean#L22) · [`T35`](formal/Unified/PaperSamples.lean#L21) · [`T36`](formal/Unified/PaperSamples.lean#L31)

## 统一理论的公开定理 · 968 public theorems in Unified

### [Paper](formal/Unified/Paper.lean)

按论文编号逐条检验定义、前提与定理 · Explicit statement checks for the numbered definitions and theorems

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-paper-d1"></a>[`Unified.Paper.D1`](formal/Unified/Paper.lean#L28) | [Paper.lean · L28](formal/Unified/Paper.lean#L28) |
| <a id="proof-unified-paper-d2"></a>[`Unified.Paper.D2`](formal/Unified/Paper.lean#L38) | [Paper.lean · L38](formal/Unified/Paper.lean#L38) |
| <a id="proof-unified-paper-d3"></a>[`Unified.Paper.D3`](formal/Unified/Paper.lean#L49) | [Paper.lean · L49](formal/Unified/Paper.lean#L49) |
| <a id="proof-unified-paper-t1"></a>[`Unified.Paper.T1`](formal/Unified/Paper.lean#L55) | [Paper.lean · L55](formal/Unified/Paper.lean#L55) |
| <a id="proof-unified-paper-t2"></a>[`Unified.Paper.T2`](formal/Unified/Paper.lean#L81) | [Paper.lean · L81](formal/Unified/Paper.lean#L81) |
| <a id="proof-unified-paper-t3"></a>[`Unified.Paper.T3`](formal/Unified/Paper.lean#L96) | [Paper.lean · L96](formal/Unified/Paper.lean#L96) |
| <a id="proof-unified-paper-t4"></a>[`Unified.Paper.T4`](formal/Unified/Paper.lean#L116) | [Paper.lean · L116](formal/Unified/Paper.lean#L116) |
| <a id="proof-unified-paper-t5"></a>[`Unified.Paper.T5`](formal/Unified/Paper.lean#L133) | [Paper.lean · L133](formal/Unified/Paper.lean#L133) |
| <a id="proof-unified-paper-t6"></a>[`Unified.Paper.T6`](formal/Unified/Paper.lean#L147) | [Paper.lean · L147](formal/Unified/Paper.lean#L147) |
| <a id="proof-unified-paper-t7"></a>[`Unified.Paper.T7`](formal/Unified/Paper.lean#L159) | [Paper.lean · L159](formal/Unified/Paper.lean#L159) |
| <a id="proof-unified-paper-t8"></a>[`Unified.Paper.T8`](formal/Unified/Paper.lean#L179) | [Paper.lean · L179](formal/Unified/Paper.lean#L179) |
| <a id="proof-unified-paper-t9"></a>[`Unified.Paper.T9`](formal/Unified/Paper.lean#L197) | [Paper.lean · L197](formal/Unified/Paper.lean#L197) |
| <a id="proof-unified-paper-t10"></a>[`Unified.Paper.T10`](formal/Unified/Paper.lean#L208) | [Paper.lean · L208](formal/Unified/Paper.lean#L208) |
| <a id="proof-unified-paper-t11"></a>[`Unified.Paper.T11`](formal/Unified/Paper.lean#L224) | [Paper.lean · L224](formal/Unified/Paper.lean#L224) |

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
| <a id="proof-unified-sampling-wr_zero_above"></a>[`Unified.Sampling.wr_zero_above`](formal/Unified/Rolle.lean#L72) | [Rolle.lean · L72](formal/Unified/Rolle.lean#L72) |
| <a id="proof-unified-sampling-wr_zero"></a>[`Unified.Sampling.wr_zero`](formal/Unified/Rolle.lean#L111) | [Rolle.lean · L111](formal/Unified/Rolle.lean#L111) |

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

### [Quadratic](formal/Unified/Quadratic.lean)

标签、真实迹配对、完整平方余项与唯一性 · Labels, real trace pairing, the exact quadratic gap and uniqueness

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-label_formulas"></a>[`Unified.label_formulas`](formal/Unified/Quadratic.lean#L10) | [Quadratic.lean · L10](formal/Unified/Quadratic.lean#L10) |
| <a id="proof-unified-constant_risk"></a>[`Unified.constant_risk`](formal/Unified/Quadratic.lean#L26) | [Quadratic.lean · L26](formal/Unified/Quadratic.lean#L26) |
| <a id="proof-unified-state_trace"></a>[`Unified.state_trace`](formal/Unified/Quadratic.lean#L34) | [Quadratic.lean · L34](formal/Unified/Quadratic.lean#L34) |
| <a id="proof-unified-hermitian_pair_real"></a>[`Unified.hermitian_pair_real`](formal/Unified/Quadratic.lean#L38) | [Quadratic.lean · L38](formal/Unified/Quadratic.lean#L38) |
| <a id="proof-unified-risk_by_levels"></a>[`Unified.risk_by_levels`](formal/Unified/Quadratic.lean#L47) | [Quadratic.lean · L47](formal/Unified/Quadratic.lean#L47) |
| <a id="proof-unified-square_diagonal"></a>[`Unified.square_diagonal`](formal/Unified/Quadratic.lean#L66) | [Quadratic.lean · L66](formal/Unified/Quadratic.lean#L66) |
| <a id="proof-unified-experiment_gap"></a>[`Unified.experiment_gap`](formal/Unified/Quadratic.lean#L80) | [Quadratic.lean · L80](formal/Unified/Quadratic.lean#L80) |
| <a id="proof-unified-unique_experiment_optimum"></a>[`Unified.unique_experiment_optimum`](formal/Unified/Quadratic.lean#L91) | [Quadratic.lean · L91](formal/Unified/Quadratic.lean#L91) |
| <a id="proof-unified-unique_value_optimum"></a>[`Unified.unique_value_optimum`](formal/Unified/Quadratic.lean#L131) | [Quadratic.lean · L131](formal/Unified/Quadratic.lean#L131) |

### [Support](formal/Unified/Support.lean)

谱函数、核投影与支撑包含 · Spectral functions, the kernel projection and support inclusion

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-spectral_reading"></a>[`Unified.spectral_reading`](formal/Unified/Support.lean#L24) | [Support.lean · L24](formal/Unified/Support.lean#L24) |
| <a id="proof-unified-spectral_diagonal"></a>[`Unified.spectral_diagonal`](formal/Unified/Support.lean#L31) | [Support.lean · L31](formal/Unified/Support.lean#L31) |
| <a id="proof-unified-zero_block_weight"></a>[`Unified.zero_block_weight`](formal/Unified/Support.lean#L47) | [Support.lean · L47](formal/Unified/Support.lean#L47) |
| <a id="proof-unified-zero_block_fixes_kernel"></a>[`Unified.zero_block_fixes_kernel`](formal/Unified/Support.lean#L53) | [Support.lean · L53](formal/Unified/Support.lean#L53) |
| <a id="proof-unified-zero_block_sqrt"></a>[`Unified.zero_block_sqrt`](formal/Unified/Support.lean#L82) | [Support.lean · L82](formal/Unified/Support.lean#L82) |
| <a id="proof-unified-supported_of_moments"></a>[`Unified.supported_of_moments`](formal/Unified/Support.lean#L97) | [Support.lean · L97](formal/Unified/Support.lean#L97) |

### [RelativeEntropy](formal/Unified/RelativeEntropy.lean)

含无穷分支的量子相对熵与两项对应 · Quantum relative entropy with its infinite branch and both components

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-supportlog_hermitian"></a>[`Unified.supportLog_hermitian`](formal/Unified/RelativeEntropy.lean#L17) | [RelativeEntropy.lean · L17](formal/Unified/RelativeEntropy.lean#L17) |
| <a id="proof-unified-relative_infinite_iff"></a>[`Unified.relative_infinite_iff`](formal/Unified/RelativeEntropy.lean#L36) | [RelativeEntropy.lean · L36](formal/Unified/RelativeEntropy.lean#L36) |
| <a id="proof-unified-cross_trace"></a>[`Unified.cross_trace`](formal/Unified/RelativeEntropy.lean#L41) | [RelativeEntropy.lean · L41](formal/Unified/RelativeEntropy.lean#L41) |
| <a id="proof-unified-relative_finite"></a>[`Unified.relative_finite`](formal/Unified/RelativeEntropy.lean#L48) | [RelativeEntropy.lean · L48](formal/Unified/RelativeEntropy.lean#L48) |
| <a id="proof-unified-relative_twirl"></a>[`Unified.relative_twirl`](formal/Unified/RelativeEntropy.lean#L59) | [RelativeEntropy.lean · L59](formal/Unified/RelativeEntropy.lean#L59) |
| <a id="proof-unified-white_eigenvalues"></a>[`Unified.white_eigenvalues`](formal/Unified/RelativeEntropy.lean#L69) | [RelativeEntropy.lean · L69](formal/Unified/RelativeEntropy.lean#L69) |
| <a id="proof-unified-white_support"></a>[`Unified.white_support`](formal/Unified/RelativeEntropy.lean#L83) | [RelativeEntropy.lean · L83](formal/Unified/RelativeEntropy.lean#L83) |
| <a id="proof-unified-relative_uniform"></a>[`Unified.relative_uniform`](formal/Unified/RelativeEntropy.lean#L90) | [RelativeEntropy.lean · L90](formal/Unified/RelativeEntropy.lean#L90) |
| <a id="proof-unified-information_relative"></a>[`Unified.information_relative`](formal/Unified/RelativeEntropy.lean#L110) | [RelativeEntropy.lean · L110](formal/Unified/RelativeEntropy.lean#L110) |
| <a id="proof-unified-compact_relative"></a>[`Unified.compact_relative`](formal/Unified/RelativeEntropy.lean#L122) | [RelativeEntropy.lean · L122](formal/Unified/RelativeEntropy.lean#L122) |

### [Endpoints](formal/Unified/Endpoints.lean)

两个连续端点、卡方散度与零尺度纯度 · Endpoint extensions, chi-squared divergence and purity

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-density_continuous"></a>[`Unified.density_continuous`](formal/Unified/Endpoints.lean#L11) | [Endpoints.lean · L11](formal/Unified/Endpoints.lean#L11) |
| <a id="proof-unified-density_at_zero"></a>[`Unified.density_at_zero`](formal/Unified/Endpoints.lean#L16) | [Endpoints.lean · L16](formal/Unified/Endpoints.lean#L16) |
| <a id="proof-unified-density_at_one"></a>[`Unified.density_at_one`](formal/Unified/Endpoints.lean#L33) | [Endpoints.lean · L33](formal/Unified/Endpoints.lean#L33) |
| <a id="proof-unified-chi_square_identity"></a>[`Unified.chi_square_identity`](formal/Unified/Endpoints.lean#L39) | [Endpoints.lean · L39](formal/Unified/Endpoints.lean#L39) |
| <a id="proof-unified-purity_zero_scale"></a>[`Unified.purity_zero_scale`](formal/Unified/Endpoints.lean#L51) | [Endpoints.lean · L51](formal/Unified/Endpoints.lean#L51) |
| <a id="proof-unified-uniform_scale"></a>[`Unified.uniform_scale`](formal/Unified/Endpoints.lean#L57) | [Endpoints.lean · L57](formal/Unified/Endpoints.lean#L57) |

### [Reconstruction](formal/Unified/Reconstruction.lean)

重构方程唯一性和完整三维算例 · Uniqueness of reconstruction and the exact cubic example

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-gain_resolvent"></a>[`Unified.gain_resolvent`](formal/Unified/Reconstruction.lean#L13) | [Reconstruction.lean · L13](formal/Unified/Reconstruction.lean#L13) |
| <a id="proof-unified-observedr_eq"></a>[`Unified.observedR_eq`](formal/Unified/Reconstruction.lean#L39) | [Reconstruction.lean · L39](formal/Unified/Reconstruction.lean#L39) |
| <a id="proof-unified-polynomial_fits"></a>[`Unified.polynomial_fits`](formal/Unified/Reconstruction.lean#L59) | [Reconstruction.lean · L59](formal/Unified/Reconstruction.lean#L59) |
| <a id="proof-unified-unique_reconstruction"></a>[`Unified.unique_reconstruction`](formal/Unified/Reconstruction.lean#L70) | [Reconstruction.lean · L70](formal/Unified/Reconstruction.lean#L70) |
| <a id="proof-unified-cubic_equation_iff"></a>[`Unified.cubic_equation_iff`](formal/Unified/Reconstruction.lean#L109) | [Reconstruction.lean · L109](formal/Unified/Reconstruction.lean#L109) |
| <a id="proof-unified-cubic_solution"></a>[`Unified.cubic_solution`](formal/Unified/Reconstruction.lean#L115) | [Reconstruction.lean · L115](formal/Unified/Reconstruction.lean#L115) |
| <a id="proof-unified-cubic_data"></a>[`Unified.cubic_data`](formal/Unified/Reconstruction.lean#L127) | [Reconstruction.lean · L127](formal/Unified/Reconstruction.lean#L127) |
| <a id="proof-unified-cubic_recovery"></a>[`Unified.cubic_recovery`](formal/Unified/Reconstruction.lean#L137) | [Reconstruction.lean · L137](formal/Unified/Reconstruction.lean#L137) |

### [Correspondence](formal/Unified/Correspondence.lean)

单点、全族与单条可微历史上的总量等价 · Point priors, conservation on families and drift along a path

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-point_information"></a>[`Unified.point_information`](formal/Unified/Correspondence.lean#L22) | [Correspondence.lean · L22](formal/Unified/Correspondence.lean#L22) |
| <a id="proof-unified-gain_zero_iff"></a>[`Unified.gain_zero_iff`](formal/Unified/Correspondence.lean#L30) | [Correspondence.lean · L30](formal/Unified/Correspondence.lean#L30) |
| <a id="proof-unified-total_as_experiment"></a>[`Unified.total_as_experiment`](formal/Unified/Correspondence.lean#L62) | [Correspondence.lean · L62](formal/Unified/Correspondence.lean#L62) |
| <a id="proof-unified-total_as_bits"></a>[`Unified.total_as_bits`](formal/Unified/Correspondence.lean#L69) | [Correspondence.lean · L69](formal/Unified/Correspondence.lean#L69) |
| <a id="proof-unified-family_total_iff"></a>[`Unified.family_total_iff`](formal/Unified/Correspondence.lean#L74) | [Correspondence.lean · L74](formal/Unified/Correspondence.lean#L74) |
| <a id="proof-unified-drift_iff_every_total"></a>[`Unified.drift_iff_every_total`](formal/Unified/Correspondence.lean#L98) | [Correspondence.lean · L98](formal/Unified/Correspondence.lean#L98) |

### [MinimumOverlap](formal/Unified/MinimumOverlap.lean)

实际态域上的下确界、幂迹求导与守恒 · Infimum on the accessible domain, power traces and conservation

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-bottom_le"></a>[`Unified.bottom_le`](formal/Unified/MinimumOverlap.lean#L17) | [MinimumOverlap.lean · L17](formal/Unified/MinimumOverlap.lean#L17) |
| <a id="proof-unified-nonscalar_iff"></a>[`Unified.nonscalar_iff`](formal/Unified/MinimumOverlap.lean#L26) | [MinimumOverlap.lean · L26](formal/Unified/MinimumOverlap.lean#L26) |
| <a id="proof-unified-minimum_iff"></a>[`Unified.minimum_iff`](formal/Unified/MinimumOverlap.lean#L49) | [MinimumOverlap.lean · L49](formal/Unified/MinimumOverlap.lean#L49) |
| <a id="proof-unified-minimum_glb"></a>[`Unified.minimum_glb`](formal/Unified/MinimumOverlap.lean#L62) | [MinimumOverlap.lean · L62](formal/Unified/MinimumOverlap.lean#L62) |
| <a id="proof-unified-block_power_rate"></a>[`Unified.block_power_rate`](formal/Unified/MinimumOverlap.lean#L76) | [MinimumOverlap.lean · L76](formal/Unified/MinimumOverlap.lean#L76) |
| <a id="proof-unified-conservation_from_overlap"></a>[`Unified.conservation_from_overlap`](formal/Unified/MinimumOverlap.lean#L84) | [MinimumOverlap.lean · L84](formal/Unified/MinimumOverlap.lean#L84) |

### [OneInput](formal/Unified/OneInput.lean)

双随机矩阵的取等条件与保单位通道的置换判据 · Transition equality and a permutation criterion for unital channels

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-atom_hasderivat"></a>[`Unified.atom_hasDerivAt`](formal/Unified/OneInput.lean#L11) | [OneInput.lean · L11](formal/Unified/OneInput.lean#L11) |
| <a id="proof-unified-transfer_remainder"></a>[`Unified.transfer_remainder`](formal/Unified/OneInput.lean#L26) | [OneInput.lean · L26](formal/Unified/OneInput.lean#L26) |
| <a id="proof-unified-transition_equality"></a>[`Unified.transition_equality`](formal/Unified/OneInput.lean#L50) | [OneInput.lean · L50](formal/Unified/OneInput.lean#L50) |
| <a id="proof-unified-unital_spectrum"></a>[`Unified.unital_spectrum`](formal/Unified/OneInput.lean#L86) | [OneInput.lean · L86](formal/Unified/OneInput.lean#L86) |

### [Qubit](formal/Unified/Qubit.lean)

两能级旋转、平均、分量与交点分离 · Qubit rotation, phase average, components and distinct crossings

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-qubit-pure_spectrum"></a>[`Unified.Qubit.pure_spectrum`](formal/Unified/Qubit.lean#L26) | [Qubit.lean · L26](formal/Unified/Qubit.lean#L26) |
| <a id="proof-unified-qubit-dephased_spectrum"></a>[`Unified.Qubit.dephased_spectrum`](formal/Unified/Qubit.lean#L52) | [Qubit.lean · L52](formal/Unified/Qubit.lean#L52) |
| <a id="proof-unified-qubit-average"></a>[`Unified.Qubit.average`](formal/Unified/Qubit.lean#L61) | [Qubit.lean · L61](formal/Unified/Qubit.lean#L61) |
| <a id="proof-unified-qubit-read_pure"></a>[`Unified.Qubit.read_pure`](formal/Unified/Qubit.lean#L91) | [Qubit.lean · L91](formal/Unified/Qubit.lean#L91) |
| <a id="proof-unified-qubit-population_gain"></a>[`Unified.Qubit.population_gain`](formal/Unified/Qubit.lean#L97) | [Qubit.lean · L97](formal/Unified/Qubit.lean#L97) |
| <a id="proof-unified-qubit-population_bits"></a>[`Unified.Qubit.population_bits`](formal/Unified/Qubit.lean#L120) | [Qubit.lean · L120](formal/Unified/Qubit.lean#L120) |
| <a id="proof-unified-qubit-binary_entropy_floor"></a>[`Unified.Qubit.binary_entropy_floor`](formal/Unified/Qubit.lean#L134) | [Qubit.lean · L134](formal/Unified/Qubit.lean#L134) |
| <a id="proof-unified-qubit-distinct_crossings"></a>[`Unified.Qubit.distinct_crossings`](formal/Unified/Qubit.lean#L167) | [Qubit.lean · L167](formal/Unified/Qubit.lean#L167) |
| <a id="proof-unified-qubit-rotation_coordinates"></a>[`Unified.Qubit.rotation_coordinates`](formal/Unified/Qubit.lean#L181) | [Qubit.lean · L181](formal/Unified/Qubit.lean#L181) |
| <a id="proof-unified-qubit-pure_state"></a>[`Unified.Qubit.pure_state`](formal/Unified/Qubit.lean#L187) | [Qubit.lean · L187](formal/Unified/Qubit.lean#L187) |
| <a id="proof-unified-qubit-dephased_state"></a>[`Unified.Qubit.dephased_state`](formal/Unified/Qubit.lean#L191) | [Qubit.lean · L191](formal/Unified/Qubit.lean#L191) |
| <a id="proof-unified-qubit-rotation_gain"></a>[`Unified.Qubit.rotation_gain`](formal/Unified/Qubit.lean#L196) | [Qubit.lean · L196](formal/Unified/Qubit.lean#L196) |
| <a id="proof-unified-qubit-rotation_entropy"></a>[`Unified.Qubit.rotation_entropy`](formal/Unified/Qubit.lean#L215) | [Qubit.lean · L215](formal/Unified/Qubit.lean#L215) |

### [ScaleSplit](formal/Unified/ScaleSplit.lean)

非线性尺度分解与平均次序的精确反例 · A counterexample to interchanging averaging and the scale map

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-qubit-pure_projection"></a>[`Unified.Qubit.pure_projection`](formal/Unified/ScaleSplit.lean#L19) | [ScaleSplit.lean · L19](formal/Unified/ScaleSplit.lean#L19) |
| <a id="proof-unified-qubit-projection_scale"></a>[`Unified.Qubit.projection_scale`](formal/Unified/ScaleSplit.lean#L31) | [ScaleSplit.lean · L31](formal/Unified/ScaleSplit.lean#L31) |
| <a id="proof-unified-qubit-scale_mean"></a>[`Unified.Qubit.scale_mean`](formal/Unified/ScaleSplit.lean#L65) | [ScaleSplit.lean · L65](formal/Unified/ScaleSplit.lean#L65) |
| <a id="proof-unified-qubit-scale_symmetry"></a>[`Unified.Qubit.scale_symmetry`](formal/Unified/ScaleSplit.lean#L75) | [ScaleSplit.lean · L75](formal/Unified/ScaleSplit.lean#L75) |
| <a id="proof-unified-qubit-scale_counterexample"></a>[`Unified.Qubit.scale_counterexample`](formal/Unified/ScaleSplit.lean#L89) | [ScaleSplit.lean · L89](formal/Unified/ScaleSplit.lean#L89) |

### [Contrast](formal/Unified/Contrast.lean)

同态与正交纯态的最优预测值 · Optimal prediction for identical and orthogonal preparations

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-qubit-identical_total"></a>[`Unified.Qubit.identical_total`](formal/Unified/Contrast.lean#L10) | [Contrast.lean · L10](formal/Unified/Contrast.lean#L10) |
| <a id="proof-unified-qubit-orthogonal_total"></a>[`Unified.Qubit.orthogonal_total`](formal/Unified/Contrast.lean#L23) | [Contrast.lean · L23](formal/Unified/Contrast.lean#L23) |

### [ExactExamples](formal/Unified/ExactExamples.lean)

精确熵亏损、整数比较与对角态的实现 · Exact entropy deficit, integer checks and diagonal states

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-examples-common_third"></a>[`Unified.Examples.common_third`](formal/Unified/ExactExamples.lean#L11) | [ExactExamples.lean · L11](formal/Unified/ExactExamples.lean#L11) |
| <a id="proof-unified-examples-integer_checks"></a>[`Unified.Examples.integer_checks`](formal/Unified/ExactExamples.lean#L26) | [ExactExamples.lean · L26](formal/Unified/ExactExamples.lean#L26) |
| <a id="proof-unified-examples-diagonal_state"></a>[`Unified.Examples.diagonal_state`](formal/Unified/ExactExamples.lean#L29) | [ExactExamples.lean · L29](formal/Unified/ExactExamples.lean#L29) |
| <a id="proof-unified-examples-diagonal_readouts"></a>[`Unified.Examples.diagonal_readouts`](formal/Unified/ExactExamples.lean#L34) | [ExactExamples.lean · L34](formal/Unified/ExactExamples.lean#L34) |
| <a id="proof-unified-examples-matrix_separations"></a>[`Unified.Examples.matrix_separations`](formal/Unified/ExactExamples.lean#L40) | [ExactExamples.lean · L40](formal/Unified/ExactExamples.lean#L40) |

### [Orbit](formal/Unified/Orbit.lean)

三维线性轨道的正性与预解式 · Positivity and the resolvent of a three-level orbit

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-orbit-herm"></a>[`Unified.Orbit.herm`](formal/Unified/Orbit.lean#L17) | [Orbit.lean · L17](formal/Unified/Orbit.lean#L17) |
| <a id="proof-unified-orbit-trace_one"></a>[`Unified.Orbit.trace_one`](formal/Unified/Orbit.lean#L22) | [Orbit.lean · L22](formal/Unified/Orbit.lean#L22) |
| <a id="proof-unified-orbit-shifted"></a>[`Unified.Orbit.shifted`](formal/Unified/Orbit.lean#L28) | [Orbit.lean · L28](formal/Unified/Orbit.lean#L28) |
| <a id="proof-unified-orbit-pos_poly"></a>[`Unified.Orbit.pos_poly`](formal/Unified/Orbit.lean#L50) | [Orbit.lean · L50](formal/Unified/Orbit.lean#L50) |
| <a id="proof-unified-orbit-state"></a>[`Unified.Orbit.state`](formal/Unified/Orbit.lean#L55) | [Orbit.lean · L55](formal/Unified/Orbit.lean#L55) |
| <a id="proof-unified-orbit-resolvent"></a>[`Unified.Orbit.resolvent`](formal/Unified/Orbit.lean#L74) | [Orbit.lean · L74](formal/Unified/Orbit.lean#L74) |
| <a id="proof-unified-orbit-prediction"></a>[`Unified.Orbit.prediction`](formal/Unified/Orbit.lean#L88) | [Orbit.lean · L88](formal/Unified/Orbit.lean#L88) |
| <a id="proof-unified-orbit-entropy_endpoints"></a>[`Unified.Orbit.entropy_endpoints`](formal/Unified/Orbit.lean#L97) | [Orbit.lean · L97](formal/Unified/Orbit.lean#L97) |

### [Autonomous](formal/Unified/Autonomous.lean)

实线性生成元与单轨道推导失败 · Real-linear generator and failure on one orbit

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-orbit-circle"></a>[`Unified.Orbit.circle`](formal/Unified/Autonomous.lean#L15) | [Autonomous.lean · L15](formal/Unified/Autonomous.lean#L15) |
| <a id="proof-unified-orbit-osc_expansion"></a>[`Unified.Orbit.osc_expansion`](formal/Unified/Autonomous.lean#L18) | [Autonomous.lean · L18](formal/Unified/Autonomous.lean#L18) |
| <a id="proof-unified-orbit-generator_on"></a>[`Unified.Orbit.generator_on`](formal/Unified/Autonomous.lean#L36) | [Autonomous.lean · L36](formal/Unified/Autonomous.lean#L36) |
| <a id="proof-unified-orbit-autonomous"></a>[`Unified.Orbit.autonomous`](formal/Unified/Autonomous.lean#L52) | [Autonomous.lean · L52](formal/Unified/Autonomous.lean#L52) |
| <a id="proof-unified-orbit-periodic"></a>[`Unified.Orbit.periodic`](formal/Unified/Autonomous.lean#L60) | [Autonomous.lean · L60](formal/Unified/Autonomous.lean#L60) |
| <a id="proof-unified-orbit-osc_state"></a>[`Unified.Orbit.osc_state`](formal/Unified/Autonomous.lean#L64) | [Autonomous.lean · L64](formal/Unified/Autonomous.lean#L64) |
| <a id="proof-unified-orbit-exact_failure"></a>[`Unified.Orbit.exact_failure`](formal/Unified/Autonomous.lean#L66) | [Autonomous.lean · L66](formal/Unified/Autonomous.lean#L66) |

### [LocalChart](formal/Unified/LocalChart.lean)

两个读数在开单纯形上的局部独立性 · Local independence of the two readings on an open simplex

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-chart-nonsingular"></a>[`Unified.Chart.nonsingular`](formal/Unified/LocalChart.lean#L22) | [LocalChart.lean · L22](formal/Unified/LocalChart.lean#L22) |
| <a id="proof-unified-chart-direct"></a>[`Unified.Chart.direct`](formal/Unified/LocalChart.lean#L36) | [LocalChart.lean · L36](formal/Unified/LocalChart.lean#L36) |
| <a id="proof-unified-chart-regular"></a>[`Unified.Chart.regular`](formal/Unified/LocalChart.lean#L45) | [LocalChart.lean · L45](formal/Unified/LocalChart.lean#L45) |
| <a id="proof-unified-chart-log_ratios"></a>[`Unified.Chart.log_ratios`](formal/Unified/LocalChart.lean#L54) | [LocalChart.lean · L54](formal/Unified/LocalChart.lean#L54) |
| <a id="proof-unified-chart-derivative"></a>[`Unified.Chart.derivative`](formal/Unified/LocalChart.lean#L67) | [LocalChart.lean · L67](formal/Unified/LocalChart.lean#L67) |
| <a id="proof-unified-chart-interior_law"></a>[`Unified.Chart.interior_law`](formal/Unified/LocalChart.lean#L100) | [LocalChart.lean · L100](formal/Unified/LocalChart.lean#L100) |
| <a id="proof-unified-chart-independent"></a>[`Unified.Chart.independent`](formal/Unified/LocalChart.lean#L115) | [LocalChart.lean · L115](formal/Unified/LocalChart.lean#L115) |

### [Padding](formal/Unified/Padding.lean)

升维时按比例缩放读数 · Exact rescaling under uniform padding

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-chart-factor_pos"></a>[`Unified.Chart.factor_pos`](formal/Unified/Padding.lean#L18) | [Padding.lean · L18](formal/Unified/Padding.lean#L18) |
| <a id="proof-unified-chart-positive"></a>[`Unified.Chart.positive`](formal/Unified/Padding.lean#L21) | [Padding.lean · L21](formal/Unified/Padding.lean#L21) |
| <a id="proof-unified-chart-pad_prob"></a>[`Unified.Chart.pad_prob`](formal/Unified/Padding.lean#L28) | [Padding.lean · L28](formal/Unified/Padding.lean#L28) |
| <a id="proof-unified-chart-scale_kernel"></a>[`Unified.Chart.scale_kernel`](formal/Unified/Padding.lean#L47) | [Padding.lean · L47](formal/Unified/Padding.lean#L47) |
| <a id="proof-unified-chart-pad_density"></a>[`Unified.Chart.pad_density`](formal/Unified/Padding.lean#L58) | [Padding.lean · L58](formal/Unified/Padding.lean#L58) |
| <a id="proof-unified-chart-pad_read"></a>[`Unified.Chart.pad_read`](formal/Unified/Padding.lean#L72) | [Padding.lean · L72](formal/Unified/Padding.lean#L72) |
| <a id="proof-unified-chart-matrix_state"></a>[`Unified.Chart.matrix_state`](formal/Unified/Padding.lean#L89) | [Padding.lean · L89](formal/Unified/Padding.lean#L89) |
| <a id="proof-unified-chart-matrix_positive"></a>[`Unified.Chart.matrix_positive`](formal/Unified/Padding.lean#L94) | [Padding.lean · L94](formal/Unified/Padding.lean#L94) |
| <a id="proof-unified-chart-matrix_reads"></a>[`Unified.Chart.matrix_reads`](formal/Unified/Padding.lean#L100) | [Padding.lean · L100](formal/Unified/Padding.lean#L100) |
| <a id="proof-unified-chart-matrix_affine"></a>[`Unified.Chart.matrix_affine`](formal/Unified/Padding.lean#L110) | [Padding.lean · L110](formal/Unified/Padding.lean#L110) |
| <a id="proof-unified-chart-matrix_analytic"></a>[`Unified.Chart.matrix_analytic`](formal/Unified/Padding.lean#L125) | [Padding.lean · L125](formal/Unified/Padding.lean#L125) |

### [AnalyticPaths](formal/Unified/AnalyticPaths.lean)

正定解析周期历史的构造 · Positive definite analytic periodic histories

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-chart-trace_bound"></a>[`Unified.Chart.trace_bound`](formal/Unified/AnalyticPaths.lean#L15) | [AnalyticPaths.lean · L15](formal/Unified/AnalyticPaths.lean#L15) |
| <a id="proof-unified-chart-trace_smooth"></a>[`Unified.Chart.trace_smooth`](formal/Unified/AnalyticPaths.lean#L23) | [AnalyticPaths.lean · L23](formal/Unified/AnalyticPaths.lean#L23) |
| <a id="proof-unified-chart-trace_periodic"></a>[`Unified.Chart.trace_periodic`](formal/Unified/AnalyticPaths.lean#L27) | [AnalyticPaths.lean · L27](formal/Unified/AnalyticPaths.lean#L27) |
| <a id="proof-unified-chart-analytic_paths"></a>[`Unified.Chart.analytic_paths`](formal/Unified/AnalyticPaths.lean#L36) | [AnalyticPaths.lean · L36](formal/Unified/AnalyticPaths.lean#L36) |

### [Comparison](formal/Unified/Comparison.lean)

按谱重数比较快照与逐条等谱 · Snapshot comparison with multiplicities and isospectral histories

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-values"></a>[`Unified.values`](formal/Unified/Comparison.lean#L25) | [Comparison.lean · L25](formal/Unified/Comparison.lean#L25) |
| <a id="proof-unified-levels_prob"></a>[`Unified.levels_prob`](formal/Unified/Comparison.lean#L30) | [Comparison.lean · L30](formal/Unified/Comparison.lean#L30) |
| <a id="proof-unified-same_values"></a>[`Unified.same_values`](formal/Unified/Comparison.lean#L33) | [Comparison.lean · L33](formal/Unified/Comparison.lean#L33) |
| <a id="proof-unified-depolarize_one"></a>[`Unified.depolarize_one`](formal/Unified/Comparison.lean#L44) | [Comparison.lean · L44](formal/Unified/Comparison.lean#L44) |
| <a id="proof-unified-depolarize_mul"></a>[`Unified.depolarize_mul`](formal/Unified/Comparison.lean#L49) | [Comparison.lean · L49](formal/Unified/Comparison.lean#L49) |
| <a id="proof-unified-family_spectra"></a>[`Unified.family_spectra`](formal/Unified/Comparison.lean#L65) | [Comparison.lean · L65](formal/Unified/Comparison.lean#L65) |
| <a id="proof-unified-conserved_iff_pairs"></a>[`Unified.conserved_iff_pairs`](formal/Unified/Comparison.lean#L75) | [Comparison.lean · L75](formal/Unified/Comparison.lean#L75) |
| <a id="proof-unified-iso_conserves"></a>[`Unified.iso_conserves`](formal/Unified/Comparison.lean#L83) | [Comparison.lean · L83](formal/Unified/Comparison.lean#L83) |
| <a id="proof-unified-low_dimension"></a>[`Unified.low_dimension`](formal/Unified/Comparison.lean#L88) | [Comparison.lean · L88](formal/Unified/Comparison.lean#L88) |
| <a id="proof-unified-all_measures"></a>[`Unified.all_measures`](formal/Unified/Comparison.lean#L113) | [Comparison.lean · L113](formal/Unified/Comparison.lean#L113) |

### [Threshold](formal/Unified/Threshold.lean)

维数门槛与分开保留原假设的反例 · Dimension threshold and separate failures for the two original hypotheses

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-singleton_conserved"></a>[`Unified.singleton_conserved`](formal/Unified/Threshold.lean#L30) | [Threshold.lean · L30](formal/Unified/Threshold.lean#L30) |
| <a id="proof-unified-small_family"></a>[`Unified.small_family`](formal/Unified/Threshold.lean#L38) | [Threshold.lean · L38](formal/Unified/Threshold.lean#L38) |
| <a id="proof-unified-low_implication"></a>[`Unified.low_implication`](formal/Unified/Threshold.lean#L46) | [Threshold.lean · L46](formal/Unified/Threshold.lean#L46) |
| <a id="proof-unified-analytic_counter"></a>[`Unified.analytic_counter`](formal/Unified/Threshold.lean#L53) | [Threshold.lean · L53](formal/Unified/Threshold.lean#L53) |
| <a id="proof-unified-full_hypotheses"></a>[`Unified.full_hypotheses`](formal/Unified/Threshold.lean#L76) | [Threshold.lean · L76](formal/Unified/Threshold.lean#L76) |
| <a id="proof-unified-insert_constant"></a>[`Unified.insert_constant`](formal/Unified/Threshold.lean#L84) | [Threshold.lean · L84](formal/Unified/Threshold.lean#L84) |
| <a id="proof-unified-white_regular"></a>[`Unified.white_regular`](formal/Unified/Threshold.lean#L94) | [Threshold.lean · L94](formal/Unified/Threshold.lean#L94) |
| <a id="proof-unified-separate_failures"></a>[`Unified.separate_failures`](formal/Unified/Threshold.lean#L108) | [Threshold.lean · L108](formal/Unified/Threshold.lean#L108) |
| <a id="proof-unified-dimension_iff"></a>[`Unified.dimension_iff`](formal/Unified/Threshold.lean#L134) | [Threshold.lean · L134](formal/Unified/Threshold.lean#L134) |

### [Interpolation](formal/Unified/Interpolation.lean)

共同谱网格上的逐点插值 · Interpolation on a common grid of eigenvalues

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-cuts-exists_grid"></a>[`Unified.Cuts.exists_grid`](formal/Unified/Interpolation.lean#L22) | [Interpolation.lean · L22](formal/Unified/Interpolation.lean#L22) |
| <a id="proof-unified-cuts-chord"></a>[`Unified.Cuts.chord`](formal/Unified/Interpolation.lean#L62) | [Interpolation.lean · L62](formal/Unified/Interpolation.lean#L62) |
| <a id="proof-unified-cuts-prefix_line"></a>[`Unified.Cuts.prefix_line`](formal/Unified/Interpolation.lean#L66) | [Interpolation.lean · L66](formal/Unified/Interpolation.lean#L66) |
| <a id="proof-unified-cuts-interpolation"></a>[`Unified.Cuts.interpolation`](formal/Unified/Interpolation.lean#L78) | [Interpolation.lean · L78](formal/Unified/Interpolation.lean#L78) |
| <a id="proof-unified-cuts-interpolate_sum"></a>[`Unified.Cuts.interpolate_sum`](formal/Unified/Interpolation.lean#L105) | [Interpolation.lean · L105](formal/Unified/Interpolation.lean#L105) |
| <a id="proof-unified-cuts-difference"></a>[`Unified.Cuts.difference`](formal/Unified/Interpolation.lean#L120) | [Interpolation.lean · L120](formal/Unified/Interpolation.lean#L120) |

### [Balance](formal/Unified/Balance.lean)

两种正权重与等号判据 · Positive weights and equality by cancellation

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-cuts-log_bend"></a>[`Unified.Cuts.log_bend`](formal/Unified/Balance.lean#L13) | [Balance.lean · L13](formal/Unified/Balance.lean#L13) |
| <a id="proof-unified-cuts-gain_secant"></a>[`Unified.Cuts.gain_secant`](formal/Unified/Balance.lean#L20) | [Balance.lean · L20](formal/Unified/Balance.lean#L20) |
| <a id="proof-unified-cuts-gain_bend"></a>[`Unified.Cuts.gain_bend`](formal/Unified/Balance.lean#L31) | [Balance.lean · L31](formal/Unified/Balance.lean#L31) |
| <a id="proof-unified-cuts-cancel_iff"></a>[`Unified.Cuts.cancel_iff`](formal/Unified/Balance.lean#L50) | [Balance.lean · L50](formal/Unified/Balance.lean#L50) |
| <a id="proof-unified-cuts-unsigned"></a>[`Unified.Cuts.unsigned`](formal/Unified/Balance.lean#L60) | [Balance.lean · L60](formal/Unified/Balance.lean#L60) |
| <a id="proof-unified-cuts-common_grid"></a>[`Unified.Cuts.common_grid`](formal/Unified/Balance.lean#L74) | [Balance.lean · L74](formal/Unified/Balance.lean#L74) |
| <a id="proof-unified-cuts-deltas"></a>[`Unified.Cuts.deltas`](formal/Unified/Balance.lean#L77) | [Balance.lean · L77](formal/Unified/Balance.lean#L77) |
| <a id="proof-unified-cuts-balances"></a>[`Unified.Cuts.balances`](formal/Unified/Balance.lean#L88) | [Balance.lean · L88](formal/Unified/Balance.lean#L88) |
| <a id="proof-unified-cuts-all_cuts"></a>[`Unified.Cuts.all_cuts`](formal/Unified/Balance.lean#L96) | [Balance.lean · L96](formal/Unified/Balance.lean#L96) |
| <a id="proof-unified-cuts-ordered_test"></a>[`Unified.Cuts.ordered_test`](formal/Unified/Balance.lean#L114) | [Balance.lean · L114](formal/Unified/Balance.lean#L114) |

### [Sharp](formal/Unified/Sharp.lean)

三种量词与允许端点对的最大关系 · Three quantifiers and the largest allowed relation

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-cuts-translate"></a>[`Unified.Cuts.translate`](formal/Unified/Sharp.lean#L19) | [Sharp.lean · L19](formal/Unified/Sharp.lean#L19) |
| <a id="proof-unified-cuts-direction"></a>[`Unified.Cuts.direction`](formal/Unified/Sharp.lean#L25) | [Sharp.lean · L25](formal/Unified/Sharp.lean#L25) |
| <a id="proof-unified-cuts-family_witness"></a>[`Unified.Cuts.family_witness`](formal/Unified/Sharp.lean#L33) | [Sharp.lean · L33](formal/Unified/Sharp.lean#L33) |
| <a id="proof-unified-cuts-family_iff"></a>[`Unified.Cuts.family_iff`](formal/Unified/Sharp.lean#L45) | [Sharp.lean · L45](formal/Unified/Sharp.lean#L45) |
| <a id="proof-unified-cuts-family_both"></a>[`Unified.Cuts.family_both`](formal/Unified/Sharp.lean#L49) | [Sharp.lean · L49](formal/Unified/Sharp.lean#L49) |
| <a id="proof-unified-cuts-by_members"></a>[`Unified.Cuts.by_members`](formal/Unified/Sharp.lean#L56) | [Sharp.lean · L56](formal/Unified/Sharp.lean#L56) |
| <a id="proof-unified-cuts-every_subfamily"></a>[`Unified.Cuts.every_subfamily`](formal/Unified/Sharp.lean#L63) | [Sharp.lean · L63](formal/Unified/Sharp.lean#L63) |
| <a id="proof-unified-cuts-allowed_iff"></a>[`Unified.Cuts.allowed_iff`](formal/Unified/Sharp.lean#L77) | [Sharp.lean · L77](formal/Unified/Sharp.lean#L77) |
| <a id="proof-unified-cuts-allowed_refl"></a>[`Unified.Cuts.allowed_refl`](formal/Unified/Sharp.lean#L86) | [Sharp.lean · L86](formal/Unified/Sharp.lean#L86) |
| <a id="proof-unified-cuts-allowed_symm"></a>[`Unified.Cuts.allowed_symm`](formal/Unified/Sharp.lean#L89) | [Sharp.lean · L89](formal/Unified/Sharp.lean#L89) |
| <a id="proof-unified-cuts-jump_valid"></a>[`Unified.Cuts.jump_valid`](formal/Unified/Sharp.lean#L95) | [Sharp.lean · L95](formal/Unified/Sharp.lean#L95) |
| <a id="proof-unified-cuts-jump_cases"></a>[`Unified.Cuts.jump_cases`](formal/Unified/Sharp.lean#L103) | [Sharp.lean · L103](formal/Unified/Sharp.lean#L103) |
| <a id="proof-unified-cuts-jump_rel"></a>[`Unified.Cuts.jump_rel`](formal/Unified/Sharp.lean#L111) | [Sharp.lean · L111](formal/Unified/Sharp.lean#L111) |
| <a id="proof-unified-cuts-jump_read"></a>[`Unified.Cuts.jump_read`](formal/Unified/Sharp.lean#L123) | [Sharp.lean · L123](formal/Unified/Sharp.lean#L123) |
| <a id="proof-unified-cuts-largest"></a>[`Unified.Cuts.largest`](formal/Unified/Sharp.lean#L134) | [Sharp.lean · L134](formal/Unified/Sharp.lean#L134) |

### [Connections](formal/Unified/Connections.lean)

跨历史的等值链与有限比较 · Chains across histories and finite comparisons

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-linked_value"></a>[`Unified.linked_value`](formal/Unified/Connections.lean#L18) | [Connections.lean · L18](formal/Unified/Connections.lean#L18) |
| <a id="proof-unified-connected_tests"></a>[`Unified.connected_tests`](formal/Unified/Connections.lean#L39) | [Connections.lean · L39](formal/Unified/Connections.lean#L39) |
| <a id="proof-unified-spectral_sum"></a>[`Unified.spectral_sum`](formal/Unified/Connections.lean#L63) | [Connections.lean · L63](formal/Unified/Connections.lean#L63) |
| <a id="proof-unified-scaled_cut"></a>[`Unified.scaled_cut`](formal/Unified/Connections.lean#L79) | [Connections.lean · L79](formal/Unified/Connections.lean#L79) |
| <a id="proof-unified-dominates_reflect"></a>[`Unified.dominates_reflect`](formal/Unified/Connections.lean#L88) | [Connections.lean · L88](formal/Unified/Connections.lean#L88) |

### [Adaptive](formal/Unified/Adaptive.lean)

逐次收缩与条件式检验 · Successive contractions and conditional tests

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-descending"></a>[`Unified.descending`](formal/Unified/Adaptive.lean#L26) | [Adaptive.lean · L26](formal/Unified/Adaptive.lean#L26) |
| <a id="proof-unified-adaptive_complete"></a>[`Unified.adaptive_complete`](formal/Unified/Adaptive.lean#L61) | [Adaptive.lean · L61](formal/Unified/Adaptive.lean#L61) |
| <a id="proof-unified-one_step_adaptive"></a>[`Unified.one_step_adaptive`](formal/Unified/Adaptive.lean#L74) | [Adaptive.lean · L74](formal/Unified/Adaptive.lean#L74) |
| <a id="proof-unified-one_step_iff"></a>[`Unified.one_step_iff`](formal/Unified/Adaptive.lean#L82) | [Adaptive.lean · L82](formal/Unified/Adaptive.lean#L82) |
| <a id="proof-unified-original_implies"></a>[`Unified.original_implies`](formal/Unified/Adaptive.lean#L92) | [Adaptive.lean · L92](formal/Unified/Adaptive.lean#L92) |
| <a id="proof-unified-stationary_iff"></a>[`Unified.stationary_iff`](formal/Unified/Adaptive.lean#L102) | [Adaptive.lean · L102](formal/Unified/Adaptive.lean#L102) |

### [LogEdge](formal/Unified/LogEdge.lean)

对数奇点的解析障碍 · An uncancelled logarithmic singularity

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-settings-log_obstruction"></a>[`Unified.Settings.log_obstruction`](formal/Unified/LogEdge.lean#L10) | [LogEdge.lean · L10](formal/Unified/LogEdge.lean#L10) |

### [Evaluation](formal/Unified/Evaluation.lean)

按行选择非奇异取值矩阵 · Row-by-row choice of a nonsingular evaluation matrix

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-settings-coords"></a>[`Unified.Settings.coords`](formal/Unified/Evaluation.lean#L23) | [Evaluation.lean · L23](formal/Unified/Evaluation.lean#L23) |
| <a id="proof-unified-settings-replace_row"></a>[`Unified.Settings.replace_row`](formal/Unified/Evaluation.lean#L31) | [Evaluation.lean · L31](formal/Unified/Evaluation.lean#L31) |
| <a id="proof-unified-settings-initial_matrix"></a>[`Unified.Settings.initial_matrix`](formal/Unified/Evaluation.lean#L49) | [Evaluation.lean · L49](formal/Unified/Evaluation.lean#L49) |
| <a id="proof-unified-settings-small_nodes"></a>[`Unified.Settings.small_nodes`](formal/Unified/Evaluation.lean#L71) | [Evaluation.lean · L71](formal/Unified/Evaluation.lean#L71) |
| <a id="proof-unified-settings-det_analytic"></a>[`Unified.Settings.det_analytic`](formal/Unified/Evaluation.lean#L100) | [Evaluation.lean · L100](formal/Unified/Evaluation.lean#L100) |

### [Normalize](formal/Unified/Normalize.lean)

归一化与迹一超平面 · Normalization on the trace-one hyperplane

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-settings-sum_update"></a>[`Unified.Settings.sum_update`](formal/Unified/Normalize.lean#L11) | [Normalize.lean · L11](formal/Unified/Normalize.lean#L11) |
| <a id="proof-unified-settings-analytic_update"></a>[`Unified.Settings.analytic_update`](formal/Unified/Normalize.lean#L18) | [Normalize.lean · L18](formal/Unified/Normalize.lean#L18) |
| <a id="proof-unified-settings-eval_update"></a>[`Unified.Settings.eval_update`](formal/Unified/Normalize.lean#L32) | [Normalize.lean · L32](formal/Unified/Normalize.lean#L32) |
| <a id="proof-unified-settings-log_continuation"></a>[`Unified.Settings.log_continuation`](formal/Unified/Normalize.lean#L43) | [Normalize.lean · L43](formal/Unified/Normalize.lean#L43) |
| <a id="proof-unified-settings-probability_nodes"></a>[`Unified.Settings.probability_nodes`](formal/Unified/Normalize.lean#L66) | [Normalize.lean · L66](formal/Unified/Normalize.lean#L66) |

### [Poles](formal/Unified/Poles.lean)

不同极点与阶数对应的线性无关性 · Independence of shifted inverse powers of distinct pole and order

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-settings-inverse_powers"></a>[`Unified.Settings.inverse_powers`](formal/Unified/Poles.lean#L11) | [Poles.lean · L11](formal/Unified/Poles.lean#L11) |

### [Sensors](formal/Unified/Sensors.lean)

两类读数、导数和分母消去 · Both scalar sums, their derivatives and clearing denominators

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-settings-tangent_analytic"></a>[`Unified.Settings.tangent_analytic`](formal/Unified/Sensors.lean#L43) | [Sensors.lean · L43](formal/Unified/Sensors.lean#L43) |
| <a id="proof-unified-settings-responses_analytic"></a>[`Unified.Settings.responses_analytic`](formal/Unified/Sensors.lean#L50) | [Sensors.lean · L50](formal/Unified/Sensors.lean#L50) |
| <a id="proof-unified-settings-vector_analytic"></a>[`Unified.Settings.vector_analytic`](formal/Unified/Sensors.lean#L62) | [Sensors.lean · L62](formal/Unified/Sensors.lean#L62) |
| <a id="proof-unified-settings-derivative"></a>[`Unified.Settings.derivative`](formal/Unified/Sensors.lean#L72) | [Sensors.lean · L72](formal/Unified/Sensors.lean#L72) |
| <a id="proof-unified-settings-curvature"></a>[`Unified.Settings.curvature`](formal/Unified/Sensors.lean#L86) | [Sensors.lean · L86](formal/Unified/Sensors.lean#L86) |
| <a id="proof-unified-settings-separating"></a>[`Unified.Settings.separating`](formal/Unified/Sensors.lean#L104) | [Sensors.lean · L104](formal/Unified/Sensors.lean#L104) |
| <a id="proof-unified-settings-clearing_analytic"></a>[`Unified.Settings.clearing_analytic`](formal/Unified/Sensors.lean#L141) | [Sensors.lean · L141](formal/Unified/Sensors.lean#L141) |
| <a id="proof-unified-settings-clearing_positive"></a>[`Unified.Settings.clearing_positive`](formal/Unified/Sensors.lean#L145) | [Sensors.lean · L145](formal/Unified/Sensors.lean#L145) |
| <a id="proof-unified-settings-boundary_analytic"></a>[`Unified.Settings.boundary_analytic`](formal/Unified/Sensors.lean#L148) | [Sensors.lean · L148](formal/Unified/Sensors.lean#L148) |
| <a id="proof-unified-settings-singular_split"></a>[`Unified.Settings.singular_split`](formal/Unified/Sensors.lean#L164) | [Sensors.lean · L164](formal/Unified/Sensors.lean#L164) |
| <a id="proof-unified-settings-nonsingular_nodes"></a>[`Unified.Settings.nonsingular_nodes`](formal/Unified/Sensors.lean#L178) | [Sensors.lean · L178](formal/Unified/Sensors.lean#L178) |

### [Control](formal/Unified/Control.lean)

含迹坐标的局部解析逆 · Local analytic inverse including the trace coordinate

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-settings-record_regular"></a>[`Unified.Settings.record_regular`](formal/Unified/Control.lean#L19) | [Control.lean · L19](formal/Unified/Control.lean#L19) |
| <a id="proof-unified-settings-record_derivative"></a>[`Unified.Settings.record_derivative`](formal/Unified/Control.lean#L28) | [Control.lean · L28](formal/Unified/Control.lean#L28) |
| <a id="proof-unified-settings-local_control"></a>[`Unified.Settings.local_control`](formal/Unified/Control.lean#L48) | [Control.lean · L48](formal/Unified/Control.lean#L48) |
| <a id="proof-unified-settings-prescribe"></a>[`Unified.Settings.prescribe`](formal/Unified/Control.lean#L74) | [Control.lean · L74](formal/Unified/Control.lean#L74) |

### [Labels](formal/Unified/Labels.lean)

物理读数的等值检验 · Equivalence of physical and shifted scalar equalities

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-settings-half"></a>[`Unified.Settings.half`](formal/Unified/Labels.lean#L16) | [Labels.lean · L16](formal/Unified/Labels.lean#L16) |
| <a id="proof-unified-settings-shift_nonneg"></a>[`Unified.Settings.shift_nonneg`](formal/Unified/Labels.lean#L19) | [Labels.lean · L19](formal/Unified/Labels.lean#L19) |
| <a id="proof-unified-settings-shift_decreases"></a>[`Unified.Settings.shift_decreases`](formal/Unified/Labels.lean#L22) | [Labels.lean · L22](formal/Unified/Labels.lean#L22) |
| <a id="proof-unified-settings-offset_inj"></a>[`Unified.Settings.offset_inj`](formal/Unified/Labels.lean#L27) | [Labels.lean · L27](formal/Unified/Labels.lean#L27) |
| <a id="proof-unified-settings-dilute_mass"></a>[`Unified.Settings.dilute_mass`](formal/Unified/Labels.lean#L45) | [Labels.lean · L45](formal/Unified/Labels.lean#L45) |
| <a id="proof-unified-settings-log_sample"></a>[`Unified.Settings.log_sample`](formal/Unified/Labels.lean#L53) | [Labels.lean · L53](formal/Unified/Labels.lean#L53) |
| <a id="proof-unified-settings-sample_iff"></a>[`Unified.Settings.sample_iff`](formal/Unified/Labels.lean#L73) | [Labels.lean · L73](formal/Unified/Labels.lean#L73) |

### [Encode](formal/Unified/Encode.lean)

指定最小对数偏移与清单索引 · Least logarithmic shift and indexing of a measurement list

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-settings-first_exists"></a>[`Unified.Settings.first_exists`](formal/Unified/Encode.lean#L15) | [Encode.lean · L15](formal/Unified/Encode.lean#L15) |
| <a id="proof-unified-settings-axis_ne"></a>[`Unified.Settings.axis_ne`](formal/Unified/Encode.lean#L25) | [Encode.lean · L25](formal/Unified/Encode.lean#L25) |
| <a id="proof-unified-settings-axis_inj"></a>[`Unified.Settings.axis_inj`](formal/Unified/Encode.lean#L29) | [Encode.lean · L29](formal/Unified/Encode.lean#L29) |
| <a id="proof-unified-settings-make_plan"></a>[`Unified.Settings.make_plan`](formal/Unified/Encode.lean#L40) | [Encode.lean · L40](formal/Unified/Encode.lean#L40) |

### [Selective](formal/Unified/Selective.lean)

保持其余读数的精确谱曲线 · An exact probability curve varying one reading

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-settings-extend_list"></a>[`Unified.Settings.extend_list`](formal/Unified/Selective.lean#L12) | [Selective.lean · L12](formal/Unified/Selective.lean#L12) |
| <a id="proof-unified-settings-selective"></a>[`Unified.Settings.selective`](formal/Unified/Selective.lean#L33) | [Selective.lean · L33](formal/Unified/Selective.lean#L33) |

### [Realize](formal/Unified/Realize.lean)

对角密度矩阵的实现 · Realization by diagonal density matrices

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-settings-diag_state"></a>[`Unified.Settings.diag_state`](formal/Unified/Realize.lean#L34) | [Realize.lean · L34](formal/Unified/Realize.lean#L34) |
| <a id="proof-unified-settings-diag_sample"></a>[`Unified.Settings.diag_sample`](formal/Unified/Realize.lean#L39) | [Realize.lean · L39](formal/Unified/Realize.lean#L39) |
| <a id="proof-unified-settings-diag_regular"></a>[`Unified.Settings.diag_regular`](formal/Unified/Realize.lean#L58) | [Realize.lean · L58](formal/Unified/Realize.lean#L58) |
| <a id="proof-unified-settings-fixed_iff"></a>[`Unified.Settings.fixed_iff`](formal/Unified/Realize.lean#L67) | [Realize.lean · L67](formal/Unified/Realize.lean#L67) |
| <a id="proof-unified-settings-selective_matrix"></a>[`Unified.Settings.selective_matrix`](formal/Unified/Realize.lean#L75) | [Realize.lean · L75](formal/Unified/Realize.lean#L75) |

### [LowerBound](formal/Unified/LowerBound.lean)

两个方向所需设置数的下界 · Lower bounds for both directions

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-settings-fixed_one"></a>[`Unified.Settings.fixed_one`](formal/Unified/LowerBound.lean#L12) | [LowerBound.lean · L12](formal/Unified/LowerBound.lean#L12) |
| <a id="proof-unified-settings-few_nonempty"></a>[`Unified.Settings.few_nonempty`](formal/Unified/LowerBound.lean#L18) | [LowerBound.lean · L18](formal/Unified/LowerBound.lean#L18) |
| <a id="proof-unified-settings-few_settings"></a>[`Unified.Settings.few_settings`](formal/Unified/LowerBound.lean#L47) | [LowerBound.lean · L47](formal/Unified/LowerBound.lean#L47) |

### [Cost](formal/Unified/Cost.lean)

同类预选清单的最优数目 · Optimal size of a fixed list of one modality

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-settings-batch_iff"></a>[`Unified.Settings.batch_iff`](formal/Unified/Cost.lean#L15) | [Cost.lean · L15](formal/Unified/Cost.lean#L15) |
| <a id="proof-unified-settings-iso_batch"></a>[`Unified.Settings.iso_batch`](formal/Unified/Cost.lean#L24) | [Cost.lean · L24](formal/Unified/Cost.lean#L24) |
| <a id="proof-unified-settings-enough"></a>[`Unified.Settings.enough`](formal/Unified/Cost.lean#L46) | [Cost.lean · L46](formal/Unified/Cost.lean#L46) |
| <a id="proof-unified-settings-fixed_cost"></a>[`Unified.Settings.fixed_cost`](formal/Unified/Cost.lean#L65) | [Cost.lean · L65](formal/Unified/Cost.lean#L65) |

### [Both](formal/Unified/Both.lean)

两种读数同时守恒的高维反例 · Joint conservation without isospectrality from dimension four

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-settings-both_without_iso"></a>[`Unified.Settings.both_without_iso`](formal/Unified/Both.lean#L12) | [Both.lean · L12](formal/Unified/Both.lean#L12) |

### [Continuity](formal/Unified/Continuity.lean)

由幂和及紧性证明谱和连续 · Continuity of spectral sums via power sums and compactness

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-limits-compact_snapshots"></a>[`Unified.Limits.compact_snapshots`](formal/Unified/Continuity.lean#L13) | [Continuity.lean · L13](formal/Unified/Continuity.lean#L13) |
| <a id="proof-unified-limits-spectral_cube"></a>[`Unified.Limits.spectral_cube`](formal/Unified/Continuity.lean#L21) | [Continuity.lean · L21](formal/Unified/Continuity.lean#L21) |
| <a id="proof-unified-limits-closed_moments"></a>[`Unified.Limits.closed_moments`](formal/Unified/Continuity.lean#L26) | [Continuity.lean · L26](formal/Unified/Continuity.lean#L26) |
| <a id="proof-unified-limits-continuous_reading"></a>[`Unified.Limits.continuous_reading`](formal/Unified/Continuity.lean#L37) | [Continuity.lean · L37](formal/Unified/Continuity.lean#L37) |
| <a id="proof-unified-limits-level_continuous"></a>[`Unified.Limits.level_continuous`](formal/Unified/Continuity.lean#L60) | [Continuity.lean · L60](formal/Unified/Continuity.lean#L60) |

### [NearWhite](formal/Unified/NearWhite.lean)

在任意两个时刻逼近最大混合态 · Joint approximation of the maximally mixed state at any two times

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-limits-visits_near"></a>[`Unified.Limits.visits_near`](formal/Unified/NearWhite.lean#L26) | [NearWhite.lean · L26](formal/Unified/NearWhite.lean#L26) |
| <a id="proof-unified-limits-level_at_white"></a>[`Unified.Limits.level_at_white`](formal/Unified/NearWhite.lean#L28) | [NearWhite.lean · L28](formal/Unified/NearWhite.lean#L28) |
| <a id="proof-unified-limits-pair_equal"></a>[`Unified.Limits.pair_equal`](formal/Unified/NearWhite.lean#L38) | [NearWhite.lean · L38](formal/Unified/NearWhite.lean#L38) |
| <a id="proof-unified-limits-simultaneous"></a>[`Unified.Limits.simultaneous`](formal/Unified/NearWhite.lean#L47) | [NearWhite.lean · L47](formal/Unified/NearWhite.lean#L47) |

### [LimitingPairs](formal/Unified/LimitingPairs.lean)

闭包中的端点比较与辅助跳变 · Comparisons of limiting pairs via auxiliary jumps

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-limits-jumps_adaptive"></a>[`Unified.Limits.jumps_adaptive`](formal/Unified/LimitingPairs.lean#L20) | [LimitingPairs.lean · L20](formal/Unified/LimitingPairs.lean#L20) |
| <a id="proof-unified-limits-jumps_iso"></a>[`Unified.Limits.jumps_iso`](formal/Unified/LimitingPairs.lean#L33) | [LimitingPairs.lean · L33](formal/Unified/LimitingPairs.lean#L33) |
| <a id="proof-unified-limits-closure_equivalence"></a>[`Unified.Limits.closure_equivalence`](formal/Unified/LimitingPairs.lean#L51) | [LimitingPairs.lean · L51](formal/Unified/LimitingPairs.lean#L51) |
| <a id="proof-unified-limits-near_equivalence"></a>[`Unified.Limits.near_equivalence`](formal/Unified/LimitingPairs.lean#L64) | [LimitingPairs.lean · L64](formal/Unified/LimitingPairs.lean#L64) |

### [Approximate](formal/Unified/Approximate.lean)

两时刻混合与极限访问的充分性 · Two-time mixing with limiting visits

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-limits-join_continuous"></a>[`Unified.Limits.join_continuous`](formal/Unified/Approximate.lean#L23) | [Approximate.lean · L23](formal/Unified/Approximate.lean#L23) |
| <a id="proof-unified-limits-convex_implies"></a>[`Unified.Limits.convex_implies`](formal/Unified/Approximate.lean#L29) | [Approximate.lean · L29](formal/Unified/Approximate.lean#L29) |
| <a id="proof-unified-limits-local_suffices"></a>[`Unified.Limits.local_suffices`](formal/Unified/Approximate.lean#L39) | [Approximate.lean · L39](formal/Unified/Approximate.lean#L39) |
| <a id="proof-unified-limits-approximate"></a>[`Unified.Limits.approximate`](formal/Unified/Approximate.lean#L50) | [Approximate.lean · L50](formal/Unified/Approximate.lean#L50) |

### [Rays](formal/Unified/Rays.lean)

无理比例的稠密性与固定收缩失败 · Dense irrational fractions and failure of uniform contraction

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-rays-interior"></a>[`Unified.Rays.interior`](formal/Unified/Rays.lean#L17) | [Rays.lean · L17](formal/Unified/Rays.lean#L17) |
| <a id="proof-unified-rays-dense"></a>[`Unified.Rays.dense`](formal/Unified/Rays.lean#L22) | [Rays.lean · L22](formal/Unified/Rays.lean#L22) |
| <a id="proof-unified-rays-forbidden"></a>[`Unified.Rays.forbidden`](formal/Unified/Rays.lean#L39) | [Rays.lean · L39](formal/Unified/Rays.lean#L39) |
| <a id="proof-unified-rays-contains"></a>[`Unified.Rays.contains`](formal/Unified/Rays.lean#L58) | [Rays.lean · L58](formal/Unified/Rays.lean#L58) |
| <a id="proof-unified-rays-blend_inj"></a>[`Unified.Rays.blend_inj`](formal/Unified/Rays.lean#L63) | [Rays.lean · L63](formal/Unified/Rays.lean#L63) |
| <a id="proof-unified-rays-no_step"></a>[`Unified.Rays.no_step`](formal/Unified/Rays.lean#L72) | [Rays.lean · L72](formal/Unified/Rays.lean#L72) |

### [DenseFamily](formal/Unified/DenseFamily.lean)

反例族的非凸性、不可达性与逼近 · Nonconvexity, unattained reference and approximation

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-rays-not_convex"></a>[`Unified.Rays.not_convex`](formal/Unified/DenseFamily.lean#L14) | [DenseFamily.lean · L14](formal/Unified/DenseFamily.lean#L14) |
| <a id="proof-unified-rays-avoids"></a>[`Unified.Rays.avoids`](formal/Unified/DenseFamily.lean#L36) | [DenseFamily.lean · L36](formal/Unified/DenseFamily.lean#L36) |
| <a id="proof-unified-rays-endpoint_continuous"></a>[`Unified.Rays.endpoint_continuous`](formal/Unified/DenseFamily.lean#L48) | [DenseFamily.lean · L48](formal/Unified/DenseFamily.lean#L48) |
| <a id="proof-unified-rays-ray_limit"></a>[`Unified.Rays.ray_limit`](formal/Unified/DenseFamily.lean#L53) | [DenseFamily.lean · L53](formal/Unified/DenseFamily.lean#L53) |
| <a id="proof-unified-rays-near"></a>[`Unified.Rays.near`](formal/Unified/DenseFamily.lean#L60) | [DenseFamily.lean · L60](formal/Unified/DenseFamily.lean#L60) |
| <a id="proof-unified-rays-two_time"></a>[`Unified.Rays.two_time`](formal/Unified/DenseFamily.lean#L68) | [DenseFamily.lean · L68](formal/Unified/DenseFamily.lean#L68) |

### [Rotation](formal/Unified/Rotation.lean)

非恒定三维旋转态的谱与正性 · Spectrum and positivity of a nonconstant three-level rotation

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-rays-rotation_unitary"></a>[`Unified.Rays.rotation_unitary`](formal/Unified/Rotation.lean#L18) | [Rotation.lean · L18](formal/Unified/Rotation.lean#L18) |
| <a id="proof-unified-rays-rotation_spectrum"></a>[`Unified.Rays.rotation_spectrum`](formal/Unified/Rotation.lean#L25) | [Rotation.lean · L25](formal/Unified/Rotation.lean#L25) |
| <a id="proof-unified-rays-rotation_regular"></a>[`Unified.Rays.rotation_regular`](formal/Unified/Rotation.lean#L31) | [Rotation.lean · L31](formal/Unified/Rotation.lean#L31) |
| <a id="proof-unified-rays-rotation_gain"></a>[`Unified.Rays.rotation_gain`](formal/Unified/Rotation.lean#L54) | [Rotation.lean · L54](formal/Unified/Rotation.lean#L54) |
| <a id="proof-unified-rays-nonwhite"></a>[`Unified.Rays.nonwhite`](formal/Unified/Rotation.lean#L58) | [Rotation.lean · L58](formal/Unified/Rotation.lean#L58) |
| <a id="proof-unified-rays-changes"></a>[`Unified.Rays.changes`](formal/Unified/Rotation.lean#L65) | [Rotation.lean · L65](formal/Unified/Rotation.lean#L65) |

### [StrictExample](formal/Unified/StrictExample.lean)

新制备条件严格较弱的实例 · A strict weakening with analytic histories

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-rays-rays_regular"></a>[`Unified.Rays.rays_regular`](formal/Unified/StrictExample.lean#L11) | [StrictExample.lean · L11](formal/Unified/StrictExample.lean#L11) |
| <a id="proof-unified-rays-rays_conserve"></a>[`Unified.Rays.rays_conserve`](formal/Unified/StrictExample.lean#L21) | [StrictExample.lean · L21](formal/Unified/StrictExample.lean#L21) |
| <a id="proof-unified-rays-strict_example"></a>[`Unified.Rays.strict_example`](formal/Unified/StrictExample.lean#L30) | [StrictExample.lean · L30](formal/Unified/StrictExample.lean#L30) |

### [Exceptions](formal/Unified/Exceptions.lean)

例外比例的精确界与几乎处处判据 · Sharp exceptional sets and almost-everywhere tests

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-settings-exceptional"></a>[`Unified.Settings.exceptional`](formal/Unified/Exceptions.lean#L16) | [Exceptions.lean · L16](formal/Unified/Exceptions.lean#L16) |
| <a id="proof-unified-settings-prescribed_exceptions"></a>[`Unified.Settings.prescribed_exceptions`](formal/Unified/Exceptions.lean#L31) | [Exceptions.lean · L31](formal/Unified/Exceptions.lean#L31) |
| <a id="proof-unified-settings-almost_every"></a>[`Unified.Settings.almost_every`](formal/Unified/Exceptions.lean#L57) | [Exceptions.lean · L57](formal/Unified/Exceptions.lean#L57) |
| <a id="proof-unified-settings-countable_tests"></a>[`Unified.Settings.countable_tests`](formal/Unified/Exceptions.lean#L77) | [Exceptions.lean · L77](formal/Unified/Exceptions.lean#L77) |

### [LogGap](formal/Unified/LogGap.lean)

对数的严格凹性和商函数引理 · Strict log concavity and a quotient lemma

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-hybrid-log_gap"></a>[`Unified.Hybrid.log_gap`](formal/Unified/LogGap.lean#L10) | [LogGap.lean · L10](formal/Unified/LogGap.lean#L10) |
| <a id="proof-unified-hybrid-quotient_rigidity"></a>[`Unified.Hybrid.quotient_rigidity`](formal/Unified/LogGap.lean#L37) | [LogGap.lean · L37](formal/Unified/LogGap.lean#L37) |

### [Profile](formal/Unified/Profile.lean)

混合行列式与熵导数恒等式 · Diluted determinants and the entropy derivative identity

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-hybrid-product_pos"></a>[`Unified.Hybrid.product_pos`](formal/Unified/Profile.lean#L15) | [Profile.lean · L15](formal/Unified/Profile.lean#L15) |
| <a id="proof-unified-hybrid-product_eval"></a>[`Unified.Hybrid.product_eval`](formal/Unified/Profile.lean#L19) | [Profile.lean · L19](formal/Unified/Profile.lean#L19) |
| <a id="proof-unified-hybrid-product_unique"></a>[`Unified.Hybrid.product_unique`](formal/Unified/Profile.lean#L30) | [Profile.lean · L30](formal/Unified/Profile.lean#L30) |
| <a id="proof-unified-hybrid-entropy_product"></a>[`Unified.Hybrid.entropy_product`](formal/Unified/Profile.lean#L41) | [Profile.lean · L41](formal/Unified/Profile.lean#L41) |

### [StrictPolynomial](formal/Unified/StrictPolynomial.lean)

多项式凸组合下熵等号的刚性 · Rigidity of entropy equality on a polynomial segment

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-hybrid-strict_polynomial"></a>[`Unified.Hybrid.strict_polynomial`](formal/Unified/StrictPolynomial.lean#L12) | [StrictPolynomial.lean · L12](formal/Unified/StrictPolynomial.lean#L12) |

### [Between](formal/Unified/Between.lean)

严格介于两值间的读数与重构 · Intermediate readings in the linear reconstruction system

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-hybrid-barycenter"></a>[`Unified.Hybrid.barycenter`](formal/Unified/Between.lean#L10) | [Between.lean · L10](formal/Unified/Between.lean#L10) |
| <a id="proof-unified-hybrid-observed_increases"></a>[`Unified.Hybrid.observed_increases`](formal/Unified/Between.lean#L23) | [Between.lean · L23](formal/Unified/Between.lean#L23) |
| <a id="proof-unified-hybrid-polynomial_between"></a>[`Unified.Hybrid.polynomial_between`](formal/Unified/Between.lean#L34) | [Between.lean · L34](formal/Unified/Between.lean#L34) |
| <a id="proof-unified-hybrid-no_middle"></a>[`Unified.Hybrid.no_middle`](formal/Unified/Between.lean#L70) | [Between.lean · L70](formal/Unified/Between.lean#L70) |

### [TwoSpectra](formal/Unified/TwoSpectra.lean)

至多两种谱与连通参数域 · At most two spectra and connected parameter spaces

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-hybrid-separates"></a>[`Unified.Hybrid.separates`](formal/Unified/TwoSpectra.lean#L23) | [TwoSpectra.lean · L23](formal/Unified/TwoSpectra.lean#L23) |
| <a id="proof-unified-hybrid-not_between"></a>[`Unified.Hybrid.not_between`](formal/Unified/TwoSpectra.lean#L40) | [TwoSpectra.lean · L40](formal/Unified/TwoSpectra.lean#L40) |
| <a id="proof-unified-hybrid-at_most_two"></a>[`Unified.Hybrid.at_most_two`](formal/Unified/TwoSpectra.lean#L46) | [TwoSpectra.lean · L46](formal/Unified/TwoSpectra.lean#L46) |
| <a id="proof-unified-hybrid-gain_continuous"></a>[`Unified.Hybrid.gain_continuous`](formal/Unified/TwoSpectra.lean#L65) | [TwoSpectra.lean · L65](formal/Unified/TwoSpectra.lean#L65) |
| <a id="proof-unified-hybrid-connected"></a>[`Unified.Hybrid.connected`](formal/Unified/TwoSpectra.lean#L77) | [TwoSpectra.lean · L77](formal/Unified/TwoSpectra.lean#L77) |

### [HybridLaw](formal/Unified/HybridLaw.lean)

混合读数在矩阵上的实现 · Hybrid tests on actual matrix histories

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-hybrid-matrix_data"></a>[`Unified.Hybrid.matrix_data`](formal/Unified/HybridLaw.lean#L15) | [HybridLaw.lean · L15](formal/Unified/HybridLaw.lean#L15) |
| <a id="proof-unified-hybrid-hybrid_suffices"></a>[`Unified.Hybrid.hybrid_suffices`](formal/Unified/HybridLaw.lean#L41) | [HybridLaw.lean · L41](formal/Unified/HybridLaw.lean#L41) |
| <a id="proof-unified-hybrid-three_continuous"></a>[`Unified.Hybrid.three_continuous`](formal/Unified/HybridLaw.lean#L51) | [HybridLaw.lean · L51](formal/Unified/HybridLaw.lean#L51) |

### [HybridCost](formal/Unified/HybridCost.lean)

一个熵设置与若干预测设置的最优数目 · Optimality with one entropy setting and several prediction fractions

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-hybrid-hybrid_lower"></a>[`Unified.Hybrid.hybrid_lower`](formal/Unified/HybridCost.lean#L13) | [HybridCost.lean · L13](formal/Unified/HybridCost.lean#L13) |
| <a id="proof-unified-hybrid-hybrid_cost"></a>[`Unified.Hybrid.hybrid_cost`](formal/Unified/HybridCost.lean#L48) | [HybridCost.lean · L48](formal/Unified/HybridCost.lean#L48) |

### [Arc](formal/Unified/Arc.lean)

恒定增益的三维谱弧 · A three-point spectral arc of constant gain

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-doublet-bounds"></a>[`Unified.Doublet.bounds`](formal/Unified/Arc.lean#L17) | [Arc.lean · L17](formal/Unified/Arc.lean#L17) |
| <a id="proof-unified-doublet-least"></a>[`Unified.Doublet.least`](formal/Unified/Arc.lean#L29) | [Arc.lean · L29](formal/Unified/Arc.lean#L29) |
| <a id="proof-unified-doublet-valid"></a>[`Unified.Doublet.valid`](formal/Unified/Arc.lean#L35) | [Arc.lean · L35](formal/Unified/Arc.lean#L35) |
| <a id="proof-unified-doublet-symmetric"></a>[`Unified.Doublet.symmetric`](formal/Unified/Arc.lean#L40) | [Arc.lean · L40](formal/Unified/Arc.lean#L40) |
| <a id="proof-unified-doublet-inverse_sum"></a>[`Unified.Doublet.inverse_sum`](formal/Unified/Arc.lean#L48) | [Arc.lean · L48](formal/Unified/Arc.lean#L48) |
| <a id="proof-unified-doublet-constant_gain"></a>[`Unified.Doublet.constant_gain`](formal/Unified/Arc.lean#L59) | [Arc.lean · L59](formal/Unified/Arc.lean#L59) |
| <a id="proof-unified-doublet-left"></a>[`Unified.Doublet.left`](formal/Unified/Arc.lean#L67) | [Arc.lean · L67](formal/Unified/Arc.lean#L67) |
| <a id="proof-unified-doublet-right"></a>[`Unified.Doublet.right`](formal/Unified/Arc.lean#L71) | [Arc.lean · L71](formal/Unified/Arc.lean#L71) |

### [Dip](formal/Unified/Dip.lean)

熵亏损的严格下降与介值点 · A strict decrease and two occurrences of an entropy value

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-doublet-middle"></a>[`Unified.Doublet.middle`](formal/Unified/Dip.lean#L13) | [Dip.lean · L13](formal/Unified/Dip.lean#L13) |
| <a id="proof-unified-doublet-log_small"></a>[`Unified.Doublet.log_small`](formal/Unified/Dip.lean#L15) | [Dip.lean · L15](formal/Unified/Dip.lean#L15) |
| <a id="proof-unified-doublet-scaled"></a>[`Unified.Doublet.scaled`](formal/Unified/Dip.lean#L22) | [Dip.lean · L22](formal/Unified/Dip.lean#L22) |
| <a id="proof-unified-doublet-falls"></a>[`Unified.Doublet.falls`](formal/Unified/Dip.lean#L28) | [Dip.lean · L28](formal/Unified/Dip.lean#L28) |
| <a id="proof-unified-doublet-entropy_continuous"></a>[`Unified.Doublet.entropy_continuous`](formal/Unified/Dip.lean#L51) | [Dip.lean · L51](formal/Unified/Dip.lean#L51) |
| <a id="proof-unified-doublet-two_hits"></a>[`Unified.Doublet.two_hits`](formal/Unified/Dip.lean#L59) | [Dip.lean · L59](formal/Unified/Dip.lean#L59) |

### [Joint](formal/Unified/Joint.lean)

三维跳变与连续历史的联合维数界 · A three-dimensional jump and the sharp joint threshold

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-doublet-distinct"></a>[`Unified.Doublet.distinct`](formal/Unified/Joint.lean#L16) | [Joint.lean · L16](formal/Unified/Joint.lean#L16) |
| <a id="proof-unified-doublet-point_positive"></a>[`Unified.Doublet.point_positive`](formal/Unified/Joint.lean#L31) | [Joint.lean · L31](formal/Unified/Joint.lean#L31) |
| <a id="proof-unified-doublet-three_jump"></a>[`Unified.Doublet.three_jump`](formal/Unified/Joint.lean#L37) | [Joint.lean · L37](formal/Unified/Joint.lean#L37) |
| <a id="proof-unified-doublet-joint_threshold"></a>[`Unified.Doublet.joint_threshold`](formal/Unified/Joint.lean#L53) | [Joint.lean · L53](formal/Unified/Joint.lean#L53) |

### [PaperExtension](formal/Unified/PaperExtension.lean)

按正文编号核对定义 4–7 和定理 12–27 · Checks for definitions 4–7 and theorems 12–27

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-paper-t12"></a>[`Unified.Paper.T12`](formal/Unified/PaperExtension.lean#L24) | [PaperExtension.lean · L24](formal/Unified/PaperExtension.lean#L24) |
| <a id="proof-unified-paper-d4"></a>[`Unified.Paper.D4`](formal/Unified/PaperExtension.lean#L28) | [PaperExtension.lean · L28](formal/Unified/PaperExtension.lean#L28) |
| <a id="proof-unified-paper-t13"></a>[`Unified.Paper.T13`](formal/Unified/PaperExtension.lean#L33) | [PaperExtension.lean · L33](formal/Unified/PaperExtension.lean#L33) |
| <a id="proof-unified-paper-t14"></a>[`Unified.Paper.T14`](formal/Unified/PaperExtension.lean#L40) | [PaperExtension.lean · L40](formal/Unified/PaperExtension.lean#L40) |
| <a id="proof-unified-paper-d5"></a>[`Unified.Paper.D5`](formal/Unified/PaperExtension.lean#L48) | [PaperExtension.lean · L48](formal/Unified/PaperExtension.lean#L48) |
| <a id="proof-unified-paper-t15"></a>[`Unified.Paper.T15`](formal/Unified/PaperExtension.lean#L54) | [PaperExtension.lean · L54](formal/Unified/PaperExtension.lean#L54) |
| <a id="proof-unified-paper-d6"></a>[`Unified.Paper.D6`](formal/Unified/PaperExtension.lean#L65) | [PaperExtension.lean · L65](formal/Unified/PaperExtension.lean#L65) |
| <a id="proof-unified-paper-t16"></a>[`Unified.Paper.T16`](formal/Unified/PaperExtension.lean#L69) | [PaperExtension.lean · L69](formal/Unified/PaperExtension.lean#L69) |
| <a id="proof-unified-paper-t17"></a>[`Unified.Paper.T17`](formal/Unified/PaperExtension.lean#L78) | [PaperExtension.lean · L78](formal/Unified/PaperExtension.lean#L78) |
| <a id="proof-unified-paper-t18"></a>[`Unified.Paper.T18`](formal/Unified/PaperExtension.lean#L86) | [PaperExtension.lean · L86](formal/Unified/PaperExtension.lean#L86) |
| <a id="proof-unified-paper-d7"></a>[`Unified.Paper.D7`](formal/Unified/PaperExtension.lean#L93) | [PaperExtension.lean · L93](formal/Unified/PaperExtension.lean#L93) |
| <a id="proof-unified-paper-t19"></a>[`Unified.Paper.T19`](formal/Unified/PaperExtension.lean#L97) | [PaperExtension.lean · L97](formal/Unified/PaperExtension.lean#L97) |
| <a id="proof-unified-paper-t20"></a>[`Unified.Paper.T20`](formal/Unified/PaperExtension.lean#L105) | [PaperExtension.lean · L105](formal/Unified/PaperExtension.lean#L105) |
| <a id="proof-unified-paper-t21"></a>[`Unified.Paper.T21`](formal/Unified/PaperExtension.lean#L110) | [PaperExtension.lean · L110](formal/Unified/PaperExtension.lean#L110) |
| <a id="proof-unified-paper-t22"></a>[`Unified.Paper.T22`](formal/Unified/PaperExtension.lean#L120) | [PaperExtension.lean · L120](formal/Unified/PaperExtension.lean#L120) |
| <a id="proof-unified-paper-t23"></a>[`Unified.Paper.T23`](formal/Unified/PaperExtension.lean#L127) | [PaperExtension.lean · L127](formal/Unified/PaperExtension.lean#L127) |
| <a id="proof-unified-paper-t24"></a>[`Unified.Paper.T24`](formal/Unified/PaperExtension.lean#L134) | [PaperExtension.lean · L134](formal/Unified/PaperExtension.lean#L134) |
| <a id="proof-unified-paper-t25"></a>[`Unified.Paper.T25`](formal/Unified/PaperExtension.lean#L139) | [PaperExtension.lean · L139](formal/Unified/PaperExtension.lean#L139) |
| <a id="proof-unified-paper-t26"></a>[`Unified.Paper.T26`](formal/Unified/PaperExtension.lean#L143) | [PaperExtension.lean · L143](formal/Unified/PaperExtension.lean#L143) |
| <a id="proof-unified-paper-t27"></a>[`Unified.Paper.T27`](formal/Unified/PaperExtension.lean#L146) | [PaperExtension.lean · L146](formal/Unified/PaperExtension.lean#L146) |

### [Components](formal/Unified/Components.lean)

连续历史在等值集道路连通分支上的充要判据 · Exact path component criterion inside level sets

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-arcs-curves_iff"></a>[`Unified.Arcs.curves_iff`](formal/Unified/Components.lean#L23) | [Components.lean · L23](formal/Unified/Components.lean#L23) |
| <a id="proof-unified-arcs-components_iff"></a>[`Unified.Arcs.components_iff`](formal/Unified/Components.lean#L55) | [Components.lean · L55](formal/Unified/Components.lean#L55) |

### [Greatest](formal/Unified/Greatest.lean)

单边关系与连续情形不存在最大关系的维数界 · One-edge relations and existence of a greatest continuous-path restriction

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-arcs-edge_pair"></a>[`Unified.Arcs.edge_pair`](formal/Unified/Greatest.lean#L16) | [Greatest.lean · L16](formal/Unified/Greatest.lean#L16) |
| <a id="proof-unified-arcs-edge_three"></a>[`Unified.Arcs.edge_three`](formal/Unified/Greatest.lean#L24) | [Greatest.lean · L24](formal/Unified/Greatest.lean#L24) |
| <a id="proof-unified-arcs-edge_protects"></a>[`Unified.Arcs.edge_protects`](formal/Unified/Greatest.lean#L29) | [Greatest.lean · L29](formal/Unified/Greatest.lean#L29) |
| <a id="proof-unified-arcs-greatest_full"></a>[`Unified.Arcs.greatest_full`](formal/Unified/Greatest.lean#L51) | [Greatest.lean · L51](formal/Unified/Greatest.lean#L51) |
| <a id="proof-unified-arcs-greatest_iff"></a>[`Unified.Arcs.greatest_iff`](formal/Unified/Greatest.lean#L57) | [Greatest.lean · L57](formal/Unified/Greatest.lean#L57) |

### [AnyList](formal/Unified/AnyList.lean)

任意读数组合的测量总数下界和最优清单 · Lower bound across all allocations and optimal lists

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-settings-omitted_label"></a>[`Unified.Settings.omitted_label`](formal/Unified/AnyList.lean#L13) | [AnyList.lean · L13](formal/Unified/AnyList.lean#L13) |
| <a id="proof-unified-settings-short_list"></a>[`Unified.Settings.short_list`](formal/Unified/AnyList.lean#L42) | [AnyList.lean · L42](formal/Unified/AnyList.lean#L42) |
| <a id="proof-unified-settings-optimal_list"></a>[`Unified.Settings.optimal_list`](formal/Unified/AnyList.lean#L55) | [AnyList.lean · L55](formal/Unified/AnyList.lean#L55) |

### [FiniteOrder](formal/Unified/FiniteOrder.lean)

有限网格等价于凸序，图 3 的有理数核算 · Finite tests for convex order and the rational data of Figure 3

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-cuts-convex_hinge"></a>[`Unified.Cuts.convex_hinge`](formal/Unified/FiniteOrder.lean#L13) | [FiniteOrder.lean · L13](formal/Unified/FiniteOrder.lean#L13) |
| <a id="proof-unified-cuts-convex_sum"></a>[`Unified.Cuts.convex_sum`](formal/Unified/FiniteOrder.lean#L17) | [FiniteOrder.lean · L17](formal/Unified/FiniteOrder.lean#L17) |
| <a id="proof-unified-cuts-finite_order"></a>[`Unified.Cuts.finite_order`](formal/Unified/FiniteOrder.lean#L30) | [FiniteOrder.lean · L30](formal/Unified/FiniteOrder.lean#L30) |
| <a id="proof-unified-cuts-convex_order"></a>[`Unified.Cuts.convex_order`](formal/Unified/FiniteOrder.lean#L34) | [FiniteOrder.lean · L34](formal/Unified/FiniteOrder.lean#L34) |
| <a id="proof-unified-cuts-plotted_cuts"></a>[`Unified.Cuts.plotted_cuts`](formal/Unified/FiniteOrder.lean#L45) | [FiniteOrder.lean · L45](formal/Unified/FiniteOrder.lean#L45) |
| <a id="proof-unified-cuts-plotted_weights"></a>[`Unified.Cuts.plotted_weights`](formal/Unified/FiniteOrder.lean#L55) | [FiniteOrder.lean · L55](formal/Unified/FiniteOrder.lean#L55) |

### [BranchNorm](formal/Unified/BranchNorm.lean)

有限正规闭包中共轭求和与范数的对数导数 · Sums of conjugates and logarithmic derivatives of norms in a finite normal closure

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-branchnorm-sum_branches"></a>[`Unified.BranchNorm.sum_branches`](formal/Unified/BranchNorm.lean#L18) | [BranchNorm.lean · L18](formal/Unified/BranchNorm.lean#L18) |
| <a id="proof-unified-branchnorm-galois_descent"></a>[`Unified.BranchNorm.galois_descent`](formal/Unified/BranchNorm.lean#L28) | [BranchNorm.lean · L28](formal/Unified/BranchNorm.lean#L28) |
| <a id="proof-unified-branchnorm-descent"></a>[`Unified.BranchNorm.descent`](formal/Unified/BranchNorm.lean#L42) | [BranchNorm.lean · L42](formal/Unified/BranchNorm.lean#L42) |

### [ProperFraction](formal/Unified/ProperFraction.lean)

有理对数导数在无穷远处的真分式表示 · Proper fractions at infinity for rational logarithmic derivatives

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-atinfinity-zero"></a>[`Unified.AtInfinity.zero`](formal/Unified/ProperFraction.lean#L21) | [ProperFraction.lean · L21](formal/Unified/ProperFraction.lean#L21) |
| <a id="proof-unified-atinfinity-add"></a>[`Unified.AtInfinity.add`](formal/Unified/ProperFraction.lean#L24) | [ProperFraction.lean · L24](formal/Unified/ProperFraction.lean#L24) |
| <a id="proof-unified-atinfinity-scale"></a>[`Unified.AtInfinity.scale`](formal/Unified/ProperFraction.lean#L34) | [ProperFraction.lean · L34](formal/Unified/ProperFraction.lean#L34) |
| <a id="proof-unified-atinfinity-sub"></a>[`Unified.AtInfinity.sub`](formal/Unified/ProperFraction.lean#L43) | [ProperFraction.lean · L43](formal/Unified/ProperFraction.lean#L43) |
| <a id="proof-unified-atinfinity-sum_terms"></a>[`Unified.AtInfinity.sum_terms`](formal/Unified/ProperFraction.lean#L47) | [ProperFraction.lean · L47](formal/Unified/ProperFraction.lean#L47) |
| <a id="proof-unified-atinfinity-excludes_constant"></a>[`Unified.AtInfinity.excludes_constant`](formal/Unified/ProperFraction.lean#L54) | [ProperFraction.lean · L54](formal/Unified/ProperFraction.lean#L54) |
| <a id="proof-unified-atinfinity-eval_chain"></a>[`Unified.AtInfinity.eval_chain`](formal/Unified/ProperFraction.lean#L64) | [ProperFraction.lean · L64](formal/Unified/ProperFraction.lean#L64) |
| <a id="proof-unified-atinfinity-poly_log"></a>[`Unified.AtInfinity.poly_log`](formal/Unified/ProperFraction.lean#L74) | [ProperFraction.lean · L74](formal/Unified/ProperFraction.lean#L74) |
| <a id="proof-unified-atinfinity-rat_log"></a>[`Unified.AtInfinity.rat_log`](formal/Unified/ProperFraction.lean#L84) | [ProperFraction.lean · L84](formal/Unified/ProperFraction.lean#L84) |

### [DifferentialFields](formal/Unified/DifferentialFields.lean)

子域上导子的限制与代数元的导数 · Restriction of derivations and differentiation of algebraic elements

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-difffield-stable_generated"></a>[`Unified.DiffField.stable_generated`](formal/Unified/DifferentialFields.lean#L21) | [DifferentialFields.lean · L21](formal/Unified/DifferentialFields.lean#L21) |
| <a id="proof-unified-difffield-kills_generated"></a>[`Unified.DiffField.kills_generated`](formal/Unified/DifferentialFields.lean#L36) | [DifferentialFields.lean · L36](formal/Unified/DifferentialFields.lean#L36) |
| <a id="proof-unified-difffield-restrict_apply"></a>[`Unified.DiffField.restrict_apply`](formal/Unified/DifferentialFields.lean#L55) | [DifferentialFields.lean · L55](formal/Unified/DifferentialFields.lean#L55) |
| <a id="proof-unified-difffield-simple_root"></a>[`Unified.DiffField.simple_root`](formal/Unified/DifferentialFields.lean#L58) | [DifferentialFields.lean · L58](formal/Unified/DifferentialFields.lean#L58) |
| <a id="proof-unified-difffield-kills_algebraic"></a>[`Unified.DiffField.kills_algebraic`](formal/Unified/DifferentialFields.lean#L63) | [DifferentialFields.lean · L63](formal/Unified/DifferentialFields.lean#L63) |
| <a id="proof-unified-difffield-algebraic_rate"></a>[`Unified.DiffField.algebraic_rate`](formal/Unified/DifferentialFields.lean#L70) | [DifferentialFields.lean · L70](formal/Unified/DifferentialFields.lean#L70) |

### [LogObstruction](formal/Unified/LogObstruction.lean)

正规化后用次数排除非零对数导数原函数 · Excluding nonconstant primitives of logarithmic derivatives by normalization and degree

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-logobstruction-normalized"></a>[`Unified.LogObstruction.normalized`](formal/Unified/LogObstruction.lean#L17) | [LogObstruction.lean · L17](formal/Unified/LogObstruction.lean#L17) |
| <a id="proof-unified-logobstruction-no_primitive"></a>[`Unified.LogObstruction.no_primitive`](formal/Unified/LogObstruction.lean#L45) | [LogObstruction.lean · L45](formal/Unified/LogObstruction.lean#L45) |

### [RationalDirection](formal/Unified/RationalDirection.lean)

从有理函数的一阶导数构造欧拉导子 · Construction of Euler derivations from first derivatives of rational functions

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-rationaldirection-jet_const"></a>[`Unified.RationalDirection.jet_const`](formal/Unified/RationalDirection.lean#L18) | [RationalDirection.lean · L18](formal/Unified/RationalDirection.lean#L18) |
| <a id="proof-unified-rationaldirection-jet_id"></a>[`Unified.RationalDirection.jet_id`](formal/Unified/RationalDirection.lean#L21) | [RationalDirection.lean · L21](formal/Unified/RationalDirection.lean#L21) |
| <a id="proof-unified-rationaldirection-jet_exists"></a>[`Unified.RationalDirection.jet_exists`](formal/Unified/RationalDirection.lean#L24) | [RationalDirection.lean · L24](formal/Unified/RationalDirection.lean#L24) |
| <a id="proof-unified-rationaldirection-unique"></a>[`Unified.RationalDirection.unique`](formal/Unified/RationalDirection.lean#L33) | [RationalDirection.lean · L33](formal/Unified/RationalDirection.lean#L33) |
| <a id="proof-unified-rationaldirection-jet_add"></a>[`Unified.RationalDirection.jet_add`](formal/Unified/RationalDirection.lean#L45) | [RationalDirection.lean · L45](formal/Unified/RationalDirection.lean#L45) |
| <a id="proof-unified-rationaldirection-jet_mul"></a>[`Unified.RationalDirection.jet_mul`](formal/Unified/RationalDirection.lean#L54) | [RationalDirection.lean · L54](formal/Unified/RationalDirection.lean#L54) |
| <a id="proof-unified-rationaldirection-derivative_exists"></a>[`Unified.RationalDirection.derivative_exists`](formal/Unified/RationalDirection.lean#L63) | [RationalDirection.lean · L63](formal/Unified/RationalDirection.lean#L63) |
| <a id="proof-unified-rationaldirection-generator_direction"></a>[`Unified.RationalDirection.generator_direction`](formal/Unified/RationalDirection.lean#L73) | [RationalDirection.lean · L73](formal/Unified/RationalDirection.lean#L73) |
| <a id="proof-unified-rationaldirection-euler_exists"></a>[`Unified.RationalDirection.euler_exists`](formal/Unified/RationalDirection.lean#L79) | [RationalDirection.lean · L79](formal/Unified/RationalDirection.lean#L79) |

### [DirectionBasis](formal/Unified/DirectionBasis.lean)

最小模态子集与有限扩张的参数交换 · Minimal mode subsets and exchange of parameters in finite extensions

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-directionbasis-exchange"></a>[`Unified.DirectionBasis.exchange`](formal/Unified/DirectionBasis.lean#L15) | [DirectionBasis.lean · L15](formal/Unified/DirectionBasis.lean#L15) |
| <a id="proof-unified-directionbasis-change_parameter"></a>[`Unified.DirectionBasis.change_parameter`](formal/Unified/DirectionBasis.lean#L33) | [DirectionBasis.lean · L33](formal/Unified/DirectionBasis.lean#L33) |
| <a id="proof-unified-directionbasis-remove_one"></a>[`Unified.DirectionBasis.remove_one`](formal/Unified/DirectionBasis.lean#L43) | [DirectionBasis.lean · L43](formal/Unified/DirectionBasis.lean#L43) |
| <a id="proof-unified-directionbasis-minimal"></a>[`Unified.DirectionBasis.minimal`](formal/Unified/DirectionBasis.lean#L51) | [DirectionBasis.lean · L51](formal/Unified/DirectionBasis.lean#L51) |

### [CommutingDirections](formal/Unified/CommutingDirections.lean)

交换导子及对数导数的常数差 · Commuting derivations and the constant discrepancy of logarithmic derivatives

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-directions-mixed"></a>[`Unified.Directions.mixed`](formal/Unified/CommutingDirections.lean#L20) | [CommutingDirections.lean · L20](formal/Unified/CommutingDirections.lean#L20) |
| <a id="proof-unified-directions-discrepancy"></a>[`Unified.Directions.discrepancy`](formal/Unified/CommutingDirections.lean#L26) | [CommutingDirections.lean · L26](formal/Unified/CommutingDirections.lean#L26) |
| <a id="proof-unified-directions-commutes"></a>[`Unified.Directions.commutes`](formal/Unified/CommutingDirections.lean#L42) | [CommutingDirections.lean · L42](formal/Unified/CommutingDirections.lean#L42) |
| <a id="proof-unified-directions-vanishes"></a>[`Unified.Directions.vanishes`](formal/Unified/CommutingDirections.lean#L57) | [CommutingDirections.lean · L57](formal/Unified/CommutingDirections.lean#L57) |

### [ModeRigidity](formal/Unified/ModeRigidity.lean)

由逐方向消去恢复时间导数为零 · Vanishing of the time derivative from coordinatewise vanishing

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-directions-sum_apply_d"></a>[`Unified.Directions.sum_apply_D`](formal/Unified/ModeRigidity.lean#L18) | [ModeRigidity.lean · L18](formal/Unified/ModeRigidity.lean#L18) |
| <a id="proof-unified-directions-basis_vanish"></a>[`Unified.Directions.basis_vanish`](formal/Unified/ModeRigidity.lean#L22) | [ModeRigidity.lean · L22](formal/Unified/ModeRigidity.lean#L22) |
| <a id="proof-unified-directions-primitive"></a>[`Unified.Directions.primitive`](formal/Unified/ModeRigidity.lean#L66) | [ModeRigidity.lean · L66](formal/Unified/ModeRigidity.lean#L66) |

### [LogRows](formal/Unified/LogRows.lean)

对数关系的归一化与有限支集消元 · Pivot normalization and elimination on supports of logarithmic relations

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-logrows-scale"></a>[`Unified.LogRows.scale`](formal/Unified/LogRows.lean#L19) | [LogRows.lean · L19](formal/Unified/LogRows.lean#L19) |
| <a id="proof-unified-logrows-sub"></a>[`Unified.LogRows.sub`](formal/Unified/LogRows.lean#L23) | [LogRows.lean · L23](formal/Unified/LogRows.lean#L23) |
| <a id="proof-unified-logrows-eliminate"></a>[`Unified.LogRows.eliminate`](formal/Unified/LogRows.lean#L28) | [LogRows.lean · L28](formal/Unified/LogRows.lean#L28) |

### [EntropyRows](formal/Unified/EntropyRows.lean)

关系行求导与平方和恒等式 · Differentiation of relation rows and the sum of squares identity

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-logrows-differentiate"></a>[`Unified.LogRows.differentiate`](formal/Unified/EntropyRows.lean#L17) | [EntropyRows.lean · L17](formal/Unified/EntropyRows.lean#L17) |
| <a id="proof-unified-logrows-closed"></a>[`Unified.LogRows.closed`](formal/Unified/EntropyRows.lean#L27) | [EntropyRows.lean · L27](formal/Unified/EntropyRows.lean#L27) |
| <a id="proof-unified-logrows-annihilate"></a>[`Unified.LogRows.annihilate`](formal/Unified/EntropyRows.lean#L35) | [EntropyRows.lean · L35](formal/Unified/EntropyRows.lean#L35) |
| <a id="proof-unified-logrows-fisher"></a>[`Unified.LogRows.fisher`](formal/Unified/EntropyRows.lean#L50) | [EntropyRows.lean · L50](formal/Unified/EntropyRows.lean#L50) |

### [AlgebraicModes](formal/Unified/AlgebraicModes.lean)

代数扩张中保持常数域、模态和导子 · Constants, modes and induced derivations in finite extensions

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-algebraicmodes-finite_right"></a>[`Unified.AlgebraicModes.finite_right`](formal/Unified/AlgebraicModes.lean#L17) | [AlgebraicModes.lean · L17](formal/Unified/AlgebraicModes.lean#L17) |
| <a id="proof-unified-algebraicmodes-lift_modes"></a>[`Unified.AlgebraicModes.lift_modes`](formal/Unified/AlgebraicModes.lean#L24) | [AlgebraicModes.lean · L24](formal/Unified/AlgebraicModes.lean#L24) |
| <a id="proof-unified-algebraicmodes-stable_cover"></a>[`Unified.AlgebraicModes.stable_cover`](formal/Unified/AlgebraicModes.lean#L57) | [AlgebraicModes.lean · L57](formal/Unified/AlgebraicModes.lean#L57) |
| <a id="proof-unified-algebraicmodes-cover_constants"></a>[`Unified.AlgebraicModes.cover_constants`](formal/Unified/AlgebraicModes.lean#L64) | [AlgebraicModes.lean · L64](formal/Unified/AlgebraicModes.lean#L64) |

### [FisherIdentity](formal/Unified/FisherIdentity.lean)

从有限代数扩张中的熵关系导出费舍尔型恒等式 · Fisher identity from the entropy relation in a finite algebraic extension

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-algebraicmodes-in_cover"></a>[`Unified.AlgebraicModes.in_cover`](formal/Unified/FisherIdentity.lean#L14) | [FisherIdentity.lean · L14](formal/Unified/FisherIdentity.lean#L14) |
| <a id="proof-unified-algebraicmodes-fisher"></a>[`Unified.AlgebraicModes.fisher`](formal/Unified/FisherIdentity.lean#L34) | [FisherIdentity.lean · L34](formal/Unified/FisherIdentity.lean#L34) |

### [AnalyticFractions](formal/Unified/AnalyticFractions.lean)

单侧解析分式芽域的构造 · Construction of the field of one-sided analytic fractions

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-germs-regular"></a>[`Unified.Germs.regular`](formal/Unified/AnalyticFractions.lean#L24) | [AnalyticFractions.lean · L24](formal/Unified/AnalyticFractions.lean#L24) |
| <a id="proof-unified-germs-plus"></a>[`Unified.Germs.plus`](formal/Unified/AnalyticFractions.lean#L28) | [AnalyticFractions.lean · L28](formal/Unified/AnalyticFractions.lean#L28) |
| <a id="proof-unified-germs-times"></a>[`Unified.Germs.times`](formal/Unified/AnalyticFractions.lean#L38) | [AnalyticFractions.lean · L38](formal/Unified/AnalyticFractions.lean#L38) |
| <a id="proof-unified-germs-minus"></a>[`Unified.Germs.minus`](formal/Unified/AnalyticFractions.lean#L45) | [AnalyticFractions.lean · L45](formal/Unified/AnalyticFractions.lean#L45) |
| <a id="proof-unified-germs-nonzero"></a>[`Unified.Germs.nonzero`](formal/Unified/AnalyticFractions.lean#L51) | [AnalyticFractions.lean · L51](formal/Unified/AnalyticFractions.lean#L51) |
| <a id="proof-unified-germs-inverse_mem"></a>[`Unified.Germs.inverse_mem`](formal/Unified/AnalyticFractions.lean#L80) | [AnalyticFractions.lean · L80](formal/Unified/AnalyticFractions.lean#L80) |

### [GermValues](formal/Unified/GermValues.lean)

芽代表的逐点计算与解析唯一性 · Pointwise calculus of representatives and analytic uniqueness

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-germs-analytic_rep"></a>[`Unified.Germs.analytic_rep`](formal/Unified/GermValues.lean#L14) | [GermValues.lean · L14](formal/Unified/GermValues.lean#L14) |
| <a id="proof-unified-germs-const_rep"></a>[`Unified.Germs.const_rep`](formal/Unified/GermValues.lean#L16) | [GermValues.lean · L16](formal/Unified/GermValues.lean#L16) |
| <a id="proof-unified-germs-zero_rep"></a>[`Unified.Germs.zero_rep`](formal/Unified/GermValues.lean#L18) | [GermValues.lean · L18](formal/Unified/GermValues.lean#L18) |
| <a id="proof-unified-germs-one_rep"></a>[`Unified.Germs.one_rep`](formal/Unified/GermValues.lean#L20) | [GermValues.lean · L20](formal/Unified/GermValues.lean#L20) |
| <a id="proof-unified-germs-rep_iff"></a>[`Unified.Germs.rep_iff`](formal/Unified/GermValues.lean#L22) | [GermValues.lean · L22](formal/Unified/GermValues.lean#L22) |
| <a id="proof-unified-germs-rep_congr"></a>[`Unified.Germs.rep_congr`](formal/Unified/GermValues.lean#L25) | [GermValues.lean · L25](formal/Unified/GermValues.lean#L25) |
| <a id="proof-unified-germs-add_rep"></a>[`Unified.Germs.add_rep`](formal/Unified/GermValues.lean#L28) | [GermValues.lean · L28](formal/Unified/GermValues.lean#L28) |
| <a id="proof-unified-germs-sub_rep"></a>[`Unified.Germs.sub_rep`](formal/Unified/GermValues.lean#L32) | [GermValues.lean · L32](formal/Unified/GermValues.lean#L32) |
| <a id="proof-unified-germs-mul_rep"></a>[`Unified.Germs.mul_rep`](formal/Unified/GermValues.lean#L36) | [GermValues.lean · L36](formal/Unified/GermValues.lean#L36) |
| <a id="proof-unified-germs-inv_rep"></a>[`Unified.Germs.inv_rep`](formal/Unified/GermValues.lean#L40) | [GermValues.lean · L40](formal/Unified/GermValues.lean#L40) |
| <a id="proof-unified-germs-div_rep"></a>[`Unified.Germs.div_rep`](formal/Unified/GermValues.lean#L44) | [GermValues.lean · L44](formal/Unified/GermValues.lean#L44) |
| <a id="proof-unified-germs-pow_rep"></a>[`Unified.Germs.pow_rep`](formal/Unified/GermValues.lean#L48) | [GermValues.lean · L48](formal/Unified/GermValues.lean#L48) |
| <a id="proof-unified-germs-sum_rep"></a>[`Unified.Germs.sum_rep`](formal/Unified/GermValues.lean#L52) | [GermValues.lean · L52](formal/Unified/GermValues.lean#L52) |
| <a id="proof-unified-germs-prod_rep"></a>[`Unified.Germs.prod_rep`](formal/Unified/GermValues.lean#L61) | [GermValues.lean · L61](formal/Unified/GermValues.lean#L61) |
| <a id="proof-unified-germs-local_identity"></a>[`Unified.Germs.local_identity`](formal/Unified/GermValues.lean#L70) | [GermValues.lean · L70](formal/Unified/GermValues.lean#L70) |

### [GermDerivative](formal/Unified/GermDerivative.lean)

由代表的导数构造时间导子 · The time derivation from derivatives of representatives

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-germs-local_eq"></a>[`Unified.Germs.local_eq`](formal/Unified/GermDerivative.lean#L23) | [GermDerivative.lean · L23](formal/Unified/GermDerivative.lean#L23) |
| <a id="proof-unified-germs-rate_unique"></a>[`Unified.Germs.rate_unique`](formal/Unified/GermDerivative.lean#L29) | [GermDerivative.lean · L29](formal/Unified/GermDerivative.lean#L29) |
| <a id="proof-unified-germs-rate_exists"></a>[`Unified.Germs.rate_exists`](formal/Unified/GermDerivative.lean#L36) | [GermDerivative.lean · L36](formal/Unified/GermDerivative.lean#L36) |
| <a id="proof-unified-germs-rate_const"></a>[`Unified.Germs.rate_const`](formal/Unified/GermDerivative.lean#L48) | [GermDerivative.lean · L48](formal/Unified/GermDerivative.lean#L48) |
| <a id="proof-unified-germs-rate_add"></a>[`Unified.Germs.rate_add`](formal/Unified/GermDerivative.lean#L51) | [GermDerivative.lean · L51](formal/Unified/GermDerivative.lean#L51) |
| <a id="proof-unified-germs-rate_mul"></a>[`Unified.Germs.rate_mul`](formal/Unified/GermDerivative.lean#L56) | [GermDerivative.lean · L56](formal/Unified/GermDerivative.lean#L56) |
| <a id="proof-unified-germs-time_rate"></a>[`Unified.Germs.time_rate`](formal/Unified/GermDerivative.lean#L73) | [GermDerivative.lean · L73](formal/Unified/GermDerivative.lean#L73) |
| <a id="proof-unified-germs-time_eq"></a>[`Unified.Germs.time_eq`](formal/Unified/GermDerivative.lean#L75) | [GermDerivative.lean · L75](formal/Unified/GermDerivative.lean#L75) |
| <a id="proof-unified-germs-deriv_rep"></a>[`Unified.Germs.deriv_rep`](formal/Unified/GermDerivative.lean#L79) | [GermDerivative.lean · L79](formal/Unified/GermDerivative.lean#L79) |

### [GermLogarithm](formal/Unified/GermLogarithm.lean)

实解析对数、导数与常数域 · Real analytic logarithms, derivatives and the field of constants

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-germs-interval_constant"></a>[`Unified.Germs.interval_constant`](formal/Unified/GermLogarithm.lean#L19) | [GermLogarithm.lean · L19](formal/Unified/GermLogarithm.lean#L19) |
| <a id="proof-unified-germs-constants"></a>[`Unified.Germs.constants`](formal/Unified/GermLogarithm.lean#L33) | [GermLogarithm.lean · L33](formal/Unified/GermLogarithm.lean#L33) |
| <a id="proof-unified-germs-complex_analytic"></a>[`Unified.Germs.complex_analytic`](formal/Unified/GermLogarithm.lean#L44) | [GermLogarithm.lean · L44](formal/Unified/GermLogarithm.lean#L44) |
| <a id="proof-unified-germs-log_analytic"></a>[`Unified.Germs.log_analytic`](formal/Unified/GermLogarithm.lean#L48) | [GermLogarithm.lean · L48](formal/Unified/GermLogarithm.lean#L48) |
| <a id="proof-unified-germs-value"></a>[`Unified.Germs.value`](formal/Unified/GermLogarithm.lean#L53) | [GermLogarithm.lean · L53](formal/Unified/GermLogarithm.lean#L53) |
| <a id="proof-unified-germs-velocity"></a>[`Unified.Germs.velocity`](formal/Unified/GermLogarithm.lean#L56) | [GermLogarithm.lean · L56](formal/Unified/GermLogarithm.lean#L56) |
| <a id="proof-unified-germs-log_rate"></a>[`Unified.Germs.log_rate`](formal/Unified/GermLogarithm.lean#L65) | [GermLogarithm.lean · L65](formal/Unified/GermLogarithm.lean#L65) |
| <a id="proof-unified-germs-constant_germ"></a>[`Unified.Germs.constant_germ`](formal/Unified/GermLogarithm.lean#L73) | [GermLogarithm.lean · L73](formal/Unified/GermLogarithm.lean#L73) |

### [GermRigidity](formal/Unified/GermRigidity.lean)

正实代表的平方和与局部刚性 · Sums of squares and local rigidity on positive real representatives

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-germs-entropy_germ"></a>[`Unified.Germs.entropy_germ`](formal/Unified/GermRigidity.lean#L15) | [GermRigidity.lean · L15](formal/Unified/GermRigidity.lean#L15) |
| <a id="proof-unified-germs-real_fisher"></a>[`Unified.Germs.real_fisher`](formal/Unified/GermRigidity.lean#L27) | [GermRigidity.lean · L27](formal/Unified/GermRigidity.lean#L27) |
| <a id="proof-unified-germs-positive_rigidity"></a>[`Unified.Germs.positive_rigidity`](formal/Unified/GermRigidity.lean#L36) | [GermRigidity.lean · L36](formal/Unified/GermRigidity.lean#L36) |
| <a id="proof-unified-germs-rigidity"></a>[`Unified.Germs.rigidity`](formal/Unified/GermRigidity.lean#L51) | [GermRigidity.lean · L51](formal/Unified/GermRigidity.lean#L51) |

### [BoundedChain](formal/Unified/BoundedChain.lean)

时间反射排除非平凡若尔当链 · Time reflection excludes nontrivial Jordan chains

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-boundedchain-zero_slope"></a>[`Unified.BoundedChain.zero_slope`](formal/Unified/BoundedChain.lean#L16) | [BoundedChain.lean · L16](formal/Unified/BoundedChain.lean#L16) |
| <a id="proof-unified-boundedchain-reflection"></a>[`Unified.BoundedChain.reflection`](formal/Unified/BoundedChain.lean#L35) | [BoundedChain.lean · L35](formal/Unified/BoundedChain.lean#L35) |

### [BoundedModes](formal/Unified/BoundedModes.lean)

有界观测空间的求导算子可对角化 · Diagonalization of differentiation on bounded observations

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-boundedchain-no_chain"></a>[`Unified.BoundedChain.no_chain`](formal/Unified/BoundedModes.lean#L16) | [BoundedModes.lean · L16](formal/Unified/BoundedModes.lean#L16) |
| <a id="proof-unified-boundedchain-kernel_stable"></a>[`Unified.BoundedChain.kernel_stable`](formal/Unified/BoundedModes.lean#L33) | [BoundedModes.lean · L33](formal/Unified/BoundedModes.lean#L33) |
| <a id="proof-unified-boundedchain-finite_modes"></a>[`Unified.BoundedChain.finite_modes`](formal/Unified/BoundedModes.lean#L43) | [BoundedModes.lean · L43](formal/Unified/BoundedModes.lean#L43) |

### [OrbitObservations](formal/Unified/OrbitObservations.lean)

轨道矩阵元及其有限维观测空间 · Matrix entries and the finite dimensional observation space

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-observations-finite"></a>[`Unified.Observations.finite`](formal/Unified/OrbitObservations.lean#L24) | [OrbitObservations.lean · L24](formal/Unified/OrbitObservations.lean#L24) |
| <a id="proof-unified-observations-invariant"></a>[`Unified.Observations.invariant`](formal/Unified/OrbitObservations.lean#L30) | [OrbitObservations.lean · L30](formal/Unified/OrbitObservations.lean#L30) |
| <a id="proof-unified-observations-time_operator"></a>[`Unified.Observations.time_operator`](formal/Unified/OrbitObservations.lean#L37) | [OrbitObservations.lean · L37](formal/Unified/OrbitObservations.lean#L37) |
| <a id="proof-unified-observations-analytic_observation"></a>[`Unified.Observations.analytic_observation`](formal/Unified/OrbitObservations.lean#L46) | [OrbitObservations.lean · L46](formal/Unified/OrbitObservations.lean#L46) |
| <a id="proof-unified-observations-bounded"></a>[`Unified.Observations.bounded`](formal/Unified/OrbitObservations.lean#L52) | [OrbitObservations.lean · L52](formal/Unified/OrbitObservations.lean#L52) |
| <a id="proof-unified-observations-orbit_analytic"></a>[`Unified.Observations.orbit_analytic`](formal/Unified/OrbitObservations.lean#L61) | [OrbitObservations.lean · L61](formal/Unified/OrbitObservations.lean#L61) |

### [OrbitModes](formal/Unified/OrbitModes.lean)

从有界本征观测生成轨道模态 · Generating orbital modes from bounded eigenobservations

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-observations-generated"></a>[`Unified.Observations.generated`](formal/Unified/OrbitModes.lean#L17) | [OrbitModes.lean · L17](formal/Unified/OrbitModes.lean#L17) |
| <a id="proof-unified-observations-entry"></a>[`Unified.Observations.entry`](formal/Unified/OrbitModes.lean#L55) | [OrbitModes.lean · L55](formal/Unified/OrbitModes.lean#L55) |
| <a id="proof-unified-observations-matrix_modes"></a>[`Unified.Observations.matrix_modes`](formal/Unified/OrbitModes.lean#L59) | [OrbitModes.lean · L59](formal/Unified/OrbitModes.lean#L59) |

### [RecurringPattern](formal/Unified/RecurringPattern.lean)

不可数样本上重复出现的零标记与重合型 · Recurring zero and equality patterns on uncountable samples

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-recurring-graph"></a>[`Unified.Recurring.graph`](formal/Unified/RecurringPattern.lean#L15) | [RecurringPattern.lean · L15](formal/Unified/RecurringPattern.lean#L15) |
| <a id="proof-unified-recurring-recurring"></a>[`Unified.Recurring.recurring`](formal/Unified/RecurringPattern.lean#L50) | [RecurringPattern.lean · L50](formal/Unified/RecurringPattern.lean#L50) |
| <a id="proof-unified-recurring-same"></a>[`Unified.Recurring.same`](formal/Unified/RecurringPattern.lean#L59) | [RecurringPattern.lean · L59](formal/Unified/RecurringPattern.lean#L59) |
| <a id="proof-unified-recurring-same_zero"></a>[`Unified.Recurring.same_zero`](formal/Unified/RecurringPattern.lean#L65) | [RecurringPattern.lean · L65](formal/Unified/RecurringPattern.lean#L65) |

### [SpectralCoordinates](formal/Unified/SpectralCoordinates.lean)

重根块上的插值多项式和单位雅可比矩阵 · Interpolation on repeated root blocks and an identity Jacobian

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-spectralchart-antiderivative"></a>[`Unified.SpectralChart.antiderivative`](formal/Unified/SpectralCoordinates.lean#L18) | [SpectralCoordinates.lean · L18](formal/Unified/SpectralCoordinates.lean#L18) |
| <a id="proof-unified-spectralchart-polynomial_analytic"></a>[`Unified.SpectralChart.polynomial_analytic`](formal/Unified/SpectralCoordinates.lean#L29) | [SpectralCoordinates.lean · L29](formal/Unified/SpectralCoordinates.lean#L29) |
| <a id="proof-unified-spectralchart-correction_zero"></a>[`Unified.SpectralChart.correction_zero`](formal/Unified/SpectralCoordinates.lean#L40) | [SpectralCoordinates.lean · L40](formal/Unified/SpectralCoordinates.lean#L40) |
| <a id="proof-unified-spectralchart-correction_regular"></a>[`Unified.SpectralChart.correction_regular`](formal/Unified/SpectralCoordinates.lean#L44) | [SpectralCoordinates.lean · L44](formal/Unified/SpectralCoordinates.lean#L44) |
| <a id="proof-unified-spectralchart-polynomials"></a>[`Unified.SpectralChart.polynomials`](formal/Unified/SpectralCoordinates.lean#L49) | [SpectralCoordinates.lean · L49](formal/Unified/SpectralCoordinates.lean#L49) |
| <a id="proof-unified-spectralchart-regular"></a>[`Unified.SpectralChart.regular`](formal/Unified/SpectralCoordinates.lean#L77) | [SpectralCoordinates.lean · L77](formal/Unified/SpectralCoordinates.lean#L77) |
| <a id="proof-unified-spectralchart-identity_jacobian"></a>[`Unified.SpectralChart.identity_jacobian`](formal/Unified/SpectralCoordinates.lean#L85) | [SpectralCoordinates.lean · L85](formal/Unified/SpectralCoordinates.lean#L85) |

### [LocalBranches](formal/Unified/LocalBranches.lean)

局部逆选择与样本相符的解析标号 · Local inversion selects analytic labels agreeing on samples

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-spectralchart-statistic"></a>[`Unified.SpectralChart.statistic`](formal/Unified/LocalBranches.lean#L19) | [LocalBranches.lean · L19](formal/Unified/LocalBranches.lean#L19) |
| <a id="proof-unified-spectralchart-chart_inverse"></a>[`Unified.SpectralChart.chart_inverse`](formal/Unified/LocalBranches.lean#L29) | [LocalBranches.lean · L29](formal/Unified/LocalBranches.lean#L29) |
| <a id="proof-unified-spectralchart-select"></a>[`Unified.SpectralChart.select`](formal/Unified/LocalBranches.lean#L38) | [LocalBranches.lean · L38](formal/Unified/LocalBranches.lean#L38) |

### [DeterminantGerm](formal/Unified/DeterminantGerm.lean)

行列式恒等式延拓及局部根的代数性 · Continuation of determinant identities and algebraicity of local roots

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-determinantgerm-det_analytic"></a>[`Unified.DeterminantGerm.det_analytic`](formal/Unified/DeterminantGerm.lean#L17) | [DeterminantGerm.lean · L17](formal/Unified/DeterminantGerm.lean#L17) |
| <a id="proof-unified-determinantgerm-det_rep"></a>[`Unified.DeterminantGerm.det_rep`](formal/Unified/DeterminantGerm.lean#L24) | [DeterminantGerm.lean · L24](formal/Unified/DeterminantGerm.lean#L24) |
| <a id="proof-unified-determinantgerm-root_det"></a>[`Unified.DeterminantGerm.root_det`](formal/Unified/DeterminantGerm.lean#L33) | [DeterminantGerm.lean · L33](formal/Unified/DeterminantGerm.lean#L33) |
| <a id="proof-unified-determinantgerm-continues"></a>[`Unified.DeterminantGerm.continues`](formal/Unified/DeterminantGerm.lean#L40) | [DeterminantGerm.lean · L40](formal/Unified/DeterminantGerm.lean#L40) |
| <a id="proof-unified-determinantgerm-algebraic"></a>[`Unified.DeterminantGerm.algebraic`](formal/Unified/DeterminantGerm.lean#L63) | [DeterminantGerm.lean · L63](formal/Unified/DeterminantGerm.lean#L63) |

### [ZeroBranches](formal/Unified/ZeroBranches.lean)

固定零分支与正分支的约化 · Reduction from fixed zeros to positive branches

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-spectralchart-keep_positive"></a>[`Unified.SpectralChart.keep_positive`](formal/Unified/ZeroBranches.lean#L19) | [ZeroBranches.lean · L19](formal/Unified/ZeroBranches.lean#L19) |
| <a id="proof-unified-spectralchart-keep_algebraic"></a>[`Unified.SpectralChart.keep_algebraic`](formal/Unified/ZeroBranches.lean#L26) | [ZeroBranches.lean · L26](formal/Unified/ZeroBranches.lean#L26) |
| <a id="proof-unified-spectralchart-via_positive"></a>[`Unified.SpectralChart.via_positive`](formal/Unified/ZeroBranches.lean#L46) | [ZeroBranches.lean · L46](formal/Unified/ZeroBranches.lean#L46) |
| <a id="proof-unified-spectralchart-nonnegative_rigidity"></a>[`Unified.SpectralChart.nonnegative_rigidity`](formal/Unified/ZeroBranches.lean#L81) | [ZeroBranches.lean · L81](formal/Unified/ZeroBranches.lean#L81) |

### [TimeContinuation](formal/Unified/TimeContinuation.lean)

解析轨道的幂和以及时间延拓 · Power sums of analytic orbits and continuation in time

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-timecontinuation-moments"></a>[`Unified.TimeContinuation.moments`](formal/Unified/TimeContinuation.lean#L17) | [TimeContinuation.lean · L17](formal/Unified/TimeContinuation.lean#L17) |
| <a id="proof-unified-timecontinuation-continue_spectrum"></a>[`Unified.TimeContinuation.continue_spectrum`](formal/Unified/TimeContinuation.lean#L23) | [TimeContinuation.lean · L23](formal/Unified/TimeContinuation.lean#L23) |
| <a id="proof-unified-timecontinuation-via_criterion"></a>[`Unified.TimeContinuation.via_criterion`](formal/Unified/TimeContinuation.lean#L38) | [TimeContinuation.lean · L38](formal/Unified/TimeContinuation.lean#L38) |
| <a id="proof-unified-timecontinuation-natural_entropy"></a>[`Unified.TimeContinuation.natural_entropy`](formal/Unified/TimeContinuation.lean#L74) | [TimeContinuation.lean · L74](formal/Unified/TimeContinuation.lean#L74) |

### [EntropyOrbit](formal/Unified/EntropyOrbit.lean)

不可数采样、完整轨道与历史族守恒 · Uncountable samples and conservation on complete orbits and families

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-entropyorbit-uncountable"></a>[`Unified.EntropyOrbit.uncountable`](formal/Unified/EntropyOrbit.lean#L16) | [EntropyOrbit.lean · L16](formal/Unified/EntropyOrbit.lean#L16) |
| <a id="proof-unified-entropyorbit-rigidity"></a>[`Unified.EntropyOrbit.rigidity`](formal/Unified/EntropyOrbit.lean#L27) | [EntropyOrbit.lean · L27](formal/Unified/EntropyOrbit.lean#L27) |
| <a id="proof-unified-entropyorbit-fibers"></a>[`Unified.EntropyOrbit.fibers`](formal/Unified/EntropyOrbit.lean#L32) | [EntropyOrbit.lean · L32](formal/Unified/EntropyOrbit.lean#L32) |
| <a id="proof-unified-entropyorbit-equivalence"></a>[`Unified.EntropyOrbit.equivalence`](formal/Unified/EntropyOrbit.lean#L38) | [EntropyOrbit.lean · L38](formal/Unified/EntropyOrbit.lean#L38) |
| <a id="proof-unified-entropyorbit-family"></a>[`Unified.EntropyOrbit.family`](formal/Unified/EntropyOrbit.lean#L48) | [EntropyOrbit.lean · L48](formal/Unified/EntropyOrbit.lean#L48) |
| <a id="proof-unified-entropyorbit-prediction"></a>[`Unified.EntropyOrbit.prediction`](formal/Unified/EntropyOrbit.lean#L59) | [EntropyOrbit.lean · L59](formal/Unified/EntropyOrbit.lean#L59) |

### [ClearBranches](formal/Unified/ClearBranches.lean)

清去最小多项式和贝祖等式的分母 · Clearing denominators of minimal polynomials and Bézout identities

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-clearbranches-clear_coefficients"></a>[`Unified.ClearBranches.clear_coefficients`](formal/Unified/ClearBranches.lean#L20) | [ClearBranches.lean · L20](formal/Unified/ClearBranches.lean#L20) |
| <a id="proof-unified-clearbranches-bezout"></a>[`Unified.ClearBranches.bezout`](formal/Unified/ClearBranches.lean#L27) | [ClearBranches.lean · L27](formal/Unified/ClearBranches.lean#L27) |
| <a id="proof-unified-clearbranches-model"></a>[`Unified.ClearBranches.model`](formal/Unified/ClearBranches.lean#L51) | [ClearBranches.lean · L51](formal/Unified/ClearBranches.lean#L51) |

### [BranchModel](formal/Unified/BranchModel.lean)

代数曲线的正则点与非零根 · Regular points and nonzero roots of algebraic curves

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-branchmodel-parameter_model"></a>[`Unified.BranchModel.parameter_model`](formal/Unified/BranchModel.lean#L14) | [BranchModel.lean · L14](formal/Unified/BranchModel.lean#L14) |
| <a id="proof-unified-branchmodel-atpoint_eval"></a>[`Unified.BranchModel.atPoint_eval`](formal/Unified/BranchModel.lean#L45) | [BranchModel.lean · L45](formal/Unified/BranchModel.lean#L45) |
| <a id="proof-unified-branchmodel-evaluate"></a>[`Unified.BranchModel.evaluate`](formal/Unified/BranchModel.lean#L50) | [BranchModel.lean · L50](formal/Unified/BranchModel.lean#L50) |
| <a id="proof-unified-branchmodel-represent"></a>[`Unified.BranchModel.represent`](formal/Unified/BranchModel.lean#L61) | [BranchModel.lean · L61](formal/Unified/BranchModel.lean#L61) |
| <a id="proof-unified-branchmodel-local_equation"></a>[`Unified.BranchModel.local_equation`](formal/Unified/BranchModel.lean#L72) | [BranchModel.lean · L72](formal/Unified/BranchModel.lean#L72) |

### [RegularFiber](formal/Unified/RegularFiber.lean)

正则纤维上的根数和简单性 · Root counts and simplicity in a regular fiber

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-branchmodel-outside_zeros"></a>[`Unified.BranchModel.outside_zeros`](formal/Unified/RegularFiber.lean#L13) | [RegularFiber.lean · L13](formal/Unified/RegularFiber.lean#L13) |
| <a id="proof-unified-branchmodel-regular_cofinite"></a>[`Unified.BranchModel.regular_cofinite`](formal/Unified/RegularFiber.lean#L19) | [RegularFiber.lean · L19](formal/Unified/RegularFiber.lean#L19) |
| <a id="proof-unified-branchmodel-fiber_ne"></a>[`Unified.BranchModel.fiber_ne`](formal/Unified/RegularFiber.lean#L42) | [RegularFiber.lean · L42](formal/Unified/RegularFiber.lean#L42) |
| <a id="proof-unified-branchmodel-root_ne"></a>[`Unified.BranchModel.root_ne`](formal/Unified/RegularFiber.lean#L45) | [RegularFiber.lean · L45](formal/Unified/RegularFiber.lean#L45) |
| <a id="proof-unified-branchmodel-simple"></a>[`Unified.BranchModel.simple`](formal/Unified/RegularFiber.lean#L49) | [RegularFiber.lean · L49](formal/Unified/RegularFiber.lean#L49) |
| <a id="proof-unified-branchmodel-mem_rootsat"></a>[`Unified.BranchModel.mem_rootsAt`](formal/Unified/RegularFiber.lean#L62) | [RegularFiber.lean · L62](formal/Unified/RegularFiber.lean#L62) |
| <a id="proof-unified-branchmodel-count"></a>[`Unified.BranchModel.count`](formal/Unified/RegularFiber.lean#L66) | [RegularFiber.lean · L66](formal/Unified/RegularFiber.lean#L66) |

### [HolomorphicRoot](formal/Unified/HolomorphicRoot.lean)

由全纯逆函数定理构造对数分支 · Logarithmic branches from holomorphic local inversion

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-branchmodel-polynomial_regular"></a>[`Unified.BranchModel.polynomial_regular`](formal/Unified/HolomorphicRoot.lean#L20) | [HolomorphicRoot.lean · L20](formal/Unified/HolomorphicRoot.lean#L20) |
| <a id="proof-unified-branchmodel-system_analytic"></a>[`Unified.BranchModel.system_analytic`](formal/Unified/HolomorphicRoot.lean#L25) | [HolomorphicRoot.lean · L25](formal/Unified/HolomorphicRoot.lean#L25) |
| <a id="proof-unified-branchmodel-invertible"></a>[`Unified.BranchModel.invertible`](formal/Unified/HolomorphicRoot.lean#L38) | [HolomorphicRoot.lean · L38](formal/Unified/HolomorphicRoot.lean#L38) |
| <a id="proof-unified-branchmodel-log_chart"></a>[`Unified.BranchModel.log_chart`](formal/Unified/HolomorphicRoot.lean#L64) | [HolomorphicRoot.lean · L64](formal/Unified/HolomorphicRoot.lean#L64) |

### [RootNeighborhood](formal/Unified/RootNeighborhood.lean)

同一正则纤维上的公共分支邻域 · Common branch neighborhoods over a regular fiber

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-branchmodel-unique_log"></a>[`Unified.BranchModel.unique_log`](formal/Unified/RootNeighborhood.lean#L15) | [RootNeighborhood.lean · L15](formal/Unified/RootNeighborhood.lean#L15) |
| <a id="proof-unified-branchmodel-separate"></a>[`Unified.BranchModel.separate`](formal/Unified/RootNeighborhood.lean#L28) | [RootNeighborhood.lean · L28](formal/Unified/RootNeighborhood.lean#L28) |
| <a id="proof-unified-branchmodel-restrict"></a>[`Unified.BranchModel.restrict`](formal/Unified/RootNeighborhood.lean#L45) | [RootNeighborhood.lean · L45](formal/Unified/RootNeighborhood.lean#L45) |
| <a id="proof-unified-branchmodel-neighborhood"></a>[`Unified.BranchModel.neighborhood`](formal/Unified/RootNeighborhood.lean#L50) | [RootNeighborhood.lean · L50](formal/Unified/RootNeighborhood.lean#L50) |

### [LogPeriods](formal/Unified/LogPeriods.lean)

整数周期和有限加权对数集合 · Integral periods and finite sets of weighted logarithms

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-logperiods-period_ne"></a>[`Unified.LogPeriods.period_ne`](formal/Unified/LogPeriods.lean#L17) | [LogPeriods.lean · L17](formal/Unified/LogPeriods.lean#L17) |
| <a id="proof-unified-logperiods-exp_shift"></a>[`Unified.LogPeriods.exp_shift`](formal/Unified/LogPeriods.lean#L40) | [LogPeriods.lean · L40](formal/Unified/LogPeriods.lean#L40) |
| <a id="proof-unified-logperiods-periods"></a>[`Unified.LogPeriods.periods`](formal/Unified/LogPeriods.lean#L45) | [LogPeriods.lean · L45](formal/Unified/LogPeriods.lean#L45) |
| <a id="proof-unified-logperiods-subtract_entropy"></a>[`Unified.LogPeriods.subtract_entropy`](formal/Unified/LogPeriods.lean#L56) | [LogPeriods.lean · L56](formal/Unified/LogPeriods.lean#L56) |
| <a id="proof-unified-logperiods-return_value"></a>[`Unified.LogPeriods.return_value`](formal/Unified/LogPeriods.lean#L72) | [LogPeriods.lean · L72](formal/Unified/LogPeriods.lean#L72) |
| <a id="proof-unified-logperiods-finite_heights"></a>[`Unified.LogPeriods.finite_heights`](formal/Unified/LogPeriods.lean#L81) | [LogPeriods.lean · L81](formal/Unified/LogPeriods.lean#L81) |

### [SheetContinuation](formal/Unified/SheetContinuation.lean)

正则邻域内的根与对数延拓 · Continuation of roots and logarithms in regular neighborhoods

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-logperiods-height_hol"></a>[`Unified.LogPeriods.height_hol`](formal/Unified/SheetContinuation.lean#L17) | [SheetContinuation.lean · L17](formal/Unified/SheetContinuation.lean#L17) |
| <a id="proof-unified-logperiods-moment_hol"></a>[`Unified.LogPeriods.moment_hol`](formal/Unified/SheetContinuation.lean#L21) | [SheetContinuation.lean · L21](formal/Unified/SheetContinuation.lean#L21) |
| <a id="proof-unified-logperiods-entropy_hol"></a>[`Unified.LogPeriods.entropy_hol`](formal/Unified/SheetContinuation.lean#L25) | [SheetContinuation.lean · L25](formal/Unified/SheetContinuation.lean#L25) |
| <a id="proof-unified-logperiods-replace_germs"></a>[`Unified.LogPeriods.replace_germs`](formal/Unified/SheetContinuation.lean#L29) | [SheetContinuation.lean · L29](formal/Unified/SheetContinuation.lean#L29) |
| <a id="proof-unified-logperiods-propagate"></a>[`Unified.LogPeriods.propagate`](formal/Unified/SheetContinuation.lean#L46) | [SheetContinuation.lean · L46](formal/Unified/SheetContinuation.lean#L46) |
| <a id="proof-unified-logperiods-extend_sheet"></a>[`Unified.LogPeriods.extend_sheet`](formal/Unified/SheetContinuation.lean#L71) | [SheetContinuation.lean · L71](formal/Unified/SheetContinuation.lean#L71) |

### [HeightTransport](formal/Unified/HeightTransport.lean)

保持线性关系和加权对数的传递 · Transport of linear relations and weighted logarithms

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-logperiods-exp_identity"></a>[`Unified.LogPeriods.exp_identity`](formal/Unified/HeightTransport.lean#L18) | [HeightTransport.lean · L18](formal/Unified/HeightTransport.lean#L18) |
| <a id="proof-unified-logperiods-height_identity"></a>[`Unified.LogPeriods.height_identity`](formal/Unified/HeightTransport.lean#L34) | [HeightTransport.lean · L34](formal/Unified/HeightTransport.lean#L34) |
| <a id="proof-unified-logperiods-transport"></a>[`Unified.LogPeriods.transport`](formal/Unified/HeightTransport.lean#L47) | [HeightTransport.lean · L47](formal/Unified/HeightTransport.lean#L47) |
| <a id="proof-unified-logperiods-local_transport"></a>[`Unified.LogPeriods.local_transport`](formal/Unified/HeightTransport.lean#L58) | [HeightTransport.lean · L58](formal/Unified/HeightTransport.lean#L58) |

### [ClosedLoop](formal/Unified/ClosedLoop.lean)

正则圆周上的无限次绕行 · Repeated turns along a regular circle

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-logperiods-path"></a>[`Unified.LogPeriods.path`](formal/Unified/ClosedLoop.lean#L16) | [ClosedLoop.lean · L16](formal/Unified/ClosedLoop.lean#L16) |
| <a id="proof-unified-logperiods-circles"></a>[`Unified.LogPeriods.circles`](formal/Unified/ClosedLoop.lean#L31) | [ClosedLoop.lean · L31](formal/Unified/ClosedLoop.lean#L31) |
| <a id="proof-unified-logperiods-loop"></a>[`Unified.LogPeriods.loop`](formal/Unified/ClosedLoop.lean#L44) | [ClosedLoop.lean · L44](formal/Unified/ClosedLoop.lean#L44) |

### [ProductParameter](formal/Unified/ProductParameter.lean)

用乘积作为代数参数的换元 · Change of algebraic parameter to a monomial

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-productparameter-exchange"></a>[`Unified.ProductParameter.exchange`](formal/Unified/ProductParameter.lean#L16) | [ProductParameter.lean · L16](formal/Unified/ProductParameter.lean#L16) |
| <a id="proof-unified-productparameter-product_algebraic"></a>[`Unified.ProductParameter.product_algebraic`](formal/Unified/ProductParameter.lean#L26) | [ProductParameter.lean · L26](formal/Unified/ProductParameter.lean#L26) |
| <a id="proof-unified-productparameter-coord_analytic"></a>[`Unified.ProductParameter.coord_analytic`](formal/Unified/ProductParameter.lean#L35) | [ProductParameter.lean · L35](formal/Unified/ProductParameter.lean#L35) |
| <a id="proof-unified-productparameter-coord_pos"></a>[`Unified.ProductParameter.coord_pos`](formal/Unified/ProductParameter.lean#L40) | [ProductParameter.lean · L40](formal/Unified/ProductParameter.lean#L40) |
| <a id="proof-unified-productparameter-zpow_rep"></a>[`Unified.ProductParameter.zpow_rep`](formal/Unified/ProductParameter.lean#L43) | [ProductParameter.lean · L43](formal/Unified/ProductParameter.lean#L43) |
| <a id="proof-unified-productparameter-coord_rep"></a>[`Unified.ProductParameter.coord_rep`](formal/Unified/ProductParameter.lean#L49) | [ProductParameter.lean · L49](formal/Unified/ProductParameter.lean#L49) |
| <a id="proof-unified-productparameter-positive_ne"></a>[`Unified.ProductParameter.positive_ne`](formal/Unified/ProductParameter.lean#L54) | [ProductParameter.lean · L54](formal/Unified/ProductParameter.lean#L54) |

### [RegularStart](formal/Unified/RegularStart.lean)

选择共同的正则实时间 · Choosing a common regular time

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-productparameter-nonconstant"></a>[`Unified.ProductParameter.nonconstant`](formal/Unified/RegularStart.lean#L16) | [RegularStart.lean · L16](formal/Unified/RegularStart.lean#L16) |
| <a id="proof-unified-productparameter-avoid"></a>[`Unified.ProductParameter.avoid`](formal/Unified/RegularStart.lean#L26) | [RegularStart.lean · L26](formal/Unified/RegularStart.lean#L26) |
| <a id="proof-unified-productparameter-ordinary"></a>[`Unified.ProductParameter.ordinary`](formal/Unified/RegularStart.lean#L33) | [RegularStart.lean · L33](formal/Unified/RegularStart.lean#L33) |
| <a id="proof-unified-productparameter-travel"></a>[`Unified.ProductParameter.travel`](formal/Unified/RegularStart.lean#L39) | [RegularStart.lean · L39](formal/Unified/RegularStart.lean#L39) |
| <a id="proof-unified-productparameter-accumulate"></a>[`Unified.ProductParameter.accumulate`](formal/Unified/RegularStart.lean#L46) | [RegularStart.lean · L46](formal/Unified/RegularStart.lean#L46) |
| <a id="proof-unified-productparameter-extend"></a>[`Unified.ProductParameter.extend`](formal/Unified/RegularStart.lean#L58) | [RegularStart.lean · L58](formal/Unified/RegularStart.lean#L58) |

### [RealSheet](formal/Unified/RealSheet.lean)

由实对数值选择局部复分支 · Selecting local complex branches from real logarithms

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-productparameter-enter"></a>[`Unified.ProductParameter.enter`](formal/Unified/RealSheet.lean#L14) | [RealSheet.lean · L14](formal/Unified/RealSheet.lean#L14) |
| <a id="proof-unified-productparameter-from_real"></a>[`Unified.ProductParameter.from_real`](formal/Unified/RealSheet.lean#L35) | [RealSheet.lean · L35](formal/Unified/RealSheet.lean#L35) |

### [IntegralCoordinates](formal/Unified/IntegralCoordinates.lean)

有限生成实数加法子群中的整数坐标 · Integral coordinates in finitely generated additive subgroups

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-productparameter-decompose"></a>[`Unified.ProductParameter.decompose`](formal/Unified/IntegralCoordinates.lean#L22) | [IntegralCoordinates.lean · L22](formal/Unified/IntegralCoordinates.lean#L22) |

### [ConstantProducts](formal/Unified/ConstantProducts.lean)

利用圆周绕行排除非常数乘积 · Excluding nonconstant monomials by circular continuation

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-productparameter-relation"></a>[`Unified.ProductParameter.relation`](formal/Unified/ConstantProducts.lean#L15) | [ConstantProducts.lean · L15](formal/Unified/ConstantProducts.lean#L15) |
| <a id="proof-unified-productparameter-obstruction"></a>[`Unified.ProductParameter.obstruction`](formal/Unified/ConstantProducts.lean#L29) | [ConstantProducts.lean · L29](formal/Unified/ConstantProducts.lean#L29) |
| <a id="proof-unified-productparameter-constant_product"></a>[`Unified.ProductParameter.constant_product`](formal/Unified/ConstantProducts.lean#L65) | [ConstantProducts.lean · L65](formal/Unified/ConstantProducts.lean#L65) |

### [LoopFisher](formal/Unified/LoopFisher.lean)

对恒定乘积求导并应用严格正性 · Differentiating constant products and applying strict positivity

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-productparameter-power_rate"></a>[`Unified.ProductParameter.power_rate`](formal/Unified/LoopFisher.lean#L16) | [LoopFisher.lean · L16](formal/Unified/LoopFisher.lean#L16) |
| <a id="proof-unified-productparameter-log_product"></a>[`Unified.ProductParameter.log_product`](formal/Unified/LoopFisher.lean#L22) | [LoopFisher.lean · L22](formal/Unified/LoopFisher.lean#L22) |
| <a id="proof-unified-productparameter-fisher"></a>[`Unified.ProductParameter.fisher`](formal/Unified/LoopFisher.lean#L32) | [LoopFisher.lean · L32](formal/Unified/LoopFisher.lean#L32) |
| <a id="proof-unified-productparameter-rigidity"></a>[`Unified.ProductParameter.rigidity`](formal/Unified/LoopFisher.lean#L51) | [LoopFisher.lean · L51](formal/Unified/LoopFisher.lean#L51) |

### [BoundedPrimitive](formal/Unified/BoundedPrimitive.lean)

有限复指数和零均值项的有界原函数 · Bounded primitives of finite exponential sums with zero frequency terms removed

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-phases-primitive-zero"></a>[`Unified.Phases.Primitive.zero`](formal/Unified/BoundedPrimitive.lean#L20) | [BoundedPrimitive.lean · L20](formal/Unified/BoundedPrimitive.lean#L20) |
| <a id="proof-unified-phases-primitive-add"></a>[`Unified.Phases.Primitive.add`](formal/Unified/BoundedPrimitive.lean#L23) | [BoundedPrimitive.lean · L23](formal/Unified/BoundedPrimitive.lean#L23) |
| <a id="proof-unified-phases-primitive-scale"></a>[`Unified.Phases.Primitive.scale`](formal/Unified/BoundedPrimitive.lean#L30) | [BoundedPrimitive.lean · L30](formal/Unified/BoundedPrimitive.lean#L30) |
| <a id="proof-unified-phases-primitive-sum_over"></a>[`Unified.Phases.Primitive.sum_over`](formal/Unified/BoundedPrimitive.lean#L38) | [BoundedPrimitive.lean · L38](formal/Unified/BoundedPrimitive.lean#L38) |
| <a id="proof-unified-phases-primitive-eigen"></a>[`Unified.Phases.Primitive.eigen`](formal/Unified/BoundedPrimitive.lean#L45) | [BoundedPrimitive.lean · L45](formal/Unified/BoundedPrimitive.lean#L45) |
| <a id="proof-unified-phases-primitive-obstruction"></a>[`Unified.Phases.Primitive.obstruction`](formal/Unified/BoundedPrimitive.lean#L55) | [BoundedPrimitive.lean · L55](formal/Unified/BoundedPrimitive.lean#L55) |

### [Waves](formal/Unified/Waves.lean)

相位波、平移与有限线性组合 · Phase waves, translations and finite linear combinations

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-phases-angle_zero"></a>[`Unified.Phases.angle_zero`](formal/Unified/Waves.lean#L15) | [Waves.lean · L15](formal/Unified/Waves.lean#L15) |
| <a id="proof-unified-phases-angle_add"></a>[`Unified.Phases.angle_add`](formal/Unified/Waves.lean#L17) | [Waves.lean · L17](formal/Unified/Waves.lean#L17) |
| <a id="proof-unified-phases-angle_neg"></a>[`Unified.Phases.angle_neg`](formal/Unified/Waves.lean#L21) | [Waves.lean · L21](formal/Unified/Waves.lean#L21) |
| <a id="proof-unified-phases-angle_int"></a>[`Unified.Phases.angle_int`](formal/Unified/Waves.lean#L25) | [Waves.lean · L25](formal/Unified/Waves.lean#L25) |
| <a id="proof-unified-phases-angle_norm"></a>[`Unified.Phases.angle_norm`](formal/Unified/Waves.lean#L29) | [Waves.lean · L29](formal/Unified/Waves.lean#L29) |
| <a id="proof-unified-phases-angle_analytic"></a>[`Unified.Phases.angle_analytic`](formal/Unified/Waves.lean#L31) | [Waves.lean · L31](formal/Unified/Waves.lean#L31) |
| <a id="proof-unified-phases-angle_deriv"></a>[`Unified.Phases.angle_deriv`](formal/Unified/Waves.lean#L35) | [Waves.lean · L35](formal/Unified/Waves.lean#L35) |
| <a id="proof-unified-phases-wave_mul"></a>[`Unified.Phases.wave_mul`](formal/Unified/Waves.lean#L41) | [Waves.lean · L41](formal/Unified/Waves.lean#L41) |
| <a id="proof-unified-phases-wave_unit"></a>[`Unified.Phases.wave_unit`](formal/Unified/Waves.lean#L47) | [Waves.lean · L47](formal/Unified/Waves.lean#L47) |
| <a id="proof-unified-phases-wave_rate"></a>[`Unified.Phases.wave_rate`](formal/Unified/Waves.lean#L51) | [Waves.lean · L51](formal/Unified/Waves.lean#L51) |
| <a id="proof-unified-phases-wave_primitive"></a>[`Unified.Phases.wave_primitive`](formal/Unified/Waves.lean#L56) | [Waves.lean · L56](formal/Unified/Waves.lean#L56) |

### [Resonance](formal/Unified/Resonance.lean)

整数共振与相容方向 · Integral resonances and compatible directions

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-phases-harmonic_mem"></a>[`Unified.Phases.harmonic_mem`](formal/Unified/Resonance.lean#L24) | [Resonance.lean · L24](formal/Unified/Resonance.lean#L24) |
| <a id="proof-unified-phases-poly_one"></a>[`Unified.Phases.poly_one`](formal/Unified/Resonance.lean#L27) | [Resonance.lean · L27](formal/Unified/Resonance.lean#L27) |
| <a id="proof-unified-phases-poly_mul"></a>[`Unified.Phases.poly_mul`](formal/Unified/Resonance.lean#L31) | [Resonance.lean · L31](formal/Unified/Resonance.lean#L31) |
| <a id="proof-unified-phases-poly_pow"></a>[`Unified.Phases.poly_pow`](formal/Unified/Resonance.lean#L40) | [Resonance.lean · L40](formal/Unified/Resonance.lean#L40) |
| <a id="proof-unified-phases-resonant"></a>[`Unified.Phases.resonant`](formal/Unified/Resonance.lean#L45) | [Resonance.lean · L45](formal/Unified/Resonance.lean#L45) |
| <a id="proof-unified-phases-translated"></a>[`Unified.Phases.translated`](formal/Unified/Resonance.lean#L51) | [Resonance.lean · L51](formal/Unified/Resonance.lean#L51) |

### [PhaseClosure](formal/Unified/PhaseClosure.lean)

紧相位闭包与平移不变性 · Compact phase closure and translation invariance

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-phases-orbit_zero"></a>[`Unified.Phases.orbit_zero`](formal/Unified/PhaseClosure.lean#L23) | [PhaseClosure.lean · L23](formal/Unified/PhaseClosure.lean#L23) |
| <a id="proof-unified-phases-orbit_add"></a>[`Unified.Phases.orbit_add`](formal/Unified/PhaseClosure.lean#L27) | [PhaseClosure.lean · L27](formal/Unified/PhaseClosure.lean#L27) |
| <a id="proof-unified-phases-orbit_mem"></a>[`Unified.Phases.orbit_mem`](formal/Unified/PhaseClosure.lean#L32) | [PhaseClosure.lean · L32](formal/Unified/PhaseClosure.lean#L32) |
| <a id="proof-unified-phases-one_mem"></a>[`Unified.Phases.one_mem`](formal/Unified/PhaseClosure.lean#L35) | [PhaseClosure.lean · L35](formal/Unified/PhaseClosure.lean#L35) |
| <a id="proof-unified-phases-joint_norm"></a>[`Unified.Phases.joint_norm`](formal/Unified/PhaseClosure.lean#L38) | [PhaseClosure.lean · L38](formal/Unified/PhaseClosure.lean#L38) |
| <a id="proof-unified-phases-joint_compact"></a>[`Unified.Phases.joint_compact`](formal/Unified/PhaseClosure.lean#L44) | [PhaseClosure.lean · L44](formal/Unified/PhaseClosure.lean#L44) |
| <a id="proof-unified-phases-joint_mul"></a>[`Unified.Phases.joint_mul`](formal/Unified/PhaseClosure.lean#L50) | [PhaseClosure.lean · L50](formal/Unified/PhaseClosure.lean#L50) |

### [PhasePeak](formal/Unified/PhasePeak.lean)

在指定相位取峰值的多项式 · A polynomial peaking at a prescribed phase

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-phases-peak_cont"></a>[`Unified.Phases.peak_cont`](formal/Unified/PhasePeak.lean#L18) | [PhasePeak.lean · L18](formal/Unified/PhasePeak.lean#L18) |
| <a id="proof-unified-phases-peak_pos"></a>[`Unified.Phases.peak_pos`](formal/Unified/PhasePeak.lean#L22) | [PhasePeak.lean · L22](formal/Unified/PhasePeak.lean#L22) |
| <a id="proof-unified-phases-unique_re"></a>[`Unified.Phases.unique_re`](formal/Unified/PhasePeak.lean#L30) | [PhasePeak.lean · L30](formal/Unified/PhasePeak.lean#L30) |
| <a id="proof-unified-phases-peak_lt"></a>[`Unified.Phases.peak_lt`](formal/Unified/PhasePeak.lean#L36) | [PhasePeak.lean · L36](formal/Unified/PhasePeak.lean#L36) |
| <a id="proof-unified-phases-angle_conj"></a>[`Unified.Phases.angle_conj`](formal/Unified/PhasePeak.lean#L43) | [PhasePeak.lean · L43](formal/Unified/PhasePeak.lean#L43) |
| <a id="proof-unified-phases-orbit_conj"></a>[`Unified.Phases.orbit_conj`](formal/Unified/PhasePeak.lean#L47) | [PhasePeak.lean · L47](formal/Unified/PhasePeak.lean#L47) |
| <a id="proof-unified-phases-cover"></a>[`Unified.Phases.cover`](formal/Unified/PhasePeak.lean#L52) | [PhasePeak.lean · L52](formal/Unified/PhasePeak.lean#L52) |

### [PeakCombination](formal/Unified/PeakCombination.lean)

峰值幂的有限指数展开 · Finite exponential expansions of powers of a peak

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-phases-signed_mem"></a>[`Unified.Phases.signed_mem`](formal/Unified/PeakCombination.lean#L16) | [PeakCombination.lean · L16](formal/Unified/PeakCombination.lean#L16) |
| <a id="proof-unified-phases-coord_mem"></a>[`Unified.Phases.coord_mem`](formal/Unified/PeakCombination.lean#L22) | [PeakCombination.lean · L22](formal/Unified/PeakCombination.lean#L22) |
| <a id="proof-unified-phases-peak_mem"></a>[`Unified.Phases.peak_mem`](formal/Unified/PeakCombination.lean#L35) | [PeakCombination.lean · L35](formal/Unified/PeakCombination.lean#L35) |

### [FiniteTranslates](formal/Unified/FiniteTranslates.lean)

相位闭包的有限平移覆盖 · Finite coverings of phase closure by translations

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-phases-translate_nonpos"></a>[`Unified.Phases.translate_nonpos`](formal/Unified/FiniteTranslates.lean#L14) | [FiniteTranslates.lean · L14](formal/Unified/FiniteTranslates.lean#L14) |
| <a id="proof-unified-phases-impossible"></a>[`Unified.Phases.impossible`](formal/Unified/FiniteTranslates.lean#L28) | [FiniteTranslates.lean · L28](formal/Unified/FiniteTranslates.lean#L28) |

### [PhaseReduction](formal/Unified/PhaseReduction.lean)

从共振关系推出整条圆周可达闭包 · Entire circles in the closure from resonance relations

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-phases-reaches"></a>[`Unified.Phases.reaches`](formal/Unified/PhaseReduction.lean#L15) | [PhaseReduction.lean · L15](formal/Unified/PhaseReduction.lean#L15) |
| <a id="proof-unified-phases-product_form"></a>[`Unified.Phases.product_form`](formal/Unified/PhaseReduction.lean#L33) | [PhaseReduction.lean · L33](formal/Unified/PhaseReduction.lean#L33) |
| <a id="proof-unified-phases-transfer"></a>[`Unified.Phases.transfer`](formal/Unified/PhaseReduction.lean#L46) | [PhaseReduction.lean · L46](formal/Unified/PhaseReduction.lean#L46) |

### [Oscillations](formal/Unified/Oscillations.lean)

有界模态的实频率表示 · Real frequency representation of bounded modes

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-phases-solution"></a>[`Unified.Phases.solution`](formal/Unified/Oscillations.lean#L15) | [Oscillations.lean · L15](formal/Unified/Oscillations.lean#L15) |
| <a id="proof-unified-phases-pure_frequency"></a>[`Unified.Phases.pure_frequency`](formal/Unified/Oscillations.lean#L27) | [Oscillations.lean · L27](formal/Unified/Oscillations.lean#L27) |
| <a id="proof-unified-phases-expand"></a>[`Unified.Phases.expand`](formal/Unified/Oscillations.lean#L55) | [Oscillations.lean · L55](formal/Unified/Oscillations.lean#L55) |

### [MatrixPhases](formal/Unified/MatrixPhases.lean)

从相位空间恢复矩阵轨道 · Reconstruction of the matrix orbit from phases

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-phases-evaluate_cont"></a>[`Unified.Phases.evaluate_cont`](formal/Unified/MatrixPhases.lean#L21) | [MatrixPhases.lean · L21](formal/Unified/MatrixPhases.lean#L21) |
| <a id="proof-unified-phases-evaluation"></a>[`Unified.Phases.evaluation`](formal/Unified/MatrixPhases.lean#L25) | [MatrixPhases.lean · L25](formal/Unified/MatrixPhases.lean#L25) |
| <a id="proof-unified-phases-expansion"></a>[`Unified.Phases.expansion`](formal/Unified/MatrixPhases.lean#L29) | [MatrixPhases.lean · L29](formal/Unified/MatrixPhases.lean#L29) |
| <a id="proof-unified-phases-natural_cont"></a>[`Unified.Phases.natural_cont`](formal/Unified/MatrixPhases.lean#L42) | [MatrixPhases.lean · L42](formal/Unified/MatrixPhases.lean#L42) |
| <a id="proof-unified-phases-closed_level"></a>[`Unified.Phases.closed_level`](formal/Unified/MatrixPhases.lean#L49) | [MatrixPhases.lean · L49](formal/Unified/MatrixPhases.lean#L49) |
| <a id="proof-unified-phases-extend_level"></a>[`Unified.Phases.extend_level`](formal/Unified/MatrixPhases.lean#L64) | [MatrixPhases.lean · L64](formal/Unified/MatrixPhases.lean#L64) |

### [LogSection](formal/Unified/LogSection.lean)

对数解的限制、拼接与一致性 · Restriction, pasting and agreement of logarithmic sections

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-monodromy-uniform"></a>[`Unified.Monodromy.uniform`](formal/Unified/LogSection.lean#L26) | [LogSection.lean · L26](formal/Unified/LogSection.lean#L26) |
| <a id="proof-unified-monodromy-logsection-common"></a>[`Unified.Monodromy.LogSection.common`](formal/Unified/LogSection.lean#L39) | [LogSection.lean · L39](formal/Unified/LogSection.lean#L39) |
| <a id="proof-unified-monodromy-logsection-shrink"></a>[`Unified.Monodromy.LogSection.shrink`](formal/Unified/LogSection.lean#L47) | [LogSection.lean · L47](formal/Unified/LogSection.lean#L47) |
| <a id="proof-unified-monodromy-logsection-paste"></a>[`Unified.Monodromy.LogSection.paste`](formal/Unified/LogSection.lean#L50) | [LogSection.lean · L50](formal/Unified/LogSection.lean#L50) |

### [ConvexTubes](formal/Unified/ConvexTubes.lean)

凸参数域中线段周围的延拓邻域 · Continuation neighborhoods around segments in a convex domain

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-monodromy-thicken"></a>[`Unified.Monodromy.thicken`](formal/Unified/ConvexTubes.lean#L18) | [ConvexTubes.lean · L18](formal/Unified/ConvexTubes.lean#L18) |
| <a id="proof-unified-monodromy-slide"></a>[`Unified.Monodromy.slide`](formal/Unified/ConvexTubes.lean#L37) | [ConvexTubes.lean · L37](formal/Unified/ConvexTubes.lean#L37) |
| <a id="proof-unified-monodromy-radial"></a>[`Unified.Monodromy.radial`](formal/Unified/ConvexTubes.lean#L50) | [ConvexTubes.lean · L50](formal/Unified/ConvexTubes.lean#L50) |

### [ConvexLift](formal/Unified/ConvexLift.lean)

凸域上全纯对数的单值提升 · Single valued holomorphic lifting on convex domains

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-monodromy-lift_convex"></a>[`Unified.Monodromy.lift_convex`](formal/Unified/ConvexLift.lean#L16) | [ConvexLift.lean · L16](formal/Unified/ConvexLift.lean#L16) |
| <a id="proof-unified-monodromy-logsection-shift"></a>[`Unified.Monodromy.LogSection.shift`](formal/Unified/ConvexLift.lean#L35) | [ConvexLift.lean · L35](formal/Unified/ConvexLift.lean#L35) |
| <a id="proof-unified-monodromy-logsection-exp_common"></a>[`Unified.Monodromy.LogSection.exp_common`](formal/Unified/ConvexLift.lean#L42) | [ConvexLift.lean · L42](formal/Unified/ConvexLift.lean#L42) |

### [ContinuationChain](formal/Unified/ContinuationChain.lean)

有限图链、反向、平移与可达性 · Finite chains of charts, reversal, translation and reachability

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-monodromy-chain-symm"></a>[`Unified.Monodromy.Chain.symm`](formal/Unified/ContinuationChain.lean#L36) | [ContinuationChain.lean · L36](formal/Unified/ContinuationChain.lean#L36) |
| <a id="proof-unified-monodromy-chain-shift"></a>[`Unified.Monodromy.Chain.shift`](formal/Unified/ContinuationChain.lean#L42) | [ContinuationChain.lean · L42](formal/Unified/ContinuationChain.lean#L42) |
| <a id="proof-unified-monodromy-chain-target"></a>[`Unified.Monodromy.Chain.target`](formal/Unified/ContinuationChain.lean#L51) | [ContinuationChain.lean · L51](formal/Unified/ContinuationChain.lean#L51) |
| <a id="proof-unified-monodromy-agree_height"></a>[`Unified.Monodromy.agree_height`](formal/Unified/ContinuationChain.lean#L65) | [ContinuationChain.lean · L65](formal/Unified/ContinuationChain.lean#L65) |

### [EntropyPeriod](formal/Unified/EntropyPeriod.lean)

熵恒等式的传递与逐标号返回关系 · Transport of entropy identities and labelled return relations

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-monodromy-element-same"></a>[`Unified.Monodromy.Element.same`](formal/Unified/EntropyPeriod.lean#L26) | [EntropyPeriod.lean · L26](formal/Unified/EntropyPeriod.lean#L26) |
| <a id="proof-unified-monodromy-element-entropy_eq"></a>[`Unified.Monodromy.Element.entropy_eq`](formal/Unified/EntropyPeriod.lean#L32) | [EntropyPeriod.lean · L32](formal/Unified/EntropyPeriod.lean#L32) |
| <a id="proof-unified-monodromy-on_chart"></a>[`Unified.Monodromy.on_chart`](formal/Unified/EntropyPeriod.lean#L39) | [EntropyPeriod.lean · L39](formal/Unified/EntropyPeriod.lean#L39) |
| <a id="proof-unified-monodromy-chain-entropic"></a>[`Unified.Monodromy.Chain.entropic`](formal/Unified/EntropyPeriod.lean#L44) | [EntropyPeriod.lean · L44](formal/Unified/EntropyPeriod.lean#L44) |
| <a id="proof-unified-monodromy-period_relation"></a>[`Unified.Monodromy.period_relation`](formal/Unified/EntropyPeriod.lean#L56) | [EntropyPeriod.lean · L56](formal/Unified/EntropyPeriod.lean#L56) |

### [RegularDisks](formal/Unified/RegularDisks.lean)

正则圆盘上的延拓与初值 · Continuation and initial data on regular disks

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-monodromy-good-of_certificates"></a>[`Unified.Monodromy.Good.of_certificates`](formal/Unified/RegularDisks.lean#L25) | [RegularDisks.lean · L25](formal/Unified/RegularDisks.lean#L25) |
| <a id="proof-unified-monodromy-good-open_reg"></a>[`Unified.Monodromy.Good.open_reg`](formal/Unified/RegularDisks.lean#L29) | [RegularDisks.lean · L29](formal/Unified/RegularDisks.lean#L29) |
| <a id="proof-unified-monodromy-good-disk"></a>[`Unified.Monodromy.Good.disk`](formal/Unified/RegularDisks.lean#L32) | [RegularDisks.lean · L32](formal/Unified/RegularDisks.lean#L32) |
| <a id="proof-unified-monodromy-disk-element"></a>[`Unified.Monodromy.Disk.element`](formal/Unified/RegularDisks.lean#L40) | [RegularDisks.lean · L40](formal/Unified/RegularDisks.lean#L40) |
| <a id="proof-unified-monodromy-disk-step"></a>[`Unified.Monodromy.Disk.step`](formal/Unified/RegularDisks.lean#L45) | [RegularDisks.lean · L45](formal/Unified/RegularDisks.lean#L45) |

### [ReachableTuples](formal/Unified/ReachableTuples.lean)

正则纤维中可达根组的有限性 · Finiteness of reachable tuples in regular fibers

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-monodromy-along"></a>[`Unified.Monodromy.along`](formal/Unified/ReachableTuples.lean#L15) | [ReachableTuples.lean · L15](formal/Unified/ReachableTuples.lean#L15) |
| <a id="proof-unified-monodromy-accessible_finite"></a>[`Unified.Monodromy.accessible_finite`](formal/Unified/ReachableTuples.lean#L43) | [ReachableTuples.lean · L43](formal/Unified/ReachableTuples.lean#L43) |
| <a id="proof-unified-monodromy-mem_tuples"></a>[`Unified.Monodromy.mem_tuples`](formal/Unified/ReachableTuples.lean#L59) | [ReachableTuples.lean · L59](formal/Unified/ReachableTuples.lean#L59) |

### [TupleEnumeration](formal/Unified/TupleEnumeration.lean)

逐分支无重复枚举可达根组 · Enumeration of reachable tuples without repetitions

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-monodromy-region-frame"></a>[`Unified.Monodromy.Region.frame`](formal/Unified/TupleEnumeration.lean#L37) | [TupleEnumeration.lean · L37](formal/Unified/TupleEnumeration.lean#L37) |
| <a id="proof-unified-monodromy-frame-reached"></a>[`Unified.Monodromy.Frame.reached`](formal/Unified/TupleEnumeration.lean#L45) | [TupleEnumeration.lean · L45](formal/Unified/TupleEnumeration.lean#L45) |
| <a id="proof-unified-monodromy-frame-inj"></a>[`Unified.Monodromy.Frame.inj`](formal/Unified/TupleEnumeration.lean#L56) | [TupleEnumeration.lean · L56](formal/Unified/TupleEnumeration.lean#L56) |
| <a id="proof-unified-monodromy-frame-bij"></a>[`Unified.Monodromy.Frame.bij`](formal/Unified/TupleEnumeration.lean#L65) | [TupleEnumeration.lean · L65](formal/Unified/TupleEnumeration.lean#L65) |

### [ReachablePolynomial](formal/Unified/ReachablePolynomial.lean)

由可达乘积构造全纯首一多项式 · A holomorphic monic polynomial from reachable products

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-monodromy-monic_branches"></a>[`Unified.Monodromy.monic_branches`](formal/Unified/ReachablePolynomial.lean#L27) | [ReachablePolynomial.lean · L27](formal/Unified/ReachablePolynomial.lean#L27) |
| <a id="proof-unified-monodromy-atvalue_eq"></a>[`Unified.Monodromy.atValue_eq`](formal/Unified/ReachablePolynomial.lean#L30) | [ReachablePolynomial.lean · L30](formal/Unified/ReachablePolynomial.lean#L30) |
| <a id="proof-unified-monodromy-vanishes"></a>[`Unified.Monodromy.vanishes`](formal/Unified/ReachablePolynomial.lean#L34) | [ReachablePolynomial.lean · L34](formal/Unified/ReachablePolynomial.lean#L34) |
| <a id="proof-unified-monodromy-exponential"></a>[`Unified.Monodromy.exponential`](formal/Unified/ReachablePolynomial.lean#L40) | [ReachablePolynomial.lean · L40](formal/Unified/ReachablePolynomial.lean#L40) |
| <a id="proof-unified-monodromy-frame-formula"></a>[`Unified.Monodromy.Frame.formula`](formal/Unified/ReachablePolynomial.lean#L44) | [ReachablePolynomial.lean · L44](formal/Unified/ReachablePolynomial.lean#L44) |
| <a id="proof-unified-monodromy-analytic_value"></a>[`Unified.Monodromy.analytic_value`](formal/Unified/ReachablePolynomial.lean#L52) | [ReachablePolynomial.lean · L52](formal/Unified/ReachablePolynomial.lean#L52) |

### [FiniteReturn](formal/Unified/FiniteReturn.lean)

对数半平面上的有限次返回 · Finite returns on the logarithmic half-plane

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-monodromy-half_open"></a>[`Unified.Monodromy.half_open`](formal/Unified/FiniteReturn.lean#L17) | [FiniteReturn.lean · L17](formal/Unified/FiniteReturn.lean#L17) |
| <a id="proof-unified-monodromy-half_convex"></a>[`Unified.Monodromy.half_convex`](formal/Unified/FiniteReturn.lean#L19) | [FiniteReturn.lean · L19](formal/Unified/FiniteReturn.lean#L19) |
| <a id="proof-unified-monodromy-half_point"></a>[`Unified.Monodromy.half_point`](formal/Unified/FiniteReturn.lean#L21) | [FiniteReturn.lean · L21](formal/Unified/FiniteReturn.lean#L21) |
| <a id="proof-unified-monodromy-turn_mem"></a>[`Unified.Monodromy.turn_mem`](formal/Unified/FiniteReturn.lean#L26) | [FiniteReturn.lean · L26](formal/Unified/FiniteReturn.lean#L26) |
| <a id="proof-unified-monodromy-turn_exp"></a>[`Unified.Monodromy.turn_exp`](formal/Unified/FiniteReturn.lean#L30) | [FiniteReturn.lean · L30](formal/Unified/FiniteReturn.lean#L30) |
| <a id="proof-unified-monodromy-repeat_of_finite"></a>[`Unified.Monodromy.repeat_of_finite`](formal/Unified/FiniteReturn.lean#L36) | [FiniteReturn.lean · L36](formal/Unified/FiniteReturn.lean#L36) |
| <a id="proof-unified-monodromy-rotated"></a>[`Unified.Monodromy.rotated`](formal/Unified/FiniteReturn.lean#L47) | [FiniteReturn.lean · L47](formal/Unified/FiniteReturn.lean#L47) |
| <a id="proof-unified-monodromy-first_return"></a>[`Unified.Monodromy.first_return`](formal/Unified/FiniteReturn.lean#L55) | [FiniteReturn.lean · L55](formal/Unified/FiniteReturn.lean#L55) |
| <a id="proof-unified-monodromy-height_repeats"></a>[`Unified.Monodromy.height_repeats`](formal/Unified/FiniteReturn.lean#L74) | [FiniteReturn.lean · L74](formal/Unified/FiniteReturn.lean#L74) |

### [PowerDescent](formal/Unified/PowerDescent.lean)

周期解经幂覆盖降到穿孔圆盘 · Descent of periodic sections to the punctured disk under a power cover

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-monodromy-local_log"></a>[`Unified.Monodromy.local_log`](formal/Unified/PowerDescent.lean#L15) | [PowerDescent.lean · L15](formal/Unified/PowerDescent.lean#L15) |
| <a id="proof-unified-monodromy-repeats-on_exp"></a>[`Unified.Monodromy.Repeats.on_exp`](formal/Unified/PowerDescent.lean#L34) | [PowerDescent.lean · L34](formal/Unified/PowerDescent.lean#L34) |
| <a id="proof-unified-monodromy-log_small"></a>[`Unified.Monodromy.log_small`](formal/Unified/PowerDescent.lean#L54) | [PowerDescent.lean · L54](formal/Unified/PowerDescent.lean#L54) |
| <a id="proof-unified-monodromy-repeats-holomorphic"></a>[`Unified.Monodromy.Repeats.holomorphic`](formal/Unified/PowerDescent.lean#L64) | [PowerDescent.lean · L64](formal/Unified/PowerDescent.lean#L64) |

### [LogOrder](formal/Unified/LogOrder.lean)

绕行与亚纯零极阶的关系 · Winding, zeros and poles of meromorphic germs

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-monodromy-small_exp"></a>[`Unified.Monodromy.small_exp`](formal/Unified/LogOrder.lean#L15) | [LogOrder.lean · L15](formal/Unified/LogOrder.lean#L15) |
| <a id="proof-unified-monodromy-exp_constant"></a>[`Unified.Monodromy.exp_constant`](formal/Unified/LogOrder.lean#L22) | [LogOrder.lean · L22](formal/Unified/LogOrder.lean#L22) |
| <a id="proof-unified-monodromy-half_scale"></a>[`Unified.Monodromy.half_scale`](formal/Unified/LogOrder.lean#L39) | [LogOrder.lean · L39](formal/Unified/LogOrder.lean#L39) |
| <a id="proof-unified-monodromy-unit_log"></a>[`Unified.Monodromy.unit_log`](formal/Unified/LogOrder.lean#L45) | [LogOrder.lean · L45](formal/Unified/LogOrder.lean#L45) |
| <a id="proof-unified-monodromy-order_zero"></a>[`Unified.Monodromy.order_zero`](formal/Unified/LogOrder.lean#L50) | [LogOrder.lean · L50](formal/Unified/LogOrder.lean#L50) |

### [ScaledCauchy](formal/Unified/ScaledCauchy.lean)

缩放后的多项式根界 · Bounds on roots of scaled polynomials

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-monodromy-scaled_cauchy"></a>[`Unified.Monodromy.scaled_cauchy`](formal/Unified/ScaledCauchy.lean#L16) | [ScaledCauchy.lean · L16](formal/Unified/ScaledCauchy.lean#L16) |
| <a id="proof-unified-monodromy-scale_zero"></a>[`Unified.Monodromy.scale_zero`](formal/Unified/ScaledCauchy.lean#L34) | [ScaledCauchy.lean · L34](formal/Unified/ScaledCauchy.lean#L34) |
| <a id="proof-unified-monodromy-common_exponent"></a>[`Unified.Monodromy.common_exponent`](formal/Unified/ScaledCauchy.lean#L43) | [ScaledCauchy.lean · L43](formal/Unified/ScaledCauchy.lean#L43) |

### [MeromorphicRoots](formal/Unified/MeromorphicRoots.lean)

代数根在穿孔点的亚纯延拓 · Meromorphic extension of algebraic roots at punctures

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-monodromy-root_limit"></a>[`Unified.Monodromy.root_limit`](formal/Unified/MeromorphicRoots.lean#L14) | [MeromorphicRoots.lean · L14](formal/Unified/MeromorphicRoots.lean#L14) |
| <a id="proof-unified-monodromy-meromorphic_root"></a>[`Unified.Monodromy.meromorphic_root`](formal/Unified/MeromorphicRoots.lean#L39) | [MeromorphicRoots.lean · L39](formal/Unified/MeromorphicRoots.lean#L39) |
| <a id="proof-unified-monodromy-eval_meromorphic"></a>[`Unified.Monodromy.eval_meromorphic`](formal/Unified/MeromorphicRoots.lean#L56) | [MeromorphicRoots.lean · L56](formal/Unified/MeromorphicRoots.lean#L56) |
| <a id="proof-unified-monodromy-algebraic_pole"></a>[`Unified.Monodromy.algebraic_pole`](formal/Unified/MeromorphicRoots.lean#L64) | [MeromorphicRoots.lean · L64](formal/Unified/MeromorphicRoots.lean#L64) |

### [PunctureUnit](formal/Unified/PunctureUnit.lean)

幂覆盖上乘积的零阶与非零极限 · Order zero and a nonzero limit of the product on a power cover

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-monodromy-root_after_power"></a>[`Unified.Monodromy.root_after_power`](formal/Unified/PunctureUnit.lean#L16) | [PunctureUnit.lean · L16](formal/Unified/PunctureUnit.lean#L16) |
| <a id="proof-unified-monodromy-unit_after_power"></a>[`Unified.Monodromy.unit_after_power`](formal/Unified/PunctureUnit.lean#L34) | [PunctureUnit.lean · L34](formal/Unified/PunctureUnit.lean#L34) |
| <a id="proof-unified-monodromy-covered_unit"></a>[`Unified.Monodromy.covered_unit`](formal/Unified/PunctureUnit.lean#L52) | [PunctureUnit.lean · L52](formal/Unified/PunctureUnit.lean#L52) |

### [BranchLimits](formal/Unified/BranchLimits.lean)

从覆盖上的极限回到原参数 · Returning from limits on a cover to the original parameter

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-monodromy-pickroot_limit"></a>[`Unified.Monodromy.pickRoot_limit`](formal/Unified/BranchLimits.lean#L16) | [BranchLimits.lean · L16](formal/Unified/BranchLimits.lean#L16) |
| <a id="proof-unified-monodromy-selected_log"></a>[`Unified.Monodromy.selected_log`](formal/Unified/BranchLimits.lean#L31) | [BranchLimits.lean · L31](formal/Unified/BranchLimits.lean#L31) |
| <a id="proof-unified-monodromy-from_cover"></a>[`Unified.Monodromy.from_cover`](formal/Unified/BranchLimits.lean#L34) | [BranchLimits.lean · L34](formal/Unified/BranchLimits.lean#L34) |
| <a id="proof-unified-monodromy-puncture_limit"></a>[`Unified.Monodromy.puncture_limit`](formal/Unified/BranchLimits.lean#L51) | [BranchLimits.lean · L51](formal/Unified/BranchLimits.lean#L51) |

### [SphereExtension](formal/Unified/SphereExtension.lean)

有限点和无穷远处的延拓与常值性 · Extension at finite points and infinity and constancy on the sphere

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-monodromy-sphere"></a>[`Unified.Monodromy.sphere`](formal/Unified/SphereExtension.lean#L14) | [SphereExtension.lean · L14](formal/Unified/SphereExtension.lean#L14) |
| <a id="proof-unified-monodromy-finite_center"></a>[`Unified.Monodromy.finite_center`](formal/Unified/SphereExtension.lean#L41) | [SphereExtension.lean · L41](formal/Unified/SphereExtension.lean#L41) |
| <a id="proof-unified-monodromy-infinite_center"></a>[`Unified.Monodromy.infinite_center`](formal/Unified/SphereExtension.lean#L56) | [SphereExtension.lean · L56](formal/Unified/SphereExtension.lean#L56) |
| <a id="proof-unified-monodromy-value_constant"></a>[`Unified.Monodromy.value_constant`](formal/Unified/SphereExtension.lean#L69) | [SphereExtension.lean · L69](formal/Unified/SphereExtension.lean#L69) |

### [ClosedProducts](formal/Unified/ClosedProducts.lean)

全纯多项式恒定与可达乘积的恒定 · Constancy of the holomorphic polynomial and reachable monomials

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-monodromy-branchpoly_constant"></a>[`Unified.Monodromy.branchPoly_constant`](formal/Unified/ClosedProducts.lean#L17) | [ClosedProducts.lean · L17](formal/Unified/ClosedProducts.lean#L17) |
| <a id="proof-unified-monodromy-finite_choices"></a>[`Unified.Monodromy.finite_choices`](formal/Unified/ClosedProducts.lean#L21) | [ClosedProducts.lean · L21](formal/Unified/ClosedProducts.lean#L21) |
| <a id="proof-unified-monodromy-finite_constant"></a>[`Unified.Monodromy.finite_constant`](formal/Unified/ClosedProducts.lean#L30) | [ClosedProducts.lean · L30](formal/Unified/ClosedProducts.lean#L30) |
| <a id="proof-unified-monodromy-on_chain"></a>[`Unified.Monodromy.on_chain`](formal/Unified/ClosedProducts.lean#L42) | [ClosedProducts.lean · L42](formal/Unified/ClosedProducts.lean#L42) |
| <a id="proof-unified-monodromy-local_product"></a>[`Unified.Monodromy.local_product`](formal/Unified/ClosedProducts.lean#L57) | [ClosedProducts.lean · L57](formal/Unified/ClosedProducts.lean#L57) |

### [CircleElement](formal/Unified/CircleElement.lean)

实圆弧上的初始对数解与熵恒等式 · Initial logarithms and the entropy identity along a real arc

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-monodromy-angle_separate"></a>[`Unified.Monodromy.angle_separate`](formal/Unified/CircleElement.lean#L15) | [CircleElement.lean · L15](formal/Unified/CircleElement.lean#L15) |
| <a id="proof-unified-monodromy-angle_avoid"></a>[`Unified.Monodromy.angle_avoid`](formal/Unified/CircleElement.lean#L24) | [CircleElement.lean · L24](formal/Unified/CircleElement.lean#L24) |
| <a id="proof-unified-monodromy-angle_trans"></a>[`Unified.Monodromy.angle_trans`](formal/Unified/CircleElement.lean#L30) | [CircleElement.lean · L30](formal/Unified/CircleElement.lean#L30) |

### [StrictLogPairing](formal/Unified/StrictLogPairing.lean)

正实对数的严格单调性与配对 · Strict monotonicity and pairing of positive real logarithms

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-monodromy-log_pair"></a>[`Unified.Monodromy.log_pair`](formal/Unified/StrictLogPairing.lean#L14) | [StrictLogPairing.lean · L14](formal/Unified/StrictLogPairing.lean#L14) |
| <a id="proof-unified-monodromy-strict_pairing"></a>[`Unified.Monodromy.strict_pairing`](formal/Unified/StrictLogPairing.lean#L22) | [StrictLogPairing.lean · L22](formal/Unified/StrictLogPairing.lean#L22) |
| <a id="proof-unified-monodromy-log_total"></a>[`Unified.Monodromy.log_total`](formal/Unified/StrictLogPairing.lean#L33) | [StrictLogPairing.lean · L33](formal/Unified/StrictLogPairing.lean#L33) |
| <a id="proof-unified-monodromy-two_points"></a>[`Unified.Monodromy.two_points`](formal/Unified/StrictLogPairing.lean#L38) | [StrictLogPairing.lean · L38](formal/Unified/StrictLogPairing.lean#L38) |

### [CircleProducts](formal/Unified/CircleProducts.lean)

圆弧上的整数乘积和线性约束 · Integer products and linear constraints along an arc

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-monodromy-positive_arc"></a>[`Unified.Monodromy.positive_arc`](formal/Unified/CircleProducts.lean#L16) | [CircleProducts.lean · L16](formal/Unified/CircleProducts.lean#L16) |

### [MonodromyRigidity](formal/Unified/MonodromyRigidity.lean)

由返回关系及乘积推出正根刚性 · Positive root rigidity from returns and constant products

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-monodromy-rigidity"></a>[`Unified.Monodromy.rigidity`](formal/Unified/MonodromyRigidity.lean#L16) | [MonodromyRigidity.lean · L16](formal/Unified/MonodromyRigidity.lean#L16) |

### [LaurentCircle](formal/Unified/LaurentCircle.lean)

圆周的洛朗多项式表示和代数芽 · Laurent representation and algebraic germs of a circle

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-phases-arc_analytic"></a>[`Unified.Phases.arc_analytic`](formal/Unified/LaurentCircle.lean#L21) | [LaurentCircle.lean · L21](formal/Unified/LaurentCircle.lean#L21) |
| <a id="proof-unified-phases-arc_field"></a>[`Unified.Phases.arc_field`](formal/Unified/LaurentCircle.lean#L30) | [LaurentCircle.lean · L30](formal/Unified/LaurentCircle.lean#L30) |
| <a id="proof-unified-phases-circle_of"></a>[`Unified.Phases.circle_of`](formal/Unified/LaurentCircle.lean#L55) | [LaurentCircle.lean · L55](formal/Unified/LaurentCircle.lean#L55) |

### [EntropyCircles](formal/Unified/EntropyCircles.lean)

从圆周刚性返回轨道的幂和 · From circle rigidity to orbital power sums

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-phases-moments_of_circles"></a>[`Unified.Phases.moments_of_circles`](formal/Unified/EntropyCircles.lean#L19) | [EntropyCircles.lean · L19](formal/Unified/EntropyCircles.lean#L19) |
| <a id="proof-unified-phases-phase_moments"></a>[`Unified.Phases.phase_moments`](formal/Unified/EntropyCircles.lean#L31) | [EntropyCircles.lean · L31](formal/Unified/EntropyCircles.lean#L31) |
| <a id="proof-unified-phases-from_criterion"></a>[`Unified.Phases.from_criterion`](formal/Unified/EntropyCircles.lean#L43) | [EntropyCircles.lean · L43](formal/Unified/EntropyCircles.lean#L43) |

### [LoopOrbit](formal/Unified/LoopOrbit.lean)

用第二种圆周证明推出原轨道刚性 · The original orbit via the second circle argument

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-phases-monodromy_rigidity"></a>[`Unified.Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) | [LoopOrbit.lean · L18](formal/Unified/LoopOrbit.lean#L18) |
| <a id="proof-unified-phases-loop_rigidity"></a>[`Unified.Phases.loop_rigidity`](formal/Unified/LoopOrbit.lean#L23) | [LoopOrbit.lean · L23](formal/Unified/LoopOrbit.lean#L23) |

### [PathMonodromy](formal/Unified/PathMonodromy.lean)

延拓链等价于对数解空间中的道路 · Chains are equivalent to paths in the logarithmic solution space

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-monodromy-chain-regular"></a>[`Unified.Monodromy.Chain.regular`](formal/Unified/PathMonodromy.lean#L20) | [PathMonodromy.lean · L20](formal/Unified/PathMonodromy.lean#L20) |
| <a id="proof-unified-monodromy-chain-joined"></a>[`Unified.Monodromy.Chain.joined`](formal/Unified/PathMonodromy.lean#L26) | [PathMonodromy.lean · L26](formal/Unified/PathMonodromy.lean#L26) |
| <a id="proof-unified-monodromy-chain_of_joined"></a>[`Unified.Monodromy.chain_of_joined`](formal/Unified/PathMonodromy.lean#L41) | [PathMonodromy.lean · L41](formal/Unified/PathMonodromy.lean#L41) |
| <a id="proof-unified-monodromy-chain_iff_joined"></a>[`Unified.Monodromy.chain_iff_joined`](formal/Unified/PathMonodromy.lean#L52) | [PathMonodromy.lean · L52](formal/Unified/PathMonodromy.lean#L52) |
| <a id="proof-unified-monodromy-returns_iff"></a>[`Unified.Monodromy.returns_iff`](formal/Unified/PathMonodromy.lean#L56) | [PathMonodromy.lean · L56](formal/Unified/PathMonodromy.lean#L56) |

### [PathLifting](formal/Unified/PathLifting.lean)

连续正则路径上提升的存在性 · Existence of lifts along continuous regular paths

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-monodromy-liftto-forward"></a>[`Unified.Monodromy.LiftTo.forward`](formal/Unified/PathLifting.lean#L21) | [PathLifting.lean · L21](formal/Unified/PathLifting.lean#L21) |
| <a id="proof-unified-monodromy-liftto-move"></a>[`Unified.Monodromy.LiftTo.move`](formal/Unified/PathLifting.lean#L47) | [PathLifting.lean · L47](formal/Unified/PathLifting.lean#L47) |
| <a id="proof-unified-monodromy-path_lift"></a>[`Unified.Monodromy.path_lift`](formal/Unified/PathLifting.lean#L56) | [PathLifting.lean · L56](formal/Unified/PathLifting.lean#L56) |

### [UniquePathLift](formal/Unified/UniquePathLift.lean)

提升的唯一性与局部全纯解表示 · Uniqueness of lifts and representation by local holomorphic sections

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-monodromy-followslog-unique"></a>[`Unified.Monodromy.FollowsLog.unique`](formal/Unified/UniquePathLift.lean#L21) | [UniquePathLift.lean · L21](formal/Unified/UniquePathLift.lean#L21) |
| <a id="proof-unified-monodromy-followslog-germs"></a>[`Unified.Monodromy.FollowsLog.germs`](formal/Unified/UniquePathLift.lean#L37) | [UniquePathLift.lean · L37](formal/Unified/UniquePathLift.lean#L37) |
| <a id="proof-unified-monodromy-unique_path"></a>[`Unified.Monodromy.unique_path`](formal/Unified/UniquePathLift.lean#L52) | [UniquePathLift.lean · L52](formal/Unified/UniquePathLift.lean#L52) |

### [PaperOrbit](formal/Unified/PaperOrbit.lean)

核对定理 28–33 的完整命题 · Statement checks for Theorems 28–33

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-paper-t28"></a>[`Unified.Paper.T28`](formal/Unified/PaperOrbit.lean#L22) | [PaperOrbit.lean · L22](formal/Unified/PaperOrbit.lean#L22) |
| <a id="proof-unified-paper-t29"></a>[`Unified.Paper.T29`](formal/Unified/PaperOrbit.lean#L34) | [PaperOrbit.lean · L34](formal/Unified/PaperOrbit.lean#L34) |
| <a id="proof-unified-paper-t30"></a>[`Unified.Paper.T30`](formal/Unified/PaperOrbit.lean#L42) | [PaperOrbit.lean · L42](formal/Unified/PaperOrbit.lean#L42) |
| <a id="proof-unified-paper-t31"></a>[`Unified.Paper.T31`](formal/Unified/PaperOrbit.lean#L51) | [PaperOrbit.lean · L51](formal/Unified/PaperOrbit.lean#L51) |
| <a id="proof-unified-paper-t32"></a>[`Unified.Paper.T32`](formal/Unified/PaperOrbit.lean#L60) | [PaperOrbit.lean · L60](formal/Unified/PaperOrbit.lean#L60) |
| <a id="proof-unified-paper-t33"></a>[`Unified.Paper.T33`](formal/Unified/PaperOrbit.lean#L65) | [PaperOrbit.lean · L65](formal/Unified/PaperOrbit.lean#L65) |
| <a id="proof-unified-paper-velocity_hermitian"></a>[`Unified.Paper.velocity_hermitian`](formal/Unified/PaperOrbit.lean#L83) | [PaperOrbit.lean · L83](formal/Unified/PaperOrbit.lean#L83) |
| <a id="proof-unified-paper-drift_trace"></a>[`Unified.Paper.drift_trace`](formal/Unified/PaperOrbit.lean#L96) | [PaperOrbit.lean · L96](formal/Unified/PaperOrbit.lean#L96) |
| <a id="proof-unified-paper-full_trace_iff"></a>[`Unified.Paper.full_trace_iff`](formal/Unified/PaperOrbit.lean#L104) | [PaperOrbit.lean · L104](formal/Unified/PaperOrbit.lean#L104) |
| <a id="proof-unified-paper-t28_source"></a>[`Unified.Paper.T28_source`](formal/Unified/PaperOrbit.lean#L111) | [PaperOrbit.lean · L111](formal/Unified/PaperOrbit.lean#L111) |
| <a id="proof-unified-paper-t28_compact"></a>[`Unified.Paper.T28_compact`](formal/Unified/PaperOrbit.lean#L127) | [PaperOrbit.lean · L127](formal/Unified/PaperOrbit.lean#L127) |

### [MomentPolynomials](formal/Unified/MomentPolynomials.lean)

实亚纯系数多项式及其标量配对 · Polynomial expressions with meromorphic coefficients and their pairings

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-splitting-expr-base"></a>[`Unified.Splitting.Expr.base`](formal/Unified/MomentPolynomials.lean#L25) | [MomentPolynomials.lean · L25](formal/Unified/MomentPolynomials.lean#L25) |
| <a id="proof-unified-splitting-expr-mul"></a>[`Unified.Splitting.Expr.mul`](formal/Unified/MomentPolynomials.lean#L28) | [MomentPolynomials.lean · L28](formal/Unified/MomentPolynomials.lean#L28) |
| <a id="proof-unified-splitting-expr-sub"></a>[`Unified.Splitting.Expr.sub`](formal/Unified/MomentPolynomials.lean#L36) | [MomentPolynomials.lean · L36](formal/Unified/MomentPolynomials.lean#L36) |
| <a id="proof-unified-splitting-expr-sum"></a>[`Unified.Splitting.Expr.sum`](formal/Unified/MomentPolynomials.lean#L40) | [MomentPolynomials.lean · L40](formal/Unified/MomentPolynomials.lean#L40) |
| <a id="proof-unified-splitting-expr-same"></a>[`Unified.Splitting.Expr.same`](formal/Unified/MomentPolynomials.lean#L49) | [MomentPolynomials.lean · L49](formal/Unified/MomentPolynomials.lean#L49) |
| <a id="proof-unified-splitting-expr-eval"></a>[`Unified.Splitting.Expr.eval`](formal/Unified/MomentPolynomials.lean#L56) | [MomentPolynomials.lean · L56](formal/Unified/MomentPolynomials.lean#L56) |
| <a id="proof-unified-splitting-expr-trace"></a>[`Unified.Splitting.Expr.trace`](formal/Unified/MomentPolynomials.lean#L69) | [MomentPolynomials.lean · L69](formal/Unified/MomentPolynomials.lean#L69) |
| <a id="proof-unified-splitting-expr-pairing"></a>[`Unified.Splitting.Expr.pairing`](formal/Unified/MomentPolynomials.lean#L93) | [MomentPolynomials.lean · L93](formal/Unified/MomentPolynomials.lean#L93) |
| <a id="proof-unified-splitting-self_nonneg"></a>[`Unified.Splitting.self_nonneg`](formal/Unified/MomentPolynomials.lean#L96) | [MomentPolynomials.lean · L96](formal/Unified/MomentPolynomials.lean#L96) |
| <a id="proof-unified-splitting-self_zero"></a>[`Unified.Splitting.self_zero`](formal/Unified/MomentPolynomials.lean#L99) | [MomentPolynomials.lean · L99](formal/Unified/MomentPolynomials.lean#L99) |

### [RealNormOrder](formal/Unified/RealNormOrder.lean)

平方范数的偶阶和归一化 · Even order and normalization of the squared norm

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-splitting-even_order"></a>[`Unified.Splitting.even_order`](formal/Unified/RealNormOrder.lean#L15) | [RealNormOrder.lean · L15](formal/Unified/RealNormOrder.lean#L15) |
| <a id="proof-unified-splitting-normal-ne"></a>[`Unified.Splitting.Normal.ne`](formal/Unified/RealNormOrder.lean#L44) | [RealNormOrder.lean · L44](formal/Unified/RealNormOrder.lean#L44) |
| <a id="proof-unified-splitting-normalize"></a>[`Unified.Splitting.normalize`](formal/Unified/RealNormOrder.lean#L48) | [RealNormOrder.lean · L48](formal/Unified/RealNormOrder.lean#L48) |

### [OrthogonalFamily](formal/Unified/OrthogonalFamily.lean)

单点维数界与最大正交表达式族 · Dimension bound at one point and maximal orthogonal families

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-splitting-frame-regular"></a>[`Unified.Splitting.Frame.regular`](formal/Unified/OrthogonalFamily.lean#L22) | [OrthogonalFamily.lean · L22](formal/Unified/OrthogonalFamily.lean#L22) |
| <a id="proof-unified-splitting-frame-bound"></a>[`Unified.Splitting.Frame.bound`](formal/Unified/OrthogonalFamily.lean#L29) | [OrthogonalFamily.lean · L29](formal/Unified/OrthogonalFamily.lean#L29) |
| <a id="proof-unified-splitting-frame-enlarge"></a>[`Unified.Splitting.Frame.enlarge`](formal/Unified/OrthogonalFamily.lean#L50) | [OrthogonalFamily.lean · L50](formal/Unified/OrthogonalFamily.lean#L50) |
| <a id="proof-unified-splitting-maximal"></a>[`Unified.Splitting.maximal`](formal/Unified/OrthogonalFamily.lean#L74) | [OrthogonalFamily.lean · L74](formal/Unified/OrthogonalFamily.lean#L74) |

### [MomentProjection](formal/Unified/MomentProjection.lean)

投影恒等式与逐项乘法的交换 · Projection identities and commutation with entrywise multiplication

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-splitting-frame-project_expr"></a>[`Unified.Splitting.Frame.project_expr`](formal/Unified/MomentProjection.lean#L19) | [MomentProjection.lean · L19](formal/Unified/MomentProjection.lean#L19) |
| <a id="proof-unified-splitting-frame-projects"></a>[`Unified.Splitting.Frame.projects`](formal/Unified/MomentProjection.lean#L26) | [MomentProjection.lean · L26](formal/Unified/MomentProjection.lean#L26) |
| <a id="proof-unified-splitting-weighted_symm"></a>[`Unified.Splitting.weighted_symm`](formal/Unified/MomentProjection.lean#L50) | [MomentProjection.lean · L50](formal/Unified/MomentProjection.lean#L50) |
| <a id="proof-unified-splitting-kernel_product"></a>[`Unified.Splitting.kernel_product`](formal/Unified/MomentProjection.lean#L53) | [MomentProjection.lean · L53](formal/Unified/MomentProjection.lean#L53) |
| <a id="proof-unified-splitting-frame-commutes"></a>[`Unified.Splitting.Frame.commutes`](formal/Unified/MomentProjection.lean#L65) | [MomentProjection.lean · L65](formal/Unified/MomentProjection.lean#L65) |

### [LimitingFrame](formal/Unified/LimitingFrame.lean)

超滤子上的共同极限与正质量 · Simultaneous ultrafilter limits and positive limiting mass

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-splitting-refine_samples"></a>[`Unified.Splitting.refine_samples`](formal/Unified/LimitingFrame.lean#L16) | [LimitingFrame.lean · L16](formal/Unified/LimitingFrame.lean#L16) |
| <a id="proof-unified-splitting-tuple_limit"></a>[`Unified.Splitting.tuple_limit`](formal/Unified/LimitingFrame.lean#L23) | [LimitingFrame.lean · L23](formal/Unified/LimitingFrame.lean#L23) |
| <a id="proof-unified-splitting-base_limit"></a>[`Unified.Splitting.base_limit`](formal/Unified/LimitingFrame.lean#L45) | [LimitingFrame.lean · L45](formal/Unified/LimitingFrame.lean#L45) |
| <a id="proof-unified-splitting-frame-limits"></a>[`Unified.Splitting.Frame.limits`](formal/Unified/LimitingFrame.lean#L53) | [LimitingFrame.lean · L53](formal/Unified/LimitingFrame.lean#L53) |
| <a id="proof-unified-splitting-pair_limit"></a>[`Unified.Splitting.pair_limit`](formal/Unified/LimitingFrame.lean#L66) | [LimitingFrame.lean · L66](formal/Unified/LimitingFrame.lean#L66) |
| <a id="proof-unified-splitting-frame-mass_pos"></a>[`Unified.Splitting.Frame.mass_pos`](formal/Unified/LimitingFrame.lean#L72) | [LimitingFrame.lean · L72](formal/Unified/LimitingFrame.lean#L72) |

### [ProjectionBlocks](formal/Unified/ProjectionBlocks.lean)

投影固定常数列并识别极限重合块 · Fixing the constant vector and identifying limiting blocks

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-splitting-frame-support"></a>[`Unified.Splitting.Frame.support`](formal/Unified/ProjectionBlocks.lean#L16) | [ProjectionBlocks.lean · L16](formal/Unified/ProjectionBlocks.lean#L16) |
| <a id="proof-unified-splitting-frame-blocks"></a>[`Unified.Splitting.Frame.blocks`](formal/Unified/ProjectionBlocks.lean#L39) | [ProjectionBlocks.lean · L39](formal/Unified/ProjectionBlocks.lean#L39) |

### [SeparatingTuple](formal/Unified/SeparatingTuple.lean)

有限线性组合区分所有极限块 · Separating limiting blocks by a finite linear combination

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-splitting-combine"></a>[`Unified.Splitting.combine`](formal/Unified/SeparatingTuple.lean#L14) | [SeparatingTuple.lean · L14](formal/Unified/SeparatingTuple.lean#L14) |
| <a id="proof-unified-splitting-compress"></a>[`Unified.Splitting.compress`](formal/Unified/SeparatingTuple.lean#L29) | [SeparatingTuple.lean · L29](formal/Unified/SeparatingTuple.lean#L29) |
| <a id="proof-unified-splitting-separator"></a>[`Unified.Splitting.separator`](formal/Unified/SeparatingTuple.lean#L51) | [SeparatingTuple.lean · L51](formal/Unified/SeparatingTuple.lean#L51) |

### [SampleChart](formal/Unified/SampleChart.lean)

由有限极限消除极点并反演局部坐标 · Removing poles by finite limits and inverting local coordinates

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-splitting-remove_pole"></a>[`Unified.Splitting.remove_pole`](formal/Unified/SampleChart.lean#L15) | [SampleChart.lean · L15](formal/Unified/SampleChart.lean#L15) |
| <a id="proof-unified-splitting-inverse_chart"></a>[`Unified.Splitting.inverse_chart`](formal/Unified/SampleChart.lean#L35) | [SampleChart.lean · L35](formal/Unified/SampleChart.lean#L35) |

### [SampleSplitting](formal/Unified/SampleSplitting.lean)

两次解析标号相减恢复原分量 · Recovering the original entries by subtracting two analytic lifts

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-splitting-separated_branches"></a>[`Unified.Splitting.separated_branches`](formal/Unified/SampleSplitting.lean#L15) | [SampleSplitting.lean · L15](formal/Unified/SampleSplitting.lean#L15) |
| <a id="proof-unified-splitting-split_samples"></a>[`Unified.Splitting.split_samples`](formal/Unified/SampleSplitting.lean#L45) | [SampleSplitting.lean · L45](formal/Unified/SampleSplitting.lean#L45) |

### [AnalyticSplitting](formal/Unified/AnalyticSplitting.lean)

同一邻域的解析分解与全部重数 · Analytic splitting on a common neighborhood with full multiplicities

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-splitting-analytic_splitting"></a>[`Unified.Splitting.analytic_splitting`](formal/Unified/AnalyticSplitting.lean#L15) | [AnalyticSplitting.lean · L15](formal/Unified/AnalyticSplitting.lean#L15) |
| <a id="proof-unified-splitting-local_spectrum"></a>[`Unified.Splitting.local_spectrum`](formal/Unified/AnalyticSplitting.lean#L32) | [AnalyticSplitting.lean · L32](formal/Unified/AnalyticSplitting.lean#L32) |
| <a id="proof-unified-splitting-locate"></a>[`Unified.Splitting.locate`](formal/Unified/AnalyticSplitting.lean#L39) | [AnalyticSplitting.lean · L39](formal/Unified/AnalyticSplitting.lean#L39) |

### [LogSingularGerm](formal/Unified/LogSingularGerm.lean)

亚纯函数无法在聚集样本上等于对数 · A meromorphic function cannot match the logarithm on accumulating samples

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-splitting-log_obstruction"></a>[`Unified.Splitting.log_obstruction`](formal/Unified/LogSingularGerm.lean#L18) | [LogSingularGerm.lean · L18](formal/Unified/LogSingularGerm.lean#L18) |
| <a id="proof-unified-splitting-log_coefficients"></a>[`Unified.Splitting.log_coefficients`](formal/Unified/LogSingularGerm.lean#L46) | [LogSingularGerm.lean · L46](formal/Unified/LogSingularGerm.lean#L46) |

### [RankEntropy](formal/Unified/RankEntropy.lean)

秩变化处的熵展开和零项固定 · Entropy expansion and fixed zeros at a possible rank change

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-splitting-log_term"></a>[`Unified.Splitting.log_term`](formal/Unified/RankEntropy.lean#L16) | [RankEntropy.lean · L16](formal/Unified/RankEntropy.lean#L16) |
| <a id="proof-unified-splitting-fixed_zeros"></a>[`Unified.Splitting.fixed_zeros`](formal/Unified/RankEntropy.lean#L43) | [RankEntropy.lean · L43](formal/Unified/RankEntropy.lean#L43) |

### [OrbitLevelSets](formal/Unified/OrbitLevelSets.lean)

有限聚点刚性与紧集内水平集有限性 · Rigidity at a finite accumulation point and finite fibers on compact sets

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-entropyorbit-accumulating_natural"></a>[`Unified.EntropyOrbit.accumulating_natural`](formal/Unified/OrbitLevelSets.lean#L18) | [OrbitLevelSets.lean · L18](formal/Unified/OrbitLevelSets.lean#L18) |
| <a id="proof-unified-entropyorbit-accumulating"></a>[`Unified.EntropyOrbit.accumulating`](formal/Unified/OrbitLevelSets.lean#L58) | [OrbitLevelSets.lean · L58](formal/Unified/OrbitLevelSets.lean#L58) |
| <a id="proof-unified-entropyorbit-finite_on_compact"></a>[`Unified.EntropyOrbit.finite_on_compact`](formal/Unified/OrbitLevelSets.lean#L69) | [OrbitLevelSets.lean · L69](formal/Unified/OrbitLevelSets.lean#L69) |

### [PaperSamples](formal/Unified/PaperSamples.lean)

核对定理 34–36 与无界返回反例 · Statement checks for Theorems 34–36 with unbounded recurrence

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-paper-t34"></a>[`Unified.Paper.T34`](formal/Unified/PaperSamples.lean#L16) | [PaperSamples.lean · L16](formal/Unified/PaperSamples.lean#L16) |
| <a id="proof-unified-paper-t35"></a>[`Unified.Paper.T35`](formal/Unified/PaperSamples.lean#L21) | [PaperSamples.lean · L21](formal/Unified/PaperSamples.lean#L21) |
| <a id="proof-unified-paper-t36"></a>[`Unified.Paper.T36`](formal/Unified/PaperSamples.lean#L31) | [PaperSamples.lean · L31](formal/Unified/PaperSamples.lean#L31) |

### [ConstantExponent](formal/Unified/ConstantExponent.lean)

恒定乘积反推返回正交性 · Constant products imply orthogonality to returns

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-monodromy-constant_height"></a>[`Unified.Monodromy.constant_height`](formal/Unified/ConstantExponent.lean#L21) | [ConstantExponent.lean · L21](formal/Unified/ConstantExponent.lean#L21) |
| <a id="proof-unified-monodromy-chain-fixed"></a>[`Unified.Monodromy.Chain.fixed`](formal/Unified/ConstantExponent.lean#L40) | [ConstantExponent.lean · L40](formal/Unified/ConstantExponent.lean#L40) |
| <a id="proof-unified-monodromy-annihilates_of_constant"></a>[`Unified.Monodromy.annihilates_of_constant`](formal/Unified/ConstantExponent.lean#L56) | [ConstantExponent.lean · L56](formal/Unified/ConstantExponent.lean#L56) |
| <a id="proof-unified-monodromy-constant_iff"></a>[`Unified.Monodromy.constant_iff`](formal/Unified/ConstantExponent.lean#L71) | [ConstantExponent.lean · L71](formal/Unified/ConstantExponent.lean#L71) |

### [IntegralOrthogonal](formal/Unified/IntegralOrthogonal.lean)

整数向量生成的实空间及其正交补 · Real spans of integer vectors and their orthogonal complements

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-integralspace-orthogonality"></a>[`Unified.IntegralSpace.orthogonality`](formal/Unified/IntegralOrthogonal.lean#L39) | [IntegralOrthogonal.lean · L39](formal/Unified/IntegralOrthogonal.lean#L39) |
| <a id="proof-unified-integralspace-lattice"></a>[`Unified.IntegralSpace.lattice`](formal/Unified/IntegralOrthogonal.lean#L58) | [IntegralOrthogonal.lean · L58](formal/Unified/IntegralOrthogonal.lean#L58) |
| <a id="proof-unified-integralspace-integral_span"></a>[`Unified.IntegralSpace.integral_span`](formal/Unified/IntegralOrthogonal.lean#L68) | [IntegralOrthogonal.lean · L68](formal/Unified/IntegralOrthogonal.lean#L68) |
| <a id="proof-unified-integralspace-finite_basis"></a>[`Unified.IntegralSpace.finite_basis`](formal/Unified/IntegralOrthogonal.lean#L86) | [IntegralOrthogonal.lean · L86](formal/Unified/IntegralOrthogonal.lean#L86) |

### [PeriodPairing](formal/Unified/PeriodPairing.lean)

正根的乘积约束与对数差 · Monomial constraints and logarithm differences for positive roots

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-integralspace-twice"></a>[`Unified.IntegralSpace.twice`](formal/Unified/PeriodPairing.lean#L16) | [PeriodPairing.lean · L16](formal/Unified/PeriodPairing.lean#L16) |
| <a id="proof-unified-integralspace-log_difference"></a>[`Unified.IntegralSpace.log_difference`](formal/Unified/PeriodPairing.lean#L35) | [PeriodPairing.lean · L35](formal/Unified/PeriodPairing.lean#L35) |
| <a id="proof-unified-integralspace-separate"></a>[`Unified.IntegralSpace.separate`](formal/Unified/PeriodPairing.lean#L45) | [PeriodPairing.lean · L45](formal/Unified/PeriodPairing.lean#L45) |

### [PeriodSpace](formal/Unified/PeriodSpace.lean)

周期空间、恒定指数与正实点的局部唯一性 · Period spaces, constant exponents and local uniqueness of positive tuples

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-monodromy-exponents_exact"></a>[`Unified.Monodromy.exponents_exact`](formal/Unified/PeriodSpace.lean#L23) | [PeriodSpace.lean · L23](formal/Unified/PeriodSpace.lean#L23) |
| <a id="proof-unified-monodromy-spaces_exact"></a>[`Unified.Monodromy.spaces_exact`](formal/Unified/PeriodSpace.lean#L27) | [PeriodSpace.lean · L27](formal/Unified/PeriodSpace.lean#L27) |
| <a id="proof-unified-monodromy-simultaneous_relations"></a>[`Unified.Monodromy.simultaneous_relations`](formal/Unified/PeriodSpace.lean#L31) | [PeriodSpace.lean · L31](formal/Unified/PeriodSpace.lean#L31) |
| <a id="proof-unified-monodromy-simultaneous_products"></a>[`Unified.Monodromy.simultaneous_products`](formal/Unified/PeriodSpace.lean#L41) | [PeriodSpace.lean · L41](formal/Unified/PeriodSpace.lean#L41) |
| <a id="proof-unified-monodromy-real_perp"></a>[`Unified.Monodromy.real_perp`](formal/Unified/PeriodSpace.lean#L51) | [PeriodSpace.lean · L51](formal/Unified/PeriodSpace.lean#L51) |
| <a id="proof-unified-monodromy-positive_points"></a>[`Unified.Monodromy.positive_points`](formal/Unified/PeriodSpace.lean#L60) | [PeriodSpace.lean · L60](formal/Unified/PeriodSpace.lean#L60) |

### [PositiveReturn](formal/Unified/PositiveReturn.lean)

传递线性关系并比较同一道路分支的正实端点 · Transport of relations and comparison of positive endpoints in a path component

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-monodromy-chain-relation"></a>[`Unified.Monodromy.Chain.relation`](formal/Unified/PositiveReturn.lean#L19) | [PositiveReturn.lean · L19](formal/Unified/PositiveReturn.lean#L19) |
| <a id="proof-unified-monodromy-endpoint_perp"></a>[`Unified.Monodromy.endpoint_perp`](formal/Unified/PositiveReturn.lean#L35) | [PositiveReturn.lean · L35](formal/Unified/PositiveReturn.lean#L35) |
| <a id="proof-unified-monodromy-positive_connected"></a>[`Unified.Monodromy.positive_connected`](formal/Unified/PositiveReturn.lean#L48) | [PositiveReturn.lean · L48](formal/Unified/PositiveReturn.lean#L48) |

### [PaperPeriods](formal/Unified/PaperPeriods.lean)

核对定理 37–38 的精确周期与端点命题 · Statement checks for the period and endpoint results of Theorems 37–38

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-paper-t37"></a>[`Unified.Paper.T37`](formal/Unified/PaperPeriods.lean#L16) | [PaperPeriods.lean · L16](formal/Unified/PaperPeriods.lean#L16) |
| <a id="proof-unified-paper-t38"></a>[`Unified.Paper.T38`](formal/Unified/PaperPeriods.lean#L29) | [PaperPeriods.lean · L29](formal/Unified/PaperPeriods.lean#L29) |

## 两篇原稿的结论 · 65 selected upstream results

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-symmetryorder-kraus-three_probe"></a>[`SymmetryOrder.Kraus.three_probe`](formal/SymmetryOrder/Core.lean#L213) | [Core.lean · L213](formal/SymmetryOrder/Core.lean#L213) |
| <a id="proof-symmetryorder-kraus-normalized_three_probe"></a>[`SymmetryOrder.Kraus.normalized_three_probe`](formal/SymmetryOrder/Core.lean#L262) | [Core.lean · L262](formal/SymmetryOrder/Core.lean#L262) |
| <a id="proof-symmetryorder-kraus-transition_doubly"></a>[`SymmetryOrder.Kraus.transition_doubly`](formal/SymmetryOrder/Core.lean#L656) | [Core.lean · L656](formal/SymmetryOrder/Core.lean#L656) |
| <a id="proof-symmetryorder-kraus-spectrum_map"></a>[`SymmetryOrder.Kraus.spectrum_map`](formal/SymmetryOrder/Core.lean#L691) | [Core.lean · L691](formal/SymmetryOrder/Core.lean#L691) |
| <a id="proof-symmetryorder-prediction-trial-range"></a>[`SymmetryOrder.Prediction.Trial.range`](formal/SymmetryOrder/Prediction/Risk.lean#L57) | [Risk.lean · L57](formal/SymmetryOrder/Prediction/Risk.lean#L57) |
| <a id="proof-symmetryorder-prediction-trial-residual_gain"></a>[`SymmetryOrder.Prediction.Trial.residual_gain`](formal/SymmetryOrder/Prediction/Risk.lean#L65) | [Risk.lean · L65](formal/SymmetryOrder/Prediction/Risk.lean#L65) |
| <a id="proof-symmetryorder-prediction-trial-best_residual"></a>[`SymmetryOrder.Prediction.Trial.best_residual`](formal/SymmetryOrder/Prediction/Risk.lean#L70) | [Risk.lean · L70](formal/SymmetryOrder/Prediction/Risk.lean#L70) |
| <a id="proof-symmetryorder-prediction-trial-decompose"></a>[`SymmetryOrder.Prediction.Trial.decompose`](formal/SymmetryOrder/Prediction/Risk.lean#L113) | [Risk.lean · L113](formal/SymmetryOrder/Prediction/Risk.lean#L113) |
| <a id="proof-symmetryorder-prediction-trial-unit"></a>[`SymmetryOrder.Prediction.Trial.unit`](formal/SymmetryOrder/Prediction/Risk.lean#L115) | [Risk.lean · L115](formal/SymmetryOrder/Prediction/Risk.lean#L115) |
| <a id="proof-symmetryorder-prediction-state-quantum"></a>[`SymmetryOrder.Prediction.State.quantum`](formal/SymmetryOrder/Prediction/States.lean#L121) | [States.lean · L121](formal/SymmetryOrder/Prediction/States.lean#L121) |
| <a id="proof-symmetryorder-prediction-matrixstates-criterion"></a>[`SymmetryOrder.Prediction.MatrixStates.criterion`](formal/SymmetryOrder/Prediction/ThreeStates.lean#L28) | [ThreeStates.lean · L28](formal/SymmetryOrder/Prediction/ThreeStates.lean#L28) |
| <a id="proof-symmetryorder-prediction-matrixstates-physical_readings"></a>[`SymmetryOrder.Prediction.MatrixStates.physical_readings`](formal/SymmetryOrder/Prediction/ThreeStates.lean#L49) | [ThreeStates.lean · L49](formal/SymmetryOrder/Prediction/ThreeStates.lean#L49) |
| <a id="proof-symmetryorder-kraus-representation"></a>[`SymmetryOrder.Kraus.representation`](formal/SymmetryOrder/Quantum/Choi.lean#L63) | [Choi.lean · L63](formal/SymmetryOrder/Quantum/Choi.lean#L63) |
| <a id="proof-symmetryorder-kraus-detector_spectrum"></a>[`SymmetryOrder.Kraus.detector_spectrum`](formal/SymmetryOrder/Quantum/Exact.lean#L75) | [Exact.lean · L75](formal/SymmetryOrder/Quantum/Exact.lean#L75) |
| <a id="proof-symmetryorder-kraus-three_iff"></a>[`SymmetryOrder.Kraus.three_iff`](formal/SymmetryOrder/Quantum/Exact.lean#L109) | [Exact.lean · L109](formal/SymmetryOrder/Quantum/Exact.lean#L109) |
| <a id="proof-symmetryorder-kraus-align"></a>[`SymmetryOrder.Kraus.align`](formal/SymmetryOrder/Quantum/Spectral.lean#L20) | [Spectral.lean · L20](formal/SymmetryOrder/Quantum/Spectral.lean#L20) |
| <a id="proof-symmetryorder-kraus-spectral"></a>[`SymmetryOrder.Kraus.spectral`](formal/SymmetryOrder/Quantum/Spectral.lean#L76) | [Spectral.lean · L76](formal/SymmetryOrder/Quantum/Spectral.lean#L76) |
| <a id="proof-symmetryorder-kraus-spectrum_diagonal"></a>[`SymmetryOrder.Kraus.spectrum_diagonal`](formal/SymmetryOrder/Quantum/Spectral.lean#L97) | [Spectral.lean · L97](formal/SymmetryOrder/Quantum/Spectral.lean#L97) |
| <a id="proof-symmetryorder-kraus-mixed_spectrum"></a>[`SymmetryOrder.Kraus.mixed_spectrum`](formal/SymmetryOrder/Quantum/Spectral.lean#L100) | [Spectral.lean · L100](formal/SymmetryOrder/Quantum/Spectral.lean#L100) |
| <a id="proof-symmetryorder-kraus-plus_state"></a>[`SymmetryOrder.Kraus.plus_state`](formal/SymmetryOrder/Quantum/Spectral.lean#L113) | [Spectral.lean · L113](formal/SymmetryOrder/Quantum/Spectral.lean#L113) |
| <a id="proof-symmetryorderlaw-closure_trials"></a>[`SymmetryOrderLaw.closure_trials`](formal/SymmetryOrderLaw/Approximation.lean#L28) | [Approximation.lean · L28](formal/SymmetryOrderLaw/Approximation.lean#L28) |
| <a id="proof-symmetryorderlaw-closure_complete"></a>[`SymmetryOrderLaw.closure_complete`](formal/SymmetryOrderLaw/Approximation.lean#L52) | [Approximation.lean · L52](formal/SymmetryOrderLaw/Approximation.lean#L52) |
| <a id="proof-symmetryorderlaw-branch_rate_zero"></a>[`SymmetryOrderLaw.branch_rate_zero`](formal/SymmetryOrderLaw/Branches.lean#L41) | [Branches.lean · L41](formal/SymmetryOrderLaw/Branches.lean#L41) |
| <a id="proof-symmetryorderlaw-isospectral"></a>[`SymmetryOrderLaw.isospectral`](formal/SymmetryOrderLaw/Conservation.lean#L84) | [Conservation.lean · L84](formal/SymmetryOrderLaw/Conservation.lean#L84) |
| <a id="proof-symmetryorderlaw-tohs_reading"></a>[`SymmetryOrderLaw.toHS_reading`](formal/SymmetryOrderLaw/Density.lean#L40) | [Density.lean · L40](formal/SymmetryOrderLaw/Density.lean#L40) |
| <a id="proof-symmetryorderlaw-level_mean"></a>[`SymmetryOrderLaw.level_mean`](formal/SymmetryOrderLaw/Density.lean#L133) | [Density.lean · L133](formal/SymmetryOrderLaw/Density.lean#L133) |
| <a id="proof-symmetryorderlaw-recover_face"></a>[`SymmetryOrderLaw.recover_face`](formal/SymmetryOrderLaw/Density.lean#L144) | [Density.lean · L144](formal/SymmetryOrderLaw/Density.lean#L144) |
| <a id="proof-symmetryorderlaw-power_rate"></a>[`SymmetryOrderLaw.power_rate`](formal/SymmetryOrderLaw/Equivalence.lean#L21) | [Equivalence.lean · L21](formal/SymmetryOrderLaw/Equivalence.lean#L21) |
| <a id="proof-symmetryorderlaw-interpolate_zero"></a>[`SymmetryOrderLaw.interpolate_zero`](formal/SymmetryOrderLaw/Equivalence.lean#L40) | [Equivalence.lean · L40](formal/SymmetryOrderLaw/Equivalence.lean#L40) |
| <a id="proof-symmetryorderlaw-powers_of_multiplicity"></a>[`SymmetryOrderLaw.powers_of_multiplicity`](formal/SymmetryOrderLaw/Equivalence.lean#L64) | [Equivalence.lean · L64](formal/SymmetryOrderLaw/Equivalence.lean#L64) |
| <a id="proof-symmetryorderlaw-drift_iff_spectrum"></a>[`SymmetryOrderLaw.drift_iff_spectrum`](formal/SymmetryOrderLaw/Equivalence.lean#L91) | [Equivalence.lean · L91](formal/SymmetryOrderLaw/Equivalence.lean#L91) |
| <a id="proof-symmetryorderlaw-full_rank_dense"></a>[`SymmetryOrderLaw.full_rank_dense`](formal/SymmetryOrderLaw/FullRank.lean#L27) | [FullRank.lean · L27](formal/SymmetryOrderLaw/FullRank.lean#L27) |
| <a id="proof-symmetryorderlaw-low_trials_of_eigenvalues"></a>[`SymmetryOrderLaw.low_trials_of_eigenvalues`](formal/SymmetryOrderLaw/FullRank.lean#L45) | [FullRank.lean · L45](formal/SymmetryOrderLaw/FullRank.lean#L45) |
| <a id="proof-symmetryorderlaw-law_from_full_rank"></a>[`SymmetryOrderLaw.law_from_full_rank`](formal/SymmetryOrderLaw/FullRank.lean#L69) | [FullRank.lean · L69](formal/SymmetryOrderLaw/FullRank.lean#L69) |
| <a id="proof-symmetryorderlaw-solution_eq_linearflow"></a>[`SymmetryOrderLaw.solution_eq_linearFlow`](formal/SymmetryOrderLaw/Histories.lean#L46) | [Histories.lean · L46](formal/SymmetryOrderLaw/Histories.lean#L46) |
| <a id="proof-symmetryorderlaw-historydata-flow"></a>[`SymmetryOrderLaw.HistoryData.flow`](formal/SymmetryOrderLaw/Histories.lean#L56) | [Histories.lean · L56](formal/SymmetryOrderLaw/Histories.lean#L56) |
| <a id="proof-symmetryorderlaw-law_from_histories"></a>[`SymmetryOrderLaw.law_from_histories`](formal/SymmetryOrderLaw/Histories.lean#L69) | [Histories.lean · L69](formal/SymmetryOrderLaw/Histories.lean#L69) |
| <a id="proof-symmetryorderlaw-raised_ray"></a>[`SymmetryOrderLaw.raised_ray`](formal/SymmetryOrderLaw/Lowest.lean#L41) | [Lowest.lean · L41](formal/SymmetryOrderLaw/Lowest.lean#L41) |
| <a id="proof-symmetryorderlaw-raised_score"></a>[`SymmetryOrderLaw.raised_score`](formal/SymmetryOrderLaw/Lowest.lean#L62) | [Lowest.lean · L62](formal/SymmetryOrderLaw/Lowest.lean#L62) |
| <a id="proof-symmetryorderlaw-raised_flat"></a>[`SymmetryOrderLaw.raised_flat`](formal/SymmetryOrderLaw/Lowest.lean#L100) | [Lowest.lean · L100](formal/SymmetryOrderLaw/Lowest.lean#L100) |
| <a id="proof-symmetryorderlaw-lift_layer"></a>[`SymmetryOrderLaw.lift_layer`](formal/SymmetryOrderLaw/Lowest.lean#L117) | [Lowest.lean · L117](formal/SymmetryOrderLaw/Lowest.lean#L117) |
| <a id="proof-symmetryorderlaw-all_layers"></a>[`SymmetryOrderLaw.all_layers`](formal/SymmetryOrderLaw/Lowest.lean#L142) | [Lowest.lean · L142](formal/SymmetryOrderLaw/Lowest.lean#L142) |
| <a id="proof-symmetryorderlaw-branch_test_of_pair"></a>[`SymmetryOrderLaw.branch_test_of_pair`](formal/SymmetryOrderLaw/Mechanism.lean#L40) | [Mechanism.lean · L40](formal/SymmetryOrderLaw/Mechanism.lean#L40) |
| <a id="proof-symmetryorderlaw-pairs_suffice"></a>[`SymmetryOrderLaw.pairs_suffice`](formal/SymmetryOrderLaw/Mechanism.lean#L63) | [Mechanism.lean · L63](formal/SymmetryOrderLaw/Mechanism.lean#L63) |
| <a id="proof-symmetryorderlaw-beat_on_face"></a>[`SymmetryOrderLaw.beat_on_face`](formal/SymmetryOrderLaw/Minimum.lean#L46) | [Minimum.lean · L46](formal/SymmetryOrderLaw/Minimum.lean#L46) |
| <a id="proof-symmetryorderlaw-minimum_layer"></a>[`SymmetryOrderLaw.minimum_layer`](formal/SymmetryOrderLaw/Minimum.lean#L77) | [Minimum.lean · L77](formal/SymmetryOrderLaw/Minimum.lean#L77) |
| <a id="proof-symmetryorderlaw-beats_of_dense"></a>[`SymmetryOrderLaw.beats_of_dense`](formal/SymmetryOrderLaw/Minimum.lean#L97) | [Minimum.lean · L97](formal/SymmetryOrderLaw/Minimum.lean#L97) |
| <a id="proof-symmetryorderlaw-linear_graph"></a>[`SymmetryOrderLaw.linear_graph`](formal/SymmetryOrderLaw/Mixing.lean#L62) | [Mixing.lean · L62](formal/SymmetryOrderLaw/Mixing.lean#L62) |
| <a id="proof-symmetryorderlaw-historydata-convex"></a>[`SymmetryOrderLaw.HistoryData.convex`](formal/SymmetryOrderLaw/Mixing.lean#L107) | [Mixing.lean · L107](formal/SymmetryOrderLaw/Mixing.lean#L107) |
| <a id="proof-symmetryorderlaw-historydata-generator"></a>[`SymmetryOrderLaw.HistoryData.generator`](formal/SymmetryOrderLaw/Mixing.lean#L113) | [Mixing.lean · L113](formal/SymmetryOrderLaw/Mixing.lean#L113) |
| <a id="proof-symmetryorderlaw-interpolate_on"></a>[`SymmetryOrderLaw.interpolate_on`](formal/SymmetryOrderLaw/Moments.lean#L15) | [Moments.lean · L15](formal/SymmetryOrderLaw/Moments.lean#L15) |
| <a id="proof-symmetryorderlaw-all_statistics"></a>[`SymmetryOrderLaw.all_statistics`](formal/SymmetryOrderLaw/Moments.lean#L45) | [Moments.lean · L45](formal/SymmetryOrderLaw/Moments.lean#L45) |
| <a id="proof-symmetryorderlaw-same_multiplicity"></a>[`SymmetryOrderLaw.same_multiplicity`](formal/SymmetryOrderLaw/Moments.lean#L58) | [Moments.lean · L58](formal/SymmetryOrderLaw/Moments.lean#L58) |
| <a id="proof-symmetryorderlaw-block_weight"></a>[`SymmetryOrderLaw.block_weight`](formal/SymmetryOrderLaw/Recovery.lean#L36) | [Recovery.lean · L36](formal/SymmetryOrderLaw/Recovery.lean#L36) |
| <a id="proof-symmetryorderlaw-spectral_mixture"></a>[`SymmetryOrderLaw.spectral_mixture`](formal/SymmetryOrderLaw/Recovery.lean#L45) | [Recovery.lean · L45](formal/SymmetryOrderLaw/Recovery.lean#L45) |
| <a id="proof-symmetryorderlaw-binary_complement"></a>[`SymmetryOrderLaw.binary_complement`](formal/SymmetryOrderLaw/Recovery.lean#L50) | [Recovery.lean · L50](formal/SymmetryOrderLaw/Recovery.lean#L50) |
| <a id="proof-symmetryorderlaw-binary_pair"></a>[`SymmetryOrderLaw.binary_pair`](formal/SymmetryOrderLaw/Recovery.lean#L89) | [Recovery.lean · L89](formal/SymmetryOrderLaw/Recovery.lean#L89) |
| <a id="proof-symmetryorderlaw-pairs_from_minimum"></a>[`SymmetryOrderLaw.pairs_from_minimum`](formal/SymmetryOrderLaw/Recovery.lean#L106) | [Recovery.lean · L106](formal/SymmetryOrderLaw/Recovery.lean#L106) |
| <a id="proof-symmetryorderlaw-block_expansion"></a>[`SymmetryOrderLaw.block_expansion`](formal/SymmetryOrderLaw/Spectral.lean#L84) | [Spectral.lean · L84](formal/SymmetryOrderLaw/Spectral.lean#L84) |
| <a id="proof-symmetryorderlaw-trace_moment"></a>[`SymmetryOrderLaw.trace_moment`](formal/SymmetryOrderLaw/Spectral.lean#L89) | [Spectral.lean · L89](formal/SymmetryOrderLaw/Spectral.lean#L89) |
| <a id="proof-symmetryorderlaw-compact_closure_of_states"></a>[`SymmetryOrderLaw.compact_closure_of_states`](formal/SymmetryOrderLaw/StateSpace.lean#L56) | [StateSpace.lean · L56](formal/SymmetryOrderLaw/StateSpace.lean#L56) |
| <a id="proof-symmetryorderlaw-averaging_identity"></a>[`SymmetryOrderLaw.averaging_identity`](formal/SymmetryOrderLaw/Twirl.lean#L33) | [Twirl.lean · L33](formal/SymmetryOrderLaw/Twirl.lean#L33) |
| <a id="proof-symmetryorderlaw-kernel_weight_zero"></a>[`SymmetryOrderLaw.kernel_weight_zero`](formal/SymmetryOrderLaw/Twirl.lean#L60) | [Twirl.lean · L60](formal/SymmetryOrderLaw/Twirl.lean#L60) |
| <a id="proof-symmetryorderlaw-cross_entropy_identity"></a>[`SymmetryOrderLaw.cross_entropy_identity`](formal/SymmetryOrderLaw/Twirl.lean#L92) | [Twirl.lean · L92](formal/SymmetryOrderLaw/Twirl.lean#L92) |
| <a id="proof-symmetryorderlaw-twirl_sum"></a>[`SymmetryOrderLaw.twirl_sum`](formal/SymmetryOrderLaw/Twirl.lean#L103) | [Twirl.lean · L103](formal/SymmetryOrderLaw/Twirl.lean#L103) |

<a id="orbit-paths"></a>

## 原稿第 17 节的证明路径 · Proof paths for the original §17

[中文对照](../REVIEW.md#orbit-audit) · [English comparison](../REVIEW.en.md#orbit-audit) · [ProofPaths.lean](ProofPaths.lean) · [原始输出 / Output](PROOF_PATHS.txt)

按公式编号展开下表。箭头从引用者指向被引用的声明，检查类型与证明项。只有一个名字表示目标本身就是所选入口。每条路径都来自编译后的工程，表中只选一条。在所选五组入口下共出现 67 条不同声明，最长路径有 15 条边。

Expand a group by equation number. Arrows follow references from a declaration to one used in its type or proof. A single name marks an entry point itself. Each target has one displayed path from the compiled project. The five represented entry points give 67 distinct declarations across these paths, with up to 15 edges.

<a id="orbit-step-1"></a>

<details>
<summary>1 · (91–92) · 一条完整轨道上的熵刚性 · Entropy rigidity on one complete orbit</summary>

**1.** [`Paper.T28_source`](formal/Unified/PaperOrbit.lean#L111)

**2.** [`Paper.T28_compact`](formal/Unified/PaperOrbit.lean#L127)

**3.** [`Paper.T28_source`](formal/Unified/PaperOrbit.lean#L111) → [`Paper.full_trace_iff`](formal/Unified/PaperOrbit.lean#L104)

</details>

<a id="orbit-step-2"></a>

<details>
<summary>2 · (95–98) · 对标量观测求导 · Differentiating scalar observations</summary>

**4.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Phases.from_criterion`](formal/Unified/EntropyCircles.lean#L43) → [`Phases.expansion`](formal/Unified/MatrixPhases.lean#L29) → [`Phases.expand`](formal/Unified/Oscillations.lean#L55) → [`BoundedChain.finite_modes`](formal/Unified/BoundedModes.lean#L43) → [`BoundedChain.no_chain`](formal/Unified/BoundedModes.lean#L16)

**5.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Phases.from_criterion`](formal/Unified/EntropyCircles.lean#L43) → [`Phases.expansion`](formal/Unified/MatrixPhases.lean#L29) → [`Phases.expand`](formal/Unified/Oscillations.lean#L55) → [`BoundedChain.finite_modes`](formal/Unified/BoundedModes.lean#L43)

**6.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Phases.from_criterion`](formal/Unified/EntropyCircles.lean#L43) → [`Phases.expansion`](formal/Unified/MatrixPhases.lean#L29) → [`Phases.expand`](formal/Unified/Oscillations.lean#L55) → [`Phases.pure_frequency`](formal/Unified/Oscillations.lean#L27)

**7.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Phases.from_criterion`](formal/Unified/EntropyCircles.lean#L43) → [`Phases.expansion`](formal/Unified/MatrixPhases.lean#L29)

</details>

<a id="orbit-step-3"></a>

<details>
<summary>3 · (99–106) · 频率与相位闭包 · Frequencies and the phase closure</summary>

**8.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Phases.from_criterion`](formal/Unified/EntropyCircles.lean#L43) → [`Phases.phase_moments`](formal/Unified/EntropyCircles.lean#L31) → [`Phases.transfer`](formal/Unified/PhaseReduction.lean#L46) → [`Phases.product_form`](formal/Unified/PhaseReduction.lean#L33)

**9.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Phases.from_criterion`](formal/Unified/EntropyCircles.lean#L43) → [`Phases.phase_moments`](formal/Unified/EntropyCircles.lean#L31) → [`Phases.moments_of_circles`](formal/Unified/EntropyCircles.lean#L19) → [`Phases.reaches`](formal/Unified/PhaseReduction.lean#L15)

**10.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Phases.from_criterion`](formal/Unified/EntropyCircles.lean#L43) → [`Phases.phase_moments`](formal/Unified/EntropyCircles.lean#L31)

</details>

<a id="orbit-step-4"></a>

<details>
<summary>4 · (107–113) · 在同一重数类型上取聚点 · Accumulation with fixed multiplicities</summary>

**11.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Phases.from_criterion`](formal/Unified/EntropyCircles.lean#L43) → [`Phases.phase_moments`](formal/Unified/EntropyCircles.lean#L31) → [`Phases.moments_of_circles`](formal/Unified/EntropyCircles.lean#L19) → [`Phases.circle_of`](formal/Unified/LaurentCircle.lean#L55) → [`TimeContinuation.via_criterion`](formal/Unified/TimeContinuation.lean#L38) → [`SpectralChart.select`](formal/Unified/LocalBranches.lean#L38) → [`SpectralChart.chart_inverse`](formal/Unified/LocalBranches.lean#L29)

**12.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Phases.from_criterion`](formal/Unified/EntropyCircles.lean#L43) → [`Phases.phase_moments`](formal/Unified/EntropyCircles.lean#L31) → [`Phases.moments_of_circles`](formal/Unified/EntropyCircles.lean#L19) → [`Phases.circle_of`](formal/Unified/LaurentCircle.lean#L55) → [`TimeContinuation.via_criterion`](formal/Unified/TimeContinuation.lean#L38) → [`SpectralChart.select`](formal/Unified/LocalBranches.lean#L38)

**13.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Phases.from_criterion`](formal/Unified/EntropyCircles.lean#L43) → [`Phases.phase_moments`](formal/Unified/EntropyCircles.lean#L31) → [`Phases.moments_of_circles`](formal/Unified/EntropyCircles.lean#L19) → [`Phases.circle_of`](formal/Unified/LaurentCircle.lean#L55) → [`TimeContinuation.via_criterion`](formal/Unified/TimeContinuation.lean#L38) → [`DeterminantGerm.algebraic`](formal/Unified/DeterminantGerm.lean#L63)

**14.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Phases.from_criterion`](formal/Unified/EntropyCircles.lean#L43) → [`Phases.phase_moments`](formal/Unified/EntropyCircles.lean#L31) → [`Phases.moments_of_circles`](formal/Unified/EntropyCircles.lean#L19) → [`Phases.circle_of`](formal/Unified/LaurentCircle.lean#L55) → [`TimeContinuation.via_criterion`](formal/Unified/TimeContinuation.lean#L38) → [`SpectralChart.via_positive`](formal/Unified/ZeroBranches.lean#L46)

</details>

<a id="orbit-step-5"></a>

<details>
<summary>5 · (114–117) · 代数根与对数的解析延拓 · Continuing algebraic roots and logarithms</summary>

**15.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Monodromy.rigidity`](formal/Unified/MonodromyRigidity.lean#L16) → [`BranchModel.local_equation`](formal/Unified/BranchModel.lean#L72) → [`BranchModel.parameter_model`](formal/Unified/BranchModel.lean#L14) → [`ClearBranches.model`](formal/Unified/ClearBranches.lean#L51) → [`ClearBranches.bezout`](formal/Unified/ClearBranches.lean#L27)

**16.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Monodromy.rigidity`](formal/Unified/MonodromyRigidity.lean#L16) → [`Monodromy.Good.of_certificates`](formal/Unified/RegularDisks.lean#L25) → [`BranchModel.regular_cofinite`](formal/Unified/RegularFiber.lean#L19)

**17.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Monodromy.rigidity`](formal/Unified/MonodromyRigidity.lean#L16) → [`Monodromy.positive_arc`](formal/Unified/CircleProducts.lean#L16) → [`ProductParameter.enter`](formal/Unified/RealSheet.lean#L14) → [`BranchModel.log_chart`](formal/Unified/HolomorphicRoot.lean#L64)

</details>

<a id="orbit-step-6"></a>

<details>
<summary>6 · (118–122) · 统一邻域与任意路径的提升 · Uniform charts and lifts of continuous paths</summary>

**18.** [`Paper.T30`](formal/Unified/PaperOrbit.lean#L42)

**19.** [`Paper.T37`](formal/Unified/PaperPeriods.lean#L16) → [`Monodromy.returns_iff`](formal/Unified/PathMonodromy.lean#L56) → [`Monodromy.chain_iff_joined`](formal/Unified/PathMonodromy.lean#L52)

**20.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Monodromy.rigidity`](formal/Unified/MonodromyRigidity.lean#L16) → [`Monodromy.positive_arc`](formal/Unified/CircleProducts.lean#L16) → [`Monodromy.positive_points`](formal/Unified/PeriodSpace.lean#L60) → [`Monodromy.simultaneous_relations`](formal/Unified/PeriodSpace.lean#L31) → [`Monodromy.period_relation`](formal/Unified/EntropyPeriod.lean#L56) → [`Monodromy.Chain.entropic`](formal/Unified/EntropyPeriod.lean#L44)

</details>

<a id="orbit-step-7"></a>

<details>
<summary>7 · (123–124) · 返回周期给出的约束 · Constraints from return periods</summary>

**21.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Monodromy.rigidity`](formal/Unified/MonodromyRigidity.lean#L16) → [`Monodromy.positive_arc`](formal/Unified/CircleProducts.lean#L16) → [`Monodromy.positive_points`](formal/Unified/PeriodSpace.lean#L60) → [`Monodromy.simultaneous_relations`](formal/Unified/PeriodSpace.lean#L31) → [`Monodromy.period_relation`](formal/Unified/EntropyPeriod.lean#L56)

**22.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Monodromy.rigidity`](formal/Unified/MonodromyRigidity.lean#L16) → [`Monodromy.positive_arc`](formal/Unified/CircleProducts.lean#L16) → [`Monodromy.positive_points`](formal/Unified/PeriodSpace.lean#L60) → [`Monodromy.simultaneous_products`](formal/Unified/PeriodSpace.lean#L41) → [`Monodromy.on_chain`](formal/Unified/ClosedProducts.lean#L42) → [`Monodromy.finite_choices`](formal/Unified/ClosedProducts.lean#L21) → [`Monodromy.branchPoly_constant`](formal/Unified/ClosedProducts.lean#L17) → [`Monodromy.value_constant`](formal/Unified/SphereExtension.lean#L69) → [`Monodromy.finite_center`](formal/Unified/SphereExtension.lean#L41) → [`Monodromy.puncture_limit`](formal/Unified/BranchLimits.lean#L51) → [`Monodromy.covered_unit`](formal/Unified/PunctureUnit.lean#L52) → [`Monodromy.height_repeats`](formal/Unified/FiniteReturn.lean#L74) → [`Monodromy.agree_height`](formal/Unified/ContinuationChain.lean#L65)

**23.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Monodromy.rigidity`](formal/Unified/MonodromyRigidity.lean#L16) → [`Monodromy.positive_arc`](formal/Unified/CircleProducts.lean#L16) → [`Monodromy.positive_points`](formal/Unified/PeriodSpace.lean#L60) → [`Monodromy.simultaneous_relations`](formal/Unified/PeriodSpace.lean#L31)

</details>

<a id="orbit-step-8"></a>

<details>
<summary>8 · (125–129) · 凸参数域上的单值延拓 · Single-valued continuation on convex domains</summary>

**24.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Monodromy.rigidity`](formal/Unified/MonodromyRigidity.lean#L16) → [`Monodromy.positive_arc`](formal/Unified/CircleProducts.lean#L16) → [`Monodromy.positive_points`](formal/Unified/PeriodSpace.lean#L60) → [`Monodromy.simultaneous_products`](formal/Unified/PeriodSpace.lean#L41) → [`Monodromy.on_chain`](formal/Unified/ClosedProducts.lean#L42) → [`Monodromy.finite_choices`](formal/Unified/ClosedProducts.lean#L21) → [`Monodromy.branchPoly_constant`](formal/Unified/ClosedProducts.lean#L17) → [`Monodromy.value_constant`](formal/Unified/SphereExtension.lean#L69) → [`Monodromy.analytic_value`](formal/Unified/ReachablePolynomial.lean#L52) → [`Monodromy.Region.frame`](formal/Unified/TupleEnumeration.lean#L37) → [`Monodromy.lift_convex`](formal/Unified/ConvexLift.lean#L16)

**25.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Monodromy.rigidity`](formal/Unified/MonodromyRigidity.lean#L16) → [`Monodromy.positive_arc`](formal/Unified/CircleProducts.lean#L16) → [`Monodromy.positive_points`](formal/Unified/PeriodSpace.lean#L60) → [`Monodromy.simultaneous_products`](formal/Unified/PeriodSpace.lean#L41) → [`Monodromy.on_chain`](formal/Unified/ClosedProducts.lean#L42) → [`Monodromy.finite_choices`](formal/Unified/ClosedProducts.lean#L21) → [`Monodromy.branchPoly_constant`](formal/Unified/ClosedProducts.lean#L17) → [`Monodromy.value_constant`](formal/Unified/SphereExtension.lean#L69) → [`Monodromy.analytic_value`](formal/Unified/ReachablePolynomial.lean#L52) → [`Monodromy.Frame.formula`](formal/Unified/ReachablePolynomial.lean#L44) → [`Monodromy.Frame.bij`](formal/Unified/TupleEnumeration.lean#L65)

**26.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Monodromy.rigidity`](formal/Unified/MonodromyRigidity.lean#L16) → [`Monodromy.positive_arc`](formal/Unified/CircleProducts.lean#L16) → [`Monodromy.positive_points`](formal/Unified/PeriodSpace.lean#L60) → [`Monodromy.simultaneous_products`](formal/Unified/PeriodSpace.lean#L41) → [`Monodromy.on_chain`](formal/Unified/ClosedProducts.lean#L42) → [`Monodromy.finite_choices`](formal/Unified/ClosedProducts.lean#L21) → [`Monodromy.branchPoly_constant`](formal/Unified/ClosedProducts.lean#L17) → [`Monodromy.value_constant`](formal/Unified/SphereExtension.lean#L69) → [`Monodromy.analytic_value`](formal/Unified/ReachablePolynomial.lean#L52) → [`Monodromy.Frame.formula`](formal/Unified/ReachablePolynomial.lean#L44)

</details>

<a id="orbit-step-9"></a>

<details>
<summary>9 · (130–135) · 穿孔圆盘与有限次绕行 · Punctured disks and finite returns</summary>

**27.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Monodromy.rigidity`](formal/Unified/MonodromyRigidity.lean#L16) → [`Monodromy.positive_arc`](formal/Unified/CircleProducts.lean#L16) → [`Monodromy.positive_points`](formal/Unified/PeriodSpace.lean#L60) → [`Monodromy.simultaneous_products`](formal/Unified/PeriodSpace.lean#L41) → [`Monodromy.on_chain`](formal/Unified/ClosedProducts.lean#L42) → [`Monodromy.finite_choices`](formal/Unified/ClosedProducts.lean#L21) → [`Monodromy.branchPoly_constant`](formal/Unified/ClosedProducts.lean#L17) → [`Monodromy.value_constant`](formal/Unified/SphereExtension.lean#L69) → [`Monodromy.finite_center`](formal/Unified/SphereExtension.lean#L41) → [`Monodromy.puncture_limit`](formal/Unified/BranchLimits.lean#L51) → [`Monodromy.covered_unit`](formal/Unified/PunctureUnit.lean#L52) → [`Monodromy.first_return`](formal/Unified/FiniteReturn.lean#L55)

**28.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Monodromy.rigidity`](formal/Unified/MonodromyRigidity.lean#L16) → [`Monodromy.positive_arc`](formal/Unified/CircleProducts.lean#L16) → [`Monodromy.positive_points`](formal/Unified/PeriodSpace.lean#L60) → [`Monodromy.simultaneous_products`](formal/Unified/PeriodSpace.lean#L41) → [`Monodromy.on_chain`](formal/Unified/ClosedProducts.lean#L42) → [`Monodromy.finite_choices`](formal/Unified/ClosedProducts.lean#L21) → [`Monodromy.branchPoly_constant`](formal/Unified/ClosedProducts.lean#L17) → [`Monodromy.value_constant`](formal/Unified/SphereExtension.lean#L69) → [`Monodromy.finite_center`](formal/Unified/SphereExtension.lean#L41) → [`Monodromy.puncture_limit`](formal/Unified/BranchLimits.lean#L51) → [`Monodromy.covered_unit`](formal/Unified/PunctureUnit.lean#L52) → [`Monodromy.root_after_power`](formal/Unified/PunctureUnit.lean#L16)

**29.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Monodromy.rigidity`](formal/Unified/MonodromyRigidity.lean#L16) → [`Monodromy.positive_arc`](formal/Unified/CircleProducts.lean#L16) → [`Monodromy.positive_points`](formal/Unified/PeriodSpace.lean#L60) → [`Monodromy.simultaneous_products`](formal/Unified/PeriodSpace.lean#L41) → [`Monodromy.on_chain`](formal/Unified/ClosedProducts.lean#L42) → [`Monodromy.finite_choices`](formal/Unified/ClosedProducts.lean#L21) → [`Monodromy.branchPoly_constant`](formal/Unified/ClosedProducts.lean#L17) → [`Monodromy.value_constant`](formal/Unified/SphereExtension.lean#L69) → [`Monodromy.finite_center`](formal/Unified/SphereExtension.lean#L41) → [`Monodromy.puncture_limit`](formal/Unified/BranchLimits.lean#L51) → [`Monodromy.covered_unit`](formal/Unified/PunctureUnit.lean#L52) → [`Monodromy.root_after_power`](formal/Unified/PunctureUnit.lean#L16) → [`Monodromy.algebraic_pole`](formal/Unified/MeromorphicRoots.lean#L64) → [`Monodromy.meromorphic_root`](formal/Unified/MeromorphicRoots.lean#L39)

</details>

<a id="orbit-step-10"></a>

<details>
<summary>10 · (136–137) · 一次绕行如何决定零极阶 · How one turn determines the order</summary>

**30.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Monodromy.rigidity`](formal/Unified/MonodromyRigidity.lean#L16) → [`Monodromy.positive_arc`](formal/Unified/CircleProducts.lean#L16) → [`Monodromy.positive_points`](formal/Unified/PeriodSpace.lean#L60) → [`Monodromy.simultaneous_products`](formal/Unified/PeriodSpace.lean#L41) → [`Monodromy.on_chain`](formal/Unified/ClosedProducts.lean#L42) → [`Monodromy.finite_choices`](formal/Unified/ClosedProducts.lean#L21) → [`Monodromy.branchPoly_constant`](formal/Unified/ClosedProducts.lean#L17) → [`Monodromy.value_constant`](formal/Unified/SphereExtension.lean#L69) → [`Monodromy.finite_center`](formal/Unified/SphereExtension.lean#L41) → [`Monodromy.puncture_limit`](formal/Unified/BranchLimits.lean#L51) → [`Monodromy.covered_unit`](formal/Unified/PunctureUnit.lean#L52) → [`Monodromy.unit_after_power`](formal/Unified/PunctureUnit.lean#L34) → [`Monodromy.order_zero`](formal/Unified/LogOrder.lean#L50)

**31.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Monodromy.rigidity`](formal/Unified/MonodromyRigidity.lean#L16) → [`Monodromy.positive_arc`](formal/Unified/CircleProducts.lean#L16) → [`Monodromy.positive_points`](formal/Unified/PeriodSpace.lean#L60) → [`Monodromy.simultaneous_products`](formal/Unified/PeriodSpace.lean#L41) → [`Monodromy.on_chain`](formal/Unified/ClosedProducts.lean#L42) → [`Monodromy.finite_choices`](formal/Unified/ClosedProducts.lean#L21) → [`Monodromy.branchPoly_constant`](formal/Unified/ClosedProducts.lean#L17) → [`Monodromy.value_constant`](formal/Unified/SphereExtension.lean#L69) → [`Monodromy.finite_center`](formal/Unified/SphereExtension.lean#L41) → [`Monodromy.puncture_limit`](formal/Unified/BranchLimits.lean#L51) → [`Monodromy.covered_unit`](formal/Unified/PunctureUnit.lean#L52) → [`Monodromy.unit_after_power`](formal/Unified/PunctureUnit.lean#L34)

</details>

<a id="orbit-step-11"></a>

<details>
<summary>11 · (138–142) · 从覆盖回到原坐标 · Returning to the original coordinate</summary>

**32.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Monodromy.rigidity`](formal/Unified/MonodromyRigidity.lean#L16) → [`Monodromy.positive_arc`](formal/Unified/CircleProducts.lean#L16) → [`Monodromy.positive_points`](formal/Unified/PeriodSpace.lean#L60) → [`Monodromy.simultaneous_products`](formal/Unified/PeriodSpace.lean#L41) → [`Monodromy.on_chain`](formal/Unified/ClosedProducts.lean#L42) → [`Monodromy.finite_choices`](formal/Unified/ClosedProducts.lean#L21) → [`Monodromy.branchPoly_constant`](formal/Unified/ClosedProducts.lean#L17) → [`Monodromy.value_constant`](formal/Unified/SphereExtension.lean#L69) → [`Monodromy.finite_center`](formal/Unified/SphereExtension.lean#L41) → [`Monodromy.puncture_limit`](formal/Unified/BranchLimits.lean#L51)

**33.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Monodromy.rigidity`](formal/Unified/MonodromyRigidity.lean#L16) → [`Monodromy.positive_arc`](formal/Unified/CircleProducts.lean#L16) → [`Monodromy.positive_points`](formal/Unified/PeriodSpace.lean#L60) → [`Monodromy.simultaneous_products`](formal/Unified/PeriodSpace.lean#L41) → [`Monodromy.on_chain`](formal/Unified/ClosedProducts.lean#L42) → [`Monodromy.finite_choices`](formal/Unified/ClosedProducts.lean#L21) → [`Monodromy.branchPoly_constant`](formal/Unified/ClosedProducts.lean#L17) → [`Monodromy.value_constant`](formal/Unified/SphereExtension.lean#L69) → [`Monodromy.infinite_center`](formal/Unified/SphereExtension.lean#L56)

**34.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Monodromy.rigidity`](formal/Unified/MonodromyRigidity.lean#L16) → [`Monodromy.positive_arc`](formal/Unified/CircleProducts.lean#L16) → [`Monodromy.positive_points`](formal/Unified/PeriodSpace.lean#L60) → [`Monodromy.simultaneous_products`](formal/Unified/PeriodSpace.lean#L41) → [`Monodromy.on_chain`](formal/Unified/ClosedProducts.lean#L42) → [`Monodromy.finite_choices`](formal/Unified/ClosedProducts.lean#L21) → [`Monodromy.branchPoly_constant`](formal/Unified/ClosedProducts.lean#L17)

**35.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Monodromy.rigidity`](formal/Unified/MonodromyRigidity.lean#L16) → [`Monodromy.positive_arc`](formal/Unified/CircleProducts.lean#L16) → [`Monodromy.positive_points`](formal/Unified/PeriodSpace.lean#L60) → [`Monodromy.simultaneous_products`](formal/Unified/PeriodSpace.lean#L41) → [`Monodromy.on_chain`](formal/Unified/ClosedProducts.lean#L42)

</details>

<a id="orbit-step-12"></a>

<details>
<summary>12 · (143–147) · 正交补的整数坐标 · Integer coordinates in the orthogonal complement</summary>

**36.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Monodromy.rigidity`](formal/Unified/MonodromyRigidity.lean#L16) → [`Monodromy.positive_arc`](formal/Unified/CircleProducts.lean#L16) → [`Monodromy.positive_points`](formal/Unified/PeriodSpace.lean#L60) → [`IntegralSpace.separate`](formal/Unified/PeriodPairing.lean#L45) → [`IntegralSpace.log_difference`](formal/Unified/PeriodPairing.lean#L35) → [`IntegralSpace.integral_span`](formal/Unified/IntegralOrthogonal.lean#L68)

**37.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Monodromy.rigidity`](formal/Unified/MonodromyRigidity.lean#L16) → [`Monodromy.positive_arc`](formal/Unified/CircleProducts.lean#L16) → [`Monodromy.positive_points`](formal/Unified/PeriodSpace.lean#L60) → [`IntegralSpace.separate`](formal/Unified/PeriodPairing.lean#L45) → [`Monodromy.strict_pairing`](formal/Unified/StrictLogPairing.lean#L22)

**38.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) → [`Phases.from_criterion`](formal/Unified/EntropyCircles.lean#L43) → [`Phases.phase_moments`](formal/Unified/EntropyCircles.lean#L31) → [`Phases.moments_of_circles`](formal/Unified/EntropyCircles.lean#L19) → [`Phases.circle_of`](formal/Unified/LaurentCircle.lean#L55) → [`TimeContinuation.via_criterion`](formal/Unified/TimeContinuation.lean#L38) → [`TimeContinuation.continue_spectrum`](formal/Unified/TimeContinuation.lean#L23)

**39.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22) → [`Phases.monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18)

**40.** [`Paper.T28`](formal/Unified/PaperOrbit.lean#L22)

</details>
