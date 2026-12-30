# 称序信息的统一定义与守恒定理

**二元预测、相对熵与守恒律互推的最弱条件**

预印本 1.2 · 2026 年 12 月 31 日 · 未经同行评议

[PDF](paper.pdf) · [English](paper.en.md) · [Typst](paper.typ) · [形式化与复验](verification/) · [证明索引](verification/PROOFS.md) · [逐式审校](REVIEW.md)

<a id="sec-front"></a>

## 摘要

固定有限维量子系统的最大混合参照和不变评分空间。沿制备先验改变同一个二元预测实验，可分别得到预测与相对熵定义下的称和序。等先验增益 $G$ 是一个点值，熵亏损 $E$ 是整条曲线的加权积分。

记 $G_t$ 为先验 $t$ 下的最优增益。对含零本征值的态也有

<a id="eq-u1"></a>

$$
\log_2 d-S_{\mathrm{vN}}(\rho)=\frac{1}{\ln 2}\int_0^1\frac{G_t(\rho)}{t}\,dt.
$$

两种守恒对任意历史族可互推，当且仅当 $d\le2$。更高维中，我们给出共同谱网格上的充要条件，证明跨历史的有限比较或两时刻的极限比较可取代全族混合封闭与最大混合态可达。只保留任一原假设，两方向均有满秩解析反例。允许跳变时有最大允许态对关系。只许连续历史时，三维起不再存在这样的最大关系。

预选同类读数时，统一保证另一种守恒所需的混合比例数恰为 $d-1$。先固定非等谱族后，每类至多有 $d-2$ 个例外比例。连续历史上，两项同时守恒必推等谱的界为 $d\le3$。本文用 Lean 4 形式化证明这些结论。

**关键词**　称序守恒、量子相对熵、二元预测、群平均、等谱演化、Lean 4

<a id="sec-contents"></a>

## 目录与记号

- [1  问题、已有工作与主要结果](#sec-1)
- [2  二元预测实验](#sec-2)
  - [2.1  最优读数与谱公式](#sec-2-1)
- [3  从两个优化问题定义称与序](#sec-3)
  - [3.1  总量不变时，两项如何交换](#sec-3-1)
- [4  按先验测度统一两种定义](#sec-4)
  - [4.1  积分核与零本征值](#sec-4-1)
  - [4.2  群平均后的两项相对熵](#sec-4-2)
- [5  有限个先验判定完整谱](#sec-5)
  - [5.1  三维算例与线性重构](#sec-5-1)
- [6  有限次混合熵测量](#sec-6)
  - [6.1  两种守恒何时可以互推](#sec-6-1)
- [7  从实际准备条件推出统一守恒](#sec-7)
  - [7.1  从混合一致性到最低谱投影](#sec-7-1)
  - [7.2  逐层恢复与零漂移](#sec-7-2)
- [8  尺度称序和的有限判据](#sec-8)
  - [8.1  从完整尺度曲线恢复熵亏损](#sec-8-1)
- [9  保单位通道下的单输入判据](#sec-9)
  - [9.1  同一通道的三态判据](#sec-9-1)
- [10  三维中的两个精确反例](#sec-10)
- [11  去掉制备假设后，什么仍然成立](#sec-11)
  - [11.1  把守恒写成有限个谱差的平衡](#sec-11-1)
  - [11.2  精确分解与谱的可比较性](#sec-11-2)
  - [11.3  三种量词下的最弱条件](#sec-11-3)
  - [11.4  跨历史的有限次比较](#sec-11-4)
  - [11.5  一次收缩何时足够](#sec-11-5)
  - [11.6  只在两个时刻逼近](#sec-11-6)
  - [11.7  连续性与严格削弱的实例](#sec-11-7)
  - [11.8  只保留一个原假设为何不够](#sec-11-8)
  - [11.9  升维与两类反例族](#sec-11-9)
  - [11.10  常系数线性轨道上的不对称性](#sec-11-10)
  - [11.11  两个失衡见证的逐项核算](#sec-11-11)
- [12  混合比例最少需要几个](#sec-12)
  - [12.1  导数的独立性](#sec-12-1)
  - [12.2  迹为一的约束](#sec-12-2)
  - [12.3  让一个读数独立变化](#sec-12-3)
  - [12.4  两个方向共用的精确下界](#sec-12-4)
  - [12.5  固定历史族后的例外集合](#sec-12-5)
- [13  多项式线段上的熵等号条件](#sec-13)
  - [13.1  混合读数最多留下两种谱](#sec-13-1)
  - [13.2  一项熵与多项预测的最优配比](#sec-13-2)
  - [13.3  两种原始读数同时守恒](#sec-13-3)
  - [13.4  三维等值曲线的两次取值](#sec-13-4)
  - [13.5  从曲线辨认三个门槛](#sec-13-5)
  - [13.6  两类读数任意搭配的总数下界](#sec-13-6)
  - [13.7  连续历史的最弱端点条件](#sec-13-7)
  - [13.8  连续情形为何没有最大允许关系](#sec-13-8)
- [14  形式化范围与复验](#sec-14)
- [15  讨论与结论](#sec-15)
- [参考文献](#sec-refs)

#### 记号约定

物理时间记为 $s$，先验 $t$ 是制备 $\rho$ 的概率，混合比例 $r$ 是在待测输入中保留 $\rho$ 的份额。三者相互独立。物理维数固定为 $d\ge 1$，$a=1/d$，$u=aI$。谱一律包括重数和零值。

$\ln$ 表示自然对数。冯·诺依曼熵和通常的量子相对熵 $D_2$ 以比特计，角标 2 仅指对数底。群上的概率测度为 $\mu$，先验上的加权测度为 $\nu$。

#### 阅读路径

两项定义见定理 3，制备和演化见定理 6–7。互推见第 11 节，固定和随机比例见第 12 节，同时守恒与连续条件见第 13 节。页底链接直达 Lean 源码，D1–D7、T1–T27 对应定义和定理。

<a id="sec-1"></a>

## 1  问题、已有工作与主要结果

在一个封闭的量子实验中，可以问测量结果能使预测误差减少多少，也可以问整态距离最大混合态还差多少熵。前者依赖制备协议和损失函数，后者只依赖谱。若要比较两种守恒律，第一步是固定它们共同描述的实验。

#### 两种出发点

文献 [\[1\]](#ref-1) 第 23 至 25 节通过受限评分和剩余实验定义称与序，其单态版本以 $u$ 为独立参照。文献 [\[2\]](#ref-2) 第 1 节对紧群平均态 $\sigma$ 定义 $D_2(\sigma\Vert u)$ 和 $D_2(\rho\Vert\sigma)$。本文将前者的评分限制取为同一群作用的不变空间，由此实现逐项对应。文献 [\[1\]](#ref-1) 第 3 节的非线性尺度分解另见第 8 节。

量子平方损失估计可追溯至 Personick [\[3\]](#ref-3)。二元实验中的风险与散度已有系统理论 [\[4\]](#ref-4)。相对熵与卡方散度的积分关系见 [\[5\]](#ref-5)。群平均带来的熵增量正是相对熵不对称度 [\[6\]](#ref-6)。这些结果为下面的换算提供背景。

#### 本文的三个问题

第一，如何从同一实验分别得到两种定义下的称与序？第 2 至 4 节解决这一换算。第二，哪些条件迫使整条历史等谱？第 5 至 10 节讨论有限测量、制备条件、尺度、通道与反例。第三，互推究竟需要什么？第 11 节区分三种量词，给出精确检验及不依赖全族混合的充分条件。第 12 至 13 节求出测量设置数和同时守恒的维数门槛，并处理连续历史的最弱条件。

全文比较固定维数的完整密度矩阵。只观察子系统、改变物理维数或改用任意第二种制备时，都须重新说明参照和可选读数。

**[Lean 4](verification/PROOFS.md#sec-1)**　[`first_paper`](verification/formal/Unified/Bridge.lean#L58) · [`prediction_case`](verification/formal/Unified/Information.lean#L42) · [`compact_relative`](verification/formal/Unified/RelativeEntropy.lean#L122) · [`conservation_from_overlap`](verification/formal/Unified/MinimumOverlap.lean#L84)

<a id="sec-2"></a>

## 2  二元预测实验

设 $\rho,\eta$ 为同一 $d$ 维复希尔伯特空间上的密度矩阵，即半正定、迹为一的矩阵。以概率 $t\in(0,1)$ 制备 $\rho$，否则制备 $\eta$。为使改变先验时的基准损失保持不变，分别给两种制备赋实标签

<a id="eq-1"></a>

$$
z_+=\sqrt{\frac{1-t}{t}},\qquad z_-=-\sqrt{\frac{t}{1-t}}. \tag{1}
$$

标签均值为零，二阶矩为一。常数猜测 $c$ 的损失是 $1+c^2$，最小值为一。用自伴矩阵 $Y=\sum_j y_jP_j$ 的谱测量结果预测标签。对输入 $X$，条件均方误差为

<a id="eq-u2"></a>

$$
L(X,z;Y)=\sum_j(z-y_j)^2\operatorname{Tr}(XP_j)=\operatorname{Tr}[X(zI-Y)^2].
$$

<a id="def-1"></a>

#### 定义 1　预测增益

用基准损失减去加权误差，定义 $J_t(\rho,\eta;Y)=1-tL(\rho,z_+;Y)-(1-t)L(\eta,z_-;Y)$。令 $M_t=t\rho+(1-t)\eta$。展开平方并代入两个标签，得到

<a id="eq-2"></a>

$$
J_t(\rho,\eta;Y)=2\sqrt{t(1-t)}\operatorname{Tr}[(\rho-\eta)Y]-\operatorname{Tr}(M_tY^2). \tag{2}
$$

总预测增益是式（2）在全部自伴 $Y$ 上的上确界。可选零评分且损失非负，故总量在 $[0,1]$ 内，表示消除的基准损失比例。自伴 $A,B$ 满足 $\overline{\operatorname{Tr}(AB)}=\operatorname{Tr}(BA)=\operatorname{Tr}(AB)$，与 Lean 采用的实部配对一致。

#### 共同幺正作用

同时将 $\rho,\eta,Y$ 作同一幺正共轭，迹的循环性保持式（2），且评分集合映到自身。因而任意两种制备的预测总量在共同幺正作用下保持。单独固定两个态的谱，仍不能确定它们的相对本征基。

以下固定 $\eta=u$，简记 $J_t(\rho,Y)$，最优值记为 $G_t(\rho)$。这一选择使所有输入共享同一参照。

**[Lean 4](verification/PROOFS.md#sec-2)**　[`Paper.D1`](verification/formal/Unified/Paper.lean#L28) · [`label_formulas`](verification/formal/Unified/Quadratic.lean#L10) · [`standardized`](verification/formal/Unified/Binary.lean#L14) · [`constant_risk`](verification/formal/Unified/Quadratic.lean#L26) · [`risk_by_levels`](verification/formal/Unified/Quadratic.lean#L47) · [`hermitian_pair_real`](verification/formal/Unified/Quadratic.lean#L38) · [`pair_risk`](verification/formal/Unified/Binary.lean#L53) · [`binary_gain`](verification/formal/Unified/Binary.lean#L84) · [`pair_conservation`](verification/formal/Unified/Binary.lean#L97)

<a id="sec-2-1"></a>

### 2.1  最优读数与谱公式

<a id="thm-1"></a>

> **定理 1。** 设 $\rho$ 的谱为 $p=(p_1,\ldots,p_d)$。对每个内点先验，最优自伴读数存在且唯一，最优增益为

<a id="eq-3"></a>

$$
G_t(\rho)=\sum_{i=1}^d\frac{t(1-t)(p_i-a)^2}{t p_i+(1-t)a}. \tag{3}
$$

**证明。** 在 $\rho$ 的本征基中，设 $m_i=t p_i+(1-t)a$ 和 $b_i=\sqrt{t(1-t)}(p_i-a)$。即使 $p_i=0$，仍有 $m_i>0$。自伴性给出 $Y_{ii}\in\mathbb R$ 与 $(Y^2)_{ii}=\sum_j |Y_{ij}|^2$，故

<a id="eq-u3"></a>

$$
J_t(\rho,Y)=2\sum_i b_i Y_{ii}-\sum_i m_i\sum_j|Y_{ij}|^2.
$$

逐个对角元配方，保留非对角元的全部贡献，得到

<a id="eq-4"></a>

$$
\sum_i\frac{b_i^2}{m_i}-J_t(\rho,Y)=\sum_i m_i\left(Y_{ii}-\frac{b_i}{m_i}\right)^2+\sum_i m_i\sum_{j\ne i}|Y_{ij}|^2. \tag{4}
$$

式（4）右端为零当且仅当 $Y$ 对角且 $Y_{ii}=b_i/m_i$。这一评分在每个简并层上为标量，与层内基的选择无关，因而给出式（3）及唯一性。

#### 等先验特例

取 $t=1/2$，标签还原为 $+1,-1$。于是

<a id="eq-5"></a>

$$
G_{1/2}(\rho)=\frac12\sum_i\frac{(p_i-a)^2}{p_i+a}. \tag{5}
$$

这正是 [\[1\]](#ref-1) 式（37）的归一化，也等于谱与均匀分布之间三角判别散度的一半。整个推导对所有自伴矩阵优化。定义实验时无需指定本征基，实施最优测量则要实现相应的谱评分。

式（3）各项非负。任何内点先验的增益为零，当且仅当 $\rho=u$。第 6.1 节将用到这个唯一零点。

**[Lean 4](verification/PROOFS.md#sec-2-1)**　[`Paper.T1`](verification/formal/Unified/Paper.lean#L55) · [`diagonal_value`](verification/formal/Unified/Twirl.lean#L21) · [`experiment_gap`](verification/formal/Unified/Quadratic.lean#L80) · [`unique_value_optimum`](verification/formal/Unified/Quadratic.lean#L131) · [`value_witness`](verification/formal/Unified/Twirl.lean#L94) · [`half_atom`](verification/formal/Unified/Bridge.lean#L38) · [`first_paper`](verification/formal/Unified/Bridge.lean#L58) · [`gain_zero_iff`](verification/formal/Unified/Correspondence.lean#L30)

<a id="sec-3"></a>

## 3  从两个优化问题定义称与序

令 $U$ 是紧 Hausdorff 群 $K$ 的连续幺正表示，$\mu$ 是归一化左 Haar 测度。定义平均态和允许的对称评分

<a id="eq-6"></a>

$$
\sigma=\int_K U_g\rho U_g^\dagger\,d\mu(g),\qquad V=\{C=C^\dagger:\ CU_g=U_g C\ \forall g\}. \tag{6}
$$

密度矩阵集合闭且凸，所以此积分仍是态。左不变性使 $U_h\sigma U_h^\dagger=\sigma$。连续的迹配对可以移入积分。对 $C\in V$，$C^2$ 也不变，故

<a id="eq-u4"></a>

$$
\operatorname{Tr}(\rho C^j)=\operatorname{Tr}(\sigma C^j),\qquad j=1,2.
$$

<a id="def-2"></a>

#### 定义 2　两项实验

称是受限评分下的最大增益。序通过另一个实验定义，先选择一个不变模板，再让第二步在全部自伴读数中寻找最大的额外收益。第一步使这项剩余收益最小。

<a id="eq-7"></a>

$$
S_t=\max_{C\in V} J_t(\rho,C),\qquad O_t=\min_{C\in V}\max_{Y=Y^\dagger}\left[J_t(\rho,C+Y)-J_t(\rho,C)\right]. \tag{7}
$$

<a id="thm-2"></a>

> **定理 2。** 两项的极值均可达到，且 $S_t=G_t(\sigma)$，$O_t=G_t(\rho)-G_t(\sigma)$。两项非负，和为 $G_t(\rho)$。

**证明。** 对 $C\in V$，上面的迹等式给出 $J_t(\rho,C)=J_t(\sigma,C)$。定理 1 所构造的 $\sigma$ 的最优评分是其谱函数，与所有 $U_g$ 交换，故受限最优值恰为 $G_t(\sigma)$。

固定 $C$ 后，平移 $Y\mapsto C+Y$ 在所有自伴读数上是双射。内层最优值为 $G_t(\rho)-J_t(\rho,C)$。对 $C$ 取最小即得序的公式。非负性来自零评分和可行集合的包含关系。

**[Lean 4](verification/PROOFS.md#sec-3)**　[`Paper.D2`](verification/formal/Unified/Paper.lean#L38) · [`Paper.T2`](verification/formal/Unified/Paper.lean#L81) · [`compact_average`](verification/formal/Unified/Compact.lean#L47) · [`WeakAverage.invariant`](verification/formal/Unified/Haar.lean#L27) · [`WeakAverage.same_value`](verification/formal/Unified/Haar.lean#L54) · [`haar_optimum`](verification/formal/Unified/Haar.lean#L68) · [`haar_minimax`](verification/formal/Unified/Haar.lean#L82) · [`trial_parts`](verification/formal/Unified/Operational.lean#L83)

<a id="sec-3-1"></a>

### 3.1  总量不变时，两项如何交换

考虑单量子比特和两元群 $\{I,Z\}$，其中 $Z=\operatorname{diag}(1,-1)$。均匀平均去掉计算基中的非对角项。让纯态沿一条大圆弧转动，取

<a id="eq-u5"></a>

$$
|\psi_\theta\rangle=\cos(\theta/2)|0\rangle+\sin(\theta/2)|1\rangle,\qquad 0\le\theta\le\pi.
$$

令 $z=\cos\theta$。原态谱为 $(1,0)$，平均态谱为 $((1+z)/2,(1-z)/2)$。代入式（5）和定理 2，得到

<a id="eq-8"></a>

$$
S_{1/2}=\frac{z^2}{4-z^2},\qquad O_{1/2}=\frac13-S_{1/2}. \tag{8}
$$

若改用比特，第 4 节将证明两项分别为 $1-h_2((1+z)/2)$ 和 $h_2((1+z)/2)$。这里 $h_2(x)=-x\log_2 x-(1-x)\log_2(1-x)$，端点取连续延拓。

![固定总量下称与序随旋转角的变化](figures/exchange.svg)

*图 1　实线为称，虚线为序。左图用基准损失的比例，右图用比特。*

在 $\theta=\pi/2$ 处，平均态为 $u$，两种度量下信息都集中在序中。两个端点则全部落在称中。固定群后，幺正转动可改变两分量而保持总量。

左图交点满足 $z^2=4/7$，故 $|z|<7/9$。由对称性和凹性，$h_2((1+z)/2)\ge h_2(8/9)=\log_2 9-8/3>1/2$，最后一步用 $9^6>2^{19}$。因此右图交点均与左图不同。

**[Lean 4](verification/PROOFS.md#sec-3-1)**　[`rotation_coordinates`](verification/formal/Unified/Qubit.lean#L181) · [`Qubit.average`](verification/formal/Unified/Qubit.lean#L61) · [`Qubit.rotation_gain`](verification/formal/Unified/Qubit.lean#L196) · [`rotation_entropy`](verification/formal/Unified/Qubit.lean#L215) · [`distinct_crossings`](verification/formal/Unified/Qubit.lean#L167)

<a id="sec-4"></a>

## 4  按先验测度统一两种定义

固定群作用和归一化 Haar 测度 $\mu$。另选实轴上在紧集有限的非负 Borel 测度 $\nu$，只用其在 $(0,1)$ 上的限制。它给各先验读数赋权，无须归一化。端点原子不参与积分。

<a id="def-3"></a>

#### 定义 3　称序信息对与称序和

对给定的态和群作用，定义

<a id="eq-9"></a>

$$
\mathcal I_\nu(\rho,U)=\left(\int_{(0,1)}\frac{S_t}{t}\,d\nu(t),\quad\int_{(0,1)}\frac{O_t}{t}\,d\nu(t)\right). \tag{9}
$$

两分量之和记为 $C_\nu$。由定理 2 和下节的可积性，

<a id="eq-10"></a>

$$
C_\nu(\rho,U)=\int_{(0,1)}\frac{G_t(\rho)}{t}\,d\nu(t). \tag{10}
$$

<a id="thm-3"></a>

> **定理 3　逐项统一。** 若 $\nu=b\delta_b$ 且 $0<b<1$，则 $\mathcal I_\nu=(S_b,O_b)$。取 $b=1/2$ 即得文献 [\[1\]](#ref-1) 在同一不变评分限制下的单态预测定义。取 $d\nu=dt/\ln 2$ 即得文献 [\[2\]](#ref-2) 的两项相对熵。

<a id="eq-11"></a>

$$
\mathcal I_{dt/\ln 2}(\rho,U)=\big(D_2(\sigma\Vert u),D_2(\rho\Vert\sigma)\big). \tag{11}
$$

**证明的第一步。** 点质量的系数 $b$ 抵消分母。在等先验处，式（1）的标签与 [\[1\]](#ref-1) 相同，式（2）逐个读数给出相同目标值。[\[1\]](#ref-1) 的剩余目标等于 $J_t(\rho,C+Y)-J_t(\rho,C)$。在同一限制下取极值，称与序分别一致。式（11）由以下两节证明。

式（10）不含 $U$。即使两个时刻采用不同的紧群，固定维数、参照和先验测度后，总量仍可直接比较。分量的比较则需说明各自使用的对称限制。

**[Lean 4](verification/PROOFS.md#sec-4)**　[`Paper.D3`](verification/formal/Unified/Paper.lean#L49) · [`Paper.T3`](verification/formal/Unified/Paper.lean#L96) · [`point_information`](verification/formal/Unified/Correspondence.lean#L22) · [`prediction_case`](verification/formal/Unified/Information.lean#L42) · [`information_nonnegative`](verification/formal/Unified/Information.lean#L49) · [`information_integrable`](verification/formal/Unified/Information.lean#L79) · [`information_total`](verification/formal/Unified/Information.lean#L95) · [`compact_relative`](verification/formal/Unified/RelativeEntropy.lean#L122)

<a id="sec-4-1"></a>

### 4.1  积分核与零本征值

#### 从单个谱值到熵亏损

取 $x\ge 0$ 和 $a=1/d>0$。由式（3），在 $0<t<1$ 上 $G_t/t$ 的每个加项为

<a id="eq-12"></a>

$$
K(a,x,t)=\frac{(1-t)(x-a)^2}{a+t(x-a)}. \tag{12}
$$

若 $x>0$，分母在闭区间上为正。把下式右侧的导数通分即可验证

<a id="eq-u6"></a>

$$
K(a,x,t)=\frac{d}{dt}\left[x\ln(a+t(x-a))-t(x-a)\right].
$$

若 $x=0$，在开区间内约去 $1-t$ 得 $K=a$，连续延拓到两端仍为 $a$。因此只要约定 $0\ln 0=0$，两种情形都满足

<a id="eq-13"></a>

$$
\int_0^1 K(a,x,t)\,dt=x\ln x-x\ln a-(x-a). \tag{13}
$$

有限求和后线性项消失。记 $S_{\mathrm{vN}}(\rho)=-\sum_i p_i\log_2 p_i$，得到

<a id="eq-14"></a>

$$
E(\rho):=\log_2 d-S_{\mathrm{vN}}(\rho)=\frac{1}{\ln 2}\int_0^1\frac{G_t(\rho)}{t}\,dt. \tag{14}
$$

把各项连续延拓后相加，在 $t=0$ 和 $1$ 得到的值依次是 $d\sum_i p_i^2-1$ 和 $(\dim\ker\rho)/d$。这给出闭区间上的有界函数。对 $\sigma$ 同样计算，再按定理 2 取差，式（9）的两个密度也有连续延拓。因 $\nu([0,1])<\infty$，两项均可积且非负。

#### 与经典散度公式的关系

令 $m_i=t p_i+(1-t)a$，则 $\chi^2(p\Vert m)=\sum_i (p_i-m_i)^2/m_i=(1-t)G_t/t$。故式（14）也是相对熵与卡方散度积分关系 [\[5\]](#ref-5) 的特例。

**[Lean 4](verification/PROOFS.md#sec-4-1)**　[`density_eq`](verification/formal/Unified/Integral.lean#L87) · [`density_continuous`](verification/formal/Unified/Endpoints.lean#L11) · [`density_at_zero`](verification/formal/Unified/Endpoints.lean#L16) · [`density_at_one`](verification/formal/Unified/Endpoints.lean#L33) · [`integrate_atom`](verification/formal/Unified/Integral.lean#L55) · [`prior_integral`](verification/formal/Unified/Law.lean#L21) · [`chi_square_identity`](verification/formal/Unified/Endpoints.lean#L39)

<a id="sec-4-2"></a>

### 4.2  群平均后的两项相对熵

#### 支撑包含

对密度矩阵 $X,Y$，支撑包含 $\operatorname{supp}X\subseteq\operatorname{supp}Y$ 等价于 $\ker Y\subseteq\ker X$。此时定义 $D_2(X\Vert Y)=\operatorname{Tr}[X(\ln X-\ln Y)]/\ln 2$，对数在各自支撑上计算，核上延拓为零。否则取 $+\infty$。

因 $\sigma$ 与每个 $U_g$ 对易，所有非负整数 $n$ 都满足

<a id="eq-15"></a>

$$
\operatorname{Tr}(\rho\sigma^n)=\operatorname{Tr}(\sigma^{n+1}). \tag{15}
$$

对 $\sigma$ 的有限个不同谱值作多项式插值，把 $\sigma^n$ 换成任意实谱函数 $f(\sigma)$。取 $f$ 为零谱层的示性函数，令 $P_0$ 为对应的核投影，则

<a id="eq-u7"></a>

$$
0=\operatorname{Tr}(\sigma P_0)=\operatorname{Tr}(\rho P_0)=\operatorname{Tr}\big[(P_0\sqrt{\rho})^\dagger(P_0\sqrt{\rho})\big].
$$

故 $P_0\sqrt{\rho}=0$。取伴随后左乘 $\sqrt{\rho}$ 得 $\rho P_0=0$。由于 $P_0$ 在 $\ker\sigma$ 上是恒等映射，$\ker\sigma\subseteq\ker\rho$。

#### 完成定理 3 的证明

在正谱上取 $f(x)=\ln x$，令 $f(0)=0$。同一插值给出 $\operatorname{Tr}(\rho\ln\sigma)=\operatorname{Tr}(\sigma\ln\sigma)$，无需 $\rho$ 与 $\sigma$ 对易。代入定义并用 $\ln u=-(\ln d)I$ 得

<a id="eq-16"></a>

$$
D_2(\sigma\Vert u)=E(\sigma),\qquad D_2(\rho\Vert\sigma)=E(\rho)-E(\sigma). \tag{16}
$$

对两态分别使用式（14）并应用定理 2，即得式（11）。第二项正是群平均引起的熵增 [\[6\]](#ref-6)。预测实验在每个先验先优化不变模板，再计算剩余增益。这个推导并未将参照态改成 $\sigma$。

<a id="eq-u8"></a>

$$
D_2(\sigma\Vert u)=\frac{1}{\ln 2}\int_0^1\frac{S_t}{t}\,dt,\qquad D_2(\rho\Vert\sigma)=\frac{1}{\ln 2}\int_0^1\frac{O_t}{t}\,dt.
$$

**[Lean 4](verification/PROOFS.md#sec-4-2)**　[`WeakAverage.matching`](verification/formal/Unified/Haar.lean#L63) · [`averaging_identity`](verification/formal/SymmetryOrderLaw/Twirl.lean#L33) · [`zero_block_sqrt`](verification/formal/Unified/Support.lean#L82) · [`supported_of_moments`](verification/formal/Unified/Support.lean#L97) · [`relative_uniform`](verification/formal/Unified/RelativeEntropy.lean#L90) · [`relative_twirl`](verification/formal/Unified/RelativeEntropy.lean#L59) · [`compact_relative`](verification/formal/Unified/RelativeEntropy.lean#L122)

<a id="sec-5"></a>

## 5  有限个先验判定完整谱

<a id="thm-4"></a>

> **定理 4　有限先验判据。** 设概率谱 $p,q$ 长度均为 $d$。任取 $d-1$ 个互异内点先验。所选先验的增益分别相同，当且仅当两谱连同重数相同，也当且仅当定义 3 中每个测度的总量分别相同。

#### 把预测增益写成多项式的对数导数

置 $z=a(1-t)/t>0$。先验不同则 $z$ 不同。记 $P(z)=\prod_i(z+p_i)$，$Q(z)=\prod_i(z+q_i)$。由 $P'/P=\sum_i 1/(z+p_i)$，将 $(p_i-a)^2$ 除以 $p_i+z$ 后求和得

<a id="eq-17"></a>

$$
G_t(p)=(1-t)\left(-1-dz+(z+a)^2\frac{P'(z)}{P(z)}\right). \tag{17}
$$

若增益相同，令 $H=P-Q$。因 $P,Q$ 在正轴上均为正，各采样点满足 $H'Q-HQ'=0$。两多项式首一且次高项系数均为 1，故若 $H\ne0$，其次数 $m$ 至多为 $d-2$。

#### 正轴零点界

一般地，若 $H\ne 0$ 的次数为 $m$，$Q$ 的系数非负且次数大于 $m$，则 $H'Q-HQ'$ 至多有 $m$ 个不同正零点。正轴上 $Q,Q'>0$，故 $m=0$ 时成立。若 $m>0$，令

<a id="eq-18"></a>

$$
W=Q\frac{H'}{Q'}-H,\qquad W'=\frac{Q}{(Q')^2}(H''Q'-H'Q''). \tag{18}
$$

若有 $m+1$ 个正零点，则 $W$ 也有这些零点。由罗尔定理，$W'$ 至少有 $m$ 个不同正零点，与对 $H',Q'$ 的归纳界矛盾。因而 $d-1$ 点迫使 $P=Q$，取根的多重集即恢复包括零在内的全部谱。

等谱由式（3）、（10）推出所有总量相同。反向取 $t\delta_t$ 即可。$d=1$ 时谱只能是 $(1)$，无需采样。

**[Lean 4](verification/PROOFS.md#sec-5)**　[`Paper.T4`](verification/formal/Unified/Paper.lean#L116) · [`gain_resolvent`](verification/formal/Unified/Reconstruction.lean#L13) · [`step_deriv`](verification/formal/Unified/Rolle.lean#L58) · [`wr_zero_above`](verification/formal/Unified/Rolle.lean#L72) · [`enough_shifts`](verification/formal/Unified/Polynomial.lean#L94) · [`finite_test`](verification/formal/Unified/Sampling.lean#L55) · [`universal_iff`](verification/formal/Unified/Master.lean#L31)

<a id="sec-5-1"></a>

### 5.1  三维算例与线性重构

定理 4 给出等谱判据。还可以用它的证明恢复多项式系数。已知维数和迹，写成

<a id="eq-u9"></a>

$$
P(z)=z^d+z^{d-1}+\sum_{j=2}^d e_j z^{d-j}.
$$

每个最优值经式（17）给出 $R=P'(z)/P(z)$。条件 $P'(z)=R P(z)$ 对未知系数是线性的。真实概率谱给出一个解 $P$。任意另一解与 $P$ 的差 $H$ 若非零，次数至多为 $d-2$，且满足全部采样点上的 $H'P-HP'=0$。由正轴零点界得矛盾。这里未假定另一解也来自概率谱。

#### 由两个有理读数求三条谱线

令 $d=3$，先验依次为 $1/3,2/3$。假定记录到 $4/105,1/24$ 两个增益。由已知的 $a=1/3$ 计算

<a id="eq-u10"></a>

$$
(z_1,R_1)=\left(\frac23,\frac{107}{35}\right),\qquad (z_2,R_2)=\left(\frac16,\frac{13}{2}\right).
$$

将 $P(z)=z^3+z^2+e_2 z+e_3$ 代入，得到两条方程，形式为

<a id="eq-19"></a>

$$
(zR-1)e_2+R e_3=3z^2+2z-R(z^3+z^2). \tag{19}
$$

解得 $e_2=11/36$ 和 $e_3=1/36$。据此分解

<a id="eq-u11"></a>

$$
P(z)=\left(z+\frac12\right)\left(z+\frac13\right)\left(z+\frac16\right).
$$

因此原态的谱是 $(1/2,1/3,1/6)$，没有确定态的本征向量。

#### 精确判定与统计估计

$d-1$ 是充分的设置数。每个设置给出的数据是精确最优值。实际实验须另行估计这个最优值。先验彼此接近时线性方程可能病态，重根附近的谱恢复还会放大误差。上述推导不给出误差界或所需的制备次数。

**[Lean 4](verification/PROOFS.md#sec-5-1)**　[`polynomial_fits`](verification/formal/Unified/Reconstruction.lean#L59) · [`unique_reconstruction`](verification/formal/Unified/Reconstruction.lean#L70) · [`cubic_data`](verification/formal/Unified/Reconstruction.lean#L127) · [`cubic_equation_iff`](verification/formal/Unified/Reconstruction.lean#L109) · [`cubic_solution`](verification/formal/Unified/Reconstruction.lean#L115) · [`cubic_recovery`](verification/formal/Unified/Reconstruction.lean#L137)

<a id="sec-6"></a>

## 6  有限次混合熵测量

将待测态与独立制备的最大混合态按固定比例混合。令 $\Delta_i=p_i-a$，并记

<a id="eq-20"></a>

$$
\rho_r=r\rho+(1-r)u,\qquad m_i(r)=a+r\Delta_i,\qquad B_p(r)=E(\rho_r). \tag{20}
$$

因 $u$ 为标量矩阵，$m_i(r)$ 正是 $\rho_r$ 的本征值。制备这个混合态不需要知道 $\rho$ 的本征基。

<a id="thm-5"></a>

> **定理 5　混合判据。** 任取 $d-1$ 个不同的 $r\in(0,1]$。两态在这些比例下的熵亏损分别相等，当且仅当原态等谱。把熵亏损换成等先验增益，结论仍成立。

**证明。** $B_p$ 在 $[0,1]$ 上连续。$0\le r<1$ 时各 $m_i(r)>0$，故可逐项微分。由 $\sum_i\Delta_i=0$ 得 $B_p(0)=B'_p(0)=0$。在 $0<r<1$ 上有

<a id="eq-u12"></a>

$$
(\ln 2) B'_p(r)=\sum_i\Delta_i(\ln m_i(r)+1).
$$

<a id="eq-21"></a>

$$
(\ln 2) B''_p(r)=\sum_i\frac{\Delta_i^2}{m_i(r)},\qquad G_r(\rho)=r(1-r)(\ln 2)B''_p(r). \tag{21}
$$

令 $H=B_p-B_q$。将选定的零点排序，再添上 $H(0)=0$。由罗尔定理，在相邻零点之间得到 $d-1$ 个互异内点使 $H'=0$。添上 $H'(0)=0$ 后再用一次，得到 $d-1$ 个互异内点使 $H''=0$。端点 $1$ 只在第一次使用时可能出现，在那里只需连续。式（21）和定理 4 推出等谱。

对预测读数，在 $0<r\le1$ 上把式（20）代入式（5）得

<a id="eq-22"></a>

$$
G_{1/2}(\rho_r)=\frac{r}{2-r}\,G_{r/2}(\rho). \tag{22}
$$

系数严格为正，不同混合比例给出不同内点先验。由定理 4 得到预测增益判据。两套检验的逆向均由置换不变性成立。

**[Lean 4](verification/PROOFS.md#sec-6)**　[`Paper.T5`](verification/formal/Unified/Paper.lean#L133) · [`blend_spectrum`](verification/formal/Unified/Mixture.lean#L20) · [`slope_entropy`](verification/formal/Unified/Dilution.lean#L73) · [`curvature_entropy`](verification/formal/Unified/Dilution.lean#L85) · [`gain_curvature`](verification/formal/Unified/Dilution.lean#L97) · [`rolle_anchored`](verification/formal/Unified/Dilution.lean#L12) · [`entropy_samples`](verification/formal/Unified/EntropySamples.lean#L11) · [`dilution`](verification/formal/Unified/Law.lean#L30) · [`mixed_tests`](verification/formal/Unified/Mixture.lean#L72)

<a id="sec-6-1"></a>

### 6.1  两种守恒何时可以互推

设 $\Gamma$ 是一族历史，每条历史都是从实轴到密度矩阵的映射。若 $\rho,\tau\in\Gamma$，则要求每个固定 $r\in[0,1]$ 的逐时混合 $s\mapsto r\rho(s)+(1-r)\tau(s)$ 也在 $\Gamma$ 中。再设存在 $\tau\in\Gamma$ 和某个时刻 $s_0$ 使 $\tau(s_0)=u$。

<a id="thm-6"></a>

> **定理 6　全族等价。** 以下四项等价。（一）$G_{1/2}$ 在每条历史上恒定。（二）$E$ 在每条历史上恒定。（三）每条历史全程等谱。（四）固定第 3 节所述的任意群作用，对每个容许的 $\nu$，$C_\nu$ 在每条历史上恒定。常数可随历史而异。

#### 证明

由式（10），（三）推出（四）。在（四）中分别选定理 3 的两种权重，即得（一）、（二）。反向令 $T$ 为两标量之一。二者的唯一零点都是 $u$。对增益用式（3）。对熵亏损，非均匀谱在每个内点的增益为正，式（14）的积分严格为正。

若 $T$ 在每条历史上恒定，则 $T(\tau(s))=T(\tau(s_0))=0$，故 $\tau(s)=u$ 对所有 $s$ 成立。于是对任意 $\rho\in\Gamma$ 和任意两时刻 $s_1,s_2$，混合封闭性与全族守恒给出

<a id="eq-23"></a>

$$
T(r\rho(s_1)+(1-r)u)=T(r\rho(s_2)+(1-r)u). \tag{23}
$$

取 $r_j=j/d$，$1\le j\le d-1$。这些互异内点对两种 $T$ 都适用，定理 5 给出（三）。$d=1$ 时无需采样。

#### 量词的作用

无需可微性。这里全族守恒覆盖了混合历史。第四项要求各测度分别守恒。单个固定测度一般不足，例如零测度的总量恒为零。第 11 节将区分哪些比较是必要的，哪些可以用更弱的制备条件获得。

**[Lean 4](verification/PROOFS.md#sec-6-1)**　[`Paper.T6`](verification/formal/Unified/Paper.lean#L147) · [`sampling_grid`](verification/formal/Unified/Family.lean#L15) · [`white_prediction`](verification/formal/Unified/Family.lean#L46) · [`white_entropy`](verification/formal/Unified/Family.lean#L61) · [`white_path`](verification/formal/Unified/Family.lean#L69) · [`convex_family_equivalence`](verification/formal/Unified/Family.lean#L88) · [`family_total_iff`](verification/formal/Unified/Correspondence.lean#L74)

<a id="sec-7"></a>

## 7  从实际准备条件推出统一守恒

现在从制备与演化条件出发推导守恒，不把任何一个标量恒定作为前提。本节采用文献 [\[2\]](#ref-2) 的最低谱层定理，展开其证明中与统一理论有关的步骤。

#### 历史和实际态域

令 $\mathcal A$ 是实际可制备的整态集合，$\Gamma$ 是全实轴上的可微历史族。每一切片属于 $\mathcal A$，每个实际态都是某条历史的零时刻切片。历史族对固定概率的逐时混合封闭。若任意两条历史（可为同一条）在两个时刻经过同一整态，则这两个时刻的瞬时导数相同。

#### 最低重叠的可逼近性

要求 $\mathcal A$ 含至少一个正定态。对每个满秩且非均匀的 $A\in\mathcal A$，每个 $\varepsilon>0$，都存在 $W\in\mathcal A$ 满足

<a id="eq-24"></a>

$$
\operatorname{Tr}(AW)\le\lambda_{\min}(A)+\varepsilon. \tag{24}
$$

对任意态 $W$，左边是本征值的凸组合，故不低于最小值。因此式（24）指定了下确界，允许不取到。等价地，同一个 $W$ 须同时满足每个 $i$ 的上界 $\operatorname{Tr}(AW)\le\lambda_i(A)+\varepsilon$。这正是 [\[2\]](#ref-2) 的形式化条件。

<a id="thm-7"></a>

> **定理 7　统一守恒定理。** 在上述条件下，每条历史严格等谱。对任意紧 Hausdorff 群的连续幺正表示 $U$、定义 3 中任意固定测度 $\nu$ 和任意两时刻，有

<a id="eq-25"></a>

$$
C_\nu(\rho(s_1),U)=C_\nu(\rho(s_2),U). \tag{25}
$$

这是一组充分条件，无须先假定 $u$ 实际可达或动力学幺正。由定理 3，等先验增益和熵亏损同时守恒。证明见第 7.1–7.2 节。

**[Lean 4](verification/PROOFS.md#sec-7)**　[`Paper.T7`](verification/formal/Unified/Paper.lean#L159) · [`nonscalar_iff`](verification/formal/Unified/MinimumOverlap.lean#L26) · [`bottom_le`](verification/formal/Unified/MinimumOverlap.lean#L17) · [`minimum_iff`](verification/formal/Unified/MinimumOverlap.lean#L49) · [`minimum_glb`](verification/formal/Unified/MinimumOverlap.lean#L62) · [`law_from_full_rank`](verification/formal/SymmetryOrderLaw/FullRank.lean#L69) · [`conservation_from_overlap`](verification/formal/Unified/MinimumOverlap.lean#L84)

<a id="sec-7-1"></a>

### 7.1  从混合一致性到最低谱投影

#### 共同的线性演化

在厄米矩阵实空间取内积 $\langle A,B\rangle=\operatorname{Tr}(AB)$。每个实际态的瞬时导数唯一，逐时混合再求导表明此映射保持凸组合。若 $\sum_i c_iA_i=0$ 为实际态间的非平凡实线性关系，取迹得 $\sum_i c_i=0$。将正负系数分开、各自归一，得到同一态的两种凸分解。对应的导数混合必相同，故导数满足原线性关系。

差商的极限仍在实际态的有限维张成空间中。故存在共同实线性算子 $L$ 使 $\dot\rho=L\rho$。由解的唯一性，初态 $A$ 的轨道为 $e^{sL}A$。每个实数 $s$ 的流将 $\mathcal A$ 映入自身，由连续性也保持其紧凸闭包 $K_0$。

#### 最低面上的最小范数点

混入任意小比例的正定实际态，满秩实际态在 $K_0$ 中稠密。故对任意 $B\in K_0$ 及任一密度矩阵 $Y$，

<a id="eq-26"></a>

$$
\exists W\in K_0,\qquad \langle B,W-Y\rangle\le0. \tag{26}
$$

确实，沿满秩逼近序列 $B_n$ 用式（24）与 $\lambda_{\min}(B_n)\le\langle B_n,Y\rangle$，令误差趋零并取相应 $W_n$ 的收敛子列。均匀态自动满足比较。固定 $A\in K_0$，取最低谱投影 $P$ 与 $Y=P/\operatorname{Tr}P$。式（26）给出非空面 $F=\{X\in K_0:\langle A,X-Y\rangle=0\}$。在面上，高于最低值的谱权重均为零，故 $\operatorname{Tr}(PX)=1$，即 $\langle Y,X-Y\rangle=0$。

在 $F$ 上取范数最小的 $Z$。对 $B=(1-e)A+eZ$ 用式（26），$0<e<1$。因 $\langle A,W_e-Y\rangle\ge0$，有 $\langle Z,W_e-Y\rangle\le0$。令 $e\to0$，取子列极限 $W\in F$。沿线段 $ZW$ 对范数平方取右导数得 $\langle Z,W-Z\rangle\ge0$。相减得 $\|Z-Y\|^2=\langle Z,Z-Y\rangle\le0$，故 $Y=Z\in K_0$。

**[Lean 4](verification/PROOFS.md#sec-7-1)**　[`HistoryData.generator`](verification/formal/SymmetryOrderLaw/Mixing.lean#L113) · [`HistoryData.flow`](verification/formal/SymmetryOrderLaw/Histories.lean#L56) · [`full_rank_dense`](verification/formal/SymmetryOrderLaw/FullRank.lean#L27) · [`closure_trials`](verification/formal/SymmetryOrderLaw/Approximation.lean#L28) · [`beats_of_dense`](verification/formal/SymmetryOrderLaw/Minimum.lean#L97) · [`minimum_layer`](verification/formal/SymmetryOrderLaw/Minimum.lean#L77) · [`recover_face`](verification/formal/SymmetryOrderLaw/Density.lean#L144)

<a id="sec-7-2"></a>

### 7.2  逐层恢复与零漂移

#### 把任意一层变成最低层

按本征值递增归纳。若 $b<\lambda$ 的各层规范投影态 $P_b/\operatorname{Tr}P_b$ 已在 $K_0$ 内，令

<a id="eq-27"></a>

$$
A'=A+\sum_{b<\lambda}(\lambda+1-b)P_b. \tag{27}
$$

除以迹即为已知态的凸组合，属于 $K_0$。归一化前，低层的本征值都升为 $\lambda+1$，故目标层成为最低层。第 7.1 节给出 $P_\lambda/\operatorname{Tr}P_\lambda\in K_0$。归纳覆盖所有不同谱值。

#### 冻结投影，利用双侧极值

固定时刻 $s_0$，取 $A=\rho(s_0)$，冻结投影 $P=P_\lambda$。令 $w=\operatorname{Tr}(PA)$。若 $0<w<1$，由谱分解可写 $A=wY+(1-w)Z$，其中 $Y=P/\operatorname{Tr}P$，$Z$ 是其余层的归一化混合。两态都在 $K_0$ 中。

函数 $\operatorname{Tr}(P e^{sL}Y)$ 和 $\operatorname{Tr}(P e^{sL}Z)$ 的值在 $[0,1]$ 内，在 $s=0$ 分别取到 1 和 0。故两导数皆为零。由 $L$ 的线性推出式（28）。若 $w=0$ 或 $1$，对原历史直接用极值条件即可。

<a id="eq-28"></a>

$$
\operatorname{Tr}(P_\lambda(s_0)\dot\rho(s_0))=0\quad\forall s_0\in\mathbb R,\ \forall\lambda\in\operatorname{spec}\rho(s_0). \tag{28}
$$

#### 幂迹与重数

对每个正整数 $k$，乘积求导与迹的循环性给出（取 $\lambda^0=1$）

<a id="eq-29"></a>

$$
\frac{d}{ds}\operatorname{Tr}(\rho^k)=k\sum_\lambda\lambda^{k-1}\operatorname{Tr}(P_\lambda\dot\rho). \tag{29}
$$

各幂迹恒定，零次幂的迹为 $d$。在两时刻谱的并集上插值各谱值的示性函数并取迹，得到相同重数。反向，等谱使式（29）为零。因 $k-1$ 遍历所有非负整数，在每个时刻插值即可分离各项而得式（28）。式（10）完成定理 7 的证明。对任一可微态历史，式（28）也等价于所有容许测度的总量守恒，逆向用定理 4。

**[Lean 4](verification/PROOFS.md#sec-7-2)**　[`raised_ray`](verification/formal/SymmetryOrderLaw/Lowest.lean#L41) · [`all_layers`](verification/formal/SymmetryOrderLaw/Lowest.lean#L142) · [`pairs_from_minimum`](verification/formal/SymmetryOrderLaw/Recovery.lean#L106) · [`branch_rate_zero`](verification/formal/SymmetryOrderLaw/Branches.lean#L41) · [`block_power_rate`](verification/formal/Unified/MinimumOverlap.lean#L76) · [`drift_iff_spectrum`](verification/formal/SymmetryOrderLaw/Equivalence.lean#L91) · [`drift_iff_every_total`](verification/formal/Unified/Correspondence.lean#L98)

<a id="sec-8"></a>

## 8  尺度称序和的有限判据

文献 [\[1\]](#ref-1) 的式（2）还引入以非负尺度 $c$ 标记的另一种称序和。对概率谱 $p$，记

<a id="eq-30"></a>

$$
F_c(p)=\sum_{i=1}^d\frac{p_i^2}{1+c p_i^2},\qquad F_0(p)=\operatorname{Tr}(\rho^2). \tag{30}
$$

由定理 7，满足实际准备条件时，任一固定尺度的总量都守恒。下面给出一个反向的有限判据。

<a id="thm-8"></a>

> **定理 8　尺度判据。** 任意固定 $d-1$ 个互异正尺度。两态等谱，当且仅当纯度相同且所选尺度上的 $F_c$ 分别相同。该检验与定理 4 的有限先验检验等价。

**证明。** 设 $P_2(z)=\prod_i(z+p_i^2)$，对 $q$ 类似定义 $Q_2$。相同纯度意味着两多项式的次高项系数相同。对正尺度，直接通分得到

<a id="eq-31"></a>

$$
\frac{1}{p_i^2+c^{-1}}=c-c^2\frac{p_i^2}{1+c p_i^2}. \tag{31}
$$

对 $i$ 求和可知 $P_2'(1/c)/P_2(1/c)=dc-c^2 F_c(p)$。于是 $d-1$ 个不同正平移处的对数导数分别相同。两多项式首一，次高项系数相同。若 $P_2-Q_2$ 非零，其次数至多为 $d-2$。$Q_2$ 系数非负，由式（18）得 $P_2=Q_2$。平方谱相同，非负性允许逐个取平方根。逆向由式（30）直接成立。

#### 各检验需要的数据

先验检验改变制备概率和标签。混合检验固定评分规则，改变输入态。尺度检验改变非线性谱函数，同时单独测量纯度。等谱是这些精确检验的共同结论。不同读数的单位、归一化和实验成本仍可不同。

**[Lean 4](verification/PROOFS.md#sec-8)**　[`Paper.T8`](verification/formal/Unified/Paper.lean#L179) · [`purity_zero_scale`](verification/formal/Unified/Endpoints.lean#L51) · [`scale_resolvent`](verification/formal/Unified/Scales.lean#L9) · [`enough_shifts`](verification/formal/Unified/Polynomial.lean#L94) · [`scale_test`](verification/formal/Unified/Scales.lean#L21) · [`scales_iff_priors`](verification/formal/Unified/Scales.lean#L62)

<a id="sec-8-1"></a>

### 8.1  从完整尺度曲线恢复熵亏损

令 $F_c(u)=d a^2/(1+c a^2)$。从 [\[1\]](#ref-1) 的尺度总量也可恢复 [\[2\]](#ref-2) 的熵亏损。

<a id="thm-9"></a>

> **定理 9　尺度积分。** 对任意概率谱，下式绝对收敛，且与式（14）给出相同总量。

<a id="eq-32"></a>

$$
E(\rho)=-\frac{1}{2\pi\ln 2}\int_0^\infty\frac{\ln c}{\sqrt c}\big[F_c(\rho)-F_c(u)\big]\,dc. \tag{32}
$$

**证明。** 先令 $L(y)=\ln y/(1+y^2)$。在 $(0,1]$ 上，$|L(y)|\le|\ln y|$ 可积。对尾端换元 $y=1/z$，得 $L(1/z)/z^2=-L(z)$。故正轴上的积分绝对收敛且恰为零。另有 $\int_0^\infty (1+y^2)^{-1}\,dy=\pi/2$。

对 $x>0$ 令 $y=vx$，则

<a id="eq-33"></a>

$$
\int_0^\infty\frac{x^2\ln v}{1+v^2 x^2}\,dv=x\int_0^\infty\frac{\ln y-\ln x}{1+y^2}\,dy=-\frac{\pi}{2}x\ln x. \tag{33}
$$

当 $x=0$ 时，两边均为零。对谱值求和并减去均匀谱的相应结果，得到

<a id="eq-u13"></a>

$$
\int_0^\infty \ln v\,[F_{v^2}(\rho)-F_{v^2}(u)]\,dv=-\frac{\pi}{2}(\ln 2)E(\rho).
$$

现在令 $c=v^2$，则 $(\ln c)\,dc/\sqrt c=4\ln v\,dv$，正好得到式（32）。

#### 为何这里仅统一总量

权重在 $c=1$ 变号。[\[1\]](#ref-1) 的尺度称分量为 $\|P Y_c(\rho)\|_2^2$，$P$ 表示群平均，$Y_c(\rho)=\rho(I+c\rho^2)^{-1/2}$。下标 2 表示希尔伯特–施密特范数。取第 3.1 节 $\theta=\pi/2$ 的纯态，则 $P\rho=u$。取 $c=1$，有 $Y_1=\rho/\sqrt2$，故该分量为 $\operatorname{Tr}(u^2)/2=1/4$，而 $F_1(u)=2/5$。因此不能用平均态的尺度总量代替它。

**[Lean 4](verification/PROOFS.md#sec-8-1)**　[`Paper.T9`](verification/formal/Unified/Paper.lean#L197) · [`uniform_scale`](verification/formal/Unified/Endpoints.lean#L57) · [`logMoment_zero`](verification/formal/Unified/ScaleIntegral.lean#L46) · [`scale_atom_integral`](verification/formal/Unified/ScaleIntegral.lean#L55) · [`scale_entropy`](verification/formal/Unified/ScaleIntegral.lean#L96) · [`scale_transform`](verification/formal/Unified/ScaleIntegral.lean#L118) · [`scale_counterexample`](verification/formal/Unified/ScaleSplit.lean#L89)

<a id="sec-9"></a>

## 9  保单位通道下的单输入判据

对每个时刻都掌握全部混合实验，是从单标量守恒推出等谱的一条途径。若已知两个时刻由同维保单位量子通道联系，则只需比较这两个时刻的一项读数。

<a id="thm-10"></a>

> **定理 10　单输入判据。** 设 $\Phi$ 完全正、保迹且 $\Phi(I)=I$。令 $p,q$ 为 $\rho,\Phi(\rho)$ 的谱。固定任意 $0<t<1$，则

<a id="eq-34"></a>

$$
G_t(q)=G_t(p)\ \Longleftrightarrow\ E(q)=E(p)\ \Longleftrightarrow\ q\sim p. \tag{34}
$$

这里 $q\sim p$ 表示两个向量只相差一个置换。

**证明。** 取输入和输出本征基 $v_j,w_i$ 与 Kraus 算子 $K_\alpha$ [\[9\]](#ref-9)。令 $T_{ij}=\sum_\alpha|\langle w_i,K_\alpha v_j\rangle|^2$。由保迹和保单位，$T$ 的各列、各行之和均为 1，且 $q=Tp$。这就是双随机混合 [\[7\]](#ref-7)。

记 $m(x)=tx+(1-t)a$，$g(x)=t(1-t)(x-a)^2/m(x)$。对 $x,y\ge0$，直接微分得 $g'(y)=(1-t)(1-a^2/m(y)^2)$，并有精确余项

<a id="eq-35"></a>

$$
g(x)-g(y)-g'(y)(x-y)=\frac{t(1-t)a^2(x-y)^2}{m(x)m(y)^2}. \tag{35}
$$

令 $x=p_j,y=q_i$，乘 $T_{ij}$ 求和。线性项因 $q=Tp$ 按行抵消。余项非负，故 $G_t(p)\ge G_t(q)$，取等当且仅当 $T_{ij}>0$ 蕴含 $p_j=q_i$。此时，固定任意实数 $b$，从 $p_j=b$ 的列流出的权重恰为 $q_i=b$ 的行接收的权重。每行每列的和为 1，故两边的重数相等。

若不等谱，每个内点先验都严格下降，式（14）推出熵亏损严格下降。等谱则两者均不变。仅知某一输入等谱不能认定通道幺正，例如完全去相干通道保持所有对角态。

**[Lean 4](verification/PROOFS.md#sec-9)**　[`Paper.T10`](verification/formal/Unified/Paper.lean#L208) · [`representation`](verification/formal/SymmetryOrder/Quantum/Choi.lean#L63) · [`transition_doubly`](verification/formal/SymmetryOrder/Core.lean#L656) · [`atom_hasDerivAt`](verification/formal/Unified/OneInput.lean#L11) · [`remainder`](verification/formal/Unified/Strict.lean#L20) · [`transfer_remainder`](verification/formal/Unified/OneInput.lean#L26) · [`transition_equality`](verification/formal/Unified/OneInput.lean#L50) · [`unital_spectrum`](verification/formal/Unified/OneInput.lean#L86)

<a id="sec-9-1"></a>

### 9.1  同一通道的三态判据

现在只要求同维通道 $\Phi$ 完全正且保迹。按 [\[1\]](#ref-1) 的式（5），在固定基中选取三个输入，其中 $p$ 为各项互异的概率向量。$d=1$ 时三者重合。

<a id="eq-36"></a>

$$
u,\qquad D=\operatorname{diag}(p),\qquad |+\rangle\langle+|,\quad |+\rangle=d^{-1/2}\sum_j|j\rangle. \tag{36}
$$

这组输入与量子门表征中利用非简并态和相干态的思路相关 [\[8\]](#ref-8)。此处观测的是通道前后各态的标量，不指定目标幺正矩阵。

<a id="thm-11"></a>

> **定理 11　三态判据。** 固定 $0\le c\le4/3$。下列三个测试中，任一个在三个输入态上分别成立，都等价于存在同一个幺正矩阵 $V$，使所有 $X$ 满足 $\Phi(X)=VXV^\dagger$。三个测试分别是保持 $E$、保持 $G_{1/2}$ 和保持 $F_c$。

**证明。** 保持 $E$ 或 $G_{1/2}$ 时，由唯一零点知 $\Phi(u)=u$，故通道保单位。定理 10 推出另两态等谱。将 $D$ 的输入和输出谱按相同顺序排列。由式（35）加权求和后的增益取等条件，$T_{ij}>0$ 只能发生在 $p_i=p_j$ 时。互异性与行和条件给出 $T=I$。

将输出基转回输入基。每个非对角元的模平方之和为零，故每个 Kraus 算子都对角。又因叠加态的输出为向量 $K_\alpha|+\rangle$ 的外积之和且总秩为一，所有 $K_\alpha|+\rangle$ 共线。$|+\rangle$ 各分量非零，故 $K_\alpha=b_\alpha H$。保迹给出 $(\sum_\alpha |b_\alpha|^2)H^\dagger H=I$，归一化并恢复输出基即得幺正共轭。

尺度测试的充分性由 [\[1\]](#ref-1) 在同一区间的三态定理给出。逆向由幺正共轭保持全部谱函数得到。三个输入必须经过同一通道。

**[Lean 4](verification/PROOFS.md#sec-9-1)**　[`Paper.T11`](verification/formal/Unified/Paper.lean#L224) · [`entropy_white`](verification/formal/Unified/Channels.lean#L82) · [`entropy_criterion`](verification/formal/Unified/Probes.lean#L30) · [`criterion`](verification/formal/SymmetryOrder/Prediction/ThreeStates.lean#L28) · [`three_iff`](verification/formal/SymmetryOrder/Quantum/Exact.lean#L109) · [`three_tests`](verification/formal/Unified/Master.lean#L86)

<a id="sec-10"></a>

## 10  三维中的两个精确反例

#### 反例 1　熵亏损相同，预测增益不同

取对角态，谱为 $p=(1/6,1/6,2/3)$ 与 $q=(1/18,4/9,1/2)$。通分为 18 后，分子分别为 $(3,3,12)$ 和 $(1,8,9)$。由 $3^6\cdot12^{12}=8^8\cdot9^9$，两熵相等。展开 $p$ 的熵得 $\log_2 3-1/3$ 比特，故

<a id="eq-37"></a>

$$
E(p)=E(q)=\frac13,\qquad G_{1/2}(p)=\frac19,\qquad G_{1/2}(q)=\frac{13}{105}. \tag{37}
$$

#### 反例 2　预测增益相同，熵亏损不同

取 $x=(1/9,1/9,7/9)$ 与 $y=(0,1/2,1/2)$。两者以自然对数计的熵为 $\ln9-(7/9)\ln7$ 和 $\ln2$。由于 $9^9<2^9\cdot7^7$，有

<a id="eq-38"></a>

$$
G_{1/2}(x)=G_{1/2}(y)=\frac15,\qquad E(y)<E(x). \tag{38}
$$

![两组反例的增益密度曲线](figures/separation.svg)

*图 2　纵轴为 $G_t/t$。左图面积相等、中点值不同，右图中点值相等、面积不同。端点取连续延拓，谱 $y$ 在 $t=1$ 处给出 $1/3$。*

这两组反例只比较两个态，不能用来反驳定理 6 的全族等价命题。二维时，定理 4 和定理 5 各只需一个设置，在后者取 $r=1$ 即可。

**[Lean 4](verification/PROOFS.md#sec-10)**　[`Examples.integer_checks`](verification/formal/Unified/ExactExamples.lean#L26) · [`Examples.common_third`](verification/formal/Unified/ExactExamples.lean#L11) · [`Examples.same_bits_different_gain`](verification/formal/Unified/Examples.lean#L23) · [`Examples.same_gain_different_bits`](verification/formal/Unified/Examples.lean#L48) · [`Examples.matrix_separations`](verification/formal/Unified/ExactExamples.lean#L40)

<a id="sec-11"></a>

## 11  去掉制备假设后，什么仍然成立

以下各节只假设历史 $\rho:\mathbb R\to\mathcal D_d$ 取值于固定维数的密度矩阵。记 $G=G_{1/2}$，$E=\log_2d-S_{\mathrm{vN}}$。写 $X\sim Y$ 表示等谱，$I(\Gamma)$ 表示每条历史各自等谱。为避免混淆，记

<a id="eq-39"></a>

$$
K_F(\Gamma)\iff\forall\rho\in\Gamma\ \forall s,t,\quad F(\rho(s))=F(\rho(t)). \tag{39}
$$

<a id="thm-12"></a>

> **定理 12　无条件互推的维数界。** 任取一个方向 $F\to H$，其中 $(F,H)=(G,E)$ 或 $(E,G)$。对所有 $\Gamma$ 成立 $K_F(\Gamma)\Rightarrow K_H(\Gamma)$ 的充要条件是 $d\le2$。此时两者均等价于 $I(\Gamma)$。

**证明。** $d=1$ 只有一个态。$d=2$ 在定理 5 中只需 $r=1$。三维时可在式（37）或（38）的两个态之间跳变。第 11.8–11.9 节在所有 $d\ge3$ 中给出满秩解析反例，因而也排除了只加光滑性的补救。

#### 互推与等谱的差别

任意维数下，$I(\Gamma)$ 始终等价于对每个容许的 $\nu$ 都有 $K_{C_\nu}(\Gamma)$。对每一对时刻应用定理 4 即可。相反，逻辑等价 $K_G\Leftrightarrow K_E$ 允许两者都假。即使两者都真，也未必等谱，见定理 24。

因此，“最弱”须说明保证的对象。对固定历史族、其每个子族、以及服从某种端点限制的所有历史族，答案不同。

**[Lean 4](verification/PROOFS.md#sec-11)**　[`Paper.T12`](verification/formal/Unified/PaperExtension.lean#L24) · [`dimension_iff`](verification/formal/Unified/Threshold.lean#L134) · [`small_family`](verification/formal/Unified/Threshold.lean#L38) · [`all_measures`](verification/formal/Unified/Comparison.lean#L113) · [`separate_failures`](verification/formal/Unified/Threshold.lean#L108)

<a id="sec-11-1"></a>

### 11.1  把守恒写成有限个谱差的平衡

<a id="def-4"></a>

#### 定义 4　共同网格与平衡

对两态 $X,Y$，记其概率谱为 $p,q$。把两谱中不同的数与 $0,1$ 合并并严格递增排列，得到 $x_0<\cdots<x_{n+1}$。也可用包含两谱的任一非负严格递增网格。记 $v_+=\max(v,0)$，置

<a id="eq-40"></a>

$$
H_p(x)=\sum_i(p_i-x)_+,\qquad D_j=H_p(x_j)-H_q(x_j). \tag{40}
$$

对标量函数 $f$，用相邻节点的割线斜率定义权重。下式中 $0\le i\le n$，$1\le j\le n$。

<a id="eq-41"></a>

$$
m_i^f=\frac{f(x_{i+1})-f(x_i)}{x_{i+1}-x_i},\qquad w_j^f=m_j^f-m_{j-1}^f. \tag{41}
$$

取 $f_G(x)=(x-a)^2/[2(x+a)]$，$f_E(x)=x\ln x$，约定 $f_E(0)=0$。对 $F=G,E$，称 $(X,Y)$ 满足 $B_F$，若

<a id="eq-42"></a>

$$
\sum_{j=1}^n w_j^{f_F}(D_j)_+=\sum_{j=1}^n w_j^{f_F}(-D_j)_+. \tag{42}
$$

#### 两套权重均为正

$f_G$ 在 $x<y$ 间的割线斜率为 $1/2-2a^2/[(x+a)(y+a)]$，连续两个区间的斜率严格递增。$f_E$ 在正轴上严格凸。若首点为零，首段斜率为 $\ln x_1$，仍小于下一段斜率。这一步无须在零点求导。

式（42）比较同一组谱差在正、负两侧的加权总和。定理 13 说明它的真值与所选的共同网格无关。

**[Lean 4](verification/PROOFS.md#sec-11-1)**　[`Paper.D4`](verification/formal/Unified/PaperExtension.lean#L28) · [`exists_grid`](verification/formal/Unified/Interpolation.lean#L22) · [`gain_secant`](verification/formal/Unified/Balance.lean#L20) · [`gain_bend`](verification/formal/Unified/Balance.lean#L31) · [`log_bend`](verification/formal/Unified/Balance.lean#L13) · [`interpolation`](verification/formal/Unified/Interpolation.lean#L78)

<a id="sec-11-2"></a>

### 11.2  精确分解与谱的可比较性

<a id="thm-13"></a>

> **定理 13　平衡判据。** 写 $\Delta F=F(X)-F(Y)$。在定义 4 的任意共同网格上有

<a id="eq-43"></a>

$$
\Delta G=\sum_j w_j^{f_G}D_j,\qquad (\ln 2)\Delta E=\sum_j w_j^{f_E}D_j. \tag{43}
$$

故 $B_F(X,Y)\iff F(X)=F(Y)$。全部内点的 $D_j$ 同时为零，当且仅当 $X\sim Y$。若所有 $D_j$ 同号或为零，则任一平衡都等价于等谱。

#### 证明

对任意节点值函数 $f$，下面的折线在首点取值正确，在第 $i$ 段的斜率由望远镜求和等于 $m_i^f$，所以在每个节点 $x$ 有

<a id="eq-44"></a>

$$
f(x)=f(x_0)+m_0^f(x-x_0)+\sum_{j=1}^n w_j^f(x-x_j)_+. \tag{44}
$$

分别对 $p,q$ 求和再相减。维数与迹相同，前两项抵消。代入两个 $f$ 得式（43）。若每个 $D_j$ 都消失，则任意 $f$ 的两谱和相同。依次取各节点的示性函数就恢复所有重数。逆向由置换不变性成立。最后一项结论来自权重严格为正。

#### 不依赖混合的充分条件

称 $X\succeq Y$ 若对所有实数 $x$ 都有 $H_p(x)\ge H_q(x)$。两函数在相邻节点间均为仿射，且在网格外相同。故可比较性只需有限次检查。这也等价于对每个实值凸函数 $f$ 都有 $\sum_i f(p_i)\ge\sum_i f(q_i)$。正向在式（44）中用 $w_j^f\ge0$，反向取 $f(z)=(z-x)_+$ 即得。若每条历史上的任意两态均可比较，则两种守恒都等价于等谱。不可比较时应检查实际抵消，不能只看符号。

**[Lean 4](verification/PROOFS.md#sec-11-2)**　[`Paper.T13`](verification/formal/Unified/PaperExtension.lean#L33) · [`deltas`](verification/formal/Unified/Balance.lean#L77) · [`cancel_iff`](verification/formal/Unified/Balance.lean#L50) · [`balances`](verification/formal/Unified/Balance.lean#L88) · [`all_cuts`](verification/formal/Unified/Balance.lean#L96) · [`ordered_test`](verification/formal/Unified/Balance.lean#L114) · [`finite_order`](verification/formal/Unified/FiniteOrder.lean#L30) · [`convex_order`](verification/formal/Unified/FiniteOrder.lean#L34)

<a id="sec-11-3"></a>

### 11.3  三种量词下的最弱条件

固定方向 $F\to H$。记 $W_F(\Gamma)$ 为“存在一条属于 $\Gamma$ 的历史及其两个时刻，使相应的 $B_F$ 不成立”。记 $J(\Gamma)$ 为 $K_F(\Gamma)\Rightarrow K_H(\Gamma)$。

<a id="thm-14"></a>

> **定理 14　必要且充分的检验。** 对固定族与对子族分别有

<a id="eq-45"></a>

$$
J(\Gamma)\iff\big(W_H(\Gamma)\Rightarrow W_F(\Gamma)\big), \tag{45}
$$

<a id="eq-46"></a>

$$
(\forall\Lambda\subseteq\Gamma,\ J(\Lambda))\iff\forall\rho\in\Gamma,\ J(\{\rho\}). \tag{46}
$$

若只规定同一条历史上的每对态必须属于某自反、对称关系 $R$，则保证所有此类历史族都满足 $J$ 的最大关系为

<a id="eq-47"></a>

$$
R_{F\to H}=\{(X,Y):B_F(X,Y)\Rightarrow B_H(X,Y)\}. \tag{47}
$$

**证明。** 定理 13 给出 $W_F=\neg K_F$，逆否即得式（45）。式（46）的必要性取单元素族，充分性逐条使用前提。式（47）显然充分。若 $R$ 多允许一对 $X,Y$，取 $\rho(0)=X$，其余时刻为 $Y$。自反与对称保证全部端点合法，源读数恒定而目标读数变化，矛盾。这里允许跳变。

双向保证在式（47）中取两个关系的交。对固定族，两个失衡见证可以来自不同历史。把第 10 节两个跳变放在一起，两种全族守恒都假，互推却为真。式（45）是精确的逻辑边界，若希望从制备结构直接作判断，还需下面的充分条件。只允许连续历史时改用第 13.7–13.8 节。

**[Lean 4](verification/PROOFS.md#sec-11-3)**　[`Paper.T14`](verification/formal/Unified/PaperExtension.lean#L40) · [`family_both`](verification/formal/Unified/Sharp.lean#L49) · [`every_subfamily`](verification/formal/Unified/Sharp.lean#L63) · [`allowed_iff`](verification/formal/Unified/Sharp.lean#L77) · [`jump_read`](verification/formal/Unified/Sharp.lean#L123) · [`largest`](verification/formal/Unified/Sharp.lean#L134)

<a id="sec-11-4"></a>

### 11.4  跨历史的有限次比较

记 $D_rX=rX+(1-r)u$，$0<r\le1$。把所有密度矩阵作为顶点。若两态在同一条允许历史上出现，或者它们等谱，就连一条无向边。允许有限条边首尾相接，也允许零步。记所得等价关系为 $\simeq_\Gamma$。

<a id="def-5"></a>

#### 定义 5　可用的比较比例

对同一历史上的两态 $X,Y$ 定义

<a id="eq-48"></a>

$$
A_\Gamma(X,Y)=\{r\in(0,1]:D_rX\simeq_\Gamma D_rY\}. \tag{48}
$$

称检验完备，若每一对这样的态或者可比较，或者 $A_\Gamma(X,Y)$ 至少含 $d-1$ 个不同的数。允许每对态各选自己的比例和连接方式。比例 1 总是可用。

<a id="thm-15"></a>

> **定理 15　有限比较。** 检验完备即有 $K_G(\Gamma)\Leftrightarrow I(\Gamma)\Leftrightarrow K_E(\Gamma)$。还可以只在“每条碰到 $u$ 的历史恒为 $u$”这一前提成立时要求检验完备。

**证明。** 假定 $K_F$。同一历史上的边保持 $F$，等谱边也保持 $F$，故沿任意有限链都保持 $F$。可比较的端点用定理 13。其余端点在式（48）的各比例下读数相同，定理 5 还原其原谱。等谱推出两个守恒律。条件版本由 $F(X)=0\iff X=u$ 得到。

该检验只比较端点，不要求整条混合历史在族中，也不要求 $u$ 是可制备的态。

**[Lean 4](verification/PROOFS.md#sec-11-4)**　[`Paper.D5`](verification/formal/Unified/PaperExtension.lean#L48) · [`Paper.T15`](verification/formal/Unified/PaperExtension.lean#L54) · [`linked_value`](verification/formal/Unified/Connections.lean#L18) · [`connected_tests`](verification/formal/Unified/Connections.lean#L39) · [`mixed_tests`](verification/formal/Unified/Mixture.lean#L72)

<a id="sec-11-5"></a>

### 11.5  一次收缩何时足够

#### 逐对选取收缩比例

取关系 $L$，它包含所有同一历史上的端点对，且包含于 $\simeq_\Gamma$。只对 $L$ 中不可比较的每一对态，要求存在某个 $0<s<1$ 使

<a id="eq-49"></a>

$$
(X,Y)\in L\quad\Longrightarrow\quad (D_sX,D_sY)\in L. \tag{49}
$$

这足以推出定理 15 的完备性。事实上，在混合后的谱上有

<a id="eq-50"></a>

$$
H_{D_r p}(rx+(1-r)a)=rH_p(x),\qquad D_sD_r=D_{sr}. \tag{50}
$$

每一项的正部都按 $r$ 缩放，故不可比较性保持。反复应用式（49），得到严格递减的 $1,s_1,s_1s_2,\ldots$。有限归纳产生所需的 $d-1$ 个比例，每一对所得端点仍在 $L$ 中。无须无限次制备，也无须假定这些乘积收敛到零。

#### 与原假设的关系

若存在固定 $0<s<1$ 使 $D_s\rho\in\Gamma$ 对每条 $\rho\in\Gamma$ 成立，取 $L$ 为同历史端点关系即可。这只用一个可重复操作。它既不要求任意历史之间可以混合，也不需要访问 $u$。

在定理 6 的假设下，若经过 $u$ 的历史均恒为 $u$，族中就有常值历史 $u$。与它取中点，得到上述操作。因此原假设推出定理 15 的条件版本。若尚未证明经过 $u$ 的历史恒定，不能直接把它当作常值历史。

**[Lean 4](verification/PROOFS.md#sec-11-5)**　[`scaled_cut`](verification/formal/Unified/Connections.lean#L79) · [`dominates_reflect`](verification/formal/Unified/Connections.lean#L88) · [`descending`](verification/formal/Unified/Adaptive.lean#L26) · [`adaptive_complete`](verification/formal/Unified/Adaptive.lean#L61) · [`one_step_iff`](verification/formal/Unified/Adaptive.lean#L82) · [`original_implies`](verification/formal/Unified/Adaptive.lean#L92) · [`stationary_iff`](verification/formal/Unified/Adaptive.lean#L102)

<a id="sec-11-6"></a>

### 11.6  只在两个时刻逼近

<a id="def-6"></a>

#### 定义 6　两时刻混合与极限访问

在通常矩阵拓扑中取闭包。写 $P_{st}$ 为同一条历史在指定时刻 $s,t$ 的所有可能取值对，$V$ 为全部可见态，亦即

<a id="eq-51"></a>

$$
P_{st}=\{(\rho(s),\rho(t)):\rho\in\Gamma\},\quad V=\bigcup_{\rho\in\Gamma}\rho(\mathbb R). \tag{51}
$$

对每组 $s,t$，只要求有一个 $r=r(s,t)\in(0,1)$ 使每对 $P,Q\in P_{st}$ 满足下式，两个分量使用同一比例。

<a id="eq-52"></a>

$$
rP+(1-r)Q\in\overline{P_{st}}. \tag{52}
$$

<a id="thm-16"></a>

> **定理 16　极限判据。** 若 $u\in\overline V$ 且式（52）成立，则两种守恒都等价于逐条等谱。另一项独立的充分条件是每个 $\overline{P_{st}}$ 中的每一对 $P$ 都有某个 $0<b<1$ 使 $D_bP\in\overline{P_{st}}$。后一条件不要求极限访问。

**证明。** 先证第二项。若 $K_F$ 成立，$F$ 的连续性使闭包中各对的读数仍相等。对每一对反复作有限次收缩，如式（50），由定理 5 得等谱。在 Lean 中，把闭包中的每对编码成一条辅助跳变历史，直接使用自适应比较。

再设 $u\in\overline V$。取 $\gamma_n(t_n)\to u$。对固定的 $s,t$，紧性给出 $(\gamma_n(s),\gamma_n(t))$ 的收敛子列。按守恒，其极限的两个读数都是 $F(u)=0$，故极限为 $(u,u)$。式（52）由连续性延至两个闭包元素。取 $Q=(u,u)$ 即回到第二项。

**[Lean 4](verification/PROOFS.md#sec-11-6)**　[`Paper.D6`](verification/formal/Unified/PaperExtension.lean#L65) · [`Paper.T16`](verification/formal/Unified/PaperExtension.lean#L69) · [`pair_equal`](verification/formal/Unified/NearWhite.lean#L38) · [`simultaneous`](verification/formal/Unified/NearWhite.lean#L47) · [`local_suffices`](verification/formal/Unified/Approximate.lean#L39) · [`approximate`](verification/formal/Unified/Approximate.lean#L50)

<a id="sec-11-7"></a>

### 11.7  连续性与严格削弱的实例

#### 为何可以传递极限

态空间紧。在它与 $[0,1]^d$ 的乘积中，用所有 $k\ge0$ 的方程 $\operatorname{Tr}X^k=\sum_i p_i^k$ 刻画谱，得到闭集。幂和由有限节点插值确定重数。对任一连续对称谱和，限制到某闭集的逆像再投影到态空间，所得仍紧，正是该读数的闭集逆像。$x\ln x$ 在零点连续，$f_G$ 无奇点，故两项都适用。

#### 三维旋转实例

在前两坐标平面内旋转，第三个坐标不动。令

<a id="eq-u14"></a>

$$
U_s=\begin{pmatrix}\cos s&-\sin s&0\\ \sin s&\cos s&0\\ 0&0&1\end{pmatrix},\qquad p=(1/2,1/6,1/3).
$$

定义 $\gamma(s)=U_s\operatorname{diag}(p)U_s^*$，并取下列历史族。

<a id="eq-53"></a>

$$
A=\{1\}\cup\big((0,1)\setminus\mathbb Q\big),\qquad\Gamma=\{D_r\gamma:r\in A\}. \tag{53}
$$

每条历史都满秩、解析且周期。在 $s=0$ 和 $s=\pi/2$ 时，前两个对角元互换，故原历史不恒定。式（3）给出 $G(\gamma)=1/60+1/36=2/45$。由 $A$ 稠密，$u$ 可逼近，任一两时刻中点可逼近，故式（52）成立。各条历史直接等谱。比例为正使它们都不经过 $u$。固定时刻的矩阵唯一确定比例，故族缺少比例 $1/2$ 的历史，尽管它是比例 1 与某个小于 $1/2$ 的无理比例的凸组合。

也不存在保持全族的固定收缩 $\lambda\in(0,1)$。有理的 $\lambda$ 把 1 送出 $A$。若 $\lambda$ 无理，取有理数 $0<q<\lambda$，则 $q/\lambda\in A$ 而 $q\notin A$。

**[Lean 4](verification/PROOFS.md#sec-11-7)**　[`continuous_reading`](verification/formal/Unified/Continuity.lean#L37) · [`level_continuous`](verification/formal/Unified/Continuity.lean#L60) · [`Rays.dense`](verification/formal/Unified/Rays.lean#L22) · [`Rays.no_step`](verification/formal/Unified/Rays.lean#L72) · [`Rays.not_convex`](verification/formal/Unified/DenseFamily.lean#L14) · [`Rays.two_time`](verification/formal/Unified/DenseFamily.lean#L68) · [`Rays.strict_example`](verification/formal/Unified/StrictExample.lean#L30) · [`Rays.rotation_unitary`](verification/formal/Unified/Rotation.lean#L18) · [`Rays.changes`](verification/formal/Unified/Rotation.lean#L65) · [`Rays.rotation_gain`](verification/formal/Unified/Rotation.lean#L54)

<a id="sec-11-8"></a>

### 11.8  只保留一个原假设为何不够

<a id="thm-17"></a>

> **定理 17　两个方向分别失效。** 每个 $d\ge3$ 和每个方向 $F\to H$ 都有两种反例族。一种凸而不访问 $u$，另一种访问 $u$ 而不凸。每条历史都是真解析、周期且处处正定的。

#### 开单纯形上的两个独立读数

先取 $d=3$，写 $p=(x,y,z)$，$z=1-x-y$。在 $p_*=(4,2,1)/7$ 附近令 $\Phi(x,y)=(E(p),G(p))$。对 $\xi=x,y$，链式法则给出

<a id="eq-u15"></a>

$$
\partial_\xi E=\frac{\ln(\xi/z)}{\ln 2},\qquad \partial_\xi G=2a^2\left(\frac1{(z+a)^2}-\frac1{(\xi+a)^2}\right).
$$

这里用到 $\partial_\xi z=-1$。在中心点，两个比值 $x/z$ 与 $y/z$ 分别为 4 和 2。于是

<a id="eq-54"></a>

$$
D\Phi_*=\begin{pmatrix}2&1\\ b&c\end{pmatrix},\qquad 2c-b>0, \tag{54}
$$

<a id="eq-55"></a>

$$
b=98\left(\frac1{100}-\frac1{361}\right),\quad c=98\left(\frac1{100}-\frac1{169}\right). \tag{55}
$$

两项在内部均实解析。由解析反函数定理，中心读数附近有一小球，其上存在实解析局部逆 $\psi$，并且像仍在开单纯形内。取小于球半径的正数 $\varepsilon$，令 $e_H$ 表示目标读数的坐标方向，取

<a id="eq-56"></a>

$$
(x(s),y(s))=\psi\big(\Phi_*+\varepsilon\sin(s)e_H\big). \tag{56}
$$

所得对角历史对全实轴有定义。源坐标恒定，目标坐标从 $s=0$ 到 $\pi/2$ 严格增加。两方向各用一条不同的曲线。这里保持的是精确等值，局部线性化只用来认证逆映射存在。

**[Lean 4](verification/PROOFS.md#sec-11-8)**　[`Paper.T17`](verification/formal/Unified/PaperExtension.lean#L78) · [`Chart.nonsingular`](verification/formal/Unified/LocalChart.lean#L22) · [`Chart.log_ratios`](verification/formal/Unified/LocalChart.lean#L54) · [`Chart.derivative`](verification/formal/Unified/LocalChart.lean#L67) · [`Chart.independent`](verification/formal/Unified/LocalChart.lean#L115) · [`trace_bound`](verification/formal/Unified/AnalyticPaths.lean#L15)

<a id="sec-11-9"></a>

### 11.9  升维与两类反例族

#### 升维时保持正确的参照

在 $d\ge3$ 中令 $\eta=3/d$。将任意三维概率谱 $p$ 送到

<a id="eq-57"></a>

$$
\widehat p=(\eta p_1,\eta p_2,\eta p_3,1/d,\ldots,1/d). \tag{57}
$$

前三项之和为 $\eta$，其余 $d-3$ 项补足迹。新参照的每项为 $1/d=\eta/3$。式（3）中被测本征值与参照同时缩放，使对应项乘以 $\eta$，新增项全为零。因此对每个 $0<t<1$ 有

<a id="eq-58"></a>

$$
G_t^{(d)}(\widehat p)=\eta G_t^{(3)}(p),\qquad E^{(d)}(\widehat p)=\eta E^{(3)}(p). \tag{58}
$$

第二式由积分恒等式或 $E(p)=\sum_i p_i\log_2(dp_i)$ 得到。严格正性与解析性保持。这里先构造每个维数的实例，一旦选定 $d$，轨道运行时维数不再变化。

#### 完成定理 17

令 $\rho$ 为补齐后的对角历史。$\Gamma_1=\{\rho\}$ 是凸集，源守恒而目标不守恒。若它达到 $u$，源的唯一零点性质会使它恒为 $u$，矛盾。令 $\Gamma_2$ 再加入一条恒为 $u$ 的历史。各历史分别判定守恒，故刚才的失败仍在。若 $\Gamma_2$ 凸，定理 6 又会给出矛盾。

所以，在 $d\ge3$ 时，若要删掉原来的任一假设，就需要另一项限制，或者缩小要求保证的历史类别。

**[Lean 4](verification/PROOFS.md#sec-11-9)**　[`pad_density`](verification/formal/Unified/Padding.lean#L58) · [`pad_read`](verification/formal/Unified/Padding.lean#L72) · [`analytic_paths`](verification/formal/Unified/AnalyticPaths.lean#L36) · [`analytic_counter`](verification/formal/Unified/Threshold.lean#L53) · [`insert_constant`](verification/formal/Unified/Threshold.lean#L84) · [`separate_failures`](verification/formal/Unified/Threshold.lean#L108)

<a id="sec-11-10"></a>

### 11.10  常系数线性轨道上的不对称性

<a id="thm-18"></a>

> **定理 18　单轨道反例。** 即使 $X(s)$ 在全实轴取密度矩阵且满足固定实线性方程 $\dot X=LX$，$G$ 守恒仍不能推出 $E$ 守恒。

令 $c=\cos s$，$h=\sin s$，按下式定义常矩阵 $A,B,C$。

<a id="eq-59"></a>

$$
X(s)=\frac1{18}\begin{pmatrix}7&\sqrt{35}c&\sqrt{14}h\\\sqrt{35}c&9&0\\\sqrt{14}h&0&2\end{pmatrix}=A+cB+hC. \tag{59}
$$

按从 1 开始的下标定义 $L$，即得 $LX=cC-hB=\dot X$。

<a id="eq-60"></a>

$$
L(M)=\frac{18\,\mathrm{Re}\,M_{12}}{\sqrt{35}}C-\frac{18\,\mathrm{Re}\,M_{13}}{\sqrt{14}}B. \tag{60}
$$

显然 $X$ 厄米、迹一且以 $2\pi$ 为周期。取式（38）的 $x,y$，展开行列式并用 $c^2+h^2=1$ 得

<a id="eq-61"></a>

$$
P_s(z)=\det(zI+X(s))=c^2P_x(z)+h^2P_y(z). \tag{61}
$$

对 $z>0$ 右端严格为正，排除了负本征值。两端多项式在 $z=1/3$ 处均有 $P'=(27/5)P$，线性组合仍满足。由式（17）得 $G(X(s))=1/5$。但式（38）给出 $E(X(\pi/2))<E(X(0))$。

此处只要求指定轨道合法。未假设流对任意输入为正或为量子通道。反方向可引用 [\[2\]](#ref-2) 第 17 节定理 18 的完整轨道熵刚性论证，再用等谱推出 $G$ 守恒。该外部论证中的解析延拓未计入本文的 Lean 证明。

**[Lean 4](verification/PROOFS.md#sec-11-10)**　[`Paper.T18`](verification/formal/Unified/PaperExtension.lean#L86) · [`Orbit.shifted`](verification/formal/Unified/Orbit.lean#L28) · [`Orbit.state`](verification/formal/Unified/Orbit.lean#L55) · [`Orbit.resolvent`](verification/formal/Unified/Orbit.lean#L74) · [`Orbit.autonomous`](verification/formal/Unified/Autonomous.lean#L52) · [`exact_failure`](verification/formal/Unified/Autonomous.lean#L66)

<a id="sec-11-11"></a>

### 11.11  两个失衡见证的逐项核算

回到第 10 节，按式（40）画出两对谱的差。两条折线均变号，故无法直接应用可比较判据。零点与折点均由给定的有理谱决定。

![两对谱的折线差与节点](figures/gaps.svg)

*图 3　横轴是谱阈值，纵轴是 $H_p-H_q$ 或 $H_x-H_y$。圆点表示两谱并集中的节点。左图熵权重平衡，右图预测权重平衡。*

#### 左图的熵平衡

式（37）在 $1/6,4/9,1/2$ 处依次给出非零差 $-1/9,1/6,1/6$。用式（43）与该式的整数恒等式，熵权重的带符号和为零，预测权重的和为 $1/9-13/105=-4/315$。

#### 右图的预测平衡

式（38）的两个非零差为 $D(1/9)=-1/9$ 与 $D(1/2)=5/18$。式（41）给出对应预测权重 $9/10,9/25$，正负贡献各为 $1/10$。熵权重不平衡，且 $\Delta E>0$。可见两种权重为正，并不能保证它们给出相同的抵消条件。

**[Lean 4](verification/PROOFS.md#sec-11-11)**　[`Examples.common_third`](verification/formal/Unified/ExactExamples.lean#L11) · [`Examples.same_gain_different_bits`](verification/formal/Unified/Examples.lean#L48) · [`gain_secant`](verification/formal/Unified/Balance.lean#L20) · [`Paper.T13`](verification/formal/Unified/PaperExtension.lean#L33) · [`Paper.T14`](verification/formal/Unified/PaperExtension.lean#L40) · [`plotted_cuts`](verification/formal/Unified/FiniteOrder.lean#L45) · [`plotted_weights`](verification/formal/Unified/FiniteOrder.lean#L55)

<a id="sec-12"></a>

## 12  混合比例最少需要几个

<a id="def-7"></a>

#### 定义 7　固定清单

一个标签 $(F,r)$ 表示读取 $F(D_rX)$，其中 $F=G$ 或 $E$，$0<r\le1$。清单由互异标签构成。若只读一种量，记比例集合为 $R$，记相应的历史族为

<a id="eq-62"></a>

$$
D_R\Gamma=\{s\mapsto D_r\rho(s):\rho\in\Gamma,\ r\in R\}. \tag{62}
$$

$K_F(D_R\Gamma)$ 要求每条原历史在每个给定比例上读数各自恒定。清单先于待判别的历史族选定，只计不同设置，不计实验重复次数。

<a id="thm-19"></a>

> **定理 19　指定一项变化。** 对任意含至少一项熵读数、长度至多 $d-1$ 的清单，指定其中任一项。有一条满秩、对角、实解析、$2\pi$ 周期历史，恰好该项在清单内不恒定。

#### 把两种读数化成谱和

记 $z_r=a(2-r)/r$，$b_r=a(1-r)/r$。在正概率谱上，预测与熵的等值检验分别等价于下列两个和的等值检验。

<a id="eq-63"></a>

$$
\sum_i\frac1{p_i+z_r},\qquad\sum_i(p_i+b_r)\ln(p_i+b_r). \tag{63}
$$

第一项用式（22）、（17），预解式前系数为正。第二项用 $m_i(r)=r(p_i+b_r)$ 和 $\sum_i m_i(r)=1$，得

<a id="eq-64"></a>

$$
(\ln2) B_p(r)=\ln d+\ln r+r\sum_i(p_i+b_r)\ln(p_i+b_r). \tag{64}
$$

**[Lean 4](verification/PROOFS.md#sec-12)**　[`Paper.D7`](verification/formal/Unified/PaperExtension.lean#L93) · [`Paper.T19`](verification/formal/Unified/PaperExtension.lean#L97) · [`Settings.sample_iff`](verification/formal/Unified/Labels.lean#L73) · [`Settings.log_sample`](verification/formal/Unified/Labels.lean#L53) · [`gain_shift`](verification/formal/Unified/Sampling.lean#L34) · [`selective_matrix`](verification/formal/Unified/Realize.lean#L75)

<a id="sec-12-1"></a>

### 12.1  导数的独立性

清单不足 $d-1$ 项时，用新的预测标签补足。以 $b$ 表示各熵偏移 $b_r$ 中最小的一个。它可以严格为正，因为清单无需包含原态。将迹作为第 $d$ 项。在正实轴上把这 $d$ 个谱和的单项函数列成向量 $f(x)$。记其导数为 $V(x)$，最小偏移的熵坐标为 $e$。各分量为

<a id="eq-65"></a>

$$
1,\quad 1+\ln(x+b),\quad 1+\ln(x+c),\quad -(x+z)^{-2}, \tag{65}
$$

其中 $c>b$ 遍历其余熵偏移，$z>0$ 遍历预测偏移。同类偏移互异，两类之间允许重合。

#### 去掉坐标 $e$ 后的线性无关性

若余下分量的线性组合在 $(0,\delta)$ 恒为零，求导得

<a id="eq-66"></a>

$$
\sum_c\frac{A_c}{x+c}+\sum_z\frac{2B_z}{(x+z)^3}=0. \tag{66}
$$

若存在非零系数，取其中最小偏移 $s$，再取该处最高极点阶 $m$。乘以 $(x+s)^m$ 并约去该处的分母。解析恒等原理将零等式延至 $-s$，代入后只剩一个非零系数，矛盾。式（65）的常数项系数也只能为零。

故可保留一行单位向量 $\mathbf e$，其余 $d-1$ 行取 $V(p_i)$，使矩阵可逆且所有 $0<p_i<1/d$。逐行替换单位阵时，若某行无可选值，其非零行列式余因子向量将在 $e$ 处为零且与所有 $V(x)$ 正交，矛盾。

**[Lean 4](verification/PROOFS.md#sec-12-1)**　[`extend_list`](verification/formal/Unified/Selective.lean#L12) · [`first_exists`](verification/formal/Unified/Encode.lean#L15) · [`make_plan`](verification/formal/Unified/Encode.lean#L40) · [`Settings.curvature`](verification/formal/Unified/Sensors.lean#L86) · [`inverse_powers`](verification/formal/Unified/Poles.lean#L11) · [`separating`](verification/formal/Unified/Sensors.lean#L104) · [`replace_row`](verification/formal/Unified/Evaluation.lean#L31) · [`small_nodes`](verification/formal/Unified/Evaluation.lean#L71)

<a id="sec-12-2"></a>

### 12.2  迹为一的约束

上一页给出的是自由取点。把单位行换成真实节点时还须保证迹一。再选一个已取样的行 $j$，固定其余行，令 $C=1-\sum_{i\ne e,j}p_i$。于是 $C>p_j>0$。两个待定节点取为

<a id="eq-67"></a>

$$
p_e=t-b,\qquad p_j=C+b-t,\qquad b<t<C+b. \tag{67}
$$

在行 $e$ 乘以 $g(x)=\prod_s(x+s)^2$，其中 $s$ 遍历式（65）除指定熵标签外的各标签偏移，重合也分别计入。在实际区间 $g(t-b)>0$。按该行展开，放大后的行列式为

<a id="eq-68"></a>

$$
A(t)\ln t+B(t). \tag{68}
$$

$A$ 为 $g(t-b)$ 乘以把该行替为 $\mathbf e$ 的行列式，在 $t<C+b$ 解析。设调整之前第 $j$ 行的节点为 $p_j^0$。则

<a id="eq-u16"></a>

$$
t_0=C+b-p_j^0\in(b,C+b),\qquad A(t_0)=g(C-p_j^0)\det V_0\ne0.
$$

这里 $V_0$ 是含单位行的原矩阵。乘子消去所有有理极点，其他对数的自变量为 $t+c-b>0$。所以 $B$ 在 $0\le t<C+b$ 各点附近都解析。

若式（68）在实际区间恒为零，它就在 $0<t<C+b$ 恒为零。在零点，$A$ 有有限消失阶 $n$。若 $B$ 的阶 $m\ge n$，则 $-B/A$ 有界，与 $\ln t$ 矛盾。若 $m<n$，则 $t^{n-m}\ln t\to0$，与首项非零矛盾。$B$ 在零点附近恒零也不可能。

故式（67）内存在非奇异点。延拓只作用于行列式，构造的态始终严格为正。

**[Lean 4](verification/PROOFS.md#sec-12-2)**　[`Settings.log_obstruction`](verification/formal/Unified/LogEdge.lean#L10) · [`Settings.log_continuation`](verification/formal/Unified/Normalize.lean#L43) · [`probability_nodes`](verification/formal/Unified/Normalize.lean#L66) · [`clearing_analytic`](verification/formal/Unified/Sensors.lean#L141) · [`boundary_analytic`](verification/formal/Unified/Sensors.lean#L148) · [`singular_split`](verification/formal/Unified/Sensors.lean#L164) · [`nonsingular_nodes`](verification/formal/Unified/Sensors.lean#L178)

<a id="sec-12-3"></a>

### 12.3  让一个读数独立变化

#### 解析反函数

选取第 12.2 节所得的正概率向量 $p^*$。先在开集 $(0,\infty)^d$ 内定义下式，再对像中的迹坐标施加约束。

<a id="eq-69"></a>

$$
\Psi(p)=\sum_{i=1}^d f(p_i),\qquad (D\Psi(p))_{ki}=V_k(p_i). \tag{69}
$$

导数矩阵是上一节求值矩阵的转置。故 $\Psi$ 在 $p^*$ 附近有实解析局部逆 $\psi$。将像中的开球缩小到逆像的每个坐标都为正。指定原清单的坐标 $k$，取 $0<\varepsilon$ 小于球半径，并令

<a id="eq-70"></a>

$$
p(s)=\psi\big(\Psi(p^*)+\varepsilon\sin(s)\mathbf e_k\big). \tag{70}
$$

指定项不是迹项，故 $\sum_i p_i(s)=1$。两个时刻的指定谱和相等当且仅当正弦相等。其他各项恒定。式（63）和（64）将这些等值与不等值逐项传回物理读数。

#### 矩阵实现与适用域

取 $\rho(s)=\operatorname{diag}p(s)$。这是固定基底下的线性嵌入。它保持解析性和周期性，并使混合后的本征值逐项等于 $m_i(r)$。这就证明了定理 19。所有时刻的态两两对易，反例无需借助本征基变化。

证明使用一个熵坐标的对数奇点。该定理只针对含熵项的清单。下节从纯预测清单出发时，把待检验的熵项加入清单，正好满足此条件。

**[Lean 4](verification/PROOFS.md#sec-12-3)**　[`record_derivative`](verification/formal/Unified/Control.lean#L28) · [`local_control`](verification/formal/Unified/Control.lean#L48) · [`prescribe`](verification/formal/Unified/Control.lean#L74) · [`selective`](verification/formal/Unified/Selective.lean#L33) · [`diag_regular`](verification/formal/Unified/Realize.lean#L58) · [`fixed_iff`](verification/formal/Unified/Realize.lean#L67) · [`selective_matrix`](verification/formal/Unified/Realize.lean#L75)

<a id="sec-12-4"></a>

### 12.4  两个方向共用的精确下界

<a id="thm-20"></a>

> **定理 20　预选比例的最优数目。** 取有限 $R\subset(0,1]$ 和任一方向 $F\to H$。清单可以为空，比例 1 无须出现。

<a id="eq-71"></a>

$$
\big[\forall\Gamma,\ K_F(D_R\Gamma)\Rightarrow K_H(\Gamma)\big]\iff |R|\ge d-1. \tag{71}
$$

#### 充分性

选出 $d-1$ 个比例。对任一原历史上的任意两个时刻，按定理 5 可推出等谱，故 $K_H$。事实上此时 $K_F(D_R\Gamma)\Leftrightarrow I(\Gamma)$，因为等谱也保持所有混合读数。

#### 必要性

若 $1\le |R|\le d-2$，把目标 $(H,1)$ 加入源清单 $\{(F,r):r\in R\}$。新清单含熵项，长度至多 $d-1$。用定理 19 仅使目标变化，即得一条反例历史。$d\ge3$ 而 $R$ 为空时先补一个源标签。

若 $d=2$ 且 $R$ 为空，定理 19 单独改变 $(E,1)$。由定理 12，$G$ 也不恒定。$d=1$ 时空清单已足够。

#### 原始读数如何计数

若 $d\ge2$ 且已知源读数守恒，把 1 计入 $R$，最坏情形仍需 $d-2$ 个额外比例。式（49）可由一个操作多次产生它们。式（71）不要求以混合后的历史为起点迭代检验，也不要求这些新历史属于原族。

**[Lean 4](verification/PROOFS.md#sec-12-4)**　[`Paper.T20`](verification/formal/Unified/PaperExtension.lean#L105) · [`batch_iff`](verification/formal/Unified/Cost.lean#L15) · [`enough`](verification/formal/Unified/Cost.lean#L46) · [`few_nonempty`](verification/formal/Unified/LowerBound.lean#L18) · [`few_settings`](verification/formal/Unified/LowerBound.lean#L47) · [`fixed_cost`](verification/formal/Unified/Cost.lean#L65)

<a id="sec-12-5"></a>

### 12.5  固定历史族后的例外集合

交换量词顺序。先固定一个与比例选择无关的历史族，允许不可数多条历史。对每种读数定义通过检验的比例集合

<a id="eq-72"></a>

$$
Z_F(\Gamma)=\{r\in(0,1]:K_F(D_{\{r\}}\Gamma)\}. \tag{72}
$$

<a id="thm-21"></a>

> **定理 21　例外集的精确界。** 若 $I(\Gamma)$ 成立，两个集合都是 $(0,1]$。否则 $d\ge2$，每个集合至多有 $d-2$ 个元素。对任一方向和任一具有 $d-2$ 个元素的给定集合，存在一条满秩解析周期对角历史，其 $Z_F$ 恰为该集合，且目标 $H$ 在原历史上不守恒。

**证明。** 若通过 $d-1$ 个比例，定理 5 将迫使逐条等谱。反过来，对给定集合用定理 20 的必要性构造。全部指定比例通过，而原目标不守恒，故不等谱，已没有剩余的例外名额。

#### 几乎处处与一致保证

对任一无原子的比例分布，有限集合的测度为零。取两种读数的例外集之并，得到对几乎每个 $r\in(0,1]$ 均有

<a id="eq-73"></a>

$$
K_G(D_{\{r\}}\Gamma)\iff I(\Gamma)\iff K_E(D_{\{r\}}\Gamma). \tag{73}
$$

同一个随机比例还可同时用于预先给定的可数多个族。$d\ge3$ 时不存在对所有族一致有效的单一固定比例。这里判定的是整条历史上精确的恒定性，未把有限时间采样、统计噪声或自适应识别纳入模型。

**[Lean 4](verification/PROOFS.md#sec-12-5)**　[`Paper.T21`](verification/formal/Unified/PaperExtension.lean#L110) · [`exceptional`](verification/formal/Unified/Exceptions.lean#L16) · [`prescribed_exceptions`](verification/formal/Unified/Exceptions.lean#L31) · [`almost_every`](verification/formal/Unified/Exceptions.lean#L57) · [`countable_tests`](verification/formal/Unified/Exceptions.lean#L77)

<a id="sec-13"></a>

## 13  多项式线段上的熵等号条件

<a id="thm-22"></a>

> **定理 22　多项式的严格等号判据。** 设 $p,q,w$ 为概率谱，$P_w=\lambda P_p+\mu P_q$，$\lambda,\mu>0$ 且 $\lambda+\mu=1$。若某个 $0<v\le1$ 满足 $B_p(v)=B_q(v)=B_w(v)$，则 $P_p=P_q$。

**证明。** 对 $0<r<1$，以式（20）的记号置

<a id="eq-74"></a>

$$
M_p(r)=\prod_i m_i(r)=r^d P_p\big(a(1-r)/r\big)>0. \tag{74}
$$

由 $m_i-rm_i'=a$ 及 $\sum_i m_i'=0$，有

<a id="eq-75"></a>

$$
(\ln 2)(B_p(r)-rB_p'(r))=\ln d+a\ln M_p(r). \tag{75}
$$

记 $W=B_w-\lambda B_p-\mu B_q$。式（74）说明 $M_w=\lambda M_p+\mu M_q$。利用对数的严格凹性，在 $0<r<v$ 上得

<a id="eq-76"></a>

$$
W-rW'=\frac{a}{\ln2}(\ln M_w-\lambda\ln M_p-\mu\ln M_q)\ge0. \tag{76}
$$

等号当且仅当 $M_p=M_q$。也可分别对 $M_p/M_w,M_q/M_w$ 用 $\ln x\le x-1$ 后加权得到。由第 6 节，$W(0)=W'(0)=0$，故 $W(r)/r$ 在零点连续延拓为零。在开区间上，式（76）给出

<a id="eq-u17"></a>

$$
\frac{d}{dr}\left(\frac{W(r)}r\right)=-\frac{W(r)-rW'(r)}{r^2}\le0.
$$

由于 $W(v)=0$，这个单调不增的商在两端都是零，因而恒为零。于是式（76）在内部处处取等。

式（74）在无穷多个不同正点给出 $P_p=P_q$，故两多项式相同。$v=1$ 时只用端点连续性。

**[Lean 4](verification/PROOFS.md#sec-13)**　[`Paper.T22`](verification/formal/Unified/PaperExtension.lean#L120) · [`entropy_product`](verification/formal/Unified/Profile.lean#L41) · [`log_gap`](verification/formal/Unified/LogGap.lean#L10) · [`quotient_rigidity`](verification/formal/Unified/LogGap.lean#L37) · [`product_unique`](verification/formal/Unified/Profile.lean#L30) · [`strict_polynomial`](verification/formal/Unified/StrictPolynomial.lean#L12)

<a id="sec-13-1"></a>

### 13.1  混合读数最多留下两种谱

<a id="thm-23"></a>

> **定理 23　两谱界。** 设 $d\ge2$。若一组态在 $d-2$ 个互异内点先验的 $G_t$ 以及某个 $0<v\le1$ 的 $B(v)$ 上分别取共同值，则至多有两种谱。若这些态由连通空间连续参数化，则仅有一种谱，空集情形除外。

**证明。** 在共同先验集合之外另取 $t_*\in(0,1)$。定理 4 表明不同谱在该处的增益不同。若有三种，按该增益从小到大记为 $p,w,q$。令 $z=a(1-t_*)/t_*$，$R_i=P_i'(z)/P_i(z)$。式（17）的比例系数为正，故 $R_p<R_w<R_q$。取

<a id="eq-77"></a>

$$
m=(R_q-R_w)P_q(z),\qquad n=(R_w-R_p)P_p(z). \tag{77}
$$

令 $\lambda=m/(m+n)$，$\mu=n/(m+n)$。二者均正。多项式 $Q=\lambda P_p+\mu P_q$ 在新增点满足

<a id="eq-78"></a>

$$
Q'(z)-R_w Q(z)=\lambda(R_p-R_w)P_p(z)+\mu(R_q-R_w)P_q(z)=0. \tag{78}
$$

在其余 $d-2$ 个点，$P_p,P_q$ 本来就满足 $P_w$ 的线性方程。$Q$ 也有相同的最高两项 $z^d+z^{d-1}$，因为每个谱的迹都是一。所得 $d-1$ 条方程加上这两个系数，恰好落在定理 4 的重构框架内。由第 5.1 节在线性系统中证明的唯一性，$Q=P_w$。此处没有假定任意多项式凸组合一定来自概率谱。定理 22 随即推出矛盾。

最后，$G_{t_*}$ 连续。若在连通参数域取两个不同值，介值性还会给出第三个值。

**[Lean 4](verification/PROOFS.md#sec-13-1)**　[`Paper.T23`](verification/formal/Unified/PaperExtension.lean#L127) · [`barycenter`](verification/formal/Unified/Between.lean#L10) · [`observed_increases`](verification/formal/Unified/Between.lean#L23) · [`polynomial_between`](verification/formal/Unified/Between.lean#L34) · [`no_middle`](verification/formal/Unified/Between.lean#L70) · [`at_most_two`](verification/formal/Unified/TwoSpectra.lean#L46)

<a id="sec-13-2"></a>

### 13.2  一项熵与多项预测的最优配比

把定理 23 用于实际混合。固定 $d\ge2$，$v\in(0,1]$ 及有限 $R\subset(0,1]$。在一条连续历史 $\rho$ 上，要求 $E(D_v\rho)$ 恒定，同时对每个 $r\in R$ 要求 $G(D_r\rho)$ 恒定。允许 $v$ 与某个 $r$ 相同，同一比例下的两种读数仍算两个标签。

#### 定理 23 的推论

在上述模型下，对每条连续历史都能由这些读数的恒定推出等谱，当且仅当

<a id="eq-79"></a>

$$
|R|+2\ge d. \tag{79}
$$

**充分性。** 取其中 $d-2$ 个预测比例。式（22）把它们变为 $d-2$ 个互异的先验 $r/2$。时间轴连通，定理 23 适用。逆向，逐条等谱使任意标签的读数都恒定。

**必要性。** 若 $|R|+2<d$，选 $x\in(0,1)\setminus R$，向清单加入 $(G,x)$。新清单至多有 $d-1$ 项并含熵项。定理 19 允许只改变新增读数。原清单全部通过，而新增读数的变化排除了等谱。

#### 为何连续性出现在这里

定理 20 的单类清单不要求连续。定理 23 的线性方程与熵等号条件只排除了第三个谱。连续性只用于排除在两个解之间切换。下面证明这个区别在三维已经出现。

例如在四维中，原始的 $G,E$ 再加上 $G(D_{1/2}\rho)$ 就达到式（79）的门槛。若去掉第三项，下一页的构造会在保留前两项时改变第三项。

**[Lean 4](verification/PROOFS.md#sec-13-2)**　[`Hybrid.matrix_data`](verification/formal/Unified/HybridLaw.lean#L15) · [`Hybrid.connected`](verification/formal/Unified/TwoSpectra.lean#L77) · [`Hybrid.hybrid_suffices`](verification/formal/Unified/HybridLaw.lean#L41) · [`Hybrid.hybrid_lower`](verification/formal/Unified/HybridCost.lean#L13) · [`Hybrid.hybrid_cost`](verification/formal/Unified/HybridCost.lean#L48)

<a id="sec-13-3"></a>

### 13.3  两种原始读数同时守恒

<a id="thm-24"></a>

> **定理 24　同时守恒的维数门槛。** 对所有连续密度矩阵历史，由 $G,E$ 同时守恒推出等谱的充要维数条件为 $d\le3$。在 $d=3$ 允许跳变时，即使两态满秩且对易，该推论也会失败。

#### 证明与高维反例

$d\le2$ 用定理 12，$d=3$ 在式（79）取 $v=1$，$R=\{1\}$。若 $d\ge4$，取三个标签

<a id="eq-80"></a>

$$
(E,1),\qquad(G,1),\qquad(G,1/2). \tag{80}
$$

由定理 19，存在一条满秩对角解析周期历史，仅第三个读数变化。若原态等谱，则混合后仍等谱，与变化矛盾。该单元素族的两种守恒都真，但定理 15 的检验不完备。这也说明有限比较足以保证互推，却并非互推的必要条件。

#### 三维跳变的准备

对 $0\le x\le1/9$ 置 $p(x)=(x,l,h)$，其中

<a id="eq-81"></a>

$$
D(x)=\frac{x(27x^2-66x+35)}{27x+4},\quad l,h=\frac{1-x\mp\sqrt{D(x)}}2. \tag{81}
$$

这里 $0\le D\le9x$，且 $D\le(1-3x)^2$。最后一式通分后的差为 $4(1-9x)(1+x-6x^2)\ge0$。故 $h\ge l\ge x$，三项之和为 1，最小本征值就是 $x$。在两个端点分别得到式（38）的 $y,x$ 两谱。

**[Lean 4](verification/PROOFS.md#sec-13-3)**　[`Paper.T24`](verification/formal/Unified/PaperExtension.lean#L134) · [`three_continuous`](verification/formal/Unified/HybridLaw.lean#L51) · [`both_without_iso`](verification/formal/Unified/Both.lean#L12) · [`Doublet.three_jump`](verification/formal/Unified/Joint.lean#L37) · [`joint_threshold`](verification/formal/Unified/Joint.lean#L53)

<a id="sec-13-4"></a>

### 13.4  三维等值曲线的两次取值

式（81）给出 $l+h=1-x$ 及 $(27x+4)lh=(2x-1)^2$。所以通分可得

<a id="eq-82"></a>

$$
\sum_{i=1}^3\frac1{p_i(x)+1/3}=\frac{27}{5},\qquad G(p(x))=\frac15. \tag{82}
$$

记 $e(x)=E(p(x))$，取 $\delta=2^{-21}$。式（38）给出 $e(1/9)>e(0)$。证明另一侧不等式时，利用 $\ln z\le z-1$ 对后两项估计，得到

<a id="eq-83"></a>

$$
(\ln2)(e(x)-e(0))=\sum_i p_i\ln(2p_i)\le x\ln(2x)+x^2-x+D(x). \tag{83}
$$

这里用了恒等式 $2(l^2+h^2)-l-h=x^2-x+D(x)$。又 $\ln2\ge1/2$，故 $\ln(2\delta)=-20\ln 2\le-10$。由 $D(\delta)\le9\delta$，右端严格为负。取 $e(\delta)$ 与 $e(0)$ 之间任一严格中间值，连续性给出

<a id="eq-84"></a>

$$
0<x_1<\delta<x_2<1/9,\qquad e(x_1)=e(x_2). \tag{84}
$$

两张对角态都满秩，且因最小本征值不同而不等谱。令历史只在时刻零取第一态，其余时刻取第二态。式（82）、（84）保证两个原始读数都守恒，完成定理 24。

#### 逻辑区别

这个跳变使两个守恒命题都真。它反驳的是从二者同时成立推出等谱，和第 10 节中反驳单向推导的两对谱有不同作用。

**[Lean 4](verification/PROOFS.md#sec-13-4)**　[`Doublet.bounds`](verification/formal/Unified/Arc.lean#L17) · [`Doublet.least`](verification/formal/Unified/Arc.lean#L29) · [`Doublet.inverse_sum`](verification/formal/Unified/Arc.lean#L48) · [`constant_gain`](verification/formal/Unified/Arc.lean#L59) · [`log_small`](verification/formal/Unified/Dip.lean#L15) · [`Doublet.falls`](verification/formal/Unified/Dip.lean#L28) · [`two_hits`](verification/formal/Unified/Dip.lean#L59)

<a id="sec-13-5"></a>

### 13.5  从曲线辨认三个门槛

图 4 画出式（81）在同一增益水平上的熵亏损偏差 $e(x)-e(0)$。右图放大左端区间。取水平值 $[e(\delta)-e(0)]/2$，两图中的标记分别显示式（84）两次取值的位置。

![等增益弧上的熵亏损和零点附近的放大图](figures/doublet.svg)

*图 4　左图覆盖全弧，右图横轴以 $\delta=2^{-21}$ 为单位，纵轴放大一百万倍。点位用二分法近似。两个解的存在由式（83）和介值定理保证。*

#### 三个问题的答案

**单个原始读数。** 对所有历史族，由任一守恒推出另一守恒，当且仅当 $d\le2$。三维起，解析性和满秩都不能单独弥补信息缺失。

**两个原始读数。** 同时守恒在连续历史上决定等谱的界为 $d\le3$。三维的两个离散解解释了连续性为何有效。

**预先固定的测量。** 同类清单需要 $d-1$ 个比例才能统一保证另一种守恒。若目标是连续历史等谱，则一次熵加 $d-2$ 次预测也达到此总数。

**[Lean 4](verification/PROOFS.md#sec-13-5)**　[`Doublet.entropy_continuous`](verification/formal/Unified/Dip.lean#L51) · [`Doublet.two_hits`](verification/formal/Unified/Dip.lean#L59) · [`Doublet.distinct`](verification/formal/Unified/Joint.lean#L16) · [`Paper.T12`](verification/formal/Unified/PaperExtension.lean#L24) · [`Paper.T20`](verification/formal/Unified/PaperExtension.lean#L105) · [`Paper.T24`](verification/formal/Unified/PaperExtension.lean#L134)

<a id="sec-13-6"></a>

### 13.6  两类读数任意搭配的总数下界

先固定清单 $T$，两类读数的数目均可自由选择。约定一个标签对应一种读数和一个比例。称 $T$ 能判定等谱，若对每条连续历史，全部标签都恒定就能推出该历史等谱。

<a id="thm-25"></a>

> **定理 25　最小总数。** 在所有这类固定清单中，能判定等谱的最短长度为 $d-1$。即使只要求对满秩、同基对角、实解析、周期的历史有效，下界也不降低。

#### 比计数更强的失效结论

设 $|T|\le d-2$，另取一个未列入的标签 $k$。只要 $T\cup\{k\}$ 中有熵项，就可令所有原项恒定而 $k$ 不恒定。这是定理 19 的直接推论。记 $K_l$ 为标签 $l$ 的守恒命题。取一个未用过的熵比例 $v$，总可得到一条历史使

<a id="eq-85"></a>

$$
(\forall l\in T,\ K_l)\ \land\ \neg K_{(E,v)}. \tag{85}
$$

等谱将保持每个稀释读数，所以这条历史不等谱。若原清单含源标签且遗漏另一类的原始目标，取 $k=(H,1)$ 也得到同样的失败。

#### 最优清单的存在性

反向只需选 $d-1$ 个同类比例，定理 20 的充分性甚至不要求连续。记 $\mathcal T$ 为所有能判定等谱的清单，故对每个非负整数 $n$ 有

<a id="eq-86"></a>

$$
(\exists T\in\mathcal T,\ |T|\le n)\iff d\le n+1. \tag{86}
$$

式（86）是存在命题，未断言所有达到该长度的搭配都有效。

**[Lean 4](verification/PROOFS.md#sec-13-6)**　[`Paper.T25`](verification/formal/Unified/PaperExtension.lean#L139) · [`omitted_label`](verification/formal/Unified/AnyList.lean#L13) · [`short_list`](verification/formal/Unified/AnyList.lean#L42) · [`optimal_list`](verification/formal/Unified/AnyList.lean#L55)

<a id="sec-13-7"></a>

### 13.7  连续历史的最弱端点条件

第 11.3 节用双值跳变证明了最大允许关系。若物理模型只允许连续历史，检验时就要问两个端点能否沿同一等值集连接。以下仍固定一个方向 $F\to H$。

给定一个态对关系 $R$，称集合 $S$ 两两相容，若任意 $X,Y\in S$ 都满足 $R(X,Y)$，包括 $X=Y$。在这样的集合中对任意实数 $c$ 取

<a id="eq-87"></a>

$$
S_c=\{X\in S:F(X)=c\}. \tag{87}
$$

记 $X\sim_{S_c}Y$ 表示存在从 $X$ 到 $Y$ 的连续道路 $[0,1]\to S_c$。这里的下标区别于等谱记号。

<a id="thm-26"></a>

> **定理 26　道路连通分支判据。** 对所有逐条连续、同一历史上任意两态都满足 $R$ 的历史族，$K_F\Rightarrow K_H$ 成立，当且仅当对每个两两相容的 $S$ 和每个 $c$ 均有

<a id="eq-88"></a>

$$
X\sim_{S_c}Y\quad\Longrightarrow\quad H(X)=H(Y). \tag{88}
$$

**必要性。** 将连接道路在零以前和一以后分别常值延拓。所得全实轴历史仍连续，任意时刻对都相容，源读数恒为 $c$。对其单元素族应用蕴含，得到两端目标相等。

**充分性。** 取任一历史的像为 $S$。源守恒时整个像都在同一 $S_c$ 内，而且任意两点由两时刻间的轨道段连接。故目标在每条历史上恒定。若限定在给定态域内，直接对该域内各源等值集的道路连通分支逐一检查即可。

**[Lean 4](verification/PROOFS.md#sec-13-7)**　[`Paper.T26`](verification/formal/Unified/PaperExtension.lean#L143) · [`Arcs.curves_iff`](verification/formal/Unified/Components.lean#L23) · [`Arcs.components_iff`](verification/formal/Unified/Components.lean#L55)

<a id="sec-13-8"></a>

### 13.8  连续情形为何没有最大允许关系

固定所要求的方向，可以单选其一，也可同时要求两者。称一个自反对称关系为安全的，若对满足该端点限制的所有连续历史族都保证所选的蕴含。以集合包含为序，最大关系须包含每个安全关系。

<a id="thm-27"></a>

> **定理 27　最大关系的存在性。** 连续历史中，存在最大安全关系当且仅当 $d\le2$。在 $d\ge3$ 时，式（88）仍是精确判据，但不能把所有安全关系合并为一个安全关系。

#### 证明

对任意态 $X,Y$，令 $\Delta$ 表示所有自反对组成的对角线，定义

<a id="eq-89"></a>

$$
R_{XY}=\Delta\cup\{(X,Y),(Y,X)\}. \tag{89}
$$

服从这个关系的历史至多取两个值。若同时取两个不同值，则它们只能是 $X,Y$。实轴连通，连续像连通，而两个不同的态组成的集合不连通。故这种历史必为常值，两方向都安全。Lean 中等价地对连续目标读数使用介值定理。

若有最大安全关系 $R_*$，它须包含每个 $R_{XY}$。因此

<a id="eq-90"></a>

$$
R_*=\bigcup_{X,Y}R_{XY}=\mathcal D_d\times\mathcal D_d. \tag{90}
$$

在 $d\ge3$ 时，定理 17 的解析历史对每个指定方向都能反驳这个全关系的安全性。在 $d\le2$ 时，定理 12 保证全关系安全。

所以要区分两个问题。一是哪些给定限制恰好有效，二是所有有效限制能否有一个共同的最弱版本。后者依赖于是否允许跳变。

**[Lean 4](verification/PROOFS.md#sec-13-8)**　[`Paper.T27`](verification/formal/Unified/PaperExtension.lean#L146) · [`Arcs.edge_pair`](verification/formal/Unified/Greatest.lean#L16) · [`Arcs.edge_three`](verification/formal/Unified/Greatest.lean#L24) · [`Arcs.edge_protects`](verification/formal/Unified/Greatest.lean#L29) · [`Arcs.greatest_full`](verification/formal/Unified/Greatest.lean#L51) · [`Arcs.greatest_iff`](verification/formal/Unified/Greatest.lean#L57)

<a id="sec-14"></a>

## 14  形式化范围与复验

#### 从数学对象到 Lean 声明

证明使用 Lean 4.24.0 [\[10\]](#ref-10) 和固定版本的 mathlib [\[11\]](#ref-11)。在有限非空指标集上，态为复矩阵连同半正定性和迹一证明。等谱断言按每个实数分别比较本征值索引的个数，因而保留零谱层和简并度。

工程保留 [\[1\]](#ref-1) 的 36 个和 [\[2\]](#ref-2) 的 16 个源码模块。统一理论有 87 个证明模块及一个汇总导入模块。验证使用与两篇原稿相同的 mathlib 提交。

#### 哪些步骤接受了检查

Paper.lean 和 PaperExtension.lean 按 D1–D7、T1–T27 逐条核对定义和主定理。中英文逐式审校表将每条显示公式、关键中间步骤和适用条件链接到对应声明。参数取值、量词次序和等号条件均列入检查。

在仅含外部依赖的环境中，内核重放 140 个项目模块的 2,422 个声明。另核验 583 个不同的定理名，其中统一理论 518 个，两篇原稿 65 个。传递公理仅有命题外延、经典选择和商类型相容性。

#### 验证的边界

内核保证形式命题与证明相符。自然语言与 Lean 的对应另经审校。第 11.10 节引用的外部解析延拓论证、图的渲染和数值点位、有限精度推断与实验假设的物理真实性均不在此次内核证明范围内。

[逐式审校](REVIEW.md) · [复验说明](verification/README.md) · [声明签名](verification/SIGNATURES.txt) · [内核重放](verification/REPLAY.txt)

**[Lean 4](verification/PROOFS.md#sec-14)**　[`Paper.D1`](verification/formal/Unified/Paper.lean#L28) · [`Paper.D7`](verification/formal/Unified/PaperExtension.lean#L93) · [`Paper.T1`](verification/formal/Unified/Paper.lean#L55) · [`Paper.T12`](verification/formal/Unified/PaperExtension.lean#L24) · [`Paper.T19`](verification/formal/Unified/PaperExtension.lean#L97) · [`Paper.T24`](verification/formal/Unified/PaperExtension.lean#L134) · [`Paper.T27`](verification/formal/Unified/PaperExtension.lean#L146)

<a id="sec-15"></a>

## 15  讨论与结论

#### 定义统一到什么程度

对最大混合参照和同一不变评分空间，定义 3 用非负测度保留两项信息。权重 $b\delta_b$ 给出先验 $b$ 的预测增益，$dt/\ln2$ 给出以比特计的相对熵。单次最优增益与比特数的归一化不同。

若第二种制备任意，两个谱不足以确定相对本征基。等先验下，取两次 $|0\rangle$ 的预测总量为零，改为 $|0\rangle$ 与 $|1\rangle$ 后总量为一，输入仍全为纯态。共同幺正作用保持式（2）的最优值。

#### 守恒命题的层次

若要保证对固定族、任意子族或所有服从端点约束的历史都能互推，分别使用式（45）、（46）、（47）。只允许连续历史时改用式（88），此时三维起不再有最大的允许关系。若希望从操作规则推出两项守恒等价于等谱，定理 15、16 可以绕开精确混合与实际访问。定理 7 则在自己的动力学与制备条件下直接推出守恒。

对尚未选定的历史族，若只能做一次性同类读数，定理 20 给出最坏情形的代价。若历史族已固定，定理 21 给出例外集。将两种原始读数都列入已知条件会改变问题，三维的结论尤其依赖历史是否连续。

#### 结论

有限维整态的谱及其重数是这些守恒判据共同确定的对象。固定群下，称和序仍可彼此转移。由总量守恒本身推不出子系统守恒、引力质量或空间尺度的变化规律，后两者还需 [\[1\]](#ref-1) 的物理约束与独立标定。

**[Lean 4](verification/PROOFS.md#sec-15)**　[`identical_total`](verification/formal/Unified/Contrast.lean#L10) · [`orthogonal_total`](verification/formal/Unified/Contrast.lean#L23) · [`pair_conservation`](verification/formal/Unified/Binary.lean#L97) · [`Paper.T14`](verification/formal/Unified/PaperExtension.lean#L40) · [`Paper.T20`](verification/formal/Unified/PaperExtension.lean#L105) · [`Paper.T24`](verification/formal/Unified/PaperExtension.lean#L134) · [`Paper.T27`](verification/formal/Unified/PaperExtension.lean#L146)

<a id="sec-refs"></a>

## 参考文献

<a id="ref-1"></a>

\[1\] [《称序守恒、引力质量与空间尺度》](https://github.com/beiyu252/papers/tree/aa3e8eb364126bd4de329bddc9659ed24ab9f5aa/symmetry-order) 预印本 5.5 (2026), 第 3–5, 23–25 节。

<a id="ref-2"></a>

\[2\] [《称序守恒定律》](https://github.com/beiyu252/papers/tree/aa3e8eb364126bd4de329bddc9659ed24ab9f5aa/symmetry-order-conservation-law) 预印本 1.1 (2026), 第 1–2, 5–6, 17 节。

<a id="ref-3"></a>

\[3\] S. D. Personick. [Application of quantum estimation theory to analog communication over quantum channels](https://doi.org/10.1109/TIT.1971.1054643). IEEE Transactions on Information Theory 17, 240–246 (1971).

<a id="ref-4"></a>

\[4\] M. D. Reid and R. C. Williamson. [Information, divergence and risk for binary experiments](https://jmlr.org/papers/v12/reid11a.html). Journal of Machine Learning Research 12, 731–817 (2011).

<a id="ref-5"></a>

\[5\] T. Nishiyama and I. Sason. [On relations between the relative entropy and χ²-divergence, generalizations and applications](https://doi.org/10.3390/e22050563). Entropy 22, 563 (2020).

<a id="ref-6"></a>

\[6\] G. Gour, I. Marvian and R. W. Spekkens. [Measuring the quality of a quantum reference frame: The relative entropy of frameness](https://doi.org/10.1103/PhysRevA.80.012307). Physical Review A 80, 012307 (2009).

<a id="ref-7"></a>

\[7\] R. Bhatia. [Matrix Analysis](https://doi.org/10.1007/978-1-4612-0653-8). Graduate Texts in Mathematics 169. Springer (1997), chapter II.

<a id="ref-8"></a>

\[8\] D. M. Reich, G. Gualdi and C. P. Koch. [Minimum number of input states required for quantum gate characterization](https://doi.org/10.1103/PhysRevA.88.042309). Physical Review A 88, 042309 (2013).

<a id="ref-9"></a>

\[9\] J. Watrous. [The Theory of Quantum Information](https://doi.org/10.1017/9781316848142). Cambridge University Press (2018), chapters 2–3.

<a id="ref-10"></a>

\[10\] L. de Moura and S. Ullrich. [The Lean 4 theorem prover and programming language](https://doi.org/10.1007/978-3-030-79876-5_37). CADE 28, LNCS 12699, 625–635 (2021).

<a id="ref-11"></a>

\[11\] The mathlib community. [The Lean mathematical library](https://doi.org/10.1145/3372885.3373824). CPP 2020, 367–381 (2020).
