#import "layout.typ": *
#show: frame.with(true, "称序信息的统一定义与守恒定理", "称序信息的统一定义与守恒定理")

#opener(true, [称序信息的统一定义与守恒定理], [二元预测、相对熵与单轨道熵刚性])

#sub[摘要] <sec-front>

固定有限维量子系统的最大混合参照和不变评分空间。沿制备先验改变同一个二元预测实验，可分别得到预测与相对熵定义下的称和序。等先验增益 $G$ 是一个点值，熵亏损 $E$ 是整条曲线的加权积分。

记 $G_t$ 为先验 $t$ 下的最优增益。对含零本征值的态也有

$ log_2 d - S_("vN") \( rho \) = frac(1, ln 2) integral_0^1 frac(G_t \( rho \), t) thin dif t . $

任意历史族上，两种守恒普遍等价的维数界为 $d lt.eq 2$。我们给出固定族和端点约束下的精确判据，并证明有限比较或极限比较可以替代混合封闭与最大混合态可达。预选同类混合比例的最坏代价为 $d - 1$。

若一条完整密度矩阵轨道满足固定实线性方程，熵恒定等价于带重数的谱恒定，进而推出 $G$ 守恒。逆向有三维反例。我们证明对数分支的解析延拓与返回周期判据，另给出微分代数证明。单个熵水平集有有限聚点就已足够，即使聚点处可能降秩。主要定理均用 Lean 4 证明。

#v(1fr)
#block(width:100%, inset:(top:9pt), stroke:(top:0.58pt+rule))[
  #labeltext[关键词] #h(6pt)#text(size:10.4pt,fill:steel)[称序守恒、量子相对熵、二元预测、熵刚性、解析延拓、Lean 4]
]

#pagebreak()

#head("")[目录与记号] <sec-contents>

#tocrow("1", [问题、已有工作与主要结果], <sec-1>, sub: false)
#tocrow("2", [二元预测实验], <sec-2>, sub: false)
#tocrow("3", [从两个优化问题定义称与序], <sec-3>, sub: false)
#tocrow("4", [按先验测度统一两种定义], <sec-4>, sub: false)
#tocrow("5", [有限个先验判定完整谱], <sec-5>, sub: false)
#tocrow("6", [有限次混合熵测量], <sec-6>, sub: false)
#tocrow("7", [从实际准备条件推出统一守恒], <sec-7>, sub: false)
#tocrow("8", [尺度称序和的有限判据], <sec-8>, sub: false)
#tocrow("9", [保单位通道下的单输入判据], <sec-9>, sub: false)
#tocrow("10", [三维中的两个精确反例], <sec-10>, sub: false)
#tocrow("11", [去掉制备假设后，什么仍然成立], <sec-11>, sub: false)
#tocrow("12", [混合比例最少需要几个], <sec-12>, sub: false)
#tocrow("13", [多项式线段上的熵等号条件], <sec-13>, sub: false)
#tocrow("14", [一条完整轨道上的熵刚性], <sec-14>, sub: false)
#tocrow("15", [代数根与对数的解析延拓], <sec-15>, sub: false)
#tocrow("16", [穿孔圆盘与有限次绕行], <sec-16>, sub: false)
#tocrow("17", [以乘积为参数的第二种证明], <sec-17>, sub: false)
#tocrow("18", [原时间上的微分代数证明], <sec-18>, sub: false)
#tocrow("19", [从幂和恢复局部解析标号], <sec-19>, sub: false)
#tocrow("20", [哪些整数乘积恰好恒定], <sec-20>, sub: false)
#tocrow("21", [形式化范围与复验], <sec-21>, sub: false)
#tocrow("22", [讨论与结论], <sec-22>, sub: false)
#tocrow("", [参考文献], <sec-refs>, sub: false)

#sub[记号约定]

物理时间 $s$、先验 $t$ 与保留输入的混合比例 $r$ 相互独立。固定 $d gt.eq 1$，$a = 1 \/ d$，$u = a I$。谱包含重数和零值。第 14--20 节局部重用字母，特别是 $a$ 也用于聚点，$t$ 也用于时间。

$ln$ 是自然对数。冯·诺依曼熵与相对熵 $D_2$ 以比特计，角标指对数底。群上的概率测度为 $mu$，先验上的权重为 $nu$。

#sub[阅读路径]

第 11--13 节比较守恒条件。单轨道问题从第 11.10 节转入第 14--20 节。页底链接直达 Lean 源码，D1--D7、T1--T38 核对定义和定理。

#pagebreak()

#head("1")[问题、已有工作与主要结果] <sec-1>

在一个封闭的量子实验中，可以问测量结果能使预测误差减少多少，也可以问整态距离最大混合态还差多少熵。前者依赖制备协议和损失函数，后者只依赖谱。若要比较两种守恒律，第一步是固定它们共同描述的实验。

#sub[两种出发点]

文献 #basecite("1") 第 23 至 25 节通过受限评分和剩余实验定义称与序，其单态版本以 $u$ 为独立参照。文献 #basecite("2") 第 1 节对紧群平均态 $sigma$ 定义 $D_2 \( sigma parallel u \)$ 和 $D_2 \( rho parallel sigma \)$。本文将前者的评分限制取为同一群作用的不变空间，由此实现逐项对应。文献 #basecite("1") 第 3 节的非线性尺度分解另见第 8 节。

量子平方损失估计可追溯至 Personick #basecite("3")。二元实验中的风险与散度已有系统理论 #basecite("4")。相对熵与卡方散度的积分关系见 #basecite("5")。群平均带来的熵增量正是相对熵不对称度 #basecite("6")。这些结果为下面的换算提供背景。

#sub[从定义到守恒]

第 2--4 节从同一个实验导出两种定义。第 5--10 节研究迫使等谱的测量与制备条件。第 11--13 节区分互推命题的量词，给出精确判据、最少读数和连续历史的维数门槛。

第 11.10 节提出完整线性轨道上的方向问题。第 14--20 节推导 #basecite("2") 第 17 节中的熵刚性，证明解析延拓的各步骤，并把整条轨道等熵的假设削弱到单一水平集存在有限聚点。全文考察固定维数的完整密度矩阵。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Bridge.lean#L58")[first\_paper] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Information.lean#L42")[prediction\_case] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RelativeEntropy.lean#L122")[compact\_relative] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MinimumOverlap.lean#L84")[conservation\_from\_overlap] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperOrbit.lean#L22")[Paper.T28] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSamples.lean#L21")[Paper.T35]]

#pagebreak()

#head("2")[二元预测实验] <sec-2>

设 $rho \, eta$ 为同一 $d$ 维复希尔伯特空间上的密度矩阵，即半正定、迹为一的矩阵。以概率 $t in \( 0 \, 1 \)$ 制备 $rho$，否则制备 $eta$。为使改变先验时的基准损失保持不变，分别给两种制备赋实标签

#numbered("1", [$ z_(+) = sqrt(frac(1 - t, t)) \, #h(1.4em) z_(-) = - sqrt(frac(t, 1 - t)) . $]) <eq-1>

标签均值为零，二阶矩为一。常数猜测 $c$ 的损失是 $1 + c^2$，最小值为一。用自伴矩阵 $Y = sum_j y_j P_j$ 的谱测量结果预测标签。对输入 $X$，条件均方误差为

$ L \( X \, z \; Y \) = sum_j \( z - y_j \)^2 "Tr" \( X P_j \) = "Tr" \[ X \( z I - Y \)^2 \] . $

#sub[定义 1　预测增益]

用基准损失减去加权误差，定义 $J_t \( rho \, eta \; Y \) = 1 - t L \( rho \, z_(+) \; Y \) - \( 1 - t \) L \( eta \, z_(-) \; Y \)$。令 $M_t = t rho + \( 1 - t \) eta$。展开平方并代入两个标签，得到

#numbered("2", [$ J_t \( rho \, eta \; Y \) = 2 sqrt(t \( 1 - t \)) "Tr" \[ \( rho - eta \) Y \] - "Tr" \( M_t Y^2 \) . $]) <eq-2>

总预测增益是式（2）在全部自伴 $Y$ 上的上确界。可选零评分且损失非负，故总量在 $\[ 0 \, 1 \]$ 内，表示消除的基准损失比例。自伴 $A \, B$ 满足 $overline("Tr" \( A B \)) = "Tr" \( B A \) = "Tr" \( A B \)$，与 Lean 采用的实部配对一致。

#sub[共同幺正作用]

同时将 $rho \, eta \, Y$ 作同一幺正共轭，迹的循环性保持式（2），且评分集合映到自身。因而任意两种制备的预测总量在共同幺正作用下保持。单独固定两个态的谱，仍不能确定它们的相对本征基。

以下固定 $eta = u$，简记 $J_t \( rho \, Y \)$，最优值记为 $G_t \( rho \)$。这一选择使所有输入共享同一参照。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Paper.lean#L28")[Paper.D1] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Quadratic.lean#L10")[label\_formulas] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Binary.lean#L14")[standardized] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Quadratic.lean#L26")[constant\_risk] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Quadratic.lean#L47")[risk\_by\_levels] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Quadratic.lean#L38")[hermitian\_pair\_real] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Binary.lean#L53")[pair\_risk] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Binary.lean#L84")[binary\_gain] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Binary.lean#L97")[pair\_conservation]]

#pagebreak()

#head("2.1")[最优读数与谱公式] <sec-2-1>

#claim[#strong[定理 1。] 设 $rho$ 的谱为 $p = \( p_1 \, dots.h \, p_d \)$。对每个内点先验，最优自伴读数存在且唯一，最优增益为]

#numbered("3", [$ G_t \( rho \) = sum_(i = 1)^d frac(t \( 1 - t \) \( p_i - a \)^2, t p_i + \( 1 - t \) a) . $]) <eq-3>

#strong[证明。] 在 $rho$ 的本征基中，设 $m_i = t p_i + \( 1 - t \) a$ 和 $b_i = sqrt(t \( 1 - t \)) \( p_i - a \)$。即使 $p_i = 0$，仍有 $m_i > 0$。自伴性给出 $Y_(i i) in bb(R)$ 与 $\( Y^2 \)_(i i) = sum_j \| Y_(i j) \|^2$，故

$ J_t \( rho \, Y \) = 2 sum_i b_i Y_(i i) - sum_i m_i sum_j \| Y_(i j) \|^2 . $

逐个对角元配方，保留非对角元的全部贡献，得到

#numbered("4", [$ sum_i b_i^2 / m_i - J_t \( rho \, Y \) = sum_i m_i (Y_(i i) - b_i / m_i)^2 + sum_i m_i sum_(j eq.not i) \| Y_(i j) \|^2 . $]) <eq-4>

式（4）右端为零当且仅当 $Y$ 对角且 $Y_(i i) = b_i \/ m_i$。这一评分在每个简并层上为标量，与层内基的选择无关，因而给出式（3）及唯一性。

#sub[等先验特例]

取 $t = 1 \/ 2$，标签还原为 $+ 1 \, - 1$。于是

#numbered("5", [$ G_(1 \/ 2) \( rho \) = 1 / 2 sum_i frac(\( p_i - a \)^2, p_i + a) . $]) <eq-5>

这正是 #basecite("1") 式（37）的归一化，也等于谱与均匀分布之间三角判别散度的一半。整个推导对所有自伴矩阵优化。定义实验时无需指定本征基，实施最优测量则要实现相应的谱评分。

式（3）各项非负。任何内点先验的增益为零，当且仅当 $rho = u$。第 6.1 节将用到这个唯一零点。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Paper.lean#L55")[Paper.T1] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Twirl.lean#L21")[diagonal\_value] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Quadratic.lean#L80")[experiment\_gap] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Quadratic.lean#L131")[unique\_value\_optimum] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Twirl.lean#L94")[value\_witness] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Bridge.lean#L38")[half\_atom] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Bridge.lean#L58")[first\_paper] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Correspondence.lean#L30")[gain\_zero\_iff]]

#pagebreak()

#head("3")[从两个优化问题定义称与序] <sec-3>

令 $U$ 是紧 Hausdorff 群 $K$ 的连续幺正表示，$mu$ 是归一化左 Haar 测度。定义平均态和允许的对称评分

#numbered("6", [$ sigma = integral_K U_g rho U_g^dagger thin dif mu \( g \) \, #h(1.4em) V = { C = C^dagger : med C U_g = U_g C med forall g } . $]) <eq-6>

密度矩阵集合闭且凸，所以此积分仍是态。左不变性使 $U_h sigma U_h^dagger = sigma$。连续的迹配对可以移入积分。对 $C in V$，$C^2$ 也不变，故

$ "Tr" \( rho C^j \) = "Tr" \( sigma C^j \) \, #h(1.4em) j = 1 \, 2 . $

#sub[定义 2　两项实验]

称是受限评分下的最大增益。序通过另一个实验定义，先选择一个不变模板，再让第二步在全部自伴读数中寻找最大的额外收益。第一步使这项剩余收益最小。

#numbered("7", [$ S_t = max_(C in V) J_t \( rho \, C \) \, #h(1.4em) O_t = min_(C in V) max_(Y = Y^dagger) [J_t \( rho \, C + Y \) - J_t \( rho \, C \)] . $]) <eq-7>

#claim[#strong[定理 2。] 两项的极值均可达到，且 $S_t = G_t \( sigma \)$，$O_t = G_t \( rho \) - G_t \( sigma \)$。两项非负，和为 $G_t \( rho \)$。]

#strong[证明。] 对 $C in V$，上面的迹等式给出 $J_t \( rho \, C \) = J_t \( sigma \, C \)$。定理 1 所构造的 $sigma$ 的最优评分是其谱函数，与所有 $U_g$ 交换，故受限最优值恰为 $G_t \( sigma \)$。

固定 $C$ 后，平移 $Y mapsto C + Y$ 在所有自伴读数上是双射。内层最优值为 $G_t \( rho \) - J_t \( rho \, C \)$。对 $C$ 取最小即得序的公式。非负性来自零评分和可行集合的包含关系。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Paper.lean#L38")[Paper.D2] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Paper.lean#L81")[Paper.T2] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Compact.lean#L47")[compact\_average] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Haar.lean#L27")[WeakAverage.invariant] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Haar.lean#L54")[WeakAverage.same\_value] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Haar.lean#L68")[haar\_optimum] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Haar.lean#L82")[haar\_minimax] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Operational.lean#L83")[trial\_parts]]

#pagebreak()

#head("3.1")[总量不变时，两项如何交换] <sec-3-1>

考虑单量子比特和两元群 ${ I \, Z }$，其中 $Z = "diag" \( 1 \, - 1 \)$。均匀平均去掉计算基中的非对角项。让纯态沿一条大圆弧转动，取

$ \| psi_theta chevron.r = cos \( theta \/ 2 \) \| 0 chevron.r + sin \( theta \/ 2 \) \| 1 chevron.r \, #h(1.4em) 0 lt.eq theta lt.eq pi . $

令 $z = cos theta$。原态谱为 $\( 1 \, 0 \)$，平均态谱为 $\( \( 1 + z \) \/ 2 \, \( 1 - z \) \/ 2 \)$。代入式（5）和定理 2，得到

#numbered("8", [$ S_(1 \/ 2) = frac(z^2, 4 - z^2) \, #h(1.4em) O_(1 \/ 2) = 1 / 3 - S_(1 \/ 2) . $]) <eq-8>

若改用比特，第 4 节将证明两项分别为 $1 - h_2 \( \( 1 + z \) \/ 2 \)$ 和 $h_2 \( \( 1 + z \) \/ 2 \)$。这里 $h_2 \( x \) = - x log_2 x - \( 1 - x \) log_2 \( 1 - x \)$，端点取连续延拓。

#fig("figures/exchange.svg", alt:"固定总量下称与序随旋转角的变化")

#cap[图 1　实线为称，虚线为序。左图用基准损失的比例，右图用比特。]

在 $theta = pi \/ 2$ 处，平均态为 $u$，两种度量下信息都集中在序中。两个端点则全部落在称中。固定群后，幺正转动可改变两分量而保持总量。

左图交点满足 $z^2 = 4 \/ 7$，故 $\| z \| < 7 \/ 9$。由对称性和凹性，$h_2 \( \( 1 + z \) \/ 2 \) gt.eq h_2 \( 8 \/ 9 \) = log_2 9 - 8 \/ 3 > 1 \/ 2$，最后一步用 $9^6 > 2^19$。因此右图交点均与左图不同。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Qubit.lean#L181")[rotation\_coordinates] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Qubit.lean#L61")[Qubit.average] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Qubit.lean#L196")[Qubit.rotation\_gain] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Qubit.lean#L215")[rotation\_entropy] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Qubit.lean#L167")[distinct\_crossings]]

#pagebreak()

#head("4")[按先验测度统一两种定义] <sec-4>

固定群作用和归一化 Haar 测度 $mu$。另选实轴上在紧集有限的非负 Borel 测度 $nu$，只用其在 $\( 0 \, 1 \)$ 上的限制。它给各先验读数赋权，无须归一化。端点原子不参与积分。

#sub[定义 3　称序信息对与称序和]

对给定的态和群作用，定义

#numbered("9", [$ cal(I)_nu \( rho \, U \) = (integral_(\( 0 \, 1 \)) S_t / t thin dif nu \( t \) \, quad integral_(\( 0 \, 1 \)) O_t / t thin dif nu \( t \)) . $]) <eq-9>

两分量之和记为 $C_nu$。由定理 2 和下节的可积性，

#numbered("10", [$ C_nu \( rho \, U \) = integral_(\( 0 \, 1 \)) frac(G_t \( rho \), t) thin dif nu \( t \) . $]) <eq-10>

#claim[#strong[定理 3　逐项统一。] 若 $nu = b delta_b$ 且 $0 < b < 1$，则 $cal(I)_nu = \( S_b \, O_b \)$。取 $b = 1 \/ 2$ 即得文献 #basecite("1") 在同一不变评分限制下的单态预测定义。取 $d nu = d t \/ ln 2$ 即得文献 #basecite("2") 的两项相对熵。]

#numbered("11", [$ cal(I)_(d t \/ ln 2) \( rho \, U \) = \( D_2 \( sigma parallel u \) \, D_2 \( rho parallel sigma \) \) . $]) <eq-11>

#strong[证明的第一步。] 点质量的系数 $b$ 抵消分母。在等先验处，式（1）的标签与 #basecite("1") 相同，式（2）逐个读数给出相同目标值。#basecite("1") 的剩余目标等于 $J_t \( rho \, C + Y \) - J_t \( rho \, C \)$。在同一限制下取极值，称与序分别一致。式（11）由以下两节证明。

式（10）不含 $U$。即使两个时刻采用不同的紧群，固定维数、参照和先验测度后，总量仍可直接比较。分量的比较则需说明各自使用的对称限制。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Paper.lean#L49")[Paper.D3] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Paper.lean#L96")[Paper.T3] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Correspondence.lean#L22")[point\_information] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Information.lean#L42")[prediction\_case] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Information.lean#L49")[information\_nonnegative] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Information.lean#L79")[information\_integrable] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Information.lean#L95")[information\_total] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RelativeEntropy.lean#L122")[compact\_relative]]

#pagebreak()

#head("4.1")[积分核与零本征值] <sec-4-1>

#sub[从单个谱值到熵亏损]

取 $x gt.eq 0$ 和 $a = 1 \/ d > 0$。由式（3），在 $0 < t < 1$ 上 $G_t \/ t$ 的每个加项为

#numbered("12", [$ K \( a \, x \, t \) = frac(\( 1 - t \) \( x - a \)^2, a + t \( x - a \)) . $]) <eq-12>

若 $x > 0$，分母在闭区间上为正。把下式右侧的导数通分即可验证

$ K \( a \, x \, t \) = frac(d, d t) [x ln \( a + t \( x - a \) \) - t \( x - a \)] . $

若 $x = 0$，在开区间内约去 $1 - t$ 得 $K = a$，连续延拓到两端仍为 $a$。因此只要约定 $0 ln 0 = 0$，两种情形都满足

#numbered("13", [$ integral_0^1 K \( a \, x \, t \) thin dif t = x ln x - x ln a - \( x - a \) . $]) <eq-13>

有限求和后线性项消失。记 $S_("vN") \( rho \) = - sum_i p_i log_2 p_i$，得到

#numbered("14", [$ E \( rho \) := log_2 d - S_("vN") \( rho \) = frac(1, ln 2) integral_0^1 frac(G_t \( rho \), t) thin dif t . $]) <eq-14>

把各项连续延拓后相加，在 $t = 0$ 和 $1$ 得到的值依次是 $d sum_i p_i^2 - 1$ 和 $\( dim ker rho \) \/ d$。这给出闭区间上的有界函数。对 $sigma$ 同样计算，再按定理 2 取差，式（9）的两个密度也有连续延拓。因 $nu \( \[ 0 \, 1 \] \) < oo$，两项均可积且非负。

#sub[与经典散度公式的关系]

令 $m_i = t p_i + \( 1 - t \) a$，则 $chi^2 \( p parallel m \) = sum_i \( p_i - m_i \)^2 \/ m_i = \( 1 - t \) G_t \/ t$。故式（14）也是相对熵与卡方散度积分关系 #basecite("5") 的特例。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Integral.lean#L87")[density\_eq] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Endpoints.lean#L11")[density\_continuous] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Endpoints.lean#L16")[density\_at\_zero] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Endpoints.lean#L33")[density\_at\_one] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Integral.lean#L55")[integrate\_atom] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Law.lean#L21")[prior\_integral] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Endpoints.lean#L39")[chi\_square\_identity]]

#pagebreak()

#head("4.2")[群平均后的两项相对熵] <sec-4-2>

#sub[支撑包含]

对密度矩阵 $X \, Y$，支撑包含 $"supp" X subset.eq "supp" Y$ 等价于 $ker Y subset.eq ker X$。此时定义 $D_2 \( X parallel Y \) = "Tr" \[ X \( ln X - ln Y \) \] \/ ln 2$，对数在各自支撑上计算，核上延拓为零。否则取 $+ oo$。

因 $sigma$ 与每个 $U_g$ 对易，所有非负整数 $n$ 都满足

#numbered("15", [$ "Tr" \( rho sigma^n \) = "Tr" \( sigma^(n + 1) \) . $]) <eq-15>

对 $sigma$ 的有限个不同谱值作多项式插值，把 $sigma^n$ 换成任意实谱函数 $f \( sigma \)$。取 $f$ 为零谱层的示性函数，令 $P_0$ 为对应的核投影，则

$ 0 = "Tr" \( sigma P_0 \) = "Tr" \( rho P_0 \) = "Tr" \[ \( P_0 sqrt(rho) \)^dagger \( P_0 sqrt(rho) \) \] . $

故 $P_0 sqrt(rho) = 0$。取伴随后左乘 $sqrt(rho)$ 得 $rho P_0 = 0$。由于 $P_0$ 在 $ker sigma$ 上是恒等映射，$ker sigma subset.eq ker rho$。

#sub[完成定理 3 的证明]

在正谱上取 $f \( x \) = ln x$，令 $f \( 0 \) = 0$。同一插值给出 $"Tr" \( rho ln sigma \) = "Tr" \( sigma ln sigma \)$，无需 $rho$ 与 $sigma$ 对易。代入定义并用 $ln u = - \( ln d \) I$ 得

#numbered("16", [$ D_2 \( sigma parallel u \) = E \( sigma \) \, #h(1.4em) D_2 \( rho parallel sigma \) = E \( rho \) - E \( sigma \) . $]) <eq-16>

对两态分别使用式（14）并应用定理 2，即得式（11）。第二项正是群平均引起的熵增 #basecite("6")。预测实验在每个先验先优化不变模板，再计算剩余增益。这个推导并未将参照态改成 $sigma$。

$ D_2 \( sigma parallel u \) = frac(1, ln 2) integral_0^1 S_t / t thin dif t \, #h(1.4em) D_2 \( rho parallel sigma \) = frac(1, ln 2) integral_0^1 O_t / t thin dif t . $

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Haar.lean#L63")[WeakAverage.matching] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/SymmetryOrderLaw/Twirl.lean#L33")[averaging\_identity] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Support.lean#L82")[zero\_block\_sqrt] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Support.lean#L97")[supported\_of\_moments] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RelativeEntropy.lean#L90")[relative\_uniform] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RelativeEntropy.lean#L59")[relative\_twirl] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RelativeEntropy.lean#L122")[compact\_relative]]

#pagebreak()

#head("5")[有限个先验判定完整谱] <sec-5>

#claim[#strong[定理 4　有限先验判据。] 设概率谱 $p \, q$ 长度均为 $d$。任取 $d - 1$ 个互异内点先验。所选先验的增益分别相同，当且仅当两谱连同重数相同，也当且仅当定义 3 中每个测度的总量分别相同。]

#sub[把预测增益写成多项式的对数导数]

置 $z = a \( 1 - t \) \/ t > 0$。先验不同则 $z$ 不同。记 $P \( z \) = product_i \( z + p_i \)$，$Q \( z \) = product_i \( z + q_i \)$。由 $P' \/ P = sum_i 1 \/ \( z + p_i \)$，将 $\( p_i - a \)^2$ 除以 $p_i + z$ 后求和得

#numbered("17", [$ G_t \( p \) = \( 1 - t \) (- 1 - d z + \( z + a \)^2 frac(P' \( z \), P \( z \))) . $]) <eq-17>

若增益相同，令 $H = P - Q$。因 $P \, Q$ 在正轴上均为正，各采样点满足 $H' Q - H Q' = 0$。两多项式首一且次高项系数均为 1，故若 $H eq.not 0$，其次数 $m$ 至多为 $d - 2$。

#sub[正轴零点界]

一般地，若 $H eq.not 0$ 的次数为 $m$，$Q$ 的系数非负且次数大于 $m$，则 $H' Q - H Q'$ 至多有 $m$ 个不同正零点。正轴上 $Q \, Q' > 0$，故 $m = 0$ 时成立。若 $m > 0$，令

#numbered("18", [$ W = Q H' / Q' - H \, #h(1.4em) W' = frac(Q, \( Q' \)^2) \( H'' Q' - H' Q'' \) . $]) <eq-18>

若有 $m + 1$ 个正零点，则 $W$ 也有这些零点。由罗尔定理，$W'$ 至少有 $m$ 个不同正零点，与对 $H' \, Q'$ 的归纳界矛盾。因而 $d - 1$ 点迫使 $P = Q$，取根的多重集即恢复包括零在内的全部谱。

等谱由式（3）、（10）推出所有总量相同。反向取 $t delta_t$ 即可。$d = 1$ 时谱只能是 $\( 1 \)$，无需采样。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Paper.lean#L116")[Paper.T4] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Reconstruction.lean#L13")[gain\_resolvent] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Rolle.lean#L58")[step\_deriv] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Rolle.lean#L72")[wr\_zero\_above] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Polynomial.lean#L94")[enough\_shifts] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Sampling.lean#L55")[finite\_test] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Master.lean#L31")[universal\_iff]]

#pagebreak()

#head("5.1")[三维算例与线性重构] <sec-5-1>

定理 4 给出等谱判据。还可以用它的证明恢复多项式系数。已知维数和迹，写成

$ P \( z \) = z^d + z^(d - 1) + sum_(j = 2)^d e_j z^(d - j) . $

每个最优值经式（17）给出 $R = P' \( z \) \/ P \( z \)$。条件 $P' \( z \) = R P \( z \)$ 对未知系数是线性的。真实概率谱给出一个解 $P$。任意另一解与 $P$ 的差 $H$ 若非零，次数至多为 $d - 2$，且满足全部采样点上的 $H' P - H P' = 0$。由正轴零点界得矛盾。这里未假定另一解也来自概率谱。

#sub[由两个有理读数求三条谱线]

令 $d = 3$，先验依次为 $1 \/ 3 \, 2 \/ 3$。假定记录到 $4 \/ 105 \, 1 \/ 24$ 两个增益。由已知的 $a = 1 \/ 3$ 计算

$ \( z_1 \, R_1 \) = (2 / 3 \, 107 / 35) \, #h(1.4em) \( z_2 \, R_2 \) = (1 / 6 \, 13 / 2) . $

将 $P \( z \) = z^3 + z^2 + e_2 z + e_3$ 代入，得到两条方程，形式为

#numbered("19", [$ \( z R - 1 \) e_2 + R e_3 = 3 z^2 + 2 z - R \( z^3 + z^2 \) . $]) <eq-19>

解得 $e_2 = 11 \/ 36$ 和 $e_3 = 1 \/ 36$。据此分解

$ P \( z \) = (z + 1 / 2) (z + 1 / 3) (z + 1 / 6) . $

因此原态的谱是 $\( 1 \/ 2 \, 1 \/ 3 \, 1 \/ 6 \)$，没有确定态的本征向量。

#sub[精确判定与统计估计]

$d - 1$ 是充分的设置数。每个设置给出的数据是精确最优值。实际实验须另行估计这个最优值。先验彼此接近时线性方程可能病态，重根附近的谱恢复还会放大误差。上述推导不给出误差界或所需的制备次数。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Reconstruction.lean#L59")[polynomial\_fits] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Reconstruction.lean#L70")[unique\_reconstruction] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Reconstruction.lean#L127")[cubic\_data] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Reconstruction.lean#L109")[cubic\_equation\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Reconstruction.lean#L115")[cubic\_solution] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Reconstruction.lean#L137")[cubic\_recovery]]

#pagebreak()

#head("6")[有限次混合熵测量] <sec-6>

将待测态与独立制备的最大混合态按固定比例混合。令 $Delta_i = p_i - a$，并记

#numbered("20", [$ rho_r = r rho + \( 1 - r \) u \, #h(1.4em) m_i \( r \) = a + r Delta_i \, #h(1.4em) B_p \( r \) = E \( rho_r \) . $]) <eq-20>

因 $u$ 为标量矩阵，$m_i \( r \)$ 正是 $rho_r$ 的本征值。制备这个混合态不需要知道 $rho$ 的本征基。

#claim[#strong[定理 5　混合判据。] 任取 $d - 1$ 个不同的 $r in \( 0 \, 1 \]$。两态在这些比例下的熵亏损分别相等，当且仅当原态等谱。把熵亏损换成等先验增益，结论仍成立。]

#strong[证明。] $B_p$ 在 $\[ 0 \, 1 \]$ 上连续。$0 lt.eq r < 1$ 时各 $m_i \( r \) > 0$，故可逐项微分。由 $sum_i Delta_i = 0$ 得 $B_p \( 0 \) = B'_p \( 0 \) = 0$。在 $0 < r < 1$ 上有

$ \( ln 2 \) B'_p \( r \) = sum_i Delta_i \( ln m_i \( r \) + 1 \) . $

#numbered("21", [$ \( ln 2 \) B''_p \( r \) = sum_i frac(Delta_i^2, m_i \( r \)) \, #h(1.4em) G_r \( rho \) = r \( 1 - r \) \( ln 2 \) B''_p \( r \) . $]) <eq-21>

令 $H = B_p - B_q$。将选定的零点排序，再添上 $H \( 0 \) = 0$。由罗尔定理，在相邻零点之间得到 $d - 1$ 个互异内点使 $H' = 0$。添上 $H' \( 0 \) = 0$ 后再用一次，得到 $d - 1$ 个互异内点使 $H'' = 0$。端点 $1$ 只在第一次使用时可能出现，在那里只需连续。式（21）和定理 4 推出等谱。

对预测读数，在 $0 < r lt.eq 1$ 上把式（20）代入式（5）得

#numbered("22", [$ G_(1 \/ 2) \( rho_r \) = frac(r, 2 - r) thin G_(r \/ 2) \( rho \) . $]) <eq-22>

系数严格为正，不同混合比例给出不同内点先验。由定理 4 得到预测增益判据。两套检验的逆向均由置换不变性成立。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Paper.lean#L133")[Paper.T5] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Mixture.lean#L20")[blend\_spectrum] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Dilution.lean#L73")[slope\_entropy] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Dilution.lean#L85")[curvature\_entropy] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Dilution.lean#L97")[gain\_curvature] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Dilution.lean#L12")[rolle\_anchored] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/EntropySamples.lean#L11")[entropy\_samples] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Law.lean#L30")[dilution] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Mixture.lean#L72")[mixed\_tests]]

#pagebreak()

#head("6.1")[两种守恒何时可以互推] <sec-6-1>

设 $Gamma$ 是一族历史，每条历史都是从实轴到密度矩阵的映射。若 $rho \, tau in Gamma$，则要求每个固定 $r in \[ 0 \, 1 \]$ 的逐时混合 $s mapsto r rho \( s \) + \( 1 - r \) tau \( s \)$ 也在 $Gamma$ 中。再设存在 $tau in Gamma$ 和某个时刻 $s_0$ 使 $tau \( s_0 \) = u$。

#claim[#strong[定理 6　全族等价。] 以下四项等价。（一）$G_(1 \/ 2)$ 在每条历史上恒定。（二）$E$ 在每条历史上恒定。（三）每条历史全程等谱。（四）固定第 3 节所述的任意群作用，对每个容许的 $nu$，$C_nu$ 在每条历史上恒定。常数可随历史而异。]

#sub[证明]

由式（10），（三）推出（四）。在（四）中分别选定理 3 的两种权重，即得（一）、（二）。反向令 $T$ 为两标量之一。二者的唯一零点都是 $u$。对增益用式（3）。对熵亏损，非均匀谱在每个内点的增益为正，式（14）的积分严格为正。

若 $T$ 在每条历史上恒定，则 $T \( tau \( s \) \) = T \( tau \( s_0 \) \) = 0$，故 $tau \( s \) = u$ 对所有 $s$ 成立。于是对任意 $rho in Gamma$ 和任意两时刻 $s_1 \, s_2$，混合封闭性与全族守恒给出

#numbered("23", [$ T \( r rho \( s_1 \) + \( 1 - r \) u \) = T \( r rho \( s_2 \) + \( 1 - r \) u \) . $]) <eq-23>

取 $r_j = j \/ d$，$1 lt.eq j lt.eq d - 1$。这些互异内点对两种 $T$ 都适用，定理 5 给出（三）。$d = 1$ 时无需采样。

#sub[量词的作用]

无需可微性。这里全族守恒覆盖了混合历史。第四项要求各测度分别守恒。单个固定测度一般不足，例如零测度的总量恒为零。第 11 节将区分哪些比较是必要的，哪些可以用更弱的制备条件获得。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Paper.lean#L147")[Paper.T6] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Family.lean#L15")[sampling\_grid] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Family.lean#L46")[white\_prediction] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Family.lean#L61")[white\_entropy] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Family.lean#L69")[white\_path] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Family.lean#L88")[convex\_family\_equivalence] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Correspondence.lean#L74")[family\_total\_iff]]

#pagebreak()

#head("7")[从实际准备条件推出统一守恒] <sec-7>

现在从制备与演化条件出发推导守恒，不把任何一个标量恒定作为前提。本节采用文献 #basecite("2") 的最低谱层定理，展开其证明中与统一理论有关的步骤。

#sub[历史和实际态域]

令 $cal(A)$ 是实际可制备的整态集合，$Gamma$ 是全实轴上的可微历史族。每一切片属于 $cal(A)$，每个实际态都是某条历史的零时刻切片。历史族对固定概率的逐时混合封闭。若任意两条历史（可为同一条）在两个时刻经过同一整态，则这两个时刻的瞬时导数相同。

#sub[最低重叠的可逼近性]

要求 $cal(A)$ 含至少一个正定态。对每个满秩且非均匀的 $A in cal(A)$，每个 $epsilon > 0$，都存在 $W in cal(A)$ 满足

#numbered("24", [$ "Tr" \( A W \) lt.eq lambda_("min") \( A \) + epsilon . $]) <eq-24>

对任意态 $W$，左边是本征值的凸组合，故不低于最小值。因此式（24）指定了下确界，允许不取到。等价地，同一个 $W$ 须同时满足每个 $i$ 的上界 $"Tr" \( A W \) lt.eq lambda_i \( A \) + epsilon$。这正是 #basecite("2") 的形式化条件。

#claim[#strong[定理 7　统一守恒定理。] 在上述条件下，每条历史严格等谱。对任意紧 Hausdorff 群的连续幺正表示 $U$、定义 3 中任意固定测度 $nu$ 和任意两时刻，有]

#numbered("25", [$ C_nu \( rho \( s_1 \) \, U \) = C_nu \( rho \( s_2 \) \, U \) . $]) <eq-25>

这是一组充分条件，无须先假定 $u$ 实际可达或动力学幺正。由定理 3，等先验增益和熵亏损同时守恒。证明见第 7.1--7.2 节。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Paper.lean#L159")[Paper.T7] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MinimumOverlap.lean#L26")[nonscalar\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MinimumOverlap.lean#L17")[bottom\_le] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MinimumOverlap.lean#L49")[minimum\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MinimumOverlap.lean#L62")[minimum\_glb] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/SymmetryOrderLaw/FullRank.lean#L69")[law\_from\_full\_rank] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MinimumOverlap.lean#L84")[conservation\_from\_overlap]]

#pagebreak()

#head("7.1")[从混合一致性到最低谱投影] <sec-7-1>

#sub[共同的线性演化]

在厄米矩阵实空间取内积 $chevron.l A \, B chevron.r = "Tr" \( A B \)$。每个实际态的瞬时导数唯一，逐时混合再求导表明此映射保持凸组合。若 $sum_i c_i A_i = 0$ 为实际态间的非平凡实线性关系，取迹得 $sum_i c_i = 0$。将正负系数分开、各自归一，得到同一态的两种凸分解。对应的导数混合必相同，故导数满足原线性关系。

差商的极限仍在实际态的有限维张成空间中。故存在共同实线性算子 $L$ 使 $dot(rho) = L rho$。由解的唯一性，初态 $A$ 的轨道为 $e^(s L) A$。每个实数 $s$ 的流将 $cal(A)$ 映入自身，由连续性也保持其紧凸闭包 $K_0$。

#sub[最低面上的最小范数点]

混入任意小比例的正定实际态，满秩实际态在 $K_0$ 中稠密。故对任意 $B in K_0$ 及任一密度矩阵 $Y$，

#numbered("26", [$ exists W in K_0 \, #h(1.4em) chevron.l B \, W - Y chevron.r lt.eq 0 . $]) <eq-26>

确实，沿满秩逼近序列 $B_n$ 用式（24）与 $lambda_("min") \( B_n \) lt.eq chevron.l B_n \, Y chevron.r$，令误差趋零并取相应 $W_n$ 的收敛子列。均匀态自动满足比较。固定 $A in K_0$，取最低谱投影 $P$ 与 $Y = P \/ "Tr" P$。式（26）给出非空面 $F = { X in K_0 : chevron.l A \, X - Y chevron.r = 0 }$。在面上，高于最低值的谱权重均为零，故 $"Tr" \( P X \) = 1$，即 $chevron.l Y \, X - Y chevron.r = 0$。

在 $F$ 上取范数最小的 $Z$。对 $B = \( 1 - e \) A + e Z$ 用式（26），$0 < e < 1$。因 $chevron.l A \, W_e - Y chevron.r gt.eq 0$，有 $chevron.l Z \, W_e - Y chevron.r lt.eq 0$。令 $e arrow.r 0$，取子列极限 $W in F$。沿线段 $Z W$ 对范数平方取右导数得 $chevron.l Z \, W - Z chevron.r gt.eq 0$。相减得 $parallel Z - Y parallel^2 = chevron.l Z \, Z - Y chevron.r lt.eq 0$，故 $Y = Z in K_0$。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/SymmetryOrderLaw/Mixing.lean#L113")[HistoryData.generator] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/SymmetryOrderLaw/Histories.lean#L56")[HistoryData.flow] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/SymmetryOrderLaw/FullRank.lean#L27")[full\_rank\_dense] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/SymmetryOrderLaw/Approximation.lean#L28")[closure\_trials] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/SymmetryOrderLaw/Minimum.lean#L97")[beats\_of\_dense] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/SymmetryOrderLaw/Minimum.lean#L77")[minimum\_layer] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/SymmetryOrderLaw/Density.lean#L144")[recover\_face]]

#pagebreak()

#head("7.2")[逐层恢复与零漂移] <sec-7-2>

#sub[把任意一层变成最低层]

按本征值递增归纳。若 $b < lambda$ 的各层规范投影态 $P_b \/ "Tr" P_b$ 已在 $K_0$ 内，令

#numbered("27", [$ A' = A + sum_(b < lambda) \( lambda + 1 - b \) P_b . $]) <eq-27>

除以迹即为已知态的凸组合，属于 $K_0$。归一化前，低层的本征值都升为 $lambda + 1$，故目标层成为最低层。第 7.1 节给出 $P_lambda \/ "Tr" P_lambda in K_0$。归纳覆盖所有不同谱值。

#sub[冻结投影，利用双侧极值]

固定时刻 $s_0$，取 $A = rho \( s_0 \)$，冻结投影 $P = P_lambda$。令 $w = "Tr" \( P A \)$。若 $0 < w < 1$，由谱分解可写 $A = w Y + \( 1 - w \) Z$，其中 $Y = P \/ "Tr" P$，$Z$ 是其余层的归一化混合。两态都在 $K_0$ 中。

函数 $"Tr" \( P e^(s L) Y \)$ 和 $"Tr" \( P e^(s L) Z \)$ 的值在 $\[ 0 \, 1 \]$ 内，在 $s = 0$ 分别取到 1 和 0。故两导数皆为零。由 $L$ 的线性推出式（28）。若 $w = 0$ 或 $1$，对原历史直接用极值条件即可。

#numbered("28", [$ "Tr" \( P_lambda \( s_0 \) dot(rho) \( s_0 \) \) = 0 quad forall s_0 in bb(R) \, med forall lambda in "spec" rho \( s_0 \) . $]) <eq-28>

#sub[幂迹与重数]

对每个正整数 $k$，乘积求导与迹的循环性给出（取 $lambda^0 = 1$）

#numbered("29", [$ frac(d, d s) "Tr" \( rho^k \) = k sum_lambda lambda^(k - 1) "Tr" \( P_lambda dot(rho) \) . $]) <eq-29>

各幂迹恒定，零次幂的迹为 $d$。在两时刻谱的并集上插值各谱值的示性函数并取迹，得到相同重数。反向，等谱使式（29）为零。因 $k - 1$ 遍历所有非负整数，在每个时刻插值即可分离各项而得式（28）。式（10）完成定理 7 的证明。对任一可微态历史，式（28）也等价于所有容许测度的总量守恒，逆向用定理 4。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/SymmetryOrderLaw/Lowest.lean#L41")[raised\_ray] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/SymmetryOrderLaw/Lowest.lean#L142")[all\_layers] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/SymmetryOrderLaw/Recovery.lean#L106")[pairs\_from\_minimum] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/SymmetryOrderLaw/Branches.lean#L41")[branch\_rate\_zero] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MinimumOverlap.lean#L76")[block\_power\_rate] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/SymmetryOrderLaw/Equivalence.lean#L91")[drift\_iff\_spectrum] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Correspondence.lean#L98")[drift\_iff\_every\_total]]

#pagebreak()

#head("8")[尺度称序和的有限判据] <sec-8>

文献 #basecite("1") 的式（2）还引入以非负尺度 $c$ 标记的另一种称序和。对概率谱 $p$，记

#numbered("30", [$ F_c \( p \) = sum_(i = 1)^d frac(p_i^2, 1 + c p_i^2) \, #h(1.4em) F_0 \( p \) = "Tr" \( rho^2 \) . $]) <eq-30>

由定理 7，满足实际准备条件时，任一固定尺度的总量都守恒。下面给出一个反向的有限判据。

#claim[#strong[定理 8　尺度判据。] 任意固定 $d - 1$ 个互异正尺度。两态等谱，当且仅当纯度相同且所选尺度上的 $F_c$ 分别相同。该检验与定理 4 的有限先验检验等价。]

#strong[证明。] 设 $P_2 \( z \) = product_i \( z + p_i^2 \)$，对 $q$ 类似定义 $Q_2$。相同纯度意味着两多项式的次高项系数相同。对正尺度，直接通分得到

#numbered("31", [$ frac(1, p_i^2 + c^(- 1)) = c - c^2 frac(p_i^2, 1 + c p_i^2) . $]) <eq-31>

对 $i$ 求和可知 $P'_2 \( 1 \/ c \) \/ P_2 \( 1 \/ c \) = d c - c^2 F_c \( p \)$。于是 $d - 1$ 个不同正平移处的对数导数分别相同。两多项式首一，次高项系数相同。若 $P_2 - Q_2$ 非零，其次数至多为 $d - 2$。$Q_2$ 系数非负，由式（18）得 $P_2 = Q_2$。平方谱相同，非负性允许逐个取平方根。逆向由式（30）直接成立。

#sub[各检验需要的数据]

先验检验改变制备概率和标签。混合检验固定评分规则，改变输入态。尺度检验改变非线性谱函数，同时单独测量纯度。等谱是这些精确检验的共同结论。不同读数的单位、归一化和实验成本仍可不同。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Paper.lean#L179")[Paper.T8] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Endpoints.lean#L51")[purity\_zero\_scale] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Scales.lean#L9")[scale\_resolvent] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Polynomial.lean#L94")[enough\_shifts] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Scales.lean#L21")[scale\_test] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Scales.lean#L62")[scales\_iff\_priors]]

#pagebreak()

#head("8.1")[从完整尺度曲线恢复熵亏损] <sec-8-1>

令 $F_c \( u \) = d a^2 \/ \( 1 + c a^2 \)$。从 #basecite("1") 的尺度总量也可恢复 #basecite("2") 的熵亏损。

#claim[#strong[定理 9　尺度积分。] 对任意概率谱，下式绝对收敛，且与式（14）给出相同总量。]

#numbered("32", [$ E \( rho \) = - frac(1, 2 pi ln 2) integral_0^oo frac(ln c, sqrt(c)) \[ F_c \( rho \) - F_c \( u \) \] thin dif c . $]) <eq-32>

#strong[证明。] 先令 $L \( y \) = ln y \/ \( 1 + y^2 \)$。在 $\( 0 \, 1 \]$ 上，$\| L \( y \) \| lt.eq \| ln y \|$ 可积。对尾端换元 $y = 1 \/ z$，得 $L \( 1 \/ z \) \/ z^2 = - L \( z \)$。故正轴上的积分绝对收敛且恰为零。另有 $integral_0^oo \( 1 + y^2 \)^(- 1) thin dif y = pi \/ 2$。

对 $x > 0$ 令 $y = v x$，则

#numbered("33", [$ integral_0^oo frac(x^2 ln v, 1 + v^2 x^2) thin dif v = x integral_0^oo frac(ln y - ln x, 1 + y^2) thin dif y = - pi / 2 x ln x . $]) <eq-33>

当 $x = 0$ 时，两边均为零。对谱值求和并减去均匀谱的相应结果，得到

$ integral_0^oo ln v thin \[ F_(v^2) \( rho \) - F_(v^2) \( u \) \] thin dif v = - pi / 2 \( ln 2 \) E \( rho \) . $

现在令 $c = v^2$，则 $\( ln c \) thin dif c \/ sqrt(c) = 4 ln v thin dif v$，正好得到式（32）。

#sub[为何这里仅统一总量]

权重在 $c = 1$ 变号。#basecite("1") 的尺度称分量为 $parallel P Y_c \( rho \) parallel_2^2$，$P$ 表示群平均，$Y_c \( rho \) = rho \( I + c rho^2 \)^(- 1 \/ 2)$。下标 2 表示希尔伯特--施密特范数。取第 3.1 节 $theta = pi \/ 2$ 的纯态，则 $P rho = u$。取 $c = 1$，有 $Y_1 = rho \/ sqrt(2)$，故该分量为 $"Tr" \( u^2 \) \/ 2 = 1 \/ 4$，而 $F_1 \( u \) = 2 \/ 5$。因此不能用平均态的尺度总量代替它。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Paper.lean#L197")[Paper.T9] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Endpoints.lean#L57")[uniform\_scale] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ScaleIntegral.lean#L46")[logMoment\_zero] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ScaleIntegral.lean#L55")[scale\_atom\_integral] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ScaleIntegral.lean#L96")[scale\_entropy] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ScaleIntegral.lean#L118")[scale\_transform] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ScaleSplit.lean#L89")[scale\_counterexample]]

#pagebreak()

#head("9")[保单位通道下的单输入判据] <sec-9>

对每个时刻都掌握全部混合实验，是从单标量守恒推出等谱的一条途径。若已知两个时刻由同维保单位量子通道联系，则只需比较这两个时刻的一项读数。

#claim[#strong[定理 10　单输入判据。] 设 $Phi$ 完全正、保迹且 $Phi \( I \) = I$。令 $p \, q$ 为 $rho \, Phi \( rho \)$ 的谱。固定任意 $0 < t < 1$，则]

#numbered("34", [$ G_t \( q \) = G_t \( p \) med arrow.l.r.double med E \( q \) = E \( p \) med arrow.l.r.double med q tilde.op p . $]) <eq-34>

这里 $q tilde.op p$ 表示两个向量只相差一个置换。

#strong[证明。] 取输入和输出本征基 $v_j \, w_i$ 与 Kraus 算子 $K_alpha$ #basecite("9")。令 $T_(i j) = sum_alpha \| chevron.l w_i \, K_alpha v_j chevron.r \|^2$。由保迹和保单位，$T$ 的各列、各行之和均为 1，且 $q = T p$。这就是双随机混合 #basecite("7")。

记 $m \( x \) = t x + \( 1 - t \) a$，$g \( x \) = t \( 1 - t \) \( x - a \)^2 \/ m \( x \)$。对 $x \, y gt.eq 0$，直接微分得 $g' \( y \) = \( 1 - t \) \( 1 - a^2 \/ m \( y \)^2 \)$，并有精确余项

#numbered("35", [$ g \( x \) - g \( y \) - g' \( y \) \( x - y \) = frac(t \( 1 - t \) a^2 \( x - y \)^2, m \( x \) m \( y \)^2) . $]) <eq-35>

令 $x = p_j \, y = q_i$，乘 $T_(i j)$ 求和。线性项因 $q = T p$ 按行抵消。余项非负，故 $G_t \( p \) gt.eq G_t \( q \)$，取等当且仅当 $T_(i j) > 0$ 蕴含 $p_j = q_i$。此时，固定任意实数 $b$，从 $p_j = b$ 的列流出的权重恰为 $q_i = b$ 的行接收的权重。每行每列的和为 1，故两边的重数相等。

若不等谱，每个内点先验都严格下降，式（14）推出熵亏损严格下降。等谱则两者均不变。仅知某一输入等谱不能认定通道幺正，例如完全去相干通道保持所有对角态。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Paper.lean#L208")[Paper.T10] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/SymmetryOrder/Quantum/Choi.lean#L63")[representation] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/SymmetryOrder/Core.lean#L656")[transition\_doubly] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/OneInput.lean#L11")[atom\_hasDerivAt] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Strict.lean#L20")[remainder] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/OneInput.lean#L26")[transfer\_remainder] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/OneInput.lean#L50")[transition\_equality] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/OneInput.lean#L86")[unital\_spectrum]]

#pagebreak()

#head("9.1")[同一通道的三态判据] <sec-9-1>

现在只要求同维通道 $Phi$ 完全正且保迹。按 #basecite("1") 的式（5），在固定基中选取三个输入，其中 $p$ 为各项互异的概率向量。$d = 1$ 时三者重合。

#numbered("36", [$ u \, #h(1.4em) D = "diag" \( p \) \, #h(1.4em) \| + chevron.r chevron.l + \| \, quad \| + chevron.r = d^(- 1 \/ 2) sum_j \| j chevron.r . $]) <eq-36>

这组输入与量子门表征中利用非简并态和相干态的思路相关 #basecite("8")。此处观测的是通道前后各态的标量，不指定目标幺正矩阵。

#claim[#strong[定理 11　三态判据。] 固定 $0 lt.eq c lt.eq 4 \/ 3$。下列三个测试中，任一个在三个输入态上分别成立，都等价于存在同一个幺正矩阵 $V$，使所有 $X$ 满足 $Phi \( X \) = V X V^dagger$。三个测试分别是保持 $E$、保持 $G_(1 \/ 2)$ 和保持 $F_c$。]

#strong[证明。] 保持 $E$ 或 $G_(1 \/ 2)$ 时，由唯一零点知 $Phi \( u \) = u$，故通道保单位。定理 10 推出另两态等谱。将 $D$ 的输入和输出谱按相同顺序排列。由式（35）加权求和后的增益取等条件，$T_(i j) > 0$ 只能发生在 $p_i = p_j$ 时。互异性与行和条件给出 $T = I$。

将输出基转回输入基。每个非对角元的模平方之和为零，故每个 Kraus 算子都对角。又因叠加态的输出为向量 $K_alpha \| + chevron.r$ 的外积之和且总秩为一，所有 $K_alpha \| + chevron.r$ 共线。$\| + chevron.r$ 各分量非零，故 $K_alpha = b_alpha H$。保迹给出 $\( sum_alpha \| b_alpha \|^2 \) H^dagger H = I$，归一化并恢复输出基即得幺正共轭。

尺度测试的充分性由 #basecite("1") 在同一区间的三态定理给出。逆向由幺正共轭保持全部谱函数得到。三个输入必须经过同一通道。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Paper.lean#L224")[Paper.T11] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Channels.lean#L82")[entropy\_white] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Probes.lean#L30")[entropy\_criterion] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/SymmetryOrder/Prediction/ThreeStates.lean#L28")[criterion] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/SymmetryOrder/Quantum/Exact.lean#L109")[three\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Master.lean#L86")[three\_tests]]

#pagebreak()

#head("10")[三维中的两个精确反例] <sec-10>

#sub[反例 1　熵亏损相同，预测增益不同]

取对角态，谱为 $p = \( 1 \/ 6 \, 1 \/ 6 \, 2 \/ 3 \)$ 与 $q = \( 1 \/ 18 \, 4 \/ 9 \, 1 \/ 2 \)$。通分为 18 后，分子分别为 $\( 3 \, 3 \, 12 \)$ 和 $\( 1 \, 8 \, 9 \)$。由 $3^6 dot.op 12^12 = 8^8 dot.op 9^9$，两熵相等。展开 $p$ 的熵得 $log_2 3 - 1 \/ 3$ 比特，故

#numbered("37", [$ E \( p \) = E \( q \) = 1 / 3 \, #h(1.4em) G_(1 \/ 2) \( p \) = 1 / 9 \, #h(1.4em) G_(1 \/ 2) \( q \) = 13 / 105 . $]) <eq-37>

#sub[反例 2　预测增益相同，熵亏损不同]

取 $x = \( 1 \/ 9 \, 1 \/ 9 \, 7 \/ 9 \)$ 与 $y = \( 0 \, 1 \/ 2 \, 1 \/ 2 \)$。两者以自然对数计的熵为 $ln 9 - \( 7 \/ 9 \) ln 7$ 和 $ln 2$。由于 $9^9 < 2^9 dot.op 7^7$，有

#numbered("38", [$ G_(1 \/ 2) \( x \) = G_(1 \/ 2) \( y \) = 1 / 5 \, #h(1.4em) E \( y \) < E \( x \) . $]) <eq-38>

#fig("figures/separation.svg", alt:"两组反例的增益密度曲线")

#cap[图 2　纵轴为 $G_t \/ t$。左图面积相等、中点值不同，右图中点值相等、面积不同。端点取连续延拓，谱 $y$ 在 $t = 1$ 处给出 $1 \/ 3$。]

这两组反例只比较两个态，不能用来反驳定理 6 的全族等价命题。二维时，定理 4 和定理 5 各只需一个设置，在后者取 $r = 1$ 即可。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ExactExamples.lean#L26")[Examples.integer\_checks] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ExactExamples.lean#L11")[Examples.common\_third] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Examples.lean#L23")[Examples.same\_bits\_different\_gain] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Examples.lean#L48")[Examples.same\_gain\_different\_bits] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ExactExamples.lean#L40")[Examples.matrix\_separations]]

#pagebreak()

#head("11")[去掉制备假设后，什么仍然成立] <sec-11>

以下各节只假设历史 $rho : bb(R) arrow.r cal(D)_d$ 取值于固定维数的密度矩阵。记 $G = G_(1 \/ 2)$，$E = log_2 d - S_("vN")$。写 $X tilde.op Y$ 表示等谱，$I \( Gamma \)$ 表示每条历史各自等谱。为避免混淆，记

#numbered("39", [$ K_F \( Gamma \) arrow.l.r.double forall rho in Gamma med forall s \, t \, quad F \( rho \( s \) \) = F \( rho \( t \) \) . $]) <eq-39>

#claim[#strong[定理 12　无条件互推的维数界。] 任取一个方向 $F arrow.r H$，其中 $\( F \, H \) = \( G \, E \)$ 或 $\( E \, G \)$。对所有 $Gamma$ 成立 $K_F \( Gamma \) arrow.r.double K_H \( Gamma \)$ 的充要条件是 $d lt.eq 2$。此时两者均等价于 $I \( Gamma \)$。]

#strong[证明。] $d = 1$ 只有一个态。$d = 2$ 在定理 5 中只需 $r = 1$。三维时可在式（37）或（38）的两个态之间跳变。第 11.8--11.9 节在所有 $d gt.eq 3$ 中给出满秩解析反例，因而也排除了只加光滑性的补救。

#sub[互推与等谱的差别]

任意维数下，$I \( Gamma \)$ 始终等价于对每个容许的 $nu$ 都有 $K_(C_nu) \( Gamma \)$。对每一对时刻应用定理 4 即可。相反，逻辑等价 $K_G arrow.l.r.double K_E$ 允许两者都假。即使两者都真，也未必等谱，见定理 24。

因此，“最弱”须说明保证的对象。对固定历史族、其每个子族、以及服从某种端点限制的所有历史族，答案不同。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L24")[Paper.T12] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Threshold.lean#L134")[dimension\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Threshold.lean#L38")[small\_family] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Comparison.lean#L113")[all\_measures] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Threshold.lean#L108")[separate\_failures]]

#pagebreak()

#head("11.1")[把守恒写成有限个谱差的平衡] <sec-11-1>

#sub[定义 4　共同网格与平衡]

对两态 $X \, Y$，记其概率谱为 $p \, q$。把两谱中不同的数与 $0 \, 1$ 合并并严格递增排列，得到 $x_0 < dots.h.c < x_(n + 1)$。也可用包含两谱的任一非负严格递增网格。记 $v_(+) = max \( v \, 0 \)$，置

#numbered("40", [$ H_p \( x \) = sum_i \( p_i - x \)_(+) \, #h(1.4em) D_j = H_p \( x_j \) - H_q \( x_j \) . $]) <eq-40>

对标量函数 $f$，用相邻节点的割线斜率定义权重。下式中 $0 lt.eq i lt.eq n$，$1 lt.eq j lt.eq n$。

#numbered("41", [$ m_i^f = frac(f \( x_(i + 1) \) - f \( x_i \), x_(i + 1) - x_i) \, #h(1.4em) w_j^f = m_j^f - m_(j - 1)^f . $]) <eq-41>

取 $f_G \( x \) = \( x - a \)^2 \/ \[ 2 \( x + a \) \]$，$f_E \( x \) = x ln x$，约定 $f_E \( 0 \) = 0$。对 $F = G \, E$，称 $\( X \, Y \)$ 满足 $B_F$，若

#numbered("42", [$ sum_(j = 1)^n w_j^(f_F) \( D_j \)_(+) = sum_(j = 1)^n w_j^(f_F) \( - D_j \)_(+) . $]) <eq-42>

#sub[两套权重均为正]

$f_G$ 在 $x < y$ 间的割线斜率为 $1 \/ 2 - 2 a^2 \/ \[ \( x + a \) \( y + a \) \]$，连续两个区间的斜率严格递增。$f_E$ 在正轴上严格凸。若首点为零，首段斜率为 $ln x_1$，仍小于下一段斜率。这一步无须在零点求导。

式（42）比较同一组谱差在正、负两侧的加权总和。定理 13 说明它的真值与所选的共同网格无关。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L28")[Paper.D4] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Interpolation.lean#L22")[exists\_grid] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Balance.lean#L20")[gain\_secant] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Balance.lean#L31")[gain\_bend] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Balance.lean#L13")[log\_bend] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Interpolation.lean#L78")[interpolation]]

#pagebreak()

#head("11.2")[精确分解与谱的可比较性] <sec-11-2>

#claim[#strong[定理 13　平衡判据。] 写 $Delta F = F \( X \) - F \( Y \)$。在定义 4 的任意共同网格上有]

#numbered("43", [$ Delta G = sum_j w_j^(f_G) D_j \, #h(1.4em) \( ln 2 \) Delta E = sum_j w_j^(f_E) D_j . $]) <eq-43>

故 $B_F \( X \, Y \) arrow.l.r.double F \( X \) = F \( Y \)$。全部内点的 $D_j$ 同时为零，当且仅当 $X tilde.op Y$。若所有 $D_j$ 同号或为零，则任一平衡都等价于等谱。

#sub[证明]

对任意节点值函数 $f$，下面的折线在首点取值正确，在第 $i$ 段的斜率由望远镜求和等于 $m_i^f$，所以在每个节点 $x$ 有

#numbered("44", [$ f \( x \) = f \( x_0 \) + m_0^f \( x - x_0 \) + sum_(j = 1)^n w_j^f \( x - x_j \)_(+) . $]) <eq-44>

分别对 $p \, q$ 求和再相减。维数与迹相同，前两项抵消。代入两个 $f$ 得式（43）。若每个 $D_j$ 都消失，则任意 $f$ 的两谱和相同。依次取各节点的示性函数就恢复所有重数。逆向由置换不变性成立。最后一项结论来自权重严格为正。

#sub[不依赖混合的充分条件]

称 $X succ.curly.eq Y$ 若对所有实数 $x$ 都有 $H_p \( x \) gt.eq H_q \( x \)$。两函数在相邻节点间均为仿射，且在网格外相同。故可比较性只需有限次检查。这也等价于对每个实值凸函数 $f$ 都有 $sum_i f \( p_i \) gt.eq sum_i f \( q_i \)$。正向在式（44）中用 $w_j^f gt.eq 0$，反向取 $f \( z \) = \( z - x \)_(+)$ 即得。若每条历史上的任意两态均可比较，则两种守恒都等价于等谱。不可比较时应检查实际抵消，不能只看符号。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L33")[Paper.T13] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Balance.lean#L77")[deltas] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Balance.lean#L50")[cancel\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Balance.lean#L88")[balances] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Balance.lean#L96")[all\_cuts] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Balance.lean#L114")[ordered\_test] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FiniteOrder.lean#L30")[finite\_order] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FiniteOrder.lean#L34")[convex\_order]]

#pagebreak()

#head("11.3")[三种量词下的最弱条件] <sec-11-3>

固定方向 $F arrow.r H$。记 $W_F \( Gamma \)$ 为“存在一条属于 $Gamma$ 的历史及其两个时刻，使相应的 $B_F$ 不成立”。记 $J \( Gamma \)$ 为 $K_F \( Gamma \) arrow.r.double K_H \( Gamma \)$。

#claim[#strong[定理 14　必要且充分的检验。] 对固定族与对子族分别有]

#numbered("45", [$ J \( Gamma \) arrow.l.r.double \( W_H \( Gamma \) arrow.r.double W_F \( Gamma \) \) \, $]) <eq-45>

#numbered("46", [$ \( forall Lambda subset.eq Gamma \, med J \( Lambda \) \) arrow.l.r.double forall rho in Gamma \, med J \( { rho } \) . $]) <eq-46>

若只规定同一条历史上的每对态必须属于某自反、对称关系 $R$，则保证所有此类历史族都满足 $J$ 的最大关系为

#numbered("47", [$ R_(F arrow.r H) = { \( X \, Y \) : B_F \( X \, Y \) arrow.r.double B_H \( X \, Y \) } . $]) <eq-47>

#strong[证明。] 定理 13 给出 $W_F = not K_F$，逆否即得式（45）。式（46）的必要性取单元素族，充分性逐条使用前提。式（47）显然充分。若 $R$ 多允许一对 $X \, Y$，取 $rho \( 0 \) = X$，其余时刻为 $Y$。自反与对称保证全部端点合法，源读数恒定而目标读数变化，矛盾。这里允许跳变。

双向保证在式（47）中取两个关系的交。对固定族，两个失衡见证可以来自不同历史。把第 10 节两个跳变放在一起，两种全族守恒都假，互推却为真。式（45）是精确的逻辑边界，若希望从制备结构直接作判断，还需下面的充分条件。只允许连续历史时改用第 13.7--13.8 节。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L40")[Paper.T14] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Sharp.lean#L49")[family\_both] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Sharp.lean#L63")[every\_subfamily] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Sharp.lean#L77")[allowed\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Sharp.lean#L123")[jump\_read] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Sharp.lean#L134")[largest]]

#pagebreak()

#head("11.4")[跨历史的有限次比较] <sec-11-4>

记 $D_r X = r X + \( 1 - r \) u$，$0 < r lt.eq 1$。把所有密度矩阵作为顶点。若两态在同一条允许历史上出现，或者它们等谱，就连一条无向边。允许有限条边首尾相接，也允许零步。记所得等价关系为 $tilde.eq_Gamma$。

#sub[定义 5　可用的比较比例]

对同一历史上的两态 $X \, Y$ 定义

#numbered("48", [$ A_Gamma \( X \, Y \) = { r in \( 0 \, 1 \] : D_r X tilde.eq_Gamma D_r Y } . $]) <eq-48>

称检验完备，若每一对这样的态或者可比较，或者 $A_Gamma \( X \, Y \)$ 至少含 $d - 1$ 个不同的数。允许每对态各选自己的比例和连接方式。比例 1 总是可用。

#claim[#strong[定理 15　有限比较。] 检验完备即有 $K_G \( Gamma \) arrow.l.r.double I \( Gamma \) arrow.l.r.double K_E \( Gamma \)$。还可以只在“每条碰到 $u$ 的历史恒为 $u$”这一前提成立时要求检验完备。]

#strong[证明。] 假定 $K_F$。同一历史上的边保持 $F$，等谱边也保持 $F$，故沿任意有限链都保持 $F$。可比较的端点用定理 13。其余端点在式（48）的各比例下读数相同，定理 5 还原其原谱。等谱推出两个守恒律。条件版本由 $F \( X \) = 0 arrow.l.r.double X = u$ 得到。

该检验只比较端点，不要求整条混合历史在族中，也不要求 $u$ 是可制备的态。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L48")[Paper.D5] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L54")[Paper.T15] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Connections.lean#L18")[linked\_value] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Connections.lean#L39")[connected\_tests] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Mixture.lean#L72")[mixed\_tests]]

#pagebreak()

#head("11.5")[一次收缩何时足够] <sec-11-5>

#sub[逐对选取收缩比例]

取关系 $L$，它包含所有同一历史上的端点对，且包含于 $tilde.eq_Gamma$。只对 $L$ 中不可比较的每一对态，要求存在某个 $0 < s < 1$ 使

#numbered("49", [$ \( X \, Y \) in L quad arrow.r.double quad \( D_s X \, D_s Y \) in L . $]) <eq-49>

这足以推出定理 15 的完备性。事实上，在混合后的谱上有

#numbered("50", [$ H_(D_r p) \( r x + \( 1 - r \) a \) = r H_p \( x \) \, #h(1.4em) D_s D_r = D_(s r) . $]) <eq-50>

每一项的正部都按 $r$ 缩放，故不可比较性保持。反复应用式（49），得到严格递减的 $1 \, s_1 \, s_1 s_2 \, dots.h$。有限归纳产生所需的 $d - 1$ 个比例，每一对所得端点仍在 $L$ 中。无须无限次制备，也无须假定这些乘积收敛到零。

#sub[与原假设的关系]

若存在固定 $0 < s < 1$ 使 $D_s rho in Gamma$ 对每条 $rho in Gamma$ 成立，取 $L$ 为同历史端点关系即可。这只用一个可重复操作。它既不要求任意历史之间可以混合，也不需要访问 $u$。

在定理 6 的假设下，若经过 $u$ 的历史均恒为 $u$，族中就有常值历史 $u$。与它取中点，得到上述操作。因此原假设推出定理 15 的条件版本。若尚未证明经过 $u$ 的历史恒定，不能直接把它当作常值历史。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Connections.lean#L79")[scaled\_cut] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Connections.lean#L88")[dominates\_reflect] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Adaptive.lean#L26")[descending] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Adaptive.lean#L61")[adaptive\_complete] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Adaptive.lean#L82")[one\_step\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Adaptive.lean#L92")[original\_implies] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Adaptive.lean#L102")[stationary\_iff]]

#pagebreak()

#head("11.6")[只在两个时刻逼近] <sec-11-6>

#sub[定义 6　两时刻混合与极限访问]

在通常矩阵拓扑中取闭包。写 $P_(s t)$ 为同一条历史在指定时刻 $s \, t$ 的所有可能取值对，$V$ 为全部可见态，亦即

#numbered("51", [$ P_(s t) = { \( rho \( s \) \, rho \( t \) \) : rho in Gamma } \, quad V = union.big_(rho in Gamma) rho \( bb(R) \) . $]) <eq-51>

对每组 $s \, t$，只要求有一个 $r = r \( s \, t \) in \( 0 \, 1 \)$ 使每对 $P \, Q in P_(s t)$ 满足下式，两个分量使用同一比例。

#numbered("52", [$ r P + \( 1 - r \) Q in overline(P_(s t)) . $]) <eq-52>

#claim[#strong[定理 16　极限判据。] 若 $u in overline(V)$ 且式（52）成立，则两种守恒都等价于逐条等谱。另一项独立的充分条件是每个 $overline(P_(s t))$ 中的每一对 $P$ 都有某个 $0 < b < 1$ 使 $D_b P in overline(P_(s t))$。后一条件不要求极限访问。]

#strong[证明。] 先证第二项。若 $K_F$ 成立，$F$ 的连续性使闭包中各对的读数仍相等。对每一对反复作有限次收缩，如式（50），由定理 5 得等谱。在 Lean 中，把闭包中的每对编码成一条辅助跳变历史，直接使用自适应比较。

再设 $u in overline(V)$。取 $gamma_n \( t_n \) arrow.r u$。对固定的 $s \, t$，紧性给出 $\( gamma_n \( s \) \, gamma_n \( t \) \)$ 的收敛子列。按守恒，其极限的两个读数都是 $F \( u \) = 0$，故极限为 $\( u \, u \)$。式（52）由连续性延至两个闭包元素。取 $Q = \( u \, u \)$ 即回到第二项。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L65")[Paper.D6] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L69")[Paper.T16] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/NearWhite.lean#L38")[pair\_equal] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/NearWhite.lean#L47")[simultaneous] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Approximate.lean#L39")[local\_suffices] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Approximate.lean#L50")[approximate]]

#pagebreak()

#head("11.7")[连续性与严格削弱的实例] <sec-11-7>

#sub[为何可以传递极限]

态空间紧。在它与 $\[ 0 \, 1 \]^d$ 的乘积中，用所有 $k gt.eq 0$ 的方程 $"Tr" X^k = sum_i p_i^k$ 刻画谱，得到闭集。幂和由有限节点插值确定重数。对任一连续对称谱和，限制到某闭集的逆像再投影到态空间，所得仍紧，正是该读数的闭集逆像。$x ln x$ 在零点连续，$f_G$ 无奇点，故两项都适用。

#sub[三维旋转实例]

在前两坐标平面内旋转，第三个坐标不动。令

$ U_s = mat(delim: "(", cos s, - sin s, 0; sin s, cos s, 0; 0, 0, 1) \, #h(1.4em) p = \( 1 \/ 2 \, 1 \/ 6 \, 1 \/ 3 \) . $

定义 $gamma \( s \) = U_s "diag" \( p \) U_s^(*)$，并取下列历史族。

#numbered("53", [$ A = { 1 } union \( \( 0 \, 1 \) \\ bb(Q) \) \, #h(1.4em) Gamma = { D_r gamma : r in A } . $]) <eq-53>

每条历史都满秩、解析且周期。在 $s = 0$ 和 $s = pi \/ 2$ 时，前两个对角元互换，故原历史不恒定。式（3）给出 $G \( gamma \) = 1 \/ 60 + 1 \/ 36 = 2 \/ 45$。由 $A$ 稠密，$u$ 可逼近，任一两时刻中点可逼近，故式（52）成立。各条历史直接等谱。比例为正使它们都不经过 $u$。固定时刻的矩阵唯一确定比例，故族缺少比例 $1 \/ 2$ 的历史，尽管它是比例 1 与某个小于 $1 \/ 2$ 的无理比例的凸组合。

也不存在保持全族的固定收缩 $lambda in \( 0 \, 1 \)$。有理的 $lambda$ 把 1 送出 $A$。若 $lambda$ 无理，取有理数 $0 < q < lambda$，则 $q \/ lambda in A$ 而 $q in.not A$。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Continuity.lean#L37")[continuous\_reading] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Continuity.lean#L60")[level\_continuous] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Rays.lean#L22")[Rays.dense] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Rays.lean#L72")[Rays.no\_step] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DenseFamily.lean#L14")[Rays.not\_convex] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DenseFamily.lean#L68")[Rays.two\_time] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/StrictExample.lean#L30")[Rays.strict\_example] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Rotation.lean#L18")[Rays.rotation\_unitary] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Rotation.lean#L65")[Rays.changes] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Rotation.lean#L54")[Rays.rotation\_gain]]

#pagebreak()

#head("11.8")[只保留一个原假设为何不够] <sec-11-8>

#claim[#strong[定理 17　两个方向分别失效。] 每个 $d gt.eq 3$ 和每个方向 $F arrow.r H$ 都有两种反例族。一种凸而不访问 $u$，另一种访问 $u$ 而不凸。每条历史都是真解析、周期且处处正定的。]

#sub[开单纯形上的两个独立读数]

先取 $d = 3$，写 $p = \( x \, y \, z \)$，$z = 1 - x - y$。在 $p_(*) = \( 4 \, 2 \, 1 \) \/ 7$ 附近令 $Phi \( x \, y \) = \( E \( p \) \, G \( p \) \)$。对 $xi = x \, y$，链式法则给出

$ partial_xi E = frac(ln \( xi \/ z \), ln 2) \, #h(1.4em) partial_xi G = 2 a^2 (frac(1, \( z + a \)^2) - frac(1, \( xi + a \)^2)) . $

这里用到 $partial_xi z = - 1$。在中心点，两个比值 $x \/ z$ 与 $y \/ z$ 分别为 4 和 2。于是

#numbered("54", [$ D Phi_(*) = mat(delim: "(", 2, 1; b, c) \, #h(1.4em) 2 c - b > 0 \, $]) <eq-54>

#numbered("55", [$ b = 98 (1 / 100 - 1 / 361) \, quad c = 98 (1 / 100 - 1 / 169) . $]) <eq-55>

两项在内部均实解析。由解析反函数定理，中心读数附近有一小球，其上存在实解析局部逆 $psi$，并且像仍在开单纯形内。取小于球半径的正数 $epsilon$，令 $e_H$ 表示目标读数的坐标方向，取

#numbered("56", [$ \( x \( s \) \, y \( s \) \) = psi \( Phi_(*) + epsilon sin \( s \) e_H \) . $]) <eq-56>

所得对角历史对全实轴有定义。源坐标恒定，目标坐标从 $s = 0$ 到 $pi \/ 2$ 严格增加。两方向各用一条不同的曲线。这里保持的是精确等值，局部线性化只用来认证逆映射存在。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L78")[Paper.T17] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LocalChart.lean#L22")[Chart.nonsingular] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LocalChart.lean#L54")[Chart.log\_ratios] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LocalChart.lean#L67")[Chart.derivative] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LocalChart.lean#L115")[Chart.independent] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AnalyticPaths.lean#L15")[trace\_bound]]

#pagebreak()

#head("11.9")[升维与两类反例族] <sec-11-9>

#sub[升维时保持正确的参照]

在 $d gt.eq 3$ 中令 $eta = 3 \/ d$。将任意三维概率谱 $p$ 送到

#numbered("57", [$ hat(p) = \( eta p_1 \, eta p_2 \, eta p_3 \, 1 \/ d \, dots.h \, 1 \/ d \) . $]) <eq-57>

前三项之和为 $eta$，其余 $d - 3$ 项补足迹。新参照的每项为 $1 \/ d = eta \/ 3$。式（3）中被测本征值与参照同时缩放，使对应项乘以 $eta$，新增项全为零。因此对每个 $0 < t < 1$ 有

#numbered("58", [$ G_t^(\( d \)) \( hat(p) \) = eta G_t^(\( 3 \)) \( p \) \, #h(1.4em) E^(\( d \)) \( hat(p) \) = eta E^(\( 3 \)) \( p \) . $]) <eq-58>

第二式由积分恒等式或 $E \( p \) = sum_i p_i log_2 \( d p_i \)$ 得到。严格正性与解析性保持。这里先构造每个维数的实例，一旦选定 $d$，轨道运行时维数不再变化。

#sub[完成定理 17]

令 $rho$ 为补齐后的对角历史。$Gamma_1 = { rho }$ 是凸集，源守恒而目标不守恒。若它达到 $u$，源的唯一零点性质会使它恒为 $u$，矛盾。令 $Gamma_2$ 再加入一条恒为 $u$ 的历史。各历史分别判定守恒，故刚才的失败仍在。若 $Gamma_2$ 凸，定理 6 又会给出矛盾。

所以，在 $d gt.eq 3$ 时，若要删掉原来的任一假设，就需要另一项限制，或者缩小要求保证的历史类别。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Padding.lean#L58")[pad\_density] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Padding.lean#L72")[pad\_read] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AnalyticPaths.lean#L36")[analytic\_paths] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Threshold.lean#L53")[analytic\_counter] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Threshold.lean#L84")[insert\_constant] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Threshold.lean#L108")[separate\_failures]]

#pagebreak()

#head("11.10")[常系数线性轨道上的不对称性] <sec-11-10>

#claim[#strong[定理 18　单轨道反例。] 即使 $X \( s \)$ 在全实轴取密度矩阵且满足固定实线性方程 $dot(X) = L X$，$G$ 守恒仍不能推出 $E$ 守恒。]

令 $c = cos s$，$h = sin s$，按下式定义常矩阵 $A \, B \, C$。

#numbered("59", [$ X \( s \) = 1 / 18 mat(delim: "(", 7, sqrt(35) c, sqrt(14) h; sqrt(35) c, 9, 0; sqrt(14) h, 0, 2) = A + c B + h C . $]) <eq-59>

按从 1 开始的下标定义 $L$，即得 $L X = c C - h B = dot(X)$。

#numbered("60", [$ L \( M \) = frac(18 thin upright(R e) thin M_12, sqrt(35)) C - frac(18 thin upright(R e) thin M_13, sqrt(14)) B . $]) <eq-60>

显然 $X$ 厄米、迹一且以 $2 pi$ 为周期。取式（38）的 $x \, y$，展开行列式并用 $c^2 + h^2 = 1$ 得

#numbered("61", [$ P_s \( z \) = det \( z I + X \( s \) \) = c^2 P_x \( z \) + h^2 P_y \( z \) . $]) <eq-61>

对 $z > 0$ 右端严格为正，排除了负本征值。两端多项式在 $z = 1 \/ 3$ 处均有 $P' = \( 27 \/ 5 \) P$，线性组合仍满足。由式（17）得 $G \( X \( s \) \) = 1 \/ 5$。但式（38）给出 $E \( X \( pi \/ 2 \) \) < E \( X \( 0 \) \)$。

这里只要求指定轨道合法。反方向在任意维数成立。定理 28 证明 $E$ 守恒推出等谱，因而 $G$ 守恒。第 15--16 节补全 #basecite("2") 第 17 节的解析延拓，第 19 节将前提削弱到一个水平集有有限聚点。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L86")[Paper.T18] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Orbit.lean#L28")[Orbit.shifted] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Orbit.lean#L55")[Orbit.state] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Orbit.lean#L74")[Orbit.resolvent] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Autonomous.lean#L52")[Orbit.autonomous] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Autonomous.lean#L66")[exact\_failure] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperOrbit.lean#L22")[Paper.T28] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSamples.lean#L21")[Paper.T35]]

#pagebreak()

#head("11.11")[两个失衡见证的逐项核算] <sec-11-11>

回到第 10 节，按式（40）画出两对谱的差。两条折线均变号，故无法直接应用可比较判据。零点与折点均由给定的有理谱决定。

#fig("figures/gaps.svg", alt:"两对谱的折线差与节点")

#cap[图 3　横轴是谱阈值，纵轴是 $H_p - H_q$ 或 $H_x - H_y$。圆点表示两谱并集中的节点。左图熵权重平衡，右图预测权重平衡。]

#sub[左图的熵平衡]

式（37）在 $1 \/ 6 \, 4 \/ 9 \, 1 \/ 2$ 处依次给出非零差 $- 1 \/ 9 \, 1 \/ 6 \, 1 \/ 6$。用式（43）与该式的整数恒等式，熵权重的带符号和为零，预测权重的和为 $1 \/ 9 - 13 \/ 105 = - 4 \/ 315$。

#sub[右图的预测平衡]

式（38）的两个非零差为 $D \( 1 \/ 9 \) = - 1 \/ 9$ 与 $D \( 1 \/ 2 \) = 5 \/ 18$。式（41）给出对应预测权重 $9 \/ 10 \, 9 \/ 25$，正负贡献各为 $1 \/ 10$。熵权重不平衡，且 $Delta E > 0$。可见两种权重为正，并不能保证它们给出相同的抵消条件。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ExactExamples.lean#L11")[Examples.common\_third] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Examples.lean#L48")[Examples.same\_gain\_different\_bits] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Balance.lean#L20")[gain\_secant] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L33")[Paper.T13] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L40")[Paper.T14] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FiniteOrder.lean#L45")[plotted\_cuts] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FiniteOrder.lean#L55")[plotted\_weights]]

#pagebreak()

#head("12")[混合比例最少需要几个] <sec-12>

#sub[定义 7　固定清单]

一个标签 $\( F \, r \)$ 表示读取 $F \( D_r X \)$，其中 $F = G$ 或 $E$，$0 < r lt.eq 1$。清单由互异标签构成。若只读一种量，记比例集合为 $R$，记相应的历史族为

#numbered("62", [$ D_R Gamma = { s mapsto D_r rho \( s \) : rho in Gamma \, med r in R } . $]) <eq-62>

$K_F \( D_R Gamma \)$ 要求每条原历史在每个给定比例上读数各自恒定。清单先于待判别的历史族选定，只计不同设置，不计实验重复次数。

#claim[#strong[定理 19　指定一项变化。] 对任意含至少一项熵读数、长度至多 $d - 1$ 的清单，指定其中任一项。有一条满秩、对角、实解析、$2 pi$ 周期历史，恰好该项在清单内不恒定。]

#sub[把两种读数化成谱和]

记 $z_r = a \( 2 - r \) \/ r$，$b_r = a \( 1 - r \) \/ r$。在正概率谱上，预测与熵的等值检验分别等价于下列两个和的等值检验。

#numbered("63", [$ sum_i frac(1, p_i + z_r) \, #h(1.4em) sum_i \( p_i + b_r \) ln \( p_i + b_r \) . $]) <eq-63>

第一项用式（22）、（17），预解式前系数为正。第二项用 $m_i \( r \) = r \( p_i + b_r \)$ 和 $sum_i m_i \( r \) = 1$，得

#numbered("64", [$ \( ln 2 \) B_p \( r \) = ln d + ln r + r sum_i \( p_i + b_r \) ln \( p_i + b_r \) . $]) <eq-64>

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L93")[Paper.D7] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L97")[Paper.T19] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Labels.lean#L73")[Settings.sample\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Labels.lean#L53")[Settings.log\_sample] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Sampling.lean#L34")[gain\_shift] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Realize.lean#L75")[selective\_matrix]]

#pagebreak()

#head("12.1")[导数的独立性] <sec-12-1>

清单不足 $d - 1$ 项时，用新的预测标签补足。以 $b$ 表示各熵偏移 $b_r$ 中最小的一个。它可以严格为正，因为清单无需包含原态。将迹作为第 $d$ 项。在正实轴上把这 $d$ 个谱和的单项函数列成向量 $f \( x \)$。记其导数为 $V \( x \)$，最小偏移的熵坐标为 $e$。各分量为

#numbered("65", [$ 1 \, quad 1 + ln \( x + b \) \, quad 1 + ln \( x + c \) \, quad - \( x + z \)^(- 2) \, $]) <eq-65>

其中 $c > b$ 遍历其余熵偏移，$z > 0$ 遍历预测偏移。同类偏移互异，两类之间允许重合。

#sub[去掉坐标 $e$ 后的线性无关性]

若余下分量的线性组合在 $\( 0 \, delta \)$ 恒为零，求导得

#numbered("66", [$ sum_c frac(A_c, x + c) + sum_z frac(2 B_z, \( x + z \)^3) = 0 . $]) <eq-66>

若存在非零系数，取其中最小偏移 $s$，再取该处最高极点阶 $m$。乘以 $\( x + s \)^m$ 并约去该处的分母。解析恒等原理将零等式延至 $- s$，代入后只剩一个非零系数，矛盾。式（65）的常数项系数也只能为零。

故可保留一行单位向量 $upright(bold(e))$，其余 $d - 1$ 行取 $V \( p_i \)$，使矩阵可逆且所有 $0 < p_i < 1 \/ d$。逐行替换单位阵时，若某行无可选值，其非零行列式余因子向量将在 $e$ 处为零且与所有 $V \( x \)$ 正交，矛盾。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Selective.lean#L12")[extend\_list] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Encode.lean#L15")[first\_exists] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Encode.lean#L40")[make\_plan] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Sensors.lean#L86")[Settings.curvature] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Poles.lean#L11")[inverse\_powers] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Sensors.lean#L104")[separating] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Evaluation.lean#L31")[replace\_row] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Evaluation.lean#L71")[small\_nodes]]

#pagebreak()

#head("12.2")[迹为一的约束] <sec-12-2>

上一页给出的是自由取点。把单位行换成真实节点时还须保证迹一。再选一个已取样的行 $j$，固定其余行，令 $C = 1 - sum_(i eq.not e \, j) p_i$。于是 $C > p_j > 0$。两个待定节点取为

#numbered("67", [$ p_e = t - b \, #h(1.4em) p_j = C + b - t \, #h(1.4em) b < t < C + b . $]) <eq-67>

在行 $e$ 乘以 $g \( x \) = product_s \( x + s \)^2$，其中 $s$ 遍历式（65）除指定熵标签外的各标签偏移，重合也分别计入。在实际区间 $g \( t - b \) > 0$。按该行展开，放大后的行列式为

#numbered("68", [$ A \( t \) ln t + B \( t \) . $]) <eq-68>

$A$ 为 $g \( t - b \)$ 乘以把该行替为 $upright(bold(e))$ 的行列式，在 $t < C + b$ 解析。设调整之前第 $j$ 行的节点为 $p_j^0$。则

$ t_0 = C + b - p_j^0 in \( b \, C + b \) \, #h(1.4em) A \( t_0 \) = g \( C - p_j^0 \) det V_0 eq.not 0 . $

这里 $V_0$ 是含单位行的原矩阵。乘子消去所有有理极点，其他对数的自变量为 $t + c - b > 0$。所以 $B$ 在 $0 lt.eq t < C + b$ 各点附近都解析。

若式（68）在实际区间恒为零，它就在 $0 < t < C + b$ 恒为零。在零点，$A$ 有有限消失阶 $n$。若 $B$ 的阶 $m gt.eq n$，则 $- B \/ A$ 有界，与 $ln t$ 矛盾。若 $m < n$，则 $t^(n - m) ln t arrow.r 0$，与首项非零矛盾。$B$ 在零点附近恒零也不可能。

故式（67）内存在非奇异点。延拓只作用于行列式，构造的态始终严格为正。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LogEdge.lean#L10")[Settings.log\_obstruction] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Normalize.lean#L43")[Settings.log\_continuation] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Normalize.lean#L66")[probability\_nodes] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Sensors.lean#L141")[clearing\_analytic] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Sensors.lean#L148")[boundary\_analytic] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Sensors.lean#L164")[singular\_split] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Sensors.lean#L178")[nonsingular\_nodes]]

#pagebreak()

#head("12.3")[让一个读数独立变化] <sec-12-3>

#sub[解析反函数]

选取第 12.2 节所得的正概率向量 $p^(*)$。先在开集 $\( 0 \, oo \)^d$ 内定义下式，再对像中的迹坐标施加约束。

#numbered("69", [$ Psi \( p \) = sum_(i = 1)^d f \( p_i \) \, #h(1.4em) \( D Psi \( p \) \)_(k i) = V_k \( p_i \) . $]) <eq-69>

导数矩阵是上一节求值矩阵的转置。故 $Psi$ 在 $p^(*)$ 附近有实解析局部逆 $psi$。将像中的开球缩小到逆像的每个坐标都为正。指定原清单的坐标 $k$，取 $0 < epsilon$ 小于球半径，并令

#numbered("70", [$ p \( s \) = psi \( Psi \( p^(*) \) + epsilon sin \( s \) upright(bold(e))_k \) . $]) <eq-70>

指定项不是迹项，故 $sum_i p_i \( s \) = 1$。两个时刻的指定谱和相等当且仅当正弦相等。其他各项恒定。式（63）和（64）将这些等值与不等值逐项传回物理读数。

#sub[矩阵实现与适用域]

取 $rho \( s \) = "diag" p \( s \)$。这是固定基底下的线性嵌入。它保持解析性和周期性，并使混合后的本征值逐项等于 $m_i \( r \)$。这就证明了定理 19。所有时刻的态两两对易，反例无需借助本征基变化。

证明使用一个熵坐标的对数奇点。该定理只针对含熵项的清单。下节从纯预测清单出发时，把待检验的熵项加入清单，正好满足此条件。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Control.lean#L28")[record\_derivative] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Control.lean#L48")[local\_control] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Control.lean#L74")[prescribe] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Selective.lean#L33")[selective] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Realize.lean#L58")[diag\_regular] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Realize.lean#L67")[fixed\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Realize.lean#L75")[selective\_matrix]]

#pagebreak()

#head("12.4")[两个方向共用的精确下界] <sec-12-4>

#claim[#strong[定理 20　预选比例的最优数目。] 取有限 $R subset \( 0 \, 1 \]$ 和任一方向 $F arrow.r H$。清单可以为空，比例 1 无须出现。]

#numbered("71", [$ \[ forall Gamma \, med K_F \( D_R Gamma \) arrow.r.double K_H \( Gamma \) \] arrow.l.r.double \| R \| gt.eq d - 1 . $]) <eq-71>

#sub[充分性]

选出 $d - 1$ 个比例。对任一原历史上的任意两个时刻，按定理 5 可推出等谱，故 $K_H$。事实上此时 $K_F \( D_R Gamma \) arrow.l.r.double I \( Gamma \)$，因为等谱也保持所有混合读数。

#sub[必要性]

若 $1 lt.eq \| R \| lt.eq d - 2$，把目标 $\( H \, 1 \)$ 加入源清单 ${ \( F \, r \) : r in R }$。新清单含熵项，长度至多 $d - 1$。用定理 19 仅使目标变化，即得一条反例历史。$d gt.eq 3$ 而 $R$ 为空时先补一个源标签。

若 $d = 2$ 且 $R$ 为空，定理 19 单独改变 $\( E \, 1 \)$。由定理 12，$G$ 也不恒定。$d = 1$ 时空清单已足够。

#sub[原始读数如何计数]

若 $d gt.eq 2$ 且已知源读数守恒，把 1 计入 $R$，最坏情形仍需 $d - 2$ 个额外比例。式（49）可由一个操作多次产生它们。式（71）不要求以混合后的历史为起点迭代检验，也不要求这些新历史属于原族。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L105")[Paper.T20] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Cost.lean#L15")[batch\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Cost.lean#L46")[enough] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LowerBound.lean#L18")[few\_nonempty] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LowerBound.lean#L47")[few\_settings] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Cost.lean#L65")[fixed\_cost]]

#pagebreak()

#head("12.5")[固定历史族后的例外集合] <sec-12-5>

交换量词顺序。先固定一个与比例选择无关的历史族，允许不可数多条历史。对每种读数定义通过检验的比例集合

#numbered("72", [$ Z_F \( Gamma \) = { r in \( 0 \, 1 \] : K_F \( D_({ r }) Gamma \) } . $]) <eq-72>

#claim[#strong[定理 21　例外集的精确界。] 若 $I \( Gamma \)$ 成立，两个集合都是 $\( 0 \, 1 \]$。否则 $d gt.eq 2$，每个集合至多有 $d - 2$ 个元素。对任一方向和任一具有 $d - 2$ 个元素的给定集合，存在一条满秩解析周期对角历史，其 $Z_F$ 恰为该集合，且目标 $H$ 在原历史上不守恒。]

#strong[证明。] 若通过 $d - 1$ 个比例，定理 5 将迫使逐条等谱。反过来，对给定集合用定理 20 的必要性构造。全部指定比例通过，而原目标不守恒，故不等谱，已没有剩余的例外名额。

#sub[几乎处处与一致保证]

对任一无原子的比例分布，有限集合的测度为零。取两种读数的例外集之并，得到对几乎每个 $r in \( 0 \, 1 \]$ 均有

#numbered("73", [$ K_G \( D_({ r }) Gamma \) arrow.l.r.double I \( Gamma \) arrow.l.r.double K_E \( D_({ r }) Gamma \) . $]) <eq-73>

同一个随机比例还可同时用于预先给定的可数多个族。$d gt.eq 3$ 时不存在对所有族一致有效的单一固定比例。这里判定的是整条历史上精确的恒定性，未把有限时间采样、统计噪声或自适应识别纳入模型。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L110")[Paper.T21] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Exceptions.lean#L16")[exceptional] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Exceptions.lean#L31")[prescribed\_exceptions] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Exceptions.lean#L57")[almost\_every] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Exceptions.lean#L77")[countable\_tests]]

#pagebreak()

#head("13")[多项式线段上的熵等号条件] <sec-13>

#claim[#strong[定理 22　多项式的严格等号判据。] 设 $p \, q \, w$ 为概率谱，$P_w = lambda P_p + mu P_q$，$lambda \, mu > 0$ 且 $lambda + mu = 1$。若某个 $0 < v lt.eq 1$ 满足 $B_p \( v \) = B_q \( v \) = B_w \( v \)$，则 $P_p = P_q$。]

#strong[证明。] 对 $0 < r < 1$，以式（20）的记号置

#numbered("74", [$ M_p \( r \) = product_i m_i \( r \) = r^d P_p \( a \( 1 - r \) \/ r \) > 0 . $]) <eq-74>

由 $m_i - r m'_i = a$ 及 $sum_i m'_i = 0$，有

#numbered("75", [$ \( ln 2 \) \( B_p \( r \) - r B'_p \( r \) \) = ln d + a ln M_p \( r \) . $]) <eq-75>

记 $W = B_w - lambda B_p - mu B_q$。式（74）说明 $M_w = lambda M_p + mu M_q$。利用对数的严格凹性，在 $0 < r < v$ 上得

#numbered("76", [$ W - r W' = frac(a, ln 2) \( ln M_w - lambda ln M_p - mu ln M_q \) gt.eq 0 . $]) <eq-76>

等号当且仅当 $M_p = M_q$。也可分别对 $M_p \/ M_w \, M_q \/ M_w$ 用 $ln x lt.eq x - 1$ 后加权得到。由第 6 节，$W \( 0 \) = W' \( 0 \) = 0$，故 $W \( r \) \/ r$ 在零点连续延拓为零。在开区间上，式（76）给出

$ frac(d, d r) (frac(W \( r \), r)) = - frac(W \( r \) - r W' \( r \), r^2) lt.eq 0 . $

由于 $W \( v \) = 0$，这个单调不增的商在两端都是零，因而恒为零。于是式（76）在内部处处取等。

式（74）在无穷多个不同正点给出 $P_p = P_q$，故两多项式相同。$v = 1$ 时只用端点连续性。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L120")[Paper.T22] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Profile.lean#L41")[entropy\_product] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LogGap.lean#L10")[log\_gap] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LogGap.lean#L37")[quotient\_rigidity] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Profile.lean#L30")[product\_unique] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/StrictPolynomial.lean#L12")[strict\_polynomial]]

#pagebreak()

#head("13.1")[混合读数最多留下两种谱] <sec-13-1>

#claim[#strong[定理 23　两谱界。] 设 $d gt.eq 2$。若一组态在 $d - 2$ 个互异内点先验的 $G_t$ 以及某个 $0 < v lt.eq 1$ 的 $B \( v \)$ 上分别取共同值，则至多有两种谱。若这些态由连通空间连续参数化，则仅有一种谱，空集情形除外。]

#strong[证明。] 在共同先验集合之外另取 $t_(*) in \( 0 \, 1 \)$。定理 4 表明不同谱在该处的增益不同。若有三种，按该增益从小到大记为 $p \, w \, q$。令 $z = a \( 1 - t_(*) \) \/ t_(*)$，$R_i = P'_i \( z \) \/ P_i \( z \)$。式（17）的比例系数为正，故 $R_p < R_w < R_q$。取

#numbered("77", [$ m = \( R_q - R_w \) P_q \( z \) \, #h(1.4em) n = \( R_w - R_p \) P_p \( z \) . $]) <eq-77>

令 $lambda = m \/ \( m + n \)$，$mu = n \/ \( m + n \)$。二者均正。多项式 $Q = lambda P_p + mu P_q$ 在新增点满足

#numbered("78", [$ Q' \( z \) - R_w Q \( z \) = lambda \( R_p - R_w \) P_p \( z \) + mu \( R_q - R_w \) P_q \( z \) = 0 . $]) <eq-78>

在其余 $d - 2$ 个点，$P_p \, P_q$ 本来就满足 $P_w$ 的线性方程。$Q$ 也有相同的最高两项 $z^d + z^(d - 1)$，因为每个谱的迹都是一。所得 $d - 1$ 条方程加上这两个系数，恰好落在定理 4 的重构框架内。由第 5.1 节在线性系统中证明的唯一性，$Q = P_w$。此处没有假定任意多项式凸组合一定来自概率谱。定理 22 随即推出矛盾。

最后，$G_(t_(*))$ 连续。若在连通参数域取两个不同值，介值性还会给出第三个值。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L127")[Paper.T23] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Between.lean#L10")[barycenter] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Between.lean#L23")[observed\_increases] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Between.lean#L34")[polynomial\_between] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Between.lean#L70")[no\_middle] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TwoSpectra.lean#L46")[at\_most\_two]]

#pagebreak()

#head("13.2")[一项熵与多项预测的最优配比] <sec-13-2>

把定理 23 用于实际混合。固定 $d gt.eq 2$，$v in \( 0 \, 1 \]$ 及有限 $R subset \( 0 \, 1 \]$。在一条连续历史 $rho$ 上，要求 $E \( D_v rho \)$ 恒定，同时对每个 $r in R$ 要求 $G \( D_r rho \)$ 恒定。允许 $v$ 与某个 $r$ 相同，同一比例下的两种读数仍算两个标签。

#sub[定理 23 的推论]

在上述模型下，对每条连续历史都能由这些读数的恒定推出等谱，当且仅当

#numbered("79", [$ \| R \| + 2 gt.eq d . $]) <eq-79>

#strong[充分性。] 取其中 $d - 2$ 个预测比例。式（22）把它们变为 $d - 2$ 个互异的先验 $r \/ 2$。时间轴连通，定理 23 适用。逆向，逐条等谱使任意标签的读数都恒定。

#strong[必要性。] 若 $\| R \| + 2 < d$，选 $x in \( 0 \, 1 \) \\ R$，向清单加入 $\( G \, x \)$。新清单至多有 $d - 1$ 项并含熵项。定理 19 允许只改变新增读数。原清单全部通过，而新增读数的变化排除了等谱。

#sub[为何连续性出现在这里]

定理 20 的单类清单不要求连续。定理 23 的线性方程与熵等号条件只排除了第三个谱。连续性只用于排除在两个解之间切换。下面证明这个区别在三维已经出现。

例如在四维中，原始的 $G \, E$ 再加上 $G \( D_(1 \/ 2) rho \)$ 就达到式（79）的门槛。若去掉第三项，下一页的构造会在保留前两项时改变第三项。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/HybridLaw.lean#L15")[Hybrid.matrix\_data] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TwoSpectra.lean#L77")[Hybrid.connected] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/HybridLaw.lean#L41")[Hybrid.hybrid\_suffices] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/HybridCost.lean#L13")[Hybrid.hybrid\_lower] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/HybridCost.lean#L48")[Hybrid.hybrid\_cost]]

#pagebreak()

#head("13.3")[两种原始读数同时守恒] <sec-13-3>

#claim[#strong[定理 24　同时守恒的维数门槛。] 对所有连续密度矩阵历史，由 $G \, E$ 同时守恒推出等谱的充要维数条件为 $d lt.eq 3$。在 $d = 3$ 允许跳变时，即使两态满秩且对易，该推论也会失败。]

#sub[证明与高维反例]

$d lt.eq 2$ 用定理 12，$d = 3$ 在式（79）取 $v = 1$，$R = { 1 }$。若 $d gt.eq 4$，取三个标签

#numbered("80", [$ \( E \, 1 \) \, #h(1.4em) \( G \, 1 \) \, #h(1.4em) \( G \, 1 \/ 2 \) . $]) <eq-80>

由定理 19，存在一条满秩对角解析周期历史，仅第三个读数变化。若原态等谱，则混合后仍等谱，与变化矛盾。该单元素族的两种守恒都真，但定理 15 的检验不完备。这也说明有限比较足以保证互推，却并非互推的必要条件。

#sub[三维跳变的准备]

对 $0 lt.eq x lt.eq 1 \/ 9$ 置 $p \( x \) = \( x \, l \, h \)$，其中

#numbered("81", [$ D \( x \) = frac(x \( 27 x^2 - 66 x + 35 \), 27 x + 4) \, quad l \, h = frac(1 - x minus.plus sqrt(D \( x \)), 2) . $]) <eq-81>

这里 $0 lt.eq D lt.eq 9 x$，且 $D lt.eq \( 1 - 3 x \)^2$。最后一式通分后的差为 $4 \( 1 - 9 x \) \( 1 + x - 6 x^2 \) gt.eq 0$。故 $h gt.eq l gt.eq x$，三项之和为 1，最小本征值就是 $x$。在两个端点分别得到式（38）的 $y \, x$ 两谱。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L134")[Paper.T24] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/HybridLaw.lean#L51")[three\_continuous] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Both.lean#L12")[both\_without\_iso] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Joint.lean#L37")[Doublet.three\_jump] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Joint.lean#L53")[joint\_threshold]]

#pagebreak()

#head("13.4")[三维等值曲线的两次取值] <sec-13-4>

式（81）给出 $l + h = 1 - x$ 及 $\( 27 x + 4 \) l h = \( 2 x - 1 \)^2$。所以通分可得

#numbered("82", [$ sum_(i = 1)^3 frac(1, p_i \( x \) + 1 \/ 3) = 27 / 5 \, #h(1.4em) G \( p \( x \) \) = 1 / 5 . $]) <eq-82>

记 $e \( x \) = E \( p \( x \) \)$，取 $delta = 2^(- 21)$。式（38）给出 $e \( 1 \/ 9 \) > e \( 0 \)$。证明另一侧不等式时，利用 $ln z lt.eq z - 1$ 对后两项估计，得到

#numbered("83", [$ \( ln 2 \) \( e \( x \) - e \( 0 \) \) = sum_i p_i ln \( 2 p_i \) lt.eq x ln \( 2 x \) + x^2 - x + D \( x \) . $]) <eq-83>

这里用了恒等式 $2 \( l^2 + h^2 \) - l - h = x^2 - x + D \( x \)$。又 $ln 2 gt.eq 1 \/ 2$，故 $ln \( 2 delta \) = - 20 ln 2 lt.eq - 10$。由 $D \( delta \) lt.eq 9 delta$，右端严格为负。取 $e \( delta \)$ 与 $e \( 0 \)$ 之间任一严格中间值，连续性给出

#numbered("84", [$ 0 < x_1 < delta < x_2 < 1 \/ 9 \, #h(1.4em) e \( x_1 \) = e \( x_2 \) . $]) <eq-84>

两张对角态都满秩，且因最小本征值不同而不等谱。令历史只在时刻零取第一态，其余时刻取第二态。式（82）、（84）保证两个原始读数都守恒，完成定理 24。

#sub[逻辑区别]

这个跳变使两个守恒命题都真。它反驳的是从二者同时成立推出等谱，和第 10 节中反驳单向推导的两对谱有不同作用。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Arc.lean#L17")[Doublet.bounds] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Arc.lean#L29")[Doublet.least] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Arc.lean#L48")[Doublet.inverse\_sum] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Arc.lean#L59")[constant\_gain] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Dip.lean#L15")[log\_small] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Dip.lean#L28")[Doublet.falls] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Dip.lean#L59")[two\_hits]]

#pagebreak()

#head("13.5")[从曲线辨认三个门槛] <sec-13-5>

图 4 画出式（81）在同一增益水平上的熵亏损偏差 $e \( x \) - e \( 0 \)$。右图放大左端区间。取水平值 $\[ e \( delta \) - e \( 0 \) \] \/ 2$，两图中的标记分别显示式（84）两次取值的位置。

#fig("figures/doublet.svg", alt:"等增益弧上的熵亏损和零点附近的放大图")

#cap[图 4　左图覆盖全弧，右图横轴以 $delta = 2^(- 21)$ 为单位，纵轴放大一百万倍。点位用二分法近似。两个解的存在由式（83）和介值定理保证。]

#sub[三个问题的答案]

#strong[单个原始读数。] 对所有历史族，由任一守恒推出另一守恒，当且仅当 $d lt.eq 2$。三维起，解析性和满秩都不能单独弥补信息缺失。

#strong[两个原始读数。] 同时守恒在连续历史上决定等谱的界为 $d lt.eq 3$。三维的两个离散解解释了连续性为何有效。

#strong[预先固定的测量。] 同类清单需要 $d - 1$ 个比例才能统一保证另一种守恒。若目标是连续历史等谱，则一次熵加 $d - 2$ 次预测也达到此总数。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Dip.lean#L51")[Doublet.entropy\_continuous] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Dip.lean#L59")[Doublet.two\_hits] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Joint.lean#L16")[Doublet.distinct] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L24")[Paper.T12] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L105")[Paper.T20] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L134")[Paper.T24]]

#pagebreak()

#head("13.6")[两类读数任意搭配的总数下界] <sec-13-6>

先固定清单 $T$，两类读数的数目均可自由选择。约定一个标签对应一种读数和一个比例。称 $T$ 能判定等谱，若对每条连续历史，全部标签都恒定就能推出该历史等谱。

#claim[#strong[定理 25　最小总数。] 在所有这类固定清单中，能判定等谱的最短长度为 $d - 1$。即使只要求对满秩、同基对角、实解析、周期的历史有效，下界也不降低。]

#sub[比计数更强的失效结论]

设 $\| T \| lt.eq d - 2$，另取一个未列入的标签 $k$。只要 $T union { k }$ 中有熵项，就可令所有原项恒定而 $k$ 不恒定。这是定理 19 的直接推论。记 $K_l$ 为标签 $l$ 的守恒命题。取一个未用过的熵比例 $v$，总可得到一条历史使

#numbered("85", [$ \( forall l in T \, med K_l \) med and med not K_(\( E \, v \)) . $]) <eq-85>

等谱将保持每个稀释读数，所以这条历史不等谱。若原清单含源标签且遗漏另一类的原始目标，取 $k = \( H \, 1 \)$ 也得到同样的失败。

#sub[最优清单的存在性]

反向只需选 $d - 1$ 个同类比例，定理 20 的充分性甚至不要求连续。记 $cal(T)$ 为所有能判定等谱的清单，故对每个非负整数 $n$ 有

#numbered("86", [$ \( exists T in cal(T) \, med \| T \| lt.eq n \) arrow.l.r.double d lt.eq n + 1 . $]) <eq-86>

式（86）是存在命题，未断言所有达到该长度的搭配都有效。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L139")[Paper.T25] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AnyList.lean#L13")[omitted\_label] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AnyList.lean#L42")[short\_list] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AnyList.lean#L55")[optimal\_list]]

#pagebreak()

#head("13.7")[连续历史的最弱端点条件] <sec-13-7>

第 11.3 节用双值跳变证明了最大允许关系。若物理模型只允许连续历史，检验时就要问两个端点能否沿同一等值集连接。以下仍固定一个方向 $F arrow.r H$。

给定一个态对关系 $R$，称集合 $S$ 两两相容，若任意 $X \, Y in S$ 都满足 $R \( X \, Y \)$，包括 $X = Y$。在这样的集合中对任意实数 $c$ 取

#numbered("87", [$ S_c = { X in S : F \( X \) = c } . $]) <eq-87>

记 $X tilde.op_(S_c) Y$ 表示存在从 $X$ 到 $Y$ 的连续道路 $\[ 0 \, 1 \] arrow.r S_c$。这里的下标区别于等谱记号。

#claim[#strong[定理 26　道路连通分支判据。] 对所有逐条连续、同一历史上任意两态都满足 $R$ 的历史族，$K_F arrow.r.double K_H$ 成立，当且仅当对每个两两相容的 $S$ 和每个 $c$ 均有]

#numbered("88", [$ X tilde.op_(S_c) Y quad arrow.r.double quad H \( X \) = H \( Y \) . $]) <eq-88>

#strong[必要性。] 将连接道路在零以前和一以后分别常值延拓。所得全实轴历史仍连续，任意时刻对都相容，源读数恒为 $c$。对其单元素族应用蕴含，得到两端目标相等。

#strong[充分性。] 取任一历史的像为 $S$。源守恒时整个像都在同一 $S_c$ 内，而且任意两点由两时刻间的轨道段连接。故目标在每条历史上恒定。若限定在给定态域内，直接对该域内各源等值集的道路连通分支逐一检查即可。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L143")[Paper.T26] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Components.lean#L23")[Arcs.curves\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Components.lean#L55")[Arcs.components\_iff]]

#pagebreak()

#head("13.8")[连续情形为何没有最大允许关系] <sec-13-8>

固定所要求的方向，可以单选其一，也可同时要求两者。称一个自反对称关系为安全的，若对满足该端点限制的所有连续历史族都保证所选的蕴含。以集合包含为序，最大关系须包含每个安全关系。

#claim[#strong[定理 27　最大关系的存在性。] 连续历史中，存在最大安全关系当且仅当 $d lt.eq 2$。在 $d gt.eq 3$ 时，式（88）仍是精确判据，但不能把所有安全关系合并为一个安全关系。]

#sub[证明]

对任意态 $X \, Y$，令 $Delta$ 表示所有自反对组成的对角线，定义

#numbered("89", [$ R_(X Y) = Delta union { \( X \, Y \) \, \( Y \, X \) } . $]) <eq-89>

服从这个关系的历史至多取两个值。若同时取两个不同值，则它们只能是 $X \, Y$。实轴连通，连续像连通，而两个不同的态组成的集合不连通。故这种历史必为常值，两方向都安全。Lean 中等价地对连续目标读数使用介值定理。

若有最大安全关系 $R_(*)$，它须包含每个 $R_(X Y)$。因此

#numbered("90", [$ R_(*) = union.big_(X \, Y) R_(X Y) = cal(D)_d times cal(D)_d . $]) <eq-90>

在 $d gt.eq 3$ 时，定理 17 的解析历史对每个指定方向都能反驳这个全关系的安全性。在 $d lt.eq 2$ 时，定理 12 保证全关系安全。

所以要区分两个问题。一是哪些给定限制恰好有效，二是所有有效限制能否有一个共同的最弱版本。后者依赖于是否允许跳变。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L146")[Paper.T27] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Greatest.lean#L16")[Arcs.edge\_pair] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Greatest.lean#L24")[Arcs.edge\_three] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Greatest.lean#L29")[Arcs.edge\_protects] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Greatest.lean#L51")[Arcs.greatest\_full] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Greatest.lean#L57")[Arcs.greatest\_iff]]

#pagebreak()

#head("14")[一条完整轨道上的熵刚性] <sec-14>

#claim[#strong[定理 28　完整轨道。] 设 $A \( s \)$ 在每个实时间都是同一有限维空间上的密度矩阵，且 $dot(A) \( s \) = L \( A \( s \) \)$，其中 $L$ 是一个固定的实线性算子。下列三项等价，并且任一项均推出 $G$ 恒定。]

#numbered("91", [$ E \( A \( s \) \) = upright(c o n s t) med arrow.l.r.double med upright(s p e c) thin A \( s \) = upright(c o n s t) $]) <eq-91>

#numbered("92", [$ arrow.l.r.double quad "Tr" \( P_lambda \( s \) dot(A) \( s \) \) = 0 quad \( forall s \, med lambda in upright(s p e c) thin A \( s \) \) . $]) <eq-92>

这里 $P_lambda \( s \)$ 投影到整个谱层。由第 7.2 节，尚需从熵推出谱。本文定理 18 表明 $G$ 恒定不足以反推。无须流在其他初值上保持正性。

#sub[原稿中的两种写法]

由第 4.2 节，对任一固定紧群作用，$D_2 \( sigma parallel u \) + D_2 \( A parallel sigma \) = E \( A \)$，两项均有限，包括奇异态。又 $A^(*) = A$ 对实时间求导给出 $dot(A)^(*) = dot(A)$。取共轭并循环迹得 $overline("Tr" \( P_lambda dot(A) \)) = "Tr" \( dot(A) P_lambda \) = "Tr" \( P_lambda dot(A) \)$。故检查实部为零等价于式（92）。

#sub[证明的安排]

本节和第 15--16 节证明文献 #basecite("2") 第 17 节的定理 18，补足对数分支、有限覆盖和无穷远点的细节。第 17 节让待证恒定的乘积充当参数，给出第二证。第 18 节用微分代数避开复闭路，第 19 节再把等熵时刻缩减到有有限聚点的一列。

#numbered("93", [$ H_(*) \( A \) = sum_j lambda_j ln lambda_j = \( ln 2 \) E \( A \) - ln d . $]) <eq-93>

以下使用式（93）的自然对数和，约定 $0 ln 0 = 0$。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperOrbit.lean#L22")[Paper.T28] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperOrbit.lean#L111")[Paper.T28\_source] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperOrbit.lean#L127")[Paper.T28\_compact] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperOrbit.lean#L104")[Paper.full\_trace\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LoopOrbit.lean#L18")[monodromy\_rigidity] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LoopOrbit.lean#L23")[loop\_rigidity] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/EntropyOrbit.lean#L38")[EntropyOrbit.equivalence]]

#pagebreak()

#head("14.1")[守恒的方向与适用范围] <sec-14-1>

#claim[#strong[定理 29　逐轨道的推论。] 设历史族 $Gamma$ 的每条历史都满足定理 28 的条件，允许不同历史使用不同的 $L$。则 $E$ 守恒当且仅当每条历史等谱，且 $E$ 守恒推出 $G$ 守恒。]

#numbered("94", [$ \( forall A in Gamma \) \( exists L_A \) \( forall s in bb(R) \) quad dot(A) \( s \) = L_A \( A \( s \) \) . $]) <eq-94>

#strong[证明。] 固定 $A$ 后使用定理 28，再对 $A$ 全称量化。反方向只需注意，式（3）及（93）中用到的谱和只依赖带重数的谱。整个论证没有比较两条历史在同一时刻的谱。

#sub[为什么这与第 11 节相容]

第 11 节允许任意历史，制备条件能够把一次读数的等式变成多个混合比例的等式。这里约束来自同一算子控制的整条时间曲线。对 $E$ 推出 $G$，不必再要求历史族混合封闭或最大混合态可达。

相反方向可取只含式（59）的单元素族。它自动混合封闭，始终有 $G = 1 \/ 5$，但 $E$ 变化。即使逐条等谱，也没有从中构造出对所有历史同时有效的共同幺正群。

用紧群平均 $sigma$ 写出原来的两项时，式（94）中每个时刻都可先做同一换算。即使本征投影随时间转动，和仍只依赖谱。本文没有要求两项各自保持不变。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperOrbit.lean#L34")[Paper.T29] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/EntropyOrbit.lean#L48")[EntropyOrbit.family] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/EntropyOrbit.lean#L59")[EntropyOrbit.prediction] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L78")[Paper.T17] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L86")[Paper.T18]]

#pagebreak()

#head("14.2")[对标量观测求导] <sec-14-2>

令 $V$ 为复矩阵的实向量空间。常系数方程的解为 $A \( s \) = exp \( s L \) A \( 0 \)$，故在实轴上解析。考虑下列复函数空间，复标量只作用于观测的输出。

#numbered("95", [$ cal(V) = { s mapsto b \( A \( s \) \) : b in "Hom"_(bb(R)) \( V \, bb(C) \) } . $]) <eq-95>

它有限维，其中每个函数因态集紧而有界。微分算子 $T$ 把 $b$ 对应的函数送到 $b compose L$ 对应的函数。导数的唯一性保证这个定义与 $b$ 的选择无关，且 $T$ 为复线性。

#sub[排除二阶若尔当链]

若 $f' = w f + g$ 且 $g' = w g$，固定任意 $a in bb(R)$，置 $r = 2 a - s$。乘积求导消去 $w$，得到

#numbered("96", [$ g \( s \) g \( r \) = g \( a \)^2 \, #h(1.4em) frac(d, d s) \[ f \( s \) g \( r \) \] = g \( a \)^2 . $]) <eq-96>

第二个乘积有界，常斜率只能为零，故 $g \( a \) = 0$。这对每个 $a$ 成立。令 $D = T - w I$，则 $ker D^2 = ker D$。对 $D^(m - 2) f$ 重复此结论，所有高阶核都等于一次核。

这里 $g \( a \)^2$ 是复数的普通平方。更具体地，第二个乘积等于 $f \( a \) g \( a \) + \( s - a \) g \( a \)^2$。若斜率非零，其模随 $s$ 趋于正无穷而无界。这一论证只对沿轨道实际出现的标量函数作分解，不限制 $L$ 在其他子空间上的若尔当形。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/OrbitObservations.lean#L37")[Observations.time\_operator] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/OrbitObservations.lean#L52")[Observations.bounded] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/OrbitObservations.lean#L61")[orbit\_analytic] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/BoundedChain.lean#L35")[BoundedChain.reflection] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/BoundedModes.lean#L16")[BoundedChain.no\_chain]]

#pagebreak()

#head("14.3")[频率与相位闭包] <sec-14-3>

复数域上，广义特征空间张成 $cal(V)$。上一页证明每个广义特征空间都是普通特征空间。取有限个张成该空间的本征函数。若 $f' = w f$，把 $f \( s \)$ 乘以 $exp \( - w s \)$，得到导数为零的函数。因此

#numbered("97", [$ f \( s \) = f \( 0 \) e^(w s) \, #h(1.4em) f eq.not 0 med arrow.r.double med "Re" w = 0 . $]) <eq-97>

最后一步用了正、负两个时间方向的有界性。矩阵元都是观测，故存在同一有限频率表 $omega_j in bb(R)$ 和常矩阵 $B_j$，使得

#numbered("98", [$ u \( s \)_j = e^(i omega_j s) \, #h(1.4em) A \( s \) = R \( u \( s \) \) \, quad R \( z \) = sum_j z_j B_j . $]) <eq-98>

#sub[等熵条件延伸到哪些相位]

记 $K$ 为 $u \( bb(R) \)$ 在单位环面内的闭包。它紧致，含单位元，且对逐项乘法封闭。若原轨道有 $H_(*) = c$，则

#numbered("99", [$ z in K quad arrow.r.double quad R \( z \) gt.eq 0 \, quad "Tr" R \( z \) = 1 \, quad H_(*) \( R \( z \) \) = c . $]) <eq-99>

事实上态集紧，$x ln x$ 在零处按连续性取值，谱和在态集上连续。该等值集在矩阵空间仍紧，取连续映射 $R$ 的原像即可。

闭包不必是整个环面。例如零频率的坐标永远为 $1$。我们只沿能在闭包内实现的方向移动。第 14.4--14.5 节给出这些方向的构造和逼近证明。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/BoundedModes.lean#L43")[finite\_modes] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Oscillations.lean#L15")[Phases.solution] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Oscillations.lean#L27")[pure\_frequency] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MatrixPhases.lean#L29")[Phases.expansion] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PhaseClosure.lean#L44")[joint\_compact] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MatrixPhases.lean#L64")[extend\_level]]

#pagebreak()

#head("14.4")[允许的整数方向] <sec-14-4>

频率间可能存在整数关系。对整数向量 $k$，令 $v_k \( theta \)_j = e^(i k_j theta)$。称方向 $k$ 允许，当且仅当

#numbered("100", [$ n in bb(Z)^m \, quad n dot.op omega = 0 quad arrow.r.double quad n dot.op k = 0 . $]) <eq-100>

频率生成的加法群有限生成且无挠，取其整数基 $r_1 \, dots.h \, r_ell$。在这组基下展开每个 $omega_j$，由坐标唯一性，各行 $k_alpha$ 都满足式（100），且

#numbered("101", [$ omega_j = sum_alpha k_(alpha j) r_alpha \, #h(1.4em) u \( s \) = product_alpha v_(k_alpha) \( r_alpha s \) . $]) <eq-101>

#sub[平移差有有界原函数]

给定允许方向，令 $F \( s \, theta \)$ 是有限个下列函数的复线性组合。它们相乘时向量 $n$ 相加，所以这类组合对乘法封闭。

#numbered("102", [$ exp #h(-1em) \( i \[ \( n dot.op omega \) s + \( n dot.op k \) theta \] \) \, #h(1.4em) n in bb(Z)^m . $]) <eq-102>

任取 $a \, b in bb(R)$，差 $F \( s - a \, 0 \) - F \( s \, b \)$ 有有界原函数。每一项若 $n dot.op omega = 0$ 则完全抵消，否则该项除以 $i \( n dot.op omega \)$ 就给出有界原函数。有限求和保持此性质。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/IntegralCoordinates.lean#L22")[ProductParameter.decompose] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PhaseReduction.lean#L33")[Phases.product\_form] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PhaseClosure.lean#L50")[Phases.joint\_mul] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Resonance.lean#L51")[Phases.translated] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Waves.lean#L56")[Phases.wave\_primitive]]

#pagebreak()

#head("14.5")[为何整条圆周都在闭包中] <sec-14-5>

在环面上定义正函数 $P$。它只在单位元达到最大值，且 $P \( u \( s \) v_k \( theta \) \)$ 及其整数次幂都属于上一页的有限谐波和，因为实部为一个单位复数与其逆元之和的一半。

#numbered("103", [$ P \( z \) = 1 + sum_(j = 1)^m \( 1 + "Re" z_j \) \, #h(1.4em) P \( 1 \) = 1 + 2 m . $]) <eq-103>

若 $v_k \( b \) in.not K$，则 $z mapsto P \( z v_k \( - b \) \)$ 在 $K$ 上的最大值 $r < P \( 1 \)$。取 $r < q < P \( 1 \)$。对每个 $z in K$ 可取 $u \( a \)$ 足够接近 $z$，使 $P \( z u \( - a \) \) > q$。这些开集有限覆盖 $K$，记相应时间集为 $T$。

#numbered("104", [$ sum_(a in T) P \( u \( s - a \) \)^N - \# T thin P \( u \( s \) v_k \( - b \) \)^N gt.eq q^N - \# T thin r^N . $]) <eq-104>

取 $N$ 使 $\( q \/ r \)^N > \# T$。左边有有界原函数，右边是严格正常数。对原函数实部用中值定理即矛盾。因此所有允许的 $v_k \( b \)$ 都在 $K$ 中。此论证直接证明所需的相位逼近。

式（104）左端是按 $a$ 求和的平移差，每项都适用式（102）。在一个有限覆盖中若某一项超过 $q^N$，其余项仍非负。这样得到对全部 $s$ 一致的下界，避免把某个时刻的严格不等式误当成全轴下界。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PhasePeak.lean#L52")[Phases.cover] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PeakCombination.lean#L35")[Phases.peak\_mem] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FiniteTranslates.lean#L14")[Phases.translate\_nonpos] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FiniteTranslates.lean#L28")[Phases.impossible] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PhaseReduction.lean#L15")[Phases.reaches]]

#pagebreak()

#head("14.6")[只需证明一个圆周命题] <sec-14-6>

固定 $z in K$ 和允许方向 $k$。对所有实 $theta$，$z v_k \( theta \) in K$。把 $zeta = e^(i theta)$ 作为复变量。轨道在该圆周上的限制是矩阵值洛朗多项式。

#numbered("105", [$ C \( theta \) = R \( z v_k \( theta \) \) = sum_j z_j zeta^(k_j) B_j . $]) <eq-105>

式（99）给出 $C \( theta \)$ 的态条件与恒定的 $H_(*)$。若这样的每条圆周都等谱，取 $F_n \( z \) = "Re" "Tr" \( R \( z \)^n \)$，则

#numbered("106", [$ F_n \( z v_k \( theta \) \) = F_n \( z \) \, #h(1.4em) F_n \( u \( s \) \) = F_n \( 1 \) . $]) <eq-106>

第二式由式（101）逐因子应用第一式得到。若没有非零频率，$u \( s \) = 1$，结论相同。由有限插值，全部幂和确定带重数的谱。

#sub[圆周上的局部目标]

下三页对实解析密度矩阵曲线工作。我们将圆周问题化成一个局部问题。若若干正实解析函数芽在 $bb(C) \( e^(i theta) \)$ 上代数，且 $sum f_j ln f_j$ 恒定，是否每个芽都恒定？第 15--16 节给出肯定答案。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PhaseReduction.lean#L46")[Phases.transfer] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LaurentCircle.lean#L30")[Phases.arc\_field] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LaurentCircle.lean#L55")[Phases.circle\_of] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/EntropyCircles.lean#L31")[Phases.phase\_moments] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/EntropyCircles.lean#L43")[Phases.from\_criterion]]

#pagebreak()

#head("14.7")[在同一重数类型上取聚点] <sec-14-7>

设 $C \( s \)$ 是实解析密度矩阵曲线，任意标号本征值为 $p_i \( s \)$。对每个自然数 $n$，下式是实解析函数。幂和的解析性只需厄米性和矩阵元解析，非负性在处理熵时使用。

#numbered("107", [$ m_n \( s \) = sum_i p_i \( s \)^n = "Re" "Tr" \( C \( s \)^n \) . $]) <eq-107>

#sub[同时固定零值与重合关系]

设 $S$ 是一个不可数的等熵时间集，例如整条实轴。附加有限离散标记，再把 $S$ 映到下列图像中。

#numbered("108", [$ s mapsto \( s \, p \( s \) \, { i : p_i \( s \) = 0 } \, { \( i \, j \) : p_i \( s \) = p_j \( s \) } \) . $]) <eq-108>

此图像是第二可数空间的子空间。若各点孤立，可为每个点选择只包含它的基开集，则图像至多可数，矛盾。因此存在 $a in S$ 和趋于 $a$ 的其他样本，使 $p \( s \) arrow.r x = p \( a \)$，且两个离散标记与 $a$ 的相同。

此后在这些样本上验证等式，再用解析恒等定理。聚点可以是重根点。这里没有声称任意给定聚点都有相同标记。第 19 节将另行证明任意聚点的结论。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TimeContinuation.lean#L17")[TimeContinuation.moments] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RecurringPattern.lean#L15")[Recurring.graph] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RecurringPattern.lean#L50")[Recurring.recurring] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RecurringPattern.lean#L65")[Recurring.same\_zero] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SpectralCoordinates.lean#L49")[SpectralChart.polynomials]]

#pagebreak()

#head("14.8")[重根处的解析坐标] <sec-14-8>

对 $x = p \( a \)$ 令 $B_i = { j : x_j = x_i }$。在有限个不同的 $x_j$ 上插值，再逐项积分，得到多项式 $P_i$，满足

#numbered("109", [$ P'_i \( x_j \) = frac(upright(bold(1))_({ j in B_i }), \# B_i) . $]) <eq-109>

对任意向量 $y$ 设

#numbered("110", [$ Phi_i \( y \) = y_i + sum_j \( P_i \( y_j \) - P'_i \( x_j \) y_j \) \, #h(1.4em) D Phi \( x \) = I . $]) <eq-110>

每个括号对自身变量的导数在 $x$ 消失。若 $y$ 在各块内相等，线性校正之和恰为 $y_i$，故 $Phi_i \( y \) = sum_j P_i \( y_j \)$。记 $Psi$ 为 $Phi$ 在 $x$ 附近的解析逆，令

#numbered("111", [$ f \( s \) = Psi #h(-1em) ((sum_j P_i \( p_j \( s \) \))_i) . $]) <eq-111>

式（107）使右端在 $a$ 附近解析。由局部逆的定义，$f \( a \) = x$，且第 14.7 节的样本在充分接近图像点时满足 $f \( s \) = p \( s \)$。这避免了在重根处直接反演通常的幂和映射。

具体地，对方向 $h$ 有 $\( D Phi \( x \) h \)_i = h_i + sum_j \( P'_i \( x_j \) - P'_i \( x_j \) \) h_j = h_i$。在块内维持重合的样本上，消去校正项用的是 $sum_(j in B_i) y_j \/ \# B_i = y_i$。因此可逆性在整个坐标空间成立，而由幂和读出坐标只在选定样本上使用。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SpectralCoordinates.lean#L49")[SpectralChart.polynomials] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SpectralCoordinates.lean#L85")[SpectralChart.identity\_jacobian] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LocalBranches.lean#L29")[SpectralChart.chart\_inverse] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LocalBranches.lean#L38")[SpectralChart.select]]

#pagebreak()

#head("14.9")[从局部正根回到全部谱] <sec-14-9>

把在 $a$ 附近相等的解析函数认作同一个芽。使用复值实解析芽的分式域。若子域 $B$ 包含所有矩阵元芽，则 $f_i$ 的芽在 $B$ 上代数。事实上，下式在选定样本上成立，其左端实解析，故在邻域上恒为零。

#numbered("112", [$ det \( f_i \( s \) I - C \( s \) \) = 0 . $]) <eq-112>

若 $f_i \( a \) = 0$，相同零标记给出聚集的零点，故该芽恒零。计算熵时暂把每个这样的分量换成 $1$，记所得函数为 $g_i$。两项贡献同为零，不要求这份辅助列表迹一。其余分量在一个共同邻域内严格为正。因此

#numbered("113", [$ sum_i g_i \( s \) ln g_i \( s \) = c \, #h(1.4em) g_i \( a \) > 0 . $]) <eq-113>

等式由样本和解析唯一性得到。对式（105）取 $B = bb(C) \( e^(i s) \)$。若正芽都恒定，恢复原来的零值，则样本上所有幂和恒定。每个 $m_n$ 在整条实轴解析，故在全轴恒定。有限插值恢复全部谱，包括样本外的碰撞点。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DeterminantGerm.lean#L40")[DeterminantGerm.continues] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DeterminantGerm.lean#L63")[DeterminantGerm.algebraic] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ZeroBranches.lean#L46")[SpectralChart.via\_positive] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TimeContinuation.lean#L38")[TimeContinuation.via\_criterion] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TimeContinuation.lean#L23")[TimeContinuation.continue\_spectrum]]

#pagebreak()

#head("15")[代数根与对数的解析延拓] <sec-15>

写 $z \( s \) = e^(i s)$，把式（113）的正芽重新记为 $f_i$。设每个 $f_i$ 在 $bb(C) \( z \)$ 上代数。因为 $z' \( s \) = i z \( s \) eq.not 0$，$z$ 的芽在常数域上超越。否则它在某个区间只取非零多项式的有限个根，由连续性必为常数。

#sub[每个标号一个方程]

在 $bb(C) \( z \) \[ w \]$ 中取 $f_i$ 的最小多项式 $m$。因 $f_i$ 非零，$m \( 0 \) eq.not 0$。特征零保证可分，故存在 $u \, v$ 使 $u m + v partial_w m = 1$。分别清去 $m \, u \, v$ 的分母，设 $P_i = b m$、$U = d u$、$V = e v$。于是

#numbered("114", [$ \( e U \) P_i + \( d V \) partial_w P_i = b d e eq.not 0 \, #h(1.4em) P_i \( z \, 0 \) equiv.not 0 . $]) <eq-114>

#numbered("115", [$ P_i in bb(C) \[ z \, w \] \, #h(1.4em) P_i \( z \( s \) \, f_i \( s \) \) = 0 . $]) <eq-115>

这是对 #basecite("2") 中无平方因子分解的逐根实现。相同因子可重复出现，熵和中的每个位置仍然保留。不同方程的根可以相遇，只需每个方程内部的根简单。

清分母时 $b \, d \, e$ 都是非零的 $z$ 多项式。因为分式域中的等式按芽理解，得到的无分母等式先在一个右区间成立。两边均解析，故可缩小到包含 $a$ 的双侧区间。有限多个标号取这些区间的交。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/CircleElement.lean#L30")[Monodromy.angle\_trans] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/BranchModel.lean#L14")[BranchModel.parameter\_model] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ClearBranches.lean#L51")[ClearBranches.model] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ClearBranches.lean#L27")[ClearBranches.bezout] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/BranchModel.lean#L72")[BranchModel.local\_equation]]

#pagebreak()

#head("15.1")[正则基点与局部对数] <sec-15-1>

称 $z$ 正则，若每个 $P_i \( z \, dot.op \)$ 保持次数、常数项非零且可分。记正则域为 $Omega$。从每个方程删去首项系数、常数项及式（114）右侧的零点，剩下的点都正则。因此 $bb(C) \\ Omega$ 有限，$Omega$ 开。无穷远点另行处理。

在 $a$ 附近的实区间内选 $b$，使 $z_0 = e^(i b) in Omega$，且各根方程、正性和式（113）在 $b$ 附近同时成立。有限个坏值无法覆盖一段非恒定圆弧。

#sub[把对数本身作为未知量]

#numbered("116", [$ cal(F) \( z \, ell \) = \( z \, P_i \( z \, e^ell \) \) \, #h(1.4em) det D cal(F) = e^ell partial_w P_i \( z \, e^ell \) . $]) <eq-116>

若 $P_i \( z_0 \, e^(ell_0) \) = 0$，该导数可逆。把局部全纯逆作用在 $\( z \, 0 \)$ 上，取第二分量，得到以任意指定 $ell_0$ 起始的唯一局部解 $L_i$。

#numbered("117", [$ P_i \( z \, exp L_i \( z \) \) = 0 \, #h(1.4em) L_i \( z_0 \) = ell_0 . $]) <eq-117>

局部唯一性也适用于连续解。若 $z$ 与 $ell$ 同时接近初值且满足方程，则 $\( z \, ell \)$ 落在局部逆唯一的区域，必有 $ell = L_i \( z \)$。第 15.2 节将沿路径逐点使用这一点。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RegularFiber.lean#L19")[regular\_cofinite] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RegularFiber.lean#L49")[BranchModel.simple] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/HolomorphicRoot.lean#L38")[BranchModel.invertible] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/HolomorphicRoot.lean#L64")[BranchModel.log\_chart] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/CircleElement.lean#L24")[Monodromy.angle\_avoid]]

#pagebreak()

#head("15.2")[统一邻域与任意路径的提升] <sec-15-2>

#claim[#strong[定理 30　路径提升。] 对上述有限方程族，给定连续路径 $gamma : \[ 0 \, 1 \] arrow.r Omega$ 和起点的一组根对数 $ell$。存在唯一的连续提升 $F$ 满足下式。沿途每一点附近，$F$ 由基变量的局部全纯解与 $gamma$ 复合而得。]

#numbered("118", [$ F \( 0 \) = ell \, #h(1.4em) P_i \( gamma \( t \) \, exp F_i \( t \) \) = 0 . $]) <eq-118>

#strong[统一邻域。] 在一点为每个方程的每个根选一个初始对数，使用式（117）。缩小到共同圆盘，使各方程内的指数值保持互异。根数始终等于次数，故这些分支在盘内每一点都穷尽所有根。从盘中任何点给定的对数出发，只需对相应分支加一个常整数周期。

#strong[提升。] 考虑可以从 $0$ 提升到的参数。邻近两参数间的路径落在同一圆盘，可向前拼接、向后截短。可达性局部不变，区间连通且起点可达，故终点可达。两个提升相同的参数集由局部唯一性为开，由连续性为闭，故为整个区间。同一局部唯一性给出全纯表示。

具体地，对给定参数 $t$ 先取圆盘，再取 $t$ 的一个相对开区间，使整段路径的像都留在盘内。若从较早参数已有提升，拼接处两段取值相同，闭区间上的粘贴引理给出连续性。这也涵盖两个端点，不需要路径可微。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperOrbit.lean#L42")[Paper.T30] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RootNeighborhood.lean#L50")[BranchModel.neighborhood] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RegularDisks.lean#L32")[Monodromy.Good.disk] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PathLifting.lean#L56")[Monodromy.path\_lift] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/UniquePathLift.lean#L21")[Monodromy.FollowsLog.unique] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/UniquePathLift.lean#L37")[Monodromy.FollowsLog.germs]]

#pagebreak()

#head("15.3")[延拓链与带标号的返回] <sec-15-3>

把根的顺序固定，令 $e^ell$ 表示逐项指数，$tau = 2 pi i$。全部正则对数值组成的空间是

#numbered("119", [$ cal(X) = { \( z \, ell \) : z in Omega \, med P_j \( z \, e^(ell_j) \) = 0 med \( forall j \) } . $]) <eq-119>

若两点位于同一连通开集上的同一组全纯解图像中，就允许一步相连。允许零步和有限拼接，记所得关系为 $tilde.op$。每一步都能反向走，也能同时在两端加上同一 $tau n$。

此关系恰是 $cal(X)$ 中的道路连通关系。一方面，复平面中的连通开集道路连通，逐步取图像路径即可。另一方面，任一提升路径在每一点附近都由同一张局部图给出，故沿路径的等价类局部不变。参数区间连通，两个端点就在同一类。

#sub[固定基点与一组初值]

#numbered("120", [$ cal(N) = { n in bb(Z)^r : \( z_0 \, ell^0 \) tilde.op \( z_0 \, ell^0 + tau n \) } . $]) <eq-120>

$r$ 是列表长度。闭路可能置换根。式（120）只收录逐标号复原的返回，并保留全部对数增量。

式（120）中的增量没有选择歧义。对恢复原标号的闭路，每个终点对数与起始对数之差的指数恰为 $1$，故差为某个 $tau n_i$。反过来，定义中的道路投影到底空间就是这样的闭路，且它的提升由定理 30 唯一确定。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ContinuationChain.lean#L42")[Monodromy.Chain.shift] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ReachableTuples.lean#L15")[Monodromy.along] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PathMonodromy.lean#L52")[Monodromy.chain\_iff\_joined] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PathMonodromy.lean#L56")[Monodromy.returns\_iff]]

#pagebreak()

#head("15.4")[把实熵等式变成全纯恒等式] <sec-15-4>

取 $ell_j^0 = ln f_j \( b \)$，在 $z_0 = e^(i b)$ 处使用式（117）。沿邻近实圆弧，$ln f_j \( s \)$ 和 $L_j \( z \( s \) \)$ 是相同初值的连续对数解，故相等。这里选择的是与正实根一致的实对数。

#numbered("121", [$ lambda_j \( z \) = e^(L_j \( z \)) \, #h(1.4em) cal(H)_L \( z \) = sum_j e^(L_j \( z \)) L_j \( z \) . $]) <eq-121>

$cal(H)_L$ 全纯，在圆弧上由式（113）等于 $c$。由于 $z' \( b \) eq.not 0$，弧上异于基点的点向基点聚集。复恒等定理给出邻域恒等式

#numbered("122", [$ cal(H)_L \( z \) equiv c quad \( z upright(" near ") z_0 \) . $]) <eq-122>

#sub[为何常数可沿链传递]

在交接点，两组具有相同对数值的解由局部唯一性具有相同的芽。因此等式先在下一张图的一小块上成立，再由连通性和恒等定理扩展到整张图。对有限链归纳，$c$ 在每个可达的终点都是局部恒等式的值。

实圆弧上使用的恒等定理只要求聚点在全纯域内部。它并不要求弧本身有复内点。延拓后等式中的对数始终随解移动，在其他图上重新取主值会丢掉式（120）记录的信息。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RealSheet.lean#L14")[ProductParameter.enter] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/CircleElement.lean#L15")[Monodromy.angle\_separate] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RegularStart.lean#L58")[ProductParameter.extend] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/CircleProducts.lean#L16")[Monodromy.positive\_arc] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/EntropyPeriod.lean#L44")[Monodromy.Chain.entropic]]

#pagebreak()

#head("15.5")[返回周期给出的约束] <sec-15-5>

#claim[#strong[定理 31　返回与乘积。] 在正则基点给定对数解芽。若式（122）成立，则每个 $n in cal(N)$ 都给出式（123）。对任意与全部返回周期正交的整数向量 $k$，式（124）的乘积在所有可达点取同一值。后一结论只需上述正则代数方程族和正交条件。]

#numbered("123", [$ sum_j n_j lambda_j \( z \) = 0 quad \( n in cal(N) \, med z upright(" near ") z_0 \) . $]) <eq-123>

返回的解芽等于 $L + tau n$，因为两者在基点具有相同对数值。式（122）相减后除以 $tau$ 即得式（123）。所有关系在同一小圆盘成立。先选各 $L_j$ 全纯的共同圆盘，再对每个 $n$ 用恒等定理。

#numbered("124", [$ H_k \( ell \) = sum_j k_j ell_j \, #h(1.4em) M_k \( w \) = product_j w_j^(k_j) \, quad M_k \( e^ell \) = e^(H_k \( ell \)) . $]) <eq-124>

若同一 $z$ 上两个可达对数 $ell \, m$ 的指数值相同，写 $ell = m + tau n$。沿第一条链去，再沿平移了 $tau n$ 的第二条链反向返回，得到 $n in cal(N)$。所以 $H_k \( ell \) - H_k \( m \) = tau thin k dot.op n = 0$。乘积恒定还需第 16 节的论证。

#fig("figures/returns.svg", alt:"两条对数提升经平移和反向构成带标号的返回")

#cap[图 5　两条链 $gamma_1 \, gamma_2$ 从同一初值出发（A）。将第二条链平移后反向拼接（B），终点的对数增量为 $tau n$。虚线表示平移。]

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperOrbit.lean#L51")[Paper.T31] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/EntropyPeriod.lean#L56")[Monodromy.period\_relation] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ContinuationChain.lean#L65")[Monodromy.agree\_height] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ClosedProducts.lean#L42")[Monodromy.on\_chain] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PeriodSpace.lean#L31")[Monodromy.simultaneous\_relations]]

#pagebreak()

#head("15.6")[凸参数域上的单值延拓] <sec-15-6>

为处理穿孔圆盘，还要沿全纯映射 $Z : U arrow.r Omega$ 同时提升一片参数域。设 $U subset bb(C)$ 开且凸，$s_0 in U$。固定一个方程 $P$ 和一个合法初值 $ell$。我们证明存在单值全纯函数满足

#numbered("125", [$ P \( Z \( s \) \, e^(L \( s \)) \) = 0 quad \( s in U \) \, #h(1.4em) L \( s_0 \) = ell . $]) <eq-125>

#sub[沿线段拼接]

对 $x in U$ 和 $t in \[ 0 \, 1 \]$ 记 $F \( t \) = \( 1 - t \) s_0 + t x$。令 $Q \( t \)$ 表示在同时含 $s_0 \, F \( t \)$ 的某个凸开子域上已有解。由统一局部图，$Q \( 0 \)$ 成立。在 $F \( t \)$ 周围取小凸开集 $W$，使 $Z \( W \)$ 落入一张统一图。

若 $Q \( t \)$ 的解定义在 $V$ 上，对 $F \( t' \) in W$，从 $F \( t \)$ 延伸到 $W$。两解在凸交集上一致。若 $t' lt.eq t$，新线段在凸集 $V$ 内。若 $t' > t$，则新增的 $F \( \[ t \, t' \] \)$ 在凸集 $W$ 内。故整条线段在 $V union W$ 内，由紧性可在并集内取线段的凸开加厚。因此 $Q \( t' \)$ 成立。交换两点得反向，连通性给出 $Q \( 1 \)$。

其中凸开加厚可以这样取。紧线段到开集补集的距离有正下界，取更小半径的开球与线段作闵可夫斯基和。若补集为空，可用任意正半径。这样保证返回起点比较两解时交集仍连通。

不同终点的解在交集上都以同一初值起步，故相合，拼成式（125）。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LogSection.lean#L26")[Monodromy.uniform] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ConvexTubes.lean#L18")[Monodromy.thicken] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ConvexTubes.lean#L37")[Monodromy.slide] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ConvexTubes.lean#L50")[Monodromy.radial] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ConvexLift.lean#L16")[Monodromy.lift\_convex]]

#pagebreak()

#head("15.7")[可达根组的有限枚举] <sec-15-7>

对正则点 $z$，只计从初值能到达的有序指数值组，记

#numbered("126", [$ cal(A)_z = { e^ell : \( z_0 \, ell^0 \) tilde.op \( z \, ell \) } \, #h(1.4em) \# cal(A)_z lt.eq product_i deg_w P_i . $]) <eq-126>

对式（125）的 $Z$，取 $J = cal(A)_(Z \( s_0 \))$。对每个 $j in J$ 选一组可达对数作初值，再逐项提升到整个 $U$，得 $L_(j i) \( s \)$。定义

#numbered("127", [$ j mapsto \( exp L_(j i) \( s \) \)_i in cal(A)_(Z \( s \)) . $]) <eq-127>

式（127）的像确实可达。连接 $s_0$ 与 $s$ 的线段在 $U$ 内，它在 $Z$ 和这组对数下的像是 $cal(X)$ 中一条连续道路。与原来的可达道路拼接即可。

#sub[这是双射]

若两个像相同，在 $s$ 处的对数逐项相差整数周期。平移其中一组对数后，解在该点吻合。局部唯一性及恒等定理给出全域指数值吻合，特别在 $s_0$ 处相同。故式（127）单射。

从 $s$ 反向构造同样的单射。两有限集等势，原单射必满。这一步排除了沿参数域继续时遗漏分支的可能，并不要求在整个 $Omega$ 上预设单值枚举。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ReachableTuples.lean#L43")[Monodromy.accessible\_finite] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TupleEnumeration.lean#L37")[Monodromy.Region.frame] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TupleEnumeration.lean#L45")[Monodromy.Frame.reached] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TupleEnumeration.lean#L56")[Monodromy.Frame.inj] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TupleEnumeration.lean#L65")[Monodromy.Frame.bij]]

#pagebreak()

#head("15.8")[消去分支标号的首一多项式] <sec-15-8>

固定整数向量 $k$，对每个正则点构造首一多项式。乘积索引是可达的有序根组。不同根组若给出相同的乘积，多项式中的对应因子仍各自保留。

#numbered("128", [$ Q_z \( X \) = product_(w in cal(A)_z) \( X - M_k \( w \) \) . $]) <eq-128>

令 $xi in bb(C)$ 任意，先研究标量函数 $N_xi \( z \) = Q_z \( xi \)$。在任意凸参数域上，令 $H_j \( s \) = sum_i k_i L_(j i) \( s \)$。式（127）的双射给出

#numbered("129", [$ N_xi \( Z \( s \) \) = product_(j in J) \( xi - exp H_j \( s \) \) . $]) <eq-129>

每个因子都全纯。在正则点附近取 $Z$ 为小圆盘上的恒等映射，就证明了 $N_xi$ 在 $Omega$ 上单值全纯。没有使用根的全局排序，也没有除以可能为零的 $xi - M_k \( w \)$。

#sub[剩下的问题]

从现在起要求 $k dot.op n = 0$ 对每个 $n in cal(N)$ 成立。我们将证明 $N_xi$ 在每个删去点及无穷远都有有限极限。因此它是常数。对每个 $xi$ 重复即可得到整个多项式恒定。

若某点没有可达标号，式（128）取空积 $1$ 也有定义。在基点至少存在初始根组。后文的延拓对空积同样成立，因而无需另作全域连通性假设。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ReachablePolynomial.lean#L27")[Monodromy.monic\_branches] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ReachablePolynomial.lean#L34")[Monodromy.vanishes] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ReachablePolynomial.lean#L44")[Monodromy.Frame.formula] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ReachablePolynomial.lean#L52")[Monodromy.analytic\_value]]

#pagebreak()

#head("16")[穿孔圆盘与有限次绕行] <sec-16>

令 $u$ 表示穿孔局部坐标。用 $alpha \( u \) = z_(*) + u$ 处理有限点 $z_(*)$，用 $alpha \( u \) = 1 \/ u$ 处理无穷远。两者在零点亚纯。例外点有限，故可取实数 $R$，使下列映射全纯且值均正则。

#numbered("130", [$ Z \( s \) = alpha \( e^s \) \, #h(1.4em) s in D_R = { s in bb(C) : "Re" s < R } . $]) <eq-130>

这里的 $s$ 是复参数。用式（129）在 $D_R$ 枚举，先固定其中一个标号，省去该标号。写 $w_i \( s \) = exp L_i \( s \)$，$H \( s \) = sum_i k_i L_i \( s \)$。固定 $s_(*)$，所有 $s_(*) + m tau$ 对应同一个 $Z$ 值，$m = 0 \, 1 \, dots.h$。由式（126）必有两次指数值组相同，圈数相差 $q > 0$。

#numbered("131", [$ w_i \( s + q tau \) = w_i \( s \) \, #h(1.4em) H \( s + q tau \) = H \( s \) . $]) <eq-131>

第一式在一个点成立，在该点按周期调整对数后由唯一性延伸到整个半平面。第二式由第 15.5 节末的比较得到，因为两端均可达。整数 $q$ 可依赖所选的根组，逐组处理即可。

更明确地，设重复出现在 $m_1 < m_2$。比较半平面上的两个解 $L_i \( s \)$ 和 $L_i \( s + q tau \)$，其中 $q = m_2 - m_1$。它们是同一方程的解，在 $s_(*) + m_1 tau$ 处指数相同。将第二个解减去该点的常数周期差后，局部唯一性给出一块开集上的相等，再由全纯唯一性延伸。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LogOrder.lean#L15")[Monodromy.small\_exp] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FiniteReturn.lean#L55")[Monodromy.first\_return] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FiniteReturn.lean#L74")[Monodromy.height\_repeats] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SphereExtension.lean#L41")[Monodromy.finite\_center] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SphereExtension.lean#L56")[Monodromy.infinite\_center]]

#pagebreak()

#head("16.1")[用幂映射消去多值性] <sec-16-1>

在局部作 $u = v^q$，取 $0 < \| v \| < exp \( R \/ q \)$。若 $F$ 是在 $D_R$ 上全纯且具有周期 $q tau$ 的函数，对每个 $v$ 任选一个对数，定义

#numbered("132", [$ hat(F) \( v \) = F \( q log v \) \, #h(1.4em) hat(F) \( e^s \) = F \( q s \) . $]) <eq-132>

因两个对数相差 $tau$ 的整数倍，取值与选择无关。为证明全纯性，在任意 $v_0 eq.not 0$ 附近取 $log \( v \/ v_0 \) + log v_0$，第一项只在 $1$ 附近使用。这给出局部全纯表示，即使 $v_0$ 落在主值对数的割线上。

#sub[下降后的根与乘积]

#numbered("133", [$ P_i \( alpha \( v^q \) \, hat(w)_i \( v \) \) = 0 \, #h(1.4em) F_k \( v \) = product_i hat(w)_i \( v \)^(k_i) = exp hat(H) \( v \) . $]) <eq-133>

式（131）适用于 $w_i$ 和 $H$。因此式（133）中各根单值全纯且非零，乘积也有单值全纯对数。此时尚未证明中心可去，必须先控制根在中心的增长。

这里降到穿孔盘的是每个 $w_i$ 和加权和 $H$。各 $L_i$ 本身绕行 $q$ 次后仍可能增加非零周期。后续证明只需要乘积的一个单值对数，无需各个根在穿孔盘上都有单值对数。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PowerDescent.lean#L15")[Monodromy.local\_log] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PowerDescent.lean#L34")[Monodromy.Repeats.on\_exp] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PowerDescent.lean#L64")[Monodromy.Repeats.holomorphic] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PunctureUnit.lean#L16")[Monodromy.root\_after\_power]]

#pagebreak()

#head("16.2")[由根界排除本性奇点] <sec-16-2>

固定一个方程 $p_v \( w \) = P_i \( alpha \( v^q \) \, w \) = sum_(j = 0)^d a_j \( v \) w^j$，此页的 $d$ 表示该方程的次数。系数在 $0$ 亚纯，且正则性保证 $a_d \( v \)$ 在穿孔盘非零。令 $b_j = a_j \/ a_d$。柯西根界给出

#numbered("134", [$ \| hat(w)_i \( v \) \| lt.eq 1 + max_(0 lt.eq j < d) \| b_j \( v \) \| . $]) <eq-134>

例如，当根模 $r > 1$ 时，若 $B = max_j \| b_j \|$ 只取低次项，则 $r^d lt.eq B \( r^d - 1 \) \/ \( r - 1 \)$，即得此界。每个 $b_j$ 乘以某个非负整数幂后可解析延拓。取 $M$ 严格大于所有这些指数及零。

#numbered("135", [$ v^M b_j \( v \) arrow.r 0 quad \( j < d \) \, #h(1.4em) v^M hat(w)_i \( v \) arrow.r 0 . $]) <eq-135>

第二个极限由式（134）得到。令缩放根在中心取零，连续性与穿孔域上的全纯性给出可去奇点。因此每个 $hat(w)_i$ 在零点亚纯。整数幂和有限乘积保留亚纯性，故 $F_k$ 亚纯，且在穿孔盘从不为零。

逐点的估计可直接核对。给定 $epsilon > 0$，同时令 $\| v^M \|$ 和所有 $\| v^M b_j \( v \) \|$ 小于 $epsilon \/ 3$。式（134）给出 $\| v^M hat(w)_i \( v \) \| lt.eq 2 epsilon \/ 3$。全过程只在 $v eq.not 0$ 处要求多项式保持次数。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ScaledCauchy.lean#L43")[Monodromy.common\_exponent] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ScaledCauchy.lean#L16")[Monodromy.scaled\_cauchy] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MeromorphicRoots.lean#L14")[Monodromy.root\_limit] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MeromorphicRoots.lean#L39")[Monodromy.meromorphic\_root] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MeromorphicRoots.lean#L64")[Monodromy.algebraic\_pole]]

#pagebreak()

#head("16.3")[一次绕行如何决定零极阶] <sec-16-3>

非零亚纯芽有唯一整数阶 $m$。写 $F_k \( v \) = v^m g \( v \)$，其中 $g$ 在零点全纯，$g \( 0 \) eq.not 0$。正阶对应零点，负阶对应极点。在小圆盘内可取 $g$ 的全纯对数 $h$，例如先在 $1$ 附近对 $g \( v \) \/ g \( 0 \)$ 取对数。

#numbered("136", [$ exp H \( q s \) = F_k \( e^s \) = exp \( m s + h \( e^s \) \) . $]) <eq-136>

式（136）在充分靠左的半平面成立。两边的指数之差 $D \( s \) = H \( q s \) - m s - h \( e^s \)$ 连续，取值于离散集 $tau bb(Z)$，故为常数。现在比较 $s$ 和 $s + tau$。

#numbered("137", [$ 0 = D \( s + tau \) - D \( s \) = - m tau \, #h(1.4em) m = 0 . $]) <eq-137>

这里使用的是 $H$ 本身在式（131）中的周期。若只知道 $exp H$ 有周期，就无法排除非零的 $m$。由 $tau eq.not 0$ 可知 $F_k$ 在覆盖的中心延拓为全纯函数，且值有限、非零。

这个计算也说明为什么去程与回程不会留下额外项。第 15.5 节已将两条到达同一根组的道路拼成逐标号返回。加权对数在这两条道路的终点完全相等，于是式（137）只剩局部的整数阶。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LogOrder.lean#L22")[Monodromy.exp\_constant] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LogOrder.lean#L50")[Monodromy.order\_zero] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PunctureUnit.lean#L34")[Monodromy.unit\_after\_power] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PunctureUnit.lean#L52")[Monodromy.covered\_unit]]

#pagebreak()

#head("16.4")[从覆盖回到原坐标] <sec-16-4>

每个枚举标号 $j$ 可有自己的 $q_j$ 和延拓函数 $g_j$。为在同一个 $u$ 上比较它们，逐点选取一个 $log u$，置

#numbered("138", [$ v_j \( u \) = exp #h(-1em) \( \( log u \) \/ q_j \) \, #h(1.4em) \| v_j \( u \) \| = \| u \|^(1 \/ q_j) . $]) <eq-138>

每个 $v_j \( u \)$ 在穿孔域内非零，且当 $u arrow.r 0$ 时趋零。由式（132）选 $s = \( log u \) \/ q_j$，得到

#numbered("139", [$ exp H_j \( log u \) = g_j \( v_j \( u \) \) med arrow.r med g_j \( 0 \) eq.not 0 . $]) <eq-139>

这一步只用模长趋零，不把选根函数视作一个全局全纯分支。把式（139）代入式（129），有限乘积逐项取极限，得到

#numbered("140", [$ N_xi \( alpha \( u \) \) med arrow.r med product_(j in J) \( xi - g_j \( 0 \) \) . $]) <eq-140>

左边与枚举无关。取 $alpha \( u \) = z_(*) + u$ 得全部有限点的去心极限，取 $alpha \( u \) = u^(- 1)$ 得无穷远的极限。

此处 $log u$ 必须对这次枚举中的所有 $j$ 统一选取，才能直接使用式（129）。不同的选择可能重新排列因子，却不会改变乘积。即使各 $q_j$ 不同，每个因子的极限都沿同一个 $u arrow.r 0$ 求得，有限个邻域即可同时控制它们。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/BranchLimits.lean#L16")[Monodromy.pickRoot\_limit] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/BranchLimits.lean#L34")[Monodromy.from\_cover] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/BranchLimits.lean#L51")[Monodromy.puncture\_limit] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SphereExtension.lean#L56")[Monodromy.infinite\_center]]

#pagebreak()

#head("16.5")[球面延拓与乘积恒定] <sec-16-5>

令 $tilde(N)_xi$ 在每个有限点取式（140）的去心极限。在正则点这与原值一致。在例外点，附近除该点外全是正则点，所以 $tilde(N)_xi$ 连续且去心全纯，奇点可去。这样得到一个整函数。

它在无穷远有有限极限，因而在一个大圆盘外有界，在盘内由紧性有界。由刘维尔定理它为常数。对所有 $xi$ 应用此结论，复数域无限，故

#numbered("141", [$ N_xi \( z \) = N_xi \( z_0 \) quad \( forall xi \) \, #h(1.4em) Q_z = Q_(z_0) quad \( z in Omega \) . $]) <eq-141>

#sub[回到每一个乘积]

$Q_(z_0)$ 首一且非零，其根集有限。每条可达延拓链上，$M_k$ 是每张图上的连续函数，其值都在这一固定根集中。每张图连通，故其上乘积恒定，交接点又固定了下一张图上的值。因此

#numbered("142", [$ \( z_0 \, ell^0 \) tilde.op \( z \, ell \) med arrow.r.double med M_k \( e^ell \) = M_k \( e^(ell^0) \) . $]) <eq-142>

这就完成了定理 31。没有在删去点预先假设某个根全纯。

由此也可核对 #basecite("2") 所用的系数说法。对任意正则 $z$，多项式差 $Q_z - Q_(z_0)$ 在每个 $xi$ 都为零，若它非零则只能有有限个根。故各系数分别相等。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SphereExtension.lean#L14")[Monodromy.sphere] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SphereExtension.lean#L69")[Monodromy.value\_constant] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ClosedProducts.lean#L17")[Monodromy.branchPoly\_constant] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ClosedProducts.lean#L21")[Monodromy.finite\_choices] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ClosedProducts.lean#L42")[Monodromy.on\_chain]]

#pagebreak()

#head("16.6")[正交补的整数坐标] <sec-16-6>

记 $W = "span"_(bb(R)) cal(N)$，内积取普通实点积。用 $K_(bb(Z))$ 记式（124）允许的整数指数集。我们需要下式第二个等号。

#numbered("143", [$ K_(bb(Z)) = bb(Z)^r inter W^perp \, #h(1.4em) W^perp = "span"_(bb(R)) K_(bb(Z)) . $]) <eq-143>

任取 $x in W^perp$。在由 $x_i$ 生成的实数加法子群中取整数基 $r_j$，将 $x_i = sum_j k_(j i) r_j$ 代入每个返回关系。于是

#numbered("144", [$ 0 = n dot.op x = sum_j \( n dot.op k_j \) r_j quad \( n in cal(N) \) . $]) <eq-144>

系数 $n dot.op k_j$ 为整数，只能逐项为零。故 $x$ 是 $K_(bb(Z))$ 中向量的实线性组合。反包含显然。从生成集中取极大无关组即得有限的实基，其向量具有整数坐标。无需断言它生成整个整数格。

还有 $\( W^perp \)^perp = W$。若 $v in.not W$，取在 $W$ 上为零、在 $v$ 上非零的线性泛函。它在标准基上的值组成一个与 $W$ 正交、却不与 $v$ 正交的向量，证明了反包含。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/IntegralOrthogonal.lean#L39")[IntegralSpace.orthogonality] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/IntegralOrthogonal.lean#L58")[IntegralSpace.lattice] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/IntegralOrthogonal.lean#L68")[IntegralSpace.integral\_span] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/IntegralOrthogonal.lean#L86")[IntegralSpace.finite\_basis] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PeriodPairing.lean#L16")[IntegralSpace.twice]]

#pagebreak()

#head("16.7")[严格单调性逐项固定正根] <sec-16-7>

在基点的一张共同图上比较两组正实根 $x \, y$。由式（123），$x \, y in W^perp$。取第 16.6 节中具有整数坐标的实基。由式（142），基向量对应的每个乘积在两点相同。取实对数，得

#numbered("145", [$ sum_i k_i \( ln x_i - ln y_i \) = 0 quad \( k in K_(bb(Z)) \) . $]) <eq-145>

式（145）对所有允许的整数指数都成立。由式（143）及双重正交补，$ln x - ln y in W$，而 $x - y in W^perp$。因此

#numbered("146", [$ sum_i \( x_i - y_i \) \( ln x_i - ln y_i \) = 0 . $]) <eq-146>

对数在正半轴上严格递增，所以每个非负项都为零，逐项有 $x_i = y_i$。这里使用两点间的等式，不必对特征值求导，也不需要任何给定的最小谱隙。

#sub[重数的作用]

即使某几个位置始终相同，也逐项计入式（146）。在式（113）中暂替零值的常数 $1$ 只贡献零。

两种正交性来自不同步骤。式（123）依靠熵的恒等式，限制的是根的线性组合。式（145）依靠代数分支在穿孔点处的行为，限制的是对数差。将两者对同一对正根组使用才得到式（146）。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PeriodSpace.lean#L41")[Monodromy.simultaneous\_products] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PeriodSpace.lean#L51")[Monodromy.real\_perp] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PeriodPairing.lean#L35")[IntegralSpace.log\_difference] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/StrictLogPairing.lean#L22")[Monodromy.strict\_pairing] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PeriodSpace.lean#L60")[Monodromy.positive\_points]]

#pagebreak()

#head("16.8")[从圆弧返回物理时间] <sec-16-8>

在第 15.1 节选取的 $b$ 附近，$f_i \( s \) = exp L_i \( e^(i s) \) > 0$。取式（146）的一端为基点的根组，另一端沿实弧变化，就得到 $f_i \( s \) = f_i \( b \)$。在最初包含 $a \, b$ 的连通实区间上，每个 $f_i$ 解析，故

#numbered("147", [$ f_i \( s \) = f_i \( a \) quad \( s upright(" near ") a \) . $]) <eq-147>

#sub[三个不同的延拓步骤]

第一步仅在正则复域中延拓带标号的对数，利用返回的增量。第二步在每个穿孔点的幂覆盖上控制乘积，在原坐标上延拓式（128）的取值。第三步在实时间上延拓的是原矩阵的迹矩。三者的对象和适用域各不相同。

第 14.9 节由式（147）恢复整条圆周的谱。第 14.6 节再把各圆周结论合并，得到原轨道每个 $m_n$ 恒定。故带重数的谱恒定。由式（5）、（93）和第 7.2 节，定理 28 与定理 29 成立。

以下两种证明各自从同一动力学假设出发。第 17 节保留圆周约化，第 18 节直接使用原轨道的有限频率。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MonodromyRigidity.lean#L16")[Monodromy.rigidity] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/CircleProducts.lean#L16")[Monodromy.positive\_arc] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RegularStart.lean#L39")[ProductParameter.travel] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LaurentCircle.lean#L55")[Phases.circle\_of] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LoopOrbit.lean#L18")[Phases.monodromy\_rigidity] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperOrbit.lean#L22")[Paper.T28]]

#pagebreak()

#head("17")[以乘积为参数的第二种证明] <sec-17>

#claim[#strong[定理 32　单参数代数芽。] 设 $f_i$ 在 $a$ 附近实解析且 $f_i \( a \) > 0$，其芽 $x_i$ 均在同一个 $bb(C) \( z \)$ 上代数，$z$ 为复值实解析芽分式域中的任意元素。若 $sum_i f_i ln f_i$ 在趋于 $a$ 的不同时间取同一值，则每个 $f_i$ 在 $a$ 附近恒定。]

记 $D$ 为对实时间求导。解析唯一性先给出局部熵恒等式。取整数向量 $k$ 满足下式，其中等号按芽解释。

#numbered("148", [$ sum_i n_i x_i = 0 med arrow.r.double med k dot.op n = 0 quad \( n in bb(Z)^r \) \, #h(1.4em) h = product_i x_i^(k_i) . $]) <eq-148>

若 $D h eq.not 0$，则 $h$ 在 $bb(C)$ 上超越，因为求导在常数的代数扩张上为零。另一方面 $h$ 在 $bb(C) \( z \)$ 上代数。清分母给出 $h \, z$ 的非零二元关系。交换变量后，$h$ 超越保证所得关于 $z$ 的方程仍非零。

#numbered("149", [$ z upright(" algebraic over ") bb(C) \( h \) quad arrow.r.double quad x_i upright(" algebraic over ") bb(C) \( h \) . $]) <eq-149>

若 $z$ 本来就在 $bb(C)$ 上代数，则 $x_i$ 也在常数域上代数，由第 18.2 节的可分性计算立即得到 $D x_i = 0$。这也说明定理 32 不必把 $z$ 非恒定列为额外前提。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperOrbit.lean#L60")[Paper.T32] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ConstantProducts.lean#L65")[ProductParameter.constant\_product] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ProductParameter.lean#L16")[ProductParameter.exchange] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LoopFisher.lean#L51")[ProductParameter.rigidity] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LoopOrbit.lean#L23")[Phases.loop\_rigidity]]

#pagebreak()

#head("17.1")[选取整条正则圆周] <sec-17-1>

用 $h$ 代替第 15 节的角参数重新构造方程族，以 $w$ 表示新基变量。由式（114）只有有限多个坏值，故只有有限多个坏半径。实函数 $h \( s \) = product f_i \( s \)^(k_i)$ 正且解析，在所选区间上不恒定。可在 $a$ 附近选 $b$ 使根方程成立，并使

#numbered("150", [$ w_0 = h \( b \) > 0 \, #h(1.4em) { w : \| w \| = w_0 } subset Omega . $]) <eq-150>

在 $w_0$ 选择与实对数相符的 $L_i$。非恒定解析函数 $h \( s \) - h \( b \)$ 的零点孤立，所以沿 $h \( s \)$ 的等式给出复邻域恒等式，无需 $h' \( b \) eq.not 0$。

#numbered("151", [$ sum_i e^(L_i) L_i = c \, #h(1.4em) exp (sum_i k_i L_i \( w \)) = w . $]) <eq-151>

若新坐标中 $sum n_i e^(L_i) = 0$ 作为芽成立，沿 $w = h \( s \)$ 拉回 $b$，再在连通实区间上传回 $a$，得到式（148）的前提，故 $k dot.op n = 0$。把这个对全部整数关系的条件与式（151）一起保存在每张图上。

选点时只对实数 $h \( s \) > 0$ 排除有限多个模长。若没有这样的 $b$，则区间的连续像包含在一个有限集中，连通性使 $h$ 在该区间为常数，与 $D h eq.not 0$ 矛盾。式（149）只要求代数关系，整个换参过程无需把旧参数 $z$ 写成 $w$ 的单值函数。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RegularStart.lean#L26")[ProductParameter.avoid] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RegularStart.lean#L33")[ProductParameter.ordinary] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RegularStart.lean#L46")[ProductParameter.accumulate] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RealSheet.lean#L35")[ProductParameter.from\_real] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ClosedLoop.lean#L31")[LogPeriods.circles]]

#pagebreak()

#head("17.2")[固定基点只有有限个加权对数值] <sec-17-2>

称一组局部解符合要求，若根方程、式（151）和上一页的整数关系条件都成立。沿一张连通图，根方程与式（151）向前延伸。对终点的每条新关系，用恒等定理先传回起点，便知它也被 $k$ 消去。这个反向步骤保证完整条件可随图传递。

#numbered("152", [$ cal(V)_w = { sum_i k_i L_i \( w \) : L upright(" admissible at ") w } . $]) <eq-152>

在正则点，若两组解的指数值逐项相等，则对数芽差为 $tau n$。相减两式熵恒等式得到关系 $sum_i n_i e^(L_i) = 0$，故两个加权对数相同。因此 $cal(V)_w$ 的不同元素对应不同的有序根组，它必为有限集。

#sub[改在对数平面上传递]

若 $v in cal(V)_(exp v)$，选给出该值的解。在 $v$ 附近两函数 $sum k_i L_i \( exp u \)$ 与 $u$ 的指数相同，且初值相同，因此相等。利用统一局部图可在两点间正反传递。于是命题 $u in cal(V)_(exp u)$ 在正则原像中局部不变。

具体地，先在 $exp v$ 附近选一张对任意对数初值适用的图，再取 $v$ 的小圆盘使其指数像落在该图内。沿这同一个小圆盘反向传递也成立。因此局部不变性同时覆盖命题为真和为假的点。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LogPeriods.lean#L45")[LogPeriods.periods] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LogPeriods.lean#L72")[LogPeriods.return\_value] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LogPeriods.lean#L81")[LogPeriods.finite\_heights] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SheetContinuation.lean#L46")[LogPeriods.propagate] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/HeightTransport.lean#L58")[LogPeriods.local\_transport]]

#pagebreak()

#head("17.3")[无限多次绕行与导数平方和] <sec-17-3>

由式（151）取 $v in cal(V)_(w_0)$，则 $e^v = w_0$。路径 $u \( t \) = v + t tau$ 的指数始终在式（150）的圆周上。由局部不变性和实轴连通性，$u \( t \) in cal(V)_(exp u \( t \))$ 对所有实数成立，从而

#numbered("153", [$ { v + m tau : m in bb(Z) } subset.eq cal(V)_(w_0) . $]) <eq-153>

左边无限，矛盾。故每个满足式（148）的 $k$ 都有 $D h = 0$。现在取由 $x_i$ 生成的加法群的整数基 $r_j$，写 $x_i = sum_j k_(j i) r_j$。各行 $k_j$ 满足式（148）。对相应乘积取对数导数，得

#numbered("154", [$ sum_i k_(j i) frac(D x_i, x_i) = 0 \, #h(1.4em) sum_i frac(\( D x_i \)^2, x_i) = 0 . $]) <eq-154>

第二式是第一式乘 $D r_j$ 再按 $j$ 求和。回到正实函数，每项非负，故在一个小开区间上各导数为零。由解析唯一性各芽恒定。定理 32 得证。代回第 14.9 节即可再次得到定理 28。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ClosedLoop.lean#L16")[LogPeriods.path] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ClosedLoop.lean#L44")[LogPeriods.loop] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ConstantProducts.lean#L65")[ProductParameter.constant\_product] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LoopFisher.lean#L32")[ProductParameter.fisher] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GermRigidity.lean#L36")[Germs.positive\_rigidity]]

#pagebreak()

#head("18")[原时间上的微分代数证明] <sec-18>

#claim[#strong[定理 33　不可数采样。] 在定理 28 的假设下，若 $E \( A \( s \) \)$ 在某个不可数时间集上取同一值，则整条轨道等谱。等价地，若谱随时间变化，每个熵水平集至多可数。]

在这个不可数集合中，先按第 14.7 节选出重合与零标记都保持的聚点 $a$。回到第 14.2 节的观测空间。取求导算子的本征基，令 $S_0$ 为这些本征函数在 $a$ 的芽所成的有限集。记 $D$ 为时间导数。各矩阵元芽在域 $B$ 中，且

#numbered("155", [$ B = bb(C) \( S_0 \) \, #h(1.4em) D z = w_z z \, quad w_z in bb(C) quad \( z in S_0 \) . $]) <eq-155>

对原曲线 $C = A$ 直接应用第 14.8--14.9 节。令 $x_i$ 是式（113）中正函数的芽，$ell_i$ 是相应的实对数芽，则

#numbered("156", [$ \[ B \( x_1 \, dots.h \, x_d \) : B \] < oo \, #h(1.4em) sum_i x_i ell_i = c . $]) <eq-156>

下面从这两个条件导出式（154）的平方和恒等式。各频率可以有任意整数关系。论证无需相位逼近或复闭路。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperOrbit.lean#L65")[Paper.T33] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/EntropyOrbit.lean#L16")[EntropyOrbit.uncountable] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/EntropyOrbit.lean#L32")[EntropyOrbit.fibers] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/OrbitModes.lean#L59")[Observations.matrix\_modes] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GermRigidity.lean#L51")[Germs.rigidity]]

#pagebreak()

#head("18.1")[解析分式与常数域] <sec-18-1>

为交代式（156）的环境，令 $F$ 为在 $a$ 实解析的复值函数之商的右芽。分母在某个 $\( a \, a + epsilon \)$ 上处处非零。两个代表相等指缩短这个区间后逐点相等。

#numbered("157", [$ F = { \[ p \/ q \]_(a +) : p \, q upright(" analytic at ") a \, med \[ q \]_(a +) eq.not 0 } . $]) <eq-157>

非零分子芽同样只有孤立的零点，故可交换分子与分母取逆。和、积与导数仍为解析分式。两个代表在开区间上相等，导数也在该区间相等，所以 $D$ 良定。若导数芽为零，代表在一个右区间上导数为零，由中值定理恒定。于是

#numbered("158", [$ ker \( D : F arrow.r F \) = bb(C) \, #h(1.4em) D ell_i = D x_i \/ x_i . $]) <eq-158>

对在 $a$ 解析的代表，右芽相等由解析唯一性提升为双侧邻域相等。这样即可在右芽中运算，最后得到原曲线的双侧结论。

允许分母在 $a$ 处消失很重要。例如 $1 \/ \( t - a \)$ 有意义，但没有在 $a$ 的有限函数值。若两个分式在右侧相等，将分母交叉相乘，所得解析差在 $a$ 聚零，故差为零芽。对解析函数而言，这也证明从双侧芽到上述分式域的映射是单射。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AnalyticFractions.lean#L51")[Germs.nonzero] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GermValues.lean#L22")[Germs.rep\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GermDerivative.lean#L36")[Germs.rate\_exists] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GermLogarithm.lean#L33")[Germs.constants] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GermLogarithm.lean#L65")[Germs.log\_rate]]

#pagebreak()

#head("18.2")[把导子限制在代数扩张中] <sec-18-2>

设 $K = B \( x_1 \, dots.h \, x_d \) subset F$。由式（155）和商法则，$D$ 保持 $B$。对任意 $y in K$，令 $P in B \[ X \]$ 为其首一极小多项式，以 $P^D$ 表示逐个对系数求导所得的多项式。

#numbered("159", [$ 0 = P^D \( y \) + P' \( y \) D y \, #h(1.4em) D y = - P^D \( y \) \/ P' \( y \) . $]) <eq-159>

特征零保证 $P' \( y \) eq.not 0$，故 $D y in B \( y \)$。特别地，$D$ 限制到 $K$，其常数域仍是 $bb(C)$。同一公式说明，在代数扩张上，两个同意于基域的导子处处相同。

#sub[延拓的存在性]

反过来，在一个单代数扩张中，用式（159）指定 $D y$。对任意 $Q$ 把 $Q \( y \)$ 送到 $Q^D \( y \) + Q' \( y \) D y$。乘积法则使该式在 $P$ 的倍式上消失，故可降到商域 $B \[ X \] \/ \( P \)$。对有限扩张逐次施行即可。

具体地，若 $Q = P R$，则代入 $y$ 后，含因子 $P \( y \)$ 的项都消失，余项为 $R \( y \) \( P^D \( y \) + P' \( y \) D y \) = 0$。这证明求导规则与商环中代表元的选择无关。不可约性保证该商环是域，商法则从乘积法则随即得到。

对数 $ell_i$ 只在 $F$ 中使用。式（158）保证它们的导数已落在 $K$ 中。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DifferentialFields.lean#L21")[DiffField.stable\_generated] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DifferentialFields.lean#L58")[DiffField.simple\_root] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DifferentialFields.lean#L70")[DiffField.algebraic\_rate] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AlgebraicModes.lean#L57")[AlgebraicModes.stable\_cover] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AlgebraicModes.lean#L64")[AlgebraicModes.cover\_constants]]

#pagebreak()

#head("18.3")[对数关系的消元] <sec-18-3>

令 $q_i = D x_i \/ x_i$。取如下 $K$ 线性子空间，点积不取复共轭。

#numbered("160", [$ R = { b in K^d : b dot.op ell in K } \, quad x in R . $]) <eq-160>

逐项求导并用 $q_i in K$ 得

#numbered("161", [$ \( D b \) dot.op ell = D \( b dot.op ell \) - b dot.op q in K quad \( b in R \) . $]) <eq-161>

#sub[只需考察常数行]

假设 $R$ 中所有常数行都与 $q$ 正交。按非零坐标数归纳。零行显然成立。给定非零行，除以其第 $j$ 个非零坐标使 $b_j = 1$。若 $D b = 0$，由式（158）可用假设。否则取 $k$ 使 $v_k eq.not 0$，其中 $v = D b$。

#numbered("162", [$ v \, quad b - \( b_k \/ v_k \) v med in R . $]) <eq-162>

两行在原支集外仍为零，且分别消掉第 $j$、第 $k$ 项。由归纳假设，它们都与 $q$ 正交。取线性组合即可恢复 $b$，再还原归一化。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LogRows.lean#L19")[LogRows.scale] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LogRows.lean#L23")[LogRows.sub] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/EntropyRows.lean#L17")[LogRows.differentiate] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/EntropyRows.lean#L27")[LogRows.closed] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LogRows.lean#L28")[LogRows.eliminate]]

#pagebreak()

#head("18.4")[选择独立模态与欧拉导子] <sec-18-4>

取常数行 $b in R inter bb(C)^d$，令 $h = b dot.op ell in K$。要证 $D h = b dot.op q = 0$。在 $S_0$ 中取基数最小的子集 $S$，使 $K$ 在 $bb(C) \( S \)$ 上有限。对 $z in S$ 设

#numbered("163", [$ U = bb(C) \( S \\ { z } \) \, #h(1.4em) \[ K : U \( z \) \] < oo . $]) <eq-163>

若 $z$ 在 $U$ 上代数，有限扩张的传递性将与极小性矛盾。于是 $z$ 超越。在 $U \( z \)$ 上对有理函数按商法则求形式导数，乘以 $z$，再按第 18.2 节延拓到 $K$，得

#numbered("164", [$ delta_z z = z \, #h(1.4em) delta_z \|_U = 0 \, #h(1.4em) \[ D \, delta_z \] = 0 . $]) <eq-164>

有理函数表示的无关性由交叉相乘得到的多项式恒等式及其导数保证。交换子在 $U$ 上为零，因为 $D U subset.eq U$，在 $z$ 上为零由式（155）得出。交换子本身是导子，故由式（159）在 $K$ 上为零。

这里 $S_0$ 本身符合有限性条件，故极小基数的选择存在。对 $p \, q in U \[ X \]$ 和 $q eq.not 0$，具体规则是 $delta_z \( p \( z \) \/ q \( z \) \) = z \( p' q - p q' \) \( z \) \/ q \( z \)^2$。由于 $z$ 在 $U$ 上超越，分母不为零。

直接在生成元上检查，$D \( delta_z z \) = w_z z = delta_z \( D z \)$，因为 $w_z in bb(C) subset U$。展开两次乘积法则时，交换子中的两项交叉导数各自相消，这正是它仍为导子的原因。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DirectionBasis.lean#L51")[DirectionBasis.minimal] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DirectionBasis.lean#L43")[DirectionBasis.remove\_one] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RationalDirection.lean#L33")[RationalDirection.unique] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RationalDirection.lean#L79")[RationalDirection.euler\_exists] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/CommutingDirections.lean#L42")[Directions.commutes]]

#pagebreak()

#head("18.5")[消去常数差并交换参数] <sec-18-5>

固定 $z$ 并写 $delta = delta_z$。由 $D h = sum_i b_i D x_i \/ x_i$ 及交换关系，对于 $y eq.not 0$ 有

#numbered("165", [$ D (frac(delta y, y)) = delta (frac(D y, y)) \, quad D (delta h - sum_i b_i frac(delta x_i, x_i)) = 0 . $]) <eq-165>

括号中的差是一个复数 $b_(*)$。由 $delta z \/ z = 1$，置 $y_(*) = z \, med y_i = x_i$，就能把差并入求和。这里没有对 $ell_i$ 施加 $delta$。

#numbered("166", [$ delta h = sum_(j in I union { * }) b_j thin frac(delta y_j, y_j) . $]) <eq-166>

若 $delta h eq.not 0$，则 $h$ 在 $U$ 上超越，否则式（159）给出零。又 $h$ 在 $U \( z \)$ 上代数。若 $z$ 在 $U \( h \)$ 上超越，则 $h \, z$ 在 $U$ 上代数独立，矛盾。故 $z$ 在 $U \( h \)$ 上代数，塔式公式给出

#numbered("167", [$ \[ K : U \( h \) \] < oo \, quad T = \( delta h \)^(- 1) delta \, quad T h = 1 . $]) <eq-167>

也可直接验证交换参数这一步。把 $h$ 满足的关系清除分母，得非零的 $P in U \[ X \, Y \]$，使 $P \( z \, h \) = 0$。把 $P$ 看成 $X$ 的多项式，因 $h$ 超越，代入 $Y = h$ 后至少一个系数仍非零。于是 $U \( z \, h \) \/ U \( h \)$ 有限，而 $K \/ U \( z \, h \)$ 的次数至多为式（163）中的次数。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/CommutingDirections.lean#L20")[Directions.mixed] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/CommutingDirections.lean#L26")[Directions.discrepancy] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DifferentialFields.lean#L63")[DiffField.kills\_algebraic] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DirectionBasis.lean#L15")[DirectionBasis.exchange] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DirectionBasis.lean#L33")[DirectionBasis.change\_parameter]]

#pagebreak()

#head("18.6")[由共轭求和降到有理函数域] <sec-18-6>

令 $H = U \( h \)$，则 $T$ 在 $H$ 上就是对 $h$ 求导。将 $K$ 嵌入 $H$ 上的有限正规闭包 $N$。特征零使 $N \/ H$ 为伽罗瓦扩张。由第 18.2 节，$T$ 唯一延拓到 $N$，从而与每个 $H$ 自同构交换。

记 $Gamma = "Gal" \( N \/ H \)$，$n = \| Gamma \|$。对 $y in N^times$ 取域范数。把乘积求导后除以原乘积，得

#numbered("168", [$ u = product_(sigma in Gamma) sigma y in H^times \, #h(1.4em) frac(T u, u) = sum_(sigma in Gamma) sigma #h(-1em) (frac(T y, y)) . $]) <eq-168>

把式（166）除以 $delta h$，再对全部共轭求和。系数 $b_j$ 和左端的 $1$ 均在 $H$ 中，故令 $u_j$ 为 $y_j$ 的上述范数就有

#numbered("169", [$ n = sum_j b_j thin frac(T u_j, u_j) \, #h(1.4em) 0 eq.not n in U . $]) <eq-169>

关键是所有 $u_j$ 此时都是 $h$ 的有理函数，所有 $b_j$ 都属于 $U$。

具体地，固定一个嵌入 $iota : K arrow.r N$。经 $iota$ 搬运的导子与 $N$ 上导子在 $iota \( K \)$ 上的限制都延拓 $H$ 上同一个导子，故相同。对 $sigma in Gamma$，$sigma^(- 1) T sigma$ 也延拓它，故等于 $T$。这样式（168）同时适用于每个 $iota \( y_j \)$。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/BranchNorm.lean#L18")[BranchNorm.sum\_branches] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/BranchNorm.lean#L28")[BranchNorm.galois\_descent] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/BranchNorm.lean#L42")[BranchNorm.descent] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LogObstruction.lean#L17")[LogObstruction.normalized]]

#pagebreak()

#head("18.7")[无穷远处的次数障碍] <sec-18-7>

取 $u = p \( h \) \/ q \( h \)$，其中 $p \, q in U \[ X \]$ 非零。由商法则

#numbered("170", [$ frac(T u, u) = frac(p' \( h \), p \( h \)) - frac(q' \( h \), q \( h \)) . $]) <eq-170>

每个分式的分子次数严格小于分母次数，约定零多项式次数为 $- oo$。通分相加以及乘以 $U$ 中的标量均保持这个性质。由于 $h$ 超越，这样的真分式不可能等于非零常数。式（169）矛盾，从而 $delta_z h = 0$。

#sub[复原时间导子]

对每个 $z in S$ 重复上面的证明。下式中两边在 $bb(C)$ 和每个生成元上一致，故由商法则和式（159）在 $K$ 上一致。

#numbered("171", [$ D = sum_(z in S) w_z delta_z \, #h(1.4em) D h = 0 . $]) <eq-171>

若 $S$ 为空，$K$ 在常数域上代数，式（159）直接给出 $D = 0$。至此已证第 18.3 节所需的常数行情形。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ProperFraction.lean#L84")[AtInfinity.rat\_log] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ProperFraction.lean#L47")[AtInfinity.sum\_terms] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ProperFraction.lean#L54")[AtInfinity.excludes\_constant] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LogObstruction.lean#L45")[LogObstruction.no\_primitive] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ModeRigidity.lean#L66")[Directions.primitive]]

#pagebreak()

#head("18.8")[从平方和返回全局谱] <sec-18-8>

第 18.3 节的消元给出 $b dot.op q = 0$ 对所有 $b in R$ 成立。由 $x in R$ 及式（161），可以取 $b = D x$。故

#numbered("172", [$ 0 = \( D x \) dot.op q = sum_i frac(\( D x_i \)^2, x_i) . $]) <eq-172>

域中用的是普通平方。取正实解析代表 $g_i$，缩短共同右区间便得到

#numbered("173", [$ 0 = sum_i frac(g'_i \( s \)^2, g_i \( s \)) \, #h(1.4em) g'_i \( s \) = 0 quad \( forall i \) . $]) <eq-173>

每项非负，故各导数逐点为零。由区间连通性和解析唯一性，各 $g_i$ 在 $a$ 附近恒定。恢复被替换的零项，再按第 14.9 节将幂和等式延拓到全轴，得到定理 33。

定理 33 取全轴作为样本即给出定理 28 的关键方向。上述证明保留了谱重数，但它选取的聚点要有相同零标记。下一节处理任意指定的有限聚点。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/EntropyRows.lean#L35")[LogRows.annihilate] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/EntropyRows.lean#L50")[LogRows.fisher] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FisherIdentity.lean#L34")[AlgebraicModes.fisher] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GermRigidity.lean#L36")[Germs.positive\_rigidity] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TimeContinuation.lean#L23")[TimeContinuation.continue\_spectrum]]

#pagebreak()

#head("19")[从幂和恢复局部解析标号] <sec-19>

#claim[#strong[定理 34　局部解析分解。] 设 $p : bb(R) arrow.r bb(R)^I$，$I$ 有限，且每个幂和 $m_n \( t \) = sum_i p_i \( t \)^n$ 在实轴解析。对任意 $a$，存在在 $a$ 附近实解析的 $f_i$，使某个共同邻域内每个 $t$ 和每个实数 $y$ 都满足]

#numbered("174", [$ \# { i : f_i \( t \) = y } = \# { i : p_i \( t \) = y } . $]) <eq-174>

原标号可以不连续。要在指定的 $a$ 应用第 14.8 节，困难在于不同分支可能在极限重合。先用亚纯系数将它们分开。

称 $q$ 为多项式表达式，若它由同一个多项式逐项作用于 $p$ 得到，系数在 $a$ 实亚纯，即局部为实解析函数之商。只关心去心邻域。

#numbered("175", [$ q_i = sum_k c_k p_i^k \, #h(1.4em) chevron.l q \, r chevron.r = sum_i q_i r_i . $]) <eq-175>

两个表达式的配对是亚纯标量，展开后它是若干 $m_n$ 的亚纯线性组合。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSamples.lean#L16")[Paper.T34] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MomentPolynomials.lean#L93")[Splitting.Expr.pairing] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SampleSplitting.lean#L45")[Splitting.split\_samples] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AnalyticSplitting.lean#L32")[Splitting.local\_spectrum]]

#pagebreak()

#head("19.1")[利用双侧非负性归一化] <sec-19-1>

若表达式 $q$ 不在任何去心邻域上恒零，则 $chevron.l q \, q chevron.r$ 是非零亚纯芽。分离其整数阶和解析单位。右侧非负迫使单位在 $a$ 为正，左侧非负迫使阶为偶数，包括负阶。因而存在 $k in bb(Z)$ 使

#numbered("176", [$ chevron.l q \, q chevron.r = \( t - a \)^(2 k) g \( t \) \, #h(1.4em) g \( a \) > 0 . $]) <eq-176>

令 $v = \( t - a \)^(- k) q$，则其平方范数趋于严格正的有限数。这个归一化只需整数幂，$v$ 仍为表达式。

#sub[取最大正交族]

在所有满足下式的有限表达式族中取基数最大的 $cal(V)$。极限指 $t arrow.r a$，正交等式只需在某个去心邻域内成立。

#numbered("177", [$ chevron.l v \, v chevron.r arrow.r L_v > 0 \, quad chevron.l v \, w chevron.r = 0 quad \( v eq.not w \) . $]) <eq-177>

空族可行。对任一有限候选族，在共同去心邻域取一点得到非零正交向量，故基数至多 $\| I \|$。若有非零表达式与全族正交，按式（176）归一化后可加入，矛盾。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RealNormOrder.lean#L15")[Splitting.even\_order] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RealNormOrder.lean#L48")[Splitting.normalize] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/OrthogonalFamily.lean#L29")[Splitting.Frame.bound] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/OrthogonalFamily.lean#L50")[Splitting.Frame.enlarge] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/OrthogonalFamily.lean#L74")[Splitting.maximal]]

#pagebreak()

#head("19.2")[投影与逐项乘法可交换] <sec-19-2>

对每个表达式 $q$ 减去它在 $cal(V)$ 上的正交投影。式（175）保证投影系数亚纯，故余项仍为表达式，且与全族正交。由极大性余项在某去心邻域为零。于是

#numbered("178", [$ q = P q \, #h(1.4em) P_(i j) = sum_(v in cal(V)) frac(v_i v_j, chevron.l v \, v chevron.r) . $]) <eq-178>

邻域可以依赖 $q$。下文只需对全一向量和有限多个 $p v$ 同时使用式（178），其中 $p v$ 指逐项乘积。令 $M = "diag" \( p \)$。由 $M v = P M v$ 展开 $M P$ 得

#numbered("179", [$ \( M P \)_(i j) = sum_(v \, w in cal(V)) frac(chevron.l M v \, w chevron.r w_i v_j, chevron.l v \, v chevron.r chevron.l w \, w chevron.r) . $]) <eq-179>

由 $chevron.l M v \, w chevron.r = chevron.l M w \, v chevron.r$，右端关于 $i \, j$ 对称。因此 $M P = P M$，逐项得到

#numbered("180", [$ \( p_i - p_j \) P_(i j) = 0 . $]) <eq-180>

这里 $P$ 随实参数变化。对固定的参数值，$P$ 是对称矩阵，$M$ 是实对角矩阵，故 $\( M P \)^(upright(T)) = P M$。式（180）表明，若 $p_i$ 和 $p_j$ 在这一点不同，则连接这两个位置的投影元素为零。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MomentProjection.lean#L19")[Splitting.Frame.project\_expr] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MomentProjection.lean#L26")[Splitting.Frame.projects] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MomentProjection.lean#L50")[Splitting.weighted\_symm] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MomentProjection.lean#L65")[Splitting.Frame.commutes]]

#pagebreak()

#head("19.3")[选择极限标号并识别重合] <sec-19-3>

取一个趋于 $a$ 且避开 $a$ 的超滤子 $cal(U)$。即它包含每个去心邻域。下称沿样本成立指成立的集合属于 $cal(U)$。任意有限个这类条件可同时满足，且满足点任意接近 $a$。

由式（177）和 $m_2$ 的连续性，$v$ 与 $p$ 都局部有界。在有限维紧球上沿 $cal(U)$ 取极限，记为 $X_v$ 和 $x$。则 $parallel X_v parallel^2 = L_v$，且

#numbered("181", [$ P_(i j) arrow.r Q_(i j) = sum_(v in cal(V)) frac(X_(v \, i) X_(v \, j), L_v) . $]) <eq-181>

由 $P upright(bold(1)) = upright(bold(1))$ 有 $Q upright(bold(1)) = upright(bold(1))$，每一行必有某个 $X_(v \, i) eq.not 0$。若 $i \, j$ 处所有极限坐标相同，则 $Q_(i j) = Q_(i i) > 0$。由式（180）沿样本有

#numbered("182", [$ \( forall v \, med X_(v \, i) = X_(v \, j) \) quad arrow.r.double quad p_i \( t \) = p_j \( t \) . $]) <eq-182>

的确，若一行的所有 $X_(v \, i)$ 都为零，则该行的和为零。否则，对角元是至少一项为正的平方和。设 $Q_(i j) = Q_(i i) > 0$，沿样本取到 $\| P_(i j) - Q_(i j) \| < Q_(i i) \/ 2$ 即可除去式（180）中的 $P_(i j)$。

这一步排除了在极限正交坐标中无法察觉的高阶分裂。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LimitingFrame.lean#L23")[Splitting.tuple\_limit] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LimitingFrame.lean#L45")[Splitting.base\_limit] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LimitingFrame.lean#L53")[Splitting.Frame.limits] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ProjectionBlocks.lean#L16")[Splitting.Frame.support] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ProjectionBlocks.lean#L39")[Splitting.Frame.blocks]]

#pagebreak()

#head("19.4")[用一个表达式分离极限块] <sec-19-4>

有限个坐标向量可压缩为一个实线性组合，保留它们共同决定的重合关系。事实上，给定 $u \, v in bb(R)^I$，取充分小的非零实数 $c$，所有满足 $u_i eq.not u_j$ 的对在加入 $c v$ 后仍不同。于是

#numbered("183", [$ u_i + c v_i = u_j + c v_j med arrow.r.double med \( u_i \, v_i \) = \( u_j \, v_j \) . $]) <eq-183>

对所有 $X_v$ 迭代此法，以同一组系数组合原表达式，得 $q arrow.r y$。由式（182），极限相同则沿样本 $p_i = p_j$，从而 $q_i = q_j$。反过来，极限不同则沿样本最终不同。故沿样本有

#numbered("184", [$ y_i = y_j med arrow.l.r.double med q_i \( t \) = q_j \( t \) med arrow.l.r.double med p_i \( t \) = p_j \( t \) . $]) <eq-184>

用到的逆向蕴含来自表达式的定义。若某点 $p_i = p_j$，则全一向量在两处相同，加法、乘以标量函数和逐项乘 $p$ 都保持这一性质。于是每个表达式在这两处的取值都相同。

同样对 $y \, x$ 用式（183）选择 $c eq.not 0$，则 $r = q + c p$ 也具有此性质。对 $q \, r$ 各减去一个避开其有限个极限值的常数。此时零标记都为空，重合标记保持不变。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SeparatingTuple.lean#L14")[Splitting.combine] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SeparatingTuple.lean#L29")[Splitting.compress] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SeparatingTuple.lean#L51")[Splitting.separator] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MomentPolynomials.lean#L49")[Splitting.Expr.same] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SampleSplitting.lean#L15")[Splitting.separated\_branches]]

#pagebreak()

#head("19.5")[去除对称统计量的极点] <sec-19-5>

暂以 $q \, y$ 表示平移后的表达式及极限。用 $y$ 代替第 14.8 节的 $x$ 构造 $P_i \, Phi \, Psi$。式（184）保证沿样本有

#numbered("185", [$ Y_i \( t \) = sum_j P_i \( q_j \( t \) \) = Phi_i \( q \( t \) \) arrow.r Phi_i \( y \) . $]) <eq-185>

每个 $Y_i$ 在 $a$ 亚纯。若有极点，其绝对值沿任意趋近方式都趋于无穷，与式（185）矛盾。因此补入极限值得到解析向量 $tilde(Y)$。局部逆 $Psi \( tilde(Y) \)$ 沿样本逐项等于 $q$。

这里分别用到两种信息。把 $P_i$ 展成单项式，式（175）保证每个 $Y_i$ 是亚纯函数，即使各个 $q_j$ 没有解析标号。又因沿样本 $q arrow.r y$，最终 $q$ 落在局部逆的定义所需的邻域里，故 $Psi \( Phi \( q \) \) = q$。

对两个表达式分别操作并撤销平移，得解析向量 $F \, G$，分别与原来的 $q \, r$ 一致。于是

#numbered("186", [$ f_i = \( G_i - F_i \) \/ c \, #h(1.4em) f_i \( t \) = p_i \( t \) quad \( cal(U) \) . $]) <eq-186>

这一步只在所选样本上恢复原标号。接下来用幂和把不依赖标号的结论延拓到整个邻域。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SampleChart.lean#L15")[Splitting.remove\_pole] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SampleChart.lean#L35")[Splitting.inverse\_chart] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SampleSplitting.lean#L15")[Splitting.separated\_branches] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SampleSplitting.lean#L45")[Splitting.split\_samples]]

#pagebreak()

#head("19.6")[同一邻域上的所有幂和] <sec-19-6>

先取 $r > 0$，使所有 $f_i$ 在区间 $J = \( a - r \, a + r \)$ 上解析。这只用到 $I$ 有限。对随后任取的 $n in bb(N)$，下式在沿样本趋于 $a$ 的点上为零。

#numbered("187", [$ H_n \( t \) = sum_i f_i \( t \)^n - m_n \( t \) $]) <eq-187>

$H_n$ 在 $J$ 上解析，故在整个 $J$ 为零。区间 $J$ 与 $n$ 无关，不涉及对可数多个邻域取交。于是每个 $t in J$ 都有所有阶幂和相等。

#sub[恢复每个重数]

固定 $t$。令 $Z$ 为两个列表中出现的不同实数组成的集合。对每个 $y in Z$ 取插值多项式

#numbered("188", [$ P_y \( X \) = product_(z in Z \\ { y }) frac(X - z, y - z) . $]) <eq-188>

由式（187），两列表上 $P_y$ 的和相同，且各自等于 $y$ 的重数。$Z$ 外的值在两边均不出现。式（174）成立，包括 $t = a$。定理 34 得证。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AnalyticSplitting.lean#L15")[Splitting.analytic\_splitting] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AnalyticSplitting.lean#L32")[Splitting.local\_spectrum] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AnalyticSplitting.lean#L39")[Splitting.locate] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSamples.lean#L16")[Paper.T34]]

#pagebreak()

#head("19.7")[一个有限聚点已足够] <sec-19-7>

#claim[#strong[定理 35　熵水平集。] 在定理 28 的假设下，若某个熵水平集有实聚点 $a$，则轨道等谱。故非等谱轨道的每个熵水平集与任意紧集的交都是有限集。]

对任意标号的谱应用定理 34。局部解析分支 $f_i$ 处处非负，保留熵和及重数。由式（93），某个 $c$ 使 $sum_i f_i ln f_i = c$ 在趋于 $a$ 的不同点上成立。

#sub[秩下降处的对数项]

对每个非零芽写 $f_i = \( t - a \)^(n_i) g_i$，其中 $n_i gt.eq 0$ 是整数，$g_i$ 解析且 $g_i \( a \) eq.not 0$。在去心邻域上有

#numbered("189", [$ f_i ln f_i = f_i ln \| g_i \| + n_i f_i ln \| t - a \| . $]) <eq-189>

恒零芽对两项均贡献零。令 $U = sum_i f_i ln \| g_i \|$，$V = sum_i n_i f_i$，求和跳过零芽。二者在 $a$ 解析，样本上有

#numbered("190", [$ c - U \( t \) = V \( t \) ln \| t - a \| . $]) <eq-190>

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSamples.lean#L21")[Paper.T35] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/OrbitLevelSets.lean#L58")[EntropyOrbit.accumulating] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RankEntropy.lean#L16")[Splitting.log\_term] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RankEntropy.lean#L43")[Splitting.fixed\_zeros]]

#pagebreak()

#head("19.8")[解析项无法抵消对数奇性] <sec-19-8>

假定 $V$ 不是零芽。缩短去心邻域可使其处处非零。设 $R = \( c - U \) \/ V$。这是一个实亚纯函数，而式（190）仅在样本上给出 $R \( t \) = ln \| t - a \|$。考察

#numbered("191", [$ w \( t \) = \( t - a \) R \( t \) \, #h(1.4em) lim_(t arrow.r a) \( t - a \) ln \| t - a \| = 0 . $]) <eq-191>

$w$ 沿样本趋零，因而没有极点。补入 $w \( a \) = 0$ 后它解析。其差商必须趋于有限导数 $w' \( a \)$，但沿同一批样本

#numbered("192", [$ frac(w \( t \) - w \( a \), t - a) = ln \| t - a \| arrow.r - oo . $]) <eq-192>

因此 $V$ 是零芽，由式（190）和解析唯一性，$c - U$ 也是零芽。特别地，$V$ 中每项在样本上都非负，无法相互抵消。对每个 $f_i \( a \) = 0$ 的非零芽，$n_i > 0$ 将强制 $f_i$ 在趋于 $a$ 的样本上为零，进而恒零，矛盾。故

#numbered("193", [$ f_i \( a \) = 0 quad arrow.r.double quad f_i = 0 upright(" near ") a . $]) <eq-193>

这里没有假设熵函数在降秩点解析。真正解析的是先分离出来的 $U \, V$。只在等熵样本上比较差商就已足够，故不要求样本填满区间、分布在两侧或有正测度。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LimitingFrame.lean#L16")[Splitting.refine\_samples] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SampleChart.lean#L15")[Splitting.remove\_pole] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LogSingularGerm.lean#L18")[Splitting.log\_obstruction] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LogSingularGerm.lean#L46")[Splitting.log\_coefficients] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RankEntropy.lean#L43")[Splitting.fixed\_zeros]]

#pagebreak()

#head("19.9")[全局延拓与紧集上的有限性] <sec-19-9>

由式（174）每个 $f_i \( t \)$ 都是 $A \( t \)$ 的本征值。第 18 节中的模态域 $B$ 包含矩阵元芽，故各 $f_i$ 在 $B$ 上代数。由式（193）可将零芽换成 $1$，其余芽在 $a$ 严格为正。

由等熵样本和解析唯一性得到式（156）。第 18 节的证明使所有正分支恒定。还原零分支后，原谱的每个幂和在 $a$ 附近恒定。再对实轴使用恒等定理，得到

#numbered("194", [$ m_n \( t \) = m_n \( a \) #h(1.4em) \( t in bb(R) \, med n in bb(N) \) . $]) <eq-194>

有限插值恢复所有重数。若非等谱轨道在紧集 $K$ 内有无限多个同一水平的时刻，紧性给出实聚点，与刚证的结论矛盾。因此

#numbered("195", [$ \# { t in K : E \( A \( t \) \) = c } < oo . $]) <eq-195>

这就证明了定理 35。用闭区间 $\[ - m \, m \]$ 覆盖全轴即可恢复定理 33 的可数性结论。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/OrbitLevelSets.lean#L18")[EntropyOrbit.accumulating\_natural] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/OrbitLevelSets.lean#L58")[EntropyOrbit.accumulating] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/OrbitLevelSets.lean#L69")[EntropyOrbit.finite\_on\_compact] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ZeroBranches.lean#L81")[SpectralChart.nonnegative\_rigidity]]

#pagebreak()

#head("19.10")[无限次返回仍可能变谱] <sec-19-10>

#claim[#strong[定理 36　无限采样的局限。] 存在一条满足定理 28 动力学假设的非等谱轨道，其某个熵水平集向上无界。]

取式（59）与式（60）的轨道和生成元。定理 18 已证明每个时刻为合法状态，且

#numbered("196", [$ E \( X \( pi \/ 2 \) \) < E \( X \( 0 \) \) \, #h(1.4em) X \( t + 2 pi \) = X \( t \) . $]) <eq-196>

若谱恒定，式（93）会使熵恒定，与严格不等式矛盾。另一方面，对任意上界候选 $b$，取自然数 $n > b \/ \( 2 pi \)$，就有

#numbered("197", [$ 2 pi n > b \, #h(1.4em) E \( X \( 2 pi n \) \) = E \( X \( 0 \) \) . $]) <eq-197>

所以要求样本数无限仍不足以强制等谱。定理 35 需要的是某个有限聚点。式（197）的取样时刻仅逃向无穷远，任何有界区间只含有限多个这样的时刻。

同一例子还有恒定的 $G$。即使知道 $G$ 在所有时刻守恒，再给出这些等熵样本，结论仍不成立。

#fig("figures/orbit.svg", alt:"周期酉轨道上恒定的预测增益与变化的熵亏损")

#cap[图 6　式（59）的数值图。预测增益恒为 $1 \/ 5$（A），熵亏损随时间变化（B）。圆点间隔 $pi \/ 2$。严格比较由定理 18 给出。]

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSamples.lean#L31")[Paper.T36] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L86")[Paper.T18] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Autonomous.lean#L60")[Orbit.periodic] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Autonomous.lean#L52")[Orbit.autonomous] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/EntropyOrbit.lean#L38")[EntropyOrbit.equivalence]]

#pagebreak()

#head("20")[哪些整数乘积恰好恒定] <sec-20>

#claim[#strong[定理 37　返回周期的精确刻画。] 取第 15 节的正则代数方程族、基点和一组局部对数解。令 $cal(N)$ 由式（120）给出，$W$ 是它的实线性包。令 $cal(K)$ 为使 $M_k \( e^L \)$ 在基点附近恒定的所有整数指数 $k$。则]

#numbered("198", [$ cal(K) = bb(Z)^r inter W^perp \, #h(1.4em) W^perp = "span"_(bb(R)) cal(K) . $]) <eq-198>

且 $W^perp$ 有取自 $cal(K)$ 的有限实基。这里不假设熵恒定。第 16 节已证明正交性推出乘积恒定。反之，若乘积恒定，则在一个小圆盘上

#numbered("199", [$ H_k \( L \( z \) \) - H_k \( ell^0 \) in tau bb(Z) . $]) <eq-199>

左边连续，且在基点为零，故恒零。把 $H_k$ 本身的恒等式沿任意返回链延拓，得到

#numbered("200", [$ 0 = H_k \( ell^0 + tau n \) - H_k \( ell^0 \) = tau \( k dot.op n \) . $]) <eq-200>

所以 $k in W^perp$。其余结论由第 15.3、16.6 节得到。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperPeriods.lean#L16")[Paper.T37] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PathMonodromy.lean#L56")[Monodromy.returns\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ConstantExponent.lean#L71")[Monodromy.constant\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PeriodSpace.lean#L27")[Monodromy.spaces\_exact] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/IntegralOrthogonal.lean#L86")[IntegralSpace.finite\_basis]]

#pagebreak()

#head("20.1")[同一道路分支中的正实根组] <sec-20-1>

#claim[#strong[定理 38　正根的全局唯一性。] 在定理 37 的条件下再假定式（122）。设 $\( z \, ell \) \, \( w \, m \)$ 同属式（119）中基点所在的道路连通分支。若 $x = e^ell$ 与 $y = e^m$ 逐项为正实数，则 $x_i = y_i$ 对每个标号成立。]

对每个 $n in cal(N)$，式（123）作为全纯恒等式可沿两条链继续。分别在终点取值，再用实数嵌入的单射性，得

#numbered("201", [$ n dot.op x = n dot.op y = 0 \, #h(1.4em) x - y in W^perp . $]) <eq-201>

由第 16 节，$cal(K)$ 中的每个指数给出沿可达分支恒定的乘积。正性允许在终点重新取实对数，所以

#numbered("202", [$ M_k \( x \) = M_k \( y \) med \( k in cal(K) \) \, #h(1.4em) ln x - ln y in W . $]) <eq-202>

式（146）再给出逐项相等。中途根可为复数，两个终点的对数也可含不同的整周期。结论约束指数值，既不要求 $z = w$，也不声称 $ell = m$。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperPeriods.lean#L29")[Paper.T38] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PositiveReturn.lean#L19")[Monodromy.Chain.relation] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PositiveReturn.lean#L35")[Monodromy.endpoint\_perp] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PositiveReturn.lean#L48")[Monodromy.positive\_connected] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PeriodPairing.lean#L45")[IntegralSpace.separate]]

#pagebreak()

#head("21")[形式化范围与复验] <sec-21>

#sub[从数学对象到 Lean 声明]

证明使用 Lean 4.24.0 #basecite("10") 和固定版本的 mathlib #basecite("11")。在有限非空指标集上，态为复矩阵连同半正定性和迹一证明。等谱断言按每个实数分别比较本征值索引的个数，因而保留零谱层和简并度。

工程保留 #basecite("1") 的 36 个和 #basecite("2") 的 16 个源码模块，另含 189 个统一理论模块和一个汇总模块。三部分使用同一 mathlib 提交。

#sub[哪些步骤接受了检查]

五个以 Paper 开头的模块逐条核对 D1--D7 与 T1--T38。双语审校表把各显示公式和关键步骤链接到相应声明。另有 14 组依赖检查，追踪入口定理实际使用的证明和类型，核查各条路线用到和避开的指定引理。

从仅有外部依赖的环境出发，内核重放 242 个项目模块的 3,235 个声明。另核验 1,033 个定理名，统一理论 968 个，两篇原稿 65 个。传递公理仅有命题外延、经典选择和商类型相容性。

#sub[验证的边界]

解析延拓、穿孔点处理及单轨道定理均已形式化。正文与形式命题的对应另作审校。图形、数值标记、有限精度推断和物理可实现性不在内核验证范围内。

#block(width:100%,above:8pt)[#text(size:10pt,fill:teal)[#link(repo.replace("/tree/","/blob/")+"/REVIEW.md")[逐式审校]  ·  #link(repo.replace("/tree/","/blob/")+"/verification/README.md")[复验说明]  ·  #link(repo.replace("/tree/","/blob/")+"/verification/SIGNATURES.txt")[声明签名]  ·  #link(repo.replace("/tree/","/blob/")+"/verification/REPLAY.txt")[内核重放]]]

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Paper.lean#L28")[Paper.D1] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L86")[Paper.T18] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperOrbit.lean#L22")[Paper.T28] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperOrbit.lean#L42")[Paper.T30] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperOrbit.lean#L65")[Paper.T33] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSamples.lean#L21")[Paper.T35] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperPeriods.lean#L29")[Paper.T38]]

#pagebreak()

#head("22")[讨论与结论] <sec-22>

#sub[定义统一到什么程度]

对最大混合参照和同一不变评分空间，定义 3 用非负测度保留两项信息。权重 $b delta_b$ 给出先验 $b$ 的预测增益，$d t \/ ln 2$ 给出以比特计的相对熵。单次最优增益与比特数的归一化不同。

若第二种制备任意，两个谱不足以确定相对本征基。等先验下，取两次 $\| 0 chevron.r$ 的预测总量为零，改为 $\| 0 chevron.r$ 与 $\| 1 chevron.r$ 后总量为一，输入仍全为纯态。共同幺正作用保持式（2）的最优值。

#sub[守恒命题的层次]

固定族、任意子族及端点约束下的历史分别适用式（45）、（46）、（47）。连续历史改用式（88），三维起无最大安全关系。定理 15、16 用较弱的制备条件恢复与等谱的等价性。定理 20、21 分别给出预选设置的代价和固定族的例外集上界。

完整轨道上的固定实线性方程改变了结论。$E$ 守恒等价于等谱，故推出 $G$ 守恒。反向由定理 18 否定。即使只考察同一熵水平，有限聚点也足以固定全谱，但无限多个无界采样时刻本身不够。

#sub[结论]

有限维整态的谱及其重数是这些守恒判据共同确定的对象。固定群下，称和序仍可彼此转移。由总量守恒本身推不出子系统守恒、引力质量或空间尺度的变化规律，后两者还需 #basecite("1") 的物理约束与独立标定。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L40")[Paper.T14] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L105")[Paper.T20] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L134")[Paper.T24] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L146")[Paper.T27] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperOrbit.lean#L22")[Paper.T28] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSamples.lean#L21")[Paper.T35] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSamples.lean#L31")[Paper.T36]]

#pagebreak()

#head("")[参考文献] <sec-refs>

#bib("1", [], [《称序守恒、引力质量与空间尺度》], [预印本 5.5 (2026), 第 3–5, 23–25 节。], "https://github.com/beiyu252/papers/tree/aa3e8eb364126bd4de329bddc9659ed24ab9f5aa/symmetry-order") <ref-1>

#bib("2", [], [《称序守恒定律》], [预印本 1.1 (2026), 第 1–2, 5–6, 17 节。], "https://github.com/beiyu252/papers/tree/aa3e8eb364126bd4de329bddc9659ed24ab9f5aa/symmetry-order-conservation-law") <ref-2>

#bib("3", [S. D. Personick], [Application of quantum estimation theory to analog communication over quantum channels], [IEEE Transactions on Information Theory 17, 240–246 (1971).], "https://doi.org/10.1109/TIT.1971.1054643") <ref-3>

#bib("4", [M. D. Reid and R. C. Williamson], [Information, divergence and risk for binary experiments], [Journal of Machine Learning Research 12, 731–817 (2011).], "https://jmlr.org/papers/v12/reid11a.html") <ref-4>

#bib("5", [T. Nishiyama and I. Sason], [On relations between the relative entropy and χ²-divergence, generalizations and applications], [Entropy 22, 563 (2020).], "https://doi.org/10.3390/e22050563") <ref-5>

#bib("6", [G. Gour, I. Marvian and R. W. Spekkens], [Measuring the quality of a quantum reference frame: The relative entropy of frameness], [Physical Review A 80, 012307 (2009).], "https://doi.org/10.1103/PhysRevA.80.012307") <ref-6>

#bib("7", [R. Bhatia], [Matrix Analysis], [Graduate Texts in Mathematics 169. Springer (1997), chapter II.], "https://doi.org/10.1007/978-1-4612-0653-8") <ref-7>

#bib("8", [D. M. Reich, G. Gualdi and C. P. Koch], [Minimum number of input states required for quantum gate characterization], [Physical Review A 88, 042309 (2013).], "https://doi.org/10.1103/PhysRevA.88.042309") <ref-8>

#bib("9", [J. Watrous], [The Theory of Quantum Information], [Cambridge University Press (2018), chapters 2–3.], "https://doi.org/10.1017/9781316848142") <ref-9>

#bib("10", [L. de Moura and S. Ullrich], [The Lean 4 theorem prover and programming language], [CADE 28, LNCS 12699, 625–635 (2021).], "https://doi.org/10.1007/978-3-030-79876-5_37") <ref-10>

#bib("11", [The mathlib community], [The Lean mathematical library], [CPP 2020, 367–381 (2020).], "https://doi.org/10.1145/3372885.3373824") <ref-11>

#v(1fr)
#cap[文献 1、2 的版本固定于仓库提交 #link("https://github.com/beiyu252/papers/commit/aa3e8eb364126bd4de329bddc9659ed24ab9f5aa", text(font:mono,size:8.5pt)[aa3e8eb])。]
