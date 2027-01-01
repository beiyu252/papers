#import "layout.typ": *
#show: frame.with(true, "称序信息的统一定义与守恒定理", "称序信息的统一定义与守恒定理")

#opener(true, [称序信息的统一定义与守恒定理], [从二元预测和熵刚性到量子场与引力])

#sub[摘要] <sec-front>

固定有限维量子系统的最大混合参照和不变评分空间。沿制备先验改变同一个二元预测实验，可分别得到预测与相对熵定义下的称和序。等先验增益 $G$ 是一个点值，熵亏损 $E$ 是整条曲线的加权积分。

记 $G_t$ 为先验 $t$ 下的最优增益。对含零本征值的态也有

$ log_2 d - S_("vN") \( rho \) = frac(1, ln 2) integral_0^1 frac(G_t \( rho \), t) thin dif t . $

两种总量守恒在任意历史族上普遍等价当且仅当 $d lt.eq 2$。固定实线性方程下，正长度区间内的合法性与等熵强制等谱。给定生成元后在任意指定开集内选点，精确保证是 $d^2 + 1$ 次。

不预设整体幺正演化。有限维中我们用可追溯制备刻画全态守恒。无限维中对固定态对建立谱表示与误差比较，由完整柯西数据推出切片守恒。膨胀背景上的量子张量模给出正有限实例，指定高斯表示中无端点幺正实现。Lean 4 核验数学推导。现实宇宙的适用性仍需物理证据。

#v(1fr)
#block(width:100%, inset:(top:9pt), stroke:(top:0.58pt+rule))[
  #labeltext[关键词] #h(6pt)#text(size:10.4pt,fill:steel)[称序守恒、量子相对熵、二元预测、熵刚性、量子场、引力、Lean 4]
]

#pagebreak()

#head("")[目录一　定义与守恒律] <sec-contents>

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

#sub[记号约定]

物理时间 $s$、先验 $t$ 与保留输入的混合比例 $r$ 相互独立。固定 $d gt.eq 1$，$a = 1 \/ d$，$u = a I$。谱包含重数和零值。第 14--35 节局部重用字母，特别是 $a$ 也用于聚点，$t$ 也用于时间。

$ln$ 是自然对数。冯·诺依曼熵与相对熵 $D_2$ 以比特计，角标指对数底。群上的概率测度为 $mu$，先验上的权重为 $nu$。

#sub[阅读路径]

第 11--13 节比较两种守恒的条件。第 11.10 节提出单轨道问题，第 14--20 节证明全轴定理。下一页列出有限时间与采样结果。

#pagebreak()

#head("")[目录二　有限时间与采样] <sec-window>

#tocrow("21", [有限时间足以决定整条轨道], <sec-21>, sub: false)
#tocrow("22", [解析读数与秩], <sec-22>, sub: false)
#tocrow("23", [漂移数据只需一个合法初值], <sec-23>, sub: false)
#tocrow("24", [不指定生成元时怎样检验], <sec-24>, sub: false)
#tocrow("25", [从局部平移张成的空间恢复模型], <sec-25>, sub: false)
#tocrow("26", [只在谱上施加条件], <sec-26>, sub: false)
#tocrow("27", [维数不限时的精确采样条件], <sec-27>, sub: false)
#tocrow("28", [固定维数的有限检验], <sec-28>, sub: false)
#tocrow("29", [固定参数时孤立的解析零点], <sec-29>, sub: false)
#tocrow("30", [只测熵时的显式充分样本数], <sec-30>, sub: false)
#tocrow("31", [固定生成元也无法克服的下界], <sec-31>, sub: false)
#tocrow("32", [读数有误差时的精确判据], <sec-32>, sub: false)
#tocrow("33", [同时允许矩阵测量误差], <sec-33>, sub: false)
#tocrow("34", [两种误差必须在同一批样本上受控], <sec-34>, sub: false)
#tocrow("35", [已知生成元时的精确采样数], <sec-35>, sub: false)

#sub[有限时间是否足够]

直接结论见定理 39。证明先在第 22 节排除零特征值引起的对数奇性，再调用第 14--19 节。定理 47、49 分别处理可见矩阵不服从固定方程及只给谱矩的情形。

#sub[采样问题先固定量词]

维数不限时见定理 51。固定维数后，整谱或漂移见定理 53。只读熵时，未知生成元见定理 55，已知生成元的精确阈值见定理 69、70。误差判据见定理 65 和式（305）。

下一页给出不假定整体幺正的研究路线及形式化索引。

#pagebreak()

#head("")[目录三　量子场与引力] <sec-cosmos>

#tocrow("36", [不预设整体幺正的守恒问题], <sec-36>, sub: false)
#tocrow("37", [两个代价定义的称序], <sec-37>, sub: false)
#tocrow("38", [参照态从哪里来], <sec-38>, sub: false)
#tocrow("39", [无限维的积分与谱], <sec-39>, sub: false)
#tocrow("40", [有聚点的先验读数决定整个谱], <sec-40>, sub: false)
#tocrow("41", [物理历史、规范和柯西数据], <sec-41>, sub: false)
#tocrow("42", [膨胀时空中的无限模系统], <sec-42>, sub: false)
#tocrow("43", [一个膨胀宇宙中的量子场实例], <sec-43>, sub: false)
#tocrow("44", [从场生成元到冯诺依曼代数], <sec-44>, sub: false)
#tocrow("45", [现实宇宙的适用性与引力补证], <sec-45>, sub: false)
#tocrow("46", [形式化范围与复验], <sec-46>, sub: false)
#tocrow("47", [讨论与结论], <sec-47>, sub: false)
#tocrow("", [参考文献一], <sec-refs>, sub: false)
#tocrow("", [参考文献二　量子场与引力], <sec-fieldrefs>, sub: false)

#sub[从制备到物理演化]

第 36 节保留有限维整态定义。第 37--40 节扩展到指定的两个输入，先验用 $t$ 或 $s$ 表示，$K$ 用自然对数。第 41--44 节由场方程导出守恒，$tau$ 表示共形时间。第 45 节区分物理输入与已证结论。

#sub[如何核查]

页脚链接至 Lean 源码。审校表列出 D1--D10、T1--T98、484 个编号公式和 245 个辅助步骤。第 46 节给出复验入口。

#pagebreak()

#head("1")[问题、已有工作与主要结果] <sec-1>

在一个封闭的量子实验中，可以问测量结果能使预测误差减少多少，也可以问整态距离最大混合态还差多少熵。前者依赖制备协议和损失函数，后者只依赖谱。若要比较两种守恒律，第一步是固定它们共同描述的实验。

#sub[两种出发点]

文献 #basecite("1") 第 23 至 25 节通过受限评分和剩余实验定义称与序，其单态版本以 $u$ 为独立参照。文献 #basecite("2") 第 1 节对紧群平均态 $sigma$ 定义 $D_2 \( sigma parallel u \)$ 和 $D_2 \( rho parallel sigma \)$。本文将前者的评分限制取为同一群作用的不变空间，由此实现逐项对应。文献 #basecite("1") 第 3 节的非线性尺度分解另见第 8 节。

量子平方损失估计可追溯至 Personick #basecite("3")。二元实验中的风险与散度已有系统理论 #basecite("4")。相对熵与卡方散度的积分关系见 #basecite("5")。群平均带来的熵增量正是相对熵不对称度 #basecite("6")。这些结果为下面的换算提供背景。

#sub[从定义到守恒]

第 2--4 节从同一个实验导出两种定义。第 5--10 节研究迫使等谱的测量与制备条件。第 11--13 节区分互推命题的量词，给出精确判据、最少读数和连续历史的维数门槛。

第 11.10 节提出单轨道问题，第 14--35 节处理全轴延拓、有限区间与采样。第 36--45 节从制备、可观测量和柯西演化导出守恒条件，并分析引力例子。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Bridge.lean#L58")[first\_paper] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Information.lean#L42")[prediction\_case] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperOrbit.lean#L22")[Paper.T28] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L49")[Paper.T71] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperClosure.lean#L26")[Paper.T96]]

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

定理 28 证明反向在全轴合法时成立。第 15--16 节补全 #basecite("2") 第 17 节的解析延拓。定理 39 进一步只要求在任意短的开区间或有实聚点的样本上合法且等熵。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L86")[Paper.T18] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Orbit.lean#L28")[Orbit.shifted] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Orbit.lean#L55")[Orbit.state] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Orbit.lean#L74")[Orbit.resolvent] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Autonomous.lean#L52")[Orbit.autonomous] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Autonomous.lean#L66")[exact\_failure] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperOrbit.lean#L22")[Paper.T28] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSamples.lean#L21")[Paper.T35] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperWindow.lean#L16")[Paper.T39]]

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

#head("21")[有限时间足以决定整条轨道] <sec-21>

设 $d gt.eq 1$，$cal(D)_d$ 为 $d$ 阶密度矩阵的集合。仍记 $E = log_2 d - S_("vN")$。在维数固定时，等熵与等熵亏损是同一条件。我们先回答第 11.10 节留下的时间范围问题。

#claim[#strong[定理 39　有限区间。] 设 $a < b$，$A$ 在 $\[ a \, b \]$ 上连续。在开区间内，$A$ 是密度矩阵，满足一个固定的实线性方程，且 $E \( A \( t \) \) = c$。则存在唯一的全实轴解 $B$ 延拓 $A$。它在每个实时间都是密度矩阵，带重数的谱恒定，且 $E \( B \( t \) \) = c$。]

#numbered("203", [$ dot(A) \( t \) = L \( A \( t \) \) \, #h(1.4em) L : M_d \( bb(C) \) arrow.r M_d \( bb(C) \) . $]) <eq-203>

取任意 $s in \[ a \, b \]$。唯一可能的延拓是

#numbered("204", [$ B \( t \) = exp \( \( t - s \) L \) A \( s \) \, #h(1.4em) t in bb(R) . $]) <eq-204>

#sub[证明次序]

先求出矩阵值解析解。再从观测数据恢复全轴合法性和等熵。最后才能使用定理 28 的有界轨道论证。第 21.1--22.4 节证明一个更强的采样命题，从中直接得到本定理。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperWindow.lean#L16")[Paper.T39] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperWindow.lean#L26")[Paper.T39\_samples] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperWindow.lean#L31")[Paper.T39\_bounded] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/WindowFlow.lean#L82")[Window.Solves.unique] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PartialOrbit.lean#L32")[at\_limit]]

#pagebreak()

#head("21.1")[把合法性和读数合成一次观测] <sec-21-1>

下文用 $J$ 表示任意实区间，可开、闭、半开或无界。记 $"Sol"_J \( L \, A \)$ 表示 $A$ 在 $J$ 上连续，在内部可微并满足式（203）。若 $A$ 在区间外也有赋值，这些值完全不参与条件。

#numbered("205", [$ R \( X \, c \) med arrow.l.r.double med X in cal(D)_d med upright(" and ") med E \( X \) = c . $]) <eq-205>

式（205）只对合法态读取熵。记 $a in S'$ 表示每个半径 $r > 0$ 都有 $t in S$ 满足 $0 < \| t - a \| < r$。聚点 $a$ 可以是缺失的端点，也可以只从一侧接近。

#sub[定理 39 的采样形式]

保留区间上的方程与连续性。其余假设可以同时减至

#numbered("206", [$ S subset.eq J \, #h(1.4em) S' eq.not ∅ \, #h(1.4em) R \( A \( t \) \, c \) quad \( t in S \) . $]) <eq-206>

此时仍有定理 39 的全部结论。特别地，有界的无限集已经足够。区间内部的任一非空开段都提供这种样本。第 27 节证明，在维数不限且采样集有界时，“无限”还是必要的。

#sub[单侧的例子]

设 $J = \( a \, b \)$，$a < b$，在 $t_n = a + \( b - a \) \/ \( n + 2 \)$ 处有同一合法读数，$n = 0 \, 1 \, dots.h$。这列时刻严格递减至 $a$。尽管 $A \( a \)$ 没有给出，延拓的端点值也由区间上的矩阵解唯一确定。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperWindow.lean#L26")[Paper.T39\_samples] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperWindow.lean#L31")[Paper.T39\_bounded] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AnalyticStates.lean#L20")[read\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AccumulationSets.lean#L14")[bounded\_samples] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/WindowSamples.lean#L31")[Window.independent]]

#pagebreak()

#head("21.2")[端点处的唯一延拓] <sec-21-2>

固定 $u < v$ 属于 $J$，在 $\( u \, v \)$ 内选 $m$。由于有限维线性算子是 Lipschitz 的，以 $A \( m \)$ 为初值的全轴解 $B_m$ 与 $A$ 在 $\[ u \, v \]$ 上相同。这里用到闭区间上的解唯一性，它只要求区间内部有导数，两个端点处连续。

#numbered("207", [$ B_m \( u \) = A \( u \) \, #h(1.4em) B_m \( v \) = A \( v \) . $]) <eq-207>

固定 $s in J$，取式（204）为 $B_s$。对任意 $t in J$ 且 $t eq.not s$，用 $s \, t$ 作上述两个端点。$B_m$ 与 $B_s$ 在 $s$ 相等，同一方程的全轴解唯一性使它们处处相等。于是 $A \( t \) = B_s \( t \)$。单点区间无需比较。

#sub[延拓与生成元的区别]

任意两个延拓即使分别满足不同的固定线性方程，只要在有实聚点的时刻集上相同，实解析唯一性就使两条曲线一致。算子本身只需在轨道张成的实子空间上一致。

#numbered("208", [$ \( L_1 - L_2 \) B \( t \) = 0 #h(1.4em) \( t in bb(R) \) . $]) <eq-208>

#sub[为何写明端点连续性]

若只看开区间，可完全省去端点数据。如果另给端点值却不要求连续，就可将内部的常值纯态在端点改成最大混合态。维数至少为二时，这个端点与内部的谱不同，也不可能是同一解的连续延拓。

仅对式（204）的矩阵解 $B$ 而言，我们还没有正性、归一化或有界性。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/WindowFlow.lean#L48")[segment] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/WindowFlow.lean#L62")[Window.Solves.pair] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/WindowFlow.lean#L35")[unique\_at] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/WindowFlow.lean#L68")[agree] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/WindowSamples.lean#L31")[Window.independent]]

#pagebreak()

#head("21.3")[为何必须处理正性] <sec-21-3>

实线性方程可以在整个实轴上有解，而解只在一个有限区间内是密度矩阵。最小的直观例子是两能级系统。取

#numbered("209", [$ A \( t \) = "diag" \( t \, 1 - t \) \, #h(1.4em) H = "diag" \( 1 \, - 1 \) . $]) <eq-209>

#numbered("210", [$ L \( X \) = upright(R e) thin "Tr" \( X \) thin H \, #h(1.4em) dot(A) \( t \) = L \( A \( t \) \) . $]) <eq-210>

迹恒为一。半正定要求两个对角元同时非负，因此

#numbered("211", [$ A \( t \) in cal(D)_2 quad arrow.l.r.double quad 0 lt.eq t lt.eq 1 . $]) <eq-211>

两个端点同谱，熵均为零。中点为 $I \/ 2$。仅凭区间内处处合法和端点读数相同，不能恢复区间等谱。反过来，若先把正性同厄米性一样按解析恒等式延拓，就会在这个例子上得出错误结论。

#fig("figures/lifetime.svg", alt:"二能级解的谱与合法区间内的熵")

#cap[图 7　实线表示合法区间上的两个特征值（A）与熵（B）。虚线给出线性解在区间外的特征值，此时至少有一个为负。]

#sub[将要排除的情形]

一个实解析本征值分支可能在区间边界过零。若一侧有等熵样本聚到该点，分支还能穿过零点吗？下面证明它必须在邻域内恒为零。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FiniteLifetime.lean#L33")[ShortExamples.dynamics] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FiniteLifetime.lean#L22")[legal] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FiniteLifetime.lean#L52")[endpoints] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FiniteLifetime.lean#L43")[finite\_lifetime] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FiniteLifetime.lean#L48")[level\_finite]]

#pagebreak()

#head("21.4")[先延拓等式约束] <sec-21-4>

设 $B : bb(R) arrow.r M_d \( bb(C) \)$ 实解析。暂时只用样本上的合法性，且有 $a in S'$。伴随是连续实线性映射，因此以下两个实解析函数在 $S$ 上为零。

#numbered("212", [$ t mapsto B \( t \)^(*) - B \( t \) \, #h(1.4em) t mapsto upright(R e) thin "Tr" B \( t \) - 1 . $]) <eq-212>

恒等定理使它们在整条实轴上消失。厄米矩阵的迹为实数，故迹为一。此时谱是实的，幂和 $m_j \( t \) = "Tr" \( B \( t \)^j \)$ 解析。第 19 节的分裂定理只要求实根和解析幂和，因而在 $a$ 附近给出解析标号 $u_1 \, dots.h \, u_d$。

#numbered("213", [$ sum_i u_i \( t \)^j = m_j \( t \) \, #h(1.4em) j = 0 \, 1 \, dots.h $]) <eq-213>

在该邻域内，合法性恰好是所有 $u_i gt.eq 0$。这个不等式目前只在样本上有保证。式（213）的标号允许重根合并、分裂或交换次序。证明没有对排好序的本征值求导。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AnalyticStates.lean#L30")[hermitian\_global] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AnalyticStates.lean#L42")[trace\_global] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ReadingPropagation.lean#L17")[fit\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AnalyticSplitting.lean#L15")[analytic\_splitting]]

#pagebreak()

#head("22")[解析读数与秩] <sec-22>

#claim[#strong[定理 40　解析读数的延拓。] 设 $B : bb(R) arrow.r M_d \( bb(C) \)$ 与 $r : bb(R) arrow.r bb(R)$ 均实解析。若 $R \( B \( t \) \, r \( t \) \)$ 在一组有实聚点的时刻成立，则它在实轴上处处成立，而且 $B$ 的秩恒定。]

#strong[局部形式。] 若 $B$ 已知处处合法，$E \( B \( t \) \)$ 在 $a$ 处实解析当且仅当矩阵秩在 $a$ 的某个邻域恒定。存在某个如定理 40 所述的全轴解析读数，也等价于全轴合法且秩恒定。

#sub[局部方程]

设 $a$ 为样本聚点。用第 21.4 节的标号，把读数换成自然对数。记 $phi.alt \( x \) = x ln \| x \|$，约定 $phi.alt \( 0 \) = 0$。在样本处有

#numbered("214", [$ u_i \( t \) gt.eq 0 \, #h(1.4em) sum_i phi.alt \( u_i \( t \) \) = r \( t \) ln 2 - ln d = : C \( t \) . $]) <eq-214>

引入负数上的 $phi.alt$ 只为分析局部奇性。没有给非正矩阵定义量子熵。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperWindow.lean#L36")[Paper.T40] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperWindow.lean#L41")[Paper.T40\_local] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RankProfile.lean#L48")[profile\_iff\_rank] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RankContact.lean#L27")[rank\_near] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ReadingPropagation.lean#L38")[open\_profile]]

#pagebreak()

#head("22.1")[零本征值处的单侧检验] <sec-22-1>

若 $u_i$ 的芽不恒为零，写成 $\( t - a \)^(n_i) v_i \( t \)$，其中 $v_i \( a \) eq.not 0$。定义两个解析函数，求和只取这类分支。

#numbered("215", [$ U = sum_i u_i ln \| v_i \| \, #h(1.4em) V = sum_i n_i u_i . $]) <eq-215>

在去心邻域内，左边的熵型和等于 $U + V ln \| t - a \|$。因此样本上有

#numbered("216", [$ C - U = V ln \| t - a \| . $]) <eq-216>

由第 19.8 节，$C - U$ 和 $V$ 都是零芽。具体地，若 $V$ 不是零芽，$\( C - U \) \/ V$ 是亚纯芽。乘以 $t - a$ 后沿样本趋零，所以奇点可去，但差商沿样本趋于负无穷。若 $V$ 是零芽，解析唯一性立即处理 $C - U$。

关键在于样本上的 $n_i u_i$ 全部非负。它们的和为零，故 $n_i > 0$ 的分支在这些样本上全为零。解析唯一性迫使每条这样的分支成为零芽。这排除了任何在 $a$ 处消失而又能离开零的分支。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/EntropyContact.lean#L18")[vanished] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/EntropyContact.lean#L37")[pattern] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RankEntropy.lean#L16")[log\_term] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LogSingularGerm.lean#L46")[log\_coefficients] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LogSingularGerm.lean#L18")[Splitting.log\_obstruction]]

#pagebreak()

#head("22.2")[从一次聚集到全实轴] <sec-22-2>

由连续性，$u_i \( a \) gt.eq 0$。前页表明存在一个对全部分支共同有效的邻域，其中每条分支或恒零，或处处严格为正。于是式（214）的左边在此解析，等式由解析唯一性成立于整个邻域。

#numbered("217", [$ H = { t : R \( B \( t \) \, r \( t \) \) } \, #h(1.4em) H' subset.eq "int" H . $]) <eq-217>

#sub[不依赖全局本征值编号的延拓]

记 $O = "int" H$。由假设和式（217），$O$ 非空。若 $b in overline(O) \\ O$，则每个去心邻域都遇到 $O$，从而遇到 $H$。由同一式得到 $b in O$，矛盾。故

#numbered("218", [$ overline(O) = O \, #h(1.4em) O = bb(R) . $]) <eq-218>

这一步同时建立合法性与读数等式。现在每点都是 $H$ 的聚点，局部正分支条数恒定。这个数是矩阵秩，故它在实轴上恒定，定理 40 的正向得证。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/EntropyContact.lean#L59")[Contact.neighborhood] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ReadingPropagation.lean#L38")[open\_profile] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AccumulationSets.lean#L24")[propagates] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ReadingPropagation.lean#L50")[profile] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RankContact.lean#L27")[rank\_near]]

#pagebreak()

#head("22.3")[秩何时允许熵解析] <sec-22-3>

设 $B$ 为全轴解析密度矩阵曲线。若 $E \( B \( t \) \)$ 在 $a$ 解析，用它自己的解析芽作式（214）的读数。第 22.1 节只在 $a$ 附近使用 $r$ 的解析性，故所有在 $a$ 为零的标号都在邻域内为零。

#numbered("219", [$ "rank" B \( t \) = \# { i : u_i \( t \) eq.not 0 } . $]) <eq-219>

反之，若秩在邻域内恒定，在 $a$ 非零的各标号缩小邻域后仍非零。由式（219），其余标号没有一个能变为非零。每个正分支的对数解析，每个零分支贡献恒零，故熵解析。

#numbered("220", [$ E compose B med upright("analytic at ") a quad arrow.l.r.double quad "rank" B med upright("locally constant at ") a . $]) <eq-220>

若全轴合法且秩恒定，用 $r = E compose B$ 即得定理 40 中所需的解析读数。反向已由第 22.2 节证明。此处并未证明各个正本征值本身不变。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperWindow.lean#L41")[Paper.T40\_local] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RankContact.lean#L22")[rank\_slots] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RankContact.lean#L45")[fixed\_slots] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RankProfile.lean#L14")[analytic\_of\_rank] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RankProfile.lean#L48")[profile\_iff\_rank]]

#pagebreak()

#head("22.4")[单个熵水平的精确二分] <sec-22-4>

对任意全轴矩阵解 $B$，记 $F_c = { t : R \( B \( t \) \, c \) }$。称 $B$ 刚性，指它处处合法且带重数的谱与时间无关。

#claim[#strong[定理 41　联合水平集。] 固定实线性方程的解刚性，当且仅当至少有一个 $F_c$ 有实聚点。对任意 $c$，$F_c$ 或等于实轴，或在每个紧区间内只有有限多个点。]

#numbered("221", [$ F'_c eq.not ∅ quad arrow.l.r.double quad F_c = bb(R) . $]) <eq-221>

#strong[证明。] 解 $B$ 实解析。若 $F_c$ 有实聚点，由定理 40 取 $r = c$ 得式（221）。现在 $B$ 是全轴密度矩阵曲线，可以使用紧性带来的有界性。定理 28 的闭路延拓证明给出等谱。刚性反推等熵只用谱公式。若某个紧集含无穷多个命中点，紧性就会给出实聚点。

对第 21.2 节的唯一延拓应用本定理，式（206）给出刚性。由此也完成定理 39 的证明。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperWindow.lean#L46")[Paper.T41] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PartialOrbit.lean#L32")[at\_limit] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PartialOrbit.lean#L39")[accumulation\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PartialOrbit.lean#L55")[Contact.finite\_hits] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperOrbit.lean#L22")[Paper.T28] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperWindow.lean#L26")[Paper.T39\_samples]]

#pagebreak()

#head("23")[漂移数据只需一个合法初值] <sec-23>

对厄米矩阵 $X$，用 $P_lambda \( X \)$ 表示整个 $lambda$ 本征空间的正交投影，零本征值也在内。记 $Q_L \( X \)$ 表示 $X$ 厄米且满足

#numbered("222", [$ "Tr" \( P_lambda \( X \) L \( X \) \) = 0 quad \( lambda in "spec" X \) . $]) <eq-222>

#claim[#strong[定理 42　漂移采样。] 设 $"Sol"_J \( L \, A \)$ 且 $A \( b \)$ 在某个 $b in J$ 合法。若 $S subset.eq J$ 有实聚点，且在 $S$ 上满足 $Q_L \( A \( t \) \)$，则唯一的全轴延拓刚性。无需 $b in S$。]

#strong[证明。] 延拓为 $B$ 并恢复全轴厄米性。取 $m_n \( t \) = upright(R e) "Tr" \( B \( t \)^n \)$。对 $n gt.eq 1$，由迹的循环性和谱分解，在样本时刻有

#numbered("223", [$ m'_n = n sum_lambda lambda^(n - 1) upright(R e) "Tr" \( P_lambda L \( B \) \) = 0 . $]) <eq-223>

每个 $m'_n$ 解析，故恒零。全谱等于 $B \( b \)$ 的谱，合法性随之成立。反向对刚性解处处有式（222）。锚点不能无条件删除，常零矩阵也通过所有漂移检验。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperWindow.lean#L52")[Paper.T42] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DriftSamples.lean#L60")[drift\_limit] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DriftSamples.lean#L42")[constant\_moments] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DriftSamples.lean#L70")[Contact.stationary\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/WindowSamples.lean#L39")[drift]]

#pagebreak()

#head("23.1")[漂移与谱的微分等价] <sec-23-1>

#claim[#strong[定理 43　区间等价。] 密度矩阵曲线在区间 $J$ 上连续、在内部可微。则它等谱当且仅当每个内点、每个谱层满足 $"Tr" \( P_lambda dot(A) \) = 0$。若再有固定实线性方程且 $J$ 非退化，下式成立。]

#numbered("224", [$ E med upright("constant") med arrow.l.r.double med upright("isospectral") med arrow.r.double med G med upright("constant") . $]) <eq-224>

#strong[证明。] 零漂移使式（223）中各幂迹导数为零。对 $u < v$ 属于 $J$，在 $\[ u \, v \]$ 用中值定理，得所有幂和在两端相等。有限插值恢复重数。

反之，等谱使各幂迹恒定。对固定内点和固定谱值，取在该谱值为一、其余谱值为零的插值多项式。把幂迹导数逐项除以阶数再线性组合，得到该谱块的漂移实部为零。速度厄米，因为伴随与实微分交换。两个厄米矩阵乘积的迹为实数，所以完整复迹为零。

最后用定理 39 和谱公式即得式（224）。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperWindow.lean#L57")[Paper.T43] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperWindow.lean#L61")[Paper.T43\_linear] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/IntervalDifferential.lean#L45")[differential\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/IntervalDifferential.lean#L34")[hermitian\_deriv] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/IntervalDifferential.lean#L18")[zero\_interior]]

#pagebreak()

#head("23.2")[直接观测两项相对熵的和] <sec-23-2>

取 $u = I \/ d$。设在采样时刻有两个态 $A = A \( t \)$ 与 $sigma = sigma \( t \)$，满足第 4.2 节使用的矩匹配。即对每个 $n gt.eq 0$ 有

#numbered("225", [$ upright(R e) "Tr" \( sigma^n A \) = upright(R e) "Tr" \( sigma^(n + 1) \) . $]) <eq-225>

#claim[#strong[定理 44　称序和的稀疏观测。] 设 $"Sol"_J \( L \, A \)$ 且 $S subset.eq J$ 有实聚点。只在 $S$ 要求上述条件和下式的共同值 $C$。则 $C$ 有限，唯一全轴延拓刚性，其熵亏损处处为 $C$。]

#numbered("226", [$ D_2 \( sigma parallel u \) + D_2 \( A parallel sigma \) = C \, #h(1.4em) C in bb(R) union { + oo } . $]) <eq-226>

#strong[证明。] 由式（225）插值得到 $"supp" A subset.eq "supp" sigma$，再对正谱上的对数插值。两项有限且和为 $E \( A \)$。取一个样本确定实常数，余下每次观测即式（205），应用定理 39。

连续酉表示的紧群平均满足矩匹配。更一般地，$sigma \( t \)$ 只需在采样处给出，各样本之间无需连续，也无需共享一个平均操作。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperWindow.lean#L67")[Paper.T44] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/WindowTotals.lean#L16")[source\_samples] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/WindowTotals.lean#L25")[matching\_bits] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/WindowTotals.lean#L44")[compact\_samples]]

#pagebreak()

#head("23.3")[两个方向各缺什么条件] <sec-23-3>

#sub[有固定生成元，只有预测增益恒定]

限制第 11.10 节的三维周期轨道到 $J = \[ 0 \, pi \/ 2 \]$。生成元不变，两个端点的熵亏损已经不同。在这段有限时间内有

#numbered("227", [$ G \( A \( t \) \) = 1 \/ 5 \, #h(1.4em) E \( A \( pi \/ 2 \) \) < E \( A \( 0 \) \) . $]) <eq-227>

#sub[有解析性，只有熵恒定]

对每个 $d gt.eq 3$，第 11.8--11.9 节的局部坐标还能给出全轴解析、周期且处处正定的密度矩阵曲线。固定熵坐标，让预测坐标沿一条足够短的正弦曲线变化。于是

#numbered("228", [$ E \( A \( t \) \) = E \( A \( 0 \) \) \, #h(1.4em) G \( A \( pi \/ 2 \) \) eq.not G \( A \( 0 \) \) . $]) <eq-228>

由定理 43，这条曲线在 $J$ 上也不可能满足任何固定实线性方程。把矩阵元解析性单独当成动力学条件，最多只能使用定理 40，不能由等熵推出等谱。

下三节分别考察可观测矩阵上的生成元、允许隐藏变量的线性系统、以及只对谱矩提出的条件。它们回答三个不同的必要性问题。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/WindowExamples.lean#L25")[prediction\_only] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/WindowExamples.lean#L33")[analytic\_only] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L86")[Paper.T18] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperWindow.lean#L61")[Paper.T43\_linear]]

#pagebreak()

#head("24")[不指定生成元时怎样检验] <sec-24>

记 $cal(R)_J$ 表示 $A$ 在 $J$ 连续、内部可微。记 $C_m$ 表示任取 $0 lt.eq k lt.eq m$、内部时刻 $t \, s_1 \, dots.h \, s_k$ 和实系数 $a_i$，都有

#numbered("229", [$ A \( t \) = sum_(i = 1)^k a_i A \( s_i \) med arrow.r.double med dot(A) \( t \) = sum_(i = 1)^k a_i dot(A) \( s_i \) . $]) <eq-229>

#claim[#strong[定理 45　线性关系检验。] 设 $J$ 为区间。若 $A$ 在内部取厄米值，则下式成立。对一般复矩阵值曲线将下标换成 $2 d^2$。]

#numbered("230", [$ \( exists L \) med "Sol"_J \( L \, A \) quad arrow.l.r.double quad cal(R)_J med upright(" and ") med C_(d^2) . $]) <eq-230>

必要性由线性立即得到。特别地，若回到同一点，则速度必须相同。充分性要求把所有可见关系同时保留下来。有限的长度界并未把对时间的全称量化改为有限次取样。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperDynamics.lean#L21")[Paper.T45] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/IntervalGenerator.lean#L37")[general] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/IntervalGenerator.lean#L49")[Relations.hermitian] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LinearConsistency.lean#L38")[Relations.sufficient]]

#pagebreak()

#head("24.1")[从可见关系构造算子] <sec-24-1>

设 $V$ 为内部矩阵值的实张成空间，维数为 $r$。在这些值中取一组基 $A \( s_1 \) \, dots.h \, A \( s_r \)$。厄米矩阵有 $d$ 个实对角元和 $d \( d - 1 \) \/ 2$ 个独立复非对角元，故 $r lt.eq d^2$。

#numbered("231", [$ L_0 (sum_(i = 1)^r b_i A \( s_i \)) = sum_(i = 1)^r b_i dot(A) \( s_i \) . $]) <eq-231>

用式（229）把任意 $A \( t \)$ 的基展开传给速度，得到 $L_0 A \( t \) = dot(A) \( t \)$。将 $L_0$ 在任一补空间上延拓为零即可。即使 $V$ 维数为零，空和检验也保证所有对应速度为零。这样证明了定理 45。

#sub[实际维数与统一上界]

若已知 $r$，只需检验 $C_r$。更具体地，选定上述一组基后，只需对每个 $t$ 检验相对于这组基的展开。迹一矩阵位于实仿射超平面，其实线性张成空间仍可有 $d^2$ 维。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LinearConsistency.lean#L25")[extend\_independent] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LinearConsistency.lean#L38")[Relations.sufficient] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/IntervalGenerator.lean#L49")[Relations.hermitian] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/HermitianSpace.lean#L78")[herm\_dimension]]

#pagebreak()

#head("24.2")[关系长度少一项就会失效] <sec-24-2>

#claim[#strong[定理 46　关系长度的最优性。] 对每个 $d gt.eq 2$，存在实解析曲线，在 $\[ - 1 \, 1 \]$ 上处处为正定密度矩阵，满足 $C_(d^2 - 1)$，却没有固定实线性生成元。一般复矩阵情形，$2 d^2 - 1$ 项也不够。]

#strong[证明。] 先在 $bb(R)^m$ 中取 $m gt.eq 2$。令

#numbered("232", [$ q \( t \) = frac(1 + t^3, 2) \, #h(1.4em) v \( t \) = \( 1 \, q \( t \) \, dots.h \, q \( t \)^(m - 1) \) . $]) <eq-232>

任取 $j lt.eq m$ 个不同时刻。截取前 $j$ 个坐标，得到节点互异的范德蒙德矩阵，故这 $j$ 个向量线性无关。在式（229）中若 $k lt.eq m - 1$，移项后至多有 $m$ 个不同的时刻。合并重复时刻的系数后，所有系数只能为零。因而任何速度赋值都通过这类检验。

但 $v' \( 0 \) = 0$ 且 $v$ 非恒定。对任意实线性单射 $D$，若 $D v$ 满足固定方程，$L \( D v \( 0 \) \) = 0$。常解与 $D v$ 在零时刻相交，唯一性给出矛盾。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperDynamics.lean#L25")[Paper.T46] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RelationOptimal.lean#L17")[moment\_independent] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ShortRelations.lean#L18")[automatic] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FlatCurve.lean#L40")[flat] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FlatCurve.lean#L56")[Relations.impossible]]

#pagebreak()

#head("24.3")[把反例放入正定态空间] <sec-24-3>

取 $m = d^2$，选无迹厄米矩阵的一个实基 $H_1 \, dots.h \, H_(m - 1)$。对每个 $i$ 选 $c_i gt.eq 0$，使 $c_i I + H_i$ 半正定。对 $0 lt.eq x_i lt.eq 1$ 有

#numbered("233", [$ c_i I + x_i H_i = \( 1 - x_i \) c_i I + x_i \( c_i I + H_i \) succ.curly.eq 0 . $]) <eq-233>

令 $C = 1 + sum_i c_i$。将上式求和再加 $I$ 得严格正性。定义

#numbered("234", [$ D \( x \) = frac(x_0 C I + sum_(i = 1)^(m - 1) x_i H_i, C d) . $]) <eq-234>

迹给出 $x_0$，余下系数由基唯一确定，所以 $D$ 是单射。对式（232）有 $v_0 \( t \) = 1$，且在所取区间内所有坐标都在 $\[ 0 \, 1 \]$。故 $A = D v$ 是所求正定反例。去掉合法性约束时取 $m = 2 d^2$，直接用实线性同构将坐标送到复矩阵空间即可。

#sub[界的对象]

定理 46 判定的是有无固定生成元。只想由读数确定谱时，所需条件可以更弱。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PositiveCube.lean#L32")[cube] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PositiveCube.lean#L22")[segment\_positive] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TraceEmbedding.lean#L28")[place\_trace] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TraceEmbedding.lean#L38")[place\_injective] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TraceEmbedding.lean#L47")[cube\_image]]

#pagebreak()

#head("25")[从局部平移张成的空间恢复模型] <sec-25>

允许观测矩阵只是一个有限维系统的线性输出。设 $J$ 是非退化区间。对每个 $a in J^compose$ 选开区间 $U in.rev a$ 和 $H in.rev 0$，使 $U + H subset.eq J^compose$。考察以 $U$ 为共同定义域的函数空间

#numbered("235", [$ V_(U \, H) = "span"_(bb(R)) { t mapsto A \( t + h \) : h in H } . $]) <eq-235>

称 $A$ 有局部有限平移秩，若它在 $J$ 连续，且每点都可选上述区间使该空间有限维。维数可依点而变。

#claim[#strong[定理 47　实现判据。] 上述条件当且仅当存在唯一的全轴函数 $B$，在 $J$ 与 $A$ 一致，且有如下表示。这里 $M \, b$ 为实线性映射，内部空间有限维。]

#numbered("236", [$ B \( t \) = b \( e^(t M) v \) . $]) <eq-236>

必要性来自指数加法公式。每个平移都是同一线性映射 $w mapsto \( t mapsto b \( e^(t M) w \) \)$ 在 $w = e^(h M) v$ 的像。定理 39 的方程取恒等输出即可。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperDynamics.lean#L33")[Paper.T47] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TranslateCriterion.lean#L51")[Realization.criterion] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TranslateCriterion.lean#L22")[finite\_patch] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TranslateCriterion.lean#L60")[of\_solves] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GlueModels.lean#L50")[one\_patch]]

#pagebreak()

#head("25.1")[连续函数何以可微] <sec-25-1>

证明充分性。取式（235）空间的实坐标 $V = bb(R)^k$。记 $p \( t \)$ 为在 $t$ 的取值映射，$q \( h \)$ 为平移函数的坐标。于是

#numbered("237", [$ p \( t \) q \( h \) = A \( t + h \) \, #h(1.4em) "span" q \( H \) = V . $]) <eq-237>

在逐点收敛拓扑下，$h$ 到平移函数的映射连续。有限维子空间的坐标映射连续，故 $q$ 连续。定义线性子空间

#numbered("238", [$ W = { y in V : exists z in V \, med \( p \( t \) y \)' = p \( t \) z med med \( t in U \) } . $]) <eq-238>

对 $alpha \, beta in H$ 令 $y = integral_alpha^beta q \( s \) thin dif s$。取值映射可移入积分。换元后两个端点同时移动，由微积分基本定理，

#numbered("239", [$ \( p \( t \) y \)' = A \( t + beta \) - A \( t + alpha \) = p \( t \) \( q \( beta \) - q \( alpha \) \) . $]) <eq-239>

因此 $y in W$。取 $beta arrow.r alpha$ 时，平均值 $y \/ \( beta - alpha \)$ 收敛到 $q \( alpha \)$。有限维子空间 $W$ 闭，遂含全部 $q \( alpha \)$，故 $W = V$。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TranslateSpace.lean#L23")[factor] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MovingIntegral.lean#L15")[window\_derivative] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DerivativeSubspace.lean#L27")[averaged] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DerivativeSubspace.lean#L42")[good\_of\_average]]

#pagebreak()

#head("25.2")[构造系统并粘合解析解] <sec-25-2>

取标准基 $e_j$，在式（238）中为每个 $e_j$ 选见证 $z_j$。令 $X_j \( t \) = p \( t \) e_j$。于是矩阵组 $X$ 满足常系数方程，并可由它读出原函数。

#numbered("240", [$ X'_j = sum_i \( z_j \)_i X_i \, #h(1.4em) A \( t \) = sum_i q \( 0 \)_i X_i \( t \) . $]) <eq-240>

令右端的算子为 $M$。在 $U$ 上求导得 $e^(- t M) X \( t \)$ 为常数。因此在 $a$ 的邻域内，$A$ 等于式（236）的一个全轴解析函数。对每个内点重复此论证，就得到 $A$ 在整个内部实解析。

#sub[一处局部表示即够]

固定其中任一全轴表示。由实解析恒等定理，它与 $A$ 在连通的 $J^compose$ 一致。再利用 $J subset.eq overline(J^compose)$ 和连续性纳入端点。两种表示如在 $J$ 一致，其全轴函数必相同。若已知 $A$ 在内部解析，只需在一个内点验证式（235）的有限维性。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LocalSystem.lean#L30")[derive\_system] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LocalSystem.lean#L41")[local\_system] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LocalRealization.lean#L44")[local\_model] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GlueModels.lean#L50")[one\_patch] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GlueModels.lean#L60")[glue]]

#pagebreak()

#head("25.3")[无界内部变量与有界输出] <sec-25-3>

#claim[#strong[定理 48　输出刚性。] 在定理 47 的条件下，若 $S subset.eq J$ 有实聚点且 $S$ 上有共同的合法读数 $c$，则唯一的输出延拓 $B$ 在全轴上刚性并保持读数 $c$。]

由定理 40，$B$ 处处合法且读数恒定，故每个矩阵元有界。设内部变量 $X \( t \) = e^(t M) v$ 取值于 $V$，取有限维复函数空间

#numbered("241", [$ cal(V) = { ell compose X : ell in "Hom"_(bb(R)) \( V \, bb(C) \) \, med sup_t \| ell \( X \( t \) \) \| < oo } . $]) <eq-241>

平移保持此空间。对 $f in cal(V)$，每个非零步长的差商都在其中，且逐点收敛到 $f'$。有限维子空间在逐点收敛拓扑中闭，故

#numbered("242", [$ D cal(V) subset.eq cal(V) \, #h(1.4em) D f = f' . $]) <eq-242>

导数唯一性使 $D$ 复线性。将第 14.2--14.3 节的有界函数论证用于此空间，得矩阵元的芽属于有限个指数模态生成的域。再用第 18 节的正谱刚性与第 19 节的谱分支论证，即得结论。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperDynamics.lean#L37")[Paper.T48] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RankRigidity.lean#L24")[Realization.from\_samples] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/HiddenRigidity.lean#L42")[Realization.rigidity] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/BoundedPart.lean#L49")[Realization.derivative] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/HiddenRigidity.lean#L34")[fields]]

#pagebreak()

#head("25.4")[不共享生成元的历史族] <sec-25-4>

令每条历史 $A_k$ 在自己的非退化区间 $J_k$ 上合法并具有局部有限平移秩。分别使用定理 48，再对 $k$ 全称量化，就有

#numbered("243", [$ \( forall k \, med E_k upright(" const.") \) arrow.l.r.double \( forall k \, med A_k upright(" isospectral") \) med arrow.r.double med \( forall k \, med G_k upright(" const.") \) . $]) <eq-243>

非等谱历史在有界区间内对任一指定读数只有有限多个命中时刻。下面的纯态说明定理 48 确实扩大了动力学范围。取

#numbered("244", [$ \( x \, y \, z \) = \( cos 2 t \, med sin 2 t cos t \, med sin 2 t sin t \) \, $]) <eq-244>

#numbered("245", [$ P \( t \) = 1 / 2 mat(delim: "(", 1 + x, y + i z; y - i z, 1 - x) . $]) <eq-245>

因 $x^2 + y^2 + z^2 = 1$，有 $P^2 = P$，谱为 ${ 1 \, 0 }$。平移只涉及频率 $0 \, 1 \, 2 \, 3$。但 $P \( 0 \) = P \( pi \)$ 而 $P \( pi \/ 4 \) eq.not P \( 5 pi \/ 4 \)$。若在 $\[ 0 \, 2 pi \]$ 上有固定 $L$，则解与其平移从同一初值出发，违反唯一性。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperDynamics.lean#L42")[Paper.T48\_family] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RankRigidity.lean#L31")[Realization.equivalence] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RankRigidity.lean#L42")[Realization.finite\_hits] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/HiddenExample.lean#L28")[strict] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/QubitLoop.lean#L37")[harmonic]]

#pagebreak()

#head("26")[只在谱上施加条件] <sec-26>

现把聚点放在连通开区间 $J$ 内，记为 $a$。设任意接近 $a$ 的去心邻域内都有时刻满足 $R \( A \( t \) \, c \)$。矩阵元无须连续。记 $G_a$ 为第 18.1 节的解析芽分式域。固定其中一个含 $bb(C)$ 的子域 $F$。

要求 $F$ 满足以下正分支判据。若 $d$ 个实解析芽 $u_i$ 在 $a$ 处为正并在 $F$ 上代数，且 $sum_i u_i ln u_i$ 在趋于 $a$ 的相异时刻取同一值，则各芽为常数。第 26.3 节给出无须另证此条件的域。

#numbered("246", [$ m_k \( t \) = "Re" "Tr" \( A \( t \)^k \) \, quad 1 lt.eq k lt.eq d . $]) <eq-246>

#claim[#strong[定理 49　谱矩判据。] 在上述观测条件下，$A$ 在 $J$ 处处合法且等谱，当且仅当它处处厄米，前 $d$ 个正阶谱矩在 $J$ 解析，且 $m_2 \, dots.h \, m_d$ 在 $a$ 的芽均在 $F$ 上代数。]

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperDynamics.lean#L52")[Paper.T49] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ExactTrace.lean#L56")[exact\_trace] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ExactTrace.lean#L23")[rigid\_of\_test] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SpectralContact.lean#L25")[fixed\_near]]

#pagebreak()

#head("26.1")[从有限个谱矩到解析分支] <sec-26-1>

在每个 $t$ 任取一列实特征值，带重数而无须沿时间排序。记 $e_j$ 为这列数的初等对称式，$e_0 = 1$。牛顿恒等式给出

#numbered("247", [$ k e_k = sum_(j = 1)^k \( - 1 \)^(j - 1) e_(k - j) m_j . $]) <eq-247>

先由此递推得到 $e_1 \, dots.h \, e_d$ 的解析性。对 $k > d$，因 $e_k = 0$，同一等式反解 $m_k$，可知所有高阶谱矩也解析。零阶谱矩为 $d$。

#sub[把局部问题送到整条实轴]

选 $r > 0$ 使 $\( a - r \, a + r \) subset.eq J$。作时间变换

#numbered("248", [$ u \( s \) = a + \( r \/ 2 \) sin s \, #h(1.4em) u \( 0 \) = a \, quad u' \( 0 \) = r \/ 2 . $]) <eq-248>

复合所得的谱矩在全轴解析，每时都有实根列。第 19 节的分裂定理在零点附近给出解析标号。将它们与 $u$ 的局部解析逆复合，就在 $a$ 的同一个邻域上得到了同时实现所有谱矩的解析函数 $f_i$。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/NewtonRoots.lean#L14")[newton] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PowerRegularity.lean#L21")[SpectralTest.recurrence] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PowerRegularity.lean#L57")[all] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TimePatch.lean#L16")[time\_chart] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/IntervalSplitting.lean#L16")[local\_split]]

#pagebreak()

#head("26.2")[代数性如何穿过重根] <sec-26-2>

解析函数 $m_1 - 1$ 在样本处为零，故它在 $a$ 是零芽。其余所需谱矩的代数性由假设给出。记 $\[ f \]$ 为 $f$ 的芽。将式（247）用于芽，可知所有 $\[ e_j \]$ 位于 $F$ 在 $G_a$ 中的相对代数闭包 $K$。

#numbered("249", [$ product_(i = 1)^d \( X - \[ f_i \] \) = sum_(j = 0)^d \( - 1 \)^j \[ e_j \] X^(d - j) in K \[ X \] . $]) <eq-249>

故各 $\[ f_i \]$ 在 $F$ 上代数。此步允许重根。样本上，所有谱矩相同保证两列数的重数完全一致，因而 $f_i$ 非负，熵和也相同。由第 22 节的零点论证，$f_i \( a \) = 0$ 的分支恒为零，其余在邻域内严格为正。

仅在应用正分支判据时将每个零替换为一，利用 $1 ln 1 = 0$。这一步无须保持归一化。各分支为常芽，故各谱矩在 $J$ 恒定。取区间内一个样本即可把合法性和读数传到全区间。反之，常谱矩的芽在任何这样的 $F$ 上代数。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AlgebraicSlots.lean#L29")[algebraic\_slots] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/NewtonRoots.lean#L27")[newton\_root] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MomentGerms.lean#L47")[algebraic\_list] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SpectralContact.lean#L25")[fixed\_near] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SpectralContact.lean#L47")[exact\_test]]

#pagebreak()

#head("26.3")[两个已经证明的域判据] <sec-26-3>

#claim[#strong[定理 50　两类基域。] 定理 49 对下列任一域成立。第一类中 $z in G_a$ 任意。第二类中 $q$ 有限，$omega_j in bb(C)$，$D$ 是对时间的导数。]

#numbered("250", [$ F = bb(C) \( z \) \, #h(1.4em) F = bb(C) \( z_1 \, dots.h \, z_q \) \, quad D z_j = omega_j z_j . $]) <eq-250>

第一类使用第 17 节以乘积为参数的定理，第二类使用第 18 节的微分代数定理。二者正好证明第 26 节所需的正分支判据。例如可取第一类中的 $z$ 为时间坐标，允许谱矩是时间的代数函数。

#sub[“最弱”的量词]

在已给聚点读数的类中，定理 49 的条件既充分又必要。在事先指定动力学的类中，可以另问哪些观测时间强制刚性。以下各节把维数是否固定、生成元何时选定以及允许的误差分开讨论。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperDynamics.lean#L59")[Paper.T50] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ExactTrace.lean#L63")[one\_parameter] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ExactTrace.lean#L67")[many\_modes] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ExactTrace.lean#L56")[exact\_trace]]

#pagebreak()

#head("27")[维数不限时的精确采样条件] <sec-27>

固定有界时间集 $S subset.eq bb(R)$。在所有有限维、所有固定实线性生成元 $L$ 和所有全轴解 $A$ 上，分别问以下三组数据能否强制刚性。

（一）在 $S$ 上满足同一 $R \( A \( t \) \, c \)$。（二）有一个合法时刻，且在 $S$ 上满足 $Q_L \( A \( t \) \)$。（三）全轴为正定态，且在 $S$ 上同时有上述两种读数。

#claim[#strong[定理 51　有界时间集。] 对上述每一种数据，普遍强制刚性的充要条件都是 $S$ 无限。]

无限有界集有实聚点，故充分性就是定理 41、42。为证必要性，下面给出有限集的显式反例。空集可沿用单点的反例，略去该点处的要求。

#sub[限制到有限区间]

若只考察包含 $S$ 的非退化区间，则先用式（204）延拓即可证明充分性。反例在每个非退化区间都不等谱。否则解析谱矩在全轴恒定，与构造矛盾。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSampling.lean#L18")[Paper.T51] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ExactSampling.lean#L57")[exact\_bounded] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ExactSampling.lean#L37")[entropy\_decides] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ExactSampling.lean#L41")[drift\_decides] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ExactSampling.lean#L50")[together\_infinite]]

#pagebreak()

#head("27.1")[任意有限采样都可同时匹配速度] <sec-27-1>

#claim[#strong[定理 52　有限采样反例。] 给定 $m gt.eq 1$ 个时刻，存在维数至多 $4 m + 4$ 的两条全轴正定态轨道，各服从一个固定方程。两者在给定时刻矩阵与速度均相等。一条刚性，另一条不刚性。]

写 $u \( t \) = e^(i t)$，取 $T = u \( S \)$，$r = \| T \|$，把重复相位只计一次。构造

#numbered("251", [$ p \( X \) = product_(w in T) \( X - w \)^2 = sum_(j = 0)^(2 r) p_j X^j . $]) <eq-251>

#numbered("252", [$ x_j \( t \) = u \( t \)^j \, #h(1.4em) f \( x \) = frac(sum_j p_j x_j, 1 + sum_j \| p_j \|) . $]) <eq-252>

向量满足 $x' = D x$，其中 $D_(j j) = i j$。令 $g \( t \) = f \( x \( t \) \)$。三角不等式给出 $\| g \| lt.eq 1$。在每个采样时刻，二重根使 $g = g' = 0$。单位圆有无限多个相位，故另有时刻 $g eq.not 0$。此构造也适用于只出现有限多个相位的无界时间集。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSampling.lean#L23")[Paper.T52] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FiniteSchedule.lean#L48")[finite\_counter] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FiniteSchedule.lean#L32")[phases\_counter] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ObservationFailure.lean#L35")[witness] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FiniteSchedule.lean#L28")[dimension\_count]]

#pagebreak()

#head("27.2")[把谐波写成正定态的线性演化] <sec-27-2>

令 $N = 2 r + 2$，$z \( t \) = \( g \( t \) \, x \( t \) \) in bb(C)^N$，$sigma = 1 \/ \( 4 N \)$。记 $Z = "diag" \( z \)$，定义

#numbered("253", [$ H \( z \) = mat(delim: "(", 0, Z; Z^(*), 0) \, #h(1.4em) A \( t \) = sigma \( 2 I + H \( z \( t \) \) \) . $]) <eq-253>

每个分量模长至多一，所以 $I + H \( z \)$ 半正定。具体地，将二次型按坐标配对，交叉项的绝对值至多为两个模平方之和。再加 $I$ 得正定，且 $"Tr" A = 1$。

令 $C$ 取矩阵右上块的对角线，则 $C \( A \( t \) \) = sigma z \( t \)$。定义

#numbered("254", [$ K_f \( w \, y \) = \( f \( D y \) \, D y \) \, #h(1.4em) L_f = H compose K_f compose C . $]) <eq-254>

由 $z' = K_f z$ 得 $A' = L_f \( A \)$。因此包括恒定背景在内的整个矩阵都服从一个齐次实线性方程。矩阵维数为 $2 N = 4 r + 4 lt.eq 4 m + 4$。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PairedStates.lean#L57")[Sampling.valid] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PairedStates.lean#L54")[Sampling.positive] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PairedDynamics.lean#L38")[evolution] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ObservationBlock.lean#L55")[Sampling.dynamics] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PairedStates.lean#L42")[coordinate]]

#pagebreak()

#head("27.3")[样本完全重合，纯度仍会变化] <sec-27-3>

将 $f$ 置零得到参考轨道 $B$。因每个 $x_j$ 的模恒为一，任意两个时刻的向量只相差各分量上的相位。设 $U$ 为这些相位构成的对角酉矩阵。用 $"diag" \( U \, I \)$ 共轭便将一个时刻的参考矩阵化为另一个，故 $B$ 刚性。

#numbered("255", [$ t in S quad arrow.r.double quad A \( t \) = B \( t \) \, #h(1.4em) A' \( t \) = B' \( t \) . $]) <eq-255>

因此所有样本有同一熵，且每个谱块上的速度迹都与参考解相同，均为零。另一方面，平方取迹得

#numbered("256", [$ "Tr" \( A \( t \)^2 \) = sigma^2 (8 N + 2 sum_j \| z_j \( t \) \|^2) . $]) <eq-256>

其中只有 $\| g \( t \) \|^2$ 可变，且它既取零也取正值，故 $A$ 不刚性。由定理 39、43，它在任何非退化区间上都不会保持熵或处处满足零漂移。

#fig("figures/samples.svg", alt:"十二维反例的振幅与采样点之间的纯度差")

#cap[图 8　取 $p \( Z \) = \( Z^2 - 1 \)^2$，$d = 12$。振幅为 $\| g \| = 4 sin^2 \( t \) \/ 5$。由式（256），纯度差 $Delta = "Tr" \( A^2 \) - "Tr" \( B^2 \) = sin^4 \( t \) \/ 450$。深色点的状态与速度都匹配。]

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ObservationHits.lean#L31")[reference] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ObservationHits.lean#L54")[tangency] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PairedPurity.lean#L22")[purity] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ObservationFailure.lean#L17")[Sampling.distinct] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ExactSampling.lean#L68")[failure\_on\_interval]]

#pagebreak()

#head("28")[固定维数的有限检验] <sec-28>

现在固定维数 $d$。先允许观测完整的谱，或检验所有谱块的速度迹。令 $b$ 为参考时刻，记

#numbered("257", [$ M \( X \, Y \) arrow.l.r.double X = X^(*) med and med forall n gt.eq 0 \, med "Tr" \( X^n \) = "Tr" \( Y^n \) . $]) <eq-257>

称含 $b$ 的时间集 $T$ 可作检验，若对每条至少在一处合法的全轴解，以下两组条件各自都与刚性等价。

#numbered("258", [$ forall t in T \, med Q_L \( A \( t \) \) #h(1.4em) upright("or") #h(1.4em) forall t in T \, med M \( A \( t \) \, A \( b \) \) . $]) <eq-258>

#claim[#strong[定理 53　有限选择。] 给定 $L$、有实聚点的时间集 $S$ 及 $b in S$，可从中选出含 $b$ 的有限检验集。还存在仅依赖维数的整数 $m$，使下式对所有 $L$、所有 $a$ 和所有 $delta > 0$ 都是以 $a$ 为参考的检验集。]

#numbered("259", [$ T = { a + delta "frac" \( n sqrt(2) \) : 0 lt.eq n lt.eq m \, med n in bb(N) } . $]) <eq-259>

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSampling.lean#L29")[Paper.T53] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/StepParameters.lean#L21")[known] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FixedDimension.lean#L21")[two\_steps] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FixedDimension.lean#L65")[FiniteTests.uniform] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TestPrefix.lean#L72")[prefix\_bound]]

#pagebreak()

#head("28.1")[把无限检验化为有限个时刻] <sec-28-1>

先把漂移改写为多项式条件。由分块展开及拉格朗日插值得

#numbered("260", [$ Q_L \( X \) arrow.l.r.double X = X^(*) med and med forall n gt.eq 0 \, med "Tr" \( X^n L \( X \) \) = 0 . $]) <eq-260>

正向将 $X^n$ 展成 $sum_lambda lambda^n P_lambda$。反向在各个不同谱值上插值得到 $P_lambda$。只取实部的插值引理分别用于 $L \( X \)$ 与 $i L \( X \)$ 即可恢复复迹。

固定 $L$ 后，$A \( t \) = e^(\( t - b \) L) A \( b \)$ 对 $A \( b \)$ 实线性。于是式（257）、（260）的各个差值都是有限个实坐标上的复系数多项式，厄米性也如此。

#sub[有限生成取出的是时刻]

这些多项式生成的理想有限生成。每个生成元只需有限个原多项式来表示。收集对应时刻，在这些时刻通过全部检验即令整个理想取零。就得到 $S$ 上的全部等式，进而由聚点处的解析恒等性及一个合法时刻得到刚性。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MomentTests.lean#L18")[drift\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MomentTests.lean#L63")[select\_drift] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MomentTests.lean#L71")[select\_spectrum] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/NoetherianTests.lean#L38")[FiniteTests.compress] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/StepParameters.lean#L21")[known]]

#pagebreak()

#head("28.2")[在选择生成元之前选点] <sec-28-2>

若 $S$ 有实聚点且每个时刻可写成 $a + n h + m k$，其中 $n \, m$ 为非负整数，就能在选择 $L$ 之前作有限选择。引入四个独立参数 $X \, L \, U \, V$，考虑

#numbered("261", [$ Y_(n \, m) = V^m U^n X \, #h(1.4em) L \( Y_(n \, m) \) . $]) <eq-261>

为每个时刻选一对指标。上式对所有参数的实坐标都是多项式，可用第 28.1 节的选择引理。选完再代入 $X = A \( a \)$、$U = e^(h L)$、$V = e^(k L)$。此时 $Y_(n \, m)$ 正是相应时刻的解。

对式（259）取 $h = delta sqrt(2)$，$k = - delta$。无限序列位于 $\[ a \, a + delta \)$，由 $sqrt(2)$ 的无理性知各点相异。故有实聚点。在 $a = 0 \, delta = 1$ 选出有限集，取覆盖它的前缀。

#numbered("262", [$ frac(d, d s) A \( a + delta s \) = delta L \( A \( a + delta s \) \) . $]) <eq-262>

缩放后的生成元仍在全称量化范围内，故同一前缀长度适用于所有区间。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/StepParameters.lean#L77")[polynomial\_sample] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FixedDimension.lean#L21")[two\_steps] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FixedDimension.lean#L40")[schedule\_inj] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FixedDimension.lean#L55")[schedule\_grid] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TestPrefix.lean#L36")[rescale]]

#pagebreak()

#head("28.3")[如何在区间内使用检验] <sec-28-3>

设 $J$ 是非退化区间，$A$ 是其上的合法解，$b in T subset.eq J$，且 $T$ 是定理 53 的检验集。将解延拓后，式（258）的任一检验都等价于区间上熵恒定。正向由刚性推出。反向由定理 39 及刚性解的逐谱块性质得到。

#sub[一维和二维]

在 $d lt.eq 2$，任一单独读数都能区分不同的谱。因此可以只检验有限个标量等式。以 $E_t = E \( A \( t \) \)$、$G_t = G \( A \( t \) \)$ 表示两个读数，得到

#numbered("263", [$ E upright(" constant on ") J arrow.l.r.double forall t in T \, med E_t = E_b \, $]) <eq-263>

#numbered("264", [$ E upright(" constant on ") J arrow.l.r.double forall t in T \, med G_t = G_b . $]) <eq-264>

高维时相同熵通常允许多个谱。为得到只用熵的有限采样定理，下面直接估计会造成错误判断的时间组有多大。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/WindowCertificate.lean#L19")[local\_test] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/WindowCertificate.lean#L43")[small\_readings] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MomentTests.lean#L47")[matches\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TestPrefix.lean#L72")[prefix\_bound]]

#pagebreak()

#head("29")[固定参数时孤立的解析零点] <sec-29>

设 $P \, V$ 是有限维实赋范空间。把参数写为 $p in P$，其余变量写为 $y in V$。对集合 $Z subset.eq P times V$，只要求实值函数 $f$ 在 $Z$ 的每一点解析。

#claim[#strong[定理 54　孤立零点的维数。] 若对每个 $\( p \, y \) in Z$，$y$ 是 $f \( p \, dot.op \)$ 的孤立零点，则 $Z$ 的豪斯多夫维数不超过参数维数。]

#numbered("265", [$ dim_(upright(H)) Z lt.eq dim_(bb(R)) P . $]) <eq-265>

若 $V$ 零维，结论显然。否则固定 $u in V$ 非零，令 $v = \( 0 \, u \)$。沿 $x + t v$ 的解析函数在零处不能有全部泰勒系数为零，否则违反孤立性。取首个非零导数的前一阶，得到可数覆盖

#numbered("266", [$ Z = union.big_(k gt.eq 0) { x in Z : D_v^k f \( x \) = 0 \, med D_v^(k + 1) f \( x \) eq.not 0 } . $]) <eq-266>

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSampling.lean#L36")[Paper.T54] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/IsolatedDimension.lean#L57")[dimension] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/IsolatedDimension.lean#L26")[isolated\_bound] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DirectionalZeros.lean#L50")[Incidence.regular]]

#pagebreak()

#head("29.1")[降维时保持参数不变] <sec-29-1>

在式（266）的第 $k$ 层上写 $g = D_v^k f$。取实线性泛函 $b$ 满足 $b \( u \) = 1$，记 $K = ker b$。在这一层的任一点附近作变换

#numbered("267", [$ Phi \( p \, y \) = \( p \, y \) + \( g \( p \, y \) - b \( y \) \) v . $]) <eq-267>

新坐标的 $b$ 分量恰为 $g$。若 $D Phi$ 消去向量 $w$，则 $w$ 必为 $v$ 的倍数。但 $D Phi \( v \) = D_v g dot.op v eq.not 0$，所以导数可逆。逆函数定理给出局部解析逆，将其限制到 $P times K$ 记为 $chi$。

局部这一层落在 $chi$ 的像中。因参数不变且 $chi$ 局部单射，拉回的零点对 $f compose chi$ 仍逐参数孤立。由归纳假设，拉回集合维数至多 $dim P$。解析映射局部利普希茨，映回不增加豪斯多夫维数。

每层由局部界得到同一上界，再取可数并即证定理 54。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RegularGraph.lean#L35")[change\_deriv] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RegularGraph.lean#L54")[change\_inverse] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FiberChart.lean#L38")[pullback] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DimensionDrop.lean#L18")[reduction] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/IsolatedDimension.lean#L18")[analytic\_image]]

#pagebreak()

#head("29.2")[含零特征值的解析观测方程] <sec-29-2>

为把定理 54 用于熵，必须在秩亏处也有解析方程。给矩阵 $Y$ 和读数 $c$ 配上实变量 $x_i \, w_i$。把以下所有等式的实残差平方求和，复数等式拆成实部和虚部。

#numbered("268", [$ Y^(*) = Y \, quad "Re" "Tr" Y = 1 \, quad sum_i x_i^k = "Re" "Tr" \( Y^k \) quad \( 0 lt.eq k lt.eq 2 d \) \, $]) <eq-268>

#numbered("269", [$ \( x_i^2 + w_i^2 \) \( x_i - e^(w_i) \) = 0 \, #h(1.4em) sum_i x_i w_i = c ln 2 - ln d . $]) <eq-269>

第二行强制每对变量为 $\( 0 \, 0 \)$ 或 $\( x \, ln x \)$ 且 $x > 0$。第一行确定带重数谱。事实上，在实谱与 $x_i$ 的并集上插值，次数至多 $2 d - 1$ 就可逐个提取重数。故方程有解当且仅当 $R \( Y \, c \)$。

固定 $Y \, c$ 时，辅助变量只有有限种排列。全部等式只用实解析运算，避免在零点取对数。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FinitePowers.lean#L42")[finite\_powers] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LogEquation.lean#L32")[log\_zero] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ReadingEquation.lean#L59")[sound] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ReadingEquation.lean#L76")[complete] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AnalyticResidual.lean#L51")[analytic\_residual]]

#pagebreak()

#head("29.3")[排除所有非刚性解的时间组] <sec-29-3>

令 $cal(B)_(d \, m)$ 为使某条非刚性全轴解在 $m$ 个时刻都有同一合法读数的时间组。生成元和读数均可依时间组选择。先将参数取为

#numbered("270", [$ p = \( L \, X \, c \) \, #h(1.4em) Y_p \( t \) = e^(t L) X . $]) <eq-270>

每个样本引入一组变量 $\( t_j \, x_j \, w_j \)$，在式（268）、（269）取 $Y = Y_p \( t_j \)$。保留对应非刚性解的零点。固定参数后，由定理 41，样本时刻是孤立的。再由辅助变量只有有限种选择，整个变量组也是孤立的。

用定理 54 并投影到各 $t_j$。投影是利普希茨映射。矩阵实维为 $2 d^2$，所以

#numbered("271", [$ dim_(upright(H)) cal(B)_(d \, m) lt.eq \( 2 d^2 \)^2 + 2 d^2 + 1 . $]) <eq-271>

当 $m$ 大于右端，例外集为勒贝格零测集，补集稠密。因而每个时刻都可限制在预先指定的非空开集内。下节将显著降低这个上界。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/IsolatedSamples.lean#L40")[isolated\_fit] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/IsolatedSamples.lean#L71")[isolated\_incidence] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ExceptionalTimes.lean#L41")[projection] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ExceptionalTimes.lean#L84")[exceptional\_dimension] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GenericEntropy.lean#L31")[generic]]

#pagebreak()

#head("30")[只测熵时的显式充分样本数] <sec-30>

称一组时刻有效，若对每个包含它们的区间 $J$ 和每条在 $J$ 上连续、在内部满足式（203）的解，样本上的同一合法读数都能推出唯一全轴延拓合法、等谱并保持该读数。样本之间无需预设合法性。

#claim[#strong[定理 55　生成元待定。] 设矩阵维数 $d gt.eq 1$。满足下式时，几乎每个 $m$ 元时间组都对所有实线性生成元同时有效。可在任意指定的 $m$ 个非空开区间内逐个选取。]

#numbered("272", [$ m > max { 4 d^2 \, med d^4 + 1 - d^2 } . $]) <eq-272>

例如 $d = 2$ 时取 $17$，$d = 3$ 时取 $74$。这里给出的都是充分数。论证分两步。先识别在全轴上保持厄米性和迹一的轨道，再对这些轨道消去酉共轭产生的冗余参数。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSampling.lean#L42")[Paper.T55] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSlice.lean#L16")[Paper.T55\_refined] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSlice.lean#L27")[Paper.T55\_box] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SliceBound.lean#L45")[slice\_bound] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SliceBound.lean#L63")[slice\_generic] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GenericEntropy.lean#L49")[succeeds\_on]]

#pagebreak()

#head("30.1")[先检测厄米性与迹一] <sec-30-1>

矩阵的实维数为 $n = 2 d^2$。对实线性标量观测 $u$，令 $y \( t \) = u \( A \( t \) \)$。由凯莱--哈密顿定理，存在依赖于 $L$ 的实系数使

#numbered("273", [$ y^(\( n \)) = sum_(j = 0)^(n - 1) alpha_j y^(\( j \)) \, #h(1.4em) y^(\( j \)) \( t \) = u \( L^j A \( t \) \) . $]) <eq-273>

取 $n$ 个系数和 $n$ 个初始导数值为独立参数，零阶包括在内。伴随矩阵的指数使 $y$ 关于时间和这 $2 n$ 个参数联合解析。对固定 $r in { 0 \, 1 }$，若 $y$ 不恒等于 $r$，则 $y = r$ 的每个解都孤立。由定理 54，

#numbered("274", [$ dim_(upright(H)) { \( t_j \) : exists y equiv.not r \, med forall j \, med y \( t_j \) = r } lt.eq 4 d^2 . $]) <eq-274>

对 $A - A^(*)$ 的各实坐标取 $r = 0$，对迹实部取 $r = 1$。排除这两类例外后，所有合法样本都使相应恒等式在全轴成立。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ScalarRecurrence.lean#L17")[Incidence.recurrence] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ScalarRecurrence.lean#L49")[intertwine] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ScalarResponse.lean#L72")[scalar\_representation] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ScalarExceptions.lean#L60")[scalar\_bound] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AffineDetection.lean#L51")[affine\_of\_samples]]

#pagebreak()

#head("30.2")[限制到迹一厄米仿射空间] <sec-30-2>

记 $cal(H)$ 为厄米空间，$cal(H)_0$ 为无迹部分，$Omega = I \/ d$。对全轴厄米、迹一的解，$A' \( t \)$ 必属于 $cal(H)_0$。先取厄米部再减去其迹乘 $Omega$，得到投影 $Pi_0$。

#numbered("275", [$ g = Pi_0 L \|_(cal(H)) \, #h(1.4em) X = A \( 0 \) - Omega \, #h(1.4em) A' = g \( A \) . $]) <eq-275>

因此用 $\( g \, X \, c \)$ 就能描述所有剩余例外。这里 $g : cal(H) arrow.r cal(H)_0$ 可任意选取，通过先取厄米部延伸到全矩阵空间。总参数维数为

#numbered("276", [$ d^2 \( d^2 - 1 \) + \( d^2 - 1 \) + 1 = d^4 . $]) <eq-276>

模型参数的解析代入保持联合解析性。固定新参数后仍是一条确定的轨道，故样本的孤立性也保留。由定理 54 和式（274），得到初步上界 $max \( 4 d^2 \, d^4 \)$，当 $d gt.eq 2$ 时即 $d^4$。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TraceSpace.lean#L65")[tangent\_velocity] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ReducedModel.lean#L26")[reduced\_solution] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ReducedModel.lean#L48")[reduced\_dimension] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AnalyticSubfamily.lean#L39")[restricted\_bound]]

#pagebreak()

#head("30.3")[酉共轭消去的参数数目] <sec-30-3>

先酉共轭使 $A \( 0 \)$ 对角化，同时共轭生成元。再作对角酉共轭，固定第 $a$ 个相位，逐列选择其余相位使 $g \( I \)$ 第 $a$ 行为实。零项取任意相位即可。初值仍对角，全部样本读数和非刚性都保持。

令 $"off"$ 去除对角线。变换后的参数属于以下线性映射的核。

#numbered("277", [$ Gamma \( g \, X \, c \) = Pi_0 \( "off" X + "diag"_j "Im" g \( I \)_(a j) \) . $]) <eq-277>

此映射满到 $cal(H)_0$。给定 $Y in cal(H)_0$，取 $X = Y$ 并令

#numbered("278", [$ S_(i j) = i_(bb(C)) \( Y_(j j) - Y_(i i) \) \, #h(1.4em) g \( Z \) = frac("Tr" Z, d) S quad \( Z in cal(H) \) . $]) <eq-278>

投影前得到 $Y - Y_(a a) I$，故投影后为 $Y$。核的维数为 $d^4 - \( d^2 - 1 \)$。将第 30.2 节的代入论证用于这个核，结合式（274）即得定理 55。全程无须假设群作用自由。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/UnitaryCoordinates.lean#L47")[rotate\_valid] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RowPhases.lean#L36")[set\_row] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SliceCodimension.lean#L53")[gauge\_onto] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SliceCodimension.lean#L72")[slice\_dimension] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SliceWitness.lean#L27")[in\_slice] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SliceBound.lean#L45")[slice\_bound]]

#pagebreak()

#head("30.4")[先给定生成元时的上界] <sec-30-4>

#claim[#strong[定理 56　已知生成元。] 对每个预先固定的 $L$，若 $m > d^2$，则几乎每个 $m$ 元时间组都能对该 $L$ 的所有解用共同合法熵读数判定刚性。]

第一种例外是在全轴上未保持厄米性或迹一。任选一个合法样本时刻 $s$，用其状态作为初值。参数只有 $X in cal(H)_0$ 和 $s in bb(R)$。

#numbered("279", [$ Y \( t \) = e^(\( t - s \) L) \( Omega + X \) . $]) <eq-279>

用厄米性与迹一的残差平方和作解析函数。它不恒为零，各样本是孤立零点。由定理 54 得到 $d^2$ 的界。

第二种例外始终厄米、迹一。将初值放在零时刻，改用 $X$ 和共同读数 $c$ 为参数。直接用第 29.3 节，仍为 $d^2$。两种例外取并保持该界。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSampling.lean#L53")[Paper.T56] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AnalyticFamily.lean#L34")[family\_bound] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FixedGenerator.lean#L59")[affine\_from\_anchor] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/KnownBound.lean#L41")[fixed\_dimension] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/KnownBound.lean#L49")[fixed\_generic]]

#pagebreak()

#head("31")[固定生成元也无法克服的下界] <sec-31>

#claim[#strong[定理 57　统一失败的生成元。] 对每个 $d gt.eq 2$，存在一个固定生成元，使得对每个 $1 lt.eq m lt.eq d \( d - 1 \)$ 和每组 $m$ 个时刻，都有一条非刚性解在这些时刻取得同一合法读数。该解可在全轴取正定态值。]

#claim[#strong[定理 58　增加速度观测。] 若 $1 lt.eq m$ 且 $2 m lt.eq d \( d - 1 \)$，则对每一组时刻，还可以像定理 52 一样在维数 $d$ 内同时匹配刚性参考解的矩阵与速度。]

#sub[设计频率]

将指标编号为 $0 \, dots.h \, d - 1$，取

#numbered("280", [$ omega_j = j sqrt(2) + j^2 \, #h(1.4em) nu_(i j) = omega_i - omega_j . $]) <eq-280>

若两个非对角频差相等，由 $sqrt(2)$ 无理得指标之差相同，平方差也相同。除以非零的差又得指标之和相同，从而有序指标对相同。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperBounds.lean#L16")[Paper.T57] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperBounds.lean#L22")[Paper.T58] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SamplingLowerBound.lean#L57")[lower] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SamplingLowerBound.lean#L36")[all\_fail] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SamplingLowerBound.lean#L45")[joint\_fail]]

#pagebreak()

#head("31.1")[留下一个非零的实信号] <sec-31-1>

对厄米矩阵 $X$ 进行对角酉共轭。记其实线性速度算子为 $D$，记 $phi.alt \( Y \) = "Re" sum_(i \, j) Y_(i j)$。令

#numbered("281", [$ \( R_t X \)_(i j) = e^(upright(i) t nu_(i j)) X_(i j) \, #h(1.4em) \( D Y \)_(i j) = upright(i) nu_(i j) Y_(i j) . $]) <eq-281>

#numbered("282", [$ z \( t \) = phi.alt \( R_t X \) + w \, #h(1.4em) z' \( t \) = phi.alt \( D R_t X \) . $]) <eq-282>

未知数 $\( X \, w \)$ 有 $d^2 + 1$ 个实自由度。令 $X$ 对角为零，加上 $m$ 个 $z$ 值和 $k$ 个导数值为零，共 $d + m + k$ 个齐次实线性约束。只要此数至多 $d^2$，就有非零解。

若 $z$ 恒为零，因实加法群上不同的复特征标线性无关，式（280）的每个非零频差都迫使相应非对角元为零。于是 $X = 0$，进而 $w = 0$，矛盾。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/WaveCoefficients.lean#L53")[Lower.coefficient] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DiagonalFlow.lean#L54")[spin\_follows] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/OffDiagonalSignal.lean#L33")[amplitude\_zero] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Undersampling.lean#L45")[invisible]]

#pagebreak()

#head("31.2")[构造共同的生成元] <sec-31-2>

固定两个不同指标，令 $B$ 为对应两个对角元分别为 $1 \, - 1$、其余为零的矩阵。对上页选出的数据，取充分大的 $C$ 并记 $sigma = \( C d \)^(- 1)$。设

#numbered("283", [$ Y \( t \) = sigma \( C I + R_t X \) \, #h(1.4em) A \( t \) = Y \( t \) + sigma z \( t \) B . $]) <eq-283>

取 $r I + X succ.curly.eq 0$，由酉共轭保留半正性。因 $z$ 有界，取 $C > r + sup_t \| z \( t \) \|$ 即保证正定。零对角与 $"Tr" B = 0$ 保证归一化。由 $D I = D B = 0$ 得

#numbered("284", [$ A' = L \( A \) \, #h(1.4em) L \( W \) = D W + phi.alt \( D W \) B . $]) <eq-284>

在 $z = 0$ 处有 $A = Y$，若再令 $z' = 0$ 则速度也相同。$Y$ 等谱，而 $"Tr" \( Y B \) = 0$ 给出

#numbered("285", [$ "Tr" \( A^2 \) - "Tr" \( Y^2 \) = 2 sigma^2 z^2 . $]) <eq-285>

信号在样本处为零，在另一处非零。取 $k = 0$ 或 $k = m$，分别证得定理 57、58。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SignalOrbit.lean#L48")[orbit\_ode] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SignalStates.lean#L54")[reference\_rigid] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SignalStates.lean#L31")[safe] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SignalPurity.lean#L21")[excess] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SignalPurity.lean#L35")[not\_rigid]]

#pagebreak()

#head("31.3")[已知生成元时的初步界] <sec-31-3>

称正整数 $m$ 充分，若对每个已知生成元和任意 $m$ 个指定的非空开集，总能从每个集合选一个时刻，使所有这些时刻的同一合法读数强制该生成元的解刚性。记满足要求的最小整数为 $m_d$。

#claim[#strong[定理 59　最少采样数的区间。] 对 $d gt.eq 2$，上述最小整数存在，且满足]

#numbered("286", [$ d \( d - 1 \) + 1 lt.eq m_d lt.eq d^2 + 1 . $]) <eq-286>

定理 57 直接给出下界。由定理 56，有效时间组稠密，故得到上界。自然数良序性给出最小值。第 35 节将以开集上的反例证明最小值恰为上端点。

#sub[三维示例]

某个生成元可使所有六次采样方案失效。定理 68 进一步表明，九次采样时也可有一整个开盒失效。十次则总能按要求选好。若须在知道生成元前统一选点，定理 55 给出 74 次的充分上界。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperBounds.lean#L34")[Paper.T59] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ScheduleBounds.lean#L44")[adequate] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ScheduleBounds.lean#L49")[Incidence.necessary] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ScheduleBounds.lean#L57")[bracket] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCritical.lean#L31")[Paper.T69]]

#pagebreak()

#head("31.4")[没有有限聚点也能决定刚性] <sec-31-4>

#claim[#strong[定理 60　无界采样。] 对每个自然数 $j$ 给出非空开集 $U_j$。存在 $t_j in U_j$，使这些时刻上的共同合法熵读数对一切有限维和一切固定生成元都能强制刚性。可以使时间集无界且没有实聚点。]

用自然数配对函数把指标分配给 $d = 1 \, 2 \, dots.h$。为维数 $d$ 预留以下数目的互异指标。

#numbered("287", [$ N_d = 1 + max \( 4 d^2 \, d^4 \) . $]) <eq-287>

对各组使用第 30.2 节的界和稠密性选点。任一给定有限维空间在重排指标后都归于某一组，故只看那一组就够。取 $U_j = \( j \, oo \)$，每个有界区间至多含有限多个选点。

反过来，$2 pi bb(Z)$ 也没有实聚点，却只有一个相位。第 27.1 节已给出它的反例。故离开有界区间后，单凭无限性或有无实聚点不能完全刻画决定性。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperBounds.lean#L39")[Paper.T60] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SparseSchedule.lean#L27")[select\_in] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SparseSchedule.lean#L55")[escape] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SparseSchedule.lean#L70")[sparse] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ChangeBasis.lean#L87")[bad\_transfer] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FiniteSchedule.lean#L32")[phases\_counter]]

#pagebreak()

#head("32")[读数有误差时的精确判据] <sec-32>

设 $S subset.eq J$，在样本上已知合法性，但容许熵亏损与同一 $c$ 相差至多 $epsilon \( t \) gt.eq 0$ 比特。写

#numbered("288", [$ R_epsilon \( t \) arrow.l.r.double A \( t \) in cal(D)_d \, quad \| E \( A \( t \) \) - c \| lt.eq epsilon \( t \) . $]) <eq-288>

定义条件 $cal(C) \( S \, epsilon \, a \)$，要求对每个 $n in bb(N)$ 和每个 $rho > 0$，都能找到 $t in S$ 满足

#numbered("289", [$ 0 < \| t - a \| < rho \, #h(1.4em) epsilon \( t \) lt.eq \| t - a \|^n . $]) <eq-289>

#claim[#strong[定理 61　任意高阶的接近。] 对区间解，若 $S$ 上有式（288）且某个 $a$ 满足上述条件，则唯一的全轴解延拓处处合法、等谱，读数恰为 $c$。]

等价地，只需一列 $t_n in S$ 在式（289）中取 $rho = 1 \/ \( n + 1 \)$。反向给定次数与半径，取足够大的指标，使距离小于一，幂次越大上界越小即可。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperTolerance.lean#L16")[Paper.T61] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperTolerance.lean#L21")[Paper.T61\_sequence] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ToleranceSequence.lean#L21")[sequence\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ExactContact.lean#L51")[exact\_window]]

#pagebreak()

#head("32.1")[逼近对数也会产生矛盾] <sec-32-1>

设 $F \, G$ 在 $a$ 解析。若对于每个 $n$ 都在任意小的去心邻域中有

#numbered("290", [$ lr(|F \( t \) - G \( t \) ln \| t - a \||) lt.eq \| t - a \|^n . $]) <eq-290>

则 $F \, G$ 都是零芽。事实上，任一非零解析芽 $G$ 提取首个非零项后，在充分小的去心邻域内有 $\| G \( t \) \| > \| t - a \|^q$，其中 $q$ 可取首项阶数加一。取 $n = q + 1$，便有

#numbered("291", [$ lr(|frac(F \( t \), G \( t \)) - ln \| t - a \||) lt.eq \| t - a \| . $]) <eq-291>

沿这些点，亚纯商乘 $t - a$ 趋于零，这排除了一切极点。但商本身趋于负无穷，矛盾。故 $G$ 为零芽，再用同一幂下界排除非零的 $F$。

将此结论用于第 22.1 节的 $F = C - U \, G = V$。换算误差只乘 $ln 2 < 1$。于是去心邻域内熵型和恰等于要求的值，在合法样本上恢复精确读数。再用定理 39 的聚点形式。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/NearLog.lean#L19")[minimum\_power] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/NearLog.lean#L32")[no\_near\_log] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FlatLog.lean#L19")[flat\_log] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FlatSamples.lean#L37")[flat\_sum] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ExactContact.lean#L19")[exact\_hits]]

#pagebreak()

#head("32.2")[有界采样时的必要性] <sec-32-2>

#claim[#strong[定理 62　误差的充要条件。] 设 $J$ 非退化，$S subset.eq J$ 有界且误差在 $S$ 上非负。式（288）对所有有限维固定方程的解都强制在 $J$ 合法且等谱，当且仅当存在 $a$ 满足式（289）的全部量词。]

换成局部有限平移秩的曲线，判据相同。即使只对全轴正定态解要求区间上等熵，判据也相同。充分性由定理 61 及第 25 节得到。证明必要性时假定任何 $a$ 都不满足条件。

#sub[从逐点失败到有限覆盖]

每个 $a$ 都有一个邻域和一个指数 $k$，使其中每个不同于 $a$ 的样本都有 $epsilon \( t \) > \| t - a \|^k$。由 $overline(S)$ 紧取有限子覆盖。将 $0$ 加入中心集 $T$ 使其非空，取各指数之和为 $N$。于是每个样本满足

#numbered("292", [$ exists a in T \, quad t = a med or med exists k lt.eq N \, med \| t - a \|^k lt.eq epsilon \( t \) . $]) <eq-292>

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperTolerance.lean#L24")[Paper.T62] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ToleranceCriterion.lean#L67")[criterion\_on] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ToleranceCriterion.lean#L49")[Tolerance.sufficient] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ToleranceCriterion.lean#L57")[Tolerance.necessary] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ToleranceCover.lean#L26")[power\_cover]]

#pagebreak()

#head("32.3")[构造误差范围内的非恒定振幅] <sec-32-3>

利用式（292）的有限个中心形成多项式。记 $u \( t \) = e^(i t)$，取

#numbered("293", [$ q \( Z \) = product_(a in T) frac(Z - u \( a \), 2) \, #h(1.4em) p = q^(N + 1) . $]) <eq-293>

每个因子的模不超过一，且弦长不超过弧长。因而对于任意 $a in T$，

#numbered("294", [$ \| q \( u \( t \) \) \| lt.eq min \( 1 \, \| t - a \| \) . $]) <eq-294>

在中心处 $p$ 取零。对其余样本，取式（292）给出的 $a \, k$。先降低指数，再使用与距离的比较，得到

#numbered("295", [$ \| p \( u \( t \) \) \| lt.eq \| q \( u \( t \) \) \|^k lt.eq \| t - a \|^k lt.eq epsilon \( t \) . $]) <eq-295>

有限个相位不能覆盖圆周，所以还有非零值。按式（252）归一化，得到有限个谐波的线性观测 $h \( t \)$，全轴上 $\| h \| lt.eq 1$，在 $S$ 上 $\| h \| lt.eq epsilon$，而且既取零也取非零值。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ChordMinorant.lean#L38")[chord\_time] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ChordMinorant.lean#L48")[chord\_factor] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SmallClock.lean#L18")[minorant] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SmallClock.lean#L37")[small\_clock]]

#pagebreak()

#head("32.4")[将振幅控制转为熵控制] <sec-32-4>

在式（253）的矩阵中取 $z = \( s \, 1 \, dots.h \, 1 \)$，记结果为 $P \( s \)$。它关于 $s$ 解析，且 $\| s \| lt.eq 1$ 时为正定态。由第 19 节的解析标号，零点附近各分支严格为正，所以 $D \( s \) = E \( P \( s \) \)$ 在零处解析。

于是有 $K \, r > 0$ 使 $\| D \( s \) - D \( 0 \) \| lt.eq K \| s \|$ 对 $\| s \| < r$ 成立。取 $0 < delta lt.eq 1$，令 $delta < r$ 且 $K delta lt.eq 1$。

#numbered("296", [$ \| D \( delta y \) - D \( 0 \) \| lt.eq y #h(1.4em) \( 0 lt.eq y lt.eq 1 \) . $]) <eq-296>

仍用第 27.2 节的方程，把额外坐标取为 $delta h \( t \)$。逐坐标消去相位后，矩阵与 $P \( delta \| h \( t \) \| \)$ 酉相似。故读数在每个样本处都满足式（288），其中 $c = D \( 0 \)$。但式（256）表明纯度变化，故此全轴正定态解在任何非退化区间都不等熵。定理 62 得证。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PositiveReading.lean#L19")[proxy] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PositiveReading.lean#L45")[attenuate] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AmplitudeLine.lean#L43")[gain\_control] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ToleranceWitness.lean#L21")[phase\_control] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ToleranceWitness.lean#L33")[attenuated\_orbit] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ToleranceWitness.lean#L54")[Tolerance.counter]]

#pagebreak()

#head("33")[同时允许矩阵测量误差] <sec-33>

用希尔伯特--施密特范数度量矩阵误差，记 $parallel Z parallel_2^2 = sum_(i \, j) \| Z_(i j) \|^2$。以下界对秩亏态也有效。

#claim[#strong[定理 63　熵亏损的连续性估计。] 若 $X \, Y in cal(D)_d$，$parallel X - Y parallel_2 lt.eq delta$，$delta gt.eq 0$，则]

#numbered("297", [$ \| E \( X \) - E \( Y \) \| lt.eq C_d sqrt(delta) \, #h(1.4em) C_d = frac(3 d^(3 \/ 4), ln 2) . $]) <eq-297>

#sub[零点附近的标量估计]

令 $phi.alt \( x \) = x ln x$，$phi.alt \( 0 \) = 0$。设 $0 lt.eq y lt.eq x lt.eq 1$，$q = x - y > 0$。把差写为 $q ln x + y \( ln x - ln y \)$，第二项在 $y = 0$ 时取零。由 $ln z lt.eq z - 1$，第二项介于零与 $q$ 之间。

第一项模长至多 $- q ln q$。对 $1 \/ sqrt(q)$ 用同一对数不等式，得 $- q ln q lt.eq 2 sqrt(q)$。由对称性及相等情形得到

#numbered("298", [$ \| phi.alt \( x \) - phi.alt \( y \) \| lt.eq 3 sqrt(\| x - y \|) quad \( 0 lt.eq x \, y lt.eq 1 \) . $]) <eq-298>

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperTolerance.lean#L31")[Paper.T63] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/EntropyModulus.lean#L54")[scalar] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/StateModulus.lean#L23")[comparison] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SpectralDistance.lean#L42")[distance\_formula] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/OverlapAverage.lean#L36")[square\_root\_average]]

#pagebreak()

#head("33.1")[用本征基的重叠比较两个谱] <sec-33-1>

取 $X \, Y$ 的酉本征基矩阵 $U \, V$，本征值为 $x_i \, y_j$。令 $w_(i j) = \| \( U^(*) V \)_(i j) \|^2$。因 $U^(*) V$ 酉，权重的各行和各列和都为一。将差矩阵左乘 $U^(*)$、右乘 $V$，得到

#numbered("299", [$ parallel X - Y parallel_2^2 = sum_(i \, j) w_(i j) \( x_i - y_j \)^2 . $]) <eq-299>

以 $Delta_(i j) = \| x_i - y_j \|$ 记差。全部权重之和为 $d$，用两次柯西不等式可得

#numbered("300", [$ sum_(i j) w_(i j) Delta_(i j) lt.eq sqrt(d) thin delta \, #h(1.4em) sum_(i j) w_(i j) sqrt(Delta_(i j)) lt.eq d^(3 \/ 4) sqrt(delta) . $]) <eq-300>

对态有 $x_i \, y_j in \[ 0 \, 1 \]$。用行列和重写两谱的熵型和之差，再用式（298）及上式，除以 $ln 2$，即得式（297）。

#sub[还需解决的正性问题]

测量给出的合法矩阵可能接近一条暂未证明合法的解。此时不能直接对两者使用定理 63。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MatrixDistance.lean#L44")[weight\_row] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MatrixDistance.lean#L52")[weight\_column] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SpectralDistance.lean#L42")[distance\_formula] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/OverlapAverage.lean#L28")[Nearby.discrepancy] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/StateModulus.lean#L23")[comparison]]

#pagebreak()

#head("33.2")[无须断言真实样本已合法] <sec-33-2>

在每个 $t in S$，只要求存在一个合法态 $Y_t$ 同时满足两种误差限制。令 $eta \, epsilon$ 在 $S$ 上非负，$tau = max \( eta \, epsilon \)$ 为逐点最大值。

#numbered("301", [$ parallel A \( t \) - Y_t parallel_2 lt.eq eta \( t \) \, #h(1.4em) \| E \( Y_t \) - c \| lt.eq epsilon \( t \) . $]) <eq-301>

#claim[#strong[定理 64　近似态观测。] 设 $S subset.eq J$ 且 $cal(C) \( S \, tau \, a \)$ 成立。若式（301）在 $S$ 上成立，则区间解的唯一全轴延拓处处合法、等谱且读数为 $c$。局部有限平移秩的输出也有同样结论。]

先取全轴解析延拓 $B$。设实线性泛函 $b$ 在所有态上等于 $w$，则 $b \( B \( t \) \) - w$ 在样本处的模至多为常数乘 $tau \( t \)$。由式（289）及非零解析芽的幂下界，该函数在 $a$ 为零芽，故全轴恒为零。

应用于迹的实部和 $B - B^(*)$ 的实坐标，得全轴厄米且迹为一。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperTolerance.lean#L36")[Paper.T64] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperTolerance.lean#L44")[Paper.T64\_hidden] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperTolerance.lean#L50")[Paper.T64\_profile] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ApproximateStates.lean#L37")[linear\_value] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ApproximateStates.lean#L57")[Nearby.affine] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/NearbyReadings.lean#L17")[realized]]

#pagebreak()

#head("33.3")[从误差上界排除负分支] <sec-33-3>

在 $a$ 附近为 $B$ 取解析特征值标号 $u_i$。若某个样本有 $u_i \( t \) < 0$，令 $y_j$ 为 $Y_t$ 的本征值。用式（299）和 $sum_j w_(i j) = 1$ 得

#numbered("302", [$ \| u_i \( t \) \|^2 lt.eq sum_j w_(i j) \( u_i \( t \) - y_j \)^2 lt.eq tau \( t \)^2 . $]) <eq-302>

由有限性，所有非零芽有共同的幂下界。缩小去心邻域，存在 $k$ 使每个非零分支值的模严格大于 $\| t - a \|^k$。故其中满足 $tau \( t \) lt.eq \| t - a \|^k$ 的样本均合法。限制到合法样本仍保留式（289），因为可把要求的次数提高到至少 $k$。

此时才用定理 63，获得

#numbered("303", [$ \| E \( B \( t \) \) - c \| lt.eq C_d sqrt(tau \( t \)) + tau \( t \) . $]) <eq-303>

右端仍满足式（289），取次数 $2 n + 2$ 即可。定理 61 及其输出形式给出结论。若改为解析读数曲线，以上步骤与定理 40 仍能恢复处处合法、精确读数及恒秩。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/NegativeCost.lean#L16")[negative] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/NegativeCost.lean#L39")[power\_gap] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SmallBudgets.lean#L31")[Nearby.shrink] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/NearbyReadings.lean#L35")[Nearby.transfer] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/NearbyReadings.lean#L42")[near\_hits]]

#pagebreak()

#head("34")[两种误差必须在同一批样本上受控] <sec-34>

本节固定非退化区间 $J$ 和有界集 $S subset.eq J$，误差函数在 $S$ 上非负。所说的决定性均指式（301）对所有有限维区间解强制合法且等谱。

#claim[#strong[定理 65　联合误差。] 决定性的充要条件是存在同一点 $a$，使 $cal(C) \( S \, max \( eta \, epsilon \) \, a \)$ 成立。以局部有限平移秩输出代替区间解，仍然等价。]

充分性见定理 64。反之若条件失败，对 $tau$ 使用第 32.3--32.4 节得到全轴正定的非刚性解 $A$ 和刚性参考 $B$。它们只在附加坐标 $delta h \( t \)$ 上有差异。于是样本处有

#numbered("304", [$ parallel A - B parallel_2^2 = 2 sigma^2 \| delta h \|^2 lt.eq tau^2 \, #h(1.4em) \| E \( A \) - c \| lt.eq tau . $]) <eq-304>

若 $eta \( t \) gt.eq epsilon \( t \)$，取 $Y_t = B \( t \)$，读数误差为零。否则取 $Y_t = A \( t \)$，矩阵误差为零。这样每点都满足式（301），而真实解不刚性。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperNearby.lean#L15")[Paper.T65] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperNearby.lean#L21")[Paper.T65\_pair] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/JointCriterion.lean#L46")[Nearby.sharp] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/JointObstruction.lean#L27")[Nearby.obstruction] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/JointBudget.lean#L29")[choose\_witness]]

#pagebreak()

#head("34.1")[等价的实多项式判据] <sec-34-1>

#claim[#strong[定理 66　多项式检验。] 在本节条件下，决定性等价于下式。将实多项式换成全实轴上的实解析函数，结论仍等价。]

#numbered("305", [$ forall p in bb(R) \[ t \] \, quad \( forall t in S \, med \| p \( t \) \| lt.eq tau \( t \) \) med arrow.r.double med p = 0 . $]) <eq-305>

若有式（289）的共同聚点，对任意满足上界的解析函数，非零芽的幂下界导致矛盾。故其在聚点附近为零，进而恒为零。特别地，实多项式作为函数恒为零也就是零多项式。

反之由式（292）取 $T \, N$。选 $R gt.eq 1$ 使所有 $t in S \, a in T$ 都有 $\| t - a \| lt.eq R$。构造非零实多项式

#numbered("306", [$ p \( t \) = (product_(a in T) frac(t - a, R))^(N + 1) . $]) <eq-306>

括号内的模至多为一，又不超过任一 $\| t - a \|$。重复式（295）即得 $\| p \( t \) \| lt.eq tau \( t \)$，与式（305）矛盾。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperNearby.lean#L26")[Paper.T66] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PolynomialTolerance.lean#L24")[polynomial\_test] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PolynomialTolerance.lean#L49")[analytic\_test] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MinorantPolynomial.lean#L38")[poly\_bound] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MinorantPolynomial.lean#L24")[poly\_nonzero]]

#pagebreak()

#head("34.2")[解析误差与处处为正的误差] <sec-34-2>

#claim[#strong[定理 67　误差函数的正则性。] 若两种误差在 $overline(S)$ 的每一点解析，则决定性当且仅当有无限多个同时零误差的样本。]

若存在定理 65 的聚点，两种误差各自在该点只能是零芽，否则非零芽有幂下界。在共同邻域内，两者同时为零。反向用无限有界集必有实聚点。

#sub[两种边界情形]

若存在 $K > 0$、自然数 $m$ 与实数 $b$ 满足

#numbered("307", [$ tau \( t \) gt.eq K \| t - b \|^m #h(1.4em) \( t in S \) \, $]) <eq-307>

则 $K \( t - b \)^m$ 否决式（305）。但对每个无限有界集，选实聚点 $a$，可令两种误差同为处处正的函数

#numbered("308", [$ epsilon \( t \) = cases(delim: "{", exp \( - 1 \/ \| t - a \| \) & t eq.not a \,, 1 & t = a .) $]) <eq-308>

因 $s^n e^(- s) arrow.r 0$ 当 $s arrow.r + oo$，式（289）成立。此例在 $a$ 不连续，因而与定理 67 相容。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperNearby.lean#L34")[Paper.T67] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperNearby.lean#L40")[Paper.T67\_positive] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperNearby.lean#L47")[Paper.T67\_power] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AnalyticTolerance.lean#L40")[analytic\_zeros] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RapidTolerance.lean#L23")[rapid\_small]]

#pagebreak()

#head("35")[已知生成元时的精确采样数] <sec-35>

回到第 31.3 节。先固定维数 $d$ 和实线性生成元 $L$。在选定采样时刻后，初态与共同读数 $c$ 仍可任意变化。一个有效的时间组必须对这些选择同时成立。

#sub[哪些采样方案会失效]

对 $m$ 个带标号的时刻，记下列集合为 $cal(B)_L^m$。它包含能被某条非刚性全轴解以同一合法读数命中的全部时间组。这里全轴解只须处处满足方程。

#numbered("309", [$ cal(B)_L^m = { tau in bb(R)^m : exists A \, c \, med dot(A) = L A \, med not "Rigid" \( A \) \, med forall j thin R \( A \( tau_j \) \, c \) } . $]) <eq-309>

#claim[#strong[定理 68　开集上的反例。] 设 $d gt.eq 2$，$a < b$。存在同一个 $L$，对每个 $1 lt.eq m lt.eq d^2$，均有非空开集 $U_j subset.eq \( a \, b \)$，使每个 $tau in product_j U_j$ 都有式（203）的解及读数满足]

#numbered("310", [$ A \( s \) in cal(D)_d \, quad A \( s \) succ 0 quad \( a lt.eq s lt.eq b \) \, #h(1.4em) R \( A \( tau_j \) \, c \) quad \( forall j \) . $]) <eq-310>

#numbered("311", [$ \# { s in \[ a \, b \] : R \( A \( s \) \, r \) } < oo #h(1.4em) \( r in bb(R) \) . $]) <eq-311>

因此单靠排除降秩和轨道越界也不能消除这些反例。下面先列结论，再构造开集。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCritical.lean#L17")[Paper.T68] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCritical.lean#L31")[Paper.T69] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCritical.lean#L40")[Paper.T70] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/CriticalWindows.lean#L45")[critical\_windows] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/CriticalWindows.lean#L87")[window]]

#pagebreak()

#head("35.1")[两种选点要求给出同一阈值] <sec-35-1>

#claim[#strong[定理 69　精确阈值。] 设 $d gt.eq 1$。以 $cal(A)_d \( m \)$ 表示第 31.3 节中“$m$ 充分”的命题。以下三条等价，零测性对每个 $L$ 分别要求。]

#numbered("312", [$ cal(A)_d \( m \) med arrow.l.r.double med \( forall L \, med \| cal(B)_L^m \| = 0 \) med arrow.l.r.double med m > d^2 . $]) <eq-312>

#numbered("313", [$ m_d = d^2 + 1 . $]) <eq-313>

#sub[事先知道整个窗口合法]

#claim[#strong[定理 70　正定窗口。] 设 $d gt.eq 2$，$a < b$。只考虑在 $\[ a \, b \]$ 上连续、正定、迹一且内部满足式（203）的厄米曲线。下述保证成立当且仅当 $m > d^2$。对每个 $L$ 和每组非空开集 $U_j subset.eq \( a \, b \)$，存在一组 $tau_j in U_j$，使任意这样的解若在所选时刻具有同一读数，就在全区间保持该读数。]

量词顺序为 $forall L #h(0em) forall \( U_j \) #h(0em) exists tau #h(0em) forall A #h(0em) forall c$。因此时刻可依赖 $L$，但必须对所有初值和所有共同读数同时有效。

由定理 39，读数恒定即得等谱。即使把正定放宽到半正定，并要求唯一全轴等谱延拓，阈值仍不变，详见第 35.11 节。一维合法区间上的矩阵恒为 $1$。

三维的精确数为 10。定理 55 中要为未知的 $L$ 预选一组时刻，74 是那一问题的充分上界。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperBounds.lean#L34")[Paper.T59] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCritical.lean#L31")[Paper.T69] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCritical.lean#L36")[Paper.T69\_minimum] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCritical.lean#L40")[Paper.T70] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCritical.lean#L44")[Paper.T70\_one]]

#pagebreak()

#head("35.2")[在最大混合态附近对熵求导] <sec-35-2>

以下证明定理 68。记 $Omega = I_d \/ d$，令 $V$ 为无迹厄米矩阵构成的实向量空间，维数为 $d^2 - 1$。用式（279）中的线性坐标把它与实坐标空间等同。我们需要定义在 $V$ 的开邻域上的解析函数 $H$。

#numbered("314", [$ H \( X \) = E \( Omega + X \) = frac("Re" "Tr" \( \( Omega + X \) log \( I_d + d X \) \), ln 2) . $]) <eq-314>

#sub[重特征值处的解析性]

把全矩阵代数视为实空间。指数在零点的导数是恒等映射，故在单位矩阵附近有实解析逆 $g$。若 $Z$ 厄米，则 $g \( Z \)^(*)$ 和 $g \( Z \)$ 有相同的指数。缩小邻域使二者都在单射区域内，故 $g \( Z \)$ 厄米。

令 $Y = g \( I_d + d X \)$，其本征值为 $q_i$。酉对角化 $Y$ 后，$Omega + X$ 在同一基中对角，故

#numbered("315", [$ p_i = d^(- 1) e^(q_i) > 0 \, #h(1.4em) sum_i p_i = 1 \, #h(1.4em) ln d + sum_i p_i ln p_i = sum_i p_i q_i . $]) <eq-315>

从而得到式（314）。迹与乘法保持解析性，全程不必对排序后的本征值求导。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/EntropyChart.lean#L21")[SharpSamples.local\_log] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/EntropyChart.lean#L115")[SharpSamples.normalized] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/EntropyChart.lean#L167")[chart] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SamplingWindow.lean#L22")[full\_rank]]

#pagebreak()

#head("35.3")[二维平面与正则半径] <sec-35-3>

选取不同的指标 $a_0 \, b_0$。以 $e_(i j)$ 表示矩阵单位，在 $V$ 中取

#numbered("316", [$ U = e_(a_0 b_0) + e_(b_0 a_0) \, #h(1.4em) W = i \( e_(a_0 b_0) - e_(b_0 a_0) \) . $]) <eq-316>

对角酉矩阵可给该非对角元乘任意单位复数，另一元同时取共轭。设 $h \( r \) = H \( r U \)$。只要下式两端均在解析邻域内，就有

#numbered("317", [$ H \( x U + y W \) = h \( r \) \, #h(1.4em) r = \( x^2 + y^2 \)^(1 \/ 2) > 0 . $]) <eq-317>

#sub[为何可取非零导数]

$h \( 0 \) = 0$，对充分小的 $s > 0$，$h \( s \) eq.not 0$，否则由最大混合态的唯一性得到 $s U = 0$。中值定理给出任意小的 $r > 0$ 使 $h' \( r \) eq.not 0$。在该圆上逐点沿直线求导得

#numbered("318", [$ D H_(x U + y W) \( u U + v W \) = frac(x u + y v, r) thin h' \( r \) . $]) <eq-318>

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/CoherencePlane.lean#L87")[turn] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/CoherencePlane.lean#L118")[phase] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RadialFrame.lean#L39")[radius] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RadialFrame.lean#L73")[SharpSamples.radial] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RadialFrame.lean#L79")[polar]]

#pagebreak()

#head("35.4")[同一水平上的三个相位] <sec-35-4>

我们需要一条轨道，既能多次命中同一水平，又能让这些等式对初值的变化作出不同响应。为此在平面中取一条偏心椭圆。设 $delta = r \/ 5$，令

#numbered("319", [$ \( C \, P \, Q \) = delta \( 3 W \, 4 U \, 2 W \) \, quad X_0 \( t \) = C + P cos t + Q sin t . $]) <eq-319>

先使 $r$ 充分小。把式（319）中正弦和余弦换成方形 $\[ - 1 \, 1 \]^2$ 中的任意一对数，所得矩阵随 $r arrow.r 0$ 一致趋于零。因此整个椭圆及其邻域均落在解析且正定的范围内。再选取这样的正则半径，记 $c_0 = h \( r \)$。

#numbered("320", [$ H \( C + P \) = H \( C + Q \) = H \( C - P \) = c_0 \, quad k = frac(r h' \( r \), 25) eq.not 0 . $]) <eq-320>

#sub[三个方向导数]

对 $Y = u P + v Q$，记 $g \( X \) = D H_X \( Y \)$。按上述次序应用式（318）。

#numbered("321", [$ \( g \( C + P \) \, g \( C + Q \) \, g \( C - P \) \) = k \( 16 u + 6 v \, 10 v \, - 16 u + 6 v \) . $]) <eq-321>

特别地，$X'_0 \( 0 \) = Q$，故读数在零时刻以速度 $6 k eq.not 0$ 穿过 $c_0$。稍后将用这个事实排除附近的等熵解。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SamplingWindow.lean#L56")[full\_frame] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RadialFrame.lean#L134")[scaled\_hit] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SamplingDirections.lean#L102")[cross\_reading]]

#pagebreak()

#head("35.5")[让其余初值方向也影响读数] <sec-35-5>

设 $n = d^2 - 3$，故 $2 + n = dim V$。用 $\( u \, v \, z \)$ 表示 $bb(R)^2 times bb(R)^n$ 的点，$z$ 的下标从 $0$ 到 $n - 1$。记首个采样相位的微分为 $ell = D H_(C + P)$。由式（321），$ell \( P \) = 16 k eq.not 0$。

#sub[先补基，再调整]

$P \, Q$ 线性无关。取这两个方向张成的平面的一个补空间，并把它与 $bb(R)^n$ 线性等同，得到线性同构 $B$ 满足

#numbered("322", [$ B \( u \, v \, 0 \) = u P + v Q . $]) <eq-322>

若某个补方向在 $ell$ 下消失，则在椭圆每次返回时该方向的一阶影响都为零。给每个补方向加上适当倍数的 $P$，定义

#numbered("323", [$ D \( u \, v \, z \) = B \( u \, v \, z \) + frac(sum_j z_j - ell \( B \( 0 \, 0 \, z \) \), ell \( P \)) thin P . $]) <eq-323>

这是在 $B$ 之前对 $u$ 作一次剪切，减去同一线性项即可逆转。于是 $D$ 可逆，且

#numbered("324", [$ D \( u \, v \, 0 \) = u P + v Q \, #h(1.4em) ell \( D \( 0 \, 0 \, z \) \) = sum_(j = 0)^(n - 1) z_j . $]) <eq-324>

当 $d = 2$ 时恰好增加一个方向。即使在这个最低维的例子中，该方向也要参与采样方程。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/VisibleModes.lean#L27")[pair\_inj] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/VisibleModes.lean#L33")[complement] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/VisibleModes.lean#L65")[tilted]]

#pagebreak()

#head("35.6")[用同一个生成元实现整个族] <sec-35-6>

令 $R_t$ 是逆时针旋转 $t$ 的二维矩阵。对初值参数 $w = \( u \, v \, z \)$，定义

#numbered("325", [$ lambda_j = frac(ln \( j + 2 \), 2 pi) \, #h(1.4em) M_t w = \( R_t \( u \, v \) \, \( e^(lambda_j t) z_j \)_j \) . $]) <eq-325>

#numbered("326", [$ J w = \( - v \, u \, \( lambda_j z_j \)_j \) \, #h(1.4em) frac(d, d t) M_t w = J M_t w . $]) <eq-326>

记 $A_(*) = Omega + C$。把 $D$ 看作到整个复矩阵实向量空间的单射，取实线性左逆 $G$。以下算子对所有初值通用。

#numbered("327", [$ A_w \( t \) = A_(*) + D M_t w \, #h(1.4em) L \( X \) = D J G \( X - \( "Re" "Tr" X \) A_(*) \) . $]) <eq-327>

#sub[核对原方程]

$D$ 的像无迹且厄米，故 $A_w \( t \)$ 厄米且迹一。代入式（327）消去 $A_(*)$，再用 $G D = I$。记 $w_0 = \( 1 \, 0 \, 0 \)$，得

#numbered("328", [$ L \( A_w \( t \) \) = D J M_t w = dot(A)_w \( t \) \, #h(1.4em) A_(w_0) \( t \) = Omega + X_0 \( t \) . $]) <eq-328>

所有参数给出全轴解。基准解处处正定，含增长方向的扰动则只需在事先指定的紧区间上正定。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SampleEvolution.lean#L44")[march\_ode] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SampleEvolution.lean#L81")[follow\_analytic] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SampleEvolution.lean#L86")[realize]]

#pagebreak()

#head("35.7")[从整圈返回分离附加方向] <sec-35-7>

取 $n + 1$ 个整圈返回时刻，再加两个相位，共 $n + 3 = d^2$ 个互异时刻。初值有 $d^2 - 1$ 个实参数，共同水平再给一个参数。保持时刻固定时，方程数与未知数正好相等。

#numbered("329", [$ tau^(*) = \( 0 \, 2 pi \, dots.h \, 2 pi n \, pi \/ 2 \, pi \) \, quad F_i \( tau \, w \, c \) = H \( C + D M_(tau_i) w \) - c . $]) <eq-329>

在 $\( tau^(*) \, w_0 \, c_0 \)$，式（320）给出 $F = 0$。设 $\( u \, v \, z \, gamma \)$ 在 $F$ 关于 $\( w \, c \)$ 的微分的核内，$gamma$ 为水平的变化量。各采样方程的微分给出

#numbered("330", [$ D H_(X_0 \( tau_i^(*) \)) \( D M_(tau_i^(*)) \( u \, v \, z \) \) = gamma . $]) <eq-330>

#sub[相邻两式相减]

在 $2 pi q$ 处平面转回原位。结合式（321）、（324）和（325），得到

#numbered("331", [$ k \( 16 u + 6 v \) + sum_(j = 0)^(n - 1) z_j \( j + 2 \)^q = gamma #h(1.4em) \( 0 lt.eq q lt.eq n \) . $]) <eq-331>

#numbered("332", [$ sum_(j = 0)^(n - 1) \( j + 1 \) z_j \( j + 2 \)^q = 0 #h(1.4em) \( 0 lt.eq q < n \) . $]) <eq-332>

式（332）来自第 $q + 1$ 式减去第 $q$ 式。节点 $2 \, dots.h \, n + 1$ 互异，故范德蒙德矩阵可逆，从而每个 $\( j + 1 \) z_j = 0$，即 $z = 0$。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SamplingDirections.lean#L33")[samples] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SamplingDirections.lean#L52")[row\_return] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SampleEvolution.lean#L150")[SharpSamples.separate] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SamplingInverse.lean#L106")[SharpSamples.direction]]

#pagebreak()

#head("35.8")[临界方程组的可逆性] <sec-35-8>

余下的扰动仅在平面内。在 $0 \, pi \/ 2 \, pi$ 三个时刻，其坐标依次为 $\( u \, v \) \, \( - v \, u \) \, \( - u \, - v \)$。把这些坐标分别代入式（321），可见三个方程为

#numbered("333", [$ k \( 16 u + 6 v \) = gamma \, #h(1.4em) 10 k u = gamma \, #h(1.4em) k \( 16 u - 6 v \) = gamma . $]) <eq-333>

首尾相减给 $12 k v = 0$，继而首两式给 $6 k u = 0$。因 $k eq.not 0$，必有 $u = v = gamma = 0$。核为零且两端维数相等，所以 $D_(\( w \, c \)) F$ 可逆。这里只靠参数计数无法得到该结论。

#sub[允许每个采样时刻独立变化]

令 $y = \( w \, c \)$，$y_0 = \( w_0 \, c_0 \)$。在基点附近 $F$ 实解析。为同时处理时刻及参数，考虑

#numbered("334", [$ Psi \( tau \, y \) = \( tau \, F \( tau \, y \) \) \, quad D Psi \( xi \, eta \) = \( xi \, D_tau F thin xi + D_y F thin eta \) . $]) <eq-334>

这个分块三角微分可逆。由逆函数定理，给定基点的任意邻域 $N$，其像包含 $\( tau^(*) \, 0 \)$ 的一个邻域。令第二分量为零，得到

#numbered("335", [$ exists epsilon > 0 \, med forall tau in B_epsilon \( tau^(*) \) \, med exists y \, med \( tau \, y \) in N \, quad F \( tau \, y \) = 0 . $]) <eq-335>

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SamplingDirections.lean#L66")[rows\_separate] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SamplingInverse.lean#L124")[SharpSamples.nonsingular] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SamplingInverse.lean#L21")[line\_test] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SamplingInverse.lean#L43")[vary]]

#pagebreak()

#head("35.9")[在整个紧区间上保持正定] <sec-35-9>

给定任意紧集 $K subset bb(R)$，在式（335）中选取 $N$ 时要满足三个条件。首先，采样点只有有限个，基点处每个输入都在解析邻域内。由连续性，缩小 $N$ 即可使 $F = 0$ 确实给出合法的共同读数。

#sub[逐点控制如何变成一致控制]

其次，对每个 $s in K$，基准态正定。正定性在厄米矩阵中是开条件，且 $\( w \, t \) mapsto A_w \( t \)$ 连续。取 $w_0$ 与 $s$ 的乘积邻域，使其中各态正定。用有限个这样的时间邻域覆盖 $K$，再交对应的初值邻域，得到

#numbered("336", [$ exists r > 0 \, med forall w in B_r \( w_0 \) \, med forall s in K \, quad A_w \( s \) succ 0 \, quad "Tr" A_w \( s \) = 1 . $]) <eq-336>

#sub[排除等熵解]

最后，由零时刻的非零导数，可在附近找到 $s_1$，使基准解在 $0$ 和 $s_1$ 的读数不同。两个读数在邻近初值下仍合法且不同，故

#numbered("337", [$ exists r' > 0 \, med forall w in B_(r') \( w_0 \) \, quad not "Rigid" \( A_w \) . $]) <eq-337>

合并三个邻域后应用式（335）。生成元与 $K$ 无关，但允许的时间扰动大小可依赖 $K$。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SamplingWindow.lean#L127")[usable] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SamplingDirections.lean#L126")[open\_failure] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SamplingWindow.lean#L149")[local\_failure] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SamplingWindow.lean#L165")[bad\_open]]

#pagebreak()

#head("35.10")[把所有时刻放进给定区间] <sec-35-10>

给定 $a < b$，取 $s in \( a \, b \)$。因为只有有限个基准时刻，存在充分大的 $rho > 0$ 使

#numbered("338", [$ phi.alt \( t \) = rho \( t - s \) \, quad v_i = s + tau_i^(*) \/ rho in \( a \, b \) quad \( forall i \) \, #h(1.4em) K = phi.alt \( \[ a \, b \] \) . $]) <eq-338>

对 $v$ 附近的任意时间组 $t$，将上节结论用于 $\( phi.alt \( t_i \) \)_i$ 和这个紧集 $K$。把所得解 $A$ 复合到原来的时间坐标上，得到

#numbered("339", [$ B = A compose phi.alt \, #h(1.4em) dot(B) = \( rho L \) B \, #h(1.4em) B \( t_i \) = A \( phi.alt \( t_i \) \) . $]) <eq-339>

$phi.alt$ 满射，故 $B$ 仍非刚性，且它在 $\[ a \, b \]$ 上处处正定。缩小时间组邻域可取到开盒 $product_i U_i subset.eq \( a \, b \)^(d^2)$。生成元 $rho L$ 在选盒内时刻前已固定。

#sub[少取时刻与限制轨道]

只保留 $m lt.eq d^2$ 个坐标，把其余坐标固定在中心值，就能将任一较短时间组补成完整时间组。对应的解满足保留的全部等式。再由定理 41，每个水平在 $\[ a \, b \]$ 上只命中有限次，故不可能覆盖 $\( a \, b \)$。限制到闭区间即证定理 68。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SamplingClock.lean#L34")[fit\_times] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SamplingClock.lean#L20")[retime] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/CriticalWindows.lean#L20")[failure\_box] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/CriticalWindows.lean#L87")[window]]

#pagebreak()

#head("35.11")[最小性与几乎处处的判据] <sec-35-11>

设 $d gt.eq 2$。定理 68 的构造同时给出了全轴非刚性解与其正定区间限制。因此当 $1 lt.eq m lt.eq d^2$ 时，对这个 $L$ 有

#numbered("340", [$ ∅ eq.not product_(j = 1)^m U_j subset.eq cal(B)_L^m \, #h(1.4em) \| cal(B)_L^m \| > 0 . $]) <eq-340>

开盒内任何选点都失败，故两种选点要求都无法满足。定理 70 中的结论甚至只要求读数在给定窗口上相同，式（311）已经排除了这种可能。

#sub[充分性与局部解]

反之，设 $m > d^2$。定理 56 对每个给定的 $L$ 给出

#numbered("341", [$ \| cal(B)_L^m \| = 0 \, #h(1.4em) \( product_(j = 1)^m U_j \) \\ cal(B)_L^m eq.not ∅ . $]) <eq-341>

任取这样的有效时间组。局部解有唯一全轴延拓，且在样本处与原解相同。若它非刚性，按式（309）该时间组必属坏集合，矛盾。刚性延拓的读数到处相同，一个样本便把该值确定为 $c$。限制回原区间即得定理 70 的充分性。

由此两种判据都恰在 $m gt.eq d^2 + 1$ 时成立。这就证明了定理 69 的高维情形。

#sub[窗口内允许哪些矩阵]

更一般地，在区间上只要求 $A \( s \) in P$，其中 $P$ 是任意包含所有正定密度矩阵的集合。若要求同一合法读数强制唯一全轴等谱延拓，阈值仍不变。上界的证明仅使用样本处的合法性，而定理 68 给出的解在整个区间都属于 $P$。取 $P = cal(D)_d$ 就得到允许零本征值的版本。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/CriticalWindows.lean#L125")[sharp\_volume] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCritical.lean#L51")[Paper.T70\_extension] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCritical.lean#L77")[Paper.T70\_states] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/KnownBound.lean#L55")[fixed\_window]]

#pagebreak()

#head("35.12")[一维边界与采样次序] <sec-35-12>

若 $d = 1$ 且只要求样本合法，一个时刻 $s$ 不够。取恒等算子作生成元。下式在 $s$ 处给出唯一的态，在 $s + 1$ 处迹为 $e$。

#numbered("342", [$ L = "Id" \, #h(1.4em) A \( t \) = e^(t - s) Omega \, #h(1.4em) dot(A) = A . $]) <eq-342>

因此全轴问题的最小数是 $2 = 1^2 + 1$，完成定理 69。若已知整个区间合法，则矩阵恒为标量 $1$。任何一次读数就确定了全区间的水平，这就是定理 70 的一维补充。

#sub[三个不同的问题]

固定一个特殊的生成元时，所需样本数可能更少。例如 $L = 0$ 时只要一次。定理 69 给出的是对所有生成元都适用、但允许依生成元选点的最小保证。

若要用同一组时刻检验所有未知生成元，则定理 55 仍只给充分上界。另一方面，定理 57 在 $m lt.eq d \( d - 1 \)$ 时使每个时间组失效且解全轴正定。定理 68 把反例推进到 $d^2$，要求在整个指定窗口正定，并保证失效时间组含有非空开集。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SharpSampling.lean#L20")[scalar\_failure] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCritical.lean#L36")[Paper.T69\_minimum] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCritical.lean#L44")[Paper.T70\_one] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCritical.lean#L88")[Paper.T70\_state\_one]]

#pagebreak()

#head("35.13")[二能级例子中的四次命中] <sec-35-13>

用二能级系统说明基准轨道。取 $delta = 1 \/ 20$，将式（319）的平面坐标除以 $delta$，得到 $x = 4 cos t$ 和 $y = 3 + 2 sin t$。此时两个本征值为 $1 \/ 2 plus.minus sqrt(x^2 + y^2) \/ 20$。

#fig("figures/ellipse.svg", alt:"等熵圆和三相位采样椭圆，二能级算例")

#cap[图 9　左图的椭圆与半径为 5 的圆相交于三点。右图给出熵亏损曲线。首尾两次命中来自同一平面位置。]

因为 $x^2 + y^2 = 25 + 12 sin t - 12 sin^2 t lt.eq 28$，全程正定。在 $0 \, pi \/ 2 \, pi \, 2 pi$ 四个时刻本征值均为 $3 \/ 4 \, 1 \/ 4$。在 $3 pi \/ 2$ 处则为 $11 \/ 20 \, 9 \/ 20$，读数已改变。

图中仅展示基准轨道。把四个采样时刻独立扰动时，须再利用式（325）中增长因子为 2 的附加方向。定理 70 给出保证成功的最小数为五。

#sub[把四个时刻分别移开]

附带脚本 #link(repo.replace("/tree/","/blob/")+"/verification/critical.py", text(fill:teal)[critical.py]) 以 $pi \/ 320$ 为单位，把四个时刻改为 $\( 1 \, 158 \, 323 \, 636 \)$。在式（325）中重设 $z$ 的单位，置 $Z = 2^(t \/ \( 2 pi \)) z$，$X = 4 \( u cos t - v sin t \) + Z$，$Y = 3 + 2 \( u sin t + v cos t \)$。矩阵对角元为 $1 \/ 2 plus.minus Z \/ 20$，右上元为 $\( X + i Y \) \/ 20$。

以四个半径平方相同为约束，对初值及共同水平做有理区间检验。四处共同的 $X^2 + Y^2 + Z^2$ 在 25 与 26 之间，在 $3 pi \/ 2$ 处则小于 2。整个 $\[ 0 \, 9 pi \/ 4 \]$ 上本征值均大于 $3 \/ 20$。二元熵在较大本征值大于 $1 \/ 2$ 时严格递减，故读数确有变化。该检验独立于 Lean 中的开集证明。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SamplingWindow.lean#L56")[full\_frame] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SampleEvolution.lean#L44")[march\_ode] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SamplingDirections.lean#L33")[samples] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCritical.lean#L17")[Paper.T68]]

#pagebreak()

#head("36")[不预设整体幺正的守恒问题] <sec-36>

这里把“宇宙”理解为模型指定的完整物理系统。首先要说明哪些数据构成同一物理历史，哪些实验可以比较两次制备，以及参照如何随时间切片转移。只给出一个时刻的态，无法判定一条守恒律。

#sub[三种不同的问题]

有限维时先研究一个固定步长的动力学。在什么可制备性条件下，正向演化必然保持所有态的谱？第 36.1--36.5 节给出充要条件。其检验涉及多种不同制备。单一实际历史未必需要这种条件。

在无限维中，均匀密度矩阵通常不存在。第 37--40 节从两个输入和两个误差重新构造读数，精确接回前文的总量及分量。给定一个方向的信息比较后，什么时候一次有限积分相等就够了？

第 41--44 节研究物理原因。完整的柯西数据能够确定解上的可观测量。我们从支集、约束和运动方程推导这一点，最后构造一个膨胀时空上的场。它的称序严格为正且守恒，同一高斯表示中却无法用幺正算符实现指定的标签演化。

#cap[结论针对模型。第 45 节讨论把它用于现实宇宙还需要哪些证据。]

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L49")[Paper.T71] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L243")[Paper.T78] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L478")[Paper.T88] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L604")[Paper.T94] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperClosure.lean#L26")[Paper.T96]]

#pagebreak()

#head("36.1")[制备能追溯多远] <sec-36-1>

令 $D$ 为 $M_d \( bb(C) \)$ 中全部密度矩阵，$d gt.eq 1$。固定复线性映射 $F$，只要求 $F \( D \) subset.eq D$。这包括正向合法性和混合制备的一致性。没有预设完全正性、保单位元、逆映射或哈密顿量。

#sub[定义 8　可追溯制备与共同可达集]

#numbered("343", [$ cal(A) \( F \) : quad exists K subset.eq D \, quad "span"_(bb(C)) K = M_d \, #h(1.4em) K subset.eq overline(F \( K \)) . $]) <eq-343>

#numbered("344", [$ C_F = inter.big_(n gt.eq 0) overline(F^n \( D \)) \, #h(1.4em) cal(C) \( F \) : quad "span"_(bb(C)) C_F = M_d . $]) <eq-344>

每个厄米矩阵是秩一态的实线性组合。再分解一般矩阵的厄米部分和反厄米部分，就得 $D$ 的复张成是全空间。若 $cal(C)$ 成立，可从 $C_F$ 取出 $d^2$ 个固定目标。因 $F^n \( D \)$ 紧，定义中的每个极限目标都能在该步数精确到达。

对固定 $B in D$ 和任意 $0 < r lt.eq 1$，制备 $\( 1 - r \) B + r D$ 仍张成全空间。它含 $B$，减去公共项后便能恢复 $r D$。这说明张成可由很小的制备变化实现。前驱要求还须另证。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L17")[Paper.D8] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L49")[Paper.T71] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Calibration.lean#L71")[core\_basis] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Calibration.lean#L36")[dilute\_span]]

#pagebreak()

#head("36.2")[从任意深度的前驱构造逆映射] <sec-36-2>

#claim[#strong[定理 71　有限维等价条件。] 在第 36.1 节的假设下，任选一个固定的 $0 < t < 1$。下面七个条件等价。最后三种守恒均对所有输入态要求。]

#numbered("345", [$ cal(A) \( F \) arrow.l.r.double cal(C) \( F \) arrow.l.r.double F \( D \) = D arrow.l.r.double "spec" \( F rho \) = "spec" \( rho \) med med \( rho in D \) . $]) <eq-345>

#numbered("346", [$ cal(C) \( F \) arrow.l.r.double P compose F = P arrow.l.r.double G_t compose F = G_t arrow.l.r.double S compose F = S . $]) <eq-346>

证明从 $cal(A)$ 开始。紧性使 $F \( overline(K) \)$ 闭，故 $overline(K) subset.eq F \( overline(K) \)$。迭代即得 $K subset.eq C_F$。反过来，若满射则可取 $K = D$。现在从 $cal(C)$ 证明满射。

令 $p_j$ 为固定目标基。算符取值映射 $A mapsto \( A p_j \)_j$ 有连续线性左逆，$F^n$ 的取值均在紧集 $D^(d^2)$。取严格递增的 $n_i$ 使 $F^(n_i) arrow.r B$。各 $p_j$ 在这些步数有前驱。对每个 $j$ 用紧性取前驱的收敛子列，得到 $p_j in B \( D \)$，所以 $B$ 满射。

#numbered("347", [$ r_i = n_(i + 1) - n_i - 1 \, quad F^(r_(i_k)) arrow.r C \, #h(1.4em) C F B = F C B = B . $]) <eq-347>

同一紧性给出最后的子列。消去满射 $B$ 得 $C F = F C = 1$。因 $D$ 闭，$C \( D \) subset.eq D$。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L49")[Paper.T71] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FiniteCosmos.lean#L18")[access\_core] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DeepHistories.lean#L70")[compact\_steps] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DeepHistories.lean#L90")[reverse\_step]]

#pagebreak()

#head("36.3")[满射为何保持重数] <sec-36-3>

设 $P_j \, Q_i$ 分别来自输入与输出的正交本征基，均为秩一投影。定义非负实矩阵 $M$。列和为一来自 $F \( P_j \) in D$，谱向量满足下式。

#numbered("348", [$ M_(i j) = "Tr" \( Q_i F \( P_j \) \) \, #h(1.4em) p = lambda \( rho \) \, quad q = lambda \( F rho \) = M p . $]) <eq-348>

若 $F$ 对 $D$ 为满射，对每个 $i$ 取 $Y in D$ 使 $F \( Y \) = Q_i$。将 $Y$ 按自己的本征基写成 $sum_k u_k R_k$。每个 $u_k lt.eq 1$ 且所有响应非负，故

#numbered("349", [$ 1 = sum_k u_k "Tr" \( Q_i F \( R_k \) \) lt.eq "Tr" \( Q_i F \( 1 \) \) = sum_j M_(i j) . $]) <eq-349>

总和是 $d$，故每一行之和也为一。由双随机比较，若两列谱不能由置换对齐，下面两个不等式同时严格。也可对每一行应用严格凸性。各行取等要求该行仅混合相等的输入值，列和条件再保证重数。

#numbered("350", [$ G_t \( F rho \) < G_t \( rho \) \, #h(1.4em) E \( F rho \) < E \( rho \) . $]) <eq-350>

第 36.2 节的逆映射同样对 $D$ 为满射。若谱有变化，应用于逆向会给出相反的严格不等式。故谱不变，包括零空间维数。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L49")[Paper.T71] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FrameTransport.lean#L88")[response\_one] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FrameTransport.lean#L108")[frame\_doubly] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FrameTransport.lean#L123")[eigen\_transport] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PositiveStep.lean#L51")[reverse\_spectrum]]

#pagebreak()

#head("36.4")[一个读数与全部输入] <sec-36-4>

若固定 $t$ 下对每个输入都有 $G_t \( F rho \) = G_t \( rho \)$，取 $rho = 1 \/ d$，其中 $1$ 表示单位矩阵。增益是非负项之和，且每项分母严格为正。故输出也为均匀态。若改为熵守恒，同一结论来自熵亏损的唯一零点。线性给出

#numbered("351", [$ F \( 1 \/ d \) = 1 \/ d \, #h(1.4em) F \( 1 \) = 1 . $]) <eq-351>

所以第 36.3 节的行和直接为一。严格分支与任一守恒假设矛盾，故两者各自蕴含等谱。等谱又给出所有对称谱函数不变。

#sub[只测纯度]

令 $P \( X \) = "Tr" \( X^2 \)$，用希尔伯特--施密特范数。对任意两态和其中点应用纯度守恒，利用线性和下式可知 $F$ 在 $D$ 上保距。

#numbered("352", [$ parallel X - Y parallel_2^2 = 2 P \( X \) + 2 P \( Y \) - 4 P \( \( X + Y \) \/ 2 \) . $]) <eq-352>

若 $X in.not F \( D \)$，紧性给出正距离 $delta$。任意 $m > n$ 时，迭代像之间的距离为 $parallel F^(m - n) X - X parallel_2 gt.eq delta$，与紧性矛盾。满射遂得，完成定理 71 的证明。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L49")[Paper.T71] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PositiveStep.lean#L79")[prior\_spectrum] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PositiveStep.lean#L96")[entropy\_spectrum] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PurityReturn.lean#L70")[purity\_onto]]

#pagebreak()

#head("36.5")[有限维总量与两个反例] <sec-36-5>

#claim[#strong[定理 72　由制备推出守恒。] 设 $F \( D \) subset.eq D$ 且 $cal(A) \( F \)$ 成立。则 $F \( 1 \) = 1$，相对于最大混合态的全部先验增益及相应总量守恒。式（353）取对紧集有限的先验测度 $nu$，第 38 节给出与原实验的联系。]

#numbered("353", [$ integral_(\( 0 \, 1 \)) G_t \( F rho \) thin frac(d nu \( t \), t) = integral_(\( 0 \, 1 \)) G_t \( rho \) thin frac(d nu \( t \), t) . $]) <eq-353>

由定理 71，输入与输出只差谱排列。以下两个例子取 $d = 2$。全局转置 $X mapsto X^top$ 满足这些结论。它颠倒乘积，取矩阵单位 $E_01 \, E_10$ 即排除同一个幺正共轭实现。这个例子只检验本节公理。

#sub[可逆的线性公式仍可丢失信息]

#numbered("354", [$ F \( X \) = X \/ 2 + "Tr" \( X \) 1 \/ 4 \, #h(1.4em) \( 1 \, 0 \) mapsto \( 3 \/ 4 \, 1 \/ 4 \) . $]) <eq-354>

在标量矩阵上 $F$ 是恒等映射，在无迹子空间上乘以 $1 \/ 2$。故此映射在矩阵空间单射，但等先验增益从 $1 \/ 3$ 降至 $1 \/ 15$。每个 $N$ 都可在 $F^N \( D \)$ 中取基，且该基在所有深度 $m lt.eq N$ 均可达。若同一组基能用于任意 $N$，定理 71 将排除上述严格下降。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L66")[Paper.T72] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L81")[Paper.T72\_transpose] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L93")[Paper.T72\_noise] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L106")[Paper.T72\_panels]]

#pagebreak()

#head("37")[两个代价定义的称序] <sec-37>

不再固定维数。一次实验 $A$ 由可用决策集 $S$ 以及非负的实值代价 $m \, a$ 给出。要求每个实数 $r$ 都有常数决策，其代价为 $\( \( 1 - r \)^2 \, r^2 \)$。这项标定使不同实验可以用同一基线比较。

#sub[定义 9　风险、增益和积分总量]

#numbered("355", [$ R_t \( z \) = t m \( z \) + \( 1 - t \) a \( z \) \, quad b_A \( t \) = inf_(z in S) R_t \( z \) \, #h(1.4em) 0 < t < 1 . $]) <eq-355>

#numbered("356", [$ G_A \( t \) = 1 - frac(b_A \( t \), t \( 1 - t \)) \, #h(1.4em) I_nu \( A \) = integral_(\( 0 \, 1 \)) G_A \( t \) thin frac(d nu \( t \), t) . $]) <eq-356>

取 $r = t$ 得 $0 lt.eq b_A \( t \) lt.eq t \( 1 - t \)$，故 $0 lt.eq G_A lt.eq 1$。仿射函数的下确界为凹函数，在开区间有限，故连续。于是 $G_A$ 连续可测。无需对决策空间指定拓扑或假定最优决策存在。

若 $S subset.eq T$ 且两者使用同一代价，则 $G_S lt.eq G_T$。沿用前文分解，把受限读数与增加决策后获得的增量分别积分。

#numbered("357", [$ I_nu \( T \) = I_nu \( S \) + integral_(\( 0 \, 1 \)) frac(G_T \( t \) - G_S \( t \), t) thin dif nu \( t \) . $]) <eq-357>

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L29")[Paper.D9] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DecisionRisk.lean#L57")[bayes\_bounds] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DecisionRisk.lean#L84")[continuous\_profile] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PriorLaws.lean#L24")[split\_total]]

#pagebreak()

#head("37.1")[比较全部决策的精确条件] <sec-37-1>

记误差向量 $e_A \( x \) = \( m_A \( x \) \, a_A \( x \) \)$，采用逐坐标次序。称 $B$ 可在误差 $delta gt.eq 0$ 内模拟 $A$，记 $A prec.curly.eq_delta B$，若下式成立。两个代价必须用同一个 $y$ 同时控制。记 $prec.curly.eq = prec.curly.eq_0$。

#numbered("358", [$ forall x in S_A med forall epsilon > 0 med exists y in S_B \, quad e_B \( y \) lt.eq e_A \( x \) + \( delta + epsilon \) \( 1 \, 1 \) . $]) <eq-358>

#claim[#strong[定理 73　比较定理。] 两个实验均已标定。若 $U_B = e_B \( S_B \) + \[ 0 \, oo \)^2$ 凸，则下式等价。]

#numbered("359", [$ A prec.curly.eq_delta B arrow.l.r.double forall t in \( 0 \, 1 \) \, quad b_B \( t \) lt.eq b_A \( t \) + delta . $]) <eq-359>

正向先加权，再令 $epsilon$ 趋于零并取下确界。反向固定 $x$，令 $p = e_A \( x \) + delta \( 1 \, 1 \)$。若 $p$ 在 $overline(U_B)$ 外，严格分离给出线性泛函 $ell$ 与常数 $c$。

#numbered("360", [$ ell \( p \) < c < ell \( u \) quad \( u in overline(U_B) \) \, #h(1.4em) ell \( v \) = alpha v_1 + beta v_2 . $]) <eq-360>

上集无界迫使 $alpha \, beta gt.eq 0$。若某个系数为零，标定点 $\( 1 \, 0 \)$ 或 $\( 0 \, 1 \)$ 与 $p gt.eq 0$ 即给出矛盾。除以 $alpha + beta$ 得内点先验 $t = alpha \/ \( alpha + beta \)$，于是 $b_B \( t \) > R_t^A \( x \) + delta$，矛盾。故 $p$ 在闭包内，任意小邻域给出所需的 $y$。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L120")[Paper.T73] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ErrorComparison.lean#L86")[sharp\_comparison] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ErrorComparison.lean#L68")[error\_closure] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ErrorComparison.lean#L44")[positive\_axes]]

#pagebreak()

#head("37.2")[一次积分何时足够] <sec-37-2>

#claim[#strong[定理 74　一个有限总量的逆命题。] 设 $A prec.curly.eq B$，两者均已标定且 $U_A$ 凸。若 $nu$ 对每个非空开区间赋正测度，$I_nu \( A \) < oo$，则有]

#numbered("361", [$ I_nu \( A \) = I_nu \( B \) arrow.l.r.double G_A \|_(\( 0 \, 1 \)) = G_B \|_(\( 0 \, 1 \)) arrow.l.r.double B prec.curly.eq A . $]) <eq-361>

因为 $G_B - G_A gt.eq 0$，有限积分相等迫使差几乎处处为零。若某点差为正，连续性使其在非空开区间上为正，矛盾。定理 73 给出反向模拟。反之，双向模拟逐点给出两个不等式，故所有总量均相等。这里允许针对每个决策分别找模拟，不能由此推断存在同一个恢复信道。

#sub[两个无穷总量不能比较损失]

三个结果的两态为 $p = \( 1 \/ 2 \, 1 \/ 2 \, 0 \)$ 与 $q = \( 0 \, 0 \, 1 \)$。使用平方损失。全体实值评分可完全区分。若合并后两个结果，最优评分为 $\( 1 \, t \/ \( 2 - t \) \, t \/ \( 2 - t \) \)$。

#numbered("362", [$ G_A \( t \) = frac(1 - t, 2 - t) < 1 = G_B \( t \) \, #h(1.4em) I_(d t) \( A \) = I_(d t) \( B \) = + oo . $]) <eq-362>

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L134")[Paper.T74] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L147")[Paper.T74\_infinite] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PriorLaws.lean#L40")[one\_finite] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SingularLoss.lean#L99")[infinite\_warning]]

#pagebreak()

#head("37.3")[量子输入和乘法次序] <sec-37-3>

令 $cal(M)$ 是含幺实星代数，伴随与实标量相容。复算符代数可忘掉复标量结构，仍保留全部元素。用 $omega \, eta$ 分别表示实际态与参照态在下列意义下的读数。复量子态取实部就能得到这样的泛函。

#sub[定义 10　两个输入的量子实验]

#numbered("363", [$ omega in "Hom"_(bb(R)) \( cal(M) \, bb(R) \) \, quad omega \( 1 \) = 1 \, quad omega \( X^(*) \) = omega \( X \) \, quad omega \( X^(*) X \) gt.eq 0 . $]) <eq-363>

#numbered("364", [$ m \( Z \) = omega \( \( 1 - Z \)^(*) \( 1 - Z \) \) \, #h(1.4em) a \( Z \) = eta \( Z Z^(*) \) . $]) <eq-364>

这里允许非自伴的 $Z$。第二项次序对应相对熵的变分式，第 39.1 节给出变量替换。任一含 $1$ 的实线性决策空间都有常数决策 $r 1$，两项代价恰为定义 9 的标定值。

记 $Q \( X \) = omega \( X^(*) X \)$。当 $a + b = 1$ 时，展开并使用实线性得

#numbered("365", [$ Q \( a X + b Y \) = a Q \( X \) + b Q \( Y \) - a b Q \( X - Y \) . $]) <eq-365>

在非负权重下两项代价均为凸函数。因此只要决策集凸，代价上集也凸，定理 73 适用。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L34")[Paper.D10] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FieldStates.lean#L28")[opposite] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FieldStates.lean#L41")[Cosmos.normalized] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/QuantumComparison.lean#L15")[quantum\_convex] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L162")[Paper.T75]]

#pagebreak()

#head("37.4")[单向物理操作和反向模拟] <sec-37-4>

考虑实线性保幺、保伴随映射 $L : cal(M) arrow.r cal(N)$。给定源输入 $\( omega \, eta \)$ 和目标输入 $\( rho \, sigma \)$。要求读数相容，且只在这两个目标输入下检验 Schwarz 不等式。

#numbered("366", [$ rho L = omega \, quad sigma L = eta \, #h(1.4em) tau \( \( L X \)^(*) L X \) lt.eq tau \( L \( X^(*) X \) \) quad \( tau = rho \, sigma \) . $]) <eq-366>

#claim[#strong[定理 75　两输入操作。] 令 $A \, B$ 分别为两代数上使用全部决策的实验。在上述条件下 $A prec.curly.eq B$。若 $nu$ 对非空开集赋正测度且 $I_nu \( A \)$ 有限，则其守恒等价于 $B prec.curly.eq A$。]

把 $X = 1 - Z$ 代入第一条平方比较，把 $X = Z^(*)$ 代入第二条。可用同一决策 $L Z$ 同时实现两个上界。定理 74 适用。若 $L$ 还是乘法同态，两项代价对每个像决策精确相等。像外的决策是否额外提供信息仍须检查。

#sub[稠密性提供另一方向]

若决策集含常数且在使两个代价连续的拓扑中稠密，对每个决策取两个代价容许邻域的交即可得到模拟。可先检验乘法、减法、伴随与输入连续。第 44 节将直接从双交换子导出所需的逼近。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L162")[Paper.T75] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/QuantumComparison.lean#L31")[schwarz] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/QuantumComparison.lean#L42")[exact\_observables] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/QuantumComparison.lean#L59")[complete\_slice]]

#pagebreak()

#head("37.5")[不求逆的最优性证书] <sec-37-5>

对整个代数上的量子实验，取实对称半正定形式 $B_t$ 和线性余项 $d_Z$。对称性来自取伴随不改变读数。

#numbered("367", [$ B_t \( X \, Y \) = t omega \( X^(*) Y \) + \( 1 - t \) eta \( Y X^(*) \) \, #h(1.4em) d_Z \( Y \) = t omega \( Y \) - B_t \( Z \, Y \) . $]) <eq-367>

#numbered("368", [$ R_t \( Z + r Y \) - R_t \( Z \) = r^2 B_t \( Y \, Y \) - 2 r d_Z \( Y \) . $]) <eq-368>

记 $b$ 为全代数风险下确界。对任意 $delta gt.eq 0$ 有精确证书

#numbered("369", [$ R_t \( Z \) lt.eq b + delta arrow.l.r.double forall Y \, quad d_Z \( Y \)^2 lt.eq delta B_t \( Y \, Y \) . $]) <eq-369>

左式等价于每条直线上增量加 $delta$ 非负。若二次项系数为正，配方得右式。若为零，对所有实数非负要求一次项为零。反向沿 $Y = W - Z$ 取 $r = 1$，再对 $W$ 取下确界。

因此受限空间无损，当且仅当每个 $delta > 0$ 都有受限决策满足右式。若存在余项处处为零的 $Z$，代入 $Y = Z$ 便得 $b = t - t omega \( Z \)$。这一判据没有用紧性、正规方程可逆性或最小值存在性。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SquareGap.lean#L71")[certificate] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SquareGap.lean#L39")[increment] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SquareGap.lean#L49")[scalar\_increment] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SquareGap.lean#L100")[sufficient\_decisions]]

#pagebreak()

#head("38")[参照态从哪里来] <sec-38>

#claim[#strong[定理 76　迹参照的适用范围。] 设输入 $tau$ 满足循环性 $tau \( X Y \) = tau \( Y X \)$。在全矩阵代数上它唯一。若代数中有两个像正交的等距元，则此类输入不存在。]

#numbered("370", [$ tau \( X \) = frac("Re" "Tr" X, d) quad \( X in M_d \( bb(C) \) \) . $]) <eq-370>

矩阵单位给出 $tau \( E_(i i) \) = tau \( E_(i j) E_(j i) \) = tau \( E_(j j) \)$。各项合计一。循环移动对角投影可消去非对角项。取伴随消去 $i E_(j j)$ 的读数，实线性即给上式，反向由通常迹的循环性验证。

现在设 $u^(*) u = v^(*) v = 1$ 且 $u^(*) v = 0$。令 $P = u u^(*)$、$Q = v v^(*)$。它们是正交投影，循环性要求 $tau \( P \) = tau \( Q \) = 1$。于是

#numbered("371", [$ 0 lt.eq tau \( \( 1 - P - Q \)^(*) \( 1 - P - Q \) \) = 1 - 1 - 1 = - 1 . $]) <eq-371>

例如在可数正交基上，把基向量分别送到偶数位与奇数位就给出这样的等距元。因此推广时需指定第二输入的物理来源。不同参照一般产生不同数值。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L180")[Paper.T76] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L193")[Paper.T76\_infinite] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/IntrinsicTrace.lean#L93")[mixed\_cyclic] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/IntrinsicTrace.lean#L16")[no\_trace]]

#pagebreak()

#head("38.1")[全矩阵实验返回原来的增益] <sec-38-1>

令 $omega \( X \) = "Re" "Tr" \( rho X \)$，取上节迹参照。写 $a = 1 \/ d$、$rho = V "diag" \( p \) V^(*)$。对固定 $0 < t < 1$ 定义

#numbered("372", [$ z_i = frac(t p_i, t p_i + \( 1 - t \) a) \, #h(1.4em) Z = V "diag" \( z \) V^(*) . $]) <eq-372>

逐项乘分母，再共轭回原基，得到下式。将等式右乘 $Y$ 并取迹实部，利用 $Z = Z^(*)$ 和迹的循环性，得到第 37.5 节的余项恒为零。

#numbered("373", [$ t rho Z + \( 1 - t \) a Z = t rho \, #h(1.4em) b \( t \) = t - t "Tr" \( rho Z \) . $]) <eq-373>

因此扩大到非自伴决策没有改变最优值。利用 $sum_i p_i = sum_i a = 1$ 化简得到

#numbered("374", [$ G_(omega \, tau) \( t \) = sum_i frac(t \( 1 - t \) \( p_i - a \)^2, t p_i + \( 1 - t \) a) = G_t \( rho \) . $]) <eq-374>

任何与 $rho$ 交换的矩阵都保持其每个本征子空间，因而与 $Z$ 交换。这一点在有简并时仍成立，是下页对称限制的关键。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MatrixPrior.lean#L93")[matrix\_minimizer] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MatrixPrior.lean#L124")[matrix\_profile] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MatrixPrior.lean#L61")[stationarity] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MatrixPrior.lean#L72")[decision\_identity]]

#pagebreak()

#head("38.2")[称、序和总量逐一相接] <sec-38-2>

沿用前文的酉群作用、概率测度和弱平均条件。记平均态为 $macron(rho)$。在全矩阵决策空间 $T$ 中令 $S$ 包含且仅包含 $Z$ 与 $Z^(*)$ 均同所有 $U_g$ 交换的决策。

#claim[#strong[定理 77　与定义 3 一致。] 对迹参照和紧集上有限的先验测度 $nu$，受限积分是原来的称，增量积分是原来的序，两者之和是原来的称序和。]

#numbered("375", [$ G_S \( t \) = G_t \( macron(rho) \) \, quad G_T \( t \) = G_t \( rho \) \, quad G_T \( t \) - G_S \( t \) = O_t . $]) <eq-375>

#numbered("376", [$ cal(I)_nu \( rho \, U \) = (I_nu \( S \) \, integral_(\( 0 \, 1 \)) \( G_T - G_S \) thin frac(d nu \( t \), t)) \, quad C_nu = I_nu \( T \) . $]) <eq-376>

证明。受限 $Z$ 使 $\( 1 - Z \)^(*) \( 1 - Z \)$ 不变。因而实际态与平均态在这个代价上给出相同读数。第二代价只用迹参照。平均态与表示交换，由第 38.1 节，它的全空间最优决策已在 $S$ 内。这就证明逐点等式，积分得到结论。

总量守恒仍然容许两个分量相互转移。在场论中若没有指定受限实验，只讨论总量。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L208")[Paper.T77] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L227")[Paper.T77\_total] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MatrixSplit.lean#L38")[fixed\_risk] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MatrixSplit.lean#L51")[fixed\_profile]]

#pagebreak()

#head("38.3")[不同时间切片如何比较] <sec-38-3>

在解代数 $cal(B)$ 上固定两个输入 $omega \, eta$。切片代数 $cal(A)_s$ 经含幺实星同态 $j_s$ 映入 $cal(B)$。各切片上的态由复合得到。这样，同一场解在两个时刻可以有不同的坐标读数。

#numbered("377", [$ omega_s = omega compose j_s \, #h(1.4em) eta_s = eta compose j_s \, #h(1.4em) G_s \( t \) = G_(j_s \( cal(A)_s \)) \( t \) . $]) <eq-377>

#claim[#strong[定理 78　切片守恒。] 若两切片的像各自能按第 37.1 节在零容许量下模拟整个解代数，则所有先验下的增益相同，任意先验积分相同。]

同态把两个平方精确送到像内对应平方，故上式成立。反向模拟由包含关系给出，定理 73 的正向证明即足够。两边都等于解代数的读数。若有乘法关系的商消去了规范方向，只要两输入在商上有定义，同样适用。

若两切片均为同维全矩阵代数，实际读数由密度矩阵给出，参照在解代数上循环，则拉回仍循环。由定理 76--77 恢复原始 $G_t$ 和全部先验积分。没有循环参照时，守恒的是指定态对的可区分性。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L243")[Paper.T78] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L265")[Paper.T78\_finite] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/CovariantSlice.lean#L36")[pull\_cost] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/CovariantSlice.lean#L58")[slice\_independence]]

#pagebreak()

#head("39")[无限维的积分与谱] <sec-39>

把定义 9 中 $d nu = d t$ 的总量记作 $K$，单位为纳特。先给出一个对所有已标定实验成立的变分恒等式，再证明任意含幺实线性量子决策空间的增益都有唯一的标量谱表示。

#sub[先变换非负被积函数]

#numbered("378", [$ k \( r \) = inf_z (frac(m \( z \), r) + a \( z \)) \, #h(1.4em) t = \( 1 + r \)^(- 1) \, quad r > 0 . $]) <eq-378>

因为 $t \/ \( 1 - t \) = 1 \/ r$，有 $k \( r \) = b \( t \) \/ \( 1 - t \)$。常数决策给出 $k \( r \) lt.eq t$。换元是从正半轴到开单位区间的严格递减双射，导数为 $- t^2$。

#numbered("379", [$ frac(1, 1 + r) - k \( r \) = t^2 frac(G \( t \), t) \, #h(1.4em) K = integral_0^oo (frac(1, 1 + r) - k \( r \)) d r . $]) <eq-379>

积分保留括号中的整体。两项各自的积分可能发散。以上推导允许 $K = + oo$，也允许某个尺度上没有最优决策。除以 $ln 2$ 转为比特。对第 38.1 节的矩阵实验，所得正是原文的熵亏损。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/KosakiRisk.lean#L75")[kosaki\_identity] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/KosakiRisk.lean#L44")[parallel\_eq] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L283")[Paper.T79] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L310")[Paper.T80]]

#pagebreak()

#head("39.1")[与算符相对熵的接口] <sec-39-1>

在定义 10 中开放全代数决策。记 $s = 1 - t$。采用文献 #basecite("13") 命题 3.5 式（39）的二次表达式，输入取归一化态，使用自然对数的归一化。

#numbered("380", [$ V_s \( A \) = frac(1 + omega \( A + A^(*) \) + \( 1 - s \) omega \( A^(*) A \) + s eta \( A A^(*) \), s) . $]) <eq-380>

直接令 $Z = - t A$。展开 $m \( Z \)$，用 $a \( Z \) = t^2 eta \( A A^(*) \)$，得到

#numbered("381", [$ V_(1 - t) \( A \) = 1 / t (frac(R_t \( - t A \), t \( 1 - t \)) - 1) \, quad inf_A V_(1 - t) \( A \) = - frac(G \( t \), t) . $]) <eq-381>

#numbered("382", [$ K = integral_0^1 - inf_A V_(1 - t) \( A \) thin dif t . $]) <eq-382>

#sub[哪些等同来自文献]

对冯诺依曼代数的正规态，在 Kosaki 变分公式适用的框架内，这个全代数积分给出 Araki 相对熵 $D \( omega parallel eta \)$，参见 #basecite("12") #basecite("13")。变量顺序由平方项和正负号固定。支集不相容时允许无穷大。

Lean 核验了从二次表达式到本文积分的等式。相对模算子定义与该变分式之间的等同引用文献。下面的谱表示和守恒证明完全在二次实验内部进行，对一般实线性子空间也有效。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L296")[Paper.T79\_variational] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/VariationalEntropy.lean#L29")[variational\_glb] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/VariationalEntropy.lean#L18")[cost\_substitution]]

#pagebreak()

#head("39.2")[任意可测空间的标量实验] <sec-39-2>

设 $lambda$ 是可数个有限测度之和，$p \, q$ 是处处非负的可测概率密度。决策为任意有界可测实函数。两项代价分别是对 $\( 1 - z \)^2 p$ 与 $z^2 q$ 的积分。定义 $h_t = t p + \( 1 - t \) q$，同时为零处的分数均取零。

#numbered("383", [$ z_t = frac(t p, h_t) \, #h(1.4em) H_t \( p \, q \) = frac(\( 1 - t \) \( p - q \)^2, h_t) . $]) <eq-383>

记逐点加权损失为 $r_t \( z \) = t p \( 1 - z \)^2 + \( 1 - t \) q z^2$。配方得

#numbered("384", [$ r_t \( z \) = t \( 1 - t \) \( \( 1 - t \) p + t q - t H_t \( p \, q \) \) + h_t \( z - z_t \)^2 . $]) <eq-384>

第一项非负，故 $H_t lt.eq \( \( 1 - t \) p + t q \) \/ t$。这保证每个内部先验下核可积。对每个允许的决策积分，再利用 $z_t$ 达到下界和两密度各自积分为一，得到

#numbered("385", [$ b \( t \) = integral frac(t \( 1 - t \) p q, h_t) thin dif lambda \, #h(1.4em) frac(G \( t \), t) = integral H_t \( p \, q \) thin dif lambda . $]) <eq-385>

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L283")[Paper.T79] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SpectralKernel.lean#L35")[scalar\_gap] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SpectralRisk.lean#L74")[bayes\_formula] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SpectralEntropy.lean#L25")[kernel\_profile]]

#pagebreak()

#head("39.3")[奇异端点与扩展相对熵] <sec-39-3>

#claim[#strong[定理 79　标量熵公式。] 在第 39.2 节的条件下，$K$ 等于两概率密度的扩展相对熵。即使其值无穷，以下各步仍有效。]

令 $Psi \( p \, q \) = p ln \( p \/ q \) - p + q$，其中 $Psi \( 0 \, q \) = q$，$p > 0$ 时 $Psi \( p \, 0 \) = + oo$。当 $p \, q > 0$，写 $h = q + t \( p - q \)$。若 $p eq.not q$，则 $H_t = p \( p - q \) \/ h - \( p - q \)$，直接积分得

#numbered("386", [$ integral_0^1 H_t \( p \, q \) thin dif t = Psi \( p \, q \) . $]) <eq-386>

若 $p = 0 < q$，核恒为 $q$。若 $q = 0 < p$，核为 $p \( 1 - t \) \/ t$，在零点附近积分发散。两个密度同时为零时恒为零。于是核和逐点积分都非负。Tonelli 定理给出

#numbered("387", [$ K = integral_0^1 #h(-1em) integral H_t \( p \, q \) thin dif lambda thin dif t = integral Psi \( p \, q \) thin dif lambda . $]) <eq-387>

补偿项 $- p + q$ 可积且积分为零。它使证明始终使用非负被积函数，并保证通常对数表达式的负部可积。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L283")[Paper.T79] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SpectralKernel.lean#L89")[integrate\_kernel] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SpectralKernel.lean#L68")[singular\_atom] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SpectralEntropy.lean#L36")[kernel\_tonelli]]

#pagebreak()

#head("39.4")[一般量子实验的标量谱] <sec-39-4>

#claim[#strong[定理 80　唯一谱表示。] 设 $omega \, eta$ 满足定义 10，$S subset.eq cal(M)$ 是含 $1$ 的实线性空间。存在唯一的有限正 Borel 测度 $mu$ 满足下式，其中 $s in \[ 0 \, 1 \]$，所有关于 $mu$ 的积分均在这个闭区间上取。]

#numbered("388", [$ integral s thin dif mu = integral \( 1 - s \) thin dif mu = 1 \, #h(1.4em) mu \( \[ 0 \, 1 \] \) = 2 . $]) <eq-388>

#numbered("389", [$ b_S \( t \) = integral v_t \( s \) thin dif mu \( s \) \, quad v_t \( s \) = frac(t \( 1 - t \) s \( 1 - s \), t s + \( 1 - t \) \( 1 - s \)) \, quad 0 < t < 1 . $]) <eq-389>

这两个密度构成第 39.2 节的概率对。由定理 79，

#numbered("390", [$ frac(G_S \( t \), t) = integral H_t \( s \, 1 - s \) thin dif mu \( s \) \, #h(1.4em) K_S = integral Psi \( s \, 1 - s \) thin dif mu \( s \) . $]) <eq-390>

该测度由两个二次型、单位元和决策空间共同决定。即使原代数没有迹、没有密度矩阵，也能定义这个谱。它一般不能重构两输入的全部量子关联。以下三页证明存在性，第 40 节证明唯一性。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L310")[Paper.T80] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L324")[Paper.T80\_integral] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PencilRepresentation.lean#L21")[Pencil.representation] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SparseSpectrum.lean#L40")[unique\_spectrum]]

#pagebreak()

#head("39.5")[共同零空间与两个实二次型] <sec-39-5>

先限制到含单位的任意有限维实子空间 $V subset.eq S$。在其上写下对称半正定形式

#numbered("391", [$ P \( X \, Y \) = omega \( X^(*) Y \) \, #h(1.4em) Q \( X \, Y \) = eta \( Y X^(*) \) \, #h(1.4em) N = ker P inter ker Q . $]) <eq-391>

若 $P \( X \, X \) = 0$，由 $P \( Y + r X \, Y + r X \) gt.eq 0$ 对所有实数 $r$ 成立，知 $P \( Y \, X \) = 0$。同理处理 $Q$。故 $\( P + Q \) \( X \, X \) = 0$ 恰当 $X in N$，二次型在任一陪集恒定。

取 $V = N xor U$，以 $P + Q$ 为 $U$ 上的内积。由有限维表示定理存在自伴算子 $D$ 使 $P \( X \, Y \) = chevron.l D X \, Y chevron.r$。于是 $Q$ 由 $1 - D$ 表示，故 $D$ 的本征值 $s_j$ 在 $\[ 0 \, 1 \]$ 内。

投影到 $U$ 后取正交本征基的坐标，得到满射 $r : V arrow.r bb(R)^n$，并有

#numbered("392", [$ P \( Z \, Z \) = sum_j s_j r_j \( Z \)^2 \, #h(1.4em) Q \( Z \, Z \) = sum_j \( 1 - s_j \) r_j \( Z \)^2 . $]) <eq-392>

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RemoveKernel.lean#L37")[null\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RemoveKernel.lean#L73")[finite\_diagonal] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/JointForms.lean#L55")[normalized\_model] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RemoveKernel.lean#L47")[positive\_diagonal]]

#pagebreak()

#head("39.6")[同一有限模型处理所有先验] <sec-39-6>

令 $u_j = r_j \( 1 \)$ 和 $w_j = u_j^2$。单位元的两个平方读数都为一，因此

#numbered("393", [$ sum_j w_j s_j = sum_j w_j \( 1 - s_j \) = 1 \, #h(1.4em) sum_j w_j = 2 . $]) <eq-393>

对 $x_j = r_j \( Z \)$，风险为各坐标上 $t s_j \( u_j - x_j \)^2 + \( 1 - t \) \( 1 - s_j \) x_j^2$ 的和。写 $d_j = t s_j + \( 1 - t \) \( 1 - s_j \) > 0$。逐项配方给出

#numbered("394", [$ R_t \( Z \) = sum_j w_j v_t \( s_j \) + sum_j d_j (x_j - frac(t s_j u_j, d_j))^2 . $]) <eq-394>

坐标满射保证第二项可取零，故有对所有先验同时有效的有限原子测度。

#numbered("395", [$ mu_V = sum_j w_j delta_(s_j) \, #h(1.4em) b_V \( t \) = integral v_t thin dif mu_V . $]) <eq-395>

空间扩大时，最优风险只会降低。各先验的最优决策可以不同，而用于表示最优值的原子集与权重由同一个有限维问题给出。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FinitePencil.lean#L76")[Pencil.finite\_model] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FinitePencil.lean#L67")[diagonal\_gap] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FinitePencil.lean#L48")[mass] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FieldCuts.lean#L36")[packet\_cut]]

#pagebreak()

#head("39.7")[从有限决策到共同极限] <sec-39-7>

让 $J$ 遍历 $S$ 的有限子集，按包含关系定向。取 $V_J$ 为 $J$ 与单位元的实张成。对每个固定 $t$ 和每个 $epsilon > 0$，取 $Z$ 的风险小于 $b_S \( t \) + epsilon$。只要 $J$ 包含 $Z$，就有

#numbered("396", [$ b_S \( t \) lt.eq integral v_t thin dif mu_(V_J) = b_(V_J) \( t \) < b_S \( t \) + epsilon . $]) <eq-396>

取一个包含所有尾集的超滤子 $cal(U)$。对任意连续实函数 $f$，有限模型的积分绝对值不超过 $2 parallel f parallel_oo$，在紧实区间内沿此超滤子有唯一极限。始终使用同一个 $cal(U)$，故所得泛函线性且正。由 Riesz--Markov--Kakutani 表示定理得

#numbered("397", [$ Lambda \( f \) = lim_(cal(U)) integral f thin dif mu_(V_J) = integral_(\[ 0 \, 1 \]) f thin dif mu . $]) <eq-397>

紧区间上的连续函数都有紧支集。分别代入 $s$ 与 $1 - s$ 得到两条归一化。对每个内部先验，$v_t$ 连续，且最优风险沿整个网已有极限，故上式给出 $b_S \( t \)$。这就同时得到所有先验的表示，无需事先假定谱、可分性或有限维逼近的算符范数收敛。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FieldCuts.lean#L62")[cut\_limit] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PencilMeasure.lean#L34")[limit\_functional] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PencilMeasure.lean#L57")[weak\_limit] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PencilRepresentation.lean#L21")[Pencil.representation]]

#pagebreak()

#head("40")[有聚点的先验读数决定整个谱] <sec-40>

#claim[#strong[定理 81　先验的稀疏唯一性。] 对两个满足定理 80 条件的实验，若增益在一组相异先验上一致，且该组在 $\( 0 \, 1 \)$ 内有聚点，则表示测度相同，全部增益相同。]

为避免在未知谱上对无穷级数逐项求导，使用有理函数的差商。令 $Delta = 2 s - 1$，定义分离点的坐标

#numbered("398", [$ y_t \( s \) = frac(Delta, t s + \( 1 - t \) \( 1 - s \)) = 2 Delta - frac(2 t - 1, 1 - t) H_t \( s \, 1 - s \) . $]) <eq-398>

因为 $integral Delta thin dif mu = 0$，定理 80 给出变换恒等式。将两个分式通分还得到第二个等式。

#numbered("399", [$ integral y_t thin dif mu = - frac(2 t - 1, t \( 1 - t \)) G \( t \) \, #h(1.4em) y_t - y_c = \( c - t \) y_c y_t . $]) <eq-399>

因此原测度与任意另一表示测度在被观测的先验上有相同的 $y_t$ 积分。下页从这些相等式逐次求矩。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L341")[Paper.T81] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ResolventTests.lean#L69")[Pencil.transform] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ResolventTests.lean#L28")[divided] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ResolventTests.lean#L22")[coord\_inj]]

#pagebreak()

#head("40.1")[从差商恢复全部矩] <sec-40-1>

设 $c$ 是内部聚点，从观测集取 $t_k eq.not c$ 趋于 $c$。对每个 $n gt.eq 0$，定义

#numbered("400", [$ M_n^mu \( t \) = integral y_c^n y_t thin dif mu \, #h(1.4em) M_n^mu \( t \) - M_n^mu \( c \) = \( c - t \) M_(n + 1)^mu \( t \) . $]) <eq-400>

对 $c$ 的一个紧邻域，分母至少为该邻域到端点的距离。因此 $M_n^mu$ 连续。上页给出 $n = 0$ 的样本等式。若两测度的第 $n$ 项在样本处相同，取极限即得在 $c$ 处也相同。相减后除以 $c - t_k$，得到第 $n + 1$ 项在样本处相同。

#numbered("401", [$ integral y_c^(n + 1) thin dif mu = M_n^mu \( c \) = M_n^(mu') \( c \) = integral y_c^(n + 1) thin dif mu' . $]) <eq-401>

交叉相乘可见 $y_c$ 单射。其多项式代数含常数且分离点。实 Stone--Weierstrass 定理给出一致稠密性。积分泛函连续，于是所有连续函数积分相同，有限 Borel 测度相等。再用定理 80 的风险表示得到全曲线相同。对同一风险取两个表示即证定理 80 的唯一性。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PriorMoments.lean#L14")[moment\_cont] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PriorMoments.lean#L28")[moment\_step] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PriorMoments.lean#L40")[interior\_moments] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AxisDetermination.lean#L38")[Pencil.determined]]

#pagebreak()

#head("40.2")[一个始终有限的守恒检验] <sec-40-2>

取有限正测度 $pi$，可以集中在可数个点。对任一已标定实验，定义有界读数的加权积分。这里 $pi$ 无需归一化。

#numbered("402", [$ J_pi \( A \) = integral_(\( 0 \, 1 \)) G_A \( t \) thin dif pi \( t \) = I_(t thin dif pi) \( A \) lt.eq pi \( \( 0 \, 1 \) \) . $]) <eq-402>

#claim[#strong[定理 82　单个有限积分。] 设 $A \, B$ 是定理 80 的实验且 $A prec.curly.eq B$。若存在 $c in \( 0 \, 1 \)$，使每个含 $c$ 的开邻域去掉 $c$ 后仍有正 $pi$ 测度，则下式成立。]

#numbered("403", [$ J_pi \( A \) = J_pi \( B \) arrow.l.r.double B prec.curly.eq A . $]) <eq-403>

由单向模拟，增益差非负。有限积分相等使它 $pi$ 几乎处处为零。任取充分小的去心邻域，其中都有相等点。定理 81 给出全曲线相等，定理 73 恢复反向模拟。反之直接逐点积分。

例如，取 $t_n = 1 \/ 2 + 1 \/ \( 4 n \)$，权重 $2^(- n)$，$n gt.eq 1$。即使两个相对熵都发散，这个加权平均仍能检出单向比较中的严格损失。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L359")[Paper.T82] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SparseRecovery.lean#L41")[mean\_finite] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SparseRecovery.lean#L51")[mean\_ae] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SparseRecovery.lean#L15")[accumulation\_filter]]

#pagebreak()

#head("40.3")[任何有限先验清单都有盲点] <sec-40-3>

#claim[#strong[定理 83　有限清单反例。] 对任意含 $k$ 个内点先验的集合 $L$，存在 $k + 2$ 个结果上的严格正概率对和含常数的实线性决策空间，使受限与全空间增益恰在 $L$ 上相等，其余内点均严格损失。]

取 $q$ 均匀，$p_i$ 与 $i + 1$ 成正比，编号从零开始。似然比 $a_i = p_i \/ q_i$ 两两不同。令

#numbered("404", [$ D \( X \) = product_(u in L) \( u X + 1 - u \) \, quad S = {(frac(P \( a_i \), D \( a_i \)))_i : deg P lt.eq k} . $]) <eq-404>

常数在 $S$ 中。全空间最优评分是 $z_i = t a_i \/ \( t a_i + 1 - t \)$。配方后超额风险至少是 $\( 1 - t \) q_i$ 乘每一坐标偏差的平方。有限维子空间闭，故风险下确界相等恰当 $z in S$。清单内可消去对应因子。若清单外仍有这样的 $P$，下式左端次数至多 $k + 1$，却在 $k + 2$ 个相异的 $a_i$ 处为零，故

#numbered("405", [$ P \( X \) \( t X + 1 - t \) - t X D \( X \) equiv 0 . $]) <eq-405>

令 $X = - \( 1 - t \) \/ t$，则第一项为零，且 $X D \( X \) eq.not 0$，矛盾。这个反例允许维数随清单增加。它与固定维数、固定评分机制下的有限检验相容。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L372")[Paper.T83] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RationalDecisions.lean#L44")[listed] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RationalDecisions.lean#L60")[only\_listed] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FiniteScores.lean#L71")[PriorObstruction.exact\_test]]

#pagebreak()

#head("41")[物理历史、规范和柯西数据] <sec-41>

设 $H$ 是允许的时空历史，$q : H arrow.r Q$ 表示物理等价类，$d : H arrow.r D$ 是一次完整读出的候选数据。若时空坐标含规范自由度，$d$ 也应按同一等价关系处理。定义数据完备性为

#numbered("406", [$ d \( x \) = d \( y \) arrow.l.r.double q \( x \) = q \( y \) #h(1.4em) \( x \, y in H \) . $]) <eq-406>

#claim[#strong[定理 84　关系可观测量。] 数据完备时，对任一固定的候选决策类及代价，限制为只依赖 $d$ 的决策与限制为只依赖 $q$ 的决策，给出相同的增益、所有积分总量和 $K$。反过来，若允许全部有界实评分，则对所有点态对在一个内部先验上的增益相同，已足以推出数据完备。]

证明。函数通过某映射分解到其像上，恰当它在每个纤维上恒定。两映射纤维相同，有界函数还可在像外以零延拓。对点态，数据相同则只有常数基线。数据不同时，取某个数据值的示性函数即可零风险。

#numbered("407", [$ G_(x \, y)^d \( t \) = upright(bold(1))_(d \( x \) eq.not d \( y \)) . $]) <eq-407>

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L387")[Paper.T84] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L402")[Paper.T84\_detection] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RelationalGravity.lean#L20")[descends] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RelationalGravity.lean#L37")[bounded\_factor]]

#pagebreak()

#head("41.1")[完整初值如何用于引力系统] <sec-41-1>

#sub[经典引力中的适用方式]

在真空广义相对论中可取带有指定初始嵌入的最大全局双曲发展。使用满足约束的诱导度规和外曲率，并固定法向、时间定向及所要求的边界标记。若按与嵌入相容的等距映射识别发展，经典柯西唯一性给出从相同初值到同一物理历史的方向 #basecite("17")。反向来自等距映射保持这些初值。

这一步以经典存在唯一性为外部输入。若允许不同的拓扑、边界通量或物质初值，必须重新说明数据是否足以区分物理历史。若没有指定切片，先要定义关系时钟或给出使切片可辨认的标记。

#sub[从经典历史到量子场]

定理 84 给出一个精确的经典判据。要处理量子场，还需说明给定的场方程如何使不同时带的量子可观测量相互生成。下面从局域性和源的单侧解推导时间切片性质，采用文献 #basecite("14") #basecite("15") #basecite("16") 的解代数观点。

#cap[完整性取决于所选物理系统。局部观测域、宇宙学视界以内的记录与整个柯西面的数据须分别检验。]

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L387")[Paper.T84] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RelationalGravity.lean#L37")[bounded\_factor] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RelationalGravity.lean#L71")[point\_profile] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L418")[Paper.T85] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L441")[Paper.T86]]

#pagebreak()

#head("41.2")[从源的单侧解开始] <sec-41-2>

设时空为拓扑空间 $M$，$cal(K) \( M \)$ 为其紧子集族。支集是非零集的闭包。取实向量空间值截面中的正则加法子群 $R$ 和辅助截面类 $W$，算子 $P : R arrow.r R$、$D : R arrow.r W$、$T : W arrow.r R$。$P \, D$ 局域，即输入在一点附近相同则输出在该点相同。$D$ 在正则截面上可加，$P 0 = T 0 = 0$。假设

#numbered("408", [$ D P = 0 \, #h(1.4em) L = P + T D \, #h(1.4em) cal(F) = { f in R : "supp" f in cal(K) \( M \) \, med D f = 0 } . $]) <eq-408>

时带 $O$ 配有切换函数 $chi$，在 $O$ 外每点的某邻域恒为零或一。要求 $\( 1 - chi \) u + chi v$ 对正则 $u \, v$ 仍正则。给定 $f in cal(F)$，分别对 $alpha = 1 - chi$ 和 $alpha = chi$ 要求存在 $u in R$ 与集合 $K$ 满足

#numbered("409", [$ L u = f \, #h(1.4em) "supp" u subset.eq K \, #h(1.4em) K inter "supp" alpha in cal(K) \( M \) . $]) <eq-409>

在各自的 $K$ 内还需辅助齐次方程的唯一性。下面只用这些条件。

#numbered("410", [$ w in W \, quad "supp" w subset.eq K \, quad D T w = 0 quad arrow.r.double quad w = 0 . $]) <eq-410>

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GreenCut.lean#L139")[green\_representative] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GreenCut.lean#L116")[subsidiary] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GreenCut.lean#L19")[local\_support] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GreenCut.lean#L113")[constraint\_zero]]

#pagebreak()

#head("41.3")[将任意物理源移入时带] <sec-41-3>

#sub[约束先于截断]

对每个单侧解应用 $D$。由局域性和 $D 0 = 0$，$D u$ 的支集含于 $K$。再由上一页的条件有

#numbered("411", [$ 0 = D f = D \( P u \) + D \( T D u \) = D T \( D u \) \, quad D u = 0 \, quad P u = f . $]) <eq-411>

分别以 $u \, v$ 表示对应 $1 - chi \, chi$ 的解。用同一个物理源构造

#numbered("412", [$ g = \( 1 - chi \) u + chi v \, #h(1.4em) f_O = f - P g . $]) <eq-412>

两乘积的支集是相应紧交集中的闭集，所以 $g$ 紧支。$P$ 局域且保持零，故 $P g$ 紧支。由 $D P = 0$，$D f_O = 0$。在时带外各点附近，$g$ 与某一单侧解相同，局域性保证 $P g = f$ 在该邻域成立。故

#numbered("413", [$ f_O in cal(F) \, #h(1.4em) "supp" f_O subset.eq O \, #h(1.4em) f - f_O = P g . $]) <eq-413>

若生成元按场方程满足 $Phi \( f - P g \) = Phi \( f \)$，则每个全局生成元都有一个时带内代表。这一步由源的运动方程推出，未预设两个时带代数相同。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GreenCut.lean#L116")[subsidiary] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GreenCut.lean#L47")[cut\_compact] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GreenCut.lean#L130")[stays\_physical] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GreenCut.lean#L139")[green\_representative]]

#pagebreak()

#head("41.4")[物质场的时间切片定理] <sec-41-4>

固定实星代数 $cal(B)$ 与生成元 $Phi$。对所有物理源 $f$ 和紧支正则 $g$，要求 $Phi \( f - P g \) = Phi \( f \)$。允许切片共有的附加观测集 $C$。记 $"alg"^(*)$ 为含幺实星代数生成运算。

#numbered("414", [$ cal(B)_O = "alg"^(*) \( C union { Phi \( f \) : f in cal(F) \, med "supp" f subset.eq O } \) = cal(B)_M . $]) <eq-414>

#claim[#strong[定理 85　物质场。] 令 $D = T = 0$。假设 $P$ 保持正则性、局域且保持零，切换拼接保持正则。对每个紧支正则源及两侧截断，给定 $P u = f$ 的正则解，满足第 41.2 节的紧交条件。则上式成立。若 $cal(B)_M$ 在使两代价连续的拓扑下稠密于 $cal(B)$，则时带与全代数给出相同增益、所有积分总量及 $K$。]

证明。取辅助类 ${ 0 }$ 且 $K = "supp" u$。第 41.3 节给出带内代表，反向包含显然。再用第 37.4 节的稠密性论证。若只比较两个这样的时带，则由代数相等直接得结论，不需拓扑。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L418")[Paper.T85] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FieldNet.lean#L24")[time\_slice] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FieldNet.lean#L41")[equality\_algebra] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FieldConservation.lean#L19")[field\_costs]]

#pagebreak()

#head("41.5")[平直时空上的线性化引力] <sec-41-5>

在四维平直背景取 $gamma = "diag" \( - 1 \, 1 \, 1 \, 1 \)$。用迹反转后的对称张量 $h$ 描述微扰。以下算子计算只需四个可交换的实线性偏导数。指标用 $gamma$ 升降，$square.stroked = partial^mu partial_mu$。

#numbered("415", [$ \( D h \)_nu = partial^mu h_(mu nu) \, quad \( T w \)_(mu nu) = partial_mu w_nu + partial_nu w_mu - gamma_(mu nu) partial^alpha w_alpha . $]) <eq-415>

#numbered("416", [$ P h = square.stroked h - T D h \, #h(1.4em) D T w = square.stroked w \, #h(1.4em) P + T D = square.stroked . $]) <eq-416>

第二个等式中，$partial^mu partial_nu w_mu$ 与 $partial_nu partial^alpha w_alpha$ 抵消。逐项交换导数还得 $D square.stroked = square.stroked D$ 与 $square.stroked T = T square.stroked$，所以

#numbered("417", [$ D P = D square.stroked - D T D = 0 \, #h(1.4em) P T = square.stroked T - T D T = 0 . $]) <eq-417>

这些是平直背景的微分恒等式。弯曲背景上的协变导数一般不交换，若直接替换将漏掉曲率项。下一节的膨胀模型从独立的张量模作用量出发。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FlatEinstein.lean#L67")[subsidiary\_wave] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FlatEinstein.lean#L100")[linear\_bianchi] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FlatEinstein.lean#L108")[fixed\_wave] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FlatEinstein.lean#L118")[pure\_gauge]]

#pagebreak()

#head("41.6")[带约束的引力量子场] <sec-41-6>

#claim[#strong[定理 86　线性化引力的时带守恒。] 将第 41.5 节算子实现为正则场上的局域运算。假设下述两侧波动数据、正则拼接、第 41.4 节的场方程关系、稠密生成与两代价连续性。则 $P T = 0$，每个满足条件的时带都恢复全代数的两输入增益、所有积分总量及 $K$。]

具体要求张量和向量的加法表示与 $P \, D \, T$ 相容，向量表示单射。正则场为对称张量的像。对每个紧支正则 $f$ 和两种截断 $alpha$，存在对称 $h$ 与 $K$ 使

#numbered("418", [$ square.stroked h = f \, quad "supp" h subset.eq K \, quad K inter "supp" alpha in cal(K) \( M \) . $]) <eq-418>

并要求支集含于同一 $K$ 的齐次向量波只有零解。由 $D T = square.stroked$ 和向量表示单射，这正给出辅助唯一性。再用 $P + T D = square.stroked$ 和 $D P = 0$，第 41.2--41.4 节的构造逐步适用，定理得证。

格林算子的存在与支集唯一性可在适当的全局双曲问题中另行验证 #basecite("15") #basecite("16")。第 45.3--45.6 节将从分部积分导出生成元的场方程关系。此处未从流形几何构造这些算子，也未量子化完整非线性度规。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L441")[Paper.T86] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GravitySystem.lean#L119")[gravity\_band] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GravitySystem.lean#L107")[from\_waves] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GreenCut.lean#L139")[green\_representative]]

#pagebreak()

#head("42")[膨胀时空中的无限模系统] <sec-42>

在空间平直的 Friedmann--Lemaître--Robertson--Walker 背景，以 $tau$ 表示共形时间，$a \( tau \)$ 为尺度因子。选紧区间 $J = \[ l \, h \]$，要求 $a$ 连续且严格为正。先研究一个已经约化的实模作用量。对指标 $i$ 给定常数 $lambda_i$ 和连续实势 $V_i$。

#numbered("419", [$ L_i = a^2 / 2 \( \( q'_i \)^2 - \( lambda_i + V_i \) q_i^2 \) \, #h(1.4em) p_i = a^2 q'_i . $]) <eq-419>

令 $r = a^(- 2)$，$k_i = a^2 \( lambda_i + V_i \)$。Legendre 变换及其偏导数给出

#numbered("420", [$ cal(H)_i = 1 / 2 \( r p_i^2 + k_i q_i^2 \) \, #h(1.4em) q'_i = r p_i \, quad p'_i = - k_i q_i . $]) <eq-420>

若 $a$ 可微，消去 $p_i$ 还得

#numbered("421", [$ q''_i + 2 \( a' \/ a \) q'_i + \( lambda_i + V_i \) q_i = 0 . $]) <eq-421>

例如，最小耦合自由标量模可用 $V_i = m^2 a^2$。无源横向无迹引力波取 $V_i = 0$。从 Einstein 作用量作二阶展开、选取张量扇区和谐波分解是模型输入 #basecite("18")。Lean 从上面的约化拉格朗日量起核对。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FLRWModes.lean#L23")[legendre] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/HamiltonMode.lean#L27")[hamilton\_eq] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FLRWModes.lean#L41")[friction] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L463")[Paper.T87]]

#pagebreak()

#head("42.1")[从局部存在到整个时间区间] <sec-42-1>

先在实 Banach 空间上考虑 $z' = A \( tau \) z$。假定有界线性算子 $A$ 按算子范数在 $J$ 上连续。由紧性取 $K > 0$ 使全区间 $parallel A \( tau \) parallel lt.eq K$。任取子区间左端数据 $x$，令

#numbered("422", [$ R = parallel x parallel + 1 \, #h(1.4em) L = 2 K R \, #h(1.4em) delta = \( 2 K \)^(- 1) . $]) <eq-422>

在以 $x$ 为中心半径 $R$ 的闭球内，$parallel z parallel lt.eq 2 R$，故场的范数至多 $L$，Lipschitz 常数至多 $K$。长度不超过 $delta$ 时 $L delta = R$，Picard--Lindelöf 定理给出解。

#sub[拼接处也满足微分方程]

将前一段的右端值作为后一段的初值。两段在拼接点的一侧导数都是 $A \( tau \) z \( tau \)$，合并后的函数在并区间上满足同一方程。用有限个子区间覆盖 $J$ 就得到整个区间上的解。端点导数均取区间内导数。

对每个模取 $A_i \( q \, p \) = \( r p \, - k_i q \)$。每个模有自己的 $K_i$ 和分割。后文只用各模在整个区间上都有解，不需要 $sup_i K_i < oo$。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LinearSlab.lean#L13")[linear\_steps] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PatchFlow.lean#L15")[Slab.glue] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PatchFlow.lean#L65")[across] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/HamiltonMode.lean#L44")[cauchy]]

#pagebreak()

#head("42.2")[辛形式给出显式逆映射] <sec-42-2>

对同一模的两个解 $u \, v$，记 $\[ u \, v \] = u_q v_p - u_p v_q$。用正则方程逐项求导，

#numbered("423", [$ \[ u \, v \]' = r u_p v_p - k_i u_q v_q + k_i u_q v_q - r u_p v_p = 0 . $]) <eq-423>

令 $u \( l \) = \( 1 \, 0 \)$、$v \( l \) = \( 0 \, 1 \)$。于是 $\[ u \, v \] = 1$ 处处成立。定义两个线性变换

#numbered("424", [$ F_tau \( x \) = x_q u \( tau \) + x_p v \( tau \) \, #h(1.4em) B_tau \( y \) = \( \[ y \, v \( tau \) \] \, \[ u \( tau \) \, y \] \) . $]) <eq-424>

展开行列式得到以下三个恒等式。任意同一模解 $z$ 的两个括号分别为常数，故 $B_tau z \( tau \) = z \( l \)$，再作用 $F_tau$ 即得到唯一性。

#numbered("425", [$ B_tau F_tau = F_tau B_tau = 1 \, #h(1.4em) \[ F_tau x \, F_tau y \] = \[ x \, y \] . $]) <eq-425>

任取 $sigma in J$ 和数据 $x$，所求全区间解就是 $tau mapsto F_tau B_sigma x$。显式逆映射来自微分方程的结构。辛变换的存在本身没有给出无限维量子表示中的幺正实现。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/HamiltonMode.lean#L59")[wronskian] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/CanonicalFlow.lean#L52")[area] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/CanonicalFlow.lean#L61")[reconstruction] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/CanonicalFlow.lean#L79")[Slab.determined]]

#pagebreak()

#head("42.3")[没有共同紫外截断的柯西问题] <sec-42-3>

令 $I$ 是任意指标集。相空间取正则平面的代数直和。每个标签有有限支集，但整个实验可使用任意多个不同模式，允许频率无界。

#numbered("426", [$ cal(P) = xor.big_(i in I) bb(R)^2 \, #h(1.4em) Omega \( x \, y \) = sum_(i in I) \[ x_i \, y_i \] . $]) <eq-426>

该形式双线性且交错。若某坐标非零，取仅在该坐标非零的共轭向量便得到非零配对，故非退化。逐模直和得 $upright(bold(F))_tau \, upright(bold(B))_tau$，零数据保持零，从而有限支集条件保持。

#numbered("427", [$ upright(bold(B))_tau = upright(bold(F))_tau^(- 1) \, #h(1.4em) Omega \( upright(bold(F))_tau x \, upright(bold(F))_tau y \) = Omega \( x \, y \) . $]) <eq-427>

#claim[#strong[定理 87　全区间柯西问题。] 在第 42 节的连续性和正性条件下，任取 $sigma in J$ 和 $x in cal(P)$，存在唯一的逐模解在 $sigma$ 取值 $x$。唯一性在 $J$ 上理解。]

取 $z \( tau \) = upright(bold(F))_tau upright(bold(B))_sigma x$。第 42.2 节证明它在每一坐标上满足方程和指定数据。另一解与之逐坐标一致，故作为有限支集函数相同。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L463")[Paper.T87] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ModeSpace.lean#L62")[nondegenerate] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SlabDynamics.lean#L31")[canonical] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SlabDynamics.lean#L35")[canonical\_back] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SlabDynamics.lean#L56")[cauchy\_data]]

#pagebreak()

#head("42.4")[宇宙称序守恒的场论形式] <sec-42-4>

令 $W_tau \( x \)$ 为同一解代数内带切片标签的生成元。识别沿同一经典解运输的标签，要求对每条解 $z$ 成立

#numbered("428", [$ W_tau \( z \( tau \) \) = W_l \( z \( l \) \) \, #h(1.4em) cal(B)_tau = "alg"^(*) \( C union W_tau \( cal(P) \) \) . $]) <eq-428>

#claim[#strong[定理 88　完整模系统的守恒。] 在定理 87 的条件和上述解关系下，对解代数上任意固定输入对，所有切片给出相同的增益、任意先验总量、$K$ 及定理 80 的唯一谱测度。]

证明。给定时刻 $tau$ 的任意标签 $x$，定理 87 构造经过它的解。故其生成元也在左端值域内。从左端取任意初值又给反向包含。因此

#numbered("429", [$ W_tau \( cal(P) \) = W_l \( cal(P) \) \, #h(1.4em) cal(B)_tau = cal(B)_l \, #h(1.4em) mu_tau = mu_l . $]) <eq-429>

等式把原本不同的优化问题归约到同一决策集合。它不要求 $W_tau \( x \) = W_l \( x \)$ 对固定 $x$ 成立，也未假设两态由某个全局幺正群作用。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L478")[Paper.T88] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SlabDynamics.lean#L76")[slice\_range] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/CosmicField.lean#L21")[equal\_sector] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SlabDynamics.lean#L70")[local\_relation]]

#pagebreak()

#head("42.5")[何时能称为整体守恒] <sec-42-5>

#claim[#strong[定理 89　扩充到指定的全代数。] 沿用定理 88。若初始切片生成的实星代数在指定的环境代数中稠密，且该拓扑使两个代价连续，则对每个切片，其增益、所有积分总量和 $K$ 都与环境代数一致。]

证明。定理 88 的值域论证使各切片生成同一代数。由连续性，每个全代数决策都能在两个代价上同时逼近。结合包含关系，得到双向模拟和所述等式。

#sub[动力学与计量选择各自承担什么]

运动方程给出切片数据的双向确定性。量子化规则把同一解的不同标记识别起来。输入由同一对解上的制备给出。三个步骤缺一时，上述证明不能闭合。若每个时刻都重新选择瞬时真空作参照，它可能不再来自同一个 $eta$。

下一节从零构造一个实现，证明该机制可与固定表示中没有幺正实现同时成立。第 44 节还将给出不需要算符范数稠密的推广。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L499")[Paper.T89] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/CosmicField.lean#L44")[cosmic\_complete] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L243")[Paper.T78] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperClosure.lean#L11")[Paper.T95]]

#pagebreak()

#head("43")[一个膨胀宇宙中的量子场实例] <sec-43>

取任意模集 $I$ 和正宽度 $d_i$。先在初始切片建立高斯表示。下文 $upright(i)$ 表示虚数单位，复内积对右变量线性。对 $x = \( q_i \, p_i \)_i in cal(P)$，定义

#numbered("430", [$ z_i \( x \) = d_i q_i + upright(i) thin p_i \/ \( 2 d_i \) \, #h(1.4em) N \( x \) = sum_i \| z_i \( x \) \|^2 . $]) <eq-430>

由于标签支集有限，以下求和有限。分别计算实部和虚部得

#numbered("431", [$ g \( x \, y \) = sum_i overline(z_i \( x \)) z_i \( y \) = frac(N \( x \) + N \( y \) - N \( y - x \), 2) + upright(i) / 2 Omega \( x \, y \) . $]) <eq-431>

写 $A \( x \) = e^(- N \( x \) \/ 2)$。定义相干向量候选内积

#numbered("432", [$ cal(K) \( x \, y \) = A \( y - x \) e^(upright(i) Omega \( x \, y \) \/ 2) = overline(A \( x \)) A \( y \) e^(g \( x \, y \)) . $]) <eq-432>

这里 $N$ 是所选表示的二次型。辛演化保持 $Omega$，却未必保持 $N$。这个区别使我们可以分别检验代数守恒和表示中的幺正实现。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L518")[Paper.T90] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L532")[Paper.T91] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L571")[Paper.T92\_field] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L604")[Paper.T94] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperClosure.lean#L26")[Paper.T96]]

#pagebreak()

#head("43.1")[高斯核的正性] <sec-43-1>

对任意有限组标签 $S$ 和复系数 $c_x$，取共同有限支集 $M$ 为各标签支集之并。考察逐项幂对应的二次型

#numbered("433", [$ Q_n \( c \) = sum_(x \, y in S) overline(c_x) c_y thin g \( x \, y \)^n \, #h(1.4em) Q_0 \( c \) = lr(|sum_x c_x|)^2 . $]) <eq-433>

用一个额外的 $g$ 因子展开，交换有限求和，得到递推

#numbered("434", [$ Q_(n + 1) \( c \) = sum_(i in M) Q_n \( \( c_x z_i \( x \) \)_(x in S) \) . $]) <eq-434>

复指数级数在每个条目收敛，故可与有限二次型求和交换。各系数 $1 \/ n !$ 非负，取极限保持实部非负。核共轭对称保证二次型为实数。将系数乘上 $A \( x \)$ 后便有

#numbered("435", [$ sum_(x \, y in S) overline(c_x) c_y cal(K) \( x \, y \) = sum_(n = 0)^oo frac(Q_n \( c A \), n !) gt.eq 0 . $]) <eq-435>

接下来在有限形式和上使用此核。零范数向量在分离完备化时自动识别，因而无需假设 Gram 矩阵严格正定。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GramPositive.lean#L19")[gram\_power] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GramPositive.lean#L44")[exp\_gram] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GaussianKernel.lean#L68")[Coherent.positive] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GaussianKernel.lean#L58")[Coherent.factor]]

#pagebreak()

#head("43.2")[完成希尔伯特空间与 Weyl 关系] <sec-43-2>

#claim[#strong[定理 90　高斯实现。] 对任意正宽度族，存在复希尔伯特空间 $cal(H)$、全族单位向量 $e_x$ 和 Weyl 算符 $W \( u \)$，其内积为 $cal(K)$，其作用如下。这里全族表示线性张成稠密。]

#numbered("436", [$ W \( u \) e_x = e^(- upright(i) Omega \( u \, x \) \/ 2) thin e_(u + x) . $]) <eq-436>

在有限形式和 $sum_x c_x e_x$ 上按核定义半内积。相位抵消给出

#numbered("437", [$ chevron.l W \( u \) e_x \, W \( u \) e_y chevron.r = cal(K) \( x \, y \) . $]) <eq-437>

这些线性映射因而保持零空间并连续延拓到分离完备化。对每个 $e_x$ 应用两次作用公式，利用 $Omega$ 的双线性再由稠密性，得到

#numbered("438", [$ W \( 0 \) = 1 \, quad W \( u \) W \( v \) = e^(- upright(i) Omega \( u \, v \) \/ 2) W \( u + v \) \, quad W \( u \)^(*) = W \( - u \) . $]) <eq-438>

取 $x = 0$ 可见 $e_0$ 循环，真空期望为 $chevron.l e_0 \, W \( u \) e_0 chevron.r = A \( u \)$。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L518")[Paper.T90] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/KetSpace.lean#L45")[ket\_pair] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/KetSpace.lean#L63")[isometry] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/WeylRelations.lean#L39")[canonical\_relations]]

#pagebreak()

#head("43.3")[正则性与无限维数] <sec-43-3>

固定 $x \, y$。因 $N \( r x \) = r^2 N \( x \)$，由核公式，$chevron.l e_(r x + y) \, e_(s x + y) chevron.r$ 随 $s arrow.r r$ 趋于一。两个单位向量的距离平方为二减去内积实部的两倍，故相干向量沿直线连续。乘上相位后，$W \( r x \) v$ 对每个有限相干向量和 $v$ 连续。

#numbered("439", [$ parallel W \( r x \) v - W \( r x \) v_n parallel = parallel v - v_n parallel . $]) <eq-439>

这给出 Weyl 正则性，即 $r mapsto W \( r x \)$ 强连续。另取仅在第 $j$ 个模的动量上非零的标签 $k_j \( b \)$。令

#numbered("440", [$ k_j \( b \)_j = \( 0 \, 2 d_j b \) \, quad g_b = e^(- b^2 \/ 2) \, quad f_j = e_(k_j \( 1 \)) - g_1 e_0 . $]) <eq-440>

不同指标的标签没有共同支集，辛配对为零，重叠分解为两个振幅的乘积。因此

#numbered("441", [$ chevron.l f_j \, f_k chevron.r = 0 quad \( j eq.not k \) \, #h(1.4em) f_j eq.not 0 . $]) <eq-441>

计算对角项得 $parallel f_j parallel^2 = 1 - e^(- 1) > 0$。当 $I$ 无限时，存在无限多个两两正交的非零向量。故所构造的空间必为无限维。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RegularWeyl.lean#L29")[ket\_line] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RegularWeyl.lean#L46")[Weyl\_on\_span] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RegularWeyl.lean#L58")[strong] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/InfiniteField.lean#L34")[Coherent.independent] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/InfiniteField.lean#L46")[unbounded\_dimension]]

#pagebreak()

#head("43.4")[无需引用可实现性判据的反证] <sec-43-4>

对有限个相干向量的线性组合 $v \, w$，除有限多个指标外，$k_j \( b \)$ 与所有相关标签支集不交。由核分解及 Weyl 作用，

#numbered("442", [$ chevron.l v \, W \( k_j \( b \) \) w chevron.r = g_b chevron.l v \, w chevron.r #h(1.4em) \( j in.not F_(v \, w) \, med \| F_(v \, w) \| < oo \) . $]) <eq-442>

仅需如下推论。若某个 $v in cal(H)$ 满足 $chevron.l v \, W \( k_j \( b \) \) v chevron.r = z$ 对无穷多个 $j$ 成立，则 $z = g_b parallel v parallel^2$。事实上对任意有限和 $w$，取一个避开其例外集的上述 $j$。酉性和 Cauchy--Schwarz 给出

#numbered("443", [$ lr(|z - g_b parallel w parallel^2|) lt.eq parallel v - w parallel \( parallel v parallel + parallel w parallel \) . $]) <eq-443>

#claim[#strong[定理 91　等距实现的障碍。] 设 $b > 1$。不存在复线性等距映射 $U$，使下式对无穷多个 $j$ 成立。]

#numbered("444", [$ W \( k_j \( b \) \) U e_0 = U W \( k_j \( 1 \) \) e_0 . $]) <eq-444>

若存在，令 $v = U e_0$。上面的推论给出 $g_1 = g_b$，与 $b > 1$ 矛盾。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L532")[Paper.T91] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FiniteExcitation.lean#L53")[finite\_coeff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/NoImplementer.lean#L23")[tail\_frequent] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/NoImplementer.lean#L55")[no\_spatial\_unitary]]

#pagebreak()

#head("43.5")[辐射背景与整数频率的解] <sec-43-5>

#claim[#strong[定理 92　膨胀与不可实现性。] 取 $J = \[ 0 \, 2 pi \]$、$a \( tau \) = 1 + tau$、$kappa > 0$，宇宙学常数为零。下述背景满足平直辐射宇宙的约化方程。对 $V_i = 0$ 的无限模系统，若无穷多个 $lambda_i$ 为正整数的平方，则下页定义的原始切片标签在定理 90 的高斯表示中无共同幺正实现，但定理 88 的守恒仍成立。]

#numbered("445", [$ rho = frac(3, kappa a^4) \, #h(1.4em) P = rho / 3 \, #h(1.4em) cal(H) = a' / a . $]) <eq-445>

#numbered("446", [$ 3 cal(H)^2 = kappa a^2 rho \, quad 2 a'' \/ a - cal(H)^2 = - kappa a^2 P \, quad rho' = - 3 cal(H) \( rho + P \) . $]) <eq-446>

若 $lambda_i = n^2$ 且 $n$ 为正整数，从 $\( q \, p \) = \( 0 \, m \)$ 出发的精确解为

#numbered("447", [$ q = frac(m sin \( n tau \), n a) \, #h(1.4em) p = m (a cos \( n tau \) - frac(sin \( n tau \), n)) . $]) <eq-447>

直接求导得 $a^2 q' = p$ 及 $p' = - a^2 n^2 q$。在终点，正弦为零，余弦为一。由唯一性，$upright(bold(F))_(2 pi)$ 在这些模上将 $\( 0 \, m \)$ 送到 $\( 0 \, b m \)$，其中 $b = 1 + 2 pi > 1$。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L543")[Paper.T92] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L559")[Paper.T92\_response] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Radiation.lean#L37")[pulse\_mode] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Radiation.lean#L46")[endpoint]]

#pagebreak()

#head("43.6")[不改变标签时的幺正实现] <sec-43-6>

取定理 90 的表示并定义

#numbered("448", [$ W_tau \( x \) = W \( upright(bold(B))_tau x \) \, #h(1.4em) W_tau \( upright(bold(F))_tau x \) = W \( x \) = W_0 \( x \) . $]) <eq-448>

由重构，沿任何解 $z$ 的 $W_tau \( z \( tau \) \)$ 恒定。逆变换保持辛形式，所以切片算符满足同样的 Weyl 关系。定理 88 给出任意共同输入对的守恒。另一方面，若存在一个幺正算符 $U$ 满足

#numbered("449", [$ W_(2 pi) \( x \) U = U W_0 \( x \) #h(1.4em) \( x in cal(P) \) . $]) <eq-449>

用 $x = upright(bold(F))_(2 pi) y$ 代入并移项，得到

#numbered("450", [$ W \( upright(bold(F))_(2 pi) y \) U^(- 1) = U^(- 1) W \( y \) . $]) <eq-450>

在真空向量上应用定理 91，矛盾。这里固定了高斯表示和未重新缩放的正则变量。若变更场变量、复结构或表示，必须重新提出可实现性问题。

#cap[上述论证只排除给定标签变换的空间实现。它没有证明一切量子引力理论都存在幺正性破坏。]

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L571")[Paper.T92\_field] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ExpandingWeyl.lean#L44")[label\_CCR] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ExpandingWeyl.lean#L35")[label\_law] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ExpandingWeyl.lean#L54")[Radiation.impossible] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ExpandingWeyl.lean#L17")[dilation]]

#pagebreak()

#head("43.7")[选择正而有限的参照实验] <sec-43-7>

#claim[#strong[定理 93　半比特上界。] 在含单位的实线性决策空间内，若某个 $Y$ 使 $omega \( Y \) eq.not sigma \( Y \)$，取 $eta = \( 3 omega + sigma \) \/ 4$。则每个内点先验增益为正，并有以下统一界。]

#numbered("451", [$ 0 < G_(omega \, eta) \( t \) lt.eq frac(t, 2 \( 1 + t \)) \, #h(1.4em) 0 < K_(omega \, eta) lt.eq frac(ln 2, 2) . $]) <eq-451>

若增益为零，常数 $Z = t 1$ 已最优。沿 $Y$ 的余项为 $t \( 1 - t \) \( omega \( Y \) - eta \( Y \) \) eq.not 0$，与第 37.5 节的直线检验矛盾。连续正增益积分严格为正。

先取 $beta = \( omega + sigma \) \/ 2$。由 $omega \( X \)^2 lt.eq omega \( X^(*) X \)$，令 $u = omega \( Z \)$，则

#numbered("452", [$ R_t^(omega \, beta) \( Z \) gt.eq t \( 1 - u \)^2 + \( 1 - t \) u^2 \/ 2 gt.eq frac(t \( 1 - t \), 1 + t) . $]) <eq-452>

所以 $G_(omega \, beta) lt.eq t \/ \( 1 + t \)$。再将参照与 $omega$ 各半混合，同态对 $\( omega \, omega \)$ 的风险至少为 $t \( 1 - t \)$。混合后风险下确界至少是两个下确界的平均值，故增益至多减为一半。积分得所述上界。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L592")[Paper.T93] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FiniteSignal.lean#L35")[finite\_signal] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MixedReference.lean#L21")[prior\_positive] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/HalfBit.lean#L40")[dilute\_total]]

#pagebreak()

#head("43.8")[每个非零波矢恰有两个张量偏振] <sec-43-8>

空间取各方向周期为 $2 pi$ 的平直三环面。波矢 $k in bb(Z)^3 \\ { 0 }$，$lambda_k = \| k \|^2$。每对 ${ k \, - k }$ 用一个标签表示余弦、另一个表示正弦。齐次张量模未纳入。

在实对称三阶矩阵上考虑线性映射 $cal(L)_k$。横向无迹条件就是落在其核内。

#numbered("453", [$ cal(L)_k \( H \) = \( H k \, "tr" H \) in bb(R)^3 times bb(R) . $]) <eq-453>

给定目标 $\( x \, s \)$，令 $N = k^top k > 0$ 和 $D = x^top k$。如下矩阵对称，且为一个原像。

#numbered("454", [$ H = frac(x k^top + k x^top, N) - frac(D k k^top, N^2) + frac(s - D \/ N, 2) (1 - frac(k k^top, N)) . $]) <eq-454>

前两项乘 $k$ 得 $x$，迹为 $D \/ N$。因此秩为四，核维数为 $6 - 4 = 2$。这给出两个独立的实偏振坐标。将已约化张量作用量的常数归入模归一化后，使用第 42 节 $V_i = 0$ 的方程。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L626")[Paper.T94\_tensor] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TensorTrace.lean#L32")[onto] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TensorTorus.lean#L17")[positive\_freq] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TensorTorus.lean#L39")[band]]

#pagebreak()

#head("43.9")[同一模型中的四个结论] <sec-43-9>

标签为非零格点与两种偏振的直积。固定 $d_i = sqrt(sqrt(lambda_i) \/ 2)$。取 $j$ 为波矢 $\( 1 \, 0 \, 0 \)$ 的第一偏振，以真空向量 $e_0$ 和位移向量 $e_v$ 给出 $omega \, sigma$。取参照 $eta = \( 3 omega + sigma \) \/ 4$。

#numbered("455", [$ v_j = \( pi \/ \( 2 d_j \) \, 0 \) \, quad v_i = 0 med \( i eq.not j \) \, quad Omega \( v \, k_j \( 1 \) \) = pi . $]) <eq-455>

#numbered("456", [$ Y = W \( k_j \( 1 \) \) \, #h(1.4em) omega \( Y \) = e^(- 1 \/ 2) \, #h(1.4em) sigma \( Y \) = - e^(- 1 \/ 2) . $]) <eq-456>

#claim[#strong[定理 94　辐射环面模型。] 对任意 $kappa > 0$，第 43.5 节背景方程成立，每个非零波矢有两个张量偏振，存在一个无限维正则 Weyl 表示，其中原始标签的端点变换无幺正实现，同时上述态对在全部切片满足定理 88 的守恒和定理 93 的正有限界。]

证明。取 $\( n \, 0 \, 0 \)$，$n = 1 \, 2 \, dots.h$，即有无穷多个共振模。由定理 87、90 构造解和表示。第 43.3 节给出正则性和无限维数，定理 92 排除实现。上式给出定理 93 所需的区分决策。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L604")[Paper.T94] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PhysicalSector.lean#L17")[regular\_infinite] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TensorTorus.lean#L75")[Torus.witness] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GaussianSignal.lean#L45")[signal] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GaussianSignal.lean#L26")[opposite\_value]]

#pagebreak()

#head("44")[从场生成元到冯诺依曼代数] <sec-44>

场测量往往由生成代数的闭包描述。读数是对全部允许决策取下确界，因而扩充代数原则上能提高增益。我们证明对一类明确给定的态，取双交换子保持全部读数。

设 $H$ 为任意复 Hilbert 空间，$S subset B \( H \)$ 为含幺复星子代数。以撇号表示所有有界算符中的交换子代数。令 $M = S''$。取 $B \( H \)$ 上定义 10 的两个输入，由平方可和向量族 $x = \( x_i \)_(i in I)$ 和 $y = \( y_j \)_(j in J)$ 在下列意义下实现。

#numbered("457", [$ omega \( L^(*) L \) = sum_i parallel L x_i parallel^2 \, #h(1.4em) eta \( L^(*) L \) = sum_j parallel L y_j parallel^2 #h(1.4em) \( L in B \( H \) \) . $]) <eq-457>

#claim[#strong[定理 95　闭包不改变称序。] $M$ 是包含 $S$ 的最小冯诺依曼代数。给定 $M$ 中的决策和任意正容差，都能用一个 $S$ 中的决策将两项误差同时逼近到该容差内。于是]

#numbered("458", [$ G_S \( s \) = G_M \( s \) med \( 0 < s < 1 \) \, quad I_nu \( S \) = I_nu \( M \) med \( forall nu \) \, quad K_S = K_M . $]) <eq-458>

证明。交换子反转包含且 $S subset.eq S''$，故 $S''' = S'$。于是 $M = M''$，且对任意 $N = N''$ 包含 $S$ 有 $M subset.eq N$。以下证明误差逼近。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperClosure.lean#L11")[Paper.T95] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/NormalCosts.lean#L31")[sub\_generated] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ClosedField.lean#L12")[smallest] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/NormalCosts.lean#L19")[generated\_eq] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/NormalVectors.lean#L21")[implements\_iff]]

#pagebreak()

#head("44.1")[同时作用在平方可和向量族上] <sec-44-1>

在 $H_I = ell^2 \( I \, H \)$ 上令 $L^(\( I \))$ 逐坐标作用。它有界，且取伴随与提升交换。用 $iota_j$ 表示第 $j$ 个坐标的嵌入，$pi_i$ 表示第 $i$ 个投影。

#numbered("459", [$ parallel L^(\( I \)) x parallel^2 lt.eq parallel L parallel^2 parallel x parallel^2 \, #h(1.4em) P_(i j) = pi_i P iota_j quad \( P in B \( H_I \) \) . $]) <eq-459>

#numbered("460", [$ P L^(\( I \)) = L^(\( I \)) P arrow.l.r.double forall i \, j \, quad P_(i j) L = L P_(i j) . $]) <eq-460>

因此若 $P$ 与每个 $L in S$ 的提升交换，所有 $P_(i j)$ 都在 $S'$ 中。给定 $T in S''$，它与各个 $P_(i j)$ 交换。反向应用上式，$P$ 与 $T^(\( I \))$ 交换。

取 $P$ 为下式闭线性空间的正交投影。它的像在所有 $L^(\( I \))$ 及其伴随下不变，因为 $S$ 对乘法和伴随封闭。因此正交补也不变，$P$ 满足上述条件。

#numbered("461", [$ K_x = overline({ L^(\( I \)) x : L in S }) \, #h(1.4em) T^(\( I \)) x = T^(\( I \)) P x = P T^(\( I \)) x in K_x . $]) <eq-461>

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/OperatorMatrices.lean#L59")[amplify\_commutation] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/JointOrbit.lean#L55")[joint\_approximation] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/JointOrbit.lean#L41")[Amplify.commutes] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Amplification.lean#L56")[lift\_at]]

#pagebreak()

#head("44.2")[同一个决策及其伴随] <sec-44-2>

误报用 $L L^(*)$，故还需逼近 $L^(*)$。分别为两个方向选择不同的逼近算符并不足够。把 $H_I$ 看作实 Hilbert 空间，令 $b_i$ 取零或一，定义一个实线性检验。

#numbered("462", [$ F_x \( L \)_i = cases(delim: "{", L x_i & b_i = 1 \,, L^(*) x_i & b_i = 0 .) $]) <eq-462>

令 $z$ 正交于 $F_x \( S \)$。当 $b_i = 1$ 时取 $\( u_i \, v_i \) = \( x_i \, z_i \)$，否则取 $\( z_i \, x_i \)$。由于实部在共轭下不变，逐坐标求和得

#numbered("463", [$ chevron.l F_x \( L \) \, z chevron.r_(bb(R)) = chevron.l L^(\( I \)) u \, v chevron.r_(bb(R)) . $]) <eq-463>

对 $L in S$ 右侧为零。第 44.1 节应用于 $u$，由内积连续性知右侧在 $T in S''$ 也为零。因此 $F_x \( T \)$ 落在 $F_x \( S \)$ 的二重实正交补中。

#numbered("464", [$ F_x \( T \) in F_x \( S \)^(perp perp) = overline(F_x \( S \)) . $]) <eq-464>

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/StrongStar.lean#L67")[double\_approximation] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/StrongStar.lean#L58")[Amplify.pairing] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/StrongStar.lean#L47")[tests\_at] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/StrongStar.lean#L53")[real\_sum]]

#pagebreak()

#head("44.3")[双向模拟与闭包等式] <sec-44-3>

把 $I \, J$ 换成不交并，在第一部分使用 $x$ 和选择值一，第二部分使用 $y$ 和选择值零。限制到两组坐标是连续的。第 44.2 节于是给出

#numbered("465", [$ \( T^(\( I \)) x \, \( T^(*) \)^(\( J \)) y \) in overline({ \( L^(\( I \)) x \, \( L^(*) \)^(\( J \)) y \) : L in S }) . $]) <eq-465>

对左边或右边的向量对 $\( u \, v \)$，实现条件分别把两项代价写成连续函数。

#numbered("466", [$ m = parallel x - u parallel^2 \, #h(1.4em) a = parallel v parallel^2 . $]) <eq-466>

任取 $epsilon > 0$，把两个代价同时限制在各自目标值的 $epsilon$ 邻域，所得开集包含某个 $L in S$ 的像。于是 $M prec.curly.eq S$。由包含关系又有 $S prec.curly.eq M$。两者都含全部实标量决策，由双向比较即得定理 95。

#sub[假设的范围]

全程无需算符范数稠密、可分性或最优决策的存在。这里直接要求两族向量的实现式。对于只在抽象代数上给定的输入，应用此结论需要在指定表示中核对该条件。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PairedTest.lean#L51")[Amplify.simultaneous] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/NormalCosts.lean#L40")[realizes] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/NormalCosts.lean#L51")[normal\_recovery] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/NormalCosts.lean#L71")[same\_information] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperClosure.lean#L11")[Paper.T95]]

#pagebreak()

#head("44.4")[在场代数中核对态的实现] <sec-44-4>

对单位向量 $v$，取实部读数 $omega_v \( L \) = "Re" chevron.l v \, L v chevron.r$。一个向量和两个向量就足以实现第 43.9 节的两个输入，无需两个向量正交。

#numbered("467", [$ omega_v \( L^(*) L \) = parallel L v parallel^2 \, quad x = \( v \) \, quad y = \( sqrt(3 \/ 4) thin v \, med w \/ 2 \) \, quad parallel w parallel = 1 . $]) <eq-467>

令 $W_tau$ 为定理 88 的解读出。将 $i 1$ 加入公共集合以后，实星代数也对复标量封闭。因为 $z 1 = \( "Re" z \) 1 + \( "Im" z \) i 1$，将它视为复星代数并不改变底层决策集。

#numbered("468", [$ S_tau = "alg"_(bb(C))^(*) { 1 \, W_tau \( f \) : f in cal(P) } \, #h(1.4em) M_tau = S''_tau . $]) <eq-468>

先由解的双向延拓得 $S_l = S_tau$，再用定理 95。对任意满足实现条件的输入对及第 42 节允许的背景，均有

#numbered("469", [$ G_(S_l) = G_(M_tau) \, #h(1.4em) I_nu \( S_l \) = I_nu \( M_tau \) \, #h(1.4em) K_(S_l) = K_(M_tau) . $]) <eq-469>

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/NormalVectors.lean#L31")[vector\_square] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/NormalVectors.lean#L38")[pure\_test] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/NormalVectors.lean#L44")[mixed\_test] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ClosedField.lean#L12")[smallest] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ClosedField.lean#L43")[von\_neumann\_field]]

#pagebreak()

#head("44.5")[闭包后的膨胀宇宙实例] <sec-44-5>

#claim[#strong[定理 96　同一无限维表示中的守恒。] 存在定理 94 的正则表示、解及态对，使第 43.9 节的结论与以下闭代数结论同时成立。对每个 $tau in \[ 0 \, 2 pi \]$，有]

#numbered("470", [$ G_(M_tau) = G_(M_0) \, quad I_nu \( M_tau \) = I_nu \( M_0 \) med \( forall nu \) \, quad K_(M_tau) = K_(M_0) . $]) <eq-470>

#numbered("471", [$ 0 < G_(M_tau) \( s \) lt.eq frac(s, 2 \( 1 + s \)) quad \( 0 < s < 1 \) \, #h(1.4em) 0 < K_(M_tau) lt.eq frac(ln 2, 2) . $]) <eq-471>

证明。取定理 94 的 $F \, G$，即模解族和高斯向量族。用真空及位移向量代入第 44.4 节，在 $tau$ 与零时分别应用最后一个等式组。代数读数都等于初始代数读数，故继承界和守恒。端点标签不可实现的反证仍然只需原来的 Weyl 算符。

结论不要求 $M_tau = B \( H \)$。它也不要求某个时变的真空选择在每一时刻保持相同形式。若重新选择瞬时真空作参照，需要另证其与原参照的关系。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperClosure.lean#L26")[Paper.T96] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L604")[Paper.T94] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ClosedTorus.lean#L24")[closed\_signal] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PhysicalSector.lean#L17")[regular\_infinite] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L571")[Paper.T92\_field]]

#pagebreak()

#head("44.6")[只用一个场探针给出非零下界] <sec-44-6>

#claim[#strong[定理 97　可计算的双边界。] 在定理 96 的模型中，对每个切片和 $D = S_tau$ 或 $D = M_tau$ 均有]

#numbered("472", [$ frac(s \( 1 - s \), 4 e) lt.eq G_D \( s \) lt.eq frac(s, 3 + s) quad \( 0 < s < 1 \) \, #h(1.4em) frac(1, 8 e) lt.eq K_D lt.eq ln 4 / 3 . $]) <eq-472>

证明。设含幺实线性决策空间有幺正探针 $Y$。记 $Delta = omega \( Y \) - eta \( Y \)$，$d = s \( 1 - s \) Delta$。由于 $Y^(*) Y = Y Y^(*) = 1$，沿 $Y$ 的二次系数为一。展开常数基线附近的风险得

#numbered("473", [$ R_s \( s 1 + d Y \) = s \( 1 - s \) - 2 d^2 + d^2 \, #h(1.4em) G_D \( s \) gt.eq s \( 1 - s \) Delta^2 . $]) <eq-473>

取第 43.9 节的 $Y$，则 $Delta = e^(- 1 \/ 2) \/ 2$。对任意决策 $Z$ 取 $u = omega \( Z \)$。由输入正性舍去 $sigma$ 的非负贡献，并对两项使用方差非负。

#numbered("474", [$ R_s \( Z \) gt.eq s \( 1 - u \)^2 + 3 / 4 \( 1 - s \) u^2 gt.eq frac(3 s \( 1 - s \), 3 + s) . $]) <eq-474>

取下确界得增益上界。两界在 $S_tau$ 中成立，由定理 95 传给 $M_tau$。积分见下页。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSignal.lean#L18")[Paper.T97] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ProbeAmplitude.lean#L12")[signal\_size] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SignalBounds.lean#L14")[probe\_lower] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SignalBounds.lean#L33")[reference\_upper] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ProbeAmplitude.lean#L28")[signal\_interval]]

#pagebreak()

#head("44.7")[从先验曲线到称序总量] <sec-44-7>

总量 $K_D$ 是 $G_D \( s \) \/ s$ 在单位区间上的面积。下界的因子 $s$ 恰好消除权重的端点奇性。两端点都不在积分域内。

#numbered("475", [$ integral_0^1 frac(1 - s, 4 e) thin dif s = frac(1, 8 e) lt.eq K_D lt.eq integral_0^1 frac(d s, 3 + s) = ln 4 / 3 . $]) <eq-475>

#fig("figures/bounds.svg", alt:"先验积分密度的解析上下界和半比特比较")

#cap[图 10　以先验 $s$ 为横轴。阴影表示解析界允许的区域，边界曲线分别由单探针和参照权重给出。虚线是定理 93 较宽的上界。]

换为比特需除以 $ln 2$。两个端点约为 $0.06634223$ 和 $0.41503750$ 比特。定理只给出区间，图中没有假定最优决策或指定真实曲线。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSignal.lean#L18")[Paper.T97] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SignalIntegral.lean#L45")[Cosmos.between] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SignalIntegral.lean#L30")[integral\_lower] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SignalIntegral.lean#L9")[log\_upper]]

#pagebreak()

#head("45")[现实宇宙的适用性与引力补证] <sec-45>

#sub[模型中的推论与现实中的证据]

目前没有从这些定理推出可观测宇宙或整个现实宇宙的称序守恒。定理 96 回答了一个更精确的问题。一个有引力背景、无穷多个量子模且指定演化无整体幺正实现的模型，可以有严格为正、有限且在正长度时间区间上恒定的称序和。

原因可以分成两步。运动方程容许从一个完整切片恢复所有解标签，因而能在另一切片重现相同的试验。两次制备都沿这一识别转移，故每项试验的两种代价一起保持。优化和积分都在这两步之后进行。

#sub[什么仍是物理输入]

首先选取系统边界与物理观测代数，在存在约束时处理规范等价类及边界荷。再给出实际态与参照态的制备规则。无限维中，定理 76 阻止我们在许多代数上直接照搬最大混合参照。不同参照所定义的数值可以不同。

最后证明数据确实完备，或对该态对证明双向误差模拟。单纯写出“封闭系统”、能量守恒或局域方程，均未交代上述传递与完备性。定理 72 的噪声例子已显示合法且单射的正向演化也能损失增益。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L49")[Paper.T71] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L243")[Paper.T78] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L359")[Paper.T82] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L387")[Paper.T84] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperClosure.lean#L26")[Paper.T96] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSignal.lean#L18")[Paper.T97]]

#pagebreak()

#head("45.1")[引力结论的三个层次] <sec-45-1>

#sub[经典时空的物理等价类]

给定允许的广义相对论发展族，柯西数据的几何唯一性可用于识别同一物理历史，参见 #basecite("17")。应用定理 84 时还要选择数据、嵌入和历史的等价关系，使两个方向的纤维条件成立。该定理不构造 Einstein 方程的发展，也不保证穿越奇点。

#sub[线性理论中的物理代数]

定理 85--86 从两侧解、支集控制、可拼接性、约束和场代数关系导出时带结论。平直四维的算子恒等式由可交换导数的分量计算给出。具体正则函数空间中的 Green 解及其唯一性属于应用时的解析输入。

#sub[膨胀背景上的张量量子模]

从已经约化的张量作用量出发，定理 87--97 在指定区间内包含解的存在唯一性、两偏振、正则表示和定量守恒。背景满足约化 Friedmann 方程，张量扰动只取线性阶，未纳入反作用、零模、物质的全部扰动或量子化的背景几何。

#cap[三层结果均未建立完整非线性量子引力中的宇宙守恒律。]

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L387")[Paper.T84] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L418")[Paper.T85] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L441")[Paper.T86] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L463")[Paper.T87] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L478")[Paper.T88] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L543")[Paper.T92] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L626")[Paper.T94\_tensor] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperClosure.lean#L26")[Paper.T96]]

#pagebreak()

#head("45.2")[如何检验一个守恒主张] <sec-45-2>

#sub[从观测窗口到完整系统]

假设可见决策 $A$ 是完整决策 $B$ 的一部分。包含关系给出 $A prec.curly.eq B$。一次实际观测能估计某个受限统计量，无法据此穷尽 $B$。跨视界的自由度或边界通量可能使可见数据不完备。可见读数改变与全系统守恒可以同时成立。

在定理 82 的假设下，有限积分 $J_pi$ 相等足以认证反向模拟。这里说的是精确数学等式。若只知道两个无穷大相等，定理 74 的反例说明这种比较会失效。若只知道任意预定有限个先验处相等，定理 83 也给出严格损失的例子。

#sub[区分总量、分量和标定]

若还主张称与序分别守恒，须对同一受限实验另证相应比较。热力学熵、视界面积或物质能量均需额外的对应定律，才可作为这里的实验读数。把文献 #basecite("1") 的质量标定外推到动态时空，尤其需要说明质量定义、单位及参照。

因此现实应用首先应公开系统、参照、观测范围与可能遗漏的物理自由度，再评价数据是否支持相应守恒命题。下面回到线性引力，说明如何从测试场的分部积分进一步减少假设。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L147")[Paper.T74\_infinite] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L208")[Paper.T77] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L341")[Paper.T81] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L359")[Paper.T82] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L372")[Paper.T83] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperClosure.lean#L11")[Paper.T95]]

#pagebreak()

#head("45.3")[补证　从分部积分导出场方程关系] <sec-45-3>

回到第 41.5 节的平直线性系统。第 41.4 节要求相差场方程项的两个源产生相同观测。以下从解上的测试推导这一要求，同时解释物理源约束的起源。

设 $E$ 是实分量场空间，$U$ 是对四个实线性导数 $partial_i$ 稳定的测试子空间。只给定双线性配对 $p : U times E arrow.r bb(R)$，对任意 $f \, g in U$ 和 $h in E$ 要求

#numbered("476", [$ p \( f \, g \) = p \( g \, f \) \, #h(1.4em) p \( partial_i f \, h \) = - p \( f \, partial_i h \) . $]) <eq-476>

一个典型解释是用紧支光滑函数测试光滑场。为方便代数计算，取线性补空间，记向 $U$ 的投影为 $R$。定义

#numbered("477", [$ b \( x \, y \) = p \( R x \, y \) + p \( R y \, x \) - p \( R x \, R y \) . $]) <eq-477>

当 $x in U$ 时后两项抵消，故 $b$ 延拓 $p$。实际测试至少有一个因子在 $U$，数值与补空间无关。尤其无需对两个非紧支解的乘积定义收敛积分。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSources.lean#L22")[Paper.T98] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSources.lean#L13")[Paper.T98\_gauge] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TestExtension.lean#L12")[extend\_tests] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TestExtension.lean#L36")[same\_test\_probe]]

#pagebreak()

#head("45.4")[迹反转和规范判据] <sec-45-4>

记 $epsilon.alt_i = gamma^(i i)$，$c \( f \) = sum_i epsilon.alt_i f_(i i)$。取对称测试张量 $f$，分量都在 $U$。按迹反转约定，配对为

#numbered("478", [$ B \( f \, h \) = sum_(i \, j) epsilon.alt_i epsilon.alt_j b \( f_(i j) \, h_(i j) \) - 1 / 2 b \( c \( f \) \, c \( h \) \) . $]) <eq-478>

由第 41.5 节的 $T$，对角收缩给出两份散度减四份散度。于是 $T$ 中的度规项与配对中的迹校正抵消。对称性使剩下两项相同。

#numbered("479", [$ c \( T w \) = - 2 partial^j w_j \, #h(1.4em) B \( f \, T w \) = 2 sum_(i \, j) epsilon.alt_i epsilon.alt_j b \( f_(i j) \, partial_i w_j \) . $]) <eq-479>

记 $V \( v \, w \) = sum_j epsilon.alt_j b \( v_j \, w_j \)$。分部积分得下式。若标量配对能区分测试分量，即 $x in U$ 且 $p \( x \, y \) = 0$ 对所有 $y in E$ 成立蕴含 $x = 0$，便有逆命题。

#numbered("480", [$ B \( f \, T w \) = - 2 V \( D f \, w \) \, #h(1.4em) \( forall w \, med B \( f \, T w \) = 0 \) arrow.l.r.double D f = 0 . $]) <eq-480>

逐次令 $w$ 只有第 $j$ 个分量任意，其他分量为零。因 $epsilon.alt_j eq.not 0$ 且 $\( D f \)_j in U$，分离性逐项给出结论。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TracePair.lean#L54")[gauge\_trace] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TracePair.lean#L65")[contract\_trace] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TracePair.lean#L75")[probe\_gauge] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TraceDivergence.lean#L27")[gauge\_adjoint] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TraceDivergence.lean#L51")[gauge\_constraint] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSources.lean#L13")[Paper.T98\_gauge]]

#pagebreak()

#head("45.5")[形式自伴性与解上的标签] <sec-45-5>

对称张量 $g$ 的分量都在 $U$，一般对称张量 $h$ 的分量在 $E$。对测试分量作两次分部积分，符号抵消，收缩与波动算子交换，故

#numbered("481", [$ b \( square.stroked x \, y \) = b \( x \, square.stroked y \) med \( x in U \) \, #h(1.4em) B \( square.stroked g \, h \) = B \( g \, square.stroked h \) . $]) <eq-481>

当紧支的是规范参数时，将导数移至一般张量也给出第 45.4 节的恒等式。由于 $D g$ 各分量仍在 $U$，由对称性得

#numbered("482", [$ B \( T D g \, h \) = - 2 V \( D h \, D g \) = B \( g \, T D h \) \, #h(1.4em) B \( P g \, h \) = B \( g \, P h \) . $]) <eq-482>

令 $cal(H)$ 为 $P h = 0$ 的全部对称解，定义 $ell_f \( h \) = B \( f \, h \)$。由形式自伴性和第 45.4 节，

#numbered("483", [$ ell_(f - P g) = ell_f \, #h(1.4em) D f = 0 med arrow.r.double med ell_f \( h - T w \) = ell_f \( h \) . $]) <eq-483>

第一式只需 $g$ 是测试张量，第二式消去纯规范方向。两者在选择量子化规则之前就成立。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FormalAdjoint.lean#L25")[tensor\_box\_pair] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TraceDivergence.lean#L39")[gauge\_dual] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FormalAdjoint.lean#L34")[einstein\_pair] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FormalAdjoint.lean#L42")[on\_solutions] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SolutionGravity.lean#L35")[label\_gauge]]

#pagebreak()

#head("45.6")[由物理测试得到时带守恒] <sec-45-6>

#claim[#strong[定理 98　由解构造生成元。] 取第 41.6 节的表示、可交换导数、两侧波动数据和正则拼接。要求对称张量的表示 $J$ 单射，紧支的 $J f$ 对应测试分量，并满足第 45.3 节的配对条件。任取映射 $Q : bb(R)^(cal(H)) arrow.r cal(B)$，将解空间上的实值函数送到生成元。则下式满足第 41.4 节的场方程关系。]

#numbered("484", [$ Phi \( J f \) = Q \( ell_f \) \, #h(1.4em) Phi \( J f - J \( P g \) \) = Phi \( J f \) . $]) <eq-484>

证明。由单射可从 $J f$ 恢复对称张量，像外取值任意。正则的 $J g$ 紧支时，$f - P g$ 对称，由第 45.5 节两个标签相等。对两边应用同一 $Q$。向量表示的单射性将物理源约束化成 $D f = 0$，故标签也规范不变。

第 41.3 节现给出带内与全体物理源的生成元集合相同。若再有稠密生成和代价连续性，即得定理 86 的全部读数结论。这里无需预设 $Q$ 满足场方程关系。选取有物理意义且能区分制备的 $Q$ 仍是模型任务。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSources.lean#L22")[Paper.T98] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SolutionGravity.lean#L52")[generate\_shell] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SolutionGravity.lean#L42")[realized\_constraint] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/QuantumGravity.lean#L13")[quantum\_gravity] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FieldNet.lean#L24")[time\_slice]]

#pagebreak()

#head("46")[形式化范围与复验] <sec-46>

#sub[从数学对象到 Lean 声明]

证明使用 Lean 4.24.0 #basecite("10") 和固定版本的 mathlib #basecite("11")。在有限非空指标集上，态为复矩阵连同半正定性和迹一证明。等谱断言按每个实数分别比较本征值索引的个数，因而保留零谱层和简并度。

保留文献 #basecite("1") 的 36 个和文献 #basecite("2") 的 16 个模块。另有 444 个统一理论模块和一个汇总导入模块。场论部分使用星代数上的实线性输入，具体表示使用复 Hilbert 空间。

#sub[哪些步骤接受了检查]

十七个以 Paper 开头的模块核对 D1--D10 与 T1--T98。对 110 个入口追踪证明项和类型，核验 802 条必经依赖与 197 条排除条件。

从仅含外部依赖的环境开始，内核重放 497 个项目模块的 6,143 条声明。核验的 2,258 个定理名包括统一理论 2,193 个和原作 65 个。传递公理为命题外延、经典选择与商类型可靠性。

#sub[验证的边界]

内核检验形式陈述。正文另行审校。模理论等同、具体 Green 算子的存在、张量作用量的约化及模型的经验适用性见第 39、41、42、45 节。

#block(width:100%,above:8pt)[#text(size:10pt,fill:teal)[#link(repo.replace("/tree/","/blob/")+"/verification/CosmosCheck.lean")[宇宙实例]  ·  #link(repo.replace("/tree/","/blob/")+"/REVIEW.md")[逐式审校]  ·  #link(repo.replace("/tree/","/blob/")+"/verification/README.md")[复验说明]  ·  #link(repo.replace("/tree/","/blob/")+"/verification/SIGNATURES.txt")[声明签名]  ·  #link(repo.replace("/tree/","/blob/")+"/verification/REPLAY.txt")[内核重放]  ·  #link(repo.replace("/tree/","/blob/")+"/verification/ROUTE_PATHS.txt")[依赖路径]]]

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperOrbit.lean#L22")[Paper.T28] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCritical.lean#L40")[Paper.T70] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L441")[Paper.T86] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L604")[Paper.T94] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperClosure.lean#L11")[Paper.T95] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSources.lean#L22")[Paper.T98]]

#pagebreak()

#head("47")[讨论与结论] <sec-47>

#sub[定义统一到什么程度]

对最大混合参照和同一不变评分空间，定义 3 用非负测度保留两项信息。权重 $b delta_b$ 给出先验 $b$ 的预测增益，$d t \/ ln 2$ 给出以比特计的相对熵。单次最优增益与比特数的归一化不同。

若第二种制备任意，两个谱不足以确定相对本征基。等先验下，取两次 $\| 0 chevron.r$ 的预测总量为零，改为 $\| 0 chevron.r$ 与 $\| 1 chevron.r$ 后总量为一，输入仍全为纯态。共同幺正作用保持式（2）的最优值。

#sub[守恒命题的层次]

固定族、任意子族及端点约束下的历史分别适用式（45）、（46）、（47）。连续历史改用式（88），三维起无最大安全关系。定理 15、16 用较弱的制备条件恢复与等谱的等价性。定理 20、21 分别给出预选设置的代价和固定族的例外集上界。

固定实线性方程下，任意正长度区间内的合法性与等熵推出等谱和 $G$ 守恒。反向由定理 18 否定。在有界时间集上，维数不限需要无限多个相异样本。维数固定且先给出生成元时，任意指定开集内选点的精确保证为 $d^2 + 1$。

#sub[结论]

无限维的共同对象是指定二元实验的谱测度。完整切片可以保持它，即便指定表示中没有整体幺正实现。总量守恒容许称与序转移，也不能单独确定引力质量或尺度，二者还需 #basecite("1") 的物理约束与独立标定。

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L40")[Paper.T14] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L86")[Paper.T18] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperWindow.lean#L16")[Paper.T39] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCritical.lean#L31")[Paper.T69] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L310")[Paper.T80] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperClosure.lean#L26")[Paper.T96] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSources.lean#L22")[Paper.T98]]

#pagebreak()

#head("")[参考文献一] <sec-refs>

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

#pagebreak()

#head("")[参考文献二　量子场与引力] <sec-fieldrefs>

#bib("12", [H. Kosaki], [Relative entropy of states: a variational expression], [Journal of Operator Theory 16 (1986), 335–348.], "https://www.jstor.org/stable/24714805") <ref-12>

#bib("13", [P. Brown, H. Fawzi and O. Fawzi], [Device-independent lower bounds on the conditional von Neumann entropy], [arXiv:2106.13692, Prop. 3.5, Eq. (39).], "https://arxiv.org/abs/2106.13692") <ref-13>

#bib("14", [R. Brunetti, K. Fredenhagen and R. Verch], [The generally covariant locality principle: a new paradigm for local quantum field theory], [arXiv:math-ph/0112041.], "https://arxiv.org/abs/math-ph/0112041") <ref-14>

#bib("15", [C. Bär], [Green-hyperbolic operators on globally hyperbolic spacetimes], [arXiv:1310.0738, Thm. 3.8 and Cor. 3.9.], "https://arxiv.org/abs/1310.0738") <ref-15>

#bib("16", [T.-P. Hack and A. Schenkel], [Linear bosonic and fermionic quantum gauge theories on curved spacetimes], [arXiv:1205.3484, Ex. 3.8 and Prop. 4.11.], "https://arxiv.org/abs/1205.3484") <ref-16>

#bib("17", [J. Sbierski], [On the existence of a maximal Cauchy development for the Einstein equations: a dezornification], [arXiv:1309.7591.], "https://arxiv.org/abs/1309.7591") <ref-17>

#bib("18", [D. Baumann], [TASI Lectures on Inflation], [arXiv:0907.5424, §12.3.1, Eqs. (208)–(212).], "https://arxiv.org/abs/0907.5424") <ref-18>
