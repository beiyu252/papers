# 称序守恒定律的量子判据与引力质量的尺度极限

**含引力结合能的守恒判据与 Lean 形式化证明**

预印本 · 第 2.1 版 · 2026 年 12 月 26 日 · 未经同行评议

### 摘要

对一个结构信号作群平均，将不变分量和正交余项的平方范数分别称为对称结构信息与有序结构信息。本文研究二者之和在何种演化下守恒，以及怎样由其尺度依赖恢复可独立测量的物理量。

对同维有限量子通道，令 $F_c(\rho)=\operatorname{Tr}[\rho^2(I+c\rho^2)^{-1}]$。当 $0\le c\le4/3$，若最大混合态、一个谱简单的对角态及其本征基中的等幅纯叠加态分别保持该标量，则通道为幺正共轭。每个更大的参数都有两能级反例。我们给出钻石范数误差界，证明一般情形的平方根阶与临界两能级情形的四次根阶均不可改进。

在球对称爱因斯坦星团的指定分支上，设 $D_t(s)$ 为尺度 $s$ 的空间曲率称序总量，$q$ 为面积半径对固有距离的导数，$\epsilon$ 为物质能量密度。由场方程、独立标准体和局部仪器得到

$$
E_t=\int_{\Sigma_t}q\,\epsilon\,dV_h
=\frac{3}{2\sqrt2\,\pi^2G}\lim_{s\to\infty}sD_t(s).
$$

等式容许正无穷。逐尺度守恒使右端与时刻无关，故包含引力结合效应的总能量守恒。有限性等价于 $sD_t(s)$ 在大尺度有界，严格正性可由单个正尺度的非零读数判定。沿任意趋于无穷的尺度序列也能完成检验，并得到最优误差系数。

非紧正密度解、平直真空与闭合无边界宇宙分别揭示有限性、严格正性与标定唯一性的限制。同一剖面整体伸缩时，若始终有有限径向质量极限，能量与尺度成比例。共用固有时间时，外层径向与切向零能量条件分别给出非正与非负界，两者合用迫使极限为零。量子和引力部分各有前提。文中列出 Lean 重验结果。

**关键词**　称序守恒　群平均　量子通道　准局域质量　引力结合能　形式化证明

---

## 1　问题与研究背景

一组旋转可以抹去方向，却保留旋转平均。相位平均可以消去相干项，却保留对角成分。若分别记录保留和消去的两部分，它们的强度能否严格互补？若互补性在少数输入上成立，能否断定整个物理过程都保存信息？把同一思路用于空间曲率时，它又能决定多少引力能量？本文依次研究这三个问题。

### 1.1　用语与已知结果

“称”是对给定对称操作取平均后留下的结构。“序”是相对于该对称性的偏离。有序一词在这里不涉及热力学熵减。改变所选对称操作，通常会改变两个分量。总强度只取决于原始信号。量子态纯度、群平均与不对称性度量已有充分研究 [1–3]。“称序守恒定律”在本文指满足给定演化条件时的守恒命题。分解恒等式本身没有时间信息。

少量输入态表征量子门的方法已有先例。Reich、Gualdi 与 Koch 研究了目标门的表征 [4]，Goerz、Reich 与 Koch 在耗散控制中使用了三种输入 [5]。Mayer 与 Knill 从若干态的保真度约束过程保真度 [6]，Wallman 等通过纯度表征噪声的幺正性 [7]。本文沿用非简并混合态、相干态和最大混合态的设计。这里不指定目标门，只比较每种输入在映射前后的一个标量。我们求使判据普遍有效的参数范围及误差指数。三个标量不能识别具体是哪一个幺正算符。

在广义相对论中，准局域质量、边界能量与封闭宇宙的整体量需要分别定义 [12–14]。本文选取球对称的米斯纳–夏普质量作为独立比较量，推导它与结构信息之间的关系。推导中不用正则哈密顿量、净引力通量或远处光线散射。

### 1.2　适用范围与约定

量子部分将整个被研究系统的操作描述为完全正保迹映射。允许检验的映射包括有噪声的过程。几何部分采用号差 $(-,+,+,+)$，令光速为 1，$G$ 为牛顿引力常数。参数 $c$ 始终表示探针响应参数。空间固定指在同一组随体标记下，所有空间方向的固有距离均不随时间变。该条件允许各位置的钟速随时间变化。

本文把所有相关物质与引力计入整体。所谓孤立，指没有外部驱动或与外界的能量交换。该定义包括无边界的整个空间。若把“总质量有限”纳入孤立的定义，有限性问题就已在定义中得到回答。

附录 D 区分探测长度、物体尺寸与实际膨胀，分别检验同一种观测量的两种制备和运动空间中的能量关系。

---

## 2　称与序的正交分解

设 $\mathcal H$ 是实或复希尔伯特空间，紧群 $\mathcal G$ 以强连续的正交或幺正表示 $V_g$ 作用其上。以归一化 Haar 测度定义

$$
P X=\int_{\mathcal G} V_gX\,dg,\qquad Q=I-P,\qquad
S(X)=\|PX\|^2,\quad O(X)=\|QX\|^2 .
$$

左不变性给出 $V_hPX=PX$，故 $P^2=P$。由 $V_g^\dagger=V_{g^{-1}}$ 及反演不变性，$P^\dagger=P$。因此 $P$ 恰投影到不动向量空间。有限群下积分为算术平均。

**定理 1（称序守恒）**　第一式适用于任意时刻的正交投影 $P_t$，第二式取上述群平均。

$$
S_t+O_t=\|X_t\|^2,\qquad
O(X)=\frac12\int_{\mathcal G}\|X-V_gX\|^2\,dg .
\tag{1}
$$

若物理演化 $X_t=W_t X_0$ 中 $W_t$ 是等距线性映射，则总量严格守恒。反过来，若同一线性映射对所有初始信号都保持此和，它必等距。两种陈述均无需 $W_t$ 与 $P$ 对易。

**证明**　两分量的内积为 $\langle X,P_t(I-P_t)X\rangle=0$。展开群平均距离，利用 $\langle X,PX\rangle=\|PX\|^2$ 即得第二式。范数守恒的逆命题由极化恒等式给出。投影恒等式本身没有规定演化，动力学内容在于识别哪些映射满足等距条件。$\square$

### 2.1　对称操作可变时的交换

若轨道可微且 $P$ 固定，则 $\dot S=2\operatorname{Re}\langle PX,\dot X\rangle$，等距演化下 $\dot O=-\dot S$。若投影变化，仍有总和恒等式，单项变化中还要计入测量基准的改变。

以量子比特为例，取共轭群 $\{I,Z\}$，其中 $Z=\operatorname{diag}(1,-1)$。纯态振幅为 $(\cos\theta,\sin\theta)$，信号取密度矩阵，范数取希尔伯特–施密特范数。直接求得

$$
S=1-\tfrac12\sin^2(2\theta),\qquad O=\tfrac12\sin^2(2\theta).
$$

从 $\theta=0$ 到 $\pi/4$，有一半总强度从对角分量转移至非对角分量。总信息守恒允许结构发生实际变化。

![图 1　相位平均下的两种强度。在 π/4 处，两者各为 1/2，整个区间的总和均为 1。](figures/split.svg)

*图 1　相位平均下的两种强度。在 π/4 处，两者各为 1/2，整个区间的总和均为 1。*

---

## 3　量子实现与尺度约束

令 $\rho$ 为正的迹类密度算符，$\operatorname{Tr}\rho=1$。在希尔伯特–施密特空间上取 $V_g X=U_gXU_g^\dagger$。由谱函数演算定义

$$
Y_c(\rho)=\rho(I+c\rho^2)^{-1/2},\qquad f_c(x)=\frac{x^2}{1+cx^2},\qquad c\ge0.
$$

定义 $S_c=\|P Y_c\|_2^2$，$O_c=\|(I-P)Y_c\|_2^2$，下标 2 表示希尔伯特–施密特范数。由式（1），若 $p_j$ 为 $\rho$ 的本征值，则

$$
F_c=S_c+O_c=\sum_j f_c(p_j)\le\sum_j p_j^2\le1.
\tag{2}
$$

任意时变幺正共轭也以相同方式作用于 $Y_c$，所以每个 $c$ 的总量守恒。此处没有要求演化形成时间平移群。$c=0$ 给出纯度。有限维时若将 $\rho$ 关于 $I/d$ 中心化，总强度变为 $\operatorname{Tr}\rho^2-1/d$，守恒判定相同。

### 3.1　一个本征值的不同尺度响应

取无量纲灵敏度 $\sigma>0$，记 $c=\sigma^4$，$\Phi(v)=v^2/(1+v^2)$。单个本征值 $p$ 的响应 $y=\Phi(\sigma^2p)$ 满足

$$
y(b\sigma)=\frac{b^4y(\sigma)}{1+(b^4-1)y(\sigma)},\qquad
\frac{dy}{d\ln\sigma}=4y(1-y).
\tag{3}
$$

于是 $D(\sigma)=\sigma^{-3}\sum_j y_j=\sigma F_{\sigma^4}$。以 $m_n=\sum_j y_j^n$、$\Delta m_n=m_{n+1}-m_n$ 记各阶矩，逐项计算得

$$
\frac{d m_n}{d\ln\sigma}=4n(m_n-m_{n+1}),\qquad
(-1)^k\Delta^k m_n=\sum_j y_j^n(1-y_j)^k\ge0 .
$$

这里 $n\ge1$，$k\ge0$。在紧尺度区间上可用常数乘 $p_j^2$ 支配各项及一阶导数。式（3）针对单个响应，对不同本征值求和后不能直接套用同一非线性公式。

### 3.2　全尺度积分

由非负性交换求和与积分。对 $p>0$ 换元 $u=\sigma\sqrt p$，得到

$$
\int_0^\infty D(\sigma)\,\frac{d\sigma}{\sigma}
=\kappa\,\operatorname{Tr}\rho^{3/2},\qquad
\kappa=\int_0^\infty\frac{du}{1+u^4}=\frac{\pi}{2\sqrt2}.
\tag{4}
$$

因此量子全尺度积分有限且不超过 $\kappa$。下面只在一个选定尺度检验三个输入，无须先知道整个谱。

---

### 3.3　从一组基的迹条件到群平均

式（2）与（4）的 Lean 证明可以从更少的输入开始。设 $A$ 是任意复希尔伯特空间上的有界正算子，$(b_j)_{j\in J}$ 是一组希尔伯特基，只给定 $\sum_j\langle b_j,A b_j\rangle=1$。允许 $J$ 不可数。求和指有限子集上的部分和所取的极限。

**紧性与谱。** 正性给出

$$
\|A b_j\|^2\le\|A\|\langle b_j,A b_j\rangle,\qquad
\sum_j\|A b_j\|^2\le\|A\|.
$$

保留有限多列的算子是有限秩的。丢弃部分的算子范数被剩余各列平方范数之和的平方根控制，故 $A$ 紧。把极大正交本征族的正交补作为限制空间，若限制非零，紧性给出另一本征向量，矛盾。于是可选取完整的本征基。对角展开与非负换序给出 $\sum_j p_j=1$，只有非零本征值需要按自然数枚举。零空间可以不可分。

**算符的确定。** 对 $c\ge0$，在每个本征空间上取标量 $(1+cp^2)^{-1/2}$。所得正算子 $B$ 满足 $B^2(I+cA^2)=I$。任一正解都与自身平方对易，并在各谱子空间上取同一正平方根，故 $B$ 唯一。这样得到的 $Y_c=AB$ 及 $A^{3/2}$ 都与坐标无关。证明入口见 [紧性](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/CompactOperator.lean#L85)、[正根唯一性](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/InverseRoot.lean#L116)及[算子总定理](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/DensityTheorem.lean#L30)。

**强连续性。** 把希尔伯特–施密特算子 $T$ 写成平方可和列族 $(Tb_j)_j$。利用帕塞瓦尔恒等式和两次非负求和换序，取伴随、换正交基及幺正共轭均保持列平方和。原空间中 $U_g$ 强连续，因而每个 $U_gTU_g^\dagger b_j$ 连续。有限列逼近给出列空间中的弱连续性。由下式再得强连续性。

$$
\|V_gT-V_hT\|_2^2=2\|T\|_2^2-2\operatorname{Re}\langle V_gT,V_hT\rangle_2 .
$$

由此可以在列空间内积分，再把结果作用到任意向量。[连续性证明](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/StrongContinuity.lean#L78)和[群平均定理](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/HaarSignal.lean#L69)把这一构造接回式（1）和（2）。极限过程中没有将无穷维态截断成固定大小的矩阵。

---

## 4　三态判据与精确尺度边界

设 $d\ge2$，$\mathcal E:M_d(\mathbb C)\to M_d(\mathbb C)$ 完全正且保迹。取任一正交归一基 $|i\rangle$，制备

$$
u=I/d,\quad D=\operatorname{diag}(p_1,\ldots,p_d),\quad
P_+=|+\rangle\langle+|,\qquad |+\rangle=d^{-1/2}\sum_i|i\rangle .
\tag{5}
$$

其中 $p_1>\cdots>p_d\ge0$，$\sum_i p_i=1$。可取 $p_i=2(d+1-i)/[d(d+1)]$。$P_+$ 是秩一态，与作用于算符空间的群平均投影 $P$ 不同。

**定理 2（三个标量的充分性）**　固定任一 $0\le c\le4/3$。以下条件等价。

1. 对式（5）的三个输入 $X$，分别有 $F_c(\mathcal E(X))=F_c(X)$。
2. 存在一个幺正矩阵 $U$，对所有 $X$ 有 $\mathcal E(X)=UXU^\dagger$。
3. 对所有密度矩阵及所有 $c'\ge0$，$F_{c'}$ 都守恒。

对于每个 $c>4/3$，都有二能级通道和符合式（5）的输入使第一条成立而第二条失败。因此统一适用于所有此类输入设计的参数区间恰为 $[0,4/3]$。[Lean 判据](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L107)也可由[任意正交归一基下的证明](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/ExtensionProof.lean#L72)核验。

### 4.1　主序所需的标量不等式

为证明定理，令 $x,y\ge0$，$x+y\le1$。直接相减得到

$$
f_c'(x)-f_c'(y)=2(x-y)R_c(x,y),
$$

$$
R_c=\frac{1-2cxy-c^2xy(x^2+xy+y^2)}
{(1+cx^2)^2(1+cy^2)^2}.
\tag{6}
$$

置 $a=xy$、$b=x+y$。有 $a\le1/4$，$a(b^2-a)\le a(1-a)\le3/16$。分子至少为 $(1+c/4)(1-3c/4)+2c(1/4-a)$。又有 $1/4-a\ge(x-y)^2/4$，且 $(1+cx^2)(1+cy^2)=1+cb^2-ca(2-ca)\le1+c$。故在定理的区间上

$$
R_c(x,y)\ge K_c+\frac{c(x-y)^2}{2(1+c)^2},
\qquad K_c=\frac{(1+c/4)(1-3c/4)}{(1+c)^2}.
\tag{7}
$$

即使在端点，$x\ne y$ 时右侧仍为正。这里使用了本征值之和的约束。只要求 $f_c$ 在整个单位区间凸，会得到较窄的范围。

---

## 5　从谱的主序到幺正共轭

对降序概率向量 $x,z$，记 $x\succ z$ 表示 $h_i=\sum_{j\le i}(x_j-z_j)\ge0$ 且 $h_d=0$。仍记 $F_c(x)=\sum_i f_c(x_i)$。设 $g_x$ 是 $x$ 相邻严格不同分量的最小正差，对常向量约定此差为零。

**引理 1（定量主序）**　记 $\Delta_2=\|x\|_2^2-\|z\|_2^2$。当 $x\succ z$ 且 $0\le c\le4/3$ 时，

$$
F_c(x)-F_c(z)\ge k_x\Delta_2,\qquad
k_x=K_c+\frac{c\,g_x^2}{8(1+c)^2}.
\tag{8}
$$

**证明**　置 $w(t)=(1-t)x+tz$，$\delta_i=w_i-w_{i+1}$。将导数沿线段积分并对分量作分部求和，得

$$
F_c(x)-F_c(z)=2\int_0^1\sum_{i<d}h_i\delta_i R_c(w_i,w_{i+1})\,dt .
$$

将式（7）代入。常数项给出 $K_c\Delta_2$。利用 $\delta_i\ge(1-t)(x_i-x_{i+1})$，另得下界 $c\sum_{i<d} h_i(x_i-x_{i+1})^3/[4(1+c)^2]$。再用 $2\sum h_i(x_i-x_{i+1})=\Delta_2+\|x-z\|_2^2$ 即得式（8）。同理 $\Delta_2=\|x-z\|_2^2+2\sum h_i(z_i-z_{i+1})$。若 $x\ne z$，则 $x$ 不可能为常向量，故 $k_x>0$ 且 $\Delta_2>0$。这证明了严格下降。$\square$

### 5.1　定理 2 的正向证明

任何概率向量都主序于均匀向量。第一项测试和引理 1 迫使 $\mathcal E(u)=u$，故通道保单位算符。取任意态 $X$ 的本征基 $|i\rangle$ 和输出本征基 $|j'\rangle$。矩阵

$$
T_{ji}=\langle j'|\mathcal E(|i\rangle\langle i|)|j'\rangle
$$

非负，列和与行和均为 1。故输出谱 $z=Tx$ 满足 $x\succ z$ [8]。引理 1 使 $D$ 和 $P_+$ 的输出均与输入等谱。

将 $D$ 的输入与输出按相同降序排列。因 $p_i$ 两两不同，第一行的凸组合等于 $p_1$ 必须全取第一项，依次删行列可知 $T=I$。每个基投影的输出因正性而只能是对应的基投影。取通道的等距扩张 $V$ [9, 10]，于是 $V|i\rangle=|i'\rangle\otimes|e_i\rangle$。因 $P_+$ 的输出纯，所有单位向量 $e_i$ 必须共线。将各相位吸收入 $|i'\rangle$ 即得同一幺正算符。其余两个蕴含由式（2）直接得到。

---

## 6　超出边界时的反例

在二能级系统记 $P=P_+$、$Q=I-P$。以下构造均为完全正保迹映射。写 $f=f_c$，$x_\pm=1/2\pm z$。直接通分得到两个恒等式

$$
f(x_+)+f(x_-)-2f(1/2)
=\frac{z^2(4-3c+4cz^2)}{2(1+c/4)(1+cx_+^2)(1+cx_-^2)},
\tag{9}
$$

$$
f(x)+f(1-x)-f(1)
=\frac{v[c(c+2)v-2]}{(1+c)(1+cx^2)[1+c(1-x)^2]},\qquad v=x(1-x).
\tag{10}
$$

### 6.1　两类失效机制

**当 $4/3<c<2$。** 取 $z=\sqrt{(3c-4)/(4c)}\in(0,1/2)$，$D=\operatorname{diag}(1/2+z,1/2-z)$。作二元测量并按结果制备新态

$$
\mathcal E(X)=\operatorname{Tr}(PX)P+\operatorname{Tr}(QX)\,[2zP+(1-2z)Q].
$$

它固定 $P$，把 $u$ 和 $D$ 都送到 $(1/2+z)P+(1/2-z)Q$。这与 $D$ 等谱，而式（9）又使其与 $u$ 有相同的标量读数。通道没有保持 $u$ 本身，故非幺正。

**当 $c\ge2$。** 选 $x\in[1/2,1)$ 使 $x(1-x)=2/[c(c+2)]$。令 $\Delta$ 为对角去相干通道，取

$$
\mathcal E=(2x-1)\operatorname{id}+2(1-x)\Delta .
$$

它固定 $u$ 和任意对角 $D$，把 $P$ 送到谱为 $(x,1-x)$ 的混合态。由式（10）第三项测试也通过。两种构造合起来证明了定理 2 中的精确边界。

### 6.2　原测试集中的三个输入各有作用

在任意维度中，省略 $P_+$ 时可取 $D$ 基下的完全去相干。省略 $D$ 时可在含 $|+\rangle$ 的基下去相干。省略 $u$ 时，按 $P_+,I-P_+$ 测量，分别制备 $E_1=|1\rangle\langle1|$ 与 $(D-E_1/d)/(1-1/d)$。后者因 $p_1>1/d$ 为密度矩阵。此通道固定 $D$，把 $P_+$ 映为纯态，却将 $u$ 送到 $D$。这些例子说明本组测试不可直接删项，没有排除其他测试设计。

![图 2　式（9）的读数差随谱偏移量变化。圆点对应 c = 1.7 时一个非零偏移的等读数解。](figures/threshold.svg)

*图 2　式（9）的读数差随谱偏移量变化。圆点对应 c = 1.7 时一个非零偏移的等读数解。*

---

## 7　读数含误差时的稳定性

令 $\epsilon_X=|F_c(\mathcal E(X))-F_c(X)|$，其中 $X=u,D,P_+$。记 $g=\min_{i<d}(p_i-p_{i+1})$。写 $k_D,k_+$ 表示式（8）用于 $D$ 和 $P_+$ 的谱时的系数，后者取 $g_x=1$。引入

$$
a_c=K_c+\frac{c[1-(1/2+1/d)^2]}{8(1+c)^2},\qquad
b_c=\frac{c}{2(d-1)(1+c)^2}.
$$

当 $c=0$ 时略去涉及 $1/b_c$ 的项。当 $a_c=0$ 时略去涉及 $1/a_c$ 的项。记

$$
\eta=d\min\left\{\sqrt{\epsilon_u/a_c},\,(\epsilon_u/b_c)^{1/4}\right\},
\qquad
B_X=\frac{\epsilon_X+2\eta}{k_X}+\eta,\quad X=D,P_+ .
\tag{11}
$$

**定理 3（确定性误差界）**　固定式（5）的输入以及 $0\le c\le4/3$。存在幺正矩阵 $U$，令 $\mathcal U(X)=UXU^\dagger$，则

$$
\|\mathcal E-\mathcal U\|_\diamond
\le\min\left\{2,\ 6\left[\frac{d+1}{g^2} B_D+d B_{P_+}\right]\right\}.
\tag{12}
$$

钻石范数取不带 $1/2$ 的约定，即允许任意有限辅助系统的诱导迹范数上确界 [10]。该界适用于已知三个误差上界的实验，不包含从有限份样品估计谱函数的统计开销。常数依赖维数与谱隙，谱隙很小时上界可能退化到 2。见 [Lean 误差定理](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L114)与[式（12）的证明](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/Diamond.lean#L91)。

### 7.1　从最大混合态控制保单位性

令 $v$ 为 $\mathcal E(u)$ 的谱减去均匀向量，$w_i(t)=1/d+tv_i$。因 $\sum v_i=0$，

$$
\epsilon_u=\frac2d\int_0^1t\sum_{i<j}(v_i-v_j)^2R_c(w_i,w_j)\,dt .
$$

在 $0\le t\le1/2$ 上，$w_i+w_j\le1/2+1/d$。式（7）证明中保留的 $2c(1/4-w_i w_j)$ 因此至少为 $c[1-(1/2+1/d)^2]/2$。利用 $\sum_{i<j}(v_i-v_j)^2=d\|v\|_2^2$，得 $\epsilon_u\ge a_c\|v\|_2^2$。另由式（7）的平方差项积分，得

$$
\epsilon_u\ge\frac{c\sum_{i<j}(v_i-v_j)^4}{4d(1+c)^2}
\ge b_c\|v\|_2^4 .
$$

末步是对 $d(d-1)/2$ 对分量使用柯西不等式。因此 $W=\mathcal E(I)-I$ 满足 $\|W\|_2\le\eta$。

---

## 8　从三个误差到通道距离

### 8.1　将谱偏差化为交换子估计

对 $X=D,P_+$，按第 5 节构造矩阵 $T$，输入、输出谱记为 $x,y$。$T$ 列随机，行和偏离 1 的向量 $r$ 是 $W$ 在输出本征基上的对角，故 $\|r\|_2\le\eta$。从行和大于 1 的每行移去多余质量，再在各列内分给不足的行。总移出量与总需求相等，可按需求比例分配，得到双随机矩阵 $T'$。每一行的修改同号，故

$$
z=T'x,\qquad |z_i-y_i|\le |r_i|,\qquad \|z-y\|_2\le\eta.
$$

重排 $z$ 不改变谱函数或范数。对 $G_x(w)=F_c(w)-k_x\|w\|_2^2$，由 $0<k_x\le1$ 和 $0\le f_c'(w_i)\le2w_i$，在概率单纯形上 $\|\nabla G_x\|_2\le2$。由 $x\succ z^\downarrow$ 和式（8），$G_x(x)\ge G_x(z)$。因而

$$
\operatorname{Tr}X^2-\operatorname{Tr}\mathcal E(X)^2
\le(\epsilon_X+2\eta)/k_X .
\tag{13}
$$

取算子和表示 $\mathcal E(X)=\sum_a K_a X K_a^\dagger$，$\sum_a K_a^\dagger K_a=I$ [11]。令 $C_{ab}=K_a^\dagger K_b$。展开交换子，循环置换迹内因子，得到

$$
\frac12\sum_{a,b}\|[X,C_{ab}]\|_2^2
=\operatorname{Tr}[\mathcal E(X^2)\mathcal E(I)]-\operatorname{Tr}\mathcal E(X)^2\le B_X .
\tag{14}
$$

最后一步用了 $\mathcal E(X^2)\ge0$，其迹至多为 1，故由 $W$ 引起的修正至多为 $\eta$。

### 8.2　两个交换子控制离标量矩阵的距离

将任意矩阵 $C=L+N$ 分成对角和非对角部分。记 $\lambda=\operatorname{Tr}C/d$。逐项有 $\|N\|_2\le\|[D,C]\|_2/g$，且

$$
\|[P_+,L]\|_2^2=\frac{2}{d}\|L-\lambda I\|_2^2,\qquad
\|[P_+,N]\|_2\le\|N\|_2 .
$$

第二式可在 $P_+$ 的本征基中直接读出。运用三角不等式及 $(s+t)^2\le2s^2+2t^2$，得

$$
\|C-\lambda I\|_2^2\le\frac{d+1}{g^2}\|[D,C]\|_2^2+d\|[P_+,C]\|_2^2 .
\tag{15}
$$

---

## 9　误差指数与达到该阶的两能级例子

### 9.1　定理 3 的证明完结

令 $\tau_{ab}=\operatorname{Tr}C_{ab}/d$。这是迹为 1 的 Gram 矩阵。将式（15）左端对 $a,b$ 求和，记作 $L_*$。由 $\sum_{a,b}\|C_{ab}\|_2^2=\operatorname{Tr}\mathcal E(I)^2$，

$$
d(1-\lambda_{\max}(\tau))\le d(1-\operatorname{Tr}\tau^2)
= L_*-\|W\|_2^2\le L_* .
$$

酉混合各 $K_a$ 以使首项对应 $\tau$ 的最大本征值。取 $K_1=U|K_1|$ 的极分解，将部分等距延拓为幺正矩阵。令 $R=I-K_1^\dagger K_1$。则 $0\le R\le I$，$\operatorname{Tr}R\le L_*$，且 $\|K_1-U\|_\infty\le\|R\|_\infty$。此处下标 $\infty$ 表示算符范数。

对任意辅助系统与迹范数为 1 的输入，首项与幺正共轭之差的迹范数至多为 $2\|K_1-U\|_\infty$。其余项合计至多 $\sum_{a>1}\|K_a\|_\infty^2\le\operatorname{Tr}R$。所以钻石距离不超过 $3L_*$。代入式（14）、（15）即得式（12）。$\square$

### 9.2　平方根与四次根都不能普遍改进

取 $d=2$，$D=\operatorname{diag}(3/4,1/4)$。沿用第 6 节的 $P,Q$。对 $0<t<1$，定义

$$
b=\frac{t}{2(1+\sqrt{1-t^2})},\quad T_b=\operatorname{diag}(1-b,b) .
$$

$$
\mathcal E_t(X)=(1-t)X+t[\operatorname{Tr}(PX)P+\operatorname{Tr}(QX)T_b].
$$

此通道固定 $P$。$\mathcal E_t(D)$ 的对角差为 $(1-2tb)/2$，非对角元为 $t/4$。由 $(1-2tb)^2+t^2=1$，其谱与 $D$ 相同。$\mathcal E_t(u)$ 的谱为 $1/2\pm z_t$，其中

$$
z_t=\frac t4\sqrt{1+(1-2b)^2},\qquad
\inf_U\|\mathcal E_t-\mathcal U\|_\diamond\ge2z_t\ge t/2 .
$$

式（9）给出唯一非零误差 $\epsilon_u$。在 $0\le c<4/3$ 时它与 $t^2$ 同阶，在 $c=4/3$ 时与 $t^4$ 同阶。式（12）分别达到平方根和四次根阶，无法在这两个范围内统一提高指数。对 $d>2$ 的临界情形，$a_c>0$ 仍给出平方根上界，本文不主张其在每个固定维数中最优。

![图 3　通道距离下界与两条最大混合态误差曲线。双对数坐标下，三条曲线左端的斜率分别趋于 1、2 和 4。](figures/errors.svg)

*图 3　通道距离下界与两条最大混合态误差曲线。双对数坐标下，三条曲线左端的斜率分别趋于 1、2 和 4。*

---

## 10　守恒的对象与能量的标定

### 10.1　守恒量能恢复哪些观测

对 $c=0$，两个态 $\rho,\tau$ 及其等概率混合 $m$ 的总信息给出

$$
\operatorname{Tr}(\rho\tau)=
2F_0(m)-\tfrac12 F_0(\rho)-\tfrac12 F_0(\tau).
\tag{16}
$$

若通道保持统计混合并通过定理 2，式（16）随两态共同演化而守恒。若另有始终固定的参考态 $\tau$，并有可独立标定的读数 $A=aI+b\tau$，则 $\operatorname{Tr}[\rho(t) A]$ 守恒。该推论同样适用于固定参考态的实线性组合。物理问题在于什么实验选出了相应参考态、常数和单位。

在 $d$ 维中，选正交基，参考投影取各基向量及每对基向量的等幅实叠加与相对相位为 $\pi/2$ 的叠加。式（16）可以恢复所有矩阵元。这里的参考投影须同系统一起输运，或由独立程序保持固定。若参考也旋转，保持相对重叠不保证保持外部固定仪器的读数。

### 10.2　为什么仅有总信息不足以选定能量

取测得激发能差为 $E_1-E_0\ne0$ 的两能级装置。两个能量本征态对每个 $c$ 均有 $F_c=1/(1+c)$。若群平均为能量基的去相干，甚至各自的 $S_c$ 和 $O_c$ 都相同。总信息无法分辨这两个读数。

无限维时，取同一固定频率模式中的纯态 $\psi_N$，在粒子数 $2^j$ 处的概率为 $2^{-j}/(1-2^{-N})$，其中 $1\le j\le N$。所有这些态都具有相同的 $F_c$，而以同一个吸收器测得的平均激发数为

$$
\langle n\rangle_N=\frac{N}{1-2^{-N}}\longrightarrow\infty.
$$

无限叠加仍可归一，平均激发数却无穷。这里只比较测得的能量差。装置的基态没有提供宇宙的绝对零点。见[两能级反例](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/FunctionalCalculus.lean#L116)及[无界激发数反例](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/Pure.lean#L114)。

### 10.3　一般可逆演化的限制

若经典演化 $T_t$ 同时把记录 $X$ 与采样测度 $\mu$ 推送为 $X\circ T_t^{-1}$ 和 $(T_t)_*\mu$，换元即可保持平方范数。它保存的是被输运的记录。要让实时重测的曲率也给出相同读数，还须证明各时刻的几何满足相应条件。

---

## 11　空间曲率提供的两种结构读数

设 $(\Sigma,h)$ 为三维空间切片。将截面曲率按二平面的法向排列成算子 $K$。在将一个指标升起后，有

$$
K=\tfrac12 R_h I-\operatorname{Ric}_h,\quad A=\tfrac13\operatorname{tr} K=\tfrac16 R_h,\quad
B=\sqrt{\tfrac13\operatorname{tr}(K-AI)^2}.
\tag{17}
$$

局部标架作均匀旋转时，平均算子是 $AI$。以 $\operatorname{tr}(C^\dagger C)/3$ 为平方范数，标量部分和无迹部分的范数分别为 $|A|$ 与 $B$。二者可由空间测地线的偏离或小三角形的角盈测定。

### 11.1　响应、积分与量纲

令 $s>0$ 具有长度量纲，$a_S=|A|$、$a_O=B$。定义

$$
i_j(s,x)=\Phi(s^2a_j(x)),\qquad
D_j(s)=s^{-3}\int_\Sigma i_j(s,x)\,dV_h,\qquad j=S,O.
\tag{18}
$$

该设计先分解曲率，再分别使两个强度饱和。令 $g_s(v)=s^2v/\sqrt{1+s^4v^2}$。若把原始信号改成 $g_s(A)I+g_s(B)(K-AI)/B$，在 $B=0$ 时取第二项为零，式（18）就是对该信号使用式（1）。这里没有把曲率迹当作量子态概率。两个实现共用平方范数和响应函数，量纲与被测对象各自独立。

由式（3），同一点每个通道的一个尺度读数决定其他所有尺度。式（4）的换元和托内利定理给出

$$
J_j=\int_0^\infty D_j(s)\,\frac{ds}{s}
=\kappa\int_\Sigma a_j^{3/2}\,dV_h,\qquad
\int_0^\infty D_j(s)\,ds=\frac{\pi}{4}\int_\Sigma a_j\,dV_h .
\tag{19}
$$

第一种积分无量纲，第二种具有长度量纲。非负积分容许 $+\infty$。凡需使用有限实数守恒的地方，均另行检查有限性。

### 11.2　空间固定与总量守恒

记 $D=D_S+D_O$。[局部正交恒等式](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Intensity.lean#L98)及[积分等式](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ConservedSignal.lean#L27)说明，可直接累计响应的平方范数，无须分开保存两条曲线。若随体标记下空间度规逐时固定，$A,B$ 和固有体积元也固定。每个有限尺度积分及有限的 $J_S+J_O$ 因而逐时守恒。对无穷积分只能说两时刻的扩充实数相同。可用 $H(v)=v/(1+v)$、$H(\infty)=1$ 给出有界总读数。精确编码可逆，但接近饱和时有限精度难以分辨尾部大小。

---

## 12　从度规和物质条件出发

我们先研究单个时刻的数据。取 $G>0$，宇宙学常数为零，球对称、零移位。用径向固有距离 $\xi$ 和面积半径 $r$ 表示度规，球面面积为 $4\pi r^2$，允许正的钟速 $N$ 随位置和时间改变。

$$
d\ell_4^2=-N(t,\xi)^2dt^2+d\xi^2+r(\xi)^2d\Omega^2 .
$$

**输入条件。** 径向坐标遍及 $[0,\infty)$。中心有 $r(0)=0$、$q(0)=1$，其中 $q=dr/d\xi$。两者连续，正半轴上 $r>0$，$q>0$ 且 $q^2>2/3$。取足以作下列局部微分的正则性。物质密度 $\epsilon\ge0$，法向和径向场方程为 $G_{nn}=8\pi G\epsilon$、$G_{11}=0$。不要求总积分有限、渐近平直或存在类时 Killing 场。

Lean 中的 $q$ 是 $x=r^3$ 的函数，要求它在 $x>0$ 上连续可微。正交标架计算还用到 $N$ 及其对数径向导数的局部可微性。由斜率下界和中值定理，$r$ 严增且趋于无穷。由连续性，每个正半径都在图中出现。故可作全局径向换元。见[覆盖性](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/EinsteinInput.lean#L64)与[坐标对应](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/MeasuredMetric.lean#L62)。

### 12.1　由局部曲率得到质量剖面

在每个给定图中，空间系数不依赖图内时间，故外挠曲率为零。用无挠且度规相容的联络得到切向截面曲率 $k_T=(1-q^2)/r^2$、径向截面曲率 $k_R=-(dq/d\xi)/r$。法向场方程与直接求导给出

$$
8\pi G\epsilon=k_T+2k_R=3A,\qquad
m=\frac{r^3 k_T}{2G},\qquad \frac{dm}{d\xi}=4\pi r^2 q\epsilon .
\tag{20}
$$

这是该几何下的米斯纳–夏普质量 [12, 13]。上式也可由 $m=r(1-q^2)/(2G)$ 求导核对。以下撇号表示对 $r$ 求导，故 $m'=4\pi r^2\epsilon$。在式（17）中用主值 $k_T,k_R,k_R$，得

$$
A=\frac{2Gm'}{3r^2},\qquad
B=\sqrt2\,G\left\lvert\frac m{r^3}-\frac{m'}{3r^2}\right\rvert,\qquad
rk_T'=3(A-k_T).
\tag{21}
$$

[曲率计算](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/MetricCurvature.lean#L92)和[爱因斯坦张量计算](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/MetricCurvature.lean#L103)均从度规系数求导。[质量导数](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ProperVolume.lean#L74)由分量方程推出。这里的 $m$ 先是球上的几何量。它与独立标定的物理读数如何联系，留待第 13 节证明。

---

### 12.2　爱因斯坦星团与钟速

中性粒子在圆轨道上运动，轨道平面与两个运动方向均匀分布，构成爱因斯坦星团模型 [15, 16]。径向压力与宏观径向能流为零。规则中心给出 $m(0)=0$。由式（20）和 $\epsilon\ge0$，$m$ 不减。记 $u_r=Gm(r)/r$，则 $0\le u_r<1/6$，$q_*=\sqrt{2/3}<q\le1$。

径向场方程、自由圆轨道条件和切向应力分量给出以下关系，其中 $v$ 为相对于法向观察者的速率，$p_T$ 是每一切向主压力。

$$
\partial_r\log N=\frac{u_r}{r(1-2u_r)},\quad
q^2=1-2u_r,\quad v^2=\frac{u_r}{1-2u_r},\quad
p_T=\frac12\epsilon v^2 .
\tag{22}
$$

因 $v^2<1/4$，故主导能量条件成立。非负密度是物质假设。信息强度为非负数一事不会给出物质的符号。相关证明见[径向方程](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Orbit.lean#L114)、[横向压力](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Orbit.lean#L51)和[能量条件](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Realization.lean#L102)。

若各时刻的空间度规相同，式（22）右端也相同。对连续且归一为 $N(t,0)=1$ 的中心钟，对比两个时刻的 $\log N$，其差的空间导数和中心值都为零。由中值定理，二者相同。[中心钟证明](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Orbit.lean#L156)给出此模型内的结果。后文的能量恢复不需要预先作此归一。

### 12.3　引力结合效应进入哪一项

角向积分后 $dV_h=4\pi r^2dr/q$。在半径 $R$ 的球上，令 $I_R$ 为物质固有能量，$B_R$ 为非负的结合能大小。此处下标表示积分区域，结合能大小与各向异性强度 $B$ 有别。

$$
I_R=\int_{r\le R}\epsilon\,dV_h,\qquad
B_R=\int_{r\le R}(1-q)\epsilon\,dV_h,\qquad
m(R)=\int_{r\le R}q\epsilon\,dV_h .
$$

式（20）给出最后一个等式。球上有 $m(R)+B_R=I_R$，且 $m(R)\le I_R\le m(R)/q_*$。故各项在有限球上都有限。由单调收敛，令 $R\to\infty$，得到

$$
E+B_{\mathrm{bind}}=E_{\mathrm{prop}},\qquad
E\le E_{\mathrm{prop}}\le q_*^{-1}E,\qquad E=\lim_{R\to\infty}m(R).
$$

先用非负加法，待 $E$ 有限才能相减。此时引力对物质固有总和的修正为 $-B_{\mathrm{bind}}$。这给出该类切片上的整体关系，无须为一般时空指定局部引力能量密度。见[有限球](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteBall.lean#L60)与[全空间恒等式](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ProperVolume.lean#L71)。

---

## 13　由一圈自旋记录确定球上质量

如何检验第 12 节的几何量确实给出一个物理读数？先不使用曲率积分。取局部正交标架中的法向 $n$、径向 $e_1$ 与圆周切向 $e_3$。在赤道上令 $\Gamma=(1-v^2)^{-1/2}$，$U=\Gamma(n+v e_3)$，$Z=\Gamma(v n+e_3)$，$a_1=\partial_\xi\log N$。用固有时 $\tau$，轨道方位角满足 $\dot\varphi=\Gamma v/r$。由联络直接计算 [17, 18]，

$$
\nabla_U U=\Gamma^2(a_1-v^2q/r)e_1,\qquad
\frac{\langle Z,\nabla_U e_1\rangle}{d\varphi/d\tau}
=\Gamma(q-ra_1).
$$

取正向自由圆轨道 $v>0$，则第一式为零，故 $a_1=v^2q/r$。记 $\Omega=\langle Z,\nabla_U e_1\rangle$，有 $\Omega=\Gamma^2v(q/r-a_1)=vq/r$。在随行静止架中 $\nabla_U e_1=\Omega Z$，$\nabla_U Z=-\Omega e_1$。

**记录的定义。** 使自旋初始沿径向，取 $\varphi(0)=\beta(0)=0$。连续记录自旋相对随行标架的角 $\beta$，保留整圈数。要求 $\Sigma=\cos\beta\,e_1-\sin\beta\,Z$ 满足平行移动方程 $\nabla_U\Sigma=0$。记录不含质量函数，也没有给定自旋转速。两个分量分别给出

$$
\sin\beta\,(\dot\beta-\Omega)=0,\qquad
\cos\beta\,(\dot\beta-\Omega)=0 .
$$

将两式分别乘正弦和余弦后相加，便知 $\dot\beta=\Omega$，包括单个分量为零的时刻。在固定联络的圆轨道上，令 $\varphi(\tau_*)=2\pi$，得 $\omega=\beta(\tau_*)/(2\pi)=\Omega/(\Gamma v/r)=q\sqrt{1-v^2}$。由式（22），

$$
\omega^2=1-3Gm/r,\qquad
M_{\mathrm{spin}}(r)=\frac{r}{3G}(1-\omega^2)=m(r).
\tag{23}
$$

式（23）给出反解。为什么仪器的刻度必须取这一函数，还要看下一节的独立实验。若 $m=0$，圆轨道的 $v$ 为零，不能用一圈的比值。此时可用式（30）的潮汐读数。

[相位导数](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Gyroscope.lean#L69)、[完整一圈](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Gyroscope.lean#L94)和[轨道存在性](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Gyroscope.lean#L113)的 Lean 证明分别检验微分方程、累积角和可实现性。仅观测模 $2\pi$ 的末态角度不属于此处的输入。

---

### 13.1　标准体怎样固定单位和零点

把仪器规则写成未知函数 $F(r,w)$，其中 $w=\omega^2$。这两个自变量由球面积和一圈角度给定。$G$ 由普通弱场实验标定。物质支集有界的标准体在外部真空满足 $m(r)=M>0$。这里用几何质量给制备好的度规编号，尚未赋予它仪器读数的意义。对仪器提出三项可独立检验的要求。

1. **外侧轨道相容。** 在外部真空 $r>6GM$ 的不同轨道上，同一标准体有同一读数。仪器只依赖 $r,w$，适用于所有标准体。
2. **弱场惯性标准。** 对下述独立制备的稀薄标准体，外部仪器读数与所有局部惯性能量之和的比值趋于 1。
3. **平直连续性。** 固定 $r>0$，$F(r,w)$ 在 $w=1$ 处连续。

**刻度的唯一性。** 任意 $M>0$ 和两个允许半径，都可选取一个外缘位于这两个半径之内、紧致度小于 $1/6$ 的光滑标准体。质量相同的不同标准体在公共真空区有相同的自变量。由第一项和式（23），存在函数 $g$，其自变量只有 $M$，使

$$
F(r,1-3GM/r)=g(M)\qquad(r>6GM).
$$

另取 $L>6GM$，用光滑非减剖面使球内质量在 $[L,2L]$ 从零升至 $M$。最大紧致度不超过 $GM/L$，最大速度平方也趋于零。式（20）给出

$$
M\le \int\epsilon\,dV_h=\int_0^M\frac{dm}{q}
\le\frac{M}{\sqrt{1-2GM/L}} .
$$

固定 $M$，令 $L\to\infty$，在 $r=3L$ 读数。夹逼与第二项给出 $g(M)=M$。再固定 $r$ 令 $M\downarrow0$，第三项给出 $F(r,1)=0$。从而在物理数据域 $1/2<w\le1$ 上唯一确定 $F(r,w)=r(1-w)/(3G)$。此函数也确实满足三项要求。

这里比较一族分别制备的解。$L$ 是制备参数，没有沿某一时间演化保持质量的假设。证明用到[标准体构造](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Experiment.lean#L30)、[惯性能量夹逼](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Standards.lean#L97)、[正质量刻度](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Calibration.lean#L56)、[零点](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Calibration.lean#L63)与[仪器存在性](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Experiment.lean#L159)。这一标定固定有限位置的读数。怎样从这些读数定义整体量，仍须说明。

---

### 13.2　独立于信息积分的整体读数

在每个 $\xi>0$ 处，允许选择两种局部仪器。其一在自由圆轨道上测自旋与方位角的瞬时速率比，以第 13.1 节的规则读数。第 15.4 节再用整圈记录替代瞬时速率。其二用式（30）的相反速度潮汐实验测 $k_T$，读作 $r^3 k_T/(2G)$。两者在共同适用处一致。潮汐实验在真空也有定义，包括 $m=0$ 的平直区域。

以 $\ell(\xi)$ 表示一种沿半径布置的读数。允许在不同位置切换自旋与潮汐两种实验，只要求在所有充分大的 $\xi$ 处符合局部实验。记 $\mathcal R_t(M)$ 为以下断言。

**仪器极限。** 对每一台合格仪器及每一种合格布置，都有 $\ell(\xi)\to M$。这里 $M$ 为实数。对非紧球对称空间，取这个沿半径的共同极限作为总读数的延拓规则。

定义中没有使用 $D$、物质体积积分或时间守恒。存在性必须另证，否则全称量词可能空真。[站点存在性](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L45)证明每个正距离都有可用布置。由[站点等价](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DirectReadings.lean#L73)及式（20）、（23）、（30），每个合格值都等于同一 $m(r(\xi))$。因此

$$
\mathcal R_t(M)\quad\Longleftrightarrow\quad
M\ge0\quad\land\quad E_t=M<\infty .
$$

式中 $E_t$ 是第 12.3 节的扩充非负积分。[实数读数定理](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L74)由极限唯一性得到上式。若 $E_t=+\infty$，所有布置都发散至正无穷，无一给出实数。

### 13.3　端点项与测量条件

令作用量为 $\mathcal A$，对变分族 $z_\lambda$ 加上端点差 $F(b(z_\lambda))-F(a(z_\lambda))$。若两个端点在 $\lambda=0$ 邻域固定，附加项为常数，于是

$$
\left.\frac{d}{d\lambda}\right|_0
[\mathcal A(z_\lambda)+F(b(z_\lambda))-F(a(z_\lambda))]
=\left.\frac{d}{d\lambda}\right|_0\mathcal A(z_\lambda).
$$

[端点变分引理](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Conservation.lean#L24)还证明两侧具有同一给定导数的充要关系。在物理解和物理边界条件不变时，局部几何、质量标准体和仪器读数均不变。这里没有处理改变物理边界条件的变分，也没有用端点自由度来指定能量零点。

---

## 14　用称序总量恢复经标定的能量

在第 12 节的每个图上，令 $M=\lim_{r\to\infty}m(r)\in[0,\infty]$。单调性给出极限。第 13.2 节已将它与局部仪器相联系。现在只使用空间曲率和体积来恢复这个值。定义加权通道

$$
D_S^q(s)=s^{-3}\int_\Sigma q\,i_S(s,x)\,dV_h .
$$

**定理 4（由称序总量恢复质量）**　在第 12 节的星团类中，以下等式在扩充非负实数上成立。自旋符号在零质量区域以零连续延拓。

$$
M=\lim_{r\to\infty}M_{\mathrm{spin}}(r)
=\frac{3}{2\pi^2G}\int_0^\infty D_S^q(s)\,ds
=\frac{3}{2\sqrt2\,\pi^2G}\lim_{s\to\infty}sD_O(s).
\tag{24}
$$

最后一个极限还可将 $D_O$ 换成 $D=D_S+D_O$。具体地，令 $C_G=3/(2\sqrt2\,\pi^2G)$，则

$$
\lim_{s\to\infty} C_G\,sD(s)=E=M .
$$

这一式只用未拆分的总强度。质量没有出现在式（18）的定义里。$D$ 无量纲，$sD$ 有长度量纲。由式（23）可知 $G$ 的量纲为长度除以质量，故恢复系数也给出正确的能量单位。

### 14.1　用称分量检验结合修正

由式（19）、（20）及 $A\ge0$，对非负被积函数换序，得

$$
\int_0^\infty D_S^q(s)\,ds
=\frac{\pi}{4}\int_\Sigma q A\,dV_h
=\frac{2\pi^2G}{3}\int_0^\infty m'(r)\,dr .
$$

去掉 $q$，同一系数所乘的量为 $E_{\mathrm{prop}}$。因此对有限系统，两种尺度积分的差给出结合能大小乘相同系数。这条路径使用了几何权重。下面证明的总强度极限无需在探测器中另设这个权重。

**证明的次序。** [四条读数的一致性](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Operational.lean#L55)由[站点极限](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalStation.lean#L113)、[加权积分](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Tonelli.lean#L155)和[尺度极限](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Tonelli.lean#L208)组成。有限质量与无界质量分别在第 14.2 节和第 15.1 节证明。至此只需逐个研究单个时刻，尚未比较不同时刻的能量。

---

### 14.2　有限质量情形的精确系数

用与 Lean 一致的体积坐标 $x=r^3$。写 $\mu(x)=m(x^{1/3})$、$p=d\mu/dx$、$k=\sqrt2 Gs^2$、$W(x)=1/q$。于是 $1\le W\le1/q_*$，$p\ge0$，$A=2Gp$，$B=\sqrt2G|\mu/x-p|$。由式（18），

$$
sD_O(s)=\frac{4\pi\sqrt2 G}{3}
\int_0^\infty W(x)\frac{\Phi(k(\mu(x)/x-p(x)))}{k}\,dx .
$$

设 $M<\infty$。在有限区间积分再取端点极限，由中心条件和单调性得 $\int_0^\infty p\,dx=M$。把核中的 $p$ 暂时去掉作为参考。因为 $0\le\Phi\le1$ 且 $|\Phi'|\le1$，两个被积函数之差的绝对值满足

$$
\frac{W(x)}k\left|\Phi(k(\mu/x-p))-\Phi(k\mu/x)\right|
\le q_*^{-1}\min\{1/k,p(x)\}.
$$

右边在每个 $x>0$ 趋于零，由可积函数 $p/q_*$ 支配。故该修正的积分趋零。这一步在原坐标完成，无须假设密度在无穷远逐点单调。

再对参考核作换元 $x=kt$。对每个 $t>0$，$\mu(kt)\to M$。有限质量给出 $Gm/r\to0$，由式（22）得 $W(kt)\to1$。换元后的被积函数受 $q_*^{-1}\Phi(M/t)$ 支配，故

$$
\lim_{k\to\infty}\int_0^\infty W(kt)\Phi(\mu(kt)/t)\,dt
=\int_0^\infty\frac{M^2}{t^2+M^2}\,dt=\frac{\pi M}{2}.
$$

当 $M=0$，整个剖面恒为零。乘回常数，得到 $\lim sD_O=2\sqrt2\pi^2 GM/3$。见[误差消失](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Finite.lean#L191)、[核积分](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Finite.lean#L39)与[参考极限](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Finite.lean#L119)。

### 14.3　为何可以只测总量

在有限质量分支，由 $A\ge0$、$q\ge q_*$ 和第 14.1 节可知 $A$ 对固有体积可积。逐点 $s^{-2}\Phi(s^2 A)\to0$，且由 $A/2$ 支配，故 $sD_S(s)\to0$。[称分量消失](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Finite.lean#L164)使总量与序分量的大尺度系数相同。若 $M$ 无界，只要证明 $sD_O(s)\to\infty$，加上非负称分量就保留这个极限。

---

## 15　无界质量、守恒与实数判据

### 15.1　无界分支的积分下界

继续用 $x=r^3$、$k=\sqrt2 Gs^2$ 和 $\mu,p,W$。设 $\mu$ 无界。由 $Gm/r<1/6$，对固定的 $k>0$ 有 $k\mu(x)/x\to0$。任给目标下界 $n>0$，取 $b_0=2(n+1)$ 和 $T=kb_0$。当 $k$ 足够大，$\mu(T)\ge b_0$，于是 $T\le k\mu(T)$。由连续性，集合

$$
\{x\ge T:x\le k\mu(x)\}
$$

非空、有界且闭，故有最大元，记其体积坐标为 $R$。对 $x>R$，令 $y=k(\mu(x)/x-p(x))$，$a=R/x$。于是 $y\le1$、$a\ge0$，并且

$$
\Phi(y)\ge ay-\frac{a^2}{2}.
$$

若 $y\le0$，右端非正。若 $0\le y\le1$，则 $\Phi(y)\ge y^2/2$，配方即得不等式。这允许密度有尖峰，$y$ 无须始终为正。构造原函数

$$
H(x)=\frac{-Rk\mu(x)/x+R^2/(2x)}{k},\qquad
H'(x)=\frac{ay-a^2/2}{k}.
$$

由于 $W\ge1$，第 14.2 节中的有序被积函数在 $x>R$ 上至少为 $H'(x)$。对有限区间 $[R,b]$ 积分，再令 $b\to\infty$。有 $H(b)\to0$，而 $R\le k\mu(R)$ 给出 $H(R)\le-R/(2k)$。因此

$$
\int_0^\infty W(x)\frac{\Phi(k(\mu/x-p))}{k}\,dx
\ge\frac{R}{2k}\ge\frac{T}{2k}=n+1 .
$$

最后一步仅用 $R\ge T$。给定任意 $n$，这个下界对所有充分大的 $k$ 都有效。因此 $sD_O(s)\to+\infty$，定理 4 证毕。

**形式化细节。** Lean 让 $T$ 随 $k$ 一起增大，无须估计最后一次过阈值的精确位置。[最后一个交点](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Unbounded.lean#L78)与[积分下界](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Unbounded.lean#L127)在有限区间上证明，[发散定理](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Unbounded.lean#L152)用扩充非负积分取极限。这避免把不可积实函数的默认积分值误读为物理读数。

---

### 15.2　有限性、非零读数与空间分布

由 $q_*<q\le1$ 和定理 4，不用任何外部边界条件即得

$$
M<\infty\quad\Longleftrightarrow\quad
\int_0^\infty D_S(s)\,ds<\infty
\quad\Longleftrightarrow\quad D_O(s)=O(s^{-1})\quad(s\to\infty).
\tag{25}
$$

由总量版本的式（24），上式也等价于 $D(s)=O(s^{-1})$。记这一尾部条件为 $\mathcal B(D)$，即存在 $s_0>0$ 和有限的 $b$，对所有 $s\ge s_0$ 有 $sD(s)\le b$。极限有限则最终有界，反之，若质量无界，第 15.1 节已证明放大后的读数趋于正无穷。见[有限性判据](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Operational.lean#L70)。

**不同尺度之间的约束。** 对 $0<s\le t$，由式（3）的单点关系先逐点比较，再对两个通道积分，得

$$
s^3 D(s)\le t^3 D(t),\qquad sD(t)\le tD(s).
$$

第一式来自 $\Phi$ 在非负轴上单调。第二式来自 $\Phi(v)/v^2=1/(1+v^2)$ 递减，$v=0$ 时直接核对。一处读数为零则所有正尺度读数为零。由式（20）和非负连续密度，若某处 $\epsilon>0$，则某个区间的 $A>0$，故每个尺度都有正读数。反之，若处处 $\epsilon=0$，规则中心给出 $m=0$，式（21）使 $A=B=0$。从而对任意指定 $s_*>0$，

$$
D(s_*)\ne0\ \Longleftrightarrow\ E>0\
\Longleftrightarrow\ \exists\,\xi>0,\ \epsilon(\xi)>0 .
$$

右侧只判正号，容许无穷。[跨尺度约束](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/AcrossScales.lean#L50)与[可见性](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ConservationTheorem.lean#L29)均针对总量。

**体积分布检验。** 令 $V(b)=\operatorname{Vol}\{x:B(x)>b\}$，$z=s^{-2}$。分层积分得

$$
\frac{z}{2}V(z)\le sD_O(s)=
\int_0^\infty\frac{2zt\,V(zt)}{(1+t^2)^2}\,dt .
$$

若 $J_O<\infty$，则 $b^{3/2}V(b)\le J_O/\kappa$ 控制大阈值端。若小阈值端的 $bV(b)$ 有界，就有全轴上界 $bV(b)\le C$。代入右端，所得上界为 $C\pi/2$。反向用左端。故此时能量有限等价于 $\limsup_{b\downarrow0}bV(b)<\infty$。见[超水平集判据](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Superlevel.lean#L50)。

---

### 15.3　核心推论　从称序守恒到含引力能量守恒

设 $T$ 为任意时刻集合，$t_0\in T$。每个 $t$ 提供一份符合第 12 节的度规与物质数据，共用 $G$ 和测量单位。每份数据在本身的图中满足零外挠曲率条件。允许比较不同的图，这种比较没有构造任意时变空间度规的四维解。

**守恒推论。** 假设对任意 $t\in T$ 和 $s>0$，$D_t(s)=D_{t_0}(s)$。则所有仪器的扩充极限相同，$E_t=E_{t_0}$，且 $E_{t_0}+B_{\mathrm{bind},t}=E_{\mathrm{prop},t}$。存在唯一实数 $M$ 作为所有时刻的共同报告值，当且仅当 $\mathcal B(D_{t_0})$ 成立。对任意指定 $s_*>0$，要使该实数严格为正，充要条件是再有 $D_{t_0}(s_*)\ne0$。

**证明。** 先在单个时刻从局部实验得到 $\mathcal R_t$，再由定理 4 求尺度极限。此时第一次使用跨时刻的称序守恒，

$$
E_t=\lim_{s\to\infty}C_GsD_t(s)
=\lim_{s\to\infty}C_GsD_{t_0}(s)=E_{t_0}.
$$

首末两个等号各自在一个时刻成立。中间等号只比较同一单位下两条曲率响应之和。无需每个分量分别守恒，也没有交换时间导数与无穷极限。实际上每个 $t$ 只需在充分大的尺度上与基准相同。见[原始平方范数证明](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ConservedSignal.lean#L68)。

由第 15.2 节，基准有界条件等价于 $E_{t_0}<\infty$。由第 13.2 节，仪器报告的实数必等于该值，且至少有一套仪器存在。非零判据给出正性。第 12.3 节保证此时两个积分皆有限，从而在每个时刻有

$$
M=E_{\mathrm{prop},t}-B_{\mathrm{bind},t}
=\int_{\Sigma_t}\epsilon_t\,dV_t
-\int_{\Sigma_t}(1-q_t)\epsilon_t\,dV_t .
$$

受守恒律约束的是扣除结合能后的总读数。上述推理并未要求物质固有能量与结合能分别守恒。[度规总定理](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L58)同时给出扩充与实数结论。[有限能量恒等式](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteEnergy.lean#L66)确保减法有意义。

**空间固定如何提供前提。** 在共同固有距离坐标中，固定 $r_t^2=r_{t_0}^2$。正半径给出 $r_t=r_{t_0}$，导数唯一性给出 $q_t=q_{t_0}$。式（17）、（18）的空间曲率和体积均固定，故 $D_t=D_{t_0}$。[静态推论](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L35)到此为止，未使用能量相等或钟速平稳。在固定空间的特殊情形下，式（20）也会直接固定球内质量。尺度推导的额外内容，是用可观测的总曲线辨认同一个量，并把守恒条件放宽到第 15.5 节的稀疏尺度。

---

### 15.4　只使用完整陀螺轨道的守恒检验

上一节允许在各半径使用潮汐仪器。现在假设空间固定，仅用每圈两个实测角定义读数。给定标准体标定的 $F$，在固有距离 $\xi$ 处按第 13 节记录一圈，读作

$$
\ell(\xi)=F\!\left(r(\xi),\left[\frac{\beta(\tau_*)}{2\pi}\right]^2\right).
$$

**非空性。** 称 $\mathcal G(M)$ 成立，若至少有一种合格仪器和一组在所有充分大距离上完成的记录，且任何合格仪器、任何允许的取样与记录都给出 $\ell(\xi)\to M$。在这一断言中没有写入 $m$、$\epsilon$、$D$ 或引力能量公式。

在固定的 $\xi$ 上，空间固定给出相同的 $r,q$，径向方程给出相同的 $a_1$。因而沿赤道圆轨道所需的联络系数对所有取样时刻相同。每份合法记录都化为第 13 节的常系数问题。反向，若 $m(r)>0$，式（22）给出 $0<v^2<1/4$，取正向速度及相应的 $\Gamma$，令

$$
\varphi(\tau)=\Gamma v\tau/r,\qquad
\beta(\tau)=vq\tau/r,\qquad \tau_*=2\pi r/(\Gamma v).
$$

直接代回自由运动和平行移动方程，得到整圈记录。只要 $E>0$，质量单调性就保证所有充分大半径处都有这样的记录。见[联络不变](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/OrbitReadings.lean#L34)、[轨道构造](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/OrbitReadings.lean#L68)与[无穷远记录存在性](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinLimit.lean#L45)。

对每个 $M>0$，于是有 $\mathcal G(M)\Longleftrightarrow\forall t,\ \mathcal R_t(M)$。右推左用到刚证明的非空性。左推右由同一组实际记录的极限唯一性和第 15.3 节得到。故

$$
(\exists!\,M>0,\ \mathcal G(M))
\ \Longleftrightarrow\ \mathcal B(D_{t_0})\ \land\ D_{t_0}(s_*)\ne0 .
$$

若尾部界失败，记录存在且全部发散。平直真空没有正向完整自由圆轨道。以上两种情形都不能报告正实数。见[整圈陀螺定理](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinLimit.lean#L90)。

**坐标时实现。** 对实时间与连续归一的中心钟，第 12.2 节给出相同的 $N(\xi)$。从任一起点 $t_i$ 可取 $t(\tau)=t_i+\Gamma\tau/N(\xi)$，严格递增。[坐标时定理](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/TimedOrbit.lean#L93)单独验证了该实现。

---

### 15.5　稀疏尺度与最优误差常数

不必在整个尺度轴上比较读数。任取正尺度序列 $s_n\to\infty$，记 $X_t(n)=s_nD_t(s_n)$。不要求等比取样或相邻尺度接近。比较时刻 $t$ 与基准 $t_0$，设对充分大的 $n$ 有

$$
X_t(n)\le X_{t_0}(n)+e_n,\qquad X_{t_0}(n)\le X_t(n)+e_n,
\qquad e_n\to\delta\ge0 .
$$

这里 $e_n$ 非负，$\delta$ 有限。若同时比较许多时刻，可对每个时刻分别给出误差序列。两条不等式在扩充非负实数上仍可使用。

**采样推论。** 若 $\delta=0$，则 $E_t=E_{t_0}$。基准能量有限当且仅当 $X_{t_0}(n)$ 最终有有限上界。有此上界时，即使 $\delta>0$，两个能量也都有唯一的实数仪器读数，且

$$
|E_t-E_{t_0}|\le C_G\delta,\qquad C_G=\frac{3}{2\sqrt2\,\pi^2G}.
$$

**证明。** 定理 4 给出任意这类序列上的 $C_G X_t(n)\to E_t$。因 $C_G>0$，若基准能量有限，基准序列最终有界。反之，有限上界传递到极限，故排除正无穷。将两条比较式分别乘 $C_G$ 并取极限，得

$$
E_t\le E_{t_0}+C_G\delta,\qquad E_{t_0}\le E_t+C_G\delta .
$$

零误差极限给出相等，包括同时无界的情形。基准有限时第一式已保证另一个能量有限，才可相减。结合第 15.2 节，若各时刻均有 $\delta=0$，基准序列最终有界且基准任一指定正尺度非零，就得到唯一正实数以及第 15.3 节的结合能公式。

**逆向检验与最优性。** 若两次读数均有限，直接对两列收敛实数相减再取绝对值，得

$$
\lim_{n\to\infty}|X_t(n)-X_{t_0}(n)|=\frac{|E_t-E_{t_0}|}{C_G}.
$$

故能量相等当且仅当放大后的差沿一列这样的尺度趋零，此时沿每一列都趋零。取附录 A.1 的两份 Plummer 度规，令 $a=16G$ 与 $a=32G$。它们报告 1 和 2。取 $e_n=|X_t(n)-X_{t_0}(n)|$ 即有 $e_n\to1/C_G$，故 $C_G$ 不能减小。仅测有限前缀尚未检验所需的极限条件。

Lean 分别核验了[采样守恒](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L98)、[有限性](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L36)、[稳定性](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L78)、[误差极限](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L155)和[等号例](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L185)。

---

## 16　全尺度守恒可以推出多强的衰减

设 $J=J_S+J_O<\infty$，定义

$$
T(R)=\kappa\int_{r\ge R}(|A|^{3/2}+B^{3/2})\,dV_h .
$$

有限性在本节是一个待检查的信息读数，下节给出满足它的显式解。由非负积分的尾部性质，$T(R)\to0$。对所有 $a\ge0$、$s>0$，有 $s^{-3}\Phi(s^2a)\le a^{3/2}$，故

$$
\sup_{s>0}s^{-3}\int_{r\ge R}(i_S+i_O)\,dV_h\le T(R)/\kappa\longrightarrow0 .
\tag{26}
$$

### 16.1　从信息尾部估计紧致度

由式（21），$|k_T|\le |A|+\sqrt2\,B$。以共轭指数 $3/2$ 与 $3$ 应用赫尔德不等式得到

$$
|A|^{3/2}+B^{3/2}\ge\frac{|k_T|^{3/2}}{\sqrt{1+2\sqrt2}}.
$$

利用 $k_T=2Gm/r^3$、外部 $m(r)\ge m(R)$ 以及 $q\le1$，沿径向积分可得

$$
T(R)\ge\frac{8\pi^2}{3\sqrt{1+2\sqrt2}}
\left(\frac{Gm(R)}{R}\right)^{3/2}.
\tag{27}
$$

因此 $m(R)=o(R)$。引力紧致度、轨道速度和每圈进动均趋于零。一般不能进一步推出 $m(R)=O(1)$。时间守恒确保已知的有限信息保持有限，初始读数是否有限仍须检验。见[一致尾界](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Tail.lean#L178)、[紧致度衰减](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Compactness.lean#L73)与[逐时推论](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SignalTails.lean#L75)。

### 16.2　换用另一种响应函数

若把 $\Phi$ 换成可测非负函数 $L$，并有 $L(v)\le C\min(v^p,1)$，其中 $p>3/2$，对 $0<\nu<2p$ 仍有

$$
\int_0^\infty s^{3-\nu}D_{j,L}(s)\,\frac{ds}{s}
=\frac12\left(\int_0^\infty L(v)v^{-1-\nu/2}\,dv\right)
\int_\Sigma a_j^{\nu/2}\,dV_h .
$$

这里 $D_{j,L}$ 表示式（18）使用 $L$ 后的结果。换元 $v=s^2a_j$ 即证。对数尺度积分固定 $\nu=3$，普通尺度积分固定 $\nu=2$。二者在无限体积上对应不同的可积性要求。见[尺度积分证明](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Detectors.lean#L103)。

---

## 17　正密度非紧反例与逐点衰减

**命题 5（有限信息与无界质量共存）**　存在空间完备、中心规则、满足主导能量条件的星团，两个对数尺度积分均为有限正数且严格守恒，式（24）中的极限却为正无穷。

取 $a>0$，$x=r/a$、$Z=x^2/(1+x^2)$、$L=1+\log(1+x^2)$，$\lambda=1/16$。令

$$
m(r)=\frac{\lambda a}{G}\,\frac{xZ}{L},\qquad
u_r=\lambda Z/L,\qquad \frac{rm'}m=3-2Z(1+1/L).
\tag{28}
$$

因 $L\ge1+Z$ 且 $0<Z<1$，$2Z(1+1/L)\le 2Z(1+1/(1+Z))<3$。故 $m'>0$ 且 $u_r<1/6$。中心的无量纲质量为 $x^3$ 乘 $x^2$ 的光滑函数。按式（22）从中心积分即得正的钟速函数。因为 $q$ 有正下界且 $q\le1$，空间度规在面积半径坐标中介于欧氏度规和它的 $q_*^{-2}$ 倍之间。比较分段光滑路径的长度即得内禀距离完备，包括非径向路径和中心。压力和能流满足第 12 节的条件。

远端 $rm'/m\to1$，式（21）表明 $A,B$ 均与 $1/(r^2L)$ 同阶。式（19）的两个全尺度积分的尾部都由常数乘下式控制

$$
\int_X^\infty\frac{dx}{x(\log x)^{3/2}}=\frac{2}{\sqrt{\log X}},\qquad X>1.
$$

但 $m(r)\sim r/[32G\log(r/a)]\to\infty$。此外 $d\log N/dx=(\lambda/2)\,d\log L/dx+2u_r^2/[x(1-2u_r)]$，后一项可积。因此 $N\sim C L^{\lambda/2}$，常数缩放不能在无穷远归一化钟速。$\square$

**用同一仪器检验。** 由式（26）的被积函数界，$\sup_{s>0}D(s)\le (J_S+J_O)/\kappa<\infty$。然而 $sD(s)\to+\infty$。将此度规与附录 A.1 的有限度规并列，对任意同一台合格陀螺，两者都能在充分大距离完成整圈，前者所有读数趋于无穷，后者趋于 $a/(16G)$。见[无界度规](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/MetricExamples.lean#L99)、[空间完备性](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/CompleteSpace.lean#L39)和[同一陀螺的两次实验](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinExamples.lean#L25)。

![图 4　式（28）的质量和紧致度。横轴 h 为半径与尺度 a 之比的常用对数。质量增长的同时，紧致度趋于零。](figures/tail.svg)

*图 4　式（28）的质量和紧致度。横轴 h 为半径与尺度 a 之比的常用对数。质量增长的同时，紧致度趋于零。*

---

### 17.1　有限质量也不保证局部强度逐点趋零

上例表明，即使局部曲率衰减且对数积分有限，球内质量仍可无界。现在反过来问，有限质量能否保证逐点衰减。仍取 $\lambda=1/16$、$x=r/a$，写 $m=(\lambda a/G)f(x)$。令 $P$ 是从 0 上升至 1 的光滑单调阶跃，过渡区为 $(0,1)$，$P'(1/2)=2$。具体表达式见第 20.3 节。

对 $j\ge1$ 取 $R_j=16^{j+1}$，$d_j=2^{-j}$，$h_j=d_j/R_j^2$。在过渡区 $(7,8)$ 的初始剖面上增加一列互不重叠的窄层，

$$
f(x)=P(x-7)+\sum_{j\ge1}d_j P((x-R_j)/h_j).
$$

和在任意有限区间局部有限，中心附近质量为零，且 $f\le2$。于是极限质量为 $2\lambda a/G$，并有 $Gm/r<1/6$。每层中点 $x_j=R_j+h_j/2$ 处 $f'(x_j)=2R_j^2$。因 $x_j/R_j\to1$，式（21）给出

$$
\lim_j a^2A(x_j)=\frac{4\lambda}3=\frac1{12},\qquad
\lim_j a^2B(x_j)=\frac{2\sqrt2\lambda}3=\frac{\sqrt2}{24}.
$$

这里 $A(x_j)$ 表示无量纲半径为 $x_j$ 时的强度。在每个间隙取 $y_j=9R_j$，则 $A(y_j)=0$，$a^2 B(y_j)=O(y_j^{-3})$。因此两个局部强度均没有无穷远极限。见[两个子序列](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpikesLimit.lean#L67)及[逐点极限反例](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpikesLimit.lean#L83)。

### 17.2　为什么积分尾部仍然变小

每层上 $f'$ 至多为常数乘 $R_j^2$，故两项 $a^2A$ 和 $a^2B$ 一致有界。该层固有体积为 $O(a^3R_j^2 h_j)=O(a^3d_j)$。由于 $\sum_j d_j=1$，各层对于两个对数积分的总贡献有限。间隙上的远区积分由 $\int_1^\infty x^{-5/2}\,dx$ 控制。故[全尺度信息有限](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Spikes.lean#L106)。

这与式（26）相容。该式中先在远区积分，再对探测尺度取上确界。尖峰所在的总体积可以随外移而消失，而峰高保持正的下界。第 14.2 节所用的可积量是质量导数，正因如此，该节的恢复公式仍适用于这个剖面。

---

## 18　没有时间平移对称性的闭合宇宙

取 $a>0$，$0\le\chi\le\pi$，$0<\delta\le1/4$。空间是紧致无边界的三球面，极坐标中的两极为规则点。考虑

$$
d\ell_4^2=-N^2dt^2+a^2(d\chi^2+\sin^2\chi\,d\Omega^2),\qquad
N=1+\delta\tanh(t/a)\cos\chi.
\tag{29}
$$

所有方向的空间度规固定。这仍不满足第 12 节的全局径向假设，因为 $q$ 在赤道为零并在南半球变为负数。具体有 $r=a\sin\chi$、$q=\cos\chi$、$A=a^{-2}$、$B=0$。因此

$$
D_S(s)=2\pi^2a^3s^{-3}\Phi(s^2/a^2),\quad
J_S=\pi^3/\sqrt2,\quad D_O(s)=J_O=0.
$$

置 $C_0=1/(8\pi Ga^2)$。空间球面上 $\nabla_i\nabla_jN=-(N-1)h_{ij}/a^2$。代回场方程得到 $\epsilon=3C_0$，三个主压力均为 $p=C_0(-3+2/N)$，能流为零。因 $3/4\le N\le5/4$，有 $|p|<\epsilon$。四维标量曲率为

$$
R_4=\frac{12-6/N}{a^2},\qquad
(\partial_t R_4)_{t=0}=\frac{6\delta\cos\chi}{a^3}.
$$

在 $t=0$，空间梯度处处为零。只要 $\cos\chi\ne0$，每个类时向量作用在 $R_4$ 上均给出非零导数，而 Killing 矢量必须保持标量曲率。因此不存在处处类时的 Killing 矢量。

**直接检验 Killing 方程。** 另设一个 $C^2$ 解的时间、径向分量为 $F,L$，固定两角。由 $\chi\chi,t\chi,tt$ 三个分量分别得

$$
L_\chi=0,\qquad a^2 L_t=N^2F_\chi,\qquad
NF_t+FN_t+LN_\chi=0.
$$

在 $t=0$，$F_\chi$ 与 $\chi$ 无关。第二式对 $t$ 求导，利用第三式给出的 $F_t=-(\delta/a)\cos\chi\,F$ 及混合偏导交换，得 $\cos\chi\,F_\chi+\sin\chi\,F$ 在初始切片也与 $\chi$ 无关。再求一次空间导数得 $\cos\chi\,F=0$。于是时间分量在初始切片的一个开子集上为零，场不可能处处类时。

[必要分量](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/KillingEquation.lean#L68)由完整的四维 Killing 方程得到，未假定候选场具有球对称性。[直接排除证明](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/KillingEquation.lean#L98)、[全局空间](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Universe.lean#L30)与[度规分量方程](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedMetric.lean#L74)分别核验几何与场方程。

---

### 18.1　无需外部驱动的物质实现

为检验式（29）的几何是否可由内部场支撑，令 $Y$ 取值于单位三球面，$X=g^{\mu\nu}\partial_\mu Y\cdot\partial_\nu Y$。选取约束物质拉氏量，$\Lambda$ 为拉格朗日乘子，

$$
\mathcal L=-3C_0+\tfrac12\Lambda(3-a^2X).
$$

把每个空间点映到单位球面的同名点，令 $Y$ 与时间无关。拉回的度规为 $h_{ij}/a^2$，所以 $X=3/a^2$，乘子方程成立。取 $\Lambda=2C_0/N$。由于 $N\Lambda$ 为空间常数，$Y$ 的方程化为恒等映射的调和方程。在四维欧氏空间中嵌入单位球面，有 $\Delta_hY=-3Y/a^2$，向球面切空间的投影为零。

**应力的核对。** 对逆度规变分，体积因子的变化为 $-\tfrac12\sqrt{|g|}\,g_{\mu\nu}\delta g^{\mu\nu}$。在约束成立时得到

$$
T_{\mu\nu}=a^2\Lambda\,\partial_\mu Y\cdot\partial_\nu Y-3C_0 g_{\mu\nu}.
$$

因 $Y$ 不含时间，$T(n,n)=3C_0$，法向与空间之间的交叉分量为零。沿任一单位空间方向，主压力为 $\Lambda-3C_0=C_0(-3+2/N)$。这恰好是第 18 节所需的所有应力分量。[内部物质方程](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Matter.lean#L71)和[应力变分](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Stress.lean#L77)对这一构造分别核验。

### 18.2　与整体标定问题的关系

本例给出一组自洽的约束场和度规。它的作用是检验逻辑相容性。这里没有证明扰动稳定性，也不主张该场就是现实的宇宙物质。

若只关心下一节的总能量唯一性，可以令 $\delta=0$，此时 $N=1$。改取无约束的拉氏量 $\mathcal L=-a^2 C_0 X$，同一映射给出 $\epsilon=3C_0$、$p=-C_0$。[常钟速变体](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedCounterexample.lean#L67)依然有相同的空间曲率和信息曲线。由此可将两个问题分开检验。一个是空间固定是否强迫时间平移对称性，另一个是已有的仪器标准能否选出唯一的宇宙总计。

---

## 19　闭合空间的总能量延拓为何不唯一

没有外部自由圆轨道时，可用自由落体质点对测截面曲率。在一点选正交切向 $e_2,e_3$，取 $U_\pm=\Gamma(n\pm ve_2)$。记 $T(U)=R(e_3,U,e_3,U)$，按相对加速度为负曲率乘初始间距的约定。由双线性和零外挠曲率，

$$
k_T=\frac1{v^2}\left(\frac{T(U_+)+T(U_-)}{2\Gamma^2}-T(n)\right).
\tag{30}
$$

这样得到的 $r^3k_T/(2G)$ 与式（23）在共同适用处一致。在式（29）的闭合宇宙中，

$$
m(\chi)=\frac{a}{2G}\sin^3\chi.
$$

它在两个规则中心均为零，在赤道达到最大。对于第 12 节的全部非负密度星团，沿径向取 $\sup m$ 和取总变差 $\int |dm|$ 均给出式（24）的 $M$。而对整个三维球面，

$$
\sup m=\frac a{2G},\qquad \int |dm|=\frac aG,\qquad
\lim_{s\to\infty}sD_O(s)=0 .
\tag{31}
$$

两种几何计数的任意凸组合在标准体上保持原值，在此宇宙上却给出一段严格正且有限的常数。作比较，纯物质固有能量为 $3\pi a/(4G)$。这些都是可以操作定义的量。要把其中某一个认定为宇宙的唯一物理总能量，还需说明哪项额外实验或动力学规律排除其余方案。

### 19.1　改用完整信息曲线是否足够

设 $V_*=\lim_{s\to\infty}s^3(D_S+D_O)$。由单调收敛，该极限等于两个通道各自非零集的体积之和。对第 12 节任一非空星团，充分大半径上 $m>0$，故 $k_T>0$，两通道至少一条非零。于是 $V_*=\infty$。平直真空给出零。式（29）却有 $V_*=2\pi^2a^3$。

在式（24）的有序通道表达式上，仅当 $V_*<\infty$ 时加上 $\alpha V_*^{1/3}/G$。任取 $\alpha>0$ 都与所有星团仪器及真空零点一致，却给出不同的正有限值 $\alpha(2\pi^2)^{1/3}a/G$。[全曲线相容性](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/CalibrationFreedom.lean#L26)与[非唯一性证明](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/CalibrationFreedom.lean#L78)说明所列条件不能挑出唯一的 $\alpha$。

![图 5　从北极到南极，逐球质量、迄今的最大值与累计总变差在赤道后分离。为便于比较，纵轴统一乘以 G/a。](figures/closed.svg)

*图 5　从北极到南极，逐球质量、迄今的最大值与累计总变差在赤道后分离。为便于比较，纵轴统一乘以 G/a。*

---

## 20　守恒对能量符号和空间收敛的限制

### 20.1　不规定物质符号时

取平直真空即有 $A=B=m=0$，第 13 节的连续标定给出零值。非空的例子可在更广的应力模型中取 $m=-\mu f(r)$，$\mu>0$，$f$ 光滑非减，在中心附近为零，在某个有限半径外为 1。取 $q^2=1-2Gm/r$，按式（22）第一式确定 $N$。场方程给出

$$
\epsilon=\frac{m'}{4\pi r^2},\qquad p_r=0,\qquad
p_T=\frac{\epsilon\,Gm}{2(r-2Gm)} .
$$

这是无径向能流的光滑各向异性应力解。两种 $J$ 都有限且恒定，式（30）的外部潮汐标定却给出 $-\mu$。它违反弱能量条件，不能由圆轨道上的普通粒子实现。排除此例需要对物质作出限制。见[平直真空](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Boundaries.lean#L45)和[负质量应力解](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Sign.lean#L135)。

### 20.2　平移不变的非紧系统

取时空度规 $-dt^2+dz^2+a^2d\Omega^2$，$z\in\mathbb R$。三个主截面曲率为 $a^{-2},0,0$，故 $A=1/(3a^2)$、$B=\sqrt2/(3a^2)$。爱因斯坦方程给 $\epsilon=C_0$、$p_z=-C_0$、$p_{\perp}=0$，其中 $C_0=1/(8\pi Ga^2)$。以角向恒等映射到单位二球面并取 $\mathcal L=-a^2C_0 X/2$ 可实现此应力。系统空间完备，满足主导能量条件。

因为两个强度都为正常数，式（18）的两条曲线在每个正尺度均为正无穷。[完备圆柱](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/RoundExamples.lean#L69)因此也不允许从几何静止推出信息的空间可积性。

任何由解内在构造并保持平移对称的局部标量都沿 $z$ 为常数。更一般地，设整个空间上的非负测度平移不变。将空间分成 $[n,n+1)\times S^2$，$n\in\mathbb Z$。每块等值，可数可加性使总测度只能为零或无穷。故[这种计量](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Matter.lean#L119)无法对所有静态系统给出非零有限总值。一般的非局部引力能量无需具有这种可加性。

**反例的适用范围。** 第 17 节的非紧例即使要求非负物质、完备空间、两项 $J$ 有限且每个尺度的读数一致有界，也仍然没有实数仪器极限。负号例放宽了物质条件。圆柱例检验可数可加的总计规则。第 19 节的非唯一性例则在紧空间上成立。每个例子只排除与其前提对应的推论。

---

### 20.3　逐步扩大有限观测区域的程序

**命题 6**　若确定性程序在每一步只依赖某一有界区域的物理数据，且在第 13 节的全部标准体上收敛到正确质量，则存在一个光滑星团，其两个对数尺度积分都有限，但程序有趋向正无穷的输出子序列。区域大小可以依赖输入和步数。

**证明**　写 $m=(\lambda a/G)f$，$\lambda=1/16$。令 $P(t)=0$ 于 $t\le0$，$P(t)=1$ 于 $t\ge1$，中间取 $[1+\exp(1/t-1/(1-t))]^{-1}$。取 $R_j=16^j$，任选 $e_j\in\{0,1\}$，令

$$
f(x)=P(x-7)+\sum_{j\ge1}e_j P\left(\frac{\log(x/R_j)}{\log8}\right).
$$

中心邻域取 $f=0$。各层不重叠，$f=O(1+\log x)$，$xf'$ 有界，$Gm/r<1/6$。由式（21）两种强度远端至多为常数乘 $(1+\log x)/x^3$，故两项 $J$ 都有限。钟从中心归一，外层变化不改变任何内区数据。

逐步选定序列。在第 $k$ 轮先添加足够多的 1，余项暂取零，使标准体质量大于 $2k\lambda a/G$。按收敛性，可选一个更晚步骤使输出大于 $k\lambda a/G$。把已定前缀延长至覆盖这一步全部观测区域，并保留所有已加的 1。今后只改变更远的层。最终解保留每个被选步骤的读数，故上极限无穷。$\square$

### 20.4　Lean 中的局部性与选择论证

在二进序列空间上令 $A_i(e)$ 表示第 $i$ 步输出。局部性指对每个 $e,i$，都有一个有限半径，使所有在该球内物理数据完全相同的输入给出同一输出。在上述剖面族上，足够长的相同前缀保证这一点。用固定的正质量单位记读数，定义

$$
U_k=\{e:\exists\,i>k,\ A_i(e)>k\}.
$$

局部性使 $U_k$ 开。任意有限前缀都可续接为质量超过 $k$ 的有限支集标准体。由正确性，该延拓属于 $U_k$，所以 $U_k$ 稠密。由贝尔纲定理，所有 $U_k$ 有共同元素。选取越来越晚的达标步骤，便得到趋于正无穷的子序列。见[标准体续接](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalData.lean#L125)、[对角选择](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteObserver.lean#L73)及[命题 6 的证明](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteObserver.lean#L87)。

两种证明均让光滑性、有限信息和无界输出落在同一个解上。这一结论允许程序在物质有界的标准体上表现良好。它排除了给所有更广的输入都报告有限极限的保证。第 15.5 节的采样定理需要整个无穷序列，并不提供这种保证。

---

## 21　结论与可检验的边界

### 21.1　什么是称序守恒的实质

称序守恒有两个逻辑层次。式（1）的第一个等式是任意正交投影满足的恒等式。动力学结论需要独立证明信号的范数随物理过程保持不变。作为逆向检验，定理 2 给出一个特定的响应族和一个精确参数区间，使三个输入各自的总量不变足以判定同维完全正保迹映射为幺正共轭。式（12）进一步给出有限精度下的保证。这些结论不要求预先指定时间平移群。

单纯保持空间固定与保持四维时空的全部度规分量不同。前者使式（18）中的信息逐尺度固定，允许利用式（24）证明有限质量的严格守恒。后者在式（29）中并不成立。

### 21.2　守恒、有限、正性与唯一性须分别检验

对第 12 节的星团，能量单位来自弱场惯性标准，符号取决于实际物质和轨道条件。式（25）给出有限性的必要且充分条件。式（28）说明，即使两个全尺度信息积分均有限、严格为正且守恒，质量也可无界。式（31）显示，满足同一套标准体实验的不同宇宙计数可以彼此不等。

因而，仅从结构信息的时间守恒，无法推出任意静态孤立系统必有唯一、有限且严格为正的包含引力的总能量。这为引入额外的、可检验的物理原理留出了空间。任何这样的原理都需要说明它在正密度非紧反例上测量什么，并给出区分无边界宇宙不同延拓的方法。

### 21.3　怎样审查从信息到能量的推理

一是分别定义量。曲率响应给出 $D_t$，局部轨道或潮汐实验定义 $\mathcal R_t$，物质与几何积分给出 $E_t$。二是在一个时刻证明对应关系。弱场标准体校准局部仪器，场方程与尺度极限把独立读数联系起来。三是使用跨时刻的守恒条件。只有这一步才比较 $D_t$ 与 $D_{t_0}$。四是用有界性和非零检验把扩充结论转成唯一的正实数。

若只测到有限个尺度，第 15.5 节的误差界不能直接作为有限样本置信区间。该界的前提是沿一列无界尺度的误差控制。若改换物质模型、去掉球对称或改变整体延拓规则，必须重新证明局部标定与尺度极限的一致性。守恒律本身无法代替这一步。

附录 D 进一步指出，静态相似星团的能量可以按尺寸成比例，实际膨胀还涉及速度、压力和能流。仅有称序守恒，无法选出普遍的能量与尺度关系。

---

### 21.4　定理 2 的另一条矩阵证明

第 5 节使用主序和等距扩张。形式化还提供一条直接处理任意有限 Kraus 族的证明。最大混合态测试已推出通道保单位。对 $Z_a=\mathcal E(X)K_a-K_aX$ 展开求和，得

$$
\sum_a Z_a Z_a^\dagger=\mathcal E(XX^\dagger)-\mathcal E(X)\mathcal E(X)^\dagger .
\tag{32}
$$

对 $X=D,P_+$，式（8）已给出输入与输出等谱，特别是纯度相等。保迹性使右端的迹为零。左端的迹是非负平方和，故逐项 $Z_a=0$。对这两个自伴输入取伴随并联立可知，每个 $K_a^\dagger K_b$ 都与 $D$ 和 $P_+$ 对易。

与简单谱的 $D$ 对易迫使矩阵为对角形。再要求与 $P_+$ 对易，由于其所有条目都等于 $1/d$，各对角元必须相等。故每个 $K_a^\dagger K_b$ 都是标量矩阵。选一个非零 $K_a$，则 $K_a^\dagger K_a=\lambda I$ 且 $\lambda>0$，除以 $\sqrt\lambda$ 得幺正矩阵。其余 $K_b$ 都是它的标量倍数，保迹性给出同一幺正共轭。见[式（32）](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L101)、[交织关系](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L124)和[对易子代数证明](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L158)。

### 21.5　形式证明与物理解读的边界

量子证明从算子和希尔伯特基条件或有限复矩阵开始。对有限通道，Lean 从线性、完全正性及保迹性出发，将通道作用于未归一化最大纠缠态的一侧，分解得到的正矩阵并[构造 Kraus 表示](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L63)。[等距扩张证明](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/ExtensionProof.lean#L72)与[矩阵证明](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L751)给出两条可追查的推导。稳定性部分包含有限辅助系统上的迹范数估计和对辅助维数取上确界的步骤。

引力证明的输入为第 12 节的度规函数、局部正则性、物质限制和场方程分量。程序核验标架微分、坐标换元、非负积分、极限、局部测量方程以及反例。物理模型的选择、仪器规则的经验合理性和是否把径向共同极限称为总能量，仍要由物理解释和实验决定。

内核检查给出的是各声明在其显式前提下的逻辑有效性。源码依赖审计可发现指定的禁用依赖。它不能单凭名称或调用图判定两个物理概念是否等价。附录 B、C 给出审查入口与复验记录。

---

## 附录 A　数值复算与解析极限

### A.1　有限星团

取 $x=r/a$，$\lambda=1/16$，$M=\lambda a/G$，$m(r)=M x^3/(1+x^2)^{3/2}$。这个剖面从中心延伸至无穷，$m(r)\to M$。代入式（21），得

$$
a^2 A=\frac{2\lambda}{(1+x^2)^{5/2}},\qquad
a^2 B=\frac{\sqrt2\lambda x^2}{(1+x^2)^{5/2}} .
$$

令 $C=3/(2\sqrt2\pi^2G)$。在有限尺度 $s$ 上分别用 $CsD_O(s)$ 和 $Cs[D_S(s)+D_O(s)]$ 估计质量。下表以给定模型的 $M$ 为单位。计算直接积分式（18），未使用式（24）的极限值替代读数。

| 尺度比 s/a | 有序分量估计值 / M | 称序总量估计值 / M |
| ---------: | -----------------: | -----------------: |
| 100 | 0.9889922350 | 1.0459589281 |
| 10 000 | 1.0003102151 | 1.0018326247 |
| 100 000 000 | 1.0000007518 | 1.0000017112 |

取 $x=\tan\theta$，独立积分式（20）给出

$$
\frac{1}{M}\int\epsilon\,dV_h
=\int_0^{\pi/2}\frac{3\sin^2\theta\cos\theta}{\sqrt{1-2\lambda\sin^2\theta\cos\theta}}\,d\theta
\simeq1.0189862447 .
$$

在最大测试尺度，总量估计的相对偏差约为百万分之 1.71。去掉 $q$ 权重而累计物质固有能量，会得到高约 1.90% 的结果。有限尺度的估计可从上方或下方逼近极限。

### A.2　正密度反例的全尺度积分

对式（28），程序按式（19）计算得到 $J_S\simeq0.1071254303$、$J_O\simeq0.1726790658$。计算时将 $x>e$ 的尾部先换成 $t=\log x$，然后分别令 $u=t^{-1/2}$ 与 $u=t^{-1/4}$。两次换元把无限区间映到单位区间，避免因截断缓慢下降的尾部而误判收敛速度。

计算采用 42 位十进制工作精度。有限星团在对数半径上使用两套分段高斯求积网格。核对各尺度两次结果的绝对差小于 $10^{-18}$，反例中两种尾部换元结果的绝对差小于 $10^{-24}$。这些阈值用于复算一致性检查，严格的收敛和发散结论见第 14 至 17 节。

### A.3　量子通道的误差常数

将第 9.2 节的 $z_t$ 代入式（9）。由于 $z_t^2/t^2\to1/8$，仅在临界参数处二次项的系数消失。在参数 $c$ 下，用 $\epsilon_u(c,t)$ 表示同一通道读数差的绝对值，有

$$
\lim_{t\downarrow0}\frac{\epsilon_u(1,t)}{t^2}=\frac4{125},\qquad
\lim_{t\downarrow0}\frac{\epsilon_u(4/3,t)}{t^4}=\frac9{512}.
$$

程序对有理化后的表达式直接求极限，避免用两个接近的浮点数相减来判定误差的阶。

---

## 附录 B　从论文定位 Lean 证明

下表中的名称是可点击的声明名后缀。链接固定到本版证明提交 [21] 的具体行。完整名称以 `SymmetryOrder.` 开头。[逐项对照表](https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/PROOFS.md)还列出各编号公式、辅助命题和反例的证明。

| 位置 | 待核对的结论 | Lean 声明 |
| --- | --- | --- |
| 2–3 | 投影与量子信号 | [Density.HS.haar_signal](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/HaarSignal.lean#L69) |
| 4–6 | 三态判据 | [Kraus.theorem2](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L107) |
| 7–9 | 钻石范数界 | [Kraus.theorem3](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L114) |
| 11–12 | 度规到爱因斯坦张量 | [MetricChart.einstein_eq](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/MetricCurvature.lean#L103) |
| 13.1 | 标准体定标 | [Apparatus.measured](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Experiment.lean#L151) |
| 13.2 | 仪器极限的实数判据 | [EinsteinInput.station_value](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L74) |
| 14–15.1 | 四条读数一致 | [Data.theorem4](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Operational.lean#L55) |
| 15.3 | 空间固定推出称序守恒 | [EinsteinInput.static_law](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L35) |
| 15.3 | 含引力总能量守恒 | [EinsteinInput.gravitational_energy](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L58) |
| 15.4 | 只用完整陀螺轨道 | [EinsteinInput.gyroscope_energy](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinLimit.lean#L90) |
| 15.4 | 中心钟与坐标时间 | [EinsteinInput.timed_limit](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/TimedOrbit.lean#L93) |
| 15.5 | 稀疏尺度守恒 | [EinsteinInput.sampled_energy](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L98) |
| 15.5 | 最优误差常数 | [EinsteinInput.sampled_sharp](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L185) |
| 17, A.1 | 有限与发散的轨道读数 | [Radial.spin_examples](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinExamples.lean#L25) |
| 18–19 | 闭合无边界反例 | [World.full_counterexample](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/KillingEquation.lean#L110) |
| 20 | 有限性、正性与唯一性 | [Radial.energy_obstructions](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/EnergyObstructions.lean#L85) |
| 20.3 | 有限区域程序 | [Stream.finite_observer](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteObserver.lean#L87) |

### B.1　引力证明的依赖顺序

先读静态推论，再读度规总定理。前者只把空间几何固定传递给信号。后者以信号守恒为输入，经逐时刻的尺度极限证明能量相等。其 [20 条受检路径](https://github.com/beiyu252/papers/blob/a2cd3cb77ee68ca0f6d70cd8841af831aeb95deb/symmetry-order/verification/PATHS.txt#L136)包括从度规求导、场方程、仪器、无界积分下界到有限结合修正的依赖。

整圈陀螺定理另查 [18 条路径](https://github.com/beiyu252/papers/blob/a2cd3cb77ee68ca0f6d70cd8841af831aeb95deb/symmetry-order/verification/PATHS.txt#L82)，允许的记录从自旋分量的微分方程开始。采样定理查 [13 条路径](https://github.com/beiyu252/papers/blob/a2cd3cb77ee68ca0f6d70cd8841af831aeb95deb/symmetry-order/verification/PATHS.txt#L53)，直接依赖逐时刻的极限。它没有调用逐尺度严格守恒的度规总定理。复验命令见附录 C。

另设依赖排除检查。若 `conserved` 直接或间接引用 `energy`、`reports` 或 `tailBound`，审计即失败。这有助于发现把结论写进前提的改动。定义的物理解释仍须单独审查。

---

### B.2　守恒前提与极限唯一性的 Lean 证明

下列代码与下一页均摘自 [21]，保留原模块中的变量和记号。第一段定义守恒条件，并把度规中的两通道之和转写为径向测量数据。这里 `S` 是度规数据族。`conserved` 只比较信号，没有引用总能量或尾部界。

```lean
open Real Operational
variable {G : ℝ} {T : Type*} (S : T → EinsteinInput G) (t₀ : T)

def conserved : Prop :=
  ∀ t s, 0 < s → (S t).sum s = (S t₀).sum s

theorem law (h : conserved S t₀) :
    conservationLaw (fun t => (S t).data) t₀ := by
  intro t s hs
  simpa only [sum_eq] using h t s hs
```

空间固定时，以下证明把角向度规系数的相等传递到信号。这是向下一页提供前提的一种途径。

```lean
theorem static_law (fixed : ∀ t x, 0 < x → (S t).g.r x^2 = (S t₀).g.r x^2) :
    conserved S t₀ := by
  have h : fixedSpace (fun t => (S t).data) t₀ := by
    intro t x hx
    rw [(S t).r_eq hx,(S t₀).r_eq hx]
    exact fixed _ _ hx
  intro t s hs
  rw [sum_eq,sum_eq]
  exact law_of_fixed _ _ h t s hs
```

在径向数据层，`D` 指数据族，`signalNorm` 是未拆分信号的积分平方范数。`=ᶠ[atTop]` 表示对所有充分大的尺度相等。下段在两次 `signal_recovery` 之间使用极限唯一性。

```lean
theorem from_signal (h : ∀ t, (D t).signalNorm =ᶠ[atTop] (D t₀).signalNorm) :
    (∀ t, (D t).energy = (D t₀).energy ∧
      (D t₀).energy + (D t).correction = (D t).inertia) ∧
    ∃! M : ℝ≥0∞, ∀ t, (D t).assigned M := by
  have he (t : T) : (D t).energy = (D t₀).energy := by
    apply tendsto_nhds_unique_of_eventuallyEq (D t).signal_recovery (D t₀).signal_recovery
    filter_upwards [h t] with s hs
    rw [estimate,estimate,hs]
  exact ⟨fun t => ⟨he t,he t ▸ (D t).balance⟩,
    (D t₀).energy,fun t => ((D t).assigned_iff _).mpr (he t).symm,
      fun _ h' => ((D t₀).assigned_iff _).mp (h' t₀)⟩
```

这里的 `he` 是由极限证明得出的局部结论。最后三行用它传递能量平衡式，并由 `assigned_iff` 得到唯一扩充值。不同代码段保留各自的命名空间上下文，复验时编译完整模块。

---

### B.3　度规总定理的完整 Lean 陈述与证明

以下为 `GravitationalEnergy.lean` 第 58 至 93 行。变量约定见上一页。`h` 是称序守恒。度规、物质和场方程条件由 `EinsteinInput` 给出。

```lean
theorem gravitational_energy (h : conserved S t₀) :
    (∀ t, (S t).energy = (S t₀).energy ∧
      (S t₀).energy + (S t).binding = (S t).inertia ∧
      Tendsto (estimate G (S t).sum) atTop (𝓝 (S t₀).energy)) ∧
    (∀ t, (∃ P : Apparatus G, ∃ l : ℝ → ℝ, ∀ x > 0, (S t).station P x (l x)) ∧
      ∀ (P : Apparatus G) (l : ℝ → ℝ), (∀ᶠ x in atTop, (S t).station P x (l x)) →
        Tendsto (fun x => ENNReal.ofReal (l x)) atTop (𝓝 (S t₀).energy)) ∧
    ((∃! M : ℝ, ∀ t, (S t).reports M) ↔ Cluster.tailBound (S t₀).sum) ∧
    (∀ s > 0, (∃! M : ℝ, 0 < M ∧ ∀ t, (S t).reports M) ↔
      Cluster.tailBound (S t₀).sum ∧ (S t₀).sum s ≠ 0) ∧
    (∀ s > 0, (S t₀).sum s ≠ 0 ↔ ∃ x > 0, 0 < (S t₀).ρ x) ∧
    ∀ (t : T) (M : ℝ), (S t).reports M →
      0 ≤ M ∧ (S t).energy = ENNReal.ofReal M ∧
      (∀ s > 0, (S t).sum s ≠ ∞) ∧ (S t).inertia ≠ ∞ ∧ (S t).binding ≠ ∞ ∧
      M = (S t).inertia.toReal - (S t).binding.toReal ∧
      Tendsto (fun s => (3/(2*√2*π^2*G))*(s*((S t).sum s).toReal)) atTop (𝓝 M) := by
  obtain ⟨he,_,hf,hp,hn,hb⟩ := conservation_theorem _ _ (law S t₀ h)
  have e (t : T) : (S t).energy = (S t₀).energy := by
    rw [energy_eq,energy_eq,he t]
  refine ⟨?_,?_,?_,?_,?_,?_⟩
  · intro t
    refine ⟨e t,?_⟩
    rw [← e t,energy_eq,binding_eq,inertia_eq,sum_eq]
    exact ⟨(S t).data.balance,(S t).data.theorem4.2.2.2.1⟩
  · intro t
    rw [← e t]
    exact observation _
  · simpa only [reports_iff,sum_eq] using hf
  · intro s hs
    simpa only [reports_iff,sum_eq] using hp s hs
  · intro s hs
    rw [sum_eq,hn s hs]
    exact exists_congr fun x => and_congr_right fun hx => by rw [(S t₀).density_eq hx]
  intro t M hm
  simpa only [energy_eq,inertia_eq,binding_eq,sum_eq] using
    hb t M (((S t).reports_iff M).mp hm)
```

六项结论依次给出守恒与结合修正、站点存在性和共同极限、实数存在唯一性、正实数判据、非零与物质的对应、有限时的实数减法及恢复极限。`obtain` 一行调用径向守恒定理，余下步骤用已经证明的换元关系返回原度规坐标。

**如何阅读类型转换。** `ENNReal.ofReal` 把非负实数读数嵌入扩充非负实数。在最后一个合取项中，`inertia ≠ ∞` 和 `binding ≠ ∞` 同时成立，才有物理上有意义的 `toReal` 减法。把无穷直接送入 `toReal` 会得到约定值零，不能据此宣称系统能量为零。

---

## 附录 C　机器验证结果与复验方法

### C.1　重验记录

证明版本为 [f26c67e8dea9](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder.lean)。本版使用 Lean 4.24.0、锁定的 Mathlib、Python 3.12.16、SymPy 1.14.0 与 mpmath 1.3.0 [19–21]。下表汇总[本次运行记录](https://github.com/beiyu252/papers/blob/a2cd3cb77ee68ca0f6d70cd8841af831aeb95deb/symmetry-order/verification/RESULTS.txt)。

| 检验 | 运行结果 |
| --- | --- |
| Lean 编译与内核重验 | 177 个模块，4,545 条声明，含 3,474 个定理常量 |
| 传递公理 | 仅 `propext`、`Classical.choice`、`Quot.sound` |
| 证明依赖 | 41 个入口，332 条路径，38 组依赖排除检查 |
| 论文对照 | 173 项，32 个编号公式，562 个不同的证明引用 |
| 代数与数值 | 30 组，181 个精确标量残差，56 项断言，21 次数值比较 |
| 附录 D 两次独立复算 | 11 组、90 项精确残差，另 9 组、80 项精确残差 |

内核在只导入外部依赖的环境重验项目声明，含生成的辅助定理。一条与上游完全相同的定理换名后重验。自加公理、未完成证明及不安全或部分定义都会使检查失败。

核验器逐一比对引用的模块、声明名与行号。两版的编号、公式、证明链接、附录 A 的九个印刷值和附录 B 的四段源码均已核对。自动比对不能判定译文语义等价。附录 D 的[原问题复查](https://github.com/beiyu252/papers/blob/a2cd3cb77ee68ca0f6d70cd8841af831aeb95deb/symmetry-order/verification/REVIEW.txt)与[运动度规复算](https://github.com/beiyu252/papers/blob/a2cd3cb77ee68ca0f6d70cd8841af831aeb95deb/symmetry-order/verification/MOVING.txt)分开计数，符号计算不代替极限定理的证明。

[九个库外调用](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/Applications.lean)检验静态正实数读数及结合能、稀疏判据、无界反例、相似制备、闭合切片、径向端守恒、伸缩速度及零质量与正质量实例。另有 30 项[回归测试](https://github.com/beiyu252/papers/blob/a2cd3cb77ee68ca0f6d70cd8841af831aeb95deb/symmetry-order/verification/TESTS.txt)通过，含故意错置的公式、链接和数值，以及应被拒绝的公理、未证结论与不安全定义。

### C.2　如何复验

准备 Git、elan 与 Python 3.10 或以上版本。在仓库的 `symmetry-order/verification` 目录运行以下命令。首次运行需要下载固定版本的依赖。

```sh
python -m pip install -r requirements.txt
python check_lean.py --fetch
python verify.py --check-files --lean
python check_lean.py --trace
```

最后一行输出度规总定理的依赖路径。在 `--trace` 后加 `Radial.EinsteinInput.gyroscope_energy` 或 `Radial.EinsteinInput.sampled_energy` 可分别追查整圈和稀疏采样证明。完整复验的结束标志为 `AUDIT OK` 与 `Lean: passed.`。仅运行 `verify.py` 时不启动 Lean。

---

## 附录 D　可测的称序量与系统尺寸

### D.1　用同一种物理量测两项

取有限维密度矩阵，令 $c=0$。在同一时刻独立制备两份状态 $\rho$。交换算符 $W$ 将 $v\otimes w$ 送到 $w\otimes v$。它自伴且平方为恒等，测量结果为 $+1$ 或 $-1$。在乘积基中逐项求迹得 [22]

$$
\operatorname{Tr}[W(A\otimes B)]=\sum_{i,j}A_{ji}B_{ij}=\operatorname{Tr}(AB).
$$

固定一个能实施的有限群幺正表示 $U_g$，群平均记为 $P$。第一次直接测交换。第二次在每轮随机等概率选取 $g$，只旋转第二份，再测交换。两次的期望分别为

$$
w_0=\operatorname{Tr}\rho^2,\qquad
w_G=\frac{1}{|G|}\sum_{g\in G}
\operatorname{Tr}[W(\rho\otimes U_g\rho U_g^\dagger)] .
$$

这里 $G$ 只在本段表示群。因 $P$ 是希尔伯特–施密特正交投影，$w_G=\operatorname{Tr}[\rho\,P(\rho)]=\operatorname{Tr}[(P\rho)^2]$，故 $S=w_G$，$O=w_0-w_G$。后者由统计量做差得到，无需制备带负本征值的余项。见[交换算符](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L30)、[迹公式](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L38)与[两种制备](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L67)。

在闭合幺正演化下，纯度保持，分量可以互相转化。这里的序表示偏离指定对称性的强度。要度量结晶或热力学有序，须另证与相应序参量的关系。将两项除以总量使和恒为一会失去动力学检验能力。

例如对一个量子比特只平均恒等与相位翻转。对角纯态的读数是 $(S,O)=(1,0)$。等幅纯叠加态的平均为最大混合态，读数是 $(1/2,1/2)$。总量相同，两项都变了。这个例子也说明固定所选群是实验的一部分。

**从守恒到可重建性。** 对状态集上的读数 $I$ 与目标量 $E$，若要求任意两状态同读数就同能量，充要条件是实际取值域上存在 $F$ 使 $E=F\circ I$。逐个读数选取代表状态。等读数必等能量使函数值不依赖代表，反向代入即得。第 10.2 节的不同能级说明纯度不满足此要求。该[判据](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L93)检验信息是否足够。它不排除真实轨道受到额外动力学约束。

---

### D.2　探测长度与物体尺寸

保持物理单位和牛顿常数 $G$ 不变。第 12 节星团的探测长度为 $s$。另用独立测量的 $L$ 表示物体的特征尺寸，例如质量剖面的长度参数。写 $C_G=3/(2\sqrt2\,\pi^2G)$，$F(u)=D(Lu)$。式（24）换元给出

$$
\frac{E}{L}=C_G\lim_{u\to\infty}uF(u).
$$

**两套制备的判据。** 设能量 $E_1,E_0$ 均有有限仪器读数。取任意 $u_n\to\infty$。对两个极限相减得

$$
\lim_{n\to\infty}u_n[F_1(u_n)-F_0(u_n)]
=\frac{1}{C_G}\left(\frac{E_1}{L_1}-\frac{E_0}{L_0}\right).
$$

因此左侧趋零是两者能量按尺寸成比例的充要条件。剖面在小尺度可以完全不同。见[扩展极限](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L31)与[比例判据](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L92)。

同样，若从某项起左侧序列的绝对值不超过 $\delta$，则每单位长度能量之差的绝对值不超过 $C_G\delta$。读数差本身趋零还不够，因为两条不同有限能量的尾部本来就都趋于零。比较前必须乘相对探测长度。

若 $D_1(\lambda s)=D_0(s)$ 在充分大的 $s$ 成立，$\lambda>0$，则即使只知道基准仪器的读数，也有

$$
E_1=\lambda E_0 .
$$

这是把同一极限沿伸缩后的自变量求值。若同一物理长度上的曲线尾部也相等，且 $0<E_0<\infty$，就有 $\lambda=1$。见[伸缩公式](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L48)、[仪器读数](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L58)与[刚性结论](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L64)。

例如，同一无量纲星团剖面取两种长度，空间度规乘 $\lambda^2$，体积元乘 $\lambda^3$，曲率强度乘 $\lambda^{-2}$。代入式（18）、（19），两条曲线各自横向伸缩，两个对数积分分别不变。附录 A.1 的 $E=a/(16G)$ 随 $a$ 加倍。[这项比较](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L114)不能解释成同一物体的膨胀过程。下面对运动度规重新计算。

---

### D.3　运动空间中的曲率和膨胀项

以下另取一族球对称度规。令 $N,X,Y$ 是时间的正函数，$f=f(x)>0$。在规则坐标片上取所需的两阶导数，令宇宙学常数为零。面积半径为 $R=Yf$。

$$
d\ell_4^2=-N^2dt^2+X^2dx^2+R^2d\Omega^2,\qquad
\dot{F}=N^{-1}\partial_t F,\quad F'=X^{-1}\partial_x F .
$$

这里点表示随体固有时间导数，撇表示固有径向导数。定义纵向和角向膨胀率 $H_\parallel=\dot X/X$、$H=\dot Y/Y$，以及 $h=R'/R$。空间切片的切向与径向截面曲率分别为

$$
K_t=\frac{1-(R')^2}{R^2},\qquad K_r=-\frac{R''}{R}.
$$

沿时间、径向和两角向把坐标基分别除以 $N,X,R,R\sin\theta$。由对易子、无挠性和度规相容性求得唯一联络。对切向平面和含径向的空间平面，四维截面项分别为 $K_t+H^2$ 与 $K_r+H_\parallel H$。因此只有内禀曲率读数时，动力学信息可能缺失。

在此正交标架中，令 $\alpha=\ddot X/X$、$\beta=\ddot Y/Y$。对曲率张量收缩得到下列协变分量，其余独立分量为零。

$$
\begin{aligned}
G_{00}&=K_t+2K_r+2H_\parallel H+H^2,\\
G_{01}&=2(H_\parallel-H)h,\\
G_{11}&=-K_t-H^2-2\beta,\\
G_{22}&=G_{33}=-K_r-H_\parallel H-\alpha-\beta .
\end{aligned}
$$

例如时间分量中，里奇张量给出 $-\alpha-2\beta$，标量曲率的一半补回 $\alpha+2\beta$。剩余的内禀项和膨胀项共同决定密度。可用这一消去关系检查收缩时的号差。

从[归一化](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Separated.lean#L93)、[联络唯一性](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Separated.lean#L129)和[逐项微分](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Separated.lean#L214)可追至[截面曲率](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Evolving.lean#L102)与[场张量](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Separated.lean#L238)。这一步不假设时间平移对称性，也没有把第 12 节只适用于固定空间的公式移到运动切片上。

---

### D.4　由局部响应恢复球内质量

记 $U=\dot R=HR$，$Q=R'$。用球对称中的米斯纳–夏普质量 [12, 13] 作为比较量，代入面积半径梯度的模方得

$$
m=\frac{R}{2G}(1+U^2-Q^2)
=\frac{R^3}{2G}(K_t+H^2).
$$

这是给定球面的几何量。其定义独立于作用量端点项。固定空间时膨胀项为零。运动时即使已知道内禀曲率，仍要获得角向膨胀率的大小。见[两个方向导数](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L33)和[球质量分解](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L50)。

在空间积分以前，取式（18）的两个局部响应 $w_S,w_O$。令 $\bar K=(K_t+2K_r)/3$。固定正探测长度 $s$，将 $\phi(z)=z^2/(1+z^2)$ 反演为

$$
b_s(w)=\frac{1}{s^2}\sqrt{\frac{w}{1-w}},\qquad
b_s(w_S)=|\bar K|,\quad b_s(w_O)=\frac{\sqrt2}{3}|K_t-K_r|.
$$

第二式来自三个主值的均方偏差。另记 $\sigma$ 和 $\tau$ 为 $\bar K$ 和 $K_t-K_r$ 的符号，零点取正。由两个线性组合解出

$$
K_t=\sigma b_s(w_S)+\sqrt2\,\tau b_s(w_O).
$$

代入球质量式即可在这个球面上恢复 $m$。见[反演](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L31)、[切向曲率](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L49)与[局部恢复定理](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L80)。此处需要两项、符号与运动数据，所用信息多于空间积分后的称序总和。

在强度有限时，响应严格小于一，分母有定义。接近饱和时该反演可能放大测量误差。第 15.5 节的误差定理针对积分曲线的大尺度尾部，在这里不能充当局部反演的噪声界。

**符号缺失的检验。** 以同一曲率单位计，取 $(K_t,K_r)=(5,2)$ 或 $(1,4)$。两者均值都为 $3$，偏差强度都为 $\sqrt2$，每个探测长度上两项读数都相同，但切向曲率不同。这是[点上的代数反例](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L64)，没有声称两组值都满足第 12 节的全部整体条件。

---

### D.5　何时球面平衡可以延伸到总量

取径向正交基矢指向外方。记 $p=T_{11}$，$j=T_{01}$，故外向能流密度为 $-j$。固定随体坐标 $x$，有 $\dot U=\beta R$、$\dot Q=(H-H_\parallel)Q$。对 D.4 的几何质量直接求导，再代入两项爱因斯坦方程，得

$$
\dot m=\frac{R^2}{2G}(-U G_{11}+Q G_{01})
=4\pi R^2(-pU+jQ).
$$

当 $j=0$ 时，$dm=-p\,4\pi R^2dR$。右端涉及面积半径变化。$4\pi R^2dR$ 通常不同于弯曲切片的固有体积变化。见[几何求导](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L86)、[通量项](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L99)与[压力功](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L109)。

**径向端判据。** 选定用 $x\to\infty$ 的球质量极限定义总量的径向端。设对足够大的每个 $x$，两时刻间度规规则、上述场方程成立、下列被积函数在时间区间上可积。直接在有限球上积分得

$$
W_x=\int_{t_0}^{t_1}4\pi R^2 N(-pU+jQ)\,dt
=m(t_1,x)-m(t_0,x).
$$

给定有限初值 $m(t_0,x)\to E_0$，则对于每个实数 $E_1$，

$$
m(t_1,x)\to E_1\quad\Longleftrightarrow\quad W_x\to E_1-E_0 .
$$

特别地，严格守恒等价于 $W_x\to0$。证明只作极限加减。无需交换时间微分与无穷远极限。D.4 的恢复值也满足这一[双向判据](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L88)。

检验时应同时保留两项的符号。若压力功与穿面能流抵消，极限也可以为零。若只知道没有能流穿越随体球面，仍须检验压力功。第 12 节的固定球面在这一点上有更强的几何限制。

若 $R\to\infty$ 且 $m\to E$ 有限，D.4 还要求 $K_t=-H^2+2GE/R^3+o(R^{-3})$。这是有限性的后果。[必要极限](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L121)不能反过来单凭称序守恒推出。闭合三球面没有这样的无穷远端。

---

### D.6　同一系统整体伸缩的充要条件

在 D.3 中改用固有时间，令 $N=1$，$X=Y=a(t)>0$，固定剖面 $f$，并令 $f(x)\to\infty$。这里 $x,f$ 无量纲，$a$ 有长度量纲。用 $f_x$ 表示坐标导数。代入 D.4 得

$$
m(t,x)=\frac{a f}{2G}\left[1+\dot a^2 f^2-f_x^2\right].
$$

**尺度判据。** 取两个时刻，下标表示在相应时刻取值。假设初始球质量极限 $E_0$ 是实数。对任意实数 $E_1$，下列[等价关系](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L58)成立。

$$
\lim_{x\to\infty}m(t_1,x)=E_1
\ \Longleftrightarrow\
\left(\dot a_1^2=\dot a_0^2\ \land\ E_1=\frac{a_1}{a_0}E_0\right).
$$

**证明。** 从两个有限球面的表达式相减，得到精确差值

$$
m(t_1,x)-\frac{a_1}{a_0}m(t_0,x)
=\frac{a_1 f^3}{2G}(\dot a_1^2-\dot a_0^2).
$$

两时刻的球质量若都有有限极限，右侧括号必须为零。反过来，括号为零时，任意半径的球质量都已按比例变化，取极限即可。见[有限球恒等式](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L47)和[剖面极限](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L34)。

也可从初始有限性读出剖面的约束。将初始时刻的球质量表达式移项，得到

$$
\frac{f_x^2-1}{f^2}
=\dot a_0^2-\frac{2Gm(t_0,x)}{a_0 f^3}\ \longrightarrow\ \dot a_0^2 .
$$

另一时刻若有限，同一左端便不能趋向不同常数。

若全区间都有有限极限，则 $E/a$ 与 $\dot a^2$ 都恒定。这个关系允许零质量。没有除以质量，也没有预设末态存在。

空间度规整体乘一个常数因子时，式（19）的对数尺度积分对伸缩不敏感。上面的速度约束还使用了运动质量公式和初始有限极限。全尺度积分相等本身既不给出速度，也不选定无穷远端的延拓。

---

### D.7　有限端质量的符号由两个方向分别限制

沿用 D.6，取 $G>0$、$f(x)\to\infty$。设在 $t_*$ 的某个开邻域内，$a>0$ 且每个时刻的球质量极限都有限。在 $t_*$ 的充分大半径处要求 D.3 的二阶正则性。用正交标架记

$$
\mathcal N_r=G_{00}+G_{11},\qquad
\mathcal N_\theta=G_{00}+G_{22}.
$$

时间与空间的交叉分量为零。由爱因斯坦方程，上式分别是径向与切向零向量上的应力张量收缩乘 $8\pi G$。零能量条件要求相应收缩非负。

**符号定理。** 记 $E_*=E(t_*)$。下列条件分别只须在观测时刻 $t_*$ 对充分大的 $x$ 成立。

$$
\mathcal N_r\ge0\ \Longrightarrow\ E_*\le0,\qquad
\mathcal N_\theta\ge0\ \Longrightarrow\ E_*\ge0 .
$$

若两者同时成立，则 $E_*=0$，且同一剖面上所有有限端质量均为零。此时尺度仍可随时间变化。

**第一步　加速度。** D.6 给出邻域内 $\dot a^2$ 恒定。若 $\dot a_*\ne0$，求导得 $\ddot a_*=0$。若 $\dot a_*=0$，则邻域内速度处处为零，仍有 $\ddot a_*=0$。这一步同时覆盖静止情形。见[两种速度的证明](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L179)。

**第二步　径向导数。** 以下量均取在 $t_*$。有限性给出

$$
f_x^2=1+\dot a^2 f^2-\frac{2Gm}{af},
\qquad \frac{2Gm}{af}\longrightarrow0 .
$$

所以在外层 $f_x^2>1/2$。又因 $f\to\infty$，从任意外层点出发，都能在更远处找到较大的函数值。由中值定理，两点间某处 $f_x>0$。导数连续且在外层无零点，故整个外层 $f_x>0$。见[向外递增的推导](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L142)。

以上两步分开使用时间和空间条件。第一步要比较相邻时刻，第二步只用一个时刻的质量极限和空间正则性。均未假定质量符号或半径向外单调。

---

### D.7.1　质量与半径的比值和乘积

**第三步　沿两个方向取零向量。** 在 $t_*$ 写

$$
R=af,\qquad A=\dot a^2 f-f_{xx},\qquad
B=1+\dot a^2 f^2-f_x^2 .
$$

此处 $A,B$ 只用于简写。将 $\ddot a=0$ 代入 D.3 的场张量，分别取[径向收缩](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L78)和[切向收缩](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L214)，得到

$$
\mathcal N_r=\frac{2A}{a^2 f},\qquad
\mathcal N_\theta=\frac{fA+B}{a^2 f^2}.
$$

因为 $m=RB/(2G)$ 且 $B_x=2f_x A$，对不同的半径权重求导给出

$$
\partial_x(m/R)=\frac{a^2 f f_x}{2G}\mathcal N_r,\qquad
\partial_x(mR)=\frac{a^4 f^3 f_x}{G}\mathcal N_\theta .
$$

两个系数在外层都严格为正。见[比值的导数](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L95)和[乘积的导数](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L231)。

**第四步　极限。** 若 $\mathcal N_r\ge0$，则 $m/R$ 在外层不减。又因 $m$ 有有限极限而 $R\to\infty$，比值趋于零，故在外层只能非正。于是 $E_*\le0$。这就证明了[径向界](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L200)。

若 $\mathcal N_\theta\ge0$，则 $mR$ 在外层不减。固定其中一点 $x_0$，有

$$
m(x)\ge\frac{m(x_0)R(x_0)}{R(x)}\longrightarrow0
\qquad (x\to\infty).
$$

故 $E_*\ge0$。见[切向界](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L251)。合并两界后，将 D.6 用于任一尺度为正且有有限质量极限的时刻，得到[跨时刻结论](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L287)

$$
E(t)=\frac{a(t)}{a(t_*)}E_*=0 .
$$

径向条件单独就排除了正的有限极限，即使尺度恒定也一样。第 12 节的静态星团容许时钟速率随半径改变。此处要求同一固有时间、固定剖面和无穷远端。闭合切片没有这种端。

---

### D.7.2　同一种膨胀速度下的三种质量符号

取 $a(t)=t>0$、$b\in\mathbb R$、$y=e^{-x}$。在一个球对称外层令

$$
f(x)=e^x-y/4+b y^2,\qquad
f_x=e^x+y/4-2b y^2,\qquad f_{xx}=f+3b y^2 .
$$

由[一阶导数](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L27)和[二阶导数](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L34)可见，远处 $f,f_x>0$，且 $f\to\infty$。见[无界性](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L42)和[外层正则性](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L46)。

**先求质量。** 代入 D.6，整理为关于 $y$ 的多项式，得到

$$
m=\frac{t}{2G}(1-y^2/4+b y^3)(6b+b y^2/2-3b^2 y^3),
\qquad E(t)=\frac{3bt}{G}.
$$

因此任意 $b$ 都给出有限极限。见[有限球公式](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L51)和[极限](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L63)。

**再检验两个条件。** 分别代入 D.7.1 的收缩公式，得到

$$
\mathcal N_r=\frac{-6b y^2}{t^2 f},\qquad
\mathcal N_\theta=\frac{b y(3+5y^2/4-6b y^3)}{t^2 f^2}.
$$

圆括号趋向 $3$。足够远处，径向条件等价于 $b\le0$，切向条件等价于 $b\ge0$。见[两项收缩](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L72)、[符号检验](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L92)和[参数族定理](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L113)。

| 参数 | 径向收缩 | 切向收缩 | 端质量 |
| --- | --- | --- | --- |
| $b>0$ | 负 | 正 | 正，随时间增加 |
| $b=0$ | 零 | 零 | 始终为零 |
| $b<0$ | 正 | 负 | 负，随时间减小 |

中间一行还可逐点检验。当 $b=0$ 时，任一正则球面的质量与爱因斯坦张量均为零，且 $\dot a=1$。见[真空实现](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L125)。

所以，有限性和两种零能量条件相容，零端质量并不迫使尺度恒定。这族例子只规定了外层几何，未要求存在正则中心，也未给出整个闭合宇宙的能量定义。

---

### D.8　紧致孤立空间可以有两项同时增长

取空间 $S^1\times S^2$，令 $z$ 的周期为 $2\pi$。对 $t,b>0$ 取

$$
d\ell_4^2=-dt^2+t^2dz^2+b^2d\Omega^2 .
$$

空间紧致无边界。变换 $T=t\cosh z$，$Z=t\sinh z$ 表明前两维局部平直。识别 $z$ 相差一个周期的点相当于作等距变换。纵向膨胀，球面半径不变。见[紧致性](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L40)和[局部度规恒等式](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L50)。

把 $N=1,X=t,Y=b,f=1$ 代入 D.3。混合爱因斯坦张量为 $b^{-2}\operatorname{diag}(-1,-1,0,0)$。源与第 20.2 节相同，$\epsilon=1/(8\pi Gb^2)$，纵向压力为 $-\epsilon$，横向压力与能流为零。主导能量条件成立。每个对称球的质量都是 $b/(2G)$。该球质量没有包含沿圆周相隔的所有位置。见[从度规到场与读数](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DynamicExamples.lean#L49)。

令 $A=1/(3b^2)$，$B=\sqrt2/(3b^2)$。三维体积为 $V=8\pi^2tb^2$。沿一个周期积分给出

$$
D_S(s)=\frac{V}{s^3}\phi(s^2 A),\qquad
D_O(s)=\frac{V}{s^3}\phi(s^2 B).
$$

对任一非负均匀强度 $p$，相应的对数积分为 $\kappa Vp^{3/2}$，其中 $\kappa=\pi/(2\sqrt2)$。故

$$
J_S+J_O=\frac{8\pi^2\kappa(1+2^{3/4})}{3\sqrt3}\frac{t}{b}.
$$

固定 $b$ 时，两个响应核都与时刻无关，且在正尺度上严格为正。每段固有长度贡献相同，圆周的固有长度则正比于 $t$。增长来自体积。用体积去除这一因子会改变量的定义和第 15 节的质量标定。

任意固定正尺度上两项都严格增长，两个对数积分也分别严格增长，且在每个有限正时刻都有限。见[周期积分](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L97)、[精确系数](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L81)和[严格不等式](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L146)。这否定的是本曲率定义在任意孤立系统中的守恒性。

---

### D.9　相同的空间切片可以有不同的能量关系

取闭合宇宙的共形时间 $\eta$。写 $v=da/d\eta$，$w=dv/d\eta$。令 $N=X=Y=a(\eta)$，$f(\chi)=\sin\chi$。圆三球面的两项读数为

$$
D_S(s;a)=\frac{2\pi^2a^3s}{a^4+s^4},\qquad D_O=0,\qquad J_S+J_O=\frac{\pi^3}{\sqrt2}.
$$

同一 $s$ 上，$a=s$ 和 $a=2s$ 时的总读数分别是 $\pi^2$ 和 $16\pi^2/17$。见[局部投影](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DynamicExamples.lean#L89)、[对数积分](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L25)和[定长检验](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L40)。

D.3 的全部场方程等价于以下两式 [23]。

$$
3(v^2+a^2)=8\pi G\epsilon a^4,\qquad
v^2-2aw-a^2=8\pi Gp a^4 .
$$

固定最大半径 $L$。令 $E_{\mathrm{mat}}=2\pi^2a^3\epsilon$，$E_L=3\pi L/(4G)$。代入下列尺度因子并求导即可核对两种解。

$$
\begin{aligned}
p=0:\quad &a=L(1-\cos\eta)/2,\quad E_{\mathrm{mat}}=E_L ,\\
p=\epsilon/3:\quad &a=L\sin\eta,\quad E_{\mathrm{mat}}=E_L\,L/a .
\end{aligned}
$$

两种密度依次满足 $8\pi G\epsilon=3L/a^3$ 与 $8\pi G\epsilon=3L^2/a^4$。两幅图使用相同的长度单位。

![图 6　左图改变切片半径，横轴是探测长度。右图改变物理半径，比较尘埃与辐射的物质能量。标记处的横坐标均为二分之一。](figures/size.svg)

*图 6　左图改变切片半径，横轴是探测长度。右图改变物理半径，比较尘埃与辐射的物质能量。标记处的横坐标均为二分之一。*

两种解都满足 $dE_{\mathrm{mat}}=-p\,d(2\pi^2a^3)$。压力做功解释了差别。见[度规方程](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DynamicExamples.lean#L122)、[尘埃](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L70)、[辐射](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L90)与[功率恒等式](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L116)。

---

### D.10　相同读数与实际守恒的区别

**闭合切片的简并。** 固定随体球 $\chi$。由 D.4 及 D.9 的第一条场方程，

$$
R=a\sin\chi,\qquad
m=\frac{R}{2G}\left(1+\frac{v^2\sin^2\chi-a^2\cos^2\chi}{a^2}\right)
=\frac{4\pi}{3}\epsilon R^3 .
$$

尘埃取 $\eta=\pi/2$，辐射取 $\eta=\pi/6$。二者都在膨胀，半径都是 $a=L/2$。两条完整空间响应逐点相同。辐射的物质能量却等于尘埃的两倍，在 $\chi=\pi/2$ 的球质量也是两倍。按 D.1，加入物理半径仍不能从这两条曲线统一重建物质能量或该球质量。见[球质量公式](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L136)、[两套度规的比较](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ExpandingExamples.lean#L24)与[不可重建性](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L177)。

**单条轨道上的检验。** 另取非紧、空间平直的辐射解，以固定的长度单位写成 $N=X=Y=\eta>0$、$f(x)=x$。D.3 给出

$$
8\pi G\epsilon=3/\eta^4,\quad p=\epsilon/3,\qquad
K_t=K_r=0,\qquad m(\eta,x)=\frac{x^3}{2G\eta}.
$$

所有时刻、所有正探测长度上，两个分量及其对数积分均为零。任一 $x>0$ 的球质量却严格下降，随 $x\to\infty$ 发散。见[场方程](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ExpandingExamples.lean#L70)与[轨道反例](https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ExpandingExamples.lean#L110)。守恒的空间信号既不能保证球质量不变，也不能保证径向端具有有限总量。

三项检验回答的是不同问题。D.8 中空间紧致，读数本身不守恒。D.9 比较两种状态，否定由读数唯一反演能量。这里的非紧解沿一条真实轨道保持读数，却有压力功。最后一个例子没有构造随时间改变的有限整体质量。

**结论。** 第 15 节在独立标定下恢复静态星团的含引力能量。D.2 检验不同制备的尺寸比例。D.5 至 D.7 给出指定运动模型的质量平衡与符号界。物质积分和指定球面的质量都没有自动取得闭合宇宙唯一总能量的地位。

---

## 参考文献　量子信息与矩阵分析

\[1\] Č. Brukner and A. Zeilinger. Operationally invariant information in quantum measurements. [Physical Review Letters 83, 3354–3357 (1999)](https://doi.org/10.1103/PhysRevLett.83.3354).

\[2\] S. D. Bartlett, T. Rudolph and R. W. Spekkens. Reference frames, superselection rules, and quantum information. [Reviews of Modern Physics 79, 555–609 (2007)](https://doi.org/10.1103/RevModPhys.79.555).

\[3\] I. Marvian and R. W. Spekkens. Extending Noether’s theorem by quantifying the asymmetry of quantum states. [Nature Communications 5, 3821 (2014)](https://doi.org/10.1038/ncomms4821).

\[4\] D. M. Reich, G. Gualdi and C. P. Koch. Minimum number of input states required for quantum gate characterization. [Physical Review A 88, 042309 (2013)](https://doi.org/10.1103/PhysRevA.88.042309).

\[5\] M. H. Goerz, D. M. Reich and C. P. Koch. Optimal control theory for a unitary operation under dissipative evolution. [New Journal of Physics 16, 055012 (2014)](https://doi.org/10.1088/1367-2630/16/5/055012).

\[6\] K. Mayer and E. Knill. Quantum process fidelity bounds from sets of input states. [Physical Review A 98, 052326 (2018)](https://doi.org/10.1103/PhysRevA.98.052326).

\[7\] J. Wallman, C. Granade, R. Harper and S. T. Flammia. Estimating the coherence of noise. [New Journal of Physics 17, 113020 (2015)](https://doi.org/10.1088/1367-2630/17/11/113020).

\[8\] R. Bhatia. [Matrix Analysis](https://doi.org/10.1007/978-1-4612-0653-8). Graduate Texts in Mathematics 169. Springer, 1997. Chapter II.

\[9\] W. F. Stinespring. Positive functions on $C^*$-algebras. [Proceedings of the American Mathematical Society 6, 211–216 (1955)](https://doi.org/10.1090/S0002-9939-1955-0069403-4).

\[10\] J. Watrous. [The Theory of Quantum Information](https://doi.org/10.1017/9781316848142). Cambridge University Press, 2018. Chapters 2 and 3.

\[11\] M.-D. Choi. Completely positive linear maps on complex matrices. [Linear Algebra and its Applications 10, 285–290 (1975)](https://doi.org/10.1016/0024-3795%2875%2990075-0).

---

## 参考文献　引力物理与计算方法

\[12\] C. W. Misner and D. H. Sharp. Relativistic equations for adiabatic, spherically symmetric gravitational collapse. [Physical Review 136, B571–B576 (1964)](https://doi.org/10.1103/PhysRev.136.B571).

\[13\] S. A. Hayward. Gravitational energy in spherical symmetry. [Physical Review D 53, 1938–1949 (1996)](https://doi.org/10.1103/PhysRevD.53.1938).

\[14\] L. B. Szabados. Quasi-local energy-momentum and angular momentum in general relativity. [Living Reviews in Relativity 12, 4 (2009)](https://doi.org/10.12942/lrr-2009-4).

\[15\] A. Einstein. On a stationary system with spherical symmetry consisting of many gravitating masses. [Annals of Mathematics 40, 922–936 (1939)](https://doi.org/10.2307/1968902).

\[16\] K. Lake. Galactic halos are Einstein clusters of WIMPs. [arXiv:gr-qc/0607057 (2006)](https://arxiv.org/abs/gr-qc/0607057).

\[17\] T. Rothman, G. F. R. Ellis and J. Murugan. Holonomy in the Schwarzschild-Droste geometry. [Classical and Quantum Gravity 18, 1217–1233 (2001)](https://doi.org/10.1088/0264-9381/18/7/306).

\[18\] C. W. F. Everitt et al. Gravity Probe B: Final results of a space experiment to test general relativity. [Physical Review Letters 106, 221101 (2011)](https://doi.org/10.1103/PhysRevLett.106.221101).

### 程序与数学库

\[19\] L. de Moura and S. Ullrich. The Lean 4 theorem prover and programming language. [Automated Deduction – CADE 28, 625–635 (2021)](https://doi.org/10.1007/978-3-030-79876-5_37). 复核版本为 [Lean 4.24.0](https://github.com/leanprover/lean4/releases/tag/v4.24.0) 和 [Mathlib 4.24.0](https://github.com/leanprover-community/mathlib4/tree/f897ebcf72cd16f89ab4577d0c826cd14afaafc7)。

\[20\] A. Meurer et al. SymPy: Symbolic computing in Python. [PeerJ Computer Science 3, e103 (2017)](https://doi.org/10.7717/peerj-cs.103). 符号计算使用 [SymPy 1.14.0](https://pypi.org/project/sympy/1.14.0/)，数值积分使用 [mpmath 1.3.0](https://pypi.org/project/mpmath/1.3.0/)。

\[21\] 本文配套 Lean 证明。[固定的源文件与内核重验程序](https://github.com/beiyu252/papers/tree/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal)，提交 f26c67e8dea9，2026 年 12 月 26 日。

### 附录 D 补充文献

\[22\] A. K. Ekert, C. Moura Alves, D. K. L. Oi, M. Horodecki, P. Horodecki and L. C. Kwek. Direct estimations of linear and nonlinear functionals of a quantum state. [Physical Review Letters 88, 217901 (2002)](https://doi.org/10.1103/PhysRevLett.88.217901).

\[23\] S. M. Carroll. Lecture notes on general relativity. [arXiv:gr-qc/9712019 (1997)](https://arxiv.org/abs/gr-qc/9712019), §8.
