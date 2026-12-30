# 称序信息的统一定义与守恒定理

**从二元预测增益到量子相对熵**

预印本 1.1 · 2026 年 12 月 30 日 · 未经同行评议

[PDF](paper.pdf) · [English](paper.en.md) · [Typst](paper.typ) · [形式化与复验](verification/) · [证明索引](verification/PROOFS.md) · [逐式审校](REVIEW.md)

<a id="sec-front"></a>

## 摘要

有限维量子系统的称序信息有两种度量方式。一种测量单态相对最大混合参照的二元预测增益，另一种计算群平均前后的相对熵。固定同一个不变评分空间后，一族二元实验可逐项给出这两种定义下的称与序。

把制备先验记为 $t$，最优增益记为 $G_t$。在等先验处读取增益，得到预测称序和。对增益与先验的比值积分并换算单位，得到以比特计的熵亏损。即使密度矩阵有核，该恒等式仍然成立。

<a id="eq-u1"></a>

$$
\log_2 d-S_{\mathrm{vN}}(\rho)=\frac{1}{\ln 2}\int_0^1\frac{G_t(\rho)}{t}\,dt.
$$

在 $d$ 维，任意 $d-1$ 个互异内点先验的精确增益即可判定两态是否等谱。分别以 $d-1$ 个互异正比例将待测态掺入最大混合态，所得熵也有同样的判别力。对混合封闭且曾达到最大混合态的历史族，等先验增益或熵亏损在全族守恒，均等价于每条历史等谱。在另一组制备与演化条件下，逼近最低重叠即可推出全部容许先验测度的总量守恒。

Lean 4 证明覆盖主要定理、通道判据、重构算例和三维反例。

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
- [11  形式化范围与复验](#sec-11)
- [12  讨论与结论](#sec-12)
- [参考文献](#sec-refs)

#### 记号约定

物理时间记为 $s$，先验 $t$ 是制备 $\rho$ 的概率，混合比例 $r$ 是在待测输入中保留 $\rho$ 的份额。三者相互独立。物理维数固定为 $d\ge 1$，$a=1/d$，$u=aI$。谱一律包括重数和零值。

$\ln$ 表示自然对数。冯·诺依曼熵和通常的量子相对熵 $D_2$ 以比特计，角标 2 仅指对数底。群上的概率测度为 $\mu$，先验上的加权测度为 $\nu$。

#### 阅读路径

逐项对应见定理 3，两态比较见定理 4、5、8、10，整族历史见定理 6，制备假设见定理 7。页底的 Lean 链接直达源码。D1–D3、T1–T11 分别对应定义和定理。

<a id="sec-1"></a>

## 1  问题、已有工作与主要结果

在一个封闭的量子实验中，可以问测量结果能使预测误差减少多少，也可以问整态距离最大混合态还差多少熵。前者依赖制备协议和损失函数，后者只依赖谱。若要比较两种守恒律，第一步是固定它们共同描述的实验。

#### 两种出发点

文献 [\[1\]](#ref-1) 第 23 至 25 节通过受限评分和剩余实验定义称与序，其单态版本以 $u$ 为独立参照。文献 [\[2\]](#ref-2) 第 1 节对紧群平均态 $\sigma$ 定义 $D_2(\sigma\Vert u)$ 和 $D_2(\rho\Vert\sigma)$。本文将前者的评分限制取为同一群作用的不变空间，由此实现逐项对应。文献 [\[1\]](#ref-1) 第 3 节的非线性尺度分解另见第 8 节。

量子平方损失估计可追溯至 Personick [\[3\]](#ref-3)。二元实验中的风险与散度已有系统理论 [\[4\]](#ref-4)。相对熵与卡方散度的积分关系见 [\[5\]](#ref-5)。群平均带来的熵增量正是相对熵不对称度 [\[6\]](#ref-6)。这些结果为下面的换算提供背景。

#### 本文的三个问题

首先，同一实验能否分别给出两种定义下的称和序？第 2 至 4 节构造两项优化及其先验积分。其次，哪些有限数据决定严格等谱？第 5 至 6 节用预解式和两次罗尔定理回答，并区分两个时刻与整个历史族。最后，哪些物理条件会强制守恒？第 7 节给出实际准备条件，第 8 至 10 节讨论尺度、通道与反例。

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

**[Lean 4](verification/PROOFS.md#sec-3-1)**　[`rotation_coordinates`](verification/formal/Unified/Qubit.lean#L181) · [`Qubit.average`](verification/formal/Unified/Qubit.lean#L61) · [`rotation_gain`](verification/formal/Unified/Qubit.lean#L196) · [`rotation_entropy`](verification/formal/Unified/Qubit.lean#L215) · [`distinct_crossings`](verification/formal/Unified/Qubit.lean#L167)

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

无需可微性。关键是全族守恒覆盖混合历史。第四项要求每个测度分别守恒。任取一个固定测度并无同样保证，例如零测度的总量恒为零。只比较两态的局限见第 10 节。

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

## 11  形式化范围与复验

#### 从数学对象到 Lean 声明

证明使用 Lean 4.24.0 [\[10\]](#ref-10) 和固定版本的 mathlib [\[11\]](#ref-11)。在有限非空指标集上，态为复矩阵连同半正定性和迹一证明。等谱断言按每个实数分别比较本征值索引的个数，因而保留零谱层和简并度。

工程原样收录 [\[1\]](#ref-1) 的 36 个模块及 [\[2\]](#ref-2) 的 16 个模块，另有 38 个统一理论证明模块和一个汇总导入模块。前者的制备与评分、后者的谱统计与最低层论证，分别通过同一密度矩阵的谱见证与实迹配对衔接。

#### 哪些步骤接受了检查

证明文件 Paper.lean 按 D1–D3 和 T1–T11 逐条重述定义和主定理，再调用证明库核验。逐式审校表链接到每个显示公式的推导。本次补证包括式（4）的余项与唯一性、奇异态的支撑与相对熵、线性重构的唯一解、最低重叠条件的等价性及两幅图的解析依据。

在仅含外部依赖的环境中，Lean 内核重放 91 个项目模块的 1,742 个不同声明。另核验 315 个互异名称均为定理，其中统一理论 250 个，两篇原稿 65 个。传递公理仅有命题外延、经典选择和商类型相容性。

#### 验证的边界

内核检查 Lean 命题及证明，论文与这些命题之间的对应由审校核对。图形渲染、文献评述、噪声下的统计可行性和制备假设的物理真实性不在证明范围内。复验说明列出版本、命令、声明签名和完整重放记录。

[逐式审校](REVIEW.md) · [复验说明](verification/README.md) · [声明签名](verification/SIGNATURES.txt) · [内核重放](verification/REPLAY.txt)

**[Lean 4](verification/PROOFS.md#sec-11)**　[`Paper.D1`](verification/formal/Unified/Paper.lean#L28) · [`Paper.T1`](verification/formal/Unified/Paper.lean#L55) · [`Paper.T3`](verification/formal/Unified/Paper.lean#L96) · [`Paper.T6`](verification/formal/Unified/Paper.lean#L147) · [`Paper.T7`](verification/formal/Unified/Paper.lean#L159) · [`Paper.T11`](verification/formal/Unified/Paper.lean#L224)

<a id="sec-12"></a>

## 12  讨论与结论

#### 定义统一到什么程度

对最大混合参照和同一不变评分空间，定义 3 用非负测度保留两项信息。权重 $b\delta_b$ 给出先验 $b$ 的预测增益，$dt/\ln2$ 给出以比特计的相对熵。单次最优增益与比特数的归一化不同。

若第二种制备任意，两个谱不足以确定相对本征基。等先验下，取两次 $|0\rangle$ 的预测总量为零，改为 $|0\rangle$ 与 $|1\rangle$ 后总量为一，输入仍全为纯态。共同幺正作用保持式（2）的最优值。

#### 守恒命题的层次

两张任意态之间，所有测度下的总量分别相同等价于等谱。固定一个测度通常不足。对混合封闭且达到 $u$ 的历史族，或对由保单位通道联系的一对态，额外的结构使两种单标量守恒可以互推。实际准备定理则直接导出等谱，进而导出全部这些总量的守恒。

文献 [\[2\]](#ref-2) 定理 18 对单条完整常系数线性轨道另有解析论证。定理 6 用的是全族混合假设，本工程未形式化该单轨道解析论证。若先改用共同支撑，再改变维数和最大混合参照，则预测值也可能改变。

#### 结论

有限维整态的谱及其重数是这些守恒判据共同确定的对象。固定群下，称和序仍可彼此转移。由总量守恒本身推不出子系统守恒、引力质量或空间尺度的变化规律，后两者还需 [\[1\]](#ref-1) 的物理约束与独立标定。

**[Lean 4](verification/PROOFS.md#sec-12)**　[`identical_total`](verification/formal/Unified/Contrast.lean#L10) · [`orthogonal_total`](verification/formal/Unified/Contrast.lean#L23) · [`pair_conservation`](verification/formal/Unified/Binary.lean#L97) · [`universal_iff`](verification/formal/Unified/Master.lean#L31) · [`family_total_iff`](verification/formal/Unified/Correspondence.lean#L74) · [`drift_iff_every_total`](verification/formal/Unified/Correspondence.lean#L98)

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
