# 对照最初目标复查称序守恒

2026 年 12 月 26 日 · [复查所据论文](https://github.com/beiyu252/papers/blob/b408e9bb9b26456a26d52e7b8004526383d62084/symmetry-order/paper.md) · [English](REVIEW.en.md) · [精确复算程序](verification/review_checks.py) · [运行记录](verification/REVIEW.txt)

## 结论

| 原始问题 | 复查结果 | 关键区别 |
| --- | --- | --- |
| 能否用同一种物理量度量对称与有序，使二者之和对孤立系统守恒？ | 有可测的量子实现。论文的几何实现没有普遍守恒性。 | 分解是恒等式，时间守恒需要动力学根据。 |
| 能否从称序守恒推出静态孤立系统的总能量守恒？ | 对第 12 节的星团，在独立标定和延拓规则下可以。对任意静态孤立系统不能作此推论。 | 读数随时间不变、存在实数读数和标定唯一是三个问题。 |
| 能否推出总能量与系统尺度的关系？ | 同一无量纲剖面的相似星团满足能量与长度成正比。守恒本身没有选出普遍的膨胀规律。 | 探测长度、系统的物理尺寸和时间演化必须分开。 |

这里“静态”沿用原问题中的含义，即随体标记下所有空间方向的固有距离固定。下文不预设时间平移对称性。最后两种膨胀宇宙只检验对**一般孤立系统**的主张。

## 一　同一可测量的两个正交分量

固定信号 $X$、内积和对称群。以正交投影 $P$ 表示群平均。由式（1），

$$
S=\|PX\|^2,\qquad O=\|(1-P)X\|^2,\qquad S+O=\|X\|^2.
$$

等距演化保持右端。若一个线性映射对所有输入都保持此和，它必然等距。仅说系统没有与外界交换，尚未说明所选信号怎样变换。

式（2）取 $c=0$ 和 $X=\rho$，得到 $S+O=\operatorname{Tr}\rho^2$。令 $W$ 交换两份相同系统的状态，则

$$
S=\int \operatorname{Tr}\big[W(\rho\otimes U_g\rho U_g^\dagger)\big]\,dg,\qquad
S+O=\operatorname{Tr}\big[W(\rho\otimes\rho)\big].
$$

因为 $\operatorname{Tr}[W(A\otimes B)]=\operatorname{Tr}(AB)$ 且 $P$ 正交，两种制备使用同一交换观测量，做差给出 $O$。这需要能制备两份独立同态样品并实施群操作。任意幺正共轭保持纯度，允许两个分量相互转化。这里的“序”表示偏离给定对称性的强度。若要衡量结晶、复杂性或热力学有序，还需建立与相应序参量的实验联系。

归一化为 $S/(S+O)$ 与 $O/(S+O)$ 在分母非零时可以比较比例，但二者之和恒为 1 的事实无法检验动力学。交换实验背景见 [Ekert 等，2002](https://doi.org/10.1103/PhysRevLett.88.217901)。

## 二　能量推论在哪里成立

要仅凭某种读数保持不变就推出能量不变，必须说明为何相同读数会给出相同能量。对任意两种允许状态都作此要求，等价于能量可以写成读数的函数。证明只需在每个实际取得的读数上任选一个状态，检查它的能量与代表选择无关。若只比较某些物理轨道，则还要说明轨道的独立限制。

第 10.2 节的两个不同能级本征态给出相同的全部 $F_c$。这排除了用这些数值唯一重建能量的方案。它没有证明真实孤立量子系统违反能量守恒。

在第 12 节的球对称星团上，取光速为 1，$G>0$、零宇宙学常数、规则中心、非负密度、零径向压力、正向半径分支和 $q^2>2/3$。其中 $q=dr/d\xi$，$r$ 为面积半径，$\xi$ 为固有径向距离。

1. 空间固定使式（17）、（18）的曲率和体积元固定，故每个正探测长度 $s$ 上的 $D_t(s)=D_{S,t}(s)+D_{O,t}(s)$ 不变。
2. 式（20）给出球内质量导数。局部自旋与潮汐实验、弱场标准体和径向极限规定物理读数。式（24）在每个时刻分别给出 $E_t=C_G\lim_{s\to\infty}sD_t(s)$，其中 $C_G=3/(2\sqrt2\,\pi^2G)$。
3. 将逐尺度相等代入同一极限，得到 $E_t=E_{t_0}$。该等式允许同时发散。式（25）和总量版式（24）给出实数判据，即 $sD_{t_0}(s)$ 在大尺度有界。有此条件后，

$$
E_t=\int_{\Sigma_t}\epsilon_t\,dV_t-\int_{\Sigma_t}(1-q_t)\epsilon_t\,dV_t .
$$

第二项是非负的结合能大小。此时任一指定正尺度上非零就等价于严格正能量。场方程在空间固定时也会直接固定球内质量。尺度恢复定理的贡献在于用独立读数辨认这一量，且只需比较足够大的尺度。

第 17 节给出信息积分有限而质量无界的非紧正密度解。平直真空的标定值为零。第 18、19 节的闭合宇宙在同一套局部标准下容许 $a/(2G)$ 和 $a/G$ 两个不同整体值。它们各自恒定。这个反例针对唯一性。参见[度规总定理](verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L58)和[三类限制](verification/formal/SymmetryOrder/Gravity/EnergyObstructions.lean#L85)。

## 三　可推出的尺寸关系

在同一物理单位和固定 $G$ 下，比较空间度规满足 $h_\lambda=\lambda^2h$ 的相似星团，$\lambda>0$。长度放大 $\lambda$ 倍，体积元放大 $\lambda^3$ 倍，曲率强度缩小为 $\lambda^{-2}$ 倍。将这些因子代入式（18）、（19）得到

$$
D_{j,\lambda}(s)=D_j(s/\lambda),\qquad J_{j,\lambda}=J_j,\qquad j=S,O .
$$

在式（24）的适用范围内，令 $u=s/\lambda$，得到

$$
E_\lambda=C_G\lim_{s\to\infty}sD(s/\lambda)=\lambda E .
$$

例如附录 A.1 的剖面在固定 $G$ 下有 $E=a/(16G)$。将 $a$ 加倍，两个对数尺度积分都不变，能量却加倍。[尺度换元的 Lean 证明](verification/formal/SymmetryOrder/Gravity/Units.lean#L136)以一个归一化剖面为起点。[质量换算](verification/formal/SymmetryOrder/Gravity/Units.lean#L102)用于两个不同长度参数时给出上述比例。物理上须在同一单位下比较不同制备的解。改变计量单位不会使实物膨胀。

对有限正能量，若还要求**同一个物理探测长度**上的整条曲线不变，则 $E_\lambda=E$，进而 $\lambda=1$。若只要求全尺度积分不变，就没有这个结论。对可以独立测得长度 $L_t$ 的系统，写 $F_t(u)=D_t(L_tu)$，在恢复公式仍适用时，

$$
\frac{E_t}{L_t}=C_G\lim_{u\to\infty}uF_t(u).
$$

可见，能量与长度成正比需要右侧的系数固定。一个积分值不能代替对尾部系数的检验。时变空间还须重新推导质量恢复式，因为外挠曲率可能不为零。

## 四　两项新的动力学复查

### 紧致孤立空间中，两个信息分量都可增长

取 $t>0$、$b>0$，空间为 $S^1\times S^2$，令 $z$ 的周期为 $2\pi$，度规为

$$
d\ell_4^2=-dt^2+t^2dz^2+b^2d\Omega^2 .
$$

变换 $T=t\cosh z,\ Z=t\sinh z$ 表明前两维局部平直。周期识别是等距变换。故局部场和应力沿用第 20.2 节的圆柱解，混合爱因斯坦张量为 $b^{-2}\operatorname{diag}(-1,-1,0,0)$。能量密度为 $1/(8\pi Gb^2)$，纵向压力为其相反数，横向压力和能流为零，满足主导能量条件。空间紧致无边界。

空间曲率强度 $A=1/(3b^2)$ 和 $B=\sqrt2/(3b^2)$ 都固定，体积为 $8\pi^2tb^2$。因此在任意固定 $s>0$，两个 $D_j(s)$ 都是正数且正比于 $t$。式（19）还给出

$$
J_S+J_O=\frac{8\pi^2\kappa (1+2^{3/4})}{3\sqrt3}\frac{t}{b},
\qquad \kappa=\frac{\pi}{2\sqrt2}.
$$

每个有限正时刻这两项积分也都有限。故孤立性既不保证此曲率信号的逐尺度守恒，也不保证其全尺度积分守恒。这个结论针对论文给出的几何定义，不能排除未来的不同定义。

### 全尺度积分不变也不确定膨胀中的能量

取圆三球面切片的闭合宇宙，$d\ell_4^2=a^2(\eta)(-d\eta^2+d\chi^2+\sin^2\chi\,d\Omega^2)$。由式（18）、（19），

$$
D_S(s;a)=\frac{2\pi^2a^3s}{a^4+s^4},\quad D_O=0,\qquad J_S+J_O=\pi^3/\sqrt2 .
$$

同一探测长度上，$a=s$ 与 $a=2s$ 的总读数分别为 $\pi^2$ 和 $16\pi^2/17$。取最大半径 $L$，在膨胀段上比较两种零宇宙学常数解。

| 物质 | 尺度因子 | $8\pi G\epsilon$ | 物质固有能量 $2\pi^2a^3\epsilon$ |
| --- | --- | --- | --- |
| 无压尘埃 | $L(1-\cos\eta)/2$ | $3L/a^3$ | $3\pi L/(4G)$ |
| 辐射 | $L\sin\eta$ | $3L^2/a^4$ | $3\pi L^2/(4Ga)$ |

两者在相同 $a$ 上有完全相同的空间曲率读数。两种能量关系的差异来自压力做功。对固定随体球，$R=a\sin\chi$，米斯纳–夏普质量为 $4\pi\epsilon R^3/3$，也分别为常数和正比于 $1/a$。物质积分与准局域质量均不能自动充当整个闭合宇宙唯一的含引力总能量。背景见 [Carroll，广义相对论讲义，第 8 章](https://arxiv.org/abs/gr-qc/9712019)。

## 复验范围

在 `symmetry-order/verification` 下安装 `requirements.txt` 所列依赖，运行 `python review_checks.py`。程序从对角度规计算联络、里奇张量与混合爱因斯坦张量，复算交换观测量、相似伸缩、曲率读数及两类宇宙的能量关系。11 组共 90 项精确标量残差均为零。符号复算检验列出的具体模型，不能排除其他定义或代替一般定理的证明。

## 复查后的补证

[第 2.1 版论文](paper.md)第 41 至 52 页给出了这次复查后的结果。第 46 至 49 页增加了同一系统随时间整体伸缩的判据。它与上文比较两个静态制备的结论使用不同的度规与适用条件。

1. [交换观测](verification/formal/SymmetryOrder/Quantum/Swap.lean#L67)和[可重建性](verification/formal/SymmetryOrder/Quantum/Swap.lean#L93)现有一般形式的证明。对同一有限群测量方案，交换期望给出投影分量和纯度。对任意读数映射和能量映射，重建函数只需定义在实际取值域。
2. 对有限星团的独立制备，[精确判据](verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L92)为 $\lim_{n\to\infty}u_n(F_1(u_n)-F_0(u_n))=(E_1/L_1-E_0/L_0)/C_G$。任意 $u_n\to\infty$ 即可。小尺度相似性并非必要。
3. 对附录 D.3 的运动度规，$m=R^3(K_t+H^2)/(2G)$。这里 $K_t$ 是空间切向截面曲率，$H$ 是角向膨胀率。[局部反演及径向端平衡](verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L88)使用两个带符号的局部响应、面积半径和膨胀数据。无外部驱动不能消去有限球上的压力功。
4. 在固有时间整体伸缩模型 $a(t)^2(dx^2+f(x)^2d\Omega^2)$ 中，指定 $f(x)\to\infty$ 的径向端及球质量极限。给定一个有限初值，[末态有有限极限](verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L58)当且仅当两时刻尺度速度的平方相同。此时 $E_1=(a_1/a_0)E_0$。该结论用到了指定的径向端和运动度规给出的质量公式。
5. [闭合切片比较](verification/formal/SymmetryOrder/Gravity/ExpandingExamples.lean#L24)在相同半径上给出相差一倍的物质能量和球质量。[空间平直辐射宇宙](verification/formal/SymmetryOrder/Gravity/ExpandingExamples.lean#L110)的两个信号都恒为零，随体球质量随时间下降，径向总量却发散。后者不能用来声称一个有限的整体能量随时间改变。

### 检验符号定理的前提能否同时成立

一个形式上有效的推论，如果前提彼此冲突，就无法描述物理实例。因此，附录 D.7 分别证明两个方向的界，再给出满足前提的度规。这里的零能量条件指应力张量在指定零向量上的收缩非负。

设 D.6 的球质量在观测时刻的一个开邻域内均有有限极限，外层几何在观测时刻二阶正则。由尺度速度平方恒定得 $\ddot a=0$，包括速度为零的情形。[外层半径向外增加](verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L142)也由有限极限和正则性推出。把 $m$ 记为球质量，$R=af$。在该时刻有

$$
\partial_x(m/R)=\frac{a^2 f f_x}{2G}(G_{00}+G_{11}),\qquad
\partial_x(mR)=\frac{a^4 f^3 f_x}{G}(G_{00}+G_{22}).
$$

[径向条件](verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L200)使 $m/R$ 在外层不减且趋零，故 $E\le0$。这已经排除了正的有限端质量，即使尺度恒定。[切向条件](verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L251)使 $mR$ 有下界，除以趋于无穷的半径得到 $E\ge0$。两者同时成立时，[极限必须为零](verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L287)，并由尺度公式传递到其他具有有限极限的时刻。第 12 节的静态星团允许钟速随半径变化，超出了这里的共用固有时间模型。

[显式例子](verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L113)取 $a(t)=t>0$，$f(x)=e^x-e^{-x}/4+b e^{-2x}$。计算得 $E(t)=3bt/G$。径向、切向条件分别等价于 $b\le0$、$b\ge0$。在 $b=0$ 的[真空例子](verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L125)里，空间仍在伸展。参数非零时，至少一个方向的条件失败。这些例子仅说明指定外层可以实现哪些条件。它们不要求存在正则中心，也没有假定全空间称序读数有限。

上述证明和[另 9 组、80 项精确残差](verification/MOVING.txt)收录于新版[证明索引](verification/PROOFS.md)和[运行记录](verification/RESULTS.txt)。第一轮复查及其所据版本保留在[历史提交](https://github.com/beiyu252/papers/commit/41ba6c17f0aec00d781641f46b55fdf2a6157148)。
