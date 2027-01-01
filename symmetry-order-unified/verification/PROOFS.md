# 证明索引 · Proof index

[中文稿](../paper.md) · [English](../paper.en.md) · [复验 / Verification](README.md) · [审校表](../REVIEW.md) · [Audit tables](../REVIEW.en.md) · [Audit.lean](formal/Audit.lean) · [REPLAY.txt](REPLAY.txt)

正文页脚给出相关定理名。这里按节列出主要声明，再按源码列出全部 2,258 个审计名称。行号从 1 开始。数学推导与 Lean 证明可以使用不同的等价论证。

Each section links to its main declarations. The file index below accounts for all 2,258 audited names. Line numbers start at one. The mathematical exposition and Lean may use equivalent arguments in different orders.

[Paper.lean](formal/Unified/Paper.lean) · [PaperExtension.lean](formal/Unified/PaperExtension.lean) · [PaperOrbit.lean](formal/Unified/PaperOrbit.lean) · [PaperSamples.lean](formal/Unified/PaperSamples.lean) · [PaperPeriods.lean](formal/Unified/PaperPeriods.lean) · [PaperWindow.lean](formal/Unified/PaperWindow.lean) · [PaperDynamics.lean](formal/Unified/PaperDynamics.lean) · [PaperSampling.lean](formal/Unified/PaperSampling.lean) · [PaperSlice.lean](formal/Unified/PaperSlice.lean) · [PaperBounds.lean](formal/Unified/PaperBounds.lean) · [PaperTolerance.lean](formal/Unified/PaperTolerance.lean) · [PaperNearby.lean](formal/Unified/PaperNearby.lean) · [PaperCritical.lean](formal/Unified/PaperCritical.lean) · [PaperCosmos.lean](formal/Unified/PaperCosmos.lean) · [PaperClosure.lean](formal/Unified/PaperClosure.lean) · [PaperSignal.lean](formal/Unified/PaperSignal.lean) · [PaperSources.lean](formal/Unified/PaperSources.lean)

这十七个模块按正文编号列出 10 个定义核对项和 98 条定理。检查各条证明依赖的方法与运行命令见[复验说明](README.md)。

The seventeen modules above state the ten definition checks and 98 theorems in manuscript order. See the [rebuild guide](README.md) for proof dependency checks and commands.

[原稿第 17 节的证明路径 / Proof paths for the original §17](#orbit-paths) · [ProofPaths.lean](ProofPaths.lean)

[110 组证明依赖 / 110 dependency checks](ROUTES.md) · [RoutePaths.lean](RoutePaths.lean) · [802 条路径 / 802 paths](ROUTE_PATHS.txt)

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
| 21.1 | 去心聚点与紧区间上的有限性 · Punctured accumulation and finiteness on compact intervals | [`Accumulates`](formal/Unified/AccumulationSets.lean#L12) |
| 21.1 | 联合读数与厄米条件的解析延拓 · Joint readings and analytic propagation of Hermiticity | [`Reading`](formal/Unified/AnalyticStates.lean#L16) · [`natural`](formal/Unified/AnalyticStates.lean#L18) |
| 21.2 | 区间方程的指数解与含端点的唯一性 · Exponential solutions and uniqueness including interval endpoints | [`Solves`](formal/Unified/WindowFlow.lean#L17) · [`through`](formal/Unified/WindowFlow.lean#L22) |
| 21.3 | 仅在闭区间合法的二能级线性解 · A two-level linear solution valid only on a closed interval | [`Two`](formal/Unified/FiniteLifetime.lean#L11) · [`line`](formal/Unified/FiniteLifetime.lean#L13) · [`slope`](formal/Unified/FiniteLifetime.lean#L15) · [`linear`](formal/Unified/FiniteLifetime.lean#L17) |
| 22.1 | 解析标号在零点附近的符号与对数项 · Signs and logarithmic terms of analytic labels near a zero | [`Fit`](formal/Unified/EntropyContact.lean#L15) |
| 22.4 | 单个合法熵水平与全轴刚性的精确关系 · Exact relation between a valid entropy level and global rigidity | [`Rigid`](formal/Unified/PartialOrbit.lean#L18) · [`Fiber`](formal/Unified/PartialOrbit.lean#L21) |
| 23 | 在有聚点的时刻检验谱块速度迹 · Testing block velocity traces at accumulating times | [`Stationary`](formal/Unified/DriftSamples.lean#L16) |
| 23.1 | 区间上的等谱、等熵与预测增益 · Isospectrality, entropy and prediction gain on an interval | [`IsoOn`](formal/Unified/WindowEquivalence.lean#L17) · [`Quiet`](formal/Unified/WindowEquivalence.lean#L21) · [`EOn`](formal/Unified/WindowEquivalence.lean#L50) · [`POn`](formal/Unified/WindowEquivalence.lean#L54) |
| 23.3 | 同一短区间上的两类守恒反例 · Two failures of conservation on the same short interval | [`short`](formal/Unified/WindowExamples.lean#L17) |
| 24 | 由区间内点的有限关系恢复生成元 · Recovering a generator from finite relations at interior times | [`Check`](formal/Unified/IntervalGenerator.lean#L19) · [`Regular`](formal/Unified/IntervalGenerator.lean#L22) |
| 24.1 | 厄米矩阵的实维数与线性坐标 · Real dimension and coordinates of the Hermitian space | [`Herm`](formal/Unified/HermitianSpace.lean#L19) · [`hermPart`](formal/Unified/HermitianSpace.lean#L21) · [`joinHerm`](formal/Unified/HermitianSpace.lean#L40) |
| 24.1 | 线性关系传到指定速度的充要条件 · Linear consistency for prescribed velocities | [`Consistent`](formal/Unified/LinearConsistency.lean#L14) |
| 24.2 | 短关系与独立性指标 · Short relations and independence up to a prescribed size | [`IndependentUpTo`](formal/Unified/ShortRelations.lean#L14) |
| 24.2 | 由幂曲线构造短关系不足的例子 · A power curve on which shorter relations are insufficient | [`segment`](formal/Unified/FlatCurve.lean#L14) · [`clock`](formal/Unified/FlatCurve.lean#L16) · [`curve`](formal/Unified/FlatCurve.lean#L31) |
| 24.3 | 用无迹厄米坐标实现正定嵌入 · Positive embedding by traceless Hermitian coordinates | [`lengthN`](formal/Unified/TraceEmbedding.lean#L14) · [`place`](formal/Unified/TraceEmbedding.lean#L16) |
| 25 | 有限维内部系统的实线性观测 · Real-linear observation of a finite-dimensional system | [`run`](formal/Unified/HiddenFlow.lean#L13) · [`output`](formal/Unified/HiddenFlow.lean#L45) |
| 25 | 局部有限平移秩的实现充要条件 · Realization criterion for locally finite translation rank | [`LocalRank`](formal/Unified/TranslateCriterion.lean#L48) |
| 25.1 | 以平均值恢复平移坐标的可微性 · Recovering differentiability of translate coordinates by averaging | [`good`](formal/Unified/DerivativeSubspace.lean#L17) |
| 25.1 | 局部平移空间的连续坐标分解 · Continuous coordinate factorization of local translates | [`sectionAt`](formal/Unified/TranslateSpace.lean#L17) · [`translates`](formal/Unified/TranslateSpace.lean#L19) |
| 25.2 | 由可微基构造有限维常系数方程 · A constant-coefficient system from differentiable basis values | [`row`](formal/Unified/LocalSystem.lean#L16) · [`basisValues`](formal/Unified/LocalSystem.lean#L19) |
| 25.2 | 从一个有限秩邻域构造局部观测 · A local observation from one finite-rank neighborhood | [`Model`](formal/Unified/LocalRealization.lean#L21) · [`FiniteAt`](formal/Unified/LocalRealization.lean#L25) |
| 25.3 | 有界观测的平移封闭和求导封闭 · Translation and differentiation of bounded observations | [`boundedFunctions`](formal/Unified/BoundedPart.lean#L16) · [`part`](formal/Unified/BoundedPart.lean#L28) |
| 25.4 | 有限谐波的平移秩 · Translation rank of finite harmonic sums | [`Small`](formal/Unified/HarmonicRank.lean#L13) · [`wave`](formal/Unified/HarmonicRank.lean#L33) |
| 25.4 | 单位球面给出的二能级纯态 · Two-level pure states on the unit sphere | [`qubit`](formal/Unified/QubitSphere.lean#L11) |
| 25.4 | 具有有限谐波展开的等谱纯态曲线 · An isospectral pure-state loop with a finite harmonic expansion | [`loop`](formal/Unified/QubitLoop.lean#L14) · [`origin`](formal/Unified/QubitLoop.lean#L32) · [`axisX`](formal/Unified/QubitLoop.lean#L33) · [`axisY`](formal/Unified/QubitLoop.lean#L34) · [`axisZ`](formal/Unified/QubitLoop.lean#L35) |
| 25.4 | 有限秩输出不满足可见矩阵固定方程的反例 · A finite-rank output with no fixed visible generator | [`periodWindow`](formal/Unified/HiddenExample.lean#L26) |
| 26 | 幂迹判据与谱列表之间的转换 · Converting between trace tests and spectral lists | [`tracePower`](formal/Unified/TraceCriterion.lean#L22) · [`TraceTest`](formal/Unified/TraceCriterion.lean#L24) |
| 26.1 | 在开区间内由谱矩构造解析标号 · Constructing analytic labels from moments on an open interval | [`moment`](formal/Unified/IntervalSplitting.lean#L14) |
| 26.1 | 由前若干谱矩恢复所有谱矩的解析性 · Analyticity of all moments from the initial ones | [`Moments`](formal/Unified/PowerRegularity.lean#L30) |
| 26.2 | 由对称多项式的系数推出根的代数性 · Algebraicity of roots from symmetric coefficients | [`elementary`](formal/Unified/AlgebraicSlots.lean#L14) · [`characteristic`](formal/Unified/AlgebraicSlots.lean#L16) |
| 26.2 | 在一个基点检验谱矩芽的代数性 · Testing moment germs at one base point | [`AlgebraicAtPoint`](formal/Unified/MomentGerms.lean#L18) |
| 26.2 | 只用谱数据和聚集读数恢复常谱 · Constant spectra from spectral data and accumulating readings | [`Hit`](formal/Unified/SpectralContact.lean#L18) · [`Fixed`](formal/Unified/SpectralContact.lean#L22) |
| 27 | 维数不限时有界采样的三个充要条件 · Three exact bounded-sampling tests across dimensions | [`DecidesEntropy`](formal/Unified/ExactSampling.lean#L19) · [`DecidesDrift`](formal/Unified/ExactSampling.lean#L24) · [`DecidesTogether`](formal/Unified/ExactSampling.lean#L29) |
| 27.1 | 有限个指数谐波的线性方程 · Linear equation for finitely many exponential harmonics | [`unit`](formal/Unified/HarmonicClock.lean#L14) · [`clock`](formal/Unified/HarmonicClock.lean#L23) · [`rotation`](formal/Unified/HarmonicClock.lean#L28) |
| 27.1 | 带归一化的多项式读出与二重零点 · Normalized polynomial observations and double roots | [`normalizer`](formal/Unified/HarmonicPolynomial.lean#L15) · [`observe`](formal/Unified/HarmonicPolynomial.lean#L22) |
| 27.1 | 任意有限相位集的反例与维数 · Counterexamples for finite phase sets and their dimensions | [`roots`](formal/Unified/FiniteSchedule.lean#L16) · [`Example`](formal/Unified/FiniteSchedule.lean#L26) |
| 27.2 | 有界复坐标的正定态嵌入 · Embedding bounded complex coordinates in positive states | [`pair`](formal/Unified/PairedStates.lean#L15) · [`scale`](formal/Unified/PairedStates.lean#L18) · [`pack`](formal/Unified/PairedStates.lean#L20) |
| 27.2 | 从右上块提取坐标并填回速度 · Extracting upper-right coordinates and restoring velocities | [`side`](formal/Unified/PairedDynamics.lean#L13) · [`extract`](formal/Unified/PairedDynamics.lean#L22) · [`lift`](formal/Unified/PairedDynamics.lean#L27) |
| 27.2 | 在线性方程中附加一个观测坐标 · Appending a linear observation to a system | [`modes`](formal/Unified/ObservationBlock.lean#L14) · [`attach`](formal/Unified/ObservationBlock.lean#L19) · [`drive`](formal/Unified/ObservationBlock.lean#L24) · [`Space`](formal/Unified/ObservationBlock.lean#L50) · [`path`](formal/Unified/ObservationBlock.lean#L52) |
| 27.3 | 逐坐标相位变化下的谱不变性 · Spectral invariance under coordinate phases | [`turn`](formal/Unified/PairedSpectrum.lean#L12) · [`phaseUnit`](formal/Unified/PairedSpectrum.lean#L30) |
| 27.3 | 相同样本数据与不同刚性的见证 · Witnesses with identical sample data and different rigidity | [`Witness`](formal/Unified/ObservationFailure.lean#L28) |
| 28 | 有限样本同时判定谱匹配和零漂移 · Finite tests for spectral matching and zero drift | [`Certificate`](formal/Unified/FiniteCertificate.lean#L21) |
| 28.1 | 实坐标上的复系数多项式观测 · Complex polynomial observations of real coordinates | [`RingOf`](formal/Unified/PolynomialTests.lean#L15) · [`atPoint`](formal/Unified/PolynomialTests.lean#L18) · [`Poly`](formal/Unified/PolynomialTests.lean#L21) · [`Vector`](formal/Unified/PolynomialTests.lean#L51) |
| 28.1 | 矩阵条目、伴随、幂与迹的多项式性 · Polynomial entries, adjoints, powers and traces | [`Entries`](formal/Unified/MatrixTests.lean#L16) · [`test`](formal/Unified/MatrixTests.lean#L47) |
| 28.1 | 完整复迹检验与谱的重数 · Full complex trace tests and spectral multiplicities | [`Matches`](formal/Unified/MomentTests.lean#L39) |
| 28.2 | 初值、生成元与两种转移的独立参数 · Initial data, generator and two independent transitions | [`transition`](formal/Unified/StepParameters.lean#L18) · [`Params`](formal/Unified/StepParameters.lean#L51) · [`start`](formal/Unified/StepParameters.lean#L62) · [`generator`](formal/Unified/StepParameters.lean#L64) · [`stepOne`](formal/Unified/StepParameters.lean#L67) · [`stepTwo`](formal/Unified/StepParameters.lean#L70) · [`sample`](formal/Unified/StepParameters.lean#L73) |
| 28.2 | 两步长格点与无理数小数部分采样 · Two-step grids and fractional parts of irrational multiples | [`grid`](formal/Unified/FixedDimension.lean#L19) · [`schedule`](formal/Unified/FixedDimension.lean#L38) |
| 28.2 | 平移缩放下统一的有限前缀 · One finite prefix under shifts and rescalings | [`prefixSet`](formal/Unified/TestPrefix.lean#L70) |
| 29 | 解析零点沿直线的有限消失阶 · Finite order of analytic zeros along a line | [`along`](formal/Unified/DirectionalZeros.lean#L18) |
| 29.1 | 沿固定方向构造解析坐标与局部逆 · An analytic coordinate and local inverse in one direction | [`changeCoord`](formal/Unified/RegularGraph.lean#L24) |
| 29.1 | 在保持参数的变换中拉回孤立零点 · Pulling back isolated zeros while preserving parameters | [`Isolated`](formal/Unified/FiberChart.lean#L16) · [`incl`](formal/Unified/FiberChart.lean#L35) |
| 29.2 | 用解析方程同时编码正谱与零谱 · Analytic equations encoding positive and zero levels | [`both`](formal/Unified/LogEquation.lean#L15) · [`combine`](formal/Unified/LogEquation.lean#L22) · [`logEq`](formal/Unified/LogEquation.lean#L30) |
| 29.2 | 用谱与对数辅助变量刻画合法读数 · Characterizing valid readings with spectral and logarithmic data | [`complexEq`](formal/Unified/ReadingEquation.lean#L19) · [`selfAdjoint`](formal/Unified/ReadingEquation.lean#L25) · [`Cut`](formal/Unified/ReadingEquation.lean#L34) · [`momentsEq`](formal/Unified/ReadingEquation.lean#L36) · [`residual`](formal/Unified/ReadingEquation.lean#L39) |
| 29.3 | 解析矩阵流及多次观测的联合参数 · Joint parameters for a matrix flow and repeated observations | [`Model`](formal/Unified/SamplingParameters.lean#L37) · [`Observation`](formal/Unified/SamplingParameters.lean#L40) · [`Data`](formal/Unified/SamplingParameters.lean#L42) · [`Joint`](formal/Unified/SamplingParameters.lean#L44) · [`curve`](formal/Unified/SamplingParameters.lean#L46) · [`equation`](formal/Unified/SamplingParameters.lean#L68) |
| 29.3 | 非刚性轨道上采样时刻与辅助解的孤立性 · Isolation of times and auxiliary data on nonrigid paths | [`fits`](formal/Unified/IsolatedSamples.lean#L37) · [`incidence`](formal/Unified/IsolatedSamples.lean#L64) |
| 29.3 | 投影到例外时间组及初步维数界 · Projection to exceptional tuples and a first dimension bound | [`Bad`](formal/Unified/ExceptionalTimes.lean#L21) · [`times`](formal/Unified/ExceptionalTimes.lean#L25) · [`budget`](formal/Unified/ExceptionalTimes.lean#L59) |
| 30.1 | 凯莱–哈密顿递推与伴随系统 · Cayley–Hamilton recurrence and companion system | [`scalarList`](formal/Unified/ScalarRecurrence.lean#L36) · [`companion`](formal/Unified/ScalarRecurrence.lean#L39) |
| 30.1 | 标量读数的解析参数化 · Analytic parametrization of scalar responses | [`Coeff`](formal/Unified/ScalarResponse.lean#L16) · [`matrixPart`](formal/Unified/ScalarResponse.lean#L18) · [`advance`](formal/Unified/ScalarResponse.lean#L36) · [`scalar`](formal/Unified/ScalarResponse.lean#L50) |
| 30.1 | 固定标量水平的例外时间组 · Exceptional time tuples for a fixed scalar level | [`scalarBad`](formal/Unified/ScalarExceptions.lean#L18) · [`testScalar`](formal/Unified/ScalarExceptions.lean#L21) · [`scalarInc`](formal/Unified/ScalarExceptions.lean#L24) |
| 30.1 | 从样本恢复厄米性和迹一 · Recovering Hermiticity and unit trace from samples | [`size`](formal/Unified/AffineDetection.lean#L22) · [`defect`](formal/Unified/AffineDetection.lean#L36) · [`firstSlot`](formal/Unified/AffineDetection.lean#L46) |
| 30.2 | 无迹厄米空间与迹一解的速度 · Traceless Hermitian space and trace-one velocities | [`trH`](formal/Unified/TraceSpace.lean#L21) · [`Tangent`](formal/Unified/TraceSpace.lean#L24) · [`embed`](formal/Unified/TraceSpace.lean#L26) · [`omegaH`](formal/Unified/TraceSpace.lean#L31) · [`center`](formal/Unified/TraceSpace.lean#L45) · [`AffineState`](formal/Unified/TraceSpace.lean#L62) |
| 30.2 | 降维生成元及初值的坐标表示 · Coordinates for the reduced generator and initial value | [`Inputs`](formal/Unified/AffineCoordinates.lean#L22) · [`Outputs`](formal/Unified/AffineCoordinates.lean#L23) · [`hBasis`](formal/Unified/AffineCoordinates.lean#L25) · [`zBasis`](formal/Unified/AffineCoordinates.lean#L27) · [`inputMap`](formal/Unified/AffineCoordinates.lean#L32) · [`outputMap`](formal/Unified/AffineCoordinates.lean#L35) · [`Operator`](formal/Unified/AffineCoordinates.lean#L38) · [`Reduced`](formal/Unified/AffineCoordinates.lean#L39) · [`extendOp`](formal/Unified/AffineCoordinates.lean#L41) · [`encode`](formal/Unified/AffineCoordinates.lean#L55) · [`reduceOp`](formal/Unified/AffineCoordinates.lean#L57) |
| 30.2 | 迹一厄米解的降维表示及维数 · Reduced representations of trace-one Hermitian paths | [`includeModel`](formal/Unified/ReducedModel.lean#L23) |
| 30.2 | 解析模型代入下的维数界 · Dimension bounds under analytic substitution | [`restricted`](formal/Unified/AnalyticSubfamily.lean#L21) · [`substitute`](formal/Unified/AnalyticSubfamily.lean#L24) |
| 30.2 | 未知生成元时的统一例外集 · Uniform exceptional set for unknown generators | [`threshold`](formal/Unified/UniformEntropy.lean#L24) |
| 30.3 | 酉换基保持方程、状态与谱 · Unitary coordinates preserve dynamics, validity and spectra | [`rotate`](formal/Unified/UnitaryCoordinates.lean#L22) |
| 30.3 | 酉共轭代表满足的线性条件 · Linear conditions on unitary representatives | [`off`](formal/Unified/CoordinateSlice.lean#L46) · [`rowIm`](formal/Unified/CoordinateSlice.lean#L53) · [`takeOne`](formal/Unified/CoordinateSlice.lean#L66) · [`gauge`](formal/Unified/CoordinateSlice.lean#L69) |
| 30.3 | 显式原像和核空间余维 · Explicit preimages and the codimension of the kernel | [`skewRow`](formal/Unified/SliceCodimension.lean#L22) · [`Slice`](formal/Unified/SliceCodimension.lean#L70) |
| 30.3 | 每个例外时间组都有规范代表 · Existence of a representative for each exceptional tuple | [`inSlice`](formal/Unified/SliceWitness.lean#L24) |
| 30.3 | 酉对称性改进的维数界 · Improved dimension bound by unitary symmetry | [`sliceThreshold`](formal/Unified/SliceBound.lean#L22) |
| 30.4 | 解析参数族非恒零成员的采样 · Sampling nonzero members of analytic families | [`exceptions`](formal/Unified/AnalyticFamily.lean#L16) · [`equations`](formal/Unified/AnalyticFamily.lean#L19) |
| 30.4 | 已知生成元时以合法时刻为参考 · Anchoring at a valid time with a known generator | [`fixedModel`](formal/Unified/FixedGenerator.lean#L25) · [`affineFault`](formal/Unified/FixedGenerator.lean#L28) |
| 30.4 | 固定生成元的例外集维数与有效性 · Exceptional dimension and effectiveness for a fixed generator | [`BadFor`](formal/Unified/KnownBound.lean#L21) |
| 31 | 构造非零有向频差互异的频率 · Frequencies with distinct nonzero directed gaps | [`tone`](formal/Unified/DistinctGaps.lean#L12) · [`pitch`](formal/Unified/DistinctGaps.lean#L42) · [`gap`](formal/Unified/DistinctGaps.lean#L43) |
| 31.1 | 由复特征标线性无关性恢复系数 · Recovering coefficients by independence of complex characters | [`wave`](formal/Unified/WaveCoefficients.lean#L12) · [`character`](formal/Unified/WaveCoefficients.lean#L34) · [`harmonic`](formal/Unified/WaveCoefficients.lean#L51) |
| 31.1 | 对角相位流的速度和厄米性 · Velocity and Hermiticity of a diagonal phase flow | [`byEntry`](formal/Unified/DiagonalFlow.lean#L13) · [`spin`](formal/Unified/DiagonalFlow.lean#L20) · [`speed`](formal/Unified/DiagonalFlow.lean#L21) |
| 31.1 | 非对角矩阵元给出的有界实信号 · A bounded real signal from off-diagonal entries | [`total`](formal/Unified/OffDiagonalSignal.lean#L13) · [`amplitude`](formal/Unified/OffDiagonalSignal.lean#L30) |
| 31.1 | 由维数构造样本处消失的非零信号 · A nonzero signal vanishing at samples by a dimension count | [`slope`](formal/Unified/Undersampling.lean#L15) · [`tests`](formal/Unified/Undersampling.lean#L17) |
| 31.2 | 对角酉共轭下的参考解 · Reference path under diagonal unitary conjugation | [`phases`](formal/Unified/PhaseConjugation.lean#L13) · [`rotating`](formal/Unified/PhaseConjugation.lean#L28) |
| 31.2 | 无迹对角扰动与非对角旋转的正交性 · Orthogonality of a traceless shift and an off-diagonal rotation | [`sign`](formal/Unified/AxisContrast.lean#L12) · [`contrast`](formal/Unified/AxisContrast.lean#L14) |
| 31.2 | 预先固定的生成元与参考轨道 · A preassigned generator and reference trajectory | [`generator`](formal/Unified/SignalOrbit.lean#L14) · [`weight`](formal/Unified/SignalOrbit.lean#L17) · [`base`](formal/Unified/SignalOrbit.lean#L19) · [`sampleState`](formal/Unified/SignalOrbit.lean#L21) · [`orbit`](formal/Unified/SignalOrbit.lean#L24) · [`reference`](formal/Unified/SignalOrbit.lean#L27) |
| 31.3 | 预定开集内选择有效时刻的最少数量 · Minimum adequate number of times in prescribed open sets | [`Adequate`](formal/Unified/ScheduleBounds.lean#L39) |
| 31.4 | 换指标时的方程、读数与例外集 · Reindexing the equation, readings and exceptional sets | [`Preserves`](formal/Unified/ChangeBasis.lean#L26) |
| 31.4 | 没有实聚点的全维数决定集 · A determining set in all dimensions without real accumulation | [`count`](formal/Unified/SparseSchedule.lean#L25) |
| 32 | 逐阶误差条件与带容差的熵读数 · Order-by-order tolerance and approximate entropy readings | [`SmallAt`](formal/Unified/FlatSamples.lean#L16) · [`Close`](formal/Unified/FlatSamples.lean#L19) |
| 32 | 单列样本表述与解析误差的零点 · Single-sequence formulation and zeros of analytic errors | [`Diagonal`](formal/Unified/ToleranceSequence.lean#L17) |
| 32.1 | 任意高阶逼近迫使两个解析系数消失 · Arbitrarily high orders force both analytic coefficients to vanish | [`Flat`](formal/Unified/FlatLog.lean#L16) |
| 32.2 | 标量容差决定刚性的充要条件 · Necessary and sufficient scalar tolerance condition | [`DecidesOn`](formal/Unified/ToleranceCriterion.lean#L21) · [`DecidesPositive`](formal/Unified/ToleranceCriterion.lean#L26) · [`DecidesRank`](formal/Unified/ToleranceCriterion.lean#L32) |
| 32.3 | 单位圆弦长乘积的上界与零点 · Bounds and zeros for a product of chords on the circle | [`halfChord`](formal/Unified/ChordMinorant.lean#L19) |
| 32.4 | 单个振幅参数与相位约化 · One amplitude parameter and reduction by phases | [`axis`](formal/Unified/AmplitudeLine.lean#L22) |
| 33.1 | 逐元平方和及其酉不变性 · Entrywise squared distance and its unitary invariance | [`energy`](formal/Unified/MatrixDistance.lean#L15) · [`weight`](formal/Unified/MatrixDistance.lean#L42) |
| 33.1 | 用本征基重叠表示平方距离 · Squared distance in terms of eigenbasis overlaps | [`overlap`](formal/Unified/SpectralDistance.lean#L15) |
| 33.1 | 态的熵亏损连续性界 · Continuity bound on state entropy deficits | [`factor`](formal/Unified/StateModulus.lean#L15) |
| 33.2 | 从附近合法态恢复线性约束 · Recovering linear constraints from nearby states | [`Sample`](formal/Unified/ApproximateStates.lean#L18) |
| 34 | 联合误差的共同见证与逐点选择 · Common witnesses and pointwise choice for joint errors | [`Both`](formal/Unified/JointBudget.lean#L20) · [`joint`](formal/Unified/JointBudget.lean#L23) |
| 34 | 同时控制矩阵距离与读数的正定反例对 · Positive definite paired examples controlling distance and reading | [`Pair`](formal/Unified/JointObstruction.lean#L19) · [`Decides`](formal/Unified/JointObstruction.lean#L38) · [`Hidden`](formal/Unified/JointObstruction.lean#L43) |
| 34.1 | 由有限覆盖构造非零实多项式 · A nonzero real polynomial from a finite cover | [`lowerPoly`](formal/Unified/MinorantPolynomial.lean#L17) |
| 34.1 | 实多项式检验与实解析函数检验的等价性 · Equivalence of real polynomial and analytic tests | [`Determines`](formal/Unified/PolynomialTolerance.lean#L17) |
| 34.2 | 在去心邻域内快于任意幂次的正误差 · Positive errors decaying faster than powers off the limit | [`rapid`](formal/Unified/RapidTolerance.lean#L19) |
| 35.2 | 最大混合态附近的实解析矩阵对数与熵亏损 · Real analytic matrix logarithm and entropy deficit near the mixed state | [`point`](formal/Unified/EntropyChart.lean#L141) · [`Fits`](formal/Unified/EntropyChart.lean#L164) |
| 35.3 | 厄米矩阵的二维非对角平面与相位共轭 · Off-diagonal Hermitian plane and phase conjugation | [`slot`](formal/Unified/CoherencePlane.lean#L18) · [`loc`](formal/Unified/CoherencePlane.lean#L45) |
| 35.3 | 正则半径与三个相位的熵微分 · A regular radius and the entropy differential at three phases | [`Valid`](formal/Unified/RadialFrame.lean#L17) · [`Hit`](formal/Unified/RadialFrame.lean#L122) · [`Frame`](formal/Unified/RadialFrame.lean#L127) |
| 35.5 | 补基并调整附加方向的读数响应 · Basis completion with normalized responses in the added directions | [`Coord`](formal/Unified/VisibleModes.lean#L16) · [`pairMap`](formal/Unified/VisibleModes.lean#L21) · [`Lift`](formal/Unified/VisibleModes.lean#L60) |
| 35.6 | 单个线性生成元、整圈返回与幂和分离 · One linear generator, full turns and separation by power sums | [`rate`](formal/Unified/SampleEvolution.lean#L18) · [`march`](formal/Unified/SampleEvolution.lean#L20) · [`velocity`](formal/Unified/SampleEvolution.lean#L24) · [`marchMap`](formal/Unified/SampleEvolution.lean#L35) · [`follow`](formal/Unified/SampleEvolution.lean#L74) · [`statePath`](formal/Unified/SampleEvolution.lean#L77) · [`Events`](formal/Unified/SampleEvolution.lean#L110) · [`timesOf`](formal/Unified/SampleEvolution.lean#L112) · [`origin`](formal/Unified/SampleEvolution.lean#L117) · [`growth`](formal/Unified/SampleEvolution.lean#L119) |
| 35.7 | 采样等式的一阶变化与非刚性开邻域 · First variations of samples and an open neighbourhood of nonrigidity | [`System`](formal/Unified/SamplingDirections.lean#L16) · [`samplePoint`](formal/Unified/SamplingDirections.lean#L31) · [`row`](formal/Unified/SamplingDirections.lean#L49) |
| 35.8 | 参数微分可逆与采样时刻的独立扰动 · Invertible parameter differential and independent time perturbations | [`Parameters`](formal/Unified/SamplingInverse.lean#L81) · [`observation`](formal/Unified/SamplingInverse.lean#L83) · [`constraints`](formal/Unified/SamplingInverse.lean#L85) · [`centre`](formal/Unified/SamplingInverse.lean#L88) |
| 35.9 | 基准椭圆与紧集上统一保持正定的反例 · The reference ellipse and positive definite failures on compact sets | [`Safe`](formal/Unified/SamplingWindow.lean#L19) · [`CircleSafe`](formal/Unified/SamplingWindow.lean#L33) · [`Usable`](formal/Unified/SamplingWindow.lean#L123) · [`Failure`](formal/Unified/SamplingWindow.lean#L145) |
| 35.11 | 失效开盒、正测度与正定窗口的精确阈值 · Open boxes of failures, positive measure and the exact window threshold | [`WindowAdequate`](formal/Unified/CriticalWindows.lean#L98) |
| 36.1 | 态的张成、可达基与极限逆映射 · Spanning states, reachable bases and a limiting inverse | [`core`](formal/Unified/Calibration.lean#L65) · [`FullCore`](formal/Unified/Calibration.lean#L68) |
| 36.2 | 共同可达态、紧性与深层前驱 · Common reachable states, compactness and arbitrarily deep predecessors | [`Deep`](formal/Unified/DeepHistories.lean#L14) · [`samples`](formal/Unified/DeepHistories.lean#L56) |
| 36.3 | 基变换与非负谱传递矩阵 · Basis changes and nonnegative spectral transport | [`states`](formal/Unified/FrameTransport.lean#L16) · [`ray`](formal/Unified/FrameTransport.lean#L18) · [`entry`](formal/Unified/FrameTransport.lean#L20) · [`responseRow`](formal/Unified/FrameTransport.lean#L81) · [`transition`](formal/Unified/FrameTransport.lean#L105) |
| 36.4 | 双随机传递与谱的反向恢复 · Doubly stochastic transport and spectral recovery | [`Law`](formal/Unified/PositiveStep.lean#L15) · [`Isospectral`](formal/Unified/PositiveStep.lean#L18) |
| 36.4 | 纯度、内积和紧集上的等距映射 · Purity, inner products and isometries of compact sets | [`Purity`](formal/Unified/PurityReturn.lean#L56) |
| 36.5 | 从可追溯制备到全态守恒的等价链 · Equivalences from predecessor preparations to all-state conservation | [`Access`](formal/Unified/FiniteCosmos.lean#L15) |
| 36.5 | 转置、退极化及有限追溯反例 · Transpose, depolarization and finite-depth counterexamples | [`BitMat`](formal/Unified/ClockExamples.lean#L12) · [`flipStep`](formal/Unified/ClockExamples.lean#L14) · [`noise`](formal/Unified/ClockExamples.lean#L32) · [`a0`](formal/Unified/ClockExamples.lean#L67) · [`a1`](formal/Unified/ClockExamples.lean#L68) |
| 37 | 双误差风险的下确界与标定增益 · Bayes risk from two costs and calibrated gain | [`Errors`](formal/Unified/DecisionRisk.lean#L12) · [`Calibrated`](formal/Unified/DecisionRisk.lean#L21) · [`risk`](formal/Unified/DecisionRisk.lean#L28) · [`bayes`](formal/Unified/DecisionRisk.lean#L31) · [`profile`](formal/Unified/DecisionRisk.lean#L34) · [`total`](formal/Unified/DecisionRisk.lean#L37) · [`Emulates`](formal/Unified/DecisionRisk.lean#L92) |
| 37 | 增益连续性与有限积分相等 · Continuity of gain and equality of finite integrals | [`residual`](formal/Unified/PriorLaws.lean#L14) |
| 37.1 | 向上误差集的分离与近似模拟 · Separation of upper cost sets and approximate simulation | [`upper`](formal/Unified/ErrorComparison.lean#L15) · [`Within`](formal/Unified/ErrorComparison.lean#L18) |
| 37.2 | 无穷总量相等仍有严格损失 · Strict loss despite equal infinite totals | [`halfMix`](formal/Unified/SingularLoss.lean#L42) · [`triple`](formal/Unified/SingularLoss.lean#L55) · [`merged`](formal/Unified/SingularLoss.lean#L57) |
| 37.3 | 实星代数上的归一正输入与量子误差 · Normalized positive inputs and errors on a real star algebra | [`Input`](formal/Unified/FieldStates.lean#L11) · [`square`](formal/Unified/FieldStates.lean#L20) · [`quantum`](formal/Unified/FieldStates.lean#L22) · [`Scalars`](formal/Unified/FieldStates.lean#L31) |
| 37.4 | 二次误差凸性与单侧 Schwarz 比较 · Convex quadratic costs and one-sided Schwarz comparison | [`Transport`](formal/Unified/QuantumComparison.lean#L23) |
| 37.5 | 直线变分、最优性与零方向 · Line variations, optimality and null directions | [`form`](formal/Unified/SquareGap.lean#L13) · [`defect`](formal/Unified/SquareGap.lean#L16) |
| 38 | 矩阵迹的唯一性与正交等距元的障碍 · Trace uniqueness for matrices and the obstruction from orthogonal isometries | [`Tracial`](formal/Unified/IntrinsicTrace.lean#L13) |
| 38.1 | 全矩阵实验的最优决策与最大混合参照 · Optimal matrix decisions with a maximally mixed reference | [`matrixInput`](formal/Unified/MatrixPrior.lean#L15) · [`whiteErrors`](formal/Unified/MatrixPrior.lean#L36) · [`decision`](formal/Unified/MatrixPrior.lean#L43) |
| 38.2 | 不变决策与群平均态的称序分解 · Invariant decisions and the split for a group average | [`fixed`](formal/Unified/MatrixSplit.lean#L14) |
| 38.3 | 解代数态对的拉回及切片比较 · Pulling back solution-algebra inputs and comparing slices | [`pull`](formal/Unified/CovariantSlice.lean#L22) |
| 39 | 先验积分与自然单位的变分读数 · Prior integrals and the variational reading in nats | [`parallelCost`](formal/Unified/KosakiRisk.lean#L13) · [`kosaki`](formal/Unified/KosakiRisk.lean#L16) · [`priorAt`](formal/Unified/KosakiRisk.lean#L19) |
| 39.1 | 相对熵变分表达式的变量替换 · Change of variables in a variational entropy formula | [`variationalCost`](formal/Unified/VariationalEntropy.lean#L15) · [`entropyVariational`](formal/Unified/VariationalEntropy.lean#L46) |
| 39.2 | 可测评分最优化及谱核积分 · Optimizing measurable rules and integrating the spectral kernel | [`Pair`](formal/Unified/SpectralRisk.lean#L9) · [`rules`](formal/Unified/SpectralRisk.lean#L23) · [`costs`](formal/Unified/SpectralRisk.lean#L26) |
| 39.3 | 概率对的非负谱核 · A nonnegative spectral kernel for two densities | [`densityKernel`](formal/Unified/SpectralKernel.lean#L11) · [`divergenceTerm`](formal/Unified/SpectralKernel.lean#L13) · [`fraction`](formal/Unified/SpectralKernel.lean#L16) · [`errorAt`](formal/Unified/SpectralKernel.lean#L18) |
| 39.4 | 一般决策空间的谱表示 · Spectral representation of general decision spaces | [`Represents`](formal/Unified/PencilRepresentation.lean#L12) · [`Represents.pair`](formal/Unified/PencilRepresentation.lean#L39) |
| 39.5 | 两正二次型和共同零空间 · Two positive forms and their common kernel | [`Axis`](formal/Unified/JointForms.lean#L12) · [`Forms`](formal/Unified/JointForms.lean#L14) · [`Diagonal`](formal/Unified/JointForms.lean#L24) |
| 39.5 | 去除共同零空间与有限维内积 · Removing the joint kernel and a finite inner product | [`Forms.restrict`](formal/Unified/RemoveKernel.lean#L12) · [`common`](formal/Unified/RemoveKernel.lean#L35) |
| 39.6 | 有限维正型对的同时对角化 · Simultaneous diagonalization for a finite positive pair | [`complement`](formal/Unified/FinitePencil.lean#L10) · [`response`](formal/Unified/FinitePencil.lean#L14) · [`value`](formal/Unified/FinitePencil.lean#L16) · [`Packet`](formal/Unified/FinitePencil.lean#L38) · [`Packet.eval`](formal/Unified/FinitePencil.lean#L46) · [`objective`](formal/Unified/FinitePencil.lean#L55) · [`chart`](formal/Unified/FinitePencil.lean#L58) |
| 39.7 | 任意线性决策空间的有限维逼近 · Finite-dimensional approximation of arbitrary linear decision spaces | [`fieldForms`](formal/Unified/FieldCuts.lean#L12) |
| 40 | 预解式族与先验变换 · Resolvent tests and the prior transform | [`delta`](formal/Unified/ResolventTests.lean#L9) · [`coord`](formal/Unified/ResolventTests.lean#L11) |
| 40.1 | 预解式差商与各阶矩 · Resolvent differences and moments of all orders | [`moment`](formal/Unified/PriorMoments.lean#L11) |
| 40.1 | 多项式逼近与测度的唯一确定 · Polynomial approximation and measure determination | [`average`](formal/Unified/AxisDetermination.lean#L11) |
| 40.2 | 聚点支集下的有限检测 · A finite integral test with an interior support limit | [`Accumulates`](formal/Unified/SparseRecovery.lean#L12) · [`meanGain`](formal/Unified/SparseRecovery.lean#L29) |
| 40.3 | 有理决策曲线与线性独立性 · Rational decision curves and linear independence | [`line`](formal/Unified/RationalDecisions.lean#L13) · [`poleProduct`](formal/Unified/RationalDecisions.lean#L14) · [`decisions`](formal/Unified/RationalDecisions.lean#L26) · [`score`](formal/Unified/RationalDecisions.lean#L42) |
| 40.3 | 有限结果下的最优评分与限制 · Optimal scores and restrictions with finitely many outcomes | [`discrete`](formal/Unified/FiniteScores.lean#L12) · [`Table`](formal/Unified/FiniteScores.lean#L23) · [`actual`](formal/Unified/FiniteScores.lean#L33) · [`white`](formal/Unified/FiniteScores.lean#L36) · [`data`](formal/Unified/FiniteScores.lean#L38) · [`weight`](formal/Unified/FiniteScores.lean#L40) |
| 41 | 历史纤维、规范等价与点态检测 · History fibers, gauge classes and point tests | [`CompleteData`](formal/Unified/RelationalGravity.lean#L14) · [`accessible`](formal/Unified/RelationalGravity.lean#L17) · [`point`](formal/Unified/RelationalGravity.lean#L52) · [`boundedScores`](formal/Unified/RelationalGravity.lean#L58) |
| 41.3 | 受约束方程的两侧拼接与支集控制 · Two-sided splicing and support for constrained equations | [`LocalAtGerms`](formal/Unified/GreenCut.lean#L12) · [`Band`](formal/Unified/GreenCut.lean#L33) · [`splice`](formal/Unified/GreenCut.lean#L40) · [`System`](formal/Unified/GreenCut.lean#L80) · [`test`](formal/Unified/GreenCut.lean#L98) · [`wave`](formal/Unified/GreenCut.lean#L101) · [`OneSide`](formal/Unified/GreenCut.lean#L103) · [`GreenBand`](formal/Unified/GreenCut.lean#L108) |
| 41.4 | 场方程关系与时带生成 · Field equations and time-band generation | [`OnShell`](formal/Unified/FieldNet.lean#L16) · [`sources`](formal/Unified/FieldNet.lean#L19) · [`observables`](formal/Unified/FieldNet.lean#L34) · [`matter`](formal/Unified/FieldNet.lean#L72) |
| 41.4 | 由源的单侧解导出场的守恒 · Field conservation from one-sided source solutions | [`CompletePair`](formal/Unified/FieldConservation.lean#L14) |
| 41.5 | 平直背景下线性化引力的微分恒等式 · Differential identities of linearized gravity on flat spacetime | [`Axis`](formal/Unified/FlatEinstein.lean#L10) · [`VectorField`](formal/Unified/FlatEinstein.lean#L11) · [`TensorField`](formal/Unified/FlatEinstein.lean#L12) · [`sign`](formal/Unified/FlatEinstein.lean#L14) · [`PartialCommutes`](formal/Unified/FlatEinstein.lean#L23) · [`box`](formal/Unified/FlatEinstein.lean#L26) · [`boxOne`](formal/Unified/FlatEinstein.lean#L29) · [`boxTwo`](formal/Unified/FlatEinstein.lean#L32) · [`divergence`](formal/Unified/FlatEinstein.lean#L35) · [`transverse`](formal/Unified/FlatEinstein.lean#L38) · [`metricTerm`](formal/Unified/FlatEinstein.lean#L41) · [`gauge`](formal/Unified/FlatEinstein.lean#L43) · [`einstein`](formal/Unified/FlatEinstein.lean#L46) |
| 41.6 | 规范约束与两侧波动解的接口 · Gauge constraints and two-sided wave data | [`SymmetricField`](formal/Unified/GravitySystem.lean#L14) · [`Realization`](formal/Unified/GravitySystem.lean#L16) · [`regular`](formal/Unified/GravitySystem.lean#L41) · [`linearGravity`](formal/Unified/GravitySystem.lean#L75) · [`WaveData`](formal/Unified/GravitySystem.lean#L102) |
| 42 | 膨胀背景上的约化作用量与哈密顿方程 · Reduced action and Hamilton equations on expanding backgrounds | [`reciprocal`](formal/Unified/FLRWModes.lean#L13) · [`stiffness`](formal/Unified/FLRWModes.lean#L15) · [`lagrangian`](formal/Unified/FLRWModes.lean#L18) |
| 42.1 | 局部解的拼接与有界区间延拓 · Patching local solutions and extending on bounded intervals | [`Solves`](formal/Unified/PatchFlow.lean#L12) · [`LocalSteps`](formal/Unified/PatchFlow.lean#L43) |
| 42.2 | 单模正则方程与辛积 · Canonical equations and symplectic products for one mode | [`Plane`](formal/Unified/HamiltonMode.lean#L13) · [`bracket`](formal/Unified/HamiltonMode.lean#L15) · [`field`](formal/Unified/HamiltonMode.lean#L17) · [`hamiltonian`](formal/Unified/HamiltonMode.lean#L25) · [`Mode`](formal/Unified/HamiltonMode.lean#L41) |
| 42.2 | 可逆正则流与相空间数据 · Reversible canonical flows and phase data | [`Frame`](formal/Unified/CanonicalFlow.lean#L11) · [`push`](formal/Unified/CanonicalFlow.lean#L27) · [`pull`](formal/Unified/CanonicalFlow.lean#L33) |
| 42.3 | 任意指标集上的有限支辛空间 · Finite-support symplectic space on any index set | [`Phase`](formal/Unified/ModeSpace.lean#L11) · [`symp`](formal/Unified/ModeSpace.lean#L15) · [`block`](formal/Unified/ModeSpace.lean#L71) |
| 42.3 | 全区间模解的存在唯一性和返回 · Existence, uniqueness and return of mode data on a slab | [`Solution`](formal/Unified/SlabDynamics.lean#L11) · [`forward`](formal/Unified/SlabDynamics.lean#L14) · [`backward`](formal/Unified/SlabDynamics.lean#L15) · [`OnSolutions`](formal/Unified/SlabDynamics.lean#L66) |
| 42.5 | 解标签的时带等价与无限模守恒 · Equivalence of solution labels and conservation for infinitely many modes | [`sector`](formal/Unified/CosmicField.lean#L15) |
| 43 | 单坐标复振幅与辛积 · Single-coordinate complex amplitudes and symplectic products | [`cost`](formal/Unified/GaussianAxis.lean#L10) · [`coord`](formal/Unified/GaussianAxis.lean#L12) · [`size`](formal/Unified/GaussianAxis.lean#L29) · [`wave`](formal/Unified/GaussianAxis.lean#L31) |
| 43.1 | 指数核的正半定性 · Positive semidefiniteness of the exponential kernel | [`formSum`](formal/Unified/GramPositive.lean#L13) · [`gram`](formal/Unified/GramPositive.lean#L16) |
| 43.1 | 多模高斯核与相位关系 · Multimode Gaussian kernels and phase identities | [`phase`](formal/Unified/GaussianKernel.lean#L9) · [`twist`](formal/Unified/GaussianKernel.lean#L23) · [`amplitude`](formal/Unified/GaussianKernel.lean#L25) · [`kernel`](formal/Unified/GaussianKernel.lean#L27) |
| 43.2 | 相干向量的半内积空间 · The semi-inner-product space of coherent vectors | [`Formal`](formal/Unified/KetSpace.lean#L11) · [`pair`](formal/Unified/KetSpace.lean#L15) · [`core`](formal/Unified/KetSpace.lean#L49) · [`shift`](formal/Unified/KetSpace.lean#L56) |
| 43.2 | 完备化与稠密的高斯向量族 · Completion and the total Gaussian family | [`Family`](formal/Unified/GaussianHilbert.lean#L12) · [`liftOp`](formal/Unified/GaussianHilbert.lean#L24) |
| 43.2 | Weyl 关系、等距性与真空读数 · Weyl relations, isometry and vacuum expectations | [`CCR`](formal/Unified/WeylRelations.lean#L14) · [`vector`](formal/Unified/WeylRelations.lean#L60) |
| 43.3 | 无限维数的见证 · A witness of infinite dimension | [`fluctuation`](formal/Unified/InfiniteField.lean#L13) |
| 43.4 | 有限激发向量的远端矩阵元 · Tail coefficients of finite excitations | [`kick`](formal/Unified/FiniteExcitation.lean#L12) · [`gauss`](formal/Unified/FiniteExcitation.lean#L14) · [`finiteVectors`](formal/Unified/FiniteExcitation.lean#L51) |
| 43.5 | 辐射背景上的共振解 · Resonant solutions on a radiation background | [`scale`](formal/Unified/Radiation.lean#L10) · [`last`](formal/Unified/Radiation.lean#L11) · [`ratio`](formal/Unified/Radiation.lean#L12) · [`pulse`](formal/Unified/Radiation.lean#L19) · [`Modes`](formal/Unified/Radiation.lean#L53) |
| 43.5 | 平直辐射背景的约化 Friedmann 方程 · Reduced Friedmann equations for a flat radiation background | [`rho`](formal/Unified/RadiationBackground.lean#L11) · [`pressure`](formal/Unified/RadiationBackground.lean#L12) |
| 43.6 | 膨胀时空中的读出和幺正实现障碍 · Readouts and an obstruction to unitary implementation in expansion | [`Resonant`](formal/Unified/ExpandingWeyl.lean#L14) · [`readout`](formal/Unified/ExpandingWeyl.lean#L30) |
| 43.7 | 混合参照和正方差估计 · Mixture references and a variance bound | [`blend`](formal/Unified/MixedReference.lean#L15) |
| 43.7 | 参照稀释与半比特上界 · Reference dilution and the half-bit bound | [`three_quarters`](formal/Unified/HalfBit.lean#L49) |
| 43.8 | 横向无迹约束的显式右逆与维数 · Right inverse and nullity for transverse traceless constraints | [`Triple`](formal/Unified/TensorTrace.lean#L13) · [`Six`](formal/Unified/TensorTrace.lean#L14) · [`constraints`](formal/Unified/TensorTrace.lean#L16) · [`entry`](formal/Unified/TensorTrace.lean#L25) · [`solve`](formal/Unified/TensorTrace.lean#L28) |
| 43.9 | 相干探针的反号读数 · Opposite readings of a coherent probe | [`position`](formal/Unified/GaussianSignal.lean#L13) |
| 43.9 | 环面波矢、频率与共振射线 · Torus wave vectors, frequencies and a resonant ray | [`ModeIndex`](formal/Unified/TensorTorus.lean#L10) · [`freq`](formal/Unified/TensorTorus.lean#L12) · [`width`](formal/Unified/TensorTorus.lean#L15) · [`ray`](formal/Unified/TensorTorus.lean#L34) · [`Demonstrates`](formal/Unified/TensorTorus.lean#L50) |
| 44.1 | 平方可和向量族上的对角提升 · Diagonal lifts on square-summable vector families | [`Pile`](formal/Unified/Amplification.lean#L13) · [`liftAux`](formal/Unified/Amplification.lean#L40) · [`liftOp`](formal/Unified/Amplification.lean#L51) |
| 44.1 | 算符矩阵元和交换关系 · Operator entries and commutation | [`component`](formal/Unified/OperatorMatrices.lean#L11) · [`column`](formal/Unified/OperatorMatrices.lean#L20) · [`entry`](formal/Unified/OperatorMatrices.lean#L34) |
| 44.1 | 正交投影与双交换子轨道逼近 · Orthogonal projection and bicommutant orbit approximation | [`orbitMap`](formal/Unified/JointOrbit.lean#L12) · [`cyclic`](formal/Unified/JointOrbit.lean#L19) |
| 44.2 | 同一算符及其伴随的联合稠密性 · Joint density for an operator and its adjoint | [`mask`](formal/Unified/StrongStar.lean#L23) · [`choose`](formal/Unified/StrongStar.lean#L25) · [`tests`](formal/Unified/StrongStar.lean#L33) |
| 44.3 | 合并两个检验向量族 · Combining two test families | [`together`](formal/Unified/PairedTest.lean#L11) · [`pickAux`](formal/Unified/PairedTest.lean#L17) · [`pick`](formal/Unified/PairedTest.lean#L22) · [`unpack`](formal/Unified/PairedTest.lean#L31) · [`paired`](formal/Unified/PairedTest.lean#L39) |
| 44.3 | 双交换子与向量实现的代价恢复 · Bicommutant and recovery of vector-implemented costs | [`generated`](formal/Unified/NormalCosts.lean#L14) · [`Implements`](formal/Unified/NormalCosts.lean#L35) |
| 44.4 | 单位向量和混合态的实现 · Implementations for unit vectors and mixtures | [`atom`](formal/Unified/NormalVectors.lean#L25) · [`mixture`](formal/Unified/NormalVectors.lean#L28) |
| 44.4 | 复场代数与最小冯诺依曼代数 · Complex field algebra and the smallest von Neumann algebra | [`complexify`](formal/Unified/ClosedField.lean#L19) · [`complexSector`](formal/Unified/ClosedField.lean#L36) |
| 44.5 | 辐射环面在闭代数上的守恒 · Conservation for the radiation torus on the closed algebra | [`ClosedResult`](formal/Unified/ClosedTorus.lean#L11) |
| 44.7 | 定理 97 的两个解析界 · The two analytic bounds in Theorem 97 | [`SignalRange`](formal/Unified/PaperSignal.lean#L12) |
| 45.4 | 迹反转配对和纯规范抵消 · Trace-reversed pairing and pure gauge cancellation | [`Testing`](formal/Unified/TracePair.lean#L13) · [`contraction`](formal/Unified/TracePair.lean#L22) · [`vect`](formal/Unified/TracePair.lean#L24) · [`plain`](formal/Unified/TracePair.lean#L27) · [`probe`](formal/Unified/TracePair.lean#L30) |
| 45.4 | 紧支分部积分与物理源约束的充要性 · Integration by parts and equivalence of the physical constraint | [`TestTensor`](formal/Unified/TraceDivergence.lean#L12) |
| 45.6 | 由解空间上的测试函数导出生成元关系 · Generator relations derived from tests on the solution space | [`MetricSolutions`](formal/Unified/SolutionGravity.lean#L14) · [`label`](formal/Unified/SolutionGravity.lean#L17) · [`presented`](formal/Unified/SolutionGravity.lean#L19) · [`decodeTest`](formal/Unified/SolutionGravity.lean#L22) · [`generator`](formal/Unified/SolutionGravity.lean#L26) |

## 分节导航 · By section

PDF 页码在两版中一致。每个定理链接直接指向 Lean 源码。

Both PDFs use the same pagination. Each theorem below links to its source line.

<a id="sec-1"></a>
### 1　问题、已有工作与主要结果 · Problem, background and main results

[中文，第 5 页](../paper.md#sec-1) · [English, p. 5](../paper.en.md#sec-1)

[`first_paper`](formal/Unified/Bridge.lean#L58) · [`prediction_case`](formal/Unified/Information.lean#L42) · [`T28`](formal/Unified/PaperOrbit.lean#L22) · [`T71`](formal/Unified/PaperCosmos.lean#L49) · [`T96`](formal/Unified/PaperClosure.lean#L26)

<a id="sec-2"></a>
### 2　二元预测实验 · The binary prediction experiment

[中文，第 6 页](../paper.md#sec-2) · [English, p. 6](../paper.en.md#sec-2)

[`D1`](formal/Unified/Paper.lean#L28) · [`label_formulas`](formal/Unified/Quadratic.lean#L10) · [`standardized`](formal/Unified/Binary.lean#L14) · [`constant_risk`](formal/Unified/Quadratic.lean#L26) · [`risk_by_levels`](formal/Unified/Quadratic.lean#L47) · [`hermitian_pair_real`](formal/Unified/Quadratic.lean#L38) · [`pair_risk`](formal/Unified/Binary.lean#L53) · [`binary_gain`](formal/Unified/Binary.lean#L84) · [`pair_conservation`](formal/Unified/Binary.lean#L97)

<a id="sec-2-1"></a>
### 2.1　最优读数与谱公式 · Optimal scores and the spectral formula

[中文，第 7 页](../paper.md#sec-2-1) · [English, p. 7](../paper.en.md#sec-2-1)

[`T1`](formal/Unified/Paper.lean#L55) · [`diagonal_value`](formal/Unified/Twirl.lean#L21) · [`experiment_gap`](formal/Unified/Quadratic.lean#L80) · [`unique_value_optimum`](formal/Unified/Quadratic.lean#L131) · [`value_witness`](formal/Unified/Twirl.lean#L94) · [`half_atom`](formal/Unified/Bridge.lean#L38) · [`first_paper`](formal/Unified/Bridge.lean#L58) · [`gain_zero_iff`](formal/Unified/Correspondence.lean#L30)

<a id="sec-3"></a>
### 3　从两个优化问题定义称与序 · Two optimizations for symmetry and order

[中文，第 8 页](../paper.md#sec-3) · [English, p. 8](../paper.en.md#sec-3)

[`D2`](formal/Unified/Paper.lean#L38) · [`T2`](formal/Unified/Paper.lean#L81) · [`compact_average`](formal/Unified/Compact.lean#L47) · [`invariant`](formal/Unified/Haar.lean#L27) · [`same_value`](formal/Unified/Haar.lean#L54) · [`haar_optimum`](formal/Unified/Haar.lean#L68) · [`haar_minimax`](formal/Unified/Haar.lean#L82) · [`trial_parts`](formal/Unified/Operational.lean#L83)

<a id="sec-3-1"></a>
### 3.1　总量不变时，两项如何交换 · Redistribution at fixed total information

[中文，第 9 页](../paper.md#sec-3-1) · [English, p. 9](../paper.en.md#sec-3-1)

[`rotation_coordinates`](formal/Unified/Qubit.lean#L181) · [`average`](formal/Unified/Qubit.lean#L61) · [`rotation_gain`](formal/Unified/Qubit.lean#L196) · [`rotation_entropy`](formal/Unified/Qubit.lean#L215) · [`distinct_crossings`](formal/Unified/Qubit.lean#L167)

<a id="sec-4"></a>
### 4　按先验测度统一两种定义 · One definition indexed by a prior measure

[中文，第 10 页](../paper.md#sec-4) · [English, p. 10](../paper.en.md#sec-4)

[`D3`](formal/Unified/Paper.lean#L49) · [`T3`](formal/Unified/Paper.lean#L96) · [`point_information`](formal/Unified/Correspondence.lean#L22) · [`prediction_case`](formal/Unified/Information.lean#L42) · [`information_nonnegative`](formal/Unified/Information.lean#L49) · [`information_integrable`](formal/Unified/Information.lean#L79) · [`information_total`](formal/Unified/Information.lean#L95) · [`compact_relative`](formal/Unified/RelativeEntropy.lean#L122)

<a id="sec-4-1"></a>
### 4.1　积分核与零本征值 · The integral kernel at the spectral boundary

[中文，第 11 页](../paper.md#sec-4-1) · [English, p. 11](../paper.en.md#sec-4-1)

[`density_eq`](formal/Unified/Integral.lean#L87) · [`density_continuous`](formal/Unified/Endpoints.lean#L11) · [`density_at_zero`](formal/Unified/Endpoints.lean#L16) · [`density_at_one`](formal/Unified/Endpoints.lean#L33) · [`integrate_atom`](formal/Unified/Integral.lean#L55) · [`prior_integral`](formal/Unified/Law.lean#L21) · [`chi_square_identity`](formal/Unified/Endpoints.lean#L39)

<a id="sec-4-2"></a>
### 4.2　群平均后的两项相对熵 · Relative entropies after group averaging

[中文，第 12 页](../paper.md#sec-4-2) · [English, p. 12](../paper.en.md#sec-4-2)

[`matching`](formal/Unified/Haar.lean#L63) · [`averaging_identity`](formal/SymmetryOrderLaw/Twirl.lean#L33) · [`zero_block_sqrt`](formal/Unified/Support.lean#L82) · [`supported_of_moments`](formal/Unified/Support.lean#L97) · [`relative_uniform`](formal/Unified/RelativeEntropy.lean#L90) · [`relative_twirl`](formal/Unified/RelativeEntropy.lean#L59) · [`compact_relative`](formal/Unified/RelativeEntropy.lean#L122)

<a id="sec-5"></a>
### 5　有限个先验判定完整谱 · A finite test for the full spectrum

[中文，第 13 页](../paper.md#sec-5) · [English, p. 13](../paper.en.md#sec-5)

[`T4`](formal/Unified/Paper.lean#L116) · [`gain_resolvent`](formal/Unified/Reconstruction.lean#L13) · [`step_deriv`](formal/Unified/Rolle.lean#L58) · [`wr_zero_above`](formal/Unified/Rolle.lean#L72) · [`enough_shifts`](formal/Unified/Polynomial.lean#L94) · [`finite_test`](formal/Unified/Sampling.lean#L55) · [`universal_iff`](formal/Unified/Master.lean#L31)

<a id="sec-5-1"></a>
### 5.1　三维算例与线性重构 · Reconstruction in dimension three

[中文，第 14 页](../paper.md#sec-5-1) · [English, p. 14](../paper.en.md#sec-5-1)

[`polynomial_fits`](formal/Unified/Reconstruction.lean#L59) · [`unique_reconstruction`](formal/Unified/Reconstruction.lean#L70) · [`cubic_data`](formal/Unified/Reconstruction.lean#L127) · [`cubic_equation_iff`](formal/Unified/Reconstruction.lean#L109) · [`cubic_solution`](formal/Unified/Reconstruction.lean#L115) · [`cubic_recovery`](formal/Unified/Reconstruction.lean#L137)

<a id="sec-6"></a>
### 6　有限次混合熵测量 · Finite entropy tests by mixing

[中文，第 15 页](../paper.md#sec-6) · [English, p. 15](../paper.en.md#sec-6)

[`T5`](formal/Unified/Paper.lean#L133) · [`blend_spectrum`](formal/Unified/Mixture.lean#L20) · [`slope_entropy`](formal/Unified/Dilution.lean#L73) · [`curvature_entropy`](formal/Unified/Dilution.lean#L85) · [`gain_curvature`](formal/Unified/Dilution.lean#L97) · [`rolle_anchored`](formal/Unified/Dilution.lean#L12) · [`entropy_samples`](formal/Unified/EntropySamples.lean#L11) · [`dilution`](formal/Unified/Law.lean#L30) · [`mixed_tests`](formal/Unified/Mixture.lean#L72)

<a id="sec-6-1"></a>
### 6.1　两种守恒何时可以互推 · When the two laws imply each other

[中文，第 16 页](../paper.md#sec-6-1) · [English, p. 16](../paper.en.md#sec-6-1)

[`T6`](formal/Unified/Paper.lean#L147) · [`sampling_grid`](formal/Unified/Family.lean#L15) · [`white_prediction`](formal/Unified/Family.lean#L46) · [`white_entropy`](formal/Unified/Family.lean#L61) · [`white_path`](formal/Unified/Family.lean#L69) · [`convex_family_equivalence`](formal/Unified/Family.lean#L88) · [`family_total_iff`](formal/Unified/Correspondence.lean#L74)

<a id="sec-7"></a>
### 7　从实际准备条件推出统一守恒 · Conservation from preparation hypotheses

[中文，第 17 页](../paper.md#sec-7) · [English, p. 17](../paper.en.md#sec-7)

[`T7`](formal/Unified/Paper.lean#L159) · [`nonscalar_iff`](formal/Unified/MinimumOverlap.lean#L26) · [`bottom_le`](formal/Unified/MinimumOverlap.lean#L17) · [`minimum_iff`](formal/Unified/MinimumOverlap.lean#L49) · [`minimum_glb`](formal/Unified/MinimumOverlap.lean#L62) · [`law_from_full_rank`](formal/SymmetryOrderLaw/FullRank.lean#L69) · [`conservation_from_overlap`](formal/Unified/MinimumOverlap.lean#L84)

<a id="sec-7-1"></a>
### 7.1　从混合一致性到最低谱投影 · From mixtures to the lowest spectral projection

[中文，第 18 页](../paper.md#sec-7-1) · [English, p. 18](../paper.en.md#sec-7-1)

[`generator`](formal/SymmetryOrderLaw/Mixing.lean#L113) · [`flow`](formal/SymmetryOrderLaw/Histories.lean#L56) · [`full_rank_dense`](formal/SymmetryOrderLaw/FullRank.lean#L27) · [`closure_trials`](formal/SymmetryOrderLaw/Approximation.lean#L28) · [`beats_of_dense`](formal/SymmetryOrderLaw/Minimum.lean#L97) · [`minimum_layer`](formal/SymmetryOrderLaw/Minimum.lean#L77) · [`recover_face`](formal/SymmetryOrderLaw/Density.lean#L144)

<a id="sec-7-2"></a>
### 7.2　逐层恢复与零漂移 · Recovering every layer and proving zero drift

[中文，第 19 页](../paper.md#sec-7-2) · [English, p. 19](../paper.en.md#sec-7-2)

[`raised_ray`](formal/SymmetryOrderLaw/Lowest.lean#L41) · [`all_layers`](formal/SymmetryOrderLaw/Lowest.lean#L142) · [`pairs_from_minimum`](formal/SymmetryOrderLaw/Recovery.lean#L106) · [`branch_rate_zero`](formal/SymmetryOrderLaw/Branches.lean#L41) · [`block_power_rate`](formal/Unified/MinimumOverlap.lean#L76) · [`drift_iff_spectrum`](formal/SymmetryOrderLaw/Equivalence.lean#L91) · [`drift_iff_every_total`](formal/Unified/Correspondence.lean#L98)

<a id="sec-8"></a>
### 8　尺度称序和的有限判据 · Finite tests for the scale family

[中文，第 20 页](../paper.md#sec-8) · [English, p. 20](../paper.en.md#sec-8)

[`T8`](formal/Unified/Paper.lean#L179) · [`purity_zero_scale`](formal/Unified/Endpoints.lean#L51) · [`scale_resolvent`](formal/Unified/Scales.lean#L9) · [`enough_shifts`](formal/Unified/Polynomial.lean#L94) · [`scale_test`](formal/Unified/Scales.lean#L21) · [`scales_iff_priors`](formal/Unified/Scales.lean#L62)

<a id="sec-8-1"></a>
### 8.1　从完整尺度曲线恢复熵亏损 · Recovering entropy from the scale curve

[中文，第 21 页](../paper.md#sec-8-1) · [English, p. 21](../paper.en.md#sec-8-1)

[`T9`](formal/Unified/Paper.lean#L197) · [`uniform_scale`](formal/Unified/Endpoints.lean#L57) · [`logMoment_zero`](formal/Unified/ScaleIntegral.lean#L46) · [`scale_atom_integral`](formal/Unified/ScaleIntegral.lean#L55) · [`scale_entropy`](formal/Unified/ScaleIntegral.lean#L96) · [`scale_transform`](formal/Unified/ScaleIntegral.lean#L118) · [`scale_counterexample`](formal/Unified/ScaleSplit.lean#L89)

<a id="sec-9"></a>
### 9　保单位通道下的单输入判据 · One input through a unital channel

[中文，第 22 页](../paper.md#sec-9) · [English, p. 22](../paper.en.md#sec-9)

[`T10`](formal/Unified/Paper.lean#L208) · [`representation`](formal/SymmetryOrder/Quantum/Choi.lean#L63) · [`transition_doubly`](formal/SymmetryOrder/Core.lean#L656) · [`atom_hasDerivAt`](formal/Unified/OneInput.lean#L11) · [`remainder`](formal/Unified/Strict.lean#L20) · [`transfer_remainder`](formal/Unified/OneInput.lean#L26) · [`transition_equality`](formal/Unified/OneInput.lean#L50) · [`unital_spectrum`](formal/Unified/OneInput.lean#L86)

<a id="sec-9-1"></a>
### 9.1　同一通道的三态判据 · Three inputs for a single channel

[中文，第 23 页](../paper.md#sec-9-1) · [English, p. 23](../paper.en.md#sec-9-1)

[`T11`](formal/Unified/Paper.lean#L224) · [`entropy_white`](formal/Unified/Channels.lean#L82) · [`entropy_criterion`](formal/Unified/Probes.lean#L30) · [`criterion`](formal/SymmetryOrder/Prediction/ThreeStates.lean#L28) · [`three_iff`](formal/SymmetryOrder/Quantum/Exact.lean#L109) · [`three_tests`](formal/Unified/Master.lean#L86)

<a id="sec-10"></a>
### 10　三维中的两个精确反例 · Two exact counterexamples in dimension three

[中文，第 24 页](../paper.md#sec-10) · [English, p. 24](../paper.en.md#sec-10)

[`integer_checks`](formal/Unified/ExactExamples.lean#L26) · [`common_third`](formal/Unified/ExactExamples.lean#L11) · [`same_bits_different_gain`](formal/Unified/Examples.lean#L23) · [`same_gain_different_bits`](formal/Unified/Examples.lean#L48) · [`matrix_separations`](formal/Unified/ExactExamples.lean#L40)

<a id="sec-11"></a>
### 11　去掉制备假设后，什么仍然成立 · What survives without preparation assumptions?

[中文，第 25 页](../paper.md#sec-11) · [English, p. 25](../paper.en.md#sec-11)

[`T12`](formal/Unified/PaperExtension.lean#L24) · [`dimension_iff`](formal/Unified/Threshold.lean#L134) · [`small_family`](formal/Unified/Threshold.lean#L38) · [`all_measures`](formal/Unified/Comparison.lean#L113) · [`separate_failures`](formal/Unified/Threshold.lean#L108)

<a id="sec-11-1"></a>
### 11.1　把守恒写成有限个谱差的平衡 · Conservation as a finite balance of spectral gaps

[中文，第 26 页](../paper.md#sec-11-1) · [English, p. 26](../paper.en.md#sec-11-1)

[`D4`](formal/Unified/PaperExtension.lean#L28) · [`exists_grid`](formal/Unified/Interpolation.lean#L22) · [`gain_secant`](formal/Unified/Balance.lean#L20) · [`gain_bend`](formal/Unified/Balance.lean#L31) · [`log_bend`](formal/Unified/Balance.lean#L13) · [`interpolation`](formal/Unified/Interpolation.lean#L78)

<a id="sec-11-2"></a>
### 11.2　精确分解与谱的可比较性 · Exact decomposition and comparable spectra

[中文，第 27 页](../paper.md#sec-11-2) · [English, p. 27](../paper.en.md#sec-11-2)

[`T13`](formal/Unified/PaperExtension.lean#L33) · [`deltas`](formal/Unified/Balance.lean#L77) · [`cancel_iff`](formal/Unified/Balance.lean#L50) · [`balances`](formal/Unified/Balance.lean#L88) · [`all_cuts`](formal/Unified/Balance.lean#L96) · [`ordered_test`](formal/Unified/Balance.lean#L114) · [`finite_order`](formal/Unified/FiniteOrder.lean#L30) · [`convex_order`](formal/Unified/FiniteOrder.lean#L34)

<a id="sec-11-3"></a>
### 11.3　三种量词下的最弱条件 · Weakest conditions for three quantifiers

[中文，第 28 页](../paper.md#sec-11-3) · [English, p. 28](../paper.en.md#sec-11-3)

[`T14`](formal/Unified/PaperExtension.lean#L40) · [`family_both`](formal/Unified/Sharp.lean#L49) · [`every_subfamily`](formal/Unified/Sharp.lean#L63) · [`allowed_iff`](formal/Unified/Sharp.lean#L77) · [`jump_read`](formal/Unified/Sharp.lean#L123) · [`largest`](formal/Unified/Sharp.lean#L134)

<a id="sec-11-4"></a>
### 11.4　跨历史的有限次比较 · Finite comparisons across histories

[中文，第 29 页](../paper.md#sec-11-4) · [English, p. 29](../paper.en.md#sec-11-4)

[`D5`](formal/Unified/PaperExtension.lean#L48) · [`T15`](formal/Unified/PaperExtension.lean#L54) · [`linked_value`](formal/Unified/Connections.lean#L18) · [`connected_tests`](formal/Unified/Connections.lean#L39) · [`mixed_tests`](formal/Unified/Mixture.lean#L72)

<a id="sec-11-5"></a>
### 11.5　一次收缩何时足够 · When one contraction rule suffices

[中文，第 30 页](../paper.md#sec-11-5) · [English, p. 30](../paper.en.md#sec-11-5)

[`scaled_cut`](formal/Unified/Connections.lean#L79) · [`dominates_reflect`](formal/Unified/Connections.lean#L88) · [`descending`](formal/Unified/Adaptive.lean#L26) · [`adaptive_complete`](formal/Unified/Adaptive.lean#L61) · [`one_step_iff`](formal/Unified/Adaptive.lean#L82) · [`original_implies`](formal/Unified/Adaptive.lean#L92) · [`stationary_iff`](formal/Unified/Adaptive.lean#L102)

<a id="sec-11-6"></a>
### 11.6　只在两个时刻逼近 · Approximation at two times

[中文，第 31 页](../paper.md#sec-11-6) · [English, p. 31](../paper.en.md#sec-11-6)

[`D6`](formal/Unified/PaperExtension.lean#L65) · [`T16`](formal/Unified/PaperExtension.lean#L69) · [`pair_equal`](formal/Unified/NearWhite.lean#L38) · [`simultaneous`](formal/Unified/NearWhite.lean#L47) · [`local_suffices`](formal/Unified/Approximate.lean#L39) · [`approximate`](formal/Unified/Approximate.lean#L50)

<a id="sec-11-7"></a>
### 11.7　连续性与严格削弱的实例 · Continuity and a strict weakening

[中文，第 32 页](../paper.md#sec-11-7) · [English, p. 32](../paper.en.md#sec-11-7)

[`continuous_reading`](formal/Unified/Continuity.lean#L37) · [`level_continuous`](formal/Unified/Continuity.lean#L60) · [`dense`](formal/Unified/Rays.lean#L22) · [`no_step`](formal/Unified/Rays.lean#L72) · [`not_convex`](formal/Unified/DenseFamily.lean#L14) · [`two_time`](formal/Unified/DenseFamily.lean#L68) · [`strict_example`](formal/Unified/StrictExample.lean#L30) · [`rotation_unitary`](formal/Unified/Rotation.lean#L18) · [`changes`](formal/Unified/Rotation.lean#L65) · [`rotation_gain`](formal/Unified/Rotation.lean#L54)

<a id="sec-11-8"></a>
### 11.8　只保留一个原假设为何不够 · Why neither original hypothesis suffices alone

[中文，第 33 页](../paper.md#sec-11-8) · [English, p. 33](../paper.en.md#sec-11-8)

[`T17`](formal/Unified/PaperExtension.lean#L78) · [`nonsingular`](formal/Unified/LocalChart.lean#L22) · [`log_ratios`](formal/Unified/LocalChart.lean#L54) · [`derivative`](formal/Unified/LocalChart.lean#L67) · [`independent`](formal/Unified/LocalChart.lean#L115) · [`trace_bound`](formal/Unified/AnalyticPaths.lean#L15)

<a id="sec-11-9"></a>
### 11.9　升维与两类反例族 · Lifting the paths to every higher dimension

[中文，第 34 页](../paper.md#sec-11-9) · [English, p. 34](../paper.en.md#sec-11-9)

[`pad_density`](formal/Unified/Padding.lean#L58) · [`pad_read`](formal/Unified/Padding.lean#L72) · [`analytic_paths`](formal/Unified/AnalyticPaths.lean#L36) · [`analytic_counter`](formal/Unified/Threshold.lean#L53) · [`insert_constant`](formal/Unified/Threshold.lean#L84) · [`separate_failures`](formal/Unified/Threshold.lean#L108)

<a id="sec-11-10"></a>
### 11.10　常系数线性轨道上的不对称性 · Asymmetry on an autonomous linear orbit

[中文，第 35 页](../paper.md#sec-11-10) · [English, p. 35](../paper.en.md#sec-11-10)

[`T18`](formal/Unified/PaperExtension.lean#L86) · [`shifted`](formal/Unified/Orbit.lean#L28) · [`state`](formal/Unified/Orbit.lean#L55) · [`resolvent`](formal/Unified/Orbit.lean#L74) · [`autonomous`](formal/Unified/Autonomous.lean#L52) · [`exact_failure`](formal/Unified/Autonomous.lean#L66) · [`T28`](formal/Unified/PaperOrbit.lean#L22) · [`T35`](formal/Unified/PaperSamples.lean#L21) · [`T39`](formal/Unified/PaperWindow.lean#L16)

<a id="sec-11-11"></a>
### 11.11　两个失衡见证的逐项核算 · Checking two failures knot by knot

[中文，第 36 页](../paper.md#sec-11-11) · [English, p. 36](../paper.en.md#sec-11-11)

[`common_third`](formal/Unified/ExactExamples.lean#L11) · [`same_gain_different_bits`](formal/Unified/Examples.lean#L48) · [`gain_secant`](formal/Unified/Balance.lean#L20) · [`T13`](formal/Unified/PaperExtension.lean#L33) · [`T14`](formal/Unified/PaperExtension.lean#L40) · [`plotted_cuts`](formal/Unified/FiniteOrder.lean#L45) · [`plotted_weights`](formal/Unified/FiniteOrder.lean#L55)

<a id="sec-12"></a>
### 12　混合比例最少需要几个 · How many fractions are necessary?

[中文，第 37 页](../paper.md#sec-12) · [English, p. 37](../paper.en.md#sec-12)

[`D7`](formal/Unified/PaperExtension.lean#L93) · [`T19`](formal/Unified/PaperExtension.lean#L97) · [`sample_iff`](formal/Unified/Labels.lean#L73) · [`log_sample`](formal/Unified/Labels.lean#L53) · [`gain_shift`](formal/Unified/Sampling.lean#L34) · [`selective_matrix`](formal/Unified/Realize.lean#L75)

<a id="sec-12-1"></a>
### 12.1　导数的独立性 · Independence of the derivatives

[中文，第 38 页](../paper.md#sec-12-1) · [English, p. 38](../paper.en.md#sec-12-1)

[`extend_list`](formal/Unified/Selective.lean#L12) · [`first_exists`](formal/Unified/Encode.lean#L15) · [`make_plan`](formal/Unified/Encode.lean#L40) · [`curvature`](formal/Unified/Sensors.lean#L86) · [`inverse_powers`](formal/Unified/Poles.lean#L11) · [`separating`](formal/Unified/Sensors.lean#L104) · [`replace_row`](formal/Unified/Evaluation.lean#L31) · [`small_nodes`](formal/Unified/Evaluation.lean#L71)

<a id="sec-12-2"></a>
### 12.2　迹为一的约束 · Enforcing the trace constraint

[中文，第 39 页](../paper.md#sec-12-2) · [English, p. 39](../paper.en.md#sec-12-2)

[`log_obstruction`](formal/Unified/LogEdge.lean#L10) · [`log_continuation`](formal/Unified/Normalize.lean#L43) · [`probability_nodes`](formal/Unified/Normalize.lean#L66) · [`clearing_analytic`](formal/Unified/Sensors.lean#L141) · [`boundary_analytic`](formal/Unified/Sensors.lean#L148) · [`singular_split`](formal/Unified/Sensors.lean#L164) · [`nonsingular_nodes`](formal/Unified/Sensors.lean#L178)

<a id="sec-12-3"></a>
### 12.3　让一个读数独立变化 · Changing a single reading

[中文，第 40 页](../paper.md#sec-12-3) · [English, p. 40](../paper.en.md#sec-12-3)

[`record_derivative`](formal/Unified/Control.lean#L28) · [`local_control`](formal/Unified/Control.lean#L48) · [`prescribe`](formal/Unified/Control.lean#L74) · [`selective`](formal/Unified/Selective.lean#L33) · [`diag_regular`](formal/Unified/Realize.lean#L58) · [`fixed_iff`](formal/Unified/Realize.lean#L67) · [`selective_matrix`](formal/Unified/Realize.lean#L75)

<a id="sec-12-4"></a>
### 12.4　两个方向共用的精确下界 · A sharp bound for both directions

[中文，第 41 页](../paper.md#sec-12-4) · [English, p. 41](../paper.en.md#sec-12-4)

[`T20`](formal/Unified/PaperExtension.lean#L105) · [`batch_iff`](formal/Unified/Cost.lean#L15) · [`enough`](formal/Unified/Cost.lean#L46) · [`few_nonempty`](formal/Unified/LowerBound.lean#L18) · [`few_settings`](formal/Unified/LowerBound.lean#L47) · [`fixed_cost`](formal/Unified/Cost.lean#L65)

<a id="sec-12-5"></a>
### 12.5　固定历史族后的例外集合 · Exceptional fractions for a fixed family

[中文，第 42 页](../paper.md#sec-12-5) · [English, p. 42](../paper.en.md#sec-12-5)

[`T21`](formal/Unified/PaperExtension.lean#L110) · [`exceptional`](formal/Unified/Exceptions.lean#L16) · [`prescribed_exceptions`](formal/Unified/Exceptions.lean#L31) · [`almost_every`](formal/Unified/Exceptions.lean#L57) · [`countable_tests`](formal/Unified/Exceptions.lean#L77)

<a id="sec-13"></a>
### 13　多项式线段上的熵等号条件 · Entropy equality on a polynomial segment

[中文，第 43 页](../paper.md#sec-13) · [English, p. 43](../paper.en.md#sec-13)

[`T22`](formal/Unified/PaperExtension.lean#L120) · [`entropy_product`](formal/Unified/Profile.lean#L41) · [`log_gap`](formal/Unified/LogGap.lean#L10) · [`quotient_rigidity`](formal/Unified/LogGap.lean#L37) · [`product_unique`](formal/Unified/Profile.lean#L30) · [`strict_polynomial`](formal/Unified/StrictPolynomial.lean#L12)

<a id="sec-13-1"></a>
### 13.1　混合读数最多留下两种谱 · At most two spectra for mixed readings

[中文，第 44 页](../paper.md#sec-13-1) · [English, p. 44](../paper.en.md#sec-13-1)

[`T23`](formal/Unified/PaperExtension.lean#L127) · [`barycenter`](formal/Unified/Between.lean#L10) · [`observed_increases`](formal/Unified/Between.lean#L23) · [`polynomial_between`](formal/Unified/Between.lean#L34) · [`no_middle`](formal/Unified/Between.lean#L70) · [`at_most_two`](formal/Unified/TwoSpectra.lean#L46)

<a id="sec-13-2"></a>
### 13.2　一项熵与多项预测的最优配比 · One entropy setting and several gain settings

[中文，第 45 页](../paper.md#sec-13-2) · [English, p. 45](../paper.en.md#sec-13-2)

[`matrix_data`](formal/Unified/HybridLaw.lean#L15) · [`connected`](formal/Unified/TwoSpectra.lean#L77) · [`hybrid_suffices`](formal/Unified/HybridLaw.lean#L41) · [`hybrid_lower`](formal/Unified/HybridCost.lean#L13) · [`hybrid_cost`](formal/Unified/HybridCost.lean#L48)

<a id="sec-13-3"></a>
### 13.3　两种原始读数同时守恒 · Joint conservation of the original readings

[中文，第 46 页](../paper.md#sec-13-3) · [English, p. 46](../paper.en.md#sec-13-3)

[`T24`](formal/Unified/PaperExtension.lean#L134) · [`three_continuous`](formal/Unified/HybridLaw.lean#L51) · [`both_without_iso`](formal/Unified/Both.lean#L12) · [`three_jump`](formal/Unified/Joint.lean#L37) · [`joint_threshold`](formal/Unified/Joint.lean#L53)

<a id="sec-13-4"></a>
### 13.4　三维等值曲线的两次取值 · Two points on a three-dimensional level curve

[中文，第 47 页](../paper.md#sec-13-4) · [English, p. 47](../paper.en.md#sec-13-4)

[`bounds`](formal/Unified/Arc.lean#L17) · [`least`](formal/Unified/Arc.lean#L29) · [`inverse_sum`](formal/Unified/Arc.lean#L48) · [`constant_gain`](formal/Unified/Arc.lean#L59) · [`log_small`](formal/Unified/Dip.lean#L15) · [`falls`](formal/Unified/Dip.lean#L28) · [`two_hits`](formal/Unified/Dip.lean#L59)

<a id="sec-13-5"></a>
### 13.5　从曲线辨认三个门槛 · Reading the three thresholds

[中文，第 48 页](../paper.md#sec-13-5) · [English, p. 48](../paper.en.md#sec-13-5)

[`entropy_continuous`](formal/Unified/Dip.lean#L51) · [`two_hits`](formal/Unified/Dip.lean#L59) · [`distinct`](formal/Unified/Joint.lean#L16) · [`T12`](formal/Unified/PaperExtension.lean#L24) · [`T20`](formal/Unified/PaperExtension.lean#L105) · [`T24`](formal/Unified/PaperExtension.lean#L134)

<a id="sec-13-6"></a>
### 13.6　两类读数任意搭配的总数下界 · Minimum total size across all allocations

[中文，第 49 页](../paper.md#sec-13-6) · [English, p. 49](../paper.en.md#sec-13-6)

[`T25`](formal/Unified/PaperExtension.lean#L139) · [`omitted_label`](formal/Unified/AnyList.lean#L13) · [`short_list`](formal/Unified/AnyList.lean#L42) · [`optimal_list`](formal/Unified/AnyList.lean#L55)

<a id="sec-13-7"></a>
### 13.7　连续历史的最弱端点条件 · The weakest pair condition for continuous paths

[中文，第 50 页](../paper.md#sec-13-7) · [English, p. 50](../paper.en.md#sec-13-7)

[`T26`](formal/Unified/PaperExtension.lean#L143) · [`curves_iff`](formal/Unified/Components.lean#L23) · [`components_iff`](formal/Unified/Components.lean#L55)

<a id="sec-13-8"></a>
### 13.8　连续情形为何没有最大允许关系 · Why there need not be a largest relation

[中文，第 51 页](../paper.md#sec-13-8) · [English, p. 51](../paper.en.md#sec-13-8)

[`T27`](formal/Unified/PaperExtension.lean#L146) · [`edge_pair`](formal/Unified/Greatest.lean#L16) · [`edge_three`](formal/Unified/Greatest.lean#L24) · [`edge_protects`](formal/Unified/Greatest.lean#L29) · [`greatest_full`](formal/Unified/Greatest.lean#L51) · [`greatest_iff`](formal/Unified/Greatest.lean#L57)

<a id="sec-14"></a>
### 14　一条完整轨道上的熵刚性 · Entropy rigidity on one complete orbit

[中文，第 52 页](../paper.md#sec-14) · [English, p. 52](../paper.en.md#sec-14)

[`T28`](formal/Unified/PaperOrbit.lean#L22) · [`T28_source`](formal/Unified/PaperOrbit.lean#L111) · [`T28_compact`](formal/Unified/PaperOrbit.lean#L127) · [`full_trace_iff`](formal/Unified/PaperOrbit.lean#L104) · [`monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) · [`loop_rigidity`](formal/Unified/LoopOrbit.lean#L23) · [`equivalence`](formal/Unified/EntropyOrbit.lean#L38)

<a id="sec-14-1"></a>
### 14.1　守恒的方向与适用范围 · Implications for families of orbits

[中文，第 53 页](../paper.md#sec-14-1) · [English, p. 53](../paper.en.md#sec-14-1)

[`T29`](formal/Unified/PaperOrbit.lean#L34) · [`family`](formal/Unified/EntropyOrbit.lean#L48) · [`prediction`](formal/Unified/EntropyOrbit.lean#L59) · [`T17`](formal/Unified/PaperExtension.lean#L78) · [`T18`](formal/Unified/PaperExtension.lean#L86)

<a id="sec-14-2"></a>
### 14.2　对标量观测求导 · Differentiating scalar observations

[中文，第 54 页](../paper.md#sec-14-2) · [English, p. 54](../paper.en.md#sec-14-2)

[`time_operator`](formal/Unified/OrbitObservations.lean#L37) · [`bounded`](formal/Unified/OrbitObservations.lean#L52) · [`orbit_analytic`](formal/Unified/OrbitObservations.lean#L61) · [`reflection`](formal/Unified/BoundedChain.lean#L35) · [`no_chain`](formal/Unified/BoundedModes.lean#L16)

<a id="sec-14-3"></a>
### 14.3　频率与相位闭包 · Frequencies and the phase closure

[中文，第 55 页](../paper.md#sec-14-3) · [English, p. 55](../paper.en.md#sec-14-3)

[`finite_modes`](formal/Unified/BoundedModes.lean#L43) · [`solution`](formal/Unified/Oscillations.lean#L15) · [`pure_frequency`](formal/Unified/Oscillations.lean#L27) · [`expansion`](formal/Unified/MatrixPhases.lean#L29) · [`joint_compact`](formal/Unified/PhaseClosure.lean#L44) · [`extend_level`](formal/Unified/MatrixPhases.lean#L64)

<a id="sec-14-4"></a>
### 14.4　允许的整数方向 · Admissible integer directions

[中文，第 56 页](../paper.md#sec-14-4) · [English, p. 56](../paper.en.md#sec-14-4)

[`decompose`](formal/Unified/IntegralCoordinates.lean#L22) · [`product_form`](formal/Unified/PhaseReduction.lean#L33) · [`joint_mul`](formal/Unified/PhaseClosure.lean#L50) · [`translated`](formal/Unified/Resonance.lean#L51) · [`wave_primitive`](formal/Unified/Waves.lean#L56)

<a id="sec-14-5"></a>
### 14.5　为何整条圆周都在闭包中 · Why each whole circle lies in the closure

[中文，第 57 页](../paper.md#sec-14-5) · [English, p. 57](../paper.en.md#sec-14-5)

[`cover`](formal/Unified/PhasePeak.lean#L52) · [`peak_mem`](formal/Unified/PeakCombination.lean#L35) · [`translate_nonpos`](formal/Unified/FiniteTranslates.lean#L14) · [`impossible`](formal/Unified/FiniteTranslates.lean#L28) · [`reaches`](formal/Unified/PhaseReduction.lean#L15)

<a id="sec-14-6"></a>
### 14.6　只需证明一个圆周命题 · Reduction to a single circle

[中文，第 58 页](../paper.md#sec-14-6) · [English, p. 58](../paper.en.md#sec-14-6)

[`transfer`](formal/Unified/PhaseReduction.lean#L46) · [`arc_field`](formal/Unified/LaurentCircle.lean#L30) · [`circle_of`](formal/Unified/LaurentCircle.lean#L55) · [`phase_moments`](formal/Unified/EntropyCircles.lean#L31) · [`from_criterion`](formal/Unified/EntropyCircles.lean#L43)

<a id="sec-14-7"></a>
### 14.7　在同一重数类型上取聚点 · Accumulation with fixed multiplicities

[中文，第 59 页](../paper.md#sec-14-7) · [English, p. 59](../paper.en.md#sec-14-7)

[`moments`](formal/Unified/TimeContinuation.lean#L17) · [`graph`](formal/Unified/RecurringPattern.lean#L15) · [`recurring`](formal/Unified/RecurringPattern.lean#L50) · [`same_zero`](formal/Unified/RecurringPattern.lean#L65) · [`polynomials`](formal/Unified/SpectralCoordinates.lean#L49)

<a id="sec-14-8"></a>
### 14.8　重根处的解析坐标 · Analytic coordinates at a repeated root

[中文，第 60 页](../paper.md#sec-14-8) · [English, p. 60](../paper.en.md#sec-14-8)

[`polynomials`](formal/Unified/SpectralCoordinates.lean#L49) · [`identity_jacobian`](formal/Unified/SpectralCoordinates.lean#L85) · [`chart_inverse`](formal/Unified/LocalBranches.lean#L29) · [`select`](formal/Unified/LocalBranches.lean#L38)

<a id="sec-14-9"></a>
### 14.9　从局部正根回到全部谱 · From local positive roots to the entire spectrum

[中文，第 61 页](../paper.md#sec-14-9) · [English, p. 61](../paper.en.md#sec-14-9)

[`continues`](formal/Unified/DeterminantGerm.lean#L40) · [`algebraic`](formal/Unified/DeterminantGerm.lean#L63) · [`via_positive`](formal/Unified/ZeroBranches.lean#L46) · [`via_criterion`](formal/Unified/TimeContinuation.lean#L38) · [`continue_spectrum`](formal/Unified/TimeContinuation.lean#L23)

<a id="sec-15"></a>
### 15　代数根与对数的解析延拓 · Continuing algebraic roots and logarithms

[中文，第 62 页](../paper.md#sec-15) · [English, p. 62](../paper.en.md#sec-15)

[`angle_trans`](formal/Unified/CircleElement.lean#L30) · [`parameter_model`](formal/Unified/BranchModel.lean#L14) · [`model`](formal/Unified/ClearBranches.lean#L51) · [`bezout`](formal/Unified/ClearBranches.lean#L27) · [`local_equation`](formal/Unified/BranchModel.lean#L72)

<a id="sec-15-1"></a>
### 15.1　正则基点与局部对数 · Regular points and local logarithms

[中文，第 63 页](../paper.md#sec-15-1) · [English, p. 63](../paper.en.md#sec-15-1)

[`regular_cofinite`](formal/Unified/RegularFiber.lean#L19) · [`simple`](formal/Unified/RegularFiber.lean#L49) · [`invertible`](formal/Unified/HolomorphicRoot.lean#L38) · [`log_chart`](formal/Unified/HolomorphicRoot.lean#L64) · [`angle_avoid`](formal/Unified/CircleElement.lean#L24)

<a id="sec-15-2"></a>
### 15.2　统一邻域与任意路径的提升 · Uniform charts and lifts of continuous paths

[中文，第 64 页](../paper.md#sec-15-2) · [English, p. 64](../paper.en.md#sec-15-2)

[`T30`](formal/Unified/PaperOrbit.lean#L42) · [`neighborhood`](formal/Unified/RootNeighborhood.lean#L50) · [`disk`](formal/Unified/RegularDisks.lean#L32) · [`path_lift`](formal/Unified/PathLifting.lean#L56) · [`unique`](formal/Unified/UniquePathLift.lean#L21) · [`germs`](formal/Unified/UniquePathLift.lean#L37)

<a id="sec-15-3"></a>
### 15.3　延拓链与带标号的返回 · Continuation chains and labelled returns

[中文，第 65 页](../paper.md#sec-15-3) · [English, p. 65](../paper.en.md#sec-15-3)

[`shift`](formal/Unified/ContinuationChain.lean#L42) · [`along`](formal/Unified/ReachableTuples.lean#L15) · [`chain_iff_joined`](formal/Unified/PathMonodromy.lean#L52) · [`returns_iff`](formal/Unified/PathMonodromy.lean#L56)

<a id="sec-15-4"></a>
### 15.4　把实熵等式变成全纯恒等式 · From real entropy to a holomorphic identity

[中文，第 66 页](../paper.md#sec-15-4) · [English, p. 66](../paper.en.md#sec-15-4)

[`enter`](formal/Unified/RealSheet.lean#L14) · [`angle_separate`](formal/Unified/CircleElement.lean#L15) · [`extend`](formal/Unified/RegularStart.lean#L58) · [`positive_arc`](formal/Unified/CircleProducts.lean#L16) · [`entropic`](formal/Unified/EntropyPeriod.lean#L44)

<a id="sec-15-5"></a>
### 15.5　返回周期给出的约束 · Constraints from return periods

[中文，第 67 页](../paper.md#sec-15-5) · [English, p. 67](../paper.en.md#sec-15-5)

[`T31`](formal/Unified/PaperOrbit.lean#L51) · [`period_relation`](formal/Unified/EntropyPeriod.lean#L56) · [`agree_height`](formal/Unified/ContinuationChain.lean#L65) · [`on_chain`](formal/Unified/ClosedProducts.lean#L42) · [`simultaneous_relations`](formal/Unified/PeriodSpace.lean#L31)

<a id="sec-15-6"></a>
### 15.6　凸参数域上的单值延拓 · Single-valued continuation on convex domains

[中文，第 68 页](../paper.md#sec-15-6) · [English, p. 68](../paper.en.md#sec-15-6)

[`uniform`](formal/Unified/LogSection.lean#L26) · [`thicken`](formal/Unified/ConvexTubes.lean#L18) · [`slide`](formal/Unified/ConvexTubes.lean#L37) · [`radial`](formal/Unified/ConvexTubes.lean#L50) · [`lift_convex`](formal/Unified/ConvexLift.lean#L16)

<a id="sec-15-7"></a>
### 15.7　可达根组的有限枚举 · Enumerating reachable root tuples

[中文，第 69 页](../paper.md#sec-15-7) · [English, p. 69](../paper.en.md#sec-15-7)

[`accessible_finite`](formal/Unified/ReachableTuples.lean#L43) · [`frame`](formal/Unified/TupleEnumeration.lean#L37) · [`reached`](formal/Unified/TupleEnumeration.lean#L45) · [`inj`](formal/Unified/TupleEnumeration.lean#L56) · [`bij`](formal/Unified/TupleEnumeration.lean#L65)

<a id="sec-15-8"></a>
### 15.8　消去分支标号的首一多项式 · A monic polynomial independent of labelling

[中文，第 70 页](../paper.md#sec-15-8) · [English, p. 70](../paper.en.md#sec-15-8)

[`monic_branches`](formal/Unified/ReachablePolynomial.lean#L27) · [`vanishes`](formal/Unified/ReachablePolynomial.lean#L34) · [`formula`](formal/Unified/ReachablePolynomial.lean#L44) · [`analytic_value`](formal/Unified/ReachablePolynomial.lean#L52)

<a id="sec-16"></a>
### 16　穿孔圆盘与有限次绕行 · Punctured disks and finite returns

[中文，第 71 页](../paper.md#sec-16) · [English, p. 71](../paper.en.md#sec-16)

[`small_exp`](formal/Unified/LogOrder.lean#L15) · [`first_return`](formal/Unified/FiniteReturn.lean#L55) · [`height_repeats`](formal/Unified/FiniteReturn.lean#L74) · [`finite_center`](formal/Unified/SphereExtension.lean#L41) · [`infinite_center`](formal/Unified/SphereExtension.lean#L56)

<a id="sec-16-1"></a>
### 16.1　用幂映射消去多值性 · Removing branching by a power map

[中文，第 72 页](../paper.md#sec-16-1) · [English, p. 72](../paper.en.md#sec-16-1)

[`local_log`](formal/Unified/PowerDescent.lean#L15) · [`on_exp`](formal/Unified/PowerDescent.lean#L34) · [`holomorphic`](formal/Unified/PowerDescent.lean#L64) · [`root_after_power`](formal/Unified/PunctureUnit.lean#L16)

<a id="sec-16-2"></a>
### 16.2　由根界排除本性奇点 · A root bound excludes essential singularities

[中文，第 73 页](../paper.md#sec-16-2) · [English, p. 73](../paper.en.md#sec-16-2)

[`common_exponent`](formal/Unified/ScaledCauchy.lean#L43) · [`scaled_cauchy`](formal/Unified/ScaledCauchy.lean#L16) · [`root_limit`](formal/Unified/MeromorphicRoots.lean#L14) · [`meromorphic_root`](formal/Unified/MeromorphicRoots.lean#L39) · [`algebraic_pole`](formal/Unified/MeromorphicRoots.lean#L64)

<a id="sec-16-3"></a>
### 16.3　一次绕行如何决定零极阶 · How one turn determines the order

[中文，第 74 页](../paper.md#sec-16-3) · [English, p. 74](../paper.en.md#sec-16-3)

[`exp_constant`](formal/Unified/LogOrder.lean#L22) · [`order_zero`](formal/Unified/LogOrder.lean#L50) · [`unit_after_power`](formal/Unified/PunctureUnit.lean#L34) · [`covered_unit`](formal/Unified/PunctureUnit.lean#L52)

<a id="sec-16-4"></a>
### 16.4　从覆盖回到原坐标 · Returning to the original coordinate

[中文，第 75 页](../paper.md#sec-16-4) · [English, p. 75](../paper.en.md#sec-16-4)

[`pickRoot_limit`](formal/Unified/BranchLimits.lean#L16) · [`from_cover`](formal/Unified/BranchLimits.lean#L34) · [`puncture_limit`](formal/Unified/BranchLimits.lean#L51) · [`infinite_center`](formal/Unified/SphereExtension.lean#L56)

<a id="sec-16-5"></a>
### 16.5　球面延拓与乘积恒定 · Extension to the sphere and constant products

[中文，第 76 页](../paper.md#sec-16-5) · [English, p. 76](../paper.en.md#sec-16-5)

[`sphere`](formal/Unified/SphereExtension.lean#L14) · [`value_constant`](formal/Unified/SphereExtension.lean#L69) · [`branchPoly_constant`](formal/Unified/ClosedProducts.lean#L17) · [`finite_choices`](formal/Unified/ClosedProducts.lean#L21) · [`on_chain`](formal/Unified/ClosedProducts.lean#L42)

<a id="sec-16-6"></a>
### 16.6　正交补的整数坐标 · Integer coordinates in the orthogonal complement

[中文，第 77 页](../paper.md#sec-16-6) · [English, p. 77](../paper.en.md#sec-16-6)

[`orthogonality`](formal/Unified/IntegralOrthogonal.lean#L39) · [`lattice`](formal/Unified/IntegralOrthogonal.lean#L58) · [`integral_span`](formal/Unified/IntegralOrthogonal.lean#L68) · [`finite_basis`](formal/Unified/IntegralOrthogonal.lean#L86) · [`twice`](formal/Unified/PeriodPairing.lean#L16)

<a id="sec-16-7"></a>
### 16.7　严格单调性逐项固定正根 · Strict monotonicity fixes each positive root

[中文，第 78 页](../paper.md#sec-16-7) · [English, p. 78](../paper.en.md#sec-16-7)

[`simultaneous_products`](formal/Unified/PeriodSpace.lean#L41) · [`real_perp`](formal/Unified/PeriodSpace.lean#L51) · [`log_difference`](formal/Unified/PeriodPairing.lean#L35) · [`strict_pairing`](formal/Unified/StrictLogPairing.lean#L22) · [`positive_points`](formal/Unified/PeriodSpace.lean#L60)

<a id="sec-16-8"></a>
### 16.8　从圆弧返回物理时间 · From an arc back to physical time

[中文，第 79 页](../paper.md#sec-16-8) · [English, p. 79](../paper.en.md#sec-16-8)

[`rigidity`](formal/Unified/MonodromyRigidity.lean#L16) · [`positive_arc`](formal/Unified/CircleProducts.lean#L16) · [`travel`](formal/Unified/RegularStart.lean#L39) · [`circle_of`](formal/Unified/LaurentCircle.lean#L55) · [`monodromy_rigidity`](formal/Unified/LoopOrbit.lean#L18) · [`T28`](formal/Unified/PaperOrbit.lean#L22)

<a id="sec-17"></a>
### 17　以乘积为参数的第二种证明 · A second proof using the product as parameter

[中文，第 80 页](../paper.md#sec-17) · [English, p. 80](../paper.en.md#sec-17)

[`T32`](formal/Unified/PaperOrbit.lean#L60) · [`constant_product`](formal/Unified/ConstantProducts.lean#L65) · [`exchange`](formal/Unified/ProductParameter.lean#L16) · [`rigidity`](formal/Unified/LoopFisher.lean#L51) · [`loop_rigidity`](formal/Unified/LoopOrbit.lean#L23)

<a id="sec-17-1"></a>
### 17.1　选取整条正则圆周 · Choosing a regular circle

[中文，第 81 页](../paper.md#sec-17-1) · [English, p. 81](../paper.en.md#sec-17-1)

[`avoid`](formal/Unified/RegularStart.lean#L26) · [`ordinary`](formal/Unified/RegularStart.lean#L33) · [`accumulate`](formal/Unified/RegularStart.lean#L46) · [`from_real`](formal/Unified/RealSheet.lean#L35) · [`circles`](formal/Unified/ClosedLoop.lean#L31)

<a id="sec-17-2"></a>
### 17.2　固定基点只有有限个加权对数值 · Finitely many weighted log values at one point

[中文，第 82 页](../paper.md#sec-17-2) · [English, p. 82](../paper.en.md#sec-17-2)

[`periods`](formal/Unified/LogPeriods.lean#L45) · [`return_value`](formal/Unified/LogPeriods.lean#L72) · [`finite_heights`](formal/Unified/LogPeriods.lean#L81) · [`propagate`](formal/Unified/SheetContinuation.lean#L46) · [`local_transport`](formal/Unified/HeightTransport.lean#L58)

<a id="sec-17-3"></a>
### 17.3　无限多次绕行与导数平方和 · Repeated turns and a sum of squares

[中文，第 83 页](../paper.md#sec-17-3) · [English, p. 83](../paper.en.md#sec-17-3)

[`path`](formal/Unified/ClosedLoop.lean#L16) · [`loop`](formal/Unified/ClosedLoop.lean#L44) · [`constant_product`](formal/Unified/ConstantProducts.lean#L65) · [`fisher`](formal/Unified/LoopFisher.lean#L32) · [`positive_rigidity`](formal/Unified/GermRigidity.lean#L36)

<a id="sec-18"></a>
### 18　原时间上的微分代数证明 · Differential algebra in the original time

[中文，第 84 页](../paper.md#sec-18) · [English, p. 84](../paper.en.md#sec-18)

[`T33`](formal/Unified/PaperOrbit.lean#L65) · [`uncountable`](formal/Unified/EntropyOrbit.lean#L16) · [`fibers`](formal/Unified/EntropyOrbit.lean#L32) · [`matrix_modes`](formal/Unified/OrbitModes.lean#L59) · [`rigidity`](formal/Unified/GermRigidity.lean#L51)

<a id="sec-18-1"></a>
### 18.1　解析分式与常数域 · Analytic fractions and the constant field

[中文，第 85 页](../paper.md#sec-18-1) · [English, p. 85](../paper.en.md#sec-18-1)

[`nonzero`](formal/Unified/AnalyticFractions.lean#L51) · [`rep_iff`](formal/Unified/GermValues.lean#L22) · [`rate_exists`](formal/Unified/GermDerivative.lean#L36) · [`constants`](formal/Unified/GermLogarithm.lean#L33) · [`log_rate`](formal/Unified/GermLogarithm.lean#L65)

<a id="sec-18-2"></a>
### 18.2　把导子限制在代数扩张中 · Restricting differentiation to the extension

[中文，第 86 页](../paper.md#sec-18-2) · [English, p. 86](../paper.en.md#sec-18-2)

[`stable_generated`](formal/Unified/DifferentialFields.lean#L21) · [`simple_root`](formal/Unified/DifferentialFields.lean#L58) · [`algebraic_rate`](formal/Unified/DifferentialFields.lean#L70) · [`stable_cover`](formal/Unified/AlgebraicModes.lean#L57) · [`cover_constants`](formal/Unified/AlgebraicModes.lean#L64)

<a id="sec-18-3"></a>
### 18.3　对数关系的消元 · Eliminating logarithmic relations

[中文，第 87 页](../paper.md#sec-18-3) · [English, p. 87](../paper.en.md#sec-18-3)

[`scale`](formal/Unified/LogRows.lean#L19) · [`sub`](formal/Unified/LogRows.lean#L23) · [`differentiate`](formal/Unified/EntropyRows.lean#L17) · [`closed`](formal/Unified/EntropyRows.lean#L27) · [`eliminate`](formal/Unified/LogRows.lean#L28)

<a id="sec-18-4"></a>
### 18.4　选择独立模态与欧拉导子 · Independent modes and Euler derivations

[中文，第 88 页](../paper.md#sec-18-4) · [English, p. 88](../paper.en.md#sec-18-4)

[`minimal`](formal/Unified/DirectionBasis.lean#L51) · [`remove_one`](formal/Unified/DirectionBasis.lean#L43) · [`unique`](formal/Unified/RationalDirection.lean#L33) · [`euler_exists`](formal/Unified/RationalDirection.lean#L79) · [`commutes`](formal/Unified/CommutingDirections.lean#L42)

<a id="sec-18-5"></a>
### 18.5　消去常数差并交换参数 · Absorbing a constant and exchanging parameters

[中文，第 89 页](../paper.md#sec-18-5) · [English, p. 89](../paper.en.md#sec-18-5)

[`mixed`](formal/Unified/CommutingDirections.lean#L20) · [`discrepancy`](formal/Unified/CommutingDirections.lean#L26) · [`kills_algebraic`](formal/Unified/DifferentialFields.lean#L63) · [`exchange`](formal/Unified/DirectionBasis.lean#L15) · [`change_parameter`](formal/Unified/DirectionBasis.lean#L33)

<a id="sec-18-6"></a>
### 18.6　由共轭求和降到有理函数域 · Descent to rational functions by conjugation

[中文，第 90 页](../paper.md#sec-18-6) · [English, p. 90](../paper.en.md#sec-18-6)

[`sum_branches`](formal/Unified/BranchNorm.lean#L18) · [`galois_descent`](formal/Unified/BranchNorm.lean#L28) · [`descent`](formal/Unified/BranchNorm.lean#L42) · [`normalized`](formal/Unified/LogObstruction.lean#L17)

<a id="sec-18-7"></a>
### 18.7　无穷远处的次数障碍 · The degree obstruction at infinity

[中文，第 91 页](../paper.md#sec-18-7) · [English, p. 91](../paper.en.md#sec-18-7)

[`rat_log`](formal/Unified/ProperFraction.lean#L84) · [`sum_terms`](formal/Unified/ProperFraction.lean#L47) · [`excludes_constant`](formal/Unified/ProperFraction.lean#L54) · [`no_primitive`](formal/Unified/LogObstruction.lean#L45) · [`primitive`](formal/Unified/ModeRigidity.lean#L66)

<a id="sec-18-8"></a>
### 18.8　从平方和返回全局谱 · From a sum of squares to the global spectrum

[中文，第 92 页](../paper.md#sec-18-8) · [English, p. 92](../paper.en.md#sec-18-8)

[`annihilate`](formal/Unified/EntropyRows.lean#L35) · [`fisher`](formal/Unified/EntropyRows.lean#L50) · [`fisher`](formal/Unified/FisherIdentity.lean#L34) · [`positive_rigidity`](formal/Unified/GermRigidity.lean#L36) · [`continue_spectrum`](formal/Unified/TimeContinuation.lean#L23)

<a id="sec-19"></a>
### 19　从幂和恢复局部解析标号 · Local analytic labels from power sums

[中文，第 93 页](../paper.md#sec-19) · [English, p. 93](../paper.en.md#sec-19)

[`T34`](formal/Unified/PaperSamples.lean#L16) · [`pairing`](formal/Unified/MomentPolynomials.lean#L93) · [`split_samples`](formal/Unified/SampleSplitting.lean#L45) · [`local_spectrum`](formal/Unified/AnalyticSplitting.lean#L32)

<a id="sec-19-1"></a>
### 19.1　利用双侧非负性归一化 · Normalization by two-sided nonnegativity

[中文，第 94 页](../paper.md#sec-19-1) · [English, p. 94](../paper.en.md#sec-19-1)

[`even_order`](formal/Unified/RealNormOrder.lean#L15) · [`normalize`](formal/Unified/RealNormOrder.lean#L48) · [`bound`](formal/Unified/OrthogonalFamily.lean#L29) · [`enlarge`](formal/Unified/OrthogonalFamily.lean#L50) · [`maximal`](formal/Unified/OrthogonalFamily.lean#L74)

<a id="sec-19-2"></a>
### 19.2　投影与逐项乘法可交换 · The projection commutes with multiplication

[中文，第 95 页](../paper.md#sec-19-2) · [English, p. 95](../paper.en.md#sec-19-2)

[`project_expr`](formal/Unified/MomentProjection.lean#L19) · [`projects`](formal/Unified/MomentProjection.lean#L26) · [`weighted_symm`](formal/Unified/MomentProjection.lean#L50) · [`commutes`](formal/Unified/MomentProjection.lean#L65)

<a id="sec-19-3"></a>
### 19.3　选择极限标号并识别重合 · Selecting limits and identifying collisions

[中文，第 96 页](../paper.md#sec-19-3) · [English, p. 96](../paper.en.md#sec-19-3)

[`tuple_limit`](formal/Unified/LimitingFrame.lean#L23) · [`base_limit`](formal/Unified/LimitingFrame.lean#L45) · [`limits`](formal/Unified/LimitingFrame.lean#L53) · [`support`](formal/Unified/ProjectionBlocks.lean#L16) · [`blocks`](formal/Unified/ProjectionBlocks.lean#L39)

<a id="sec-19-4"></a>
### 19.4　用一个表达式分离极限块 · Separating limit blocks with one expression

[中文，第 97 页](../paper.md#sec-19-4) · [English, p. 97](../paper.en.md#sec-19-4)

[`combine`](formal/Unified/SeparatingTuple.lean#L14) · [`compress`](formal/Unified/SeparatingTuple.lean#L29) · [`separator`](formal/Unified/SeparatingTuple.lean#L51) · [`same`](formal/Unified/MomentPolynomials.lean#L49) · [`separated_branches`](formal/Unified/SampleSplitting.lean#L15)

<a id="sec-19-5"></a>
### 19.5　去除对称统计量的极点 · Removing poles of symmetric statistics

[中文，第 98 页](../paper.md#sec-19-5) · [English, p. 98](../paper.en.md#sec-19-5)

[`remove_pole`](formal/Unified/SampleChart.lean#L15) · [`inverse_chart`](formal/Unified/SampleChart.lean#L35) · [`separated_branches`](formal/Unified/SampleSplitting.lean#L15) · [`split_samples`](formal/Unified/SampleSplitting.lean#L45)

<a id="sec-19-6"></a>
### 19.6　同一邻域上的所有幂和 · All power sums on one neighborhood

[中文，第 99 页](../paper.md#sec-19-6) · [English, p. 99](../paper.en.md#sec-19-6)

[`analytic_splitting`](formal/Unified/AnalyticSplitting.lean#L15) · [`local_spectrum`](formal/Unified/AnalyticSplitting.lean#L32) · [`locate`](formal/Unified/AnalyticSplitting.lean#L39) · [`T34`](formal/Unified/PaperSamples.lean#L16)

<a id="sec-19-7"></a>
### 19.7　一个有限聚点已足够 · One finite accumulation point suffices

[中文，第 100 页](../paper.md#sec-19-7) · [English, p. 100](../paper.en.md#sec-19-7)

[`T35`](formal/Unified/PaperSamples.lean#L21) · [`accumulating`](formal/Unified/OrbitLevelSets.lean#L58) · [`log_term`](formal/Unified/RankEntropy.lean#L16) · [`fixed_zeros`](formal/Unified/RankEntropy.lean#L43)

<a id="sec-19-8"></a>
### 19.8　解析项无法抵消对数奇性 · Analytic terms cannot cancel the logarithm

[中文，第 101 页](../paper.md#sec-19-8) · [English, p. 101](../paper.en.md#sec-19-8)

[`refine_samples`](formal/Unified/LimitingFrame.lean#L16) · [`remove_pole`](formal/Unified/SampleChart.lean#L15) · [`log_obstruction`](formal/Unified/LogSingularGerm.lean#L18) · [`log_coefficients`](formal/Unified/LogSingularGerm.lean#L46) · [`fixed_zeros`](formal/Unified/RankEntropy.lean#L43)

<a id="sec-19-9"></a>
### 19.9　全局延拓与紧集上的有限性 · Global continuation and local finiteness

[中文，第 102 页](../paper.md#sec-19-9) · [English, p. 102](../paper.en.md#sec-19-9)

[`accumulating_natural`](formal/Unified/OrbitLevelSets.lean#L18) · [`accumulating`](formal/Unified/OrbitLevelSets.lean#L58) · [`finite_on_compact`](formal/Unified/OrbitLevelSets.lean#L69) · [`nonnegative_rigidity`](formal/Unified/ZeroBranches.lean#L81)

<a id="sec-19-10"></a>
### 19.10　无限次返回仍可能变谱 · Infinite recurrence can coexist with spectral change

[中文，第 103 页](../paper.md#sec-19-10) · [English, p. 103](../paper.en.md#sec-19-10)

[`T36`](formal/Unified/PaperSamples.lean#L31) · [`T18`](formal/Unified/PaperExtension.lean#L86) · [`periodic`](formal/Unified/Autonomous.lean#L60) · [`autonomous`](formal/Unified/Autonomous.lean#L52) · [`equivalence`](formal/Unified/EntropyOrbit.lean#L38)

<a id="sec-20"></a>
### 20　哪些整数乘积恰好恒定 · Exactly which monomials are constant

[中文，第 104 页](../paper.md#sec-20) · [English, p. 104](../paper.en.md#sec-20)

[`T37`](formal/Unified/PaperPeriods.lean#L16) · [`returns_iff`](formal/Unified/PathMonodromy.lean#L56) · [`constant_iff`](formal/Unified/ConstantExponent.lean#L71) · [`spaces_exact`](formal/Unified/PeriodSpace.lean#L27) · [`finite_basis`](formal/Unified/IntegralOrthogonal.lean#L86)

<a id="sec-20-1"></a>
### 20.1　同一道路分支中的正实根组 · Positive tuples in one path component

[中文，第 105 页](../paper.md#sec-20-1) · [English, p. 105](../paper.en.md#sec-20-1)

[`T38`](formal/Unified/PaperPeriods.lean#L29) · [`relation`](formal/Unified/PositiveReturn.lean#L19) · [`endpoint_perp`](formal/Unified/PositiveReturn.lean#L35) · [`positive_connected`](formal/Unified/PositiveReturn.lean#L48) · [`separate`](formal/Unified/PeriodPairing.lean#L45)

<a id="sec-21"></a>
### 21　有限时间足以决定整条轨道 · A finite interval determines the orbit

[中文，第 106 页](../paper.md#sec-21) · [English, p. 106](../paper.en.md#sec-21)

[`T39`](formal/Unified/PaperWindow.lean#L16) · [`T39_samples`](formal/Unified/PaperWindow.lean#L26) · [`T39_bounded`](formal/Unified/PaperWindow.lean#L31) · [`unique`](formal/Unified/WindowFlow.lean#L82) · [`at_limit`](formal/Unified/PartialOrbit.lean#L32)

<a id="sec-21-1"></a>
### 21.1　把合法性和读数合成一次观测 · Validity and the reading as one observation

[中文，第 107 页](../paper.md#sec-21-1) · [English, p. 107](../paper.en.md#sec-21-1)

[`T39_samples`](formal/Unified/PaperWindow.lean#L26) · [`T39_bounded`](formal/Unified/PaperWindow.lean#L31) · [`read_iff`](formal/Unified/AnalyticStates.lean#L20) · [`bounded_samples`](formal/Unified/AccumulationSets.lean#L14) · [`independent`](formal/Unified/WindowSamples.lean#L31)

<a id="sec-21-2"></a>
### 21.2　端点处的唯一延拓 · Uniqueness up to the endpoints

[中文，第 108 页](../paper.md#sec-21-2) · [English, p. 108](../paper.en.md#sec-21-2)

[`segment`](formal/Unified/WindowFlow.lean#L48) · [`pair`](formal/Unified/WindowFlow.lean#L62) · [`unique_at`](formal/Unified/WindowFlow.lean#L35) · [`agree`](formal/Unified/WindowFlow.lean#L68) · [`independent`](formal/Unified/WindowSamples.lean#L31)

<a id="sec-21-3"></a>
### 21.3　为何必须处理正性 · Why positivity needs a proof

[中文，第 109 页](../paper.md#sec-21-3) · [English, p. 109](../paper.en.md#sec-21-3)

[`dynamics`](formal/Unified/FiniteLifetime.lean#L33) · [`legal`](formal/Unified/FiniteLifetime.lean#L22) · [`endpoints`](formal/Unified/FiniteLifetime.lean#L52) · [`finite_lifetime`](formal/Unified/FiniteLifetime.lean#L43) · [`level_finite`](formal/Unified/FiniteLifetime.lean#L48)

<a id="sec-21-4"></a>
### 21.4　先延拓等式约束 · Continuing the equality constraints first

[中文，第 110 页](../paper.md#sec-21-4) · [English, p. 110](../paper.en.md#sec-21-4)

[`hermitian_global`](formal/Unified/AnalyticStates.lean#L30) · [`trace_global`](formal/Unified/AnalyticStates.lean#L42) · [`fit_iff`](formal/Unified/ReadingPropagation.lean#L17) · [`analytic_splitting`](formal/Unified/AnalyticSplitting.lean#L15)

<a id="sec-22"></a>
### 22　解析读数与秩 · Analytic readings and rank

[中文，第 111 页](../paper.md#sec-22) · [English, p. 111](../paper.en.md#sec-22)

[`T40`](formal/Unified/PaperWindow.lean#L36) · [`T40_local`](formal/Unified/PaperWindow.lean#L41) · [`profile_iff_rank`](formal/Unified/RankProfile.lean#L48) · [`rank_near`](formal/Unified/RankContact.lean#L27) · [`open_profile`](formal/Unified/ReadingPropagation.lean#L38)

<a id="sec-22-1"></a>
### 22.1　零本征值处的单侧检验 · A one-sided test at a zero eigenvalue

[中文，第 112 页](../paper.md#sec-22-1) · [English, p. 112](../paper.en.md#sec-22-1)

[`vanished`](formal/Unified/EntropyContact.lean#L18) · [`pattern`](formal/Unified/EntropyContact.lean#L37) · [`log_term`](formal/Unified/RankEntropy.lean#L16) · [`log_coefficients`](formal/Unified/LogSingularGerm.lean#L46) · [`log_obstruction`](formal/Unified/LogSingularGerm.lean#L18)

<a id="sec-22-2"></a>
### 22.2　从一次聚集到全实轴 · From one accumulation point to the line

[中文，第 113 页](../paper.md#sec-22-2) · [English, p. 113](../paper.en.md#sec-22-2)

[`neighborhood`](formal/Unified/EntropyContact.lean#L59) · [`open_profile`](formal/Unified/ReadingPropagation.lean#L38) · [`propagates`](formal/Unified/AccumulationSets.lean#L24) · [`profile`](formal/Unified/ReadingPropagation.lean#L50) · [`rank_near`](formal/Unified/RankContact.lean#L27)

<a id="sec-22-3"></a>
### 22.3　秩何时允许熵解析 · When rank permits analytic entropy

[中文，第 114 页](../paper.md#sec-22-3) · [English, p. 114](../paper.en.md#sec-22-3)

[`T40_local`](formal/Unified/PaperWindow.lean#L41) · [`rank_slots`](formal/Unified/RankContact.lean#L22) · [`fixed_slots`](formal/Unified/RankContact.lean#L45) · [`analytic_of_rank`](formal/Unified/RankProfile.lean#L14) · [`profile_iff_rank`](formal/Unified/RankProfile.lean#L48)

<a id="sec-22-4"></a>
### 22.4　单个熵水平的精确二分 · The dichotomy for one entropy level

[中文，第 115 页](../paper.md#sec-22-4) · [English, p. 115](../paper.en.md#sec-22-4)

[`T41`](formal/Unified/PaperWindow.lean#L46) · [`at_limit`](formal/Unified/PartialOrbit.lean#L32) · [`accumulation_iff`](formal/Unified/PartialOrbit.lean#L39) · [`finite_hits`](formal/Unified/PartialOrbit.lean#L55) · [`T28`](formal/Unified/PaperOrbit.lean#L22) · [`T39_samples`](formal/Unified/PaperWindow.lean#L26)

<a id="sec-23"></a>
### 23　漂移数据只需一个合法初值 · Drift data need one valid anchor

[中文，第 116 页](../paper.md#sec-23) · [English, p. 116](../paper.en.md#sec-23)

[`T42`](formal/Unified/PaperWindow.lean#L52) · [`drift_limit`](formal/Unified/DriftSamples.lean#L60) · [`constant_moments`](formal/Unified/DriftSamples.lean#L42) · [`stationary_iff`](formal/Unified/DriftSamples.lean#L70) · [`drift`](formal/Unified/WindowSamples.lean#L39)

<a id="sec-23-1"></a>
### 23.1　漂移与谱的微分等价 · Differential equivalence of drift and spectrum

[中文，第 117 页](../paper.md#sec-23-1) · [English, p. 117](../paper.en.md#sec-23-1)

[`T43`](formal/Unified/PaperWindow.lean#L57) · [`T43_linear`](formal/Unified/PaperWindow.lean#L61) · [`differential_iff`](formal/Unified/IntervalDifferential.lean#L45) · [`hermitian_deriv`](formal/Unified/IntervalDifferential.lean#L34) · [`zero_interior`](formal/Unified/IntervalDifferential.lean#L18)

<a id="sec-23-2"></a>
### 23.2　直接观测两项相对熵的和 · Observing the sum of two relative entropies

[中文，第 118 页](../paper.md#sec-23-2) · [English, p. 118](../paper.en.md#sec-23-2)

[`T44`](formal/Unified/PaperWindow.lean#L67) · [`source_samples`](formal/Unified/WindowTotals.lean#L16) · [`matching_bits`](formal/Unified/WindowTotals.lean#L25) · [`compact_samples`](formal/Unified/WindowTotals.lean#L44)

<a id="sec-23-3"></a>
### 23.3　两个方向各缺什么条件 · Two implications and their limits

[中文，第 119 页](../paper.md#sec-23-3) · [English, p. 119](../paper.en.md#sec-23-3)

[`prediction_only`](formal/Unified/WindowExamples.lean#L25) · [`analytic_only`](formal/Unified/WindowExamples.lean#L33) · [`T18`](formal/Unified/PaperExtension.lean#L86) · [`T43_linear`](formal/Unified/PaperWindow.lean#L61)

<a id="sec-24"></a>
### 24　不指定生成元时怎样检验 · Testing for a generator without specifying one

[中文，第 120 页](../paper.md#sec-24) · [English, p. 120](../paper.en.md#sec-24)

[`T45`](formal/Unified/PaperDynamics.lean#L21) · [`general`](formal/Unified/IntervalGenerator.lean#L37) · [`hermitian`](formal/Unified/IntervalGenerator.lean#L49) · [`sufficient`](formal/Unified/LinearConsistency.lean#L38)

<a id="sec-24-1"></a>
### 24.1　从可见关系构造算子 · Building the operator from observed relations

[中文，第 121 页](../paper.md#sec-24-1) · [English, p. 121](../paper.en.md#sec-24-1)

[`extend_independent`](formal/Unified/LinearConsistency.lean#L25) · [`sufficient`](formal/Unified/LinearConsistency.lean#L38) · [`hermitian`](formal/Unified/IntervalGenerator.lean#L49) · [`herm_dimension`](formal/Unified/HermitianSpace.lean#L78)

<a id="sec-24-2"></a>
### 24.2　关系长度少一项就会失效 · Why one fewer term fails

[中文，第 122 页](../paper.md#sec-24-2) · [English, p. 122](../paper.en.md#sec-24-2)

[`T46`](formal/Unified/PaperDynamics.lean#L25) · [`moment_independent`](formal/Unified/RelationOptimal.lean#L17) · [`automatic`](formal/Unified/ShortRelations.lean#L18) · [`flat`](formal/Unified/FlatCurve.lean#L40) · [`impossible`](formal/Unified/FlatCurve.lean#L56)

<a id="sec-24-3"></a>
### 24.3　把反例放入正定态空间 · Embedding the example in positive states

[中文，第 123 页](../paper.md#sec-24-3) · [English, p. 123](../paper.en.md#sec-24-3)

[`cube`](formal/Unified/PositiveCube.lean#L32) · [`segment_positive`](formal/Unified/PositiveCube.lean#L22) · [`place_trace`](formal/Unified/TraceEmbedding.lean#L28) · [`place_injective`](formal/Unified/TraceEmbedding.lean#L38) · [`cube_image`](formal/Unified/TraceEmbedding.lean#L47)

<a id="sec-25"></a>
### 25　从局部平移张成的空间恢复模型 · Recovering a model from local translates

[中文，第 124 页](../paper.md#sec-25) · [English, p. 124](../paper.en.md#sec-25)

[`T47`](formal/Unified/PaperDynamics.lean#L33) · [`criterion`](formal/Unified/TranslateCriterion.lean#L51) · [`finite_patch`](formal/Unified/TranslateCriterion.lean#L22) · [`of_solves`](formal/Unified/TranslateCriterion.lean#L60) · [`one_patch`](formal/Unified/GlueModels.lean#L50)

<a id="sec-25-1"></a>
### 25.1　连续函数何以可微 · How continuity leads to differentiability

[中文，第 125 页](../paper.md#sec-25-1) · [English, p. 125](../paper.en.md#sec-25-1)

[`factor`](formal/Unified/TranslateSpace.lean#L23) · [`window_derivative`](formal/Unified/MovingIntegral.lean#L15) · [`averaged`](formal/Unified/DerivativeSubspace.lean#L27) · [`good_of_average`](formal/Unified/DerivativeSubspace.lean#L42)

<a id="sec-25-2"></a>
### 25.2　构造系统并粘合解析解 · Constructing and joining the local solutions

[中文，第 126 页](../paper.md#sec-25-2) · [English, p. 126](../paper.en.md#sec-25-2)

[`derive_system`](formal/Unified/LocalSystem.lean#L30) · [`local_system`](formal/Unified/LocalSystem.lean#L41) · [`local_model`](formal/Unified/LocalRealization.lean#L44) · [`one_patch`](formal/Unified/GlueModels.lean#L50) · [`glue`](formal/Unified/GlueModels.lean#L60)

<a id="sec-25-3"></a>
### 25.3　无界内部变量与有界输出 · Unbounded internal variables and bounded output

[中文，第 127 页](../paper.md#sec-25-3) · [English, p. 127](../paper.en.md#sec-25-3)

[`T48`](formal/Unified/PaperDynamics.lean#L37) · [`from_samples`](formal/Unified/RankRigidity.lean#L24) · [`rigidity`](formal/Unified/HiddenRigidity.lean#L42) · [`derivative`](formal/Unified/BoundedPart.lean#L49) · [`fields`](formal/Unified/HiddenRigidity.lean#L34)

<a id="sec-25-4"></a>
### 25.4　不共享生成元的历史族 · Families without a common generator

[中文，第 128 页](../paper.md#sec-25-4) · [English, p. 128](../paper.en.md#sec-25-4)

[`T48_family`](formal/Unified/PaperDynamics.lean#L42) · [`equivalence`](formal/Unified/RankRigidity.lean#L31) · [`finite_hits`](formal/Unified/RankRigidity.lean#L42) · [`strict`](formal/Unified/HiddenExample.lean#L28) · [`harmonic`](formal/Unified/QubitLoop.lean#L37)

<a id="sec-26"></a>
### 26　只在谱上施加条件 · Conditions on the spectrum alone

[中文，第 129 页](../paper.md#sec-26) · [English, p. 129](../paper.en.md#sec-26)

[`T49`](formal/Unified/PaperDynamics.lean#L52) · [`exact_trace`](formal/Unified/ExactTrace.lean#L56) · [`rigid_of_test`](formal/Unified/ExactTrace.lean#L23) · [`fixed_near`](formal/Unified/SpectralContact.lean#L25)

<a id="sec-26-1"></a>
### 26.1　从有限个谱矩到解析分支 · From finitely many moments to analytic branches

[中文，第 130 页](../paper.md#sec-26-1) · [English, p. 130](../paper.en.md#sec-26-1)

[`newton`](formal/Unified/NewtonRoots.lean#L14) · [`recurrence`](formal/Unified/PowerRegularity.lean#L21) · [`all`](formal/Unified/PowerRegularity.lean#L57) · [`time_chart`](formal/Unified/TimePatch.lean#L16) · [`local_split`](formal/Unified/IntervalSplitting.lean#L16)

<a id="sec-26-2"></a>
### 26.2　代数性如何穿过重根 · Passing algebraicity through multiple roots

[中文，第 131 页](../paper.md#sec-26-2) · [English, p. 131](../paper.en.md#sec-26-2)

[`algebraic_slots`](formal/Unified/AlgebraicSlots.lean#L29) · [`newton_root`](formal/Unified/NewtonRoots.lean#L27) · [`algebraic_list`](formal/Unified/MomentGerms.lean#L47) · [`fixed_near`](formal/Unified/SpectralContact.lean#L25) · [`exact_test`](formal/Unified/SpectralContact.lean#L47)

<a id="sec-26-3"></a>
### 26.3　两个已经证明的域判据 · Two proved field criteria

[中文，第 132 页](../paper.md#sec-26-3) · [English, p. 132](../paper.en.md#sec-26-3)

[`T50`](formal/Unified/PaperDynamics.lean#L59) · [`one_parameter`](formal/Unified/ExactTrace.lean#L63) · [`many_modes`](formal/Unified/ExactTrace.lean#L67) · [`exact_trace`](formal/Unified/ExactTrace.lean#L56)

<a id="sec-27"></a>
### 27　维数不限时的精确采样条件 · Exact sampling with no dimension bound

[中文，第 133 页](../paper.md#sec-27) · [English, p. 133](../paper.en.md#sec-27)

[`T51`](formal/Unified/PaperSampling.lean#L18) · [`exact_bounded`](formal/Unified/ExactSampling.lean#L57) · [`entropy_decides`](formal/Unified/ExactSampling.lean#L37) · [`drift_decides`](formal/Unified/ExactSampling.lean#L41) · [`together_infinite`](formal/Unified/ExactSampling.lean#L50)

<a id="sec-27-1"></a>
### 27.1　任意有限采样都可同时匹配速度 · Matching velocities at any finite set of times

[中文，第 134 页](../paper.md#sec-27-1) · [English, p. 134](../paper.en.md#sec-27-1)

[`T52`](formal/Unified/PaperSampling.lean#L23) · [`finite_counter`](formal/Unified/FiniteSchedule.lean#L48) · [`phases_counter`](formal/Unified/FiniteSchedule.lean#L32) · [`witness`](formal/Unified/ObservationFailure.lean#L35) · [`dimension_count`](formal/Unified/FiniteSchedule.lean#L28)

<a id="sec-27-2"></a>
### 27.2　把谐波写成正定态的线性演化 · Encoding the harmonics in positive states

[中文，第 135 页](../paper.md#sec-27-2) · [English, p. 135](../paper.en.md#sec-27-2)

[`valid`](formal/Unified/PairedStates.lean#L57) · [`positive`](formal/Unified/PairedStates.lean#L54) · [`evolution`](formal/Unified/PairedDynamics.lean#L38) · [`dynamics`](formal/Unified/ObservationBlock.lean#L55) · [`coordinate`](formal/Unified/PairedStates.lean#L42)

<a id="sec-27-3"></a>
### 27.3　样本完全重合，纯度仍会变化 · Matching samples with changing purity

[中文，第 136 页](../paper.md#sec-27-3) · [English, p. 136](../paper.en.md#sec-27-3)

[`reference`](formal/Unified/ObservationHits.lean#L31) · [`tangency`](formal/Unified/ObservationHits.lean#L54) · [`purity`](formal/Unified/PairedPurity.lean#L22) · [`distinct`](formal/Unified/ObservationFailure.lean#L17) · [`failure_on_interval`](formal/Unified/ExactSampling.lean#L68)

<a id="sec-28"></a>
### 28　固定维数的有限检验 · Finite tests at fixed dimension

[中文，第 137 页](../paper.md#sec-28) · [English, p. 137](../paper.en.md#sec-28)

[`T53`](formal/Unified/PaperSampling.lean#L29) · [`known`](formal/Unified/StepParameters.lean#L21) · [`two_steps`](formal/Unified/FixedDimension.lean#L21) · [`uniform`](formal/Unified/FixedDimension.lean#L65) · [`prefix_bound`](formal/Unified/TestPrefix.lean#L72)

<a id="sec-28-1"></a>
### 28.1　把无限检验化为有限个时刻 · Reducing infinitely many tests to finite times

[中文，第 138 页](../paper.md#sec-28-1) · [English, p. 138](../paper.en.md#sec-28-1)

[`drift_iff`](formal/Unified/MomentTests.lean#L18) · [`select_drift`](formal/Unified/MomentTests.lean#L63) · [`select_spectrum`](formal/Unified/MomentTests.lean#L71) · [`compress`](formal/Unified/NoetherianTests.lean#L38) · [`known`](formal/Unified/StepParameters.lean#L21)

<a id="sec-28-2"></a>
### 28.2　在选择生成元之前选点 · Choosing times before the generator

[中文，第 139 页](../paper.md#sec-28-2) · [English, p. 139](../paper.en.md#sec-28-2)

[`polynomial_sample`](formal/Unified/StepParameters.lean#L77) · [`two_steps`](formal/Unified/FixedDimension.lean#L21) · [`schedule_inj`](formal/Unified/FixedDimension.lean#L40) · [`schedule_grid`](formal/Unified/FixedDimension.lean#L55) · [`rescale`](formal/Unified/TestPrefix.lean#L36)

<a id="sec-28-3"></a>
### 28.3　如何在区间内使用检验 · Using the test on an interval

[中文，第 140 页](../paper.md#sec-28-3) · [English, p. 140](../paper.en.md#sec-28-3)

[`local_test`](formal/Unified/WindowCertificate.lean#L19) · [`small_readings`](formal/Unified/WindowCertificate.lean#L43) · [`matches_iff`](formal/Unified/MomentTests.lean#L47) · [`prefix_bound`](formal/Unified/TestPrefix.lean#L72)

<a id="sec-29"></a>
### 29　固定参数时孤立的解析零点 · Analytic zeros isolated at fixed parameters

[中文，第 141 页](../paper.md#sec-29) · [English, p. 141](../paper.en.md#sec-29)

[`T54`](formal/Unified/PaperSampling.lean#L36) · [`dimension`](formal/Unified/IsolatedDimension.lean#L57) · [`isolated_bound`](formal/Unified/IsolatedDimension.lean#L26) · [`regular`](formal/Unified/DirectionalZeros.lean#L50)

<a id="sec-29-1"></a>
### 29.1　降维时保持参数不变 · Reducing dimension while preserving parameters

[中文，第 142 页](../paper.md#sec-29-1) · [English, p. 142](../paper.en.md#sec-29-1)

[`change_deriv`](formal/Unified/RegularGraph.lean#L35) · [`change_inverse`](formal/Unified/RegularGraph.lean#L54) · [`pullback`](formal/Unified/FiberChart.lean#L38) · [`reduction`](formal/Unified/DimensionDrop.lean#L18) · [`analytic_image`](formal/Unified/IsolatedDimension.lean#L18)

<a id="sec-29-2"></a>
### 29.2　含零特征值的解析观测方程 · Analytic reading equations including zeros

[中文，第 143 页](../paper.md#sec-29-2) · [English, p. 143](../paper.en.md#sec-29-2)

[`finite_powers`](formal/Unified/FinitePowers.lean#L42) · [`log_zero`](formal/Unified/LogEquation.lean#L32) · [`sound`](formal/Unified/ReadingEquation.lean#L59) · [`complete`](formal/Unified/ReadingEquation.lean#L76) · [`analytic_residual`](formal/Unified/AnalyticResidual.lean#L51)

<a id="sec-29-3"></a>
### 29.3　排除所有非刚性解的时间组 · Time tuples excluding all nonrigid solutions

[中文，第 144 页](../paper.md#sec-29-3) · [English, p. 144](../paper.en.md#sec-29-3)

[`isolated_fit`](formal/Unified/IsolatedSamples.lean#L40) · [`isolated_incidence`](formal/Unified/IsolatedSamples.lean#L71) · [`projection`](formal/Unified/ExceptionalTimes.lean#L41) · [`exceptional_dimension`](formal/Unified/ExceptionalTimes.lean#L84) · [`generic`](formal/Unified/GenericEntropy.lean#L31)

<a id="sec-30"></a>
### 30　只测熵时的显式充分样本数 · Explicit sufficient counts for entropy alone

[中文，第 145 页](../paper.md#sec-30) · [English, p. 145](../paper.en.md#sec-30)

[`T55`](formal/Unified/PaperSampling.lean#L42) · [`T55_refined`](formal/Unified/PaperSlice.lean#L16) · [`T55_box`](formal/Unified/PaperSlice.lean#L27) · [`slice_bound`](formal/Unified/SliceBound.lean#L45) · [`slice_generic`](formal/Unified/SliceBound.lean#L63) · [`succeeds_on`](formal/Unified/GenericEntropy.lean#L49)

<a id="sec-30-1"></a>
### 30.1　先检测厄米性与迹一 · Detecting Hermiticity and trace one first

[中文，第 146 页](../paper.md#sec-30-1) · [English, p. 146](../paper.en.md#sec-30-1)

[`recurrence`](formal/Unified/ScalarRecurrence.lean#L17) · [`intertwine`](formal/Unified/ScalarRecurrence.lean#L49) · [`scalar_representation`](formal/Unified/ScalarResponse.lean#L72) · [`scalar_bound`](formal/Unified/ScalarExceptions.lean#L60) · [`affine_of_samples`](formal/Unified/AffineDetection.lean#L51)

<a id="sec-30-2"></a>
### 30.2　限制到迹一厄米仿射空间 · Reduction to the trace-one Hermitian affine space

[中文，第 147 页](../paper.md#sec-30-2) · [English, p. 147](../paper.en.md#sec-30-2)

[`tangent_velocity`](formal/Unified/TraceSpace.lean#L65) · [`reduced_solution`](formal/Unified/ReducedModel.lean#L26) · [`reduced_dimension`](formal/Unified/ReducedModel.lean#L48) · [`restricted_bound`](formal/Unified/AnalyticSubfamily.lean#L39)

<a id="sec-30-3"></a>
### 30.3　酉共轭消去的参数数目 · Counting parameters removed by unitary conjugation

[中文，第 148 页](../paper.md#sec-30-3) · [English, p. 148](../paper.en.md#sec-30-3)

[`rotate_valid`](formal/Unified/UnitaryCoordinates.lean#L47) · [`set_row`](formal/Unified/RowPhases.lean#L36) · [`gauge_onto`](formal/Unified/SliceCodimension.lean#L53) · [`slice_dimension`](formal/Unified/SliceCodimension.lean#L72) · [`in_slice`](formal/Unified/SliceWitness.lean#L27) · [`slice_bound`](formal/Unified/SliceBound.lean#L45)

<a id="sec-30-4"></a>
### 30.4　先给定生成元时的上界 · The bound when the generator is given first

[中文，第 149 页](../paper.md#sec-30-4) · [English, p. 149](../paper.en.md#sec-30-4)

[`T56`](formal/Unified/PaperSampling.lean#L53) · [`family_bound`](formal/Unified/AnalyticFamily.lean#L34) · [`affine_from_anchor`](formal/Unified/FixedGenerator.lean#L59) · [`fixed_dimension`](formal/Unified/KnownBound.lean#L41) · [`fixed_generic`](formal/Unified/KnownBound.lean#L49)

<a id="sec-31"></a>
### 31　固定生成元也无法克服的下界 · A lower bound even for a known generator

[中文，第 150 页](../paper.md#sec-31) · [English, p. 150](../paper.en.md#sec-31)

[`T57`](formal/Unified/PaperBounds.lean#L16) · [`T58`](formal/Unified/PaperBounds.lean#L22) · [`lower`](formal/Unified/SamplingLowerBound.lean#L57) · [`all_fail`](formal/Unified/SamplingLowerBound.lean#L36) · [`joint_fail`](formal/Unified/SamplingLowerBound.lean#L45)

<a id="sec-31-1"></a>
### 31.1　留下一个非零的实信号 · Retaining a nonzero real signal

[中文，第 151 页](../paper.md#sec-31-1) · [English, p. 151](../paper.en.md#sec-31-1)

[`coefficient`](formal/Unified/WaveCoefficients.lean#L53) · [`spin_follows`](formal/Unified/DiagonalFlow.lean#L54) · [`amplitude_zero`](formal/Unified/OffDiagonalSignal.lean#L33) · [`invisible`](formal/Unified/Undersampling.lean#L45)

<a id="sec-31-2"></a>
### 31.2　构造共同的生成元 · Constructing the common generator

[中文，第 152 页](../paper.md#sec-31-2) · [English, p. 152](../paper.en.md#sec-31-2)

[`orbit_ode`](formal/Unified/SignalOrbit.lean#L48) · [`reference_rigid`](formal/Unified/SignalStates.lean#L54) · [`safe`](formal/Unified/SignalStates.lean#L31) · [`excess`](formal/Unified/SignalPurity.lean#L21) · [`not_rigid`](formal/Unified/SignalPurity.lean#L35)

<a id="sec-31-3"></a>
### 31.3　已知生成元时的初步界 · Preliminary bounds for a given generator

[中文，第 153 页](../paper.md#sec-31-3) · [English, p. 153](../paper.en.md#sec-31-3)

[`T59`](formal/Unified/PaperBounds.lean#L34) · [`adequate`](formal/Unified/ScheduleBounds.lean#L44) · [`necessary`](formal/Unified/ScheduleBounds.lean#L49) · [`bracket`](formal/Unified/ScheduleBounds.lean#L57) · [`T69`](formal/Unified/PaperCritical.lean#L31)

<a id="sec-31-4"></a>
### 31.4　没有有限聚点也能决定刚性 · Determination without finite accumulation

[中文，第 154 页](../paper.md#sec-31-4) · [English, p. 154](../paper.en.md#sec-31-4)

[`T60`](formal/Unified/PaperBounds.lean#L39) · [`select_in`](formal/Unified/SparseSchedule.lean#L27) · [`escape`](formal/Unified/SparseSchedule.lean#L55) · [`sparse`](formal/Unified/SparseSchedule.lean#L70) · [`bad_transfer`](formal/Unified/ChangeBasis.lean#L87) · [`phases_counter`](formal/Unified/FiniteSchedule.lean#L32)

<a id="sec-32"></a>
### 32　读数有误差时的精确判据 · An exact criterion with reading errors

[中文，第 155 页](../paper.md#sec-32) · [English, p. 155](../paper.en.md#sec-32)

[`T61`](formal/Unified/PaperTolerance.lean#L16) · [`T61_sequence`](formal/Unified/PaperTolerance.lean#L21) · [`sequence_iff`](formal/Unified/ToleranceSequence.lean#L21) · [`exact_window`](formal/Unified/ExactContact.lean#L51)

<a id="sec-32-1"></a>
### 32.1　逼近对数也会产生矛盾 · Even approximation to the logarithm is impossible

[中文，第 156 页](../paper.md#sec-32-1) · [English, p. 156](../paper.en.md#sec-32-1)

[`minimum_power`](formal/Unified/NearLog.lean#L19) · [`no_near_log`](formal/Unified/NearLog.lean#L32) · [`flat_log`](formal/Unified/FlatLog.lean#L19) · [`flat_sum`](formal/Unified/FlatSamples.lean#L37) · [`exact_hits`](formal/Unified/ExactContact.lean#L19)

<a id="sec-32-2"></a>
### 32.2　有界采样时的必要性 · Necessity for bounded sampling

[中文，第 157 页](../paper.md#sec-32-2) · [English, p. 157](../paper.en.md#sec-32-2)

[`T62`](formal/Unified/PaperTolerance.lean#L24) · [`criterion_on`](formal/Unified/ToleranceCriterion.lean#L67) · [`sufficient`](formal/Unified/ToleranceCriterion.lean#L49) · [`necessary`](formal/Unified/ToleranceCriterion.lean#L57) · [`power_cover`](formal/Unified/ToleranceCover.lean#L26)

<a id="sec-32-3"></a>
### 32.3　构造误差范围内的非恒定振幅 · A nonconstant amplitude within tolerance

[中文，第 158 页](../paper.md#sec-32-3) · [English, p. 158](../paper.en.md#sec-32-3)

[`chord_time`](formal/Unified/ChordMinorant.lean#L38) · [`chord_factor`](formal/Unified/ChordMinorant.lean#L48) · [`minorant`](formal/Unified/SmallClock.lean#L18) · [`small_clock`](formal/Unified/SmallClock.lean#L37)

<a id="sec-32-4"></a>
### 32.4　将振幅控制转为熵控制 · From amplitude control to entropy control

[中文，第 159 页](../paper.md#sec-32-4) · [English, p. 159](../paper.en.md#sec-32-4)

[`proxy`](formal/Unified/PositiveReading.lean#L19) · [`attenuate`](formal/Unified/PositiveReading.lean#L45) · [`gain_control`](formal/Unified/AmplitudeLine.lean#L43) · [`phase_control`](formal/Unified/ToleranceWitness.lean#L21) · [`attenuated_orbit`](formal/Unified/ToleranceWitness.lean#L33) · [`counter`](formal/Unified/ToleranceWitness.lean#L54)

<a id="sec-33"></a>
### 33　同时允许矩阵测量误差 · Allowing errors in the measured matrix

[中文，第 160 页](../paper.md#sec-33) · [English, p. 160](../paper.en.md#sec-33)

[`T63`](formal/Unified/PaperTolerance.lean#L31) · [`scalar`](formal/Unified/EntropyModulus.lean#L54) · [`comparison`](formal/Unified/StateModulus.lean#L23) · [`distance_formula`](formal/Unified/SpectralDistance.lean#L42) · [`square_root_average`](formal/Unified/OverlapAverage.lean#L36)

<a id="sec-33-1"></a>
### 33.1　用本征基的重叠比较两个谱 · Comparing spectra by overlaps of eigenbases

[中文，第 161 页](../paper.md#sec-33-1) · [English, p. 161](../paper.en.md#sec-33-1)

[`weight_row`](formal/Unified/MatrixDistance.lean#L44) · [`weight_column`](formal/Unified/MatrixDistance.lean#L52) · [`distance_formula`](formal/Unified/SpectralDistance.lean#L42) · [`discrepancy`](formal/Unified/OverlapAverage.lean#L28) · [`comparison`](formal/Unified/StateModulus.lean#L23)

<a id="sec-33-2"></a>
### 33.2　无须断言真实样本已合法 · When validity of the true samples is unknown

[中文，第 162 页](../paper.md#sec-33-2) · [English, p. 162](../paper.en.md#sec-33-2)

[`T64`](formal/Unified/PaperTolerance.lean#L36) · [`T64_hidden`](formal/Unified/PaperTolerance.lean#L44) · [`T64_profile`](formal/Unified/PaperTolerance.lean#L50) · [`linear_value`](formal/Unified/ApproximateStates.lean#L37) · [`affine`](formal/Unified/ApproximateStates.lean#L57) · [`realized`](formal/Unified/NearbyReadings.lean#L17)

<a id="sec-33-3"></a>
### 33.3　从误差上界排除负分支 · Excluding negative branches using the error bound

[中文，第 163 页](../paper.md#sec-33-3) · [English, p. 163](../paper.en.md#sec-33-3)

[`negative`](formal/Unified/NegativeCost.lean#L16) · [`power_gap`](formal/Unified/NegativeCost.lean#L39) · [`shrink`](formal/Unified/SmallBudgets.lean#L31) · [`transfer`](formal/Unified/NearbyReadings.lean#L35) · [`near_hits`](formal/Unified/NearbyReadings.lean#L42)

<a id="sec-34"></a>
### 34　两种误差必须在同一批样本上受控 · Both errors must be controlled at common samples

[中文，第 164 页](../paper.md#sec-34) · [English, p. 164](../paper.en.md#sec-34)

[`T65`](formal/Unified/PaperNearby.lean#L15) · [`T65_pair`](formal/Unified/PaperNearby.lean#L21) · [`sharp`](formal/Unified/JointCriterion.lean#L46) · [`obstruction`](formal/Unified/JointObstruction.lean#L27) · [`choose_witness`](formal/Unified/JointBudget.lean#L29)

<a id="sec-34-1"></a>
### 34.1　等价的实多项式判据 · An equivalent real polynomial test

[中文，第 165 页](../paper.md#sec-34-1) · [English, p. 165](../paper.en.md#sec-34-1)

[`T66`](formal/Unified/PaperNearby.lean#L26) · [`polynomial_test`](formal/Unified/PolynomialTolerance.lean#L24) · [`analytic_test`](formal/Unified/PolynomialTolerance.lean#L49) · [`poly_bound`](formal/Unified/MinorantPolynomial.lean#L38) · [`poly_nonzero`](formal/Unified/MinorantPolynomial.lean#L24)

<a id="sec-34-2"></a>
### 34.2　解析误差与处处为正的误差 · Analytic and strictly positive tolerances

[中文，第 166 页](../paper.md#sec-34-2) · [English, p. 166](../paper.en.md#sec-34-2)

[`T67`](formal/Unified/PaperNearby.lean#L34) · [`T67_positive`](formal/Unified/PaperNearby.lean#L40) · [`T67_power`](formal/Unified/PaperNearby.lean#L47) · [`analytic_zeros`](formal/Unified/AnalyticTolerance.lean#L40) · [`rapid_small`](formal/Unified/RapidTolerance.lean#L23)

<a id="sec-35"></a>
### 35　已知生成元时的精确采样数 · Exact counts for a given generator

[中文，第 167 页](../paper.md#sec-35) · [English, p. 167](../paper.en.md#sec-35)

[`T68`](formal/Unified/PaperCritical.lean#L17) · [`T69`](formal/Unified/PaperCritical.lean#L31) · [`T70`](formal/Unified/PaperCritical.lean#L40) · [`critical_windows`](formal/Unified/CriticalWindows.lean#L45) · [`window`](formal/Unified/CriticalWindows.lean#L87)

<a id="sec-35-1"></a>
### 35.1　两种选点要求给出同一阈值 · Two sampling requirements, one threshold

[中文，第 168 页](../paper.md#sec-35-1) · [English, p. 168](../paper.en.md#sec-35-1)

[`T59`](formal/Unified/PaperBounds.lean#L34) · [`T69`](formal/Unified/PaperCritical.lean#L31) · [`T69_minimum`](formal/Unified/PaperCritical.lean#L36) · [`T70`](formal/Unified/PaperCritical.lean#L40) · [`T70_one`](formal/Unified/PaperCritical.lean#L44)

<a id="sec-35-2"></a>
### 35.2　在最大混合态附近对熵求导 · An entropy chart at the mixed state

[中文，第 169 页](../paper.md#sec-35-2) · [English, p. 169](../paper.en.md#sec-35-2)

[`local_log`](formal/Unified/EntropyChart.lean#L21) · [`normalized`](formal/Unified/EntropyChart.lean#L115) · [`chart`](formal/Unified/EntropyChart.lean#L167) · [`full_rank`](formal/Unified/SamplingWindow.lean#L22)

<a id="sec-35-3"></a>
### 35.3　二维平面与正则半径 · A plane and a regular radius

[中文，第 170 页](../paper.md#sec-35-3) · [English, p. 170](../paper.en.md#sec-35-3)

[`turn`](formal/Unified/CoherencePlane.lean#L87) · [`phase`](formal/Unified/CoherencePlane.lean#L118) · [`radius`](formal/Unified/RadialFrame.lean#L39) · [`radial`](formal/Unified/RadialFrame.lean#L73) · [`polar`](formal/Unified/RadialFrame.lean#L79)

<a id="sec-35-4"></a>
### 35.4　同一水平上的三个相位 · Three phases at the same level

[中文，第 171 页](../paper.md#sec-35-4) · [English, p. 171](../paper.en.md#sec-35-4)

[`full_frame`](formal/Unified/SamplingWindow.lean#L56) · [`scaled_hit`](formal/Unified/RadialFrame.lean#L134) · [`cross_reading`](formal/Unified/SamplingDirections.lean#L102)

<a id="sec-35-5"></a>
### 35.5　让其余初值方向也影响读数 · Making the remaining directions visible

[中文，第 172 页](../paper.md#sec-35-5) · [English, p. 172](../paper.en.md#sec-35-5)

[`pair_inj`](formal/Unified/VisibleModes.lean#L27) · [`complement`](formal/Unified/VisibleModes.lean#L33) · [`tilted`](formal/Unified/VisibleModes.lean#L65)

<a id="sec-35-6"></a>
### 35.6　用同一个生成元实现整个族 · One generator for the whole family

[中文，第 173 页](../paper.md#sec-35-6) · [English, p. 173](../paper.en.md#sec-35-6)

[`march_ode`](formal/Unified/SampleEvolution.lean#L44) · [`follow_analytic`](formal/Unified/SampleEvolution.lean#L81) · [`realize`](formal/Unified/SampleEvolution.lean#L86)

<a id="sec-35-7"></a>
### 35.7　从整圈返回分离附加方向 · Separating the modes at full turns

[中文，第 174 页](../paper.md#sec-35-7) · [English, p. 174](../paper.en.md#sec-35-7)

[`samples`](formal/Unified/SamplingDirections.lean#L33) · [`row_return`](formal/Unified/SamplingDirections.lean#L52) · [`separate`](formal/Unified/SampleEvolution.lean#L150) · [`direction`](formal/Unified/SamplingInverse.lean#L106)

<a id="sec-35-8"></a>
### 35.8　临界方程组的可逆性 · Inverting the critical system

[中文，第 175 页](../paper.md#sec-35-8) · [English, p. 175](../paper.en.md#sec-35-8)

[`rows_separate`](formal/Unified/SamplingDirections.lean#L66) · [`nonsingular`](formal/Unified/SamplingInverse.lean#L124) · [`line_test`](formal/Unified/SamplingInverse.lean#L21) · [`vary`](formal/Unified/SamplingInverse.lean#L43)

<a id="sec-35-9"></a>
### 35.9　在整个紧区间上保持正定 · Preserving positivity on a compact interval

[中文，第 176 页](../paper.md#sec-35-9) · [English, p. 176](../paper.en.md#sec-35-9)

[`usable`](formal/Unified/SamplingWindow.lean#L127) · [`open_failure`](formal/Unified/SamplingDirections.lean#L126) · [`local_failure`](formal/Unified/SamplingWindow.lean#L149) · [`bad_open`](formal/Unified/SamplingWindow.lean#L165)

<a id="sec-35-10"></a>
### 35.10　把所有时刻放进给定区间 · Placing the schedule inside the window

[中文，第 177 页](../paper.md#sec-35-10) · [English, p. 177](../paper.en.md#sec-35-10)

[`fit_times`](formal/Unified/SamplingClock.lean#L34) · [`retime`](formal/Unified/SamplingClock.lean#L20) · [`failure_box`](formal/Unified/CriticalWindows.lean#L20) · [`window`](formal/Unified/CriticalWindows.lean#L87)

<a id="sec-35-11"></a>
### 35.11　最小性与几乎处处的判据 · Minimality and the almost-everywhere test

[中文，第 178 页](../paper.md#sec-35-11) · [English, p. 178](../paper.en.md#sec-35-11)

[`sharp_volume`](formal/Unified/CriticalWindows.lean#L125) · [`T70_extension`](formal/Unified/PaperCritical.lean#L51) · [`T70_states`](formal/Unified/PaperCritical.lean#L77) · [`fixed_window`](formal/Unified/KnownBound.lean#L55)

<a id="sec-35-12"></a>
### 35.12　一维边界与采样次序 · Dimension one and the order of choices

[中文，第 179 页](../paper.md#sec-35-12) · [English, p. 179](../paper.en.md#sec-35-12)

[`scalar_failure`](formal/Unified/SharpSampling.lean#L20) · [`T69_minimum`](formal/Unified/PaperCritical.lean#L36) · [`T70_one`](formal/Unified/PaperCritical.lean#L44) · [`T70_state_one`](formal/Unified/PaperCritical.lean#L88)

<a id="sec-35-13"></a>
### 35.13　二能级例子中的四次命中 · Four hits in two dimensions

[中文，第 180 页](../paper.md#sec-35-13) · [English, p. 180](../paper.en.md#sec-35-13)

[`full_frame`](formal/Unified/SamplingWindow.lean#L56) · [`march_ode`](formal/Unified/SampleEvolution.lean#L44) · [`samples`](formal/Unified/SamplingDirections.lean#L33) · [`T68`](formal/Unified/PaperCritical.lean#L17)

<a id="sec-36"></a>
### 36　不预设整体幺正的守恒问题 · Conservation without a global unitary

[中文，第 181 页](../paper.md#sec-36) · [English, p. 181](../paper.en.md#sec-36)

[`T71`](formal/Unified/PaperCosmos.lean#L49) · [`T78`](formal/Unified/PaperCosmos.lean#L243) · [`T88`](formal/Unified/PaperCosmos.lean#L478) · [`T94`](formal/Unified/PaperCosmos.lean#L604) · [`T96`](formal/Unified/PaperClosure.lean#L26)

<a id="sec-36-1"></a>
### 36.1　制备能追溯多远 · How far back can a preparation be traced?

[中文，第 182 页](../paper.md#sec-36-1) · [English, p. 182](../paper.en.md#sec-36-1)

[`D8`](formal/Unified/PaperCosmos.lean#L17) · [`T71`](formal/Unified/PaperCosmos.lean#L49) · [`core_basis`](formal/Unified/Calibration.lean#L71) · [`dilute_span`](formal/Unified/Calibration.lean#L36)

<a id="sec-36-2"></a>
### 36.2　从任意深度的前驱构造逆映射 · Constructing an inverse from arbitrarily deep predecessors

[中文，第 183 页](../paper.md#sec-36-2) · [English, p. 183](../paper.en.md#sec-36-2)

[`T71`](formal/Unified/PaperCosmos.lean#L49) · [`access_core`](formal/Unified/FiniteCosmos.lean#L18) · [`compact_steps`](formal/Unified/DeepHistories.lean#L70) · [`reverse_step`](formal/Unified/DeepHistories.lean#L90)

<a id="sec-36-3"></a>
### 36.3　满射为何保持重数 · Why surjectivity preserves multiplicities

[中文，第 184 页](../paper.md#sec-36-3) · [English, p. 184](../paper.en.md#sec-36-3)

[`T71`](formal/Unified/PaperCosmos.lean#L49) · [`response_one`](formal/Unified/FrameTransport.lean#L88) · [`frame_doubly`](formal/Unified/FrameTransport.lean#L108) · [`eigen_transport`](formal/Unified/FrameTransport.lean#L123) · [`reverse_spectrum`](formal/Unified/PositiveStep.lean#L51)

<a id="sec-36-4"></a>
### 36.4　一个读数与全部输入 · One reading across all inputs

[中文，第 185 页](../paper.md#sec-36-4) · [English, p. 185](../paper.en.md#sec-36-4)

[`T71`](formal/Unified/PaperCosmos.lean#L49) · [`prior_spectrum`](formal/Unified/PositiveStep.lean#L79) · [`entropy_spectrum`](formal/Unified/PositiveStep.lean#L96) · [`purity_onto`](formal/Unified/PurityReturn.lean#L70)

<a id="sec-36-5"></a>
### 36.5　有限维总量与两个反例 · The finite total and two counterexamples

[中文，第 186 页](../paper.md#sec-36-5) · [English, p. 186](../paper.en.md#sec-36-5)

[`T72`](formal/Unified/PaperCosmos.lean#L66) · [`T72_transpose`](formal/Unified/PaperCosmos.lean#L81) · [`T72_noise`](formal/Unified/PaperCosmos.lean#L93) · [`T72_panels`](formal/Unified/PaperCosmos.lean#L106)

<a id="sec-37"></a>
### 37　两个代价定义的称序 · Information from two costs

[中文，第 187 页](../paper.md#sec-37) · [English, p. 187](../paper.en.md#sec-37)

[`D9`](formal/Unified/PaperCosmos.lean#L29) · [`bayes_bounds`](formal/Unified/DecisionRisk.lean#L57) · [`continuous_profile`](formal/Unified/DecisionRisk.lean#L84) · [`split_total`](formal/Unified/PriorLaws.lean#L24)

<a id="sec-37-1"></a>
### 37.1　比较全部决策的精确条件 · An exact test for comparison of decisions

[中文，第 188 页](../paper.md#sec-37-1) · [English, p. 188](../paper.en.md#sec-37-1)

[`T73`](formal/Unified/PaperCosmos.lean#L120) · [`sharp_comparison`](formal/Unified/ErrorComparison.lean#L86) · [`error_closure`](formal/Unified/ErrorComparison.lean#L68) · [`positive_axes`](formal/Unified/ErrorComparison.lean#L44)

<a id="sec-37-2"></a>
### 37.2　一次积分何时足够 · When does one integral suffice?

[中文，第 189 页](../paper.md#sec-37-2) · [English, p. 189](../paper.en.md#sec-37-2)

[`T74`](formal/Unified/PaperCosmos.lean#L134) · [`T74_infinite`](formal/Unified/PaperCosmos.lean#L147) · [`one_finite`](formal/Unified/PriorLaws.lean#L40) · [`infinite_warning`](formal/Unified/SingularLoss.lean#L99)

<a id="sec-37-3"></a>
### 37.3　量子输入和乘法次序 · Quantum inputs and the order of multiplication

[中文，第 190 页](../paper.md#sec-37-3) · [English, p. 190](../paper.en.md#sec-37-3)

[`D10`](formal/Unified/PaperCosmos.lean#L34) · [`opposite`](formal/Unified/FieldStates.lean#L28) · [`normalized`](formal/Unified/FieldStates.lean#L41) · [`quantum_convex`](formal/Unified/QuantumComparison.lean#L15) · [`T75`](formal/Unified/PaperCosmos.lean#L162)

<a id="sec-37-4"></a>
### 37.4　单向物理操作和反向模拟 · One-way operations and reverse simulation

[中文，第 191 页](../paper.md#sec-37-4) · [English, p. 191](../paper.en.md#sec-37-4)

[`T75`](formal/Unified/PaperCosmos.lean#L162) · [`schwarz`](formal/Unified/QuantumComparison.lean#L31) · [`exact_observables`](formal/Unified/QuantumComparison.lean#L42) · [`complete_slice`](formal/Unified/QuantumComparison.lean#L59)

<a id="sec-37-5"></a>
### 37.5　不求逆的最优性证书 · An optimality certificate without inversion

[中文，第 192 页](../paper.md#sec-37-5) · [English, p. 192](../paper.en.md#sec-37-5)

[`certificate`](formal/Unified/SquareGap.lean#L71) · [`increment`](formal/Unified/SquareGap.lean#L39) · [`scalar_increment`](formal/Unified/SquareGap.lean#L49) · [`sufficient_decisions`](formal/Unified/SquareGap.lean#L100)

<a id="sec-38"></a>
### 38　参照态从哪里来 · Where does the reference come from?

[中文，第 193 页](../paper.md#sec-38) · [English, p. 193](../paper.en.md#sec-38)

[`T76`](formal/Unified/PaperCosmos.lean#L180) · [`T76_infinite`](formal/Unified/PaperCosmos.lean#L193) · [`mixed_cyclic`](formal/Unified/IntrinsicTrace.lean#L93) · [`no_trace`](formal/Unified/IntrinsicTrace.lean#L16)

<a id="sec-38-1"></a>
### 38.1　全矩阵实验返回原来的增益 · Recovering the original matrix gain

[中文，第 194 页](../paper.md#sec-38-1) · [English, p. 194](../paper.en.md#sec-38-1)

[`matrix_minimizer`](formal/Unified/MatrixPrior.lean#L93) · [`matrix_profile`](formal/Unified/MatrixPrior.lean#L124) · [`stationarity`](formal/Unified/MatrixPrior.lean#L61) · [`decision_identity`](formal/Unified/MatrixPrior.lean#L72)

<a id="sec-38-2"></a>
### 38.2　称、序和总量逐一相接 · Matching both components and the total

[中文，第 195 页](../paper.md#sec-38-2) · [English, p. 195](../paper.en.md#sec-38-2)

[`T77`](formal/Unified/PaperCosmos.lean#L208) · [`T77_total`](formal/Unified/PaperCosmos.lean#L227) · [`fixed_risk`](formal/Unified/MatrixSplit.lean#L38) · [`fixed_profile`](formal/Unified/MatrixSplit.lean#L51)

<a id="sec-38-3"></a>
### 38.3　不同时间切片如何比较 · How to compare different time slices

[中文，第 196 页](../paper.md#sec-38-3) · [English, p. 196](../paper.en.md#sec-38-3)

[`T78`](formal/Unified/PaperCosmos.lean#L243) · [`T78_finite`](formal/Unified/PaperCosmos.lean#L265) · [`pull_cost`](formal/Unified/CovariantSlice.lean#L36) · [`slice_independence`](formal/Unified/CovariantSlice.lean#L58)

<a id="sec-39"></a>
### 39　无限维的积分与谱 · Integration and spectra in infinite dimension

[中文，第 197 页](../paper.md#sec-39) · [English, p. 197](../paper.en.md#sec-39)

[`kosaki_identity`](formal/Unified/KosakiRisk.lean#L75) · [`parallel_eq`](formal/Unified/KosakiRisk.lean#L44) · [`T79`](formal/Unified/PaperCosmos.lean#L283) · [`T80`](formal/Unified/PaperCosmos.lean#L310)

<a id="sec-39-1"></a>
### 39.1　与算符相对熵的接口 · Connection with operator relative entropy

[中文，第 198 页](../paper.md#sec-39-1) · [English, p. 198](../paper.en.md#sec-39-1)

[`T79_variational`](formal/Unified/PaperCosmos.lean#L296) · [`variational_glb`](formal/Unified/VariationalEntropy.lean#L29) · [`cost_substitution`](formal/Unified/VariationalEntropy.lean#L18)

<a id="sec-39-2"></a>
### 39.2　任意可测空间的标量实验 · Scalar experiments on measurable spaces

[中文，第 199 页](../paper.md#sec-39-2) · [English, p. 199](../paper.en.md#sec-39-2)

[`T79`](formal/Unified/PaperCosmos.lean#L283) · [`scalar_gap`](formal/Unified/SpectralKernel.lean#L35) · [`bayes_formula`](formal/Unified/SpectralRisk.lean#L74) · [`kernel_profile`](formal/Unified/SpectralEntropy.lean#L25)

<a id="sec-39-3"></a>
### 39.3　奇异端点与扩展相对熵 · Singular endpoints and extended relative entropy

[中文，第 200 页](../paper.md#sec-39-3) · [English, p. 200](../paper.en.md#sec-39-3)

[`T79`](formal/Unified/PaperCosmos.lean#L283) · [`integrate_kernel`](formal/Unified/SpectralKernel.lean#L89) · [`singular_atom`](formal/Unified/SpectralKernel.lean#L68) · [`kernel_tonelli`](formal/Unified/SpectralEntropy.lean#L36)

<a id="sec-39-4"></a>
### 39.4　一般量子实验的标量谱 · A scalar spectrum for quantum experiments

[中文，第 201 页](../paper.md#sec-39-4) · [English, p. 201](../paper.en.md#sec-39-4)

[`T80`](formal/Unified/PaperCosmos.lean#L310) · [`T80_integral`](formal/Unified/PaperCosmos.lean#L324) · [`representation`](formal/Unified/PencilRepresentation.lean#L21) · [`unique_spectrum`](formal/Unified/SparseSpectrum.lean#L40)

<a id="sec-39-5"></a>
### 39.5　共同零空间与两个实二次型 · The common null space and two real forms

[中文，第 202 页](../paper.md#sec-39-5) · [English, p. 202](../paper.en.md#sec-39-5)

[`null_iff`](formal/Unified/RemoveKernel.lean#L37) · [`finite_diagonal`](formal/Unified/RemoveKernel.lean#L73) · [`normalized_model`](formal/Unified/JointForms.lean#L55) · [`positive_diagonal`](formal/Unified/RemoveKernel.lean#L47)

<a id="sec-39-6"></a>
### 39.6　同一有限模型处理所有先验 · One finite model for every prior

[中文，第 203 页](../paper.md#sec-39-6) · [English, p. 203](../paper.en.md#sec-39-6)

[`finite_model`](formal/Unified/FinitePencil.lean#L76) · [`diagonal_gap`](formal/Unified/FinitePencil.lean#L67) · [`mass`](formal/Unified/FinitePencil.lean#L48) · [`packet_cut`](formal/Unified/FieldCuts.lean#L36)

<a id="sec-39-7"></a>
### 39.7　从有限决策到共同极限 · From finite tests to one limiting measure

[中文，第 204 页](../paper.md#sec-39-7) · [English, p. 204](../paper.en.md#sec-39-7)

[`cut_limit`](formal/Unified/FieldCuts.lean#L62) · [`limit_functional`](formal/Unified/PencilMeasure.lean#L34) · [`weak_limit`](formal/Unified/PencilMeasure.lean#L57) · [`representation`](formal/Unified/PencilRepresentation.lean#L21)

<a id="sec-40"></a>
### 40　有聚点的先验读数决定整个谱 · Priors with a limit point determine the spectrum

[中文，第 205 页](../paper.md#sec-40) · [English, p. 205](../paper.en.md#sec-40)

[`T81`](formal/Unified/PaperCosmos.lean#L341) · [`transform`](formal/Unified/ResolventTests.lean#L69) · [`divided`](formal/Unified/ResolventTests.lean#L28) · [`coord_inj`](formal/Unified/ResolventTests.lean#L22)

<a id="sec-40-1"></a>
### 40.1　从差商恢复全部矩 · Recovering every moment by divided differences

[中文，第 206 页](../paper.md#sec-40-1) · [English, p. 206](../paper.en.md#sec-40-1)

[`moment_cont`](formal/Unified/PriorMoments.lean#L14) · [`moment_step`](formal/Unified/PriorMoments.lean#L28) · [`interior_moments`](formal/Unified/PriorMoments.lean#L40) · [`determined`](formal/Unified/AxisDetermination.lean#L38)

<a id="sec-40-2"></a>
### 40.2　一个始终有限的守恒检验 · A conservation test that is always finite

[中文，第 207 页](../paper.md#sec-40-2) · [English, p. 207](../paper.en.md#sec-40-2)

[`T82`](formal/Unified/PaperCosmos.lean#L359) · [`mean_finite`](formal/Unified/SparseRecovery.lean#L41) · [`mean_ae`](formal/Unified/SparseRecovery.lean#L51) · [`accumulation_filter`](formal/Unified/SparseRecovery.lean#L15)

<a id="sec-40-3"></a>
### 40.3　任何有限先验清单都有盲点 · Blind spots of any finite prior list

[中文，第 208 页](../paper.md#sec-40-3) · [English, p. 208](../paper.en.md#sec-40-3)

[`T83`](formal/Unified/PaperCosmos.lean#L372) · [`listed`](formal/Unified/RationalDecisions.lean#L44) · [`only_listed`](formal/Unified/RationalDecisions.lean#L60) · [`exact_test`](formal/Unified/FiniteScores.lean#L71)

<a id="sec-41"></a>
### 41　物理历史、规范和柯西数据 · Physical histories, gauge and Cauchy data

[中文，第 209 页](../paper.md#sec-41) · [English, p. 209](../paper.en.md#sec-41)

[`T84`](formal/Unified/PaperCosmos.lean#L387) · [`T84_detection`](formal/Unified/PaperCosmos.lean#L402) · [`descends`](formal/Unified/RelationalGravity.lean#L20) · [`bounded_factor`](formal/Unified/RelationalGravity.lean#L37)

<a id="sec-41-1"></a>
### 41.1　完整初值如何用于引力系统 · Using complete initial data for gravity

[中文，第 210 页](../paper.md#sec-41-1) · [English, p. 210](../paper.en.md#sec-41-1)

[`T84`](formal/Unified/PaperCosmos.lean#L387) · [`bounded_factor`](formal/Unified/RelationalGravity.lean#L37) · [`point_profile`](formal/Unified/RelationalGravity.lean#L71) · [`T85`](formal/Unified/PaperCosmos.lean#L418) · [`T86`](formal/Unified/PaperCosmos.lean#L441)

<a id="sec-41-2"></a>
### 41.2　从源的单侧解开始 · Starting from one-sided source solutions

[中文，第 211 页](../paper.md#sec-41-2) · [English, p. 211](../paper.en.md#sec-41-2)

[`green_representative`](formal/Unified/GreenCut.lean#L139) · [`subsidiary`](formal/Unified/GreenCut.lean#L116) · [`local_support`](formal/Unified/GreenCut.lean#L19) · [`constraint_zero`](formal/Unified/GreenCut.lean#L113)

<a id="sec-41-3"></a>
### 41.3　将任意物理源移入时带 · Moving a physical source into the band

[中文，第 212 页](../paper.md#sec-41-3) · [English, p. 212](../paper.en.md#sec-41-3)

[`subsidiary`](formal/Unified/GreenCut.lean#L116) · [`cut_compact`](formal/Unified/GreenCut.lean#L47) · [`stays_physical`](formal/Unified/GreenCut.lean#L130) · [`green_representative`](formal/Unified/GreenCut.lean#L139)

<a id="sec-41-4"></a>
### 41.4　物质场的时间切片定理 · Time slices for matter fields

[中文，第 213 页](../paper.md#sec-41-4) · [English, p. 213](../paper.en.md#sec-41-4)

[`T85`](formal/Unified/PaperCosmos.lean#L418) · [`time_slice`](formal/Unified/FieldNet.lean#L24) · [`equality_algebra`](formal/Unified/FieldNet.lean#L41) · [`field_costs`](formal/Unified/FieldConservation.lean#L19)

<a id="sec-41-5"></a>
### 41.5　平直时空上的线性化引力 · Linearized gravity on flat spacetime

[中文，第 214 页](../paper.md#sec-41-5) · [English, p. 214](../paper.en.md#sec-41-5)

[`subsidiary_wave`](formal/Unified/FlatEinstein.lean#L67) · [`linear_bianchi`](formal/Unified/FlatEinstein.lean#L100) · [`fixed_wave`](formal/Unified/FlatEinstein.lean#L108) · [`pure_gauge`](formal/Unified/FlatEinstein.lean#L118)

<a id="sec-41-6"></a>
### 41.6　带约束的引力量子场 · The constrained gravitational field

[中文，第 215 页](../paper.md#sec-41-6) · [English, p. 215](../paper.en.md#sec-41-6)

[`T86`](formal/Unified/PaperCosmos.lean#L441) · [`gravity_band`](formal/Unified/GravitySystem.lean#L119) · [`from_waves`](formal/Unified/GravitySystem.lean#L107) · [`green_representative`](formal/Unified/GreenCut.lean#L139)

<a id="sec-42"></a>
### 42　膨胀时空中的无限模系统 · Infinitely many modes on an expanding spacetime

[中文，第 216 页](../paper.md#sec-42) · [English, p. 216](../paper.en.md#sec-42)

[`legendre`](formal/Unified/FLRWModes.lean#L23) · [`hamilton_eq`](formal/Unified/HamiltonMode.lean#L27) · [`friction`](formal/Unified/FLRWModes.lean#L41) · [`T87`](formal/Unified/PaperCosmos.lean#L463)

<a id="sec-42-1"></a>
### 42.1　从局部存在到整个时间区间 · From local existence to the entire interval

[中文，第 217 页](../paper.md#sec-42-1) · [English, p. 217](../paper.en.md#sec-42-1)

[`linear_steps`](formal/Unified/LinearSlab.lean#L13) · [`glue`](formal/Unified/PatchFlow.lean#L15) · [`across`](formal/Unified/PatchFlow.lean#L65) · [`cauchy`](formal/Unified/HamiltonMode.lean#L44)

<a id="sec-42-2"></a>
### 42.2　辛形式给出显式逆映射 · An explicit inverse from the symplectic form

[中文，第 218 页](../paper.md#sec-42-2) · [English, p. 218](../paper.en.md#sec-42-2)

[`wronskian`](formal/Unified/HamiltonMode.lean#L59) · [`area`](formal/Unified/CanonicalFlow.lean#L52) · [`reconstruction`](formal/Unified/CanonicalFlow.lean#L61) · [`determined`](formal/Unified/CanonicalFlow.lean#L79)

<a id="sec-42-3"></a>
### 42.3　没有共同紫外截断的柯西问题 · The Cauchy problem without a common ultraviolet cutoff

[中文，第 219 页](../paper.md#sec-42-3) · [English, p. 219](../paper.en.md#sec-42-3)

[`T87`](formal/Unified/PaperCosmos.lean#L463) · [`nondegenerate`](formal/Unified/ModeSpace.lean#L62) · [`canonical`](formal/Unified/SlabDynamics.lean#L31) · [`canonical_back`](formal/Unified/SlabDynamics.lean#L35) · [`cauchy_data`](formal/Unified/SlabDynamics.lean#L56)

<a id="sec-42-4"></a>
### 42.4　宇宙称序守恒的场论形式 · Cosmological conservation on a field algebra

[中文，第 220 页](../paper.md#sec-42-4) · [English, p. 220](../paper.en.md#sec-42-4)

[`T88`](formal/Unified/PaperCosmos.lean#L478) · [`slice_range`](formal/Unified/SlabDynamics.lean#L76) · [`equal_sector`](formal/Unified/CosmicField.lean#L21) · [`local_relation`](formal/Unified/SlabDynamics.lean#L70)

<a id="sec-42-5"></a>
### 42.5　何时能称为整体守恒 · When is the result global?

[中文，第 221 页](../paper.md#sec-42-5) · [English, p. 221](../paper.en.md#sec-42-5)

[`T89`](formal/Unified/PaperCosmos.lean#L499) · [`cosmic_complete`](formal/Unified/CosmicField.lean#L44) · [`T78`](formal/Unified/PaperCosmos.lean#L243) · [`T95`](formal/Unified/PaperClosure.lean#L11)

<a id="sec-43"></a>
### 43　一个膨胀宇宙中的量子场实例 · A quantum field in an expanding universe

[中文，第 222 页](../paper.md#sec-43) · [English, p. 222](../paper.en.md#sec-43)

[`T90`](formal/Unified/PaperCosmos.lean#L518) · [`T91`](formal/Unified/PaperCosmos.lean#L532) · [`T92_field`](formal/Unified/PaperCosmos.lean#L571) · [`T94`](formal/Unified/PaperCosmos.lean#L604) · [`T96`](formal/Unified/PaperClosure.lean#L26)

<a id="sec-43-1"></a>
### 43.1　高斯核的正性 · Positivity of the Gaussian kernel

[中文，第 223 页](../paper.md#sec-43-1) · [English, p. 223](../paper.en.md#sec-43-1)

[`gram_power`](formal/Unified/GramPositive.lean#L19) · [`exp_gram`](formal/Unified/GramPositive.lean#L44) · [`positive`](formal/Unified/GaussianKernel.lean#L68) · [`factor`](formal/Unified/GaussianKernel.lean#L58)

<a id="sec-43-2"></a>
### 43.2　完成希尔伯特空间与 Weyl 关系 · Hilbert completion and the Weyl relations

[中文，第 224 页](../paper.md#sec-43-2) · [English, p. 224](../paper.en.md#sec-43-2)

[`T90`](formal/Unified/PaperCosmos.lean#L518) · [`ket_pair`](formal/Unified/KetSpace.lean#L45) · [`isometry`](formal/Unified/KetSpace.lean#L63) · [`canonical_relations`](formal/Unified/WeylRelations.lean#L39)

<a id="sec-43-3"></a>
### 43.3　正则性与无限维数 · Regularity and infinite dimension

[中文，第 225 页](../paper.md#sec-43-3) · [English, p. 225](../paper.en.md#sec-43-3)

[`ket_line`](formal/Unified/RegularWeyl.lean#L29) · [`Weyl_on_span`](formal/Unified/RegularWeyl.lean#L46) · [`strong`](formal/Unified/RegularWeyl.lean#L58) · [`independent`](formal/Unified/InfiniteField.lean#L34) · [`unbounded_dimension`](formal/Unified/InfiniteField.lean#L46)

<a id="sec-43-4"></a>
### 43.4　无需引用可实现性判据的反证 · A direct obstruction to implementation

[中文，第 226 页](../paper.md#sec-43-4) · [English, p. 226](../paper.en.md#sec-43-4)

[`T91`](formal/Unified/PaperCosmos.lean#L532) · [`finite_coeff`](formal/Unified/FiniteExcitation.lean#L53) · [`tail_frequent`](formal/Unified/NoImplementer.lean#L23) · [`no_spatial_unitary`](formal/Unified/NoImplementer.lean#L55)

<a id="sec-43-5"></a>
### 43.5　辐射背景与整数频率的解 · Radiation background and integer-frequency solutions

[中文，第 227 页](../paper.md#sec-43-5) · [English, p. 227](../paper.en.md#sec-43-5)

[`T92`](formal/Unified/PaperCosmos.lean#L543) · [`T92_response`](formal/Unified/PaperCosmos.lean#L559) · [`pulse_mode`](formal/Unified/Radiation.lean#L37) · [`endpoint`](formal/Unified/Radiation.lean#L46)

<a id="sec-43-6"></a>
### 43.6　不改变标签时的幺正实现 · Unitary implementation at unchanged labels

[中文，第 228 页](../paper.md#sec-43-6) · [English, p. 228](../paper.en.md#sec-43-6)

[`T92_field`](formal/Unified/PaperCosmos.lean#L571) · [`label_CCR`](formal/Unified/ExpandingWeyl.lean#L44) · [`label_law`](formal/Unified/ExpandingWeyl.lean#L35) · [`impossible`](formal/Unified/ExpandingWeyl.lean#L54) · [`dilation`](formal/Unified/ExpandingWeyl.lean#L17)

<a id="sec-43-7"></a>
### 43.7　选择正而有限的参照实验 · Choosing a positive finite experiment

[中文，第 229 页](../paper.md#sec-43-7) · [English, p. 229](../paper.en.md#sec-43-7)

[`T93`](formal/Unified/PaperCosmos.lean#L592) · [`finite_signal`](formal/Unified/FiniteSignal.lean#L35) · [`prior_positive`](formal/Unified/MixedReference.lean#L21) · [`dilute_total`](formal/Unified/HalfBit.lean#L40)

<a id="sec-43-8"></a>
### 43.8　每个非零波矢恰有两个张量偏振 · Two tensor polarizations at each nonzero wave vector

[中文，第 230 页](../paper.md#sec-43-8) · [English, p. 230](../paper.en.md#sec-43-8)

[`T94_tensor`](formal/Unified/PaperCosmos.lean#L626) · [`onto`](formal/Unified/TensorTrace.lean#L32) · [`positive_freq`](formal/Unified/TensorTorus.lean#L17) · [`band`](formal/Unified/TensorTorus.lean#L39)

<a id="sec-43-9"></a>
### 43.9　同一模型中的四个结论 · Four conclusions in a single model

[中文，第 231 页](../paper.md#sec-43-9) · [English, p. 231](../paper.en.md#sec-43-9)

[`T94`](formal/Unified/PaperCosmos.lean#L604) · [`regular_infinite`](formal/Unified/PhysicalSector.lean#L17) · [`witness`](formal/Unified/TensorTorus.lean#L75) · [`signal`](formal/Unified/GaussianSignal.lean#L45) · [`opposite_value`](formal/Unified/GaussianSignal.lean#L26)

<a id="sec-44"></a>
### 44　从场生成元到冯诺依曼代数 · From field generators to a von Neumann algebra

[中文，第 232 页](../paper.md#sec-44) · [English, p. 232](../paper.en.md#sec-44)

[`T95`](formal/Unified/PaperClosure.lean#L11) · [`sub_generated`](formal/Unified/NormalCosts.lean#L31) · [`smallest`](formal/Unified/ClosedField.lean#L12) · [`generated_eq`](formal/Unified/NormalCosts.lean#L19) · [`implements_iff`](formal/Unified/NormalVectors.lean#L21)

<a id="sec-44-1"></a>
### 44.1　同时作用在平方可和向量族上 · Testing a square-summable family at once

[中文，第 233 页](../paper.md#sec-44-1) · [English, p. 233](../paper.en.md#sec-44-1)

[`amplify_commutation`](formal/Unified/OperatorMatrices.lean#L59) · [`joint_approximation`](formal/Unified/JointOrbit.lean#L55) · [`commutes`](formal/Unified/JointOrbit.lean#L41) · [`lift_at`](formal/Unified/Amplification.lean#L56)

<a id="sec-44-2"></a>
### 44.2　同一个决策及其伴随 · A decision and its adjoint together

[中文，第 234 页](../paper.md#sec-44-2) · [English, p. 234](../paper.en.md#sec-44-2)

[`double_approximation`](formal/Unified/StrongStar.lean#L67) · [`pairing`](formal/Unified/StrongStar.lean#L58) · [`tests_at`](formal/Unified/StrongStar.lean#L47) · [`real_sum`](formal/Unified/StrongStar.lean#L53)

<a id="sec-44-3"></a>
### 44.3　双向模拟与闭包等式 · Two-way simulation and equality at closure

[中文，第 235 页](../paper.md#sec-44-3) · [English, p. 235](../paper.en.md#sec-44-3)

[`simultaneous`](formal/Unified/PairedTest.lean#L51) · [`realizes`](formal/Unified/NormalCosts.lean#L40) · [`normal_recovery`](formal/Unified/NormalCosts.lean#L51) · [`same_information`](formal/Unified/NormalCosts.lean#L71) · [`T95`](formal/Unified/PaperClosure.lean#L11)

<a id="sec-44-4"></a>
### 44.4　在场代数中核对态的实现 · Verifying the states on the field algebra

[中文，第 236 页](../paper.md#sec-44-4) · [English, p. 236](../paper.en.md#sec-44-4)

[`vector_square`](formal/Unified/NormalVectors.lean#L31) · [`pure_test`](formal/Unified/NormalVectors.lean#L38) · [`mixed_test`](formal/Unified/NormalVectors.lean#L44) · [`smallest`](formal/Unified/ClosedField.lean#L12) · [`von_neumann_field`](formal/Unified/ClosedField.lean#L43)

<a id="sec-44-5"></a>
### 44.5　闭包后的膨胀宇宙实例 · The expanding example after closure

[中文，第 237 页](../paper.md#sec-44-5) · [English, p. 237](../paper.en.md#sec-44-5)

[`T96`](formal/Unified/PaperClosure.lean#L26) · [`T94`](formal/Unified/PaperCosmos.lean#L604) · [`closed_signal`](formal/Unified/ClosedTorus.lean#L24) · [`regular_infinite`](formal/Unified/PhysicalSector.lean#L17) · [`T92_field`](formal/Unified/PaperCosmos.lean#L571)

<a id="sec-44-6"></a>
### 44.6　只用一个场探针给出非零下界 · A nonzero lower bound from one field probe

[中文，第 238 页](../paper.md#sec-44-6) · [English, p. 238](../paper.en.md#sec-44-6)

[`T97`](formal/Unified/PaperSignal.lean#L18) · [`signal_size`](formal/Unified/ProbeAmplitude.lean#L12) · [`probe_lower`](formal/Unified/SignalBounds.lean#L14) · [`reference_upper`](formal/Unified/SignalBounds.lean#L33) · [`signal_interval`](formal/Unified/ProbeAmplitude.lean#L28)

<a id="sec-44-7"></a>
### 44.7　从先验曲线到称序总量 · From the prior curve to total information

[中文，第 239 页](../paper.md#sec-44-7) · [English, p. 239](../paper.en.md#sec-44-7)

[`T97`](formal/Unified/PaperSignal.lean#L18) · [`between`](formal/Unified/SignalIntegral.lean#L45) · [`integral_lower`](formal/Unified/SignalIntegral.lean#L30) · [`log_upper`](formal/Unified/SignalIntegral.lean#L9)

<a id="sec-45"></a>
### 45　现实宇宙的适用性与引力补证 · Empirical scope and a gravity derivation

[中文，第 240 页](../paper.md#sec-45) · [English, p. 240](../paper.en.md#sec-45)

[`T71`](formal/Unified/PaperCosmos.lean#L49) · [`T78`](formal/Unified/PaperCosmos.lean#L243) · [`T82`](formal/Unified/PaperCosmos.lean#L359) · [`T84`](formal/Unified/PaperCosmos.lean#L387) · [`T96`](formal/Unified/PaperClosure.lean#L26) · [`T97`](formal/Unified/PaperSignal.lean#L18)

<a id="sec-45-1"></a>
### 45.1　引力结论的三个层次 · Three levels of gravitational conclusions

[中文，第 241 页](../paper.md#sec-45-1) · [English, p. 241](../paper.en.md#sec-45-1)

[`T84`](formal/Unified/PaperCosmos.lean#L387) · [`T85`](formal/Unified/PaperCosmos.lean#L418) · [`T86`](formal/Unified/PaperCosmos.lean#L441) · [`T87`](formal/Unified/PaperCosmos.lean#L463) · [`T88`](formal/Unified/PaperCosmos.lean#L478) · [`T92`](formal/Unified/PaperCosmos.lean#L543) · [`T94_tensor`](formal/Unified/PaperCosmos.lean#L626) · [`T96`](formal/Unified/PaperClosure.lean#L26)

<a id="sec-45-2"></a>
### 45.2　如何检验一个守恒主张 · How to test a proposed conservation law

[中文，第 242 页](../paper.md#sec-45-2) · [English, p. 242](../paper.en.md#sec-45-2)

[`T74_infinite`](formal/Unified/PaperCosmos.lean#L147) · [`T77`](formal/Unified/PaperCosmos.lean#L208) · [`T81`](formal/Unified/PaperCosmos.lean#L341) · [`T82`](formal/Unified/PaperCosmos.lean#L359) · [`T83`](formal/Unified/PaperCosmos.lean#L372) · [`T95`](formal/Unified/PaperClosure.lean#L11)

<a id="sec-45-3"></a>
### 45.3　补证　从分部积分导出场方程关系 · Deriving the field relation by integration by parts

[中文，第 243 页](../paper.md#sec-45-3) · [English, p. 243](../paper.en.md#sec-45-3)

[`T98`](formal/Unified/PaperSources.lean#L22) · [`T98_gauge`](formal/Unified/PaperSources.lean#L13) · [`extend_tests`](formal/Unified/TestExtension.lean#L12) · [`same_test_probe`](formal/Unified/TestExtension.lean#L36)

<a id="sec-45-4"></a>
### 45.4　迹反转和规范判据 · Trace reversal and the gauge test

[中文，第 244 页](../paper.md#sec-45-4) · [English, p. 244](../paper.en.md#sec-45-4)

[`gauge_trace`](formal/Unified/TracePair.lean#L54) · [`contract_trace`](formal/Unified/TracePair.lean#L65) · [`probe_gauge`](formal/Unified/TracePair.lean#L75) · [`gauge_adjoint`](formal/Unified/TraceDivergence.lean#L27) · [`gauge_constraint`](formal/Unified/TraceDivergence.lean#L51) · [`T98_gauge`](formal/Unified/PaperSources.lean#L13)

<a id="sec-45-5"></a>
### 45.5　形式自伴性与解上的标签 · Formal self-adjointness and solution labels

[中文，第 245 页](../paper.md#sec-45-5) · [English, p. 245](../paper.en.md#sec-45-5)

[`tensor_box_pair`](formal/Unified/FormalAdjoint.lean#L25) · [`gauge_dual`](formal/Unified/TraceDivergence.lean#L39) · [`einstein_pair`](formal/Unified/FormalAdjoint.lean#L34) · [`on_solutions`](formal/Unified/FormalAdjoint.lean#L42) · [`label_gauge`](formal/Unified/SolutionGravity.lean#L35)

<a id="sec-45-6"></a>
### 45.6　由物理测试得到时带守恒 · Time-band conservation from physical tests

[中文，第 246 页](../paper.md#sec-45-6) · [English, p. 246](../paper.en.md#sec-45-6)

[`T98`](formal/Unified/PaperSources.lean#L22) · [`generate_shell`](formal/Unified/SolutionGravity.lean#L52) · [`realized_constraint`](formal/Unified/SolutionGravity.lean#L42) · [`quantum_gravity`](formal/Unified/QuantumGravity.lean#L13) · [`time_slice`](formal/Unified/FieldNet.lean#L24)

<a id="sec-46"></a>
### 46　形式化范围与复验 · Formalization and verification

[中文，第 247 页](../paper.md#sec-46) · [English, p. 247](../paper.en.md#sec-46)

[`T28`](formal/Unified/PaperOrbit.lean#L22) · [`T70`](formal/Unified/PaperCritical.lean#L40) · [`T86`](formal/Unified/PaperCosmos.lean#L441) · [`T94`](formal/Unified/PaperCosmos.lean#L604) · [`T95`](formal/Unified/PaperClosure.lean#L11) · [`T98`](formal/Unified/PaperSources.lean#L22)

<a id="sec-47"></a>
### 47　讨论与结论 · Discussion and conclusions

[中文，第 248 页](../paper.md#sec-47) · [English, p. 248](../paper.en.md#sec-47)

[`T14`](formal/Unified/PaperExtension.lean#L40) · [`T18`](formal/Unified/PaperExtension.lean#L86) · [`T39`](formal/Unified/PaperWindow.lean#L16) · [`T69`](formal/Unified/PaperCritical.lean#L31) · [`T80`](formal/Unified/PaperCosmos.lean#L310) · [`T96`](formal/Unified/PaperClosure.lean#L26) · [`T98`](formal/Unified/PaperSources.lean#L22)

## 统一理论的公开定理 · 2,193 public theorems in Unified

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

### [EntropyContact](formal/Unified/EntropyContact.lean)

解析标号在零点附近的符号与对数项 · Signs and logarithmic terms of analytic labels near a zero

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-contact-vanished"></a>[`Unified.Contact.vanished`](formal/Unified/EntropyContact.lean#L18) | [EntropyContact.lean · L18](formal/Unified/EntropyContact.lean#L18) |
| <a id="proof-unified-contact-pattern"></a>[`Unified.Contact.pattern`](formal/Unified/EntropyContact.lean#L37) | [EntropyContact.lean · L37](formal/Unified/EntropyContact.lean#L37) |
| <a id="proof-unified-contact-analytic_sum"></a>[`Unified.Contact.analytic_sum`](formal/Unified/EntropyContact.lean#L48) | [EntropyContact.lean · L48](formal/Unified/EntropyContact.lean#L48) |
| <a id="proof-unified-contact-neighborhood"></a>[`Unified.Contact.neighborhood`](formal/Unified/EntropyContact.lean#L59) | [EntropyContact.lean · L59](formal/Unified/EntropyContact.lean#L59) |

### [AccumulationSets](formal/Unified/AccumulationSets.lean)

去心聚点与紧区间上的有限性 · Punctured accumulation and finiteness on compact intervals

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-contact-bounded_samples"></a>[`Unified.Contact.bounded_samples`](formal/Unified/AccumulationSets.lean#L14) | [AccumulationSets.lean · L14](formal/Unified/AccumulationSets.lean#L14) |
| <a id="proof-unified-contact-accumulation_mono"></a>[`Unified.Contact.accumulation_mono`](formal/Unified/AccumulationSets.lean#L19) | [AccumulationSets.lean · L19](formal/Unified/AccumulationSets.lean#L19) |
| <a id="proof-unified-contact-propagates"></a>[`Unified.Contact.propagates`](formal/Unified/AccumulationSets.lean#L24) | [AccumulationSets.lean · L24](formal/Unified/AccumulationSets.lean#L24) |
| <a id="proof-unified-contact-locally_finite"></a>[`Unified.Contact.locally_finite`](formal/Unified/AccumulationSets.lean#L43) | [AccumulationSets.lean · L43](formal/Unified/AccumulationSets.lean#L43) |

### [AnalyticStates](formal/Unified/AnalyticStates.lean)

联合读数与厄米条件的解析延拓 · Joint readings and analytic propagation of Hermiticity

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-contact-read_iff"></a>[`Unified.Contact.read_iff`](formal/Unified/AnalyticStates.lean#L20) | [AnalyticStates.lean · L20](formal/Unified/AnalyticStates.lean#L20) |
| <a id="proof-unified-contact-hermitian_global"></a>[`Unified.Contact.hermitian_global`](formal/Unified/AnalyticStates.lean#L30) | [AnalyticStates.lean · L30](formal/Unified/AnalyticStates.lean#L30) |
| <a id="proof-unified-contact-trace_global"></a>[`Unified.Contact.trace_global`](formal/Unified/AnalyticStates.lean#L42) | [AnalyticStates.lean · L42](formal/Unified/AnalyticStates.lean#L42) |
| <a id="proof-unified-contact-natural_analytic"></a>[`Unified.Contact.natural_analytic`](formal/Unified/AnalyticStates.lean#L51) | [AnalyticStates.lean · L51](formal/Unified/AnalyticStates.lean#L51) |

### [ReadingPropagation](formal/Unified/ReadingPropagation.lean)

沿实轴延拓合法性与解析读数 · Propagating validity and an analytic reading along the line

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-contact-fit_iff"></a>[`Unified.Contact.fit_iff`](formal/Unified/ReadingPropagation.lean#L17) | [ReadingPropagation.lean · L17](formal/Unified/ReadingPropagation.lean#L17) |
| <a id="proof-unified-contact-open_profile"></a>[`Unified.Contact.open_profile`](formal/Unified/ReadingPropagation.lean#L38) | [ReadingPropagation.lean · L38](formal/Unified/ReadingPropagation.lean#L38) |
| <a id="proof-unified-contact-profile"></a>[`Unified.Contact.profile`](formal/Unified/ReadingPropagation.lean#L50) | [ReadingPropagation.lean · L50](formal/Unified/ReadingPropagation.lean#L50) |
| <a id="proof-unified-contact-level"></a>[`Unified.Contact.level`](formal/Unified/ReadingPropagation.lean#L55) | [ReadingPropagation.lean · L55](formal/Unified/ReadingPropagation.lean#L55) |

### [PartialOrbit](formal/Unified/PartialOrbit.lean)

单个合法熵水平与全轴刚性的精确关系 · Exact relation between a valid entropy level and global rigidity

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-contact-constant_of_rigid"></a>[`Unified.Contact.constant_of_rigid`](formal/Unified/PartialOrbit.lean#L25) | [PartialOrbit.lean · L25](formal/Unified/PartialOrbit.lean#L25) |
| <a id="proof-unified-contact-at_limit"></a>[`Unified.Contact.at_limit`](formal/Unified/PartialOrbit.lean#L32) | [PartialOrbit.lean · L32](formal/Unified/PartialOrbit.lean#L32) |
| <a id="proof-unified-contact-accumulation_iff"></a>[`Unified.Contact.accumulation_iff`](formal/Unified/PartialOrbit.lean#L39) | [PartialOrbit.lean · L39](formal/Unified/PartialOrbit.lean#L39) |
| <a id="proof-unified-contact-rigid_iff"></a>[`Unified.Contact.rigid_iff`](formal/Unified/PartialOrbit.lean#L47) | [PartialOrbit.lean · L47](formal/Unified/PartialOrbit.lean#L47) |
| <a id="proof-unified-contact-finite_hits"></a>[`Unified.Contact.finite_hits`](formal/Unified/PartialOrbit.lean#L55) | [PartialOrbit.lean · L55](formal/Unified/PartialOrbit.lean#L55) |
| <a id="proof-unified-contact-bounded_test"></a>[`Unified.Contact.bounded_test`](formal/Unified/PartialOrbit.lean#L59) | [PartialOrbit.lean · L59](formal/Unified/PartialOrbit.lean#L59) |

### [WindowFlow](formal/Unified/WindowFlow.lean)

区间方程的指数解与含端点的唯一性 · Exponential solutions and uniqueness including interval endpoints

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-window-through_initial"></a>[`Unified.Window.through_initial`](formal/Unified/WindowFlow.lean#L26) | [WindowFlow.lean · L26](formal/Unified/WindowFlow.lean#L26) |
| <a id="proof-unified-window-through_follows"></a>[`Unified.Window.through_follows`](formal/Unified/WindowFlow.lean#L30) | [WindowFlow.lean · L30](formal/Unified/WindowFlow.lean#L30) |
| <a id="proof-unified-window-unique_at"></a>[`Unified.Window.unique_at`](formal/Unified/WindowFlow.lean#L35) | [WindowFlow.lean · L35](formal/Unified/WindowFlow.lean#L35) |
| <a id="proof-unified-window-solves-restrict"></a>[`Unified.Window.Solves.restrict`](formal/Unified/WindowFlow.lean#L44) | [WindowFlow.lean · L44](formal/Unified/WindowFlow.lean#L44) |
| <a id="proof-unified-window-solves-segment"></a>[`Unified.Window.Solves.segment`](formal/Unified/WindowFlow.lean#L48) | [WindowFlow.lean · L48](formal/Unified/WindowFlow.lean#L48) |
| <a id="proof-unified-window-solves-pair"></a>[`Unified.Window.Solves.pair`](formal/Unified/WindowFlow.lean#L62) | [WindowFlow.lean · L62](formal/Unified/WindowFlow.lean#L62) |
| <a id="proof-unified-window-solves-agree"></a>[`Unified.Window.Solves.agree`](formal/Unified/WindowFlow.lean#L68) | [WindowFlow.lean · L68](formal/Unified/WindowFlow.lean#L68) |
| <a id="proof-unified-window-solves-extend"></a>[`Unified.Window.Solves.extend`](formal/Unified/WindowFlow.lean#L78) | [WindowFlow.lean · L78](formal/Unified/WindowFlow.lean#L78) |
| <a id="proof-unified-window-solves-unique"></a>[`Unified.Window.Solves.unique`](formal/Unified/WindowFlow.lean#L82) | [WindowFlow.lean · L82](formal/Unified/WindowFlow.lean#L82) |

### [DriftSamples](formal/Unified/DriftSamples.lean)

在有聚点的时刻检验谱块速度迹 · Testing block velocity traces at accumulating times

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-contact-rigid_of_spectrum"></a>[`Unified.Contact.rigid_of_spectrum`](formal/Unified/DriftSamples.lean#L19) | [DriftSamples.lean · L19](formal/Unified/DriftSamples.lean#L19) |
| <a id="proof-unified-contact-stationary_at"></a>[`Unified.Contact.stationary_at`](formal/Unified/DriftSamples.lean#L34) | [DriftSamples.lean · L34](formal/Unified/DriftSamples.lean#L34) |
| <a id="proof-unified-contact-constant_moments"></a>[`Unified.Contact.constant_moments`](formal/Unified/DriftSamples.lean#L42) | [DriftSamples.lean · L42](formal/Unified/DriftSamples.lean#L42) |
| <a id="proof-unified-contact-drift_limit"></a>[`Unified.Contact.drift_limit`](formal/Unified/DriftSamples.lean#L60) | [DriftSamples.lean · L60](formal/Unified/DriftSamples.lean#L60) |
| <a id="proof-unified-contact-stationary_iff"></a>[`Unified.Contact.stationary_iff`](formal/Unified/DriftSamples.lean#L70) | [DriftSamples.lean · L70](formal/Unified/DriftSamples.lean#L70) |

### [WindowSamples](formal/Unified/WindowSamples.lean)

局部解的等熵采样与零漂移采样 · Entropy and zero-drift samples on a local solution

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-window-interior_samples"></a>[`Unified.Window.interior_samples`](formal/Unified/WindowSamples.lean#L17) | [WindowSamples.lean · L17](formal/Unified/WindowSamples.lean#L17) |
| <a id="proof-unified-window-interval_samples"></a>[`Unified.Window.interval_samples`](formal/Unified/WindowSamples.lean#L24) | [WindowSamples.lean · L24](formal/Unified/WindowSamples.lean#L24) |
| <a id="proof-unified-window-solves-of_global"></a>[`Unified.Window.Solves.of_global`](formal/Unified/WindowSamples.lean#L28) | [WindowSamples.lean · L28](formal/Unified/WindowSamples.lean#L28) |
| <a id="proof-unified-window-independent"></a>[`Unified.Window.independent`](formal/Unified/WindowSamples.lean#L31) | [WindowSamples.lean · L31](formal/Unified/WindowSamples.lean#L31) |
| <a id="proof-unified-window-solves-drift"></a>[`Unified.Window.Solves.drift`](formal/Unified/WindowSamples.lean#L39) | [WindowSamples.lean · L39](formal/Unified/WindowSamples.lean#L39) |
| <a id="proof-unified-window-solves-from_samples"></a>[`Unified.Window.Solves.from_samples`](formal/Unified/WindowSamples.lean#L51) | [WindowSamples.lean · L51](formal/Unified/WindowSamples.lean#L51) |
| <a id="proof-unified-window-solves-bounded"></a>[`Unified.Window.Solves.bounded`](formal/Unified/WindowSamples.lean#L60) | [WindowSamples.lean · L60](formal/Unified/WindowSamples.lean#L60) |
| <a id="proof-unified-window-solves-constant"></a>[`Unified.Window.Solves.constant`](formal/Unified/WindowSamples.lean#L65) | [WindowSamples.lean · L65](formal/Unified/WindowSamples.lean#L65) |

### [WindowEquivalence](formal/Unified/WindowEquivalence.lean)

区间上的等谱、等熵与预测增益 · Isospectrality, entropy and prediction gain on an interval

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-window-iso_of_extension"></a>[`Unified.Window.iso_of_extension`](formal/Unified/WindowEquivalence.lean#L25) | [WindowEquivalence.lean · L25](formal/Unified/WindowEquivalence.lean#L25) |
| <a id="proof-unified-window-closed_interval"></a>[`Unified.Window.closed_interval`](formal/Unified/WindowEquivalence.lean#L35) | [WindowEquivalence.lean · L35](formal/Unified/WindowEquivalence.lean#L35) |
| <a id="proof-unified-window-quiet_extension"></a>[`Unified.Window.quiet_extension`](formal/Unified/WindowEquivalence.lean#L39) | [WindowEquivalence.lean · L39](formal/Unified/WindowEquivalence.lean#L39) |
| <a id="proof-unified-window-readings"></a>[`Unified.Window.readings`](formal/Unified/WindowEquivalence.lean#L58) | [WindowEquivalence.lean · L58](formal/Unified/WindowEquivalence.lean#L58) |
| <a id="proof-unified-window-extended"></a>[`Unified.Window.extended`](formal/Unified/WindowEquivalence.lean#L63) | [WindowEquivalence.lean · L63](formal/Unified/WindowEquivalence.lean#L63) |
| <a id="proof-unified-window-equivalences"></a>[`Unified.Window.equivalences`](formal/Unified/WindowEquivalence.lean#L70) | [WindowEquivalence.lean · L70](formal/Unified/WindowEquivalence.lean#L70) |

### [WindowTotals](formal/Unified/WindowTotals.lean)

区间全态、群平均与称序和 · Whole states, group averages and symmetry–order sums on intervals

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-window-source_samples"></a>[`Unified.Window.source_samples`](formal/Unified/WindowTotals.lean#L16) | [WindowTotals.lean · L16](formal/Unified/WindowTotals.lean#L16) |
| <a id="proof-unified-window-matching_bits"></a>[`Unified.Window.matching_bits`](formal/Unified/WindowTotals.lean#L25) | [WindowTotals.lean · L25](formal/Unified/WindowTotals.lean#L25) |
| <a id="proof-unified-window-bits_samples"></a>[`Unified.Window.bits_samples`](formal/Unified/WindowTotals.lean#L31) | [WindowTotals.lean · L31](formal/Unified/WindowTotals.lean#L31) |
| <a id="proof-unified-window-compact_samples"></a>[`Unified.Window.compact_samples`](formal/Unified/WindowTotals.lean#L44) | [WindowTotals.lean · L44](formal/Unified/WindowTotals.lean#L44) |

### [RankContact](formal/Unified/RankContact.lean)

用零分支识别局部恒秩 · Detecting locally constant rank by zero labels

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-contact-active_count"></a>[`Unified.Contact.active_count`](formal/Unified/RankContact.lean#L15) | [RankContact.lean · L15](formal/Unified/RankContact.lean#L15) |
| <a id="proof-unified-contact-rank_slots"></a>[`Unified.Contact.rank_slots`](formal/Unified/RankContact.lean#L22) | [RankContact.lean · L22](formal/Unified/RankContact.lean#L22) |
| <a id="proof-unified-contact-rank_near"></a>[`Unified.Contact.rank_near`](formal/Unified/RankContact.lean#L27) | [RankContact.lean · L27](formal/Unified/RankContact.lean#L27) |
| <a id="proof-unified-contact-fixed_slots"></a>[`Unified.Contact.fixed_slots`](formal/Unified/RankContact.lean#L45) | [RankContact.lean · L45](formal/Unified/RankContact.lean#L45) |

### [RankProfile](formal/Unified/RankProfile.lean)

熵解析与恒秩的双向判据 · Equivalence of analytic entropy and locally constant rank

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-contact-analytic_of_rank"></a>[`Unified.Contact.analytic_of_rank`](formal/Unified/RankProfile.lean#L14) | [RankProfile.lean · L14](formal/Unified/RankProfile.lean#L14) |
| <a id="proof-unified-contact-analytic_iff_rank"></a>[`Unified.Contact.analytic_iff_rank`](formal/Unified/RankProfile.lean#L42) | [RankProfile.lean · L42](formal/Unified/RankProfile.lean#L42) |
| <a id="proof-unified-contact-profile_iff_rank"></a>[`Unified.Contact.profile_iff_rank`](formal/Unified/RankProfile.lean#L48) | [RankProfile.lean · L48](formal/Unified/RankProfile.lean#L48) |

### [PairedStates](formal/Unified/PairedStates.lean)

有界复坐标的正定态嵌入 · Embedding bounded complex coordinates in positive states

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-sampling-modulus"></a>[`Unified.Sampling.modulus`](formal/Unified/PairedStates.lean#L23) | [PairedStates.lean · L23](formal/Unified/PairedStates.lean#L23) |
| <a id="proof-unified-sampling-semipositive"></a>[`Unified.Sampling.semipositive`](formal/Unified/PairedStates.lean#L27) | [PairedStates.lean · L27](formal/Unified/PairedStates.lean#L27) |
| <a id="proof-unified-sampling-block_trace"></a>[`Unified.Sampling.block_trace`](formal/Unified/PairedStates.lean#L39) | [PairedStates.lean · L39](formal/Unified/PairedStates.lean#L39) |
| <a id="proof-unified-sampling-coordinate"></a>[`Unified.Sampling.coordinate`](formal/Unified/PairedStates.lean#L42) | [PairedStates.lean · L42](formal/Unified/PairedStates.lean#L42) |
| <a id="proof-unified-sampling-scale_pos"></a>[`Unified.Sampling.scale_pos`](formal/Unified/PairedStates.lean#L49) | [PairedStates.lean · L49](formal/Unified/PairedStates.lean#L49) |
| <a id="proof-unified-sampling-positive"></a>[`Unified.Sampling.positive`](formal/Unified/PairedStates.lean#L54) | [PairedStates.lean · L54](formal/Unified/PairedStates.lean#L54) |
| <a id="proof-unified-sampling-valid"></a>[`Unified.Sampling.valid`](formal/Unified/PairedStates.lean#L57) | [PairedStates.lean · L57](formal/Unified/PairedStates.lean#L57) |

### [PairedDynamics](formal/Unified/PairedDynamics.lean)

从右上块提取坐标并填回速度 · Extracting upper-right coordinates and restoring velocities

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-sampling-affine"></a>[`Unified.Sampling.affine`](formal/Unified/PairedDynamics.lean#L30) | [PairedDynamics.lean · L30](formal/Unified/PairedDynamics.lean#L30) |
| <a id="proof-unified-sampling-evolution"></a>[`Unified.Sampling.evolution`](formal/Unified/PairedDynamics.lean#L38) | [PairedDynamics.lean · L38](formal/Unified/PairedDynamics.lean#L38) |

### [PairedSpectrum](formal/Unified/PairedSpectrum.lean)

逐坐标相位变化下的谱不变性 · Spectral invariance under coordinate phases

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-sampling-inv_phase"></a>[`Unified.Sampling.inv_phase`](formal/Unified/PairedSpectrum.lean#L15) | [PairedSpectrum.lean · L15](formal/Unified/PairedSpectrum.lean#L15) |
| <a id="proof-unified-sampling-turn_left"></a>[`Unified.Sampling.turn_left`](formal/Unified/PairedSpectrum.lean#L19) | [PairedSpectrum.lean · L19](formal/Unified/PairedSpectrum.lean#L19) |
| <a id="proof-unified-sampling-turn_right"></a>[`Unified.Sampling.turn_right`](formal/Unified/PairedSpectrum.lean#L24) | [PairedSpectrum.lean · L24](formal/Unified/PairedSpectrum.lean#L24) |
| <a id="proof-unified-sampling-turn_side"></a>[`Unified.Sampling.turn_side`](formal/Unified/PairedSpectrum.lean#L33) | [PairedSpectrum.lean · L33](formal/Unified/PairedSpectrum.lean#L33) |
| <a id="proof-unified-sampling-transform"></a>[`Unified.Sampling.transform`](formal/Unified/PairedSpectrum.lean#L42) | [PairedSpectrum.lean · L42](formal/Unified/PairedSpectrum.lean#L42) |
| <a id="proof-unified-sampling-phases"></a>[`Unified.Sampling.phases`](formal/Unified/PairedSpectrum.lean#L48) | [PairedSpectrum.lean · L48](formal/Unified/PairedSpectrum.lean#L48) |

### [PairedPurity](formal/Unified/PairedPurity.lean)

分块态的纯度和坐标模平方 · Purity and squared coordinate moduli in the block states

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-sampling-side_square"></a>[`Unified.Sampling.side_square`](formal/Unified/PairedPurity.lean#L13) | [PairedPurity.lean · L13](formal/Unified/PairedPurity.lean#L13) |
| <a id="proof-unified-sampling-purity"></a>[`Unified.Sampling.purity`](formal/Unified/PairedPurity.lean#L22) | [PairedPurity.lean · L22](formal/Unified/PairedPurity.lean#L22) |
| <a id="proof-unified-sampling-necessary"></a>[`Unified.Sampling.necessary`](formal/Unified/PairedPurity.lean#L36) | [PairedPurity.lean · L36](formal/Unified/PairedPurity.lean#L36) |

### [ObservationBlock](formal/Unified/ObservationBlock.lean)

在线性方程中附加一个观测坐标 · Appending a linear observation to a system

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-sampling-forget"></a>[`Unified.Sampling.forget`](formal/Unified/ObservationBlock.lean#L27) | [ObservationBlock.lean · L27](formal/Unified/ObservationBlock.lean#L27) |
| <a id="proof-unified-sampling-at_zero"></a>[`Unified.Sampling.at_zero`](formal/Unified/ObservationBlock.lean#L29) | [ObservationBlock.lean · L29](formal/Unified/ObservationBlock.lean#L29) |
| <a id="proof-unified-sampling-derivative"></a>[`Unified.Sampling.derivative`](formal/Unified/ObservationBlock.lean#L38) | [ObservationBlock.lean · L38](formal/Unified/ObservationBlock.lean#L38) |
| <a id="proof-unified-sampling-exact_zero"></a>[`Unified.Sampling.exact_zero`](formal/Unified/ObservationBlock.lean#L43) | [ObservationBlock.lean · L43](formal/Unified/ObservationBlock.lean#L43) |
| <a id="proof-unified-sampling-dynamics"></a>[`Unified.Sampling.dynamics`](formal/Unified/ObservationBlock.lean#L55) | [ObservationBlock.lean · L55](formal/Unified/ObservationBlock.lean#L55) |
| <a id="proof-unified-sampling-bounds"></a>[`Unified.Sampling.bounds`](formal/Unified/ObservationBlock.lean#L62) | [ObservationBlock.lean · L62](formal/Unified/ObservationBlock.lean#L62) |
| <a id="proof-unified-sampling-definite"></a>[`Unified.Sampling.definite`](formal/Unified/ObservationBlock.lean#L68) | [ObservationBlock.lean · L68](formal/Unified/ObservationBlock.lean#L68) |

### [ObservationHits](formal/Unified/ObservationHits.lean)

二重零点处与参考解匹配状态和速度 · Matching the state and reference velocity at double zeros

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-sampling-ratio"></a>[`Unified.Sampling.ratio`](formal/Unified/ObservationHits.lean#L17) | [ObservationHits.lean · L17](formal/Unified/ObservationHits.lean#L17) |
| <a id="proof-unified-sampling-reference"></a>[`Unified.Sampling.reference`](formal/Unified/ObservationHits.lean#L31) | [ObservationHits.lean · L31](formal/Unified/ObservationHits.lean#L31) |
| <a id="proof-unified-sampling-equal_velocity"></a>[`Unified.Sampling.equal_velocity`](formal/Unified/ObservationHits.lean#L42) | [ObservationHits.lean · L42](formal/Unified/ObservationHits.lean#L42) |
| <a id="proof-unified-sampling-tangency"></a>[`Unified.Sampling.tangency`](formal/Unified/ObservationHits.lean#L54) | [ObservationHits.lean · L54](formal/Unified/ObservationHits.lean#L54) |

### [ObservationFailure](formal/Unified/ObservationFailure.lean)

相同样本数据与不同刚性的见证 · Witnesses with identical sample data and different rigidity

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-sampling-distinct"></a>[`Unified.Sampling.distinct`](formal/Unified/ObservationFailure.lean#L17) | [ObservationFailure.lean · L17](formal/Unified/ObservationFailure.lean#L17) |
| <a id="proof-unified-sampling-witness"></a>[`Unified.Sampling.witness`](formal/Unified/ObservationFailure.lean#L35) | [ObservationFailure.lean · L35](formal/Unified/ObservationFailure.lean#L35) |

### [HarmonicClock](formal/Unified/HarmonicClock.lean)

有限个指数谐波的线性方程 · Linear equation for finitely many exponential harmonics

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-sampling-unit_norm"></a>[`Unified.Sampling.unit_norm`](formal/Unified/HarmonicClock.lean#L16) | [HarmonicClock.lean · L16](formal/Unified/HarmonicClock.lean#L16) |
| <a id="proof-unified-sampling-unit_deriv"></a>[`Unified.Sampling.unit_deriv`](formal/Unified/HarmonicClock.lean#L18) | [HarmonicClock.lean · L18](formal/Unified/HarmonicClock.lean#L18) |
| <a id="proof-unified-sampling-clock_norm"></a>[`Unified.Sampling.clock_norm`](formal/Unified/HarmonicClock.lean#L25) | [HarmonicClock.lean · L25](formal/Unified/HarmonicClock.lean#L25) |
| <a id="proof-unified-sampling-clock_deriv"></a>[`Unified.Sampling.clock_deriv`](formal/Unified/HarmonicClock.lean#L36) | [HarmonicClock.lean · L36](formal/Unified/HarmonicClock.lean#L36) |
| <a id="proof-unified-sampling-unit_infinite"></a>[`Unified.Sampling.unit_infinite`](formal/Unified/HarmonicClock.lean#L49) | [HarmonicClock.lean · L49](formal/Unified/HarmonicClock.lean#L49) |

### [HarmonicPolynomial](formal/Unified/HarmonicPolynomial.lean)

带归一化的多项式读出与二重零点 · Normalized polynomial observations and double roots

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-sampling-normalizer_pos"></a>[`Unified.Sampling.normalizer_pos`](formal/Unified/HarmonicPolynomial.lean#L18) | [HarmonicPolynomial.lean · L18](formal/Unified/HarmonicPolynomial.lean#L18) |
| <a id="proof-unified-sampling-observe_eq"></a>[`Unified.Sampling.observe_eq`](formal/Unified/HarmonicPolynomial.lean#L31) | [HarmonicPolynomial.lean · L31](formal/Unified/HarmonicPolynomial.lean#L31) |
| <a id="proof-unified-sampling-observe_bound"></a>[`Unified.Sampling.observe_bound`](formal/Unified/HarmonicPolynomial.lean#L37) | [HarmonicPolynomial.lean · L37](formal/Unified/HarmonicPolynomial.lean#L37) |
| <a id="proof-unified-sampling-polynomial_deriv"></a>[`Unified.Sampling.polynomial_deriv`](formal/Unified/HarmonicPolynomial.lean#L45) | [HarmonicPolynomial.lean · L45](formal/Unified/HarmonicPolynomial.lean#L45) |
| <a id="proof-unified-sampling-zero_jet"></a>[`Unified.Sampling.zero_jet`](formal/Unified/HarmonicPolynomial.lean#L51) | [HarmonicPolynomial.lean · L51](formal/Unified/HarmonicPolynomial.lean#L51) |

### [FiniteSchedule](formal/Unified/FiniteSchedule.lean)

任意有限相位集的反例与维数 · Counterexamples for finite phase sets and their dimensions

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-sampling-roots_test"></a>[`Unified.Sampling.roots_test`](formal/Unified/FiniteSchedule.lean#L18) | [FiniteSchedule.lean · L18](formal/Unified/FiniteSchedule.lean#L18) |
| <a id="proof-unified-sampling-degree_count"></a>[`Unified.Sampling.degree_count`](formal/Unified/FiniteSchedule.lean#L22) | [FiniteSchedule.lean · L22](formal/Unified/FiniteSchedule.lean#L22) |
| <a id="proof-unified-sampling-dimension_count"></a>[`Unified.Sampling.dimension_count`](formal/Unified/FiniteSchedule.lean#L28) | [FiniteSchedule.lean · L28](formal/Unified/FiniteSchedule.lean#L28) |
| <a id="proof-unified-sampling-phases_counter"></a>[`Unified.Sampling.phases_counter`](formal/Unified/FiniteSchedule.lean#L32) | [FiniteSchedule.lean · L32](formal/Unified/FiniteSchedule.lean#L32) |
| <a id="proof-unified-sampling-finite_counter"></a>[`Unified.Sampling.finite_counter`](formal/Unified/FiniteSchedule.lean#L48) | [FiniteSchedule.lean · L48](formal/Unified/FiniteSchedule.lean#L48) |
| <a id="proof-unified-sampling-empty_counter"></a>[`Unified.Sampling.empty_counter`](formal/Unified/FiniteSchedule.lean#L58) | [FiniteSchedule.lean · L58](formal/Unified/FiniteSchedule.lean#L58) |

### [ExactSampling](formal/Unified/ExactSampling.lean)

维数不限时有界采样的三个充要条件 · Three exact bounded-sampling tests across dimensions

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-sampling-entropy_decides"></a>[`Unified.Sampling.entropy_decides`](formal/Unified/ExactSampling.lean#L37) | [ExactSampling.lean · L37](formal/Unified/ExactSampling.lean#L37) |
| <a id="proof-unified-sampling-drift_decides"></a>[`Unified.Sampling.drift_decides`](formal/Unified/ExactSampling.lean#L41) | [ExactSampling.lean · L41](formal/Unified/ExactSampling.lean#L41) |
| <a id="proof-unified-sampling-of_witness"></a>[`Unified.Sampling.of_witness`](formal/Unified/ExactSampling.lean#L45) | [ExactSampling.lean · L45](formal/Unified/ExactSampling.lean#L45) |
| <a id="proof-unified-sampling-together_infinite"></a>[`Unified.Sampling.together_infinite`](formal/Unified/ExactSampling.lean#L50) | [ExactSampling.lean · L50](formal/Unified/ExactSampling.lean#L50) |
| <a id="proof-unified-sampling-exact_bounded"></a>[`Unified.Sampling.exact_bounded`](formal/Unified/ExactSampling.lean#L57) | [ExactSampling.lean · L57](formal/Unified/ExactSampling.lean#L57) |
| <a id="proof-unified-sampling-failure_on_interval"></a>[`Unified.Sampling.failure_on_interval`](formal/Unified/ExactSampling.lean#L68) | [ExactSampling.lean · L68](formal/Unified/ExactSampling.lean#L68) |

### [PolynomialTests](formal/Unified/PolynomialTests.lean)

实坐标上的复系数多项式观测 · Complex polynomial observations of real coordinates

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-finitetests-linear"></a>[`Unified.FiniteTests.linear`](formal/Unified/PolynomialTests.lean#L23) | [PolynomialTests.lean · L23](formal/Unified/PolynomialTests.lean#L23) |
| <a id="proof-unified-finitetests-const"></a>[`Unified.FiniteTests.const`](formal/Unified/PolynomialTests.lean#L32) | [PolynomialTests.lean · L32](formal/Unified/PolynomialTests.lean#L32) |
| <a id="proof-unified-finitetests-poly-sub"></a>[`Unified.FiniteTests.Poly.sub`](formal/Unified/PolynomialTests.lean#L34) | [PolynomialTests.lean · L34](formal/Unified/PolynomialTests.lean#L34) |
| <a id="proof-unified-finitetests-poly-mul"></a>[`Unified.FiniteTests.Poly.mul`](formal/Unified/PolynomialTests.lean#L40) | [PolynomialTests.lean · L40](formal/Unified/PolynomialTests.lean#L40) |
| <a id="proof-unified-finitetests-poly_sum"></a>[`Unified.FiniteTests.poly_sum`](formal/Unified/PolynomialTests.lean#L46) | [PolynomialTests.lean · L46](formal/Unified/PolynomialTests.lean#L46) |
| <a id="proof-unified-finitetests-fixed"></a>[`Unified.FiniteTests.fixed`](formal/Unified/PolynomialTests.lean#L54) | [PolynomialTests.lean · L54](formal/Unified/PolynomialTests.lean#L54) |
| <a id="proof-unified-finitetests-step"></a>[`Unified.FiniteTests.step`](formal/Unified/PolynomialTests.lean#L56) | [PolynomialTests.lean · L56](formal/Unified/PolynomialTests.lean#L56) |

### [NoetherianTests](formal/Unified/NoetherianTests.lean)

由理想有限生成选出有限个时刻 · Selecting times by finite generation of an ideal

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-finitetests-select"></a>[`Unified.FiniteTests.select`](formal/Unified/NoetherianTests.lean#L15) | [NoetherianTests.lean · L15](formal/Unified/NoetherianTests.lean#L15) |
| <a id="proof-unified-finitetests-compress"></a>[`Unified.FiniteTests.compress`](formal/Unified/NoetherianTests.lean#L38) | [NoetherianTests.lean · L38](formal/Unified/NoetherianTests.lean#L38) |

### [MatrixTests](formal/Unified/MatrixTests.lean)

矩阵条目、伴随、幂与迹的多项式性 · Polynomial entries, adjoints, powers and traces

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-finitetests-vector-entries"></a>[`Unified.FiniteTests.Vector.entries`](formal/Unified/MatrixTests.lean#L19) | [MatrixTests.lean · L19](formal/Unified/MatrixTests.lean#L19) |
| <a id="proof-unified-finitetests-vector-adjoint"></a>[`Unified.FiniteTests.Vector.adjoint`](formal/Unified/MatrixTests.lean#L23) | [MatrixTests.lean · L23](formal/Unified/MatrixTests.lean#L23) |
| <a id="proof-unified-finitetests-entries-mul"></a>[`Unified.FiniteTests.Entries.mul`](formal/Unified/MatrixTests.lean#L31) | [MatrixTests.lean · L31](formal/Unified/MatrixTests.lean#L31) |
| <a id="proof-unified-finitetests-entries-pow"></a>[`Unified.FiniteTests.Entries.pow`](formal/Unified/MatrixTests.lean#L37) | [MatrixTests.lean · L37](formal/Unified/MatrixTests.lean#L37) |
| <a id="proof-unified-finitetests-entries-trace"></a>[`Unified.FiniteTests.Entries.trace`](formal/Unified/MatrixTests.lean#L44) | [MatrixTests.lean · L44](formal/Unified/MatrixTests.lean#L44) |
| <a id="proof-unified-finitetests-test_iff"></a>[`Unified.FiniteTests.test_iff`](formal/Unified/MatrixTests.lean#L52) | [MatrixTests.lean · L52](formal/Unified/MatrixTests.lean#L52) |
| <a id="proof-unified-finitetests-select_tests"></a>[`Unified.FiniteTests.select_tests`](formal/Unified/MatrixTests.lean#L62) | [MatrixTests.lean · L62](formal/Unified/MatrixTests.lean#L62) |

### [MomentTests](formal/Unified/MomentTests.lean)

完整复迹检验与谱的重数 · Full complex trace tests and spectral multiplicities

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-finitetests-drift_iff"></a>[`Unified.FiniteTests.drift_iff`](formal/Unified/MomentTests.lean#L18) | [MomentTests.lean · L18](formal/Unified/MomentTests.lean#L18) |
| <a id="proof-unified-finitetests-real_part"></a>[`Unified.FiniteTests.real_part`](formal/Unified/MomentTests.lean#L43) | [MomentTests.lean · L43](formal/Unified/MomentTests.lean#L43) |
| <a id="proof-unified-finitetests-matches_iff"></a>[`Unified.FiniteTests.matches_iff`](formal/Unified/MomentTests.lean#L47) | [MomentTests.lean · L47](formal/Unified/MomentTests.lean#L47) |
| <a id="proof-unified-finitetests-select_drift"></a>[`Unified.FiniteTests.select_drift`](formal/Unified/MomentTests.lean#L63) | [MomentTests.lean · L63](formal/Unified/MomentTests.lean#L63) |
| <a id="proof-unified-finitetests-select_spectrum"></a>[`Unified.FiniteTests.select_spectrum`](formal/Unified/MomentTests.lean#L71) | [MomentTests.lean · L71](formal/Unified/MomentTests.lean#L71) |

### [FiniteCertificate](formal/Unified/FiniteCertificate.lean)

有限样本同时判定谱匹配和零漂移 · Finite tests for spectral matching and zero drift

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-finitetests-all_matches"></a>[`Unified.FiniteTests.all_matches`](formal/Unified/FiniteCertificate.lean#L26) | [FiniteCertificate.lean · L26](formal/Unified/FiniteCertificate.lean#L26) |
| <a id="proof-unified-finitetests-matches_limit"></a>[`Unified.FiniteTests.matches_limit`](formal/Unified/FiniteCertificate.lean#L29) | [FiniteCertificate.lean · L29](formal/Unified/FiniteCertificate.lean#L29) |
| <a id="proof-unified-finitetests-finite_selection"></a>[`Unified.FiniteTests.finite_selection`](formal/Unified/FiniteCertificate.lean#L49) | [FiniteCertificate.lean · L49](formal/Unified/FiniteCertificate.lean#L49) |

### [StepParameters](formal/Unified/StepParameters.lean)

初值、生成元与两种转移的独立参数 · Initial data, generator and two independent transitions

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-finitetests-known"></a>[`Unified.FiniteTests.known`](formal/Unified/StepParameters.lean#L21) | [StepParameters.lean · L21](formal/Unified/StepParameters.lean#L21) |
| <a id="proof-unified-finitetests-poly_iterate"></a>[`Unified.FiniteTests.poly_iterate`](formal/Unified/StepParameters.lean#L31) | [StepParameters.lean · L31](formal/Unified/StepParameters.lean#L31) |
| <a id="proof-unified-finitetests-shifted"></a>[`Unified.FiniteTests.shifted`](formal/Unified/StepParameters.lean#L39) | [StepParameters.lean · L39](formal/Unified/StepParameters.lean#L39) |
| <a id="proof-unified-finitetests-finite_parameters"></a>[`Unified.FiniteTests.finite_parameters`](formal/Unified/StepParameters.lean#L54) | [StepParameters.lean · L54](formal/Unified/StepParameters.lean#L54) |
| <a id="proof-unified-finitetests-polynomial_sample"></a>[`Unified.FiniteTests.polynomial_sample`](formal/Unified/StepParameters.lean#L77) | [StepParameters.lean · L77](formal/Unified/StepParameters.lean#L77) |

### [FixedDimension](formal/Unified/FixedDimension.lean)

两步长格点与无理数小数部分采样 · Two-step grids and fractional parts of irrational multiples

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-finitetests-two_steps"></a>[`Unified.FiniteTests.two_steps`](formal/Unified/FixedDimension.lean#L21) | [FixedDimension.lean · L21](formal/Unified/FixedDimension.lean#L21) |
| <a id="proof-unified-finitetests-schedule_inj"></a>[`Unified.FiniteTests.schedule_inj`](formal/Unified/FixedDimension.lean#L40) | [FixedDimension.lean · L40](formal/Unified/FixedDimension.lean#L40) |
| <a id="proof-unified-finitetests-schedule_range"></a>[`Unified.FiniteTests.schedule_range`](formal/Unified/FixedDimension.lean#L49) | [FixedDimension.lean · L49](formal/Unified/FixedDimension.lean#L49) |
| <a id="proof-unified-finitetests-schedule_grid"></a>[`Unified.FiniteTests.schedule_grid`](formal/Unified/FixedDimension.lean#L55) | [FixedDimension.lean · L55](formal/Unified/FixedDimension.lean#L55) |
| <a id="proof-unified-finitetests-uniform"></a>[`Unified.FiniteTests.uniform`](formal/Unified/FixedDimension.lean#L65) | [FixedDimension.lean · L65](formal/Unified/FixedDimension.lean#L65) |

### [TestPrefix](formal/Unified/TestPrefix.lean)

平移缩放下统一的有限前缀 · One finite prefix under shifts and rescalings

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-finitetests-certificate-mono"></a>[`Unified.FiniteTests.Certificate.mono`](formal/Unified/TestPrefix.lean#L18) | [TestPrefix.lean · L18](formal/Unified/TestPrefix.lean#L18) |
| <a id="proof-unified-finitetests-surjective_clock"></a>[`Unified.FiniteTests.surjective_clock`](formal/Unified/TestPrefix.lean#L26) | [TestPrefix.lean · L26](formal/Unified/TestPrefix.lean#L26) |
| <a id="proof-unified-finitetests-rescale"></a>[`Unified.FiniteTests.rescale`](formal/Unified/TestPrefix.lean#L36) | [TestPrefix.lean · L36](formal/Unified/TestPrefix.lean#L36) |
| <a id="proof-unified-finitetests-prefix_bound"></a>[`Unified.FiniteTests.prefix_bound`](formal/Unified/TestPrefix.lean#L72) | [TestPrefix.lean · L72](formal/Unified/TestPrefix.lean#L72) |

### [WindowCertificate](formal/Unified/WindowCertificate.lean)

区间复验与低维标量替换 · Interval tests and scalar replacements in low dimension

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-finitetests-local_test"></a>[`Unified.FiniteTests.local_test`](formal/Unified/WindowCertificate.lean#L19) | [WindowCertificate.lean · L19](formal/Unified/WindowCertificate.lean#L19) |
| <a id="proof-unified-finitetests-small_readings"></a>[`Unified.FiniteTests.small_readings`](formal/Unified/WindowCertificate.lean#L43) | [WindowCertificate.lean · L43](formal/Unified/WindowCertificate.lean#L43) |

### [WindowExamples](formal/Unified/WindowExamples.lean)

同一短区间上的两类守恒反例 · Two failures of conservation on the same short interval

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-window-short_points"></a>[`Unified.Window.short_points`](formal/Unified/WindowExamples.lean#L19) | [WindowExamples.lean · L19](formal/Unified/WindowExamples.lean#L19) |
| <a id="proof-unified-window-prediction_only"></a>[`Unified.Window.prediction_only`](formal/Unified/WindowExamples.lean#L25) | [WindowExamples.lean · L25](formal/Unified/WindowExamples.lean#L25) |
| <a id="proof-unified-window-analytic_only"></a>[`Unified.Window.analytic_only`](formal/Unified/WindowExamples.lean#L33) | [WindowExamples.lean · L33](formal/Unified/WindowExamples.lean#L33) |

### [DirectionalZeros](formal/Unified/DirectionalZeros.lean)

解析零点沿直线的有限消失阶 · Finite order of analytic zeros along a line

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-incidence-jet"></a>[`Unified.Incidence.jet`](formal/Unified/DirectionalZeros.lean#L21) | [DirectionalZeros.lean · L21](formal/Unified/DirectionalZeros.lean#L21) |
| <a id="proof-unified-incidence-along_analytic"></a>[`Unified.Incidence.along_analytic`](formal/Unified/DirectionalZeros.lean#L26) | [DirectionalZeros.lean · L26](formal/Unified/DirectionalZeros.lean#L26) |
| <a id="proof-unified-incidence-along_succ"></a>[`Unified.Incidence.along_succ`](formal/Unified/DirectionalZeros.lean#L31) | [DirectionalZeros.lean · L31](formal/Unified/DirectionalZeros.lean#L31) |
| <a id="proof-unified-incidence-flat_line"></a>[`Unified.Incidence.flat_line`](formal/Unified/DirectionalZeros.lean#L37) | [DirectionalZeros.lean · L37](formal/Unified/DirectionalZeros.lean#L37) |
| <a id="proof-unified-incidence-regular"></a>[`Unified.Incidence.regular`](formal/Unified/DirectionalZeros.lean#L50) | [DirectionalZeros.lean · L50](formal/Unified/DirectionalZeros.lean#L50) |

### [RegularGraph](formal/Unified/RegularGraph.lean)

沿固定方向构造解析坐标与局部逆 · An analytic coordinate and local inverse in one direction

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-incidence-dual"></a>[`Unified.Incidence.dual`](formal/Unified/RegularGraph.lean#L18) | [RegularGraph.lean · L18](formal/Unified/RegularGraph.lean#L18) |
| <a id="proof-unified-incidence-new_value"></a>[`Unified.Incidence.new_value`](formal/Unified/RegularGraph.lean#L27) | [RegularGraph.lean · L27](formal/Unified/RegularGraph.lean#L27) |
| <a id="proof-unified-incidence-change_analytic"></a>[`Unified.Incidence.change_analytic`](formal/Unified/RegularGraph.lean#L31) | [RegularGraph.lean · L31](formal/Unified/RegularGraph.lean#L31) |
| <a id="proof-unified-incidence-change_deriv"></a>[`Unified.Incidence.change_deriv`](formal/Unified/RegularGraph.lean#L35) | [RegularGraph.lean · L35](formal/Unified/RegularGraph.lean#L35) |
| <a id="proof-unified-incidence-change_inverse"></a>[`Unified.Incidence.change_inverse`](formal/Unified/RegularGraph.lean#L54) | [RegularGraph.lean · L54](formal/Unified/RegularGraph.lean#L54) |

### [FiberChart](formal/Unified/FiberChart.lean)

在保持参数的变换中拉回孤立零点 · Pulling back isolated zeros while preserving parameters

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-incidence-isolated-mono"></a>[`Unified.Incidence.Isolated.mono`](formal/Unified/FiberChart.lean#L21) | [FiberChart.lean · L21](formal/Unified/FiberChart.lean#L21) |
| <a id="proof-unified-incidence-isolated-line"></a>[`Unified.Incidence.Isolated.line`](formal/Unified/FiberChart.lean#L25) | [FiberChart.lean · L25](formal/Unified/FiberChart.lean#L25) |
| <a id="proof-unified-incidence-pullback"></a>[`Unified.Incidence.pullback`](formal/Unified/FiberChart.lean#L38) | [FiberChart.lean · L38](formal/Unified/FiberChart.lean#L38) |

### [DimensionDrop](formal/Unified/DimensionDrop.lean)

将非参数变量限制到真子空间 · Restricting the remaining variables to a proper subspace

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-incidence-reduction"></a>[`Unified.Incidence.reduction`](formal/Unified/DimensionDrop.lean#L18) | [DimensionDrop.lean · L18](formal/Unified/DimensionDrop.lean#L18) |

### [IsolatedDimension](formal/Unified/IsolatedDimension.lean)

逐参数孤立的解析零点的豪斯多夫维数 · Hausdorff dimension of zeros isolated at fixed parameters

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-incidence-analytic_image"></a>[`Unified.Incidence.analytic_image`](formal/Unified/IsolatedDimension.lean#L18) | [IsolatedDimension.lean · L18](formal/Unified/IsolatedDimension.lean#L18) |
| <a id="proof-unified-incidence-isolated_bound"></a>[`Unified.Incidence.isolated_bound`](formal/Unified/IsolatedDimension.lean#L26) | [IsolatedDimension.lean · L26](formal/Unified/IsolatedDimension.lean#L26) |
| <a id="proof-unified-incidence-isolated-dimension"></a>[`Unified.Incidence.Isolated.dimension`](formal/Unified/IsolatedDimension.lean#L57) | [IsolatedDimension.lean · L57](formal/Unified/IsolatedDimension.lean#L57) |

### [FinitePowers](formal/Unified/FinitePowers.lean)

有限个幂和确定所有谱统计量 · Finitely many power sums determine spectral statistics

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-incidence-interpolate"></a>[`Unified.Incidence.interpolate`](formal/Unified/FinitePowers.lean#L10) | [FinitePowers.lean · L10](formal/Unified/FinitePowers.lean#L10) |
| <a id="proof-unified-incidence-bounded_polynomial"></a>[`Unified.Incidence.bounded_polynomial`](formal/Unified/FinitePowers.lean#L33) | [FinitePowers.lean · L33](formal/Unified/FinitePowers.lean#L33) |
| <a id="proof-unified-incidence-finite_powers"></a>[`Unified.Incidence.finite_powers`](formal/Unified/FinitePowers.lean#L42) | [FinitePowers.lean · L42](formal/Unified/FinitePowers.lean#L42) |

### [LogEquation](formal/Unified/LogEquation.lean)

用解析方程同时编码正谱与零谱 · Analytic equations encoding positive and zero levels

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-incidence-both_zero"></a>[`Unified.Incidence.both_zero`](formal/Unified/LogEquation.lean#L17) | [LogEquation.lean · L17](formal/Unified/LogEquation.lean#L17) |
| <a id="proof-unified-incidence-combine_zero"></a>[`Unified.Incidence.combine_zero`](formal/Unified/LogEquation.lean#L24) | [LogEquation.lean · L24](formal/Unified/LogEquation.lean#L24) |
| <a id="proof-unified-incidence-log_zero"></a>[`Unified.Incidence.log_zero`](formal/Unified/LogEquation.lean#L32) | [LogEquation.lean · L32](formal/Unified/LogEquation.lean#L32) |
| <a id="proof-unified-incidence-both_analytic"></a>[`Unified.Incidence.both_analytic`](formal/Unified/LogEquation.lean#L45) | [LogEquation.lean · L45](formal/Unified/LogEquation.lean#L45) |
| <a id="proof-unified-incidence-combine_analytic"></a>[`Unified.Incidence.combine_analytic`](formal/Unified/LogEquation.lean#L49) | [LogEquation.lean · L49](formal/Unified/LogEquation.lean#L49) |
| <a id="proof-unified-incidence-log_analytic"></a>[`Unified.Incidence.log_analytic`](formal/Unified/LogEquation.lean#L54) | [LogEquation.lean · L54](formal/Unified/LogEquation.lean#L54) |

### [ReadingEquation](formal/Unified/ReadingEquation.lean)

用谱与对数辅助变量刻画合法读数 · Characterizing valid readings with spectral and logarithmic data

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-incidence-complex_zero"></a>[`Unified.Incidence.complex_zero`](formal/Unified/ReadingEquation.lean#L21) | [ReadingEquation.lean · L21](formal/Unified/ReadingEquation.lean#L21) |
| <a id="proof-unified-incidence-adjoint_zero"></a>[`Unified.Incidence.adjoint_zero`](formal/Unified/ReadingEquation.lean#L29) | [ReadingEquation.lean · L29](formal/Unified/ReadingEquation.lean#L29) |
| <a id="proof-unified-incidence-moment_zero"></a>[`Unified.Incidence.moment_zero`](formal/Unified/ReadingEquation.lean#L46) | [ReadingEquation.lean · L46](formal/Unified/ReadingEquation.lean#L46) |
| <a id="proof-unified-incidence-residual_zero"></a>[`Unified.Incidence.residual_zero`](formal/Unified/ReadingEquation.lean#L54) | [ReadingEquation.lean · L54](formal/Unified/ReadingEquation.lean#L54) |
| <a id="proof-unified-incidence-sound"></a>[`Unified.Incidence.sound`](formal/Unified/ReadingEquation.lean#L59) | [ReadingEquation.lean · L59](formal/Unified/ReadingEquation.lean#L59) |
| <a id="proof-unified-incidence-complete"></a>[`Unified.Incidence.complete`](formal/Unified/ReadingEquation.lean#L76) | [ReadingEquation.lean · L76](formal/Unified/ReadingEquation.lean#L76) |

### [AnalyticResidual](formal/Unified/AnalyticResidual.lean)

验证观测方程的联合解析性 · Joint analyticity of the reading equations

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-incidence-analytic_entry"></a>[`Unified.Incidence.analytic_entry`](formal/Unified/AnalyticResidual.lean#L23) | [AnalyticResidual.lean · L23](formal/Unified/AnalyticResidual.lean#L23) |
| <a id="proof-unified-incidence-analytic_adjoint"></a>[`Unified.Incidence.analytic_adjoint`](formal/Unified/AnalyticResidual.lean#L28) | [AnalyticResidual.lean · L28](formal/Unified/AnalyticResidual.lean#L28) |
| <a id="proof-unified-incidence-analytic_moment"></a>[`Unified.Incidence.analytic_moment`](formal/Unified/AnalyticResidual.lean#L42) | [AnalyticResidual.lean · L42](formal/Unified/AnalyticResidual.lean#L42) |
| <a id="proof-unified-incidence-analytic_residual"></a>[`Unified.Incidence.analytic_residual`](formal/Unified/AnalyticResidual.lean#L51) | [AnalyticResidual.lean · L51](formal/Unified/AnalyticResidual.lean#L51) |

### [SamplingParameters](formal/Unified/SamplingParameters.lean)

解析矩阵流及多次观测的联合参数 · Joint parameters for a matrix flow and repeated observations

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-incidence-first"></a>[`Unified.Incidence.first`](formal/Unified/SamplingParameters.lean#L23) | [SamplingParameters.lean · L23](formal/Unified/SamplingParameters.lean#L23) |
| <a id="proof-unified-incidence-second"></a>[`Unified.Incidence.second`](formal/Unified/SamplingParameters.lean#L28) | [SamplingParameters.lean · L28](formal/Unified/SamplingParameters.lean#L28) |
| <a id="proof-unified-incidence-at_index"></a>[`Unified.Incidence.at_index`](formal/Unified/SamplingParameters.lean#L33) | [SamplingParameters.lean · L33](formal/Unified/SamplingParameters.lean#L33) |
| <a id="proof-unified-incidence-determined"></a>[`Unified.Incidence.determined`](formal/Unified/SamplingParameters.lean#L49) | [SamplingParameters.lean · L49](formal/Unified/SamplingParameters.lean#L49) |
| <a id="proof-unified-incidence-ode"></a>[`Unified.Incidence.ode`](formal/Unified/SamplingParameters.lean#L55) | [SamplingParameters.lean · L55](formal/Unified/SamplingParameters.lean#L55) |
| <a id="proof-unified-incidence-analytic_curve"></a>[`Unified.Incidence.analytic_curve`](formal/Unified/SamplingParameters.lean#L60) | [SamplingParameters.lean · L60](formal/Unified/SamplingParameters.lean#L60) |
| <a id="proof-unified-incidence-analytic_equation"></a>[`Unified.Incidence.analytic_equation`](formal/Unified/SamplingParameters.lean#L71) | [SamplingParameters.lean · L71](formal/Unified/SamplingParameters.lean#L71) |

### [IsolatedSamples](formal/Unified/IsolatedSamples.lean)

非刚性轨道上采样时刻与辅助解的孤立性 · Isolation of times and auxiliary data on nonrigid paths

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-incidence-separated"></a>[`Unified.Incidence.separated`](formal/Unified/IsolatedSamples.lean#L22) | [IsolatedSamples.lean · L22](formal/Unified/IsolatedSamples.lean#L22) |
| <a id="proof-unified-incidence-time_isolated"></a>[`Unified.Incidence.time_isolated`](formal/Unified/IsolatedSamples.lean#L31) | [IsolatedSamples.lean · L31](formal/Unified/IsolatedSamples.lean#L31) |
| <a id="proof-unified-incidence-isolated_fit"></a>[`Unified.Incidence.isolated_fit`](formal/Unified/IsolatedSamples.lean#L40) | [IsolatedSamples.lean · L40](formal/Unified/IsolatedSamples.lean#L40) |
| <a id="proof-unified-incidence-fits_iff"></a>[`Unified.Incidence.fits_iff`](formal/Unified/IsolatedSamples.lean#L68) | [IsolatedSamples.lean · L68](formal/Unified/IsolatedSamples.lean#L68) |
| <a id="proof-unified-incidence-isolated_incidence"></a>[`Unified.Incidence.isolated_incidence`](formal/Unified/IsolatedSamples.lean#L71) | [IsolatedSamples.lean · L71](formal/Unified/IsolatedSamples.lean#L71) |

### [ExceptionalTimes](formal/Unified/ExceptionalTimes.lean)

投影到例外时间组及初步维数界 · Projection to exceptional tuples and a first dimension bound

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-incidence-times_lip"></a>[`Unified.Incidence.times_lip`](formal/Unified/ExceptionalTimes.lean#L27) | [ExceptionalTimes.lean · L27](formal/Unified/ExceptionalTimes.lean#L27) |
| <a id="proof-unified-incidence-to_model"></a>[`Unified.Incidence.to_model`](formal/Unified/ExceptionalTimes.lean#L36) | [ExceptionalTimes.lean · L36](formal/Unified/ExceptionalTimes.lean#L36) |
| <a id="proof-unified-incidence-projection"></a>[`Unified.Incidence.projection`](formal/Unified/ExceptionalTimes.lean#L41) | [ExceptionalTimes.lean · L41](formal/Unified/ExceptionalTimes.lean#L41) |
| <a id="proof-unified-incidence-finite_model"></a>[`Unified.Incidence.finite_model`](formal/Unified/ExceptionalTimes.lean#L61) | [ExceptionalTimes.lean · L61](formal/Unified/ExceptionalTimes.lean#L61) |
| <a id="proof-unified-incidence-model_dimension"></a>[`Unified.Incidence.model_dimension`](formal/Unified/ExceptionalTimes.lean#L70) | [ExceptionalTimes.lean · L70](formal/Unified/ExceptionalTimes.lean#L70) |
| <a id="proof-unified-incidence-exceptional_dimension"></a>[`Unified.Incidence.exceptional_dimension`](formal/Unified/ExceptionalTimes.lean#L84) | [ExceptionalTimes.lean · L84](formal/Unified/ExceptionalTimes.lean#L84) |

### [GenericEntropy](formal/Unified/GenericEntropy.lean)

从维数界推出零测、稠密和区间判据 · Null sets, density and interval tests from dimension

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-incidence-thin"></a>[`Unified.Incidence.thin`](formal/Unified/GenericEntropy.lean#L27) | [GenericEntropy.lean · L27](formal/Unified/GenericEntropy.lean#L27) |
| <a id="proof-unified-incidence-generic"></a>[`Unified.Incidence.generic`](formal/Unified/GenericEntropy.lean#L31) | [GenericEntropy.lean · L31](formal/Unified/GenericEntropy.lean#L31) |
| <a id="proof-unified-incidence-succeeds"></a>[`Unified.Incidence.succeeds`](formal/Unified/GenericEntropy.lean#L44) | [GenericEntropy.lean · L44](formal/Unified/GenericEntropy.lean#L44) |
| <a id="proof-unified-incidence-succeeds_on"></a>[`Unified.Incidence.succeeds_on`](formal/Unified/GenericEntropy.lean#L49) | [GenericEntropy.lean · L49](formal/Unified/GenericEntropy.lean#L49) |
| <a id="proof-unified-incidence-almost_every"></a>[`Unified.Incidence.almost_every`](formal/Unified/GenericEntropy.lean#L60) | [GenericEntropy.lean · L60](formal/Unified/GenericEntropy.lean#L60) |
| <a id="proof-unified-incidence-in_open_sets"></a>[`Unified.Incidence.in_open_sets`](formal/Unified/GenericEntropy.lean#L71) | [GenericEntropy.lean · L71](formal/Unified/GenericEntropy.lean#L71) |

### [ScalarRecurrence](formal/Unified/ScalarRecurrence.lean)

凯莱–哈密顿递推与伴随系统 · Cayley–Hamilton recurrence and companion system

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-incidence-recurrence"></a>[`Unified.Incidence.recurrence`](formal/Unified/ScalarRecurrence.lean#L17) | [ScalarRecurrence.lean · L17](formal/Unified/ScalarRecurrence.lean#L17) |
| <a id="proof-unified-incidence-intertwine"></a>[`Unified.Incidence.intertwine`](formal/Unified/ScalarRecurrence.lean#L49) | [ScalarRecurrence.lean · L49](formal/Unified/ScalarRecurrence.lean#L49) |

### [ScalarResponse](formal/Unified/ScalarResponse.lean)

标量读数的解析参数化 · Analytic parametrization of scalar responses

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-incidence-advance_analytic"></a>[`Unified.Incidence.advance_analytic`](formal/Unified/ScalarResponse.lean#L38) | [ScalarResponse.lean · L38](formal/Unified/ScalarResponse.lean#L38) |
| <a id="proof-unified-incidence-scalar_analytic"></a>[`Unified.Incidence.scalar_analytic`](formal/Unified/ScalarResponse.lean#L53) | [ScalarResponse.lean · L53](formal/Unified/ScalarResponse.lean#L53) |
| <a id="proof-unified-incidence-scalar_solution"></a>[`Unified.Incidence.scalar_solution`](formal/Unified/ScalarResponse.lean#L60) | [ScalarResponse.lean · L60](formal/Unified/ScalarResponse.lean#L60) |
| <a id="proof-unified-incidence-scalar_representation"></a>[`Unified.Incidence.scalar_representation`](formal/Unified/ScalarResponse.lean#L72) | [ScalarResponse.lean · L72](formal/Unified/ScalarResponse.lean#L72) |

### [ScalarExceptions](formal/Unified/ScalarExceptions.lean)

固定标量水平的例外时间组 · Exceptional time tuples for a fixed scalar level

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-incidence-test_scalar_eq"></a>[`Unified.Incidence.test_scalar_eq`](formal/Unified/ScalarExceptions.lean#L27) | [ScalarExceptions.lean · L27](formal/Unified/ScalarExceptions.lean#L27) |
| <a id="proof-unified-incidence-scalar_isolated"></a>[`Unified.Incidence.scalar_isolated`](formal/Unified/ScalarExceptions.lean#L32) | [ScalarExceptions.lean · L32](formal/Unified/ScalarExceptions.lean#L32) |
| <a id="proof-unified-incidence-scalar_isolated_inc"></a>[`Unified.Incidence.scalar_isolated_inc`](formal/Unified/ScalarExceptions.lean#L43) | [ScalarExceptions.lean · L43](formal/Unified/ScalarExceptions.lean#L43) |
| <a id="proof-unified-incidence-scalar_bound"></a>[`Unified.Incidence.scalar_bound`](formal/Unified/ScalarExceptions.lean#L60) | [ScalarExceptions.lean · L60](formal/Unified/ScalarExceptions.lean#L60) |
| <a id="proof-unified-incidence-detect_constant"></a>[`Unified.Incidence.detect_constant`](formal/Unified/ScalarExceptions.lean#L71) | [ScalarExceptions.lean · L71](formal/Unified/ScalarExceptions.lean#L71) |

### [HermitianSpace](formal/Unified/HermitianSpace.lean)

厄米矩阵的实维数与线性坐标 · Real dimension and coordinates of the Hermitian space

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-incidence-hermpart_eq"></a>[`Unified.Incidence.hermPart_eq`](formal/Unified/HermitianSpace.lean#L36) | [HermitianSpace.lean · L36](formal/Unified/HermitianSpace.lean#L36) |
| <a id="proof-unified-incidence-join_bijective"></a>[`Unified.Incidence.join_bijective`](formal/Unified/HermitianSpace.lean#L50) | [HermitianSpace.lean · L50](formal/Unified/HermitianSpace.lean#L50) |
| <a id="proof-unified-incidence-herm_dimension"></a>[`Unified.Incidence.herm_dimension`](formal/Unified/HermitianSpace.lean#L78) | [HermitianSpace.lean · L78](formal/Unified/HermitianSpace.lean#L78) |

### [TraceSpace](formal/Unified/TraceSpace.lean)

无迹厄米空间与迹一解的速度 · Traceless Hermitian space and trace-one velocities

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-incidence-trh_omega"></a>[`Unified.Incidence.trH_omega`](formal/Unified/TraceSpace.lean#L34) | [TraceSpace.lean · L34](formal/Unified/TraceSpace.lean#L34) |
| <a id="proof-unified-incidence-tangent_dimension"></a>[`Unified.Incidence.tangent_dimension`](formal/Unified/TraceSpace.lean#L36) | [TraceSpace.lean · L36](formal/Unified/TraceSpace.lean#L36) |
| <a id="proof-unified-incidence-centered"></a>[`Unified.Incidence.centered`](formal/Unified/TraceSpace.lean#L54) | [TraceSpace.lean · L54](formal/Unified/TraceSpace.lean#L54) |
| <a id="proof-unified-incidence-tangent_velocity"></a>[`Unified.Incidence.tangent_velocity`](formal/Unified/TraceSpace.lean#L65) | [TraceSpace.lean · L65](formal/Unified/TraceSpace.lean#L65) |

### [AffineCoordinates](formal/Unified/AffineCoordinates.lean)

降维生成元及初值的坐标表示 · Coordinates for the reduced generator and initial value

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-incidence-recover"></a>[`Unified.Incidence.recover`](formal/Unified/AffineCoordinates.lean#L62) | [AffineCoordinates.lean · L62](formal/Unified/AffineCoordinates.lean#L62) |
| <a id="proof-unified-incidence-recover_velocity"></a>[`Unified.Incidence.recover_velocity`](formal/Unified/AffineCoordinates.lean#L66) | [AffineCoordinates.lean · L66](formal/Unified/AffineCoordinates.lean#L66) |

### [ReducedModel](formal/Unified/ReducedModel.lean)

迹一厄米解的降维表示及维数 · Reduced representations of trace-one Hermitian paths

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-incidence-reduced_solution"></a>[`Unified.Incidence.reduced_solution`](formal/Unified/ReducedModel.lean#L26) | [ReducedModel.lean · L26](formal/Unified/ReducedModel.lean#L26) |
| <a id="proof-unified-incidence-include_analytic"></a>[`Unified.Incidence.include_analytic`](formal/Unified/ReducedModel.lean#L42) | [ReducedModel.lean · L42](formal/Unified/ReducedModel.lean#L42) |
| <a id="proof-unified-incidence-reduced_dimension"></a>[`Unified.Incidence.reduced_dimension`](formal/Unified/ReducedModel.lean#L48) | [ReducedModel.lean · L48](formal/Unified/ReducedModel.lean#L48) |

### [AnalyticSubfamily](formal/Unified/AnalyticSubfamily.lean)

解析模型代入下的维数界 · Dimension bounds under analytic substitution

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-incidence-substitute_isolated"></a>[`Unified.Incidence.substitute_isolated`](formal/Unified/AnalyticSubfamily.lean#L28) | [AnalyticSubfamily.lean · L28](formal/Unified/AnalyticSubfamily.lean#L28) |
| <a id="proof-unified-incidence-restricted_bound"></a>[`Unified.Incidence.restricted_bound`](formal/Unified/AnalyticSubfamily.lean#L39) | [AnalyticSubfamily.lean · L39](formal/Unified/AnalyticSubfamily.lean#L39) |

### [AffineDetection](formal/Unified/AffineDetection.lean)

从样本恢复厄米性和迹一 · Recovering Hermiticity and unit trace from samples

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-incidence-size_eq"></a>[`Unified.Incidence.size_eq`](formal/Unified/AffineDetection.lean#L25) | [AffineDetection.lean · L25](formal/Unified/AffineDetection.lean#L25) |
| <a id="proof-unified-incidence-size_pos"></a>[`Unified.Incidence.size_pos`](formal/Unified/AffineDetection.lean#L31) | [AffineDetection.lean · L31](formal/Unified/AffineDetection.lean#L31) |
| <a id="proof-unified-incidence-defect_zero"></a>[`Unified.Incidence.defect_zero`](formal/Unified/AffineDetection.lean#L44) | [AffineDetection.lean · L44](formal/Unified/AffineDetection.lean#L44) |
| <a id="proof-unified-incidence-affine_of_samples"></a>[`Unified.Incidence.affine_of_samples`](formal/Unified/AffineDetection.lean#L51) | [AffineDetection.lean · L51](formal/Unified/AffineDetection.lean#L51) |

### [UniformEntropy](formal/Unified/UniformEntropy.lean)

未知生成元时的统一例外集 · Uniform exceptional set for unknown generators

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-incidence-threshold_eq"></a>[`Unified.Incidence.threshold_eq`](formal/Unified/UniformEntropy.lean#L26) | [UniformEntropy.lean · L26](formal/Unified/UniformEntropy.lean#L26) |
| <a id="proof-unified-incidence-bad_subset"></a>[`Unified.Incidence.bad_subset`](formal/Unified/UniformEntropy.lean#L34) | [UniformEntropy.lean · L34](formal/Unified/UniformEntropy.lean#L34) |
| <a id="proof-unified-incidence-uniform_dimension"></a>[`Unified.Incidence.uniform_dimension`](formal/Unified/UniformEntropy.lean#L49) | [UniformEntropy.lean · L49](formal/Unified/UniformEntropy.lean#L49) |
| <a id="proof-unified-incidence-null_dense"></a>[`Unified.Incidence.null_dense`](formal/Unified/UniformEntropy.lean#L67) | [UniformEntropy.lean · L67](formal/Unified/UniformEntropy.lean#L67) |
| <a id="proof-unified-incidence-uniform_generic"></a>[`Unified.Incidence.uniform_generic`](formal/Unified/UniformEntropy.lean#L77) | [UniformEntropy.lean · L77](formal/Unified/UniformEntropy.lean#L77) |

### [AnalyticFamily](formal/Unified/AnalyticFamily.lean)

解析参数族非恒零成员的采样 · Sampling nonzero members of analytic families

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-incidence-isolated_time"></a>[`Unified.Incidence.isolated_time`](formal/Unified/AnalyticFamily.lean#L23) | [AnalyticFamily.lean · L23](formal/Unified/AnalyticFamily.lean#L23) |
| <a id="proof-unified-incidence-family_bound"></a>[`Unified.Incidence.family_bound`](formal/Unified/AnalyticFamily.lean#L34) | [AnalyticFamily.lean · L34](formal/Unified/AnalyticFamily.lean#L34) |

### [FixedGenerator](formal/Unified/FixedGenerator.lean)

已知生成元时以合法时刻为参考 · Anchoring at a valid time with a known generator

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-incidence-fixed_analytic"></a>[`Unified.Incidence.fixed_analytic`](formal/Unified/FixedGenerator.lean#L32) | [FixedGenerator.lean · L32](formal/Unified/FixedGenerator.lean#L32) |
| <a id="proof-unified-incidence-fault_analytic"></a>[`Unified.Incidence.fault_analytic`](formal/Unified/FixedGenerator.lean#L38) | [FixedGenerator.lean · L38](formal/Unified/FixedGenerator.lean#L38) |
| <a id="proof-unified-incidence-from_anchor"></a>[`Unified.Incidence.from_anchor`](formal/Unified/FixedGenerator.lean#L48) | [FixedGenerator.lean · L48](formal/Unified/FixedGenerator.lean#L48) |
| <a id="proof-unified-incidence-affine_from_anchor"></a>[`Unified.Incidence.affine_from_anchor`](formal/Unified/FixedGenerator.lean#L59) | [FixedGenerator.lean · L59](formal/Unified/FixedGenerator.lean#L59) |

### [KnownBound](formal/Unified/KnownBound.lean)

固定生成元的例外集维数与有效性 · Exceptional dimension and effectiveness for a fixed generator

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-incidence-fixed_subset"></a>[`Unified.Incidence.fixed_subset`](formal/Unified/KnownBound.lean#L27) | [KnownBound.lean · L27](formal/Unified/KnownBound.lean#L27) |
| <a id="proof-unified-incidence-fixed_dimension"></a>[`Unified.Incidence.fixed_dimension`](formal/Unified/KnownBound.lean#L41) | [KnownBound.lean · L41](formal/Unified/KnownBound.lean#L41) |
| <a id="proof-unified-incidence-fixed_generic"></a>[`Unified.Incidence.fixed_generic`](formal/Unified/KnownBound.lean#L49) | [KnownBound.lean · L49](formal/Unified/KnownBound.lean#L49) |
| <a id="proof-unified-incidence-fixed_window"></a>[`Unified.Incidence.fixed_window`](formal/Unified/KnownBound.lean#L55) | [KnownBound.lean · L55](formal/Unified/KnownBound.lean#L55) |

### [DistinctGaps](formal/Unified/DistinctGaps.lean)

构造非零有向频差互异的频率 · Frequencies with distinct nonzero directed gaps

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-lower-separate"></a>[`Unified.Lower.separate`](formal/Unified/DistinctGaps.lean#L14) | [DistinctGaps.lean · L14](formal/Unified/DistinctGaps.lean#L14) |
| <a id="proof-unified-lower-unique_tone"></a>[`Unified.Lower.unique_tone`](formal/Unified/DistinctGaps.lean#L27) | [DistinctGaps.lean · L27](formal/Unified/DistinctGaps.lean#L27) |
| <a id="proof-unified-lower-unique_gap"></a>[`Unified.Lower.unique_gap`](formal/Unified/DistinctGaps.lean#L45) | [DistinctGaps.lean · L45](formal/Unified/DistinctGaps.lean#L45) |
| <a id="proof-unified-lower-nonzero_gap"></a>[`Unified.Lower.nonzero_gap`](formal/Unified/DistinctGaps.lean#L52) | [DistinctGaps.lean · L52](formal/Unified/DistinctGaps.lean#L52) |

### [WaveCoefficients](formal/Unified/WaveCoefficients.lean)

由复特征标线性无关性恢复系数 · Recovering coefficients by independence of complex characters

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-lower-wave_deriv"></a>[`Unified.Lower.wave_deriv`](formal/Unified/WaveCoefficients.lean#L14) | [WaveCoefficients.lean · L14](formal/Unified/WaveCoefficients.lean#L14) |
| <a id="proof-unified-lower-wave_zero"></a>[`Unified.Lower.wave_zero`](formal/Unified/WaveCoefficients.lean#L19) | [WaveCoefficients.lean · L19](formal/Unified/WaveCoefficients.lean#L19) |
| <a id="proof-unified-lower-wave_norm"></a>[`Unified.Lower.wave_norm`](formal/Unified/WaveCoefficients.lean#L21) | [WaveCoefficients.lean · L21](formal/Unified/WaveCoefficients.lean#L21) |
| <a id="proof-unified-lower-wave_add"></a>[`Unified.Lower.wave_add`](formal/Unified/WaveCoefficients.lean#L24) | [WaveCoefficients.lean · L24](formal/Unified/WaveCoefficients.lean#L24) |
| <a id="proof-unified-lower-wave_neg"></a>[`Unified.Lower.wave_neg`](formal/Unified/WaveCoefficients.lean#L27) | [WaveCoefficients.lean · L27](formal/Unified/WaveCoefficients.lean#L27) |
| <a id="proof-unified-lower-injective_character"></a>[`Unified.Lower.injective_character`](formal/Unified/WaveCoefficients.lean#L42) | [WaveCoefficients.lean · L42](formal/Unified/WaveCoefficients.lean#L42) |
| <a id="proof-unified-lower-coefficient"></a>[`Unified.Lower.coefficient`](formal/Unified/WaveCoefficients.lean#L53) | [WaveCoefficients.lean · L53](formal/Unified/WaveCoefficients.lean#L53) |

### [DiagonalFlow](formal/Unified/DiagonalFlow.lean)

对角相位流的速度和厄米性 · Velocity and Hermiticity of a diagonal phase flow

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-lower-spin_entry"></a>[`Unified.Lower.spin_entry`](formal/Unified/DiagonalFlow.lean#L24) | [DiagonalFlow.lean · L24](formal/Unified/DiagonalFlow.lean#L24) |
| <a id="proof-unified-lower-speed_entry"></a>[`Unified.Lower.speed_entry`](formal/Unified/DiagonalFlow.lean#L28) | [DiagonalFlow.lean · L28](formal/Unified/DiagonalFlow.lean#L28) |
| <a id="proof-unified-lower-spin_diag"></a>[`Unified.Lower.spin_diag`](formal/Unified/DiagonalFlow.lean#L32) | [DiagonalFlow.lean · L32](formal/Unified/DiagonalFlow.lean#L32) |
| <a id="proof-unified-lower-speed_diag"></a>[`Unified.Lower.speed_diag`](formal/Unified/DiagonalFlow.lean#L35) | [DiagonalFlow.lean · L35](formal/Unified/DiagonalFlow.lean#L35) |
| <a id="proof-unified-lower-speed_identity"></a>[`Unified.Lower.speed_identity`](formal/Unified/DiagonalFlow.lean#L42) | [DiagonalFlow.lean · L42](formal/Unified/DiagonalFlow.lean#L42) |
| <a id="proof-unified-lower-spin_hermitian"></a>[`Unified.Lower.spin_hermitian`](formal/Unified/DiagonalFlow.lean#L46) | [DiagonalFlow.lean · L46](formal/Unified/DiagonalFlow.lean#L46) |
| <a id="proof-unified-lower-spin_follows"></a>[`Unified.Lower.spin_follows`](formal/Unified/DiagonalFlow.lean#L54) | [DiagonalFlow.lean · L54](formal/Unified/DiagonalFlow.lean#L54) |

### [OffDiagonalSignal](formal/Unified/OffDiagonalSignal.lean)

非对角矩阵元给出的有界实信号 · A bounded real signal from off-diagonal entries

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-lower-total_eq"></a>[`Unified.Lower.total_eq`](formal/Unified/OffDiagonalSignal.lean#L17) | [OffDiagonalSignal.lean · L17](formal/Unified/OffDiagonalSignal.lean#L17) |
| <a id="proof-unified-lower-total_real"></a>[`Unified.Lower.total_real`](formal/Unified/OffDiagonalSignal.lean#L22) | [OffDiagonalSignal.lean · L22](formal/Unified/OffDiagonalSignal.lean#L22) |
| <a id="proof-unified-lower-amplitude_zero"></a>[`Unified.Lower.amplitude_zero`](formal/Unified/OffDiagonalSignal.lean#L33) | [OffDiagonalSignal.lean · L33](formal/Unified/OffDiagonalSignal.lean#L33) |
| <a id="proof-unified-lower-amplitude_bound"></a>[`Unified.Lower.amplitude_bound`](formal/Unified/OffDiagonalSignal.lean#L62) | [OffDiagonalSignal.lean · L62](formal/Unified/OffDiagonalSignal.lean#L62) |

### [Undersampling](formal/Unified/Undersampling.lean)

由维数构造样本处消失的非零信号 · A nonzero signal vanishing at samples by a dimension count

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-lower-invisible"></a>[`Unified.Lower.invisible`](formal/Unified/Undersampling.lean#L45) | [Undersampling.lean · L45](formal/Unified/Undersampling.lean#L45) |

### [PhaseConjugation](formal/Unified/PhaseConjugation.lean)

对角酉共轭下的参考解 · Reference path under diagonal unitary conjugation

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-lower-phase_right"></a>[`Unified.Lower.phase_right`](formal/Unified/PhaseConjugation.lean#L16) | [PhaseConjugation.lean · L16](formal/Unified/PhaseConjugation.lean#L16) |
| <a id="proof-unified-lower-phase_left"></a>[`Unified.Lower.phase_left`](formal/Unified/PhaseConjugation.lean#L22) | [PhaseConjugation.lean · L22](formal/Unified/PhaseConjugation.lean#L22) |
| <a id="proof-unified-lower-conjugate"></a>[`Unified.Lower.conjugate`](formal/Unified/PhaseConjugation.lean#L31) | [PhaseConjugation.lean · L31](formal/Unified/PhaseConjugation.lean#L31) |
| <a id="proof-unified-lower-spin_one"></a>[`Unified.Lower.spin_one`](formal/Unified/PhaseConjugation.lean#L39) | [PhaseConjugation.lean · L39](formal/Unified/PhaseConjugation.lean#L39) |
| <a id="proof-unified-lower-spin_trace"></a>[`Unified.Lower.spin_trace`](formal/Unified/PhaseConjugation.lean#L42) | [PhaseConjugation.lean · L42](formal/Unified/PhaseConjugation.lean#L42) |
| <a id="proof-unified-lower-spin_positive"></a>[`Unified.Lower.spin_positive`](formal/Unified/PhaseConjugation.lean#L48) | [PhaseConjugation.lean · L48](formal/Unified/PhaseConjugation.lean#L48) |
| <a id="proof-unified-lower-rigid_spin"></a>[`Unified.Lower.rigid_spin`](formal/Unified/PhaseConjugation.lean#L52) | [PhaseConjugation.lean · L52](formal/Unified/PhaseConjugation.lean#L52) |

### [PositiveOffset](formal/Unified/PositiveOffset.lean)

用固定偏移量实现全轴正性 · A fixed offset for positivity on the line

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-lower-shifted_positive"></a>[`Unified.Lower.shifted_positive`](formal/Unified/PositiveOffset.lean#L12) | [PositiveOffset.lean · L12](formal/Unified/PositiveOffset.lean#L12) |
| <a id="proof-unified-lower-shifted_spin"></a>[`Unified.Lower.shifted_spin`](formal/Unified/PositiveOffset.lean#L35) | [PositiveOffset.lean · L35](formal/Unified/PositiveOffset.lean#L35) |

### [AxisContrast](formal/Unified/AxisContrast.lean)

无迹对角扰动与非对角旋转的正交性 · Orthogonality of a traceless shift and an off-diagonal rotation

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-lower-contrast_trace"></a>[`Unified.Lower.contrast_trace`](formal/Unified/AxisContrast.lean#L16) | [AxisContrast.lean · L16](formal/Unified/AxisContrast.lean#L16) |
| <a id="proof-unified-lower-contrast_square"></a>[`Unified.Lower.contrast_square`](formal/Unified/AxisContrast.lean#L20) | [AxisContrast.lean · L20](formal/Unified/AxisContrast.lean#L20) |
| <a id="proof-unified-lower-contrast_shift"></a>[`Unified.Lower.contrast_shift`](formal/Unified/AxisContrast.lean#L35) | [AxisContrast.lean · L35](formal/Unified/AxisContrast.lean#L35) |
| <a id="proof-unified-lower-speed_contrast"></a>[`Unified.Lower.speed_contrast`](formal/Unified/AxisContrast.lean#L44) | [AxisContrast.lean · L44](formal/Unified/AxisContrast.lean#L44) |
| <a id="proof-unified-lower-orthogonal"></a>[`Unified.Lower.orthogonal`](formal/Unified/AxisContrast.lean#L46) | [AxisContrast.lean · L46](formal/Unified/AxisContrast.lean#L46) |

### [SignalOrbit](formal/Unified/SignalOrbit.lean)

预先固定的生成元与参考轨道 · A preassigned generator and reference trajectory

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-lower-velocity"></a>[`Unified.Lower.velocity`](formal/Unified/SignalOrbit.lean#L31) | [SignalOrbit.lean · L31](formal/Unified/SignalOrbit.lean#L31) |
| <a id="proof-unified-lower-reference_ode"></a>[`Unified.Lower.reference_ode`](formal/Unified/SignalOrbit.lean#L42) | [SignalOrbit.lean · L42](formal/Unified/SignalOrbit.lean#L42) |
| <a id="proof-unified-lower-orbit_ode"></a>[`Unified.Lower.orbit_ode`](formal/Unified/SignalOrbit.lean#L48) | [SignalOrbit.lean · L48](formal/Unified/SignalOrbit.lean#L48) |
| <a id="proof-unified-lower-at_sample"></a>[`Unified.Lower.at_sample`](formal/Unified/SignalOrbit.lean#L59) | [SignalOrbit.lean · L59](formal/Unified/SignalOrbit.lean#L59) |
| <a id="proof-unified-lower-drift_sample"></a>[`Unified.Lower.drift_sample`](formal/Unified/SignalOrbit.lean#L64) | [SignalOrbit.lean · L64](formal/Unified/SignalOrbit.lean#L64) |

### [SignalStates](formal/Unified/SignalStates.lean)

信号轨道的严格正性与归一化 · Strict positivity and normalization of the signal orbit

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-lower-weight_pos"></a>[`Unified.Lower.weight_pos`](formal/Unified/SignalStates.lean#L18) | [SignalStates.lean · L18](formal/Unified/SignalStates.lean#L18) |
| <a id="proof-unified-lower-normalized"></a>[`Unified.Lower.normalized`](formal/Unified/SignalStates.lean#L23) | [SignalStates.lean · L23](formal/Unified/SignalStates.lean#L23) |
| <a id="proof-unified-lower-safe"></a>[`Unified.Lower.safe`](formal/Unified/SignalStates.lean#L31) | [SignalStates.lean · L31](formal/Unified/SignalStates.lean#L31) |
| <a id="proof-unified-lower-reference_rigid"></a>[`Unified.Lower.reference_rigid`](formal/Unified/SignalStates.lean#L54) | [SignalStates.lean · L54](formal/Unified/SignalStates.lean#L54) |

### [SignalPurity](formal/Unified/SignalPurity.lean)

纯度差严格检出非零振幅 · Purity difference detects nonzero amplitude

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-lower-base_orthogonal"></a>[`Unified.Lower.base_orthogonal`](formal/Unified/SignalPurity.lean#L15) | [SignalPurity.lean · L15](formal/Unified/SignalPurity.lean#L15) |
| <a id="proof-unified-lower-excess"></a>[`Unified.Lower.excess`](formal/Unified/SignalPurity.lean#L21) | [SignalPurity.lean · L21](formal/Unified/SignalPurity.lean#L21) |
| <a id="proof-unified-lower-not_rigid"></a>[`Unified.Lower.not_rigid`](formal/Unified/SignalPurity.lean#L35) | [SignalPurity.lean · L35](formal/Unified/SignalPurity.lean#L35) |

### [SamplingLowerBound](formal/Unified/SamplingLowerBound.lean)

对任意时间组失效的样本数下界 · Lower bounds from failure for every tuple

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-lower-counter"></a>[`Unified.Lower.counter`](formal/Unified/SamplingLowerBound.lean#L19) | [SamplingLowerBound.lean · L19](formal/Unified/SamplingLowerBound.lean#L19) |
| <a id="proof-unified-lower-all_fail"></a>[`Unified.Lower.all_fail`](formal/Unified/SamplingLowerBound.lean#L36) | [SamplingLowerBound.lean · L36](formal/Unified/SamplingLowerBound.lean#L36) |
| <a id="proof-unified-lower-joint_fail"></a>[`Unified.Lower.joint_fail`](formal/Unified/SamplingLowerBound.lean#L45) | [SamplingLowerBound.lean · L45](formal/Unified/SamplingLowerBound.lean#L45) |
| <a id="proof-unified-lower-lower"></a>[`Unified.Lower.lower`](formal/Unified/SamplingLowerBound.lean#L57) | [SamplingLowerBound.lean · L57](formal/Unified/SamplingLowerBound.lean#L57) |

### [ScheduleBounds](formal/Unified/ScheduleBounds.lean)

预定开集内选择有效时刻的最少数量 · Minimum adequate number of times in prescribed open sets

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-incidence-prescribed"></a>[`Unified.Incidence.prescribed`](formal/Unified/ScheduleBounds.lean#L23) | [ScheduleBounds.lean · L23](formal/Unified/ScheduleBounds.lean#L23) |
| <a id="proof-unified-incidence-box"></a>[`Unified.Incidence.box`](formal/Unified/ScheduleBounds.lean#L34) | [ScheduleBounds.lean · L34](formal/Unified/ScheduleBounds.lean#L34) |
| <a id="proof-unified-incidence-adequate"></a>[`Unified.Incidence.adequate`](formal/Unified/ScheduleBounds.lean#L44) | [ScheduleBounds.lean · L44](formal/Unified/ScheduleBounds.lean#L44) |
| <a id="proof-unified-incidence-necessary"></a>[`Unified.Incidence.necessary`](formal/Unified/ScheduleBounds.lean#L49) | [ScheduleBounds.lean · L49](formal/Unified/ScheduleBounds.lean#L49) |
| <a id="proof-unified-incidence-bracket"></a>[`Unified.Incidence.bracket`](formal/Unified/ScheduleBounds.lean#L57) | [ScheduleBounds.lean · L57](formal/Unified/ScheduleBounds.lean#L57) |

### [ChangeBasis](formal/Unified/ChangeBasis.lean)

换指标时的方程、读数与例外集 · Reindexing the equation, readings and exceptional sets

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-incidence-preserves-read"></a>[`Unified.Incidence.Preserves.read`](formal/Unified/ChangeBasis.lean#L31) | [ChangeBasis.lean · L31](formal/Unified/ChangeBasis.lean#L31) |
| <a id="proof-unified-incidence-dynamics_equiv"></a>[`Unified.Incidence.dynamics_equiv`](formal/Unified/ChangeBasis.lean#L47) | [ChangeBasis.lean · L47](formal/Unified/ChangeBasis.lean#L47) |
| <a id="proof-unified-incidence-preserves-reflect"></a>[`Unified.Incidence.Preserves.reflect`](formal/Unified/ChangeBasis.lean#L54) | [ChangeBasis.lean · L54](formal/Unified/ChangeBasis.lean#L54) |
| <a id="proof-unified-incidence-indices"></a>[`Unified.Incidence.indices`](formal/Unified/ChangeBasis.lean#L63) | [ChangeBasis.lean · L63](formal/Unified/ChangeBasis.lean#L63) |
| <a id="proof-unified-incidence-bad_transfer"></a>[`Unified.Incidence.bad_transfer`](formal/Unified/ChangeBasis.lean#L87) | [ChangeBasis.lean · L87](formal/Unified/ChangeBasis.lean#L87) |

### [SparseSchedule](formal/Unified/SparseSchedule.lean)

没有实聚点的全维数决定集 · A determining set in all dimensions without real accumulation

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-incidence-select_in"></a>[`Unified.Incidence.select_in`](formal/Unified/SparseSchedule.lean#L27) | [SparseSchedule.lean · L27](formal/Unified/SparseSchedule.lean#L27) |
| <a id="proof-unified-incidence-escape"></a>[`Unified.Incidence.escape`](formal/Unified/SparseSchedule.lean#L55) | [SparseSchedule.lean · L55](formal/Unified/SparseSchedule.lean#L55) |
| <a id="proof-unified-incidence-sparse"></a>[`Unified.Incidence.sparse`](formal/Unified/SparseSchedule.lean#L70) | [SparseSchedule.lean · L70](formal/Unified/SparseSchedule.lean#L70) |

### [HiddenFlow](formal/Unified/HiddenFlow.lean)

有限维内部系统的实线性观测 · Real-linear observation of a finite-dimensional system

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-realization-start"></a>[`Unified.Realization.start`](formal/Unified/HiddenFlow.lean#L16) | [HiddenFlow.lean · L16](formal/Unified/HiddenFlow.lean#L16) |
| <a id="proof-unified-realization-differential"></a>[`Unified.Realization.differential`](formal/Unified/HiddenFlow.lean#L19) | [HiddenFlow.lean · L19](formal/Unified/HiddenFlow.lean#L19) |
| <a id="proof-unified-realization-compose"></a>[`Unified.Realization.compose`](formal/Unified/HiddenFlow.lean#L26) | [HiddenFlow.lean · L26](formal/Unified/HiddenFlow.lean#L26) |
| <a id="proof-unified-realization-regular"></a>[`Unified.Realization.regular`](formal/Unified/HiddenFlow.lean#L36) | [HiddenFlow.lean · L36](formal/Unified/HiddenFlow.lean#L36) |
| <a id="proof-unified-realization-analytic"></a>[`Unified.Realization.analytic`](formal/Unified/HiddenFlow.lean#L48) | [HiddenFlow.lean · L48](formal/Unified/HiddenFlow.lean#L48) |

### [BoundedPart](formal/Unified/BoundedPart.lean)

有界观测的平移封闭和求导封闭 · Translation and differentiation of bounded observations

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-realization-translate"></a>[`Unified.Realization.translate`](formal/Unified/BoundedPart.lean#L38) | [BoundedPart.lean · L38](formal/Unified/BoundedPart.lean#L38) |
| <a id="proof-unified-realization-derivative"></a>[`Unified.Realization.derivative`](formal/Unified/BoundedPart.lean#L49) | [BoundedPart.lean · L49](formal/Unified/BoundedPart.lean#L49) |

### [HiddenRigidity](formal/Unified/HiddenRigidity.lean)

内部轨道可以无界的熵刚性 · Entropy rigidity allowing unbounded hidden coordinates

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-realization-time_operator"></a>[`Unified.Realization.time_operator`](formal/Unified/HiddenRigidity.lean#L17) | [HiddenRigidity.lean · L17](formal/Unified/HiddenRigidity.lean#L17) |
| <a id="proof-unified-realization-entries"></a>[`Unified.Realization.entries`](formal/Unified/HiddenRigidity.lean#L29) | [HiddenRigidity.lean · L29](formal/Unified/HiddenRigidity.lean#L29) |
| <a id="proof-unified-realization-fields"></a>[`Unified.Realization.fields`](formal/Unified/HiddenRigidity.lean#L34) | [HiddenRigidity.lean · L34](formal/Unified/HiddenRigidity.lean#L34) |
| <a id="proof-unified-realization-rigidity"></a>[`Unified.Realization.rigidity`](formal/Unified/HiddenRigidity.lean#L42) | [HiddenRigidity.lean · L42](formal/Unified/HiddenRigidity.lean#L42) |

### [MovingIntegral](formal/Unified/MovingIntegral.lean)

平移函数的区间积分求导 · Differentiating a moving interval integral

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-realization-window_derivative"></a>[`Unified.Realization.window_derivative`](formal/Unified/MovingIntegral.lean#L15) | [MovingIntegral.lean · L15](formal/Unified/MovingIntegral.lean#L15) |

### [DerivativeSubspace](formal/Unified/DerivativeSubspace.lean)

以平均值恢复平移坐标的可微性 · Recovering differentiability of translate coordinates by averaging

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-realization-averaged"></a>[`Unified.Realization.averaged`](formal/Unified/DerivativeSubspace.lean#L27) | [DerivativeSubspace.lean · L27](formal/Unified/DerivativeSubspace.lean#L27) |
| <a id="proof-unified-realization-good_of_average"></a>[`Unified.Realization.good_of_average`](formal/Unified/DerivativeSubspace.lean#L42) | [DerivativeSubspace.lean · L42](formal/Unified/DerivativeSubspace.lean#L42) |

### [TranslateSpace](formal/Unified/TranslateSpace.lean)

局部平移空间的连续坐标分解 · Continuous coordinate factorization of local translates

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-realization-factor"></a>[`Unified.Realization.factor`](formal/Unified/TranslateSpace.lean#L23) | [TranslateSpace.lean · L23](formal/Unified/TranslateSpace.lean#L23) |

### [LocalSystem](formal/Unified/LocalSystem.lean)

由可微基构造有限维常系数方程 · A constant-coefficient system from differentiable basis values

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-realization-reconstruct"></a>[`Unified.Realization.reconstruct`](formal/Unified/LocalSystem.lean#L23) | [LocalSystem.lean · L23](formal/Unified/LocalSystem.lean#L23) |
| <a id="proof-unified-realization-derive_system"></a>[`Unified.Realization.derive_system`](formal/Unified/LocalSystem.lean#L30) | [LocalSystem.lean · L30](formal/Unified/LocalSystem.lean#L30) |
| <a id="proof-unified-realization-local_system"></a>[`Unified.Realization.local_system`](formal/Unified/LocalSystem.lean#L41) | [LocalSystem.lean · L41](formal/Unified/LocalSystem.lean#L41) |

### [LocalRealization](formal/Unified/LocalRealization.lean)

从一个有限秩邻域构造局部观测 · A local observation from one finite-rank neighborhood

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-realization-model-regular"></a>[`Unified.Realization.Model.regular`](formal/Unified/LocalRealization.lean#L30) | [LocalRealization.lean · L30](formal/Unified/LocalRealization.lean#L30) |
| <a id="proof-unified-realization-coordinates"></a>[`Unified.Realization.coordinates`](formal/Unified/LocalRealization.lean#L34) | [LocalRealization.lean · L34](formal/Unified/LocalRealization.lean#L34) |
| <a id="proof-unified-realization-local_model"></a>[`Unified.Realization.local_model`](formal/Unified/LocalRealization.lean#L44) | [LocalRealization.lean · L44](formal/Unified/LocalRealization.lean#L44) |
| <a id="proof-unified-realization-model-rigid"></a>[`Unified.Realization.Model.rigid`](formal/Unified/LocalRealization.lean#L53) | [LocalRealization.lean · L53](formal/Unified/LocalRealization.lean#L53) |

### [GlueModels](formal/Unified/GlueModels.lean)

解析唯一性与区间端点粘合 · Analytic uniqueness and extension to interval endpoints

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-realization-dense_in"></a>[`Unified.Realization.dense_in`](formal/Unified/GlueModels.lean#L20) | [GlueModels.lean · L20](formal/Unified/GlueModels.lean#L20) |
| <a id="proof-unified-realization-at_boundary"></a>[`Unified.Realization.at_boundary`](formal/Unified/GlueModels.lean#L33) | [GlueModels.lean · L33](formal/Unified/GlueModels.lean#L33) |
| <a id="proof-unified-realization-same_model"></a>[`Unified.Realization.same_model`](formal/Unified/GlueModels.lean#L43) | [GlueModels.lean · L43](formal/Unified/GlueModels.lean#L43) |
| <a id="proof-unified-realization-one_patch"></a>[`Unified.Realization.one_patch`](formal/Unified/GlueModels.lean#L50) | [GlueModels.lean · L50](formal/Unified/GlueModels.lean#L50) |
| <a id="proof-unified-realization-glue"></a>[`Unified.Realization.glue`](formal/Unified/GlueModels.lean#L60) | [GlueModels.lean · L60](formal/Unified/GlueModels.lean#L60) |

### [TranslateCriterion](formal/Unified/TranslateCriterion.lean)

局部有限平移秩的实现充要条件 · Realization criterion for locally finite translation rank

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-realization-finite_patch"></a>[`Unified.Realization.finite_patch`](formal/Unified/TranslateCriterion.lean#L22) | [TranslateCriterion.lean · L22](formal/Unified/TranslateCriterion.lean#L22) |
| <a id="proof-unified-realization-finite_at"></a>[`Unified.Realization.finite_at`](formal/Unified/TranslateCriterion.lean#L35) | [TranslateCriterion.lean · L35](formal/Unified/TranslateCriterion.lean#L35) |
| <a id="proof-unified-realization-criterion"></a>[`Unified.Realization.criterion`](formal/Unified/TranslateCriterion.lean#L51) | [TranslateCriterion.lean · L51](formal/Unified/TranslateCriterion.lean#L51) |
| <a id="proof-unified-realization-of_solves"></a>[`Unified.Realization.of_solves`](formal/Unified/TranslateCriterion.lean#L60) | [TranslateCriterion.lean · L60](formal/Unified/TranslateCriterion.lean#L60) |

### [RankRigidity](formal/Unified/RankRigidity.lean)

有限平移秩历史的刚性与有限水平集 · Rigidity and finite level sets under finite translation rank

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-realization-from_samples"></a>[`Unified.Realization.from_samples`](formal/Unified/RankRigidity.lean#L24) | [RankRigidity.lean · L24](formal/Unified/RankRigidity.lean#L24) |
| <a id="proof-unified-realization-equivalence"></a>[`Unified.Realization.equivalence`](formal/Unified/RankRigidity.lean#L31) | [RankRigidity.lean · L31](formal/Unified/RankRigidity.lean#L31) |
| <a id="proof-unified-realization-finite_hits"></a>[`Unified.Realization.finite_hits`](formal/Unified/RankRigidity.lean#L42) | [RankRigidity.lean · L42](formal/Unified/RankRigidity.lean#L42) |

### [TimePatch](formal/Unified/TimePatch.lean)

以局部可逆正弦函数重参数化时间 · Reparametrizing time by a locally invertible sine map

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-spectraltest-time_chart"></a>[`Unified.SpectralTest.time_chart`](formal/Unified/TimePatch.lean#L16) | [TimePatch.lean · L16](formal/Unified/TimePatch.lean#L16) |

### [IntervalSplitting](formal/Unified/IntervalSplitting.lean)

在开区间内由谱矩构造解析标号 · Constructing analytic labels from moments on an open interval

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-spectraltest-local_split"></a>[`Unified.SpectralTest.local_split`](formal/Unified/IntervalSplitting.lean#L16) | [IntervalSplitting.lean · L16](formal/Unified/IntervalSplitting.lean#L16) |

### [AlgebraicSlots](formal/Unified/AlgebraicSlots.lean)

由对称多项式的系数推出根的代数性 · Algebraicity of roots from symmetric coefficients

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-spectraltest-coefficient"></a>[`Unified.SpectralTest.coefficient`](formal/Unified/AlgebraicSlots.lean#L18) | [AlgebraicSlots.lean · L18](formal/Unified/AlgebraicSlots.lean#L18) |
| <a id="proof-unified-spectraltest-above"></a>[`Unified.SpectralTest.above`](formal/Unified/AlgebraicSlots.lean#L25) | [AlgebraicSlots.lean · L25](formal/Unified/AlgebraicSlots.lean#L25) |
| <a id="proof-unified-spectraltest-algebraic_slots"></a>[`Unified.SpectralTest.algebraic_slots`](formal/Unified/AlgebraicSlots.lean#L29) | [AlgebraicSlots.lean · L29](formal/Unified/AlgebraicSlots.lean#L29) |

### [NewtonRoots](formal/Unified/NewtonRoots.lean)

牛顿恒等式将幂和的代数性传到根 · Newton identities transfer algebraicity from power sums to roots

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-spectraltest-newton"></a>[`Unified.SpectralTest.newton`](formal/Unified/NewtonRoots.lean#L14) | [NewtonRoots.lean · L14](formal/Unified/NewtonRoots.lean#L14) |
| <a id="proof-unified-spectraltest-es_zero"></a>[`Unified.SpectralTest.es_zero`](formal/Unified/NewtonRoots.lean#L22) | [NewtonRoots.lean · L22](formal/Unified/NewtonRoots.lean#L22) |
| <a id="proof-unified-spectraltest-newton_root"></a>[`Unified.SpectralTest.newton_root`](formal/Unified/NewtonRoots.lean#L27) | [NewtonRoots.lean · L27](formal/Unified/NewtonRoots.lean#L27) |

### [PowerRegularity](formal/Unified/PowerRegularity.lean)

由前若干谱矩恢复所有谱矩的解析性 · Analyticity of all moments from the initial ones

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-spectraltest-high"></a>[`Unified.SpectralTest.high`](formal/Unified/PowerRegularity.lean#L17) | [PowerRegularity.lean · L17](formal/Unified/PowerRegularity.lean#L17) |
| <a id="proof-unified-spectraltest-recurrence"></a>[`Unified.SpectralTest.recurrence`](formal/Unified/PowerRegularity.lean#L21) | [PowerRegularity.lean · L21](formal/Unified/PowerRegularity.lean#L21) |
| <a id="proof-unified-spectraltest-moments-elementary_at"></a>[`Unified.SpectralTest.Moments.elementary_at`](formal/Unified/PowerRegularity.lean#L33) | [PowerRegularity.lean · L33](formal/Unified/PowerRegularity.lean#L33) |
| <a id="proof-unified-spectraltest-moments-all"></a>[`Unified.SpectralTest.Moments.all`](formal/Unified/PowerRegularity.lean#L57) | [PowerRegularity.lean · L57](formal/Unified/PowerRegularity.lean#L57) |

### [MomentGerms](formal/Unified/MomentGerms.lean)

在一个基点检验谱矩芽的代数性 · Testing moment germs at one base point

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-spectraltest-constant_value"></a>[`Unified.SpectralTest.constant_value`](formal/Unified/MomentGerms.lean#L22) | [MomentGerms.lean · L22](formal/Unified/MomentGerms.lean#L22) |
| <a id="proof-unified-spectraltest-from_constant"></a>[`Unified.SpectralTest.from_constant`](formal/Unified/MomentGerms.lean#L31) | [MomentGerms.lean · L31](formal/Unified/MomentGerms.lean#L31) |
| <a id="proof-unified-spectraltest-slots_sum"></a>[`Unified.SpectralTest.slots_sum`](formal/Unified/MomentGerms.lean#L38) | [MomentGerms.lean · L38](formal/Unified/MomentGerms.lean#L38) |
| <a id="proof-unified-spectraltest-algebraic_list"></a>[`Unified.SpectralTest.algebraic_list`](formal/Unified/MomentGerms.lean#L47) | [MomentGerms.lean · L47](formal/Unified/MomentGerms.lean#L47) |

### [SpectralContact](formal/Unified/SpectralContact.lean)

只用谱数据和聚集读数恢复常谱 · Constant spectra from spectral data and accumulating readings

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-spectraltest-fixed_near"></a>[`Unified.SpectralTest.fixed_near`](formal/Unified/SpectralContact.lean#L25) | [SpectralContact.lean · L25](formal/Unified/SpectralContact.lean#L25) |
| <a id="proof-unified-spectraltest-exact_test"></a>[`Unified.SpectralTest.exact_test`](formal/Unified/SpectralContact.lean#L47) | [SpectralContact.lean · L47](formal/Unified/SpectralContact.lean#L47) |

### [TraceCriterion](formal/Unified/TraceCriterion.lean)

幂迹判据与谱列表之间的转换 · Converting between trace tests and spectral lists

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-spectraltest-test_of_iso"></a>[`Unified.SpectralTest.test_of_iso`](formal/Unified/TraceCriterion.lean#L30) | [TraceCriterion.lean · L30](formal/Unified/TraceCriterion.lean#L30) |
| <a id="proof-unified-spectraltest-data"></a>[`Unified.SpectralTest.data`](formal/Unified/TraceCriterion.lean#L42) | [TraceCriterion.lean · L42](formal/Unified/TraceCriterion.lean#L42) |
| <a id="proof-unified-spectraltest-hit_of_reading"></a>[`Unified.SpectralTest.hit_of_reading`](formal/Unified/TraceCriterion.lean#L57) | [TraceCriterion.lean · L57](formal/Unified/TraceCriterion.lean#L57) |

### [ExactTrace](formal/Unified/ExactTrace.lean)

单参数域和指数模态域的精确检验 · Exact tests for one parameter and for exponential modes

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-spectraltest-rigid_of_test"></a>[`Unified.SpectralTest.rigid_of_test`](formal/Unified/ExactTrace.lean#L23) | [ExactTrace.lean · L23](formal/Unified/ExactTrace.lean#L23) |
| <a id="proof-unified-spectraltest-exact_trace"></a>[`Unified.SpectralTest.exact_trace`](formal/Unified/ExactTrace.lean#L56) | [ExactTrace.lean · L56](formal/Unified/ExactTrace.lean#L56) |
| <a id="proof-unified-spectraltest-one_parameter"></a>[`Unified.SpectralTest.one_parameter`](formal/Unified/ExactTrace.lean#L63) | [ExactTrace.lean · L63](formal/Unified/ExactTrace.lean#L63) |
| <a id="proof-unified-spectraltest-many_modes"></a>[`Unified.SpectralTest.many_modes`](formal/Unified/ExactTrace.lean#L67) | [ExactTrace.lean · L67](formal/Unified/ExactTrace.lean#L67) |

### [FiniteLifetime](formal/Unified/FiniteLifetime.lean)

仅在闭区间合法的二能级线性解 · A two-level linear solution valid only on a closed interval

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-shortexamples-normalized"></a>[`Unified.ShortExamples.normalized`](formal/Unified/FiniteLifetime.lean#L19) | [FiniteLifetime.lean · L19](formal/Unified/FiniteLifetime.lean#L19) |
| <a id="proof-unified-shortexamples-legal"></a>[`Unified.ShortExamples.legal`](formal/Unified/FiniteLifetime.lean#L22) | [FiniteLifetime.lean · L22](formal/Unified/FiniteLifetime.lean#L22) |
| <a id="proof-unified-shortexamples-expansion"></a>[`Unified.ShortExamples.expansion`](formal/Unified/FiniteLifetime.lean#L27) | [FiniteLifetime.lean · L27](formal/Unified/FiniteLifetime.lean#L27) |
| <a id="proof-unified-shortexamples-dynamics"></a>[`Unified.ShortExamples.dynamics`](formal/Unified/FiniteLifetime.lean#L33) | [FiniteLifetime.lean · L33](formal/Unified/FiniteLifetime.lean#L33) |
| <a id="proof-unified-shortexamples-finite_lifetime"></a>[`Unified.ShortExamples.finite_lifetime`](formal/Unified/FiniteLifetime.lean#L43) | [FiniteLifetime.lean · L43](formal/Unified/FiniteLifetime.lean#L43) |
| <a id="proof-unified-shortexamples-level_finite"></a>[`Unified.ShortExamples.level_finite`](formal/Unified/FiniteLifetime.lean#L48) | [FiniteLifetime.lean · L48](formal/Unified/FiniteLifetime.lean#L48) |
| <a id="proof-unified-shortexamples-endpoints"></a>[`Unified.ShortExamples.endpoints`](formal/Unified/FiniteLifetime.lean#L52) | [FiniteLifetime.lean · L52](formal/Unified/FiniteLifetime.lean#L52) |

### [HarmonicRank](formal/Unified/HarmonicRank.lean)

有限谐波的平移秩 · Translation rank of finite harmonic sums

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-shortexamples-small-add"></a>[`Unified.ShortExamples.Small.add`](formal/Unified/HarmonicRank.lean#L16) | [HarmonicRank.lean · L16](formal/Unified/HarmonicRank.lean#L16) |
| <a id="proof-unified-shortexamples-small-local_rank"></a>[`Unified.ShortExamples.Small.local_rank`](formal/Unified/HarmonicRank.lean#L27) | [HarmonicRank.lean · L27](formal/Unified/HarmonicRank.lean#L27) |
| <a id="proof-unified-shortexamples-small_wave"></a>[`Unified.ShortExamples.small_wave`](formal/Unified/HarmonicRank.lean#L36) | [HarmonicRank.lean · L36](formal/Unified/HarmonicRank.lean#L36) |

### [QubitSphere](formal/Unified/QubitSphere.lean)

单位球面给出的二能级纯态 · Two-level pure states on the unit sphere

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-shortexamples-hermitian"></a>[`Unified.ShortExamples.hermitian`](formal/Unified/QubitSphere.lean#L15) | [QubitSphere.lean · L15](formal/Unified/QubitSphere.lean#L15) |
| <a id="proof-unified-shortexamples-qubit_trace"></a>[`Unified.ShortExamples.qubit_trace`](formal/Unified/QubitSphere.lean#L21) | [QubitSphere.lean · L21](formal/Unified/QubitSphere.lean#L21) |
| <a id="proof-unified-shortexamples-idempotent"></a>[`Unified.ShortExamples.idempotent`](formal/Unified/QubitSphere.lean#L28) | [QubitSphere.lean · L28](formal/Unified/QubitSphere.lean#L28) |
| <a id="proof-unified-shortexamples-pure_state"></a>[`Unified.ShortExamples.pure_state`](formal/Unified/QubitSphere.lean#L40) | [QubitSphere.lean · L40](formal/Unified/QubitSphere.lean#L40) |
| <a id="proof-unified-shortexamples-pure_moment"></a>[`Unified.ShortExamples.pure_moment`](formal/Unified/QubitSphere.lean#L45) | [QubitSphere.lean · L45](formal/Unified/QubitSphere.lean#L45) |

### [QubitLoop](formal/Unified/QubitLoop.lean)

具有有限谐波展开的等谱纯态曲线 · An isospectral pure-state loop with a finite harmonic expansion

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-shortexamples-sphere"></a>[`Unified.ShortExamples.sphere`](formal/Unified/QubitLoop.lean#L17) | [QubitLoop.lean · L17](formal/Unified/QubitLoop.lean#L17) |
| <a id="proof-unified-shortexamples-loop_rigid"></a>[`Unified.ShortExamples.loop_rigid`](formal/Unified/QubitLoop.lean#L21) | [QubitLoop.lean · L21](formal/Unified/QubitLoop.lean#L21) |
| <a id="proof-unified-shortexamples-harmonic"></a>[`Unified.ShortExamples.harmonic`](formal/Unified/QubitLoop.lean#L37) | [QubitLoop.lean · L37](formal/Unified/QubitLoop.lean#L37) |
| <a id="proof-unified-shortexamples-loop_small"></a>[`Unified.ShortExamples.loop_small`](formal/Unified/QubitLoop.lean#L55) | [QubitLoop.lean · L55](formal/Unified/QubitLoop.lean#L55) |

### [HiddenExample](formal/Unified/HiddenExample.lean)

有限秩输出不满足可见矩阵固定方程的反例 · A finite-rank output with no fixed visible generator

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-shortexamples-returns"></a>[`Unified.ShortExamples.returns`](formal/Unified/HiddenExample.lean#L13) | [HiddenExample.lean · L13](formal/Unified/HiddenExample.lean#L13) |
| <a id="proof-unified-shortexamples-diverges"></a>[`Unified.ShortExamples.diverges`](formal/Unified/HiddenExample.lean#L16) | [HiddenExample.lean · L16](formal/Unified/HiddenExample.lean#L16) |
| <a id="proof-unified-shortexamples-strict"></a>[`Unified.ShortExamples.strict`](formal/Unified/HiddenExample.lean#L28) | [HiddenExample.lean · L28](formal/Unified/HiddenExample.lean#L28) |

### [LinearConsistency](formal/Unified/LinearConsistency.lean)

线性关系传到指定速度的充要条件 · Linear consistency for prescribed velocities

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-relations-necessary"></a>[`Unified.Relations.necessary`](formal/Unified/LinearConsistency.lean#L19) | [LinearConsistency.lean · L19](formal/Unified/LinearConsistency.lean#L19) |
| <a id="proof-unified-relations-extend_independent"></a>[`Unified.Relations.extend_independent`](formal/Unified/LinearConsistency.lean#L25) | [LinearConsistency.lean · L25](formal/Unified/LinearConsistency.lean#L25) |
| <a id="proof-unified-relations-sufficient"></a>[`Unified.Relations.sufficient`](formal/Unified/LinearConsistency.lean#L38) | [LinearConsistency.lean · L38](formal/Unified/LinearConsistency.lean#L38) |

### [IntervalGenerator](formal/Unified/IntervalGenerator.lean)

由区间内点的有限关系恢复生成元 · Recovering a generator from finite relations at interior times

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-relations-on_graph"></a>[`Unified.Relations.on_graph`](formal/Unified/IntervalGenerator.lean#L25) | [IntervalGenerator.lean · L25](formal/Unified/IntervalGenerator.lean#L25) |
| <a id="proof-unified-relations-forced"></a>[`Unified.Relations.forced`](formal/Unified/IntervalGenerator.lean#L32) | [IntervalGenerator.lean · L32](formal/Unified/IntervalGenerator.lean#L32) |
| <a id="proof-unified-relations-general"></a>[`Unified.Relations.general`](formal/Unified/IntervalGenerator.lean#L37) | [IntervalGenerator.lean · L37](formal/Unified/IntervalGenerator.lean#L37) |
| <a id="proof-unified-relations-hermitian"></a>[`Unified.Relations.hermitian`](formal/Unified/IntervalGenerator.lean#L49) | [IntervalGenerator.lean · L49](formal/Unified/IntervalGenerator.lean#L49) |

### [ShortRelations](formal/Unified/ShortRelations.lean)

短关系与独立性指标 · Short relations and independence up to a prescribed size

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-relations-automatic"></a>[`Unified.Relations.automatic`](formal/Unified/ShortRelations.lean#L18) | [ShortRelations.lean · L18](formal/Unified/ShortRelations.lean#L18) |
| <a id="proof-unified-relations-under_linear"></a>[`Unified.Relations.under_linear`](formal/Unified/ShortRelations.lean#L31) | [ShortRelations.lean · L31](formal/Unified/ShortRelations.lean#L31) |

### [PositiveCube](formal/Unified/PositiveCube.lean)

在厄米基的整个坐标立方体上保证正性 · Positivity on a whole Hermitian coordinate cube

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-relations-positive_sum"></a>[`Unified.Relations.positive_sum`](formal/Unified/PositiveCube.lean#L15) | [PositiveCube.lean · L15](formal/Unified/PositiveCube.lean#L15) |
| <a id="proof-unified-relations-segment_positive"></a>[`Unified.Relations.segment_positive`](formal/Unified/PositiveCube.lean#L22) | [PositiveCube.lean · L22](formal/Unified/PositiveCube.lean#L22) |
| <a id="proof-unified-relations-cube"></a>[`Unified.Relations.cube`](formal/Unified/PositiveCube.lean#L32) | [PositiveCube.lean · L32](formal/Unified/PositiveCube.lean#L32) |

### [FlatCurve](formal/Unified/FlatCurve.lean)

由幂曲线构造短关系不足的例子 · A power curve on which shorter relations are insufficient

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-relations-clock_inj"></a>[`Unified.Relations.clock_inj`](formal/Unified/FlatCurve.lean#L18) | [FlatCurve.lean · L18](formal/Unified/FlatCurve.lean#L18) |
| <a id="proof-unified-relations-clock_mem"></a>[`Unified.Relations.clock_mem`](formal/Unified/FlatCurve.lean#L24) | [FlatCurve.lean · L24](formal/Unified/FlatCurve.lean#L24) |
| <a id="proof-unified-relations-curve_analytic"></a>[`Unified.Relations.curve_analytic`](formal/Unified/FlatCurve.lean#L33) | [FlatCurve.lean · L33](formal/Unified/FlatCurve.lean#L33) |
| <a id="proof-unified-relations-flat"></a>[`Unified.Relations.flat`](formal/Unified/FlatCurve.lean#L40) | [FlatCurve.lean · L40](formal/Unified/FlatCurve.lean#L40) |
| <a id="proof-unified-relations-regular"></a>[`Unified.Relations.regular`](formal/Unified/FlatCurve.lean#L52) | [FlatCurve.lean · L52](formal/Unified/FlatCurve.lean#L52) |
| <a id="proof-unified-relations-impossible"></a>[`Unified.Relations.impossible`](formal/Unified/FlatCurve.lean#L56) | [FlatCurve.lean · L56](formal/Unified/FlatCurve.lean#L56) |

### [TraceEmbedding](formal/Unified/TraceEmbedding.lean)

用无迹厄米坐标实现正定嵌入 · Positive embedding by traceless Hermitian coordinates

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-relations-place_val"></a>[`Unified.Relations.place_val`](formal/Unified/TraceEmbedding.lean#L24) | [TraceEmbedding.lean · L24](formal/Unified/TraceEmbedding.lean#L24) |
| <a id="proof-unified-relations-place_trace"></a>[`Unified.Relations.place_trace`](formal/Unified/TraceEmbedding.lean#L28) | [TraceEmbedding.lean · L28](formal/Unified/TraceEmbedding.lean#L28) |
| <a id="proof-unified-relations-place_injective"></a>[`Unified.Relations.place_injective`](formal/Unified/TraceEmbedding.lean#L38) | [TraceEmbedding.lean · L38](formal/Unified/TraceEmbedding.lean#L38) |
| <a id="proof-unified-relations-cube_image"></a>[`Unified.Relations.cube_image`](formal/Unified/TraceEmbedding.lean#L47) | [TraceEmbedding.lean · L47](formal/Unified/TraceEmbedding.lean#L47) |

### [RelationOptimal](formal/Unified/RelationOptimal.lean)

有无状态约束时最优关系长度的下界 · Optimal relation lengths with and without state constraints

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-relations-moment_independent"></a>[`Unified.Relations.moment_independent`](formal/Unified/RelationOptimal.lean#L17) | [RelationOptimal.lean · L17](formal/Unified/RelationOptimal.lean#L17) |
| <a id="proof-unified-relations-sharp"></a>[`Unified.Relations.sharp`](formal/Unified/RelationOptimal.lean#L36) | [RelationOptimal.lean · L36](formal/Unified/RelationOptimal.lean#L36) |
| <a id="proof-unified-relations-sharp_general"></a>[`Unified.Relations.sharp_general`](formal/Unified/RelationOptimal.lean#L51) | [RelationOptimal.lean · L51](formal/Unified/RelationOptimal.lean#L51) |

### [IntervalDifferential](formal/Unified/IntervalDifferential.lean)

无固定生成元的逐谱层零漂移等价定理 · Block drift equivalence without a fixed generator

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-window-zero_interior"></a>[`Unified.Window.zero_interior`](formal/Unified/IntervalDifferential.lean#L18) | [IntervalDifferential.lean · L18](formal/Unified/IntervalDifferential.lean#L18) |
| <a id="proof-unified-window-hermitian_deriv"></a>[`Unified.Window.hermitian_deriv`](formal/Unified/IntervalDifferential.lean#L34) | [IntervalDifferential.lean · L34](formal/Unified/IntervalDifferential.lean#L34) |
| <a id="proof-unified-window-differential_iff"></a>[`Unified.Window.differential_iff`](formal/Unified/IntervalDifferential.lean#L45) | [IntervalDifferential.lean · L45](formal/Unified/IntervalDifferential.lean#L45) |

### [PaperWindow](formal/Unified/PaperWindow.lean)

有限区间、秩、漂移及称序和的定理 39–44 · Theorems 39–44 on intervals, rank, drift and conserved sums

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-paper-t39"></a>[`Unified.Paper.T39`](formal/Unified/PaperWindow.lean#L16) | [PaperWindow.lean · L16](formal/Unified/PaperWindow.lean#L16) |
| <a id="proof-unified-paper-t39_samples"></a>[`Unified.Paper.T39_samples`](formal/Unified/PaperWindow.lean#L26) | [PaperWindow.lean · L26](formal/Unified/PaperWindow.lean#L26) |
| <a id="proof-unified-paper-t39_bounded"></a>[`Unified.Paper.T39_bounded`](formal/Unified/PaperWindow.lean#L31) | [PaperWindow.lean · L31](formal/Unified/PaperWindow.lean#L31) |
| <a id="proof-unified-paper-t40"></a>[`Unified.Paper.T40`](formal/Unified/PaperWindow.lean#L36) | [PaperWindow.lean · L36](formal/Unified/PaperWindow.lean#L36) |
| <a id="proof-unified-paper-t40_local"></a>[`Unified.Paper.T40_local`](formal/Unified/PaperWindow.lean#L41) | [PaperWindow.lean · L41](formal/Unified/PaperWindow.lean#L41) |
| <a id="proof-unified-paper-t41"></a>[`Unified.Paper.T41`](formal/Unified/PaperWindow.lean#L46) | [PaperWindow.lean · L46](formal/Unified/PaperWindow.lean#L46) |
| <a id="proof-unified-paper-t42"></a>[`Unified.Paper.T42`](formal/Unified/PaperWindow.lean#L52) | [PaperWindow.lean · L52](formal/Unified/PaperWindow.lean#L52) |
| <a id="proof-unified-paper-t43"></a>[`Unified.Paper.T43`](formal/Unified/PaperWindow.lean#L57) | [PaperWindow.lean · L57](formal/Unified/PaperWindow.lean#L57) |
| <a id="proof-unified-paper-t43_linear"></a>[`Unified.Paper.T43_linear`](formal/Unified/PaperWindow.lean#L61) | [PaperWindow.lean · L61](formal/Unified/PaperWindow.lean#L61) |
| <a id="proof-unified-paper-t44"></a>[`Unified.Paper.T44`](formal/Unified/PaperWindow.lean#L67) | [PaperWindow.lean · L67](formal/Unified/PaperWindow.lean#L67) |

### [PaperDynamics](formal/Unified/PaperDynamics.lean)

动力学和纯谱检验的定理 45–50 · Theorems 45–50 on dynamics and spectral tests

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-paper-t45"></a>[`Unified.Paper.T45`](formal/Unified/PaperDynamics.lean#L21) | [PaperDynamics.lean · L21](formal/Unified/PaperDynamics.lean#L21) |
| <a id="proof-unified-paper-t46"></a>[`Unified.Paper.T46`](formal/Unified/PaperDynamics.lean#L25) | [PaperDynamics.lean · L25](formal/Unified/PaperDynamics.lean#L25) |
| <a id="proof-unified-paper-t47"></a>[`Unified.Paper.T47`](formal/Unified/PaperDynamics.lean#L33) | [PaperDynamics.lean · L33](formal/Unified/PaperDynamics.lean#L33) |
| <a id="proof-unified-paper-t48"></a>[`Unified.Paper.T48`](formal/Unified/PaperDynamics.lean#L37) | [PaperDynamics.lean · L37](formal/Unified/PaperDynamics.lean#L37) |
| <a id="proof-unified-paper-t48_family"></a>[`Unified.Paper.T48_family`](formal/Unified/PaperDynamics.lean#L42) | [PaperDynamics.lean · L42](formal/Unified/PaperDynamics.lean#L42) |
| <a id="proof-unified-paper-t49"></a>[`Unified.Paper.T49`](formal/Unified/PaperDynamics.lean#L52) | [PaperDynamics.lean · L52](formal/Unified/PaperDynamics.lean#L52) |
| <a id="proof-unified-paper-t50"></a>[`Unified.Paper.T50`](formal/Unified/PaperDynamics.lean#L59) | [PaperDynamics.lean · L59](formal/Unified/PaperDynamics.lean#L59) |

### [PaperSampling](formal/Unified/PaperSampling.lean)

采样条件与维数界的定理 51–56 · Theorems 51–56 on sampling and dimension bounds

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-paper-t51"></a>[`Unified.Paper.T51`](formal/Unified/PaperSampling.lean#L18) | [PaperSampling.lean · L18](formal/Unified/PaperSampling.lean#L18) |
| <a id="proof-unified-paper-t52"></a>[`Unified.Paper.T52`](formal/Unified/PaperSampling.lean#L23) | [PaperSampling.lean · L23](formal/Unified/PaperSampling.lean#L23) |
| <a id="proof-unified-paper-t53"></a>[`Unified.Paper.T53`](formal/Unified/PaperSampling.lean#L29) | [PaperSampling.lean · L29](formal/Unified/PaperSampling.lean#L29) |
| <a id="proof-unified-paper-t54"></a>[`Unified.Paper.T54`](formal/Unified/PaperSampling.lean#L36) | [PaperSampling.lean · L36](formal/Unified/PaperSampling.lean#L36) |
| <a id="proof-unified-paper-t55"></a>[`Unified.Paper.T55`](formal/Unified/PaperSampling.lean#L42) | [PaperSampling.lean · L42](formal/Unified/PaperSampling.lean#L42) |
| <a id="proof-unified-paper-t56"></a>[`Unified.Paper.T56`](formal/Unified/PaperSampling.lean#L53) | [PaperSampling.lean · L53](formal/Unified/PaperSampling.lean#L53) |

### [PaperBounds](formal/Unified/PaperBounds.lean)

采样下界和无界时间集的定理 57–60 · Theorems 57–60 on lower bounds and unbounded sets

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-paper-t57"></a>[`Unified.Paper.T57`](formal/Unified/PaperBounds.lean#L16) | [PaperBounds.lean · L16](formal/Unified/PaperBounds.lean#L16) |
| <a id="proof-unified-paper-t58"></a>[`Unified.Paper.T58`](formal/Unified/PaperBounds.lean#L22) | [PaperBounds.lean · L22](formal/Unified/PaperBounds.lean#L22) |
| <a id="proof-unified-paper-t59"></a>[`Unified.Paper.T59`](formal/Unified/PaperBounds.lean#L34) | [PaperBounds.lean · L34](formal/Unified/PaperBounds.lean#L34) |
| <a id="proof-unified-paper-t60"></a>[`Unified.Paper.T60`](formal/Unified/PaperBounds.lean#L39) | [PaperBounds.lean · L39](formal/Unified/PaperBounds.lean#L39) |

### [UnitaryCoordinates](formal/Unified/UnitaryCoordinates.lean)

酉换基保持方程、状态与谱 · Unitary coordinates preserve dynamics, validity and spectra

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-incidence-rotate_one"></a>[`Unified.Incidence.rotate_one`](formal/Unified/UnitaryCoordinates.lean#L36) | [UnitaryCoordinates.lean · L36](formal/Unified/UnitaryCoordinates.lean#L36) |
| <a id="proof-unified-incidence-rotate_trace"></a>[`Unified.Incidence.rotate_trace`](formal/Unified/UnitaryCoordinates.lean#L41) | [UnitaryCoordinates.lean · L41](formal/Unified/UnitaryCoordinates.lean#L41) |
| <a id="proof-unified-incidence-rotate_valid"></a>[`Unified.Incidence.rotate_valid`](formal/Unified/UnitaryCoordinates.lean#L47) | [UnitaryCoordinates.lean · L47](formal/Unified/UnitaryCoordinates.lean#L47) |
| <a id="proof-unified-incidence-rotate_diag"></a>[`Unified.Incidence.rotate_diag`](formal/Unified/UnitaryCoordinates.lean#L60) | [UnitaryCoordinates.lean · L60](formal/Unified/UnitaryCoordinates.lean#L60) |

### [RowPhases](formal/Unified/RowPhases.lean)

对角相位使指定行化为实数 · Making a prescribed row real with diagonal phases

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-incidence-choose_angle"></a>[`Unified.Incidence.choose_angle`](formal/Unified/RowPhases.lean#L22) | [RowPhases.lean · L22](formal/Unified/RowPhases.lean#L22) |
| <a id="proof-unified-incidence-diagonal_real"></a>[`Unified.Incidence.diagonal_real`](formal/Unified/RowPhases.lean#L33) | [RowPhases.lean · L33](formal/Unified/RowPhases.lean#L33) |
| <a id="proof-unified-incidence-set_row"></a>[`Unified.Incidence.set_row`](formal/Unified/RowPhases.lean#L36) | [RowPhases.lean · L36](formal/Unified/RowPhases.lean#L36) |

### [CoordinateSlice](formal/Unified/CoordinateSlice.lean)

酉共轭代表满足的线性条件 · Linear conditions on unitary representatives

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-incidence-center_formula"></a>[`Unified.Incidence.center_formula`](formal/Unified/CoordinateSlice.lean#L25) | [CoordinateSlice.lean · L25](formal/Unified/CoordinateSlice.lean#L25) |
| <a id="proof-unified-incidence-embed_inj"></a>[`Unified.Incidence.embed_inj`](formal/Unified/CoordinateSlice.lean#L31) | [CoordinateSlice.lean · L31](formal/Unified/CoordinateSlice.lean#L31) |
| <a id="proof-unified-incidence-center_embed"></a>[`Unified.Incidence.center_embed`](formal/Unified/CoordinateSlice.lean#L34) | [CoordinateSlice.lean · L34](formal/Unified/CoordinateSlice.lean#L34) |
| <a id="proof-unified-incidence-center_identity"></a>[`Unified.Incidence.center_identity`](formal/Unified/CoordinateSlice.lean#L39) | [CoordinateSlice.lean · L39](formal/Unified/CoordinateSlice.lean#L39) |
| <a id="proof-unified-incidence-gauge_val"></a>[`Unified.Incidence.gauge_val`](formal/Unified/CoordinateSlice.lean#L74) | [CoordinateSlice.lean · L74](formal/Unified/CoordinateSlice.lean#L74) |

### [SliceCodimension](formal/Unified/SliceCodimension.lean)

显式原像和核空间余维 · Explicit preimages and the codimension of the kernel

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-incidence-skew_hermitian"></a>[`Unified.Incidence.skew_hermitian`](formal/Unified/SliceCodimension.lean#L26) | [SliceCodimension.lean · L26](formal/Unified/SliceCodimension.lean#L26) |
| <a id="proof-unified-incidence-skew_trace"></a>[`Unified.Incidence.skew_trace`](formal/Unified/SliceCodimension.lean#L33) | [SliceCodimension.lean · L33](formal/Unified/SliceCodimension.lean#L33) |
| <a id="proof-unified-incidence-extract_diagonal"></a>[`Unified.Incidence.extract_diagonal`](formal/Unified/SliceCodimension.lean#L36) | [SliceCodimension.lean · L36](formal/Unified/SliceCodimension.lean#L36) |
| <a id="proof-unified-incidence-value_at_one"></a>[`Unified.Incidence.value_at_one`](formal/Unified/SliceCodimension.lean#L48) | [SliceCodimension.lean · L48](formal/Unified/SliceCodimension.lean#L48) |
| <a id="proof-unified-incidence-gauge_onto"></a>[`Unified.Incidence.gauge_onto`](formal/Unified/SliceCodimension.lean#L53) | [SliceCodimension.lean · L53](formal/Unified/SliceCodimension.lean#L53) |
| <a id="proof-unified-incidence-slice_dimension"></a>[`Unified.Incidence.slice_dimension`](formal/Unified/SliceCodimension.lean#L72) | [SliceCodimension.lean · L72](formal/Unified/SliceCodimension.lean#L72) |

### [SliceRepresentative](formal/Unified/SliceRepresentative.lean)

将变换后的轨道写入线性子空间 · Placing transformed paths in a linear subspace

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-incidence-represent"></a>[`Unified.Incidence.represent`](formal/Unified/SliceRepresentative.lean#L24) | [SliceRepresentative.lean · L24](formal/Unified/SliceRepresentative.lean#L24) |
| <a id="proof-unified-incidence-rotate_affine"></a>[`Unified.Incidence.rotate_affine`](formal/Unified/SliceRepresentative.lean#L38) | [SliceRepresentative.lean · L38](formal/Unified/SliceRepresentative.lean#L38) |
| <a id="proof-unified-incidence-rotate_generator"></a>[`Unified.Incidence.rotate_generator`](formal/Unified/SliceRepresentative.lean#L47) | [SliceRepresentative.lean · L47](formal/Unified/SliceRepresentative.lean#L47) |
| <a id="proof-unified-incidence-off_diag"></a>[`Unified.Incidence.off_diag`](formal/Unified/SliceRepresentative.lean#L56) | [SliceRepresentative.lean · L56](formal/Unified/SliceRepresentative.lean#L56) |
| <a id="proof-unified-incidence-row_real"></a>[`Unified.Incidence.row_real`](formal/Unified/SliceRepresentative.lean#L60) | [SliceRepresentative.lean · L60](formal/Unified/SliceRepresentative.lean#L60) |
| <a id="proof-unified-incidence-fit_slice"></a>[`Unified.Incidence.fit_slice`](formal/Unified/SliceRepresentative.lean#L64) | [SliceRepresentative.lean · L64](formal/Unified/SliceRepresentative.lean#L64) |

### [SliceWitness](formal/Unified/SliceWitness.lean)

每个例外时间组都有规范代表 · Existence of a representative for each exceptional tuple

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-incidence-in_slice"></a>[`Unified.Incidence.in_slice`](formal/Unified/SliceWitness.lean#L27) | [SliceWitness.lean · L27](formal/Unified/SliceWitness.lean#L27) |

### [SliceBound](formal/Unified/SliceBound.lean)

酉对称性改进的维数界 · Improved dimension bound by unitary symmetry

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-incidence-slice_cover"></a>[`Unified.Incidence.slice_cover`](formal/Unified/SliceBound.lean#L27) | [SliceBound.lean · L27](formal/Unified/SliceBound.lean#L27) |
| <a id="proof-unified-incidence-limit_parameters"></a>[`Unified.Incidence.limit_parameters`](formal/Unified/SliceBound.lean#L37) | [SliceBound.lean · L37](formal/Unified/SliceBound.lean#L37) |
| <a id="proof-unified-incidence-slice_bound"></a>[`Unified.Incidence.slice_bound`](formal/Unified/SliceBound.lean#L45) | [SliceBound.lean · L45](formal/Unified/SliceBound.lean#L45) |
| <a id="proof-unified-incidence-slice_generic"></a>[`Unified.Incidence.slice_generic`](formal/Unified/SliceBound.lean#L63) | [SliceBound.lean · L63](formal/Unified/SliceBound.lean#L63) |

### [PaperSlice](formal/Unified/PaperSlice.lean)

定理 55 加强版及指定开集内的采样 · Refinement of Theorem 55 and sampling in prescribed open sets

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-paper-t55_refined"></a>[`Unified.Paper.T55_refined`](formal/Unified/PaperSlice.lean#L16) | [PaperSlice.lean · L16](formal/Unified/PaperSlice.lean#L16) |
| <a id="proof-unified-paper-t55_box"></a>[`Unified.Paper.T55_box`](formal/Unified/PaperSlice.lean#L27) | [PaperSlice.lean · L27](formal/Unified/PaperSlice.lean#L27) |

### [NearLog](formal/Unified/NearLog.lean)

亚纯函数对实对数的逼近障碍 · Obstruction to approximating the logarithm by meromorphic functions

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-tolerance-minimum_power"></a>[`Unified.Tolerance.minimum_power`](formal/Unified/NearLog.lean#L19) | [NearLog.lean · L19](formal/Unified/NearLog.lean#L19) |
| <a id="proof-unified-tolerance-no_near_log"></a>[`Unified.Tolerance.no_near_log`](formal/Unified/NearLog.lean#L32) | [NearLog.lean · L32](formal/Unified/NearLog.lean#L32) |

### [FlatLog](formal/Unified/FlatLog.lean)

任意高阶逼近迫使两个解析系数消失 · Arbitrarily high orders force both analytic coefficients to vanish

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-tolerance-flat_log"></a>[`Unified.Tolerance.flat_log`](formal/Unified/FlatLog.lean#L19) | [FlatLog.lean · L19](formal/Unified/FlatLog.lean#L19) |

### [FlatSamples](formal/Unified/FlatSamples.lean)

逐阶误差条件与带容差的熵读数 · Order-by-order tolerance and approximate entropy readings

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-tolerance-smallat-accumulates"></a>[`Unified.Tolerance.SmallAt.accumulates`](formal/Unified/FlatSamples.lean#L22) | [FlatSamples.lean · L22](formal/Unified/FlatSamples.lean#L22) |
| <a id="proof-unified-tolerance-close_natural"></a>[`Unified.Tolerance.close_natural`](formal/Unified/FlatSamples.lean#L25) | [FlatSamples.lean · L25](formal/Unified/FlatSamples.lean#L25) |
| <a id="proof-unified-tolerance-flat_sum"></a>[`Unified.Tolerance.flat_sum`](formal/Unified/FlatSamples.lean#L37) | [FlatSamples.lean · L37](formal/Unified/FlatSamples.lean#L37) |

### [ExactContact](formal/Unified/ExactContact.lean)

恢复精确命中及全轴延拓 · Recovery of exact hits and a global extension

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-tolerance-exact_hits"></a>[`Unified.Tolerance.exact_hits`](formal/Unified/ExactContact.lean#L19) | [ExactContact.lean · L19](formal/Unified/ExactContact.lean#L19) |
| <a id="proof-unified-tolerance-exact_profile"></a>[`Unified.Tolerance.exact_profile`](formal/Unified/ExactContact.lean#L39) | [ExactContact.lean · L39](formal/Unified/ExactContact.lean#L39) |
| <a id="proof-unified-tolerance-exact_orbit"></a>[`Unified.Tolerance.exact_orbit`](formal/Unified/ExactContact.lean#L46) | [ExactContact.lean · L46](formal/Unified/ExactContact.lean#L46) |
| <a id="proof-unified-tolerance-exact_window"></a>[`Unified.Tolerance.exact_window`](formal/Unified/ExactContact.lean#L51) | [ExactContact.lean · L51](formal/Unified/ExactContact.lean#L51) |

### [ToleranceCover](formal/Unified/ToleranceCover.lean)

逐阶条件失败产生的有限幂次覆盖 · Finite power cover from failure of high-order contact

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-tolerance-neighborhood_power"></a>[`Unified.Tolerance.neighborhood_power`](formal/Unified/ToleranceCover.lean#L17) | [ToleranceCover.lean · L17](formal/Unified/ToleranceCover.lean#L17) |
| <a id="proof-unified-tolerance-power_cover"></a>[`Unified.Tolerance.power_cover`](formal/Unified/ToleranceCover.lean#L26) | [ToleranceCover.lean · L26](formal/Unified/ToleranceCover.lean#L26) |

### [ChordMinorant](formal/Unified/ChordMinorant.lean)

单位圆弦长乘积的上界与零点 · Bounds and zeros for a product of chords on the circle

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-tolerance-chord_eval"></a>[`Unified.Tolerance.chord_eval`](formal/Unified/ChordMinorant.lean#L22) | [ChordMinorant.lean · L22](formal/Unified/ChordMinorant.lean#L22) |
| <a id="proof-unified-tolerance-chord_zeros"></a>[`Unified.Tolerance.chord_zeros`](formal/Unified/ChordMinorant.lean#L26) | [ChordMinorant.lean · L26](formal/Unified/ChordMinorant.lean#L26) |
| <a id="proof-unified-tolerance-chord_norm"></a>[`Unified.Tolerance.chord_norm`](formal/Unified/ChordMinorant.lean#L32) | [ChordMinorant.lean · L32](formal/Unified/ChordMinorant.lean#L32) |
| <a id="proof-unified-tolerance-chord_time"></a>[`Unified.Tolerance.chord_time`](formal/Unified/ChordMinorant.lean#L38) | [ChordMinorant.lean · L38](formal/Unified/ChordMinorant.lean#L38) |
| <a id="proof-unified-tolerance-chord_factor"></a>[`Unified.Tolerance.chord_factor`](formal/Unified/ChordMinorant.lean#L48) | [ChordMinorant.lean · L48](formal/Unified/ChordMinorant.lean#L48) |

### [SmallClock](formal/Unified/SmallClock.lean)

用有限谐波构造容差内的非零信号 · A nonzero harmonic signal within tolerance

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-tolerance-minorant"></a>[`Unified.Tolerance.minorant`](formal/Unified/SmallClock.lean#L18) | [SmallClock.lean · L18](formal/Unified/SmallClock.lean#L18) |
| <a id="proof-unified-tolerance-small_clock"></a>[`Unified.Tolerance.small_clock`](formal/Unified/SmallClock.lean#L37) | [SmallClock.lean · L37](formal/Unified/SmallClock.lean#L37) |

### [PositiveReading](formal/Unified/PositiveReading.lean)

严格正态附近的解析读数与局部增量界 · Analytic readings and local bounds near a positive definite state

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-tolerance-proxy"></a>[`Unified.Tolerance.proxy`](formal/Unified/PositiveReading.lean#L19) | [PositiveReading.lean · L19](formal/Unified/PositiveReading.lean#L19) |
| <a id="proof-unified-tolerance-attenuate"></a>[`Unified.Tolerance.attenuate`](formal/Unified/PositiveReading.lean#L45) | [PositiveReading.lean · L45](formal/Unified/PositiveReading.lean#L45) |
| <a id="proof-unified-tolerance-small_reading"></a>[`Unified.Tolerance.small_reading`](formal/Unified/PositiveReading.lean#L53) | [PositiveReading.lean · L53](formal/Unified/PositiveReading.lean#L53) |

### [AmplitudeLine](formal/Unified/AmplitudeLine.lean)

单个振幅参数与相位约化 · One amplitude parameter and reduction by phases

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-tolerance-axis_bound"></a>[`Unified.Tolerance.axis_bound`](formal/Unified/AmplitudeLine.lean#L26) | [AmplitudeLine.lean · L26](formal/Unified/AmplitudeLine.lean#L26) |
| <a id="proof-unified-tolerance-amplitude_analytic"></a>[`Unified.Tolerance.amplitude_analytic`](formal/Unified/AmplitudeLine.lean#L31) | [AmplitudeLine.lean · L31](formal/Unified/AmplitudeLine.lean#L31) |
| <a id="proof-unified-tolerance-gain_control"></a>[`Unified.Tolerance.gain_control`](formal/Unified/AmplitudeLine.lean#L43) | [AmplitudeLine.lean · L43](formal/Unified/AmplitudeLine.lean#L43) |
| <a id="proof-unified-tolerance-reduce_phase"></a>[`Unified.Tolerance.reduce_phase`](formal/Unified/AmplitudeLine.lean#L53) | [AmplitudeLine.lean · L53](formal/Unified/AmplitudeLine.lean#L53) |

### [ToleranceWitness](formal/Unified/ToleranceWitness.lean)

任意给定误差内的正定非刚性反例 · Positive definite nonrigid witnesses within prescribed errors

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-tolerance-phase_control"></a>[`Unified.Tolerance.phase_control`](formal/Unified/ToleranceWitness.lean#L21) | [ToleranceWitness.lean · L21](formal/Unified/ToleranceWitness.lean#L21) |
| <a id="proof-unified-tolerance-attenuated_orbit"></a>[`Unified.Tolerance.attenuated_orbit`](formal/Unified/ToleranceWitness.lean#L33) | [ToleranceWitness.lean · L33](formal/Unified/ToleranceWitness.lean#L33) |
| <a id="proof-unified-tolerance-counter"></a>[`Unified.Tolerance.counter`](formal/Unified/ToleranceWitness.lean#L54) | [ToleranceWitness.lean · L54](formal/Unified/ToleranceWitness.lean#L54) |

### [ToleranceCriterion](formal/Unified/ToleranceCriterion.lean)

标量容差决定刚性的充要条件 · Necessary and sufficient scalar tolerance condition

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-tolerance-hidden_window"></a>[`Unified.Tolerance.hidden_window`](formal/Unified/ToleranceCriterion.lean#L37) | [ToleranceCriterion.lean · L37](formal/Unified/ToleranceCriterion.lean#L37) |
| <a id="proof-unified-tolerance-sufficient"></a>[`Unified.Tolerance.sufficient`](formal/Unified/ToleranceCriterion.lean#L49) | [ToleranceCriterion.lean · L49](formal/Unified/ToleranceCriterion.lean#L49) |
| <a id="proof-unified-tolerance-necessary"></a>[`Unified.Tolerance.necessary`](formal/Unified/ToleranceCriterion.lean#L57) | [ToleranceCriterion.lean · L57](formal/Unified/ToleranceCriterion.lean#L57) |
| <a id="proof-unified-tolerance-criterion_on"></a>[`Unified.Tolerance.criterion_on`](formal/Unified/ToleranceCriterion.lean#L67) | [ToleranceCriterion.lean · L67](formal/Unified/ToleranceCriterion.lean#L67) |

### [ToleranceSequence](formal/Unified/ToleranceSequence.lean)

单列样本表述与解析误差的零点 · Single-sequence formulation and zeros of analytic errors

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-tolerance-sequence_iff"></a>[`Unified.Tolerance.sequence_iff`](formal/Unified/ToleranceSequence.lean#L21) | [ToleranceSequence.lean · L21](formal/Unified/ToleranceSequence.lean#L21) |
| <a id="proof-unified-tolerance-analytic_tolerance"></a>[`Unified.Tolerance.analytic_tolerance`](formal/Unified/ToleranceSequence.lean#L48) | [ToleranceSequence.lean · L48](formal/Unified/ToleranceSequence.lean#L48) |

### [EntropyModulus](formal/Unified/EntropyModulus.lean)

含零点的标量熵平方根界 · Square-root bound on scalar entropy including zero

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-nearby-log_small"></a>[`Unified.Nearby.log_small`](formal/Unified/EntropyModulus.lean#L15) | [EntropyModulus.lean · L15](formal/Unified/EntropyModulus.lean#L15) |
| <a id="proof-unified-nearby-log_ratio"></a>[`Unified.Nearby.log_ratio`](formal/Unified/EntropyModulus.lean#L26) | [EntropyModulus.lean · L26](formal/Unified/EntropyModulus.lean#L26) |
| <a id="proof-unified-nearby-scalar_ordered"></a>[`Unified.Nearby.scalar_ordered`](formal/Unified/EntropyModulus.lean#L38) | [EntropyModulus.lean · L38](formal/Unified/EntropyModulus.lean#L38) |
| <a id="proof-unified-nearby-scalar"></a>[`Unified.Nearby.scalar`](formal/Unified/EntropyModulus.lean#L54) | [EntropyModulus.lean · L54](formal/Unified/EntropyModulus.lean#L54) |

### [MatrixDistance](formal/Unified/MatrixDistance.lean)

逐元平方和及其酉不变性 · Entrywise squared distance and its unitary invariance

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-nearby-energy_eq"></a>[`Unified.Nearby.energy_eq`](formal/Unified/MatrixDistance.lean#L18) | [MatrixDistance.lean · L18](formal/Unified/MatrixDistance.lean#L18) |
| <a id="proof-unified-nearby-entry_bound"></a>[`Unified.Nearby.entry_bound`](formal/Unified/MatrixDistance.lean#L25) | [MatrixDistance.lean · L25](formal/Unified/MatrixDistance.lean#L25) |
| <a id="proof-unified-nearby-distance_change"></a>[`Unified.Nearby.distance_change`](formal/Unified/MatrixDistance.lean#L34) | [MatrixDistance.lean · L34](formal/Unified/MatrixDistance.lean#L34) |
| <a id="proof-unified-nearby-weight_row"></a>[`Unified.Nearby.weight_row`](formal/Unified/MatrixDistance.lean#L44) | [MatrixDistance.lean · L44](formal/Unified/MatrixDistance.lean#L44) |
| <a id="proof-unified-nearby-weight_column"></a>[`Unified.Nearby.weight_column`](formal/Unified/MatrixDistance.lean#L52) | [MatrixDistance.lean · L52](formal/Unified/MatrixDistance.lean#L52) |

### [SpectralDistance](formal/Unified/SpectralDistance.lean)

用本征基重叠表示平方距离 · Squared distance in terms of eigenbasis overlaps

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-nearby-left_diag"></a>[`Unified.Nearby.left_diag`](formal/Unified/SpectralDistance.lean#L18) | [SpectralDistance.lean · L18](formal/Unified/SpectralDistance.lean#L18) |
| <a id="proof-unified-nearby-right_diag"></a>[`Unified.Nearby.right_diag`](formal/Unified/SpectralDistance.lean#L26) | [SpectralDistance.lean · L26](formal/Unified/SpectralDistance.lean#L26) |
| <a id="proof-unified-nearby-cross_entry"></a>[`Unified.Nearby.cross_entry`](formal/Unified/SpectralDistance.lean#L34) | [SpectralDistance.lean · L34](formal/Unified/SpectralDistance.lean#L34) |
| <a id="proof-unified-nearby-distance_formula"></a>[`Unified.Nearby.distance_formula`](formal/Unified/SpectralDistance.lean#L42) | [SpectralDistance.lean · L42](formal/Unified/SpectralDistance.lean#L42) |

### [OverlapAverage](formal/Unified/OverlapAverage.lean)

双随机权重的两次柯西不等式 · Two Cauchy–Schwarz bounds with doubly stochastic weights

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-nearby-average"></a>[`Unified.Nearby.average`](formal/Unified/OverlapAverage.lean#L16) | [OverlapAverage.lean · L16](formal/Unified/OverlapAverage.lean#L16) |
| <a id="proof-unified-nearby-discrepancy"></a>[`Unified.Nearby.discrepancy`](formal/Unified/OverlapAverage.lean#L28) | [OverlapAverage.lean · L28](formal/Unified/OverlapAverage.lean#L28) |
| <a id="proof-unified-nearby-square_root_average"></a>[`Unified.Nearby.square_root_average`](formal/Unified/OverlapAverage.lean#L36) | [OverlapAverage.lean · L36](formal/Unified/OverlapAverage.lean#L36) |

### [StateModulus](formal/Unified/StateModulus.lean)

态的熵亏损连续性界 · Continuity bound on state entropy deficits

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-nearby-eigen_upper"></a>[`Unified.Nearby.eigen_upper`](formal/Unified/StateModulus.lean#L17) | [StateModulus.lean · L17](formal/Unified/StateModulus.lean#L17) |
| <a id="proof-unified-nearby-comparison"></a>[`Unified.Nearby.comparison`](formal/Unified/StateModulus.lean#L23) | [StateModulus.lean · L23](formal/Unified/StateModulus.lean#L23) |

### [SmallBudgets](formal/Unified/SmallBudgets.lean)

逐阶条件在缩放、筛选与开方下的稳定性 · High-order contact under scaling, selection and square roots

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-nearby-unit_distance"></a>[`Unified.Nearby.unit_distance`](formal/Unified/SmallBudgets.lean#L15) | [SmallBudgets.lean · L15](formal/Unified/SmallBudgets.lean#L15) |
| <a id="proof-unified-nearby-scaled"></a>[`Unified.Nearby.scaled`](formal/Unified/SmallBudgets.lean#L19) | [SmallBudgets.lean · L19](formal/Unified/SmallBudgets.lean#L19) |
| <a id="proof-unified-nearby-shrink"></a>[`Unified.Nearby.shrink`](formal/Unified/SmallBudgets.lean#L31) | [SmallBudgets.lean · L31](formal/Unified/SmallBudgets.lean#L31) |
| <a id="proof-unified-nearby-enlarged"></a>[`Unified.Nearby.enlarged`](formal/Unified/SmallBudgets.lean#L40) | [SmallBudgets.lean · L40](formal/Unified/SmallBudgets.lean#L40) |

### [ApproximateStates](formal/Unified/ApproximateStates.lean)

从附近合法态恢复线性约束 · Recovering linear constraints from nearby states

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-nearby-sample-nonneg"></a>[`Unified.Nearby.Sample.nonneg`](formal/Unified/ApproximateStates.lean#L21) | [ApproximateStates.lean · L21](formal/Unified/ApproximateStates.lean#L21) |
| <a id="proof-unified-nearby-same_matrix"></a>[`Unified.Nearby.same_matrix`](formal/Unified/ApproximateStates.lean#L24) | [ApproximateStates.lean · L24](formal/Unified/ApproximateStates.lean#L24) |
| <a id="proof-unified-nearby-norm_control"></a>[`Unified.Nearby.norm_control`](formal/Unified/ApproximateStates.lean#L27) | [ApproximateStates.lean · L27](formal/Unified/ApproximateStates.lean#L27) |
| <a id="proof-unified-nearby-linear_value"></a>[`Unified.Nearby.linear_value`](formal/Unified/ApproximateStates.lean#L37) | [ApproximateStates.lean · L37](formal/Unified/ApproximateStates.lean#L37) |
| <a id="proof-unified-nearby-affine"></a>[`Unified.Nearby.affine`](formal/Unified/ApproximateStates.lean#L57) | [ApproximateStates.lean · L57](formal/Unified/ApproximateStates.lean#L57) |

### [NegativeCost](formal/Unified/NegativeCost.lean)

负本征值的距离代价与非零分支的幂下界 · Distance cost of negative eigenvalues and a power gap for labels

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-nearby-negative"></a>[`Unified.Nearby.negative`](formal/Unified/NegativeCost.lean#L16) | [NegativeCost.lean · L16](formal/Unified/NegativeCost.lean#L16) |
| <a id="proof-unified-nearby-power_gap"></a>[`Unified.Nearby.power_gap`](formal/Unified/NegativeCost.lean#L39) | [NegativeCost.lean · L39](formal/Unified/NegativeCost.lean#L39) |

### [NearbyReadings](formal/Unified/NearbyReadings.lean)

筛出合法样本并恢复精确读数 · Retaining valid samples and recovering exact readings

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-nearby-realized"></a>[`Unified.Nearby.realized`](formal/Unified/NearbyReadings.lean#L17) | [NearbyReadings.lean · L17](formal/Unified/NearbyReadings.lean#L17) |
| <a id="proof-unified-nearby-transfer"></a>[`Unified.Nearby.transfer`](formal/Unified/NearbyReadings.lean#L35) | [NearbyReadings.lean · L35](formal/Unified/NearbyReadings.lean#L35) |
| <a id="proof-unified-nearby-near_hits"></a>[`Unified.Nearby.near_hits`](formal/Unified/NearbyReadings.lean#L42) | [NearbyReadings.lean · L42](formal/Unified/NearbyReadings.lean#L42) |
| <a id="proof-unified-nearby-near_profile"></a>[`Unified.Nearby.near_profile`](formal/Unified/NearbyReadings.lean#L49) | [NearbyReadings.lean · L49](formal/Unified/NearbyReadings.lean#L49) |

### [ReferenceDistance](formal/Unified/ReferenceDistance.lean)

分块轨道与参考态的距离公式 · Distance from a block trajectory to its reference

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-nearby-side_star"></a>[`Unified.Nearby.side_star`](formal/Unified/ReferenceDistance.lean#L20) | [ReferenceDistance.lean · L20](formal/Unified/ReferenceDistance.lean#L20) |
| <a id="proof-unified-nearby-pack_difference"></a>[`Unified.Nearby.pack_difference`](formal/Unified/ReferenceDistance.lean#L25) | [ReferenceDistance.lean · L25](formal/Unified/ReferenceDistance.lean#L25) |
| <a id="proof-unified-nearby-amplitude_cost"></a>[`Unified.Nearby.amplitude_cost`](formal/Unified/ReferenceDistance.lean#L32) | [ReferenceDistance.lean · L32](formal/Unified/ReferenceDistance.lean#L32) |

### [JointBudget](formal/Unified/JointBudget.lean)

联合误差的共同见证与逐点选择 · Common witnesses and pointwise choice for joint errors

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-nearby-combine"></a>[`Unified.Nearby.combine`](formal/Unified/JointBudget.lean#L25) | [JointBudget.lean · L25](formal/Unified/JointBudget.lean#L25) |
| <a id="proof-unified-nearby-choose_witness"></a>[`Unified.Nearby.choose_witness`](formal/Unified/JointBudget.lean#L29) | [JointBudget.lean · L29](formal/Unified/JointBudget.lean#L29) |
| <a id="proof-unified-nearby-pair_control"></a>[`Unified.Nearby.pair_control`](formal/Unified/JointBudget.lean#L40) | [JointBudget.lean · L40](formal/Unified/JointBudget.lean#L40) |

### [JointObstruction](formal/Unified/JointObstruction.lean)

同时控制矩阵距离与读数的正定反例对 · Positive definite paired examples controlling distance and reading

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-nearby-obstruction"></a>[`Unified.Nearby.obstruction`](formal/Unified/JointObstruction.lean#L27) | [JointObstruction.lean · L27](formal/Unified/JointObstruction.lean#L27) |
| <a id="proof-unified-nearby-required"></a>[`Unified.Nearby.required`](formal/Unified/JointObstruction.lean#L48) | [JointObstruction.lean · L48](formal/Unified/JointObstruction.lean#L48) |

### [JointCriterion](formal/Unified/JointCriterion.lean)

联合容差下的轨道与输出判据 · Orbit and output criteria for joint tolerances

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-nearby-observed_window"></a>[`Unified.Nearby.observed_window`](formal/Unified/JointCriterion.lean#L20) | [JointCriterion.lean · L20](formal/Unified/JointCriterion.lean#L20) |
| <a id="proof-unified-nearby-model_window"></a>[`Unified.Nearby.model_window`](formal/Unified/JointCriterion.lean#L33) | [JointCriterion.lean · L33](formal/Unified/JointCriterion.lean#L33) |
| <a id="proof-unified-nearby-sharp"></a>[`Unified.Nearby.sharp`](formal/Unified/JointCriterion.lean#L46) | [JointCriterion.lean · L46](formal/Unified/JointCriterion.lean#L46) |

### [AnalyticTolerance](formal/Unified/AnalyticTolerance.lean)

解析误差的共同零点与固定幂次反例 · Common zeros of analytic tolerances and fixed power obstructions

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-nearby-dominated"></a>[`Unified.Nearby.dominated`](formal/Unified/AnalyticTolerance.lean#L19) | [AnalyticTolerance.lean · L19](formal/Unified/AnalyticTolerance.lean#L19) |
| <a id="proof-unified-nearby-power_fails"></a>[`Unified.Nearby.power_fails`](formal/Unified/AnalyticTolerance.lean#L31) | [AnalyticTolerance.lean · L31](formal/Unified/AnalyticTolerance.lean#L31) |
| <a id="proof-unified-nearby-analytic_zeros"></a>[`Unified.Nearby.analytic_zeros`](formal/Unified/AnalyticTolerance.lean#L40) | [AnalyticTolerance.lean · L40](formal/Unified/AnalyticTolerance.lean#L40) |

### [RapidTolerance](formal/Unified/RapidTolerance.lean)

在去心邻域内快于任意幂次的正误差 · Positive errors decaying faster than powers off the limit

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-nearby-rapid_pos"></a>[`Unified.Nearby.rapid_pos`](formal/Unified/RapidTolerance.lean#L21) | [RapidTolerance.lean · L21](formal/Unified/RapidTolerance.lean#L21) |
| <a id="proof-unified-nearby-rapid_small"></a>[`Unified.Nearby.rapid_small`](formal/Unified/RapidTolerance.lean#L23) | [RapidTolerance.lean · L23](formal/Unified/RapidTolerance.lean#L23) |
| <a id="proof-unified-nearby-positive_choice"></a>[`Unified.Nearby.positive_choice`](formal/Unified/RapidTolerance.lean#L43) | [RapidTolerance.lean · L43](formal/Unified/RapidTolerance.lean#L43) |

### [MinorantPolynomial](formal/Unified/MinorantPolynomial.lean)

由有限覆盖构造非零实多项式 · A nonzero real polynomial from a finite cover

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-nearby-poly_eval"></a>[`Unified.Nearby.poly_eval`](formal/Unified/MinorantPolynomial.lean#L20) | [MinorantPolynomial.lean · L20](formal/Unified/MinorantPolynomial.lean#L20) |
| <a id="proof-unified-nearby-poly_nonzero"></a>[`Unified.Nearby.poly_nonzero`](formal/Unified/MinorantPolynomial.lean#L24) | [MinorantPolynomial.lean · L24](formal/Unified/MinorantPolynomial.lean#L24) |
| <a id="proof-unified-nearby-common_scale"></a>[`Unified.Nearby.common_scale`](formal/Unified/MinorantPolynomial.lean#L30) | [MinorantPolynomial.lean · L30](formal/Unified/MinorantPolynomial.lean#L30) |
| <a id="proof-unified-nearby-poly_bound"></a>[`Unified.Nearby.poly_bound`](formal/Unified/MinorantPolynomial.lean#L38) | [MinorantPolynomial.lean · L38](formal/Unified/MinorantPolynomial.lean#L38) |

### [PolynomialTolerance](formal/Unified/PolynomialTolerance.lean)

实多项式检验与实解析函数检验的等价性 · Equivalence of real polynomial and analytic tests

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-nearby-analytic_eval"></a>[`Unified.Nearby.analytic_eval`](formal/Unified/PolynomialTolerance.lean#L20) | [PolynomialTolerance.lean · L20](formal/Unified/PolynomialTolerance.lean#L20) |
| <a id="proof-unified-nearby-polynomial_test"></a>[`Unified.Nearby.polynomial_test`](formal/Unified/PolynomialTolerance.lean#L24) | [PolynomialTolerance.lean · L24](formal/Unified/PolynomialTolerance.lean#L24) |
| <a id="proof-unified-nearby-analytic_test"></a>[`Unified.Nearby.analytic_test`](formal/Unified/PolynomialTolerance.lean#L49) | [PolynomialTolerance.lean · L49](formal/Unified/PolynomialTolerance.lean#L49) |

### [PaperTolerance](formal/Unified/PaperTolerance.lean)

读数误差及附近态的定理 61–64 · Theorems 61–64 on reading errors and nearby states

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-paper-t61"></a>[`Unified.Paper.T61`](formal/Unified/PaperTolerance.lean#L16) | [PaperTolerance.lean · L16](formal/Unified/PaperTolerance.lean#L16) |
| <a id="proof-unified-paper-t61_sequence"></a>[`Unified.Paper.T61_sequence`](formal/Unified/PaperTolerance.lean#L21) | [PaperTolerance.lean · L21](formal/Unified/PaperTolerance.lean#L21) |
| <a id="proof-unified-paper-t62"></a>[`Unified.Paper.T62`](formal/Unified/PaperTolerance.lean#L24) | [PaperTolerance.lean · L24](formal/Unified/PaperTolerance.lean#L24) |
| <a id="proof-unified-paper-t63"></a>[`Unified.Paper.T63`](formal/Unified/PaperTolerance.lean#L31) | [PaperTolerance.lean · L31](formal/Unified/PaperTolerance.lean#L31) |
| <a id="proof-unified-paper-t64"></a>[`Unified.Paper.T64`](formal/Unified/PaperTolerance.lean#L36) | [PaperTolerance.lean · L36](formal/Unified/PaperTolerance.lean#L36) |
| <a id="proof-unified-paper-t64_hidden"></a>[`Unified.Paper.T64_hidden`](formal/Unified/PaperTolerance.lean#L44) | [PaperTolerance.lean · L44](formal/Unified/PaperTolerance.lean#L44) |
| <a id="proof-unified-paper-t64_profile"></a>[`Unified.Paper.T64_profile`](formal/Unified/PaperTolerance.lean#L50) | [PaperTolerance.lean · L50](formal/Unified/PaperTolerance.lean#L50) |

### [PaperNearby](formal/Unified/PaperNearby.lean)

联合误差及其精确刻画的定理 65–67 · Theorems 65–67 characterizing joint errors

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-paper-t65"></a>[`Unified.Paper.T65`](formal/Unified/PaperNearby.lean#L15) | [PaperNearby.lean · L15](formal/Unified/PaperNearby.lean#L15) |
| <a id="proof-unified-paper-t65_pair"></a>[`Unified.Paper.T65_pair`](formal/Unified/PaperNearby.lean#L21) | [PaperNearby.lean · L21](formal/Unified/PaperNearby.lean#L21) |
| <a id="proof-unified-paper-t66"></a>[`Unified.Paper.T66`](formal/Unified/PaperNearby.lean#L26) | [PaperNearby.lean · L26](formal/Unified/PaperNearby.lean#L26) |
| <a id="proof-unified-paper-t67"></a>[`Unified.Paper.T67`](formal/Unified/PaperNearby.lean#L34) | [PaperNearby.lean · L34](formal/Unified/PaperNearby.lean#L34) |
| <a id="proof-unified-paper-t67_positive"></a>[`Unified.Paper.T67_positive`](formal/Unified/PaperNearby.lean#L40) | [PaperNearby.lean · L40](formal/Unified/PaperNearby.lean#L40) |
| <a id="proof-unified-paper-t67_power"></a>[`Unified.Paper.T67_power`](formal/Unified/PaperNearby.lean#L47) | [PaperNearby.lean · L47](formal/Unified/PaperNearby.lean#L47) |

### [EntropyChart](formal/Unified/EntropyChart.lean)

最大混合态附近的实解析矩阵对数与熵亏损 · Real analytic matrix logarithm and entropy deficit near the mixed state

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-sharpsamples-local_log"></a>[`Unified.SharpSamples.local_log`](formal/Unified/EntropyChart.lean#L21) | [EntropyChart.lean · L21](formal/Unified/EntropyChart.lean#L21) |
| <a id="proof-unified-sharpsamples-trace_rot"></a>[`Unified.SharpSamples.trace_rot`](formal/Unified/EntropyChart.lean#L54) | [EntropyChart.lean · L54](formal/Unified/EntropyChart.lean#L54) |
| <a id="proof-unified-sharpsamples-trace_list"></a>[`Unified.SharpSamples.trace_list`](formal/Unified/EntropyChart.lean#L59) | [EntropyChart.lean · L59](formal/Unified/EntropyChart.lean#L59) |
| <a id="proof-unified-sharpsamples-exp_list"></a>[`Unified.SharpSamples.exp_list`](formal/Unified/EntropyChart.lean#L63) | [EntropyChart.lean · L63](formal/Unified/EntropyChart.lean#L63) |
| <a id="proof-unified-sharpsamples-exp_rot"></a>[`Unified.SharpSamples.exp_rot`](formal/Unified/EntropyChart.lean#L74) | [EntropyChart.lean · L74](formal/Unified/EntropyChart.lean#L74) |
| <a id="proof-unified-sharpsamples-trace_pair"></a>[`Unified.SharpSamples.trace_pair`](formal/Unified/EntropyChart.lean#L81) | [EntropyChart.lean · L81](formal/Unified/EntropyChart.lean#L81) |
| <a id="proof-unified-sharpsamples-scale_list"></a>[`Unified.SharpSamples.scale_list`](formal/Unified/EntropyChart.lean#L94) | [EntropyChart.lean · L94](formal/Unified/EntropyChart.lean#L94) |
| <a id="proof-unified-sharpsamples-normalized_sum"></a>[`Unified.SharpSamples.normalized_sum`](formal/Unified/EntropyChart.lean#L104) | [EntropyChart.lean · L104](formal/Unified/EntropyChart.lean#L104) |
| <a id="proof-unified-sharpsamples-normalized"></a>[`Unified.SharpSamples.normalized`](formal/Unified/EntropyChart.lean#L115) | [EntropyChart.lean · L115](formal/Unified/EntropyChart.lean#L115) |
| <a id="proof-unified-sharpsamples-in_slice"></a>[`Unified.SharpSamples.in_slice`](formal/Unified/EntropyChart.lean#L143) | [EntropyChart.lean · L143](formal/Unified/EntropyChart.lean#L143) |
| <a id="proof-unified-sharpsamples-output_inj"></a>[`Unified.SharpSamples.output_inj`](formal/Unified/EntropyChart.lean#L151) | [EntropyChart.lean · L151](formal/Unified/EntropyChart.lean#L151) |
| <a id="proof-unified-sharpsamples-coordinate"></a>[`Unified.SharpSamples.coordinate`](formal/Unified/EntropyChart.lean#L155) | [EntropyChart.lean · L155](formal/Unified/EntropyChart.lean#L155) |
| <a id="proof-unified-sharpsamples-mixed_id"></a>[`Unified.SharpSamples.mixed_id`](formal/Unified/EntropyChart.lean#L159) | [EntropyChart.lean · L159](formal/Unified/EntropyChart.lean#L159) |
| <a id="proof-unified-sharpsamples-chart"></a>[`Unified.SharpSamples.chart`](formal/Unified/EntropyChart.lean#L167) | [EntropyChart.lean · L167](formal/Unified/EntropyChart.lean#L167) |

### [CoherencePlane](formal/Unified/CoherencePlane.lean)

厄米矩阵的二维非对角平面与相位共轭 · Off-diagonal Hermitian plane and phase conjugation

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-sharpsamples-slot_trace"></a>[`Unified.SharpSamples.slot_trace`](formal/Unified/CoherencePlane.lean#L22) | [CoherencePlane.lean · L22](formal/Unified/CoherencePlane.lean#L22) |
| <a id="proof-unified-sharpsamples-slot_adjoint"></a>[`Unified.SharpSamples.slot_adjoint`](formal/Unified/CoherencePlane.lean#L31) | [CoherencePlane.lean · L31](formal/Unified/CoherencePlane.lean#L31) |
| <a id="proof-unified-sharpsamples-embed_loc"></a>[`Unified.SharpSamples.embed_loc`](formal/Unified/CoherencePlane.lean#L47) | [CoherencePlane.lean · L47](formal/Unified/CoherencePlane.lean#L47) |
| <a id="proof-unified-sharpsamples-place_loc"></a>[`Unified.SharpSamples.place_loc`](formal/Unified/CoherencePlane.lean#L52) | [CoherencePlane.lean · L52](formal/Unified/CoherencePlane.lean#L52) |
| <a id="proof-unified-sharpsamples-loc_coords"></a>[`Unified.SharpSamples.loc_coords`](formal/Unified/CoherencePlane.lean#L55) | [CoherencePlane.lean · L55](formal/Unified/CoherencePlane.lean#L55) |
| <a id="proof-unified-sharpsamples-pair_free"></a>[`Unified.SharpSamples.pair_free`](formal/Unified/CoherencePlane.lean#L63) | [CoherencePlane.lean · L63](formal/Unified/CoherencePlane.lean#L63) |
| <a id="proof-unified-sharpsamples-equal_readings"></a>[`Unified.SharpSamples.equal_readings`](formal/Unified/CoherencePlane.lean#L78) | [CoherencePlane.lean · L78](formal/Unified/CoherencePlane.lean#L78) |
| <a id="proof-unified-sharpsamples-turn"></a>[`Unified.SharpSamples.turn`](formal/Unified/CoherencePlane.lean#L87) | [CoherencePlane.lean · L87](formal/Unified/CoherencePlane.lean#L87) |
| <a id="proof-unified-sharpsamples-phase"></a>[`Unified.SharpSamples.phase`](formal/Unified/CoherencePlane.lean#L118) | [CoherencePlane.lean · L118](formal/Unified/CoherencePlane.lean#L118) |

### [RadialFrame](formal/Unified/RadialFrame.lean)

正则半径与三个相位的熵微分 · A regular radius and the entropy differential at three phases

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-sharpsamples-at_zero"></a>[`Unified.SharpSamples.at_zero`](formal/Unified/RadialFrame.lean#L19) | [RadialFrame.lean · L19](formal/Unified/RadialFrame.lean#L19) |
| <a id="proof-unified-sharpsamples-away"></a>[`Unified.SharpSamples.away`](formal/Unified/RadialFrame.lean#L29) | [RadialFrame.lean · L29](formal/Unified/RadialFrame.lean#L29) |
| <a id="proof-unified-sharpsamples-radius"></a>[`Unified.SharpSamples.radius`](formal/Unified/RadialFrame.lean#L39) | [RadialFrame.lean · L39](formal/Unified/RadialFrame.lean#L39) |
| <a id="proof-unified-sharpsamples-radial"></a>[`Unified.SharpSamples.radial`](formal/Unified/RadialFrame.lean#L73) | [RadialFrame.lean · L73](formal/Unified/RadialFrame.lean#L73) |
| <a id="proof-unified-sharpsamples-polar"></a>[`Unified.SharpSamples.polar`](formal/Unified/RadialFrame.lean#L79) | [RadialFrame.lean · L79](formal/Unified/RadialFrame.lean#L79) |
| <a id="proof-unified-sharpsamples-scaled_hit"></a>[`Unified.SharpSamples.scaled_hit`](formal/Unified/RadialFrame.lean#L134) | [RadialFrame.lean · L134](formal/Unified/RadialFrame.lean#L134) |
| <a id="proof-unified-sharpsamples-around"></a>[`Unified.SharpSamples.around`](formal/Unified/RadialFrame.lean#L150) | [RadialFrame.lean · L150](formal/Unified/RadialFrame.lean#L150) |

### [VisibleModes](formal/Unified/VisibleModes.lean)

补基并调整附加方向的读数响应 · Basis completion with normalized responses in the added directions

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-sharpsamples-pair_inj"></a>[`Unified.SharpSamples.pair_inj`](formal/Unified/VisibleModes.lean#L27) | [VisibleModes.lean · L27](formal/Unified/VisibleModes.lean#L27) |
| <a id="proof-unified-sharpsamples-complement"></a>[`Unified.SharpSamples.complement`](formal/Unified/VisibleModes.lean#L33) | [VisibleModes.lean · L33](formal/Unified/VisibleModes.lean#L33) |
| <a id="proof-unified-sharpsamples-tilted"></a>[`Unified.SharpSamples.tilted`](formal/Unified/VisibleModes.lean#L65) | [VisibleModes.lean · L65](formal/Unified/VisibleModes.lean#L65) |

### [SampleEvolution](formal/Unified/SampleEvolution.lean)

单个线性生成元、整圈返回与幂和分离 · One linear generator, full turns and separation by power sums

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-sharpsamples-march_ode"></a>[`Unified.SharpSamples.march_ode`](formal/Unified/SampleEvolution.lean#L44) | [SampleEvolution.lean · L44](formal/Unified/SampleEvolution.lean#L44) |
| <a id="proof-unified-sharpsamples-march_analytic"></a>[`Unified.SharpSamples.march_analytic`](formal/Unified/SampleEvolution.lean#L59) | [SampleEvolution.lean · L59](formal/Unified/SampleEvolution.lean#L59) |
| <a id="proof-unified-sharpsamples-follow_analytic"></a>[`Unified.SharpSamples.follow_analytic`](formal/Unified/SampleEvolution.lean#L81) | [SampleEvolution.lean · L81](formal/Unified/SampleEvolution.lean#L81) |
| <a id="proof-unified-sharpsamples-realize"></a>[`Unified.SharpSamples.realize`](formal/Unified/SampleEvolution.lean#L86) | [SampleEvolution.lean · L86](formal/Unified/SampleEvolution.lean#L86) |
| <a id="proof-unified-sharpsamples-growth_step"></a>[`Unified.SharpSamples.growth_step`](formal/Unified/SampleEvolution.lean#L121) | [SampleEvolution.lean · L121](formal/Unified/SampleEvolution.lean#L121) |
| <a id="proof-unified-sharpsamples-repeated"></a>[`Unified.SharpSamples.repeated`](formal/Unified/SampleEvolution.lean#L128) | [SampleEvolution.lean · L128](formal/Unified/SampleEvolution.lean#L128) |
| <a id="proof-unified-sharpsamples-returns"></a>[`Unified.SharpSamples.returns`](formal/Unified/SampleEvolution.lean#L136) | [SampleEvolution.lean · L136](formal/Unified/SampleEvolution.lean#L136) |
| <a id="proof-unified-sharpsamples-separate"></a>[`Unified.SharpSamples.separate`](formal/Unified/SampleEvolution.lean#L150) | [SampleEvolution.lean · L150](formal/Unified/SampleEvolution.lean#L150) |

### [SamplingDirections](formal/Unified/SamplingDirections.lean)

采样等式的一阶变化与非刚性开邻域 · First variations of samples and an open neighbourhood of nonrigidity

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-sharpsamples-samples"></a>[`Unified.SharpSamples.samples`](formal/Unified/SamplingDirections.lean#L33) | [SamplingDirections.lean · L33](formal/Unified/SamplingDirections.lean#L33) |
| <a id="proof-unified-sharpsamples-base_hits"></a>[`Unified.SharpSamples.base_hits`](formal/Unified/SamplingDirections.lean#L41) | [SamplingDirections.lean · L41](formal/Unified/SamplingDirections.lean#L41) |
| <a id="proof-unified-sharpsamples-row_return"></a>[`Unified.SharpSamples.row_return`](formal/Unified/SamplingDirections.lean#L52) | [SamplingDirections.lean · L52](formal/Unified/SamplingDirections.lean#L52) |
| <a id="proof-unified-sharpsamples-rows_separate"></a>[`Unified.SharpSamples.rows_separate`](formal/Unified/SamplingDirections.lean#L66) | [SamplingDirections.lean · L66](formal/Unified/SamplingDirections.lean#L66) |
| <a id="proof-unified-sharpsamples-at_start"></a>[`Unified.SharpSamples.at_start`](formal/Unified/SamplingDirections.lean#L91) | [SamplingDirections.lean · L91](formal/Unified/SamplingDirections.lean#L91) |
| <a id="proof-unified-sharpsamples-cross_velocity"></a>[`Unified.SharpSamples.cross_velocity`](formal/Unified/SamplingDirections.lean#L94) | [SamplingDirections.lean · L94](formal/Unified/SamplingDirections.lean#L94) |
| <a id="proof-unified-sharpsamples-cross_reading"></a>[`Unified.SharpSamples.cross_reading`](formal/Unified/SamplingDirections.lean#L102) | [SamplingDirections.lean · L102](formal/Unified/SamplingDirections.lean#L102) |
| <a id="proof-unified-sharpsamples-another_reading"></a>[`Unified.SharpSamples.another_reading`](formal/Unified/SamplingDirections.lean#L116) | [SamplingDirections.lean · L116](formal/Unified/SamplingDirections.lean#L116) |
| <a id="proof-unified-sharpsamples-open_failure"></a>[`Unified.SharpSamples.open_failure`](formal/Unified/SamplingDirections.lean#L126) | [SamplingDirections.lean · L126](formal/Unified/SamplingDirections.lean#L126) |

### [SamplingInverse](formal/Unified/SamplingInverse.lean)

参数微分可逆与采样时刻的独立扰动 · Invertible parameter differential and independent time perturbations

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-sharpsamples-line_test"></a>[`Unified.SharpSamples.line_test`](formal/Unified/SamplingInverse.lean#L21) | [SamplingInverse.lean · L21](formal/Unified/SamplingInverse.lean#L21) |
| <a id="proof-unified-sharpsamples-vary"></a>[`Unified.SharpSamples.vary`](formal/Unified/SamplingInverse.lean#L43) | [SamplingInverse.lean · L43](formal/Unified/SamplingInverse.lean#L43) |
| <a id="proof-unified-sharpsamples-observe_analytic"></a>[`Unified.SharpSamples.observe_analytic`](formal/Unified/SamplingInverse.lean#L90) | [SamplingInverse.lean · L90](formal/Unified/SamplingInverse.lean#L90) |
| <a id="proof-unified-sharpsamples-residual_analytic"></a>[`Unified.SharpSamples.residual_analytic`](formal/Unified/SamplingInverse.lean#L95) | [SamplingInverse.lean · L95](formal/Unified/SamplingInverse.lean#L95) |
| <a id="proof-unified-sharpsamples-zero_error"></a>[`Unified.SharpSamples.zero_error`](formal/Unified/SamplingInverse.lean#L103) | [SamplingInverse.lean · L103](formal/Unified/SamplingInverse.lean#L103) |
| <a id="proof-unified-sharpsamples-direction"></a>[`Unified.SharpSamples.direction`](formal/Unified/SamplingInverse.lean#L106) | [SamplingInverse.lean · L106](formal/Unified/SamplingInverse.lean#L106) |
| <a id="proof-unified-sharpsamples-nonsingular"></a>[`Unified.SharpSamples.nonsingular`](formal/Unified/SamplingInverse.lean#L124) | [SamplingInverse.lean · L124](formal/Unified/SamplingInverse.lean#L124) |

### [SamplingWindow](formal/Unified/SamplingWindow.lean)

基准椭圆与紧集上统一保持正定的反例 · The reference ellipse and positive definite failures on compact sets

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-sharpsamples-full_rank"></a>[`Unified.SharpSamples.full_rank`](formal/Unified/SamplingWindow.lean#L22) | [SamplingWindow.lean · L22](formal/Unified/SamplingWindow.lean#L22) |
| <a id="proof-unified-sharpsamples-all_phases"></a>[`Unified.SharpSamples.all_phases`](formal/Unified/SamplingWindow.lean#L36) | [SamplingWindow.lean · L36](formal/Unified/SamplingWindow.lean#L36) |
| <a id="proof-unified-sharpsamples-full_frame"></a>[`Unified.SharpSamples.full_frame`](formal/Unified/SamplingWindow.lean#L56) | [SamplingWindow.lean · L56](formal/Unified/SamplingWindow.lean#L56) |
| <a id="proof-unified-sharpsamples-full_system"></a>[`Unified.SharpSamples.full_system`](formal/Unified/SamplingWindow.lean#L94) | [SamplingWindow.lean · L94](formal/Unified/SamplingWindow.lean#L94) |
| <a id="proof-unified-sharpsamples-usable"></a>[`Unified.SharpSamples.usable`](formal/Unified/SamplingWindow.lean#L127) | [SamplingWindow.lean · L127](formal/Unified/SamplingWindow.lean#L127) |
| <a id="proof-unified-sharpsamples-local_failure"></a>[`Unified.SharpSamples.local_failure`](formal/Unified/SamplingWindow.lean#L149) | [SamplingWindow.lean · L149](formal/Unified/SamplingWindow.lean#L149) |
| <a id="proof-unified-sharpsamples-bad_open"></a>[`Unified.SharpSamples.bad_open`](formal/Unified/SamplingWindow.lean#L165) | [SamplingWindow.lean · L165](formal/Unified/SamplingWindow.lean#L165) |

### [SamplingClock](formal/Unified/SamplingClock.lean)

把整组失效时刻移入指定区间 · Placing a set of failing times in a prescribed interval

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-sharpsamples-retime"></a>[`Unified.SharpSamples.retime`](formal/Unified/SamplingClock.lean#L20) | [SamplingClock.lean · L20](formal/Unified/SamplingClock.lean#L20) |
| <a id="proof-unified-sharpsamples-fit_times"></a>[`Unified.SharpSamples.fit_times`](formal/Unified/SamplingClock.lean#L34) | [SamplingClock.lean · L34](formal/Unified/SamplingClock.lean#L34) |
| <a id="proof-unified-sharpsamples-fit_window"></a>[`Unified.SharpSamples.fit_window`](formal/Unified/SamplingClock.lean#L48) | [SamplingClock.lean · L48](formal/Unified/SamplingClock.lean#L48) |

### [CriticalWindows](formal/Unified/CriticalWindows.lean)

失效开盒、正测度与正定窗口的精确阈值 · Open boxes of failures, positive measure and the exact window threshold

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-sharpsamples-failure_box"></a>[`Unified.SharpSamples.failure_box`](formal/Unified/CriticalWindows.lean#L20) | [CriticalWindows.lean · L20](formal/Unified/CriticalWindows.lean#L20) |
| <a id="proof-unified-sharpsamples-critical_windows"></a>[`Unified.SharpSamples.critical_windows`](formal/Unified/CriticalWindows.lean#L45) | [CriticalWindows.lean · L45](formal/Unified/CriticalWindows.lean#L45) |
| <a id="proof-unified-sharpsamples-sharp"></a>[`Unified.SharpSamples.sharp`](formal/Unified/CriticalWindows.lean#L59) | [CriticalWindows.lean · L59](formal/Unified/CriticalWindows.lean#L59) |
| <a id="proof-unified-sharpsamples-failure-bad"></a>[`Unified.SharpSamples.Failure.bad`](formal/Unified/CriticalWindows.lean#L83) | [CriticalWindows.lean · L83](formal/Unified/CriticalWindows.lean#L83) |
| <a id="proof-unified-sharpsamples-failure-window"></a>[`Unified.SharpSamples.Failure.window`](formal/Unified/CriticalWindows.lean#L87) | [CriticalWindows.lean · L87](formal/Unified/CriticalWindows.lean#L87) |
| <a id="proof-unified-sharpsamples-sharp_window"></a>[`Unified.SharpSamples.sharp_window`](formal/Unified/CriticalWindows.lean#L105) | [CriticalWindows.lean · L105](formal/Unified/CriticalWindows.lean#L105) |
| <a id="proof-unified-sharpsamples-sharp_volume"></a>[`Unified.SharpSamples.sharp_volume`](formal/Unified/CriticalWindows.lean#L125) | [CriticalWindows.lean · L125](formal/Unified/CriticalWindows.lean#L125) |

### [SharpSampling](formal/Unified/SharpSampling.lean)

全维数精确阈值与一维合法区间 · Sharp counts in all dimensions and valid scalar intervals

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-sharpsamples-scalar_failure"></a>[`Unified.SharpSamples.scalar_failure`](formal/Unified/SharpSampling.lean#L20) | [SharpSampling.lean · L20](formal/Unified/SharpSampling.lean#L20) |
| <a id="proof-unified-sharpsamples-sharp_all"></a>[`Unified.SharpSamples.sharp_all`](formal/Unified/SharpSampling.lean#L47) | [SharpSampling.lean · L47](formal/Unified/SharpSampling.lean#L47) |
| <a id="proof-unified-sharpsamples-volume_all"></a>[`Unified.SharpSamples.volume_all`](formal/Unified/SharpSampling.lean#L63) | [SharpSampling.lean · L63](formal/Unified/SharpSampling.lean#L63) |
| <a id="proof-unified-sharpsamples-one_state"></a>[`Unified.SharpSamples.one_state`](formal/Unified/SharpSampling.lean#L78) | [SharpSampling.lean · L78](formal/Unified/SharpSampling.lean#L78) |
| <a id="proof-unified-sharpsamples-one_window"></a>[`Unified.SharpSamples.one_window`](formal/Unified/SharpSampling.lean#L89) | [SharpSampling.lean · L89](formal/Unified/SharpSampling.lean#L89) |

### [PaperCritical](formal/Unified/PaperCritical.lean)

开集反例与精确采样数的定理 68–70 · Theorems 68–70 on open sets of failures and sharp counts

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-paper-t68"></a>[`Unified.Paper.T68`](formal/Unified/PaperCritical.lean#L17) | [PaperCritical.lean · L17](formal/Unified/PaperCritical.lean#L17) |
| <a id="proof-unified-paper-t69"></a>[`Unified.Paper.T69`](formal/Unified/PaperCritical.lean#L31) | [PaperCritical.lean · L31](formal/Unified/PaperCritical.lean#L31) |
| <a id="proof-unified-paper-t69_minimum"></a>[`Unified.Paper.T69_minimum`](formal/Unified/PaperCritical.lean#L36) | [PaperCritical.lean · L36](formal/Unified/PaperCritical.lean#L36) |
| <a id="proof-unified-paper-t70"></a>[`Unified.Paper.T70`](formal/Unified/PaperCritical.lean#L40) | [PaperCritical.lean · L40](formal/Unified/PaperCritical.lean#L40) |
| <a id="proof-unified-paper-t70_one"></a>[`Unified.Paper.T70_one`](formal/Unified/PaperCritical.lean#L44) | [PaperCritical.lean · L44](formal/Unified/PaperCritical.lean#L44) |
| <a id="proof-unified-paper-t70_extension"></a>[`Unified.Paper.T70_extension`](formal/Unified/PaperCritical.lean#L51) | [PaperCritical.lean · L51](formal/Unified/PaperCritical.lean#L51) |
| <a id="proof-unified-paper-t70_states"></a>[`Unified.Paper.T70_states`](formal/Unified/PaperCritical.lean#L77) | [PaperCritical.lean · L77](formal/Unified/PaperCritical.lean#L77) |
| <a id="proof-unified-paper-t70_state_one"></a>[`Unified.Paper.T70_state_one`](formal/Unified/PaperCritical.lean#L88) | [PaperCritical.lean · L88](formal/Unified/PaperCritical.lean#L88) |

### [DecisionRisk](formal/Unified/DecisionRisk.lean)

双误差风险的下确界与标定增益 · Bayes risk from two costs and calibrated gain

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-cosmos-inhabited"></a>[`Unified.Cosmos.inhabited`](formal/Unified/DecisionRisk.lean#L24) | [DecisionRisk.lean · L24](formal/Unified/DecisionRisk.lean#L24) |
| <a id="proof-unified-cosmos-risk_pos"></a>[`Unified.Cosmos.risk_pos`](formal/Unified/DecisionRisk.lean#L40) | [DecisionRisk.lean · L40](formal/Unified/DecisionRisk.lean#L40) |
| <a id="proof-unified-cosmos-bayes_le"></a>[`Unified.Cosmos.bayes_le`](formal/Unified/DecisionRisk.lean#L45) | [DecisionRisk.lean · L45](formal/Unified/DecisionRisk.lean#L45) |
| <a id="proof-unified-cosmos-le_bayes"></a>[`Unified.Cosmos.le_bayes`](formal/Unified/DecisionRisk.lean#L51) | [DecisionRisk.lean · L51](formal/Unified/DecisionRisk.lean#L51) |
| <a id="proof-unified-cosmos-bayes_bounds"></a>[`Unified.Cosmos.bayes_bounds`](formal/Unified/DecisionRisk.lean#L57) | [DecisionRisk.lean · L57](formal/Unified/DecisionRisk.lean#L57) |
| <a id="proof-unified-cosmos-normalizer"></a>[`Unified.Cosmos.normalizer`](formal/Unified/DecisionRisk.lean#L64) | [DecisionRisk.lean · L64](formal/Unified/DecisionRisk.lean#L64) |
| <a id="proof-unified-cosmos-unit_profile"></a>[`Unified.Cosmos.unit_profile`](formal/Unified/DecisionRisk.lean#L67) | [DecisionRisk.lean · L67](formal/Unified/DecisionRisk.lean#L67) |
| <a id="proof-unified-cosmos-concave"></a>[`Unified.Cosmos.concave`](formal/Unified/DecisionRisk.lean#L73) | [DecisionRisk.lean · L73](formal/Unified/DecisionRisk.lean#L73) |
| <a id="proof-unified-cosmos-continuous_profile"></a>[`Unified.Cosmos.continuous_profile`](formal/Unified/DecisionRisk.lean#L84) | [DecisionRisk.lean · L84](formal/Unified/DecisionRisk.lean#L84) |
| <a id="proof-unified-cosmos-processing"></a>[`Unified.Cosmos.processing`](formal/Unified/DecisionRisk.lean#L96) | [DecisionRisk.lean · L96](formal/Unified/DecisionRisk.lean#L96) |
| <a id="proof-unified-cosmos-subset_simulation"></a>[`Unified.Cosmos.subset_simulation`](formal/Unified/DecisionRisk.lean#L108) | [DecisionRisk.lean · L108](formal/Unified/DecisionRisk.lean#L108) |
| <a id="proof-unified-cosmos-profile_mono"></a>[`Unified.Cosmos.profile_mono`](formal/Unified/DecisionRisk.lean#L112) | [DecisionRisk.lean · L112](formal/Unified/DecisionRisk.lean#L112) |
| <a id="proof-unified-cosmos-total_congr"></a>[`Unified.Cosmos.total_congr`](formal/Unified/DecisionRisk.lean#L116) | [DecisionRisk.lean · L116](formal/Unified/DecisionRisk.lean#L116) |
| <a id="proof-unified-cosmos-two_way"></a>[`Unified.Cosmos.two_way`](formal/Unified/DecisionRisk.lean#L120) | [DecisionRisk.lean · L120](formal/Unified/DecisionRisk.lean#L120) |

### [FieldStates](formal/Unified/FieldStates.lean)

实星代数上的归一正输入与量子误差 · Normalized positive inputs and errors on a real star algebra

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-cosmos-opposite"></a>[`Unified.Cosmos.opposite`](formal/Unified/FieldStates.lean#L28) | [FieldStates.lean · L28](formal/Unified/FieldStates.lean#L28) |
| <a id="proof-unified-cosmos-all_scalars"></a>[`Unified.Cosmos.all_scalars`](formal/Unified/FieldStates.lean#L34) | [FieldStates.lean · L34](formal/Unified/FieldStates.lean#L34) |
| <a id="proof-unified-cosmos-scale_square"></a>[`Unified.Cosmos.scale_square`](formal/Unified/FieldStates.lean#L38) | [FieldStates.lean · L38](formal/Unified/FieldStates.lean#L38) |
| <a id="proof-unified-cosmos-normalized"></a>[`Unified.Cosmos.normalized`](formal/Unified/FieldStates.lean#L41) | [FieldStates.lean · L41](formal/Unified/FieldStates.lean#L41) |
| <a id="proof-unified-cosmos-mixture_formula"></a>[`Unified.Cosmos.mixture_formula`](formal/Unified/FieldStates.lean#L49) | [FieldStates.lean · L49](formal/Unified/FieldStates.lean#L49) |
| <a id="proof-unified-cosmos-mixture_bound"></a>[`Unified.Cosmos.mixture_bound`](formal/Unified/FieldStates.lean#L56) | [FieldStates.lean · L56](formal/Unified/FieldStates.lean#L56) |
| <a id="proof-unified-cosmos-combine_errors"></a>[`Unified.Cosmos.combine_errors`](formal/Unified/FieldStates.lean#L61) | [FieldStates.lean · L61](formal/Unified/FieldStates.lean#L61) |
| <a id="proof-unified-cosmos-square_continuous"></a>[`Unified.Cosmos.square_continuous`](formal/Unified/FieldStates.lean#L73) | [FieldStates.lean · L73](formal/Unified/FieldStates.lean#L73) |
| <a id="proof-unified-cosmos-cost_continuity"></a>[`Unified.Cosmos.cost_continuity`](formal/Unified/FieldStates.lean#L78) | [FieldStates.lean · L78](formal/Unified/FieldStates.lean#L78) |

### [SquareGap](formal/Unified/SquareGap.lean)

直线变分、最优性与零方向 · Line variations, optimality and null directions

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-cosmos-diagonal_nonnegative"></a>[`Unified.Cosmos.diagonal_nonnegative`](formal/Unified/SquareGap.lean#L19) | [SquareGap.lean · L19](formal/Unified/SquareGap.lean#L19) |
| <a id="proof-unified-cosmos-risk_expansion"></a>[`Unified.Cosmos.risk_expansion`](formal/Unified/SquareGap.lean#L26) | [SquareGap.lean · L26](formal/Unified/SquareGap.lean#L26) |
| <a id="proof-unified-cosmos-form_swap"></a>[`Unified.Cosmos.form_swap`](formal/Unified/SquareGap.lean#L33) | [SquareGap.lean · L33](formal/Unified/SquareGap.lean#L33) |
| <a id="proof-unified-cosmos-increment"></a>[`Unified.Cosmos.increment`](formal/Unified/SquareGap.lean#L39) | [SquareGap.lean · L39](formal/Unified/SquareGap.lean#L39) |
| <a id="proof-unified-cosmos-scalar_increment"></a>[`Unified.Cosmos.scalar_increment`](formal/Unified/SquareGap.lean#L49) | [SquareGap.lean · L49](formal/Unified/SquareGap.lean#L49) |
| <a id="proof-unified-cosmos-parabola"></a>[`Unified.Cosmos.parabola`](formal/Unified/SquareGap.lean#L58) | [SquareGap.lean · L58](formal/Unified/SquareGap.lean#L58) |
| <a id="proof-unified-cosmos-certificate"></a>[`Unified.Cosmos.certificate`](formal/Unified/SquareGap.lean#L71) | [SquareGap.lean · L71](formal/Unified/SquareGap.lean#L71) |
| <a id="proof-unified-cosmos-exact_solution"></a>[`Unified.Cosmos.exact_solution`](formal/Unified/SquareGap.lean#L90) | [SquareGap.lean · L90](formal/Unified/SquareGap.lean#L90) |
| <a id="proof-unified-cosmos-sufficient_decisions"></a>[`Unified.Cosmos.sufficient_decisions`](formal/Unified/SquareGap.lean#L100) | [SquareGap.lean · L100](formal/Unified/SquareGap.lean#L100) |

### [MatrixPrior](formal/Unified/MatrixPrior.lean)

全矩阵实验的最优决策与最大混合参照 · Optimal matrix decisions with a maximally mixed reference

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-cosmos-white_calibrated"></a>[`Unified.Cosmos.white_calibrated`](formal/Unified/MatrixPrior.lean#L39) | [MatrixPrior.lean · L39](formal/Unified/MatrixPrior.lean#L39) |
| <a id="proof-unified-cosmos-diagonal_equation"></a>[`Unified.Cosmos.diagonal_equation`](formal/Unified/MatrixPrior.lean#L45) | [MatrixPrior.lean · L45](formal/Unified/MatrixPrior.lean#L45) |
| <a id="proof-unified-cosmos-stationarity"></a>[`Unified.Cosmos.stationarity`](formal/Unified/MatrixPrior.lean#L61) | [MatrixPrior.lean · L61](formal/Unified/MatrixPrior.lean#L61) |
| <a id="proof-unified-cosmos-decision_identity"></a>[`Unified.Cosmos.decision_identity`](formal/Unified/MatrixPrior.lean#L72) | [MatrixPrior.lean · L72](formal/Unified/MatrixPrior.lean#L72) |
| <a id="proof-unified-cosmos-risk_scalar"></a>[`Unified.Cosmos.risk_scalar`](formal/Unified/MatrixPrior.lean#L80) | [MatrixPrior.lean · L80](formal/Unified/MatrixPrior.lean#L80) |
| <a id="proof-unified-cosmos-matrix_minimizer"></a>[`Unified.Cosmos.matrix_minimizer`](formal/Unified/MatrixPrior.lean#L93) | [MatrixPrior.lean · L93](formal/Unified/MatrixPrior.lean#L93) |
| <a id="proof-unified-cosmos-matrix_profile"></a>[`Unified.Cosmos.matrix_profile`](formal/Unified/MatrixPrior.lean#L124) | [MatrixPrior.lean · L124](formal/Unified/MatrixPrior.lean#L124) |

### [IntrinsicTrace](formal/Unified/IntrinsicTrace.lean)

矩阵迹的唯一性与正交等距元的障碍 · Trace uniqueness for matrices and the obstruction from orthogonal isometries

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-cosmos-no_trace"></a>[`Unified.Cosmos.no_trace`](formal/Unified/IntrinsicTrace.lean#L16) | [IntrinsicTrace.lean · L16](formal/Unified/IntrinsicTrace.lean#L16) |
| <a id="proof-unified-cosmos-unit_resolution"></a>[`Unified.Cosmos.unit_resolution`](formal/Unified/IntrinsicTrace.lean#L46) | [IntrinsicTrace.lean · L46](formal/Unified/IntrinsicTrace.lean#L46) |
| <a id="proof-unified-cosmos-corner_weight"></a>[`Unified.Cosmos.corner_weight`](formal/Unified/IntrinsicTrace.lean#L54) | [IntrinsicTrace.lean · L54](formal/Unified/IntrinsicTrace.lean#L54) |
| <a id="proof-unified-cosmos-corner_real"></a>[`Unified.Cosmos.corner_real`](formal/Unified/IntrinsicTrace.lean#L63) | [IntrinsicTrace.lean · L63](formal/Unified/IntrinsicTrace.lean#L63) |
| <a id="proof-unified-cosmos-unique_trace"></a>[`Unified.Cosmos.unique_trace`](formal/Unified/IntrinsicTrace.lean#L77) | [IntrinsicTrace.lean · L77](formal/Unified/IntrinsicTrace.lean#L77) |
| <a id="proof-unified-cosmos-mixed_cyclic"></a>[`Unified.Cosmos.mixed_cyclic`](formal/Unified/IntrinsicTrace.lean#L93) | [IntrinsicTrace.lean · L93](formal/Unified/IntrinsicTrace.lean#L93) |

### [DeepHistories](formal/Unified/DeepHistories.lean)

共同可达态、紧性与深层前驱 · Common reachable states, compactness and arbitrarily deep predecessors

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-prehistory-steps"></a>[`Unified.Prehistory.steps`](formal/Unified/DeepHistories.lean#L17) | [DeepHistories.lean · L17](formal/Unified/DeepHistories.lean#L17) |
| <a id="proof-unified-prehistory-reachable"></a>[`Unified.Prehistory.reachable`](formal/Unified/DeepHistories.lean#L25) | [DeepHistories.lean · L25](formal/Unified/DeepHistories.lean#L25) |
| <a id="proof-unified-prehistory-limit_evaluation"></a>[`Unified.Prehistory.limit_evaluation`](formal/Unified/DeepHistories.lean#L31) | [DeepHistories.lean · L31](formal/Unified/DeepHistories.lean#L31) |
| <a id="proof-unified-prehistory-cover_limit"></a>[`Unified.Prehistory.cover_limit`](formal/Unified/DeepHistories.lean#L38) | [DeepHistories.lean · L38](formal/Unified/DeepHistories.lean#L38) |
| <a id="proof-unified-prehistory-limit_surjective"></a>[`Unified.Prehistory.limit_surjective`](formal/Unified/DeepHistories.lean#L47) | [DeepHistories.lean · L47](formal/Unified/DeepHistories.lean#L47) |
| <a id="proof-unified-prehistory-tomography"></a>[`Unified.Prehistory.tomography`](formal/Unified/DeepHistories.lean#L61) | [DeepHistories.lean · L61](formal/Unified/DeepHistories.lean#L61) |
| <a id="proof-unified-prehistory-compact_steps"></a>[`Unified.Prehistory.compact_steps`](formal/Unified/DeepHistories.lean#L70) | [DeepHistories.lean · L70](formal/Unified/DeepHistories.lean#L70) |
| <a id="proof-unified-prehistory-preserved_limit"></a>[`Unified.Prehistory.preserved_limit`](formal/Unified/DeepHistories.lean#L83) | [DeepHistories.lean · L83](formal/Unified/DeepHistories.lean#L83) |
| <a id="proof-unified-prehistory-reverse_step"></a>[`Unified.Prehistory.reverse_step`](formal/Unified/DeepHistories.lean#L90) | [DeepHistories.lean · L90](formal/Unified/DeepHistories.lean#L90) |

### [FrameTransport](formal/Unified/FrameTransport.lean)

基变换与非负谱传递矩阵 · Basis changes and nonnegative spectral transport

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-prehistory-frame_entry"></a>[`Unified.Prehistory.frame_entry`](formal/Unified/FrameTransport.lean#L26) | [FrameTransport.lean · L26](formal/Unified/FrameTransport.lean#L26) |
| <a id="proof-unified-prehistory-frame_state"></a>[`Unified.Prehistory.frame_state`](formal/Unified/FrameTransport.lean#L30) | [FrameTransport.lean · L30](formal/Unified/FrameTransport.lean#L30) |
| <a id="proof-unified-prehistory-entry_prob"></a>[`Unified.Prehistory.entry_prob`](formal/Unified/FrameTransport.lean#L47) | [FrameTransport.lean · L47](formal/Unified/FrameTransport.lean#L47) |
| <a id="proof-unified-prehistory-frame_sum"></a>[`Unified.Prehistory.frame_sum`](formal/Unified/FrameTransport.lean#L63) | [FrameTransport.lean · L63](formal/Unified/FrameTransport.lean#L63) |
| <a id="proof-unified-prehistory-frame_mix"></a>[`Unified.Prehistory.frame_mix`](formal/Unified/FrameTransport.lean#L68) | [FrameTransport.lean · L68](formal/Unified/FrameTransport.lean#L68) |
| <a id="proof-unified-prehistory-response_nonnegative"></a>[`Unified.Prehistory.response_nonnegative`](formal/Unified/FrameTransport.lean#L84) | [FrameTransport.lean · L84](formal/Unified/FrameTransport.lean#L84) |
| <a id="proof-unified-prehistory-response_one"></a>[`Unified.Prehistory.response_one`](formal/Unified/FrameTransport.lean#L88) | [FrameTransport.lean · L88](formal/Unified/FrameTransport.lean#L88) |
| <a id="proof-unified-prehistory-frame_doubly"></a>[`Unified.Prehistory.frame_doubly`](formal/Unified/FrameTransport.lean#L108) | [FrameTransport.lean · L108](formal/Unified/FrameTransport.lean#L108) |
| <a id="proof-unified-prehistory-eigen_transport"></a>[`Unified.Prehistory.eigen_transport`](formal/Unified/FrameTransport.lean#L123) | [FrameTransport.lean · L123](formal/Unified/FrameTransport.lean#L123) |

### [PositiveStep](formal/Unified/PositiveStep.lean)

双随机传递与谱的反向恢复 · Doubly stochastic transport and spectral recovery

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-prehistory-unital_doubly"></a>[`Unified.Prehistory.unital_doubly`](formal/Unified/PositiveStep.lean#L22) | [PositiveStep.lean · L22](formal/Unified/PositiveStep.lean#L22) |
| <a id="proof-unified-prehistory-ordered_step"></a>[`Unified.Prehistory.ordered_step`](formal/Unified/PositiveStep.lean#L36) | [PositiveStep.lean · L36](formal/Unified/PositiveStep.lean#L36) |
| <a id="proof-unified-prehistory-reverse_spectrum"></a>[`Unified.Prehistory.reverse_spectrum`](formal/Unified/PositiveStep.lean#L51) | [PositiveStep.lean · L51](formal/Unified/PositiveStep.lean#L51) |
| <a id="proof-unified-prehistory-unital_of_uniform"></a>[`Unified.Prehistory.unital_of_uniform`](formal/Unified/PositiveStep.lean#L66) | [PositiveStep.lean · L66](formal/Unified/PositiveStep.lean#L66) |
| <a id="proof-unified-prehistory-uniform_output"></a>[`Unified.Prehistory.uniform_output`](formal/Unified/PositiveStep.lean#L76) | [PositiveStep.lean · L76](formal/Unified/PositiveStep.lean#L76) |
| <a id="proof-unified-prehistory-prior_spectrum"></a>[`Unified.Prehistory.prior_spectrum`](formal/Unified/PositiveStep.lean#L79) | [PositiveStep.lean · L79](formal/Unified/PositiveStep.lean#L79) |
| <a id="proof-unified-prehistory-entropy_spectrum"></a>[`Unified.Prehistory.entropy_spectrum`](formal/Unified/PositiveStep.lean#L96) | [PositiveStep.lean · L96](formal/Unified/PositiveStep.lean#L96) |

### [PurityReturn](formal/Unified/PurityReturn.lean)

纯度、内积和紧集上的等距映射 · Purity, inner products and isometries of compact sets

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-prehistory-metric_onto"></a>[`Unified.Prehistory.metric_onto`](formal/Unified/PurityReturn.lean#L14) | [PurityReturn.lean · L14](formal/Unified/PurityReturn.lean#L14) |
| <a id="proof-unified-prehistory-onto_deep"></a>[`Unified.Prehistory.onto_deep`](formal/Unified/PurityReturn.lean#L43) | [PurityReturn.lean · L43](formal/Unified/PurityReturn.lean#L43) |
| <a id="proof-unified-prehistory-norm_purity"></a>[`Unified.Prehistory.norm_purity`](formal/Unified/PurityReturn.lean#L59) | [PurityReturn.lean · L59](formal/Unified/PurityReturn.lean#L59) |
| <a id="proof-unified-prehistory-spectral_purity"></a>[`Unified.Prehistory.spectral_purity`](formal/Unified/PurityReturn.lean#L63) | [PurityReturn.lean · L63](formal/Unified/PurityReturn.lean#L63) |
| <a id="proof-unified-prehistory-purity_onto"></a>[`Unified.Prehistory.purity_onto`](formal/Unified/PurityReturn.lean#L70) | [PurityReturn.lean · L70](formal/Unified/PurityReturn.lean#L70) |

### [Calibration](formal/Unified/Calibration.lean)

态的张成、可达基与极限逆映射 · Spanning states, reachable bases and a limiting inverse

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-prehistory-span_hermitian"></a>[`Unified.Prehistory.span_hermitian`](formal/Unified/Calibration.lean#L13) | [Calibration.lean · L13](formal/Unified/Calibration.lean#L13) |
| <a id="proof-unified-prehistory-state_span"></a>[`Unified.Prehistory.state_span`](formal/Unified/Calibration.lean#L23) | [Calibration.lean · L23](formal/Unified/Calibration.lean#L23) |
| <a id="proof-unified-prehistory-dilute_span"></a>[`Unified.Prehistory.dilute_span`](formal/Unified/Calibration.lean#L36) | [Calibration.lean · L36](formal/Unified/Calibration.lean#L36) |
| <a id="proof-unified-prehistory-extract_basis"></a>[`Unified.Prehistory.extract_basis`](formal/Unified/Calibration.lean#L51) | [Calibration.lean · L51](formal/Unified/Calibration.lean#L51) |
| <a id="proof-unified-prehistory-core_basis"></a>[`Unified.Prehistory.core_basis`](formal/Unified/Calibration.lean#L71) | [Calibration.lean · L71](formal/Unified/Calibration.lean#L71) |
| <a id="proof-unified-prehistory-onto_core"></a>[`Unified.Prehistory.onto_core`](formal/Unified/Calibration.lean#L79) | [Calibration.lean · L79](formal/Unified/Calibration.lean#L79) |
| <a id="proof-unified-prehistory-core_inverse"></a>[`Unified.Prehistory.core_inverse`](formal/Unified/Calibration.lean#L84) | [Calibration.lean · L84](formal/Unified/Calibration.lean#L84) |

### [PriorLaws](formal/Unified/PriorLaws.lean)

增益连续性与有限积分相等 · Continuity of gain and equality of finite integrals

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-cosmos-measurable_curve"></a>[`Unified.Cosmos.measurable_curve`](formal/Unified/PriorLaws.lean#L17) | [PriorLaws.lean · L17](formal/Unified/PriorLaws.lean#L17) |
| <a id="proof-unified-cosmos-split_total"></a>[`Unified.Cosmos.split_total`](formal/Unified/PriorLaws.lean#L24) | [PriorLaws.lean · L24](formal/Unified/PriorLaws.lean#L24) |
| <a id="proof-unified-cosmos-integrated_processing"></a>[`Unified.Cosmos.integrated_processing`](formal/Unified/PriorLaws.lean#L33) | [PriorLaws.lean · L33](formal/Unified/PriorLaws.lean#L33) |
| <a id="proof-unified-cosmos-one_finite"></a>[`Unified.Cosmos.one_finite`](formal/Unified/PriorLaws.lean#L40) | [PriorLaws.lean · L40](formal/Unified/PriorLaws.lean#L40) |
| <a id="proof-unified-cosmos-dense_recovery"></a>[`Unified.Cosmos.dense_recovery`](formal/Unified/PriorLaws.lean#L58) | [PriorLaws.lean · L58](formal/Unified/PriorLaws.lean#L58) |

### [MatrixSplit](formal/Unified/MatrixSplit.lean)

不变决策与群平均态的称序分解 · Invariant decisions and the split for a group average

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-cosmos-fixed_scalars"></a>[`Unified.Cosmos.fixed_scalars`](formal/Unified/MatrixSplit.lean#L18) | [MatrixSplit.lean · L18](formal/Unified/MatrixSplit.lean#L18) |
| <a id="proof-unified-cosmos-matrix_integral"></a>[`Unified.Cosmos.matrix_integral`](formal/Unified/MatrixSplit.lean#L23) | [MatrixSplit.lean · L23](formal/Unified/MatrixSplit.lean#L23) |
| <a id="proof-unified-cosmos-fixed_risk"></a>[`Unified.Cosmos.fixed_risk`](formal/Unified/MatrixSplit.lean#L38) | [MatrixSplit.lean · L38](formal/Unified/MatrixSplit.lean#L38) |
| <a id="proof-unified-cosmos-fixed_profile"></a>[`Unified.Cosmos.fixed_profile`](formal/Unified/MatrixSplit.lean#L51) | [MatrixSplit.lean · L51](formal/Unified/MatrixSplit.lean#L51) |
| <a id="proof-unified-cosmos-matrix_components"></a>[`Unified.Cosmos.matrix_components`](formal/Unified/MatrixSplit.lean#L65) | [MatrixSplit.lean · L65](formal/Unified/MatrixSplit.lean#L65) |
| <a id="proof-unified-cosmos-old_total"></a>[`Unified.Cosmos.old_total`](formal/Unified/MatrixSplit.lean#L88) | [MatrixSplit.lean · L88](formal/Unified/MatrixSplit.lean#L88) |

### [FiniteCosmos](formal/Unified/FiniteCosmos.lean)

从可追溯制备到全态守恒的等价链 · Equivalences from predecessor preparations to all-state conservation

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-prehistory-access_core"></a>[`Unified.Prehistory.access_core`](formal/Unified/FiniteCosmos.lean#L18) | [FiniteCosmos.lean · L18](formal/Unified/FiniteCosmos.lean#L18) |
| <a id="proof-unified-prehistory-access_iff"></a>[`Unified.Prehistory.access_iff`](formal/Unified/FiniteCosmos.lean#L30) | [FiniteCosmos.lean · L30](formal/Unified/FiniteCosmos.lean#L30) |
| <a id="proof-unified-prehistory-core_spectrum"></a>[`Unified.Prehistory.core_spectrum`](formal/Unified/FiniteCosmos.lean#L40) | [FiniteCosmos.lean · L40](formal/Unified/FiniteCosmos.lean#L40) |
| <a id="proof-unified-prehistory-from_preparations"></a>[`Unified.Prehistory.from_preparations`](formal/Unified/FiniteCosmos.lean#L48) | [FiniteCosmos.lean · L48](formal/Unified/FiniteCosmos.lean#L48) |
| <a id="proof-unified-prehistory-fixes_white"></a>[`Unified.Prehistory.fixes_white`](formal/Unified/FiniteCosmos.lean#L52) | [FiniteCosmos.lean · L52](formal/Unified/FiniteCosmos.lean#L52) |
| <a id="proof-unified-prehistory-equivalences"></a>[`Unified.Prehistory.equivalences`](formal/Unified/FiniteCosmos.lean#L58) | [FiniteCosmos.lean · L58](formal/Unified/FiniteCosmos.lean#L58) |
| <a id="proof-unified-prehistory-prior_law"></a>[`Unified.Prehistory.prior_law`](formal/Unified/FiniteCosmos.lean#L77) | [FiniteCosmos.lean · L77](formal/Unified/FiniteCosmos.lean#L77) |
| <a id="proof-unified-prehistory-finite_conservation"></a>[`Unified.Prehistory.finite_conservation`](formal/Unified/FiniteCosmos.lean#L83) | [FiniteCosmos.lean · L83](formal/Unified/FiniteCosmos.lean#L83) |

### [ClockExamples](formal/Unified/ClockExamples.lean)

转置、退极化及有限追溯反例 · Transpose, depolarization and finite-depth counterexamples

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-prehistory-transpose_law"></a>[`Unified.Prehistory.transpose_law`](formal/Unified/ClockExamples.lean#L17) | [ClockExamples.lean · L17](formal/Unified/ClockExamples.lean#L17) |
| <a id="proof-unified-prehistory-noise_apply"></a>[`Unified.Prehistory.noise_apply`](formal/Unified/ClockExamples.lean#L36) | [ClockExamples.lean · L36](formal/Unified/ClockExamples.lean#L36) |
| <a id="proof-unified-prehistory-noise_trace"></a>[`Unified.Prehistory.noise_trace`](formal/Unified/ClockExamples.lean#L39) | [ClockExamples.lean · L39](formal/Unified/ClockExamples.lean#L39) |
| <a id="proof-unified-prehistory-noise_injective"></a>[`Unified.Prehistory.noise_injective`](formal/Unified/ClockExamples.lean#L44) | [ClockExamples.lean · L44](formal/Unified/ClockExamples.lean#L44) |
| <a id="proof-unified-prehistory-noise_legal"></a>[`Unified.Prehistory.noise_legal`](formal/Unified/ClockExamples.lean#L51) | [ClockExamples.lean · L51](formal/Unified/ClockExamples.lean#L51) |
| <a id="proof-unified-prehistory-noise_unit"></a>[`Unified.Prehistory.noise_unit`](formal/Unified/ClockExamples.lean#L63) | [ClockExamples.lean · L63](formal/Unified/ClockExamples.lean#L63) |
| <a id="proof-unified-prehistory-noise_response"></a>[`Unified.Prehistory.noise_response`](formal/Unified/ClockExamples.lean#L70) | [ClockExamples.lean · L70](formal/Unified/ClockExamples.lean#L70) |
| <a id="proof-unified-prehistory-finite_horizon"></a>[`Unified.Prehistory.finite_horizon`](formal/Unified/ClockExamples.lean#L89) | [ClockExamples.lean · L89](formal/Unified/ClockExamples.lean#L89) |
| <a id="proof-unified-prehistory-changing_panel"></a>[`Unified.Prehistory.changing_panel`](formal/Unified/ClockExamples.lean#L107) | [ClockExamples.lean · L107](formal/Unified/ClockExamples.lean#L107) |

### [KosakiRisk](formal/Unified/KosakiRisk.lean)

先验积分与自然单位的变分读数 · Prior integrals and the variational reading in nats

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-cosmos-prior_interior"></a>[`Unified.Cosmos.prior_interior`](formal/Unified/KosakiRisk.lean#L21) | [KosakiRisk.lean · L21](formal/Unified/KosakiRisk.lean#L21) |
| <a id="proof-unified-cosmos-prior_range"></a>[`Unified.Cosmos.prior_range`](formal/Unified/KosakiRisk.lean#L25) | [KosakiRisk.lean · L25](formal/Unified/KosakiRisk.lean#L25) |
| <a id="proof-unified-cosmos-prior_injective"></a>[`Unified.Cosmos.prior_injective`](formal/Unified/KosakiRisk.lean#L34) | [KosakiRisk.lean · L34](formal/Unified/KosakiRisk.lean#L34) |
| <a id="proof-unified-cosmos-prior_derivative"></a>[`Unified.Cosmos.prior_derivative`](formal/Unified/KosakiRisk.lean#L38) | [KosakiRisk.lean · L38](formal/Unified/KosakiRisk.lean#L38) |
| <a id="proof-unified-cosmos-parallel_eq"></a>[`Unified.Cosmos.parallel_eq`](formal/Unified/KosakiRisk.lean#L44) | [KosakiRisk.lean · L44](formal/Unified/KosakiRisk.lean#L44) |
| <a id="proof-unified-cosmos-parallel_integrand"></a>[`Unified.Cosmos.parallel_integrand`](formal/Unified/KosakiRisk.lean#L65) | [KosakiRisk.lean · L65](formal/Unified/KosakiRisk.lean#L65) |
| <a id="proof-unified-cosmos-kosaki_identity"></a>[`Unified.Cosmos.kosaki_identity`](formal/Unified/KosakiRisk.lean#L75) | [KosakiRisk.lean · L75](formal/Unified/KosakiRisk.lean#L75) |

### [RelationalGravity](formal/Unified/RelationalGravity.lean)

历史纤维、规范等价与点态检测 · History fibers, gauge classes and point tests

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-histories-descends"></a>[`Unified.Histories.descends`](formal/Unified/RelationalGravity.lean#L20) | [RelationalGravity.lean · L20](formal/Unified/RelationalGravity.lean#L20) |
| <a id="proof-unified-histories-observer_eq"></a>[`Unified.Histories.observer_eq`](formal/Unified/RelationalGravity.lean#L24) | [RelationalGravity.lean · L24](formal/Unified/RelationalGravity.lean#L24) |
| <a id="proof-unified-histories-development"></a>[`Unified.Histories.development`](formal/Unified/RelationalGravity.lean#L29) | [RelationalGravity.lean · L29](formal/Unified/RelationalGravity.lean#L29) |
| <a id="proof-unified-histories-bounded_factor"></a>[`Unified.Histories.bounded_factor`](formal/Unified/RelationalGravity.lean#L37) | [RelationalGravity.lean · L37](formal/Unified/RelationalGravity.lean#L37) |
| <a id="proof-unified-histories-constant_scores"></a>[`Unified.Histories.constant_scores`](formal/Unified/RelationalGravity.lean#L61) | [RelationalGravity.lean · L61](formal/Unified/RelationalGravity.lean#L61) |
| <a id="proof-unified-histories-point_cost"></a>[`Unified.Histories.point_cost`](formal/Unified/RelationalGravity.lean#L65) | [RelationalGravity.lean · L65](formal/Unified/RelationalGravity.lean#L65) |
| <a id="proof-unified-histories-point_profile"></a>[`Unified.Histories.point_profile`](formal/Unified/RelationalGravity.lean#L71) | [RelationalGravity.lean · L71](formal/Unified/RelationalGravity.lean#L71) |
| <a id="proof-unified-histories-detects_gauge"></a>[`Unified.Histories.detects_gauge`](formal/Unified/RelationalGravity.lean#L99) | [RelationalGravity.lean · L99](formal/Unified/RelationalGravity.lean#L99) |

### [SingularLoss](formal/Unified/SingularLoss.lean)

无穷总量相等仍有严格损失 · Strict loss despite equal infinite totals

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-histories-inverse_diverges"></a>[`Unified.Histories.inverse_diverges`](formal/Unified/SingularLoss.lean#L13) | [SingularLoss.lean · L13](formal/Unified/SingularLoss.lean#L13) |
| <a id="proof-unified-histories-lower_diverges"></a>[`Unified.Histories.lower_diverges`](formal/Unified/SingularLoss.lean#L26) | [SingularLoss.lean · L26](formal/Unified/SingularLoss.lean#L26) |
| <a id="proof-unified-histories-triple_cost"></a>[`Unified.Histories.triple_cost`](formal/Unified/SingularLoss.lean#L59) | [SingularLoss.lean · L59](formal/Unified/SingularLoss.lean#L59) |
| <a id="proof-unified-histories-merged_ok"></a>[`Unified.Histories.merged_ok`](formal/Unified/SingularLoss.lean#L65) | [SingularLoss.lean · L65](formal/Unified/SingularLoss.lean#L65) |
| <a id="proof-unified-histories-full_ok"></a>[`Unified.Histories.full_ok`](formal/Unified/SingularLoss.lean#L68) | [SingularLoss.lean · L68](formal/Unified/SingularLoss.lean#L68) |
| <a id="proof-unified-histories-full_profile"></a>[`Unified.Histories.full_profile`](formal/Unified/SingularLoss.lean#L70) | [SingularLoss.lean · L70](formal/Unified/SingularLoss.lean#L70) |
| <a id="proof-unified-histories-merged_profile"></a>[`Unified.Histories.merged_profile`](formal/Unified/SingularLoss.lean#L77) | [SingularLoss.lean · L77](formal/Unified/SingularLoss.lean#L77) |
| <a id="proof-unified-histories-infinite_warning"></a>[`Unified.Histories.infinite_warning`](formal/Unified/SingularLoss.lean#L99) | [SingularLoss.lean · L99](formal/Unified/SingularLoss.lean#L99) |

### [SpectralKernel](formal/Unified/SpectralKernel.lean)

概率对的非负谱核 · A nonnegative spectral kernel for two densities

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-divergence-kernel_positive"></a>[`Unified.Divergence.kernel_positive`](formal/Unified/SpectralKernel.lean#L22) | [SpectralKernel.lean · L22](formal/Unified/SpectralKernel.lean#L22) |
| <a id="proof-unified-divergence-fraction_bounds"></a>[`Unified.Divergence.fraction_bounds`](formal/Unified/SpectralKernel.lean#L27) | [SpectralKernel.lean · L27](formal/Unified/SpectralKernel.lean#L27) |
| <a id="proof-unified-divergence-scalar_gap"></a>[`Unified.Divergence.scalar_gap`](formal/Unified/SpectralKernel.lean#L35) | [SpectralKernel.lean · L35](formal/Unified/SpectralKernel.lean#L35) |
| <a id="proof-unified-divergence-scalar_min"></a>[`Unified.Divergence.scalar_min`](formal/Unified/SpectralKernel.lean#L49) | [SpectralKernel.lean · L49](formal/Unified/SpectralKernel.lean#L49) |
| <a id="proof-unified-divergence-kernel_bound"></a>[`Unified.Divergence.kernel_bound`](formal/Unified/SpectralKernel.lean#L59) | [SpectralKernel.lean · L59](formal/Unified/SpectralKernel.lean#L59) |
| <a id="proof-unified-divergence-singular_atom"></a>[`Unified.Divergence.singular_atom`](formal/Unified/SpectralKernel.lean#L68) | [SpectralKernel.lean · L68](formal/Unified/SpectralKernel.lean#L68) |
| <a id="proof-unified-divergence-integrate_kernel"></a>[`Unified.Divergence.integrate_kernel`](formal/Unified/SpectralKernel.lean#L89) | [SpectralKernel.lean · L89](formal/Unified/SpectralKernel.lean#L89) |

### [RationalDecisions](formal/Unified/RationalDecisions.lean)

有理决策曲线与线性独立性 · Rational decision curves and linear independence

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-priorobstruction-degree_line"></a>[`Unified.PriorObstruction.degree_line`](formal/Unified/RationalDecisions.lean#L16) | [RationalDecisions.lean · L16](formal/Unified/RationalDecisions.lean#L16) |
| <a id="proof-unified-priorobstruction-degree_product"></a>[`Unified.PriorObstruction.degree_product`](formal/Unified/RationalDecisions.lean#L20) | [RationalDecisions.lean · L20](formal/Unified/RationalDecisions.lean#L20) |
| <a id="proof-unified-priorobstruction-line_at"></a>[`Unified.PriorObstruction.line_at`](formal/Unified/RationalDecisions.lean#L24) | [RationalDecisions.lean · L24](formal/Unified/RationalDecisions.lean#L24) |
| <a id="proof-unified-priorobstruction-unit"></a>[`Unified.PriorObstruction.unit`](formal/Unified/RationalDecisions.lean#L39) | [RationalDecisions.lean · L39](formal/Unified/RationalDecisions.lean#L39) |
| <a id="proof-unified-priorobstruction-listed"></a>[`Unified.PriorObstruction.listed`](formal/Unified/RationalDecisions.lean#L44) | [RationalDecisions.lean · L44](formal/Unified/RationalDecisions.lean#L44) |
| <a id="proof-unified-priorobstruction-only_listed"></a>[`Unified.PriorObstruction.only_listed`](formal/Unified/RationalDecisions.lean#L60) | [RationalDecisions.lean · L60](formal/Unified/RationalDecisions.lean#L60) |

### [FiniteScores](formal/Unified/FiniteScores.lean)

有限结果下的最优评分与限制 · Optimal scores and restrictions with finitely many outcomes

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-priorobstruction-weight_min"></a>[`Unified.PriorObstruction.weight_min`](formal/Unified/FiniteScores.lean#L42) | [FiniteScores.lean · L42](formal/Unified/FiniteScores.lean#L42) |
| <a id="proof-unified-priorobstruction-expected"></a>[`Unified.PriorObstruction.expected`](formal/Unified/FiniteScores.lean#L46) | [FiniteScores.lean · L46](formal/Unified/FiniteScores.lean#L46) |
| <a id="proof-unified-priorobstruction-excess"></a>[`Unified.PriorObstruction.excess`](formal/Unified/FiniteScores.lean#L52) | [FiniteScores.lean · L52](formal/Unified/FiniteScores.lean#L52) |
| <a id="proof-unified-priorobstruction-optimum"></a>[`Unified.PriorObstruction.optimum`](formal/Unified/FiniteScores.lean#L63) | [FiniteScores.lean · L63](formal/Unified/FiniteScores.lean#L63) |
| <a id="proof-unified-priorobstruction-exact_test"></a>[`Unified.PriorObstruction.exact_test`](formal/Unified/FiniteScores.lean#L71) | [FiniteScores.lean · L71](formal/Unified/FiniteScores.lean#L71) |

### [FiniteBlindSpots](formal/Unified/FiniteBlindSpots.lean)

任意有限先验清单的盲点 · Blind spots of any finite list of priors

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-priorobstruction-table_exists"></a>[`Unified.PriorObstruction.table_exists`](formal/Unified/FiniteBlindSpots.lean#L9) | [FiniteBlindSpots.lean · L9](formal/Unified/FiniteBlindSpots.lean#L9) |
| <a id="proof-unified-priorobstruction-finite_blind_spots"></a>[`Unified.PriorObstruction.finite_blind_spots`](formal/Unified/FiniteBlindSpots.lean#L30) | [FiniteBlindSpots.lean · L30](formal/Unified/FiniteBlindSpots.lean#L30) |

### [PatchFlow](formal/Unified/PatchFlow.lean)

局部解的拼接与有界区间延拓 · Patching local solutions and extending on bounded intervals

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-slab-glue"></a>[`Unified.Slab.glue`](formal/Unified/PatchFlow.lean#L15) | [PatchFlow.lean · L15](formal/Unified/PatchFlow.lean#L15) |
| <a id="proof-unified-slab-span_steps"></a>[`Unified.Slab.span_steps`](formal/Unified/PatchFlow.lean#L47) | [PatchFlow.lean · L47](formal/Unified/PatchFlow.lean#L47) |
| <a id="proof-unified-slab-across"></a>[`Unified.Slab.across`](formal/Unified/PatchFlow.lean#L65) | [PatchFlow.lean · L65](formal/Unified/PatchFlow.lean#L65) |

### [LinearSlab](formal/Unified/LinearSlab.lean)

连续系数线性系统的区间解 · Interval solutions of linear systems with continuous coefficients

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-slab-linear_steps"></a>[`Unified.Slab.linear_steps`](formal/Unified/LinearSlab.lean#L13) | [LinearSlab.lean · L13](formal/Unified/LinearSlab.lean#L13) |
| <a id="proof-unified-slab-linear_slab"></a>[`Unified.Slab.linear_slab`](formal/Unified/LinearSlab.lean#L44) | [LinearSlab.lean · L44](formal/Unified/LinearSlab.lean#L44) |

### [HamiltonMode](formal/Unified/HamiltonMode.lean)

单模正则方程与辛积 · Canonical equations and symplectic products for one mode

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-slab-field_at"></a>[`Unified.Slab.field_at`](formal/Unified/HamiltonMode.lean#L21) | [HamiltonMode.lean · L21](formal/Unified/HamiltonMode.lean#L21) |
| <a id="proof-unified-slab-hamilton_eq"></a>[`Unified.Slab.hamilton_eq`](formal/Unified/HamiltonMode.lean#L27) | [HamiltonMode.lean · L27](formal/Unified/HamiltonMode.lean#L27) |
| <a id="proof-unified-slab-cauchy"></a>[`Unified.Slab.cauchy`](formal/Unified/HamiltonMode.lean#L44) | [HamiltonMode.lean · L44](formal/Unified/HamiltonMode.lean#L44) |
| <a id="proof-unified-slab-components"></a>[`Unified.Slab.components`](formal/Unified/HamiltonMode.lean#L50) | [HamiltonMode.lean · L50](formal/Unified/HamiltonMode.lean#L50) |
| <a id="proof-unified-slab-wronskian"></a>[`Unified.Slab.wronskian`](formal/Unified/HamiltonMode.lean#L59) | [HamiltonMode.lean · L59](formal/Unified/HamiltonMode.lean#L59) |

### [CanonicalFlow](formal/Unified/CanonicalFlow.lean)

可逆正则流与相空间数据 · Reversible canonical flows and phase data

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-slab-build"></a>[`Unified.Slab.build`](formal/Unified/CanonicalFlow.lean#L19) | [CanonicalFlow.lean · L19](formal/Unified/CanonicalFlow.lean#L19) |
| <a id="proof-unified-slab-initial"></a>[`Unified.Slab.initial`](formal/Unified/CanonicalFlow.lean#L38) | [CanonicalFlow.lean · L38](formal/Unified/CanonicalFlow.lean#L38) |
| <a id="proof-unified-slab-evolved"></a>[`Unified.Slab.evolved`](formal/Unified/CanonicalFlow.lean#L43) | [CanonicalFlow.lean · L43](formal/Unified/CanonicalFlow.lean#L43) |
| <a id="proof-unified-slab-area"></a>[`Unified.Slab.area`](formal/Unified/CanonicalFlow.lean#L52) | [CanonicalFlow.lean · L52](formal/Unified/CanonicalFlow.lean#L52) |
| <a id="proof-unified-slab-preserves"></a>[`Unified.Slab.preserves`](formal/Unified/CanonicalFlow.lean#L56) | [CanonicalFlow.lean · L56](formal/Unified/CanonicalFlow.lean#L56) |
| <a id="proof-unified-slab-reconstruction"></a>[`Unified.Slab.reconstruction`](formal/Unified/CanonicalFlow.lean#L61) | [CanonicalFlow.lean · L61](formal/Unified/CanonicalFlow.lean#L61) |
| <a id="proof-unified-slab-left_inverse"></a>[`Unified.Slab.left_inverse`](formal/Unified/CanonicalFlow.lean#L68) | [CanonicalFlow.lean · L68](formal/Unified/CanonicalFlow.lean#L68) |
| <a id="proof-unified-slab-right_inverse"></a>[`Unified.Slab.right_inverse`](formal/Unified/CanonicalFlow.lean#L71) | [CanonicalFlow.lean · L71](formal/Unified/CanonicalFlow.lean#L71) |
| <a id="proof-unified-slab-determined"></a>[`Unified.Slab.determined`](formal/Unified/CanonicalFlow.lean#L79) | [CanonicalFlow.lean · L79](formal/Unified/CanonicalFlow.lean#L79) |

### [ModeSpace](formal/Unified/ModeSpace.lean)

任意指标集上的有限支辛空间 · Finite-support symplectic space on any index set

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-slab-finite_bracket"></a>[`Unified.Slab.finite_bracket`](formal/Unified/ModeSpace.lean#L17) | [ModeSpace.lean · L17](formal/Unified/ModeSpace.lean#L17) |
| <a id="proof-unified-slab-anti"></a>[`Unified.Slab.anti`](formal/Unified/ModeSpace.lean#L23) | [ModeSpace.lean · L23](formal/Unified/ModeSpace.lean#L23) |
| <a id="proof-unified-slab-self"></a>[`Unified.Slab.self`](formal/Unified/ModeSpace.lean#L27) | [ModeSpace.lean · L27](formal/Unified/ModeSpace.lean#L27) |
| <a id="proof-unified-slab-plus_left"></a>[`Unified.Slab.plus_left`](formal/Unified/ModeSpace.lean#L29) | [ModeSpace.lean · L29](formal/Unified/ModeSpace.lean#L29) |
| <a id="proof-unified-slab-plus_right"></a>[`Unified.Slab.plus_right`](formal/Unified/ModeSpace.lean#L35) | [ModeSpace.lean · L35](formal/Unified/ModeSpace.lean#L35) |
| <a id="proof-unified-slab-zero_left"></a>[`Unified.Slab.zero_left`](formal/Unified/ModeSpace.lean#L39) | [ModeSpace.lean · L39](formal/Unified/ModeSpace.lean#L39) |
| <a id="proof-unified-slab-neg_left"></a>[`Unified.Slab.neg_left`](formal/Unified/ModeSpace.lean#L41) | [ModeSpace.lean · L41](formal/Unified/ModeSpace.lean#L41) |
| <a id="proof-unified-slab-scale_left"></a>[`Unified.Slab.scale_left`](formal/Unified/ModeSpace.lean#L46) | [ModeSpace.lean · L46](formal/Unified/ModeSpace.lean#L46) |
| <a id="proof-unified-slab-atom"></a>[`Unified.Slab.atom`](formal/Unified/ModeSpace.lean#L52) | [ModeSpace.lean · L52](formal/Unified/ModeSpace.lean#L52) |
| <a id="proof-unified-slab-nondegenerate"></a>[`Unified.Slab.nondegenerate`](formal/Unified/ModeSpace.lean#L62) | [ModeSpace.lean · L62](formal/Unified/ModeSpace.lean#L62) |
| <a id="proof-unified-slab-block_at"></a>[`Unified.Slab.block_at`](formal/Unified/ModeSpace.lean#L83) | [ModeSpace.lean · L83](formal/Unified/ModeSpace.lean#L83) |

### [SlabDynamics](formal/Unified/SlabDynamics.lean)

全区间模解的存在唯一性和返回 · Existence, uniqueness and return of mode data on a slab

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-slab-start"></a>[`Unified.Slab.start`](formal/Unified/SlabDynamics.lean#L19) | [SlabDynamics.lean · L19](formal/Unified/SlabDynamics.lean#L19) |
| <a id="proof-unified-slab-trajectory"></a>[`Unified.Slab.trajectory`](formal/Unified/SlabDynamics.lean#L22) | [SlabDynamics.lean · L22](formal/Unified/SlabDynamics.lean#L22) |
| <a id="proof-unified-slab-returns"></a>[`Unified.Slab.returns`](formal/Unified/SlabDynamics.lean#L25) | [SlabDynamics.lean · L25](formal/Unified/SlabDynamics.lean#L25) |
| <a id="proof-unified-slab-reaches"></a>[`Unified.Slab.reaches`](formal/Unified/SlabDynamics.lean#L28) | [SlabDynamics.lean · L28](formal/Unified/SlabDynamics.lean#L28) |
| <a id="proof-unified-slab-canonical"></a>[`Unified.Slab.canonical`](formal/Unified/SlabDynamics.lean#L31) | [SlabDynamics.lean · L31](formal/Unified/SlabDynamics.lean#L31) |
| <a id="proof-unified-slab-canonical_back"></a>[`Unified.Slab.canonical_back`](formal/Unified/SlabDynamics.lean#L35) | [SlabDynamics.lean · L35](formal/Unified/SlabDynamics.lean#L35) |
| <a id="proof-unified-slab-from_slice"></a>[`Unified.Slab.from_slice`](formal/Unified/SlabDynamics.lean#L39) | [SlabDynamics.lean · L39](formal/Unified/SlabDynamics.lean#L39) |
| <a id="proof-unified-slab-unique_on_slab"></a>[`Unified.Slab.unique_on_slab`](formal/Unified/SlabDynamics.lean#L44) | [SlabDynamics.lean · L44](formal/Unified/SlabDynamics.lean#L44) |
| <a id="proof-unified-slab-from_coefficients"></a>[`Unified.Slab.from_coefficients`](formal/Unified/SlabDynamics.lean#L51) | [SlabDynamics.lean · L51](formal/Unified/SlabDynamics.lean#L51) |
| <a id="proof-unified-slab-cauchy_data"></a>[`Unified.Slab.cauchy_data`](formal/Unified/SlabDynamics.lean#L56) | [SlabDynamics.lean · L56](formal/Unified/SlabDynamics.lean#L56) |
| <a id="proof-unified-slab-local_relation"></a>[`Unified.Slab.local_relation`](formal/Unified/SlabDynamics.lean#L70) | [SlabDynamics.lean · L70](formal/Unified/SlabDynamics.lean#L70) |
| <a id="proof-unified-slab-slice_range"></a>[`Unified.Slab.slice_range`](formal/Unified/SlabDynamics.lean#L76) | [SlabDynamics.lean · L76](formal/Unified/SlabDynamics.lean#L76) |

### [FLRWModes](formal/Unified/FLRWModes.lean)

膨胀背景上的约化作用量与哈密顿方程 · Reduced action and Hamilton equations on expanding backgrounds

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-flrw-legendre"></a>[`Unified.FLRW.legendre`](formal/Unified/FLRWModes.lean#L23) | [FLRWModes.lean · L23](formal/Unified/FLRWModes.lean#L23) |
| <a id="proof-unified-flrw-friction"></a>[`Unified.FLRW.friction`](formal/Unified/FLRWModes.lean#L41) | [FLRWModes.lean · L41](formal/Unified/FLRWModes.lean#L41) |
| <a id="proof-unified-flrw-regular_coefficients"></a>[`Unified.FLRW.regular_coefficients`](formal/Unified/FLRWModes.lean#L54) | [FLRWModes.lean · L54](formal/Unified/FLRWModes.lean#L54) |
| <a id="proof-unified-flrw-full_slab"></a>[`Unified.FLRW.full_slab`](formal/Unified/FLRWModes.lean#L61) | [FLRWModes.lean · L61](formal/Unified/FLRWModes.lean#L61) |

### [Radiation](formal/Unified/Radiation.lean)

辐射背景上的共振解 · Resonant solutions on a radiation background

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-radiation-last_pos"></a>[`Unified.Radiation.last_pos`](formal/Unified/Radiation.lean#L14) | [Radiation.lean · L14](formal/Unified/Radiation.lean#L14) |
| <a id="proof-unified-radiation-growth"></a>[`Unified.Radiation.growth`](formal/Unified/Radiation.lean#L15) | [Radiation.lean · L15](formal/Unified/Radiation.lean#L15) |
| <a id="proof-unified-radiation-scale_pos"></a>[`Unified.Radiation.scale_pos`](formal/Unified/Radiation.lean#L16) | [Radiation.lean · L16](formal/Unified/Radiation.lean#L16) |
| <a id="proof-unified-radiation-pulse_deriv"></a>[`Unified.Radiation.pulse_deriv`](formal/Unified/Radiation.lean#L22) | [Radiation.lean · L22](formal/Unified/Radiation.lean#L22) |
| <a id="proof-unified-radiation-pulse_mode"></a>[`Unified.Radiation.pulse_mode`](formal/Unified/Radiation.lean#L37) | [Radiation.lean · L37](formal/Unified/Radiation.lean#L37) |
| <a id="proof-unified-radiation-beginning"></a>[`Unified.Radiation.beginning`](formal/Unified/Radiation.lean#L44) | [Radiation.lean · L44](formal/Unified/Radiation.lean#L44) |
| <a id="proof-unified-radiation-endpoint"></a>[`Unified.Radiation.endpoint`](formal/Unified/Radiation.lean#L46) | [Radiation.lean · L46](formal/Unified/Radiation.lean#L46) |
| <a id="proof-unified-radiation-regular"></a>[`Unified.Radiation.regular`](formal/Unified/Radiation.lean#L55) | [Radiation.lean · L55](formal/Unified/Radiation.lean#L55) |
| <a id="proof-unified-radiation-squeeze"></a>[`Unified.Radiation.squeeze`](formal/Unified/Radiation.lean#L60) | [Radiation.lean · L60](formal/Unified/Radiation.lean#L60) |

### [GreenCut](formal/Unified/GreenCut.lean)

受约束方程的两侧拼接与支集控制 · Two-sided splicing and support for constrained equations

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-cauchy-local_action"></a>[`Unified.Cauchy.local_action`](formal/Unified/GreenCut.lean#L15) | [GreenCut.lean · L15](formal/Unified/GreenCut.lean#L15) |
| <a id="proof-unified-cauchy-local_support"></a>[`Unified.Cauchy.local_support`](formal/Unified/GreenCut.lean#L19) | [GreenCut.lean · L19](formal/Unified/GreenCut.lean#L19) |
| <a id="proof-unified-cauchy-local_compact"></a>[`Unified.Cauchy.local_compact`](formal/Unified/GreenCut.lean#L28) | [GreenCut.lean · L28](formal/Unified/GreenCut.lean#L28) |
| <a id="proof-unified-cauchy-splice_eq"></a>[`Unified.Cauchy.splice_eq`](formal/Unified/GreenCut.lean#L44) | [GreenCut.lean · L44](formal/Unified/GreenCut.lean#L44) |
| <a id="proof-unified-cauchy-cut_compact"></a>[`Unified.Cauchy.cut_compact`](formal/Unified/GreenCut.lean#L47) | [GreenCut.lean · L47](formal/Unified/GreenCut.lean#L47) |
| <a id="proof-unified-cauchy-outside_split"></a>[`Unified.Cauchy.outside_split`](formal/Unified/GreenCut.lean#L53) | [GreenCut.lean · L53](formal/Unified/GreenCut.lean#L53) |
| <a id="proof-unified-cauchy-restrict_support"></a>[`Unified.Cauchy.restrict_support`](formal/Unified/GreenCut.lean#L63) | [GreenCut.lean · L63](formal/Unified/GreenCut.lean#L63) |
| <a id="proof-unified-cauchy-constraint_zero"></a>[`Unified.Cauchy.constraint_zero`](formal/Unified/GreenCut.lean#L113) | [GreenCut.lean · L113](formal/Unified/GreenCut.lean#L113) |
| <a id="proof-unified-cauchy-subsidiary"></a>[`Unified.Cauchy.subsidiary`](formal/Unified/GreenCut.lean#L116) | [GreenCut.lean · L116](formal/Unified/GreenCut.lean#L116) |
| <a id="proof-unified-cauchy-stays_physical"></a>[`Unified.Cauchy.stays_physical`](formal/Unified/GreenCut.lean#L130) | [GreenCut.lean · L130](formal/Unified/GreenCut.lean#L130) |
| <a id="proof-unified-cauchy-green_representative"></a>[`Unified.Cauchy.green_representative`](formal/Unified/GreenCut.lean#L139) | [GreenCut.lean · L139](formal/Unified/GreenCut.lean#L139) |

### [ErrorComparison](formal/Unified/ErrorComparison.lean)

向上误差集的分离与近似模拟 · Separation of upper cost sets and approximate simulation

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-cosmos-zero_within"></a>[`Unified.Cosmos.zero_within`](formal/Unified/ErrorComparison.lean#L22) | [ErrorComparison.lean · L22](formal/Unified/ErrorComparison.lean#L22) |
| <a id="proof-unified-cosmos-approximate_risk"></a>[`Unified.Cosmos.approximate_risk`](formal/Unified/ErrorComparison.lean#L25) | [ErrorComparison.lean · L25](formal/Unified/ErrorComparison.lean#L25) |
| <a id="proof-unified-cosmos-dual_pair"></a>[`Unified.Cosmos.dual_pair`](formal/Unified/ErrorComparison.lean#L38) | [ErrorComparison.lean · L38](formal/Unified/ErrorComparison.lean#L38) |
| <a id="proof-unified-cosmos-positive_axes"></a>[`Unified.Cosmos.positive_axes`](formal/Unified/ErrorComparison.lean#L44) | [ErrorComparison.lean · L44](formal/Unified/ErrorComparison.lean#L44) |
| <a id="proof-unified-cosmos-normalize_plane"></a>[`Unified.Cosmos.normalize_plane`](formal/Unified/ErrorComparison.lean#L56) | [ErrorComparison.lean · L56](formal/Unified/ErrorComparison.lean#L56) |
| <a id="proof-unified-cosmos-error_closure"></a>[`Unified.Cosmos.error_closure`](formal/Unified/ErrorComparison.lean#L68) | [ErrorComparison.lean · L68](formal/Unified/ErrorComparison.lean#L68) |
| <a id="proof-unified-cosmos-sharp_comparison"></a>[`Unified.Cosmos.sharp_comparison`](formal/Unified/ErrorComparison.lean#L86) | [ErrorComparison.lean · L86](formal/Unified/ErrorComparison.lean#L86) |
| <a id="proof-unified-cosmos-comparison"></a>[`Unified.Cosmos.comparison`](formal/Unified/ErrorComparison.lean#L98) | [ErrorComparison.lean · L98](formal/Unified/ErrorComparison.lean#L98) |
| <a id="proof-unified-cosmos-recovery_iff"></a>[`Unified.Cosmos.recovery_iff`](formal/Unified/ErrorComparison.lean#L107) | [ErrorComparison.lean · L107](formal/Unified/ErrorComparison.lean#L107) |

### [QuantumComparison](formal/Unified/QuantumComparison.lean)

二次误差凸性与单侧 Schwarz 比较 · Convex quadratic costs and one-sided Schwarz comparison

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-cosmos-quantum_convex"></a>[`Unified.Cosmos.quantum_convex`](formal/Unified/QuantumComparison.lean#L15) | [QuantumComparison.lean · L15](formal/Unified/QuantumComparison.lean#L15) |
| <a id="proof-unified-cosmos-schwarz"></a>[`Unified.Cosmos.schwarz`](formal/Unified/QuantumComparison.lean#L31) | [QuantumComparison.lean · L31](formal/Unified/QuantumComparison.lean#L31) |
| <a id="proof-unified-cosmos-exact_observables"></a>[`Unified.Cosmos.exact_observables`](formal/Unified/QuantumComparison.lean#L42) | [QuantumComparison.lean · L42](formal/Unified/QuantumComparison.lean#L42) |
| <a id="proof-unified-cosmos-transport_equality"></a>[`Unified.Cosmos.transport_equality`](formal/Unified/QuantumComparison.lean#L50) | [QuantumComparison.lean · L50](formal/Unified/QuantumComparison.lean#L50) |
| <a id="proof-unified-cosmos-complete_slice"></a>[`Unified.Cosmos.complete_slice`](formal/Unified/QuantumComparison.lean#L59) | [QuantumComparison.lean · L59](formal/Unified/QuantumComparison.lean#L59) |

### [CovariantSlice](formal/Unified/CovariantSlice.lean)

解代数态对的拉回及切片比较 · Pulling back solution-algebra inputs and comparing slices

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-cosmos-input_ext"></a>[`Unified.Cosmos.input_ext`](formal/Unified/CovariantSlice.lean#L17) | [CovariantSlice.lean · L17](formal/Unified/CovariantSlice.lean#L17) |
| <a id="proof-unified-cosmos-pull_cyclic"></a>[`Unified.Cosmos.pull_cyclic`](formal/Unified/CovariantSlice.lean#L31) | [CovariantSlice.lean · L31](formal/Unified/CovariantSlice.lean#L31) |
| <a id="proof-unified-cosmos-pull_cost"></a>[`Unified.Cosmos.pull_cost`](formal/Unified/CovariantSlice.lean#L36) | [CovariantSlice.lean · L36](formal/Unified/CovariantSlice.lean#L36) |
| <a id="proof-unified-cosmos-pull_profile"></a>[`Unified.Cosmos.pull_profile`](formal/Unified/CovariantSlice.lean#L43) | [CovariantSlice.lean · L43](formal/Unified/CovariantSlice.lean#L43) |
| <a id="proof-unified-cosmos-chart_scalars"></a>[`Unified.Cosmos.chart_scalars`](formal/Unified/CovariantSlice.lean#L53) | [CovariantSlice.lean · L53](formal/Unified/CovariantSlice.lean#L53) |
| <a id="proof-unified-cosmos-slice_independence"></a>[`Unified.Cosmos.slice_independence`](formal/Unified/CovariantSlice.lean#L58) | [CovariantSlice.lean · L58](formal/Unified/CovariantSlice.lean#L58) |
| <a id="proof-unified-cosmos-covariant_conservation"></a>[`Unified.Cosmos.covariant_conservation`](formal/Unified/CovariantSlice.lean#L71) | [CovariantSlice.lean · L71](formal/Unified/CovariantSlice.lean#L71) |
| <a id="proof-unified-cosmos-matrix_pull"></a>[`Unified.Cosmos.matrix_pull`](formal/Unified/CovariantSlice.lean#L86) | [CovariantSlice.lean · L86](formal/Unified/CovariantSlice.lean#L86) |
| <a id="proof-unified-cosmos-finite_charts"></a>[`Unified.Cosmos.finite_charts`](formal/Unified/CovariantSlice.lean#L98) | [CovariantSlice.lean · L98](formal/Unified/CovariantSlice.lean#L98) |

### [FieldNet](formal/Unified/FieldNet.lean)

场方程关系与时带生成 · Field equations and time-band generation

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-cauchy-time_slice"></a>[`Unified.Cauchy.time_slice`](formal/Unified/FieldNet.lean#L24) | [FieldNet.lean · L24](formal/Unified/FieldNet.lean#L24) |
| <a id="proof-unified-cauchy-available"></a>[`Unified.Cauchy.available`](formal/Unified/FieldNet.lean#L38) | [FieldNet.lean · L38](formal/Unified/FieldNet.lean#L38) |
| <a id="proof-unified-cauchy-equality_algebra"></a>[`Unified.Cauchy.equality_algebra`](formal/Unified/FieldNet.lean#L41) | [FieldNet.lean · L41](formal/Unified/FieldNet.lean#L41) |
| <a id="proof-unified-cauchy-two_bands"></a>[`Unified.Cauchy.two_bands`](formal/Unified/FieldNet.lean#L45) | [FieldNet.lean · L45](formal/Unified/FieldNet.lean#L45) |
| <a id="proof-unified-cauchy-quantum_field"></a>[`Unified.Cauchy.quantum_field`](formal/Unified/FieldNet.lean#L55) | [FieldNet.lean · L55](formal/Unified/FieldNet.lean#L55) |
| <a id="proof-unified-cauchy-matter_band"></a>[`Unified.Cauchy.matter_band`](formal/Unified/FieldNet.lean#L90) | [FieldNet.lean · L90](formal/Unified/FieldNet.lean#L90) |

### [FieldConservation](formal/Unified/FieldConservation.lean)

由源的单侧解导出场的守恒 · Field conservation from one-sided source solutions

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-cauchy-field_costs"></a>[`Unified.Cauchy.field_costs`](formal/Unified/FieldConservation.lean#L19) | [FieldConservation.lean · L19](formal/Unified/FieldConservation.lean#L19) |
| <a id="proof-unified-cauchy-quantum_matter"></a>[`Unified.Cauchy.quantum_matter`](formal/Unified/FieldConservation.lean#L32) | [FieldConservation.lean · L32](formal/Unified/FieldConservation.lean#L32) |

### [JointForms](formal/Unified/JointForms.lean)

两正二次型和共同零空间 · Two positive forms and their common kernel

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-pencil-represent"></a>[`Unified.Pencil.represent`](formal/Unified/JointForms.lean#L36) | [JointForms.lean · L36](formal/Unified/JointForms.lean#L36) |
| <a id="proof-unified-pencil-normalized_model"></a>[`Unified.Pencil.normalized_model`](formal/Unified/JointForms.lean#L55) | [JointForms.lean · L55](formal/Unified/JointForms.lean#L55) |

### [RemoveKernel](formal/Unified/RemoveKernel.lean)

去除共同零空间与有限维内积 · Removing the joint kernel and a finite inner product

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-pencil-radical"></a>[`Unified.Pencil.radical`](formal/Unified/RemoveKernel.lean#L20) | [RemoveKernel.lean · L20](formal/Unified/RemoveKernel.lean#L20) |
| <a id="proof-unified-pencil-null_iff"></a>[`Unified.Pencil.null_iff`](formal/Unified/RemoveKernel.lean#L37) | [RemoveKernel.lean · L37](formal/Unified/RemoveKernel.lean#L37) |
| <a id="proof-unified-pencil-positive_diagonal"></a>[`Unified.Pencil.positive_diagonal`](formal/Unified/RemoveKernel.lean#L47) | [RemoveKernel.lean · L47](formal/Unified/RemoveKernel.lean#L47) |
| <a id="proof-unified-pencil-equal_squares"></a>[`Unified.Pencil.equal_squares`](formal/Unified/RemoveKernel.lean#L68) | [RemoveKernel.lean · L68](formal/Unified/RemoveKernel.lean#L68) |
| <a id="proof-unified-pencil-finite_diagonal"></a>[`Unified.Pencil.finite_diagonal`](formal/Unified/RemoveKernel.lean#L73) | [RemoveKernel.lean · L73](formal/Unified/RemoveKernel.lean#L73) |

### [SpectralRisk](formal/Unified/SpectralRisk.lean)

可测评分最优化及谱核积分 · Optimizing measurable rules and integrating the spectral kernel

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-divergence-constants"></a>[`Unified.Divergence.constants`](formal/Unified/SpectralRisk.lean#L32) | [SpectralRisk.lean · L32](formal/Unified/SpectralRisk.lean#L32) |
| <a id="proof-unified-divergence-integrable_parts"></a>[`Unified.Divergence.integrable_parts`](formal/Unified/SpectralRisk.lean#L37) | [SpectralRisk.lean · L37](formal/Unified/SpectralRisk.lean#L37) |
| <a id="proof-unified-divergence-risk_formula"></a>[`Unified.Divergence.risk_formula`](formal/Unified/SpectralRisk.lean#L54) | [SpectralRisk.lean · L54](formal/Unified/SpectralRisk.lean#L54) |
| <a id="proof-unified-divergence-optimal_rule"></a>[`Unified.Divergence.optimal_rule`](formal/Unified/SpectralRisk.lean#L63) | [SpectralRisk.lean · L63](formal/Unified/SpectralRisk.lean#L63) |
| <a id="proof-unified-divergence-bayes_formula"></a>[`Unified.Divergence.bayes_formula`](formal/Unified/SpectralRisk.lean#L74) | [SpectralRisk.lean · L74](formal/Unified/SpectralRisk.lean#L74) |

### [FinitePencil](formal/Unified/FinitePencil.lean)

有限维正型对的同时对角化 · Simultaneous diagonalization for a finite positive pair

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-pencil-nonneg"></a>[`Unified.Pencil.nonneg`](formal/Unified/FinitePencil.lean#L12) | [FinitePencil.lean · L12](formal/Unified/FinitePencil.lean#L12) |
| <a id="proof-unified-pencil-denom"></a>[`Unified.Pencil.denom`](formal/Unified/FinitePencil.lean#L18) | [FinitePencil.lean · L18](formal/Unified/FinitePencil.lean#L18) |
| <a id="proof-unified-pencil-continuous_value"></a>[`Unified.Pencil.continuous_value`](formal/Unified/FinitePencil.lean#L25) | [FinitePencil.lean · L25](formal/Unified/FinitePencil.lean#L25) |
| <a id="proof-unified-pencil-weighted_gap"></a>[`Unified.Pencil.weighted_gap`](formal/Unified/FinitePencil.lean#L30) | [FinitePencil.lean · L30](formal/Unified/FinitePencil.lean#L30) |
| <a id="proof-unified-pencil-mass"></a>[`Unified.Pencil.mass`](formal/Unified/FinitePencil.lean#L48) | [FinitePencil.lean · L48](formal/Unified/FinitePencil.lean#L48) |
| <a id="proof-unified-pencil-diagonal_gap"></a>[`Unified.Pencil.diagonal_gap`](formal/Unified/FinitePencil.lean#L67) | [FinitePencil.lean · L67](formal/Unified/FinitePencil.lean#L67) |
| <a id="proof-unified-pencil-finite_model"></a>[`Unified.Pencil.finite_model`](formal/Unified/FinitePencil.lean#L76) | [FinitePencil.lean · L76](formal/Unified/FinitePencil.lean#L76) |

### [PencilMeasure](formal/Unified/PencilMeasure.lean)

有限谱测度的弱极限和正泛函 · Weak limits of finite spectral measures and positive functionals

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-pencil-bounded_eval"></a>[`Unified.Pencil.bounded_eval`](formal/Unified/PencilMeasure.lean#L12) | [PencilMeasure.lean · L12](formal/Unified/PencilMeasure.lean#L12) |
| <a id="proof-unified-pencil-bounded_limit"></a>[`Unified.Pencil.bounded_limit`](formal/Unified/PencilMeasure.lean#L22) | [PencilMeasure.lean · L22](formal/Unified/PencilMeasure.lean#L22) |
| <a id="proof-unified-pencil-limit_functional"></a>[`Unified.Pencil.limit_functional`](formal/Unified/PencilMeasure.lean#L34) | [PencilMeasure.lean · L34](formal/Unified/PencilMeasure.lean#L34) |
| <a id="proof-unified-pencil-weak_limit"></a>[`Unified.Pencil.weak_limit`](formal/Unified/PencilMeasure.lean#L57) | [PencilMeasure.lean · L57](formal/Unified/PencilMeasure.lean#L57) |

### [FieldCuts](formal/Unified/FieldCuts.lean)

任意线性决策空间的有限维逼近 · Finite-dimensional approximation of arbitrary linear decision spaces

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-pencil-objective_eq"></a>[`Unified.Pencil.objective_eq`](formal/Unified/FieldCuts.lean#L31) | [FieldCuts.lean · L31](formal/Unified/FieldCuts.lean#L31) |
| <a id="proof-unified-pencil-packet_cut"></a>[`Unified.Pencil.packet_cut`](formal/Unified/FieldCuts.lean#L36) | [FieldCuts.lean · L36](formal/Unified/FieldCuts.lean#L36) |
| <a id="proof-unified-pencil-scalar_mem"></a>[`Unified.Pencil.scalar_mem`](formal/Unified/FieldCuts.lean#L60) | [FieldCuts.lean · L60](formal/Unified/FieldCuts.lean#L60) |
| <a id="proof-unified-pencil-cut_limit"></a>[`Unified.Pencil.cut_limit`](formal/Unified/FieldCuts.lean#L62) | [FieldCuts.lean · L62](formal/Unified/FieldCuts.lean#L62) |

### [SpectralEntropy](formal/Unified/SpectralEntropy.lean)

非负补偿项和扩展相对熵 · Nonnegative compensation and extended relative entropy

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-divergence-integrable_kernel"></a>[`Unified.Divergence.integrable_kernel`](formal/Unified/SpectralEntropy.lean#L13) | [SpectralEntropy.lean · L13](formal/Unified/SpectralEntropy.lean#L13) |
| <a id="proof-unified-divergence-kernel_profile"></a>[`Unified.Divergence.kernel_profile`](formal/Unified/SpectralEntropy.lean#L25) | [SpectralEntropy.lean · L25](formal/Unified/SpectralEntropy.lean#L25) |
| <a id="proof-unified-divergence-kernel_tonelli"></a>[`Unified.Divergence.kernel_tonelli`](formal/Unified/SpectralEntropy.lean#L36) | [SpectralEntropy.lean · L36](formal/Unified/SpectralEntropy.lean#L36) |
| <a id="proof-unified-divergence-spectral_entropy"></a>[`Unified.Divergence.spectral_entropy`](formal/Unified/SpectralEntropy.lean#L47) | [SpectralEntropy.lean · L47](formal/Unified/SpectralEntropy.lean#L47) |

### [PencilRepresentation](formal/Unified/PencilRepresentation.lean)

一般决策空间的谱表示 · Spectral representation of general decision spaces

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-pencil-representation"></a>[`Unified.Pencil.representation`](formal/Unified/PencilRepresentation.lean#L21) | [PencilRepresentation.lean · L21](formal/Unified/PencilRepresentation.lean#L21) |
| <a id="proof-unified-pencil-equivalent_risk"></a>[`Unified.Pencil.equivalent_risk`](formal/Unified/PencilRepresentation.lean#L53) | [PencilRepresentation.lean · L53](formal/Unified/PencilRepresentation.lean#L53) |
| <a id="proof-unified-pencil-equivalent_curve"></a>[`Unified.Pencil.equivalent_curve`](formal/Unified/PencilRepresentation.lean#L60) | [PencilRepresentation.lean · L60](formal/Unified/PencilRepresentation.lean#L60) |
| <a id="proof-unified-pencil-arbitrary_spectrum"></a>[`Unified.Pencil.arbitrary_spectrum`](formal/Unified/PencilRepresentation.lean#L65) | [PencilRepresentation.lean · L65](formal/Unified/PencilRepresentation.lean#L65) |

### [ResolventTests](formal/Unified/ResolventTests.lean)

预解式族与先验变换 · Resolvent tests and the prior transform

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-pencil-cont_complement"></a>[`Unified.Pencil.cont_complement`](formal/Unified/ResolventTests.lean#L13) | [ResolventTests.lean · L13](formal/Unified/ResolventTests.lean#L13) |
| <a id="proof-unified-pencil-cont_delta"></a>[`Unified.Pencil.cont_delta`](formal/Unified/ResolventTests.lean#L15) | [ResolventTests.lean · L15](formal/Unified/ResolventTests.lean#L15) |
| <a id="proof-unified-pencil-cont_coord"></a>[`Unified.Pencil.cont_coord`](formal/Unified/ResolventTests.lean#L19) | [ResolventTests.lean · L19](formal/Unified/ResolventTests.lean#L19) |
| <a id="proof-unified-pencil-coord_inj"></a>[`Unified.Pencil.coord_inj`](formal/Unified/ResolventTests.lean#L22) | [ResolventTests.lean · L22](formal/Unified/ResolventTests.lean#L22) |
| <a id="proof-unified-pencil-divided"></a>[`Unified.Pencil.divided`](formal/Unified/ResolventTests.lean#L28) | [ResolventTests.lean · L28](formal/Unified/ResolventTests.lean#L28) |
| <a id="proof-unified-pencil-kernel_coord"></a>[`Unified.Pencil.kernel_coord`](formal/Unified/ResolventTests.lean#L39) | [ResolventTests.lean · L39](formal/Unified/ResolventTests.lean#L39) |
| <a id="proof-unified-pencil-finite_axis"></a>[`Unified.Pencil.finite_axis`](formal/Unified/ResolventTests.lean#L52) | [ResolventTests.lean · L52](formal/Unified/ResolventTests.lean#L52) |
| <a id="proof-unified-pencil-mass_eq"></a>[`Unified.Pencil.mass_eq`](formal/Unified/ResolventTests.lean#L56) | [ResolventTests.lean · L56](formal/Unified/ResolventTests.lean#L56) |
| <a id="proof-unified-pencil-centered"></a>[`Unified.Pencil.centered`](formal/Unified/ResolventTests.lean#L63) | [ResolventTests.lean · L63](formal/Unified/ResolventTests.lean#L63) |
| <a id="proof-unified-pencil-transform"></a>[`Unified.Pencil.transform`](formal/Unified/ResolventTests.lean#L69) | [ResolventTests.lean · L69](formal/Unified/ResolventTests.lean#L69) |

### [PriorMoments](formal/Unified/PriorMoments.lean)

预解式差商与各阶矩 · Resolvent differences and moments of all orders

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-pencil-moment_cont"></a>[`Unified.Pencil.moment_cont`](formal/Unified/PriorMoments.lean#L14) | [PriorMoments.lean · L14](formal/Unified/PriorMoments.lean#L14) |
| <a id="proof-unified-pencil-moment_step"></a>[`Unified.Pencil.moment_step`](formal/Unified/PriorMoments.lean#L28) | [PriorMoments.lean · L28](formal/Unified/PriorMoments.lean#L28) |
| <a id="proof-unified-pencil-interior_moments"></a>[`Unified.Pencil.interior_moments`](formal/Unified/PriorMoments.lean#L40) | [PriorMoments.lean · L40](formal/Unified/PriorMoments.lean#L40) |

### [AxisDetermination](formal/Unified/AxisDetermination.lean)

多项式逼近与测度的唯一确定 · Polynomial approximation and measure determination

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-pencil-polynomial_equal"></a>[`Unified.Pencil.polynomial_equal`](formal/Unified/AxisDetermination.lean#L23) | [AxisDetermination.lean · L23](formal/Unified/AxisDetermination.lean#L23) |
| <a id="proof-unified-pencil-determined"></a>[`Unified.Pencil.determined`](formal/Unified/AxisDetermination.lean#L38) | [AxisDetermination.lean · L38](formal/Unified/AxisDetermination.lean#L38) |

### [SparseSpectrum](formal/Unified/SparseSpectrum.lean)

稀疏先验与整条曲线的恢复 · Sparse priors and recovery of the entire curve

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-pencil-test_unique"></a>[`Unified.Pencil.test_unique`](formal/Unified/SparseSpectrum.lean#L12) | [SparseSpectrum.lean · L12](formal/Unified/SparseSpectrum.lean#L12) |
| <a id="proof-unified-pencil-uniqueness"></a>[`Unified.Pencil.uniqueness`](formal/Unified/SparseSpectrum.lean#L28) | [SparseSpectrum.lean · L28](formal/Unified/SparseSpectrum.lean#L28) |
| <a id="proof-unified-pencil-same_measure"></a>[`Unified.Pencil.same_measure`](formal/Unified/SparseSpectrum.lean#L32) | [SparseSpectrum.lean · L32](formal/Unified/SparseSpectrum.lean#L32) |
| <a id="proof-unified-pencil-unique_spectrum"></a>[`Unified.Pencil.unique_spectrum`](formal/Unified/SparseSpectrum.lean#L40) | [SparseSpectrum.lean · L40](formal/Unified/SparseSpectrum.lean#L40) |
| <a id="proof-unified-pencil-sparse_curve"></a>[`Unified.Pencil.sparse_curve`](formal/Unified/SparseSpectrum.lean#L45) | [SparseSpectrum.lean · L45](formal/Unified/SparseSpectrum.lean#L45) |

### [SparseRecovery](formal/Unified/SparseRecovery.lean)

聚点支集下的有限检测 · A finite integral test with an interior support limit

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-pencil-accumulation_filter"></a>[`Unified.Pencil.accumulation_filter`](formal/Unified/SparseRecovery.lean#L15) | [SparseRecovery.lean · L15](formal/Unified/SparseRecovery.lean#L15) |
| <a id="proof-unified-pencil-mean_total"></a>[`Unified.Pencil.mean_total`](formal/Unified/SparseRecovery.lean#L32) | [SparseRecovery.lean · L32](formal/Unified/SparseRecovery.lean#L32) |
| <a id="proof-unified-pencil-mean_finite"></a>[`Unified.Pencil.mean_finite`](formal/Unified/SparseRecovery.lean#L41) | [SparseRecovery.lean · L41](formal/Unified/SparseRecovery.lean#L41) |
| <a id="proof-unified-pencil-mean_ae"></a>[`Unified.Pencil.mean_ae`](formal/Unified/SparseRecovery.lean#L51) | [SparseRecovery.lean · L51](formal/Unified/SparseRecovery.lean#L51) |
| <a id="proof-unified-pencil-one_average"></a>[`Unified.Pencil.one_average`](formal/Unified/SparseRecovery.lean#L71) | [SparseRecovery.lean · L71](formal/Unified/SparseRecovery.lean#L71) |

### [CosmicField](formal/Unified/CosmicField.lean)

解标签的时带等价与无限模守恒 · Equivalence of solution labels and conservation for infinitely many modes

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-flrw-sector_one"></a>[`Unified.FLRW.sector_one`](formal/Unified/CosmicField.lean#L18) | [CosmicField.lean · L18](formal/Unified/CosmicField.lean#L18) |
| <a id="proof-unified-flrw-equal_sector"></a>[`Unified.FLRW.equal_sector`](formal/Unified/CosmicField.lean#L21) | [CosmicField.lean · L21](formal/Unified/CosmicField.lean#L21) |
| <a id="proof-unified-flrw-cosmic_conservation"></a>[`Unified.FLRW.cosmic_conservation`](formal/Unified/CosmicField.lean#L29) | [CosmicField.lean · L29](formal/Unified/CosmicField.lean#L29) |
| <a id="proof-unified-flrw-cosmic_complete"></a>[`Unified.FLRW.cosmic_complete`](formal/Unified/CosmicField.lean#L44) | [CosmicField.lean · L44](formal/Unified/CosmicField.lean#L44) |

### [GramPositive](formal/Unified/GramPositive.lean)

指数核的正半定性 · Positive semidefiniteness of the exponential kernel

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-coherent-gram_power"></a>[`Unified.Coherent.gram_power`](formal/Unified/GramPositive.lean#L19) | [GramPositive.lean · L19](formal/Unified/GramPositive.lean#L19) |
| <a id="proof-unified-coherent-exp_gram"></a>[`Unified.Coherent.exp_gram`](formal/Unified/GramPositive.lean#L44) | [GramPositive.lean · L44](formal/Unified/GramPositive.lean#L44) |

### [GaussianAxis](formal/Unified/GaussianAxis.lean)

单坐标复振幅与辛积 · Single-coordinate complex amplitudes and symplectic products

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-coherent-one_mode"></a>[`Unified.Coherent.one_mode`](formal/Unified/GaussianAxis.lean#L15) | [GaussianAxis.lean · L15](formal/Unified/GaussianAxis.lean#L15) |
| <a id="proof-unified-coherent-size_zero"></a>[`Unified.Coherent.size_zero`](formal/Unified/GaussianAxis.lean#L33) | [GaussianAxis.lean · L33](formal/Unified/GaussianAxis.lean#L33) |
| <a id="proof-unified-coherent-size_neg"></a>[`Unified.Coherent.size_neg`](formal/Unified/GaussianAxis.lean#L35) | [GaussianAxis.lean · L35](formal/Unified/GaussianAxis.lean#L35) |
| <a id="proof-unified-coherent-size_atom"></a>[`Unified.Coherent.size_atom`](formal/Unified/GaussianAxis.lean#L39) | [GaussianAxis.lean · L39](formal/Unified/GaussianAxis.lean#L39) |
| <a id="proof-unified-coherent-size_split"></a>[`Unified.Coherent.size_split`](formal/Unified/GaussianAxis.lean#L48) | [GaussianAxis.lean · L48](formal/Unified/GaussianAxis.lean#L48) |
| <a id="proof-unified-coherent-size_on"></a>[`Unified.Coherent.size_on`](formal/Unified/GaussianAxis.lean#L56) | [GaussianAxis.lean · L56](formal/Unified/GaussianAxis.lean#L56) |
| <a id="proof-unified-coherent-bracket_on"></a>[`Unified.Coherent.bracket_on`](formal/Unified/GaussianAxis.lean#L62) | [GaussianAxis.lean · L62](formal/Unified/GaussianAxis.lean#L62) |
| <a id="proof-unified-coherent-gram_identity"></a>[`Unified.Coherent.gram_identity`](formal/Unified/GaussianAxis.lean#L68) | [GaussianAxis.lean · L68](formal/Unified/GaussianAxis.lean#L68) |

### [GaussianKernel](formal/Unified/GaussianKernel.lean)

多模高斯核与相位关系 · Multimode Gaussian kernels and phase identities

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-coherent-phase_zero"></a>[`Unified.Coherent.phase_zero`](formal/Unified/GaussianKernel.lean#L11) | [GaussianKernel.lean · L11](formal/Unified/GaussianKernel.lean#L11) |
| <a id="proof-unified-coherent-phase_sum"></a>[`Unified.Coherent.phase_sum`](formal/Unified/GaussianKernel.lean#L13) | [GaussianKernel.lean · L13](formal/Unified/GaussianKernel.lean#L13) |
| <a id="proof-unified-coherent-phase_conj"></a>[`Unified.Coherent.phase_conj`](formal/Unified/GaussianKernel.lean#L17) | [GaussianKernel.lean · L17](formal/Unified/GaussianKernel.lean#L17) |
| <a id="proof-unified-coherent-cocycle"></a>[`Unified.Coherent.cocycle`](formal/Unified/GaussianKernel.lean#L29) | [GaussianKernel.lean · L29](formal/Unified/GaussianKernel.lean#L29) |
| <a id="proof-unified-coherent-amp_conj"></a>[`Unified.Coherent.amp_conj`](formal/Unified/GaussianKernel.lean#L36) | [GaussianKernel.lean · L36](formal/Unified/GaussianKernel.lean#L36) |
| <a id="proof-unified-coherent-amp_zero"></a>[`Unified.Coherent.amp_zero`](formal/Unified/GaussianKernel.lean#L39) | [GaussianKernel.lean · L39](formal/Unified/GaussianKernel.lean#L39) |
| <a id="proof-unified-coherent-conjugate"></a>[`Unified.Coherent.conjugate`](formal/Unified/GaussianKernel.lean#L41) | [GaussianKernel.lean · L41](formal/Unified/GaussianKernel.lean#L41) |
| <a id="proof-unified-coherent-diagonal"></a>[`Unified.Coherent.diagonal`](formal/Unified/GaussianKernel.lean#L47) | [GaussianKernel.lean · L47](formal/Unified/GaussianKernel.lean#L47) |
| <a id="proof-unified-coherent-covariance"></a>[`Unified.Coherent.covariance`](formal/Unified/GaussianKernel.lean#L50) | [GaussianKernel.lean · L50](formal/Unified/GaussianKernel.lean#L50) |
| <a id="proof-unified-coherent-factor"></a>[`Unified.Coherent.factor`](formal/Unified/GaussianKernel.lean#L58) | [GaussianKernel.lean · L58](formal/Unified/GaussianKernel.lean#L58) |
| <a id="proof-unified-coherent-positive"></a>[`Unified.Coherent.positive`](formal/Unified/GaussianKernel.lean#L68) | [GaussianKernel.lean · L68](formal/Unified/GaussianKernel.lean#L68) |

### [KetSpace](formal/Unified/KetSpace.lean)

相干向量的半内积空间 · The semi-inner-product space of coherent vectors

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-coherent-hermitian"></a>[`Unified.Coherent.hermitian`](formal/Unified/KetSpace.lean#L18) | [KetSpace.lean · L18](formal/Unified/KetSpace.lean#L18) |
| <a id="proof-unified-coherent-left_add"></a>[`Unified.Coherent.left_add`](formal/Unified/KetSpace.lean#L26) | [KetSpace.lean · L26](formal/Unified/KetSpace.lean#L26) |
| <a id="proof-unified-coherent-right_add"></a>[`Unified.Coherent.right_add`](formal/Unified/KetSpace.lean#L33) | [KetSpace.lean · L33](formal/Unified/KetSpace.lean#L33) |
| <a id="proof-unified-coherent-left_scale"></a>[`Unified.Coherent.left_scale`](formal/Unified/KetSpace.lean#L36) | [KetSpace.lean · L36](formal/Unified/KetSpace.lean#L36) |
| <a id="proof-unified-coherent-right_scale"></a>[`Unified.Coherent.right_scale`](formal/Unified/KetSpace.lean#L42) | [KetSpace.lean · L42](formal/Unified/KetSpace.lean#L42) |
| <a id="proof-unified-coherent-ket_pair"></a>[`Unified.Coherent.ket_pair`](formal/Unified/KetSpace.lean#L45) | [KetSpace.lean · L45](formal/Unified/KetSpace.lean#L45) |
| <a id="proof-unified-coherent-shift_single"></a>[`Unified.Coherent.shift_single`](formal/Unified/KetSpace.lean#L59) | [KetSpace.lean · L59](formal/Unified/KetSpace.lean#L59) |
| <a id="proof-unified-coherent-isometry"></a>[`Unified.Coherent.isometry`](formal/Unified/KetSpace.lean#L63) | [KetSpace.lean · L63](formal/Unified/KetSpace.lean#L63) |

### [GaussianHilbert](formal/Unified/GaussianHilbert.lean)

完备化与稠密的高斯向量族 · Completion and the total Gaussian family

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-coherent-lift_coe"></a>[`Unified.Coherent.lift_coe`](formal/Unified/GaussianHilbert.lean#L28) | [GaussianHilbert.lean · L28](formal/Unified/GaussianHilbert.lean#L28) |
| <a id="proof-unified-coherent-lift_inner"></a>[`Unified.Coherent.lift_inner`](formal/Unified/GaussianHilbert.lean#L32) | [GaussianHilbert.lean · L32](formal/Unified/GaussianHilbert.lean#L32) |
| <a id="proof-unified-coherent-construct"></a>[`Unified.Coherent.construct`](formal/Unified/GaussianHilbert.lean#L40) | [GaussianHilbert.lean · L40](formal/Unified/GaussianHilbert.lean#L40) |

### [WeylRelations](formal/Unified/WeylRelations.lean)

Weyl 关系、等距性与真空读数 · Weyl relations, isometry and vacuum expectations

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-coherent-weyl_zero"></a>[`Unified.Coherent.Weyl_zero`](formal/Unified/WeylRelations.lean#L21) | [WeylRelations.lean · L21](formal/Unified/WeylRelations.lean#L21) |
| <a id="proof-unified-coherent-weyl_product"></a>[`Unified.Coherent.Weyl_product`](formal/Unified/WeylRelations.lean#L27) | [WeylRelations.lean · L27](formal/Unified/WeylRelations.lean#L27) |
| <a id="proof-unified-coherent-weyl_inverse"></a>[`Unified.Coherent.Weyl_inverse`](formal/Unified/WeylRelations.lean#L33) | [WeylRelations.lean · L33](formal/Unified/WeylRelations.lean#L33) |
| <a id="proof-unified-coherent-canonical_relations"></a>[`Unified.Coherent.canonical_relations`](formal/Unified/WeylRelations.lean#L39) | [WeylRelations.lean · L39](formal/Unified/WeylRelations.lean#L39) |
| <a id="proof-unified-coherent-ket_norm"></a>[`Unified.Coherent.ket_norm`](formal/Unified/WeylRelations.lean#L48) | [WeylRelations.lean · L48](formal/Unified/WeylRelations.lean#L48) |
| <a id="proof-unified-coherent-weyl_norm"></a>[`Unified.Coherent.Weyl_norm`](formal/Unified/WeylRelations.lean#L52) | [WeylRelations.lean · L52](formal/Unified/WeylRelations.lean#L52) |
| <a id="proof-unified-coherent-vacuum"></a>[`Unified.Coherent.vacuum`](formal/Unified/WeylRelations.lean#L55) | [WeylRelations.lean · L55](formal/Unified/WeylRelations.lean#L55) |

### [FiniteExcitation](formal/Unified/FiniteExcitation.lean)

有限激发向量的远端矩阵元 · Tail coefficients of finite excitations

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-coherent-kick_size"></a>[`Unified.Coherent.kick_size`](formal/Unified/FiniteExcitation.lean#L16) | [FiniteExcitation.lean · L16](formal/Unified/FiniteExcitation.lean#L16) |
| <a id="proof-unified-coherent-kick_disjoint"></a>[`Unified.Coherent.kick_disjoint`](formal/Unified/FiniteExcitation.lean#L22) | [FiniteExcitation.lean · L22](formal/Unified/FiniteExcitation.lean#L22) |
| <a id="proof-unified-coherent-off_support"></a>[`Unified.Coherent.off_support`](formal/Unified/FiniteExcitation.lean#L33) | [FiniteExcitation.lean · L33](formal/Unified/FiniteExcitation.lean#L33) |
| <a id="proof-unified-coherent-fresh"></a>[`Unified.Coherent.fresh`](formal/Unified/FiniteExcitation.lean#L39) | [FiniteExcitation.lean · L39](formal/Unified/FiniteExcitation.lean#L39) |
| <a id="proof-unified-coherent-finite_coeff"></a>[`Unified.Coherent.finite_coeff`](formal/Unified/FiniteExcitation.lean#L53) | [FiniteExcitation.lean · L53](formal/Unified/FiniteExcitation.lean#L53) |

### [NoImplementer](formal/Unified/NoImplementer.lean)

无穷共振模排除等距交织 · Infinitely many resonant modes exclude an isometric intertwiner

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-coherent-uniform_bound"></a>[`Unified.Coherent.uniform_bound`](formal/Unified/NoImplementer.lean#L13) | [NoImplementer.lean · L13](formal/Unified/NoImplementer.lean#L13) |
| <a id="proof-unified-coherent-tail_frequent"></a>[`Unified.Coherent.tail_frequent`](formal/Unified/NoImplementer.lean#L23) | [NoImplementer.lean · L23](formal/Unified/NoImplementer.lean#L23) |
| <a id="proof-unified-coherent-gauss_diff"></a>[`Unified.Coherent.gauss_diff`](formal/Unified/NoImplementer.lean#L38) | [NoImplementer.lean · L38](formal/Unified/NoImplementer.lean#L38) |
| <a id="proof-unified-coherent-no_intertwiner"></a>[`Unified.Coherent.no_intertwiner`](formal/Unified/NoImplementer.lean#L44) | [NoImplementer.lean · L44](formal/Unified/NoImplementer.lean#L44) |
| <a id="proof-unified-coherent-no_spatial_unitary"></a>[`Unified.Coherent.no_spatial_unitary`](formal/Unified/NoImplementer.lean#L55) | [NoImplementer.lean · L55](formal/Unified/NoImplementer.lean#L55) |

### [ExpandingWeyl](formal/Unified/ExpandingWeyl.lean)

膨胀时空中的读出和幺正实现障碍 · Readouts and an obstruction to unitary implementation in expansion

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-radiation-dilation"></a>[`Unified.Radiation.dilation`](formal/Unified/ExpandingWeyl.lean#L17) | [ExpandingWeyl.lean · L17](formal/Unified/ExpandingWeyl.lean#L17) |
| <a id="proof-unified-radiation-label_law"></a>[`Unified.Radiation.label_law`](formal/Unified/ExpandingWeyl.lean#L35) | [ExpandingWeyl.lean · L35](formal/Unified/ExpandingWeyl.lean#L35) |
| <a id="proof-unified-radiation-label_zero"></a>[`Unified.Radiation.label_zero`](formal/Unified/ExpandingWeyl.lean#L38) | [ExpandingWeyl.lean · L38](formal/Unified/ExpandingWeyl.lean#L38) |
| <a id="proof-unified-radiation-label_ccr"></a>[`Unified.Radiation.label_CCR`](formal/Unified/ExpandingWeyl.lean#L44) | [ExpandingWeyl.lean · L44](formal/Unified/ExpandingWeyl.lean#L44) |
| <a id="proof-unified-radiation-impossible"></a>[`Unified.Radiation.impossible`](formal/Unified/ExpandingWeyl.lean#L54) | [ExpandingWeyl.lean · L54](formal/Unified/ExpandingWeyl.lean#L54) |
| <a id="proof-unified-radiation-expanding"></a>[`Unified.Radiation.expanding`](formal/Unified/ExpandingWeyl.lean#L63) | [ExpandingWeyl.lean · L63](formal/Unified/ExpandingWeyl.lean#L63) |

### [MixedReference](formal/Unified/MixedReference.lean)

混合参照和正方差估计 · Mixture references and a variance bound

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-cosmos-prior_positive"></a>[`Unified.Cosmos.prior_positive`](formal/Unified/MixedReference.lean#L21) | [MixedReference.lean · L21](formal/Unified/MixedReference.lean#L21) |
| <a id="proof-unified-cosmos-variance"></a>[`Unified.Cosmos.variance`](formal/Unified/MixedReference.lean#L48) | [MixedReference.lean · L48](formal/Unified/MixedReference.lean#L48) |
| <a id="proof-unified-cosmos-risk_from_scalars"></a>[`Unified.Cosmos.risk_from_scalars`](formal/Unified/MixedReference.lean#L56) | [MixedReference.lean · L56](formal/Unified/MixedReference.lean#L56) |
| <a id="proof-unified-cosmos-blend_bound"></a>[`Unified.Cosmos.blend_bound`](formal/Unified/MixedReference.lean#L62) | [MixedReference.lean · L62](formal/Unified/MixedReference.lean#L62) |

### [FiniteSignal](formal/Unified/FiniteSignal.lean)

正增益与有限总量 · Positive gain and a finite total

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-cosmos-log_cap"></a>[`Unified.Cosmos.log_cap`](formal/Unified/FiniteSignal.lean#L12) | [FiniteSignal.lean · L12](formal/Unified/FiniteSignal.lean#L12) |
| <a id="proof-unified-cosmos-finite_signal"></a>[`Unified.Cosmos.finite_signal`](formal/Unified/FiniteSignal.lean#L35) | [FiniteSignal.lean · L35](formal/Unified/FiniteSignal.lean#L35) |

### [HalfBit](formal/Unified/HalfBit.lean)

参照稀释与半比特上界 · Reference dilution and the half-bit bound

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-cosmos-self_lower"></a>[`Unified.Cosmos.self_lower`](formal/Unified/HalfBit.lean#L13) | [HalfBit.lean · L13](formal/Unified/HalfBit.lean#L13) |
| <a id="proof-unified-cosmos-dilution"></a>[`Unified.Cosmos.dilution`](formal/Unified/HalfBit.lean#L23) | [HalfBit.lean · L23](formal/Unified/HalfBit.lean#L23) |
| <a id="proof-unified-cosmos-dilute_total"></a>[`Unified.Cosmos.dilute_total`](formal/Unified/HalfBit.lean#L40) | [HalfBit.lean · L40](formal/Unified/HalfBit.lean#L40) |
| <a id="proof-unified-cosmos-half_bit"></a>[`Unified.Cosmos.half_bit`](formal/Unified/HalfBit.lean#L51) | [HalfBit.lean · L51](formal/Unified/HalfBit.lean#L51) |

### [GaussianSignal](formal/Unified/GaussianSignal.lean)

相干探针的反号读数 · Opposite readings of a coherent probe

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-radiation-phase_flip"></a>[`Unified.Radiation.phase_flip`](formal/Unified/GaussianSignal.lean#L16) | [GaussianSignal.lean · L16](formal/Unified/GaussianSignal.lean#L16) |
| <a id="proof-unified-radiation-opposite_value"></a>[`Unified.Radiation.opposite_value`](formal/Unified/GaussianSignal.lean#L26) | [GaussianSignal.lean · L26](formal/Unified/GaussianSignal.lean#L26) |
| <a id="proof-unified-radiation-seen"></a>[`Unified.Radiation.seen`](formal/Unified/GaussianSignal.lean#L37) | [GaussianSignal.lean · L37](formal/Unified/GaussianSignal.lean#L37) |
| <a id="proof-unified-radiation-signal"></a>[`Unified.Radiation.signal`](formal/Unified/GaussianSignal.lean#L45) | [GaussianSignal.lean · L45](formal/Unified/GaussianSignal.lean#L45) |

### [TensorTorus](formal/Unified/TensorTorus.lean)

环面波矢、频率与共振射线 · Torus wave vectors, frequencies and a resonant ray

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-torus-positive_freq"></a>[`Unified.Torus.positive_freq`](formal/Unified/TensorTorus.lean#L17) | [TensorTorus.lean · L17](formal/Unified/TensorTorus.lean#L17) |
| <a id="proof-unified-torus-width_pos"></a>[`Unified.Torus.width_pos`](formal/Unified/TensorTorus.lean#L31) | [TensorTorus.lean · L31](formal/Unified/TensorTorus.lean#L31) |
| <a id="proof-unified-torus-band"></a>[`Unified.Torus.band`](formal/Unified/TensorTorus.lean#L39) | [TensorTorus.lean · L39](formal/Unified/TensorTorus.lean#L39) |
| <a id="proof-unified-torus-demonstration"></a>[`Unified.Torus.demonstration`](formal/Unified/TensorTorus.lean#L66) | [TensorTorus.lean · L66](formal/Unified/TensorTorus.lean#L66) |
| <a id="proof-unified-torus-witness"></a>[`Unified.Torus.witness`](formal/Unified/TensorTorus.lean#L75) | [TensorTorus.lean · L75](formal/Unified/TensorTorus.lean#L75) |

### [RegularWeyl](formal/Unified/RegularWeyl.lean)

Weyl 群的逐方向强连续性 · Strong continuity along Weyl directions

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-coherent-homogeneity"></a>[`Unified.Coherent.homogeneity`](formal/Unified/RegularWeyl.lean#L13) | [RegularWeyl.lean · L13](formal/Unified/RegularWeyl.lean#L13) |
| <a id="proof-unified-coherent-continuous_phase"></a>[`Unified.Coherent.continuous_phase`](formal/Unified/RegularWeyl.lean#L19) | [RegularWeyl.lean · L19](formal/Unified/RegularWeyl.lean#L19) |
| <a id="proof-unified-coherent-bracket_line"></a>[`Unified.Coherent.bracket_line`](formal/Unified/RegularWeyl.lean#L21) | [RegularWeyl.lean · L21](formal/Unified/RegularWeyl.lean#L21) |
| <a id="proof-unified-coherent-ket_line"></a>[`Unified.Coherent.ket_line`](formal/Unified/RegularWeyl.lean#L29) | [RegularWeyl.lean · L29](formal/Unified/RegularWeyl.lean#L29) |
| <a id="proof-unified-coherent-weyl_on_span"></a>[`Unified.Coherent.Weyl_on_span`](formal/Unified/RegularWeyl.lean#L46) | [RegularWeyl.lean · L46](formal/Unified/RegularWeyl.lean#L46) |
| <a id="proof-unified-coherent-strong"></a>[`Unified.Coherent.strong`](formal/Unified/RegularWeyl.lean#L58) | [RegularWeyl.lean · L58](formal/Unified/RegularWeyl.lean#L58) |

### [InfiniteField](formal/Unified/InfiniteField.lean)

无限维数的见证 · A witness of infinite dimension

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-coherent-fluctuation_ne"></a>[`Unified.Coherent.fluctuation_ne`](formal/Unified/InfiniteField.lean#L15) | [InfiniteField.lean · L15](formal/Unified/InfiniteField.lean#L15) |
| <a id="proof-unified-coherent-mode_vac"></a>[`Unified.Coherent.mode_vac`](formal/Unified/InfiniteField.lean#L21) | [InfiniteField.lean · L21](formal/Unified/InfiniteField.lean#L21) |
| <a id="proof-unified-coherent-separated"></a>[`Unified.Coherent.separated`](formal/Unified/InfiniteField.lean#L25) | [InfiniteField.lean · L25](formal/Unified/InfiniteField.lean#L25) |
| <a id="proof-unified-coherent-independent"></a>[`Unified.Coherent.independent`](formal/Unified/InfiniteField.lean#L34) | [InfiniteField.lean · L34](formal/Unified/InfiniteField.lean#L34) |
| <a id="proof-unified-coherent-unbounded_dimension"></a>[`Unified.Coherent.unbounded_dimension`](formal/Unified/InfiniteField.lean#L46) | [InfiniteField.lean · L46](formal/Unified/InfiniteField.lean#L46) |

### [TensorTrace](formal/Unified/TensorTrace.lean)

横向无迹约束的显式右逆与维数 · Right inverse and nullity for transverse traceless constraints

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-polarization-onto"></a>[`Unified.Polarization.onto`](formal/Unified/TensorTrace.lean#L32) | [TensorTrace.lean · L32](formal/Unified/TensorTrace.lean#L32) |
| <a id="proof-unified-polarization-two_modes"></a>[`Unified.Polarization.two_modes`](formal/Unified/TensorTrace.lean#L39) | [TensorTrace.lean · L39](formal/Unified/TensorTrace.lean#L39) |

### [RadiationBackground](formal/Unified/RadiationBackground.lean)

平直辐射背景的约化 Friedmann 方程 · Reduced Friedmann equations for a flat radiation background

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-radiation-background"></a>[`Unified.Radiation.background`](formal/Unified/RadiationBackground.lean#L14) | [RadiationBackground.lean · L14](formal/Unified/RadiationBackground.lean#L14) |

### [PhysicalSector](formal/Unified/PhysicalSector.lean)

量子张量模的正则无限维实例 · Regular infinite-dimensional example for quantized tensor modes

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-torus-two_polarizations"></a>[`Unified.Torus.two_polarizations`](formal/Unified/PhysicalSector.lean#L12) | [PhysicalSector.lean · L12](formal/Unified/PhysicalSector.lean#L12) |
| <a id="proof-unified-torus-regular_infinite"></a>[`Unified.Torus.regular_infinite`](formal/Unified/PhysicalSector.lean#L17) | [PhysicalSector.lean · L17](formal/Unified/PhysicalSector.lean#L17) |

### [FlatEinstein](formal/Unified/FlatEinstein.lean)

平直背景下线性化引力的微分恒等式 · Differential identities of linearized gravity on flat spacetime

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-einstein-sign_sq"></a>[`Unified.Einstein.sign_sq`](formal/Unified/FlatEinstein.lean#L16) | [FlatEinstein.lean · L16](formal/Unified/FlatEinstein.lean#L16) |
| <a id="proof-unified-einstein-symmetric_gauge"></a>[`Unified.Einstein.symmetric_gauge`](formal/Unified/FlatEinstein.lean#L49) | [FlatEinstein.lean · L49](formal/Unified/FlatEinstein.lean#L49) |
| <a id="proof-unified-einstein-symmetric_tensor"></a>[`Unified.Einstein.symmetric_tensor`](formal/Unified/FlatEinstein.lean#L54) | [FlatEinstein.lean · L54](formal/Unified/FlatEinstein.lean#L54) |
| <a id="proof-unified-einstein-contract_metric"></a>[`Unified.Einstein.contract_metric`](formal/Unified/FlatEinstein.lean#L59) | [FlatEinstein.lean · L59](formal/Unified/FlatEinstein.lean#L59) |
| <a id="proof-unified-einstein-subsidiary_wave"></a>[`Unified.Einstein.subsidiary_wave`](formal/Unified/FlatEinstein.lean#L67) | [FlatEinstein.lean · L67](formal/Unified/FlatEinstein.lean#L67) |
| <a id="proof-unified-einstein-derivative_wave"></a>[`Unified.Einstein.derivative_wave`](formal/Unified/FlatEinstein.lean#L79) | [FlatEinstein.lean · L79](formal/Unified/FlatEinstein.lean#L79) |
| <a id="proof-unified-einstein-divergence_wave"></a>[`Unified.Einstein.divergence_wave`](formal/Unified/FlatEinstein.lean#L86) | [FlatEinstein.lean · L86](formal/Unified/FlatEinstein.lean#L86) |
| <a id="proof-unified-einstein-transverse_wave"></a>[`Unified.Einstein.transverse_wave`](formal/Unified/FlatEinstein.lean#L95) | [FlatEinstein.lean · L95](formal/Unified/FlatEinstein.lean#L95) |
| <a id="proof-unified-einstein-linear_bianchi"></a>[`Unified.Einstein.linear_bianchi`](formal/Unified/FlatEinstein.lean#L100) | [FlatEinstein.lean · L100](formal/Unified/FlatEinstein.lean#L100) |
| <a id="proof-unified-einstein-fixed_wave"></a>[`Unified.Einstein.fixed_wave`](formal/Unified/FlatEinstein.lean#L108) | [FlatEinstein.lean · L108](formal/Unified/FlatEinstein.lean#L108) |
| <a id="proof-unified-einstein-box_metric"></a>[`Unified.Einstein.box_metric`](formal/Unified/FlatEinstein.lean#L111) | [FlatEinstein.lean · L111](formal/Unified/FlatEinstein.lean#L111) |
| <a id="proof-unified-einstein-pure_gauge"></a>[`Unified.Einstein.pure_gauge`](formal/Unified/FlatEinstein.lean#L118) | [FlatEinstein.lean · L118](formal/Unified/FlatEinstein.lean#L118) |

### [GravitySystem](formal/Unified/GravitySystem.lean)

规范约束与两侧波动解的接口 · Gauge constraints and two-sided wave data

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-einstein-symmetric_zero"></a>[`Unified.Einstein.symmetric_zero`](formal/Unified/GravitySystem.lean#L33) | [GravitySystem.lean · L33](formal/Unified/GravitySystem.lean#L33) |
| <a id="proof-unified-einstein-symmetric_add"></a>[`Unified.Einstein.symmetric_add`](formal/Unified/GravitySystem.lean#L36) | [GravitySystem.lean · L36](formal/Unified/GravitySystem.lean#L36) |
| <a id="proof-unified-einstein-tensor_zero"></a>[`Unified.Einstein.tensor_zero`](formal/Unified/GravitySystem.lean#L51) | [GravitySystem.lean · L51](formal/Unified/GravitySystem.lean#L51) |
| <a id="proof-unified-einstein-gauge_zero"></a>[`Unified.Einstein.gauge_zero`](formal/Unified/GravitySystem.lean#L58) | [GravitySystem.lean · L58](formal/Unified/GravitySystem.lean#L58) |
| <a id="proof-unified-einstein-constraint_add"></a>[`Unified.Einstein.constraint_add`](formal/Unified/GravitySystem.lean#L65) | [GravitySystem.lean · L65](formal/Unified/GravitySystem.lean#L65) |
| <a id="proof-unified-einstein-from_waves"></a>[`Unified.Einstein.from_waves`](formal/Unified/GravitySystem.lean#L107) | [GravitySystem.lean · L107](formal/Unified/GravitySystem.lean#L107) |
| <a id="proof-unified-einstein-gravity_band"></a>[`Unified.Einstein.gravity_band`](formal/Unified/GravitySystem.lean#L119) | [GravitySystem.lean · L119](formal/Unified/GravitySystem.lean#L119) |

### [QuantumGravity](formal/Unified/QuantumGravity.lean)

线性化引力时带的量子实验守恒 · Quantum experiment conservation on linearized gravity time bands

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-einstein-quantum_gravity"></a>[`Unified.Einstein.quantum_gravity`](formal/Unified/QuantumGravity.lean#L13) | [QuantumGravity.lean · L13](formal/Unified/QuantumGravity.lean#L13) |

### [VariationalEntropy](formal/Unified/VariationalEntropy.lean)

相对熵变分表达式的变量替换 · Change of variables in a variational entropy formula

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-cosmos-cost_substitution"></a>[`Unified.Cosmos.cost_substitution`](formal/Unified/VariationalEntropy.lean#L18) | [VariationalEntropy.lean · L18](formal/Unified/VariationalEntropy.lean#L18) |
| <a id="proof-unified-cosmos-variational_glb"></a>[`Unified.Cosmos.variational_glb`](formal/Unified/VariationalEntropy.lean#L29) | [VariationalEntropy.lean · L29](formal/Unified/VariationalEntropy.lean#L29) |
| <a id="proof-unified-cosmos-variational_identity"></a>[`Unified.Cosmos.variational_identity`](formal/Unified/VariationalEntropy.lean#L49) | [VariationalEntropy.lean · L49](formal/Unified/VariationalEntropy.lean#L49) |

### [PaperCosmos](formal/Unified/PaperCosmos.lean)

定义 8–10 与定理 71–94 · Definitions 8–10 and Theorems 71–94

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-paper-d8"></a>[`Unified.Paper.D8`](formal/Unified/PaperCosmos.lean#L17) | [PaperCosmos.lean · L17](formal/Unified/PaperCosmos.lean#L17) |
| <a id="proof-unified-paper-d9"></a>[`Unified.Paper.D9`](formal/Unified/PaperCosmos.lean#L29) | [PaperCosmos.lean · L29](formal/Unified/PaperCosmos.lean#L29) |
| <a id="proof-unified-paper-d10"></a>[`Unified.Paper.D10`](formal/Unified/PaperCosmos.lean#L34) | [PaperCosmos.lean · L34](formal/Unified/PaperCosmos.lean#L34) |
| <a id="proof-unified-paper-t71"></a>[`Unified.Paper.T71`](formal/Unified/PaperCosmos.lean#L49) | [PaperCosmos.lean · L49](formal/Unified/PaperCosmos.lean#L49) |
| <a id="proof-unified-paper-t72"></a>[`Unified.Paper.T72`](formal/Unified/PaperCosmos.lean#L66) | [PaperCosmos.lean · L66](formal/Unified/PaperCosmos.lean#L66) |
| <a id="proof-unified-paper-t72_transpose"></a>[`Unified.Paper.T72_transpose`](formal/Unified/PaperCosmos.lean#L81) | [PaperCosmos.lean · L81](formal/Unified/PaperCosmos.lean#L81) |
| <a id="proof-unified-paper-t72_noise"></a>[`Unified.Paper.T72_noise`](formal/Unified/PaperCosmos.lean#L93) | [PaperCosmos.lean · L93](formal/Unified/PaperCosmos.lean#L93) |
| <a id="proof-unified-paper-t72_panels"></a>[`Unified.Paper.T72_panels`](formal/Unified/PaperCosmos.lean#L106) | [PaperCosmos.lean · L106](formal/Unified/PaperCosmos.lean#L106) |
| <a id="proof-unified-paper-t73"></a>[`Unified.Paper.T73`](formal/Unified/PaperCosmos.lean#L120) | [PaperCosmos.lean · L120](formal/Unified/PaperCosmos.lean#L120) |
| <a id="proof-unified-paper-t74"></a>[`Unified.Paper.T74`](formal/Unified/PaperCosmos.lean#L134) | [PaperCosmos.lean · L134](formal/Unified/PaperCosmos.lean#L134) |
| <a id="proof-unified-paper-t74_infinite"></a>[`Unified.Paper.T74_infinite`](formal/Unified/PaperCosmos.lean#L147) | [PaperCosmos.lean · L147](formal/Unified/PaperCosmos.lean#L147) |
| <a id="proof-unified-paper-t75"></a>[`Unified.Paper.T75`](formal/Unified/PaperCosmos.lean#L162) | [PaperCosmos.lean · L162](formal/Unified/PaperCosmos.lean#L162) |
| <a id="proof-unified-paper-t76"></a>[`Unified.Paper.T76`](formal/Unified/PaperCosmos.lean#L180) | [PaperCosmos.lean · L180](formal/Unified/PaperCosmos.lean#L180) |
| <a id="proof-unified-paper-t76_infinite"></a>[`Unified.Paper.T76_infinite`](formal/Unified/PaperCosmos.lean#L193) | [PaperCosmos.lean · L193](formal/Unified/PaperCosmos.lean#L193) |
| <a id="proof-unified-paper-t77"></a>[`Unified.Paper.T77`](formal/Unified/PaperCosmos.lean#L208) | [PaperCosmos.lean · L208](formal/Unified/PaperCosmos.lean#L208) |
| <a id="proof-unified-paper-t77_total"></a>[`Unified.Paper.T77_total`](formal/Unified/PaperCosmos.lean#L227) | [PaperCosmos.lean · L227](formal/Unified/PaperCosmos.lean#L227) |
| <a id="proof-unified-paper-t78"></a>[`Unified.Paper.T78`](formal/Unified/PaperCosmos.lean#L243) | [PaperCosmos.lean · L243](formal/Unified/PaperCosmos.lean#L243) |
| <a id="proof-unified-paper-t78_finite"></a>[`Unified.Paper.T78_finite`](formal/Unified/PaperCosmos.lean#L265) | [PaperCosmos.lean · L265](formal/Unified/PaperCosmos.lean#L265) |
| <a id="proof-unified-paper-t79"></a>[`Unified.Paper.T79`](formal/Unified/PaperCosmos.lean#L283) | [PaperCosmos.lean · L283](formal/Unified/PaperCosmos.lean#L283) |
| <a id="proof-unified-paper-t79_variational"></a>[`Unified.Paper.T79_variational`](formal/Unified/PaperCosmos.lean#L296) | [PaperCosmos.lean · L296](formal/Unified/PaperCosmos.lean#L296) |
| <a id="proof-unified-paper-t80"></a>[`Unified.Paper.T80`](formal/Unified/PaperCosmos.lean#L310) | [PaperCosmos.lean · L310](formal/Unified/PaperCosmos.lean#L310) |
| <a id="proof-unified-paper-t80_integral"></a>[`Unified.Paper.T80_integral`](formal/Unified/PaperCosmos.lean#L324) | [PaperCosmos.lean · L324](formal/Unified/PaperCosmos.lean#L324) |
| <a id="proof-unified-paper-t81"></a>[`Unified.Paper.T81`](formal/Unified/PaperCosmos.lean#L341) | [PaperCosmos.lean · L341](formal/Unified/PaperCosmos.lean#L341) |
| <a id="proof-unified-paper-t82"></a>[`Unified.Paper.T82`](formal/Unified/PaperCosmos.lean#L359) | [PaperCosmos.lean · L359](formal/Unified/PaperCosmos.lean#L359) |
| <a id="proof-unified-paper-t83"></a>[`Unified.Paper.T83`](formal/Unified/PaperCosmos.lean#L372) | [PaperCosmos.lean · L372](formal/Unified/PaperCosmos.lean#L372) |
| <a id="proof-unified-paper-t84"></a>[`Unified.Paper.T84`](formal/Unified/PaperCosmos.lean#L387) | [PaperCosmos.lean · L387](formal/Unified/PaperCosmos.lean#L387) |
| <a id="proof-unified-paper-t84_detection"></a>[`Unified.Paper.T84_detection`](formal/Unified/PaperCosmos.lean#L402) | [PaperCosmos.lean · L402](formal/Unified/PaperCosmos.lean#L402) |
| <a id="proof-unified-paper-t85"></a>[`Unified.Paper.T85`](formal/Unified/PaperCosmos.lean#L418) | [PaperCosmos.lean · L418](formal/Unified/PaperCosmos.lean#L418) |
| <a id="proof-unified-paper-t86"></a>[`Unified.Paper.T86`](formal/Unified/PaperCosmos.lean#L441) | [PaperCosmos.lean · L441](formal/Unified/PaperCosmos.lean#L441) |
| <a id="proof-unified-paper-t87"></a>[`Unified.Paper.T87`](formal/Unified/PaperCosmos.lean#L463) | [PaperCosmos.lean · L463](formal/Unified/PaperCosmos.lean#L463) |
| <a id="proof-unified-paper-t88"></a>[`Unified.Paper.T88`](formal/Unified/PaperCosmos.lean#L478) | [PaperCosmos.lean · L478](formal/Unified/PaperCosmos.lean#L478) |
| <a id="proof-unified-paper-t89"></a>[`Unified.Paper.T89`](formal/Unified/PaperCosmos.lean#L499) | [PaperCosmos.lean · L499](formal/Unified/PaperCosmos.lean#L499) |
| <a id="proof-unified-paper-t90"></a>[`Unified.Paper.T90`](formal/Unified/PaperCosmos.lean#L518) | [PaperCosmos.lean · L518](formal/Unified/PaperCosmos.lean#L518) |
| <a id="proof-unified-paper-t91"></a>[`Unified.Paper.T91`](formal/Unified/PaperCosmos.lean#L532) | [PaperCosmos.lean · L532](formal/Unified/PaperCosmos.lean#L532) |
| <a id="proof-unified-paper-t92"></a>[`Unified.Paper.T92`](formal/Unified/PaperCosmos.lean#L543) | [PaperCosmos.lean · L543](formal/Unified/PaperCosmos.lean#L543) |
| <a id="proof-unified-paper-t92_response"></a>[`Unified.Paper.T92_response`](formal/Unified/PaperCosmos.lean#L559) | [PaperCosmos.lean · L559](formal/Unified/PaperCosmos.lean#L559) |
| <a id="proof-unified-paper-t92_field"></a>[`Unified.Paper.T92_field`](formal/Unified/PaperCosmos.lean#L571) | [PaperCosmos.lean · L571](formal/Unified/PaperCosmos.lean#L571) |
| <a id="proof-unified-paper-t93"></a>[`Unified.Paper.T93`](formal/Unified/PaperCosmos.lean#L592) | [PaperCosmos.lean · L592](formal/Unified/PaperCosmos.lean#L592) |
| <a id="proof-unified-paper-t94"></a>[`Unified.Paper.T94`](formal/Unified/PaperCosmos.lean#L604) | [PaperCosmos.lean · L604](formal/Unified/PaperCosmos.lean#L604) |
| <a id="proof-unified-paper-t94_tensor"></a>[`Unified.Paper.T94_tensor`](formal/Unified/PaperCosmos.lean#L626) | [PaperCosmos.lean · L626](formal/Unified/PaperCosmos.lean#L626) |

### [SignalBounds](formal/Unified/SignalBounds.lean)

单探针下界与参照权重上界 · Single-probe lower bound and reference-weight upper bound

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-cosmos-probe_lower"></a>[`Unified.Cosmos.probe_lower`](formal/Unified/SignalBounds.lean#L14) | [SignalBounds.lean · L14](formal/Unified/SignalBounds.lean#L14) |
| <a id="proof-unified-cosmos-reference_upper"></a>[`Unified.Cosmos.reference_upper`](formal/Unified/SignalBounds.lean#L33) | [SignalBounds.lean · L33](formal/Unified/SignalBounds.lean#L33) |

### [SignalIntegral](formal/Unified/SignalIntegral.lean)

解析积分与总量区间 · Analytic integrals bounding the total

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-cosmos-log_upper"></a>[`Unified.Cosmos.log_upper`](formal/Unified/SignalIntegral.lean#L9) | [SignalIntegral.lean · L9](formal/Unified/SignalIntegral.lean#L9) |
| <a id="proof-unified-cosmos-integral_lower"></a>[`Unified.Cosmos.integral_lower`](formal/Unified/SignalIntegral.lean#L30) | [SignalIntegral.lean · L30](formal/Unified/SignalIntegral.lean#L30) |
| <a id="proof-unified-cosmos-between"></a>[`Unified.Cosmos.between`](formal/Unified/SignalIntegral.lean#L45) | [SignalIntegral.lean · L45](formal/Unified/SignalIntegral.lean#L45) |

### [ProbeAmplitude](formal/Unified/ProbeAmplitude.lean)

位移相位和每个切片的定量界 · Displacement phase and quantitative bounds on each slice

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-radiation-signal_size"></a>[`Unified.Radiation.signal_size`](formal/Unified/ProbeAmplitude.lean#L12) | [ProbeAmplitude.lean · L12](formal/Unified/ProbeAmplitude.lean#L12) |
| <a id="proof-unified-radiation-signal_interval"></a>[`Unified.Radiation.signal_interval`](formal/Unified/ProbeAmplitude.lean#L28) | [ProbeAmplitude.lean · L28](formal/Unified/ProbeAmplitude.lean#L28) |

### [Amplification](formal/Unified/Amplification.lean)

平方可和向量族上的对角提升 · Diagonal lifts on square-summable vector families

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-amplify-two_pos"></a>[`Unified.Amplify.two_pos`](formal/Unified/Amplification.lean#L17) | [Amplification.lean · L17](formal/Unified/Amplification.lean#L17) |
| <a id="proof-unified-amplify-dominated"></a>[`Unified.Amplify.dominated`](formal/Unified/Amplification.lean#L19) | [Amplification.lean · L19](formal/Unified/Amplification.lean#L19) |
| <a id="proof-unified-amplify-domination"></a>[`Unified.Amplify.domination`](formal/Unified/Amplification.lean#L26) | [Amplification.lean · L26](formal/Unified/Amplification.lean#L26) |
| <a id="proof-unified-amplify-bound"></a>[`Unified.Amplify.bound`](formal/Unified/Amplification.lean#L35) | [Amplification.lean · L35](formal/Unified/Amplification.lean#L35) |
| <a id="proof-unified-amplify-lift_at"></a>[`Unified.Amplify.lift_at`](formal/Unified/Amplification.lean#L56) | [Amplification.lean · L56](formal/Unified/Amplification.lean#L56) |
| <a id="proof-unified-amplify-adjoint_lift"></a>[`Unified.Amplify.adjoint_lift`](formal/Unified/Amplification.lean#L60) | [Amplification.lean · L60](formal/Unified/Amplification.lean#L60) |

### [OperatorMatrices](formal/Unified/OperatorMatrices.lean)

算符矩阵元和交换关系 · Operator entries and commutation

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-amplify-on_column"></a>[`Unified.Amplify.on_column`](formal/Unified/OperatorMatrices.lean#L23) | [OperatorMatrices.lean · L23](formal/Unified/OperatorMatrices.lean#L23) |
| <a id="proof-unified-amplify-entries"></a>[`Unified.Amplify.entries`](formal/Unified/OperatorMatrices.lean#L37) | [OperatorMatrices.lean · L37](formal/Unified/OperatorMatrices.lean#L37) |
| <a id="proof-unified-amplify-amplify_commutation"></a>[`Unified.Amplify.amplify_commutation`](formal/Unified/OperatorMatrices.lean#L59) | [OperatorMatrices.lean · L59](formal/Unified/OperatorMatrices.lean#L59) |

### [JointOrbit](formal/Unified/JointOrbit.lean)

正交投影与双交换子轨道逼近 · Orthogonal projection and bicommutant orbit approximation

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-amplify-orbit_closed"></a>[`Unified.Amplify.orbit_closed`](formal/Unified/JointOrbit.lean#L21) | [JointOrbit.lean · L21](formal/Unified/JointOrbit.lean#L21) |
| <a id="proof-unified-amplify-generates"></a>[`Unified.Amplify.generates`](formal/Unified/JointOrbit.lean#L24) | [JointOrbit.lean · L24](formal/Unified/JointOrbit.lean#L24) |
| <a id="proof-unified-amplify-stable"></a>[`Unified.Amplify.stable`](formal/Unified/JointOrbit.lean#L28) | [JointOrbit.lean · L28](formal/Unified/JointOrbit.lean#L28) |
| <a id="proof-unified-amplify-complete_cyclic"></a>[`Unified.Amplify.complete_cyclic`](formal/Unified/JointOrbit.lean#L35) | [JointOrbit.lean · L35](formal/Unified/JointOrbit.lean#L35) |
| <a id="proof-unified-amplify-commutes"></a>[`Unified.Amplify.commutes`](formal/Unified/JointOrbit.lean#L41) | [JointOrbit.lean · L41](formal/Unified/JointOrbit.lean#L41) |
| <a id="proof-unified-amplify-joint_approximation"></a>[`Unified.Amplify.joint_approximation`](formal/Unified/JointOrbit.lean#L55) | [JointOrbit.lean · L55](formal/Unified/JointOrbit.lean#L55) |

### [StrongStar](formal/Unified/StrongStar.lean)

同一算符及其伴随的联合稠密性 · Joint density for an operator and its adjoint

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-amplify-mask_bound"></a>[`Unified.Amplify.mask_bound`](formal/Unified/StrongStar.lean#L15) | [StrongStar.lean · L15](formal/Unified/StrongStar.lean#L15) |
| <a id="proof-unified-amplify-choose_at"></a>[`Unified.Amplify.choose_at`](formal/Unified/StrongStar.lean#L28) | [StrongStar.lean · L28](formal/Unified/StrongStar.lean#L28) |
| <a id="proof-unified-amplify-tests_at"></a>[`Unified.Amplify.tests_at`](formal/Unified/StrongStar.lean#L47) | [StrongStar.lean · L47](formal/Unified/StrongStar.lean#L47) |
| <a id="proof-unified-amplify-real_sum"></a>[`Unified.Amplify.real_sum`](formal/Unified/StrongStar.lean#L53) | [StrongStar.lean · L53](formal/Unified/StrongStar.lean#L53) |
| <a id="proof-unified-amplify-pairing"></a>[`Unified.Amplify.pairing`](formal/Unified/StrongStar.lean#L58) | [StrongStar.lean · L58](formal/Unified/StrongStar.lean#L58) |
| <a id="proof-unified-amplify-double_approximation"></a>[`Unified.Amplify.double_approximation`](formal/Unified/StrongStar.lean#L67) | [StrongStar.lean · L67](formal/Unified/StrongStar.lean#L67) |

### [PairedTest](formal/Unified/PairedTest.lean)

合并两个检验向量族 · Combining two test families

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-amplify-unpack_continuous"></a>[`Unified.Amplify.unpack_continuous`](formal/Unified/PairedTest.lean#L34) | [PairedTest.lean · L34](formal/Unified/PairedTest.lean#L34) |
| <a id="proof-unified-amplify-unpack_equal"></a>[`Unified.Amplify.unpack_equal`](formal/Unified/PairedTest.lean#L41) | [PairedTest.lean · L41](formal/Unified/PairedTest.lean#L41) |
| <a id="proof-unified-amplify-simultaneous"></a>[`Unified.Amplify.simultaneous`](formal/Unified/PairedTest.lean#L51) | [PairedTest.lean · L51](formal/Unified/PairedTest.lean#L51) |

### [NormalCosts](formal/Unified/NormalCosts.lean)

双交换子与向量实现的代价恢复 · Bicommutant and recovery of vector-implemented costs

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-amplify-generated_eq"></a>[`Unified.Amplify.generated_eq`](formal/Unified/NormalCosts.lean#L19) | [NormalCosts.lean · L19](formal/Unified/NormalCosts.lean#L19) |
| <a id="proof-unified-amplify-sub_generated"></a>[`Unified.Amplify.sub_generated`](formal/Unified/NormalCosts.lean#L31) | [NormalCosts.lean · L31](formal/Unified/NormalCosts.lean#L31) |
| <a id="proof-unified-amplify-realizes"></a>[`Unified.Amplify.realizes`](formal/Unified/NormalCosts.lean#L40) | [NormalCosts.lean · L40](formal/Unified/NormalCosts.lean#L40) |
| <a id="proof-unified-amplify-normal_recovery"></a>[`Unified.Amplify.normal_recovery`](formal/Unified/NormalCosts.lean#L51) | [NormalCosts.lean · L51](formal/Unified/NormalCosts.lean#L51) |
| <a id="proof-unified-amplify-same_information"></a>[`Unified.Amplify.same_information`](formal/Unified/NormalCosts.lean#L71) | [NormalCosts.lean · L71](formal/Unified/NormalCosts.lean#L71) |

### [NormalVectors](formal/Unified/NormalVectors.lean)

单位向量和混合态的实现 · Implementations for unit vectors and mixtures

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-amplify-square_sum"></a>[`Unified.Amplify.square_sum`](formal/Unified/NormalVectors.lean#L15) | [NormalVectors.lean · L15](formal/Unified/NormalVectors.lean#L15) |
| <a id="proof-unified-amplify-implements_iff"></a>[`Unified.Amplify.implements_iff`](formal/Unified/NormalVectors.lean#L21) | [NormalVectors.lean · L21](formal/Unified/NormalVectors.lean#L21) |
| <a id="proof-unified-amplify-vector_square"></a>[`Unified.Amplify.vector_square`](formal/Unified/NormalVectors.lean#L31) | [NormalVectors.lean · L31](formal/Unified/NormalVectors.lean#L31) |
| <a id="proof-unified-amplify-pure_test"></a>[`Unified.Amplify.pure_test`](formal/Unified/NormalVectors.lean#L38) | [NormalVectors.lean · L38](formal/Unified/NormalVectors.lean#L38) |
| <a id="proof-unified-amplify-mixed_test"></a>[`Unified.Amplify.mixed_test`](formal/Unified/NormalVectors.lean#L44) | [NormalVectors.lean · L44](formal/Unified/NormalVectors.lean#L44) |

### [ClosedField](formal/Unified/ClosedField.lean)

复场代数与最小冯诺依曼代数 · Complex field algebra and the smallest von Neumann algebra

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-amplify-smallest"></a>[`Unified.Amplify.smallest`](formal/Unified/ClosedField.lean#L12) | [ClosedField.lean · L12](formal/Unified/ClosedField.lean#L12) |
| <a id="proof-unified-amplify-von_neumann_field"></a>[`Unified.Amplify.von_neumann_field`](formal/Unified/ClosedField.lean#L43) | [ClosedField.lean · L43](formal/Unified/ClosedField.lean#L43) |

### [ClosedTorus](formal/Unified/ClosedTorus.lean)

辐射环面在闭代数上的守恒 · Conservation for the radiation torus on the closed algebra

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-torus-closed_signal"></a>[`Unified.Torus.closed_signal`](formal/Unified/ClosedTorus.lean#L24) | [ClosedTorus.lean · L24](formal/Unified/ClosedTorus.lean#L24) |

### [PaperClosure](formal/Unified/PaperClosure.lean)

闭包等式及引力模型中的定理 95–96 · Closure equality and gravitational example in Theorems 95–96

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-paper-t95"></a>[`Unified.Paper.T95`](formal/Unified/PaperClosure.lean#L11) | [PaperClosure.lean · L11](formal/Unified/PaperClosure.lean#L11) |
| <a id="proof-unified-paper-t96"></a>[`Unified.Paper.T96`](formal/Unified/PaperClosure.lean#L26) | [PaperClosure.lean · L26](formal/Unified/PaperClosure.lean#L26) |

### [PaperSignal](formal/Unified/PaperSignal.lean)

定理 97 的两个解析界 · The two analytic bounds in Theorem 97

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-paper-t97"></a>[`Unified.Paper.T97`](formal/Unified/PaperSignal.lean#L18) | [PaperSignal.lean · L18](formal/Unified/PaperSignal.lean#L18) |

### [TracePair](formal/Unified/TracePair.lean)

迹反转配对和纯规范抵消 · Trace-reversed pairing and pure gauge cancellation

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-einstein-contraction_sub"></a>[`Unified.Einstein.contraction_sub`](formal/Unified/TracePair.lean#L33) | [TracePair.lean · L33](formal/Unified/TracePair.lean#L33) |
| <a id="proof-unified-einstein-probe_sub"></a>[`Unified.Einstein.probe_sub`](formal/Unified/TracePair.lean#L37) | [TracePair.lean · L37](formal/Unified/TracePair.lean#L37) |
| <a id="proof-unified-einstein-probe_symm"></a>[`Unified.Einstein.probe_symm`](formal/Unified/TracePair.lean#L43) | [TracePair.lean · L43](formal/Unified/TracePair.lean#L43) |
| <a id="proof-unified-einstein-vect_symm"></a>[`Unified.Einstein.vect_symm`](formal/Unified/TracePair.lean#L50) | [TracePair.lean · L50](formal/Unified/TracePair.lean#L50) |
| <a id="proof-unified-einstein-gauge_trace"></a>[`Unified.Einstein.gauge_trace`](formal/Unified/TracePair.lean#L54) | [TracePair.lean · L54](formal/Unified/TracePair.lean#L54) |
| <a id="proof-unified-einstein-contract_trace"></a>[`Unified.Einstein.contract_trace`](formal/Unified/TracePair.lean#L65) | [TracePair.lean · L65](formal/Unified/TracePair.lean#L65) |
| <a id="proof-unified-einstein-probe_gauge"></a>[`Unified.Einstein.probe_gauge`](formal/Unified/TracePair.lean#L75) | [TracePair.lean · L75](formal/Unified/TracePair.lean#L75) |

### [TraceDivergence](formal/Unified/TraceDivergence.lean)

紧支分部积分与物理源约束的充要性 · Integration by parts and equivalence of the physical constraint

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-einstein-divergence_test"></a>[`Unified.Einstein.divergence_test`](formal/Unified/TraceDivergence.lean#L14) | [TraceDivergence.lean · L14](formal/Unified/TraceDivergence.lean#L14) |
| <a id="proof-unified-einstein-vect_divergence"></a>[`Unified.Einstein.vect_divergence`](formal/Unified/TraceDivergence.lean#L18) | [TraceDivergence.lean · L18](formal/Unified/TraceDivergence.lean#L18) |
| <a id="proof-unified-einstein-gauge_adjoint"></a>[`Unified.Einstein.gauge_adjoint`](formal/Unified/TraceDivergence.lean#L27) | [TraceDivergence.lean · L27](formal/Unified/TraceDivergence.lean#L27) |
| <a id="proof-unified-einstein-gauge_dual"></a>[`Unified.Einstein.gauge_dual`](formal/Unified/TraceDivergence.lean#L39) | [TraceDivergence.lean · L39](formal/Unified/TraceDivergence.lean#L39) |
| <a id="proof-unified-einstein-gauge_constraint"></a>[`Unified.Einstein.gauge_constraint`](formal/Unified/TraceDivergence.lean#L51) | [TraceDivergence.lean · L51](formal/Unified/TraceDivergence.lean#L51) |

### [FormalAdjoint](formal/Unified/FormalAdjoint.lean)

线性化 Einstein 算子的形式自伴性 · Formal self-adjointness of the linearized Einstein operator

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-einstein-box_pair"></a>[`Unified.Einstein.box_pair`](formal/Unified/FormalAdjoint.lean#L12) | [FormalAdjoint.lean · L12](formal/Unified/FormalAdjoint.lean#L12) |
| <a id="proof-unified-einstein-box_trace"></a>[`Unified.Einstein.box_trace`](formal/Unified/FormalAdjoint.lean#L18) | [FormalAdjoint.lean · L18](formal/Unified/FormalAdjoint.lean#L18) |
| <a id="proof-unified-einstein-tensor_box_pair"></a>[`Unified.Einstein.tensor_box_pair`](formal/Unified/FormalAdjoint.lean#L25) | [FormalAdjoint.lean · L25](formal/Unified/FormalAdjoint.lean#L25) |
| <a id="proof-unified-einstein-einstein_pair"></a>[`Unified.Einstein.einstein_pair`](formal/Unified/FormalAdjoint.lean#L34) | [FormalAdjoint.lean · L34](formal/Unified/FormalAdjoint.lean#L34) |
| <a id="proof-unified-einstein-on_solutions"></a>[`Unified.Einstein.on_solutions`](formal/Unified/FormalAdjoint.lean#L42) | [FormalAdjoint.lean · L42](formal/Unified/FormalAdjoint.lean#L42) |

### [SolutionGravity](formal/Unified/SolutionGravity.lean)

由解空间上的测试函数导出生成元关系 · Generator relations derived from tests on the solution space

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-einstein-recover_tensor"></a>[`Unified.Einstein.recover_tensor`](formal/Unified/SolutionGravity.lean#L30) | [SolutionGravity.lean · L30](formal/Unified/SolutionGravity.lean#L30) |
| <a id="proof-unified-einstein-label_gauge"></a>[`Unified.Einstein.label_gauge`](formal/Unified/SolutionGravity.lean#L35) | [SolutionGravity.lean · L35](formal/Unified/SolutionGravity.lean#L35) |
| <a id="proof-unified-einstein-realized_constraint"></a>[`Unified.Einstein.realized_constraint`](formal/Unified/SolutionGravity.lean#L42) | [SolutionGravity.lean · L42](formal/Unified/SolutionGravity.lean#L42) |
| <a id="proof-unified-einstein-generate_shell"></a>[`Unified.Einstein.generate_shell`](formal/Unified/SolutionGravity.lean#L52) | [SolutionGravity.lean · L52](formal/Unified/SolutionGravity.lean#L52) |

### [TestExtension](formal/Unified/TestExtension.lean)

紧支测试配对的延拓和延拓无关性 · Extension of compact test pairings and independence of the extension

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-einstein-extend_tests"></a>[`Unified.Einstein.extend_tests`](formal/Unified/TestExtension.lean#L12) | [TestExtension.lean · L12](formal/Unified/TestExtension.lean#L12) |
| <a id="proof-unified-einstein-same_test_probe"></a>[`Unified.Einstein.same_test_probe`](formal/Unified/TestExtension.lean#L36) | [TestExtension.lean · L36](formal/Unified/TestExtension.lean#L36) |

### [PaperSources](formal/Unified/PaperSources.lean)

定理 98 的规范判据和时带守恒 · Gauge test and band conservation in Theorem 98

| 声明 / Declaration | 源文件 / Source |
|---|---|
| <a id="proof-unified-paper-t98_gauge"></a>[`Unified.Paper.T98_gauge`](formal/Unified/PaperSources.lean#L13) | [PaperSources.lean · L13](formal/Unified/PaperSources.lean#L13) |
| <a id="proof-unified-paper-t98"></a>[`Unified.Paper.T98`](formal/Unified/PaperSources.lean#L22) | [PaperSources.lean · L22](formal/Unified/PaperSources.lean#L22) |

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
