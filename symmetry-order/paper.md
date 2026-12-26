# 称序守恒、引力质量与空间尺度

**空间变化率、两根标尺与含引力的能量读数**

预印本 · 第 4.1 版 · 2026 年 12 月 27 日 · 未经同行评议

### 摘要

对称和有序能否用同一种物理量度量？本文把二者定义为两次预测实验相对于零预测的均方损失下降量。用标尺沿法向的伸缩率选择反射对称。一次实验寻找反射不变的最佳读数，另一次在扣除模板后寻找剩余的可预测信号。

记无量纲速率为 $x=R\,n(\log\ell)$，两臂实验的总增益为 $I$。在带单位的 $C^*$ 代数的全体态上，切片相对历史保留每一对制备的总增益，当且仅当切片能区分不同的历史态。两个分量分别为

$$
S_x=\frac{I}{1+x^2},\qquad O_x=\frac{x^2I}{1+x^2}.
$$

这一判据适用于同一历史代数中的量子或经典读数。守恒传递实验参照。平直面片、独立混合和弱场轨道另行确定局部质量标定。对指定扫描取质量总变差。当各方向长度和相应观测量不变时，该总量守恒。推导未假设时间平移对称性或能量守恒。

同比例伸缩时，经典和量子模型均满足 $E_*=aH(\dot a^2)$，函数由参考曲面决定。闭合圆宇宙给出 $E=a(1+\dot a^2)/G$。另一闭合解在内禀度规和全部体积历史相同时仍有剪切造成的精确总量差。在给定形变族的圆切片上，两个预设方向的标尺足以恢复优化总量，一根固定标尺有严格正的最坏误差下界。

文中给出 Lean 证明和独立坐标复算。结论依赖切片、仪器和整体规则。物理隔离本身尚不足以保证这些条件或选出普适的绝对能量。

**关键词**　称序守恒　变化率　量子测量　准局域质量　形式化证明

---

## 1　问题与研究背景

一组旋转可以抹去方向，却保留旋转平均。相位平均可以消去相干项，却保留对角成分。若分别记录保留和消去的两部分，它们的强度能否严格互补？若互补性在少数输入上成立，能否断定整个物理过程都保存信息？把同一思路用于空间曲率时，它又能决定多少引力能量？本文依次研究这三个问题。

### 1.1　用语与已知结果

“称”是对给定对称操作取平均后留下的结构。“序”是相对于该对称性的偏离。有序一词在这里不涉及热力学熵减。改变所选对称操作，通常会改变两个分量。总强度只取决于原始信号。量子态纯度、群平均与不对称性度量已有充分研究 [1–3]。“称序守恒定律”在本文指满足给定演化条件时的守恒命题。分解恒等式本身没有时间信息。

少量输入态表征量子门的方法已有先例。Reich、Gualdi 与 Koch 研究了目标门的表征 [4]，Goerz、Reich 与 Koch 在耗散控制中使用了三种输入 [5]。Mayer 与 Knill 从若干态的保真度约束过程保真度 [6]，Wallman 等通过纯度表征噪声的幺正性 [7]。本文沿用非简并混合态、相干态和最大混合态的设计。这里不指定目标门，只比较每种输入在映射前后的一个标量。我们求使判据普遍有效的参数范围及误差指数。三个标量不能识别具体是哪一个幺正算符。

在广义相对论中，准局域质量、边界能量与封闭宇宙的整体量需要分别定义 [12–14]。本文选取球对称的米斯纳–夏普质量作为独立比较量，推导它与结构信息之间的关系。推导中不用正则哈密顿量、净引力通量或远处光线散射。

### 1.2　适用范围与约定

量子部分将整个被研究系统的操作描述为完全正保迹映射。允许检验的映射包括有噪声的过程。几何部分采用号差 $(-,+,+,+)$，令光速为 1，$G$ 为牛顿引力常数。第一部分的参数 $c$ 始终表示探针响应参数。空间固定指在同一组随体标记下，所有空间方向的固有距离均不随时间变。该条件允许各位置的钟速随时间变化。

本文把所有相关物质与引力计入整体。所谓孤立，指没有外部驱动或与外界的能量交换。该定义包括无边界的整个空间。若把“总质量有限”纳入孤立的定义，有限性问题就已在定义中得到回答。

第 22 至 32 节用预测实验定义称与序。第 33 至 55 节把速率加入实验，研究历史可辨识性和含引力的总量。附录 D 区分探测长度、物体尺寸与空间膨胀。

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

**算符的确定。** 对 $c\ge0$，在每个本征空间上取标量 $(1+cp^2)^{-1/2}$。所得正算子 $B$ 满足 $B^2(I+cA^2)=I$。任一正解都与自身平方对易，并在各谱子空间上取同一正平方根，故 $B$ 唯一。这样得到的 $Y_c=AB$ 及 $A^{3/2}$ 都与坐标无关。证明入口见 [紧性](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/CompactOperator.lean#L85)、[正根唯一性](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/InverseRoot.lean#L116)及[算子总定理](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/DensityTheorem.lean#L30)。

**强连续性。** 把希尔伯特–施密特算子 $T$ 写成平方可和列族 $(Tb_j)_j$。利用帕塞瓦尔恒等式和两次非负求和换序，取伴随、换正交基及幺正共轭均保持列平方和。原空间中 $U_g$ 强连续，因而每个 $U_gTU_g^\dagger b_j$ 连续。有限列逼近给出列空间中的弱连续性。由下式再得强连续性。

$$
\|V_gT-V_hT\|_2^2=2\|T\|_2^2-2\operatorname{Re}\langle V_gT,V_hT\rangle_2 .
$$

由此可以在列空间内积分，再把结果作用到任意向量。[连续性证明](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/StrongContinuity.lean#L78)和[群平均定理](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/HaarSignal.lean#L69)把这一构造接回式（1）和（2）。极限过程中没有将无穷维态截断成固定大小的矩阵。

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

对于每个 $c>4/3$，都有二能级通道和符合式（5）的输入使第一条成立而第二条失败。因此统一适用于所有此类输入设计的参数区间恰为 $[0,4/3]$。[Lean 判据](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L107)也可由[任意正交归一基下的证明](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/ExtensionProof.lean#L72)核验。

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

钻石范数取不带 $1/2$ 的约定，即允许任意有限辅助系统的诱导迹范数上确界 [10]。该界适用于已知三个误差上界的实验，不包含从有限份样品估计谱函数的统计开销。常数依赖维数与谱隙，谱隙很小时上界可能退化到 2。见 [Lean 误差定理](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L114)与[式（12）的证明](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Diamond.lean#L91)。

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

无限叠加仍可归一，平均激发数却无穷。这里只比较测得的能量差。装置的基态没有提供宇宙的绝对零点。见[两能级反例](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/FunctionalCalculus.lean#L116)及[无界激发数反例](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Pure.lean#L114)。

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

记 $D=D_S+D_O$。[局部正交恒等式](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Intensity.lean#L98)及[积分等式](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ConservedSignal.lean#L27)说明，可直接累计响应的平方范数，无须分开保存两条曲线。若随体标记下空间度规逐时固定，$A,B$ 和固有体积元也固定。每个有限尺度积分及有限的 $J_S+J_O$ 因而逐时守恒。对无穷积分只能说两时刻的扩充实数相同。可用 $H(v)=v/(1+v)$、$H(\infty)=1$ 给出有界总读数。精确编码可逆，但接近饱和时有限精度难以分辨尾部大小。

---

## 12　从度规和物质条件出发

我们先研究单个时刻的数据。取 $G>0$，宇宙学常数为零，球对称、零移位。用径向固有距离 $\xi$ 和面积半径 $r$ 表示度规，球面面积为 $4\pi r^2$，允许正的钟速 $N$ 随位置和时间改变。

$$
d\ell_4^2=-N(t,\xi)^2dt^2+d\xi^2+r(\xi)^2d\Omega^2 .
$$

**输入条件。** 径向坐标遍及 $[0,\infty)$。中心有 $r(0)=0$、$q(0)=1$，其中 $q=dr/d\xi$。两者连续，正半轴上 $r>0$，$q>0$ 且 $q^2>2/3$。取足以作下列局部微分的正则性。物质密度 $\epsilon\ge0$，法向和径向场方程为 $G_{nn}=8\pi G\epsilon$、$G_{11}=0$。不要求总积分有限、渐近平直或存在类时 Killing 场。

Lean 中的 $q$ 是 $x=r^3$ 的函数，要求它在 $x>0$ 上连续可微。正交标架计算还用到 $N$ 及其对数径向导数的局部可微性。由斜率下界和中值定理，$r$ 严增且趋于无穷。由连续性，每个正半径都在图中出现。故可作全局径向换元。见[覆盖性](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/EinsteinInput.lean#L64)与[坐标对应](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/MeasuredMetric.lean#L62)。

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

[曲率计算](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/MetricCurvature.lean#L92)和[爱因斯坦张量计算](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/MetricCurvature.lean#L103)均从度规系数求导。[质量导数](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ProperVolume.lean#L74)由分量方程推出。这里的 $m$ 先是球上的几何量。它与独立标定的物理读数如何联系，留待第 13 节证明。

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

因 $v^2<1/4$，故主导能量条件成立。非负密度是物质假设。信息强度为非负数一事不会给出物质的符号。相关证明见[径向方程](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Orbit.lean#L114)、[横向压力](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Orbit.lean#L51)和[能量条件](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Realization.lean#L102)。

若各时刻的空间度规相同，式（22）右端也相同。对连续且归一为 $N(t,0)=1$ 的中心钟，对比两个时刻的 $\log N$，其差的空间导数和中心值都为零。由中值定理，二者相同。[中心钟证明](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Orbit.lean#L156)给出此模型内的结果。后文的能量恢复不需要预先作此归一。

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

先用非负加法，待 $E$ 有限才能相减。此时引力对物质固有总和的修正为 $-B_{\mathrm{bind}}$。这给出该类切片上的整体关系，无须为一般时空指定局部引力能量密度。见[有限球](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteBall.lean#L60)与[全空间恒等式](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ProperVolume.lean#L71)。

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

[相位导数](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Gyroscope.lean#L69)、[完整一圈](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Gyroscope.lean#L94)和[轨道存在性](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Gyroscope.lean#L113)的 Lean 证明分别检验微分方程、累积角和可实现性。仅观测模 $2\pi$ 的末态角度不属于此处的输入。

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

这里比较一族分别制备的解。$L$ 是制备参数，没有沿某一时间演化保持质量的假设。证明用到[标准体构造](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Experiment.lean#L30)、[惯性能量夹逼](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Standards.lean#L97)、[正质量刻度](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Calibration.lean#L56)、[零点](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Calibration.lean#L63)与[仪器存在性](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Experiment.lean#L159)。这一标定固定有限位置的读数。怎样从这些读数定义整体量，仍须说明。

---

### 13.2　独立于信息积分的整体读数

在每个 $\xi>0$ 处，允许选择两种局部仪器。其一在自由圆轨道上测自旋与方位角的瞬时速率比，以第 13.1 节的规则读数。第 15.4 节再用整圈记录替代瞬时速率。其二用式（30）的相反速度潮汐实验测 $k_T$，读作 $r^3 k_T/(2G)$。两者在共同适用处一致。潮汐实验在真空也有定义，包括 $m=0$ 的平直区域。

以 $\ell(\xi)$ 表示一种沿半径布置的读数。允许在不同位置切换自旋与潮汐两种实验，只要求在所有充分大的 $\xi$ 处符合局部实验。记 $\mathcal R_t(M)$ 为以下断言。

**仪器极限。** 对每一台合格仪器及每一种合格布置，都有 $\ell(\xi)\to M$。这里 $M$ 为实数。对非紧球对称空间，取这个沿半径的共同极限作为总读数的延拓规则。

定义中没有使用 $D$、物质体积积分或时间守恒。存在性必须另证，否则全称量词可能空真。[站点存在性](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L45)证明每个正距离都有可用布置。由[站点等价](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DirectReadings.lean#L73)及式（20）、（23）、（30），每个合格值都等于同一 $m(r(\xi))$。因此

$$
\mathcal R_t(M)\quad\Longleftrightarrow\quad
M\ge0\quad\land\quad E_t=M<\infty .
$$

式中 $E_t$ 是第 12.3 节的扩充非负积分。[实数读数定理](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L74)由极限唯一性得到上式。若 $E_t=+\infty$，所有布置都发散至正无穷，无一给出实数。

### 13.3　端点项与测量条件

令作用量为 $\mathcal A$，对变分族 $z_\lambda$ 加上端点差 $F(b(z_\lambda))-F(a(z_\lambda))$。若两个端点在 $\lambda=0$ 邻域固定，附加项为常数，于是

$$
\left.\frac{d}{d\lambda}\right|_0
[\mathcal A(z_\lambda)+F(b(z_\lambda))-F(a(z_\lambda))]
=\left.\frac{d}{d\lambda}\right|_0\mathcal A(z_\lambda).
$$

[端点变分引理](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Conservation.lean#L24)还证明两侧具有同一给定导数的充要关系。在物理解和物理边界条件不变时，局部几何、质量标准体和仪器读数均不变。这里没有处理改变物理边界条件的变分，也没有用端点自由度来指定能量零点。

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

**证明的次序。** [四条读数的一致性](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Operational.lean#L55)由[站点极限](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalStation.lean#L113)、[加权积分](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Tonelli.lean#L155)和[尺度极限](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Tonelli.lean#L208)组成。有限质量与无界质量分别在第 14.2 节和第 15.1 节证明。至此只需逐个研究单个时刻，尚未比较不同时刻的能量。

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

当 $M=0$，整个剖面恒为零。乘回常数，得到 $\lim sD_O=2\sqrt2\pi^2 GM/3$。见[误差消失](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Finite.lean#L191)、[核积分](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Finite.lean#L39)与[参考极限](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Finite.lean#L119)。

### 14.3　为何可以只测总量

在有限质量分支，由 $A\ge0$、$q\ge q_*$ 和第 14.1 节可知 $A$ 对固有体积可积。逐点 $s^{-2}\Phi(s^2 A)\to0$，且由 $A/2$ 支配，故 $sD_S(s)\to0$。[称分量消失](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Finite.lean#L164)使总量与序分量的大尺度系数相同。若 $M$ 无界，只要证明 $sD_O(s)\to\infty$，加上非负称分量就保留这个极限。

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

**形式化细节。** Lean 让 $T$ 随 $k$ 一起增大，无须估计最后一次过阈值的精确位置。[最后一个交点](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Unbounded.lean#L78)与[积分下界](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Unbounded.lean#L127)在有限区间上证明，[发散定理](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Unbounded.lean#L152)用扩充非负积分取极限。这避免把不可积实函数的默认积分值误读为物理读数。

---

### 15.2　有限性、非零读数与空间分布

由 $q_*<q\le1$ 和定理 4，不用任何外部边界条件即得

$$
M<\infty\quad\Longleftrightarrow\quad
\int_0^\infty D_S(s)\,ds<\infty
\quad\Longleftrightarrow\quad D_O(s)=O(s^{-1})\quad(s\to\infty).
\tag{25}
$$

由总量版本的式（24），上式也等价于 $D(s)=O(s^{-1})$。记这一尾部条件为 $\mathcal B(D)$，即存在 $s_0>0$ 和有限的 $b$，对所有 $s\ge s_0$ 有 $sD(s)\le b$。极限有限则最终有界，反之，若质量无界，第 15.1 节已证明放大后的读数趋于正无穷。见[有限性判据](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Operational.lean#L70)。

**不同尺度之间的约束。** 对 $0<s\le t$，由式（3）的单点关系先逐点比较，再对两个通道积分，得

$$
s^3 D(s)\le t^3 D(t),\qquad sD(t)\le tD(s).
$$

第一式来自 $\Phi$ 在非负轴上单调。第二式来自 $\Phi(v)/v^2=1/(1+v^2)$ 递减，$v=0$ 时直接核对。一处读数为零则所有正尺度读数为零。由式（20）和非负连续密度，若某处 $\epsilon>0$，则某个区间的 $A>0$，故每个尺度都有正读数。反之，若处处 $\epsilon=0$，规则中心给出 $m=0$，式（21）使 $A=B=0$。从而对任意指定 $s_*>0$，

$$
D(s_*)\ne0\ \Longleftrightarrow\ E>0\
\Longleftrightarrow\ \exists\,\xi>0,\ \epsilon(\xi)>0 .
$$

右侧只判正号，容许无穷。[跨尺度约束](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/AcrossScales.lean#L50)与[可见性](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ConservationTheorem.lean#L29)均针对总量。

**体积分布检验。** 令 $V(b)=\operatorname{Vol}\{x:B(x)>b\}$，$z=s^{-2}$。分层积分得

$$
\frac{z}{2}V(z)\le sD_O(s)=
\int_0^\infty\frac{2zt\,V(zt)}{(1+t^2)^2}\,dt .
$$

若 $J_O<\infty$，则 $b^{3/2}V(b)\le J_O/\kappa$ 控制大阈值端。若小阈值端的 $bV(b)$ 有界，就有全轴上界 $bV(b)\le C$。代入右端，所得上界为 $C\pi/2$。反向用左端。故此时能量有限等价于 $\limsup_{b\downarrow0}bV(b)<\infty$。见[超水平集判据](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Superlevel.lean#L50)。

---

### 15.3　核心推论　从称序守恒到含引力能量守恒

设 $T$ 为任意时刻集合，$t_0\in T$。每个 $t$ 提供一份符合第 12 节的度规与物质数据，共用 $G$ 和测量单位。每份数据在本身的图中满足零外挠曲率条件。允许比较不同的图，这种比较没有构造任意时变空间度规的四维解。

**守恒推论。** 假设对任意 $t\in T$ 和 $s>0$，$D_t(s)=D_{t_0}(s)$。则所有仪器的扩充极限相同，$E_t=E_{t_0}$，且 $E_{t_0}+B_{\mathrm{bind},t}=E_{\mathrm{prop},t}$。存在唯一实数 $M$ 作为所有时刻的共同报告值，当且仅当 $\mathcal B(D_{t_0})$ 成立。对任意指定 $s_*>0$，要使该实数严格为正，充要条件是再有 $D_{t_0}(s_*)\ne0$。

**证明。** 先在单个时刻从局部实验得到 $\mathcal R_t$，再由定理 4 求尺度极限。此时第一次使用跨时刻的称序守恒，

$$
E_t=\lim_{s\to\infty}C_GsD_t(s)
=\lim_{s\to\infty}C_GsD_{t_0}(s)=E_{t_0}.
$$

首末两个等号各自在一个时刻成立。中间等号只比较同一单位下两条曲率响应之和。无需每个分量分别守恒，也没有交换时间导数与无穷极限。实际上每个 $t$ 只需在充分大的尺度上与基准相同。见[原始平方范数证明](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ConservedSignal.lean#L68)。

由第 15.2 节，基准有界条件等价于 $E_{t_0}<\infty$。由第 13.2 节，仪器报告的实数必等于该值，且至少有一套仪器存在。非零判据给出正性。第 12.3 节保证此时两个积分皆有限，从而在每个时刻有

$$
M=E_{\mathrm{prop},t}-B_{\mathrm{bind},t}
=\int_{\Sigma_t}\epsilon_t\,dV_t
-\int_{\Sigma_t}(1-q_t)\epsilon_t\,dV_t .
$$

受守恒律约束的是扣除结合能后的总读数。上述推理并未要求物质固有能量与结合能分别守恒。[度规总定理](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L58)同时给出扩充与实数结论。[有限能量恒等式](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteEnergy.lean#L66)确保减法有意义。

**空间固定如何提供前提。** 在共同固有距离坐标中，固定 $r_t^2=r_{t_0}^2$。正半径给出 $r_t=r_{t_0}$，导数唯一性给出 $q_t=q_{t_0}$。式（17）、（18）的空间曲率和体积均固定，故 $D_t=D_{t_0}$。[静态推论](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L35)到此为止，未使用能量相等或钟速平稳。在固定空间的特殊情形下，式（20）也会直接固定球内质量。尺度推导的额外内容，是用可观测的总曲线辨认同一个量，并把守恒条件放宽到第 15.5 节的稀疏尺度。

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

直接代回自由运动和平行移动方程，得到整圈记录。只要 $E>0$，质量单调性就保证所有充分大半径处都有这样的记录。见[联络不变](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/OrbitReadings.lean#L34)、[轨道构造](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/OrbitReadings.lean#L68)与[无穷远记录存在性](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinLimit.lean#L45)。

对每个 $M>0$，于是有 $\mathcal G(M)\Longleftrightarrow\forall t,\ \mathcal R_t(M)$。右推左用到刚证明的非空性。左推右由同一组实际记录的极限唯一性和第 15.3 节得到。故

$$
(\exists!\,M>0,\ \mathcal G(M))
\ \Longleftrightarrow\ \mathcal B(D_{t_0})\ \land\ D_{t_0}(s_*)\ne0 .
$$

若尾部界失败，记录存在且全部发散。平直真空没有正向完整自由圆轨道。以上两种情形都不能报告正实数。见[整圈陀螺定理](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinLimit.lean#L90)。

**坐标时实现。** 对实时间与连续归一的中心钟，第 12.2 节给出相同的 $N(\xi)$。从任一起点 $t_i$ 可取 $t(\tau)=t_i+\Gamma\tau/N(\xi)$，严格递增。[坐标时定理](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/TimedOrbit.lean#L93)单独验证了该实现。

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

Lean 分别核验了[采样守恒](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L98)、[有限性](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L36)、[稳定性](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L78)、[误差极限](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L155)和[等号例](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L185)。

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

因此 $m(R)=o(R)$。引力紧致度、轨道速度和每圈进动均趋于零。一般不能进一步推出 $m(R)=O(1)$。时间守恒确保已知的有限信息保持有限，初始读数是否有限仍须检验。见[一致尾界](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Tail.lean#L178)、[紧致度衰减](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Compactness.lean#L73)与[逐时推论](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SignalTails.lean#L75)。

### 16.2　换用另一种响应函数

若把 $\Phi$ 换成可测非负函数 $L$，并有 $L(v)\le C\min(v^p,1)$，其中 $p>3/2$，对 $0<\nu<2p$ 仍有

$$
\int_0^\infty s^{3-\nu}D_{j,L}(s)\,\frac{ds}{s}
=\frac12\left(\int_0^\infty L(v)v^{-1-\nu/2}\,dv\right)
\int_\Sigma a_j^{\nu/2}\,dV_h .
$$

这里 $D_{j,L}$ 表示式（18）使用 $L$ 后的结果。换元 $v=s^2a_j$ 即证。对数尺度积分固定 $\nu=3$，普通尺度积分固定 $\nu=2$。二者在无限体积上对应不同的可积性要求。见[尺度积分证明](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Detectors.lean#L103)。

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

**用同一仪器检验。** 由式（26）的被积函数界，$\sup_{s>0}D(s)\le (J_S+J_O)/\kappa<\infty$。然而 $sD(s)\to+\infty$。将此度规与附录 A.1 的有限度规并列，对任意同一台合格陀螺，两者都能在充分大距离完成整圈，前者所有读数趋于无穷，后者趋于 $a/(16G)$。见[无界度规](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/MetricExamples.lean#L99)、[空间完备性](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/CompleteSpace.lean#L39)和[同一陀螺的两次实验](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinExamples.lean#L25)。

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

这里 $A(x_j)$ 表示无量纲半径为 $x_j$ 时的强度。在每个间隙取 $y_j=9R_j$，则 $A(y_j)=0$，$a^2 B(y_j)=O(y_j^{-3})$。因此两个局部强度均没有无穷远极限。见[两个子序列](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpikesLimit.lean#L67)及[逐点极限反例](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpikesLimit.lean#L83)。

### 17.2　为什么积分尾部仍然变小

每层上 $f'$ 至多为常数乘 $R_j^2$，故两项 $a^2A$ 和 $a^2B$ 一致有界。该层固有体积为 $O(a^3R_j^2 h_j)=O(a^3d_j)$。由于 $\sum_j d_j=1$，各层对于两个对数积分的总贡献有限。间隙上的远区积分由 $\int_1^\infty x^{-5/2}\,dx$ 控制。故[全尺度信息有限](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Spikes.lean#L106)。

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

[必要分量](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/KillingEquation.lean#L68)由完整的四维 Killing 方程得到，未假定候选场具有球对称性。[直接排除证明](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/KillingEquation.lean#L98)、[全局空间](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Universe.lean#L30)与[度规分量方程](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedMetric.lean#L74)分别核验几何与场方程。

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

因 $Y$ 不含时间，$T(n,n)=3C_0$，法向与空间之间的交叉分量为零。沿任一单位空间方向，主压力为 $\Lambda-3C_0=C_0(-3+2/N)$。这恰好是第 18 节所需的所有应力分量。[内部物质方程](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Matter.lean#L71)和[应力变分](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Stress.lean#L77)对这一构造分别核验。

### 18.2　与整体标定问题的关系

本例给出一组自洽的约束场和度规。它的作用是检验逻辑相容性。这里没有证明扰动稳定性，也不主张该场就是现实的宇宙物质。

若只关心下一节的总能量唯一性，可以令 $\delta=0$，此时 $N=1$。改取无约束的拉氏量 $\mathcal L=-a^2 C_0 X$，同一映射给出 $\epsilon=3C_0$、$p=-C_0$。[常钟速变体](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedCounterexample.lean#L67)依然有相同的空间曲率和信息曲线。由此可将两个问题分开检验。一个是空间固定是否强迫时间平移对称性，另一个是已有的仪器标准能否选出唯一的宇宙总计。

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

在式（24）的有序通道表达式上，仅当 $V_*<\infty$ 时加上 $\alpha V_*^{1/3}/G$。任取 $\alpha>0$ 都与所有星团仪器及真空零点一致，却给出不同的正有限值 $\alpha(2\pi^2)^{1/3}a/G$。[全曲线相容性](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/CalibrationFreedom.lean#L26)与[非唯一性证明](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/CalibrationFreedom.lean#L78)说明所列条件不能挑出唯一的 $\alpha$。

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

这是无径向能流的光滑各向异性应力解。两种 $J$ 都有限且恒定，式（30）的外部潮汐标定却给出 $-\mu$。它违反弱能量条件，不能由圆轨道上的普通粒子实现。排除此例需要对物质作出限制。见[平直真空](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Boundaries.lean#L45)和[负质量应力解](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Sign.lean#L135)。

### 20.2　平移不变的非紧系统

取时空度规 $-dt^2+dz^2+a^2d\Omega^2$，$z\in\mathbb R$。三个主截面曲率为 $a^{-2},0,0$，故 $A=1/(3a^2)$、$B=\sqrt2/(3a^2)$。爱因斯坦方程给 $\epsilon=C_0$、$p_z=-C_0$、$p_{\perp}=0$，其中 $C_0=1/(8\pi Ga^2)$。以角向恒等映射到单位二球面并取 $\mathcal L=-a^2C_0 X/2$ 可实现此应力。系统空间完备，满足主导能量条件。

因为两个强度都为正常数，式（18）的两条曲线在每个正尺度均为正无穷。[完备圆柱](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/RoundExamples.lean#L69)因此也不允许从几何静止推出信息的空间可积性。

任何由解内在构造并保持平移对称的局部标量都沿 $z$ 为常数。更一般地，设整个空间上的非负测度平移不变。将空间分成 $[n,n+1)\times S^2$，$n\in\mathbb Z$。每块等值，可数可加性使总测度只能为零或无穷。故[这种计量](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Matter.lean#L119)无法对所有静态系统给出非零有限总值。一般的非局部引力能量无需具有这种可加性。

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

局部性使 $U_k$ 开。任意有限前缀都可续接为质量超过 $k$ 的有限支集标准体。由正确性，该延拓属于 $U_k$，所以 $U_k$ 稠密。由贝尔纲定理，所有 $U_k$ 有共同元素。选取越来越晚的达标步骤，便得到趋于正无穷的子序列。见[标准体续接](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalData.lean#L125)、[对角选择](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteObserver.lean#L73)及[命题 6 的证明](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteObserver.lean#L87)。

两种证明均让光滑性、有限信息和无界输出落在同一个解上。这一结论允许程序在物质有界的标准体上表现良好。它排除了给所有更广的输入都报告有限极限的保证。第 15.5 节的采样定理需要整个无穷序列，并不提供这种保证。

---

## 21　第一部分小结与可检验的边界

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

与简单谱的 $D$ 对易迫使矩阵为对角形。再要求与 $P_+$ 对易，由于其所有条目都等于 $1/d$，各对角元必须相等。故每个 $K_a^\dagger K_b$ 都是标量矩阵。选一个非零 $K_a$，则 $K_a^\dagger K_a=\lambda I$ 且 $\lambda>0$，除以 $\sqrt\lambda$ 得幺正矩阵。其余 $K_b$ 都是它的标量倍数，保迹性给出同一幺正共轭。见[式（32）](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L101)、[交织关系](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L124)和[对易子代数证明](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L158)。

### 21.5　形式证明与物理解读的边界

量子证明从算子和希尔伯特基条件或有限复矩阵开始。对有限通道，Lean 从线性、完全正性及保迹性出发，将通道作用于未归一化最大纠缠态的一侧，分解得到的正矩阵并[构造 Kraus 表示](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L63)。[等距扩张证明](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/ExtensionProof.lean#L72)与[矩阵证明](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L751)给出两条可追查的推导。稳定性部分包含有限辅助系统上的迹范数估计和对辅助维数取上确界的步骤。

引力证明的输入为第 12 节的度规函数、局部正则性、物质限制和场方程分量。程序核验标架微分、坐标换元、非负积分、极限、局部测量方程以及反例。物理模型的选择、仪器规则的经验合理性和是否把径向共同极限称为总能量，仍要由物理解释和实验决定。

内核检查给出的是各声明在其显式前提下的逻辑有效性。源码依赖审计可发现指定的禁用依赖。它不能单凭名称或调用图判定两个物理概念是否等价。附录 B、C 给出审查入口与复验记录。

---

## 22　从空间图样转向预测实验

第一部分用一个结构信号的正交投影来定义“称”和“序”。附录 D.8 给出一个困难。紧致空间可以在没有外部交换时拉长一个方向，两个空间曲率读数随之同时增大。D.10 的平直辐射宇宙则使两个读数始终为零，球内的引力质量却在变。仅仅改变曲率的归一化，不能保证保留与运动有关的信息。

### 22.1　分别检验三个问题

**测量。** 给实验者两种等先验制备，要求他根据一个实值读数预测制备标签。先限定只能使用在指定对称变换下不变的观测，再测量剩余的可预测结构。两个最优增益都以同一种平方损失为单位。物理对称性、制备方法和可用的全部观测一起定义这项实验。

**守恒。** 孤立描述系统与外界的关系。守恒证明还需知道不同时刻的观测能否互相模拟。可逆的封闭量子演化以及具有唯一可逆柯西发展的完整引力数据满足相应条件。只记录部分自由度时，需要另行检验。

**重建。** 设 $I$ 收集任意多个守恒标签，$L$ 为当前系统尺度。存在单值关系 $E=F(I,L)$ 的充要条件，是任意两个具有相同输入的事件都有相同的目标读数。这个[因子分解判据](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L93)不指定哪一个能量实验才正确。第 30 节在同一条宇宙历史中检验这个条件。

### 22.2　物理问题的范围

下文取光速为一，保留牛顿常数。静态指在指定随动观察者的正交空间中，每一方向的固有长度均不变。时钟速率仍可随时间和位置变化。文中的“总量”会明确指明所用曲面族、外端极限或覆盖整个切片的求和规则。

例如，同一束光可由多种频率组成。共同改变实验室的坐标不会损失频率信息。只记录光子的总数，则两种不同的频谱可能有完全相同的记录。测量方案必须说明，在后一个时刻还能否区分先前可以区分的制备。

---

## 23　用同一种预测增益定义称和序

标签 $Z=\pm1$ 等可能。两种制备由归一化正泛函 $\omega_\pm$ 描述。量子情形取实线性自伴观测，经典情形可取有界可测实函数。读数 $A$ 是对标签的估计。记 $\mu=(\omega_++\omega_-)/2$，定义

$$
L(A)=\tfrac12(\omega_+(A)-\omega_-(A)),\quad
Q(A)=\mu(A^2),\quad J(A)=2L(A)-Q(A).
\tag{33}
$$

总是猜零时损失为一。测量后的[平均平方损失](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/States.lean#L39)为

$$
1-J(A)=\tfrac12\omega_+((1-A)^2)+\tfrac12\omega_-((1+A)^2)\ge0 .
$$

所以 $J$ 是损失减少量。实验可在独立样本上估计各项。对不对易的读数，可用不同副本估计交叉矩 $B(C,A)=\mu(CA+AC)/2$，也可对 $Q(C+A)$ 作极化。

具体地，$2B(C,A)=Q(C+A)-Q(C)-Q(A)$。因此剩余增益的实验只需分别估计三个二阶矩和一个标签均值。它不要求给不可交换的两个读数在同一次试验中同时赋值。

### 23.1　两项独立的优化

取全部容许读数构成的加法群 $\mathcal A$。选定一组有物理意义的变换，记它们共同保持不变的读数为子群 $V$。对称结构信息是使用这些读数的最佳增益。有序结构信息考察扣除对称预测后还可检出的信号。两项定义为

$$
S_V=\sup_{C\in V}J(C),\quad
O_V=\inf_{C\in V}\sup_{A\in\mathcal A}
\{2[L(A)-B(C,A)]-Q(A)\}.
\tag{34}
$$

外层拟合先选一个对称模板，内层检验剩余信号。这个[残差实验](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L70)不需要事先知道总量。“序”在这里指对称模板无法预测的结构，可能来自有方向的排列或相位相干。它与热力学熵的大小没有一般的单调关系。

---

### 23.2　分解定理与不同尺度的约束

**定理 7（最佳预测增益的分解）**　设 $I=\sup_{A\in\mathcal A}J(A)$。对每个加法子群 $V$，有 $S_V+O_V=I$，两项都非负，且 $0\le I\le1$。可以改变测试的对称性，无须改变制备。

**证明。** 零读数给出下界，平方损失给出上界。由交叉矩的定义直接展开，

$$
2[L(A)-B(C,A)]-Q(A)+J(C)=J(C+A).
$$

固定 $C$ 后，平移使全体读数一一对应。故内层最优值加上 $J(C)$ 等于 $I$。再对模板取下确界即得[分解等式](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L113)。允许剩余预测者选零保证第二项非负。这里没有先定义某一项为总量减去另一项，也没有用到最优值的存在。[取值范围](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L115)因而适用于有零方向的二次型。

### 23.3　提高分辨率有何代价

若分辨率提高后允许的读数从 $V$ 扩大到 $W$，把式（34）的内层搜索限制在 $W$，所得增益记作 $\Delta(V,W)$。同一平移证明给出

$$
S_W=S_V+\Delta(V,W),\quad
O_V=O_W+\Delta(V,W),\quad \Delta(V,W)\ge0 .
\tag{35}
$$

因此对 $U\subseteq V\subseteq W$ 有 $\Delta(U,W)=\Delta(U,V)+\Delta(V,W)$。这是可用实验逐级细化时的[跨尺度约束](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L127)。任何有限条嵌套链上的增量和都不超过一。链上的上界不约束远处空间究竟有多少体积，也不能把两个任意波长的仪器视为嵌套。第 27 节另行处理空间积分。

把非负增量沿 $V_0\subseteq\cdots\subseteq V_n$ 累加可得

$$
\sum_{j=1}^n\Delta(V_{j-1},V_j)
=S_{V_n}-S_{V_0}=O_{V_0}-O_{V_n}.
$$

这个关系允许逐级校验观测。若各项都在增加，首先要查明制备、总观测类或损失的单位是否已经改变。

---

### 23.4　何时等于正交投影

在实线性读数空间上，双线性型 $B$ 的平方范数为 $Q$。对所有实数 $t$ 有 $1-2tL(A)+t^2Q(A)\ge0$。读数二阶矩为零时，一次项必须为零。否则取二次式的最小值，得到 $|L(A)|^2\le Q(A)$。因此可商去零方向，在完备化中连续延拓标签泛函。以 $j$ 表示读数在实希尔伯特空间中的像。

由里斯表示，存在唯一向量 $d$ 使 $L(A)=\langle d,jA\rangle$。令 $K=\overline{jV}$ 为闭线性子空间。配方得到

$$
J(A)=\|d\|^2-\|d-jA\|^2,\quad
(S_V,O_V)=(\|P_Kd\|^2,\|P_{K^\perp}d\|^2).
\tag{36}
$$

全空间稠密性给出 $I=\|d\|^2$。在对称类上，正交分解把第一项的最优值化为逼近投影的距离问题。再用定理 7 得到第二项。Lean 的[表示定理](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Projection.lean#L82)从给定的稠密实现和连续线性泛函出发。构造商空间所用的有界性论证见上段。一般优化定理不需要这些额外数据。

具体地，当 $jC\in K$ 时有

$$
\|d-jC\|^2=\|P_{K^\perp}d\|^2+\|P_Kd-jC\|^2 .
$$

因 $jV$ 在 $K$ 中稠密，第二项可以任意小。即使仪器不能直接实现投影，也能以一列允许的读数逼近同一上确界。

### 23.5　“称”的含义取决于实验

若群作用保持平均制备且群平均投影到不变读数的闭包，式（36）的投影就是第一部分的群平均。平均制备不变这一条件若失效，无权直接使用等权平均。此时应以实际观测的二阶矩度量距离。

完全相同的两种制备使所有预测增益为零，即使它们内部结构复杂。径向分布不同的图样则可能只用一个转动不变量就能区分。这里计量的是指定任务中可辨认的对称或定向结构，零读数不判定系统没有物质。

---

## 24　什么样的演化保持预测增益

**定理 8（处理不等式和称序守恒）**　设早、晚两次实验分别记作 $P,Q$，用 $q$ 表示二阶矩以免混淆。若每个晚期读数 $b$ 都有早期模拟 $f(b)$，满足

$$
L_P(f(b))=L_Q(b),\qquad q_P(f(b))\le q_Q(b).
$$

则 $I_Q\le I_P$。若反向也存在这种模拟，则对两个任意的对称读数类 $V,W$ 都有

$$
S_V(P)+O_V(P)=S_W(Q)+O_W(Q).
$$

**证明。** 直接代入式（33）可知模拟所得的增益至少等于原增益。取上确界，得到[处理不等式](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L136)。对反向模拟重复计算，再用定理 7 即得[守恒](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L145)。两次模拟不必互为逆函数。证明也没有预设结构向量的范数不变。

### 24.1　只有一个方向可模拟时

对每个候选读数有[精确损失分解](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L152)

$$
I_P-J_Q(b)=[I_P-J_P(f(b))]+[q_Q(b)-q_P(f(b))].
$$

右端两项分别是模拟读数偏离早期最优值的损失和模拟可消去的额外二阶矩，均非负。守恒当且仅当对每个 $\epsilon>0$ 都能找到同一个读数，使两项同时小于 $\epsilon$。必要性由逼近晚期上确界得到。反过来，两项之和可任意小，故晚期上确界至少等于早期上确界。这个[等号判据](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Optimum.lean#L45)也适用于最优测量只在极限中出现的情形。

把结果交给仪器后只留下一个不随制备改变的常数，标签信号就全部消失。孤立系统内部的一次粗粒化也可以有这样的效果。

例如，若保留同样的最优值而完全改变对称类，称的变化并不受零变化的限制。定理 7 只要求

$$
S_W(Q)-S_V(P)=-[O_W(Q)-O_V(P)].
$$

第 26 节给出两个分量精确互换的实验。

---

### 24.2　量子观测与引力柯西数据

**量子系统。** 设晚期观测向早期的拉回 $\alpha$ 是保持单位元的星代数同构，两种态按 $\omega_{\pm,t}=\omega_{\pm,0}\circ\alpha$ 演化。自伴读数的平方满足 $\alpha(A^2)=\alpha(A)^2$，故标签均值和二阶矩都由拉回得到。用逆同构反向模拟即得[守恒](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/States.lean#L86)。特别地 $\alpha(A)=U^\dagger A U$ 对任一幺正算符成立。这里每两个时刻可用不同的算符，无须一个只依赖时间差的群。证明不限制希尔伯特空间维数，作用对象为有界观测构成的代数。

**经典引力。** 取经规范等价识别的物理解空间 $\mathcal H$，制备是其上的两种概率测度。完整数据包含空间度规、外曲率、物质数据和描述中实际保留的引力自由度。对两个时刻，若到数据空间的求值映射 $e_t:\mathcal H\to X_t$ 都是可测等价，则任一有界可测读数沿 $e_t$ 拉回。推前积分公式同时适用于该读数及其平方。因此两时刻的称序和都等于解空间上的同一个最优值。

用任一制备测度 $\nu$ 和有界可测读数 $A$ 表示，所用等式为

$$
\int_{X_t} A^k\,d(e_t)_*\nu
 =\int_{\mathcal H}(A\circ e_t)^k\,d\nu,\qquad k=1,2.
$$

用逆映射合成又可把任一解空间上的读数写成当前读数。两个方向各自给出定理 8 中的一条不等式。

这一[历史空间定理](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Histories.lean#L22)对紧致和非紧致切片采用相同证明。概率归一化发生在制备空间，无须把空间体积归一化。物理解释需要相应的良定初值问题及可测结构。广义相对论的最大整体双曲发展理论为这种比较提供了背景 [27]。本文没有在 Lean 中证明爱因斯坦方程的整体适定性。

**联合实验。** 若经典记录按双射搬运，各记录对应的量子读数再按不同幺正算符变换，可在算符值函数代数上直接应用[同一证明](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Joint.lean#L33)。两种制备都可含关联。这一例子没有规定一般量子引力的动力学。

---

### 24.3　用两个事件检验观测是否完整

若把解本身当作始终可以读出的完整记录，则更换解空间的等价坐标当然保持预测能力。这个结论只有在指定时刻可取得相应记录时，才成为物理演化定律。某些时空没有全局柯西面。在有视界的时空中，只保留外部可见数据也会改变观测任务。

设早期可能的完整数据为 $x,y$。分别用它们的点分布作为两种制备。若 $x=y$，标签不可预测。若 $x\ne y$，在两点可分离的读数类上可令 $A(x)=1,A(y)=-1$，达到零损失。所以

$$
I(\delta_x,\delta_y)=\begin{cases}
0 & x=y,\\
1 & x\ne y.
\end{cases}
$$

对于任意记录映射 $r$，上述总量对所有点对都保持，当且仅当 $r$ 是单射。若两点合并，取这两点就能观察到单位损失。若映射为单射，点对是否相同不会改变。[Lean 证明](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Histories.lean#L79)对任意集合上的实函数成立。在一般概率空间中，仅有集合意义的单射不保证逆映射可测。

量化“所有制备”至关重要。一台记录器可以合并第三、第四个事件，同时完整保留前两个事件。检测前一对事件的实验暴露损失，检测后一对的实验则完全看不到损失。某一个实验通过守恒检验，无从保证记录器没有遗漏其他自由度。

### 24.4　为何要给出参照

若一个仅依赖单点的量在所有双射下不变，交换任意两点便知它为[常数](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Histories.lean#L94)。这个命题量化的是全部双射。给定引力理论的可实现演化可能小得多，因而仍可有非平凡的其他守恒量。

两个制备可以是同一实验中受控的不同初态，也可以是实际态和一个由理论选定的参照。不同选择往往给出不同的数值。对无限空间假定存在均匀概率分布，或对无限维系统假定存在归一化的单位密度算符，都可能使实验失去定义。

---

## 25　以完全混合态为参照

有限维有一个由全部幺正变换共同固定的参照。令 $\tau=1/d$，把密度矩阵 $\rho$ 和完全混合态 $\tau\mathbf 1$ 作为两种制备。这时把总增益写作 $I_{\mathrm{tr}}(\rho)$。操作上只需改变第一种制备。在未知通道两端分别使用同一个标准参照，才能检验通道本身。

若 $\rho$ 的本征值为 $p_i$，则

$$
I_{\mathrm{tr}}(\rho)=\sum_i f_\tau(p_i),\qquad
f_\tau(x)=\frac{(x-\tau)^2}{2(x+\tau)} .
\tag{37}
$$

在本征基中令 $B_*$ 的对角元为 $(p_i-\tau)/(p_i+\tau)$，其余元为零。对任意自伴矩阵 $A$，交叉矩满足 $B(B_*,A)=L(A)$。于是

$$
J(B_*)-J(A)=Q(A-B_*)\ge0 .
$$

这里的优化覆盖全部自伴矩阵。故允许非对角读数不会给出更大增益。把最优读数代回再旋转回原基，即得[谱公式](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Spectrum.lean#L105)。任意加法子群给出的两项[相加](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/ThreeStates.lean#L49)都等于式（37）。

把交叉矩写成矩阵元，可直接看出非对角元为什么不起作用，

$$
B(B_*,A)
=\tfrac12\sum_i(p_i+\tau)\frac{p_i-\tau}{p_i+\tau}A_{ii}
=\tfrac12\sum_i(p_i-\tau)A_{ii}.
$$

此处迹参照的满秩性保证即使某个制备概率为零也无需另选逆。

### 25.1　与估计理论的关系

对于可交换的两个制备，把上式中的均匀权重换成第二个分布的概率，并把双方均为零的项略去，就得到三角判别量的一半。平方损失、二元实验及最优可观测量有成熟的理论 [24–26]。本文使用这些工具研究对称观测类之间的增益分配和守恒条件。两个制备均随过程搬运的处理不等式，不能直接用于固定参照的实验，除非该过程也保持参照。

---

### 25.2　三次输入的精确判据

**定理 9（三态预测判据）**　设输入和输出具有相同的有限维数，通道 $\mathcal E$ 完全正且保迹。式（5）的三个输入分别保持式（37），当且仅当通道是幺正共轭，也当且仅当所有输入都保持式（37）。

**证明。** 完全混合态的增益为零。式（37）各项非负，分母严格为正。输出增益为零迫使全部本征值等于 $\tau$。故通道保持完全混合态，线性又给出 $\mathcal E(\mathbf 1)=\mathbf 1$。

对另一个输入，记降序输入谱为 $p$，降序输出谱为 $z$。在两组本征基之间，克劳斯矩阵元的模方对通道指标求和给出双随机矩阵。故 $p\succ z$。直接相减可得

$$
f_\tau(x)-f_\tau(y)-f_\tau'(y)(x-y)
=\frac{2\tau^2(x-y)^2}{(x+\tau)(y+\tau)^2}.
\tag{38}
$$

由于 $f_\tau'(y)=1/2-2\tau^2/(y+\tau)^2$ 随 $y$ 递增，分部求和给出 $\sum_i f_\tau'(z_i)(p_i-z_i)\ge0$。若两端的增益相同，式（38）右边逐项为零，因而[两谱相等](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Rigidity.lean#L36)。

为写明非负性的来源，置 $h_j=\sum_{i=1}^j(p_i-z_i)$。主序给出 $h_d=0$ 且其余部分和非负。于是

$$
\sum_i f_\tau'(z_i)(p_i-z_i)
=\sum_{j=1}^{d-1}h_j\left[f_\tau'(z_j)-f_\tau'(z_{j+1})\right].
$$

右边每一项均非负。即使输出有重根，式（38）的正系数仍迫使各本征值逐项相等。

三个输入遂都保持纯度。第 5 节的[纯度判据](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L262)给出同一个幺正共轭。反过来，幺正共轭保持所有谱，结论由式（37）得到。[完整证明](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/ThreeStates.lean#L28)使用严格等式。第 7 至 9 节的误差界针对另一统计量，不能直接移用。

---

### 25.3　两个能级之间的缺失信息

在固定大小的二能级系统中，分别制备两个基矢所对应的态 $\rho_0,\rho_1$。它们有相同的谱。因此对任意选定的对称子群，甚至对分别选定的两组观测，

$$
I_{\mathrm{tr}}(\rho_0)=I_{\mathrm{tr}}(\rho_1)=1/3 .
$$

取独立给定的能量观测 $H=\operatorname{diag}(e_0,e_1)$，其中 $e_0\ne e_1$。两个平均能量分别为 $e_0,e_1$。假设存在一个只读总增益和系统大小的单值函数，就必须对同一输入给出两个值，矛盾。

这个[障碍](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Levels.lean#L53)适用于在所有幺正共轭下不变的任意态标签，包括任意多个这类标签构成的数组。该交换矩阵在此仅用来证明两个输入属于同一轨道。实验没有主张它由 $H$ 产生，也没有证明某个既定孤立系统的能量随时间改变。能量算符与态的相对取向，是单独的态谱无法记录的物理资料。

### 25.4　一个不可交换的复矩阵算例

取两个密度矩阵

$$
P=\tfrac14\begin{pmatrix}3&1\\1&1\end{pmatrix},\qquad
Q_0=\tfrac15\begin{pmatrix}2&i\\-i&3\end{pmatrix}.
$$

令 $\mu=(P+Q_0)/2,\ \Delta=(P-Q_0)/2$。解 $\mu A+A\mu=2\Delta$ 得

$$
A=\tfrac1{350}\begin{pmatrix}97&95-64i\\95+64i&-157\end{pmatrix}.
$$

用同一[平方差恒等式](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Optimum.lean#L11)得到最优增益 $81/350$。附录 C 的符号程序另行核对了这个具体矩阵、最优值和一次同时旋转。

检验最优性只需再取迹。用正规方程和迹的循环性得

$$
\operatorname{Tr}(\mu A^2)=\operatorname{Tr}(\Delta A)=J(A).
$$

于是这个例子的读数可直接从制备的矩阵元得到，无需对两个不相容的态同时选取本征基。

---

## 26　把称和序分别读出来

下面给出一个可重复的四结果实验。用等概率标签 $z=\pm1$ 制备样本。检测器先等概率选择通路 $i=1,2$，再给出符号 $y=\pm1$。设两条通路的对比度为 $u_1=u,u_2=v$，绝对值不超过一。条件概率为

$$
p_z(i,y)=\tfrac14(1+zyu_i).
$$

对称操作只交换第二路的正负结果。因而不变的预测器在第二路必须给出相同读数。第一路的两个结果仍可分别读出。

![图 6　四结果实验。实线连接保留的两个独立读数，虚线把第二路的两个结果归入同一类。](figures/analyzer.svg)

*图 6　四结果实验。实线连接保留的两个独立读数，虚线把第二路的两个结果归入同一类。*

对四个结果依次赋值 $a,b,c,d$。配方得

$$
J=\frac{u^2+v^2}{2}
-\frac{(a-u)^2+(b+u)^2+(c-v)^2+(d+v)^2}{4}.
$$

不受限制时四个平方项可以同时为零。要求 $c=d$ 时，最优共同值为零。由定理 7 得

$$
S=\frac{u^2}{2},\qquad O=\frac{v^2}{2},\qquad I=\frac{u^2+v^2}{2}.
\tag{39}
$$

这组[读数](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Analyzer.lean#L72)给出可检验的转换。保持判读规则，同时将两种制备的通路[交换](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Analyzer.lean#L104)，称与序恰好互换，总量不变。

例如 $u=4/5,\ v=3/5$ 时，第一组读数为 $(S,O)=(8/25,9/50)$。两路交换后读数为 $(9/50,8/25)$，两次总量均为 $1/2$。若把两条通路上的符号都抹去，两种制备的结果分布就都成为均匀的通路分布，此时总量降至零。

---

### 26.1　从仪器输入到无量纲信息

给定两个独立测得的非负、无量纲输入 $x,y$，把探测器设置为

$$
u=\sqrt{\frac{x}{1+x+y}},\qquad
v=\sqrt{\frac{y}{1+x+y}} .
$$

记这组实验为 $\mathcal P(x,y)$，其最优总增益记为 $i(x,y)$。两种制备的概率均有效。由式（39），

$$
i(x,y)=\frac{x+y}{2(1+x+y)}<\tfrac12,\qquad
\mathcal D(i)=\frac{2i}{1-2i},\qquad \mathcal D(i(x,y))=x+y .
\tag{40}
$$

因而[只读总量](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Calibration.lean#L66)能恢复和。若分开读取两项，式（39）还给出 $x=2S/(1-2i)$ 和 $y=2O/(1-2i)$。若只关心第一个输入，可以关闭第二路的对比度。在此情况下，任一与原实验能双向模拟的记录均可[恢复](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Calibration.lean#L77)原输入。

### 26.2　重测与保存是两种实验

**重测。** 每个时刻从几何得到当前的 $x_t,y_t$，然后按上式产生样本。此时须由具体的运动规律检验两次实验能否互相模拟。刻度函数单调不意味着读数守恒。若只比较总量，等式恰与两个原始输入之和保持不变等价。

**保存。** 初次测量后，把实验记录随物质标志运送，另测物质后来发生的形变。只要保存过程允许双向模拟，式（40）就能恢复参考时刻的量。它本身无法报告尚未测量的形变。

这一区别决定怎样使用信息守恒。选取另一条单调标度可以保留同样的辨识能力。为赋予反解以能量单位，还需独立的动力学或实验标定。

反解还涉及误差放大。对两个小于半的读数 $i,j$，直接相减得

$$
|\mathcal D(i)-\mathcal D(j)|=\frac{2|i-j|}{(1-2i)(1-2j)} .
$$

因此接近饱和时，微小的读数差可能对应很大的输入差。在把有限精度结果用于空间外端时，必须跟踪输入端的误差。

---

## 27　从局部称序守恒到含引力能量

**定理 10（星团的预测实验）**　在第 12 节的每一份爱因斯坦星团数据上，以固有径向距离 $\xi$ 标识球，面积半径为 $r_t(\xi)$。取同一探测长度 $s>0$。把式（18）的两个通道分别乘以 $4\pi r_t^2/s^2$，作为式（40）的两个输入。记所得总增益为 $I_{t,\xi,s}$。若对每个球和每个探测长度，这个总增益均与基准相等，则第 13 节独立标定的能量也与基准相等。

**证明。** 在每个球上先反解，再积分。式（40）给出

$$
D_t(s)=\int_0^\infty\frac{\mathcal D(I_{t,\xi,s})}{s}\,d\xi,\qquad
E_t=\frac{3}{2\sqrt2\,\pi^2G}\lim_{s\to\infty}sD_t(s).
\tag{41}
$$

第一式是[非负积分恒等式](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionEnergy.lean#L55)，因为 $4\pi r_t^2d\xi$ 正是壳层体积。第二式是定理 4。标定先由局部轨道、自旋和法向场方程得到，读数含有结合修正。逐点称序守恒给出所有 $D_t(s)$ 相同，故极限相同。这个[推理](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionEnergy.lean#L110)在扩充非负实数上成立。

为看清引力项的符号，将 $q=dr/d\xi$ 和壳层能量密度 $\epsilon$ 代回式（20）。在有限情形，逐壳积分给出

$$
E_t=\int q\,\epsilon\,dV_h
=\int\epsilon\,dV_h-\int(1-q)\epsilon\,dV_h .
$$

末项为结合修正。由 $q^2>2/3$ 及 $q>0$，左端有限时两项都有限。若能量无界，则保留非负积分的加法形式，避免无穷大相减。

### 27.1　静态何时足够

在共同的径向标记下，若所有方向的长度固定，则 $r_t^2=r_0^2$。离开中心半径为正，相邻球上的半径函数及其一、二阶导数均相同。因此两个空间截面曲率相同，实验可用恒等映射双向模拟。先由定理 8 得称序守恒，再用式（41）。这条[完整证明](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionEnergy.lean#L124)没有规定钟速必须相同。第 12 节的正则中心、零径压和物质条件仍不可省略。

---

### 27.2　有限、严格为正与唯一的区别

对第 27 节的实验，定理 10 先给出一个共同极限。要有唯一的有限实数报告，充要条件是 $sD_0(s)$ 在充分大的尺度上有共同有限上界。给定这一条件后，报告严格为正当且仅当任选一个固定尺度 $s_*>0$ 有 $D_0(s_*)\ne0$。这些都是对原始数据可独立检验的判据，见第 15 节。

**有限且有结合修正。** 对尺度为 $a>0$ 的普卢默型剖面，仪器在所有时刻给出唯一报告 $a/(16G)$，且结合项严格为正。第 13 节的标定与预测实验在同一份[度规数据](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionExamples.lean#L29)上满足

$$
E_{\mathrm{prop}}-B_{\mathrm{bind}}=a/(16G).
$$

**有界读数仍可发散。** 第 17 节的正密度非紧星团满足 $0\le I_{t,\xi,s}<1/2$。甚至存在一个有限常数，约束全部时刻和尺度上的 $D_t(s)$。但质量随半径无界增长，故 $sD_t(s)$ 的极限无穷大。这是对新定义的[直接反例](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionExamples.lean#L40)。把局部量压到有限区间并没有改变体积权重。

具体地，在式（28）的记号下，

$$
\frac{Gm(r)}{r}=\frac{\lambda Z}{L}\longrightarrow0,\qquad
\frac{Gm(r)}{a}=\frac{\lambda xZ}{L}\longrightarrow\infty .
$$

相对半径的质量下降和累计质量增加能够同时发生。第一项小，并不提供对第二项的一致上界。

**零点与闭合延拓。** 当两个输入为零时，预测增益为[零](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionExamples.lean#L53)，与平直空区的标定相容。对第 18 节的闭合几何，即使通过式（40）恢复了全部原始局部响应，第 19 节的两个不同正值延拓仍[同时可行](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionExamples.lean#L59)。没有外端的空间需要说明采用哪一种全切片规则。

因此，定义实验、证明它的读数守恒、证明其能量标定存在唯一有限正值，各自具有不同的检验条件。

---

## 28　所有方向的长度与任意形状的曲面

取一组随动标记识别不同时刻的空间点和切向量。在每个点，用长度标准 $\ell>0$ 和空间度规 $h$ 设置方向实验

$$
\mathcal P_h(v,w)=\mathcal P\big(h(v,v)/\ell^2,h(w,w)/\ell^2\big).
$$

记其总增益为 $I_h(v,w)$。用重复的同一方向先恢复长度平方，再作极化，

$$
q(v)=\frac{\ell^2}{2}\mathcal D(I_h(v,v)),\qquad
h(v,w)=\frac{q(v+w)-q(v)-q(w)}2 .
\tag{42}
$$

第一式由式（40）直接得到。第二式只用度规的对称双线性。于是对任意两个正定度规 $h,k$ 有[充要条件](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Directions.lean#L61)

$$
(\forall v,w,\ I_h(v,w)=I_k(v,w))\quad\Longleftrightarrow\quad h=k.
$$

这精确对应于每一方向都不扩张也不缩小。仅保持体积不够。例如三条正交边按 $2,1/2,1$ 的比率变形，体积不变，第一条边的长度平方变为原来的四倍。

在三维只需取一组基 $e_1,e_2,e_3$ 以及三个两两之和。前者给出度规矩阵的三个对角元。后者各自减去对应的两个对角元再除以二，依次给出三个非对角元。这六个设置允许在每个点用同一规则检验各向异性的变化。

### 28.1　全体读数的物理含义

在上述约定下，每个只依赖完整空间度规和固定标记的单值[泛函](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Directions.lean#L77)都随这族总增益保持不变。此处使用了一整族读数，每个点都允许改变方向。把它们加成一个空间积分，可能失去极化所需的资料。

对重测实验，这族守恒和空间静止等价。它可以传递有关静态的已知事实，不能再充当独立证明空间静止的动力学原理。对存储实验，则先恢复参考度规，再借助独立测得的线性形变 $B$ 得到[变形后的读数](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Directions.lean#L85) $h(Bv,Bw)$。

---

### 28.2　固定曲面族的霍金质量

令一族随动的光滑闭曲面具有正则的正交邻域。在每个邻域中取曲面为 $z=0$，度规写为

$$
ds^2=-N^2dt^2+B^2dz^2+q_{AB}dy^A dy^B,\qquad N,B>0 .
$$

相对于固定的参考面积测度 $d\mu$，记面积密度为 $J$。在坐标面积下它为 $\sqrt{\det q}$。用式（42）得到切平面的格拉姆行列式及法向宽度。取未来零法向量为单位时间法向量加减单位空间法向量，两者内积为负二。定义

$$
T=\frac{\partial_tJ}{NJ},\qquad H=\frac{\partial_zJ}{BJ},\qquad
\theta_\pm=T\pm H .
$$

记 $dA=Jd\mu,\ A=\int dA,\ R=\sqrt{A/(4\pi)}$。采用霍金质量的球面拓扑归一化 [28]，

$$
C=\int \theta_+\theta_-\,dA=\int(T^2-H^2)\,dA,\qquad
m_H=\frac{R}{2G}\left(1+\frac{C}{16\pi}\right).
\tag{43}
$$

若邻域各点的方向实验总量都保持不变，则 $J,B$ 不变，故 $T=0$，$H$ 不变。即使钟速依赖时间和位置，仍有[逐面守恒](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Surface.lean#L114)。于是对整族质量采用同一固定汇总函数，所得读数也[保持不变](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SurfaceScale.lean#L35)。

不要求静止时，写 $R_t,C_t$ 为两个几何量，在 $R_u>0$ 时直接[相减](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Surface.lean#L85)，

$$
m_H(t)-\frac{R_t}{R_u}m_H(u)=
\frac{R_t}{32\pi G}(C_t-C_u).
$$

因此面积半径比只控制其中一部分。另一部分测量两种光膨胀率之积的面积积分如何变化。

此处需有适合的曲面、标记和可积的面积及曲率密度。Lean 处理这些数据给出的行列式、导数、实积分和等式。任意时空中正交邻域的存在及任意曲面族极限的存在都没有被假定为普遍定理。

---

### 28.3　形状不受球对称限制的整体伸缩

**定理 11（曲面质量的尺度关系）**　设固有时间下空间度规作整体伸缩 $h_t=a_t^2h_0$。下标零表示参考形状，$a_t>0$，$v_t=da_t/dt$。对任一满足上一节条件的曲面，记参考面积半径为 $R_0$，时刻 $t$ 的霍金质量为 $M_t$。则

$$
M_t-\frac{a_t}{a_u}M_u
=\frac{a_t R_0^3}{2G}(v_t^2-v_u^2).
\tag{44}
$$

**证明。** 可先从被运送的方向实验恢复参考形状，再以独立测得的伸缩倍率确定当前度规。由行列式及法向宽度，$J_t=a_t^2J_0$，$B_t=a_tB_0$。于是 $T_t=2v_t/a_t,\ H_t=H_0/a_t$。代入式（43），可得

$$
M_t=\frac{a_tR_0}{2G}\left(
1-\frac{1}{16\pi}\int H_0^2\,dA_0+R_0^2v_t^2\right).
$$

比较两时刻，形状积分抵消，得到[式（44）](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SurfaceMotion.lean#L60)。此处没有对形状积分作小量展开。

例如，由 $A_0=4\pi R_0^2$ 可把两部分分别写成

$$
\int T_t^2\,dA_t=16\pi R_0^2 v_t^2,\qquad
\int H_t^2\,dA_t=\int H_0^2\,dA_0.
$$

第一项保留速度平方，第二项中平均曲率平方的伸缩与面积的伸缩精确抵消。

### 28.4　外端极限

若沿同一曲面族 $R_0\to\infty$ 且 $M_u$ 有有限极限，则 $M_t$ 有有限极限的[充要条件](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SurfaceScale.lean#L118)为 $v_t^2=v_u^2$。此时两个极限按尺度之比变化。否则右边随半径的三次方无界增长。这个条件检验第二个极限能否存在，不能保证第一个极限存在。对有限曲面，速度项无须消失。

---

### 28.5　非均匀伸缩下的球面读数

用无量纲随动标记 $x$，把参考面积半径和径向宽度记作 $R_0(x),X_0(x)$。记录两组实验，输入分别为 $(R_0,X_0)/\ell$ 和 $(R_0,2X_0)/\ell$。设两组记录均可与原实验双向模拟。将保存的两个总量用式（40）反解为 $d_1,d_2$，则

$$
R_0=\ell(2d_1-d_2),\qquad X_0=\ell(d_2-d_1).
$$

在邻域中恢复函数即可恢复其导数。只用第一种设置，长度对 $(1,2)$ 和 $(2,1)$ 无法[区分](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Rods.lean#L70)。

给定测得的切向和径向伸缩 $\lambda,\beta>0$ 及钟速 $N>0$。令 $R=\lambda R_0,\ X=\beta X_0$，并取 $U=R_0\partial_t\lambda/N,\ Q=\partial_x(\lambda R_0)/X$。由球面对称下的式（43），$m=R(1+U^2-Q^2)/(2G)$。在同一标记处相减，

$$
m_t-\frac{\lambda_t}{\lambda_u}m_u
=\frac{R_t}{2G}\left(U_t^2-U_u^2+Q_u^2-Q_t^2\right).
\tag{45}
$$

这条[重建式](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Deformation.lean#L94)区分了速度和径向梯度。若外端 $m_u\to M$、$\lambda_t/\lambda_u\to b$ 均有限，则 $m_t\to E$ 当且仅当右边趋于 $E-bM$。这个[判据](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Deformation.lean#L115)也允许两项修正相互抵消。

为明确形变测量的负担，代入两个读数后有

$$
Q=\frac{(\partial_x\lambda)(2d_1-d_2)
+\lambda(2\partial_xd_1-\partial_xd_2)}{\beta(d_2-d_1)} .
$$

这要求标记和刻度在邻域内一致，且参考径向宽度非零。仅有单个球上的两个数，无从得到这里的空间导数。

当两种伸缩恒等于一时，速度项为零，梯度固定。逐球读数及其任意固定的[整体函数](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Deformation.lean#L140)遂保持不变。

---

## 29　无外端的闭合系统

取正的二阶光滑尺度因子 $a(t)$，用随动固有时间定义 $v=\dot a$。考虑整个三维球面上的时空

$$
ds^2=-dt^2+a^2(t)(d\chi^2+\sin^2\chi\,d\Omega^2),\qquad 0\le\chi\le\pi .
$$

随动球的面积半径为 $R=a\sin\chi$，法向速度为 $v\sin\chi$，单位径向导数为 $\cos\chi$。式（45）所用的球质量和爱因斯坦方程的法向分量给出

$$
m(t,\chi)=M(t)\sin^3\chi=\frac{4\pi}{3}R^3\rho,\qquad
M(t)=\frac{a(1+v^2)}{2G}.
\tag{46}
$$

这里 $M$ 是赤道质量，也是这族球的[最大质量](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ProperRound.lean#L59)。它含有空间曲率和运动两项。球的有效体积 $4\pi R^3/3$ 与弯曲空间内半球的固有体积不同，必须说明全空间如何计量。

### 29.1　给两个半球同样的权重

从两极各自向赤道累加质量变化，得到全切片的无向总变差

$$
E_{\mathrm{var}}=\int_0^\pi|\partial_\chi m|\,d\chi=2M .
$$

因 $\partial_\chi m=3M\sin^2\chi\cos\chi$，前半段上升，后半段下降。分段积分得到[上式](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedVariation.lean#L64)。有向变化从零又回到零，故其积分为[零](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedVariation.lean#L81)。

若要求各单调半球按峰值减极点值计量，且两半球可加，则整个读数[唯一](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedVariation.lean#L73)为两倍峰值。这个唯一性取决于给定的两个计量规则。闭合几何本身没有规定必须采用它们。

在这个均匀模型中还可直接比较物质固有能量 $E_{\mathrm{mat}}=2\pi^2a^3\rho$。式（46）给出

$$
\frac{2}{3\pi}E_{\mathrm{mat}}=M,\qquad
\frac{4}{3\pi}E_{\mathrm{mat}}=E_{\mathrm{var}}.
$$

这说明为什么即使所有局部观测者都同意物质密度，仍需说明空间整体读数采用的体积与方向约定。

---

### 29.2　无碰撞粒子怎样提供尺度信息

考虑均匀各向同性的无碰撞物质 [29]。用有限组动量大小及权重表示其能谱，方向已作各向同性平均。对单个自由粒子，令 $\varepsilon>0$ 为随动标架中的能量，$\boldsymbol p$ 为空间动量，$m_*$ 为静质量。在连通开时间区间内，质量壳关系和测地线时间分量为

$$
\varepsilon^2=m_*^2+|\boldsymbol p|^2,\qquad
\varepsilon\dot\varepsilon+\frac{v}{a}|\boldsymbol p|^2=0 .
$$

第二式的系数由度规的[联络](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Redshift.lean#L29)给出。用乘积求导，两项正好抵消，得到

$$
\frac{d}{dt}\left[a^2(\varepsilon^2-m_*^2)\right]=0,\qquad
\varepsilon(t)=\sqrt{m_*^2+k^2/a_t^2},\quad k=a_r|\boldsymbol p_r|.
\tag{47}
$$

参考时刻记为 $r$。这里的[红移](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Redshift.lean#L59)允许每个粒子的能量发生变化。只使用了自由运动的局部方程和能量为正的质量壳分支。

具体的零导数为

$$
2av(\varepsilon^2-m_*^2)+2a^2\varepsilon\dot\varepsilon
=2av|\boldsymbol p|^2-2av|\boldsymbol p|^2 .
$$

在参考时刻计算常量即可选定式（47）的非负根。动量为零的有质量粒子也包含在推导中，全程没有除以动量。

### 29.3　记录物质的占据数

将粒子按静质量和参考动量分组。令 $N_i(t)$ 为第 $i$ 组的非负总权重。用 $\mathcal P(N_i(t),0)$ 测其总增益 $I_{i,t}$。若两时刻的粒子能逐个配对，且每个粒子的统计权重不变，有限和换序给出相同的输入，故实验[等价](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/KineticGas.lean#L54)，定理 8 适用。

这项实验记录粒子数或统计权重。粒子的可追踪性是物质模型提供的条件。它既没有规定群体的能量，也不适用于任意有产生、湮灭或组间散射的源。

---

### 29.4　以早期实验预测晚期的引力质量

**定理 12（无碰撞谱的伸缩界）**　在第 29.2、29.3 节的条件下，设两时刻均满足法向爱因斯坦方程，源密度为 $\rho_t=\sum_i N_i(t)\varepsilon_i(t)/(2\pi^2a_t^3)$。若 $a_t\ge a_r$，则

$$
M_t=\frac{2}{3\pi}\sum_i\mathcal D(I_{i,r})
 \sqrt{m_i^2+\frac{k_i^2}{a_t^2}},\qquad
\frac{a_r}{a_t}M_r\le M_t\le M_r .
\tag{48}
$$

**证明。** 由称序守恒和式（40），晚期权重由早期总增益反解。式（47）给出各组能量。代入式（46），球的有效体积除以全空间体积给出系数。逐项平方比较得到伸缩界。[完整推导](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GasFromTracks.lean#L43)只用两时刻的场约束和其间的自由运动。

令 $b=a_r/a_t$。单粒子的上下界分别来自

$$
\varepsilon_r^2-\varepsilon_t^2=(1-b^2)k^2/a_r^2,\qquad
\varepsilon_t^2-b^2\varepsilon_r^2=(1-b^2)m_*^2 .
$$

两个右端都非负。先取正根，再乘各组非负权重求和，可避免把混合谱当成单一幂律。

![图 7　横轴为尺度比，纵轴为质量比。零动量尘埃和无质量粒子分别达到上下界。中间一条曲线取参考动量等于静质量。](figures/kinetic.svg)

*图 7　横轴为尺度比，纵轴为质量比。零动量尘埃和无质量粒子分别达到上下界。中间一条曲线取参考动量等于静质量。*

两个界均可[取到](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GasFromTracks.lean#L63)。全切片的 $E_{\mathrm{var}}$ 同样满足[这对界](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedVariation.lean#L86)。固定尺度给出相同质量。这是对满足假设的两个事件的结论，并未断言单靠上述粒子就能维持一个永恒静止的闭合宇宙。

---

## 30　同一宇宙两次膨胀到相同大小

第 29 节利用了无碰撞物质的具体运动规律。下面在同一条闭合宇宙历史中改变检验方式。允许实验者先选择任意守恒信息，再告知当前切片的全部内禀几何和膨胀方向。即使有这些资料，仍可能无法恢复当前的引力质量。

### 30.1　选取一个处处正的尺度

在第 29 节的度规中，用一个固定长度及相应光行时间作单位。取

$$
a(t)=1+\frac{4\sin(2t)-\sin(3t)-\sin t}{128}.
\tag{49}
$$

直接求导得到

$$
v(t)=\frac{8\cos(2t)-3\cos(3t)-\cos t}{128},\qquad
w(t)=\frac{-16\sin(2t)+9\sin(3t)+\sin t}{128}.
$$

其中 $w=\ddot a$。由正弦函数的界，

$$
\frac{61}{64}\le a(t)\le\frac{67}{64},\qquad
|w(t)|\le\frac{13}{64}.
$$

这些[一致估计](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScalarCycle.lean#L42)在所有实时间上成立。每个空间切片都是三球面，内禀距离是单位球面大圆距离的 $a(t)$ 倍。它[紧致、完备且无边界](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ObservedCycle.lean#L24)。极坐标中的两极是规则点。这里的完备性指切片的内禀距离。没有把它替换成四维测地线完备性的断言。

式（49）使用三个频率有一个直接理由。在 $t=0,\pi$，所有正弦项同时消失。对导数，偶频项保持原符号，两个奇频项同时变号。偶频项的振幅大于两个奇频项振幅之和，所以两个斜率既不相等又都为正。

下一步需要验证这条几何历史确实可以由系统内部的物质产生。只给出尺度曲线，无法排除外部装置在控制膨胀。

---

### 30.2　内部标量场与主能量条件

计算正交标架中的爱因斯坦张量，零能流的密度和各向同性压力为

$$
\rho=\frac{3(1+v^2)}{8\pi G a^2},\qquad
p=-\frac{1+v^2+2aw}{8\pi G a^2}.
\tag{50}
$$

由 $a|w|\le(67/64)(13/64)<1$，可知 $|1+v^2+2aw|<3(1+v^2)$，故 $\rho>|p|$。因此严格主能量条件[处处成立](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScalarCycle.lean#L58)。

参照标量场重建方法 [30]，用场变量 $z$ 定义两个固定函数

$$
K(z)=\rho(z)+p(z),\qquad V(z)=\frac{\rho(z)-p(z)}2 .
$$

两个函数均严格为正。取物质拉格朗日密度的标量部分为

$$
\mathcal L=-\tfrac12 K(\varphi)g^{ab}\partial_a\varphi\partial_b\varphi-V(\varphi).
$$

对解 $\varphi=t$，密度和压力分别为 $K/2+V$ 与 $K/2-V$。场方程化为

$$
3vK/a+K'/2+V'=0 .
$$

代入式（50）求导，含加速度的两项和其余项分别抵消。这一[直接检验](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScalarCycle.lean#L80)没有调用全局能量守恒。两个系数只取决于场值。度规与物质的[联立方程](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScalarCycle.lean#L113)在规则坐标域内成立，在两极按光滑性延拓。

事实上 $K'/2+V'=\rho'$，而

$$
\rho'=\frac{3v}{4\pi G a^3}\left[aw-(1+v^2)\right],\qquad
K=\frac{1+v^2-aw}{4\pi G a^2}.
$$

两式直接给出抵消，包括 $v=0$ 的转折时刻。

球上的压力功 $\dot m=-4\pi pR^2\dot R$ 可由度规和局部场方程[导出](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ProperRound.lean#L75)。它允许球质量在没有外界交换时变化。

---

### 30.3　两个可区分的质量读数

选取 $t=0$ 与 $t=\pi$。由式（49），

$$
a(0)=a(\pi)=1,\qquad v(0)=1/32,\qquad v(\pi)=3/32 .
$$

两个时刻均处于膨胀阶段。所有内禀距离和第 28 节所有空间方向读数均相同。式（46）给出

$$
M(0)=\frac{1025}{2048G},\quad
M(\pi)=\frac{1033}{2048G},\quad
M(\pi)-M(0)=\frac1{256G}.
\tag{51}
$$

![图 8　同一解的尺度与运动贡献。两个标记处的尺度均为一。下图扣除静止项，放大显示速度平方引起的差值。](figures/cycle.svg)

*图 8　同一解的尺度与运动贡献。两个标记处的尺度均为一。下图扣除静止项，放大显示速度平方引起的差值。*

下图的纵坐标由式（46）减去固定尺度下的静止项得到，

$$
2048G M(t)-1024 a(t)=1024 a(t)v(t)^2 .
$$

两个标记处的纵坐标为 $1$ 和 $9$。二者相减再除以 $2048G$，就是式（51）的质量差。

这项[差值](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Return.lean#L43)可以用附录 D.4 的局部观测[恢复](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Return.lean#L32)，不依赖远处散射或外端通量。对覆盖两个半球的规则，$E_{\mathrm{var}}(\pi)-E_{\mathrm{var}}(0)=1/(128G)$，差值也[严格为正](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedVariation.lean#L104)。

图中两条曲线取自解析式。等尺度和质量差的证明使用精确三角函数值，与绘图采样及数值容差无关。

---

### 30.4　改变守恒定义也无法区分这两个事件

**定理 13（同一历史的不可重建性）**　令 $I$ 在同一历史上为常量，值域为任意集合。令 $L$ 是当前内禀几何和膨胀符号的任意单值函数。不存在一个对式（49）的所有时刻都给出 $M=F(I,L)$ 的函数。这个结论也适用于 $E_{\mathrm{var}}$。

**证明。** 整条历史上守恒的任何量在这两个时刻必有相同的值。由式（51），几何和符号相同，质量却不同，直接违反第 22 节的因子分解判据。这个[反例](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ObservedCycle.lean#L50)对任意多个守恒量组成的记录也成立。不论估计函数怎样选，两次误差绝对值中至少一个达到

$$
\tfrac12|M(\pi)-M(0)|=1/(512G).
$$

用 $c$ 表示这个共同估计值。三角不等式给出

$$
|M(\pi)-M(0)|\le |M(\pi)-c|+|M(0)-c|
\le2\max_{t\in\{0,\pi\}}|M(t)-c| .
$$

取两质量的中点即达到这个[最优下界](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Return.lean#L73)。这也是第 24.3 节的实际应用。以完整事件为输入，点对总增益为一。只保留上述资料，两个事件被合并，总增益[降为零](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ObservedCycle.lean#L35)。

### 30.5　结论覆盖哪些全切片规则

令 $f(\chi)=\sin^3\chi$。只要在单位尺度下有 $H(1,cf)=cH(1,f)$ 对一切 $c>0$ 成立，且 $H(1,f)\ne0$，则规则 $H(a,m)$ 对式（51）的两个事件给出不同答案。这个[结论](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Return.lean#L100)只需沿一条射线齐次。

加入独立测得的 $v^2$，式（46）立即[恢复](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Return.lean#L114)质量。反例没有排除含变化率、物态方程、历史信息或其他计量定义的关系。它排除了仅靠重新命名或增加守恒标签来补回当前运动状态的做法。

---

## 31　静态能量的标定选择

上面的反例涉及运动。对每个方向的长度都固定的系统，还有一个独立问题。若两台局部仪器在所有可用标准体上都给出相同的数，把它们移到标准体以外的系统时，是否必然仍相同？

### 31.1　空间和潮汐两种局部读数

用球对称正交标架，沿用第 12 节的曲率张量次序。记单位角向量为 $e_\theta,e_\phi$，单位时间向量为 $e_0$。取两种有质量量纲的组合

$$
m=\frac{r^3}{2G}\mathcal R_{\theta\phi\phi\theta},\qquad
m_{\mathrm{act}}=\frac{r^3}{G}\mathcal R_{\theta00\theta}.
$$

前者使用时空曲率的角向截面，后者来自角向潮汐加速度。径向爱因斯坦方程给出

$$
m_{\mathrm{act}}-m=4\pi r^3p_r .
\tag{52}
$$

**推导。** 在该标架下，径向爱因斯坦张量分量为 $2\mathcal R_{\theta00\theta}-\mathcal R_{\theta\phi\phi\theta}$。乘以 $r^3/(2G)$ 并用 $G_{\hat r\hat r}=8\pi Gp_r$ 即得[压力项](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/TidalChoice.lean#L26)。

所以两者通过第 12 节所有[零径压标定](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/TidalChoice.lean#L34)。这两个读数直接使用度规、正交标架及曲率。给作用量增添不改变本体方程和相同物理解的端点项，不影响任一局部数值。它们也无须正则哈密顿量、净引力通量或远处光线。

具体地，零径压时两台仪器在每个半径上都满足

$$
m_{\mathrm{act}}=m=\frac{r}{2G}(1-q^2).
$$

由于 $q$ 来自球的半径和径向长度，这个等式把压力响应的检验与第 13 节的轨道标定联系起来。标准体上的相等本身没有测量对非零压力的灵敏度。

离开零径压类，式（52）指定了检验两者差异的方法。若希望选择其中一种作为物理能量，必须说明对压力的响应和整体汇总规则。

---

### 31.2　静止空间中的压力变化

**命题 14（同一标定域的两种延拓）**　存在一个闭合系统，各方向长度及所有空间曲率预测实验的总量均不变。用式（52）给出的两种局部读数可构造两个正的全切片读数。二者在零径压标准上相容，在该系统中一个恒定，另一个随时间变化。

**证明。** 取第 18 节的解。令 $b=\delta\tanh(t/a)$，钟速 $N=1+b\cos\chi$，面积半径 $r=a\sin\chi$。将式（29）代入两种局部仪器，得到

$$
m=\frac{a\sin^3\chi}{2G},\qquad
m_{\mathrm{act}}=-\frac{ab\cos\chi\sin^3\chi}{GN}.
$$

两个表达式在极点连续取零。由于 $N\ge3/4$，二者均有界。以 $\|f\|_\infty=\sup_{0\le\chi\le\pi}|f(\chi)|$ 汇总，比较

$$
E_{\mathrm{ang}}=\|m\|_\infty,\qquad
E_{\mathrm{mix}}=\tfrac12(\|m\|_\infty+\|m_{\mathrm{act}}\|_\infty).
$$

在第一种规则下 $E_{\mathrm{ang}}=a/(2G)$。在 $t=0$ 时潮汐读数处处为零，故 $E_{\mathrm{mix}}=a/(4G)$。到 $t=a$ 时，取 $\chi=\pi/3$ 已有非零潮汐读数，故混合值[严格增大](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/TidalChoice.lean#L140)。空间度规和角向实验并无变化。

在这个例子中 $p_r=(2/N-3)/(8\pi Ga^2)$。把它代入式（52）便可同时核对两种读数的相对符号和系数。压力项的大小会随钟速变化，而每个球的面积都不变。

混合值只是标定不充分的检验量。命题没有认定它是自然界选定的总能量。若独立指定只取角向球质量，空间静止足以给出守恒。若只要求与零径压标准相容，则尚未确定该选择。

---

## 32　第二部分小结

### 32.1　称与序能否用同一种量测量

可以，前提是指定两种制备、对称操作和可取得的读数。式（34）用两次优化分别给出不变观测的预测增益和剩余增益。两项相加与对称类的选择无关。改变对称类或提高分辨率，可以逐项测量二者的转换。

对可双向模拟的完整实验，总量严格守恒。证明同时适用于量子代数、完整经典引力数据和具有经典记录的量子系统。要推广到所有物理孤立系统，还要有适用的态空间、演化和完整观测条件。本文没有建立普遍的量子引力演化理论。

### 32.2　静态能否推出总能量守恒

给定有独立几何标定的星团，式（41）把局部称序守恒传递到包含结合修正的能量。对固定随动曲面，式（43）给出另一条不预设时间平移对称的证明。空间静止仍不能保证任一外端极限有限，也不能在闭合宇宙中选定唯一的汇总规则。第 31 节说明，即使通过相同的标定，压力响应仍可能不同。

### 32.3　运动时还需要哪些数据

已知几何的伸缩率和空间梯度时，式（44）、（45）给出质量差。已知无碰撞能谱时，式（48）用守恒的占据实验和当前尺度给出质量及最优界。

式（51）对同一历史上的任何守恒标签给出反向检验。只提供当前内禀几何和膨胀方向，连两个可测的质量值也无法区分。因此应先给出实际的能量读数，再检验守恒信息和尺度是否足以恢复它。这个顺序避免把目标守恒律写入信息定义。

---

## 33　第三部分　把变化率放进实验

第 30 节给出了一次直接检验。把同一个闭合宇宙交给两组观察者，两组看到相同的空间度规，携带同一份守恒记录，却读出不同的引力质量。两次观察都处在膨胀阶段。缺少的量首先是空间尺度对固有时间的导数。

### 33.1　三种可以分别失败的实验

**制备。** 同时记录物质和几何。用较早一次实验的总预测增益标定后来的探测器。若切片丢失可分辨的历史，改变探测器方向未必能补救。第 35 节给出全制备守恒的充要条件。

**局部引力。** 取光滑空间二面，以面积半径 $R=\sqrt{A/(4\pi)}$ 为单位。在面上逐点测量两个法向的伸缩。用平直时空中的弯曲面片和弱场圆轨道校准读数。第 36 至 38 节给出两种分辨率下的结果。

**整体。** 沿覆盖空间的一列嵌套曲面读取质量。要求每一段的账面量非负、拼接可加，并至少覆盖两端质量变化的绝对值。第 39 节确定每条路径上的最小值。第 42 节说明更换路径的代价。

### 33.2　需要区分的两个问题

给定当下的尺度和两法向变化率，能否重建质量？这是标定问题。只给早期制备和后来的尺度，能否预报后来的变化率？这是动力学问题。第 40 节在一个粒子模型中同时回答两问。第 41 节证明在另一类解中，连整个体积历史都不足以作同样的预报。

下文取 $c=1$、$G>0$ 和时空号差 $(-,+,+,+)$。静态沿用各空间方向长度均不变的定义。

---

## 34　带变化率的对称与有序信息

沿用式（33）的等概率标签和平方损失。在每次试验中再等概率选择一个臂。信号臂保留标签和制备的配对，对照臂从汇总制备独立抽样并随机赋予标签。两臂的二阶矩相同，对照臂的标签均值为零。因此有[双臂增益](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Balanced.lean#L44)

$$
J_2(A,B)=\frac{2L(A)-Q(A)-Q(B)}{2},\quad I=\sup J_2=\frac12\sup J .
\tag{53}
$$

无量纲单位是相对零预测的均方损失下降量。由零读数和非负风险，$0\le I\le1/2$。实验至少需要同一系统的重复制备，或能提供这些统计量的理论状态。

### 34.1　伸缩率选择哪一种对称

局部标尺长度为 $\ell$。把其沿单位法向 $n$ 的变化率写成 $x=R\,n(\log\ell)$。这里 $R$ 是独立测得的面积半径。对球面的角向标尺，这给出 $x=n(R)$。把该速率当作一次实验的共同设置。取一条直线及其反射

$$
V_x=\{(A,xA)\},\qquad \mathcal R_x=\frac{1}{1+x^2}\begin{pmatrix}1-x^2&2x\\2x&x^2-1\end{pmatrix}.
\tag{54}
$$

变换作用于读数对，保持汇总二次代价。由[不动点计算](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Reflection.lean#L40)，$V_x$ 恰是其不变读数。这里测量的是两个实验通道之间的反射对称，不能把它直接解释成时空中某个等距群的维数。

令 $C,D$ 表示读数对，$L_2,Q_2,B_2$ 由式（53）及极化确定。定义

$$
S_x=\sup_{C\in V_x}J_2(C),\quad O_x=\inf_{C\in V_x}\sup_D\{2L_2(D)-2B_2(C,D)-Q_2(D)\}.
\tag{55}
$$

一个实验限制预测模板，另一个优化模板之外的剩余信号。两项定义都不调用引力质量。

---

### 34.2　两种独立优化为何相加

**定理 15（带变化率的分解）。** 允许实线性组合读数。对任意有限的 $x$，两项均非负，且

$$
S_x=\frac{I}{1+x^2},\qquad O_x=\frac{x^2 I}{1+x^2},\qquad S_x+O_x=I .
\tag{56}
$$

**证明。** 对固定模板 $C$，式（55）的内层目标等于 $J_2(C+D)-J_2(C)$。当 $D$ 取遍全部读数时，上确界为 $I-J_2(C)$。再取下确界得到总和。这里用到了可平移的读数集合，未用最优读数的存在。

在权重为 $(u,w)\ne(0,0)$ 的直线上，式（53）化为

$$
J_2(uA,wA)=uL(A)-\frac{u^2+w^2}{2}Q(A).
$$

当 $u\ne0$ 时，作可逆代换 $A'=(u^2+w^2)A/u$，右端为 $u^2 J(A')/[2(u^2+w^2)]$。当 $u=0$ 时，零模板已达到最大值。于是

$$
S(u,w)=\frac{u^2 I}{u^2+w^2},\qquad O(u,w)=S(-w,u).
$$

取 $(u,w)=(1,x)$ 得证。这个[正交读法](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Balanced.lean#L127)还给出了第二种测序方法，直接在正交臂上优化即可。

### 34.3　与被测系统的关系

若两种制备完全相同，$I=0$，所有[读数都为零](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Readings.lean#L96)。若制备可无误区分，$I=1/2$。改变参照制备会改变数值。即使系统不变，只旋转模板也能在两臂间转移增益。

因此应随数据报告标签、参照、允许读数和标尺。式（56）先解决同一时刻的优化问题。它本身尚未说明两个时刻的 $I$ 为何相等。

---

### 34.4　由第二个方向恢复符号

单独的 $S_x$ 无法区分收缩与膨胀。将两臂相对方向转过四十五度，使用 $(1+x,x-1)$，把这一对称读数记为 $D_x$。由式（56）的推导，

$$
2D_x-I=2xS_x,\qquad (2S_x-I)^2+(2D_x-I)^2=I^2 .
\tag{57}
$$

**定理 16（圆判据）。** 已知 $I>0$。两读数 $(s,d)$ 来自唯一有限变化率，当且仅当 $s>0$ 且它们满足式（57）的圆方程。此时

$$
x=\frac{2d-I}{2s},\qquad x^2=\frac{I}{s}-1 .
\tag{58}
$$

![图 9　读数随有符号变化率移动。右图的空点对应无穷变化率的极限。](figures/rate.svg)

*图 9　读数随有符号变化率移动。右图的空点对应无穷变化率的极限。*

**证明。** 将第一个反演式代入圆方程，约去 $4s$，得到 $s(1+x^2)=I$。于是两个读数都吻合。必要性由式（57）给出。[正读数条件](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Readings.lean#L76)排除了图中空点。

---

### 34.5　不同探测尺度之间的约束

固定几何和制备，取 $I>0$。改变探测臂的无量纲倍率 $\lambda$，把 $x$ 换成 $\lambda x$。对任意非零倍率，式（58）给出同一不变量

$$
\frac{I/S_{\lambda x}-1}{\lambda^2}=x^2,\qquad S_{\lambda x}\ge I/2\quad\Longleftrightarrow\quad |\lambda x|\le1 .
\tag{59}
$$

只要测得一次非零参照，便可比较任意两档探测器。若半增益附近的数据不服从这条曲线，应先检查噪声、参照漂移和标签重排。这里调节的是仪器倍率。把天体本身放大时，曲率和变化率还会发生变化。

若第 35 节的守恒条件成立，且 $x$ 随固有时间可微，[两项的转移率](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Inversion.lean#L64)为

$$
\dot O_x=-\dot S_x=\frac{2Ix\dot x}{(1+x^2)^2}.
\tag{60}
$$

零速度时一阶转移消失，即使加速度不为零。由此可见，不能从对称增益的瞬时平坦推断空间静态。

### 34.6　误差区间

设 $I\in[l,j]$、$s\in[a,b]$ 且 $l\ge0$、$a>0$。不作小误差展开即可得到[区间](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Inversion.lean#L81)

$$
\max(0,l/b-1)\le x^2\le j/a-1 .
$$

如另有 $d\in[u,v]$，则对 $(2u-j)/(2a)$ 和 $(2u-j)/(2b)$ 取较小者为下界。上界用 $2v-l$ 代替分子并取较大者。[符号界](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Inversion.lean#L88)在分子跨过零时仍然有效。若对称读数的区间触及零，不能据此给出有限的速度上界。

---

## 35　守恒需要什么样的切片

同一物理历史上的可观测量构成一个代数，允许其中包含描述度规和物质相对关系的量。两种制备给出历史上的均值和二次代价。切片 $t$ 上的读数 $B$ 作为历史问题写成 $j_t B$。制备标签和相应的两阶统计取自同一实验。

$$
L_t(B)=L(j_t B),\qquad Q_t(B)=Q(j_t B).
$$

**切片完备条件。** 对每一个完整的孤立系统，在每个可用于比较的完整时刻，历史读数都能由切片读数按汇总均方误差任意逼近。数学条件是

$$
\forall A,\ \forall\epsilon>0,\quad\exists B,\qquad Q(A-j_t B)<\epsilon .
\tag{61}
$$

这一判据可由第 44.1 节的独立物理假说推出。它借鉴局域量子场论中的时间切片公理 [31]，只要求制备所用半范数下的稠密性。它不要求反演整个时空，也没有出现能量、对称增益或群作用。

### 35.1　无需最优预测器的证明

记历史和切片上单臂增益的上确界为 $J_*,J_t^*$。限制观测只能使后者减小。二次型的[平行四边形恒等式](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Slice.lean#L54)给出

$$
J(B')+J(2A-B')=2J(A)-2Q(A-B'),\qquad B'=j_t B .
$$

从而

$$
0\le J_*-J_t^*\le 2[J_*-J(A)]+2Q(A-j_tB).
\tag{62}
$$

先使第一项任意小，再应用式（61）。得到 $I_t=J_*/2$。任意两个时刻可使用[不同的变化率](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Slice.lean#L80)，两项之和仍相等。

为什么只要求逼近单个读数？给定误差，先找一项接近最优的历史读数，再只为它选择一个切片读数。两次选择都允许依赖误差。反过来，若两个时刻的仪器同时漏掉同一项，互相比对可能一直相等。因此必须说明是否也和完整历史比对。

---

### 35.2　用微弱制备寻找丢失的方向

要检验式（61）是否过强，固定归一化正泛函 $\omega$。这里“态”只要求在平方上非负、可加且单位期望为一，无需假设正规性或迹性。取自伴读数 $H$ 满足 $\omega(H)=0$，并记 $q(X)=\omega(X^2)$。对振幅 $\eta\ne0$ 制备一对新态

$$
\omega_\pm(Y)=\frac{\omega((1\pm\eta H)Y(1\pm\eta H))}{D_\eta},\qquad D_\eta=1+\eta^2 q(H).
\tag{63}
$$

这里 $H$ 是制备方向。对 $Y=B^*B$，分子是平方的期望。两种制备的分母因中心化而相同。自伴元上的实齐次性可由[正性](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Observables.lean#L64)推出。

用这对态计算式（33），把读数写成 $2\eta X$。直接展开，不交换因子的次序，得

$$
\frac{D_\eta J(2\eta X)}{4\eta^2}=q(H)-q(X-H)-\eta^2\omega(HX^2H).
\tag{64}
$$

切片映射 $j$ 保单位、乘积、星运算和实线性。记该对态的双臂切片总量为 $I_j(\eta)$。从制备与读数构造

$$
\mathcal L_j(\eta)=q(H)-\frac{D_\eta I_j(\eta)}{2\eta^2}\ \longrightarrow\ \inf_{B}q(jB-H).
\tag{65}
$$

**证明。** 缩放读数是双射。式（64）使左端等于 $q(jB-H)+\eta^2\omega(H(jB)^2H)$ 对 $B$ 的下确界。第二项非负。先固定一个让第一项逼近下确界的读数，再令振幅趋零，便得[极限](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Sensitivity.lean#L27)。无需交换极限与无穷维优化。

---

### 35.3　守恒的充要判据

**定理 17（全制备判据）。** 在式（63）的实星代数框架内，给定保单位的切片映射 $j$，下列三项等价。

**甲。** 对每一对历史态，历史实验与切片实验的称序总量相等。两个实验可使用任意不同的标尺速率。

**乙。** 对每一个归一化正泛函 $\omega$ 和每一个自伴历史读数 $A$，均有

$$
\inf_{B=B^*}\omega\big((jB-A)^2\big)=0 .
\tag{66}
$$

**丙。** 每个态和每个中心化方向都使式（65）的弱制备损失趋于零。

**证明。** 乙推出甲。给定一对制备，对[汇总态](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Scope.lean#L33)应用乙，得到式（61）。再用式（62）及定理 15。

甲推出丙。历史实验可以选取 $X=H$。由式（64），其损失介于零与 $\eta^2\omega(H^4)$ 之间。甲把同一[上界](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Scope.lean#L48)传给切片。

丙推出乙。给定 $A$，取 $H=A-\omega(A)1$。由式（65）可逼近 $H$，加回常数就能逼近原读数，因为 $j1=1$。这一步同时说明为何必须允许常数读数。[证毕。](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Scope.lean#L82)

这里的全称量词覆盖所选代数的全部态，而非某个宇宙中实验者实际能制备的一小部分态。若物理上只能接触一对制备，式（61）依然充分，必要性则随可制备集合而变。

---

### 35.4　孤立、可逆与可读性

**量子系统。** 若每个时刻的观测代数以保星同构实现于同一历史代数，式（61）可取零误差。任意两次[幺正共轭](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/TimeSlice.lean#L59)都是例子。证明不要求它们生成单参数群。可把相互作用、实验装置及引力量子自由度一并列入代数，前提是该理论给出这样的物理观测量和态。

**经典引力。** 在有良定柯西问题的扇区，采用满足约束的空间度规、外曲率和完整物质数据。物理等价的规范描述只计一次。在共同存在的时段内，若历史与每张完整柯西切片的数据之间有双向可测对应，则对有界可测读数，式（61）仍可取零误差。

这里用到的物理背景是柯西发展唯一性 [27]。取商后的可测结构和关系标记另须检查。Lean 验证的是[给定这种对应的推论](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/TimeSlice.lean#L70)。空间可以紧致无边界。

### 35.5　擦除实验

取两条不同历史为点制备。完整读数可逐点给出正确标签，故 $I=1/2$。若记录把两条历史合并，标签条件分布完全相同，故 $I'=0$。此[反例](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/TimeSlice.lean#L90)对任意两种变化率成立。

此例说明粗粒化的局限。它没有证明封闭宇宙必然擦除信息。反过来，只知道宇宙没有外界，也无法据此验证式（66）。命题 37 给出可从传播规律入手的充分条件。

---

## 36　从实验读数到引力质量

由量纲可知，无量纲增益无法独自提供绝对能标。以下给出独立的局部实验假设。固定标记曲面及其面积半径 $R$，令两个无量纲零方向伸缩率为 $p,q$。在球面上取

$$
p=x+y,\qquad q=x-y,\qquad x=n(R),\quad y=s(R).
$$

这里 $n$ 是未来单位法向，$s$ 是向外的单位空间法向。零向量 $n\pm s$ 的内积为 $-2$。响应 $F_R(p,q)$ 以质量为量纲，按物理面积平均。

### 36.1　独立的混合实验

保持一个零方向的读数不变，混合另一方向的两个读数。要求按覆盖面积混合两个局部结果，与在同一半径用混合后的输入测量，给出相同的结果。交换两个方向也要求成立。写 $F=F_R$。对 $0\le t\le1$，

$$
F((1-t)p+tp',q)=(1-t)F(p,q)+tF(p',q).
\tag{67}
$$

再要求一个法向标架变换的检验 $F(2p,q/2)=F(p,q)$ 和平直圆球零读数 $F(1,-1)=0$。这些是对可重复输入的操作要求。它们不指定总能量，也不要求任何两个时刻的输出相同。

**推导。** 式（67）先给出单位区间的仿射性。将零或一表示为区间外一点与另一端的凸组合，即可延拓到实轴。分别应用两次，响应为 $a+bp+cq+dpq$。标架检验迫使 $b=c=0$，平直圆球给出 $a=d$。故

$$
F(p,q)=a(R)(1+pq),\quad F(\lambda p,q/\lambda)=F(p,q)\qquad(\lambda>0).
\tag{68}
$$

---

### 36.2　以弱场圆轨道定标

用一个独立标定族固定式（68）的系数。在静止球对称标定装置中，以固有距离 $l$ 为径向坐标，令 $y=dR/dl>0$。设局部测得的圆轨道速率平方为 $z$，静止钟的径向对数梯度为 $\alpha$。

测地线径向方程和径向压力为零的爱因斯坦方程分别给出 $\alpha=zy/R$ 与 $2\alpha y/R=(1-y^2)/R^2$。消去 $\alpha$ 即得[空间读数](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/WeakField.lean#L22)

$$
y(z)=\frac1{\sqrt{1+2z}} .
$$

只输入牛顿极限的斜率。这里用局部时钟、轨道和半径测量 $G$，并不使用待测系统的时间平移、正则哈密顿量或无穷远处的通量。

$$
\lim_{z\downarrow0}\frac{F(y(z),-y(z))}{z}=\frac RG .
\tag{69}
$$

**定理 18（局部标定）。** 在式（67）、标架检验、平直零点与式（69）下，唯一响应为

$$
F_R(p,q)=\frac R{2G}(1+pq).
\tag{70}
$$

**证明。** 左端的比值由式（68）化为 $2a(R)/(1+2z)$。由[极限唯一性](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/WeakField.lean#L57)确定系数。将式（70）代回各项实验，验证[存在性](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/WeakField.lean#L66)。

### 36.3　为何需要混合实验

给式（70）加上 $(R/G)\max(pq,0)^2$。它通过所有标架检验，在 $pq\le0$ 与原式完全相同，在 $p=q=1$ 给出两倍读数。故仅靠非受困区观测[不能决定](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/WeakField.lean#L75)向受困区的延拓。

---

## 37　面积变化率能确定什么

取随空间标记运动的闭合二面。使用局部正交法向坐标 $(t,z)$，相应的钟速和径向长度系数为 $N,B>0$。在 $z=0$ 处写 $dA=J\,d\mu$。令

$$
T=N^{-1}\partial_t\log J,\quad H=B^{-1}\partial_z\log J,\qquad x=RT/2,\quad y=RH/2 .
\tag{71}
$$

这里 $H$ 表示面在空间切片中的平均曲率迹。面积非零有限，面积密度为正，以下加权矩均假定存在。标尺换成球面时，式（71）还原第 36 节的两个速率。

### 37.1　只接收后期的两项对称读数

记早期两项之和为 $i>0$，后期两路只传回 $s=S_x,c=S_y$。由式（61）和定理 15，后期的总量仍是 $i$。将式（58）代入式（70），得到[逐点反演](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Reconstruct.lean#L32)

$$
\widehat F_R=\frac R{2G}\left[1+i\left(\frac1s-\frac1c\right)\right]=\frac R{2G}(1+x^2-y^2).
\tag{72}
$$

设 $\langle f\rangle_A=A^{-1}\int f\,dA$，$C=\int(T^2-H^2)\,dA$。面积平均给出

$$
m_{\mathrm{H}}=\langle\widehat F_R\rangle_A=\frac R{2G}\left(1+\frac C{16\pi}\right).
\tag{73}
$$

系数来自 $R^2=A/(4\pi)$。这是[霍金质量](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Reconstruct.lean#L45) [28]。在球对称下得到米斯纳–夏普质量 [12]。校准依赖早期参照和独立的几何输入。信息守恒并没有给出 $G$ 的值。

例如平直时空的标准静止球面有 $x=0$、$y=1$。第一路保留全部参照，第二路保留一半。代入式（72），常数项和空间梯度项正好抵消。外向速率这一项不可省略。

---

### 37.2　面积读数的静态和运动定律

**定理 19（面积通道）。** 两次观测可采用不同的仪器实现。若各自都满足式（61）和第 36 节的标定要求，则

$$
m_{{\mathrm{H}},t}-\frac{R_t}{R_r}m_{{\mathrm{H}},r}=\frac{R_t}{32\pi G}(C_t-C_r).
\tag{74}
$$

**证明。** 用式（72）得到两个平均值，再由式（73）消去常数项。面积半径之比只负责整体伸缩。右端度量两组法向变化率的加权差。

若同一空间标记邻域内所有方向长度固定，先用极化恢复整个空间度规。于是面积密度 $J$ 和法向宽度 $B$ 在曲面两侧都不变。故 $T=0$，而 $H$ 固定。允许钟速 $N$ 同时依赖位置和时间。

这时可直接比较原始读数。[几何条件](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Collar.lean#L63)保证两次设置相同。[称序参照](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Collar.lean#L94)保证相同设置下的对称增益相等。因此式（72）的[原始平均值](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Collar.lean#L101)相等。最后再应用标定定理识别质量。

### 37.3　平直真空的检验

在欧氏空间切片上，非圆形面的两个主曲率为 $\kappa_1,\kappa_2$。对球面拓扑，用高斯方程及高斯–博内公式得到[质量修正](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/FlatCut.lean#L43)

$$
m_{\mathrm{H}}=-\frac{R}{32\pi G}\int(\kappa_1-\kappa_2)^2\,dA .
$$

给定总曲率积分，若差平方的积分为正，质量就[严格为负](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/FlatCut.lean#L53)。只读平均伸缩会把形状误差带入质量。下一节改测两个主方向及它们之间的交叉项。

---

## 38　分辨剪切的独立标定

在面上选正交单位切向量 $e_1,e_2$。对两个法向，分别把局部长度的对数变化率乘以 $R$，组成实对称矩阵 $Y,Z$。其中 $Y$ 对应未来法向，$Z$ 对应空间外法向。测量两基向量和其归一化和向量，便可用极化求非对角元。

$$
Y=\begin{pmatrix}y_0+y_1&y_2\\y_2&y_0-y_1\end{pmatrix},\qquad \det Y=y_0^2-y_1^2-y_2^2 .
\tag{75}
$$

同样表示 $Z$。第 37 节只用到两个半迹 $y_0,z_0$。现在定义零方向矩阵 $P=Y+Z,\ Q=Y-Z$ 和无量纲内禀高斯曲率 $k=R^2 K_{\mathrm{int}}$。内禀曲率由面内标尺网确定。

### 38.1　可独立否证的实验要求

将局部响应写成 $\Phi(k,P,Q)$，暂略去 $R$。在矩阵上分别做式（67）的混合，允许交换两个零方向，保持一次标架检验。再要求内禀曲率不改变给定输入相对于静止平面臂的响应差。即

$$
\Phi(k,P,Q)-\Phi(k,0,0)=\Phi(1,P,Q)-\Phi(1,0,0).
\tag{76}
$$

最后，在平直时空的静止切片内取任意二次图形 $h(\xi)=\xi^\top Z\xi/2$，以 $R$ 为长度单位。顶点斜率为零，适当选取法向便有 $k=\det Z$。要求所有这样的顶点读零。

$$
\Phi(\det Z,Z,-Z)=0 .
\tag{77}
$$

沿各向同性输入用式（69）定标。这四类试验可在同一时刻完成。

这里的混合试验要求响应与两种输入的独立随机化相容。例如，把两个不同的空间面片拼起来，通常会同时改变内禀曲率与两个零方向。这种操作不满足试验中“固定其他输入”的要求。

---

### 38.2　为何出现行列式

**定理 20（方向标定唯一性）。** 若第 38.1 节的试验对任意实对称输入成立，则唯一响应满足

$$
\Phi(k,Y+Z,Y-Z)=\frac R{2G}\big(k+\det Y-\det Z\big).
\tag{78}
$$

**证明。** 记 $a(k)=\Phi(k,0,0)$，把式（76）的公共差记为 $B(P,Q)$。先限制到任意两条过零的直线，应用式（68）之前的系数消去步骤。得到 $B(P,0)=B(0,Q)=0$。由分别仿射及交换试验，$B$ 为对称双线性型。

式（77）给出 $B(Z,Z)=a(\det Z)$。取 $Z=0$ 得 $a(0)=0$。把 $Z$ 替换为 $tZ$，得到

$$
a(t^2\det Z)=t^2a(\det Z).
$$

圆球与弱场轨道由定理 18 确定 $a(1)=R/(2G)$。令 $D=\mathrm{diag}(1,-1)$，$E$ 为单位阵。因 $E\pm D$ 均奇异，[平行四边形恒等式](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Directions.lean#L105)给出

$$
0=B(E+D,E+D)+B(E-D,E-D)=2a(1)+2a(-1).
$$

故对正、负及零曲率均有 $a(k)=kR/(2G)$。把 $B(Y+Z,Y-Z)$ 按双线性展开即得式（78）。极化后，任意输入的[完整公式](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Directions.lean#L142)为

$$
\Phi(k,P,Q)=\frac R{2G}(k+p_0 q_0-p_1 q_1-p_2 q_2).
\tag{79}
$$

直接代回可验证存在性，以及对切向旋转、反射和任意正法向伸缩的[不变性](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Planar.lean#L44)。

---

### 38.3　所测的引力分量

取时空截面曲率约定 $\mathcal K=g(\mathrm{Riem}(e_1,e_2)e_2,e_1)$。空间圆球上取正号。定义 $T_{ab}=g(\nabla_{e_a}n,e_b)$ 和 $H_{ab}=g(\nabla_{e_a}s,e_b)$，故 $Y=RT,\ Z=RH$。

由度规相容性，$\nabla_{e_a}e_b$ 的法向部分等于 $T_{ab}n-H_{ab}s$。将它分别代入定义曲率的两次协变导数，切向部分合成面内曲率。剩下的两项给出[高斯方程的分量式](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Planar.lean#L84)

$$
\mathcal K=K_{\mathrm{int}}+(T_{22}T_{11}-H_{22}H_{11})-(T_{12}^2-H_{12}^2).
$$

所以在固定二面上，式（78）测得

$$
m_{\mathrm{sec}}=\langle\Phi\rangle_A=\frac{R^3}{2G}\langle\mathcal K\rangle_A .
\tag{80}
$$

这一定义是面上时空曲率的平均。真空中里奇张量为零时，它仍能响应外尔曲率。例如史瓦西球面的切向曲率为 $2GM/R^3$，得到 $m_{\mathrm{sec}}=M$。若环境完全平直，则任意形状给零。

### 38.4　与已有质量定义的比较

当两个法向伸缩各向同性，且面内高斯曲率的平均为 $1/R^2$ 时，式（80）与式（73）一致。一般情形要保留式（75）的剪切项。该曲率组合与霍金–海沃德构造中的曲率和剪切部分有关 [28, 32]。本文未加入法向丛的扭转项。

式（80）没有普遍正性保证。其他准局域能量还可包含参考嵌入和观察者选择 [14, 33, 34]。本文的唯一性限于给定输入和标定试验。

---

### 38.5　只用六个后期对称读数

把式（75）的每个分量作为式（54）中单独的速率设置。令 $s=(S_{y_0},S_{y_1},S_{y_2})$，$c=(S_{z_0},S_{z_1},S_{z_2})$。定义

$$
d_i(s)=\left(\frac i{s_0}-1\right)-\left(\frac i{s_1}-1\right)-\left(\frac i{s_2}-1\right).
\tag{81}
$$

只要同一个早期参照 $i>0$ 通过式（61）传到后期，由式（58）有 $d_i(s)=\det Y$。对 $c$ 同理。于是

$$
m_{\mathrm{sec}}=\frac R{2G}\big\langle k+d_i(s)-d_i(c)\big\rangle_A .
\tag{82}
$$

读数装置仍须接触局部伸缩，才能产生这六个增益。式（82）回答的是远端接收者拿到哪些统计量便可复算质量。它没有从一个固定数字预言六个新输入。

### 38.6　守恒参照增加了什么

**命题 21（稀疏读数歧义）。** 固定同一半径并取 $k=1$，六个增益本身不能唯一确定局部质量。取[两组实验](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Sparse.lean#L34)，用三元组表示矩阵。

$$
(i,Y,Z)=\big(1/4,(1,0,0),(0,0,0)\big),
$$

$$
(i',Y',Z')=\big(1/2,(\sqrt3,1,1),(1,1,1)\big).
$$

式（56）均给出 $s=(1/8,1/4,1/4)$ 和 $c=(1/4,1/4,1/4)$。式（78）的局部响应相差 $R/(2G)$。两个参照可由第 26 节的四结果模型实现。若能多测一次[零倍率读数](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Sparse.lean#L50)，也能在当地测出参照。

---

## 39　从局部读数到静态系统

固定一组空间标记和法向随动的曲面。其邻域中的空间度规写为 $h_t(z,x)$。不动的坐标值未必代表不变的物理长度。静态条件是对同一物质标记或几何标记 $x$、两侧位置 $z$ 和每个空间方向 $v$，

$$
h_t(z,x)(v,v)=h_r(z,x)(v,v)\quad\text{for all }t,r .
\tag{83}
$$

在正交法向演化中这排除膨胀和剪切。若有移位，须先沿所选法向作拉回再比较。仅固定总体积或选择坐标使体积元固定，都不能替代式（83）。

### 39.1　先证相同仪器给出相同读数

完整的切片实现满足式（61）。固定同一早期参照。由[增益传递](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Inversion.lean#L36)和定理 15，对每个实数设置 $b$ 都有

$$
S_t(b)=i/(1+b^2)=S_r(b).
$$

由极化，式（83）给出全部双线性系数相等。面积测度、半径、面内曲率及向外二次型由同一空间邻域和固定的取样方法确定。计算法向导数时固定当前切向标尺，得

$$
Y_{ab}=\frac R{2N}\,\partial_t h_t(e_a,e_b)=0 .
$$

因此每一个面片的六个输入设置相同。由式（82）得到[原始复算值相等](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Rigid.lean#L78)。再用定理 20，允许两次独立标定，得到[逐面质量守恒](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Rigid.lean#L84)。全程没有要求钟速是时间常数。

例如，若钟速的空间分布随时刻改变，取样者未必能把整个时空的演化写成时间平移。这里比较的是拉回后的空间标尺和相邻面片，推理不需要跨时刻把四维度规等距地对应起来。

---

### 39.2　如何合并各层的质量

取覆盖所测空间的一族有序曲面，记路径为 $\sigma$，面标号为 $u$，质量为 $m^\sigma_t(u)$。没有边界的闭合空间可以有两个正则中心。只在相应极限确实为零时才给退化端点赋零。

**整体标定原理。** 每段所记的量非负，首尾相接时相加，且至少等于该段两端质量差的绝对值。只保留满足这三项的最小值。这个选择不允许两个半球中符号相反的质量增量彼此抵消。

**定理 22（最小分段总量）。** 在每个闭区间，最小值是质量曲线的总变差。对无界路径取有限测量的上确界。

$$
E_\sigma(t)=\sup_{u_0\le\cdots\le u_n}\sum_{j=1}^n |m^\sigma_t(u_j)-m^\sigma_t(u_{j-1})| .
\tag{84}
$$

**证明。** 任意可行分段量都支配每个有限和，故支配上确界。反之，在任意给定的拼接点细分不会减小原来的和。将两边的剖分合并又得反向不等式，故式（84）可加。两点剖分给出端点条件。

该量对[反向与单调重标](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Variation.lean#L89)不变。它的值域为 $[0,\infty]$，此处不把无穷大解释成有限物理能量。选定一个非空的、由几何实验预先说明的路径类 $\mathcal A$，还可定义

$$
E_*(t)=\inf_{\sigma\in\mathcal A} E_\sigma(t).
\tag{85}
$$

取下确界是另一项整体选择。对不同类，式（85）未必相同。

若改用端点有符号之差，两个正则中心必给出零。若在可行账面量上另加一个非负可加项，仍满足前三项要求，却不再最小。这是整体规则的独立物理内容。

---

### 39.3　静态总量定理与非静态余项

**定理 23（含引力的条件结论）。** 在式（61）的同一对制备、非零参照和第 38 节的局部标定下，取固定路径类及式（84）至（85）的规则。若式（83）在每个标记邻域成立，则

$$
E_\sigma(t)=E_\sigma(r)\quad(\sigma\in\mathcal A),\qquad E_*(t)=E_*(r).
\tag{86}
$$

**证明。** 第 39.1 节先给出逐面相等，故每一个有限分段和相等，依次取上确界和下确界即可。这一[总定理](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Bridge.lean#L53)不要求任何无穷远条件。若一次标定给出有限值，所有时刻都是同一个有限值。

### 39.4　何时必须加入形状和速度

令 $\Xi_t=\langle k+\det Y-\det Z\rangle_{A,t}$，以区别于式（73）的积分。省略路径和面标号，记 $\lambda=R_t/R_r$。式（82）逐面给出

$$
m_t=\frac{R_t \Xi_t}{2G},\quad\delta=m_t-m_r=(\lambda-1)m_r+\frac{R_t}{2G}(\Xi_t-\Xi_r).
\tag{87}
$$

正则零端直接令余项为零。将式（87）的第一项代入式（84）就是非静态总量的精确表达式。另令 $D_\sigma=\mathrm{Var}_\sigma\delta$，$D=\sup_\sigma D_\sigma$。由分段三角不等式，

$$
E_*(t)\le E_*(r)+D,\qquad E_*(r)\le E_*(t)+D .
\tag{88}
$$

每条路径也有[相应的不等式](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Variation.lean#L111)。这些关系不含无穷大相减。读数处处有限也不保证上确界有限。

---

### 39.5　引力结合、非紧端与零点

定理 23 的质量含几何贡献。在第 27 节的静止球对称星团上，$R$ 为面积半径，$l$ 为固有径向距离，$y=dR/dl>0$。两法向无剪切。角向读数给出

$$
m(R)=\frac R{2G}(1-y^2),\qquad dV_h=4\pi R^2\,dl .
$$

沿从正则中心向外的单调路径，质量约束 $dm/dR=4\pi R^2\epsilon$ 给出的有限分段和望远镜相消。取上确界得到[单端恒等式](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Ends.lean#L48)和[结合修正](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Ends.lean#L57)

$$
E_\sigma=\int y\epsilon\,dV_h,\qquad E_\sigma+\int(1-y)\epsilon\,dV_h=E_{\mathrm{prop}}.
\tag{89}
$$

这里星团分支满足 $0<y\le1$。加法写法即使在扩展非负实数中也有意义。第 27.2 节的普卢默型例给出 $a/(16G)$ 和正的结合修正。

**空间收敛。** 式（28）的非紧星团也满足新标定。局部对称增益始终有界，且 $Gm(R)/R\to0$。然而 $m(R)\to\infty$。由于各向同性，方向标定给出同一剖面，式（84）[仍发散](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Ends.lean#L74)。一个参照值沿时间固定不能控制任意多空间壳层的总和。

**正性。** 平直真空的所有局部方向读数经标定后均为零，即使附带一个有正对比度的测试记录。总变差非负来自所选拼接规则。严格正性还要求某个质量差非零。

**端点项。** 保持度规、钟、物质场和测量方案不变，单独在作用量中加入端点全差，不改变任何面片读数。因此也不改变式（84）。这个性质仍允许不同的整体规则对同一组读数作不同汇总。

---

## 40　修复同一宇宙两次膨胀的反例

取闭合圆空间的度规，$t$ 为固有时间，$a>0$，$v=\dot a$。以极角 $\chi$ 标记嵌套球。

$$
ds^2=-dt^2+a^2(d\chi^2+\sin^2\chi\,d\Omega^2),\qquad R=a\sin\chi .
$$

两法向的角向读数是 $x=v\sin\chi,\ y=\cos\chi$。内禀归一化曲率为一，且没有剪切。代入式（70）或式（78）均得

$$
m(\chi)=M\sin^3\chi,\qquad M=\frac a{2G}(1+v^2),\qquad E_{\mathrm{round}}=2M .
\tag{90}
$$

从北极至赤道单调增加，再减至南极的零。式（84）因此[计入两个半球](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ClosedTotal.lean#L53)。两个端点的有符号差则为零。

赤道的空间法向变化率为零，只需传回 $s=S_v$。由式（58）得到

$$
E_{\mathrm{round}}=\frac{a i}{Gs},\qquad \frac{E_t}{E_r}=\frac{a_t}{a_r}\frac{s_r}{s_t}=\frac{a_t(1+v_t^2)}{a_r(1+v_r^2)} .
\tag{91}
$$

**命题 24（区分原来的两个事件）。** 第 30 节同一解两次满足 $a=1$，速度分别为 $1/32$ 和 $3/32$。正参照相同，故

$$
\frac{s_0}{i}=\frac{1024}{1025},\quad\frac{s_\pi}{i}=\frac{1024}{1033},\quad E_\pi-E_0=\frac{1}{128G}.
\tag{92}
$$

两项之和不变，单独的对称增益严格下降。式（91）复原原反例的[质量差](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Returned.lean#L65)。若所有时刻尺度不变，速度为零，则 $E_{\mathrm{round}}=a/G$ 恒定。

式（92）中的小差值可以直接用有理数复核。两次速度的平方之差是 $(9-1)/1024$。其中一半进入赤道质量差，两半球相加恢复全部差值。

---

### 40.1　不输入后期速度的预报

式（91）涉及当下的仪器耦合。第 29 节的闭合无碰撞模型允许进一步预报。用早期各组观测权重 $N_{j,r}$、粒子静质量 $m_j$ 及早期物理动量确定的 $k_j$，定义

$$
F_r(b)=\frac{2}{3\pi}\sum_j N_{j,r}\sqrt{m_j^2+k_j^2/b^2}\qquad(b>0).
\tag{93}
$$

**定理 25（从轨迹到读数）。** 在第 29 节的自由轨迹、标签一一跟踪、统计权重随轨迹固定和两时刻爱因斯坦法向约束下，假设探测满足式（61）。对膨胀端点 $a_t\ge a_r$，有

$$
s_t=\frac{a_t i}{2G F_r(a_t)},\qquad v_t^2=\frac{2G F_r(a_t)}{a_t}-1,\qquad E_t=2F_r(a_t).
\tag{94}
$$

**证明。** 沿径向标架中的自由运动方程，$a^2(\varepsilon_j^2-m_j^2)$ 的导数为零。故瞬时能量由式（93）的根式给出。配对跟踪使两时刻的计数和相等。两步都不需要假设粒子能量不变。

法向约束及式（48）给出 $M_t=F_r(a_t)$。联立式（90）和（91）得式（94）。令 $\lambda=a_t/a_r$。因 $\lambda^{-1}M_r\le M_t\le M_r$ 且 $s_t\le i$，

$$
\lambda s_r\le s_t\le\lambda^2s_r,\qquad \lambda\le 1+v_r^2 .
\tag{95}
$$

[完整证明](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Prediction.lean#L29)只从早期谱和给定后期尺度计算右端。速率的正负仍需额外观测。

---

### 40.2　可达到的尺度必须满足什么

固定早期谱。定义 $c=1+v_r^2$，并令 $\Delta(b)=2G F_r(b)-b$。判定某个尺度是否允许实速率，只需检查这个一元函数的符号。

**定理 26（尺度上界）。** 正半轴上有唯一 $b_*$ 满足 $\Delta(b_*)=0$，并且

$$
a_r\sqrt c\le b_*\le a_r c,\quad \exists v\in\mathbb R:\ b(1+v^2)=2GF_r(b)\quad\Longleftrightarrow\quad b\le b_* .
\tag{96}
$$

**证明。** 式（93）的每项非增，故余量连续严格递减。将式（48）的两界应用在区间两端，前端余量非负，后端非正。由介值定理与单调性得唯一零点。余量非负时取 $v=\sqrt{\Delta(b)/b}$ 即可。[证毕。](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Gate.lean#L70)

![图 10　初值 c = 4。曲线为对称读数占比。无质量粒子、中间动量及静尘埃在不同尺度触及一。](figures/gate.svg)

*图 10　初值 c = 4。曲线为对称读数占比。无质量粒子、中间动量及静尘埃在不同尺度触及一。*

图 10 的中间组在参考时刻的动量大小等于静质量。零点处速率为零。场约束只判定允许的状态，不能保证真实轨迹会到达该点或在那里反弹。

---

## 41　体积变化率仍会遗漏剪切

现在把反例的输入进一步加强。允许观察者知道某一时刻的全部内禀度规、整体尺度和速度，甚至知道每个空间点相对于该时刻的完整体积元历史。以下给出同一含引力解中的两个事件。

在 $\mathbb R\times S^3$ 上取同步球对称度规，取 $0<\epsilon\le1/200$。此处 $\epsilon$ 是扰动振幅。

$$
ds^2=-dt^2+X^2d\chi^2+R^2d\Omega^2,\qquad 0\le\chi\le\pi .
\tag{97}
$$

把参考尺度及时间单位取为一。令

$$
a=1+\epsilon\sin(2t),\quad f=\epsilon\sin t,\quad w=1+f\sin^2\chi,\quad X=a/w^2,\quad R=aw\sin\chi .
\tag{98}
$$

由于 $a,w\ge1-\epsilon>0$，径向系数始终为正，内点的面积半径也为正。关键在于局部体积元完全消除了形变因子。

$$
X R^2=a^3\sin^2\chi,\qquad dV(t+\pi)=dV(t).
\tag{99}
$$

时刻 $0,\pi$ 具有相同的整个内禀度规，体积尺度和速率均为 $a=1,\ \dot a=2\epsilon>0$。但 $\dot f$ 反号。沿球面标尺观测到

$$
U=\dot R=(\dot a w+a\dot f\sin^2\chi)\sin\chi,\quad Q=\frac{R_\chi}{X}=w^2(1+3f\sin^2\chi)\cos\chi .
\tag{100}
$$

在赤道分别得到 $U=3\epsilon$ 和 $U=\epsilon$。这里剪切指三维膨胀的径向与角向差异。每个对称球内部的两个切向变化率仍相等。

---

### 41.1　同体积历史下的能量差

由式（72），两个事件的质量剖面为

$$
m_\pm(\chi)=\frac{\sin^3\chi}{2G}\left[1+\epsilon^2(2\pm\sin^2\chi)^2\right].
\tag{101}
$$

上号对应零时刻。令 $z=\sin\chi$，在 $0\le z\le1$ 内对 $2Gm_\pm$ 求导得

$$
z^2\big[3+\epsilon^2(2\pm z^2)(6\pm7z^2)\big]\ge0 .
$$

故各剖面到赤道单调增加，再单调减至零。将式（84）应用于这族球面，得到

$$
E_0=\frac{1+9\epsilon^2}{G},\qquad E_\pi=\frac{1+\epsilon^2}{G},\qquad E_0-E_\pi=\frac{8\epsilon^2}{G}.
\tag{102}
$$

![图 11　两条重合的体积记录与分离的质量。右侧扣除静止项并除以振幅平方，以显示精确差异。](figures/shear.svg)

*图 11　两条重合的体积记录与分离的质量。右侧扣除静止项并除以振幅平方，以显示精确差异。*

该结论对任意允许振幅成立。若要把体积记录补充为可用的观测，式（100）的两项就足以[恢复每个球面](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Shear.lean#L79)。

---

### 41.2　由度规计算物质源

要验证上述几何可作为引力系统，先直接算爱因斯坦张量，再构造一套满足物质场方程的局域模型。采用正交标架

$$
e_0=\partial_t,\quad e_1=X^{-1}\partial_\chi,\quad e_2=R^{-1}\partial_\theta,\quad e_3=(R\sin\theta)^{-1}\partial_\varphi.
$$

写 $\mathcal D=e_1$，$\alpha=\dot X/X$，$\beta=\dot R/R$，$h=Q/R$，并记

$$
K=\frac{1-Q^2}{R^2},\quad L=-\frac{\mathcal D Q}{R},\quad u=\frac{\ddot X}X,\quad v=\frac{\ddot R}R.
$$

例如 $[e_0,e_1]=-\alpha e_1$，$[e_1,e_2]=-he_2$。从标架对易子、无挠与度规相容性唯一确定[联络](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Chart.lean#L87)。对联络求方向导数时保留 $\mathcal D\alpha,\mathcal D\beta$。

以 $\widehat T=8\pi G T$ 记归一化应力张量。令 $\rho,j,p,q$ 分别为其 $00,01,11,22$ 分量。指标顺序为正交标架的两个下标。曲率缩并给出

$$
\rho=K+2L+2\alpha\beta+\beta^2,\qquad j=2[(\alpha-\beta)h-\mathcal D\beta],
\tag{103}
$$

$$
p=-K-\beta^2-2v,\qquad q=-L-\alpha\beta-u-v .
\tag{104}
$$

方位压力等于 $q$，其余独立分量为零。特别地，切向截面曲率是 $K+\beta^2$。式（80）从而给出式（101）所用的质量。

这里 $j$ 一般非零。它是[系统内部的动量密度分量](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Components.lean#L93)。把它预先设为零会错误地排除本例。

---

### 41.3　极点延拓与主能量条件

令 $z=\sin^2\chi$，$b=fz$，$P(b)=(1+b)^2(1+3b)$，$P_1(b)=5+7b+3b^2$。利用 $P-1=bP_1$ 消去 $K$ 中的极点分母，得到

$$
K=\frac{P^2-fP_1(P+1)}{a^2w^2},\qquad L=\frac{w[P-2f(1-z)P']}{a^2}.
\tag{105}
$$

同样 $j=-2\dot f\sin\chi\cos\chi(5+9b)/a$。写 $Z=\cos\chi$，则 $dZ=-\sin\chi\,d\chi$。[极点因式分解](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Poles.lean#L43)显示，$X^2-a^2w^2$ 及 $p-q$ 都含因子 $z$，而 $j$ 含因子 $\sin\chi$。

于是空间度规可写成光滑倍数的单位圆度规加上光滑倍数的 $dZ^2$。相同分解处理应力的各向异性部分和通量。剩余系数是光滑全局函数，分母只有非零的 $a,w$ 的幂。

对式（98）的参数范围，区间运算给出 $17/20\le K,L\le23/20$，$|\alpha|,|\beta|\le1/40$ 及 $|u|,|v|\le1/25$。代入式（103）与（104），并单独估计通量，得

$$
\rho\ge5/2,\qquad |j|\le1/10,\qquad -5/4\le p,q\le-3/4 .
\tag{106}
$$

把两个非零未来因果向量分别归一化为 $(1,\mathbf x)$ 和 $(1,\mathbf y)$。空间内积项的绝对值至多 $5/4$，两个通量项合计至多 $1/5$。故应力在这两个向量上的配对严格为正，满足[严格主能量检验](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Material.lean#L51)。

---

### 41.4　显式的局域物质模型

只指定一个爱因斯坦张量，尚未说明它由什么物质产生。为此取四个局部场坐标组成映射 $\phi$，其靶空间是 $\mathbb R\times S^3$ 的一个内部副本。以下构造是针对这一族解反求的模型。

在靶空间预先固定式（97）至（104）的函数，把那里的度规和归一化应力记为 $g_0,\widehat T_0$。取靶度规 $M$ 和势 $V$ 为

$$
M=\widehat T_0+2g_0,\qquad V=\frac{\rho-p-2q}{2}-2 .
\tag{107}
$$

由式（106），时间方向的系数至少为 $1/2$，空间方向至少为 $3/4$，混合项满足 $2|jtx|\le(t^2+x^2)/10$。故 $M$ 正定，$V>0$。考虑物质拉格朗日量

$$
8\pi G\mathcal L_m=-\tfrac12g^{\mu\nu}M_{ab}(\phi)\partial_\mu\phi^a\partial_\nu\phi^b-V(\phi).
\tag{108}
$$

在恒等映射解上令 $g=g_0$。由于 $\tfrac12\mathrm{tr}_g M+V=2$，变分应力恰为 $M-2g=\widehat T_0$。这个[代数等式](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Divergence.lean#L58)在任意标架下均成立。

物质耦合依赖场值。变分时固定靶函数，允许时空度规和场独立变化。因而模型没有外部调速器。反求构造并不说明自然界一定存在这种物质，也未建立解的稳定性。

---

### 41.5　直接检验场方程

将式（108）的欧拉方程的靶指标降低。在恒等映射上，两个联络之差的迹减去势梯度，可用时空协变导数写为

$$
\mathcal E_a=g^{bc}\big(\nabla_b M_{ca}+\nabla_c M_{ba}-\nabla_a M_{bc}\big)/2-\partial_a V .
$$

逐项代入式（107），角向两式消失。其余两式为

$$
\mathcal E_0=-\dot\rho+\mathcal D j+2hj-\alpha(\rho+p)-2\beta(\rho+q),
\tag{109}
$$

$$
\mathcal E_1=-\dot j+\mathcal D p-2(\alpha+\beta)j+2h(p-q).
\tag{110}
$$

将式（98）至（105）求导，利用 $[\partial_t,\mathcal D]=-\alpha\mathcal D$，两个右端恒为零。Lean 对实际函数求导，检查[两个抵消式](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Equations.lean#L27)和[降指标后的场方程](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Euler.lean#L60)。另由独立程序在坐标基内重算同一组方程。这里没有把应力散度为零作为输入。

### 41.6　不可辨识结论

**定理 27（同一历史的剪切反例）。** 对式（97）的球面扫描，任何仅用守恒标签、当前空间度规、体积尺度与其速度的预测值 $b_t$，至少在一次观察上有下列误差

$$
\max\{|b_0-E_0|,|b_\pi-E_\pi|\}\ge4\epsilon^2/G .
\tag{111}
$$

**证明。** 两次输入相同，故输出相同。将式（102）与[三角不等式](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Shear.lean#L65)结合即可。由式（99），加入按相对时间标记的完整体积历史也不改变两次输入相等的事实。

---

## 42　同一圆宇宙上的不同扫描

即使所有局部标定都固定，式（84）能否与选择哪一族二面无关？在第 40 节的同一张圆切片上，各向同性使所有切向空间二平面的时空截面曲率均为 $(1+v^2)/a^2$。由式（80）得

$$
m_{\mathrm{sec}}=M\left(\frac A{4\pi a^2}\right)^{3/2},\qquad M=\frac{a(1+v^2)}{2G}.
\tag{112}
$$

因此只需研究面积随扫描次序的变化。记极角为 $\chi$，取 $u=\cos\theta$。令扫描参数为 $r\in[0,\pi]$。将标准球族改成下列径向图形

$$
\chi(r,u)=r+\tfrac12\sin r\,\sin(\omega u).
\tag{113}
$$

固定方向时，$\partial_r\chi\ge1/2$，两端点仍为 $0,\pi$。每个方向都恰走过一次。每张正则叶面都是光滑嵌入的二球面。函数 $u$ 是单位二球面上的高度，在极点也光滑。

### 42.1　直接计算面积

对固定的 $r$，记 $s=\sin\chi$。诱导度规除以 $a^2$ 后的两个对角元为 $\chi_u^2+s^2/(1-u^2)$ 和 $s^2(1-u^2)$，非对角元为零。故[面积比](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Corrugation.lean#L48)为

$$
B_\omega(r)=\frac A{4\pi a^2}=\frac12\int_{-1}^1 s\sqrt{s^2+(1-u^2)\chi_u^2}\,du .
\tag{114}
$$

无形变时 $B_0(r)=\sin^2 r$。所有频率下两个端点面积均为零。给定频率后，式（114）的积分核连续延伸到参数矩形边界。

---

### 42.2　从相同极点出发的无界差异

**定理 28（扫描依赖）。** 在同一张圆切片上，即使只用拓扑二球面，并固定两个中心，式（84）对不同扫描族无共同有限上界。对 $\omega\ge64$ 有

$$
B_\omega(\pi/2)\ge\frac{\omega}{32},\qquad E_\omega\ge 2M\frac{\omega}{32}>E_0=2M .
\tag{115}
$$

**证明。** 在中间叶面上 $s\ge1/2$。式（114）中根号前后乘积至少为 $\omega\sqrt{1-u^2}|\cos(\omega u)|/4$，进而至少为 $\omega(\cos^2(\omega u)-u^2)/4$。括号的积分为

$$
\frac13+\frac{\sin(2\omega)}{2\omega}\ge\frac14 .
$$

计入式（114）的系数。再取起点、中间、终点的三点剖分，式（112）给出[总量下界](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Width.lean#L66)。

![图 12　同一圆空间内的两组扫描。左图为极角随高度的变化，右图给出扫描途中的归一化面积。](figures/sweep.svg)

*图 12　同一圆空间内的两组扫描。左图为极角随高度的变化，右图给出扫描途中的归一化面积。*

这说明改变路径的形状与仅仅改变路径标签不同。一个个有限的面读数，不能保证对所有扫描取上确界仍有限。

---

### 42.3　取下确界能消除多少歧义

考虑一组两端面积为零的球面扫描。若其中有标准圆球扫描，且每条扫描至少有一张面积达到 $4\pi a^2$ 的叶面，称其通过面积检验。这个条件只涉及几何，不涉及质量。

**命题 29（在一类扫描上择小）。** 对通过面积检验的类，式（112）的最小总变差满足

$$
E_*=\frac{a(1+v^2)}G=\frac{a i}{G S_v}.
\tag{116}
$$

**证明。** 经过该叶面时质量至少为 $M$。用三点剖分得每条路径的总变差至少为 $2M$。圆球路径由式（90）取到此值。最后应用式（91）。这是一个[关于面积的充分判据](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Selection.lean#L25)。

取式（113）中 $\omega=0$ 及全部 $\omega\ge64$ 的路径。由式（115）直接验证[每条路径都通过检验](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Selection.lean#L46)。因此该类的下确界有限且取到，上确界却无穷大。此类上的[粒子预报](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Prediction.lean#L29)仍是式（94）。

### 42.4　不能从这个例子推出什么

面积检验不是对任意空间的假设。式（116）没有断言每个拓扑都存在上述路径族，也不把路径极小化与参考等距嵌入的优化 [33] 等同。

不同路径可以采用不同标架，法向重标不改变局部结果。若直接更换曲面，面积和被取样的截面曲率都可能改变。这是两类不同的选择。

---

## 43　量子变化率的两种实验

把变化率当作算符时，直接用其均值替换式（56）的输入会丢掉涨落。以下区分在同一份制备上作用的速率，和由独立副本提供的乘子。两种情况下总量都能保持，分量可以完全不同。

### 43.1　作用在同一个读数上的速率

设 $X$ 是读数空间上的实线性算子。以倍率 $\lambda$ 将对照臂限制在图子空间。自伴速率 $V$ 的一种实现是[约旦乘积](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumRate.lean#L34)

$$
W_\lambda=\{(A,\lambda XA)\},\qquad X A=(VA+AV)/2.
\tag{117}
$$

用式（55）的两种优化，把模板集合改为 $W_\lambda$。若图闭，在希尔伯特实现中它是相应正交反射的不动空间。一般情形用原图上的上确界和下确界，分解仍然成立。

**定理 30（图空间守恒）。** 满足切片条件时，任意两组速率算子及倍率的两项之和相同。特别地，两次[幺正变换](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumRate.lean#L41)可以使用不对易的速率算子。

**证明。** 定理 15 中对剩余增益的平移论证适用于任意加法子群。式（62）给出总量的切片独立性。取稠密线性实现 $j$，使 $Q(A)=\|jA\|^2$、$L(A)=\langle d,jA\rangle$，于是 $I=\|d\|^2/2$。配方得

$$
O_\lambda=\frac12\inf_A\left\{\|d-jA\|^2+\lambda^2\|j(XA)\|^2\right\}.
\tag{118}
$$

---

### 43.2　恢复哪一种二阶矩

设存在有界算子 $T$ 满足 $TjA=j(XA)$。这要求速率在按代价零空间取商后仍有定义。记 $M_T=\|Td\|^2/2$ 及 $q_T(\lambda)=O_\lambda/\lambda^2$。

**定理 31（分辨率界）。** 对 $\lambda\ne0$，有

$$
\frac{M_T}{1+\lambda^2\|T\|^2}\le q_T(\lambda)\le M_T,\qquad \lim_{\lambda\to0}q_T(\lambda)=M_T .
\tag{119}
$$

**证明。** 在式（118）中用稠密性逼近 $d$ 即得上界。由三角不等式和两项柯西不等式，

$$
\lambda^2\|Td\|^2\le(1+\lambda^2\|T\|^2)\big(\|d-jA\|^2+\lambda^2\|j(XA)\|^2\big).
$$

取下确界即得另一界。这里测到的二阶矩由制备对比向量 $d$ 加权。

### 43.3　没有统一算子范数时

若 $d=jb$，且存在向量 $h$ 使 $\langle jXb,jXA\rangle=\langle h,jA\rangle$ 对定义域上全部读数成立，令 $M=\|jXb\|^2/2$。则有另一对[有限倍率界](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Domain.lean#L35)

$$
M-\lambda^2\|h\|^2/2\le q_X(\lambda)\le M .
\tag{120}
$$

上界用 $A=b$。下界由以下恒等式得到，右边为两个非负项之和。

$$
\|d-jA\|^2+\lambda^2\|jXA\|^2-2\lambda^2M+\lambda^4\|h\|^2
$$

$$
=\|d-jA-\lambda^2h\|^2+\lambda^2\|jXb-jXA\|^2 .
$$

并非所有无界速率都满足该[定义域条件](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Domain.lean#L25)。

---

### 43.4　对比加权的曲面读数

面积半径先取经典值。对式（70）的标定作一项独立延拓。要求两个希尔伯特空间输入的响应为 $F(0,0)+B(u,v)$，其中 $B$ 对称双线性。同向同幅试验与标量试验匹配，即

$$
F(0,0)+B(w,w)=F(\|w\|/\|d\|,\|w\|/\|d\|).
$$

当 $i=I>0$ 时，取和与差作[极化](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Polarization.lean#L49)，唯一得到

$$
B(u,v)=\frac R{2G}\frac{\langle u,v\rangle}{\|d\|^2}.
$$

若 $T,W$ 分别作用在时间和空间两路，令 $u=Td+Wd,\ v=Td-Wd$。交叉项相消，故

$$
m_d=\frac R{2G}\left(1+\frac{M_T-M_W}{i}\right)=\lim_{\lambda\to0}\widehat m_\lambda .
\tag{121}
$$

这里 $\widehat m_\lambda$ 用式（119）中的可测统计量 $q_T,q_W$ 分别替换两个极限。令 $b=R\lambda^2/(2Gi)$，由两组界相减，得到[确定性区间](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumSurface.lean#L43)

$$
\widehat m_\lambda-b\|W\|^2 q_W\le m_d\le\widehat m_\lambda+b\|T\|^2 q_T .
\tag{122}
$$

区间只控制有限倍率引起的偏差，尚未计入有限样本的统计误差。若制备对比在速率作用下恰落入零空间，即使原态的速率二阶矩很大，这一路也可能没有响应。

---

### 43.5　独立副本与两能级盲点

另取独立的速率样本 $V$，只把对照臂的读数乘以它。记 $m=\mathbb E(V^2)$。二次代价满足[因子分解](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Independent.lean#L24)

$$
\mathbb E\, Q(VB)=mQ(B).
$$

在此实验中信号臂的增益不变，对照代价等效于把倍率改成 $\sqrt m\,\lambda$。再次独立优化两项即得

$$
S_\lambda=\frac I{1+\lambda^2m},\qquad O_\lambda=I-S_\lambda,\qquad m=\frac{i/S_\lambda-1}{\lambda^2}.
\tag{123}
$$

最后一步需要 $\lambda\ne0$ 和传递过来的 $i=I>0$。即使 $V$ 均值为零，此读数也能测得涨落。

**命题 32（两能级反例）。** 用泡利矩阵 $Z$ 的两本征态作制备，取速率 $X$。因 $XZ+ZX=0$，同一样本的图空间包含完美模板 $(Z,0)$。故其剩余信息恒为零。独立副本测得 $X^2=1$。

![图 13　两种实验的称序总量均为二分之一。倍率为一时，对称读数分别是二分之一和四分之一。](figures/spinrate.svg)

*图 13　两种实验的称序总量均为二分之一。倍率为一时，对称读数分别是二分之一和四分之一。*

两实验的差异已由[显式复矩阵](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Contrast.lean#L89)验证。

---

### 43.6　半径也有涨落时的算符次序

取正半径观测量 $B^*B$，并把滤波操作 $B$ 本身列为标定资料。先实施滤波，再测速率。对归一化态 $\omega$ 记

$$
b=\omega(B^*B)>0,\qquad m(V)=\frac{\omega((VB)^*(VB))}{b}\ge0 .
\tag{124}
$$

这是独立对照代价所用的二阶矩。量子模型中把对照样本与信号样本独立制备，使代价按式（123）因子分解。独立性是一项实验条件，不能由孤立性推出。

**定理 33（先测半径的标定）。** 零方向的混合项采用对称乘积。取自伴时间与空间速率 $U,V$，以式（124）逐项标定，得到

$$
\frac b{2G}[1+m(U)-m(V)]=\frac{\omega(B^*(1+U^2-V^2)B)}{2G}.
\tag{125}
$$

**证明。** 即使 $UV\ne VU$，$(U+V)(U-V)$ 与倒序乘积的平均仍为 $U^2-V^2$。通过定理 18 固定常数项和系数。两个二阶矩均可从独立副本上的对称增益[精确反演](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumProbe.lean#L67)。

### 43.7　改变次序会改变结果

取 $\rho=(1+Z/2)/2$，$B=2+Z$，$V=X$。式（124）的分子为 $7$。若交换顺序，$\mathrm{tr}(\rho X B^2 X)=3$。[这两个数](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Ordering.lean#L32)相差四。物理次序的选择有可观测后果，因此本文没有从称序守恒中宣称得到唯一的量子排序。

---

### 43.8　六个算符的重建与静态推论

用自伴三元组 $Y,Z$ 表示两组方向速率。另测无量纲内禀曲率 $\hat k$。约定在式（79）的三条基轴上分别使用式（124）的对称二阶矩，内禀项线性取平均。这一延拓不要求六个分量有联合谱。

$$
\mathcal Q(Y)=Y_0^2-Y_1^2-Y_2^2,\qquad \bar k=\omega(B^*\hat kB)/b .
$$

记同一非零实验倍率下两组三个对称读数为 $s,c$。用式（81）及式（123）按分量解码，得到[有序矩公式](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumShape.lean#L102)

$$
m=\frac b{2G}\left[\bar k+\frac{d_i(s)-d_i(c)}{\lambda^2}\right]=\frac{\omega\big(B^*(\hat k+\mathcal Q(Y)-\mathcal Q(Z))B\big)}{2G}.
\tag{126}
$$

记方括号为 $\Xi$。于是有[尺度关系](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumHistory.lean#L93)

$$
m_t-\frac{b_t}{b_r}m_r=\frac{b_t}{2G}(\Xi_t-\Xi_r).
$$

**定理 34（量子静态推论）。** 在共同历史代数中，用全体方向的长度观测量分辨空间记录。滤波、内禀与空间支路为该记录的固定函数。时间支路由记录和导数确定，导数为零时输出零。若每个长度观测量本身固定且满足切片条件，式（126）在各处恒定，沿有序读数的总变差及固定类的下确界也恒定。

**证明。** 分辨性给出记录相同。求导后时间支路为零。传递参照使六路[原始统计](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumHistory.lean#L56)相同。代入式（126），再逐面[合并](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumHistory.lean#L75)。

若只知道每个长度的均值恒定，长度分布的高阶矩仍可变化。非对易滤波还需要规定次序。因而本定理的静态条件施加于物理观测量本身。它比若干宏观均值不变更强。

---

## 44　独立的物理起点：切片能区分历史吗

式（61）是逼近条件，定理 17 说明它与一种全称的守恒律有密切联系。能否改从一个不涉及预测、损失或能量的物理问题出发？只考察两次制备能否被区分，就能得到答案。

### 44.1　历史态可辨识原理

取包含相互作用和引力观测的历史代数 $\mathfrak A$，切片代数为 $\mathfrak B$，仍用保单位的星同态 $j$ 比较。下文的 $X$ 和 $B$ 分别取遍两个代数的自伴元。

**物理假说。** 对孤立系统的每一张完整切片，任意两个物理历史态若在切片上的全部有界实验中均不可区分，则它们在整段历史上的全部有界实验中也不可区分。对两态 $p,q$，写成

$$
[\,\forall B,\ p(jB)=q(jB)\,]\quad\Longrightarrow\quad[\,\forall X,\ p(X)=q(X)\,].
\tag{127}
$$

这是假设完整数据决定历史的概率律。相关函数也在检验之列。逐点均值相等通常不够。它没有要求时刻之间的可观测量由同一个群变换联系。

**定理 35（有界代数上的等价）。** 对带单位的 $C^*$ 代数及其全体态，式（127）与定理 17 的甲、乙、丙等价。它还推出对每个 $X$ 和 $\delta>0$ 都存在同一个 $B$，使

$$
p((X-jB)^2)<\delta\qquad\text{for every state }p.
\tag{128}
$$

式（66）中，逼近读数可以依赖态。式（128）把量词交换了。以下证明这一[更强的结论](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/CStarScope.lean#L31)。

这里必须先给出独立的历史代数。若先把历史定义成“切片可以读出的全部东西”，式（127）就不会失败，也失去检验意义。可预先指定的实验包括相隔两个时刻的相关测量。

---

### 44.2　有界的是读数，空间大小不限

在实向量空间 $V=\mathfrak A_{\mathrm{sa}}$ 内，记单位为 $e$。定义正锥 $C$。若对每个态 $p$ 和每个滤波元 $Z$ 都有 $p(Z^*XZ)\ge0$，就称 $X\in C$。定义双侧界

$$
W(X,s)\quad\Longleftrightarrow\quad se+X\in C,\quad se-X\in C .
\tag{129}
$$

只需每个自伴读数都有一个有限界。在带单位的 $C^*$ 代数中取 $s=\|X\|$ 即可。由连续函数演算，$se\pm X$ 都能写成正平方 $Y^*Y$，滤波后仍为正。Lean [直接调用该演算](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/CStarScope.lean#L18)。

可以用有界函数探测无界场。对无界算符的完整恢复还要规定谱与定义域。式（129）不要求宇宙体积、壳层数或总能量有限。

若 $s>0$ 且式（129）成立，用 $se-X$ 和 $se+X$ 分别作滤波。因 $X$ 与其自身的多项式可交换，将两次非负读数相加得到

$$
0\le p\big((se-X)(se+X)(se-X)+(se+X)(se-X)(se+X)\big)
$$

$$
=2s\,[s^2-p(X^2)] .
$$

再由 $p((X-p(X)e)^2)\ge0$，得到[统一界](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Dispersion.lean#L17)和[方差界](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Dispersion.lean#L57)

$$
p(X)^2\le p(X^2)\le s^2 .
\tag{130}
$$

这一步不需要迹态。对非交换观测，上式仍然成立。

采用所有滤波元，是为了保证对读数施加任意新滤波后仍可使用同一判断。取滤波元为单位即得普通的期望非负性。若实验只允许一种指定滤波，便不能直接照搬这个锥上的延拓论证。

---

### 44.3　一次不能逼近，能找到哪一对态

**定理 36（极小极大见证）。** 设每个自伴读数都满足某个式（129）的有限界。固定 $X$ 和 $r>0$，以下三种情况[等价](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Minimax.lean#L62)。

$$
\forall B,\ \exists p:\quad p((X-jB)^2)\ge r^2 .
\tag{131}
$$

$$
\exists p,q:\quad p(jB)=q(jB)\ \ (\forall B),\qquad p(X)-q(X)=2r .
\tag{132}
$$

$$
\exists m,\ \forall B:\quad m((X-jB)^2)\ge r^2 .
\tag{133}
$$

**证明。** 设式（131）成立。令 $U=j(\mathfrak B_{\mathrm{sa}})$。若 $u\in U$，由式（130），$W(X-u,s)$ 必有 $s\ge r$。否则把界放宽到零与 $r$ 之间仍与式（131）矛盾。

在 $V\times V$ 中记 $D=(e,e)$、$J(y)=(y,-y)$。从 $C\times C$ 构造正锥

$$
K=C\times C+\{J(u)+t[J(X)+rD]:u\in U,\ t\in\mathbb R\}.
\tag{134}
$$

若 $cD\in K$，改取子空间中的相反向量，就有 $(c+tr)e\pm(tX-u)\in C$。相加得 $c+tr\ge0$。若 $c<0$，必有 $t>0$。除以 $t$，得到 $W(X-u/t,r+c/t)$，与前段矛盾。

因此在对角直线上，$cD\mapsto c$ 为正。由有界性，每对读数加上足够大的共同常数就属于 $K$。应用里斯正延拓定理 [35]，得到正线性泛函 $f$，满足 $f(D)=1$。

注意此处的正锥允许含有直线。线性泛函在这些直线上必须为零。下一步正是利用这些等式，把一个泛函拆成两个都归一化、在切片上完全一致的态。

---

### 44.4　从正延拓到可观测的损失

式（134）的子空间及其相反向量同属正锥，故 $f$ 在此子空间为零。令

$$
p(y)=2f(0,y),\quad q(y)=2f(y,0),\qquad p(X)-q(X)=2r .
\tag{135}
$$

因为 $e\in U$，两态归一化。由正性及取自伴部分可将它们[延拓到代数](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/PairStates.lean#L20)。二者在 $U$ 上相等，式（132）得证。

令 $m=(p+q)/2$、$Y=X-jB$。由式（130）和两数平方和界，

$$
m(Y^2)\ge\frac{p(Y)^2+q(Y)^2}{2}\ge\frac{(p(Y)-q(Y))^2}{4}=r^2 .
$$

这给出式（133）。它显然推出式（131），定理 36 得证。

**证明定理 35。** 若式（128）失败，令 $r=\sqrt\delta$。式（131）给出违反式（127）的一对态。反之，若式（127）失败，交换这两个态使差为正，式（133）就否定式（66）。最后用定理 17。

**可测的见证。** 设 $W(X,L)$ 且 $L>0$。对式（132）的一对态，切片的标签信号为零。完整实验可取模板 $rX/L^2$。由式（53）和式（130）得到

$$
I_{\mathrm{history}}\ge\frac{r^2}{2L^2},\qquad I_{\mathrm{slice}}=0 .
\tag{136}
$$

这一[损失下界](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Visible.lean#L58)对任意两种速率都成立。

**可达的界。** 取只有两个结果的历史，观测值为 $L,-L$。两种制备各集中在一个结果上，切片只能读常数。此时 $r=L$，完整增益为 $1/2$，式（136）恰好取等号。

---

### 44.5　如何从局部演化检查可辨识性

式（127）不含待证的物理量。定理 35 同时说明，在这些代数上，它与全制备守恒同强。因此必须说明能够独立检验它的动力学依据。

**命题 37（逐层传播）。** 取一组历史观测 $X_{n,i}$。层号 $n=0,1,\ldots$ 可以同时覆盖所选切片的过去和未来。假定每个初层观测都来自切片。对于任意一层的每个输出，存在有限多个输入及一个固定函数，使所有态都满足

$$
p(X_{n+1,i})=F_{n,i}\big(p(X_{n,k_1}),\ldots,p(X_{n,k_m})\big).
\tag{137}
$$

再假定每个待测 $X$ 是这些读数的逐态期望极限，即存在一个与态无关的序列

$$
\lim_{j\to\infty}p(X_{n_j,i_j})=p(X)\qquad\text{for every state }p .
\tag{138}
$$

则式（127）成立。在定理 35 的范围内，全制备的称序守恒随之成立。

**证明。** 两态在初层相同。式（137）[逐层传递](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Propagation.lean#L38)此相等关系。式（138）的极限唯一性给出[历史态可辨识性](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Propagation.lean#L52)，再用定理 35。

每一层的更新函数可以不同。输入可以包含任意高阶相关函数。该条件适合有局部演化或收敛截断方案的模型。只给有限个矩的闭合近似，不能自动满足式（138）。

若可制备态只是全体态的一个子集，定理 36 构造出的见证未必可制备。此时可另按式（61）逐对检查。

例如在有限维量子系统中选自伴矩阵基，任意已知的逐步幺正变换都给出基系数的线性更新。所需基的期望值包括联合观测量。每步可用不同的矩阵，且可沿逆向逐步计算。

---

### 44.6　从历史态到含引力的整体读数

**定理 38（由可辨识性出发）。** 设物理历史由带单位的 $C^*$ 代数及其态描述，每张比较切片满足式（127）。选取两个在某个自伴读数上可区分的历史态 $p,q$。对任意时刻和任意倍率设置，

$$
S_{x,t}+O_{x,t}=S_{y,u}+O_{y,u}=i>0 .
\tag{139}
$$

在第 38、39 节的局部标定和扫描规则下，经典几何满足式（86）至（88）中相应的静态结论和运动关系。采用第 43.6 至 43.8 节的独立几何副本、正滤波权重和非零倍率时，量子读数满足式（126）及其后两项结论。

**证明。** 定理 35 和定理 15 给出式（139）的等号。取能区分两态的 $X$，选取正界 $L$。用式（136）第一项的同一模板，把 $r$ 换为期望差的一半，得严格正的[预测增益](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Anchor.lean#L23)。若两态相同则全为零。

对经典几何，两次标定只需满足同一组独立试验。式（128）允许在汇总态下逼近读数，式（139）提供反演分母。应用定理 23，得到[静态定理](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L46)和[非静态变化界](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L56)。

量子分支保留原来的滤波次序。用同一参照逐项反演独立副本的二阶矩，再应用定理 34，得到[静态整体结论](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L75)和[运动余项](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L87)。

这个正数来自标签制备，保证仪器有参照。它不推出质量严格为正，亦不保证整体汇总有限。

**逻辑检验。** 只保留式（127），改变引力标定或分段记账规则，式（139）不动而能量可以改变。因此，本文证明的是由可辨识性、静态几何和独立标定共同产生的推论。

---

## 45　保持形状的伸缩定律

第 41 节说明，仅测体积变化率时会遗漏剪切。本节给出形状保持不变时的精确公式。参考空间可以有非均匀的截面曲率，各层也不必是圆球。

### 45.1　从标尺变化到两个几何系数

取固定的空间标记和法向固有时间 $\tau$。用带长度单位的参考度规 $h_0$，令比例 $a$ 无量纲。这个约定下，第 40 节的物理半径为参考半径乘以 $a$。

$$
h_\tau=a(\tau)^2h_0,\quad a>0,\quad v=\frac{da}{d\tau},\quad R=aR_0,\quad R\,\partial_\tau\log(a\ell_0)=R_0v .
\tag{140}
$$

沿同一曲面，归一化面积测度不变。高斯曲率除以 $a^2$，向外形算符除以 $a$，故无量纲的 $k,Z$ 不变。由式（140）每个切向标尺给出同一个[时间速率](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ScaledSurface.lean#L22)，于是 $Y=R_0 v\,\mathbf 1$。

设 $\langle\cdot\rangle_0$ 为参考面平均。式（82）给出两个独立于时刻的系数

$$
A=\frac{R_0}{2G}\langle k-\det Z\rangle_0,\qquad B=\frac{R_0^3}{2G},\qquad m=a(A+v^2 B).
\tag{141}
$$

这里 $A,B$ 是随曲面变化的剖面。第一项含参考空间的几何，第二项由变化率引入。式（141）可用先前的参照和当前六个对称增益[独立测得](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ScaledSurface.lean#L73)。

这个运动学条件比任意空间形变严格。并非任意给定的 $a(\tau)$ 与物质源都满足引力场方程。

---

### 45.2　有半径涨落时的同比例伸缩

沿用第 43.6 节的测量次序。为免与式（141）的系数混淆，记参考滤波为 $F$，参考半径算符为 $L=F^*F$。固定内禀算符和空间方向三元组。把式（140）的测量规则延拓为

$$
F_a=\sqrt a\,F,\quad F_a^*F_a=aL,\qquad Y=(vL,0,0),\quad \mathcal Q(Y)=v^2L^2 .
\tag{142}
$$

这是指定的伸缩实验。仅有半径均值按比例变化，不能保证式（142）成立。假定同一独立几何态 $\omega$ 满足 $\omega(L)>0$。则 $b_a=a\,\omega(L)$，按式（126）得

$$
A=\frac{\omega(F^*(\hat k-\mathcal Q(Z))F)}{2G},\qquad B=\frac{\omega((LF)^*(LF))}{2G}\ge0 .
\tag{143}
$$

**推导。** 把平方根倍率从期望值两侧各提出一次。由线性和式（142），

$$
\omega(F_a^*(\hat k+\mathcal Q(Y)-\mathcal Q(Z))F_a)
$$

$$
=a\left[\omega(F^*(\hat k-\mathcal Q(Z))F)+v^2\omega(F^*L^2F)\right].
$$

所以仍有 $m=a(A+v^2B)$。无需将 $F$ 移过 $L$ 或任何方向观测。按式（123）用六个独立副本的对称增益，可以[恢复同一结果](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ScaledQuantum.lean#L88)。

取标量滤波 $F=\sqrt{R_0}\,\mathbf 1$，并以面积平均作态，就得到式（141）。一般情况下，$B$ 可与 $\omega(L)^3/(2G)$ 不同。

特别地，把滤波次序换成先乘以速率再施加滤波，会把式（143）中的 $LF$ 换成 $FL$。即使伸缩因子的幂次相同，预报的系数也可能不相等。

---

### 45.3　经典与量子实验的共同伸缩律

固定一族随动扫描。零端使用零系数。将式（141）或（143）的两组剖面记为 $A_\sigma,B_\sigma$。对实数 $q$ 定义

$$
H_\sigma(q)=\mathrm{Var}_\sigma(A_\sigma+qB_\sigma),\qquad H(q)=\inf_\sigma H_\sigma(q).
\tag{144}
$$

**定理 39（同比例伸缩）。** 在定理 38 的制备和标定条件下，分别使用式（140）或式（142）的几何，得到

$$
E_\sigma(\tau)=a(\tau)H_\sigma(v^2),\qquad E_*(\tau)=a(\tau)H(v^2).
\tag{145}
$$

**证明。** 对每个有限剖分，先将标定转成六路增益给出的质量。式（141）或（143）使常数 $a>0$ 从每个绝对值中提出。再取上确界及下确界。[经典](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoScales.lean#L33)和[量子](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoScales.lean#L47)两条证明均从可辨识性推出参照。

在两次速率绝对值相等的事件上有 $a_rE_*(t)=a_tE_*(r)$，包括膨胀后等速收缩。若所有方向固定，则 $v=0$ 且 $a$ 恒定，式（145）给出静态守恒。

逐路径对两个输入取凸组合，由三角不等式知 $H_\sigma$ [为凸函数](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Stretch.lean#L46)。下确界未必保留凸性。但设 $D=\sup_\sigma\mathrm{Var}_\sigma B_\sigma$，仍有[双边控制](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Stretch.lean#L59)

$$
H(p)\le H(q)+|p-q|D,\qquad H(q)\le H(p)+|p-q|D .
\tag{146}
$$

该式对扩展非负实数成立，约定零乘无穷等于零。

![图 14　式（147）后的三点例子。左图为三次归一化剖面，右图虚线为直接插值总量的误差来源。](figures/profiles.svg)

*图 14　式（147）后的三点例子。左图为三次归一化剖面，右图虚线为直接插值总量的误差来源。*

---

### 45.4　用两次读数预报第三次

式（145）中 $H$ 的形状取决于整个空间。只知道两次总量，通常不足以确定该函数。但是若保存有标签的逐面质量，第三次的检验就很直接。

**命题 40（两次标定）。** 在同一族模板上测得两次完整质量剖面 $m_1,m_2$。已知相应的尺度 $a_j$ 与 $q_j=v_j^2$，且 $q_1\ne q_2$。给出第三次的尺度与速度平方，就有

$$
m_3=\frac{a_3}{q_2-q_1}\left[(q_2-q_3)\frac{m_1}{a_1}+(q_3-q_1)\frac{m_2}{a_2}\right].
\tag{147}
$$

**证明。** 在每张曲面上，$m_j/a_j=A+q_jB$。把前两次代入式（147）。系数和为一，速度平方的加权和为 $q_3$。式（147）由此成立。对预报剖面施行同一总变差和路径选择，即得第三次的[整体结果](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ReadScale.lean#L55)。

这个预报不需要第三次的对称增益，也不需要把三次引力质量都当作输入。用新测的六路读数和同一参照可以独立复核。若不吻合，至少有一项前提失效，例如标记的面改变，或自由度出现额外的剪切。

**两个限制。** 式（147）在取绝对值及上确界之前使用。若 $|q_2-q_1|$ 很小，插值或外推容易受到实验误差影响。它也不从初始数据预报速度。若需预报速度大小，仍要引入第 40.1 节那样的动力学输入。

例如取两次速度平方为零和一，三点剖面系数为 $A=(0,-1,2)$、$B=(0,2,1)$。归一化总变差分别为四和三。速度平方为一半时，先插值得到 $(0,0,5/2)$，变差为 $5/2$，直接平均两个变差会误报 $7/2$。这里只检验剖面代数。

---

### 45.5　非紧空间中至多一个例外速度平方

固定一条扫描，省略下标。取任意两个不同的实数 $p,q$。以下结论不假设总量有限。

**定理 41（两次有限的判据）。** 对式（144）的单条扫描，

$$
H_\sigma(p),H_\sigma(q)<\infty\quad\Longleftrightarrow\quad\mathrm{Var}\,A,\mathrm{Var}\,B<\infty .
\tag{148}
$$

**证明。** 对任意实系数 $c$，由分段定义直接得到[齐次性](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Stretch.lean#L21)及[三角界](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Variation.lean#L98)

$$
\mathrm{Var}(cf)=|c|\,\mathrm{Var}(f),\qquad \mathrm{Var}(f+g)\le\mathrm{Var}(f)+\mathrm{Var}(g).
$$

若两次有限，取两条质量剖面的归一化差，得到 $(p-q)B$ 有限变差。因 $p\ne q$，所以 $B$ 有限变差，减回去又得 $A$ 有限变差。反向立刻成立，并给出所有有限实数输入的有限性。

若参考面积半径沿扫描无上界，则式（141）的 $B$ 无上界。固定起点比较两点，便知[其总变差无穷](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/FiniteSpeeds.lean#L32)。因此

$$
E_\sigma(t),E_\sigma(u)<\infty\quad\Longrightarrow\quad v_t^2=v_u^2 .
\tag{149}
$$

这里使用了两个时刻的尺度都严格为正。可有一个速度平方使两个无界项抵消。定理并未保证存在这个值。也不能用不同路径各自的有限性代替式（149）中的同一条路径。

因而空间无穷远处的收敛有额外的几何内容，在时间上传递同一条称序参照并不能消除它。

**实例。** 取曲率为负一的参考空间，标准球面半径 $r=\sinh\chi$。时间速率为 $rv$，外向速率的平方为 $1+r^2$。于是 $m=a(v^2-1)r^3/(2G)$。在 $v^2=1$ 时处处抵消，其余情形截断总变差随半径的三次方增长。

---

## 46　圆空间中连续体积扫描的总量

第 42.3 节的面积检验还能从包围体积的连续变化得到。以下给出所需几何估计的一种直接证明。它只需半体积处的锐界，无需使用球面等周不等式的完整形式 [36]。

### 46.1　随机测地线的面积界

取半径 $a$ 的三维圆球空间。光滑区域占体积分数 $z$，边界面积为 $A$。令 $P,Q$ 按归一化体积独立取样。测地距离为 $a\theta$，由极坐标体积元，夹角密度为 $2\sin^2\theta/\pi$。

给定夹角，初始切向量在单位二球面上均匀。沿最短大圆弧走过任意固定比例后，位置与单位切向量仍联合均匀。这是因为正交旋转对有向正交二标架传递，而沿大圆移动与旋转可交换。对径点是零测集。

故夹角均值和单位切向量对一个固定单位方向投影的绝对值均值分别是

$$
\frac2\pi\int_0^\pi\theta\sin^2\theta\,d\theta=\frac\pi2,\qquad \frac12\int_{-1}^1|u|\,du=\frac12 .
\tag{150}
$$

给定光滑函数 $f$，以最短弧上方向导数绝对值的积分控制端点差。先固定角度，再对位置和方向取平均，用式（150）和体积 $V=2\pi^2a^3$ 得

$$
\mathbb E|f(P)-f(Q)|\le\frac{\pi a}{4V}\int|\nabla f|\,dV .
\tag{151}
$$

此处使用紧致性和光滑性保证积分可交换。

---

### 46.2　从区域边界到最小扫描总量

在光滑紧致边界的管状邻域内，令 $s$ 为朝区域内部取正的符号距离。取平滑递增函数 $\eta$，在 $s\le-1$ 时取零，在 $s\ge1$ 时取一。对充分大的 $n$，取 $f_n=\eta(ns)$ 并向两侧常值延拓。

端点落在边界上的概率为零。支配收敛给出式（151）左端极限 $2z(1-z)$。梯度只分布在宽度 $2/n$ 的管内。以 $u=ns$ 换元，用平行曲面的面积在零处连续 [37]，得

$$
\int|\nabla f_n|\,dV=\int_{-1}^1\eta'(u)A(u/n)\,du\longrightarrow A .
$$

这里 $A(s)$ 为平行面面积。代入式（151）得到

$$
\frac A{4\pi a^2}\ge 4z(1-z).
\tag{152}
$$

**定理 42（圆空间的选择）。** 考察起终面积为零、包围体积分数连续地从零变到一、内部叶面为光滑区域边界的扫描。若指定类含标准圆球扫描，则

$$
E_*=\frac{a(1+\dot a^2)}{G}.
\tag{153}
$$

**证明。** 介值定理保证某一叶面分割一半体积。此处式（152）令归一化面积至少为一。应用命题 29。

Lean 验证[角度常数](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/CapArea.lean#L23)、[方向均值](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/CapArea.lean#L36)和[面积推论及极小化](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/CapArea.lean#L79)。下一节给出路径估计与极限的证明接口。

---

### 46.3　把随机弧线估计分成可复验的步骤

将长度除以球半径，记 $b=A/(4\pi a^2)$。对随机端点的区域指示函数记 $P_0,Q_0$。由两者取值为零或一，

$$
|Q_0-P_0|=P_0+Q_0-2P_0Q_0 .
$$

两者均值均为 $z$，独立取样使乘积均值为 $z^2$，故可[直接积分](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/EndpointLaw.lean#L35)。沿每条弧线的参数 $t\in[0,1]$ 记光滑近似读数为 $F_n(t)$。

设 $A_0(s)$ 为归一化平行面面积。令 $\nu$ 为密度 $\eta'$ 给出的概率测度，$r_n$ 为趋零的管宽参数。对每个固定的弧线参数，旋转不变性和换元给出的输入为

$$
g_n=\int A_0(r_n u)\,d\nu(u),\qquad \mathbb E|\partial_t F_n(t)|=\frac{\pi}{2}\,\frac12\,\frac2\pi\, g_n.
\tag{154}
$$

式中三项系数依次来自夹角均值、投影均值、单位面积与体积的归一化之比。给定式（154）的矩分解，对几乎每条弧用微积分基本定理，再[交换两次积分](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ArcTest.lean#L50)，得到

$$
\mathbb E|F_n(1)-F_n(0)|\le g_n/2.
$$

左端由有界收敛趋于 $2z(1-z)$。在固定的小管中面积有界且在零处连续，所以 $g_n\to b$。这给出式（152）。

Lean 从端点联合矩、沿弧导数、可积性、式（154）及上述局部收敛资料推出[面积下界](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ArcTest.lean#L80)。球面旋转测度、真实管状坐标和相应换元由正文论证。

为使极限论证可复核，弧线数据要求在几乎每条弧上处处可微、沿弧可积和导数绝对值联合可积。端点差的绝对值至多为一。光滑近似在每个固定管宽下满足这些条件，换序时无需对全部管宽给出同一个导数上界。

---

## 47　更换扫描能否消除剪切反例

定理 27 固定标准球面扫描。一个可能的反驳是，在每次观测中都允许选择代价最低的扫描，两个结果也许会重合。现在直接比较两个下确界。

仍用式（97）至（108）的同一闭合解和标记。每次比较的扫描类均含标准球面扫描。每条扫描从零面积到零面积，光滑内部叶面所包围的体积分数连续地由零变到一。两时刻的内禀度规都为单位圆三球面。

**定理 43（优化后的剪切反例）。** 对式（80）、（84）和（85）的标定，任意这样的扫描类都满足

$$
1+\tfrac54\epsilon^2\le GE_*(0)\le 1+9\epsilon^2,\qquad GE_*(\pi)=1+\epsilon^2.
\tag{155}
$$

即使把每个点的整段相对体积历史也告诉预测者，仍不能只凭守恒标签、当前内禀度规、体积尺度和速率写出这两个总量。任意这样的输出 $\widehat E$ 都满足

$$
\max\{|E_*(0)-\widehat E(0)|,|E_*(\pi)-\widehat E(\pi)|\}\ge\frac{\epsilon^2}{8G}.
\tag{156}
$$

**证明思路。** 第 46 节迫使每条扫描遇到一张平分体积的大面积曲面。第二个时刻的截面曲率处处有足够大的下界。第一个时刻却有曲率偏小的方向，直接取点态最小值不够。为此将同一曲面轻微压缩，再用一次面积界。

这一比较只改变辅助几何。它不要求第三次物理观测，也不要求极小路径存在。

---

### 47.1　任意切平面的两个时刻

在单位三球面上以 $x=\cos\chi$ 表示极向高度。取任意曲面上的正交单位切向量 $e_1,e_2$ 和空间单位法向量 $\nu$。令 $u=e_1(x)$、$v=e_2(x)$、$n=\nu(x)$。在四维欧氏空间把极轴单位向量沿位置和这三个方向展开，有

$$
x^2+u^2+v^2+n^2=1 .
$$

令 $k=1,-1$ 依次标记 $t=0,\pi$。这里的符号只标记两个事件。式（98）求导得到角向伸缩率 $\beta=\epsilon p$ 及径向伸缩率 $\alpha=\epsilon[p-3k(1-x^2)]$，其中 $p=2+k(1-x^2)$。

由于 $dx=-\sin\chi\,d\chi$，三维伸缩张量以及切向行列式可写为

$$
T=\epsilon(p h-3k\,dx\otimes dx),\qquad \det T_\parallel=\epsilon^2p\,[p-3k(u^2+v^2)].
\tag{157}
$$

这里 $h$ 是单位圆度规。写 $\eta=\epsilon^2$。由高斯方程，时空切向截面曲率是空间截面曲率一加上式（157）的行列式。令 $\mathcal K_\pm=1+\eta D_\pm$，则

$$
D_+=(3-x^2)(2x^2+3n^2),\qquad D_-=(1+x^2)(1+x^2+3u^2+3v^2).
\tag{158}
$$

所以有[两个方向界](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Compression.lean#L49)

$$
D_+\ge4x^2+6n^2,\qquad D_-\ge1 .
\tag{159}
$$

在赤道且切平面包含极向方向时，第一项可以为零。仅取全空间最小截面曲率无法证明式（155）。

更具体地，伸缩张量对径向的本征值是径向长度系数的对数导数，对垂直的两个方向则是角向标尺的对数导数。将径向投影乘以这两个本征值之差，得到式（157）的第二项。此写法在极点仍光滑，不需要为极点单独指定径向。

---

### 47.2　用极向压缩同时控制面积和体积

在四维欧氏空间，线性映射 $L$ 只把极向坐标乘以 $\sqrt{1-d}$，保留其余三个坐标。对单位位置向量 $P$ 定义

$$
d=\tfrac{13}{5}\eta,\quad H=|LP|^2=1-dx^2,\quad \Psi(P)=\frac{LP}{\sqrt H}.
\tag{160}
$$

因 $0<\epsilon\le 1/200$，有 $0<d<1/1000$。用逆线性映射再归一化即得逆映射，所以这给出整个圆三球面的微分同胚。

**面积与体积元。** 对切向量 $e_i$ 记 $a_i=e_i(x)$。将 $Le_i$ 投影到 $LP$ 的正交补并除以 $\sqrt H$。在任意正交标架上，因 $\langle LP,Le_i\rangle=-d\,x a_i$，得到

$$
\langle d\Psi(e_i),d\Psi(e_j)\rangle=\frac{\delta_{ij}}H-\frac{d\,a_i a_j}{H^2}.
\tag{161}
$$

取两个切向量，再取三个切向量。相应的格拉姆行列式开正平方根就是面积与体积的倍率。用式（157）之前的单位向量恒等式化简，得

$$
J=\frac{\sqrt{1-d+dn^2}}{H^{3/2}},\qquad W=\frac{\sqrt{1-d}}{H^2}\ge1-d.
\tag{162}
$$

因 $0<H\le1$ 且 $\sqrt{1-d}\ge1-d$，体积界立即成立。Lean 验证二阶、三阶行列式的展开，以及[体积下界](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Compression.lean#L62)。

可逐项核对。例如在切向二阶情形，原矩阵为单位阵的倍数减一个秩一项。其行列式为 $H^{-3}[H-d(u^2+v^2)]$。三阶时再减去法向投影，行列式是 $H^{-4}[H-d(u^2+v^2+n^2)]$。两者和式（162）的平方相同。

---

### 47.3　曲率与面积倍率的逐点比较

取 $z=d\,x^2$，有 $0\le z\le1/1000$。下列两个初等界保留足够的余量

$$
(1-z)^{-3/2}\le 1+\frac{20}{13}z,\qquad \sqrt{1-d+dn^2}\le1-\frac d2(1-n^2).
\tag{163}
$$

**验证。** 将第一项两边平方并清除正分母。用 $(1-z)^3\ge1-3z$，得到

$$
\left(1+\frac{20}{13}z\right)^2(1-z)^3\ge\left(1+\frac{40}{13}z\right)(1-3z)
$$

$$
=1+\frac{z(1-120z)}{13}\ge1.
$$

第二个界由平方根曲线在一处的切线给出。其右端不超过一。乘回式（162），得到

$$
J\le1-\tfrac{13}{10}\eta+\tfrac{13}{10}\eta n^2+4\eta x^2.
$$

选择式（160）的压缩幅度，是为了使最后一项恰好等于式（159）的高度项。法向项还留有余量。于是逐点有

$$
\mathcal K_+\ge J+\tfrac{13}{10}\eta,\qquad\mathcal K_-\ge1+\eta .
\tag{164}
$$

也就是说，第一时刻曲率偏低的面片恰好可以用一种统一压缩减小面积倍率。对整张曲面的估计还需要控制压缩后区域的体积。

系数的大小可以从两处检验。若压缩过小，第一项中的常数余量不能超过第二时刻的曲率增量。若压缩过大，正的高度项又未必能被式（159）控制。所选有理数同时满足两项要求，并给第 47.4 节的体积误差留下余量。

---

### 47.4　从半体积曲面到能量差

任取一条扫描。由介值定理选一张恰好平分体积的面 $\Sigma$。记其归一化面积为 $b$，压缩后的相应面积为 $b'$，包围的体积分数改为 $z'$。压缩是双射，对原来的两侧都可用式（162），故

$$
z'\ge(1-d)/2,\qquad 1-z'\ge(1-d)/2.
$$

对原曲面和像曲面分别使用式（152），得到[两个下界](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/HalfLeaf.lean#L81)

$$
b\ge1,\qquad b'\ge4z'(1-z')=1-(2z'-1)^2\ge1-d^2 .
\tag{165}
$$

以 $d\mu=dA/(4\pi)$ 积分。因 $b'=\int J\,d\mu$ 且 $d^2\le\eta/20$，式（164）给出

$$
\int\mathcal K_+\,d\mu\ge b'+\tfrac{13}{10}\eta b\ge1+\tfrac54\eta,\quad \int\mathcal K_-\,d\mu\ge1+\eta .
\tag{166}
$$

由式（80），$2Gm_\pm=\sqrt b\int\mathcal K_\pm\,d\mu$。起点、该面和终点的三点剖分使整条扫描的总量至少为此处质量的两倍。这对每条扫描都成立，故对下确界也成立。

标准球面扫描给出式（102）的两个上界。第二个与下界相等。于是式（155）成立。所列预测输入由式（98）和（99）相同，应用三角不等式得式（156），[定理 43 得证](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Separated.lean#L72)。

![图 15　优化后首个总量的上下界与第二个总量的确值。右图放大界间距离，线段表示证明范围。](figures/minimized.svg)

*图 15　优化后首个总量的上下界与第二个总量的确值。右图放大界间距离，线段表示证明范围。*

---

### 47.5　如何从后期的增益读出这个差

**定理 44（读数检验）。** 采用定理 38 的历史态可辨识条件与可区分的标签制备。把共同的正参照 $i$ 传给两个时刻的仪器。已知两次的空间截面曲率均为一。此时每个面片只需三个时间方向增益，就能按式（80）及（84）至（85）重建式（155）的两个整体读数。

**证明。** 用参考空间的曲率半径作标尺单位。可在非退化曲面上把倍率调为面积半径的倒数。记伸缩张量在切平面上的矩阵元为 $A,B,C$，分别表示两个对角元及交叉项。按式（81）测

$$
s=\big(S_{(A+B)/2},S_{(A-B)/2},S_C\big),\qquad 1+d_i(s)=1+AB-C^2 .
\tag{167}
$$

右端正是式（157）给出的时空截面曲率。按式（166）的积分方法恢复质量，退化端取零。逐面重建的剖面完全相同，取总变差和下确界得到

$$
E_*^{\mathrm{obs}}(\pi)=\frac{1+\epsilon^2}{G},\qquad E_*^{\mathrm{obs}}(0)-E_*^{\mathrm{obs}}(\pi)\ge\frac{\epsilon^2}{4G}.
\tag{168}
$$

[这条证明](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Minimized.lean#L65)从式（127）推出可用的参照，并保留定理 43 的几何条件。式（156）禁止仅凭体积预报，式（168）使用了额外的方向读数，二者相容。

空间截面曲率未知时，仍需式（82）的内禀项和向外读数。

对于零时刻，只能从式（155）给出真实极小值的区间。这里所谓重建，是指给定扫描类上全部所需读数即可计算同一个下确界。没有凭空得到一条最优扫描，也没有证明有限个测站足以精确计算下确界。

---

## 48　从体积和剪切到精确总量

第 47 节证得两个下确界不同，但第一个值只知道范围。现在把体积速率和剪切速率作为两个独立参数，求一族圆切片上的确值。所需的两个方向读数最后可以在同一个地点完成。

### 48.1　同一瞬时形状的不同运动

取式（97）的同步坐标，允许尺度和形状分别由光滑函数 $a(t)>0$ 和 $f(t)$ 指定。记

$$
W=1+f\sin^2\chi>0,\qquad X=a/W^2,\qquad R=aW\sin\chi .
\tag{169}
$$

在一次 $f=0$ 的访问上，空间是半径 $\rho=a$ 的圆三球面。记 $V=\dot a$ 和 $\Sigma=\rho\dot f$，点表示法向固有时间导数。$XR^2=a^3\sin^2\chi$ 表明体积给出第一项。沿径向和角向对长度取对数导数，得到

$$
\rho\alpha=V-2\Sigma\sin^2\chi,\qquad
\rho\beta=V+\Sigma\sin^2\chi .
\tag{170}
$$

这两个[方向响应](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/RodSignal.lean#L49)在极点重合。三条主方向上的平均给出 $V$。第二项在体积中精确抵消，不要求扰动只有一阶。

取 $V=\tau v$，$\Sigma=\tau k s$，其中 $\tau,k\in\{-1,1\}$。以下计算适用于

$$
0\le 2s\le v\le 1/100 .
$$

时间取向改变使两个带符号速率同时变号。$k$ 表示二者的相对符号。$s=0$ 时任选一支。这个区间足以包含两组闭合解，未主张它是最大的适用区间。

---

### 48.2　任意曲面的质量

在参考单位球面上取极向高度 $x=\cos\chi$ 和 $z=x^2$。令 $n$ 为极轴在曲面单位法向上的分量，$u_1,u_2$ 为在两条正交单位切向上的分量。于是 $z+n^2+u_1^2+u_2^2=1$。以下面积都以单位球面为准。

记 $P_k=v+ks(1-z)$。由式（170），切平面的伸缩矩阵乘以 $\rho$ 后为 $\tau(P_k\mathbf 1-3ks\,uu^\top)$，其中 $u=(u_1,u_2)^\top$。取[行列式](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/RodSignal.lean#L63)并用高斯方程，得到时空截面曲率乘以半径平方的结果

$$
F_k=1+P_k\big[P_k-3ks(1-z-n^2)\big].
\tag{171}
$$

时间取向 $\tau$ 因平方而消失。对一张面积为 $4\pi b$ 的参考曲面，物理面积半径为 $\rho\sqrt b$。把式（171）代入式（80），记 $d\mu=dA/(4\pi)$，得

$$
m_k=\frac{\rho}{2G}\sqrt b\int F_k\,d\mu .
\tag{172}
$$

这里 $b$ 是归一化面积，$d\mu$ 的总量也是 $b$。若把积分错换成面平均，半径的幂次会少二。

比较扫描类只需用到三个几何条件。每条扫描从零面积回到零面积，内部是光滑嵌入的闭合分割面，内侧体积分数连续地从零变到一。扫描可以绕行或回退。式（84）取整段总变差，式（85）再对预先指定的非空类取下确界。

非空扫描类可以只含某些观察者能实现的扫描，也可以包含所有满足上述条件的扫描。必须在比较两次事件前规定同一类。临时随测量结果更换允许的类，会把规则改变与总量变化混在一起。

---

### 48.3　两个方向选择

**定理 45（圆切片的双速率定律）。** 满足第 48.1 节的速率条件，采用式（172）的标定。设扫描类满足第 48.2 节的几何条件。定义

$$
L_+=1+v^2-\tfrac23 vs-\tfrac{16}{15}s^2,\qquad
L_-=1+(v-s)^2 .
\tag{173}
$$

则 $GE_{*,k}/\rho\ge L_k$。对正支，若扫描类包含以一条垂直于原极轴的直线为极轴的纬面扫描，便取等。对负支，若扫描类包含原极轴的纬面扫描，便取等。包含这两组时，

$$
E_{*,+}=\frac{\rho}{G}L_+,\qquad E_{*,-}=\frac{\rho}{G}L_- .
\tag{174}
$$

这个[结论](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/OptimalPair.lean#L65)给出达到下确界的扫描，不断言极小扫描唯一。若 $s=0$，两式都回到式（153）。若 $s>0$，有

$$
L_+-L_-=\tfrac43vs-\tfrac{31}{15}s^2\ge\tfrac35s^2 .
$$

这是[相对符号的效应](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoRates.lean#L67)。只给两个速率的绝对值还缺一个二元选择。

**证明安排。** 先对每张平分体积的曲面证明式（172）的下界。这要求同时控制面积、曲率和辅助映射带来的体积偏差。然后让两组相互垂直的扫描分别达到下界。第 51 节给出不必遍历所有曲面的读数方法。

---

## 49　平分体积曲面的精确界

### 49.1　给随机端点加权

把体积分布归一为概率测度 $\nu$。用 $\phi$ 表示分割面的两侧，内侧取 $1$，外侧取 $-1$。本节取平分体积的曲面，故 $\int\phi\,d\nu=0$。给定两独立均匀点 $P,Q$，记夹角为 $\theta$。对每个整数 $j\ge0$，沿最短弧使用同一权重

$$
W_j=1-(P\cdot Q)^{2j}=1-\cos^{2j}\theta .
\tag{175}
$$

由于 $0\le W_j\le1$，第 46 节的光滑截断、控制收敛和换序仍可使用。固定夹角时，旋转不变性使弧上任一固定相对位置均匀，条件切向在单位二球面上均匀。切向的绝对投影均值仍为 $1/2$。将 $Q$ 换成 $-Q$ 保持分布和权重，夹角变为 $\pi-\theta$。所以

$$
\mathbb E[W_j\theta]=\tfrac\pi2\,\mathbb E W_j .
$$

对内侧示性函数的光滑逼近沿弧积分，积分速度的上界乘以这个长度矩。管状邻域的归一化梯度积分仍趋于 $2b/\pi$。由此得[加权端点不等式](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/WeightedArc.lean#L68)

$$
\mathbb E\!\left[W_j\left|\frac{\phi(P)-\phi(Q)}2\right|\right]
\le\frac b2\,\mathbb E W_j .
\tag{176}
$$

权重在整条弧上不变。改变端点配对的统计权重不改变空间度规。

---

### 49.2　面积多出来的部分能约束什么

**定理 46（分割面高度矩）。** 对归一化面积为 $b$ 的光滑半体积分割面，任取极轴。以该轴的高度平方为 $z$。则

$$
\left|\int\phi\,z^j\,d\nu\right|\le\sqrt{b-1}\qquad(j=0,1,\ldots).
\tag{177}
$$

**证明。** 式（152）给出 $b\ge1$。由两侧符号关系，式（176）中的绝对值等于 $(1-\phi(P)\phi(Q))/2$。端点独立且符号均值为零。展开并移项得

$$
\mathbb E[\phi(P)\phi(Q)(P\cdot Q)^{2j}]
\le (b-1)\mathbb E W_j\le b-1 .
\tag{178}
$$

取第一个坐标为极向坐标。展开内积的幂，左端等于

$$
\sum_{i_1,\ldots,i_{2j}=1}^4
\left(\int\phi(P)P_{i_1}\cdots P_{i_{2j}}\,d\nu(P)\right)^2 .
$$

所有项非负。只保留全取第一坐标的项，就得到式（177）。在 $j=0$ 时左端为零。证明没有关于分割面形状的先验假设。

[独立乘积展开](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/PolarMoment.lean#L52)在 Lean 中按幂次归纳。[高度矩界](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Deficit.lean#L81)还使用式（176），而每个权重下的旋转平均是几何输入。若面积恰与赤道相同，则关于任意极轴，所有这些偶次矩在两侧都相等。

---

### 49.3　选择与曲率相配的高度映射

下文集中处理正支。把式（171）按法向分量分开。记

$$
A=1+(v+s)(v-2s),\qquad C=vs+4s^2,\qquad D=2s^2 ,
$$

$$
F_+=A+Cz-Dz^2+3sP_+ n^2,\qquad
L=L_+=A+C/3-D/5 .
\tag{179}
$$

希望在 $n=0$ 的切平面上把第一项精确写成常数乘面积雅可比。沿固定经度改变高度，用

$$
p=\frac{C/3-D/5}{L},\qquad q=\frac{D}{5L},\qquad h=p-qz ,
$$

$$
y(x)=x[1-(1-z)h],\qquad
a_1(z)=1-p+3(p+q)z-5qz^2 .
\tag{180}
$$

此处 $a_1$ 是辅助映射的导数。[直接求导](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/PolarProfile.lean#L29)得 $dy/dx=a_1(z)$，且 $La_1=A+Cz-Dz^2$。反过来，从这个导数和端点条件积分，也得到式（180）。因此映射不是根据候选扫描的总能量拟合出来的。

由 $2s\le v$ 可知 $A\ge1$，$2D\le C\le3vs$。再用第 48.1 节的速率界得

$$
1\le L\le2,\qquad 0\le q\le p\le1/1000,\qquad Lp\le vs .
$$

映射是奇函数，固定两个极点，且[导数始终为正](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/PolarProfile.lean#L60)。这保证每个纬度恰有一个像和一个原像。

---

### 49.4　面积和体积的伸缩因子

将单位球面上的点写成 $(x,\mathbf w)$，其中 $|\mathbf w|^2=1-z$。令

$$
B=1+2zh-z(1-z)h^2,\qquad
\Psi(x,\mathbf w)=(y(x),\sqrt B\,\mathbf w).
\tag{181}
$$

因 $1-y^2=(1-z)B$，像仍在球面上。式（180）的界给出 $1/2\le a_1\le2$ 和 $1\le B\le5/4$。在极点映射的切向导数为正的标量倍数，故它在整个球面上光滑可逆。

参考度规写成 $dx^2/(1-x^2)+(1-x^2)d\Omega^2$。拉回度规相对原度规的三个本征值为 $a_1^2/B,B,B$。令

$$
H=h-2zq-zh^2,\qquad T=H(B+a_1).
$$

恒等式 $B-a_1=(1-z)H$ 将拉回度规写成 $B g-(T/B)\,dx\otimes dx$，不再有极点分母。对两条单位切向标尺取[格拉姆行列式](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/FaceBound.lean#L32)，得到面积和体积因子

$$
J_2^2=a_1^2+Tn^2,\qquad J_3=a_1\sqrt B .
\tag{182}
$$

的确，前一个行列式等于 $B^2-T(u_1^2+u_2^2)$。代入式（171）之前的标架恒等式即得结果。两个因子均取正值。

在等纬切平面上，法向投影的平方达到该高度允许的最大值，面积倍率化为两个角向长度倍率之积。若极向梯度落在切平面上，法向投影为零，面积倍率等于高度映射的导数。这两个极端可以独立复核行列式。

---

### 49.5　逐点曲率比较

**引理。** 对每个切平面，

$$
F_+\ge1,\qquad F_+\ge L J_2,\qquad F_-\ge L_- .
\tag{183}
$$

**证明。** 在正支，$Cz-Dz^2\ge0$，$A\ge1$，法向项也非负。这证明第一式。第三式可直接由式（171）得到。负支的 $P_-\ge v-s\ge0$，方括号中的另一因子至少为 $P_-$。

对中间一式，令 $g_1=3sP_+$。由 $H\le p$，$B+a_1\le6a_1$ 及 $Lp\le vs$，得到

$$
LT\le Lp(B+a_1)\le6a_1vs\le2a_1g_1 .
$$

这条[系数界](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/FaceBound.lean#L58)保证法向转动造成的面积增量能够由额外的曲率项补偿。将式（179）与式（182）代入得

$$
F_+^2-L^2J_2^2
=L(2a_1g_1-LT)n^2+g_1^2 n^4\ge0 .
\tag{184}
$$

因为两边被比较的量均非负，可以开方，得到[第二式](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/FaceBound.lean#L76)。

当 $n=0$ 时，式（184）取等。原极轴落在一张大二球面所在的三维线性空间内时，该面处处满足这一条件。它正是转轴后扫描的中间面。

现在还不能直接把面积下界用于像曲面。原面平分体积不意味着像曲面也平分体积。

---

### 49.6　体积因子中的平方根

记 $d=\sqrt{b-1}$。需要控制带符号平均 $\int\phi J_3\,d\nu$。式（177）已经处理了所有整次幂，困难在于 $J_3$ 的平方根。下面用一个有界递推处理。

令 $U=4(\sqrt B-1)$。由式（181），$0\le U\le1$。展开 $2(B-1)$ 并使用平方根的定义得

$$
U=c_1z+c_2z^2+c_3z^3+c_4z^4-U^2/8 ,
\tag{185}
$$

$$
c_1=4p-2p^2,\quad c_2=-4q+2p^2+4pq,
$$

$$
c_3=-4pq-2q^2,\qquad c_4=2q^2 .
$$

取式（180）的系数界，直接得 $\sum_{i=1}^4 |c_i|\le1/4$。这里故意保留余量。定义

$$
M_{jl}=\int\phi z^jU^l\,d\nu,\qquad
M=\sup_{j,l\ge0}|M_{jl}|\le1 .
$$

由式（177），$|M_{j0}|\le d$。将式（185）乘以 $\phi z^jU^l$ 并积分，得[递推式](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/MixedMeans.lean#L38)

$$
M_{j,l+1}=\sum_{i=1}^4 c_i M_{j+i,l}-M_{j,l+2}/8 .
\tag{186}
$$

右侧绝对值不超过 $3M/8$。故 $M\le\max(d,3M/8)$，从而 $M\le d$。这项[统一估计](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/MixedMeans.lean#L58)没有交换级数与积分，也不用假定有限阶矩闭合。

---

### 49.7　体积偏差和面积补偿

记像曲面内侧体积分数为 $w'$，面积为 $4\pi b'$。由换元和式（182）得

$$
\delta=2w'-1=\int\phi J_3\,d\nu,\qquad b'=\int J_2\,d\mu .
\tag{187}
$$

将 $J_3=a_1(1+U/4)$ 代入，因 $M_{00}=0$，

$$
\delta=3(p+q)M_{10}-5qM_{20}+\tfrac14(1-p)M_{01}
$$

$$
\qquad+\tfrac34(p+q)M_{11}-\tfrac54 qM_{21} .
$$

五项系数的绝对值之和小于 $1/2$。由第 49.6 节的[混合矩界](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/VolumeTilt.lean#L73)和式（152）在像区域的应用，

$$
|\delta|\le\tfrac12\sqrt{b-1},\qquad
b'\ge1-\delta^2\ge1-(b-1)/4 .
\tag{188}
$$

这个[偏差界](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/VolumeBias.lean#L52)在 $b=1$ 时给出零，正是式（165）的粗界未能利用的性质。

**几何输入。** 对固定夹角的均匀旋转取平均，给出式（176）所需的方向矩。面积和体积换元应用于光滑双射 $\Psi$。Lean 以加权方向平均、光滑截断、管状区域和像区域的相应数据为输入，证明积分不等式和递推。连续流形上这些坐标与测度的构造仍由正文给出。

---

### 49.8　下界对所有扫描同时成立

**定理 47（分割面下界）。** 在定理 45 的条件下，每张平分体积的曲面均满足

$$
\sqrt b\int F_k\,d\mu\ge L_k .
\tag{189}
$$

**证明。** 对负支，由式（183）和 $b\ge1$ 直接得到。对正支记 $I=\int F_+\,d\mu$。由式（183）和式（187）有

$$
I\ge b,\qquad I\ge Lb'.
$$

若 $b\ge2$，由 $L\le2$ 已足够。否则 $1\le b\le2$。令 $r=\sqrt b$，则 $r(r+1)\le4$。代入式（188），

$$
r b'-1\ge (r-1)\big[1-r(r+1)/4\big]\ge0 .
\tag{190}
$$

于是 $\sqrt b I\ge L$，完成[分割面证明](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpLeaf.lean#L74)。这里式（172）的面积半径因子不可省略。它补偿了映射后可能出现的体积偏差。

在每条扫描上，内侧体积分数由零连续变到一。由介值定理至少有一张半体积曲面。取起点、此面和终点，式（84）至少给出此处正质量的两倍，故

$$
E_{\sigma,k}\ge\frac{\rho}{G}L_k .
\tag{191}
$$

进而可对全部扫描取下确界，得到定理 45 的[下界部分](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/CrossSections.lean#L63)。这里没有调用任何指定扫描的计算，也没有假设下确界可达。

---

## 50　两条取到下界的扫描

### 50.1　转轴后的面平均

先看正支。取与原极轴垂直的单位向量 $E$。以 $E$ 为新极轴，每个纬面上的点都可写成

$$
P=\cos\theta\,E+rQ,\qquad r=\sin\theta,\qquad
Q\in S^2\subset E^\perp .
$$

令 $y$ 表示 $Q$ 在原极轴上的分量。该分量在面积平均下均匀分布于 $[-1,1]$。这是单位二球面上环带面积等于高度差乘以 $2\pi$ 的直接结果。由曲面单位法向量 $-\sin\theta\,E+\cos\theta\,Q$ 得

$$
z=r^2y^2,\quad n^2=(1-r^2)y^2,\quad
\langle y^2\rangle=1/3,\quad \langle y^4\rangle=1/5 .
\tag{192}
$$

把这些几何量代入式（171），先不取平均，

$$
F_+=A+s[3v+3s-(2v-s)r^2]y^2-s^2r^2(3-r^2)y^4 .
$$

再使用两个矩，得到[转轴后的平均](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Rotated.lean#L59)

$$
\overline F_+(r)=1+v^2-s^2-\left(\tfrac23vs+\tfrac4{15}s^2\right)r^2+\tfrac15s^2r^4 .
\tag{193}
$$

在中间面 $r=1$ 处，式（193）等于 $L_+$。原极轴穿过这张大二球面。它与赤道同面积，但切平面相对于剪切方向不同。

---

### 50.2　从赤道质量到整条曲线

在负支上保留原极轴。每个纬面的切向标尺具有同一角向速率，故

$$
\overline F_-(r)=1+(v-sr^2)^2 .
\tag{194}
$$

两族纬面的 $b=r^2$，所以式（172）给出 $m_k=\rho r^3\overline F_k(r)/(2G)$。只看中间面还不能断定整条曲线的总变差。需要排除中途往返的额外代价。

式（193）与式（194）均为 $A_0-D_0r^2+C_0r^4$，其中 $A_0\ge1$，$0\le D_0\le1/10$，$C_0\ge0$。因此

$$
\frac{d}{dr}\left(r^3\overline F_k(r)\right)
=r^2(3A_0-5D_0r^2+7C_0r^4)\ge0
\tag{195}
$$

在 $0\le r\le1$ 上成立。参数 $\theta$ 从零变到 $\pi$，半径先增后减。质量在两端为零，总变差恰好是中间面质量的两倍。

由[两条扫描的代价](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/OptimalPair.lean#L47)和式（191），两组扫描分别达到式（174）。**定理 45 得证。**

若扫描类只有原极轴的纬面，正支确值改为 $\rho[1+(v+s)^2]/G$，可直接对相应的纬面质量求导。选择扫描族本身是独立的物理规定。只有在事先允许转轴时，优化才有权使用式（193）。

---

### 50.3　同一宇宙的精确差值

**定理 48（原反例的优化差）。** 对第 41 节的同一个含物质与引力的解，在第 48.2 节的扫描条件下有 $GE_*(0)\ge1+8\epsilon^2/5$。若类中包含两种极轴的纬面扫描，则

$$
GE_*(0)=1+\tfrac85\epsilon^2,\qquad
GE_*(\pi)=1+\epsilon^2,\qquad
E_*(0)-E_*(\pi)=\frac{3\epsilon^2}{5G}.
\tag{196}
$$

**证明。** 两次访问都有 $\rho=1$、$v=2\epsilon$、$s=\epsilon$，相对符号相反。式（171）退化为式（158），因而所比较的曲面质量与第 47 节相同。代入式（173）与（174）即得[精确差值](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ExactVisits.lean#L68)。若只知道类中包含原极轴扫描，第一项仍只能使用[加强的下界](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ExactVisits.lean#L50)和式（102）的上界。

同一对事件的固定扫描差、普遍下界和可达的优化差现在可以分清。图中的纵坐标扣除了两次共有的静止部分。

![图 16　原轴与转轴的归一化质量增量。两条粗线分别取到两个事件的最小总量。](figures/axes.svg)

*图 16　原轴与转轴的归一化质量增量。两条粗线分别取到两个事件的最小总量。*

平行符号表示原极轴，垂直符号表示转轴。横轴是纬面在单位三球面上的面积半径。右图的细线按式（193）改变剪切符号得到。

---

### 50.4　完整体积历史仍有多大歧义

保留定理 43 的预测输入。即使这些输入包括每个点的整段相对体积历史，式（99）仍使两个输入完全相同。预测者在两次访问上只能输出同一个数 $e$。于是，由式（196），

$$
\min_{e\in\mathbb R}\max\{|E_*(0)-e|,|E_*(\pi)-e|\}
=\frac{3\epsilon^2}{10G}.
\tag{197}
$$

三角不等式给出下界。取两个真值的中点就能达到，见[两点最优误差](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ExactVisits.lean#L74)。这里允许针对已知的这对候选事件设计预测器，未承诺其对其他宇宙也有效。

取 $\epsilon=1/200$、$G=1$。四个量为

| 比较项目 | 值 |
| --- | --- |
| 原极轴固定扫描之差，式（102） | $1/5000$ |
| 第 47 节已知的差值下界，式（155） | $1/160000$ |
| 允许两种极轴时的精确差，式（196） | $3/200000$ |
| 这两个事件的最优最大误差，式（197） | $3/400000$ |

**比较的范围。** 下界对允许任意其他光滑分割面的扫描类仍成立。两种极轴都在类中时，加入更多合法扫描不会进一步降低式（196）。若整体规则允许割开曲面、改变覆盖范围或以有符号端点差相消，这已改变了问题。

---

## 51　两根标尺如何读出优化总量

### 51.1　使一根标尺免受剪切影响

让标尺的单位方向在径向上的投影平方为 $r$，即 $0\le r\le1$。这里 $r$ 只标记方向。沿用第 48 节的记号，把相对变化率乘以曲率半径。由式（170），

$$
x_r=\rho[r\alpha+(1-r)\beta]=V+\lambda\Sigma,\qquad
\lambda=(1-3r)\sin^2\chi .
\tag{198}
$$

由[方向范围](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/RodSignal.lean#L28)得到 $-2\le\lambda\le1$。反过来，对任意这样的值，在赤道取 $r=(1-\lambda)/3$ 即可实现。因此“固定方向”也包括任意预先指定的斜向。

选赤道上的同一地点。第一根标尺取 $r=1/3$，第二根取 $r=0$，则

$$
x_{1/3}=V,\qquad x_0=V+\Sigma .
\tag{199}
$$

第一根的[响应](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoRods.lean#L33)恰好等于三条主方向的平均。它不需要在宇宙的其他地方同时读取体积。第二根沿角向放置。由 $2s\le v$，这两个速率的绝对值为

$$
v=|V|,\qquad p=|V+\Sigma|=v+ks .
\tag{200}
$$

本节以后 $p$ 表示第二根标尺的速率大小，式（180）的系数已不再使用。两个绝对值保留了相对符号。二者同时反号的歧义不影响式（171）。

半径的选取与第 34 节相容。赤道是面积半径等于曲率半径的对称球。选择其他地点来比较单标尺时，也用这个公共半径把速率无量纲化。

---

### 51.2　从早期参照到两次后期测量

**定理 49（双标尺反演）。** 采用定理 38 的历史态条件和两种可区分的制备。在第 48 节的圆切片上，允许两种极轴的扫描。只须知道早期的称序和 $i$、当前半径 $\rho$ 和式（199）两个设置的后期对称增益 $S_1,S_2$。在已标定的 $G$ 下，令

$$
v=\sqrt{i/S_1-1},\qquad p=\sqrt{i/S_2-1}.
\tag{201}
$$

若 $p\ge v$，取

$$
D(v,p)=1+v^2-\tfrac23 v(p-v)-\tfrac{16}{15}(p-v)^2 .
\tag{202}
$$

若 $p\le v$，取 $D(v,p)=1+p^2$。在等号处两式一致。则

$$
E_*=\frac{\rho}{G}D(v,p)>0 .
\tag{203}
$$

**证明。** 定理 38 推出所有设置共享同一正参照。由式（56），式（201）恢复式（200）的两个量。若 $s>0$，比较大小即可确定相对符号。将 $s=|p-v|$ 代入式（174）得到两个分支。[完整推导](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoRods.lean#L50)同时包括膨胀、收缩和零速率。

没有给读数仪器传递后期总能量、剪切符号或最优扫描方向。能从一个地点推断整体，是因为式（169）和圆访问已经限定空间中的速率场。离开这一族，局部数据不再具有这种代表性。

---

### 51.3　总量随第二个读数怎样变化

固定半径和正的 $v$，令 $z=p/v$。由式（202），

$$
\frac{D-1}{v^2}=
\begin{cases}
z^2,&1/2\le z\le1,\\
(9+22z-16z^2)/15,&1\le z\le3/2.
\end{cases}
\tag{204}
$$

从左靠近 $1$ 时，斜率趋于 $2$。从右靠近时，斜率趋于 $-2/3$。总量在没有剪切时达到峰值。改变剪切方向会同时改变取到最小值的扫描方向。

![图 17　固定体积速率下的响应。两个端点对应定理 48 的两次访问。](figures/transfer.svg)

*图 17　固定体积速率下的响应。两个端点对应定理 48 的两次访问。*

例如第 50.4 节中，第一次设置的读数两次都是 $S_1/i=10000/10001$。第二次设置先后给出 $S_2/i=40000/40009$ 和 $40000/40001$。代入式（201）得到 $z=3/2$ 和 $z=1/2$。图上两点相距的高度是 $3/20$。乘以 $v^2=1/10000$ 就得到表中的精确差。

---

## 52　反演有多稳定

**定理 50（平方速率的最优误差系数）。** 取两对读数 $(v,p)$ 和 $(u,q)$，均在 $0\le v\le1/100$、$v/2\le p\le3v/2$ 所定义的区域内。记 $e=\max\{|v^2-u^2|,|p^2-q^2|\}$。则

$$
|D(v,p)-D(u,q)|\le \tfrac{41}{18}e .
\tag{205}
$$

对整个区域成立的系数中，$41/18$ 最小。读数可以越过图 17 的折点。这里比较的量是 $GE_*/\rho$，故标定和半径相同时只需乘以 $\rho/G$ 即可换回能量误差。

**证明。** 先设 $p\ge v$、$q\ge u$。若 $v+u=0$，两点均为原点。否则令 $y=(p+q)/(v+u)$，有 $1\le y\le3/2$。展开式（202）得[割线恒等式](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Secant.lean#L20)

$$
D(v,p)-D(u,q)=
\frac{9+11y}{15}(v^2-u^2)+
\frac{11/y-16}{15}(p^2-q^2).
\tag{206}
$$

其中乘积差利用 $2(vp-uq)=(p+q)(v-u)+(v+u)(p-q)$ 得到。两个系数的绝对值分别至多为 $17/10$ 和 $26/45$。相加得式（205）。

若 $p\le v$、$q\le u$，则差值的绝对值恰为 $|p^2-q^2|$，常数 $1$ 已足够。

---

### 52.1　跨越折点与系数的最优性

若 $p\ge v$、$q\le u$，在**平方坐标**中连接两个点。两坐标之差沿线段是仿射函数，在两端异号或为零。因此存在 $0\le t\le1$ 和 $m\ge0$ 使

$$
m^2=(1-t)v^2+tu^2=(1-t)p^2+tq^2 .
\tag{207}
$$

由第一式知 $m\le1/100$。到[交点](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/AxisSwitch.lean#L21) $(m,m)$ 的两段平方坐标误差恰好是 $te$ 和 $(1-t)e$。在各段使用已经证得的估计，再用三角不等式。交换两点处理另一种顺序，便得到[全域上界](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/AxisSwitch.lean#L64)。若直接在速率坐标中分段，两个最大误差未必相加为原误差。

例如由式（207）直接相减得 $m^2-v^2=t(u^2-v^2)$，另一坐标也具有相同系数。两个差的绝对值取较大者时，非负公共因子可以同时提出。

为证明不能缩小系数，取 $b=1/300$ 和 $0<d\le b/5$。从边界点 $(v,p)=(2b,3b)$ 向内移至 $(u,q)=(2b+3d,3b-2d)$。两点均在第一种情形内。直接代入，

$$
e=12bd+9d^2,\qquad
D(u,q)-D(v,p)=\tfrac{41}{18}e-\tfrac{169}{6}d^2 .
\tag{208}
$$

当 $d$ 从正侧趋向零时，$d^2/e$ 趋向零。这证明了[最优性](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpConstant.lean#L35)。此处的最优范围是指定区域内的全部输入对。某条特定历史可能只实现其中一条曲线。

---

### 52.2　直接比较仪器读数

式（201）含有平方根。读数接近 $i$ 时，微小变化可能使反演出的速率发生相对较大的变化。不过，总量可以直接用归一化增益控制。

写 $g(x)=1/(1+x^2)$，这正是对称增益除以早期称序和。定义 $\delta=\max\{|g(v)-g(u)|,|g(p)-g(q)|\}$。在定理 50 的区域内，

$$
|D(v,p)-D(u,q)|
\le \frac{41}{18}\frac{1001}{1000}\,\delta .
\tag{209}
$$

**推导。** 每个平方速率都不超过 $9/40000$。对任意两个这样的速率 $x,y$，

$$
|x^2-y^2|=(1+x^2)(1+y^2)|g(x)-g(y)| .
$$

因 $(1+9/40000)^2<1001/1000$，结合式（205）得到[增益误差界](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpConstant.lean#L77)。这个略放宽的系数便于计算，未宣称最优。

**如何使用。** 假设两套物理解均与观测相符，每个归一化增益同观测值之差至多为 $\eta$。则两套解之间 $\delta\le2\eta$。式（209）给出它们可能的总量间距上界。即使仪器给出的中心值在允许区域外，这个比较仍有效，前提是存在满足误差带的物理解。

此估计没有包含半径、引力单位、参照制备的系统误差，也没有保证错误的空间形变模型能通过检验。

---

## 53　一根固定标尺能否替代两根

第 50 节排除了纯体积记录，但一根斜向标尺对剪切也有响应。能否先选一个最合适的方向，然后用它的信号唯一决定总量？以下固定观测协议，给出有精确误差的回答。

在式（198）中事先选定 $\chi,r$，从而固定 $\lambda\in[-2,1]$。给预测者完整的有符号速率 $x_r$，允许知道两个内禀剖面函数和任意沿整条历史不变的标签 $C$。预测可以是任意函数

$$
\widehat E(t)=F\big(C,X(t,\cdot),R(t,\cdot),x_r(t)\big).
\tag{210}
$$

这里的标签甚至可以包含全部守恒量、实验设计和候选历史。访问时刻、其他方向的读数和随访问改变的过去记录不在输入中。给定 $x_r$ 与归一化规则就能算出该方向的两项增益。因而允许有符号速率强化了观察者的能力。

对四次访问考察最大绝对误差

$$
\mathcal R_\lambda(F)=
\max_{j=0,1,2,3}
\left| E_*(j\pi)-\widehat E(j\pi)\right|.
\tag{211}
$$

**量词次序。** 对每个预选的方向，下面构造一条允许的完整历史。该历史只依赖方向和振幅。随后预测者可针对这条历史设计函数。比较的是同一条历史中的四个事件。换方向时，构造也可随之改变。

极端情形有助于理解问题。标尺平行于径向时，它在赤道对剪切最敏感。偏离赤道会减弱这种响应。即使把位置和方向一同交给设计者，仍只有一个带符号的线性组合。

---

### 53.1　构造四次访问

沿用式（169），取 $0<\epsilon\le1/1000$。为使两次含剪切的读数分别在没有剪切时重现，令

$$
\begin{aligned}
J(t)&=\tfrac12[\cos t-\cos(t/2)+\sin(t/2)],\\
M(t)&=\tfrac12[1+\cos(t/2)+\sin(t/2)] .
\end{aligned}
\tag{212}
$$

尺度和形变取为

$$
\begin{aligned}
a(t)&=1+\epsilon\sin(2t)[1+\lambda J(t)/2],\\
f(t)&=\epsilon\sin t\,M(t).
\end{aligned}
\tag{213}
$$

两函数具有共同的周期 $4\pi$。四次访问上 $\sin t=\sin(2t)=0$，故 $a=1$、$f=0$，均回到相同内禀几何。取导数后只剩 $V=\epsilon(2+\lambda J)$ 和 $\Sigma=\epsilon\cos t\,M$。

| $t$ | $J$ | $M$ | $V/\epsilon$ | $\Sigma/\epsilon$ |
| --- | --- | --- | --- | --- |
| $0$ | $0$ | $1$ | $2$ | $1$ |
| $\pi$ | $0$ | $1$ | $2$ | $-1$ |
| $2\pi$ | $1$ | $0$ | $2+\lambda$ | $0$ |
| $3\pi$ | $-1$ | $0$ | $2-\lambda$ | $0$ |

所有行都满足 $2|\Sigma|\le V\le1/100$。当 $\lambda=-2$ 时第三行的两个速率均为零。[四次求值](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Visits.lean#L34)包括这一端点。共同周期只是特定解的性质，推导未使用连续时间平移对称性。

---

### 53.2　四次访问之间也满足场方程

仅匹配四次访问不能排除人为拼接。现在对式（213）在所有实数时刻进行检验。令 $B=1+\lambda J/2$。由正弦和余弦的绝对值至多为一，求两次导数得到逐项界

$$
\begin{aligned}
(|B|,|\dot B|,|\ddot B|)&\le(5/2,1,3/4),\\
(|M|,|\dot M|,|\ddot M|)&\le(3/2,1/2,1/4).
\end{aligned}
\tag{214}
$$

例如 $|\ddot a|\le\epsilon(4\cdot5/2+4+3/4)$，$|\ddot f|\le\epsilon(3/2+1+1/4)$。用振幅限制得到[统一界](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/UniformBands.lean#L38)

$$
\begin{aligned}
(|a-1|,|\dot a|,|\ddot a|)&\le(1/200,1/100,1/50),\\
\max\{|f|,|\dot f|,|\ddot f|\}&\le1/200 .
\end{aligned}
\tag{215}
$$

第 41.2 至 41.5 节的分量运算、极点消因子和应力估计只需要相应的导数关系与这些界。对每个固定的方向和振幅，按式（107）和（108）一次确定物质靶函数，再独立变分。恒等场和式（213）的度规满足爱因斯坦方程、物质欧拉方程和严格主能量条件。

[分量检验](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L71)覆盖整段历史。四次访问使用同一物质模型。不同方向的反例可使用不同的耦合函数。此构造没有证明某一指定的标准物质模型也有这些解。

共同周期也不使所选总量恒定。它只保证隔一个完整周期的对应事件读数相同。下一节比较的是一个周期内部的四个时刻。

---

### 53.3　相同读数对应不同总量

记 $y=x_r/\epsilon$，并从优化总量中扣除静止部分，

$$
h=\frac{GE_*-1}{\epsilon^2}.
\tag{216}
$$

把第 53.1 节的四行代入式（198）和定理 45。两组极轴扫描均可用时，[优化结果](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/VisitTable.lean#L40)如下。

| $t$ | $y$ | $h$ |
| --- | --- | --- |
| $0$ | $2+\lambda$ | $8/5$ |
| $\pi$ | $2-\lambda$ | $1$ |
| $2\pi$ | $2+\lambda$ | $(2+\lambda)^2$ |
| $3\pi$ | $2-\lambda$ | $(2-\lambda)^2$ |

第 1 行与第 3 行、第 2 行与第 4 行分别给出[相同信号](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/VisitTable.lean#L60)。四行都有 $X=1$ 和 $R=\sin\chi$。即使读出完整空间形状和一个方向的速率，至少有一对访问无法区分而总量不同。

![图 18　取最优方向时的四次访问。每个竖段的中点给出该读数的最优预测。](figures/visits.svg)

*图 18　取最优方向时的四次访问。每个竖段的中点给出该读数的最优预测。*

---

### 53.4　对任意方向的误差下界

**定理 51（单标尺的最优保证）。** 在第 53 节的协议下，固定 $G>0$、$0<\epsilon\le1/1000$ 和满足定理 45 两种取等条件的扫描类。对每个 $\lambda\in[-2,1]$，式（213）给出一条历史。对任意标签和预测函数，均有

$$
\mathcal R_\lambda(F)\ge\frac{4329}{3200}\frac{\epsilon^2}{G}.
\tag{217}
$$

系数在这族四次访问试验中最优。

**证明。** 由于输入成对相同，预测也必须成对相同。对每对访问，最大误差至少为真值间距的一半。由上表，两个按时间先后用后值减前值得到的归一化差为

$$
d_1=(2+\lambda)^2-\tfrac85,\qquad
d_2=(2-\lambda)^2-1 .
\tag{218}
$$

若 $\lambda\ge3/40$，第一项至少为 $(83/40)^2-8/5=4329/1600$。若 $\lambda\le3/40$，第二项至少为 $(77/40)^2-1=4329/1600$。其中一项可能为负，论证只使用达到下界的那一项。将其乘以 $\epsilon^2/(2G)$ 即得式（217）。

[联合证明](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L80)把同一解的场方程、能量条件、相同输入和严格正的误差下界连在一起。因此给标尺另附一个守恒信息总和仍无法补足遗漏的方向。

---

### 53.5　达到下界的方向

取 $\lambda=3/40$。这可以在赤道选择 $r=37/120$ 实现。两个信号 $83\epsilon/40$ 和 $77\epsilon/40$ 不同。定义一个只使用原始速率的函数，在每个信号处返回对应两个真值的算术平均，在其余输入处任取值。由式（218），此时两个间距相同，故四个误差都等于式（217）的右端。结合[取等构造](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L55)，

$$
\min_{-2\le\lambda\le1}\ \min_F\mathcal R_\lambda(F)
=\frac{4329}{3200}\frac{\epsilon^2}{G}.
\tag{219}
$$

若方向偏离这个值，证明中至少一个不等式严格。这里最优的是方向系数，同一系数可由不同的位置与方向实现。特别地，选择 $\lambda=0$ 时四个信号重合，不能对两个对子分别输出不同的中点。式（217）仍然成立。

**与双标尺比较。** 两个预先固定的方向已经在这一模型的所有允许圆访问上实现零误差。每个单一固定方向则至少在一条历史上失败。因此对于这种瞬时、定点、按方向分别测量的协议，两个设置既足够也必要。

这项计数不限制任意编码。若仪器内部先测若干方向，再把结果合成为一个实数，它已使用额外输入。扫描一整片空间、跟踪同一标尺的历史、或依据别的读数临时转动标尺，也超出了定理 51。

---

## 54　可以怎样检验这条关系

式（203）提供了独立的交叉检验。先指定允许的扫描、参考标尺和制备，依据几何与局部曲率读数确定式（80）的质量。在限定的圆访问上，分别用两种极轴取得剖面总变差，取较小者。另用早期的称序和与后期两项增益预测总量。两条计算路径没有共用待预测的总量。

**三个可分开的检验。** 第一，检查是否有两个历史态在一个切片上的所有检验都相同，却在其他切片上有可观测的差别。若有，定理 35所用的可辨识条件失败。第二，用其他位置的标尺检验式（170）的方向和位置依赖。若不符，两个读数不足以重建整个速率场。第三，在已核实前提的范围内用式（209）传播读数误差，再与直接曲率测量比较。实际检验还须独立评估标定和几何误差。

**机器审查的范围。** Lean 检查了状态判据、速率读数、显式分量方程、矩估计、扫描下界、取等曲线与误差证明。把抽象曲面数据解释为光滑嵌入，应用球面等周不等式和面积公式，以及把制备、时钟、引力标定落实到实验，仍依赖正文列出的几何和物理依据。

**范围外。** 离开圆访问、改变空间形状族或改变总量的定义后，式（203）需要重新论证。第 53 节排除了一个特定的单读数方案，未排除以完整方向场为输入的理论。量子几何若没有共同的切片和可比较标尺，还需另行定义这些输入。

---

## 55　结论与可证伪范围

**能否用同一种物理量测称和序？** 式（55）用均方预测增益测两项。外部测得的伸缩率决定反射轴。对称项是限制模板后的增益，有序项是残差实验的增益。式（57）和（59）可用不同倍率复核。它们测的是所选制备和读数的结构。

**孤立是否足够？** 在带单位的 $C^*$ 代数的全体态上，定理 35 把全制备相对历史的守恒化为可辨识性。命题 37 给出可单独检验的传播条件。若有一对历史态在切片上完全重合，式（136）给出可测损失。没有外界这一事实本身不能排除这样的态对。

**静态能量为什么不变？** 定理 38 将四步相连。称序守恒传递正参照。各向长度不变固定几何设置。独立引力标定给出质量，指定的拼接规则给出总量。若已知完整几何，也可直接用曲率证明静态结论。命题 21 说明只传递部分读数时参照的作用。

**运动时需要哪些量？** 同比例伸缩时式（145）分离尺度和速率，式（147）可预报第三条质量剖面。圆宇宙给出式（153）。一般几何还需要曲率、剪切和路径资料，见定理 27、28。定理 41 约束非紧空间中的发散。定理 45–51 进一步算出一族圆访问的精确总量。体积历史仍遗漏剪切。两个方向可以恢复总量，一根固定标尺在四次访问试验中有不可消除的误差。

以上证明没有预设时间平移对称性或能量守恒。尚无依据把这些条件推广到一切量子引力理论，或把所选总量认作每个孤立系统唯一、有限、严格为正的绝对能量。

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
| 2–3 | 投影与量子信号 | [Density.HS.haar_signal](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/HaarSignal.lean#L69) |
| 4–6 | 三态判据 | [Kraus.theorem2](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L107) |
| 7–9 | 钻石范数界 | [Kraus.theorem3](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L114) |
| 11–12 | 度规到爱因斯坦张量 | [MetricChart.einstein_eq](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/MetricCurvature.lean#L103) |
| 13.1 | 标准体定标 | [Apparatus.measured](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Experiment.lean#L151) |
| 13.2 | 仪器极限的实数判据 | [EinsteinInput.station_value](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L74) |
| 14–15.1 | 四条读数一致 | [Data.theorem4](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Operational.lean#L55) |
| 15.3 | 空间固定推出称序守恒 | [EinsteinInput.static_law](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L35) |
| 15.3 | 含引力总能量守恒 | [EinsteinInput.gravitational_energy](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L58) |
| 15.4 | 只用完整陀螺轨道 | [EinsteinInput.gyroscope_energy](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinLimit.lean#L90) |
| 15.4 | 中心钟与坐标时间 | [EinsteinInput.timed_limit](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/TimedOrbit.lean#L93) |
| 15.5 | 稀疏尺度守恒 | [EinsteinInput.sampled_energy](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L98) |
| 15.5 | 最优误差常数 | [EinsteinInput.sampled_sharp](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L185) |
| 17, A.1 | 有限与发散的轨道读数 | [Radial.spin_examples](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinExamples.lean#L25) |
| 18–19 | 闭合无边界反例 | [World.full_counterexample](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/KillingEquation.lean#L110) |
| 20 | 有限性、正性与唯一性 | [Radial.energy_obstructions](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/EnergyObstructions.lean#L85) |
| 20.3 | 有限区域程序 | [Stream.finite_observer](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteObserver.lean#L87) |

### B.1　引力证明的依赖顺序

先读静态推论，再读度规总定理。前者只把空间几何固定传递给信号。后者以信号守恒为输入，经逐时刻的尺度极限证明能量相等。其 [20 条受检路径](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L422)包括从度规求导、场方程、仪器、无界积分下界到有限结合修正的依赖。

整圈陀螺定理另查 [18 条路径](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L368)，允许的记录从自旋分量的微分方程开始。采样定理查 [13 条路径](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L339)，直接依赖逐时刻的极限。它没有调用逐尺度严格守恒的度规总定理。复验命令见附录 C。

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

### B.4　预测实验到静态能量的完整入口

文件 PredictionEnergy.lean 的第 76 至 98 行先区分“可双向模拟”和“总增益相同”，再从前者推出后者，最后得到第 15 节的积分守恒条件。

```lean
def sameTrials := ∀ t s x, 0 < s → 0 < x →
  ((S t).analyzer s x).comparable ((S t₀).analyzer s x)

def sameTotals := ∀ t s x, 0 < s → 0 < x →
  (S t).experiment s x = (S t₀).experiment s x

theorem fixed_trials (h : ∀ t x, 0 < x → (S t).g.r x^2 = (S t₀).g.r x^2) :
    sameTrials S t₀ := by
  intro t s x _ hx
  rw [analyzer,analyzer,powerAt,powerAt,powerAt,powerAt,h t x hx,
    (S t).same_planes (S t₀) (h t) hx]
  exact Trial.identical _

theorem predict (h : sameTrials S t₀) : sameTotals S t₀ := by
  intro t s x hs hx
  exact Trial.match_sum (h t s x hs hx) fixed fixed

theorem sum_of_information (h : sameTotals S t₀) : conserved S t₀ := by
  intro t s hs
  rw [← (S t).accumulate hs,← (S t₀).accumulate hs]
  apply lintegral_congr_ae
  filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
  rw [h t s x hs hx]
```

第 124 至 127 行只在第 12 节规定的数据类上增加空间固定这一项条件。

```lean
theorem fixed_prediction (h : ∀ t x, 0 < x → (S t).g.r x^2 = (S t₀).g.r x^2) :
    sameTotals S t₀ ∧ conclusion S t₀ := by
  have hp := predict S t₀ (fixed_trials S t₀ h)
  exact ⟨hp,information_energy S t₀ hp⟩
```

[信息到能量](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionEnergy.lean#L110)使用第 B.3 节的结论并更换估计量。它同时给出有限性和正值判据。该入口的 [22 条已核对路径](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L188) 包含式（34）的两次优化、解码、逐点积分以及含结合修正的引力结论。

---

### B.5　粒子尺度关系与同一历史反例

文件 GasFromTracks.lean 的第 43 至 59 行给出定理 12 的前提和证明。自由粒子的质量壳与测地线方程装在 FreeAt 中。normal 是以实际粒子能量作源的法向场约束。

```lean
theorem particles_to_gravity (hg : 0 < G)
    (ho : IsOpen J) (hc : IsPreconnected J)
    (hf : ∀ i z, z ∈ J → FreeAt a (E i) (b.m i) z) (hr : r ∈ J) (ht : t ∈ J)
    (hk : ∀ i, b.k i = a r * √(momentumSq (hf i r hr).p))
    (h₀ : b.normal a E G r) (h₁ : b.normal a E G t)
    {α β : ι → Type*} [∀ i, Fintype (α i)] [∀ i, Fintype (β i)]
    (e : ∀ i, α i ≃ β i) (u : ∀ i, α i → ℝ) (v : ∀ i, β i → ℝ)
    (h : ∀ i x, u i x = v i (e i x)) (hu : ∀ i, b.count r i = ∑ x, u i x)
    (hv : ∀ i, b.count t i = ∑ x, v i x)
    (ha : a r ≤ a t) :
    let M := fun z => (metric a).mass G z (π/2)
    b.invariant r t ∧ M t = b.forecast r (a t) ∧
    a r/a t * M r ≤ M t ∧ M t ≤ M r ∧ (a r = a t → M r = M t) :=
  b.scale_law hg
    (b.source_from_tracks ho hc hf hr hr hk h₀)
    (b.source_from_tracks ho hc hf hr ht hk h₁)
    (b.tracking e u v h hu hv) ha
```

前两次调用 [source_from_tracks](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GasFromTracks.lean#L30) 在两个时刻分别用式（47）替换粒子能量。最后一行用权重保持的双射证明两次实验可互相模拟。入口共有 [21 条已核对路径](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L270)。

### B.6　守恒标签的检验范围

[反例入口](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ObservedCycle.lean#L50)的 [25 条已核对路径](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L301) 涵盖标量场方程、主能量条件、空间距离、实测球质量、总变差和一般重建障碍。标签的类型不受限，前提只有同一历史上的取值恒定。两次质量的差异由几何和场方程决定。

核验区分两种任务。Lean 检查给定定义和前提下的命题。物理上为何能在一次实验中取得这些输入，仍需按第 24、26、29 节逐项说明。

---

### B.7　全制备判据的两个方向

[Scope.lean](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Scope.lean#L72) 用 `law` 表示所有制备的切片实验与历史实验给出同一总量。`complete` 是式（66）的稠密性。下面两条等价式分别对应定理 17 的甲与乙、甲与丙。

```lean
theorem iff_all : law j ↔ ∀ p : State A, complete p j := by
  constructor
  · intro a p
    exact (criterion p j).mpr fun _ h => vanishing p j a h
  intro a p q x y
  have h := (pair p q j).mp (a _)
  dsimp only
  rw [Experiment.panel,Experiment.panel,Experiment.I,Experiment.I,
    (realization p q j).full (quadratic p q) h]

theorem iff_weak : law j ↔ ∀ p : State A, ∀ H : selfAdjoint A, ∀ h : meanZero p H,
    Tendsto (loss p h j) (𝓝[≠] 0) (𝓝 0) := by
  rw [iff_all]
  exact forall_congr' fun p => criterion p j
```

第一条的[15 条已核对路径](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L804)包括中心化、微弱态的正性、损失界和汇总态。要核对反向推理，先看 [criterion](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Sensitivity.lean#L59)，再看 [vanishing](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Scope.lean#L48)。证明没有把总量相等写入 `complete` 的定义。

### B.8　质量标定的输入

[Directions.lean](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Directions.lean#L136) 在第 38 节的独立试验 `h` 下推出式（78）。`A` 与 `B` 分别是两个法向的无量纲方向变化率。

```lean
theorem resolve (k : ℝ) (A B : Form) :
    F k (A+B) (A-B) = R/(2*G)*(k + det A - det B) := by
  have he := h.difference k (A+B) (A-B)
  rw [h.polar,h.intercept,h.intercept,h.intercept] at he
  linarith
```

关键是把两项[混合增量](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Directions.lean#L94)与[零速截距](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Directions.lean#L122)分别确定。此步没有切片态或两个时刻之间的等式。

---

### B.9　从切片完备性到整体守恒

[Bridge.lean](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Bridge.lean#L53) 中 `full` 是式（61），`hp` 要求正参照，`cal` 要求独立标定。`C` 标记曲面邻域，空位表示正则零端。`total` 和 `low` 分别实现式（84）与（85）。

```lean
variable {X V : Type*} [MeasurableSpace X] [AddCommGroup V] [Module ℝ V]
    {ι W : Type*} [LinearOrder ι] (C : W → ι → Option (Rods X V))
    (S : Set ι) (F : W → ι → ℝ → Rule) {r z G : ℝ}
    (hp : 0 < reference (detector p q j r) z)
    (cal : ∀ w i a, C w i = some a → ∀ t, Tests G (a.screen t).R (F w i t))

include full
theorem all_times (r t x y : ℝ) :
    reference (detector p q j r) x = reference (detector p q j t) y :=
  (transport p q j full r t).across x y

include hp cal

theorem whole (loc : ∀ w i a, C w i = some a → a.Local)
    (fixed : ∀ w i a, C w i = some a → a.room.fixed) (t u : ℝ) :
    let E := fun t => low (actual C F t) S
    (∀ t x, reference (detector p q j r) z = reference (detector p q j t) x) ∧
    (∀ w, total (actual C F t w) S = total (actual C F u w) S) ∧ E t = E u := by
  exact ⟨fun t x => all_times p q j full r t z x,
    (Directions.constant C S F (transport p q j full r) hp cal loc fixed t u).2⟩

theorem moving (t u : ℝ) :
    let E := fun t => low (actual C F t) S
    let b := ⨆ w, total (delta C F G t u w) S
    E t = low (profile C G t) S ∧ E t ≤ E u + b ∧ E u ≤ E t + b :=
  relation C S F (transport p q j full r) hp cal t u
```

`whole` 的[28 条已核对路径](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L892)从不同时刻的总增益经过局部读数到达静态结论。`moving` 的[11 条已核对路径](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L922)在去掉静态条件后保留变化界。原始类型中的邻域相容性和固定条件均可单独检查。

---

### B.10　预报和反例的输入不同

[轨迹预报](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Prediction.lean#L29)的[20 条已核对路径](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L964)使用无碰撞假设。下面是[剪切解](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Solution.lean#L52)的[24 条已核对路径](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L993)所对应的入口。其标签类型 `Z` 任意，`hc` 仅要求沿同一历史恒定。

```lean
theorem sky :
    IsManifold (𝓡 3) ω Radial.Round.Sky ∧ (𝓡 3).boundary Radial.Round.Sky = ∅ ∧
    CompactSpace Radial.Round.Sky :=
  ⟨(Radial.Round.closed_space one_pos).1,(Radial.Round.closed_space one_pos).2.1,
    by infer_instance⟩

variable {G ε : ℝ} (hg : 0 < G) (h : small ε)

include hg h in
theorem counterexample {Z : Type*} {tag : ℝ → Z} (hc : ∀ t u, tag t = tag u) :
    (∀ t x θ, 0 < sin x → sin θ ≠ 0 →
      ein ε t x θ = source ε t x ∧
      R ε t x^3/(2*G)*curvature ε t x θ pol azi azi pol = mass G ε t x) ∧
    (∀ t x, Warp.strict (density ε t x) (j ε t x) (firstP ε t x) (secondP ε t x)) ∧
    X ε 0 = X ε π ∧ R ε 0 = R ε π ∧
    (∀ t x, X ε (t+π) x*R ε (t+π) x^2 = X ε t x*R ε t x^2) ∧
    scale ε 0 = scale ε π ∧ speed ε 0 = speed ε π ∧ 0 < speed ε π ∧
    U ε 0 (π/2) = 3*ε ∧ U ε π (π/2) = ε ∧
    mass G ε 0 (π/2) - mass G ε π (π/2) = 4*ε^2/G ∧
    finiteValue G ε 0 - finiteValue G ε π = 8*ε^2/G ∧
    (¬ ∃ F : Z → (ℝ → ℝ) → (ℝ → ℝ) → ℝ → ℝ → ℝ, ∀ t,
      finiteValue G ε t = F (tag t) (X ε t) (R ε t) (scale ε t) (speed ε t)) := by
  obtain ⟨a,b,c,d,e,f,_,p,q⟩ := events ε
  refine ⟨?_,fun t x => (regular_source h t x).1,e,f,fun t x => (all_volumes h t x).2,
    a.trans b.symm,c.trans d.symm,by linarith [h.1],p,q,
    (readings hg h).2.2,gap hg h,no_rule hg h hc⟩
  intro t x θ hx hs
  have w := solution h t x θ hx hs
  exact ⟨w.1,w.2.2 G⟩
```

`sky` 验证底空间的性质。场方程的分量等式在正则坐标图内成立。极点因子和[物质方程](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Euler.lean#L60)另验。光滑拼接的几何论证见第 41 节。

---

### B.11　量子几何读数的静态结论

[QuantumHistory.lean](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumHistory.lean#L75) 连接两个实验。`L` 使标签实验传递参照。`pos` 要求独立几何副本的滤波权重为正。`fix` 是第 43.8 节的算符条件。核对这三项时应分别检查制备、滤波和方向速率。

```lean
variable (L : ∀ t, Link P Q (U t)) (hp : 0 < reference Q z) (hl : l ≠ 0)
    (pos : ∀ w i g, C₀ w i = some g → ∀ t, 0 < weight p (g.patch t).filter)

include L hp hl pos

theorem conservation (fix : ∀ w i g, C₀ w i = some g → g.fixed)
    (S : Set ι) (t u : ℝ) (G : ℝ) :
    profile p C₀ G t = profile p C₀ G u ∧
    low (profile p C₀ G t) S = low (profile p C₀ G u) S := by
  have e : profile p C₀ G t = profile p C₀ G u := by
    funext w i
    unfold profile
    cases he : C₀ w i with
    | none => rfl
    | some g =>
      dsimp only
      have a (v : ℝ) := reconstruction p (L v) hp hl (g.patch v) (pos w i g he v) (tests G _)
      rw [← (a t).2,← (a u).2,← (a t).1,← (a u).1,same_data p g (fix w i g he) L t u l]
  rw [e]
  exact ⟨rfl,rfl⟩
```

在[14 条已核对路径](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1082)中，[reconstruction](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumShape.lean#L102) 把算符次序固定后的期望值转成六个读数的函数。[same_data](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumHistory.lean#L56) 用固定条件比较两个时刻。最后两行把逐面等式传递到扫描总量。

### B.12　验证的边界

[变化公式](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumHistory.lean#L93)不使用 `fix`。以上证明未构造任意引力系统的量子态，也未证明从经典度规静态可推出量子算符静态。对所有物理系统作这两步推广，需要独立的理论。

---

### B.13　从历史可辨识性到任意制备的称序守恒

[Identify.lean](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Identify.lean#L30) 的 `determines` 要求同一切片上不可区分的两态在全历史上也不可区分。`bounded` 给出式（129）的序界。下面先以反证法建立统一逼近，再取一个态得到逐态逼近。

```lean
theorem uniform (h : bounded A) (unique : determines j) (x : selfAdjoint A)
    {δ : ℝ} (hδ : 0 < δ) :
    ∃ b : selfAdjoint B, ∀ p : State A, Test.noise p (Test.lift j b - x) < δ := by
  by_contra! hn
  have hp := Real.sqrt_pos.2 hδ
  have ho : obstruction j x (Real.sqrt δ) := by
    simpa only [obstruction,Real.sq_sqrt hδ.le] using hn
  obtain ⟨p,q,agree,gap⟩ := (minimax j x _ h hp).1.mp ho
  linarith [unique p q agree x]

theorem complete (h : bounded A) (unique : determines j) (p : State A) :
    Test.complete p j := by
  intro x δ hδ
  obtain ⟨b,hb⟩ := uniform j h unique x hδ
  exact ⟨b,hb p⟩

theorem equivalent (h : bounded A) : Test.law j ↔ determines j :=
  ⟨necessary j,fun u => (Test.iff_all j).mpr (complete j h u)⟩
```

[极小极大定理](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Minimax.lean#L62)的[12 条已核对路径](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1107)给出见证态对。[全体态等价定理](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/CStarScope.lean#L31)的[10 条已核对路径](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1129)还核对了序界和反向推理。仅有少数物理态时，不能直接调用这里的全体态结论。

---

### B.14　正参照与静态能量如何一起得到

[Physical.lean](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L46) 的 `unique` 表示切片能区分历史态。`sep` 表示所选的两次标签制备可以区分。`anchor` 从这两项推出正参照。`cal` 只包含局部标定试验。

```lean
variable {X V : Type*} [MeasurableSpace X] [AddCommGroup V] [Module ℝ V]
    (C : W → ι → Option (Rods X V)) (S : Set ι) (F : W → ι → ℝ → Rule)
    {G : ℝ} (cal : ∀ w i a, C w i = some a → ∀ t, Tests G (a.screen t).R (F w i t))

include r z cal

theorem stationary (loc : ∀ w i a, C w i = some a → a.Local)
    (fixed : ∀ w i a, C w i = some a → a.room.fixed) (t u : ℝ) :
    let E := fun v => low (actual C F v) S
    Test.law (j t) ∧ 0 < reference (detector p q j r) z ∧
    (∀ v x, reference (detector p q j r) z = reference (detector p q j v) x) ∧
    (∀ w, total (actual C F t w) S = total (actual C F u w) S) ∧ E t = E u := by
  have hp := anchor p q j unique sep r z
  exact ⟨(cstar_iff (j t)).2 (unique t),hp,
    whole p q j (fun s => complete (j s) cstar (unique s) _) C S F hp cal loc fixed t u⟩
```

这[23 条已核对路径](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1155)依次核对状态判据、反演分母、所有时刻的同一参照、逐路径守恒和总量守恒。几何相容性 `loc` 与各向长度固定 `fixed` 仍是前提。此处没有把能量相等作为输入。

在同一文件中，去掉 `fixed` 得到[运动关系](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L56)。另有[量子分支](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L75)，需要说明几何副本的滤波与算符如何随时刻比较。

---

### B.15　从较早的参照到尺度与速度平方的关系

[TwoScales.lean](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoScales.lean#L33) 用 `r` 时刻的参照和 `t` 时刻的对称读数。`a` 是比例，`v` 是相对于固有时间的变化率。结论 `law` 同时给出单条路径及路径类的式（145）。

```lean
variable {A B : Type*} [CStarAlgebra A] [po : PartialOrder A] [so : StarOrderedRing A]
    [Ring B] [StarRing B] [Algebra ℝ B] [StarModule ℝ B]
    (p q : State A) (j : ℝ → B →⋆ₐ[ℝ] A)
    (unique : ∀ t, Tomography.determines (j t)) (sep : Tomography.distinguish p q)
    (r z t G : ℝ) {a : ℝ} (ha : 0 < a) (v : ℝ)
    {ι W : Type*} [LinearOrder ι]

include po so unique sep ha

theorem spatial {X : Type*} [MeasurableSpace X] (C : W → ι → Option (Template X))
    (S : Set ι) :
    let i := reference (detector p q j r) z
    let g := (detector p q j t).even
    law C S (fun b => (b.screen ha v).measured G i g)
      (fun b => b.rest G) (fun b => b.inertia G) a v := by
  have hp := Tomography.anchor p q j unique sep r z
  have L := transport p q j (fun s => Tomography.complete (j s) Tomography.cstar
    (unique s) _) r t
  apply combine _ _ _ _ _ ha
  intro w n b _
  obtain ⟨h,k⟩ := b.read ha v G L hp (tests G (a*b.R))
  exact h.trans k
```

经典分支有[14 条已核对路径](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1217)，[量子分支](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoScales.lean#L47)有[15 条已核对路径](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1233)。圆空间中从指定路径到极小值的[选择结论](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/CapArea.lean#L79)另有[7 条已核对路径](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1259)。第 46 节列出了它需要的面积估计输入。

---

### B.16　扫描优化后的反例

[面积界](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ArcTest.lean#L80)的[10 条已核对路径](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1274)核对独立端点、弧线导数、积分次序和管状邻域极限。由此得到 [HalfLeaf.lean](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/HalfLeaf.lean#L95) 的[10 条已核对路径](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1293)。下式的 `f` 给出几何资料，`e` 为振幅界。

```lean
theorem integrated (half : s.volume = 1/2) :
    1 + 5/4*ε^2 ≤ s.moment ε 1 ∧ 1 + ε^2 ≤ s.moment ε (-1) := by
  obtain ⟨t,u⟩ := images e f half
  obtain ⟨x,y⟩ := comparison_average f e
  constructor
  · nlinarith [(small_d e).2.2,mul_le_mul_of_nonneg_left t (sq_nonneg ε)]
  · nlinarith [mul_le_mul_of_nonneg_left t (sq_nonneg ε)]
```

[扫描总量界](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/AllSweeps.lean#L92)的[12 条已核对路径](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1305)还使用标准球面扫描。[同一宇宙反例](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Separated.lean#L72)的[20 条已核对路径](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1319)连到引力解、体积历史和预测误差。

### B.17　从可辨识性到观测到的差值

[Minimized.lean](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Minimized.lean#L65) 的[19 条已核对路径](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1341)由正参照和三个方向增益读回上述差值。

```lean
theorem gap_from_gains (hg : 0 < G) (e : small ε) :
    let i := reference (detector p q j r) z
    let F := S.received i (detector p q j 0).even G 1
    let H := S.received i (detector p q j π).even G (-1)
    0 < i ∧ (∀ t u, i = reference (detector p q j t) u) ∧
      H = ENNReal.ofReal ((1+ε^2)/G) ∧ F ≠ ⊤ ∧ H < F ∧
      ε^2/(4*G) ≤ F.toReal - H.toReal := by
  dsimp only
  rw [S.recovered p q j unique sep r z, S.recovered p q j unique sep r z]
  exact ⟨Tomography.anchor p q j unique sep r z,
    fun t u => Tomography.all_gains p q j unique r t z u,
    (S.bounds hg e).2.2,S.separated hg e⟩
```

定理 43 的下界不使用称序守恒。定理 44 则用守恒参照从不完整的后期读数中恢复质量。

---

### B.18　双速率与同一历史中的精确差

[分割面估计](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpLeaf.lean#L74)的[12 条证明路径](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1398)包括高度矩、体积偏差和面积补偿。[两种极轴的计算](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/OptimalPair.lean#L65)有[14 条证明路径](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1432)。这里 `d` 提供两种扫描。`c` 提供类内任意扫描在半体积处所需的几何资料。

```lean
theorem two_speed {ρ G : ℝ} (hr : 0 < ρ) (hg : 0 < G) (c : S.smooth w) :
    S.E w (ρ/(2*G)) 1 = ENNReal.ofReal (ρ/G*(1+w.v^2-2/3*w.v*w.s-16/15*w.s^2)) ∧
    S.E w (ρ/(2*G)) (-1) = ENNReal.ofReal (ρ/G*(1+(w.v-w.s)^2)) := by
  obtain ⟨a,b⟩ := exact_pair d w (by positivity : 0 < ρ/(2*G)) c
  rw [a,b,w.exact_form.1,Rates.reverse]
  constructor <;> congr 1 <;> ring
```

在原来的周期解上，[具体差值](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ExactVisits.lean#L68)的[9 条证明路径](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1448)还核对了新旧曲面质量定义的一致性。

```lean
theorem optimized_gap :
    (S.E G 1).toReal - (S.E G (-1)).toReal = 3*ε^2/(5*G) := by
  obtain ⟨a,b⟩ := both e S d c hg
  rw [a,b,ENNReal.toReal_ofReal (by positivity),ENNReal.toReal_ofReal (by positivity)]
  ring
```

[完整体积历史的两点误差](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ExactVisits.lean#L74)有[5 条证明路径](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1459)。先由几何算出差值，随后才用观察者的输入相同得到预测限制。

**检查顺序。** 第一段中的两个值分别对应剪切与体积速率同号和异号。第二段把半径置一，并代入第 41 节的速率。代码中的扩展非负实数允许任意扫描有无限变差。只有在两个有限值已经求出后才转回实数做减法。

---

### B.19　两根标尺的完整推导

[TwoRods.lean](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoRods.lean#L50) 的[16 条证明路径](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1477)连到切片可辨识性、参照、两个标尺和优化。`report` 只读取半径、引力单位、早期参照和两项对称增益。

```lean
theorem physical (ha : 0 < scale p t) (hf : f p t = 0)
    (ht : τ^2 = 1) (hv : speed p t = τ*w.v)
    (hk : k = 1 ∨ k = -1) (hs : anisotropy p t = τ*(k*w.s)) (r z : ℝ) :
    let i := reference (detector m n j r) z
    let s := (detector m n j t).even
    let E := report (scale p t) G i (s (probe p t (π/2) (1/3))) (s (probe p t (π/2) 0))
    0 < i ∧ (∀ u x, i = reference (detector m n j u) x) ∧
    0 < E ∧ event S p G t = ENNReal.ofReal E ∧ value S p G t = E := by
  have hp := Tomography.anchor m n j unique sep r z
  have l := transport m n j (fun u => Tomography.complete (j u) Tomography.cstar
    (unique u) _) r t
  have decode (x : ℝ) (hx : 0 ≤ x) :
      √(squared (reference (detector m n j r) z) ((detector m n j t).even (τ*x))) = x := by
    rw [(l.decode hp _).2.2,mul_pow,ht,one_mul,Real.sqrt_sq hx]
  have eq : event S p G t = S.E w (scale p t/(2*G)) k := by
    unfold event
    rw [reversed p w ht hv hs]
    rfl
  have e := Family.two_speed d w ha hg c
  rw [← w.exact_form.1] at e
  obtain ⟨a,b⟩ := two_rods p ha hf
  refine ⟨hp,fun u x => Tomography.all_gains m n j unique r u z x,?_⟩
  have pos : 0 < w.target := by linarith [w.sizes.1]
  have rev : 0 < w.reverse := by unfold Rates.reverse; positivity
  dsimp only [value,report]
  rw [a,b,hv,hs,← mul_add,decode _ w.speeds.1,eq]
  rcases hk with h|h
  · rw [h,one_mul,decode _ (add_nonneg w.speeds.1 w.nonneg),(branches w).1,e.1,
      ENNReal.toReal_ofReal (by positivity)]
    exact ⟨by positivity,rfl,rfl⟩
  · rw [h,neg_one_mul,← sub_eq_add_neg,decode _ (by linarith [w.ordered,w.nonneg] :
      0 ≤ w.v-w.s),(branches w).2,e.2]
    change 0 < scale p t/G*w.reverse ∧ _ ∧
      (ENNReal.ofReal (scale p t/G*w.reverse)).toReal = _
    exact ⟨by positivity,rfl,ENNReal.toReal_ofReal (by positivity)⟩
```

---

### B.20　双标尺反演的稳定性

[平方坐标中的最优性](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpConstant.lean#L35)有[8 条证明路径](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1544)。它给出充要条件。系数对全部允许输入对有效，当且仅当它至少为 $41/18$。[边界扰动](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpConstant.lean#L17)给出必要性，[跨分支的估计](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/AxisSwitch.lean#L50)使充分性也包括穿过折点的情形。

以下[归一化读数估计](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpConstant.lean#L77)有[7 条证明路径](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1554)。这里 `band` 规定速率范围，`ratio` 是式（209）前定义的归一化增益。每一项都先换算到平方速率，再用最优的平方坐标估计。

```lean
theorem normalized {v p u q : ℝ} (h : band v p) (k : band u q) :
    |inferred v p-inferred u q| ≤
      (41/18)*(1001/1000)*max |ratio v-ratio u| |ratio p-ratio q| := by
  have s := box h
  have t := box k
  rw [mul_assoc]
  apply (stable h k).trans
  apply mul_le_mul_of_nonneg_left _ (by norm_num)
  exact max_le ((invert (by linarith [s.2.1] : v^2 ≤ 9/40000)
    (by linarith [t.2.1] : u^2 ≤ 9/40000)).trans
    (mul_le_mul_of_nonneg_left (le_max_left _ _) (by norm_num)))
    ((invert s.2.2 t.2.2).trans (mul_le_mul_of_nonneg_left (le_max_right _ _) (by norm_num)))
```

这一界比较两个可行的实数输入对。把仪器的噪声模型、正参照的不确定度和曲率半径的误差也转换成区间，需要另外的实验资料。

当两个速率同时为零时，指示最优极轴的分支标记没有唯一意义，但两套质量读数相同。这里的稳定性控制总量误差，不要求从带噪声的读数中可靠辨认哪条轴取得最小。

---

### B.21　一个联合反例

[四次访问的场方程](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L71)有[11 条证明路径](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1495)。计算使用原解和新解共同满足的导数与范围条件。先证明这些条件，再在各自的历史上确定读数和质量。

[单标尺的误差下界](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L80)有[15 条证明路径](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1519)。这里 `w` 固定方向系数和振幅，`hl` 将实际标尺的地点和方向与此系数相连，`hc` 保证附加标签在同一条历史上不变。`F` 可任取。

```lean
theorem obstruction :
    (∀ t x θ, 0 < sin x → sin θ ≠ 0 → ein w t x θ = source w t x) ∧
    (∀ t x θ, 0 < sin x → euler w t x θ = 0) ∧
    (∀ t x, Warp.strict (density w t x) (j w t x) (firstP w t x) (secondP w t x)) ∧
    0 < w.threshold G ∧ w.threshold G ≤ w.worst S G (w.guess tag F x r) := by
  obtain ⟨f,g,h⟩ := w.fields
  have e := w.positive
  exact ⟨f,g,h,by unfold threshold; positivity,w.one_probe S tag F d c hg hl hc⟩
```

[取等构造](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L55)有[6 条证明路径](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1536)，没有调用误差下界。该构造在两个不同读数处分别输出一对能量的中点。下界与取等在数学上分开，审查时也检查两者之间的依赖关系。

这些代码块逐行取自所链接的源码。省略的节变量、空间和函数定义在各模块中给出。

实际核对时，可以先读单标尺输入相同的证明，再读质量表的证明。前者只需计算方向投影和内禀度规，后者才用到分割面估计。两条路径在误差比较处汇合。

---

## 附录 C　机器验证结果与复验方法

### C.1　重验记录

[证明版本 e9792573447c](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder.lean) 使用 Lean 4.24.0 与锁定的 Mathlib。独立复算使用 Python 3.12.16、SymPy 1.14.0 和 mpmath 1.3.0 [19–21]。下表据[本次运行](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/RESULTS.txt)汇总。

| 检验 | 运行结果 |
| --- | --- |
| 编译与内核重验 | 332 个模块，7,818 条声明，含 5,559 个定理常量 |
| 传递公理 | 仅 `propext`、`Classical.choice`、`Quot.sound` |
| 证明依赖 | 133 个入口，1,152 条路径，120 组依赖排除检查 |
| 论文对照 | 637 项，219 个编号公式，1,322 个不同的证明引用 |
| 代数与数值 | 30 组，181 个精确标量残差，56 项断言，21 次数值比较 |
| 五项补充复算 | 11 组 90 项、9 组 80 项、13 组 86 项、32 组 194 项、27 组 130 项精确残差 |

重验仅导入外部依赖，计数含生成的辅助定理。一条与上游相同的定理换名重验。自加公理、未完成证明及不安全或部分定义均使检查失败。依赖排除检查针对列明的名字，不能替代对物理前提的审查。

[第一组](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/REVIEW.txt)和[第二组](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/MOVING.txt)复算附录 D。[第三组](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PREDICTION.txt)复算预测、曲面质量和标量场反例。[第四组](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/RATE.txt)核对速率、曲率与物质方程。[第五组](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/SHARP.txt)复算双速率与四次访问。[48 项外部应用](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/Applications.lean)独立调用已构建的证明库。[63 项回归测试](https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/TESTS.txt)含故意损坏的公式、证明摘录、链接及应被拒绝的声明。

### C.2　如何复验

准备 Git、elan 与 Python 3.10 或更高版本。在仓库的 `symmetry-order/verification` 目录运行下列命令。首次运行需下载固定版本的依赖。

```sh
python -m pip install -r requirements.txt
python check_lean.py --fetch
python verify.py --check-files --lean
python check_lean.py --trace all
```

最后一行打印全部依赖路径。可把 `all` 换成 `Rate.whole` 单独检查定理 23。完整复验以 `AUDIT OK` 与 `Lean: passed.` 为结束标志。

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

这里 $G$ 只在本段表示群。因 $P$ 是希尔伯特–施密特正交投影，$w_G=\operatorname{Tr}[\rho\,P(\rho)]=\operatorname{Tr}[(P\rho)^2]$，故 $S=w_G$，$O=w_0-w_G$。后者由统计量做差得到，无需制备带负本征值的余项。见[交换算符](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L30)、[迹公式](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L38)与[两种制备](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L67)。

在闭合幺正演化下，纯度保持，分量可以互相转化。这里的序表示偏离指定对称性的强度。要度量结晶或热力学有序，须另证与相应序参量的关系。将两项除以总量使和恒为一会失去动力学检验能力。

例如对一个量子比特只平均恒等与相位翻转。对角纯态的读数是 $(S,O)=(1,0)$。等幅纯叠加态的平均为最大混合态，读数是 $(1/2,1/2)$。总量相同，两项都变了。这个例子也说明固定所选群是实验的一部分。

**从守恒到可重建性。** 对状态集上的读数 $I$ 与目标量 $E$，若要求任意两状态同读数就同能量，充要条件是实际取值域上存在 $F$ 使 $E=F\circ I$。逐个读数选取代表状态。等读数必等能量使函数值不依赖代表，反向代入即得。第 10.2 节的不同能级说明纯度不满足此要求。该[判据](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L93)检验信息是否足够。它不排除真实轨道受到额外动力学约束。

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

因此左侧趋零是两者能量按尺寸成比例的充要条件。剖面在小尺度可以完全不同。见[扩展极限](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L31)与[比例判据](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L92)。

同样，若从某项起左侧序列的绝对值不超过 $\delta$，则每单位长度能量之差的绝对值不超过 $C_G\delta$。读数差本身趋零还不够，因为两条不同有限能量的尾部本来就都趋于零。比较前必须乘相对探测长度。

若 $D_1(\lambda s)=D_0(s)$ 在充分大的 $s$ 成立，$\lambda>0$，则即使只知道基准仪器的读数，也有

$$
E_1=\lambda E_0 .
$$

这是把同一极限沿伸缩后的自变量求值。若同一物理长度上的曲线尾部也相等，且 $0<E_0<\infty$，就有 $\lambda=1$。见[伸缩公式](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L48)、[仪器读数](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L58)与[刚性结论](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L64)。

例如，同一无量纲星团剖面取两种长度，空间度规乘 $\lambda^2$，体积元乘 $\lambda^3$，曲率强度乘 $\lambda^{-2}$。代入式（18）、（19），两条曲线各自横向伸缩，两个对数积分分别不变。附录 A.1 的 $E=a/(16G)$ 随 $a$ 加倍。[这项比较](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L114)不能解释成同一物体的膨胀过程。下面对运动度规重新计算。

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

从[归一化](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Separated.lean#L93)、[联络唯一性](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Separated.lean#L129)和[逐项微分](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Separated.lean#L214)可追至[截面曲率](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Evolving.lean#L102)与[场张量](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Separated.lean#L238)。这一步不假设时间平移对称性，也没有把第 12 节只适用于固定空间的公式移到运动切片上。

---

### D.4　由局部响应恢复球内质量

记 $U=\dot R=HR$，$Q=R'$。用球对称中的米斯纳–夏普质量 [12, 13] 作为比较量，代入面积半径梯度的模方得

$$
m=\frac{R}{2G}(1+U^2-Q^2)
=\frac{R^3}{2G}(K_t+H^2).
$$

这是给定球面的几何量。其定义独立于作用量端点项。固定空间时膨胀项为零。运动时即使已知道内禀曲率，仍要获得角向膨胀率的大小。见[两个方向导数](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L33)和[球质量分解](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L50)。

在空间积分以前，取式（18）的两个局部响应 $w_S,w_O$。令 $\bar K=(K_t+2K_r)/3$。固定正探测长度 $s$，将 $\phi(z)=z^2/(1+z^2)$ 反演为

$$
b_s(w)=\frac{1}{s^2}\sqrt{\frac{w}{1-w}},\qquad
b_s(w_S)=|\bar K|,\quad b_s(w_O)=\frac{\sqrt2}{3}|K_t-K_r|.
$$

第二式来自三个主值的均方偏差。另记 $\sigma$ 和 $\tau$ 为 $\bar K$ 和 $K_t-K_r$ 的符号，零点取正。由两个线性组合解出

$$
K_t=\sigma b_s(w_S)+\sqrt2\,\tau b_s(w_O).
$$

代入球质量式即可在这个球面上恢复 $m$。见[反演](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L31)、[切向曲率](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L49)与[局部恢复定理](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L80)。此处需要两项、符号与运动数据，所用信息多于空间积分后的称序总和。

在强度有限时，响应严格小于一，分母有定义。接近饱和时该反演可能放大测量误差。第 15.5 节的误差定理针对积分曲线的大尺度尾部，在这里不能充当局部反演的噪声界。

**符号缺失的检验。** 以同一曲率单位计，取 $(K_t,K_r)=(5,2)$ 或 $(1,4)$。两者均值都为 $3$，偏差强度都为 $\sqrt2$，每个探测长度上两项读数都相同，但切向曲率不同。这是[点上的代数反例](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L64)，没有声称两组值都满足第 12 节的全部整体条件。

---

### D.5　何时球面平衡可以延伸到总量

取径向正交基矢指向外方。记 $p=T_{11}$，$j=T_{01}$，故外向能流密度为 $-j$。固定随体坐标 $x$，有 $\dot U=\beta R$、$\dot Q=(H-H_\parallel)Q$。对 D.4 的几何质量直接求导，再代入两项爱因斯坦方程，得

$$
\dot m=\frac{R^2}{2G}(-U G_{11}+Q G_{01})
=4\pi R^2(-pU+jQ).
$$

当 $j=0$ 时，$dm=-p\,4\pi R^2dR$。右端涉及面积半径变化。$4\pi R^2dR$ 通常不同于弯曲切片的固有体积变化。见[几何求导](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L86)、[通量项](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L99)与[压力功](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L109)。

**径向端判据。** 选定用 $x\to\infty$ 的球质量极限定义总量的径向端。设对足够大的每个 $x$，两时刻间度规规则、上述场方程成立、下列被积函数在时间区间上可积。直接在有限球上积分得

$$
W_x=\int_{t_0}^{t_1}4\pi R^2 N(-pU+jQ)\,dt
=m(t_1,x)-m(t_0,x).
$$

给定有限初值 $m(t_0,x)\to E_0$，则对于每个实数 $E_1$，

$$
m(t_1,x)\to E_1\quad\Longleftrightarrow\quad W_x\to E_1-E_0 .
$$

特别地，严格守恒等价于 $W_x\to0$。证明只作极限加减。无需交换时间微分与无穷远极限。D.4 的恢复值也满足这一[双向判据](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L88)。

检验时应同时保留两项的符号。若压力功与穿面能流抵消，极限也可以为零。若只知道没有能流穿越随体球面，仍须检验压力功。第 12 节的固定球面在这一点上有更强的几何限制。

若 $R\to\infty$ 且 $m\to E$ 有限，D.4 还要求 $K_t=-H^2+2GE/R^3+o(R^{-3})$。这是有限性的后果。[必要极限](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L121)不能反过来单凭称序守恒推出。闭合三球面没有这样的无穷远端。

---

### D.6　同一系统整体伸缩的充要条件

在 D.3 中改用固有时间，令 $N=1$，$X=Y=a(t)>0$，固定剖面 $f$，并令 $f(x)\to\infty$。这里 $x,f$ 无量纲，$a$ 有长度量纲。用 $f_x$ 表示坐标导数。代入 D.4 得

$$
m(t,x)=\frac{a f}{2G}\left[1+\dot a^2 f^2-f_x^2\right].
$$

**尺度判据。** 取两个时刻，下标表示在相应时刻取值。假设初始球质量极限 $E_0$ 是实数。对任意实数 $E_1$，下列[等价关系](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L58)成立。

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

两时刻的球质量若都有有限极限，右侧括号必须为零。反过来，括号为零时，任意半径的球质量都已按比例变化，取极限即可。见[有限球恒等式](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L47)和[剖面极限](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L34)。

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

**第一步　加速度。** D.6 给出邻域内 $\dot a^2$ 恒定。若 $\dot a_*\ne0$，求导得 $\ddot a_*=0$。若 $\dot a_*=0$，则邻域内速度处处为零，仍有 $\ddot a_*=0$。这一步同时覆盖静止情形。见[两种速度的证明](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L179)。

**第二步　径向导数。** 以下量均取在 $t_*$。有限性给出

$$
f_x^2=1+\dot a^2 f^2-\frac{2Gm}{af},
\qquad \frac{2Gm}{af}\longrightarrow0 .
$$

所以在外层 $f_x^2>1/2$。又因 $f\to\infty$，从任意外层点出发，都能在更远处找到较大的函数值。由中值定理，两点间某处 $f_x>0$。导数连续且在外层无零点，故整个外层 $f_x>0$。见[向外递增的推导](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L142)。

以上两步分开使用时间和空间条件。第一步要比较相邻时刻，第二步只用一个时刻的质量极限和空间正则性。均未假定质量符号或半径向外单调。

---

### D.7.1　质量与半径的比值和乘积

**第三步　沿两个方向取零向量。** 在 $t_*$ 写

$$
R=af,\qquad A=\dot a^2 f-f_{xx},\qquad
B=1+\dot a^2 f^2-f_x^2 .
$$

此处 $A,B$ 只用于简写。将 $\ddot a=0$ 代入 D.3 的场张量，分别取[径向收缩](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L78)和[切向收缩](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L214)，得到

$$
\mathcal N_r=\frac{2A}{a^2 f},\qquad
\mathcal N_\theta=\frac{fA+B}{a^2 f^2}.
$$

因为 $m=RB/(2G)$ 且 $B_x=2f_x A$，对不同的半径权重求导给出

$$
\partial_x(m/R)=\frac{a^2 f f_x}{2G}\mathcal N_r,\qquad
\partial_x(mR)=\frac{a^4 f^3 f_x}{G}\mathcal N_\theta .
$$

两个系数在外层都严格为正。见[比值的导数](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L95)和[乘积的导数](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L231)。

**第四步　极限。** 若 $\mathcal N_r\ge0$，则 $m/R$ 在外层不减。又因 $m$ 有有限极限而 $R\to\infty$，比值趋于零，故在外层只能非正。于是 $E_*\le0$。这就证明了[径向界](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L200)。

若 $\mathcal N_\theta\ge0$，则 $mR$ 在外层不减。固定其中一点 $x_0$，有

$$
m(x)\ge\frac{m(x_0)R(x_0)}{R(x)}\longrightarrow0
\qquad (x\to\infty).
$$

故 $E_*\ge0$。见[切向界](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L251)。合并两界后，将 D.6 用于任一尺度为正且有有限质量极限的时刻，得到[跨时刻结论](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L287)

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

由[一阶导数](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L27)和[二阶导数](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L34)可见，远处 $f,f_x>0$，且 $f\to\infty$。见[无界性](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L42)和[外层正则性](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L46)。

**先求质量。** 代入 D.6，整理为关于 $y$ 的多项式，得到

$$
m=\frac{t}{2G}(1-y^2/4+b y^3)(6b+b y^2/2-3b^2 y^3),
\qquad E(t)=\frac{3bt}{G}.
$$

因此任意 $b$ 都给出有限极限。见[有限球公式](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L51)和[极限](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L63)。

**再检验两个条件。** 分别代入 D.7.1 的收缩公式，得到

$$
\mathcal N_r=\frac{-6b y^2}{t^2 f},\qquad
\mathcal N_\theta=\frac{b y(3+5y^2/4-6b y^3)}{t^2 f^2}.
$$

圆括号趋向 $3$。足够远处，径向条件等价于 $b\le0$，切向条件等价于 $b\ge0$。见[两项收缩](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L72)、[符号检验](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L92)和[参数族定理](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L113)。

| 参数 | 径向收缩 | 切向收缩 | 端质量 |
| --- | --- | --- | --- |
| $b>0$ | 负 | 正 | 正，随时间增加 |
| $b=0$ | 零 | 零 | 始终为零 |
| $b<0$ | 正 | 负 | 负，随时间减小 |

中间一行还可逐点检验。当 $b=0$ 时，任一正则球面的质量与爱因斯坦张量均为零，且 $\dot a=1$。见[真空实现](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L125)。

所以，有限性和两种零能量条件相容，零端质量并不迫使尺度恒定。这族例子只规定了外层几何，未要求存在正则中心，也未给出整个闭合宇宙的能量定义。

---

### D.8　紧致孤立空间可以有两项同时增长

取空间 $S^1\times S^2$，令 $z$ 的周期为 $2\pi$。对 $t,b>0$ 取

$$
d\ell_4^2=-dt^2+t^2dz^2+b^2d\Omega^2 .
$$

空间紧致无边界。变换 $T=t\cosh z$，$Z=t\sinh z$ 表明前两维局部平直。识别 $z$ 相差一个周期的点相当于作等距变换。纵向膨胀，球面半径不变。见[紧致性](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L40)和[局部度规恒等式](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L50)。

把 $N=1,X=t,Y=b,f=1$ 代入 D.3。混合爱因斯坦张量为 $b^{-2}\operatorname{diag}(-1,-1,0,0)$。源与第 20.2 节相同，$\epsilon=1/(8\pi Gb^2)$，纵向压力为 $-\epsilon$，横向压力与能流为零。主导能量条件成立。每个对称球的质量都是 $b/(2G)$。该球质量没有包含沿圆周相隔的所有位置。见[从度规到场与读数](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DynamicExamples.lean#L49)。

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

任意固定正尺度上两项都严格增长，两个对数积分也分别严格增长，且在每个有限正时刻都有限。见[周期积分](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L97)、[精确系数](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L81)和[严格不等式](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L146)。这否定的是本曲率定义在任意孤立系统中的守恒性。

---

### D.9　相同的空间切片可以有不同的能量关系

取闭合宇宙的共形时间 $\eta$。写 $v=da/d\eta$，$w=dv/d\eta$。令 $N=X=Y=a(\eta)$，$f(\chi)=\sin\chi$。圆三球面的两项读数为

$$
D_S(s;a)=\frac{2\pi^2a^3s}{a^4+s^4},\qquad D_O=0,\qquad J_S+J_O=\frac{\pi^3}{\sqrt2}.
$$

同一 $s$ 上，$a=s$ 和 $a=2s$ 时的总读数分别是 $\pi^2$ 和 $16\pi^2/17$。见[局部投影](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DynamicExamples.lean#L89)、[对数积分](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L25)和[定长检验](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L40)。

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

![图 19　左图改变切片半径，横轴是探测长度。右图改变物理半径，比较尘埃与辐射的物质能量。标记处的横坐标均为二分之一。](figures/size.svg)

*图 19　左图改变切片半径，横轴是探测长度。右图改变物理半径，比较尘埃与辐射的物质能量。标记处的横坐标均为二分之一。*

两种解都满足 $dE_{\mathrm{mat}}=-p\,d(2\pi^2a^3)$。压力做功解释了差别。见[度规方程](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DynamicExamples.lean#L122)、[尘埃](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L70)、[辐射](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L90)与[功率恒等式](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L116)。

---

### D.10　相同读数与实际守恒的区别

**闭合切片的简并。** 固定随体球 $\chi$。由 D.4 及 D.9 的第一条场方程，

$$
R=a\sin\chi,\qquad
m=\frac{R}{2G}\left(1+\frac{v^2\sin^2\chi-a^2\cos^2\chi}{a^2}\right)
=\frac{4\pi}{3}\epsilon R^3 .
$$

尘埃取 $\eta=\pi/2$，辐射取 $\eta=\pi/6$。二者都在膨胀，半径都是 $a=L/2$。两条完整空间响应逐点相同。辐射的物质能量却等于尘埃的两倍，在 $\chi=\pi/2$ 的球质量也是两倍。按 D.1，加入物理半径仍不能从这两条曲线统一重建物质能量或该球质量。见[球质量公式](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L136)、[两套度规的比较](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ExpandingExamples.lean#L24)与[不可重建性](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L177)。

**单条轨道上的检验。** 另取非紧、空间平直的辐射解，以固定的长度单位写成 $N=X=Y=\eta>0$、$f(x)=x$。D.3 给出

$$
8\pi G\epsilon=3/\eta^4,\quad p=\epsilon/3,\qquad
K_t=K_r=0,\qquad m(\eta,x)=\frac{x^3}{2G\eta}.
$$

所有时刻、所有正探测长度上，两个分量及其对数积分均为零。任一 $x>0$ 的球质量却严格下降，随 $x\to\infty$ 发散。见[场方程](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ExpandingExamples.lean#L70)与[轨道反例](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ExpandingExamples.lean#L110)。守恒的空间信号既不能保证球质量不变，也不能保证径向端具有有限总量。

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

\[21\] 本文配套 Lean 证明。[固定的源文件与内核重验程序](https://github.com/beiyu252/papers/tree/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal)，提交 e9792573447c，2026 年 12 月 27 日。

### 附录 D 补充文献

\[22\] A. K. Ekert, C. Moura Alves, D. K. L. Oi, M. Horodecki, P. Horodecki and L. C. Kwek. Direct estimations of linear and nonlinear functionals of a quantum state. [Physical Review Letters 88, 217901 (2002)](https://doi.org/10.1103/PhysRevLett.88.217901).

\[23\] S. M. Carroll. Lecture notes on general relativity. [arXiv:gr-qc/9712019 (1997)](https://arxiv.org/abs/gr-qc/9712019), §8.

---

## 参考文献　预测实验与引力动力学

### 二元实验与量子估计

\[24\] M. D. Reid and R. C. Williamson. Information, divergence and risk for binary experiments. [Journal of Machine Learning Research 12, 731–817 (2011)](https://jmlr.org/papers/v12/reid11a.html).

\[25\] S. D. Personick. Application of quantum estimation theory to analog communication over quantum channels. [IEEE Transactions on Information Theory 17, 240–246 (1971)](https://doi.org/10.1109/TIT.1971.1054643).

\[26\] S. L. Braunstein and C. M. Caves. Statistical distance and the geometry of quantum states. [Physical Review Letters 72, 3439–3443 (1994)](https://doi.org/10.1103/PhysRevLett.72.3439).

### 柯西问题、曲面质量与宇宙模型

\[27\] Y. Choquet-Bruhat and R. Geroch. Global aspects of the Cauchy problem in general relativity. [Communications in Mathematical Physics 14, 329–335 (1969)](https://doi.org/10.1007/BF01645389).

\[28\] S. W. Hawking. Gravitational radiation in an expanding universe. [Journal of Mathematical Physics 9, 598–604 (1968)](https://doi.org/10.1063/1.1664615).

\[29\] H. Andréasson. The Einstein–Vlasov system/kinetic theory. [Living Reviews in Relativity 14, 4 (2011)](https://doi.org/10.12942/lrr-2011-4).

\[30\] G. F. R. Ellis and M. S. Madsen. Exact scalar field cosmologies. [Classical and Quantum Gravity 8, 667–676 (1991)](https://doi.org/10.1088/0264-9381/8/4/012).

---

## 参考文献　切片条件与曲面质量

### 局域代数的时间切片条件

\[31\] R. Brunetti, K. Fredenhagen and R. Verch. The generally covariant locality principle – A new paradigm for local quantum field theory. [Communications in Mathematical Physics 237, 31–68 (2003)](https://doi.org/10.1007/s00220-003-0815-7).

式（66）对一个指定历史代数逐态检验均方逼近。文献 [31] 的时间切片公理涉及因果嵌入所诱导的代数映射。第 35 节说明两者的联系和量词差别。

### 引力曲面量的选择

\[32\] S. A. Hayward. Quasilocal gravitational energy. [Physical Review D 49, 831–839 (1994)](https://doi.org/10.1103/PhysRevD.49.831).

\[33\] M.-T. Wang and S.-T. Yau. Quasilocal mass in general relativity. [Physical Review Letters 102, 021101 (2009)](https://doi.org/10.1103/PhysRevLett.102.021101).

\[34\] R. J. Epp. Angular momentum and an invariant quasilocal energy in general relativity. [Physical Review D 62, 124018 (2000)](https://doi.org/10.1103/PhysRevD.62.124018).

文献 [28]、[32] 与式（73）、（80）的比较见第 37 至 38 节。文献 [33]、[34] 讨论不同的参考几何与标定。式（84）另行规定如何把多张曲面的测量合并为总体读数。

---

## 参考文献　泛函延拓与曲面估计

### 从序界到态

\[35\] J. B. Conway. *A Course in Functional Analysis*. 2nd ed. [Graduate Texts in Mathematics 96, Springer (1990)](https://doi.org/10.1007/978-1-4757-4383-8).

文献 [35] 提供线性泛函延拓和算子代数的背景。第 44 节的式（134）在直积空间中给出所用的锥。Lean 中具体的[正延拓步骤](https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Margin.lean#L88)可从定理 36 的证明入口到达。

### 从体积到面积

\[36\] R. Osserman. The isoperimetric inequality. [Bulletin of the American Mathematical Society 84, 1182–1238 (1978)](https://doi.org/10.1090/S0002-9904-1978-14553-4).

\[37\] J. M. Lee. *Introduction to Smooth Manifolds*. 2nd ed. [Graduate Texts in Mathematics 218, Springer (2013)](https://doi.org/10.1007/978-1-4419-9982-5).

第 46 节只使用半体积处取得等号的面积下界。文献 [36] 综述等周问题。[37] 中的管状邻域定理为光滑边界附近的符号距离坐标提供依据。正文另外计算由随机测地线得到的常数。
