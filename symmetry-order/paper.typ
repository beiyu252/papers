// Standalone manuscript for Typst 0.15.2 with the five local SVG figures.
// Lean declaration links target proof revision 302c8014534a.
#let zh = true
#set document(title: "称序守恒定律的量子判据与引力质量的尺度极限", keywords: ("称序守恒","量子通道","群平均","引力能量","准局域质量","Lean"), date: none)
#let ink = rgb("#142732")
#let deep = rgb("#103448")
#let teal = rgb("#006662")
#let gray = rgb("#486170")
#let linecol = rgb("#b6cbd0")
#let pale = rgb("#f0f6f6")
#let sans = ("Segoe UI", "Microsoft YaHei", "Noto Sans SC")
#let bodyface = ("Libertinus Serif", "Noto Serif SC", "SimSun", "Microsoft YaHei")
#let section-name(n) = {
  if n <= 2 {if zh [研究问题] else [Overview]}
  else if n <= 12 {if zh [量子判据] else [Quantum channels]}
  else if n <= 18 {if zh [度规与局部标定] else [Geometry and calibration]}
  else if n <= 26 {if zh [引力能量与尺度极限] else [Energy and scale limits]}
  else if n <= 33 {if zh [反例与适用范围] else [Counterexamples]}
  else if n <= 35 {if zh [结论与形式化] else [Conclusions]}
  else if n <= 40 {if zh [附录与复验] else [Appendices]}
  else if n <= 52 {if zh [测量与系统尺寸] else [Measurement and size]}
  else {if zh [参考文献] else [References]}
}
#set page(paper:"a4",margin:(left:60pt,right:60pt,top:60pt,bottom:55pt),
  header-ascent:32%,footer-descent:25%,
  header:[
    #set text(font:sans,fill:gray,size:9pt)
    #text(fill:teal,weight:"bold")[#if zh [数学物理] else [MATHEMATICAL PHYSICS]]
    #h(8pt) #if zh [称序守恒定律] else [Symmetry–order conservation]
    #h(1fr) #context section-name(counter(page).get().first())
    #v(4pt)
    #line(length:100%,stroke:.55pt+linecol)
  ],footer:[
    #set par(justify:false,leading:2pt,spacing:4pt)
    #line(length:100%,stroke:.55pt+linecol)
    #v(2pt)
    #set text(font:sans,fill:gray,size:8.9pt)
    #if zh [预印本　·　第 2.1 版　·　2026 年 12 月 26 日] else [Preprint　·　Version 2.1　·　26 December 2026]
    #h(1fr) #context counter(page).display("1")　/　#context counter(page).final().first()
  ])
#set text(font:bodyface,lang:if zh {"zh"} else {"en"},fill:ink,size:12pt)
#set par(justify:true,leading:7pt,spacing:11pt)
#show heading.where(level:1):it=>block(above:0pt,below:19pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {18.2pt} else {17.3pt})[#it.body]]
#show heading.where(level:2):it=>block(above:18pt,below:12pt,sticky:true)[
  #set par(justify:false,leading:4pt)
  #text(font:sans,fill:teal,weight:"bold",size:if zh {13.3pt} else {13.5pt})[#it.body]]
#show strong:it=>text(font:if zh {sans} else {bodyface},weight:"bold",fill:deep,it.body)
#show link:set text(fill:teal)
#show raw:set text(font:("Consolas","DejaVu Sans Mono"),size:0.87em,fill:deep)
#show math.equation.where(block:true):set block(above:15pt,below:15pt,breakable:false)
#show math.equation.where(block:true):set text(size:13.1pt,fill:deep)
#set enum(indent:4pt,body-indent:7pt,spacing:6pt)
#set list(indent:4pt,body-indent:7pt,spacing:6pt)
#let head(t)=block(width:100%,below:10pt)[
  #set par(justify:false,leading:10pt)
  #text(font:if zh {sans} else {bodyface},fill:deep,size:if zh {21pt} else {23.9pt},weight:"bold",t)]
#let deck(t)=block(width:100%,above:14pt,below:15pt)[
  #set par(justify:false,leading:4.5pt)
  #text(font:sans,fill:teal,size:if zh {14.1pt} else {12.9pt},weight:"bold",t)]
#let version(t)=block(width:100%,above:11pt,below:24pt)[
  #text(font:sans,fill:gray,size:9.8pt,t)]
#let numberedeq(n,t)=block(width:100%,breakable:false,above:15pt,below:15pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:11.3pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let graphic(path,caption)=block(above:11pt,below:10pt,width:100%,breakable:false)[
  #image(path,width:100%)
  #v(3pt)
  #set text(size:10.2pt,fill:gray)
  #set par(leading:4.5pt,justify:false)
  #caption]
#let highlight(t)=block(width:100%,above:14pt,below:14pt,inset:(x:12pt,y:10pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[#t]
#let statement(t)=highlight[
  #set par(leading:if zh {8.5pt} else {6.7pt})
  #t]
#let identity(t)=highlight[
  #set align(center)
  #show math.equation.where(block:true):set text(size:15pt)
  #t]
#let commands(t)=block(width:100%,above:7pt,below:7pt,inset:(x:10pt,y:7pt),fill:pale)[
  #set par(justify:false,leading:3.4pt)
  #t]
#set table(inset:(x:7pt,y:4.4pt),stroke:none,
  fill:(_,y)=>if y==0 {teal} else if calc.odd(y){rgb("#ecf4f5")} else {white})
#show table.cell.where(y:0):set text(font:sans,size:10.3pt,weight:"bold",fill:white)
#show table.cell.where(x:0):set text(weight:"bold")
#let sheet(fs,ld,sp,main,refs:false,td:false) = {
  set text(size:fs)
  set par(justify:not refs,leading:ld,spacing:sp)
  show table: set text(size: if td {10.8pt} else {11.4pt})
  show table: set par(justify:false,leading:3.8pt)
  set table(inset: (x:6pt,y:if td {6.8pt} else {5pt}))
  show table.cell.where(x:2,y:0):set text(font:sans,weight:"bold")
  show table.cell.where(x:2): set text(font:if td {("Consolas","DejaVu Sans Mono")} else {bodyface},size:if td {9.75pt} else {11.4pt})
  main
}

#let firstsub(t)=block(above:0pt,below:18pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {17.1pt} else {16.3pt},t)]
#let guide() = block(width:100%, above:21pt)[
  #set par(justify:false,leading:5pt)
  #set text(font:sans,size:9.1pt,fill:gray)
  #line(length:100%,stroke:0.52pt+linecol)
  #v(4pt)
  #link(<quantum>)[#if zh [三态判据] else [Quantum test]　06]
  #h(1fr)
  #link(<energy>)[#if zh [能量守恒] else [Energy law]　23]
  #h(1fr)
  #link(<examples>)[#if zh [反例] else [Counterexamples]　27]
  #h(1fr)
  #link(<proofs>)[#if zh [证明索引] else [Proof guide]　37]
  #h(1fr)
  #link(<size>)[#if zh [尺寸关系] else [Size]　41]
]

#let leanfrag(t) = block(width:100%,above:11pt,below:12pt,breakable:false,fill:rgb("#f1f5f6"),
    stroke:(left:1pt+linecol),inset:(x:9pt,y:9pt))[
  #set par(leading:4.9pt,justify:false)
  #show raw: set text(font:("Consolas","DejaVu Sans Mono","New Computer Modern Math","Cambria Math"),
    size:9.18pt,fill:deep,ligatures:false)
  #t]

// 称序守恒定律的量子判据与引力质量的尺度极限
#sheet(12.8pt,11.3pt,19pt)[
#head[称序守恒定律的量子判据与引力质量的尺度极限]
#deck[含引力结合能的守恒判据与 Lean 形式化证明]

#version[预印本 · 第 2.1 版 · 2026 年 12 月 26 日 · 未经同行评议]

== 摘要
对一个结构信号作群平均，将不变分量和正交余项的平方范数分别称为对称结构信息与有序结构信息。本文研究二者之和在何种演化下守恒，以及怎样由其尺度依赖恢复可独立测量的物理量。

对同维有限量子通道，令 $F_c \( rho \) = "Tr" \[ rho^2 \( I + c rho^2 \)^(- 1) \]$。当 $0 lt.eq c lt.eq 4 \/ 3$，若最大混合态、一个谱简单的对角态及其本征基中的等幅纯叠加态分别保持该标量，则通道为幺正共轭。每个更大的参数都有两能级反例。我们给出钻石范数误差界，证明一般情形的平方根阶与临界两能级情形的四次根阶均不可改进。

在球对称爱因斯坦星团的指定分支上，设 $D_t \( s \)$ 为尺度 $s$ 的空间曲率称序总量，$q$ 为面积半径对固有距离的导数，$epsilon.alt$ 为物质能量密度。由场方程、独立标准体和局部仪器得到

#identity[$ E_t = integral_(Sigma_t) q thin epsilon.alt thin d V_h = frac(3, 2 sqrt(2) thin pi^2 G) lim_(s arrow.r oo) s D_t \( s \) . $]

等式容许正无穷。逐尺度守恒使右端与时刻无关，故包含引力结合效应的总能量守恒。有限性等价于 $s D_t \( s \)$ 在大尺度有界，严格正性可由单个正尺度的非零读数判定。沿任意趋于无穷的尺度序列也能完成检验，并得到最优误差系数。

非紧正密度解、平直真空与闭合无边界宇宙分别揭示有限性、严格正性与标定唯一性的限制。同一剖面整体伸缩时，若始终有有限径向质量极限，能量与尺度成比例。共用固有时间时，外层径向与切向零能量条件分别给出非正与非负界，两者合用迫使极限为零。量子和引力部分各有前提。文中列出 Lean 重验结果。

#strong[关键词]　称序守恒　群平均　量子通道　准局域质量　引力结合能　形式化证明

#guide()
]

#pagebreak()

// 1　问题与研究背景
#sheet(12.8pt,12.5pt,19.7pt)[
= 1　问题与研究背景
一组旋转可以抹去方向，却保留旋转平均。相位平均可以消去相干项，却保留对角成分。若分别记录保留和消去的两部分，它们的强度能否严格互补？若互补性在少数输入上成立，能否断定整个物理过程都保存信息？把同一思路用于空间曲率时，它又能决定多少引力能量？本文依次研究这三个问题。

== 1.1　用语与已知结果
“称”是对给定对称操作取平均后留下的结构。“序”是相对于该对称性的偏离。有序一词在这里不涉及热力学熵减。改变所选对称操作，通常会改变两个分量。总强度只取决于原始信号。量子态纯度、群平均与不对称性度量已有充分研究 \[1--3\]。“称序守恒定律”在本文指满足给定演化条件时的守恒命题。分解恒等式本身没有时间信息。

少量输入态表征量子门的方法已有先例。Reich、Gualdi 与 Koch 研究了目标门的表征 \[4\]，Goerz、Reich 与 Koch 在耗散控制中使用了三种输入 \[5\]。Mayer 与 Knill 从若干态的保真度约束过程保真度 \[6\]，Wallman 等通过纯度表征噪声的幺正性 \[7\]。本文沿用非简并混合态、相干态和最大混合态的设计。这里不指定目标门，只比较每种输入在映射前后的一个标量。我们求使判据普遍有效的参数范围及误差指数。三个标量不能识别具体是哪一个幺正算符。

在广义相对论中，准局域质量、边界能量与封闭宇宙的整体量需要分别定义 \[12--14\]。本文选取球对称的米斯纳--夏普质量作为独立比较量，推导它与结构信息之间的关系。推导中不用正则哈密顿量、净引力通量或远处光线散射。

== 1.2　适用范围与约定
量子部分将整个被研究系统的操作描述为完全正保迹映射。允许检验的映射包括有噪声的过程。几何部分采用号差 $\( - \, + \, + \, + \)$，令光速为 1，$G$ 为牛顿引力常数。参数 $c$ 始终表示探针响应参数。空间固定指在同一组随体标记下，所有空间方向的固有距离均不随时间变。该条件允许各位置的钟速随时间变化。

本文把所有相关物质与引力计入整体。所谓孤立，指没有外部驱动或与外界的能量交换。该定义包括无边界的整个空间。若把“总质量有限”纳入孤立的定义，有限性问题就已在定义中得到回答。

附录 D 区分探测长度、物体尺寸与实际膨胀，分别检验同一种观测量的两种制备和运动空间中的能量关系。
]

#pagebreak()

// 2　称与序的正交分解
#sheet(12.2pt,8.8pt,12pt)[
= 2　称与序的正交分解
设 $cal(H)$ 是实或复希尔伯特空间，紧群 $cal(G)$ 以强连续的正交或幺正表示 $V_g$ 作用其上。以归一化 Haar 测度定义

$ P X = integral_(cal(G)) V_g X thin d g \, #h(2em) Q = I - P \, #h(2em) S \( X \) = norm(P X)^2 \, quad O \( X \) = norm(Q X)^2 . $

左不变性给出 $V_h P X = P X$，故 $P^2 = P$。由 $V_g^dagger = V_(g^(- 1))$ 及反演不变性，$P^dagger = P$。因此 $P$ 恰投影到不动向量空间。有限群下积分为算术平均。

#statement[#strong[定理 1（称序守恒）]　第一式适用于任意时刻的正交投影 $P_t$，第二式取上述群平均。]

#numberedeq("1")[$ S_t + O_t = norm(X_t)^2 \, #h(2em) O \( X \) = 1 / 2 integral_(cal(G)) norm(X - V_g X)^2 thin d g . $]

若物理演化 $X_t = W_t X_0$ 中 $W_t$ 是等距线性映射，则总量严格守恒。反过来，若同一线性映射对所有初始信号都保持此和，它必等距。两种陈述均无需 $W_t$ 与 $P$ 对易。

#strong[证明]　两分量的内积为 $chevron.l X \, P_t \( I - P_t \) X chevron.r = 0$。展开群平均距离，利用 $chevron.l X \, P X chevron.r = norm(P X)^2$ 即得第二式。范数守恒的逆命题由极化恒等式给出。投影恒等式本身没有规定演化，动力学内容在于识别哪些映射满足等距条件。$square.stroked.tiny$

== 2.1　对称操作可变时的交换
若轨道可微且 $P$ 固定，则 $dot(S) = 2 "Re" chevron.l P X \, dot(X) chevron.r$，等距演化下 $dot(O) = - dot(S)$。若投影变化，仍有总和恒等式，单项变化中还要计入测量基准的改变。

以量子比特为例，取共轭群 ${ I \, Z }$，其中 $Z = "diag" \( 1 \, - 1 \)$。纯态振幅为 $\( cos theta \, sin theta \)$，信号取密度矩阵，范数取希尔伯特--施密特范数。直接求得

$ S = 1 - 1 / 2 sin^2 \( 2 theta \) \, #h(2em) O = 1 / 2 sin^2 \( 2 theta \) . $

从 $theta = 0$ 到 $pi \/ 4$，有一半总强度从对角分量转移至非对角分量。总信息守恒允许结构发生实际变化。

#graphic("figures/split.svg")[图 1　相位平均下的两种强度。在 π/4 处，两者各为 1/2，整个区间的总和均为 1。]
]

#pagebreak()

// 3　量子实现与尺度约束
#sheet(12.7pt,12pt,19pt)[
= 3　量子实现与尺度约束
令 $rho$ 为正的迹类密度算符，$"Tr" rho = 1$。在希尔伯特--施密特空间上取 $V_g X = U_g X U_g^dagger$。由谱函数演算定义

$ Y_c \( rho \) = rho \( I + c rho^2 \)^(- 1 \/ 2) \, #h(2em) f_c \( x \) = frac(x^2, 1 + c x^2) \, #h(2em) c gt.eq 0 . $

定义 $S_c = norm(P Y_c)_2^2$，$O_c = norm(\( I - P \) Y_c)_2^2$，下标 2 表示希尔伯特--施密特范数。由式（1），若 $p_j$ 为 $rho$ 的本征值，则

#numberedeq("2")[$ F_c = S_c + O_c = sum_j f_c \( p_j \) lt.eq sum_j p_j^2 lt.eq 1 . $]

任意时变幺正共轭也以相同方式作用于 $Y_c$，所以每个 $c$ 的总量守恒。此处没有要求演化形成时间平移群。$c = 0$ 给出纯度。有限维时若将 $rho$ 关于 $I \/ d$ 中心化，总强度变为 $"Tr" rho^2 - 1 \/ d$，守恒判定相同。

== 3.1　一个本征值的不同尺度响应
取无量纲灵敏度 $sigma > 0$，记 $c = sigma^4$，$Phi \( v \) = v^2 \/ \( 1 + v^2 \)$。单个本征值 $p$ 的响应 $y = Phi \( sigma^2 p \)$ 满足

#numberedeq("3")[$ y \( b sigma \) = frac(b^4 y \( sigma \), 1 + \( b^4 - 1 \) y \( sigma \)) \, #h(2em) frac(d y, d ln sigma) = 4 y \( 1 - y \) . $]

于是 $D \( sigma \) = sigma^(- 3) sum_j y_j = sigma F_(sigma^4)$。以 $m_n = sum_j y_j^n$、$Delta m_n = m_(n + 1) - m_n$ 记各阶矩，逐项计算得

$ frac(d m_n, d ln sigma) = 4 n \( m_n - m_(n + 1) \) \, #h(2em) \( - 1 \)^k Delta^k m_n = sum_j y_j^n \( 1 - y_j \)^k gt.eq 0 . $

这里 $n gt.eq 1$，$k gt.eq 0$。在紧尺度区间上可用常数乘 $p_j^2$ 支配各项及一阶导数。式（3）针对单个响应，对不同本征值求和后不能直接套用同一非线性公式。

== 3.2　全尺度积分
由非负性交换求和与积分。对 $p > 0$ 换元 $u = sigma sqrt(p)$，得到

#numberedeq("4")[$ integral_0^oo D \( sigma \) thin frac(d sigma, sigma) = kappa thin "Tr" rho^(3 \/ 2) \, #h(2em) kappa = integral_0^oo frac(d u, 1 + u^4) = frac(pi, 2 sqrt(2)) . $]

因此量子全尺度积分有限且不超过 $kappa$。下面只在一个选定尺度检验三个输入，无须先知道整个谱。
]

#pagebreak()

// 3.3　从一组基的迹条件到群平均
#sheet(13.1pt,13.8pt,21.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 3.3　从一组基的迹条件到群平均
]
式（2）与（4）的 Lean 证明可以从更少的输入开始。设 $A$ 是任意复希尔伯特空间上的有界正算子，$\( b_j \)_(j in J)$ 是一组希尔伯特基，只给定 $sum_j chevron.l b_j \, A b_j chevron.r = 1$。允许 $J$ 不可数。求和指有限子集上的部分和所取的极限。

#strong[紧性与谱。] 正性给出

$ norm(A b_j)^2 lt.eq norm(A) chevron.l b_j \, A b_j chevron.r \, #h(2em) sum_j norm(A b_j)^2 lt.eq norm(A) . $

保留有限多列的算子是有限秩的。丢弃部分的算子范数被剩余各列平方范数之和的平方根控制，故 $A$ 紧。把极大正交本征族的正交补作为限制空间，若限制非零，紧性给出另一本征向量，矛盾。于是可选取完整的本征基。对角展开与非负换序给出 $sum_j p_j = 1$，只有非零本征值需要按自然数枚举。零空间可以不可分。

#strong[算符的确定。] 对 $c gt.eq 0$，在每个本征空间上取标量 $\( 1 + c p^2 \)^(- 1 \/ 2)$。所得正算子 $B$ 满足 $B^2 \( I + c A^2 \) = I$。任一正解都与自身平方对易，并在各谱子空间上取同一正平方根，故 $B$ 唯一。这样得到的 $Y_c = A B$ 及 $A^(3 \/ 2)$ 都与坐标无关。证明入口见 #link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/CompactOperator.lean#L85")[紧性]、#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/InverseRoot.lean#L116")[正根唯一性]及#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/DensityTheorem.lean#L30")[算子总定理]。

#strong[强连续性。] 把希尔伯特--施密特算子 $T$ 写成平方可和列族 $\( T b_j \)_j$。利用帕塞瓦尔恒等式和两次非负求和换序，取伴随、换正交基及幺正共轭均保持列平方和。原空间中 $U_g$ 强连续，因而每个 $U_g T U_g^dagger b_j$ 连续。有限列逼近给出列空间中的弱连续性。由下式再得强连续性。

$ norm(V_g T - V_h T)_2^2 = 2 norm(T)_2^2 - 2 "Re" chevron.l V_g T \, V_h T chevron.r_2 . $

由此可以在列空间内积分，再把结果作用到任意向量。#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/StrongContinuity.lean#L78")[连续性证明]和#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/HaarSignal.lean#L69")[群平均定理]把这一构造接回式（1）和（2）。极限过程中没有将无穷维态截断成固定大小的矩阵。
]

#pagebreak()

// 4　三态判据与精确尺度边界
#sheet(12.9pt,12.9pt,20.3pt)[
#metadata("quantum") <quantum>
= 4　三态判据与精确尺度边界
设 $d gt.eq 2$，$cal(E) : M_d \( bb(C) \) arrow.r M_d \( bb(C) \)$ 完全正且保迹。取任一正交归一基 $\| i chevron.r$，制备

#numberedeq("5")[$ u = I \/ d \, quad D = "diag" \( p_1 \, dots.h \, p_d \) \, quad P_(+) = \| + chevron.r chevron.l + \| \, #h(2em) \| + chevron.r = d^(- 1 \/ 2) sum_i \| i chevron.r . $]

其中 $p_1 > dots.h.c > p_d gt.eq 0$，$sum_i p_i = 1$。可取 $p_i = 2 \( d + 1 - i \) \/ \[ d \( d + 1 \) \]$。$P_(+)$ 是秩一态，与作用于算符空间的群平均投影 $P$ 不同。

#statement[#strong[定理 2（三个标量的充分性）]　固定任一 $0 lt.eq c lt.eq 4 \/ 3$。以下条件等价。]

+ 对式（5）的三个输入 $X$，分别有 $F_c \( cal(E) \( X \) \) = F_c \( X \)$。
+ 存在一个幺正矩阵 $U$，对所有 $X$ 有 $cal(E) \( X \) = U X U^dagger$。
+ 对所有密度矩阵及所有 $c' gt.eq 0$，$F_(c')$ 都守恒。

对于每个 $c > 4 \/ 3$，都有二能级通道和符合式（5）的输入使第一条成立而第二条失败。因此统一适用于所有此类输入设计的参数区间恰为 $\[ 0 \, 4 \/ 3 \]$。#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L107")[Lean 判据]也可由#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/ExtensionProof.lean#L72")[任意正交归一基下的证明]核验。

== 4.1　主序所需的标量不等式
为证明定理，令 $x \, y gt.eq 0$，$x + y lt.eq 1$。直接相减得到

$ f'_c \( x \) - f'_c \( y \) = 2 \( x - y \) R_c \( x \, y \) \, $

#numberedeq("6")[$ R_c = frac(1 - 2 c x y - c^2 x y \( x^2 + x y + y^2 \), \( 1 + c x^2 \)^2 \( 1 + c y^2 \)^2) . $]

置 $a = x y$、$b = x + y$。有 $a lt.eq 1 \/ 4$，$a \( b^2 - a \) lt.eq a \( 1 - a \) lt.eq 3 \/ 16$。分子至少为 $\( 1 + c \/ 4 \) \( 1 - 3 c \/ 4 \) + 2 c \( 1 \/ 4 - a \)$。又有 $1 \/ 4 - a gt.eq \( x - y \)^2 \/ 4$，且 $\( 1 + c x^2 \) \( 1 + c y^2 \) = 1 + c b^2 - c a \( 2 - c a \) lt.eq 1 + c$。故在定理的区间上

#numberedeq("7")[$ R_c \( x \, y \) gt.eq K_c + frac(c \( x - y \)^2, 2 \( 1 + c \)^2) \, #h(2em) K_c = frac(\( 1 + c \/ 4 \) \( 1 - 3 c \/ 4 \), \( 1 + c \)^2) . $]

即使在端点，$x eq.not y$ 时右侧仍为正。这里使用了本征值之和的约束。只要求 $f_c$ 在整个单位区间凸，会得到较窄的范围。
]

#pagebreak()

// 5　从谱的主序到幺正共轭
#sheet(12.9pt,12.9pt,20.4pt)[
= 5　从谱的主序到幺正共轭
对降序概率向量 $x \, z$，记 $x succ z$ 表示 $h_i = sum_(j lt.eq i) \( x_j - z_j \) gt.eq 0$ 且 $h_d = 0$。仍记 $F_c \( x \) = sum_i f_c \( x_i \)$。设 $g_x$ 是 $x$ 相邻严格不同分量的最小正差，对常向量约定此差为零。

#statement[#strong[引理 1（定量主序）]　记 $Delta_2 = norm(x)_2^2 - norm(z)_2^2$。当 $x succ z$ 且 $0 lt.eq c lt.eq 4 \/ 3$ 时，]

#numberedeq("8")[$ F_c \( x \) - F_c \( z \) gt.eq k_x Delta_2 \, #h(2em) k_x = K_c + frac(c thin g_x^2, 8 \( 1 + c \)^2) . $]

#strong[证明]　置 $w \( t \) = \( 1 - t \) x + t z$，$delta_i = w_i - w_(i + 1)$。将导数沿线段积分并对分量作分部求和，得

$ F_c \( x \) - F_c \( z \) = 2 integral_0^1 sum_(i < d) h_i delta_i R_c \( w_i \, w_(i + 1) \) thin d t . $

将式（7）代入。常数项给出 $K_c Delta_2$。利用 $delta_i gt.eq \( 1 - t \) \( x_i - x_(i + 1) \)$，另得下界 $c sum_(i < d) h_i \( x_i - x_(i + 1) \)^3 \/ \[ 4 \( 1 + c \)^2 \]$。再用 $2 sum h_i \( x_i - x_(i + 1) \) = Delta_2 + norm(x - z)_2^2$ 即得式（8）。同理 $Delta_2 = norm(x - z)_2^2 + 2 sum h_i \( z_i - z_(i + 1) \)$。若 $x eq.not z$，则 $x$ 不可能为常向量，故 $k_x > 0$ 且 $Delta_2 > 0$。这证明了严格下降。$square.stroked.tiny$

== 5.1　定理 2 的正向证明
任何概率向量都主序于均匀向量。第一项测试和引理 1 迫使 $cal(E) \( u \) = u$，故通道保单位算符。取任意态 $X$ 的本征基 $\| i chevron.r$ 和输出本征基 $\| j' chevron.r$。矩阵

$ T_(j i) = chevron.l j' \| cal(E) \( \| i chevron.r chevron.l i \| \) \| j' chevron.r $

非负，列和与行和均为 1。故输出谱 $z = T x$ 满足 $x succ z$ \[8\]。引理 1 使 $D$ 和 $P_(+)$ 的输出均与输入等谱。

将 $D$ 的输入与输出按相同降序排列。因 $p_i$ 两两不同，第一行的凸组合等于 $p_1$ 必须全取第一项，依次删行列可知 $T = I$。每个基投影的输出因正性而只能是对应的基投影。取通道的等距扩张 $V$ \[9, 10\]，于是 $V \| i chevron.r = \| i' chevron.r ⊗ \| e_i chevron.r$。因 $P_(+)$ 的输出纯，所有单位向量 $e_i$ 必须共线。将各相位吸收入 $\| i' chevron.r$ 即得同一幺正算符。其余两个蕴含由式（2）直接得到。
]

#pagebreak()

// 6　超出边界时的反例
#sheet(12.2pt,9.5pt,13.6pt)[
= 6　超出边界时的反例
在二能级系统记 $P = P_(+)$、$Q = I - P$。以下构造均为完全正保迹映射。写 $f = f_c$，$x_plus.minus = 1 \/ 2 plus.minus z$。直接通分得到两个恒等式

#numberedeq("9")[$ f \( x_(+) \) + f \( x_(-) \) - 2 f \( 1 \/ 2 \) = frac(z^2 \( 4 - 3 c + 4 c z^2 \), 2 \( 1 + c \/ 4 \) \( 1 + c x_(+)^2 \) \( 1 + c x_(-)^2 \)) \, $]

#numberedeq("10")[$ f \( x \) + f \( 1 - x \) - f \( 1 \) = frac(v \[ c \( c + 2 \) v - 2 \], \( 1 + c \) \( 1 + c x^2 \) \[ 1 + c \( 1 - x \)^2 \]) \, #h(2em) v = x \( 1 - x \) . $]

== 6.1　两类失效机制
#strong[当 $4 \/ 3 < c < 2$。] 取 $z = sqrt(\( 3 c - 4 \) \/ \( 4 c \)) in \( 0 \, 1 \/ 2 \)$，$D = "diag" \( 1 \/ 2 + z \, 1 \/ 2 - z \)$。作二元测量并按结果制备新态

$ cal(E) \( X \) = "Tr" \( P X \) P + "Tr" \( Q X \) thin \[ 2 z P + \( 1 - 2 z \) Q \] . $

它固定 $P$，把 $u$ 和 $D$ 都送到 $\( 1 \/ 2 + z \) P + \( 1 \/ 2 - z \) Q$。这与 $D$ 等谱，而式（9）又使其与 $u$ 有相同的标量读数。通道没有保持 $u$ 本身，故非幺正。

#strong[当 $c gt.eq 2$。] 选 $x in \[ 1 \/ 2 \, 1 \)$ 使 $x \( 1 - x \) = 2 \/ \[ c \( c + 2 \) \]$。令 $Delta$ 为对角去相干通道，取

$ cal(E) = \( 2 x - 1 \) "id" + 2 \( 1 - x \) Delta . $

它固定 $u$ 和任意对角 $D$，把 $P$ 送到谱为 $\( x \, 1 - x \)$ 的混合态。由式（10）第三项测试也通过。两种构造合起来证明了定理 2 中的精确边界。

== 6.2　原测试集中的三个输入各有作用
在任意维度中，省略 $P_(+)$ 时可取 $D$ 基下的完全去相干。省略 $D$ 时可在含 $\| + chevron.r$ 的基下去相干。省略 $u$ 时，按 $P_(+) \, I - P_(+)$ 测量，分别制备 $E_1 = \| 1 chevron.r chevron.l 1 \|$ 与 $\( D - E_1 \/ d \) \/ \( 1 - 1 \/ d \)$。后者因 $p_1 > 1 \/ d$ 为密度矩阵。此通道固定 $D$，把 $P_(+)$ 映为纯态，却将 $u$ 送到 $D$。这些例子说明本组测试不可直接删项，没有排除其他测试设计。

#graphic("figures/threshold.svg")[图 2　式（9）的读数差随谱偏移量变化。圆点对应 c = 1.7 时一个非零偏移的等读数解。]
]

#pagebreak()

// 7　读数含误差时的稳定性
#sheet(12.8pt,12.6pt,19.9pt)[
= 7　读数含误差时的稳定性
令 $epsilon.alt_X = \| F_c \( cal(E) \( X \) \) - F_c \( X \) \|$，其中 $X = u \, D \, P_(+)$。记 $g = min_(i < d) \( p_i - p_(i + 1) \)$。写 $k_D \, k_(+)$ 表示式（8）用于 $D$ 和 $P_(+)$ 的谱时的系数，后者取 $g_x = 1$。引入

$ a_c = K_c + frac(c \[ 1 - \( 1 \/ 2 + 1 \/ d \)^2 \], 8 \( 1 + c \)^2) \, #h(2em) b_c = frac(c, 2 \( d - 1 \) \( 1 + c \)^2) . $

当 $c = 0$ 时略去涉及 $1 \/ b_c$ 的项。当 $a_c = 0$ 时略去涉及 $1 \/ a_c$ 的项。记

#numberedeq("11")[$ eta = d min {sqrt(epsilon.alt_u \/ a_c) \, thin \( epsilon.alt_u \/ b_c \)^(1 \/ 4)} \, #h(2em) B_X = frac(epsilon.alt_X + 2 eta, k_X) + eta \, quad X = D \, P_(+) . $]

#statement[#strong[定理 3（确定性误差界）]　固定式（5）的输入以及 $0 lt.eq c lt.eq 4 \/ 3$。存在幺正矩阵 $U$，令 $cal(U) \( X \) = U X U^dagger$，则]

#numberedeq("12")[$ norm(cal(E) - cal(U))_diamond.stroked.small lt.eq min {2 \, med 6 [frac(d + 1, g^2) B_D + d B_(P_(+))]} . $]

钻石范数取不带 $1 \/ 2$ 的约定，即允许任意有限辅助系统的诱导迹范数上确界 \[10\]。该界适用于已知三个误差上界的实验，不包含从有限份样品估计谱函数的统计开销。常数依赖维数与谱隙，谱隙很小时上界可能退化到 2。见 #link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L114")[Lean 误差定理]与#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/Diamond.lean#L91")[式（12）的证明]。

== 7.1　从最大混合态控制保单位性
令 $v$ 为 $cal(E) \( u \)$ 的谱减去均匀向量，$w_i \( t \) = 1 \/ d + t v_i$。因 $sum v_i = 0$，

$ epsilon.alt_u = 2 / d integral_0^1 t sum_(i < j) \( v_i - v_j \)^2 R_c \( w_i \, w_j \) thin d t . $

在 $0 lt.eq t lt.eq 1 \/ 2$ 上，$w_i + w_j lt.eq 1 \/ 2 + 1 \/ d$。式（7）证明中保留的 $2 c \( 1 \/ 4 - w_i w_j \)$ 因此至少为 $c \[ 1 - \( 1 \/ 2 + 1 \/ d \)^2 \] \/ 2$。利用 $sum_(i < j) \( v_i - v_j \)^2 = d norm(v)_2^2$，得 $epsilon.alt_u gt.eq a_c norm(v)_2^2$。另由式（7）的平方差项积分，得

$ epsilon.alt_u gt.eq frac(c sum_(i < j) \( v_i - v_j \)^4, 4 d \( 1 + c \)^2) gt.eq b_c norm(v)_2^4 . $

末步是对 $d \( d - 1 \) \/ 2$ 对分量使用柯西不等式。因此 $W = cal(E) \( I \) - I$ 满足 $norm(W)_2 lt.eq eta$。
]

#pagebreak()

// 8　从三个误差到通道距离
#sheet(13.1pt,13.6pt,21.4pt)[
= 8　从三个误差到通道距离
== 8.1　将谱偏差化为交换子估计
对 $X = D \, P_(+)$，按第 5 节构造矩阵 $T$，输入、输出谱记为 $x \, y$。$T$ 列随机，行和偏离 1 的向量 $r$ 是 $W$ 在输出本征基上的对角，故 $norm(r)_2 lt.eq eta$。从行和大于 1 的每行移去多余质量，再在各列内分给不足的行。总移出量与总需求相等，可按需求比例分配，得到双随机矩阵 $T'$。每一行的修改同号，故

$ z = T' x \, #h(2em) \| z_i - y_i \| lt.eq \| r_i \| \, #h(2em) norm(z - y)_2 lt.eq eta . $

重排 $z$ 不改变谱函数或范数。对 $G_x \( w \) = F_c \( w \) - k_x norm(w)_2^2$，由 $0 < k_x lt.eq 1$ 和 $0 lt.eq f'_c \( w_i \) lt.eq 2 w_i$，在概率单纯形上 $norm(nabla G_x)_2 lt.eq 2$。由 $x succ z^arrow.b$ 和式（8），$G_x \( x \) gt.eq G_x \( z \)$。因而

#numberedeq("13")[$ "Tr" X^2 - "Tr" cal(E) \( X \)^2 lt.eq \( epsilon.alt_X + 2 eta \) \/ k_X . $]

取算子和表示 $cal(E) \( X \) = sum_a K_a X K_a^dagger$，$sum_a K_a^dagger K_a = I$ \[11\]。令 $C_(a b) = K_a^dagger K_b$。展开交换子，循环置换迹内因子，得到

#numberedeq("14")[$ 1 / 2 sum_(a \, b) norm(\[ X \, C_(a b) \])_2^2 = "Tr" \[ cal(E) \( X^2 \) cal(E) \( I \) \] - "Tr" cal(E) \( X \)^2 lt.eq B_X . $]

最后一步用了 $cal(E) \( X^2 \) gt.eq 0$，其迹至多为 1，故由 $W$ 引起的修正至多为 $eta$。

== 8.2　两个交换子控制离标量矩阵的距离
将任意矩阵 $C = L + N$ 分成对角和非对角部分。记 $lambda = "Tr" C \/ d$。逐项有 $norm(N)_2 lt.eq norm(\[ D \, C \])_2 \/ g$，且

$ norm(\[ P_(+) \, L \])_2^2 = 2 / d norm(L - lambda I)_2^2 \, #h(2em) norm(\[ P_(+) \, N \])_2 lt.eq norm(N)_2 . $

第二式可在 $P_(+)$ 的本征基中直接读出。运用三角不等式及 $\( s + t \)^2 lt.eq 2 s^2 + 2 t^2$，得

#numberedeq("15")[$ norm(C - lambda I)_2^2 lt.eq frac(d + 1, g^2) norm(\[ D \, C \])_2^2 + d norm(\[ P_(+) \, C \])_2^2 . $]
]

#pagebreak()

// 9　误差指数与达到该阶的两能级例子
#sheet(12.2pt,9.3pt,13pt)[
= 9　误差指数与达到该阶的两能级例子
== 9.1　定理 3 的证明完结
令 $tau_(a b) = "Tr" C_(a b) \/ d$。这是迹为 1 的 Gram 矩阵。将式（15）左端对 $a \, b$ 求和，记作 $L_(*)$。由 $sum_(a \, b) norm(C_(a b))_2^2 = "Tr" cal(E) \( I \)^2$，

$ d \( 1 - lambda_max \( tau \) \) lt.eq d \( 1 - "Tr" tau^2 \) = L_(*) - norm(W)_2^2 lt.eq L_(*) . $

酉混合各 $K_a$ 以使首项对应 $tau$ 的最大本征值。取 $K_1 = U \| K_1 \|$ 的极分解，将部分等距延拓为幺正矩阵。令 $R = I - K_1^dagger K_1$。则 $0 lt.eq R lt.eq I$，$"Tr" R lt.eq L_(*)$，且 $norm(K_1 - U)_oo lt.eq norm(R)_oo$。此处下标 $oo$ 表示算符范数。

对任意辅助系统与迹范数为 1 的输入，首项与幺正共轭之差的迹范数至多为 $2 norm(K_1 - U)_oo$。其余项合计至多 $sum_(a > 1) norm(K_a)_oo^2 lt.eq "Tr" R$。所以钻石距离不超过 $3 L_(*)$。代入式（14）、（15）即得式（12）。$square.stroked.tiny$

== 9.2　平方根与四次根都不能普遍改进
取 $d = 2$，$D = "diag" \( 3 \/ 4 \, 1 \/ 4 \)$。沿用第 6 节的 $P \, Q$。对 $0 < t < 1$，定义

$ b = frac(t, 2 \( 1 + sqrt(1 - t^2) \)) \, quad T_b = "diag" \( 1 - b \, b \) . $

$ cal(E)_t \( X \) = \( 1 - t \) X + t \[ "Tr" \( P X \) P + "Tr" \( Q X \) T_b \] . $

此通道固定 $P$。$cal(E)_t \( D \)$ 的对角差为 $\( 1 - 2 t b \) \/ 2$，非对角元为 $t \/ 4$。由 $\( 1 - 2 t b \)^2 + t^2 = 1$，其谱与 $D$ 相同。$cal(E)_t \( u \)$ 的谱为 $1 \/ 2 plus.minus z_t$，其中

$ z_t = t / 4 sqrt(1 + \( 1 - 2 b \)^2) \, #h(2em) inf_U norm(cal(E)_t - cal(U))_diamond.stroked.small gt.eq 2 z_t gt.eq t \/ 2 . $

式（9）给出唯一非零误差 $epsilon.alt_u$。在 $0 lt.eq c < 4 \/ 3$ 时它与 $t^2$ 同阶，在 $c = 4 \/ 3$ 时与 $t^4$ 同阶。式（12）分别达到平方根和四次根阶，无法在这两个范围内统一提高指数。对 $d > 2$ 的临界情形，$a_c > 0$ 仍给出平方根上界，本文不主张其在每个固定维数中最优。

#graphic("figures/errors.svg")[图 3　通道距离下界与两条最大混合态误差曲线。双对数坐标下，三条曲线左端的斜率分别趋于 1、2 和 4。]
]

#pagebreak()

// 10　守恒的对象与能量的标定
#sheet(12.9pt,13.1pt,20.7pt)[
= 10　守恒的对象与能量的标定
== 10.1　守恒量能恢复哪些观测
对 $c = 0$，两个态 $rho \, tau$ 及其等概率混合 $m$ 的总信息给出

#numberedeq("16")[$ "Tr" \( rho tau \) = 2 F_0 \( m \) - 1 / 2 F_0 \( rho \) - 1 / 2 F_0 \( tau \) . $]

若通道保持统计混合并通过定理 2，式（16）随两态共同演化而守恒。若另有始终固定的参考态 $tau$，并有可独立标定的读数 $A = a I + b tau$，则 $"Tr" \[ rho \( t \) A \]$ 守恒。该推论同样适用于固定参考态的实线性组合。物理问题在于什么实验选出了相应参考态、常数和单位。

在 $d$ 维中，选正交基，参考投影取各基向量及每对基向量的等幅实叠加与相对相位为 $pi \/ 2$ 的叠加。式（16）可以恢复所有矩阵元。这里的参考投影须同系统一起输运，或由独立程序保持固定。若参考也旋转，保持相对重叠不保证保持外部固定仪器的读数。

== 10.2　为什么仅有总信息不足以选定能量
取测得激发能差为 $E_1 - E_0 eq.not 0$ 的两能级装置。两个能量本征态对每个 $c$ 均有 $F_c = 1 \/ \( 1 + c \)$。若群平均为能量基的去相干，甚至各自的 $S_c$ 和 $O_c$ 都相同。总信息无法分辨这两个读数。

无限维时，取同一固定频率模式中的纯态 $psi_N$，在粒子数 $2^j$ 处的概率为 $2^(- j) \/ \( 1 - 2^(- N) \)$，其中 $1 lt.eq j lt.eq N$。所有这些态都具有相同的 $F_c$，而以同一个吸收器测得的平均激发数为

$ chevron.l n chevron.r_N = frac(N, 1 - 2^(- N)) arrow.r oo . $

无限叠加仍可归一，平均激发数却无穷。这里只比较测得的能量差。装置的基态没有提供宇宙的绝对零点。见#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/FunctionalCalculus.lean#L116")[两能级反例]及#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/Pure.lean#L114")[无界激发数反例]。

== 10.3　一般可逆演化的限制
若经典演化 $T_t$ 同时把记录 $X$ 与采样测度 $mu$ 推送为 $X compose T_t^(- 1)$ 和 $\( T_t \)_(*) mu$，换元即可保持平方范数。它保存的是被输运的记录。要让实时重测的曲率也给出相同读数，还须证明各时刻的几何满足相应条件。
]

#pagebreak()

// 11　空间曲率提供的两种结构读数
#sheet(12.7pt,12.4pt,19.5pt)[
= 11　空间曲率提供的两种结构读数
设 $\( Sigma \, h \)$ 为三维空间切片。将截面曲率按二平面的法向排列成算子 $K$。在将一个指标升起后，有

#numberedeq("17")[$ K = 1 / 2 R_h I - "Ric"_h \, quad A = 1 / 3 "tr" K = 1 / 6 R_h \, quad B = sqrt(1 / 3 "tr" \( K - A I \)^2) . $]

局部标架作均匀旋转时，平均算子是 $A I$。以 $"tr" \( C^dagger C \) \/ 3$ 为平方范数，标量部分和无迹部分的范数分别为 $\| A \|$ 与 $B$。二者可由空间测地线的偏离或小三角形的角盈测定。

== 11.1　响应、积分与量纲
令 $s > 0$ 具有长度量纲，$a_S = \| A \|$、$a_O = B$。定义

#numberedeq("18")[$ i_j \( s \, x \) = Phi \( s^2 a_j \( x \) \) \, #h(2em) D_j \( s \) = s^(- 3) integral_Sigma i_j \( s \, x \) thin d V_h \, #h(2em) j = S \, O . $]

该设计先分解曲率，再分别使两个强度饱和。令 $g_s \( v \) = s^2 v \/ sqrt(1 + s^4 v^2)$。若把原始信号改成 $g_s \( A \) I + g_s \( B \) \( K - A I \) \/ B$，在 $B = 0$ 时取第二项为零，式（18）就是对该信号使用式（1）。这里没有把曲率迹当作量子态概率。两个实现共用平方范数和响应函数，量纲与被测对象各自独立。

由式（3），同一点每个通道的一个尺度读数决定其他所有尺度。式（4）的换元和托内利定理给出

#numberedeq("19")[$ J_j = integral_0^oo D_j \( s \) thin frac(d s, s) = kappa integral_Sigma a_j^(3 \/ 2) thin d V_h \, #h(2em) integral_0^oo D_j \( s \) thin d s = pi / 4 integral_Sigma a_j thin d V_h . $]

第一种积分无量纲，第二种具有长度量纲。非负积分容许 $+ oo$。凡需使用有限实数守恒的地方，均另行检查有限性。

== 11.2　空间固定与总量守恒
记 $D = D_S + D_O$。#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Intensity.lean#L98")[局部正交恒等式]及#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ConservedSignal.lean#L27")[积分等式]说明，可直接累计响应的平方范数，无须分开保存两条曲线。若随体标记下空间度规逐时固定，$A \, B$ 和固有体积元也固定。每个有限尺度积分及有限的 $J_S + J_O$ 因而逐时守恒。对无穷积分只能说两时刻的扩充实数相同。可用 $H \( v \) = v \/ \( 1 + v \)$、$H \( oo \) = 1$ 给出有界总读数。精确编码可逆，但接近饱和时有限精度难以分辨尾部大小。
]

#pagebreak()

// 12　从度规和物质条件出发
#sheet(13pt,13.3pt,20.9pt)[
= 12　从度规和物质条件出发
我们先研究单个时刻的数据。取 $G > 0$，宇宙学常数为零，球对称、零移位。用径向固有距离 $xi$ 和面积半径 $r$ 表示度规，球面面积为 $4 pi r^2$，允许正的钟速 $N$ 随位置和时间改变。

$ d ell_4^2 = - N \( t \, xi \)^2 d t^2 + d xi^2 + r \( xi \)^2 d Omega^2 . $

#strong[输入条件。] 径向坐标遍及 $\[ 0 \, oo \)$。中心有 $r \( 0 \) = 0$、$q \( 0 \) = 1$，其中 $q = d r \/ d xi$。两者连续，正半轴上 $r > 0$，$q > 0$ 且 $q^2 > 2 \/ 3$。取足以作下列局部微分的正则性。物质密度 $epsilon.alt gt.eq 0$，法向和径向场方程为 $G_(n n) = 8 pi G epsilon.alt$、$G_11 = 0$。不要求总积分有限、渐近平直或存在类时 Killing 场。

Lean 中的 $q$ 是 $x = r^3$ 的函数，要求它在 $x > 0$ 上连续可微。正交标架计算还用到 $N$ 及其对数径向导数的局部可微性。由斜率下界和中值定理，$r$ 严增且趋于无穷。由连续性，每个正半径都在图中出现。故可作全局径向换元。见#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/EinsteinInput.lean#L64")[覆盖性]与#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/MeasuredMetric.lean#L62")[坐标对应]。

== 12.1　由局部曲率得到质量剖面
在每个给定图中，空间系数不依赖图内时间，故外挠曲率为零。用无挠且度规相容的联络得到切向截面曲率 $k_T = \( 1 - q^2 \) \/ r^2$、径向截面曲率 $k_R = - \( d q \/ d xi \) \/ r$。法向场方程与直接求导给出

#numberedeq("20")[$ 8 pi G epsilon.alt = k_T + 2 k_R = 3 A \, #h(2em) m = frac(r^3 k_T, 2 G) \, #h(2em) frac(d m, d xi) = 4 pi r^2 q epsilon.alt . $]

这是该几何下的米斯纳--夏普质量 \[12, 13\]。上式也可由 $m = r \( 1 - q^2 \) \/ \( 2 G \)$ 求导核对。以下撇号表示对 $r$ 求导，故 $m' = 4 pi r^2 epsilon.alt$。在式（17）中用主值 $k_T \, k_R \, k_R$，得

#numberedeq("21")[$ A = frac(2 G m', 3 r^2) \, #h(2em) B = sqrt(2) thin G lr(|m / r^3 - frac(m', 3 r^2)|) \, #h(2em) r k'_T = 3 \( A - k_T \) . $]

#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/MetricCurvature.lean#L92")[曲率计算]和#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/MetricCurvature.lean#L103")[爱因斯坦张量计算]均从度规系数求导。#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ProperVolume.lean#L74")[质量导数]由分量方程推出。这里的 $m$ 先是球上的几何量。它与独立标定的物理读数如何联系，留待第 13 节证明。
]

#pagebreak()

// 12.2　爱因斯坦星团与钟速
#sheet(13pt,13.2pt,20.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 12.2　爱因斯坦星团与钟速
]
中性粒子在圆轨道上运动，轨道平面与两个运动方向均匀分布，构成爱因斯坦星团模型 \[15, 16\]。径向压力与宏观径向能流为零。规则中心给出 $m \( 0 \) = 0$。由式（20）和 $epsilon.alt gt.eq 0$，$m$ 不减。记 $u_r = G m \( r \) \/ r$，则 $0 lt.eq u_r < 1 \/ 6$，$q_(*) = sqrt(2 \/ 3) < q lt.eq 1$。

径向场方程、自由圆轨道条件和切向应力分量给出以下关系，其中 $v$ 为相对于法向观察者的速率，$p_T$ 是每一切向主压力。

#numberedeq("22")[$ partial_r log N = frac(u_r, r \( 1 - 2 u_r \)) \, quad q^2 = 1 - 2 u_r \, quad v^2 = frac(u_r, 1 - 2 u_r) \, quad p_T = 1 / 2 epsilon.alt v^2 . $]

因 $v^2 < 1 \/ 4$，故主导能量条件成立。非负密度是物质假设。信息强度为非负数一事不会给出物质的符号。相关证明见#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Orbit.lean#L114")[径向方程]、#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Orbit.lean#L51")[横向压力]和#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Realization.lean#L102")[能量条件]。

若各时刻的空间度规相同，式（22）右端也相同。对连续且归一为 $N \( t \, 0 \) = 1$ 的中心钟，对比两个时刻的 $log N$，其差的空间导数和中心值都为零。由中值定理，二者相同。#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Orbit.lean#L156")[中心钟证明]给出此模型内的结果。后文的能量恢复不需要预先作此归一。

== 12.3　引力结合效应进入哪一项
角向积分后 $d V_h = 4 pi r^2 d r \/ q$。在半径 $R$ 的球上，令 $I_R$ 为物质固有能量，$B_R$ 为非负的结合能大小。此处下标表示积分区域，结合能大小与各向异性强度 $B$ 有别。

$ I_R = integral_(r lt.eq R) epsilon.alt thin d V_h \, #h(2em) B_R = integral_(r lt.eq R) \( 1 - q \) epsilon.alt thin d V_h \, #h(2em) m \( R \) = integral_(r lt.eq R) q epsilon.alt thin d V_h . $

式（20）给出最后一个等式。球上有 $m \( R \) + B_R = I_R$，且 $m \( R \) lt.eq I_R lt.eq m \( R \) \/ q_(*)$。故各项在有限球上都有限。由单调收敛，令 $R arrow.r oo$，得到

$ E + B_(upright(b i n d)) = E_(upright(p r o p)) \, #h(2em) E lt.eq E_(upright(p r o p)) lt.eq q_(*)^(- 1) E \, #h(2em) E = lim_(R arrow.r oo) m \( R \) . $

先用非负加法，待 $E$ 有限才能相减。此时引力对物质固有总和的修正为 $- B_(upright(b i n d))$。这给出该类切片上的整体关系，无须为一般时空指定局部引力能量密度。见#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteBall.lean#L60")[有限球]与#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ProperVolume.lean#L71")[全空间恒等式]。
]

#pagebreak()

// 13　由一圈自旋记录确定球上质量
#sheet(13.2pt,14pt,22pt)[
= 13　由一圈自旋记录确定球上质量
如何检验第 12 节的几何量确实给出一个物理读数？先不使用曲率积分。取局部正交标架中的法向 $n$、径向 $e_1$ 与圆周切向 $e_3$。在赤道上令 $Gamma = \( 1 - v^2 \)^(- 1 \/ 2)$，$U = Gamma \( n + v e_3 \)$，$Z = Gamma \( v n + e_3 \)$，$a_1 = partial_xi log N$。用固有时 $tau$，轨道方位角满足 $dot(phi) = Gamma v \/ r$。由联络直接计算 \[17, 18\]，

$ nabla_U U = Gamma^2 \( a_1 - v^2 q \/ r \) e_1 \, #h(2em) frac(chevron.l Z \, nabla_U e_1 chevron.r, d phi \/ d tau) = Gamma \( q - r a_1 \) . $

取正向自由圆轨道 $v > 0$，则第一式为零，故 $a_1 = v^2 q \/ r$。记 $Omega = chevron.l Z \, nabla_U e_1 chevron.r$，有 $Omega = Gamma^2 v \( q \/ r - a_1 \) = v q \/ r$。在随行静止架中 $nabla_U e_1 = Omega Z$，$nabla_U Z = - Omega e_1$。

#strong[记录的定义。] 使自旋初始沿径向，取 $phi \( 0 \) = beta \( 0 \) = 0$。连续记录自旋相对随行标架的角 $beta$，保留整圈数。要求 $Sigma = cos beta thin e_1 - sin beta thin Z$ 满足平行移动方程 $nabla_U Sigma = 0$。记录不含质量函数，也没有给定自旋转速。两个分量分别给出

$ sin beta thin \( dot(beta) - Omega \) = 0 \, #h(2em) cos beta thin \( dot(beta) - Omega \) = 0 . $

将两式分别乘正弦和余弦后相加，便知 $dot(beta) = Omega$，包括单个分量为零的时刻。在固定联络的圆轨道上，令 $phi \( tau_(*) \) = 2 pi$，得 $omega = beta \( tau_(*) \) \/ \( 2 pi \) = Omega \/ \( Gamma v \/ r \) = q sqrt(1 - v^2)$。由式（22），

#numberedeq("23")[$ omega^2 = 1 - 3 G m \/ r \, #h(2em) M_(upright(s p i n)) \( r \) = frac(r, 3 G) \( 1 - omega^2 \) = m \( r \) . $]

式（23）给出反解。为什么仪器的刻度必须取这一函数，还要看下一节的独立实验。若 $m = 0$，圆轨道的 $v$ 为零，不能用一圈的比值。此时可用式（30）的潮汐读数。

#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Gyroscope.lean#L69")[相位导数]、#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Gyroscope.lean#L94")[完整一圈]和#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Gyroscope.lean#L113")[轨道存在性]的 Lean 证明分别检验微分方程、累积角和可实现性。仅观测模 $2 pi$ 的末态角度不属于此处的输入。
]

#pagebreak()

// 13.1　标准体怎样固定单位和零点
#sheet(13.1pt,13.8pt,21.7pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 13.1　标准体怎样固定单位和零点
]
把仪器规则写成未知函数 $F \( r \, w \)$，其中 $w = omega^2$。这两个自变量由球面积和一圈角度给定。$G$ 由普通弱场实验标定。物质支集有界的标准体在外部真空满足 $m \( r \) = M > 0$。这里用几何质量给制备好的度规编号，尚未赋予它仪器读数的意义。对仪器提出三项可独立检验的要求。

+ #strong[外侧轨道相容。] 在外部真空 $r > 6 G M$ 的不同轨道上，同一标准体有同一读数。仪器只依赖 $r \, w$，适用于所有标准体。
+ #strong[弱场惯性标准。] 对下述独立制备的稀薄标准体，外部仪器读数与所有局部惯性能量之和的比值趋于 1。
+ #strong[平直连续性。] 固定 $r > 0$，$F \( r \, w \)$ 在 $w = 1$ 处连续。

#strong[刻度的唯一性。] 任意 $M > 0$ 和两个允许半径，都可选取一个外缘位于这两个半径之内、紧致度小于 $1 \/ 6$ 的光滑标准体。质量相同的不同标准体在公共真空区有相同的自变量。由第一项和式（23），存在函数 $g$，其自变量只有 $M$，使

$ F \( r \, 1 - 3 G M \/ r \) = g \( M \) #h(2em) \( r > 6 G M \) . $

另取 $L > 6 G M$，用光滑非减剖面使球内质量在 $\[ L \, 2 L \]$ 从零升至 $M$。最大紧致度不超过 $G M \/ L$，最大速度平方也趋于零。式（20）给出

$ M lt.eq integral epsilon.alt thin d V_h = integral_0^M frac(d m, q) lt.eq M / sqrt(1 - 2 G M \/ L) . $

固定 $M$，令 $L arrow.r oo$，在 $r = 3 L$ 读数。夹逼与第二项给出 $g \( M \) = M$。再固定 $r$ 令 $M arrow.b 0$，第三项给出 $F \( r \, 1 \) = 0$。从而在物理数据域 $1 \/ 2 < w lt.eq 1$ 上唯一确定 $F \( r \, w \) = r \( 1 - w \) \/ \( 3 G \)$。此函数也确实满足三项要求。

这里比较一族分别制备的解。$L$ 是制备参数，没有沿某一时间演化保持质量的假设。证明用到#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Experiment.lean#L30")[标准体构造]、#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Standards.lean#L97")[惯性能量夹逼]、#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Calibration.lean#L56")[正质量刻度]、#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Calibration.lean#L63")[零点]与#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Experiment.lean#L159")[仪器存在性]。这一标定固定有限位置的读数。怎样从这些读数定义整体量，仍须说明。
]

#pagebreak()

// 13.2　独立于信息积分的整体读数
#sheet(13.1pt,13.9pt,21.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 13.2　独立于信息积分的整体读数
]
在每个 $xi > 0$ 处，允许选择两种局部仪器。其一在自由圆轨道上测自旋与方位角的瞬时速率比，以第 13.1 节的规则读数。第 15.4 节再用整圈记录替代瞬时速率。其二用式（30）的相反速度潮汐实验测 $k_T$，读作 $r^3 k_T \/ \( 2 G \)$。两者在共同适用处一致。潮汐实验在真空也有定义，包括 $m = 0$ 的平直区域。

以 $ell \( xi \)$ 表示一种沿半径布置的读数。允许在不同位置切换自旋与潮汐两种实验，只要求在所有充分大的 $xi$ 处符合局部实验。记 $cal(R)_t \( M \)$ 为以下断言。

#statement[#strong[仪器极限。] 对每一台合格仪器及每一种合格布置，都有 $ell \( xi \) arrow.r M$。这里 $M$ 为实数。对非紧球对称空间，取这个沿半径的共同极限作为总读数的延拓规则。]

定义中没有使用 $D$、物质体积积分或时间守恒。存在性必须另证，否则全称量词可能空真。#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L45")[站点存在性]证明每个正距离都有可用布置。由#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DirectReadings.lean#L73")[站点等价]及式（20）、（23）、（30），每个合格值都等于同一 $m \( r \( xi \) \)$。因此

$ cal(R)_t \( M \) quad arrow.l.r.double quad M gt.eq 0 quad and quad E_t = M < oo . $

式中 $E_t$ 是第 12.3 节的扩充非负积分。#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L74")[实数读数定理]由极限唯一性得到上式。若 $E_t = + oo$，所有布置都发散至正无穷，无一给出实数。

== 13.3　端点项与测量条件
令作用量为 $cal(A)$，对变分族 $z_lambda$ 加上端点差 $F \( b \( z_lambda \) \) - F \( a \( z_lambda \) \)$。若两个端点在 $lambda = 0$ 邻域固定，附加项为常数，于是

$ frac(d, d lambda)\|_0 \[ cal(A) \( z_lambda \) + F \( b \( z_lambda \) \) - F \( a \( z_lambda \) \) \] = frac(d, d lambda)\|_0 cal(A) \( z_lambda \) . $

#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Conservation.lean#L24")[端点变分引理]还证明两侧具有同一给定导数的充要关系。在物理解和物理边界条件不变时，局部几何、质量标准体和仪器读数均不变。这里没有处理改变物理边界条件的变分，也没有用端点自由度来指定能量零点。
]

#pagebreak()

// 14　用称序总量恢复经标定的能量
#sheet(12.9pt,13.2pt,20.8pt)[
= 14　用称序总量恢复经标定的能量
在第 12 节的每个图上，令 $M = lim_(r arrow.r oo) m \( r \) in \[ 0 \, oo \]$。单调性给出极限。第 13.2 节已将它与局部仪器相联系。现在只使用空间曲率和体积来恢复这个值。定义加权通道

$ D_S^q \( s \) = s^(- 3) integral_Sigma q thin i_S \( s \, x \) thin d V_h . $

#statement[#strong[定理 4（由称序总量恢复质量）]　在第 12 节的星团类中，以下等式在扩充非负实数上成立。自旋符号在零质量区域以零连续延拓。]

#numberedeq("24")[$ M = lim_(r arrow.r oo) M_(upright(s p i n)) \( r \) = frac(3, 2 pi^2 G) integral_0^oo D_S^q \( s \) thin d s = frac(3, 2 sqrt(2) thin pi^2 G) lim_(s arrow.r oo) s D_O \( s \) . $]

最后一个极限还可将 $D_O$ 换成 $D = D_S + D_O$。具体地，令 $C_G = 3 \/ \( 2 sqrt(2) thin pi^2 G \)$，则

$ lim_(s arrow.r oo) C_G thin s D \( s \) = E = M . $

这一式只用未拆分的总强度。质量没有出现在式（18）的定义里。$D$ 无量纲，$s D$ 有长度量纲。由式（23）可知 $G$ 的量纲为长度除以质量，故恢复系数也给出正确的能量单位。

== 14.1　用称分量检验结合修正
由式（19）、（20）及 $A gt.eq 0$，对非负被积函数换序，得

$ integral_0^oo D_S^q \( s \) thin d s = pi / 4 integral_Sigma q A thin d V_h = frac(2 pi^2 G, 3) integral_0^oo m' \( r \) thin d r . $

去掉 $q$，同一系数所乘的量为 $E_(upright(p r o p))$。因此对有限系统，两种尺度积分的差给出结合能大小乘相同系数。这条路径使用了几何权重。下面证明的总强度极限无需在探测器中另设这个权重。

#strong[证明的次序。] #link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Operational.lean#L55")[四条读数的一致性]由#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalStation.lean#L113")[站点极限]、#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Tonelli.lean#L155")[加权积分]和#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Tonelli.lean#L208")[尺度极限]组成。有限质量与无界质量分别在第 14.2 节和第 15.1 节证明。至此只需逐个研究单个时刻，尚未比较不同时刻的能量。
]

#pagebreak()

// 14.2　有限质量情形的精确系数
#sheet(13.1pt,13.9pt,21.9pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 14.2　有限质量情形的精确系数
]
用与 Lean 一致的体积坐标 $x = r^3$。写 $mu \( x \) = m \( x^(1 \/ 3) \)$、$p = d mu \/ d x$、$k = sqrt(2) G s^2$、$W \( x \) = 1 \/ q$。于是 $1 lt.eq W lt.eq 1 \/ q_(*)$，$p gt.eq 0$，$A = 2 G p$，$B = sqrt(2) G \| mu \/ x - p \|$。由式（18），

$ s D_O \( s \) = frac(4 pi sqrt(2) G, 3) integral_0^oo W \( x \) frac(Phi \( k \( mu \( x \) \/ x - p \( x \) \) \), k) thin d x . $

设 $M < oo$。在有限区间积分再取端点极限，由中心条件和单调性得 $integral_0^oo p thin d x = M$。把核中的 $p$ 暂时去掉作为参考。因为 $0 lt.eq Phi lt.eq 1$ 且 $\| Phi' \| lt.eq 1$，两个被积函数之差的绝对值满足

$ frac(W \( x \), k) lr(|Phi \( k \( mu \/ x - p \) \) - Phi \( k mu \/ x \)|) lt.eq q_(*)^(- 1) min { 1 \/ k \, p \( x \) } . $

右边在每个 $x > 0$ 趋于零，由可积函数 $p \/ q_(*)$ 支配。故该修正的积分趋零。这一步在原坐标完成，无须假设密度在无穷远逐点单调。

再对参考核作换元 $x = k t$。对每个 $t > 0$，$mu \( k t \) arrow.r M$。有限质量给出 $G m \/ r arrow.r 0$，由式（22）得 $W \( k t \) arrow.r 1$。换元后的被积函数受 $q_(*)^(- 1) Phi \( M \/ t \)$ 支配，故

$ lim_(k arrow.r oo) integral_0^oo W \( k t \) Phi \( mu \( k t \) \/ t \) thin d t = integral_0^oo frac(M^2, t^2 + M^2) thin d t = frac(pi M, 2) . $

当 $M = 0$，整个剖面恒为零。乘回常数，得到 $lim s D_O = 2 sqrt(2) pi^2 G M \/ 3$。见#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Finite.lean#L191")[误差消失]、#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Finite.lean#L39")[核积分]与#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Finite.lean#L119")[参考极限]。

== 14.3　为何可以只测总量
在有限质量分支，由 $A gt.eq 0$、$q gt.eq q_(*)$ 和第 14.1 节可知 $A$ 对固有体积可积。逐点 $s^(- 2) Phi \( s^2 A \) arrow.r 0$，且由 $A \/ 2$ 支配，故 $s D_S \( s \) arrow.r 0$。#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Finite.lean#L164")[称分量消失]使总量与序分量的大尺度系数相同。若 $M$ 无界，只要证明 $s D_O \( s \) arrow.r oo$，加上非负称分量就保留这个极限。
]

#pagebreak()

// 15　无界质量、守恒与实数判据
#sheet(13.1pt,13.7pt,21.6pt)[
= 15　无界质量、守恒与实数判据
== 15.1　无界分支的积分下界
继续用 $x = r^3$、$k = sqrt(2) G s^2$ 和 $mu \, p \, W$。设 $mu$ 无界。由 $G m \/ r < 1 \/ 6$，对固定的 $k > 0$ 有 $k mu \( x \) \/ x arrow.r 0$。任给目标下界 $n > 0$，取 $b_0 = 2 \( n + 1 \)$ 和 $T = k b_0$。当 $k$ 足够大，$mu \( T \) gt.eq b_0$，于是 $T lt.eq k mu \( T \)$。由连续性，集合

$ { x gt.eq T : x lt.eq k mu \( x \) } $

非空、有界且闭，故有最大元，记其体积坐标为 $R$。对 $x > R$，令 $y = k \( mu \( x \) \/ x - p \( x \) \)$，$a = R \/ x$。于是 $y lt.eq 1$、$a gt.eq 0$，并且

$ Phi \( y \) gt.eq a y - a^2 / 2 . $

若 $y lt.eq 0$，右端非正。若 $0 lt.eq y lt.eq 1$，则 $Phi \( y \) gt.eq y^2 \/ 2$，配方即得不等式。这允许密度有尖峰，$y$ 无须始终为正。构造原函数

$ H \( x \) = frac(- R k mu \( x \) \/ x + R^2 \/ \( 2 x \), k) \, #h(2em) H' \( x \) = frac(a y - a^2 \/ 2, k) . $

由于 $W gt.eq 1$，第 14.2 节中的有序被积函数在 $x > R$ 上至少为 $H' \( x \)$。对有限区间 $\[ R \, b \]$ 积分，再令 $b arrow.r oo$。有 $H \( b \) arrow.r 0$，而 $R lt.eq k mu \( R \)$ 给出 $H \( R \) lt.eq - R \/ \( 2 k \)$。因此

$ integral_0^oo W \( x \) frac(Phi \( k \( mu \/ x - p \) \), k) thin d x gt.eq frac(R, 2 k) gt.eq frac(T, 2 k) = n + 1 . $

最后一步仅用 $R gt.eq T$。给定任意 $n$，这个下界对所有充分大的 $k$ 都有效。因此 $s D_O \( s \) arrow.r + oo$，定理 4 证毕。

#strong[形式化细节。] Lean 让 $T$ 随 $k$ 一起增大，无须估计最后一次过阈值的精确位置。#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Unbounded.lean#L78")[最后一个交点]与#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Unbounded.lean#L127")[积分下界]在有限区间上证明，#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Unbounded.lean#L152")[发散定理]用扩充非负积分取极限。这避免把不可积实函数的默认积分值误读为物理读数。
]

#pagebreak()

// 15.2　有限性、非零读数与空间分布
#sheet(13.1pt,13.7pt,21.6pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 15.2　有限性、非零读数与空间分布
]
由 $q_(*) < q lt.eq 1$ 和定理 4，不用任何外部边界条件即得

#numberedeq("25")[$ M < oo quad arrow.l.r.double quad integral_0^oo D_S \( s \) thin d s < oo quad arrow.l.r.double quad D_O \( s \) = O \( s^(- 1) \) quad \( s arrow.r oo \) . $]

由总量版本的式（24），上式也等价于 $D \( s \) = O \( s^(- 1) \)$。记这一尾部条件为 $cal(B) \( D \)$，即存在 $s_0 > 0$ 和有限的 $b$，对所有 $s gt.eq s_0$ 有 $s D \( s \) lt.eq b$。极限有限则最终有界，反之，若质量无界，第 15.1 节已证明放大后的读数趋于正无穷。见#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Operational.lean#L70")[有限性判据]。

#strong[不同尺度之间的约束。] 对 $0 < s lt.eq t$，由式（3）的单点关系先逐点比较，再对两个通道积分，得

$ s^3 D \( s \) lt.eq t^3 D \( t \) \, #h(2em) s D \( t \) lt.eq t D \( s \) . $

第一式来自 $Phi$ 在非负轴上单调。第二式来自 $Phi \( v \) \/ v^2 = 1 \/ \( 1 + v^2 \)$ 递减，$v = 0$ 时直接核对。一处读数为零则所有正尺度读数为零。由式（20）和非负连续密度，若某处 $epsilon.alt > 0$，则某个区间的 $A > 0$，故每个尺度都有正读数。反之，若处处 $epsilon.alt = 0$，规则中心给出 $m = 0$，式（21）使 $A = B = 0$。从而对任意指定 $s_(*) > 0$，

$ D \( s_(*) \) eq.not 0 med arrow.l.r.double med E > 0 med arrow.l.r.double med exists thin xi > 0 \, med epsilon.alt \( xi \) > 0 . $

右侧只判正号，容许无穷。#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/AcrossScales.lean#L50")[跨尺度约束]与#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ConservationTheorem.lean#L29")[可见性]均针对总量。

#strong[体积分布检验。] 令 $V \( b \) = "Vol" { x : B \( x \) > b }$，$z = s^(- 2)$。分层积分得

$ z / 2 V \( z \) lt.eq s D_O \( s \) = integral_0^oo frac(2 z t thin V \( z t \), \( 1 + t^2 \)^2) thin d t . $

若 $J_O < oo$，则 $b^(3 \/ 2) V \( b \) lt.eq J_O \/ kappa$ 控制大阈值端。若小阈值端的 $b V \( b \)$ 有界，就有全轴上界 $b V \( b \) lt.eq C$。代入右端，所得上界为 $C pi \/ 2$。反向用左端。故此时能量有限等价于 $limsup_(b arrow.b 0) b V \( b \) < oo$。见#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Superlevel.lean#L50")[超水平集判据]。
]

#pagebreak()

// 15.3　核心推论　从称序守恒到含引力能量守恒
#sheet(12.8pt,12.5pt,19.3pt)[
#metadata("energy") <energy>
#[#show heading.where(level:2):it=>firstsub(it.body)
== 15.3　核心推论　从称序守恒到含引力能量守恒
]
设 $T$ 为任意时刻集合，$t_0 in T$。每个 $t$ 提供一份符合第 12 节的度规与物质数据，共用 $G$ 和测量单位。每份数据在本身的图中满足零外挠曲率条件。允许比较不同的图，这种比较没有构造任意时变空间度规的四维解。

#statement[#strong[守恒推论。] 假设对任意 $t in T$ 和 $s > 0$，$D_t \( s \) = D_(t_0) \( s \)$。则所有仪器的扩充极限相同，$E_t = E_(t_0)$，且 $E_(t_0) + B_(upright(b i n d) \, t) = E_(upright(p r o p) \, t)$。存在唯一实数 $M$ 作为所有时刻的共同报告值，当且仅当 $cal(B) \( D_(t_0) \)$ 成立。对任意指定 $s_(*) > 0$，要使该实数严格为正，充要条件是再有 $D_(t_0) \( s_(*) \) eq.not 0$。]

#strong[证明。] 先在单个时刻从局部实验得到 $cal(R)_t$，再由定理 4 求尺度极限。此时第一次使用跨时刻的称序守恒，

#identity[$ E_t = lim_(s arrow.r oo) C_G s D_t \( s \) = lim_(s arrow.r oo) C_G s D_(t_0) \( s \) = E_(t_0) . $]

首末两个等号各自在一个时刻成立。中间等号只比较同一单位下两条曲率响应之和。无需每个分量分别守恒，也没有交换时间导数与无穷极限。实际上每个 $t$ 只需在充分大的尺度上与基准相同。见#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ConservedSignal.lean#L68")[原始平方范数证明]。

由第 15.2 节，基准有界条件等价于 $E_(t_0) < oo$。由第 13.2 节，仪器报告的实数必等于该值，且至少有一套仪器存在。非零判据给出正性。第 12.3 节保证此时两个积分皆有限，从而在每个时刻有

$ M = E_(upright(p r o p) \, t) - B_(upright(b i n d) \, t) = integral_(Sigma_t) epsilon.alt_t thin d V_t - integral_(Sigma_t) \( 1 - q_t \) epsilon.alt_t thin d V_t . $

受守恒律约束的是扣除结合能后的总读数。上述推理并未要求物质固有能量与结合能分别守恒。#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L58")[度规总定理]同时给出扩充与实数结论。#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteEnergy.lean#L66")[有限能量恒等式]确保减法有意义。

#strong[空间固定如何提供前提。] 在共同固有距离坐标中，固定 $r_t^2 = r_(t_0)^2$。正半径给出 $r_t = r_(t_0)$，导数唯一性给出 $q_t = q_(t_0)$。式（17）、（18）的空间曲率和体积均固定，故 $D_t = D_(t_0)$。#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L35")[静态推论]到此为止，未使用能量相等或钟速平稳。在固定空间的特殊情形下，式（20）也会直接固定球内质量。尺度推导的额外内容，是用可观测的总曲线辨认同一个量，并把守恒条件放宽到第 15.5 节的稀疏尺度。
]

#pagebreak()

// 15.4　只使用完整陀螺轨道的守恒检验
#sheet(13.1pt,13.9pt,21.9pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 15.4　只使用完整陀螺轨道的守恒检验
]
上一节允许在各半径使用潮汐仪器。现在假设空间固定，仅用每圈两个实测角定义读数。给定标准体标定的 $F$，在固有距离 $xi$ 处按第 13 节记录一圈，读作

$ ell \( xi \) = F #h(-1em) (r \( xi \) \, [frac(beta \( tau_(*) \), 2 pi)]^2) . $

#strong[非空性。] 称 $cal(G) \( M \)$ 成立，若至少有一种合格仪器和一组在所有充分大距离上完成的记录，且任何合格仪器、任何允许的取样与记录都给出 $ell \( xi \) arrow.r M$。在这一断言中没有写入 $m$、$epsilon.alt$、$D$ 或引力能量公式。

在固定的 $xi$ 上，空间固定给出相同的 $r \, q$，径向方程给出相同的 $a_1$。因而沿赤道圆轨道所需的联络系数对所有取样时刻相同。每份合法记录都化为第 13 节的常系数问题。反向，若 $m \( r \) > 0$，式（22）给出 $0 < v^2 < 1 \/ 4$，取正向速度及相应的 $Gamma$，令

$ phi \( tau \) = Gamma v tau \/ r \, #h(2em) beta \( tau \) = v q tau \/ r \, #h(2em) tau_(*) = 2 pi r \/ \( Gamma v \) . $

直接代回自由运动和平行移动方程，得到整圈记录。只要 $E > 0$，质量单调性就保证所有充分大半径处都有这样的记录。见#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/OrbitReadings.lean#L34")[联络不变]、#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/OrbitReadings.lean#L68")[轨道构造]与#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinLimit.lean#L45")[无穷远记录存在性]。

对每个 $M > 0$，于是有 $cal(G) \( M \) arrow.l.r.double forall t \, med cal(R)_t \( M \)$。右推左用到刚证明的非空性。左推右由同一组实际记录的极限唯一性和第 15.3 节得到。故

$ \( exists ! thin M > 0 \, med cal(G) \( M \) \) med arrow.l.r.double med cal(B) \( D_(t_0) \) med and med D_(t_0) \( s_(*) \) eq.not 0 . $

若尾部界失败，记录存在且全部发散。平直真空没有正向完整自由圆轨道。以上两种情形都不能报告正实数。见#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinLimit.lean#L90")[整圈陀螺定理]。

#strong[坐标时实现。] 对实时间与连续归一的中心钟，第 12.2 节给出相同的 $N \( xi \)$。从任一起点 $t_i$ 可取 $t \( tau \) = t_i + Gamma tau \/ N \( xi \)$，严格递增。#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/TimedOrbit.lean#L93")[坐标时定理]单独验证了该实现。
]

#pagebreak()

// 15.5　稀疏尺度与最优误差常数
#sheet(13.1pt,12.5pt,18.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 15.5　稀疏尺度与最优误差常数
]
不必在整个尺度轴上比较读数。任取正尺度序列 $s_n arrow.r oo$，记 $X_t \( n \) = s_n D_t \( s_n \)$。不要求等比取样或相邻尺度接近。比较时刻 $t$ 与基准 $t_0$，设对充分大的 $n$ 有

$ X_t \( n \) lt.eq X_(t_0) \( n \) + e_n \, #h(2em) X_(t_0) \( n \) lt.eq X_t \( n \) + e_n \, #h(2em) e_n arrow.r delta gt.eq 0 . $

这里 $e_n$ 非负，$delta$ 有限。若同时比较许多时刻，可对每个时刻分别给出误差序列。两条不等式在扩充非负实数上仍可使用。

#statement[#strong[采样推论。] 若 $delta = 0$，则 $E_t = E_(t_0)$。基准能量有限当且仅当 $X_(t_0) \( n \)$ 最终有有限上界。有此上界时，即使 $delta > 0$，两个能量也都有唯一的实数仪器读数，且]

$ \| E_t - E_(t_0) \| lt.eq C_G delta \, #h(2em) C_G = frac(3, 2 sqrt(2) thin pi^2 G) . $

#strong[证明。] 定理 4 给出任意这类序列上的 $C_G X_t \( n \) arrow.r E_t$。因 $C_G > 0$，若基准能量有限，基准序列最终有界。反之，有限上界传递到极限，故排除正无穷。将两条比较式分别乘 $C_G$ 并取极限，得

$ E_t lt.eq E_(t_0) + C_G delta \, #h(2em) E_(t_0) lt.eq E_t + C_G delta . $

零误差极限给出相等，包括同时无界的情形。基准有限时第一式已保证另一个能量有限，才可相减。结合第 15.2 节，若各时刻均有 $delta = 0$，基准序列最终有界且基准任一指定正尺度非零，就得到唯一正实数以及第 15.3 节的结合能公式。

#strong[逆向检验与最优性。] 若两次读数均有限，直接对两列收敛实数相减再取绝对值，得

$ lim_(n arrow.r oo) \| X_t \( n \) - X_(t_0) \( n \) \| = frac(\| E_t - E_(t_0) \|, C_G) . $

故能量相等当且仅当放大后的差沿一列这样的尺度趋零，此时沿每一列都趋零。取附录 A.1 的两份 Plummer 度规，令 $a = 16 G$ 与 $a = 32 G$。它们报告 1 和 2。取 $e_n = \| X_t \( n \) - X_(t_0) \( n \) \|$ 即有 $e_n arrow.r 1 \/ C_G$，故 $C_G$ 不能减小。仅测有限前缀尚未检验所需的极限条件。

Lean 分别核验了#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L98")[采样守恒]、#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L36")[有限性]、#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L78")[稳定性]、#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L155")[误差极限]和#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L185")[等号例]。
]

#pagebreak()

// 16　全尺度守恒可以推出多强的衰减
#sheet(12.8pt,12.6pt,19.9pt)[
= 16　全尺度守恒可以推出多强的衰减
设 $J = J_S + J_O < oo$，定义

$ T \( R \) = kappa integral_(r gt.eq R) \( \| A \|^(3 \/ 2) + B^(3 \/ 2) \) thin d V_h . $

有限性在本节是一个待检查的信息读数，下节给出满足它的显式解。由非负积分的尾部性质，$T \( R \) arrow.r 0$。对所有 $a gt.eq 0$、$s > 0$，有 $s^(- 3) Phi \( s^2 a \) lt.eq a^(3 \/ 2)$，故

#numberedeq("26")[$ sup_(s > 0) s^(- 3) integral_(r gt.eq R) \( i_S + i_O \) thin d V_h lt.eq T \( R \) \/ kappa arrow.r 0 . $]

== 16.1　从信息尾部估计紧致度
由式（21），$\| k_T \| lt.eq \| A \| + sqrt(2) thin B$。以共轭指数 $3 \/ 2$ 与 $3$ 应用赫尔德不等式得到

$ \| A \|^(3 \/ 2) + B^(3 \/ 2) gt.eq frac(\| k_T \|^(3 \/ 2), sqrt(1 + 2 sqrt(2))) . $

利用 $k_T = 2 G m \/ r^3$、外部 $m \( r \) gt.eq m \( R \)$ 以及 $q lt.eq 1$，沿径向积分可得

#numberedeq("27")[$ T \( R \) gt.eq frac(8 pi^2, 3 sqrt(1 + 2 sqrt(2))) (frac(G m \( R \), R))^(3 \/ 2) . $]

因此 $m \( R \) = o \( R \)$。引力紧致度、轨道速度和每圈进动均趋于零。一般不能进一步推出 $m \( R \) = O \( 1 \)$。时间守恒确保已知的有限信息保持有限，初始读数是否有限仍须检验。见#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Tail.lean#L178")[一致尾界]、#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Compactness.lean#L73")[紧致度衰减]与#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SignalTails.lean#L75")[逐时推论]。

== 16.2　换用另一种响应函数
若把 $Phi$ 换成可测非负函数 $L$，并有 $L \( v \) lt.eq C min \( v^p \, 1 \)$，其中 $p > 3 \/ 2$，对 $0 < nu < 2 p$ 仍有

$ integral_0^oo s^(3 - nu) D_(j \, L) \( s \) thin frac(d s, s) = 1 / 2 (integral_0^oo L \( v \) v^(- 1 - nu \/ 2) thin d v) integral_Sigma a_j^(nu \/ 2) thin d V_h . $

这里 $D_(j \, L)$ 表示式（18）使用 $L$ 后的结果。换元 $v = s^2 a_j$ 即证。对数尺度积分固定 $nu = 3$，普通尺度积分固定 $nu = 2$。二者在无限体积上对应不同的可积性要求。见#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Detectors.lean#L103")[尺度积分证明]。
]

#pagebreak()

// 17　正密度非紧反例与逐点衰减
#sheet(12.2pt,10pt,15pt)[
#metadata("examples") <examples>
= 17　正密度非紧反例与逐点衰减
#statement[#strong[命题 5（有限信息与无界质量共存）]　存在空间完备、中心规则、满足主导能量条件的星团，两个对数尺度积分均为有限正数且严格守恒，式（24）中的极限却为正无穷。]

取 $a > 0$，$x = r \/ a$、$Z = x^2 \/ \( 1 + x^2 \)$、$L = 1 + log \( 1 + x^2 \)$，$lambda = 1 \/ 16$。令

#numberedeq("28")[$ m \( r \) = frac(lambda a, G) thin frac(x Z, L) \, #h(2em) u_r = lambda Z \/ L \, #h(2em) frac(r m', m) = 3 - 2 Z \( 1 + 1 \/ L \) . $]

因 $L gt.eq 1 + Z$ 且 $0 < Z < 1$，$2 Z \( 1 + 1 \/ L \) lt.eq 2 Z \( 1 + 1 \/ \( 1 + Z \) \) < 3$。故 $m' > 0$ 且 $u_r < 1 \/ 6$。中心的无量纲质量为 $x^3$ 乘 $x^2$ 的光滑函数。按式（22）从中心积分即得正的钟速函数。因为 $q$ 有正下界且 $q lt.eq 1$，空间度规在面积半径坐标中介于欧氏度规和它的 $q_(*)^(- 2)$ 倍之间。比较分段光滑路径的长度即得内禀距离完备，包括非径向路径和中心。压力和能流满足第 12 节的条件。

远端 $r m' \/ m arrow.r 1$，式（21）表明 $A \, B$ 均与 $1 \/ \( r^2 L \)$ 同阶。式（19）的两个全尺度积分的尾部都由常数乘下式控制

$ integral_X^oo frac(d x, x \( log x \)^(3 \/ 2)) = 2 / sqrt(log X) \, #h(2em) X > 1 . $

但 $m \( r \) tilde.op r \/ \[ 32 G log \( r \/ a \) \] arrow.r oo$。此外 $d log N \/ d x = \( lambda \/ 2 \) thin d log L \/ d x + 2 u_r^2 \/ \[ x \( 1 - 2 u_r \) \]$，后一项可积。因此 $N tilde.op C L^(lambda \/ 2)$，常数缩放不能在无穷远归一化钟速。$square.stroked.tiny$

#strong[用同一仪器检验。] 由式（26）的被积函数界，$sup_(s > 0) D \( s \) lt.eq \( J_S + J_O \) \/ kappa < oo$。然而 $s D \( s \) arrow.r + oo$。将此度规与附录 A.1 的有限度规并列，对任意同一台合格陀螺，两者都能在充分大距离完成整圈，前者所有读数趋于无穷，后者趋于 $a \/ \( 16 G \)$。见#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/MetricExamples.lean#L99")[无界度规]、#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/CompleteSpace.lean#L39")[空间完备性]和#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinExamples.lean#L25")[同一陀螺的两次实验]。

#graphic("figures/tail.svg")[图 4　式（28）的质量和紧致度。横轴 h 为半径与尺度 a 之比的常用对数。质量增长的同时，紧致度趋于零。]
]

#pagebreak()

// 17.1　有限质量也不保证局部强度逐点趋零
#sheet(13.1pt,13.8pt,21.7pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 17.1　有限质量也不保证局部强度逐点趋零
]
上例表明，即使局部曲率衰减且对数积分有限，球内质量仍可无界。现在反过来问，有限质量能否保证逐点衰减。仍取 $lambda = 1 \/ 16$、$x = r \/ a$，写 $m = \( lambda a \/ G \) f \( x \)$。令 $P$ 是从 0 上升至 1 的光滑单调阶跃，过渡区为 $\( 0 \, 1 \)$，$P' \( 1 \/ 2 \) = 2$。具体表达式见第 20.3 节。

对 $j gt.eq 1$ 取 $R_j = 16^(j + 1)$，$d_j = 2^(- j)$，$h_j = d_j \/ R_j^2$。在过渡区 $\( 7 \, 8 \)$ 的初始剖面上增加一列互不重叠的窄层，

$ f \( x \) = P \( x - 7 \) + sum_(j gt.eq 1) d_j P \( \( x - R_j \) \/ h_j \) . $

和在任意有限区间局部有限，中心附近质量为零，且 $f lt.eq 2$。于是极限质量为 $2 lambda a \/ G$，并有 $G m \/ r < 1 \/ 6$。每层中点 $x_j = R_j + h_j \/ 2$ 处 $f' \( x_j \) = 2 R_j^2$。因 $x_j \/ R_j arrow.r 1$，式（21）给出

$ lim_j a^2 A \( x_j \) = frac(4 lambda, 3) = 1 / 12 \, #h(2em) lim_j a^2 B \( x_j \) = frac(2 sqrt(2) lambda, 3) = sqrt(2) / 24 . $

这里 $A \( x_j \)$ 表示无量纲半径为 $x_j$ 时的强度。在每个间隙取 $y_j = 9 R_j$，则 $A \( y_j \) = 0$，$a^2 B \( y_j \) = O \( y_j^(- 3) \)$。因此两个局部强度均没有无穷远极限。见#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpikesLimit.lean#L67")[两个子序列]及#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpikesLimit.lean#L83")[逐点极限反例]。

== 17.2　为什么积分尾部仍然变小
每层上 $f'$ 至多为常数乘 $R_j^2$，故两项 $a^2 A$ 和 $a^2 B$ 一致有界。该层固有体积为 $O \( a^3 R_j^2 h_j \) = O \( a^3 d_j \)$。由于 $sum_j d_j = 1$，各层对于两个对数积分的总贡献有限。间隙上的远区积分由 $integral_1^oo x^(- 5 \/ 2) thin d x$ 控制。故#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Spikes.lean#L106")[全尺度信息有限]。

这与式（26）相容。该式中先在远区积分，再对探测尺度取上确界。尖峰所在的总体积可以随外移而消失，而峰高保持正的下界。第 14.2 节所用的可积量是质量导数，正因如此，该节的恢复公式仍适用于这个剖面。
]

#pagebreak()

// 18　没有时间平移对称性的闭合宇宙
#sheet(13.1pt,13.7pt,21.6pt)[
= 18　没有时间平移对称性的闭合宇宙
取 $a > 0$，$0 lt.eq chi lt.eq pi$，$0 < delta lt.eq 1 \/ 4$。空间是紧致无边界的三球面，极坐标中的两极为规则点。考虑

#numberedeq("29")[$ d ell_4^2 = - N^2 d t^2 + a^2 \( d chi^2 + sin^2 chi thin d Omega^2 \) \, #h(2em) N = 1 + delta tanh \( t \/ a \) cos chi . $]

所有方向的空间度规固定。这仍不满足第 12 节的全局径向假设，因为 $q$ 在赤道为零并在南半球变为负数。具体有 $r = a sin chi$、$q = cos chi$、$A = a^(- 2)$、$B = 0$。因此

$ D_S \( s \) = 2 pi^2 a^3 s^(- 3) Phi \( s^2 \/ a^2 \) \, quad J_S = pi^3 \/ sqrt(2) \, quad D_O \( s \) = J_O = 0 . $

置 $C_0 = 1 \/ \( 8 pi G a^2 \)$。空间球面上 $nabla_i nabla_j N = - \( N - 1 \) h_(i j) \/ a^2$。代回场方程得到 $epsilon.alt = 3 C_0$，三个主压力均为 $p = C_0 \( - 3 + 2 \/ N \)$，能流为零。因 $3 \/ 4 lt.eq N lt.eq 5 \/ 4$，有 $\| p \| < epsilon.alt$。四维标量曲率为

$ R_4 = frac(12 - 6 \/ N, a^2) \, #h(2em) \( partial_t R_4 \)_(t = 0) = frac(6 delta cos chi, a^3) . $

在 $t = 0$，空间梯度处处为零。只要 $cos chi eq.not 0$，每个类时向量作用在 $R_4$ 上均给出非零导数，而 Killing 矢量必须保持标量曲率。因此不存在处处类时的 Killing 矢量。

#strong[直接检验 Killing 方程。] 另设一个 $C^2$ 解的时间、径向分量为 $F \, L$，固定两角。由 $chi chi \, t chi \, t t$ 三个分量分别得

$ L_chi = 0 \, #h(2em) a^2 L_t = N^2 F_chi \, #h(2em) N F_t + F N_t + L N_chi = 0 . $

在 $t = 0$，$F_chi$ 与 $chi$ 无关。第二式对 $t$ 求导，利用第三式给出的 $F_t = - \( delta \/ a \) cos chi thin F$ 及混合偏导交换，得 $cos chi thin F_chi + sin chi thin F$ 在初始切片也与 $chi$ 无关。再求一次空间导数得 $cos chi thin F = 0$。于是时间分量在初始切片的一个开子集上为零，场不可能处处类时。

#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/KillingEquation.lean#L68")[必要分量]由完整的四维 Killing 方程得到，未假定候选场具有球对称性。#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/KillingEquation.lean#L98")[直接排除证明]、#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Universe.lean#L30")[全局空间]与#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedMetric.lean#L74")[度规分量方程]分别核验几何与场方程。
]

#pagebreak()

// 18.1　无需外部驱动的物质实现
#sheet(13.2pt,14pt,22pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 18.1　无需外部驱动的物质实现
]
为检验式（29）的几何是否可由内部场支撑，令 $Y$ 取值于单位三球面，$X = g^(mu nu) partial_mu Y dot.op partial_nu Y$。选取约束物质拉氏量，$Lambda$ 为拉格朗日乘子，

$ cal(L) = - 3 C_0 + 1 / 2 Lambda \( 3 - a^2 X \) . $

把每个空间点映到单位球面的同名点，令 $Y$ 与时间无关。拉回的度规为 $h_(i j) \/ a^2$，所以 $X = 3 \/ a^2$，乘子方程成立。取 $Lambda = 2 C_0 \/ N$。由于 $N Lambda$ 为空间常数，$Y$ 的方程化为恒等映射的调和方程。在四维欧氏空间中嵌入单位球面，有 $Delta_h Y = - 3 Y \/ a^2$，向球面切空间的投影为零。

#strong[应力的核对。] 对逆度规变分，体积因子的变化为 $- 1 / 2 sqrt(\| g \|) thin g_(mu nu) delta g^(mu nu)$。在约束成立时得到

$ T_(mu nu) = a^2 Lambda thin partial_mu Y dot.op partial_nu Y - 3 C_0 g_(mu nu) . $

因 $Y$ 不含时间，$T \( n \, n \) = 3 C_0$，法向与空间之间的交叉分量为零。沿任一单位空间方向，主压力为 $Lambda - 3 C_0 = C_0 \( - 3 + 2 \/ N \)$。这恰好是第 18 节所需的所有应力分量。#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Matter.lean#L71")[内部物质方程]和#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Stress.lean#L77")[应力变分]对这一构造分别核验。

== 18.2　与整体标定问题的关系
本例给出一组自洽的约束场和度规。它的作用是检验逻辑相容性。这里没有证明扰动稳定性，也不主张该场就是现实的宇宙物质。

若只关心下一节的总能量唯一性，可以令 $delta = 0$，此时 $N = 1$。改取无约束的拉氏量 $cal(L) = - a^2 C_0 X$，同一映射给出 $epsilon.alt = 3 C_0$、$p = - C_0$。#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedCounterexample.lean#L67")[常钟速变体]依然有相同的空间曲率和信息曲线。由此可将两个问题分开检验。一个是空间固定是否强迫时间平移对称性，另一个是已有的仪器标准能否选出唯一的宇宙总计。
]

#pagebreak()

// 19　闭合空间的总能量延拓为何不唯一
#sheet(12.1pt,9.4pt,14pt)[
= 19　闭合空间的总能量延拓为何不唯一
没有外部自由圆轨道时，可用自由落体质点对测截面曲率。在一点选正交切向 $e_2 \, e_3$，取 $U_plus.minus = Gamma \( n plus.minus v e_2 \)$。记 $T \( U \) = R \( e_3 \, U \, e_3 \, U \)$，按相对加速度为负曲率乘初始间距的约定。由双线性和零外挠曲率，

#numberedeq("30")[$ k_T = 1 / v^2 (frac(T \( U_(+) \) + T \( U_(-) \), 2 Gamma^2) - T \( n \)) . $]

这样得到的 $r^3 k_T \/ \( 2 G \)$ 与式（23）在共同适用处一致。在式（29）的闭合宇宙中，

$ m \( chi \) = frac(a, 2 G) sin^3 chi . $

它在两个规则中心均为零，在赤道达到最大。对于第 12 节的全部非负密度星团，沿径向取 $sup m$ 和取总变差 $integral \| d m \|$ 均给出式（24）的 $M$。而对整个三维球面，

#numberedeq("31")[$ sup m = frac(a, 2 G) \, #h(2em) integral \| d m \| = a / G \, #h(2em) lim_(s arrow.r oo) s D_O \( s \) = 0 . $]

两种几何计数的任意凸组合在标准体上保持原值，在此宇宙上却给出一段严格正且有限的常数。作比较，纯物质固有能量为 $3 pi a \/ \( 4 G \)$。这些都是可以操作定义的量。要把其中某一个认定为宇宙的唯一物理总能量，还需说明哪项额外实验或动力学规律排除其余方案。

== 19.1　改用完整信息曲线是否足够
设 $V_(*) = lim_(s arrow.r oo) s^3 \( D_S + D_O \)$。由单调收敛，该极限等于两个通道各自非零集的体积之和。对第 12 节任一非空星团，充分大半径上 $m > 0$，故 $k_T > 0$，两通道至少一条非零。于是 $V_(*) = oo$。平直真空给出零。式（29）却有 $V_(*) = 2 pi^2 a^3$。

在式（24）的有序通道表达式上，仅当 $V_(*) < oo$ 时加上 $alpha V_(*)^(1 \/ 3) \/ G$。任取 $alpha > 0$ 都与所有星团仪器及真空零点一致，却给出不同的正有限值 $alpha \( 2 pi^2 \)^(1 \/ 3) a \/ G$。#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/CalibrationFreedom.lean#L26")[全曲线相容性]与#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/CalibrationFreedom.lean#L78")[非唯一性证明]说明所列条件不能挑出唯一的 $alpha$。

#graphic("figures/closed.svg")[图 5　从北极到南极，逐球质量、迄今的最大值与累计总变差在赤道后分离。为便于比较，纵轴统一乘以 G/a。]
]

#pagebreak()

// 20　守恒对能量符号和空间收敛的限制
#sheet(12.9pt,13.1pt,20.6pt)[
= 20　守恒对能量符号和空间收敛的限制
== 20.1　不规定物质符号时
取平直真空即有 $A = B = m = 0$，第 13 节的连续标定给出零值。非空的例子可在更广的应力模型中取 $m = - mu f \( r \)$，$mu > 0$，$f$ 光滑非减，在中心附近为零，在某个有限半径外为 1。取 $q^2 = 1 - 2 G m \/ r$，按式（22）第一式确定 $N$。场方程给出

$ epsilon.alt = frac(m', 4 pi r^2) \, #h(2em) p_r = 0 \, #h(2em) p_T = frac(epsilon.alt thin G m, 2 \( r - 2 G m \)) . $

这是无径向能流的光滑各向异性应力解。两种 $J$ 都有限且恒定，式（30）的外部潮汐标定却给出 $- mu$。它违反弱能量条件，不能由圆轨道上的普通粒子实现。排除此例需要对物质作出限制。见#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Boundaries.lean#L45")[平直真空]和#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Sign.lean#L135")[负质量应力解]。

== 20.2　平移不变的非紧系统
取时空度规 $- d t^2 + d z^2 + a^2 d Omega^2$，$z in bb(R)$。三个主截面曲率为 $a^(- 2) \, 0 \, 0$，故 $A = 1 \/ \( 3 a^2 \)$、$B = sqrt(2) \/ \( 3 a^2 \)$。爱因斯坦方程给 $epsilon.alt = C_0$、$p_z = - C_0$、$p_perp = 0$，其中 $C_0 = 1 \/ \( 8 pi G a^2 \)$。以角向恒等映射到单位二球面并取 $cal(L) = - a^2 C_0 X \/ 2$ 可实现此应力。系统空间完备，满足主导能量条件。

因为两个强度都为正常数，式（18）的两条曲线在每个正尺度均为正无穷。#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/RoundExamples.lean#L69")[完备圆柱]因此也不允许从几何静止推出信息的空间可积性。

任何由解内在构造并保持平移对称的局部标量都沿 $z$ 为常数。更一般地，设整个空间上的非负测度平移不变。将空间分成 $\[ n \, n + 1 \) times S^2$，$n in bb(Z)$。每块等值，可数可加性使总测度只能为零或无穷。故#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Matter.lean#L119")[这种计量]无法对所有静态系统给出非零有限总值。一般的非局部引力能量无需具有这种可加性。

#strong[反例的适用范围。] 第 17 节的非紧例即使要求非负物质、完备空间、两项 $J$ 有限且每个尺度的读数一致有界，也仍然没有实数仪器极限。负号例放宽了物质条件。圆柱例检验可数可加的总计规则。第 19 节的非唯一性例则在紧空间上成立。每个例子只排除与其前提对应的推论。
]

#pagebreak()

// 20.3　逐步扩大有限观测区域的程序
#sheet(12.8pt,12.4pt,19.7pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 20.3　逐步扩大有限观测区域的程序
]
#statement[#strong[命题 6]　若确定性程序在每一步只依赖某一有界区域的物理数据，且在第 13 节的全部标准体上收敛到正确质量，则存在一个光滑星团，其两个对数尺度积分都有限，但程序有趋向正无穷的输出子序列。区域大小可以依赖输入和步数。]

#strong[证明]　写 $m = \( lambda a \/ G \) f$，$lambda = 1 \/ 16$。令 $P \( t \) = 0$ 于 $t lt.eq 0$，$P \( t \) = 1$ 于 $t gt.eq 1$，中间取 $\[ 1 + exp \( 1 \/ t - 1 \/ \( 1 - t \) \) \]^(- 1)$。取 $R_j = 16^j$，任选 $e_j in { 0 \, 1 }$，令

$ f \( x \) = P \( x - 7 \) + sum_(j gt.eq 1) e_j P (frac(log \( x \/ R_j \), log 8)) . $

中心邻域取 $f = 0$。各层不重叠，$f = O \( 1 + log x \)$，$x f'$ 有界，$G m \/ r < 1 \/ 6$。由式（21）两种强度远端至多为常数乘 $\( 1 + log x \) \/ x^3$，故两项 $J$ 都有限。钟从中心归一，外层变化不改变任何内区数据。

逐步选定序列。在第 $k$ 轮先添加足够多的 1，余项暂取零，使标准体质量大于 $2 k lambda a \/ G$。按收敛性，可选一个更晚步骤使输出大于 $k lambda a \/ G$。把已定前缀延长至覆盖这一步全部观测区域，并保留所有已加的 1。今后只改变更远的层。最终解保留每个被选步骤的读数，故上极限无穷。$square.stroked.tiny$

== 20.4　Lean 中的局部性与选择论证
在二进序列空间上令 $A_i \( e \)$ 表示第 $i$ 步输出。局部性指对每个 $e \, i$，都有一个有限半径，使所有在该球内物理数据完全相同的输入给出同一输出。在上述剖面族上，足够长的相同前缀保证这一点。用固定的正质量单位记读数，定义

$ U_k = { e : exists thin i > k \, med A_i \( e \) > k } . $

局部性使 $U_k$ 开。任意有限前缀都可续接为质量超过 $k$ 的有限支集标准体。由正确性，该延拓属于 $U_k$，所以 $U_k$ 稠密。由贝尔纲定理，所有 $U_k$ 有共同元素。选取越来越晚的达标步骤，便得到趋于正无穷的子序列。见#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalData.lean#L125")[标准体续接]、#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteObserver.lean#L73")[对角选择]及#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteObserver.lean#L87")[命题 6 的证明]。

两种证明均让光滑性、有限信息和无界输出落在同一个解上。这一结论允许程序在物质有界的标准体上表现良好。它排除了给所有更广的输入都报告有限极限的保证。第 15.5 节的采样定理需要整个无穷序列，并不提供这种保证。
]

#pagebreak()

// 21　结论与可检验的边界
#sheet(12.8pt,12.8pt,20.2pt)[
= 21　结论与可检验的边界
== 21.1　什么是称序守恒的实质
称序守恒有两个逻辑层次。式（1）的第一个等式是任意正交投影满足的恒等式。动力学结论需要独立证明信号的范数随物理过程保持不变。作为逆向检验，定理 2 给出一个特定的响应族和一个精确参数区间，使三个输入各自的总量不变足以判定同维完全正保迹映射为幺正共轭。式（12）进一步给出有限精度下的保证。这些结论不要求预先指定时间平移群。

单纯保持空间固定与保持四维时空的全部度规分量不同。前者使式（18）中的信息逐尺度固定，允许利用式（24）证明有限质量的严格守恒。后者在式（29）中并不成立。

== 21.2　守恒、有限、正性与唯一性须分别检验
对第 12 节的星团，能量单位来自弱场惯性标准，符号取决于实际物质和轨道条件。式（25）给出有限性的必要且充分条件。式（28）说明，即使两个全尺度信息积分均有限、严格为正且守恒，质量也可无界。式（31）显示，满足同一套标准体实验的不同宇宙计数可以彼此不等。

因而，仅从结构信息的时间守恒，无法推出任意静态孤立系统必有唯一、有限且严格为正的包含引力的总能量。这为引入额外的、可检验的物理原理留出了空间。任何这样的原理都需要说明它在正密度非紧反例上测量什么，并给出区分无边界宇宙不同延拓的方法。

== 21.3　怎样审查从信息到能量的推理
一是分别定义量。曲率响应给出 $D_t$，局部轨道或潮汐实验定义 $cal(R)_t$，物质与几何积分给出 $E_t$。二是在一个时刻证明对应关系。弱场标准体校准局部仪器，场方程与尺度极限把独立读数联系起来。三是使用跨时刻的守恒条件。只有这一步才比较 $D_t$ 与 $D_(t_0)$。四是用有界性和非零检验把扩充结论转成唯一的正实数。

若只测到有限个尺度，第 15.5 节的误差界不能直接作为有限样本置信区间。该界的前提是沿一列无界尺度的误差控制。若改换物质模型、去掉球对称或改变整体延拓规则，必须重新证明局部标定与尺度极限的一致性。守恒律本身无法代替这一步。

附录 D 进一步指出，静态相似星团的能量可以按尺寸成比例，实际膨胀还涉及速度、压力和能流。仅有称序守恒，无法选出普遍的能量与尺度关系。
]

#pagebreak()

// 21.4　定理 2 的另一条矩阵证明
#sheet(13pt,13pt,19.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 21.4　定理 2 的另一条矩阵证明
]
第 5 节使用主序和等距扩张。形式化还提供一条直接处理任意有限 Kraus 族的证明。最大混合态测试已推出通道保单位。对 $Z_a = cal(E) \( X \) K_a - K_a X$ 展开求和，得

#numberedeq("32")[$ sum_a Z_a Z_a^dagger = cal(E) \( X X^dagger \) - cal(E) \( X \) cal(E) \( X \)^dagger . $]

对 $X = D \, P_(+)$，式（8）已给出输入与输出等谱，特别是纯度相等。保迹性使右端的迹为零。左端的迹是非负平方和，故逐项 $Z_a = 0$。对这两个自伴输入取伴随并联立可知，每个 $K_a^dagger K_b$ 都与 $D$ 和 $P_(+)$ 对易。

与简单谱的 $D$ 对易迫使矩阵为对角形。再要求与 $P_(+)$ 对易，由于其所有条目都等于 $1 \/ d$，各对角元必须相等。故每个 $K_a^dagger K_b$ 都是标量矩阵。选一个非零 $K_a$，则 $K_a^dagger K_a = lambda I$ 且 $lambda > 0$，除以 $sqrt(lambda)$ 得幺正矩阵。其余 $K_b$ 都是它的标量倍数，保迹性给出同一幺正共轭。见#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L101")[式（32）]、#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L124")[交织关系]和#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L158")[对易子代数证明]。

== 21.5　形式证明与物理解读的边界
量子证明从算子和希尔伯特基条件或有限复矩阵开始。对有限通道，Lean 从线性、完全正性及保迹性出发，将通道作用于未归一化最大纠缠态的一侧，分解得到的正矩阵并#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L63")[构造 Kraus 表示]。#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/ExtensionProof.lean#L72")[等距扩张证明]与#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L751")[矩阵证明]给出两条可追查的推导。稳定性部分包含有限辅助系统上的迹范数估计和对辅助维数取上确界的步骤。

引力证明的输入为第 12 节的度规函数、局部正则性、物质限制和场方程分量。程序核验标架微分、坐标换元、非负积分、极限、局部测量方程以及反例。物理模型的选择、仪器规则的经验合理性和是否把径向共同极限称为总能量，仍要由物理解释和实验决定。

内核检查给出的是各声明在其显式前提下的逻辑有效性。源码依赖审计可发现指定的禁用依赖。它不能单凭名称或调用图判定两个物理概念是否等价。附录 B、C 给出审查入口与复验记录。
]

#pagebreak()

// 附录 A　数值复算与解析极限
#sheet(12.2pt,9pt,13.5pt)[
= 附录 A　数值复算与解析极限
== A.1　有限星团
取 $x = r \/ a$，$lambda = 1 \/ 16$，$M = lambda a \/ G$，$m \( r \) = M x^3 \/ \( 1 + x^2 \)^(3 \/ 2)$。这个剖面从中心延伸至无穷，$m \( r \) arrow.r M$。代入式（21），得

$ a^2 A = frac(2 lambda, \( 1 + x^2 \)^(5 \/ 2)) \, #h(2em) a^2 B = frac(sqrt(2) lambda x^2, \( 1 + x^2 \)^(5 \/ 2)) . $

令 $C = 3 \/ \( 2 sqrt(2) pi^2 G \)$。在有限尺度 $s$ 上分别用 $C s D_O \( s \)$ 和 $C s \[ D_S \( s \) + D_O \( s \) \]$ 估计质量。下表以给定模型的 $M$ 为单位。计算直接积分式（18），未使用式（24）的极限值替代读数。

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
将第 9.2 节的 $z_t$ 代入式（9）。由于 $z_t^2 \/ t^2 arrow.r 1 \/ 8$，仅在临界参数处二次项的系数消失。在参数 $c$ 下，用 $epsilon.alt_u \( c \, t \)$ 表示同一通道读数差的绝对值，有

$ lim_(t arrow.b 0) frac(epsilon.alt_u \( 1 \, t \), t^2) = 4 / 125 \, #h(2em) lim_(t arrow.b 0) frac(epsilon.alt_u \( 4 \/ 3 \, t \), t^4) = 9 / 512 . $

程序对有理化后的表达式直接求极限，避免用两个接近的浮点数相减来判定误差的阶。
]

#pagebreak()

// 附录 B　从论文定位 Lean 证明
#sheet(12.2pt,11pt,16pt,td:true)[
#metadata("proofs") <proofs>
= 附录 B　从论文定位 Lean 证明
下表中的名称是可点击的声明名后缀。链接固定到本版证明提交 \[21\] 的具体行。完整名称以 `SymmetryOrder.` 开头。#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/PROOFS.md")[逐项对照表]还列出各编号公式、辅助命题和反例的证明。

#figure(
  align(center)[#table(
    columns: (0.61fr,1.76fr,2.32fr),
    align: (left,left,left),
    table.header([位置], [待核对的结论], [Lean 声明],),

    [2--3], [投影与量子信号], [#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/HaarSignal.lean#L69")[Density.HS.haar\_signal]],
    [4--6], [三态判据], [#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L107")[Kraus.theorem2]],
    [7--9], [钻石范数界], [#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L114")[Kraus.theorem3]],
    [11--12], [度规到爱因斯坦张量], [#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/MetricCurvature.lean#L103")[MetricChart.einstein\_eq]],
    [13.1], [标准体定标], [#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Experiment.lean#L151")[Apparatus.measured]],
    [13.2], [仪器极限的实数判据], [#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L74")[EinsteinInput.station\_value]],
    [14--15.1], [四条读数一致], [#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Operational.lean#L55")[Data.theorem4]],
    [15.3], [空间固定推出称序守恒], [#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L35")[EinsteinInput.static\_law]],
    [15.3], [含引力总能量守恒], [#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L58")[EinsteinInput.gravitational\_energy]],
    [15.4], [只用完整陀螺轨道], [#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinLimit.lean#L90")[EinsteinInput.gyroscope\_energy]],
    [15.4], [中心钟与坐标时间], [#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/TimedOrbit.lean#L93")[EinsteinInput.timed\_limit]],
    [15.5], [稀疏尺度守恒], [#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L98")[EinsteinInput.sampled\_energy]],
    [15.5], [最优误差常数], [#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L185")[EinsteinInput.sampled\_sharp]],
    [17, A.1], [有限与发散的轨道读数], [#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinExamples.lean#L25")[Radial.spin\_examples]],
    [18--19], [闭合无边界反例], [#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/KillingEquation.lean#L110")[World.full\_counterexample]],
    [20], [有限性、正性与唯一性], [#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/EnergyObstructions.lean#L85")[Radial.energy\_obstructions]],
    [20.3], [有限区域程序], [#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteObserver.lean#L87")[Stream.finite\_observer]],
  )]
  , kind: table
  )

== B.1　引力证明的依赖顺序
先读静态推论，再读度规总定理。前者只把空间几何固定传递给信号。后者以信号守恒为输入，经逐时刻的尺度极限证明能量相等。其 #link("https://github.com/beiyu252/papers/blob/a2cd3cb77ee68ca0f6d70cd8841af831aeb95deb/symmetry-order/verification/PATHS.txt#L136")[20 条受检路径]包括从度规求导、场方程、仪器、无界积分下界到有限结合修正的依赖。

整圈陀螺定理另查 #link("https://github.com/beiyu252/papers/blob/a2cd3cb77ee68ca0f6d70cd8841af831aeb95deb/symmetry-order/verification/PATHS.txt#L82")[18 条路径]，允许的记录从自旋分量的微分方程开始。采样定理查 #link("https://github.com/beiyu252/papers/blob/a2cd3cb77ee68ca0f6d70cd8841af831aeb95deb/symmetry-order/verification/PATHS.txt#L53")[13 条路径]，直接依赖逐时刻的极限。它没有调用逐尺度严格守恒的度规总定理。复验命令见附录 C。

另设依赖排除检查。若 `conserved` 直接或间接引用 `energy`、`reports` 或 `tailBound`，审计即失败。这有助于发现把结论写进前提的改动。定义的物理解释仍须单独审查。
]

#pagebreak()

// B.2　守恒前提与极限唯一性的 Lean 证明
#sheet(12.45pt,9.2pt,10.4pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.2　守恒前提与极限唯一性的 Lean 证明
]
下列代码与下一页均摘自 \[21\]，保留原模块中的变量和记号。第一段定义守恒条件，并把度规中的两通道之和转写为径向测量数据。这里 `S` 是度规数据族。`conserved` 只比较信号，没有引用总能量或尾部界。

#leanfrag[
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
]

空间固定时，以下证明把角向度规系数的相等传递到信号。这是向下一页提供前提的一种途径。

#leanfrag[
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
]

在径向数据层，`D` 指数据族，`signalNorm` 是未拆分信号的积分平方范数。`=ᶠ[atTop]` 表示对所有充分大的尺度相等。下段在两次 `signal_recovery` 之间使用极限唯一性。

#leanfrag[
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
]

这里的 `he` 是由极限证明得出的局部结论。最后三行用它传递能量平衡式，并由 `assigned_iff` 得到唯一扩充值。不同代码段保留各自的命名空间上下文，复验时编译完整模块。
]

#pagebreak()

// B.3　度规总定理的完整 Lean 陈述与证明
#sheet(12.6pt,10.2pt,13.4pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.3　度规总定理的完整 Lean 陈述与证明
]
以下为 `GravitationalEnergy.lean` 第 58 至 93 行。变量约定见上一页。`h` 是称序守恒。度规、物质和场方程条件由 `EinsteinInput` 给出。

#leanfrag[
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
]

六项结论依次给出守恒与结合修正、站点存在性和共同极限、实数存在唯一性、正实数判据、非零与物质的对应、有限时的实数减法及恢复极限。`obtain` 一行调用径向守恒定理，余下步骤用已经证明的换元关系返回原度规坐标。

#strong[如何阅读类型转换。] `ENNReal.ofReal` 把非负实数读数嵌入扩充非负实数。在最后一个合取项中，`inertia ≠ ∞` 和 `binding ≠ ∞` 同时成立，才有物理上有意义的 `toReal` 减法。把无穷直接送入 `toReal` 会得到约定值零，不能据此宣称系统能量为零。
]

#pagebreak()

// 附录 C　机器验证结果与复验方法
#sheet(12.4pt,10.2pt,16.7pt,td:true)[
= 附录 C　机器验证结果与复验方法
== C.1　重验记录
证明版本为 #link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder.lean")[f26c67e8dea9]。本版使用 Lean 4.24.0、锁定的 Mathlib、Python 3.12.16、SymPy 1.14.0 与 mpmath 1.3.0 \[19--21\]。下表汇总#link("https://github.com/beiyu252/papers/blob/a2cd3cb77ee68ca0f6d70cd8841af831aeb95deb/symmetry-order/verification/RESULTS.txt")[本次运行记录]。

#figure(
  align(center)[#table(
    columns: (1.04fr,2.53fr),
    align: (left,left),
    table.header([检验], [运行结果],),

    [Lean 编译与内核重验], [177 个模块，4,545 条声明，含 3,474 个定理常量],
    [传递公理], [仅 `propext`、`Classical.choice`、`Quot.sound`],
    [证明依赖], [41 个入口，332 条路径，38 组依赖排除检查],
    [论文对照], [173 项，32 个编号公式，562 个不同的证明引用],
    [代数与数值], [30 组，181 个精确标量残差，56 项断言，21 次数值比较],
    [附录 D 两次独立复算], [11 组、90 项精确残差，另 9 组、80 项精确残差],
  )]
  , kind: table
  )

内核在只导入外部依赖的环境重验项目声明，含生成的辅助定理。一条与上游完全相同的定理换名后重验。自加公理、未完成证明及不安全或部分定义都会使检查失败。

核验器逐一比对引用的模块、声明名与行号。两版的编号、公式、证明链接、附录 A 的九个印刷值和附录 B 的四段源码均已核对。自动比对不能判定译文语义等价。附录 D 的#link("https://github.com/beiyu252/papers/blob/a2cd3cb77ee68ca0f6d70cd8841af831aeb95deb/symmetry-order/verification/REVIEW.txt")[原问题复查]与#link("https://github.com/beiyu252/papers/blob/a2cd3cb77ee68ca0f6d70cd8841af831aeb95deb/symmetry-order/verification/MOVING.txt")[运动度规复算]分开计数，符号计算不代替极限定理的证明。

#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/Applications.lean")[九个库外调用]检验静态正实数读数及结合能、稀疏判据、无界反例、相似制备、闭合切片、径向端守恒、伸缩速度及零质量与正质量实例。另有 30 项#link("https://github.com/beiyu252/papers/blob/a2cd3cb77ee68ca0f6d70cd8841af831aeb95deb/symmetry-order/verification/TESTS.txt")[回归测试]通过，含故意错置的公式、链接和数值，以及应被拒绝的公理、未证结论与不安全定义。

== C.2　如何复验
准备 Git、elan 与 Python 3.10 或以上版本。在仓库的 `symmetry-order/verification` 目录运行以下命令。首次运行需要下载固定版本的依赖。

#commands[
```sh
python -m pip install -r requirements.txt
python check_lean.py --fetch
python verify.py --check-files --lean
python check_lean.py --trace
```
]

最后一行输出度规总定理的依赖路径。在 `--trace` 后加 `Radial.EinsteinInput.gyroscope_energy` 或 `Radial.EinsteinInput.sampled_energy` 可分别追查整圈和稀疏采样证明。完整复验的结束标志为 `AUDIT OK` 与 `Lean: passed.`。仅运行 `verify.py` 时不启动 Lean。
]

#pagebreak()

// 附录 D　可测的称序量与系统尺寸
#sheet(13.15pt,13.4pt,21.7pt)[
#metadata("size") <size>
= 附录 D　可测的称序量与系统尺寸
== D.1　用同一种物理量测两项
取有限维密度矩阵，令 $c = 0$。在同一时刻独立制备两份状态 $rho$。交换算符 $W$ 将 $v ⊗ w$ 送到 $w ⊗ v$。它自伴且平方为恒等，测量结果为 $+ 1$ 或 $- 1$。在乘积基中逐项求迹得 \[22\]

$ "Tr" \[ W \( A ⊗ B \) \] = sum_(i \, j) A_(j i) B_(i j) = "Tr" \( A B \) . $

固定一个能实施的有限群幺正表示 $U_g$，群平均记为 $P$。第一次直接测交换。第二次在每轮随机等概率选取 $g$，只旋转第二份，再测交换。两次的期望分别为

$ w_0 = "Tr" rho^2 \, #h(2em) w_G = frac(1, \| G \|) sum_(g in G) "Tr" \[ W \( rho ⊗ U_g rho U_g^dagger \) \] . $

这里 $G$ 只在本段表示群。因 $P$ 是希尔伯特--施密特正交投影，$w_G = "Tr" \[ rho thin P \( rho \) \] = "Tr" \[ \( P rho \)^2 \]$，故 $S = w_G$，$O = w_0 - w_G$。后者由统计量做差得到，无需制备带负本征值的余项。见#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L30")[交换算符]、#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L38")[迹公式]与#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L67")[两种制备]。

在闭合幺正演化下，纯度保持，分量可以互相转化。这里的序表示偏离指定对称性的强度。要度量结晶或热力学有序，须另证与相应序参量的关系。将两项除以总量使和恒为一会失去动力学检验能力。

例如对一个量子比特只平均恒等与相位翻转。对角纯态的读数是 $\( S \, O \) = \( 1 \, 0 \)$。等幅纯叠加态的平均为最大混合态，读数是 $\( 1 \/ 2 \, 1 \/ 2 \)$。总量相同，两项都变了。这个例子也说明固定所选群是实验的一部分。

#strong[从守恒到可重建性。] 对状态集上的读数 $I$ 与目标量 $E$，若要求任意两状态同读数就同能量，充要条件是实际取值域上存在 $F$ 使 $E = F compose I$。逐个读数选取代表状态。等读数必等能量使函数值不依赖代表，反向代入即得。第 10.2 节的不同能级说明纯度不满足此要求。该#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L93")[判据]检验信息是否足够。它不排除真实轨道受到额外动力学约束。
]

#pagebreak()

// D.2　探测长度与物体尺寸
#sheet(13.25pt,14.05pt,22.6pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== D.2　探测长度与物体尺寸
]
保持物理单位和牛顿常数 $G$ 不变。第 12 节星团的探测长度为 $s$。另用独立测量的 $L$ 表示物体的特征尺寸，例如质量剖面的长度参数。写 $C_G = 3 \/ \( 2 sqrt(2) thin pi^2 G \)$，$F \( u \) = D \( L u \)$。式（24）换元给出

$ E / L = C_G lim_(u arrow.r oo) u F \( u \) . $

#strong[两套制备的判据。] 设能量 $E_1 \, E_0$ 均有有限仪器读数。取任意 $u_n arrow.r oo$。对两个极限相减得

$ lim_(n arrow.r oo) u_n \[ F_1 \( u_n \) - F_0 \( u_n \) \] = 1 / C_G (E_1 / L_1 - E_0 / L_0) . $

因此左侧趋零是两者能量按尺寸成比例的充要条件。剖面在小尺度可以完全不同。见#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L31")[扩展极限]与#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L92")[比例判据]。

同样，若从某项起左侧序列的绝对值不超过 $delta$，则每单位长度能量之差的绝对值不超过 $C_G delta$。读数差本身趋零还不够，因为两条不同有限能量的尾部本来就都趋于零。比较前必须乘相对探测长度。

若 $D_1 \( lambda s \) = D_0 \( s \)$ 在充分大的 $s$ 成立，$lambda > 0$，则即使只知道基准仪器的读数，也有

$ E_1 = lambda E_0 . $

这是把同一极限沿伸缩后的自变量求值。若同一物理长度上的曲线尾部也相等，且 $0 < E_0 < oo$，就有 $lambda = 1$。见#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L48")[伸缩公式]、#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L58")[仪器读数]与#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L64")[刚性结论]。

例如，同一无量纲星团剖面取两种长度，空间度规乘 $lambda^2$，体积元乘 $lambda^3$，曲率强度乘 $lambda^(- 2)$。代入式（18）、（19），两条曲线各自横向伸缩，两个对数积分分别不变。附录 A.1 的 $E = a \/ \( 16 G \)$ 随 $a$ 加倍。#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L114")[这项比较]不能解释成同一物体的膨胀过程。下面对运动度规重新计算。
]

#pagebreak()

// D.3　运动空间中的曲率和膨胀项
#sheet(13.25pt,14.05pt,22.6pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== D.3　运动空间中的曲率和膨胀项
]
以下另取一族球对称度规。令 $N \, X \, Y$ 是时间的正函数，$f = f \( x \) > 0$。在规则坐标片上取所需的两阶导数，令宇宙学常数为零。面积半径为 $R = Y f$。

$ d ell_4^2 = - N^2 d t^2 + X^2 d x^2 + R^2 d Omega^2 \, #h(2em) dot(F) = N^(- 1) partial_t F \, quad F' = X^(- 1) partial_x F . $

这里点表示随体固有时间导数，撇表示固有径向导数。定义纵向和角向膨胀率 $H_parallel = dot(X) \/ X$、$H = dot(Y) \/ Y$，以及 $h = R' \/ R$。空间切片的切向与径向截面曲率分别为

$ K_t = frac(1 - \( R' \)^2, R^2) \, #h(2em) K_r = - R'' / R . $

沿时间、径向和两角向把坐标基分别除以 $N \, X \, R \, R sin theta$。由对易子、无挠性和度规相容性求得唯一联络。对切向平面和含径向的空间平面，四维截面项分别为 $K_t + H^2$ 与 $K_r + H_parallel H$。因此只有内禀曲率读数时，动力学信息可能缺失。

在此正交标架中，令 $alpha = dot.double(X) \/ X$、$beta = dot.double(Y) \/ Y$。对曲率张量收缩得到下列协变分量，其余独立分量为零。

$ G_00 & = K_t + 2 K_r + 2 H_parallel H + H^2 \,\ G_01 & = 2 \( H_parallel - H \) h \,\ G_11 & = - K_t - H^2 - 2 beta \,\ G_22 & = G_33 = - K_r - H_parallel H - alpha - beta . $

例如时间分量中，里奇张量给出 $- alpha - 2 beta$，标量曲率的一半补回 $alpha + 2 beta$。剩余的内禀项和膨胀项共同决定密度。可用这一消去关系检查收缩时的号差。

从#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Separated.lean#L93")[归一化]、#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Separated.lean#L129")[联络唯一性]和#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Separated.lean#L214")[逐项微分]可追至#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Evolving.lean#L102")[截面曲率]与#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Separated.lean#L238")[场张量]。这一步不假设时间平移对称性，也没有把第 12 节只适用于固定空间的公式移到运动切片上。
]

#pagebreak()

// D.4　由局部响应恢复球内质量
#sheet(13.25pt,14.05pt,22.6pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== D.4　由局部响应恢复球内质量
]
记 $U = dot(R) = H R$，$Q = R'$。用球对称中的米斯纳--夏普质量 \[12, 13\] 作为比较量，代入面积半径梯度的模方得

$ m = frac(R, 2 G) \( 1 + U^2 - Q^2 \) = frac(R^3, 2 G) \( K_t + H^2 \) . $

这是给定球面的几何量。其定义独立于作用量端点项。固定空间时膨胀项为零。运动时即使已知道内禀曲率，仍要获得角向膨胀率的大小。见#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L33")[两个方向导数]和#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L50")[球质量分解]。

在空间积分以前，取式（18）的两个局部响应 $w_S \, w_O$。令 $macron(K) = \( K_t + 2 K_r \) \/ 3$。固定正探测长度 $s$，将 $phi.alt \( z \) = z^2 \/ \( 1 + z^2 \)$ 反演为

$ b_s \( w \) = 1 / s^2 sqrt(frac(w, 1 - w)) \, #h(2em) b_s \( w_S \) = \| macron(K) \| \, quad b_s \( w_O \) = sqrt(2) / 3 \| K_t - K_r \| . $

第二式来自三个主值的均方偏差。另记 $sigma$ 和 $tau$ 为 $macron(K)$ 和 $K_t - K_r$ 的符号，零点取正。由两个线性组合解出

$ K_t = sigma b_s \( w_S \) + sqrt(2) thin tau b_s \( w_O \) . $

代入球质量式即可在这个球面上恢复 $m$。见#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L31")[反演]、#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L49")[切向曲率]与#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L80")[局部恢复定理]。此处需要两项、符号与运动数据，所用信息多于空间积分后的称序总和。

在强度有限时，响应严格小于一，分母有定义。接近饱和时该反演可能放大测量误差。第 15.5 节的误差定理针对积分曲线的大尺度尾部，在这里不能充当局部反演的噪声界。

#strong[符号缺失的检验。] 以同一曲率单位计，取 $\( K_t \, K_r \) = \( 5 \, 2 \)$ 或 $\( 1 \, 4 \)$。两者均值都为 $3$，偏差强度都为 $sqrt(2)$，每个探测长度上两项读数都相同，但切向曲率不同。这是#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L64")[点上的代数反例]，没有声称两组值都满足第 12 节的全部整体条件。
]

#pagebreak()

// D.5　何时球面平衡可以延伸到总量
#sheet(13.25pt,14.05pt,22.6pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== D.5　何时球面平衡可以延伸到总量
]
取径向正交基矢指向外方。记 $p = T_11$，$j = T_01$，故外向能流密度为 $- j$。固定随体坐标 $x$，有 $dot(U) = beta R$、$dot(Q) = \( H - H_parallel \) Q$。对 D.4 的几何质量直接求导，再代入两项爱因斯坦方程，得

$ dot(m) = frac(R^2, 2 G) \( - U G_11 + Q G_01 \) = 4 pi R^2 \( - p U + j Q \) . $

当 $j = 0$ 时，$d m = - p thin 4 pi R^2 d R$。右端涉及面积半径变化。$4 pi R^2 d R$ 通常不同于弯曲切片的固有体积变化。见#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L86")[几何求导]、#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L99")[通量项]与#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L109")[压力功]。

#strong[径向端判据。] 选定用 $x arrow.r oo$ 的球质量极限定义总量的径向端。设对足够大的每个 $x$，两时刻间度规规则、上述场方程成立、下列被积函数在时间区间上可积。直接在有限球上积分得

$ W_x = integral_(t_0)^(t_1) 4 pi R^2 N \( - p U + j Q \) thin d t = m \( t_1 \, x \) - m \( t_0 \, x \) . $

给定有限初值 $m \( t_0 \, x \) arrow.r E_0$，则对于每个实数 $E_1$，

$ m \( t_1 \, x \) arrow.r E_1 quad arrow.l.r.double quad W_x arrow.r E_1 - E_0 . $

特别地，严格守恒等价于 $W_x arrow.r 0$。证明只作极限加减。无需交换时间微分与无穷远极限。D.4 的恢复值也满足这一#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L88")[双向判据]。

检验时应同时保留两项的符号。若压力功与穿面能流抵消，极限也可以为零。若只知道没有能流穿越随体球面，仍须检验压力功。第 12 节的固定球面在这一点上有更强的几何限制。

若 $R arrow.r oo$ 且 $m arrow.r E$ 有限，D.4 还要求 $K_t = - H^2 + 2 G E \/ R^3 + o \( R^(- 3) \)$。这是有限性的后果。#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L121")[必要极限]不能反过来单凭称序守恒推出。闭合三球面没有这样的无穷远端。
]

#pagebreak()

// D.6　同一系统整体伸缩的充要条件
#sheet(13.25pt,14.05pt,22.6pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== D.6　同一系统整体伸缩的充要条件
]
在 D.3 中改用固有时间，令 $N = 1$，$X = Y = a \( t \) > 0$，固定剖面 $f$，并令 $f \( x \) arrow.r oo$。这里 $x \, f$ 无量纲，$a$ 有长度量纲。用 $f_x$ 表示坐标导数。代入 D.4 得

$ m \( t \, x \) = frac(a f, 2 G) [1 + dot(a)^2 f^2 - f_x^2] . $

#strong[尺度判据。] 取两个时刻，下标表示在相应时刻取值。假设初始球质量极限 $E_0$ 是实数。对任意实数 $E_1$，下列#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L58")[等价关系]成立。

$ lim_(x arrow.r oo) m \( t_1 \, x \) = E_1 med arrow.l.r.double med (dot(a)_1^2 = dot(a)_0^2 med and med E_1 = a_1 / a_0 E_0) . $

#strong[证明。] 从两个有限球面的表达式相减，得到精确差值

$ m \( t_1 \, x \) - a_1 / a_0 m \( t_0 \, x \) = frac(a_1 f^3, 2 G) \( dot(a)_1^2 - dot(a)_0^2 \) . $

两时刻的球质量若都有有限极限，右侧括号必须为零。反过来，括号为零时，任意半径的球质量都已按比例变化，取极限即可。见#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L47")[有限球恒等式]和#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L34")[剖面极限]。

也可从初始有限性读出剖面的约束。将初始时刻的球质量表达式移项，得到

$ frac(f_x^2 - 1, f^2) = dot(a)_0^2 - frac(2 G m \( t_0 \, x \), a_0 f^3) med arrow.r med dot(a)_0^2 . $

另一时刻若有限，同一左端便不能趋向不同常数。

若全区间都有有限极限，则 $E \/ a$ 与 $dot(a)^2$ 都恒定。这个关系允许零质量。没有除以质量，也没有预设末态存在。

空间度规整体乘一个常数因子时，式（19）的对数尺度积分对伸缩不敏感。上面的速度约束还使用了运动质量公式和初始有限极限。全尺度积分相等本身既不给出速度，也不选定无穷远端的延拓。
]

#pagebreak()

// D.7　有限端质量的符号由两个方向分别限制
#sheet(13.25pt,14.05pt,22.6pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== D.7　有限端质量的符号由两个方向分别限制
]
沿用 D.6，取 $G > 0$、$f \( x \) arrow.r oo$。设在 $t_(*)$ 的某个开邻域内，$a > 0$ 且每个时刻的球质量极限都有限。在 $t_(*)$ 的充分大半径处要求 D.3 的二阶正则性。用正交标架记

$ cal(N)_r = G_00 + G_11 \, #h(2em) cal(N)_theta = G_00 + G_22 . $

时间与空间的交叉分量为零。由爱因斯坦方程，上式分别是径向与切向零向量上的应力张量收缩乘 $8 pi G$。零能量条件要求相应收缩非负。

#statement[
#strong[符号定理。] 记 $E_(*) = E \( t_(*) \)$。下列条件分别只须在观测时刻 $t_(*)$ 对充分大的 $x$ 成立。

$ cal(N)_r gt.eq 0 med arrow.r.double med E_(*) lt.eq 0 \, #h(2em) cal(N)_theta gt.eq 0 med arrow.r.double med E_(*) gt.eq 0 . $

若两者同时成立，则 $E_(*) = 0$，且同一剖面上所有有限端质量均为零。此时尺度仍可随时间变化。
]

#strong[第一步　加速度。] D.6 给出邻域内 $dot(a)^2$ 恒定。若 $dot(a)_(*) eq.not 0$，求导得 $dot.double(a)_(*) = 0$。若 $dot(a)_(*) = 0$，则邻域内速度处处为零，仍有 $dot.double(a)_(*) = 0$。这一步同时覆盖静止情形。见#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L179")[两种速度的证明]。

#strong[第二步　径向导数。] 以下量均取在 $t_(*)$。有限性给出

$ f_x^2 = 1 + dot(a)^2 f^2 - frac(2 G m, a f) \, #h(2em) frac(2 G m, a f) arrow.r 0 . $

所以在外层 $f_x^2 > 1 \/ 2$。又因 $f arrow.r oo$，从任意外层点出发，都能在更远处找到较大的函数值。由中值定理，两点间某处 $f_x > 0$。导数连续且在外层无零点，故整个外层 $f_x > 0$。见#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L142")[向外递增的推导]。

以上两步分开使用时间和空间条件。第一步要比较相邻时刻，第二步只用一个时刻的质量极限和空间正则性。均未假定质量符号或半径向外单调。
]

#pagebreak()

// D.7.1　质量与半径的比值和乘积
#sheet(13.25pt,14.05pt,22.6pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== D.7.1　质量与半径的比值和乘积
]
#strong[第三步　沿两个方向取零向量。] 在 $t_(*)$ 写

$ R = a f \, #h(2em) A = dot(a)^2 f - f_(x x) \, #h(2em) B = 1 + dot(a)^2 f^2 - f_x^2 . $

此处 $A \, B$ 只用于简写。将 $dot.double(a) = 0$ 代入 D.3 的场张量，分别取#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L78")[径向收缩]和#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L214")[切向收缩]，得到

$ cal(N)_r = frac(2 A, a^2 f) \, #h(2em) cal(N)_theta = frac(f A + B, a^2 f^2) . $

因为 $m = R B \/ \( 2 G \)$ 且 $B_x = 2 f_x A$，对不同的半径权重求导给出

$ partial_x \( m \/ R \) = frac(a^2 f f_x, 2 G) cal(N)_r \, #h(2em) partial_x \( m R \) = frac(a^4 f^3 f_x, G) cal(N)_theta . $

两个系数在外层都严格为正。见#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L95")[比值的导数]和#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L231")[乘积的导数]。

#strong[第四步　极限。] 若 $cal(N)_r gt.eq 0$，则 $m \/ R$ 在外层不减。又因 $m$ 有有限极限而 $R arrow.r oo$，比值趋于零，故在外层只能非正。于是 $E_(*) lt.eq 0$。这就证明了#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L200")[径向界]。

若 $cal(N)_theta gt.eq 0$，则 $m R$ 在外层不减。固定其中一点 $x_0$，有

$ m \( x \) gt.eq frac(m \( x_0 \) R \( x_0 \), R \( x \)) arrow.r 0 #h(2em) \( x arrow.r oo \) . $

故 $E_(*) gt.eq 0$。见#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L251")[切向界]。合并两界后，将 D.6 用于任一尺度为正且有有限质量极限的时刻，得到#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L287")[跨时刻结论]

#identity[$ E \( t \) = frac(a \( t \), a \( t_(*) \)) E_(*) = 0 . $]

径向条件单独就排除了正的有限极限，即使尺度恒定也一样。第 12 节的静态星团容许时钟速率随半径改变。此处要求同一固有时间、固定剖面和无穷远端。闭合切片没有这种端。
]

#pagebreak()

// D.7.2　同一种膨胀速度下的三种质量符号
#sheet(13.25pt,14.05pt,22.6pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== D.7.2　同一种膨胀速度下的三种质量符号
]
取 $a \( t \) = t > 0$、$b in bb(R)$、$y = e^(- x)$。在一个球对称外层令

$ f \( x \) = e^x - y \/ 4 + b y^2 \, #h(2em) f_x = e^x + y \/ 4 - 2 b y^2 \, #h(2em) f_(x x) = f + 3 b y^2 . $

由#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L27")[一阶导数]和#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L34")[二阶导数]可见，远处 $f \, f_x > 0$，且 $f arrow.r oo$。见#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L42")[无界性]和#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L46")[外层正则性]。

#strong[先求质量。] 代入 D.6，整理为关于 $y$ 的多项式，得到

$ m = frac(t, 2 G) \( 1 - y^2 \/ 4 + b y^3 \) \( 6 b + b y^2 \/ 2 - 3 b^2 y^3 \) \, #h(2em) E \( t \) = frac(3 b t, G) . $

因此任意 $b$ 都给出有限极限。见#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L51")[有限球公式]和#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L63")[极限]。

#strong[再检验两个条件。] 分别代入 D.7.1 的收缩公式，得到

$ cal(N)_r = frac(- 6 b y^2, t^2 f) \, #h(2em) cal(N)_theta = frac(b y \( 3 + 5 y^2 \/ 4 - 6 b y^3 \), t^2 f^2) . $

圆括号趋向 $3$。足够远处，径向条件等价于 $b lt.eq 0$，切向条件等价于 $b gt.eq 0$。见#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L72")[两项收缩]、#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L92")[符号检验]和#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L113")[参数族定理]。

#figure(
  align(center)[#table(
    columns: (0.88fr,1fr,1.16fr,1.7fr),
    align: (auto,auto,auto,auto,),
    table.header([参数], [径向收缩], [切向收缩], [端质量],),

    [$b > 0$], [负], [正], [正，随时间增加],
    [$b = 0$], [零], [零], [始终为零],
    [$b < 0$], [正], [负], [负，随时间减小],
  )]
  , kind: table
  )

中间一行还可逐点检验。当 $b = 0$ 时，任一正则球面的质量与爱因斯坦张量均为零，且 $dot(a) = 1$。见#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L125")[真空实现]。

所以，有限性和两种零能量条件相容，零端质量并不迫使尺度恒定。这族例子只规定了外层几何，未要求存在正则中心，也未给出整个闭合宇宙的能量定义。
]

#pagebreak()

// D.8　紧致孤立空间可以有两项同时增长
#sheet(13.25pt,14.05pt,22.6pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== D.8　紧致孤立空间可以有两项同时增长
]
取空间 $S^1 times S^2$，令 $z$ 的周期为 $2 pi$。对 $t \, b > 0$ 取

$ d ell_4^2 = - d t^2 + t^2 d z^2 + b^2 d Omega^2 . $

空间紧致无边界。变换 $T = t cosh z$，$Z = t sinh z$ 表明前两维局部平直。识别 $z$ 相差一个周期的点相当于作等距变换。纵向膨胀，球面半径不变。见#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L40")[紧致性]和#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L50")[局部度规恒等式]。

把 $N = 1 \, X = t \, Y = b \, f = 1$ 代入 D.3。混合爱因斯坦张量为 $b^(- 2) "diag" \( - 1 \, - 1 \, 0 \, 0 \)$。源与第 20.2 节相同，$epsilon.alt = 1 \/ \( 8 pi G b^2 \)$，纵向压力为 $- epsilon.alt$，横向压力与能流为零。主导能量条件成立。每个对称球的质量都是 $b \/ \( 2 G \)$。该球质量没有包含沿圆周相隔的所有位置。见#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DynamicExamples.lean#L49")[从度规到场与读数]。

令 $A = 1 \/ \( 3 b^2 \)$，$B = sqrt(2) \/ \( 3 b^2 \)$。三维体积为 $V = 8 pi^2 t b^2$。沿一个周期积分给出

$ D_S \( s \) = V / s^3 phi.alt \( s^2 A \) \, #h(2em) D_O \( s \) = V / s^3 phi.alt \( s^2 B \) . $

对任一非负均匀强度 $p$，相应的对数积分为 $kappa V p^(3 \/ 2)$，其中 $kappa = pi \/ \( 2 sqrt(2) \)$。故

$ J_S + J_O = frac(8 pi^2 kappa \( 1 + 2^(3 \/ 4) \), 3 sqrt(3)) t / b . $

固定 $b$ 时，两个响应核都与时刻无关，且在正尺度上严格为正。每段固有长度贡献相同，圆周的固有长度则正比于 $t$。增长来自体积。用体积去除这一因子会改变量的定义和第 15 节的质量标定。

任意固定正尺度上两项都严格增长，两个对数积分也分别严格增长，且在每个有限正时刻都有限。见#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L97")[周期积分]、#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L81")[精确系数]和#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L146")[严格不等式]。这否定的是本曲率定义在任意孤立系统中的守恒性。
]

#pagebreak()

// D.9　相同的空间切片可以有不同的能量关系
#sheet(12.7pt,11.4pt,18.7pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== D.9　相同的空间切片可以有不同的能量关系
]
取闭合宇宙的共形时间 $eta$。写 $v = d a \/ d eta$，$w = d v \/ d eta$。令 $N = X = Y = a \( eta \)$，$f \( chi \) = sin chi$。圆三球面的两项读数为

$ D_S \( s \; a \) = frac(2 pi^2 a^3 s, a^4 + s^4) \, #h(2em) D_O = 0 \, #h(2em) J_S + J_O = pi^3 / sqrt(2) . $

同一 $s$ 上，$a = s$ 和 $a = 2 s$ 时的总读数分别是 $pi^2$ 和 $16 pi^2 \/ 17$。见#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DynamicExamples.lean#L89")[局部投影]、#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L25")[对数积分]和#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L40")[定长检验]。

D.3 的全部场方程等价于以下两式 \[23\]。

$ 3 \( v^2 + a^2 \) = 8 pi G epsilon.alt a^4 \, #h(2em) v^2 - 2 a w - a^2 = 8 pi G p a^4 . $

固定最大半径 $L$。令 $E_(upright(m a t)) = 2 pi^2 a^3 epsilon.alt$，$E_L = 3 pi L \/ \( 4 G \)$。代入下列尺度因子并求导即可核对两种解。

$ p = 0 : quad & a = L \( 1 - cos eta \) \/ 2 \, quad E_(upright(m a t)) = E_L \,\ p = epsilon.alt \/ 3 : quad & a = L sin eta \, quad E_(upright(m a t)) = E_L thin L \/ a . $

两种密度依次满足 $8 pi G epsilon.alt = 3 L \/ a^3$ 与 $8 pi G epsilon.alt = 3 L^2 \/ a^4$。两幅图使用相同的长度单位。

#graphic("figures/size.svg")[图 6　左图改变切片半径，横轴是探测长度。右图改变物理半径，比较尘埃与辐射的物质能量。标记处的横坐标均为二分之一。]

两种解都满足 $d E_(upright(m a t)) = - p thin d \( 2 pi^2 a^3 \)$。压力做功解释了差别。见#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/DynamicExamples.lean#L122")[度规方程]、#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L70")[尘埃]、#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L90")[辐射]与#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L116")[功率恒等式]。
]

#pagebreak()

// D.10　相同读数与实际守恒的区别
#sheet(13.25pt,14.05pt,22.6pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== D.10　相同读数与实际守恒的区别
]
#strong[闭合切片的简并。] 固定随体球 $chi$。由 D.4 及 D.9 的第一条场方程，

$ R = a sin chi \, #h(2em) m = frac(R, 2 G) (1 + frac(v^2 sin^2 chi - a^2 cos^2 chi, a^2)) = frac(4 pi, 3) epsilon.alt R^3 . $

尘埃取 $eta = pi \/ 2$，辐射取 $eta = pi \/ 6$。二者都在膨胀，半径都是 $a = L \/ 2$。两条完整空间响应逐点相同。辐射的物质能量却等于尘埃的两倍，在 $chi = pi \/ 2$ 的球质量也是两倍。按 D.1，加入物理半径仍不能从这两条曲线统一重建物质能量或该球质量。见#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L136")[球质量公式]、#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ExpandingExamples.lean#L24")[两套度规的比较]与#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L177")[不可重建性]。

#strong[单条轨道上的检验。] 另取非紧、空间平直的辐射解，以固定的长度单位写成 $N = X = Y = eta > 0$、$f \( x \) = x$。D.3 给出

$ 8 pi G epsilon.alt = 3 \/ eta^4 \, quad p = epsilon.alt \/ 3 \, #h(2em) K_t = K_r = 0 \, #h(2em) m \( eta \, x \) = frac(x^3, 2 G eta) . $

所有时刻、所有正探测长度上，两个分量及其对数积分均为零。任一 $x > 0$ 的球质量却严格下降，随 $x arrow.r oo$ 发散。见#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ExpandingExamples.lean#L70")[场方程]与#link("https://github.com/beiyu252/papers/blob/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal/SymmetryOrder/Gravity/ExpandingExamples.lean#L110")[轨道反例]。守恒的空间信号既不能保证球质量不变，也不能保证径向端具有有限总量。

三项检验回答的是不同问题。D.8 中空间紧致，读数本身不守恒。D.9 比较两种状态，否定由读数唯一反演能量。这里的非紧解沿一条真实轨道保持读数，却有压力功。最后一个例子没有构造随时间改变的有限整体质量。

#strong[结论。] 第 15 节在独立标定下恢复静态星团的含引力能量。D.2 检验不同制备的尺寸比例。D.5 至 D.7 给出指定运动模型的质量平衡与符号界。物质积分和指定球面的质量都没有自动取得闭合宇宙唯一总能量的地位。
]

#pagebreak()

// 参考文献　量子信息与矩阵分析
#sheet(12.8pt,10.9pt,27.3pt,refs:true)[
= 参考文献　量子信息与矩阵分析
\[1\] Č. Brukner and A. Zeilinger. Operationally invariant information in quantum measurements. #link("https://doi.org/10.1103/PhysRevLett.83.3354")[Physical Review Letters 83, 3354--3357 (1999)].

\[2\] S. D. Bartlett, T. Rudolph and R. W. Spekkens. Reference frames, superselection rules, and quantum information. #link("https://doi.org/10.1103/RevModPhys.79.555")[Reviews of Modern Physics 79, 555--609 (2007)].

\[3\] I. Marvian and R. W. Spekkens. Extending Noether's theorem by quantifying the asymmetry of quantum states. #link("https://doi.org/10.1038/ncomms4821")[Nature Communications 5, 3821 (2014)].

\[4\] D. M. Reich, G. Gualdi and C. P. Koch. Minimum number of input states required for quantum gate characterization. #link("https://doi.org/10.1103/PhysRevA.88.042309")[Physical Review A 88, 042309 (2013)].

\[5\] M. H. Goerz, D. M. Reich and C. P. Koch. Optimal control theory for a unitary operation under dissipative evolution. #link("https://doi.org/10.1088/1367-2630/16/5/055012")[New Journal of Physics 16, 055012 (2014)].

\[6\] K. Mayer and E. Knill. Quantum process fidelity bounds from sets of input states. #link("https://doi.org/10.1103/PhysRevA.98.052326")[Physical Review A 98, 052326 (2018)].

\[7\] J. Wallman, C. Granade, R. Harper and S. T. Flammia. Estimating the coherence of noise. #link("https://doi.org/10.1088/1367-2630/17/11/113020")[New Journal of Physics 17, 113020 (2015)].

\[8\] R. Bhatia. #link("https://doi.org/10.1007/978-1-4612-0653-8")[Matrix Analysis]. Graduate Texts in Mathematics 169. Springer, 1997. Chapter II.

\[9\] W. F. Stinespring. Positive functions on $C^(*)$-algebras. #link("https://doi.org/10.1090/S0002-9939-1955-0069403-4")[Proceedings of the American Mathematical Society 6, 211--216 (1955)].

\[10\] J. Watrous. #link("https://doi.org/10.1017/9781316848142")[The Theory of Quantum Information]. Cambridge University Press, 2018. Chapters 2 and 3.

\[11\] M.-D. Choi. Completely positive linear maps on complex matrices. #link("https://doi.org/10.1016/0024-3795%2875%2990075-0")[Linear Algebra and its Applications 10, 285--290 (1975)].
]

#pagebreak()

// 参考文献　引力物理与计算方法
#sheet(12.55pt,9.3pt,22.3pt,refs:true)[
= 参考文献　引力物理与计算方法
\[12\] C. W. Misner and D. H. Sharp. Relativistic equations for adiabatic, spherically symmetric gravitational collapse. #link("https://doi.org/10.1103/PhysRev.136.B571")[Physical Review 136, B571--B576 (1964)].

\[13\] S. A. Hayward. Gravitational energy in spherical symmetry. #link("https://doi.org/10.1103/PhysRevD.53.1938")[Physical Review D 53, 1938--1949 (1996)].

\[14\] L. B. Szabados. Quasi-local energy-momentum and angular momentum in general relativity. #link("https://doi.org/10.12942/lrr-2009-4")[Living Reviews in Relativity 12, 4 (2009)].

\[15\] A. Einstein. On a stationary system with spherical symmetry consisting of many gravitating masses. #link("https://doi.org/10.2307/1968902")[Annals of Mathematics 40, 922--936 (1939)].

\[16\] K. Lake. Galactic halos are Einstein clusters of WIMPs. #link("https://arxiv.org/abs/gr-qc/0607057")[arXiv:gr-qc/0607057 (2006)].

\[17\] T. Rothman, G. F. R. Ellis and J. Murugan. Holonomy in the Schwarzschild-Droste geometry. #link("https://doi.org/10.1088/0264-9381/18/7/306")[Classical and Quantum Gravity 18, 1217--1233 (2001)].

\[18\] C. W. F. Everitt et al. Gravity Probe B: Final results of a space experiment to test general relativity. #link("https://doi.org/10.1103/PhysRevLett.106.221101")[Physical Review Letters 106, 221101 (2011)].

== 程序与数学库
\[19\] L. de Moura and S. Ullrich. The Lean 4 theorem prover and programming language. #link("https://doi.org/10.1007/978-3-030-79876-5_37")[Automated Deduction -- CADE 28, 625--635 (2021)]. 复核版本为 #link("https://github.com/leanprover/lean4/releases/tag/v4.24.0")[Lean 4.24.0] 和 #link("https://github.com/leanprover-community/mathlib4/tree/f897ebcf72cd16f89ab4577d0c826cd14afaafc7")[Mathlib 4.24.0]。

\[20\] A. Meurer et al. SymPy: Symbolic computing in Python. #link("https://doi.org/10.7717/peerj-cs.103")[PeerJ Computer Science 3, e103 (2017)]. 符号计算使用 #link("https://pypi.org/project/sympy/1.14.0/")[SymPy 1.14.0]，数值积分使用 #link("https://pypi.org/project/mpmath/1.3.0/")[mpmath 1.3.0]。

\[21\] 本文配套 Lean 证明。#link("https://github.com/beiyu252/papers/tree/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa/symmetry-order/verification/formal")[固定的源文件与内核重验程序]，提交 f26c67e8dea9，2026 年 12 月 26 日。

== 附录 D 补充文献
\[22\] A. K. Ekert, C. Moura Alves, D. K. L. Oi, M. Horodecki, P. Horodecki and L. C. Kwek. Direct estimations of linear and nonlinear functionals of a quantum state. #link("https://doi.org/10.1103/PhysRevLett.88.217901")[Physical Review Letters 88, 217901 (2002)].

\[23\] S. M. Carroll. Lecture notes on general relativity. #link("https://arxiv.org/abs/gr-qc/9712019")[arXiv:gr-qc/9712019 (1997)], §8.
]
