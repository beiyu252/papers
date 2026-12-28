# 守恒能推出什么，质量还需要哪一条尺度

[English](SCALE.en.md) · [Lean 源码](ScaleTest.lean) · [独立检验](check_scale.py) · [运行记录](SCALE.txt) · [两球实验](TWO-SPHERE.md)

第 5.2 版附录 F.71 与 F.95 的补证。先精确区分两条逻辑命题，再用一族正规恒星检验。以下的“恢复”指存在一个对整类输入有效的单值函数，不预设其连续性、计算成本或测量精度。

## 只凭一个不变量

令 $X$ 为候选状态或模型的集合，$D:X\to Y$ 是保留的数据，$E:X\to\mathbb R$ 是由另一种实验标定的量。以下三项等价。

1. 任意保持 $D$ 的对合变换都保持 $E$。对合指施用两次回到原状态。
2. $D(x)=D(y)$ 总能推出 $E(x)=E(y)$。
3. 在数据的值域上存在函数 $f$ 使 $E=f\circ D$。

若第二项失败，只须交换那两个状态，其他状态不动，便得违反第一项的对合。若第二项成立，在每个非空等值集任选一个代表，读出它的能量，便得第三项。第三项保证一切保持数据的变换都保持能量。见 [`levels`](ScaleTest.lean#L32) 和 [`factorization`](ScaleTest.lean#L47)。这里交换两个数学输入只用于检验逻辑蕴含。

**若已给出动力学，判据会改变。** 从物理理论指定的转移关系 $R$ 中留下两端数据相同的边。只沿这些边要求守恒，恰好等价于 $E$ 在由边的自反、对称、传递闭包形成的每个连通类中恒定。闭包中的反向边利用等式的对称性，不要求物理演化可逆。在给定 $R$ 下，每个如此守恒的实数量都能从 $D$ 恢复，当且仅当任意同数据的两个输入都属于同一连通类。若有两个类，取一个类的示性函数即可反驳。见 [`allowed`](ScaleTest.lean#L77) 与 [`reachability`](ScaleTest.lean#L90)。

因此，一个特定系统的能量可以由场方程保证守恒，即使不同系统有相同的称序和与不同的能量。定理 125 使用了静态长度场和固定标定，定理 179 使用了爱因斯坦张量的两个法向方程。把这些信息删掉，推理就变成了更强的第一项。

## 保留整条曲率与伸缩率剖面

沿用定理 156 的常密度恒星，取 $G>0$，密度参数 $c>0$，表面面积半径 $R>0$，限制 $cR^2\le3/4$。本节的 $c$ 不是光速。球对称质量标准在表面给出

$$
M=\frac{R}{2G}\bigl(1-q(R)^2\bigr)=\frac{cR^3}{2G}.
$$

在每个相对半径 $\lambda=r/R>0$ 记录以径向为第一轴的正交标架下的完整空间曲率 $C$ 和方向伸缩率 $H$，以固定物理单位表示。界面处取内部极限。记录不包括绝对长度、体积权重、压力、钟速或按固有距离求的导数。由内外度规直接得到

$$
H=0,\qquad
C(\lambda)=\begin{cases}
c\,\mathbf 1_3 & 0<\lambda\le1,\\
\displaystyle\frac{c}{2\lambda^3}\operatorname{diag}(2,-1,-1) & \lambda>1 .
\end{cases}
$$

两条完整剖面相同当且仅当密度参数相同。证明见 [`internal`](ScaleTest.lean#L138)、[`external`](ScaleTest.lean#L125) 和 [`profiles`](ScaleTest.lean#L150)。即使补上界面的外极限，第二行仍与半径无关。固定同一个预测实验，在每个相对半径任取依赖这两个张量的控制，两个增益分别相同，见 [`two_outputs`](ScaleTest.lean#L176)。只传送和时，连密度参数也无法区分。取 $R=4Gm$、$c=1/(2R^2)$，每个指定的 $m>0$ 都是与同一称序和相容的恒星模型质量，见 [`one_output`](ScaleTest.lean#L181)、[`every_mass`](ScaleTest.lean#L239) 和 [`no_calibration_from_sum`](ScaleTest.lean#L250)。如果另选一种让制备本身编码半径的规则，应独立论证该规则。

**定量界。** 对于同一剖面，记

$$
R_*=\sqrt{\frac{3}{4c}},\qquad M_*=\frac{cR_*^3}{2G}.
$$

最大质量 $M_*$ 可以取到。半径乘以 $0<u\le1$ 保持同一剖面，质量乘以 $u^3$，故严格正的质量可以任意接近零。一个估计值 $y$ 对这整类恒星保证绝对误差不超过 $\delta$ 的充要条件为

$$
M_*-\delta\le y\le\delta.
$$

上端约束来自趋零的质量，下端约束来自最大质量。对区间内所有质量，两个约束也充分。因此唯一最优估计和最小最坏绝对误差都为 $M_*/2$。没有有限倍数保证。在允许剖面变化时，任何仅依赖剖面的估计的最坏绝对误差无界。见 [`shrink`](ScaleTest.lean#L289)、[`tiny`](ScaleTest.lean#L300)、[`interval`](ScaleTest.lean#L322)、[`minimax`](ScaleTest.lean#L337)、[`only_center`](ScaleTest.lean#L346)、[`no_factor`](ScaleTest.lean#L355) 和 [`unbounded_error`](ScaleTest.lean#L365)。例如 $G=1,c=3/4$，最优值与误差都是 $3/16$。

## 怎样补回尺度

若另有一个任意类型的观测 $Z$，则“剖面与 $Z$ 能恢复质量”等价于“剖面与 $Z$ 能恢复表面半径”。这是因为相同剖面上质量是半径的严格递增函数。见 [`supplement`](ScaleTest.lean#L214)。更强的是，在一个固定 $\lambda>1$ 处只保留正参照 $I$ 下的零偏置对称收益 $S$。式（572）给出

$$
M=\frac{(\lambda R)^3}{2G}
\sqrt{\frac59\left(\frac{I}{S}-1\right)} .
$$

因恒星质量严格为正，同一个 $S$ 对应的三次项系数非零。于是连这一条收益与 $Z$ 也有同样的充要判据，见 [`decoded`](ScaleTest.lean#L396)、[`single_gain`](ScaleTest.lean#L406)、[`one_radius`](ScaleTest.lean#L410) 和 [`one_supplement`](ScaleTest.lean#L436)。绝对面积半径是可选的补测之一。式（549）的固有梯度也能提供尺度。相对位置的标记不能替代这些数据。

这里比较了不同的静态解。没有构造一条从小恒星跳到大恒星的孤立演化，也没有据此否定某颗静态恒星的能量守恒。反例针对缺少绝对尺度的观测类。保留完整长度场的静态证明不受影响。

## 复验

~~~sh
python check_scale.py
(cd formal && lake build SymmetryOrder)
python check_scale.py --lean
~~~

六项独立测试包括三状态转移的穷举、从径向度规重算曲率和误差界的有理数算例。加上最后一个选项，程序以警告即错误模式编译 32 个外部 Lean 命题，分别检查公理报告。它们与库内重放、151 个应用和两球证明分开计数。
