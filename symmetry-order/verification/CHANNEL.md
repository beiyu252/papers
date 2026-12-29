# 物理隔离能保留历史信息吗？

**从量子装置的短时响应到含引力的总量读数**

预印本　·　称序守恒定律第 5.3 版补论　·　2026 年 12 月 29 日

在封闭空间内，装置会改变它所测量的几何，几何又会改变装置的量子态。若两种制备原本可区分，一段时间后还能区分吗？这种能力能否在不同时刻给能量读数提供同一参照？

**主要结果。** 对可以依时变化、按时间次序复合的联合读出，检验极短一步的两项效应。第一项是未收回的概率，第二项是各读数相对于初始值的均方扰动。只要在每个有限时间段上，两者除以步长后都一致趋零，全部联合观测量就能双向传递。证明使用区间二分，允许无限维代数，不需要预设逆演化、可微生成元、时间平移对称性或能量守恒。

$$
S_t+O_t=I(p,q)=S_s+O_s .
$$

这里的称与序是两项独立优化的预测收益。上式给出跨时传递的参照。把它用于四次发送，可以读出依各方向标尺及伸缩率而定的引力总量。在给定的空间标定下，静止时两次读数相等。能量的单位、引力耦合、标定选择和积分有限性各有自己的物理内容。

**界限。** 我们构造了一个保概率的退相位通道。它保持圆球宇宙的场方程和几何读数，却降低镜像制备的称序和。仅凭无外部边界无法保证上述短时条件。

[主论文](https://github.com/beiyu252/papers/blob/main/symmetry-order/paper.md) 的 G.1–G.64 给出场方程、反例和标定的完整推导。本补论给出多通道推广及其独立的 Lean 核查。

---

## 1　称和序各测量什么

在含单位元的复 $C^*$ 代数 $A$ 中，把装置、系统和可观测的几何寄存器放在一起。对等先验制备 $p,q$，标签分别为正一和负一。取自伴评分 $x$。令

$$
L(x)=\frac{p(x)-q(x)}2,\qquad C(x)=\frac{p(x^2)+q(x^2)}2 ,
\tag{1}
$$

$$
I(p,q)=\sup_x\big[L(x)-C(x)/2\big] .
\tag{2}
$$

这是相对于猜零最优平方损失改进量的一半。它取决于制备对和允许的评分。一个量子态并不独自指定这个实验。

**两个独立的优化问题。** 给辅助通道一个可测的非负代价 $D$。对两路评分使用同一目标

$$
F(x,y)=L(x)-\tfrac12[C(x)+D C(y)] .
\tag{3}
$$

称取两路用同一评分时的上确界，序取代价正交补上的上确界。后者可沿 $(Dz,-z)$ 计算。由线性和二次齐次性分别缩放最优序列，得到

$$
\begin{aligned}
S&=\sup_z F(z,z)=I/(1+D),\\
O&=\sup_z F(Dz,-z)=DI/(1+D) .
\end{aligned}
\tag{4}
$$

零代价时第二个上确界为零。一般情形可先除去代价的零空间。上式刻画了两路读数对共同变化和差异的响应，不能直接解释成任意物体的绝对对称度与有序度。

配方只证明同一事件的分解。要比较两个时刻的和，还须证明可选评分及其代价可以一起传递。第 2–5 节给出这一步。

Lean　[代价分解](https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Gains.lean#L64)　[联合代价](https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Joint.lean#L65)

---

## 2　对每一短步做两个检验

设 $P_{uv}$ 把时刻 $v$ 的可观测量拉回 $u$。在一个实时间区间上，各映射有界、复线性，并满足

$$
P_{uv}P_{vw}=P_{uw},\qquad u\le v\le w .
\tag{5}
$$

同一过程适用于所有制备。若只观察子系统，有记忆的装置未必满足这个复合律。此时需要把记忆并入联合状态，或另行检验复合律。

记 $Q=P_{uv}$，$h=v-u$。第一项测未返回的单位效应，第二项测一个探针的均方变化。用星号表示伴随。

$$
\begin{aligned}
V_Q(x)&=Q(x^*x)-Q(x)^*Q(x),\\
N_Q(x)&=Q(x^*x)-Q(x^*)x-x^*Q(x)+x^*Q(1)x .
\end{aligned}
\tag{6}
$$

**短时响应假设。** 对每个紧时间段及任意 $\epsilon>0$，可选 $\delta>0$，使该段内 $0\le h\le\delta$ 的每一步保持伴随，并且对所有 $x\in A$ 都满足

$$
\begin{aligned}
Q(1)&\le1,\qquad V_Q(x)\ge0,\\
\|1-Q(1)\|&\le\epsilon h,\qquad
\|N_Q(x)\|\le\epsilon h\|x\|^2 .
\end{aligned}
\tag{7}
$$

第一行来自无放大的量子仪器。第二行是可被实验推翻的物理假设。两项分别限制外泄和内部随机扰动。时间步、输入和所有单位范数探针共用同一个界。这里只约束短步，未规定任一有限时段内制备信息的变化。

形式定义见 [单步检验](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1029) 与 [时间段条件](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1077)。

---

## 3　可以独立标定的仪器条件

在有限分支的仪器模型中，每个短步给出一组振幅。分支数可以随步长和时刻变化。假定

$$
Q(x)=\sum_j W_j^*xW_j,\qquad \sum_j W_j^*W_j\le1 .
\tag{8}
$$

**引理 1（分支校验）。** 选任意与所有探针对易的参考振幅 $Z_j$。若未回收的概率满足式（7），且

$$
4\sum_j\|W_j-Z_j\|^2\le\epsilon h ,
\tag{9}
$$

则式（7）中其余条件成立。

**证明。** 令 $y=Q(x)$。展开非负平方得到

$$
\begin{aligned}
V_Q(x)&=\sum_j(xW_j-W_jy)^*(xW_j-W_jy)\\
&\quad +y^*(1-Q(1))y,\\
N_Q(x)&=\sum_j[x,W_j]^*[x,W_j] .
\end{aligned}
\tag{10}
$$

第一式给出正性。第二式中把 $W_j$ 换成 $W_j-Z_j$ 不改变对易子。逐项取范数，每个对易子至多为 $2\|x\|\|W_j-Z_j\|$。求和即得结论。

例如，在有界耦合的有限通道中，若各分支偏离参考的幅度至多与步长成正比，且相应系数的平方和一致有界，就满足式（9）。未观测的端口也可由其泄漏振幅的平方和检验。

参考振幅给出一个充分检验。换一组分支表示会改变它的数值。式（6）仅依赖实际读出映射，因而不受这种改变影响。

Lean　[平方展开](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L974)　[正性](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L986)　[对易子](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L449)　[分支界](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1046)

---

## 4　从短步到整个时间段

**定理 1（无穷小检验的有限时结论）。** 在式（5）和式（7）下，对所有 $s\le t$，映射 $P=P_{st}$ 保持伴随，并满足

$$
\|P\|\le1,\qquad P(1)=1,\qquad V_P(x)=0 .
\tag{11}
$$

**证明。** 先在一步上使用正性和 $C^*$ 恒等式，

$$
\|Qx\|^2\le\|Q(x^*x)\|\le\|Q\|\|x\|^2 .
$$

取上确界给出收缩性。对给定精度，反复二分直至每段都满足短步检验。由复合律，收缩性和保持伴随传到整个时间段。对相邻两步 $Q,R$ 有

$$
QR(1)-1=Q(R(1)-1)+Q(1)-1 .
\tag{12}
$$

于是总缺额的范数至多为 $\epsilon(t-s)$。精度任意，总缺额必为零。这个结论对每个子段也成立。

现在用已经证明的单位效应守恒得到

$$
N_Q(x)=V_Q(x)+(Qx-x)^*(Qx-x) .
\tag{13}
$$

两项均非负，故分别满足同一个短步上界。对平方偏差还有精确的复合公式

$$
V_{QR}(x)=Q(V_R(x))+V_Q(Rx) .
\tag{14}
$$

由收缩性逐段相加，总偏差的范数至多为 $\epsilon(t-s)\|x\|^2$，也必须为零。整个证明没有对映射求时间导数。

Lean　[二分](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1005)　[收缩](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1127)　[单位效应](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1155)　[平方偏差](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1193)

---

## 5　历史态的可辨识性和称序守恒

**定理 2（完整评分）。** 每个 $P_{st}$ 都是保单位元的星自同构。允许一切联合自伴评分时，同一过程在终点的期望值记录确定区间内全部较早记录。式（4）的和在不同时间、不同代价下保持不变。

**证明。** 取 $\epsilon=1$，进一步二分使每步 $h\le1/4$。由式（13）得

$$
\|Q-\mathrm{id}\|\le\sqrt h\le\tfrac12 .
\tag{15}
$$

每步有诺伊曼级数逆，有限次复合仍有逆。对 $V_P(x)=0$ 分别代入 $x+y$ 和 $x+\mathrm i y$，作复极化即可证明

$$
P(xy)=P(x)P(y) .
\tag{16}
$$

因此每个初始自伴评分都能在终点实现，平方也一同传递。若两个制备对所有终点评分给出相同期望，回搬后便对所有初始评分给出相同期望。较早的任何读数均能拉回初始代数，故两段历史在全体读数上相同。反向蕴含由取终点得到。

对任一制备对，评分集合双向对应。一阶和二阶矩使式（2）的优化值不变，再使用式（4），得到

$$
S_t+O_t=I(p,q)=S_s+O_s .
\tag{17}
$$

辨识指重复实验的期望值可以区分。非正交纯态仍不能靠一次测量无误区分。过程或可用代数随未知制备改变时，须重新检验证明的前提。

Lean　[可逆](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1174)　[极化](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1246)　[历史](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1311)　[称序守恒](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1291)

---

## 6　光滑过程的逐点判据

若仪器只给出每一事件的局部响应，可以改用第二个定理。设式（5）的映射保持伴随，沿时间三角形两变量分别按算符范数可微，边界用单侧导数。假定

$$
P_{ss}=\mathrm{id},\quad
\partial_tP_{st}=P_{st}D_t,\quad D_t(1)=0 .
\tag{18}
$$

末项等价于全部时刻保概率。这里 $D_t$ 是有界复线性生成元，允许依时变化。

**定理 3（等价判据）。** 对每个时刻和探针，下列三个全称命题等价。其一，短步 $N$ 的范数是步长的二阶小量或更小。其二，它的右导数为零。其三，所有 $P_{st}$ 保乘积。

**证明。** 首项推出次项。对次项在初始时刻求导并作复极化，得

$$
D_s(xy)=D_s(x)y+xD_s(y) .
\tag{19}
$$

对角线附近映射在线性算子代数中可逆。由复合律，可逆性在连通时间段上局部恒定，故处处可逆。微分复合律可得较早时间的导数。代入式（19）后，

$$
\partial_u P_{ut}=-D_uP_{ut},\qquad
\frac{d}{du}P_{su}\big((P_{ut}x)(P_{ut}y)\big)=0 .
\tag{20}
$$

比较两个端点得到保乘积。反向利用式（13）和范数可微性即得二阶界。另若式（8）在每个初始事件附近存在一组有限且右可微的振幅，初始的对易子平方和为零，每一项都为零。故每一项的右导数也为零。

Lean　[等价性](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L515)　[较早时间](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L178)　[多分支](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L549)　[联合评分](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L568)

---

## 7　量子装置怎样进入两个收益

装置既是测量者的工具，又是引力源。记 $X$ 为几何读数，$T$ 为装置应力，$\omega$ 为联合态。在固定单位下取自伴算符及非负余项 $R$，定义第二路的无量纲代价

$$
D_{\alpha\ell}=\omega((X+\alpha 1+\ell T)^2)+R .
\tag{21}
$$

这可用重复实验直接测量。即使两个算符不对易，令 $x=\omega(X), f=\omega(T)$，仍有

$$
\begin{aligned}
D_{\alpha\ell}&=(x+\alpha+\ell f)^2+R+\operatorname{Var}X\\
&\quad+\ell^2\operatorname{Var}T
+\ell\big[\omega(XT+TX)-2xf\big] .
\end{aligned}
\tag{22}
$$

应力的涨落和量子关联都会改变式（4）的两项。真实反作用还会改变几何和联合态本身，须由动力学另行确定。

**定理 4（四次读数）。** 在同一当下制备的副本上分别取 $\alpha,\ell=\pm1$。设当下称序和 $I_t>0$，先前保存的参照为 $i$。则

$$
\frac i8\left(\frac1{S_{++}}-\frac1{S_{-+}}+
\frac1{S_{+-}}-\frac1{S_{--}}\right)=\frac i{I_t}\,\omega(X) .
\tag{23}
$$

**证明。** 由式（4）取倒数。先对偏移取差，再对增益的两个符号求和，仅剩几何均值。定理 2 给出 $i=I_t$，使旧参照有效。此消元只处理读出电路中的应力项，几何里已有的引力效应依然存在。

Lean　[共同参照](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L302)　[局部解码](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L339)　[体积接收](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L350)

---

## 8　引力标定在哪里进入

用正的钟速把六个标记方向的对数长度导数换成固有伸缩率。从六个方向读出恢复对称张量 $H$，令 $C$ 为内禀截面曲率的矩阵表示。对于算符取对称乘积

$$
A\circ B=(AB+BA)/2,\qquad B_g=C+\operatorname{cof}_{\circ} H .
\tag{24}
$$

余子式中的乘法均按此规则计算。沿主论文附录 F 的六条二十面体对轴，设 $W_j$ 为三倍的方向二次型。此处符号仅用于方向读数。记 $Q_g=\operatorname{tr}B_g$。给定 $\kappa\ge0$，取

$$
L_\kappa=\kappa^2 1+\tfrac16\sum_j W_j^2+2\kappa\sqrt{Q_g^2} .
\tag{25}
$$

在共同历史代数中，体积振幅 $D_V$ 和内禀曲率均由同一时刻的标尺场按固定规则确定。指定测量

$$
X=D_V^*\sqrt{L_\kappa}D_V-\kappa D_V^*D_V,\qquad
E_\kappa=\int\frac{\omega(X)}{8\pi G}\,d\mu .
\tag{26}
$$

先取算符平方根，再取期望。体积权重已包含于振幅中，积分用基准测度。由正性和平方根的算符单调性，$G>0$ 时被积函数非负。

这是一个独立的局部几何标定。它不引用作用量端点、正则哈密顿量或无穷远通量。主论文用体积配平说明这一选择。称序实验本身没有选定 $\kappa$、引力常数或标尺规则。给这个读数赋予物理总能量的意义，须说明它与源方程或独立量热实验的对应。

Lean　[谱下界](https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Spectral.lean#L46)　[局部正性](https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Weighting.lean#L73)　[标定算符](https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/OperatorMass.lean#L27)

---

## 9　从称序守恒到静态总量

**定理 5（有条件的总量定律）。** 取符合定理 2 的联合读出、可区分的制备对和同一历史态。取第 8 节的标定。若局部读数可测，扫描按体积覆盖且读出遵守可数可加的记录规则，两次扫描都给出式（26）的总量。若开区间上每一点、每个标记方向的长度算符都不随时间变化，则

$$
E_\kappa(t)=E_\kappa(u),\qquad E_\kappa(t)\in [0,+\infty] .
\tag{27}
$$

**证明。** 先用定理 2 传递一个严格为正的参照和。把标定算符搬至各次读出的代数。定理 4 恢复它的均值。体积覆盖给出推前测度相同，故更换扫描参数不会改变积分。整个过程允许应力设置改变。

在静态条件下，对数长度导数为零，$H=0$。内禀曲率和体积振幅使用不变的标尺场，故两次被积函数相同。没有要求时钟或物质场静止。若一次积分有限，式（27）即为实数守恒。两次均无穷大不构成有限的能量守恒律。

**逻辑核查。** 跨时保持的称序和使四次发送可以共用旧参照。独立标定和静态性使几何总量相同。若能直接读出所有几何算符，这部分静态结论也可直接得到。因而称序守恒足以传递标定所需的参照，却无法单独选择或固定任意能量泛函。

例如，取圆球半径为一，钟速 $N=1+\tfrac12\sin t\cos\chi$。G.31–G.34 给出的场解中，各方向长度固定，压力随位置和时间改变，且不存在覆盖全时空的类时 Killing 场。它检验了这里使用的空间静态条件。

Lean　[从短步到两次扫描](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1326)　[光滑情形](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L391)

---

## 10　空间尺度与伸缩率的作用

在坐标周期为一的平坦三维环面上，令三个方向的固有周期为 $a_i>0$。以固有时间求导，取经典、对角、均匀的标尺。于是

$$
\begin{aligned}
h_i&=\dot a_i/a_i,\qquad V=a_1a_2a_3,\\
b&=(h_2h_3,h_3h_1,h_1h_2),\quad Q=\sum_i b_i,\\
v_B&=\tfrac65\sum_i(b_i-Q/3)^2 .
\end{aligned}
\tag{28}
$$

三个余子式保留了方向之间的乘积。六条对轴的四阶矩使式（25）的平方平均等于 $Q^2+v_B$。式（26）成为主论文 G.15 的各向异性公式

$$
E_\kappa=\frac V{8\pi G}
\left(\sqrt{(\kappa+|Q|)^2+v_B}-\kappa\right) .
\tag{29}
$$

**两个直接检验。** 在相同体积下，令 $h\ne0$，比较伸缩率 $(h,h,h)$ 和 $(2h,h,0)$。总膨胀率相同。前者给出 $Q=3h^2$ 和零剪切代价。后者给出 $Q=2h^2$ 和 $v_B=16h^4/5$。仅用体积及其变化率会漏掉这个差别。这是几何数据比较，未主张两组数据满足同一物质源方程。

再令 $\kappa$ 改变。只要剪切代价严格为正，对根式求导所得的值严格小于一，故括号内的量随标定参数严格下降。此时称序参照完全可以相同。相反，平坦且全部静止的环面给出零。非零性和标定唯一性都需要额外解释。

对弯曲、非均匀或算符几何，须返回式（24）至式（26）。

Lean　[几何总量](https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Balance.lean#L87)　[装置与形变](https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Energy.lean#L61)

---

## 11　一个没有时间平移对称性的联合过程

用两个量子比特分别表示装置和几何寄存器。令自伴对合 $B$ 将基矢的第二位按第一位条件翻转。对时刻 $u\le v$，取

$$
\theta(t)=\max(t,0),\quad q=\theta(v)-\theta(u),
\quad U_q=\cos q\,1+\mathrm i\sin q\,B .
\tag{30}
$$

定义 $P_{uv}(x)=U_q^*xU_q$。两个振幅可选为 $\cos p\,U_q,\sin p\,U_q$，其中 $p$ 可随区间任意改变。取每个振幅的单位项作为参考，式（9）左端成为

$$
4\sin^2 q\le4(v-u)^2 .
\tag{31}
$$

两个分支的单位效应之和等于一。三角函数加法公式给出复合律。因此定理 2 适用，尽管时钟在原点有折角。

**双向作用。** 记装置与几何的泡利算符下标分别为一和二。从 $-\pi/2$ 到零的读出为恒等映射。从零到 $\pi/2$ 的等长区间却给出

$$
Z_2\longmapsto Z_1Z_2,\qquad X_1\longmapsto X_1X_2 .
\tag{32}
$$

装置的状态影响几何读数，几何寄存器也影响装置的互补读数。由此直接排除仅依赖时间差的传播律。两分支共享同一相干作用，是检验分支表示无关性的例子。这个有限模型未把寄存器等同于满足爱因斯坦方程的度规。第 13 节另行处理实际曲率和引力源。

在原点之前，几何位保持自己的值。作用之后，给定几何位的初值，末态的几何位还读出了装置位。若丢弃装置位或限制评分，同样的辨识结论并无保证。

Lean　[短时界](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1420)　[反馈](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1482)　[等时段比较](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1496)　[称序和](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1506)

---

## 12　反例　保概率却损失预测收益

在二能级系统上，令 $Z$ 为纵向泡利矩阵。时间以相干衰减时间为单位，置 $d=e^{s-t}$。对 $s\le t$ 定义

$$
P_{st}(x)=\tfrac{1+d}{2}x+\tfrac{1-d}{2} ZxZ .
\tag{33}
$$

两个系数非负且和为一。取系数的平方根分别乘以恒等和反射，得到两条振幅。连续两步的衰减因子相乘。单位效应丝毫没有损失。

**命题 6（线性扰动）。** 对任意探针及横向泡利矩阵 $X$，

$$
\begin{aligned}
N_P(x)&=\tfrac{1-d}{2}[x,Z]^*[x,Z],\\
N_P(X)&=2(1-d)1,\qquad V_P(X)=(1-d^2)1 .
\end{aligned}
\tag{34}
$$

**证明。** 在式（10）中仅反射分支有贡献。第二行由反对易关系得到。均方扰动除以步长趋于二，违反式（7）。任何产生相同映射的分支分解都有相同的障碍。

对任意有限时段，两条横向坐标乘以正数，纵向坐标固定。线性映射仍然可逆，终点的无误差期望值仍能区分不同输入。但它的逆把赤道上的纯态映到布洛赫球外。因此保存区别、保存最优预测收益和存在物理逆过程是三个不同要求。

这描述有效通道。把产生退相位的环境也纳入状态并允许完整联合评分，会改变被检验的物理系统。

Lean　[振幅](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L678)　[表示无关的障碍](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1529)　[期望辨识](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L819)

---

## 13　装置在封闭宇宙中供源

取圆球空间的均匀各向同性度规，半径 $a>0$，单位球体积 $V_*=2\pi^2$。令 $8\pi G=\hbar=1$。在半经典模型中独立测定能谱曲线 $0<g(a)\le a$，包括能级的共同偏移。装置是源。取

$$
K=V_*g(a)(3\,1+Z),\qquad T=K/(V_*a^3),
\qquad W=-K'/(3V_*a^2) .
\tag{35}
$$

末式是固定量子态的虚功对压力的标定。几何通过半径改变进动频率，反过来，装置态 $r$ 决定法向引力约束中的密度。取固有时，有

$$
\dot r=2V_*g(a)e_3\times r,\qquad
3a(1+\dot a^2)=g(a)(3+r_3) .
\tag{36}
$$

镜像制备反转两个横向分量，保留纵向分量。记 $\nu=|r|^2$，可由两份独立制备的纯度测量取得。式（2）的优化给出 $2I=r_1^2+r_2^2$。两者在进动中都保持不变。引力约束选定 $r_3\ge0$。代入式（26）得到

$$
\begin{aligned}
E_\kappa(t)&=3V_*a_t(1+\dot a_t^2)\\
&=V_*g(a_t)\big(3+\sqrt{\nu_s-2I_s}\big)
=\langle K\rangle_t .
\end{aligned}
\tag{37}
$$

故两次总量之比为 $g(a_t)/g(a_s)$。若半径恒定，总量为 $6\pi^2a$。这个等式将几何读数与源的能级期望相联系，不能再把二者相加。主论文 G.53–G.58 同时检查压力方程和解的存在。

若能谱可微，固定参照后再求导，得到

$$
\dot E_\kappa=-3V_*a^2\dot a\,\langle W\rangle .
$$

这是功率公式，即使速度瞬时为零也成立。若用法向约束求出空间方程，则需先排除速度为零的情形。严格静态的解仍须单独检验压力。

Lean　[倍率](https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/SpectrumLaw.lean#L47)　[功率](https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/SpectrumLaw.lean#L58)　[空间方程](https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/SpectrumField.lean#L46)

---

## 14　同一引力背景上的受控比较

取 G.56–G.58 两个光滑扇区之一的局部膨胀解。初始为纯态，纵向分量 $r_3=3/4$。从 $s$ 起，在进动的同时加入式（33）的有效退相位。记 $d=e^{s-t}$，用波浪号标记退相位后的量。

$$
\begin{aligned}
\tilde r&=(dr_1,dr_2,r_3),\\
\dot{\tilde r}&=2V_*g(a)e_3\times\tilde r-
(\tilde r_1,\tilde r_2,0) .
\end{aligned}
\tag{38}
$$

**定理 7（保源的辨识损失）。** 退相位后的态仍在布洛赫球中，满足同一组引力场方程。密度和压力的期望与方差均不变，密度方差严格为正。几何总量仍等于装置能级期望。然而对任意 $t>s$，

$$
\tilde I_t=\tfrac7{32}d^2<\tfrac7{32},\quad
\tilde\nu_t=\tfrac9{16}+\tfrac7{16}d^2,\quad
\tilde\nu_t-2\tilde I_t=\tfrac9{16} .
\tag{39}
$$

**证明。** 将式（38）代入式（35）。所有源算符及其平方只读纵向分量，故法向和空间方程不变。由式（2）在镜像对上的最优值，第一式随横向分量的平方缩放。再取向量长度平方即得其余两式。

比较的是两种自洽的平均源。它说明从场方程和概率守恒无法推出式（17）。我们没有把耗散通道认作封闭宇宙全部微观自由度的动力学。

具体地，在这两个扇区都有

$$
\operatorname{Var}T=\frac{7g(a)^2}{16a^6},\qquad
\langle W\rangle=-\frac{5g'(a)}{4a^2} .
$$

这排除了通过关闭引力源或把态取为单一应力本征态而产生的退化反例。

Lean　[运动](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L842)　[引力场](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L850)　[涨落](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L859)　[存在与严格误差](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L941)

---

## 15　两种参照误差怎样区分

![图 C1　横轴是以退相位时间为单位的间隔。左图是镜像称序和及同步恢复的极化平方。中图和右图给出两种百分误差，纵轴尺度不同。](channel.svg)

**四次发送的误差。** 把早先的称序和代入式（23），读数被放大为真实均值的 $d^{-2}$ 倍。即使应力的贡献已在电路中消去，误差仍在。用 G.36 的六次联合测量重新取当下参照，可以消去倍率。

**纵向极化的误差。** 在式（37）中把纯态的初值与新的镜像称序和混用，能量与真实值之比成为

$$
\frac{3+\sqrt{1-7d^2/16}}{15/4}>1\qquad(t>s) .
\tag{40}
$$

使用当下两项，式（39）精确恢复原极化。同时使用初始的两项也给出原极化，因为纵向分量没变。

举例说，当 $d=1/2$ 时，四次读数放大为四倍，混用纯度则高估约 5.17%。曲线比较归一化解码公式。具体时空上只能采用解实际存在的那段时间。

Lean　[衰减率](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L887)　[同步恢复](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L918)　[严格高估](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L926)

---

## 16　能否把结论推广到任意孤立系统

**第一道限制是动力学。** 式（5）使用同一条确定的时间过程。主论文 G.22–G.24 构造了无外部驱动、带量子装置应力的两条引力历史。它们在某一时刻之前连完整过去都相同，此后出现不同的曲率。若一对过去相同就赋零，不同就赋正值，那么任意这样的因果信息量都必须满足

$$
F_s(R_1,R_2)=0<F_t(R_1,R_2) .
\tag{41}
$$

把剪切、高次伸缩率或过去的应力加进记录仍给出同一个过去。这个例子使用不满足局部利普希茨条件的响应，不能据此断言良定方程也会发生分支。

**第二道限制是可见性。** G.56–G.63 中每个完整初态都有唯一延拓，但局部仪器漏掉了一个守恒的扇区标记。其所有可见过去仍可相同。理想联合评分、实际受限评分与镜像制备给出三种不同的称序和。定理 2 的量词是同一联合代数中所有评分。

**第三道限制是总量的定义域。** G.50–G.51 给出的非紧例子允许无穷多个等价区域。若每区贡献同一正数，任取有限个不交区域的并，其总量至少随个数线性增长。正性、平移等价和相加性让全空间总量无法有限。静态平坦环面的零读数又排除了普遍的严格正性。

因此本结果给出两项可检验的局部条件和一套独立标定。若把它们从陈述中删去，所要求的普遍定律就超出了证明及实验的支持。

在 $8\pi G=1$ 的单位下，式（685）给出同一密度的两例。单位球面乘实直线有无穷多等重的带。另一例是含负宇宙学常数的平坦环面。两例装置都在进动。

Lean　[分支限制](https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Obstruction.lean#L29)　[无穷总量](https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Counterweight.lean#L51)　[零总量](https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Counterweight.lean#L68)

---

## 17　复现与核查范围

**证明。** 本补论使用 Lean 4.24.0 与主论文同一锁定版本的 Mathlib。[形式化源码](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean) 有 117 条具名定理。逐条打印公理依赖后，[重放程序](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ChannelAudit.lean) 将本补论及导入的全部项目模块作为数据读取。在仅含上游依赖的环境中重新核查 758 个模块的 15,532 个声明，含 10,890 个定理常量。此计数包含主库，不能再与主库计数相加。

公理闭包只有命题外延性、经典选择和商类型的可靠性。计数包含自动生成的声明。图中 22 个检查起点覆盖全部具名定理，核查 401 条依赖路径和 69 项排除关系。人为加入意外公理、删掉一条报告、切断路径或把总量接到称序守恒的证明上，四项测试均能检出。

**复算。** [独立检验](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/check_channel.py) 还用 SymPy 直接计算了七组共 235 个精确标量残差，包括最优评分、相关读数、压力方程及两种参照误差。[原始记录](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/CHANNEL.txt) 给出每条形式化定理、公理和路径。

在主论文目录下，按照验证说明安装 Lean、Mathlib 缓存和 Python 依赖，然后执行

~~~sh
cd verification/formal
lake build SymmetryOrder
cd ..
python check_channel.py --lean
~~~

**解释范围。** 内核核查给定模型内的蕴含。它不能确认一台真实装置满足短时界，也不能把指定的引力标定认证为普遍唯一的物理能量。

[主论文](https://github.com/beiyu252/papers/blob/main/symmetry-order/paper.md)　[验证说明](https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/README.md)　[离线实验文件](https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/channel.html)
