// 由随附的中文论文排印。使用 Typst 0.15.2，可离线编译。
// Figures are original SVG plots in the figures directory.
#set document(title:"称序守恒定律的量子判据与引力质量的尺度极限",keywords:("称序守恒","量子通道","群平均","主序","引力质量","准局域能量"),date:none)
#let ink=rgb("#142838")
#let deep=rgb("#0c3046")
#let teal=rgb("#006865")
#let gray=rgb("#476272")
#let light=rgb("#c4d2d8")
#let sans=("Segoe UI","Microsoft YaHei","Noto Sans SC")
#let bodyface=("Libertinus Serif","Noto Serif SC","SimSun","Microsoft YaHei")
#set page(paper:"a4",margin:(left:53pt,right:53pt,top:60pt,bottom:55pt),
 header-ascent:33%,footer-descent:36%,header:[
 #set text(font:sans,fill:gray,size:9pt)
 #text(fill:teal,weight:"bold")[数学物理] #h(7pt) 称序守恒定律 #h(1fr) #text(fill:gray)[量子通道与球对称引力]
 #v(4pt)
 #line(length:100%,stroke:.55pt+light)
 ],footer:[
 #line(length:100%,stroke:.55pt+light)
 #v(2pt)
 #set text(font:sans,fill:gray,size:9pt)
 预印本　·　第 1 版 #h(1fr) #context counter(page).display("1")　/　#context counter(page).final().first()
 ])
#set text(font:bodyface,lang:"zh",region:"CN",fill:ink,size:12.45pt)
#set par(justify:true,leading:10.7pt,spacing:14.3pt)
#show heading.where(level:1):it=>block(above:0pt,below:15.5pt,sticky:true)[#text(font:sans,fill:deep,weight:"bold",size:19.5pt)[#it.body]]
#show heading.where(level:2):it=>block(above:16.5pt,below:9.2pt,sticky:true)[#text(font:sans,fill:teal,weight:"bold",size:13pt)[#it.body]]
#show strong:it=>text(font:sans,weight:"bold",fill:deep,it.body)
#show link:set text(fill:teal)
#show math.equation.where(block:true):set block(above:14pt,below:14pt,breakable:false)
#show math.equation.where(block:true):set text(size:13.3pt,fill:deep)
#set enum(indent:6pt,body-indent:7pt,spacing:6pt)
#set list(indent:6pt,body-indent:7pt,spacing:6pt)
#let head(t)=block(width:100%,below:14pt)[#set par(justify:false)
 #align(center)[#text(font:sans,fill:deep,size:20.2pt,weight:"bold")[#t]]]
#let english(t)=block(width:100%,above:9pt,below:13pt)[#set par(justify:false,leading:4.5pt)
 #align(center)[#text(font:"Libertinus Serif",fill:teal,size:13.2pt,weight:"bold")[#t]]]
#let version(t)=block(width:100%,above:14pt,below:21pt)[#align(center)[#text(font:sans,fill:gray,size:9.7pt)[#t]]]
#let numberedeq(n,t)=block(width:100%,breakable:false,above:11pt,below:11pt)[
 #place(right+horizon,dx:2pt)[#text(font:"Libertinus Serif",size:11.5pt,fill:gray)[(#n)]]
 #align(center)[#t]]
#let graphic(path,caption)=block(above:14pt,below:13pt,width:100%,breakable:false)[
 #image(path,width:100%)
 #v(4.2pt)
 #set text(size:10pt,fill:gray)
 #set par(leading:5pt)
 #caption]
#let statement(t)=block(width:100%,above:12pt,below:12pt,inset:(left:10pt,right:10pt,y:8pt),fill:rgb("#f0f7f6"),stroke:(left:1.55pt+teal))[#set par(leading:7.5pt)
 #t]


#set table(inset:(x:9pt,y:5.4pt),stroke:none,
 fill:(_,y)=>if y==0 {teal} else if calc.odd(y){rgb("#edf5f6")} else {white})
#show table.cell.where(y:0):set text(font:sans,size:11.35pt,weight:"bold",fill:white)
#show table.cell.where(x:0):set text(weight:"bold")



#head[称序守恒定律的量子判据与引力质量的尺度极限]
#english[A three-state test for symmetry--order conservation and a scale limit for gravitational mass]

#version[预印本 · 第 1 版 · 2026 年 12 月 24 日]

#strong[摘要]　给定一组对称操作，将结构读数正交分解为对称平均所保留的分量与被平均消去的分量。本文称二者平方强度之和的守恒为称序守恒，研究它在何种条件下成立、可由多少输入检验，以及它对引力总能量有何约束。对同维有限量子通道，令 $F_c (rho) = "Tr" [rho^2 (I + c rho^2)^(- 1)]$。当 $0 lt.eq c lt.eq 4 \/ 3$ 时，只要最大混合态、一个谱简单的对角态及其本征基中的等幅叠加态各自保持这一标量，通道就必为幺正共轭。对每个 $c > 4 \/ 3$，两能级反例使该推论失效。给出含读数误差的钻石范数上界，并证明一般情形的平方根阶与临界两能级情形的四次根阶不可改进。对球对称爱因斯坦星团，证明局部自旋测量、对称信息的尺度积分、称序总量和有序信息各自的大尺度系数给出同一引力质量，等式允许正无穷。显式非紧解和闭合宇宙说明，信息守恒本身不足以普遍保证绝对总能量的唯一性、有限性与正性。

#strong[关键词]　称序守恒　群平均　量子通道　主序　准局域质量　非紧空间

#set par(leading:8.2pt,spacing:12.9pt)
#set text(size:12.1pt)
== Abstract
We decompose a structural signal into its invariant projection and its orthogonal remainder. For a completely positive trace-preserving map between matrix algebras of the same finite dimension, preservation of the scalar $F_c$ on three specified inputs certifies unitary conjugation whenever $0 lt.eq c lt.eq 4 \/ 3$. Qubit channels disprove the implication for every larger parameter. We derive a quantitative diamond-norm estimate with sharp error exponents, including a fourth-root regime at the qubit endpoint. For spherical Einstein clusters we identify a common extended-real value for an orbital spin measurement, a scale integral of the isotropic signal and a large-scale coefficient of the total or anisotropic signal. A noncompact positive-density example and a closed universe separate conservation of structural information from the existence and uniqueness of an absolute, finite and strictly positive total energy.

#strong[范围]　文中的“定律”指有明确前提的数学守恒命题。量子通道与经典时空是两种独立实现，未假设统一的量子引力动力学。
#set par(leading:10.7pt,spacing:14.3pt)
#set text(size:12.45pt)


#pagebreak()

= 1　问题与研究背景
一组旋转可以抹去方向，却保留旋转平均。相位平均可以消去相干项，却保留对角成分。若分别记录保留和消去的两部分，它们的强度能否严格互补？若互补性在少数输入上成立，能否断定整个物理过程都保存信息？把同一思路用于空间曲率时，它又能决定多少引力能量？本文依次研究这三个问题。

== 1.1　用语与已知结果
“称”是对给定对称操作取平均后留下的结构。“序”是相对于该对称性的偏离。有序一词在这里不涉及热力学熵减。改变所选对称操作，通常会改变两个分量。总强度只取决于原始信号。量子态纯度、群平均与不对称性度量已有充分研究 \[1--3\]。本文用“称序守恒”概括下面的正交分解与相应动力学结论，不将勾股恒等式本身作为新物理定律。

少量输入态表征量子门的方法已有先例。Reich、Gualdi 与 Koch 研究了目标门的表征 \[4\]，Goerz、Reich 与 Koch 在耗散控制中使用了三种输入 \[5\]。Mayer 与 Knill 从若干态的保真度约束过程保真度 \[6\]，Wallman 等通过纯度表征噪声的幺正性 \[7\]。本文沿用非简并混合态、相干态和最大混合态的设计。这里不指定目标门，只比较每种输入在映射前后的一个标量。我们求使判据普遍有效的参数范围及误差指数。三个标量不能识别具体是哪一个幺正算符。

在广义相对论中，准局域质量、边界能量与封闭宇宙的整体量需要分别定义 \[12--14\]。本文选取球对称的米斯纳--夏普质量作为独立比较量，推导它与结构信息之间的关系。推导中不用正则哈密顿量、净引力通量或远处光线散射。

== 1.2　适用范围与约定
量子部分将整个被研究系统的操作描述为完全正保迹映射。允许检验的映射包括有噪声的过程。几何部分采用号差 $(- \, + \, + \, +)$，令光速为 1，$G$ 为牛顿引力常数。参数 $c$ 始终表示探针响应参数。空间固定指在同一组随体标记下，所有空间方向的固有距离均不随时间变。该条件允许各位置的钟速随时间变化。

本文将包含全部物质与引力、无外部驱动和外向能流的整体作为孤立系统。该定义包括无边界的整个空间。若把“总质量有限”纳入孤立的定义，有限性问题就已在定义中得到回答。

#pagebreak()

= 2　称与序的正交分解
设 $cal(H)$ 是实或复希尔伯特空间，紧群 $cal(G)$ 以连续幺正表示 $V_g$ 作用其上。以归一化 Haar 测度定义

$ P X = integral_(cal(G)) V_g X thin d g \, #h(2em) Q = I - P \, #h(2em) S (X) = norm(P X)^2 \, quad O (X) = norm(Q X)^2 . $

左不变性给出 $V_h P X = P X$，故 $P^2 = P$。由 $V_g^dagger = V_(g^(- 1))$ 及反演不变性，$P^dagger = P$。因此 $P$ 恰投影到不动向量空间。有限群下积分为算术平均。

#statement[#strong[定理 1（称序守恒）]　对于任一信号 $X$ 及任一时刻的正交投影 $P_t$，有]

#numberedeq("1")[$ S_t + O_t = norm(X_t)^2 \, #h(2em) O (X) = 1 / 2 integral_(cal(G)) norm(X - V_g X)^2 thin d g . $]

若物理演化 $X_t = W_t X_0$ 中 $W_t$ 是等距线性映射，则总量严格守恒。反过来，若同一线性映射对所有初始信号都保持此和，它必等距。两种陈述均无需 $W_t$ 与 $P$ 对易。

#strong[证明]　两分量的内积为 $chevron.l X \, P_t (I - P_t) X chevron.r = 0$。展开群平均距离，利用 $chevron.l X \, P X chevron.r = norm(P X)^2$ 即得第二式。范数守恒的逆命题由极化恒等式给出。投影恒等式本身没有规定演化，动力学内容在于识别哪些映射满足等距条件。证毕。

== 2.1　对称操作可变时的交换
若轨道可微且 $P$ 固定，则 $dot(S) = 2 "Re" chevron.l P X \, dot(X) chevron.r$，等距演化下 $dot(O) = - dot(S)$。若投影变化，仍有总和恒等式，单项变化中还要计入测量基准的改变。

以量子比特为例，取共轭群 ${ I \, Z }$，其中 $Z = "diag" (1 \, - 1)$。纯态振幅为 $(cos theta \, sin theta)$，信号取密度矩阵，范数取希尔伯特--施密特范数。直接求得

$ S = 1 - 1 / 2 sin^2 (2 theta) \, #h(2em) O = 1 / 2 sin^2 (2 theta) . $

从 $theta = 0$ 到 $pi \/ 4$，有一半总强度从对角分量转移至非对角分量。总信息守恒允许结构发生实际变化。

#graphic("figures/split.svg")[图 1　相位平均下的两种强度。在 π/4 处，两者各为 1/2，整个区间的总和均为 1。]

#pagebreak()

= 3　量子实现与尺度约束
令 $rho$ 为正的迹类密度算符，$"Tr" rho = 1$。在希尔伯特--施密特空间上取 $V_g X = U_g X U_g^dagger$。由谱函数演算定义

$ Y_c (rho) = rho (I + c rho^2)^(- 1 \/ 2) \, #h(2em) f_c (x) = frac(x^2, 1 + c x^2) \, #h(2em) c gt.eq 0 . $

定义 $S_c = norm(P Y_c)_2^2$，$O_c = norm((I - P) Y_c)_2^2$，下标 2 表示希尔伯特--施密特范数。由式（1），若 $p_j$ 为 $rho$ 的本征值，则

#numberedeq("2")[$ F_c = S_c + O_c = sum_j f_c (p_j) lt.eq sum_j p_j^2 lt.eq 1 . $]

任意时变幺正共轭将 $Y_c$ 变为同一共轭下的 $Y_c$，所以每个 $c$ 的总量守恒。此处没有要求演化形成时间平移群。$c = 0$ 给出纯度。有限维时若以 $I \/ d$ 为基准对 $rho$ 作中心化，总强度变为 $"Tr" rho^2 - 1 \/ d$，守恒判定相同。

== 3.1　一个本征值的不同尺度响应
取无量纲灵敏度 $sigma > 0$，记 $c = sigma^4$，$Phi (v) = v^2 \/ (1 + v^2)$。单个本征值的响应 $y = Phi (sigma^2 p)$ 满足

#numberedeq("3")[$ y (b sigma) = frac(b^4 y (sigma), 1 + (b^4 - 1) y (sigma)) \, #h(2em) frac(d y, d ln sigma) = 4 y (1 - y) . $]

于是 $D (sigma) = sigma^(- 3) sum_j y_j = sigma F_(sigma^4)$。以 $m_n = sum_j y_j^n$、$Delta m_n = m_(n + 1) - m_n$ 记各阶矩，逐项计算得

$ frac(d m_n, d ln sigma) = 4 n (m_n - m_(n + 1)) \, #h(2em) (- 1)^k Delta^k m_n = sum_j y_j^n (1 - y_j)^k gt.eq 0 . $

这里 $n gt.eq 1$，$k gt.eq 0$。在紧尺度区间上可用常数乘 $p_j^2$ 支配各项及一阶导数。式（3）针对单个响应，对不同本征值求和后不能直接套用同一非线性公式。

== 3.2　全尺度积分
由非负性交换求和与积分。对非零 $p$ 换元 $u = sigma sqrt(p)$，得到

#numberedeq("4")[$ integral_0^oo D (sigma) thin frac(d sigma, sigma) = kappa thin "Tr" rho^(3 \/ 2) \, #h(2em) kappa = integral_0^oo frac(d u, 1 + u^4) = frac(pi, 2 sqrt(2)) . $]

因此量子全尺度积分有限且不超过 $kappa$。下面只在一个选定尺度检验三个输入，无须先知道整个谱。

#pagebreak()

= 4　三态判据与精确尺度边界
设 $d gt.eq 2$，$cal(E) : M_d (bb(C)) arrow.r M_d (bb(C))$ 完全正且保迹。取任一正交归一基 $\| i chevron.r$，制备

#numberedeq("5")[$ u = I \/ d \, quad D = "diag" (p_1 \, dots.h \, p_d) \, quad P_(+) = \| + chevron.r chevron.l + \| \, #h(2em) \| + chevron.r = d^(- 1 \/ 2) sum_i \| i chevron.r . $]

其中 $p_1 > dots.h.c > p_d gt.eq 0$，$sum_i p_i = 1$。可取 $p_i = 2 (d + 1 - i) \/ [d (d + 1)]$。$P_(+)$ 是秩一态，与作用于算符空间的群平均投影 $P$ 不同。

#statement[#strong[定理 2（三个标量的充分性）]　固定任一 $0 lt.eq c lt.eq 4 \/ 3$。以下条件等价。]

+ 对式（5）的三个输入 $X$，分别有 $F_c (cal(E) (X)) = F_c (X)$。
+ 存在一个幺正矩阵 $U$，对所有 $X$ 有 $cal(E) (X) = U X U^dagger$。
+ 对所有密度矩阵及所有 $c' gt.eq 0$，$F_(c')$ 都守恒。

对于每个 $c > 4 \/ 3$，都有二能级通道和符合式（5）的输入使第一条成立而第二条失败。这是对所有允许输入设计均有效的精确边界。

== 4.1　主序所需的标量不等式
为证明定理，令 $x \, y gt.eq 0$，$x + y lt.eq 1$。直接相减得到

$ f_c' (x) - f_c' (y) = 2 (x - y) R_c (x \, y) \, $

#numberedeq("6")[$ R_c = frac(1 - 2 c x y - c^2 x y (x^2 + x y + y^2), (1 + c x^2)^2 (1 + c y^2)^2) . $]

置 $a = x y \, med b = x + y$。有 $a lt.eq 1 \/ 4$，$a (b^2 - a) lt.eq a (1 - a) lt.eq 3 \/ 16$。分子至少为 $(1 + c \/ 4) (1 - 3 c \/ 4) + 2 c (1 \/ 4 - a)$。又有 $1 \/ 4 - a gt.eq (x - y)^2 \/ 4$，且 $(1 + c x^2) (1 + c y^2) = 1 + c b^2 - c a (2 - c a) lt.eq 1 + c$。故在定理的区间上

#numberedeq("7")[$ R_c (x \, y) gt.eq K_c + frac(c (x - y)^2, 2 (1 + c)^2) \, #h(2em) K_c = frac((1 + c \/ 4) (1 - 3 c \/ 4), (1 + c)^2) . $]

即使在端点，$x eq.not y$ 时右侧仍为正。这里使用了本征值之和的约束。只要求 $f_c$ 在整个单位区间凸，会得到较窄的范围。

#pagebreak()

= 5　从谱的主序到幺正共轭
对降序概率向量 $x \, z$，若 $h_i = sum_(j lt.eq i) (x_j - z_j) gt.eq 0$ 且 $h_d = 0$，记作 $x succ z$。仍以 $F_c (x)$ 表示 $sum_i f_c (x_i)$。设 $g_x$ 是 $x$ 相邻严格不同分量的最小正差，常向量的 $g_x$ 定为零。

#statement[#strong[引理 1（定量主序）]　记 $Delta_2 = norm(x)_2^2 - norm(z)_2^2$。当 $x succ z$ 且 $0 lt.eq c lt.eq 4 \/ 3$ 时，]

#numberedeq("8")[$ F_c (x) - F_c (z) gt.eq k_x Delta_2 \, #h(2em) k_x = K_c + frac(c thin g_x^2, 8 (1 + c)^2) . $]

#strong[证明]　置 $w (t) = (1 - t) x + t z$，$delta_i = w_i - w_(i + 1)$。将导数沿线段积分并对分量作分部求和，得

$ F_c (x) - F_c (z) = 2 integral_0^1 sum_(i < d) h_i delta_i R_c (w_i \, w_(i + 1)) thin d t . $

将式（7）代入。常数项给出 $K_c Delta_2$。利用 $delta_i gt.eq (1 - t) (x_i - x_(i + 1))$，另得下界 $c sum_(i < d) h_i (x_i - x_(i + 1))^3 \/ [4 (1 + c)^2]$。再用 $2 sum h_i (x_i - x_(i + 1)) = Delta_2 + norm(x - z)_2^2$ 即得式（8）。同理 $Delta_2 = norm(x - z)_2^2 + 2 sum h_i (z_i - z_(i + 1))$。若 $x eq.not z$，则 $x$ 不可能为常向量，故 $k_x > 0$ 且 $Delta_2 > 0$。这证明了严格下降。证毕。

== 5.1　定理 2 的正向证明
任何概率向量都主序于均匀向量。第一项测试和引理 1 迫使 $cal(E) (u) = u$，故通道保单位算符。取任意态 $X$ 的本征基 $\| i chevron.r$ 和输出本征基 $\| j' chevron.r$。矩阵

$ T_(j i) = chevron.l j' \| cal(E) (\| i chevron.r chevron.l i \|) \| j' chevron.r $

非负，列和与行和均为 1。故输出谱 $z = T x$ 满足 $x succ z$ \[8\]。引理 1 使 $D$ 和 $P_(+)$ 的输出均与输入等谱。

将 $D$ 的输入与输出按相同降序排列。因 $p_i$ 两两不同，第一行的凸组合等于 $p_1$ 必须全取第一项，依次删行列可知 $T = I$。每个基投影的输出因正性而只能是对应的基投影。取通道的等距扩张 $V$ \[9, 10\]，于是 $V \| i chevron.r = \| i' chevron.r ⊗ \| e_i chevron.r$。因 $P_(+)$ 的输出纯，所有单位向量 $e_i$ 必须共线。将各相位吸收入 $\| i' chevron.r$ 即得同一幺正算符。其余两个蕴含由式（2）直接得到。

#pagebreak()

= 6　超出边界时的反例
在二能级系统记 $P = P_(+)$、$Q = I - P$。以下构造均为完全正保迹映射。写 $f = f_c$，$x_plus.minus = 1 \/ 2 plus.minus z$。直接通分得到两个恒等式

#numberedeq("9")[$ f (x_(+)) + f (x_(-)) - 2 f (1 \/ 2) = frac(z^2 (4 - 3 c + 4 c z^2), 2 (1 + c \/ 4) (1 + c x_(+)^2) (1 + c x_(-)^2)) \, $]

#numberedeq("10")[$ f (x) + f (1 - x) - f (1) = frac(v [c (c + 2) v - 2], (1 + c) (1 + c x^2) [1 + c (1 - x)^2]) \, #h(2em) v = x (1 - x) . $]

== 6.1　两类失效机制
#strong[当 $4 \/ 3 < c < 2$。] 取 $z = sqrt((3 c - 4) \/ (4 c)) in (0 \, 1 \/ 2)$，$D = "diag" (1 \/ 2 + z \, 1 \/ 2 - z)$。作二元测量并按结果制备新态

$ cal(E) (X) = "Tr" (P X) P + "Tr" (Q X) thin [2 z P + (1 - 2 z) Q] . $

它固定 $P$，把 $u$ 和 $D$ 都送到 $(1 \/ 2 + z) P + (1 \/ 2 - z) Q$。这与 $D$ 等谱，而式（9）又使其与 $u$ 有相同的标量读数。通道没有保持 $u$ 本身，故非幺正。

#strong[当 $c gt.eq 2$。] 选 $x in \[ 1 \/ 2 \, 1 \)$ 使 $x (1 - x) = 2 \/ [c (c + 2)]$。令 $Delta$ 为对角去相干通道，取

$ cal(E) = (2 x - 1) "id" + 2 (1 - x) Delta . $

它固定 $u$ 和任意对角 $D$，把 $P$ 送到谱为 $(x \, 1 - x)$ 的混合态。由式（10）第三项测试也通过。两种构造合起来证明了定理 2 中的精确边界。

== 6.2　原测试集中的三个输入各有作用
在任意维度中，省略 $P_(+)$ 时可取 $D$ 基下的完全去相干。省略 $D$ 时可在含 $\| + chevron.r$ 的基下去相干。省略 $u$ 时，按 $P_(+) \, I - P_(+)$ 测量，分别制备 $E_1 = \| 1 chevron.r chevron.l 1 \|$ 与 $(D - E_1 \/ d) \/ (1 - 1 \/ d)$。后者因 $p_1 > 1 \/ d$ 为密度矩阵。此通道固定 $D$，把 $P_(+)$ 映为纯态，却将 $u$ 送到 $D$。这些例子说明本组测试不可直接删项，没有排除其他测试设计。

#graphic("figures/threshold.svg")[图 2　式（9）的读数差随谱偏移量变化。圆点对应 c = 1.7 时一个非零偏移的等读数解。]

#pagebreak()

= 7　读数含误差时的稳定性
令 $epsilon.alt_X = \| F_c (cal(E) (X)) - F_c (X) \|$，其中 $X = u \, D \, P_(+)$。记 $g = min_(i < d) (p_i - p_(i + 1))$。写 $k_D \, k_(+)$ 表示式（8）用于 $D$ 和 $P_(+)$ 的谱时的系数，后者取 $g_x = 1$。引入

$ a_c = K_c + frac(c [1 - (1 \/ 2 + 1 \/ d)^2], 8 (1 + c)^2) \, #h(2em) b_c = frac(c, 2 (d - 1) (1 + c)^2) . $

当 $c = 0$ 时略去涉及 $1 \/ b_c$ 的项。当 $a_c = 0$ 时略去涉及 $1 \/ a_c$ 的项。记

#numberedeq("11")[$ eta = d min {sqrt(epsilon.alt_u \/ a_c) \, thin (epsilon.alt_u \/ b_c)^(1 \/ 4)} \, #h(2em) B_X = frac(epsilon.alt_X + 2 eta, k_X) + eta \, quad X = D \, P_(+) . $]

#statement[#strong[定理 3（确定性误差界）]　固定式（5）的输入以及 $0 lt.eq c lt.eq 4 \/ 3$。存在幺正矩阵 $U$，令 $cal(U) (X) = U X U^dagger$，则]

#numberedeq("12")[$ norm(cal(E) - cal(U))_diamond.stroked.small lt.eq min {2 \, med 6 [frac(d + 1, g^2) B_D + d B_(P_(+))]} . $]

钻石范数取不带 $1 \/ 2$ 的约定，即允许任意有限辅助系统的诱导迹范数上确界 \[10\]。该界适用于已知三个误差上界的实验，不包含从有限份样品估计谱函数的统计开销。常数依赖维数与谱隙，谱隙很小时上界可能退化到 2。

== 7.1　从最大混合态控制保单位性
令 $v$ 为 $cal(E) (u)$ 的谱减去均匀向量，$w_i (t) = 1 \/ d + t v_i$。因 $sum v_i = 0$，

$ epsilon.alt_u = 2 / d integral_0^1 t sum_(i < j) (v_i - v_j)^2 R_c (w_i \, w_j) thin d t . $

在 $0 lt.eq t lt.eq 1 \/ 2$ 上，$w_i + w_j lt.eq 1 \/ 2 + 1 \/ d$。式（7）证明中保留的 $2 c (1 \/ 4 - w_i w_j)$ 因此至少为 $c [1 - (1 \/ 2 + 1 \/ d)^2] \/ 2$。利用 $sum_(i < j) (v_i - v_j)^2 = d norm(v)_2^2$，得 $epsilon.alt_u gt.eq a_c norm(v)_2^2$。另由式（7）的平方差项积分，得

$ epsilon.alt_u gt.eq frac(c sum_(i < j) (v_i - v_j)^4, 4 d (1 + c)^2) gt.eq b_c norm(v)_2^4 . $

末步是对 $d (d - 1) \/ 2$ 对分量使用柯西不等式。因此 $W = cal(E) (I) - I$ 满足 $norm(W)_2 lt.eq eta$。

#pagebreak()

= 8　从三个误差到通道距离
== 8.1　将谱偏差化为交换子估计
对 $X = D \, P_(+)$，按第 5 节构造矩阵 $T$，输入、输出谱记为 $x \, y$。$T$ 列随机，行和偏离 1 的向量 $r$ 是 $W$ 在输出本征基上的对角，故 $norm(r)_2 lt.eq eta$。从行和大于 1 的每行移去多余质量，再在各列内分给不足的行。总移出量与总需求相等，可按需求比例分配，得到双随机矩阵 $T'$。每一行的修改同号，故

$ z = T' x \, #h(2em) \| z_i - y_i \| lt.eq \| r_i \| \, #h(2em) norm(z - y)_2 lt.eq eta . $

重排 $z$ 不改变谱函数或范数。对 $G_x (w) = F_c (w) - k_x norm(w)_2^2$，由 $0 < k_x lt.eq 1$ 和 $0 lt.eq f_c' (w_i) lt.eq 2 w_i$，在概率单纯形上 $norm(nabla G_x)_2 lt.eq 2$。由 $x succ z^arrow.b$ 和式（8），$G_x (x) gt.eq G_x (z)$。因而

#numberedeq("13")[$ "Tr" X^2 - "Tr" cal(E) (X)^2 lt.eq (epsilon.alt_X + 2 eta) \/ k_X . $]

取算子和表示 $cal(E) (X) = sum_a K_a X K_a^dagger$，$sum_a K_a^dagger K_a = I$ \[11\]。令 $C_(a b) = K_a^dagger K_b$。展开交换子，循环置换迹内因子，得到

#numberedeq("14")[$ 1 / 2 sum_(a \, b) norm([X \, C_(a b)])_2^2 = "Tr" [cal(E) (X^2) cal(E) (I)] - "Tr" cal(E) (X)^2 lt.eq B_X . $]

最后一步用了 $cal(E) (X^2) gt.eq 0$，其迹至多为 1，故由 $W$ 引起的修正至多为 $eta$。

== 8.2　两个交换子控制离标量矩阵的距离
将任意矩阵 $C = L + N$ 分成对角和非对角部分。记 $lambda = "Tr" C \/ d$。逐项有 $norm(N)_2 lt.eq norm([D \, C])_2 \/ g$，且

$ norm([P_(+) \, L])_2^2 = 2 / d norm(L - lambda I)_2^2 \, #h(2em) norm([P_(+) \, N])_2 lt.eq norm(N)_2 . $

第二式可在 $P_(+)$ 的本征基中直接读出。运用三角不等式及 $(s + t)^2 lt.eq 2 s^2 + 2 t^2$，得

#numberedeq("15")[$ norm(C - lambda I)_2^2 lt.eq frac(d + 1, g^2) norm([D \, C])_2^2 + d norm([P_(+) \, C])_2^2 . $]

#pagebreak()

= 9　误差指数与达到该阶的两能级例子
== 9.1　定理 3 的证明完结
令 $tau_(a b) = "Tr" C_(a b) \/ d$。这是迹为 1 的 Gram 矩阵。将式（15）左端对 $a \, b$ 求和，记作 $L_(\*)$。由 $sum_(a \, b) norm(C_(a b))_2^2 = "Tr" cal(E) (I)^2$，

$ d (1 - lambda_max (tau)) lt.eq d (1 - "Tr" tau^2) = L_(\*) - norm(W)_2^2 lt.eq L_(\*) . $

酉混合各 $K_a$ 以使首项对应 $tau$ 的最大本征值。取 $K_1 = U \| K_1 \|$ 的极分解，将部分等距延拓为幺正矩阵。令 $R = I - K_1^dagger K_1$。则 $0 lt.eq R lt.eq I$，$"Tr" R lt.eq L_(\*)$，且 $norm(K_1 - U)_oo lt.eq norm(R)_oo$。此处下标 $oo$ 表示算符范数。

对任意辅助系统与迹范数为 1 的输入，首项与幺正共轭之差的迹范数至多为 $2 norm(K_1 - U)_oo$。其余项合计至多 $sum_(a > 1) norm(K_a)_oo^2 lt.eq "Tr" R$。所以钻石距离不超过 $3 L_(\*)$。代入式（14）、（15）即得式（12）。证毕。

== 9.2　平方根与四次根都不能普遍改进
取 $d = 2$，$D = "diag" (3 \/ 4 \, 1 \/ 4)$。沿用第 6 节的 $P \, Q$。对 $0 < t < 1$，定义

$ b = frac(t, 2 (1 + sqrt(1 - t^2))) \, quad T_b = "diag" (1 - b \, b) . $

$ cal(E)_t (X) = (1 - t) X + t ["Tr" (P X) P + "Tr" (Q X) T_b] . $

此通道固定 $P$。$cal(E)_t (D)$ 的对角差为 $(1 - 2 t b) \/ 2$，非对角元为 $t \/ 4$。由 $(1 - 2 t b)^2 + t^2 = 1$，其谱与 $D$ 相同。$cal(E)_t (u)$ 的谱为 $1 \/ 2 plus.minus z_t$，其中

$ z_t = t / 4 sqrt(1 + (1 - 2 b)^2) \, #h(2em) inf_U norm(cal(E)_t - cal(U))_diamond.stroked.small gt.eq 2 z_t gt.eq t \/ 2 . $

式（9）给出唯一非零误差 $epsilon.alt_u$。在 $0 lt.eq c < 4 \/ 3$ 时它与 $t^2$ 同阶，在 $c = 4 \/ 3$ 时与 $t^4$ 同阶。式（12）分别达到平方根和四次根阶，无法在这两个范围内统一提高指数。对 $d > 2$ 的临界情形，$a_c > 0$ 仍给出平方根上界，本文不主张其在每个固定维数中最优。

#graphic("figures/errors.svg")[图 3　通道距离下界与两条最大混合态误差曲线。双对数坐标下，三条曲线左端的斜率分别趋于 1、2 和 4。]

#pagebreak()

= 10　守恒的对象与能量的标定
== 10.1　守恒量能恢复哪些观测
对 $c = 0$，两个态 $rho \, tau$ 及其等概率混合 $m$ 的总信息给出

#numberedeq("16")[$ "Tr" (rho tau) = 2 F_0 (m) - 1 / 2 F_0 (rho) - 1 / 2 F_0 (tau) . $]

若通道保持统计混合并通过定理 2，式（16）随两态共同演化而守恒。若另有始终固定的参考态 $tau$，并有可独立标定的读数 $A = a I + b tau$，则 $"Tr" [rho (t) A]$ 守恒。该推论同样适用于固定参考态的实线性组合。物理问题在于什么实验选出了相应参考态、常数和单位。

在 $d$ 维中，选正交基，参考投影取各基向量及每对基向量的等幅实叠加与相对相位为 $pi \/ 2$ 的叠加。式（16）可以恢复所有矩阵元。这里的参考投影须同系统一起输运，或由独立程序保持固定。若参考也旋转，保持相对重叠不保证保持外部固定仪器的读数。

== 10.2　为什么仅有总信息不足以选定能量
取测得激发能差为 $E_1 - E_0 eq.not 0$ 的两能级装置。两个能量本征态对每个 $c$ 均有 $F_c = 1 \/ (1 + c)$。若群平均为能量基的去相干，甚至各自的 $S_c$ 和 $O_c$ 都相同。总信息无法分辨这两个读数。

无限维时，取同一固定频率模式中的纯态 $psi_N$，在粒子数 $2^j$ 处的概率为 $2^(- j) \/ (1 - 2^(- N))$，其中 $1 lt.eq j lt.eq N$。所有这些态都具有相同的 $F_c$，而以同一个吸收器测得的平均激发数为

$ chevron.l n chevron.r_N = frac(N, 1 - 2^(- N)) arrow.r oo . $

无限叠加仍可归一，平均激发数却无穷。这里只比较测得的能量差，不把装置的基态当作宇宙的绝对零点。

== 10.3　一般可逆演化的限制
若经典演化 $T_t$ 同时把记录 $X$ 与采样测度 $mu$ 推送为 $X circle.stroked.tiny T_t^(- 1)$ 和 $(T_t)_(\*) mu$，换元即可保持平方范数。它保存的是被输运的记录。要让实时重测的曲率也给出相同读数，还须证明各时刻的几何满足相应条件。

#pagebreak()

= 11　空间曲率提供的两种结构读数
设 $(Sigma \, h)$ 为三维空间切片。将截面曲率按二平面的法向排列成算子 $K$。在将一个指标升起后，有

#numberedeq("17")[$ K = 1 / 2 R_h I - "Ric"_h \, quad A = 1 / 3 "tr" K = 1 / 6 R_h \, quad B = sqrt(1 / 3 "tr" (K - A I)^2) . $]

局部标架作均匀旋转时，平均算子是 $A I$。以 $"tr" (C^dagger C) \/ 3$ 为平方范数，标量部分和无迹部分的范数分别为 $\| A \|$ 与 $B$。二者可由空间测地线的偏离或小三角形的角盈测定。

== 11.1　响应、积分与量纲
令 $s > 0$ 具有长度量纲，$a_S = \| A \| \, med a_O = B$。定义

#numberedeq("18")[$ i_j (s \, x) = Phi (s^2 a_j (x)) \, #h(2em) D_j (s) = s^(- 3) integral_Sigma i_j (s \, x) thin d V_h \, #h(2em) j = S \, O . $]

该设计先分解曲率，再分别使两个强度饱和。令 $g_s (v) = s^2 v \/ sqrt(1 + s^4 v^2)$。若把原始信号改成 $g_s (A) I + g_s (B) (K - A I) \/ B$，在 $B = 0$ 时取第二项为零，式（18）就是对该信号使用式（1）。这里没有把曲率迹当作量子态概率。两个实现共用平方范数和响应函数，量纲与被测对象各自独立。

由式（3），同一点每个通道的一个尺度读数决定其他所有尺度。式（4）的换元和托内利定理给出

#numberedeq("19")[$ J_j = integral_0^oo D_j (s) thin frac(d s, s) = kappa integral_Sigma a_j^(3 \/ 2) thin d V_h \, #h(2em) integral_0^oo D_j (s) thin d s = pi / 4 integral_Sigma a_j thin d V_h . $]

第一种积分无量纲，第二种具有长度量纲。非负积分容许正无穷。凡需使用有限实数守恒的地方，均另行检查有限性。

== 11.2　几何守恒
若随体标记下空间度规逐时固定，$A \, B$ 和固有体积元也固定。每个有限尺度积分及有限的 $J_S + J_O$ 因而逐时守恒。对无穷积分只能说两时刻的扩充实数相同。可用 $H (v) = v \/ (1 + v)$、$H (oo) = 1$ 给出有界总读数。饱和值不携带尾部大小的信息。

#pagebreak()

= 12　场方程、局部陀螺与独立标定
考虑零移位、球对称且空间固定的子类。写 $xi$ 为径向固有距离，$r$ 为面积半径，$q = d r \/ d xi$。先允许任意正的钟速 $N (t \, xi)$，取宇宙学常数为零。

$ d ell_4^2 = - N (t \, xi)^2 d t^2 + d xi^2 + r (xi)^2 d Omega^2 . $

外挠曲率为零。切向和径向主截面曲率为 $k_T = (1 - q^2) \/ r^2$、$k_R = - (d q \/ d xi) \/ r$。爱因斯坦方程的法向分量及曲率定义给出

#numberedeq("20")[$ 8 pi G epsilon.alt = k_T + 2 k_R = 3 A \, #h(2em) m = frac(r^3 k_T, 2 G) \, #h(2em) frac(d m, d xi) = 4 pi r^2 q epsilon.alt . $]

$m$ 是该子类中的米斯纳--夏普质量 \[12, 13\]。在有规则中心且 $q > 0$ 的支上，以下撇号表示 $d \/ d r$。有 $m' = 4 pi r^2 epsilon.alt$，由式（17）可得

#numberedeq("21")[$ A = frac(2 G m', 3 r^2) \, #h(2em) B = sqrt(2) thin G lr(|m / r^3 - frac(m', 3 r^2)|) \, #h(2em) r k_T' = 3 (A - k_T) . $]

== 12.1　爱因斯坦星团
选取中性粒子沿圆轨道运动、各轨道面与两个方向均匀分布的模型 \[15, 16\]。径向压力和宏观径向能流为零。设 $r in \[ 0 \, oo \)$，$m (0) = 0$，$m' gt.eq 0$，$0 lt.eq u_r = G m \/ r < 1 \/ 6$，中心光滑。径向场方程与圆测地线方程给出

#numberedeq("22")[$ partial_r log N = frac(u_r, r (1 - 2 u_r)) \, quad q^2 = 1 - 2 u_r \, quad v^2 = frac(u_r, 1 - 2 u_r) \, quad p_T = 1 / 2 epsilon.alt v^2 . $]

右端只依赖半径，故以中心钟令 $N (t \, 0) = 1$ 后，此子类的 $N$ 与时间无关。这一性质由场方程得出。速度平方小于 $1 \/ 4$，主导能量条件成立。非负密度是这里检验的物质条件，不是式（1）的推论。

固有体积元在角向积分后为 $d V_h = 4 pi r^2 d r \/ q$。于是 $m (r) = integral_(B_r) q epsilon.alt thin d V_h$。与单纯累加物质固有能量相比，质量差额为 $integral_(B_r) (1 - q) epsilon.alt thin d V_h$。几何权重保留了引力结合效应。

#pagebreak()

= 13　怎样在有限位置固定质量刻度
取局部正交标架中的法向 $n$、径向 $e_1$ 与圆周切向 $e_3$。令 $Gamma = (1 - v^2)^(- 1 \/ 2)$，$U = Gamma (n + v e_3)$，$Z = Gamma (v n + e_3)$，$a_1 = partial_xi log N$。由联络在赤道上直接算得

$ nabla_U U = Gamma^2 (a_1 - v^2 q \/ r) e_1 \, #h(2em) frac(chevron.l Z \, nabla_U e_1 chevron.r, d phi \/ d tau) = Gamma (q - r a_1) . $

自由圆轨道使第一式为零。陀螺自旋平行移动，所以相对随行径向架连续跟踪的转速比大小为 $omega = q sqrt(1 - v^2)$。相关的几何与实验背景见 \[17, 18\]。结合式（22），

#numberedeq("23")[$ omega^2 = 1 - 3 G m \/ r \, #h(2em) M_(upright(s p i n)) (r) = frac(r, 3 G) (1 - omega^2) = m (r) . $]

在 $m = 0$ 的区域，由第 19 节的潮汐读数将式（23）连续延拓为零。以上只用有质量的试验体、由球面积标定的半径和局部速度。固定物理解和物理边界条件后，给作用量加端点差不会改变这些仪器的读数。

== 13.1　为什么是这个单位和零点
对物质分布有界的标准体，外部真空中的 $m$ 为常数 $M > 0$。现引入两条独立的实验对应要求。

+ 在 $r > 6 G M$ 的外侧真空轨道上，可由同一函数 $F (r \, omega)$ 标定标准体的质量。读数与所用的轨道无关。
+ 当独立制备的标准体的最大紧致度与最大速度平方同时趋零时，读数与全部局部惯性能量之和的比值趋于 1。用普通弱场实验标定 $G$。

同参数 $M$ 的所有标准体在公共真空区产生相同的外部数据，所以第一条只留下一个未知函数 $g (M)$。任取 $L > 6 G M$，以光滑非减剖面使质量在 $[L \, 2 L]$ 从零升至 $M$。这是式（22）允许的空心星团。由式（20），

$ M lt.eq integral epsilon.alt thin d V_h = integral_0^M frac(d m, q) lt.eq M / sqrt(1 - 2 G M \/ L) . $

令 $L$ 增大并保持此族的参数 $M > 0$ 固定，第二条推出 $g (M) = M$。连续的平直极限给出零点。这里比较的是独立解，没有预设一个膨胀过程保持质量。该论证固定了有限标准体的刻度，尚未断言任意宇宙都存在唯一的整体延拓。

#pagebreak()

= 14　两种信息给出的同一个引力质量
在第 12 节的星团类上，令 $M = lim_(r arrow.r oo) m (r) in [0 \, oo]$。由于 $m' gt.eq 0$，扩充实数极限存在。定义

$ D_S^q (s) = s^(- 3) integral_Sigma q thin i_S (s \, x) thin d V_h . $

#statement[#strong[定理 4（由称序总量恢复质量）]　无需预设渐近平直性或空间收敛性。对第 12 节的整个星团类，有]

#numberedeq("24")[$ M = lim_(r arrow.r oo) M_(upright(s p i n)) (r) = frac(3, 2 pi^2 G) integral_0^oo D_S^q (s) thin d s = frac(3, 2 sqrt(2) thin pi^2 G) lim_(s arrow.r oo) s D_O (s) . $]

最后一个极限中，$D_O$ 还可以直接换成称序总量 $D_S + D_O$。非空时 $M$ 严格为正，允许无界。存在外部真空的标准体由第 13 节独立标定。物质延伸至无穷的情形，式（24）检验的是沿球内质量读数取极限的延拓。

== 14.1　各尺度的对称信息
由式（19）、（20）与 $A gt.eq 0$，不需交换有符号积分即得

$ integral_0^oo D_S^q (s) thin d s = pi / 4 integral_Sigma q A thin d V_h = frac(2 pi^2 G, 3) integral_0^oo m' (r) thin d r . $

不加 $q$ 时所得为相同系数乘物质固有能量。两者的差额正是第 12 节的结合效应。

== 14.2　质量有限时的有序信息
设 $0 < M < oo$。以 $B_0 = sqrt(2) G m \/ r^3$ 替换式（21）中的 $B$。因 $\| Phi' \| lt.eq 1$ 且 $q gt.eq q_(\*) = sqrt(2 \/ 3)$，在 $r gt.eq R$ 的区域，这给 $s D_O (s)$ 引入的绝对误差至多为 $4 pi sqrt(2) G [M - m (R)] \/ (3 q_(\*))$。固定内球上的误差至多为 $"Vol" (B_R) \/ s^2$。先增大 $s$，再增大 $R$，误差趋零。

令 $r = (sqrt(2) G M s^2)^(1 \/ 3) t$，则 $s^2 B_0 = (m \/ M) t^(- 3)$。对每个 $t > 0$，$m \/ M arrow.r 1$ 且 $q arrow.r 1$。去掉常系数后，积分核被 $q_(\*)^(- 1) min (t^2 \, t^(- 4))$ 支配。因此

$ lim_(s arrow.r oo) s D_O (s) = 4 pi sqrt(2) thin G M integral_0^oo frac(t^2, 1 + t^6) thin d t = frac(2 sqrt(2) thin pi^2 G, 3) M . $

这里不需要密度的点态衰减上界。当 $M = 0$，由非减性可知 $m$ 恒为零。

== 14.3　只测总量
当 $M < oo$，$q gt.eq q_(\*)$ 及式（20）给出 $integral_Sigma \| A \| thin d V_h < oo$。逐点有 $s^(- 2) Phi (s^2 \| A \|) arrow.r 0$，且被 $\| A \| \/ 2$ 支配。故 $s D_S (s) arrow.r 0$，大尺度总量的首项与有序部分相同。若 $M = oo$，下节证明 $s D_O (s) arrow.r oo$，加入非负项仍有同一极限。

#pagebreak()

= 15　无界质量与有限性的充要判据
== 15.1　最后一次越过阈值的半径
若 $m$ 无界，令

$ w (r) = frac(G s^2 m (r), r^3) \, #h(2em) y (r) = max (- r w ' (r) \, 0) . $

由 $G m \/ r < 1 \/ 6$，固定 $s$ 时 $w$ 在无穷远趋于零。固定有质量的球，$w$ 随 $s$ 无界增加。由连续性，对足够大的 $s$ 有最后一个 $w (R_s) = 1$ 的位置，且 $R_s arrow.r oo$。在其外侧，$w lt.eq 1$，$r w' = G s^2 m' \/ r^2 - 3 w$，故 $0 lt.eq y lt.eq 3$。由式（21），

$ s^2 B = sqrt(2) / 3 \| r w' \| \, #h(2em) Phi (s^2 B) gt.eq frac(2 y^2, 9 + 2 y^2) gt.eq 2 / 27 y^2 . $

总下降量至少为 1，所以 $integral_(R_s)^oo y thin d r \/ r gt.eq 1$。用柯西不等式，

$ 1 lt.eq (integral_(R_s)^oo y^2 r^2 thin d r) (integral_(R_s)^oo r^(- 4) thin d r) = frac(1, 3 R_s^3) integral_(R_s)^oo y^2 r^2 thin d r . $

因 $q lt.eq 1$，得到 $s D_O (s) gt.eq 8 pi R_s^3 \/ (9 s^2) = 8 pi G m (R_s) \/ 9 arrow.r oo$。至此式（24）在有限和无界两种情形下均成立。证毕。

== 15.2　能量守恒的推论
由 $q_(\*) lt.eq q lt.eq 1$ 可知

#numberedeq("25")[$ M < oo quad arrow.l.r.double quad integral_0^oo D_S (s) thin d s < oo quad arrow.l.r.double quad D_O (s) = O (s^(- 1)) quad (s arrow.r oo) . $]

若满足其中一项，式（24）定义的有限质量严格守恒。只需每个尺度的 $D_S + D_O$ 守恒，取第 14.3 节的极限即得。这里没有交换无穷极限和时间导数。正性来自物质剖面与独立标定，有限性由式（25）检验。

另记 $V (b) = "Vol" { x : B (x) > b }$。置 $z = s^(- 2)$，按强度阈值分层积分，有

$ z / 2 V (z) lt.eq s D_O (s) = integral_0^oo frac(2 z t thin V (z t), (1 + t^2)^2) thin d t . $

若 $J_O < oo$，大阈值一端由 $b^(3 \/ 2) V (b) lt.eq J_O \/ kappa$ 控制。于是对小阈值，若 $b V (b)$ 有界，则它在整个正轴上有界，将 $V (z t) lt.eq C \/ (z t)$ 代回即可。反向直接用左端。因此在此条件下，式（25）的有限性又等价于 $limsup_(b arrow.b 0) b V (b) < oo$。

#pagebreak()

= 16　全尺度守恒可以推出多强的衰减
设 $J = J_S + J_O < oo$，定义

$ T (R) = kappa integral_(r gt.eq R) (\| A \|^(3 \/ 2) + B^(3 \/ 2)) thin d V_h . $

有限性在本节是一个待检查的信息读数，下节给出满足它的显式解。由非负积分的尾部性质，$T (R) arrow.r 0$。对所有 $a gt.eq 0$、$s > 0$，有 $s^(- 3) Phi (s^2 a) lt.eq a^(3 \/ 2)$，故

#numberedeq("26")[$ sup_(s > 0) s^(- 3) integral_(r gt.eq R) (i_S + i_O) thin d V_h lt.eq T (R) \/ kappa arrow.r 0 . $]

== 16.1　从信息尾部估计紧致度
由式（21），$\| k_T \| lt.eq \| A \| + sqrt(2) thin B$。以共轭指数 $3 \/ 2$ 与 $3$ 应用赫尔德不等式得到

$ lr(|A|)^(3 \/ 2) + B^(3 \/ 2) gt.eq lr(|k_T|)^(3 \/ 2) / sqrt(1 + 2 sqrt(2)) . $

利用 $k_T = 2 G m \/ r^3$、外部 $m (r) gt.eq m (R)$ 以及 $q lt.eq 1$，沿径向积分可得

#numberedeq("27")[$ T (R) gt.eq frac(8 pi^2, 3 sqrt(1 + 2 sqrt(2))) (frac(G m (R), R))^(3 \/ 2) . $]

因此 $m (R) = o (R)$。引力紧致度、轨道速度和每圈进动均趋于零。此结论不能把 $o (R)$ 提升为 $O (1)$。时间守恒确保已知的有限信息保持有限，但没有替代对初始读数的检查。

== 16.2　换用另一种响应函数
若把 $Phi$ 换成非负函数 $L$，并有 $L (v) lt.eq C min (v^p \, 1)$，其中 $p > 3 \/ 2$，对 $0 < nu < 2 p$ 仍有

$ integral_0^oo s^(3 - nu) D_(j \, L) (s) thin frac(d s, s) = 1 / 2 (integral_0^oo L (v) v^(- 1 - nu \/ 2) thin d v) integral_Sigma a_j^(nu \/ 2) thin d V_h . $

这里 $D_(j \, L)$ 表示式（18）使用 $L$ 后的结果。换元 $v = s^2 a_j$ 即证。对数尺度积分固定 $nu = 3$，普通尺度积分固定 $nu = 2$。二者在无限体积上对应不同的可积性要求。

#pagebreak()

= 17　正密度非紧反例与逐点衰减
#statement[#strong[命题 5（有限信息与无界质量共存）]　存在空间完备、中心规则、满足主导能量条件的星团，两个全尺度积分各自有限且严格守恒，式（24）中的极限却为正无穷。]

取 $a > 0$，$x = r \/ a \, med Z = x^2 \/ (1 + x^2) \, med L = 1 + log (1 + x^2)$，$lambda = 1 \/ 16$。令

#numberedeq("28")[$ m (r) = frac(lambda a, G) thin frac(x Z, L) \, #h(2em) u_r = lambda Z \/ L \, #h(2em) frac(r m', m) = 3 - 2 Z (1 + 1 \/ L) . $]

因 $L gt.eq 1 + Z$ 且 $0 < Z < 1$，$2 Z (1 + 1 \/ L) lt.eq 2 Z (1 + 1 \/ (1 + Z)) < 3$。故 $m' > 0$ 且 $u_r < 1 \/ 6$。中心的无量纲质量为 $x^3$ 乘 $x^2$ 的光滑函数。按式（22）从中心积分即得正的钟速函数。因为 $q$ 有正下界且 $q lt.eq 1$，空间径向完备。压力和能流满足第 12 节的条件。

远端 $r m' \/ m arrow.r 1$，式（21）表明 $A \, B$ 均与 $1 \/ (r^2 L)$ 同阶。式（19）的两个全尺度积分的尾部都由常数乘下式控制

$ integral_X^oo frac(d x, x (log x)^(3 \/ 2)) = 2 / sqrt(log X) \, #h(2em) X > 1 . $

但 $m (r) tilde.op r \/ [32 G log (r \/ a)] arrow.r oo$。此外 $d log N \/ d x = (lambda \/ 2) thin d log L \/ d x + 2 u_r^2 \/ [x (1 - 2 u_r)]$，后一项可积。因此 $N tilde.op C L^(lambda \/ 2)$，常数缩放不能在无穷远归一化钟速。证毕。

== 17.1　有限质量也不保证局部强度逐点趋零
以同样单位写 $m = (lambda a \/ G) f (x)$。从一个在 $x gt.eq 8$ 恒为 1 的光滑非减规则剖面出发，其紧致度小于 $1 \/ 6$。选 $R_1 > 100$、$R_(j + 1) gt.eq 16 R_j$。加上 $sum_(j gt.eq 1) d_j P ((x - R_j) \/ h_j)$，其中 $d_j = 2^(- j)$、$h_j = d_j \/ R_j^2$，$P$ 是从 0 光滑升至 1 的阶跃，过渡区为 $(0 \, 1)$，$P' (1 \/ 2) = 2$。

质量极限有限。每层中点 $f' = 2 R_j^2$，故 $a^2 A arrow.r 4 lambda \/ 3$、$a^2 B arrow.r 2 sqrt(2) lambda \/ 3$。两层间则 $A = 0$、$B = O (x^(- 3))$。层内强度有界且体积为 $O (a^3 d_j)$，故两项 $J$ 仍有限。式（26）控制积分尾部，不能替代逐点衰减。

#graphic("figures/tail.svg")[图 4　式（28）的质量和紧致度。横轴 h 为半径与尺度 a 之比的常用对数。质量增长的同时，紧致度趋于零。]

#pagebreak()

= 18　没有时间平移对称性的闭合宇宙
取 $0 lt.eq chi lt.eq pi$，$0 < delta lt.eq 1 \/ 4$。两极为规则点。考虑

#numberedeq("29")[$ d ell_4^2 = - N^2 d t^2 + a^2 (d chi^2 + sin^2 chi thin d Omega^2) \, #h(2em) N = 1 + delta tanh (t \/ a) cos chi . $]

所有方向的空间度规固定。$r = a sin chi \, med q = cos chi \, med A = a^(- 2) \, med B = 0$。因此

$ D_S (s) = 2 pi^2 a^3 s^(- 3) Phi (s^2 \/ a^2) \, quad J_S = pi^3 \/ sqrt(2) \, quad D_O (s) = J_O = 0 . $

置 $C_0 = 1 \/ (8 pi G a^2)$。空间球面上 $nabla_i nabla_j N = - (N - 1) h_(i j) \/ a^2$。代回场方程得到 $epsilon.alt = 3 C_0$，三个主压力均为 $p = C_0 (- 3 + 2 \/ N)$，能流为零。因 $3 \/ 4 lt.eq N lt.eq 5 \/ 4$，有 $\| p \| < epsilon.alt$。四维标量曲率为

$ R_4 = frac(12 - 6 \/ N, a^2) \, #h(2em) (partial_t R_4)_(t = 0) = frac(6 delta cos chi, a^3) . $

在 $t = 0$，空间梯度处处为零。只要 $cos chi eq.not 0$，每个类时向量作用在 $R_4$ 上均给出非零导数，而 Killing 矢量必须保持标量曲率。因此不存在处处类时的 Killing 矢量。

== 18.1　一个内部物质实现
令 $Y$ 取值于单位三维球面，$X = g^(mu nu) partial_mu Y dot.op partial_nu Y$。选约束物质拉氏量

$ cal(L) = - 3 C_0 + 1 / 2 Lambda (3 - a^2 X) . $

将空间点映到单位球面的同名点并取 $Lambda = 2 C_0 \/ N$。此时 $X = 3 \/ a^2$，且 $N Lambda$ 是常数。场方程化为恒等映射的调和方程。嵌入四维欧氏空间后 $Delta_h Y = - 3 Y \/ a^2$，故切向投影为零。度规变分给出的 $T_(mu nu) = a^2 Lambda partial_mu Y dot.op partial_nu Y - 3 C_0 g_(mu nu)$ 正好产生上述应力。

该约束模型用来检验逻辑相容性，不主张其为实际宇宙物质或已证明扰动稳定。令 $delta = 0$ 时可改用普通的 $cal(L) = - a^2 C_0 X$，下一节的整体计量差异仍然存在。

#pagebreak()

= 19　局部仪器不能唯一决定闭合空间的总计规则
没有外部自由圆轨道时，可用自由落体质点对测截面曲率。在一点选正交切向 $e_2 \, e_3$，取 $U_plus.minus = Gamma (n plus.minus v e_2)$。记 $T (U) = R (e_3 \, U \, e_3 \, U)$，按相对加速度为负曲率乘初始间距的约定。由双线性和零外挠曲率，

#numberedeq("30")[$ k_T = 1 / v^2 (frac(T (U_(+)) + T (U_(-)), 2 Gamma^2) - T (n)) . $]

这样得到的 $r^3 k_T \/ (2 G)$ 与式（23）在共同适用处一致。在式（29）的闭合宇宙中，

$ m (chi) = frac(a, 2 G) sin^3 chi . $

它在两个规则中心均为零，在赤道达到最大。对于第 12 节的全部非负密度星团，沿径向取 $sup m$ 和取总变差 $integral \| d m \|$ 均给出式（24）的 $M$。而对整个三维球面，

#numberedeq("31")[$ sup m = frac(a, 2 G) \, #h(2em) integral \| d m \| = a / G \, #h(2em) lim_(s arrow.r oo) s D_O (s) = 0 . $]

两种几何计数的任意凸组合在标准体上保持原值，在此宇宙上却给出一段严格正且有限的常数。作比较，纯物质固有能量为 $3 pi a \/ (4 G)$。这些都是可以操作定义的量。要把其中某一个认定为宇宙的唯一物理总能量，还需说明哪项额外实验或动力学规律排除其余方案。

== 19.1　改用完整信息曲线是否足够
设 $V_(\*) = lim_(s arrow.r oo) s^3 (D_S + D_O)$。由单调收敛，$V_(\*)$ 等于两个通道各自非零集的体积之和。任一非空且物质分布有界的标准体，因真空外侧仍有 $B > 0$，故 $V_(\*) = oo$。式（29）却有 $V_(\*) = 2 pi^2 a^3$。

在式（24）的有序通道表达式上，仅当 $V_(\*) < oo$ 时加上 $alpha V_(\*)^(1 \/ 3) \/ G$。任取 $alpha > 0$ 都保持全部标准体刻度，并给球面一个严格正值。这个构造明确展示仅从完整曲线出发的延拓自由度。没有物理依据把任意的 $alpha$ 当作自然常数。

#graphic("figures/closed.svg")[图 5　从北极到南极，逐球质量、迄今的最大值与累计总变差在赤道后分离。为便于比较，纵轴统一乘以 G/a。]

#pagebreak()

= 20　守恒对能量符号和空间收敛的限制
== 20.1　不规定物质符号时
取平直真空即有 $A = B = m = 0$，第 13 节的连续标定给出零值。非空的例子可在更广的应力模型中取 $m = - mu f (r)$，$mu > 0$，$f$ 光滑非减，在中心附近为零，在某个有限半径外为 1。取 $q^2 = 1 - 2 G m \/ r$，按式（22）第一式确定 $N$。场方程给出

$ epsilon.alt = frac(m', 4 pi r^2) \, #h(2em) p_r = 0 \, #h(2em) p_T = frac(epsilon.alt thin G m, 2 (r - 2 G m)) . $

这是无径向能流的光滑各向异性应力解。两种 $J$ 都有限且恒定，式（30）的外部潮汐标定却给出 $- mu$。它违反弱能量条件，不能由圆轨道上的普通粒子实现。排除此例需要对物质作出限制。

== 20.2　平移不变的非紧系统
取时空度规 $- d t^2 + d z^2 + a^2 d Omega^2$，$z in bb(R)$。三个主截面曲率为 $a^(- 2) \, 0 \, 0$，故 $A = 1 \/ (3 a^2)$、$B = sqrt(2) \/ (3 a^2)$。爱因斯坦方程给 $epsilon.alt = C_0 \, med p_z = - C_0 \, med p_tack.t = 0$，其中 $C_0 = 1 \/ (8 pi G a^2)$。以角向恒等映射到单位二球面并取 $cal(L) = - a^2 C_0 X \/ 2$ 可实现此应力。系统空间完备，满足主导能量条件。

任何由解内在构造并保持平移对称的局部标量都沿 $z$ 为常数。更一般地，设整个空间上的非负测度平移不变。将空间分成 $\[ n \, n + 1 \) times S^2$，$n in bb(Z)$。每块等值，可数可加性使总测度只能为零或无穷。故这种计量无法对所有静态系统给出非零有限总值。一般的非局部引力能量无需具有这种可加性。

== 20.3　逐步扩大有限观测区域的程序
#statement[#strong[命题 6]　若确定性程序每步只依赖某一有界区域的物理数据，且在第 13 节的全部标准体上收敛到正确质量，则存在一个光滑星团，使该程序有无界的输出子序列。]

#strong[证明]　写 $m = (lambda a \/ G) f$，$lambda = 1 \/ 16$。令 $P (t) = 0$ 于 $t lt.eq 0$，$P (t) = 1$ 于 $t gt.eq 1$，中间取 $[1 + exp (1 \/ t - 1 \/ (1 - t))]^(- 1)$。取 $R_j = 16^j$，任选 $e_j in { 0 \, 1 }$，令

$ f (x) = P (x - 7) + sum_(j gt.eq 1) e_j P (frac(log (x \/ R_j), log 8)) . $

中心邻域取 $f = 0$。各层不重叠，$f = O (1 + log x)$，$x f'$ 有界，$G m \/ r < 1 \/ 6$。由式（21）两种强度远端至多为常数乘 $(1 + log x) \/ x^3$，故两项 $J$ 都有限。钟从中心归一，外层变化不改变任何内区数据。

逐步选定序列。在第 $k$ 轮先添加足够多的 1，余项暂取零，使标准体质量大于 $2 k lambda a \/ G$。按收敛性，可选一个更晚步骤使输出大于 $k lambda a \/ G$。把已定前缀延长至覆盖这一步全部观测区域，并保留所有已加的 1。今后只改变更远的层。最终解保留每个被选步骤的读数，故上极限无穷。证毕。

#pagebreak()

= 21　结论与可检验的边界
== 21.1　什么是称序守恒的实质
称序守恒有两个逻辑层次。式（1）的第一项是任意正交投影满足的恒等式。动力学结论需要独立证明信号的范数随物理过程保持不变。作为逆向检验，定理 2 给出一个特定的响应族和一个精确参数区间，使三个输入的总量相等足以判定同维完全正保迹映射为幺正共轭。式（12）进一步给出有限精度下的保证。这些结论不要求预先指定时间平移群。

单纯保持空间固定与保持四维时空的全部度规分量不同。前者使式（18）中的信息逐尺度固定，允许利用式（24）证明有限质量的严格守恒。后者在式（29）中并不成立。

== 21.2　守恒、有限、正性与唯一性须分别检验
对第 12 节的星团，能量单位来自弱场惯性标准，符号取决于实际物质和轨道条件。式（25）给出有限性的必要且充分条件。式（28）说明，即使两个全尺度信息积分均为有限正常数，质量也可无界。式（31）显示，满足同一套标准体实验的不同宇宙计数可以彼此不等。

因而，仅从结构信息的时间守恒，无法推出任意静态孤立系统必有唯一、有限且严格为正的包含引力的总能量。这为引入额外的、可检验的物理原理留出了空间。任何这样的原理都需要说明它在正密度非紧反例上测量什么，并给出区分无边界宇宙不同延拓的方法。

== 21.3　可复核性与限制
全部定理的解析证明已在正文给出。复核分为 Lean 形式推理 \[19\]、符号恒等式和具体例子 \[20\] 三层。第 5 节使用谱主序和等距扩张，另有一条矩阵证明。若 $cal(E)$ 保单位，令 $Z_a = cal(E) (X) K_a - K_a X$，则

#numberedeq("32")[$ sum_a Z_a Z_a^dagger = cal(E) (X X^dagger) - cal(E) (X) cal(E) (X)^dagger . $]

一旦纯度相等，右端迹为零，故每个 $Z_a = 0$。对 $D \, P_(+)$ 应用及取伴随，知所有 $K_a^dagger K_b$ 与二者对易。它们只能是标量矩阵。任取非零 $K_a$，归一化后得到幺正矩阵，每个 $K_b$ 也都是它的标量倍数。保迹性再给出对所有 $X$ 的幺正共轭。这给出了独立于数值谱分解的复核路径。

Lean 对有限复矩阵的任意有限 Kraus 表示检验了这条路线。输入和输出谱由同序的幺正对角化给出。从式（6）、（7）出发，经双随机矩阵的置换分解、重排不等式和罗尔定理证明谱相等，覆盖 $0 lt.eq c lt.eq 4 \/ 3$。程序还检查了式（28）所用的正号不等式与质量发散。式（12）的完整范数界、场方程的物理解释和式（24）的积分极限由正文解析证明承担。具体覆盖范围及复现命令见验证目录。

#pagebreak()

= 附录　从仪器读数到质量的复算
== A.1　有限星团
取 $x = r \/ a$，$lambda = 1 \/ 16$，$M = lambda a \/ G$，$m (r) = M x^3 \/ (1 + x^2)^(3 \/ 2)$。这个剖面从中心延伸至无穷，$m (r) arrow.r M$。代入式（21），得

$ a^2 A = frac(2 lambda, (1 + x^2)^(5 \/ 2)) \, #h(2em) a^2 B = frac(sqrt(2) lambda x^2, (1 + x^2)^(5 \/ 2)) . $

令 $C = 3 \/ (2 sqrt(2) pi^2 G)$。在有限尺度 $s$ 上分别用 $C s D_O (s)$ 和 $C s [D_S (s) + D_O (s)]$ 估计质量。下表以给定模型的 $M$ 为单位。计算直接积分式（18），未使用式（24）的极限值替代读数。

#figure(
  align(center)[#table(
    columns: (1fr,1.45fr,1.45fr),
    align: (right,right,right,),
    table.header([尺度比 s/a], [有序分量估计值 / M], [称序总量估计值 / M],),
    
    [100], [0.9889922350], [1.0459589281],
    [10 000], [1.0003102151], [1.0018326247],
    [100 000 000], [1.0000007518], [1.0000017112],
  )]
  , kind: table
  )

取 $x = tan theta$，独立积分式（20）给出

$ 1 / M integral epsilon.alt thin d V_h = integral_0^(pi \/ 2) frac(3 sin^2 theta cos theta, sqrt(1 - 2 lambda sin^2 theta cos theta)) thin d theta tilde.eq 1.0189862447 . $

在最大测试尺度，总量估计的相对偏差约为百万分之 1.71。去掉 $q$ 权重而累计物质固有能量，会得到高约 1.90% 的结果。有限尺度的估计可从上方或下方逼近极限。

== A.2　正密度反例的全尺度积分
对式（28），程序按式（19）计算得到 $J_S tilde.eq 0.1071254303$、$J_O tilde.eq 0.1726790658$。计算时将 $x > e$ 的尾部先换成 $t = log x$，然后分别令 $u = t^(- 1 \/ 2)$ 与 $u = t^(- 1 \/ 4)$。两次换元把无限区间映到单位区间，避免因截断缓慢下降的尾部而误判收敛速度。

计算采用 42 位十进制工作精度。有限星团在对数半径上使用两套分段高斯求积网格。核对各尺度两次结果的绝对差小于 $10^(- 18)$，反例中两种尾部换元结果的绝对差小于 $10^(- 24)$。这些阈值用于复算一致性检查，严格的收敛和发散结论见第 14 至 17 节。

== A.3　量子通道的误差常数
将第 9.2 节的 $z_t$ 代入式（9）。由于 $z_t^2 \/ t^2 arrow.r 1 \/ 8$，仅在临界参数处二次项的系数消失。用 $epsilon.alt_u (c \, t)$ 表示同一通道在参数 $c$ 下的读数差的绝对值，有

$ lim_(t arrow.b 0) frac(epsilon.alt_u (1 \, t), t^2) = 4 / 125 \, #h(2em) lim_(t arrow.b 0) frac(epsilon.alt_u (4 \/ 3 \, t), t^4) = 9 / 512 . $

程序对有理化后的表达式直接求极限，避免用两个接近的浮点数相减来判定误差的阶。

#pagebreak()

#set text(size:12.6pt)
#set par(justify:false,leading:8pt,spacing:20pt)
= 参考文献　量子信息与矩阵分析
\[1\] Č. Brukner and A. Zeilinger. Operationally invariant information in quantum measurements. #link("https://doi.org/10.1103/PhysRevLett.83.3354")[Physical Review Letters 83, 3354--3357 (1999)].

\[2\] S. D. Bartlett, T. Rudolph and R. W. Spekkens. Reference frames, superselection rules, and quantum information. #link("https://doi.org/10.1103/RevModPhys.79.555")[Reviews of Modern Physics 79, 555--609 (2007)].

\[3\] I. Marvian and R. W. Spekkens. Extending Noether's theorem by quantifying the asymmetry of quantum states. #link("https://doi.org/10.1038/ncomms4821")[Nature Communications 5, 3821 (2014)].

\[4\] D. M. Reich, G. Gualdi and C. P. Koch. Minimum number of input states required for quantum gate characterization. #link("https://doi.org/10.1103/PhysRevA.88.042309")[Physical Review A 88, 042309 (2013)].

\[5\] M. H. Goerz, D. M. Reich and C. P. Koch. Optimal control theory for a unitary operation under dissipative evolution. #link("https://doi.org/10.1088/1367-2630/16/5/055012")[New Journal of Physics 16, 055012 (2014)].

\[6\] K. Mayer and E. Knill. Quantum process fidelity bounds from sets of input states. #link("https://doi.org/10.1103/PhysRevA.98.052326")[Physical Review A 98, 052326 (2018)].

\[7\] J. Wallman, C. Granade, R. Harper and S. T. Flammia. Estimating the coherence of noise. #link("https://doi.org/10.1088/1367-2630/17/11/113020")[New Journal of Physics 17, 113020 (2015)].

\[8\] R. Bhatia. #link("https://doi.org/10.1007/978-1-4612-0653-8")[Matrix Analysis]. Graduate Texts in Mathematics 169. Springer, 1997. Chapter II.

\[9\] W. F. Stinespring. Positive functions on $C^(\*)$-algebras. #link("https://doi.org/10.1090/S0002-9939-1955-0069403-4")[Proceedings of the American Mathematical Society 6, 211--216 (1955)].

\[10\] J. Watrous. #link("https://doi.org/10.1017/9781316848142")[The Theory of Quantum Information]. Cambridge University Press, 2018. Chapters 2 and 3.

\[11\] M.-D. Choi. Completely positive linear maps on complex matrices. #link("https://doi.org/10.1016/0024-3795%2875%2990075-0")[Linear Algebra and its Applications 10, 285--290 (1975)].

#pagebreak()

#set text(size:12.6pt)
#set par(justify:false,leading:8pt,spacing:20pt)
= 参考文献　引力物理与计算方法
\[12\] C. W. Misner and D. H. Sharp. Relativistic equations for adiabatic, spherically symmetric gravitational collapse. #link("https://doi.org/10.1103/PhysRev.136.B571")[Physical Review 136, B571--B576 (1964)].

\[13\] S. A. Hayward. Gravitational energy in spherical symmetry. #link("https://doi.org/10.1103/PhysRevD.53.1938")[Physical Review D 53, 1938--1949 (1996)].

\[14\] L. B. Szabados. Quasi-local energy-momentum and angular momentum in general relativity. #link("https://doi.org/10.12942/lrr-2009-4")[Living Reviews in Relativity 12, 4 (2009)].

\[15\] A. Einstein. On a stationary system with spherical symmetry consisting of many gravitating masses. #link("https://doi.org/10.2307/1968902")[Annals of Mathematics 40, 922--936 (1939)].

\[16\] K. Lake. Galactic halos are Einstein clusters of WIMPs. #link("https://arxiv.org/abs/gr-qc/0607057")[arXiv:gr-qc/0607057 (2006)].

\[17\] T. Rothman, G. F. R. Ellis and J. Murugan. Holonomy in the Schwarzschild-Droste geometry. #link("https://doi.org/10.1088/0264-9381/18/7/306")[Classical and Quantum Gravity 18, 1217--1233 (2001)].

\[18\] C. W. F. Everitt et al. Gravity Probe B: Final results of a space experiment to test general relativity. #link("https://doi.org/10.1103/PhysRevLett.106.221101")[Physical Review Letters 106, 221101 (2011)].

== 程序与数学库
\[19\] L. de Moura and S. Ullrich. The Lean 4 theorem prover and programming language. #link("https://doi.org/10.1007/978-3-030-79876-5_37")[Automated Deduction -- CADE 28, 625--635 (2021)]. 复核版本为 #link("https://github.com/leanprover/lean4/releases/tag/v4.24.0")[Lean 4.24.0] 和 #link("https://github.com/leanprover-community/mathlib4/tree/v4.24.0")[Mathlib 4.24.0]。

\[20\] A. Meurer et al. SymPy: Symbolic computing in Python. #link("https://doi.org/10.7717/peerj-cs.103")[PeerJ Computer Science 3, e103 (2017)]. 符号计算使用 #link("https://pypi.org/project/sympy/1.14.0/")[SymPy 1.14.0]，数值积分使用 #link("https://pypi.org/project/mpmath/1.3.0/")[mpmath 1.3.0]。
