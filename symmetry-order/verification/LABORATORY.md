# 用两个量子态标定尘埃球的引力质量

[English](LABORATORY.en.md) · 论文 F.91–93 · [Lean 源码](Laboratory.lean) · [独立程序](check_laboratory.py) · [运行记录](LABORATORY.txt)

**要检验哪一步？** 定理 180 含有装置、制备和几何三组条件。这里把每组输入都指定下来。接收者只保存一次正参照，随后每次接收一个对称收益和一个面积半径。另一路对整个非紧切片积分。[`joint`](Laboratory.lean#L237) 把两次接收和两次积分交叉比较。各量采用附录 F.2 的固定单位。

## 1　怎样得到参照

取复二阶矩阵代数。制备 $p,q$ 分别读出第一和第二个对角元。对任一自伴预测量，未受限制的收益为

$$
A=\begin{pmatrix}a&z\\\bar z&b\end{pmatrix},\qquad
\frac{2L(A)-Q(A)}2
=\frac12-\frac{(a-1)^2+(b+1)^2+2|z|^2}4 .
$$

因而 $A=\operatorname{diag}(1,-1)$ 达到唯一最大值 $I=1/2$。这一步不使用尘埃球的质量、几何或任何接收值。[`distinguishable`](Laboratory.lean#L102) 给出区分制备的见证，[`contrast`](Laboratory.lean#L122) 给出切片上的精确值。

程序是一个以时间为指标的矩阵族，当前操作只取其中一项。两个程序可在这一时刻相同、在另一时刻不同，见 [`different_programs`](Laboratory.lean#L41)。这不妨碍区分制备。任意当前矩阵都有常值程序作为原像。这一例特意给出充分的操作能力，并未从隔离推断这种能力。

设装置外部输入恒为零。每个矩阵通道把相位变量 $y$ 映为 $yA$，见 [`sealed`](Laboratory.lean#L100) 与 [`value`](Laboratory.lean#L79)。取

$$
y(t)=1+t^2,\qquad F(t,y)=\frac{2t}{1+t^2}y,\qquad \dot y=F(t,y).
$$

由 $(t\pm1)^2\ge0$ 得到对第二变量的全局 Lipschitz 常数一，见 [`speed`](Laboratory.lean#L54)、[`response`](Laboratory.lean#L59) 和 [`curve`](Laboratory.lean#L67)。通道在时刻零产生全部矩阵。若一个闭星子代数包含某一相位的所有通道，也包含相应响应的所有通道，因为它们只乘了同一个实数。把这些条件列入装置后，[`slice`](Laboratory.lean#L108) 调用历史态判据，[`score`](Laboratory.lean#L113) 与 [`stored`](Laboratory.lean#L118) 对任一时刻、任一速率张量和六路偏置给出同一个称序和。这里程序的非单射性和制备的可辨识性针对两种不同的对象。

## 2　两条相互核对的测量路线

**全域。** 用恒等标记和按测度累加的读出单元。[`coverage`](Laboratory.lean#L132) 核对覆盖条件。[`integral`](Laboratory.lean#L137) 将实际装置代入 F.91 的扫描定理。对每个 $G>0$ 和 $t>0$，报告有限且为正。式（583）的积分为

$$
\int_0^\infty \frac{2F(\xi)^2F'(\xi)}{3G}\,d\xi
=\frac{1024}{30375G}.
$$

这里 $F(\xi)$ 是式（576）的径向函数，与装置的响应函数分属两个模型。体积扫描更换标记时，原定理要求推前测度相同。

**外部。** 每个 $\xi>1$ 都位于真空中。接收者用

$$
M_{\rm rec}=\frac{R^3}{2G}\sqrt{\frac59\left(\frac{1/2}{S}-1\right)} .
$$

[`exterior`](Laboratory.lean#L149) 和 [`agreement`](Laboratory.lean#L157) 对任意两个正时刻证明，当前接收值等于另一个时刻的源积分，也等于当前的积分。[`changing`](Laboratory.lean#L166) 同时给出两项收益严格反向变化。质量的跨时刻相等来自爱因斯坦方程和真空外部。称序守恒使接收者可沿用原来的分子。根号给出质量绝对值，选取正值用到了源的符号条件。

## 3　从原始分数读回质量

取 $G=1$，固定 $\xi=2$。令 $w^3=t+4$。这条标记上 $R=8w^2/15$，$u=2/(3w^3)$，$O/S=9u^4/5$。

| $t$ | $w$ | $R$ | $S$ | $O$ | $O/S$ |
|---:|---:|---:|---:|---:|---:|
| 4 | 2 | 32/15 | 5760/11521 | 1/23042 | 1/11520 |
| 60 | 4 | 128/15 | 23592960/47185921 | 1/94371842 | 1/47185920 |

[`first_pair`](Laboratory.lean#L188)、[`last_pair`](Laboratory.lean#L196) 和 [`length_values`](Laboratory.lean#L204) 从模型推出表中的半径与两项收益。半径变成四倍，收益比变为原来的 $4^{-6}=1/4096$，见 [`six_powers`](Laboratory.lean#L216)。两次开方分别得到 $1/144$ 和 $1/9216$。[`raw_meter`](Laboratory.lean#L225) 直接核算两个根式，不调用源积分，均得 $1024/30375$。

**静态对照。** [`stellar`](Laboratory.lean#L173) 对文中恒密度星族的任意外部半径成立。取密度参数 $1/8$，表面半径一，在半径二处读出 $1/16$，见 [`static_example`](Laboratory.lean#L181)。时刻可任取，装置本身仍随时间变化。

## 4　可复算的范围

~~~sh
python check_laboratory.py
(cd formal && lake build SymmetryOrder Mathlib.Analysis.CStarAlgebra.Matrix)
python check_laboratory.py --lean
~~~

五项检验用有理数检查 625 个自伴预测量、时变响应、两个指定时刻、一百个外部样本与静态星。全域积分由多项式系数逐项计算。最后一条命令严格编译 24 个独立命题并检查各自的公理报告。它们单列于正式库、151 个应用和另外两份补证之外。

本例说明正参照、静态读数与动态读数可由同一装置实现。量子系统在这里充当测试探针，未求解它对时空的反作用。本例没有给出任意闭合宇宙的绝对能量，也没有证明任意隔离装置都能读取完整历史态。
