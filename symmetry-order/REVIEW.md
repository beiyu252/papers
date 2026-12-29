# 对照最初目标复查称序守恒

2026 年 12 月 29 日 · [初次复查所据版本](https://github.com/beiyu252/papers/blob/b408e9bb9b26456a26d52e7b8004526383d62084/symmetry-order/paper.md) · [English](REVIEW.en.md) · [精确复算程序](verification/review_checks.py) · [运行记录](verification/REVIEW.txt)

## 第 5.5 版复查结论

[两项新附录的 177 个编号结果](verification/APPENDICES-IJ.md) · [网络与极限](verification/NETWORK.md) · [标定与做功](verification/CALIBRATION.md)

### 两份信息能否用同一个物理单位测量？

**在规定的制备和操作下可以。** 比较两种等先验制备的均方预测误差，先把评分限制在镜像不变子空间，再允许全部修正。前一步获得的改善和后一步能再取得的改善分别定义称、序。两者都以均方损失的降幅计。设 $S_0$ 为无代价时的受限收益，$I$ 为完整实验的最优值。实际代价由同时接入的仪器给出，

$$
T=[d]+[c+Bk]+u(u+2)[k],\quad
m=\langle(X+\ell T+a\mathbf1)^2\rangle+\nu,\qquad [r]=r^*r.
$$

装置 $d$、控制器 $c$ 和时钟 $k$ 的接线保留了干涉。$X$ 及余量 $\nu$ 可记录伸缩率及剪切的几何响应。两次优化给出

$$
S=S_0/(1+m),\qquad O=I-S_0+mS_0/(1+m).
$$

[分解证明](verification/JointMirror.lean#L81)只给出单次实验的和。若两个独立的制备随时间变得无法区分，最优值也能改变。故另需证明传输保留可辨性。镜像是实验规定的对称操作，变更评分空间或参考组时须重新核对。

### 关闭外部通道能否推出局部作用强度界和历史恢复？

**仅关外口仍不充分。** 反例 I.1 中，瞬时指针一直有微小差异，法向源为一，作用频率仍能无界增长，有限时间内的无限脉冲没有极限。[指针检验](verification/PointerMeter.lean#L176)给出 $D+(u+1-A)|f|\le M$。另一项独立的[波动检验](verification/ElasticClock.lean#L179)给出 $D/2+(1+u)|f|\le M$。前者需要持续的分辨度，后者依赖相反形变和因果的横波响应。

[因果覆盖](verification/ClockNetwork.lean#L160)把每个有限实验还原到有限多个接触。结合局部控制，可以[交换空间与时间极限](verification/ClockNetwork.lean#L792)。带可变几何的历史还须检验载流律。平滑圆柱可以[失去一段过去](verification/SmoothLoss.lean#L165)。一根杆上的谐波反馈足以[识别全部路径](verification/HarmonicServo.lean#L136)。两项机制合起来才有[联合实验的传输](verification/HybridHistory.lean#L149)。这里的可辨性涉及全部允许的观测，并不保证一次测量能完美区分非正交态。

反例 I.2 让所有固定站最终安静，移动站仍能读到闪光。对所有有界非负、逐点趋零的测试序列，平均读数都趋零，当且仅当[接收权重一致紧](verification/DetectorTest.lean#L86)。对一切有固定时间预算的转移都保留这项性质，又恰好刻画[因果覆盖](verification/CausalScan.lean#L72)。两者都不规定能量密度的远场衰减。

### 从守恒的称序和到能量，究竟用了哪些前提？

取同一材料标签，依次核查以下四步。

1. 三个参考钟与两个待比较的相位受同一反馈。由[参考方向的传递](verification/ReferenceMotion.lean#L78)得到守恒的对比度 $d_t$。通过含公共分量与正交标签的[量子制备](verification/WeightedMarker.lean#L82)，完整读数为 $I_t=d_t/2-d_t^2/8$。时间间的[相等](verification/ClockCode.lean#L96)在能量读数出现以前已证。
2. 两条谱线分别在 $b_t+29g_t$ 和 $b_t+53g_t$。[标记的反演](verification/ClockEnergy.lean#L60)把早先的读数转成现在的物质源。源与引力场的联系由同时刻法向方程核验。
3. 力计先做[倍增检验](verification/DoublingTest.lean#L48)。它在已分类的力计族中排除非零偏移。给定材料体积 $V_t$、截面曲率 $\mathcal C_t$ 和方向伸缩率 $H_t$，令

$$
J_t=\mathcal C_t+\operatorname{cof}H_t,\qquad
v_t=\tfrac65\|\operatorname{dev}J_t\|_F^2.
$$

4. 由[读数等价式](verification/ClockEnergy.lean#L77)和[六方向恢复](verification/ClockRulers.lean#L82)得到

$$
E_t^2=\big[b_t+(53-24\sqrt{1-2I_s})g_t\big]^2+V_t^2v_t.
$$

材料函数由当前各杆长度决定。若所有方向均无伸缩，长度在连通时间区间固定。两时刻可使用同一早期实验，右边相同。取非负根并在固定材料测度上积分，得到[条件性总量守恒](verification/BulkLaw.lean#L87)。[几何对照](verification/ClockBulk.lean#L115)表明同一标定与全部几何资料也足以单独证明静态等式。称序和提供了以早期实验替换当下几何迹的途径，未证明它是唯一理由。

### 能否普遍外推？

在封闭球面解中，$8\pi G=1$ 下读数为 $6\pi^2r$。[真空三环面](verification/ClosedStandards.lean#L85)给出零值。[有限钟数的圆柱](verification/FiniteClock.lean#L94)给出无限总功。有限性有[两项独立的可积性检验](verification/ClockBulk.lean#L67)。还应区分同一测度上的重排和改换同时面。[图像切片](verification/LeafTotals.lean#L34)保持局部矩阵，却能改变全局积分。

非静态情形有尺度关系，但瞬时功率还取决于响应。在[匹配的双轴解](verification/TensorReading.lean#L45)里，当前全部方向、曲率、信息及总能量都相同，$D(E^2)=32(9\lambda-7)/405$ 可正可负。在已知材料指数的圆对称解里才有[相应功率律](verification/ExpansionWork.lean#L49) $\dot E=kHE$。把新加的谱线标记当作实际供给时，须重新检验应力及场方程。现有推导没有覆盖任意量子与引力系统，没有推出普适、唯一、有限且非零的绝对能量。

## 第 5.4 版复查结论

**原问题现在能证明到哪一步？** 量子装置、控制器和时钟可以进入同一个可测的称序实验。给定仪器响应，还能从几何隔离条件推出有限时间内的局部作用强度界和可逆读出。把这两项结论推广到任意含引力孤立系统，还会遇到一个封闭宇宙反例。即使保存全部未来，过去也不一定唯一。

[主文附录 H，第 407–422 页](paper.pdf) · [时钟、引力与称序守恒](verification/CONTROL.md) · [64 项逐式对照](verification/APPENDIX-H.md) · [运行记录](verification/CONTROL.txt) · [交互实验](verification/control.html)

### 称与序怎样包含控制器和时钟

选择两种等先验制备，允许对联合系统重复制备和测量。两个独立优化的目标分别位于同一反射的不变方向和变号方向。以装置、控制器和时钟振幅 $d,c,k$，工作反射 $B$，以及可测的时钟待机系数 $u$ 构造四个源臂。采用 $[a]=a^*a$。每一臂都能单独进入平方代价，合起来要接受两种不同检验。

* **正常接线。** 四臂之和的期望要与几何给出的法向源相符。合源含有干涉和待机项。
* **换接试验。** 工作反射换成正、负单位时，两次源读数的半差要预报实际门的相对相位速率。共同的相位可由评分的共轭作用消掉。

$$
M=\omega([d]+[c+Bk]+u(u+2)[k]),\qquad
S=\frac{I}{1+D},\qquad O=\frac{DI}{1+D}.
$$

代价 $D$ 对各方向速率的余子式、空间曲率、四臂涨落和对称协方差敏感。改变代价会重新分配两个分量。总和 $I$ 是一个二元预测实验的最优平方风险降幅的一半。它仍依赖制备对和允许测量的范围。把两个单时优化相加只得到分解，还要证明跨时传输。

[两次优化](verification/Controller.lean#L221) · [联合源](verification/Controller.lean#L114) · [干涉项与涨落](verification/Controller.lean#L245) · [相位响应](verification/Controller.lean#L359)

### 隔离能推出多强的局部作用

先关闭偏置口。由上面两条可分别推翻的响应和联合态的正性，对实际固有速率 $f$ 有

$$
\omega([d])+u|f|\le M .
$$

这条不等式没有把强度界当作隔离定义。若 $u>0$，就得到每格的速率界。若 $u=0$，交换反射可在保持正常源为一的同时任意快地交换两个正交投影。这说明缺少的是独立的响应约束。

再考虑近邻串行协议，每一时刻至多打开一个接触。各站源读数与钟速有连续包络。令 $W_n$ 为各自峰值按约定取至少一后相乘的结果，$d_n$ 为该链路光程。假定局域评分稠密，远隔反射对易，任何外部可检测的跨接都能在该接触期间走完因果路径。在补论第 26 节指定的代数、标定 $u=1$ 和固定光学位置下，所有兼容协议在有限记录时间内均能保留制备可辨性和称序和，当且仅当

$$
\sum_n W_n^{-1}=\infty\quad\lor\quad\sum_n d_n=\infty .
$$

第一项使任意远处存在作用总量任意小的切口。第二项保证某条足够远的链路无法跨越。反射门的逆能写成正向共轭作用的多项式，所以第二项还能控制逆读出。若两个级数都收敛，能构造失败协议。仍有其他协议可以成功。

在径向模型中把隔离加强为“偏置关闭，且每条向外回溯的因果来路都达到指定初始面”。若径向标尺与钟速之比只依赖位置，则这项覆盖检验使径向端的光学长度无穷。于是每个局部实验在有限时段只需有限站点，前述逐站估计可以在这个范围内取共同上界。这没有对全空间预设同一个速率上限。

[强度界](verification/Controller.lean#L306) · [相消反例](verification/ClockChain.lean#L471) · [双级数充要判据](verification/OpticalChain.lean#L223) · [覆盖推出光程发散](verification/Capture.lean#L70) · [局部强度](verification/Capture.lean#L308) · [可逆读出](verification/Capture.lean#L332)

### 过去能否被一只不停走的钟辨认

要分开比较固定驱动下的一对制备和不同几何上的两条自洽解。

| 试验 | 可直接核对的事实 | 推论 |
| --- | --- | --- |
| 指数钟速的静态管道 | 每次局部交换耗时二，全部交换的记录时长之和为四。可检出作用有传播时间，但有一条来路绕过初始面。 | 任意有限前缀上 $I=1/2$，极限读出给 $I=0$。它没有通过加强隔离试验。 |
| 均匀钟速的静态管道 | 空间度规、单元体积、局部脉冲与前例相同，材料的横向压力响应不同。 | 加强隔离成立。每一有限时刻都可辨。相同的极限丢失只在无限时间出现。 |
| 封闭三维球面上的标记 | 同一套材料、无外接驱动、无空间边界。发生元在紧时间段上有界，物质满足 $\rho>\lvert P\rvert$。 | 压强响应在静止点附近不够正则。两条不同的过去可以汇合，即使掌握两个完整相位也无法辨别。 |

第三行最直接检验重新定义信息能否解决问题。令 $d=0,\pm1$ 仅用于列举解，$q=(dt/4)_+$。三条解满足 $a=1+q^4$ 和 $\dot a=dq^3$。内收与静止解在整个 $t\ge0$ 上共享全部记录。外扩与静止解则共享整个 $t\le0$。这排除了对该解类的所有历史对，既满足相同过去得零分、当前不同得正分，又严格守恒的总分。定理允许把全部可得的过去信息纳入两个分量。

每条解内的量子标记仍守恒。若压强对正半径连续可微，沿共同标记的几何初值问题局部利普希茨。相同初态决定相同几何，再由共同驱动推出量子态历史唯一。这一正面结果说明了正则性在哪一步起作用。

这里还有第三个问题。知道一套方程的解唯一，是否已足以让每对量子制备的称序和保持原值？若反作用使两支的自旋发生元分别为 $k,l$，纯态布洛赫向量为 $r,s$，附录 G 的[局部漂移定理](verification/formal/SymmetryOrder/Reaction/Rate.lean#L62)给出

$$
\dot I=-\tfrac12(k-l)\cdot(r\times s).
$$

唯一性没有使这个三重积自动为零。它衡量只读自旋时的局部收益。若不同分支的几何也能被读出，要另查联合代数的收益。H.8 使用完整的共同驱动，H.10 比较自洽解的完整记录。

[指数管道](verification/Throat.lean#L749) · [均匀管道](verification/UniformTube.lean#L290) · [闭球汇合](verification/ClockBranch.lean#L558) · [一般评分障碍](verification/ClockBranch.lean#L577) · [正则情形](verification/ClockBranch.lean#L847)

### 从称序守恒到含引力读数

选择两条量子态，使公共子空间的投影相同，剩余部分正交。初始标记与发生元的投影对易性可分别检验。两条源谱线为 $b+29g$ 与 $b+53g$，其中 $b\ge0,g>0$ 是独立标定的材料函数。共同驱动与保真传输使一次记录的总收益 $I_s$ 在后续实验中保持。读数给出

$$
C_s=53-24\sqrt{1-2I_s},\qquad M_t=b_t+C_sg_t .
$$

在该标记制备中，称序和相等与归一化源相等互推。没有这个制备条件，同样的预测收益可以伴随不同的源。对易性本身也给出标记概率不变，故这里没有把称序和宣称为唯一可用的不变量。

几何总量用式（733）的法向迹和方向离散度标定。其值不依赖对作用量加端点项，也不使用净引力通量或远处散射。固定标定后，合格的扫描给同一积分。下列齐次算例取 $8\pi G=1,\Lambda=0$。

* **闭球。** 场方程给 $E_\kappa=3V_0a(1+\dot a^2)=b(a)+C_sg(a)$。若所有方向长度不变，总量恒定。可微曲线给 $\dot E_\kappa=-3V_0a^2\dot a P$，压强来自固定制备下的虚功。
* **三环面。** 令 $h_i=\dot a_i/a_i$，$w=(h_2h_3,h_3h_1,h_1h_2)$，$v_J=(2/5)\sum_{i<j}(w_i-w_j)^2$。对补论中构造的耦合解，法向约束只需在一次初值上核对。由三个方向的虚功与空间方程传播约束，得到

$$
E_\kappa=\sqrt{(\kappa V+M_t)^2+V^2v_J}-\kappa V,\qquad V=a_1a_2a_3 .
$$

在单位周期和速率 $(1,2,3)$ 的具体解上，$M=11$，$E_0=\sqrt{657/5}$，两者的功率分别约为 $-19.74$ 和 $-21.30$。把源功率直接当作总功率会漏掉方向项。

**整场的静态结论。** 对逐点允许标记和恢复的系统，初始读数场给出法向迹的正确预报。若所有随体点的一切方向长度导数恒为零，伸缩率为零，空间曲率、材料读数和体积测度都不变，总量因而不变。几何本身也足以说明固定标定的静态读数恒定。称序和的额外内容在于由实际记录确定源，并给出跨尺度的预言。整个推导没有预设时间平移对称性或总能量守恒。

[信息与源的双向检验](verification/QuantumRecord.lean#L492) · [闭球](verification/Capture.lean#L402) · [三轴](verification/Capture.lean#L417) · [功率差](verification/ClockAxes.lean#L724) · [整场静态定理](verification/Capture.lean#L466)

### 哪些更强的要求仍不成立

同样的标记 $I=3/8$ 可配合三种不同几何。静止闭球的标定总量有限且为正。无限均匀圆柱两端光程无穷，每单位轴长却有相同的正贡献，积分发散。带抵消真空项的静止平直环面上，几何总量为零。另在同一个各向异性事件上，改变 $\kappa$ 可在保持输入读数和动力学不变的条件下改变总量。

因此可恢复性不蕴含足够快的空间衰减，正的仪器源不蕴含几何总量严格为正，信息测量也不能单独选定绝对能标。需要检验同一标定是否能通过独立的各向异性应力功实验。量子装置的源是算符，以上几何例子使用半经典期望值及约化场方程。这些结果没有涵盖任意量子化度规的动力学。

[积分判据](verification/ClockAxes.lean#L917) · [圆柱](verification/ClockAxes.lean#L1001) · [平直环面](verification/ClockAxes.lean#L1026) · [参数可分辨](verification/ClockAxes.lean#L791) · [复验方法](verification/README.md)

## 第 5.3 版复查结论

**最初的问题有三个层次。** 可以用一个损失函数分别定义称与序，并使两项都响应装置引力。要比较两个时刻，必须知道哪些读数能随联合系统传递。要再得到以能量为单位的总量，还须说明标尺怎样响应应力、曲率和体积。附录 G 和[短时响应与空间极限补论](verification/CHANNEL.md)给出这三步各自的证明与失效条件。

### 1　两项收益共同测量什么？

在同一组重复实验中以相同先验比较两种制备 $p,q$。允许自伴评分 $x$。令 $L(x)=(p(x)-q(x))/2$、$C(x)=(p(x^2)+q(x^2))/2$。用联合态 $\omega$ 测几何 $X$ 和装置应力 $T$，统一单位后取

$$
D=\omega((X+\alpha 1+\ell T)^2)+R,\qquad R\ge0,\qquad
F(x,y)=L(x)-\tfrac12[C(x)+D C(y)] .
$$

$D$ 包含应力方差和几何与应力的对称协方差。改变制备后，源的平均值还会通过场方程改变几何。取 $I=\sup_z F(z,0)$，分别优化相同评分与费用正交的评分。通过缩放变量得到

$$
S=\sup_z F(z,z)=\frac I{1+D},\qquad
O=\sup_z F(Dz,-z)=\frac{D I}{1+D}.
$$

[分解定理](verification/formal/SymmetryOrder/Reaction/Gains.lean#L64)中两项独立定义，零权重时第二项为零。[算符关联](verification/formal/SymmetryOrder/Reaction/Correlated.lean#L34)可用六次设置分离。$I$ 衡量一对制备在给定读数下的最优预测收益。对一件物体给出无须说明比较对象或量法的绝对称序值，仍无此结论。

### 2　从隔离到历史可辨还缺什么？

**半经典标尺。** 外端口输入为零使两条轨道服从同一内部方程。局部 Lipschitz 正则性保证相遇后在整个连通区间上一致。再由三条爱因斯坦空间方程恢复方向压力。在附录 G.11 的记号中，$v_i$ 为各方向响应的泡利向量，$k$ 为进动轴向量。对允许的全部初始速率与自旋，一份含压力响应导数的几何记录能辨识历史，当且仅当

$$
(\exists\,i,\ v_i\times k\ne 0)\quad\lor\quad \det(v_1,v_2,v_3)\ne 0 .
$$

见[相点的唯一性](verification/formal/SymmetryOrder/Reaction/Flow.lean#L44)、[可观测性判据](verification/formal/SymmetryOrder/Reaction/Rank.lean#L49)、[从历史律到总量的证明](verification/formal/SymmetryOrder/Reaction/Pipeline.lean#L44)。判据只对指定的有限阶记录成立。

**联合量子读数。** 提出可单独检验的短时条件。各步在同一联合代数上按时间复合，保持伴随，无概率放大。以有限分支 $Q(x)=\sum_j W_j^*xW_j$ 为例。在每个紧时间段上，步长 $h$ 趋零时一致要求

$$
\|1-Q(1)\|=o(h),\qquad
\sup_{\|x\|\le1}\left\|\sum_j[x,W_j]^*[x,W_j]\right\|=o(h).
$$

两项分别限制概率漏失与扰动。[分支振幅检验](verification/ClosedChannel.lean#L1046)给出充分条件。[二分复合](verification/ClosedChannel.lean#L1155)先恢复单位效应，再使[平方读数的缺陷](verification/ClosedChannel.lean#L1193)为零。极化与短步求逆导出保乘法的双射。于是末端全部联合期望值决定[过去的期望值记录](verification/ClosedChannel.lean#L1311)。最优评分和二阶费用双向传递，[称序和守恒](verification/ClosedChannel.lean#L1291)。不需要预设时间平移对称性、能量守恒或逆演化。此处不保证单份未知态的零误差判别。

**在无穷空间怎样检验？** 补论第 18–31 节先把有限截断的读数拉回同一制备时刻。若极限拉回为 $P$，初始自伴探针为 $y$，令 $\Delta(y)$ 为它到可读集合 $P(A)$ 的算符范数距离。终端完全相同的两个态对初始探针的[最大期望差](verification/SpatialLimit.lean#L314)恰为 $2\Delta(y)$。每个探针的距离都为零时，所有初始期望都能恢复。还可以[用远处操作检验](verification/SpatialLimit.lean#L711)，但反推须有足够丰富的外部操作。

**如何从局部作用推出这个条件？** 补论第 32–43 节要求局部探针稠密、同层和不相邻接口按式（73）对易、角速度有界且总用时有限。由此推出[正逆两向的空间余项](verification/Propagation.lean#L342)。有限区域内的时间细分收敛就给出[换序](verification/Propagation.lean#L867)。对于范数为一的局部评分，在原半径外多读 $k$ 格，令速率与用时的上界为 $J,T$，任取 $0<r<1$，则

$$
\|P v-x\|\le\frac{2\exp(2JT/r)r^k}{1-r}.
$$

$v$ 为在有限截断上由逆操作取得的终端评分。由此得到[预测误差](verification/Propagation.lean#L1011)和[两次引力读数](verification/Propagation.lean#L686)。这条路径不要求严格的传播半径，也没有假设空间收敛。它约束单个局部评分恢复的精度，全空间能量还取决于源和体积。

### 3　称序和在总能量证明中用在哪里？

取早期正参照 $i=I_s$，在当下同一制备的重复实验中取 $\alpha,\ell=\pm1$。由上面的分解直接得到

$$
\frac i8\left(S_{++}^{-1}-S_{-+}^{-1}+S_{+-}^{-1}-S_{--}^{-1}\right)
=\frac{i}{I_t}\omega(X).
$$

称序守恒消去误差因子。装置已造成的曲率变化仍在 $X$ 中。独立的体积标定用 $B=C_{\mathrm{geom}}+\operatorname{cof}H$ 表示几何响应，其中 $H$ 是固有时间伸缩率张量。补论式（24）至式（26）规定算符次序、体积权重和耦合常数。[两次扫描定理](verification/ClosedChannel.lean#L1326)要求可测性、体积覆盖及可列可加记录。若开区间内所有标记方向的长度算符固定，则 $H=0$，内禀曲率和体积权重不变，两个积分相等。积分有限时才是实值守恒。直接测得几何也能给出静态等式。称序守恒的可检验作用是允许复用旧参照。

**方向尺度律。** 平直三环面取固有周期 $a_i>0$，$h_i=\dot a_i/a_i$，$b=(h_2h_3,h_3h_1,h_1h_2)$，$Q=\sum_i b_i$。对选定的 $\kappa\ge0$ 和 $G>0$，[式（616）](verification/formal/SymmetryOrder/Reaction/Anisotropy.lean#L36)为

$$
E_\kappa=\frac{\prod_i a_i}{8\pi G}
\left(\sqrt{(\kappa+|Q|)^2+\tfrac65\sum_i(b_i-Q/3)^2}-\kappa\right).
$$

**封闭三球。** 取 $8\pi G=\hbar=1$、$V_*=2\pi^2$ 和独立标定的能级曲线 $0<g(a)\le a$，含公共零点。对镜像制备，进动保持 $I$ 和布洛赫向量长度平方 $\nu$。法向引力约束选定纵向极化的正负号。[式（691）](verification/formal/SymmetryOrder/Reaction/SpectrumLaw.lean#L33)和[式（692）](verification/formal/SymmetryOrder/Reaction/SpectrumLaw.lean#L47)给出

$$
E_\kappa(t)=3V_*a_t(1+\dot a_t^2)=V_*g(a_t)\big(3+\sqrt{\nu_s-2I_s}\big),\qquad
\frac{E_\kappa(t)}{E_\kappa(s)}=\frac{g(a_t)}{g(a_s)} .
$$

这时几何总量与源的平均能级相同，二者相加会重复计量。恒定半径给出 $6\pi^2a$。运动段的压力方程见[G.55 的场方程检验](verification/formal/SymmetryOrder/Reaction/SpectrumField.lean#L46)。G.31–G.34 还给出[长度固定、压力改变](verification/formal/SymmetryOrder/Reaction/RigidGain.lean#L51)且[没有类时等距流](verification/formal/SymmetryOrder/Reaction/Rigid.lean#L39)的解。

### 4　哪些反例仍然有效？

- **动力学。** [定理 209](verification/formal/SymmetryOrder/Reaction/Obstruction.lean#L29)给出同一内部作用律下具有共同完整过去的平滑解，装置应力涨落严格为正。后来几何不同。凡相同记录得零、不同记录得正的因果辨识量都无法守恒。此处的相互作用缺少局部 Lipschitz 正则性。
- **可用读数。** [定理 243 的扇区算例](verification/formal/SymmetryOrder/Reaction/RegularPair.lean#L60)有唯一的完整演化。完整、受限、镜像三种实验分别给出 $1/2$、从 $0$ 变到 $1/2$、$7/32$。无外部输入不能规定可访问的观测量。
- **仅保概率。** 在[同一有源几何](verification/ClosedChannel.lean#L941)上，约化退相位使镜像和降至 $7d^2/32$，源和压强的均值与方差不变。该比较只检验有效通道，未把环境计入整体测量。[幅度减半实验](verification/channel.html)给出四倍读数及约 5.17% 的另一种偏差。
- **空间极限。** [完整交换](verification/SpatialLimit.lean#L1279)在各有限截断都保留 $1/2$，极限为零。[同一条链改用逐次减半的转角](verification/Propagation.lean#L1510)，极限仍为 $1/2$，指定的源矩相同。后者在[任意远处仍有响应](verification/Propagation.lean#L1728)。前者不能在相同局部条件下用一致有界的时间和速率实现。两者只比较已标定的源读数，未求出控制器的完整引力反作用。[交换实验](verification/chain.html) · [误差实验](verification/propagation.html)
- **能量的定义域。** [无穷圆柱](verification/formal/SymmetryOrder/Reaction/Replication.lean#L42)上等价条带的正读数排除了非负、有限可加的有限总量。[刚性平直环面](verification/formal/SymmetryOrder/Reaction/Counterweight.lean#L68)上读数可为零。各向异性时改变 $\kappa$ 还可改变总量。唯一、有限、非零的普适物理总能量仍不能由这套称序数据确定。

[第 5.3 版复验指南](verification/README.md) · [主库运行记录](verification/RESULTS.txt) · [附录 G 复算](verification/REACTION.txt) · [短时重验](verification/CHANNEL.txt) · [空间极限](verification/LIMIT.txt) · [联合重验](verification/PROPAGATION.txt) · [中文补论 PDF](verification/CHANNEL.pdf)

## 第 5.2 版复查结论

**一句话回答。** 能以同一种损失单位测两项信息，能在明确条件下严格证明称序守恒，也能在指定几何与独立标定下得到静态守恒和非静态尺度关系。要求单由物理隔离推出前述全部结论，已经与一组闭合时空的解冲突。下面逐步指出可用的推论和缺失条件。

### 一次测量、跨时保持与历史可辨识性

取一对等先验制备，在共同模板及其剩余预测任务中分别优化平方损失。对带标记伸缩率张量 $H$ 取余子式，令 $C$ 为以平面法向标记的空间曲率算子。以固定单位测量，取式（437）的零偏置。可得

$$
B=C+\operatorname{cof}H,\qquad
D=(\operatorname{tr}B)^2+\tfrac65\|\operatorname{dev}B\|_F^2,\qquad
S=\frac{I}{1+D},\quad O=\frac{DI}{1+D}.
$$

两个优化问题给出[同一时刻的分解](verification/formal/SymmetryOrder/Intrinsic/Nonlinear.lean#L32)。这里的对称性指预测模板的交换约束，有序性指放宽模板后的剩余可预测性。数值依赖制备、可用观测与仪器。这种定义让不同任务可以比较，却不指定一个脱离观测程序的宇宙常数。仅用余子式会丢失正负号和秩一信息，加入两组[预偏置](verification/formal/SymmetryOrder/Intrinsic/Shift.lean#L73)与方向标记才能按 F.4 对任意张量复原。

**最直接的反驳试验。** 在无边界三环面的同一个爱因斯坦标量理论中，取连续可微势（416），其导数在零点附近不满足局部利普希茨条件。主能量条件成立。两条光滑解的标量分别在 $b<c$ 后启动。到 $b$ 为止的全体记录和任意阶导数都相同，到 $c$ 已有不同的伸缩率。任何只读这些因果记录、对相同记录给零而对不同记录给正值的总信息，都不能对此制备对守恒。具体实验的和从 $0$ 变为 $1/2$。见[定理 114](verification/formal/SymmetryOrder/Intrinsic/BlindPast.lean#L46)。加测当前张量的任意非线性函数也读不出尚未发生的分支。这个例子没有否定适定的爱因斯坦物质系统的唯一性定理。

**能证明什么。** 零端口去掉了外力。内力在每个分辨率的响应界和发散穿越时间排除分支。还需要切片可读、内部运算保持子代数、所有时刻的场生成历史代数，才能从[轨道唯一](verification/formal/SymmetryOrder/Intrinsic/LocalChange.lean#L37)走到[所有制备可辨](verification/formal/SymmetryOrder/Intrinsic/Instant.lean#L138)。在等距联合输出模型，检验 $K_i^*K_j=c_{ij}1$ 给出另一条[充要判据](verification/formal/SymmetryOrder/Intrinsic/Resolved.lean#L79)。它检验未读出的自由度有没有携带输入记录。对总系统的隔离不能保证任一局部读出都通过。F.52 在明列的有界算符与可测性条件下给出量子读数，未把量子引力的普遍动力学作为已证事实。

### 静态守恒到底用到了什么

1. 历史判据使同一对可区分制备提供一个跨时刻的正参照。于是接收者能把一个对称读数译回几何响应。这个步骤没有能量变量。
2. 用分离通道、等幅参考场与调零条件给出式（442）的局部标准。访问映射将权重推成固有体积，当且仅当它对所有非负信号给出同一积分，见[扫描判据](verification/formal/SymmetryOrder/Intrinsic/Cells.lean#L56)。这允许改变次序与重访次数。换切片、换局部标准或不补偿重数都超出结论。
3. 同一法向标记下，若某开区间内每一点的每个方向都保持长度，则极化确定的整个空间度规保持，$H=0$，由全长度场导出的 $C$ 和体积元也保持。固定标准的积分因此恒定。[定理 125](verification/formal/SymmetryOrder/Intrinsic/Complete.lean#L53)不假定时间平移对称性。即使不做增益通信，若直接知道这些几何场，同一积分也恒定。称序守恒承担的是参照复用。

非静态时，均匀单元的三个尺度为 $a_i$，法向主速率为 $h_i=\dot a_i/(Na_i)$。在主架下 $B_{ii}=C_{ii}+h_jh_k$，其中 $(i,j,k)$ 取循环排列，$B_{ij}=C_{ij}$ 对非对角元成立。以 $m=\operatorname{tr}B$、$v=\tfrac65\|\operatorname{dev}B\|_F^2$ 表示，得到[式（458）](verification/formal/SymmetryOrder/Intrinsic/Principal.lean#L37)

$$
E_\kappa=\frac{V_0a_1a_2a_3}{8\pi G}
\left(\sqrt{(\kappa+|m|)^2+v}-\kappa\right).
$$

在一般场上逐点积分。均匀各向同性时再用空间场方程与符号条件，得到[压强功](verification/formal/SymmetryOrder/Intrinsic/Work.lean#L33) $\dot E_\kappa=-P\dot V$。若只知道总体积或三个全局尺度，尚缺内禀曲率、方向资料与演化律。

### 与独立引力质量的交叉检验

**失效范围。** 体积标准在常密度恒星上会[多算束缚贡献](verification/formal/SymmetryOrder/Intrinsic/Binding.lean#L95)。它在静态平直三环面给零，在无净能流的静态无限圆柱上[发散](verification/formal/SymmetryOrder/Intrinsic/Cylinder.lean#L55)。在圆三球上，以所有中心且至多半球大的球为测试，有限非负可加测度拟合球对称质量的[最小最坏相对误差](verification/formal/SymmetryOrder/Intrinsic/Sky.lean#L60)是 $(3\pi-4)/(3\pi+4)$，约 40.41%。两颗恒星还可在真空点给出相同的 $C,H$ 而总质量[相差八倍](verification/formal/SymmetryOrder/Intrinsic/Twins.lean#L42)。这排除了一些普遍标定的设想，保留了另测半径、邻域及非局域方案的可能性。

**尺度的必要性。** [守恒推论与绝对尺度](verification/SCALE.md)把恒星反例扩展到按相对半径标记的完整剖面。给定同一密度参数，所有张量读数和相应两项收益逐点相同，质量却随表面半径的三次方变化。即使允许任意附加观测，与剖面一起能恢复质量的充要条件仍是它们合在一起能恢复半径。该判据对固定相对半径的一个外部对称收益也成立。不同静态解之间的不可辨识不能说明单个解违反能量守恒。

**可完成的推导。** 在球对称、正规中心、局部源符号和局部时间一致的有限物质范围内，径向方程给出[非紧空间可积性](verification/formal/SymmetryOrder/Intrinsic/Layer.lean#L136)与外部质量相等，时间方程给出[跨时刻守恒](verification/formal/SymmetryOrder/Intrinsic/SourceMotion.lean#L66)。[定理 180](verification/formal/SymmetryOrder/Intrinsic/Whole.lean#L57)把这个含引力的物理量与称序接收程序相连。正性还要有非零源见证。外部质量公式允许变换测量球面。该路线不需要渐近平直，不适用于没有外部的闭合宇宙。

**怎样排查循环。** [定理 182](verification/formal/SymmetryOrder/Intrinsic/RatioLaw.lean#L63)表明，同时测两项时比值 $O/S$ 消去当下的和。沿用旧参照则会留下可检验的误差。新增的[两球实验](verification/TWO-SPHERE.md)只收同一时刻两个外部对称收益与半径，先分开恢复称序和与质量，再比较时刻。若增益漂移而物理质量保持，它仍能识别两者的差别。[膨胀尘埃球](verification/formal/SymmetryOrder/Intrinsic/DustEvery.lean#L51)给出恒定总质量 $1024/(30375G)$，外部同一标记处的 $O/S$ 随面积半径的负六次方变化。这个实例同时检验了守恒的总量、相互转移的两个分量及变化的方向尺度。

**能否实际代入全部实验参数？** [联合算例](verification/LABORATORY.md)用两个正交量子态和显含时间的内部响应产生二分之一的参照。标记二处从时刻四到六十，面积半径变为四倍，收益比降为原来的 1/4096。用两次读数分别复原的质量与源积分相同。此处把量子装置作为测试探针，未把它的反作用写入爱因斯坦方程。见 [24 个证明](verification/Laboratory.lean) 和[运行记录](verification/LABORATORY.txt)。

[第 5.2 版程序说明](https://github.com/beiyu252/papers/blob/7d837850411df66ee7de12ae3e678e7160cd10e0/symmetry-order/verification/README.md) · [附录 F 复算](verification/INTRINSIC.txt) · [两球验证](verification/TWO-SPHERE.txt) · [论文](paper.pdf)

## 第 5.1 版复查结论

**哪一步会丢失信息？** 在附录 E 固定轴的次序、时钟、制备和单位。收缩方向的一根带符号标尺唯一确定三轴真空的历史标签，因此它的分布确定历史概率律。对于不同的两种制备，两个预测增益以同一损失为单位，和在切片间守恒。内部动力学和切片可读性在这里都可明查。第 56 节给出相同过去、不同未来的孤立解，故这一步无法从隔离单独推出。

接收端若只得到普通零偏置的两个增益，情况会改变。所有历史的两个增益逐时刻、逐探测长度相同。即使另给单位时刻三条尺度、所有体积和平均伸缩，仍无法在单位时刻保证指定扫描的总量落在任一固定倍数内。这是汇总时丢失的方向信息。将矩阵平方纳入同一物理单位的预测实验可恢复精确值，代价是在传输前掌握张量。

| 检验 | 可核查的正面结果 | 尚需保留的条件 |
| --- | --- | --- |
| 方向变化率和剪切 | 三个[标量增益](verification/formal/SymmetryOrder/Kasner/ThreeGains.lean#L57)与正参照确定三阶实对称矩阵的特征多项式 | 同谱矩阵仍可给出[不同截面](verification/formal/SymmetryOrder/Kasner/Rotations.lean#L55) |
| 从隔离到守恒 | 利用[标记解族和标尺](verification/formal/SymmetryOrder/Kasner/Snapshots.lean#L57)恢复历史概率律并转移正参照 | 依赖解族及可测观测，未包括任意量子引力系统 |
| 静态的含引力读数 | 所有方向长度在区间上不变时，定理 66、82 和 84 给出相应标定结论 | 指定扫描和标定另有物理内容，第 5.0 版的闭宇宙与非紧反例依然适用 |
| 非静态的方向关系 | [式（375）](verification/formal/SymmetryOrder/Kasner/Meter.lean#L58)由三尺度和速率预报指定扫描，另得[两时刻界](verification/formal/SymmetryOrder/Kasner/Bounds.lean#L45)和两端的精确幂次 | 同一时空有[两种完整扫描](verification/formal/SymmetryOrder/Kasner/FlatSweep.lean#L57)，零值与严格正值共存 |
| 精确补测 | 在有序三轴族上，[一个非线性增益](verification/formal/SymmetryOrder/Kasner/Recovery.lean#L48)及正参照可预报任意正时刻的扫描 | [普通时间记录](verification/formal/SymmetryOrder/Kasner/Indistinguishable.lean#L55)可对应无上界的总量比 |
| 有界测量误差 | 固定正参照和引力常数，单位时刻最坏绝对误差有[单次上界](verification/formal/SymmetryOrder/Kasner/WorstCase.lean#L37)和[全记录下界](verification/formal/SymmetryOrder/Kasner/WorstCase.lean#L47)，同为平方根阶 | [任意正容差](verification/formal/SymmetryOrder/Kasner/Precision.lean#L54)排除统一倍数保证。允许各设置的误差相关，未假设独立噪声 |

因此，称序守恒提供了跨切片可比较的参照。能量单位由独立的曲面实验和引力常数给出。当前理论能确定选定规程的读数，单靠守恒无法证明任意孤立系统有唯一、有限且非零的总能量。反例针对文中明列的观测与测量规则，并未排除未来提出不同的物理定律。

[附录 E](paper.md) · [新证明](verification/formal/SymmetryOrder/Kasner/) · [复算记录](verification/KASNER.txt) · [辨识到演化的总定理](verification/formal/SymmetryOrder/Kasner/Conclusion.lean#L26) · [验证说明](verification/README.md)

## 第 5.0 版复查结论

[中文论文](paper.md)第 55 至 73 节从同一组问题出发，加入六方向实验、逐层耦合上界、双轴引力模型和反向检验。对应[形式化证明](verification/PROOFS.md)、[坐标复算](verification/DIRECTIONAL.txt)和[原始审计记录](verification/RESULTS.txt)。

| 最初的要求 | 本版得到的结论 | 可直接查验的限制 |
| --- | --- | --- |
| 同一单位表示对称和有序 | 选定制备、对称模板和预测损失，分别测两项增益 | [剪切进入两个分量](verification/formal/SymmetryOrder/Directional/Gains.lean#L40)，和本身不再携带剪切方向 |
| 由物理隔离推出历史态可辨识性 | 结合内部响应、切片可读性和历史生成可以推出 | [两条孤立解](verification/formal/SymmetryOrder/Directional/ScalarRicci.lean#L38)先有相同过去，随后分开 |
| 兼容量子和广义相对论模型 | [量子局域耦合](verification/formal/SymmetryOrder/Directional/Quantum.lean#L61)与[引力耦合方程](verification/formal/SymmetryOrder/Directional/MatterHistory.lean#L19)分别给出恢复机制 | [完整偏置的量子歧义](verification/formal/SymmetryOrder/Directional/SharpInterval.lean#L49)仍需补测，未覆盖任意量子引力系统 |
| 静态时含引力总量守恒 | [标尺实验](verification/formal/SymmetryOrder/Directional/ReadingChain.lean#L81)给出指定扫描的守恒量。[静态闭宇宙](verification/formal/SymmetryOrder/Directional/Realization.lean#L38)中它正且有限 | [扫描选择](verification/formal/SymmetryOrder/Directional/PathChoice.lean#L39)影响数值，[空间发散](verification/formal/SymmetryOrder/Directional/EndsPair.lean#L41)不由时间守恒排除 |
| 运动时求出尺度关系 | 一般公式保留全部方向和曲面数据。给定场方程时可作[积分预报](verification/formal/SymmetryOrder/Directional/MatterTransport.lean#L81) | [双轴真空](verification/formal/SymmetryOrder/Directional/TemporalLimit.lean#L30)中，零偏置标量到二阶仍允许任意大的总量比 |

### 为何加入剪切还不够

在给定切片上，选同一对制备、同一损失、同一标尺。以 $\theta$ 表示平均伸缩率，$\sigma$ 表示去迹部分。对称增益与有序增益的比值信息归结为 $D=\theta^2+2\|\sigma\|_F^2/15$。该式不区分相反剪切。若需要切平面行列式，必须知道相对于曲面法向的方向。保存正参照后，[七组设置](verification/formal/SymmetryOrder/Directional/Gains.lean#L66)足以恢复经典张量。把偏置实验减少一组，即使读取两项也存在[数据碰撞](verification/formal/SymmetryOrder/Directional/Gains.lean#L70)。该下界针对固定设置和一般张量，不限制某个特殊引力解族。

### 隔离具体在哪一步起作用

内部响应原理限制导数可由哪些相邻层自由度产生，以及产生它们的最大系数。隔离只把外部输入设为零。将场投到切片可测空间的商空间后，只剩不可见的差异。在正的单调耦合预算下，倒数和发散给出[逐层消去差异](verification/formal/SymmetryOrder/Directional/Arrival.lean#L73)，进而得到[所有历史态的可辨识性](verification/formal/SymmetryOrder/Directional/Histories.lean#L54)。若倒数和收敛，[逆向构造](verification/formal/SymmetryOrder/Directional/OptimalTime.lean#L32)给出同类约束允许的反例。

这说明原理可独立检验。可以先测局域耦合与读数生成，再检验后来的增益和是否保持原参照。只看一对制备的和恒定，无法反推所有历史都可辨识。把全历史标签直接交给每个切片，会跳过需要论证的步骤。

### 静态推导是否循环

沿[主证明](verification/formal/SymmetryOrder/Directional/Total.lean#L60)反查。给定可区分的制备，称序守恒把早期的正参照传到后期。除以对称增益即可反演方向数据。用面积半径、空间曲率和曲面法向资料计算质量，再与独立通过物理测试的曲面规则比较。当所有方向的长度始终固定时，时间伸缩为零，空间项相同。逐面相同意味着规定扫描上任意分割的读数变差相同，故上确界以及扫描族下确界相同。

守恒在这条推导中节省了后期标定。若已有全部几何资料，直接代入同一曲面公式也能算总量。由此不能把称序和当成能量，或由无量纲守恒单独导出引力常数和扫描规则。依赖审计能检查选定的反向调用，不能代替对物理假设的逐条判断。

### 两个可以重复的实验

1. [固定空间，改变电磁场](verification/formal/SymmetryOrder/Directional/Realization.lean#L38)。取 $a=2,\ b=1,\ G=1$。共同参照为 $1/2$。电场随时间变化，磁场随之变化，霍普夫总量为 $\pi^{3/2}/16$。换一条相位相反的历史，应力仍相同。仅登记应力会破坏本实验的辨识条件。
2. [固定参照，改变真空历史](verification/formal/SymmetryOrder/Directional/MovingPair.lean#L46)。取 $r=2$ 和 $-1/2$。两条历史在同一单位圆切片有相同的平均速率和剪切平方，全部零偏置增益相同，总量却相差四倍。两条时间记录有相同的值及一、二阶导数，三阶导数差为 $500$。**这个数使用单位半径与单位参考长度。** 对共同的任意半径，式（350）给出相反剪切的差 $256z^3/a^2$。见[精确反演调用](verification/Applications.lean#L697)。

### 可以证伪什么

若对已确认满足响应上界的装置发现历史碰撞，先查被遗漏的自由度、外部输入、测量精度和模型正则性。若八组自标定与保存的参照不符，就不能继续用七组反演。若两种独立的局部标定一致而两种整体扫描仍有差异，这恰是定理 72 预言的现象。任意孤立系统的绝对总能量、严格正性与空间收敛性仍不能由现有前提推出。

## 第 4.1 版复查结论

### 原反例说明什么

在式（169）中，空间体积元只含 $a^3$。其时间导数测到体积尺度的速率 $V=\dot a$，径向长度和角向长度的不同变化还带有剪切 $\Sigma=a\dot f$。在 $f=0$ 的圆切片上，空间形状也会遗漏这个速率。

第 41 节的两次访问都有半径一和 $V=2\epsilon$，剪切分别为 $\epsilon$ 和 $-\epsilon$。取 $0<\epsilon\le1/200$。把局部质量沿每条扫描的总变差再取下确界。第 47 节已知差值的下界，第 50 节在允许两种极轴时将它精确算出。

| 问题 | 同一个解上的结果 |
| --- | --- |
| 仅按原极轴扫描 | 两次总量相差 $8\epsilon^2/G$ |
| 允许任意平滑体积分割且包含两种极轴 | 分别为 $(1+8\epsilon^2/5)/G$ 和 $(1+\epsilon^2)/G$ |
| 完整体积历史与守恒标签相同 | 只用这些输入的两点最优最大误差为 $3\epsilon^2/(10G)$ |
| 补测赤道两个方向 | 式（201）至（203）精确区分两者，式（205）控制误差 |

### 独立性与适用条件

1. **物理起点。** 先指定可观测量和历史态。式（137）和（138）描述逐层演化和逼近，无需能量、信息守恒或时间平移群。它们蕴含切片可辨识性。若直接假设式（127），在全体态上其逻辑强度已等于相对历史的全制备守恒。二者等价本身不足以给出独立的动力学依据。
2. **参照。** 预测增益的分解不自行比较时刻。演化条件把早期称序和 $i$ 传到后期。读出对称增益后才能求速率。若制备无差别则 $i=0$，这个反演失效。
3. **引力。** 曲率标定与扫描规则另外给出。式（196）的几何差可以先于任何称序实验求出。式（203）说明用哪些读数能恢复这个独立目标。没有从一个抽象常数确定引力单位、零点或扫描类。
4. **静态与运动。** 各方向长度和规定的几何观测不变，固定扫描类下的总量守恒。共同伸缩可用式（145）。有剪切时需要方向输入。双标尺结论限于特定圆访问、速率范围和可辨认的赤道，不能用来假定一般量子引力几何也存在这些标尺。

### 为什么继续加一个守恒标签仍不够

对任意固定的一根标尺，用式（213）构造与该方向相配的闭合解。四次访问的内禀度规均相同，单个有符号速率分成两对相同信号。任何沿整条历史不变的标签都无法再拆分这些对子。对 $0<\epsilon\le1/1000$，式（217）的误差至少为 $4329\epsilon^2/(3200G)$。取方向系数 $3/40$，按每对真值中点输出就能取等。换方向时允许更换解。这个限制不涉及在许多位置测同一方向的协议。

[双标尺推导](verification/formal/SymmetryOrder/Rate/TwoRods.lean#L50) · [单标尺反例](verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L80) · [独立复算](verification/SHARP.txt) · [第 4.0 版存档](https://github.com/beiyu252/papers/tree/5d8c63860b126d5043bd7091b249b24a64ce706d/symmetry-order)

以下保留此前各版的复查。较早的下界在原条件下仍成立。

## 第 4.0 版复查结论

**复查问题。** 第 3.0 版指出，同一闭合解可以在两次膨胀中重访同一空间度规，守恒标签也相同。第 4.0 版把速率放入观测实验，同时检验这一步究竟消除了哪些歧义。

| 要求 | 第 4.0 版的检验 | 结论 |
| --- | --- | --- |
| 同一量纲度量称与序 | 第 65–68 页。两个受不同约束的预测实验给出相同单位的增益 | 反射对称和剩余可预测性可这样度量。不是对所有对称群或热力学有序度的唯一选择 |
| 包括引力的量子及经典制备 | 第 69–72、103–108 页。[辨识判据](verification/formal/SymmetryOrder/Rate/CStarScope.lean#L31)与[传播条件](verification/formal/SymmetryOrder/Rate/Propagation.lean#L59) | 全状态判据成立。具体理论还要说明物理历史、可观测代数和切片映射 |
| 各向长度不变时能量守恒 | 第 73–84、102、108 页。[经典分支](verification/formal/SymmetryOrder/Rate/Physical.lean#L46)与[量子分支](verification/formal/SymmetryOrder/Rate/Physical.lean#L75) | 可在局部质量标定和固定扫描规则下推出。量子测量需要说明滤波次序和哪些算符保持不变 |
| 从时间变化得到尺度关系 | 第 83、109–113 页。[经典伸缩](verification/formal/SymmetryOrder/Rate/TwoScales.lean#L33)、[量子伸缩](verification/formal/SymmetryOrder/Rate/TwoScales.lean#L47)及[收敛限制](verification/formal/SymmetryOrder/Rate/FiniteSpeeds.lean#L78) | 同比例伸缩给出 $E_*=aH(\dot a^2)$。一般空间另需方向和曲率，非紧端可以发散 |
| 只用体积尺度、速率和任意守恒标签 | 第 88–93、117–122 页。[最小化后的反例](verification/formal/SymmetryOrder/Rate/Separated.lean#L72) | 连完整的相对体积历史都不够。不能推出每个孤立系统的唯一、有限、严格正的绝对能量 |

### 哪一步用到了守恒

1. 式（55）分别优化两个实验。代数分解给出同一时刻的和，尚未比较两个时刻。
2. 式（127）只比较态。命题 37 的传播检验不出现预测增益或能量。对全体态，定理 35 也证明辨识性与相对历史的全制备守恒等价，故辨识性需要独立依据。
3. 从可区分的标签制备推出正参照。接收者只得到后期的若干对称增益时，依靠参照反演。命题 21 给出丢掉参照的歧义。若已经知道全部几何，也能直接计算曲率。
4. 引力标定用平直面片、独立混合和弱场轨道。整体选取分段总变差，必要时再对指定类取下确界。保持物理几何和协议不变，给作用量加端点项不改变读数。协议的物理选择仍需论证。

### 两个可以复算的数值检验

- **原反例。** 当 $a=1$、$v=1/32,3/32$ 时，式（92）的两个归一化对称增益分别为 $1024/1025$ 和 $1024/1033$。由此恢复两半球总量差 $1/(128G)$。
- **加强反例。** 取 $\epsilon=1/200$、$G=1$。式（102）在标准球面扫描上相差 $1/5000$。对连续体积扫描取下确界后，式（155）保证差值至少为 $1/160000$。只用所列相同输入的任何单值预测至少一次误差不小于 $1/320000$。

式（168）允许增加三个方向增益，此时[重建差值](verification/formal/SymmetryOrder/Rate/Minimized.lean#L65)。几何数据的增加消除了这两个事件间的歧义。它没有从一个常数预报未知的速率。

[精确复算](verification/RATE.txt) · [交互实验](verification/explore.html) · [第 3.0 版存档](https://github.com/beiyu252/papers/tree/4a7457f9bbc7e803c9730c376422728715bbca8c/symmetry-order)

## 第 3.0 版复查结论

本次复查根据[现行论文](paper.md)第 22 至 32 节和[新增复算](verification/PREDICTION.txt)。下方保留针对原定义的检验和第 2.1 版的补证，作为引入预测实验的原因。

| 问题 | 在新定义下能证明什么 | 原反例还有何作用 |
| --- | --- | --- |
| 称与序的和能否守恒 | 在同一次二元制备实验中，分别优化对称预测和剩余预测。定理 7 给出分解，定理 8 从双向模拟推出守恒。完整量子演化和具有可测可逆发展的引力数据均可应用。 | D.8 说明单用瞬时空间曲率会漏掉动力学信息。完整实验的结论不能移植给任意重测的局部仪器。 |
| 静态能量 | 第 48 页从空间固定经称序守恒恢复独立标定的星团总能量。第 51 页对固定曲面族给出霍金质量守恒。 | 第 49 页证明新读数全都有界仍允许无限总质量。第 62 页给出零径压标定无法区分的不同压力响应。 |
| 能量与尺度 | 第 52 至 56 页分别加入伸缩速度、形变梯度或无碰撞谱，给出精确等式和伸缩界。 | 第 59 页给出更强的同一历史检验。对任意守恒标签，当前尺度相同甚至全部内禀距离相同仍不足以确定所考察的质量。 |

### 怎样避免把守恒结论放回定义

先指定两个物理制备、对称作用和可用读数。对一次实验，预测增益是标签均方误差相对恒报零的降低量。对不同时刻，需从态的搬运或记录映射验证模拟条件。把整个时空解保存在任一时刻可用的外部档案中，会把该条件变成记账约定。第 24 节要求说明实际的完整记录。

能量另由物理仪器和场方程确定。静态推导使用[局部总量、积分与标定的依赖记录](verification/PATHS.txt#L663)。无碰撞模型的[运动推导](verification/PATHS.txt#L745)使用早期占据权重、红移和法向场约束。权重保持来自粒子配对，不能据此声称仅由称序守恒得出了物质演化方程。

### 一个可复算的否定检验

第 30 节的闭合宇宙具有内部标量场源。取 $t=0,\pi$，空间尺度都是 1，速度分别为 $1/32$ 和 $3/32$。赤道质量 $M=a(1+\dot a^2)/(2G)$ 相差 $1/(256G)$。对两半球总变差，差值为 $1/(128G)$。一个同时适用于这两个事件、只使用守恒标签和内禀尺度的估计量，至少在一个事件上误差达到 $1/(512G)$，这里以赤道质量为目标。可查[同一历史反例](verification/PATHS.txt#L776)和[误差下界](verification/PATHS.txt#L809)。

在[离线实验](verification/explore.html)中选择“同一宇宙”，把两时刻对调，差值变号。选择“静态压力”，固定测站并改变时刻，可以单独查看压力响应。示例采用数值计算，精确证明见[索引](verification/PROOFS.md)。

---

## 初次复查的结论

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

[本版论文](paper.md)第 241 至 252 页给出了这次复查后的结果。第 246 至 249 页增加了同一系统随时间整体伸缩的判据。它与上文比较两个静态制备的结论使用不同的度规与适用条件。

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
