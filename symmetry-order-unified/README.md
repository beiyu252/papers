# 称序信息的统一定义与守恒定理

**从二元预测和熵刚性到量子场与引力**

**A Unified Definition and Conservation Law for Symmetry–Order Information**  
From binary prediction and entropy rigidity to fields and gravity

预印本 1.6 · 2027 年 1 月 1 日 · 未经同行评议  
Preprint 1.6 · 1 January 2027 · Not peer reviewed

| 版本 / Edition | PDF · 250 页 / pages | 在线阅读 / Read online | 排版源文件 / Source |
|---|---|---|---|
| 中文 | [中文 PDF](paper.pdf) | [中文全文](paper.md) | [中文 Typst](paper.typ) |
| English | [English PDF](paper.en.pdf) | [Full text](paper.en.md) | [English Typst](paper.en.typ) |

[Lean 4 工程 / Project](verification/formal/) · [按节查证明 / Proof index](verification/PROOFS.md) · [复验 / Verification](verification/) · [内核重放 / Kernel replay](verification/REPLAY.txt) · [110 组依赖 / Proof dependencies](verification/ROUTES.md)

## 宇宙称序守恒的条件 · Conditions for cosmological conservation

[中文推导 §36–45](paper.md#sec-36) · [English §§36–45](paper.en.md#sec-36) · [联合检验 / Joint check](verification/CosmosCheck.lean) · [适用范围](paper.md#sec-45) · [Physical scope](paper.en.md#sec-45)

**可以不预设整体幺正演化。** 有限维中，对全体密度矩阵合法的同一个复线性时间步，只要某组固定的张成制备各自可从该组经这一步任意逼近，就必然保持全部输入态的谱。反向也成立。只要求映射单射不够。定理 72 的二能级噪声将等先验增益从 $1/3$ 降至 $1/15$。

**A global unitary need not be assumed.** For one complex-linear step taking all density matrices to density matrices in finite dimensions, preserving all spectra is equivalent to having a fixed spanning set of preparations whose members can be approximated by one-step images of that set. Injectivity alone fails. The qubit noise in Theorem 72 reduces equal-prior gain from $1/3$ to $1/15$.

在无限维中，选定实际态与参照态，并沿同一解代数比较。每个切片若能同时模拟全部决策的两项误差至任意精度，则各切片的增益曲线与全部积分总量相同。有限维取归一迹参照和相同的受限实验，即回到原来的称、序和总量。对一个指定态对，双向误差模拟允许逐决策选取逼近。

In infinite dimensions specify an actual and a reference state on a common solution algebra. If each slice can match both costs of each decision to arbitrary accuracy, the gain curve and every prior integral agree. The normalized trace and the same restricted experiment recover the original two components and total for matrices. Two-way cost simulation for a given pair allows a separate approximation for each decision.

| 结论 / Result | 数学入口 / Proof | 物理条件 / Physical input |
|---|---|---|
| 可追溯制备与全态守恒 / Preparation histories | [T71–72](paper.md#thm-71) · [Lean](verification/formal/Unified/FiniteCosmos.lean) | 固定合法时间步，张成目标不随深度改变 / Fixed legal step and fixed spanning targets |
| 误差比较、谱表示和有限检测 / Cost comparison, spectrum, finite integral | [T73–83](paper.en.md#thm-73) · [Lean](verification/formal/Unified/PaperCosmos.lean) | 同一输入对、指定决策和先验 / Specified pair, decisions and priors |
| 物质场与线性化引力 / Matter and linearized gravity | [T84–86](paper.md#thm-84) · [Lean](verification/formal/Unified/QuantumGravity.lean) | 规范约束、两侧解和支集控制 / Constraints, one-sided solutions and support |
| 膨胀背景和无限模 / Expanding background | [T87–94](paper.en.md#thm-87) · [Lean](verification/formal/Unified/PhysicalSector.lean) | 正连续尺度因子，约化线性张量方程 / Positive continuous scale and reduced linear tensor dynamics |
| 冯诺依曼代数与定量界 / Closure and bounds | [T95–97](paper.md#thm-95) · [Closure](verification/formal/Unified/PaperClosure.lean) · [Bounds](verification/formal/Unified/PaperSignal.lean) | 两输入在选定表示中的向量实现 / Vector families implementing the two inputs |
| 由配对导出引力场关系 / Deriving the field relation | [T98](paper.md#thm-98) · [Lean](verification/formal/Unified/PaperSources.lean) | 测试分部积分、规范约束与可恢复的张量表示 / Test integration by parts, gauge constraint and recoverable tensor realization |

### 同一模型中的守恒与不可实现性 · Conservation without implementation in one model

在平直辐射三环面取 $a(\tau)=1+\tau$，$0\le\tau\le2\pi$。每个非零波矢有两个横向无迹偏振。原始正则标签的端点变化在指定高斯表示中没有幺正实现。取真空态 $\omega$、第 43.9 节的位移态 $\sigma$ 和参照 $\eta=(3\omega+\sigma)/4$。在每个切片的场代数与生成的冯诺依曼代数上，均有以下界。

On the flat radiation three-torus let $a(\tau)=1+\tau$ for $0\le\tau\le2\pi$. Each nonzero wave vector has two transverse traceless polarizations. No unitary in the specified Gaussian representation implements the endpoint change of the original canonical labels. Use vacuum $\omega$, displaced state $\sigma$ from §43.9 and reference $\eta=(3\omega+\sigma)/4$. Both the field algebra and its generated von Neumann algebra obey, on every slice,

$$
G_\tau(s)=G_0(s),\qquad
\frac{s(1-s)}{4e}\le G_\tau(s)\le\frac{s}{3+s},\qquad 0<s<1.
$$

$$
K_\tau=K_0,\qquad
\frac{1}{8e}\le K_\tau=\int_0^1\frac{G_\tau(s)}s\,ds\le\ln\frac43.
$$

![Prior integrand, analytic lower and upper bounds, and weaker half-bit comparison](figures/bounds.svg)

图中横轴是制备先验，阴影是积分密度允许的范围。总量界约为 0.06634223 至 0.41503750 比特。精确不等式见 [T97](paper.md#thm-97)。  
The horizontal axis is the preparation prior. Shading bounds the integrand. The total lies between approximately 0.06634223 and 0.41503750 bits. See [T97](paper.en.md#thm-97) for the exact inequalities.

**物理边界。** 这是固定表示中的条件定理。完整非线性量子引力、经验宇宙的参照选择、未观测自由度与边界通量仍需独立研究。上述数值只属于指定模型。  
**Physical scope.** These are conditional statements in a fixed representation. Full nonlinear quantum gravity, the physical reference, unobserved degrees of freedom and boundary flux require independent study. The numerical interval pertains only to this model.

## 有限时间已经足够 · A finite interval suffices

[定理 39](paper.md#thm-39) · [Theorem 39](paper.en.md#thm-39) · [Lean 证明 / Proof](verification/formal/Unified/PaperWindow.lean) · [依赖路径 / Dependencies](verification/ROUTES.md#route-15) · [审校 / Review](REVIEW.en.md#audit-t39)

**可以去掉全实轴合法性的假设。** 设 $a<b$，矩阵曲线 $A$ 在 $[a,b]$ 上连续，在内部满足固定的实线性方程 $\dot A=L(A)$。若内部每一时刻是密度矩阵，且冯·诺依曼熵恒定，则存在唯一的全轴解 $B$ 延拓它。对任意 $s\in[a,b]$ 有

$$
B(t)=\exp((t-s)L)A(s),\qquad B(t)\succeq0,\qquad\operatorname{Tr}B(t)=1.
$$

$B$ 的谱连同零值和重数在全轴恒定。对任何正长度的开区间也成立。端点若已给值，只需要连续衔接。全轴上的结论针对这个方程的延拓，任意指定的区间外数据不受约束。

**Global validity follows from local data.** Suppose $A$ is continuous on $[a,b]$, $a<b$, and solves one fixed real-linear equation in the interior. If the interior values are density matrices with constant von Neumann entropy, the unique solution extending them is a state at every real time with constant spectrum, including zeros and multiplicities. An open interval of any positive length suffices. Included endpoints require continuity. The conclusion concerns the solution extension and places no restriction on arbitrary data supplied outside the interval.

**为什么能跨过零点。** [第 21.3 节](paper.md#sec-21-3)的 $\operatorname{diag}(t,1-t)$ 只在 $[0,1]$ 合法。厄米性与迹一可按解析恒等式延拓，正性还需单独证明。由[第 22.1 节](paper.md#sec-22-1)，在聚点 $a$ 附近，可能过零的谱分支会在熵和中产生对数项。其解析系数必须恒为零。沿合法样本，系数是非负项之和，因此每条在聚点消失的分支局部恒为零。将读数和合法性沿实轴传播后才能应用原有的定理 28。

**Why zeros matter.** The path $\operatorname{diag}(t,1-t)$ is valid only on $[0,1]$. Analytic identities propagate Hermiticity and trace one. To recover positivity, [§22.1](paper.en.md#sec-22-1) shows that the logarithmic coefficient from vanishing eigenvalues must be zero. Its summands are nonnegative on valid samples, forcing each vanishing label to be identically zero nearby. After propagating validity and the reading, the proof invokes Theorem 28.

| 已知条件 / Setting | 可得结论 / Conclusion | 证明 / Proof |
|---|---|---|
| 有实聚点的样本 / Samples with a real cluster point | 同一合法熵读数已足够。可从一侧趋于未观测端点。A common valid reading suffices, even on one side of an omitted endpoint. | [T39–41](paper.md#sec-21-1) · [EN](paper.en.md#sec-21-1) |
| 仅有等谱或零漂移条件 / Spectra or block drift | 连续且内部可微时二者等价。With continuity and interior differentiability they are equivalent. | [T42–44](paper.md#sec-23) · [EN](paper.en.md#sec-23) |
| 允许隐藏变量 / Hidden variables | 局部平移张成有限维空间就够。Locally finite translation rank suffices. | [T47–48](paper.md#sec-25) · [EN](paper.en.md#sec-25) |
| 只检验谱 / Spectral data alone | 有内部聚点读数时可用前 $d$ 个幂迹和代数芽判据。At an interior cluster point use the first $d$ trace powers and the algebraic germ criterion. | [T49–50](paper.md#sec-26) · [EN](paper.en.md#sec-26) |
| 有界采样且维数不限 / Bounded times, all dimensions | 普遍判定当且仅当采样集无限。Universal determination is equivalent to infinitude. | [T51–52](paper.md#sec-27) · [EN](paper.en.md#sec-27) |
| 已知生成元，$d\ge2$ / Given generator | 按指定非空开集选点的最小统一保证是 $d^2+1$。The sharp count for selection in prescribed open sets is $d^2+1$. | [T68–70](paper.md#sec-35) · [EN](paper.en.md#sec-35) |
| 未知生成元 / Unknown generator | $m>\max(4d^2,d^4+1-d^2)$ 时几乎每组时刻同时有效。Almost every such tuple works for all generators. | [T55](paper.md#sec-30) · [EN](paper.en.md#sec-30) |
| 矩阵与熵均有误差 / Matrix and entropy errors | 有界时间、维数不限时，两种误差须在同一批样本上达到任意高阶。For bounded times in all dimensions the joint high-order test is exact. | [T61–67](paper.md#sec-32) · [EN](paper.en.md#sec-32) |

例如 $S=\{a+(b-a)/(n+2):n\ge0\}$ 只从右侧趋于 $a$。每个样本满足同一合法熵读数就够。若只给两个端点的同一熵值，即使中间处处合法也不够。

For example $S=\{a+(b-a)/(n+2):n\ge0\}$ approaches $a$ from the right. A common valid entropy reading on this sequence suffices. Equal readings at the two endpoints alone can fail even with validity throughout the interval.

[单侧采样的完整 Lean 例子 / Standalone Lean example](verification/OneSidedCheck.lean#L27) · [运行方法 / How to run](verification/README.md#one-sided)

## 给定生成元的精确采样数 · Sharp counts for a given generator

[定理 68–70](paper.md#sec-35) · [Theorems 68–70](paper.en.md#sec-35) · [Lean](verification/formal/Unified/PaperCritical.lean) · [二维与三维实例 / Lean examples](verification/CriticalCheck.lean#L77) · [运行说明 / Run](verification/README.md#critical-check) · [依赖 / Dependencies](verification/ROUTES.md#route-61) · [审校 / Review](REVIEW.en.md#audit-t70)

**先给定生成元，再选择时刻。** 固定维数 $d\ge 2$ 和区间 $a<b$。给定实线性生成元 $L$ 和 $m$ 个非空开集 $U_j\subseteq(a,b)$，要从每个集合各选一个时刻。所选时刻必须对所有初值和共同读数同时有效。只要样本处均为密度矩阵且熵相同，就要推出唯一全轴延拓合法且等谱。对每个 $L$ 和每组开集都能做到，当且仅当

$$
m\ge d^2+1.
$$

**The generator is given before the times are selected.** Fix $d\ge2$ and $a<b$. For a real-linear generator $L$ and prescribed nonempty open sets $U_j\subseteq(a,b)$, choose one time in each set. One tuple must work for every initial value and common reading. Agreement at valid samples must imply a unique global isospectral extension by states. The displayed count is necessary and sufficient for this guarantee over all $L$ and open sets.

- **上界。** 每个给定生成元的坏时间组为零测集。即使只知道样本处合法，几乎每组时间都有效。  
  **Upper bound.** For each given generator, almost every tuple works with validity only at the samples.
- **下界。** 若 $m\le d^2$，存在一个生成元和一个失效开盒。每组时刻都对应某条在整个闭区间正定、读数非常数的解，初态可随时刻组而变。  
  **Lower bound.** Up to $d^2$ times, one generator defeats an open box of tuples. For each tuple some path is positive definite throughout the window and has nonconstant entropy. Its initial value may depend on the tuple.

| 维数 / Dimension | 给定生成元后选点 / Given generator | 同一组时刻用于所有未知生成元 / One tuple for all unknown generators |
|---|---|---|
| $d=2$ | 5，精确 / sharp | 17，充分 / sufficient |
| $d=3$ | 10，精确 / sharp | 74，充分 / sufficient |

固定某个特殊生成元时所需次数可更少。不能将“几乎每组”改为“任意一组”。一维若整个窗口合法，一次读数足够。若只知道样本合法，一维的最小统一保证为两次。

A particular generator may need fewer samples. Exceptional schedules still exist. In one dimension, a valid window needs only one reading. With validity only at samples the sharp guarantee in one dimension is two.

![Three points on an equal-entropy circle yield four hits of a nonconstant entropy deficit](figures/ellipse.svg)

[图 9 的计算](paper.md#sec-35-13) · [Figure 9](paper.en.md#sec-35-13) · [扰动算例 / Shifted times](verification/critical.py) · [复算 / Recheck](verification/README.md#shifted) · [正定反例 / Full-rank obstruction](verification/formal/Unified/PaperCritical.lean#L17) · [最小数 / Minimum](verification/formal/Unified/PaperCritical.lean#L36) · [一般窗口 / General window](verification/formal/Unified/PaperCritical.lean#L51) · [含零本征值 / Semidefinite states](verification/formal/Unified/PaperCritical.lean#L77)


## 全轴定理与原文的关系 · The global theorem and its source

[按公式展开证明路径 / Follow the Lean references](verification/PROOFS.md#orbit-paths) · [ProofPaths.lean](verification/ProofPaths.lean)  
[原稿第 17 节逐步对照](REVIEW.md#orbit-audit) · [Source §17 comparison](REVIEW.en.md#orbit-audit)  
[第 11.10 节](paper.md#sec-11-10) · [中文推导](paper.md#sec-14) · [English proof](paper.en.md#sec-14) · [中文审校](REVIEW.md) · [English review](REVIEW.en.md) · [1.5 版 / Previous edition](https://github.com/beiyu252/papers/tree/684635f8b47061894afec816da3b0e0613ef7cf5/symmetry-order-unified)

**定理 28。** 设有限维密度矩阵 $A(s)$ 在每个实时间都满足同一实线性方程 $\dot A=L(A)$。记 $E$ 为熵亏损，$G$ 为等先验预测增益，$P_\lambda$ 为整个本征子空间的正交投影。则

$$
E\ \text{constant}\ \Longleftrightarrow
\operatorname{spec} A\ \text{constant}\ \Longleftrightarrow
\operatorname{Tr}(P_\lambda(s)\dot A(s))=0\quad(\forall s\in\mathbb R,\ \lambda\in\operatorname{spec}A(s)).
$$

三者均推出 $G$ 恒定。反方向由本文[定理 18](paper.md#thm-18)的三维周期轨道否定。这里保留全部谱重数和零值。只要求指定轨道是态。无需历史族混合封闭、最大混合态可达或流对其他输入保持正性。

**Theorem 28.** On a density matrix orbit of one fixed real-linear equation defined for all real time, constant entropy deficit, constant spectrum with multiplicities and zero drift on every spectral block are equivalent. Each implies constant equal-prior gain. The reverse fails on the three-dimensional orbit of [Theorem 18](paper.en.md#thm-18). The argument requires no family mixing, access to the maximally mixed state or positivity of the flow on other inputs.

在 [PaperOrbit.lean](verification/formal/Unified/PaperOrbit.lean) 中，`T28` 使用谱块迹的实部。`full_trace_iff` 证明复迹的虚部自动为零。`T28_source` 通过逐时矩匹配恢复原论文的称序和，`T28_compact` 对紧群酉平均直接证明两项量子相对熵之和有限且等于 $E$。

In [PaperOrbit.lean](verification/formal/Unified/PaperOrbit.lean), `T28` uses the real part of the block trace. The lemma `full_trace_iff` justifies using the full complex trace. Pointwise moment matching gives the original sum in `T28_source`. For compact group averages, `T28_compact` identifies the sum of the two quantum relative entropies with the finite deficit $E$.

**定理 35–36。** 只要同一熵值的出现时刻有一个有限聚点，整条轨道就等谱。非等谱轨道的每个熵水平集在任意紧时间区间内只有有限个点。无界的无限次返回本身不够，式（59）的轨道在 $2\pi n$ 回到原态，但在 $\pi/2$ 处的熵亏损不同。

**Theorems 35–36.** A finite accumulation point of one entropy level already forces isospectrality. Otherwise each level meets compact intervals in finite sets. Infinite recurrence alone is insufficient. Orbit (59) returns at $2\pi n$ while its entropy deficit changes at $\pi/2$.

| 证明与适用范围 / Argument and scope | 论文 / Paper | Lean 入口 / Entry points |
|---|---|---|
| 有界轨道、整数共振、约化到圆周 / Bounded orbits, resonance and reduction to circles | [§14](paper.md#sec-14) · [EN](paper.en.md#sec-14) | [Phase reduction](verification/formal/Unified/PhaseReduction.lean) · [Entropy circles](verification/formal/Unified/EntropyCircles.lean) |
| 连续路径的对数提升、返回、穿孔点和无穷远 / Logarithm lifts, returns, punctures and infinity | [§§15–16](paper.md#sec-15) · [EN](paper.en.md#sec-15) | [Lifting](verification/formal/Unified/UniquePathLift.lean) · [Order](verification/formal/Unified/LogOrder.lean) · [Sphere](verification/formal/Unified/SphereExtension.lean) |
| 换用乘积参数与无限绕行 / Product parameter and repeated winding | [§17](paper.md#sec-17) · [EN](paper.en.md#sec-17) | [Loop](verification/formal/Unified/ClosedLoop.lean) · [Orbit](verification/formal/Unified/LoopOrbit.lean) |
| 原时间上的微分代数 / Differential algebra in real time | [§18](paper.md#sec-18) · [EN](paper.en.md#sec-18) | [Directions](verification/formal/Unified/CommutingDirections.lean) · [Norm](verification/formal/Unified/BranchNorm.lean) · [Germs](verification/formal/Unified/GermRigidity.lean) |
| 重根、降秩与水平集 / Collisions, rank loss and level sets | [§19](paper.md#sec-19) · [EN](paper.en.md#sec-19) | [Splitting](verification/formal/Unified/AnalyticSplitting.lean) · [Zeros](verification/formal/Unified/RankEntropy.lean) · [Levels](verification/formal/Unified/OrbitLevelSets.lean) |
| 恒定乘积的全部整数指数与正根唯一性 / All constant monomial exponents and positive tuples | [§20](paper.md#sec-20) · [EN](paper.en.md#sec-20) | [Periods](verification/formal/Unified/PeriodSpace.lean) · [Endpoints](verification/formal/Unified/PositiveReturn.lean) |

第二篇原稿第 17 节的定理 18 对应本文的定理 28。**本文的定理 18** 则检验另一方向。定理 28 的 Lean 证明直接使用解析延拓路线。[依赖审计](verification/formal/Audit.lean)检查这条路线实际用到了零极阶、无穷远点和整数张成等步骤。

Theorem 18 of the second source corresponds to Theorem 28 here. Theorem 18 of this paper addresses the opposite direction. The [dependency audit](verification/formal/Audit.lean) verifies that the proof of Theorem 28 uses the continuation route, including orders at punctures, infinity and integral spanning.

## 最弱条件 · Sharp conditions

[第 11 节](paper.md#sec-11) · [Section 11](paper.en.md#sec-11) · [定理 12–27 / Statements](verification/formal/Unified/PaperExtension.lean) · [中文逐式审校](REVIEW.md) · [English review](REVIEW.en.md) · [1.1 版 / Edition 1.1](https://github.com/beiyu252/papers/tree/ba03670cb50b7c0967bc62c7c6627c18d74f3172/symmetry-order-unified)

**可以同时去掉两项制备假设，但三维起需要其他限制。** 这里的两项假设是历史族对逐时凸混合封闭，以及至少一条历史曾到达最大混合态。对固定维数的完整态，记 $G$ 为等先验预测增益，$E$ 为以比特计的熵亏损。守恒要求每条历史上的读数各自恒定。

- **只用维数。** 每个方向对所有历史族成立的充要条件是 $d\le 2$。三维起，只保留其中一个假设时，两个方向都有满秩、实解析、周期的反例。
- **指定问题的范围。** 对一个固定族、它的每个子族、所有服从端点限制的历史族，分别看[式（45）至（47）](paper.md#sec-11-3)。只允许连续历史时，用[式（88）](paper.md#eq-88)检查等值集的道路连通分支。三维起不存在包含一切安全端点关系的最大安全关系。
- **可操作的替代条件。** [定理 15](paper.md#thm-15) 用谱可比较性或跨历史的有限比较。一个可重复的固定收缩已足够。[定理 16](paper.md#thm-16) 允许只在两个时刻取极限。[三维旋转族](paper.md#sec-11-7) 不凸、从不到达最大混合态，甚至没有统一收缩比例。
- **检验数量。** 先选比例再要求对任意族有效时，同类读数需要且只需 $d-1$ 个不同的正比例。原始读数算一个。先固定非等谱族，每类至多有 $d-2$ 个例外比例。若允许搭配两类读数，以连续历史等谱为目标的最短清单也有 $d-1$ 项。
- **同时守恒。** 连续历史中 $G,E$ 同时守恒必推等谱当且仅当 $d\le 3$。三维可有两种满秩谱具有相同的两个读数，允许跳变即能构成反例。

**Both preparation assumptions can be replaced.** For complete states in fixed dimension, conservation means a constant reading on each history separately. For all families, either direction between equal-prior gain and entropy deficit holds exactly through dimension two. From dimension three, retaining convexity alone or reachability of the maximally mixed state alone admits positive definite analytic counterexamples in each direction.

For [arbitrary paths](paper.en.md#sec-11-3), the answer depends on whether the quantifier ranges over one family, all subfamilies or every family obeying a pair restriction. For [continuous paths](paper.en.md#sec-13-7), check path components of source levels. No greatest safe pair relation then exists from dimension three. Finite chains and [two-time limits](paper.en.md#sec-11-6) give practical sufficient conditions. The rotation in §11.7 meets neither original preparation assumption.

A uniform test requires $d-1$ fixed fractions of one reading. A fixed non-isospectral family has at most $d-2$ passing fractions of each type. The minimum number of labels for detecting isospectrality of continuous paths remains $d-1$ across all allocations. [Joint conservation](paper.en.md#sec-13-3) forces a constant spectrum on continuous histories exactly through dimension three. A jump can already invalidate this conclusion in dimension three.

### 一种容易操作的替代条件 · A single repeatable operation

固定一个 $0<s<1$，只要求对每条允许历史 $\rho$，逐时施加 $D_s$ 后仍是一条允许历史。在 $d\ge 2$ 时，迭代的结果为

$$
D_s X=sX+(1-s)I/d,\qquad D_s^j X=D_{s^j}X,\qquad 0\le j\le d-2.
$$

若任一种读数在全族守恒，则原历史上任意两个时刻在 $1,s,\ldots,s^{d-2}$ 这 $d-1$ 个比例下的该读数逐一相等。[定理 5](paper.md#thm-5)给出等谱，故另一种也守恒。这是[定理 15 的特例](paper.md#sec-11-5)。它只用到一次操作的有限次复用。该条件充分，未必必要。

Fix $0<s<1$ such that applying $D_s$ pointwise to any allowed history gives an allowed history. In dimension $d\ge 2$, conservation throughout the family then gives equality of the same reading at every pair of times for the $d-1$ distinct fractions $1,s,\ldots,s^{d-2}$. [Theorem 5](paper.en.md#thm-5) forces equal spectra, hence the other conservation law. This [special case of Theorem 15](paper.en.md#sec-11-5) is sufficient and need not be necessary.

For a fixed family, a logical equivalence can also hold because both conservation claims fail. The operational criterion above gives the stronger pair of equivalences with isospectrality.  
对一个固定族，两个守恒命题都假也能使逻辑等价成立。上面的操作条件给出更强的结果，使每种守恒分别等价于逐条等谱。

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
- 在固定维数下，等谱保持全部这些总量。若历史族对统计混合封闭且曾达到 $u$，等先验增益和熵亏损在全族守恒可以互推，也都等价于每条历史全程等谱。若仅检查两个态，三维就有双向反例。

## What the paper proves

With the maximally mixed reference and the same invariant scores, the prediction experiment recovers both components in either definition after suitable weighting. A weighted point mass reads the equal-prior prediction gain. A continuous prior weight gives both quantum relative entropies in bits. Their sum is independent of the symmetry group, while the components can change under a unitary rotation.

Exact gains at any $d-1$ distinct interior priors determine spectral equality with multiplicities. So do entropy deficits at $d-1$ distinct positive mixing fractions with the maximally mixed state. A convex family reaching that state converts either scalar conservation law on the entire family into isospectrality of every history. Under the separate hypotheses of Theorem 7, approximation of the minimum overlap gives conservation directly. The paper also treats scales, unital channels and three inputs for a single channel.

![Two pairs of three-dimensional spectra distinguish equal midpoint height from equal integral](figures/separation.svg)

图 2 · 两条增益密度曲线可以等面积而中点不等，也可以中点相同而面积不同。  
Figure 2 · For arbitrary pairs of three-dimensional states, equal integrals need not imply equal midpoint values. The converse also fails. See [§10](paper.en.md#sec-10).

## 阅读导航 · Reading guide

| 问题 / Question | 定理与页码 / Theorem and pages | 主要证明 / Lean |
|---|---|---|
| 定义如何逐项对应 / Componentwise correspondence | 1–3 · 6–12 | [Prediction](verification/formal/Unified/Information.lean#L42) · [Relative entropy](verification/formal/Unified/RelativeEntropy.lean#L122) |
| 有限读数能否判定等谱 / Finite spectral tests | 4–5 · 13–15 | [Priors](verification/formal/Unified/Master.lean#L31) · [Mixtures](verification/formal/Unified/Mixture.lean#L72) · [Reconstruction](verification/formal/Unified/Reconstruction.lean#L70) |
| 守恒何时互推 / Family equivalence | 6 · 16 | [family_total_iff](verification/formal/Unified/Correspondence.lean#L74) |
| 哪些假设推出守恒 / Preparation hypotheses | 7 · 17–19 | [conservation_from_overlap](verification/formal/Unified/MinimumOverlap.lean#L84) |
| 尺度信息怎样换算 / Scale transform | 8–9 · 20–21 | [Scales](verification/formal/Unified/Scales.lean) · [Integral](verification/formal/Unified/ScaleIntegral.lean) |
| 通道与反例 / Channels and separations | 10–11 · 22–24 | [One input](verification/formal/Unified/OneInput.lean#L86) · [Three](verification/formal/Unified/Master.lean#L86) · [Examples](verification/formal/Unified/ExactExamples.lean#L40) |
| 两个方向的维数界 / Threshold for either direction | 12 · 25 | [Dimension](verification/formal/Unified/Threshold.lean) |
| 有限谱判据和最弱关系 / Finite balance and pair restrictions | 13–14 · 26–28 | [Cuts](verification/formal/Unified/Balance.lean) · [Quantifiers](verification/formal/Unified/Sharp.lean) |
| 去掉两项制备假设 / Weaker preparation assumptions | 15–16 · 29–32 | [Chains](verification/formal/Unified/Adaptive.lean) · [Limits](verification/formal/Unified/Approximate.lean) · [Rotation](verification/formal/Unified/StrictExample.lean) |
| 单项假设和线性轨道 / Separate hypotheses and a linear orbit | 17–18 · 33–36 | [Analytic paths](verification/formal/Unified/AnalyticPaths.lean) · [Orbit](verification/formal/Unified/Autonomous.lean) |
| 指定读数与例外集 / Selective variation and exceptions | 19–21 · 37–42 | [Inverse](verification/formal/Unified/Control.lean) · [Optimal size](verification/formal/Unified/Cost.lean) · [Exceptions](verification/formal/Unified/Exceptions.lean) |
| 两谱界与同时守恒 / Two-spectrum bound and joint conservation | 22–24 · 43–48 | [Rigidity](verification/formal/Unified/StrictPolynomial.lean) · [Two spectra](verification/formal/Unified/TwoSpectra.lean) · [Jump](verification/formal/Unified/Joint.lean) |
| 任意清单和连续端点限制 / Arbitrary lists and continuous paths | 25–27 · 49–51 | [Lists](verification/formal/Unified/AnyList.lean) · [Components](verification/formal/Unified/Components.lean) · [Largest relation](verification/formal/Unified/Greatest.lean) |
| 单轨道与对数分支 / Orbit and logarithm branches | 28–33 · 52–92 | [PaperOrbit](verification/formal/Unified/PaperOrbit.lean) |
| 解析分解与熵水平集 / Analytic splitting and entropy levels | 34–36 · 93–103 | [PaperSamples](verification/formal/Unified/PaperSamples.lean) |
| 周期空间与正实端点 / Period spaces and positive endpoints | 37–38 · 104–105 | [PaperPeriods](verification/formal/Unified/PaperPeriods.lean) |
| 有限区间、秩与漂移 / Intervals, rank and drift | 39–44 · 106–119 | [PaperWindow](verification/formal/Unified/PaperWindow.lean) |
| 固定方程与最弱谱条件 / Dynamics and spectral conditions | 45–50 · 120–132 | [PaperDynamics](verification/formal/Unified/PaperDynamics.lean) |
| 采样反例与充分上界 / Sampling and sufficient counts | 51–56 · 133–149 | [PaperSampling](verification/formal/Unified/PaperSampling.lean) · [PaperSlice](verification/formal/Unified/PaperSlice.lean) |
| 采样下界与无界时间 / Lower bounds and unbounded times | 57–60 · 150–154 | [PaperBounds](verification/formal/Unified/PaperBounds.lean) |
| 任意高阶逼近与误差传递 / Contact and transfer of errors | 61–64 · 155–163 | [PaperTolerance](verification/formal/Unified/PaperTolerance.lean) |
| 联合误差与多项式检验 / Joint errors and polynomial tests | 65–67 · 164–166 | [PaperNearby](verification/formal/Unified/PaperNearby.lean) |
| 正定反例与精确采样数 / Full-rank obstruction and sharp count | 68–70 · 167–180 | [PaperCritical](verification/formal/Unified/PaperCritical.lean) |
| 可追溯制备与全态守恒 / Preparation histories | 71–72 · 181–186 | [FiniteCosmos](verification/formal/Unified/FiniteCosmos.lean) · [ClockExamples](verification/formal/Unified/ClockExamples.lean) |
| 星代数与谱表示 / Star algebras and spectral representation | 73–83 · 187–208 | [PaperCosmos](verification/formal/Unified/PaperCosmos.lean) · [SparseRecovery](verification/formal/Unified/SparseRecovery.lean) |
| 经典历史与线性化引力 / Classical histories and linearized gravity | 84–86 · 209–215 | [GreenCut](verification/formal/Unified/GreenCut.lean) · [QuantumGravity](verification/formal/Unified/QuantumGravity.lean) |
| 无穷量子模与不可实现性 / Infinite quantum modes and nonimplementation | 87–94 · 216–231 | [SlabDynamics](verification/formal/Unified/SlabDynamics.lean) · [ExpandingWeyl](verification/formal/Unified/ExpandingWeyl.lean) |
| 闭包和定量界 / Closure and quantitative bounds | 95–97 · 232–239 | [PaperClosure](verification/formal/Unified/PaperClosure.lean) · [PaperSignal](verification/formal/Unified/PaperSignal.lean) |
| 引力方程的配对推导 / Gravitational test pairing | 98 · 243–246 | [PaperSources](verification/formal/Unified/PaperSources.lean) · [FormalAdjoint](verification/formal/Unified/FormalAdjoint.lean) |

[审校清单](verification/review.json)含 854 项，覆盖 10 项定义、98 条定理、484 个编号公式、17 个未编号公式及 245 个附加论证。Lean 4.24.0 重放 497 个模块的 6,143 个不同声明，另核验 2,258 个定理名。两版页码和公式编号一致。见[第 46 节](paper.md#sec-46)和[第 47 节](paper.md#sec-47)。

The 854 entries in the [review map](verification/review.json) cover 10 definitions, 98 theorems, 484 numbered and 17 unnumbered displays, and 245 additional steps. Lean 4.24.0 replays 6,143 distinct declarations in 497 modules and checks 2,258 theorem names. Both versions share pagination and equation numbers. See [§46](paper.en.md#sec-46) and [§47](paper.en.md#sec-47).

第 32–34 节给出确定性误差条件，未对实际有限噪声数据指定统计模型。自然语言与形式命题的对应由内部审校记录说明，尚未经独立同行评议。

Sections 32–34 give deterministic tolerance criteria. A statistical model for noisy finite data is outside their scope. Prose and formal statements have been compared internally. The preprint awaits independent peer review.

## 原稿与复现 · Sources and reproduction

1. [称序守恒、引力质量与空间尺度 / Symmetry–order conservation, gravitational mass and spatial scale](https://github.com/beiyu252/papers/tree/aa3e8eb364126bd4de329bddc9659ed24ab9f5aa/symmetry-order) · v5.5
2. [称序守恒定律 / The Symmetry–Order Conservation Law](https://github.com/beiyu252/papers/tree/aa3e8eb364126bd4de329bddc9659ed24ab9f5aa/symmetry-order-conservation-law) · v1.1

两篇原稿的 52 个 Lean 源文件按固定版本随附，文件名见 [UPSTREAM.txt](verification/UPSTREAM.txt)。[复验说明](verification/README.md) 提供构建、内核重放、绘图和 [SHA-256](SHA256SUMS) 检查命令。另附[可选复矩阵测试](verification/matrices.py)，用条件损失和独立求解的评分核对谱公式。

The project includes 52 unchanged Lean modules from the pinned sources. See the [verification guide](verification/README.md) for the build, replay, figure and checksum commands. The [optional matrix checks](verification/matrices.py) compare the spectral formulas with conditional losses at independently optimized scores. Both editions share [layout.typ](layout.typ).


[数值算例 / Numerical checks](verification/protocols.py) · 谱差、解析反例的端点、指定混合比例、三维线性轨道和乘积恒等式 / Spectral gaps, example endpoints, prescribed fractions, the three-dimensional orbit and the product identity.
