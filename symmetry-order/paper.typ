// Standalone manuscript for Typst 0.15.2 with the nineteen local SVG figures.
// Lean declaration links target proof revision e9792573447c.
#let zh = true
#set document(title: "称序守恒、引力质量与空间尺度", keywords: ("称序守恒","量子通道","预测增益","引力能量","尺度关系","剪切","变化率","准局域质量","Lean"), date: none)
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
  else if n <= 42 {if zh [预测实验与称序守恒] else [Prediction and conservation]}
  else if n <= 47 {if zh [三态判据与实验标定] else [Quantum tests and calibration]}
  else if n <= 53 {if zh [引力质量与空间形变] else [Mass and deformation]}
  else if n <= 56 {if zh [闭合宇宙的尺度关系] else [Scaling in a closed universe]}
  else if n <= 62 {if zh [同一历史的检验与标定] else [Reconstruction tests]}
  else if n <= 63 {if zh [第二部分小结] else [Conclusions of Part II]}
  else if n <= 68 {if zh [变化率与称序读数] else [Rates and gains]}
  else if n <= 72 {if zh [切片与守恒判据] else [Slice criterion]}
  else if n <= 76 {if zh [面积速率与引力标定] else [Area rates and mass]}
  else if n <= 80 {if zh [方向读数与局部曲率] else [Directional calibration]}
  else if n <= 84 {if zh [整体守恒及变化] else [Global conservation and change]}
  else if n <= 87 {if zh [闭合宇宙的动力学] else [Closed-universe dynamics]}
  else if n <= 93 {if zh [剪切与体积反例] else [Shear and volume]}
  else if n <= 96 {if zh [扫描路径的选择] else [Choice of sweep]}
  else if n <= 102 {if zh [量子变化率] else [Quantum rates]}
  else if n <= 108 {if zh [历史态可辨识性] else [Identifiability of histories]}
  else if n <= 113 {if zh [同比例伸缩] else [Uniform rescaling]}
  else if n <= 116 {if zh [半体积面积界] else [Half-volume bound]}
  else if n <= 122 {if zh [优化后的剪切反例] else [Shear after optimization]}
  else if n <= 125 {if zh [双速率定律] else [Two rates]}
  else if n <= 133 {if zh [分割面的精确界] else [Sharp separator bound]}
  else if n <= 137 {if zh [取到下界的扫描] else [Attaining sweeps]}
  else if n <= 140 {if zh [双标尺反演] else [Two-rod inversion]}
  else if n <= 143 {if zh [反演的稳定性] else [Stability]}
  else if n <= 149 {if zh [单标尺反例] else [A single rod]}
  else if n <= 150 {if zh [实验检验] else [Empirical tests]}
  else if n <= 151 {if zh [结论] else [Conclusions]}
  else if n <= 170 {if zh [附录与复验] else [Appendices]}
  else if n <= 182 {if zh [测量与系统尺寸] else [Measurement and size]}
  else {if zh [参考文献] else [References]}
}
#set page(paper:"a4",margin:(left:60pt,right:60pt,top:60pt,bottom:55pt),
  header-ascent:32%,footer-descent:25%,
  header:[
    #set par(justify:false,leading:3pt,spacing:11pt)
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
    #if zh [预印本　·　第 4.1 版　·　2026 年 12 月 27 日] else [Preprint　·　Version 4.1　·　27 December 2026]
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
  #link(<rates>)[#if zh [速率读数] else [Rates]　65]
  #h(1fr)
  #link(<static>)[#if zh [静态守恒] else [Conservation]　83]
  #h(1fr)
  #link(<identify>)[#if zh [可辨识性] else [History states]　103]
  #h(1fr)
  #link(<scalinglaw>)[#if zh [伸缩律] else [Scaling]　111]
  #h(1fr)
  #link(<tworate>)[#if zh [双速率] else [Two rates]　125]
  #h(1fr)
  #link(<proofs>)[#if zh [证明] else [Proofs]　153]
]

#let leanfrag(t, tight:false) = block(width:100%,above:11pt,below:12pt,breakable:false,fill:rgb("#f1f5f6"),
    stroke:(left:1pt+linecol),inset:(x:9pt,y:9pt))[
  #set par(leading:if tight {5.55pt} else {4.9pt},justify:false)
  #show raw: set text(font:("Consolas","DejaVu Sans Mono","New Computer Modern Math","Cambria Math"),
    size:if tight {8.55pt} else {9.18pt},fill:deep,ligatures:false)
  #t]

// 称序守恒、引力质量与空间尺度
#sheet(13.45pt,13.5pt,21pt)[
#head[称序守恒、引力质量与空间尺度]
#deck[空间变化率、两根标尺与含引力的能量读数]

#version[预印本 · 第 4.1 版 · 2026 年 12 月 27 日 · 未经同行评议]

== 摘要
对称和有序能否用同一种物理量度量？本文把二者定义为两次预测实验相对于零预测的均方损失下降量。用标尺沿法向的伸缩率选择反射对称。一次实验寻找反射不变的最佳读数，另一次在扣除模板后寻找剩余的可预测信号。

记无量纲速率为 $x = R thin n \( log ell \)$，两臂实验的总增益为 $I$。在带单位的 $C^(*)$ 代数的全体态上，切片相对历史保留每一对制备的总增益，当且仅当切片能区分不同的历史态。两个分量分别为

#identity[$ S_x = frac(I, 1 + x^2) \, #h(2em) O_x = frac(x^2 I, 1 + x^2) . $]

这一判据适用于同一历史代数中的量子或经典读数。守恒传递实验参照。平直面片、独立混合和弱场轨道另行确定局部质量标定。对指定扫描取质量总变差。当各方向长度和相应观测量不变时，该总量守恒。推导未假设时间平移对称性或能量守恒。

同比例伸缩时，经典和量子模型均满足 $E_(*) = a H \( dot(a)^2 \)$，函数由参考曲面决定。闭合圆宇宙给出 $E = a \( 1 + dot(a)^2 \) \/ G$。另一闭合解在内禀度规和全部体积历史相同时仍有剪切造成的精确总量差。在给定形变族的圆切片上，两个预设方向的标尺足以恢复优化总量，一根固定标尺有严格正的最坏误差下界。

文中给出 Lean 证明和独立坐标复算。结论依赖切片、仪器和整体规则。物理隔离本身尚不足以保证这些条件或选出普适的绝对能量。

#strong[关键词]　称序守恒　变化率　量子测量　准局域质量　形式化证明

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
量子部分将整个被研究系统的操作描述为完全正保迹映射。允许检验的映射包括有噪声的过程。几何部分采用号差 $\( - \, + \, + \, + \)$，令光速为 1，$G$ 为牛顿引力常数。第一部分的参数 $c$ 始终表示探针响应参数。空间固定指在同一组随体标记下，所有空间方向的固有距离均不随时间变。该条件允许各位置的钟速随时间变化。

本文把所有相关物质与引力计入整体。所谓孤立，指没有外部驱动或与外界的能量交换。该定义包括无边界的整个空间。若把“总质量有限”纳入孤立的定义，有限性问题就已在定义中得到回答。

第 22 至 32 节用预测实验定义称与序。第 33 至 55 节把速率加入实验，研究历史可辨识性和含引力的总量。附录 D 区分探测长度、物体尺寸与空间膨胀。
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

#strong[算符的确定。] 对 $c gt.eq 0$，在每个本征空间上取标量 $\( 1 + c p^2 \)^(- 1 \/ 2)$。所得正算子 $B$ 满足 $B^2 \( I + c A^2 \) = I$。任一正解都与自身平方对易，并在各谱子空间上取同一正平方根，故 $B$ 唯一。这样得到的 $Y_c = A B$ 及 $A^(3 \/ 2)$ 都与坐标无关。证明入口见 #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/CompactOperator.lean#L85")[紧性]、#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/InverseRoot.lean#L116")[正根唯一性]及#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/DensityTheorem.lean#L30")[算子总定理]。

#strong[强连续性。] 把希尔伯特--施密特算子 $T$ 写成平方可和列族 $\( T b_j \)_j$。利用帕塞瓦尔恒等式和两次非负求和换序，取伴随、换正交基及幺正共轭均保持列平方和。原空间中 $U_g$ 强连续，因而每个 $U_g T U_g^dagger b_j$ 连续。有限列逼近给出列空间中的弱连续性。由下式再得强连续性。

$ norm(V_g T - V_h T)_2^2 = 2 norm(T)_2^2 - 2 "Re" chevron.l V_g T \, V_h T chevron.r_2 . $

由此可以在列空间内积分，再把结果作用到任意向量。#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/StrongContinuity.lean#L78")[连续性证明]和#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/HaarSignal.lean#L69")[群平均定理]把这一构造接回式（1）和（2）。极限过程中没有将无穷维态截断成固定大小的矩阵。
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

对于每个 $c > 4 \/ 3$，都有二能级通道和符合式（5）的输入使第一条成立而第二条失败。因此统一适用于所有此类输入设计的参数区间恰为 $\[ 0 \, 4 \/ 3 \]$。#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L107")[Lean 判据]也可由#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/ExtensionProof.lean#L72")[任意正交归一基下的证明]核验。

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

钻石范数取不带 $1 \/ 2$ 的约定，即允许任意有限辅助系统的诱导迹范数上确界 \[10\]。该界适用于已知三个误差上界的实验，不包含从有限份样品估计谱函数的统计开销。常数依赖维数与谱隙，谱隙很小时上界可能退化到 2。见 #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L114")[Lean 误差定理]与#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Diamond.lean#L91")[式（12）的证明]。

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

无限叠加仍可归一，平均激发数却无穷。这里只比较测得的能量差。装置的基态没有提供宇宙的绝对零点。见#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/FunctionalCalculus.lean#L116")[两能级反例]及#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Pure.lean#L114")[无界激发数反例]。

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
记 $D = D_S + D_O$。#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Intensity.lean#L98")[局部正交恒等式]及#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ConservedSignal.lean#L27")[积分等式]说明，可直接累计响应的平方范数，无须分开保存两条曲线。若随体标记下空间度规逐时固定，$A \, B$ 和固有体积元也固定。每个有限尺度积分及有限的 $J_S + J_O$ 因而逐时守恒。对无穷积分只能说两时刻的扩充实数相同。可用 $H \( v \) = v \/ \( 1 + v \)$、$H \( oo \) = 1$ 给出有界总读数。精确编码可逆，但接近饱和时有限精度难以分辨尾部大小。
]

#pagebreak()

// 12　从度规和物质条件出发
#sheet(13pt,13.3pt,20.9pt)[
= 12　从度规和物质条件出发
我们先研究单个时刻的数据。取 $G > 0$，宇宙学常数为零，球对称、零移位。用径向固有距离 $xi$ 和面积半径 $r$ 表示度规，球面面积为 $4 pi r^2$，允许正的钟速 $N$ 随位置和时间改变。

$ d ell_4^2 = - N \( t \, xi \)^2 d t^2 + d xi^2 + r \( xi \)^2 d Omega^2 . $

#strong[输入条件。] 径向坐标遍及 $\[ 0 \, oo \)$。中心有 $r \( 0 \) = 0$、$q \( 0 \) = 1$，其中 $q = d r \/ d xi$。两者连续，正半轴上 $r > 0$，$q > 0$ 且 $q^2 > 2 \/ 3$。取足以作下列局部微分的正则性。物质密度 $epsilon.alt gt.eq 0$，法向和径向场方程为 $G_(n n) = 8 pi G epsilon.alt$、$G_11 = 0$。不要求总积分有限、渐近平直或存在类时 Killing 场。

Lean 中的 $q$ 是 $x = r^3$ 的函数，要求它在 $x > 0$ 上连续可微。正交标架计算还用到 $N$ 及其对数径向导数的局部可微性。由斜率下界和中值定理，$r$ 严增且趋于无穷。由连续性，每个正半径都在图中出现。故可作全局径向换元。见#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/EinsteinInput.lean#L64")[覆盖性]与#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/MeasuredMetric.lean#L62")[坐标对应]。

== 12.1　由局部曲率得到质量剖面
在每个给定图中，空间系数不依赖图内时间，故外挠曲率为零。用无挠且度规相容的联络得到切向截面曲率 $k_T = \( 1 - q^2 \) \/ r^2$、径向截面曲率 $k_R = - \( d q \/ d xi \) \/ r$。法向场方程与直接求导给出

#numberedeq("20")[$ 8 pi G epsilon.alt = k_T + 2 k_R = 3 A \, #h(2em) m = frac(r^3 k_T, 2 G) \, #h(2em) frac(d m, d xi) = 4 pi r^2 q epsilon.alt . $]

这是该几何下的米斯纳--夏普质量 \[12, 13\]。上式也可由 $m = r \( 1 - q^2 \) \/ \( 2 G \)$ 求导核对。以下撇号表示对 $r$ 求导，故 $m' = 4 pi r^2 epsilon.alt$。在式（17）中用主值 $k_T \, k_R \, k_R$，得

#numberedeq("21")[$ A = frac(2 G m', 3 r^2) \, #h(2em) B = sqrt(2) thin G lr(|m / r^3 - frac(m', 3 r^2)|) \, #h(2em) r k'_T = 3 \( A - k_T \) . $]

#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/MetricCurvature.lean#L92")[曲率计算]和#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/MetricCurvature.lean#L103")[爱因斯坦张量计算]均从度规系数求导。#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ProperVolume.lean#L74")[质量导数]由分量方程推出。这里的 $m$ 先是球上的几何量。它与独立标定的物理读数如何联系，留待第 13 节证明。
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

因 $v^2 < 1 \/ 4$，故主导能量条件成立。非负密度是物质假设。信息强度为非负数一事不会给出物质的符号。相关证明见#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Orbit.lean#L114")[径向方程]、#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Orbit.lean#L51")[横向压力]和#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Realization.lean#L102")[能量条件]。

若各时刻的空间度规相同，式（22）右端也相同。对连续且归一为 $N \( t \, 0 \) = 1$ 的中心钟，对比两个时刻的 $log N$，其差的空间导数和中心值都为零。由中值定理，二者相同。#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Orbit.lean#L156")[中心钟证明]给出此模型内的结果。后文的能量恢复不需要预先作此归一。

== 12.3　引力结合效应进入哪一项
角向积分后 $d V_h = 4 pi r^2 d r \/ q$。在半径 $R$ 的球上，令 $I_R$ 为物质固有能量，$B_R$ 为非负的结合能大小。此处下标表示积分区域，结合能大小与各向异性强度 $B$ 有别。

$ I_R = integral_(r lt.eq R) epsilon.alt thin d V_h \, #h(2em) B_R = integral_(r lt.eq R) \( 1 - q \) epsilon.alt thin d V_h \, #h(2em) m \( R \) = integral_(r lt.eq R) q epsilon.alt thin d V_h . $

式（20）给出最后一个等式。球上有 $m \( R \) + B_R = I_R$，且 $m \( R \) lt.eq I_R lt.eq m \( R \) \/ q_(*)$。故各项在有限球上都有限。由单调收敛，令 $R arrow.r oo$，得到

$ E + B_(upright(b i n d)) = E_(upright(p r o p)) \, #h(2em) E lt.eq E_(upright(p r o p)) lt.eq q_(*)^(- 1) E \, #h(2em) E = lim_(R arrow.r oo) m \( R \) . $

先用非负加法，待 $E$ 有限才能相减。此时引力对物质固有总和的修正为 $- B_(upright(b i n d))$。这给出该类切片上的整体关系，无须为一般时空指定局部引力能量密度。见#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteBall.lean#L60")[有限球]与#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ProperVolume.lean#L71")[全空间恒等式]。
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

#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Gyroscope.lean#L69")[相位导数]、#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Gyroscope.lean#L94")[完整一圈]和#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Gyroscope.lean#L113")[轨道存在性]的 Lean 证明分别检验微分方程、累积角和可实现性。仅观测模 $2 pi$ 的末态角度不属于此处的输入。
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

这里比较一族分别制备的解。$L$ 是制备参数，没有沿某一时间演化保持质量的假设。证明用到#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Experiment.lean#L30")[标准体构造]、#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Standards.lean#L97")[惯性能量夹逼]、#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Calibration.lean#L56")[正质量刻度]、#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Calibration.lean#L63")[零点]与#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Experiment.lean#L159")[仪器存在性]。这一标定固定有限位置的读数。怎样从这些读数定义整体量，仍须说明。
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

定义中没有使用 $D$、物质体积积分或时间守恒。存在性必须另证，否则全称量词可能空真。#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L45")[站点存在性]证明每个正距离都有可用布置。由#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DirectReadings.lean#L73")[站点等价]及式（20）、（23）、（30），每个合格值都等于同一 $m \( r \( xi \) \)$。因此

$ cal(R)_t \( M \) quad arrow.l.r.double quad M gt.eq 0 quad and quad E_t = M < oo . $

式中 $E_t$ 是第 12.3 节的扩充非负积分。#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L74")[实数读数定理]由极限唯一性得到上式。若 $E_t = + oo$，所有布置都发散至正无穷，无一给出实数。

== 13.3　端点项与测量条件
令作用量为 $cal(A)$，对变分族 $z_lambda$ 加上端点差 $F \( b \( z_lambda \) \) - F \( a \( z_lambda \) \)$。若两个端点在 $lambda = 0$ 邻域固定，附加项为常数，于是

$ frac(d, d lambda)\|_0 \[ cal(A) \( z_lambda \) + F \( b \( z_lambda \) \) - F \( a \( z_lambda \) \) \] = frac(d, d lambda)\|_0 cal(A) \( z_lambda \) . $

#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Conservation.lean#L24")[端点变分引理]还证明两侧具有同一给定导数的充要关系。在物理解和物理边界条件不变时，局部几何、质量标准体和仪器读数均不变。这里没有处理改变物理边界条件的变分，也没有用端点自由度来指定能量零点。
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

#strong[证明的次序。] #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Operational.lean#L55")[四条读数的一致性]由#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalStation.lean#L113")[站点极限]、#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Tonelli.lean#L155")[加权积分]和#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Tonelli.lean#L208")[尺度极限]组成。有限质量与无界质量分别在第 14.2 节和第 15.1 节证明。至此只需逐个研究单个时刻，尚未比较不同时刻的能量。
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

当 $M = 0$，整个剖面恒为零。乘回常数，得到 $lim s D_O = 2 sqrt(2) pi^2 G M \/ 3$。见#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Finite.lean#L191")[误差消失]、#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Finite.lean#L39")[核积分]与#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Finite.lean#L119")[参考极限]。

== 14.3　为何可以只测总量
在有限质量分支，由 $A gt.eq 0$、$q gt.eq q_(*)$ 和第 14.1 节可知 $A$ 对固有体积可积。逐点 $s^(- 2) Phi \( s^2 A \) arrow.r 0$，且由 $A \/ 2$ 支配，故 $s D_S \( s \) arrow.r 0$。#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Finite.lean#L164")[称分量消失]使总量与序分量的大尺度系数相同。若 $M$ 无界，只要证明 $s D_O \( s \) arrow.r oo$，加上非负称分量就保留这个极限。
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

#strong[形式化细节。] Lean 让 $T$ 随 $k$ 一起增大，无须估计最后一次过阈值的精确位置。#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Unbounded.lean#L78")[最后一个交点]与#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Unbounded.lean#L127")[积分下界]在有限区间上证明，#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Unbounded.lean#L152")[发散定理]用扩充非负积分取极限。这避免把不可积实函数的默认积分值误读为物理读数。
]

#pagebreak()

// 15.2　有限性、非零读数与空间分布
#sheet(13.1pt,13.7pt,21.6pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 15.2　有限性、非零读数与空间分布
]
由 $q_(*) < q lt.eq 1$ 和定理 4，不用任何外部边界条件即得

#numberedeq("25")[$ M < oo quad arrow.l.r.double quad integral_0^oo D_S \( s \) thin d s < oo quad arrow.l.r.double quad D_O \( s \) = O \( s^(- 1) \) quad \( s arrow.r oo \) . $]

由总量版本的式（24），上式也等价于 $D \( s \) = O \( s^(- 1) \)$。记这一尾部条件为 $cal(B) \( D \)$，即存在 $s_0 > 0$ 和有限的 $b$，对所有 $s gt.eq s_0$ 有 $s D \( s \) lt.eq b$。极限有限则最终有界，反之，若质量无界，第 15.1 节已证明放大后的读数趋于正无穷。见#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Operational.lean#L70")[有限性判据]。

#strong[不同尺度之间的约束。] 对 $0 < s lt.eq t$，由式（3）的单点关系先逐点比较，再对两个通道积分，得

$ s^3 D \( s \) lt.eq t^3 D \( t \) \, #h(2em) s D \( t \) lt.eq t D \( s \) . $

第一式来自 $Phi$ 在非负轴上单调。第二式来自 $Phi \( v \) \/ v^2 = 1 \/ \( 1 + v^2 \)$ 递减，$v = 0$ 时直接核对。一处读数为零则所有正尺度读数为零。由式（20）和非负连续密度，若某处 $epsilon.alt > 0$，则某个区间的 $A > 0$，故每个尺度都有正读数。反之，若处处 $epsilon.alt = 0$，规则中心给出 $m = 0$，式（21）使 $A = B = 0$。从而对任意指定 $s_(*) > 0$，

$ D \( s_(*) \) eq.not 0 med arrow.l.r.double med E > 0 med arrow.l.r.double med exists thin xi > 0 \, med epsilon.alt \( xi \) > 0 . $

右侧只判正号，容许无穷。#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/AcrossScales.lean#L50")[跨尺度约束]与#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ConservationTheorem.lean#L29")[可见性]均针对总量。

#strong[体积分布检验。] 令 $V \( b \) = "Vol" { x : B \( x \) > b }$，$z = s^(- 2)$。分层积分得

$ z / 2 V \( z \) lt.eq s D_O \( s \) = integral_0^oo frac(2 z t thin V \( z t \), \( 1 + t^2 \)^2) thin d t . $

若 $J_O < oo$，则 $b^(3 \/ 2) V \( b \) lt.eq J_O \/ kappa$ 控制大阈值端。若小阈值端的 $b V \( b \)$ 有界，就有全轴上界 $b V \( b \) lt.eq C$。代入右端，所得上界为 $C pi \/ 2$。反向用左端。故此时能量有限等价于 $limsup_(b arrow.b 0) b V \( b \) < oo$。见#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Superlevel.lean#L50")[超水平集判据]。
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

首末两个等号各自在一个时刻成立。中间等号只比较同一单位下两条曲率响应之和。无需每个分量分别守恒，也没有交换时间导数与无穷极限。实际上每个 $t$ 只需在充分大的尺度上与基准相同。见#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ConservedSignal.lean#L68")[原始平方范数证明]。

由第 15.2 节，基准有界条件等价于 $E_(t_0) < oo$。由第 13.2 节，仪器报告的实数必等于该值，且至少有一套仪器存在。非零判据给出正性。第 12.3 节保证此时两个积分皆有限，从而在每个时刻有

$ M = E_(upright(p r o p) \, t) - B_(upright(b i n d) \, t) = integral_(Sigma_t) epsilon.alt_t thin d V_t - integral_(Sigma_t) \( 1 - q_t \) epsilon.alt_t thin d V_t . $

受守恒律约束的是扣除结合能后的总读数。上述推理并未要求物质固有能量与结合能分别守恒。#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L58")[度规总定理]同时给出扩充与实数结论。#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteEnergy.lean#L66")[有限能量恒等式]确保减法有意义。

#strong[空间固定如何提供前提。] 在共同固有距离坐标中，固定 $r_t^2 = r_(t_0)^2$。正半径给出 $r_t = r_(t_0)$，导数唯一性给出 $q_t = q_(t_0)$。式（17）、（18）的空间曲率和体积均固定，故 $D_t = D_(t_0)$。#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L35")[静态推论]到此为止，未使用能量相等或钟速平稳。在固定空间的特殊情形下，式（20）也会直接固定球内质量。尺度推导的额外内容，是用可观测的总曲线辨认同一个量，并把守恒条件放宽到第 15.5 节的稀疏尺度。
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

直接代回自由运动和平行移动方程，得到整圈记录。只要 $E > 0$，质量单调性就保证所有充分大半径处都有这样的记录。见#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/OrbitReadings.lean#L34")[联络不变]、#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/OrbitReadings.lean#L68")[轨道构造]与#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinLimit.lean#L45")[无穷远记录存在性]。

对每个 $M > 0$，于是有 $cal(G) \( M \) arrow.l.r.double forall t \, med cal(R)_t \( M \)$。右推左用到刚证明的非空性。左推右由同一组实际记录的极限唯一性和第 15.3 节得到。故

$ \( exists ! thin M > 0 \, med cal(G) \( M \) \) med arrow.l.r.double med cal(B) \( D_(t_0) \) med and med D_(t_0) \( s_(*) \) eq.not 0 . $

若尾部界失败，记录存在且全部发散。平直真空没有正向完整自由圆轨道。以上两种情形都不能报告正实数。见#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinLimit.lean#L90")[整圈陀螺定理]。

#strong[坐标时实现。] 对实时间与连续归一的中心钟，第 12.2 节给出相同的 $N \( xi \)$。从任一起点 $t_i$ 可取 $t \( tau \) = t_i + Gamma tau \/ N \( xi \)$，严格递增。#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/TimedOrbit.lean#L93")[坐标时定理]单独验证了该实现。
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

Lean 分别核验了#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L98")[采样守恒]、#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L36")[有限性]、#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L78")[稳定性]、#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L155")[误差极限]和#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L185")[等号例]。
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

因此 $m \( R \) = o \( R \)$。引力紧致度、轨道速度和每圈进动均趋于零。一般不能进一步推出 $m \( R \) = O \( 1 \)$。时间守恒确保已知的有限信息保持有限，初始读数是否有限仍须检验。见#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Tail.lean#L178")[一致尾界]、#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Compactness.lean#L73")[紧致度衰减]与#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SignalTails.lean#L75")[逐时推论]。

== 16.2　换用另一种响应函数
若把 $Phi$ 换成可测非负函数 $L$，并有 $L \( v \) lt.eq C min \( v^p \, 1 \)$，其中 $p > 3 \/ 2$，对 $0 < nu < 2 p$ 仍有

$ integral_0^oo s^(3 - nu) D_(j \, L) \( s \) thin frac(d s, s) = 1 / 2 (integral_0^oo L \( v \) v^(- 1 - nu \/ 2) thin d v) integral_Sigma a_j^(nu \/ 2) thin d V_h . $

这里 $D_(j \, L)$ 表示式（18）使用 $L$ 后的结果。换元 $v = s^2 a_j$ 即证。对数尺度积分固定 $nu = 3$，普通尺度积分固定 $nu = 2$。二者在无限体积上对应不同的可积性要求。见#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Detectors.lean#L103")[尺度积分证明]。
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

#strong[用同一仪器检验。] 由式（26）的被积函数界，$sup_(s > 0) D \( s \) lt.eq \( J_S + J_O \) \/ kappa < oo$。然而 $s D \( s \) arrow.r + oo$。将此度规与附录 A.1 的有限度规并列，对任意同一台合格陀螺，两者都能在充分大距离完成整圈，前者所有读数趋于无穷，后者趋于 $a \/ \( 16 G \)$。见#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/MetricExamples.lean#L99")[无界度规]、#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/CompleteSpace.lean#L39")[空间完备性]和#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinExamples.lean#L25")[同一陀螺的两次实验]。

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

这里 $A \( x_j \)$ 表示无量纲半径为 $x_j$ 时的强度。在每个间隙取 $y_j = 9 R_j$，则 $A \( y_j \) = 0$，$a^2 B \( y_j \) = O \( y_j^(- 3) \)$。因此两个局部强度均没有无穷远极限。见#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpikesLimit.lean#L67")[两个子序列]及#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpikesLimit.lean#L83")[逐点极限反例]。

== 17.2　为什么积分尾部仍然变小
每层上 $f'$ 至多为常数乘 $R_j^2$，故两项 $a^2 A$ 和 $a^2 B$ 一致有界。该层固有体积为 $O \( a^3 R_j^2 h_j \) = O \( a^3 d_j \)$。由于 $sum_j d_j = 1$，各层对于两个对数积分的总贡献有限。间隙上的远区积分由 $integral_1^oo x^(- 5 \/ 2) thin d x$ 控制。故#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Spikes.lean#L106")[全尺度信息有限]。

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

#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/KillingEquation.lean#L68")[必要分量]由完整的四维 Killing 方程得到，未假定候选场具有球对称性。#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/KillingEquation.lean#L98")[直接排除证明]、#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Universe.lean#L30")[全局空间]与#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedMetric.lean#L74")[度规分量方程]分别核验几何与场方程。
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

因 $Y$ 不含时间，$T \( n \, n \) = 3 C_0$，法向与空间之间的交叉分量为零。沿任一单位空间方向，主压力为 $Lambda - 3 C_0 = C_0 \( - 3 + 2 \/ N \)$。这恰好是第 18 节所需的所有应力分量。#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Matter.lean#L71")[内部物质方程]和#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Stress.lean#L77")[应力变分]对这一构造分别核验。

== 18.2　与整体标定问题的关系
本例给出一组自洽的约束场和度规。它的作用是检验逻辑相容性。这里没有证明扰动稳定性，也不主张该场就是现实的宇宙物质。

若只关心下一节的总能量唯一性，可以令 $delta = 0$，此时 $N = 1$。改取无约束的拉氏量 $cal(L) = - a^2 C_0 X$，同一映射给出 $epsilon.alt = 3 C_0$、$p = - C_0$。#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedCounterexample.lean#L67")[常钟速变体]依然有相同的空间曲率和信息曲线。由此可将两个问题分开检验。一个是空间固定是否强迫时间平移对称性，另一个是已有的仪器标准能否选出唯一的宇宙总计。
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

在式（24）的有序通道表达式上，仅当 $V_(*) < oo$ 时加上 $alpha V_(*)^(1 \/ 3) \/ G$。任取 $alpha > 0$ 都与所有星团仪器及真空零点一致，却给出不同的正有限值 $alpha \( 2 pi^2 \)^(1 \/ 3) a \/ G$。#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/CalibrationFreedom.lean#L26")[全曲线相容性]与#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/CalibrationFreedom.lean#L78")[非唯一性证明]说明所列条件不能挑出唯一的 $alpha$。

#graphic("figures/closed.svg")[图 5　从北极到南极，逐球质量、迄今的最大值与累计总变差在赤道后分离。为便于比较，纵轴统一乘以 G/a。]
]

#pagebreak()

// 20　守恒对能量符号和空间收敛的限制
#sheet(12.9pt,13.1pt,20.6pt)[
= 20　守恒对能量符号和空间收敛的限制
== 20.1　不规定物质符号时
取平直真空即有 $A = B = m = 0$，第 13 节的连续标定给出零值。非空的例子可在更广的应力模型中取 $m = - mu f \( r \)$，$mu > 0$，$f$ 光滑非减，在中心附近为零，在某个有限半径外为 1。取 $q^2 = 1 - 2 G m \/ r$，按式（22）第一式确定 $N$。场方程给出

$ epsilon.alt = frac(m', 4 pi r^2) \, #h(2em) p_r = 0 \, #h(2em) p_T = frac(epsilon.alt thin G m, 2 \( r - 2 G m \)) . $

这是无径向能流的光滑各向异性应力解。两种 $J$ 都有限且恒定，式（30）的外部潮汐标定却给出 $- mu$。它违反弱能量条件，不能由圆轨道上的普通粒子实现。排除此例需要对物质作出限制。见#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Boundaries.lean#L45")[平直真空]和#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Sign.lean#L135")[负质量应力解]。

== 20.2　平移不变的非紧系统
取时空度规 $- d t^2 + d z^2 + a^2 d Omega^2$，$z in bb(R)$。三个主截面曲率为 $a^(- 2) \, 0 \, 0$，故 $A = 1 \/ \( 3 a^2 \)$、$B = sqrt(2) \/ \( 3 a^2 \)$。爱因斯坦方程给 $epsilon.alt = C_0$、$p_z = - C_0$、$p_perp = 0$，其中 $C_0 = 1 \/ \( 8 pi G a^2 \)$。以角向恒等映射到单位二球面并取 $cal(L) = - a^2 C_0 X \/ 2$ 可实现此应力。系统空间完备，满足主导能量条件。

因为两个强度都为正常数，式（18）的两条曲线在每个正尺度均为正无穷。#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/RoundExamples.lean#L69")[完备圆柱]因此也不允许从几何静止推出信息的空间可积性。

任何由解内在构造并保持平移对称的局部标量都沿 $z$ 为常数。更一般地，设整个空间上的非负测度平移不变。将空间分成 $\[ n \, n + 1 \) times S^2$，$n in bb(Z)$。每块等值，可数可加性使总测度只能为零或无穷。故#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Matter.lean#L119")[这种计量]无法对所有静态系统给出非零有限总值。一般的非局部引力能量无需具有这种可加性。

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

局部性使 $U_k$ 开。任意有限前缀都可续接为质量超过 $k$ 的有限支集标准体。由正确性，该延拓属于 $U_k$，所以 $U_k$ 稠密。由贝尔纲定理，所有 $U_k$ 有共同元素。选取越来越晚的达标步骤，便得到趋于正无穷的子序列。见#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalData.lean#L125")[标准体续接]、#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteObserver.lean#L73")[对角选择]及#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteObserver.lean#L87")[命题 6 的证明]。

两种证明均让光滑性、有限信息和无界输出落在同一个解上。这一结论允许程序在物质有界的标准体上表现良好。它排除了给所有更广的输入都报告有限极限的保证。第 15.5 节的采样定理需要整个无穷序列，并不提供这种保证。
]

#pagebreak()

// 21　第一部分小结与可检验的边界
#sheet(12.8pt,12.8pt,20.2pt)[
= 21　第一部分小结与可检验的边界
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

与简单谱的 $D$ 对易迫使矩阵为对角形。再要求与 $P_(+)$ 对易，由于其所有条目都等于 $1 \/ d$，各对角元必须相等。故每个 $K_a^dagger K_b$ 都是标量矩阵。选一个非零 $K_a$，则 $K_a^dagger K_a = lambda I$ 且 $lambda > 0$，除以 $sqrt(lambda)$ 得幺正矩阵。其余 $K_b$ 都是它的标量倍数，保迹性给出同一幺正共轭。见#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L101")[式（32）]、#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L124")[交织关系]和#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L158")[对易子代数证明]。

== 21.5　形式证明与物理解读的边界
量子证明从算子和希尔伯特基条件或有限复矩阵开始。对有限通道，Lean 从线性、完全正性及保迹性出发，将通道作用于未归一化最大纠缠态的一侧，分解得到的正矩阵并#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L63")[构造 Kraus 表示]。#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/ExtensionProof.lean#L72")[等距扩张证明]与#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L751")[矩阵证明]给出两条可追查的推导。稳定性部分包含有限辅助系统上的迹范数估计和对辅助维数取上确界的步骤。

引力证明的输入为第 12 节的度规函数、局部正则性、物质限制和场方程分量。程序核验标架微分、坐标换元、非负积分、极限、局部测量方程以及反例。物理模型的选择、仪器规则的经验合理性和是否把径向共同极限称为总能量，仍要由物理解释和实验决定。

内核检查给出的是各声明在其显式前提下的逻辑有效性。源码依赖审计可发现指定的禁用依赖。它不能单凭名称或调用图判定两个物理概念是否等价。附录 B、C 给出审查入口与复验记录。
]

#pagebreak()

// 22　从空间图样转向预测实验
#sheet(13.35pt,13.71pt,21.44pt)[
= 22　从空间图样转向预测实验
第一部分用一个结构信号的正交投影来定义“称”和“序”。附录 D.8 给出一个困难。紧致空间可以在没有外部交换时拉长一个方向，两个空间曲率读数随之同时增大。D.10 的平直辐射宇宙则使两个读数始终为零，球内的引力质量却在变。仅仅改变曲率的归一化，不能保证保留与运动有关的信息。

== 22.1　分别检验三个问题
#strong[测量。] 给实验者两种等先验制备，要求他根据一个实值读数预测制备标签。先限定只能使用在指定对称变换下不变的观测，再测量剩余的可预测结构。两个最优增益都以同一种平方损失为单位。物理对称性、制备方法和可用的全部观测一起定义这项实验。

#strong[守恒。] 孤立描述系统与外界的关系。守恒证明还需知道不同时刻的观测能否互相模拟。可逆的封闭量子演化以及具有唯一可逆柯西发展的完整引力数据满足相应条件。只记录部分自由度时，需要另行检验。

#strong[重建。] 设 $I$ 收集任意多个守恒标签，$L$ 为当前系统尺度。存在单值关系 $E = F \( I \, L \)$ 的充要条件，是任意两个具有相同输入的事件都有相同的目标读数。这个#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L93")[因子分解判据]不指定哪一个能量实验才正确。第 30 节在同一条宇宙历史中检验这个条件。

== 22.2　物理问题的范围
下文取光速为一，保留牛顿常数。静态指在指定随动观察者的正交空间中，每一方向的固有长度均不变。时钟速率仍可随时间和位置变化。文中的“总量”会明确指明所用曲面族、外端极限或覆盖整个切片的求和规则。

例如，同一束光可由多种频率组成。共同改变实验室的坐标不会损失频率信息。只记录光子的总数，则两种不同的频谱可能有完全相同的记录。测量方案必须说明，在后一个时刻还能否区分先前可以区分的制备。
]

#pagebreak()

// 23　用同一种预测增益定义称和序
#sheet(13.35pt,14.36pt,22.48pt)[
#metadata("predict") <predict>
= 23　用同一种预测增益定义称和序
标签 $Z = plus.minus 1$ 等可能。两种制备由归一化正泛函 $omega_plus.minus$ 描述。量子情形取实线性自伴观测，经典情形可取有界可测实函数。读数 $A$ 是对标签的估计。记 $mu = \( omega_(+) + omega_(-) \) \/ 2$，定义

#numberedeq("33")[$ L \( A \) = 1 / 2 \( omega_(+) \( A \) - omega_(-) \( A \) \) \, quad Q \( A \) = mu \( A^2 \) \, quad J \( A \) = 2 L \( A \) - Q \( A \) . $]

总是猜零时损失为一。测量后的#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/States.lean#L39")[平均平方损失]为

$ 1 - J \( A \) = 1 / 2 omega_(+) \( \( 1 - A \)^2 \) + 1 / 2 omega_(-) \( \( 1 + A \)^2 \) gt.eq 0 . $

所以 $J$ 是损失减少量。实验可在独立样本上估计各项。对不对易的读数，可用不同副本估计交叉矩 $B \( C \, A \) = mu \( C A + A C \) \/ 2$，也可对 $Q \( C + A \)$ 作极化。

具体地，$2 B \( C \, A \) = Q \( C + A \) - Q \( C \) - Q \( A \)$。因此剩余增益的实验只需分别估计三个二阶矩和一个标签均值。它不要求给不可交换的两个读数在同一次试验中同时赋值。

== 23.1　两项独立的优化
取全部容许读数构成的加法群 $cal(A)$。选定一组有物理意义的变换，记它们共同保持不变的读数为子群 $V$。对称结构信息是使用这些读数的最佳增益。有序结构信息考察扣除对称预测后还可检出的信号。两项定义为

#numberedeq("34")[$ S_V = sup_(C in V) J \( C \) \, quad O_V = inf_(C in V) sup_(A in cal(A)) { 2 \[ L \( A \) - B \( C \, A \) \] - Q \( A \) } . $]

外层拟合先选一个对称模板，内层检验剩余信号。这个#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L70")[残差实验]不需要事先知道总量。“序”在这里指对称模板无法预测的结构，可能来自有方向的排列或相位相干。它与热力学熵的大小没有一般的单调关系。
]

#pagebreak()

// 23.2　分解定理与不同尺度的约束
#sheet(13.35pt,13.78pt,21.56pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 23.2　分解定理与不同尺度的约束
]
#statement[#strong[定理 7（最佳预测增益的分解）]　设 $I = sup_(A in cal(A)) J \( A \)$。对每个加法子群 $V$，有 $S_V + O_V = I$，两项都非负，且 $0 lt.eq I lt.eq 1$。可以改变测试的对称性，无须改变制备。]

#strong[证明。] 零读数给出下界，平方损失给出上界。由交叉矩的定义直接展开，

$ 2 \[ L \( A \) - B \( C \, A \) \] - Q \( A \) + J \( C \) = J \( C + A \) . $

固定 $C$ 后，平移使全体读数一一对应。故内层最优值加上 $J \( C \)$ 等于 $I$。再对模板取下确界即得#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L113")[分解等式]。允许剩余预测者选零保证第二项非负。这里没有先定义某一项为总量减去另一项，也没有用到最优值的存在。#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L115")[取值范围]因而适用于有零方向的二次型。

== 23.3　提高分辨率有何代价
若分辨率提高后允许的读数从 $V$ 扩大到 $W$，把式（34）的内层搜索限制在 $W$，所得增益记作 $Delta \( V \, W \)$。同一平移证明给出

#numberedeq("35")[$ S_W = S_V + Delta \( V \, W \) \, quad O_V = O_W + Delta \( V \, W \) \, quad Delta \( V \, W \) gt.eq 0 . $]

因此对 $U subset.eq V subset.eq W$ 有 $Delta \( U \, W \) = Delta \( U \, V \) + Delta \( V \, W \)$。这是可用实验逐级细化时的#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L127")[跨尺度约束]。任何有限条嵌套链上的增量和都不超过一。链上的上界不约束远处空间究竟有多少体积，也不能把两个任意波长的仪器视为嵌套。第 27 节另行处理空间积分。

把非负增量沿 $V_0 subset.eq dots.h.c subset.eq V_n$ 累加可得

$ sum_(j = 1)^n Delta \( V_(j - 1) \, V_j \) = S_(V_n) - S_(V_0) = O_(V_0) - O_(V_n) . $

这个关系允许逐级校验观测。若各项都在增加，首先要查明制备、总观测类或损失的单位是否已经改变。
]

#pagebreak()

// 23.4　何时等于正交投影
#sheet(13.35pt,13.38pt,20.93pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 23.4　何时等于正交投影
]
在实线性读数空间上，双线性型 $B$ 的平方范数为 $Q$。对所有实数 $t$ 有 $1 - 2 t L \( A \) + t^2 Q \( A \) gt.eq 0$。读数二阶矩为零时，一次项必须为零。否则取二次式的最小值，得到 $\| L \( A \) \|^2 lt.eq Q \( A \)$。因此可商去零方向，在完备化中连续延拓标签泛函。以 $j$ 表示读数在实希尔伯特空间中的像。

由里斯表示，存在唯一向量 $d$ 使 $L \( A \) = chevron.l d \, j A chevron.r$。令 $K = overline(j V)$ 为闭线性子空间。配方得到

#numberedeq("36")[$ J \( A \) = norm(d)^2 - norm(d - j A)^2 \, quad \( S_V \, O_V \) = \( norm(P_K d)^2 \, norm(P_(K^perp) d)^2 \) . $]

全空间稠密性给出 $I = norm(d)^2$。在对称类上，正交分解把第一项的最优值化为逼近投影的距离问题。再用定理 7 得到第二项。Lean 的#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Projection.lean#L82")[表示定理]从给定的稠密实现和连续线性泛函出发。构造商空间所用的有界性论证见上段。一般优化定理不需要这些额外数据。

具体地，当 $j C in K$ 时有

$ norm(d - j C)^2 = norm(P_(K^perp) d)^2 + norm(P_K d - j C)^2 . $

因 $j V$ 在 $K$ 中稠密，第二项可以任意小。即使仪器不能直接实现投影，也能以一列允许的读数逼近同一上确界。

== 23.5　“称”的含义取决于实验
若群作用保持平均制备且群平均投影到不变读数的闭包，式（36）的投影就是第一部分的群平均。平均制备不变这一条件若失效，无权直接使用等权平均。此时应以实际观测的二阶矩度量距离。

完全相同的两种制备使所有预测增益为零，即使它们内部结构复杂。径向分布不同的图样则可能只用一个转动不变量就能区分。这里计量的是指定任务中可辨认的对称或定向结构，零读数不判定系统没有物质。
]

#pagebreak()

// 24　什么样的演化保持预测增益
#sheet(13.35pt,13.29pt,20.78pt)[
= 24　什么样的演化保持预测增益
#statement[#strong[定理 8（处理不等式和称序守恒）]　设早、晚两次实验分别记作 $P \, Q$，用 $q$ 表示二阶矩以免混淆。若每个晚期读数 $b$ 都有早期模拟 $f \( b \)$，满足]

$ L_P \( f \( b \) \) = L_Q \( b \) \, #h(2em) q_P \( f \( b \) \) lt.eq q_Q \( b \) . $

则 $I_Q lt.eq I_P$。若反向也存在这种模拟，则对两个任意的对称读数类 $V \, W$ 都有

$ S_V \( P \) + O_V \( P \) = S_W \( Q \) + O_W \( Q \) . $

#strong[证明。] 直接代入式（33）可知模拟所得的增益至少等于原增益。取上确界，得到#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L136")[处理不等式]。对反向模拟重复计算，再用定理 7 即得#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L145")[守恒]。两次模拟不必互为逆函数。证明也没有预设结构向量的范数不变。

== 24.1　只有一个方向可模拟时
对每个候选读数有#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L152")[精确损失分解]

$ I_P - J_Q \( b \) = \[ I_P - J_P \( f \( b \) \) \] + \[ q_Q \( b \) - q_P \( f \( b \) \) \] . $

右端两项分别是模拟读数偏离早期最优值的损失和模拟可消去的额外二阶矩，均非负。守恒当且仅当对每个 $epsilon.alt > 0$ 都能找到同一个读数，使两项同时小于 $epsilon.alt$。必要性由逼近晚期上确界得到。反过来，两项之和可任意小，故晚期上确界至少等于早期上确界。这个#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Optimum.lean#L45")[等号判据]也适用于最优测量只在极限中出现的情形。

把结果交给仪器后只留下一个不随制备改变的常数，标签信号就全部消失。孤立系统内部的一次粗粒化也可以有这样的效果。

例如，若保留同样的最优值而完全改变对称类，称的变化并不受零变化的限制。定理 7 只要求

$ S_W \( Q \) - S_V \( P \) = - \[ O_W \( Q \) - O_V \( P \) \] . $

第 26 节给出两个分量精确互换的实验。
]

#pagebreak()

// 24.2　量子观测与引力柯西数据
#sheet(13.35pt,13.66pt,21.37pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 24.2　量子观测与引力柯西数据
]
#strong[量子系统。] 设晚期观测向早期的拉回 $alpha$ 是保持单位元的星代数同构，两种态按 $omega_(plus.minus \, t) = omega_(plus.minus \, 0) compose alpha$ 演化。自伴读数的平方满足 $alpha \( A^2 \) = alpha \( A \)^2$，故标签均值和二阶矩都由拉回得到。用逆同构反向模拟即得#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/States.lean#L86")[守恒]。特别地 $alpha \( A \) = U^dagger A U$ 对任一幺正算符成立。这里每两个时刻可用不同的算符，无须一个只依赖时间差的群。证明不限制希尔伯特空间维数，作用对象为有界观测构成的代数。

#strong[经典引力。] 取经规范等价识别的物理解空间 $cal(H)$，制备是其上的两种概率测度。完整数据包含空间度规、外曲率、物质数据和描述中实际保留的引力自由度。对两个时刻，若到数据空间的求值映射 $e_t : cal(H) arrow.r X_t$ 都是可测等价，则任一有界可测读数沿 $e_t$ 拉回。推前积分公式同时适用于该读数及其平方。因此两时刻的称序和都等于解空间上的同一个最优值。

用任一制备测度 $nu$ 和有界可测读数 $A$ 表示，所用等式为

$ integral_(X_t) A^k thin d \( e_t \)_(*) nu = integral_(cal(H)) \( A compose e_t \)^k thin d nu \, #h(2em) k = 1 \, 2 . $

用逆映射合成又可把任一解空间上的读数写成当前读数。两个方向各自给出定理 8 中的一条不等式。

这一#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Histories.lean#L22")[历史空间定理]对紧致和非紧致切片采用相同证明。概率归一化发生在制备空间，无须把空间体积归一化。物理解释需要相应的良定初值问题及可测结构。广义相对论的最大整体双曲发展理论为这种比较提供了背景 \[27\]。本文没有在 Lean 中证明爱因斯坦方程的整体适定性。

#strong[联合实验。] 若经典记录按双射搬运，各记录对应的量子读数再按不同幺正算符变换，可在算符值函数代数上直接应用#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Joint.lean#L33")[同一证明]。两种制备都可含关联。这一例子没有规定一般量子引力的动力学。
]

#pagebreak()

// 24.3　用两个事件检验观测是否完整
#sheet(13.35pt,13.8pt,21.59pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 24.3　用两个事件检验观测是否完整
]
若把解本身当作始终可以读出的完整记录，则更换解空间的等价坐标当然保持预测能力。这个结论只有在指定时刻可取得相应记录时，才成为物理演化定律。某些时空没有全局柯西面。在有视界的时空中，只保留外部可见数据也会改变观测任务。

设早期可能的完整数据为 $x \, y$。分别用它们的点分布作为两种制备。若 $x = y$，标签不可预测。若 $x eq.not y$，在两点可分离的读数类上可令 $A \( x \) = 1 \, A \( y \) = - 1$，达到零损失。所以

$ I \( delta_x \, delta_y \) = cases(delim: "{", 0 & x = y \,, 1 & x eq.not y .) $

对于任意记录映射 $r$，上述总量对所有点对都保持，当且仅当 $r$ 是单射。若两点合并，取这两点就能观察到单位损失。若映射为单射，点对是否相同不会改变。#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Histories.lean#L79")[Lean 证明]对任意集合上的实函数成立。在一般概率空间中，仅有集合意义的单射不保证逆映射可测。

量化“所有制备”至关重要。一台记录器可以合并第三、第四个事件，同时完整保留前两个事件。检测前一对事件的实验暴露损失，检测后一对的实验则完全看不到损失。某一个实验通过守恒检验，无从保证记录器没有遗漏其他自由度。

== 24.4　为何要给出参照
若一个仅依赖单点的量在所有双射下不变，交换任意两点便知它为#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Histories.lean#L94")[常数]。这个命题量化的是全部双射。给定引力理论的可实现演化可能小得多，因而仍可有非平凡的其他守恒量。

两个制备可以是同一实验中受控的不同初态，也可以是实际态和一个由理论选定的参照。不同选择往往给出不同的数值。对无限空间假定存在均匀概率分布，或对无限维系统假定存在归一化的单位密度算符，都可能使实验失去定义。
]

#pagebreak()

// 25　以完全混合态为参照
#sheet(13.35pt,14.1pt,22.07pt)[
= 25　以完全混合态为参照
有限维有一个由全部幺正变换共同固定的参照。令 $tau = 1 \/ d$，把密度矩阵 $rho$ 和完全混合态 $tau upright(bold(1))$ 作为两种制备。这时把总增益写作 $I_(upright(t r)) \( rho \)$。操作上只需改变第一种制备。在未知通道两端分别使用同一个标准参照，才能检验通道本身。

若 $rho$ 的本征值为 $p_i$，则

#numberedeq("37")[$ I_(upright(t r)) \( rho \) = sum_i f_tau \( p_i \) \, #h(2em) f_tau \( x \) = frac(\( x - tau \)^2, 2 \( x + tau \)) . $]

在本征基中令 $B_(*)$ 的对角元为 $\( p_i - tau \) \/ \( p_i + tau \)$，其余元为零。对任意自伴矩阵 $A$，交叉矩满足 $B \( B_(*) \, A \) = L \( A \)$。于是

$ J \( B_(*) \) - J \( A \) = Q \( A - B_(*) \) gt.eq 0 . $

这里的优化覆盖全部自伴矩阵。故允许非对角读数不会给出更大增益。把最优读数代回再旋转回原基，即得#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Spectrum.lean#L105")[谱公式]。任意加法子群给出的两项#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/ThreeStates.lean#L49")[相加]都等于式（37）。

把交叉矩写成矩阵元，可直接看出非对角元为什么不起作用，

$ B \( B_(*) \, A \) = 1 / 2 sum_i \( p_i + tau \) frac(p_i - tau, p_i + tau) A_(i i) = 1 / 2 sum_i \( p_i - tau \) A_(i i) . $

此处迹参照的满秩性保证即使某个制备概率为零也无需另选逆。

== 25.1　与估计理论的关系
对于可交换的两个制备，把上式中的均匀权重换成第二个分布的概率，并把双方均为零的项略去，就得到三角判别量的一半。平方损失、二元实验及最优可观测量有成熟的理论 \[24--26\]。本文使用这些工具研究对称观测类之间的增益分配和守恒条件。两个制备均随过程搬运的处理不等式，不能直接用于固定参照的实验，除非该过程也保持参照。
]

#pagebreak()

// 25.2　三次输入的精确判据
#sheet(13.52pt,14.9pt,22.6pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 25.2　三次输入的精确判据
]
#statement[#strong[定理 9（三态预测判据）]　设输入和输出具有相同的有限维数，通道 $cal(E)$ 完全正且保迹。式（5）的三个输入分别保持式（37），当且仅当通道是幺正共轭，也当且仅当所有输入都保持式（37）。]

#strong[证明。] 完全混合态的增益为零。式（37）各项非负，分母严格为正。输出增益为零迫使全部本征值等于 $tau$。故通道保持完全混合态，线性又给出 $cal(E) \( upright(bold(1)) \) = upright(bold(1))$。

对另一个输入，记降序输入谱为 $p$，降序输出谱为 $z$。在两组本征基之间，克劳斯矩阵元的模方对通道指标求和给出双随机矩阵。故 $p succ z$。直接相减可得

#numberedeq("38")[$ f_tau \( x \) - f_tau \( y \) - f'_tau \( y \) \( x - y \) = frac(2 tau^2 \( x - y \)^2, \( x + tau \) \( y + tau \)^2) . $]

由于 $f'_tau \( y \) = 1 \/ 2 - 2 tau^2 \/ \( y + tau \)^2$ 随 $y$ 递增，分部求和给出 $sum_i f'_tau \( z_i \) \( p_i - z_i \) gt.eq 0$。若两端的增益相同，式（38）右边逐项为零，因而#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Rigidity.lean#L36")[两谱相等]。

为写明非负性的来源，置 $h_j = sum_(i = 1)^j \( p_i - z_i \)$。主序给出 $h_d = 0$ 且其余部分和非负。于是

$ sum_i f'_tau \( z_i \) \( p_i - z_i \) = sum_(j = 1)^(d - 1) h_j [f'_tau \( z_j \) - f'_tau \( z_(j + 1) \)] . $

右边每一项均非负。即使输出有重根，式（38）的正系数仍迫使各本征值逐项相等。

三个输入遂都保持纯度。第 5 节的#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L262")[纯度判据]给出同一个幺正共轭。反过来，幺正共轭保持所有谱，结论由式（37）得到。#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/ThreeStates.lean#L28")[完整证明]使用严格等式。第 7 至 9 节的误差界针对另一统计量，不能直接移用。
]

#pagebreak()

// 25.3　两个能级之间的缺失信息
#sheet(13.1pt,12.8pt,20pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 25.3　两个能级之间的缺失信息
]
在固定大小的二能级系统中，分别制备两个基矢所对应的态 $rho_0 \, rho_1$。它们有相同的谱。因此对任意选定的对称子群，甚至对分别选定的两组观测，

$ I_(upright(t r)) \( rho_0 \) = I_(upright(t r)) \( rho_1 \) = 1 \/ 3 . $

取独立给定的能量观测 $H = "diag" \( e_0 \, e_1 \)$，其中 $e_0 eq.not e_1$。两个平均能量分别为 $e_0 \, e_1$。假设存在一个只读总增益和系统大小的单值函数，就必须对同一输入给出两个值，矛盾。

这个#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Levels.lean#L53")[障碍]适用于在所有幺正共轭下不变的任意态标签，包括任意多个这类标签构成的数组。该交换矩阵在此仅用来证明两个输入属于同一轨道。实验没有主张它由 $H$ 产生，也没有证明某个既定孤立系统的能量随时间改变。能量算符与态的相对取向，是单独的态谱无法记录的物理资料。

== 25.4　一个不可交换的复矩阵算例
取两个密度矩阵

$ P = 1 / 4 mat(delim: "(", 3, 1; 1, 1) \, #h(2em) Q_0 = 1 / 5 mat(delim: "(", 2, i; - i, 3) . $

令 $mu = \( P + Q_0 \) \/ 2 \, med Delta = \( P - Q_0 \) \/ 2$。解 $mu A + A mu = 2 Delta$ 得

$ A = 1 / 350 mat(delim: "(", 97, 95 - 64 i; 95 + 64 i, - 157) . $

用同一#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Optimum.lean#L11")[平方差恒等式]得到最优增益 $81 \/ 350$。附录 C 的符号程序另行核对了这个具体矩阵、最优值和一次同时旋转。

检验最优性只需再取迹。用正规方程和迹的循环性得

$ "Tr" \( mu A^2 \) = "Tr" \( Delta A \) = J \( A \) . $

于是这个例子的读数可直接从制备的矩阵元得到，无需对两个不相容的态同时选取本征基。
]

#pagebreak()

// 26　把称和序分别读出来
#sheet(12.9pt,10.5pt,17pt)[
= 26　把称和序分别读出来
下面给出一个可重复的四结果实验。用等概率标签 $z = plus.minus 1$ 制备样本。检测器先等概率选择通路 $i = 1 \, 2$，再给出符号 $y = plus.minus 1$。设两条通路的对比度为 $u_1 = u \, u_2 = v$，绝对值不超过一。条件概率为

$ p_z \( i \, y \) = 1 / 4 \( 1 + z y u_i \) . $

对称操作只交换第二路的正负结果。因而不变的预测器在第二路必须给出相同读数。第一路的两个结果仍可分别读出。

#graphic("figures/analyzer.svg")[图 6　四结果实验。实线连接保留的两个独立读数，虚线把第二路的两个结果归入同一类。]

对四个结果依次赋值 $a \, b \, c \, d$。配方得

$ J = frac(u^2 + v^2, 2) - frac(\( a - u \)^2 + \( b + u \)^2 + \( c - v \)^2 + \( d + v \)^2, 4) . $

不受限制时四个平方项可以同时为零。要求 $c = d$ 时，最优共同值为零。由定理 7 得

#numberedeq("39")[$ S = u^2 / 2 \, #h(2em) O = v^2 / 2 \, #h(2em) I = frac(u^2 + v^2, 2) . $]

这组#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Analyzer.lean#L72")[读数]给出可检验的转换。保持判读规则，同时将两种制备的通路#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Analyzer.lean#L104")[交换]，称与序恰好互换，总量不变。

例如 $u = 4 \/ 5 \, med v = 3 \/ 5$ 时，第一组读数为 $\( S \, O \) = \( 8 \/ 25 \, 9 \/ 50 \)$。两路交换后读数为 $\( 9 \/ 50 \, 8 \/ 25 \)$，两次总量均为 $1 \/ 2$。若把两条通路上的符号都抹去，两种制备的结果分布就都成为均匀的通路分布，此时总量降至零。
]

#pagebreak()

// 26.1　从仪器输入到无量纲信息
#sheet(13.1pt,12.8pt,20pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 26.1　从仪器输入到无量纲信息
]
给定两个独立测得的非负、无量纲输入 $x \, y$，把探测器设置为

$ u = sqrt(frac(x, 1 + x + y)) \, #h(2em) v = sqrt(frac(y, 1 + x + y)) . $

记这组实验为 $cal(P) \( x \, y \)$，其最优总增益记为 $i \( x \, y \)$。两种制备的概率均有效。由式（39），

#numberedeq("40")[$ i \( x \, y \) = frac(x + y, 2 \( 1 + x + y \)) < 1 / 2 \, #h(2em) cal(D) \( i \) = frac(2 i, 1 - 2 i) \, #h(2em) cal(D) \( i \( x \, y \) \) = x + y . $]

因而#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Calibration.lean#L66")[只读总量]能恢复和。若分开读取两项，式（39）还给出 $x = 2 S \/ \( 1 - 2 i \)$ 和 $y = 2 O \/ \( 1 - 2 i \)$。若只关心第一个输入，可以关闭第二路的对比度。在此情况下，任一与原实验能双向模拟的记录均可#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Calibration.lean#L77")[恢复]原输入。

== 26.2　重测与保存是两种实验
#strong[重测。] 每个时刻从几何得到当前的 $x_t \, y_t$，然后按上式产生样本。此时须由具体的运动规律检验两次实验能否互相模拟。刻度函数单调不意味着读数守恒。若只比较总量，等式恰与两个原始输入之和保持不变等价。

#strong[保存。] 初次测量后，把实验记录随物质标志运送，另测物质后来发生的形变。只要保存过程允许双向模拟，式（40）就能恢复参考时刻的量。它本身无法报告尚未测量的形变。

这一区别决定怎样使用信息守恒。选取另一条单调标度可以保留同样的辨识能力。为赋予反解以能量单位，还需独立的动力学或实验标定。

反解还涉及误差放大。对两个小于半的读数 $i \, j$，直接相减得

$ \| cal(D) \( i \) - cal(D) \( j \) \| = frac(2 \| i - j \|, \( 1 - 2 i \) \( 1 - 2 j \)) . $

因此接近饱和时，微小的读数差可能对应很大的输入差。在把有限精度结果用于空间外端时，必须跟踪输入端的误差。
]

#pagebreak()

// 27　从局部称序守恒到含引力能量
#sheet(13.35pt,13.85pt,21.67pt)[
#metadata("calibrated") <calibrated>
= 27　从局部称序守恒到含引力能量
#statement[#strong[定理 10（星团的预测实验）]　在第 12 节的每一份爱因斯坦星团数据上，以固有径向距离 $xi$ 标识球，面积半径为 $r_t \( xi \)$。取同一探测长度 $s > 0$。把式（18）的两个通道分别乘以 $4 pi r_t^2 \/ s^2$，作为式（40）的两个输入。记所得总增益为 $I_(t \, xi \, s)$。若对每个球和每个探测长度，这个总增益均与基准相等，则第 13 节独立标定的能量也与基准相等。]

#strong[证明。] 在每个球上先反解，再积分。式（40）给出

#numberedeq("41")[$ D_t \( s \) = integral_0^oo frac(cal(D) \( I_(t \, xi \, s) \), s) thin d xi \, #h(2em) E_t = frac(3, 2 sqrt(2) thin pi^2 G) lim_(s arrow.r oo) s D_t \( s \) . $]

第一式是#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionEnergy.lean#L55")[非负积分恒等式]，因为 $4 pi r_t^2 d xi$ 正是壳层体积。第二式是定理 4。标定先由局部轨道、自旋和法向场方程得到，读数含有结合修正。逐点称序守恒给出所有 $D_t \( s \)$ 相同，故极限相同。这个#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionEnergy.lean#L110")[推理]在扩充非负实数上成立。

为看清引力项的符号，将 $q = d r \/ d xi$ 和壳层能量密度 $epsilon.alt$ 代回式（20）。在有限情形，逐壳积分给出

$ E_t = integral q thin epsilon.alt thin d V_h = integral epsilon.alt thin d V_h - integral \( 1 - q \) epsilon.alt thin d V_h . $

末项为结合修正。由 $q^2 > 2 \/ 3$ 及 $q > 0$，左端有限时两项都有限。若能量无界，则保留非负积分的加法形式，避免无穷大相减。

== 27.1　静态何时足够
在共同的径向标记下，若所有方向的长度固定，则 $r_t^2 = r_0^2$。离开中心半径为正，相邻球上的半径函数及其一、二阶导数均相同。因此两个空间截面曲率相同，实验可用恒等映射双向模拟。先由定理 8 得称序守恒，再用式（41）。这条#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionEnergy.lean#L124")[完整证明]没有规定钟速必须相同。第 12 节的正则中心、零径压和物质条件仍不可省略。
]

#pagebreak()

// 27.2　有限、严格为正与唯一的区别
#sheet(13.52pt,14.61pt,22.6pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 27.2　有限、严格为正与唯一的区别
]
对第 27 节的实验，定理 10 先给出一个共同极限。要有唯一的有限实数报告，充要条件是 $s D_0 \( s \)$ 在充分大的尺度上有共同有限上界。给定这一条件后，报告严格为正当且仅当任选一个固定尺度 $s_(*) > 0$ 有 $D_0 \( s_(*) \) eq.not 0$。这些都是对原始数据可独立检验的判据，见第 15 节。

#strong[有限且有结合修正。] 对尺度为 $a > 0$ 的普卢默型剖面，仪器在所有时刻给出唯一报告 $a \/ \( 16 G \)$，且结合项严格为正。第 13 节的标定与预测实验在同一份#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionExamples.lean#L29")[度规数据]上满足

$ E_(upright(p r o p)) - B_(upright(b i n d)) = a \/ \( 16 G \) . $

#strong[有界读数仍可发散。] 第 17 节的正密度非紧星团满足 $0 lt.eq I_(t \, xi \, s) < 1 \/ 2$。甚至存在一个有限常数，约束全部时刻和尺度上的 $D_t \( s \)$。但质量随半径无界增长，故 $s D_t \( s \)$ 的极限无穷大。这是对新定义的#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionExamples.lean#L40")[直接反例]。把局部量压到有限区间并没有改变体积权重。

具体地，在式（28）的记号下，

$ frac(G m \( r \), r) = frac(lambda Z, L) arrow.r 0 \, #h(2em) frac(G m \( r \), a) = frac(lambda x Z, L) arrow.r oo . $

相对半径的质量下降和累计质量增加能够同时发生。第一项小，并不提供对第二项的一致上界。

#strong[零点与闭合延拓。] 当两个输入为零时，预测增益为#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionExamples.lean#L53")[零]，与平直空区的标定相容。对第 18 节的闭合几何，即使通过式（40）恢复了全部原始局部响应，第 19 节的两个不同正值延拓仍#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionExamples.lean#L59")[同时可行]。没有外端的空间需要说明采用哪一种全切片规则。

因此，定义实验、证明它的读数守恒、证明其能量标定存在唯一有限正值，各自具有不同的检验条件。
]

#pagebreak()

// 28　所有方向的长度与任意形状的曲面
#sheet(13.35pt,14.08pt,22.04pt)[
= 28　所有方向的长度与任意形状的曲面
取一组随动标记识别不同时刻的空间点和切向量。在每个点，用长度标准 $ell > 0$ 和空间度规 $h$ 设置方向实验

$ cal(P)_h \( v \, w \) = cal(P) #scale(x: 120%, y: 120%)[\(] h \( v \, v \) \/ ell^2 \, h \( w \, w \) \/ ell^2 #scale(x: 120%, y: 120%)[\)] . $

记其总增益为 $I_h \( v \, w \)$。用重复的同一方向先恢复长度平方，再作极化，

#numberedeq("42")[$ q \( v \) = ell^2 / 2 cal(D) \( I_h \( v \, v \) \) \, #h(2em) h \( v \, w \) = frac(q \( v + w \) - q \( v \) - q \( w \), 2) . $]

第一式由式（40）直接得到。第二式只用度规的对称双线性。于是对任意两个正定度规 $h \, k$ 有#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Directions.lean#L61")[充要条件]

$ \( forall v \, w \, med I_h \( v \, w \) = I_k \( v \, w \) \) quad arrow.l.r.double quad h = k . $

这精确对应于每一方向都不扩张也不缩小。仅保持体积不够。例如三条正交边按 $2 \, 1 \/ 2 \, 1$ 的比率变形，体积不变，第一条边的长度平方变为原来的四倍。

在三维只需取一组基 $e_1 \, e_2 \, e_3$ 以及三个两两之和。前者给出度规矩阵的三个对角元。后者各自减去对应的两个对角元再除以二，依次给出三个非对角元。这六个设置允许在每个点用同一规则检验各向异性的变化。

== 28.1　全体读数的物理含义
在上述约定下，每个只依赖完整空间度规和固定标记的单值#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Directions.lean#L77")[泛函]都随这族总增益保持不变。此处使用了一整族读数，每个点都允许改变方向。把它们加成一个空间积分，可能失去极化所需的资料。

对重测实验，这族守恒和空间静止等价。它可以传递有关静态的已知事实，不能再充当独立证明空间静止的动力学原理。对存储实验，则先恢复参考度规，再借助独立测得的线性形变 $B$ 得到#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Directions.lean#L85")[变形后的读数] $h \( B v \, B w \)$。
]

#pagebreak()

// 28.2　固定曲面族的霍金质量
#sheet(13.35pt,13.8pt,21.59pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 28.2　固定曲面族的霍金质量
]
令一族随动的光滑闭曲面具有正则的正交邻域。在每个邻域中取曲面为 $z = 0$，度规写为

$ d s^2 = - N^2 d t^2 + B^2 d z^2 + q_(A B) d y^A d y^B \, #h(2em) N \, B > 0 . $

相对于固定的参考面积测度 $d mu$，记面积密度为 $J$。在坐标面积下它为 $sqrt(det q)$。用式（42）得到切平面的格拉姆行列式及法向宽度。取未来零法向量为单位时间法向量加减单位空间法向量，两者内积为负二。定义

$ T = frac(partial_t J, N J) \, #h(2em) H = frac(partial_z J, B J) \, #h(2em) theta_plus.minus = T plus.minus H . $

记 $d A = J d mu \, med A = integral d A \, med R = sqrt(A \/ \( 4 pi \))$。采用霍金质量的球面拓扑归一化 \[28\]，

#numberedeq("43")[$ C = integral theta_(+) theta_(-) thin d A = integral \( T^2 - H^2 \) thin d A \, #h(2em) m_H = frac(R, 2 G) (1 + frac(C, 16 pi)) . $]

若邻域各点的方向实验总量都保持不变，则 $J \, B$ 不变，故 $T = 0$，$H$ 不变。即使钟速依赖时间和位置，仍有#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Surface.lean#L114")[逐面守恒]。于是对整族质量采用同一固定汇总函数，所得读数也#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SurfaceScale.lean#L35")[保持不变]。

不要求静止时，写 $R_t \, C_t$ 为两个几何量，在 $R_u > 0$ 时直接#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Surface.lean#L85")[相减]，

$ m_H \( t \) - R_t / R_u m_H \( u \) = frac(R_t, 32 pi G) \( C_t - C_u \) . $

因此面积半径比只控制其中一部分。另一部分测量两种光膨胀率之积的面积积分如何变化。

此处需有适合的曲面、标记和可积的面积及曲率密度。Lean 处理这些数据给出的行列式、导数、实积分和等式。任意时空中正交邻域的存在及任意曲面族极限的存在都没有被假定为普遍定理。
]

#pagebreak()

// 28.3　形状不受球对称限制的整体伸缩
#sheet(13.52pt,14.9pt,22.6pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 28.3　形状不受球对称限制的整体伸缩
]
#statement[#strong[定理 11（曲面质量的尺度关系）]　设固有时间下空间度规作整体伸缩 $h_t = a_t^2 h_0$。下标零表示参考形状，$a_t > 0$，$v_t = d a_t \/ d t$。对任一满足上一节条件的曲面，记参考面积半径为 $R_0$，时刻 $t$ 的霍金质量为 $M_t$。则]

#numberedeq("44")[$ M_t - a_t / a_u M_u = frac(a_t R_0^3, 2 G) \( v_t^2 - v_u^2 \) . $]

#strong[证明。] 可先从被运送的方向实验恢复参考形状，再以独立测得的伸缩倍率确定当前度规。由行列式及法向宽度，$J_t = a_t^2 J_0$，$B_t = a_t B_0$。于是 $T_t = 2 v_t \/ a_t \, med H_t = H_0 \/ a_t$。代入式（43），可得

$ M_t = frac(a_t R_0, 2 G) (1 - frac(1, 16 pi) integral H_0^2 thin d A_0 + R_0^2 v_t^2) . $

比较两时刻，形状积分抵消，得到#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SurfaceMotion.lean#L60")[式（44）]。此处没有对形状积分作小量展开。

例如，由 $A_0 = 4 pi R_0^2$ 可把两部分分别写成

$ integral T_t^2 thin d A_t = 16 pi R_0^2 v_t^2 \, #h(2em) integral H_t^2 thin d A_t = integral H_0^2 thin d A_0 . $

第一项保留速度平方，第二项中平均曲率平方的伸缩与面积的伸缩精确抵消。

== 28.4　外端极限
若沿同一曲面族 $R_0 arrow.r oo$ 且 $M_u$ 有有限极限，则 $M_t$ 有有限极限的#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SurfaceScale.lean#L118")[充要条件]为 $v_t^2 = v_u^2$。此时两个极限按尺度之比变化。否则右边随半径的三次方无界增长。这个条件检验第二个极限能否存在，不能保证第一个极限存在。对有限曲面，速度项无须消失。
]

#pagebreak()

// 28.5　非均匀伸缩下的球面读数
#sheet(13.52pt,14.71pt,22.6pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 28.5　非均匀伸缩下的球面读数
]
用无量纲随动标记 $x$，把参考面积半径和径向宽度记作 $R_0 \( x \) \, X_0 \( x \)$。记录两组实验，输入分别为 $\( R_0 \, X_0 \) \/ ell$ 和 $\( R_0 \, 2 X_0 \) \/ ell$。设两组记录均可与原实验双向模拟。将保存的两个总量用式（40）反解为 $d_1 \, d_2$，则

$ R_0 = ell \( 2 d_1 - d_2 \) \, #h(2em) X_0 = ell \( d_2 - d_1 \) . $

在邻域中恢复函数即可恢复其导数。只用第一种设置，长度对 $\( 1 \, 2 \)$ 和 $\( 2 \, 1 \)$ 无法#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Rods.lean#L70")[区分]。

给定测得的切向和径向伸缩 $lambda \, beta > 0$ 及钟速 $N > 0$。令 $R = lambda R_0 \, med X = beta X_0$，并取 $U = R_0 partial_t lambda \/ N \, med Q = partial_x \( lambda R_0 \) \/ X$。由球面对称下的式（43），$m = R \( 1 + U^2 - Q^2 \) \/ \( 2 G \)$。在同一标记处相减，

#numberedeq("45")[$ m_t - lambda_t / lambda_u m_u = frac(R_t, 2 G) (U_t^2 - U_u^2 + Q_u^2 - Q_t^2) . $]

这条#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Deformation.lean#L94")[重建式]区分了速度和径向梯度。若外端 $m_u arrow.r M$、$lambda_t \/ lambda_u arrow.r b$ 均有限，则 $m_t arrow.r E$ 当且仅当右边趋于 $E - b M$。这个#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Deformation.lean#L115")[判据]也允许两项修正相互抵消。

为明确形变测量的负担，代入两个读数后有

$ Q = frac(\( partial_x lambda \) \( 2 d_1 - d_2 \) + lambda \( 2 partial_x d_1 - partial_x d_2 \), beta \( d_2 - d_1 \)) . $

这要求标记和刻度在邻域内一致，且参考径向宽度非零。仅有单个球上的两个数，无从得到这里的空间导数。

当两种伸缩恒等于一时，速度项为零，梯度固定。逐球读数及其任意固定的#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Deformation.lean#L140")[整体函数]遂保持不变。
]

#pagebreak()

// 29　无外端的闭合系统
#sheet(13.35pt,13.66pt,21.37pt)[
= 29　无外端的闭合系统
取正的二阶光滑尺度因子 $a \( t \)$，用随动固有时间定义 $v = dot(a)$。考虑整个三维球面上的时空

$ d s^2 = - d t^2 + a^2 \( t \) \( d chi^2 + sin^2 chi thin d Omega^2 \) \, #h(2em) 0 lt.eq chi lt.eq pi . $

随动球的面积半径为 $R = a sin chi$，法向速度为 $v sin chi$，单位径向导数为 $cos chi$。式（45）所用的球质量和爱因斯坦方程的法向分量给出

#numberedeq("46")[$ m \( t \, chi \) = M \( t \) sin^3 chi = frac(4 pi, 3) R^3 rho \, #h(2em) M \( t \) = frac(a \( 1 + v^2 \), 2 G) . $]

这里 $M$ 是赤道质量，也是这族球的#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ProperRound.lean#L59")[最大质量]。它含有空间曲率和运动两项。球的有效体积 $4 pi R^3 \/ 3$ 与弯曲空间内半球的固有体积不同，必须说明全空间如何计量。

== 29.1　给两个半球同样的权重
从两极各自向赤道累加质量变化，得到全切片的无向总变差

$ E_(upright(v a r)) = integral_0^pi \| partial_chi m \| thin d chi = 2 M . $

因 $partial_chi m = 3 M sin^2 chi cos chi$，前半段上升，后半段下降。分段积分得到#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedVariation.lean#L64")[上式]。有向变化从零又回到零，故其积分为#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedVariation.lean#L81")[零]。

若要求各单调半球按峰值减极点值计量，且两半球可加，则整个读数#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedVariation.lean#L73")[唯一]为两倍峰值。这个唯一性取决于给定的两个计量规则。闭合几何本身没有规定必须采用它们。

在这个均匀模型中还可直接比较物质固有能量 $E_(upright(m a t)) = 2 pi^2 a^3 rho$。式（46）给出

$ frac(2, 3 pi) E_(upright(m a t)) = M \, #h(2em) frac(4, 3 pi) E_(upright(m a t)) = E_(upright(v a r)) . $

这说明为什么即使所有局部观测者都同意物质密度，仍需说明空间整体读数采用的体积与方向约定。
]

#pagebreak()

// 29.2　无碰撞粒子怎样提供尺度信息
#sheet(13.52pt,14.9pt,22.6pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 29.2　无碰撞粒子怎样提供尺度信息
]
考虑均匀各向同性的无碰撞物质 \[29\]。用有限组动量大小及权重表示其能谱，方向已作各向同性平均。对单个自由粒子，令 $epsilon > 0$ 为随动标架中的能量，$bold(p)$ 为空间动量，$m_(*)$ 为静质量。在连通开时间区间内，质量壳关系和测地线时间分量为

$ epsilon^2 = m_(*)^2 + \| bold(p) \|^2 \, #h(2em) epsilon dot(epsilon) + v / a \| bold(p) \|^2 = 0 . $

第二式的系数由度规的#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Redshift.lean#L29")[联络]给出。用乘积求导，两项正好抵消，得到

#numberedeq("47")[$ frac(d, d t) [a^2 \( epsilon^2 - m_(*)^2 \)] = 0 \, #h(2em) epsilon \( t \) = sqrt(m_(*)^2 + k^2 \/ a_t^2) \, quad k = a_r \| bold(p)_r \| . $]

参考时刻记为 $r$。这里的#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Redshift.lean#L59")[红移]允许每个粒子的能量发生变化。只使用了自由运动的局部方程和能量为正的质量壳分支。

具体的零导数为

$ 2 a v \( epsilon^2 - m_(*)^2 \) + 2 a^2 epsilon dot(epsilon) = 2 a v \| bold(p) \|^2 - 2 a v \| bold(p) \|^2 . $

在参考时刻计算常量即可选定式（47）的非负根。动量为零的有质量粒子也包含在推导中，全程没有除以动量。

== 29.3　记录物质的占据数
将粒子按静质量和参考动量分组。令 $N_i \( t \)$ 为第 $i$ 组的非负总权重。用 $cal(P) \( N_i \( t \) \, 0 \)$ 测其总增益 $I_(i \, t)$。若两时刻的粒子能逐个配对，且每个粒子的统计权重不变，有限和换序给出相同的输入，故实验#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/KineticGas.lean#L54")[等价]，定理 8 适用。

这项实验记录粒子数或统计权重。粒子的可追踪性是物质模型提供的条件。它既没有规定群体的能量，也不适用于任意有产生、湮灭或组间散射的源。
]

#pagebreak()

// 29.4　以早期实验预测晚期的引力质量
#sheet(13.35pt,11.52pt,18.63pt)[
#metadata("particles") <particles>
#[#show heading.where(level:2):it=>firstsub(it.body)
== 29.4　以早期实验预测晚期的引力质量
]
#statement[#strong[定理 12（无碰撞谱的伸缩界）]　在第 29.2、29.3 节的条件下，设两时刻均满足法向爱因斯坦方程，源密度为 $rho_t = sum_i N_i \( t \) epsilon_i \( t \) \/ \( 2 pi^2 a_t^3 \)$。若 $a_t gt.eq a_r$，则]

#numberedeq("48")[$ M_t = frac(2, 3 pi) sum_i cal(D) \( I_(i \, r) \) sqrt(m_i^2 + k_i^2 / a_t^2) \, #h(2em) a_r / a_t M_r lt.eq M_t lt.eq M_r . $]

#strong[证明。] 由称序守恒和式（40），晚期权重由早期总增益反解。式（47）给出各组能量。代入式（46），球的有效体积除以全空间体积给出系数。逐项平方比较得到伸缩界。#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GasFromTracks.lean#L43")[完整推导]只用两时刻的场约束和其间的自由运动。

令 $b = a_r \/ a_t$。单粒子的上下界分别来自

$ epsilon_r^2 - epsilon_t^2 = \( 1 - b^2 \) k^2 \/ a_r^2 \, #h(2em) epsilon_t^2 - b^2 epsilon_r^2 = \( 1 - b^2 \) m_(*)^2 . $

两个右端都非负。先取正根，再乘各组非负权重求和，可避免把混合谱当成单一幂律。

#graphic("figures/kinetic.svg")[图 7　横轴为尺度比，纵轴为质量比。零动量尘埃和无质量粒子分别达到上下界。中间一条曲线取参考动量等于静质量。]

两个界均可#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GasFromTracks.lean#L63")[取到]。全切片的 $E_(upright(v a r))$ 同样满足#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedVariation.lean#L86")[这对界]。固定尺度给出相同质量。这是对满足假设的两个事件的结论，并未断言单靠上述粒子就能维持一个永恒静止的闭合宇宙。
]

#pagebreak()

// 30　同一宇宙两次膨胀到相同大小
#sheet(13.52pt,14.52pt,22.6pt)[
= 30　同一宇宙两次膨胀到相同大小
第 29 节利用了无碰撞物质的具体运动规律。下面在同一条闭合宇宙历史中改变检验方式。允许实验者先选择任意守恒信息，再告知当前切片的全部内禀几何和膨胀方向。即使有这些资料，仍可能无法恢复当前的引力质量。

== 30.1　选取一个处处正的尺度
在第 29 节的度规中，用一个固定长度及相应光行时间作单位。取

#numberedeq("49")[$ a \( t \) = 1 + frac(4 sin \( 2 t \) - sin \( 3 t \) - sin t, 128) . $]

直接求导得到

$ v \( t \) = frac(8 cos \( 2 t \) - 3 cos \( 3 t \) - cos t, 128) \, #h(2em) w \( t \) = frac(- 16 sin \( 2 t \) + 9 sin \( 3 t \) + sin t, 128) . $

其中 $w = dot.double(a)$。由正弦函数的界，

$ 61 / 64 lt.eq a \( t \) lt.eq 67 / 64 \, #h(2em) \| w \( t \) \| lt.eq 13 / 64 . $

这些#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScalarCycle.lean#L42")[一致估计]在所有实时间上成立。每个空间切片都是三球面，内禀距离是单位球面大圆距离的 $a \( t \)$ 倍。它#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ObservedCycle.lean#L24")[紧致、完备且无边界]。极坐标中的两极是规则点。这里的完备性指切片的内禀距离。没有把它替换成四维测地线完备性的断言。

式（49）使用三个频率有一个直接理由。在 $t = 0 \, pi$，所有正弦项同时消失。对导数，偶频项保持原符号，两个奇频项同时变号。偶频项的振幅大于两个奇频项振幅之和，所以两个斜率既不相等又都为正。

下一步需要验证这条几何历史确实可以由系统内部的物质产生。只给出尺度曲线，无法排除外部装置在控制膨胀。
]

#pagebreak()

// 30.2　内部标量场与主能量条件
#sheet(13.35pt,13.78pt,21.56pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 30.2　内部标量场与主能量条件
]
计算正交标架中的爱因斯坦张量，零能流的密度和各向同性压力为

#numberedeq("50")[$ rho = frac(3 \( 1 + v^2 \), 8 pi G a^2) \, #h(2em) p = - frac(1 + v^2 + 2 a w, 8 pi G a^2) . $]

由 $a \| w \| lt.eq \( 67 \/ 64 \) \( 13 \/ 64 \) < 1$，可知 $\| 1 + v^2 + 2 a w \| < 3 \( 1 + v^2 \)$，故 $rho > \| p \|$。因此严格主能量条件#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScalarCycle.lean#L58")[处处成立]。

参照标量场重建方法 \[30\]，用场变量 $z$ 定义两个固定函数

$ K \( z \) = rho \( z \) + p \( z \) \, #h(2em) V \( z \) = frac(rho \( z \) - p \( z \), 2) . $

两个函数均严格为正。取物质拉格朗日密度的标量部分为

$ cal(L) = - 1 / 2 K \( phi \) g^(a b) partial_a phi partial_b phi - V \( phi \) . $

对解 $phi = t$，密度和压力分别为 $K \/ 2 + V$ 与 $K \/ 2 - V$。场方程化为

$ 3 v K \/ a + K' \/ 2 + V' = 0 . $

代入式（50）求导，含加速度的两项和其余项分别抵消。这一#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScalarCycle.lean#L80")[直接检验]没有调用全局能量守恒。两个系数只取决于场值。度规与物质的#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScalarCycle.lean#L113")[联立方程]在规则坐标域内成立，在两极按光滑性延拓。

事实上 $K' \/ 2 + V' = rho'$，而

$ rho' = frac(3 v, 4 pi G a^3) [a w - \( 1 + v^2 \)] \, #h(2em) K = frac(1 + v^2 - a w, 4 pi G a^2) . $

两式直接给出抵消，包括 $v = 0$ 的转折时刻。

球上的压力功 $dot(m) = - 4 pi p R^2 dot(R)$ 可由度规和局部场方程#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ProperRound.lean#L75")[导出]。它允许球质量在没有外界交换时变化。
]

#pagebreak()

// 30.3　两个可区分的质量读数
#sheet(12.9pt,10.5pt,17pt)[
#metadata("cycle") <cycle>
#[#show heading.where(level:2):it=>firstsub(it.body)
== 30.3　两个可区分的质量读数
]
选取 $t = 0$ 与 $t = pi$。由式（49），

$ a \( 0 \) = a \( pi \) = 1 \, #h(2em) v \( 0 \) = 1 \/ 32 \, #h(2em) v \( pi \) = 3 \/ 32 . $

两个时刻均处于膨胀阶段。所有内禀距离和第 28 节所有空间方向读数均相同。式（46）给出

#numberedeq("51")[$ M \( 0 \) = frac(1025, 2048 G) \, quad M \( pi \) = frac(1033, 2048 G) \, quad M \( pi \) - M \( 0 \) = frac(1, 256 G) . $]

#graphic("figures/cycle.svg")[图 8　同一解的尺度与运动贡献。两个标记处的尺度均为一。下图扣除静止项，放大显示速度平方引起的差值。]

下图的纵坐标由式（46）减去固定尺度下的静止项得到，

$ 2048 G M \( t \) - 1024 a \( t \) = 1024 a \( t \) v \( t \)^2 . $

两个标记处的纵坐标为 $1$ 和 $9$。二者相减再除以 $2048 G$，就是式（51）的质量差。

这项#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Return.lean#L43")[差值]可以用附录 D.4 的局部观测#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Return.lean#L32")[恢复]，不依赖远处散射或外端通量。对覆盖两个半球的规则，$E_(upright(v a r)) \( pi \) - E_(upright(v a r)) \( 0 \) = 1 \/ \( 128 G \)$，差值也#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedVariation.lean#L104")[严格为正]。

图中两条曲线取自解析式。等尺度和质量差的证明使用精确三角函数值，与绘图采样及数值容差无关。
]

#pagebreak()

// 30.4　改变守恒定义也无法区分这两个事件
#sheet(13.52pt,14.9pt,22.6pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 30.4　改变守恒定义也无法区分这两个事件
]
#statement[#strong[定理 13（同一历史的不可重建性）]　令 $I$ 在同一历史上为常量，值域为任意集合。令 $L$ 是当前内禀几何和膨胀符号的任意单值函数。不存在一个对式（49）的所有时刻都给出 $M = F \( I \, L \)$ 的函数。这个结论也适用于 $E_(upright(v a r))$。]

#strong[证明。] 整条历史上守恒的任何量在这两个时刻必有相同的值。由式（51），几何和符号相同，质量却不同，直接违反第 22 节的因子分解判据。这个#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ObservedCycle.lean#L50")[反例]对任意多个守恒量组成的记录也成立。不论估计函数怎样选，两次误差绝对值中至少一个达到

$ 1 / 2 \| M \( pi \) - M \( 0 \) \| = 1 \/ \( 512 G \) . $

用 $c$ 表示这个共同估计值。三角不等式给出

$ \| M \( pi \) - M \( 0 \) \| lt.eq \| M \( pi \) - c \| + \| M \( 0 \) - c \| lt.eq 2 max_(t in { 0 \, pi }) \| M \( t \) - c \| . $

取两质量的中点即达到这个#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Return.lean#L73")[最优下界]。这也是第 24.3 节的实际应用。以完整事件为输入，点对总增益为一。只保留上述资料，两个事件被合并，总增益#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ObservedCycle.lean#L35")[降为零]。

== 30.5　结论覆盖哪些全切片规则
令 $f \( chi \) = sin^3 chi$。只要在单位尺度下有 $H \( 1 \, c f \) = c H \( 1 \, f \)$ 对一切 $c > 0$ 成立，且 $H \( 1 \, f \) eq.not 0$，则规则 $H \( a \, m \)$ 对式（51）的两个事件给出不同答案。这个#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Return.lean#L100")[结论]只需沿一条射线齐次。

加入独立测得的 $v^2$，式（46）立即#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Return.lean#L114")[恢复]质量。反例没有排除含变化率、物态方程、历史信息或其他计量定义的关系。它排除了仅靠重新命名或增加守恒标签来补回当前运动状态的做法。
]

#pagebreak()

// 31　静态能量的标定选择
#sheet(13.35pt,13.68pt,21.41pt)[
= 31　静态能量的标定选择
上面的反例涉及运动。对每个方向的长度都固定的系统，还有一个独立问题。若两台局部仪器在所有可用标准体上都给出相同的数，把它们移到标准体以外的系统时，是否必然仍相同？

== 31.1　空间和潮汐两种局部读数
用球对称正交标架，沿用第 12 节的曲率张量次序。记单位角向量为 $e_theta \, e_phi.alt$，单位时间向量为 $e_0$。取两种有质量量纲的组合

$ m = frac(r^3, 2 G) cal(R)_(theta phi.alt phi.alt theta) \, #h(2em) m_(upright(a c t)) = r^3 / G cal(R)_(theta 00 theta) . $

前者使用时空曲率的角向截面，后者来自角向潮汐加速度。径向爱因斯坦方程给出

#numberedeq("52")[$ m_(upright(a c t)) - m = 4 pi r^3 p_r . $]

#strong[推导。] 在该标架下，径向爱因斯坦张量分量为 $2 cal(R)_(theta 00 theta) - cal(R)_(theta phi.alt phi.alt theta)$。乘以 $r^3 \/ \( 2 G \)$ 并用 $G_(hat(r) hat(r)) = 8 pi G p_r$ 即得#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/TidalChoice.lean#L26")[压力项]。

所以两者通过第 12 节所有#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/TidalChoice.lean#L34")[零径压标定]。这两个读数直接使用度规、正交标架及曲率。给作用量增添不改变本体方程和相同物理解的端点项，不影响任一局部数值。它们也无须正则哈密顿量、净引力通量或远处光线。

具体地，零径压时两台仪器在每个半径上都满足

$ m_(upright(a c t)) = m = frac(r, 2 G) \( 1 - q^2 \) . $

由于 $q$ 来自球的半径和径向长度，这个等式把压力响应的检验与第 13 节的轨道标定联系起来。标准体上的相等本身没有测量对非零压力的灵敏度。

离开零径压类，式（52）指定了检验两者差异的方法。若希望选择其中一种作为物理能量，必须说明对压力的响应和整体汇总规则。
]

#pagebreak()

// 31.2　静止空间中的压力变化
#sheet(13.52pt,14.9pt,22.6pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 31.2　静止空间中的压力变化
]
#statement[#strong[命题 14（同一标定域的两种延拓）]　存在一个闭合系统，各方向长度及所有空间曲率预测实验的总量均不变。用式（52）给出的两种局部读数可构造两个正的全切片读数。二者在零径压标准上相容，在该系统中一个恒定，另一个随时间变化。]

#strong[证明。] 取第 18 节的解。令 $b = delta tanh \( t \/ a \)$，钟速 $N = 1 + b cos chi$，面积半径 $r = a sin chi$。将式（29）代入两种局部仪器，得到

$ m = frac(a sin^3 chi, 2 G) \, #h(2em) m_(upright(a c t)) = - frac(a b cos chi sin^3 chi, G N) . $

两个表达式在极点连续取零。由于 $N gt.eq 3 \/ 4$，二者均有界。以 $norm(f)_oo = sup_(0 lt.eq chi lt.eq pi) \| f \( chi \) \|$ 汇总，比较

$ E_(upright(a n g)) = norm(m)_oo \, #h(2em) E_(upright(m i x)) = 1 / 2 \( norm(m)_oo + norm(m_(upright(a c t)))_oo \) . $

在第一种规则下 $E_(upright(a n g)) = a \/ \( 2 G \)$。在 $t = 0$ 时潮汐读数处处为零，故 $E_(upright(m i x)) = a \/ \( 4 G \)$。到 $t = a$ 时，取 $chi = pi \/ 3$ 已有非零潮汐读数，故混合值#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/TidalChoice.lean#L140")[严格增大]。空间度规和角向实验并无变化。

在这个例子中 $p_r = \( 2 \/ N - 3 \) \/ \( 8 pi G a^2 \)$。把它代入式（52）便可同时核对两种读数的相对符号和系数。压力项的大小会随钟速变化，而每个球的面积都不变。

混合值只是标定不充分的检验量。命题没有认定它是自然界选定的总能量。若独立指定只取角向球质量，空间静止足以给出守恒。若只要求与零径压标准相容，则尚未确定该选择。
]

#pagebreak()

// 32　第二部分小结
#sheet(13.52pt,14.9pt,22.6pt)[
= 32　第二部分小结
== 32.1　称与序能否用同一种量测量
可以，前提是指定两种制备、对称操作和可取得的读数。式（34）用两次优化分别给出不变观测的预测增益和剩余增益。两项相加与对称类的选择无关。改变对称类或提高分辨率，可以逐项测量二者的转换。

对可双向模拟的完整实验，总量严格守恒。证明同时适用于量子代数、完整经典引力数据和具有经典记录的量子系统。要推广到所有物理孤立系统，还要有适用的态空间、演化和完整观测条件。本文没有建立普遍的量子引力演化理论。

== 32.2　静态能否推出总能量守恒
给定有独立几何标定的星团，式（41）把局部称序守恒传递到包含结合修正的能量。对固定随动曲面，式（43）给出另一条不预设时间平移对称的证明。空间静止仍不能保证任一外端极限有限，也不能在闭合宇宙中选定唯一的汇总规则。第 31 节说明，即使通过相同的标定，压力响应仍可能不同。

== 32.3　运动时还需要哪些数据
已知几何的伸缩率和空间梯度时，式（44）、（45）给出质量差。已知无碰撞能谱时，式（48）用守恒的占据实验和当前尺度给出质量及最优界。

式（51）对同一历史上的任何守恒标签给出反向检验。只提供当前内禀几何和膨胀方向，连两个可测的质量值也无法区分。因此应先给出实际的能量读数，再检验守恒信息和尺度是否足以恢复它。这个顺序避免把目标守恒律写入信息定义。
]

#pagebreak()

// 33　第三部分　把变化率放进实验
#sheet(13.7pt,15.3pt,22pt)[
= 33　第三部分　把变化率放进实验
第 30 节给出了一次直接检验。把同一个闭合宇宙交给两组观察者，两组看到相同的空间度规，携带同一份守恒记录，却读出不同的引力质量。两次观察都处在膨胀阶段。缺少的量首先是空间尺度对固有时间的导数。

== 33.1　三种可以分别失败的实验
#strong[制备。] 同时记录物质和几何。用较早一次实验的总预测增益标定后来的探测器。若切片丢失可分辨的历史，改变探测器方向未必能补救。第 35 节给出全制备守恒的充要条件。

#strong[局部引力。] 取光滑空间二面，以面积半径 $R = sqrt(A \/ \( 4 pi \))$ 为单位。在面上逐点测量两个法向的伸缩。用平直时空中的弯曲面片和弱场圆轨道校准读数。第 36 至 38 节给出两种分辨率下的结果。

#strong[整体。] 沿覆盖空间的一列嵌套曲面读取质量。要求每一段的账面量非负、拼接可加，并至少覆盖两端质量变化的绝对值。第 39 节确定每条路径上的最小值。第 42 节说明更换路径的代价。

== 33.2　需要区分的两个问题
给定当下的尺度和两法向变化率，能否重建质量？这是标定问题。只给早期制备和后来的尺度，能否预报后来的变化率？这是动力学问题。第 40 节在一个粒子模型中同时回答两问。第 41 节证明在另一类解中，连整个体积历史都不足以作同样的预报。

下文取 $c = 1$、$G > 0$ 和时空号差 $\( - \, + \, + \, + \)$。静态沿用各空间方向长度均不变的定义。
]

#pagebreak()

// 34　带变化率的对称与有序信息
#sheet(13.7pt,15.3pt,22pt)[
#metadata("rates") <rates>
= 34　带变化率的对称与有序信息
沿用式（33）的等概率标签和平方损失。在每次试验中再等概率选择一个臂。信号臂保留标签和制备的配对，对照臂从汇总制备独立抽样并随机赋予标签。两臂的二阶矩相同，对照臂的标签均值为零。因此有#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Balanced.lean#L44")[双臂增益]

#numberedeq("53")[$ J_2 \( A \, B \) = frac(2 L \( A \) - Q \( A \) - Q \( B \), 2) \, quad I = sup J_2 = 1 / 2 sup J . $]

无量纲单位是相对零预测的均方损失下降量。由零读数和非负风险，$0 lt.eq I lt.eq 1 \/ 2$。实验至少需要同一系统的重复制备，或能提供这些统计量的理论状态。

== 34.1　伸缩率选择哪一种对称
局部标尺长度为 $ell$。把其沿单位法向 $n$ 的变化率写成 $x = R thin n \( log ell \)$。这里 $R$ 是独立测得的面积半径。对球面的角向标尺，这给出 $x = n \( R \)$。把该速率当作一次实验的共同设置。取一条直线及其反射

#numberedeq("54")[$ V_x = { \( A \, x A \) } \, #h(2em) cal(R)_x = frac(1, 1 + x^2) mat(delim: "(", 1 - x^2, 2 x; 2 x, x^2 - 1) . $]

变换作用于读数对，保持汇总二次代价。由#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Reflection.lean#L40")[不动点计算]，$V_x$ 恰是其不变读数。这里测量的是两个实验通道之间的反射对称，不能把它直接解释成时空中某个等距群的维数。

令 $C \, D$ 表示读数对，$L_2 \, Q_2 \, B_2$ 由式（53）及极化确定。定义

#numberedeq("55")[$ S_x = sup_(C in V_x) J_2 \( C \) \, quad O_x = inf_(C in V_x) sup_D { 2 L_2 \( D \) - 2 B_2 \( C \, D \) - Q_2 \( D \) } . $]

一个实验限制预测模板，另一个优化模板之外的剩余信号。两项定义都不调用引力质量。
]

#pagebreak()

// 34.2　两种独立优化为何相加
#sheet(13.7pt,15.3pt,22pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 34.2　两种独立优化为何相加
]
#statement[#strong[定理 15（带变化率的分解）。] 允许实线性组合读数。对任意有限的 $x$，两项均非负，且]

#numberedeq("56")[$ S_x = frac(I, 1 + x^2) \, #h(2em) O_x = frac(x^2 I, 1 + x^2) \, #h(2em) S_x + O_x = I . $]

#strong[证明。] 对固定模板 $C$，式（55）的内层目标等于 $J_2 \( C + D \) - J_2 \( C \)$。当 $D$ 取遍全部读数时，上确界为 $I - J_2 \( C \)$。再取下确界得到总和。这里用到了可平移的读数集合，未用最优读数的存在。

在权重为 $\( u \, w \) eq.not \( 0 \, 0 \)$ 的直线上，式（53）化为

$ J_2 \( u A \, w A \) = u L \( A \) - frac(u^2 + w^2, 2) Q \( A \) . $

当 $u eq.not 0$ 时，作可逆代换 $A' = \( u^2 + w^2 \) A \/ u$，右端为 $u^2 J \( A' \) \/ \[ 2 \( u^2 + w^2 \) \]$。当 $u = 0$ 时，零模板已达到最大值。于是

$ S \( u \, w \) = frac(u^2 I, u^2 + w^2) \, #h(2em) O \( u \, w \) = S \( - w \, u \) . $

取 $\( u \, w \) = \( 1 \, x \)$ 得证。这个#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Balanced.lean#L127")[正交读法]还给出了第二种测序方法，直接在正交臂上优化即可。

== 34.3　与被测系统的关系
若两种制备完全相同，$I = 0$，所有#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Readings.lean#L96")[读数都为零]。若制备可无误区分，$I = 1 \/ 2$。改变参照制备会改变数值。即使系统不变，只旋转模板也能在两臂间转移增益。

因此应随数据报告标签、参照、允许读数和标尺。式（56）先解决同一时刻的优化问题。它本身尚未说明两个时刻的 $I$ 为何相等。
]

#pagebreak()

// 34.4　由第二个方向恢复符号
#sheet(13.7pt,15.3pt,22pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 34.4　由第二个方向恢复符号
]
单独的 $S_x$ 无法区分收缩与膨胀。将两臂相对方向转过四十五度，使用 $\( 1 + x \, x - 1 \)$，把这一对称读数记为 $D_x$。由式（56）的推导，

#numberedeq("57")[$ 2 D_x - I = 2 x S_x \, #h(2em) \( 2 S_x - I \)^2 + \( 2 D_x - I \)^2 = I^2 . $]

#statement[#strong[定理 16（圆判据）。] 已知 $I > 0$。两读数 $\( s \, d \)$ 来自唯一有限变化率，当且仅当 $s > 0$ 且它们满足式（57）的圆方程。此时]

#numberedeq("58")[$ x = frac(2 d - I, 2 s) \, #h(2em) x^2 = I / s - 1 . $]

#graphic("figures/rate.svg")[图 9　读数随有符号变化率移动。右图的空点对应无穷变化率的极限。]

#strong[证明。] 将第一个反演式代入圆方程，约去 $4 s$，得到 $s \( 1 + x^2 \) = I$。于是两个读数都吻合。必要性由式（57）给出。#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Readings.lean#L76")[正读数条件]排除了图中空点。
]

#pagebreak()

// 34.5　不同探测尺度之间的约束
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 34.5　不同探测尺度之间的约束
]
固定几何和制备，取 $I > 0$。改变探测臂的无量纲倍率 $lambda$，把 $x$ 换成 $lambda x$。对任意非零倍率，式（58）给出同一不变量

#numberedeq("59")[$ frac(I \/ S_(lambda x) - 1, lambda^2) = x^2 \, #h(2em) S_(lambda x) gt.eq I \/ 2 quad arrow.l.r.double quad \| lambda x \| lt.eq 1 . $]

只要测得一次非零参照，便可比较任意两档探测器。若半增益附近的数据不服从这条曲线，应先检查噪声、参照漂移和标签重排。这里调节的是仪器倍率。把天体本身放大时，曲率和变化率还会发生变化。

若第 35 节的守恒条件成立，且 $x$ 随固有时间可微，#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Inversion.lean#L64")[两项的转移率]为

#numberedeq("60")[$ dot(O)_x = - dot(S)_x = frac(2 I x dot(x), \( 1 + x^2 \)^2) . $]

零速度时一阶转移消失，即使加速度不为零。由此可见，不能从对称增益的瞬时平坦推断空间静态。

== 34.6　误差区间
设 $I in \[ l \, j \]$、$s in \[ a \, b \]$ 且 $l gt.eq 0$、$a > 0$。不作小误差展开即可得到#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Inversion.lean#L81")[区间]

$ max \( 0 \, l \/ b - 1 \) lt.eq x^2 lt.eq j \/ a - 1 . $

如另有 $d in \[ u \, v \]$，则对 $\( 2 u - j \) \/ \( 2 a \)$ 和 $\( 2 u - j \) \/ \( 2 b \)$ 取较小者为下界。上界用 $2 v - l$ 代替分子并取较大者。#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Inversion.lean#L88")[符号界]在分子跨过零时仍然有效。若对称读数的区间触及零，不能据此给出有限的速度上界。
]

#pagebreak()

// 35　守恒需要什么样的切片
#sheet(13.7pt,15.3pt,22pt)[
= 35　守恒需要什么样的切片
同一物理历史上的可观测量构成一个代数，允许其中包含描述度规和物质相对关系的量。两种制备给出历史上的均值和二次代价。切片 $t$ 上的读数 $B$ 作为历史问题写成 $j_t B$。制备标签和相应的两阶统计取自同一实验。

$ L_t \( B \) = L \( j_t B \) \, #h(2em) Q_t \( B \) = Q \( j_t B \) . $

#strong[切片完备条件。] 对每一个完整的孤立系统，在每个可用于比较的完整时刻，历史读数都能由切片读数按汇总均方误差任意逼近。数学条件是

#numberedeq("61")[$ forall A \, med forall epsilon.alt > 0 \, quad exists B \, #h(2em) Q \( A - j_t B \) < epsilon.alt . $]

这一判据可由第 44.1 节的独立物理假说推出。它借鉴局域量子场论中的时间切片公理 \[31\]，只要求制备所用半范数下的稠密性。它不要求反演整个时空，也没有出现能量、对称增益或群作用。

== 35.1　无需最优预测器的证明
记历史和切片上单臂增益的上确界为 $J_(*) \, J_t^(*)$。限制观测只能使后者减小。二次型的#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Slice.lean#L54")[平行四边形恒等式]给出

$ J \( B' \) + J \( 2 A - B' \) = 2 J \( A \) - 2 Q \( A - B' \) \, #h(2em) B' = j_t B . $

从而

#numberedeq("62")[$ 0 lt.eq J_(*) - J_t^(*) lt.eq 2 \[ J_(*) - J \( A \) \] + 2 Q \( A - j_t B \) . $]

先使第一项任意小，再应用式（61）。得到 $I_t = J_(*) \/ 2$。任意两个时刻可使用#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Slice.lean#L80")[不同的变化率]，两项之和仍相等。

为什么只要求逼近单个读数？给定误差，先找一项接近最优的历史读数，再只为它选择一个切片读数。两次选择都允许依赖误差。反过来，若两个时刻的仪器同时漏掉同一项，互相比对可能一直相等。因此必须说明是否也和完整历史比对。
]

#pagebreak()

// 35.2　用微弱制备寻找丢失的方向
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 35.2　用微弱制备寻找丢失的方向
]
要检验式（61）是否过强，固定归一化正泛函 $omega$。这里“态”只要求在平方上非负、可加且单位期望为一，无需假设正规性或迹性。取自伴读数 $H$ 满足 $omega \( H \) = 0$，并记 $q \( X \) = omega \( X^2 \)$。对振幅 $eta eq.not 0$ 制备一对新态

#numberedeq("63")[$ omega_plus.minus \( Y \) = frac(omega \( \( 1 plus.minus eta H \) Y \( 1 plus.minus eta H \) \), D_eta) \, #h(2em) D_eta = 1 + eta^2 q \( H \) . $]

这里 $H$ 是制备方向。对 $Y = B^(*) B$，分子是平方的期望。两种制备的分母因中心化而相同。自伴元上的实齐次性可由#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Observables.lean#L64")[正性]推出。

用这对态计算式（33），把读数写成 $2 eta X$。直接展开，不交换因子的次序，得

#numberedeq("64")[$ frac(D_eta J \( 2 eta X \), 4 eta^2) = q \( H \) - q \( X - H \) - eta^2 omega \( H X^2 H \) . $]

切片映射 $j$ 保单位、乘积、星运算和实线性。记该对态的双臂切片总量为 $I_j \( eta \)$。从制备与读数构造

#numberedeq("65")[$ cal(L)_j \( eta \) = q \( H \) - frac(D_eta I_j \( eta \), 2 eta^2) med arrow.r med inf_B q \( j B - H \) . $]

#strong[证明。] 缩放读数是双射。式（64）使左端等于 $q \( j B - H \) + eta^2 omega \( H \( j B \)^2 H \)$ 对 $B$ 的下确界。第二项非负。先固定一个让第一项逼近下确界的读数，再令振幅趋零，便得#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Sensitivity.lean#L27")[极限]。无需交换极限与无穷维优化。
]

#pagebreak()

// 35.3　守恒的充要判据
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 35.3　守恒的充要判据
]
#statement[#strong[定理 17（全制备判据）。] 在式（63）的实星代数框架内，给定保单位的切片映射 $j$，下列三项等价。]

#strong[甲。] 对每一对历史态，历史实验与切片实验的称序总量相等。两个实验可使用任意不同的标尺速率。

#strong[乙。] 对每一个归一化正泛函 $omega$ 和每一个自伴历史读数 $A$，均有

#numberedeq("66")[$ inf_(B = B^(*)) omega #scale(x: 120%, y: 120%)[\(] \( j B - A \)^2 #scale(x: 120%, y: 120%)[\)] = 0 . $]

#strong[丙。] 每个态和每个中心化方向都使式（65）的弱制备损失趋于零。

#strong[证明。] 乙推出甲。给定一对制备，对#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Scope.lean#L33")[汇总态]应用乙，得到式（61）。再用式（62）及定理 15。

甲推出丙。历史实验可以选取 $X = H$。由式（64），其损失介于零与 $eta^2 omega \( H^4 \)$ 之间。甲把同一#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Scope.lean#L48")[上界]传给切片。

丙推出乙。给定 $A$，取 $H = A - omega \( A \) 1$。由式（65）可逼近 $H$，加回常数就能逼近原读数，因为 $j 1 = 1$。这一步同时说明为何必须允许常数读数。#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Scope.lean#L82")[证毕。]

这里的全称量词覆盖所选代数的全部态，而非某个宇宙中实验者实际能制备的一小部分态。若物理上只能接触一对制备，式（61）依然充分，必要性则随可制备集合而变。
]

#pagebreak()

// 35.4　孤立、可逆与可读性
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 35.4　孤立、可逆与可读性
]
#strong[量子系统。] 若每个时刻的观测代数以保星同构实现于同一历史代数，式（61）可取零误差。任意两次#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/TimeSlice.lean#L59")[幺正共轭]都是例子。证明不要求它们生成单参数群。可把相互作用、实验装置及引力量子自由度一并列入代数，前提是该理论给出这样的物理观测量和态。

#strong[经典引力。] 在有良定柯西问题的扇区，采用满足约束的空间度规、外曲率和完整物质数据。物理等价的规范描述只计一次。在共同存在的时段内，若历史与每张完整柯西切片的数据之间有双向可测对应，则对有界可测读数，式（61）仍可取零误差。

这里用到的物理背景是柯西发展唯一性 \[27\]。取商后的可测结构和关系标记另须检查。Lean 验证的是#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/TimeSlice.lean#L70")[给定这种对应的推论]。空间可以紧致无边界。

== 35.5　擦除实验
取两条不同历史为点制备。完整读数可逐点给出正确标签，故 $I = 1 \/ 2$。若记录把两条历史合并，标签条件分布完全相同，故 $I' = 0$。此#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/TimeSlice.lean#L90")[反例]对任意两种变化率成立。

此例说明粗粒化的局限。它没有证明封闭宇宙必然擦除信息。反过来，只知道宇宙没有外界，也无法据此验证式（66）。命题 37 给出可从传播规律入手的充分条件。
]

#pagebreak()

// 36　从实验读数到引力质量
#sheet(13.7pt,15.3pt,24pt)[
= 36　从实验读数到引力质量
由量纲可知，无量纲增益无法独自提供绝对能标。以下给出独立的局部实验假设。固定标记曲面及其面积半径 $R$，令两个无量纲零方向伸缩率为 $p \, q$。在球面上取

$ p = x + y \, #h(2em) q = x - y \, #h(2em) x = n \( R \) \, quad y = s \( R \) . $

这里 $n$ 是未来单位法向，$s$ 是向外的单位空间法向。零向量 $n plus.minus s$ 的内积为 $- 2$。响应 $F_R \( p \, q \)$ 以质量为量纲，按物理面积平均。

== 36.1　独立的混合实验
保持一个零方向的读数不变，混合另一方向的两个读数。要求按覆盖面积混合两个局部结果，与在同一半径用混合后的输入测量，给出相同的结果。交换两个方向也要求成立。写 $F = F_R$。对 $0 lt.eq t lt.eq 1$，

#numberedeq("67")[$ F \( \( 1 - t \) p + t p' \, q \) = \( 1 - t \) F \( p \, q \) + t F \( p' \, q \) . $]

再要求一个法向标架变换的检验 $F \( 2 p \, q \/ 2 \) = F \( p \, q \)$ 和平直圆球零读数 $F \( 1 \, - 1 \) = 0$。这些是对可重复输入的操作要求。它们不指定总能量，也不要求任何两个时刻的输出相同。

#strong[推导。] 式（67）先给出单位区间的仿射性。将零或一表示为区间外一点与另一端的凸组合，即可延拓到实轴。分别应用两次，响应为 $a + b p + c q + d p q$。标架检验迫使 $b = c = 0$，平直圆球给出 $a = d$。故

#numberedeq("68")[$ F \( p \, q \) = a \( R \) \( 1 + p q \) \, quad F \( lambda p \, q \/ lambda \) = F \( p \, q \) #h(2em) \( lambda > 0 \) . $]
]

#pagebreak()

// 36.2　以弱场圆轨道定标
#sheet(13.7pt,15.3pt,22pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 36.2　以弱场圆轨道定标
]
用一个独立标定族固定式（68）的系数。在静止球对称标定装置中，以固有距离 $l$ 为径向坐标，令 $y = d R \/ d l > 0$。设局部测得的圆轨道速率平方为 $z$，静止钟的径向对数梯度为 $alpha$。

测地线径向方程和径向压力为零的爱因斯坦方程分别给出 $alpha = z y \/ R$ 与 $2 alpha y \/ R = \( 1 - y^2 \) \/ R^2$。消去 $alpha$ 即得#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/WeakField.lean#L22")[空间读数]

$ y \( z \) = 1 / sqrt(1 + 2 z) . $

只输入牛顿极限的斜率。这里用局部时钟、轨道和半径测量 $G$，并不使用待测系统的时间平移、正则哈密顿量或无穷远处的通量。

#numberedeq("69")[$ lim_(z arrow.b 0) frac(F \( y \( z \) \, - y \( z \) \), z) = R / G . $]

#statement[#strong[定理 18（局部标定）。] 在式（67）、标架检验、平直零点与式（69）下，唯一响应为]

#numberedeq("70")[$ F_R \( p \, q \) = frac(R, 2 G) \( 1 + p q \) . $]

#strong[证明。] 左端的比值由式（68）化为 $2 a \( R \) \/ \( 1 + 2 z \)$。由#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/WeakField.lean#L57")[极限唯一性]确定系数。将式（70）代回各项实验，验证#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/WeakField.lean#L66")[存在性]。

== 36.3　为何需要混合实验
给式（70）加上 $\( R \/ G \) max \( p q \, 0 \)^2$。它通过所有标架检验，在 $p q lt.eq 0$ 与原式完全相同，在 $p = q = 1$ 给出两倍读数。故仅靠非受困区观测#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/WeakField.lean#L75")[不能决定]向受困区的延拓。
]

#pagebreak()

// 37　面积变化率能确定什么
#sheet(13.7pt,15.3pt,24pt)[
= 37　面积变化率能确定什么
取随空间标记运动的闭合二面。使用局部正交法向坐标 $\( t \, z \)$，相应的钟速和径向长度系数为 $N \, B > 0$。在 $z = 0$ 处写 $d A = J thin d mu$。令

#numberedeq("71")[$ T = N^(- 1) partial_t log J \, quad H = B^(- 1) partial_z log J \, #h(2em) x = R T \/ 2 \, quad y = R H \/ 2 . $]

这里 $H$ 表示面在空间切片中的平均曲率迹。面积非零有限，面积密度为正，以下加权矩均假定存在。标尺换成球面时，式（71）还原第 36 节的两个速率。

== 37.1　只接收后期的两项对称读数
记早期两项之和为 $i > 0$，后期两路只传回 $s = S_x \, c = S_y$。由式（61）和定理 15，后期的总量仍是 $i$。将式（58）代入式（70），得到#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Reconstruct.lean#L32")[逐点反演]

#numberedeq("72")[$ hat(F)_R = frac(R, 2 G) [1 + i (1 / s - 1 / c)] = frac(R, 2 G) \( 1 + x^2 - y^2 \) . $]

设 $chevron.l f chevron.r_A = A^(- 1) integral f thin d A$，$C = integral \( T^2 - H^2 \) thin d A$。面积平均给出

#numberedeq("73")[$ m_(upright(H)) = chevron.l hat(F)_R chevron.r_A = frac(R, 2 G) (1 + frac(C, 16 pi)) . $]

系数来自 $R^2 = A \/ \( 4 pi \)$。这是#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Reconstruct.lean#L45")[霍金质量] \[28\]。在球对称下得到米斯纳--夏普质量 \[12\]。校准依赖早期参照和独立的几何输入。信息守恒并没有给出 $G$ 的值。

例如平直时空的标准静止球面有 $x = 0$、$y = 1$。第一路保留全部参照，第二路保留一半。代入式（72），常数项和空间梯度项正好抵消。外向速率这一项不可省略。
]

#pagebreak()

// 37.2　面积读数的静态和运动定律
#sheet(13.7pt,15.3pt,22pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 37.2　面积读数的静态和运动定律
]
#statement[#strong[定理 19（面积通道）。] 两次观测可采用不同的仪器实现。若各自都满足式（61）和第 36 节的标定要求，则]

#numberedeq("74")[$ m_(upright(H) \, t) - R_t / R_r m_(upright(H) \, r) = frac(R_t, 32 pi G) \( C_t - C_r \) . $]

#strong[证明。] 用式（72）得到两个平均值，再由式（73）消去常数项。面积半径之比只负责整体伸缩。右端度量两组法向变化率的加权差。

若同一空间标记邻域内所有方向长度固定，先用极化恢复整个空间度规。于是面积密度 $J$ 和法向宽度 $B$ 在曲面两侧都不变。故 $T = 0$，而 $H$ 固定。允许钟速 $N$ 同时依赖位置和时间。

这时可直接比较原始读数。#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Collar.lean#L63")[几何条件]保证两次设置相同。#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Collar.lean#L94")[称序参照]保证相同设置下的对称增益相等。因此式（72）的#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Collar.lean#L101")[原始平均值]相等。最后再应用标定定理识别质量。

== 37.3　平直真空的检验
在欧氏空间切片上，非圆形面的两个主曲率为 $kappa_1 \, kappa_2$。对球面拓扑，用高斯方程及高斯--博内公式得到#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/FlatCut.lean#L43")[质量修正]

$ m_(upright(H)) = - frac(R, 32 pi G) integral \( kappa_1 - kappa_2 \)^2 thin d A . $

给定总曲率积分，若差平方的积分为正，质量就#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/FlatCut.lean#L53")[严格为负]。只读平均伸缩会把形状误差带入质量。下一节改测两个主方向及它们之间的交叉项。
]

#pagebreak()

// 38　分辨剪切的独立标定
#sheet(13.7pt,15.3pt,22pt)[
= 38　分辨剪切的独立标定
在面上选正交单位切向量 $e_1 \, e_2$。对两个法向，分别把局部长度的对数变化率乘以 $R$，组成实对称矩阵 $Y \, Z$。其中 $Y$ 对应未来法向，$Z$ 对应空间外法向。测量两基向量和其归一化和向量，便可用极化求非对角元。

#numberedeq("75")[$ Y = mat(delim: "(", y_0 + y_1, y_2; y_2, y_0 - y_1) \, #h(2em) det Y = y_0^2 - y_1^2 - y_2^2 . $]

同样表示 $Z$。第 37 节只用到两个半迹 $y_0 \, z_0$。现在定义零方向矩阵 $P = Y + Z \, med Q = Y - Z$ 和无量纲内禀高斯曲率 $k = R^2 K_(upright(i n t))$。内禀曲率由面内标尺网确定。

== 38.1　可独立否证的实验要求
将局部响应写成 $Phi \( k \, P \, Q \)$，暂略去 $R$。在矩阵上分别做式（67）的混合，允许交换两个零方向，保持一次标架检验。再要求内禀曲率不改变给定输入相对于静止平面臂的响应差。即

#numberedeq("76")[$ Phi \( k \, P \, Q \) - Phi \( k \, 0 \, 0 \) = Phi \( 1 \, P \, Q \) - Phi \( 1 \, 0 \, 0 \) . $]

最后，在平直时空的静止切片内取任意二次图形 $h \( xi \) = xi^top Z xi \/ 2$，以 $R$ 为长度单位。顶点斜率为零，适当选取法向便有 $k = det Z$。要求所有这样的顶点读零。

#numberedeq("77")[$ Phi \( det Z \, Z \, - Z \) = 0 . $]

沿各向同性输入用式（69）定标。这四类试验可在同一时刻完成。

这里的混合试验要求响应与两种输入的独立随机化相容。例如，把两个不同的空间面片拼起来，通常会同时改变内禀曲率与两个零方向。这种操作不满足试验中“固定其他输入”的要求。
]

#pagebreak()

// 38.2　为何出现行列式
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 38.2　为何出现行列式
]
#statement[#strong[定理 20（方向标定唯一性）。] 若第 38.1 节的试验对任意实对称输入成立，则唯一响应满足]

#numberedeq("78")[$ Phi \( k \, Y + Z \, Y - Z \) = frac(R, 2 G) #scale(x: 120%, y: 120%)[\(] k + det Y - det Z #scale(x: 120%, y: 120%)[\)] . $]

#strong[证明。] 记 $a \( k \) = Phi \( k \, 0 \, 0 \)$，把式（76）的公共差记为 $B \( P \, Q \)$。先限制到任意两条过零的直线，应用式（68）之前的系数消去步骤。得到 $B \( P \, 0 \) = B \( 0 \, Q \) = 0$。由分别仿射及交换试验，$B$ 为对称双线性型。

式（77）给出 $B \( Z \, Z \) = a \( det Z \)$。取 $Z = 0$ 得 $a \( 0 \) = 0$。把 $Z$ 替换为 $t Z$，得到

$ a \( t^2 det Z \) = t^2 a \( det Z \) . $

圆球与弱场轨道由定理 18 确定 $a \( 1 \) = R \/ \( 2 G \)$。令 $D = upright(d i a g) \( 1 \, - 1 \)$，$E$ 为单位阵。因 $E plus.minus D$ 均奇异，#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Directions.lean#L105")[平行四边形恒等式]给出

$ 0 = B \( E + D \, E + D \) + B \( E - D \, E - D \) = 2 a \( 1 \) + 2 a \( - 1 \) . $

故对正、负及零曲率均有 $a \( k \) = k R \/ \( 2 G \)$。把 $B \( Y + Z \, Y - Z \)$ 按双线性展开即得式（78）。极化后，任意输入的#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Directions.lean#L142")[完整公式]为

#numberedeq("79")[$ Phi \( k \, P \, Q \) = frac(R, 2 G) \( k + p_0 q_0 - p_1 q_1 - p_2 q_2 \) . $]

直接代回可验证存在性，以及对切向旋转、反射和任意正法向伸缩的#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Planar.lean#L44")[不变性]。
]

#pagebreak()

// 38.3　所测的引力分量
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 38.3　所测的引力分量
]
取时空截面曲率约定 $cal(K) = g \( upright(R i e m) \( e_1 \, e_2 \) e_2 \, e_1 \)$。空间圆球上取正号。定义 $T_(a b) = g \( nabla_(e_a) n \, e_b \)$ 和 $H_(a b) = g \( nabla_(e_a) s \, e_b \)$，故 $Y = R T \, med Z = R H$。

由度规相容性，$nabla_(e_a) e_b$ 的法向部分等于 $T_(a b) n - H_(a b) s$。将它分别代入定义曲率的两次协变导数，切向部分合成面内曲率。剩下的两项给出#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Planar.lean#L84")[高斯方程的分量式]

$ cal(K) = K_(upright(i n t)) + \( T_22 T_11 - H_22 H_11 \) - \( T_12^2 - H_12^2 \) . $

所以在固定二面上，式（78）测得

#numberedeq("80")[$ m_(upright(s e c)) = chevron.l Phi chevron.r_A = frac(R^3, 2 G) chevron.l cal(K) chevron.r_A . $]

这一定义是面上时空曲率的平均。真空中里奇张量为零时，它仍能响应外尔曲率。例如史瓦西球面的切向曲率为 $2 G M \/ R^3$，得到 $m_(upright(s e c)) = M$。若环境完全平直，则任意形状给零。

== 38.4　与已有质量定义的比较
当两个法向伸缩各向同性，且面内高斯曲率的平均为 $1 \/ R^2$ 时，式（80）与式（73）一致。一般情形要保留式（75）的剪切项。该曲率组合与霍金--海沃德构造中的曲率和剪切部分有关 \[28, 32\]。本文未加入法向丛的扭转项。

式（80）没有普遍正性保证。其他准局域能量还可包含参考嵌入和观察者选择 \[14, 33, 34\]。本文的唯一性限于给定输入和标定试验。
]

#pagebreak()

// 38.5　只用六个后期对称读数
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 38.5　只用六个后期对称读数
]
把式（75）的每个分量作为式（54）中单独的速率设置。令 $s = \( S_(y_0) \, S_(y_1) \, S_(y_2) \)$，$c = \( S_(z_0) \, S_(z_1) \, S_(z_2) \)$。定义

#numberedeq("81")[$ d_i \( s \) = (i / s_0 - 1) - (i / s_1 - 1) - (i / s_2 - 1) . $]

只要同一个早期参照 $i > 0$ 通过式（61）传到后期，由式（58）有 $d_i \( s \) = det Y$。对 $c$ 同理。于是

#numberedeq("82")[$ m_(upright(s e c)) = frac(R, 2 G) #scale(x: 120%, y: 120%)[chevron.l] k + d_i \( s \) - d_i \( c \) #scale(x: 120%, y: 120%)[chevron.r]_A . $]

读数装置仍须接触局部伸缩，才能产生这六个增益。式（82）回答的是远端接收者拿到哪些统计量便可复算质量。它没有从一个固定数字预言六个新输入。

== 38.6　守恒参照增加了什么
#statement[#strong[命题 21（稀疏读数歧义）。] 固定同一半径并取 $k = 1$，六个增益本身不能唯一确定局部质量。取#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Sparse.lean#L34")[两组实验]，用三元组表示矩阵。]

$ \( i \, Y \, Z \) = #scale(x: 120%, y: 120%)[\(] 1 \/ 4 \, \( 1 \, 0 \, 0 \) \, \( 0 \, 0 \, 0 \) #scale(x: 120%, y: 120%)[\)] \, $

$ \( i' \, Y' \, Z' \) = #scale(x: 120%, y: 120%)[\(] 1 \/ 2 \, \( sqrt(3) \, 1 \, 1 \) \, \( 1 \, 1 \, 1 \) #scale(x: 120%, y: 120%)[\)] . $

式（56）均给出 $s = \( 1 \/ 8 \, 1 \/ 4 \, 1 \/ 4 \)$ 和 $c = \( 1 \/ 4 \, 1 \/ 4 \, 1 \/ 4 \)$。式（78）的局部响应相差 $R \/ \( 2 G \)$。两个参照可由第 26 节的四结果模型实现。若能多测一次#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Sparse.lean#L50")[零倍率读数]，也能在当地测出参照。
]

#pagebreak()

// 39　从局部读数到静态系统
#sheet(13.7pt,15.3pt,24pt)[
= 39　从局部读数到静态系统
固定一组空间标记和法向随动的曲面。其邻域中的空间度规写为 $h_t \( z \, x \)$。不动的坐标值未必代表不变的物理长度。静态条件是对同一物质标记或几何标记 $x$、两侧位置 $z$ 和每个空间方向 $v$，

#numberedeq("83")[$ h_t \( z \, x \) \( v \, v \) = h_r \( z \, x \) \( v \, v \) quad upright("for all ") t \, r . $]

在正交法向演化中这排除膨胀和剪切。若有移位，须先沿所选法向作拉回再比较。仅固定总体积或选择坐标使体积元固定，都不能替代式（83）。

== 39.1　先证相同仪器给出相同读数
完整的切片实现满足式（61）。固定同一早期参照。由#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Inversion.lean#L36")[增益传递]和定理 15，对每个实数设置 $b$ 都有

$ S_t \( b \) = i \/ \( 1 + b^2 \) = S_r \( b \) . $

由极化，式（83）给出全部双线性系数相等。面积测度、半径、面内曲率及向外二次型由同一空间邻域和固定的取样方法确定。计算法向导数时固定当前切向标尺，得

$ Y_(a b) = frac(R, 2 N) thin partial_t h_t \( e_a \, e_b \) = 0 . $

因此每一个面片的六个输入设置相同。由式（82）得到#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Rigid.lean#L78")[原始复算值相等]。再用定理 20，允许两次独立标定，得到#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Rigid.lean#L84")[逐面质量守恒]。全程没有要求钟速是时间常数。

例如，若钟速的空间分布随时刻改变，取样者未必能把整个时空的演化写成时间平移。这里比较的是拉回后的空间标尺和相邻面片，推理不需要跨时刻把四维度规等距地对应起来。
]

#pagebreak()

// 39.2　如何合并各层的质量
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 39.2　如何合并各层的质量
]
取覆盖所测空间的一族有序曲面，记路径为 $sigma$，面标号为 $u$，质量为 $m_t^sigma \( u \)$。没有边界的闭合空间可以有两个正则中心。只在相应极限确实为零时才给退化端点赋零。

#strong[整体标定原理。] 每段所记的量非负，首尾相接时相加，且至少等于该段两端质量差的绝对值。只保留满足这三项的最小值。这个选择不允许两个半球中符号相反的质量增量彼此抵消。

#statement[#strong[定理 22（最小分段总量）。] 在每个闭区间，最小值是质量曲线的总变差。对无界路径取有限测量的上确界。]

#numberedeq("84")[$ E_sigma \( t \) = sup_(u_0 lt.eq dots.h.c lt.eq u_n) sum_(j = 1)^n \| m_t^sigma \( u_j \) - m_t^sigma \( u_(j - 1) \) \| . $]

#strong[证明。] 任意可行分段量都支配每个有限和，故支配上确界。反之，在任意给定的拼接点细分不会减小原来的和。将两边的剖分合并又得反向不等式，故式（84）可加。两点剖分给出端点条件。

该量对#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Variation.lean#L89")[反向与单调重标]不变。它的值域为 $\[ 0 \, oo \]$，此处不把无穷大解释成有限物理能量。选定一个非空的、由几何实验预先说明的路径类 $cal(A)$，还可定义

#numberedeq("85")[$ E_(*) \( t \) = inf_(sigma in cal(A)) E_sigma \( t \) . $]

取下确界是另一项整体选择。对不同类，式（85）未必相同。

若改用端点有符号之差，两个正则中心必给出零。若在可行账面量上另加一个非负可加项，仍满足前三项要求，却不再最小。这是整体规则的独立物理内容。
]

#pagebreak()

// 39.3　静态总量定理与非静态余项
#sheet(13.7pt,15.3pt,24pt)[
#metadata("static") <static>
#[#show heading.where(level:2):it=>firstsub(it.body)
== 39.3　静态总量定理与非静态余项
]
#statement[#strong[定理 23（含引力的条件结论）。] 在式（61）的同一对制备、非零参照和第 38 节的局部标定下，取固定路径类及式（84）至（85）的规则。若式（83）在每个标记邻域成立，则]

#numberedeq("86")[$ E_sigma \( t \) = E_sigma \( r \) quad \( sigma in cal(A) \) \, #h(2em) E_(*) \( t \) = E_(*) \( r \) . $]

#strong[证明。] 第 39.1 节先给出逐面相等，故每一个有限分段和相等，依次取上确界和下确界即可。这一#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Bridge.lean#L53")[总定理]不要求任何无穷远条件。若一次标定给出有限值，所有时刻都是同一个有限值。

== 39.4　何时必须加入形状和速度
令 $Xi_t = chevron.l k + det Y - det Z chevron.r_(A \, t)$，以区别于式（73）的积分。省略路径和面标号，记 $lambda = R_t \/ R_r$。式（82）逐面给出

#numberedeq("87")[$ m_t = frac(R_t Xi_t, 2 G) \, quad delta = m_t - m_r = \( lambda - 1 \) m_r + frac(R_t, 2 G) \( Xi_t - Xi_r \) . $]

正则零端直接令余项为零。将式（87）的第一项代入式（84）就是非静态总量的精确表达式。另令 $D_sigma = upright(V a r)_sigma delta$，$D = sup_sigma D_sigma$。由分段三角不等式，

#numberedeq("88")[$ E_(*) \( t \) lt.eq E_(*) \( r \) + D \, #h(2em) E_(*) \( r \) lt.eq E_(*) \( t \) + D . $]

每条路径也有#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Variation.lean#L111")[相应的不等式]。这些关系不含无穷大相减。读数处处有限也不保证上确界有限。
]

#pagebreak()

// 39.5　引力结合、非紧端与零点
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 39.5　引力结合、非紧端与零点
]
定理 23 的质量含几何贡献。在第 27 节的静止球对称星团上，$R$ 为面积半径，$l$ 为固有径向距离，$y = d R \/ d l > 0$。两法向无剪切。角向读数给出

$ m \( R \) = frac(R, 2 G) \( 1 - y^2 \) \, #h(2em) d V_h = 4 pi R^2 thin d l . $

沿从正则中心向外的单调路径，质量约束 $d m \/ d R = 4 pi R^2 epsilon.alt$ 给出的有限分段和望远镜相消。取上确界得到#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Ends.lean#L48")[单端恒等式]和#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Ends.lean#L57")[结合修正]

#numberedeq("89")[$ E_sigma = integral y epsilon.alt thin d V_h \, #h(2em) E_sigma + integral \( 1 - y \) epsilon.alt thin d V_h = E_(upright(p r o p)) . $]

这里星团分支满足 $0 < y lt.eq 1$。加法写法即使在扩展非负实数中也有意义。第 27.2 节的普卢默型例给出 $a \/ \( 16 G \)$ 和正的结合修正。

#strong[空间收敛。] 式（28）的非紧星团也满足新标定。局部对称增益始终有界，且 $G m \( R \) \/ R arrow.r 0$。然而 $m \( R \) arrow.r oo$。由于各向同性，方向标定给出同一剖面，式（84）#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Ends.lean#L74")[仍发散]。一个参照值沿时间固定不能控制任意多空间壳层的总和。

#strong[正性。] 平直真空的所有局部方向读数经标定后均为零，即使附带一个有正对比度的测试记录。总变差非负来自所选拼接规则。严格正性还要求某个质量差非零。

#strong[端点项。] 保持度规、钟、物质场和测量方案不变，单独在作用量中加入端点全差，不改变任何面片读数。因此也不改变式（84）。这个性质仍允许不同的整体规则对同一组读数作不同汇总。
]

#pagebreak()

// 40　修复同一宇宙两次膨胀的反例
#sheet(13.7pt,15.3pt,24pt)[
= 40　修复同一宇宙两次膨胀的反例
取闭合圆空间的度规，$t$ 为固有时间，$a > 0$，$v = dot(a)$。以极角 $chi$ 标记嵌套球。

$ d s^2 = - d t^2 + a^2 \( d chi^2 + sin^2 chi thin d Omega^2 \) \, #h(2em) R = a sin chi . $

两法向的角向读数是 $x = v sin chi \, med y = cos chi$。内禀归一化曲率为一，且没有剪切。代入式（70）或式（78）均得

#numberedeq("90")[$ m \( chi \) = M sin^3 chi \, #h(2em) M = frac(a, 2 G) \( 1 + v^2 \) \, #h(2em) E_(upright(r o u n d)) = 2 M . $]

从北极至赤道单调增加，再减至南极的零。式（84）因此#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ClosedTotal.lean#L53")[计入两个半球]。两个端点的有符号差则为零。

赤道的空间法向变化率为零，只需传回 $s = S_v$。由式（58）得到

#numberedeq("91")[$ E_(upright(r o u n d)) = frac(a i, G s) \, #h(2em) E_t / E_r = a_t / a_r s_r / s_t = frac(a_t \( 1 + v_t^2 \), a_r \( 1 + v_r^2 \)) . $]

#statement[#strong[命题 24（区分原来的两个事件）。] 第 30 节同一解两次满足 $a = 1$，速度分别为 $1 \/ 32$ 和 $3 \/ 32$。正参照相同，故]

#numberedeq("92")[$ s_0 / i = 1024 / 1025 \, quad s_pi / i = 1024 / 1033 \, quad E_pi - E_0 = frac(1, 128 G) . $]

两项之和不变，单独的对称增益严格下降。式（91）复原原反例的#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Returned.lean#L65")[质量差]。若所有时刻尺度不变，速度为零，则 $E_(upright(r o u n d)) = a \/ G$ 恒定。

式（92）中的小差值可以直接用有理数复核。两次速度的平方之差是 $\( 9 - 1 \) \/ 1024$。其中一半进入赤道质量差，两半球相加恢复全部差值。
]

#pagebreak()

// 40.1　不输入后期速度的预报
#sheet(13.7pt,15.3pt,24pt)[
#metadata("forecast") <forecast>
#[#show heading.where(level:2):it=>firstsub(it.body)
== 40.1　不输入后期速度的预报
]
式（91）涉及当下的仪器耦合。第 29 节的闭合无碰撞模型允许进一步预报。用早期各组观测权重 $N_(j \, r)$、粒子静质量 $m_j$ 及早期物理动量确定的 $k_j$，定义

#numberedeq("93")[$ F_r \( b \) = frac(2, 3 pi) sum_j N_(j \, r) sqrt(m_j^2 + k_j^2 \/ b^2) #h(2em) \( b > 0 \) . $]

#statement[#strong[定理 25（从轨迹到读数）。] 在第 29 节的自由轨迹、标签一一跟踪、统计权重随轨迹固定和两时刻爱因斯坦法向约束下，假设探测满足式（61）。对膨胀端点 $a_t gt.eq a_r$，有]

#numberedeq("94")[$ s_t = frac(a_t i, 2 G F_r \( a_t \)) \, #h(2em) v_t^2 = frac(2 G F_r \( a_t \), a_t) - 1 \, #h(2em) E_t = 2 F_r \( a_t \) . $]

#strong[证明。] 沿径向标架中的自由运动方程，$a^2 \( epsilon_j^2 - m_j^2 \)$ 的导数为零。故瞬时能量由式（93）的根式给出。配对跟踪使两时刻的计数和相等。两步都不需要假设粒子能量不变。

法向约束及式（48）给出 $M_t = F_r \( a_t \)$。联立式（90）和（91）得式（94）。令 $lambda = a_t \/ a_r$。因 $lambda^(- 1) M_r lt.eq M_t lt.eq M_r$ 且 $s_t lt.eq i$，

#numberedeq("95")[$ lambda s_r lt.eq s_t lt.eq lambda^2 s_r \, #h(2em) lambda lt.eq 1 + v_r^2 . $]

#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Prediction.lean#L29")[完整证明]只从早期谱和给定后期尺度计算右端。速率的正负仍需额外观测。
]

#pagebreak()

// 40.2　可达到的尺度必须满足什么
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 40.2　可达到的尺度必须满足什么
]
固定早期谱。定义 $c = 1 + v_r^2$，并令 $Delta \( b \) = 2 G F_r \( b \) - b$。判定某个尺度是否允许实速率，只需检查这个一元函数的符号。

#statement[#strong[定理 26（尺度上界）。] 正半轴上有唯一 $b_(*)$ 满足 $Delta \( b_(*) \) = 0$，并且]

#numberedeq("96")[$ a_r sqrt(c) lt.eq b_(*) lt.eq a_r c \, quad exists v in bb(R) : med b \( 1 + v^2 \) = 2 G F_r \( b \) quad arrow.l.r.double quad b lt.eq b_(*) . $]

#strong[证明。] 式（93）的每项非增，故余量连续严格递减。将式（48）的两界应用在区间两端，前端余量非负，后端非正。由介值定理与单调性得唯一零点。余量非负时取 $v = sqrt(Delta \( b \) \/ b)$ 即可。#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Gate.lean#L70")[证毕。]

#graphic("figures/gate.svg")[图 10　初值 c = 4。曲线为对称读数占比。无质量粒子、中间动量及静尘埃在不同尺度触及一。]

图 10 的中间组在参考时刻的动量大小等于静质量。零点处速率为零。场约束只判定允许的状态，不能保证真实轨迹会到达该点或在那里反弹。
]

#pagebreak()

// 41　体积变化率仍会遗漏剪切
#sheet(13.7pt,15.3pt,24pt)[
#metadata("shear") <shear>
= 41　体积变化率仍会遗漏剪切
现在把反例的输入进一步加强。允许观察者知道某一时刻的全部内禀度规、整体尺度和速度，甚至知道每个空间点相对于该时刻的完整体积元历史。以下给出同一含引力解中的两个事件。

在 $bb(R) times S^3$ 上取同步球对称度规，取 $0 < epsilon.alt lt.eq 1 \/ 200$。此处 $epsilon.alt$ 是扰动振幅。

#numberedeq("97")[$ d s^2 = - d t^2 + X^2 d chi^2 + R^2 d Omega^2 \, #h(2em) 0 lt.eq chi lt.eq pi . $]

把参考尺度及时间单位取为一。令

#numberedeq("98")[$ a = 1 + epsilon.alt sin \( 2 t \) \, quad f = epsilon.alt sin t \, quad w = 1 + f sin^2 chi \, quad X = a \/ w^2 \, quad R = a w sin chi . $]

由于 $a \, w gt.eq 1 - epsilon.alt > 0$，径向系数始终为正，内点的面积半径也为正。关键在于局部体积元完全消除了形变因子。

#numberedeq("99")[$ X R^2 = a^3 sin^2 chi \, #h(2em) d V \( t + pi \) = d V \( t \) . $]

时刻 $0 \, pi$ 具有相同的整个内禀度规，体积尺度和速率均为 $a = 1 \, med dot(a) = 2 epsilon.alt > 0$。但 $dot(f)$ 反号。沿球面标尺观测到

#numberedeq("100")[$ U = dot(R) = \( dot(a) w + a dot(f) sin^2 chi \) sin chi \, quad Q = R_chi / X = w^2 \( 1 + 3 f sin^2 chi \) cos chi . $]

在赤道分别得到 $U = 3 epsilon.alt$ 和 $U = epsilon.alt$。这里剪切指三维膨胀的径向与角向差异。每个对称球内部的两个切向变化率仍相等。
]

#pagebreak()

// 41.1　同体积历史下的能量差
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 41.1　同体积历史下的能量差
]
由式（72），两个事件的质量剖面为

#numberedeq("101")[$ m_plus.minus \( chi \) = frac(sin^3 chi, 2 G) [1 + epsilon.alt^2 \( 2 plus.minus sin^2 chi \)^2] . $]

上号对应零时刻。令 $z = sin chi$，在 $0 lt.eq z lt.eq 1$ 内对 $2 G m_plus.minus$ 求导得

$ z^2 #scale(x: 120%, y: 120%)[\[] 3 + epsilon.alt^2 \( 2 plus.minus z^2 \) \( 6 plus.minus 7 z^2 \) #scale(x: 120%, y: 120%)[\]] gt.eq 0 . $

故各剖面到赤道单调增加，再单调减至零。将式（84）应用于这族球面，得到

#numberedeq("102")[$ E_0 = frac(1 + 9 epsilon.alt^2, G) \, #h(2em) E_pi = frac(1 + epsilon.alt^2, G) \, #h(2em) E_0 - E_pi = frac(8 epsilon.alt^2, G) . $]

#graphic("figures/shear.svg")[图 11　两条重合的体积记录与分离的质量。右侧扣除静止项并除以振幅平方，以显示精确差异。]

该结论对任意允许振幅成立。若要把体积记录补充为可用的观测，式（100）的两项就足以#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Shear.lean#L79")[恢复每个球面]。
]

#pagebreak()

// 41.2　由度规计算物质源
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 41.2　由度规计算物质源
]
要验证上述几何可作为引力系统，先直接算爱因斯坦张量，再构造一套满足物质场方程的局域模型。采用正交标架

$ e_0 = partial_t \, quad e_1 = X^(- 1) partial_chi \, quad e_2 = R^(- 1) partial_theta \, quad e_3 = \( R sin theta \)^(- 1) partial_phi . $

写 $cal(D) = e_1$，$alpha = dot(X) \/ X$，$beta = dot(R) \/ R$，$h = Q \/ R$，并记

$ K = frac(1 - Q^2, R^2) \, quad L = - frac(cal(D) Q, R) \, quad u = dot.double(X) / X \, quad v = dot.double(R) / R . $

例如 $\[ e_0 \, e_1 \] = - alpha e_1$，$\[ e_1 \, e_2 \] = - h e_2$。从标架对易子、无挠与度规相容性唯一确定#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Chart.lean#L87")[联络]。对联络求方向导数时保留 $cal(D) alpha \, cal(D) beta$。

以 $hat(T) = 8 pi G T$ 记归一化应力张量。令 $rho \, j \, p \, q$ 分别为其 $00 \, 01 \, 11 \, 22$ 分量。指标顺序为正交标架的两个下标。曲率缩并给出

#numberedeq("103")[$ rho = K + 2 L + 2 alpha beta + beta^2 \, #h(2em) j = 2 \[ \( alpha - beta \) h - cal(D) beta \] \, $]

#numberedeq("104")[$ p = - K - beta^2 - 2 v \, #h(2em) q = - L - alpha beta - u - v . $]

方位压力等于 $q$，其余独立分量为零。特别地，切向截面曲率是 $K + beta^2$。式（80）从而给出式（101）所用的质量。

这里 $j$ 一般非零。它是#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Components.lean#L93")[系统内部的动量密度分量]。把它预先设为零会错误地排除本例。
]

#pagebreak()

// 41.3　极点延拓与主能量条件
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 41.3　极点延拓与主能量条件
]
令 $z = sin^2 chi$，$b = f z$，$P \( b \) = \( 1 + b \)^2 \( 1 + 3 b \)$，$P_1 \( b \) = 5 + 7 b + 3 b^2$。利用 $P - 1 = b P_1$ 消去 $K$ 中的极点分母，得到

#numberedeq("105")[$ K = frac(P^2 - f P_1 \( P + 1 \), a^2 w^2) \, #h(2em) L = frac(w \[ P - 2 f \( 1 - z \) P' \], a^2) . $]

同样 $j = - 2 dot(f) sin chi cos chi \( 5 + 9 b \) \/ a$。写 $Z = cos chi$，则 $d Z = - sin chi thin d chi$。#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Poles.lean#L43")[极点因式分解]显示，$X^2 - a^2 w^2$ 及 $p - q$ 都含因子 $z$，而 $j$ 含因子 $sin chi$。

于是空间度规可写成光滑倍数的单位圆度规加上光滑倍数的 $d Z^2$。相同分解处理应力的各向异性部分和通量。剩余系数是光滑全局函数，分母只有非零的 $a \, w$ 的幂。

对式（98）的参数范围，区间运算给出 $17 \/ 20 lt.eq K \, L lt.eq 23 \/ 20$，$\| alpha \| \, \| beta \| lt.eq 1 \/ 40$ 及 $\| u \| \, \| v \| lt.eq 1 \/ 25$。代入式（103）与（104），并单独估计通量，得

#numberedeq("106")[$ rho gt.eq 5 \/ 2 \, #h(2em) \| j \| lt.eq 1 \/ 10 \, #h(2em) - 5 \/ 4 lt.eq p \, q lt.eq - 3 \/ 4 . $]

把两个非零未来因果向量分别归一化为 $\( 1 \, upright(bold(x)) \)$ 和 $\( 1 \, upright(bold(y)) \)$。空间内积项的绝对值至多 $5 \/ 4$，两个通量项合计至多 $1 \/ 5$。故应力在这两个向量上的配对严格为正，满足#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Material.lean#L51")[严格主能量检验]。
]

#pagebreak()

// 41.4　显式的局域物质模型
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 41.4　显式的局域物质模型
]
只指定一个爱因斯坦张量，尚未说明它由什么物质产生。为此取四个局部场坐标组成映射 $phi.alt$，其靶空间是 $bb(R) times S^3$ 的一个内部副本。以下构造是针对这一族解反求的模型。

在靶空间预先固定式（97）至（104）的函数，把那里的度规和归一化应力记为 $g_0 \, hat(T)_0$。取靶度规 $M$ 和势 $V$ 为

#numberedeq("107")[$ M = hat(T)_0 + 2 g_0 \, #h(2em) V = frac(rho - p - 2 q, 2) - 2 . $]

由式（106），时间方向的系数至少为 $1 \/ 2$，空间方向至少为 $3 \/ 4$，混合项满足 $2 \| j t x \| lt.eq \( t^2 + x^2 \) \/ 10$。故 $M$ 正定，$V > 0$。考虑物质拉格朗日量

#numberedeq("108")[$ 8 pi G cal(L)_m = - 1 / 2 g^(mu nu) M_(a b) \( phi.alt \) partial_mu phi.alt^a partial_nu phi.alt^b - V \( phi.alt \) . $]

在恒等映射解上令 $g = g_0$。由于 $1 / 2 upright(t r)_g M + V = 2$，变分应力恰为 $M - 2 g = hat(T)_0$。这个#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Divergence.lean#L58")[代数等式]在任意标架下均成立。

物质耦合依赖场值。变分时固定靶函数，允许时空度规和场独立变化。因而模型没有外部调速器。反求构造并不说明自然界一定存在这种物质，也未建立解的稳定性。
]

#pagebreak()

// 41.5　直接检验场方程
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 41.5　直接检验场方程
]
将式（108）的欧拉方程的靶指标降低。在恒等映射上，两个联络之差的迹减去势梯度，可用时空协变导数写为

$ cal(E)_a = g^(b c) #scale(x: 120%, y: 120%)[\(] nabla_b M_(c a) + nabla_c M_(b a) - nabla_a M_(b c) #scale(x: 120%, y: 120%)[\)] \/ 2 - partial_a V . $

逐项代入式（107），角向两式消失。其余两式为

#numberedeq("109")[$ cal(E)_0 = - dot(rho) + cal(D) j + 2 h j - alpha \( rho + p \) - 2 beta \( rho + q \) \, $]

#numberedeq("110")[$ cal(E)_1 = - dot(j) + cal(D) p - 2 \( alpha + beta \) j + 2 h \( p - q \) . $]

将式（98）至（105）求导，利用 $\[ partial_t \, cal(D) \] = - alpha cal(D)$，两个右端恒为零。Lean 对实际函数求导，检查#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Equations.lean#L27")[两个抵消式]和#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Euler.lean#L60")[降指标后的场方程]。另由独立程序在坐标基内重算同一组方程。这里没有把应力散度为零作为输入。

== 41.6　不可辨识结论
#statement[#strong[定理 27（同一历史的剪切反例）。] 对式（97）的球面扫描，任何仅用守恒标签、当前空间度规、体积尺度与其速度的预测值 $b_t$，至少在一次观察上有下列误差]

#numberedeq("111")[$ max { \| b_0 - E_0 \| \, \| b_pi - E_pi \| } gt.eq 4 epsilon.alt^2 \/ G . $]

#strong[证明。] 两次输入相同，故输出相同。将式（102）与#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Shear.lean#L65")[三角不等式]结合即可。由式（99），加入按相对时间标记的完整体积历史也不改变两次输入相等的事实。
]

#pagebreak()

// 42　同一圆宇宙上的不同扫描
#sheet(13.7pt,15.3pt,24pt)[
= 42　同一圆宇宙上的不同扫描
即使所有局部标定都固定，式（84）能否与选择哪一族二面无关？在第 40 节的同一张圆切片上，各向同性使所有切向空间二平面的时空截面曲率均为 $\( 1 + v^2 \) \/ a^2$。由式（80）得

#numberedeq("112")[$ m_(upright(s e c)) = M (frac(A, 4 pi a^2))^(3 \/ 2) \, #h(2em) M = frac(a \( 1 + v^2 \), 2 G) . $]

因此只需研究面积随扫描次序的变化。记极角为 $chi$，取 $u = cos theta$。令扫描参数为 $r in \[ 0 \, pi \]$。将标准球族改成下列径向图形

#numberedeq("113")[$ chi \( r \, u \) = r + 1 / 2 sin r thin sin \( omega u \) . $]

固定方向时，$partial_r chi gt.eq 1 \/ 2$，两端点仍为 $0 \, pi$。每个方向都恰走过一次。每张正则叶面都是光滑嵌入的二球面。函数 $u$ 是单位二球面上的高度，在极点也光滑。

== 42.1　直接计算面积
对固定的 $r$，记 $s = sin chi$。诱导度规除以 $a^2$ 后的两个对角元为 $chi_u^2 + s^2 \/ \( 1 - u^2 \)$ 和 $s^2 \( 1 - u^2 \)$，非对角元为零。故#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Corrugation.lean#L48")[面积比]为

#numberedeq("114")[$ B_omega \( r \) = frac(A, 4 pi a^2) = 1 / 2 integral_(- 1)^1 s sqrt(s^2 + \( 1 - u^2 \) chi_u^2) thin d u . $]

无形变时 $B_0 \( r \) = sin^2 r$。所有频率下两个端点面积均为零。给定频率后，式（114）的积分核连续延伸到参数矩形边界。
]

#pagebreak()

// 42.2　从相同极点出发的无界差异
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 42.2　从相同极点出发的无界差异
]
#statement[#strong[定理 28（扫描依赖）。] 在同一张圆切片上，即使只用拓扑二球面，并固定两个中心，式（84）对不同扫描族无共同有限上界。对 $omega gt.eq 64$ 有]

#numberedeq("115")[$ B_omega \( pi \/ 2 \) gt.eq omega / 32 \, #h(2em) E_omega gt.eq 2 M omega / 32 > E_0 = 2 M . $]

#strong[证明。] 在中间叶面上 $s gt.eq 1 \/ 2$。式（114）中根号前后乘积至少为 $omega sqrt(1 - u^2) \| cos \( omega u \) \| \/ 4$，进而至少为 $omega \( cos^2 \( omega u \) - u^2 \) \/ 4$。括号的积分为

$ 1 / 3 + frac(sin \( 2 omega \), 2 omega) gt.eq 1 / 4 . $

计入式（114）的系数。再取起点、中间、终点的三点剖分，式（112）给出#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Width.lean#L66")[总量下界]。

#graphic("figures/sweep.svg")[图 12　同一圆空间内的两组扫描。左图为极角随高度的变化，右图给出扫描途中的归一化面积。]

这说明改变路径的形状与仅仅改变路径标签不同。一个个有限的面读数，不能保证对所有扫描取上确界仍有限。
]

#pagebreak()

// 42.3　取下确界能消除多少歧义
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 42.3　取下确界能消除多少歧义
]
考虑一组两端面积为零的球面扫描。若其中有标准圆球扫描，且每条扫描至少有一张面积达到 $4 pi a^2$ 的叶面，称其通过面积检验。这个条件只涉及几何，不涉及质量。

#statement[#strong[命题 29（在一类扫描上择小）。] 对通过面积检验的类，式（112）的最小总变差满足]

#numberedeq("116")[$ E_(*) = frac(a \( 1 + v^2 \), G) = frac(a i, G S_v) . $]

#strong[证明。] 经过该叶面时质量至少为 $M$。用三点剖分得每条路径的总变差至少为 $2 M$。圆球路径由式（90）取到此值。最后应用式（91）。这是一个#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Selection.lean#L25")[关于面积的充分判据]。

取式（113）中 $omega = 0$ 及全部 $omega gt.eq 64$ 的路径。由式（115）直接验证#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Selection.lean#L46")[每条路径都通过检验]。因此该类的下确界有限且取到，上确界却无穷大。此类上的#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Prediction.lean#L29")[粒子预报]仍是式（94）。

== 42.4　不能从这个例子推出什么
面积检验不是对任意空间的假设。式（116）没有断言每个拓扑都存在上述路径族，也不把路径极小化与参考等距嵌入的优化 \[33\] 等同。

不同路径可以采用不同标架，法向重标不改变局部结果。若直接更换曲面，面积和被取样的截面曲率都可能改变。这是两类不同的选择。
]

#pagebreak()

// 43　量子变化率的两种实验
#sheet(13.7pt,15.3pt,24pt)[
#metadata("quantumrate") <quantumrate>
= 43　量子变化率的两种实验
把变化率当作算符时，直接用其均值替换式（56）的输入会丢掉涨落。以下区分在同一份制备上作用的速率，和由独立副本提供的乘子。两种情况下总量都能保持，分量可以完全不同。

== 43.1　作用在同一个读数上的速率
设 $X$ 是读数空间上的实线性算子。以倍率 $lambda$ 将对照臂限制在图子空间。自伴速率 $V$ 的一种实现是#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumRate.lean#L34")[约旦乘积]

#numberedeq("117")[$ W_lambda = { \( A \, lambda X A \) } \, #h(2em) X A = \( V A + A V \) \/ 2 . $]

用式（55）的两种优化，把模板集合改为 $W_lambda$。若图闭，在希尔伯特实现中它是相应正交反射的不动空间。一般情形用原图上的上确界和下确界，分解仍然成立。

#statement[#strong[定理 30（图空间守恒）。] 满足切片条件时，任意两组速率算子及倍率的两项之和相同。特别地，两次#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumRate.lean#L41")[幺正变换]可以使用不对易的速率算子。]

#strong[证明。] 定理 15 中对剩余增益的平移论证适用于任意加法子群。式（62）给出总量的切片独立性。取稠密线性实现 $j$，使 $Q \( A \) = norm(j A)^2$、$L \( A \) = chevron.l d \, j A chevron.r$，于是 $I = norm(d)^2 \/ 2$。配方得

#numberedeq("118")[$ O_lambda = 1 / 2 inf_A {norm(d - j A)^2 + lambda^2 norm(j \( X A \))^2} . $]
]

#pagebreak()

// 43.2　恢复哪一种二阶矩
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 43.2　恢复哪一种二阶矩
]
设存在有界算子 $T$ 满足 $T j A = j \( X A \)$。这要求速率在按代价零空间取商后仍有定义。记 $M_T = norm(T d)^2 \/ 2$ 及 $q_T \( lambda \) = O_lambda \/ lambda^2$。

#statement[#strong[定理 31（分辨率界）。] 对 $lambda eq.not 0$，有]

#numberedeq("119")[$ frac(M_T, 1 + lambda^2 norm(T)^2) lt.eq q_T \( lambda \) lt.eq M_T \, #h(2em) lim_(lambda arrow.r 0) q_T \( lambda \) = M_T . $]

#strong[证明。] 在式（118）中用稠密性逼近 $d$ 即得上界。由三角不等式和两项柯西不等式，

$ lambda^2 norm(T d)^2 lt.eq \( 1 + lambda^2 norm(T)^2 \) #scale(x: 120%, y: 120%)[\(] norm(d - j A)^2 + lambda^2 norm(j \( X A \))^2 #scale(x: 120%, y: 120%)[\)] . $

取下确界即得另一界。这里测到的二阶矩由制备对比向量 $d$ 加权。

== 43.3　没有统一算子范数时
若 $d = j b$，且存在向量 $h$ 使 $chevron.l j X b \, j X A chevron.r = chevron.l h \, j A chevron.r$ 对定义域上全部读数成立，令 $M = norm(j X b)^2 \/ 2$。则有另一对#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Domain.lean#L35")[有限倍率界]

#numberedeq("120")[$ M - lambda^2 norm(h)^2 \/ 2 lt.eq q_X \( lambda \) lt.eq M . $]

上界用 $A = b$。下界由以下恒等式得到，右边为两个非负项之和。

$ norm(d - j A)^2 + lambda^2 norm(j X A)^2 - 2 lambda^2 M + lambda^4 norm(h)^2 $

$ = norm(d - j A - lambda^2 h)^2 + lambda^2 norm(j X b - j X A)^2 . $

并非所有无界速率都满足该#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Domain.lean#L25")[定义域条件]。
]

#pagebreak()

// 43.4　对比加权的曲面读数
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 43.4　对比加权的曲面读数
]
面积半径先取经典值。对式（70）的标定作一项独立延拓。要求两个希尔伯特空间输入的响应为 $F \( 0 \, 0 \) + B \( u \, v \)$，其中 $B$ 对称双线性。同向同幅试验与标量试验匹配，即

$ F \( 0 \, 0 \) + B \( w \, w \) = F \( norm(w) \/ norm(d) \, norm(w) \/ norm(d) \) . $

当 $i = I > 0$ 时，取和与差作#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Polarization.lean#L49")[极化]，唯一得到

$ B \( u \, v \) = frac(R, 2 G) frac(chevron.l u \, v chevron.r, norm(d)^2) . $

若 $T \, W$ 分别作用在时间和空间两路，令 $u = T d + W d \, med v = T d - W d$。交叉项相消，故

#numberedeq("121")[$ m_d = frac(R, 2 G) (1 + frac(M_T - M_W, i)) = lim_(lambda arrow.r 0) hat(m)_lambda . $]

这里 $hat(m)_lambda$ 用式（119）中的可测统计量 $q_T \, q_W$ 分别替换两个极限。令 $b = R lambda^2 \/ \( 2 G i \)$，由两组界相减，得到#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumSurface.lean#L43")[确定性区间]

#numberedeq("122")[$ hat(m)_lambda - b norm(W)^2 q_W lt.eq m_d lt.eq hat(m)_lambda + b norm(T)^2 q_T . $]

区间只控制有限倍率引起的偏差，尚未计入有限样本的统计误差。若制备对比在速率作用下恰落入零空间，即使原态的速率二阶矩很大，这一路也可能没有响应。
]

#pagebreak()

// 43.5　独立副本与两能级盲点
#sheet(13.7pt,15.3pt,22pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 43.5　独立副本与两能级盲点
]
另取独立的速率样本 $V$，只把对照臂的读数乘以它。记 $m = bb(E) \( V^2 \)$。二次代价满足#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Independent.lean#L24")[因子分解]

$ bb(E) thin Q \( V B \) = m Q \( B \) . $

在此实验中信号臂的增益不变，对照代价等效于把倍率改成 $sqrt(m) thin lambda$。再次独立优化两项即得

#numberedeq("123")[$ S_lambda = frac(I, 1 + lambda^2 m) \, #h(2em) O_lambda = I - S_lambda \, #h(2em) m = frac(i \/ S_lambda - 1, lambda^2) . $]

最后一步需要 $lambda eq.not 0$ 和传递过来的 $i = I > 0$。即使 $V$ 均值为零，此读数也能测得涨落。

#statement[#strong[命题 32（两能级反例）。] 用泡利矩阵 $Z$ 的两本征态作制备，取速率 $X$。因 $X Z + Z X = 0$，同一样本的图空间包含完美模板 $\( Z \, 0 \)$。故其剩余信息恒为零。独立副本测得 $X^2 = 1$。]

#graphic("figures/spinrate.svg")[图 13　两种实验的称序总量均为二分之一。倍率为一时，对称读数分别是二分之一和四分之一。]

两实验的差异已由#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Contrast.lean#L89")[显式复矩阵]验证。
]

#pagebreak()

// 43.6　半径也有涨落时的算符次序
#sheet(13.7pt,15.3pt,22pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 43.6　半径也有涨落时的算符次序
]
取正半径观测量 $B^(*) B$，并把滤波操作 $B$ 本身列为标定资料。先实施滤波，再测速率。对归一化态 $omega$ 记

#numberedeq("124")[$ b = omega \( B^(*) B \) > 0 \, #h(2em) m \( V \) = frac(omega \( \( V B \)^(*) \( V B \) \), b) gt.eq 0 . $]

这是独立对照代价所用的二阶矩。量子模型中把对照样本与信号样本独立制备，使代价按式（123）因子分解。独立性是一项实验条件，不能由孤立性推出。

#statement[#strong[定理 33（先测半径的标定）。] 零方向的混合项采用对称乘积。取自伴时间与空间速率 $U \, V$，以式（124）逐项标定，得到]

#numberedeq("125")[$ frac(b, 2 G) \[ 1 + m \( U \) - m \( V \) \] = frac(omega \( B^(*) \( 1 + U^2 - V^2 \) B \), 2 G) . $]

#strong[证明。] 即使 $U V eq.not V U$，$\( U + V \) \( U - V \)$ 与倒序乘积的平均仍为 $U^2 - V^2$。通过定理 18 固定常数项和系数。两个二阶矩均可从独立副本上的对称增益#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumProbe.lean#L67")[精确反演]。

== 43.7　改变次序会改变结果
取 $rho = \( 1 + Z \/ 2 \) \/ 2$，$B = 2 + Z$，$V = X$。式（124）的分子为 $7$。若交换顺序，$upright(t r) \( rho X B^2 X \) = 3$。#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Ordering.lean#L32")[这两个数]相差四。物理次序的选择有可观测后果，因此本文没有从称序守恒中宣称得到唯一的量子排序。
]

#pagebreak()

// 43.8　六个算符的重建与静态推论
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 43.8　六个算符的重建与静态推论
]
用自伴三元组 $Y \, Z$ 表示两组方向速率。另测无量纲内禀曲率 $hat(k)$。约定在式（79）的三条基轴上分别使用式（124）的对称二阶矩，内禀项线性取平均。这一延拓不要求六个分量有联合谱。

$ cal(Q) \( Y \) = Y_0^2 - Y_1^2 - Y_2^2 \, #h(2em) macron(k) = omega \( B^(*) hat(k) B \) \/ b . $

记同一非零实验倍率下两组三个对称读数为 $s \, c$。用式（81）及式（123）按分量解码，得到#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumShape.lean#L102")[有序矩公式]

#numberedeq("126")[$ m = frac(b, 2 G) [macron(k) + frac(d_i \( s \) - d_i \( c \), lambda^2)] = frac(omega #scale(x: 120%, y: 120%)[\(] B^(*) \( hat(k) + cal(Q) \( Y \) - cal(Q) \( Z \) \) B #scale(x: 120%, y: 120%)[\)], 2 G) . $]

记方括号为 $Xi$。于是有#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumHistory.lean#L93")[尺度关系]

$ m_t - b_t / b_r m_r = frac(b_t, 2 G) \( Xi_t - Xi_r \) . $

#statement[#strong[定理 34（量子静态推论）。] 在共同历史代数中，用全体方向的长度观测量分辨空间记录。滤波、内禀与空间支路为该记录的固定函数。时间支路由记录和导数确定，导数为零时输出零。若每个长度观测量本身固定且满足切片条件，式（126）在各处恒定，沿有序读数的总变差及固定类的下确界也恒定。]

#strong[证明。] 分辨性给出记录相同。求导后时间支路为零。传递参照使六路#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumHistory.lean#L56")[原始统计]相同。代入式（126），再逐面#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumHistory.lean#L75")[合并]。

若只知道每个长度的均值恒定，长度分布的高阶矩仍可变化。非对易滤波还需要规定次序。因而本定理的静态条件施加于物理观测量本身。它比若干宏观均值不变更强。
]

#pagebreak()

// 44　独立的物理起点：切片能区分历史吗
#sheet(13.7pt,15.3pt,24pt)[
#metadata("identify") <identify>
= 44　独立的物理起点：切片能区分历史吗
式（61）是逼近条件，定理 17 说明它与一种全称的守恒律有密切联系。能否改从一个不涉及预测、损失或能量的物理问题出发？只考察两次制备能否被区分，就能得到答案。

== 44.1　历史态可辨识原理
取包含相互作用和引力观测的历史代数 $frak(A)$，切片代数为 $frak(B)$，仍用保单位的星同态 $j$ 比较。下文的 $X$ 和 $B$ 分别取遍两个代数的自伴元。

#strong[物理假说。] 对孤立系统的每一张完整切片，任意两个物理历史态若在切片上的全部有界实验中均不可区分，则它们在整段历史上的全部有界实验中也不可区分。对两态 $p \, q$，写成

#numberedeq("127")[$ \[ thin forall B \, med p \( j B \) = q \( j B \) thin \] quad arrow.r.double quad \[ thin forall X \, med p \( X \) = q \( X \) thin \] . $]

这是假设完整数据决定历史的概率律。相关函数也在检验之列。逐点均值相等通常不够。它没有要求时刻之间的可观测量由同一个群变换联系。

#statement[#strong[定理 35（有界代数上的等价）。] 对带单位的 $C^(*)$ 代数及其全体态，式（127）与定理 17 的甲、乙、丙等价。它还推出对每个 $X$ 和 $delta > 0$ 都存在同一个 $B$，使]

#numberedeq("128")[$ p \( \( X - j B \)^2 \) < delta #h(2em) upright("for every state ") p . $]

式（66）中，逼近读数可以依赖态。式（128）把量词交换了。以下证明这一#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/CStarScope.lean#L31")[更强的结论]。

这里必须先给出独立的历史代数。若先把历史定义成“切片可以读出的全部东西”，式（127）就不会失败，也失去检验意义。可预先指定的实验包括相隔两个时刻的相关测量。
]

#pagebreak()

// 44.2　有界的是读数，空间大小不限
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 44.2　有界的是读数，空间大小不限
]
在实向量空间 $V = frak(A)_(upright(s a))$ 内，记单位为 $e$。定义正锥 $C$。若对每个态 $p$ 和每个滤波元 $Z$ 都有 $p \( Z^(*) X Z \) gt.eq 0$，就称 $X in C$。定义双侧界

#numberedeq("129")[$ W \( X \, s \) quad arrow.l.r.double quad s e + X in C \, quad s e - X in C . $]

只需每个自伴读数都有一个有限界。在带单位的 $C^(*)$ 代数中取 $s = norm(X)$ 即可。由连续函数演算，$s e plus.minus X$ 都能写成正平方 $Y^(*) Y$，滤波后仍为正。Lean #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/CStarScope.lean#L18")[直接调用该演算]。

可以用有界函数探测无界场。对无界算符的完整恢复还要规定谱与定义域。式（129）不要求宇宙体积、壳层数或总能量有限。

若 $s > 0$ 且式（129）成立，用 $s e - X$ 和 $s e + X$ 分别作滤波。因 $X$ 与其自身的多项式可交换，将两次非负读数相加得到

$ 0 lt.eq p #scale(x: 120%, y: 120%)[\(] \( s e - X \) \( s e + X \) \( s e - X \) + \( s e + X \) \( s e - X \) \( s e + X \) #scale(x: 120%, y: 120%)[\)] $

$ = 2 s thin \[ s^2 - p \( X^2 \) \] . $

再由 $p \( \( X - p \( X \) e \)^2 \) gt.eq 0$，得到#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Dispersion.lean#L17")[统一界]和#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Dispersion.lean#L57")[方差界]

#numberedeq("130")[$ p \( X \)^2 lt.eq p \( X^2 \) lt.eq s^2 . $]

这一步不需要迹态。对非交换观测，上式仍然成立。

采用所有滤波元，是为了保证对读数施加任意新滤波后仍可使用同一判断。取滤波元为单位即得普通的期望非负性。若实验只允许一种指定滤波，便不能直接照搬这个锥上的延拓论证。
]

#pagebreak()

// 44.3　一次不能逼近，能找到哪一对态
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 44.3　一次不能逼近，能找到哪一对态
]
#statement[#strong[定理 36（极小极大见证）。] 设每个自伴读数都满足某个式（129）的有限界。固定 $X$ 和 $r > 0$，以下三种情况#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Minimax.lean#L62")[等价]。]

#numberedeq("131")[$ forall B \, med exists p : quad p \( \( X - j B \)^2 \) gt.eq r^2 . $]

#numberedeq("132")[$ exists p \, q : quad p \( j B \) = q \( j B \) med med \( forall B \) \, #h(2em) p \( X \) - q \( X \) = 2 r . $]

#numberedeq("133")[$ exists m \, med forall B : quad m \( \( X - j B \)^2 \) gt.eq r^2 . $]

#strong[证明。] 设式（131）成立。令 $U = j \( frak(B)_(upright(s a)) \)$。若 $u in U$，由式（130），$W \( X - u \, s \)$ 必有 $s gt.eq r$。否则把界放宽到零与 $r$ 之间仍与式（131）矛盾。

在 $V times V$ 中记 $D = \( e \, e \)$、$J \( y \) = \( y \, - y \)$。从 $C times C$ 构造正锥

#numberedeq("134")[$ K = C times C + { J \( u \) + t \[ J \( X \) + r D \] : u in U \, med t in bb(R) } . $]

若 $c D in K$，改取子空间中的相反向量，就有 $\( c + t r \) e plus.minus \( t X - u \) in C$。相加得 $c + t r gt.eq 0$。若 $c < 0$，必有 $t > 0$。除以 $t$，得到 $W \( X - u \/ t \, r + c \/ t \)$，与前段矛盾。

因此在对角直线上，$c D mapsto c$ 为正。由有界性，每对读数加上足够大的共同常数就属于 $K$。应用里斯正延拓定理 \[35\]，得到正线性泛函 $f$，满足 $f \( D \) = 1$。

注意此处的正锥允许含有直线。线性泛函在这些直线上必须为零。下一步正是利用这些等式，把一个泛函拆成两个都归一化、在切片上完全一致的态。
]

#pagebreak()

// 44.4　从正延拓到可观测的损失
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 44.4　从正延拓到可观测的损失
]
式（134）的子空间及其相反向量同属正锥，故 $f$ 在此子空间为零。令

#numberedeq("135")[$ p \( y \) = 2 f \( 0 \, y \) \, quad q \( y \) = 2 f \( y \, 0 \) \, #h(2em) p \( X \) - q \( X \) = 2 r . $]

因为 $e in U$，两态归一化。由正性及取自伴部分可将它们#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/PairStates.lean#L20")[延拓到代数]。二者在 $U$ 上相等，式（132）得证。

令 $m = \( p + q \) \/ 2$、$Y = X - j B$。由式（130）和两数平方和界，

$ m \( Y^2 \) gt.eq frac(p \( Y \)^2 + q \( Y \)^2, 2) gt.eq frac(\( p \( Y \) - q \( Y \) \)^2, 4) = r^2 . $

这给出式（133）。它显然推出式（131），定理 36 得证。

#strong[证明定理 35。] 若式（128）失败，令 $r = sqrt(delta)$。式（131）给出违反式（127）的一对态。反之，若式（127）失败，交换这两个态使差为正，式（133）就否定式（66）。最后用定理 17。

#strong[可测的见证。] 设 $W \( X \, L \)$ 且 $L > 0$。对式（132）的一对态，切片的标签信号为零。完整实验可取模板 $r X \/ L^2$。由式（53）和式（130）得到

#numberedeq("136")[$ I_(upright(h i s t o r y)) gt.eq frac(r^2, 2 L^2) \, #h(2em) I_(upright(s l i c e)) = 0 . $]

这一#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Visible.lean#L58")[损失下界]对任意两种速率都成立。

#strong[可达的界。] 取只有两个结果的历史，观测值为 $L \, - L$。两种制备各集中在一个结果上，切片只能读常数。此时 $r = L$，完整增益为 $1 \/ 2$，式（136）恰好取等号。
]

#pagebreak()

// 44.5　如何从局部演化检查可辨识性
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 44.5　如何从局部演化检查可辨识性
]
式（127）不含待证的物理量。定理 35 同时说明，在这些代数上，它与全制备守恒同强。因此必须说明能够独立检验它的动力学依据。

#statement[#strong[命题 37（逐层传播）。] 取一组历史观测 $X_(n \, i)$。层号 $n = 0 \, 1 \, dots.h$ 可以同时覆盖所选切片的过去和未来。假定每个初层观测都来自切片。对于任意一层的每个输出，存在有限多个输入及一个固定函数，使所有态都满足]

#numberedeq("137")[$ p \( X_(n + 1 \, i) \) = F_(n \, i) #scale(x: 120%, y: 120%)[\(] p \( X_(n \, k_1) \) \, dots.h \, p \( X_(n \, k_m) \) #scale(x: 120%, y: 120%)[\)] . $]

再假定每个待测 $X$ 是这些读数的逐态期望极限，即存在一个与态无关的序列

#numberedeq("138")[$ lim_(j arrow.r oo) p \( X_(n_j \, i_j) \) = p \( X \) #h(2em) upright("for every state ") p . $]

则式（127）成立。在定理 35 的范围内，全制备的称序守恒随之成立。

#strong[证明。] 两态在初层相同。式（137）#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Propagation.lean#L38")[逐层传递]此相等关系。式（138）的极限唯一性给出#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Propagation.lean#L52")[历史态可辨识性]，再用定理 35。

每一层的更新函数可以不同。输入可以包含任意高阶相关函数。该条件适合有局部演化或收敛截断方案的模型。只给有限个矩的闭合近似，不能自动满足式（138）。

若可制备态只是全体态的一个子集，定理 36 构造出的见证未必可制备。此时可另按式（61）逐对检查。

例如在有限维量子系统中选自伴矩阵基，任意已知的逐步幺正变换都给出基系数的线性更新。所需基的期望值包括联合观测量。每步可用不同的矩阵，且可沿逆向逐步计算。
]

#pagebreak()

// 44.6　从历史态到含引力的整体读数
#sheet(13.7pt,15.3pt,22pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 44.6　从历史态到含引力的整体读数
]
#statement[#strong[定理 38（由可辨识性出发）。] 设物理历史由带单位的 $C^(*)$ 代数及其态描述，每张比较切片满足式（127）。选取两个在某个自伴读数上可区分的历史态 $p \, q$。对任意时刻和任意倍率设置，]

#numberedeq("139")[$ S_(x \, t) + O_(x \, t) = S_(y \, u) + O_(y \, u) = i > 0 . $]

在第 38、39 节的局部标定和扫描规则下，经典几何满足式（86）至（88）中相应的静态结论和运动关系。采用第 43.6 至 43.8 节的独立几何副本、正滤波权重和非零倍率时，量子读数满足式（126）及其后两项结论。

#strong[证明。] 定理 35 和定理 15 给出式（139）的等号。取能区分两态的 $X$，选取正界 $L$。用式（136）第一项的同一模板，把 $r$ 换为期望差的一半，得严格正的#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Anchor.lean#L23")[预测增益]。若两态相同则全为零。

对经典几何，两次标定只需满足同一组独立试验。式（128）允许在汇总态下逼近读数，式（139）提供反演分母。应用定理 23，得到#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L46")[静态定理]和#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L56")[非静态变化界]。

量子分支保留原来的滤波次序。用同一参照逐项反演独立副本的二阶矩，再应用定理 34，得到#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L75")[静态整体结论]和#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L87")[运动余项]。

这个正数来自标签制备，保证仪器有参照。它不推出质量严格为正，亦不保证整体汇总有限。

#strong[逻辑检验。] 只保留式（127），改变引力标定或分段记账规则，式（139）不动而能量可以改变。因此，本文证明的是由可辨识性、静态几何和独立标定共同产生的推论。
]

#pagebreak()

// 45　保持形状的伸缩定律
#sheet(13.7pt,15.3pt,24pt)[
= 45　保持形状的伸缩定律
第 41 节说明，仅测体积变化率时会遗漏剪切。本节给出形状保持不变时的精确公式。参考空间可以有非均匀的截面曲率，各层也不必是圆球。

== 45.1　从标尺变化到两个几何系数
取固定的空间标记和法向固有时间 $tau$。用带长度单位的参考度规 $h_0$，令比例 $a$ 无量纲。这个约定下，第 40 节的物理半径为参考半径乘以 $a$。

#numberedeq("140")[$ h_tau = a \( tau \)^2 h_0 \, quad a > 0 \, quad v = frac(d a, d tau) \, quad R = a R_0 \, quad R thin partial_tau log \( a ell_0 \) = R_0 v . $]

沿同一曲面，归一化面积测度不变。高斯曲率除以 $a^2$，向外形算符除以 $a$，故无量纲的 $k \, Z$ 不变。由式（140）每个切向标尺给出同一个#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ScaledSurface.lean#L22")[时间速率]，于是 $Y = R_0 v thin upright(bold(1))$。

设 $chevron.l dot.op chevron.r_0$ 为参考面平均。式（82）给出两个独立于时刻的系数

#numberedeq("141")[$ A = frac(R_0, 2 G) chevron.l k - det Z chevron.r_0 \, #h(2em) B = frac(R_0^3, 2 G) \, #h(2em) m = a \( A + v^2 B \) . $]

这里 $A \, B$ 是随曲面变化的剖面。第一项含参考空间的几何，第二项由变化率引入。式（141）可用先前的参照和当前六个对称增益#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ScaledSurface.lean#L73")[独立测得]。

这个运动学条件比任意空间形变严格。并非任意给定的 $a \( tau \)$ 与物质源都满足引力场方程。
]

#pagebreak()

// 45.2　有半径涨落时的同比例伸缩
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 45.2　有半径涨落时的同比例伸缩
]
沿用第 43.6 节的测量次序。为免与式（141）的系数混淆，记参考滤波为 $F$，参考半径算符为 $L = F^(*) F$。固定内禀算符和空间方向三元组。把式（140）的测量规则延拓为

#numberedeq("142")[$ F_a = sqrt(a) thin F \, quad F_a^(*) F_a = a L \, #h(2em) Y = \( v L \, 0 \, 0 \) \, quad cal(Q) \( Y \) = v^2 L^2 . $]

这是指定的伸缩实验。仅有半径均值按比例变化，不能保证式（142）成立。假定同一独立几何态 $omega$ 满足 $omega \( L \) > 0$。则 $b_a = a thin omega \( L \)$，按式（126）得

#numberedeq("143")[$ A = frac(omega \( F^(*) \( hat(k) - cal(Q) \( Z \) \) F \), 2 G) \, #h(2em) B = frac(omega \( \( L F \)^(*) \( L F \) \), 2 G) gt.eq 0 . $]

#strong[推导。] 把平方根倍率从期望值两侧各提出一次。由线性和式（142），

$ omega \( F_a^(*) \( hat(k) + cal(Q) \( Y \) - cal(Q) \( Z \) \) F_a \) $

$ = a [omega \( F^(*) \( hat(k) - cal(Q) \( Z \) \) F \) + v^2 omega \( F^(*) L^2 F \)] . $

所以仍有 $m = a \( A + v^2 B \)$。无需将 $F$ 移过 $L$ 或任何方向观测。按式（123）用六个独立副本的对称增益，可以#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ScaledQuantum.lean#L88")[恢复同一结果]。

取标量滤波 $F = sqrt(R_0) thin upright(bold(1))$，并以面积平均作态，就得到式（141）。一般情况下，$B$ 可与 $omega \( L \)^3 \/ \( 2 G \)$ 不同。

特别地，把滤波次序换成先乘以速率再施加滤波，会把式（143）中的 $L F$ 换成 $F L$。即使伸缩因子的幂次相同，预报的系数也可能不相等。
]

#pagebreak()

// 45.3　经典与量子实验的共同伸缩律
#sheet(13.7pt,15.3pt,24pt)[
#metadata("scalinglaw") <scalinglaw>
#[#show heading.where(level:2):it=>firstsub(it.body)
== 45.3　经典与量子实验的共同伸缩律
]
固定一族随动扫描。零端使用零系数。将式（141）或（143）的两组剖面记为 $A_sigma \, B_sigma$。对实数 $q$ 定义

#numberedeq("144")[$ H_sigma \( q \) = upright(V a r)_sigma \( A_sigma + q B_sigma \) \, #h(2em) H \( q \) = inf_sigma H_sigma \( q \) . $]

#statement[#strong[定理 39（同比例伸缩）。] 在定理 38 的制备和标定条件下，分别使用式（140）或式（142）的几何，得到]

#numberedeq("145")[$ E_sigma \( tau \) = a \( tau \) H_sigma \( v^2 \) \, #h(2em) E_(*) \( tau \) = a \( tau \) H \( v^2 \) . $]

#strong[证明。] 对每个有限剖分，先将标定转成六路增益给出的质量。式（141）或（143）使常数 $a > 0$ 从每个绝对值中提出。再取上确界及下确界。#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoScales.lean#L33")[经典]和#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoScales.lean#L47")[量子]两条证明均从可辨识性推出参照。

在两次速率绝对值相等的事件上有 $a_r E_(*) \( t \) = a_t E_(*) \( r \)$，包括膨胀后等速收缩。若所有方向固定，则 $v = 0$ 且 $a$ 恒定，式（145）给出静态守恒。

逐路径对两个输入取凸组合，由三角不等式知 $H_sigma$ #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Stretch.lean#L46")[为凸函数]。下确界未必保留凸性。但设 $D = sup_sigma upright(V a r)_sigma B_sigma$，仍有#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Stretch.lean#L59")[双边控制]

#numberedeq("146")[$ H \( p \) lt.eq H \( q \) + \| p - q \| D \, #h(2em) H \( q \) lt.eq H \( p \) + \| p - q \| D . $]

该式对扩展非负实数成立，约定零乘无穷等于零。

#graphic("figures/profiles.svg")[图 14　式（147）后的三点例子。左图为三次归一化剖面，右图虚线为直接插值总量的误差来源。]
]

#pagebreak()

// 45.4　用两次读数预报第三次
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 45.4　用两次读数预报第三次
]
式（145）中 $H$ 的形状取决于整个空间。只知道两次总量，通常不足以确定该函数。但是若保存有标签的逐面质量，第三次的检验就很直接。

#statement[#strong[命题 40（两次标定）。] 在同一族模板上测得两次完整质量剖面 $m_1 \, m_2$。已知相应的尺度 $a_j$ 与 $q_j = v_j^2$，且 $q_1 eq.not q_2$。给出第三次的尺度与速度平方，就有]

#numberedeq("147")[$ m_3 = frac(a_3, q_2 - q_1) [\( q_2 - q_3 \) m_1 / a_1 + \( q_3 - q_1 \) m_2 / a_2] . $]

#strong[证明。] 在每张曲面上，$m_j \/ a_j = A + q_j B$。把前两次代入式（147）。系数和为一，速度平方的加权和为 $q_3$。式（147）由此成立。对预报剖面施行同一总变差和路径选择，即得第三次的#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ReadScale.lean#L55")[整体结果]。

这个预报不需要第三次的对称增益，也不需要把三次引力质量都当作输入。用新测的六路读数和同一参照可以独立复核。若不吻合，至少有一项前提失效，例如标记的面改变，或自由度出现额外的剪切。

#strong[两个限制。] 式（147）在取绝对值及上确界之前使用。若 $\| q_2 - q_1 \|$ 很小，插值或外推容易受到实验误差影响。它也不从初始数据预报速度。若需预报速度大小，仍要引入第 40.1 节那样的动力学输入。

例如取两次速度平方为零和一，三点剖面系数为 $A = \( 0 \, - 1 \, 2 \)$、$B = \( 0 \, 2 \, 1 \)$。归一化总变差分别为四和三。速度平方为一半时，先插值得到 $\( 0 \, 0 \, 5 \/ 2 \)$，变差为 $5 \/ 2$，直接平均两个变差会误报 $7 \/ 2$。这里只检验剖面代数。
]

#pagebreak()

// 45.5　非紧空间中至多一个例外速度平方
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 45.5　非紧空间中至多一个例外速度平方
]
固定一条扫描，省略下标。取任意两个不同的实数 $p \, q$。以下结论不假设总量有限。

#statement[#strong[定理 41（两次有限的判据）。] 对式（144）的单条扫描，]

#numberedeq("148")[$ H_sigma \( p \) \, H_sigma \( q \) < oo quad arrow.l.r.double quad upright(V a r) thin A \, upright(V a r) thin B < oo . $]

#strong[证明。] 对任意实系数 $c$，由分段定义直接得到#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Stretch.lean#L21")[齐次性]及#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Variation.lean#L98")[三角界]

$ upright(V a r) \( c f \) = \| c \| thin upright(V a r) \( f \) \, #h(2em) upright(V a r) \( f + g \) lt.eq upright(V a r) \( f \) + upright(V a r) \( g \) . $

若两次有限，取两条质量剖面的归一化差，得到 $\( p - q \) B$ 有限变差。因 $p eq.not q$，所以 $B$ 有限变差，减回去又得 $A$ 有限变差。反向立刻成立，并给出所有有限实数输入的有限性。

若参考面积半径沿扫描无上界，则式（141）的 $B$ 无上界。固定起点比较两点，便知#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/FiniteSpeeds.lean#L32")[其总变差无穷]。因此

#numberedeq("149")[$ E_sigma \( t \) \, E_sigma \( u \) < oo quad arrow.r.double quad v_t^2 = v_u^2 . $]

这里使用了两个时刻的尺度都严格为正。可有一个速度平方使两个无界项抵消。定理并未保证存在这个值。也不能用不同路径各自的有限性代替式（149）中的同一条路径。

因而空间无穷远处的收敛有额外的几何内容，在时间上传递同一条称序参照并不能消除它。

#strong[实例。] 取曲率为负一的参考空间，标准球面半径 $r = sinh chi$。时间速率为 $r v$，外向速率的平方为 $1 + r^2$。于是 $m = a \( v^2 - 1 \) r^3 \/ \( 2 G \)$。在 $v^2 = 1$ 时处处抵消，其余情形截断总变差随半径的三次方增长。
]

#pagebreak()

// 46　圆空间中连续体积扫描的总量
#sheet(13.7pt,15.3pt,24pt)[
= 46　圆空间中连续体积扫描的总量
第 42.3 节的面积检验还能从包围体积的连续变化得到。以下给出所需几何估计的一种直接证明。它只需半体积处的锐界，无需使用球面等周不等式的完整形式 \[36\]。

== 46.1　随机测地线的面积界
取半径 $a$ 的三维圆球空间。光滑区域占体积分数 $z$，边界面积为 $A$。令 $P \, Q$ 按归一化体积独立取样。测地距离为 $a theta$，由极坐标体积元，夹角密度为 $2 sin^2 theta \/ pi$。

给定夹角，初始切向量在单位二球面上均匀。沿最短大圆弧走过任意固定比例后，位置与单位切向量仍联合均匀。这是因为正交旋转对有向正交二标架传递，而沿大圆移动与旋转可交换。对径点是零测集。

故夹角均值和单位切向量对一个固定单位方向投影的绝对值均值分别是

#numberedeq("150")[$ 2 / pi integral_0^pi theta sin^2 theta thin d theta = pi / 2 \, #h(2em) 1 / 2 integral_(- 1)^1 \| u \| thin d u = 1 / 2 . $]

给定光滑函数 $f$，以最短弧上方向导数绝对值的积分控制端点差。先固定角度，再对位置和方向取平均，用式（150）和体积 $V = 2 pi^2 a^3$ 得

#numberedeq("151")[$ bb(E) \| f \( P \) - f \( Q \) \| lt.eq frac(pi a, 4 V) integral \| nabla f \| thin d V . $]

此处使用紧致性和光滑性保证积分可交换。
]

#pagebreak()

// 46.2　从区域边界到最小扫描总量
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 46.2　从区域边界到最小扫描总量
]
在光滑紧致边界的管状邻域内，令 $s$ 为朝区域内部取正的符号距离。取平滑递增函数 $eta$，在 $s lt.eq - 1$ 时取零，在 $s gt.eq 1$ 时取一。对充分大的 $n$，取 $f_n = eta \( n s \)$ 并向两侧常值延拓。

端点落在边界上的概率为零。支配收敛给出式（151）左端极限 $2 z \( 1 - z \)$。梯度只分布在宽度 $2 \/ n$ 的管内。以 $u = n s$ 换元，用平行曲面的面积在零处连续 \[37\]，得

$ integral \| nabla f_n \| thin d V = integral_(- 1)^1 eta' \( u \) A \( u \/ n \) thin d u arrow.r A . $

这里 $A \( s \)$ 为平行面面积。代入式（151）得到

#numberedeq("152")[$ frac(A, 4 pi a^2) gt.eq 4 z \( 1 - z \) . $]

#statement[#strong[定理 42（圆空间的选择）。] 考察起终面积为零、包围体积分数连续地从零变到一、内部叶面为光滑区域边界的扫描。若指定类含标准圆球扫描，则]

#numberedeq("153")[$ E_(*) = frac(a \( 1 + dot(a)^2 \), G) . $]

#strong[证明。] 介值定理保证某一叶面分割一半体积。此处式（152）令归一化面积至少为一。应用命题 29。

Lean 验证#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/CapArea.lean#L23")[角度常数]、#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/CapArea.lean#L36")[方向均值]和#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/CapArea.lean#L79")[面积推论及极小化]。下一节给出路径估计与极限的证明接口。
]

#pagebreak()

// 46.3　把随机弧线估计分成可复验的步骤
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 46.3　把随机弧线估计分成可复验的步骤
]
将长度除以球半径，记 $b = A \/ \( 4 pi a^2 \)$。对随机端点的区域指示函数记 $P_0 \, Q_0$。由两者取值为零或一，

$ \| Q_0 - P_0 \| = P_0 + Q_0 - 2 P_0 Q_0 . $

两者均值均为 $z$，独立取样使乘积均值为 $z^2$，故可#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/EndpointLaw.lean#L35")[直接积分]。沿每条弧线的参数 $t in \[ 0 \, 1 \]$ 记光滑近似读数为 $F_n \( t \)$。

设 $A_0 \( s \)$ 为归一化平行面面积。令 $nu$ 为密度 $eta'$ 给出的概率测度，$r_n$ 为趋零的管宽参数。对每个固定的弧线参数，旋转不变性和换元给出的输入为

#numberedeq("154")[$ g_n = integral A_0 \( r_n u \) thin d nu \( u \) \, #h(2em) bb(E) \| partial_t F_n \( t \) \| = pi / 2 thin 1 / 2 thin 2 / pi thin g_n . $]

式中三项系数依次来自夹角均值、投影均值、单位面积与体积的归一化之比。给定式（154）的矩分解，对几乎每条弧用微积分基本定理，再#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ArcTest.lean#L50")[交换两次积分]，得到

$ bb(E) \| F_n \( 1 \) - F_n \( 0 \) \| lt.eq g_n \/ 2 . $

左端由有界收敛趋于 $2 z \( 1 - z \)$。在固定的小管中面积有界且在零处连续，所以 $g_n arrow.r b$。这给出式（152）。

Lean 从端点联合矩、沿弧导数、可积性、式（154）及上述局部收敛资料推出#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ArcTest.lean#L80")[面积下界]。球面旋转测度、真实管状坐标和相应换元由正文论证。

为使极限论证可复核，弧线数据要求在几乎每条弧上处处可微、沿弧可积和导数绝对值联合可积。端点差的绝对值至多为一。光滑近似在每个固定管宽下满足这些条件，换序时无需对全部管宽给出同一个导数上界。
]

#pagebreak()

// 47　更换扫描能否消除剪切反例
#sheet(13.7pt,15.3pt,24pt)[
#metadata("compressed") <compressed>
= 47　更换扫描能否消除剪切反例
定理 27 固定标准球面扫描。一个可能的反驳是，在每次观测中都允许选择代价最低的扫描，两个结果也许会重合。现在直接比较两个下确界。

仍用式（97）至（108）的同一闭合解和标记。每次比较的扫描类均含标准球面扫描。每条扫描从零面积到零面积，光滑内部叶面所包围的体积分数连续地由零变到一。两时刻的内禀度规都为单位圆三球面。

#statement[#strong[定理 43（优化后的剪切反例）。] 对式（80）、（84）和（85）的标定，任意这样的扫描类都满足]

#numberedeq("155")[$ 1 + 5 / 4 epsilon.alt^2 lt.eq G E_(*) \( 0 \) lt.eq 1 + 9 epsilon.alt^2 \, #h(2em) G E_(*) \( pi \) = 1 + epsilon.alt^2 . $]

即使把每个点的整段相对体积历史也告诉预测者，仍不能只凭守恒标签、当前内禀度规、体积尺度和速率写出这两个总量。任意这样的输出 $hat(E)$ 都满足

#numberedeq("156")[$ max { \| E_(*) \( 0 \) - hat(E) \( 0 \) \| \, \| E_(*) \( pi \) - hat(E) \( pi \) \| } gt.eq frac(epsilon.alt^2, 8 G) . $]

#strong[证明思路。] 第 46 节迫使每条扫描遇到一张平分体积的大面积曲面。第二个时刻的截面曲率处处有足够大的下界。第一个时刻却有曲率偏小的方向，直接取点态最小值不够。为此将同一曲面轻微压缩，再用一次面积界。

这一比较只改变辅助几何。它不要求第三次物理观测，也不要求极小路径存在。
]

#pagebreak()

// 47.1　任意切平面的两个时刻
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 47.1　任意切平面的两个时刻
]
在单位三球面上以 $x = cos chi$ 表示极向高度。取任意曲面上的正交单位切向量 $e_1 \, e_2$ 和空间单位法向量 $nu$。令 $u = e_1 \( x \)$、$v = e_2 \( x \)$、$n = nu \( x \)$。在四维欧氏空间把极轴单位向量沿位置和这三个方向展开，有

$ x^2 + u^2 + v^2 + n^2 = 1 . $

令 $k = 1 \, - 1$ 依次标记 $t = 0 \, pi$。这里的符号只标记两个事件。式（98）求导得到角向伸缩率 $beta = epsilon.alt p$ 及径向伸缩率 $alpha = epsilon.alt \[ p - 3 k \( 1 - x^2 \) \]$，其中 $p = 2 + k \( 1 - x^2 \)$。

由于 $d x = - sin chi thin d chi$，三维伸缩张量以及切向行列式可写为

#numberedeq("157")[$ T = epsilon.alt \( p h - 3 k thin d x ⊗ d x \) \, #h(2em) det T_parallel = epsilon.alt^2 p thin \[ p - 3 k \( u^2 + v^2 \) \] . $]

这里 $h$ 是单位圆度规。写 $eta = epsilon.alt^2$。由高斯方程，时空切向截面曲率是空间截面曲率一加上式（157）的行列式。令 $cal(K)_plus.minus = 1 + eta D_plus.minus$，则

#numberedeq("158")[$ D_(+) = \( 3 - x^2 \) \( 2 x^2 + 3 n^2 \) \, #h(2em) D_(-) = \( 1 + x^2 \) \( 1 + x^2 + 3 u^2 + 3 v^2 \) . $]

所以有#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Compression.lean#L49")[两个方向界]

#numberedeq("159")[$ D_(+) gt.eq 4 x^2 + 6 n^2 \, #h(2em) D_(-) gt.eq 1 . $]

在赤道且切平面包含极向方向时，第一项可以为零。仅取全空间最小截面曲率无法证明式（155）。

更具体地，伸缩张量对径向的本征值是径向长度系数的对数导数，对垂直的两个方向则是角向标尺的对数导数。将径向投影乘以这两个本征值之差，得到式（157）的第二项。此写法在极点仍光滑，不需要为极点单独指定径向。
]

#pagebreak()

// 47.2　用极向压缩同时控制面积和体积
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 47.2　用极向压缩同时控制面积和体积
]
在四维欧氏空间，线性映射 $L$ 只把极向坐标乘以 $sqrt(1 - d)$，保留其余三个坐标。对单位位置向量 $P$ 定义

#numberedeq("160")[$ d = 13 / 5 eta \, quad H = \| L P \|^2 = 1 - d x^2 \, quad Psi \( P \) = frac(L P, sqrt(H)) . $]

因 $0 < epsilon.alt lt.eq 1 \/ 200$，有 $0 < d < 1 \/ 1000$。用逆线性映射再归一化即得逆映射，所以这给出整个圆三球面的微分同胚。

#strong[面积与体积元。] 对切向量 $e_i$ 记 $a_i = e_i \( x \)$。将 $L e_i$ 投影到 $L P$ 的正交补并除以 $sqrt(H)$。在任意正交标架上，因 $chevron.l L P \, L e_i chevron.r = - d thin x a_i$，得到

#numberedeq("161")[$ chevron.l d Psi \( e_i \) \, d Psi \( e_j \) chevron.r = delta_(i j) / H - frac(d thin a_i a_j, H^2) . $]

取两个切向量，再取三个切向量。相应的格拉姆行列式开正平方根就是面积与体积的倍率。用式（157）之前的单位向量恒等式化简，得

#numberedeq("162")[$ J = sqrt(1 - d + d n^2) / H^(3 \/ 2) \, #h(2em) W = sqrt(1 - d) / H^2 gt.eq 1 - d . $]

因 $0 < H lt.eq 1$ 且 $sqrt(1 - d) gt.eq 1 - d$，体积界立即成立。Lean 验证二阶、三阶行列式的展开，以及#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Compression.lean#L62")[体积下界]。

可逐项核对。例如在切向二阶情形，原矩阵为单位阵的倍数减一个秩一项。其行列式为 $H^(- 3) \[ H - d \( u^2 + v^2 \) \]$。三阶时再减去法向投影，行列式是 $H^(- 4) \[ H - d \( u^2 + v^2 + n^2 \) \]$。两者和式（162）的平方相同。
]

#pagebreak()

// 47.3　曲率与面积倍率的逐点比较
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 47.3　曲率与面积倍率的逐点比较
]
取 $z = d thin x^2$，有 $0 lt.eq z lt.eq 1 \/ 1000$。下列两个初等界保留足够的余量

#numberedeq("163")[$ \( 1 - z \)^(- 3 \/ 2) lt.eq 1 + 20 / 13 z \, #h(2em) sqrt(1 - d + d n^2) lt.eq 1 - d / 2 \( 1 - n^2 \) . $]

#strong[验证。] 将第一项两边平方并清除正分母。用 $\( 1 - z \)^3 gt.eq 1 - 3 z$，得到

$ (1 + 20 / 13 z)^2 \( 1 - z \)^3 gt.eq (1 + 40 / 13 z) \( 1 - 3 z \) $

$ = 1 + frac(z \( 1 - 120 z \), 13) gt.eq 1 . $

第二个界由平方根曲线在一处的切线给出。其右端不超过一。乘回式（162），得到

$ J lt.eq 1 - 13 / 10 eta + 13 / 10 eta n^2 + 4 eta x^2 . $

选择式（160）的压缩幅度，是为了使最后一项恰好等于式（159）的高度项。法向项还留有余量。于是逐点有

#numberedeq("164")[$ cal(K)_(+) gt.eq J + 13 / 10 eta \, #h(2em) cal(K)_(-) gt.eq 1 + eta . $]

也就是说，第一时刻曲率偏低的面片恰好可以用一种统一压缩减小面积倍率。对整张曲面的估计还需要控制压缩后区域的体积。

系数的大小可以从两处检验。若压缩过小，第一项中的常数余量不能超过第二时刻的曲率增量。若压缩过大，正的高度项又未必能被式（159）控制。所选有理数同时满足两项要求，并给第 47.4 节的体积误差留下余量。
]

#pagebreak()

// 47.4　从半体积曲面到能量差
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 47.4　从半体积曲面到能量差
]
任取一条扫描。由介值定理选一张恰好平分体积的面 $Sigma$。记其归一化面积为 $b$，压缩后的相应面积为 $b'$，包围的体积分数改为 $z'$。压缩是双射，对原来的两侧都可用式（162），故

$ z' gt.eq \( 1 - d \) \/ 2 \, #h(2em) 1 - z' gt.eq \( 1 - d \) \/ 2 . $

对原曲面和像曲面分别使用式（152），得到#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/HalfLeaf.lean#L81")[两个下界]

#numberedeq("165")[$ b gt.eq 1 \, #h(2em) b' gt.eq 4 z' \( 1 - z' \) = 1 - \( 2 z' - 1 \)^2 gt.eq 1 - d^2 . $]

以 $d mu = d A \/ \( 4 pi \)$ 积分。因 $b' = integral J thin d mu$ 且 $d^2 lt.eq eta \/ 20$，式（164）给出

#numberedeq("166")[$ integral cal(K)_(+) thin d mu gt.eq b' + 13 / 10 eta b gt.eq 1 + 5 / 4 eta \, quad integral cal(K)_(-) thin d mu gt.eq 1 + eta . $]

由式（80），$2 G m_plus.minus = sqrt(b) integral cal(K)_plus.minus thin d mu$。起点、该面和终点的三点剖分使整条扫描的总量至少为此处质量的两倍。这对每条扫描都成立，故对下确界也成立。

标准球面扫描给出式（102）的两个上界。第二个与下界相等。于是式（155）成立。所列预测输入由式（98）和（99）相同，应用三角不等式得式（156），#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Separated.lean#L72")[定理 43 得证]。

#graphic("figures/minimized.svg")[图 15　优化后首个总量的上下界与第二个总量的确值。右图放大界间距离，线段表示证明范围。]
]

#pagebreak()

// 47.5　如何从后期的增益读出这个差
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 47.5　如何从后期的增益读出这个差
]
#statement[#strong[定理 44（读数检验）。] 采用定理 38 的历史态可辨识条件与可区分的标签制备。把共同的正参照 $i$ 传给两个时刻的仪器。已知两次的空间截面曲率均为一。此时每个面片只需三个时间方向增益，就能按式（80）及（84）至（85）重建式（155）的两个整体读数。]

#strong[证明。] 用参考空间的曲率半径作标尺单位。可在非退化曲面上把倍率调为面积半径的倒数。记伸缩张量在切平面上的矩阵元为 $A \, B \, C$，分别表示两个对角元及交叉项。按式（81）测

#numberedeq("167")[$ s = #scale(x: 120%, y: 120%)[\(] S_(\( A + B \) \/ 2) \, S_(\( A - B \) \/ 2) \, S_C #scale(x: 120%, y: 120%)[\)] \, #h(2em) 1 + d_i \( s \) = 1 + A B - C^2 . $]

右端正是式（157）给出的时空截面曲率。按式（166）的积分方法恢复质量，退化端取零。逐面重建的剖面完全相同，取总变差和下确界得到

#numberedeq("168")[$ E_(*)^(upright(o b s)) \( pi \) = frac(1 + epsilon.alt^2, G) \, #h(2em) E_(*)^(upright(o b s)) \( 0 \) - E_(*)^(upright(o b s)) \( pi \) gt.eq frac(epsilon.alt^2, 4 G) . $]

#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Minimized.lean#L65")[这条证明]从式（127）推出可用的参照，并保留定理 43 的几何条件。式（156）禁止仅凭体积预报，式（168）使用了额外的方向读数，二者相容。

空间截面曲率未知时，仍需式（82）的内禀项和向外读数。

对于零时刻，只能从式（155）给出真实极小值的区间。这里所谓重建，是指给定扫描类上全部所需读数即可计算同一个下确界。没有凭空得到一条最优扫描，也没有证明有限个测站足以精确计算下确界。
]

#pagebreak()

// 48　从体积和剪切到精确总量
#sheet(13.7pt,15.3pt,24pt)[
= 48　从体积和剪切到精确总量
第 47 节证得两个下确界不同，但第一个值只知道范围。现在把体积速率和剪切速率作为两个独立参数，求一族圆切片上的确值。所需的两个方向读数最后可以在同一个地点完成。

== 48.1　同一瞬时形状的不同运动
取式（97）的同步坐标，允许尺度和形状分别由光滑函数 $a \( t \) > 0$ 和 $f \( t \)$ 指定。记

#numberedeq("169")[$ W = 1 + f sin^2 chi > 0 \, #h(2em) X = a \/ W^2 \, #h(2em) R = a W sin chi . $]

在一次 $f = 0$ 的访问上，空间是半径 $rho = a$ 的圆三球面。记 $V = dot(a)$ 和 $Sigma = rho dot(f)$，点表示法向固有时间导数。$X R^2 = a^3 sin^2 chi$ 表明体积给出第一项。沿径向和角向对长度取对数导数，得到

#numberedeq("170")[$ rho alpha = V - 2 Sigma sin^2 chi \, #h(2em) rho beta = V + Sigma sin^2 chi . $]

这两个#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/RodSignal.lean#L49")[方向响应]在极点重合。三条主方向上的平均给出 $V$。第二项在体积中精确抵消，不要求扰动只有一阶。

取 $V = tau v$，$Sigma = tau k s$，其中 $tau \, k in { - 1 \, 1 }$。以下计算适用于

$ 0 lt.eq 2 s lt.eq v lt.eq 1 \/ 100 . $

时间取向改变使两个带符号速率同时变号。$k$ 表示二者的相对符号。$s = 0$ 时任选一支。这个区间足以包含两组闭合解，未主张它是最大的适用区间。
]

#pagebreak()

// 48.2　任意曲面的质量
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 48.2　任意曲面的质量
]
在参考单位球面上取极向高度 $x = cos chi$ 和 $z = x^2$。令 $n$ 为极轴在曲面单位法向上的分量，$u_1 \, u_2$ 为在两条正交单位切向上的分量。于是 $z + n^2 + u_1^2 + u_2^2 = 1$。以下面积都以单位球面为准。

记 $P_k = v + k s \( 1 - z \)$。由式（170），切平面的伸缩矩阵乘以 $rho$ 后为 $tau \( P_k upright(bold(1)) - 3 k s thin u u^top \)$，其中 $u = \( u_1 \, u_2 \)^top$。取#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/RodSignal.lean#L63")[行列式]并用高斯方程，得到时空截面曲率乘以半径平方的结果

#numberedeq("171")[$ F_k = 1 + P_k #scale(x: 120%, y: 120%)[\[] P_k - 3 k s \( 1 - z - n^2 \) #scale(x: 120%, y: 120%)[\]] . $]

时间取向 $tau$ 因平方而消失。对一张面积为 $4 pi b$ 的参考曲面，物理面积半径为 $rho sqrt(b)$。把式（171）代入式（80），记 $d mu = d A \/ \( 4 pi \)$，得

#numberedeq("172")[$ m_k = frac(rho, 2 G) sqrt(b) integral F_k thin d mu . $]

这里 $b$ 是归一化面积，$d mu$ 的总量也是 $b$。若把积分错换成面平均，半径的幂次会少二。

比较扫描类只需用到三个几何条件。每条扫描从零面积回到零面积，内部是光滑嵌入的闭合分割面，内侧体积分数连续地从零变到一。扫描可以绕行或回退。式（84）取整段总变差，式（85）再对预先指定的非空类取下确界。

非空扫描类可以只含某些观察者能实现的扫描，也可以包含所有满足上述条件的扫描。必须在比较两次事件前规定同一类。临时随测量结果更换允许的类，会把规则改变与总量变化混在一起。
]

#pagebreak()

// 48.3　两个方向选择
#sheet(13.7pt,15.3pt,24pt)[
#metadata("tworate") <tworate>
#[#show heading.where(level:2):it=>firstsub(it.body)
== 48.3　两个方向选择
]
#statement[#strong[定理 45（圆切片的双速率定律）。] 满足第 48.1 节的速率条件，采用式（172）的标定。设扫描类满足第 48.2 节的几何条件。定义]

#numberedeq("173")[$ L_(+) = 1 + v^2 - 2 / 3 v s - 16 / 15 s^2 \, #h(2em) L_(-) = 1 + \( v - s \)^2 . $]

则 $G E_(* \, k) \/ rho gt.eq L_k$。对正支，若扫描类包含以一条垂直于原极轴的直线为极轴的纬面扫描，便取等。对负支，若扫描类包含原极轴的纬面扫描，便取等。包含这两组时，

#numberedeq("174")[$ E_(* \, +) = rho / G L_(+) \, #h(2em) E_(* \, -) = rho / G L_(-) . $]

这个#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/OptimalPair.lean#L65")[结论]给出达到下确界的扫描，不断言极小扫描唯一。若 $s = 0$，两式都回到式（153）。若 $s > 0$，有

$ L_(+) - L_(-) = 4 / 3 v s - 31 / 15 s^2 gt.eq 3 / 5 s^2 . $

这是#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoRates.lean#L67")[相对符号的效应]。只给两个速率的绝对值还缺一个二元选择。

#strong[证明安排。] 先对每张平分体积的曲面证明式（172）的下界。这要求同时控制面积、曲率和辅助映射带来的体积偏差。然后让两组相互垂直的扫描分别达到下界。第 51 节给出不必遍历所有曲面的读数方法。
]

#pagebreak()

// 49　平分体积曲面的精确界
#sheet(13.7pt,15.3pt,24pt)[
= 49　平分体积曲面的精确界
== 49.1　给随机端点加权
把体积分布归一为概率测度 $nu$。用 $phi.alt$ 表示分割面的两侧，内侧取 $1$，外侧取 $- 1$。本节取平分体积的曲面，故 $integral phi.alt thin d nu = 0$。给定两独立均匀点 $P \, Q$，记夹角为 $theta$。对每个整数 $j gt.eq 0$，沿最短弧使用同一权重

#numberedeq("175")[$ W_j = 1 - \( P dot.op Q \)^(2 j) = 1 - cos^(2 j) theta . $]

由于 $0 lt.eq W_j lt.eq 1$，第 46 节的光滑截断、控制收敛和换序仍可使用。固定夹角时，旋转不变性使弧上任一固定相对位置均匀，条件切向在单位二球面上均匀。切向的绝对投影均值仍为 $1 \/ 2$。将 $Q$ 换成 $- Q$ 保持分布和权重，夹角变为 $pi - theta$。所以

$ bb(E) \[ W_j theta \] = pi / 2 thin bb(E) W_j . $

对内侧示性函数的光滑逼近沿弧积分，积分速度的上界乘以这个长度矩。管状邻域的归一化梯度积分仍趋于 $2 b \/ pi$。由此得#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/WeightedArc.lean#L68")[加权端点不等式]

#numberedeq("176")[$ bb(E) #h(-1em) [W_j lr(|frac(phi.alt \( P \) - phi.alt \( Q \), 2)|)] lt.eq b / 2 thin bb(E) W_j . $]

权重在整条弧上不变。改变端点配对的统计权重不改变空间度规。
]

#pagebreak()

// 49.2　面积多出来的部分能约束什么
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 49.2　面积多出来的部分能约束什么
]
#statement[#strong[定理 46（分割面高度矩）。] 对归一化面积为 $b$ 的光滑半体积分割面，任取极轴。以该轴的高度平方为 $z$。则]

#numberedeq("177")[$ lr(|integral phi.alt thin z^j thin d nu|) lt.eq sqrt(b - 1) #h(2em) \( j = 0 \, 1 \, dots.h \) . $]

#strong[证明。] 式（152）给出 $b gt.eq 1$。由两侧符号关系，式（176）中的绝对值等于 $\( 1 - phi.alt \( P \) phi.alt \( Q \) \) \/ 2$。端点独立且符号均值为零。展开并移项得

#numberedeq("178")[$ bb(E) \[ phi.alt \( P \) phi.alt \( Q \) \( P dot.op Q \)^(2 j) \] lt.eq \( b - 1 \) bb(E) W_j lt.eq b - 1 . $]

取第一个坐标为极向坐标。展开内积的幂，左端等于

$ sum_(i_1 \, dots.h \, i_(2 j) = 1)^4 (integral phi.alt \( P \) P_(i_1) dots.h.c P_(i_(2 j)) thin d nu \( P \))^2 . $

所有项非负。只保留全取第一坐标的项，就得到式（177）。在 $j = 0$ 时左端为零。证明没有关于分割面形状的先验假设。

#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/PolarMoment.lean#L52")[独立乘积展开]在 Lean 中按幂次归纳。#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Deficit.lean#L81")[高度矩界]还使用式（176），而每个权重下的旋转平均是几何输入。若面积恰与赤道相同，则关于任意极轴，所有这些偶次矩在两侧都相等。
]

#pagebreak()

// 49.3　选择与曲率相配的高度映射
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 49.3　选择与曲率相配的高度映射
]
下文集中处理正支。把式（171）按法向分量分开。记

$ A = 1 + \( v + s \) \( v - 2 s \) \, #h(2em) C = v s + 4 s^2 \, #h(2em) D = 2 s^2 \, $

#numberedeq("179")[$ F_(+) = A + C z - D z^2 + 3 s P_(+) n^2 \, #h(2em) L = L_(+) = A + C \/ 3 - D \/ 5 . $]

希望在 $n = 0$ 的切平面上把第一项精确写成常数乘面积雅可比。沿固定经度改变高度，用

$ p = frac(C \/ 3 - D \/ 5, L) \, #h(2em) q = frac(D, 5 L) \, #h(2em) h = p - q z \, $

#numberedeq("180")[$ y \( x \) = x \[ 1 - \( 1 - z \) h \] \, #h(2em) a_1 \( z \) = 1 - p + 3 \( p + q \) z - 5 q z^2 . $]

此处 $a_1$ 是辅助映射的导数。#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/PolarProfile.lean#L29")[直接求导]得 $d y \/ d x = a_1 \( z \)$，且 $L a_1 = A + C z - D z^2$。反过来，从这个导数和端点条件积分，也得到式（180）。因此映射不是根据候选扫描的总能量拟合出来的。

由 $2 s lt.eq v$ 可知 $A gt.eq 1$，$2 D lt.eq C lt.eq 3 v s$。再用第 48.1 节的速率界得

$ 1 lt.eq L lt.eq 2 \, #h(2em) 0 lt.eq q lt.eq p lt.eq 1 \/ 1000 \, #h(2em) L p lt.eq v s . $

映射是奇函数，固定两个极点，且#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/PolarProfile.lean#L60")[导数始终为正]。这保证每个纬度恰有一个像和一个原像。
]

#pagebreak()

// 49.4　面积和体积的伸缩因子
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 49.4　面积和体积的伸缩因子
]
将单位球面上的点写成 $\( x \, upright(bold(w)) \)$，其中 $\| upright(bold(w)) \|^2 = 1 - z$。令

#numberedeq("181")[$ B = 1 + 2 z h - z \( 1 - z \) h^2 \, #h(2em) Psi \( x \, upright(bold(w)) \) = \( y \( x \) \, sqrt(B) thin upright(bold(w)) \) . $]

因 $1 - y^2 = \( 1 - z \) B$，像仍在球面上。式（180）的界给出 $1 \/ 2 lt.eq a_1 lt.eq 2$ 和 $1 lt.eq B lt.eq 5 \/ 4$。在极点映射的切向导数为正的标量倍数，故它在整个球面上光滑可逆。

参考度规写成 $d x^2 \/ \( 1 - x^2 \) + \( 1 - x^2 \) d Omega^2$。拉回度规相对原度规的三个本征值为 $a_1^2 \/ B \, B \, B$。令

$ H = h - 2 z q - z h^2 \, #h(2em) T = H \( B + a_1 \) . $

恒等式 $B - a_1 = \( 1 - z \) H$ 将拉回度规写成 $B g - \( T \/ B \) thin d x ⊗ d x$，不再有极点分母。对两条单位切向标尺取#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/FaceBound.lean#L32")[格拉姆行列式]，得到面积和体积因子

#numberedeq("182")[$ J_2^2 = a_1^2 + T n^2 \, #h(2em) J_3 = a_1 sqrt(B) . $]

的确，前一个行列式等于 $B^2 - T \( u_1^2 + u_2^2 \)$。代入式（171）之前的标架恒等式即得结果。两个因子均取正值。

在等纬切平面上，法向投影的平方达到该高度允许的最大值，面积倍率化为两个角向长度倍率之积。若极向梯度落在切平面上，法向投影为零，面积倍率等于高度映射的导数。这两个极端可以独立复核行列式。
]

#pagebreak()

// 49.5　逐点曲率比较
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 49.5　逐点曲率比较
]
#strong[引理。] 对每个切平面，

#numberedeq("183")[$ F_(+) gt.eq 1 \, #h(2em) F_(+) gt.eq L J_2 \, #h(2em) F_(-) gt.eq L_(-) . $]

#strong[证明。] 在正支，$C z - D z^2 gt.eq 0$，$A gt.eq 1$，法向项也非负。这证明第一式。第三式可直接由式（171）得到。负支的 $P_(-) gt.eq v - s gt.eq 0$，方括号中的另一因子至少为 $P_(-)$。

对中间一式，令 $g_1 = 3 s P_(+)$。由 $H lt.eq p$，$B + a_1 lt.eq 6 a_1$ 及 $L p lt.eq v s$，得到

$ L T lt.eq L p \( B + a_1 \) lt.eq 6 a_1 v s lt.eq 2 a_1 g_1 . $

这条#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/FaceBound.lean#L58")[系数界]保证法向转动造成的面积增量能够由额外的曲率项补偿。将式（179）与式（182）代入得

#numberedeq("184")[$ F_(+)^2 - L^2 J_2^2 = L \( 2 a_1 g_1 - L T \) n^2 + g_1^2 n^4 gt.eq 0 . $]

因为两边被比较的量均非负，可以开方，得到#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/FaceBound.lean#L76")[第二式]。

当 $n = 0$ 时，式（184）取等。原极轴落在一张大二球面所在的三维线性空间内时，该面处处满足这一条件。它正是转轴后扫描的中间面。

现在还不能直接把面积下界用于像曲面。原面平分体积不意味着像曲面也平分体积。
]

#pagebreak()

// 49.6　体积因子中的平方根
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 49.6　体积因子中的平方根
]
记 $d = sqrt(b - 1)$。需要控制带符号平均 $integral phi.alt J_3 thin d nu$。式（177）已经处理了所有整次幂，困难在于 $J_3$ 的平方根。下面用一个有界递推处理。

令 $U = 4 \( sqrt(B) - 1 \)$。由式（181），$0 lt.eq U lt.eq 1$。展开 $2 \( B - 1 \)$ 并使用平方根的定义得

#numberedeq("185")[$ U = c_1 z + c_2 z^2 + c_3 z^3 + c_4 z^4 - U^2 \/ 8 \, $]

$ c_1 = 4 p - 2 p^2 \, quad c_2 = - 4 q + 2 p^2 + 4 p q \, $

$ c_3 = - 4 p q - 2 q^2 \, #h(2em) c_4 = 2 q^2 . $

取式（180）的系数界，直接得 $sum_(i = 1)^4 \| c_i \| lt.eq 1 \/ 4$。这里故意保留余量。定义

$ M_(j l) = integral phi.alt z^j U^l thin d nu \, #h(2em) M = sup_(j \, l gt.eq 0) \| M_(j l) \| lt.eq 1 . $

由式（177），$\| M_(j 0) \| lt.eq d$。将式（185）乘以 $phi.alt z^j U^l$ 并积分，得#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/MixedMeans.lean#L38")[递推式]

#numberedeq("186")[$ M_(j \, l + 1) = sum_(i = 1)^4 c_i M_(j + i \, l) - M_(j \, l + 2) \/ 8 . $]

右侧绝对值不超过 $3 M \/ 8$。故 $M lt.eq max \( d \, 3 M \/ 8 \)$，从而 $M lt.eq d$。这项#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/MixedMeans.lean#L58")[统一估计]没有交换级数与积分，也不用假定有限阶矩闭合。
]

#pagebreak()

// 49.7　体积偏差和面积补偿
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 49.7　体积偏差和面积补偿
]
记像曲面内侧体积分数为 $w'$，面积为 $4 pi b'$。由换元和式（182）得

#numberedeq("187")[$ delta = 2 w' - 1 = integral phi.alt J_3 thin d nu \, #h(2em) b' = integral J_2 thin d mu . $]

将 $J_3 = a_1 \( 1 + U \/ 4 \)$ 代入，因 $M_00 = 0$，

$ delta = 3 \( p + q \) M_10 - 5 q M_20 + 1 / 4 \( 1 - p \) M_01 $

$ #h(2em) + 3 / 4 \( p + q \) M_11 - 5 / 4 q M_21 . $

五项系数的绝对值之和小于 $1 \/ 2$。由第 49.6 节的#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/VolumeTilt.lean#L73")[混合矩界]和式（152）在像区域的应用，

#numberedeq("188")[$ \| delta \| lt.eq 1 / 2 sqrt(b - 1) \, #h(2em) b' gt.eq 1 - delta^2 gt.eq 1 - \( b - 1 \) \/ 4 . $]

这个#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/VolumeBias.lean#L52")[偏差界]在 $b = 1$ 时给出零，正是式（165）的粗界未能利用的性质。

#strong[几何输入。] 对固定夹角的均匀旋转取平均，给出式（176）所需的方向矩。面积和体积换元应用于光滑双射 $Psi$。Lean 以加权方向平均、光滑截断、管状区域和像区域的相应数据为输入，证明积分不等式和递推。连续流形上这些坐标与测度的构造仍由正文给出。
]

#pagebreak()

// 49.8　下界对所有扫描同时成立
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 49.8　下界对所有扫描同时成立
]
#statement[#strong[定理 47（分割面下界）。] 在定理 45 的条件下，每张平分体积的曲面均满足]

#numberedeq("189")[$ sqrt(b) integral F_k thin d mu gt.eq L_k . $]

#strong[证明。] 对负支，由式（183）和 $b gt.eq 1$ 直接得到。对正支记 $I = integral F_(+) thin d mu$。由式（183）和式（187）有

$ I gt.eq b \, #h(2em) I gt.eq L b' . $

若 $b gt.eq 2$，由 $L lt.eq 2$ 已足够。否则 $1 lt.eq b lt.eq 2$。令 $r = sqrt(b)$，则 $r \( r + 1 \) lt.eq 4$。代入式（188），

#numberedeq("190")[$ r b' - 1 gt.eq \( r - 1 \) #scale(x: 120%, y: 120%)[\[] 1 - r \( r + 1 \) \/ 4 #scale(x: 120%, y: 120%)[\]] gt.eq 0 . $]

于是 $sqrt(b) I gt.eq L$，完成#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpLeaf.lean#L74")[分割面证明]。这里式（172）的面积半径因子不可省略。它补偿了映射后可能出现的体积偏差。

在每条扫描上，内侧体积分数由零连续变到一。由介值定理至少有一张半体积曲面。取起点、此面和终点，式（84）至少给出此处正质量的两倍，故

#numberedeq("191")[$ E_(sigma \, k) gt.eq rho / G L_k . $]

进而可对全部扫描取下确界，得到定理 45 的#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/CrossSections.lean#L63")[下界部分]。这里没有调用任何指定扫描的计算，也没有假设下确界可达。
]

#pagebreak()

// 50　两条取到下界的扫描
#sheet(13.7pt,15.3pt,24pt)[
= 50　两条取到下界的扫描
== 50.1　转轴后的面平均
先看正支。取与原极轴垂直的单位向量 $E$。以 $E$ 为新极轴，每个纬面上的点都可写成

$ P = cos theta thin E + r Q \, #h(2em) r = sin theta \, #h(2em) Q in S^2 subset E^perp . $

令 $y$ 表示 $Q$ 在原极轴上的分量。该分量在面积平均下均匀分布于 $\[ - 1 \, 1 \]$。这是单位二球面上环带面积等于高度差乘以 $2 pi$ 的直接结果。由曲面单位法向量 $- sin theta thin E + cos theta thin Q$ 得

#numberedeq("192")[$ z = r^2 y^2 \, quad n^2 = \( 1 - r^2 \) y^2 \, quad chevron.l y^2 chevron.r = 1 \/ 3 \, quad chevron.l y^4 chevron.r = 1 \/ 5 . $]

把这些几何量代入式（171），先不取平均，

$ F_(+) = A + s \[ 3 v + 3 s - \( 2 v - s \) r^2 \] y^2 - s^2 r^2 \( 3 - r^2 \) y^4 . $

再使用两个矩，得到#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Rotated.lean#L59")[转轴后的平均]

#numberedeq("193")[$ overline(F)_(+) \( r \) = 1 + v^2 - s^2 - (2 / 3 v s + 4 / 15 s^2) r^2 + 1 / 5 s^2 r^4 . $]

在中间面 $r = 1$ 处，式（193）等于 $L_(+)$。原极轴穿过这张大二球面。它与赤道同面积，但切平面相对于剪切方向不同。
]

#pagebreak()

// 50.2　从赤道质量到整条曲线
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 50.2　从赤道质量到整条曲线
]
在负支上保留原极轴。每个纬面的切向标尺具有同一角向速率，故

#numberedeq("194")[$ overline(F)_(-) \( r \) = 1 + \( v - s r^2 \)^2 . $]

两族纬面的 $b = r^2$，所以式（172）给出 $m_k = rho r^3 overline(F)_k \( r \) \/ \( 2 G \)$。只看中间面还不能断定整条曲线的总变差。需要排除中途往返的额外代价。

式（193）与式（194）均为 $A_0 - D_0 r^2 + C_0 r^4$，其中 $A_0 gt.eq 1$，$0 lt.eq D_0 lt.eq 1 \/ 10$，$C_0 gt.eq 0$。因此

#numberedeq("195")[$ frac(d, d r) (r^3 overline(F)_k \( r \)) = r^2 \( 3 A_0 - 5 D_0 r^2 + 7 C_0 r^4 \) gt.eq 0 $]

在 $0 lt.eq r lt.eq 1$ 上成立。参数 $theta$ 从零变到 $pi$，半径先增后减。质量在两端为零，总变差恰好是中间面质量的两倍。

由#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/OptimalPair.lean#L47")[两条扫描的代价]和式（191），两组扫描分别达到式（174）。#strong[定理 45 得证。]

若扫描类只有原极轴的纬面，正支确值改为 $rho \[ 1 + \( v + s \)^2 \] \/ G$，可直接对相应的纬面质量求导。选择扫描族本身是独立的物理规定。只有在事先允许转轴时，优化才有权使用式（193）。
]

#pagebreak()

// 50.3　同一宇宙的精确差值
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 50.3　同一宇宙的精确差值
]
#statement[#strong[定理 48（原反例的优化差）。] 对第 41 节的同一个含物质与引力的解，在第 48.2 节的扫描条件下有 $G E_(*) \( 0 \) gt.eq 1 + 8 epsilon.alt^2 \/ 5$。若类中包含两种极轴的纬面扫描，则]

#numberedeq("196")[$ G E_(*) \( 0 \) = 1 + 8 / 5 epsilon.alt^2 \, #h(2em) G E_(*) \( pi \) = 1 + epsilon.alt^2 \, #h(2em) E_(*) \( 0 \) - E_(*) \( pi \) = frac(3 epsilon.alt^2, 5 G) . $]

#strong[证明。] 两次访问都有 $rho = 1$、$v = 2 epsilon.alt$、$s = epsilon.alt$，相对符号相反。式（171）退化为式（158），因而所比较的曲面质量与第 47 节相同。代入式（173）与（174）即得#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ExactVisits.lean#L68")[精确差值]。若只知道类中包含原极轴扫描，第一项仍只能使用#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ExactVisits.lean#L50")[加强的下界]和式（102）的上界。

同一对事件的固定扫描差、普遍下界和可达的优化差现在可以分清。图中的纵坐标扣除了两次共有的静止部分。

#graphic("figures/axes.svg")[图 16　原轴与转轴的归一化质量增量。两条粗线分别取到两个事件的最小总量。]

平行符号表示原极轴，垂直符号表示转轴。横轴是纬面在单位三球面上的面积半径。右图的细线按式（193）改变剪切符号得到。
]

#pagebreak()

// 50.4　完整体积历史仍有多大歧义
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 50.4　完整体积历史仍有多大歧义
]
保留定理 43 的预测输入。即使这些输入包括每个点的整段相对体积历史，式（99）仍使两个输入完全相同。预测者在两次访问上只能输出同一个数 $e$。于是，由式（196），

#numberedeq("197")[$ min_(e in bb(R)) max { \| E_(*) \( 0 \) - e \| \, \| E_(*) \( pi \) - e \| } = frac(3 epsilon.alt^2, 10 G) . $]

三角不等式给出下界。取两个真值的中点就能达到，见#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ExactVisits.lean#L74")[两点最优误差]。这里允许针对已知的这对候选事件设计预测器，未承诺其对其他宇宙也有效。

取 $epsilon.alt = 1 \/ 200$、$G = 1$。四个量为

#figure(
  align(center)[#table(
    columns: (1fr,2.55fr),
    align: (auto,auto,),
    table.header([比较项目], [值],),

    [原极轴固定扫描之差，式（102）], [$1 \/ 5000$],
    [第 47 节已知的差值下界，式（155）], [$1 \/ 160000$],
    [允许两种极轴时的精确差，式（196）], [$3 \/ 200000$],
    [这两个事件的最优最大误差，式（197）], [$3 \/ 400000$],
  )]
  , kind: table
  )

#strong[比较的范围。] 下界对允许任意其他光滑分割面的扫描类仍成立。两种极轴都在类中时，加入更多合法扫描不会进一步降低式（196）。若整体规则允许割开曲面、改变覆盖范围或以有符号端点差相消，这已改变了问题。
]

#pagebreak()

// 51　两根标尺如何读出优化总量
#sheet(13.7pt,15.3pt,24pt)[
= 51　两根标尺如何读出优化总量
== 51.1　使一根标尺免受剪切影响
让标尺的单位方向在径向上的投影平方为 $r$，即 $0 lt.eq r lt.eq 1$。这里 $r$ 只标记方向。沿用第 48 节的记号，把相对变化率乘以曲率半径。由式（170），

#numberedeq("198")[$ x_r = rho \[ r alpha + \( 1 - r \) beta \] = V + lambda Sigma \, #h(2em) lambda = \( 1 - 3 r \) sin^2 chi . $]

由#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/RodSignal.lean#L28")[方向范围]得到 $- 2 lt.eq lambda lt.eq 1$。反过来，对任意这样的值，在赤道取 $r = \( 1 - lambda \) \/ 3$ 即可实现。因此“固定方向”也包括任意预先指定的斜向。

选赤道上的同一地点。第一根标尺取 $r = 1 \/ 3$，第二根取 $r = 0$，则

#numberedeq("199")[$ x_(1 \/ 3) = V \, #h(2em) x_0 = V + Sigma . $]

第一根的#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoRods.lean#L33")[响应]恰好等于三条主方向的平均。它不需要在宇宙的其他地方同时读取体积。第二根沿角向放置。由 $2 s lt.eq v$，这两个速率的绝对值为

#numberedeq("200")[$ v = \| V \| \, #h(2em) p = \| V + Sigma \| = v + k s . $]

本节以后 $p$ 表示第二根标尺的速率大小，式（180）的系数已不再使用。两个绝对值保留了相对符号。二者同时反号的歧义不影响式（171）。

半径的选取与第 34 节相容。赤道是面积半径等于曲率半径的对称球。选择其他地点来比较单标尺时，也用这个公共半径把速率无量纲化。
]

#pagebreak()

// 51.2　从早期参照到两次后期测量
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 51.2　从早期参照到两次后期测量
]
#statement[#strong[定理 49（双标尺反演）。] 采用定理 38 的历史态条件和两种可区分的制备。在第 48 节的圆切片上，允许两种极轴的扫描。只须知道早期的称序和 $i$、当前半径 $rho$ 和式（199）两个设置的后期对称增益 $S_1 \, S_2$。在已标定的 $G$ 下，令]

#numberedeq("201")[$ v = sqrt(i \/ S_1 - 1) \, #h(2em) p = sqrt(i \/ S_2 - 1) . $]

若 $p gt.eq v$，取

#numberedeq("202")[$ D \( v \, p \) = 1 + v^2 - 2 / 3 v \( p - v \) - 16 / 15 \( p - v \)^2 . $]

若 $p lt.eq v$，取 $D \( v \, p \) = 1 + p^2$。在等号处两式一致。则

#numberedeq("203")[$ E_(*) = rho / G D \( v \, p \) > 0 . $]

#strong[证明。] 定理 38 推出所有设置共享同一正参照。由式（56），式（201）恢复式（200）的两个量。若 $s > 0$，比较大小即可确定相对符号。将 $s = \| p - v \|$ 代入式（174）得到两个分支。#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoRods.lean#L50")[完整推导]同时包括膨胀、收缩和零速率。

没有给读数仪器传递后期总能量、剪切符号或最优扫描方向。能从一个地点推断整体，是因为式（169）和圆访问已经限定空间中的速率场。离开这一族，局部数据不再具有这种代表性。
]

#pagebreak()

// 51.3　总量随第二个读数怎样变化
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 51.3　总量随第二个读数怎样变化
]
固定半径和正的 $v$，令 $z = p \/ v$。由式（202），

#numberedeq("204")[$ frac(D - 1, v^2) = cases(delim: "{", z^2 \, & 1 \/ 2 lt.eq z lt.eq 1 \,, \( 9 + 22 z - 16 z^2 \) \/ 15 \, & 1 lt.eq z lt.eq 3 \/ 2 .) $]

从左靠近 $1$ 时，斜率趋于 $2$。从右靠近时，斜率趋于 $- 2 \/ 3$。总量在没有剪切时达到峰值。改变剪切方向会同时改变取到最小值的扫描方向。

#graphic("figures/transfer.svg")[图 17　固定体积速率下的响应。两个端点对应定理 48 的两次访问。]

例如第 50.4 节中，第一次设置的读数两次都是 $S_1 \/ i = 10000 \/ 10001$。第二次设置先后给出 $S_2 \/ i = 40000 \/ 40009$ 和 $40000 \/ 40001$。代入式（201）得到 $z = 3 \/ 2$ 和 $z = 1 \/ 2$。图上两点相距的高度是 $3 \/ 20$。乘以 $v^2 = 1 \/ 10000$ 就得到表中的精确差。
]

#pagebreak()

// 52　反演有多稳定
#sheet(13.7pt,15.3pt,24pt)[
= 52　反演有多稳定
#statement[#strong[定理 50（平方速率的最优误差系数）。] 取两对读数 $\( v \, p \)$ 和 $\( u \, q \)$，均在 $0 lt.eq v lt.eq 1 \/ 100$、$v \/ 2 lt.eq p lt.eq 3 v \/ 2$ 所定义的区域内。记 $e = max { \| v^2 - u^2 \| \, \| p^2 - q^2 \| }$。则]

#numberedeq("205")[$ \| D \( v \, p \) - D \( u \, q \) \| lt.eq 41 / 18 e . $]

对整个区域成立的系数中，$41 \/ 18$ 最小。读数可以越过图 17 的折点。这里比较的量是 $G E_(*) \/ rho$，故标定和半径相同时只需乘以 $rho \/ G$ 即可换回能量误差。

#strong[证明。] 先设 $p gt.eq v$、$q gt.eq u$。若 $v + u = 0$，两点均为原点。否则令 $y = \( p + q \) \/ \( v + u \)$，有 $1 lt.eq y lt.eq 3 \/ 2$。展开式（202）得#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Secant.lean#L20")[割线恒等式]

#numberedeq("206")[$ D \( v \, p \) - D \( u \, q \) = frac(9 + 11 y, 15) \( v^2 - u^2 \) + frac(11 \/ y - 16, 15) \( p^2 - q^2 \) . $]

其中乘积差利用 $2 \( v p - u q \) = \( p + q \) \( v - u \) + \( v + u \) \( p - q \)$ 得到。两个系数的绝对值分别至多为 $17 \/ 10$ 和 $26 \/ 45$。相加得式（205）。

若 $p lt.eq v$、$q lt.eq u$，则差值的绝对值恰为 $\| p^2 - q^2 \|$，常数 $1$ 已足够。
]

#pagebreak()

// 52.1　跨越折点与系数的最优性
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 52.1　跨越折点与系数的最优性
]
若 $p gt.eq v$、$q lt.eq u$，在#strong[平方坐标]中连接两个点。两坐标之差沿线段是仿射函数，在两端异号或为零。因此存在 $0 lt.eq t lt.eq 1$ 和 $m gt.eq 0$ 使

#numberedeq("207")[$ m^2 = \( 1 - t \) v^2 + t u^2 = \( 1 - t \) p^2 + t q^2 . $]

由第一式知 $m lt.eq 1 \/ 100$。到#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/AxisSwitch.lean#L21")[交点] $\( m \, m \)$ 的两段平方坐标误差恰好是 $t e$ 和 $\( 1 - t \) e$。在各段使用已经证得的估计，再用三角不等式。交换两点处理另一种顺序，便得到#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/AxisSwitch.lean#L64")[全域上界]。若直接在速率坐标中分段，两个最大误差未必相加为原误差。

例如由式（207）直接相减得 $m^2 - v^2 = t \( u^2 - v^2 \)$，另一坐标也具有相同系数。两个差的绝对值取较大者时，非负公共因子可以同时提出。

为证明不能缩小系数，取 $b = 1 \/ 300$ 和 $0 < d lt.eq b \/ 5$。从边界点 $\( v \, p \) = \( 2 b \, 3 b \)$ 向内移至 $\( u \, q \) = \( 2 b + 3 d \, 3 b - 2 d \)$。两点均在第一种情形内。直接代入，

#numberedeq("208")[$ e = 12 b d + 9 d^2 \, #h(2em) D \( u \, q \) - D \( v \, p \) = 41 / 18 e - 169 / 6 d^2 . $]

当 $d$ 从正侧趋向零时，$d^2 \/ e$ 趋向零。这证明了#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpConstant.lean#L35")[最优性]。此处的最优范围是指定区域内的全部输入对。某条特定历史可能只实现其中一条曲线。
]

#pagebreak()

// 52.2　直接比较仪器读数
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 52.2　直接比较仪器读数
]
式（201）含有平方根。读数接近 $i$ 时，微小变化可能使反演出的速率发生相对较大的变化。不过，总量可以直接用归一化增益控制。

写 $g \( x \) = 1 \/ \( 1 + x^2 \)$，这正是对称增益除以早期称序和。定义 $delta = max { \| g \( v \) - g \( u \) \| \, \| g \( p \) - g \( q \) \| }$。在定理 50 的区域内，

#numberedeq("209")[$ \| D \( v \, p \) - D \( u \, q \) \| lt.eq 41 / 18 1001 / 1000 thin delta . $]

#strong[推导。] 每个平方速率都不超过 $9 \/ 40000$。对任意两个这样的速率 $x \, y$，

$ \| x^2 - y^2 \| = \( 1 + x^2 \) \( 1 + y^2 \) \| g \( x \) - g \( y \) \| . $

因 $\( 1 + 9 \/ 40000 \)^2 < 1001 \/ 1000$，结合式（205）得到#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpConstant.lean#L77")[增益误差界]。这个略放宽的系数便于计算，未宣称最优。

#strong[如何使用。] 假设两套物理解均与观测相符，每个归一化增益同观测值之差至多为 $eta$。则两套解之间 $delta lt.eq 2 eta$。式（209）给出它们可能的总量间距上界。即使仪器给出的中心值在允许区域外，这个比较仍有效，前提是存在满足误差带的物理解。

此估计没有包含半径、引力单位、参照制备的系统误差，也没有保证错误的空间形变模型能通过检验。
]

#pagebreak()

// 53　一根固定标尺能否替代两根
#sheet(13.7pt,15.3pt,24pt)[
= 53　一根固定标尺能否替代两根
第 50 节排除了纯体积记录，但一根斜向标尺对剪切也有响应。能否先选一个最合适的方向，然后用它的信号唯一决定总量？以下固定观测协议，给出有精确误差的回答。

在式（198）中事先选定 $chi \, r$，从而固定 $lambda in \[ - 2 \, 1 \]$。给预测者完整的有符号速率 $x_r$，允许知道两个内禀剖面函数和任意沿整条历史不变的标签 $C$。预测可以是任意函数

#numberedeq("210")[$ hat(E) \( t \) = F #scale(x: 120%, y: 120%)[\(] C \, X \( t \, dot.op \) \, R \( t \, dot.op \) \, x_r \( t \) #scale(x: 120%, y: 120%)[\)] . $]

这里的标签甚至可以包含全部守恒量、实验设计和候选历史。访问时刻、其他方向的读数和随访问改变的过去记录不在输入中。给定 $x_r$ 与归一化规则就能算出该方向的两项增益。因而允许有符号速率强化了观察者的能力。

对四次访问考察最大绝对误差

#numberedeq("211")[$ cal(R)_lambda \( F \) = max_(j = 0 \, 1 \, 2 \, 3) lr(|E_(*) \( j pi \) - hat(E) \( j pi \)|) . $]

#strong[量词次序。] 对每个预选的方向，下面构造一条允许的完整历史。该历史只依赖方向和振幅。随后预测者可针对这条历史设计函数。比较的是同一条历史中的四个事件。换方向时，构造也可随之改变。

极端情形有助于理解问题。标尺平行于径向时，它在赤道对剪切最敏感。偏离赤道会减弱这种响应。即使把位置和方向一同交给设计者，仍只有一个带符号的线性组合。
]

#pagebreak()

// 53.1　构造四次访问
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 53.1　构造四次访问
]
沿用式（169），取 $0 < epsilon.alt lt.eq 1 \/ 1000$。为使两次含剪切的读数分别在没有剪切时重现，令

#numberedeq("212")[$ J \( t \) & = 1 / 2 \[ cos t - cos \( t \/ 2 \) + sin \( t \/ 2 \) \] \,\ M \( t \) & = 1 / 2 \[ 1 + cos \( t \/ 2 \) + sin \( t \/ 2 \) \] . $]

尺度和形变取为

#numberedeq("213")[$ a \( t \) & = 1 + epsilon.alt sin \( 2 t \) \[ 1 + lambda J \( t \) \/ 2 \] \,\ f \( t \) & = epsilon.alt sin t thin M \( t \) . $]

两函数具有共同的周期 $4 pi$。四次访问上 $sin t = sin \( 2 t \) = 0$，故 $a = 1$、$f = 0$，均回到相同内禀几何。取导数后只剩 $V = epsilon.alt \( 2 + lambda J \)$ 和 $Sigma = epsilon.alt cos t thin M$。

#figure(
  align(center)[#table(
    columns: 5,
    align: (auto,auto,auto,auto,auto,),
    table.header([$t$], [$J$], [$M$], [$V \/ epsilon.alt$], [$Sigma \/ epsilon.alt$],),

    [$0$], [$0$], [$1$], [$2$], [$1$],
    [$pi$], [$0$], [$1$], [$2$], [$- 1$],
    [$2 pi$], [$1$], [$0$], [$2 + lambda$], [$0$],
    [$3 pi$], [$- 1$], [$0$], [$2 - lambda$], [$0$],
  )]
  , kind: table
  )

所有行都满足 $2 \| Sigma \| lt.eq V lt.eq 1 \/ 100$。当 $lambda = - 2$ 时第三行的两个速率均为零。#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Visits.lean#L34")[四次求值]包括这一端点。共同周期只是特定解的性质，推导未使用连续时间平移对称性。
]

#pagebreak()

// 53.2　四次访问之间也满足场方程
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 53.2　四次访问之间也满足场方程
]
仅匹配四次访问不能排除人为拼接。现在对式（213）在所有实数时刻进行检验。令 $B = 1 + lambda J \/ 2$。由正弦和余弦的绝对值至多为一，求两次导数得到逐项界

#numberedeq("214")[$ \( \| B \| \, \| dot(B) \| \, \| dot.double(B) \| \) & lt.eq \( 5 \/ 2 \, 1 \, 3 \/ 4 \) \,\ \( \| M \| \, \| dot(M) \| \, \| dot.double(M) \| \) & lt.eq \( 3 \/ 2 \, 1 \/ 2 \, 1 \/ 4 \) . $]

例如 $\| dot.double(a) \| lt.eq epsilon.alt \( 4 dot.op 5 \/ 2 + 4 + 3 \/ 4 \)$，$\| dot.double(f) \| lt.eq epsilon.alt \( 3 \/ 2 + 1 + 1 \/ 4 \)$。用振幅限制得到#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/UniformBands.lean#L38")[统一界]

#numberedeq("215")[$ \( \| a - 1 \| \, \| dot(a) \| \, \| dot.double(a) \| \) & lt.eq \( 1 \/ 200 \, 1 \/ 100 \, 1 \/ 50 \) \,\ max { \| f \| \, \| dot(f) \| \, \| dot.double(f) \| } & lt.eq 1 \/ 200 . $]

第 41.2 至 41.5 节的分量运算、极点消因子和应力估计只需要相应的导数关系与这些界。对每个固定的方向和振幅，按式（107）和（108）一次确定物质靶函数，再独立变分。恒等场和式（213）的度规满足爱因斯坦方程、物质欧拉方程和严格主能量条件。

#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L71")[分量检验]覆盖整段历史。四次访问使用同一物质模型。不同方向的反例可使用不同的耦合函数。此构造没有证明某一指定的标准物质模型也有这些解。

共同周期也不使所选总量恒定。它只保证隔一个完整周期的对应事件读数相同。下一节比较的是一个周期内部的四个时刻。
]

#pagebreak()

// 53.3　相同读数对应不同总量
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 53.3　相同读数对应不同总量
]
记 $y = x_r \/ epsilon.alt$，并从优化总量中扣除静止部分，

#numberedeq("216")[$ h = frac(G E_(*) - 1, epsilon.alt^2) . $]

把第 53.1 节的四行代入式（198）和定理 45。两组极轴扫描均可用时，#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/VisitTable.lean#L40")[优化结果]如下。

#figure(
  align(center)[#table(
    columns: (1fr,1.45fr,1.45fr),
    align: (auto,auto,auto,),
    table.header([$t$], [$y$], [$h$],),

    [$0$], [$2 + lambda$], [$8 \/ 5$],
    [$pi$], [$2 - lambda$], [$1$],
    [$2 pi$], [$2 + lambda$], [$\( 2 + lambda \)^2$],
    [$3 pi$], [$2 - lambda$], [$\( 2 - lambda \)^2$],
  )]
  , kind: table
  )

第 1 行与第 3 行、第 2 行与第 4 行分别给出#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/VisitTable.lean#L60")[相同信号]。四行都有 $X = 1$ 和 $R = sin chi$。即使读出完整空间形状和一个方向的速率，至少有一对访问无法区分而总量不同。

#graphic("figures/visits.svg")[图 18　取最优方向时的四次访问。每个竖段的中点给出该读数的最优预测。]
]

#pagebreak()

// 53.4　对任意方向的误差下界
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 53.4　对任意方向的误差下界
]
#statement[#strong[定理 51（单标尺的最优保证）。] 在第 53 节的协议下，固定 $G > 0$、$0 < epsilon.alt lt.eq 1 \/ 1000$ 和满足定理 45 两种取等条件的扫描类。对每个 $lambda in \[ - 2 \, 1 \]$，式（213）给出一条历史。对任意标签和预测函数，均有]

#numberedeq("217")[$ cal(R)_lambda \( F \) gt.eq 4329 / 3200 epsilon.alt^2 / G . $]

系数在这族四次访问试验中最优。

#strong[证明。] 由于输入成对相同，预测也必须成对相同。对每对访问，最大误差至少为真值间距的一半。由上表，两个按时间先后用后值减前值得到的归一化差为

#numberedeq("218")[$ d_1 = \( 2 + lambda \)^2 - 8 / 5 \, #h(2em) d_2 = \( 2 - lambda \)^2 - 1 . $]

若 $lambda gt.eq 3 \/ 40$，第一项至少为 $\( 83 \/ 40 \)^2 - 8 \/ 5 = 4329 \/ 1600$。若 $lambda lt.eq 3 \/ 40$，第二项至少为 $\( 77 \/ 40 \)^2 - 1 = 4329 \/ 1600$。其中一项可能为负，论证只使用达到下界的那一项。将其乘以 $epsilon.alt^2 \/ \( 2 G \)$ 即得式（217）。

#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L80")[联合证明]把同一解的场方程、能量条件、相同输入和严格正的误差下界连在一起。因此给标尺另附一个守恒信息总和仍无法补足遗漏的方向。
]

#pagebreak()

// 53.5　达到下界的方向
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 53.5　达到下界的方向
]
取 $lambda = 3 \/ 40$。这可以在赤道选择 $r = 37 \/ 120$ 实现。两个信号 $83 epsilon.alt \/ 40$ 和 $77 epsilon.alt \/ 40$ 不同。定义一个只使用原始速率的函数，在每个信号处返回对应两个真值的算术平均，在其余输入处任取值。由式（218），此时两个间距相同，故四个误差都等于式（217）的右端。结合#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L55")[取等构造]，

#numberedeq("219")[$ min_(- 2 lt.eq lambda lt.eq 1) med min_F cal(R)_lambda \( F \) = 4329 / 3200 epsilon.alt^2 / G . $]

若方向偏离这个值，证明中至少一个不等式严格。这里最优的是方向系数，同一系数可由不同的位置与方向实现。特别地，选择 $lambda = 0$ 时四个信号重合，不能对两个对子分别输出不同的中点。式（217）仍然成立。

#strong[与双标尺比较。] 两个预先固定的方向已经在这一模型的所有允许圆访问上实现零误差。每个单一固定方向则至少在一条历史上失败。因此对于这种瞬时、定点、按方向分别测量的协议，两个设置既足够也必要。

这项计数不限制任意编码。若仪器内部先测若干方向，再把结果合成为一个实数，它已使用额外输入。扫描一整片空间、跟踪同一标尺的历史、或依据别的读数临时转动标尺，也超出了定理 51。
]

#pagebreak()

// 54　可以怎样检验这条关系
#sheet(13.7pt,15.3pt,24pt)[
= 54　可以怎样检验这条关系
式（203）提供了独立的交叉检验。先指定允许的扫描、参考标尺和制备，依据几何与局部曲率读数确定式（80）的质量。在限定的圆访问上，分别用两种极轴取得剖面总变差，取较小者。另用早期的称序和与后期两项增益预测总量。两条计算路径没有共用待预测的总量。

#strong[三个可分开的检验。] 第一，检查是否有两个历史态在一个切片上的所有检验都相同，却在其他切片上有可观测的差别。若有，定理 35所用的可辨识条件失败。第二，用其他位置的标尺检验式（170）的方向和位置依赖。若不符，两个读数不足以重建整个速率场。第三，在已核实前提的范围内用式（209）传播读数误差，再与直接曲率测量比较。实际检验还须独立评估标定和几何误差。

#strong[机器审查的范围。] Lean 检查了状态判据、速率读数、显式分量方程、矩估计、扫描下界、取等曲线与误差证明。把抽象曲面数据解释为光滑嵌入，应用球面等周不等式和面积公式，以及把制备、时钟、引力标定落实到实验，仍依赖正文列出的几何和物理依据。

#strong[范围外。] 离开圆访问、改变空间形状族或改变总量的定义后，式（203）需要重新论证。第 53 节排除了一个特定的单读数方案，未排除以完整方向场为输入的理论。量子几何若没有共同的切片和可比较标尺，还需另行定义这些输入。
]

#pagebreak()

// 55　结论与可证伪范围
#sheet(13.7pt,15.3pt,22pt)[
= 55　结论与可证伪范围
#strong[能否用同一种物理量测称和序？] 式（55）用均方预测增益测两项。外部测得的伸缩率决定反射轴。对称项是限制模板后的增益，有序项是残差实验的增益。式（57）和（59）可用不同倍率复核。它们测的是所选制备和读数的结构。

#strong[孤立是否足够？] 在带单位的 $C^(*)$ 代数的全体态上，定理 35 把全制备相对历史的守恒化为可辨识性。命题 37 给出可单独检验的传播条件。若有一对历史态在切片上完全重合，式（136）给出可测损失。没有外界这一事实本身不能排除这样的态对。

#strong[静态能量为什么不变？] 定理 38 将四步相连。称序守恒传递正参照。各向长度不变固定几何设置。独立引力标定给出质量，指定的拼接规则给出总量。若已知完整几何，也可直接用曲率证明静态结论。命题 21 说明只传递部分读数时参照的作用。

#strong[运动时需要哪些量？] 同比例伸缩时式（145）分离尺度和速率，式（147）可预报第三条质量剖面。圆宇宙给出式（153）。一般几何还需要曲率、剪切和路径资料，见定理 27、28。定理 41 约束非紧空间中的发散。定理 45--51 进一步算出一族圆访问的精确总量。体积历史仍遗漏剪切。两个方向可以恢复总量，一根固定标尺在四次访问试验中有不可消除的误差。

以上证明没有预设时间平移对称性或能量守恒。尚无依据把这些条件推广到一切量子引力理论，或把所选总量认作每个孤立系统唯一、有限、严格为正的绝对能量。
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

    [2--3], [投影与量子信号], [#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/HaarSignal.lean#L69")[Density.HS.haar\_signal]],
    [4--6], [三态判据], [#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L107")[Kraus.theorem2]],
    [7--9], [钻石范数界], [#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L114")[Kraus.theorem3]],
    [11--12], [度规到爱因斯坦张量], [#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/MetricCurvature.lean#L103")[MetricChart.einstein\_eq]],
    [13.1], [标准体定标], [#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Experiment.lean#L151")[Apparatus.measured]],
    [13.2], [仪器极限的实数判据], [#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L74")[EinsteinInput.station\_value]],
    [14--15.1], [四条读数一致], [#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Operational.lean#L55")[Data.theorem4]],
    [15.3], [空间固定推出称序守恒], [#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L35")[EinsteinInput.static\_law]],
    [15.3], [含引力总能量守恒], [#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L58")[EinsteinInput.gravitational\_energy]],
    [15.4], [只用完整陀螺轨道], [#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinLimit.lean#L90")[EinsteinInput.gyroscope\_energy]],
    [15.4], [中心钟与坐标时间], [#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/TimedOrbit.lean#L93")[EinsteinInput.timed\_limit]],
    [15.5], [稀疏尺度守恒], [#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L98")[EinsteinInput.sampled\_energy]],
    [15.5], [最优误差常数], [#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L185")[EinsteinInput.sampled\_sharp]],
    [17, A.1], [有限与发散的轨道读数], [#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinExamples.lean#L25")[Radial.spin\_examples]],
    [18--19], [闭合无边界反例], [#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/KillingEquation.lean#L110")[World.full\_counterexample]],
    [20], [有限性、正性与唯一性], [#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/EnergyObstructions.lean#L85")[Radial.energy\_obstructions]],
    [20.3], [有限区域程序], [#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteObserver.lean#L87")[Stream.finite\_observer]],
  )]
  , kind: table
  )

== B.1　引力证明的依赖顺序
先读静态推论，再读度规总定理。前者只把空间几何固定传递给信号。后者以信号守恒为输入，经逐时刻的尺度极限证明能量相等。其 #link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L422")[20 条受检路径]包括从度规求导、场方程、仪器、无界积分下界到有限结合修正的依赖。

整圈陀螺定理另查 #link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L368")[18 条路径]，允许的记录从自旋分量的微分方程开始。采样定理查 #link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L339")[13 条路径]，直接依赖逐时刻的极限。它没有调用逐尺度严格守恒的度规总定理。复验命令见附录 C。

另设依赖排除检查。若 `conserved` 直接或间接引用 `energy`、`reports` 或 `tailBound`，审计即失败。这有助于发现把结论写进前提的改动。定义的物理解释仍须单独审查。
]

#pagebreak()

// B.2　守恒前提与极限唯一性的 Lean 证明
#sheet(12.45pt,9.2pt,10.4pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.2　守恒前提与极限唯一性的 Lean 证明
]
下列代码与下一页均摘自 \[21\]，保留原模块中的变量和记号。第一段定义守恒条件，并把度规中的两通道之和转写为径向测量数据。这里 `S` 是度规数据族。`conserved` 只比较信号，没有引用总能量或尾部界。

#leanfrag(tight:true)[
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

#leanfrag(tight:true)[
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

#leanfrag(tight:true)[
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

// B.4　预测实验到静态能量的完整入口
#sheet(13.25pt,11.9pt,19.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.4　预测实验到静态能量的完整入口
]
文件 PredictionEnergy.lean 的第 76 至 98 行先区分“可双向模拟”和“总增益相同”，再从前者推出后者，最后得到第 15 节的积分守恒条件。

#leanfrag[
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
]

第 124 至 127 行只在第 12 节规定的数据类上增加空间固定这一项条件。

#leanfrag[
```lean
theorem fixed_prediction (h : ∀ t x, 0 < x → (S t).g.r x^2 = (S t₀).g.r x^2) :
    sameTotals S t₀ ∧ conclusion S t₀ := by
  have hp := predict S t₀ (fixed_trials S t₀ h)
  exact ⟨hp,information_energy S t₀ hp⟩
```
]

#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionEnergy.lean#L110")[信息到能量]使用第 B.3 节的结论并更换估计量。它同时给出有限性和正值判据。该入口的 #link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L188")[22 条已核对路径] 包含式（34）的两次优化、解码、逐点积分以及含结合修正的引力结论。
]

#pagebreak()

// B.5　粒子尺度关系与同一历史反例
#sheet(13.25pt,11.9pt,19.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.5　粒子尺度关系与同一历史反例
]
文件 GasFromTracks.lean 的第 43 至 59 行给出定理 12 的前提和证明。自由粒子的质量壳与测地线方程装在 FreeAt 中。normal 是以实际粒子能量作源的法向场约束。

#leanfrag[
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
]

前两次调用 #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GasFromTracks.lean#L30")[source\_from\_tracks] 在两个时刻分别用式（47）替换粒子能量。最后一行用权重保持的双射证明两次实验可互相模拟。入口共有 #link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L270")[21 条已核对路径]。

== B.6　守恒标签的检验范围
#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ObservedCycle.lean#L50")[反例入口]的 #link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L301")[25 条已核对路径] 涵盖标量场方程、主能量条件、空间距离、实测球质量、总变差和一般重建障碍。标签的类型不受限，前提只有同一历史上的取值恒定。两次质量的差异由几何和场方程决定。

核验区分两种任务。Lean 检查给定定义和前提下的命题。物理上为何能在一次实验中取得这些输入，仍需按第 24、26、29 节逐项说明。
]

#pagebreak()

// B.7　全制备判据的两个方向
#sheet(13.65pt,12.1pt,23.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.7　全制备判据的两个方向
]
#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Scope.lean#L72")[Scope.lean] 用 `law` 表示所有制备的切片实验与历史实验给出同一总量。`complete` 是式（66）的稠密性。下面两条等价式分别对应定理 17 的甲与乙、甲与丙。

#leanfrag[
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
]

第一条的#link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L804")[15 条已核对路径]包括中心化、微弱态的正性、损失界和汇总态。要核对反向推理，先看 #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Sensitivity.lean#L59")[criterion]，再看 #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Scope.lean#L48")[vanishing]。证明没有把总量相等写入 `complete` 的定义。

== B.8　质量标定的输入
#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Directions.lean#L136")[Directions.lean] 在第 38 节的独立试验 `h` 下推出式（78）。`A` 与 `B` 分别是两个法向的无量纲方向变化率。

#leanfrag[
```lean
theorem resolve (k : ℝ) (A B : Form) :
    F k (A+B) (A-B) = R/(2*G)*(k + det A - det B) := by
  have he := h.difference k (A+B) (A-B)
  rw [h.polar,h.intercept,h.intercept,h.intercept] at he
  linarith
```
]

关键是把两项#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Directions.lean#L94")[混合增量]与#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Directions.lean#L122")[零速截距]分别确定。此步没有切片态或两个时刻之间的等式。
]

#pagebreak()

// B.9　从切片完备性到整体守恒
#sheet(13.65pt,12.1pt,23.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.9　从切片完备性到整体守恒
]
#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Bridge.lean#L53")[Bridge.lean] 中 `full` 是式（61），`hp` 要求正参照，`cal` 要求独立标定。`C` 标记曲面邻域，空位表示正则零端。`total` 和 `low` 分别实现式（84）与（85）。

#leanfrag[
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
]

`whole` 的#link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L892")[28 条已核对路径]从不同时刻的总增益经过局部读数到达静态结论。`moving` 的#link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L922")[11 条已核对路径]在去掉静态条件后保留变化界。原始类型中的邻域相容性和固定条件均可单独检查。
]

#pagebreak()

// B.10　预报和反例的输入不同
#sheet(13.65pt,12.1pt,23.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.10　预报和反例的输入不同
]
#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Prediction.lean#L29")[轨迹预报]的#link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L964")[20 条已核对路径]使用无碰撞假设。下面是#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Solution.lean#L52")[剪切解]的#link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L993")[24 条已核对路径]所对应的入口。其标签类型 `Z` 任意，`hc` 仅要求沿同一历史恒定。

#leanfrag[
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
]

`sky` 验证底空间的性质。场方程的分量等式在正则坐标图内成立。极点因子和#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Euler.lean#L60")[物质方程]另验。光滑拼接的几何论证见第 41 节。
]

#pagebreak()

// B.11　量子几何读数的静态结论
#sheet(13.65pt,12.1pt,23.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.11　量子几何读数的静态结论
]
#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumHistory.lean#L75")[QuantumHistory.lean] 连接两个实验。`L` 使标签实验传递参照。`pos` 要求独立几何副本的滤波权重为正。`fix` 是第 43.8 节的算符条件。核对这三项时应分别检查制备、滤波和方向速率。

#leanfrag(tight:true)[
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
]

在#link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1082")[14 条已核对路径]中，#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumShape.lean#L102")[reconstruction] 把算符次序固定后的期望值转成六个读数的函数。#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumHistory.lean#L56")[same\_data] 用固定条件比较两个时刻。最后两行把逐面等式传递到扫描总量。

== B.12　验证的边界
#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumHistory.lean#L93")[变化公式]不使用 `fix`。以上证明未构造任意引力系统的量子态，也未证明从经典度规静态可推出量子算符静态。对所有物理系统作这两步推广，需要独立的理论。
]

#pagebreak()

// B.13　从历史可辨识性到任意制备的称序守恒
#sheet(13.65pt,12.1pt,23.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.13　从历史可辨识性到任意制备的称序守恒
]
#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Identify.lean#L30")[Identify.lean] 的 `determines` 要求同一切片上不可区分的两态在全历史上也不可区分。`bounded` 给出式（129）的序界。下面先以反证法建立统一逼近，再取一个态得到逐态逼近。

#leanfrag[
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
]

#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Minimax.lean#L62")[极小极大定理]的#link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1107")[12 条已核对路径]给出见证态对。#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/CStarScope.lean#L31")[全体态等价定理]的#link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1129")[10 条已核对路径]还核对了序界和反向推理。仅有少数物理态时，不能直接调用这里的全体态结论。
]

#pagebreak()

// B.14　正参照与静态能量如何一起得到
#sheet(13.65pt,12.1pt,23.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.14　正参照与静态能量如何一起得到
]
#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L46")[Physical.lean] 的 `unique` 表示切片能区分历史态。`sep` 表示所选的两次标签制备可以区分。`anchor` 从这两项推出正参照。`cal` 只包含局部标定试验。

#leanfrag[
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
]

这#link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1155")[23 条已核对路径]依次核对状态判据、反演分母、所有时刻的同一参照、逐路径守恒和总量守恒。几何相容性 `loc` 与各向长度固定 `fixed` 仍是前提。此处没有把能量相等作为输入。

在同一文件中，去掉 `fixed` 得到#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L56")[运动关系]。另有#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L75")[量子分支]，需要说明几何副本的滤波与算符如何随时刻比较。
]

#pagebreak()

// B.15　从较早的参照到尺度与速度平方的关系
#sheet(13.65pt,12.1pt,23.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.15　从较早的参照到尺度与速度平方的关系
]
#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoScales.lean#L33")[TwoScales.lean] 用 `r` 时刻的参照和 `t` 时刻的对称读数。`a` 是比例，`v` 是相对于固有时间的变化率。结论 `law` 同时给出单条路径及路径类的式（145）。

#leanfrag[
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
]

经典分支有#link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1217")[14 条已核对路径]，#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoScales.lean#L47")[量子分支]有#link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1233")[15 条已核对路径]。圆空间中从指定路径到极小值的#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/CapArea.lean#L79")[选择结论]另有#link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1259")[7 条已核对路径]。第 46 节列出了它需要的面积估计输入。
]

#pagebreak()

// B.16　扫描优化后的反例
#sheet(13.35pt,12.6pt,19.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.16　扫描优化后的反例
]
#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ArcTest.lean#L80")[面积界]的#link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1274")[10 条已核对路径]核对独立端点、弧线导数、积分次序和管状邻域极限。由此得到 #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/HalfLeaf.lean#L95")[HalfLeaf.lean] 的#link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1293")[10 条已核对路径]。下式的 `f` 给出几何资料，`e` 为振幅界。

#leanfrag[
```lean
theorem integrated (half : s.volume = 1/2) :
    1 + 5/4*ε^2 ≤ s.moment ε 1 ∧ 1 + ε^2 ≤ s.moment ε (-1) := by
  obtain ⟨t,u⟩ := images e f half
  obtain ⟨x,y⟩ := comparison_average f e
  constructor
  · nlinarith [(small_d e).2.2,mul_le_mul_of_nonneg_left t (sq_nonneg ε)]
  · nlinarith [mul_le_mul_of_nonneg_left t (sq_nonneg ε)]
```
]

#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/AllSweeps.lean#L92")[扫描总量界]的#link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1305")[12 条已核对路径]还使用标准球面扫描。#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Separated.lean#L72")[同一宇宙反例]的#link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1319")[20 条已核对路径]连到引力解、体积历史和预测误差。

== B.17　从可辨识性到观测到的差值
#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Minimized.lean#L65")[Minimized.lean] 的#link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1341")[19 条已核对路径]由正参照和三个方向增益读回上述差值。

#leanfrag[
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
]

定理 43 的下界不使用称序守恒。定理 44 则用守恒参照从不完整的后期读数中恢复质量。
]

#pagebreak()

// B.18　双速率与同一历史中的精确差
#sheet(13.65pt,12.1pt,23.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.18　双速率与同一历史中的精确差
]
#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpLeaf.lean#L74")[分割面估计]的#link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1398")[12 条证明路径]包括高度矩、体积偏差和面积补偿。#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/OptimalPair.lean#L65")[两种极轴的计算]有#link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1432")[14 条证明路径]。这里 `d` 提供两种扫描。`c` 提供类内任意扫描在半体积处所需的几何资料。

#leanfrag[
```lean
theorem two_speed {ρ G : ℝ} (hr : 0 < ρ) (hg : 0 < G) (c : S.smooth w) :
    S.E w (ρ/(2*G)) 1 = ENNReal.ofReal (ρ/G*(1+w.v^2-2/3*w.v*w.s-16/15*w.s^2)) ∧
    S.E w (ρ/(2*G)) (-1) = ENNReal.ofReal (ρ/G*(1+(w.v-w.s)^2)) := by
  obtain ⟨a,b⟩ := exact_pair d w (by positivity : 0 < ρ/(2*G)) c
  rw [a,b,w.exact_form.1,Rates.reverse]
  constructor <;> congr 1 <;> ring
```
]

在原来的周期解上，#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ExactVisits.lean#L68")[具体差值]的#link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1448")[9 条证明路径]还核对了新旧曲面质量定义的一致性。

#leanfrag[
```lean
theorem optimized_gap :
    (S.E G 1).toReal - (S.E G (-1)).toReal = 3*ε^2/(5*G) := by
  obtain ⟨a,b⟩ := both e S d c hg
  rw [a,b,ENNReal.toReal_ofReal (by positivity),ENNReal.toReal_ofReal (by positivity)]
  ring
```
]

#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ExactVisits.lean#L74")[完整体积历史的两点误差]有#link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1459")[5 条证明路径]。先由几何算出差值，随后才用观察者的输入相同得到预测限制。

#strong[检查顺序。] 第一段中的两个值分别对应剪切与体积速率同号和异号。第二段把半径置一，并代入第 41 节的速率。代码中的扩展非负实数允许任意扫描有无限变差。只有在两个有限值已经求出后才转回实数做减法。
]

#pagebreak()

// B.19　两根标尺的完整推导
#sheet(13.65pt,12.1pt,23.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.19　两根标尺的完整推导
]
#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoRods.lean#L50")[TwoRods.lean] 的#link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1477")[16 条证明路径]连到切片可辨识性、参照、两个标尺和优化。`report` 只读取半径、引力单位、早期参照和两项对称增益。

#leanfrag(tight:true)[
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
]
]

#pagebreak()

// B.20　双标尺反演的稳定性
#sheet(13.65pt,12.1pt,23.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.20　双标尺反演的稳定性
]
#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpConstant.lean#L35")[平方坐标中的最优性]有#link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1544")[8 条证明路径]。它给出充要条件。系数对全部允许输入对有效，当且仅当它至少为 $41 \/ 18$。#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpConstant.lean#L17")[边界扰动]给出必要性，#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/AxisSwitch.lean#L50")[跨分支的估计]使充分性也包括穿过折点的情形。

以下#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpConstant.lean#L77")[归一化读数估计]有#link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1554")[7 条证明路径]。这里 `band` 规定速率范围，`ratio` 是式（209）前定义的归一化增益。每一项都先换算到平方速率，再用最优的平方坐标估计。

#leanfrag(tight:true)[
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
]

这一界比较两个可行的实数输入对。把仪器的噪声模型、正参照的不确定度和曲率半径的误差也转换成区间，需要另外的实验资料。

当两个速率同时为零时，指示最优极轴的分支标记没有唯一意义，但两套质量读数相同。这里的稳定性控制总量误差，不要求从带噪声的读数中可靠辨认哪条轴取得最小。
]

#pagebreak()

// B.21　一个联合反例
#sheet(13.65pt,12.1pt,23.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.21　一个联合反例
]
#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L71")[四次访问的场方程]有#link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1495")[11 条证明路径]。计算使用原解和新解共同满足的导数与范围条件。先证明这些条件，再在各自的历史上确定读数和质量。

#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L80")[单标尺的误差下界]有#link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1519")[15 条证明路径]。这里 `w` 固定方向系数和振幅，`hl` 将实际标尺的地点和方向与此系数相连，`hc` 保证附加标签在同一条历史上不变。`F` 可任取。

#leanfrag[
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
]

#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L55")[取等构造]有#link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1536")[6 条证明路径]，没有调用误差下界。该构造在两个不同读数处分别输出一对能量的中点。下界与取等在数学上分开，审查时也检查两者之间的依赖关系。

这些代码块逐行取自所链接的源码。省略的节变量、空间和函数定义在各模块中给出。

实际核对时，可以先读单标尺输入相同的证明，再读质量表的证明。前者只需计算方向投影和内禀度规，后者才用到分割面估计。两条路径在误差比较处汇合。
]

#pagebreak()

// 附录 C　机器验证结果与复验方法
#sheet(12.8pt,11.7pt,17.6pt,td:true)[
= 附录 C　机器验证结果与复验方法
== C.1　重验记录
#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder.lean")[证明版本 e9792573447c] 使用 Lean 4.24.0 与锁定的 Mathlib。独立复算使用 Python 3.12.16、SymPy 1.14.0 和 mpmath 1.3.0 \[19--21\]。下表据#link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/RESULTS.txt")[本次运行]汇总。

#figure(
  align(center)[#table(
    columns: (1.04fr,2.53fr),
    align: (left,left),
    table.header([检验], [运行结果],),

    [编译与内核重验], [332 个模块，7,818 条声明，含 5,559 个定理常量],
    [传递公理], [仅 `propext`、`Classical.choice`、`Quot.sound`],
    [证明依赖], [133 个入口，1,152 条路径，120 组依赖排除检查],
    [论文对照], [637 项，219 个编号公式，1,322 个不同的证明引用],
    [代数与数值], [30 组，181 个精确标量残差，56 项断言，21 次数值比较],
    [五项补充复算], [11 组 90 项、9 组 80 项、13 组 86 项、32 组 194 项、27 组 130 项精确残差],
  )]
  , kind: table
  )

重验仅导入外部依赖，计数含生成的辅助定理。一条与上游相同的定理换名重验。自加公理、未完成证明及不安全或部分定义均使检查失败。依赖排除检查针对列明的名字，不能替代对物理前提的审查。

#link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/REVIEW.txt")[第一组]和#link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/MOVING.txt")[第二组]复算附录 D。#link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PREDICTION.txt")[第三组]复算预测、曲面质量和标量场反例。#link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/RATE.txt")[第四组]核对速率、曲率与物质方程。#link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/SHARP.txt")[第五组]复算双速率与四次访问。#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/Applications.lean")[48 项外部应用]独立调用已构建的证明库。#link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/TESTS.txt")[63 项回归测试]含故意损坏的公式、证明摘录、链接及应被拒绝的声明。

== C.2　如何复验
准备 Git、elan 与 Python 3.10 或更高版本。在仓库的 `symmetry-order/verification` 目录运行下列命令。首次运行需下载固定版本的依赖。

#commands[
```sh
python -m pip install -r requirements.txt
python check_lean.py --fetch
python verify.py --check-files --lean
python check_lean.py --trace all
```
]

最后一行打印全部依赖路径。可把 `all` 换成 `Rate.whole` 单独检查定理 23。完整复验以 `AUDIT OK` 与 `Lean: passed.` 为结束标志。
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

这里 $G$ 只在本段表示群。因 $P$ 是希尔伯特--施密特正交投影，$w_G = "Tr" \[ rho thin P \( rho \) \] = "Tr" \[ \( P rho \)^2 \]$，故 $S = w_G$，$O = w_0 - w_G$。后者由统计量做差得到，无需制备带负本征值的余项。见#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L30")[交换算符]、#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L38")[迹公式]与#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L67")[两种制备]。

在闭合幺正演化下，纯度保持，分量可以互相转化。这里的序表示偏离指定对称性的强度。要度量结晶或热力学有序，须另证与相应序参量的关系。将两项除以总量使和恒为一会失去动力学检验能力。

例如对一个量子比特只平均恒等与相位翻转。对角纯态的读数是 $\( S \, O \) = \( 1 \, 0 \)$。等幅纯叠加态的平均为最大混合态，读数是 $\( 1 \/ 2 \, 1 \/ 2 \)$。总量相同，两项都变了。这个例子也说明固定所选群是实验的一部分。

#strong[从守恒到可重建性。] 对状态集上的读数 $I$ 与目标量 $E$，若要求任意两状态同读数就同能量，充要条件是实际取值域上存在 $F$ 使 $E = F compose I$。逐个读数选取代表状态。等读数必等能量使函数值不依赖代表，反向代入即得。第 10.2 节的不同能级说明纯度不满足此要求。该#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L93")[判据]检验信息是否足够。它不排除真实轨道受到额外动力学约束。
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

因此左侧趋零是两者能量按尺寸成比例的充要条件。剖面在小尺度可以完全不同。见#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L31")[扩展极限]与#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L92")[比例判据]。

同样，若从某项起左侧序列的绝对值不超过 $delta$，则每单位长度能量之差的绝对值不超过 $C_G delta$。读数差本身趋零还不够，因为两条不同有限能量的尾部本来就都趋于零。比较前必须乘相对探测长度。

若 $D_1 \( lambda s \) = D_0 \( s \)$ 在充分大的 $s$ 成立，$lambda > 0$，则即使只知道基准仪器的读数，也有

$ E_1 = lambda E_0 . $

这是把同一极限沿伸缩后的自变量求值。若同一物理长度上的曲线尾部也相等，且 $0 < E_0 < oo$，就有 $lambda = 1$。见#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L48")[伸缩公式]、#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L58")[仪器读数]与#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L64")[刚性结论]。

例如，同一无量纲星团剖面取两种长度，空间度规乘 $lambda^2$，体积元乘 $lambda^3$，曲率强度乘 $lambda^(- 2)$。代入式（18）、（19），两条曲线各自横向伸缩，两个对数积分分别不变。附录 A.1 的 $E = a \/ \( 16 G \)$ 随 $a$ 加倍。#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L114")[这项比较]不能解释成同一物体的膨胀过程。下面对运动度规重新计算。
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

从#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Separated.lean#L93")[归一化]、#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Separated.lean#L129")[联络唯一性]和#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Separated.lean#L214")[逐项微分]可追至#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Evolving.lean#L102")[截面曲率]与#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Separated.lean#L238")[场张量]。这一步不假设时间平移对称性，也没有把第 12 节只适用于固定空间的公式移到运动切片上。
]

#pagebreak()

// D.4　由局部响应恢复球内质量
#sheet(13.25pt,14.05pt,22.6pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== D.4　由局部响应恢复球内质量
]
记 $U = dot(R) = H R$，$Q = R'$。用球对称中的米斯纳--夏普质量 \[12, 13\] 作为比较量，代入面积半径梯度的模方得

$ m = frac(R, 2 G) \( 1 + U^2 - Q^2 \) = frac(R^3, 2 G) \( K_t + H^2 \) . $

这是给定球面的几何量。其定义独立于作用量端点项。固定空间时膨胀项为零。运动时即使已知道内禀曲率，仍要获得角向膨胀率的大小。见#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L33")[两个方向导数]和#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L50")[球质量分解]。

在空间积分以前，取式（18）的两个局部响应 $w_S \, w_O$。令 $macron(K) = \( K_t + 2 K_r \) \/ 3$。固定正探测长度 $s$，将 $phi.alt \( z \) = z^2 \/ \( 1 + z^2 \)$ 反演为

$ b_s \( w \) = 1 / s^2 sqrt(frac(w, 1 - w)) \, #h(2em) b_s \( w_S \) = \| macron(K) \| \, quad b_s \( w_O \) = sqrt(2) / 3 \| K_t - K_r \| . $

第二式来自三个主值的均方偏差。另记 $sigma$ 和 $tau$ 为 $macron(K)$ 和 $K_t - K_r$ 的符号，零点取正。由两个线性组合解出

$ K_t = sigma b_s \( w_S \) + sqrt(2) thin tau b_s \( w_O \) . $

代入球质量式即可在这个球面上恢复 $m$。见#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L31")[反演]、#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L49")[切向曲率]与#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L80")[局部恢复定理]。此处需要两项、符号与运动数据，所用信息多于空间积分后的称序总和。

在强度有限时，响应严格小于一，分母有定义。接近饱和时该反演可能放大测量误差。第 15.5 节的误差定理针对积分曲线的大尺度尾部，在这里不能充当局部反演的噪声界。

#strong[符号缺失的检验。] 以同一曲率单位计，取 $\( K_t \, K_r \) = \( 5 \, 2 \)$ 或 $\( 1 \, 4 \)$。两者均值都为 $3$，偏差强度都为 $sqrt(2)$，每个探测长度上两项读数都相同，但切向曲率不同。这是#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L64")[点上的代数反例]，没有声称两组值都满足第 12 节的全部整体条件。
]

#pagebreak()

// D.5　何时球面平衡可以延伸到总量
#sheet(13.25pt,14.05pt,22.6pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== D.5　何时球面平衡可以延伸到总量
]
取径向正交基矢指向外方。记 $p = T_11$，$j = T_01$，故外向能流密度为 $- j$。固定随体坐标 $x$，有 $dot(U) = beta R$、$dot(Q) = \( H - H_parallel \) Q$。对 D.4 的几何质量直接求导，再代入两项爱因斯坦方程，得

$ dot(m) = frac(R^2, 2 G) \( - U G_11 + Q G_01 \) = 4 pi R^2 \( - p U + j Q \) . $

当 $j = 0$ 时，$d m = - p thin 4 pi R^2 d R$。右端涉及面积半径变化。$4 pi R^2 d R$ 通常不同于弯曲切片的固有体积变化。见#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L86")[几何求导]、#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L99")[通量项]与#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L109")[压力功]。

#strong[径向端判据。] 选定用 $x arrow.r oo$ 的球质量极限定义总量的径向端。设对足够大的每个 $x$，两时刻间度规规则、上述场方程成立、下列被积函数在时间区间上可积。直接在有限球上积分得

$ W_x = integral_(t_0)^(t_1) 4 pi R^2 N \( - p U + j Q \) thin d t = m \( t_1 \, x \) - m \( t_0 \, x \) . $

给定有限初值 $m \( t_0 \, x \) arrow.r E_0$，则对于每个实数 $E_1$，

$ m \( t_1 \, x \) arrow.r E_1 quad arrow.l.r.double quad W_x arrow.r E_1 - E_0 . $

特别地，严格守恒等价于 $W_x arrow.r 0$。证明只作极限加减。无需交换时间微分与无穷远极限。D.4 的恢复值也满足这一#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L88")[双向判据]。

检验时应同时保留两项的符号。若压力功与穿面能流抵消，极限也可以为零。若只知道没有能流穿越随体球面，仍须检验压力功。第 12 节的固定球面在这一点上有更强的几何限制。

若 $R arrow.r oo$ 且 $m arrow.r E$ 有限，D.4 还要求 $K_t = - H^2 + 2 G E \/ R^3 + o \( R^(- 3) \)$。这是有限性的后果。#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L121")[必要极限]不能反过来单凭称序守恒推出。闭合三球面没有这样的无穷远端。
]

#pagebreak()

// D.6　同一系统整体伸缩的充要条件
#sheet(13.25pt,14.05pt,22.6pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== D.6　同一系统整体伸缩的充要条件
]
在 D.3 中改用固有时间，令 $N = 1$，$X = Y = a \( t \) > 0$，固定剖面 $f$，并令 $f \( x \) arrow.r oo$。这里 $x \, f$ 无量纲，$a$ 有长度量纲。用 $f_x$ 表示坐标导数。代入 D.4 得

$ m \( t \, x \) = frac(a f, 2 G) [1 + dot(a)^2 f^2 - f_x^2] . $

#strong[尺度判据。] 取两个时刻，下标表示在相应时刻取值。假设初始球质量极限 $E_0$ 是实数。对任意实数 $E_1$，下列#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L58")[等价关系]成立。

$ lim_(x arrow.r oo) m \( t_1 \, x \) = E_1 med arrow.l.r.double med (dot(a)_1^2 = dot(a)_0^2 med and med E_1 = a_1 / a_0 E_0) . $

#strong[证明。] 从两个有限球面的表达式相减，得到精确差值

$ m \( t_1 \, x \) - a_1 / a_0 m \( t_0 \, x \) = frac(a_1 f^3, 2 G) \( dot(a)_1^2 - dot(a)_0^2 \) . $

两时刻的球质量若都有有限极限，右侧括号必须为零。反过来，括号为零时，任意半径的球质量都已按比例变化，取极限即可。见#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L47")[有限球恒等式]和#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L34")[剖面极限]。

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

#strong[第一步　加速度。] D.6 给出邻域内 $dot(a)^2$ 恒定。若 $dot(a)_(*) eq.not 0$，求导得 $dot.double(a)_(*) = 0$。若 $dot(a)_(*) = 0$，则邻域内速度处处为零，仍有 $dot.double(a)_(*) = 0$。这一步同时覆盖静止情形。见#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L179")[两种速度的证明]。

#strong[第二步　径向导数。] 以下量均取在 $t_(*)$。有限性给出

$ f_x^2 = 1 + dot(a)^2 f^2 - frac(2 G m, a f) \, #h(2em) frac(2 G m, a f) arrow.r 0 . $

所以在外层 $f_x^2 > 1 \/ 2$。又因 $f arrow.r oo$，从任意外层点出发，都能在更远处找到较大的函数值。由中值定理，两点间某处 $f_x > 0$。导数连续且在外层无零点，故整个外层 $f_x > 0$。见#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L142")[向外递增的推导]。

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

此处 $A \, B$ 只用于简写。将 $dot.double(a) = 0$ 代入 D.3 的场张量，分别取#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L78")[径向收缩]和#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L214")[切向收缩]，得到

$ cal(N)_r = frac(2 A, a^2 f) \, #h(2em) cal(N)_theta = frac(f A + B, a^2 f^2) . $

因为 $m = R B \/ \( 2 G \)$ 且 $B_x = 2 f_x A$，对不同的半径权重求导给出

$ partial_x \( m \/ R \) = frac(a^2 f f_x, 2 G) cal(N)_r \, #h(2em) partial_x \( m R \) = frac(a^4 f^3 f_x, G) cal(N)_theta . $

两个系数在外层都严格为正。见#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L95")[比值的导数]和#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L231")[乘积的导数]。

#strong[第四步　极限。] 若 $cal(N)_r gt.eq 0$，则 $m \/ R$ 在外层不减。又因 $m$ 有有限极限而 $R arrow.r oo$，比值趋于零，故在外层只能非正。于是 $E_(*) lt.eq 0$。这就证明了#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L200")[径向界]。

若 $cal(N)_theta gt.eq 0$，则 $m R$ 在外层不减。固定其中一点 $x_0$，有

$ m \( x \) gt.eq frac(m \( x_0 \) R \( x_0 \), R \( x \)) arrow.r 0 #h(2em) \( x arrow.r oo \) . $

故 $E_(*) gt.eq 0$。见#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L251")[切向界]。合并两界后，将 D.6 用于任一尺度为正且有有限质量极限的时刻，得到#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L287")[跨时刻结论]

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

由#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L27")[一阶导数]和#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L34")[二阶导数]可见，远处 $f \, f_x > 0$，且 $f arrow.r oo$。见#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L42")[无界性]和#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L46")[外层正则性]。

#strong[先求质量。] 代入 D.6，整理为关于 $y$ 的多项式，得到

$ m = frac(t, 2 G) \( 1 - y^2 \/ 4 + b y^3 \) \( 6 b + b y^2 \/ 2 - 3 b^2 y^3 \) \, #h(2em) E \( t \) = frac(3 b t, G) . $

因此任意 $b$ 都给出有限极限。见#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L51")[有限球公式]和#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L63")[极限]。

#strong[再检验两个条件。] 分别代入 D.7.1 的收缩公式，得到

$ cal(N)_r = frac(- 6 b y^2, t^2 f) \, #h(2em) cal(N)_theta = frac(b y \( 3 + 5 y^2 \/ 4 - 6 b y^3 \), t^2 f^2) . $

圆括号趋向 $3$。足够远处，径向条件等价于 $b lt.eq 0$，切向条件等价于 $b gt.eq 0$。见#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L72")[两项收缩]、#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L92")[符号检验]和#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L113")[参数族定理]。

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

中间一行还可逐点检验。当 $b = 0$ 时，任一正则球面的质量与爱因斯坦张量均为零，且 $dot(a) = 1$。见#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L125")[真空实现]。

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

空间紧致无边界。变换 $T = t cosh z$，$Z = t sinh z$ 表明前两维局部平直。识别 $z$ 相差一个周期的点相当于作等距变换。纵向膨胀，球面半径不变。见#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L40")[紧致性]和#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L50")[局部度规恒等式]。

把 $N = 1 \, X = t \, Y = b \, f = 1$ 代入 D.3。混合爱因斯坦张量为 $b^(- 2) "diag" \( - 1 \, - 1 \, 0 \, 0 \)$。源与第 20.2 节相同，$epsilon.alt = 1 \/ \( 8 pi G b^2 \)$，纵向压力为 $- epsilon.alt$，横向压力与能流为零。主导能量条件成立。每个对称球的质量都是 $b \/ \( 2 G \)$。该球质量没有包含沿圆周相隔的所有位置。见#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DynamicExamples.lean#L49")[从度规到场与读数]。

令 $A = 1 \/ \( 3 b^2 \)$，$B = sqrt(2) \/ \( 3 b^2 \)$。三维体积为 $V = 8 pi^2 t b^2$。沿一个周期积分给出

$ D_S \( s \) = V / s^3 phi.alt \( s^2 A \) \, #h(2em) D_O \( s \) = V / s^3 phi.alt \( s^2 B \) . $

对任一非负均匀强度 $p$，相应的对数积分为 $kappa V p^(3 \/ 2)$，其中 $kappa = pi \/ \( 2 sqrt(2) \)$。故

$ J_S + J_O = frac(8 pi^2 kappa \( 1 + 2^(3 \/ 4) \), 3 sqrt(3)) t / b . $

固定 $b$ 时，两个响应核都与时刻无关，且在正尺度上严格为正。每段固有长度贡献相同，圆周的固有长度则正比于 $t$。增长来自体积。用体积去除这一因子会改变量的定义和第 15 节的质量标定。

任意固定正尺度上两项都严格增长，两个对数积分也分别严格增长，且在每个有限正时刻都有限。见#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L97")[周期积分]、#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L81")[精确系数]和#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L146")[严格不等式]。这否定的是本曲率定义在任意孤立系统中的守恒性。
]

#pagebreak()

// D.9　相同的空间切片可以有不同的能量关系
#sheet(12.7pt,11.4pt,18.7pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== D.9　相同的空间切片可以有不同的能量关系
]
取闭合宇宙的共形时间 $eta$。写 $v = d a \/ d eta$，$w = d v \/ d eta$。令 $N = X = Y = a \( eta \)$，$f \( chi \) = sin chi$。圆三球面的两项读数为

$ D_S \( s \; a \) = frac(2 pi^2 a^3 s, a^4 + s^4) \, #h(2em) D_O = 0 \, #h(2em) J_S + J_O = pi^3 / sqrt(2) . $

同一 $s$ 上，$a = s$ 和 $a = 2 s$ 时的总读数分别是 $pi^2$ 和 $16 pi^2 \/ 17$。见#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DynamicExamples.lean#L89")[局部投影]、#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L25")[对数积分]和#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L40")[定长检验]。

D.3 的全部场方程等价于以下两式 \[23\]。

$ 3 \( v^2 + a^2 \) = 8 pi G epsilon.alt a^4 \, #h(2em) v^2 - 2 a w - a^2 = 8 pi G p a^4 . $

固定最大半径 $L$。令 $E_(upright(m a t)) = 2 pi^2 a^3 epsilon.alt$，$E_L = 3 pi L \/ \( 4 G \)$。代入下列尺度因子并求导即可核对两种解。

$ p = 0 : quad & a = L \( 1 - cos eta \) \/ 2 \, quad E_(upright(m a t)) = E_L \,\ p = epsilon.alt \/ 3 : quad & a = L sin eta \, quad E_(upright(m a t)) = E_L thin L \/ a . $

两种密度依次满足 $8 pi G epsilon.alt = 3 L \/ a^3$ 与 $8 pi G epsilon.alt = 3 L^2 \/ a^4$。两幅图使用相同的长度单位。

#graphic("figures/size.svg")[图 19　左图改变切片半径，横轴是探测长度。右图改变物理半径，比较尘埃与辐射的物质能量。标记处的横坐标均为二分之一。]

两种解都满足 $d E_(upright(m a t)) = - p thin d \( 2 pi^2 a^3 \)$。压力做功解释了差别。见#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DynamicExamples.lean#L122")[度规方程]、#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L70")[尘埃]、#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L90")[辐射]与#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L116")[功率恒等式]。
]

#pagebreak()

// D.10　相同读数与实际守恒的区别
#sheet(13.25pt,14.05pt,22.6pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== D.10　相同读数与实际守恒的区别
]
#strong[闭合切片的简并。] 固定随体球 $chi$。由 D.4 及 D.9 的第一条场方程，

$ R = a sin chi \, #h(2em) m = frac(R, 2 G) (1 + frac(v^2 sin^2 chi - a^2 cos^2 chi, a^2)) = frac(4 pi, 3) epsilon.alt R^3 . $

尘埃取 $eta = pi \/ 2$，辐射取 $eta = pi \/ 6$。二者都在膨胀，半径都是 $a = L \/ 2$。两条完整空间响应逐点相同。辐射的物质能量却等于尘埃的两倍，在 $chi = pi \/ 2$ 的球质量也是两倍。按 D.1，加入物理半径仍不能从这两条曲线统一重建物质能量或该球质量。见#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L136")[球质量公式]、#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ExpandingExamples.lean#L24")[两套度规的比较]与#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L177")[不可重建性]。

#strong[单条轨道上的检验。] 另取非紧、空间平直的辐射解，以固定的长度单位写成 $N = X = Y = eta > 0$、$f \( x \) = x$。D.3 给出

$ 8 pi G epsilon.alt = 3 \/ eta^4 \, quad p = epsilon.alt \/ 3 \, #h(2em) K_t = K_r = 0 \, #h(2em) m \( eta \, x \) = frac(x^3, 2 G eta) . $

所有时刻、所有正探测长度上，两个分量及其对数积分均为零。任一 $x > 0$ 的球质量却严格下降，随 $x arrow.r oo$ 发散。见#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ExpandingExamples.lean#L70")[场方程]与#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ExpandingExamples.lean#L110")[轨道反例]。守恒的空间信号既不能保证球质量不变，也不能保证径向端具有有限总量。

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

\[21\] 本文配套 Lean 证明。#link("https://github.com/beiyu252/papers/tree/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal")[固定的源文件与内核重验程序]，提交 e9792573447c，2026 年 12 月 27 日。

== 附录 D 补充文献
\[22\] A. K. Ekert, C. Moura Alves, D. K. L. Oi, M. Horodecki, P. Horodecki and L. C. Kwek. Direct estimations of linear and nonlinear functionals of a quantum state. #link("https://doi.org/10.1103/PhysRevLett.88.217901")[Physical Review Letters 88, 217901 (2002)].

\[23\] S. M. Carroll. Lecture notes on general relativity. #link("https://arxiv.org/abs/gr-qc/9712019")[arXiv:gr-qc/9712019 (1997)], §8.
]

#pagebreak()

// 参考文献　预测实验与引力动力学
#sheet(13.3pt,13.2pt,32.4pt,refs:true)[
= 参考文献　预测实验与引力动力学
== 二元实验与量子估计
\[24\] M. D. Reid and R. C. Williamson. Information, divergence and risk for binary experiments. #link("https://jmlr.org/papers/v12/reid11a.html")[Journal of Machine Learning Research 12, 731--817 (2011)].

\[25\] S. D. Personick. Application of quantum estimation theory to analog communication over quantum channels. #link("https://doi.org/10.1109/TIT.1971.1054643")[IEEE Transactions on Information Theory 17, 240--246 (1971)].

\[26\] S. L. Braunstein and C. M. Caves. Statistical distance and the geometry of quantum states. #link("https://doi.org/10.1103/PhysRevLett.72.3439")[Physical Review Letters 72, 3439--3443 (1994)].

== 柯西问题、曲面质量与宇宙模型
\[27\] Y. Choquet-Bruhat and R. Geroch. Global aspects of the Cauchy problem in general relativity. #link("https://doi.org/10.1007/BF01645389")[Communications in Mathematical Physics 14, 329--335 (1969)].

\[28\] S. W. Hawking. Gravitational radiation in an expanding universe. #link("https://doi.org/10.1063/1.1664615")[Journal of Mathematical Physics 9, 598--604 (1968)].

\[29\] H. Andréasson. The Einstein--Vlasov system/kinetic theory. #link("https://doi.org/10.12942/lrr-2011-4")[Living Reviews in Relativity 14, 4 (2011)].

\[30\] G. F. R. Ellis and M. S. Madsen. Exact scalar field cosmologies. #link("https://doi.org/10.1088/0264-9381/8/4/012")[Classical and Quantum Gravity 8, 667--676 (1991)].
]

#pagebreak()

// 参考文献　切片条件与曲面质量
#sheet(13.4pt,13pt,28pt,refs:true)[
= 参考文献　切片条件与曲面质量
== 局域代数的时间切片条件
\[31\] R. Brunetti, K. Fredenhagen and R. Verch. The generally covariant locality principle -- A new paradigm for local quantum field theory. #link("https://doi.org/10.1007/s00220-003-0815-7")[Communications in Mathematical Physics 237, 31--68 (2003)].

式（66）对一个指定历史代数逐态检验均方逼近。文献 \[31\] 的时间切片公理涉及因果嵌入所诱导的代数映射。第 35 节说明两者的联系和量词差别。

== 引力曲面量的选择
\[32\] S. A. Hayward. Quasilocal gravitational energy. #link("https://doi.org/10.1103/PhysRevD.49.831")[Physical Review D 49, 831--839 (1994)].

\[33\] M.-T. Wang and S.-T. Yau. Quasilocal mass in general relativity. #link("https://doi.org/10.1103/PhysRevLett.102.021101")[Physical Review Letters 102, 021101 (2009)].

\[34\] R. J. Epp. Angular momentum and an invariant quasilocal energy in general relativity. #link("https://doi.org/10.1103/PhysRevD.62.124018")[Physical Review D 62, 124018 (2000)].

文献 \[28\]、\[32\] 与式（73）、（80）的比较见第 37 至 38 节。文献 \[33\]、\[34\] 讨论不同的参考几何与标定。式（84）另行规定如何把多张曲面的测量合并为总体读数。
]

#pagebreak()

// 参考文献　泛函延拓与曲面估计
#sheet(13.4pt,13pt,28pt,refs:true)[
= 参考文献　泛函延拓与曲面估计
== 从序界到态
\[35\] J. B. Conway. #emph[A Course in Functional Analysis]. 2nd ed. #link("https://doi.org/10.1007/978-1-4757-4383-8")[Graduate Texts in Mathematics 96, Springer (1990)].

文献 \[35\] 提供线性泛函延拓和算子代数的背景。第 44 节的式（134）在直积空间中给出所用的锥。Lean 中具体的#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Margin.lean#L88")[正延拓步骤]可从定理 36 的证明入口到达。

== 从体积到面积
\[36\] R. Osserman. The isoperimetric inequality. #link("https://doi.org/10.1090/S0002-9904-1978-14553-4")[Bulletin of the American Mathematical Society 84, 1182--1238 (1978)].

\[37\] J. M. Lee. #emph[Introduction to Smooth Manifolds]. 2nd ed. #link("https://doi.org/10.1007/978-1-4419-9982-5")[Graduate Texts in Mathematics 218, Springer (2013)].

第 46 节只使用半体积处取得等号的面积下界。文献 \[36\] 综述等周问题。\[37\] 中的管状邻域定理为光滑边界附近的符号距离坐标提供依据。正文另外计算由随机测地线得到的常数。
]
