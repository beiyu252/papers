#import "layout.typ": *
#show: frame.with(true, "称序信息的统一定义与守恒定理", "称序信息的统一定义与守恒定理")

#opener(true, [称序信息的统一定义与守恒定理], [从二元预测增益到量子相对熵])

#sub[摘要] <sec-front>

有限维量子系统的称序信息有两种度量方式。一种测量单态相对最大混合参照的二元预测增益，另一种计算群平均前后的相对熵。固定同一个不变评分空间后，一族二元实验可逐项给出这两种定义下的称与序。

把制备先验记为 $t$，最优增益记为 $G_t$。在等先验处读取增益，得到预测称序和。对增益与先验的比值积分并换算单位，得到以比特计的熵亏损。即使密度矩阵有核，该恒等式仍然成立。

$ log_2 d - S_("vN") \( rho \) = frac(1, ln 2) integral_0^1 frac(G_t \( rho \), t) thin dif t . $

在 $d$ 维，任意 $d - 1$ 个互异内点先验的精确增益即可判定两态是否等谱。分别以 $d - 1$ 个互异正比例将待测态掺入最大混合态，所得熵也有同样的判别力。对混合封闭且曾达到最大混合态的历史族，等先验增益或熵亏损在全族守恒，均等价于每条历史等谱。在另一组制备与演化条件下，逼近最低重叠即可推出全部容许先验测度的总量守恒。

Lean 4 证明覆盖主要定理、通道判据、重构算例和三维反例。

#v(1fr)
#block(width:100%, inset:(top:9pt), stroke:(top:0.58pt+rule))[
  #labeltext[关键词] #h(6pt)#text(size:10.4pt,fill:steel)[称序守恒、量子相对熵、二元预测、群平均、等谱演化、Lean 4]
]

#pagebreak()

#head("")[目录与记号] <sec-contents>

#tocrow("1", [问题、已有工作与主要结果], <sec-1>, sub: false)
#tocrow("2", [二元预测实验], <sec-2>, sub: false)
#tocrow("2.1", [最优读数与谱公式], <sec-2-1>, sub: true)
#tocrow("3", [从两个优化问题定义称与序], <sec-3>, sub: false)
#tocrow("3.1", [总量不变时，两项如何交换], <sec-3-1>, sub: true)
#tocrow("4", [按先验测度统一两种定义], <sec-4>, sub: false)
#tocrow("4.1", [积分核与零本征值], <sec-4-1>, sub: true)
#tocrow("4.2", [群平均后的两项相对熵], <sec-4-2>, sub: true)
#tocrow("5", [有限个先验判定完整谱], <sec-5>, sub: false)
#tocrow("5.1", [三维算例与线性重构], <sec-5-1>, sub: true)
#tocrow("6", [有限次混合熵测量], <sec-6>, sub: false)
#tocrow("6.1", [两种守恒何时可以互推], <sec-6-1>, sub: true)
#tocrow("7", [从实际准备条件推出统一守恒], <sec-7>, sub: false)
#tocrow("7.1", [从混合一致性到最低谱投影], <sec-7-1>, sub: true)
#tocrow("7.2", [逐层恢复与零漂移], <sec-7-2>, sub: true)
#tocrow("8", [尺度称序和的有限判据], <sec-8>, sub: false)
#tocrow("8.1", [从完整尺度曲线恢复熵亏损], <sec-8-1>, sub: true)
#tocrow("9", [保单位通道下的单输入判据], <sec-9>, sub: false)
#tocrow("9.1", [同一通道的三态判据], <sec-9-1>, sub: true)
#tocrow("10", [三维中的两个精确反例], <sec-10>, sub: false)
#tocrow("11", [形式化范围与复验], <sec-11>, sub: false)
#tocrow("12", [讨论与结论], <sec-12>, sub: false)
#tocrow("", [参考文献], <sec-refs>, sub: false)

#sub[记号约定]

物理时间记为 $s$，先验 $t$ 是制备 $rho$ 的概率，混合比例 $r$ 是在待测输入中保留 $rho$ 的份额。三者相互独立。物理维数固定为 $d gt.eq 1$，$a = 1 \/ d$，$u = a I$。谱一律包括重数和零值。

$ln$ 表示自然对数。冯·诺依曼熵和通常的量子相对熵 $D_2$ 以比特计，角标 2 仅指对数底。群上的概率测度为 $mu$，先验上的加权测度为 $nu$。

#sub[阅读路径]

逐项对应见定理 3，两态比较见定理 4、5、8、10，整族历史见定理 6，制备假设见定理 7。页底的 Lean 链接直达源码。D1--D3、T1--T11 分别对应定义和定理。

#pagebreak()

#head("1")[问题、已有工作与主要结果] <sec-1>

在一个封闭的量子实验中，可以问测量结果能使预测误差减少多少，也可以问整态距离最大混合态还差多少熵。前者依赖制备协议和损失函数，后者只依赖谱。若要比较两种守恒律，第一步是固定它们共同描述的实验。

#sub[两种出发点]

文献 #basecite("1") 第 23 至 25 节通过受限评分和剩余实验定义称与序，其单态版本以 $u$ 为独立参照。文献 #basecite("2") 第 1 节对紧群平均态 $sigma$ 定义 $D_2 \( sigma parallel u \)$ 和 $D_2 \( rho parallel sigma \)$。本文将前者的评分限制取为同一群作用的不变空间，由此实现逐项对应。文献 #basecite("1") 第 3 节的非线性尺度分解另见第 8 节。

量子平方损失估计可追溯至 Personick #basecite("3")。二元实验中的风险与散度已有系统理论 #basecite("4")。相对熵与卡方散度的积分关系见 #basecite("5")。群平均带来的熵增量正是相对熵不对称度 #basecite("6")。这些结果为下面的换算提供背景。

#sub[本文的三个问题]

首先，同一实验能否分别给出两种定义下的称和序？第 2 至 4 节构造两项优化及其先验积分。其次，哪些有限数据决定严格等谱？第 5 至 6 节用预解式和两次罗尔定理回答，并区分两个时刻与整个历史族。最后，哪些物理条件会强制守恒？第 7 节给出实际准备条件，第 8 至 10 节讨论尺度、通道与反例。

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

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Qubit.lean#L181")[rotation\_coordinates] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Qubit.lean#L61")[Qubit.average] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Qubit.lean#L196")[rotation\_gain] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Qubit.lean#L215")[rotation\_entropy] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Qubit.lean#L167")[distinct\_crossings]]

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

无需可微性。关键是全族守恒覆盖混合历史。第四项要求每个测度分别守恒。任取一个固定测度并无同样保证，例如零测度的总量恒为零。只比较两态的局限见第 10 节。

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

#head("11")[形式化范围与复验] <sec-11>

#sub[从数学对象到 Lean 声明]

证明使用 Lean 4.24.0 #basecite("10") 和固定版本的 mathlib #basecite("11")。在有限非空指标集上，态为复矩阵连同半正定性和迹一证明。等谱断言按每个实数分别比较本征值索引的个数，因而保留零谱层和简并度。

工程原样收录 #basecite("1") 的 36 个模块及 #basecite("2") 的 16 个模块，另有 38 个统一理论证明模块和一个汇总导入模块。前者的制备与评分、后者的谱统计与最低层论证，分别通过同一密度矩阵的谱见证与实迹配对衔接。

#sub[哪些步骤接受了检查]

证明文件 Paper.lean 按 D1--D3 和 T1--T11 逐条重述定义和主定理，再调用证明库核验。逐式审校表链接到每个显示公式的推导。本次补证包括式（4）的余项与唯一性、奇异态的支撑与相对熵、线性重构的唯一解、最低重叠条件的等价性及两幅图的解析依据。

在仅含外部依赖的环境中，Lean 内核重放 91 个项目模块的 1,742 个不同声明。另核验 315 个互异名称均为定理，其中统一理论 250 个，两篇原稿 65 个。传递公理仅有命题外延、经典选择和商类型相容性。

#sub[验证的边界]

内核检查 Lean 命题及证明，论文与这些命题之间的对应由审校核对。图形渲染、文献评述、噪声下的统计可行性和制备假设的物理真实性不在证明范围内。复验说明列出版本、命令、声明签名和完整重放记录。

#block(width:100%,above:8pt)[#text(size:10pt,fill:teal)[#link(repo.replace("/tree/","/blob/")+"/REVIEW.md")[逐式审校]  ·  #link(repo.replace("/tree/","/blob/")+"/verification/README.md")[复验说明]  ·  #link(repo.replace("/tree/","/blob/")+"/verification/SIGNATURES.txt")[声明签名]  ·  #link(repo.replace("/tree/","/blob/")+"/verification/REPLAY.txt")[内核重放]]]

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Paper.lean#L28")[Paper.D1] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Paper.lean#L55")[Paper.T1] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Paper.lean#L96")[Paper.T3] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Paper.lean#L147")[Paper.T6] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Paper.lean#L159")[Paper.T7] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Paper.lean#L224")[Paper.T11]]

#pagebreak()

#head("12")[讨论与结论] <sec-12>

#sub[定义统一到什么程度]

对最大混合参照和同一不变评分空间，定义 3 用非负测度保留两项信息。权重 $b delta_b$ 给出先验 $b$ 的预测增益，$d t \/ ln 2$ 给出以比特计的相对熵。单次最优增益与比特数的归一化不同。

若第二种制备任意，两个谱不足以确定相对本征基。等先验下，取两次 $\| 0 chevron.r$ 的预测总量为零，改为 $\| 0 chevron.r$ 与 $\| 1 chevron.r$ 后总量为一，输入仍全为纯态。共同幺正作用保持式（2）的最优值。

#sub[守恒命题的层次]

两张任意态之间，所有测度下的总量分别相同等价于等谱。固定一个测度通常不足。对混合封闭且达到 $u$ 的历史族，或对由保单位通道联系的一对态，额外的结构使两种单标量守恒可以互推。实际准备定理则直接导出等谱，进而导出全部这些总量的守恒。

文献 #basecite("2") 定理 18 对单条完整常系数线性轨道另有解析论证。定理 6 用的是全族混合假设，本工程未形式化该单轨道解析论证。若先改用共同支撑，再改变维数和最大混合参照，则预测值也可能改变。

#sub[结论]

有限维整态的谱及其重数是这些守恒判据共同确定的对象。固定群下，称和序仍可彼此转移。由总量守恒本身推不出子系统守恒、引力质量或空间尺度的变化规律，后两者还需 #basecite("1") 的物理约束与独立标定。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Contrast.lean#L10")[identical\_total] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Contrast.lean#L23")[orthogonal\_total] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Binary.lean#L97")[pair\_conservation] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Master.lean#L31")[universal\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Correspondence.lean#L74")[family\_total\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Correspondence.lean#L98")[drift\_iff\_every\_total]]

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
