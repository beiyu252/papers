#import "layout.typ": *
#show: frame.with(true, "称序信息的统一定义与守恒定理", "称序信息的统一定义与守恒定理")

#opener(true, [称序信息的统一定义与守恒定理], [二元预测、相对熵与守恒律互推的最弱条件])

#sub[摘要] <sec-front>

固定有限维量子系统的最大混合参照和不变评分空间。沿制备先验改变同一个二元预测实验，可分别得到预测与相对熵定义下的称和序。等先验增益 $G$ 是一个点值，熵亏损 $E$ 是整条曲线的加权积分。

记 $G_t$ 为先验 $t$ 下的最优增益。对含零本征值的态也有

$ log_2 d - S_("vN") \( rho \) = frac(1, ln 2) integral_0^1 frac(G_t \( rho \), t) thin dif t . $

两种守恒对任意历史族可互推，当且仅当 $d lt.eq 2$。更高维中，我们给出共同谱网格上的充要条件，证明跨历史的有限比较或两时刻的极限比较可取代全族混合封闭与最大混合态可达。只保留任一原假设，两方向均有满秩解析反例。允许跳变时有最大允许态对关系。只许连续历史时，三维起不再存在这样的最大关系。

预选同类读数时，统一保证另一种守恒所需的混合比例数恰为 $d - 1$。先固定非等谱族后，每类至多有 $d - 2$ 个例外比例。连续历史上，两项同时守恒必推等谱的界为 $d lt.eq 3$。本文用 Lean 4 形式化证明这些结论。

#v(1fr)
#block(width:100%, inset:(top:9pt), stroke:(top:0.58pt+rule))[
  #labeltext[关键词] #h(6pt)#text(size:10.4pt,fill:steel)[称序守恒、量子相对熵、二元预测、群平均、等谱演化、Lean 4]
]

#pagebreak()

#head("")[目录与记号] <sec-contents>

#tocrow("1", [问题、已有工作与主要结果], <sec-1>, sub: false)
#tocrow("2", [二元预测实验], <sec-2>, sub: false)
#tocrow("3", [从两个优化问题定义称与序], <sec-3>, sub: false)
#tocrow("4", [按先验测度统一两种定义], <sec-4>, sub: false)
#tocrow("5", [有限个先验判定完整谱], <sec-5>, sub: false)
#tocrow("6", [有限次混合熵测量], <sec-6>, sub: false)
#tocrow("6.1", [两种守恒何时可以互推], <sec-6-1>, sub: true)
#tocrow("7", [从实际准备条件推出统一守恒], <sec-7>, sub: false)
#tocrow("8", [尺度称序和的有限判据], <sec-8>, sub: false)
#tocrow("9", [保单位通道下的单输入判据], <sec-9>, sub: false)
#tocrow("10", [三维中的两个精确反例], <sec-10>, sub: false)
#tocrow("11", [去掉制备假设后，什么仍然成立], <sec-11>, sub: false)
#tocrow("11.3", [三种量词下的最弱条件], <sec-11-3>, sub: true)
#tocrow("11.6", [只在两个时刻逼近], <sec-11-6>, sub: true)
#tocrow("12", [混合比例最少需要几个], <sec-12>, sub: false)
#tocrow("12.4", [两个方向共用的精确下界], <sec-12-4>, sub: true)
#tocrow("12.5", [固定历史族后的例外集合], <sec-12-5>, sub: true)
#tocrow("13", [多项式线段上的熵等号条件], <sec-13>, sub: false)
#tocrow("13.3", [两种原始读数同时守恒], <sec-13-3>, sub: true)
#tocrow("13.7", [连续历史的最弱端点条件], <sec-13-7>, sub: true)
#tocrow("14", [形式化范围与复验], <sec-14>, sub: false)
#tocrow("15", [讨论与结论], <sec-15>, sub: false)
#tocrow("", [参考文献], <sec-refs>, sub: false)

#sub[记号约定]

物理时间记为 $s$，先验 $t$ 是制备 $rho$ 的概率，混合比例 $r$ 是在待测输入中保留 $rho$ 的份额。三者相互独立。物理维数固定为 $d gt.eq 1$，$a = 1 \/ d$，$u = a I$。谱一律包括重数和零值。

$ln$ 表示自然对数。冯·诺依曼熵和通常的量子相对熵 $D_2$ 以比特计，角标 2 仅指对数底。群上的概率测度为 $mu$，先验上的加权测度为 $nu$。

#sub[阅读路径]

两项定义见定理 3，制备和演化见定理 6--7。互推见第 11 节，固定和随机比例见第 12 节，同时守恒与连续条件见第 13 节。页底链接直达 Lean 源码，D1--D7、T1--T27 对应定义和定理。

#pagebreak()

#head("1")[问题、已有工作与主要结果] <sec-1>

在一个封闭的量子实验中，可以问测量结果能使预测误差减少多少，也可以问整态距离最大混合态还差多少熵。前者依赖制备协议和损失函数，后者只依赖谱。若要比较两种守恒律，第一步是固定它们共同描述的实验。

#sub[两种出发点]

文献 #basecite("1") 第 23 至 25 节通过受限评分和剩余实验定义称与序，其单态版本以 $u$ 为独立参照。文献 #basecite("2") 第 1 节对紧群平均态 $sigma$ 定义 $D_2 \( sigma parallel u \)$ 和 $D_2 \( rho parallel sigma \)$。本文将前者的评分限制取为同一群作用的不变空间，由此实现逐项对应。文献 #basecite("1") 第 3 节的非线性尺度分解另见第 8 节。

量子平方损失估计可追溯至 Personick #basecite("3")。二元实验中的风险与散度已有系统理论 #basecite("4")。相对熵与卡方散度的积分关系见 #basecite("5")。群平均带来的熵增量正是相对熵不对称度 #basecite("6")。这些结果为下面的换算提供背景。

#sub[本文的三个问题]

第一，如何从同一实验分别得到两种定义下的称与序？第 2 至 4 节解决这一换算。第二，哪些条件迫使整条历史等谱？第 5 至 10 节讨论有限测量、制备条件、尺度、通道与反例。第三，互推究竟需要什么？第 11 节区分三种量词，给出精确检验及不依赖全族混合的充分条件。第 12 至 13 节求出测量设置数和同时守恒的维数门槛，并处理连续历史的最弱条件。

全文比较固定维数的完整密度矩阵。只观察子系统、改变物理维数或改用任意第二种制备时，都须重新说明参照和可选读数。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Bridge.lean#L58")[first\_paper] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Information.lean#L42")[prediction\_case] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RelativeEntropy.lean#L122")[compact\_relative] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MinimumOverlap.lean#L84")[conservation\_from\_overlap]]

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

此处只要求指定轨道合法。未假设流对任意输入为正或为量子通道。反方向可引用 #basecite("2") 第 17 节定理 18 的完整轨道熵刚性论证，再用等谱推出 $G$ 守恒。该外部论证中的解析延拓未计入本文的 Lean 证明。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L86")[Paper.T18] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Orbit.lean#L28")[Orbit.shifted] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Orbit.lean#L55")[Orbit.state] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Orbit.lean#L74")[Orbit.resolvent] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Autonomous.lean#L52")[Orbit.autonomous] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Autonomous.lean#L66")[exact\_failure]]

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

#head("14")[形式化范围与复验] <sec-14>

#sub[从数学对象到 Lean 声明]

证明使用 Lean 4.24.0 #basecite("10") 和固定版本的 mathlib #basecite("11")。在有限非空指标集上，态为复矩阵连同半正定性和迹一证明。等谱断言按每个实数分别比较本征值索引的个数，因而保留零谱层和简并度。

工程保留 #basecite("1") 的 36 个和 #basecite("2") 的 16 个源码模块。统一理论有 87 个证明模块及一个汇总导入模块。验证使用与两篇原稿相同的 mathlib 提交。

#sub[哪些步骤接受了检查]

Paper.lean 和 PaperExtension.lean 按 D1--D7、T1--T27 逐条核对定义和主定理。中英文逐式审校表将每条显示公式、关键中间步骤和适用条件链接到对应声明。参数取值、量词次序和等号条件均列入检查。

在仅含外部依赖的环境中，内核重放 140 个项目模块的 2,422 个声明。另核验 583 个不同的定理名，其中统一理论 518 个，两篇原稿 65 个。传递公理仅有命题外延、经典选择和商类型相容性。

#sub[验证的边界]

内核保证形式命题与证明相符。自然语言与 Lean 的对应另经审校。第 11.10 节引用的外部解析延拓论证、图的渲染和数值点位、有限精度推断与实验假设的物理真实性均不在此次内核证明范围内。

#block(width:100%,above:8pt)[#text(size:10pt,fill:teal)[#link(repo.replace("/tree/","/blob/")+"/REVIEW.md")[逐式审校]  ·  #link(repo.replace("/tree/","/blob/")+"/verification/README.md")[复验说明]  ·  #link(repo.replace("/tree/","/blob/")+"/verification/SIGNATURES.txt")[声明签名]  ·  #link(repo.replace("/tree/","/blob/")+"/verification/REPLAY.txt")[内核重放]]]

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Paper.lean#L28")[Paper.D1] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L93")[Paper.D7] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Paper.lean#L55")[Paper.T1] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L24")[Paper.T12] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L97")[Paper.T19] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L134")[Paper.T24] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L146")[Paper.T27]]

#pagebreak()

#head("15")[讨论与结论] <sec-15>

#sub[定义统一到什么程度]

对最大混合参照和同一不变评分空间，定义 3 用非负测度保留两项信息。权重 $b delta_b$ 给出先验 $b$ 的预测增益，$d t \/ ln 2$ 给出以比特计的相对熵。单次最优增益与比特数的归一化不同。

若第二种制备任意，两个谱不足以确定相对本征基。等先验下，取两次 $\| 0 chevron.r$ 的预测总量为零，改为 $\| 0 chevron.r$ 与 $\| 1 chevron.r$ 后总量为一，输入仍全为纯态。共同幺正作用保持式（2）的最优值。

#sub[守恒命题的层次]

若要保证对固定族、任意子族或所有服从端点约束的历史都能互推，分别使用式（45）、（46）、（47）。只允许连续历史时改用式（88），此时三维起不再有最大的允许关系。若希望从操作规则推出两项守恒等价于等谱，定理 15、16 可以绕开精确混合与实际访问。定理 7 则在自己的动力学与制备条件下直接推出守恒。

对尚未选定的历史族，若只能做一次性同类读数，定理 20 给出最坏情形的代价。若历史族已固定，定理 21 给出例外集。将两种原始读数都列入已知条件会改变问题，三维的结论尤其依赖历史是否连续。

#sub[结论]

有限维整态的谱及其重数是这些守恒判据共同确定的对象。固定群下，称和序仍可彼此转移。由总量守恒本身推不出子系统守恒、引力质量或空间尺度的变化规律，后两者还需 #basecite("1") 的物理约束与独立标定。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Contrast.lean#L10")[identical\_total] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Contrast.lean#L23")[orthogonal\_total] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Binary.lean#L97")[pair\_conservation] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L40")[Paper.T14] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L105")[Paper.T20] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L134")[Paper.T24] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L146")[Paper.T27]]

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
