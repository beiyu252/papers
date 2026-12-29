// Standalone manuscript for Typst 0.15.2 with 62 local SVG figures in figures/ and verification/.
// Lean declaration links target revisions d39af03d54c0 and 43e792b250b6 (Appendix H), 3b1bc07b8855 (Appendix I) and 00c7c9b6960d (Appendix J).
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
  else if n <= 151 {if zh [方向与隔离] else [Directions and isolation]}
  else if n <= 153 {if zh [同一过去] else [Identical pasts]}
  else if n <= 156 {if zh [逐层响应] else [Response bounds]}
  else if n <= 159 {if zh [历史态] else [History states]}
  else if n <= 161 {if zh [六条轴线] else [Six axes]}
  else if n <= 164 {if zh [方向称序信息] else [Directional gains]}
  else if n <= 167 {if zh [含引力的总量] else [Gravity and totals]}
  else if n <= 170 {if zh [量子方向测量] else [Quantum measurements]}
  else if n <= 172 {if zh [量子反演] else [Quantum inversion]}
  else if n <= 174 {if zh [霍普夫扫描] else [Hopf sweeps]}
  else if n <= 177 {if zh [真空输运] else [Vacuum transport]}
  else if n <= 180 {if zh [真空反例] else [Vacuum tests]}
  else if n <= 182 {if zh [物质与引力] else [Matter and gravity]}
  else if n <= 184 {if zh [耦合输运] else [Coupled transport]}
  else if n <= 186 {if zh [静态闭宇宙] else [Static closed universe]}
  else if n <= 188 {if zh [空间无穷远] else [Spatial infinity]}
  else if n <= 191 {if zh [总量变化率] else [Power and extrema]}
  else if n <= 196 {if zh [时间反演] else [Temporal inversion]}
  else if n <= 197 {if zh [结论] else [Conclusions]}
  else if n <= 240 {if zh [附录与复验] else [Appendices]}
  else if n <= 252 {if zh [测量与系统尺寸] else [Measurement and size]}
  else if n <= 270 {if zh [三轴真空与测量精度] else [Triaxial vacuum and precision]}
  else if n <= 283 {if zh [三轴真空的形式化] else [Triaxial proofs]}
  else if n <= 292 {if zh [非线性读数与隔离] else [Nonlinear readings and isolation]}
  else if n <= 303 {if zh [体积标定与演化] else [Volume calibration and dynamics]}
  else if n <= 310 {if zh [算符标定] else [Operator calibration]}
  else if n <= 319 {if zh [球面与体积] else [Spheres and volumes]}
  else if n <= 323 {if zh [真空中的标尺] else [Rulers in vacuum]}
  else if n <= 331 {if zh [有源区与整体质量] else [Sources and total mass]}
  else if n <= 352 {if zh [附录 F 的形式化] else [Proofs for Appendix F]}
  else if n <= 356 {if zh [装置应力与称序测量] else [Stress and prediction]}
  else if n <= 361 {if zh [因果辨识与伸缩率] else [Causal records and rates]}
  else if n <= 364 {if zh [制备与历史分支] else [Preparations and branching]}
  else if n <= 369 {if zh [封闭宇宙的能量] else [Energy in a closed universe]}
  else if n <= 374 {if zh [联合量子测量] else [Joint quantum readings]}
  else if n <= 378 {if zh [物质源与非紧空间] else [Matter and noncompact space]}
  else if n <= 384 {if zh [能级与扇区辨识] else [Levels and sector access]}
  else if n <= 406 {if zh [附录 G 的形式化] else [Proofs for Appendix G]}
  else if n <= 410 {if zh [时钟与局部强度] else [Clocks and local strength]}
  else if n <= 414 {if zh [因果路径与量子标记] else [Causal paths and quantum markers]}
  else if n <= 417 {if zh [封闭宇宙的历史] else [Histories in a closed universe]}
  else if n <= 421 {if zh [方向功率与空间积分] else [Power and spatial integration]}
  else if n <= 422 {if zh [附录 H 的核查] else [Checks for Appendix H]}
  else if n <= 426 {if zh [强度与剪切波] else [Strength and shear waves]}
  else if n <= 432 {if zh [量子阵列与空间极限] else [Quantum arrays and spatial limits]}
  else if n <= 437 {if zh [引力历史与反馈] else [Gravitational histories and feedback]}
  else if n <= 445 {if zh [物质源与引力做功] else [Sources and gravitational work]}
  else if n <= 452 {if zh [参考钟与空间取样] else [Reference clocks and sampling]}
  else if n <= 459 {if zh [标定与静态守恒] else [Calibration and static conservation]}
  else if n <= 466 {if zh [封闭宇宙的功率] else [Power in compact universes]}
  else if n <= 470 {if zh [切片与结论] else [Slices and conclusions]}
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
    #if zh [预印本　·　第 5.5 版　·　2026 年 12 月 29 日] else [Preprint　·　Version 5.5　·　29 December 2026]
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
#let guide() = block(width:100%, above:16pt)[
  #set par(justify:false,leading:5pt)
  #set text(font:sans,size:9.1pt,fill:gray)
  #line(length:100%,stroke:0.52pt+linecol)
  #v(4pt)
  #link(<rates>)[#if zh [变化率] else [Rates]　65]
  #h(1fr)
  #link(<directions>)[#if zh [剪切] else [Shear]　162]
  #h(1fr)
  #link(<cosmos>)[#if zh [闭宇宙] else [Cosmos]　184]
  #h(1fr)
  #link(<proofs>)[#if zh [证明] else [Proofs]　199]
  #h(1fr)
  #link(<kasner>)[#if zh [三轴] else [Kasner]　253]
  #linebreak()
  #link(<intrinsic>)[#if zh [非线性] else [Gains]　284]
  #h(1fr)
  #link(<reaction>)[#if zh [反作用] else [Feedback]　353]
  #h(1fr)
  #link(<control>)[#if zh [时钟] else [Clocks]　407]
  #h(1fr)
  #link(<network>)[#if zh [阵列] else [Arrays]　423]
  #h(1fr)
  #link(<calibration>)[#if zh [标定] else [Calibration]　446]
]

#let leanfrag(t, tight:false) = block(width:100%,above:11pt,below:12pt,breakable:false,fill:rgb("#f1f5f6"),
    stroke:(left:1pt+linecol),inset:(x:9pt,y:9pt))[
  #set par(leading:if tight {5.55pt} else {4.9pt},justify:false)
  #show raw: set text(font:("Consolas","DejaVu Sans Mono","New Computer Modern Math","Cambria Math"),
    size:if tight {8.55pt} else {9.18pt},fill:deep,ligatures:false)
  #t]

#let excerpt(t,fs:9.45pt) = block(width:100%,above:16pt,below:16pt,breakable:false,fill:rgb("#f1f5f6"),
    stroke:(left:1pt+linecol),inset:(x:9pt,y:12pt))[
  #set par(leading:8.65pt,justify:false)
  #show raw: set text(font:("Consolas","DejaVu Sans Mono","New Computer Modern Math","Cambria Math"),
    size:fs,fill:deep,ligatures:false)
  #t]

// 称序守恒、引力质量与空间尺度
#sheet(13.6pt,14.6pt,21pt)[
#head[称序守恒、引力质量与空间尺度]
#deck[隔离怎样限制量子操作，称序信息能预报多少引力做功]

#version[预印本 · 第 5.5 版 · 2026 年 12 月 29 日 · 未经同行评议]

== 摘要
把每个量子操作都做成可逆，仍可能在有限时间内把记录送到无穷远。我们用同一种物理读数度量两份信息。对称结构信息 $S$ 是遵守对称限制的最优预测收益，有序结构信息 $O$ 是解除限制后可再取得的改善。若基准允许全部评分，联合代价 $D$ 和最优收益 $I$ 满足

#identity[$ S = frac(I, 1 + D) \, #h(2em) O = frac(D I, 1 + D) \, #h(2em) S + O = I . $]

代价保留装置、控制器和时钟的干涉、涨落及空间形变。指针或剪切波试验给出局部强度界。再排除从无穷远进入的有限时信号，得到一类无限阵列的可逆极限。单杆反馈和参考钟使移动引力场的指定历史可辨。

用早期标记、材料谱线及独立的力计检验，推出各方向都不伸缩时的总做功守恒，以及随尺度、速率和剪切变化的读数。推导不预设时间平移对称性或能量守恒。封闭解表明，同一组初始方向数据可以对应符号相反的功率。

隔离本身不能保证这些结论。光滑场可以汇合，有限钟粒子数可以伴随无限总做功，更换同时面也会改变积分。附录 I、J 给出新增推导、反例和 Lean 核验。

#strong[关键词]　称序守恒　反作用　量子时钟　引力质量　空间尺度　形式化证明

#guide()
]

#pagebreak()

// 1　问题与研究背景
#sheet(12.6pt,11.45pt,15.5pt)[
= 1　问题与研究背景
一组旋转可以抹去方向，却保留旋转平均。相位平均可以消去相干项，却保留对角成分。若分别记录保留和消去的两部分，它们的强度能否严格互补？若互补性在少数输入上成立，能否断定整个物理过程都保存信息？把同一思路用于空间曲率时，它又能决定多少引力能量？本文依次研究这三个问题。

== 1.1　用语与已知结果
“称”是对给定对称操作取平均后留下的结构。“序”是相对于该对称性的偏离。有序一词在这里不涉及热力学熵减。改变所选对称操作，通常会改变两个分量。总强度只取决于原始信号。量子态纯度、群平均与不对称性度量已有充分研究 \[1--3\]。“称序守恒定律”在本文指满足给定演化条件时的守恒命题。分解恒等式本身没有时间信息。

少量输入态表征量子门的方法已有先例。Reich、Gualdi 与 Koch 研究了目标门的表征 \[4\]，Goerz、Reich 与 Koch 在耗散控制中使用了三种输入 \[5\]。Mayer 与 Knill 从若干态的保真度约束过程保真度 \[6\]，Wallman 等通过纯度表征噪声的幺正性 \[7\]。本文沿用非简并混合态、相干态和最大混合态的设计。这里不指定目标门，只比较每种输入在映射前后的一个标量。我们求使判据普遍有效的参数范围及误差指数。三个标量不能识别具体是哪一个幺正算符。

在广义相对论中，准局域质量、边界能量与封闭宇宙的整体量需要分别定义 \[12--14\]。本文选取球对称的米斯纳--夏普质量作为独立比较量，推导它与结构信息之间的关系。推导中不用正则哈密顿量、净引力通量或远处光线散射。

== 1.2　适用范围与约定
第一部分将整个被研究系统的操作描述为完全正保迹映射。允许检验的映射包括有噪声的过程。几何部分采用号差 $\( - \, + \, + \, + \)$，令光速为 1，$G$ 为牛顿引力常数。第一部分的参数 $c$ 始终表示探针响应参数。空间固定指在同一组随体标记下，所有空间方向的固有距离均不随时间变。该条件允许各位置的钟速随时间变化。

本文把所有相关物质与引力计入整体。所谓孤立，指不存在外界输入或跨系统边界的相互作用。该定义包括无边界的整个空间。若把“总质量有限”纳入孤立的定义，有限性问题就已在定义中得到回答。

第 22 至 32 节用预测实验定义称与序。第 33 至 54 节研究尺度变化率。第 55 至 73 节从内部耦合推导历史可辨识性，用方向和剪切测量引力总量。附录 D 区分探测长度、物体尺寸与空间膨胀。附录 E 检验三轴真空的完整时间记录和测量精度。附录 F 引入速率张量余子式，复核隔离条件、扫描与质量标定。附录 G 让装置参与引力作用，推导称序读数、历史辨识和闭宇宙的尺度规律。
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

#strong[算符的确定。] 对 $c gt.eq 0$，在每个本征空间上取标量 $\( 1 + c p^2 \)^(- 1 \/ 2)$。所得正算子 $B$ 满足 $B^2 \( I + c A^2 \) = I$。任一正解都与自身平方对易，并在各谱子空间上取同一正平方根，故 $B$ 唯一。这样得到的 $Y_c = A B$ 及 $A^(3 \/ 2)$ 都与坐标无关。证明入口见 #link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Quantum/CompactOperator.lean#L85")[紧性]、#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Quantum/InverseRoot.lean#L116")[正根唯一性]及#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Quantum/DensityTheorem.lean#L30")[算子总定理]。

#strong[强连续性。] 把希尔伯特--施密特算子 $T$ 写成平方可和列族 $\( T b_j \)_j$。利用帕塞瓦尔恒等式和两次非负求和换序，取伴随、换正交基及幺正共轭均保持列平方和。原空间中 $U_g$ 强连续，因而每个 $U_g T U_g^dagger b_j$ 连续。有限列逼近给出列空间中的弱连续性。由下式再得强连续性。

$ norm(V_g T - V_h T)_2^2 = 2 norm(T)_2^2 - 2 "Re" chevron.l V_g T \, V_h T chevron.r_2 . $

由此可以在列空间内积分，再把结果作用到任意向量。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Quantum/StrongContinuity.lean#L78")[连续性证明]和#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Quantum/HaarSignal.lean#L69")[群平均定理]把这一构造接回式（1）和（2）。极限过程中没有将无穷维态截断成固定大小的矩阵。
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

对于每个 $c > 4 \/ 3$，都有二能级通道和符合式（5）的输入使第一条成立而第二条失败。因此统一适用于所有此类输入设计的参数区间恰为 $\[ 0 \, 4 \/ 3 \]$。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L107")[Lean 判据]也可由#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Quantum/ExtensionProof.lean#L72")[任意正交归一基下的证明]核验。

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

钻石范数取不带 $1 \/ 2$ 的约定，即允许任意有限辅助系统的诱导迹范数上确界 \[10\]。该界适用于已知三个误差上界的实验，不包含从有限份样品估计谱函数的统计开销。常数依赖维数与谱隙，谱隙很小时上界可能退化到 2。见 #link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L114")[Lean 误差定理]与#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Quantum/Diamond.lean#L91")[式（12）的证明]。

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

无限叠加仍可归一，平均激发数却无穷。这里只比较测得的能量差。装置的基态没有提供宇宙的绝对零点。见#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Quantum/FunctionalCalculus.lean#L116")[两能级反例]及#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Quantum/Pure.lean#L114")[无界激发数反例]。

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
记 $D = D_S + D_O$。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Intensity.lean#L98")[局部正交恒等式]及#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/ConservedSignal.lean#L27")[积分等式]说明，可直接累计响应的平方范数，无须分开保存两条曲线。若随体标记下空间度规逐时固定，$A \, B$ 和固有体积元也固定。每个有限尺度积分及有限的 $J_S + J_O$ 因而逐时守恒。对无穷积分只能说两时刻的扩充实数相同。可用 $H \( v \) = v \/ \( 1 + v \)$、$H \( oo \) = 1$ 给出有界总读数。精确编码可逆，但接近饱和时有限精度难以分辨尾部大小。
]

#pagebreak()

// 12　从度规和物质条件出发
#sheet(13pt,13.3pt,20.9pt)[
= 12　从度规和物质条件出发
我们先研究单个时刻的数据。取 $G > 0$，宇宙学常数为零，球对称、零移位。用径向固有距离 $xi$ 和面积半径 $r$ 表示度规，球面面积为 $4 pi r^2$，允许正的钟速 $N$ 随位置和时间改变。

$ d ell_4^2 = - N \( t \, xi \)^2 d t^2 + d xi^2 + r \( xi \)^2 d Omega^2 . $

#strong[输入条件。] 径向坐标遍及 $\[ 0 \, oo \)$。中心有 $r \( 0 \) = 0$、$q \( 0 \) = 1$，其中 $q = d r \/ d xi$。两者连续，正半轴上 $r > 0$，$q > 0$ 且 $q^2 > 2 \/ 3$。取足以作下列局部微分的正则性。物质密度 $epsilon.alt gt.eq 0$，法向和径向场方程为 $G_(n n) = 8 pi G epsilon.alt$、$G_11 = 0$。不要求总积分有限、渐近平直或存在类时 Killing 场。

Lean 中的 $q$ 是 $x = r^3$ 的函数，要求它在 $x > 0$ 上连续可微。正交标架计算还用到 $N$ 及其对数径向导数的局部可微性。由斜率下界和中值定理，$r$ 严增且趋于无穷。由连续性，每个正半径都在图中出现。故可作全局径向换元。见#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/EinsteinInput.lean#L64")[覆盖性]与#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/MeasuredMetric.lean#L62")[坐标对应]。

== 12.1　由局部曲率得到质量剖面
在每个给定图中，空间系数不依赖图内时间，故外挠曲率为零。用无挠且度规相容的联络得到切向截面曲率 $k_T = \( 1 - q^2 \) \/ r^2$、径向截面曲率 $k_R = - \( d q \/ d xi \) \/ r$。法向场方程与直接求导给出

#numberedeq("20")[$ 8 pi G epsilon.alt = k_T + 2 k_R = 3 A \, #h(2em) m = frac(r^3 k_T, 2 G) \, #h(2em) frac(d m, d xi) = 4 pi r^2 q epsilon.alt . $]

这是该几何下的米斯纳--夏普质量 \[12, 13\]。上式也可由 $m = r \( 1 - q^2 \) \/ \( 2 G \)$ 求导核对。以下撇号表示对 $r$ 求导，故 $m' = 4 pi r^2 epsilon.alt$。在式（17）中用主值 $k_T \, k_R \, k_R$，得

#numberedeq("21")[$ A = frac(2 G m', 3 r^2) \, #h(2em) B = sqrt(2) thin G lr(|m / r^3 - frac(m', 3 r^2)|) \, #h(2em) r k'_T = 3 \( A - k_T \) . $]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/MetricCurvature.lean#L92")[曲率计算]和#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/MetricCurvature.lean#L103")[爱因斯坦张量计算]均从度规系数求导。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/ProperVolume.lean#L74")[质量导数]由分量方程推出。这里的 $m$ 先是球上的几何量。它与独立标定的物理读数如何联系，留待第 13 节证明。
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

因 $v^2 < 1 \/ 4$，故主导能量条件成立。非负密度是物质假设。信息强度为非负数一事不会给出物质的符号。相关证明见#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Orbit.lean#L114")[径向方程]、#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Orbit.lean#L51")[横向压力]和#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Realization.lean#L102")[能量条件]。

若各时刻的空间度规相同，式（22）右端也相同。对连续且归一为 $N \( t \, 0 \) = 1$ 的中心钟，对比两个时刻的 $log N$，其差的空间导数和中心值都为零。由中值定理，二者相同。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Orbit.lean#L156")[中心钟证明]给出此模型内的结果。后文的能量恢复不需要预先作此归一。

== 12.3　引力结合效应进入哪一项
角向积分后 $d V_h = 4 pi r^2 d r \/ q$。在半径 $R$ 的球上，令 $I_R$ 为物质固有能量，$B_R$ 为非负的结合能大小。此处下标表示积分区域，结合能大小与各向异性强度 $B$ 有别。

$ I_R = integral_(r lt.eq R) epsilon.alt thin d V_h \, #h(2em) B_R = integral_(r lt.eq R) \( 1 - q \) epsilon.alt thin d V_h \, #h(2em) m \( R \) = integral_(r lt.eq R) q epsilon.alt thin d V_h . $

式（20）给出最后一个等式。球上有 $m \( R \) + B_R = I_R$，且 $m \( R \) lt.eq I_R lt.eq m \( R \) \/ q_(*)$。故各项在有限球上都有限。由单调收敛，令 $R arrow.r oo$，得到

$ E + B_(upright(b i n d)) = E_(upright(p r o p)) \, #h(2em) E lt.eq E_(upright(p r o p)) lt.eq q_(*)^(- 1) E \, #h(2em) E = lim_(R arrow.r oo) m \( R \) . $

先用非负加法，待 $E$ 有限才能相减。此时引力对物质固有总和的修正为 $- B_(upright(b i n d))$。这给出该类切片上的整体关系，无须为一般时空指定局部引力能量密度。见#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteBall.lean#L60")[有限球]与#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/ProperVolume.lean#L71")[全空间恒等式]。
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

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Gyroscope.lean#L69")[相位导数]、#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Gyroscope.lean#L94")[完整一圈]和#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Gyroscope.lean#L113")[轨道存在性]的 Lean 证明分别检验微分方程、累积角和可实现性。仅观测模 $2 pi$ 的末态角度不属于此处的输入。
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

这里比较一族分别制备的解。$L$ 是制备参数，没有沿某一时间演化保持质量的假设。证明用到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Experiment.lean#L30")[标准体构造]、#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Standards.lean#L97")[惯性能量夹逼]、#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Calibration.lean#L56")[正质量刻度]、#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Calibration.lean#L63")[零点]与#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Experiment.lean#L159")[仪器存在性]。这一标定固定有限位置的读数。怎样从这些读数定义整体量，仍须说明。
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

定义中没有使用 $D$、物质体积积分或时间守恒。存在性必须另证，否则全称量词可能空真。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L45")[站点存在性]证明每个正距离都有可用布置。由#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/DirectReadings.lean#L73")[站点等价]及式（20）、（23）、（30），每个合格值都等于同一 $m \( r \( xi \) \)$。因此

$ cal(R)_t \( M \) quad arrow.l.r.double quad M gt.eq 0 quad and quad E_t = M < oo . $

式中 $E_t$ 是第 12.3 节的扩充非负积分。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L74")[实数读数定理]由极限唯一性得到上式。若 $E_t = + oo$，所有布置都发散至正无穷，无一给出实数。

== 13.3　端点项与测量条件
令作用量为 $cal(A)$，对变分族 $z_lambda$ 加上端点差 $F \( b \( z_lambda \) \) - F \( a \( z_lambda \) \)$。若两个端点在 $lambda = 0$ 邻域固定，附加项为常数，于是

$ frac(d, d lambda)\|_0 \[ cal(A) \( z_lambda \) + F \( b \( z_lambda \) \) - F \( a \( z_lambda \) \) \] = frac(d, d lambda)\|_0 cal(A) \( z_lambda \) . $

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Conservation.lean#L24")[端点变分引理]还证明两侧具有同一给定导数的充要关系。在物理解和物理边界条件不变时，局部几何、质量标准体和仪器读数均不变。这里没有处理改变物理边界条件的变分，也没有用端点自由度来指定能量零点。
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

#strong[证明的次序。] #link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Operational.lean#L55")[四条读数的一致性]由#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalStation.lean#L113")[站点极限]、#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Tonelli.lean#L155")[加权积分]和#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Tonelli.lean#L208")[尺度极限]组成。有限质量与无界质量分别在第 14.2 节和第 15.1 节证明。至此只需逐个研究单个时刻，尚未比较不同时刻的能量。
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

当 $M = 0$，整个剖面恒为零。乘回常数，得到 $lim s D_O = 2 sqrt(2) pi^2 G M \/ 3$。见#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Finite.lean#L191")[误差消失]、#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Finite.lean#L39")[核积分]与#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Finite.lean#L119")[参考极限]。

== 14.3　为何可以只测总量
在有限质量分支，由 $A gt.eq 0$、$q gt.eq q_(*)$ 和第 14.1 节可知 $A$ 对固有体积可积。逐点 $s^(- 2) Phi \( s^2 A \) arrow.r 0$，且由 $A \/ 2$ 支配，故 $s D_S \( s \) arrow.r 0$。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Finite.lean#L164")[称分量消失]使总量与序分量的大尺度系数相同。若 $M$ 无界，只要证明 $s D_O \( s \) arrow.r oo$，加上非负称分量就保留这个极限。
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

#strong[形式化细节。] Lean 让 $T$ 随 $k$ 一起增大，无须估计最后一次过阈值的精确位置。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Unbounded.lean#L78")[最后一个交点]与#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Unbounded.lean#L127")[积分下界]在有限区间上证明，#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Unbounded.lean#L152")[发散定理]用扩充非负积分取极限。这避免把不可积实函数的默认积分值误读为物理读数。
]

#pagebreak()

// 15.2　有限性、非零读数与空间分布
#sheet(13.1pt,13.7pt,21.6pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 15.2　有限性、非零读数与空间分布
]
由 $q_(*) < q lt.eq 1$ 和定理 4，不用任何外部边界条件即得

#numberedeq("25")[$ M < oo quad arrow.l.r.double quad integral_0^oo D_S \( s \) thin d s < oo quad arrow.l.r.double quad D_O \( s \) = O \( s^(- 1) \) quad \( s arrow.r oo \) . $]

由总量版本的式（24），上式也等价于 $D \( s \) = O \( s^(- 1) \)$。记这一尾部条件为 $cal(B) \( D \)$，即存在 $s_0 > 0$ 和有限的 $b$，对所有 $s gt.eq s_0$ 有 $s D \( s \) lt.eq b$。极限有限则最终有界，反之，若质量无界，第 15.1 节已证明放大后的读数趋于正无穷。见#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Operational.lean#L70")[有限性判据]。

#strong[不同尺度之间的约束。] 对 $0 < s lt.eq t$，由式（3）的单点关系先逐点比较，再对两个通道积分，得

$ s^3 D \( s \) lt.eq t^3 D \( t \) \, #h(2em) s D \( t \) lt.eq t D \( s \) . $

第一式来自 $Phi$ 在非负轴上单调。第二式来自 $Phi \( v \) \/ v^2 = 1 \/ \( 1 + v^2 \)$ 递减，$v = 0$ 时直接核对。一处读数为零则所有正尺度读数为零。由式（20）和非负连续密度，若某处 $epsilon.alt > 0$，则某个区间的 $A > 0$，故每个尺度都有正读数。反之，若处处 $epsilon.alt = 0$，规则中心给出 $m = 0$，式（21）使 $A = B = 0$。从而对任意指定 $s_(*) > 0$，

$ D \( s_(*) \) eq.not 0 med arrow.l.r.double med E > 0 med arrow.l.r.double med exists thin xi > 0 \, med epsilon.alt \( xi \) > 0 . $

右侧只判正号，容许无穷。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/AcrossScales.lean#L50")[跨尺度约束]与#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/ConservationTheorem.lean#L29")[可见性]均针对总量。

#strong[体积分布检验。] 令 $V \( b \) = "Vol" { x : B \( x \) > b }$，$z = s^(- 2)$。分层积分得

$ z / 2 V \( z \) lt.eq s D_O \( s \) = integral_0^oo frac(2 z t thin V \( z t \), \( 1 + t^2 \)^2) thin d t . $

若 $J_O < oo$，则 $b^(3 \/ 2) V \( b \) lt.eq J_O \/ kappa$ 控制大阈值端。若小阈值端的 $b V \( b \)$ 有界，就有全轴上界 $b V \( b \) lt.eq C$。代入右端，所得上界为 $C pi \/ 2$。反向用左端。故此时能量有限等价于 $limsup_(b arrow.b 0) b V \( b \) < oo$。见#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Superlevel.lean#L50")[超水平集判据]。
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

首末两个等号各自在一个时刻成立。中间等号只比较同一单位下两条曲率响应之和。无需每个分量分别守恒，也没有交换时间导数与无穷极限。实际上每个 $t$ 只需在充分大的尺度上与基准相同。见#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/ConservedSignal.lean#L68")[原始平方范数证明]。

由第 15.2 节，基准有界条件等价于 $E_(t_0) < oo$。由第 13.2 节，仪器报告的实数必等于该值，且至少有一套仪器存在。非零判据给出正性。第 12.3 节保证此时两个积分皆有限，从而在每个时刻有

$ M = E_(upright(p r o p) \, t) - B_(upright(b i n d) \, t) = integral_(Sigma_t) epsilon.alt_t thin d V_t - integral_(Sigma_t) \( 1 - q_t \) epsilon.alt_t thin d V_t . $

受守恒律约束的是扣除结合能后的总读数。上述推理并未要求物质固有能量与结合能分别守恒。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L58")[度规总定理]同时给出扩充与实数结论。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteEnergy.lean#L66")[有限能量恒等式]确保减法有意义。

#strong[空间固定如何提供前提。] 在共同固有距离坐标中，固定 $r_t^2 = r_(t_0)^2$。正半径给出 $r_t = r_(t_0)$，导数唯一性给出 $q_t = q_(t_0)$。式（17）、（18）的空间曲率和体积均固定，故 $D_t = D_(t_0)$。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L35")[静态推论]到此为止，未使用能量相等或钟速平稳。在固定空间的特殊情形下，式（20）也会直接固定球内质量。尺度推导的额外内容，是用可观测的总曲线辨认同一个量，并把守恒条件放宽到第 15.5 节的稀疏尺度。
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

直接代回自由运动和平行移动方程，得到整圈记录。只要 $E > 0$，质量单调性就保证所有充分大半径处都有这样的记录。见#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/OrbitReadings.lean#L34")[联络不变]、#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/OrbitReadings.lean#L68")[轨道构造]与#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinLimit.lean#L45")[无穷远记录存在性]。

对每个 $M > 0$，于是有 $cal(G) \( M \) arrow.l.r.double forall t \, med cal(R)_t \( M \)$。右推左用到刚证明的非空性。左推右由同一组实际记录的极限唯一性和第 15.3 节得到。故

$ \( exists ! thin M > 0 \, med cal(G) \( M \) \) med arrow.l.r.double med cal(B) \( D_(t_0) \) med and med D_(t_0) \( s_(*) \) eq.not 0 . $

若尾部界失败，记录存在且全部发散。平直真空没有正向完整自由圆轨道。以上两种情形都不能报告正实数。见#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinLimit.lean#L90")[整圈陀螺定理]。

#strong[坐标时实现。] 对实时间与连续归一的中心钟，第 12.2 节给出相同的 $N \( xi \)$。从任一起点 $t_i$ 可取 $t \( tau \) = t_i + Gamma tau \/ N \( xi \)$，严格递增。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/TimedOrbit.lean#L93")[坐标时定理]单独验证了该实现。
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

Lean 分别核验了#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L98")[采样守恒]、#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L36")[有限性]、#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L78")[稳定性]、#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L155")[误差极限]和#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L185")[等号例]。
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

因此 $m \( R \) = o \( R \)$。引力紧致度、轨道速度和每圈进动均趋于零。一般不能进一步推出 $m \( R \) = O \( 1 \)$。时间守恒确保已知的有限信息保持有限，初始读数是否有限仍须检验。见#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Tail.lean#L178")[一致尾界]、#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Compactness.lean#L73")[紧致度衰减]与#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/SignalTails.lean#L75")[逐时推论]。

== 16.2　换用另一种响应函数
若把 $Phi$ 换成可测非负函数 $L$，并有 $L \( v \) lt.eq C min \( v^p \, 1 \)$，其中 $p > 3 \/ 2$，对 $0 < nu < 2 p$ 仍有

$ integral_0^oo s^(3 - nu) D_(j \, L) \( s \) thin frac(d s, s) = 1 / 2 (integral_0^oo L \( v \) v^(- 1 - nu \/ 2) thin d v) integral_Sigma a_j^(nu \/ 2) thin d V_h . $

这里 $D_(j \, L)$ 表示式（18）使用 $L$ 后的结果。换元 $v = s^2 a_j$ 即证。对数尺度积分固定 $nu = 3$，普通尺度积分固定 $nu = 2$。二者在无限体积上对应不同的可积性要求。见#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Detectors.lean#L103")[尺度积分证明]。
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

#strong[用同一仪器检验。] 由式（26）的被积函数界，$sup_(s > 0) D \( s \) lt.eq \( J_S + J_O \) \/ kappa < oo$。然而 $s D \( s \) arrow.r + oo$。将此度规与附录 A.1 的有限度规并列，对任意同一台合格陀螺，两者都能在充分大距离完成整圈，前者所有读数趋于无穷，后者趋于 $a \/ \( 16 G \)$。见#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/MetricExamples.lean#L99")[无界度规]、#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/CompleteSpace.lean#L39")[空间完备性]和#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinExamples.lean#L25")[同一陀螺的两次实验]。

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

这里 $A \( x_j \)$ 表示无量纲半径为 $x_j$ 时的强度。在每个间隙取 $y_j = 9 R_j$，则 $A \( y_j \) = 0$，$a^2 B \( y_j \) = O \( y_j^(- 3) \)$。因此两个局部强度均没有无穷远极限。见#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpikesLimit.lean#L67")[两个子序列]及#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpikesLimit.lean#L83")[逐点极限反例]。

== 17.2　为什么积分尾部仍然变小
每层上 $f'$ 至多为常数乘 $R_j^2$，故两项 $a^2 A$ 和 $a^2 B$ 一致有界。该层固有体积为 $O \( a^3 R_j^2 h_j \) = O \( a^3 d_j \)$。由于 $sum_j d_j = 1$，各层对于两个对数积分的总贡献有限。间隙上的远区积分由 $integral_1^oo x^(- 5 \/ 2) thin d x$ 控制。故#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Spikes.lean#L106")[全尺度信息有限]。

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

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/KillingEquation.lean#L68")[必要分量]由完整的四维 Killing 方程得到，未假定候选场具有球对称性。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/KillingEquation.lean#L98")[直接排除证明]、#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Universe.lean#L30")[全局空间]与#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedMetric.lean#L74")[度规分量方程]分别核验几何与场方程。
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

因 $Y$ 不含时间，$T \( n \, n \) = 3 C_0$，法向与空间之间的交叉分量为零。沿任一单位空间方向，主压力为 $Lambda - 3 C_0 = C_0 \( - 3 + 2 \/ N \)$。这恰好是第 18 节所需的所有应力分量。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Matter.lean#L71")[内部物质方程]和#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Stress.lean#L77")[应力变分]对这一构造分别核验。

== 18.2　与整体标定问题的关系
本例给出一组自洽的约束场和度规。它的作用是检验逻辑相容性。这里没有证明扰动稳定性，也不主张该场就是现实的宇宙物质。

若只关心下一节的总能量唯一性，可以令 $delta = 0$，此时 $N = 1$。改取无约束的拉氏量 $cal(L) = - a^2 C_0 X$，同一映射给出 $epsilon.alt = 3 C_0$、$p = - C_0$。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedCounterexample.lean#L67")[常钟速变体]依然有相同的空间曲率和信息曲线。由此可将两个问题分开检验。一个是空间固定是否强迫时间平移对称性，另一个是已有的仪器标准能否选出唯一的宇宙总计。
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

在式（24）的有序通道表达式上，仅当 $V_(*) < oo$ 时加上 $alpha V_(*)^(1 \/ 3) \/ G$。任取 $alpha > 0$ 都与所有星团仪器及真空零点一致，却给出不同的正有限值 $alpha \( 2 pi^2 \)^(1 \/ 3) a \/ G$。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/CalibrationFreedom.lean#L26")[全曲线相容性]与#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/CalibrationFreedom.lean#L78")[非唯一性证明]说明所列条件不能挑出唯一的 $alpha$。

#graphic("figures/closed.svg")[图 5　从北极到南极，逐球质量、迄今的最大值与累计总变差在赤道后分离。为便于比较，纵轴统一乘以 G/a。]
]

#pagebreak()

// 20　守恒对能量符号和空间收敛的限制
#sheet(12.9pt,13.1pt,20.6pt)[
= 20　守恒对能量符号和空间收敛的限制
== 20.1　不规定物质符号时
取平直真空即有 $A = B = m = 0$，第 13 节的连续标定给出零值。非空的例子可在更广的应力模型中取 $m = - mu f \( r \)$，$mu > 0$，$f$ 光滑非减，在中心附近为零，在某个有限半径外为 1。取 $q^2 = 1 - 2 G m \/ r$，按式（22）第一式确定 $N$。场方程给出

$ epsilon.alt = frac(m', 4 pi r^2) \, #h(2em) p_r = 0 \, #h(2em) p_T = frac(epsilon.alt thin G m, 2 \( r - 2 G m \)) . $

这是无径向能流的光滑各向异性应力解。两种 $J$ 都有限且恒定，式（30）的外部潮汐标定却给出 $- mu$。它违反弱能量条件，不能由圆轨道上的普通粒子实现。排除此例需要对物质作出限制。见#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Boundaries.lean#L45")[平直真空]和#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Sign.lean#L135")[负质量应力解]。

== 20.2　平移不变的非紧系统
取时空度规 $- d t^2 + d z^2 + a^2 d Omega^2$，$z in bb(R)$。三个主截面曲率为 $a^(- 2) \, 0 \, 0$，故 $A = 1 \/ \( 3 a^2 \)$、$B = sqrt(2) \/ \( 3 a^2 \)$。爱因斯坦方程给 $epsilon.alt = C_0$、$p_z = - C_0$、$p_perp = 0$，其中 $C_0 = 1 \/ \( 8 pi G a^2 \)$。以角向恒等映射到单位二球面并取 $cal(L) = - a^2 C_0 X \/ 2$ 可实现此应力。系统空间完备，满足主导能量条件。

因为两个强度都为正常数，式（18）的两条曲线在每个正尺度均为正无穷。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/RoundExamples.lean#L69")[完备圆柱]因此也不允许从几何静止推出信息的空间可积性。

任何由解内在构造并保持平移对称的局部标量都沿 $z$ 为常数。更一般地，设整个空间上的非负测度平移不变。将空间分成 $\[ n \, n + 1 \) times S^2$，$n in bb(Z)$。每块等值，可数可加性使总测度只能为零或无穷。故#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Matter.lean#L119")[这种计量]无法对所有静态系统给出非零有限总值。一般的非局部引力能量无需具有这种可加性。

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

局部性使 $U_k$ 开。任意有限前缀都可续接为质量超过 $k$ 的有限支集标准体。由正确性，该延拓属于 $U_k$，所以 $U_k$ 稠密。由贝尔纲定理，所有 $U_k$ 有共同元素。选取越来越晚的达标步骤，便得到趋于正无穷的子序列。见#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalData.lean#L125")[标准体续接]、#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteObserver.lean#L73")[对角选择]及#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteObserver.lean#L87")[命题 6 的证明]。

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

与简单谱的 $D$ 对易迫使矩阵为对角形。再要求与 $P_(+)$ 对易，由于其所有条目都等于 $1 \/ d$，各对角元必须相等。故每个 $K_a^dagger K_b$ 都是标量矩阵。选一个非零 $K_a$，则 $K_a^dagger K_a = lambda I$ 且 $lambda > 0$，除以 $sqrt(lambda)$ 得幺正矩阵。其余 $K_b$ 都是它的标量倍数，保迹性给出同一幺正共轭。见#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L101")[式（32）]、#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L124")[交织关系]和#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L158")[对易子代数证明]。

== 21.5　形式证明与物理解读的边界
量子证明从算子和希尔伯特基条件或有限复矩阵开始。对有限通道，Lean 从线性、完全正性及保迹性出发，将通道作用于未归一化最大纠缠态的一侧，分解得到的正矩阵并#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L63")[构造 Kraus 表示]。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Quantum/ExtensionProof.lean#L72")[等距扩张证明]与#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L751")[矩阵证明]给出两条可追查的推导。稳定性部分包含有限辅助系统上的迹范数估计和对辅助维数取上确界的步骤。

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

#strong[重建。] 设 $I$ 收集任意多个守恒标签，$L$ 为当前系统尺度。存在单值关系 $E = F \( I \, L \)$ 的充要条件，是任意两个具有相同输入的事件都有相同的目标读数。这个#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L93")[因子分解判据]不指定哪一个能量实验才正确。第 30 节在同一条宇宙历史中检验这个条件。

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

总是猜零时损失为一。测量后的#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Prediction/States.lean#L39")[平均平方损失]为

$ 1 - J \( A \) = 1 / 2 omega_(+) \( \( 1 - A \)^2 \) + 1 / 2 omega_(-) \( \( 1 + A \)^2 \) gt.eq 0 . $

所以 $J$ 是损失减少量。实验可在独立样本上估计各项。对不对易的读数，可用不同副本估计交叉矩 $B \( C \, A \) = mu \( C A + A C \) \/ 2$，也可对 $Q \( C + A \)$ 作极化。

具体地，$2 B \( C \, A \) = Q \( C + A \) - Q \( C \) - Q \( A \)$。因此剩余增益的实验只需分别估计三个二阶矩和一个标签均值。它不要求给不可交换的两个读数在同一次试验中同时赋值。

== 23.1　两项独立的优化
取全部容许读数构成的加法群 $cal(A)$。选定一组有物理意义的变换，记它们共同保持不变的读数为子群 $V$。对称结构信息是使用这些读数的最佳增益。有序结构信息考察扣除对称预测后还可检出的信号。两项定义为

#numberedeq("34")[$ S_V = sup_(C in V) J \( C \) \, quad O_V = inf_(C in V) sup_(A in cal(A)) { 2 \[ L \( A \) - B \( C \, A \) \] - Q \( A \) } . $]

外层拟合先选一个对称模板，内层检验剩余信号。这个#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L70")[残差实验]不需要事先知道总量。“序”在这里指对称模板无法预测的结构，可能来自有方向的排列或相位相干。它与热力学熵的大小没有一般的单调关系。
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

固定 $C$ 后，平移使全体读数一一对应。故内层最优值加上 $J \( C \)$ 等于 $I$。再对模板取下确界即得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L113")[分解等式]。允许剩余预测者选零保证第二项非负。这里没有先定义某一项为总量减去另一项，也没有用到最优值的存在。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L115")[取值范围]因而适用于有零方向的二次型。

== 23.3　提高分辨率有何代价
若分辨率提高后允许的读数从 $V$ 扩大到 $W$，把式（34）的内层搜索限制在 $W$，所得增益记作 $Delta \( V \, W \)$。同一平移证明给出

#numberedeq("35")[$ S_W = S_V + Delta \( V \, W \) \, quad O_V = O_W + Delta \( V \, W \) \, quad Delta \( V \, W \) gt.eq 0 . $]

因此对 $U subset.eq V subset.eq W$ 有 $Delta \( U \, W \) = Delta \( U \, V \) + Delta \( V \, W \)$。这是可用实验逐级细化时的#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L127")[跨尺度约束]。任何有限条嵌套链上的增量和都不超过一。链上的上界不约束远处空间究竟有多少体积，也不能把两个任意波长的仪器视为嵌套。第 27 节另行处理空间积分。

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

全空间稠密性给出 $I = norm(d)^2$。在对称类上，正交分解把第一项的最优值化为逼近投影的距离问题。再用定理 7 得到第二项。Lean 的#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Prediction/Projection.lean#L82")[表示定理]从给定的稠密实现和连续线性泛函出发。构造商空间所用的有界性论证见上段。一般优化定理不需要这些额外数据。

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

#strong[证明。] 直接代入式（33）可知模拟所得的增益至少等于原增益。取上确界，得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L136")[处理不等式]。对反向模拟重复计算，再用定理 7 即得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L145")[守恒]。两次模拟不必互为逆函数。证明也没有预设结构向量的范数不变。

== 24.1　只有一个方向可模拟时
对每个候选读数有#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L152")[精确损失分解]

$ I_P - J_Q \( b \) = \[ I_P - J_P \( f \( b \) \) \] + \[ q_Q \( b \) - q_P \( f \( b \) \) \] . $

右端两项分别是模拟读数偏离早期最优值的损失和模拟可消去的额外二阶矩，均非负。守恒当且仅当对每个 $epsilon.alt > 0$ 都能找到同一个读数，使两项同时小于 $epsilon.alt$。必要性由逼近晚期上确界得到。反过来，两项之和可任意小，故晚期上确界至少等于早期上确界。这个#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Prediction/Optimum.lean#L45")[等号判据]也适用于最优测量只在极限中出现的情形。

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
#strong[量子系统。] 设晚期观测向早期的拉回 $alpha$ 是保持单位元的星代数同构，两种态按 $omega_(plus.minus \, t) = omega_(plus.minus \, 0) compose alpha$ 演化。自伴读数的平方满足 $alpha \( A^2 \) = alpha \( A \)^2$，故标签均值和二阶矩都由拉回得到。用逆同构反向模拟即得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Prediction/States.lean#L86")[守恒]。特别地 $alpha \( A \) = U^dagger A U$ 对任一幺正算符成立。这里每两个时刻可用不同的算符，无须一个只依赖时间差的群。证明不限制希尔伯特空间维数，作用对象为有界观测构成的代数。

#strong[经典引力。] 取经规范等价识别的物理解空间 $cal(H)$，制备是其上的两种概率测度。完整数据包含空间度规、外曲率、物质数据和描述中实际保留的引力自由度。对两个时刻，若到数据空间的求值映射 $e_t : cal(H) arrow.r X_t$ 都是可测等价，则任一有界可测读数沿 $e_t$ 拉回。推前积分公式同时适用于该读数及其平方。因此两时刻的称序和都等于解空间上的同一个最优值。

用任一制备测度 $nu$ 和有界可测读数 $A$ 表示，所用等式为

$ integral_(X_t) A^k thin d \( e_t \)_(*) nu = integral_(cal(H)) \( A compose e_t \)^k thin d nu \, #h(2em) k = 1 \, 2 . $

用逆映射合成又可把任一解空间上的读数写成当前读数。两个方向各自给出定理 8 中的一条不等式。

这一#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Prediction/Histories.lean#L22")[历史空间定理]对紧致和非紧致切片采用相同证明。概率归一化发生在制备空间，无须把空间体积归一化。物理解释需要相应的良定初值问题及可测结构。广义相对论的最大整体双曲发展理论为这种比较提供了背景 \[27\]。本文没有在 Lean 中证明爱因斯坦方程的整体适定性。

#strong[联合实验。] 若经典记录按双射搬运，各记录对应的量子读数再按不同幺正算符变换，可在算符值函数代数上直接应用#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Prediction/Joint.lean#L33")[同一证明]。两种制备都可含关联。这一例子没有规定一般量子引力的动力学。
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

对于任意记录映射 $r$，上述总量对所有点对都保持，当且仅当 $r$ 是单射。若两点合并，取这两点就能观察到单位损失。若映射为单射，点对是否相同不会改变。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Prediction/Histories.lean#L79")[Lean 证明]对任意集合上的实函数成立。在一般概率空间中，仅有集合意义的单射不保证逆映射可测。

量化“所有制备”至关重要。一台记录器可以合并第三、第四个事件，同时完整保留前两个事件。检测前一对事件的实验暴露损失，检测后一对的实验则完全看不到损失。某一个实验通过守恒检验，无从保证记录器没有遗漏其他自由度。

== 24.4　为何要给出参照
若一个仅依赖单点的量在所有双射下不变，交换任意两点便知它为#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Prediction/Histories.lean#L94")[常数]。这个命题量化的是全部双射。给定引力理论的可实现演化可能小得多，因而仍可有非平凡的其他守恒量。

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

这里的优化覆盖全部自伴矩阵。故允许非对角读数不会给出更大增益。把最优读数代回再旋转回原基，即得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Prediction/Spectrum.lean#L105")[谱公式]。任意加法子群给出的两项#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Prediction/ThreeStates.lean#L49")[相加]都等于式（37）。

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

由于 $f'_tau \( y \) = 1 \/ 2 - 2 tau^2 \/ \( y + tau \)^2$ 随 $y$ 递增，分部求和给出 $sum_i f'_tau \( z_i \) \( p_i - z_i \) gt.eq 0$。若两端的增益相同，式（38）右边逐项为零，因而#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Prediction/Rigidity.lean#L36")[两谱相等]。

为写明非负性的来源，置 $h_j = sum_(i = 1)^j \( p_i - z_i \)$。主序给出 $h_d = 0$ 且其余部分和非负。于是

$ sum_i f'_tau \( z_i \) \( p_i - z_i \) = sum_(j = 1)^(d - 1) h_j [f'_tau \( z_j \) - f'_tau \( z_(j + 1) \)] . $

右边每一项均非负。即使输出有重根，式（38）的正系数仍迫使各本征值逐项相等。

三个输入遂都保持纯度。第 5 节的#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L262")[纯度判据]给出同一个幺正共轭。反过来，幺正共轭保持所有谱，结论由式（37）得到。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Prediction/ThreeStates.lean#L28")[完整证明]使用严格等式。第 7 至 9 节的误差界针对另一统计量，不能直接移用。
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

这个#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Prediction/Levels.lean#L53")[障碍]适用于在所有幺正共轭下不变的任意态标签，包括任意多个这类标签构成的数组。该交换矩阵在此仅用来证明两个输入属于同一轨道。实验没有主张它由 $H$ 产生，也没有证明某个既定孤立系统的能量随时间改变。能量算符与态的相对取向，是单独的态谱无法记录的物理资料。

== 25.4　一个不可交换的复矩阵算例
取两个密度矩阵

$ P = 1 / 4 mat(delim: "(", 3, 1; 1, 1) \, #h(2em) Q_0 = 1 / 5 mat(delim: "(", 2, i; - i, 3) . $

令 $mu = \( P + Q_0 \) \/ 2 \, med Delta = \( P - Q_0 \) \/ 2$。解 $mu A + A mu = 2 Delta$ 得

$ A = 1 / 350 mat(delim: "(", 97, 95 - 64 i; 95 + 64 i, - 157) . $

用同一#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Prediction/Optimum.lean#L11")[平方差恒等式]得到最优增益 $81 \/ 350$。附录 C 的符号程序另行核对了这个具体矩阵、最优值和一次同时旋转。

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

这组#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Prediction/Analyzer.lean#L72")[读数]给出可检验的转换。保持判读规则，同时将两种制备的通路#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Prediction/Analyzer.lean#L104")[交换]，称与序恰好互换，总量不变。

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

因而#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Prediction/Calibration.lean#L66")[只读总量]能恢复和。若分开读取两项，式（39）还给出 $x = 2 S \/ \( 1 - 2 i \)$ 和 $y = 2 O \/ \( 1 - 2 i \)$。若只关心第一个输入，可以关闭第二路的对比度。在此情况下，任一与原实验能双向模拟的记录均可#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Prediction/Calibration.lean#L77")[恢复]原输入。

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

第一式是#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionEnergy.lean#L55")[非负积分恒等式]，因为 $4 pi r_t^2 d xi$ 正是壳层体积。第二式是定理 4。标定先由局部轨道、自旋和法向场方程得到，读数含有结合修正。逐点称序守恒给出所有 $D_t \( s \)$ 相同，故极限相同。这个#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionEnergy.lean#L110")[推理]在扩充非负实数上成立。

为看清引力项的符号，将 $q = d r \/ d xi$ 和壳层能量密度 $epsilon.alt$ 代回式（20）。在有限情形，逐壳积分给出

$ E_t = integral q thin epsilon.alt thin d V_h = integral epsilon.alt thin d V_h - integral \( 1 - q \) epsilon.alt thin d V_h . $

末项为结合修正。由 $q^2 > 2 \/ 3$ 及 $q > 0$，左端有限时两项都有限。若能量无界，则保留非负积分的加法形式，避免无穷大相减。

== 27.1　静态何时足够
在共同的径向标记下，若所有方向的长度固定，则 $r_t^2 = r_0^2$。离开中心半径为正，相邻球上的半径函数及其一、二阶导数均相同。因此两个空间截面曲率相同，实验可用恒等映射双向模拟。先由定理 8 得称序守恒，再用式（41）。这条#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionEnergy.lean#L124")[完整证明]没有规定钟速必须相同。第 12 节的正则中心、零径压和物质条件仍不可省略。
]

#pagebreak()

// 27.2　有限、严格为正与唯一的区别
#sheet(13.52pt,14.61pt,22.6pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 27.2　有限、严格为正与唯一的区别
]
对第 27 节的实验，定理 10 先给出一个共同极限。要有唯一的有限实数报告，充要条件是 $s D_0 \( s \)$ 在充分大的尺度上有共同有限上界。给定这一条件后，报告严格为正当且仅当任选一个固定尺度 $s_(*) > 0$ 有 $D_0 \( s_(*) \) eq.not 0$。这些都是对原始数据可独立检验的判据，见第 15 节。

#strong[有限且有结合修正。] 对尺度为 $a > 0$ 的普卢默型剖面，仪器在所有时刻给出唯一报告 $a \/ \( 16 G \)$，且结合项严格为正。第 13 节的标定与预测实验在同一份#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionExamples.lean#L29")[度规数据]上满足

$ E_(upright(p r o p)) - B_(upright(b i n d)) = a \/ \( 16 G \) . $

#strong[有界读数仍可发散。] 第 17 节的正密度非紧星团满足 $0 lt.eq I_(t \, xi \, s) < 1 \/ 2$。甚至存在一个有限常数，约束全部时刻和尺度上的 $D_t \( s \)$。但质量随半径无界增长，故 $s D_t \( s \)$ 的极限无穷大。这是对新定义的#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionExamples.lean#L40")[直接反例]。把局部量压到有限区间并没有改变体积权重。

具体地，在式（28）的记号下，

$ frac(G m \( r \), r) = frac(lambda Z, L) arrow.r 0 \, #h(2em) frac(G m \( r \), a) = frac(lambda x Z, L) arrow.r oo . $

相对半径的质量下降和累计质量增加能够同时发生。第一项小，并不提供对第二项的一致上界。

#strong[零点与闭合延拓。] 当两个输入为零时，预测增益为#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionExamples.lean#L53")[零]，与平直空区的标定相容。对第 18 节的闭合几何，即使通过式（40）恢复了全部原始局部响应，第 19 节的两个不同正值延拓仍#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionExamples.lean#L59")[同时可行]。没有外端的空间需要说明采用哪一种全切片规则。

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

第一式由式（40）直接得到。第二式只用度规的对称双线性。于是对任意两个正定度规 $h \, k$ 有#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Directions.lean#L61")[充要条件]

$ \( forall v \, w \, med I_h \( v \, w \) = I_k \( v \, w \) \) quad arrow.l.r.double quad h = k . $

这精确对应于每一方向都不扩张也不缩小。仅保持体积不够。例如三条正交边按 $2 \, 1 \/ 2 \, 1$ 的比率变形，体积不变，第一条边的长度平方变为原来的四倍。

在三维只需取一组基 $e_1 \, e_2 \, e_3$ 以及三个两两之和。前者给出度规矩阵的三个对角元。后者各自减去对应的两个对角元再除以二，依次给出三个非对角元。这六个设置允许在每个点用同一规则检验各向异性的变化。

== 28.1　全体读数的物理含义
在上述约定下，每个只依赖完整空间度规和固定标记的单值#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Directions.lean#L77")[泛函]都随这族总增益保持不变。此处使用了一整族读数，每个点都允许改变方向。把它们加成一个空间积分，可能失去极化所需的资料。

对重测实验，这族守恒和空间静止等价。它可以传递有关静态的已知事实，不能再充当独立证明空间静止的动力学原理。对存储实验，则先恢复参考度规，再借助独立测得的线性形变 $B$ 得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Directions.lean#L85")[变形后的读数] $h \( B v \, B w \)$。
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

若邻域各点的方向实验总量都保持不变，则 $J \, B$ 不变，故 $T = 0$，$H$ 不变。即使钟速依赖时间和位置，仍有#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Surface.lean#L114")[逐面守恒]。于是对整族质量采用同一固定汇总函数，所得读数也#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/SurfaceScale.lean#L35")[保持不变]。

不要求静止时，写 $R_t \, C_t$ 为两个几何量，在 $R_u > 0$ 时直接#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Surface.lean#L85")[相减]，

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

比较两时刻，形状积分抵消，得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/SurfaceMotion.lean#L60")[式（44）]。此处没有对形状积分作小量展开。

例如，由 $A_0 = 4 pi R_0^2$ 可把两部分分别写成

$ integral T_t^2 thin d A_t = 16 pi R_0^2 v_t^2 \, #h(2em) integral H_t^2 thin d A_t = integral H_0^2 thin d A_0 . $

第一项保留速度平方，第二项中平均曲率平方的伸缩与面积的伸缩精确抵消。

== 28.4　外端极限
若沿同一曲面族 $R_0 arrow.r oo$ 且 $M_u$ 有有限极限，则 $M_t$ 有有限极限的#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/SurfaceScale.lean#L118")[充要条件]为 $v_t^2 = v_u^2$。此时两个极限按尺度之比变化。否则右边随半径的三次方无界增长。这个条件检验第二个极限能否存在，不能保证第一个极限存在。对有限曲面，速度项无须消失。
]

#pagebreak()

// 28.5　非均匀伸缩下的球面读数
#sheet(13.52pt,14.71pt,22.6pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 28.5　非均匀伸缩下的球面读数
]
用无量纲随动标记 $x$，把参考面积半径和径向宽度记作 $R_0 \( x \) \, X_0 \( x \)$。记录两组实验，输入分别为 $\( R_0 \, X_0 \) \/ ell$ 和 $\( R_0 \, 2 X_0 \) \/ ell$。设两组记录均可与原实验双向模拟。将保存的两个总量用式（40）反解为 $d_1 \, d_2$，则

$ R_0 = ell \( 2 d_1 - d_2 \) \, #h(2em) X_0 = ell \( d_2 - d_1 \) . $

在邻域中恢复函数即可恢复其导数。只用第一种设置，长度对 $\( 1 \, 2 \)$ 和 $\( 2 \, 1 \)$ 无法#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Rods.lean#L70")[区分]。

给定测得的切向和径向伸缩 $lambda \, beta > 0$ 及钟速 $N > 0$。令 $R = lambda R_0 \, med X = beta X_0$，并取 $U = R_0 partial_t lambda \/ N \, med Q = partial_x \( lambda R_0 \) \/ X$。由球面对称下的式（43），$m = R \( 1 + U^2 - Q^2 \) \/ \( 2 G \)$。在同一标记处相减，

#numberedeq("45")[$ m_t - lambda_t / lambda_u m_u = frac(R_t, 2 G) (U_t^2 - U_u^2 + Q_u^2 - Q_t^2) . $]

这条#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Deformation.lean#L94")[重建式]区分了速度和径向梯度。若外端 $m_u arrow.r M$、$lambda_t \/ lambda_u arrow.r b$ 均有限，则 $m_t arrow.r E$ 当且仅当右边趋于 $E - b M$。这个#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Deformation.lean#L115")[判据]也允许两项修正相互抵消。

为明确形变测量的负担，代入两个读数后有

$ Q = frac(\( partial_x lambda \) \( 2 d_1 - d_2 \) + lambda \( 2 partial_x d_1 - partial_x d_2 \), beta \( d_2 - d_1 \)) . $

这要求标记和刻度在邻域内一致，且参考径向宽度非零。仅有单个球上的两个数，无从得到这里的空间导数。

当两种伸缩恒等于一时，速度项为零，梯度固定。逐球读数及其任意固定的#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Deformation.lean#L140")[整体函数]遂保持不变。
]

#pagebreak()

// 29　无外端的闭合系统
#sheet(13.35pt,13.66pt,21.37pt)[
= 29　无外端的闭合系统
取正的二阶光滑尺度因子 $a \( t \)$，用随动固有时间定义 $v = dot(a)$。考虑整个三维球面上的时空

$ d s^2 = - d t^2 + a^2 \( t \) \( d chi^2 + sin^2 chi thin d Omega^2 \) \, #h(2em) 0 lt.eq chi lt.eq pi . $

随动球的面积半径为 $R = a sin chi$，法向速度为 $v sin chi$，单位径向导数为 $cos chi$。式（45）所用的球质量和爱因斯坦方程的法向分量给出

#numberedeq("46")[$ m \( t \, chi \) = M \( t \) sin^3 chi = frac(4 pi, 3) R^3 rho \, #h(2em) M \( t \) = frac(a \( 1 + v^2 \), 2 G) . $]

这里 $M$ 是赤道质量，也是这族球的#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/ProperRound.lean#L59")[最大质量]。它含有空间曲率和运动两项。球的有效体积 $4 pi R^3 \/ 3$ 与弯曲空间内半球的固有体积不同，必须说明全空间如何计量。

== 29.1　给两个半球同样的权重
从两极各自向赤道累加质量变化，得到全切片的无向总变差

$ E_(upright(v a r)) = integral_0^pi \| partial_chi m \| thin d chi = 2 M . $

因 $partial_chi m = 3 M sin^2 chi cos chi$，前半段上升，后半段下降。分段积分得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedVariation.lean#L64")[上式]。有向变化从零又回到零，故其积分为#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedVariation.lean#L81")[零]。

若要求各单调半球按峰值减极点值计量，且两半球可加，则整个读数#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedVariation.lean#L73")[唯一]为两倍峰值。这个唯一性取决于给定的两个计量规则。闭合几何本身没有规定必须采用它们。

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

第二式的系数由度规的#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Redshift.lean#L29")[联络]给出。用乘积求导，两项正好抵消，得到

#numberedeq("47")[$ frac(d, d t) [a^2 \( epsilon^2 - m_(*)^2 \)] = 0 \, #h(2em) epsilon \( t \) = sqrt(m_(*)^2 + k^2 \/ a_t^2) \, quad k = a_r \| bold(p)_r \| . $]

参考时刻记为 $r$。这里的#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Redshift.lean#L59")[红移]允许每个粒子的能量发生变化。只使用了自由运动的局部方程和能量为正的质量壳分支。

具体的零导数为

$ 2 a v \( epsilon^2 - m_(*)^2 \) + 2 a^2 epsilon dot(epsilon) = 2 a v \| bold(p) \|^2 - 2 a v \| bold(p) \|^2 . $

在参考时刻计算常量即可选定式（47）的非负根。动量为零的有质量粒子也包含在推导中，全程没有除以动量。

== 29.3　记录物质的占据数
将粒子按静质量和参考动量分组。令 $N_i \( t \)$ 为第 $i$ 组的非负总权重。用 $cal(P) \( N_i \( t \) \, 0 \)$ 测其总增益 $I_(i \, t)$。若两时刻的粒子能逐个配对，且每个粒子的统计权重不变，有限和换序给出相同的输入，故实验#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/KineticGas.lean#L54")[等价]，定理 8 适用。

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

#strong[证明。] 由称序守恒和式（40），晚期权重由早期总增益反解。式（47）给出各组能量。代入式（46），球的有效体积除以全空间体积给出系数。逐项平方比较得到伸缩界。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/GasFromTracks.lean#L43")[完整推导]只用两时刻的场约束和其间的自由运动。

令 $b = a_r \/ a_t$。单粒子的上下界分别来自

$ epsilon_r^2 - epsilon_t^2 = \( 1 - b^2 \) k^2 \/ a_r^2 \, #h(2em) epsilon_t^2 - b^2 epsilon_r^2 = \( 1 - b^2 \) m_(*)^2 . $

两个右端都非负。先取正根，再乘各组非负权重求和，可避免把混合谱当成单一幂律。

#graphic("figures/kinetic.svg")[图 7　横轴为尺度比，纵轴为质量比。零动量尘埃和无质量粒子分别达到上下界。中间一条曲线取参考动量等于静质量。]

两个界均可#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/GasFromTracks.lean#L63")[取到]。全切片的 $E_(upright(v a r))$ 同样满足#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedVariation.lean#L86")[这对界]。固定尺度给出相同质量。这是对满足假设的两个事件的结论，并未断言单靠上述粒子就能维持一个永恒静止的闭合宇宙。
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

这些#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScalarCycle.lean#L42")[一致估计]在所有实时间上成立。每个空间切片都是三球面，内禀距离是单位球面大圆距离的 $a \( t \)$ 倍。它#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/ObservedCycle.lean#L24")[紧致、完备且无边界]。极坐标中的两极是规则点。这里的完备性指切片的内禀距离。没有把它替换成四维测地线完备性的断言。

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

由 $a \| w \| lt.eq \( 67 \/ 64 \) \( 13 \/ 64 \) < 1$，可知 $\| 1 + v^2 + 2 a w \| < 3 \( 1 + v^2 \)$，故 $rho > \| p \|$。因此严格主能量条件#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScalarCycle.lean#L58")[处处成立]。

参照标量场重建方法 \[30\]，用场变量 $z$ 定义两个固定函数

$ K \( z \) = rho \( z \) + p \( z \) \, #h(2em) V \( z \) = frac(rho \( z \) - p \( z \), 2) . $

两个函数均严格为正。取物质拉格朗日密度的标量部分为

$ cal(L) = - 1 / 2 K \( phi \) g^(a b) partial_a phi partial_b phi - V \( phi \) . $

对解 $phi = t$，密度和压力分别为 $K \/ 2 + V$ 与 $K \/ 2 - V$。场方程化为

$ 3 v K \/ a + K' \/ 2 + V' = 0 . $

代入式（50）求导，含加速度的两项和其余项分别抵消。这一#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScalarCycle.lean#L80")[直接检验]没有调用全局能量守恒。两个系数只取决于场值。度规与物质的#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScalarCycle.lean#L113")[联立方程]在规则坐标域内成立，在两极按光滑性延拓。

事实上 $K' \/ 2 + V' = rho'$，而

$ rho' = frac(3 v, 4 pi G a^3) [a w - \( 1 + v^2 \)] \, #h(2em) K = frac(1 + v^2 - a w, 4 pi G a^2) . $

两式直接给出抵消，包括 $v = 0$ 的转折时刻。

球上的压力功 $dot(m) = - 4 pi p R^2 dot(R)$ 可由度规和局部场方程#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/ProperRound.lean#L75")[导出]。它允许球质量在没有外界交换时变化。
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

这项#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Return.lean#L43")[差值]可以用附录 D.4 的局部观测#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Return.lean#L32")[恢复]，不依赖远处散射或外端通量。对覆盖两个半球的规则，$E_(upright(v a r)) \( pi \) - E_(upright(v a r)) \( 0 \) = 1 \/ \( 128 G \)$，差值也#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedVariation.lean#L104")[严格为正]。

图中两条曲线取自解析式。等尺度和质量差的证明使用精确三角函数值，与绘图采样及数值容差无关。
]

#pagebreak()

// 30.4　改变守恒定义也无法区分这两个事件
#sheet(13.52pt,14.9pt,22.6pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 30.4　改变守恒定义也无法区分这两个事件
]
#statement[#strong[定理 13（同一历史的不可重建性）]　令 $I$ 在同一历史上为常量，值域为任意集合。令 $L$ 是当前内禀几何和膨胀符号的任意单值函数。不存在一个对式（49）的所有时刻都给出 $M = F \( I \, L \)$ 的函数。这个结论也适用于 $E_(upright(v a r))$。]

#strong[证明。] 整条历史上守恒的任何量在这两个时刻必有相同的值。由式（51），几何和符号相同，质量却不同，直接违反第 22 节的因子分解判据。这个#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/ObservedCycle.lean#L50")[反例]对任意多个守恒量组成的记录也成立。不论估计函数怎样选，两次误差绝对值中至少一个达到

$ 1 / 2 \| M \( pi \) - M \( 0 \) \| = 1 \/ \( 512 G \) . $

用 $c$ 表示这个共同估计值。三角不等式给出

$ \| M \( pi \) - M \( 0 \) \| lt.eq \| M \( pi \) - c \| + \| M \( 0 \) - c \| lt.eq 2 max_(t in { 0 \, pi }) \| M \( t \) - c \| . $

取两质量的中点即达到这个#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Return.lean#L73")[最优下界]。这也是第 24.3 节的实际应用。以完整事件为输入，点对总增益为一。只保留上述资料，两个事件被合并，总增益#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/ObservedCycle.lean#L35")[降为零]。

== 30.5　结论覆盖哪些全切片规则
令 $f \( chi \) = sin^3 chi$。只要在单位尺度下有 $H \( 1 \, c f \) = c H \( 1 \, f \)$ 对一切 $c > 0$ 成立，且 $H \( 1 \, f \) eq.not 0$，则规则 $H \( a \, m \)$ 对式（51）的两个事件给出不同答案。这个#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Return.lean#L100")[结论]只需沿一条射线齐次。

加入独立测得的 $v^2$，式（46）立即#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Return.lean#L114")[恢复]质量。反例没有排除含变化率、物态方程、历史信息或其他计量定义的关系。它排除了仅靠重新命名或增加守恒标签来补回当前运动状态的做法。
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

#strong[推导。] 在该标架下，径向爱因斯坦张量分量为 $2 cal(R)_(theta 00 theta) - cal(R)_(theta phi.alt phi.alt theta)$。乘以 $r^3 \/ \( 2 G \)$ 并用 $G_(hat(r) hat(r)) = 8 pi G p_r$ 即得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/TidalChoice.lean#L26")[压力项]。

所以两者通过第 12 节所有#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/TidalChoice.lean#L34")[零径压标定]。这两个读数直接使用度规、正交标架及曲率。给作用量增添不改变本体方程和相同物理解的端点项，不影响任一局部数值。它们也无须正则哈密顿量、净引力通量或远处光线。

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

在第一种规则下 $E_(upright(a n g)) = a \/ \( 2 G \)$。在 $t = 0$ 时潮汐读数处处为零，故 $E_(upright(m i x)) = a \/ \( 4 G \)$。到 $t = a$ 时，取 $chi = pi \/ 3$ 已有非零潮汐读数，故混合值#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/TidalChoice.lean#L140")[严格增大]。空间度规和角向实验并无变化。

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
沿用式（33）的等概率标签和平方损失。在每次试验中再等概率选择一个臂。信号臂保留标签和制备的配对，对照臂从汇总制备独立抽样并随机赋予标签。两臂的二阶矩相同，对照臂的标签均值为零。因此有#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Balanced.lean#L44")[双臂增益]

#numberedeq("53")[$ J_2 \( A \, B \) = frac(2 L \( A \) - Q \( A \) - Q \( B \), 2) \, quad I = sup J_2 = 1 / 2 sup J . $]

无量纲单位是相对零预测的均方损失下降量。由零读数和非负风险，$0 lt.eq I lt.eq 1 \/ 2$。实验至少需要同一系统的重复制备，或能提供这些统计量的理论状态。

== 34.1　伸缩率选择哪一种对称
局部标尺长度为 $ell$。把其沿单位法向 $n$ 的变化率写成 $x = R thin n \( log ell \)$。这里 $R$ 是独立测得的面积半径。对球面的角向标尺，这给出 $x = n \( R \)$。把该速率当作一次实验的共同设置。取一条直线及其反射

#numberedeq("54")[$ V_x = { \( A \, x A \) } \, #h(2em) cal(R)_x = frac(1, 1 + x^2) mat(delim: "(", 1 - x^2, 2 x; 2 x, x^2 - 1) . $]

变换作用于读数对，保持汇总二次代价。由#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Reflection.lean#L40")[不动点计算]，$V_x$ 恰是其不变读数。这里测量的是两个实验通道之间的反射对称，不能把它直接解释成时空中某个等距群的维数。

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

取 $\( u \, w \) = \( 1 \, x \)$ 得证。这个#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Balanced.lean#L127")[正交读法]还给出了第二种测序方法，直接在正交臂上优化即可。

== 34.3　与被测系统的关系
若两种制备完全相同，$I = 0$，所有#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Readings.lean#L96")[读数都为零]。若制备可无误区分，$I = 1 \/ 2$。改变参照制备会改变数值。即使系统不变，只旋转模板也能在两臂间转移增益。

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

#strong[证明。] 将第一个反演式代入圆方程，约去 $4 s$，得到 $s \( 1 + x^2 \) = I$。于是两个读数都吻合。必要性由式（57）给出。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Readings.lean#L76")[正读数条件]排除了图中空点。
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

若第 35 节的守恒条件成立，且 $x$ 随固有时间可微，#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Inversion.lean#L64")[两项的转移率]为

#numberedeq("60")[$ dot(O)_x = - dot(S)_x = frac(2 I x dot(x), \( 1 + x^2 \)^2) . $]

零速度时一阶转移消失，即使加速度不为零。由此可见，不能从对称增益的瞬时平坦推断空间静态。

== 34.6　误差区间
设 $I in \[ l \, j \]$、$s in \[ a \, b \]$ 且 $l gt.eq 0$、$a > 0$。不作小误差展开即可得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Inversion.lean#L81")[区间]

$ max \( 0 \, l \/ b - 1 \) lt.eq x^2 lt.eq j \/ a - 1 . $

如另有 $d in \[ u \, v \]$，则对 $\( 2 u - j \) \/ \( 2 a \)$ 和 $\( 2 u - j \) \/ \( 2 b \)$ 取较小者为下界。上界用 $2 v - l$ 代替分子并取较大者。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Inversion.lean#L88")[符号界]在分子跨过零时仍然有效。若对称读数的区间触及零，不能据此给出有限的速度上界。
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
记历史和切片上单臂增益的上确界为 $J_(*) \, J_t^(*)$。限制观测只能使后者减小。二次型的#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Slice.lean#L54")[平行四边形恒等式]给出

$ J \( B' \) + J \( 2 A - B' \) = 2 J \( A \) - 2 Q \( A - B' \) \, #h(2em) B' = j_t B . $

从而

#numberedeq("62")[$ 0 lt.eq J_(*) - J_t^(*) lt.eq 2 \[ J_(*) - J \( A \) \] + 2 Q \( A - j_t B \) . $]

先使第一项任意小，再应用式（61）。得到 $I_t = J_(*) \/ 2$。任意两个时刻可使用#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Slice.lean#L80")[不同的变化率]，两项之和仍相等。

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

这里 $H$ 是制备方向。对 $Y = B^(*) B$，分子是平方的期望。两种制备的分母因中心化而相同。自伴元上的实齐次性可由#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Observables.lean#L64")[正性]推出。

用这对态计算式（33），把读数写成 $2 eta X$。直接展开，不交换因子的次序，得

#numberedeq("64")[$ frac(D_eta J \( 2 eta X \), 4 eta^2) = q \( H \) - q \( X - H \) - eta^2 omega \( H X^2 H \) . $]

切片映射 $j$ 保单位、乘积、星运算和实线性。记该对态的双臂切片总量为 $I_j \( eta \)$。从制备与读数构造

#numberedeq("65")[$ cal(L)_j \( eta \) = q \( H \) - frac(D_eta I_j \( eta \), 2 eta^2) med arrow.r med inf_B q \( j B - H \) . $]

#strong[证明。] 缩放读数是双射。式（64）使左端等于 $q \( j B - H \) + eta^2 omega \( H \( j B \)^2 H \)$ 对 $B$ 的下确界。第二项非负。先固定一个让第一项逼近下确界的读数，再令振幅趋零，便得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Sensitivity.lean#L27")[极限]。无需交换极限与无穷维优化。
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

#strong[证明。] 乙推出甲。给定一对制备，对#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Scope.lean#L33")[汇总态]应用乙，得到式（61）。再用式（62）及定理 15。

甲推出丙。历史实验可以选取 $X = H$。由式（64），其损失介于零与 $eta^2 omega \( H^4 \)$ 之间。甲把同一#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Scope.lean#L48")[上界]传给切片。

丙推出乙。给定 $A$，取 $H = A - omega \( A \) 1$。由式（65）可逼近 $H$，加回常数就能逼近原读数，因为 $j 1 = 1$。这一步同时说明为何必须允许常数读数。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Scope.lean#L82")[证毕。]

这里的全称量词覆盖所选代数的全部态，而非某个宇宙中实验者实际能制备的一小部分态。若物理上只能接触一对制备，式（61）依然充分，必要性则随可制备集合而变。
]

#pagebreak()

// 35.4　孤立、可逆与可读性
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 35.4　孤立、可逆与可读性
]
#strong[量子系统。] 若每个时刻的观测代数以保星同构实现于同一历史代数，式（61）可取零误差。任意两次#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/TimeSlice.lean#L59")[幺正共轭]都是例子。证明不要求它们生成单参数群。可把相互作用、实验装置及引力量子自由度一并列入代数，前提是该理论给出这样的物理观测量和态。

#strong[经典引力。] 在有良定柯西问题的扇区，采用满足约束的空间度规、外曲率和完整物质数据。物理等价的规范描述只计一次。在共同存在的时段内，若历史与每张完整柯西切片的数据之间有双向可测对应，则对有界可测读数，式（61）仍可取零误差。

这里用到的物理背景是柯西发展唯一性 \[27\]。取商后的可测结构和关系标记另须检查。Lean 验证的是#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/TimeSlice.lean#L70")[给定这种对应的推论]。空间可以紧致无边界。

== 35.5　擦除实验
取两条不同历史为点制备。完整读数可逐点给出正确标签，故 $I = 1 \/ 2$。若记录把两条历史合并，标签条件分布完全相同，故 $I' = 0$。此#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/TimeSlice.lean#L90")[反例]对任意两种变化率成立。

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

测地线径向方程和径向压力为零的爱因斯坦方程分别给出 $alpha = z y \/ R$ 与 $2 alpha y \/ R = \( 1 - y^2 \) \/ R^2$。消去 $alpha$ 即得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/WeakField.lean#L22")[空间读数]

$ y \( z \) = 1 / sqrt(1 + 2 z) . $

只输入牛顿极限的斜率。这里用局部时钟、轨道和半径测量 $G$，并不使用待测系统的时间平移、正则哈密顿量或无穷远处的通量。

#numberedeq("69")[$ lim_(z arrow.b 0) frac(F \( y \( z \) \, - y \( z \) \), z) = R / G . $]

#statement[#strong[定理 18（局部标定）。] 在式（67）、标架检验、平直零点与式（69）下，唯一响应为]

#numberedeq("70")[$ F_R \( p \, q \) = frac(R, 2 G) \( 1 + p q \) . $]

#strong[证明。] 左端的比值由式（68）化为 $2 a \( R \) \/ \( 1 + 2 z \)$。由#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/WeakField.lean#L57")[极限唯一性]确定系数。将式（70）代回各项实验，验证#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/WeakField.lean#L66")[存在性]。

== 36.3　为何需要混合实验
给式（70）加上 $\( R \/ G \) max \( p q \, 0 \)^2$。它通过所有标架检验，在 $p q lt.eq 0$ 与原式完全相同，在 $p = q = 1$ 给出两倍读数。故仅靠非受困区观测#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/WeakField.lean#L75")[不能决定]向受困区的延拓。
]

#pagebreak()

// 37　面积变化率能确定什么
#sheet(13.7pt,15.3pt,24pt)[
= 37　面积变化率能确定什么
取随空间标记运动的闭合二面。使用局部正交法向坐标 $\( t \, z \)$，相应的钟速和径向长度系数为 $N \, B > 0$。在 $z = 0$ 处写 $d A = J thin d mu$。令

#numberedeq("71")[$ T = N^(- 1) partial_t log J \, quad H = B^(- 1) partial_z log J \, #h(2em) x = R T \/ 2 \, quad y = R H \/ 2 . $]

这里 $H$ 表示面在空间切片中的平均曲率迹。面积非零有限，面积密度为正，以下加权矩均假定存在。标尺换成球面时，式（71）还原第 36 节的两个速率。

== 37.1　只接收后期的两项对称读数
记早期两项之和为 $i > 0$，后期两路只传回 $s = S_x \, c = S_y$。由式（61）和定理 15，后期的总量仍是 $i$。将式（58）代入式（70），得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Reconstruct.lean#L32")[逐点反演]

#numberedeq("72")[$ hat(F)_R = frac(R, 2 G) [1 + i (1 / s - 1 / c)] = frac(R, 2 G) \( 1 + x^2 - y^2 \) . $]

设 $chevron.l f chevron.r_A = A^(- 1) integral f thin d A$，$C = integral \( T^2 - H^2 \) thin d A$。面积平均给出

#numberedeq("73")[$ m_(upright(H)) = chevron.l hat(F)_R chevron.r_A = frac(R, 2 G) (1 + frac(C, 16 pi)) . $]

系数来自 $R^2 = A \/ \( 4 pi \)$。这是#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Reconstruct.lean#L45")[霍金质量] \[28\]。在球对称下得到米斯纳--夏普质量 \[12\]。校准依赖早期参照和独立的几何输入。信息守恒并没有给出 $G$ 的值。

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

这时可直接比较原始读数。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Collar.lean#L63")[几何条件]保证两次设置相同。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Collar.lean#L94")[称序参照]保证相同设置下的对称增益相等。因此式（72）的#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Collar.lean#L101")[原始平均值]相等。最后再应用标定定理识别质量。

== 37.3　平直真空的检验
在欧氏空间切片上，非圆形面的两个主曲率为 $kappa_1 \, kappa_2$。对球面拓扑，用高斯方程及高斯--博内公式得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/FlatCut.lean#L43")[质量修正]

$ m_(upright(H)) = - frac(R, 32 pi G) integral \( kappa_1 - kappa_2 \)^2 thin d A . $

给定总曲率积分，若差平方的积分为正，质量就#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/FlatCut.lean#L53")[严格为负]。只读平均伸缩会把形状误差带入质量。下一节改测两个主方向及它们之间的交叉项。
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

圆球与弱场轨道由定理 18 确定 $a \( 1 \) = R \/ \( 2 G \)$。令 $D = upright(d i a g) \( 1 \, - 1 \)$，$E$ 为单位阵。因 $E plus.minus D$ 均奇异，#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Directions.lean#L105")[平行四边形恒等式]给出

$ 0 = B \( E + D \, E + D \) + B \( E - D \, E - D \) = 2 a \( 1 \) + 2 a \( - 1 \) . $

故对正、负及零曲率均有 $a \( k \) = k R \/ \( 2 G \)$。把 $B \( Y + Z \, Y - Z \)$ 按双线性展开即得式（78）。极化后，任意输入的#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Directions.lean#L142")[完整公式]为

#numberedeq("79")[$ Phi \( k \, P \, Q \) = frac(R, 2 G) \( k + p_0 q_0 - p_1 q_1 - p_2 q_2 \) . $]

直接代回可验证存在性，以及对切向旋转、反射和任意正法向伸缩的#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Planar.lean#L44")[不变性]。
]

#pagebreak()

// 38.3　所测的引力分量
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 38.3　所测的引力分量
]
取时空截面曲率约定 $cal(K) = g \( upright(R i e m) \( e_1 \, e_2 \) e_2 \, e_1 \)$。空间圆球上取正号。定义 $T_(a b) = g \( nabla_(e_a) n \, e_b \)$ 和 $H_(a b) = g \( nabla_(e_a) s \, e_b \)$，故 $Y = R T \, med Z = R H$。

由度规相容性，$nabla_(e_a) e_b$ 的法向部分等于 $T_(a b) n - H_(a b) s$。将它分别代入定义曲率的两次协变导数，切向部分合成面内曲率。剩下的两项给出#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Planar.lean#L84")[高斯方程的分量式]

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
#statement[#strong[命题 21（稀疏读数歧义）。] 固定同一半径并取 $k = 1$，六个增益本身不能唯一确定局部质量。取#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Sparse.lean#L34")[两组实验]，用三元组表示矩阵。]

$ \( i \, Y \, Z \) = #scale(x: 120%, y: 120%)[\(] 1 \/ 4 \, \( 1 \, 0 \, 0 \) \, \( 0 \, 0 \, 0 \) #scale(x: 120%, y: 120%)[\)] \, $

$ \( i' \, Y' \, Z' \) = #scale(x: 120%, y: 120%)[\(] 1 \/ 2 \, \( sqrt(3) \, 1 \, 1 \) \, \( 1 \, 1 \, 1 \) #scale(x: 120%, y: 120%)[\)] . $

式（56）均给出 $s = \( 1 \/ 8 \, 1 \/ 4 \, 1 \/ 4 \)$ 和 $c = \( 1 \/ 4 \, 1 \/ 4 \, 1 \/ 4 \)$。式（78）的局部响应相差 $R \/ \( 2 G \)$。两个参照可由第 26 节的四结果模型实现。若能多测一次#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Sparse.lean#L50")[零倍率读数]，也能在当地测出参照。
]

#pagebreak()

// 39　从局部读数到静态系统
#sheet(13.7pt,15.3pt,24pt)[
= 39　从局部读数到静态系统
固定一组空间标记和法向随动的曲面。其邻域中的空间度规写为 $h_t \( z \, x \)$。不动的坐标值未必代表不变的物理长度。静态条件是对同一物质标记或几何标记 $x$、两侧位置 $z$ 和每个空间方向 $v$，

#numberedeq("83")[$ h_t \( z \, x \) \( v \, v \) = h_r \( z \, x \) \( v \, v \) quad upright("for all ") t \, r . $]

在正交法向演化中这排除膨胀和剪切。若有移位，须先沿所选法向作拉回再比较。仅固定总体积或选择坐标使体积元固定，都不能替代式（83）。

== 39.1　先证相同仪器给出相同读数
完整的切片实现满足式（61）。固定同一早期参照。由#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Inversion.lean#L36")[增益传递]和定理 15，对每个实数设置 $b$ 都有

$ S_t \( b \) = i \/ \( 1 + b^2 \) = S_r \( b \) . $

由极化，式（83）给出全部双线性系数相等。面积测度、半径、面内曲率及向外二次型由同一空间邻域和固定的取样方法确定。计算法向导数时固定当前切向标尺，得

$ Y_(a b) = frac(R, 2 N) thin partial_t h_t \( e_a \, e_b \) = 0 . $

因此每一个面片的六个输入设置相同。由式（82）得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Rigid.lean#L78")[原始复算值相等]。再用定理 20，允许两次独立标定，得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Rigid.lean#L84")[逐面质量守恒]。全程没有要求钟速是时间常数。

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

该量对#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Variation.lean#L89")[反向与单调重标]不变。它的值域为 $\[ 0 \, oo \]$，此处不把无穷大解释成有限物理能量。选定一个非空的、由几何实验预先说明的路径类 $cal(A)$，还可定义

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

#strong[证明。] 第 39.1 节先给出逐面相等，故每一个有限分段和相等，依次取上确界和下确界即可。这一#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Bridge.lean#L53")[总定理]不要求任何无穷远条件。若一次标定给出有限值，所有时刻都是同一个有限值。

== 39.4　何时必须加入形状和速度
令 $Xi_t = chevron.l k + det Y - det Z chevron.r_(A \, t)$，以区别于式（73）的积分。省略路径和面标号，记 $lambda = R_t \/ R_r$。式（82）逐面给出

#numberedeq("87")[$ m_t = frac(R_t Xi_t, 2 G) \, quad delta = m_t - m_r = \( lambda - 1 \) m_r + frac(R_t, 2 G) \( Xi_t - Xi_r \) . $]

正则零端直接令余项为零。将式（87）的第一项代入式（84）就是非静态总量的精确表达式。另令 $D_sigma = upright(V a r)_sigma delta$，$D = sup_sigma D_sigma$。由分段三角不等式，

#numberedeq("88")[$ E_(*) \( t \) lt.eq E_(*) \( r \) + D \, #h(2em) E_(*) \( r \) lt.eq E_(*) \( t \) + D . $]

每条路径也有#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Variation.lean#L111")[相应的不等式]。这些关系不含无穷大相减。读数处处有限也不保证上确界有限。
]

#pagebreak()

// 39.5　引力结合、非紧端与零点
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 39.5　引力结合、非紧端与零点
]
定理 23 的质量含几何贡献。在第 27 节的静止球对称星团上，$R$ 为面积半径，$l$ 为固有径向距离，$y = d R \/ d l > 0$。两法向无剪切。角向读数给出

$ m \( R \) = frac(R, 2 G) \( 1 - y^2 \) \, #h(2em) d V_h = 4 pi R^2 thin d l . $

沿从正则中心向外的单调路径，质量约束 $d m \/ d R = 4 pi R^2 epsilon.alt$ 给出的有限分段和望远镜相消。取上确界得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Ends.lean#L48")[单端恒等式]和#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Ends.lean#L57")[结合修正]

#numberedeq("89")[$ E_sigma = integral y epsilon.alt thin d V_h \, #h(2em) E_sigma + integral \( 1 - y \) epsilon.alt thin d V_h = E_(upright(p r o p)) . $]

这里星团分支满足 $0 < y lt.eq 1$。加法写法即使在扩展非负实数中也有意义。第 27.2 节的普卢默型例给出 $a \/ \( 16 G \)$ 和正的结合修正。

#strong[空间收敛。] 式（28）的非紧星团也满足新标定。局部对称增益始终有界，且 $G m \( R \) \/ R arrow.r 0$。然而 $m \( R \) arrow.r oo$。由于各向同性，方向标定给出同一剖面，式（84）#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Ends.lean#L74")[仍发散]。一个参照值沿时间固定不能控制任意多空间壳层的总和。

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

从北极至赤道单调增加，再减至南极的零。式（84）因此#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/ClosedTotal.lean#L53")[计入两个半球]。两个端点的有符号差则为零。

赤道的空间法向变化率为零，只需传回 $s = S_v$。由式（58）得到

#numberedeq("91")[$ E_(upright(r o u n d)) = frac(a i, G s) \, #h(2em) E_t / E_r = a_t / a_r s_r / s_t = frac(a_t \( 1 + v_t^2 \), a_r \( 1 + v_r^2 \)) . $]

#statement[#strong[命题 24（区分原来的两个事件）。] 第 30 节同一解两次满足 $a = 1$，速度分别为 $1 \/ 32$ 和 $3 \/ 32$。正参照相同，故]

#numberedeq("92")[$ s_0 / i = 1024 / 1025 \, quad s_pi / i = 1024 / 1033 \, quad E_pi - E_0 = frac(1, 128 G) . $]

两项之和不变，单独的对称增益严格下降。式（91）复原原反例的#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Returned.lean#L65")[质量差]。若所有时刻尺度不变，速度为零，则 $E_(upright(r o u n d)) = a \/ G$ 恒定。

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

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Prediction.lean#L29")[完整证明]只从早期谱和给定后期尺度计算右端。速率的正负仍需额外观测。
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

#strong[证明。] 式（93）的每项非增，故余量连续严格递减。将式（48）的两界应用在区间两端，前端余量非负，后端非正。由介值定理与单调性得唯一零点。余量非负时取 $v = sqrt(Delta \( b \) \/ b)$ 即可。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Gate.lean#L70")[证毕。]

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

该结论对任意允许振幅成立。若要把体积记录补充为可用的观测，式（100）的两项就足以#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Shear.lean#L79")[恢复每个球面]。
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

例如 $\[ e_0 \, e_1 \] = - alpha e_1$，$\[ e_1 \, e_2 \] = - h e_2$。从标架对易子、无挠与度规相容性唯一确定#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Chart.lean#L87")[联络]。对联络求方向导数时保留 $cal(D) alpha \, cal(D) beta$。

以 $hat(T) = 8 pi G T$ 记归一化应力张量。令 $rho \, j \, p \, q$ 分别为其 $00 \, 01 \, 11 \, 22$ 分量。指标顺序为正交标架的两个下标。曲率缩并给出

#numberedeq("103")[$ rho = K + 2 L + 2 alpha beta + beta^2 \, #h(2em) j = 2 \[ \( alpha - beta \) h - cal(D) beta \] \, $]

#numberedeq("104")[$ p = - K - beta^2 - 2 v \, #h(2em) q = - L - alpha beta - u - v . $]

方位压力等于 $q$，其余独立分量为零。特别地，切向截面曲率是 $K + beta^2$。式（80）从而给出式（101）所用的质量。

这里 $j$ 一般非零。它是#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Components.lean#L93")[系统内部的动量密度分量]。把它预先设为零会错误地排除本例。
]

#pagebreak()

// 41.3　极点延拓与主能量条件
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 41.3　极点延拓与主能量条件
]
令 $z = sin^2 chi$，$b = f z$，$P \( b \) = \( 1 + b \)^2 \( 1 + 3 b \)$，$P_1 \( b \) = 5 + 7 b + 3 b^2$。利用 $P - 1 = b P_1$ 消去 $K$ 中的极点分母，得到

#numberedeq("105")[$ K = frac(P^2 - f P_1 \( P + 1 \), a^2 w^2) \, #h(2em) L = frac(w \[ P - 2 f \( 1 - z \) P' \], a^2) . $]

同样 $j = - 2 dot(f) sin chi cos chi \( 5 + 9 b \) \/ a$。写 $Z = cos chi$，则 $d Z = - sin chi thin d chi$。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Poles.lean#L43")[极点因式分解]显示，$X^2 - a^2 w^2$ 及 $p - q$ 都含因子 $z$，而 $j$ 含因子 $sin chi$。

于是空间度规可写成光滑倍数的单位圆度规加上光滑倍数的 $d Z^2$。相同分解处理应力的各向异性部分和通量。剩余系数是光滑全局函数，分母只有非零的 $a \, w$ 的幂。

对式（98）的参数范围，区间运算给出 $17 \/ 20 lt.eq K \, L lt.eq 23 \/ 20$，$\| alpha \| \, \| beta \| lt.eq 1 \/ 40$ 及 $\| u \| \, \| v \| lt.eq 1 \/ 25$。代入式（103）与（104），并单独估计通量，得

#numberedeq("106")[$ rho gt.eq 5 \/ 2 \, #h(2em) \| j \| lt.eq 1 \/ 10 \, #h(2em) - 5 \/ 4 lt.eq p \, q lt.eq - 3 \/ 4 . $]

把两个非零未来因果向量分别归一化为 $\( 1 \, upright(bold(x)) \)$ 和 $\( 1 \, upright(bold(y)) \)$。空间内积项的绝对值至多 $5 \/ 4$，两个通量项合计至多 $1 \/ 5$。故应力在这两个向量上的配对严格为正，满足#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Material.lean#L51")[严格主能量检验]。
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

在恒等映射解上令 $g = g_0$。由于 $1 / 2 upright(t r)_g M + V = 2$，变分应力恰为 $M - 2 g = hat(T)_0$。这个#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Divergence.lean#L58")[代数等式]在任意标架下均成立。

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

将式（98）至（105）求导，利用 $\[ partial_t \, cal(D) \] = - alpha cal(D)$，两个右端恒为零。Lean 对实际函数求导，检查#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Equations.lean#L27")[两个抵消式]和#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Euler.lean#L60")[降指标后的场方程]。另由独立程序在坐标基内重算同一组方程。这里没有把应力散度为零作为输入。

== 41.6　不可辨识结论
#statement[#strong[定理 27（同一历史的剪切反例）。] 对式（97）的球面扫描，任何仅用守恒标签、当前空间度规、体积尺度与其速度的预测值 $b_t$，至少在一次观察上有下列误差]

#numberedeq("111")[$ max { \| b_0 - E_0 \| \, \| b_pi - E_pi \| } gt.eq 4 epsilon.alt^2 \/ G . $]

#strong[证明。] 两次输入相同，故输出相同。将式（102）与#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Shear.lean#L65")[三角不等式]结合即可。由式（99），加入按相对时间标记的完整体积历史也不改变两次输入相等的事实。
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
对固定的 $r$，记 $s = sin chi$。诱导度规除以 $a^2$ 后的两个对角元为 $chi_u^2 + s^2 \/ \( 1 - u^2 \)$ 和 $s^2 \( 1 - u^2 \)$，非对角元为零。故#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Corrugation.lean#L48")[面积比]为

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

计入式（114）的系数。再取起点、中间、终点的三点剖分，式（112）给出#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Width.lean#L66")[总量下界]。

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

#strong[证明。] 经过该叶面时质量至少为 $M$。用三点剖分得每条路径的总变差至少为 $2 M$。圆球路径由式（90）取到此值。最后应用式（91）。这是一个#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Selection.lean#L25")[关于面积的充分判据]。

取式（113）中 $omega = 0$ 及全部 $omega gt.eq 64$ 的路径。由式（115）直接验证#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Selection.lean#L46")[每条路径都通过检验]。因此该类的下确界有限且取到，上确界却无穷大。此类上的#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Prediction.lean#L29")[粒子预报]仍是式（94）。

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
设 $X$ 是读数空间上的实线性算子。以倍率 $lambda$ 将对照臂限制在图子空间。自伴速率 $V$ 的一种实现是#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumRate.lean#L34")[约旦乘积]

#numberedeq("117")[$ W_lambda = { \( A \, lambda X A \) } \, #h(2em) X A = \( V A + A V \) \/ 2 . $]

用式（55）的两种优化，把模板集合改为 $W_lambda$。若图闭，在希尔伯特实现中它是相应正交反射的不动空间。一般情形用原图上的上确界和下确界，分解仍然成立。

#statement[#strong[定理 30（图空间守恒）。] 满足切片条件时，任意两组速率算子及倍率的两项之和相同。特别地，两次#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumRate.lean#L41")[幺正变换]可以使用不对易的速率算子。]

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
若 $d = j b$，且存在向量 $h$ 使 $chevron.l j X b \, j X A chevron.r = chevron.l h \, j A chevron.r$ 对定义域上全部读数成立，令 $M = norm(j X b)^2 \/ 2$。则有另一对#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Domain.lean#L35")[有限倍率界]

#numberedeq("120")[$ M - lambda^2 norm(h)^2 \/ 2 lt.eq q_X \( lambda \) lt.eq M . $]

上界用 $A = b$。下界由以下恒等式得到，右边为两个非负项之和。

$ norm(d - j A)^2 + lambda^2 norm(j X A)^2 - 2 lambda^2 M + lambda^4 norm(h)^2 $

$ = norm(d - j A - lambda^2 h)^2 + lambda^2 norm(j X b - j X A)^2 . $

并非所有无界速率都满足该#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Domain.lean#L25")[定义域条件]。
]

#pagebreak()

// 43.4　对比加权的曲面读数
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 43.4　对比加权的曲面读数
]
面积半径先取经典值。对式（70）的标定作一项独立延拓。要求两个希尔伯特空间输入的响应为 $F \( 0 \, 0 \) + B \( u \, v \)$，其中 $B$ 对称双线性。同向同幅试验与标量试验匹配，即

$ F \( 0 \, 0 \) + B \( w \, w \) = F \( norm(w) \/ norm(d) \, norm(w) \/ norm(d) \) . $

当 $i = I > 0$ 时，取和与差作#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Polarization.lean#L49")[极化]，唯一得到

$ B \( u \, v \) = frac(R, 2 G) frac(chevron.l u \, v chevron.r, norm(d)^2) . $

若 $T \, W$ 分别作用在时间和空间两路，令 $u = T d + W d \, med v = T d - W d$。交叉项相消，故

#numberedeq("121")[$ m_d = frac(R, 2 G) (1 + frac(M_T - M_W, i)) = lim_(lambda arrow.r 0) hat(m)_lambda . $]

这里 $hat(m)_lambda$ 用式（119）中的可测统计量 $q_T \, q_W$ 分别替换两个极限。令 $b = R lambda^2 \/ \( 2 G i \)$，由两组界相减，得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumSurface.lean#L43")[确定性区间]

#numberedeq("122")[$ hat(m)_lambda - b norm(W)^2 q_W lt.eq m_d lt.eq hat(m)_lambda + b norm(T)^2 q_T . $]

区间只控制有限倍率引起的偏差，尚未计入有限样本的统计误差。若制备对比在速率作用下恰落入零空间，即使原态的速率二阶矩很大，这一路也可能没有响应。
]

#pagebreak()

// 43.5　独立副本与两能级盲点
#sheet(13.7pt,15.3pt,22pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 43.5　独立副本与两能级盲点
]
另取独立的速率样本 $V$，只把对照臂的读数乘以它。记 $m = bb(E) \( V^2 \)$。二次代价满足#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Independent.lean#L24")[因子分解]

$ bb(E) thin Q \( V B \) = m Q \( B \) . $

在此实验中信号臂的增益不变，对照代价等效于把倍率改成 $sqrt(m) thin lambda$。再次独立优化两项即得

#numberedeq("123")[$ S_lambda = frac(I, 1 + lambda^2 m) \, #h(2em) O_lambda = I - S_lambda \, #h(2em) m = frac(i \/ S_lambda - 1, lambda^2) . $]

最后一步需要 $lambda eq.not 0$ 和传递过来的 $i = I > 0$。即使 $V$ 均值为零，此读数也能测得涨落。

#statement[#strong[命题 32（两能级反例）。] 用泡利矩阵 $Z$ 的两本征态作制备，取速率 $X$。因 $X Z + Z X = 0$，同一样本的图空间包含完美模板 $\( Z \, 0 \)$。故其剩余信息恒为零。独立副本测得 $X^2 = 1$。]

#graphic("figures/spinrate.svg")[图 13　两种实验的称序总量均为二分之一。倍率为一时，对称读数分别是二分之一和四分之一。]

两实验的差异已由#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Contrast.lean#L89")[显式复矩阵]验证。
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

#strong[证明。] 即使 $U V eq.not V U$，$\( U + V \) \( U - V \)$ 与倒序乘积的平均仍为 $U^2 - V^2$。通过定理 18 固定常数项和系数。两个二阶矩均可从独立副本上的对称增益#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumProbe.lean#L67")[精确反演]。

== 43.7　改变次序会改变结果
取 $rho = \( 1 + Z \/ 2 \) \/ 2$，$B = 2 + Z$，$V = X$。式（124）的分子为 $7$。若交换顺序，$upright(t r) \( rho X B^2 X \) = 3$。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Ordering.lean#L32")[这两个数]相差四。物理次序的选择有可观测后果，因此本文没有从称序守恒中宣称得到唯一的量子排序。
]

#pagebreak()

// 43.8　六个算符的重建与静态推论
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 43.8　六个算符的重建与静态推论
]
用自伴三元组 $Y \, Z$ 表示两组方向速率。另测无量纲内禀曲率 $hat(k)$。约定在式（79）的三条基轴上分别使用式（124）的对称二阶矩，内禀项线性取平均。这一延拓不要求六个分量有联合谱。

$ cal(Q) \( Y \) = Y_0^2 - Y_1^2 - Y_2^2 \, #h(2em) macron(k) = omega \( B^(*) hat(k) B \) \/ b . $

记同一非零实验倍率下两组三个对称读数为 $s \, c$。用式（81）及式（123）按分量解码，得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumShape.lean#L102")[有序矩公式]

#numberedeq("126")[$ m = frac(b, 2 G) [macron(k) + frac(d_i \( s \) - d_i \( c \), lambda^2)] = frac(omega #scale(x: 120%, y: 120%)[\(] B^(*) \( hat(k) + cal(Q) \( Y \) - cal(Q) \( Z \) \) B #scale(x: 120%, y: 120%)[\)], 2 G) . $]

记方括号为 $Xi$。于是有#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumHistory.lean#L93")[尺度关系]

$ m_t - b_t / b_r m_r = frac(b_t, 2 G) \( Xi_t - Xi_r \) . $

#statement[#strong[定理 34（量子静态推论）。] 在共同历史代数中，用全体方向的长度观测量分辨空间记录。滤波、内禀与空间支路为该记录的固定函数。时间支路由记录和导数确定，导数为零时输出零。若每个长度观测量本身固定且满足切片条件，式（126）在各处恒定，沿有序读数的总变差及固定类的下确界也恒定。]

#strong[证明。] 分辨性给出记录相同。求导后时间支路为零。传递参照使六路#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumHistory.lean#L56")[原始统计]相同。代入式（126），再逐面#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumHistory.lean#L75")[合并]。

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

式（66）中，逼近读数可以依赖态。式（128）把量词交换了。以下证明这一#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/CStarScope.lean#L31")[更强的结论]。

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

只需每个自伴读数都有一个有限界。在带单位的 $C^(*)$ 代数中取 $s = norm(X)$ 即可。由连续函数演算，$s e plus.minus X$ 都能写成正平方 $Y^(*) Y$，滤波后仍为正。Lean #link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/CStarScope.lean#L18")[直接调用该演算]。

可以用有界函数探测无界场。对无界算符的完整恢复还要规定谱与定义域。式（129）不要求宇宙体积、壳层数或总能量有限。

若 $s > 0$ 且式（129）成立，用 $s e - X$ 和 $s e + X$ 分别作滤波。因 $X$ 与其自身的多项式可交换，将两次非负读数相加得到

$ 0 lt.eq p #scale(x: 120%, y: 120%)[\(] \( s e - X \) \( s e + X \) \( s e - X \) + \( s e + X \) \( s e - X \) \( s e + X \) #scale(x: 120%, y: 120%)[\)] $

$ = 2 s thin \[ s^2 - p \( X^2 \) \] . $

再由 $p \( \( X - p \( X \) e \)^2 \) gt.eq 0$，得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Dispersion.lean#L17")[统一界]和#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Dispersion.lean#L57")[方差界]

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
#statement[#strong[定理 36（极小极大见证）。] 设每个自伴读数都满足某个式（129）的有限界。固定 $X$ 和 $r > 0$，以下三种情况#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Minimax.lean#L62")[等价]。]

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

因为 $e in U$，两态归一化。由正性及取自伴部分可将它们#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/PairStates.lean#L20")[延拓到代数]。二者在 $U$ 上相等，式（132）得证。

令 $m = \( p + q \) \/ 2$、$Y = X - j B$。由式（130）和两数平方和界，

$ m \( Y^2 \) gt.eq frac(p \( Y \)^2 + q \( Y \)^2, 2) gt.eq frac(\( p \( Y \) - q \( Y \) \)^2, 4) = r^2 . $

这给出式（133）。它显然推出式（131），定理 36 得证。

#strong[证明定理 35。] 若式（128）失败，令 $r = sqrt(delta)$。式（131）给出违反式（127）的一对态。反之，若式（127）失败，交换这两个态使差为正，式（133）就否定式（66）。最后用定理 17。

#strong[可测的见证。] 设 $W \( X \, L \)$ 且 $L > 0$。对式（132）的一对态，切片的标签信号为零。完整实验可取模板 $r X \/ L^2$。由式（53）和式（130）得到

#numberedeq("136")[$ I_(upright(h i s t o r y)) gt.eq frac(r^2, 2 L^2) \, #h(2em) I_(upright(s l i c e)) = 0 . $]

这一#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Visible.lean#L58")[损失下界]对任意两种速率都成立。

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

#strong[证明。] 两态在初层相同。式（137）#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Propagation.lean#L38")[逐层传递]此相等关系。式（138）的极限唯一性给出#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Propagation.lean#L52")[历史态可辨识性]，再用定理 35。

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

#strong[证明。] 定理 35 和定理 15 给出式（139）的等号。取能区分两态的 $X$，选取正界 $L$。用式（136）第一项的同一模板，把 $r$ 换为期望差的一半，得严格正的#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Anchor.lean#L23")[预测增益]。若两态相同则全为零。

对经典几何，两次标定只需满足同一组独立试验。式（128）允许在汇总态下逼近读数，式（139）提供反演分母。应用定理 23，得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L46")[静态定理]和#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L56")[非静态变化界]。

量子分支保留原来的滤波次序。用同一参照逐项反演独立副本的二阶矩，再应用定理 34，得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L75")[静态整体结论]和#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L87")[运动余项]。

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

沿同一曲面，归一化面积测度不变。高斯曲率除以 $a^2$，向外形算符除以 $a$，故无量纲的 $k \, Z$ 不变。由式（140）每个切向标尺给出同一个#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/ScaledSurface.lean#L22")[时间速率]，于是 $Y = R_0 v thin upright(bold(1))$。

设 $chevron.l dot.op chevron.r_0$ 为参考面平均。式（82）给出两个独立于时刻的系数

#numberedeq("141")[$ A = frac(R_0, 2 G) chevron.l k - det Z chevron.r_0 \, #h(2em) B = frac(R_0^3, 2 G) \, #h(2em) m = a \( A + v^2 B \) . $]

这里 $A \, B$ 是随曲面变化的剖面。第一项含参考空间的几何，第二项由变化率引入。式（141）可用先前的参照和当前六个对称增益#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/ScaledSurface.lean#L73")[独立测得]。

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

所以仍有 $m = a \( A + v^2 B \)$。无需将 $F$ 移过 $L$ 或任何方向观测。按式（123）用六个独立副本的对称增益，可以#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/ScaledQuantum.lean#L88")[恢复同一结果]。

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

#strong[证明。] 对每个有限剖分，先将标定转成六路增益给出的质量。式（141）或（143）使常数 $a > 0$ 从每个绝对值中提出。再取上确界及下确界。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoScales.lean#L33")[经典]和#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoScales.lean#L47")[量子]两条证明均从可辨识性推出参照。

在两次速率绝对值相等的事件上有 $a_r E_(*) \( t \) = a_t E_(*) \( r \)$，包括膨胀后等速收缩。若所有方向固定，则 $v = 0$ 且 $a$ 恒定，式（145）给出静态守恒。

逐路径对两个输入取凸组合，由三角不等式知 $H_sigma$ #link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Stretch.lean#L46")[为凸函数]。下确界未必保留凸性。但设 $D = sup_sigma upright(V a r)_sigma B_sigma$，仍有#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Stretch.lean#L59")[双边控制]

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

#strong[证明。] 在每张曲面上，$m_j \/ a_j = A + q_j B$。把前两次代入式（147）。系数和为一，速度平方的加权和为 $q_3$。式（147）由此成立。对预报剖面施行同一总变差和路径选择，即得第三次的#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/ReadScale.lean#L55")[整体结果]。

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

#strong[证明。] 对任意实系数 $c$，由分段定义直接得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Stretch.lean#L21")[齐次性]及#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Variation.lean#L98")[三角界]

$ upright(V a r) \( c f \) = \| c \| thin upright(V a r) \( f \) \, #h(2em) upright(V a r) \( f + g \) lt.eq upright(V a r) \( f \) + upright(V a r) \( g \) . $

若两次有限，取两条质量剖面的归一化差，得到 $\( p - q \) B$ 有限变差。因 $p eq.not q$，所以 $B$ 有限变差，减回去又得 $A$ 有限变差。反向立刻成立，并给出所有有限实数输入的有限性。

若参考面积半径沿扫描无上界，则式（141）的 $B$ 无上界。固定起点比较两点，便知#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/FiniteSpeeds.lean#L32")[其总变差无穷]。因此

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

Lean 验证#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/CapArea.lean#L23")[角度常数]、#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/CapArea.lean#L36")[方向均值]和#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/CapArea.lean#L79")[面积推论及极小化]。下一节给出路径估计与极限的证明接口。
]

#pagebreak()

// 46.3　把随机弧线估计分成可复验的步骤
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 46.3　把随机弧线估计分成可复验的步骤
]
将长度除以球半径，记 $b = A \/ \( 4 pi a^2 \)$。对随机端点的区域指示函数记 $P_0 \, Q_0$。由两者取值为零或一，

$ \| Q_0 - P_0 \| = P_0 + Q_0 - 2 P_0 Q_0 . $

两者均值均为 $z$，独立取样使乘积均值为 $z^2$，故可#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/EndpointLaw.lean#L35")[直接积分]。沿每条弧线的参数 $t in \[ 0 \, 1 \]$ 记光滑近似读数为 $F_n \( t \)$。

设 $A_0 \( s \)$ 为归一化平行面面积。令 $nu$ 为密度 $eta'$ 给出的概率测度，$r_n$ 为趋零的管宽参数。对每个固定的弧线参数，旋转不变性和换元给出的输入为

#numberedeq("154")[$ g_n = integral A_0 \( r_n u \) thin d nu \( u \) \, #h(2em) bb(E) \| partial_t F_n \( t \) \| = pi / 2 thin 1 / 2 thin 2 / pi thin g_n . $]

式中三项系数依次来自夹角均值、投影均值、单位面积与体积的归一化之比。给定式（154）的矩分解，对几乎每条弧用微积分基本定理，再#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/ArcTest.lean#L50")[交换两次积分]，得到

$ bb(E) \| F_n \( 1 \) - F_n \( 0 \) \| lt.eq g_n \/ 2 . $

左端由有界收敛趋于 $2 z \( 1 - z \)$。在固定的小管中面积有界且在零处连续，所以 $g_n arrow.r b$。这给出式（152）。

Lean 从端点联合矩、沿弧导数、可积性、式（154）及上述局部收敛资料推出#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/ArcTest.lean#L80")[面积下界]。球面旋转测度、真实管状坐标和相应换元由正文论证。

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

所以有#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Compression.lean#L49")[两个方向界]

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

因 $0 < H lt.eq 1$ 且 $sqrt(1 - d) gt.eq 1 - d$，体积界立即成立。Lean 验证二阶、三阶行列式的展开，以及#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Compression.lean#L62")[体积下界]。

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

对原曲面和像曲面分别使用式（152），得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/HalfLeaf.lean#L81")[两个下界]

#numberedeq("165")[$ b gt.eq 1 \, #h(2em) b' gt.eq 4 z' \( 1 - z' \) = 1 - \( 2 z' - 1 \)^2 gt.eq 1 - d^2 . $]

以 $d mu = d A \/ \( 4 pi \)$ 积分。因 $b' = integral J thin d mu$ 且 $d^2 lt.eq eta \/ 20$，式（164）给出

#numberedeq("166")[$ integral cal(K)_(+) thin d mu gt.eq b' + 13 / 10 eta b gt.eq 1 + 5 / 4 eta \, quad integral cal(K)_(-) thin d mu gt.eq 1 + eta . $]

由式（80），$2 G m_plus.minus = sqrt(b) integral cal(K)_plus.minus thin d mu$。起点、该面和终点的三点剖分使整条扫描的总量至少为此处质量的两倍。这对每条扫描都成立，故对下确界也成立。

标准球面扫描给出式（102）的两个上界。第二个与下界相等。于是式（155）成立。所列预测输入由式（98）和（99）相同，应用三角不等式得式（156），#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Separated.lean#L72")[定理 43 得证]。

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

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Minimized.lean#L65")[这条证明]从式（127）推出可用的参照，并保留定理 43 的几何条件。式（156）禁止仅凭体积预报，式（168）使用了额外的方向读数，二者相容。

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

这两个#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/RodSignal.lean#L49")[方向响应]在极点重合。三条主方向上的平均给出 $V$。第二项在体积中精确抵消，不要求扰动只有一阶。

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

记 $P_k = v + k s \( 1 - z \)$。由式（170），切平面的伸缩矩阵乘以 $rho$ 后为 $tau \( P_k upright(bold(1)) - 3 k s thin u u^top \)$，其中 $u = \( u_1 \, u_2 \)^top$。取#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/RodSignal.lean#L63")[行列式]并用高斯方程，得到时空截面曲率乘以半径平方的结果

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

这个#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/OptimalPair.lean#L65")[结论]给出达到下确界的扫描，不断言极小扫描唯一。若 $s = 0$，两式都回到式（153）。若 $s > 0$，有

$ L_(+) - L_(-) = 4 / 3 v s - 31 / 15 s^2 gt.eq 3 / 5 s^2 . $

这是#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoRates.lean#L67")[相对符号的效应]。只给两个速率的绝对值还缺一个二元选择。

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

对内侧示性函数的光滑逼近沿弧积分，积分速度的上界乘以这个长度矩。管状邻域的归一化梯度积分仍趋于 $2 b \/ pi$。由此得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/WeightedArc.lean#L68")[加权端点不等式]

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

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/PolarMoment.lean#L52")[独立乘积展开]在 Lean 中按幂次归纳。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Deficit.lean#L81")[高度矩界]还使用式（176），而每个权重下的旋转平均是几何输入。若面积恰与赤道相同，则关于任意极轴，所有这些偶次矩在两侧都相等。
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

此处 $a_1$ 是辅助映射的导数。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/PolarProfile.lean#L29")[直接求导]得 $d y \/ d x = a_1 \( z \)$，且 $L a_1 = A + C z - D z^2$。反过来，从这个导数和端点条件积分，也得到式（180）。因此映射不是根据候选扫描的总能量拟合出来的。

由 $2 s lt.eq v$ 可知 $A gt.eq 1$，$2 D lt.eq C lt.eq 3 v s$。再用第 48.1 节的速率界得

$ 1 lt.eq L lt.eq 2 \, #h(2em) 0 lt.eq q lt.eq p lt.eq 1 \/ 1000 \, #h(2em) L p lt.eq v s . $

映射是奇函数，固定两个极点，且#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/PolarProfile.lean#L60")[导数始终为正]。这保证每个纬度恰有一个像和一个原像。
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

恒等式 $B - a_1 = \( 1 - z \) H$ 将拉回度规写成 $B g - \( T \/ B \) thin d x ⊗ d x$，不再有极点分母。对两条单位切向标尺取#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/FaceBound.lean#L32")[格拉姆行列式]，得到面积和体积因子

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

这条#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/FaceBound.lean#L58")[系数界]保证法向转动造成的面积增量能够由额外的曲率项补偿。将式（179）与式（182）代入得

#numberedeq("184")[$ F_(+)^2 - L^2 J_2^2 = L \( 2 a_1 g_1 - L T \) n^2 + g_1^2 n^4 gt.eq 0 . $]

因为两边被比较的量均非负，可以开方，得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/FaceBound.lean#L76")[第二式]。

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

由式（177），$\| M_(j 0) \| lt.eq d$。将式（185）乘以 $phi.alt z^j U^l$ 并积分，得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/MixedMeans.lean#L38")[递推式]

#numberedeq("186")[$ M_(j \, l + 1) = sum_(i = 1)^4 c_i M_(j + i \, l) - M_(j \, l + 2) \/ 8 . $]

右侧绝对值不超过 $3 M \/ 8$。故 $M lt.eq max \( d \, 3 M \/ 8 \)$，从而 $M lt.eq d$。这项#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/MixedMeans.lean#L58")[统一估计]没有交换级数与积分，也不用假定有限阶矩闭合。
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

五项系数的绝对值之和小于 $1 \/ 2$。由第 49.6 节的#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/VolumeTilt.lean#L73")[混合矩界]和式（152）在像区域的应用，

#numberedeq("188")[$ \| delta \| lt.eq 1 / 2 sqrt(b - 1) \, #h(2em) b' gt.eq 1 - delta^2 gt.eq 1 - \( b - 1 \) \/ 4 . $]

这个#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/VolumeBias.lean#L52")[偏差界]在 $b = 1$ 时给出零，正是式（165）的粗界未能利用的性质。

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

于是 $sqrt(b) I gt.eq L$，完成#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpLeaf.lean#L74")[分割面证明]。这里式（172）的面积半径因子不可省略。它补偿了映射后可能出现的体积偏差。

在每条扫描上，内侧体积分数由零连续变到一。由介值定理至少有一张半体积曲面。取起点、此面和终点，式（84）至少给出此处正质量的两倍，故

#numberedeq("191")[$ E_(sigma \, k) gt.eq rho / G L_k . $]

进而可对全部扫描取下确界，得到定理 45 的#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/CrossSections.lean#L63")[下界部分]。这里没有调用任何指定扫描的计算，也没有假设下确界可达。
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

再使用两个矩，得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Rotated.lean#L59")[转轴后的平均]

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

由#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/OptimalPair.lean#L47")[两条扫描的代价]和式（191），两组扫描分别达到式（174）。#strong[定理 45 得证。]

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

#strong[证明。] 两次访问都有 $rho = 1$、$v = 2 epsilon.alt$、$s = epsilon.alt$，相对符号相反。式（171）退化为式（158），因而所比较的曲面质量与第 47 节相同。代入式（173）与（174）即得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/ExactVisits.lean#L68")[精确差值]。若只知道类中包含原极轴扫描，第一项仍只能使用#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/ExactVisits.lean#L50")[加强的下界]和式（102）的上界。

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

三角不等式给出下界。取两个真值的中点就能达到，见#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/ExactVisits.lean#L74")[两点最优误差]。这里允许针对已知的这对候选事件设计预测器，未承诺其对其他宇宙也有效。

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

由#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/RodSignal.lean#L28")[方向范围]得到 $- 2 lt.eq lambda lt.eq 1$。反过来，对任意这样的值，在赤道取 $r = \( 1 - lambda \) \/ 3$ 即可实现。因此“固定方向”也包括任意预先指定的斜向。

选赤道上的同一地点。第一根标尺取 $r = 1 \/ 3$，第二根取 $r = 0$，则

#numberedeq("199")[$ x_(1 \/ 3) = V \, #h(2em) x_0 = V + Sigma . $]

第一根的#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoRods.lean#L33")[响应]恰好等于三条主方向的平均。它不需要在宇宙的其他地方同时读取体积。第二根沿角向放置。由 $2 s lt.eq v$，这两个速率的绝对值为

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

#strong[证明。] 定理 38 推出所有设置共享同一正参照。由式（56），式（201）恢复式（200）的两个量。若 $s > 0$，比较大小即可确定相对符号。将 $s = \| p - v \|$ 代入式（174）得到两个分支。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoRods.lean#L50")[完整推导]同时包括膨胀、收缩和零速率。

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

#strong[证明。] 先设 $p gt.eq v$、$q gt.eq u$。若 $v + u = 0$，两点均为原点。否则令 $y = \( p + q \) \/ \( v + u \)$，有 $1 lt.eq y lt.eq 3 \/ 2$。展开式（202）得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Secant.lean#L20")[割线恒等式]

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

由第一式知 $m lt.eq 1 \/ 100$。到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/AxisSwitch.lean#L21")[交点] $\( m \, m \)$ 的两段平方坐标误差恰好是 $t e$ 和 $\( 1 - t \) e$。在各段使用已经证得的估计，再用三角不等式。交换两点处理另一种顺序，便得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/AxisSwitch.lean#L64")[全域上界]。若直接在速率坐标中分段，两个最大误差未必相加为原误差。

例如由式（207）直接相减得 $m^2 - v^2 = t \( u^2 - v^2 \)$，另一坐标也具有相同系数。两个差的绝对值取较大者时，非负公共因子可以同时提出。

为证明不能缩小系数，取 $b = 1 \/ 300$ 和 $0 < d lt.eq b \/ 5$。从边界点 $\( v \, p \) = \( 2 b \, 3 b \)$ 向内移至 $\( u \, q \) = \( 2 b + 3 d \, 3 b - 2 d \)$。两点均在第一种情形内。直接代入，

#numberedeq("208")[$ e = 12 b d + 9 d^2 \, #h(2em) D \( u \, q \) - D \( v \, p \) = 41 / 18 e - 169 / 6 d^2 . $]

当 $d$ 从正侧趋向零时，$d^2 \/ e$ 趋向零。这证明了#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpConstant.lean#L35")[最优性]。此处的最优范围是指定区域内的全部输入对。某条特定历史可能只实现其中一条曲线。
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

因 $\( 1 + 9 \/ 40000 \)^2 < 1001 \/ 1000$，结合式（205）得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpConstant.lean#L77")[增益误差界]。这个略放宽的系数便于计算，未宣称最优。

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

所有行都满足 $2 \| Sigma \| lt.eq V lt.eq 1 \/ 100$。当 $lambda = - 2$ 时第三行的两个速率均为零。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Visits.lean#L34")[四次求值]包括这一端点。共同周期只是特定解的性质，推导未使用连续时间平移对称性。
]

#pagebreak()

// 53.2　四次访问之间也满足场方程
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 53.2　四次访问之间也满足场方程
]
仅匹配四次访问不能排除人为拼接。现在对式（213）在所有实数时刻进行检验。令 $B = 1 + lambda J \/ 2$。由正弦和余弦的绝对值至多为一，求两次导数得到逐项界

#numberedeq("214")[$ \( \| B \| \, \| dot(B) \| \, \| dot.double(B) \| \) & lt.eq \( 5 \/ 2 \, 1 \, 3 \/ 4 \) \,\ \( \| M \| \, \| dot(M) \| \, \| dot.double(M) \| \) & lt.eq \( 3 \/ 2 \, 1 \/ 2 \, 1 \/ 4 \) . $]

例如 $\| dot.double(a) \| lt.eq epsilon.alt \( 4 dot.op 5 \/ 2 + 4 + 3 \/ 4 \)$，$\| dot.double(f) \| lt.eq epsilon.alt \( 3 \/ 2 + 1 + 1 \/ 4 \)$。用振幅限制得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/UniformBands.lean#L38")[统一界]

#numberedeq("215")[$ \( \| a - 1 \| \, \| dot(a) \| \, \| dot.double(a) \| \) & lt.eq \( 1 \/ 200 \, 1 \/ 100 \, 1 \/ 50 \) \,\ max { \| f \| \, \| dot(f) \| \, \| dot.double(f) \| } & lt.eq 1 \/ 200 . $]

第 41.2 至 41.5 节的分量运算、极点消因子和应力估计只需要相应的导数关系与这些界。对每个固定的方向和振幅，按式（107）和（108）一次确定物质靶函数，再独立变分。恒等场和式（213）的度规满足爱因斯坦方程、物质欧拉方程和严格主能量条件。

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L71")[分量检验]覆盖整段历史。四次访问使用同一物质模型。不同方向的反例可使用不同的耦合函数。此构造没有证明某一指定的标准物质模型也有这些解。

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

把第 53.1 节的四行代入式（198）和定理 45。两组极轴扫描均可用时，#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/VisitTable.lean#L40")[优化结果]如下。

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

第 1 行与第 3 行、第 2 行与第 4 行分别给出#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/VisitTable.lean#L60")[相同信号]。四行都有 $X = 1$ 和 $R = sin chi$。即使读出完整空间形状和一个方向的速率，至少有一对访问无法区分而总量不同。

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

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L80")[联合证明]把同一解的场方程、能量条件、相同输入和严格正的误差下界连在一起。因此给标尺另附一个守恒信息总和仍无法补足遗漏的方向。
]

#pagebreak()

// 53.5　达到下界的方向
#sheet(13.7pt,15.3pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 53.5　达到下界的方向
]
取 $lambda = 3 \/ 40$。这可以在赤道选择 $r = 37 \/ 120$ 实现。两个信号 $83 epsilon.alt \/ 40$ 和 $77 epsilon.alt \/ 40$ 不同。定义一个只使用原始速率的函数，在每个信号处返回对应两个真值的算术平均，在其余输入处任取值。由式（218），此时两个间距相同，故四个误差都等于式（217）的右端。结合#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L55")[取等构造]，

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

#strong[三个可分开的检验。] 第一，检查是否有两个历史态在一个切片上的所有检验都相同，却在其他切片上有可观测的差别。若有，定理 35 所用的可辨识条件失败。第二，用其他位置的标尺检验式（170）的方向和位置依赖。若不符，两个读数不足以重建整个速率场。第三，在已核实前提的范围内用式（209）传播读数误差，再与直接曲率测量比较。实际检验还须独立评估标定和几何误差。

#strong[机器审查的范围。] Lean 检查了状态判据、速率读数、显式分量方程、矩估计、扫描下界、取等曲线与误差证明。把抽象曲面数据解释为光滑嵌入，应用球面等周不等式和面积公式，以及把制备、时钟、引力标定落实到实验，仍依赖正文列出的几何和物理依据。

#strong[范围外。] 离开圆访问、改变空间形状族或改变总量的定义后，式（203）需要重新论证。第 53 节排除了一个特定的单读数方案，未排除以完整方向场为输入的理论。量子几何若没有共同的切片和可比较标尺，还需另行定义这些输入。
]

#pagebreak()

// 55　第四部分　隔离、方向与剪切
#sheet(13pt,10pt,16pt)[
= 55　第四部分　隔离、方向与剪切
第 53 节的单根标尺漏掉了方向。即使补齐所有方向，仍要问另一件事。把两套初始制备放在没有外界的同一个物理理论中，如果它们在一个时刻给出完全一样的数据，它们以后会分开吗？

先把三个命题写开。$I_s \( p \, q \)$ 是式（53）在切片 $s$ 上的最优增益，$I_(upright(h))$ 允许全部历史检验。用 $S_(s \, c) \, O_(s \, c)$ 表示带六个方向偏置 $c$ 的两种增益。最后一行的 $E$ 需要另行规定读数程序。

$ S_(s \, c) + O_(s \, c) = I_s \, #h(2em) I_s = I_(upright(h)) \, $

$ \[ thin forall i \, med ell_i \|_(\[ s \, t \]) = upright(c o n s t .) thin \] med arrow.r.double med E \( t \) = E \( s \) . $

第一式是同一次实验的正交分解。第二式需要证明任一时刻都保留跨时关联。第三式还需要引力单位和整体规则。以下分别让这三步接受反例检验。

#strong[本部分的路线。] 先给出无外源的引力分叉，再提出逐层约束内耦合的原理并证明精确阈值。接着用六个方向测量剪切，比较经典与量子读数。最后把整个过程用于两个封闭时空模型。空间静止仍指各个随体方向的长度在一个时间区间内固定，允许物质场随时间变化。

== 55.1　两条阅读路径
若关心普适性，可从定理 52 的共同过去开始，再读定理 72 的同一圆三球、定理 77 的零点和定理 85 的非紧端。这四项分别检验可辨识性、唯一性、非零性和有限性。修补其中一项不会自动修补其余三项。

若关心正面推导，定理 54、55 建立动力学条件，定理 61、62 给出守恒与读数反演，定理 66 把反演接到引力质量。定理 82 再从特定物质场方程出发，定理 84 给出一族可直接代入的解。各步的物理输入在附录 B 中与证明的参数逐项对应。
]

#pagebreak()

// 56　无外源也可能有相同的过去
#sheet(12.85pt,9.1pt,14pt)[
= 56　无外源也可能有相同的过去
取周期空间 $T^3$，度规 $- d t^2 + a^2 \( t \) d upright(bold(x))^2$，令 $8 pi G = 1$。物质是空间均匀的正则实标量场。写 $H = dot(a) \/ a \, med y = dot(phi.alt)$。指定一个对所有解相同的势。对任意实数 $x$ 令

#numberedeq("220")[$ q = \( max { x \, 0 } \)^(1 \/ 4) \, quad f = - 1 - 8 / 7 x q^3 \, quad V \( x \) = 3 f^2 - 8 x q^2 . $]

场方程含有#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Potential.lean#L86")[连续的导数] $V' \( x \) = - 12 f q^3 - 12 q^2$。在零点，两项的差商极限可直接由幂次算出。$V'$ 在这里#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Failure.lean#L19")[不满足局部利普希茨条件]，因为在 $x = u^4 \, med u arrow.b 0$ 时其主项是 $- 12 u^2$。

密度与压强分别为 $rho = y^2 \/ 2 + V$ 和 $p = y^2 \/ 2 - V$。对 $x gt.eq 0$，乘开得

#numberedeq("221")[$ V - 13 / 7 = 192 / 49 q^14 + 8 / 7 \( q - 1 \)^2 sum_(j = 0)^5 \( j + 1 \) q^j med gt.eq 0 . $]

另一侧 $V = 3$。故所有均匀初值都满足#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Torus.lean#L28")[主导能量条件] $rho gt.eq \| p \|$。分叉并不依赖负密度、开边界或随时间切换的外源。这个能量条件只是检验反例的性质，后面的称序证明不用它。

== 56.1　等待时间是解的参数
写出带约束的方程，所有导数均对固有时间求取。

#numberedeq("222")[$ 3 H^2 = rho \, quad 2 dot(H) = - 3 H^2 - p \, quad dot(y) = - 3 H y - V' \( phi.alt \) . $]

任选 $b in bb(R)$，置 $u = \( t - b \)_(+)$。下列各函数在拼接处也满足方程。

#numberedeq("223")[$ phi.alt = u^4 \, quad y = 4 u^3 \, quad H = - 1 - 8 / 7 u^7 \, quad a = exp \( - t - u^8 \/ 7 \) . $]

#strong[核对。] 在解上 $q = u \, med f = H$，所以 $y^2 \/ 2$ 恰与势的最后一项抵消。再用 $dot(H) = - 8 u^6$ 和 $dot(y) = 12 u^2$ 得后两式。拼接处只对 $u$ 的二次以上幂求导，左右导数重合。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Torus.lean#L46")[标量方程与约束]以及#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/ScalarRicci.lean#L28")[迹反演的全部十六个里奇分量]均通过验证。

取 $b < c$。对 $t lt.eq b$，两解的完整均匀初值 $\( a \, H \, phi.alt \, y \)$ 都是 $\( e^(- t) \, - 1 \, 0 \, 0 \)$。到 $t = c$ 时，空间体积、伸缩率和场值都不同。固定早期的同一钟面后，这些差异可用固有时间间隔和物理读数指认。参数 $b$ 从未进入作用的势或方程。
]

#pagebreak()

// 56.2　改写两个分量的限制
#sheet(13pt,10pt,16pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 56.2　改写两个分量的限制
]
#statement[#strong[定理 52（相同过去的障碍）。] 允许仪器任取设置，读入直至当前的全部记录。若两记录相同则两项之和为零，不同则严格为正。对式（223）的两支，这样的和不可能在所有时刻相等。]

#strong[证明。] 两记录先相同后不同，直接代入#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/NoGo.lean#L26")[这两个要求]即可。对式（53）的点制备可得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/ScalarRicci.lean#L38")[更强的数值结论]。若 $s lt.eq b < c$，任意方向与偏置均给出

#numberedeq("224")[$ S_s + O_s = 0 \, #h(2em) S_c + O_c = 1 \/ 2 . $]

#graphic("figures/directional-branch.svg")[图 19　同一势、同一过去。两条曲线的分离可由标量场和空间变化率分别检验。]

把将来的支号写入过去的记录，需要额外的物理自由度。这里允许 $C^1$ 势，故此例不涉及满足通常适定性假设的爱因斯坦物质定理。它定位的是从“无外界”到“不同历史总能区分”之间缺少的假设。

#strong[反例的量词。] 每个给定时刻可以使用不同的仪器，甚至可以保留每次过去测量的结果。只要两套过去记录相同时总增益为零，仪器改变就无法消除这个矛盾。若一开始只把按给定初值唯一演化的系统称为孤立，当然能排除该例，但此时唯一性已有独立的来源。
]

#pagebreak()

// 57　从物理隔离到历史态可辨识性
#sheet(13pt,10pt,16pt)[
#metadata("coupling") <coupling>
= 57　从物理隔离到历史态可辨识性
== 57.1　逐层响应原理
先独立列出系统的场、外部输入和时钟。每个层次 $n = 0 \, 1 \, dots.h$ 有一族归一化读数 $X_(n i) \( t \)$，范数不大于一。层次可以表示支撑集的大小、乘积的阶数或分辨率。一个层次允许任意多的指标 $i$。层次和归一化须在比较态之前规定。

在每个有限时间窗，提出如下#strong[内耦合原理]。取正且不减的 $w_n$。每个读数的内部导数能在范数下由同一时刻的下一层逼近。用 $P_(n i)$ 表示与外界的耦合项，横线表示范数闭包，和为任意有限和。

#numberedeq("225")[$ dot(X)_(n i) - P_(n i) in overline({sum_k c_k X_(n + 1 \, j_k) : med c_k in bb(R) \, med sum_k \| c_k \| lt.eq w_n}) . $]

#numberedeq("226")[$ sum_(n = 0)^oo 1 / w_n = oo . $]

物理隔离给出 $P = 0$。式（225）与（226）另由相互作用范围和强度检验。它们没有引用两个时刻的态、历史反演或能量。这个表述允许时变的内耦合。我们将证明第二个条件正好是凭这些上界作普遍保证的阈值。

#strong[如何独立检查。] 若内部方程在第 $n$ 层只含至多 $m_n$ 项，且归一化后每个系数的绝对值至多为 $a_n$，可先取上界 $m_n a_n$。其截至当前层的最大值加一给出一个正的不减包络。直接用这个包络检查式（226），无需先求解任何两个制备之间的时间演化。

计数得到的上界太大时，可用项之间的抵消改进它。某个粗略估计不满足式（226）只说明该估计不够用。下文的反例针对一整类方程的统一保证。
]

#pagebreak()

// 57.2　一个有限层次的误差估计
#sheet(12.85pt,9.1pt,14pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 57.2　一个有限层次的误差估计
]
先用实数差异量 $d_(k i)$，其绝对值不超过一。设 $J_(s t)$ 是以 $s \, t$ 为端点的闭区间。假设只要下一层在 $J_(s t)$ 上的所有差异均有上界 $M gt.eq 0$，就有

#numberedeq("227")[$ \| d_(k i) \( t \) - d_(k i) \( s \) \| lt.eq w_k \| t - s \| M . $]

该式要求对窗内一切子区间成立。零输入与相应的逐点导数界由#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Locality.lean#L41")[双向中值估计]给出此式。稍后还会从式（225）直接导出它。

定义 $B_n \( s \)$ 为对所有 $k \, i$ 都有 $\| d_(k i) \( s \) \| lt.eq 2^(k - n)$。由于归一化，只需对 $k < n$ 控制误差。置 $delta_n = 1 \/ \( 4 w_n \)$。

#statement[#strong[定理 53（有限精度下的传播）。] 对非负整数 $n \, m$，有]

#numberedeq("228")[$ B_(n + m) \( s \) \, quad \| t - s \| lt.eq sum_(k = n)^(n + m - 1) delta_k quad arrow.r.double quad B_n \( t \) . $]

特别地，若 $0 < w_k lt.eq C \( k + 1 \)$，则对 $n gt.eq 1$ 有

#numberedeq("229")[$ B_(n 2^m) \( s \) \, quad \| t - s \| lt.eq m \/ \( 8 C \) quad arrow.r.double quad B_n \( t \) . $]

== 57.3　每次下降一层
#strong[证明。] 假设 $B_(n + 1) \( s \)$ 且 $\| t - s \| lt.eq delta_n$。先在整段上用粗界 $\| d_(k i) \| lt.eq \( 2^(- n) + A \) 2^k$，可从 $A = 1$ 开始。对 $k < n$，用 $w_k lt.eq w_n$ 和式（227），对段上每个 $u$ 得

#numberedeq("230")[$ 2^(- k) \| d_(k i) \( u \) \| lt.eq 2^(- n - 1) + 1 / 4 thin 2 \( 2^(- n) + A \) = 2^(- n) + A \/ 2 . $]

在 $k gt.eq n$ 时单位界已足够。故可在同一区间反复#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Threshold.lean#L77")[减半余项]。令余项趋零，得到 $B_n \( t \)$。把区间按所需时长#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Arrival.lean#L33")[分段]，从大层号往下使用这个结论就证明了式（228）。没有交换无限次求导与求和。

线性上界下，从 $n$ 到 $2 n - 1$ 的每项至少是 $1 \/ \( 8 C n \)$。每个倍增区段贡献至少 $1 \/ \( 8 C \)$，反复使用便得式（229）。

#strong[严格结论。] 若初始差异全为零，对任意 $n$ 都能用式（226）找到覆盖给定时距的有限 $m$。故 $B_n \( t \)$ 对每个 $n$ 都成立。固定 $k$ 再令 $n$ 趋于无穷，得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Arrival.lean#L73")[全部差异为零]。同一证明对过去和未来都适用。
]

#pagebreak()

// 57.4　上界允许多快的内耦合
#sheet(12.75pt,8.7pt,13pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 57.4　上界允许多快的内耦合
]
#statement[#strong[定理 54（普遍保证的精确阈值）。] 固定正且不减的 $w_n$。下列条件等价。]

#strong[甲。] 式（226）成立。

#strong[乙。] 每个有单位界、可微、满足式（227）所用逐点导数界的零输入实数系统，只要某时刻全为零，就一直为零。

#strong[丙。] 在任意复 $C^(*)$ 代数中，满足式（225）的归一化零输入场若在一个时刻全属于某一闭实星子代数，以后和以前也全属其中。

#strong[充分性。] 乙已证。对丙，将算符空间视为实赋范空间，取模该闭子空间的商映射 $T$。它是压缩。置 $d_(k i) = norm(T X_(k i))$。由式（225），若下一层被 $M$ 控制，则

#numberedeq("231")[$ norm(T dot(X)_(k i)) lt.eq w_k M \, quad \| d_(k i) \( t \) - d_(k i) \( s \) \| lt.eq norm(T X_(k i) \( t \) - T X_(k i) \( s \)) . $]

先对有限和用三角不等式，再取范数极限。对向量曲线使用中值界即得式（227），无须在零点对范数求导。初始商为零，故#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Subspace.lean#L47")[始终为零]。

== 57.5　无限层次的反例
#strong[必要性。] 若式（226）的级数收敛，令 $T_n = sum_(j gt.eq n) 2 \/ w_j$。取 $r \( x \)$ 在 $x lt.eq 0$ 时为零，在 $0 < x < 1$ 时为 $3 x^2 - 2 x^3$，在 $x gt.eq 1$ 时为一。置

#numberedeq("232")[$ x_n = 1 / 2 w_n \( t - T_(n + 1) \) \, quad d_n = r \( x_n \) \, quad a_n = 1 / 2 w_n r' \( x_n \) . $]

在 $a_n eq.not 0$ 的时段，$d_(n + 1) = 1$。因此 $dot(d)_n = a_n \( t \) d_(n + 1)$，且 $0 lt.eq a_n lt.eq w_n$。全零解和这个非零解服从#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Cascade.lean#L76")[同一组齐次方程]。在零时刻所有分量为零，到 $T_0$ 时第零层为一。

#graphic("figures/directional-cascade.svg")[图 20　左图为几何级数例子的上升段。右图比较两组耦合界所需的累计时间。]

将 $d_n$ 乘以 $bb(C)^2$ 中的投影 $\( 0 \, 1 \)$。初值都在两坐标相等的子代数内，后来#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Binary.lean#L55")[离开它]。乙、丙均失败。阈值针对该类的统一保证。某个具体系统可以有更好的界，或受其他约束而唯一。
]

#pagebreak()

// 58　如何辨认整个历史
#sheet(12.85pt,9.1pt,14pt)[
= 58　如何辨认整个历史
== 58.1　从一次切片到跨时乘积
预先选定带单位的历史 $C^(*)$ 代数 $frak(A)$。取实星同态 $j_s : frak(B)_s arrow.r frak(A)$ 描述有单位的切片读数。作两项运动学要求。第一，当下的每个场都能由当下切片读数逼近。第二，所有时刻的场共同生成历史代数，生成时允许实线性组合、乘积、伴随、单位与范数极限。若需要虚数单位，可将它列入常数场。

#statement[#strong[定理 55（物理隔离与历史态）。] 在上述运动学下，若每个有限时间窗都满足逐层响应原理，则物理隔离推出]

#numberedeq("233")[$ overline(j_s \( frak(B)_s \)) = frak(A) \, #h(2em) p compose j_s = q compose j_s med arrow.r.double med p = q . $]

#strong[证明。] 对固定 $s$，用定理 54 的丙，取闭子代数为左边的闭包。每个时刻的每个场都落在其中，故#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Histories.lean#L44")[生成条件给出第一式]。对全体态，正性与归一性推出自伴读数满足 $\| p \( X \) \| lt.eq norm(X)$。用 $X + X^(*)$ 对称化逼近列，得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/ClosedRange.lean#L53")[第二式]。这里态的相等按全部自伴检验判定。

== 58.2　哪些信息真的由隔离传递
历史包含多时刻乘积。若只知每个时刻的单点均值相同，两个联合分布仍可能不同。式（233）把每个有序乘积都放入同一个切片闭包。它没有假定这些乘积的期望已在切片上测出。这与代数量子场论的时间切片条件 \[31,39\] 有关。这里切片生成性是一个有条件的结论。

由定理 35 的全态判据，任取两制备 $p \, q$ 与钟面 $s \, t$，

#numberedeq("234")[$ I_s \( p \, q \) = I_(upright(h)) \( p \, q \) = I_t \( p \, q \) . $]

这一步传递的是式（53）的#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Histories.lean#L62")[最优增益]。它没有规定某个具体实验的两项如何分配，也没有把信息单位换算为焦耳。区别两制备的历史检验存在时，#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Conservation.lean#L60")[所保存的参照严格为正]。若两制备相同，零和同样守恒，却不能用作除数。

#strong[独立性检查。] 无外界输入、内耦合界和场表的完整性承担不同任务。若把一个未列出的独立二值系统附在历史上，式（225）可原样保持，生成条件却会失效。若容许分叉，式（224）直接否定式（234）。两种失败均可在引入引力质量之前发现。
]

#pagebreak()

// 58.3　局部量子相互作用
#sheet(12.75pt,8.7pt,13pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 58.3　局部量子相互作用
]
考虑海森堡读数 $X$，令 $ℏ = 1$。在时刻 $t$，只有有限个自伴局部项 $H_alpha$ 直接作用于此读数。它们可以依赖时间和位置。要求每个相交区域的联合局部代数包含相应的一对算符，且其整个单位球由下一层读数覆盖。

#numberedeq("235")[$ dot(X) = P + sum_alpha i \[ H_alpha \, X \] \, #h(2em) 2 sum_alpha norm(H_alpha) lt.eq C \( n + 1 \) . $]

#statement[#strong[定理 56（局部量子系统）。] 若式（235）对每层的所有读数在每个窗内有公共 $C > 0$，满足第 58.1 节的运动学且外部输入为零，则式（233）与（234）成立。]

#strong[证明。] $norm(X) lt.eq 1$ 时，$norm(i \[ H_alpha \, X \]) lt.eq 2 norm(H_alpha)$。非零项除以此上界便是下一层中的一个元素。零项可以略去。这给出#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Commutator.lean#L50")[式（225）]，再用#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Stability.lean#L56")[线性界的发散性]和定理 55。

例如有界度图上，每步至多多接触一个格点的双体作用，可按支撑点数分层。每点接触数和局部范数有共同界即可。与局域传播速度估计 \[40\] 不同，这里估计的是从高阶数据传入低阶读数的误差。无须全空间哈密顿量求和收敛。

== 58.4　时变二次方程与不交换的读数
在有限窗内按一个公共常数缩放基本场 $z_i$，使其范数不大于一。隔离之后，假设每个导数可写为常数、一次项和有序二次项的有限实线性组合，系数绝对值之和不超过 $C$。允许改变系数而不交换乘法次序。

#statement[#strong[定理 57（二次场的切片生成性）。] 若当下能读出当下的基本场，且所有时刻的基本场共同生成历史，则单个切片足以区分历史态。]

#strong[证明。] 第 $n$ 层列出长度至多 $n + 1$ 的有序乘积，包括空积。由乘法范数界，这些读数自动归一。对长度 $m$ 的乘积逐项求导，

#numberedeq("236")[$ frac(d, d t) \( z_1 dots.h.c z_m \) = sum_(j = 1)^m z_1 dots.h.c z_(j - 1) dot(z)_j z_(j + 1) dots.h.c z_m . $]

每项长度至多 $m + 1$，合计系数不超过 $m C$。由此#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Quadratic.lean#L33")[建立逐层响应]，用定理 54 即可。起点乘积属于同一闭子代数，终点取一次项并撤销缩放。每个时间窗可重新归一。

下文四个引力变量的实方程具有这个形式。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/EinsteinModel.lean#L48")[按指定次序相乘的算符模型]也满足结论。这个推广只研究代数动力学。它没有给出量子引力的约束代数或物理态空间。
]

#pagebreak()

// 58.5　从经典轨道到全部概率律
#sheet(12.85pt,9.1pt,14pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 58.5　从经典轨道到全部概率律
]
有时瞬时状态是实赋范空间中的一点。设两条可微曲线有相同的连续时钟因子 $N$ 和相同输入 $P$，内部向量场 $F$ 为 $C^1$。

#numberedeq("237")[$ dot(x) = N F \( x \) + P \, quad dot(y) = N F \( y \) + P \, quad norm(dot(x) - dot(y)) lt.eq C norm(x - y) . $]

#strong[推导。] 有限窗内每一时刻连接 $x \, y$ 的线段的并是紧集，因为它是两个紧区间乘积的连续像。$D F$ 与时钟因子在所需集合上有界。逐段用中值估计即得最后一式。把差向量缩到单位球，每层重复同一个范数，取常数耦合界。由式（227）的证明，#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Cauchy.lean#L20")[一点相同便处处相同]。此处甚至允许相同的已知外源。孤立时取零。

#statement[#strong[定理 58（从轨道到制备）。] 令 $Omega$ 为不同物理历史组成的标准博雷尔空间。若切片映射 $f_s$ 可测、单射，取值空间有可数分离族，则对任意概率律 $p \, q$ 成立式（234），且两概率律不同时共同增益为正。]

== 58.6　概率反演与正参照
#strong[证明。] 由可测嵌入定理 \[38\]，$f_s$ 到其像有#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/View.lean#L31")[可测逆]。将概率律推到像上，再推回，恰得

#numberedeq("238")[$ \( f_s^(- 1) \)_(*) \( f_s \)_(*) p = p \, #h(2em) \( f_s \)_(*) p = \( f_s \)_(*) q med arrow.r.double med p = q . $]

通过两次复合，全部有界可测预测函数在两端一一对应。两制备下的一次矩、二次矩和增益上确界均相同。Lean 在实际像空间构造了#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/View.lean#L66")[这种实验]。

若两测度不同，取概率不同的可测事件 $B$。信号读数取 $2 upright(bold(1))_B - 1$，其平方恒为一。把它乘以两概率之差并在对照臂用零，代入式（53）得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/EventTest.lean#L50")[直接下界]

#numberedeq("239")[$ I_(upright(h)) \( p \, q \) gt.eq 1 / 2 \[ p \( B \) - q \( B \) \]^2 > 0 . $]

下文不用先验单射。先在同一方程与同一时钟下证明两套引力和物质数据若在一点相同，整个记录就相同。只有此后才应用定理 58。不同表述同一物理历史的坐标标签应先去除。
]

#pagebreak()

// 59　把所有方向放入同一次实验
#sheet(12.75pt,8.7pt,13pt)[
= 59　把所有方向放入同一次实验
== 59.1　从物理长度到变化率张量
在一个带标记的空间点固定一张时刻切片。采用沿单位时间法向传递的随体坐标，时钟因子为 $N > 0$。写 $h$ 为空间度规，$R > 0$ 为当下独立测得的参考长度。用于曲面时取面积半径。在该点选 $h$ 的正交单位标架。以下时间微分先固定材料向量，最后在该标架表示。

#numberedeq("240")[$ K = frac(R, 2 N) partial_t h \, #h(2em) ell_d = sqrt(h \( d \, d \)) \, #h(2em) d^top K d = R / N thin partial_t log ell_d . $]

末式对当下单位方向 $d$ 成立。由 $2 ell_d dot(ell)_d = dot(h) \( d \, d \)$ #link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Lengths.lean#L92")[直接得到]。这样规定的 $K$ 无量纲，膨胀取正。采用其他坐标时应先扣除标记漂移造成的度规变化。

#numberedeq("241")[$ theta = 1 / 3 "tr" K \, #h(2em) sigma = K - theta upright(bold(1)) \, #h(2em) d^top K d = theta + d^top sigma d . $]

这里 $theta$ 是通常体膨胀率的三分之一乘以 $R$。给定体积的整个历史最多直接提供迹的信息。剪切有五个独立分量。即使体积不变，剪切也可以非零。

== 59.2　六条正二十面体轴线
令 $g = 1 \/ sqrt(5) \, med p = \( 1 - g \) \/ 2 \, med q = \( 1 + g \) \/ 2$。按循环次序 $\( i \, j \) = \( 1 \, 2 \) \, \( 2 \, 3 \) \, \( 3 \, 1 \)$，选定六条无向直线。方向的标记在装置中保留。

#numberedeq("242")[$ d_(i j)^plus.minus = sqrt(p) thin e_i plus.minus sqrt(q) thin e_j \, #h(2em) x_(i j)^plus.minus = p K_(i i) + q K_(j j) plus.minus 2 g K_(i j) . $]

#graphic("figures/directional-frame.svg")[图 21　六条直线给出六个带标记的伸缩率。反转标尺两端不改变二次型。]

因为 $p + q = 1 \, med p q = g^2 = 1 \/ 5$，每个向量均为单位向量，任意两条不同直线的夹角余弦的绝对值均为 $g$。式（242）由#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Icosahedron.lean#L77")[二次型展开]和#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/RodExperiment.lean#L38")[实际标尺的读数]得到。这一构形与球面设计 \[41\] 有关。下面的系数和反演均可直接核算。
]

#pagebreak()

// 59.3　为何六根标尺覆盖全部方向
#sheet(12.85pt,9.1pt,14pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 59.3　为何六根标尺覆盖全部方向
]
#statement[#strong[定理 59（方向反演与客观性）。] 映射 $K mapsto x$ 为双射。六个读数的均值是 $theta$。均方值只依赖迹和剪切的大小。]

#numberedeq("243")[$ Q \( x \) = 1 / 6 sum_(j = 1)^6 x_j^2 = frac(\( "tr" K \)^2 + 2 norm(K)_F^2, 15) = theta^2 + 2 / 15 norm(sigma)_F^2 . $]

#strong[证明。] 依次令 $a \, b \, c$ 为三组正负方向的两数均值。用 $\( p + q \, p q \) = \( 1 \, 1 \/ 5 \)$ 解循环的三个线性方程，得

#numberedeq("244")[$ K_11 = frac(3 - 5 g, 4) a - 1 / 2 b + frac(3 + 5 g, 4) c \, quad K_12 = frac(5 g, 4) \( x_12^(+) - x_12^(-) \) . $]

其余分量循环替换。代回即得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Icosahedron.lean#L97")[左逆]与#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Icosahedron.lean#L103")[右逆]。这个线性步骤甚至适用于任意实向量空间中的分量。对实数分量，先对每对平方求和，交叉项消去，再用 $p^2 + q^2 = 3 \/ 5$，即得式（243）。

对正交变换，迹与平方的迹不变，故#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Objectivity.lean#L32")[均方不变]。各个带标记的分量仍能分辨方向。均方的客观性与方向的可恢复性可以同时成立。

== 59.4　为什么选这六条线
#statement[#strong[定理 60（六方向的最优条件数）。] 记任意六条单位方向给出的等权均方为 $Q_D \( K \)$。若对所有实对称张量有]

#numberedeq("245")[$ a norm(K)_F^2 lt.eq Q_D \( K \) lt.eq b norm(K)_F^2 . $]

则 $a lt.eq 2 \/ 15 \, med b gt.eq 1 \/ 3$。式（242）同时取到这两个最优界。以弗罗贝尼乌斯范数和均方根为两端范数，最小条件数为 $sqrt(5 \/ 2)$。

#strong[证明。] 在单位矩阵上试验即得第二个不等式。为证第一个，取五个无迹矩阵。令 $D = "diag" \( 1 \, - 1 \, 0 \)$ 和 $E = "diag" \( 1 \, 1 \, - 2 \)$。另三个 $F \, L \, M$ 分别在一对对称的非对角位置取一，其余为零。对任一单位方向展开四次式，再取平均，得到

#numberedeq("246")[$ 3 \[ Q_D \( D \) + Q_D \( F \) + Q_D \( L \) + Q_D \( M \) \] + Q_D \( E \) = 4 . $]

五个平方范数按上式加权的和为 $30$，故 $30 a lt.eq 4$。式（243）及 $norm(K)_F^2 = 3 theta^2 + norm(sigma)_F^2$ 给出#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/TightFrame.lean#L32")[取等设计]。这项最优性比较线性方向测量。下一节还要计算增益读数引入的误差。
]

#pagebreak()

// 60　方向称序信息的定义
#sheet(12.75pt,8.7pt,13pt)[
#metadata("directions") <directions>
= 60　方向称序信息的定义
== 60.1　先选预测模板，再抽取方向
沿用式（53）的信号臂与对照臂。对照臂等概率抽取六个方向之一，把该臂的读数 $B$ 乘以 $x_j - c_j$。偏置 $c$ 由装置预设。两臂使用同一对制备。预测函数须在抽取方向之前选好，方向抽样与被评分的标签和制备独立。

令 $Q_(upright(p))$ 为汇总制备下的预测二次代价。由二次齐次性，#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Gains.lean#L27")[实际的平均代价]为

#numberedeq("247")[$ 1 / 6 sum_j Q_(upright(p)) \( \( x_j - c_j \) B \) = D_c Q_(upright(p)) \( B \) \, #h(2em) D_c = Q \( x - c \) . $]

把式（55）的代价改为 $\[ Q_(upright(p)) \( A \) + D_c Q_(upright(p)) \( B \) \] \/ 2$，信号泛函仍为 $L \( A \) \/ 2$。定义#strong[对称结构信息]为在 $A = B$ 模板内的最优增益，#strong[有序结构信息]为相对于该模板的最小剩余可预测增益，先对残差读数取上确界再对模板取下确界。

在等权坐标中，这个模板的反射轴斜率是 $sqrt(D_c)$。先逐方向优化再取平均会得到另一实验。这里的方向设置须通过物理标尺输入。装置没有从制备本身猜测度规。

== 60.2　对称与有序如何交换
#statement[#strong[定理 61（方向称序守恒）。] 上述两项非负。对每个切片和每次设置，]

#numberedeq("248")[$ S_(s \, c) = frac(I_s, 1 + D_c) \, #h(2em) O_(s \, c) = frac(D_c I_s, 1 + D_c) \, #h(2em) S_(s \, c) + O_(s \, c) = I_s . $]

取 $c = 0$，由式（243）得到

#numberedeq("249")[$ O_(s \, 0) / S_(s \, 0) = theta^2 + 2 / 15 norm(sigma)_F^2 \, #h(2em) I_s > 0 . $]

在定理 55 的条件下，不同时间与不同设置的和都等于同一历史增益。对全体态要求相对历史的这个等式，恰等价于切片可辨识性。

#strong[证明。] 令对照坐标变为 $sqrt(D_c) B$，用式（55）的残差实验求#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Gains.lean#L34")[两次优化]。即使 $D_c = 0$，在信号臂自由选取、在对照臂置零仍可达到同一上确界。跨时结论用式（234），逆向结论用#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Conservation.lean#L49")[定理 35 的判据]。

当参照为正时，#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Gains.lean#L47")[零偏置的有序增益为零恰当且仅当张量为零]。这是瞬时静止判据。结论与宇宙的热力学熵无关。历史实验也未宣称存在脱离制备选择的唯一信息数值。
]

#pagebreak()

// 60.3　有参照时的七组读数
#sheet(12.85pt,9.1pt,14pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 60.3　有参照时的七组读数
]
在早期保存一次和 $i > 0$。后期仅传送对称增益。令 $e_j$ 现在表示六维偏置空间的单位向量。每一组偏置在相同事件使用同一张量。重复试验确定理论增益。

#statement[#strong[定理 62（有参照时的最小组数）。] 对任意实对称三维张量，在式（248）的固定偏置实验中，七组足够且必要。取零和六个单位偏置，有]

#numberedeq("250")[$ D_c = i \/ S_(t \, c) - 1 \, #h(2em) x_j = frac(1 + 6 \( D_0 - D_(e_j) \), 2) . $]

#strong[证明。] 由#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Conservation.lean#L56")[跨时传递]，$I_t = i$。减去两个平方距离，交叉项保留所求的带符号分量。式（244）给出#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Gains.lean#L66")[全部张量]。

若至多六个偏置，取其中一个为基点 $b$，其余与它的差至多张成五维。选一个非零正交向量 $v$。两点 $b + v \, b - v$ 到所有偏置的距离相同。由式（244）的满射性，两者都是#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Gains.lean#L70")[不同的可行张量]，连同时传送两项也分不开。

这里计数的是同一装置的偏置组数。题目若只求一个特定平面上的行列式，或事先知道两个特征值相同，最小组数可以改变。

== 60.4　守恒参照究竟节省多少
#statement[#strong[定理 63（无参照时的第八组）。] 若 $I_t > 0$ 未知且只收到对称增益，普遍恢复实张量所需的预设偏置恰为八组。七组任取也不行。]

#strong[充分性。] 对式（250）增加 $- e_1$。三个倒数的二阶差消去所有张量分量，得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Calibration.lean#L93")[现场参照]

#numberedeq("251")[$ I_t^(- 1) = 3 (1 / S_(t \, e_1) + 1 / S_(t \, - e_1) - 2 / S_(t \, 0)) . $]

#strong[必要性。] 若七个偏置在一个仿射超平面内，沿用反射。否则相减所得的六个线性方程有唯一解，给出#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Reflection.lean#L19")[外接球心] $o$。设 $Q \( o - c \) = r$ 对所有这些偏置成立。选 $Q \( z \) = \( 1 + r \) \/ 2$。在 $x = o + z \, med y = o + 2 z$ 上逐项展开得

#numberedeq("252")[$ 1 + Q \( y - c \) = 2 \[ 1 + Q \( x - c \) \] . $]

分别取 $I_t = 1 \/ 4 \, 1 \/ 2$，七个对称增益全相同。两种参照都能在#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Calibration.lean#L25")[四点制备]中实现。于是一个过去的守恒和恰好替代一个当前设置。若能同时取得当前的两项，相加也能获得参照。
]

#pagebreak()

// 60.5　七组读数的最坏误差
#sheet(12.85pt,9.1pt,14pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 60.5　七组读数的最坏误差
]
#statement[#strong[定理 64（标定误差的最佳常数）。] 设两份资料在七个设置下的 $D_c$ 分别相差不超过 $epsilon gt.eq 0$。对式（250）和（244）输出的张量，有]

#numberedeq("253")[$ norm(K - K')_F^2 lt.eq 225 / 2 epsilon^2 . $]

#strong[证明。] 记零偏置处之差为 $a$，两次恢复的方向读数之差为 $v_j$，和为 $s$。由 $\| v_j - 3 a \| lt.eq 3 epsilon$ 及#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/TightFrame.lean#L44")[逆映射的范数公式]，

#numberedeq("254")[$ norm(K - K')_F^2 = 5 / 4 sum_j v_j^2 - 1 / 8 s^2 lt.eq 135 / 2 epsilon^2 + 45 a^2 - 1 / 8 \( s - 30 a \)^2 . $]

由 $a^2 lt.eq epsilon^2$ 得结论。取两组真实方向数据，前五个分量分别为 $1 \/ 10 plus.minus 3 epsilon$，第六个都为零。零偏置之差为 $epsilon$，各单位偏置之差均为其正负值，且 $s = 30 a$。这给出#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Noise.lean#L53")[精确取等]。

该常数针对换算后的数据。原始增益接近零时取倒数会放大误差。若没有增益下限，不能把同一常数套在原始测量上。

== 60.6　回到四次圆切片访问
第 53 节的同一宇宙在四个时刻出现相同的圆度规。按该节的长度单位与记号，用两个切向和一个径向分量写出赤道处的标记张量。令 $s$ 带符号。

#numberedeq("255")[$ K = "diag" \( v + s \, v + s \, v - 2 s \) \, quad theta = v \, quad Q \( x \) = v^2 + 4 / 5 s^2 . $]

#statement[#strong[定理 65（平均读数的歧义与消除）。] 在前两次访问中，若参照相同，零偏置的称与序逐项相同，而优化总量不同。在定理 45 的扫描及几何条件下，赤道处七个偏置的对称增益与正参照可恢复同一历史中四次访问的优化总量。]

#strong[证明。] 在一般纬度将 $s$ 换成 $s sin^2 chi$，即可核对#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Revisit.lean#L24")[每一方向的真实标尺]。前两次的平均速率相同，剪切反号，所以每个纬度上#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Revisit.lean#L54")[零偏置的两项都相同]。式（249）只保留剪切的平方。

用式（250）取回带符号的 $K$。在赤道读取 $theta \, K_11$，代入式（203）的双标尺规则。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Revisit.lean#L72")[四次均吻合]，且第一次严格大于第二次。此例说明有剪切灵敏度的标量仍会遗漏方向。针对这个受限族，双标尺规则本身更省读数。
]

#pagebreak()

// 61　从方向称序守恒到引力总量
#sheet(12.85pt,9.1pt,14pt)[
= 61　从方向称序守恒到引力总量
== 61.1　曲面需要哪一部分剪切
在任意二面的一点令 $nu$ 为空间单位法向，$u \, v$ 为切平面的正交单位向量。未来法向的无量纲变化率矩阵是 $K$ 的切向限制 $Y$。记 $"cof" K$ 为余因子矩阵。

#numberedeq("256")[$ d_nu \( K \) = det Y = K \( u \, u \) K \( v \, v \) - K \( u \, v \)^2 = nu^top "cof" \( K \) nu . $]

#numberedeq("257")[$ d_nu \( K \) = theta^2 - theta thin nu^top sigma nu + norm(sigma nu)^2 - 1 / 2 norm(sigma)_F^2 . $]

#strong[证明。] 展开两个向量的二次型之积再减混合项的平方，得到对 $u times v$ 的#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Cofactor.lean#L44")[余因子二次型]。由于 $u times v = plus.minus nu$，方向符号消去。把 $K = theta upright(bold(1)) + sigma$ 代入并用无迹性，得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Cofactor.lean#L56")[第二式]。两步都是多项式恒等式，不要求可逆。

在主轴标架中设 $K$ 的特征值为 $r_1 \, r_2 \, r_3$，则#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Cofactor.lean#L50")[方向权重]为

#numberedeq("258")[$ d_nu \( K \) = nu_1^2 r_2 r_3 + nu_2^2 r_3 r_1 + nu_3^2 r_1 r_2 . $]

== 61.2　引力标定从哪里进入
一张二面还给出归一化面积测度、面积半径 $R$、无量纲内禀曲率 $k$ 以及沿空间外法向的无量纲形变 $Z$。这些量由空间度规在面及其邻域上的读数决定。切向标架也由同一标记规则选择。只给同一个面积不能确定这些输入。

独立采用第 38.1 节的局部试验。独立混合与交换约束双线性项。平直二次面片固定零点。弱场圆轨道提供有量纲的比例因子。定理 20 再由极化确定任意输入的响应。它得到

#numberedeq("259")[$ m \( S \, t \) = frac(R, 2 G) ⟨k - det Z + d_nu \( K \)⟩_A = frac(R^3, 2 G) chevron.l cal(K) chevron.r_A . $]

第一式由#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Screen.lean#L52")[标尺和标定试验]合成，第二式用第 38.3 节的高斯方程。即使物质张量为零，时空截面曲率 $cal(K)$ 也可能非零。该质量包含引力贡献。它没有把一个坐标依赖的引力密度逐点加到物质密度上。

这里既不用正则生成元，也不对作用量求时间边界变分。任何保持度规、标记、实验和方程不变的端点项都不改变式（259）。这解决的是该读数规则的端点不变性。整体规则的选择将在闭宇宙中留下可算的差异。
]

#pagebreak()

// 61.3　从六根实际标尺到整体
#sheet(12.85pt,9.1pt,14pt)[
#metadata("newenergy") <newenergy>
#[#show heading.where(level:2):it=>firstsub(it.body)
== 61.3　从六根实际标尺到整体
]
对非空的扫描类 $cal(W)$，固定有序参数集 $J$ 和全部随体标记。每条扫描应按第 39 节覆盖系统。退化端点只在质量真趋于零时填零。令 $m_w \( l \, t \)$ 为第 $w$ 条扫描在 $l$ 处按式（259）得到的曲面质量。假定每一面的被积量可积。

#numberedeq("260")[$ E_(cal(W)) \( t \) = inf_(w in cal(W)) "Var"_J m_w \( dot.op \, t \) med in \[ 0 \, + oo \] . $]

#statement[#strong[定理 66（从标尺到总量的完整推导）。] 采用定理 55 的隔离系统，选一对可由历史检验区分的制备。各面满足第 61.2 节的局部条件与试验。要求度规分量在测量时刻可微，切向标架和补取的第三方向正交归一。则早期的一次和、后期的七组对称增益及空间几何数据足以计算式（260）。各方向长度始终固定时，整个质量剖面和总量都严格守恒。]

本定理中的“整体”沿用第 39 节的可加变差规则。对无限系统，输出可为无穷大。该定理先证明读数相等和变化估计。它不保证每一类都有使下确界取到的扫描。

== 61.4　静态证明的每一步
#strong[第一步，历史。] 定理 55 从内耦合和零输入推出可辨识性。定理 61 使早期参照可用于以后每个方向实验。可分辨的制备保证它为正。这些证明没有使用曲率响应。

#strong[第二步，局部。] 对每条标记向量，按式（240）求长度对数导数。由#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/RodExperiment.lean#L38")[六个物理方向]得到式（242），对这些读数产生的对称增益使用式（250）。复原的 $K$ 的切向限制就是 $Y$。因而三条路径逐面相等，

#numberedeq("261")[$ m_w^(upright(g a i n s)) \( l \, t \) = m_w^(upright(r o d s)) \( l \, t \) = m_w^(upright(c a l)) \( l \, t \) . $]

#strong[第三步，空间静止。] 所有标记向量的长度在整个考察时域固定，包括每个曲面的邻域。由极化恢复双线性度规，故面积测度、$R \, k \, Z$ 固定。时间导数为零给出#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Lengths.lean#L36")[整个张量为零]。即使钟速随时空改变也一样。若仅一瞬导数为零，不能推出这些跨时等式。

#strong[第四步，整体。] 每面质量相同，故同一扫描的所有有限分割和相同。先取上确界再在同一类上取下确界即得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Ledger.lean#L74")[严格守恒]。若已有全套度规，第三步也能直接证明几何总量固定。称序守恒的额外作用在第二步的远端反演中。
]

#pagebreak()

// 61.5　非静态系统及检验的限度
#sheet(13pt,10pt,16pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 61.5　非静态系统及检验的限度
]
在主伸缩轴上若材料度规写成 $sum_j a_j^2 thin eta_j^2$，且共标架随体固定，则 $r_j = R dot(a)_j \/ \( N a_j \)$。代入式（258）和（259），由式（260）得到

#numberedeq("262")[$ E_(cal(W)) = inf_w "Var"_J lr([frac(R, 2 G) ⟨k - det Z + sum_(upright(c y c)) nu_i^2 r_j r_k⟩_A], size: #85%) . $]

若主轴转动，应直接微分材料度规，用式（257）。只微分三个瞬时特征值会遗漏主轴的运动。曲率与面积还依赖尺度的空间分布，因而式（262）通常无法化为体积的一元函数。

令 $Delta = sup_w "Var"_J \[ m_w \( dot.op \, t \) - m_w \( dot.op \, u \) \]$。对各条扫描用变差三角不等式，再取下确界，得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Ledger.lean#L63")[双向界]

#numberedeq("263")[$ E_(cal(W)) \( t \) lt.eq E_(cal(W)) \( u \) + Delta \, #h(2em) E_(cal(W)) \( u \) lt.eq E_(cal(W)) \( t \) + Delta . $]

两式避开无穷减无穷。它们比较已知的几何记录。要从一个时刻预报另一个时刻，还须解动力学。以下先处理量子读数，再对非球对称的封闭宇宙推导可积分的输运方程。

#strong[局部检验。] 设一个面元的法向与第三根主轴重合，三条无量纲主速率依次为 $u \, - u \, 0$。体积变化率为零，但切面贡献为 $- u^2$。若让法向与第一根主轴重合，贡献变为零。两次的式（249）都给出 $4 u^2 \/ 15$。即使已知剪切的范数，仍要保留相对于曲面的方向。

这也说明式（263）中为何出现质量差的变差。只控制最大点值，沿扫描越来越密的振荡仍可能使变差增大。例如在单位区间上，$sin \( 2 pi n l \) \/ n$ 一致趋向零，每个正整数 $n$ 的总变差却都为四。
]

#pagebreak()

// 62　量子方向测量
#sheet(12.75pt,8.7pt,13pt)[
= 62　量子方向测量
== 62.1　含涨落的称与序
取独立制备的探测态 $omega$ 与滤波算符 $B$。沿用第 43 节的乘法次序，令 $b = omega \( B^(*) B \) > 0$。对自伴算符 $X$，记

#numberedeq("264")[$ m \( X \) = omega \( B^(*) X^2 B \) \/ b \, #h(2em) q \( Y \) = 1 / 6 sum_(i = 1)^6 m \( Y_i \) . $]

令 $K$ 的六个独立分量为自伴算符，按式（242）取实线性组合 $Y$。每个副本只测一个指定组合。把式（247）的系数换成 $q \( Y \)$，用完全相同的两个优化定义信息。由#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/QuantumGain.lean#L25")[优化公式]仍有

#numberedeq("265")[$ S = frac(I, 1 + q \( Y \)) \, quad O = frac(I q \( Y \), 1 + q \( Y \)) \, quad S + O = I . $]

仍定义算符均值 $theta$ 和无迹部分 $sigma$。由#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/QuantumFrame.lean#L69")[算符平方的极化]得到

#numberedeq("266")[$ q \( Y \) = m \( theta \) + 2 / 15 (sum_i m \( sigma_(i i) \) + 2 sum_(i < j) m \( sigma_(i j) \)) . $]

证明只展开和与差的平方。交叉项按原次序成对消去。无需迹态，也无需分量彼此对易。右边包含方差，把它写成均值的平方会丢失信息。

== 62.2　全部实数偏置仍有盲点
改记 $K = \( X \, Y \, Z \, P \, Q \, T \)$，依次表示三个对角和三个循环非对角元。用 $L \( K \)$ 表示式（242）的六个读数。固定第三方向为面法向。需要恢复的量是

#numberedeq("267")[$ d = m \( \( X + Y \) \/ 2 \) - m \( \( X - Y \) \/ 2 \) - m \( P \) . $]

在对易的确定性极限中，这是 $X Y - P^2$。一般情形会取 $X Y$ 与 $Y X$ 的对称组合。两者都在滤波算符之间。

#statement[#strong[定理 67（同一滤波下的不可辨识性）。] 即使知道所有实六维偏置下的两项增益和正参照，也不能普遍恢复式（267）。]

#strong[证明。] 取二能级完全混合态、单位滤波。用泡利矩阵 $A = sigma_x \, med C = sigma_z$，有 $A^2 = C^2 = 1$ 且 $A C + C A = 0$。令

#numberedeq("268")[$ K_1 = "diag" \( A \, A \, C \) \, quad K_2 = "diag" \( A \, C \, A \) \, #h(2em) \( d_1 \, d_2 \) = \( 1 \, 0 \) . $]

各方向均值为零，故偏置仅#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Offsets.lean#L40")[增加均方偏置] $Q \( c \)$。两个未偏置的均方都为 $11 \/ 15$。因而#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Pauli.lean#L75")[全部偏置曲线相同]，指定平面上的结果却不同。
]

#pagebreak()

// 62.3　偏置曲线留下多大的不确定性
#sheet(13pt,10pt,16pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 62.3　偏置曲线留下多大的不确定性
]
#statement[#strong[定理 68（精确区间与最小最大误差）。] 给定 $q = q \( L \( K \) \)$，任意滤波下都有]

#numberedeq("269")[$ - 15 / 4 q lt.eq d lt.eq 9 / 4 q \, #h(2em) \| d + 3 / 4 q \| lt.eq 3 q . $]

对单位滤波下共同的中心化曲线 $c mapsto q + Q \( c \)$，整个闭区间都可取到。仅用这条曲线预测的最优最坏绝对误差是 $3 q$。

#graphic("figures/directional-quantum.svg")[图 22　相同的偏置曲线对应一整段曲率读数。中点到端点的距离给出最坏误差。]

#strong[上界。] 将式（266）按指定平面#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Interval.lean#L25")[重排成非负项]，得到

#numberedeq("270")[$ 15 q = 5 / 3 m \( X + Y \) + 3 m \( Z + \( X + Y \) \/ 3 \) + m \( X - Y \) + 4 \[ m \( P \) + m \( Q \) + m \( T \) \] . $]

分别保留控制正项或负项的平方，代入式（267）即得区间。两端的平均值为 $- 3 q \/ 4$。

具体地，均方量的正性给出下列两条可分别核查的不等式。

$ d lt.eq 1 / 4 m \( X + Y \) lt.eq 9 / 4 q \, #h(2em) - d lt.eq 1 / 4 m \( X - Y \) + m \( P \) lt.eq 15 / 4 q . $

第一条使用式（270）中的系数 $5 \/ 3$。第二条使用 $1 \, 4$。除非测得额外的二阶矩，正负两侧无法采用同一个更小的对称半径。以下构造检验这些舍去非负项的步骤能否取等。
]

#pagebreak()

// 62.4　二能级系统实现整个区间
#sheet(13pt,10pt,16pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 62.4　二能级系统实现整个区间
]
#strong[取等与内部点。] 仍取同一混合态和单位滤波。只用一个泡利矩阵 $A$。对给定的 $q \, d$ 取非负平方根

#numberedeq("271")[$ u^2 = frac(45 q + 12 d, 32) \, #h(2em) v^2 = frac(45 q - 20 d, 32) . $]

两式右边均非负恰好是式（269）的条件。令

#numberedeq("272")[$ K = "diag" \( \( u + v \) A \, \( u - v \) A \, - 2 u A \/ 3 \) . $]

直接代入式（270）与（267），得到

#numberedeq("273")[$ 15 q = 20 / 3 u^2 + 4 v^2 \, #h(2em) d = u^2 - v^2 . $]

各方向都是 $A$ 的实数倍，因此均值为零。所有 $d$ 都给出#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Twin.lean#L45")[同一条曲线]。任意预测规则只能在这条曲线上输出一个值。两个端点相距 $6 q$，所以至少在一端误差不小于 $3 q$，#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/SharpInterval.lean#L60")[中点规则最优]。

这个更强的歧义甚至发生在彼此对易的分量上。根源在于把六个方向的二阶矩先平均，再只作标量偏置。第 62.2 节另行表明，当分量不对易时该问题也存在。

#strong[复算端点。] 固定 $q = 1$。取 $u = 0$ 得 $v^2 = 15 \/ 4$，切面贡献为 $- 15 \/ 4$。取 $v = 0$ 得 $u^2 = 9 \/ 4$，贡献为 $9 \/ 4$。两次用同一个正参照时，零偏置下的两项各为 $I \/ 2$。即使补齐所有偏置，仪器都只返回同一个函数

$ c mapsto (frac(I, 2 + Q \( c \)) \, thin frac(I \[ 1 + Q \( c \) \], 2 + Q \( c \))) . $

固定的混合态与滤波器排除了单靠改变制备或仪器归一化解释差值的可能性。若 $q = 0$，两端合并，式（269）已经决定 $d = 0$。
]

#pagebreak()

// 63　怎样补足量子方向数据
#sheet(12.85pt,9.1pt,14pt)[
= 63　怎样补足量子方向数据
== 63.1　三个固定的实线性组合
#statement[#strong[定理 69（标记平面的最少补充测量）。] 给定正参照，允许全部实数偏置的增益。若另可测六个原始方向算符的固定实线性组合，则恢复式（267）普遍需要且只需三个组合。这里每个组合可以单独制备和检测，测后只须传送它的一个对称增益。]

#strong[上界。] 式（244）在自伴算符的实向量空间中仍给出逆映射。由此事先指定

#numberedeq("274")[$ A_0 = \( X + Y \) \/ 2 \, #h(2em) A_1 = \( X - Y \) \/ 2 \, #h(2em) A_2 = P . $]

对每一个 $A_j$，令六个输入位置都使用它。由式（265）恢复其#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/QuantumGain.lean#L35")[滤波二阶矩]。若收到 $s_0 \, s_1 \, s_2$，则

#numberedeq("275")[$ d = \( i \/ s_0 - 1 \) - \( i \/ s_1 - 1 \) - \( i \/ s_2 - 1 \) . $]

先在装置上实现线性组合，再测量平方。若只在事后线性组合六份经典均值记录，得不到需要的交叉二阶矩。对不对易算符，这一区别尤其重要。

== 63.2　任取两组都会遗漏什么
#strong[下界。] 先在实数张量中构造两个输入。对三维向量 $a \, b$ 以如下方式分块，分量从零起编号。

#numberedeq("276")[$ J \( a \, b \) = \( a_0 + a_1 \, a_0 - a_1 \, b_0 - 2 a_0 \/ 3 \, a_2 \, b_1 \, b_2 \) . $]

记 $W \( b \) = 3 b_0^2 + 4 b_1^2 + 4 b_2^2$。在这个参数化下，令 $q = Q \( L \( J \) \)$，有

#numberedeq("277")[$ 15 q = 20 / 3 a_0^2 + 4 \( a_1^2 + a_2^2 \) + W \( b \) \, quad d = a_0^2 - a_1^2 - a_2^2 . $]

任意两个固定测量与 $L$ 复合后，在这两个三维子空间上分别有#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/TwoMaps.lean#L35")[非零的公共核向量] $a \, b$。记 $w = \( a_0 \, - a_1 \, - a_2 \)$，取

#numberedeq("278")[$ gamma = - frac(20 a_0^2 \/ 3 - 4 \( a_1^2 + a_2^2 \), W \( b \)) \, quad K_plus.minus = J \( w plus.minus a \, \( gamma plus.minus 1 \) b \) . $]

核条件使两组读数分别相等。系数 $gamma$ 消去 $q$ 中的奇项，但 $d_(+) - d_(-) = 4 norm(a)^2 > 0$。将每一分量乘以同一个泡利矩阵。两组组合甚至#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/MinimumTaps.lean#L24")[作为算符相等]。中心化使全部偏置增益也相同，完成证明。这里没有比较自适应测量或一般联合测量。
]

#pagebreak()

// 63.3　从滤波读数到含引力总量
#sheet(12.85pt,9.1pt,14pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 63.3　从滤波读数到含引力总量
]
恢复第 43 节的记号。以滤波权重 $b$ 表示长度单位，$k$ 为内禀输入，空间法向用三个自伴分量 $Z_0 \, Z_1 \, Z_2$ 表示。对时间法向使用式（275），对空间法向也测三个平方矩。定义

#numberedeq("279")[$ F = frac(omega \( B^(*) k B \), b) + d - m \( Z_0 \) + m \( Z_1 \) + m \( Z_2 \) \, #h(2em) m_(upright(f)) = frac(b, 2 G) F . $]

由#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Ordered.lean#L40")[有序标定]，这与第 43 节将整个曲率算符夹在 $B^(*) \, B$ 之间的读数相同。两次探测采用同一正参照时，得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Ordered.lean#L55")[含涨落的局部尺度关系]

#numberedeq("280")[$ m_(upright(f)) \( t \) - b_t / b_u m_(upright(f)) \( u \) = frac(b_t, 2 G) \( F_t - F_u \) . $]

在此规则中先取局部态平均，再沿扫描求变差。对有符号量先取绝对值再平均通常会给出不同答案。对经典与量子系统都必须报告顺序与所用扫描。

== 63.4　静态的量子判据
#statement[#strong[定理 70（量子仪器的整体推论）。] 假设定理 55 适用，所选制备可由历史态检验区分，使用固定探测态和正滤波权重。每个位置的空间构形 $g$ 由所有带标记的长度算符共同确定。滤波、内禀和外法向的输入只依赖该构形，时间变化率取决于 $g \, dot(g)$ 且在速度为零时消失。]

则各项称序和相同，式（279）的扫描总量由上述读数恢复，运动时满足式（263）的对应界。若各方向的长度算符在时间上固定，则总量严格守恒。

#strong[证明。] 由#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/QuantumChain.lean#L28")[保存的正参照]及式（265）化简每个测量，式（275）给出#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/QuantumTotal.lean#L63")[整个剖面]。应用变差三角不等式。静态时长度的分离性使构形固定，导数为零，故#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/QuantumTotal.lean#L36")[整个面数据固定]。这给出#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/QuantumChain.lean#L38")[从隔离开始的推导]。

只固定长度的期望值通常不够。这里假定了可比较的长度算符和滤波实验。缺少这类时钟或几何仪器的量子引力理论仍需单独构造对应关系。
]

#pagebreak()

// 64　一个没有外边界的引力实验
#sheet(12.85pt,9.1pt,14pt)[
= 64　一个没有外边界的引力实验
== 64.1　两个独立尺度的三球
在 $bb(C)^2$ 的单位三球面写点 $\( cos chi thin e^(i phi.alt) \, sin chi thin e^(i psi) \)$，其中 $0 lt.eq chi lt.eq pi \/ 2$，两个角的周期均为 $2 pi$。在内部定义

#numberedeq("281")[$ alpha = sin chi cos chi thin \( d phi.alt - d psi \) \, #h(2em) beta = cos^2 chi thin d phi.alt + sin^2 chi thin d psi . $]

以下选用双轴齐次度规。$N \, a \, b$ 是时间 $s$ 的正函数。这里 $b$ 是纤维长度尺度。两个水平方向的尺度相同。

#numberedeq("282")[$ d s_4^2 = - N^2 d s^2 + a^2 \( d chi^2 + alpha^2 \) + b^2 beta^2 \, #h(2em) D = N^(- 1) partial_s . $]

空间度规等于 $a^2$ 倍单位圆度规加 $\( b^2 - a^2 \) beta^2$。由 $beta = "Im" \( macron(z)_1 d z_1 + macron(z)_2 d z_2 \)$ 可见它在两条退化圆上光滑延拓，并在酉群作用下不变。两端只是角坐标退化，无物理边界。

#numberedeq("283")[$ x = 1 \/ a \, quad y = b \/ a^2 \, #h(2em) U = D a \/ a \, quad V = D b \/ b . $]

主速率为 $U \, U \, V$。非零的 $V - U$ 直接给出各向异性膨胀。

== 64.2　用环面覆盖全空间
固定 $chi$ 的内部水平集是平坦环面，面内度规系数不依赖两个角。区域 $0 lt.eq chi' lt.eq chi$ 从一条圆的管状邻域增长到整个三球。取这条扫描及其等距像为允许类，称为霍普夫环面扫描。面积密度由#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/HopfMetric.lean#L28")[二阶行列式]给出，

#numberedeq("284")[$ A = 4 pi^2 a b sin chi cos chi \, quad R = R_0 sqrt(sin \( 2 chi \)) \, quad R_0 = sqrt(pi a b \/ 2) . $]

取面内正交共标架 $\( a alpha \, b beta \)$，空间外法向为 $a^(- 1) partial_chi$。利用 $partial_chi alpha = 2 cot \( 2 chi \) alpha$ 和 $partial_chi beta = - 2 alpha$，对两个度规系数求导得到

#numberedeq("285")[$ Y = R mat(delim: "(", U, 0; 0, V) \, #h(2em) Z = R mat(delim: "(", 2 x cot \( 2 chi \), - y; - y, 0) . $]

例如在固定材料向量上记两个共标架读数为 $m \, n$，外法向的形变二次型除去 $R$ 后为 $2 x cot \( 2 chi \) m^2 - 2 y m n$。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/HopfMetric.lean#L49")[交叉项]来自纤维方向的空间扭转。若只读两个对角元，会把 $det Z$ 误作零。
]

#pagebreak()

// 64.3　整个扫描的精确总量
#sheet(12.75pt,8.7pt,13pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 64.3　整个扫描的精确总量
]
#statement[#strong[定理 71（霍普夫扫描的尺度关系）。] 记 $u = 2 chi in \[ 0 \, pi \]$。采用第 38 节的独立试验，令 $Psi = y^2 + U V$。整个环面剖面和扫描总量为]

#numberedeq("286")[$ m \( u \) = frac(R_0^3, 2 G) Psi thin \( sin u \)^(3 \/ 2) \, #h(2em) E_(upright(H)) = R_0^3 / G \| Psi \| . $]

#strong[证明。] 曲面平坦，$k = 0$。式（285）给出 $det Y = R^2 U V \, med det Z = - R^2 y^2$。后者与含余切的分量无关。将其代入式（259）即得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/HopfMetric.lean#L85")[带符号质量]。

两个端点的质量均由#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/HopfSweep.lean#L33")[连续极限]给出零，即使形变的个别分量会发散。半段上的正弦分别单调上升和下降。剖面非负时将两段变差相加，负时用整体反号不改变变差，得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/HopfSweep.lean#L56")[峰值绝对值的两倍]。每个等距像都给出同一剖面，故下确界也相同。

式（286）独立于时钟参数的单调重标记。它同时依赖尺度、纤维的空间扭转以及两个不同的时间变化率。此处尚未使用爱因斯坦方程。

== 64.4　同一个宇宙能否给出两个总量
#statement[#strong[定理 72（两种覆盖规则的差异）。] 在同一圆三球取 $a = b \, med U = V$。球面扫描的总量记为 $E_(upright(S))$。球面与环面都覆盖全部空间，都使用式（259）的局部响应。它们给出]

#numberedeq("287")[$ E_(upright(S)) = a / G \( 1 + a^2 U^2 \) \, #h(2em) E_(upright(H)) = \( pi \/ 2 \)^(3 \/ 2) E_(upright(S)) > E_(upright(S)) > 0 . $]

#graphic("figures/directional-scans.svg")[图 23　环面族的立体投影截面及两类质量剖面。各自的面积半径极大值不同。]

#strong[证明。] 球面用式（153）。环面代入式（286），用 $R_0 = a sqrt(pi \/ 2)$ 即得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/PathChoice.lean#L39")[严格不等式]。若把两类合并，取下确界只会选较小者。这里比较两种事先规定的类，不涉及所有曲面的全局极小值。

即使 $U = 0$，差异仍在。因此局部工具的端点不变性和称序守恒都没有自动选择唯一的整体规则。
]

#pagebreak()

// 65　闭合真空中的动力学
#sheet(12.85pt,9.1pt,14pt)[
= 65　闭合真空中的动力学
== 65.1　从度规推导联络
为检验式（286）包含的引力，先在真空中直接计算爱因斯坦方程。取 $eta = phi.alt + psi$。把 $\( d chi \, alpha \)$ 在水平面内旋转，记

#numberedeq("288")[$ lambda_1 = cos eta thin d chi + sin eta thin alpha \, quad lambda_2 = - sin eta thin d chi + cos eta thin alpha \, quad lambda_3 = beta . $]

由 $d eta = 2 beta - 2 cot \( 2 chi \) alpha$ 及式（285）前的导数，对循环指标有#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Coframe.lean#L39")[结构方程] $d lambda_i = - 2 lambda_j and lambda_k$。故 $\( N d s \, a lambda_1 \, a lambda_2 \, b lambda_3 \)$ 是正交单位共标架。其对偶标架记为 $T \, X \, Y \, Z$。本节的字母表示向量场。

写 $h = 2 \/ b$。非零括号由下式及反对称性给出，

$ \[ T \, X \] = - U X \, quad \[ T \, Y \] = - U Y \, quad \[ T \, Z \] = - V Z \, $

#numberedeq("289")[$ \[ X \, Y \] = 2 y Z \, #h(2em) \[ Y \, Z \] = h X \, #h(2em) \[ Z \, X \] = h Y . $]

例如 $nabla_X Y = y Z$，$nabla_Z X = \( h - y \) Y$，$nabla_X X = U T$。由#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Connection.lean#L58")[无挠]和#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Connection.lean#L63")[度规相容]可逐项核对联络。每个系数只沿 $T$ 有非平凡导数。

== 65.2　四维曲率与真空约束
置 $H = 2 U + V$。用 $cal(R) \( A \, B \) = \[ nabla_A \, nabla_B \] - nabla_(\[ A \, B \])$ 计算曲率。缩并时取映射 $A mapsto cal(R) \( A \, B \) C$ 的迹，非对角元全为零。因 $h y = 2 x^2$，#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Ricci.lean#L19")[其余分量]是

#numberedeq("290")[$ upright(R i c)_(T T) = - 2 \( D U + U^2 \) - \( D V + V^2 \) \, $]

#numberedeq("291")[$ upright(R i c)_(X X) = upright(R i c)_(Y Y) = D U + H U + 4 x^2 - 2 y^2 \, quad upright(R i c)_(Z Z) = D V + H V + 2 y^2 . $]

混合空间平面 $X Z$ 的#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Ricci.lean#L27")[截面曲率]恰为 $Psi$，水平面则为 $4 x^2 - 3 y^2 + U^2$。这也独立复核了式（286）的曲率因子。

#statement[#strong[定理 73（真空分量方程）。] 在式（282）内，$upright(R i c) = Lambda g$ 与下列方程#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Ricci.lean#L37")[等价]，仍取式（283）的速率定义，]

#numberedeq("292")[$ C = 4 x^2 - y^2 + U^2 + 2 U V - Lambda = 0 \, $]

#numberedeq("293")[$ D U = Lambda - 4 x^2 + 2 y^2 - H U \, #h(2em) D V = Lambda - 2 y^2 - H V . $]

用空间分量解出两个导数，代回时间分量即得约束。反向同理。利用 $D x = - U x \, med D y = \( V - 2 U \) y$ 求导可验证 $D C = - 2 H C$。
]

#pagebreak()

// 65.3　一个切片为何足以区分真空历史
#sheet(12.75pt,8.7pt,13pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 65.3　一个切片为何足以区分真空历史
]
在同一个时间区间取连续正 $N$ 与公共的 $Lambda$。把 $\( x \, y \, U \, V \)$ 看作四个基本场。由式（293）及长度导数，内部方程至多为二次。零输入是直接读出的。以下不假定有唯一解算子。

在紧时间窗取 $M > 0$ 同时控制钟速和四场的绝对值，每个场除以 $M$。一次求导产生常数项和二次项。在最重的 $D U$ 一行，二次系数绝对值之和为 $4 + 2 + 2 + 1 = 9$。因此可以取

#numberedeq("294")[$ w_n = \( \| Lambda \| + 9 M^2 \) \( n + 1 \) . $]

#strong[证明切片单射。] 取两条同钟解，每个变量组成 $bb(C)^2$ 中的一对数。若起始 $\( a \, b \, U \, V \)$ 相同，四对数都在两个坐标相等的闭星子代数内。式（236）与（294）使定理 54 适用。故末时仍相等。由 $a = 1 \/ x \, med b = y \/ x^2$ 得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/VacuumUnique.lean#L54")[物理四元组相等]。

去除重复记录后，任意切片都#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Ensemble.lean#L38")[分离历史标签]。在定理 58 的可测性条件下，整个历史的任意两个不同概率律因此都给出正的守恒参照。

== 65.4　真空剪切输运律
#statement[#strong[定理 74（由剪切驱动的输运）。] 对式（282）中的真空解，记 $J = a^3 \( Psi - Lambda \/ 3 \)$。则]

#numberedeq("295")[$ D Psi = U \( Lambda - 3 Psi \) + 3 \( V - U \) y^2 \, #h(2em) D J = 3 a^3 y^2 \( V - U \) . $]

#strong[证明。] 对 $Psi = y^2 + U V$ 求导，用式（293）代入。尚未使用约束时，导数比所列右边多一项 $- V C$。式（292）消去它。再用 $D \( a^3 \) = 3 U a^3$，乘积求导消去与 $Psi$ 成比例的项。这里没有把能量预设为积分常数。

两时刻之间由#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Transport.lean#L55")[积分基本定理]得到

#numberedeq("296")[$ J \( t \) = J \( s \) + integral_s^t 3 N a^3 y^2 \( V - U \) thin d z . $]

积分中的各量在 $z$ 处取值。式（286）于是给出

#numberedeq("297")[$ E_(upright(H)) \( t \) = frac(R_0 \( t \)^3, G) lr(|Lambda / 3 + frac(J \( t \), a \( t \)^3)|) . $]

先积分带符号曲率，再取绝对值。即使 $J$ 的源消失，面积半径仍可变化。两个时刻之间的输运也不需要预设时间平移对称性。
]

#pagebreak()

// 65.5　两种仪器与一个独立预报
#sheet(13pt,10pt,16pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 65.5　两种仪器与一个独立预报
]
#statement[#strong[定理 75（封闭真空系统的完整推导）。] 在上述真空历史族上取两个不同的制备概率律。实际测量指向其中一条给定历史。七偏置仪器、一个水平标尺加真空约束、初始带符号曲率加式（296）的输运，给出的总量都等于式（286）。]

#strong[证明。] 前两节已给出切片单射和正参照。对每个环面按切向、纤维向、空间法向排列速率，得 $R thin "diag" \( U \, V \, U \)$。由定理 62 恢复此张量，配上已知空间数据得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/HopfDetector.lean#L35")[全部曲面读数]。

第二种仪器取 $a$ 为标尺单位。六个方向中有一个完全在水平面内，速率为 $a U$。记它按式（56）得到的单方向对称增益为 $s_h$。用式（292）消去 $U V$ 得

#numberedeq("298")[$ 2 Psi = Lambda - 4 x^2 + 3 y^2 - frac(i \/ s_h - 1, a^2) . $]

不必除以 $U$。第三种计算用式（297）。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/VacuumMeter.lean#L27")[合并证明]中的概率律标定仪器，几何来自实际历史。若先对不同几何取期望会改变问题。一根标尺之所以够用，靠的是双轴形状及真空约束。

#strong[三个检验的输入。] 第一种逐面使用七个偏置和空间读数，容许任意切向的对称张量。第二种只在已知双轴形状和真空约束时用一个水平通道。第三种还要读出区间上的剪切和钟速，其优点是可以核对直接曲率测量在两端是否一致。

例如两次测量若给出相同的带符号初值 $J \( s \)$、相同的末态尺度与相同的积分，式（297）预言相同的总量。若只给出 $\| J \( s \) \|$，两种符号在加上已知非零积分后通常不能互换。这说明输运实验需要记录哪一项的符号。
]

#pagebreak()

// 66　真空本身给出的反例
#sheet(12.75pt,8.7pt,13pt)[
= 66　真空本身给出的反例
== 66.1　可核算的陶布真空解
采用陶布解 \[42\] 的齐次区域。令 $L > 0$，$mu$ 为实参数，取 $Lambda = 0$。在 $f > 0$ 的开区间内定义

#numberedeq("299")[$ g = 1 + s^2 \, quad f = \( 1 + 2 mu s - s^2 \) \/ g \, quad N = frac(L, 2 sqrt(f)) \, quad a = L sqrt(g) \, quad b = 2 L sqrt(f) . $]

式（283）给出#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Taub.lean#L85")[水平导数]与#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Taub.lean#L95")[纤维导数]所确定的速率，

#numberedeq("300")[$ U = frac(2 s sqrt(f), L g) \, quad V = frac(f', L sqrt(f)) \, quad g f' = 2 mu - 2 s - 2 s f . $]

#strong[真空检验。] 将 $g f$ 的二次多项式求导，得到

#numberedeq("301")[$ s g f' = \( 1 - s^2 \) f - g \, #h(2em) g f'' = - 2 - 2 f - 4 s f' . $]

代入约束，其左边乘以 $L^2 g^2 \/ 4$ 后化为 $g - \( 1 - s^2 \) f + s g f'$。将式（300）再求导，用上面两式消去 $s g f'$ 和 $g f''$，得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/TaubJet.lean#L50")[水平]与#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/TaubJet.lean#L64")[竖直]两个演化方程。由定理 73 得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/TaubJet.lean#L79")[真空解]。以下只在正则区域内取值，不涉及其延拓。

== 66.2　圆切片上的剪切反号
任给 $r eq.not 0$，取

#numberedeq("302")[$ s = r \, #h(2em) L = g \( r \)^(- 1 \/ 2) \, #h(2em) mu = frac(g \( r \)^2 \/ 4 - 1 + r^2, 2 r) . $]

则 $f \( r \) = g \( r \) \/ 4 > 0$，故 $a = b = 1$。水平速率为 $r$，真空约束给出

#numberedeq("303")[$ V = - frac(3 + r^2, 2 r) \, #h(2em) theta.alt = frac(2 U + V, 3) = frac(r - 1 \/ r, 2) \, #h(2em) z = frac(U - V, 3) = frac(r + 1 \/ r, 2) . $]

替换 $r mapsto - 1 \/ r$ 保留 $theta.alt$，使 $z$ 反号。给每把标尺相同的长度单位 $R$，则平均读数为 $R theta.alt$，均方为

#numberedeq("304")[$ Q_R = R^2 \( theta.alt^2 + 4 / 5 z^2 \) . $]

因此，对同一参照，所有尺度上的#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/VacuumPair.lean#L24")[零偏置称序两项都相同]。然而 $Psi = - \( 1 + r^2 \) \/ 2$，故

#numberedeq("305")[$ E \( r \) = frac(\( pi \/ 2 \)^(3 \/ 2), 2 G) \( 1 + r^2 \) \, #h(2em) E \( r \) = r^2 E \( - 1 \/ r \) . $]

这里比较两条真空解上的事件。第 60.6 节另有同一历史内的反例。
]

#pagebreak()

// 66.3　甚至没有统一倍数保证
#sheet(13pt,10pt,16pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 66.3　甚至没有统一倍数保证
]
#statement[#strong[定理 76（标量输入的无界误差）。] 以共同圆度规、$theta.alt$ 和整条 $R mapsto Q_R$ 为输入，任意估计 $F$ 和任意有限 $B > 0$ 都在某个实际真空事件违反双侧倍数界，]

#numberedeq("306")[$ E > B F #h(2em) or #h(2em) F > B E . $]

#strong[证明。] 选 $r^2 > B^2$。若两个事件都满足界，由#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Unbounded.lean#L22")[输入相同]即得 $E \( r \) lt.eq B^2 E \( - 1 \/ r \)$，与式（305）及严格正性矛盾。

#graphic("figures/directional-pair.svg")[图 24　左图两条归一化对称增益重合，右图两条总量曲线分离。横坐标为第一支的水平速率。]

例如 $r = 2 \, - 1 \/ 2$ 对应 $\( U \, V \) = \( 2 \, - 7 \/ 4 \) \, \( - 1 \/ 2 \, 13 \/ 4 \)$，$theta.alt = 3 \/ 4 \, med Q_1 = 29 \/ 16$。两个总量#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Unbounded.lean#L40")[相差四倍]。加入水平读数后，式（298）准确分开两支。

这里的限制针对无偏置并取六方向均方后的读数。若允许任意方向的加性偏置，式（250）仍能恢复两个不同的张量。若允许在事件前后记录同一个零偏置增益，则可用第 72 节的更高时间导数。三种输入含有不同的资料。
]

#pagebreak()

// 66.4　非平直真空中的零点
#sheet(13pt,10pt,16pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 66.4　非平直真空中的零点
]
#statement[#strong[定理 77（正则过零与尖点）。] 在式（299）取 $L = mu = 1$。闭区间 $0 lt.eq s lt.eq 2$ 全在正则区内。存在一个时刻，所有霍普夫环面质量及总量为零，而四维曲率非零。总量在此不可微。]

#strong[证明。] 分子为 $1 + s \( 2 - s \) gt.eq 1$。由式（300）展开得到

#numberedeq("307")[$ Psi = frac(4 \( 1 - s \) \( 1 + 4 s + s^2 \), \( 1 + s^2 \)^3) \, #h(2em) g \( cal(R) \( T \, X \) Y \, Z \) = \( V - U \) y . $]

在 $s = 1$ 有 $U = 1 \, V = - 1 \, y = 1$。混合分量为 $- 2$，同时 $Psi = 0 \, med Psi' = - 3$。式（286）有严格正的光滑前因子。绝对值在单零点造成#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Crossing.lean#L52")[不可微的尖点]。

#graphic("figures/directional-zero.svg")[图 25　蓝绿色曲线为带符号的截面曲率。虚线是另一曲率分量。右图为非负总量。]

这个零点也与封闭空间无外边界是两个不同的问题。曲率的抵消已经逐面发生，随后求变差不可能恢复被遗漏的时空分量。第 71 节将证明，在这里研究的零宇宙常数双轴真空模型内，任何零点都具有上述尖点性质。
]

#pagebreak()

// 67　把物质与引力同时纳入系统
#sheet(12.85pt,9.1pt,14pt)[
= 67　把物质与引力同时纳入系统
== 67.1　无源电磁场
保留式（282）的时空。用 $theta^0 \, theta^1 \, theta^2 \, theta^3$ 表示第 65.1 节的正交单位共标架。令 $theta^(i j) = theta^i and theta^j$。将 $8 pi G$ 吸收进物质密度，将其平方根吸收进电磁场的归一化。取平行于纤维的电场与磁场，

#numberedeq("308")[$ cal(F) = E theta^03 + B theta^12 \, #h(2em) * cal(F) = B theta^03 - E theta^12 . $]

此处 $E$ 是电场，带下标的 $E_(upright(H))$ 表示总量。由结构方程有 $d theta^3 = V theta^03 - 2 y theta^12$ 及 $d theta^12 = 2 U theta^012$。计算 $d cal(F)$ 的唯一独立系数得 $D B + 2 U B + 2 y E$。对偶同理。

故 $d cal(F) = d * cal(F) = 0$ #link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Maxwell.lean#L60")[等价于]

#numberedeq("309")[$ D E = 2 y B - 2 U E \, #h(2em) D B = - 2 y E - 2 U B . $]

空间扭转使两个分量相互转化。令 $W = \( E^2 + B^2 \) \/ 2$。利用反对称性#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Maxwell.lean#L75")[缩并电磁应力张量]，得到正交标架中的协变分量 $"diag" \( W \, W \, W \, - W \)$。沿纤维的压强与水平方向异号。

== 67.2　引力约束决定尘埃密度
再加入随体中性无压尘埃，密度为 $L$。迹反演的爱因斯坦方程要求里奇张量的对角元依次为

#numberedeq("310")[$ L \/ 2 - Lambda + W \, quad L \/ 2 + Lambda + W \, quad L \/ 2 + Lambda + W \, quad L \/ 2 + Lambda - W . $]

#statement[#strong[定理 78（物质耦合的等价约化）。] 在正的尺度和时钟因子下，假定度规速率、电场与磁场可微。爱因斯坦分量方程与无源麦克斯韦方程等价于式（309）和下列系统，仍用 $H = 2 U + V$，]

#numberedeq("311")[$ L = 4 x^2 - y^2 + U^2 + 2 U V - Lambda - W \, $]

#numberedeq("312")[$ D U & = Lambda - 4 x^2 + 2 y^2 - H U + L \/ 2 + W \,\ D V & = Lambda - 2 y^2 - H V + L \/ 2 - W . $]

#strong[证明。] 将式（291）与（310）相等即可读出两个加速度。在式（290）中消去它们便得到式（311）。反向代入恢复#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Physical.lean#L41")[全部分量方程]。这一步没有对 $L$ 预设连续性方程。对物理尘埃取 $L gt.eq 0$，则两类主压强的绝对值均不大于总密度。
]

#pagebreak()

// 67.3　从方程推出两条物质平衡律
#sheet(12.85pt,9.1pt,14pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 67.3　从方程推出两条物质平衡律
]
#statement[#strong[定理 79（物质平衡律）。] 在开时间区间上，定理 78 的解必满足]

#numberedeq("313")[$ D W = - 4 U W \, #h(2em) D L = - \( 2 U + V \) L . $]

#numberedeq("314")[$ D \( a^4 W \) = 0 \, #h(2em) D \( a^2 b L \) = 0 . $]

#strong[证明。] 计算 $E D E + B D B$。式（309）右侧的两个交叉项抵消，得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Maxwell.lean#L79")[第一条微分方程]。对式（311）右边求导，依次代入 $D x = - U x \, med D y = \( V - 2 U \) y$ 和两个加速度。记 $C$ 为式（292）左边，代数化简给出

#numberedeq("315")[$ D \( C - W \) = - H L - 2 H \( C - L - W \) . $]

这里求导的左边不含待求导的尘埃密度。约束使最后一项消失。因 $L = C - W$ 在整个开区间成立，得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Laboratory.lean#L64")[原始密度的导数]。最后对乘积求导得到式（314）。

尘埃乘以体积的量保持固定。电磁部分的权重却只涉及水平方向。这两条关系是从分量方程推出的局部平衡结论，均未作为整体能量推导的前提。

== 67.4　从物理数据证明历史态可辨识性
在同一个开区间为所有解指定同一连续钟速和同一宇宙常数。登记六个可测通道，

#numberedeq("316")[$ z = \( x \, y \, U \, V \, E \, B \) \, #h(2em) partial_s z = N \( s \) F_Lambda \( z \) . $]

#statement[#strong[定理 80（耦合历史的唯一辨认）。] 在式（282）和（308）的模型内，若两解的六个通道在一个时刻完全相同，则两解的全部物理记录在公共区间内相同，包括尘埃。对定理 58 的可测历史族，任一切片因此区分任意两个不同的概率律。]

#strong[证明。] 用式（311）消去 $L$，则 $F_Lambda$ 由式（309）、（312）以及两个长度变量的导数给出。右边是六元多项式，故#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/MatterODE.lean#L34")[一阶连续可微]。由式（237）所证的响应界，零差异在两个方向都#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/MatterHistory.lean#L19")[保持为零]。由 $x \, y$ 恢复尺度，再由约束恢复尘埃。

这里要求完整时间记录能区分历史标签。单个时刻能否做到这一点是推论。若将带标记的电磁场删去而只保留应力张量，下一节将给出切片不能辨认全部历史的明确情形。
]

#pagebreak()

// 68　含引力总量的瞬时与积分公式
#sheet(13pt,10pt,16pt)[
= 68　含引力总量的瞬时与积分公式
== 68.1　电磁场与剪切如何改变曲率
#statement[#strong[定理 81（含物质的输运律）。] 仍令 $Psi = y^2 + U V$ 和 $J = a^3 \( Psi - Lambda \/ 3 \)$。由第 67 节的物理方程，有]

#numberedeq("317")[$ cal(S) = \( V - U \) \( 3 y^2 - L \/ 2 \) - U W \, #h(2em) D Psi = U \( Lambda - 3 Psi \) + cal(S) . $]

#numberedeq("318")[$ J \( t \) = J \( s \) + integral_s^t N a^3 cal(S) thin d z . $]

#strong[证明。] 展开 $D \( y^2 + U V \)$。将两个加速度换成式（312）。在式（317）右边之外，恰余 $- V \( C - L - W \)$。由式（311）该项为零。对 $J$ 用乘积法则得 $D J = a^3 cal(S)$。由场的可微性及钟速的连续性，积分核连续，故可#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/MatterTransport.lean#L64")[沿整个区间积分]。

取 $L = W = 0$ 得到式（296）。即使某瞬间剪切为零，有电磁场时仍可能留下 $- U W$。平衡式（314）也不能直接替代这个输运式，因为它们不含同一个时空截面曲率。

#strong[符号检验。] 设某切片 $V = U$。此刻剪切项为零，但若 $U > 0 \, med W > 0$，则 $D J = - a^3 U W < 0$。若没有电磁场，符号取决于 $V - U$ 和 $3 y^2 - L \/ 2$ 两项。相同的平均伸缩率无法区分这两种情形。

所输运的 $J$ 有符号，它的增减不直接等同于读数的增减。实际扫描还有面积因子，两个时刻也可能落在曲率零点的两侧。第 71 节专门计算实际总量的变化率。
]

#pagebreak()

// 68.2　从隔离到实测总量的合并定理
#sheet(12.85pt,9.1pt,14pt)[
#metadata("cosmos") <cosmos>
#[#show heading.where(level:2):it=>firstsub(it.body)
== 68.2　从隔离到实测总量的合并定理
]
#statement[#strong[定理 82（含物质与引力的完整推导）。] 取定理 80 的历史族和两种不同概率制备，规定共同的钟、标记、引力单位 $G > 0$ 与霍普夫扫描。固定实际历史，保存 $s$ 时刻的称序和 $i$。对任意 $t$，七偏置仪器的整体读数等于下列两个表达式，]

#numberedeq("319")[$ E_(upright(H)) = frac(R_0^3, 2 G) lr(|Lambda + L + W - 4 x^2 + 3 y^2 - frac(i \/ s_h - 1, a^2)|) \, $]

#numberedeq("320")[$ E_(upright(H)) \( t \) = frac(R_0 \( t \)^3, G) lr(|Lambda / 3 + frac(J \( s \) + integral_s^t N a^3 cal(S) thin d z, a \( t \)^3)|) . $]

若系统的所有方向尺度都在整个开区间保持固定，则

#numberedeq("321")[$ 0 < E_(upright(H)) \( t \) = E_(upright(H)) \( s \) = 1 / G (frac(pi a b, 2))^(3 \/ 2) b^2 / a^4 < oo . $]

第一式除已存参照外，右边各量都在 $t$ 读取，$s_h$ 是第 65.5 节的水平标尺增益。第二式使用已知演化或区间上的源项数据。它没有用初始总量替换带符号的初始曲率。

== 68.3　合并定理的证明
#strong[从物理输入出发。] 有限开区间或无界开区间都可取。只对所比较时刻之间的紧区间使用导数界。无源麦克斯韦方程和引力分量方程给出式（316）。定理 80 使每个切片区分全部历史，定理 58 使制备可恢复。由式（239）和（248），

#numberedeq("322")[$ S_(t \, c) + O_(t \, c) = i > 0 #h(2em) \( forall t \, c \) . $]

#strong[从参照到整体。] 由式（250）恢复各面速率。式（285）决定外法向的行列式。由式（261）和定理 71 得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/MatterMeter.lean#L55")[完整曲线及其总变差]。用式（311）消去 $U V$ 即得式（319）。另将式（318）代入式（297）的代数表达式，得式（320）。

#strong[静态。] 水平与竖直尺度处处恒定，得 $U = V = 0$。式（286）中的 $Psi = y^2 > 0$，直接给出式（321）。有限性来自具体曲线在两个半区间上的单调性，正性来自非零的空间扭转。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Complete.lean#L30")[整个证明]没有对电磁场规定时间平移不变性。
]

#pagebreak()

// 69　空间静止而物质场演化
#sheet(12.85pt,9.1pt,14pt)[
= 69　空间静止而物质场演化
== 69.1　方程强制哪些源存在
#statement[#strong[定理 83（静态源的必要条件）。] 若定理 82 中 $a \, b$ 在开区间上恒定，则场方程强制]

#numberedeq("323")[$ L = 2 y^2 > 0 \, #h(2em) W = 2 \( x^2 - y^2 \) \, #h(2em) Lambda = 2 x^2 - y^2 \, quad b lt.eq a . $]

#strong[证明。] 恒定长度及钟速为正给出 $U = V = 0$。在整个区间都成立，故 $D U = D V = 0$。代入式（290）、（291）和（310），得到

#numberedeq("324")[$ 0 = L \/ 2 - Lambda + W \, quad 4 x^2 - 2 y^2 = L \/ 2 + Lambda + W \, quad 2 y^2 = L \/ 2 + Lambda - W . $]

解这个线性系统即得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Forced.lean#L19")[三个源参数]。由 $W gt.eq 0$ 与正尺度得到 $b lt.eq a$。由于 $y > 0$，这个封闭形状族不允许纯真空的静态分支。式（321）是否真的在有物质的解上出现，仍须构造。

只在一个时刻速度为零不能据此令加速度为零。这里用到开区间正是为了排除只在极大或极小尺度瞬时静止的解。

== 69.2　构造整个时间轴上的解
#statement[#strong[定理 84（有演化电磁场的静态闭宇宙）。] 任取 $0 < b < a$，固定这两种长度。令 $N = 1$，密度及宇宙常数取式（323）的值。对任意实相位 $c$ 及全部固有时间 $t$，设置]

#numberedeq("325")[$ A = 2 sqrt(x^2 - y^2) \, #h(2em) E = A sin \( 2 y t + c \) \, #h(2em) B = A cos \( 2 y t + c \) . $]

这是满足主导能量条件的解。相位取零时，电场的初始时间导数严格为正。对整个系统做第 68 节的读数，得到正的有限常量。

#strong[证明。] 水平与纤维速率都为零。直接求导得到式（309）。由 $E^2 + B^2 = A^2$，有 $W = 2 \( x^2 - y^2 \)$。把这些量代入式（324）及（311），由#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Physical.lean#L41")[反向约化]得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Standing.lean#L66")[物理场方程]。又因 $L > 0$，物质部分满足#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Coupled.lean#L47")[主压强的界]。

最后 $dot(E) \( 0 \) = 2 y A > 0$ 对应 $c = 0$。因而空间静止确实允许一个可测场变化。这里度规具有静态对称性，推导没有调用它。电磁场不继承度规对称性的其他例子见 \[43\]。
]

#pagebreak()

// 69.3　两种物理制备与相同的应力
#sheet(12.75pt,8.7pt,13pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 69.3　两种物理制备与相同的应力
]
固定带标记的电磁方向和时钟原点，把相位 $0 \, pi$ 作为两条历史。它们的场处处相反，振幅为正。每个时刻都能由电磁场分量区分。它们的#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/ClockStates.lean#L59")[度规、速率与密度]及#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/ClockStates.lean#L68")[完整电磁应力张量]却相同。

分别取集中在两条历史上的点制备。在式（239）中选第一条历史构成的事件，概率差为一。再用增益上界得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/StaticUniverse.lean#L36")[参照的精确值]。因 $K = 0$，有

#numberedeq("326")[$ i = 1 \/ 2 \, #h(2em) S_(t \, 0) = 1 \/ 2 \, #h(2em) O_(t \, 0) = 0 . $]

这同时排除了两种误读。第一，几何和应力即使给出整个时间序列，也未必足以辨认物质场历史。第二，有序项为零描述所选空间变化模板，不能据此断定系统内一切场都停止变化。

若一种理论将这两个相位认作同一个物理态，或仪器只能读应力，便没有这一对可分制备。本文把有符号的场强列为可观测量。电磁势的规范变换保持场强不变，不会自动将场强与其负值等同。

== 69.4　一个可逐项复算的数值例
令 $a = 2 \, med b = 1 \, med N = 1$。则 $x = 1 \/ 2 \, med y = 1 \/ 4$。由式（323）与（325）得到

#numberedeq("327")[$ L = 1 / 8 \, quad W = 3 / 8 \, quad Lambda = 7 / 16 \, quad A = sqrt(3) / 2 \, quad 2 y = 1 / 2 . $]

#graphic("figures/directional-static.svg")[图 26　两场分量按相位旋转。相隔半周期时两者同时变号。应力、保存的参照和总量保持固定。]

采用上节制备，得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/StaticUniverse.lean#L52")[完整仪器读数]

#numberedeq("328")[$ R_0 = sqrt(pi) \, quad E_(upright(H)) = frac(pi^(3 \/ 2), 16 G) \, #h(2em) dot(E) \( 0 \) = sqrt(3) \/ 4 quad \( c = 0 \) . $]

这是含引力和物质的全空间结果，未从封闭空间的净通量推算。也没有把场的局部能量密度当作测量所得的整体值。第 64.4 节说明同一局部标定仍允许不同的全空间规则。
]

#pagebreak()

// 70　时间守恒能约束空间无穷远吗
#sheet(12.85pt,9.1pt,14pt)[
= 70　时间守恒能约束空间无穷远吗
== 70.1　先在一个有限半径区分两个星团
回到附录 A.1 和式（28）的两个静态爱因斯坦星团，分别记作 $P \, L$。用同一长度参数 $a > 0$、引力单位 $G > 0$ 和中心固有时。以 $R$ 为面积半径，$ell$ 为固有径向距离。把空间梯度记作 $q = d R \/ d ell$。制备空间只含这两条物理历史。

在有限半径 $R = a$ 的球面上，直接测度规给出

#numberedeq("329")[$ 1 - q_P^2 = frac(1, 16 sqrt(2)) \, #h(2em) 1 - q_L^2 = frac(1, 16 \( 1 + log 2 \)) . $]

#strong[证明。] 对原度规令 $x = R \/ a$，两式分别来自 $x^2 \/ \[ 8 \( 1 + x^2 \) h \( x \) \]$，其中 $h = sqrt(1 + x^2)$ 或 $h = 1 + log \( 1 + x^2 \)$。取 $x = 1$ 即可。由 $log 2 gt.eq 1 \/ 2$ 及 $sqrt(2) < 3 \/ 2$ 可知两者不同。

因此每个时刻只用这一处的空间梯度就能#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Profiles.lean#L56")[分离两个标签]。由定理 58，任意两种不同制备分布都给出正的守恒参照。选择这组制备及证明单射时均不需要知道两个总量是否收敛。

== 70.2　同一参照，一个有限，一个发散
#statement[#strong[定理 85（方向守恒与空间发散共存）。] 在第 70.1 节的制备空间上，时间变化率张量恒为零。对任一对不同制备，设相同的正参照为 $i$。任意时刻和偏置都满足]

#numberedeq("330")[$ S_(t \, c) = i \/ \( 1 + Q \( c \) \) \, quad S_(t \, c) + O_(t \, c) = i \, quad O_(t \, 0) = 0 . $]

沿从中心到整个非紧端的球面扫描，再读出每个球面的空间梯度增益 $s_q$。重建的总量分别为

#numberedeq("331")[$ E_P = frac(a, 16 G) \, #h(2em) E_L = + oo . $]

#strong[证明。] 式（250）还原零张量，式（58）给出 $q^2 = i \/ s_q - 1$。代入式（259），得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/OuterMeter.lean#L33")[球面读数] $R \( 1 - q^2 \) \/ \( 2 G \)$。它等于从规则中心出发的单调质量。由#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/OuterMeter.lean#L42")[变差与体积分相等]，两条曲线分别给出上述结果。

第二例还保持严格正的物质密度，第一部分的结构信号在全部正尺度上一致有界。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/EndsPair.lean#L41")[合并结论]表明，时间上的正参照与局部方向数据的可解码性都没有提供空间尾部的求和条件。
]

#pagebreak()

// 70.3　哪些实验可以否证推导
#sheet(13pt,10pt,16pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 70.3　哪些实验可以否证推导
]
#strong[内部耦合。] 在选定的场和归一化下，逐层测量导数对下一层的依赖。若耦合上界为线性，式（229）给出有限时距下应达到的误差。超过这一界时，应分别检查输入隔离、仪器误差和未登记的物理量。只看一个守恒数值无法区分这些原因。

#strong[方向读数。] 在同一几何事件，用式（251）独立测一次参照。把它与早期保存的和比较。再用额外方向测试式（240）。即使增益和保持不变，若重建张量无法预报新方向，六方向的二次型输入已经失效。

#strong[引力读数。] 用时空曲率与积分求出式（259），另由称序增益和空间标尺重建同一面。真空时再核对式（298）。有物质时，用多个时刻的数据比较式（319）与（320）。穿过零点时保存曲率符号。

#strong[理论的适用域。] 上述比较以已给的理想读数为基础。误差常数和反例是数学结果。文中没有使用观测数据去证实一种新的普适自然定律。对不可分制备、没有公共时钟或缺少曲面测量规则的系统，不能直接使用合并定理。

== 70.4　证明检查能回答什么
Lean 的陈述从指定的场、标架分量、曲面数据、正则性与钟速开始。独立坐标复算从坐标度规和微分形式检查这些分量。辨认两个坐标图描述同一整体流形、判断仪器能否实际测得某个算符，以及决定哪些覆盖类能代表物理总能量，仍需几何和物理论证。

下两节进一步区分“总量守恒”和“称序和足以恢复总量”。后者在一个总量处处不可能局部恒定的真空模型中仍可成立。
]

#pagebreak()

// 71　总量何时严格守恒
#sheet(12.85pt,9.1pt,14pt)[
= 71　总量何时严格守恒
== 71.1　从曲率输运到整个扫描的变化率
式（320）可逐时计算总量。若要判断一个开区间内它是否恒定，直接对绝对值求导会漏掉零点。为此先定义带符号的读数。这里 $C_0$ 是几何因子，与约束余量 $C$ 区分。

#numberedeq("332")[$ C_0 = R_0^3 \/ G \, #h(2em) F = C_0 Psi \, #h(2em) E_(upright(H)) = \| F \| \, #h(2em) D C_0 = 3 / 2 \( U + V \) C_0 . $]

最后一式直接对 $R_0^2 = pi a b \/ 2$ 求导得到。把式（317）代入乘积法则，可得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Power.lean#L76")[完整变化率]

#numberedeq("333")[$ D F = C_0 cal(P) \, #h(2em) cal(P) = U \( Lambda - W \) + \( V - U \) \( 3 / 2 Psi + 3 y^2 - L \/ 2 \) . $]

当 $Psi eq.not 0$ 时，$D E_(upright(H))$ 等于 $D F$ 乘以 $Psi$ 的符号。在零点，必须考察带符号的导数和两侧的极限。推导只用了正的时钟因子，无须对钟速求导。

== 71.2　直接检验仪器总量
#statement[#strong[定理 86（开区间上的充要判据）。] 在定理 82 的条件下，在任一连通开时间区间 $J_0$ 上有]

#numberedeq("334")[$ \( forall s \, t in J_0 \, med E_(upright(H)) \( s \) = E_(upright(H)) \( t \) \) quad arrow.l.r.double quad \( forall t in J_0 \, med cal(P) \( t \) = 0 \) . $]

#strong[证明。] 先用#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/PowerMeter.lean#L27")[定理 82 的仪器等式]把扫描换为式（332）。若总量恒为零，$F$ 恒为零。若为正常数，连续性保证 $F$ 在每一点附近不变号。因此两种情形都给出 $D F = 0$。反过来，由 $C_0 > 0$ 和式（333），右侧使 $F$ 的普通时间导数处处为零。用中值定理即可。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/PowerMeter.lean#L38")[合并证明]中的密度是实际输入的尘埃读数。

空间静止时代入 $U = V = 0$ 即得守恒。剪切消失时还可能有 $U \( Lambda - W \)$。该判据给出了一个可以单独核查的源项等式。孤立本身没有强制它为零。
]

#pagebreak()

// 71.3　真空驻点只有两种来源
#sheet(12.85pt,9.1pt,14pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 71.3　真空驻点只有两种来源
]
以下只讨论双轴真空解，令 $Lambda = 0$。这次不选取具体解。所有时刻都在正则开区间内。写

#numberedeq("335")[$ delta = V - U \, #h(2em) Z_(*) = Psi + 2 y^2 \, #h(2em) cal(P) = 3 / 2 delta Z_(*) . $]

#statement[#strong[定理 87（真空零点与极值）。] 凡 $Psi = 0$ 的时刻，扫描总量在该点为零，有不可微的严格局部极小值。总量可微且导数为零当且仅当 $delta = 0$ 或 $Z_(*) = 0$。每一个这样的点都是正的严格局部极大值。]

#strong[证明。] 若 $Psi = 0$，则 $U V = - y^2 < 0$，两个速率不同，且 $Z_(*) = 2 y^2 > 0$。因此 $F$ 有非零导数。其绝对值在该点#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Extrema.lean#L24")[有尖点]。余下各点可直接使用式（333），得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Extrema.lean#L38")[驻点判据]。

为判别类型，微分平滑的平方，得

#numberedeq("336")[$ g_(*) = Psi delta Z_(*) \, #h(2em) frac(d, d t) E_(upright(H))^2 = 3 N C_0^2 g_(*) . $]

== 71.4　两支导数的符号
由式（293）与（295）得到

#numberedeq("337")[$ D delta & = 4 \( x^2 - y^2 \) - \( 2 U + V \) delta \,\ D Z_(*) & = - 3 U Z_(*) + \( 7 V - 5 U \) y^2 . $]

#strong[第一支。] 在 $delta = 0$ 时，约束给出 $y^2 = 4 x^2 + 3 U^2$。故 $D delta < 0$，而 $Psi \, Z_(*)$ 都为正。因此 $D g_(*) < 0$。

#strong[第二支。] 在 $Z_(*) = 0$ 时，$Psi = - 2 y^2$，且 $U V = - 3 y^2$。两速率异号，故 $\( V - U \) \( 7 V - 5 U \) > 0$。于是#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Critical.lean#L69")[这一支也有负导数]。

在两支上，$g_(*)$ 都从正变负。式（336）的乘子为正。在左、右小区间分别使用#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/PeakTest.lean#L23")[中值定理]，得平方和总量的严格局部极大值。这一证明也排除了恒定的开区间。若只检查某时刻的数值导数是否接近零，会把极大点附近的演化误判为守恒。
]

#pagebreak()

// 71.5　同步两只钟
#sheet(12.85pt,9.1pt,14pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 71.5　同步两只钟
]
#statement[#strong[定理 88（称序守恒与真空总量变化）。] 取第 65 节的真空历史族，$Lambda = 0$，时间域为开区间。两种不同概率制备给出同一正参照。对任一实际历史、任一 $t$ 和 $epsilon.alt > 0$，存在同一历史上的 $u$ 满足]

#numberedeq("338")[$ \| u - t \| < epsilon.alt \, #h(2em) E_(upright(H)) \( u \) eq.not E_(upright(H)) \( t \) . $]

#strong[证明。] 由定理 75，仪器总量等于式（286）。否则某开区间上总量恒定，每一点就都是可微驻点，违背定理 87 的严格极大性。这个#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/VacuumDrift.lean#L52")[结论]允许某两个不同时刻碰巧读得相同数值。

#strong[实际制备。] 要在同一族中比较第 66 节的两支，把每条轨道的圆事件设为固有时间的零点。对原坐标 $s$ 和事件 $s_(*)$ 取

#numberedeq("339")[$ tau \( s \) = integral_(s_(*))^s N \( v \) thin d v \, #h(2em) frac(d s, d tau) = frac(1, N \( s \)) . $]

== 71.6　两条运动历史和同一个参照
在事件邻域内，钟速连续且严格为正。取#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/ProperTime.lean#L42")[局部逆函数]，对四个分量用链式法则，得到单位钟速的方程。两条解在零点附近的时间区间有开交集。Lean 为了使用实轴积分先把根号分母截在一个小正常数以上。物理比较只在截断不起作用的邻域进行。

任选 $r eq.not 0$，两条历史在零点的水平速率为 $r \, - 1 \/ r$，二者不可能相等。因而它们构成#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Synchronized.lean#L22")[可区分的二点历史族]。两种制备分别是两点的单位质量。依定理 58 和式（239），任意时刻任意偏置皆有

#numberedeq("340")[$ S_(tau \, c) + O_(tau \, c) = 1 / 2 \, #h(2em) E_r \( 0 \) = r^2 E_(- 1 \/ r) \( 0 \) > 0 . $]

按相同程序分别测量两条实际历史。总量之比用式（305），各自的变化用式（338）。这给出了#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/MovingPair.lean#L46")[同一个实验内的全部结论]。零时刻的读数简并是否会被连续时间记录打破，取决于随时间求导到哪一阶。
]

#pagebreak()

// 72　一条标量记录能否替代方向读数
#sheet(12.85pt,9.1pt,14pt)[
= 72　一条标量记录能否替代方向读数
== 72.1　只传送一个通道
把实验限制到第 71.3 节的真空模型，使用有共同原点和单位的固有时钟。已知某个时刻 $t_(*)$ 的切片是圆的，即 $a = b$。不预先给出共同半径。也不要求其他时刻为圆。标尺的固定参考长度取一，导数都按相同单位计算。

保留六方向的随机抽样装置，但只记录零偏置对称增益。一次早期实验提供 $i > 0$。由定理 61、75 得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/ScalarRecord.lean#L33")[可随时间读取的标量]

#numberedeq("341")[$ Q \( t \) = i \/ S_(t \, 0) - 1 = T^2 + 4 / 5 w \, quad T = \( 2 U + V \) \/ 3 \, quad z = \( U - V \) \/ 3 \, quad w = z^2 . $]

此处 $Q$ 是式（304）在单位参考长度下的函数。用点表示固有时间导数。我们只允许在 $t_(*)$ 使用它的值和至多某一阶的导数。对一个时刻的任意张量作空间重建，与对特定解族作时间重建，是两种不同实验。

== 72.2　先求导，后令尺度相等
记 $X = x^2 \, med Y = y^2$。沿邻域内的实际解，第 65 节给出

#numberedeq("342")[$ dot(T) & = - T^2 - 2 w \, & dot(z) & = 4 / 3 \( Y - X \) - 3 T z \,\ dot(X) & = - 2 \( T + z \) X \, & dot(Y) & = - 2 \( T + 4 z \) Y . $]

第一式用真空约束消去了空间曲率项。令 $A = Y - X \, med B = 4 Y - X \, med m = z A$。由乘积法则，

#numberedeq("343")[$ dot(w) & = 8 / 3 m - 6 T w \, & dot(m) & = 4 / 3 A^2 - 5 T m - 2 w B \,\ dot(A) & = - 2 T A - 2 z B \, & dot(B) & = - 2 T B - 2 z \( 16 Y - X \) . $]

只在圆事件代入 $X = Y$。此时#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/ScalarRates.lean#L69")[约束和几何]给出 $w = T^2 + X > 0$。继续求导，得到

#numberedeq("344")[$ m = 0 \, quad dot(m) = - 6 w X \, #h(2em) dot.double(m) = 78 T w X + 60 w z X . $]

最后一项来自 $dot(B)$。若先把 $A$ 当成恒为零的函数，就会丢失它。
]

#pagebreak()

// 72.3　用低阶数据测半径
#sheet(12.55pt,8.4pt,12pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 72.3　用低阶数据测半径
]
#statement[#strong[定理 89（不预先输入半径）。] 已知圆事件处 $Q \, dot(Q) \, dot.double(Q)$，可以唯一恢复 $X \, T \, w$。不需要标记某个水平方向。]

#strong[证明。] 写 $q = Q \, med f = dot(Q) \, med g = dot.double(Q) \, med u = T^2$。在事件处由式（342）至（344）得

#numberedeq("345")[$ 0 & lt.eq u \, #h(2em) 9 u < 5 q \, #h(2em) f = - T \( 11 q - 9 u \) \,\ 2 g & = 15 q^2 + 186 q u - 189 u^2 . $]

为看清代入过程，保留 $w$ 表示剪切平方，$b$ 仍表示纤维尺度。消去 $w$ 前的导数为

$ g = 6 u^2 + \( 432 u w + 24 w^2 \) \/ 5 \, #h(2em) w = 5 \( q - u \) \/ 4 . $

二次方程的两个候选根为

#numberedeq("346")[$ c = 31 q \/ 63 \, #h(2em) u_plus.minus = c plus.minus sqrt(c^2 + \( 15 q^2 - 2 g \) \/ 189) . $]

取满足不等式且 $f^2 = u \( 11 q - 9 u \)^2$ 的根。实际解保证存在。以下验证它的唯一性。

== 72.4　为什么至多有一个合格根
设有两个不同的合格根 $u \, v$。对式（345）中的二次式和一阶导数平方式分别作差，并约去 $u - v$，得到

#numberedeq("347")[$ u + v = 62 / 63 q \, #h(2em) 81 u v = \[ 11 q - 9 \( u + v \) \]^2 = \( 15 q \/ 7 \)^2 . $]

由于 $u \, v < 5 q \/ 9$，两者都大于 $3 q \/ 7$。但第二个等式给出 $u v = \( 5 q \/ 21 \)^2$，严格小于 $\( 3 q \/ 7 \)^2$。这就#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/RadiusRoot.lean#L47")[排除了双解]。重根只算一个数值。于是

#numberedeq("348")[$ X = frac(5 q - 9 u, 4) \, quad a = b = 1 / sqrt(X) \, quad T = - frac(f, 11 q - 9 u) \, quad w = u + X . $]

由于 $X > 0$ 且 $11 q - 9 u > 6 q > 0$，各步均无零除。即使平均速率为零仍能恢复尺度。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/ScaleFromTime.lean#L39")[构造式证明]先试小根，检验失败时取大根。

目前还剩 $z$ 的符号。在空间数据只表明“这一刻为圆”时，单靠前两阶导数不能把两个符号区分开来。
]

#pagebreak()

// 72.5　第三阶中唯一的奇项
#sheet(12.55pt,8.4pt,12pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 72.5　第三阶中唯一的奇项
]
记 $T_j \, w_j$ 为圆事件处的第 $j$ 阶导数。用式（342）和（344）递推得到

#numberedeq("349")[$ T_1 & = - T^2 - 2 w \, #h(2em) w_1 = - 6 T w \,\ T_2 & = - 2 T T_1 - 2 w_1 \,\ w_2 & = - 16 w X - 6 \( T_1 w + T w_1 \) \,\ T_3 & = - 2 \( T_1^2 + T T_2 \) - 2 w_2 \,\ w_3 & = 208 T w X - 6 \( T_2 w + 2 T_1 w_1 + T w_2 \) + 160 X w z . $]

最后一式中的两项系数来自 $\( 8 \/ 3 \) dot.double(m)$。令 $w_3^(+)$ 为右边去掉最后一项的值。对 $Q = T^2 + 4 w \/ 5$ 求三次导数得

#numberedeq("350")[$ B_3 & = 6 T_1 T_2 + 2 T T_3 + 4 / 5 w_3^(+) \,\ Q^(\( 3 \)) & = B_3 + 128 X w z . $]

式（348）已经确定 $B_3$。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/ScalarJet.lean#L46")[导数证明]只在事件邻域使用信号和动力学。在时间窗外怎样延拓仪器曲线不影响结果。

== 72.6　从一条时间记录到整个引力总量
#statement[#strong[定理 90（圆事件的三阶反演）。] 在第 72.1 节的条件下，所记录的 $Q$ 及其前三阶导数唯一确定两尺度、两主速率、该族中的实际历史和霍普夫扫描总量。具体地，]

#numberedeq("351")[$ z & = frac(Q^(\( 3 \)) - B_3, 128 X w) \, quad U = T + z \, quad V = T - 2 z \,\ E_(upright(H)) & = frac(\( pi a^2 \/ 2 \)^(3 \/ 2), G) \| X + U V \| . $]

#strong[证明。] 正参照从一次早期求和得到，式（341）恢复 $Q$。定理 89 得到 $X \, T \, w$。由 $X w > 0$ 可解式（350）。于是四个瞬时量确定，定理 75 中的轨道唯一性推出#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/TemporalMeter.lean#L50")[历史唯一]。最后用式（286）。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/TemporalMeter.lean#L28")[仪器定理]的另一端是七偏置测得的质量曲线的变差。它不以任何时刻的能量为输入。

这里的唯一性限于已登记的真空轨道、已选标记和扫描。时间单位、参考长度、$G$ 以及事件处圆性的判断仍是独立输入。
]

#pagebreak()

// 72.7　为什么二阶还不够
#sheet(12.55pt,8.4pt,12pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 72.7　为什么二阶还不够
]
#statement[#strong[定理 91（同一实验上的最小时间阶数）。] 任取有限 $C > 0$。在同一开区间内可取两条第 71.6 节的真空历史，同用一对制备。无论何时保存参照，它们在同一圆事件时刻都满足]

#numberedeq("352")[$ Q_1^(\( j \)) \( 0 \) = Q_2^(\( j \)) \( 0 \) quad \( 0 lt.eq j lt.eq 2 \) \, #h(2em) E_1 \( 0 \) > C E_2 \( 0 \) > 0 . $]

这里下标一、二标记两条历史。第三阶的差为

#numberedeq("353")[$ Q_1^(\( 3 \)) \( 0 \) - Q_2^(\( 3 \)) \( 0 \) = 256 z^3 eq.not 0 . $]

#strong[证明。] 取 $r = C + 1$。由式（340），总量比为 $r^2 > C$。两支都有 $X = 1$，平均速率相同，剪切参数互为相反数。式（345）保证两阶内的读数相同。用式（350）相减得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/ScalarTwins.lean#L55")[三阶差]，其中 $z = \( r + 1 \/ r \) \/ 2$。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/TemporalLimit.lean#L30")[同一对历史]还分别满足定理 90 的反演式。

这一最小性针对单个标量在一点的各阶导数。若能改用方向偏置或读取其他时刻的独立数据，信息条件已经改变。

== 72.8　复算四倍差
取第 66.3 节的 $r = 2$。由式（345）与（350），在共同单位下两个记录分别为

#numberedeq("354")[$ \( q \, f \, g \) & = \( 29 \/ 16 \, - 357 \/ 32 \, 11463 \/ 128 \) \,\ \( Q_1^(\( 3 \)) \, Q_2^(\( 3 \)) \) & = \( - 94879 \/ 128 \, - 158879 \/ 128 \) . $]

式（346）给出 $9 \/ 16$ 与 $1231 \/ 1008$。后者违反 $9 u < 5 q$。前者给出 $X = 1 \, med T = 3 \/ 4 \, med w = 25 \/ 16$。两支共有 $B_3 = - 126879 \/ 128$。余量分别为 $250$ 和 $- 250$，还原的剪切参数为 $5 \/ 4$ 与 $- 5 \/ 4$。代入式（351）得到四倍差。

#graphic("figures/directional-temporal.svg")[图 27　左图为同一固有时钟上的两条标量记录。右图扣去共同的二次多项式，再除以时间立方。零点取三阶导数的六分之一。]

曲线仅作数值示意。由含误差的样本估计三阶导数可能放大噪声，尤其在很短的时间窗内。这里的阶数结论针对精确导数。
]

#pagebreak()

// 72.9　实验条件的差别
#sheet(13pt,10pt,16pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 72.9　实验条件的差别
]
#strong[七个偏置。] 每个时刻把六方向读数视为一个一般实对称张量的样本。给定正参照，不需要知道场方程。定理 62 的七组设置用于恢复全部张量分量。在特殊解族中只求一个平面的行列式，任务可能简单得多。

#strong[一条时间记录。] 定理 90 用一次保存的参照和连续记录的对称项。共同的和单独作为常数时丢失了时间曲线。要作反演必须实际测出分量。第三阶中的奇项依赖真空动力学，若加入尘埃或电磁场，式（342）已经改变。

#strong[量子滤波。] 在第 62 节的实验中，涨落保留在每次平方读数里。即使知道同一时刻的所有偏置，仍有定理 68 的区间。定理 69 的三个线性组合先在算符层面形成。没有给出这些算符的演化方程时，不能直接套用本节的时间方法。

#strong[可检验的次序。] 先按式（345）排除无合格根的数据。再按式（351）反演。另用七偏置获取张量，检验反演和总量是否相符。只比较末端的总量会让两个相反符号的误差相互抵消。

== 72.10　两项数值检查
#strong[正性有时还不够。] 取 $a = b = 1 \, med r = 6$，得 $q = 1289 \/ 80$。式（346）给出的两个候选为 $1225 \/ 144$ 与 $37043 \/ 5040$。两者均小于 $5 q \/ 9 = 1289 \/ 144$。只有前者满足 $u \( 11 q - 9 u \)^2 = f^2$。若只看二次方程并选择小根，这里会得到错误的半径。

#strong[改变物理半径。] 对相同 $T \, X$ 而剪切为 $z \, - z$ 的两次圆事件，将式（350）相减得到 $256 X z^3$。式（353）用了 $X = 1$。例如 $a = b = 2 \, med T = 0 \, med z = 1 \/ 2$ 时，按相同的时间和标尺单位，三阶差为 $8$。复验程序直接用式（293）和尺度方程递推到三阶，检验三种半径上的结果。
]

#pagebreak()

// 73　结论与可证伪范围
#sheet(13.4pt,13.2pt,18pt)[
= 73　结论与可证伪范围
#strong[两个分量怎样测？] 用同一对制备，把预测损失的下降分成模板和残差两次实验。对称性取决于指定的反射，有序度测其余可预测结构。式（248）把每个方向的尺度变化率都纳入两项。式（249）给出平均伸缩与剪切的贡献。这个分解在单一时刻成立。

#strong[什么时候守恒？] 对全体态，定理 35 与 61 把相对历史的守恒化为可辨识性。仅有无外源条件，定理 52 允许两个历史先相同后分开。再给出当下可测的场表、历史生成条件和式（225）至（226）的响应约束，定理 55 才从隔离推出可辨识性。定理 54 给出该类约束的精确阈值。

#strong[静态情形怎样得到能量结论？] 定理 66 先用守恒传递正参照，再从后期对称增益反演方向数据。各方向长度固定，独立标定的曲面质量不变，给定扫描的总量也不变。定理 82、84 给出闭宇宙实例，电磁场仍在变化。若已知完整几何，也可直接计算。守恒的实验作用是减少所需读数。

#strong[空间变化时能预报什么？] 式（262）保留方向、空间曲率和扫描资料。同向同比例伸缩可用式（145）。对指定闭宇宙，式（318）至（320）给出两时刻之间的积分关系。定理 86 给出总量恒定判据。圆真空事件可用三阶记录反演。附录 E 中的三轴真空即使普通标量全时记录相同，总量比仍无上界。一次非线性补测和正参照可恢复标记历史。量子涨落使完整偏置曲线仍有歧义，定理 68、69 给出精确区间及补测方法。

#strong[普适性还缺什么？] 推导没有预设时间平移对称性或能量守恒。定理 72、77、85 分别显示整体规则的差异、非平直真空中的零点和非紧端的发散。仅凭称序守恒，无法得到对任意孤立系统唯一、有限、非零的绝对物理总能量。

#strong[补充结论。] 附录 F 的体积实验消除了同一切片上合格扫描间的差异。定理 180--187 给出球对称物体的实测质量与非静态算例。式（575）检验哪一步用到称序守恒。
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

    [2--3], [投影与量子信号], [#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Quantum/HaarSignal.lean#L69")[Density.HS.haar\_signal]],
    [4--6], [三态判据], [#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L107")[Kraus.theorem2]],
    [7--9], [钻石范数界], [#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L114")[Kraus.theorem3]],
    [11--12], [度规到爱因斯坦张量], [#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/MetricCurvature.lean#L103")[MetricChart.einstein\_eq]],
    [13.1], [标准体定标], [#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Experiment.lean#L151")[Apparatus.measured]],
    [13.2], [仪器极限的实数判据], [#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L74")[EinsteinInput.station\_value]],
    [14--15.1], [四条读数一致], [#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Operational.lean#L55")[Data.theorem4]],
    [15.3], [空间固定推出称序守恒], [#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L35")[EinsteinInput.static\_law]],
    [15.3], [含引力总能量守恒], [#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L58")[EinsteinInput.gravitational\_energy]],
    [15.4], [只用完整陀螺轨道], [#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinLimit.lean#L90")[EinsteinInput.gyroscope\_energy]],
    [15.4], [中心钟与坐标时间], [#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/TimedOrbit.lean#L93")[EinsteinInput.timed\_limit]],
    [15.5], [稀疏尺度守恒], [#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L98")[EinsteinInput.sampled\_energy]],
    [15.5], [最优误差常数], [#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L185")[EinsteinInput.sampled\_sharp]],
    [17, A.1], [有限与发散的轨道读数], [#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinExamples.lean#L25")[Radial.spin\_examples]],
    [18--19], [闭合无边界反例], [#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/KillingEquation.lean#L110")[World.full\_counterexample]],
    [20], [有限性、正性与唯一性], [#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/EnergyObstructions.lean#L85")[Radial.energy\_obstructions]],
    [20.3], [有限区域程序], [#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteObserver.lean#L87")[Stream.finite\_observer]],
  )]
  , kind: table
  )

== B.1　引力证明的依赖顺序
先读静态推论，再读度规总定理。前者只把空间几何固定传递给信号。后者以信号守恒为输入，经逐时刻的尺度极限证明能量相等。其 #link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L897")[20 条受检路径]包括从度规求导、场方程、仪器、无界积分下界到有限结合修正的依赖。

整圈陀螺定理另查 #link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L843")[18 条路径]，允许的记录从自旋分量的微分方程开始。采样定理查 #link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L814")[13 条路径]，直接依赖逐时刻的极限。它没有调用逐尺度严格守恒的度规总定理。复验命令见附录 C。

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

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionEnergy.lean#L110")[信息到能量]使用第 B.3 节的结论并更换估计量。它同时给出有限性和正值判据。该入口的 #link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L663")[22 条已核对路径] 包含式（34）的两次优化、解码、逐点积分以及含结合修正的引力结论。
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

前两次调用 #link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/GasFromTracks.lean#L30")[source\_from\_tracks] 在两个时刻分别用式（47）替换粒子能量。最后一行用权重保持的双射证明两次实验可互相模拟。入口共有 #link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L745")[21 条已核对路径]。

== B.6　守恒标签的检验范围
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/ObservedCycle.lean#L50")[反例入口]的 #link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L776")[25 条已核对路径] 涵盖标量场方程、主能量条件、空间距离、实测球质量、总变差和一般重建障碍。标签的类型不受限，前提只有同一历史上的取值恒定。两次质量的差异由几何和场方程决定。

核验区分两种任务。Lean 检查给定定义和前提下的命题。物理上为何能在一次实验中取得这些输入，仍需按第 24、26、29 节逐项说明。
]

#pagebreak()

// B.7　全制备判据的两个方向
#sheet(13.65pt,12.1pt,23.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.7　全制备判据的两个方向
]
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Scope.lean#L72")[Scope.lean] 用 `law` 表示所有制备的切片实验与历史实验给出同一总量。`complete` 是式（66）的稠密性。下面两条等价式分别对应定理 17 的甲与乙、甲与丙。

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

第一条的#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L1279")[15 条已核对路径]包括中心化、微弱态的正性、损失界和汇总态。要核对反向推理，先看 #link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Sensitivity.lean#L59")[criterion]，再看 #link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Scope.lean#L48")[vanishing]。证明没有把总量相等写入 `complete` 的定义。

== B.8　质量标定的输入
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Directions.lean#L136")[Directions.lean] 在第 38 节的独立试验 `h` 下推出式（78）。`A` 与 `B` 分别是两个法向的无量纲方向变化率。

#leanfrag[
```lean
theorem resolve (k : ℝ) (A B : Form) :
    F k (A+B) (A-B) = R/(2*G)*(k + det A - det B) := by
  have he := h.difference k (A+B) (A-B)
  rw [h.polar,h.intercept,h.intercept,h.intercept] at he
  linarith
```
]

关键是把两项#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Directions.lean#L94")[混合增量]与#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Directions.lean#L122")[零速截距]分别确定。此步没有切片态或两个时刻之间的等式。
]

#pagebreak()

// B.9　从切片完备性到整体守恒
#sheet(13.65pt,12.1pt,23.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.9　从切片完备性到整体守恒
]
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Bridge.lean#L53")[Bridge.lean] 中 `full` 是式（61），`hp` 要求正参照，`cal` 要求独立标定。`C` 标记曲面邻域，空位表示正则零端。`total` 和 `low` 分别实现式（84）与（85）。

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

`whole` 的#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L1367")[28 条已核对路径]从不同时刻的总增益经过局部读数到达静态结论。`moving` 的#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L1397")[11 条已核对路径]在去掉静态条件后保留变化界。原始类型中的邻域相容性和固定条件均可单独检查。
]

#pagebreak()

// B.10　预报和反例的输入不同
#sheet(13.65pt,12.1pt,23.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.10　预报和反例的输入不同
]
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Prediction.lean#L29")[轨迹预报]的#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L1439")[20 条已核对路径]使用无碰撞假设。下面是#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Solution.lean#L52")[剪切解]的#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L1468")[24 条已核对路径]所对应的入口。其标签类型 `Z` 任意，`hc` 仅要求沿同一历史恒定。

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

`sky` 验证底空间的性质。场方程的分量等式在正则坐标图内成立。极点因子和#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Euler.lean#L60")[物质方程]另验。光滑拼接的几何论证见第 41 节。
]

#pagebreak()

// B.11　量子几何读数的静态结论
#sheet(13.65pt,12.1pt,23.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.11　量子几何读数的静态结论
]
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumHistory.lean#L75")[QuantumHistory.lean] 连接两个实验。`L` 使标签实验传递参照。`pos` 要求独立几何副本的滤波权重为正。`fix` 是第 43.8 节的算符条件。核对这三项时应分别检查制备、滤波和方向速率。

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

在#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L1557")[14 条已核对路径]中，#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumShape.lean#L102")[reconstruction] 把算符次序固定后的期望值转成六个读数的函数。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumHistory.lean#L56")[same\_data] 用固定条件比较两个时刻。最后两行把逐面等式传递到扫描总量。

== B.12　验证的边界
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumHistory.lean#L93")[变化公式]不使用 `fix`。以上证明未构造任意引力系统的量子态，也未证明从经典度规静态可推出量子算符静态。对所有物理系统作这两步推广，需要独立的理论。
]

#pagebreak()

// B.13　从历史可辨识性到任意制备的称序守恒
#sheet(13.65pt,12.1pt,23.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.13　从历史可辨识性到任意制备的称序守恒
]
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Identify.lean#L30")[Identify.lean] 的 `determines` 要求同一切片上不可区分的两态在全历史上也不可区分。`bounded` 给出式（129）的序界。下面先以反证法建立统一逼近，再取一个态得到逐态逼近。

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

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Minimax.lean#L62")[极小极大定理]的#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L1582")[12 条已核对路径]给出见证态对。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/CStarScope.lean#L31")[全体态等价定理]的#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L1604")[10 条已核对路径]还核对了序界和反向推理。仅有少数物理态时，不能直接调用这里的全体态结论。
]

#pagebreak()

// B.14　正参照与静态能量如何一起得到
#sheet(13.65pt,12.1pt,23.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.14　正参照与静态能量如何一起得到
]
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L46")[Physical.lean] 的 `unique` 表示切片能区分历史态。`sep` 表示所选的两次标签制备可以区分。`anchor` 从这两项推出正参照。`cal` 只包含局部标定试验。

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

这#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L1630")[23 条已核对路径]依次核对状态判据、反演分母、所有时刻的同一参照、逐路径守恒和总量守恒。几何相容性 `loc` 与各向长度固定 `fixed` 仍是前提。此处没有把能量相等作为输入。

在同一文件中，去掉 `fixed` 得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L56")[运动关系]。另有#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L75")[量子分支]，需要说明几何副本的滤波与算符如何随时刻比较。
]

#pagebreak()

// B.15　从较早的参照到尺度与速度平方的关系
#sheet(13.65pt,12.1pt,23.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.15　从较早的参照到尺度与速度平方的关系
]
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoScales.lean#L33")[TwoScales.lean] 用 `r` 时刻的参照和 `t` 时刻的对称读数。`a` 是比例，`v` 是相对于固有时间的变化率。结论 `law` 同时给出单条路径及路径类的式（145）。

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

经典分支有#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L1692")[14 条已核对路径]，#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoScales.lean#L47")[量子分支]有#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L1708")[15 条已核对路径]。圆空间中从指定路径到极小值的#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/CapArea.lean#L79")[选择结论]另有#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L1734")[7 条已核对路径]。第 46 节列出了它需要的面积估计输入。
]

#pagebreak()

// B.16　扫描优化后的反例
#sheet(13.35pt,12.6pt,19.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.16　扫描优化后的反例
]
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/ArcTest.lean#L80")[面积界]的#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L1749")[10 条已核对路径]核对独立端点、弧线导数、积分次序和管状邻域极限。由此得到 #link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/HalfLeaf.lean#L95")[HalfLeaf.lean] 的#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L1768")[10 条已核对路径]。下式的 `f` 给出几何资料，`e` 为振幅界。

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

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/AllSweeps.lean#L92")[扫描总量界]的#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L1780")[12 条已核对路径]还使用标准球面扫描。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Separated.lean#L72")[同一宇宙反例]的#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L1794")[20 条已核对路径]连到引力解、体积历史和预测误差。

== B.17　从可辨识性到观测到的差值
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Minimized.lean#L65")[Minimized.lean] 的#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L1816")[19 条已核对路径]由正参照和三个方向增益读回上述差值。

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
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpLeaf.lean#L74")[分割面估计]的#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L1873")[12 条证明路径]包括高度矩、体积偏差和面积补偿。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/OptimalPair.lean#L65")[两种极轴的计算]有#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L1907")[14 条证明路径]。这里 `d` 提供两种扫描。`c` 提供类内任意扫描在半体积处所需的几何资料。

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

在原来的周期解上，#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/ExactVisits.lean#L68")[具体差值]的#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L1923")[9 条证明路径]还核对了新旧曲面质量定义的一致性。

#leanfrag[
```lean
theorem optimized_gap :
    (S.E G 1).toReal - (S.E G (-1)).toReal = 3*ε^2/(5*G) := by
  obtain ⟨a,b⟩ := both e S d c hg
  rw [a,b,ENNReal.toReal_ofReal (by positivity),ENNReal.toReal_ofReal (by positivity)]
  ring
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/ExactVisits.lean#L74")[完整体积历史的两点误差]有#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L1934")[5 条证明路径]。先由几何算出差值，随后才用观察者的输入相同得到预测限制。

#strong[检查顺序。] 第一段中的两个值分别对应剪切与体积速率同号和异号。第二段把半径置一，并代入第 41 节的速率。代码中的扩展非负实数允许任意扫描有无限变差。只有在两个有限值已经求出后才转回实数做减法。
]

#pagebreak()

// B.19　两根标尺的完整推导
#sheet(13.65pt,12.1pt,23.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.19　两根标尺的完整推导
]
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoRods.lean#L50")[TwoRods.lean] 的#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L1952")[16 条证明路径]连到切片可辨识性、参照、两个标尺和优化。`report` 只读取半径、引力单位、早期参照和两项对称增益。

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
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpConstant.lean#L35")[平方坐标中的最优性]有#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2019")[8 条证明路径]。它给出充要条件。系数对全部允许输入对有效，当且仅当它至少为 $41 \/ 18$。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpConstant.lean#L17")[边界扰动]给出必要性，#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/AxisSwitch.lean#L50")[跨分支的估计]使充分性也包括穿过折点的情形。

以下#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpConstant.lean#L77")[归一化读数估计]有#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2029")[7 条证明路径]。这里 `band` 规定速率范围，`ratio` 是式（209）前定义的归一化增益。每一项都先换算到平方速率，再用最优的平方坐标估计。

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
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L71")[四次访问的场方程]有#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L1970")[11 条证明路径]。计算使用原解和新解共同满足的导数与范围条件。先证明这些条件，再在各自的历史上确定读数和质量。

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L80")[单标尺的误差下界]有#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L1994")[15 条证明路径]。这里 `w` 固定方向系数和振幅，`hl` 将实际标尺的地点和方向与此系数相连，`hc` 保证附加标签在同一条历史上不变。`F` 可任取。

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

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L55")[取等构造]有#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2011")[6 条证明路径]，没有调用误差下界。该构造在两个不同读数处分别输出一对能量的中点。下界与取等在数学上分开，审查时也检查两者之间的依赖关系。

这些代码块逐行取自所链接的源码。省略的节变量、空间和函数定义在各模块中给出。

实际核对时，可以先读单标尺输入相同的证明，再读质量表的证明。前者只需计算方向投影和内禀度规，后者才用到分割面估计。两条路径在误差比较处汇合。
]

#pagebreak()

// B.22　隔离条件失效在哪里
#sheet(12.8pt,9.2pt,15pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.22　隔离条件失效在哪里
]
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/ScalarRicci.lean#L38")[两条标量引力解]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2038")[14 条路径]）在同一时刻以前完全相同。这里 `P` 与 `Q` 是同两条历史在两个时间截面上的过去记录实验。`ricci` 与 `stress` 对照里奇分量和迹反演后的源项。`K,H` 及偏置任取。

#leanfrag(tight:true)[
```lean
theorem isolated_pair {s b c : ℝ} (hs : s ≤ b) (hb : b < c) (K H a d : Six ℝ) :
    let P := observe (Point.atPoint (past s b)) (Point.atPoint (past s c))
    let Q := observe (Point.atPoint (past c b)) (Point.atPoint (past c c))
    (∀ t, ricci b t = stress b t ∧ ricci c t = stress c t) ∧
    EinsteinScalar (scale b) (rate b) (φ b) (speed b) ∧
    EinsteinScalar (scale c) (rate c) (φ c) (speed c) ∧
    (∀ t ≤ s, data t b = data t c) ∧ (∀ x y, |pressure x y| ≤ density x y) ∧
    Axes.S P K a + Axes.O P K a = 0 ∧ Axes.S Q H d + Axes.O Q H d = 1/2 :=
  ⟨fun t => ⟨full _ t,full _ t⟩,obstruction hs hb K H a d⟩
```
]

若改用别的称序分解，#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/NoGo.lean#L26")[忠实性检验]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2054")[6 条路径]）只要求相同输入的和为零，不同输入的和为正。这已排除了对所有过去记录都守恒的可能。

#leanfrag(tight:true)[
```lean
theorem faithful {s b c : ℝ} (hs : s ≤ b) (hb : b < c)
    (S O : ∀ t, Record t → Record t → ℝ)
    (nil : ∀ t a, S t a a + O t a a = 0)
    (positive : ∀ t a a', a ≠ a' → 0 < S t a a' + O t a a') :
    S s (past s b) (past s c) + O s (past s b) (past s c) <
    S c (past c b) (past c c) + O c (past c b) (past c c) := by
  rw [identical hs hb.le,nil]
  exact positive _ _ _ (later hb)
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Failure.lean#L19")[势的导数]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2062")[4 条路径]）在任意小邻域都能突破任给的线性响应界。分叉的场满足无外源条件，却不满足后文用来推导可辨识性的正则性。证明只讨论当前和过去可测的记录。若提前提供完整未来，实验已经改变。
]

#pagebreak()

// B.23　一个双向阈值
#sheet(12.8pt,9.2pt,15pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.23　一个双向阈值
]
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Arrival.lean#L73")[逐层估计]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2068")[8 条路径]）先控制每个有限深度，再用任意远的尾部仍有发散的时间和，消去余量。`h` 是发散性，`hz` 是初始差异为零。`n` 控制精度，`k` 是待测阶数。

#leanfrag(tight:true)[
```lean
theorem propagate (h : ¬ Summable (step w)) : Silent d t := by
  have hc (n : ℕ) : Tendsto (travel w n) atTop atTop :=
    (not_summable_iff_tendsto_nat_atTop_of_nonneg (fun k => (step_pos r (k+n)).le)).mp
      (fun hs => h ((summable_nat_add_iff n).mp hs))
  have h₁ (n : ℕ) : Bound d (level n) t := by
    obtain ⟨m,hm⟩ := ((hc n).eventually (eventually_ge_atTop |t-s|)).exists
    exact finite_bound r e inside hz n m hm
  intro k i
  have lim : Tendsto level atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
  have lim' := lim.mul_const ((2:ℝ)^k)
  rw [zero_mul] at lim'
  exact abs_nonpos_iff.mp (ge_of_tendsto lim' (Eventually.of_forall fun n => h₁ n k i))
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Subspace.lean#L60")[有限精度版本]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2078")[7 条路径]）只取有限层，在有限时段内把初始容差换成末端误差。精确结论的逆向则需要一个能在有限时间穿过所有层的实例。

#leanfrag(tight:true)[
```lean
theorem all_orders {w : ℕ → ℝ} (r : Rates w) : Recovers w ↔ ¬ Summable (step w) := by
  constructor
  · intro h a
    obtain ⟨eq,inside,out⟩ := Binary.escaped r a
    exact out (h eq Binary.diagonal Binary.closed_diag inside 0 ())
  · intro time A I inst s t x eq U cl init
    exact closed r time eq (fun _ _ _ _ => rfl) U.toSubalgebra.toSubmodule cl init

theorem real_test {w : ℕ → ℝ} (r : Rates w) : Recovers w ↔ Resolves w :=
  (all_orders r).trans (sharp r).symm
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/OptimalTime.lean#L32")[闭子代数检验]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2087")[13 条路径]）的逆向调用二点代数。正向把闭子代数视为闭子空间，将商空间中的差异压到零。阈值针对同一组上界容许的全部内部方程。某个固定模型即使给了很松的上界也可能可辨识。
]

#pagebreak()

// B.24　从没有外部输入到历史态
#sheet(12.8pt,9.2pt,15pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.24　从没有外部输入到历史态
]
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Histories.lean#L44")[历史生成]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2102")[5 条路径]）在任意切片取当下可测量代数的闭包。`here` 登记切片上的场，`history` 登记全部时刻合起来所生成的对象。两条登记条件均未说明一个时刻能否生成全部时刻。

#leanfrag(tight:true)[
```lean
structure Network (j : ℝ → B →⋆ₐ[ℝ] A) (I : Type*) where
  field : ℕ → I → ℝ → A
  port : ℕ → I → ℝ → A
  here : ∀ s n i, field n i s ∈ (j s).range.topologicalClosure
  history : ∀ U : StarSubalgebra ℝ A, IsClosed (U : Set A) →
    (∀ n i t, field n i t ∈ U) → U = ⊤
  coupling : ∀ s t, ∃ w, Rates w ∧ ¬ Summable (step w) ∧ Equation [[s,t]] w field port
```
]

#leanfrag(tight:true)[
```lean
def isolated := ∀ t n i, D.port n i t = 0

variable (iso : D.isolated)

include iso

omit po so in
theorem full (s : ℝ) : (j s).range.topologicalClosure = ⊤ := by
  let U := (j s).range.topologicalClosure
  have cl : IsClosed (U : Set A) := (j s).range.isClosed_topologicalClosure
  apply D.history U cl
  intro n i t
  obtain ⟨w,r,time,h⟩ := D.coupling s t
  exact closed r time h (fun v _ => iso v) U.toSubalgebra.toSubmodule cl (D.here s) n i

include po so

theorem identifies (s : ℝ) : determines (j s) :=
  determines_of_dense (j s) (D.full iso s)
```
]

`iso` 消去输入项，`closed` 沿两时刻间的无向区间传播子空间约束。稠密性得到后才调用#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Histories.lean#L54")[态的可辨识性]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2109")[5 条路径]），再由预测实验刻画守恒。

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Quantum.lean#L61")[局域量子系统]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2116")[5 条路径]）与#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Quadratic.lean#L97")[非交换二次场]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2123")[10 条路径]）分别从作用范围和乘积的求导法则获得响应上界。检查二者时要保留场的归一化与生成条件。
]

#pagebreak()

// B.25　动力学输入与标尺输入
#sheet(12.8pt,9.2pt,15pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.25　动力学输入与标尺输入
]
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Cauchy.lean#L20")[光滑方程的比较]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2135")[5 条路径]）允许两条轨道有同一个外部输入。取差后该项消去。证明在两个轨道的紧区间上构造响应界，未要求任意初态都有全局解。`N` 可以随时间变化。

#leanfrag(tight:true)[
```lean
theorem cauchy {x y : ℝ → X} {F : X → X} {N : ℝ → ℝ} {input : ℝ → X}
    (hf : ContDiff ℝ 1 F) (hn : ContinuousOn N [[s,t]])
    (hx : ∀ u ∈ [[s,t]], HasDerivAt x (N u • F (x u) + input u) u)
    (hy : ∀ u ∈ [[s,t]], HasDerivAt y (N u • F (y u) + input u) u)
    (eq : x s = y s) : x t = y t := by
  obtain ⟨C,hc,h⟩ := tube hf
    (x := x) (fun u hu => (hx u hu).continuousAt.continuousWithinAt)
    (y := y) (fun u hu => (hy u hu).continuousAt.continuousWithinAt) hn
  apply sub_eq_zero.mp
  apply silent_curve (z := fun u => x u-y u) hc _ (sub_eq_zero.mpr eq)
  intro u hu
  refine ⟨_,(hx u hu).fun_sub (hy u hu),?_⟩
  rw [add_sub_add_right_eq_sub,← smul_sub]
  exact h u hu
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/EinsteinModel.lean#L48")[四变量的算符模型]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2142")[9 条路径]）由另一条路径处理有序乘积。两类模型都要另行提供方向观测与几何的对应。下式是#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Lengths.lean#L92")[所有方向的长度公式]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2153")[4 条路径]）的陈述部分。

#leanfrag(tight:true)[
```lean
theorem all_lengths (r : Rods X V) (t : ℝ) (x : X)
    (reg : ∀ y z, DifferentiableAt ℝ (fun s => r.space s 0 x y z) t)
    (u v n : V) (a b c : ℝ)
    (unit : r.space t 0 x (vector u v n a b c) (vector u v n a b c) = 1) :
    ray (tensor (r.screen t).R (r.pace t x) u v n) a b c =
      (r.screen t).R * (deriv (fun s => log (length r x (vector u v n a b c) s)) t /
        r.room.N t x) := by
```
]

向量在测量时刻归一化，求导时固定它的标记。`R` 为长度标尺，`N` 将坐标时间换成局部时间。每一时刻都重置长度为一再求导会抹去所求的信号。
]

#pagebreak()

// B.26　两个增益怎样测量剪切
#sheet(12.8pt,9.2pt,15pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.26　两个增益怎样测量剪切
]
在同一损失单位下，`evenMean` 和 `oddMean` 各自求最优预测增益。`read` 的六个分量取同一个模板。`dist` 计算六个差的平方均值。下列定义和#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Gains.lean#L40")[剪切分解]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2159")[4 条路径]）给出式（248）与（249）。

#leanfrag(tight:true)[
```lean
def S (K c : Six ℝ) := evenMean P (nn (read K-c)) 1
def O (K c : Six ℝ) := oddMean P (nn (read K-c)) 1
def signal (i : ℝ) (x c : Six ℝ) := i / (1+dist x c)
```
]

#leanfrag(tight:true)[
```lean
theorem formula (K c : Six ℝ) :
    S P K c = signal P.I (read K) c ∧
    O P K c = dist (read K) c * P.I / (1+dist (read K) c) ∧
    S P K c + O P K c = P.I := by
  simpa only [S,O,signal,dist,one_pow,one_mul] using pair_mean P (nn (read K-c)) 1

theorem shear_gain (K : Six ℝ) :
    let d := theta K^2 + 2/15 * frobenius (shear K)
    S P K 0 = P.I / (1+d) ∧ O P K 0 = d * P.I / (1+d) := by
  dsimp only
  rw [← split,(formula P K 0).1,(formula P K 0).2.1,signal,dist,sub_zero]
  exact ⟨rfl,rfl⟩

theorem rest (hi : 0 < P.I) (K : Six ℝ) : O P K 0 = 0 ↔ K = 0 := by
  rw [(formula P K 0).2.1,dist,sub_zero,div_eq_zero_iff,
    or_iff_left (show (1+square (read K)) ≠ 0 by linarith [nn (read K)]),
    mul_eq_zero,or_iff_left hi.ne',zero]
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Gains.lean#L47")[静止判据]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2165")[4 条路径]）要求正参照，否则两项都是零。`frobenius` 返回范数平方。对称矩阵换正交标架后，#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Objectivity.lean#L32")[客观性]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2171")[3 条路径]）保证均方与剪切的范数平方不变。任给非零偏置，比较时还须指定它所对应的方向。

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Optimal.lean#L45")[最优性]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2176")[2 条路径]）比较六条单位轴线等权采样的上下界，分别在纯剪切和纯伸缩上检验。这个结论约束测量的条件数，没有断言最优轴线的标记唯一。
]

#pagebreak()

// B.27　标定、次数和误差
#sheet(12.8pt,9.2pt,15pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.27　标定、次数和误差
]
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Gains.lean#L66")[有参照的反演]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2180")[3 条路径]）用零偏置和六个坐标偏置。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Gains.lean#L70")[少一组的反例]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2185")[4 条路径]）允许固定任意基点和至多五个其他中心。即使同时报告两项也会碰撞。

#leanfrag(tight:true)[
```lean
theorem seven {i : ℝ} (hi : 0 < i) (K : Six ℝ) :
    reconstruct i (signal i (read K)) = K := by
  rw [reconstruct,(calibrated hi _).2,recover,inverse]

theorem necessary {m : ℕ} (hm : m < 6) (base : Six ℝ) (c : Fin m → Six ℝ) :
    ∃ K H : Six ℝ, K ≠ H ∧
    (S P K base,O P K base) = (S P H base,O P H base) ∧
    ∀ i, (S P K (c i),O P K (c i)) = (S P H (c i),O P H (c i)) := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Calibration.lean#L93")[去掉保存的参照]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2191")[3 条路径]）时，再测一次相反偏置即可。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Calibration.lean#L42")[七组简并]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2196")[6 条路径]）允许两个真实的正参照，用对称项作为唯一输出。两个下界都以事先固定中心为前提。

#leanfrag(tight:true)[
```lean
theorem independent {i : ℝ} (hi : 0 < i) (K : Six ℝ) (k : Fin 6) :
    let s := signal i (read K)
    contrast k s = i ∧ reconstruct (contrast k s) s = K := by
  dsimp only
  rw [eighth hi,seven hi]
  exact ⟨rfl,rfl⟩
```
]

#leanfrag(tight:true)[
```lean
theorem dark_seven (b : Six ℝ) (c : Fin 6 → Six ℝ) :
    ∃ i j : ℝ, realized i ∧ realized j ∧ 0 < i ∧ 0 < j ∧
      ∃ K H : Six ℝ, K ≠ H ∧ signal i (read K) b = signal j (read H) b ∧
        ∀ k, signal i (read K) (c k) = signal j (read H) (c k) := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Noise.lean#L32")[误差上界]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2204")[4 条路径]）针对从增益换算出的距离平方。零偏置误差在六个坐标中共用。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Noise.lean#L53")[达到等号的张量]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2210")[3 条路径]）排除了仅因把误差当成独立数而放大常数的可能。

#leanfrag(tight:true)[
```lean
theorem saturation (ε : ℝ) (he : 0 ≤ ε) :
    ∃ x y : Six ℝ, Close (dist x) (dist y) ε ∧
      frobenius (form (dist x) - form (dist y)) = 225/2 * ε^2 := by
```
]
]

#pagebreak()

// B.28　从局部长度到静态总量
#sheet(12.8pt,9.2pt,15pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.28　从局部长度到静态总量
]
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/RodExperiment.lean#L38")[六个标记方向]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2215")[5 条路径]）把实验标尺与张量读数相连。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Conservation.lean#L49")[历史判据]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2222")[5 条路径]）讨论所有制备对在限制到一个切片后能否保持总增益。某一对恰好给出恒定读数不足以替代此量词。

#leanfrag(tight:true)[
```lean
theorem rods (h : Ready r t x n) :
    sixRates r t x n = read (atRod r t x n) := by
  have e (a b c : ℝ) (u : a^2+b^2+c^2 = 1) :
      actualRate r t x n a b c = ray (atRod r t x n) a b c :=
    (all_lengths r t x h.smooth _ _ _ _ _ _ ((h.frame a b c).trans u)).symm
  obtain ⟨a,b,_⟩ := roots
  rw [directions,sixRates]
  congr 1 <;> apply e <;> simp only [neg_sq,a,b] <;> linarith [weights.2.2.1]
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Screen.lean#L52")[曲面质量]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2229")[4 条路径]）先按长度和剪切计算，再证明与独立测试决定的曲面规则相符。`Local` 登记几何关系，`Tests` 登记规则所通过的测试。

#leanfrag(tight:true)[
```lean
theorem gravity (r : Rods X V) (t : ℝ) (n : X → V) (G : ℝ) (h : r.Local)
    {F : Rule} (f : Tests G (r.screen t).R F) :
    fromLengths r t n G = (r.screen t).calibrated F := by
  unfold fromLengths Screen.calibrated
  simp_rw [f.resolve,← Axes.shear_section,Axes.restrict r h t]
```
]

下段取自#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Ledger.lean#L74")[固定各方向长度的证明]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2235")[3 条路径]）后半部。`fixed` 先消去伸缩张量，再固定空间项。`hm` 是仪器读数相同，`ha` 是独立曲面规则的读数相同。最后的改写传播到总变差和扫描族下确界。

#leanfrag(tight:true)[
```lean
    | some r =>
      have fixed := f w l r e
      unfold fromLengths
      simp_rw [Axes.fixed r fixed,r.same (loc w l r e) fixed t u]
  have hm : meter C N U G i t = meter C N U G i u :=
    (readout C N U hi same t).trans (hg.trans (readout C N U hi same u).symm)
  have ha : actual C F t = actual C F u := (he t).symm.trans (hm.trans (he u))
  refine ⟨he t,he u,hm,?_,?_,?_⟩
  · intro w
    rw [hm]
  · rw [hm]
  · rw [ha]
```
]
]

#pagebreak()

// B.29　检查是否把能量守恒写进前提
#sheet(12.8pt,9.2pt,15pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.29　检查是否把能量守恒写进前提
]
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Total.lean#L60")[无输入网络的总量定理]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2240")[15 条路径]）把所有待证性质打包为 `Result`。`i` 从一次预测实验保存。`D` 衡量两个几何剖面之差。最后一个蕴含才使用各方向长度固定。比较式容许扩展非负实数。

#leanfrag(tight:true)[
```lean
def Result (j : ℝ → B →⋆ₐ[ℝ] A) : Prop :=
  let U := detector p q j
  let i := saved p q j r H c
  let A₁ := meter C N U G i
  let E := fun v => low (A₁ v) J
  let D := ⨆ w, total (fun l => geometry C N G t w l - geometry C N G u w l) J
  (∀ s, Universal (j s)) ∧ 0 < i ∧
  (∀ s K d, Axes.S (U s) K d + Axes.O (U s) K d = i) ∧
  (∀ s K, Axes.reconstruct i (Axes.S (U s) K) = K) ∧
  E t = low (geometry C N G t) J ∧ E t = low (actual C F t) J ∧
  E t ≤ E u + D ∧ E u ≤ E t + D ∧
  ((∀ w l a, C w l = some a → a.room.fixed) →
    A₁ t = A₁ u ∧ (∀ w, total (A₁ t w) J = total (A₁ u w) J) ∧
    E t = E u ∧ low (actual C F t) J = low (actual C F u) J)
```
]

#leanfrag(tight:true)[
```lean
variable (sep : distinguish p q)
    (loc : ∀ w l a, C w l = some a → a.Local)
    (cal : ∀ w l a, C w l = some a → ∀ s, Tests G (a.screen s).R (F w l s))

include po so sep loc cal

theorem energy (law : ∀ s, Universal (j s)) : Result p q C F N J G r H c t u j := by
  have hi := lit p q j cstar sep law r H c
  have eq := transfer p q j law r H c
  have m := moving C F N J (detector p q j) hi eq loc cal t u
  exact ⟨law,hi,eq,fun s => earlier hi (eq s),m.1,m.2.1,m.2.2.1,m.2.2.2,
    fun f => (stationary C F N J (detector p q j) hi eq loc cal f t u).2.2⟩

theorem closed_system (M : Response.Network j I) (iso : M.isolated) :
    Result p q C F N J G r H c t u j :=
  energy p q C F N J G r H c t u sep loc cal (isolate M iso)
```
]

`sep` 选择可区分的制备，`loc` 与 `cal` 指定曲面和独立质量测试。内部定理 `energy` 接收称序律，最末一行用隔离和内部方程证明该输入。`E` 的数值还依赖几何、引力常数和扫描族。
]

#pagebreak()

// B.30　同一几何问题的两种动力学
#sheet(12.8pt,9.2pt,15pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.30　同一几何问题的两种动力学
]
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Total.lean#L64")[二次方程]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2257")[8 条路径]）与#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Total.lean#L68")[局域量子演化]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2267")[8 条路径]）分别给出 `energy` 所需的称序守恒。两条推导共用同一经典长度实验。若实验中的方向分量也是算符，须另行处理涨落。

#leanfrag(tight:true)[
```lean
theorem field_system (M : Response.Quadratic j I) (iso : ∀ a v, M.port a v = 0) :
    Result p q C F N J G r H c t u j :=
  energy p q C F N J G r H c t u sep loc cal (nonlinear M iso)

theorem quantum_system (M : Response.Spin j I) (iso : ∀ v k l, M.port k l v = 0) :
    Result p q C F N J G r H c t u j :=
  energy p q C F N J G r H c t u sep loc cal (spin M iso)
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Revisit.lean#L54")[四次回访的平均读数]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2277")[4 条路径]）考察前两次事件。`c` 是共同的尺度参数。零偏置两项都相等，平均信号已包含剪切平方。

#leanfrag(tight:true)[
```lean
theorem blind (c : ℝ) :
    let A := mark w 0 c
    let B := mark w π c
    Axes.S (P 0) A 0 = Axes.S (P π) B 0 ∧ Axes.O (P 0) A 0 = Axes.O (P π) B 0 := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Revisit.lean#L72")[逐方向反演]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2283")[3 条路径]）对四个事件都给出正确总量，且前两个总量严格不同。下段中 `visits` 提供实际事件的数据，`table` 提供独立算出的总量，`thresholds` 提供比较所需的不等式。

#leanfrag(tight:true)[
```lean
theorem resolves {Y L : Type*} [MeasurableSpace L] (S : Family Y L)
    (d : S.Axes) (c : ∀ u, S.smooth u) {G : ℝ} (hg : 0 < G) :
    (∀ t ∈ ({0,π,2*π,3*π} : Set ℝ), estimate P w i G t = value S w G t) ∧
    value S w G π < value S w G 0 := by
  obtain ⟨a,b,p,q⟩ := w.visits
  obtain ⟨h₀,h₁,h₂,h₃⟩ := w.table S d c hg
  obtain ⟨u,v,r,l⟩ := w.thresholds
```
]

检测是否有剪切与识别哪个方向以何种符号伸缩是两个问题。后者才足以判定这里的质量差。
]

#pagebreak()

// B.31　全部偏置仍丢失量子信息
#sheet(12.8pt,9.2pt,15pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.31　全部偏置仍丢失量子信息
]
在#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/QuantumGain.lean#L48")[算符剪切公式]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2288")[6 条路径]）中，`moment` 对滤波后的二次量取期望。算符之和先于平方。用期望值的平方替代它会漏掉方差。

#leanfrag(tight:true)[
```lean
theorem shear_gain (K : Six (selfAdjoint A)) :
    let d := moment ω B (theta K) + (2/15)*size ω B (shear K)
    S ω B P (Axes.read K) = P.I/(1+d) ∧ O ω B P (Axes.read K) = d*P.I/(1+d) := by
  dsimp only
  rw [← isotropic]
  exact ⟨(settings _ _ _ _).1,(settings _ _ _ _).2.1⟩
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Pauli.lean#L75")[泡利矩阵反例]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2296")[6 条路径]）给出两个张量，对任意经典偏置的两项增益完全相同。改用先组合方向再测量的实验，重建值分别为一和零。

#leanfrag(tight:true)[
```lean
theorem blind {E : Type*} [AddCommGroup E] [Module ℝ E] (P : Experiment E)
    (c : Six ℝ) (h : 0 < P.I) :
    let X := shift (Axes.read K) c
    let Y := shift (Axes.read H) c
    S state 1 P X = S state 1 P Y ∧ O state 1 P X = O state 1 P Y ∧
    Directions.reduce P.I (taps state 1 P (Axes.read K)) = 1 ∧
    Directions.reduce P.I (taps state 1 P (Axes.read H)) = 0 := by
  dsimp only
  rw [(settings _ _ _ _).1,(settings _ _ _ _).1,
    (settings _ _ _ _).2.1,(settings _ _ _ _).2.1,indistinguishable,
    decode _ _ _ h rfl,decode _ _ _ h rfl]
  exact ⟨rfl,rfl,distinguish⟩
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Interval.lean#L45")[半径界]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2304")[5 条路径]）适用于一般输入。在中心化的特定曲线族上，#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/SharpInterval.lean#L49")[区间可达性]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2311")[5 条路径]）证明每个值都能实现。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/SharpInterval.lean#L60")[极小极大下界]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2318")[5 条路径]）允许估计器读取整条曲线，选择区间中点达到该下界。

#leanfrag(tight:true)[
```lean
theorem exact_range (q d : ℝ) :
    (∃ K, compatible q K ∧ QShape.diagonal state 1 (plane K) = d) ↔
    -15*q/4 ≤ d ∧ d ≤ 9*q/4 := by
```
]
]

#pagebreak()

// B.32　量子补测与经典标尺的区别
#sheet(12.8pt,9.2pt,15pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.32　量子补测与经典标尺的区别
]
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/MinimumTaps.lean#L36")[两组补测的反例]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2325")[9 条路径]）对任意两组固定权重构造碰撞。相同的是两组线性组合算符本身，故读取它们的任意函数也无助于区分。

#leanfrag(tight:true)[
```lean
theorem minimum {E : Type*} [AddCommGroup E] [Module ℝ E] (P : Experiment E)
    {i : ℝ} (hi : 0 < i) (ref : P.I = i) (w : Fin 2 → Six ℝ) :
    ∃ K H : Six (selfAdjoint M),
      (∀ c, S state 1 P (shift (Axes.read K) c) = S state 1 P (shift (Axes.read H) c) ∧
        O state 1 P (shift (Axes.read K) c) = O state 1 P (shift (Axes.read H) c)) ∧
      (∀ j, lin (w j) (Axes.read K) = lin (w j) (Axes.read H)) ∧
      Directions.reduce i (taps state 1 P (Axes.read H)) <
        Directions.reduce i (taps state 1 P (Axes.read K)) := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Ordered.lean#L55")[滤波后的局部变化式]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2336")[4 条路径]）保留两个面的权重和曲率项。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/QuantumChain.lean#L38")[量子实验的整体结论]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2342")[10 条路径]）用同一个从历史推出的正参照。`pos` 还要求相应滤波权重为正。

#leanfrag(tight:true)[
```lean
theorem chain (M : Response.Network j I) (iso : M.isolated) (t u : ℝ) :
    let i := saved p q j r H c
    (∀ s, Universal (j s)) ∧ 0 < i ∧
    (∀ s B₀ Y, S ω B₀ (detector p q j s) Y + O ω B₀ (detector p q j s) Y = i) ∧
    Result ω (detector p q j) C G i S₀ t u := by
  have h := isolate M iso
  have hp := lit p q j cstar sep h r H c
  have hc (s : ℝ) : (detector p q j s).I = saved p q j r H c :=
    (Axes.formula _ 0 0).2.2.symm.trans (transfer p q j h r H c s 0 0)
  exact ⟨h,hp,fun s B₀ Y => (control p q ω r H c sep h s B₀ Y).2,
    both ω (detector p q j) C G _ S₀ hp hc pos t u⟩
```
]

与之对照，#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/ReadingChain.lean#L81")[标尺版本]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2354")[16 条路径]）从实际长度的导数得到经典方向输入。`frames` 检查每个位置的正交标架与可微性。

#leanfrag(tight:true)[
```lean
theorem from_rods (frames : regular C N) (M : Response.Network j I) (iso : M.isolated) :
    Readout p q C F N J G r H c t u j := by
  unfold Readout
  simp only [equals C N _ frames]
  exact closed_system p q C F N J G r H c t u sep loc cal M iso
```
]
]

#pagebreak()

// B.33　局部质量如何成为扫描总量
#sheet(12.8pt,9.2pt,15pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.33　局部质量如何成为扫描总量
]
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/HopfSweep.lean#L78")[霍普夫扫描]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2372")[7 条路径]）中，剖面从零出发，走到带符号的峰值，再回到零。`absolute` 给出总变差为其绝对值的两倍。这里的绝对值来自对剖面的分割。

#leanfrag(tight:true)[
```lean
theorem absolute (m : ℝ) : total (curve m) (Icc 0 π) = ENNReal.ofReal (2*|m|) := by
  rcases le_total 0 m with h | h
  · rw [abs_of_nonneg h,positive h]
  · have e : (fun u => -curve m u) = curve (-m) := by funext u; simp [curve]
    rw [← invert (curve m),e,abs_of_nonpos h,positive (neg_nonneg.mpr h)]

def point (G a b U V : ℝ) := peak a b ^ 3/(2*G) * psi (twist a b) U V
def energy (G a b U V : ℝ) := peak a b ^ 3/G * |psi (twist a b) U V|

theorem energy_eq {G : ℝ} (hg : 0 < G) (a b U V : ℝ) :
    total (curve (point G a b U V)) (Icc 0 π) = ENNReal.ofReal (energy G a b U V) := by
  have h : 0 ≤ peak a b ^ 3/(2*G) := by unfold peak; positivity
  rw [absolute,point,abs_mul,abs_of_nonneg h,energy]
  congr 1
  ring
```
]

规则通过测试后，不同标记得到相同剖面。对这个族取下确界不会改变结果。若换用测地球面，即使是同一个圆三球也会得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/PathChoice.lean#L39")[不同的有限总量]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2381")[5 条路径]）。

#leanfrag(tight:true)[
```lean
theorem two_totals {G t : ℝ} (hg : 0 < G)
    {a : ℝ → ℝ} (ha : 0 < a t) (U : ℝ) (speed : deriv a t = a t*U) :
    let S := total ((Radial.ProperRound.metric a).mass G t) (Icc 0 π)
    let T := total (curve (point G (a t) (a t) U U)) (Icc 0 π)
    0 < S ∧ S < T ∧ T < ⊤ ∧ T = ENNReal.ofReal factor * S := by
```
]

`S` 与 `T` 分别只使用一种扫描。二者的公共因子含同一引力常数和尺度变化率，倍数差来自曲面的几何。证明没有把每个局部规则单独乘上可调常数。若把两个扫描合并成一个可选族，下确界将取两者中较小者。是否应如此合并，仍须说明物理理由。
]

#pagebreak()

// B.34　由真空场到总量
#sheet(12.8pt,9.2pt,15pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.34　由真空场到总量
]
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Einstein.lean#L59")[里奇张量]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2388")[2 条路径]）在正交标架中逐分量计算。`At` 的约束与两条演化式给出爱因斯坦方程，`lapse` 保证可以消去时间换算因子。

#leanfrag(tight:true)[
```lean
theorem full :
    ric (U s) (V s) (Y a b s) (H b s) (D N U s) (D N V s)
      (D N (Y a b) s) (D N (H b) s) = diagonal (-Λ) Λ Λ := by
  have rel : H b s * Y a b s = 2 * (1/a s)^2 := by
    have ha := h.horizontal
    have hb := h.vertical
    unfold H Y twist
    field_simp
  apply (einstein _ _ _ _ _ _ _ _ rel).2
  rw [D,D,h.hu.deriv,h.hv.deriv,mul_div_cancel_left₀ _ h.lapse.ne',
    mul_div_cancel_left₀ _ h.lapse.ne']
  exact ⟨h.constraint,rfl,rfl⟩
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Transport.lean#L70")[积分预报]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2392")[5 条路径]）把初始有符号量与剪切源相加。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/VacuumUnique.lean#L54")[轨道唯一性]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2399")[10 条路径]）另用同一时钟和相同初值比较两条轨道，允许两个时间任意排序。

#leanfrag(tight:true)[
```lean
theorem predict (hp : p.Solves N Λ [[s,t]]) (hq : q.Solves N Λ [[s,t]])
    (hn : ContinuousOn N [[s,t]]) (start : p.snapshot s = q.snapshot s) :
    p.snapshot t = q.snapshot t := by
  obtain ⟨ha,hb,hU,hV⟩ := data (hp t right_mem_uIcc) (unique hp hq hn (read_eq start))
  rw [snapshot,snapshot,ha,hb,hU,hV]
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/VacuumMeter.lean#L27")[真空测量定理]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2411")[18 条路径]）将上述步骤与历史态确定、仪器解码合并。三种表达分别来自双尺度剖面、单方向补测及积分预报。

#leanfrag(tight:true)[
```lean
    0 < i ∧ m = Hopf.profile F d (v.a t) (v.b t) (v.U t) (v.V t) ∧
    E = ENNReal.ofReal (energy G (v.a t) (v.b t) (v.U t) (v.V t)) ∧
    E = ENNReal.ofReal (gravity G M.Λ (v.a t) (v.b t)
      (squared i (tap P (v.a t) (v.U t) (v.V t))/(v.a t)^2)) ∧
    E = ENNReal.ofReal (peak (v.a t) (v.b t)^3 / G *
      |M.Λ/3 + (contrast v.a v.b v.U v.V M.Λ s +
        ∫ z in (s:ℝ)..(t:ℝ), source v.a v.b v.U v.V M.N z)/v.a t^3|) := by
```
]
]

#pagebreak()

// B.35　同一半径、同一均值与不同质量
#sheet(12.8pt,9.2pt,15pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.35　同一半径、同一均值与不同质量
]
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/TaubJet.lean#L79")[Taub 方程]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2431")[9 条路径]）要求参数和所取时段满足正性条件。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Unbounded.lean#L40")[四倍差]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2442")[6 条路径]）的两组数据落在真空解上。取共同的长度单位后，平均伸缩和剪切平方都相同。

#leanfrag(tight:true)[
```lean
theorem vacuum : At (a L) (b L μ) (U L μ) (V L μ) (N L μ s) 0 s := by
  obtain ⟨hn,ha,hb⟩ := lapse hf hl
  exact ⟨hn,ha,hb,horizontal hl hf,vertical hl hf,temporal hl hf,du hl hf,dv hl hf⟩
```
]

#leanfrag(tight:true)[
```lean
theorem anchor_pair (G : ℝ) :
    Event firstL firstM 2 2 (-7/4) ∧
    Event secondL secondM (-1/2) (-1/2) (13/4) ∧
    theta 2 = 3/4 ∧ shear 2 = 5/4 ∧
    Axes.square (Axes.read (K 2 1)) = 29/16 ∧
    energy G 1 1 2 (-7/4) = 4*energy G 1 1 (-1/2) (13/4) := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/VacuumPair.lean#L24")[零偏置碰撞]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2450")[3 条路径]）对所有参考长度成立。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Unbounded.lean#L31")[无法控制倍数误差]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2455")[8 条路径]）的证明把待反驳的倍数平方后用作构造参数的下界。两个真值若都能被同一预测双向控制，真值之比就不能超过这个平方。

#leanfrag(tight:true)[
```lean
theorem no_factor {G B : ℝ} (hg : 0 < G) (hb : 0 < B) (f : (ℝ × (ℝ → ℝ)) → ℝ) :
    ∃ v, Realized v ∧ (E G v > B * f (input v) ∨ f (input v) > B * E G v) := by
  obtain ⟨v,hv,ha,hc,_,_,he⟩ := unbounded hg (B^2)
  by_contra! h
  have hu := (h v ha).1
  have hl := (h (-1/v) hc).2
  rw [collapse hv] at hu
  linarith only [he,hu,mul_le_mul_of_nonneg_left hl hb.le]
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/VacuumPair.lean#L51")[水平轴补测]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2465")[5 条路径]）保留特定方向，利用圆切片处的真空约束即可恢复总量。

#leanfrag(tight:true)[
```lean
theorem axis {A : Type*} [AddCommGroup A] [Module ℝ A] (P : Rate.Experiment A)
    {i : ℝ} (hi : 0 < i) (eq : P.I = i) (G : ℝ) :
    E G r = peak 1 1^3/(2*G) * (i/tap P 1 r (transverse r)) :=
  round P (initial (event hr)) hi eq
```
]
]

#pagebreak()

// B.36　耦合体系中的演化方程
#sheet(12.8pt,9.2pt,15pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.36　耦合体系中的演化方程
]
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Physical.lean#L41")[物理方程的化简]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2472")[9 条路径]）是双向的。正向从几何与无源电磁方程读出演化，反向将解代回分量方程。`L` 是尘埃密度，须满足由其余变量算出的约束。

#leanfrag(tight:true)[
```lean
theorem reduce {p : Path} {N Λ L s : ℝ} :
    p.Physical N Λ L s ↔ p.On N Λ s ∧ L = p.dust Λ s := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/MatterBalance.lean#L38")[共动密度关系]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2483")[7 条路径]）由场方程求导得到。二者对方向尺度的幂次不同，不能把物质的两条平衡式合成整体质量守恒。

#leanfrag(tight:true)[
```lean
theorem comoving :
    HasDerivAt (fun t => p.a t^2 * p.b t * p.dust Λ t) 0 s ∧
    HasDerivAt (fun t => p.a t^4 * p.light t) 0 s := by
  constructor
  · convert ((h.ha.fun_pow 2).fun_mul h.hb).fun_mul (dust_rate h) using 1
    norm_num
    ring
  · convert (h.ha.fun_pow 4).fun_mul (photon h) using 1
    norm_num
    ring
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/MatterHistory.lean#L19")[六个数的唯一性]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2492")[6 条路径]）把上文的光滑比较用于两个相同初值的解。这里令外部输入为零。

#leanfrag(tight:true)[
```lean
theorem same {p q : Path} {N : ℝ → ℝ} {Λ s t : ℝ}
    (hn : ContinuousOn N [[s,t]])
    (hp : ∀ u ∈ [[s,t]], p.On (N u) Λ u)
    (hq : ∀ u ∈ [[s,t]], q.On (N u) Λ u)
    (e : p.read s = q.read s) : p.read t = q.read t :=
  Response.cauchy (input := 0) (smooth Λ) hn
    (fun u hu => Path.jet (hp u hu)) (fun u hu => Path.jet (hq u hu)) e
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/MatterTransport.lean#L81")[有物质的积分公式]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2500")[6 条路径]）仍以有符号量为中间变量。`flow` 含尘埃、剪切和电磁源。积分结束才取绝对值。

#leanfrag(tight:true)[
```lean
theorem forecast (G : ℝ) (h : ∀ r ∈ [[s,t]], p.On (N r) Λ r)
    (hn : ContinuousOn N [[s,t]]) :
    energy G (p.a t) (p.b t) (p.U t) (p.V t) =
      peak (p.a t) (p.b t)^3 / G *
      |Λ/3 + (contrast p.a p.b p.U p.V Λ s + ∫ z in s..t, p.flow N Λ z)/p.a t^3| := by
```
]
]

#pagebreak()

// B.37　静态闭宇宙的正值与有限性
#sheet(12.8pt,9.2pt,15pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.37　静态闭宇宙的正值与有限性
]
下列登记表只要求完整时间记录分离样本。`separate` 的前提量化区间内的所有时刻。单次快照的分离性须由方程导出。

#leanfrag(tight:true)[
```lean
structure Laboratory (Ω : Type*) [MeasurableSpace Ω] (J : Set ℝ) where
  path : Ω → Path
  L : Ω → ℝ → ℝ
  N : ℝ → ℝ
  Λ : ℝ
  region : OrdConnected J
  interior : IsOpen J
  clock : ContinuousOn N J
  field : ∀ x, ∀ s ∈ J, (path x).Physical (N s) Λ (L x s) s
  separate : ∀ x y, (∀ t ∈ J, (path x).read t = (path y).read t ∧ L x t = L y t) → x = y
  observe : ∀ t ∈ J, Measurable (fun x => (path x).read t)
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Forced.lean#L32")[静态条件]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2508")[5 条路径]）迫使两个主速率均为零，并限制允许的物质。下段是#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Complete.lean#L30")[完整定理]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2515")[21 条路径]）的证明。`hs` 已经从场方程得到历史辨识、标定和总量表达。`fixed` 在此后才使用。

#leanfrag(tight:true)[
```lean
  have hs (u : J) := M.sample.chain p q s u H c G x sep hg
  refine ⟨fun z => ⟨M.infer_dust x z z.property,M.balance x z⟩,hs t,?_⟩
  intro a b fixed
  have e (z : J) : M.sample.totalRead p q s H c G x z =
      ENNReal.ofReal (peak a b^3/G*(twist a b)^2) := by
    obtain ⟨hu,hv⟩ := M.rest fixed z
    obtain ⟨ha,hb⟩ := fixed z z.property
    refine (hs z).2.2.2.2.1.trans (congrArg ENNReal.ofReal ?_)
    change energy G ((M.path x).a z) ((M.path x).b z)
      ((M.path x).U z) ((M.path x).V z) = _
    rw [ha,hb,hu,hv,energy,psi,zero_mul,add_zero,abs_of_nonneg (sq_nonneg _)]
  obtain ⟨ha,hb⟩ := fixed t t.property
  have ha' := (M.field x t t.property).ah.trans_eq ha
  have hb' := (M.field x t t.property).bh.trans_eq hb
  have hp : 0 < peak a b^3/G*(twist a b)^2 := by unfold peak twist; positivity
  exact ⟨(e t).trans (e s).symm,e t,(ENNReal.ofReal_pos.mpr hp).trans_eq (e t).symm,
    (e t).trans_lt ENNReal.ofReal_lt_top⟩
```
]

正性用到两个尺度和引力常数均为正。有限性来自一个明确的实数表达式。这些推理均限于本族霍普夫扫描。
]

#pagebreak()

// B.38　场在演化，空间长度不变
#sheet(12.8pt,9.2pt,15pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.38　场在演化，空间长度不变
]
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/ClockStates.lean#L68")[两条电磁场历史]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2538")[5 条路径]）的应力相同。因此只读应力不能分辨它们，实际制备保留电场和磁场方向。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/StaticUniverse.lean#L52")[显式的仪器实验]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2545")[6 条路径]）由两个点制备算出正参照二分之一。`H,c` 仅用于保存时的设置。

#leanfrag(tight:true)[
```lean
theorem observe_all (s t : (univ : Set ℝ)) (x : Bool) (H c : Axes.Six ℝ) :
    let M := sample ha hb lt
    let T := M.totalRead left right s H c G x
    let u := M.view.instrument left right t
    M.view.base left right s H c = 1/2 ∧
    Axes.S u 0 0 + Axes.O u 0 0 = 1/2 ∧
    T t = ENNReal.ofReal (fixed G a b) ∧
    0 < T t ∧ T t < ⊤ ∧ T t = T s := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Realization.lean#L38")[实现定理]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2553")[16 条路径]）同时要求电场在原点的导数为正，逐时验证几何和电磁方程、源项不等式，并在任意两时刻比较总量。`E` 在 `M.path` 内表示电场，`T` 表示总量。

#leanfrag(tight:true)[
```lean
theorem realized (hg : 0 < G) (s t : (univ : Set ℝ)) :
    let M := lab ha hb lt
    let T := M.sample.totalRead left right s 0 0 G false
    0 < deriv (M.path false).E 0 ∧
    (∀ x u, (M.path x).Physical 1 M.Λ (M.L x u) u) ∧
    (∀ x u, let l := M.L x u
            let r := (M.path x).light u
            0 < l ∧ |r| ≤ l+r ∧ |-r| ≤ l+r) ∧
    M.sample.Outcome left right s t 0 0 G false ∧
    T t = T s ∧ T t = ENNReal.ofReal (fixed G a b) ∧ 0 < T t ∧ T t < ⊤ := by
  let M := lab ha hb lt
  have h := M.full left right s t 0 0 false distinct hg
  have k : ∀ x u, 0 < M.L x u := by
    intro x u
    have hp := (order ha hb lt.le).1
    change 0 < 2*twist a b^2
    positivity
  exact ⟨(moving ha hb lt.le 0 lt).1,fun x u => M.field x u (mem_univ _),
    fun x u => ⟨k x u,(positive_energy _ _ _ (k x u).le).2⟩,h.2.1,
    h.2.2 a b (fun _ _ => ⟨rfl,rfl⟩)⟩
```
]

空间固定与全部场固定是不同的条件。本例说明前者的物理内容，也保留了一个可直接测量的变化。
]

#pagebreak()

// B.39　零点与无穷远
#sheet(12.8pt,9.2pt,15pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.39　零点与无穷远
]
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Crossing.lean#L52")[真空零点]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2571")[10 条路径]）有非零曲率分量，且混合曲率以非零斜率穿过零。取绝对值后读数出现尖点。以下是该例的联合结论。

#leanfrag(tight:true)[
```lean
theorem crossing {G : ℝ} (hg : 0 < G) :
    (∀ s ∈ Icc (0:ℝ) 2, At (a 1) (b 1 1) (U 1 1) (V 1 1) (N 1 1 s) 0 s) ∧
    cross 1 = -2 ∧ deriv (mixed (a 1) (b 1 1) (U 1 1) (V 1 1)) 1 = -3 ∧
    energy G (a 1 1) (b 1 1 1) (U 1 1 1) (V 1 1 1) = 0 ∧
    ¬ DifferentiableAt ℝ
      (fun u => energy G (a 1 u) (b 1 1 u) (U 1 1 u) (V 1 1 u)) 1 := by
```
]

另一个问题出现在非紧空间。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Profiles.lean#L56")[有限半径上的区分]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2583")[4 条路径]）先于极限运算。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/OuterMeter.lean#L42")[径向仪器]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2589")[7 条路径]）还读取空间数据。`P.even` 的输入 `data.q` 不能由零偏置伸缩读数代替。

#leanfrag(tight:true)[
```lean
theorem radial (hi : 0 < i) (same : ∀ K c, Axes.S P K c + Axes.O P K c = i)
    (data : EinsteinInput G) : result P G i data = data.energy := by
  rw [result,EinsteinInput.energy_eq,Data.energy_eq,Data.massEnergy_eq,
    Radial.Slice.energy_identity,← monotone_end]
  have e : (fun x => meter G i (radius x) (Axes.S P 0) (P.even (data.q x))) =
      data.data.spatial.cluster.m := by
    funext x
    exact local_meter P hi same _ _ _
  rw [e]
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/EndsPair.lean#L41")[两个星团的比较]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2598")[12 条路径]）使用同一对制备、相同的时间方向曲线。末端质量一有限一发散。最后一行还给出了第一部分结构信号的统一上界。

#leanfrag(tight:true)[
```lean
    (∀ v, ∀ μ ν : Measure Bool, μ.map (now ha hg v) = ν.map (now ha hg v) → μ = ν) ∧
    (∀ k, (scene ha hg s k).g = (scene ha hg t k).g) ∧
    0 < i ∧ (∀ K c, Axes.S U K c + Axes.O U K c = i) ∧
    (∀ c, Axes.S U 0 c = i/(1+Axes.square (-c))) ∧ Axes.O U 0 0 = 0 ∧
    result U G i (scene ha hg t false) = ENNReal.ofReal (a/(16*G)) ∧
    result U G i (scene ha hg t true) = ∞ ∧
    (∀ z > 0, 0 < (scene ha hg t true).ρ z) ∧
    (∃ B : ℝ≥0∞, B < ∞ ∧ ∀ v r, 0 < r → (scene ha hg v true).sum r ≤ B) := by
```
]
]

#pagebreak()

// B.40　何时可把守恒传到总量
#sheet(12.8pt,9.2pt,15pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.40　何时可把守恒传到总量
]
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Power.lean#L76")[有符号变化率]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2612")[6 条路径]）含正因子和一个可以变号的代数式。读数取绝对值，不能直接在零点对绝对值求导。

#leanfrag(tight:true)[
```lean
def factor (G : ℝ) (a b : ℝ → ℝ) (s : ℝ) := peak (a s) (b s)^3/G

def signed (G : ℝ) (a b U V : ℝ → ℝ) (s : ℝ) :=
  factor G a b s * mixed a b U V s

def reading (G : ℝ) (a b U V : ℝ → ℝ) (s : ℝ) :=
  energy G (a s) (b s) (U s) (V s)

def power (y U V Λ L W : ℝ) :=
  U*(Λ-W)+(V-U)*(3/2*psi y U V+3*y^2-L/2)
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/BalanceTest.lean#L61")[开区间判据]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2620")[6 条路径]）先处理零点，再应用中值定理。`field` 只登记耦合方程，`source` 使用由约束反演的尘埃密度。

#leanfrag(tight:true)[
```lean
theorem test {G : ℝ} (hg : 0 < G) (p : Matter.Path) {N : ℝ → ℝ} {Λ : ℝ}
    {J : Set ℝ} (op : IsOpen J) (con : OrdConnected J) (field : ∀ s ∈ J, p.On (N s) Λ s) :
    (∀ s ∈ J, ∀ t ∈ J,
      reading G p.a p.b p.U p.V s = reading G p.a p.b p.U p.V t) ↔
      ∀ t ∈ J, source p Λ t = 0 := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/PowerMeter.lean#L38")[仪器判据]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2628")[13 条路径]）用实际的尘埃密度。取实数值前先证总量有限。无论功率是否为零，称序和都恒定。总量恒定当且仅当功率在整个区间为零。

#leanfrag(tight:true)[
```lean
theorem power_test :
    let v := M.path x
    let E := M.sample.totalRead p q s H c G x
    let i := M.sample.view.base p q s H c
    0 < i ∧
    (∀ t : J, ∀ K b,
      Axes.S (M.sample.view.instrument p q t) K b +
      Axes.O (M.sample.view.instrument p q t) K b = i) ∧
    ((∀ u t : J, E u = E t) ↔
      ∀ t ∈ J, power (v.y t) (v.U t) (v.V t) M.Λ (M.L x t) (v.light t) = 0) := by
  have h := (M.full p q s s H c x sep hg).2.1
  refine ⟨h.2.2.1,h.2.1,?_⟩
  have e := M.read_eq p q s H c x sep hg
```
]
]

#pagebreak()

// B.41　总量在任意短的时段内变化
#sheet(12.8pt,9.2pt,15pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.41　总量在任意短的时段内变化
]
以下各式限于零宇宙学常数的双轴真空。在#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Critical.lean#L69")[两类临界点]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2643")[6 条路径]）上，`testField` 从正变负。若混合曲率为零则不可能是这样的点，所得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Extrema.lean#L24")[尖点]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2651")[5 条路径]）有严格局部极小值。

#leanfrag(tight:true)[
```lean
theorem descends (h : At a b U V n 0 s)
    (z : V s-U s = 0 ∨ level a b U V s = 0) :
    mixed a b U V s ≠ 0 ∧ testField a b U V s = 0 ∧
    ∃ r, r < 0 ∧ HasDerivAt (testField a b U V) r s := by
```
]

#leanfrag(tight:true)[
```lean
theorem zero_crossing (hg : 0 < G) (h : At a b U V n 0 s)
    (zero : mixed a b U V s = 0) :
    reading G a b U V s = 0 ∧
    ¬ DifferentiableAt ℝ (reading G a b U V) s ∧
    ∀ᶠ t in 𝓝[≠] s, 0 < reading G a b U V t := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Extrema.lean#L62")[严格极大值]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2658")[8 条路径]）的证明改看有符号量的平方。它的导数是正系数乘 `testField`。`peak_test` 分别对临界点两侧应用中值定理。

#leanfrag(tight:true)[
```lean
  have law : ∀ᶠ t in 𝓝 s, ∃ c : ℝ, 0 < c ∧
      HasDerivAt (fun u => signed G a b U V u ^ 2) (c*testField a b U V t) t := by
    filter_upwards [field] with t ht
    refine ⟨3*N t*(factor G a b t)^2,?_,ledger G ht⟩
    exact mul_pos (mul_pos (by norm_num) ht.lapse)
      (sq_pos_of_pos (positive hg ht.horizontal ht.vertical))
  filter_upwards [peak_test law eq dr hr] with t ht
  exact sq_lt_sq.mp ht
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/VacuumDrift.lean#L52")[邻近变化定理]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2668")[10 条路径]）排除了任意小邻域内的常值总量。选定的制备、保存时刻和引力常数全程不变。

#leanfrag(tight:true)[
```lean
theorem drift (vac : M.Λ = 0) (op : IsOpen J) (t : J) {ε : ℝ} (he : 0 < ε) :
    let E := M.totalRead p q s H c G x
    let i := M.view.base p q s H c
    0 < i ∧
    (∀ u : J, ∀ K b, Axes.S (M.view.instrument p q u) K b +
      Axes.O (M.view.instrument p q u) K b = i) ∧
    ∃ u : J, |(u:ℝ)-t| < ε ∧ (E u).toReal ≠ (E t).toReal := by
```
]
]

#pagebreak()

// B.42　两支真空解共用一个时钟
#sheet(12.8pt,9.2pt,15pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.42　两支真空解共用一个时钟
]
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/Synchronized.lean#L22")[固有时同步]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2680")[6 条路径]）先对两条轨道各自取正时钟的积分和局部反函数。取两个有效邻域的交，再选一个包含零的开区间。这样可以比较真正的时间导数。

#leanfrag(tight:true)[
```lean
theorem synchronized {r : ℝ} (hr : r ≠ 0) :
    ∃ (J : Set ℝ) (M : Ensemble Bool J), matched M r := by
  have hn : -1/r ≠ 0 := div_ne_zero (by norm_num) hr
  obtain ⟨v,hv,sv⟩ := calibrated hr
  obtain ⟨w,hw,sw⟩ := calibrated hn
  obtain ⟨l,u,h0,sub⟩ := mem_nhds_iff_exists_Ioo_subset.mp (sv.and sw)
  let J := Ioo l u
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/MovingPair.lean#L46")[同一对运动历史]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2688")[11 条路径]）同时满足以下条件。参照总是二分之一。在圆事件 `z`，所有参考长度的零偏置两项都相等。任取保存时刻 `s`，两个总量之比固定，且每一支都在任一时刻附近发生变化。

#leanfrag(tight:true)[
```lean
def trial (M : Ensemble Bool J) (z : J) (G r : ℝ) : Prop :=
  let P := M.view.instrument left right
  (∀ t : J, ∀ H c, Axes.S (P t) H c + Axes.O (P t) H c = 1/2) ∧
  (∀ R, Axes.S (P z) (K r R) 0 = Axes.S (P z) (K (-1/r) R) 0 ∧
        Axes.O (P z) (K r R) 0 = Axes.O (P z) (K (-1/r) R) 0) ∧
  (∀ s : J, let T := reported M s G
    0 < T true z ∧ T false z = r^2 * T true z ∧
    ∀ x (t : J), ∀ ε : ℝ, 0 < ε → ∃ u : J, |(u:ℝ)-t| < ε ∧ T x u ≠ T x t)
```
]

#leanfrag(tight:true)[
```lean
theorem two_histories (hr : r ≠ 0) (hg : 0 < G) :
    ∃ (J : Set ℝ) (M : Ensemble Bool J) (h : matched M r), trial M ⟨0,h.2.1⟩ G r := by
  obtain ⟨J,M,h⟩ := synchronized hr
  refine ⟨J,M,h,fun t H c => (M.view.history left right t H c).trans control,
    fun R => (equal hr _ R).2.2,?_⟩
  intro s
  have l := at_origin h hg s false
  have u := at_origin h hg s true
  have hv : -1/r ≠ 0 := div_ne_zero (by norm_num) hr
  refine ⟨(energy_pos hv hg).trans_eq u.symm,
    l.trans ((ratio hr G).trans (congrArg (fun e => r^2 * e) u.symm)),?_⟩
  intro x t ε he
  exact (M.drift left right s 0 0 G x distinct hg h.2.2.1 h.1 t he).2.2
```
]

`false` 和 `true` 在这里标记两条轨道。整个实验中两条轨道保持相同标记。
]

#pagebreak()

// B.43　从时间记录消去未知半径
#sheet(12.8pt,9.2pt,15pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.43　从时间记录消去未知半径
]
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/ScalarJet.lean#L46")[导数定理]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2701")[8 条路径]）从测得的 `q` 在一个邻域上与几何信号一致出发。通过两次传递邻域等式，可在中心点使用三阶导数。没有要求观测区间外的延拓也满足方程。

#leanfrag(tight:true)[
```lean
theorem reads {q : ℝ → ℝ} (law : ∀ᶠ t in 𝓝 s, Solution v t)
    (same : q =ᶠ[𝓝 s] Q v) :
    Samples q s (Q v s) (Q₁ v s) (Q₂ v s) (Q₃ v s) := by
  have e := law.self_of_nhds
  have d₁ : deriv q =ᶠ[𝓝 s] Q₁ v := by
    filter_upwards [law,same.deriv] with t ht he
    exact he.trans (dq ht).deriv
  have d₂ : deriv (deriv q) =ᶠ[𝓝 s] Q₂ v := by
    filter_upwards [law,d₁.deriv] with t ht he
    exact he.trans (dq₁ ht).deriv
  exact ⟨same.eq_of_nhds,(dq e).congr_of_eventuallyEq same,
    (dq₁ e).congr_of_eventuallyEq d₁,(dq₂ e).congr_of_eventuallyEq d₂⟩
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/ScalarInverse.lean#L49")[给定半径的反演]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2711")[6 条路径]）用三阶式中的奇项区分相反剪切。下段取自#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/ScaleFromTime.lean#L39")[半径恢复]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2719")[7 条路径]），`selects` 选择满足正性限制的代数根。`j` 用记录值及前两阶导数取代几何表达式。几何半径为正，最后的平方根没有符号歧义。

#leanfrag(tight:true)[
```lean
theorem found {v : Orbit} {q : ℝ → ℝ} {s : ℝ} (law : ∀ᶠ t in 𝓝 s, Solution v t)
    (same : q =ᶠ[𝓝 s] Q v) (r : v.a s = v.b s) : radius q s = v.a s := by
  have e := law.self_of_nhds
  have ha := e.horizontal
  obtain ⟨pos,xy,b⟩ := round e r
  have j := reads law same
  obtain ⟨d₁,d₂,_⟩ := coefficients xy
  have sel : select (Q v s) (Q₁ v s) (Q₂ v s) = h v s^2 := by
    rw [d₁,d₂]
    exact selects (polynomial pos b)
  have eq : inverseRadius (Q v s) (Q₁ v s) (Q₂ v s) = X v s := by
    rw [inverseRadius,sel,Q,b]
    ring
  rw [radius,j.base,j.one.deriv,j.two.deriv,eq,X,
    sqrt_sq (by positivity : 0 ≤ 1/v.a s),one_div,one_div,inv_inv]
```
]

二阶足以求出半径。这里没有另证单独恢复半径必须用到二阶。
]

#pagebreak()

// B.44　标量时间实验的输出
#sheet(12.8pt,9.2pt,15pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.44　标量时间实验的输出
]
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/TemporalMeter.lean#L28")[同一次实验的完整反演]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2728")[14 条路径]）要求正引力常数、圆切片、不同制备、开区间、零宇宙学常数和单位固有时钟。`S` 表示从对称增益换算出的时间记录。`s` 是保存参照的时刻，`t` 是识别到圆切片的时刻。

#leanfrag(tight:true)[
```lean
    (s t : J) (sep : p ≠ q) (op : IsOpen J) (vac : M.Λ = 0) (clock : ∀ r, M.N r = 1)

include sep op vac clock

theorem timed {G : ℝ} (hg : 0 < G) (x : Ω) (r : (M.orbit x).a t = (M.orbit x).b t) :
    let S := record M p q s x
    let i := M.view.base p q s 0 0
    0 < i ∧
    (∀ u : J, ∀ H c, Axes.S (M.view.instrument p q u) H c +
      Axes.O (M.view.instrument p q u) H c = i) ∧
    infer S t = M.snap t x ∧
    total G (radius S t) S t = (M.totalRead p q s 0 0 G x t).toReal := by
  obtain ⟨f,e⟩ := on_window M p q s x sep op vac clock t
  have a := complete f e r G
  exact ⟨M.view.positive p q s 0 0 sep,M.view.equal p q s 0 0,a.1,
    a.2.trans (M.decodes p q s 0 0 G x sep hg t).2.symm⟩
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/TemporalMeter.lean#L50")[历史识别]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2744")[7 条路径]）先用两次反演证明瞬时数据相同，再使用由场方程证明的单射性。`one_pos` 仅为调用含引力常数参数的定理取一作单位，识别步骤使用快照部分。

#leanfrag(tight:true)[
```lean
theorem identifies (x y : Ω) (rx : (M.orbit x).a t = (M.orbit x).b t)
    (ry : (M.orbit y).a t = (M.orbit y).b t)
    (eq : data (record M p q s x) t = data (record M p q s y) t) : x = y := by
  have a := timed M p q s t sep op vac clock one_pos x rx
  have b := timed M p q s t sep op vac clock one_pos y ry
  exact M.inject t (a.2.2.1.symm.trans ((from_data eq).trans b.2.2.1))
```
]

时间导数在圆事件求值。未要求邻近切片也是圆的，也未把瞬时各方向速率相等当成圆度条件。
]

#pagebreak()

// B.45　最小阶数在同一对解上检验
#sheet(12.8pt,9.2pt,15pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.45　最小阶数在同一对解上检验
]
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/ScalarTwins.lean#L55")[三阶差]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2753")[7 条路径]）在同一固有时间原点比较两条记录。`twice` 保存零至二阶数据。下面 `comparison` 同时列入低阶碰撞、三阶差异、任意大的倍数差以及两支的反演等式。

#leanfrag(tight:true)[
```lean
def comparison {J : Set ℝ} (M : Ensemble Bool J) (z : J) (G C : ℝ) :=
  ∀ s : J,
    let q := record M left right s
    let T := reported M s G
    twice (q false) = twice (q true) ∧
    Trace.third (q false) z ≠ Trace.third (q true) z ∧
    C*T true z < T false z ∧
    ∀ x, Trace.infer (q x) z = M.snap z x ∧
      Trace.total G (Trace.radius (q x) z) (q x) z = T x z
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/TemporalLimit.lean#L30")[阶数最优性]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2762")[18 条路径]）取决于量词次序。先给出所需的倍数，再构造一对历史。之后可任取保存时刻。最后两行以同一实验调用反演定理。

#leanfrag(tight:true)[
```lean
theorem optimal {G : ℝ} (hg : 0 < G) (C : ℝ) :
    ∃ (r : ℝ) (J : Set ℝ) (M : Ensemble Bool J) (h : matched M r),
      trial M ⟨0,h.2.1⟩ G r ∧ comparison M ⟨0,h.2.1⟩ G C := by
  let r := |C|+1
  have hp : 0 < r := by unfold r; positivity
  have gt : C < r^2 := by
    unfold r
    nlinarith [sq_nonneg |C|,le_abs_self C,abs_nonneg C]
  obtain ⟨J,M,h,w⟩ := two_histories hp.ne' hg
  let z : J := ⟨0,h.2.1⟩
  refine ⟨r,J,M,h,w,?_⟩
  intro s
  have gap := third_gap h hp.ne' s
  have e := w.2.2 s
  refine ⟨gap.1,gap.2.2,(mul_lt_mul_of_pos_right gt e.1).trans_eq e.2.1.symm,?_⟩
  intro x
  have eq := h.2.2.2.2 x
  simp only [Orbit.snapshot,Prod.mk.injEq] at eq
  exact (Trace.timed M left right s z distinct h.1 h.2.2.1 h.2.2.2.1 hg x
    (eq.1.trans eq.2.1.symm)).2.2
```
]
]

#pagebreak()

// 附录 C　机器验证结果与复验方法
#sheet(12.1pt,8.9pt,13pt,td:true)[
= 附录 C　机器验证结果与复验方法
== C.1　重验记录
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder.lean")[证明版本 d39af03d54c0] 使用 Lean 4.24.0 与锁定的 Mathlib。独立复算使用 Python 3.12.16、SymPy 1.14.0 和 mpmath 1.3.0 \[19--21\]。下表据#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/RESULTS.txt")[本次运行]汇总。

#figure(
  align(center)[#table(
    columns: (1.04fr,2.53fr),
    align: (left,left),
    table.header([检验], [运行结果],),

    [编译与内核重验], [757 个模块，15,221 条声明，含 10,659 个定理常量],
    [传递公理], [仅 `propext`、`Classical.choice`、`Quot.sound`],
    [证明依赖], [608 个入口，8,412 条路径，660 组依赖排除检查],
    [论文对照], [2,219 项，708 个编号公式，3,457 个不同的证明引用],
    [代数与数值], [30 组，181 个精确标量残差，56 项断言，21 次数值比较],
    [九项补充复算], [11 组 90 项、9 组 80 项、13 组 86 项、32 组 194 项、27 组 130 项、36 组 341 项、15 组 96 项、39 组 520 项、37 组 481 项精确残差],
  )]
  , kind: table
  )

重验仅导入外部依赖，计数含生成的辅助定理。一条与上游相同的定理换名重验。自加公理、未完成证明及不安全或部分定义均使检查失败。依赖排除检查针对列明的名字，不能替代对物理前提的审查。

#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/REVIEW.txt")[第一组]和#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/MOVING.txt")[第二组]复算附录 D。#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PREDICTION.txt")[第三组]复算预测、曲面质量和标量场反例。#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/RATE.txt")[第四组]核对速率、曲率与物质方程。#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/SHARP.txt")[第五组]复算双速率与四次访问。#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/DIRECTIONAL.txt")[第六组]复算隔离、剪切及耦合时空。#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/KASNER.txt")[第七组]检验三轴真空，另比较九组积分。#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/INTRINSIC.txt")[第八组]复算非线性测量、恒星与尘埃，含 34 次高精度比较。#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/REACTION.txt")[第九组]检验量子反作用，另有 57 次高精度比较。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/Applications.lean")[221 项外部应用]独立调用已构建的证明库。#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/TESTS.txt")[116 项回归测试]含故意损坏的公式、证明摘录、链接及应被拒绝的声明。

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

最后一行打印全部路径。单查圆球尺度律 可把 `all` 换成 `Reaction.Closed.Orbit.from_information`。完整复验以 `AUDIT OK` 与 `Lean: passed.` 为结束标志。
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

这里 $G$ 只在本段表示群。因 $P$ 是希尔伯特--施密特正交投影，$w_G = "Tr" \[ rho thin P \( rho \) \] = "Tr" \[ \( P rho \)^2 \]$，故 $S = w_G$，$O = w_0 - w_G$。后者由统计量做差得到，无需制备带负本征值的余项。见#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L30")[交换算符]、#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L38")[迹公式]与#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L67")[两种制备]。

在闭合幺正演化下，纯度保持，分量可以互相转化。这里的序表示偏离指定对称性的强度。要度量结晶或热力学有序，须另证与相应序参量的关系。将两项除以总量使和恒为一会失去动力学检验能力。

例如对一个量子比特只平均恒等与相位翻转。对角纯态的读数是 $\( S \, O \) = \( 1 \, 0 \)$。等幅纯叠加态的平均为最大混合态，读数是 $\( 1 \/ 2 \, 1 \/ 2 \)$。总量相同，两项都变了。这个例子也说明固定所选群是实验的一部分。

#strong[从守恒到可重建性。] 对状态集上的读数 $I$ 与目标量 $E$，若要求任意两状态同读数就同能量，充要条件是实际取值域上存在 $F$ 使 $E = F compose I$。逐个读数选取代表状态。等读数必等能量使函数值不依赖代表，反向代入即得。第 10.2 节的不同能级说明纯度不满足此要求。该#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L93")[判据]检验信息是否足够。它不排除真实轨道受到额外动力学约束。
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

因此左侧趋零是两者能量按尺寸成比例的充要条件。剖面在小尺度可以完全不同。见#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L31")[扩展极限]与#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L92")[比例判据]。

同样，若从某项起左侧序列的绝对值不超过 $delta$，则每单位长度能量之差的绝对值不超过 $C_G delta$。读数差本身趋零还不够，因为两条不同有限能量的尾部本来就都趋于零。比较前必须乘相对探测长度。

若 $D_1 \( lambda s \) = D_0 \( s \)$ 在充分大的 $s$ 成立，$lambda > 0$，则即使只知道基准仪器的读数，也有

$ E_1 = lambda E_0 . $

这是把同一极限沿伸缩后的自变量求值。若同一物理长度上的曲线尾部也相等，且 $0 < E_0 < oo$，就有 $lambda = 1$。见#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L48")[伸缩公式]、#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L58")[仪器读数]与#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L64")[刚性结论]。

例如，同一无量纲星团剖面取两种长度，空间度规乘 $lambda^2$，体积元乘 $lambda^3$，曲率强度乘 $lambda^(- 2)$。代入式（18）、（19），两条曲线各自横向伸缩，两个对数积分分别不变。附录 A.1 的 $E = a \/ \( 16 G \)$ 随 $a$ 加倍。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L114")[这项比较]不能解释成同一物体的膨胀过程。下面对运动度规重新计算。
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

从#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Separated.lean#L93")[归一化]、#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Separated.lean#L129")[联络唯一性]和#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Separated.lean#L214")[逐项微分]可追至#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Evolving.lean#L102")[截面曲率]与#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Separated.lean#L238")[场张量]。这一步不假设时间平移对称性，也没有把第 12 节只适用于固定空间的公式移到运动切片上。
]

#pagebreak()

// D.4　由局部响应恢复球内质量
#sheet(13.25pt,14.05pt,22.6pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== D.4　由局部响应恢复球内质量
]
记 $U = dot(R) = H R$，$Q = R'$。用球对称中的米斯纳--夏普质量 \[12, 13\] 作为比较量，代入面积半径梯度的模方得

$ m = frac(R, 2 G) \( 1 + U^2 - Q^2 \) = frac(R^3, 2 G) \( K_t + H^2 \) . $

这是给定球面的几何量。其定义独立于作用量端点项。固定空间时膨胀项为零。运动时即使已知道内禀曲率，仍要获得角向膨胀率的大小。见#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L33")[两个方向导数]和#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L50")[球质量分解]。

在空间积分以前，取式（18）的两个局部响应 $w_S \, w_O$。令 $macron(K) = \( K_t + 2 K_r \) \/ 3$。固定正探测长度 $s$，将 $phi.alt \( z \) = z^2 \/ \( 1 + z^2 \)$ 反演为

$ b_s \( w \) = 1 / s^2 sqrt(frac(w, 1 - w)) \, #h(2em) b_s \( w_S \) = \| macron(K) \| \, quad b_s \( w_O \) = sqrt(2) / 3 \| K_t - K_r \| . $

第二式来自三个主值的均方偏差。另记 $sigma$ 和 $tau$ 为 $macron(K)$ 和 $K_t - K_r$ 的符号，零点取正。由两个线性组合解出

$ K_t = sigma b_s \( w_S \) + sqrt(2) thin tau b_s \( w_O \) . $

代入球质量式即可在这个球面上恢复 $m$。见#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L31")[反演]、#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L49")[切向曲率]与#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L80")[局部恢复定理]。此处需要两项、符号与运动数据，所用信息多于空间积分后的称序总和。

在强度有限时，响应严格小于一，分母有定义。接近饱和时该反演可能放大测量误差。第 15.5 节的误差定理针对积分曲线的大尺度尾部，在这里不能充当局部反演的噪声界。

#strong[符号缺失的检验。] 以同一曲率单位计，取 $\( K_t \, K_r \) = \( 5 \, 2 \)$ 或 $\( 1 \, 4 \)$。两者均值都为 $3$，偏差强度都为 $sqrt(2)$，每个探测长度上两项读数都相同，但切向曲率不同。这是#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L64")[点上的代数反例]，没有声称两组值都满足第 12 节的全部整体条件。
]

#pagebreak()

// D.5　何时球面平衡可以延伸到总量
#sheet(13.25pt,14.05pt,22.6pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== D.5　何时球面平衡可以延伸到总量
]
取径向正交基矢指向外方。记 $p = T_11$，$j = T_01$，故外向能流密度为 $- j$。固定随体坐标 $x$，有 $dot(U) = beta R$、$dot(Q) = \( H - H_parallel \) Q$。对 D.4 的几何质量直接求导，再代入两项爱因斯坦方程，得

$ dot(m) = frac(R^2, 2 G) \( - U G_11 + Q G_01 \) = 4 pi R^2 \( - p U + j Q \) . $

当 $j = 0$ 时，$d m = - p thin 4 pi R^2 d R$。右端涉及面积半径变化。$4 pi R^2 d R$ 通常不同于弯曲切片的固有体积变化。见#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L86")[几何求导]、#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L99")[通量项]与#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L109")[压力功]。

#strong[径向端判据。] 选定用 $x arrow.r oo$ 的球质量极限定义总量的径向端。设对足够大的每个 $x$，两时刻间度规规则、上述场方程成立、下列被积函数在时间区间上可积。直接在有限球上积分得

$ W_x = integral_(t_0)^(t_1) 4 pi R^2 N \( - p U + j Q \) thin d t = m \( t_1 \, x \) - m \( t_0 \, x \) . $

给定有限初值 $m \( t_0 \, x \) arrow.r E_0$，则对于每个实数 $E_1$，

$ m \( t_1 \, x \) arrow.r E_1 quad arrow.l.r.double quad W_x arrow.r E_1 - E_0 . $

特别地，严格守恒等价于 $W_x arrow.r 0$。证明只作极限加减。无需交换时间微分与无穷远极限。D.4 的恢复值也满足这一#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L88")[双向判据]。

检验时应同时保留两项的符号。若压力功与穿面能流抵消，极限也可以为零。若只知道没有能流穿越随体球面，仍须检验压力功。第 12 节的固定球面在这一点上有更强的几何限制。

若 $R arrow.r oo$ 且 $m arrow.r E$ 有限，D.4 还要求 $K_t = - H^2 + 2 G E \/ R^3 + o \( R^(- 3) \)$。这是有限性的后果。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L121")[必要极限]不能反过来单凭称序守恒推出。闭合三球面没有这样的无穷远端。
]

#pagebreak()

// D.6　同一系统整体伸缩的充要条件
#sheet(13.25pt,14.05pt,22.6pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== D.6　同一系统整体伸缩的充要条件
]
在 D.3 中改用固有时间，令 $N = 1$，$X = Y = a \( t \) > 0$，固定剖面 $f$，并令 $f \( x \) arrow.r oo$。这里 $x \, f$ 无量纲，$a$ 有长度量纲。用 $f_x$ 表示坐标导数。代入 D.4 得

$ m \( t \, x \) = frac(a f, 2 G) [1 + dot(a)^2 f^2 - f_x^2] . $

#strong[尺度判据。] 取两个时刻，下标表示在相应时刻取值。假设初始球质量极限 $E_0$ 是实数。对任意实数 $E_1$，下列#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L58")[等价关系]成立。

$ lim_(x arrow.r oo) m \( t_1 \, x \) = E_1 med arrow.l.r.double med (dot(a)_1^2 = dot(a)_0^2 med and med E_1 = a_1 / a_0 E_0) . $

#strong[证明。] 从两个有限球面的表达式相减，得到精确差值

$ m \( t_1 \, x \) - a_1 / a_0 m \( t_0 \, x \) = frac(a_1 f^3, 2 G) \( dot(a)_1^2 - dot(a)_0^2 \) . $

两时刻的球质量若都有有限极限，右侧括号必须为零。反过来，括号为零时，任意半径的球质量都已按比例变化，取极限即可。见#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L47")[有限球恒等式]和#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L34")[剖面极限]。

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

#strong[第一步　加速度。] D.6 给出邻域内 $dot(a)^2$ 恒定。若 $dot(a)_(*) eq.not 0$，求导得 $dot.double(a)_(*) = 0$。若 $dot(a)_(*) = 0$，则邻域内速度处处为零，仍有 $dot.double(a)_(*) = 0$。这一步同时覆盖静止情形。见#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L179")[两种速度的证明]。

#strong[第二步　径向导数。] 以下量均取在 $t_(*)$。有限性给出

$ f_x^2 = 1 + dot(a)^2 f^2 - frac(2 G m, a f) \, #h(2em) frac(2 G m, a f) arrow.r 0 . $

所以在外层 $f_x^2 > 1 \/ 2$。又因 $f arrow.r oo$，从任意外层点出发，都能在更远处找到较大的函数值。由中值定理，两点间某处 $f_x > 0$。导数连续且在外层无零点，故整个外层 $f_x > 0$。见#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L142")[向外递增的推导]。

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

此处 $A \, B$ 只用于简写。将 $dot.double(a) = 0$ 代入 D.3 的场张量，分别取#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L78")[径向收缩]和#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L214")[切向收缩]，得到

$ cal(N)_r = frac(2 A, a^2 f) \, #h(2em) cal(N)_theta = frac(f A + B, a^2 f^2) . $

因为 $m = R B \/ \( 2 G \)$ 且 $B_x = 2 f_x A$，对不同的半径权重求导给出

$ partial_x \( m \/ R \) = frac(a^2 f f_x, 2 G) cal(N)_r \, #h(2em) partial_x \( m R \) = frac(a^4 f^3 f_x, G) cal(N)_theta . $

两个系数在外层都严格为正。见#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L95")[比值的导数]和#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L231")[乘积的导数]。

#strong[第四步　极限。] 若 $cal(N)_r gt.eq 0$，则 $m \/ R$ 在外层不减。又因 $m$ 有有限极限而 $R arrow.r oo$，比值趋于零，故在外层只能非正。于是 $E_(*) lt.eq 0$。这就证明了#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L200")[径向界]。

若 $cal(N)_theta gt.eq 0$，则 $m R$ 在外层不减。固定其中一点 $x_0$，有

$ m \( x \) gt.eq frac(m \( x_0 \) R \( x_0 \), R \( x \)) arrow.r 0 #h(2em) \( x arrow.r oo \) . $

故 $E_(*) gt.eq 0$。见#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L251")[切向界]。合并两界后，将 D.6 用于任一尺度为正且有有限质量极限的时刻，得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L287")[跨时刻结论]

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

由#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L27")[一阶导数]和#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L34")[二阶导数]可见，远处 $f \, f_x > 0$，且 $f arrow.r oo$。见#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L42")[无界性]和#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L46")[外层正则性]。

#strong[先求质量。] 代入 D.6，整理为关于 $y$ 的多项式，得到

$ m = frac(t, 2 G) \( 1 - y^2 \/ 4 + b y^3 \) \( 6 b + b y^2 \/ 2 - 3 b^2 y^3 \) \, #h(2em) E \( t \) = frac(3 b t, G) . $

因此任意 $b$ 都给出有限极限。见#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L51")[有限球公式]和#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L63")[极限]。

#strong[再检验两个条件。] 分别代入 D.7.1 的收缩公式，得到

$ cal(N)_r = frac(- 6 b y^2, t^2 f) \, #h(2em) cal(N)_theta = frac(b y \( 3 + 5 y^2 \/ 4 - 6 b y^3 \), t^2 f^2) . $

圆括号趋向 $3$。足够远处，径向条件等价于 $b lt.eq 0$，切向条件等价于 $b gt.eq 0$。见#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L72")[两项收缩]、#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L92")[符号检验]和#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L113")[参数族定理]。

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

中间一行还可逐点检验。当 $b = 0$ 时，任一正则球面的质量与爱因斯坦张量均为零，且 $dot(a) = 1$。见#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L125")[真空实现]。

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

空间紧致无边界。变换 $T = t cosh z$，$Z = t sinh z$ 表明前两维局部平直。识别 $z$ 相差一个周期的点相当于作等距变换。纵向膨胀，球面半径不变。见#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L40")[紧致性]和#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L50")[局部度规恒等式]。

把 $N = 1 \, X = t \, Y = b \, f = 1$ 代入 D.3。混合爱因斯坦张量为 $b^(- 2) "diag" \( - 1 \, - 1 \, 0 \, 0 \)$。源与第 20.2 节相同，$epsilon.alt = 1 \/ \( 8 pi G b^2 \)$，纵向压力为 $- epsilon.alt$，横向压力与能流为零。主导能量条件成立。每个对称球的质量都是 $b \/ \( 2 G \)$。该球质量没有包含沿圆周相隔的所有位置。见#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/DynamicExamples.lean#L49")[从度规到场与读数]。

令 $A = 1 \/ \( 3 b^2 \)$，$B = sqrt(2) \/ \( 3 b^2 \)$。三维体积为 $V = 8 pi^2 t b^2$。沿一个周期积分给出

$ D_S \( s \) = V / s^3 phi.alt \( s^2 A \) \, #h(2em) D_O \( s \) = V / s^3 phi.alt \( s^2 B \) . $

对任一非负均匀强度 $p$，相应的对数积分为 $kappa V p^(3 \/ 2)$，其中 $kappa = pi \/ \( 2 sqrt(2) \)$。故

$ J_S + J_O = frac(8 pi^2 kappa \( 1 + 2^(3 \/ 4) \), 3 sqrt(3)) t / b . $

固定 $b$ 时，两个响应核都与时刻无关，且在正尺度上严格为正。每段固有长度贡献相同，圆周的固有长度则正比于 $t$。增长来自体积。用体积去除这一因子会改变量的定义和第 15 节的质量标定。

任意固定正尺度上两项都严格增长，两个对数积分也分别严格增长，且在每个有限正时刻都有限。见#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L97")[周期积分]、#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L81")[精确系数]和#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L146")[严格不等式]。这否定的是本曲率定义在任意孤立系统中的守恒性。
]

#pagebreak()

// D.9　相同的空间切片可以有不同的能量关系
#sheet(12.7pt,11.4pt,18.7pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== D.9　相同的空间切片可以有不同的能量关系
]
取闭合宇宙的共形时间 $eta$。写 $v = d a \/ d eta$，$w = d v \/ d eta$。令 $N = X = Y = a \( eta \)$，$f \( chi \) = sin chi$。圆三球面的两项读数为

$ D_S \( s \; a \) = frac(2 pi^2 a^3 s, a^4 + s^4) \, #h(2em) D_O = 0 \, #h(2em) J_S + J_O = pi^3 / sqrt(2) . $

同一 $s$ 上，$a = s$ 和 $a = 2 s$ 时的总读数分别是 $pi^2$ 和 $16 pi^2 \/ 17$。见#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/DynamicExamples.lean#L89")[局部投影]、#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L25")[对数积分]和#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L40")[定长检验]。

D.3 的全部场方程等价于以下两式 \[23\]。

$ 3 \( v^2 + a^2 \) = 8 pi G epsilon.alt a^4 \, #h(2em) v^2 - 2 a w - a^2 = 8 pi G p a^4 . $

固定最大半径 $L$。令 $E_(upright(m a t)) = 2 pi^2 a^3 epsilon.alt$，$E_L = 3 pi L \/ \( 4 G \)$。代入下列尺度因子并求导即可核对两种解。

$ p = 0 : quad & a = L \( 1 - cos eta \) \/ 2 \, quad E_(upright(m a t)) = E_L \,\ p = epsilon.alt \/ 3 : quad & a = L sin eta \, quad E_(upright(m a t)) = E_L thin L \/ a . $

两种密度依次满足 $8 pi G epsilon.alt = 3 L \/ a^3$ 与 $8 pi G epsilon.alt = 3 L^2 \/ a^4$。两幅图使用相同的长度单位。

#graphic("figures/size.svg")[图 28　左图改变切片半径，横轴是探测长度。右图改变物理半径，比较尘埃与辐射的物质能量。标记处的横坐标均为二分之一。]

两种解都满足 $d E_(upright(m a t)) = - p thin d \( 2 pi^2 a^3 \)$。压力做功解释了差别。见#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/DynamicExamples.lean#L122")[度规方程]、#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L70")[尘埃]、#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L90")[辐射]与#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L116")[功率恒等式]。
]

#pagebreak()

// D.10　相同读数与实际守恒的区别
#sheet(13.25pt,14.05pt,22.6pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== D.10　相同读数与实际守恒的区别
]
#strong[闭合切片的简并。] 固定随体球 $chi$。由 D.4 及 D.9 的第一条场方程，

$ R = a sin chi \, #h(2em) m = frac(R, 2 G) (1 + frac(v^2 sin^2 chi - a^2 cos^2 chi, a^2)) = frac(4 pi, 3) epsilon.alt R^3 . $

尘埃取 $eta = pi \/ 2$，辐射取 $eta = pi \/ 6$。二者都在膨胀，半径都是 $a = L \/ 2$。两条完整空间响应逐点相同。辐射的物质能量却等于尘埃的两倍，在 $chi = pi \/ 2$ 的球质量也是两倍。按 D.1，加入物理半径仍不能从这两条曲线统一重建物质能量或该球质量。见#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L136")[球质量公式]、#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/ExpandingExamples.lean#L24")[两套度规的比较]与#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L177")[不可重建性]。

#strong[单条轨道上的检验。] 另取非紧、空间平直的辐射解，以固定的长度单位写成 $N = X = Y = eta > 0$、$f \( x \) = x$。D.3 给出

$ 8 pi G epsilon.alt = 3 \/ eta^4 \, quad p = epsilon.alt \/ 3 \, #h(2em) K_t = K_r = 0 \, #h(2em) m \( eta \, x \) = frac(x^3, 2 G eta) . $

所有时刻、所有正探测长度上，两个分量及其对数积分均为零。任一 $x > 0$ 的球质量却严格下降，随 $x arrow.r oo$ 发散。见#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/ExpandingExamples.lean#L70")[场方程]与#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Gravity/ExpandingExamples.lean#L110")[轨道反例]。守恒的空间信号既不能保证球质量不变，也不能保证径向端具有有限总量。

三项检验回答的是不同问题。D.8 中空间紧致，读数本身不守恒。D.9 比较两种状态，否定由读数唯一反演能量。这里的非紧解沿一条真实轨道保持读数，却有压力功。最后一个例子没有构造随时间改变的有限整体质量。

#strong[结论。] 第 15 节在独立标定下恢复静态星团的含引力能量。D.2 检验不同制备的尺寸比例。D.5 至 D.7 给出指定运动模型的质量平衡与符号界。物质积分和指定球面的质量都没有自动取得闭合宇宙唯一总能量的地位。
]

#pagebreak()

// 附录 E　剪切谱与三轴真空的能量测量
#sheet(13.65pt,15.1pt,23pt)[
#metadata("kasner") <kasner>
= 附录 E　剪切谱与三轴真空的能量测量
== E.1　把三阶不变量纳入称序实验
定理 90 利用双轴真空的动力学，从一条时间记录恢复方向信息。如果三个主速率不同，多长的记录才够？本附录给出一族闭合真空。在每一时刻，一根带符号的标尺都能识别历史。把六个方向汇成一个普通读数后，即使保留整个时间轴也会丢失信息。

先处理任意实对称三阶矩阵 $K$。它由带标记的标尺取得，速率已无量纲化。记 $theta = "tr" K \/ 3$，$sigma = K - theta I_3$，$V = "tr" sigma^2$。在仪器端对张量作变换，再按第 59、60 节在六轴上共同优化。对任意变换所得张量 $H$，以较早实验保存的正参照 $i$ 读出

#numberedeq("355")[$ Q \( H \) & = frac(\( "tr" H \)^2 + 2 "tr" \( H^2 \), 15) \,\ S \( H \) & = frac(i, 1 + Q \( H \)) \, #h(2em) O \( H \) = frac(i Q \( H \), 1 + Q \( H \)) . $]

两个增益来自独立的风险优化。式（355）用到了切片之间称序和相同的结论。取三个输入 $K$、$K - I_3$、$sigma + sigma^2$，依次用 $i \/ S - 1$ 得到 $D_0 \, D_1 \, D_s$。

#statement[#strong[定理 92（三个标量读数）。] 在上述条件下，三个对称增益给出带重数的主速率谱。]

#numberedeq("356")[$ theta & = \( 1 + D_0 - D_1 \) \/ 2 \, #h(2em) V = 15 / 2 \( D_0 - theta^2 \) \,\ det sigma & = \( 15 D_s - 2 V - 2 V^2 \) \/ 12 . $]

这里只计传出的增益数。形成第三个输入要用整个张量，故未减少仪器所需的原始标尺数。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/ThreeGains.lean#L37")[三个反演式]不含能量。
]

#pagebreak()

// E.2　主速率谱能决定哪些方向信息
#sheet(13.7pt,15.5pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.2　主速率谱能决定哪些方向信息
]
#strong[证明（定理 92）。] 由式（355）先恢复三个二次量。平移输入时 $Q \( K - I_3 \) = Q \( K \) - 2 theta + 1$，而 $Q \( K \) = theta^2 + 2 V \/ 15$。对实对称无迹矩阵，设三个特征值为 $a \, b \, - a - b$，把幂次展开得

#numberedeq("357")[$ "tr" sigma^3 & = 3 det sigma \, quad "tr" sigma^4 = V^2 \/ 2 \,\ 15 Q \( sigma + lambda sigma^2 \) & = 2 V + 12 lambda det sigma + 2 lambda^2 V^2 . $]

取 $lambda = 1$ 即式（356）。因三个特征值的两两乘积之和为 $- V \/ 2$，令 $w = z - theta$，就得到

#numberedeq("358")[$ det \( z I_3 - K \) = w^3 - 1 / 2 V w - det sigma . $]

实对称矩阵的谱定理给出结论。Lean 直接在六个独立分量上验证#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Spectrum.lean#L43")[非线性响应]和#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/ThreeGains.lean#L57")[行列式恒等式]，包括重根。这里的平方是矩阵乘法。只把每根标尺上的投影各自平方，一般得不到同一实验。

#statement[#strong[定理 93（方向仍有代价）。] 正交共轭保持三个增益，却可能改变固定平面上的行列式。]

#numberedeq("359")[$ K_1 = "diag" \( s \, s \, 0 \) \, #h(2em) K_2 = "diag" \( 0 \, s \, s \) . $]

#strong[证明。] 三种张量变换都与正交共轭交换，迹与平方迹不变。交换第一、三轴使两矩阵对应。把平面固定为前两轴张成的平面，限制矩阵的行列式分别为 $s^2$ 与 $0$。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Rotations.lean#L55")[该差别]可直接进入引力标定。下文固定各轴标记。
]

#pagebreak()

// E.3　三个方向的尺度与真空方程
#sheet(13.7pt,15.5pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.3　三个方向的尺度与真空方程
]
将卡斯纳解 \[44\] 的三个空间坐标按周期 $2 pi$ 取商，得到无空间边界的三环面。取共同长度单位和固有时单位，光速为一。下文长度与时间为相应数值。约定在 $t = 1$ 三个尺度均为一。取 $u > 1$，令 $N = u^2 + u + 1$。

#numberedeq("360")[$ d s^2 & = - d t^2 + a^2 d xi^2 + b^2 d eta^2 + c^2 d zeta^2 \, #h(2em) t > 0 \,\ \( a \, b \, c \) & = \( t^p \, t^q \, t^r \) \, #h(2em) \( p \, q \, r \) = frac(\( u + 1 \, - u \, u \( u + 1 \) \), N) . $]

#statement[#strong[定理 94（封闭三轴真空）。] 式（360）的时空满足零宇宙学常数真空方程，处处曲率非零。除去坐标体积后，体积恰为固有时间。]

#strong[证明。] 代入得 $q < 0 < p < r < 1$ 及

#numberedeq("361")[$ p + q + r & = p^2 + q^2 + r^2 = 1 \,\ \( H_1 \, H_2 \, H_3 \) & = \( p \, q \, r \) \/ t \, #h(2em) a b c = t . $]

令 $T = partial_t$，$X_j$ 为相应单位空间基。非零联络项是 $nabla_(X_j) T = H_j X_j$ 和 $nabla_(X_j) X_j = H_j T$。由#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Frame.lean#L33")[无挠性]与#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Frame.lean#L37")[度规相容]确定联络。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Frame.lean#L62")[收缩曲率]得到对角里奇张量

#numberedeq("362")[$ upright(R i c)_00 & = - sum_j \( dot(H)_j + H_j^2 \) = 0 \, quad upright(R i c)_(j j) = dot(H)_j + H_j sum_k H_k = 0 \,\ chevron.l R \( X_1 \, X_2 \) X_2 \, X_1 chevron.r & = p q \/ t^2 < 0 . $]

式（361）消去了所有里奇分量。商空间上的局部计算相同。Lean 检查全部十六个分量，另用坐标度规复算。周期商的几何解释见上文。
]

#pagebreak()

// E.4　一根标尺为何能辨认整个历史
#sheet(14.15pt,16.400000000000002pt,25.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.4　一根标尺为何能辨认整个历史
]
历史空间取 $Omega = \( 1 \, oo \)$，每一点代表式（360）中固定轴序、时钟原点和单位的一条完整解。不允许在同一标签下另藏未观测的物质自由度。取有符号的对数速率 $H_2$ 为切片观测。标尺认得收缩方向，且仪器知道当前 $t$。

#statement[#strong[定理 95（从解族到概率律）。] 任一正时刻的标尺分布唯一决定历史概率律。对任意不同的两种概率制备，两项预测增益的和严格为正，且与时刻和测量设置无关。]

#strong[证明。] 由两个卡斯纳约束消去另外两项。其和为 $1 - q$，乘积为 $q^2 - q$。故

#numberedeq("363")[$ q & = t H_2 \, #h(2em) d_q = sqrt(\( 1 - q \) \( 1 + 3 q \)) \,\ p & = \( 1 - q - d_q \) \/ 2 \, #h(2em) r = \( 1 - q + d_q \) \/ 2 \, #h(2em) u = r \/ p . $]

$u mapsto q \/ t$ 是标准博雷尔空间上的#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Snapshots.lean#L35")[连续]#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Snapshots.lean#L40")[单射]，在像上有可测逆。每个历史事件可拉回为当前标尺事件。以 $mu \, nu$ 表示概率制备，用 $j_t$ 表示这张映射，则

#numberedeq("364")[$ \( j_t \)_(*) mu = \( j_t \)_(*) nu & med arrow.r.double med mu = nu \,\ mu eq.not nu & med arrow.r.double med S_t \( H \) + O_t \( H \) = i > 0 . $]

第 58 节的#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Directional/View.lean#L83")[预测输运]给出第二行。这里用到了真空解的约束、历史空间的限定和可读标尺。仅仅删去所有外源，无法排除第 56 节的分叉。
]

#pagebreak()

// E.5　完整时间记录与一次非线性补测
#sheet(13.95pt,16.1pt,24.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.5　完整时间记录与一次非线性补测
]
把原始标尺留在仪器端。接收端知道同一对制备的正参照 $i$，可指定独立探测长度 $L > 0$。令 $x = L \/ t$，$P = "diag" \( p \, q \, r \)$，$K = x P$。普通设置的全部数据包括两个增益。即使另外告知平均伸缩率，也只有

#numberedeq("365")[$ theta = x \/ 3 \, quad V = 2 x^2 \/ 3 \, quad Q \( K \) = x^2 \/ 5 \, quad S = frac(i, 1 + x^2 \/ 5) . $]

#statement[#strong[定理 96（丢失与恢复）。] 所有普通记录都与 $u$ 无关。改用 $K + lambda K^2$，给定任意正 $lambda$，一次精确的对称读数就能恢复历史。]

#strong[证明。] 式（365）由式（361）和（355）得出。记 $Pi = p q r$。由 $p q + q r + r p = 0$ 推出 $"tr" P^3 = 1 + 3 Pi$ 和 $"tr" P^4 = 1 + 4 Pi$。代入新张量得

#numberedeq("366")[$ Q \( K + lambda K^2 \) & = b_lambda + c_lambda Pi \,\ b_lambda & = frac(x^2 \( 1 + lambda x \)^2, 5) \, #h(2em) c_lambda = frac(4 lambda x^3 \( 3 + 2 lambda x \), 15) . $]

#numberedeq("367")[$ Pi & = \( i \/ S_lambda - 1 - b_lambda \) \/ c_lambda = q^3 - q^2 \,\ f & = - q = frac(u, u^2 + u + 1) in \( 0 \, 1 / 3 \) \, #h(2em) - Pi = f^2 \( 1 + f \) \,\ frac(i, 1 + b_lambda) & < S_lambda < frac(i, 1 + b_lambda - 4 / 27 c_lambda) . $]

$c_lambda > 0$，第一行右端在负半轴严格递增。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Signals.lean#L57")[唯一的负根]代回式（363）。这次补测只传一个实数，要求正参照已知。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Signals.lean#L38")[普通读数相同]也包括任何时间导数存在时的相同导数。定理 90 的有限阶恢复依赖双轴动力学。

#strong[相容性。] 末行恰是允许的读数范围。收缩指数的绝对值随参数连续地从三分之一下降到零，两端都不取到。第二行的三次式严格递增。用式（366）展开最右端分母，各项均正，故取倒数得到所列开区间。反过来，区间内每个值恰好对应一条标记历史。#link("https://github.com/beiyu252/papers/blob/c58b3fad9e7a9bb27244a8212c080a55f4c04610/symmetry-order/verification/Readout.lean")[接收端证明]还构造了反向所需的参数。
]

#pagebreak()

// E.6　无退化端点的周期扫描
#sheet(13.7pt,15.5pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.6　无退化端点的周期扫描
]
给定一张闭合切片，先登记将要比较的曲面。同一仪器随时间使用相同的角坐标图。取 $0 lt.eq v lt.eq 2 pi$，用一族沿第二轴平移不变的环面覆盖空间

#numberedeq("368")[$ h \( v \) & = \( 1 - cos v \) \/ 2 \, #h(2em) zeta = v + h \( v \) sin xi \,\ partial_xi zeta & = h \( v \) cos xi \, quad partial_v zeta = 1 + 1 / 2 sin v sin xi gt.eq 1 / 2 . $]

#statement[#strong[定理 97（覆盖与面积）。] 一个周期恰好覆盖空间一次。开头和末尾是同一个正面积环面。下式给出面积与面积半径。]

#strong[证明。] 固定 $xi$ 时，式（368）在实直线上给出严格递增的提升，两个端点分别映到 $0$ 和 $2 pi$。介值定理给出#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Foliation.lean#L49")[唯一覆盖]，#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Foliation.lean#L44")[周期性]保证粘合。令

#numberedeq("369")[$ Y & = \( c \/ a \)^2 \, #h(2em) y = Y h \( v \)^2 \, quad s = \( c \/ a \) h \( v \) cos xi \,\ W \( y \, xi \) & = sqrt(1 + y cos^2 xi) = sqrt(1 + s^2) \, #h(2em) d A = a b W thin d xi thin d eta . $]

角括号表示沿 $xi$ 一个周期的均匀坐标平均。以 $4 pi R^2$ 定义面积半径，则

#numberedeq("370")[$ F \( y \) & = chevron.l W chevron.r \, quad J \( y \) = chevron.l cos^2 xi \/ W chevron.r \,\ \| Sigma_v \| & = 4 pi^2 a b F \( y \) \, #h(2em) R = sqrt(pi a b F \( y \)) . $]

诱导度规的两对角元为 $a^2 W^2 \, b^2$。沿第一轴改用弧长坐标即得平坦乘积。第二轴是直的，空间第二基本形式只有第一对角元可能非零。
]

#pagebreak()

// E.7　从时空曲率到同一张质量曲线
#sheet(13.7pt,15.5pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.7　从时空曲率到同一张质量曲线
]
#statement[#strong[定理 98（图面质量）。] 设 $G > 0$，每一点通过第 38 节相同尺度的标定试验。则式（368）上的读数由式（373）给出，与横向弯曲的符号无关。]

#strong[证明。] 正交单位切向量取 $\( X_1 + s X_3 \) \/ W$ 和 $X_2$。以它们张成的平面来算#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Plane.lean#L51")[时空截面曲率]。两个交叉曲率分量为零，故

#numberedeq("371")[$ cal(K) = frac(H_2 \( H_1 + s^2 H_3 \), 1 + s^2) = q / t^2 frac(p + r s^2, 1 + s^2) . $]

再从局部实验算同一项。时间伸缩和空间弯曲在切平面上的无量纲矩阵分别为

#numberedeq("372")[$ U & = R "diag" (frac(H_1 + s^2 H_3, 1 + s^2) \, H_2) \, #h(2em) Z = R "diag" \( d \, 0 \) \,\ cal(L) \( 0 \, U + Z \, U - Z \) & = frac(R, 2 G) \( det U - det Z \) = frac(R^3, 2 G) cal(K) . $]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Plane.lean#L64")[标定定理]允许 $d$ 随位置改变。以面积权重 $W \/ F$ 对局部响应取坐标平均，利用 $s^2 = y cos^2 xi$ 得

#numberedeq("373")[$ C & = frac(\( pi a b \)^(3 \/ 2), 2 G t^2) \, #h(2em) y = Y h \( v \)^2 \,\ m \( v \, t \) & = C q sqrt(F \( y \)) [p F \( y \) + \( r - p \) y J \( y \)] . $]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Meter.lean#L42")[整条曲线的等式]对逐点通过测试的规则同时成立。参照 $i$ 用于解码方向速率。质量的单位由引力标定给出，式（373）没有把无量纲信息直接当成能量。
]

#pagebreak()

// E.8　沿完整周期相加
#sheet(13.65pt,14.6pt,22.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.8　沿完整周期相加
]
固定式（368）这一条扫描，沿用第 39.2 节的最小分段总量。定义两个未作拟合的几何函数

#numberedeq("374")[$ A \( y \) & = F \( y \)^(3 \/ 2) - 1 \, #h(2em) B \( y \) = sqrt(F \( y \)) thin y J \( y \) \,\ Delta \( y \) & = p A \( y \) + \( r - p \) B \( y \) . $]

#statement[#strong[定理 99（正而有限的变差）。] 对每个 $t > 0$，这一扫描给出]

#numberedeq("375")[$ E_u \( t \) & = "Var"_(\[ 0 \, 2 pi \]) m \( dot.op \, t \) = 2 C \( - q \) Delta \( Y \)\  & = frac(\( pi a b \)^(3 \/ 2), G) \( - H_2 \) [H_1 A \( Y \) + \( H_3 - H_1 \) B \( Y \)] . $]

#strong[证明。] 由 $y J = F - chevron.l 1 \/ W chevron.r$ 知 $A \, B$ 非减且在零处消失。正参数时 $B > 0$。质量从 $C q p < 0$ 降到 $v = pi$ 处的最小值，再回到原值。两段各贡献 $C \( - q \) Delta \( Y \)$。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Shape.lean#L77")[拼接证明]没有添加零端点。

#graphic("figures/kasner-graphs.svg")[图 29　左图为环面截线，横纵坐标对应第一和第三个角坐标。右图为两个真空解在单位切片上的标定质量，首尾相接。]
]

#pagebreak()

// E.9　同一时空，两种完整扫描
#sheet(13.95pt,16.1pt,24.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.9　同一时空，两种完整扫描
]
改用平行环面 $zeta = v$。提升对 $v$ 的导数恒为一，对 $xi$ 的导数恒为零。这一族也#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/FlatSweep.lean#L22")[完整覆盖]每一切片，所有叶均非退化。比较时保持坐标周期、制备、标尺、引力常数和逐点的标定试验相同。

#statement[#strong[定理 100（扫描选择）。] 平行扫描的总量在所有正时刻为零。式（368）的扫描在所有正时刻严格大于零。即使另行规定两条扫描的起始质量必须相同，结论仍成立。]

#numberedeq("376")[$ m_parallel \( v \, t \) & = m \( 0 \, t \) = C q p < 0 \,\ "Var"_(\[ 0 \, 2 pi \]) m_parallel \( dot.op \, t \) & = 0 < E_u \( t \) . $]

#strong[证明。] 平行环面的切平面恒由前两轴张成，面积半径为 $sqrt(pi a b)$。式（372）中 $s = d = 0$。积分得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/FlatSweep.lean#L40")[与叶编号无关的质量]。常函数的变差为零。式（375）给出严格不等式。两条扫描都存在通过试验的规则，见#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/FlatSweep.lean#L37")[平行面]和#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Meter.lean#L28")[起伏面]。

若式（85）的路径类包括平行面，下确界就是零。这个结论只用非负性与一个零值成员。它说明仅从覆盖、连续性和同一套局部实验不能挑出严格正的普适能量。

另一方面，给定扫描，方向信息确实能作预报。任取正时刻 $z$，由式（367）恢复 $u$，再把三个尺度和速率推进到该时刻，就得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Recovery.lean#L48")[与逐点实验相同的变差]。整个解码过程不读入初始能量。
]

#pagebreak()

// E.10　无需交换求导与积分的形状估计
#sheet(13.7pt,15.5pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.10　无需交换求导与积分的形状估计
]
现在固定式（368）的起伏扫描。总量含有随时间增大的倾斜程度，也含随时间减小的速率。要比较两项，须控制 $Delta$ 的增长。下面给出只使用代数与积分保序性的估计。

取 $y \, z gt.eq 0$，简记 $W_y = W \( y \, xi \)$。对每个实数 $ell$，由 $\( W_y - ell W_z \)^2 gt.eq 0$ 得

#numberedeq("377")[$ 2 ell W_y & lt.eq \( ell^2 + 1 \) W_z + \( y - z \) frac(cos^2 xi, W_z) \,\ F \( y \)^2 & lt.eq F \( z \)^2 + \( y - z \) F \( z \) J \( z \) . $]

第二行先取平均，再代 $ell = F \( y \) \/ F \( z \)$，此处 $F \( z \) gt.eq 1$。令 $a_0 = sqrt(F \( y \))$，$b_0 = sqrt(F \( z \))$。把下式左边的非负性用于第一行之后的估计

#numberedeq("378")[$ \( a_0 - b_0 \)^2 \( 3 a_0^2 + 2 a_0 b_0 + b_0^2 \) & = 3 a_0^4 - 4 b_0 a_0^3 + b_0^4 \,\ 4 b_0 \[ A \( y \) - A \( z \) \] & lt.eq 3 \[ F \( y \)^2 - F \( z \)^2 \] . $]

记 $l \( z \) = 3 sqrt(F \( z \)) J \( z \) \/ 4$。将式（377）代入式（378）得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Area.lean#L73")[支撑直线]，继而对 $0 < y lt.eq z$ 有

#numberedeq("379")[$ A \( y \) - A \( z \) & lt.eq \( y - z \) l \( z \) \,\ frac(A \( z \), z) & lt.eq frac(A \( y \), y) \, #h(2em) frac(B \( z \), z) lt.eq frac(B \( y \), y) \, #h(2em) frac(Delta \( z \), z) lt.eq frac(Delta \( y \), y) . $]

第一行对所有非负参数有效。互换两点得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Area.lean#L84")[斜率非增]。以 $y$ 为支点分别代入零和 $z$，得到关于 $A$ 的结论。再用 $B \( z \) \/ z = 4 l \( z \) \/ 3$ 与式（374）。全过程在有限区间上比较连续函数。
]

#pagebreak()

// E.11　两时刻之间的严格衰减律
#sheet(13.9pt,15.8pt,25pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.11　两时刻之间的严格衰减律
]
#statement[#strong[定理 101（非静态输运）。] 固定 $u > 1$ 及 $G > 0$，起伏环面的总量在整个正时域严格递减。令]

#numberedeq("380")[$ delta & = 2 \( r - p \) \, #h(2em) d = \( 1 + 3 r \) \/ 2 \, #h(2em) beta = \( 1 + 3 p \) \/ 2 \,\ gamma & = d - delta = \( 1 - r + 4 p \) \/ 2 \, #h(2em) C_(*) = pi^(3 \/ 2) \( - q \) \/ G . $]

这些常数均为正。对任意 $0 < s lt.eq t$ 有

#numberedeq("381")[$ (s / t)^d lt.eq frac(E_u \( t \), E_u \( s \)) lt.eq (s / t)^gamma . $]

#strong[证明。] 此处 $s$ 表示较早时刻。由 $a b = t^(1 - r)$ 和 $Y = t^delta$，式（375）化为以下两个等式

#numberedeq("382")[$ t^d E_u \( t \) & = C_(*) Delta \( t^delta \) \,\ t^gamma E_u \( t \) & = C_(*) frac(Delta \( t^delta \), t^delta) . $]

由式（374）及 $0 < p < r$，第一行右边非减。由式（379），第二行右边非增。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Bounds.lean#L45")[合并两行]并用式（375）的正性，得式（381）。若 $s < t$，上界严格小于一，故得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Bounds.lean#L57")[严格衰减]。

这个推导不要求能量的时间导数存在，也不假设时间平移对称性。体积始终与 $t$ 成正比，但幂界中的两个指数来自不同主轴。式（381）没有给出单一的体积红移律。
]

#pagebreak()

// E.12　早期与晚期的精确幂次
#sheet(13.7pt,15.5pt,24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.12　早期与晚期的精确幂次
]
#statement[#strong[定理 102（两端渐近）。] 在定理 101 的条件下，早期与晚期的主导项分别满足]

#numberedeq("383")[$ lim_(t arrow.b 0) t^gamma E_u \( t \) & = C_(*) \( 4 r - p \) \/ 8 \,\ lim_(t arrow.r oo) t^beta E_u \( t \) & = 2^(3 \/ 2) \( - q \) r \/ G . $]

#strong[证明。] 先取 $y arrow.b 0$。由 $1 lt.eq W lt.eq 1 + y$ 和 $J \( 0 \) = 1 \/ 2$，结合式（379）分别在零与 $y$ 处作支撑，得到

#numberedeq("384")[$ 1 lt.eq F \( y \) & lt.eq 1 + y \, #h(2em) frac(1, 2 \( 1 + y \)) lt.eq J \( y \) lt.eq 1 / 2 \,\ l \( y \) lt.eq A \( y \) \/ y & lt.eq l \( 0 \) = 3 / 8 \, #h(2em) B \( y \) \/ y = sqrt(F \( y \)) J \( y \) . $]

故两个比值的极限为 $3 \/ 8 \, 1 \/ 2$。在式（382）第二行代入，得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/FirstPower.lean#L33")[早期系数]，其值严格为正。

再令 $z = t^(r - p) arrow.r oo$。把 $W \( z^2 \, xi \)$ 夹在 $z \| cos xi \|$ 与该式加一之间，用 $F \( y \) - 1 lt.eq y J \( y \) lt.eq F \( y \)$，得到

#numberedeq("385")[$ frac(F \( z^2 \), z) \, med frac(z^2 J \( z^2 \), z) & arrow.r chevron.l \| cos xi \| chevron.r = 2 \/ pi \,\ frac(A \( z^2 \), z^(3 \/ 2)) \, med frac(B \( z^2 \), z^(3 \/ 2)) & arrow.r \( 2 \/ pi \)^(3 \/ 2) . $]

由于 $t^d = t^beta z^(3 \/ 2)$，用式（382）第一行即得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/LastPower.lean#L56")[晚期系数]。两个极限均取自正时间内部。零时刻的奇点不属于观察空间。
]

#pagebreak()

// E.13　读数随时间如何变化
#sheet(13.65pt,14.6pt,22.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.13　读数随时间如何变化
]
以 $u = 2$ 为例，三个主轴的幂次为 $\( 3 \/ 7 \, - 2 \/ 7 \, 6 \/ 7 \)$，由式（380）得

#numberedeq("386")[$ d = 25 \/ 14 \, #h(2em) gamma = 13 \/ 14 \, #h(2em) beta = 8 \/ 7 \, #h(2em) frac(4 r - p, 8) = 3 / 8 . $]

尽管体积严格线性增长，这两个端点的衰减速度仍不同。图 30 右侧每条曲线都下降，但不同历史之间的大小关系可以反转。取 $G = 1$，下表列出三个时刻测得的总量。

#figure(
  align(center)[#table(
    columns: (0.72fr,1fr,1.05fr,1fr),
    align: (auto,auto,auto,auto,),
    table.header([$u$], [$E_u \( 0.01 \)$], [$E_u \( 1 \)$], [$E_u \( 100 \)$],),

    [2], [42.775847], [0.51920540], [0.00348872],
    [10], [0.61634419], [0.20511381], [0.01272803],
    [1000], [0.00280635], [0.00233902], [0.00028058],
  )]
  , kind: table
  )

#graphic("figures/kasner-time.svg")[图 30　左图是三条轴的尺度，右图是同一预定扫描在三条历史上的总量。两轴均取常用对数，点标出共同单位切片。]

对每组数据直接积分式（371）乘面积元，另由第一、第二类完全椭圆积分计算 $F$ 和 $y J$，再用式（375）。两种算法在九组数值上的相对差小于 $10^(- 34)$。这只检验两种实现的一致性。严格的单调性由#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Bounds.lean#L57")[定理 101 的证明]保证。
]

#pagebreak()

// E.14　所有时刻的标量数据都相同
#sheet(13.95pt,16.1pt,24.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.14　所有时刻的标量数据都相同
]
令 $cal(D)_u$ 包括单位时刻的三条尺度、全部正时刻的体积和平均伸缩、所有正时刻及所有独立探测长度的普通零偏置增益对。时钟和制备均固定。这里没有向接收端传送各向长度的时间曲线，也没有用随历史变化的面积半径编码探测长度。

#statement[#strong[定理 103（任意大的比值）。] 所有 $cal(D)_u$ 相同，且在起伏扫描下单位时刻的正总量之比无上界。]

#strong[证明。] 前半由#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Indistinguishable.lean#L35")[式（360）、（361）和（365）]得到。写 $A_1 = A \( 1 \)$，$B_1 = B \( 1 \)$，$H = pi^(3 \/ 2) \/ G$ 及 $C_0 = H \( A_1 + B_1 \) > 0$。单位切片上有

#numberedeq("387")[$ E_u \( 1 \) & = H frac(u \( u + 1 \), N^2) [A_1 + \( u - 1 \) B_1] \,\ E_2 \( 1 \) & = 6 C_0 \/ 49 . $]

由 $A_1 gt.eq 0$，$B_1 > 0$，方括号小于 $u \( A_1 + B_1 \)$。又 $u^3 \( u + 1 \) < N^2$，故

#numberedeq("388")[$ 0 < u E_u \( 1 \) < C_0 \, #h(2em) frac(E_2 \( 1 \), E_u \( 1 \)) > frac(6 u, 49) . $]

若某个估计值 $a$ 对所有历史都能保证因子 $M gt.eq 1$，相同数据就要求

#numberedeq("389")[$ E_2 \( 1 \) lt.eq M a \, #h(2em) a lt.eq M E_u \( 1 \) \, #h(2em) E_2 \( 1 \) lt.eq M^2 E_u \( 1 \) . $]

取 $u > 49 M^2 \/ 6$ 即得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Indistinguishable.lean#L44")[矛盾]。各条历史仍由切片标尺辨认。损失发生在向外报告汇总读数这一步。
]

#pagebreak()

// E.15　非线性补测的精度极限
#sheet(13.65pt,14.6pt,22.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.15　非线性补测的精度极限
]
#statement[#strong[定理 104（有限精度）。] 正参照精确。设每个传出的增益允许绝对误差 $epsilon > 0$。对任意 $M gt.eq 1$，存在两条历史，其单位时刻总量之比大于 $M^2$，但全部正时刻和全部非负 $L \, lambda$ 的两个增益都同时符合一份记录。]

#strong[证明。] 令 $D = - Pi$。由参数式和式（366）可见

#numberedeq("390")[$ 0 < D = frac(u^2 \( u + 1 \)^2, N^3) < u^(- 2) \, #h(2em) 0 lt.eq c_lambda lt.eq 8 / 3 \( 1 + b_lambda \) . $]

用 $S_(*) = i \/ \( 1 + b_lambda \)$ 和 $O_(*) = i - S_(*)$ 作比较记录。记 $Q_lambda = b_lambda - c_lambda D gt.eq 0$，则

#numberedeq("391")[$ 0 lt.eq S_lambda - S_(*) = O_(*) - O_lambda = frac(i c_lambda D, \( 1 + Q_lambda \) \( 1 + b_lambda \)) lt.eq frac(8 i, 3 u^2) . $]

先取足够大的 $u$ 使右端小于容差，再由式（388）取更大的参数使总量之比超过要求。比较记录只需是允许的仪器输出，无需本身对应扇区内的精确解。故#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Precision.lean#L54")[固定倍数保证失效]。

#graphic("figures/kasner-precision.svg")[图 31　左图总量比无上界。右图把式（391）的对称增益差除以正参照。虚线是所有非负设置的统一上界。横轴左端取扇区边界极限。]
]

#pagebreak()

// E.16　从行列式到绝对误差
#sheet(13.95pt,16.1pt,24.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.16　从行列式到绝对误差
]
相对误差的困难出现在总量接近零时。绝对误差有统一控制。下面只讨论 $t = 1$ 的起伏扫描。先把总量写成两个非负坐标的线性组合

#numberedeq("392")[$ f & = - q in \( 0 \, 1 \/ 3 \) \, quad D = f^2 \( 1 + f \) \,\ X & = f \( 1 + f \) \, quad Z = f \( r - p \) \,\ X^2 & = D \( 1 + f \) \, #h(2em) Z^2 = D \( 1 - 3 f \) \,\ E_u \( 1 \) & = H \[ A_1 \( X - Z \) \/ 2 + B_1 Z \] . $]

式（363）给出第二个平方恒等式和 $3 f < 1$。比较两条历史，设 $f gt.eq g$。用撇号记收缩幂绝对值为 $g$ 的各量。于是 $delta_D = D - D' gt.eq 0$ 且

#numberedeq("393")[$ delta_D & = \( f - g \) \[ f^2 + \( f + g \) \( 1 + g \) \] \,\ 0 & lt.eq 3 D' \( f - g \) lt.eq delta_D . $]

第二行用 $3 g^2 lt.eq f + g$。在式（392）的两个平方中分别作差，得到 $delta_D \( 1 + f \) + D' \( f - g \)$ 与 $delta_D \( 1 - 3 f \) - 3 D' \( f - g \)$。由非负数满足 $\| x - y \|^2 lt.eq \| x^2 - y^2 \|$，可得

#numberedeq("394")[$ \| X - X' \| & lt.eq 2 sqrt(delta_D) \, #h(2em) \| Z - Z' \| lt.eq sqrt(delta_D) \,\ \| E_u \( 1 \) - E_v \( 1 \) \| & lt.eq 2 C_0 sqrt(\| D - D' \|) . $]

末行把前两项代回总量，使用了 $A_1 gt.eq 0$ 和 $B_1 > 0$。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Absolute.lean#L24")[所得常数]与两条历史的参数无关。并不需要给参数规定紧区间。
]

#pagebreak()

// E.17　一次固定补测给出的误差保证
#sheet(14.15pt,16.400000000000002pt,25.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.17　一次固定补测给出的误差保证
]
#statement[#strong[定理 105（单次测量上界）。] 给定正参照 $i$、$G > 0$ 和绝对误差限 $epsilon gt.eq 0$。取固定设置 $t = L = lambda = 1$ 的对称增益。只使用这一个可能含误差的数，存在一个估计器满足]

#numberedeq("395")[$ \| hat(E) - E_u \( 1 \) \| lt.eq 2 C_0 sqrt(5 epsilon \/ i) #h(2em) \( u > 1 \) . $]

#strong[证明。] 以 $S_u$ 表示该设置的精确对称增益，$b_u$ 表示其分母。由式（366）和二次量非负性，

#numberedeq("396")[$ S_u & = i \/ b_u \, quad b_u = 9 \/ 5 - 4 D \/ 3 \, quad 1 lt.eq b_u lt.eq 9 \/ 5 \,\ i \| D - D' \| & = 3 / 4 b_u b_v \| S_u - S_v \| lt.eq 243 / 100 \| S_u - S_v \| . $]

若报告值为 $z$，从所有满足 $\| S_v - z \| lt.eq epsilon$ 的标记中任选一个，输出 $E_v \( 1 \)$。空集时任意输出。真实历史与所选历史的对称读数最多相差 $2 epsilon$，故

#numberedeq("397")[$ i \| D - D' \| lt.eq 243 / 50 epsilon lt.eq 5 epsilon . $]

用式（394）得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/WorstCase.lean#L37")[统一上界]。选择器只用同一解族的预测公式计算相容候选的总量，无需观测真实能量。Lean 使用经典选择证明存在性。若需实际求值，可先将读数区间与允许的精确值域相交，在交集中取一点后用式（367）解唯一负根。

#strong[具体选择器。] 取闭误差区间与式（367）的开区间相交。若有公共点，取交集下确界和上确界的中点。因为开区间两端都不能是唯一公共点，中点必相容，零容差也适用。对第二行的三次式做二分，每一步都保留真根并把区间宽度减半。另见#link("https://github.com/beiyu252/papers/blob/c58b3fad9e7a9bb27244a8212c080a55f4c04610/symmetry-order/verification/readout.py")[接收程序]和第 E.29 节。
]

#pagebreak()

// E.18　任意估计器的误差下界
#sheet(13.95pt,16.1pt,24.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.18　任意估计器的误差下界
]
#statement[#strong[定理 106（最坏情形的精确阶）。] 在定理 104 的误差模型下，令 $0 < 4 epsilon lt.eq 3 i$。即使确定性估计器可以使用每个允许设置的两项增益，仍存在真实历史及相容记录使]

#numberedeq("398")[$ \| hat(E) - E_u \( 1 \) \| > frac(H B_1, 72) sqrt(frac(epsilon, 3 i)) . $]

#strong[证明。] 对 $u gt.eq 2$，由 $N lt.eq 3 u^2$、$u - 1 gt.eq u \/ 2$ 及式（387）得

#numberedeq("399")[$ frac(H B_1, 18) lt.eq u E_u \( 1 \) < C_0 . $]

取 $u = sqrt(3 i \/ epsilon) gt.eq 2$，再取 $v > max { u \, 2 C_0 \/ E_u \( 1 \) }$。式（391）对两条历史同时给出至多 $8 epsilon \/ 9$ 的误差，故比较记录对两者都相容。另一方面，

#numberedeq("400")[$ E_u \( 1 \) - E_v \( 1 \) > frac(E_u \( 1 \), 2) gt.eq frac(H B_1, 36) sqrt(frac(epsilon, 3 i)) . $]

对同一输入只能给出一个数。至少一次误差不小于这段距离的一半，得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/WorstCase.lean#L47")[下界]。结合定理 105 得到最坏绝对误差的精确阶 $sqrt(epsilon)$。常数未作最优化。误差可随设置任意相关，没有独立随机噪声或可反复平均的假设。

以上最坏情形只允许第 E.5 节的非负设置及共同的已知资料。直接传送标尺、传送曲面面积或增加新的物理观测，会改变估计问题。
]

#pagebreak()

// E.19　从六个分量到三个数
#sheet(13.4pt,13.6pt,19.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.19　从六个分量到三个数
]
以下各页节录 Lean 源文件。每组链接给出完整声明和指定依赖路径。先复核#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/ThreeGains.lean#L57")[特征多项式]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2782")[9 条路径]），这里的 `i` 是守恒参照，`Input` 只含三个对称增益。

#excerpt(fs:9.12pt)[
```lean
def report (K : Six ℝ) : Input :=
  (S P K 0,S P (shifted K) 0,S P (bend 1 (shear K)) 0)

def mean (i : ℝ) (a : Input) := (1+squared i a.1 - squared i a.2.1)/2
def normSq (i : ℝ) (a : Input) := 15/2*(squared i a.1 - mean i a ^ 2)
def cubic (i : ℝ) (a : Input) := (15*squared i a.2.2 - 2*normSq i a - 2*normSq i a^2)/12
def recover (i : ℝ) (a : Input) := poly (mean i a) (normSq i a) (cubic i a)
```
]

#excerpt(fs:9.12pt)[
```lean
theorem characteristic (K : Six ℝ) (z : ℝ) :
    recover i (report P K) z = (z • (1 : Mat) - mat K).det := by
  obtain ⟨a,b,c⟩ := read_three P hi law K
  rw [recover,a,b,c,polynomial]
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Rotations.lean#L47")[正交不变性]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2793")[4 条路径]）来自矩阵乘法与转置。下面是#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Rotations.lean#L55")[固定平面反例]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2799")[5 条路径]）的陈述。

#excerpt(fs:9.12pt)[
```lean
theorem orientation (s : ℝ) :
    report P (xFirst s) = report P (zFirst s) ∧
    sectional (xFirst s) = s^2 ∧ sectional (zFirst s) = 0 := by
```
]

固定空间平面是物理设置的一部分。把平面也一起转动会改变所作的比较。

#strong[七个增益的反向检查。] 给定正参照和七个正读数，用式（250）求出六个有符号的投影。它们的均方等于零偏置读数反演的平方距离，当且仅当存在唯一相容张量。充分性先用式（244）得到张量，再由距离差补回六项距离。`seven_test` 与 `calibrated_hopf` 把这项检验接到式（286）的霍普夫标定上。
]

#pagebreak()

// E.20　场方程和历史观测
#sheet(13.4pt,13.6pt,19.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.20　场方程和历史观测
]
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Metric.lean#L45")[真空方程]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2806")[4 条路径]）与#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Metric.lean#L63")[非零曲率]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2812")[3 条路径]）分别检查。第一段对三条独立的速率及其导数做收缩。

#excerpt(fs:9.6pt)[
```lean
theorem contract (A B C u v w : ℝ) :
    tensor A B C u v w =
      diag (-(u+v+w+A^2+B^2+C^2)) (u+(A+B+C)*A) (v+(A+B+C)*B) (w+(A+B+C)*C) := by
  funext i j
  cases i <;> cases j <;> simp [tensor,diag,R,diff,sum,gamma,bracket] <;> ring
```
]

收缩方向的速率先确定标签。随后#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Snapshots.lean#L57")[跨时刻输运]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2817")[10 条路径]）处理任意不同的概率制备。

#excerpt(fs:9.6pt)[
```lean
theorem detects (t : Time) : Function.Injective (ruler t) := by
  intro u v h
  have e : (powers u).q = (powers v).q := (div_left_inj' t.property.ne').mp h
  apply separate
  apply Powers.det_injective
  rw [Powers.value,Powers.value,e]
```
]

#excerpt(fs:9.6pt)[
```lean
theorem transfer (s t : Time) (h : p ≠ q) :
    (∀ μ ν : Measure Sector, μ.map (ruler t) = ν.map (ruler t) → μ = ν) ∧
    0 < saved p q s ∧ (apparatus.instrument p q t).I = saved p q s ∧
    ∀ K c, Axes.S (apparatus.instrument p q t) K c +
      Axes.O (apparatus.instrument p q t) K c = saved p q s := by
  have eq := apparatus.equal p q s 0 0 t
  exact ⟨apparatus.determines t,apparatus.positive p q s 0 0 h,
    (Axes.formula _ 0 0).2.2.symm.trans (eq 0 0),eq⟩
```
]

最后一个全称量词覆盖所有张量与偏置。这里尚未引入扫描总量。
]

#pagebreak()

// E.21　改变一次输入
#sheet(13.4pt,13.6pt,19.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.21　改变一次输入
]
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Moments.lean#L58")[矩公式]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2829")[7 条路径]）让行列式只乘一个显式系数。零设置使该系数消失。

#excerpt(fs:10pt)[
```lean
def baseTerm (l x : ℝ) := x^2*(1+l*x)^2/5
def response (l x : ℝ) := 4*l*x^3*(3+2*l*x)/15

theorem moment (l x : ℝ) :
    square (read (P.probe l x)) = baseTerm l x + response l x * P.det := by
  rw [probe,cost3,P.first,P.second,baseTerm,response]
  ring
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Indistinguishable.lean#L35")[相同数据]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2838")[7 条路径]）中的函数相等同时覆盖所有正时刻。

#excerpt(fs:10pt)[
```lean
theorem blind (h : p ≠ q) (u v : Sector) :
    signal p q 0 u = signal p q 0 v := by
  funext t R
  rw [(record p q t t h 0 u R).1,(record p q t t h 0 v R).1]
  simp [response]
```
]

给定正设置和已保存的参照，#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Signals.lean#L57")[唯一性]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2847")[8 条路径]）量化整个有标记解族。

#excerpt(fs:10pt)[
```lean
theorem single (s t : Time) (h : p ≠ q) {l R : ℝ} (hl : 0 < l) (hr : 0 < R)
    (u : Sector) :
    ∃! v : Sector, (powers v).det =
      invariant l (R/(t:ℝ)) (saved p q s) (signal p q l u t R).1 := by
  rw [decoded p q s t h hl hr]
  exact ⟨u,rfl,fun _ hv => separate (Powers.det_injective hv)⟩
```
]

符号 `l` 表示非线性系数，`R` 在这一步是独立探测长度。

#strong[从报告值出发。] 独立的 `admissible` 与 `from_reading` 先只给出原始对称增益及其范围。由此得到唯一历史、反演成功和所有正时刻的标定预报。例如，两项早期增益各为 1/4，测量时刻、探测长度、非线性系数和引力常数都为 1。读数 1715/5694 给出参数 2。`forecast_example` 证明时刻 3 的预报等式。
]

#pagebreak()

// E.22　曲面几何与局部实验
#sheet(13.4pt,13.6pt,19.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.22　曲面几何与局部实验
]
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Foliation.lean#L49")[唯一覆盖]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2870")[3 条路径]）在一个闭区间的提升上检验。第一段给出周期性和覆盖命题的开头。

#excerpt(fs:9.4pt)[
```lean
theorem periodic (x v : ℝ) :
    lift x (v+2*π) = lift x v+2*π ∧ lift (x+2*π) v = lift x v := by
  simp [lift,h]
  ring

theorem covers (x : ℝ) :
    ∀ z ∈ Icc 0 (2*π), ∃! v, v ∈ Icc 0 (2*π) ∧ lift x v = z := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Plane.lean#L32")[面积元]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2875")[3 条路径]）由图面的度规分量直接得到。

#excerpt(fs:9.4pt)[
```lean
theorem metric {a : ℝ} (ha : 0 < a) (c v x : ℝ) :
    a^2 + (c * Graph.slope x v)^2 = (a*W (levelAt a c v) x)^2 := by
  rw [mul_pow a,Leaf.square (ynn a c v),← tilt_sq,tilt]
  field_simp
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Plane.lean#L51")[时空截面]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2880")[1 条路径]）用标架曲率计算。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Plane.lean#L64")[独立标定]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2883")[4 条路径]）由局部测试恢复同一个量。

#excerpt(fs:9.4pt)[
```lean
def evaluate (P : Powers) (t R s d : ℝ) (L : Rule) :=
  let A := R • form (H P t s) (rate P.q t) 0
  let B := R • form d 0 0
  L 0 (A+B) (A-B)

theorem calibrated {G R : ℝ} {L : Rule} (h : Tests G R L) (P : Powers) (t s d : ℝ) :
    evaluate P t R s d L = R^3/(2*G) * curv P t s := by
  rw [evaluate,h.resolve,determinant,determinant,curv]
  ring
```
]

这里的切平面标架正交归一。矩阵 `B` 的行列式为零。
]

#pagebreak()

// E.23　面积平均与变差
#sheet(13.4pt,13.6pt,19.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.23　面积平均与变差
]
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Meter.lean#L42")[整条质量曲线]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2889")[7 条路径]）保留面积权重。规则允许随点改变，但每一项均须通过独立测试。

#excerpt(fs:9.12pt)[
```lean
def measured (P : Powers) (t a b c : ℝ) (d : ℝ → ℝ → ℝ) (L : ℝ → ℝ → Rule) (v : ℝ) :=
  let y := levelAt a c v
  avg (fun x => W y x * evaluate P t (radius a b y) (tilt a c v x) (d v x) (L v x)) / F y

def Tested (G a b c : ℝ) (L : ℝ → ℝ → Rule) : Prop :=
  ∀ v x, Tests G (radius a b (levelAt a c v)) (L v x)
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Shape.lean#L77")[整周变差]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2898")[11 条路径]）从三个实际端点值开始，先分段再相加。

#excerpt(fs:9.12pt)[
```lean
theorem variation (hc : 0 < C) (hy : 0 ≤ y) :
    total (profile P C y) (Icc 0 (2*π)) = ENNReal.ofReal (2*C*(-P.q)*change P y) := by
  have h : π ≤ 2*π := by linarith only [pi_pos]
  obtain ⟨h₁,h₂,h₃⟩ := endpoint P C y
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Meter.lean#L58")[总量读数]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2911")[6 条路径]）包含实数表达式的严格正性。`ENNReal` 允许一般扫描取无穷。

#excerpt(fs:9.12pt)[
```lean
theorem reading (ht : 0 < t) (hg : 0 < G) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (test : Tested G a b c L) :
    total (measured P t a b c d L) (Icc 0 (2*π)) = ENNReal.ofReal (law P G t a b c) ∧
    0 < law P G t a b c := by
  have h : 0 < unitFactor G t a b := by unfold unitFactor; positivity
  have e : 0 < amp a c := by unfold amp; positivity
  rw [entire P d t test]
  exact ⟨variation P h e.le,mul_pos (mul_pos (mul_pos two_pos h)
    (neg_pos.mpr P.neg)) (gain_pos P e)⟩
```
]
]

#pagebreak()

// E.24　两种扫描的对照
#sheet(13.4pt,13.6pt,19.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.24　两种扫描的对照
]
下面在同一解中固定平行环面。每张面的空间第二基本形式为零，面积半径不依赖叶标号。

#excerpt(fs:9.95pt)[
```lean
def mass (L : ℝ → ℝ → Rule) (v : ℝ) :=
  Leaf.avg (fun x => Surface.evaluate P t (rad P t) 0 0 (L v x))

def tested (G : ℝ) (L : ℝ → ℝ → Rule) := ∀ v x, Tests G (rad P t) (L v x)
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/FlatSweep.lean#L57")[对照定理]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3054")[8 条路径]）同时比较首张曲面和总量。第一项等式把每张平行面的质量与起伏扫描的起点相比较。第二项给出严格不等式。

#excerpt(fs:9.95pt)[
```lean
theorem distinct {G : ℝ} (hg : 0 < G) (ht : 0 < t) (d : ℝ → ℝ → ℝ)
    {L F : ℝ → ℝ → Rule} (a : P.check G t L) (b : tested P t G F) :
    mass P t F = (fun _ => P.sweep t d L 0) ∧
    total (mass P t F) (Icc 0 (2*π)) < total (P.sweep t d L) (Icc 0 (2*π)) := by
  obtain ⟨e,h⟩ := P.measurement hg ht d a
  constructor
  · funext v
    rw [profile P t b,Powers.sweep,entire P d t a,(endpoint P _ _).1]
  · rw [zero P t b,e]
    exact ENNReal.ofReal_pos.mpr h
```
]

两组标定规则用相同的引力常数。实际面积不同的面自然需要不同的半径输入。两种规则的存在分别由 #link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/FlatSweep.lean#L37")[平行面的构造]和#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Meter.lean#L28")[一般曲面的构造]给出。
]

#pagebreak()

// E.25　归一化量的单调性
#sheet(13.4pt,13.6pt,19.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.25　归一化量的单调性
]
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Area.lean#L73")[支撑不等式]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2919")[6 条路径]）的证明先乘一个严格正的因子，再用式（377）。

#excerpt(fs:9.8pt)[
```lean
theorem tangent (hy : 0 ≤ y) (hz : 0 ≤ z) :
    A y-A z ≤ (y-z)*slope z := by
  apply le_of_mul_le_mul_left _ (show 0 < 4*√(F z) from
    mul_pos (by norm_num) (sqrt_pos_of_pos (fpos hz)))
  apply (power hy hz).trans
  rw [slope]
  have e := support hy hz
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Bounds.lean#L45")[两时刻比较]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2927")[10 条路径]）使用相同的正引力常数，前一个时刻为正。

#excerpt(fs:9.8pt)[
```lean
theorem bound :
    (s/t)^P.exponent ≤ P.energy G t/P.energy G s ∧
    P.energy G t/P.energy G s ≤ (s/t)^P.decay := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Bounds.lean#L57")[严格下降]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2939")[6 条路径]）只需比较式的上界、正性和严格正的指数。

#excerpt(fs:9.8pt)[
```lean
theorem decreasing : StrictAntiOn (P.energy G) (Ioi 0) := by
  intro a ha b hb hab
  have e := P.upper hg ha hab.le
  have v := mul_lt_mul_of_pos_left
    (Real.rpow_lt_rpow (le_of_lt ha) hab P.decay_pos) (P.positive_energy hg hb)
  exact lt_of_mul_lt_mul_right (v.trans_le e) (Real.rpow_pos_of_pos ha _).le
```
]

前两段为节录，最后一段为完整的局部证明。
]

#pagebreak()

// E.26　两个不同的归一化极限
#sheet(13.4pt,13.6pt,19.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.26　两个不同的归一化极限
]
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/FirstPower.lean#L33")[早期极限]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2947")[8 条路径]）从右侧趋近零。先证面积比值的极限，再把变量换为倾斜幅度的平方。

#excerpt(fs:9.6pt)[
```lean
theorem early_limit (G : ℝ) :
    Tendsto (fun t : ℝ => P.energy G t * t^P.decay) (𝓝[>] 0)
      (𝓝 (P.factor G*((4*P.r-P.p)/8))) := by
  apply ((P.near.comp P.small_angle).const_mul (P.factor G)).congr'
  filter_upwards [self_mem_nhdsWithin] with x hx
  dsimp only [Function.comp_def]
  rw [← mul_div_assoc,← P.times G hx,mul_div_cancel_right₀ _ (P.tilt_pos hx).ne']
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/LastPower.lean#L56")[晚期极限]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2957")[7 条路径]）沿全部充分大的固有时成立，并非只沿某一列采样点。

#excerpt(fs:9.6pt)[
```lean
theorem late_limit (G : ℝ) :
    Tendsto (fun t : ℝ => P.energy G t * t^P.finalExponent) atTop
      (𝓝 ((√2)^3/G * (-P.q) * P.r)) := by
  rw [← P.coefficient]
  apply ((P.far.comp P.aspect_limit).const_mul (P.factor G)).congr'
  filter_upwards [eventually_gt_atTop (0:ℝ)] with t ht
  have h := P.aspect_pos ht
  obtain ⟨hy,hf⟩ := P.law_factor ht
  dsimp only [Function.comp_def]
  rw [hy,← mul_div_assoc,← P.formula _ ht,hf,← mul_assoc,
    mul_div_cancel_right₀ _ (mul_pos (sqrt_pos_of_pos h) h).ne']
```
]

`factor` 包括引力标定常数。两个极限的非零性只在正引力常数下使用。
]

#pagebreak()

// E.27　相同数据对每个估计器的影响
#sheet(13.4pt,13.6pt,19.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.27　相同数据对每个估计器的影响
]
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Indistinguishable.lean#L55")[全时刻反例]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2966")[10 条路径]）中的 `data` 把单位切片的方向尺度和全时刻的三个函数合在一起。

#excerpt(fs:10pt)[
```lean
def data (u : Sector) : Observations :=
  ((powers u).sizes 1, volume (powers u), expansion (powers u), signal p q 0 u)

theorem coincide (h : p ≠ q) (u v : Sector) : data p q u = data p q v := by
  have a (P : Powers) : volume P = fun t : Time => (t:ℝ) := by
    funext t
    exact P.volume t.property
  have b (P : Powers) : expansion P = fun (t : Time) R => R/(t:ℝ)/3 := by
    funext t R
    exact (P.ordinary _).1
  rw [data,data,Powers.unit,Powers.unit,a,a,b,b,blind p q h u v]
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Indistinguishable.lean#L44")[倍数障碍]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2978")[7 条路径]）允许任意实值函数，包括不连续的估计器。

#excerpt(fs:10pt)[
```lean
theorem no_factor (h : p ≠ q) {G M : ℝ} (hg : 0 < G) (hm : 0 < M)
    (f : Observations → ℝ) :
    ∃ u : Sector, (powers u).energy G 1 > M * f (data p q u) ∨
      f (data p q u) > M * (powers u).energy G 1 := by
  obtain ⟨u,he⟩ := unbounded hg (M^2)
  by_contra! hv
  have hi := (hv ref).1
  have lo := (hv u).2
  rw [coincide p q h ref u] at hi
  linarith only [he,hi,mul_le_mul_of_nonneg_left lo hm.le]
```
]

独立传送各向长度会破坏这里的相等。
]

#pagebreak()

// E.28　全部设置共用的误差记录
#sheet(13.4pt,13.6pt,19.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.28　全部设置共用的误差记录
]
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Uniform.lean#L50")[一致误差界]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2987")[5 条路径]）的陈述保留任意非负设置，允许任意大的探测长度。

#excerpt(fs:10pt)[
```lean
theorem uniform {l x i : ℝ} (hl : 0 ≤ l) (hx : 0 ≤ x) (hi : 0 < i) :
    let d := baseTerm l x + response l x * (powers u).det
    0 ≤ i/(1+d) - (baseline i l x).1 ∧
    (i/(1+d) - (baseline i l x).1) * (u:ℝ)^2 ≤ 8*i/3 := by
```
]

这里的 `fits` 同时检验两个增益，参照来自同一次较早实验。

#excerpt(fs:10pt)[
```lean
def fits (ε : ℝ) (u : Sector) : Prop :=
  ∀ t : Time, ∀ l ≥ 0, ∀ R ≥ 0,
    let a := signal p q l u t R
    let b := baseline (saved p q s) l (R/(t:ℝ))
    |a.1-b.1| < ε ∧ |a.2-b.2| < ε
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Precision.lean#L54")[不可区分性]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2994")[8 条路径]）的结论包含一个对任意估计值都成立的析取。

#excerpt(fs:10pt)[
```lean
theorem indistinguishable {ε G M : ℝ} (he : 0 < ε) (hg : 0 < G) (hm : 0 < M) :
    ∃ u v : Sector, fits p q s ε u ∧ fits p q s ε v ∧
      M^2*(powers v).energy G 1 < (powers u).energy G 1 ∧
      ∀ a : ℝ, (powers u).energy G 1 > M*a ∨ a > M*(powers v).energy G 1 := by
```
]

记录可取为一个极限输出。反例中的两个真实参数都严格在开扇区内部。
]

#pagebreak()

// E.29　从控制坐标到估计器
#sheet(13.4pt,13.6pt,19.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.29　从控制坐标到估计器
]
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Modulus.lean#L79")[两个坐标的界]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3004")[6 条路径]）先处理平方，再利用坐标的非负性。下面给出定理陈述。

#excerpt(fs:9.4pt)[
```lean
theorem controls :
    |X P-X Q| ≤ 2 * √|D P-D Q| ∧ |Z P-Z Q| ≤ √|D P-D Q| := by
```
]

选择器仅访问一个读数。给定容差时，取任一相容参数。

#excerpt(fs:9.4pt)[
```lean
def chooseAt (ε G z : ℝ) : ℝ :=
  open Classical in
  if e : ∃ v, |sample p q v-z| ≤ ε then (powers e.choose).energy G 1 else 0

def estimate (ε G : ℝ) (Y : Readings) := chooseAt p q ε G (Y ⟨1,by norm_num⟩ 1 1).1
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/WorstCase.lean#L37")[绝对误差上界]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3012")[9 条路径]）使用真实参数证明相容集非空。选择器本身没有真实参数的输入。

#excerpt(fs:9.4pt)[
```lean
theorem upper {G ε : ℝ} (hg : 0 < G) (u : Sector) (Y : Readings)
    (ok : consistent p q ε u Y) :
    |(powers u).energy G 1-estimate p q ε G Y| ≤ 2*common G*√(5*ε/saved p q s) := by
  let z := (Y ⟨1,by norm_num⟩ 1 1).1
  have hu : |sample p q u-z| ≤ ε := (ok ⟨1,by norm_num⟩ 1 one_pos.le 1 one_pos.le).1
  have ex : ∃ v, |sample p q v-z| ≤ ε := ⟨u,hu⟩
  change |(powers u).energy G 1-chooseAt p q ε G z| ≤ _
  rw [chooseAt,dif_pos ex]
  exact diameter p q s h hg u _ z hu ex.choose_spec
```
]

#strong[有噪声时的实现。] `midpoint_guarantee` 证明第 E.17 节的中点选择器也满足式（395）。`bisection` 证明有理区间对应的实数界。程序启动时使用开区间判据，拒绝只与端点接触的输入。后续的开方、幂和积分采用数值近似，式（395）未包含数值实现误差。
]

#pagebreak()

// E.30　从一份记录到任意估计器的下界
#sheet(13.4pt,13.6pt,19.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.30　从一份记录到任意估计器的下界
]
`consistent` 检验所有时刻、全部非负设置和两个增益。误差上限可以取到。

#excerpt(fs:9.6pt)[
```lean
def consistent (ε : ℝ) (u : Sector) (Y : Readings) : Prop :=
  ∀ t : Time, ∀ l ≥ 0, ∀ R ≥ 0,
    let a := signal p q l u t R
    let b := Y t l R
    |a.1-b.1| ≤ ε ∧ |a.2-b.2| ≤ ε
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/WorstCase.lean#L47")[最坏情形下界]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3023")[7 条路径]）中，估计器 `a` 直接接收整条记录。把同一记录送入两次即可导出矛盾。

#excerpt(fs:9.6pt)[
```lean
theorem unavoidable {G ε : ℝ} (hg : 0 < G) (he : 0 < ε)
    (small : 4*ε ≤ 3*saved p q s) (a : Readings → ℝ) :
    ∃ u Y, consistent p q ε u Y ∧
      floorFactor G / 4 * √(ε/(3*saved p q s)) < |(powers u).energy G 1-a Y| := by
  obtain ⟨u,v,hu,hv,gap⟩ := separation p q s h he hg small
  let Y : Readings := fun t l R => baseline (saved p q s) l (R/(t:ℝ))
  have swap (z : Sector) (e : fits p q s ε z) : consistent p q ε z Y := by
    intro t l hl R hr
    exact ⟨(e t l hl R hr).1.le,(e t l hl R hr).2.le⟩
  by_contra! bad
  have a₁ := (abs_le.mp (bad u Y (swap u hu))).2
  have a₂ := (abs_le.mp (bad v Y (swap v hv))).1
  linarith only [gap,a₁,a₂]
```
]

`separation` 已经给出严格相隔的总量。最后一步只使用同一实数不可能同时逼近两个过远的目标。
]

#pagebreak()

// E.31　由切片到扫描总量的总定理
#sheet(13.4pt,13.6pt,19.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.31　由切片到扫描总量的总定理
]
#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Recovery.lean#L48")[标定预报]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L2857")[11 条路径]）证明候选历史的总量等于实测变差。下面列出#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Kasner/Conclusion.lean#L26")[三轴总定理]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3032")[20 条路径]）。概率制备是任意不同的一对，时钟为正。

#excerpt(fs:9.12pt)[
```lean
theorem full (s t : Time) (h : p ≠ q) {l R G : ℝ} (hl : 0 < l) (hr : 0 < R) (hg : 0 < G)
    (u : Sector) :
    let P := powers u
    let i := saved p q s
    let a := (signal p q l u t R).1
    (∀ z : Time, P.ric z = 0 ∧ (∀ μ ν : Measure Sector,
      μ.map (ruler z) = ν.map (ruler z) → μ = ν) ∧
      ∀ K c, Axes.S (apparatus.instrument p q z) K c +
        Axes.O (apparatus.instrument p q z) K c = i) ∧
    0 < i ∧ recover t l R i a = some u ∧
    (∀ z : Time, ∀ d L, P.check G z L →
      (predict t l R i a G z).map ENNReal.ofReal =
        some (total (P.sweep z d L) (Icc 0 (2*π)))) ∧
    StrictAntiOn (P.energy G) (Ioi 0) ∧
    Tendsto (fun z : ℝ => P.energy G z * z^P.decay) (𝓝[>] 0)
      (𝓝 (P.factor G*((4*P.r-P.p)/8))) ∧
    Tendsto (fun z : ℝ => P.energy G z * z^P.finalExponent) atTop
      (𝓝 ((√2)^3/G * (-P.q) * P.r)) :=
  ⟨fun z => ⟨(powers u).vacuum z.property,(transfer p q s z h).1,
    (transfer p q s z h).2.2.2⟩,(transfer p q s s h).2.1,
    exact_reading p q s t h hl hr u,
    fun z d _ test => calibrated_forecast p q s t h hl hr u hg z.property d test,
    (powers u).decreasing hg,(powers u).early_limit G,(powers u).late_limit G⟩
```
]

这里的真空方程是标架分量方程。覆盖与局部曲率另由第 E.22 节核验。

#strong[接收端的独立复验。] 构建库后，在 `verification` 目录运行下方命令。#link("https://github.com/beiyu252/papers/blob/c58b3fad9e7a9bb27244a8212c080a55f4c04610/symmetry-order/verification/READOUT.txt")[补充记录]给出 20 项库外 Lean 证明的公理检查和 10 项程序测试。它们在附录 C 的统计之外。测试包含霍普夫静态算例和第 265 页全部九个数。

```sh
python check_readout.py --lean
```
]

#pagebreak()

// 附录 F　非线性称序测量与引力总量
#sheet(14pt,14pt,19pt)[
#metadata("intrinsic") <intrinsic>
= 附录 F　非线性称序测量与引力总量
== F.1　同一空间能有几个总量？
附录 E 中，两族曲面各扫过同一真空环面恰好一次。它们的质量总变差之比却没有上界。问题出在每次取样都改变了受测曲面。下面固定要在每个空间点测量的对象，再让扫描者选择路径。我们还要检验所得总量能否符合已知的引力质量标准。

#strong[结论。] 在指定切片上可以消除扫描依赖。即使限定到正的局部标定，符合各向同性标准的仪器也有多种。在闭合圆球宇宙中，任何非负可加总量都无法同时符合所有小球和半球的球对称质量。我们将求出最佳近似的精确误差。

#strong[两条独立的检验。] 先问能否仅凭一次切片的观测辨认不同历史态。再问同一台标定仪给不同几何赋多少能量。这两个问题在接收端相遇。

#numberedeq("401")[$ i = S_r + O_r > 0 \, #h(2em) d_t = i / S_t - 1 . $]

若称序和随时间改变，式（401）就会把参照漂移算进几何信号。若几何固定而能量标定每天改动，即使称序和不变也无法保证读数恒定。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Complete.lean#L53")[总定理]分别列出这两段推理的条件。这里的静态始终指同一批空间标记在所有方向上保持长度。

#strong[阅读路线。] 想复查历史可辨识性，可先读 F.5--17。体积扫描和能量标定见 F.18--27，方向尺度关系见 F.28--38，算符仪器见 F.39--52。F.53--79 通过恒星和闭合宇宙比较多种标定。F.80--93 给出有物质、含引力的推导和一个精确解。F.94--95 总结可证伪条件。F.96 起逐项列出 Lean 证明入口。

#strong[两球补测。] 在 F.87 的真空外部同时测两个球面，可以独立检验旧参照。横坐标取半径的六次方，纵坐标取横坐标除以对称收益。直线斜率的倒数给出当下称序和，截距与斜率之比正比于质量平方。

#link("https://github.com/beiyu252/papers/blob/7bf1b9c0110cd7db63874beb9c35cfc4a0834020/symmetry-order/verification/TWO-SPHERE.md")[推导与误差界] · #link("https://github.com/beiyu252/papers/blob/7bf1b9c0110cd7db63874beb9c35cfc4a0834020/symmetry-order/verification/two-sphere.html")[离线交互图] · #link("https://github.com/beiyu252/papers/blob/7bf1b9c0110cd7db63874beb9c35cfc4a0834020/symmetry-order/verification/two_sphere.py")[接收程序] · #link("https://github.com/beiyu252/papers/blob/7bf1b9c0110cd7db63874beb9c35cfc4a0834020/symmetry-order/verification/TwoSphere.lean")[Lean 证明] · #link("https://github.com/beiyu252/papers/blob/7bf1b9c0110cd7db63874beb9c35cfc4a0834020/symmetry-order/verification/TWO-SPHERE.txt")[运行记录]
]

#pagebreak()

// F.2　从方向长度到平面曲率
#sheet(12.7pt,10.3pt,14.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.2　从方向长度到平面曲率
]
取光速为一，以同一固定长度为单位。各读数先化为该单位下的数值。速率、曲率和能量密度分别以长度的负一次方、负二次方和 $1 \/ \( G L_0^2 \)$ 为单位，其中 $L_0$ 是该长度。用法向携带的空间标记消除坐标漂移。给定正的钟速 $N$，在测量时刻以空间度规 $h$ 选定式（242）的六条单位轴。对标记向量求导时固定它在该时刻的值。

#numberedeq("402")[$ H = frac(1, 2 N) partial_t h \, #h(2em) d_j^top H d_j = 1 / N partial_t log ell_(d_j) \, quad ell_d^2 = h \( d \, d \) . $]

令 $C$ 表示三维内禀曲率算子，利用空间对偶以平面法向为指标。单位法向 $n$ 所对平面的截面曲率为 $n^top C n$。因而需要空间邻域内的长度资料。单点六根标尺给出 #link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Rulers.lean#L52")[整个速率张量]，不能单独给出 $C$。

#numberedeq("403")[$ B & = C + "cof" H \, #h(2em) n = x times y \,\ n^top B n & = n^top C n + H \( x \, x \) H \( y \, y \) - H \( x \, y \)^2 . $]

展开右边的行列式即得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Sectional.lean#L22")[第二式]。对正交单位向量 $x \, y$，高斯方程把它识别为时空中的空间截面曲率，约定圆球为正。换架时两项#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Sectional.lean#L82")[一同共轭]。这一步保留了剪切与空间曲率之间的相对方向。

== F.3　把非线性送入两项独立实验
对一对等先验制备 $p \, q$，用自伴预测量 $A$ 区分标签。以 $L \( A \) = \( p \( A \) - q \( A \) \) \/ 2$ 和 $Q \( A \) = \( p \( A^2 \) + q \( A^2 \) \) \/ 2$ 记信号和代价。全信息基准是 $I = 1 / 2 sup_A \( 2 L \( A \) - Q \( A \) \)$。它量化这对制备的可区分度，以无预测的平方损失为单位。

#numberedeq("404")[$ x_j = 3 d_j^top \( "cof" H \) d_j \, #h(2em) D_c = 1 / 6 sum_j \( x_j - c_j \)^2 . $]

沿用（55）的共同模板和残差实验，选择预测量后再均匀抽取方向。控制臂乘以 $x_j - c_j$。定义对称结构信息 $S$ 为相同模板的最优收益，有序结构信息 $O$ 为模板拟合后最小的剩余最优收益。二者共用同一损失单位。

#statement[#strong[定理 107（非线性称序分解）。] 任意实对称 $H$ 和六路偏置 $c$ 均给出下式，允许零代价。]

#numberedeq("405")[$ S = frac(I, 1 + D_c) \, #h(2em) O = frac(D_c I, 1 + D_c) \, #h(2em) S + O = I . $]

#strong[证明。] 平均控制代价为 $D_c Q \( A \)$。在（248）中代入 $3 "cof" H$ 即得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Nonlinear.lean#L32")[结论]。交换信号与缩放后的控制定义实验的对称性。这里的有序度依赖对照设置。单次分解没有比较两个时刻的 $I$。
]

#pagebreak()

// F.4　两次预偏置消除符号和秩的简并
#sheet(12.7pt,10.3pt,14.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.4　两次预偏置消除符号和秩的简并
]
#statement[#strong[定理 108（方向速率的恢复）。] 将 $H$ 换成 $H + a I_3$ 后再取余子式。固定任一 $a$，即使读完所有后置偏置，仍有不同张量给出完全相同的两项信息。取 $a = 0 \, 1$，已知正参照时，每组七个对称读数就足以恢复全部带标记分量。]

#numberedeq("406")[$ "cof" \( H + a I_3 \) = "cof" H + a #scale(x: 120%, y: 120%)[\(] \( "tr" H \) I_3 - H #scale(x: 120%, y: 120%)[\)] + a^2 I_3 . $]

#strong[证明。] 对各二阶子式#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Shift.lean#L22")[展开]。单组测量对 $H mapsto - H - 2 a I_3$ 不敏感。取非零非对角元即得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Shift.lean#L48")[不同输入]。此外，未加偏置时任意秩一速率的余子式全部为零。

对每组，令 $c$ 依次为零和六个单位坐标向量。按（401）读出平方距离，用 $6 \( D_0 - D_(e_j) \) = 2 x_j - 1$ 恢复六路响应。用（244）反演并除以三，得到相应的#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Shift.lean#L66")[余子式矩阵]。作差后得到

#numberedeq("407")[$ D & = "cof" \( H + I_3 \) - "cof" H - I_3 \,\ H & = 1 / 2 \( "tr" D \) I_3 - D . $]

该#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Shift.lean#L73")[恢复过程]不需要能量标准，也不需要速率可逆。预偏置由仪器对原始数据执行。

== F.5　隔离与一时刻的扰动实验
空间无边界能排除经边界注入的信号，却没有规定内部相邻状态怎样分离。先把两个问题拆开。对已列全的相变量 $x$，以实赋范空间表示，选择物理上固定的归一化。允许约束集 $D_t$ 和运动律都显含时间。

#numberedeq("408")[$ dot(x) & = F \( t \, x \) + p \( t \) \, quad x \( t \) in D_t \, #h(2em) ell_n = 2^(- n) \,\ norm(a - b) & < ell_n med arrow.r.double med norm(F \( t \, a \) - F \( t \, b \)) lt.eq w_n ell_n \, quad a \, b in D_t . $]

隔离条件为 $p = 0$。另提出可以独立检验的响应条件。在每个紧时间段，取共同的正且非递减的 $w_n$，满足（408）及下式。这里 $n$ 表示同一相变量的分辨率。越细的实验允许越大的斜率。条件只比较同一时刻的输入和输出。

#numberedeq("409")[$ Delta_n = frac(1, 4 w_n) \, #h(2em) sum_(n gt.eq 0) Delta_n = oo . $]

#statement[#strong[定理 109（双向辨识）。] 在这些条件下，隔离系统的两条解只要在一个时刻相同，在共同区间上就相同。两解受相同外加项时也成立。只需在允许的相点上#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Tubular.lean#L28")[检验响应]。]

常数 $w_n$ 包括一致利普希茨情形。取 $w_n = n + 1$ 也可。这是奥斯古德唯一性思想 \[47\] 的离散形式。每个有限分辨率的检验都可能失败，有限次通过无法确证整个无穷条件。
]

#pagebreak()

// F.6　从误差带到整条历史
#sheet(12.7pt,10.3pt,14.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.6　从误差带到整条历史
]
#strong[证明定理 109。] 对两条解之差 $z$，外加项抵消。在 $s$ 时误差至多 $ell_(n + 2)$。若它第一次达到 $ell_(n + 1)$，之前一直可以使用第 $n$ 级导数界。由向量值中值不等式

#numberedeq("410")[$ ell_(n + 1) - ell_(n + 2) lt.eq \| t - s \| thin w_n ell_n quad arrow.r.double quad \| t - s \| gt.eq Delta_n . $]

对等号端点也可用首次接触论证。由细到粗逐级应用，任意 $m gt.eq 0$ 有#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Transit.lean#L80")[有限精度结论]

#numberedeq("411")[$ norm(z \( s \)) lt.eq ell_(n + m + 1) \, quad \| t - s \| lt.eq sum_(k = n)^(n + m - 1) Delta_k quad arrow.r.double quad norm(z \( t \)) lt.eq ell_(n + 1) . $]

若初值误差为零，对每个 $n$ 先取足够大的 $m$，再令 $n$ 趋于无穷，故#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Transit.lean#L93")[任何有限时刻都不会分离]。全程只用时间差的绝对值。

#strong[从轨迹到制备。] 以全时段场值相等作为同一物理历史的判据，先商去纯规范标记。于是切片映射为单射。在标准博雷尔历史空间中，若切片映射可测，值域有可数可测分离族，则可测单射在像上有可测逆。故相同的切片分布给出#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Instant.lean#L70")[相同的历史分布]。仅比较一条曲线的两个时刻无法得到这一统计结论。

== F.7　判据能否再放宽？
#statement[#strong[定理 110（连续标量律的精确界线）。] 再设 $w_n ell_n$ 非递增。满足（408）的所有连续实标量律，在零外加项下一点定整条解，当且仅当（409）成立。这里在整个实轴测试所有实输入，允许显含时间。]

#strong[证明。] 充分性已证。若级数收敛，用互不重叠的脉冲构造一条离开零的解。取

#numberedeq("412")[$ v_n = min { w_n \/ 2 \, \( 3 \/ 2 \)^n } \, #h(2em) T_n = 2 sum_(j gt.eq n) 1 \/ v_j . $]

在 $\[ T_(n + 1) \, T_n \]$ 上用归一化时间 $u$ 定义 $P_n = 3 u^2 - 2 u^3$，在两侧延拓为零和一。令 $\[ z \]_0^1$ 表示截到单位区间。

#numberedeq("413")[$ x \( t \) = sum_n ell_n P_n \( t \) \, #h(2em) F \( t \, y \) = sum_n ell_n P'_n \( t \) \[ y \/ ell_(n + 1) \]_0^1 . $]

导数项由 $\( 3 \/ 4 \)^n$ 控制，故可逐项求导。第 $j$ 个脉冲活动时，较细脉冲已使 $x gt.eq ell_(j + 1)$，所以 $x$ 与零都解方程。检验分辨率 $n$ 时，若 $j gt.eq n$ 用振幅界 $w_j ell_j \/ 2$，否则用斜率界 $w_j$。两者都给出（408）。两条解在过去一致，在 $T_0$ 已相差至少一，#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Sharp.lean#L76")[必要性得证]。
]

#pagebreak()

// F.8　非对易场如何从一次切片生成
#sheet(11.86pt,8.81pt,12.42pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.8　非对易场如何从一次切片生成
]
设历史可观测量构成含幺 $C^(*)$ 代数 $cal(A)$。允许观测的切片代数经保幺星同态 $j_s$ 进入其中。设一组有界实线性读出 $u_i$ 把相空间场送到历史代数。切片能逼近当时每个场值，全部时刻的场值共同生成历史代数。即

#numberedeq("414")[$ u_i \( x_s \) in U_s = overline("ran" j_s) \, #h(2em) overline("alg"_(bb(R))^(*)) { u_i \( x_t \) : i \, t } = cal(A) . $]

要求对任意闭的含幺实星子代数 $U$ 和任意替代输入 $y$，输入场都在 $U$ 时，相应内力的场也在其中。实系数的和、乘积、取伴随及其范数极限满足这个检验。还要求（408）对全部替代输入成立。

#statement[#strong[定理 111（量子历史的可辨识性）。] 加入（409）及零外加项，便有 $U_s = cal(A)$。每个切片都辨识所有历史态，保持每对制备的称序和。]

#strong[证明。] 令 $W = limits(∩)_i u_i^(- 1) \( U_s \)$，这是闭实子空间。若 $x$ 到它的距离小于 $ell_n$，取其中一点满足同一严格界。内力检验与（408）给出

#numberedeq("415")[$ lr(norm(frac(d, d t) \( x_t + W \))) lt.eq w_n ell_n . $]

由（411）商轨迹始终为零。故所有时刻的场均在 $U_s$，由（414）得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Instant.lean#L119")[稠密性]。接用连续性和定理 35，得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Instant.lean#L138")[称序守恒]。

== F.9　无边界时空中的同一个物质理论
定理 110 没有使用引力。现在直接在平直空间截面的三环面上检验爱因斯坦方程。取 $8 pi G = 1$，固有时 $t$，度规 $- d t^2 + a \( t \)^2 sum_i d x_i^2$，三个空间坐标均为周期坐标。以均匀正则标量为唯一物质。用以下辅助函数定义一个固定的势 \[30\]，取对数的自变量已无量纲化。

#numberedeq("416")[$ L_n \( x \) & = x \( - log \| x \| \)^n quad \( x eq.not 0 \) \, #h(2em) L_n \( 0 \) = 0 \,\ f \( x \) & = - 6 - 1 / 8 x \( 2 L_2 \( x \) + 2 L_1 \( x \) + x \) \,\ V \( x \) & = 3 f \( x \)^2 - 1 / 2 L_2 \( x \)^2 . $]

#statement[#strong[定理 112（势的正则性与主能量条件）。] 在整条实轴上 $V$ 连续可微，且 $V gt.eq f^2$。对任意场值和速度都有]

#numberedeq("417")[$ \| P \| = lr(|y^2 \/ 2 - V \( x \)|) lt.eq y^2 \/ 2 + V \( x \) = rho . $]

#strong[证明。] $L_n$ 在零点连续，且 $\( x L_n \)' = 2 L_n - n L_(n - 1)$ 对正整数成立，包括零点。故 $f' = - L_2 \/ 2$，而 $V' = - 3 f L_2 - L_4 + 2 L_3$ 连续。对 $r = \| x \| lt.eq 1$ 有 $r log^2 r lt.eq 2$（取连续延拓）。对 $r gt.eq 1$ 用 $log r lt.eq r - 1$ 和 $2 log^2 r - 2 log r + 1 gt.eq log^2 r$，在四处分段即得 $\| L_2 \| lt.eq - 2 f$。代入得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Potential.lean#L84")[势的下界]和（417）。
]

#pagebreak()

// F.10　具有相同过去的光滑解
#sheet(12.7pt,10.3pt,14.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.10　具有相同过去的光滑解
]
#statement[#strong[定理 113（闭合爱因斯坦标量系统中的非唯一延拓）。] 对任意 $b gt.eq 0$，下式给出同一组场方程在所有有限固有时的光滑解。不同的 $b$ 可以对应完全相同的过去。参数只标记解，运动方程不读取它。]

#numberedeq("418")[$ phi.alt_b \( t \) & = cases(delim: "{", 0 & t lt.eq b \,, exp \[ - 1 \/ \( t - b \) \] & t > b \,)\ h_b & = f \( phi.alt_b \) \, #h(2em) a_b \( t \) = exp #h(-1em) (integral_0^t h_b \( s \) thin d s) . $]

#strong[证明。] 在启动后 $L_n \( phi.alt_b \) = phi.alt_b \/ \( t - b \)^n$，所有这些函数在启动点均可#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/FlatGate.lean#L24")[光滑延拓为零]。于是速率和尺度也光滑。略去下标，直接求导得 $y = dot(phi.alt) = L_2 \( phi.alt \)$，$dot(y) = L_4 \( phi.alt \) - 2 L_3 \( phi.alt \)$，从而

#numberedeq("419")[$ 3 h^2 & = y^2 \/ 2 + V \( phi.alt \) \, quad dot(h) = - y^2 \/ 2 \,\ dot(a) & = h a \, #h(2em) dot(y) = - 3 h y - V' \( phi.alt \) . $]

这正是#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Release.lean#L79")[平直均匀约化方程]，动量约束由均匀性满足。$V'$ 在原点附近不具利普希茨性，因为 $V' \( x \) \/ x$ 的主项为 $- log^4 \| x \|$。解的光滑性没有消除力的这一性质。这里没有主张测地完备性，也没有违反正则物质的柯西唯一性结果 \[27\]。

== F.11　加入历次记录和任意阶导数仍不够
令 $cal(R)_b \( s \)$ 收录截至 $s$ 的所有时刻、所有非负阶数下 $a_b \, h_b \, phi.alt_b \, dot(phi.alt)_b$ 的导数，包括原值。比较 $0 lt.eq b < c$。在 $t lt.eq b$，两条解都有 $a = e^(- 6 t)$，场与速度为零。开区间内导数都相同，由连续性延至端点。

#numberedeq("420")[$ cal(R)_b \( b \) = cal(R)_c \( b \) \, quad h_b \( c \) < h_c \( c \) = - 6 \, quad 3 h_b \( c \)^2 > 108 . $]

#statement[#strong[定理 114（忠实辨识与普遍守恒的冲突）。] 对任意两项只用这类记录的信息，若和在相同记录上为零、不同记录上严格为正，就不能对上面这对隔离历史保持恒定。对（405）的点制备，任何非线性设置都给出]

#numberedeq("421")[$ \( S + O \)_b = 0 \, #h(2em) \( S + O \)_c = 1 / 2 . $]

#strong[证明。] 较早的解在 $c$ 时场值为正，由（416）即得（420）。所以#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/BlindPast.lean#L46")[忠实的和必变]。两个不同点可用正负一完美区分，得（421）。两解都满足（417）及约束，故由定理 109 的逆否命题，即使仅在物理允许的相点上测试，（408）也#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Phase.lean#L39")[不能与（409）同时成立]。

这排除了仅用可得记录的普遍推导。把未来分支标签写进当下状态会改变物理输入。
]

#pagebreak()

// F.12　从出射端检验量子隔离
#sheet(12.7pt,10.3pt,14.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.12　从出射端检验量子隔离
]
对任意一般的量子通道，辨识概率分布和保持最优收益是不同要求。现在给出另一条不使用微分方程的充分必要判据。它只在出射端做强度与相干测量。其物理前提是有一份完整的联合输出模型 \[9,45,46,48\]。

设 $E \, Z$ 为复希尔伯特空间，等距线性映射 $V : E arrow.r Z$ 给出联合演化，$sigma$ 将系统有界算子作为保幺星表示作用在 $Z$ 上。取一族收缩映射 $pi_j : Z arrow.r E$，能共同分离向量，并满足

#numberedeq("422")[$ pi_j sigma \( Y \) = Y pi_j \, quad K_j = pi_j V \, #h(2em) Phi \( Y \) = V^(*) sigma \( Y \) V . $]

典型情形是系统与环境的张量积，取环境正交基的各个分量映射。指标集可以不可数。对每个单位输入 $u$，检验所有以下数值是否与输入无关，其中双路读数只用不同的端口。

#numberedeq("423")[$ norm(K_i u)^2 \, #h(2em) 1 / 2 norm(K_i u + xi K_j u)^2 \, quad xi in { 1 \, upright(i) } . $]

这里要求出射端没有携带输入的记录。它比没有平均物质流过边界强。输入是完整历史制备时，这个测试才涉及历史态。只对某个子系统实施它，结论也只涉及那个子系统。

== F.13　出射端判据的充分必要性
#statement[#strong[定理 115（无输入记录与称序守恒）。] 在（422）的模型下，（423）与以下条件等价。任取输入制备对及方向设置，输出制备 $p compose Phi \, q compose Phi$ 的称序和等于输入全信息基准。只检验正交纯态对就足够。通过测试时，输出的全部期望还确定输入的全部自伴期望。]

#strong[证明的第一步。] 取内积的第二个变量线性。扣除两条单路强度的半和后，两个干涉量分别给出交叉内积的实部和虚部的负值。故（423）等价于左式，复极化给出右式。

#numberedeq("424")[$ chevron.l K_i u \, K_j u chevron.r = c_(i j) quad \( norm(u) = 1 \) quad arrow.l.r.double quad K_i^(*) K_j = c_(i j) 1 . $]

这与以全空间为码空间的纠错条件 \[45\] 一致。下面针对实际的平方损失给出两个方向的证明。先对任意指标集证明#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/CompleteSpan.lean#L32")[存在共同预测量]。对于有限路，还能直接在抽象代数内构造。

令 $w = \( w_i \)$ 只有有限个非零分量，定义 $M_X w = sum_i K_i X w_i$。由（424）逐项移过算子，得到

#numberedeq("425")[$ chevron.l M_X w \, M_Y v chevron.r = chevron.l M_1 w \, M_(X^(*) Y) v chevron.r . $]
]

#pagebreak()

// F.14　一个输出预测量恢复两个矩
#sheet(12.7pt,10.3pt,14.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.14　一个输出预测量恢复两个矩
]
取 $D^(*) D = norm(X)^2 1 - X^(*) X$。将（425）用于两项，得到与表示方式无关的#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/SpanBound.lean#L83")[范数界]

#numberedeq("426")[$ norm(M_X w)^2 + norm(M_D w)^2 = norm(X)^2 norm(M_1 w)^2 . $]

对自伴 $X$，映射 $M_1 w mapsto M_X w$ 良定义、有界且由（425）对称。它的值仍在原线性张成空间。连续延拓到闭包，在正交补上取零，得到自伴 $Y$。对单项和取值并用所有分量共同分离向量，有

#numberedeq("427")[$ Y K_i = K_i X \, quad sigma \( Y \) V = V X \, quad Phi \( Y \) = X \, quad Phi \( Y^2 \) = X^2 . $]

故输出端能实现输入的每个平方风险，且#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Resolved.lean#L37")[历史态可辨识]。反向比较任一输出量 $T$ 与输入量 $Phi \( T \)$，信号相同，代价差非负。因为令 $R = sigma \( T \) V - V Phi \( T \)$ 就有

#numberedeq("428")[$ Phi \( T^(*) T \) - Phi \( T \)^(*) Phi \( T \) = R^(*) R . $]

两边取上确界即得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Resolved.lean#L44")[完全保真]，无需假定最优预测量存在，也无需用密度矩阵表示所有态。

== F.15　泄漏怎样降低最优收益
#strong[逆向证明（定理 115）。] 正交单位向量 $u \, v$ 可由反射 $2 u u^(*) - 1$ 完美区分，故输入 $I = 1 \/ 2$。对任意自伴输出量 $T$，令 $x = K_i u$、$y = K_j v$。利用自伴性，两项相加给出

#numberedeq("429")[$ 2 chevron.l x \, y chevron.r = chevron.l \( 1 - T \) x \, y chevron.r + chevron.l x \, \( 1 + T \) y chevron.r . $]

两向量的范数至多为一。柯西不等式给出两残差平方和至少为 $2 \| chevron.l x \, y chevron.r \|^2$。每项再由联合输出相应的平方损失控制，因为各分量是收缩。由（405）的归一化，取上确界得到

#numberedeq("430")[$ I_(upright(o u t)) \( u \, v \) lt.eq 1 / 2 (1 - \| chevron.l K_i u \, K_j v chevron.r \|^2) . $]

若所有正交对都保持满分，交叉项必为零。固定单位向量 $u$，对 $w perp u$ 再使用正交对 $u + w \, w - norm(w)^2 u$。展开并消去交叉项，得

#numberedeq("431")[$ chevron.l K_i w \, K_j w chevron.r = norm(w)^2 chevron.l K_i u \, K_j u chevron.r . $]

把任一输入分解到 $u$ 和其正交补就得（424），完成#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Resolved.lean#L79")[等价证明]。例如，观测到交叉重叠模长至少为 $1 \/ 2$，则输出至多为 $3 \/ 8$。
]

#pagebreak()

// F.16　有限环境与抽象算子代数
#sheet(12.7pt,10.3pt,14.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.16　有限环境与抽象算子代数
]
#statement[#strong[定理 116（有限路的代数构造）。] 在任一含幺复 $C^(*)$ 代数中，设有限个 $K_i$ 满足（424）右式及 $sum K_i^(*) K_i = 1$。则 $Phi \( Y \) = sum K_i^(*) Y K_i$ 保持历史态的可辨识性和所有制备对的称序和。这里不需要先找到希尔伯特空间表示。]

#strong[证明。] 略去零项。选一个 $v = K_i$，写 $v^(*) v = c 1$，其中 $c > 0$。设

#numberedeq("432")[$ P = v v^(*) \/ c \, quad Q = 1 - P \, quad \( Q K_j \)^(*) Q K_k = \( c_(j k) - c_(j i) c_(i k) \/ c \) 1 . $]

剩余路数减少。按归纳，存在自伴 $Z$ 对所有余下的 $Q K_j$ 满足交织关系。直接相乘即得

#numberedeq("433")[$ Y = v X v^(*) \/ c + Q Z Q \, #h(2em) Y K_j = K_j X . $]

由归一化得（427）。任意 $T$ 的二阶矩差等于 $sum_j \( T K_j - K_j Phi \( T \) \)^(*) \( T K_j - K_j Phi \( T \) \)$，故同理得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/RecoverCP.lean#L45")[上下两界]。这也说明出现多个输出路并不必然降低可辨识度，关键在于所有交叉项。

对具体算子代数上的有限路，#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Environment.lean#L55")[正交测试]与（423）等价。假如测试失败，存在一对正交输入使（430）给出严格损失。

== F.17　能恢复统计分布，为什么收益仍会下降？
#statement[#strong[定理 117（可逆辨识与损失的分离）。] 令 $X$ 为量子比特的翻转矩阵。以四分之一的概率翻转，其余时候保持不变。已知输出态能唯一恢复输入态，两个基态的称序和却从 $1 \/ 2$ 降至 $1 \/ 8$。]

#numberedeq("434")[$ p' \( Y \) = frac(3 p \( Y \) + p \( X Y X \), 4) \, #h(2em) p \( Y \) = frac(3 p' \( Y \) - p' \( X Y X \), 2) . $]

#strong[证明。] 用 $X^2 = 1$ 验证#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Flip.lean#L33")[逆式]。它含负系数，只在通道的像上需要复原状态。两个基态互换，所以混合后的 $Q$ 保持原值，$L$ 减半。于是

#numberedeq("435")[$ 2 L' \( Y \) - Q' \( Y \) = 1 / 4 #scale(x: 120%, y: 120%)[\(] 2 L \( 2 Y \) - Q \( 2 Y \) #scale(x: 120%, y: 120%)[\)] . $]

缩放预测量是双射，故最优收益变为四分之一。直接看出射端，取 $K_0 = sqrt(3) thin 1 \/ 2$、$K_1 = X \/ 2$。两路概率恒为 $3 \/ 4 \, 1 \/ 4$，而同相干涉给出

#numberedeq("436")[$ 1 / 2 norm(K_0 u + K_1 u)^2 = 1 / 2 + sqrt(3) / 4 chevron.l u \, X u chevron.r . $]

两个翻转本征态有不同干涉强度。此例违反（423）。它说明仅看单路计数会误判隔离，也说明不能把定理 111 的同态假设无条件删去。
]

#pagebreak()

// F.18　固定空间点的引力比较实验
#sheet(12.21pt,9.44pt,13.42pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.18　固定空间点的引力比较实验
]
回到经典几何。选取同一个固定切片及其法向。按（403）在每个空间点使用全部平面信息。用两组有相反偏置的六路仪器，令 $a = plus.minus kappa$，$kappa gt.eq 0$。

#numberedeq("437")[$ c_j \( a \) = - 3 d_j^top C d_j - a \, #h(2em) x_j - c_j \( a \) = 3 d_j^top B d_j + a . $]

#statement[#strong[定理 118（非线性读数的几何含义）。] 记 $m = "tr" B$，$"dev" B = B - m I_3 \/ 3$。在同一正参照可用时，实测的对称增益 $S_a$ 满足]

#numberedeq("438")[$ d_a = i / S_a - 1 = \( m + a \)^2 + v \, #h(2em) v = 6 / 5 norm("dev" B)_F^2 . $]

#strong[证明。] 六路均值为 $m + a$。按（243）计算二阶矩得（438）。两项在正交变换下#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Sectional.lean#L96")[保持不变]。若 $kappa > 0$，作差得 $m = \( d_kappa - d_(- kappa) \) \/ \( 4 kappa \)$，再得 $v$。单个无偏读数一般不能分离二者。

对真实几何，$m$ 是爱因斯坦张量的法向分量。若把宇宙项写在等式左边，就有 $m = 8 pi G rho + Lambda$。无迹项还可响应真空中的潮汐曲率。二者均不涉及远处光线或引力通量，也无需给时空选择一个时间平移群。

== F.19　用已知参考场作局部标定
提出一项可单独否决的标定原则。对六路实输入，直接测量装置响应 $L \( z \)$。台架测试可以输入任意已知数值，无需实际产生对应的时空。要求四项响应关系

#numberedeq("439")[$ L \( x + y \) + L \( x - y \) & = 2 L \( x \) + 2 L \( y \) \,\ L \( x + y \) & = L \( x - y \) quad \( x_j y_j = 0 med forall j \) \,\ L \( u e_i \) & = L \( u e_j \) \, #h(2em) L \( u upright(bold(1)) \) = u^2 . $]

#statement[#strong[定理 119（六路响应的唯一性）。] 通过（439）的装置存在，其响应必为均方。无须添加连续性或完整旋转群的假设。]

#strong[证明。] 前两式推出分离支撑上的可加性。分解成单路，再对等幅输入用后两式得 $6 L \( u e_i \) = u^2$。于是

#numberedeq("440")[$ L \( z \) = sum_j L \( z_j e_j \) = 1 / 6 sum_j z_j^2 . $]

展开即验#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Balance.lean#L30")[该响应确实通过测试]。这样的装置在空间中没有选定的积分曲面。它在每个点比较两个相反偏置的信号，取较大的响应。选择较大值使输入整体反号无关，并保留两种偏置中较强的离零响应。这一选择本身是新增的物理规定。

单位的锚点来自正的各向同性参考源。取 $G > 0$，参考源的密度 $e$ 产生的等幅增量为 $8 pi G e$，对应零宇宙项时的爱因斯坦约束。
]

#pagebreak()

// F.20　从调零条件到能量密度
#sheet(12.7pt,10.3pt,14.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.20　从调零条件到能量密度
]
让参考幅度从 $kappa$ 向上调节，直到与较大响应平衡。增量除以 $8 pi G$ 定义标定密度。方向约定选择非负读数，不能据此推断任意引力系统的物理能量必为正。

#numberedeq("441")[$ L \( \( kappa + 8 pi G e \) upright(bold(1)) \) = max_(a = plus.minus kappa) L \( x - c \( a \) \) \, quad e gt.eq 0 . $]

#statement[#strong[定理 120（标定存在、唯一与零值）。] 给定 $G \, kappa$ 以及上述实验，解唯一。它在且仅在 $B = 0$ 时为零。]

#numberedeq("442")[$ 8 pi G e_kappa \( B \) & = sqrt(\( kappa + \| m \| \)^2 + v) - kappa\  & = sqrt(max { i \/ S_kappa - 1 \, i \/ S_(- kappa) - 1 }) - kappa . $]

#strong[证明。] 由（440）和（438）的均方恒等式，较大的响应等于 $\( kappa + \| m \| \)^2 + v$，至少为 $kappa^2$。向上的平方根唯一，减去起始幅度即得首行。两项同时为零等价于#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/NullTest.lean#L58")[整个截面矩阵为零]。独立地，传递正参照并代入（438）即得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Nonlinear.lean#L64")[第二行]。

第一行不依赖称序守恒。第二行说明守恒怎样使另一时刻存下的参照仍然有效。改变作用量端点项而保持物理场与参考装置不变，两行都不变。

== F.21　各向同性标尺未确定的自由度
令 $R_kappa = 8 pi G e_kappa$。所有偏置在 $v = 0$ 时都返回 $\| m \|$，故任意多次各向同性对照都无法选择偏置。

#statement[#strong[定理 121（偏置的可检验后果）。] 若 $v > 0$，响应严格大于 $\| m \|$，随 $kappa$ 严格下降。给定一个各向异性样品及其读数即可反推偏置。]

#numberedeq("443")[$ \( R_kappa - \| m \| \) \( R_kappa + \| m \| + 2 kappa \) = v . $]

#strong[证明。] 平方（442）得（443）。两个因子都为正。偏置增大时，若响应不减，乘积必严格增大，矛盾。除以第一因子可#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Pedestal.lean#L67")[解出偏置]。

#statement[#strong[定理 122（相似缩放的选择作用）。] 把曲率乘以 $b > 0$，同时改变偏置，得到]

#numberedeq("444")[$ R_(b kappa) \( b m \, b^2 v \) = b R_kappa \( m \, v \) \, #h(2em) E_(kappa \/ L^2) \[ L^3 V \, B \/ L^2 \] = L E_kappa \[ V \, B \] . $]

第二式用于体积 $V$、总量 $E = V e$ 的均匀单元和 $L > 0$。由（442）直接代入。若要求同一固定偏置在一个 $v > 0$ 样品上对某个 $b > 1$ 也满足一次齐性，由定理 121，#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Similarity.lean#L25")[当且仅当偏置为零]。后面将看到零偏置要付出的远场代价。
]

#pagebreak()

// F.22　怎样保证扫描只改变取样方式
#sheet(12.22pt,9.45pt,13.44pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.22　怎样保证扫描只改变取样方式
]
用 $mu$ 表示给定切片 $X$ 的固有体积。扫描参数空间为 $Y$，权重为 $nu$，可测访问映射为 $u : Y arrow.r X$。允许重访并补偿重数，允许忽略零体积集。用任意可测斑块做体积校验。

#numberedeq("445")[$ nu \( u^(- 1) A \) = mu \( A \) quad \( A in cal(B)_X \) . $]

为汇总器 $D$ 规定三个独立测试。常量斑块按体积计数，分离支撑可加，从下逼近时连续。测试信号均非负可测，允许取扩展实数值。

#numberedeq("446")[$ D \( c 1_A \) & = c nu \( A \) \, quad D \( f + g \) = D \( f \) + D \( g \) quad \( f g = 0 \) \,\ D \( sup_n f_n \) & = sup_n D \( f_n \) #h(2em) \( f_n arrow.t \) . $]

#statement[#strong[定理 123（扫描无关性的充要条件）。] 对通过（446）的每个汇总器，以下对全部测试场的等式与（445）等价。]

#numberedeq("447")[$ D \( g compose u \) = integral_X g thin d mu . $]

#strong[证明。] 由指示函数推至非负简单函数，再用递增简单函数取极限。取 $g = 1_A$ 得逆向。故#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Cells.lean#L70")[任意两种合格扫描读数一致]。若不给定物理体积，单说每点经过一次没有规定取样权重。只对一个特殊场积分相等也不足以推出（445）。

== F.23　重算附录 E 的两次扫描
在同一真空三环面上，比较平行访问 $z = v$ 和原来的起伏访问。三个坐标周期为 $2 pi$。将固有体积因子和当地读数都吸收进非负函数 $g$。

#numberedeq("448")[$ z = F_x \( v \) = v + 1 / 2 \( 1 - cos v \) sin x \, #h(2em) J = 1 + 1 / 2 sin v sin x . $]

#statement[#strong[定理 124（起伏访问的逐线校正）。] 两种扫描对任意非负可测信号给出相同总量，允许信号非均匀或总量发散。]

#numberedeq("449")[$ integral_0^(2 pi) g \( x \, y \, F_x \( v \) \) J thin d v = integral_0^(2 pi) g \( x \, y \, z \) thin d z . $]

#strong[证明。] $F_x$ 保持两个端点，且 $J gt.eq 1 \/ 2$，故严格递增并满射。单变量换元给出（449），再对其余坐标积分即可。使用（442）时，图面斜率不再进入被测的平面选择，#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Corrugated.lean#L77")[同一场给出同一读数]。

附录 E 衡量一族曲面质量的总变差，受测曲面随访问而改变。本节测量固定空间内所有点的局部响应。新结果没有推翻定理 100，恰好说明要消除反例需要改变哪一项实验。权重 $J$ 只是坐标修正，不能把原来的曲面总变差变成同一个空间积分。
]

#pagebreak()

// F.24　从物理条件到静态守恒的完整推理
#sheet(12.7pt,10.3pt,14.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.24　从物理条件到静态守恒的完整推理
]
#statement[#strong[定理 125（含曲率的称序读出定理）。] 在定理 111 的条件下，选取自伴量可以区分的历史制备对。标尺满足（402）的正性及可微性，体积、取轴和内禀曲率都由当时整个长度场按固定规则给出。固定 $G > 0 \, kappa gt.eq 0$。对可测的局部读数，任一合格扫描均给出]

#numberedeq("450")[$ E_kappa \( t \) = integral_X e_kappa \( B_t \) thin d mu_t = integral_X frac(sqrt(max_(a = plus.minus kappa) \( i \/ S_(t \, a) - 1 \)) - kappa, 8 pi G) thin d mu_t . $]

在开区间内，若每处所有标记方向的长度都不变，$E_kappa$ 恒定。有限时它给出严格的实数守恒律。

#strong[证明。] 定理 111 与定理 107 给出一个正的、与时刻和设置无关的#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Complete.lean#L39")[参照]。由定理 120 作局部还原，定理 123 给出（450）。对任意区间内的 $s \, t$，固定长度条件进一步给出

#numberedeq("451")[$ H_s = H_t = 0 \, #h(2em) C_s = C_t \, quad mu_s = mu_t . $]

因为局部常数的导数为零。故（450）两端都恒定。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Complete.lean#L53")[完整证明]允许钟速随时空变化。它没有调用时间平移对称性、正则哈密顿量或先在的能量守恒式。

== F.25　称序守恒在证明中究竟做了什么
#strong[可辨识性的角色。] 对保幺星同态观测，由#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Reading.lean#L31")[观测判据]，所有制备对的称序和相对于历史基准守恒，等价于切片可辨识。两份同样不完整的切片也可能彼此相等。相互比较不能替代与完整历史的比较。

#strong[标定的角色。] 若实际的当前参照为 $i_t$，接收者却使用原来的 $i_r$，在 $i_t > 0$ 时由（405）直接算得

#numberedeq("452")[$ 1 + hat(d)_(t \, a) = \( i_r \/ i_t \) \( 1 + d_(t \, a) \) . $]

定理 125 排除了这一误差。若每次都能重测两项的和，可以就地定参照，此时无需跨时刻守恒。若两个制备无法区分，参照为零，单靠（401）无法反演。

#strong[几何的角色。] 假如独立知道所有局部几何量，（451）直接保证（450）首项不变。称序守恒提供的是把有限种信息读数对应到同一物理标准的理由。仅由 $S + O = i$，比值 $O \/ S$ 仍可变化，因而无法单独约束能量。

#strong[范围。] （450）包括物质约束和真空曲率响应。称它为引力标定总量，是为了让实验有一个明确的比较对象。它能否充当全部物理能量，还要与球对称质量、束缚能和无穷远行为分别核对。
]

#pagebreak()

// F.26　参照损失的能量代价
#sheet(12.7pt,10.3pt,14.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.26　参照损失的能量代价
]
固定一个物理样品，用完整制备对得到参照 $i$。只借助受限的输出端取得两个对称增益，以原来的 $i$ 代入（442）第二行，记报告为 $hat(e)$。记输出端实际的称序和为 $j$。压缩不等式（428）保证 $j lt.eq i$。当 $j = 0$ 时没有可读信号，不能把空白报告记为零能量。

#statement[#strong[定理 126（参照损失的最小误差）。] 若 $0 < j < i$，令 $r = sqrt(i \/ j)$，$z = kappa + 8 pi G e_kappa$。对任意几何有]

#numberedeq("453")[$ kappa + 8 pi G hat(e) = sqrt(r^2 \( 1 + z^2 \) - 1) . $]

#numberedeq("454")[$ hat(e) - e_kappa med gt.eq med delta = frac(r - 1 \/ r, 8 pi G) > 0 . $]

#strong[证明。] 正比例因子保持两路的大小次序。由（452）得（453）。将两边移项后平方，差恰为

#numberedeq("455")[$ r^2 \( 1 + z^2 \) - 1 - \( z + r - 1 \/ r \)^2 = \( r^2 - 1 \) \( z - 1 \/ r \)^2 . $]

故恰在 $z = 1 \/ r$ 时#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Distortion.lean#L39")[取等]。零偏置、零无迹项、迹为 $1 \/ r$ 时达到此界。它是跨几何和偏置的统一最优界。若给定较大的偏置，取等点可能不在可行域内。

== F.27　一次几何标定能否检验称序守恒？
在空间中处处用同一对制备和同一通道。若可读且存在严格损失，积分（454）给出

#numberedeq("456")[$ hat(E) gt.eq E_kappa + delta thin mu \( X \) . $]

不必将两个可能无穷的量相减。若体积无限，哪怕样品是真正的平直零场，受损报告也会#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Overread.lean#L42")[发散]。这与几何本身产生的发散可以分别检验。

#statement[#strong[定理 127（一件固定样品的等价检验）。] 固定一件具有正体积、有限物理比较读数的样品。可以是静态平直三环面。在（422）的模型内，下列三项等价。]

#strong[甲。] 出射端通过（423）。#strong[乙。] 对所有制备对，称序和都保持完整输入的值。#strong[丙。] 对所有正交纯态对，输出可读，且仅用这同一件样品、以 $i = 1 \/ 2$ 报告的总量均与独立的比较读数相同。

#strong[证明。] 甲乙由定理 115。乙推出丙用（442）。若丙成立，正交输入给出的 $j$ 至多为 $1 \/ 2$。若有严格损失，由（456）及标定值有限，报告必严格偏高。因此每个正交对都保留满分。用（430）和（431）即得甲。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/OneStandard.lean#L69")[继而可处理其他几何]。

丙只固定样品，仍需完整的输入测试族。推导守恒时可以只用甲。丙在这里提供独立的反向实验。
]

#pagebreak()

// F.28　非静态时三个尺度如何进入总量
#sheet(11.61pt,8.37pt,11.72pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.28　非静态时三个尺度如何进入总量
]
#statement[#strong[定理 128（主方向的有限时刻公式）。] 在均匀单元中取当时的速率主架，设三个正尺度为 $a_1 \, a_2 \, a_3$。若标记方向在该时刻给出这三条主伸缩率，写]

#numberedeq("457")[$ V = V_0 a_1 a_2 a_3 \, quad h_i = frac(dot(a)_i, N a_i) \, quad b_i = C_(i i) + h_j h_k \, quad \( i \, j \, k \) = \( 1 \, 2 \, 3 \) \, dots.h . $]

于是以该主架下的分量计算

#numberedeq("458")[$ m & = b_1 + b_2 + b_3 \,\ v & = 2 / 5 sum_(i < j) \( b_i - b_j \)^2 + 12 / 5 sum_(i < j) C_(i j)^2 \,\ E_kappa & = frac(V_0 a_1 a_2 a_3, 8 pi G) (sqrt(\( kappa + \| m \| \)^2 + v) - kappa) . $]

#strong[证明。] 对角矩阵的余子式为另外两个主速率之积。利用三个数的离均差平方和等于两两差平方和的三分之一，非对角项在弗罗贝尼乌斯范数中出现两次，即得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Principal.lean#L37")[全部系数]。均匀密度的体积积分给末式。

主架在时间上旋转时，不能对随时重选的单位向量直接求导，仍须按（402）操作。一般非均匀空间还需要各点的空间导数来形成 $C$，再作（450）的积分。只知道三条全局尺度曲线不能替代这些场。

== F.29　有限变化与瞬时变化
同一均匀单元在两个时刻具有数据 $\( V \, m \, v \)$ 与 $\( W \, n \, w \)$。写 $R = R_kappa \( m \, v \)$ 和 $R' = R_kappa \( n \, w \)$，撇号在下式中只表示第二时刻。

#statement[#strong[定理 129（总体积与曲率贡献的分解）。] 对任意两个有限端点，有]

#numberedeq("459")[$ 8 pi G Delta E & = \( W - V \) R + W \( R' - R \) \,\ R' - R & = frac(\( \| n \| - \| m \| \) \( 2 kappa + \| m \| + \| n \| \) + w - v, 2 kappa + R' + R) . $]

分母为零时，两响应都为零，取差为零。对测量误差有统一估计

#numberedeq("460")[$ \| R' - R \| lt.eq sqrt(\( \| n \| - \| m \| \)^2 + \( sqrt(w) - sqrt(v) \)^2) . $]

#strong[证明。] 加减 $W R$，再用平方差公式。把根号看作平面向量 $\( kappa + \| m \| \, sqrt(v) \)$ 的长度，即得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Variation.lean#L45")[反三角不等式]。在可微处，若绝对迹可微且根号非零，直接求导给出

#numberedeq("461")[$ 8 pi G dot(E) = dot(V) R + V frac(2 \( kappa + \| m \| \) partial_t \| m \| + dot(v), 2 \( kappa + R \)) . $]

零点或尖点处使用（459）。式（461）含速率的导数，所以两时刻读数和瞬时功率所需的数据量不同。
]

#pagebreak()

// F.30　从空间场方程推出压强功
#sheet(12.7pt,10.3pt,14.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.30　从空间场方程推出压强功
]
#statement[#strong[定理 130（均匀各向同性极限）。] 取尺度 $a > 0$，空间曲率常数 $K$，固有速度 $u = dot(a) \/ N$，同动体积系数 $V_0$。任意偏置均给出]

#numberedeq("462")[$ E_kappa = frac(3 V_0 a, 8 pi G) \| K + u^2 \| \, #h(2em) V = V_0 a^3 . $]

在 $K + u^2$ 局部非负处，若空间爱因斯坦方程成立，则

#numberedeq("463")[$ 2 a dot(u) / N + u^2 + K = - 8 pi G P a^2 quad arrow.r.double quad dot(E)_kappa = - P dot(V) . $]

#strong[证明。] 由于 $B = \( K + u^2 \) I_3 \/ a^2$，无迹项消失，立得（462）。在给定符号区间求导得到

#numberedeq("464")[$ 8 pi G dot(E)_kappa = 3 V_0 N u #scale(x: 120%, y: 120%)[\(] K + u^2 + 2 a dot(u) \/ N #scale(x: 120%, y: 120%)[\)] . $]

代入空间方程即得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Work.lean#L33")[功率关系]，没有预设流体连续性方程。将宇宙项移到物质一边时，压强也要计入它。圆三球 $K = 1$、$V_0 = 2 pi^2$ 的结果为 $3 pi a \( 1 + u^2 \) \/ \( 4 G \)$。

在这个扇区，爱因斯坦约束把正支结果等同于有效物质密度乘固有体积。不能据此再加一次物质能量，或据此断定整个宇宙存在唯一的引力时间生成元。

== F.31　每根标尺的平均值都不变
#statement[#strong[定理 131（平均静止不保证能量平均值守恒）。] 存在两个等权的闭合均匀制备，任意标记方向的平均长度恒定，平均速度为零，各自满足爱因斯坦与连续性方程及主能量条件，但总量平均值严格变化。]

#numberedeq("465")[$ a_s \( t \) = 1 + s \( t + t^2 \/ 8 \) \, quad s = plus.minus 1 \, quad \| t \| lt.eq 1 / 2 \, quad N = 1 . $]

#strong[证明。] 两尺度均为正。每个初始长度为 $r$ 的标记平均长度仍为 $r$。把 $8 pi G$ 吸收到源量中，取

#numberedeq("466")[$ rho_s = 3 dot(a)_s^2 \/ a_s^2 \, #h(2em) P_s = - \( 2 a_s dot.double(a)_s + dot(a)_s^2 \) \/ a_s^2 . $]

直接求导得 $dot(rho)_s = - 3 \( dot(a)_s \/ a_s \) \( rho_s + P_s \)$。由 $a_s lt.eq 49 \/ 32$，$dot(a)_s^2 gt.eq 49 \/ 64$ 和 $\| dot.double(a)_s \| = 1 \/ 4$ 得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/FluidPair.lean#L50")[主能量条件]。再对（462）求平均

#numberedeq("467")[$ overline(E) \( t \) = frac(3 V_0, 8 pi G) \( 1 + t \/ 4 \)^2 \, #h(2em) overline(E) \( 1 \/ 2 \) = 81 / 64 overline(E) \( 0 \) . $]

分支标记是完整制备的一部分。这里没有要求两个流体具有同一个只依赖密度的状态方程。反例排除的是把定理 125 中的长度场相等换成期望值相等。
]

#pagebreak()

// F.32　闭合、有引力且物质仍在变化
#sheet(12.7pt,10.3pt,14.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.32　闭合、有引力且物质仍在变化
]
回到第 67 至 69 节的双轴三球。两条水平尺度为 $a$，纤维尺度为 $b$，相应法向速率为 $U \, V$。定义

#numberedeq("468")[$ psi = \( b \/ a^2 \)^2 + U V \, quad chi = 4 \/ a^2 - 3 \( b \/ a^2 \)^2 + U^2 \, quad B = "diag" \( psi \, psi \, chi \) . $]

#statement[#strong[定理 132（爱因斯坦、麦克斯韦与尘埃的闭合算例）。] 对该耦合系统的完整制备，两个不同的历史概率律在任意切片上都提供同一正参照。按此读出的总量为]

#numberedeq("469")[$ m & = 2 psi + chi = Lambda + L + W \, quad v = 4 / 5 \( psi - chi \)^2 \,\ E_kappa & = frac(2 pi^2 a^2 b, 8 pi G) R_kappa \( m \, v \) . $]

#strong[证明。] 由第 67 节的联络直接计算三个空间截面和三个混合项得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Squashed.lean#L39")[式（468）]，再用场约束及（458）。由该多项式系统的有限区间唯一性，完整瞬时场辨识历史，故可#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/CoupledClock.lean#L41")[传递参照并读出总量]。

特别取（325）的相位零和 $pi$，$0 < b < a$ 均为常数。电场导数在第一支起点为正，两个相位的几何始终相同。完整切片却区分二者，给 $i = 1 \/ 2$。此时 $psi > 0$，故（469）为#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ClosedClock.lean#L42")[严格正、有限且不变]的数。此结论无需物质静止。

== F.33　真空环面的非线性读数
#statement[#strong[定理 133（真空曲率的体积标定）。] 取附录 E 的卡斯纳真空族。三个尺度为 $t^p \, t^q \, t^r$，$t > 0$，$p + q + r = p^2 + q^2 + r^2 = 1$。固定三条轴的标记。在两种扫描中均有]

#numberedeq("470")[$ B = t^(- 2) "diag" \( q r \, r p \, p q \) \, quad m = 0 \, quad v = D \/ t^4 \, quad D = - 12 p q r \/ 5 . $]

#numberedeq("471")[$ E_kappa \( t \; D \) = frac(pi^2 t, G) (sqrt(kappa^2 + D \/ t^4) - kappa) . $]

#strong[证明。] 空间切片内禀平直。三个法向速率分别为指数除以固有时。由约束 $p q + q r + r p = 0$，平方此式得 $\( p q \)^2 + \( q r \)^2 + \( r p \)^2 = - 2 p q r$。故（438）给出（470）。固有体积是 $\( 2 pi \)^3 t$，所以（450）给出#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Triaxial.lean#L73")[式（471）]，而定理 124 保证扫描一致。

曲率全部来自各向速率的二阶组合。物质张量为零，故这是该标定响应真空引力的直接检验。对于 $D > 0$，体积随时间增大，真空总量却严格减小。单凭隔离无法据此判定某一能量已经逸出。
]

#pagebreak()

// F.34　只送一次非线性读数
#sheet(12.7pt,10.3pt,14.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.34　只送一次非线性读数
]
#statement[#strong[定理 134（单次读数预报整条时间曲线）。] 在附录 E 的有序开参数族中，从任意两种不同的历史制备取得正参照 $i$。在 $s > 0$ 测量目标几何，仅传送无偏的对称增益 $S$。给定两个钟读数与仪器常数，接收者能算出任意 $t > 0$ 的总量。]

#numberedeq("472")[$ D = s^4 \( i \/ S - 1 \) \, #h(2em) E_kappa \( t \) = frac(pi^2 t, G) (sqrt(kappa^2 + \( s \/ t \)^4 \( i \/ S - 1 \)) - kappa) . $]

#strong[证明。] 由标记的带符号标尺识别历史，故较早的参照仍有效。将（470）代入（438），即得第一式。第二式由（471）得。迹、二次迹与行列式确定三个有序指数，故这里 $D$ 还#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Forecast.lean#L47")[区分所有历史]。排列未知时仍能计算总量。

旧的普通增益在这些历史上完全相同。新信号的区别来自先取余子式、后求均方。发送量为一个数，形成信号仍需整个本地张量。式（472）还使用了真空演化律。对于未知物质模型，一次读数没有这种预测能力。

取 $G = s = t = 1$ 及参数 $u = 2$。复算给 $S \/ i approx 0.798789$。偏置零和一分别给出 $4.953470$ 与 $1.173310$。

== F.35　真空总量随时间的严格界
#statement[#strong[定理 135（真空衰减与响应斜率）。] 取 $D > 0$，$0 < s < t$，写 $E \( t \) = E_kappa \( t \; D \)$。则]

#numberedeq("473")[$ \( s \/ t \)^3 E \( s \) < E \( t \) lt.eq \( s \/ t \) E \( s \) < E \( s \) . $]

#numberedeq("474")[$ - 3 < frac(t dot(E) \( t \), E \( t \)) = - 1 - frac(2 kappa, sqrt(kappa^2 + D \/ t^4)) lt.eq - 1 . $]

#strong[证明。] 有理化（471）得到两个无消去误差的形式

#numberedeq("475")[$ t E \( t \) & = frac(pi^2 D \/ G, sqrt(D + kappa^2 t^4) + kappa t^2) \,\ t^3 E \( t \) & = frac(pi^2 D \/ G, sqrt(kappa^2 + D \/ t^4) + kappa) . $]

第一式分母不减，第二式分母严格减小，故有#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Decay.lean#L47")[式（473）]。直接对（471）求导得（474）。零偏置时正好 $E = pi^2 sqrt(D) \/ \( G t \)$。正偏置时，早期 $t E$ 趋于 $pi^2 sqrt(D) \/ G$，晚期 $t^3 E$ 趋于 $pi^2 D \/ \( 2 G kappa \)$。

两条定律描述同一真空几何。标定中的额外曲率尺度改变了晚期幂次。这种区别可以用几何相同、偏置不同的仪器直接检验。
]

#pagebreak()

// F.36　噪声下有哪些真空解与记录相容？
#sheet(12.2pt,9.41pt,13.39pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.36　噪声下有哪些真空解与记录相容？
]
把附录 E 的参数换成 $x = 1 \/ u$，补入两个端点，令 $d = 1 + x + x^2$。取

#numberedeq("476")[$ \( p \, q \, r \) = 1 / d #scale(x: 120%, y: 120%)[\(] x \( 1 + x \) \, - x \, 1 + x #scale(x: 120%, y: 120%)[\)] \, quad D \( x \) = frac(12 x^2 \( 1 + x \)^2, 5 d^3) \, quad 0 lt.eq x lt.eq 1 . $]

#statement[#strong[定理 136（可实现的全部真空振幅）。] 每个参数都给出真空解，振幅恰好填满 $\[ 0 \, D_(*) \]$，其中 $D_(*) = 16 \/ 45$。两端也满足（470）到（472）的测量和总量公式。]

#strong[证明。] 直接代入约束和标架方程得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Span.lean#L37")[真空条件]。取 $y = x \( 1 + x \) in \[ 0 \, 2 \]$。用 $4 \( 1 + y \)^3 - 27 y^2 = \( y - 2 \)^2 \( 4 y + 1 \)$ 得上界。端点取等，连续性给出#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Span.lean#L78")[所有中间值]。按（458）逐项代入得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Endpoints.lean#L43")[能量公式]。

设仅归一化读数有误差，报告为 $z$，容差为 $epsilon gt.eq 0$，其余标准精确。先截取物理区间，再取倒数。定义

#numberedeq("477")[$ g \( D \) & = \( 1 + D \/ s^4 \)^(- 1) \,\ l & = max { g \( D_(*) \) \, z - epsilon } \, quad h = min { 1 \, z + epsilon } . $]

若 $l > h$，记录与模型不相容。否则区间内每个增益都由#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Band.lean#L57")[某个实际真空解]实现。

== F.37　最坏误差的精确值
#statement[#strong[定理 137（给定单次报告的唯一最优估计）。] 设 $l lt.eq h$，记 $F \( y \) = E_kappa \( t \; s^4 \( 1 \/ y - 1 \) \)$。在所有相容历史中，最小化最坏绝对误差的唯一估计及其误差为]

#numberedeq("478")[$ hat(E) = 1 / 2 \( F \( l \) + F \( h \) \) \, #h(2em) cal(R) = 1 / 2 \( F \( l \) - F \( h \) \) . $]

#strong[证明。] $l > 0$，且 $F$ 单调不增。两端能量都能实现，故任何中心到较远端点的距离至少是区间长度的一半。等号强制中心为中点，包括区间退化时。这给出#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Noise.lean#L44")[上下界与唯一性]。

#statement[#strong[定理 138（弱信号端的误差阶）。] 在 $z = 1$，$0 lt.eq epsilon lt.eq 1 - g \( D_(*) \)$ 时，]

#numberedeq("479")[$ cal(R) = frac(pi^2 t, 2 G) (sqrt(kappa^2 + \( s \/ t \)^4 frac(epsilon, 1 - epsilon)) - kappa) . $]

故零偏置给出平方根阶。正偏置时，有理化后得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Accuracy.lean#L62")[右极限]

#numberedeq("480")[$ lim_(epsilon arrow.b 0) cal(R) / epsilon = frac(pi^2 s^4, 4 G kappa t^3) . $]

这是目标能量本身随偏置改变的结果。增大偏置没有提高从同一数据推断偏置零能量的精度。
]

#pagebreak()

// F.38　在同一实验上比较两类误差
#sheet(11.55pt,7.86pt,10.91pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.38　在同一实验上比较两类误差
]
#strong[第一类是参照减弱。] 以定理 117 的翻转通道为例，$i = 1 \/ 2 \, j = 1 \/ 8$，故 $r = 2$。在平直零场、零偏置处，独立比较仪读零，用旧参照的报告却有 $8 pi G hat(e) = sqrt(3)$。在 $z = 1 \/ 2$ 处恰好达到定理 126 的最小误差。

#graphic("figures/intrinsic-errors.svg")[图 32　左图为翻转通道造成的额外读数。右图为同一归一化增益误差对两个标定目标的影响，取引力常数和两个钟读数均为一。]

#strong[第二类是报告误差。] 若参照精确，在 $G = s = t = 1$ 取 $z = 1 \, epsilon = 0.01$。按（479），偏置零和一的最坏误差半径分别约为 $0.495966$ 和 $0.024861$。图中右侧两个坐标均为对数刻度。

两个图中固定的对象不同。左图用固定的对比度损失检验不同强度的样品。右图保持测量精度不变，比较两个不同的物理目标。表面上的误差降低不说明同一个目标有了更精确的估计。

== F.39　量子伸缩率怎样形成二阶子式
现在让 $C \, H$ 的每个独立分量都是同一含幺 $C^(*)$ 代数中的有界自伴量。在制备 $omega$ 上分别测量每一设置。一次只要求一个自伴观测量，允许不同设置不对易。平方仪器和实线性叠加确定约旦积

#numberedeq("481")[$ X compose Y = 1 / 2 #scale(x: 120%, y: 120%)[\(] \( X + Y \)^2 - X^2 - Y^2 #scale(x: 120%, y: 120%)[\)] = 1 / 2 \( X Y + Y X \) . $]

在（403）的每个二阶子式中用它代替普通乘法，记结果为 $J \( H \)$。例如

#numberedeq("482")[$ B & = C + J \( H \) \,\ J_11 & = H_22 compose H_33 - H_23^2 \, quad J_12 = H_13 compose H_23 - H_12 compose H_33 . $]

其余分量循环得到。若每个分量为实数乘单位元，严格#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Jordan.lean#L58")[退化到经典公式]。这里明确指定量子几何仪器。通常量子力学没有为任意时空提供这一组有界场算子。

取 $T = "tr" B$、$Y_j = 3 d_j^top B d_j$。沿用方向实验，选择控制前不知抽到哪一路。平均二阶代价乘子为

#numberedeq("483")[$ d_a = 1 / 6 sum_j omega \( \( Y_j + a 1 \)^2 \) . $]

第一对制备用于风险评分，$omega$ 用于独立的控制实验。不可把同一系统中相关的两个因子无条件分解成期望乘积。
]

#pagebreak()

// F.40　量子涨落与称序分解
#sheet(12.7pt,10.3pt,14.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.40　量子涨落与称序分解
]
#statement[#strong[定理 139（不对易时的迹与无迹响应）。] 在上述实验中，对称和有序增益仍分别为 $I \/ \( 1 + d_a \)$、$I d_a \/ \( 1 + d_a \)$，故和为 $I$。若可传递同一正参照，接收者能读取]

#numberedeq("484")[$ i \/ S_a - 1 & = \( omega \( T \) + a \)^2 + v_omega \,\ v_omega & = omega \( T^2 \) - omega \( T \)^2 + 6 / 5 sum_(i \, j) omega #scale(x: 120%, y: 120%)[\(] \( "dev" B \)_(i j)^2 #scale(x: 120%, y: 120%)[\)] . $]

#strong[证明。] 在（483）中展开偏置。六路均值为 $omega \( T \)$。对未加偏置的平方，按第 59 节的成对轴相加，混合项以对称顺序出现。取期望并配方即得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/QuantumBank.lean#L69")[分解]。第一项方差是 $omega \( \( T - omega \( T \) 1 \)^2 \)$，故两种贡献都非负。最后使用独立抽样下的两项风险最优化。

考虑等权基态混合上的泡利矩阵 $X \, Z$。令 $C = 0$，取

#numberedeq("485")[$ H_1 & = "diag" \( X \, X \, Z \) \, & J \( H_1 \) & = "diag" \( 0 \, 0 \, 1 \) \,\ H_2 & = "diag" \( X \, Z \, X \) \, & J \( H_2 \) & = "diag" \( 0 \, 1 \, 0 \) . $]

分量均值全为零，因 $X compose Z = 0$ 却留下不同的二阶方向。两者的#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Spin.lean#L61")[无偏代价均为] $9 \/ 5$。一个汇总值仍会抹去轴标记。

== F.41　从二次通道读回一阶期望
#statement[#strong[定理 140（两组各六路的张量恢复）。] 只须对十二个自伴量各做两个偏置实验，就可恢复六个带标记的 $omega \( H_(i j) \)$。不需要预先知道 $C$ 的数值，但两组实验中它必须相同。]

#strong[证明。] 把六路都设为同一个 $Y$，在其上加正负单位偏置。由（483）得

#numberedeq("486")[$ cal(P) \( Y \) = 1 / 4 \( i \/ S_(+) \( Y \) - i \/ S_(-) \( Y \) \) = omega \( Y \) . $]

把（486）用于 $B \( H \)$ 和 $B \( H + I_3 \)$ 的各六个独立元，其中对角位移取代数单位。约旦积双线性，且 $X compose 1 = X$。因此有#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Displacement.lean#L43")[算子恒等式]

#numberedeq("487")[$ D & = B \( H + I_3 \) - B \( H \) - I_3 = \( "tr" H \) I_3 - H \,\ H & = 1 / 2 \( "tr" D \) I_3 - D . $]

最后取期望即得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Displacement.lean#L84")[恢复结论]。一次制备给出六个期望。要辨识算子本身还须用能分离这些算子的制备族。十二个量并非一次联合测量，论证也没有要求最小的实验次数。
]

#pagebreak()

// F.42　平均后开方不能代表能量期望
#sheet(12.7pt,10.3pt,14.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.42　平均后开方不能代表能量期望
]
（484）是有效的称序实验。若把它直接代入（442）的第二行，得到一个依赖制备的均方根响应。下面检验它是否能代表某个固定可观测量的期望。

#statement[#strong[定理 141（两种制备与一次混合）。] 对每个 $kappa gt.eq 0$，都存在同一台仪器的两个输入态，使上述读数在等权混合上严格大于两个读数的均值。]

#strong[证明。] 用量子比特，记 $P = \( 1 + Z \) \/ 2$，取 $H = "diag" \( P \, P \, P \)$，$C = 0$。因 $P^2 = P$，有 $B = H$。令 $q = omega \( P \)$，则

#numberedeq("488")[$ d_a = omega \( \( 3 P + a 1 \)^2 \) = \( 9 + 6 a \) q + a^2 . $]

较大响应取正偏置。以下以曲率单位表示读数。两个基态与它们的等权混合分别给出

#numberedeq("489")[$ R \( 1 \) = 3 \, quad R \( 0 \) = 0 \, quad R \( 1 \/ 2 \) = sqrt(kappa^2 + 3 kappa + 9 \/ 2) - kappa > 3 \/ 2 . $]

最后一个不等式平方后只差 $9 \/ 4$。固定算子的期望必满足中点等式，故#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Mixing.lean#L75")[不存在这样的算子]。此反例连分量不对易都不需要。

关键是规定调零比较发生在量子制备混合之前还是之后。下面在算子层面先规定比较实验，只在最后取期望。

== F.43　不依赖制备的量子标定
取 $Q = sum_j Y_j^2 \/ 6$。由平方仪器可构造它。为延拓经典两路比较，提出两步正算子调零原则。求 $U \, X gt.eq 0$ 使

#numberedeq("490")[$ U^2 = T^2 \, #h(2em) \( X + kappa 1 \)^2 = kappa^2 1 + Q + 2 kappa U . $]

#statement[#strong[定理 142（固定测试的唯一算子解）。] 令 $Z_kappa = kappa^2 1 + Q + 2 kappa \| T \|$。对有界场，解存在且唯一，满足]

#numberedeq("491")[$ U = \| T \| \, #h(2em) X = sqrt(Z_kappa) - kappa 1 \, #h(2em) e_kappa \( omega \) = omega \( X \) \/ \( 8 pi G \) . $]

#strong[证明。] 正根唯一性确定 $U$。因 $Q$ 是自伴平方的平均，$Z_kappa gt.eq kappa^2 1$。连续函数演算给出 $sqrt(Z_kappa) gt.eq kappa 1$，再用一次正根唯一性即得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/NullOperator.lean#L47")[唯一解]。没有一步要求 $Q$ 与 $T$ 对易。

对纯数量几何，$Q = \( m^2 + v \) 1$，$\| T \| = \| m \| 1$，故#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ScalarLimit.lean#L43")[恢复（442）]。在定理 141 的样品中有 $X = 3 P$，混合态读数为 $3 \/ 2$。

（490）是新增的标定规定。它不假定不对易算子存在逐点最大值。仅靠经典极限及对混合态的仿射性尚不能确定所有量子修正。
]

#pagebreak()

// F.44　为什么量子读数不依赖空间标架
#sheet(12.7pt,10.3pt,14.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.44　为什么量子读数不依赖空间标架
]
#statement[#strong[定理 143（空间正交协变性）。] 设实矩阵 $R$ 正交，以 $R^top H R$ 和 $R^top C R$ 同时换架。则 $B$ 同样换架，$T \, Q \, Z_kappa$ 保持不变，因而（491）的密度也保持不变。]

#strong[证明。] 直接交换算子顺序会破坏余子式变换。改在本次计算涉及的有限个自伴元的实张成空间内取基。对这些元有一组实线性坐标 $f_j$ 及自伴元 $Z_j$，使

#numberedeq("492")[$ A compose B = sum_j f_j \( A \) f_j \( B \) Z_j . $]

事实上，把两个展开式代入双线性积。用 $f + g \, f \, g$ 三个对角乘积消去交叉项，即得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Polarize.lean#L32")[有限分解]。这些坐标只为证明所用，不要求为正态或物理测量。

对每个坐标应用（403）的实矩阵协变性，再用（492）重组，得

#numberedeq("493")[$ J \( R^top H R \) = R^top J \( H \) R . $]

再对新旧六路信号使用一次（492），逐坐标用（243），即得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Invariance.lean#L36")[平方和不变]。迹的线性变换更直接。这一论证允许环境代数无限维。

== F.45　当体积本身也是量子量
以固定标记测度 $mu$ 为基底，另设独立规定的体积振幅 $D_x$。体积权重为 $D_x^(*) D_x$。例如给定有界正体积密度 $W_x$，可以选其正平方根作振幅。指定操作次序为

#numberedeq("494")[$ e_x \( omega \) = frac(omega \( D_x^(*) X_x D_x \), 8 pi G) \, #h(2em) E_kappa \( omega \) = integral e_x \( omega \) thin d mu \( x \) . $]

#statement[#strong[定理 144（正性、混合律与经典极限）。] 局部量非负，对制备仿射。允许零体积权重，无须假定体积与曲率可交换。当几何分量为实数乘单位时，]

#numberedeq("495")[$ e_x \( omega \) = omega \( D_x^(*) D_x \) thin e_kappa \( B_x \) . $]

#strong[证明。] $D^(*) X D$ 是 $\( sqrt(X) D \)^(*) \( sqrt(X) D \)$。由正性和期望的仿射性得到前两项，再用定理 142 得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Weighting.lean#L44")[最后一式]。一般情形下，将曲率期望与体积期望相乘会丢失相关性。

完整振幅也是实验规定的一部分。把 $D$ 变成 $U D$，左乘幺正量不改变权重，却会把 $X$ 换成 $U^(*) X U$。固定标架后的体积操作独立于访问路线。扫描时基底测度只校验一次，不能再乘一次已经进入振幅的体积密度。
]

#pagebreak()

// F.46　怎样用有限次平方逼近正根
#sheet(12.7pt,10.3pt,14.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.46　怎样用有限次平方逼近正根
]
函数演算确定了目标。若仪器本身必须先提供答案，就没有给出独立的测量办法。以下把两个平方根都移到误差证明中，发送端每一档只用多项式。

#statement[#strong[定理 145（逐级平方的统一余项）。] 给定正算子 $A$，量程 $L > 0$ 满足 $norm(A) lt.eq L^2$。定义]

#numberedeq("496")[$ p_0^L \( A \) = 0 \, quad p_(m + 1)^L \( A \) = p_m^L \( A \) + frac(A - \( p_m^L \( A \) \)^2, 2 L) . $]

则 $p_m^L \( A \)$ 非负，随 $m$ 递增，且即使谱含零也有

#numberedeq("497")[$ 0 lt.eq sqrt(A) - p_m^L \( A \) lt.eq eta_m \( L \) 1 \, #h(2em) eta_m \( L \) = frac(2 L, m + 2) . $]

#strong[证明。] 先在 $0 lt.eq x lt.eq L^2$ 上计算。若 $0 lt.eq p lt.eq sqrt(x)$，递增量非负，且下一步的误差为

#numberedeq("498")[$ e' = e (1 - frac(sqrt(x) + p, 2 L)) lt.eq e - e^2 \/ \( 2 L \) \, #h(2em) e = sqrt(x) - p . $]

括号非负。右边在 $\[ 0 \, L \]$ 上递增，代入 $eta_m$ 至多为 $eta_(m + 1)$。对同一算子应用连续函数演算，得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Uniform.lean#L61")[算子不等式]及范数界。量程可随空间点变化，不要求全空间有一个统一上界。

== F.47　两次迭代之间不必对易
#statement[#strong[定理 146（输入扰动的线性放大界）。] 若两个正算子 $A \, B$ 都满足同一量程上界 $L^2$，则]

#numberedeq("499")[$ norm(p_m^L \( A \) - p_m^L \( B \)) lt.eq frac(m, 2 L) norm(A - B) . $]

#strong[证明。] 写 $a = p_m^L \( A \)$、$b = p_m^L \( B \)$、$d = a - b$。若直接把平方差写成两个因子的乘积，会遗漏对易子。保留左右两个乘积得到

#numberedeq("500")[$ 2 L #scale(x: 120%, y: 120%)[\(] p_(m + 1)^L \( A \) - p_(m + 1)^L \( B \) #scale(x: 120%, y: 120%)[\)] = \( L 1 - a \) d + d \( L 1 - b \) + \( A - B \) . $]

因 $0 lt.eq a \, b lt.eq L 1$，两个剩余因子的范数至多为 $L$。由三角不等式和范数的次乘性，每次更新至多把差距增加 $norm(A - B) \/ \( 2 L \)$。初始差距为零，故得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Amplification.lean#L48")[线性界]。

这一步用于（490）中的内外两层。先逼近 $\| T \|$ 而形成的中间算子，一般不与理想的 $Z_kappa$ 对易。式（499）使外层迭代仍可给出独立误差保证。
]

#pagebreak()

// F.48　不把谱测量作为原始输入
#sheet(11.72pt,8.57pt,12.04pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.48　不把谱测量作为原始输入
]
给定量程 $M \, L > 0$。只在原始平方和、迹的平方上规定可检查的界

#numberedeq("501")[$ norm(T^2) lt.eq M^2 \, #h(2em) kappa^2 + norm(Q) + 2 kappa M lt.eq L^2 . $]

#statement[#strong[定理 147（有限多项式的内外误差）。] 设 $D$ 是体积振幅。内层计算及其偏差满足]

#numberedeq("502")[$ Z_n & = kappa^2 1 + Q + 2 kappa p_n^M \( T^2 \) \,\ 0 & lt.eq Z_n lt.eq Z_kappa lt.eq L^2 1 \, quad norm(Z_kappa - Z_n) lt.eq 2 kappa eta_n \( M \) . $]

对外层精度 $m$，取下列次数与自伴量

#numberedeq("503")[$ n & = ⌈2 norm(D)^2 kappa M m \( m + 2 \) \/ L⌉ \,\ A_m & = D^(*) #scale(x: 120%, y: 120%)[\(] p_m^L \( Z_n \) - kappa 1 #scale(x: 120%, y: 120%)[\)] D . $]

#strong[证明。] 式（502）由（497）与 $\| T \| lt.eq M 1$。将（499）用于两个负载，左右乘以体积振幅及其伴随，即得

#numberedeq("504")[$ Y_m & = D^(*) \( p_m^L \( Z_kappa \) - kappa 1 \) D \,\ norm(A_m - Y_m) & lt.eq norm(D)^2 frac(m kappa eta_n \( M \), L) lt.eq frac(1, m + 2) . $]

零偏置时内层步数为零。量程选取和有限设置都没有用到待测能量。

== F.49　只操作当前切片上的量
#statement[#strong[定理 148（与制备无关的实际设置）。] 对定理 111 的稠密切片，可选择当前切片上的自伴量 $A'_m$ 满足下式，且选择与制备无关。对定理 115 的无记录通道，则可精确恢复 $A_m$ 的期望。]

#numberedeq("505")[$ norm(j_t \( A'_m \) - A_m) lt.eq frac(1, m + 2) \, #h(2em) norm(j_t \( A'_m \) - Y_m) lt.eq epsilon.alt_m = frac(2, m + 2) . $]

每档用（486）的两个对称增益读取 $cal(P) \( A'_m \)$。在通道模型中以（427）给出的共同预测量替换 $A'_m$。用校正后的局部报告

#numberedeq("506")[$ q_m & = frac(cal(P) \( A'_m \) - epsilon.alt_m, 8 pi G) \,\ 0 & lt.eq e_x \( omega \) - q_m lt.eq frac(eta_m \( L \) thin omega \( D^(*) D \) + 2 epsilon.alt_m, 8 pi G) . $]

#strong[证明。] 稠密性给出逼近，取自伴部分不增误差。用（504）及三角不等式得（505）。态在自伴量上收缩，故下修后至多损失 $2 epsilon.alt_m$。外层余项（497）经 $D$ 夹乘再取期望给第一项。通道情形利用#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/FiniteRelay.lean#L34")[精确提升和同一误差界]。

有限指的是每档代数运算与设置数。精确增益仍是统计最优值，实验采样误差需要另计。
]

#pagebreak()

// F.50　极限、积分与扫描的次序
#sheet(12.16pt,9.34pt,13.27pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.50　极限、积分与扫描的次序
]
#statement[#strong[定理 149（无需全空间控制函数的读出）。] 将每档下修值截为 $w_m = max \( 0 \, q_m \)$。假设各档可测。对任意满足（445）、（446）的扫描和汇总器有]

#numberedeq("507")[$ lim_(m arrow.r oo) D_(upright(s c a n)) \( w_m compose u \) = integral_X e_x \( omega \) thin d mu \( x \) med in \[ 0 \, oo \] . $]

#strong[证明。] 由（506），逐点有 $0 lt.eq w_m lt.eq e_x \( omega \)$ 且收敛到右端被积函数。各档可以不单调。定理 123 允许先在同一切片比较所有积分。于是

#numberedeq("508")[$ integral e_x thin d mu lt.eq liminf_m integral w_m thin d mu lt.eq limsup_m integral w_m thin d mu lt.eq integral e_x thin d mu . $]

没有用支配收敛定理。若极限无穷，此式说明读数趋向无穷，不能声称能量有限。

#strong[怎样选择可测设置。] 在稠密切片情形，只须每档 $A_m \( x \)$ 强可测。用简单函数逐点逼近，选第一次进入误差预算一半的指标。对各简单值再作误差预算另一半的切片逼近。每个指标的选择集都可测，每档只用可数多个设置。因此任意实值后处理均可测。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/FinitePorts.lean#L44")[这个选择]不需在切片代数上另给拓扑。

== F.51　一台不对易仪器的数值核对
用三个泡利矩阵 $X \, Y \, Z$，取 $8 pi G = 1$、$kappa = 1 \/ 2$，样品与振幅为

#numberedeq("509")[$ B = "diag" \( 1 + Z \, X \, 0 \) \, #h(2em) D = \( 1 + Y \) \/ 2 . $]

取第一个基态。由（483）得 $T = 1 + Z + X$、$Q = \( 27 + 6 X + 18 Z \) \/ 5$，而 $\| T \| = sqrt(2) thin 1 + \( X + Z \) \/ sqrt(2)$。二次负载与绝对迹不对易。可取 $M = 3 \, L = 4$。对（503）直接迭代矩阵，再用两层各自的特征值独立复算，得到下图。

#graphic("figures/intrinsic-nested.svg")[图 33　左图为五个有限阶段与极限。右图用对数坐标比较下修后的实际误差和式（506）的保证值。]

在外层取 $m = 64$ 时，内层取 $3168$ 步，下修后为 $0.961103$。独立平方根给出 $0.991406$。实际差 $0.030303$ 小于保证值 $8 \/ 66$。首档报告约为 $- 0.49133$，积分使用截断后的零。以上是有界矩阵检验，收敛证明由定理 145 至 149 给出。
]

#pagebreak()

// F.52　从隔离测试到量子静态读数
#sheet(12.37pt,9.7pt,13.85pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.52　从隔离测试到量子静态读数
]
#statement[#strong[定理 150（量子全过程）。] 在共同历史表示中，给出带标记对数长度算子 $cal(L)_d \( t \, x \)$、正的实钟速 $N$ 以及从完整当时长度场到标架、$C \, D$ 的固定规则。假定六个方向的对数长度对时间范数可微，局部量程与可测性如上。选可区分的历史制备对。以下两条途径各自足够。]

#strong[场动力学。] 用定理 111 的内部运算、响应条件和隔离，得切片稠密与称序守恒。对强可测多项式设置使用（505）至（508）。#strong[联合输出。] 用定理 115 的完整表示和各时刻的出射端测试取得同一结论中的辨识与守恒，再用（427）及可测的有限档报告。

#numberedeq("510")[$ d_j^top H d_j & = N^(- 1) partial_t cal(L)_(d_j) \,\ cal(L)_d \( s \, x \) & = cal(L)_d \( t \, x \) med med \( forall d \, x \, med s \, t in J \) med arrow.r.double med E_kappa \( s \) = E_kappa \( t \) . $]

#strong[证明。] 首行由（244）线性反演。两条途径均传递正参照，并给出（494）的#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Protocol.lean#L27")[有限级读出]。固定同一历史态 $omega$。若所有标记在开时间区间 $J$ 内算子值不变，则 $H = 0$，$C \, D$ 不变，积分不变。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/QuantumFull.lean#L30")[这一步]允许非平凡的物质演化。

这给出有界算子模型的严格推论。能否从某个量子引力理论构造全部这些对象并验证实验前提，仍是物理问题。

== F.53　与球对称引力质量比较
回到经典时空。为了独立检验（450），把同一组原始标尺接到另一台仪器上。它固定一个几何球面，只测球面切平面方向的时空截面曲率。采用一般球对称局部度规

#numberedeq("511")[$ d s^2 & = - N^2 d t^2 + A^2 d r^2 + R^2 d Omega^2 \,\ T & = N^(- 1) partial_t \, #h(2em) X = A^(- 1) partial_r . $]

其中 $N \, A \, R$ 光滑且为正，$R$ 是面积半径。记 $alpha = X log N$、$h = T log A$、$u = T log R$、$b = X log R$。由于 $\[ T \, X \] = alpha T - h X$，有 $T b - X u = alpha u - h b$。

#statement[#strong[定理 151（角向和径向曲率的全部贡献）。] 令 $cal(G)$ 表示爱因斯坦张量。定义角向截面 $P$、径向截面 $W$，则]

#numberedeq("512")[$ P & = R^(- 2) + u^2 - b^2 \, #h(2em) W = h u - X b - b^2 \,\ B & = "diag" \( P \, W \, W \) \,\ m & = cal(G)_(T T) = P + 2 W \, #h(2em) v = 4 / 5 \( P - W \)^2 . $]

#strong[证明的第一步。] 取单位角向量 $Y \, Z$。由度规得内禀块 $"diag" \( R^(- 2) - b^2 \, - X b - b^2 \, - X b - b^2 \)$。把 $H = "diag" \( h \, u \, u \)$ 代入（403）并用（458）。下一页检查包含时间分量的收缩。
]

#pagebreak()

// F.54　保留混合分量的曲率收缩
#sheet(12.7pt,10.3pt,14.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.54　保留混合分量的曲率收缩
]
在（511）的正交标架中有 $nabla_T T = alpha X$、$nabla_X T = h X$。对 $D = Y \, Z$，有 $nabla_D T = u D$、$nabla_D X = b D$。球面自身联络系数为 $cot theta \/ R$。余项由度规相容、无挠条件和标架的定义给出。

#numberedeq("513")[$ D_0 & = T h + h^2 - X alpha - alpha^2 \, & D_1 & = T u + u^2 - alpha b \,\ J_T & = T b + u b - alpha u \, & J_X & = X u + b u - h b . $]

#strong[续证定理 151。] 对每组标架向量使用 $cal(R) \( i \, j \) k = nabla_i nabla_j k - nabla_j nabla_i k - nabla_(\[ i \, j \]) k$，对首末指标收缩。标量曲率为 $2 D_0 + 4 D_1 + 4 W + 2 P$，得到

#numberedeq("514")[$ cal(G)_(T T) & = P + 2 W \, & cal(G)_(X X) & = - 2 D_1 - P \,\ cal(G)_(T X) & = - 2 J_T \, & cal(G)_(X T) & = - 2 J_X \,\ cal(G)_(Y Y) & = cal(G)_(Z Z) = - D_0 - D_1 - W . $]

其余分量为零。对同一半径场，交换子关系说明两个 $J$ 相同。把两者保留到这一步，可单独检查每个方向的导数符号。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Einstein.lean#L23")[标架收缩]在 Lean 中逐分量完成。另由独立的符号计算从坐标度规生成联络与曲率，再换回标架比较。

== F.55　用稀薄均匀源校准一个球面
固定 $R$。装置处理带符号的角向曲率信号 $s$，输出 $f_R \( s \)$。给它叠加两个已知的输入信号，并测量稀薄均匀源极限处的斜率。前一个实验在比较电路中完成，不要求叠加两个时空解。

#numberedeq("515")[$ f_R \( x + y \) & = f_R \( x \) + f_R \( y \) \,\ frac(d, d rho) f_R \( 8 pi G rho \/ 3 \)\|_(rho = 0) & = 4 pi R^3 \/ 3 . $]

#statement[#strong[定理 152（角向标定与米斯纳--夏普质量）。] 设 $G > 0$。通过两项测试的唯一读数为]

#numberedeq("516")[$ M = f_R \( P \) = frac(R^3 P, 2 G) = frac(R, 2 G) \( 1 + U^2 - q^2 \) \, #h(2em) U = T R \, quad q = X R . $]

#strong[证明。] 由弱源斜率，$f_R$ 在零处可微，导数为 $R^3 \/ \( 2 G \)$。可加性把同一导数移到所有点，并给出 $f_R \( 0 \) = 0$。中值定理给出#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/BallScale.lean#L41")[唯一线性函数]。代入（512）即可识别标准球对称质量 \[12,13\]。

用定理 108 的第一组七个偏置恢复角向子式，加上内禀角向曲率即得到 $P$。两路相反偏置另给出 $cal(G)_(T T)$。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/BallRead.lean#L62")[两种信号的读取]都能从同一个称序参照开始。这里的唯一性取决于（515）。
]

#pagebreak()

// F.56　无需无穷远边界的两个质量变化式
#sheet(11.87pt,8.83pt,12.46pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.56　无需无穷远边界的两个质量变化式
]
#statement[#strong[定理 153（法向标架不变性及局部功率）。] 在同一几何球面上，改变法向平面的洛伦兹标架以及反转径向定向，质量不变。它在两个方向上的导数为]

#numberedeq("517")[$ T M & = frac(R^2, 2 G) #scale(x: 120%, y: 120%)[\(] q cal(G)_(T X) - U cal(G)_(X X) #scale(x: 120%, y: 120%)[\)] \,\ X M & = frac(R^2, 2 G) #scale(x: 120%, y: 120%)[\(] q cal(G)_(T T) - U cal(G)_(X T) #scale(x: 120%, y: 120%)[\)] . $]

#strong[证明。] 若 $c^2 - d^2 = 1$，取新导数 $\( c U + d q \, plus.minus \( d U + c q \) \)$。两平方差#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Boost.lean#L36")[不变]。对（516）求导，利用

#numberedeq("518")[$ T P & = - 2 u \/ R^2 + 2 u T u - 2 b T b \,\ X P & = - 2 b \/ R^2 + 2 u X u - 2 b X b . $]

按（514）整理 $3 u P + T P$ 和 $3 b P + X P$ 得（517）。没有把质量平衡方程当前提。无径向能流时，按爱因斯坦方程写 $P_r$ 为有效径向压强，得

#numberedeq("519")[$ T M = - 4 pi R^2 U P_r . $]

在标记静态区间内 $u = T b = 0$，故#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ShellLaw.lean#L86")[角向读数恒定]。面积半径瞬时停止只给 $u = 0$，若仍有混合项，不能直接推出静态结论。

== F.57　球壳积分何时与外球面吻合
#statement[#strong[定理 154（球壳与球面的一致性）。] 在固定切片上用固有径距 $ell$ 参数化，从 $R \( 0 \) = 0$ 的中心走到 $ell = L > 0$。假设内段半径为正，所用一阶导数存在，$cal(G)_(X T) = 0$。要求质量连续至两端、中心质量趋于零，且下式被积函数可积。则]

#numberedeq("520")[$ integral_0^L 4 pi R^2 q thin frac(cal(G)_(T T), 8 pi G) thin d ell = f_(R \( L \)) \( P \( L \) \) \, #h(2em) q = X R . $]

#strong[证明。] 用（438）的两个单位偏置恢复有符号的 $cal(G)_(T T)$。乘以几何权重，正好等于（517）的径向导数。由积分基本定理和（516）即可。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ShellLaw.lean#L61")[一致性证明]允许中心的标架系数本身奇异。

#statement[#strong[定理 155（圆三球上壳权重的唯一性）。] 在圆三球上对所有角半径都要求吻合，则任一只依赖 $q$ 的连续权重必须等于 $q$ 本身。]

#numberedeq("521")[$ integral_0^alpha 3 sin^2 x thin w \( cos x \) thin d x = sin^3 alpha quad \( 0 lt.eq alpha lt.eq pi \) . $]

#strong[证明。] 在内点求导再按连续性延拓，得到 $w \( q \) = q$，逆向直接积分。赤道以外权重变负，整个三球积分为零。这解释了有符号壳质量与正体积标定的区别。
]

#pagebreak()

// F.58　同一静态恒星的两种读数
#sheet(12.28pt,9.55pt,13.61pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.58　同一静态恒星的两种读数
]
取半径 $R$ 的均匀密度恒星。令 $c > 0$、$x = c R^2 lt.eq 3 \/ 4$、$m_0 = c R^3 \/ 2$、$s = sqrt(1 - x)$。用面积半径 $r$ 作坐标，令 $q = 1 \/ A$。内外度规取为

#numberedeq("522")[$ r lt.eq R \, quad q & = sqrt(1 - c r^2) \, #h(2em) N = \( 3 s - q \) \/ 2 \,\ r gt.eq R \, quad q & = N = sqrt(1 - 2 m_0 \/ r) . $]

#statement[#strong[定理 156（精确静态源与真空外部）。] 内部服从主能量条件，外部里奇张量为零。所有外部球面的标定质量都是 $M = m_0 \/ G$。]

#numberedeq("523")[$ 8 pi G rho & = 3 c \, quad 8 pi G P_r = 3 c frac(q - s, 3 s - q) \, quad B_(upright(i n)) = c I_3 \,\ B_(upright(o u t)) & = m_0 / r^3 "diag" \( 2 \, - 1 \, - 1 \) . $]

#strong[证明。] 在两区分别计算 $X = q partial_r$、$alpha = q N' \/ N$、$b = q \/ r$，将（522）代入（514）。内部三个压强相同，由 $1 \/ 2 lt.eq s lt.eq q lt.eq 1$ 得 $0 lt.eq P_r lt.eq rho$。在边界，压强为零，$q \, N \, alpha$ #link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Star.lean#L58")[两侧相等]，故诱导度规和外曲率吻合。由（516）与外部的 $q$ 得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/StarField.lean#L91")[恒星质量]。

这里使用经典常密度解 \[49\]。边界处密度可跳变，（523）表示两侧的单侧极限。

== F.59　束缚能给出的严格障碍
#statement[#strong[定理 157（内部已超过外部质量）。] 取定理 156 的恒星。任何满足正各向同性局部标尺、按固有体积可加且外部贡献非负的规则，其总量均严格大于 $M$，不论如何抑制远处的曲率贡献。]

#numberedeq("524")[$ E_(upright(c o r e)) & = integral_0^R frac(3 c r^2, 2 G q) thin d r gt.eq \( 1 + 3 x \/ 10 \) M \,\ integral_0^R q thin frac(3 c r^2, 2 G q) thin d r & = M . $]

#strong[证明。] 由 $B_(upright(i n)) = c I_3$，局部标尺给 $3 c \/ \( 8 pi G \)$，再乘固有体积元。对于 $0 lt.eq y < 1$，平方或用凸性得

#numberedeq("525")[$ \( 1 - y \)^(- 1 \/ 2) gt.eq 1 + y \/ 2 \, #h(2em) y = c r^2 . $]

积分 $r^2$ 与 $r^4$ 两项即得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Binding.lean#L78")[严格差额]。另一式中 $q$ 正好消去固有体积因子。取 $G = R = 1$ 和 $c = 1 \/ 2$，球面质量为 $1 \/ 4$，内部读数至少为 $23 \/ 80$。

该差额比较的是固有能量与引力质量。它没有把恒星的全部微观束缚过程简化为某个局部负密度。即使先把真空外部全部删去，局部正加法和球面对照之间的矛盾仍在。
]

#pagebreak()

// F.60　空间无穷远需要哪种衰减？
#sheet(12.7pt,10.3pt,14.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.60　空间无穷远需要哪种衰减？
]
#statement[#strong[定理 158（任意体积空间的收敛充要条件）。] 对可测的几何场，在 $kappa = v = 0$ 处约定 $v \/ \( kappa + sqrt(v) \) = 0$。则（450）有限的充要条件是]

#numberedeq("526")[$ integral \| m \| thin d mu < oo \, #h(2em) integral frac(v, kappa + sqrt(v)) thin d mu < oo . $]

#strong[证明。] 写 $a = \| m \|$，$b = v \/ \( kappa + sqrt(v) \)$，则 $0 lt.eq b lt.eq sqrt(v)$，$v = \( kappa + sqrt(v) \) b$。由（443）及 $R_kappa + a + 2 kappa gt.eq kappa + sqrt(v)$ 得上界。下界将两边平方后整理得

#numberedeq("527")[$ 4 \( \( kappa + a \)^2 + v \) & - \( 2 kappa + a + b \)^2\  & = 4 kappa a + 2 a^2 + 2 b^2 + \( a - b \)^2 + 4 b \( sqrt(v) - b \) . $]

因此有#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Tail.lean#L32")[逐点比较]

#numberedeq("528")[$ 1 / 2 \( a + b \) lt.eq R_kappa \( m \, v \) lt.eq a + b . $]

在扩展非负实数上积分即得结论。这也说明偏置改变了弱无迹场的代价。零偏置要求 $sqrt(v)$ 可积。固定正偏置在 $sqrt(v) lt.eq kappa$ 的区域内要求 $v$ 可积。称序和只约束可辨识性，并未给出这些空间积分的上界。

== F.61　同一真空外部的两种尾项
#statement[#strong[定理 159（恒星外部收敛的分界）。] 对定理 156 的恒星，给定 $G > 0$ 与 $kappa gt.eq 0$。真空外部的固有体积标定有限，当且仅当 $kappa > 0$。]

#numberedeq("529")[$ v = frac(36 m_0^2, 5 r^6) \, #h(2em) J_kappa \( r \) = frac(r^2, 2 G q) (sqrt(kappa^2 + v) - kappa) . $]

#strong[证明。] 外部的迹为零。由（523）得到（529）。因 $1 \/ 2 lt.eq q lt.eq 1$，直接开方及有理化分别给出

#numberedeq("530")[$ J_0 \( r \) gt.eq frac(m_0, G r) \, #h(2em) 0 lt.eq J_kappa \( r \) lt.eq frac(36 m_0^2, 5 G kappa r^4) quad \( kappa > 0 \) . $]

从 $R$ 到无穷远，前一个比较积分对数发散，后一个收敛。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Infinity.lean#L56")[结论]只用了外部曲率，没有假设总量有限。

取 $m_0 = 1 \/ 4$，$kappa = 1$，$G = R = 1$。由（530）得整个外部读数至多为 $3 \/ 20$。但由定理 157，哪怕外部读数为零，也无法复现球面质量。
]

#pagebreak()

// F.62　恒星上的两项独立检验
#sheet(12.7pt,10.3pt,14.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.62　恒星上的两项独立检验
]
#graphic("figures/intrinsic-star.svg")[图 34　左图用半径内的球面质量作基准，比较固有体积累积值与有符号球壳积分。右图为同一真空外部的单位半径代价，两个坐标均为对数刻度。]

图 34 取定理 157 的数值。左图中 $r = R$ 处的竖直差额在物质内部就已确定。右图中正偏置只改变小信号的响应。增加探测范围会放大两种标定的差异。

#strong[怎样否证一个方案。] 若要求每个外部球面均读出同一质量，就能通过检验（520）排除任意多算的真空贡献。若另要求各个方向的潮汐曲率都以正权进入总体积积分，真空中的非零截面就会产生额外的量。同一组原始信号足以对这两项要求作出相反的实验判定。

== F.63　无净流仍可得到无穷或零
#statement[#strong[定理 160（乘积空间与平直空间）。] 设静态空间为 $bb(R) times S^2 \( R \)$，$R > 0$，时空度规为 $- d t^2 + d z^2 + R^2 d Omega^2$。在每一固定时刻，任意通过体积检验的扫描均给出无穷大。静态平直三环面的同一标定则恒为零。]

#numberedeq("531")[$ cal(G) = R^(- 2) "diag" \( 1 \, - 1 \, 0 \, 0 \) \, #h(2em) H = 0 \, #h(2em) B = R^(- 2) "diag" \( 1 \, 0 \, 0 \) . $]

#strong[证明。] 在（514）中球半径恒定，平直二维因子的联络系数为零，只有球面截面保留。主能量条件成立，轴向压强等于负能量密度，任一横截面的能流为零。单位固有长度的读数为

#numberedeq("532")[$ lambda_kappa = 4 pi R^2 thin frac(R_kappa \( R^(- 2) \, 4 \/ \( 5 R^4 \) \), 8 pi G) > 0 . $]

沿直线积分即得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Cylinder.lean#L55")[发散]。平直静态空间的 $B$ 为零，直接代入即得第二项。两例都可保持同一非零参照。若把整个无外部输入的宇宙都视为孤立，这两例排除了由守恒单独保证有限和严格正的说法。
]

#pagebreak()

// F.64　扫描同一切片与改变切片
#sheet(12.7pt,10.3pt,14.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.64　扫描同一切片与改变切片
]
把（531）的轴改成周期 $2 pi$ 的圆，时空封闭于空间方向。现在改变时间标签并同时改变取样的事件。令

#numberedeq("533")[$ t = tau + 1 / 2 sin tau sin z \, #h(2em) u = partial_z t = 1 / 2 sin tau cos z . $]

#statement[#strong[定理 161（同一时空的两个有限读数）。] 这些图面光滑地覆盖时空，处处类空。尽管单位固有长度读数始终相同，每片完整扫描一次却给出]

#numberedeq("534")[$ E_kappa \( tau \) = lambda_kappa #h(-1em) integral_0^(2 pi) #h(-1em) sqrt(1 - u^2) thin d z \, quad 0 < E_kappa \( pi \/ 2 \) lt.eq 15 / 16 E_kappa \( 0 \) . $]

#strong[证明。] $\| u \| lt.eq 1 \/ 2$，$partial_tau t gt.eq 1 \/ 2$，且 $t - tau$ 有界，故每个轴坐标处时间映射#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Leaves.lean#L58")[一一且满]。新法向是平直因子内的洛伦兹变换。球面半径不变，只有轴向速率可能非零，其二阶子式全为零，故（532）不变。

用 $1 - u^2 lt.eq sqrt(1 - u^2) lt.eq 1 - u^2 \/ 2$ 和 $integral_0^(2 pi) cos^2 z thin d z = pi$ 积分即得。定理 123 比较同一几何切片上的取样。新叶片的轴向固有长度已变，所以（534）也不违反静态定理。

== F.65　封闭宇宙里十个球就足以否定精确相容性
取圆三球，写 $R = a sin alpha$，则 $q = cos alpha$、$U = u sin alpha$。由（516），任意中心的闭球都有同一目标值

#numberedeq("535")[$ M_0 = frac(a \( 1 + u^2 \), 2 G) > 0 \, #h(2em) M \( alpha \) = M_0 sin^3 alpha \, quad 0 < alpha lt.eq pi \/ 2 . $]

#statement[#strong[定理 162（十个闭球的可测检验）。] 若一个有限非负测度给下述十个球的读数与（535）的相对误差都不超过 $delta$，则 $delta gt.eq 5 \/ 59$。]

#strong[证明。] 将单位三球嵌在四维欧氏空间，坐标记为 $x_j$。以八个有符号坐标轴方向为中心，取 $plus.minus x_j gt.eq sqrt(5) \/ 3$。每个球的角半径正弦是 $2 \/ 3$。球两两不交，因为一个坐标的平方至少是 $5 \/ 9$ 就不可能有第二个这样的坐标。相反符号的同轴球也互斥。

再用一对相对的闭半球覆盖整体。无需假设赤道质量为零。将#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/EightCaps.lean#L80")[两侧界]相接即得

#numberedeq("536")[$ 8 \( 1 - delta \) \( 2 \/ 3 \)^3 M_0 lt.eq mu \( S^3 \) lt.eq 2 \( 1 + delta \) M_0 . $]

整理得到下界。只取这一组有限区域即可排除精确可加的正质量，即使允许各处权重不均匀。
]

#pagebreak()

// F.66　从四维体积构造角分布
#sheet(12.23pt,9.47pt,13.48pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.66　从四维体积构造角分布
]
为找出最小可能误差，把质量都除以 $M_0$，下文用 $mu$ 表示归一后的竞争测度。在实心四维单位球中按体积均匀取点 $w$，将方向 $w \/ norm(w)$ 的分布记为 $sigma$。原点可以任意赋值。

#statement[#strong[定理 163（每个中心的闭球体积分数）。] 记 $C \( x \, alpha \) = { y : x dot.op y gt.eq cos alpha }$。对任一单位向量 $x$ 和（535）内的角半径，]

#numberedeq("537")[$ sigma \( C \( x \, alpha \) \) = F \( alpha \) = frac(alpha - sin alpha cos alpha, pi) . $]

#strong[证明。] 正交反射保持体积，故可将中心移到第一坐标轴。按该坐标 $s$ 切分，约去三维单位球体积。全域的截面积分为 $3 pi \/ 8$。锥体的截面先由锥壁决定，之后由球壁决定，故分子为

#numberedeq("538")[$ integral_0^(cos alpha) #h(-1em) \( s tan alpha \)^3 thin d s + integral_(cos alpha)^1 \( 1 - s^2 \)^(3 \/ 2) thin d s = 3 / 4 integral_0^alpha sin^2 t thin d t . $]

半球处首项取零。第二项令 $s = cos t$，分部积分消掉首项，除以分母即得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Sky.lean#L39")[公式]。这里的参考测度来自实际欧氏体积。

== F.67　遍历所有球心，允许任意质量分布
#statement[#strong[定理 164（任意有限竞争者的必要条件）。] 设 $mu$ 为任意有限非负博雷尔测度。若所有中心和（535）内的所有半径均满足]

#numberedeq("539")[$ lr(|frac(mu \( C \( x \, alpha \) \), sin^3 alpha) - 1|) lt.eq delta . $]

则总质量 $W = mu \( S^3 \)$ 必须满足

#numberedeq("540")[$ frac(3 pi, 2) \( 1 - delta \) lt.eq W lt.eq 2 \( 1 + delta \) . $]

#strong[证明。] 对球心按 $sigma$ 积分。关联集闭，指示函数有界，两测度有限，故可交换积分顺序。由 $x dot.op y = y dot.op x$ 和（537），

#numberedeq("541")[$ integral mu \( C \( x \, alpha \) \) thin d sigma \( x \) = W F \( alpha \) . $]

取半球即得上界。为取小角极限，在 $\[ 0 \, alpha \]$ 上用 $cos alpha lt.eq cos t lt.eq 1$ 夹住含 $sin^2 t$ 的积分，得到

#numberedeq("542")[$ cos alpha thin F \( alpha \) lt.eq frac(2, 3 pi) sin^3 alpha lt.eq F \( alpha \) . $]

令角半径趋零即得下界。推导没有对 $mu$ 使用均匀性或密度假设。
]

#pagebreak()

// F.68　最小的最坏误差
#sheet(12.7pt,10.3pt,14.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.68　最小的最坏误差
]
#statement[#strong[定理 165（精确极小极大值）。] 在所有有限非负博雷尔测度中，（539）的最小容差与一个达到它的分布为]

#numberedeq("543")[$ delta_(*) = frac(3 pi - 4, 3 pi + 4) \, #h(2em) mu_(*) = W_(*) sigma \, #h(2em) W_(*) = frac(12 pi, 3 pi + 4) . $]

#strong[证明。] （540）的区间非空要求 $delta gt.eq delta_(*)$，等号时两个端点都等于 $W_(*)$。为证明可达，还需排除中间半径产生更大的误差。

#numberedeq("544")[$ frac(2, 3 pi) lt.eq frac(F \( alpha \), sin^3 alpha) lt.eq 1 / 2 . $]

下界见（542）。上界令 $g \( alpha \) = 1 / 2 sin^3 alpha - F \( alpha \)$。它在两端为零，导数为 $sin^2 alpha \( 3 cos alpha \/ 2 - 2 \/ pi \)$，括号先正后负，故 $g gt.eq 0$。将（544）乘以 $W_(*)$，两端分别成为 $1 - delta_(*)$ 和 $1 + delta_(*)$，即得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Sky.lean#L60")[所需极值]。

这里的最优性依赖指定的实验。若改为绝对误差，只测有限个半径，或允许随球心改变权重，就会得到别的优化问题。

== F.69　为什么奇异分布也不能改善结果
#statement[#strong[定理 166（最优解的唯一性与稳定性）。] 设（539）成立，$delta lt.eq 1$。记 $c_delta = 3 pi \( 1 - delta \) \/ 2$。则每个博雷尔集 $A$ 都满足]

#numberedeq("545")[$ 0 lt.eq mu \( A \) - c_delta sigma \( A \) lt.eq frac(3 pi + 4, 2) \( delta - delta_(*) \) . $]

#strong[证明。] 取开集 $U$ 及其中任一紧集 $K$。充分小的球以 $K$ 中任一点为中心都落在 $U$ 内。将 $mu$ 限制到 $U$，用（541）作平均，再只保留这些中心，得到

#numberedeq("546")[$ mu \( U \) F \( alpha \) gt.eq sigma \( K \) \( 1 - delta \) sin^3 alpha . $]

用（542）令半径趋零，得到 $mu \( U \) gt.eq c_delta sigma \( K \)$。紧度量空间上的有限博雷尔测度正规，先对内紧集取上确界，再对外开集取下确界，得到（545）左侧。

对补集用下界，再由（540）控制全空间，即得右侧。特别是 $delta = delta_(*)$ 时余量处处为零，且 $c_delta = W_(*)$，所以#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Rigidity.lean#L86")[最优测度唯一]。证明允许竞争者含有原子或奇异部分。
]

#pagebreak()

// F.70　三种标定在闭合宇宙中如何分离
#sheet(12.7pt,10.3pt,14.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.70　三种标定在闭合宇宙中如何分离
]
#graphic("figures/intrinsic-caps.svg")[图 35　给定圆三球上，不同分布总量对应的有符号相对误差。左端表示小球极限，右端为半球。最优标定的两端误差等大反号。]

#strong[局部密度。] （462）给出 $W = 3 pi \/ 2$，小球误差趋零，半球误差为 $3 pi \/ 4 - 1$。#strong[半球匹配。] 令 $W = 2$ 则半球精确，小球的有符号相对误差趋于 $4 \/ \( 3 pi \) - 1$。#strong[最坏误差最小。] 定理 165 给出第三条曲线。

三种标定的分布都与 $sigma$ 成正比，随时间的总量均正比于 $a \( 1 + u^2 \)$。在全部方向尺度静止时，它们全都守恒，绝对数值却不同。这是用同一个封闭宇宙检验“守恒能否选出唯一能量”的直接办法。

== F.71　同一点的非线性数据够用吗？
定理 157 的障碍针对局部可加标定。现在改变实验，只用真空区内的一小片邻域去估计同一个球对称质量。先问能否把邻域缩成单点，只留下 $C \, H$ 的值。

#statement[#strong[定理 167（静态外部的精确简并）。] 取 $G = 1$。即使预先知道恒星为定理 156 的常密度解，也不存在仅依赖单点两个张量就能在每个真空外部读出恒星质量的函数。]

#numberedeq("547")[$ \( c_1 \, R_1 \, r_1 \) & = \( 1 \/ 8 \, 1 \, 2 \) \, & M_1 & = 1 \/ 16 \,\ \( c_2 \, R_2 \, r_2 \) & = \( 1 \/ 8 \, 2 \, 4 \) \, & M_2 & = 1 \/ 2 . $]

#strong[证明。] 两颗星的紧致度分别为 $1 \/ 8$ 与 $1 \/ 2$。在指定真空点，两个正交标架都以径向为第一轴。由（523）直接得到

#numberedeq("548")[$ H_1 = H_2 = 0 \, quad C_1 = C_2 = 1 / 128 "diag" \( 2 \, - 1 \, - 1 \) . $]

因此用相同参照、同一设置进行任意次（405）或（438）的试验都给出相同数据。相同输入无法产生这两个不同质量，#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Twins.lean#L42")[矛盾]。这没有排除另外测量面积、径向距离或场的导数。
]

#pagebreak()

// F.72　用邻近的称序读数恢复面积半径
#sheet(12.7pt,10.3pt,14.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.72　用邻近的称序读数恢复面积半径
]
设在受测球面处，$cal(G)$ 在法向二维平面上的四个分量为零。里奇平坦是充分条件。使用对称轨道规定的角向平面，令 $P$ 为其有符号截面曲率。记 $p_t = T P$、$p_x = X P$。在本节中 $R$ 指当地的面积半径。

#statement[#strong[定理 168（三个数给出的球对称质量）。] 当 $P eq.not 0$ 时，以下读数恢复半径与质量，在法向平面内任意洛伦兹推动及径向反向下不变。]

#numberedeq("549")[$ D = P + frac(p_x^2 - p_t^2, 9 P^2) \, #h(2em) R = D^(- 1 \/ 2) \, #h(2em) M = frac(P, 2 G D^(3 \/ 2)) . $]

#strong[证明。] 由（512）有 $W = - P \/ 2$，$v = 9 P^2 \/ 5$。代入（514）的其余分量并对角向曲率求导，得

#numberedeq("550")[$ p_t = - 3 u P \, #h(2em) p_x = - 3 b P \, #h(2em) D = P + b^2 - u^2 = R^(- 2) . $]

故（516）给出质量。导数的有符号平方差在标架变换下不变。在 $P = 0$ 处直接输出零质量，不能用（549）推断半径。这里没有预设静态，也没有先假定任何质量导数为零。

== F.73　从称序参照到三个测量数
#strong[实验安排。] 在受测点沿 $T$ 与 $X$ 各取一条局部测线。用固有时或固有径距作各线在该点的参数。两线在参数零处相交，附近用于测量的事件无需同属真空。每次由（401）、（407）及独立测得的角向内禀截面恢复 $P$。差分的是解码后的截面。

#statement[#strong[定理 169（局部测线的导数读出）。] 令 $hat(P)_gamma \( s \)$ 为一条测线上每点的解码值，参照来自同一对可分辨制备。假设称序和保持该正参照，各标架量在交点可微，沿两线的导数分别符合两个标架方向。则]

#numberedeq("551")[$ hat(P)_T \( 0 \) = P \, #h(2em) hat(P)'_T \( 0 \) = p_t \, #h(2em) hat(P)'_X \( 0 \) = p_x . $]

#strong[证明。] 由定理 108，测线上每点的恢复恒等式成立，故原始增益自身无需可微。在任一测线上写 $R' = a R$，对（512）求导得

#numberedeq("552")[$ hat(P)'_gamma = - 2 a \/ R^2 + 2 u u' - 2 b b' . $]

两次取 $a = u \, b$，即得（551）。在定理 168 的条件下代入（549），#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Sounding.lean#L93")[输出正是球面质量]。局部曲率不变量测质量已有研究 \[50\]。本节检验的是从这些称序实验取得所需不变量的步骤。
]

#pagebreak()

// F.74　真空区域中任意测线上的守恒
#sheet(12.7pt,10.3pt,14.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.74　真空区域中任意测线上的守恒
]
#statement[#strong[定理 170（贯穿切片的质量恒等式）。] 在球对称区域中，假设每个受测事件都满足定理 168 的法向场条件。任意两个事件可由下述一条测线连接。则它们的（549）读数相同，零截面按定理 168 处理。]

在连通开参数区间上，路径的法向分量为 $A T + B X$。这里 $A \, B$ 是实系数，与前面的张量记号无关。角向分量不改变各标量。只要求三个原始几何量满足

#numberedeq("553")[$ R' = \( A u + B b \) R \, #h(2em) u' = A T u + B X u \, #h(2em) b' = A T b + B X b . $]

#strong[证明。] 由（552）按方向线性分解，再用（550），有 $P' = - 3 \( A u + B b \) P$，包括零截面。乘积求导给出

#numberedeq("554")[$ frac(d, d s) frac(R^3 P, 2 G) = frac(R^3, 2 G) #scale(x: 120%, y: 120%)[\(] 3 \( A u + B b \) P + P' #scale(x: 120%, y: 120%)[\)] = 0 . $]

中值定理给出#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/VacuumPath.lean#L70")[任意两点间的结论]。推导中不曾除以径向速度、时间速度或梯度的洛伦兹范数。因此在零梯度或零模梯度处仍适用。若物质穿过区域，应检查（517）中的源项。

== F.75　连扫描权重也无需预先约定的情形
#statement[#strong[定理 171（区域内任意概率扫描的引力质量）。] 在定理 111 的装置条件下，外加项为零，取一对可区分的历史制备。考虑定理 170 的区域。在每个选定事件实施定理 169 的测量。令 $y$ 为访问标签，$nu$ 为任一概率测度，$hat(M) \( y \)$ 为当地读数。给任一参考球 $x$ 配备通过（515）测试的比较仪，则]

#numberedeq("555")[$ integral hat(M) \( y \) thin d nu \( y \) = f_(R \( x \)) \( P \( x \) \) = frac(R \( x \)^3 P \( x \), 2 G) . $]

#strong[证明。] 定理 111 给出历史态可辨识性。定理 125 的参照步骤使每条测线都使用同一个 $i > 0$，允许各次测量处于不同时刻。由（551）和定理 168，报告是当地球面质量。由定理 170，整个被积函数等于同一常数。概率积分保留常数。最后应用定理 152，即得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/VacuumScan.lean#L71")[完整链条]。

与（450）的体积累加不同，这里每一次都在估计同一个量。集中在单个事件的分布也成立，但该事件的测量仍需邻域。在定理 156 的外部，式（555）恢复整颗星的引力质量。一般封闭宇宙可能没有这样的真空区域。
]

#pagebreak()

// F.76　用恢复的半径选择参考曲率
#sheet(12.7pt,10.3pt,14.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.76　用恢复的半径选择参考曲率
]
定理 122 与定理 159 留下一个问题。能否不引入固定的外部长尺，同时控制恒星远处的体积积分？在这个真空外部，答案是肯定的。仍由（549）的三个测量数设置仪器。

#statement[#strong[定理 172（局部变偏置的缩放与可积性）。] 固定无量纲的 $d > 0$，令 $kappa = d D$。样品相似缩放时偏置自动按曲率缩放。对定理 156 的外部，偏置等于 $d \/ r^2$ 且]

#numberedeq("556")[$ 0 lt.eq J_(d \/ r^2) \( r \) lt.eq frac(36 m_0^2, 5 G d thin r^2) \, #h(2em) integral_R^oo J_(d \/ r^2) \( r \) thin d r < oo . $]

#strong[证明。] 若长度缩小为原来的 $1 \/ b$，$b > 0$，则由（549）

#numberedeq("557")[$ D \( b^2 P \, b^3 p_t \, b^3 p_x \) = b^2 D \( P \, p_t \, p_x \) . $]

由（444）即得响应的缩放律。将每个半径点的偏置代入（530），以可积函数比较，得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Adaptive.lean#L63")[式（556）]。此法允许参考曲率随位置变化，因而不在定理 122 的固定偏置假设内。

无量纲因子仍待选择。得到的是这类外部的收敛方案，定理 157 的内部差额不受影响。

== F.77　三个数的精确性与稳定性
#statement[#strong[定理 173（任意小的绝对噪声允许无界质量）。] 给三个量 $P \, p_t \, p_x$ 各自规定正的绝对误差。若没有独立的距离或质量范围，读到三个零仍允许任意大的恒星质量。对任何实值估计函数，其最坏绝对误差无界。]

#strong[证明。] 固定数值单位后，取不超过三个容差的 $epsilon > 0$。令 $G = 1$，恒星表面半径为 $R$，取 $c = 1 \/ \( 2 R^2 \)$，在 $r = 2 R$ 测量。紧致度恒为二分之一。由（523）与（550）

#numberedeq("558")[$ M = R \/ 4 \, #h(2em) P = frac(1, 16 R^2) \, #h(2em) p_t = 0 \, #h(2em) p_x = - frac(3 q, 32 R^3) . $]

对任意目标下界 $L$，选 $R > max \( 1 \, 4 L \, 1 \/ epsilon \)$。由于 $0 < q lt.eq 1$，全部信号绝对值均小于容差，真实质量却大于 $L$。再令下界超过估计器在零报告的读数加任意给定误差，即得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Distant.lean#L83")[结论]。

这一族没有奇异中心，测线到表面的距离随恒星一起扩大。固定一颗星、固定一段观测区间是不同的问题。
]

#pagebreak()

// F.78　有独立误差区间时的最优报告
#sheet(12.7pt,10.3pt,14.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.78　有独立误差区间时的最优报告
]
换用另一种仪器规格。仪器给出 $P in \[ p_(-) \, p_(+) \]$ 和 $D in \[ d_(-) \, d_(+) \]$ 两个闭区间，仅知道 $0 < p_(-) lt.eq p_(+)$ 和 $2 p_(+) lt.eq d_(-) lt.eq d_(+)$。这里已对（549）中的组合进行标定。该规格不能从定理 173 的绝对容差直接得到。

#statement[#strong[定理 174（正规恒星上精确可达的误差带）。] 若仪器只报告上述两个区间，在定理 156 这类恒星的真空外部，最小的质量包围区间为]

#numberedeq("559")[$ M_(-) = frac(p_(-), 2 G d_(+)^(3 \/ 2)) \, #h(2em) M_(+) = frac(p_(+), 2 G d_(-)^(3 \/ 2)) . $]

#strong[证明。] 式（549）给出单调性。还须证明角点在物理上可达。对矩形内任意一对 $P \, D$，选取观测半径、恒星半径与密度参数

#numberedeq("560")[$ r = D^(- 1 \/ 2) \, #h(2em) R = 2 r \/ 3 \, #h(2em) c = 27 P \/ 8 . $]

因 $c R^2 = 3 P \/ \( 2 D \) lt.eq 3 \/ 4$，恒星正规。由（523）得角向截面正是 $P$。故两端点都#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/PriceBand.lean#L35")[可达]。区间中点是绝对误差下唯一的最优估计，最坏误差是半宽。任一其他估计到较远端的距离更大。

== F.79　实验精度与引力标定的选择
#graphic("figures/intrinsic-probes.svg")[图 36　左图为定理 173 的恒星族，半径增加时质量升高、角向曲率和梯度降低。右图为定理 174 的独立报告区间，矩形内每点可由正规恒星实现。]

取 $G = 1$，$P in \[ 0.08 \, 0.12 \]$，$D in \[ 0.25 \, 1 \]$。由（559）可得 $M in \[ 0.04 \, 0.48 \]$，中点为 $0.26$，最坏误差为 $0.22$。把两个通道各自的中点代入（549）得到约 $0.1012$，其最坏误差约为 $0.3788$。

#strong[复核要点。] 图中质量和截面以固定单位表示。复算时可先从两个角点按（560）生成恒星，再将测得的角向截面和导数代回（549）。这样能分别检验模型实现与接收端运算，避免把一个计算结果同时当作输入和检验标准。
]

#pagebreak()

// F.80　从物质中心积分到无穷远
#sheet(12.7pt,10.3pt,14.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.80　从物质中心积分到无穷远
]
下面把定理 154 的有限壳实验与定理 171 的真空读数接起来。取球对称度规（511），用 $xi in \( 0 \, oo \)$ 标记球面。径向间距是 $A thin d xi$，固有钟速是 $N$，二者均正。写 $j$ 为（512）至（514）用到的局部标架数据。允许切片随时间改变。

#statement[#strong[定理 175（实际标记坐标中的双向导数）。] 以 $u = T log R$、$b = X log R$ 记角向速率与径向对数导数。令 $cal(M) = R^3 P \/ \( 2 G \)$。只要原始量的一阶导数符合两个标架方向的运动学关系，就有]

#numberedeq("561")[$ partial_xi cal(M) & = frac(A R^3, 2 G) \( b cal(G)_(T T) - u cal(G)_(X T) \) = : J \,\ partial_t cal(M) & = frac(N R^3, 2 G) \( b cal(G)_(T X) - u cal(G)_(X X) \) . $]

#strong[证明。] 用 $partial_xi R = A b R$、$partial_t R = N u R$，对 $u \, b$ 也按相应标架微分，再用（514）代换。得到（517）的带权形式。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/LogShell.lean#L50")[径向证明]与#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/LogShell.lean#L62")[时间证明]均保留混合分量。

这里先从角向标定引出 $cal(M)$。下面的整体仪器将直接累加局部的 $J$，无需输入任一球面的质量。

== F.81　怎样测量一层的贡献
#statement[#strong[定理 176（两次偏置与局部动量修正）。] 令 $D_plus.minus = i \/ S_(plus.minus 1) - 1$ 为（438）两路的读数，参照正且保持。再用空间邻域测得的 $X u$。则层源项可用下式独立读出]

#numberedeq("562")[$ J = frac(A R^3, 2 G) [b thin frac(D_(+) - D_(-), 4) + 2 u \( X u + b u - h b \)] . $]

假设 $b gt.eq 0$、$cal(G)_(T T) gt.eq 0$，并逐点通过下列两项检验之一，则 $J gt.eq 0$。

#numberedeq("563")[$ cal(G)_(X T) = 0 quad upright("or") quad (\| u \| lt.eq b \, quad \| cal(G)_(X T) \| lt.eq cal(G)_(T T)) . $]

#strong[证明。] 由（438）恢复有符号迹，用（514）的混合分量代入（561）即得（562）。第二分支有 $u cal(G)_(X T) lt.eq \| u \| thin \| cal(G)_(X T) \| lt.eq b cal(G)_(T T)$。第一分支无需假设球面未受困，读数化为

#numberedeq("564")[$ J = 4 pi A R^2 \( X R \) thin frac(cal(G)_(T T), 8 pi G) . $]

权重来自球面质量的微分。它正好消除了（524）中恒星内部的多算。这里的符号结论依赖局部源条件，无法由孤立二字代替。
]

#pagebreak()

// F.82　不将空间收敛写成前提
#sheet(12.7pt,10.3pt,14.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.82　不将空间收敛写成前提
]
把正规中心所需的极限直接写在标尺上。约定 $R \( 0 \) = 0$，并要求

#numberedeq("565")[$ R arrow.r 0 \, #h(2em) R u arrow.r 0 \, #h(2em) R b arrow.r 1 quad \( xi arrow.b 0 \) . $]

#statement[#strong[定理 177（非紧切片上有限且可测的引力总质量）。] 假设定理 175 的径向条件及（563）的全部符号要求。在某个有限标记 $L > 0$ 以外，法向平面内的爱因斯坦张量为零。若（565）成立，则 $J$ 在整个正半轴可积。对任一 $x > L$ 及通过（515）检验的仪器，]

#numberedeq("566")[$ E_(upright(s p h)) = integral_0^oo J \( xi \) thin d xi = cal(M) \( x \) = f_(R \( x \)) \( P \( x \) \) < oo . $]

#strong[证明。] 由（516）及（565）质量在中心连续趋零。在外部，（561）右端为零，中值定理给出 $cal(M)$ 恒为 $cal(M) \( x \)$。故在无穷远有已知的有限极限。内部导数非负。应用非负导数的反常积分基本定理，得到#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Layer.lean#L136")[可积性]与#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Layer.lean#L142")[等式]。

未假设渐近平直、场在边界取零或积分有界。要求物质源的法向分量局限于有限标记内，是这条定理的实质性适用条件。

== F.83　严格正性和扫描顺序
#statement[#strong[定理 178（正质量的局部充要条件）。] 定理 177 的条件下，整个正半轴上有]

#numberedeq("567")[$ 0 lt.eq cal(M) \( xi \) & lt.eq E_(upright(s p h)) \,\ E_(upright(s p h)) > 0 & med arrow.l.r.double med exists thin xi > 0 \, quad J \( xi \) > 0 . $]

#strong[证明。] 由非负导数和中心极限，球面质量单调不减，外部恒定。总量为零就迫使整条曲线为零，导数也处处为零。反向若没有正层，所有层的积分都为零。这个证明没有把一个孤立正点当作正测度集合。

#strong[扫描。] 层读数已含全部体积与方向权重。用 $lambda$ 表示正半轴上的勒贝格测度，$z$ 为访问映射，$nu$ 为扫描权重。对每个可测标签集做（445）的检验，并使用（446）的汇总器。若原始层信号可测，且 $i$ 为守恒的正参照，

#numberedeq("568")[$ z_(*) nu = lambda quad arrow.r.double quad D_nu \( \( hat(J)_i \)_(+) compose z \) = E_(upright(s p h)) < oo . $]

这里 $hat(J)_i$ 用（562）计算。由非负性截断不改变有效层。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ScanMass.lean#L66")[扫描定理]同时检查扩展实数读数有限，避免把无穷大转成实数时误取零。
]

#pagebreak()

// F.84　物质外缘随时间改变时的守恒
#sheet(12.7pt,10.3pt,14.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.84　物质外缘随时间改变时的守恒
]
#statement[#strong[定理 179（无须固定同一外层的时间守恒）。] 在连通开时间区间内，每一时刻满足定理 175 至 177 的几何和源条件。要求对每个时刻 $t$，存在邻域 $U_t$ 及有限标记 $L_t > 0$，使下式成立]

#numberedeq("569")[$ cal(G)_(a b) \( s \, xi \) = 0 #h(2em) \( s in U_t \, med xi > L_t \, med a \, b in { T \, X } \) . $]

则 $E_(upright(s p h))$ 在整个区间内严格守恒。对内部各方向的膨胀率没有要求为零。

#strong[证明。] 在该邻域中任取一个固定的 $x > L_t$。对每个 $s in U_t$，定理 177 都给出 $E_(upright(s p h)) \( s \) = cal(M) \( s \, x \)$。这是由径向方程得到的等式。另一方面，（561）的时间方程给出

#numberedeq("570")[$ E'_(upright(s p h)) \( t \) = partial_t cal(M) \( t \, x \) = frac(N R^3, 2 G) \( b cal(G)_(T X) - u cal(G)_(X X) \) \( t \, x \) = 0 . $]

邻域可随时刻而异。由中值定理，#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/SourceMotion.lean#L66")[总量在全区间相同]。外缘本身无需可微，内部压强也无需为零。整个证明未指定类时基灵矢量，也未选择无穷远的时间单位。

== F.85　称序实验与物质总质量的连接
#statement[#strong[定理 180（有物质的全过程）。] 在定理 179 的区域及可测性条件下，装置满足定理 111 的内部响应与生成条件，外部端口为零。选一对可辨识的历史制备。在一个时刻把实测的称序和存为 $i$。以后每一时刻都可以用它操作（562），任选通过检验的扫描。所有报告严格相同、有限，并与当时任一物质范围以外的弱源标定相合。若某时刻某层严格为正，则都严格为正。]

#numberedeq("571")[$ D_(nu_t) \( \( hat(J)_(i \, t) \)_(+) compose z_t \) = E_(upright(s p h)) \( t \) = E_(upright(s p h)) \( s \) = f_(R \( s \, x \)) \( P \( s \, x \) \) . $]

#strong[证明。] 由定理 111 得到切片辨识，定理 125 的参照步骤保证 $i > 0$ 且可跨时刻、跨层和跨设置复用。左端到第二项用定理 176 及（568）。第二项到第三项用定理 179，末项用定理 177。正性由定理 178。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Whole.lean#L57")[这一链条]把全部条件放在同一条形式命题内。

这里的整体包含可由外部曲率测到的引力效应。无中心、无外层或者处处充满物质的情形，需要另外的标准。
]

#pagebreak()

// F.86　一个外部对称读数就够了
#sheet(12.7pt,10.3pt,14.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.86　一个外部对称读数就够了
]
在定理 180 的物质范围以外，选定任意球面。接收者只知道 $G$、面积半径 $R$ 和存下的称序和 $i$。发送者对当地 $C \, H$ 使用式（437）中 $a = 0$ 的设置，仅发送 $S$。

#statement[#strong[定理 181（单增益总质量公式）。] 若 $t$ 为测量时刻，$s$ 为同一区间内任意时刻，则]

#numberedeq("572")[$ E_(upright(s p h)) \( s \) = frac(R \( t \, x \)^3, 2 G) sqrt(5 / 9 (frac(i, S \( t \, x \)) - 1)) . $]

#strong[证明。] 由定理 168，外部的迹为零，$v = 9 P^2 \/ 5$。由（438）立即得到

#numberedeq("573")[$ i \/ S - 1 = 9 / 5 P^2 \, #h(2em) frac(R^3, 2 G) sqrt(5 / 9 \( i \/ S - 1 \)) = \| cal(M) \| . $]

单独看真空点只能确定绝对值。由正规中心和允许的物质源，定理 178 给出非负号。再由定理 177、179 即得#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/GainMass.lean#L65")[式（572）]。无须估计梯度，也无须把全部历史标签发给接收者。

（549）用导数替代半径。（572）用实测半径替代导数。两者都遵守定理 167 的信息限制。

== F.87　称序和在这条公式中是否必要
#statement[#strong[定理 182（参照使用的精确判据）。] 保留定理 177 的物理条件，暂不假设称序守恒。任取当时给出正和 $I_t = S + O$ 的实验。在任一外部球面，$S > 0$，且有]

#numberedeq("574")[$ R^6 O / S = 36 / 5 thin G^2 E_(upright(s p h))^2 . $]

若仅传输 $S$，并用旧参照 $i$ 代替当时的和，则出现以下精确余项

#numberedeq("575")[$ R^6 \( i \/ S - 1 \) - 36 / 5 G^2 E_(upright(s p h))^2 = R^6 / S \( i - I_t \) . $]

#strong[证明。] 由（405），$S$ 为正，且 $O \/ S = I_t \/ S - 1$。在（573）用当时的参照，再用（566），得到（574）。相减即得（575）。因 $R \, S$ 严格为正，左端为零#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/RatioLaw.lean#L63")[当且仅当] $i = I_t$。

这个区别排除了一个循环。守恒允许丢掉一个当前读数。若两项同时测量，比例已经消掉了共同参照。跨时刻的物理质量相等由场方程与外部条件保证。用同一个数去定义两种守恒将失去（575）的反向检验能力。
]

#pagebreak()

// F.88　一颗持续膨胀的尘埃球
#sheet(12.7pt,10.3pt,14.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.88　一颗持续膨胀的尘埃球
]
用勒梅特、托尔曼与邦迪的球对称尘埃模型 \[51--53\] 做一次从头到尾的检验。取 $t > 0$、$xi > 0$，钟速为一，角向长度为面积半径 $R$。选取下列无量纲化的初始轮廓

#numberedeq("576")[$ F \( xi \) = cases(delim: "{", xi - 2 / 3 xi^3 + 1 / 5 xi^5 & 0 lt.eq xi lt.eq 1 \,, 8 \/ 15 & xi > 1 .) $]

#statement[#strong[定理 183（非紧的正规空间）。] 下列几何满足（565），每张正时刻切片的 $R$ 严格递增至无穷，径向间距 $A > 0$，球壳不相交。]

#numberedeq("577")[$ w & = \( t + xi^2 \)^(1 \/ 3) \, & u & = frac(2, 3 \( t + xi^2 \)) \,\ R & = F w^2 \, & A & = F' w^2 + 2 xi R u . $]

#strong[证明。] 内部 $F' = \( 1 - xi^2 \)^2$。在界面上前两阶导数都接零。故 $F > 0$，$F' gt.eq 0$。直接微分得 $partial_xi R = A > 0$、$partial_t R = u R$。中心处 $R$、$u R$ 趋零，$X R = 1$。外部 $F$ 恒为正数，故#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustSignal.lean#L22")[半径无界]。每片用 $R$ 作径向坐标就是欧氏三维空间。

== F.89　时间变化和强剪切同时存在
由（577），径向和角向的对数变化率一般不同。记 $h = dot(A) \/ A$，$b = 1 \/ R$。点表示对同动标记的固有时求导，撇号表示对标记求导。

#numberedeq("578")[$ u' = - 3 xi u^2 \, #h(2em) h = u - frac(3 xi R u^2, A) \, #h(2em) X u = \( h - u \) b \, #h(2em) X b = - b^2 . $]

#statement[#strong[定理 184（曲率完全来自方向速率的乘积）。] 对任一正时间、正半径，有]

#numberedeq("579")[$ dot(u) & = - 3 u^2 \/ 2 \, & dot(h) & = u^2 \/ 2 - h u - h^2 \, & dot(b) & = - u b \,\ C & = 0 \, & H & = "diag" \( h \, u \, u \) \, & B & = "diag" \( u^2 \, h u \, h u \) . $]

#strong[证明。] 先微分 $w^3 = t + xi^2$。由（577）知 $dot(A) = u A - 3 xi R u^2$，代入 $X u = u' \/ A$ 得（578）。求 $h$ 的导数时，用已知的 $dot(A) \, dot(u) \, dot(R)$ 消去导数。于是（512）中 $P = u^2$、$W = h u$，两个动量分量均为零。由（576）的二阶拼接，径向速率在界面也可微。

外部 $h = - u \/ 2$。角向在伸长，径向在缩短，体积对数变化率为 $3 u \/ 2 > 0$。单独使用各向平均速率会丢掉这些乘积。
]

#pagebreak()

// F.90　核对全部场方程
#sheet(12.7pt,10.3pt,14.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.90　核对全部场方程
]
#statement[#strong[定理 185（压力为零的引力源）。] 在上述时空中，取 $Lambda = 0$。爱因斯坦张量在正交标架中恰为]

#numberedeq("580")[$ cal(G) = "diag" \( 8 pi G rho \, 0 \, 0 \, 0 \) \, #h(2em) 8 pi G rho = u^2 + 2 h u = frac(3 u^2 F' w^2, A) . $]

#strong[证明。] 把（578）及（579）代入（514）。径向时间截面给出 $dot(h) + h^2 = u^2 \/ 2 - h u$，时间与球面混合的截面给出 $dot(u) + u^2 = - u^2 \/ 2$。它们和 $W$ 的和为零。径向压力项也由 $- 2 \( dot(u) + u^2 \) - P = 0$ 消去。最后由 $A \( h - u \) = - 3 xi R u^2$ 即得（580）。

在 $0 < xi < 1$ 密度严格为正，在 $xi gt.eq 1$ 为零。外部 $P = u^2 > 0$，引力曲率并没有消失。通过坐标变换 $d R = A thin d xi + u R thin d t$，时空度规变成

#numberedeq("581")[$ d s^2 = - d t^2 + \( d R - u R thin d t \)^2 + R^2 d Omega^2 . $]

因 $R$ 关于标记二阶连续可微且 $A > 0$，局部反函数在界面也二阶连续可微。这一步解释了同动坐标中 $A$ 的高阶径向正则性为何不妨碍用上述标架核对场方程。

== F.91　整个非紧切片上的质量
#statement[#strong[定理 186（尘埃球的全域读数）。] 在定理 180 的实验条件下，取上述解。任取 $G > 0$，任取正时刻，任取通过体积检验的重新标记和满足条件的读出单元。报告有限、严格为正，且]

#numberedeq("582")[$ cal(M) \( t \, xi \) = frac(R^3 u^2, 2 G) = frac(2 F \( xi \)^3, 9 G) \, #h(2em) E_(upright(s p h)) \( t \) = frac(1024, 30375 G) . $]

#strong[证明。] 由 $X R = 1$ 及（577）先得第一式。再用（580）把（561）中的层信号化为

#numberedeq("583")[$ J = frac(A R^2, 2 G) \( u^2 + 2 h u \) = frac(2 F^2 F', 3 G) = partial_xi cal(M) . $]

该函数可测，在 $xi > 1$ 消失。由（576）从中心积分到任意外部球面，得到（582）的第二式。由定理 180，实际的#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustEvery.lean#L51")[全域读出]也等于该数。有限性来自求解后得到的支集。此处没有对测量积分人为设置外壁。

取整个正时间轴，任意固定 $xi > 1$ 都在真空中，故同一外层可作每个时刻的见证。无需对过去或未来的时空作平移。

#strong[联合算例。] 两个正交量子态给出二分之一的参照。标记为二时，从时刻四到六十，面积半径变为四倍，收益比降为原来的 1/4096。两组接收值都等于（582）。装置不反作用于度规。#link("https://github.com/beiyu252/papers/blob/c5795b8d78affe399bc4001d60ac17d00e78d722/symmetry-order/verification/LABORATORY.md")[量子参照与尘埃球] · #link("https://github.com/beiyu252/papers/blob/c5795b8d78affe399bc4001d60ac17d00e78d722/symmetry-order/verification/Laboratory.lean")[24 个 Lean 命题] · #link("https://github.com/beiyu252/papers/blob/c5795b8d78affe399bc4001d60ac17d00e78d722/symmetry-order/verification/LABORATORY.txt")[运行记录]
]

#pagebreak()

// F.92　总质量不变时两项信息如何交换
#sheet(12.7pt,10.3pt,14.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.92　总质量不变时两项信息如何交换
]
#statement[#strong[定理 187（严格单调的两项收益）。] 固定任一外部标记 $xi > 1$，用（572）的设置。若 $i > 0$ 为守恒的称序和，则在整个正时间轴上，两个角向长度都严格增加，径向间距严格减小。对称收益严格增加，有序收益严格减小。]

#numberedeq("584")[$ h = - u \/ 2 \, #h(2em) S = frac(i, 1 + 9 u^4 \/ 5) \, #h(2em) O = i - S . $]

#strong[证明。] 外部 $F' = 0$，由（580）得第一式。因 $u > 0$ 且随时刻严格下降，式（578）给出长度的变化方向。由 $P = u^2$ 代入（573）并使用称序和，就得到余下两式与#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustSignal.lean#L57")[严格不等式]。

#numberedeq("585")[$ frac(O \( t \, xi \), S \( t \, xi \)) = frac(36, 5 R \( t \, xi \)^6) (1024 / 30375)^2 . $]

这给出一个可直接检验的定量预言。当同一外层的面积半径增为两倍时，比值降为原来的 $1 \/ 64$。若只传输对称收益，结合旧参照用（572）仍可恢复（582）。

== F.93　用三种方法复算同一个数
#graphic("figures/intrinsic-dust.svg")[图 37　外部标记固定为 1.1。左图是两个标尺相对初值的比。右图是两项收益占称序和的份额。两图的时间均取对数刻度。]

令 $G = 1$，用（577）和（579）算出几何量。数值复算时保留（583）最左侧的表达式，避免直接积分已知答案的导数。再令扫描参数为 $y$，改用 $xi = y^3$。外部独立地在 $xi = 2$ 对面积半径作时间微分。

#numberedeq("586")[$ integral_0^1 J thin d xi = integral_0^1 3 y^2 J \( t \, y^3 \) thin d y = frac(R \( partial_t R \)^2, 2)\|_(xi = 2) . $]

在 $t = 0.1 \, 1 \, 10$ 的九次计算中，三法均给出 $0.0337119341563786$。计算保留 70 位十进制工作精度，对分数（582）按 $10^(- 40)$ 的容差核对。完整记录见 INTRINSIC.txt。数值抽样检验了实现。定理 186、187 对时间的量词覆盖所有正实数。
]

#pagebreak()

// F.94　如何逐项否证从称序到能量的推理
#sheet(12.7pt,10.3pt,14.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.94　如何逐项否证从称序到能量的推理
]
#strong[第一步，确认制备对象。] （405）的单位是预测平方损失的减小量。对称与有序是同一制备对在同一辨别任务上的两个可比较收益。改变模板、标记或参照对，单项会变。若要求每个单独的态自带一个与任务无关的有序度，这一定义并未提供它。

#strong[第二步，检验隔离。] 先列出全部相变量、切片能测得的量和外部端口。用定理 109、111 检验同一时刻的响应和内部运算，或者用定理 115 检验联合输出。只记录流过边界的平均功率，无法排除定理 114 的两条历史，也检测不到定理 117 所示的相干泄漏。

#strong[第三步，单独检验旧参照。] 在定理 127 的联合模型中，一件标定已知、体积非零、总量有限的样品足以复核全部正交制备对。使用一对制备通过这个实验，仍不能替代全部制备对的检验。记录为零时，（401）的除法没有定义。

#strong[第四步，决定哪一个物理实验定义质量。] 体积标定测试局部曲率代价。球面标定测试均匀弱源极限。真空区域的概率扫描反复测量同一个质量。对恒星，三者之间可用（524）、（549）及（555）交叉核对。若直接把能量定义为称序和的固定倍数，就会错过所有这些区分。

#strong[第五步，核对跨时参照。] 在球对称物体的外部，先只传输对称收益，再同时传输两项收益。式（575）把两种实验的差异精确归到参照变化。即使两种算法报告相同，也需要独立的物质和场方程检验才能作出守恒判断。

== F.95　静态和非静态两项结论的边界
#strong[静态。] 在同一法向标记下，一段开区间内处处所有方向的长度恒定。定理 125、150 保证符合各自假设的读数在该区间守恒。此处允许物质继续运动，定理 132 提供实算例。一个时刻的体积导数为零、每处平均膨胀为零、制备混合后平均长度不变，都比所需条件弱。

#strong[非静态。] （458）使用三个尺度、三个法向对数导数和空间内禀曲率。非均匀时在（450）中逐点使用相应信号。若要将此关系变为对未来的预言，还需知道尺度场的演化或另有决定它的观测。定理 134 在特定真空族上给出了后一种做法。对有压物质需检查（463）的功项。定理 180--187 在存在真空外部的球对称族上给出另一种预言。

#strong[逻辑边界。] 以上读数不使用作用量端点项、正则能量零点、远处光散射或净引力通量。其数值仍取决于测量标准。定理 114、157、160、166 和 173 分别指出了历史分支、束缚能、空间可积性、正可加性和有限精度的障碍。这些结论未排除一切非局域方案。F.137 的补证区分了从不变量恢复质量与沿物理解保持质量。
]

#pagebreak()

// F.96　从两个最优收益开始
#sheet(12.65pt,10.6pt,13.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.96　从两个最优收益开始
]
以下每节摘录一个声明或证明片段。各链接给出源码和实测依赖路径。先比较同一预测任务的两种可行域，再检查两个移位怎样消去二次项。

#excerpt(fs:9.6pt)[
```lean
theorem predictions (C H : Six ℝ) (a : ℝ) :
    let d := (trace3 (gauss C H)+a)^2+spread (gauss C H)
    sym P H (counter C a) = P.I/(1+d) ∧
    ord P H (counter C a) = d * P.I/(1+d) := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Nonlinear.lean#L32")[余子式称序实验的单次优化和]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3266")[15 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Nonlinear.lean#L40")[非线性读数的迹与各向异性分量]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3283")[23 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Sectional.lean#L22")[任意二维截面的速率行列式]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6529")[1 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Shift.lean#L48")[任一单次预移位保留反射歧义]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3308")[5 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Shift.lean#L73")[两个预移位恢复任意有符号速率张量]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3315")[24 条路径]）

== F.97　传播要花多少时间
取两个相同的切片状态。若它们后来相距正距离，就得穿过无穷多个尺度。把下界相加，检查正反两个时间方向是否都排除了这一过程。

#excerpt(fs:9.6pt)[
```lean
theorem isolated (r : Rates w) (long : ¬ Summable (step w))
    (test : Test w J F) (hx : Motion J F x p) (hy : Motion J F y q)
    (px : ∀ u ∈ J, p u = 0) (py : ∀ u ∈ J, q u = 0)
    (sub : [[s,t]] ⊆ J) (start : x s = y s) : x t = y t :=
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Transit.lean#L80")[逐级穿越给出有限位预测界]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3064")[3 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/LocalChange.lean#L37")[无外端口及发散级数下的双向唯一性]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3069")[6 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/LocalChange.lean#L46")[有界线性响应通过逐级检验]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3077")[4 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Sharp.lean#L76")[标量扰动检验的精确阈值]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3130")[25 条路径]）
]

#pagebreak()

// F.98　切片能否认出制备
#sheet(12.65pt,10.6pt,13.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.98　切片能否认出制备
]
单条轨道唯一、全体制备可辨以及使用有限过去能预报未来是三个不同命题。检查它们分别量化哪些函数和概率律。

#excerpt(fs:9.6pt)[
```lean
theorem faithful (S O : ∀ t, Record t → Record t → ℝ)
    (nil : ∀ t a, S t a a + O t a a = 0)
    (pos : ∀ t a a', a ≠ a' → 0 < S t a a' + O t a a') :
    S s (past b s) (past c s) + O s (past b s) (past c s) <
    S c (past b c) (past c c) + O c (past b c) (past c c) := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Instant.lean#L70")[经典切片辨认历史概率律]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3083")[11 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Instant.lean#L138")[封闭的算符动力学辨认完整制备]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3096")[32 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/BlindPast.lean#L40")[分岔前的全部导数不能预报释放时间]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3157")[13 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/BlindPast.lean#L46")[忠实的因果信息在分岔时严格增加]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3172")[15 条路径]）

== F.99　同一封闭空间中的分岔
反例共用一个标量势。核对势的正则程度、释放前后的实验结果以及在哪一级扰动检验中失效。没有改变场方程来制造第二条历史。

#excerpt(fs:9.6pt)[
```lean
theorem obstruction (H K a d : Six ℝ) :
    let P := observe (Point.atPoint (past b s)) (Point.atPoint (past c s))
    let Q := observe (Point.atPoint (past b c)) (Point.atPoint (past c c))
    EinsteinScalar (scale b) (rate b) (field b) (speed b) ∧
    EinsteinScalar (scale c) (rate c) (field c) (speed c) ∧
    (∀ t ≤ s, past b t = past c t) ∧ (∀ x y, |pressure x y| ≤ density x y) ∧
    3 * rate c c ^ 2 < 3 * rate b c ^ 2 ∧ gain P H a = 0 ∧ gain Q K d = 1/2 :=
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/BlindPast.lean#L65")[同一势下光滑过去与非线性读数反例]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3189")[32 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Potential.lean#L33")[单一标量势的全局一阶连续可微性]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3223")[5 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Phase.lean#L39")[物理约束面上的发散条件失效]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3230")[34 条路径]）
]

#pagebreak()

// F.100　环境记录的代价
#sheet(12.65pt,10.6pt,13.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.100　环境记录的代价
]
使输出的两条支路相干叠加可以检测非对角项。一项内积不消失，就会给出可以下界估计的损失。

#excerpt(fs:9.6pt)[
```lean
theorem loss_witness (h : ¬ P.Silent) :
    ∃ (u v : Ray E) (i j : I), ⟪(u:E),(v:E)⟫_ℂ = 0 ∧ 0 < ‖⟪P.K i u,P.K j v⟫_ℂ‖ ∧
    (observe (P.output (ray u)) (P.output (ray v))).I ≤
      (observe (ray u) (ray v)).I - ‖⟪P.K i u,P.K j v⟫_ℂ‖^2/2 := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Kraus.lean#L84")[有限辅助输出下的二次判别收缩]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3749")[11 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Multiplex.lean#L35")[有限振幅族的共同可观测量恢复]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3762")[9 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/RecoverCP.lean#L38")[辅助寄存器无记录时的历史辨识]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3773")[14 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Environment.lean#L48")[辅助寄存器无记录等价于所有实验保持最优增益]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3789")[33 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Environment.lean#L60")[环境留下记录时的定量损失界]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3824")[29 条路径]）

== F.101　统计可逆推的限度
混合翻转能由强度分布辨认输入，却仍损失最优判别收益。检查证明怎样从全部正交输入对反推环境检验。

#excerpt(fs:9.6pt)[
```lean
theorem reduced (H c : Six ℝ) :
    gain (observe (basisState 0) (basisState 1)) H c = 1/2 ∧
    gain (observe (channel (basisState 0)) (channel (basisState 1))) H c = 1/8 ∧
    ∀ p q : State M, (∀ y : selfAdjoint M, (channel p).ev y = (channel q).ev y) →
      ∀ y : selfAdjoint M, p.ev y = q.ev y := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Relay.lean#L64")[有限寄存器系统端的逐级体积分]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3855")[36 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Operational.lean#L65")[从单路与两路强度到引力量测]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3893")[45 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Environment.lean#L55")[仅用正交纯态实施必要性检验]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4850")[32 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Operational.lean#L58")[逐时刻输出强度判别条件的必要性]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4884")[32 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Flip.lean#L67")[单量子比特的统计可逆推与严格信息损失]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3940")[23 条路径]）
]

#pagebreak()

// F.102　任意支路数下的实现
#sheet(12.65pt,10.6pt,13.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.102　任意支路数下的实现
]
由残差算符的平方得到正的代价差。公共算符的范数界不随支路数增长，因而能从线性张成空间延拓。

#excerpt(fs:9.6pt)[
```lean
theorem defect (T : Op E) :
    (P.residual T).adjoint.comp (P.residual T) =
    P.view (star T*T)-star (P.view T)*P.view T := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/CompleteSpan.lean#L32")[任意支路数下有界恢复算符的构造]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3965")[17 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Compression.lean#L26")[等距嵌入的二次代价差额]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3984")[3 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Resolved.lean#L79")[任意多个输出支路的隔离判别与称序守恒]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3989")[32 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ChannelTotal.lean#L62")[任意支路强度检验到含非对易体积的总量]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4023")[41 条路径]）

== F.103　两个实验的相合
先通过平衡条件求正标度，再把收益除法得到的量代入。两次计算的输入分别是比较仪和原始读数。

#excerpt(fs:9.6pt)[
```lean
theorem agreement {G k : ℝ} (hg : 0 < G) (hk : 0 ≤ k) {L : Bank}
    (h : Tests L) (C H : Six ℝ) (e : ℝ) :
    pass L G k (gauss C H) e ↔ e = screen P G k i C H := by
  rw [decode P hi law G hk,physical hg hk h]
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Balance.lean#L86")[六路平方平衡的唯一性]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3341")[4 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Nonlinear.lean#L64")[独立配平值与称序反演相同]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3347")[32 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/NullTest.lean#L63")[空间曲率块非零时单元正性]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3381")[17 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/NullTest.lean#L66")[正交换架不改变单元读数]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3400")[11 条路径]）
]

#pagebreak()

// F.104　一个标准留下的自由度
#sheet(12.65pt,10.6pt,13.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.104　一个标准留下的自由度
]
只做各向同性标定不能区分偏置。检查增加一个非各向同性样品和要求尺度协变分别能消除哪些自由度。

#excerpt(fs:9.6pt)[
```lean
theorem nonunique {G k j : ℝ} (hg : 0 < G) (hj : 0 ≤ j) (hk : j < k)
    (B : Six ℝ) (h : 0 < spread B) :
    instrument square G j ∧ instrument square G k ∧
    (∀ m : ℝ, charge G j m 0 = charge G k m 0) ∧ density G k B < density G j B := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Pedestal.lean#L67")[一次各向异性读数选定偏置]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3413")[4 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Similarity.lean#L39")[长度缩放下的偏置与总体积读数]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3419")[1 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Similarity.lean#L47")[不同偏置给出不同的引力读数]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3422")[24 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Principal.lean#L46")[常场的总读数与单元体积]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5143")[1 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Similarity.lean#L25")[固定偏置下尺度协变的必要条件]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5146")[7 条路径]）

== F.105　覆盖检验与静态守恒
先让仪器测量区域的指示函数，再逼近一般非负信号。把同一检验用于起伏和平行扫描，最后才比较不同时刻的标尺。

#excerpt(fs:9.6pt)[
```lean
theorem two_scans {Z : Type*} [MeasurableSpace Z] {ζ : Measure Z}
    {u : Y → X} {v : Z → X} (hu : Measurable u) (hv : Measurable v)
    (a : covers ν u μ) (b : covers ζ v μ) {d : Register Y} {g : Register Z}
    (hd : Cells ν d) (hg : Cells ζ g) (hf : Measurable f) :
    d (f ∘ u) = g (f ∘ v) := (scan hu a hd hf).trans (scan hv b hg hf).symm
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Cells.lean#L56")[所有正场扫描一致的充要条件]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3448")[3 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Cells.lean#L70")[两次合格覆盖的单元累计一致]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3453")[3 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Complete.lean#L53")[从端口扰动检验到固定长度场的总体读数]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3458")[32 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Corrugated.lean#L77")[平行与起伏扫描对同一体积标定一致]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3504")[17 条路径]）
]

#pagebreak()

// F.106　无穷远的检验
#sheet(12.65pt,10.6pt,13.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.106　无穷远的检验
]
静态圆柱把同一个正局部信号复制到无穷远。对照平直例和一般可积判据，检查式中使用的是实数还是扩展非负实数。

#excerpt(fs:9.6pt)[
```lean
theorem divergent {R G k : ℝ} (hr : 0 < R) (hg : 0 < G) (hk : 0 ≤ k)
    {d : Register ℝ} (h : Cells volume d) :
    d (fun _ => ENNReal.ofReal (lineCost G k R)) = ⊤ := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Convergence.lean#L52")[偏置体积读数的精确可积判据]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3492")[10 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Cylinder.lean#L35")[静态圆柱的主导源及零动量流]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4619")[7 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Cylinder.lean#L55")[静态非紧圆柱在所有偏置下发散]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4628")[22 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Cylinder.lean#L61")[平直静态空间读数为零]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4652")[18 条路径]）

== F.107　旧参照漂移的后果
固定实际样品，分开比较仪的数值和远端报告。即使二者都非负，误差也可随受测体积无限累积。

#excerpt(fs:9.6pt)[
```lean
theorem faithful (hi : 0 < i) (e : P.I ≤ i) :
    (0 < sym P H (counter C k) ∧
      screen P G k i C H = density G k (gauss C H)) ↔ P.I = i := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Distortion.lean#L49")[误读下界的精确取等点]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5155")[3 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ReferenceGap.lean#L46")[参照损失的非线性传播]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5160")[28 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ReferenceGap.lean#L75")[一点读出正确当且仅当参照保真]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5190")[32 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Overread.lean#L42")[误差在无穷体积上的累积]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5224")[32 条路径]）
]

#pagebreak()

// F.108　用一个样品测试传输
#sheet(12.65pt,10.6pt,13.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.108　用一个样品测试传输
]
固定几何样品后仍需遍历全部正交制备对。先在一个样品上排除端口记录，然后才可把结论推广到别的几何。

#excerpt(fs:9.1pt)[
```lean
theorem transfer_all (passTest : P.agrees μ C H G k)
    (p q : State (Op E)) (sep : distinguish p q)
    {G' k' : ℝ} (hk' : 0 ≤ k') (D J : Six ℝ) :
    (∀ x y : State (Op E),
      (∀ Y : selfAdjoint (Op E), (P.output x).ev Y = (P.output y).ev Y) →
      ∀ X : selfAdjoint (Op E), x.ev X = y.ev X) ∧
    (∀ K c, gain (P.apparatus p q) K c = (observe p q).I) ∧
    screen (P.apparatus p q) G' k' (observe p q).I D J = density G' k' (gauss D J) := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Overread.lean#L49")[有限实物检验的必要性与充分性]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5258")[32 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/OneStandard.lean#L65")[固定实物和所有正交探针对应称序守恒]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5292")[32 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/OneStandard.lean#L69")[从单个实物到全部输入及其他几何]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5326")[32 条路径]）

== F.109　压力功从哪里进入
把体积乘积和曲率响应分别求导。介质压力来自空间场方程，替换在最后进行，因而能看清压力功所需的额外信息。

#excerpt(fs:9.1pt)[
```lean
theorem work (hg : 0 < G) (hk : 0 ≤ k)
    (a' : HasDerivAt a (N*u t) t) (u' : HasDerivAt u (N*g) t)
    (ha : 0 < a t) (q : ∀ᶠ s in 𝓝 t, 0 ≤ K+u s^2)
    (field : 2*a t*g+u t^2+K = -8*π*G*p*a t^2) :
    HasDerivAt (volume V a) (3*V*a t^2*N*u t) t ∧
    HasDerivAt (total G k V K a u) (-p * (3*V*a t^2*N*u t)) t := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Principal.lean#L37")[任意主伸缩率与非对角空间曲率]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3523")[2 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Variation.lean#L34")[不同切片间有限变化的有理化公式]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3527")[2 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Principal.lean#L63")[各向同性空间的尺度与速率公式]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3531")[4 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Work.lean#L33")[从空间方程推出流体压力功]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3537")[6 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Work.lean#L54")[正曲率三球面的整体读数]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4922")[6 条路径]）
]

#pagebreak()

// F.110　固定长度的两种含义
#sheet(11.9pt,8.8pt,9.9pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.110　固定长度的两种含义
]
把两条平直流体解等概率混合，与单条含电磁场的闭宇宙解对比。前者仅固定平均标尺，后者逐方向固定。

#excerpt(fs:9.25pt)[
```lean
theorem counter (hg : 0 < G) (hv : 0 < V) (hk : 0 ≤ k) :
    (∀ r t : ℝ, (r*scale 1 t + r*scale (-1) t)/2 = r) ∧
    (∀ t ∈ window, ∀ s : ℝ, s = 1 ∨ s = -1 →
      0 < density s t ∧ |pressure s t| ≤ density s t) ∧
    mix G k V 0 < mix G k V (1/2) ∧ mix G k V (1/2) = 81/64 * mix G k V 0 := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/MeanLength.lean#L46")[平均标尺固定而平均总量变化]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3545")[10 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/FluidPair.lean#L61")[固定均值反例中两条流体解的方程]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4918")[2 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Squashed.lean#L39")[双轴闭宇宙的完整空间曲率块]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3557")[2 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/CoupledClock.lean#L41")[爱因斯坦麦克斯韦尘埃解的双尺度关系]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3561")[32 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ClosedClock.lean#L42")[电场变化而非球形闭宇宙读数固定]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3595")[32 条路径]）

== F.111　从一次记录到另一个时刻
检查真空标记、相同钟速和探测长度。接收端只在这一族内作反演，再把结果带入另一个切片的公式。

#excerpt(fs:9.25pt)[
```lean
theorem record (s t : Time) (G k : ℝ) :
    (∀ μ ν : Measure Sector, μ.map (ruler t) = ν.map (ruler t) → μ = ν) ∧
    0 < saved p q s ∧ (∀ H c, gain (apparatus.instrument p q t) H c = saved p q s) ∧
    Function.Injective (message p q t) ∧
    ∀ u : Sector, ∀ w : Time,
      forecast G k t (saved p q s) (message p q t u) w =
      spatialLaw G k ((2*π)^3) 1
        (scale (powers u).p w) (scale (powers u).q w) (scale (powers u).r w)
        (deriv (scale (powers u).p) w) (deriv (scale (powers u).q) w)
        (deriv (scale (powers u).r) w) 0 := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Triaxial.lean#L73")[三个真空尺度与新标定的联系]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3629")[11 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Forecast.lean#L53")[单个非线性读数分辨三轴历史并预报各时刻]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3642")[32 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Forecast.lean#L43")[盲接收端对另一真空切片的精确预测]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5109")[32 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Decay.lean#L47")[任意偏置下真空总体曲线的比较]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3676")[4 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Slopes.lean#L43")[三轴真空能量的对数斜率]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3682")[3 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Triaxial.lean#L25")[非平直环面的潮汐振幅为正]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6523")[4 条路径]）
]

#pagebreak()

// F.112　补齐两个极限端点
#sheet(12.65pt,10.6pt,13.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.112　补齐两个极限端点
]
用闭区间处理噪声带时，先确认端点本身也可实现，且几何约束仍成立。这使下一个最坏误差计算可以取到极值。

#excerpt(fs:9.6pt)[
```lean
theorem input {V : Type*} [AddCommGroup V] [Module ℝ V] (P : Experiment V)
    {i : ℝ} (hi : 0 < i) (law : ∀ H c, gain P H c = i) {x : ℝ}
    (s : ℝ) :
    sym P (field x s) (counter 0 0) / i = ratio s (strength x) := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Endpoints.lean#L43")[含两个端点的三轴体积标定]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5091")[6 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Span.lean#L37")[闭参数区间上的真空约束]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5099")[4 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Endpoints.lean#L18")[闭参数区间上的体积演化]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5105")[2 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Span.lean#L29")[开参数区间的物理解]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6520")[1 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Endpoints.lean#L51")[闭参数扇区的实际归一化输入]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3687")[31 条路径]）

== F.113　不可改进的误差半径
找出同一报告相容的两个端点。它们限制所有估计器。中点达到这个界。比较两种偏置在信号趋弱时的阶数。

#excerpt(fs:9.6pt)[
```lean
theorem minimax (k : ℝ) (good : lower s z ε ≤ upper z ε) :
    (∀ x, fits s z ε x →
      |mass G k t (strength x) - center G k s t z ε| ≤ radius G k s t z ε) ∧
    ∀ y r, (∀ x, fits s z ε x → |mass G k t (strength x)-y| ≤ r) →
      radius G k s t z ε ≤ r ∧
      (r = radius G k s t z ε → y = center G k s t z ε) := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Noise.lean#L44")[有误差单次读数的最优预测区间]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3720")[14 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Accuracy.lean#L39")[近平直无偏置预测的平方根误差]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3736")[4 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Accuracy.lean#L62")[正偏置最优半径的一阶系数]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L3742")[5 条路径]）
]

#pagebreak()

// F.114　算符次序与混合
#sheet(12.65pt,10.6pt,13.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.114　算符次序与混合
]
先进行算符乘积的极化，再取态平均。反过来的顺序会损失涨落。检查不对易泡利矩阵给出的具体数值。

#excerpt(fs:9.6pt)[
```lean
theorem intensity :
    Filtered.second state 1 (wires (minor K) 0) = 9/5 ∧
    Filtered.second state 1 (wires (minor H) 0) = 9/5 := by
  rw [example_pair.2.2.1,example_pair.2.2.2.1,sharp_signal,sharp_signal]
  norm_num [trace3,spread,Axes.frobenius,Axes.shear,Axes.theta]
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/QuantumSignals.lean#L49")[非对易算符的平均平方反演]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4066")[32 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Spin.lean#L61")[非交换泡利速率的非线性强度]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4100")[17 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Displacement.lean#L84")[用余子式的两次预移位恢复六个算符均值]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4119")[33 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Mixing.lean#L75")[均方根读数不满足制备混合律]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4154")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Invariance.lean#L69")[算符方向信号的正交协变性]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4182")[31 条路径]）

== F.115　谱标定的正性
两个平衡条件各有一个正解。下面的多项式夹逼是序不等式，因而能应用于任意态。

#excerpt(fs:9.6pt)[
```lean
theorem bounds (b : k^2 • (1:A) ≤ z) (h : IsSelfAdjoint z) (hL : 0 < L)
    (t : ‖z‖ ≤ L^2) (n : ℕ) :
    k • (1:A) ≤ root z ∧ 0 ≤ root z - poly L z n ∧
    root z - poly L z n ≤ margin L n • (1:A) := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Uniform.lean#L61")[非对易正算符平方根的显式逼近界]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4215")[7 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/NullOperator.lean#L66")[两次算符配平唯一确定正标度]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4224")[15 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ScalarLimit.lean#L43")[算符标度在纯数值输入上的退化]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4930")[15 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Spectral.lean#L63")[谱标度的非负性]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4981")[13 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/QuantumBank.lean#L51")[非对易离散项的非负性]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5006")[4 条路径]）
]

#pagebreak()

// F.116　与确定场值的交叉检验
#sheet(12.65pt,10.6pt,13.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.116　与确定场值的交叉检验
]
把每个算符换成单位算符的实数倍。检查二次响应、体积振幅和极限是否依次回到相同的经典量。

#excerpt(fs:9.3pt)[
```lean
theorem converges :
    Tendsto (estimate ω P G i hk B L) atTop (𝓝 (density ω G k B)) := by
  have h := (Series.vanishes L).div_const (8*π*G)
  rw [zero_div] at h
  have e := tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds h
    (fun n => (remainder ω P hk B hg hi law hL u n).1)
    (fun n => (remainder ω P hk B hg hi law hL u n).2)
  simpa only [sub_zero,sub_sub_cancel] using (tendsto_const_nhds
    (x := density ω G k B)).sub e
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ReadSpectral.lean#L53")[多项式增益序列收敛到谱标定]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4241")[32 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Weighting.lean#L44")[标量算符与经典体积读数吻合]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4275")[15 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Doubles.lean#L54")[无算符涨落时的经典极限]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5012")[33 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Weighting.lean#L40")[单位振幅重现密度]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6494")[1 条路径]）

== F.117　切片上实际可及的总量
稠密性只给近似。需要同一列可测设置同时服务于全部制备，并检验穷竭次序在积分后的效果。

#excerpt(fs:9.3pt)[
```lean
theorem integrate (hL : ∀ x, 0 < L x) (b : ∀ x, ‖load k (F x)‖ ≤ L x^2)
    (m : ∀ n, Measurable (wireAt ω P D F L G i hk n))
    {μ : Measure X} {ν : Measure Y} {u : Y → X} (hu : Measurable u) (v : covers ν u μ)
    {d : Register Y} (hd : Cells ν d) :
    (⨆ n, d (wireAt ω P D F L G i hk n ∘ u)) = quantumTotal ω D F μ G k := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Integrated.lean#L50")[逐点界经单调穷竭给出量子总量]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4292")[32 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/SliceTest.lean#L40")[当前切片可及读数的误差证书]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4326")[32 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/QuantumFull.lean#L55")[稠密切片算符的可测选择与非对易总量]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4360")[43 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Exhaustion.lean#L65")[单位体积权下的单调恢复]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4947")[32 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/SliceTest.lean#L29")[稠密像中的有限精度可达性]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4996")[8 条路径]）
]

#pagebreak()

// F.118　内层误差怎样进入外层
#sheet(12.65pt,10.6pt,13.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.118　内层误差怎样进入外层
]
从原始量程确定两个多项式的区间。选择内层步数时，先把外层迭代可能放大的误差预留出来。

#excerpt(fs:9.6pt)[
```lean
theorem accuracy (m : ℕ) :
    ‖(polynomial D B k M L m:A) - (target D hk B L m:A)‖ ≤ margin 1 m / 2 := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Amplification.lean#L48")[不对易输入的逐步误差传播]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5360")[12 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Raw.lean#L58")[从原始量程到外层平方上界]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5374")[6 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Raw.lean#L81")[用有限次平方替代迹的绝对值]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5382")[11 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Nested.lean#L62")[嵌套多项式和联合体积的显式精度]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5395")[27 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Raw.lean#L31")[存在统一的双层谱界]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6491")[1 条路径]）

== F.119　有限次实验与极限
各级只要求有限次代数运算。检查下修与截断的顺序以及可变支路数时的范数控制。

#excerpt(fs:9.6pt)[
```lean
theorem finite_total (b : ∀ x, controlled k (M x) (L x) (F x))
    (m : ∀ n, Measurable (P.stream h p q ω D F M L G k i n))
    (hu : Measurable u) (v : covers ν u μ) (hd : Cells ν d) :
    Tendsto (fun n => d (P.stream h p q ω D F M L G k i n ∘ u)) atTop
      (𝓝 (quantumTotal ω D F μ G k)) := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/FinitePorts.lean#L57")[只依赖有限目标的切片选择及积分]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5424")[32 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/FiniteRelay.lean#L34")[出射端的有限级误差证书]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5458")[32 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/FiniteRelay.lean#L58")[多项式测量在任意校正扫描上的总量极限]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5492")[32 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Protocol.lean#L27")[从出射强度到双偏置有限测量和静态守恒]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5526")[46 条路径]）
]

#pagebreak()

// F.120　有独立物理标准的球面
#sheet(12.65pt,10.6pt,13.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.120　有独立物理标准的球面
]
由角向截面、面积半径和弱源标准读出质量。再沿同一球面改变法向标架，检查变化前后的结果。

#excerpt(fs:9.3pt)[
```lean
theorem measured (M : Precision.Device j W I) (noport : ∀ t, M.port t = 0)
    (p q : State A) (sep : distinguish p q) (r : ℝ) (H c : Six ℝ)
    (hg : 0 < G) :
    let i := Intrinsic.reference p q j r H c
    (∀ t, determines (j t)) ∧ 0 < i ∧ (∀ t K d, gain (detector p q j t) K d = i) ∧
    ∀ t, ∀ U : Jet, ∀ R > 0, U.l = 1/R^2 →
      ∀ f, Tests G R f →
        f (message (detector p q j t) i U) = Jet.mass G R (R*U.u) (R*U.b) ∧
        signed (detector p q j t) i U = U.einstein T T := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Einstein.lean#L52")[球对称的截面与爱因斯坦张量读数]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4405")[4 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/BallRead.lean#L62")[由隔离端口及非线性读数恢复指定球面质量]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4411")[32 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Boost.lean#L36")[同一球面质量的径向洛伦兹不变性]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4445")[1 条路径]）

== F.121　沿球面的时间变化
核对压力项和径向能流各自的符号。在静态特例中，先判断哪些标尺固定，再判定导数是否消失。

#excerpt(fs:9.3pt)[
```lean
theorem moving (hg : 0 < G) {J : Set ℝ} (o : IsOpen J)
    (h : ∀ s ∈ J, P.temporal s) (f : ℝ → ℝ → ℝ)
    (test : ∀ s ∈ J, Tests G (P.R s) (f (P.R s))) {s : ℝ} (hs : s ∈ J) :
    HasDerivAt (P.angularReading A f i)
      (P.R s^3*((P.jet s).b*(P.jet s).einstein T X-
        (P.jet s).u*(P.jet s).einstein X X)/(2*G)) s := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ShellLaw.lean#L61")[无径向流时从壳层积分恢复球面量]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4448")[32 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ShellLaw.lean#L74")[含压力与动量的球面演化]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4482")[36 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ShellLaw.lean#L86")[静态球面的质量恒定]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4520")[37 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Boost.lean#L47")[球对称零流下的压力项]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5047")[6 条路径]）
]

#pagebreak()

// F.122　越过赤道后发生什么
#sheet(12.65pt,10.6pt,13.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.122　越过赤道后发生什么
]
有符号的层权重可以反向。若要求正可加，少量球帽已经产生矛盾。有限样本的误差界与全体球帽的最优值应分别核对。

#excerpt(fs:9.45pt)[
```lean
theorem impossible (μ : Measure X) [IsFiniteMeasure μ] {m : ℝ} (hm : 0 < m)
    (small : ∀ i, μ.real (cap S (√5/3) i) = (2/3)^3*m)
    (big : ∀ sign, μ.real (cap S 0 (0,sign)) = m) : False := by
  linarith only [hm,bound S μ _ _ (fun i => (small i).ge) (fun i => (big i).le)]
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Shell.lean#L36")[跨赤道的径向权重唯一性]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4559")[2 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Shell.lean#L71")[非负径向规则的赤道障碍]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4563")[3 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/EightCaps.lean#L102")[八个小球与两个半球的有限矛盾]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4705")[5 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/EightCaps.lean#L95")[有限球帽样本给出的相对误差下界]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4843")[5 条路径]）

== F.123　检查恒星的界面
先核对内外两侧的导数、钟速和加速度，再核对内部能量条件和外部真空。密度允许在表面跳变。

#excerpt(fs:9.45pt)[
```lean
theorem interior {r : ℝ} (h : r ∈ Ioc 0 B.R) (c : ℝ) :
    let j := B.insideJet r c
    j.einstein = Jet.block (3*B.c) 0 0 (B.pressure r) (B.pressure r) ∧
      gauss j.spatial j.speeds = diagonal B.c B.c B.c := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/StarField.lean#L25")[恒密度星内部的主导能量条件]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4568")[1 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/StarField.lean#L50")[恒密度星内部场与截面曲率]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4571")[8 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/StarField.lean#L81")[恒星外部真空的爱因斯坦张量]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4581")[6 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/StarJet.lean#L33")[内区标架数据与径向导数]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5070")[1 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/StarJet.lean#L63")[外区标架数据与径向导数]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5073")[2 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Star.lean#L58")[恒星表面的度规与加速度]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6517")[1 条路径]）
]

#pagebreak()

// F.124　内部的束缚能差额
#sheet(12.65pt,10.6pt,13.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.124　内部的束缚能差额
]
径向权重校正后，内部积分等于外部球面质量。任何非负的外部追加项都无法消除未经校正的内部超额。

#excerpt(fs:9.6pt)[
```lean
theorem weighted :
    (∫ r in (0:ℝ)..B.R, B.inner r * B.radial G r) = B.mass G := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/StarField.lean#L91")[任意外部球面读出同一颗恒星的质量]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4589")[2 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Binding.lean#L62")[带径向权重的星内积分恰等于标记质量]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4593")[1 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Binding.lean#L95")[任意非负外部补项保留星内超额]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4596")[5 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Binding.lean#L30")[恒星内部的实际单位半径读数]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5077")[12 条路径]）

== F.125　同一个外部的远端行为
固定几何，依次检验零偏置、常正偏置和局部变化的偏置。收敛性与缩放协变性是两条需要分开检验的性质。

#excerpt(fs:9.6pt)[
```lean
theorem precise (hk : 0 ≤ k) :
    Tails.finite (volume.restrict (Ioi B.R)) (B.vacuumCost G k) ↔ 0 < k := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Infinity.lean#L56")[同一真空外部的收敛与发散分界]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4603")[14 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Exterior.lean#L37")[外部真空单位半径读数]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5059")[9 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Adaptive.lean#L23")[用当地偏置保持缩放律]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5687")[2 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Adaptive.lean#L43")[从曲率反求的偏置与真空积分元]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5691")[19 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Adaptive.lean#L63")[变偏置在无穷外部的可积性]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5712")[12 条路径]）
]

#pagebreak()

// F.126　重排与换片的区别
#sheet(12.65pt,10.6pt,13.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.126　重排与换片的区别
]
两种切片都完整覆盖了空间标记。比较它们的诱导体积即可看出，单张切片上的扫描定理不能用于任意换片。

#excerpt(fs:9.05pt)[
```lean
theorem distinct {R G k : ℝ} (hr : 0 < R) (hg : 0 < G) (hk : 0 ≤ k) :
    0 < total G k R (π/2) ∧ total G k R (π/2) ≤ (15/16)*total G k R 0 ∧
    total G k R (π/2) < total G k R 0 := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Leaves.lean#L58")[紧致乘积上平滑图切片的全局覆盖]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4672")[2 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/SliceCost.lean#L60")[同一时空不同切片的严格体积差额]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4676")[27 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Leaves.lean#L72")[倾斜切片上轴向伸缩的消去]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5055")[2 条路径]）

== F.127　球帽最优标定的唯一性
下界允许任意有限正测度。证明先平均所有中心，再把小球限制转回任意可测集。仅在这个误差目标下得到最优分布的唯一性。

#excerpt(fs:9.05pt)[
```lean
theorem minimax :
    (∀ (μ : Measure Sky) [IsFiniteMeasure μ] (δ : ℝ), roundSpace.error μ δ → optimum ≤ δ) ∧
    roundSpace.error roundSpace.best optimum ∧
    (∀ (μ : Measure Sky) [IsFiniteMeasure μ], roundSpace.error μ optimum →
      μ.real univ = scale) :=
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Sky.lean#L39")[四维实球截面导出的三球面帽体积]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4712")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Sky.lean#L60")[任意有限正测度相对球面质量的尖锐误差]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4740")[33 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Rigidity.lean#L53")[近最优测度在任意可测区域的稳定界]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4775")[32 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Rigidity.lean#L86")[最优常数下均匀测度的唯一性]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L4809")[32 条路径]）
]

#pagebreak()

// F.128　一对不可区分的恒星
#sheet(12.65pt,10.6pt,13.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.128　一对不可区分的恒星
]
在两个完整解上对照单点数据和梯度数据。再改变尺度检验非零误差如何破坏反演，最后给出有限报告区间的最优值。

#excerpt(fs:9.6pt)[
```lean
theorem minimax :
    (∀ B r, fits W B r → |B.mass G-center W G| ≤ error W G) ∧
    ∀ m e, (∀ B r, fits W B r → |B.mass G-m| ≤ e) →
      error W G ≤ e ∧ (e = error W G → m = center W G) := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Twins.lean#L42")[完整的单点空间张量对仍不足以定质量]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5726")[5 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Twins.lean#L59")[角向梯度精确分辨两颗恒星]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5733")[20 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Distant.lean#L83")[三个微弱信号的任意估计器误差无界]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5755")[24 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/PriceBand.lean#L59")[可实现的区间读数与最优质量报告]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5781")[27 条路径]）

== F.129　用邻近读数寻找长度
角向截面的两个导数形成一个在径向标架变换下不变的组合。在非零曲率分支用它确定尺度，在平直分支另外处理。

#excerpt(fs:9.6pt)[
```lean
theorem exact_mass (G : ℝ) :
    weigh G p.round p.dT p.dX = Jet.mass G R (R*p.u) (R*p.b) := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Tidal.lean#L31")[三个数在法向标架变换下的引力读数]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5574")[1 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Tidal.lean#L55")[真空中的迹与无迹信号]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5577")[9 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Tidal.lean#L77")[由曲率梯度反推出面积半径与质量]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5588")[10 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Sounding.lean#L93")[实测角向信号的法向与径向导数]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5600")[32 条路径]）
]

#pagebreak()

// F.130　反复观察同一个质量
#sheet(12.65pt,10.6pt,13.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.130　反复观察同一个质量
]
真空连通区内各条允许的测线给出同一个数，因此任意概率加权仍给同一质量。这里积分的是重复测量的报告。

#excerpt(fs:9.6pt)[
```lean
theorem recovered (M : Precision.Device j W I) (noport : ∀ t, M.port t = 0)
    (p q : State A) (sep : distinguish p q) (r : ℝ) (H c : Six ℝ)
    {G : ℝ} (hg : 0 < G) (S : Survey D v) (x : X) (f : ℝ → ℝ)
    (test : Tests G (D.chart x).R f) :
    let i := Intrinsic.reference p q j r H c
    (∀ t, determines (j t)) ∧ 0 < i ∧
    (∀ t K d, gain (detector p q j t) K d = i) ∧
    (∫ y, report S (detector p q j) G i y ∂ν) = f (D.chart x).j.round := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/VacuumPath.lean#L70")[沿任意运动学测线的质量一致]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5634")[12 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/VacuumScan.lean#L71")[从切片辨识到任意概率扫描的球面质量]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5648")[37 条路径]）

== F.131　有源区的径向项与时间项
场源的混合分量在两个导数中各有自己的系数。核对天平的两次偏置实验怎样给出含动量修正的径向层信号。

#excerpt(fs:9.6pt)[
```lean
theorem decoded (B : Experiment V) {i : ℝ} (hi : 0 < i) (w : ∀ H c, gain B H c = i)
    (G A s : ℝ) : P.receive B i G A s = P.shell G A s := by
  simp only [receive,shell,volume B hi w,(P.J s).actual_values.2.2.1,Jet.momentum]
  ring
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/LogShell.lean#L50")[任意径向间距的场源导数]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5810")[6 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/LogShell.lean#L62")[任意钟速下的径向功和能流]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5818")[6 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Layer.lean#L35")[用局部物质与几何测试判定球壳符号]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5826")[2 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Layer.lean#L59")[带局部动量修正的两次偏置读数]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5830")[36 条路径]）
]

#pagebreak()

// F.132　何时可把积分延伸到无穷
#sheet(11.9pt,8.8pt,9.9pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.132　何时可把积分延伸到无穷
]
有限性在这里是一个结论。检查中心极限、外层条件及内部符号怎样依次控制积分的两端和正性。

#excerpt(fs:9.12pt)[
```lean
theorem total {x : ℝ} (a : L < x) :
    (∫ s in Ioi (0:ℝ), P.cost A G s) = P.value G x := by
  have d := integral_Ioi_of_hasDerivAt_of_tendsto (f' := P.cost A G) (P.origin h.1 G).2
    (fun s hs => P.radial (h.2.1 s hs) G)
    (P.integrable h v g) (P.at_infinity h v G a)
  rwa [(P.origin h.1 G).1,sub_zero] at d
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Layer.lean#L136")[从正规中心和真空外部推出空间可积性]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5868")[13 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Layer.lean#L142")[整个物质区积分等于外部球面质量]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5883")[14 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ScanMass.lean#L66")[任意合格重排扫描的有限读数]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5899")[32 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ScanMass.lean#L47")[整体积分与外部弱源标准一致]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5933")[18 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ScanMass.lean#L128")[严格正性等价于至少一层有源信号]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5953")[17 条路径]）

== F.133　整体推导的形式化入口
下列类型同时列出物质几何条件和实验条件。比较物理质量的等式与接收端等式各自用到的依赖。

#excerpt(fs:9.12pt)[
```lean
theorem whole (X : Type*) [MeasurableSpace X]
    (O : Precision.Device j W I) (iso : ∀ t, O.port t = 0)
    (p q : State A) (sep : distinguish p q) (r : ℝ) (H c : Six ℝ)
    (g : 0 < G) {J : Set ℝ} (o : IsOpen J) (z : IsPreconnected J)
    (h : ∀ t ∈ J, M.active t) (v : ∀ t ∈ J, M.isolated t)
    (m : ∀ t ∈ J, Measurable ((M.slice t).cost (M.A t) G)) :
    let i := Intrinsic.reference p q j r H c
    (∀ t, determines (j t)) ∧ 0 < i ∧ (∀ t K d, gain (detector p q j t) K d = i) ∧
    (∀ t ∈ J, M.agreement (detector p q j) G i t X ∧
      IntegrableOn ((M.slice t).cost (M.A t) G) (Ioi 0) ∧ 0 ≤ M.energy G t ∧
      (0 < M.energy G t ↔ ∃ s > 0, 0 < (M.slice t).cost (M.A t) G s) ∧
      ∀ L, (M.slice t).surrounding L → ∀ x > L, ∀ f, Tests G (M.R t x) f →
        M.energy G t = f (M.J t x).round) ∧
    ∀ s ∈ J, ∀ t ∈ J, M.energy G s = M.energy G t := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/SourceMotion.lean#L46")[可随时间改变的真空比较测线]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5972")[19 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/SourceMotion.lean#L66")[时变物质源的总质量守恒]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L5993")[20 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Whole.lean#L57")[从历史辨识、称序参照、局部场到整体守恒]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6015")[53 条路径]）
]

#pagebreak()

// F.134　守恒究竟省去了什么
#sheet(12.65pt,10.6pt,13.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.134　守恒究竟省去了什么
]
固定存储参照并只发送一项。随后恢复两项同时可得的实验。比较两种实验中的精确误差余项。

#excerpt(fs:9.18pt)[
```lean
theorem one_gain (M : Model) (O : Precision.Device j W I) (c : ∀ s, O.port s = 0)
    (p q : State C) (e : distinguish p q) (r : ℝ) (l k : Six ℝ)
    (g : 0 < G) {J : Set ℝ} (o : IsOpen J) (z : IsPreconnected J)
    (h : ∀ t ∈ J, M.active t) (v : ∀ t ∈ J, M.isolated t) :
    let i := Intrinsic.reference p q j r l k
    (∀ t, determines (j t)) ∧ 0 < i ∧ (∀ t H d, gain (detector p q j t) H d = i) ∧
    ∀ t ∈ J, ∀ s ∈ J, ∀ L, (M.slice t).surrounding L → ∀ x > L,
      meter G (M.R t x) i (send (detector p q j t) (M.J t x)) = M.energy G s := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/GainMass.lean#L65")[用一个对称读数恢复任意时刻的总质量]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6070")[44 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/RatioLaw.lean#L44")[同刻比值与六次尺度的乘积]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6116")[32 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/RatioLaw.lean#L63")[跨时参照准确性的反向实验]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6150")[32 条路径]）

== F.135　一颗随时间膨胀的物体
从多项式轮廓出发，检查界面、运动学关系和物质源。真空条件在外部验证，内部密度在每个正标记处严格为正。

#excerpt(fs:9.18pt)[
```lean
theorem matter (c : ℝ) : (jet t x c).einstein = Jet.block (rho t x) 0 0 0 0 := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustProfile.lean#L99")[二阶拼接与两条正标尺]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6184")[3 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustClock.lean#L88")[径向伸缩率的时间导数]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6189")[9 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustSpace.lean#L54")[交界处径向伸缩率的可微性]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6200")[10 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustSpace.lean#L71")[时变尘埃的爱因斯坦张量收缩]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6212")[11 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustEvery.lean#L24")[内部每点均有物质]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6507")[4 条路径]）
]

#pagebreak()

// F.136　同一解中的长度与质量
#sheet(12.65pt,10.6pt,13.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.136　同一解中的长度与质量
]
先核对两种长度和局部所围质量，再看半径无界时的总量。空间和时间都取完整的正半轴。

#excerpt(fs:9.35pt)[
```lean
theorem local_scales (G : ℝ) :
    let u := U t x
    (system.slice t).value G x = (R t x)^3 * u^2/(2*G) ∧
    HasDerivAt (fun s => R s x) (u*R t x) t ∧
    HasDerivAt (fun s => A s x) (H t x*A t x) t ∧
    HasDerivAt (fun s => H s x) (u^2/2-H t x*u-H t x^2) t := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustTotal.lean#L37")[中心条件和全部时间与空间运动学检验]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6225")[27 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustTotal.lean#L69")[非紧切片上的正质量常数]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6254")[41 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustEvery.lean#L35")[标记尺度与有质量球壳的关系]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6297")[12 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustSignal.lean#L22")[固定正时刻的无穷远极限]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6513")[2 条路径]）

== F.137　复核接收端结论
实测积分与单个外部读数各自给出同一个正常数。它们共用同一套物理条件，可以独立核对数据传输的假设。

#excerpt(fs:9.35pt)[
```lean
theorem observed (O : Precision.Device j W I) (c : ∀ s, O.port s = 0)
    (a b : State C) (e : distinguish a b) (r : ℝ) (l w : Six ℝ)
    {G : ℝ} (g : 0 < G) {u : Y → ℝ} {ν : Measure Y} {d : Register Y}
    (hu : Measurable u) (f : covers ν u Body.Line.labels) (hd : Cells ν d) :
    let i := Intrinsic.reference a b j r l w
    (∀ s, determines (j s)) ∧ 0 < i ∧ (∀ s K z, gain (detector a b j s) K z = i) ∧
    ∀ t > 0, let E := system.registered (detector a b j) G i t u d
      E ≠ ⊤ ∧ E.toReal = 2*(8/15)^3/(9*G) ∧ 0 < E.toReal := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustEvery.lean#L51")[从称序信号到显式尘埃积分的实测值]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6311")[87 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustSignal.lean#L57")[同一质量下两项收益严格反向变化]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6400")[32 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustSignal.lean#L73")[膨胀尘埃的单增益总质量]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6434")[55 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustTotal.lean#L46")[外层的两个伸缩符号与曲率]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6497")[8 条路径]）

#strong[绝对尺度的作用。] 将 F.71 的测点扩展到全部相对半径。在密度参数固定的恒星族，式（523）中质量参数与半径的三次方同倍改变。因此内外曲率与伸缩率剖面相同，同一实验的两项收益也分别相同。最大允许质量可取到，质量下确界为零。仅凭剖面的最小最坏绝对误差正好是最大质量的一半。这里比较不同静态解。#link("https://github.com/beiyu252/papers/blob/d9fe34820a34199f1e04584670c262df17245504/symmetry-order/verification/SCALE.md")[推论判据与尺度补证] · #link("https://github.com/beiyu252/papers/blob/d9fe34820a34199f1e04584670c262df17245504/symmetry-order/verification/ScaleTest.lean")[32 个 Lean 命题] · #link("https://github.com/beiyu252/papers/blob/d9fe34820a34199f1e04584670c262df17245504/symmetry-order/verification/SCALE.txt")[运行记录]
]

#pagebreak()

// 附录 G　量子装置怎样改变被测时空
#sheet(13.2pt,12.35pt,18.3pt)[
#metadata("reaction") <reaction>
#show math.equation.where(block:true):set text(size:12.45pt, fill:deep)
#show math.equation.where(block:true):set block(above:8pt,below:8pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:8pt,below:8pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:8pt,below:8pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:5.5pt)
  #t]
= 附录 G　量子装置怎样改变被测时空
== G.1　把装置放回场方程
定理 187 假定可沿给定的时空携带一对标准制备。如果产生信号的量子装置本身也使空间弯曲，旧参照还能用吗？本附录让同一个量子态既产生可读的应力涨落，也通过平均应力改变空间标尺。先算出装置怎样改变两个收益，再问改变后的标尺能否反过来辨认量子历史。

#strong[提出两项可分别推翻的物理假设]

在半经典模型中，令装置在固定量子态下对标尺的虚功给出引力源的空间应力。在相干量子模型中，要求一次封闭的短时演化对所有输入只用同一条可微振幅，概率缺额由外部端口计量。前者可以用形变实验检验，后者可以用干涉和归一化检验。两者都没有给出总能量的时间导数。

在封闭圆球宇宙中，我们将从称序和与独立测得的纯度推出能量随半径的精确关系。在三维环面上，即使平均应力和涨落都能测出，仍有两条带自引力的完整历史在整个过去完全一致。两例都没有外部驱动。由此可以定位普遍推论缺少哪一步。

== G.2　一对制备带有多少信息？
取等先验标签 $plus.minus 1$，量子比特制备的布洛赫向量为 $r \, s$。以不读数时的平方损失为基准，令 $I$ 等于最优损失降幅的一半，沿用附录 F 的双通道归一化。$I$ 属于一对制备和允许的测量。单独给出一个量子态，并不指定这场实验。

#numberedeq("587")[$ rho_r = 1 / 2 \( 1 + r dot.op sigma \) \, quad \| r \| lt.eq 1 \, quad M = a thin 1 + w dot.op sigma \, quad chevron.l M chevron.r_r = a + w dot.op r . $]

#statement[#strong[定理 188（全布洛赫球上的最优值）。] 令 $m = \( r + s \) \/ 2 \, med d = \( r - s \) \/ 2$。对所有自伴评分优化，得到]

#numberedeq("588")[$ 2 I = max_(a \, w) { 2 w dot.op d - a^2 - \| w \|^2 - 2 a thin w dot.op m } = \| d \|^2 + frac(\( m dot.op d \)^2, 1 - \| m \|^2) . $]

#strong[证明。] 固定 $a$ 配方得 $w = d - a m$，再取 $a = - m dot.op d \/ \( 1 - \| m \|^2 \)$。若分母为零，球内条件给出 $\| d \|^2 lt.eq 1 - \| m \|^2 = 0$，取零评分，末项按零计。故信息为零当且仅当制备相同。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Basis.lean#L52")[最优性证明]也覆盖混合态。
]

#pagebreak()

// G.3　自引力何时改变局部辨识度？
#sheet(12.99pt,11.46pt,16.62pt)[
#show math.equation.where(block:true):set text(size:12.45pt, fill:deep)
#show math.equation.where(block:true):set block(above:8pt,below:8pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:8pt,below:8pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:8pt,below:8pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:5.5pt)
  #t]
== G.3　自引力何时改变局部辨识度？
设内禀钟给出同一时间参数。把有效生成元的标量部分略去，记两个制备分支的向量部分为 $k \, l$。泡利矩阵的#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Pauli.lean#L80")[对易关系]给出

#numberedeq("589")[$ dot(r) = 2 k times r \, #h(2em) dot(s) = 2 l times s \, #h(2em) \( r dot.op s \)^dot.op = 2 \( k - l \) dot.op \( r times s \) . $]

#statement[#strong[定理 189（共同演化和分支演化）。] 若两支使用同一个可随时变化的 $k$，则开区间上 $I$ 守恒。若两态都纯，允许两支时空不同，此时有精确的局部变化率]

#numberedeq("590")[$ I = 1 / 4 \( 1 - r dot.op s \) \, #h(2em) dot(I) = - 1 / 2 \( k - l \) dot.op \( r times s \) . $]

#strong[证明。] 两个自旋的模各自不变。共同演化时内积也不变，故最优式中所有标量都不变。纯态有 $m dot.op d = 0$，代入上式并求导即可。守恒可以由共同演化产生，即使生成元显含时间。

应力涨落与半经典引力的背景见文献 54、55。这个结果只涉及局部自旋实验。装置使引力场记录了哪条分支时，读整个系统可以比只读自旋得到更多信息。后文把这两种读法分开。

== G.4　把应力涨落纳入两种收益
沿法向标记同一批向量，六个方向的对数伸缩率确定对称张量 $H$。用附录 F 的曲率矩阵 $C$，在每个事件定义

#numberedeq("591")[$ B = C + "cof" H \, #h(2em) m_B = "tr" B \, #h(2em) v_B = 6 / 5 norm(B - m_B 1 \/ 3)_F^2 . $]

取实际装置的应力算符 $T$，可选某方向的压力或能量密度。固定长度和应力单位后，下式各项无量纲。$alpha \, ell \, b$ 分别调节几何零点、应力增益及应力零点。

#numberedeq("592")[$ D = \( m_B + alpha \)^2 + v_B + ell^2 #scale(x: 120%, y: 120%)[\[] \( chevron.l T chevron.r - b \)^2 + "Var" T #scale(x: 120%, y: 120%)[\]] . $]

#statement[#strong[定理 190（分别优化的称与序）。] 按附录 F 的平方评分，在两个通道上用代价权重 $1 \, D$。称是同一评分用于两通道时的最大收益，序是允许评分在其代价正交补中变化时的最大收益。]

#numberedeq("593")[$ S = frac(I, 1 + D) \, #h(2em) O = frac(D I, 1 + D) \, #h(2em) S + O = I . $]

#strong[证明。] 在独立重复制备中对第二通道的平方代价取期望，再沿两子空间各自配方。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Gains.lean#L64")[两个上确界]都可独立定义。零权重用半正定形式处理。制备需要可重复，测量不要求在同一未知样品上同时读出互不相容的量。
]

#pagebreak()

// G.5　五次发送，分开几何与量子噪声
#sheet(12.98pt,11.39pt,16.52pt)[
#show math.equation.where(block:true):set text(size:12.45pt, fill:deep)
#show math.equation.where(block:true):set block(above:8pt,below:8pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:8pt,below:8pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:8pt,below:8pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:5.5pt)
  #t]
== G.5　五次发送，分开几何与量子噪声
保持同一制备与装置，只改读出电路的设置。按下列顺序编号为 $0 \, + \, - \, 2 \, b$。每次只发送 $S$，应力增益始终非零。

#numberedeq("594")[$ \( alpha \, ell \, b \) = \( 0 \, 1 \, 0 \) \, med \( 1 \, 1 \, 0 \) \, med \( - 1 \, 1 \, 0 \) \, med \( 0 \, 2 \, 0 \) \, med \( 0 \, 1 \, 1 \) . $]

#statement[#strong[定理 191（无需旧参照的反演）。] 若 $I > 0$，五个读数决定称序和、曲率迹、各向异性代价、应力均值和方差。]

#numberedeq("595")[$ I = frac(2, 1 \/ S_(+) + 1 \/ S_(-) - 2 \/ S_0) \, #h(2em) D_j = I \/ S_j - 1 . $]

#numberedeq("596")[$ m_B & = \( D_(+) - D_(-) \) \/ 4 \, & chevron.l T^2 chevron.r & = \( D_2 - D_0 \) \/ 3 \,\ chevron.l T chevron.r & = \( 1 + D_0 - D_b \) \/ 2 \, & v_B & = D_0 - chevron.l T^2 chevron.r - m_B^2 . $]

#strong[证明。] 倒数关于几何零点是二次式。取二阶差分确定其首项系数，反对称差分确定一次项。加倍增益使应力二阶矩的系数从一变为四。移动应力零点给出均值，方差由两矩相减得到。

若两次发送之间允许装置重新作用于几何，差分不再对应同一多项式。这组公式提供了检查跨时解码的独立本地实验。

== G.6　用旧参照读出引力响应
保留较早实验的称序和 $i > 0$。令 $gamma = 8 pi G > 0 \, med kappa gt.eq 0$。同一事件只发送四个对称收益，并保持同一个 $b$。设

#numberedeq("597")[$ K_alpha = 1 / 3 (frac(4, S \( alpha \, 1 \, b \)) - frac(1, S \( alpha \, 2 \, b \))) \, #h(2em) W = max \( K_kappa \, K_(- kappa) \) . $]

#statement[#strong[定理 192（独立配平实验检验称序守恒）。] 令 $e$ 通过附录 F 的局部正配平实验，且本地 $I > 0$。旧参照通过下式检验，当且仅当两次称序和相同。]

#numberedeq("598")[$ 1 + \( kappa + gamma e \)^2 = i W quad arrow.l.r.double quad i = I . $]

#strong[证明。] 消元给出 $I W = 1 + \( kappa + \| m_B \| \)^2 + v_B$。配平用已知负载比较，不读旧参照。由 $W > 0$ 得等价性。通过检验后，非负根唯一。

#numberedeq("599")[$ e_kappa = frac(sqrt(i W - 1) - kappa, gamma) = frac(sqrt(\( kappa + \| m_B \| \)^2 + v_B) - kappa, gamma) . $]

这里消去的是读出项。装置对曲率、伸缩和空间体积的影响全部保留。$kappa$ 是可复现实验参数，其数值没有被守恒律选定。
]

#pagebreak()

// G.7　读数随装置变化时
#sheet(12.55pt,9.65pt,13.8pt)[
#show math.equation.where(block:true):set text(size:12.45pt, fill:deep)
#show math.equation.where(block:true):set block(above:8pt,below:8pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:8pt,below:8pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:8pt,below:8pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:5.5pt)
  #t]
== G.7　读数随装置变化时
#graphic("figures/reaction-balances.svg")[图 38　应力涨落改变两个收益。两档增益消去显式的应力项。]

在图 38 中，取 $m_B = 1 \, med v_B = 1 \/ 5 \, med "Var" T = 1 \/ 4 \, med kappa = 1 \, med b = 0$。左图的几何零点为 $- 1$。扫过不同平均应力时，保持几何数据固定，以分离仪器效应。图中的水平读数是一次控制实验，不能把它当作耦合运动方程的解。

#statement[#strong[定理 193（任意覆盖与静态推论）。] 若扫描测度推前为固有体积，记录器满足附录 F 的简单函数规则与单调连续性，且被积量可测，所有通过检验的扫描都给出]

#numberedeq("600")[$ E_kappa = integral_Sigma e_kappa thin d V med in \[ 0 \, oo \] . $]

#strong[证明。] 逐点代入解码式并推前测度。若开区间内同一标记下所有方向的空间长度恒定，则 $H = 0$，空间曲率和体积不变。故经过称序检验的总量相同。可变的钟速、扫描次序及装置涨落均未被固定。有限性另须证明。

== G.8　物理隔离能推出哪种辨识性？
考虑状态空间上的运动方程。在同一系统边界上列出所有外部作用，要求外端口的完整输入 $u$ 逐时为零。允许内部有任意交换。相同的净功率可以来自不同外力，单独测量功率不足以检查这个条件。

#numberedeq("601")[$ dot(x) = F \( x \) + u \, #h(2em) u \( t \) = 0 \, quad t in J . $]

#statement[#strong[定理 194（从隔离到完整相态的辨识）。] 若 $J$ 是开区间，$F$ 沿一条解处处为 $C^1$，则两条隔离解在一点相遇就必在整个区间重合。历史只按整条曲线是否相同来区分。]

#strong[证明。] 零端口使两条解满足同一内部方程。局部利普希茨估计使重合时刻的集合开，连续性使它闭。区间连通性给出结论。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Flow.lean#L70")[局部存在性]可在初始点附近单独检查。

还要证明实验能从读数恢复相态。对量子制备，这指重复制备的概率律可以区分。非正交的未知单份样品通常不能无误判别。以下用爱因斯坦方程求出判别所需的几何数据，并给出不足时的成对反例。
]

#pagebreak()

// G.9　量子装置对三个方向做功
#sheet(13.25pt,12.75pt,18.91pt)[
#show math.equation.where(block:true):set text(size:12.45pt, fill:deep)
#show math.equation.where(block:true):set block(above:8pt,below:8pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:8pt,below:8pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:8pt,below:8pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:5.5pt)
  #t]
== G.9　量子装置对三个方向做功
在坐标周期为一的平坦三维环面上，取共动固有时和 $gamma = ℏ = 1$。下标 $i$ 遍历三个正交方向。每个矩阵 $A_i$ 都是固定的厄米矩阵，彼此可以不对易。取

#numberedeq("602")[$ d s^2 & = - d t^2 + sum_i a_i^2 thin d x_i^2 \, quad Y_i = 1 \/ a_i \, quad n = product_i Y_i = 1 \/ V \,\ K & = A_0 + sum_i Y_i A_i = K_0 thin 1 + k dot.op sigma \, #h(2em) U = chevron.l K chevron.r_r . $]

#strong[固定态虚功假设]

在短时标尺变形时，先冻结制备，取能级对对数长度的负导数作为广义力，再以现有体积相除。把同一装置的平均密度和三个压力代入引力方程。假设无非对角应力。这项局部假设给出独立的测量方案。

#numberedeq("603")[$ rho = n U \, #h(2em) p_i = - n thin partial_(log a_i) U \|_r = n Y_i chevron.l A_i chevron.r_r \, #h(2em) T = n Y_1 A_1 . $]

生成元的标量部分要通过引力源标定。只做自旋进动实验看不到这一部分。接下来把 $r$ 的运动也放回计算，检验虚功与实际运动是否相容。

== G.10　解的存在与引力约束的传播
记 $h_i = dot(a)_i \/ a_i \, med theta = sum h_i \, med Q = sum_(i < j) h_i h_j$。取内部方程和一个初始约束

#numberedeq("604")[$ dot(Y)_i & = - h_i Y_i \, quad dot(r) = 2 k times r \, quad Q \( t_0 \) = rho \( t_0 \) \,\ dot(h)_i & = - theta h_i + p_i + 1 / 2 \( rho - sum_j p_j \) . $]

#statement[#strong[定理 195（局部耦合解）。] 每个 $Y_i > 0 \, med \| r \| lt.eq 1 \, med Q = rho$ 的初值都有唯一的局部解，满足全部正交标架爱因斯坦分量。相同初值的隔离历史在公共区间重合。]

#strong[证明。] 右端为多项式。局部存在唯一，缩短区间可保持正尺度。自旋导数垂直于 $r \, k$，于是自旋模不变，且 $k dot.op dot(r) = 0$。直接求导得到

#numberedeq("605")[$ dot(U) = - V sum_i h_i p_i \, #h(2em) dot(rho) = - theta rho - h dot.op p \, #h(2em) \( Q - rho \)^dot.op = - 2 theta \( Q - rho \) . $]

零解唯一，故约束传播。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Tensor.lean#L37")[逐分量展开]给出法向分量 $Q$，三个空间对角元为 $p_i + Q - rho$，非对角元为零。这里局部源方程来自运动和虚功，未假设总能量守恒。
]

#pagebreak()

// G.11　仅凭过去的标尺读数
#sheet(13.13pt,12.28pt,18.0pt)[
#show math.equation.where(block:true):set text(size:12.45pt, fill:deep)
#show math.equation.where(block:true):set block(above:8pt,below:8pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:8pt,below:8pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:8pt,below:8pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:5.5pt)
  #t]
== G.11　仅凭过去的标尺读数
在区间内时刻 $t$，观察 $Y$ 直到并包括该时刻。用左导数逐次计算 $h_i = - dot(Y)_i \/ Y_i$ 和 $dot(h)_i$。由爱因斯坦张量的空间分量读压力。取互异的循环下标 $i \, j \, k$，整理为

#numberedeq("606")[$ p_i = - \( dot(h)_j + dot(h)_k + h_j^2 + h_k^2 + h_j h_k \) \, quad q_i = frac(p_i, n Y_i) \, quad cal(J) = \( Y \, h \, dot(h) \, dot(q) \) . $]

取实权 $w$，令 $sum_i w_i A_i = A_w^0 thin 1 + u dot.op sigma$。解码所需的三个数都是几何量或实验常数。

#numberedeq("607")[$ A = Q \/ n - K_0 = k dot.op r \, quad B = w dot.op q - A_w^0 = u dot.op r \, quad C = w dot.op dot(q) = 2 \( u times k \) dot.op r . $]

#statement[#strong[定理 196（显式恢复隐含自旋）。] 若 $u times k eq.not 0$，几何记录决定自旋和整条隔离历史。]

#numberedeq("608")[$ r = frac(\( \| u \|^2 A - k dot.op u thin B \) k + \( \| k \|^2 B - k dot.op u thin A \) u + \( C \/ 2 \) u times k, \| u times k \|^2) . $]

#strong[证明。] 分别与三个基向量取内积。分母只用已知数据。由左导数的局部性，相同过去给出相同记录。恢复相态后应用唯一性。只要过去曾有一次非零响应，#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Family.lean#L59")[整段过去]就足以区分历史。

== G.12　一次因果记录的充要条件
记 $v_i$ 为 $A_i$ 的泡利向量。固定装置常数和三个正的逆周期 $Y$，容许一切相容的初速度和量子态。这一量词排除了仅因预先限制制备集合而产生的可辨识性。量子可观测性的相关问题见文献 59。

#statement[#strong[定理 197（可观测性判据）。] 一次 $cal(J)$ 能在所有这类局部隔离解中区分历史，当且仅当]

#numberedeq("609")[$ \( exists thin i \, med v_i times k eq.not 0 \) quad or quad det \( v_1 \, v_2 \, v_3 \) eq.not 0 . $]

#strong[证明。] 前项等价于存在可用的实权，由显式反演即得。后项直接从三项压力解出自旋，即使 $k = 0$ 也成立。

两项均失败时，若 $k eq.not 0$，所有 $v_i$ 都平行于它。若 $k = 0$，三个压力向量张成真子空间。两种情况下均取垂直于全部这些向量的单位向量 $r$，令

#numberedeq("610")[$ r_plus.minus = plus.minus r \, #h(2em) h = \( 1 \, n K_0 \, 0 \) \, #h(2em) Q = rho = n K_0 . $]

两态压力相同，所有 $v_i dot.op dot(r)$ 为零。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Branches.lean#L25")[局部存在定理]将它们实现为不同历史。结论只涉及指定阶数的记录。更早的记录仍可能区分这两条解。
]

#pagebreak()

// G.13　数值病态与概率律的恢复
#sheet(12.28pt,9.01pt,12.93pt)[
#show math.equation.where(block:true):set text(size:12.45pt, fill:deep)
#show math.equation.where(block:true):set block(above:8pt,below:8pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:8pt,below:8pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:8pt,below:8pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:5.5pt)
  #t]
== G.13　数值病态与概率律的恢复
#statement[#strong[定理 198（准确可辨不保证稳定）。] 取 $k = \( 0 \, 0 \, 1 \) \, med u = \( g \, 0 \, 1 \)$ 和 $r_plus.minus = \( 0 \, plus.minus 1 \, 0 \)$。任意非零 $g$ 都允许恢复，然而仅有微小的斜率差。]

#numberedeq("611")[$ \| u times k \|^2 = g^2 \, #h(2em) A_plus.minus = B_plus.minus = 0 \, #h(2em) C_plus.minus = minus.plus 2 g . $]

#strong[证明。] 代入三个内积即可。两态的欧氏距离恒为二，故反演在此族上没有统一的有限利普希茨常数。

#statement[#strong[定理 199（从点历史到任意历史概率律）。] 在标准博雷尔历史空间上，要求各时刻的相态可测。若每个受检时刻在所有历史上都通过满秩判据，则对任意两个历史概率律 $mu \, eta$，因果记录保留全部有界可测预测收益。]

#numberedeq("612")[$ I \( \( cal(J)_t \)_(*) mu \, \( cal(J)_t \)_(*) eta \) = I \( mu \, eta \) \, #h(2em) I \( mu \, eta \) > 0 med arrow.l.r.double med mu eq.not eta . $]

#strong[证明。] 记录在解上等于相态的显式可测函数。可测单射在其像上有可测逆。按两个方向搬运预测函数即得等式。两种概率律不同就存在区分它们的事件，以其指示函数缩放作评分即可得到正收益。

== G.14　装置压力的下一阶响应
取泡利矩阵 $X \, Y \, Z$，这里 $Y$ 专指矩阵。令逆周期全部为一，装置矩阵和初值为

#numberedeq("613")[$ A_0 = 0 \, med \( A_1 \, A_2 \, A_3 \) = \( 1 + X \, 1 + Y \, 1 \) \, quad h = \( 0 \, 1 \, 3 \) \, quad r_plus.minus = \( 0 \, 0 \, plus.minus 1 \) . $]

#statement[#strong[定理 200（相同加速度与不同的力响应）。] 两条实际解起初具有相同的标尺、伸缩率、加速度、平均压力和各压力方差，下一阶力响应相反。]

#numberedeq("614")[$ p = \( 1 \, 1 \, 1 \) \, quad dot(h) = \( 1 \, - 3 \, - 11 \) \, quad "Var" T = 1 \, quad dot(q)_plus.minus = plus.minus \( 2 \, - 2 \, 0 \) . $]

#strong[证明。] 代入 $k = \( 1 \, 1 \, 0 \)$。进动使自旋立刻产生相反横向分量。又因第二个逆周期严格为正，第一压力臂始终有非零横向响应。两解在公共区间内都满足 $rho = sum p_i \, med p_i gt.eq 0$。

#graphic("figures/reaction-twins.svg")[图 39　共同起点附近的归一压力和第一方向伸缩率。实线和虚线对应相反的初始自旋。]
]

#pagebreak()

// G.15　从称序和到各向异性的引力总量
#sheet(13.25pt,12.74pt,18.89pt)[
#show math.equation.where(block:true):set text(size:12.45pt, fill:deep)
#show math.equation.where(block:true):set block(above:8pt,below:8pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:8pt,below:8pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:8pt,below:8pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:5.5pt)
  #t]
== G.15　从称序和到各向异性的引力总量
在环面上，$C = 0$，方向伸缩率的余子式等于两两乘积。设

#numberedeq("615")[$ b = \( h_2 h_3 \, h_3 h_1 \, h_1 h_2 \) \, quad Q = sum b_i \, quad v_B = 6 / 5 \( \| b \|^2 - Q^2 \/ 3 \) \, quad V = product a_i . $]

#statement[#strong[定理 201（耦合系统的跨时读数）。] 取不同的两种历史概率律，在每个受检时刻都有非对易响应。旧称序和 $i$ 可用于另一个时刻和另一套读出设置。对任一实际分支有]

#numberedeq("616")[$ E_kappa = V / gamma \( sqrt(i W - 1) - kappa \) = V / gamma (sqrt(\( kappa + \| Q \| \)^2 + v_B) - kappa) . $]

#strong[证明。] 隔离和方程正则性给出历史唯一性，力的横向响应给出观测单射，概率律的恢复给出正的共同参照。逐点消去应力读出项，代入几何恒等式，乘以实际体积即可。初值引力约束还给出以下可检验的差额，取 $gamma = 1$。

#numberedeq("617")[$ E_kappa gt.eq \| U \| \, #h(2em) \( E_kappa - \| U \| \) \( E_kappa + \| U \| + 2 kappa V \) = V^2 v_B . $]

这项差额来自指定的各向异性标定。它未给出独立于标定的引力能量密度。

== G.16　只用一个局部比特时的预测
另取一族装置，要求 $k$ 始终沿第三轴。自旋与绕该轴旋转半周的镜像 $macron(r) = \( - r_1 \, - r_2 \, r_3 \)$ 在此共同生成元下演化。对这对制备作局部称序测量。

#statement[#strong[定理 202（轴向族的源恢复）。] 令 $nu = \| r \|^2$，用初始纵向分量的符号 $epsilon.alt$ 指定分支。对任意初始参考时刻 $s$ 和受检时刻 $t$ 有]

#numberedeq("618")[$ I_s = I_t = 1 / 2 \( r_1^2 + r_2^2 \) \, #h(2em) r_3 \( t \) = epsilon.alt sqrt(nu - 2 I_s) . $]

#numberedeq("619")[$ U \( t \) = K_0 \( Y \( t \) \) + k_3 \( Y \( t \) \) thin epsilon.alt sqrt(nu - 2 I_s) \, #h(2em) Q \( t \) = U \( t \) \/ V \( t \) . $]

#strong[证明。] 进动保持 $nu$。由布洛赫球最优式得横向和，纵向分量的平方固定，连续性固定符号。代回引力约束和三尺度公式即可。若不独立给出纯度，#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Latitude.lean#L67")[不同纵向分量]可有同一正称序和。

这里的任务可以只区分自旋。若压力臂也全沿轴，几何可能看不到横向相位。局部和守恒与几何能区分一切历史是两种可以分别验证的性质。
]

#pagebreak()

// G.17　能量变化率需要哪些数据？
#sheet(13.21pt,12.53pt,18.53pt)[
#show math.equation.where(block:true):set text(size:12.45pt, fill:deep)
#show math.equation.where(block:true):set block(above:8pt,below:8pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:8pt,below:8pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:8pt,below:8pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:5.5pt)
  #t]
== G.17　能量变化率需要哪些数据？
#statement[#strong[定理 203（一般非对易装置的功率）。] 取 $kappa gt.eq 0 \, med Q > 0$，无需共同自旋轴。已知三个尺度、三个伸缩率及各方向压力，就能确定该标定的功率。]

#numberedeq("620")[$ dot(Q) & = - theta Q - h dot.op p \, #h(2em) dot(b)_i = dot(h)_j h_k + h_j dot(h)_k \,\ dot(v)_B & = 12 / 5 \( b dot.op dot(b) - Q dot(Q) \/ 3 \) . $]

#numberedeq("621")[$ dot(E)_kappa = theta E_kappa + V / gamma thin frac(2 \( kappa + Q \) dot(Q) + dot(v)_B, 2 sqrt(\( kappa + Q \)^2 + v_B)) . $]

#strong[证明。] 用传播后的引力约束和已推出的密度导数。对每个乘积求导，以内部方程代入 $dot(h)_i$。再用 $dot(V) = theta V$ 和正根求导法则。迹变号或根为零时，应回到代数读数。

当 $v_B = 0$ 且 $gamma = 1$ 时，非负二次型在零点导数也为零，于是恢复 $dot(E) = - V h dot.op p$。一般情况下，即使在单一时刻给出全部几何一阶数据，也可能缺少预报未来所需的压力分布。下面给出能通过单比特层析的反例。

== G.18　同一密度矩阵的不同引力预言
对前述三方向装置，保持共同初始标尺和 $h = \( 0 \, 1 \, 3 \)$。每次以相同概率制备下面一对纯态之一，让各次实际制备分别产生各自的经典时空。这是逐次制备的半经典假设。若改用未分解的平均密度矩阵统一求源，所得运动方程不同。

#numberedeq("622")[$ r_plus.minus = plus.minus \( d \, - d \, z \) \, #h(2em) 2 d^2 + z^2 = 1 \, #h(2em) 1 / 2 \( rho_(+) + rho_(-) \) = 1 / 2 thin 1 . $]

#statement[#strong[定理 204（初始功率的分布）。] 所有成员起初的尺度、伸缩率和引力读数相同。在 $kappa = 0$ 时，功率一般不同。以下各式先写正号一支，负号一支将 $d$ 换成 $- d$。]

#numberedeq("623")[$ dot(h) & = \( 1 + d \, - 3 - d \, - 11 \) \, quad dot(Q) = - 16 + d \, quad dot(v)_B = - 528 \/ 5 - 24 d \,\ E_0 \( 0 \) & = 9 \/ sqrt(5) \, #h(2em) dot(E)_0 \( 0 \) = - \( 4 + d \) sqrt(5) . $]

#strong[证明。] 代入三个压力 $1 + d \, 1 - d \, 1$ 即得。平均斜率相同，变的是斜率的方差。一般偏置下，斜率对 $d$ 的系数为 $\( kappa - 9 \) \/ sqrt(\( kappa + 3 \)^2 + 36 \/ 5)$。在 $kappa = 9$ 这个一阶实验失效，见符号复算第 18 组。
]

#pagebreak()

// G.19　对所有充分小的非零时间成立
#sheet(12.17pt,8.43pt,12.01pt)[
#show math.equation.where(block:true):set text(size:12.45pt, fill:deep)
#show math.equation.where(block:true):set block(above:8pt,below:8pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:8pt,below:8pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:8pt,below:8pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:5.5pt)
  #t]
== G.19　对所有充分小的非零时间成立
比较轴向制备 $\( d \, z \) = \( 0 \, 1 \)$ 和倾斜制备 $\( 1 \/ sqrt(2) \, 0 \)$。两者都给出完全混合的单份量子态。定义仅用两次引力读数的事件

#numberedeq("624")[$ Z_t = (frac(E_0 \( t \) - 9 \/ sqrt(5), t) + 4 sqrt(5))^2 \, #h(2em) cal(A)_t = { Z_t > 1 } . $]

#statement[#strong[定理 205（单份量子态的预报误差）。] 存在共同的去心时间邻域，使事件的概率在轴向族为零，在倾斜族为一。任意只用单份密度矩阵和时间预报该概率的规则，最坏绝对误差至少为 $1 \/ 2$。]

#strong[证明。] 两个分支上 $Z_t arrow.r 5 d^2$。两组极限为 $0 \, 5 \/ 2$，分居阈值两侧。对有限个分支取邻域的交。因预测输入相同，三角不等式给出误差界。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Preparation.lean#L77")[量词顺序]允许预报器随时间改变。

#graphic("figures/reaction-events.svg")[图 40　在四条解上计算功率事件。横线为判别阈值。]

== G.20　怎样复核这项反例
#strong[同一初值的两种积分]

分别用实布洛赫方程和复态矢方程积分，各步均更新应力和标尺。取 $t = 10^(- 3)$，下表仅列舍入值。完整数据见 REACTION.txt。

#figure(
  align(center)[#table(
    columns: (1fr,1.45fr,1.45fr),
    align: (left,right,right,),
    table.header([$r$], [$E_0$], [$Z_t$],),

    [轴向正], [4.01600600], [0.00077907],
    [轴向负], [4.01601044], [0.00104683],
    [倾斜正], [4.01443830], [2.37093189],
    [倾斜负], [4.01757997], [2.56601710],
  )]
  , kind: table
  )

#strong[实验能否读出制备标签？]

若同一隐藏标签控制两份制备，则 $X ⊗ X$ 的期望是 $d^2$，可区分两种方案。若每份独立重抽标签，期望为零。单份层析无法判定应采用哪种重复实验。第 19 组符号复算核对这两个条件期望。

系综分解与非线性动力学见文献 56--58。以上预言检验指定耦合，不能据此推断可以超光速通信。
]

#pagebreak()

// G.21　让延迟分支中的量子装置真正引力化
#sheet(13.1pt,12.08pt,17.68pt)[
#show math.equation.where(block:true):set text(size:12.45pt, fill:deep)
#show math.equation.where(block:true):set block(above:8pt,below:8pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:8pt,below:8pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:8pt,below:8pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:5.5pt)
  #t]
== G.21　让延迟分支中的量子装置真正引力化
附录 F 的延迟解留下一个问题。加入有非零能级差、应力涨落和连续进动的装置后，原有的不可辨识性是否消失？考虑平坦封闭三维环面上的均匀标量场 $phi.alt$，动能为 $y^2 \/ 2 \, med y = dot(phi.alt)$。把全部势能交给装置。

#numberedeq("625")[$ T = V \( phi.alt \) \( 3 / 4 thin 1 + 1 / 2 Z \) \, quad K = a^3 T \, quad L \( r \) = 3 / 4 + 1 / 2 r_3 \, quad chevron.l T chevron.r = L \( r \) V . $]

#statement[#strong[定理 206（实际交换与固定态虚功）。] 对任意满足下列内部方程的解，$L$ 沿解不变，且装置与场的瞬时交换由势的导数确定。]

#numberedeq("626")[$ rho & = y^2 \/ 2 + L V \, quad p = y^2 \/ 2 - L V \, quad 3 h^2 = rho \, quad 2 dot(h) = - 3 h^2 - p \,\ dot(a) & = h a \, quad dot(y) = - 3 h y - L V' \( phi.alt \) \, quad dot(r) = a^3 V thin e_3 times r . $]

#strong[证明。] 固定态对体积求负导数给出 $- L V$，对标量场求导给出力的相反数。轴向进动保持 $r_3$，故

#numberedeq("627")[$ partial_t chevron.l T chevron.r = L V' y \, #h(2em) partial_t \( y^2 \/ 2 \) = - 3 h y^2 - L V' y \, #h(2em) dot(rho) = - 3 h \( rho + p \) . $]

== G.22　平滑运动与不唯一的未来
记 $L_j \( x \) = x \( - log \| x \| \)^j$，在零点连续延拓。取附录 F 中的同一个势

#numberedeq("628")[$ f = - 6 - \( 2 x L_2 + 2 x L_1 + x^2 \) \/ 8 \, #h(2em) V = 3 f^2 - L_2^2 \/ 2 gt.eq 36 . $]

势为 $C^1$，但 $V' = - 3 f L_2 - L_4 + 2 L_3$ 在零点非局部利普希茨，因为 $\| V' \( x \) \/ x \|$ 无界。对每个释放时刻 $b gt.eq 0$ 定义

#numberedeq("629")[$ phi.alt_b \( t \) & = cases(delim: "{", 0 & t lt.eq b \,, exp \( - 1 \/ \( t - b \) \) & t > b \,) #h(2em) h_b = f \( phi.alt_b \) \, quad a_b = exp integral_0^t h_b thin d t \,\ Theta_b & = integral_0^t a_b^3 V \( phi.alt_b \) thin d t \, #h(2em) r_b = \( sqrt(3) / 2 cos Theta_b \, sqrt(3) / 2 sin Theta_b \, 1 / 2 \) . $]

#statement[#strong[定理 207（量子装置不可删去）。] 这些解满足占优能量条件，进动从不停顿。移去装置后，原引力约束在每个时刻都失败。]

#numberedeq("630")[$ chevron.l T chevron.r = V gt.eq 36 \, #h(2em) "Var" T = 3 V^2 \/ 16 \, #h(2em) \| dot(r) \| = sqrt(3) thin a_b^3 V \/ 2 > 0 . $]

#strong[证明。] 代入 $L = 1 \, med y = L_2 \( phi.alt_b \) \, med f' = - L_2 \/ 2$，逐项得到闭合方程。正势与非负动能保证 $rho gt.eq \| p \|$。同一势同时进入进动、力和曲率。
]

#pagebreak()

// G.23　即使保留过去的全部导数
#sheet(12.64pt,10.19pt,14.7pt)[
#show math.equation.where(block:true):set text(size:12.45pt, fill:deep)
#show math.equation.where(block:true):set block(above:8pt,below:8pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:8pt,below:8pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:8pt,below:8pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:5.5pt)
  #t]
== G.23　即使保留过去的全部导数
取 $0 lt.eq b < c$。在时刻 $s$ 把度规标尺、伸缩率、标量及速度、装置相位和自旋的全部过去值与每一阶时间导数记作 $R_b \( s \)$。

#statement[#strong[定理 208（完整因果记录仍可分支）。] 同一个无外端口的系统容许]

#numberedeq("631")[$ R_b \( s \) = R_c \( s \) quad \( s lt.eq b \) \, #h(2em) 3 h_b \( c \)^2 > 3 h_c \( c \)^2 . $]

#strong[证明。] 直到 $b$，两支都取 $phi.alt = 0 \, med h = - 6 \, med a = e^(- 6 t)$。角速度和相位相同。光滑性将各阶导数的相等延续到端点。在 $c$，第一支标量为正，第二支仍为零，代入 $f$ 即得严格不等式。

#graphic("figures/reaction-delayed.svg")[图 41　延迟时间为零和一的两条闭合解。共同过去包含正在进动的量子装置。]

这项反例使用平滑的轨道和有限的局部读数。它的关键是力在分支点的正则性。若只研究具有良定初值问题的模型，可以排除它，但仍要单独证明读出可辨识。

== G.24　重新定义两个量能否消除反例？
#statement[#strong[定理 209（忠实因果测量的限制）。] 允许两种评分任意依赖时刻、完整过去、非线性伸缩张量和装置反作用。只要求它们的和 $F_t$ 对相同记录为零，对不同记录严格为正。上述两条解必使这个和发生变化。]

#numberedeq("632")[$ F_s \( R_b \( s \) \, R_c \( s \) \) = 0 < F_c \( R_b \( c \) \, R_c \( c \) \) #h(2em) \( s lt.eq b \) . $]

#strong[证明。] 在共同过去，函数的两个实参完全相同。在 $c$，引力标量已经不同。对具体的等先验点制备，最优预测从猜测变为完全正确。取实际应力和几何，无论怎样选设置都给出

#numberedeq("633")[$ \( S + O \)_s = 0 \, #h(2em) \( S + O \)_c = 1 / 2 . $]

允许释放时刻遍历自然数，则零时刻所有过去相同。任意有限附加标签都有碰撞，不能恢复分支。若以完整未来标号，或者所有制备都赋相同数，便失去这里要求的因果性或忠实性。这个证明限定了测量的性质，没有排除一切数学不变量。
]

#pagebreak()

// G.25　封闭无边界宇宙中的正面结果
#sheet(13.39pt,13.3pt,19.98pt)[
#show math.equation.where(block:true):set text(size:12.45pt, fill:deep)
#show math.equation.where(block:true):set block(above:8pt,below:8pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:8pt,below:8pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:8pt,below:8pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:5.5pt)
  #t]
== G.25　封闭无边界宇宙中的正面结果
在单位三维球面上取标准圆度规 $d Omega_3^2$，总体积系数 $V_(*) = 2 pi^2$。仍用 $gamma = ℏ = 1$。令 $a$ 是唯一的空间尺度，$v$ 是有符号的半径变化率。选择一个能级差随半径线性增长的集体装置。

#numberedeq("634")[$ d s^2 & = - d t^2 + a^2 d Omega_3^2 \, quad K = V_(*) a \( 3 thin 1 + Z \) \,\ T & = K \/ \( V_(*) a^3 \) \, #h(2em) rho = \( 3 + r_3 \) \/ a^2 . $]

固定态虚功给出 $p = - rho \/ 3$。先将这个结果留作独立检验。只要求 $a > 0$，在开区间上满足

#numberedeq("635")[$ dot(a) = v \, #h(2em) dot(r) = 2 V_(*) a thin e_3 times r \, #h(2em) frac(3 \( 1 + v^2 \), a^2) = chevron.l T chevron.r . $]

前两式是运动学和零端口自旋方程。末式是法向引力约束，直接包含装置。只需一时刻制备在布洛赫球内。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Orbit.lean#L41")[球内条件会传播]。还没有给定加速度、压力方程、匀速轨道或能量随时间的规律。

== G.26　由称序和确定纵向引力源
在同一时空中制备 $r$ 及其半周镜像。它们具有相同的纵向投影、密度、压力和各应力矩。对同一几何的共同演化可以实际实现。

#statement[#strong[定理 210（由引力约束选定根号符号）。] 记 $nu_s = \| r \( s \) \|^2$，使用任意设置测得 $I_s$。任意时刻 $t$ 的装置引力源及其涨落满足]

#numberedeq("636")[$ I_s = I_t = 1 / 2 \( r_1^2 + r_2^2 \) \, quad nu_s = nu_t \, #h(2em) nu_s - 2 I_s = r_3 \( t \)^2 . $]

#numberedeq("637")[$ r_3 \( t \) = sqrt(nu_s - 2 I_s) = 3 v \( t \)^2 \, #h(2em) a \( t \)^4 "Var" T \( t \) = 1 - nu_s + 2 I_s . $]

#strong[证明。] 零外端口和共同进动给出两个不变量。以纵向平方为差，符号由 $r_3 = 3 v^2 gt.eq 0$ 选定。最后利用 $Z^2 = 1$。纯度可独立测量，因为 $"tr" rho_r^2 = \( 1 + nu \) \/ 2$。若制备纯，自旋模这一输入可直接固定为一。

此处不要求 $I_s > 0$。源公式没有用称序和作除数，即使镜像重合也有意义。要用四次发送做交叉检验，则仍需正的参照。
]

#pagebreak()

// G.27　从称序到引力总量的完整推导
#sheet(13.17pt,12.38pt,18.25pt)[
#show math.equation.where(block:true):set text(size:12.45pt, fill:deep)
#show math.equation.where(block:true):set block(above:8pt,below:8pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:8pt,below:8pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:8pt,below:8pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:5.5pt)
  #t]
== G.27　从称序到引力总量的完整推导
#statement[#strong[定理 211（圆球宇宙的能量与半径）。] 对任意 $kappa gt.eq 0$，体积标定在每个事件给出同一个正、有限的数，并且]

#numberedeq("638")[$ E_kappa \( t \) & = V_(*) a \( t \) #scale(x: 120%, y: 120%)[\(] 3 + sqrt(nu_s - 2 I_s) #scale(x: 120%, y: 120%)[\)]\  & = 3 V_(*) a \( t \) \( 1 + v \( t \)^2 \) = chevron.l K \( a \( t \) \) chevron.r_(r \( t \)) . $]

#strong[证明。] 在三个相等的方向上代入 $C = a^(- 2) 1 \, med H = \( v \/ a \) 1$。于是 $m_B = 3 \( 1 + v^2 \) \/ a^2 > 0 \, med v_B = 0$，配平普遍化为 $e_kappa = m_B$。乘固有体积并代入独立取得的纵向源。与装置能级期望的相等来自法向方程，没有将二者相加。

#numberedeq("639")[$ frac(E_kappa \( t \), E_kappa \( s \)) = frac(a \( t \), a \( s \)) \, #h(2em) a med upright("constant") med arrow.r.double med E_kappa = 6 pi^2 a . $]

右式是本模型的静态结论。两次实验间的倍率来自已证明不变的称序和及纯度。若略去法向引力方程，单有两个不变量无法标定系数。若只保留引力约束，两个事件的极化也未必相同。

== G.28　用不相干的两个初值查循环
现在暂时删去全部运动方程。取两个独立事件，各自只满足法向引力约束。两次测量的半径和速度无需相同。

#statement[#strong[定理 212（逐事件的双向关系）。] 在相同纯度下，称序和相等当且仅当能量与半径之比相等。在相同称序和下，该比值相等当且仅当纯度相等。]

#numberedeq("640")[$ I = 1 / 2 [nu - (frac(E_kappa, V_(*) a) - 3)^2] \, #h(2em) frac(E_kappa, V_(*) a) - 3 gt.eq 0 . $]

#strong[证明。] 代数消去 $r_3$。由非负性可逆向开方。取相同的 $a = 1$ 和两组相容的初值

#numberedeq("641")[$ \( v \, r \) = \( 1 \/ 4 \, \( 1 \/ 2 \, 0 \, 3 \/ 16 \) \) \, #h(2em) \( 1 \/ 2 \, \( 1 \/ 2 \, 0 \, 3 \/ 4 \) \) . $]

二者 $I = 1 \/ 8$，但能量不同。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Pointwise.lean#L80")[独立初值检验]排除了仅靠称序和与半径在所有混合态上确定能量的可能。

另一方面，自旋方程也可直接给出纵向分量不变。这条替代推导说明了称序实验的物理用途。它把守恒参数变成可测的横向预测收益，而不声称只有这一种证明。
]

#pagebreak()

// G.29　从法向约束到全部空间方程
#sheet(12.85pt,10.6pt,15.2pt)[
#show math.equation.where(block:true):set text(size:12.45pt, fill:deep)
#show math.equation.where(block:true):set block(above:8pt,below:8pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:8pt,below:8pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:8pt,below:8pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:5.5pt)
  #t]
== G.29　从法向约束到全部空间方程
#statement[#strong[定理 213（匀速是推论）。] 在前述圆球轨道上，速度本身恒定。由此得到的轨道自动满足固定态虚功所预言的三个空间方程。]

#strong[证明。] 上述极化公式给出 $v^2$ 恒定。即使事先没有要求 $v$ 连续，它也是可微半径的导数。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Coast.lean#L31")[达布性质]禁止其在非零的两个相反值之间跳跃。故存在常数 $A \, v$，使

#numberedeq("642")[$ a = A + v t \, #h(2em) dot.double(a) = 0 \, #h(2em) cal(G)_(i i) = - frac(1 + v^2 + 2 a dot.double(a), a^2) = - rho \/ 3 = p . $]

末式在正交标架中成立，其余混合分量为零。再求体积和能量的导数，得到

#numberedeq("643")[$ dot(V) = 3 V_(*) a^2 v \, #h(2em) dot(E)_kappa = - p dot(V) . $]

若任一时刻 $v = 0$，整个区间上静态。若 $v eq.not 0$，总量随半径变化，称序和仍保持不变。两者的区别在这个无边界模型中已经可以实测。

== G.30　共同演化的条件能否删去？
在 $a = A + v t > 0$ 的区间取纯态，令 $u^2 + 9 v^4 = 1$。两种横向符号给出不同自旋而引力源和几何完全相同。

#numberedeq("644")[$ Theta = V_(*) \( 2 A t + v t^2 \) \, #h(2em) r = \( u cos Theta \, u sin Theta \, 3 v^2 \) \, #h(2em) I_(upright(m i r r o r)) = u^2 \/ 2 . $]

#statement[#strong[定理 214（跨几何的局部反例）。] 比较 $A > 0$ 相同的两条解，第一条取 $\( v \, u \) = \( 0 \, 1 \)$，第二条取 $\( 1 \/ 2 \, sqrt(7) \/ 4 \)$。只读两条解上的局部自旋，称序和会升高。]

#numberedeq("645")[$ I_(upright(l o c)) \( t \) = 1 / 4 (1 - sqrt(7) / 4 cos \( V_(*) t^2 \/ 2 \)) \, #h(2em) t_(*) = sqrt(2 pi \/ V_(*)) . $]

#strong[证明。] 两相位之差为 $V_(*) t^2 \/ 2$。在零点和 $t_(*)$，余弦取相反值。若把几何也读出，两支初始速度已经不同，局部反例便不能直接用于联合实验。

#graphic("figures/reaction-sphere.svg")[图 42　半径起点为一。各自的镜像和不变，跨几何的局部和依相位差而变。]
]

#pagebreak()

// G.31　各方向静止，压力和钟速仍可变化
#sheet(13.43pt,13.62pt,20.48pt)[
#show math.equation.where(block:true):set text(size:12.45pt, fill:deep)
#show math.equation.where(block:true):set block(above:8pt,below:8pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:8pt,below:8pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:8pt,below:8pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:5.5pt)
  #t]
== G.31　各方向静止，压力和钟速仍可变化
取不可压缩介质，数密度 $n > 0$，单体能级尺度 $mu > 0$，横向振幅 $u eq.not 0$，极化 $z$ 满足 $u^2 + z^2 lt.eq 1$。单体固有体积 $w$ 由压力乘子固定。

#numberedeq("646")[$ K_(upright(a t)) & = mu \( 2 thin 1 + Z \) \, #h(2em) r = \( u cos 2 mu tau \, u sin 2 mu tau \, z \) \,\ U_(upright(a t)) & = chevron.l K_(upright(a t)) chevron.r - p \( w - 1 \/ n \) \, #h(2em) rho = n mu \( 2 + z \) . $]

在约束面乘子项为零，其负体积导数为压力。取 $rho = 3 \/ a^2$，$a$ 为正常数。考虑无边界的圆空间

#numberedeq("647")[$ d s^2 & = - N^2 d t^2 + a^2 \( d chi^2 + sin^2 chi thin d Omega_2^2 \) \,\ N & = 1 + 1 / 2 sin t cos chi \, #h(2em) tau = t + 1 / 2 \( 1 - cos t \) cos chi . $]

$1 \/ 2 lt.eq N lt.eq 3 \/ 2$，所以共动时钟始终向前。空间度规处处不变。$cos chi$ 是单位球面嵌入的高度，因而钟速光滑延拓到两极。这类零剪切法向流的背景见文献 60。

== G.32　如何排除隐藏的外部驱动
选取共动材料标记 $lambda = cos chi$。给介质一个内部相位 $psi$，其频率依压力而变，压力又取决于标记和相位。采用以下本构闭合

#numberedeq("648")[$ frac(d psi, d tau) = 3 / 2 \( 1 + p \/ rho \) \, #h(2em) p \/ rho = - 1 + frac(2, 3 \( 1 + lambda sin psi \/ 2 \)) . $]

令共同初始相位为零。由 $d tau = N d t$ 可直接检验 $psi = t$。此闭合不引入外部时间函数。这里相位是理想介质的内部变量，未给出微观材料实现。

#statement[#strong[定理 215（变压而无伸缩的精确解）。] 全体正交标架分量满足爱因斯坦方程，物质符合占优能量条件，装置的进动和密度方差处处非零。]

#numberedeq("649")[$ cal(G) = "diag" \( 3 \/ a^2 \, p \, p \, p \) \, #h(2em) p = - 3 \/ a^2 + 2 \/ \( a^2 N \) \, #h(2em) N \( rho + p \) = 2 \/ a^2 . $]

#strong[证明。] 在球坐标开片上代入法向加速度及球面半径导数。时间伸缩项全为零，空间曲率项和钟速的空间二阶导数给出上式。#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/PulseTensor.lean#L26")[标架计算]与符号组 24 的坐标计算独立。由光滑性延拓至极点。钟速范围给出 $\| p \| lt.eq rho$。
]

#pagebreak()

// G.33　没有类时平移的静态守恒
#sheet(12.85pt,10.6pt,15.2pt)[
#show math.equation.where(block:true):set text(size:12.45pt, fill:deep)
#show math.equation.where(block:true):set block(above:8pt,below:8pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:8pt,below:8pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:8pt,below:8pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:5.5pt)
  #t]
== G.33　没有类时平移的静态守恒
#statement[#strong[定理 216（时空曲率排除类时对称）。] 在 $t = 0 \, med chi = pi \/ 3$，不存在经过该事件且保持标量曲率的类时曲线段。因此不存在该处类时的局部基灵场。]

#numberedeq("650")[$ cal(R) = 12 / a^2 - frac(6, a^2 N) \, #h(2em) frac(d cal(R), d s) \|_0 = frac(3, 2 a^2) thin frac(d t, d s) \|_0 eq.not 0 . $]

#strong[证明。] 空间导数在该时刻为零。类时切向量的时间分量非零。Lean 证明沿曲线的阻碍。几何推论另用等距流保持标量曲率这一标准事实。

#statement[#strong[定理 217（两项收益变化而总量守恒）。] 装置读出焓密度 $T = n K_(upright(a t)) + p thin 1$。取 $a = mu = u = 1 \, med n = 3 \/ 2 \, med z = 0 \, med chi = pi \/ 3$ 和设置 $\( 0 \, 1 \, 0 \)$，则]

#numberedeq("651")[$ S \( 0 \) = 2 \/ 65 \, quad S \( pi \/ 2 \) = 50 \/ 1481 \, #h(2em) S + O = 1 \/ 2 \, quad E_kappa = 6 pi^2 . $]

#strong[证明。] 称序和由共同进动保持。用这个旧参照解码得到密度 $3 \/ a^2$，乘#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/RigidMass.lean#L25")[积分所得体积]给出 $6 pi^2 a$。取单位半径即得上式。

== G.34　静态结论的物理含义
#graphic("figures/reaction-pulse.svg")[图 43　沿同一条法向世界线测量。压力改变两个收益的分配，体积配平值恒定。]

#strong[能量读数有三个相互独立的入口]

首先，从空间曲率和恒定半径读取标定密度。其次，测量自旋纯度、极化符号和镜像称序和，恢复

#numberedeq("652")[$ E_kappa = V_(*) a^3 thin n mu #scale(x: 120%, y: 120%)[\(] 2 + epsilon.alt sqrt(nu - 2 I) #scale(x: 120%, y: 120%)[\)] = 6 pi^2 a . $]

第三，用不同应力增益传输对称读数，配合原参照消元。三者相同来自不同的方程，可以用来检查测量。若将钟速并入空间体积权重，便改变了这一实验的定义。

此处静态专指同一标记下所有空间方向都没有伸缩。度规并不满足通常相对论文献对静态时空的定义。这个例子直接检验这一较弱的空间条件。
]

#pagebreak()

// G.35　应力与几何处于同一量子态
#sheet(13.07pt,11.95pt,17.45pt)[
#show math.equation.where(block:true):set text(size:12.45pt, fill:deep)
#show math.equation.where(block:true):set block(above:8pt,below:8pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:8pt,below:8pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:8pt,below:8pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:5.5pt)
  #t]
== G.35　应力与几何处于同一量子态
前面的经典标尺使用平均应力。现在把几何读数 $X$ 和装置应力 $T$ 放在同一带单位的算符代数中，使用同一联合态 $omega$。让两项在平方前相加，另加非负余项 $R$。这是与独立通道不同的可执行测量。

#numberedeq("653")[$ D_(alpha ell) & = omega \[ \( X + alpha 1 + ell T \)^2 \] + R\  & = B + alpha^2 + 2 alpha x + ell^2 F + 2 ell J + 2 alpha ell f \,\ B & = omega \( X^2 \) + R \, quad x = omega \( X \) \, quad F = omega \( T^2 \) \, quad f = omega \( T \) \, quad J = 1 / 2 omega \( X T + T X \) . $]

#statement[#strong[定理 218（含相关项的称序实验）。] 取 $X = "tr" B_(upright(g e o m))$，以附录 F 的算符余子式构造几何矩阵。令 $R$ 为无迹部分各分量平方的加权期望。则]

#numberedeq("654")[$ D_(alpha ell) & = \( x + alpha + ell f \)^2 + "Var" X + R + ell^2 "Var" T + 2 ell \( J - x f \) \,\ S & = I \/ \( 1 + D_(alpha ell) \) \, quad O = I D_(alpha ell) \/ \( 1 + D_(alpha ell) \) . $]

#strong[证明。] 依次展开平方，保留乘法次序。由自伴性保证平方为正，再分别优化两个评分。即使两算符对易，纠缠也能使协方差非零。仅有两个边缘分布不足以做这项预测。

== G.36　在不断开相互作用时测关联
#statement[#strong[定理 219（六档测量）。] 若 $I > 0$，只用以下六个设置发送的对称收益，即可恢复 $I \, x \, f \, B \, F \, J$。]

#numberedeq("655")[$ \( alpha \, ell \) = \( 0 \, 1 \) \, \( 0 \, - 1 \) \, \( 0 \, 2 \) \, \( 1 \, 1 \) \, \( - 1 \, 1 \) \, \( 1 \, - 1 \) . $]

#strong[证明。] 记各次发送为 $S_1 \, dots.h \, S_6$。先对几何零点取二阶差，再记 $D_j = I \/ S_j - 1$。解相应的线性系统得

#numberedeq("656")[$ I & = frac(2, 1 \/ S_4 + 1 \/ S_5 - 2 \/ S_1) \, #h(2em) J = \( D_1 - D_2 \) \/ 4 \,\ F & = \( 2 D_3 - 3 D_1 + D_2 \) \/ 6 \, quad B = \( D_1 + D_2 \) \/ 2 - F . $]

#numberedeq("657")[$ x + f = \( D_4 - D_5 \) \/ 4 \, #h(2em) x - f = \( D_6 - D_2 - 1 \) \/ 2 . $]

因此可读协方差 $J - x f$、应力方差 $F - f^2$ 和几何总涨落 $B - x^2$。最后一个量包含余项。除非另测余项，这场实验不把它和迹的方差分开。电子增益变号不会倒转已经发生的引力作用。
]

#pagebreak()

// G.37　只传四次时，守恒起什么作用？
#sheet(12.7pt,9.96pt,14.45pt)[
#show math.equation.where(block:true):set text(size:12.45pt, fill:deep)
#show math.equation.where(block:true):set block(above:8pt,below:8pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:8pt,below:8pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:8pt,below:8pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:5.5pt)
  #t]
== G.37　只传四次时，守恒起什么作用？
#statement[#strong[定理 220（旧参照的乘性误差）。] 取 $alpha \, ell = plus.minus 1$ 的四种组合，在同一联合样品的重复制备上测量。用旧参照 $i$ 解码，实际得到]

#numberedeq("658")[$ cal(D) \( i \) = i / 8 (1 / S_(+ +) - 1 / S_(- +) + 1 / S_(+ -) - 1 / S_(- -)) = i / I thin omega \( X \) . $]

#strong[证明。] 先对几何零点取奇部，再对应力增益取偶部。线性应力项和约旦交叉项都消失。若 $I > 0$ 且 $omega \( X \) eq.not 0$，与独立的均值测量相符当且仅当称序和没变。零均值通道无法检验参照。

与经典四次协议一样，消元只移走显式读出耦合。所有影响 $omega$ 和 $X$ 的真实相互作用都仍在。非对易的装置读数可以逐点更换。若只能近似合成所需算符，附录 F 的误差与可测性要求仍须满足，见#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/QuantumScan.lean#L35")[逼近和扫描定理]。

接下来给出独立于能量方程的量子隔离条件，以判断何时确有 $i = I$。

== G.38　由短时概率缺额推出可逆性
#strong[相干振幅假设]

在包含装置和几何的含幺复 $C^(*)$ 代数中，所有输入使用同一个范数可微的传播振幅 $U$。在开区间上存在有界代数元 $L \( t \)$，有

#numberedeq("659")[$ dot(U) = L \( t \) U \, quad U \( t_0 \) = 1 \, quad partial_epsilon \[ \( 1 + epsilon L \)^(*) \( 1 + epsilon L \) \]_(epsilon = 0) = - Phi \( t \) . $]

外端口测量短时概率缺额算符 $Phi$，隔离要求它为零。单振幅和全输入测试有独立的物理内容。只知某个输入的总概率守恒，或只知一个多通道演化保迹，均不提供这些条件。

#statement[#strong[定理 221（零缺额推出双边幺正）。] 上述假设下，零端口给出]

#numberedeq("660")[$ L^(*) + L = 0 \, #h(2em) partial_t \( U^(*) U \) = 0 \, #h(2em) U^(*) U = U U^(*) = 1 . $]

#strong[证明。] 头两式由乘积求导。初值给出 $U^(*) U = 1$。在无限维下还要证明满射性。缺陷 $1 - U U^(*)$ 是投影，其范数只能为零或一。范数连续、初始为零，故连通区间上恒为零。

#strong[多分支推广。] #link("https://github.com/beiyu252/papers/blob/bdcf311a54927b7b14692ecd2b04443771701b72/symmetry-order/verification/CHANNEL.md")[短时响应补论]给出另一组充分条件。要求联合仪器按时间次序复合，短步不放大概率。在每个紧时间段上，未返回概率和每个单位探针的均方扰动分别除以步长，都一致趋于零。无需预设可微生成元或单一振幅。
]

#pagebreak()

// G.39　从可逆性到整体系综的称序守恒
#sheet(12.7pt,9.96pt,14.45pt)[
#show math.equation.where(block:true):set text(size:12.45pt, fill:deep)
#show math.equation.where(block:true):set block(above:8pt,below:8pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:8pt,below:8pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:8pt,below:8pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:5.5pt)
  #t]
== G.39　从可逆性到整体系综的称序守恒
#statement[#strong[定理 222（相干隔离下的历史辨识）。] 若允许联合代数中的全部自伴评分，则每个时刻的观测能分辨不同的初始态。对所有初始态对 $p \, q$，任意两次测量的称序和相同，即使控制臂使用另一个态 $omega$ 和不同的算符。]

#numberedeq("661")[$ Y_t = U_t Y U_t^(*) \, quad U_t^(*) Y_t U_t = Y \, #h(2em) S_t + O_t = I \( p \, q \) . $]

#strong[证明。] 对每个评分，搬运保持一阶和二阶矩，因此保持收益。逆方向同理，取上确界即得等式。若两态的输出相同，回搬全部自伴算符使初始态也相同。再应用独立优化式。没有要求 $L \( t \)$ 为常数。

这一证明涵盖满足假设的无限维代数。无界生成元的一般强连续演化、只准局部读数的实验、任意量子引力动力学，都不能直接援引此证明。短时条件也是一种动力学限制。空间没有外边界，并不保证所有输入由同一个振幅传递。

#strong[补论的证明要点。] 二分时间段，收缩性使每步缺额的界可相加。先得单位效应守恒，再由同一估计推出平方读数精确传递。复极化给出保乘积，短步足够接近恒等映射，故可逐段取逆。#link("https://github.com/beiyu252/papers/blob/bdcf311a54927b7b14692ecd2b04443771701b72/symmetry-order/verification/ClosedChannel.lean")[Lean 证明]和#link("https://github.com/beiyu252/papers/blob/bdcf311a54927b7b14692ecd2b04443771701b72/symmetry-order/verification/CHANNEL.txt")[重放记录]覆盖短时部分的 117 条具名定理，包括下节的两次扫描。

补论第 18–45 节再用 260 条具名定理检验空间极限。完整交换可把相位移到无穷远，尽管每个有限截断都可逆。对补论式（73）至（75）的局部脉冲，角速度与用时有界就能推出双向空间衰减。再由局部探针稠密和有限区域内的时间细分收敛，得到历史可辨及称序守恒。这个衰减界不保证能量可积。

== G.40　联合引力算符与体积扫描
沿用附录 F 的算符曲率 $B$，记 $Q = "tr" B$。$P \( B \)$ 表示迹平方加上无迹部分的加权平方和。取体积振幅 $D_V$，不要求它与几何或应力对易。定义

#numberedeq("662")[$ L_kappa = kappa^2 1 + P \( B \) + 2 kappa sqrt(Q^2) \, #h(2em) X = D_V^(*) sqrt(L_kappa) thin D_V - kappa D_V^(*) D_V . $]

#statement[#strong[定理 223（从零概率端口到静态扫描）。] 若初始称序和为正，联合评分可用，局部读数可测，扫描满足体积覆盖和记录规则，则经四次发送得到]

#numberedeq("663")[$ E_kappa \( t \) = integral frac(omega \( X_t \), gamma) thin d mu . $]

#strong[证明。] 将上述 $X$ 用已证明的双边幺正送入当时的读出代数。称序参照相同使四次解码准确，再应用测度推前。$mu$ 是基准测度，体积因子已经在振幅中。若同一历史代数中所有标记长度算符保持不变，则其内禀曲率和体积算符也固定，故两次总量相同。

这个静态条件强于若干长度的期望值不变。由于平方根与取平均一般不交换，可变涨落仍能改变读数。
]

#pagebreak()

// G.41　动态联合测量的功率项
#sheet(12.21pt,8.59pt,12.23pt)[
#show math.equation.where(block:true):set text(size:12.45pt, fill:deep)
#show math.equation.where(block:true):set block(above:8pt,below:8pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:8pt,below:8pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:8pt,below:8pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:5.5pt)
  #t]
== G.41　动态联合测量的功率项
#statement[#strong[定理 224（显式形变与量子演化）。] 在当前实验室坐标中，设 $X \( t \)$ 范数可微。把它拉回初始代数，则]

#numberedeq("664")[$ frac(d, d t) \( U^(*) X U \) = U^(*) \( dot(X) + \[ X \, L \] \) U . $]

#strong[证明。] 用 $L^(*) = - L$ 及乘积法则。对单个算符，这个导数为零与所有态的期望导数为零相容。若实验室算符本身恒定，导数为零当且仅当 $\[ X \, L \] = 0$。因而即便外端口关闭，也不能任取定值算符当作能量。

若 $X = X \( Y \, h \)$ 局部可微，三个逆尺度为 $Y_i$，则形变项具体为

#numberedeq("665")[$ dot(X) = D X_(\( Y \, h \)) #scale(x: 120%, y: 120%)[\(] \( - Y_i h_i \)_i \, \( dot(h)_i \)_i #scale(x: 120%, y: 120%)[\)] . $]

在平方根谱碰到零点时不可套用未经证明的可微性。上述公式是局部算符公式。把积分和时间求导交换，还需另外的控制条件。这个区别在非紧空间尤其重要。

== G.42　局部消失的信息去了哪里？
用两个量子比特代表装置 $d$ 和两种可区分的几何记录 $g$。取受控翻转 $U \| d \, g chevron.r = \| d \, g xor d chevron.r$。它使几何读数依装置而变，也使装置的相干读数依几何而变。

#numberedeq("666")[$ U^(*) Z_g U = Z_d Z_g \, #h(2em) U^(*) X_d U = X_d X_g . $]

#statement[#strong[定理 225（相位进入关联）。] 输入 $\| plus.minus chevron.r_d \| 0 chevron.r_g$。输出两态在任一单独子系统上完全相同，联合预测收益仍然最大。]

#numberedeq("667")[$ \| Phi_plus.minus chevron.r = 1 / sqrt(2) \( \| 00 chevron.r plus.minus \| 11 chevron.r \) \, quad D_(0 ell) = \( 1 + ell \)^2 \, quad S_(0 \, - 1) = 1 / 2 \, quad S_(0 \, 1) = 1 / 10 . $]

#strong[证明。] 对两个比特各自的任意矩阵取期望，结果与相位无关。联合读数 $X_d X_g$ 的结果为 $plus.minus 1$。取 $X = Z_g \, med T = Z_d$，协方差为一，代入即得。这是有限维记录模型，未把第二个比特等同于爱因斯坦场。

#graphic("figures/reaction-quantum.svg")[图 44　联合态与乘积态的读数差异，以及重复样本下的噪声。]
]

#pagebreak()

// G.43　有限样品不能无噪声地给出引力源
#sheet(13.38pt,13.39pt,20.03pt)[
#show math.equation.where(block:true):set text(size:12.45pt, fill:deep)
#show math.equation.where(block:true):set block(above:8pt,below:8pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:8pt,below:8pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:8pt,below:8pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:5.5pt)
  #t]
== G.43　有限样品不能无噪声地给出引力源
对 $N > 0$ 份独立的对角量子态 $rho_z = \( 1 + z Z \) \/ 2$，允许与未知 $z$ 无关的任意有限结果联合正算子值测量。记估计量为 $Y$，其平均响应在目标点的导数为 $g$。

#statement[#strong[定理 226（可达到的噪声下界）。] 估计量的方差满足以下不等式。若整个区间的平均读数等于圆球密度 $\( 3 + z \) \/ a^2$，则有第二个界。]

#numberedeq("668")[$ "Var" Y gt.eq g^2 \( 1 - z^2 \) \/ N \, #h(2em) "Var" hat(rho) gt.eq \( 1 - z^2 \) \/ \( N a^4 \) . $]

#strong[证明。] 以正交输入字串 $x$ 为条件，写条件均值和方差为 $f_x \, v_x$，令 $C_x = sum_i \( x_i - z \)$，其中 $x_i = plus.minus 1$。对乘积概率的多项式求导，再配方得到

#numberedeq("669")[$ "Var" Y - frac(g^2 \( 1 - z^2 \), N) = bb(E) [v_x + (f_x - bb(E) Y - g C_x \/ N)^2] . $]

按字串投影测量，输出 $\( 3 + macron(x) \) \/ a^2$ 即取等。边界纯态的下界为零。这个界适用于给定的对角族，没有涵盖任意量子应力估计。

== G.44　用恒星束缚能检验标定
沿用不可压缩自旋介质，在内部设常密度 $rho = n mu \( 2 + z \)$，表面半径为 $R$。取 $c = 8 pi G rho \/ 3$，限制 $0 < c R^2 lt.eq 3 \/ 4$。令 $s = sqrt(1 - c R^2) \, med f \( r \) = sqrt(1 - c r^2)$。由附录 F 的内外解

#numberedeq("670")[$ N = \( 3 s - f \) \/ 2 \, #h(2em) p = rho \( f - s \) \/ \( 3 s - f \) \, #h(2em) tau = N \( r \) t . $]

#statement[#strong[定理 227（有进动的束缚系统）。] 内部的纯度、极化符号和称序和与外部球面质量读数相容。外部读数严格小于固有物质能的积分。]

#numberedeq("671")[$ M = frac(c R^3, 2 G) = frac(4 pi R^3, 3) thin n mu \( 2 + epsilon.alt sqrt(nu - 2 I) \) . $]

#numberedeq("672")[$ E_(upright(p r o p e r)) - M = 4 pi rho integral_0^R r^2 \( 1 \/ f \( r \) - 1 \) thin d r med gt.eq med frac(3 c^2 R^5, 20 G) > 0 . $]

#strong[证明。] 代入场方程，得 $0 lt.eq p lt.eq rho$ 及 $N \( rho + p \) = rho s$。压力乘子不改变密度。以 $1 \/ sqrt(1 - x) gt.eq 1 + x \/ 2$ 积分即得下界。取 $c = 1 \, med R = 1 \/ 2 \, med gamma = 1$，下界为 $3 pi \/ 80$，直接积分约为 $0.136711$。
]

#pagebreak()

// G.45　把自旋源接入非静态孤立球体
#sheet(13.26pt,12.77pt,18.95pt)[
#show math.equation.where(block:true):set text(size:12.45pt, fill:deep)
#show math.equation.where(block:true):set block(above:8pt,below:8pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:8pt,below:8pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:8pt,below:8pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:5.5pt)
  #t]
== G.45　把自旋源接入非静态孤立球体
恢复任意 $G > 0$。取无压粒子，每个粒子有相同的量子制备和内部能级。采用同动坐标并令 $s = 1 + c t > 0$，把极化代入时间尺度

#numberedeq("673")[$ K_(upright(a t)) & = frac(2, 3 G) \( 2 thin 1 + Z \) \, #h(2em) c = sqrt(2 + z) \,\ r & = \( u cos \( 4 t \/ \( 3 G \) \) \, u sin \( 4 t \/ \( 3 G \) \) \, z \) . $]

能级与粒子占有体积无关，故固定态压力为零。延用附录 F 中具有真空外部的剖面，写

#numberedeq("674")[$ F \( x \) = cases(delim: "{", x - 2 x^3 \/ 3 + x^5 \/ 5 & 0 lt.eq x lt.eq 1 \,, 8 \/ 15 & x > 1 \,) #h(2em) R = F \( x \) \( s + x^2 \)^(2 \/ 3) \, quad A = partial_x R . $]

#numberedeq("675")[$ d s^2 & = - d t^2 + A^2 d x^2 + R^2 d Omega_2^2 \, #h(2em) n = F^2 F' \/ \( 4 pi A R^2 \) \,\ U & = frac(2, 3 \( s + x^2 \)) \, #h(2em) dot(R) / R = c U \, #h(2em) dot(A) / A = c \( U - 3 x R U^2 \/ A \) . $]

这里 $R$ 是面积半径，$A$ 是径向标尺。极化改变两种伸缩率。外部引力场仍在，但 $n = 0$。用到的应力参照来自球体内部，不在真空区添加试验物质。

== G.46　三种读数给出相同的守恒质量
#statement[#strong[定理 228（引力化的尘埃云）。] 该球体满足完整尘埃场方程。总球面质量正、有限且恒定，虽各方向尺度均可变化。对任意较早的参照，体内有]

#numberedeq("676")[$ M = frac(1024, 30375 G) \( 2 + epsilon.alt sqrt(nu - 2 I) \) \, #h(2em) I = u^2 \/ 2 \, quad nu = u^2 + z^2 . $]

#strong[证明。] 把 $n chevron.l K_(upright(a t)) chevron.r$ 代入爱因斯坦张量。它给出正确的法向密度和零压力。用 $4 pi A R^2$ 乘密度积分，质量原函数为 $2 c^2 F^3 \/ \( 9 G \)$。在物质边缘取值，得到上式。由外部场可独立计算

#numberedeq("677")[$ M = frac(R^3 \( c U \)^2, 2 G) = frac(R^3, 2 G) sqrt(5 / 9 \( i K_0 - 1 \)) \, #h(2em) R^6 v_B = 36 / 5 G^2 M^2 . $]

其中 $K_0$ 表示两档增益的零偏置截距，$i = I > 0$。在 $G = 1$ 时，极化分别取 $- 1 \/ 2 \, 0 \, 1 \/ 2$，质量约为 $0.050568 \, 0.067424 \, 0.084280$。在相同纯度和称序和下，改变极化符号仍可改变质量。
]

#pagebreak()

// G.47　没有物质边缘时，怎样检验收敛？
#sheet(13.2pt,12.46pt,18.44pt)[
#show math.equation.where(block:true):set text(size:12.45pt, fill:deep)
#show math.equation.where(block:true):set block(above:8pt,below:8pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:8pt,below:8pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:8pt,below:8pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:5.5pt)
  #t]
== G.47　没有物质边缘时，怎样检验收敛？
现在取 $F \( 0 \) = 0$，在正半轴有 $F \, F' > 0$，$F'$ 可微且 $F$ 在原点可微。其余方程不变。每个同动球面都没有径向流，也没有指定外部输入。这样的宇宙不满足上一节要求真空外部的孤立球体定义。

#numberedeq("678")[$ A = F' \( s + x^2 \)^(2 \/ 3) + 2 x R U \, #h(2em) d = frac(F' \( s + x^2 \)^(2 \/ 3), A) in \( 0 \, 1 \) \, #h(2em) B = \( c U \)^2 . $]

#statement[#strong[定理 229（从局部读数恢复包围质量）。] 任一正标记上，应力臂取 $gamma$ 倍的密度算符。几何和应力二阶矩满足]

#numberedeq("679")[$ m_B & = 3 B d \, #h(2em) v_B = 9 / 5 B^2 \( 1 - d \)^2 \,\ T & = 3 U^2 d \( 2 thin 1 + Z \) \, #h(2em) chevron.l T^2 chevron.r = 9 U^4 d^2 \( 5 + 4 z \) . $]

#numberedeq("680")[$ M \( x \) = frac(R^3, 2 G) (m_B / 3 + sqrt(5 v_B \/ 9)) = frac(2 c^2 F^3, 9 G) \, #h(2em) partial_t M \( x \) = 0 . $]

#strong[证明。] 代入两个角向率和一个径向率。按球对称曲率关系化简后，根号还原 $B \( 1 - d \)$，与迹项相加得到 $B$。最后 $R^3$ 正好消去时间因子。

== G.48　实际可测的空间衰减判据
令 $u eq.not 0$，取 $D = I \/ S \( 0 \, 1 \, 0 \) - 1$。装置涨落保留在 $D$ 中。所要检验的是正球壳质量的可积性。

#statement[#strong[定理 230（带权衰减的充要条件）。] 在上述全体剖面上]

#numberedeq("681")[$ 18 / 11 B^2 lt.eq D lt.eq 21 B^2 \, #h(2em) 72 / 11 G^2 M \( x \)^2 lt.eq R^6 D lt.eq 84 G^2 M \( x \)^2 . $]

#numberedeq("682")[$ M_(upright(t o t a l)) < oo quad arrow.l.r.double quad sup_(x > 0) R^6 D < oo . $]

#strong[证明。] 除以 $B^2$ 后，纯几何项为 $9 d^2 + \( 9 \/ 5 \) \( 1 - d \)^2$，其最小值为 $3 \/ 2$。还要计入应力二阶矩。对 $- 1 lt.eq z lt.eq 1$，有 $1 lt.eq \( 5 + 4 z \) \/ \( 2 + z \)^2 lt.eq 4 \/ 3$。故完整代价下界可用 $18 d^2 + \( 9 \/ 5 \) \( 1 - d \)^2 gt.eq 18 \/ 11$，上界用 $21 d^2 + \( 9 \/ 5 \) \( 1 - d \)^2 lt.eq 21$。

再用 $R^3 B = 2 G M \( x \)$。正质量原函数单调，球壳积分有限当且仅当原函数有界。故该判据从测量给出，未把收敛写进初值。
]

#pagebreak()

// G.49　相同局部衰减，不同全局极限
#sheet(12.55pt,9.65pt,13.8pt)[
#show math.equation.where(block:true):set text(size:12.45pt, fill:deep)
#show math.equation.where(block:true):set block(above:8pt,below:8pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:8pt,below:8pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:8pt,below:8pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:5.5pt)
  #t]
== G.49　相同局部衰减，不同全局极限
#statement[#strong[定理 231（两种真正的无径向流解）。] 固定同一量子制备，取以下两个剖面。两解的局部称序和相同，且 $S arrow.r I \, med O arrow.r 0$。总质量一有限，一发散。]

#numberedeq("683")[$ F_1 = x / sqrt(1 + x^2) \, quad M_1 = frac(2 c^2, 9 G) \, #h(2em) F_2 = x \, quad M_2 = + oo . $]

#strong[证明。] 两者的 $B^2$ 均按 $x^(- 8)$ 衰减，局部双边界使 $D$ 也有这个幂次。第一族的 $F$ 有界并趋于一，第二族的 $F$ 无界。由包围质量公式及单调极限即得。两族的同动标记与面积半径之间的关系不同。

#graphic("figures/reaction-tails.svg")[图 45　相同的局部幂次与不同的带权读数。固定极化与初始时间均为零。]

此例给出独立测量空间收敛性的方法，也证明仅凭称序和守恒及局部应力衰减无法代替这一检验。

== G.50　静态、无边界，量子装置仍在运动
取 $gamma = 1 \, med n = 1 \/ \( 4 pi \) \, med mu = 2 pi \, med u = 1 \, med z = 0$。介质产生密度算符 $T = 1 + Z \/ 2$，自旋角为 $4 pi t$。选择两种不同的体积响应，在单位参考态下有完全相同的密度测量。

#numberedeq("684")[$ U_parallel = 4 pi L thin chevron.l T chevron.r \, #h(2em) U_(upright(i s o)) = 4 pi L A thin chevron.l T chevron.r . $]

这里 $L$ 为相对轴长，$A$ 为相对横截面积。分别对两者求导得到压力。

#statement[#strong[定理 232（静态引力的两个边界例）。] 第一种取空间 $bb(R) times S^2$ 和单位球面。第二种取平坦三维环面及宇宙学常数 $Lambda = - 1$。两者都满足相应场方程，但正体积标定的总量分居两个极端。]

#numberedeq("685")[$ \( rho \, p_1 \, p_2 \, p_3 \) & = \( 1 \, - 1 \, 0 \, 0 \) \, & E_kappa & = + oo \,\ \( rho \, p_1 \, p_2 \, p_3 \) & = \( 1 \, - 1 \, - 1 \, - 1 \) \, & E_kappa & = 0 . $]

#strong[证明。] 第一例由单位球面曲率给出正密度，沿无限直线积分发散。第二例物质与宇宙学项恰好抵消。两例的 $I = 1 \/ 2$，涨落都非零。第二例的零来自该几何标定，并不宣称一切总能量约定均给出零。
]

#pagebreak()

// G.51　改掉积分定义能否保证有限？
#sheet(13.1pt,11.93pt,17.5pt)[
#show math.equation.where(block:true):set text(size:12.45pt, fill:deep)
#show math.equation.where(block:true):set block(above:8pt,below:8pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:8pt,below:8pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:8pt,below:8pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:5.5pt)
  #t]
== G.51　改掉积分定义能否保证有限？
在上述静态圆柱上，取任意单位长度的薄段。实际仪表有

#numberedeq("686")[$ m_B = 1 \, quad v_B = 4 \/ 5 \, quad chevron.l T^2 chevron.r = 5 \/ 4 \, quad S \( 0 \, 1 \, 0 \) = 10 \/ 81 \, quad I = 1 \/ 2 . $]

#statement[#strong[定理 233（不使用积分的障碍）。] 无法把上述正薄段读数扩张为有限实值总量，同时让所有平移单位段取值相同、相邻有限段相加、每个有限段都不超过整体。]

#strong[证明。] 记单位段读数为 $m > 0$。反复使用有限加法，得到

#numberedeq("687")[$ E \( \[ 0 \, N \) \) = E \( diameter \) + N m lt.eq E \( bb(R) \) #h(2em) \( N in bb(N) \) . $]

令 $N$ 足够大即矛盾。即使允许负值并去掉单调性，只要两个平移半直线具有相同有限值，切下第一段仍会得出

#numberedeq("688")[$ E \( \[ 0 \, oo \) \) = m + E \( \[ 1 \, oo \) \) = m + E \( \[ 0 \, oo \) \) . $]

这里没有使用无穷远场、正则哈密顿量或作用量端点项。非局域方案若放弃区域可加性，需要说明它怎样与有限样品的读数比较。

== G.52　检验称序守恒的物理条件
#strong[称序守恒的适用范围]

在给定的预测实验中，称与序具有相同的物理单位。加入量子装置后，局部几何、压力方差以及联合相关性都能改变两项的分配。和等于整项任务的预测信息。这一等式是优化定理。和随时间是否不变是另一个动力学问题。

#strong[需要逐项检查的观测]

先比较同一制备的四档和六档读数，检验旧参照及装置的相关性。再用力的斜率检验几何记录能否恢复自旋。对于相干隔离，需检查短时概率缺额和整个联合评分的可用性。最后在独立几何或物质实验上校准能量。每项失败都有相应的观测后果。

#strong[能推出的尺度规律]

闭宇宙中存在 $E \/ a$ 恒定的解族。无压孤立球体则能在尺度改变时保持质量恒定。各向异性模型的功率还含剪切项。若只给称序和、隔离和空间标尺，没有共同的能量标定与源方程，不能在这些物理情形中选出同一条普遍规律。

完整过去仍分支的例子否定了由物理隔离普遍推出忠实历史辨识的步骤。静态圆柱则独立地限制有限总量。两项结论在有源、有涨落的量子装置下仍成立。
]

#pagebreak()

// G.53　从线性能谱推广到任意应变响应
#sheet(13.37pt,12.69pt,18.78pt)[
#show math.equation.where(block:true):set text(size:12.45pt, fill:deep)
#show math.equation.where(block:true):set block(above:8pt,below:8pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:8pt,below:8pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:8pt,below:8pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:5.5pt)
  #t]
== G.53　从线性能谱推广到任意应变响应
式（639）的线性关系来自哪里？在 G.25 的单位下，令 $B = 3 thin 1 + Z$，能级间距为 $2 V_(*) g \( a \)$。对每个半径，先用固定几何的谱实验标定 $g$。本模型也指定两个能级的公共偏移以及它对引力的耦合。单靠能级差无法确定这两项。

#numberedeq("689")[$ K = V_(*) g \( a \) B \, #h(2em) T = frac(g \( a \), a^3) B \, #h(2em) W = - frac(g' \( a \), 3 a^2) B . $]

固定态虚功给出末式。在开区间 $J$ 上，令 $a > 0 \, med v = dot(a) \, med 0 < g \( a \) lt.eq a$，从一个合法的自旋态出发。用进动方程和法向约束

#numberedeq("690")[$ dot(r) = 2 V_(*) g \( a \) e_3 times r \, #h(2em) 3 a \( 1 + v^2 \) = g \( a \) \( 3 + r_3 \) . $]

#statement[#strong[定理 234（非线性能谱下的极化恢复）。] 对任意 $s \, t in J$，镜像实验仍满足式（636）。因 $g \( a \) lt.eq a$，法向方程给出 $r_3 gt.eq 0$。故 $r_3 \( t \) = sqrt(nu_s - 2 I_s)$。]

#strong[证明。] 两个制备共享进动轴和瞬时角速度。分别保存的模和内积确定镜像收益。取非负根即可。

== G.54　从一次称序实验到整段能量曲线
#statement[#strong[定理 235（能级函数的倍率律）。] 在 G.53 的条件下，对任意 $kappa gt.eq 0$，体积标定给出]

#numberedeq("691")[$ E_kappa \( t \) & = 3 V_(*) a \( t \) \( 1 + v \( t \)^2 \)\  & = V_(*) g \( a \( t \) \) #scale(x: 120%, y: 120%)[\(] 3 + sqrt(nu_s - 2 I_s) #scale(x: 120%, y: 120%)[\)] = chevron.l K chevron.r_t > 0 . $]

#numberedeq("692")[$ frac(E_kappa \( t \), E_kappa \( s \)) = frac(g \( a \( t \) \), g \( a \( s \) \)) \, #h(2em) a \( t \) = a \( s \) med arrow.r.double med E_kappa \( t \) = E_kappa \( s \) . $]

#strong[证明。] 先由圆球曲率、三个相等的伸缩率和体积得到第一行。此步不使用装置方程。再代入法向约束和上一节恢复的极化。对两个时刻使用同一参照，约去公共正因子。半径相同的两个事件必有相同读数。这条等式没有给定中间各时刻的速度。

若半径恒定，能量严格守恒。若 $g \( a \) = a$，恢复式（638）。若两条轨道具有相同的称序和与纯度，仍须知道制备占据哪条能级曲线。下一例将这种差别放进同一台封闭装置。
]

#pagebreak()

// G.55　做功率与空间场方程
#sheet(13.4pt,12.78pt,18.94pt)[
#show math.equation.where(block:true):set text(size:12.45pt, fill:deep)
#show math.equation.where(block:true):set block(above:8pt,below:8pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:8pt,below:8pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:8pt,below:8pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:5.5pt)
  #t]
== G.55　做功率与空间场方程
#statement[#strong[定理 236（两个不同的微分结论）。] 若 $g$ 在当前半径可微，记 $p = chevron.l W chevron.r$。包含瞬间静止在内，均有]

#numberedeq("693")[$ dot(E)_kappa = - p thin 3 V_(*) a^2 v . $]

当 $v$ 可微且 $v eq.not 0$ 时，还可推出所有空间分量的爱因斯坦方程。

#numberedeq("694")[$ 3 \( 1 + v^2 + 2 a dot(v) \) = g' \( a \) \( 3 + r_3 \) \, #h(2em) - frac(1 + v^2 + 2 a dot(v), a^2) = p . $]

#strong[证明。] 固定一次参照，由倍率律在整个邻域把极化替换为同一常数。链式法则和固定态虚功给出功率。另一方面，对法向等式求导，所得两边都有因子 $v$。约去它并代入圆球的正交标架曲率，得第二式。非对角项为零。

第一式没有除以速度。对于严格静态解，空间方程仍须另行核实。用零功率代替这一检验，会把不满足场方程的静止初值也算作解。

== G.56　良定的封闭量子装置
为排除 G.22 中初值不唯一的因素，取同一装置中的两个超选择扇区 $j = 0 \, 1$。扇区标记固定，按固有半径选择能级，阈值取为长度单位。变化由半径触发，没有外部定时开关。

#numberedeq("695")[$ b \( a \) & = cases(delim: "{", 0 & a lt.eq 1 \,, e^(- 1 \/ \( a - 1 \)) & a > 1 \,)\ g_j \( a \) & = a \( 1 - j b \( a \) \/ 5 \) \, #h(2em) F_j \( a \) = 1 / 2 sqrt(1 - j b \( a \)) . $]

#statement[#strong[定理 237（光滑性与压力界）。] 两条能级和速度曲线任意阶光滑。对 $a > 0$ 和任意合法自旋态有]

#numberedeq("696")[$ 0 < F_j \, quad 0 < a g'_j lt.eq g_j lt.eq a \, quad - rho \/ 3 lt.eq p < 0 \, #h(2em) rho = chevron.l T chevron.r . $]

#strong[证明。] 因 $0 lt.eq b < 1$，开方处处光滑。对 $a > 1$，令 $u = 1 \/ \( a - 1 \)$。由 $e^(u \/ 2) gt.eq 1 + u \/ 2$ 得 $b + a b' = e^(- u) \( 1 + u + u^2 \) lt.eq 4$。故 $g'_j gt.eq 1 \/ 5$，再用 $b' gt.eq 0$ 和应力公式。
]

#pagebreak()

// G.57　从同一可见初态出发
#sheet(12.7pt,9.96pt,14.45pt)[
#show math.equation.where(block:true):set text(size:12.45pt, fill:deep)
#show math.equation.where(block:true):set block(above:8pt,below:8pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:8pt,below:8pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:8pt,below:8pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:5.5pt)
  #t]
== G.57　从同一可见初态出发
令 $a_j \( 0 \) = 1$，在膨胀支上取相同初始自旋。写出沿轨道的相位与自旋

#numberedeq("697")[$ theta_j \( t \) & = 2 V_(*) integral_0^t g_j \( a_j \( x \) \) thin d x \,\ r_j \( t \) & = 1 / 4 \( sqrt(7) cos theta_j \, sqrt(7) sin theta_j \, 3 \) . $]

#statement[#strong[定理 238（非退化的局部解）。] 在零点的某个共同开区间 $J$ 上，每个扇区的光滑解唯一。两个解均满足全部标架场方程，且有]

#numberedeq("698")[$ dot(a)_j = F_j \( a_j \) \, #h(2em) dot(r)_j eq.not 0 \, #h(2em) "Var" T_j > 0 \, #h(2em) I_(upright(m)) = 7 \/ 32 . $]

#strong[证明。] 纵向分量为 $3 \/ 4$，代入法向方程即得正速度。由光滑常微分方程的局部存在唯一性选取 $J$。相位积分给出唯一的进动解。速度始终非零，故可用 G.55。两个能级都有占据概率，横向模平方为 $7 \/ 16$。下标 m 指各扇区内部的镜像比较。

== G.58　可见的整个过去与无穷阶导数
把每个时刻的半径、速度、相位、全部自旋分量和占据块上的能级、密度、压力矩阵都交给观测者。暂不直接读出扇区。

#numberedeq("699")[$ R_j = \( a_j \, dot(a)_j \, theta_j \, r_j \, K_j \, T_j \, W_j \) . $]

#statement[#strong[定理 239（整个过去相同）。] 在 $J$ 内，任意满足 $t lt.eq 0$ 的时刻仍有 $R_0 \( t \) = R_1 \( t \)$。任取记录的标量函数，只要沿两条轨道都光滑，所有阶导数也相同，包含零点。可是]

#numberedeq("700")[$ a_1 \( t \) & = a_0 \( t \) = 1 + t \/ 2 #h(2em) \( t lt.eq 0 \) \,\ 1 < a_1 \( t \) & < a_0 \( t \) = 1 + t \/ 2 #h(2em) \( t > 0 \) . $]

#strong[证明。] 半径严格递增。阈值以前速度同为 $1 \/ 2$，以后扇区一的速度严格较小。用中值定理。过去的能级及其斜率相同，积分相位也相同。对光滑读数逐次取左导数即得全阶结论。

#strong[保持引力源的对照。] 补论第 14 节在两扇区分别加入有效退相位。两个横向分量衰减，纵向分量不变。密度、压力及其方差仍满足原解，四个标架方向的场方程与几何总量均未改变。此时镜像称序和按相干幅度的平方衰减。终点的精确期望仍能区分制备，最优预测收益却下降。这里没有假定退相位通道包含整个环境。
]

#pagebreak()

// G.59　过去能否预测下一次能量读数？
#sheet(13.56pt,13.44pt,20.07pt)[
#show math.equation.where(block:true):set text(size:12.45pt, fill:deep)
#show math.equation.where(block:true):set block(above:8pt,below:8pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:8pt,below:8pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:8pt,below:8pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:5.5pt)
  #t]
== G.59　过去能否预测下一次能量读数？
#statement[#strong[定理 240（固定动力学下的预报障碍）。] 记 $E_j$ 为同一 $kappa$ 下的两条标定总量。它们在零点相等。在任一 $t > 0 \, med t in J$，没有一个仅以 $\( R \( u \) \)_(u in J \, thin u lt.eq 0)$ 为输入的函数，能对两条历史都给出正确总量。]

#numberedeq("701")[$ E_j \( t \) & = 15 / 4 V_(*) g_j \( a_j \( t \) \) \,\ E_1 \( t \) & < E_0 \( t \) \, #h(2em) frac(E_1 \( t \), a_1 \( t \)) < frac(E_0 \( t \), a_0 \( t \)) quad \( t > 0 \) . $]

#strong[证明。] 两条轨道共用 $I_(upright(m))$ 和纯度。阈值以后 $g_1 \( a_1 \) < a_1 < a_0 = g_0 \( a_0 \)$。相同输入只能得到同一输出，与严格不等式矛盾。

若补入扇区标记，则完整初态不同，且给定它以后，演化唯一。若提供未来时刻的半径和速度，也可直接计算当时的几何读数。反例精确限制的是根据过去的可见数据预报未来。

== G.60　同一台装置上哪些量可以直接测？
采用直和代数 $cal(A) = M_2 \( bb(C) \) xor M_2 \( bb(C) \)$。同一个算符有两个块。给定扇区的态在相应块上取期望。把 G.53 的三个仪表按块放入此代数。制备前已经指定全部块。

#numberedeq("702")[$ omega_(j \, r) \( X \) = "tr" \( rho_r X_j \) \, quad H \( a \) = \( K_0 \( a \) \, K_1 \( a \) \) \, quad L = \( 1 \, - 1 \) . $]

#statement[#strong[定理 241（完整读取时的扇区比较）。] 即使两自旋完全相同，允许全部自伴评分时，扇区对的称序和也取最大值。同时引力总量等于联合能级期望。]

#numberedeq("703")[$ I_(upright(f u l l)) = 1 / 2 \, #h(2em) E_j \( t \) = omega_(j \, r_j \( t \)) \( H \( a_j \( t \) \) \) . $]

#strong[证明。] 中心元 $L$ 的平方为一，两个制备的期望为相反的单位数。故标签预测无误差。另由占据块的期望公式和 G.54 得能量等式。中心元不参与引力标定。
]

#pagebreak()

// G.61　从实际仪表生成的观测代数
#sheet(12.7pt,9.96pt,14.45pt)[
#show math.equation.where(block:true):set text(size:12.45pt, fill:deep)
#show math.equation.where(block:true):set block(above:8pt,below:8pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:8pt,below:8pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:8pt,below:8pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:5.5pt)
  #t]
== G.61　从实际仪表生成的观测代数
允许共同自旋矩阵 $underline(M) = \( M \, M \)$ 和仪表 $H \, T \, W$，可取有限次实线性组合、乘法、伴随。以自伴元评分。代数生成是理想的控制假设，单次测量未必能实现任意矩阵乘积。

#statement[#strong[定理 242（可合成性的充要条件）。] 在已知半径下，可合成 $X$ 当且仅当]

#numberedeq("704")[$ a > 1 #h(2em) upright("or") #h(2em) X_0 = X_1 . $]

#strong[证明。] 当 $a lt.eq 1$，能级和斜率相等，每个生成元的两块相同，所有运算保持此性质。反之，相同的两块就是共同自旋矩阵。若 $a > 1$，写 $B^(- 1) = \( 3 thin 1 - Z \) \/ 8$，直接计算

#numberedeq("705")[$ N & = frac(B^(- 1), V_(*) \( g_1 \( a \) - g_0 \( a \) \)) \,\ X & = underline(X_0) + \( H - underline(K_0) \) thin underline(N \( X_1 - X_0 \)) . $]

分母非零。在第一块补项为零，在第二块补出所需差额。操作只需两条标定曲线和当前半径，无需预知实际扇区。

== G.62　为什么同一装置有三种称序和？
在两次制备间使用同一个自伴评分。要求它在两个实际半径下都能合成，操作可按实测半径调整。记这个交集上的最优信息为 $I_(upright(a c c))$。

#statement[#strong[定理 243（联合、受限与镜像比较）。] 在构造的局部历史上，按 G.4 计算两项收益。任意设置下三种实验分别给出]

#numberedeq("706")[$ I_(upright(f u l l)) = 1 / 2 \, #h(2em) I_(upright(a c c)) = cases(delim: "{", 0 & quad t lt.eq 0 \,, 1 / 2 & quad t > 0 \,) #h(2em) I_(upright(m)) = 7 / 32 . $]

#strong[证明。] 阈值以前和临界时刻，每个可合成评分期望相同，零评分最优。阈值以后，两半径均大于一，均可合成中心元。完整评分与镜像实验的结果分别由 G.60 和 G.57 给出。

受限实验的变化来自可访问的代数改变。完整扇区信息始终可由理想联合实验保存。只告诉我们装置与外界隔离，无法判定实验者拥有哪一组观测量。

相干幅度减半时，旧参照使四次解码变成真值的四倍。把初始纯度与新称序和混用则高估能量约 5.17%。当下的纯度与称序和配对，可精确恢复极化。见#link("https://github.com/beiyu252/papers/blob/bdcf311a54927b7b14692ecd2b04443771701b72/symmetry-order/verification/channel.html")[中英离线实验]和#link("https://github.com/beiyu252/papers/blob/bdcf311a54927b7b14692ecd2b04443771701b72/symmetry-order/verification/CHANNEL.pdf")[补论 PDF]。
]

#pagebreak()

// G.63　有限分辨率还能区分两个扇区吗？
#sheet(13.15pt,11.82pt,17.29pt)[
#show math.equation.where(block:true):set text(size:12.45pt, fill:deep)
#show math.equation.where(block:true):set block(above:8pt,below:8pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:8pt,below:8pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:8pt,below:8pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:5.5pt)
  #t]
== G.63　有限分辨率还能区分两个扇区吗？
固定同一个已知半径 $a > 1$。测量 $H underline(B^(- 1))$，每个块都是单位阵的标量倍数。此时不需要知道自旋。设单次读数的绝对误差至多为 $epsilon.alt gt.eq 0$。

#numberedeq("707")[$ x_j = V_(*) g_j \( a \) \, #h(2em) Delta = x_0 - x_1 = V_(*) a b \( a \) \/ 5 > 0 . $]

#statement[#strong[定理 244（可保证无误差分类的精度）。] 存在对两扇区和所有容许误差均正确的判别器，当且仅当]

#numberedeq("708")[$ 2 epsilon.alt < Delta \, #h(2em) lim_(a arrow.b 1) Delta^(- 1) = + oo . $]

#strong[证明。] 两个可能的读数闭区间若相交，中点就能对应两个扇区。若不交，用中点作分界即可。由连续性和严格正性得右极限。任意固定正误差都会在足够接近阈值时失去保证。

这只限制该标量方案。可用别的仪表、额外样品或先验信息时，需要另算分辨界。

== G.64　两个可直接检验的预言
#graphic("figures/reaction-sector.svg")[图 46　左图为单位半径的能量系数相对于扇区零的比值。右图为容许误差的严格上界，纵轴取常用对数。]

先测能谱随半径的变化，再测场方程约束的 $E \/ a$。两条曲线之比应为 $1 - b \( a \) \/ 5$。另在相同半径比较两个标量信号。一次判别的精度界由差值的一半决定。在 $a = 1.12 \, 1.24$，对应的严格误差上界约为 $0.00053141 \, 0.03794819$。

G.24 和 G.62 说明了两个独立的限制。前者有相同完整过去却有多个延拓。后者给定完整初态就有唯一延拓，装置记录却可能漏掉初态中的一个自由度。要从隔离得到历史辨识，必须同时解释解的唯一性和记录的充分性。
]

#pagebreak()

// G.65　最优读数
#sheet(12.75pt,11.59pt,15.51pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== G.65　最优读数
]
以下各节各摘录一段 Lean 声明或证明。源码链接给出全部前提，路径链接列出实际依赖。先从布洛赫球的边界情形开始。

#excerpt(fs:9.32pt)[
```lean
theorem contrast (r s : Tri) (p : ball r) (q : ball s) :
    info r s p q = quotient (center r s) (gap r s) := by
  have a : center r s + gap r s = r := by ext <;> simp [center,gap] <;> ring
  have b : center r s - gap r s = s := by ext <;> simp [center,gap] <;> ring
  have e := all (m := center r s) (u := gap r s) (a.symm ▸ p) (b.symm ▸ q)
  simpa only [a,b] using e
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Vectors.lean#L91")[量子仪表方差和二阶矩的正性]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6532")[5 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Pauli.lean#L44")[布洛赫球上的单比特制备]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6539")[2 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Pauli.lean#L66")[量子应力矩的矩阵实现]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6543")[6 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Contrast.lean#L26")[单比特平方损失的全体可观测量优化]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6551")[18 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Contrast.lean#L40")[一般混合制备对的最优收益]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6571")[18 条路径]）

== G.66　什么会改变局部和？
比较共同生成元与不同生成元下的内积导数。

#excerpt(fs:9.32pt)[
```lean
theorem common (o : IsOpen J) (j : IsPreconnected J) (ht : t ∈ J) (hu : u ∈ J)
    (a : ∀ x ∈ J, HasDerivAt r (turn (k x) (r x)) x)
    (b : ∀ x ∈ J, HasDerivAt s (turn (k x) (s x)) x)
    (p : ball (r t)) (q : ball (s t)) (v : ball (r u)) (w : ball (s u)) :
    info _ _ p q = info _ _ v w := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Rate.lean#L51")[共同生成元下的混合态称序总量]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6591")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Rate.lean#L62")[不同反馈下的纯态收益导数]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6619")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Latitude.lean#L58")[相反横向分量的混合态]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6647")[20 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Latitude.lean#L67")[相同横向收益与不同极化]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6669")[21 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Latitude.lean#L48")[可见横向量与应力涨落]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9371")[21 条路径]）
]

#pagebreak()

// G.67　含涨落的两个优化问题
#sheet(13.0pt,13.54pt,18.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== G.67　含涨落的两个优化问题
]
代价先由平均平方得到，再进入最优预测。

#excerpt(fs:9.32pt)[
```lean
theorem partition (P : Experiment V) (s : Sample) (a l b : ℝ) :
    symmetry P s a l b = P.I/(1+s.price a l b) ∧
    order P s a l b = s.price a l b * P.I/(1+s.price a l b) ∧
    total P s a l b = P.I := by
  simpa only [symmetry,order,total,one_pow,one_mul] using pair_mean P (s.price_nn a l b) 1
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Gains.lean#L45")[方向应变和装置噪声的合并]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6692")[9 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Gains.lean#L64")[带反作用的两项优化收益]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6703")[23 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Gains.lean#L73")[零增益设置与前版读数]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6728")[24 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Five.lean#L83")[由同一位置的对称读数获得称序和]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9353")[16 条路径]）

== G.68　从发送值消元
检验反演中是否使用了未知的曲率或量子态。

#excerpt(fs:9.32pt)[
```lean
theorem extract :
    (transmit P s).trace = s.trace ∧ (transmit P s).spread = s.shearCost ∧
    (transmit P s).stress = s.stress ∧ (transmit P s).moment = s.moment ∧
    (transmit P s).noise = s.arm.dispersion s.r := by
  have a := reference P h s
  have f (x l b : ℝ) := (decode P h s x l b).2
  have m : (transmit P s).moment = s.moment := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Five.lean#L59")[五个设置恢复几何与应力]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6754")[16 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Five.lean#L96")[识别参照强度的误配]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6772")[16 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Balance.lean#L59")[两个非零耦合消去应力项]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6790")[14 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Balance.lean#L74")[反作用读数与独立比较值]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6806")[24 条路径]）
]

#pagebreak()

// G.69　为什么保留旧参照？
#sheet(13.06pt,13.96pt,19.49pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== G.69　为什么保留旧参照？
]
配平值必须独立得到，才能用作守恒检验。

#excerpt(fs:9.32pt)[
```lean
theorem bridge {P : Experiment V} {Q : Experiment W} (s t : Sample) (a l b u z d : ℝ)
    {k : ℝ} (hk : 0 ≤ k) {G : ℝ} {L : Bank} (tests : Tests L)
    {e : ℝ} (balance : pass L G k t.B e) (q : 0 < Q.I) :
    (send Q t k d).null (total P s a l b) G k e ↔
      total P s a l b = total Q t u z d := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Bridge.lean#L21")[跨时调零和称序相等的等价性]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6832")[21 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Bridge.lean#L28")[旧参照与当前比较仪唯一解]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6855")[25 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Bridge.lean#L38")[应力变化时同一几何的读数]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6882")[22 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Space.lean#L46")[任意两种装置与扫描的刚性切片]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6906")[22 条路径]）

== G.70　运动方程的输入
零端口、局部正则性和虚功是三个不同条件。

#excerpt(fs:9.32pt)[
```lean
theorem isolated (reg : ∀ t ∈ J, ContDiffAt ℝ 1 F (x t)) (o : IsOpen J)
    (j : IsPreconnected J) (a : motion J F x u) (b : motion J F y v)
    (c : closed J u) (d : closed J v) (hs : s ∈ J) (e : x s = y s) :
    EqOn x y J := by
  let U := {t ∈ J | x t = y t}
  let V := {t ∈ J | x t ≠ y t}
  have l : IsOpen U := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Flow.lean#L44")[外端口关闭后的常微分方程唯一性]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6930")[2 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Cell.lean#L82")[固定制备时的三个虚功系数]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6934")[1 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Differentials.lean#L78")[进动的量子态与虚功读数]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6937")[7 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Differentials.lean#L85")[从量子动力学导出源项变化率]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6946")[10 条路径]）
]

#pagebreak()

// G.71　约束是否保持？
#sheet(12.66pt,11.08pt,14.7pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== G.71　约束是否保持？
]
先对约束差求导，再在零初值上用唯一性。

#excerpt(fs:9.32pt)[
```lean
theorem constraintD (m : HasDerivAt x (field D (x t)) t) :
    HasDerivAt (fun s => defect D (x s)) (-2*theta (x t).2.1*defect D (x t)) t := by
  have y := fstD m
  have h := fstD (sndD m)
  have r := sndD (sndD m)
  have u := squareD h
  have w := sourceD (D := D) (h := (x t).2.1) y r
  convert u.sub w using 1
  simp only [field,velocity,defect]
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Regular.lean#L40")[装置与三个尺度的联合场光滑性]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6958")[1 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Regular.lean#L58")[三环面完整相点与历史解]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6961")[5 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Constraint.lean#L26")[初值约束误差的传播]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6968")[13 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Constraint.lean#L63")[存在保持约束的局部解]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L6983")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Tensor.lean#L59")[对角三环面的全部场方程]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L7011")[6 条路径]）

== G.72　从标尺到自旋
恢复公式只除以已知的响应行列式。

#excerpt(fs:9.32pt)[
```lean
theorem reconstruction (o : IsOpen J) (d : ∀ t ∈ J, HasDerivAt x (field D (x t)) t)
    (v : ∀ t ∈ J, valid D (x t)) (h : s ∈ J)
    {w : Tri} (p : wedge (arm D w).v (K D (x s).1).v ≠ 0) :
    identify D w (image x s) = x s := by
  have f := force_read (d _ h) (v _ h)
  have e : pair (x s).2.1/invVol (x s).1 - (K D (x s).1).a =
      inner3 (K D (x s).1).v (x s).2.2 := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Cross.lean#L34")[频率与响应导数确定极化]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L7019")[4 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Vision.lean#L75")[从几何数据解出完整相点]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L7025")[19 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Past.lean#L39")[单侧读取只依赖已有记录]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L7046")[1 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Past.lean#L69")[过去尺度记录给出的压力变化率]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L7049")[16 条路径]）
]

#pagebreak()

// G.73　从相态到历史概率律
#sheet(12.57pt,10.57pt,13.89pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== G.73　从相态到历史概率律
]
在非对易臂下，末端仪器只用先前参照和新发送值。

#excerpt(fs:9.32pt)[
```lean
theorem chain (neq : p ≠ r) {G k : ℝ} (hg : 0 < G) (hk : 0 ≤ k)
    (i j : I) (a : Ω) (s : Sample) (u l b d : ℝ) :
    let M := F.view clock inJ q
    let P := M.instrument p r i
    let Q := M.instrument p r j
    let x := F.path a (clock j)
    let t := test D x (F.admissible a _ (inJ j))
    let i₀ := total P s u l b
    let w := send Q t k d
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Family.lean#L59")[一次可见响应足以区分两条历史]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L7067")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Pipeline.lean#L34")[任意历史概率律的辨认]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L7095")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Pipeline.lean#L44")[几何历史、称序参照与三轴标定总量]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L7123")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Rank.lean#L71")[进动可以为零时的历史守恒律]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L7221")[26 条路径]）

== G.74　什么时候不够？
区分某一阶读数与整个过去，必要性只针对前者。

#excerpt(fs:9.32pt)[
```lean
theorem iff_test {y : Tri} (p : positive y) : universal D y ↔ rankTest D y := by
  constructor
  · intro h
    by_contra u
    obtain ⟨J,F,w,z,_,_,e⟩ := realize_blind p u
    exact h J F 0 w z e
  intro k J F t h x e
  have v := F.sharp h (show rankTest D (F.path true t).1 by rw [x]; exact k) e
  contradiction
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Hidden.lean#L59")[秩亏时不可见的相反纯态]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L7151")[12 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Branches.lean#L77")[同一份局部记录的两条实际解]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L7165")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Rank.lean#L49")[一份记录能分辨全部初态的充要条件]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L7193")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Twin.lean#L59")[必须读取应力导数的相反制备]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L7249")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Twin.lean#L34")[两可见分支的非负压力]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9079")[4 条路径]）
]

#pagebreak()

// G.75　轴向恢复与独立纯度
#sheet(12.99pt,13.51pt,18.75pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== G.75　轴向恢复与独立纯度
]
检查纵向分支及三个方向速度在哪里进入。

#excerpt(fs:9.0pt)[
```lean
theorem law3 (hs : s ∈ J) (ht : t ∈ J) (a l b G k : ℝ) :
    let i := F.localInfo j s hs a l b
    let ε := F.bit j s
    let n := norm2 (F.spin j s)
    let x := F.path j t
    let y := x.1
    let h := x.2.1
    pair h = invVol y * predict D y ε n i ∧
    energy G k y h = inferEnergy G k D y h ε n i ∧
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Energy.lean#L61")[体积响应与源期望的差额]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L7277")[9 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Axial.lean#L71")[轴向耦合下极化符号的延续]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L7288")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Anisotropy.lean#L36")[旧参照和三方向尺度变化关系]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L7316")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Anisotropy.lean#L68")[极化符号作为独立资料的必要性]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9089")[21 条路径]）

== G.76　形变功率
只对正迹区域求导，代数读数适用范围更大。

#excerpt(fs:9.0pt)[
```lean
theorem energyD {x : ℝ → Phase} {D : Coupling}
    (m : HasDerivAt x (field D (x t)) t) (v : valid D (x t))
    (a : 0 < pair (x t).2.1) (w : 0 ≤ k) (G : ℝ) :
    HasDerivAt (fun s => energy G k (x s).1 (x s).2.1)
      (rate G k (x t).1 (x t).2.1 (field D (x t)).2.1 (pressure D (x t).1 (x t).2.2)) t := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Anisotropy.lean#L56")[轴向装置的功率公式]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L7344")[12 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Power.lean#L41")[非对易方向耦合的能量导数]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L7358")[21 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Energy.lean#L81")[三个固有周期的运动学]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9085")[2 条路径]）
]

#pagebreak()

// G.77　系综不能只看单份态
#sheet(13.01pt,13.61pt,18.91pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== G.77　系综不能只看单份态
]
预报器只接受初始密度矩阵和时间。

#excerpt(fs:9.32pt)[
```lean
theorem minimax (predict : Q → ℝ → ℝ) :
    ∃ U V : Set ℝ, ∃ F : Family Twin.D U Bool, ∃ L : Family Twin.D V Bool,
      startState F = startState L ∧
      ∀ᶠ t in 𝓝[≠] (0:ℝ), t ∈ U ∩ V ∧
        1/2 ≤ max |predict (startState F) t-frequency F t|
          |predict (startState L) t-frequency L t| := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Mixture.lean#L52")[同一几何中可实现的制备系综]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L7381")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/BranchPower.lean#L47")[系综分支的标定能量斜率]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L7409")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Preparation.lean#L49")[相同单份密度矩阵与分离的能量事件]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L7437")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Preparation.lean#L77")[仅用单份密度矩阵预测事件的最坏误差]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L7465")[26 条路径]）

== G.78　移去装置会怎样？
非零方差、力矩和约束差同时成立。

#excerpt(fs:9.32pt)[
```lean
theorem active (b t : ℝ) :
    36 ≤ (drive (field b t)).mean (spin b t) ∧
    0 < (drive (field b t)).dispersion (spin b t) ∧
    deriv (spin b) t ≠ 0 ∧
    3*(rate b t)^2 ≠ (speed b t)^2/2 := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Exchange.lean#L79")[量子源与标量的局部交换]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L7493")[11 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Exchange.lean#L87")[标量和量子源的联合连续性方程]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L7506")[11 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Torque.lean#L51")[同一耦合律的多条延迟启动解]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L7519")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Torque.lean#L64")[正应力噪声与不停转的量子源]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L7547")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Exchange.lean#L93")[活跃装置的压力功]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9327")[10 条路径]）
]

#pagebreak()

// G.79　相同完整过去的限制
#sheet(13.08pt,14.06pt,19.65pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== G.79　相同完整过去的限制
]
评分可以随时刻变化。只要求它能识别相同与不同的记录。

#excerpt(fs:9.32pt)[
```lean
theorem faithful (S O : ∀ t, Full t → Full t → ℝ)
    (nil : ∀ t a, S t a a + O t a a = 0)
    (pos : ∀ t a a', a ≠ a' → 0 < S t a a' + O t a a') :
    S s (read b s) (read c s) + O s (read b s) (read c s) <
    S c (read b c) (read c c) + O c (read b c) (read c c) := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Memory.lean#L43")[装置、标量和几何的共同过去]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L7575")[19 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Obstruction.lean#L29")[有反作用时因果辨识量的普适障碍]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L7596")[21 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Obstruction.lean#L45")[活跃量子源下称序和从零变为二分之一]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L7619")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Obstruction.lean#L60")[有限标签仍不足以预测分支]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L7647")[18 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Memory.lean#L64")[完整过去仍不能预报后期密度]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9303")[22 条路径]）

== G.80　同一几何中的镜像
横向分量可以改变，全部平均源仍然一样。

#excerpt(fs:9.32pt)[
```lean
theorem invisible (t : ℝ) (p : u ≠ 0) :
    state A v u t ≠ state A v (-u) t ∧
    (∀ a, (rho a).mean (state A v u t) = (rho a).mean (state A v (-u) t) ∧
      (stress a).mean (state A v u t) = (stress a).mean (state A v (-u) t)) ∧
    ∀ a l b, (sample A h t).price a l b = (sample A (reflected h) t).price a l b := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Closed.lean#L65")[三球上活跃的量子源]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L7667")[10 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Curved.lean#L52")[闭合背景的曲率和所需压强]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L7679")[2 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Universe.lean#L44")[相反横向分量的几何盲点]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L7683")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Universe.lean#L83")[显式闭宇宙中的标定能量]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L7711")[26 条路径]）
]

#pagebreak()

// G.81　跨几何的比较
#sheet(13.23pt,15.09pt,21.36pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== G.81　跨几何的比较
]
逐事件的逆推没有调用运动方程。

#excerpt(fs:9.32pt)[
```lean
theorem iff_equal (same : norm2 x.r = norm2 y.r) :
    x.I = y.I ↔ x.energy G k / x.scale = y.energy G k / y.scale := by
  constructor
  · intro h
    rw [x.test g hk,y.test g hk,h,same]
  intro h
  rw [x.inverse g hk,y.inverse g hk,h,same]
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Drift.lean#L53")[不同几何反馈下局部称序和的漂移]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L7739")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Pointwise.lean#L59")[无演化假设时信息与单位尺度能量的双向比较]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L7767")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Pointwise.lean#L80")[相同称序和及空间尺度仍容许不同能量]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L7795")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Drift.lean#L63")[同一作用律的静止与膨胀解]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9140")[26 条路径]）

== G.82　由称序和求引力源
法向约束排除极化的负根。

#excerpt(fs:9.32pt)[
```lean
theorem longitudinal (hs : s ∈ J) (ht : t ∈ J) (a l b : ℝ) :
    √(norm2 (F.spin s)-2*F.index s hs a l b) = 3*(F.speed t)^2 := by
  rw [F.size hs ht,F.so hs ht a l b 0 1 0,F.source_test ht,Real.sqrt_sq (by positivity)]
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Orbit.lean#L55")[法向初值约束下的三球称序守恒]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L7823")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Orbit.lean#L71")[纵向极化的符号从约束导出]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L7851")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Orbit.lean#L75")[由早期制备恢复后期应力噪声]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L7879")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Coast.lean#L22")[三球上的法向引力约束]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9168")[1 条路径]）
]

#pagebreak()

// G.83　主推导的接合处
#sheet(13.32pt,15.82pt,22.56pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== G.83　主推导的接合处
]
尺度留作自变量，系数从一个时刻的实验传到另一个时刻。

#excerpt(fs:9.32pt)[
```lean
theorem from_information (hs : s ∈ J) (ht : t ∈ J) (a l b : ℝ) :
    F.mass G k t = F.ratio s hs a l b * F.scale t := by
  rw [F.directional g hk ht,F.factor hs ht]
  ring
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Coast.lean#L59")[由导数介值性导出等速尺度变化]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L7907")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Coast.lean#L73")[从初值约束推到全部三球场方程]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L7935")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Closure.lean#L37")[从称序参照推到三球总量随尺度的变化]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L7963")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Closure.lean#L42")[标定总量的正性和源期望]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L7991")[8 条路径]）

== G.84　静态守恒与动态功
同一函数在零速度和非零速度两种情形都可检验。

#excerpt(fs:9.32pt)[
```lean
theorem static (hs : s ∈ J) (ht : t ∈ J) (h : F.speed s = 0) :
    F.mass G k t = F.mass G k s ∧ F.mass G k t = 3*V*F.scale s := by
  rw [F.directional g hk hs,F.directional g hk ht,← F.coasts hs ht,F.affine hs ht,h]
  simp
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Closure.lean#L67")[称序守恒与球半径归一化的能量守恒]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8001")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Closure.lean#L79")[静止一刻推出整段三球能量恒定]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8029")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Closure.lean#L84")[三球能量的压力功关系]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8057")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Closure.lean#L51")[三球总量倍率等于半径倍率]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9112")[26 条路径]）
]

#pagebreak()

// G.85　不可压缩介质
#sheet(12.68pt,11.2pt,14.89pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== G.85　不可压缩介质
]
将进动物质的平均值与独立曲率计算比较。

#excerpt(fs:9.32pt)[
```lean
theorem pressure_source (D : Material.Medium) (d : D.density = 3/a^2) (t j : ℝ)
    (h : D.u ≠ 0) :
    let L := fun s => D.live (clock s x)
    let m := D.device.mean (L t)
    let P := load a t x
    (patch a t x j).einstein = Jet.block m 0 0 P P ∧
    |P| ≤ m ∧ (m+P)*lapse t x = 2/a^2 ∧
    deriv L t = turn (0,0,D.μ*lapse t x) (L t) ∧
    deriv L t ≠ 0 ∧ 0 < D.device.dispersion (L t) := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Matter.lean#L88")[不可压缩量子介质的密度预报]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8550")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/PulseTensor.lean#L43")[固定三球与变化压强的度规检验]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8578")[10 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/PulseTensor.lean#L62")[量子介质和引力场的相容性]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8590")[21 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Pulse.lean#L52")[钟速径向梯度的时间正则性]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9295")[2 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Pulse.lean#L59")[脉动三球的径向加速度梯度]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9299")[2 条路径]）

== G.86　排除类时对称
曲率沿每条通过指定事件的类时曲线改变。

#excerpt(fs:9.32pt)[
```lean
theorem obstruction {T X : ℝ → ℝ} {u v a ω : ℝ} (p : 0 < a) (h : T 0 = 0)
    (x : X 0 = π/3) (d : HasDerivAt T u 0) (w : HasDerivAt X v 0)
    (j : ℝ → ℝ) (l : timelike (lapse (T 0) (X 0)) a u v ω) (b : ℝ) :
    ¬ (∀ᶠ s in 𝓝 (0:ℝ), (patch a (T s) (X s) (j s)).scalar = b) := by
  have q : X 0 ∈ Ioo 0 π := by rw [x]; constructor <;> linarith [pi_pos]
  have u' : u ≠ 0 := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Rigid.lean#L39")[阻止类时等距流的局部曲率变化]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8613")[10 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/RigidMass.lean#L63")[非平稳刚性三球的早期参照与总量]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8625")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/RigidGain.lean#L43")[尺度固定而两项收益交换]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8653")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/RigidGain.lean#L51")[能量恒定的非平稳算例]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8681")[26 条路径]）
]

#pagebreak()

// G.87　保留算符次序
#sheet(13.11pt,14.29pt,20.02pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== G.87　保留算符次序
]
平方中出现两个次序的乘积。

#excerpt(fs:9.32pt)[
```lean
theorem full (a l : ℝ) :
    let C := geometric ω B T
    price ω C a l =
      (Operator.center ω B + a + l*ω.ev (T:A))^2 + Operator.scatter ω B +
        l^2*Operator.variance ω T + 2*l*covariance ω C := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Joint.lean#L41")[量子应力与几何的二次多项式]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8085")[8 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Six.lean#L73")[六次读数分离量子相关项]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8095")[13 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Correlated.lean#L34")[非对易曲率与应力的联合费用]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8110")[10 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Correlated.lean#L56")[联合测量的均值、噪声与协方差]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8122")[15 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Correlated.lean#L46")[零协方差时的装置分离]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9224")[17 条路径]）

== G.88　四次实测发送
输入参照与当前称序和的比值直接控制误差。

#excerpt(fs:9.32pt)[
```lean
theorem drift (h : 0 < P.I) (i : ℝ) :
    (four ω C P).estimate i = (i/P.I)*mean ω C := by
  simp only [Four.estimate,four,reciprocal,polynomial]
  field_simp
  ring
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Transfer.lean#L32")[四次读数的参照误差]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8139")[14 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Access.lean#L42")[响应检验通过后联合量子称序守恒]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8155")[16 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/QuantumScan.lean#L35")[任意变化的量子应力通道与积分极限]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8173")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Transfer.lean#L51")[联合代数换基下的信息守恒]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9243")[26 条路径]）
]

#pagebreak()

// G.89　缺陷投影消失
#sheet(13.21pt,15.05pt,21.29pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== G.89　缺陷投影消失
]
范数连续使投影不能由零跳到一。

#excerpt(fs:9.32pt)[
```lean
theorem onto (p : s ∈ J) : F.U s * star (F.U s) = 1 := by
  rcases binary (F.isometry h p) with g | g
  · exact (sub_eq_zero.mp (norm_eq_zero.mp g)).symm
  obtain ⟨t,q,k⟩ := F.initial
  have e : ‖lost (F.U t)‖ = 0 := by simp [k,lost]
  have a : (1:ℝ)/2 ∈ Icc ‖lost (F.U t)‖ ‖lost (F.U s)‖ := by rw [e,g]; norm_num
  obtain ⟨r,v,b⟩ := F.interval.intermediate_value q p F.continuity a
  rcases binary (F.isometry h v) with u | u <;> linarith
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Coherent.lean#L48")[零泄漏使局部生成元反自伴]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8201")[2 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Coherent.lean#L58")[联合振幅的保范性]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8205")[8 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Defect.lean#L42")[从投影间隙推出满射]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8215")[11 条路径]）

== G.90　零端口到联合辨识
读出包含装置和几何的整个代数。

#excerpt(fs:9.32pt)[
```lean
theorem Motion.closed_system {J : Set ℝ} (F : Motion A J) (iso : Flow.closed J F.flux)
    {s t : ℝ} (a : s ∈ J) (b : t ∈ J)
    (p q ω : State A) (C D : Channel A) (x y l m : ℝ) :
    determines (channel (F.both iso b)) ∧
    gains (F.both iso a) p q ω C x l = gains (F.both iso b) p q ω D y m :=
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Backwards.lean#L45")[从当前联合切片搬回早期评分]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8228")[23 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Backwards.lean#L71")[相干动力学的历史辨识与称序守恒]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8253")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/OperatorMass.lean#L39")[四次测量中的带权量子质量]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8281")[21 条路径]）
]

#pagebreak()

// G.91　算符尺度与静态扫描
#sheet(12.48pt,10.06pt,13.08pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== G.91　算符尺度与静态扫描
]
静态假设作用于长度算符。两次扫描允许不同的应力设置。

#excerpt(fs:9.32pt)[
```lean
theorem stationary (f : R.fixed J)
    {α : Measure Y} {v : Y → X} {d : Register Y}
    (m : Measurable (panel ω R s G k)) (w : Measurable v) (cover : covers α v μ)
    (cell : Cells α d) (T : Y → selfAdjoint A)
    {β : Measure Z} {v' : Z → X} {d' : Register Z}
    (m' : Measurable (panel ω R t G k)) (w' : Measurable v') (cover' : covers β v' μ)
    (cell' : Cells β d') (T' : Z → selfAdjoint A) :
    let i := gains (F.both iso a) p q ω C x l
    integrate (F.both iso b) p q ω R s G k i d v T =
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Unbroken.lean#L29")[由短时概率实验推出算符积分读数]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8304")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Unbroken.lean#L44")[联合量子系统两次刚性扫描的相等性]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8332")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Work.lean#L36")[三个尺度与三个速率下的算符功率]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8360")[4 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Work.lean#L43")[实验室参数固定时的对易条件]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8366")[13 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Work.lean#L58")[全时对易时联合可观测量不变]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9189")[14 条路径]）

== G.92　两比特的关联
逐项检查双向作用、边缘态和两种对称读数。

#excerpt(fs:9.32pt)[
```lean
theorem measured (b : Bool) :
    S (after b) register final 0 (-1) = 1/2 ∧
    S (after b) register final 0 1 = 1/10 ∧
    (emit (after b) register final).covariance = 1 := by
  rw [(formulas _ _ _ _ _).1,(formulas _ _ _ _ _).1,
    (extracted _ _ _ (complete.2.symm ▸ (by norm_num : (0:ℝ) < 1/2) :
      0 < final.I)).1,complete.2,prices,prices,(joint b).2.2.2.2.2]
  norm_num
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Switch.lean#L85")[可逆的量子装置反冲]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8381")[6 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/PairState.lean#L55")[两份边缘态均看不见的记录]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8389")[11 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Bell.lean#L18")[联合相位记录的称序和]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8402")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Bell.lean#L70")[纠缠之后的正负应力增益]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8430")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Bell.lean#L45")[纠缠前的几何与应力]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9271")[5 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Switch.lean#L77")[源比特到几何比特的作用]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9278")[6 条路径]）
]

#pagebreak()

// G.93　有限结果联合测量
#sheet(12.69pt,11.29pt,15.03pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== G.93　有限结果联合测量
]
下界对所有固定的有限结果测量成立。

#excerpt(fs:9.32pt)[
```lean
theorem density_bound {Y : Type*} [Fintype Y] (M : Instrument N Y) (n : 0 < N)
    {a z : ℝ} (p : 0 < a) (h : |z| ≤ 1)
    (response : ∀ x, |x| ≤ 1 → M.mean x = (3+x)/a^2) :
    (1-z^2)/(N*a^4) ≤ M.noise z := by
  have k : M.mean = fun t => avg t M.f := funext M.expectation
  have w : HasDerivAt M.mean ((∑ x, diff z x*M.f x)/2^N) z := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Limit.lean#L40")[多份输入的估计误差恒等式]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8458")[13 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Born.lean#L92")[任意有限输出联合测量的噪声界]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8473")[24 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Projective.lean#L35")[达到噪声下界的投影测量]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8499")[22 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Projective.lean#L52")[无偏密度读数的有限样本代价]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8523")[25 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Limit.lean#L58")[精确无噪声读数的不可能性]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9205")[17 条路径]）

== G.94　引力束缚差
外部测量与内部固有体积积分有可检验的差值。

#excerpt(fs:9.32pt)[
```lean
theorem binding :
    let B := star D g p ok
    0 < B.mass G ∧ B.mass G < B.core G ∧
    3*B.c^2*R^5/(20*G) ≤ B.core G-B.mass G := by
  let B := star D g p ok
  refine ⟨div_pos B.mpos g,B.overcounts g le_rfl,?_⟩
  rw [le_sub_iff_add_le]
  apply le_trans _ (B.bound g)
  change _ + B.c*R^3/2/G ≤ (1+3*(B.c*R^2)/10)*(B.c*R^3/2/G)
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Star.lean#L30")[量子物质与恒密度星内部方程]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8709")[17 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Star.lean#L71")[量子恒密度星的引力束缚下界]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8728")[9 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Star.lean#L83")[同一星体的内外质量读数]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8739")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Star.lean#L60")[固有体积下的物质量]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9286")[7 条路径]）
]

#pagebreak()

// G.95　尘埃云的能级与供源
#sheet(13.15pt,14.59pt,20.52pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== G.95　尘埃云的能级与供源
]
极化决定引力源，粒子数与同动标记相连。

#excerpt(fs:9.32pt)[
```lean
theorem field (g : 0 < G) (p : u^2+z^2 ≤ 1) (h : 0 < time (factor z) t) (k : 0 < x) :
    let c := factor z
    let e := number c t x * (atom G).mean (spin G u z t)
    ((body c).J t x).einstein = Jet.block (8*π*G*e) 0 0 0 0 := by
  dsimp only
  have a : (atom G).mean (spin G u z t) = unit G * (factor z)^2 := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/MassSource.lean#L65")[自旋尘埃的反作用方程]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8767")[16 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/CloudMass.lean#L70")[无界空间中有限的含引力质量]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8785")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/MassSource.lean#L50")[尘埃粒子的固有数密度]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9171")[4 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/MassSource.lean#L40")[尘埃内部自旋的动态响应]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9177")[5 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/CloudMass.lean#L39")[有界物质分布外的无限空间]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9184")[3 条路径]）

== G.96　内部参照与外部读数
两档对称收益使用同一个内部制备。

#excerpt(fs:9.32pt)[
```lean
theorem external (a : u ≠ 0) (o : 1 < x) (s y m l d b : ℝ) :
    let i := reference p G s y m l d
    let R := (body (factor z)).R t x
    let D := pair (trial p G t) (location p G t x) 0 b
    0 < i ∧ measurement G R i D = (body (factor z)).energy G t := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/CloudLaw.lean#L36")[由介质称序参照预报紧支撑尘埃质量]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8813")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/CloudLaw.lean#L46")[由两个外部增益读出同一尘埃质量]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8841")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/CloudLaw.lean#L64")[同一初始空间的不同尘埃质量]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8869")[19 条路径]）
]

#pagebreak()

// G.97　无边缘的物质
#sheet(12.58pt,10.64pt,14.0pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== G.97　无边缘的物质
]
先读每个有限球，再取单调极限。

#excerpt(fs:9.0pt)[
```lean
theorem read (q : u^2+z^2 ≤ 1) (a : u ≠ 0) :
    weigh G ((P.model c).R t x)
      (transmit (Cloud.trial q G t) (P.assay q G c t x)) = P.mass c G x := by
  have w : 0 < (Cloud.trial q G t).I := by
    have v : Cloud.reference q G t x 0 1 0 = (Cloud.trial q G t).I := sum _ _ _ _ _
    rw [← v,Cloud.conserved]
    positivity
  exact (shell _ w _ (P.ordered h p) (P.positive h p).1 rfl _ _ _ _).trans (P.enclosed h p G)
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Density.lean#L62")[无截断尘埃族的完整球对称解]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8890")[20 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Density.lean#L75")[无截断情形下的量子密度]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8912")[12 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Exhaust.lean#L76")[扩展质量与穷竭积分]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8926")[11 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/NoEdge.lean#L63")[物质区由五个设置测出包围质量]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8939")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Infinite.lean#L66")[无边界尘埃的长度与梯度]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9339")[12 条路径]）

== G.98　空间收敛的测量
加上面积半径的六次方，局部读数才检验这里的收敛性。

#excerpt(fs:9.0pt)[
```lean
theorem iff_weighted :
    P.integrable c t G ↔ ∃ K, ∀ x > 0, ((P.model c).R t x)^6 * P.load q G c t x ≤ K := by
  rw [integrable,criterion _ (P.active h).1 g]
  constructor
  · rintro ⟨L,y⟩
    refine ⟨84*G^2*L^2,?_⟩
    intro x hx
    have b := y x hx
    rw [P.enclosed h hx] at b
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Falloff.lean#L61")[装置费用与球质量的双边不等式]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8967")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/TailTest.lean#L38")[面积半径六次幂判别空间收敛]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L8995")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/TailTest.lean#L73")[无穷远处两项原始读数的极限]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9023")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Extremes.lean#L69")[相同局部衰减极限下的有限与发散总量]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9051")[26 条路径]）
]

#pagebreak()

// G.99　两个静态装置
#sheet(13.09pt,14.15pt,19.82pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== G.99　两个静态装置
]
固定态虚功区分轴向源和各向同性源。

#excerpt(fs:9.32pt)[
```lean
theorem string (t j : ℝ) :
    let ρ := D.device.mean (D.live t)
    let p := -deriv (fun L => axial t L 1) 1 / (4*π)
    let q := -deriv (axial t 1) 1 / (4*π)
    (cylinder 1 j).einstein = Jet.block ρ 0 0 p q ∧
      p = -ρ ∧ q = 0 ∧ 0 < ρ := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Supports.lean#L35")[刚性空间中的同一自旋与密度读数]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9394")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Supports.lean#L65")[圆柱空间上装置张力的虚功来源]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9422")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Supports.lean#L77")[平直环面上的源与宇宙学常数]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9450")[26 条路径]）

== G.100　正单位读数能否相加？
只用有限段的加法就能对整体总量作出限制。

#excerpt(fs:9.32pt)[
```lean
theorem cannot_extend {E : Set ℝ → ℝ} (h : extensive E) {G k : ℝ} (g : 0 < G)
    (p : 0 ≤ k) (s t : ℝ) :
    let i := D.info s (line s) 0 1 0
    E (piece 0) ≠ 4*π*(send (D.test t) (line t) k 1).read i G k := by
  have i := (unchanging s).2.1.trans (source t).2.2.2.2.symm
  have r : 0 < (D.test t).I := by rw [(source t).2.2.2.2]; norm_num
  have f : (line t).B = diagonal (1/(1:ℝ)^2) 0 0 := (field _ _).2.2
  have v := cost one_pos g p
  rw [lineCost,one_pow,mul_one] at v
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Counterweight.lean#L51")[相干装置下的发散刚性总量]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9478")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Counterweight.lean#L68")[正称序参照与零几何读数]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9506")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Replication.lean#L42")[正单位读数不能扩张为有限可加总量]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9534")[26 条路径]）
]

#pagebreak()

// G.101　任意容许的能级函数
#sheet(12.87pt,12.66pt,17.24pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== G.101　任意容许的能级函数
]
称序实验先确定极化，法向约束再确定能量。

#excerpt(fs:9.32pt)[
```lean
theorem transport (hs : s ∈ J) (ht : t ∈ J) (x l b : ℝ) :
    P.totalValue G k t = P.coefficient s hs x l b*g (P.a t) := by
  rw [P.regionValue unit hk ht,coefficient,P.recover hs ht x l b]
  linear_combination V * P.balance ht
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Spectrum.lean#L81")[应变能级下的镜像称序量]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9562")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Spectrum.lean#L101")[从纯度和镜像恢复极化]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9590")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/SpectrumLaw.lean#L33")[应变能谱与引力读数的跨时公式]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9618")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/SpectrumLaw.lean#L38")[几何读数与平均能级的比较]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9646")[6 条路径]）

== G.102　等半径端点与功率
虚功导数可以在瞬间静止时使用。

#excerpt(fs:9.32pt)[
```lean
theorem power (ht : t ∈ J) (d : DifferentiableAt ℝ g (P.a t)) :
    HasDerivAt (P.totalValue G k)
      (-(stress g (P.a t)).mean (P.r t) * (3*V*(P.a t)^2*P.v t)) t := by
  have h := (virtual (P.size _ ht) d (P.r t)).comp t (P.kin t ht)
  rw [mul_assoc, mul_assoc (3*V)] at h
  rw [mul_assoc (3*V)]
  apply h.congr_of_eventuallyEq
  filter_upwards [P.op.mem_nhds ht] with u hu
  rw [Function.comp_apply,(values _ _ _).2.2,
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/SpectrumLaw.lean#L47")[任意容许能谱的尺度比]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9654")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/SpectrumLaw.lean#L54")[等半径端点的引力读数]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9682")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/SpectrumLaw.lean#L58")[随应变做功的瞬时功率]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9710")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/SpectrumField.lean#L46")[运动段的空间场方程]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9738")[26 条路径]）
]

#pagebreak()

// G.103　扇区内的初值问题
#sheet(12.67pt,11.32pt,15.09pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== G.103　扇区内的初值问题
]
选取共同开区间，保证半径为正。

#excerpt(fs:9.32pt)[
```lean
theorem exist (j : Bool) :
    ∃ r > (0:ℝ), Nonempty (Radius j (Ioo (-r) r)) := by
  have sk : ContDiffAt ℝ 1 (speed j) 1 := (smooth_speed j).contDiffAt.of_le (by simp)
  obtain ⟨a,e,b,hb,m⟩ := Flow.solve sk 0
  simp only [zero_sub, zero_add] at m
  have u : (0:ℝ) ∈ Ioo (-b) b := ⟨neg_lt_zero.mpr hb,hb⟩
  have d (t : ℝ) (ht : t ∈ Ioo (-b) b) : HasDerivAt a (speed j (a t)) t :=
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/SmoothLevels.lean#L45")[光滑扇区速度]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9766")[2 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/SmoothPressure.lean#L61")[整个正半轴上的压力界]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9770")[12 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/RegularMotion.lean#L31")[固定扇区的局部存在性]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9784")[5 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/RegularMotion.lean#L51")[固定扇区的轨道唯一性]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9791")[6 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/RegularMotion.lean#L59")[半径曲线的任意阶光滑性]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9799")[3 条路径]）

== G.104　整个过去的相等性
在零时刻用左侧的导数检验所有阶。

#excerpt(fs:9.32pt)[
```lean
theorem equal_jets (n : ℕ) :
    EqOn (iteratedDeriv n P.a) (iteratedDeriv n P.companion.a) (Iic 0 ∩ J) ∧
    EqOn (iteratedDeriv n P.angle) (iteratedDeriv n P.companion.angle) (Iic 0 ∩ J) :=
  ⟨sameDeriv P.op P.smooth P.companion.smooth
    (fun _ ht => (P.common ht.2 ht.1).1) n,
   sameDeriv P.op P.smooth_angle P.companion.smooth_angle
    (fun _ ht => P.angles ht.2 ht.1) n⟩
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Divergence.lean#L59")[同一时间区间上的两条轨道]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9804")[15 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Occupation.lean#L74")[各扇区的镜像读数]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9821")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/LatentSector.lean#L46")[全部可见过去记录的相等性]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9849")[14 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/EqualJets.lean#L47")[光滑读数的全阶导数]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9893")[15 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/EqualJets.lean#L54")[临界时刻的任意阶相切]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9910")[18 条路径]）
]

#pagebreak()

// G.105　可以合成的矩阵
#sheet(12.69pt,11.46pt,15.32pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== G.105　可以合成的矩阵
]
阈值以下，两块必须相同。

#excerpt(fs:9.32pt)[
```lean
theorem available (a : ℝ) (X : Lab) :
    Can a X ↔ 1 < a ∨ X false = X true := by
  constructor
  · intro p
    exact or_iff_not_imp_left.mpr (fun h => blind (le_of_not_gt h) p)
  · rintro (p|p)
    · exact synthesize p _
    · have e : uniform (X false) = X := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Register.lean#L56")[联合装置的完全扇区辨识]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9930")[16 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Threshold.lean#L32")[任意联合观测量的合成条件]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9948")[12 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Threshold.lean#L60")[扇区读数的时间阈值]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9962")[19 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Threshold.lean#L70")[临界半径前全部获准读数相同]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9983")[22 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Allowed.lean#L77")[激活后允许测量的最优分数]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L10007")[26 条路径]）

== G.106　精度的严格界
读数区间只有一个公共点也会妨碍判别。

#excerpt(fs:9.32pt)[
```lean
theorem threshold_noise {a ε : ℝ} (h : 1 < a) :
    robust a ε ↔ 2*ε < separation a := by
  have p := signed_gap h
  unfold separation at *
  constructor
  · rintro ⟨read,r⟩
    by_contra! e
    let x := (scalar a true + scalar a false)/2
    have ma : read x = true :=
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Sensitivity.lean#L23")[固定半径的标量标定]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L10035")[2 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Sensitivity.lean#L41")[单次标量读数的精度充要条件]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L10039")[3 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Sensitivity.lean#L63")[临界点附近的有限精度失效]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L10044")[7 条路径]）
]

#pagebreak()

// G.107　三组实验与能量预报
#sheet(12.81pt,12.26pt,16.6pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== G.107　三组实验与能量预报
]
区分镜像实验、直接测量和受限判别。

#excerpt(fs:9.32pt)[
```lean
theorem contrasts (ht : t ∈ J) (x l b : ℝ) :
    P.path.measured t ht x l b = 7/32 ∧
    P.companion.path.measured t ht x l b = 7/32 ∧
    total (P.allTrial t) (P.channel t ht) x l b = 1/2 ∧
    total (P.limitTrial t) (P.channel t ht) x l b = if t ≤ 0 then 0 else 1/2 := by
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/LatentSector.lean#L55")[激活后的严格能量排序]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L9865")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Signals.lean#L26")[同一装置上的三种辨识实验]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L10053")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Signals.lean#L39")[过去记录不足以预测未来总量]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L10081")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Signals.lean#L50")[线性尺度系数的扇区分离]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L10109")[26 条路径]）

== G.108　扇区确定后的唯一性
完整初态给出同一扇区时，动力学没有歧义。

#excerpt(fs:9.32pt)[
```lean
theorem deterministic (Q : Radius j J) {G k : ℝ} (g : 8*π*G = 1) (hk : 0 ≤ k)
    (ht : t ∈ J) :
    frame P t = frame Q t ∧ P.path.totalValue G k t = Q.path.totalValue G k t := by
  have e : P.angle t = Q.angle t := by
    apply intervalIntegral.integral_congr
    intro x hx
    rw [freq,freq,P.unique Q (P.interval.ordConnected.uIcc_subset P.zero ht hx)]
  rw [P.calibrated ht g hk,Q.calibrated ht g hk]
  unfold frame live probe force
```
]

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/RegularPair.lean#L31")[联合装置的源和场方程]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L10137")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/RegularPair.lean#L43")[联合能谱的直接比较]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L10165")[26 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/RegularPair.lean#L48")[给定扇区后恢复唯一演化]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L10193")[25 条路径]）

#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/RegularPair.lean#L60")[良定演化的可见历史反例]（#link("https://github.com/beiyu252/papers/blob/7679352dd210395ced713d586c1d1c4ba0f6acf9/symmetry-order/verification/PATHS.txt#L10220")[26 条路径]）
]

#pagebreak()

// 附录 H　时钟、控制器与引力总量
#sheet(13.8pt,15.6pt,23pt)[
#metadata("control") <control>
#show math.equation.where(block:true):set text(size:13.0pt, fill:deep)
#show math.equation.where(block:true):set block(above:14pt,below:14pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:14pt,below:14pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:14pt,below:14pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
= 附录 H　时钟、控制器与引力总量
== H.1　一个实验的两个读数
空间极限给附录 G 留下了一个问题。每次交换都可逆时，记录能否在有限时间内移出每一个有限区域？回答它要把交换的供源、计时和时空响应放到同一实验里。以下用随体标尺及其法向钟，取 $c = ℏ = 1$。静态只要求各方向的固有长度不变。

对联合可观测代数中等先验的两个制备，令 $L$ 为评分的期望差的一半，$C$ 为评分平方的平均期望。取所有自伴评分，允许重复制备。令 $I$ 为单路最优平方损失降幅的一半。双路实验取目标 $F \( x \, y \) = L \( x \) - \[ C \( x \) + D C \( y \) \] \/ 2$。分别优化得

#numberedeq("709")[$ S = sup_x F \( x \, x \) \, #h(2em) O = sup_z F \( D z \, - z \) . $]

#statement[#strong[定理 245　联合读数。] 公共方向和差异方向在代价内积下正交，关于公共方向的反射在两者上分别取正负号。对 $D gt.eq 0$，把零代价方向取商后有]

#numberedeq("710")[$ S = I \/ \( 1 + D \) \, #h(2em) O = D I \/ \( 1 + D \) \, #h(2em) 0 lt.eq S + O = I lt.eq 1 \/ 2 . $]

把公共评分乘以 $1 + D$ 即得到单路优化。差异方向的目标值是同一公共目标值的 $D$ 倍。此处没有使用跨时守恒。

令 $H$ 为方向对数伸缩率张量，$cal(C)$ 为对偶空间曲率矩阵，$J = cal(C) + "cof" H$，$Q = "tr" J$。对每个仪器臂 $T$，以联合基准态 $omega$ 和固定单位取

#numberedeq("711")[$ D \( alpha \, l \) = omega \[ \( X + alpha upright(bold(1)) + l T \)^2 \] + R \, #h(2em) R gt.eq 0 . $]

经典几何取 $X = Q upright(bold(1))$，$R = 6 norm(J - Q upright(bold(1)) \/ 3)_F^2 \/ 5$。量子读数允许源与几何相关。对正收益参考对，用 $I \/ S - 1$ 读代价。四个正负档的混合差除以八给出源均值，沿单臂取二阶差还可测其涨落。

#block(width:100%,above:14pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L221")[Bench.gains] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L231")[Bench.decode] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L235")[Bench.first] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L245")[Bench.covariance]]
]

#pagebreak()

// H.2　测量时钟的引力代价
#sheet(14.2pt,16.4pt,24.8pt)[
#show math.equation.where(block:true):set text(size:13.0pt, fill:deep)
#show math.equation.where(block:true):set block(above:14pt,below:14pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:14pt,below:14pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:14pt,below:14pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== H.2　测量时钟的引力代价
#strong[独立假说一　联合响应。] 装置、控制器和时钟的振幅依次为 $d \, c \, k$，工作反射为 $B = B^(*) = B^(- 1)$。记 $\[ a \] = a^(*) a$，${ a \, b }_(+) = a^(*) b + b^(*) a$。分别测量 $\[ d \] \, \[ c \] \, \( 1 + u \)^2 \[ k \] \, { c \, B k }_(+)$。用接线试验标定 $u > 0$。法向场方程给出体积为 $V$ 的均匀单元所需的非真空源。假说要求四臂的期望之和与它相符，取 $gamma = 8 pi G > 0$。

#numberedeq("712")[$ M = V \( Q - Lambda \) \/ gamma = omega \( \[ d \] + \[ c + B k \] + u \( u + 2 \) \[ k \] \) . $]

#strong[独立假说二　相位响应。] 同一参考态换接正负单位，测两支源值。其半差加上外加偏置 $p$ 给出相对转动的固有时速率。忽略公共相位，历时 $h$ 的门为

#numberedeq("713")[$ f = - omega \( { c \, k }_(+) \) + p \, #h(2em) U = cos \( f h \) upright(bold(1)) + i sin \( f h \) B . $]

#statement[#strong[定理 246　局部强度。] 上述响应成立且外口关闭，即 $p = 0$ 时，]

#numberedeq("714")[$ omega \( \[ d \] \) + u \| f \| lt.eq M . $]

令 $t = 1 + u$，$A = omega \( \[ c \] \) + t^2 omega \( \[ k \] \)$。对 $z = k \, B k$ 分别用 $omega \( \[ c plus.minus t z \] \) gt.eq 0$，得 $t \| omega \( { c \, z }_(+) \) \| lt.eq A$。第二次估计使式（712）至少留下 $\( 1 - 1 \/ t \) A$ 给工作和钟。第一次使此项至少等于 $u \| f \|$。无需乘积态或时间平移对称性。

#strong[反例 H.1　相消。] 若 $u = 0$，取交换反射正本征态及实标量 $d = 1 \, c = - k$。仍有 $M = 1$，但 $f = 2 k^2$。两正交投影能在任意短的时间内交换。关闭外口无法替代第一项假说里的钟代价。

#block(width:100%,above:14pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L114")[Source.contact] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L359")[Contact.reduction] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L306")[Contact.local\_bound] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L471")[Rail.unbounded]]
]

#pagebreak()

// H.3　无需全空间一致上界
#sheet(14.2pt,16.4pt,24.8pt)[
#show math.equation.where(block:true):set text(size:13.0pt, fill:deep)
#show math.equation.where(block:true):set block(above:14pt,below:14pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:14pt,below:14pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:14pt,below:14pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== H.3　无需全空间一致上界
一次只开一条近邻链路。接触 $i$ 的地址为 $n_i$，记录时长为 $Delta t_i$，固有时长为 $h_i$，总记录时长至多为 $T$。相隔至少两格的反射对易。与足够远的全部反射对易的探针稠密。允许多次重访和任意次序。

各站有连续的正钟速 $N_n$ 和连续的源包络 $M_n$，源包络覆盖每次起点的实际读数。对有限记录区间，令 $hat(g) = max \( 1 \, sup g \)$，$W_n = hat(M)_n hat(N)_n$。中值定理及式（714）给出

#numberedeq("715")[$ h_i = N_(n_i) \( s_i \) Delta t_i \, #h(2em) \| f_i \| h_i lt.eq W_(n_i) Delta t_i \/ u . $]

#statement[#strong[定理 247　按位置加权。] 上述闭口串行协议若满足 $sum_n W_n^(- 1) = oo$，其评分拉回与逆同时有逐点范数极限，彼此互逆。对所有制备对，称序和保持不变。]

#strong[证明。] 记 $F_m$ 为前 $m$ 次接触的拉回，$F_(m \, n)$ 删去地址不小于 $n$ 的门。令 $a_n \( m \)$ 为此段地址恰为 $n$ 的各项 $2 \| f_i \| h_i$ 之和。对任意有限位置集 $E$ 和在切口以内的探针 $x$，

#numberedeq("716")[$ sum_(n in E) a_n \( m \) \/ W_n lt.eq 2 T \/ u \, quad norm(F_m^(plus.minus 1) x - F_(m \, n)^(plus.minus 1) x) lt.eq a_n \( m \) norm(x) . $]

第一式用时段互不重叠。第二式逐门相减，切口以远的门与保留门对易，只有切口本身需要估计。选远处的 $E$ 使倒数和任意大。必有同一处对每个前缀都小，否则取各处首次超限的最晚时刻即矛盾。固定截断内余时趋于零，故正逆均收敛。由等距性和稠密性推广，并取极限于逆恒等式。

#block(width:100%,above:14pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L229")[Chart.budget] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L114")[Wire.barrier] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L212")[Wire.screen] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L432")[Windows.simultaneous] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L459")[Windows.interchange]]
]

#pagebreak()

// H.4　两个级数的充要判据
#sheet(12.9pt,11.45pt,16.5pt)[
#show math.equation.where(block:true):set text(size:12.45pt, fill:deep)
#show math.equation.where(block:true):set block(above:8pt,below:8pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:8pt,below:8pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:8pt,below:8pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:5.5pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== H.4　两个级数的充要判据
在每个切口指定一组外部测试。与全部测试对易的评分称为内部评分。左侧反射在内部，右侧反射属于测试，最终处处在内部的评分稠密。两站实光学坐标的距离为 $d_n$。

#strong[独立假说三　可检出的传播。] 当切口处的一次接触把某个内部评分传到外部可检出的范围，要求这段时间内存在连接两站的因果路径，故 $Delta t_i gt.eq d_(n_i)$。这项检验只涉及正向接触。

#statement[#strong[定理 248　所有串行协议。] 在补论第 17 节的紧算符代数的单位化中，取 $u = 1$，固定位置与 $W_n gt.eq 1$。满足前三项假说及 H.3 条件的闭口协议，在任意有限时间内都保持制备可辨性与称序和，当且仅当]

#numberedeq("717")[$ sum_n W_n^(- 1) = oo quad or quad sum_n d_n = oo . $]

#strong[充分性。] 第一种情形用定理 247。第二种情形必有任意远的切口，其每次接触均短于光程，否则为每条链路选一次就会超过总时长。对转角为 $theta$ 的反射门的共轭作用 $G$，展开平方得

#numberedeq("718")[$ G^(- 1) x = G^2 x - \( 4 cos^2 theta - 1 \) \( G x - x \) . $]

因此这些切口双向保持内部。删掉切口右侧全部门对内部评分无影响。固定截断的时间极限给出结论。若初始评分 $x$ 在自 $j$ 起的切口内，而两制备最终完全合并，令 $delta > 0$ 为它们在该评分上的初始期望差的绝对值。结合式（716）的单点估计还得到

#numberedeq("719")[$ T gt.eq sum_(n gt.eq j + 1) max \( d_n \, r \/ W_n \) \, #h(2em) r = delta u \/ \( 4 norm(x) \) . $]

每站必须同时负担两种时间代价。必要性将在 H.6 用一次具体交换实现。

#graphic("verification/control-range.svg")[图 47　左图比较倒数和。右图两项交替占优，总用时至少为十八。]

#block(width:100%,above:14pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L329")[Cone.back] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L520")[Relay.precise] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L833")[Relay.price] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/OpticalChain.lean#L223")[Optical.criterion]]
]

#pagebreak()

// H.5　用可进入的因果路径定义隔离
#sheet(13.8pt,15.6pt,23pt)[
#show math.equation.where(block:true):set text(size:13.0pt, fill:deep)
#show math.equation.where(block:true):set block(above:14pt,below:14pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:14pt,below:14pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:14pt,below:14pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== H.5　用可进入的因果路径定义隔离
给出一个可由度规检验的加强条件。考虑单一向外延伸的径向端。钟速 $N$ 与径向标尺 $m$ 均为正，可随时刻改变，要求比值只依赖位置。引入光学坐标 $F$。

#numberedeq("720")[$ d s_(upright(r a d))^2 = - N^2 d t^2 + m^2 d x^2 \, #h(2em) F' \( x \) = m \/ N . $]

#strong[隔离试验。] 除关闭偏置端口外，要求从任意位置向外回溯的每一条无限延伸的径向因果来路 $t = tau \( x \)$ 都达到 $t lt.eq 0$。它排除绕过初始面的可能信号，无需测量信息或能量。多端空间还须检查各端和横向通路。以下限定在此径向模型。

#statement[#strong[定理 249　有限作用区。] 在 H.2 至 H.4 的响应、局部性与连续读数条件下，若站点 $x_n arrow.r oo$ 且通过隔离试验，则每个局部探针在任意有限记录区间内只需有限多个站。影响它的固有速率和记录速率有共同的有限上界。任意制备可按其初始可辨程度恢复。]

#strong[证明。] 首先检验初始面覆盖等价于

#numberedeq("721")[$ lim_(x arrow.r oo) F \( x \) = oo . $]

因果性给出 $\( tau + F \)' lt.eq 0$，故式（721）足够。反向取任意常数 $b$ 和零线 $tau = b - F$ 即得必要性。信号投影到光学坐标后速率至多为一。选择一个与探针所在站相距超过总时长的站。由定理 248 的证明，两站之间必有一个双向阻断切口。

取保留站中 $W_n \/ u$ 的最大值再加一为 $B_0$。式（714）和（715）控制两种速率。对前缀 $i lt.eq l$，逐门相加即得

#numberedeq("722")[$ norm(F_l^(plus.minus 1) x - F_i^(plus.minus 1) x) lt.eq 2 B_0 \( t_l - t_i \) norm(x) . $]

正逆柯西性给出满射拉回。它保持评分及其平方的期望，故称序和守恒。

#block(width:100%,above:14pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L77")[EndChart.cauchy] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L232")[Signals.exact\_cut] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L308")[Signals.strength] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L332")[Signals.conservation]]
]

#pagebreak()

// H.6　两个级数收敛时怎样失去一个相位
#sheet(14.3pt,17.1pt,26pt)[
#show math.equation.where(block:true):set text(size:13.0pt, fill:deep)
#show math.equation.where(block:true):set block(above:14pt,below:14pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:14pt,below:14pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:14pt,below:14pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== H.6　两个级数收敛时怎样失去一个相位
#strong[必要性证明（定理 248）。] 在 $ell^2 \( bb(N) \)$ 上记 $e_j$ 的投影为 $P_j$。取 $Z = upright(bold(1)) - 2 P_0$，依次施加反射 $B_i$，交换第 $i$ 与下一基向量。下列正交制备在第零步有四分之一周相对相位，此后总有一个分量固定于零号。故每步的反射均值 $p_i$ 与输入标签无关。

#numberedeq("723")[$ xi_plus.minus = e^(i pi Z \/ 4) \( plus.minus e_0 + e_1 \) \/ sqrt(2) \, #h(2em) p_0 = 0 \, quad p_(i gt.eq 1) = 1 \/ 2 . $]

令 $alpha_i = 9 - 4 p_i$。用单位钟速，取

#numberedeq("724")[$ h_i = max \( d_i \, pi alpha_i \/ \( 8 W_i \) \) \, quad w_i = pi \/ \( 8 h_i \) \, $]

#numberedeq("725")[$ k = sqrt(w_i) \, quad c = - 2 k \, quad d = sqrt(W_i - \( alpha_i - 1 \) w_i) . $]

根号合法，源恰为 $W_i$，相位转角为 $pi \/ 2$。每次直线路径都能按时走完。以右侧反射为外部测试，有限矩阵加单位给出稠密评分。两级数收敛使总用时有限。

记右移为 $L$。每个矩阵单位经过足够多门拉回后，两指标各增一。由范数稠密性，最终拉回在紧算符 $K$ 上满足

#numberedeq("726")[$ F \( lambda upright(bold(1)) + K \) = lambda upright(bold(1)) + L K L^(*) . $]

像中元素全部与 $P_0$ 对易，两种制备在其上完全相同。每个有限前缀的称序和为 $1 \/ 2$，极限读出的和为零。逆拉回在固定评分 $Z$ 上的各项两两距离为二。这既完成了充要判据，也说明仅证明有限实验可逆会漏掉什么。

#block(width:100%,above:14pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L364")[Rail.populations] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/OpticalChain.lean#L166")[Optical.exact\_profile] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L184")[Exchanges.terminal] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L267")[Rail.erased] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L273")[Rail.record]]
]

#pagebreak()

// H.7　在同一时空内实现整条链
#sheet(13.4pt,12.8pt,18pt)[
#show math.equation.where(block:true):set text(size:12.45pt, fill:deep)
#show math.equation.where(block:true):set block(above:8pt,below:8pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:8pt,below:8pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:8pt,below:8pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:5.5pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== H.7　在同一时空内实现整条链
#strong[反例 H.2　静态管道。] 取 $gamma = 1 \, Lambda = 0$ 和单位二球。比较钟速 $N = e^x$ 及 $N = 1$。由两个二维因子的高斯曲率分别为 $- N'' \/ N$ 和一，得正交标架中的爱因斯坦张量

#numberedeq("727")[$ d s^2 = - N^2 d t^2 + d x^2 + d Omega_2^2 \, #h(2em) G_(hat(a) hat(b)) = "diag" \( 1 \, - 1 \, N'' \/ N \, N'' \/ N \) . $]

令 $ell = log 2$，站点在 $i ell$，格子左界在 $i ell + log ell$。每格体积 $V = 4 pi ell$，站点钟速恰为格内均值。两例局部脉冲相同。每格历时两个固有时单位。令 $q$ 为固有时减一后截到单位区间的值。以式（723）的均值接线。

#numberedeq("728")[$ A = pi \( 3 q^2 - 2 q^3 \) \/ 2 \, quad f = A' \, quad H_(upright(o p)) = \( V + p_i f \) upright(bold(1)) - f B_i . $]

补论第 32--35 节由四臂相加得到这个算符，核对它既产生转角又有恒定期望 $V$。若三方向虚伸长为 $lambda \, mu \, nu$，让两种材料的合源分别变成 $V lambda \/ \( mu nu \)$ 和 $V lambda$。负偏导除以体积给出式（727）的全部主压强。取零动量和零非对角应力。

在指数管道，各步起点为 $4 \( 1 - 2^(- i) \)$。足速信号在实际旋转前就能到达。对任意固定评分，连同部分旋转也收敛到式（726）。故

#numberedeq("729")[$ lim_(t arrow.t 4) I_t = 1 \/ 2 \, #h(2em) I_(upright(e n d)) = 0 . $]

零线 $tau = e^(- x)$ 始终为正，隔离试验未通过。均匀管道通过，每个有限时刻可辨。这一比较采用半经典期望应力与给定启动程序，未证明任意时刻插入干预后的微观因果性。

#graphic("verification/control-clocks.svg")[图 48　相同的本地旋转时段，在均匀管道与指数管道中的记录时间。]

#block(width:100%,above:14pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/MatchedDrive.lean#L290")[Matched.matched] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L570")[Throat.all\_cells] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L696")[Throat.terminal] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L749")[Throat.obstruction] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/UniformTube.lean#L290")[Plain.comparison]]
]

#pagebreak()

// H.8　把称序和接到一个引力源上
#sheet(13.05pt,12.3pt,18pt)[
#show math.equation.where(block:true):set text(size:12.45pt, fill:deep)
#show math.equation.where(block:true):set block(above:8pt,below:8pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:8pt,below:8pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:8pt,below:8pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:5.5pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== H.8　把称序和接到一个引力源上
从此取待机参数为一，用 $u \, v$ 表示一对单位向量。在任意复希尔伯特空间上允许有界自伴评分。用同一瞬时对称发生元 $D_t$ 驱动两向量，关闭输入。只比较已存在、强可微且处在共同定义域中的解。

#statement[#strong[定理 250　量子标记。] 记向量对应的秩一投影为 $P_u \, P_v$。最优评分、收益与跨时不变量为]

#numberedeq("730")[$ x_(*) = P_u - P_v \, quad I = \( 1 - \| chevron.l u \, v chevron.r \|^2 \) \/ 2 \, quad frac(d, d t) chevron.l u \, v chevron.r = 0 . $]

#strong[证明。] 对任意评分 $x$，将 $\( upright(bold(1)) - x \) u$ 与 $v$ 配对，再将 $u$ 与 $\( upright(bold(1)) + x \) v$ 配对。相加后评分项消去。柯西不等式给出平方风险下界 $\| chevron.l u \, v chevron.r \|^2$，所列评分达到等号。内积求导时发生元的两项相消，不需要它恒定。

让投影 $P$ 保持定义域并与发生元对易。初态取公共投影相同、余下分量正交。对投影后的内积再次求导，得全程

#numberedeq("731")[$ P u = P v \, #h(2em) chevron.l P^perp u \, P^perp v chevron.r = 0 \, #h(2em) p = norm(P u)^2 = sqrt(1 - 2 I) . $]

在这两个子空间分别接线。用 $L \( x \, y \) = x P + y P^perp$，标定 $b gt.eq 0 \, g > 0$。补论第 42 节的四臂合成 $L \( b + 29 g \, b + 53 g \)$。它既是发生元又是源，均值为

#numberedeq("732")[$ M = b + \( 53 - 24 sqrt(1 - 2 I) \) g . $]

因此两事件称序和相同当且仅当归一化源相同。两种制备给出同一个源。若控制还依赖其他量，必须另验共同驱动。

#graphic("verification/control-gains.svg")[图 49　左图只改变测量代价。右图改变标记概率，比较称序和与归一化源。]

#block(width:100%,above:14pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L49")[Tag.exact\_gain] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L97")[Run.overlap] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L229")[Plate.persistent] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L421")[Plate.coincidence] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L492")[Reading.iff\_transfer]]
]

#pagebreak()

// H.9　从无量纲读数到有量纲总量
#sheet(14.2pt,16.4pt,24.8pt)[
#show math.equation.where(block:true):set text(size:13.0pt, fill:deep)
#show math.equation.where(block:true):set block(above:14pt,below:14pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:14pt,below:14pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:14pt,below:14pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== H.9　从无量纲读数到有量纲总量
#strong[独立假说四　方向标定。] 在指定随体切片上，以各向同性实验确定迹的单位，以非各向同性实验检验方向偏差的响应。令 $kappa gt.eq 0$ 与曲率同量纲。采用

#numberedeq("733")[$ v_J = 6 / 5 norm(J - Q upright(bold(1)) \/ 3)_F^2 \, quad E_kappa = 1 / gamma integral #scale(x: 120%, y: 120%)[\(] sqrt(\( kappa + \| Q \| \)^2 + v_J) - kappa #scale(x: 120%, y: 120%)[\)] thin d V . $]

此量包含内禀曲率和方向伸缩率的余子式，直接在无边界空间积分。读数不随作用量端点项改变，不使用正则哈密顿量、净引力通量或散射数据。以下说的总量都指此标定。它的物理解释仍需独立的力学检验。

#statement[#strong[定理 251　闭合三维球面。] 取 $gamma = 1 \, Lambda = 0$，半径 $a > 0$，法向速度 $v = dot(a)$，单位体积 $V_0 = 2 pi^2$。令仪器曲线只依赖半径。在 H.8 的标记实验中，记一次实测的称序和为 $I_s$，令 $C_s = 53 - 24 sqrt(1 - 2 I_s)$。则]

#numberedeq("734")[$ E_kappa \( t \) = 3 V_0 a_t \( 1 + v_t^2 \) = b \( a_t \) + C_s g \( a_t \) . $]

#strong[证明。] 每个主截面给出 $\( 1 + v^2 \) \/ a^2$，方向偏差为零。积分得中项。法向约束使它等于合源。由定理 249 可无损读取，定理 250 及式（732）把系数从初始事件传来。两时刻半径相同即有相同总量。静态时它为正常数。

在两条曲线可微处，固定标记取体积虚功，沿真实解另作时间微分，得到

#numberedeq("735")[$ P = - frac(b' + C_s g', 3 V_0 a^2) \, #h(2em) dot(E)_kappa = - 3 V_0 a^2 v P . $]

没有预设守恒。静态时几何本身也足以固定读数。称序和提供了跨尺度预报和独立核对。

#block(width:100%,above:14pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L609")[Sphere.calibrate] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L624")[Sphere.forecast] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L639")[Sphere.rigid] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L680")[Sphere.work] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L402")[Recorder.round]]
]

#pagebreak()

// H.10　封闭宇宙里会合的两条过去
#sheet(13.45pt,13pt,19.2pt)[
#show math.equation.where(block:true):set text(size:12.45pt, fill:deep)
#show math.equation.where(block:true):set block(above:8pt,below:8pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:8pt,below:8pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:8pt,below:8pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:5.5pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== H.10　封闭宇宙里会合的两条过去
#strong[反例 H.3　光滑性不足的材料。] 在三维量子空间取公共分量沿第一轴、其余两个分量各沿另一轴，振幅的模都为 $1 \/ sqrt(2)$。于是 $I = 3 \/ 8$，$C_s = 41$。保持同一套标记和材料，取

#numberedeq("736")[$ g = V_0 a \/ 20 \, #h(2em) b = V_0 a \[ 19 \/ 20 + 3 \( a - 1 \) sqrt(\( a - 1 \)_(+)) \] . $]

令 $d = 0 \, plus.minus 1$ 只用于列举解，不出现在场方程中。取

#numberedeq("737")[$ q = \( d t \/ 4 \)_(+) \, quad a = 1 + q^4 \, quad v = d q^3 \, quad dot(v) = 3 q^2 \/ 4 . $]

接合点二阶可微。因 $v^2 = q^6$，式（734）成立。由式（735）取虚功导数，三个主压强相同，动量与非对角应力均为零，且

#numberedeq("738")[$ rho = 3 \( 1 + v^2 \) \/ a^2 \, #h(2em) P = - \( 1 + v^2 + 2 a dot(v) \) \/ a^2 . $]

这核对了全部约化的爱因斯坦方程。还有 $a^2 \( rho + P \) = 1 + \( q^2 - 1 \)^2 \( q^2 + 2 \) \/ 2$，故 $rho > \| P \|$。各量子分量按实测谱线转相。令 $A_j$ 为从零起积分的完整相位，则

#numberedeq("739")[$ dot(A)_j = b + j g quad \( j = 29 \, 53 \) \, #h(2em) 0 < dot(A)_53 - dot(A)_29 = 24 g lt.eq 2 E_kappa . $]

在 $t gt.eq 0$，内收解与静止解的全部记录相同，包括不按整周取余的两支相位和钟数。但它们在 $t = - 4$ 的总量相差四倍。即使拥有整个未来，也无法读出唯一过去。每条解内部的标记守恒与这件事相容。

#graphic("verification/control-fork.svg")[图 50　内收、静止和外扩三条解的半径与总量。零时刻读数相同。]

#block(width:100%,above:14pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L639")[Direction.match\_field] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L203")[Direction.margin] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L617")[Direction.active] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L558")[Fork.merge] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L568")[Fork.no\_history]]
]

#pagebreak()

// H.11　把因果性与解的唯一性分开
#sheet(14.2pt,16.4pt,24.8pt)[
#show math.equation.where(block:true):set text(size:13.0pt, fill:deep)
#show math.equation.where(block:true):set block(above:14pt,below:14pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:14pt,below:14pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:14pt,below:14pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== H.11　把因果性与解的唯一性分开
#statement[#strong[定理 252　重定义的限度。] 在包含 H.10 三条解的类中，任取一个比较两条历史的实数总分。若它在完全相同的过去上为零，在不同的当前记录上严格为正，就不可能对每一对解跨时守恒。]

#strong[证明。] 静止解和外扩解截至零时刻的整个过去相同，任意正时刻的半径不同。故两者的分数从零变为正。证明允许任意长的历史、任意多个可获得的导数、联合量子涨落及非线性几何项。用事后赋予的分支编号会违反第一项条件。

发生元即使连同公共相位也有局部强度界。在式（734）下，$b gt.eq 0 \, g > 0$ 给出

#numberedeq("740")[$ norm(D_t) lt.eq b + 53 g lt.eq \( 53 \/ 29 \) M = \( 159 \/ 29 \) V_0 a \( 1 + v^2 \) . $]

这个界在紧时间段上有限。反例的困难出在式（736）的虚功力，其增量与半径增量之比在静止点附近无界。它没有否定良定物质方程下的爱因斯坦初值理论。

#statement[#strong[定理 253　恢复耦合历史。] 在 H.9 的共同材料及投影下，若固定标记的压强关于正半径为 $C^1$，则相同的半径、速度和两态向量在公共连通区间上确定同一条解。]

#strong[证明。] 称序和确定相同的材料系数。由空间方程，

#numberedeq("741")[$ dot(a) = v \, #h(2em) dot(v) = - \( 1 + v^2 + a^2 P \) \/ \( 2 a \) . $]

右边局部利普希茨，正逆解唯一。几何固定后，两态受同一发生元驱动，再用式（730）。同一时刻对准的相位钟也一致。例如去掉式（736）中含根号的项，$a = 1 \, v = 0$ 就是唯一通过该初值的解。两分量仍在转相，总量为 $3 V_0$。

#block(width:100%,above:14pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L577")[Fork.obstruction] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L725")[Fork.rough] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L932")[Sphere.strength] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L847")[Sphere.history] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L870")[Sphere.same\_time]]
]

#pagebreak()

// H.12　三条标尺如何进入场方程
#sheet(14.2pt,16.4pt,24.8pt)[
#show math.equation.where(block:true):set text(size:13.0pt, fill:deep)
#show math.equation.where(block:true):set block(above:14pt,below:14pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:14pt,below:14pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:14pt,below:14pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== H.12　三条标尺如何进入场方程
取平直三环面，坐标周期为一，$gamma = 1 \, Lambda = 0$。用法向固有时。三条正周期 $a_i$ 给出 $V = a_1 a_2 a_3$，$y_i = 1 \/ a_i$，$h_i = dot(a)_i \/ a_i$，$theta = sum_i h_i$。以独立伸长试验标定

#numberedeq("742")[$ b = b_0 + sum_i B_i y_i \, #h(2em) g = g_0 + sum_i G_i y_i . $]

#statement[#strong[定理 254　用一次初值检验法向约束。] 设 $b \, g$ 在初始事件为正，取 H.8 的标记。令 $A_i = B_i + C_s G_i$，$M = b + C_s g$，$rho = M \/ V$。由称序守恒和虚功，]

#numberedeq("743")[$ p_i = - a_i partial_(a_i) M \/ V = A_i y_i \/ V \, #h(2em) dot(M) = - V sum_i h_i p_i . $]

取空间演化方程及 $Q = sum_(i < j) h_i h_j$。若起点 $Q = rho$，局部存在唯一的耦合解且沿解恒有该等式。

#numberedeq("744")[$ dot(y)_i = - h_i y_i \, #h(2em) dot(h)_i = - theta h_i + p_i + \( rho - sum_j p_j \) \/ 2 . $]

#strong[证明。] 联立式（739）的两支相位速率。八个实变量的右端为多项式，故在正数据附近局部可解且唯一。按两个投影分别转相还原量子态，式（732）给出所用源。对式（742）沿解求导得到式（743）的功率。因而

#numberedeq("745")[$ dot(rho) = - theta rho - sum_i h_i p_i \, #h(2em) frac(d, d t) \[ V^2 \( Q - rho \) \] = 0 . $]

第二式由式（744）对方向乘积求导并代入第一式得到。初始误差为零，体积为正，故约束传播。再代回可逐分量核对爱因斯坦方程。此模型下正源不允许所有方向速率同时为零。

#block(width:100%,above:14pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L88")[Rule.virtual] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L227")[Periods.work] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L211")[Periods.einstein] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L482")[Launch.solve] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L388")[Periods.history]]
]

#pagebreak()

// H.13　非静态总量与三个方向的变化率
#sheet(13.05pt,12.3pt,18pt)[
#show math.equation.where(block:true):set text(size:12.45pt, fill:deep)
#show math.equation.where(block:true):set block(above:8pt,below:8pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:8pt,below:8pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:8pt,below:8pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:5.5pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== H.13　非静态总量与三个方向的变化率
#statement[#strong[定理 255　三轴总量。] 对定理 254 的解，令 $w = \( h_2 h_3 \, h_3 h_1 \, h_1 h_2 \)$。空间内禀曲率为零，三个分量是 $J$ 的本征值。一次称序和测量确定 $M = b + C_s g$ 在各尺度的函数。此时]

#numberedeq("746")[$ v_J = 2 / 5 sum_(i < j) \( w_i - w_j \)^2 \, #h(2em) E_kappa = sqrt(\( kappa V + M \)^2 + V^2 v_J) - kappa V . $]

#strong[证明。] 把已传播的法向约束 $Q = M \/ V > 0$ 代入式（733），齐次积分即可。移项平方得到

#numberedeq("747")[$ \( E_kappa - M \) \( E_kappa + M + 2 kappa V \) = V^2 v_J . $]

所以总量不小于源。若三个乘积相等，则由迹为正知三者皆非零，三条速率相同。若乘积不同，令 $D = sqrt(\( kappa + Q \)^2 + v_J)$。直接微分得

#numberedeq("748")[$ dot(E)_kappa = theta E_kappa + V \[ 2 \( kappa + Q \) dot(Q) + dot(v)_J \] \/ \( 2 D \) . $]

右端的速率导数均由式（744）确定。源功率和几何功率一般不同。

#strong[反例 H.4　同一事件的两种功率。] 在单位周期处取 $h = \( 1 \, 2 \, 3 \)$，$b_0 = 9 \/ 10 \, g_0 = 1 \/ 25$，$B = \( 1 \, 2 \, 3 \)$，$G_i = B_i \/ 100$，$I_s = 3 \/ 8$。约束两侧都是十一，故存在经过这组数据的解。在 $kappa = 0$ 时有

#numberedeq("749")[$ E_0 = sqrt(657 \/ 5) \, #h(2em) dot(M) = - 987 \/ 50 \, #h(2em) dot(E)_0 = - 61029 \/ \( 250 sqrt(657 \/ 5) \) . $]

若能独立测出各向异性事件的总量，式（747）可唯一反解本族的参数。用式（746）算出的数回代，只能核对代数。

#graphic("verification/control-shear.svg")[图 51　横轴为标定参数。右图实线为总量与源之差，虚线为对应的功率差。]

#block(width:100%,above:14pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L254")[Periods.forecast] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L311")[Periods.power] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L689")[Launch.triaxial] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L724")[Launch.unequal] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L771")[Periods.calibrator]]
]

#pagebreak()

// H.14　全部方向静止时的整场结论
#sheet(14.2pt,16.4pt,24.8pt)[
#show math.equation.where(block:true):set text(size:13.0pt, fill:deep)
#show math.equation.where(block:true):set block(above:14pt,below:14pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:14pt,below:14pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:14pt,below:14pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== H.14　全部方向静止时的整场结论
对每个随体点及方向测量长度 $L_t \( x \, v \) > 0$。用六个足以重建对称张量的方向，在求导时冻结方向标签。用当地钟速 $N_t \( x \) > 0$ 换算固有时间，得到

#numberedeq("750")[$ r_j \( t \, x \) = N_t \( x \)^(- 1) partial_t log L_t \( x \, v_j \) . $]

以整张长度场确定内禀曲率、体积测度以及材料函数 $b_t \, g_t \, n_t$，其中最后一个为数量密度。各点有独立保持的标记和满足定理 249 的读出。记初始实测称序和场为 $i \( x \)$。取

#numberedeq("751")[$ q_t = Lambda + gamma n_t \[ b_t + \( 53 - 24 sqrt(1 - 2 i) \) g_t \] . $]

#statement[#strong[定理 256　标记场的总量传递。] 若法向约束由这些合源满足，用 $q_t$ 代替式（733）中的迹得到的预报 $cal(E)_t \( i \)$ 等于实际 $E_kappa \( t \)$。若在一个连通开时间区间内，每点每个方向的长度导数处处为零，则任意两个时刻都有]

#numberedeq("752")[$ E_kappa \( s \) = cal(E)_s \( i \) = cal(E)_t \( i \) = E_kappa \( t \) . $]

#strong[证明。] 由记录仪的恢复定理和共同驱动，实际读出的和在各点保持。式（732）把它转成合源，法向约束给出迹。这证明两个外侧等号。方向导数全为零使整张长度场不变，伸缩率为零，曲率、材料和测度相同。这证明中间等号，对任何固定输入场都成立。

这里没有冻结钟速，也没有引入时间平移。若内部交换使点标记失效，仅仅关闭系统外口无法证明外侧等号。积分先取扩展非负实数值，有限性要另查。

#block(width:100%,above:14pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L368")[Recorder.actual] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L448")[Recorder.all\_directions] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L453")[Recorder.fixed\_label] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L466")[Recorder.static]]
]

#pagebreak()

// H.15　空间收敛、严格正性与标定唯一性
#sheet(14.2pt,16.4pt,24.8pt)[
#show math.equation.where(block:true):set text(size:13.0pt, fill:deep)
#show math.equation.where(block:true):set block(above:14pt,below:14pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:14pt,below:14pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:14pt,below:14pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== H.15　空间收敛、严格正性与标定唯一性
#statement[#strong[定理 257　空间收敛。] 令 $A = \| q_t \|$，$B = v_J \/ \( kappa + sqrt(v_J) \)$，在 $v_J = 0$ 处取 $B = 0$。以 $epsilon_kappa$ 记式（733）的体积密度。对可测数据有]

#numberedeq("753")[$ \( A + B \) \/ 2 lt.eq gamma epsilon_kappa lt.eq A + B . $]

因此有限性等价于两项分别可积。把两侧加上标定常数再平方。下界用 $v_J gt.eq kappa B + B^2$ 和 $3 A^2 - 2 A B + 3 B^2 gt.eq 0$，上界用 $kappa + B gt.eq sqrt(v_J)$。若扫描的权重推到实际体积测度，仪器对常量按体积计量，对不交区域可加并保持单调极限，先对简单函数再取极限，即得扫描次序无关。

#strong[反例 H.5　相同读数的三个结果。] 取 $gamma = 1$，采用 H.10 的标记，$I = 3 \/ 8$，每个标准单元的合源为 $L = 3 V_0$。比较三种几何。

在 H.11 的静止球面上，总量为 $L$。在单位二球与实轴的静态乘积中，每格体积取 $L$，材料只对轴向相对伸长作同比例响应。源密度为一，三个压强为 $\( - 1 \, 0 \, 0 \)$。令 $Lambda = 0$，则每单位轴长贡献

#numberedeq("754")[$ 4 pi \( sqrt(\( kappa + 1 \)^2 + 4 \/ 5) - kappa \) > 0 . $]

两端光程均无穷大，总量发散。另取体积 $L$ 的静止平直环面，材料对三向均同比例响应。三个压强都是负一，$Lambda = - 1$ 抵消源，应力与零爱因斯坦张量相符，几何总量为零。

三例的钟都前进。局部历史可恢复不要求无穷远处的源衰减。再由式（747），不同标定还可在相同各向异性数据上给出不同总量。

#block(width:100%,above:14pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L908")[Survey.scan] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L917")[Survey.finite] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L1001")[Boundary.cylinder\_test] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L1026")[Boundary.torus\_test] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L791")[Periods.separate]]
]

#pagebreak()

// H.16　推导的适用范围与机器核查
#sheet(14.2pt,16.4pt,24.8pt)[
#show math.equation.where(block:true):set text(size:13.0pt, fill:deep)
#show math.equation.where(block:true):set block(above:14pt,below:14pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:14pt,below:14pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:14pt,below:14pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== H.16　推导的适用范围与机器核查
#strong[可以测量什么。] 对指定的制备和代价，称和序可各自优化。二者之和度量这项实验的预测能力。单次分解见式（710），跨时守恒还要证明评分能保真传递。器件相消、无穷交换与封闭宇宙分支检验了不同的必要环节。

#strong[能量预报多用到什么。] 标记制备把实际称序和连到源，独立的仪器谱线和引力常数给出单位，标尺及场方程确定几何约束。静态预报见式（752），非静态三轴预报见式（746）和（748）。只给一个无量纲数无法确定绝对总量。半经典期望应力的验证也没有给出量子化度规的演化方程。

#strong[如何复核。] #link("https://github.com/beiyu252/papers/blob/af5beea725934cdda8311df99bdec18af747220e/symmetry-order/verification/CONTROL.md")[时钟与引力补论]及其#link("https://github.com/beiyu252/papers/blob/af5beea725934cdda8311df99bdec18af747220e/symmetry-order/verification/CONTROL.pdf")[排印版]给出 75 节推导和 16 项参考文献。前 38 节讨论局部作用、因果路径和交换反例，第 39 至 68 节推导标记、分支、功率与空间积分。#link("https://github.com/beiyu252/papers/blob/af5beea725934cdda8311df99bdec18af747220e/symmetry-order/verification/control.html")[离线实验]可以分别改变钟速、标记、方向速率和标定参数。

#link("https://github.com/beiyu252/papers/blob/af5beea725934cdda8311df99bdec18af747220e/symmetry-order/verification/CONTROL.proofs.md")[新增证明索引]把 13 个模块的 595 条具名定理逐条连到源文件和公理报告。#link("https://github.com/beiyu252/papers/blob/af5beea725934cdda8311df99bdec18af747220e/symmetry-order/verification/check_control.py")[验证程序]重放全部本地声明，检查关键依赖并运行故障测试。#link("https://github.com/beiyu252/papers/blob/af5beea725934cdda8311df99bdec18af747220e/symmetry-order/verification/CONTROL.txt")[运行记录]覆盖 773 个项目模块、18,533 个声明及其中 12,781 个定理常量。另查 105 个根结论、3,909 条依赖路径和 1,630 项排除关系。16 项依赖与公理改动均被拒绝。

独立符号计算核对 6,282 项标量或矩阵元，识别出 105 项被改动的预言。内核核查数学推理，实验仍须检验响应和标定。对任意含引力孤立系统的无条件命题，以上反例给出了不能省略的限制。
]

#pagebreak()

// 附录 I　空间极限、时空反作用与称序守恒
#sheet(13.55pt,14.7pt,22pt)[
#metadata("network") <network>
#show math.equation.where(block:true):set text(size:12.8pt, fill:deep)
#show math.equation.where(block:true):set block(above:15pt,below:15pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:15pt,below:15pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:15pt,below:15pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
= 附录 I　空间极限、时空反作用与称序守恒
== I.1　两个可分别优化的物理量
附录 H 的外口封闭条件没有排除内部振幅相消，也没有规定同时进行的无限多次交换如何取极限。我们从同一问题的两个实验开始。一个限制评分必须尊重物理镜像，另一个测量解除限制后还能减少多少预测误差。两项都以等先验二元预测的均方损失降幅为单位，保留系数 $1 \/ 2$。

给定两制备 $rho \, sigma$ 和自伴评分，令

#numberedeq("755")[$ ell \( b \) = \( rho - sigma \) \( b \) \/ 2 \, quad Q \( b \) = \( rho + sigma \) \( b^2 \) \/ 2 \, quad I = sup_b \[ ell \( b \) - Q \( b \) \/ 2 \] . $]

设 $V$ 为镜像不变的评分空间。例子是要求钟速场平移标号 $a \, - a$ 上的评分相同。对独立测定的代价 $m gt.eq 0$，令

#numberedeq("756")[$ F_m \( b \, d \) = ell \( b \) - \[ Q \( b \) + m Q \( d \) \] \/ 2 . $]

取公共臂的最优收益与任意修正所能取得的剩余改善，

#numberedeq("757")[$ S & = sup_(b in V) F_m \( b \, b \) \,\ O & = inf_(b in V) sup_(x \, y) #scale(x: 120%, y: 120%)[\[] F_m \( b + x \, b + y \) - F_m \( b \, b \) #scale(x: 120%, y: 120%)[\]] . $]

#statement[#strong[定理 258　联合称序分解。] 若 $S_0$ 是零代价的受限最优值，则]

#numberedeq("758")[$ S = S_0 \/ \( 1 + m \) \, quad O = I - S_0 + m S_0 \/ \( 1 + m \) \, quad 0 lt.eq S + O = I lt.eq 1 \/ 2 . $]

#strong[证明。] 在公共臂上用 $\( 1 + m \) b$ 双向换元。给定任意基准，修正后的两臂遍历全部评分，第二臂取零即可逼近全局上确界。对基准取下确界。非负性来自零评分，整体上界来自损失非负。这一步只涉及同一时刻。下文另证跨时传输。

#block(width:100%,above:21pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L43")[Hybrid.sum] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L47")[Hybrid.gain] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L81")[Hybrid.split] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L114")[Family.weighted]]
]

#pagebreak()

// I.2　装置、控制器和钟的同一工作接线
#sheet(14.3pt,16.4pt,26pt)[
#show math.equation.where(block:true):set text(size:13.5pt, fill:deep)
#show math.equation.where(block:true):set block(above:21pt,below:21pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:21pt,below:21pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:21pt,below:21pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== I.2　装置、控制器和钟的同一工作接线
令 $\[ a \] = a^(*) a$。取装置、控制器和钟振幅 $d \, c \, k$ 及工作反射 $B = B^(*) = B^(- 1)$。在同一接触态上记期望为尖括号。对储备 $u gt.eq 0$ 和几何读数 $X = X^(*)$，在实验单位下规定

#numberedeq("759")[$ T = \[ d \] + \[ c + B k \] + u \( u + 2 \) \[ k \] \, #h(2em) m = chevron.l \( X + lambda T + alpha upright(bold(1)) \)^2 chevron.r + R . $]

取 $R gt.eq 0$，可含方向离散度。测定 $M = chevron.l T chevron.r$ 并用它作法向物质源。另测联合二阶矩进入式（756），不要求算符对易。分别记三条单臂平方均值为 $D \, C \, K$，记干涉为 $J_c$。工作接线和关外口后的对照接线给出

#numberedeq("760")[$ M = D + C + \( 1 + u \)^2 K + J_c \, quad f = - chevron.l c^(*) k + k^(*) c chevron.r . $]

#statement[#strong[定理 259　分辨度界。] 在两臂 $c \, B k$ 分别测同一完备指针，得归一化分布 $p \, q$。令 $A = sum_i sqrt(p_i q_i)$。则固有频率满足]

#numberedeq("761")[$ D + \( u + 1 - A \) \| f \| lt.eq M . $]

#strong[证明。] 逐结果对合臂使用柯西不等式，得 $\| J_c \| lt.eq 2 sqrt(C K) A$。对对照臂直接用得 $\| f \| lt.eq 2 sqrt(C K)$。于是

#numberedeq("762")[$ M - D gt.eq 2 \( 1 + u \) sqrt(C K) - 2 A sqrt(C K) . $]

若一臂强度为零，频率为零。分布任选，不需除以零。

#block(width:100%,above:21pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L74")[Meter.coherent] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L206")[Meter.normal] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L158")[Trials.visibility] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L164")[Trials.residual] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L176")[Trials.bound]]
]

#pagebreak()

// I.3　用一束剪切波代替分辨度下界
#sheet(14.3pt,16.4pt,26pt)[
#show math.equation.where(block:true):set text(size:13.5pt, fill:deep)
#show math.equation.where(block:true):set block(above:21pt,below:21pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:21pt,below:21pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:21pt,below:21pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== I.3　用一束剪切波代替分辨度下界
#strong[提议一　反向形变。] 在静止标架施加小剪切 $r$，测得两条臂按 $\( c \, k \) mapsto \( \( 1 + r \) c \, \( 1 - r \) k \)$ 响应，保持装置和工作反射不变。由式（759）直接计算

#numberedeq("763")[$ M \( r \) & = M + 2 \[ C - \( 1 + u \)^2 K \] r + mu r^2 \/ 2 \,\ mu & = 2 \[ C + \( 1 + u \)^2 K - J_c \] gt.eq 0 . $]

变换钟臂符号后的工作源减去 $D$ 就是 $mu \/ 2$。用正、负形变的二阶差分可以独立复测。

#strong[提议二　局部动量。] 在一阶项消失的样品中，取横向压强积分 $Pi lt.eq M$ 且 $M + Pi > 0$。要求局部位移满足

#numberedeq("764")[$ \( M + Pi \) xi_(t t) = partial_z M' \( partial_z xi \) . $]

#statement[#strong[定理 260　剪切波界。] 若平面余弦模式的速度均不超过光速，外口关闭时]

#numberedeq("765")[$ D \/ 2 + \( 1 + u \) \| f \| lt.eq M . $]

#strong[证明。] 代入 $xi = A cos \( z - v t \)$，得 $mu = \( M + Pi \) v^2 lt.eq 2 M$。由式（763），

#numberedeq("766")[$ M + mu \/ 2 = D + 2 C + 2 \( 1 + u \)^2 K gt.eq D + 2 \( 1 + u \) \| f \| . $]

这给出式（765），即使 $u = 0$ 且指针完全相同也有效。取工作反射为位翻转，接触态为第一基态，$k = upright(bold(1)) \, med c = - \( 1 + u \) upright(bold(1)) \, med d = 0 \, med Pi = M$，波速为一，频率界取等。两项提议都可在不知道该上界时检验。

#block(width:100%,above:21pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ElasticClock.lean#L46")[Elastic.series] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ElasticClock.lean#L52")[Elastic.reverse] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ElasticClock.lean#L139")[Elastic.dispersion] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ElasticClock.lean#L183")[Elastic.local\_rate] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrainClosure.lean#L45")[Edge.sharp]]
]

#pagebreak()

// I.4　反例 I.1　封闭外口仍可失去终点
#sheet(13.55pt,14.7pt,22pt)[
#show math.equation.where(block:true):set text(size:12.8pt, fill:deep)
#show math.equation.where(block:true):set block(above:15pt,below:15pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:15pt,below:15pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:15pt,below:15pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== I.4　反例 I.1　封闭外口仍可失去终点
在有限字母表上，若两臂分布在整个闭区间连续，并在每一点都不同，$1 - A$ 有正最小值。定理 259 给出逐链路的频率界。这一结论若只要求脉冲时刻能够区分，就会失败。

取一个量子比特，外口、储备与直接开销全为零，工作反射为位翻转。以固有时间标记脉冲，令

#numberedeq("767")[$ t_n = pi / 2 \( 1 - 2^(- n) \) \, quad delta_n = 2^(- n - 1) \, quad r_n = sqrt(delta_n \( 2 - delta_n \)) . $]

以 $\( 1 + r_n \, 1 - r_n \) \/ 2$ 的逐分量平方根为标定态，取 $k = - c = upright(bold(1)) \/ sqrt(2 delta_n)$，指针读两个坐标。式（759）给出

#numberedeq("768")[$ 1 - A_n = delta_n \, quad M_n = 1 \, quad f_n = 1 \/ delta_n \, quad f_n \( t_(n + 1) - t_n \) = pi \/ 2 . $]

#graphic("verification/network-pointer.svg")[图 52　相消隐藏了增长的频率。左图的半模量暴露出这一增长，右图显示有限时间内的脉冲积累。]

反复拉回第一坐标投影，在两个正交投影间交替，故无范数极限。式（763）给出 $mu_n \/ 2 = 2 \/ delta_n - 1 > 1$，波速检验能逐次排除这些脉冲。这个反例允许每次重新制备标定态，检验的是同一输入上的门列。

#block(width:100%,above:21pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/BlindClock.lean#L180")[Endpoint.calibration] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/BlindClock.lean#L232")[Endpoint.angle] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/BlindClock.lean#L266")[Endpoint.jump] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/BlindClock.lean#L283")[Endpoint.failure] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrainClosure.lean#L67")[Edge.failure]]
]

#pagebreak()

// I.5　从无穷远排除有限时来路
#sheet(14.3pt,16.4pt,26pt)[
#show math.equation.where(block:true):set text(size:13.5pt, fill:deep)
#show math.equation.where(block:true):set block(above:21pt,below:21pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:21pt,below:21pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:21pt,below:21pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== I.5　从无穷远排除有限时来路
给站点和链路分别编号为自然数。每条链路连接有限集 $F_e$，每个站点只接触有限多条链路。以一个固定时钟为准，链路有正的传播延迟 $d_e$。从一次读数回溯其可能的原因，允许

#numberedeq("769")[$ \( v \, r \) arrow.r \( w \, r - d_e \) \, #h(2em) v \, w in F_e \, quad d_e lt.eq r . $]

记从 $S$ 出发在预算 $r$ 内可达的站点为 $B \( S \, r \)$。称不存在有限预算内的无限回溯为#strong[因果覆盖]。它是关于信号来路的隔离条件，需要由实际时空和接线检验。

#statement[#strong[定理 261　空间极限判据。] 因果覆盖等价于一切有限起点集的有限预算可达集有限。还等价于存在站点函数 $b$ 满足]

#numberedeq("770")[$ \# { v : b \( v \) lt.eq r } < oo \, #h(2em) \| b \( v \) - b \( w \) \| lt.eq d_e quad \( v \, w in F_e \) . $]

#strong[证明。] 无无限回溯时按剩余路径良基归纳，每一步只取有限并。反向，若球有限，接触它的链路也有限，正延迟有共同正下界。无限步必超出预算。

把时间无量纲化，定义

#numberedeq("771")[$ b \( z \) = inf { v + t : t gt.eq 0 \, med z in B \( { v } \, t \) } . $]

续接一步得差分界。若 $b \( z \) lt.eq r$，选费用小于 $r + 1$ 的来路，起点有限且预算有界。反过来沿路径求和即可将球装入有限下水平集。

#block(width:100%,above:21pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L48")[Layout.wellFounded] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L160")[Layout.coverage\_iff] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L195")[Layout.bound] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L212")[Layout.witnessed]]
]

#pagebreak()

// I.6　同一有限区域控制正向和逆向
#sheet(14.3pt,16.4pt,26pt)[
#show math.equation.where(block:true):set text(size:13.5pt, fill:deep)
#show math.equation.where(block:true):set block(above:21pt,below:21pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:21pt,below:21pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:21pt,below:21pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== I.6　同一有限区域控制正向和逆向
在全局 $C^(*)$ 代数内，取按支撑单调的局部代数。不相交支撑对易，有限支撑的并稠密。每步允许可数多条链路工作，实际支撑在本步两两不交，下一步允许改变。令

#numberedeq("772")[$ R = cos theta thin upright(bold(1)) + i sin theta thin B \, #h(2em) U x = R x R^(*) \, #h(2em) B^(*) = B = B^(- 1) . $]

#strong[提议三　传播。] 在步长 $Delta_i < d_e$ 时，单门不得把任何局部评分带出其代数。这个正向检验允许站内变化。

#statement[#strong[定理 262　双向截断。] 给定因果覆盖、有限探针支撑 $S$ 和总时长上界 $T$。只需在每步保留]

#numberedeq("773")[$ K \( S \, T \) = { e : F_e ∩ B \( S \, T \) eq.not ∅ } . $]

这个有限集足以计算任何有限步数的正向和逆向结果。层内顺序和额外链路均无影响。

#strong[证明。] 由 $R^2 = 2 cos theta thin R - upright(bold(1))$，

#numberedeq("774")[$ U^(- 1) x = U^2 x - \( 4 cos^2 theta - 1 \) \( U x - x \) . $]

故短步的逆门也维持局部性。同层门可交换。先让与原球不相交的实际支撑作用，它们固定探针。余下能扩大支撑的门至多多走一个本步可负担的延迟。两方向上逐步累加预算，再用定理 261。

#block(width:100%,above:21pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L500")[Array.reverse] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L464")[Layer.pass] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L510")[Array.two\_scans] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L625")[Array.stable\_cut]]
]

#pagebreak()

// I.7　由局部强度界到全量子历史
#sheet(14.3pt,16.4pt,26pt)[
#show math.equation.where(block:true):set text(size:13.5pt, fill:deep)
#show math.equation.where(block:true):set block(above:21pt,below:21pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:21pt,below:21pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:21pt,below:21pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== I.7　由局部强度界到全量子历史
#statement[#strong[定理 263　无限阵列。] 在定理 262 的条件下，以有界单调时标划分步骤。闭口接触的固有转角为 $theta_(i e) = f_(i e) N_(i e) Delta_i$。各链路上的源和钟速有连续时间包络，且分别通过闭区间指针检验或剪切检验。任意穷尽所得极限相同，互逆方向均存在，制备的历史可辨且称序和守恒。]

#strong[证明。] 对固定链路取包络在时间窗上的最大值或一中较大者，记为 $macron(M)_e \, macron(N)_e$。取 $a_e = min_t \( u + 1 - A_t \) > 0$ 或 $1 + u$。由定理 259、260，

#numberedeq("775")[$ max \( \| f_(i e) \| \, N_(i e) \| f_(i e) \| \) lt.eq C_e = macron(M)_e macron(N)_e \/ a_e . $]

共轭作用是等距的。单门改变量用交换子和 $\| sin theta \| lt.eq \| theta \|$ 估计。对固定截断 $K$ 的前若干层逐门相加，得

#numberedeq("776")[$ norm(U_(K \, m)^(plus.minus 1) x - U_(K \, n)^(plus.minus 1) x) lt.eq 2 norm(x) sum_(e in K) C_e sum_(i = n)^(m - 1) Delta_i . $]

尾时长趋零。对局部探针，穷尽的每一层最终都包含式（773）的有限集。由稠密性把两列极限延伸到全代数。令极限为 $U \, V$，取相同有限截断 $U_n$，

#numberedeq("777")[$ norm(U V x - x) lt.eq norm(\( U - U_n \) V x) + norm(V x - U_n^(- 1) x) arrow.r 0 . $]

另一方向同理。故任一评分和它的平方都能取回。式（755）的上确界相同，再用定理 258。

#block(width:100%,above:21pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L581")[Array.strength] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L633")[Array.direct] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L649")[Array.bijective] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L792")[Array.interchange] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L712")[Array.conservation]]
]

#pagebreak()

// I.8　让同一接触决定时空响应
#sheet(14.3pt,16.4pt,26pt)[
#show math.equation.where(block:true):set text(size:13.5pt, fill:deep)
#show math.equation.where(block:true):set block(above:21pt,below:21pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:21pt,below:21pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:21pt,below:21pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== I.8　让同一接触决定时空响应
取 $8 pi G = 1 \, med Lambda = 0$，空间为半直线乘单位二球。设

#numberedeq("778")[$ d s^2 = - N \( t \, x \)^2 d t^2 + d x^2 + d Omega^2 \, quad N \( t \, 0 \) = 1 \, quad N_x \( t \, 0 \) = s \( t \) gt.eq 0 . $]

取连续中心斜率和材料指数 $q gt.eq 0$。在接触点冻结钟速，沿径向及两切向的虚对数应变 $\( a \, b \, c \)$ 测源响应。对体积 $V$ 的样品，取

#numberedeq("779")[$ W \( tau \) = e^(\[ a - N^(- q) \( b + c \) \] tau) M \( \( b - c \) tau \) \/ V . $]

#statement[#strong[定理 264　介质检验。] 以负一阶变分作主应力，取零动量通量、零非对角应力。爱因斯坦方程等价于]

#numberedeq("780")[$ M = V \, quad C = \( 1 + u \)^2 K \, quad N_(x x) = N^(1 - q) . $]

在整条半直线上，所有向外回溯的径向因果图均到达初始面或更早，当且仅当 $q gt.eq 2$。

#strong[证明。] 正交标架的爱因斯坦张量为 $"diag" \( 1 \, - 1 \, N_(x x) \/ N \, N_(x x) \/ N \)$。用法向分量、切向差和平均即得式（780）。当 $q gt.eq 2$，紧时间窗内 $N N_(x x) lt.eq 1$，积分得

#numberedeq("781")[$ N_x^2 lt.eq max s^2 + 2 log N \, #h(2em) N lt.eq A \( 1 + x \) \[ 1 + log \( 1 + x \) \] . $]

故逆钟速的积分发散。若 $q < 2$，令 $beta = 1 - q \/ 2$，则 $N$ 在远处至少按 $x^(1 + beta)$ 增长，可取到达无穷远才趋零的正时间图。完整的比较估计见网络补论第 35 至 41 节。

#block(width:100%,above:21pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StressField.lean#L74")[Response.equivalence] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StressField.lean#L134")[Medium.control] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MaterialLaw.lean#L159")[Timeline.gravitational] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockRouting.lean#L126")[Wiring.use] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Unmarked.lean#L118")[Machine.history]]
]

#pagebreak()

// I.9　真正由两种量子态供给的无限阵列
#sheet(14.3pt,16.4pt,26pt)[
#show math.equation.where(block:true):set text(size:13.5pt, fill:deep)
#show math.equation.where(block:true):set block(above:21pt,below:21pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:21pt,below:21pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:21pt,below:21pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== I.9　真正由两种量子态供给的无限阵列
取 $q = 4 \, med s = 0$，由式（780）得 $N = sqrt(1 + x^2)$。每个单位格的体积为 $4 pi$，用格内平均钟速 $macron(N)_j$。步骤 $Delta_n = pi 2^(- n)$ 中同时开通 $j gt.eq max \( 2 \, 2^n \)$ 且与 $n$ 同奇偶的键 $\( j \, j + 1 \)$。有

#numberedeq("782")[$ macron(N)_j Delta_n gt.eq pi \, #h(2em) f = pi \/ \( 2 macron(N)_j Delta_n \) lt.eq 1 \/ 2 . $]

在紧算符的单位化中，以 $P_j$ 投影到第 $j$ 坐标。令

#numberedeq("783")[$ Z & = sqrt(3) / 2 sum_(ell gt.eq 0) 2^(- ell) e_(ell + 2) \, #h(2em) x_i = \( Z + e_i \) \/ sqrt(2) \,\ B_j & = upright(bold(1)) - 2 / 5 \( e_j - 2 e_(j + 1) \) \( e_j - 2 e_(j + 1) \)^(*) . $]

#statement[#strong[定理 265　供给自洽。] 对 $i = 0 \, 1$，令 $p_j = chevron.l x_i \, P_j x_i chevron.r$。零储备下可取工作接线]

#numberedeq("784")[$ k = - c = sqrt(f \/ \( 2 p_j \)) P_j \, #h(2em) d = sqrt(4 pi - 2 f \/ 5) thin upright(bold(1)) . $]

两种态始终给出相同的法向源 $4 pi$，两项强度检验均通过，全部期望在实际演化下不变。未开通时令频率为零。

#strong[证明。] $B_j x_i = x_i$，故每个转子对供给态只加相位。由 $p_j = 3 dot.op 4^(2 - j) \/ 8$ 得 $C = K = f \/ 2$，干涉为 $- 3 f \/ 5$。指针分辨度为 $2 \/ 5$，模量为 $16 f \/ 5$，代入式（761）、（764）即可。

#block(width:100%,above:21pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePair.lean#L248")[Lattice.fixed] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePair.lean#L268")[Lattice.portion] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePulse.lean#L207")[Lattice.saturated] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrainClosure.lean#L173")[Lattice.sonic] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/CylinderArray.lean#L116")[Lattice.prepared]]
]

#pagebreak()

// I.10　反例 I.2　逐点静止与远处闪光
#sheet(13.55pt,14.7pt,22pt)[
#show math.equation.where(block:true):set text(size:12.8pt, fill:deep)
#show math.equation.where(block:true):set block(above:15pt,below:15pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:15pt,below:15pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:15pt,below:15pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== I.10　反例 I.2　逐点静止与远处闪光
式（784）的供给态无须逐次更换。位于 $j$ 的探针却能受到改变。沿直线在一步内穿过单位格，坐标速率至多为 $j$，满足光锥条件。式（781）及正延迟保证无有限时的无穷来路。定理 263 给出唯一的可逆极限。

取几何偏移消去平均源，令 $m = chevron.l \( T - 4 pi upright(bold(1)) \)^2 chevron.r$。同一几何上的制备对有 $I = 3 \/ 8$，其计算见 I.16。由式（759）、（784），

#numberedeq("785")[$ m p_j = \( 2 f \/ 5 \)^2 \( 1 - p_j \) \, quad S_(n j) = frac(3, 8 \( 1 + m \)) \, #h(2em) O_(n j) = m S_(n j) . $]

#statement[#strong[定理 266　非一致性。] 每一固定站最终没有活动键，代价为零。但取 $n = 2 l + 2 \, med j = 2^n$，则]

#numberedeq("786")[$ macron(N)_j f = 2^(n - 1) \, quad f gt.eq 1 \/ 4 \, quad m arrow.r oo \, quad \( S_(n j) \, O_(n j) \) arrow.r \( 0 \, 3 \/ 8 \) . $]

#graphic("verification/network-noise.svg")[图 53　第一步的偶数活动键。左图是代价的对数，右图是两个份额。]

#strong[证明。] 用 $j lt.eq macron(N)_j lt.eq j + 2$ 和 $p_j arrow.r 0$ 即得。这里不一致的是按站点取出的局部代价及份额。可逆传输结论仍成立。

#block(width:100%,above:21pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FarNoise.lean#L169")[Lattice.explosion] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FarNoise.lean#L233")[Lattice.each\_cell] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FarNoise.lean#L240")[Lattice.flash\_limit] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FarNoise.lean#L254")[Lattice.nonuniform] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TubeExperiment.lean#L191")[Tube.combined]]
]

#pagebreak()

// I.11　用一个测点还原双向无限圆柱
#sheet(14.3pt,16.4pt,26pt)[
#show math.equation.where(block:true):set text(size:13.5pt, fill:deep)
#show math.equation.where(block:true):set block(above:21pt,below:21pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:21pt,below:21pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:21pt,below:21pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== I.11　用一个测点还原双向无限圆柱
把式（778）的空间改为整线乘单位二球，取 $q = 4$，保留空间标尺。要求正钟速达到最小值一，位置记为 $a \( t \)$。在可微历史上令钟密度等于切向压强 $n = N^(- 4)$，以参考时间和轴坐标写载流。要求

#numberedeq("787")[$ partial_t n + partial_x j = 0 \, #h(2em) \| j \| < N n . $]

#statement[#strong[定理 267　场的约化。] 由式（780）和（787）得]

#numberedeq("788")[$ N^2 = 1 + \( x - a \( t \) \)^2 \, quad j = a' n \, quad \| a' \| < 1 . $]

在任意一根标定的物质杆上，位置和速度都有局部表达

#numberedeq("789")[$ zeta = x + frac(n_x, 4 n^(3 \/ 2)) = a \( t \) \, #h(2em) a' = j \/ n . $]

#strong[证明。] 对 $N_(x x) = N^(- 3)$ 乘以 $2 N_x$ 积分。最小点给出常数 $\( N_x \)^2 + N^(- 2) = 1$。于是 $\( N N_x \)_x = 1$，两次积分即得钟速。对密度求导，连续性方程给出 $j = a' n + c \( t \)$。在两端流速界迫使载流趋零，故常数消失。再在最小点代入光锥界。

每个紧时间窗内 $\| a \| lt.eq A$，任一因果曲线有 $\| d \( "arsinh" x \) \/ d t \| lt.eq 1 + A$，故两端均不能在有限时送入信号。

#block(width:100%,above:21pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LineField.lean#L70")[Meridian.explicit] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LineField.lean#L167")[LineField.local\_phase] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L78")[Carriers.velocity] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L88")[Carriers.speed] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L112")[Carriers.no\_entry]]
]

#pagebreak()

// I.12　反例 I.3　光滑历史汇合
#sheet(13.55pt,14.7pt,22pt)[
#show math.equation.where(block:true):set text(size:12.8pt, fill:deep)
#show math.equation.where(block:true):set block(above:15pt,below:15pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:15pt,below:15pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:15pt,below:15pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== I.12　反例 I.3　光滑历史汇合
保留 I.11 的全部检验。比较恒为零的位置和

#numberedeq("790")[$ a \( t \) = cases(delim: "{", 1 / 4 exp \( 1 \/ \( t + 1 \) \) \, & t < - 1 \,, 0 \, & t gt.eq - 1 .) $]

在拼接时刻每阶导数都为零。令 $y = - 1 \/ \( t + 1 \) > 0$，早期速度绝对值为 $y^2 e^(- y) \/ 4 < 1$。可用合格的量子样品提供同一法向密度和相应切向应力。

#statement[#strong[定理 268　只凭瞬时场的障碍。] 不存在一个仅依赖当前所列场的双历史量，既能在数据相同时取零、在数据不同时严格为正，又对所有这类无流入历史对守恒。]

#strong[证明。] 早期差别可由切向曲率读数 $n$ 及其梯度检出。在第一条历史下下式处处为零，在第二条历史的 $x = a \( t \) + 1$ 处有

#numberedeq("791")[$ 16 n^(5 \/ 2) \( 1 - sqrt(n) \) - nabla_mu n thin nabla^mu n = \( a' \)^2 \/ 8 . $]

从负一时刻起，两组场在整个空间相同。比较负二与零两个时刻就得到矛盾。没有指定反馈时，载流条件保留了未定函数。定理并不排除额外物质自由度记录过去。

#graphic("verification/network-merger.svg")[图 54　两条历史的场可在一段时间内完全相同。曲率梯度仍能区分早期运动。]

#block(width:100%,above:21pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SmoothLoss.lean#L189")[Moving.smooth\_pair] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SmoothLoss.lean#L141")[Moving.germ] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SmoothLoss.lean#L155")[Moving.geometric] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SmoothLoss.lean#L165")[Moving.loss] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MovingTube.lean#L226")[Matter.coupled]]
]

#pagebreak()

// I.13　由一根测杆的响应恢复历史
#sheet(14.3pt,16.4pt,26pt)[
#show math.equation.where(block:true):set text(size:13.5pt, fill:deep)
#show math.equation.where(block:true):set block(above:21pt,below:21pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:21pt,below:21pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:21pt,below:21pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== I.13　由一根测杆的响应恢复历史
#strong[提议四　局部双端口。] 把式（789）的位置除以参考长度作为实相位，单位取一，保留整圈计数。在指定测杆测量两端口概率，对任意试验相位要求两者严格为正且和为一。设

#numberedeq("792")[$ I_plus.minus = p_plus.minus \( t \) cos^2 \( z \/ 2 \) + q_plus.minus \( t \) sin^2 \( z \/ 2 \) + r_plus.minus \( t \) sin z . $]

只在这一处要求载流响应 $j \/ n = F \( t \, zeta \)$，其中 $F = I_(+) - I_(-)$。测量输入、输出和实际载流时不需要知道过去的几何。

#statement[#strong[定理 269　单杆判别。] 对相同端口规律的任意两段已实现历史，]

#numberedeq("793")[$ \| a \( t \) - b \( t \) \| lt.eq e^(\| t - s \|) \| a \( s \) - b \( s \) \| . $]

#strong[证明。] 常数项和一阶谐波给出移相恒等式

#numberedeq("794")[$ F_z \( t \, z \) = 1 / 2 \[ F \( t \, z + pi \/ 2 \) - F \( t \, z - pi \/ 2 \) \] \, #h(2em) \| F_z \| lt.eq 1 . $]

由定理 267，实际位置满足 $a' = F \( t \, a \)$。对两解的差沿正反方向应用格朗沃尔估计。若一刻位置相同，则位置函数处处相同，式（788）还原整组场。

驱动可以随时间改变。需要的是共同的响应及其对位置的斜率界。时钟速率单独一个数不能判断平移的正负，式（789）保留了所需的符号。

#block(width:100%,above:21pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L59")[Drive.shift] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L80")[Drive.bound] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L98")[Carriers.identifies] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L99")[Drive.compare] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L136")[Drive.same]]
]

#pagebreak()

// I.14　把历史辨识和量子传输接在一起
#sheet(14.3pt,16.4pt,26pt)[
#show math.equation.where(block:true):set text(size:13.5pt, fill:deep)
#show math.equation.where(block:true):set block(above:21pt,below:21pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:21pt,below:21pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:21pt,below:21pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== I.14　把历史辨识和量子传输接在一起
用相同端口规律和材料接线生成一族已实现的历史 $r$。各历史上满足定理 263 的接触条件。由式（788）和场方程，固定有限链路的钟速有上界，且 $\| f \| lt.eq V \/ \( 1 + u \)$。把测站布置在无有限位置聚点的标尺上，双向无穷远均有无限信号时间。

记 $X_t$ 为局部读数 $alpha_t \( r \) = zeta_r \( t \, 0 \)$ 的实际值域。在代数 $cal(B)_t = product_(x in X_t) cal(A)$ 上，取在全部表上定义的实值加法态，满足

#numberedeq("795")[$ omega \( 1 \) = 1 \, #h(2em) omega \( b^(*) b \) gt.eq 0 . $]

这些态包含有限概率混合。没有给任意无界表假定连续概率积分。

#statement[#strong[定理 270　联合守恒。] 对每一对这样的制备，在输入与输出各自的实验代价下，]

#numberedeq("796")[$ S_s + O_s = S_t + O_t . $]

#strong[证明。] 定理 269 使位置读数与历史一一对应。由定理 263，各历史有可逆拉回 $U_r$。定义

#numberedeq("797")[$ \( U b \) \( alpha_s \( r \) \) = U_r \( b \( alpha_t \( r \) \) \) . $]

逐行用逆映射即得双射，保持单位、伴随和平方。故输出测量能够取回每个输入评分，初态相异则末态相异。再用式（755）、（758）。逐行极限无须对全部历史一致收敛。

#block(width:100%,above:21pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/DriftingArray.lean#L203")[Rig.strength] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L89")[Family.track] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L118")[Family.inversion] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L141")[Family.determines] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L149")[Family.conservation]]
]

#pagebreak()

// I.15　相同的振幅，不同的固有时间
#sheet(14.3pt,16.4pt,26pt)[
#show math.equation.where(block:true):set text(size:13.5pt, fill:deep)
#show math.equation.where(block:true):set block(above:21pt,below:21pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:21pt,below:21pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:21pt,below:21pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== I.15　相同的振幅，不同的固有时间
#statement[#strong[定理 271　反馈阵列。] 对定理 269 的已实现路径，在 $\[ 0 \, 2 pi \]$ 取 $L = \| a \( 0 \) \| + 2 pi$。把 I.9 的测站移至 $L + j$。保留原来工作接线的振幅和参考步长。以接触点的钟速冻结本步时长，得到]

#numberedeq("798")[$ h_(n j) = N_a \( t_n \, L + j \) Delta_n \, #h(2em) theta_(n j) = frac(pi N_a \( t_n \, L + j \), 2 macron(N)_j) $]

于每个活动键上。角度可以随历史改变，两种供给态的期望仍分别不变，整个网络仍有定理 270 的守恒律。

#strong[证明。] 因 $\| a' \| < 1$，时间窗内 $a \( t \) lt.eq L$。穿越第 $j$ 格的直线路径沿途有 $N_a gt.eq j$。式（782）的频率可完成因果传输。两个供给向量都是工作反射的正特征向量，任意转角只加整体相位。应力与指针检验沿用 I.9，切向压强换为现场值。每层、每个有限截断以及其范数极限都保持供给期望。

若先用两段历史不同的位置把状态区分开，取相反的单位评分即得 $I = 1 \/ 2$。在同一标签比较量子制备才能把差别归于标记。这两种实验都可严格守恒。

#block(width:100%,above:21pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PhaseField.lean#L116")[Instrument.actual] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TwoHistories.lean#L54")[Instrument.passage] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SelfConsistent.lean#L93")[Instrument.distinct] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SelfConsistent.lean#L49")[Instrument.held] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SelfConsistent.lean#L84")[Instrument.complete]]
]

#pagebreak()

// I.16　两列向量决定接口是否充分
#sheet(14.3pt,16.4pt,26pt)[
#show math.equation.where(block:true):set text(size:13.5pt, fill:deep)
#show math.equation.where(block:true):set block(above:21pt,below:21pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:21pt,below:21pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:21pt,below:21pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== I.16　两列向量决定接口是否充分
在同一几何标签上比较单位向量 $x \, y$，记 $r = \| chevron.l x \, y chevron.r \|$，$P_x \, P_y$ 为秩一投影。完整实验可使用任意有界自伴评分，实际接口只能使用表示 $j$ 的像。定义

#numberedeq("799")[$ X_(*) = P_x - P_y \, #h(2em) epsilon.alt = inf_(b = b^(*)) #scale(x: 120%, y: 120%)[\(] norm(\( j b - X_(*) \) x)^2 + norm(\( j b - X_(*) \) y)^2 #scale(x: 120%, y: 120%)[\)] . $]

#statement[#strong[定理 272　读出差额。] 若 $I_(*) \, I_j$ 分别为完整和接口实验的称序和，则]

#numberedeq("800")[$ I_(*) = \( 1 - r^2 \) \/ 2 \, #h(2em) I_j = I_(*) - epsilon.alt \/ 4 . $]

#strong[证明。] 令 $u = \( 1 - B \) x \, med v = \( 1 + B \) y$。对任意自伴评分 $B$，有

#numberedeq("801")[$ 2 chevron.l x \, y chevron.r = chevron.l u \, y chevron.r + chevron.l x \, v chevron.r . $]

由柯西不等式，误差平方均值至少为 $r^2$。取 $X_(*)$ 达界。沿任意自伴方向扰动这个最优解，一次项必须为零。余下两列的平方和在式（755）的约定下除以四。取下确界即得式（800）。

式（783）中重叠为 $1 \/ 2$，两个秩一投影都是紧算符，故 I.10 所用的 $3 \/ 8$ 确能取得。实际接口只需同时逼近两列。

#block(width:100%,above:21pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L48")[Resolution.best] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L34")[Resolution.pythagoras] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L104")[Port.exact] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L155")[Port.iff\_value] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L76")[Meter.two]]
]

#pagebreak()

// I.17　由同标签称序和预报物质源
#sheet(14.3pt,16.4pt,26pt)[
#show math.equation.where(block:true):set text(size:13.5pt, fill:deep)
#show math.equation.where(block:true):set block(above:21pt,below:21pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:21pt,below:21pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:21pt,below:21pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== I.17　由同标签称序和预报物质源
#strong[独立的标记条件。] 给定可测投影 $P$，制备满足 $P x = P y$ 且两正交补分量彼此正交。因此重叠是公共分量的平方范数 $r$，相位符号已固定。用独立的谱线台和参数 $b gt.eq 0 \, med g > 0$，在 $P \, 1 - P$ 上分别选取装置、控制器和钟振幅，工作反射为正、负一，储备为一，

#numberedeq("802")[$ d = \( sqrt(b + 16 g) \, sqrt(b + g) \) \, quad c = \( - 3 sqrt(g) \, - 6 sqrt(g) \) \, quad k = \( 2 sqrt(g) \, sqrt(g) \) . $]

#statement[#strong[定理 273　源读数。] 工作源的两谱值为 $b + 29 g \, med b + 53 g$。用同一标签的末端和 $I_j$ 预测，得到]

#numberedeq("803")[$ M = b + \( 53 - 24 r \) g \, #h(2em) hat(M) = b + \( 53 - 24 sqrt(1 - 2 I_j) \) g \, $]

#numberedeq("804")[$ 0 lt.eq M - hat(M) lt.eq 24 g sqrt(epsilon.alt \/ 2) . $]

#strong[证明。] 在式（759）中分两个谱块平方，按 $r \, 1 - r$ 加权。由定理 270、272，$1 - 2 I_j = r^2 + epsilon.alt \/ 2$。对两个平方根作差即得。

对 I.15 的阵列，若要使谱线台预报实际接触均值，还须独立核验 $b + 41 g = 4 pi$。改用两个不同标签将高估 $12 g$。两台仪器均值相等并不保证虚应变响应相等。

#block(width:100%,above:21pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L208")[Decoder.transmit] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L273")[Decoder.exact\_source] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L243")[Decoder.identity] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L85")[Meter.error] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridTest.lean#L120")[Instrument.excess]]
]

#pagebreak()

// I.18　反例 I.4　标记传得回来却读不全
#sheet(13.55pt,14.7pt,22pt)[
#show math.equation.where(block:true):set text(size:12.8pt, fill:deep)
#show math.equation.where(block:true):set block(above:15pt,below:15pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:15pt,below:15pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:15pt,below:15pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== I.18　反例 I.4　标记传得回来却读不全
在二维空间取 $x = e_0$ 和 $y = r e_0 + sqrt(1 - r^2) thin e_1$，其中 $0 < r < 1$。传输取恒等，在当前坐标中只允许对角评分。若需要式（802）的标记，可把向量对等距送到带有公共分量和两个正交余项的三维空间。接口随等距映射一起送过去。

设两个对角元为 $a \, b$。由式（755）直接得到

#numberedeq("805")[$ 2 ell - Q = \( 1 - r^2 \) \( a - b \) - 1 / 2 \[ \( 1 + r^2 \) a^2 + \( 1 - r^2 \) b^2 \] . $]

分别配方，最优值在 $a = \( 1 - r^2 \) \/ \( 1 + r^2 \) \, med b = - 1$ 取得，故

#numberedeq("806")[$ I_j = frac(1 - r^2, 2 \( 1 + r^2 \)) < frac(1 - r^2, 2) = I_(*) . $]

#graphic("verification/network-decoder.svg")[图 55　左图为完备与对角接口的得分。右图比较源的低估量及其上界，纵轴以谱线间距为单位。]

接口自身的称序和始终严格守恒，代入式（803）仍低估实际源。这个算例由配方和独立符号计算核对。一般接口判据和误差界见定理 272、273 的形式化证明。

#block(width:100%,above:21pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L125")[Port.smaller] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L257")[Decoder.any] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L262")[Decoder.sharp] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L281")[Decoder.source\_interval]]
]

#pagebreak()

// I.19　用可否决的实验限制力计
#sheet(14.3pt,16.4pt,26pt)[
#show math.equation.where(block:true):set text(size:13.5pt, fill:deep)
#show math.equation.where(block:true):set block(above:21pt,below:21pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:21pt,below:21pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:21pt,below:21pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== I.19　用可否决的实验限制力计
#strong[提议五　力针。] 用同一局部曲率单位施加非负的法向载荷 $x$ 与剪切载荷 $s$，分别测无量纲力分量 $X \, Y gt.eq 0$。要求

#numberedeq("807")[$ X^2 + Y^2 = 1 \, quad H \( x \) Y \( x \, s \) = s X \( x \, s \) \, quad H \( x \) = frac(X \( x \, 1 \), Y \( x \, 1 \)) . $]

单位剪切下 $Y > 0$，且对 $x > 0$ 有 $X > 0$。检验零点右连续性。取 $A = X \( x \, 1 \) \, med B = Y \( x \, 1 \)$，从正的法向载荷沿针尖方向扫描

#numberedeq("808")[$ \( x_z \, s_z \) = \( x + z A \, 1 + z B \) . $]

两力分量对 $z$ 的零点导数均应为零。它只限制一种微扰。

#statement[#strong[定理 274　分类。] 设 $kappa = H \( 1 \) - 1$。通过以上检验的力计满足]

#numberedeq("809")[$ kappa = H \( 0 \) gt.eq 0 \, #h(2em) sqrt(\( kappa + x \)^2 + s^2) thin \( X \, Y \) = \( kappa + x \, s \) . $]

#strong[证明。] 由式（807），$H \( x_z \) = s_z X \( x_z \, s_z \) \/ Y \( x_z \, s_z \)$。右边在零点的导数为 $A$。用 $A > 0$ 反解参数，得 $H' \( x \) = 1$。中值定理和右连续性给出常数。力矩条件使两个非负向量同向，单位长度确定比例。

对每个非负参数，取式（809）给出的方向，分母为零时取第一轴，均能通过上述检验。

#block(width:100%,above:21pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L78")[Needle.slope] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L92")[Needle.offset] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L149")[Needle.vector] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L219")[Standard.test] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L256")[Standard.calibration]]
]

#pagebreak()

// I.20　反例 I.5　法向标定留下一族做功
#sheet(13.55pt,14.7pt,22pt)[
#show math.equation.where(block:true):set text(size:12.8pt, fill:deep)
#show math.equation.where(block:true):set block(above:15pt,below:15pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:15pt,below:15pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:15pt,below:15pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== I.20　反例 I.5　法向标定留下一族做功
取法向迹 $q$ 和非负离散度 $v$。把双载荷从空载移至 $\( \| q \| \, sqrt(v) \)$，要求行程分量连续可微、非负、内部不同时为零。测量沿程的单位体积功

#numberedeq("810")[$ w = integral_0^1 \( X x' + Y s' \) thin d u . $]

#statement[#strong[定理 275　行程无关。] 在定理 274 下所有允许的行程给出]

#numberedeq("811")[$ w_kappa \( q \, v \) = sqrt(\( kappa + \| q \| \)^2 + v) - kappa . $]

#strong[证明。] 式（809）使被积函数等于根式沿行程的导数。由单位长度界，其绝对值至多为 $\| x' \| + \| s' \|$。先在内区间积分，再取端点极限。每个力分量也可由固定端点的虚位移变分测定。加上任意端点函数差，导数不变。

#graphic("verification/network-work.svg")[图 56　不同参数通过同一法向标定。加入非零离散度后它们给出不同读数。]

所有参数均有 $w_kappa \( q \, 0 \) = \| q \|$。若 $v > 0$，将根式有理化可见读数随参数严格下降。附录 J 将用两次独立的方向测量消去这一自由度。

#block(width:100%,above:21pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L105")[Stroke.difference] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L109")[Stroke.independent] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L151")[Needle.absolute] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L193")[Needle.reference\_matters] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceReading.lean#L40")[Assay.unchanged]]
]

#pagebreak()

// I.21　用早期信息替换当下的几何迹
#sheet(14.3pt,16.4pt,26pt)[
#show math.equation.where(block:true):set text(size:13.5pt, fill:deep)
#show math.equation.where(block:true):set block(above:21pt,below:21pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:21pt,below:21pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:21pt,below:21pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== I.21　用早期信息替换当下的几何迹
给定标尺与法向。以 $cal(C)$ 表示空间截面曲率在对偶标架下的对称矩阵，$H$ 表示空间伸缩率。定义

#numberedeq("812")[$ J = cal(C) + "cof" H \, #h(2em) q = "tr" J \, #h(2em) v = 6 / 5 norm(J - q upright(bold(1)) \/ 3)_F^2 . $]

这两个载荷也可由另一次量子测量取得。在正的参考和 $i$ 上使用式（759），取几何标量 $q$、余量 $v$，不接入源臂。偏移 $a$ 给出

#numberedeq("813")[$ A \( a \) = i \/ S \( a \) - 1 = \( q + a \)^2 + v \, #h(2em) q = \[ A \( 1 \) - A \( - 1 \) \] \/ 4 . $]

#statement[#strong[定理 276　三轴报告。] 以平直三环面为例，设正源来自已标记的材料，法向方程为 $V q = M$。取充分接口，固定标签和共同初始称序和 $I$。则]

#numberedeq("814")[$ M & = b + \( 53 - 24 sqrt(1 - 2 I) \) g \,\ E_kappa & = sqrt(\( kappa V + M \)^2 + V^2 v) - kappa V gt.eq M . $]

#strong[证明。] 定理 270、273 给出当前谱线的源。在单位周期主轴上令 $V = a_1 a_2 a_3$、$h_i = dot(a)_i \/ a_i$，则 $J$ 的对角为 $w = \( h_2 h_3 \, h_3 h_1 \, h_1 h_2 \)$，$v = 2 sum_(i < j) \( w_i - w_j \)^2 \/ 5$。将法向方程代入定理 275，再乘以体积即得。

初始称序和只替换了迹。预测功率还需要材料导数与伸缩率的动力学。

#block(width:100%,above:21pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FieldWork.lean#L63")[Optics.read] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FieldWork.lean#L84")[Plate.value] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L107")[Meter.actual] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L153")[Survey.static] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L160")[Survey.motion]]
]

#pagebreak()

// I.22　反例 I.6　有限钟粒子与无限做功
#sheet(13.55pt,14.7pt,22pt)[
#show math.equation.where(block:true):set text(size:12.8pt, fill:deep)
#show math.equation.where(block:true):set block(above:15pt,below:15pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:15pt,below:15pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:15pt,below:15pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== I.22　反例 I.6　有限钟粒子与无限做功
#statement[#strong[定理 277　空间门槛。] 对给定切片和式（811）的力计，设 $q \, v$ 可测。取 $A = \| q \| \, med B = v \/ \( kappa + sqrt(v) \)$，分子为零时令 $B = 0$。则]

#numberedeq("815")[$ 1 / 2 \( A + B \) lt.eq w_kappa \( q \, v \) lt.eq A + B . $]

故总体有限当且仅当两项对固有体积都可积。将读数按固有体积计量、对不交区域可加并保持递增极限，则所有实现该体积测度的扫描给出相同结果。

#strong[证明。] 有理化根式得到上界。由 $v gt.eq kappa B + B^2$，将两边加上 $kappa$ 再平方比较得下界。先对简单函数积分，然后取单调极限。

在 I.11 的反馈圆柱上 $J = "diag" \( 1 \, 0 \, 0 \)$。取轴向对称窗口半径 $R$，围绕移动中心。换元 $y = x - a \( t \)$，

#numberedeq("816")[$ integral_(- R)^R frac(d y, \( 1 + y^2 \)^2) = arctan R + frac(R, 1 + R^2) \, #h(2em) E_kappa \( R \) = 8 pi R w_kappa \( 1 \, 4 \/ 5 \) . $]

#graphic("verification/network-tails.svg")[图 57　左图钟粒子数按单位角因子计，趋于有限值。右图的总做功随窗口线性增长。]

钟粒子总数为 $2 pi^2$，而读数至少为 $8 pi R$。空间衰减不能从一种密度转移到另一种密度。

#block(width:100%,above:21pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FieldWork.lean#L115")[Plate.convergence] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridWork.lean#L99")[Reading.scan] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridWork.lean#L152")[Instrument.conclusion] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FiniteClock.lean#L61")[Population.exact\_count] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FiniteClock.lean#L94")[Population.coexist]]
]

#pagebreak()

// I.23　空间极限的检验次序与证明记录
#sheet(14.3pt,16.4pt,26pt)[
#show math.equation.where(block:true):set text(size:13.5pt, fill:deep)
#show math.equation.where(block:true):set block(above:21pt,below:21pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:21pt,below:21pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:21pt,below:21pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== I.23　空间极限的检验次序与证明记录
#strong[从实测输入到强度。] 在内部接触先测相对振幅、端口和法向源。用两臂概率或因果剪切波分别给出局部界。若只有外口封闭，反例 I.1 仍然适用。要控制参考时钟上的强度，还要测定几何给出的钟速。

#strong[从局部到全局。] 由路径的因果覆盖推出双向有限区域，再由局部强度推出可逆极限。对移动圆柱还要把载流接到端口律。此时完整瞬时场才能取回历史。反例 I.2、I.3 表明，一致的空间误差界和没有反馈律的历史判别都需另证。

#strong[从信息到引力。] 接口的可实施性、标记谱线、同时刻场方程和实际行程依次进入式（814）。反例 I.4 至 I.6 分别检验读出、标定及积分。附录 J 继续给出可使用的标定和完整场解。

#link("https://github.com/beiyu252/papers/blob/f421157212c6493b19e8b10eeeb98a89cec8ceff/symmetry-order/verification/NETWORK.md")[网络补论]及#link("https://github.com/beiyu252/papers/blob/f421157212c6493b19e8b10eeeb98a89cec8ceff/symmetry-order/verification/NETWORK.pdf")[排印版]给出 72 项结果和 6 个反例。#link("https://github.com/beiyu252/papers/blob/f421157212c6493b19e8b10eeeb98a89cec8ceff/symmetry-order/verification/NETWORK.proofs.md")[逐项索引]收录 42 个模块、745 条命名定理。#link("https://github.com/beiyu252/papers/blob/f421157212c6493b19e8b10eeeb98a89cec8ceff/symmetry-order/verification/check_network.py")[核验程序]和#link("https://github.com/beiyu252/papers/blob/f421157212c6493b19e8b10eeeb98a89cec8ceff/symmetry-order/verification/NETWORK.txt")[运行记录]覆盖 815 个项目模块、21,052 个声明，核对 143 个根结论、10,611 条路径和 4,949 项排除关系。41 项故障注入均被拒绝。另见#link("https://github.com/beiyu252/papers/blob/f421157212c6493b19e8b10eeeb98a89cec8ceff/symmetry-order/verification/network.html")[六组离线实验]。
]

#pagebreak()

// 附录 J　引力总能量的标定与方向功率
#sheet(13.55pt,14.7pt,22pt)[
#metadata("calibration") <calibration>
#show math.equation.where(block:true):set text(size:12.8pt, fill:deep)
#show math.equation.where(block:true):set block(above:15pt,below:15pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:15pt,below:15pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:15pt,below:15pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
= 附录 J　引力总能量的标定与方向功率
== J.1　共同反馈下的三只参考钟
定理 269 排除了两条不同历史在有限时间内相交，但没给出由当下读数构造的守恒差异。更难的是在差异保持非零而测量距离缩小时仍然判别它。以下构造不读取过去的路径。

#strong[提议六　共同驱动。] 对两条待测路径和三条参考路径分别检验式（792）下的同一响应。可用重复标定路径。若要求五台物理装置同处一时空，还要检验联合应力。写

#numberedeq("817")[$ dot(x) = F \( t \, x \) \, #h(2em) h \( x \, y \) = sin \( \( x - y \) \/ 2 \) \, #h(2em) k_t \( x \) = F_z \( t \, x \) \/ 2 . $]

#statement[#strong[定理 278　半弦传递。] 同驱动下有]

#numberedeq("818")[$ dot(h) = \[ k_t \( x \) + k_t \( y \) \] h \, #h(2em) e^(- \| t - s \|) \| h_s \| lt.eq \| h_t \| lt.eq e^(\| t - s \|) \| h_s \| . $]

#strong[证明。] $F$ 只有常数项和一阶谐波。对每个谐波用和差公式，得第一式。由式（794）乘子绝对值至多为一，双向应用格朗沃尔估计。

三参考 $a \, b \, c$ 在任意一次检验中两两半弦非零，随后亦然。实位置还保持严格次序。把一条位置加上 $2 pi$ 仍为解，分别比较两种整圈平移，故

#numberedeq("819")[$ \| x \( s \) - y \( s \) \| < 2 pi med arrow.l.r.double med \| x \( t \) - y \( t \) \| < 2 pi . $]

#block(width:100%,above:21pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhaseChord.lean#L51")[identity] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhaseChord.lean#L70")[change] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhaseChord.lean#L109")[persistent] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhaseChord.lean#L135")[turns] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ChordDetector.lean#L51")[Reference.area]]
]

#pagebreak()

// J.2　不查询过去的守恒对比度
#sheet(14.3pt,16.4pt,26pt)[
#show math.equation.where(block:true):set text(size:13.5pt, fill:deep)
#show math.equation.where(block:true):set block(above:21pt,below:21pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:21pt,below:21pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:21pt,below:21pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== J.2　不查询过去的守恒对比度
以同时读得的三个参考位置构成

#numberedeq("820")[$ v \( x \) = \( h \( x \, a \) h \( b \, c \) \, med h \( x \, b \) h \( a \, c \) \) \, #h(2em) u \( x \) = v \( x \) \/ norm(v \( x \)) . $]

对单位向量做差端口测量并补入整圈判别，

#numberedeq("821")[$ d \( x \, y \) = cases(delim: "{", norm(u \( x \) - u \( y \))^2 \/ 4 \, & \| x - y \| < 2 pi \,, 1 \, & \| x - y \| gt.eq 2 pi .) $]

#statement[#strong[定理 279　历史比较。] 在非退化参考组下 $d$ 连续、对称、介于零和一之间，沿任意同驱动的两轨道守恒。用于 I.11 至 I.13 的场时，读数为零等价于整组场 $\( N \, N_x \, N_(x x) \, n \, j \)$ 在所有时空点相同。]

#strong[证明。] 三角展开给出

#numberedeq("822")[$ det \( v \( x \) \, v \( y \) \) = h \( x \, y \) h \( a \, b \) h \( b \, c \) h \( a \, c \) . $]

取 $y = x + pi$ 得分母正。由定理 278，两个分量的导数都是各自乘以 $k_t \( x \) + k_t \( a \) + k_t \( b \) + k_t \( c \)$。归一化消去该乘子，式（819）固定取值分支。边界上两个单位向量反号，故连续拼接。

若读数为零，则行列式为零。在整圈以内只可能是实位置相同。由定理 269 和式（788）得结论。反向由式（789）直接推出。

#block(width:100%,above:21pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ChordDetector.lean#L57")[Reference.positive] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ChordDetector.lean#L149")[Reference.stable] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L78")[Standards.outputs] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L92")[Standards.conserved] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L132")[Standards.physical]]
]

#pagebreak()

// J.3　反例 J.1　两条永不相交的钟轨道
#sheet(13.55pt,14.7pt,22pt)[
#show math.equation.where(block:true):set text(size:12.8pt, fill:deep)
#show math.equation.where(block:true):set block(above:15pt,below:15pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:15pt,below:15pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:15pt,below:15pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== J.3　反例 J.1　两条永不相交的钟轨道
取端口概率 $1 \/ 2 plus.minus sin z \/ 4$。于是 $dot(z) = sin z \/ 2$。令

#numberedeq("823")[$ z_k \( t \) = 2 arctan \( k e^(t \/ 2) \) \, #h(2em) k = 1 \, 2 . $]

#statement[#strong[定理 280　参考钟的作用与局限。] 若只用两个位置，则任何在 $\( pi \, pi \)$ 连续、在该点为零、沿这对轨道守恒的时间无关函数都不能区分它们。取参考组 $0 \, pi \, z_1$，式（821）却给出固定的正数]

#numberedeq("824")[$ d \( z_1 \, z_2 \) = 1 / 2 \( 1 - 3 \/ sqrt(10) \) . $]

#graphic("verification/calibration-phase.svg")[图 58　两只钟分别趋于同一位置。右图将缩小的间距与放大十倍的参考读数比较。]

#strong[证明。] 求导验证方程。两轨道都趋向 $pi$，取极限得前半。代入式（820）得 $u \( z_k \) = \( k \, 1 \) \/ sqrt(1 + k^2)$，计算平方差。因为参考组也渐趋退化，不存在一个适合全部时刻、可保证对比度小的统一正位置容差。

#block(width:100%,above:21pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosingClocks.lean#L87")[Closing.approaching] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosingClocks.lean#L100")[Closing.obstruction] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosingClocks.lean#L127")[Closing.comparison] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosingClocks.lean#L137")[Closing.instability]]
]

#pagebreak()

// J.4　把历史差异传到量子末端
#sheet(14.3pt,16.4pt,26pt)[
#show math.equation.where(block:true):set text(size:13.5pt, fill:deep)
#show math.equation.where(block:true):set block(above:21pt,below:21pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:21pt,below:21pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:21pt,below:21pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== J.4　把历史差异传到量子末端
在式（783）的固定公共向量与两个正交局部模式上进行同相制备。使用当前读到的对比度 $d$，令

#numberedeq("825")[$ psi_i = sqrt(1 - d \/ 2) thin Z + sqrt(d \/ 2) thin e_i \, #h(2em) i = 0 \, 1 . $]

#statement[#strong[定理 281　称序标记。] 在 I.15 已实现的同一通道上，两个标记的任一合格末端给出]

#numberedeq("826")[$ S + O = I = F_(*) \( d \) = d \/ 2 - d^2 \/ 8 \, #h(2em) M_t = b_t + \( 29 + 12 d \) g_t . $]

前式沿任意同驱动历史对守恒，并且为零恰好在定理 279 的五个场全部相同时。后式为式（802）在给定谱线上的源读数。

#strong[证明。] 公共投影权重等于非负重叠 $1 - d \/ 2$。格点代数包含两列所需的秩一算符，故 $epsilon.alt = 0$。由定理 270、272 得第一式。用定理 279 比较两次制备，再用定理 273 并取正平方根。

此处有两类态。I.9 的供给态决定实际脉冲和应力。式（825）在给定的通道上测试传输。若把后者直接改作供给态，公共权重改变，应重新计算源和时空响应。两组态只在 $d = 1$ 时按这里的约定重合。

#block(width:100%,above:21pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/WeightedMarker.lean#L82")[PairSource.information] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockCode.lean#L96")[Trial.conserved] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockEnergy.lean#L65")[Trial.universal] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BulkLaw.lean#L33")[Standards.complete] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockEnergy.lean#L60")[Trial.transports]]
]

#pagebreak()

// J.5　逐点极限何时是接收器的极限
#sheet(14.3pt,16.4pt,26pt)[
#show math.equation.where(block:true):set text(size:13.5pt, fill:deep)
#show math.equation.where(block:true):set block(above:21pt,below:21pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:21pt,below:21pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:21pt,below:21pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== J.5　逐点极限何时是接收器的极限
把测站的概率权重记为 $P \( j \)$，非负且和为一。记 $P \[ f \]$ 为接收均值。对可随步骤改变的探测器，定义

#numberedeq("827")[$ T_P \( k \) = sum_(j gt.eq k) P \( j \) \, #h(2em) lim_(k arrow.r oo) sup_n T_(P_n) \( k \) = 0 . $]

第二个条件叫作一致紧性。它要求所有取样策略都能用同一有限区域控制尾部。

#statement[#strong[定理 282　接收充要条件。] 式（827）的一致紧性等价于，对所有取值于 $\[ 0 \, 1 \]$ 的信号列，]

#numberedeq("828")[$ \( forall j \, med f_n \( j \) arrow.r 0 \) quad arrow.r.double quad P_n \[ f_n \] arrow.r 0 . $]

#strong[充分性。] 若前 $k$ 个站的信号都不超过 $eta$，接收均值至多为 $eta + T_(P_n) \( k \)$。先控制尾重，再在有限多个站点上共用同一足够大的步骤。

#strong[必要性。] 若失败，取 $epsilon.alt > 0$ 及一列时刻 $u \( k \)$ 使 $T_(P_(u \( k \))) \( k \) gt.eq epsilon.alt$。定义

#numberedeq("829")[$ f_n \( j \) = upright(bold(1))_({ exists r lt.eq j \, med u \( r \) = n }) . $]

固定站只亮有限次。但在 $u \( k \)$ 处，全部站号不小于 $k$ 的站都亮。任意有限多个探测器的尾重都趋零，故所选时刻无界，与式（828）矛盾。

#block(width:100%,above:21pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTails.lean#L64")[Detector.truncate] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTest.lean#L36")[Sampling.stable] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTest.lean#L51")[Sampling.necessary] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTest.lean#L86")[Sampling.criterion]]
]

#pagebreak()

// J.6　从信号的来路得到一致紧性
#sheet(14.3pt,16.4pt,26pt)[
#show math.equation.where(block:true):set text(size:13.5pt, fill:deep)
#show math.equation.where(block:true):set block(above:21pt,below:21pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:21pt,below:21pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:21pt,below:21pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== J.6　从信号的来路得到一致紧性
在 I.5 的网络中，探测器也必须支付传播时间。若权重可以配成可数对 $\( a_i \, b_i \)$，边际分布分别为 $P \, Q$，且每个正权对能从 $a_i$ 在预算 $T$ 内到达 $b_i$，记 $P arrow.r_T Q$。两边允许无限支撑。

#statement[#strong[定理 283　因果取样。] 定理 261 的因果覆盖等价于如下接收性质。对每个固定有限预算、一切一致紧的初始序列和一切允许转移 $P_n arrow.r_T Q_n$，式（828）对输出成立。]

#strong[正向。] 对给定 $k \, T$，取 $m$ 大于从前 $k$ 个站在预算内可达的全部站号。每个正权对若 $b_i gt.eq m$，必有 $a_i gt.eq k$。求和即得

#numberedeq("830")[$ T_(Q_n) \( m \) lt.eq T_(P_n) \( k \) . $]

输出也一致紧，用定理 282。

#strong[反向。] 覆盖失败时，由定理 261，存在一个起点 $v$ 和有限预算可到达无穷多个站。选取 $w_n > n$，则

#numberedeq("831")[$ delta_v arrow.r_T delta_(w_n) . $]

输出不紧，取只在 $w_n$ 处亮起的信号即可直接否定式（828）。所以这种接收检验也能诊断网络几何。

#block(width:100%,above:21pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CausalScan.lean#L32")[Sampling.atomic] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CausalScan.lean#L37")[Sampling.uniform] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CausalScan.lean#L56")[Sampling.transport] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CausalScan.lean#L63")[Sampling.lost] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CausalScan.lean#L72")[Sampling.equivalent]]
]

#pagebreak()

// J.7　追逐远处闪光的时间代价
#sheet(13.55pt,14.7pt,22pt)[
#show math.equation.where(block:true):set text(size:12.8pt, fill:deep)
#show math.equation.where(block:true):set block(above:15pt,below:15pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:15pt,below:15pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:15pt,below:15pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== J.7　追逐远处闪光的时间代价
#statement[#strong[定理 284　实际份额的空间极限。] 在定理 271 的阵列上，对固定的标记对和任一固定预算内的允许探测器转移，若初始权重一致紧，则]

#numberedeq("832")[$ Q_n \[ S_n \] arrow.r I \, #h(2em) Q_n \[ O_n \] arrow.r 0 . $]

#strong[证明。] 同一标签下两项之和恒为 $I$。在 $j < 2^n$ 的站上，工作未开通。用 I.10 的中心化代价，有序份额为零。全局有 $0 lt.eq O_n \( j \) lt.eq I$。在式（830）的条件下，一旦 $2^n gt.eq m$，

#numberedeq("833")[$ 0 lt.eq Q_n \[ O_n \] lt.eq I T_(P_n) \( k \) . $]

先控制右端尾重，再取足够晚的步骤。与式（786）不冲突，因为跟随闪光的点质量不一致紧。

#graphic("verification/calibration-scan.svg")[图 59　固定接收器可以有无限支撑。右图比较两种几何权重尾部，均随首个开通站向远处移动而下降。]

接收的是各站分别优化以后的概率平均。同一评分用于全体站点时，平均和优化未必交换。定理 277 的反例表明，它的收敛不能代替物理体积下的积分检验。

#block(width:100%,above:21pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockScanner.lean#L68")[Trial.off] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhysicalReception.lean#L32")[Trial.retained] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhysicalReception.lean#L42")[Trial.from\_one] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhysicalReception.lean#L48")[Trial.precision] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhysicalReception.lean#L59")[Trial.impossible\_flash]]
]

#pagebreak()

// J.8　由两组载荷选出一个参数
#sheet(14.3pt,16.4pt,26pt)[
#show math.equation.where(block:true):set text(size:13.5pt, fill:deep)
#show math.equation.where(block:true):set block(above:21pt,below:21pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:21pt,below:21pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:21pt,below:21pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== J.8　由两组载荷选出一个参数
反例 I.5 留下的自由度可以在局部检验。固定同一对曲率单位，不改变制备与接线。

#strong[提议七　倍增检验。] 同时施加正的法向载荷和剪切载荷，记录力分量的比值。要求两次方向相同，

#numberedeq("834")[$ R \( r \) = X \( r \, r \) \/ Y \( r \, r \) \, #h(2em) R \( 1 \) = R \( 2 \) . $]

这项假设只涉及静置力针的两个角度。它没有规定任何完整行程的功，也没有比较两个时刻的能量。

#statement[#strong[定理 285　类内绝对标定。] 在定理 274 的力计族内，通过倍增检验的全部仪器都有]

#numberedeq("835")[$ w_0 \( q \, v \) = sqrt(q^2 + v) . $]

#strong[证明。] 正的对角载荷使 $Y > 0$。由式（809），

#numberedeq("836")[$ R \( r \) = 1 + kappa \/ r \, #h(2em) kappa = 2 \[ R \( 1 \) - R \( 2 \) \] . $]

因此提议七等价于 $kappa = 0$，代入定理 275 即得。式（809）给出了通过检验的实际数学模型。取 $kappa = 1$ 则提议五仍成立，倍增检验失败。

空载原点固定零值，校准单位另由物理标准给定。没有从无量纲的称序和推出绝对单位，也未声称任意可能的引力能量定义都通过这些仪器检验。

#block(width:100%,above:21pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoublingTest.lean#L33")[Scale.measured] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoublingTest.lean#L44")[Scale.offset] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoublingTest.lean#L48")[Scale.selects] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoublingTest.lean#L60")[Scale.absolute] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoublingTest.lean#L95")[Scale.independent]]
]

#pagebreak()

// J.9　用同一称序实验检验倍增
#sheet(14.3pt,16.4pt,26pt)[
#show math.equation.where(block:true):set text(size:13.5pt, fill:deep)
#show math.equation.where(block:true):set block(above:21pt,below:21pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:21pt,below:21pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:21pt,below:21pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== J.9　用同一称序实验检验倍增
取定理 281 的一对不同历史，得到正的参考和 $I_(*)$。用独立偏振测量核查力针到量子比特的映射，令校验态的布洛赫向量为 $\( Y \( r \, r \) \, 0 \, X \( r \, r \) \)$。式（807）使其为纯态。

对 $T = sigma_z \, sigma_x$ 取式（759）的四档代价 $m = chevron.l \( X_0 + l T + a upright(bold(1)) \)^2 chevron.r + R$。固定校验问题，改变 $a \, l$ 两个符号。测得对称收益 $S_T \( a \, l \)$。

#statement[#strong[定理 286　操作检验。] 在同一几何标签上，令]

#numberedeq("837")[$ overline(T)_r = 1 / 8 sum_(a \, l = plus.minus 1) a l thin \[ I_(*) \/ S_T \( a \, l \) - 1 \] . $]

则 $R_(upright(o b s)) \( r \) = overline(sigma_z)_r \/ overline(sigma_x)_r = R \( r \)$。即使倍增失败也有

#numberedeq("838")[$ 0 lt.eq w_0 - w_kappa lt.eq 2 \[ R_(upright(o b s)) \( 1 \) - R_(upright(o b s)) \( 2 \) \] . $]

#strong[证明。] 由式（758）四个分母均正，方括号就是代价。带符号求和消去常数、线性项和两个平方项，留下 $chevron.l T chevron.r$。代入偏振与式（836）。由式（811）及三角不等式得界。

参考和为零时换用另一对已知不同的历史即可。端点函数不进入偏振比值。

#block(width:100%,above:21pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoubleQubit.lean#L46")[Pilot.actual] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoubleQubit.lean#L49")[Pilot.live] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoubleQubit.lean#L70")[Pilot.read] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoubleQubit.lean#L78")[Pilot.test] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CalibratedWork.lean#L28")[Pilot.residual]]
]

#pagebreak()

// J.10　一个力计读数怎样包含引力
#sheet(14.3pt,16.4pt,26pt)[
#show math.equation.where(block:true):set text(size:13.5pt, fill:deep)
#show math.equation.where(block:true):set block(above:21pt,below:21pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:21pt,below:21pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:21pt,below:21pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== J.10　一个力计读数怎样包含引力
取体积 $V > 0$ 的均匀单元。由法向标架的内禀截面曲率和伸缩率按式（812）构造 $J \, q \, v$。正号约定和单位取自式（778）。令

#numberedeq("839")[$ L = V q \, #h(2em) A = V^2 v \, #h(2em) E = V w . $]

#statement[#strong[定理 287　单元的唯一读数与零点。] 通过提议五和七的力计给出]

#numberedeq("840")[$ E & = sqrt(L^2 + A) \, #h(2em) E = 0 med arrow.l.r.double med J = 0 \,\ max \( \| L \| \, sqrt(A) \) & lt.eq E lt.eq \| L \| + sqrt(A) . $]

#strong[证明。] 由定理 285 代入第一式，另外两个界均可平方比较。若为零，迹与无迹部分都消失，故 $J = 0$。反向代入。

当 $A > 0$，即使固定法向物质源，体积和截面离散度仍影响读数。测量的引力内容来自空间曲率和外曲率的非线性组合。这个仪器也可能看不见其余时空曲率分量。

这里把可测的总做功作为候选能量。它在规定单位和仪器族内有唯一零点规定。把它与其他引力质量定义等同需要另外的比较实验或等价定理。

#block(width:100%,above:21pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/SectionWork.lean#L55")[Patch.value] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/SectionWork.lean#L63")[Patch.unique] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/SectionWork.lean#L66")[Patch.dominates] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/SectionWork.lean#L73")[Patch.silent] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockBulk.lean#L31")[Patch.bounds]]
]

#pagebreak()

// J.11　从先前读数到当下的总做功
#sheet(14.3pt,16.4pt,26pt)[
#show math.equation.where(block:true):set text(size:13.5pt, fill:deep)
#show math.equation.where(block:true):set block(above:21pt,below:21pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:21pt,below:21pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:21pt,below:21pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== J.11　从先前读数到当下的总做功
#strong[物质条件。] 在预测的单元内，让标记谱线给出全部法向源，并用场方程检验 $V_t q_t = M_t$。它只比较同时取得的不同数据。谱线是否给出整个装置和背景的源必须实测。若另有未计入的物质，此等式可能失败。

#statement[#strong[定理 288　预报的充要式。] 对通过倍增的力计，取定理 281 中一次同标签的早期末端读数 $I_s$，定义]

#numberedeq("841")[$ B_t \( I_s \) = b_t + \( 53 - 24 sqrt(1 - 2 I_s) \) g_t . $]

在物质条件下，当且仅当下式成立，$E_t$ 是合格报告，

#numberedeq("842")[$ E_t = sqrt(B_t \( I_s \)^2 + V_t^2 v_t) gt.eq B_t \( I_s \) > 0 . $]

#strong[证明。] 由式（826），$1 - 2 I_s = \( 1 - d_s \/ 2 \)^2$。取正根，用定理 279 得 $B_t \( I_s \) = M_t$。通过物质条件替换定理 287 的 $L_t$。反向由同一定理的行程存在性得到。

对两事件分别代入同一个读数，平方相减即得

#numberedeq("843")[$ E_t^2 - E_s^2 = B_t \( I_s \)^2 - B_s \( I_s \)^2 + V_t^2 v_t - V_s^2 v_s . $]

没有把谱线或几何在两个时刻相等当成条件。若仪器按 J.9 通过校验，作用量端点函数任意。

#block(width:100%,above:21pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockEnergy.lean#L60")[Trial.transports] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockEnergy.lean#L77")[Trial.law] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockEnergy.lean#L94")[Trial.change\_sq] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CalibratedWork.lean#L38")[Pilot.calibrated] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CalibratedWork.lean#L51")[Pilot.source]]
]

#pagebreak()

// J.12　从任意方向的长度恢复伸缩率
#sheet(14.3pt,16.4pt,26pt)[
#show math.equation.where(block:true):set text(size:13.5pt, fill:deep)
#show math.equation.where(block:true):set block(above:21pt,below:21pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:21pt,below:21pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:21pt,below:21pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== J.12　从任意方向的长度恢复伸缩率
以 $i$ 标记材料标尺。每条标尺在区间内正且可微，导数按固定标签取。设体积、空间曲率及材料谱线是完整长度配置的固定函数，

#numberedeq("844")[$ dot(ell)_i = h_i ell_i \, #h(2em) ell mapsto \( V \, cal(C) \, b \, g \) . $]

曲率可以用邻域数据。每次在局部休止标架上另选六根方向标尺，让它们的变化率实测为 $n^top H n$。取下列两向和循环置换，

#numberedeq("845")[$ n_plus.minus = \( sqrt(p) \, plus.minus sqrt(1 - p) \, 0 \) \, #h(2em) p = \( 1 - 1 \/ sqrt(5) \) \/ 2 . $]

#statement[#strong[定理 289　方向尺度律与静态守恒。] 在定理 288 下，完整配置与六个方向的变化率确定]

#numberedeq("846")[$ E_t^2 = B_t \( I_s \)^2 + 6 / 5 V_t^2 norm("dev" \( cal(C)_t + "cof" H_t \))_F^2 . $]

若每一方向在整个区间都不伸缩，任意两次报告必相等。

#strong[证明。] 每对读数的差给出一个非对角元的 $4 sqrt(p \( 1 - p \))$ 倍。三对均值对应的循环矩阵行列式为 $p^3 + \( 1 - p \)^3 > 0$。于是反演全部张量。用式（812）代入式（842），其中 $"dev"$ 取无迹部分。

静态时由中值定理所有长度都固定，且 $H = 0$。两次用同一个 $I_s$，式（846）右端各项相等。由正根得结论。

#block(width:100%,above:21pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L40")[Frame.correct] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L52")[Frame.fixed] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L62")[Frame.rest] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L82")[Frame.directional] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L92")[Frame.static]]
]

#pagebreak()

// J.13　从材料标签到全空间守恒
#sheet(14.3pt,16.4pt,26pt)[
#show math.equation.where(block:true):set text(size:13.5pt, fill:deep)
#show math.equation.where(block:true):set block(above:21pt,below:21pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:21pt,below:21pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:21pt,below:21pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== J.13　从材料标签到全空间守恒
在固定测度空间 $\( Omega \, mu \)$ 上给出材料标签。连续情形要求 $V_t \( x \) d mu$ 恰为物理体积元。离散单元可用计数测度。各单元应使用同一法向约定和相容单位。

#statement[#strong[定理 290　静态孤立系统的条件性结论。] 逐标签满足定理 289，令 $I_s \( x \)$ 为各自的早期读数。则]

#numberedeq("847")[$ cal(E)_t = integral_Omega sqrt(B_t \( I_s \( x \) \, x \)^2 + V_t \( x \)^2 v_t \( x \)) thin d mu \( x \) . $]

若所有方向在同一区间均静止，允许各次使用不同的合格仪器，仍有

#numberedeq("848")[$ cal(E)_s = cal(E)_t . $]

#strong[证明。] 取出每次合格的局部报告，用式（842）逐项改写即得式（847）。静态时定理 289 使被积函数相同，对同一测度积分。

对可测输入，上式为有限实数守恒，当且仅当任一时刻满足

#numberedeq("849")[$ integral_Omega V \| q \| thin d mu < oo \, #h(2em) integral_Omega V sqrt(v) thin d mu < oo . $]

由式（840）的双边界积分即得。若 ${ x : J \( x \) eq.not 0 }$ 有正测度，则严格为正。否则总量为零。没有用相等的无穷大代替有限守恒量。

#block(width:100%,above:21pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockBulk.lean#L56")[Patch.charged] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockBulk.lean#L67")[Patch.finite] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockBulk.lean#L87")[Patch.zero] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BulkLaw.lean#L69")[Frame.predict] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BulkLaw.lean#L87")[Frame.conserved]]
]

#pagebreak()

// J.14　删去称序传递后还剩什么
#sheet(14.3pt,16.4pt,26pt)[
#show math.equation.where(block:true):set text(size:13.5pt, fill:deep)
#show math.equation.where(block:true):set block(above:21pt,below:21pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:21pt,below:21pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:21pt,below:21pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== J.14　删去称序传递后还剩什么
#statement[#strong[定理 291　独立的几何复核。] 如果保留式（844）对几何的规定以及力计检验，即使不使用谱线、标记传输和物质条件，也有静态等式（848）。]

#strong[证明。] 所有标尺长度沿区间恒定，六方向速率均为零，故体积、空间曲率和形变数据逐点相等。由式（840）得

#numberedeq("850")[$ V_s sqrt(q_s^2 + v_s) = V_t sqrt(q_t^2 + v_t) . $]

积分即可。两种证明对观察者与材料测度使用同一约定。

#strong[逻辑区别。] 定理 290 的证明经过定理 281。它用过去读到的称序和代替当前几何的迹，给出式（847）及运动时的预报。定理 291 直接使用两次全部几何。两组输入不同，可以交叉检验。

这也限制了推导的解释。经过一条称序守恒的证明链，不等于称序守恒对静态读数相等不可或缺。反例 I.3 即使让空间标尺恒定，仍可在没有提议四时失去历史差异。

#block(width:100%,above:21pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockBulk.lean#L104")[Frame.geometric] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockBulk.lean#L115")[Frame.control] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BulkLaw.lean#L69")[Frame.predict] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BulkLaw.lean#L87")[Frame.conserved] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CalibratedWork.lean#L61")[Pilot.static]]
]

#pagebreak()

// J.15　虚拟压缩为什么能预言实际功率
#sheet(14.3pt,16.4pt,26pt)[
#show math.equation.where(block:true):set text(size:13.5pt, fill:deep)
#show math.equation.where(block:true):set block(above:21pt,below:21pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:21pt,below:21pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:21pt,below:21pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== J.15　虚拟压缩为什么能预言实际功率
在均匀各向同性空间，以 $a > 0$ 表示相对长度，$H = dot(a) \/ a$ 为固有速率，$K$ 为参考空间曲率。先测一次对比度，设

#numberedeq("851")[$ c_t = 29 + 12 d_t \, quad b = 0 \, quad g \( a \) = mu a^k \/ c_0 \, quad V \( a \) = V_0 a^3 . $]

其中 $V_0 \, mu > 0$，材料指数 $k$ 可为任意实数。固定时刻做虚拟压缩，检验压力及场方程，

#numberedeq("852")[$ rho & = M \/ V = 3 \( H^2 + K \/ a^2 \) \,\ p & = - partial_a M \/ \( 3 V_0 a^2 \) = - 2 dot(H) - 3 H^2 - K \/ a^2 . $]

#statement[#strong[定理 292　真实功率。] 在满足这些检验和定理 288 的开时间区间上，]

#numberedeq("853")[$ E = mu a^k \, #h(2em) p = - k rho \/ 3 \, #h(2em) dot(E) = - p dot(V) = k H E . $]

#strong[证明。] 用同一条零基线单位增益的试条在零和 $t$ 作源传递，得到 $c_t = c_0$。对所有虚拟尺度有 $M \( t \, a \) = c_t g \( a \) = mu a^k$。各向同性使式（812）的离散度为零，故读数等于正源。

在 $t$ 附近因此可以写成

#numberedeq("854")[$ E \( s \) = M \( s \, a \( s \) \) = M \( t \, a \( s \) \) . $]

链式法则和式（852）给出式（853）。压力的定义只用虚拟导数，时间功率律由传递证明。

#block(width:100%,above:21pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/VirtualPressure.lean#L30")[Trial.standardizes] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/VirtualPressure.lean#L60")[Trial.pressure\_value] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/RoundCell.lean#L102")[Round.energy] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionWork.lean#L43")[Round.mechanical] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionWork.lean#L49")[Round.growth]]
]

#pagebreak()

// J.16　封闭三球面与真空三环面的对照
#sheet(14.3pt,16.4pt,26pt)[
#show math.equation.where(block:true):set text(size:13.5pt, fill:deep)
#show math.equation.where(block:true):set block(above:21pt,below:21pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:21pt,below:21pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:21pt,below:21pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== J.16　封闭三球面与真空三环面的对照
#statement[#strong[定理 293　无边界正值解。] 取单位圆三球面作参考，半径 $r > 0$ 恒定。以式（851）制备材料，设]

#numberedeq("855")[$ K = 1 \, quad a = r \, quad V_0 = 2 pi^2 \, quad k = 1 \, quad mu = 6 pi^2 . $]

则在所有时刻，

#numberedeq("856")[$ G_(hat(alpha) hat(beta)) = "diag" \( 3 \, - 1 \, - 1 \, - 1 \) \/ r^2 \, quad rho = 3 \/ r^2 \, quad p = - 1 \/ r^2 \, quad E = 6 pi^2 r . $]

#strong[证明。] 正交乘积的空间 Ricci 张量为单位阵的 $2 \/ r^2$ 倍，时间项为零。取迹反转，与式（852）中 $H = dot(H) = 0$ 的结果相同。压力由虚拟压缩得到。用定理 292 求值，定理 289 也独立检验静态相等。

#strong[反例 J.2　普遍正值。] 将平直时空沿三个空间方向分别以单位周期作商，同样封闭且没有边界。取真空，度规与读数为

#numberedeq("857")[$ d s^2 = - d t^2 + d x^2 + d y^2 + d z^2 \, #h(2em) J = 0 \, quad E = 0 . $]

所有曲率和伸缩率都为零。定理 287 强制零读数。若在此解上另要求正标记满足法向约束，便有 $0 = V q = M > 0$。直接装上有引力的标记会改变待测解。

#block(width:100%,above:21pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosedStandards.lean#L59")[Closed.energy] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosedStandards.lean#L66")[Closed.conserved] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosedStandards.lean#L85")[Closed.vacuum] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosedStandards.lean#L90")[Closed.unmarked] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/TensorReading.lean#L71")[Tensor.fixed\_radius]]
]

#pagebreak()

// J.17　反例 J.3　同样的膨胀可有相反功率
#sheet(13.55pt,14.7pt,22pt)[
#show math.equation.where(block:true):set text(size:12.8pt, fill:deep)
#show math.equation.where(block:true):set block(above:15pt,below:15pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:15pt,below:15pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:15pt,below:15pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== J.17　反例 J.3　同样的膨胀可有相反功率
对平直三环面，令 $V_0 = 1 \, med mu = 12$，共用同一个钟试验。取 $- 1 lt.eq k lt.eq 1$。在公共时间区间 $t > - 1 \/ 4$ 内定义

#numberedeq("858")[$ u = 1 + \( 3 - k \) t \, #h(2em) a = u^(2 \/ \( 3 - k \)) \, #h(2em) H = 2 \/ u . $]

#statement[#strong[定理 294　缺失的材料导数。] 这些解逐分量满足场方程，且 $3 \| p \| lt.eq rho$。在零时刻，]

#numberedeq("859")[$ a = 1 \, quad H = 2 \, quad E = 12 \, #h(2em) dot(E) = 24 k . $]

因此不存在只用 $I \, a \, H \, E \, b \, g$ 计算所有成员当时功率的函数。

#graphic("verification/calibration-power.svg")[图 60　初始尺度和膨胀率相同。右图的归一化总量在三种材料下分别增加、不变和下降。]

#strong[证明。] 式（858）给出 $a^(3 - k) = u^2 \, med dot(H) = - \( 3 - k \) H^2 \/ 2$，故 $rho = 3 H^2 \, med p = - k H^2$。代入正交张量的平直各向同性式。再用定理 292。式（851）在 $a = 1$ 时给出相同谱线，指数取正负一即得矛盾。

#block(width:100%,above:21pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionWork.lean#L84")[Index.field] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/FrameTensor.lean#L63")[Tensor.expanding] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionSigns.lean#L46")[Index.common\_band] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionSigns.lean#L75")[Expansion.three] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionSigns.lean#L80")[Expansion.impossible]]
]

#pagebreak()

// J.18　封闭双轴解的材料制备
#sheet(14.3pt,16.4pt,26pt)[
#show math.equation.where(block:true):set text(size:13.5pt, fill:deep)
#show math.equation.where(block:true):set block(above:21pt,below:21pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:21pt,below:21pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:21pt,below:21pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== J.18　封闭双轴解的材料制备
各向同性会把式（812）的第二个载荷消掉。保留三个单位周期坐标，以 $u > 0$ 为参数，固有时 $tau = u^3$，令 $D = \( 3 u^2 \)^(- 1) d \/ d u$。对 $0 lt.eq lambda lt.eq 1$，用

#numberedeq("860")[$ d s^2 & = - 9 u^4 d u^2 + a^2 d x^2 + b^2 d y^2 + c^2 d z^2 \,\ a = b & = u^2 \, #h(2em) c = \( 1 - lambda \) u + lambda \( 3 + u^4 \) \/ 4 . $]

这里 $a \, b \, c$ 只表示长度。取虚拟横向尺度 $r = \( a b \)^(1 \/ 4)$。用零基线和源函数除以式（851）中的 $c_0$ 作为增益，

#numberedeq("861")[$ M_lambda \( r \) = frac(8 \( 1 - lambda \), 9 r) + frac(lambda, 3 r^2) + frac(5 lambda r^2, 9) . $]

#statement[#strong[定理 295　双轴物质。] 对各方向分别取负对数长度偏导除以体积为压力，沿实际解有 $V = u^4 c \, med M = M_lambda \( u \)$ 且]

#numberedeq("862")[$ rho = M \/ V \, quad p_x = p_y = P = - u M' \/ \( 4 V \) \, #h(2em) p_z = 0 . $]

#strong[证明。] 由定理 281 转移增益的初始标定。每个横向对数导数作用于 $r$ 给出 $r \/ 4$。撇号表示普通导数。因各项系数非负而指数绝对值至多为二，$\| u M' \| lt.eq 2 M$，故 $2 \| P \| lt.eq rho$。直接微分还得

#numberedeq("863")[$ D M = - 2 U P V \, #h(2em) U = D a \/ a = 2 \/ \( 3 u^3 \) . $]

#block(width:100%,above:21pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialMetric.lean#L32")[Biaxial.proper] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialMetric.lean#L93")[Mix.longitudinal] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialBand.lean#L62")[Mix.loaded] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialBand.lean#L87")[Mix.dominant] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialWork.lean#L41")[Mix.pressure\_work]]
]

#pagebreak()

// J.19　从完整爱因斯坦张量到校准报告
#sheet(14.3pt,16.4pt,26pt)[
#show math.equation.where(block:true):set text(size:13.5pt, fill:deep)
#show math.equation.where(block:true):set block(above:21pt,below:21pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:21pt,below:21pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:21pt,below:21pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== J.19　从完整爱因斯坦张量到校准报告
写 $B = D c \/ c = c' \/ \( 3 u^2 c \)$，把两个空间截面乘以体积，

#numberedeq("864")[$ X = V U B = 2 c' \/ \( 9 u \) \, #h(2em) Z = V U^2 = 4 c \/ \( 9 u^2 \) \, #h(2em) Delta = X - Z . $]

#statement[#strong[定理 296　精确双轴解。] 每个 $u > 0$ 的正交标架中，全部十六个张量分量满足]

#numberedeq("865")[$ G = "diag" \( rho \, P \, P \, 0 \) \, #h(2em) V J = "diag" \( X \, X \, Z \) . $]

用任意合格末端的早期读数 $I_s$ 以及给定的当地谱线，

#numberedeq("866")[$ V G_00 = 2 X + Z = B_u \( I_s \) = M \, #h(2em) E^2 = M^2 + 4 / 5 Delta^2 . $]

#strong[证明。] 由平直双轴标架的联络取 Ricci 收缩并反迹，得到法向分量 $U^2 + 2 U B$、纵向分量 $- 2 D U - 3 U^2 = 0$ 和两个相同的横向分量

#numberedeq("867")[$ - \( D U + D B + U^2 + B^2 + U B \) = - frac(u M', 4 V) . $]

最后一步代入 $c' = 1 - lambda + lambda u^3 \, med c'' = 3 lambda u^2$。非对角元全为零。用式（864）相加验证源。余子式给出两个相同截面，故式（812）的离散项乘上体积平方为 $4 Delta^2 \/ 5$。最后用定理 288。

这一核验使用实际压力与全部几何方程。只配平法向约束不足以得到式（867）。

#block(width:100%,above:21pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialField.lean#L64")[Mix.einstein] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/FrameTensor.lean#L76")[Tensor.gravity] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/FrameTensor.lean#L70")[Tensor.shearing] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialWork.lean#L35")[Mix.actual] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/TensorReading.lean#L50")[Tensor.calibrated]]
]

#pagebreak()

// J.20　反例 J.4　匹配所有方向仍不能预报功率
#sheet(14.3pt,16.4pt,26pt)[
#show math.equation.where(block:true):set text(size:13.5pt, fill:deep)
#show math.equation.where(block:true):set block(above:21pt,below:21pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:21pt,below:21pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:21pt,below:21pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== J.20　反例 J.4　匹配所有方向仍不能预报功率
#statement[#strong[定理 297　方向快照的限度。] 在 $u = 1$，各成员所有长度、固有变化率、体积、空间曲率、瞬时谱线、称序和与总量相同，并且]

#numberedeq("868")[$ V = 1 \, quad J = "diag" \( 2 \, 2 \, 4 \) \/ 9 \, quad M = 8 \/ 9 \, quad E^2 = 112 \/ 135 . $]

尽管如此，源、离散项和总量的导数会随参数变化，

#numberedeq("869")[$ D M & = 4 \( 3 lambda - 2 \) \/ 27 \, #h(2em) D Delta = 2 \( 3 lambda + 1 \) \/ 27 \,\ D \( E^2 \) & = 2 M thin D M + 8 / 5 Delta D Delta = 32 \( 9 lambda - 7 \) \/ 405 . $]

#strong[证明。] 由式（860），$c = c' = 1$ 而 $c'' = 3 lambda$。故 $U = 2 \/ 3 \, med B = 1 \/ 3$。式（861）给出相同的源及谱线。由式（864）得 $Delta = - 2 \/ 9$。分别求导，除以钟速三，用式（866）及正根即得式（869）。

若功率是上述全部瞬时数据的函数，在两个端点必同值。实际 $lambda = 0$ 时功率为负，$lambda = 1$ 时为正。两种材料都满足式（862）的压力界和完整场方程。

这保留了式（846）的尺度关系。缺的是从当下长度和值推算其导数的材料信息。

#block(width:100%,above:21pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialSigns.lean#L40")[Mix.matched] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialSigns.lean#L47")[Mix.faithful] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialWork.lean#L77")[Mix.slope\_work] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/TensorReading.lean#L39")[Tensor.realized] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/TensorReading.lean#L45")[Tensor.fails]]
]

#pagebreak()

// J.21　压力功和几何变化的两种抵消
#sheet(13.55pt,14.7pt,22pt)[
#show math.equation.where(block:true):set text(size:12.8pt, fill:deep)
#show math.equation.where(block:true):set block(above:15pt,below:15pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:15pt,below:15pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:15pt,below:15pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== J.21　压力功和几何变化的两种抵消
在反例 J.4 中，能量与源的差来自空间截面离散度。由式（863）、（869），在同一匹配事件上有

#numberedeq("870")[$ D E = - frac(2 M, E) thin U P V + frac(4 Delta, 5 E) thin D Delta . $]

#statement[#strong[定理 298　两个临界材料。] 取两种不同参数，得到]

#numberedeq("871")[$ lambda = 2 \/ 3 quad & arrow.r.double quad D M = 0 \, quad D E < 0 \,\ lambda = 7 \/ 9 quad & arrow.r.double quad D M > 0 \, quad D E = 0 . $]

#graphic("verification/calibration-shear.svg")[图 61　实线为总量，虚线为源。两图的中心都是同一组输入，导数为零的曲线不同。]

#strong[证明。] 第一种情形由式（869）得 $D \( E^2 \) = - 32 \/ 405$。第二种情形得 $D M = 4 \/ 81$，总量平方的导数为零。因为 $E > 0$，两者的总做功导数符号直接由平方导数确定。

两个零导数都是瞬时结论。只有静态区间或其他额外动力学才能给出整段守恒。

#block(width:100%,above:21pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialSigns.lean#L56")[Mix.response] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialWork.lean#L65")[Mix.rate] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialSigns.lean#L74")[Biaxial.independent] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialSigns.lean#L67")[Biaxial.speeds]]
]

#pagebreak()

// J.22　反例 J.5　同一时空中的不同同时面
#sheet(14.3pt,16.4pt,26pt)[
#show math.equation.where(block:true):set text(size:13.5pt, fill:deep)
#show math.equation.where(block:true):set block(above:21pt,below:21pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:21pt,below:21pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:21pt,below:21pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== J.22　反例 J.5　同一时空中的不同同时面
在 $S^1 times S^2$ 上，圆周坐标 $x$ 周期为 $2 pi$，球面半径为一。四维度规和另一种同时面取为

#numberedeq("872")[$ d s^2 = - d t^2 + d x^2 + d Omega^2 \, #h(2em) t = s + 1 / 2 sin s sin x . $]

#statement[#strong[定理 299　局部数据不变。] 各叶光滑、类空、互不相交并覆盖所有事件。写 $v = sin s cos x \/ 2 \, med L = sqrt(1 - v^2)$。在圆周和两球面方向的单位标架上，]

#numberedeq("873")[$ H = "diag" \( v_x \/ L^3 \, 0 \, 0 \) \, #h(2em) J = J_0 = "diag" \( 1 \, 0 \, 0 \) \, #h(2em) G \( n \, n \) = 1 . $]

#strong[证明。] 固定 $x$，时间对 $s$ 的导数至少为 $1 \/ 2$ 且偏移有界。诱导圆周长度元为 $L thin d x$。原单位基记为 $T_0 \, X$，叶法向和单位切向为

#numberedeq("874")[$ n = \( T_0 + v X \) \/ L \, #h(2em) e = \( v T_0 + X \) \/ L . $]

沿单位切向求法向导数并缩并，归一化项因正交消去。伸缩率秩至多为一，故余子式全为零。球面提供唯一的非零截面。四维直积收缩给出 $G = "diag" \( 1 \, - 1 \, 0 \, 0 \)$，代入 $n$ 即得。

倾斜切片并非处处零伸缩。这个例子检验改换观察者的主张，与定理 290 的固定条件相容。

#block(width:100%,above:21pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphClock.lean#L49")[Tilt.global] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ProductGravity.lean#L65")[Tilt.projection] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphStrain.lean#L30")[Tilt.bending] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphStrain.lean#L57")[Tilt.gauss] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ProductConnection.lean#L50")[Tensor.projection]]
]

#pagebreak()

// J.23　改换切片不能由重排扫描消去
#sheet(13.55pt,14.7pt,22pt)[
#show math.equation.where(block:true):set text(size:12.8pt, fill:deep)
#show math.equation.where(block:true):set block(above:15pt,below:15pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:15pt,below:15pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:15pt,below:15pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== J.23　改换切片不能由重排扫描消去
#statement[#strong[定理 300　局部矩阵密度的障碍。] 用任意只依赖 $J$ 的同一实函数 $w$ 作密度，对每叶的固有体积积分。有]

#numberedeq("875")[$ E_w \( 0 \) = E_w \( pi \/ 2 \) quad arrow.l.r.double quad w \( J_0 \) = 0 . $]

#strong[证明。] 由定理 299，

#numberedeq("876")[$ E_w \( s \) = 4 pi w \( J_0 \) ell \( s \) \, #h(2em) ell \( s \) = integral_0^(2 pi) L thin d x . $]

用 $1 - v^2 lt.eq L lt.eq 1 - v^2 \/ 2$ 积分，得到

#numberedeq("877")[$ ell \( 0 \) = 2 pi \, quad 7 \/ 8 lt.eq ell \( pi \/ 2 \) \/ ell \( 0 \) lt.eq 15 \/ 16 . $]

两周长不同，故式（875）成立。定理 287 在这个矩阵上给出正密度，积分必然改变。

#graphic("verification/calibration-slice.svg")[图 62　同一时空中的不同叶。沿本叶法向的做功积分变化，使用原时间方向的参考积分保持不变。]

作为对照，保留原时间单位矢量，$G \( n \, T_0 \) = 1 \/ L$ 抵消体积中的 $L$，参考积分恒为 $8 pi^2$。要把此法推广到任意系统，还须独立选出物理参考方向。

#block(width:100%,above:21pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphLength.lean#L56")[Tilt.range] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/LeafTotals.lean#L34")[Tilt.obstruction] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/LeafTotals.lean#L69")[Tilt.discrepancy] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/LeafTotals.lean#L81")[Tilt.compensated] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ProductConnection.lean#L60")[Tensor.separated]]
]

#pagebreak()

// J.24　三条原始问题分别能证明到哪里
#sheet(14.3pt,16.4pt,26pt)[
#show math.equation.where(block:true):set text(size:13.5pt, fill:deep)
#show math.equation.where(block:true):set block(above:21pt,below:21pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:21pt,below:21pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:21pt,below:21pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== J.24　三条原始问题分别能证明到哪里
#strong[能否以同一物理量度量对称与有序？] 可以。式（757）用同一二元制备的预测误差定义两份独立优化的收益。镜像约束给出可操作的对称含义。式（759）保留装置、控制器与时钟的干涉及二阶涨落。它们依赖选定的制备、可用操作和标尺。

#strong[物理隔离是否足够？] 关外口与无有限时来路限制不同。增加局部响应、传播和反馈检验后，定理 270 证明一类联合系统的称序守恒。反例 I.1 和 I.3 已排除从较弱条件直接推出所有可逆极限和历史判别。若允许新标记也改变几何，还需对其源重新求解。

#strong[能否推出能量关系？] 式（847）给出指定仪器的尺度律。定理 290 推出静态总量守恒。定理 292 和 296 处理有实测材料律的封闭模型。反例 J.3、J.4 排除没有材料响应的统一瞬时功率函数。

反例 I.6、J.2 和 J.5 还分别限制有限性、严格正性与切片无关性。因此这些结果没有建立任意量子和引力系统唯一、有限、非零的绝对总能量。

#block(width:100%,above:21pt,below:1pt,fill:pale,inset:(x:10pt,y:8pt))[
  #set par(justify:false,leading:5.2pt)
  #set text(font:sans,size:10.65pt,fill:gray)
  #strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L132")[Standards.physical] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BulkLaw.lean#L87")[Frame.conserved] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockBulk.lean#L115")[Frame.control] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/TensorReading.lean#L45")[Tensor.fails] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/LeafTotals.lean#L34")[Tilt.obstruction]]
]

#pagebreak()

// J.25　从读数到能量的机器核查
#sheet(14.3pt,16.4pt,26pt)[
#show math.equation.where(block:true):set text(size:13.5pt, fill:deep)
#show math.equation.where(block:true):set block(above:21pt,below:21pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:21pt,below:21pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:21pt,below:21pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:7pt)
  #t]
#show heading.where(level:2):it=>block(above:0pt,below:17pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {16.8pt} else {16.3pt},it.body)]
== J.25　从读数到能量的机器核查
#link("https://github.com/beiyu252/papers/blob/f421157212c6493b19e8b10eeeb98a89cec8ceff/symmetry-order/verification/CALIBRATION.md")[标定补论]及其#link("https://github.com/beiyu252/papers/blob/f421157212c6493b19e8b10eeeb98a89cec8ceff/symmetry-order/verification/CALIBRATION.pdf")[排印版]给出 71 项结果、5 个反例和 16 项参考文献。#link("https://github.com/beiyu252/papers/blob/f421157212c6493b19e8b10eeeb98a89cec8ceff/symmetry-order/verification/calibration.html")[六组实验]可比较逐点与接收极限、不同材料的功率及切片积分。#link("https://github.com/beiyu252/papers/blob/f421157212c6493b19e8b10eeeb98a89cec8ceff/symmetry-order/verification/CALIBRATION.proofs.md")[逐项索引]把 39 个模块的 313 条命名定理分别连到声明和公理报告。

#strong[从下到上复核。] 先看 J.1 至 J.4 的参考方向不变、量子标记和末端传输。然后按 J.8 至 J.11 独立校准力计并核验法向源。最后从六方向速率恢复张量，按 J.12 至 J.13 取固定材料测度下的总量。J.14 的对照证明不调用标记。

#link("https://github.com/beiyu252/papers/blob/f421157212c6493b19e8b10eeeb98a89cec8ceff/symmetry-order/verification/check_calibration.py")[核验程序]重放 854 个项目模块、22,148 个声明及其中 15,143 个定理常量。传递公理只有命题外延、经典选择和商类型可靠性。#link("https://github.com/beiyu252/papers/blob/f421157212c6493b19e8b10eeeb98a89cec8ceff/symmetry-order/verification/CALIBRATION.txt")[运行记录]包括 97 个根结论、3,104 条依赖路径、4,671 项排除关系、83 组切断检验和 10 项直接引用检验。370 项故障注入均被拒绝。

两份新增补论共 1,058 条命名定理。独立符号计算另核对张量和反例。形式化检验的是精确数学模型内的推导。力针的实际响应、装置应力和参考选择仍须在物理上检验。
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

\[21\] 本文配套 Lean 证明。#link("https://github.com/beiyu252/papers/tree/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal")[固定的源文件与内核重验程序]，提交 d39af03d54c0，2026 年 12 月 27 日。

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

文献 \[35\] 提供线性泛函延拓和算子代数的背景。第 44 节的式（134）在直积空间中给出所用的锥。Lean 中具体的#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Rate/Margin.lean#L88")[正延拓步骤]可从定理 36 的证明入口到达。

== 从体积到面积
\[36\] R. Osserman. The isoperimetric inequality. #link("https://doi.org/10.1090/S0002-9904-1978-14553-4")[Bulletin of the American Mathematical Society 84, 1182--1238 (1978)].

\[37\] J. M. Lee. #emph[Introduction to Smooth Manifolds]. 2nd ed. #link("https://doi.org/10.1007/978-1-4419-9982-5")[Graduate Texts in Mathematics 218, Springer (2013)].

第 46 节只使用半体积处取得等号的面积下界。文献 \[36\] 综述等周问题。\[37\] 中的管状邻域定理为光滑边界附近的符号距离坐标提供依据。正文另外计算由随机测地线得到的常数。
]

#pagebreak()

// 参考文献　历史的恢复
#sheet(12.5pt,9.6pt,23pt,refs:true)[
= 参考文献　历史的恢复
\[38\] A. S. Kechris. #emph[Classical Descriptive Set Theory]. #link("https://doi.org/10.1007/978-1-4612-4190-4")[Graduate Texts in Mathematics 156, Springer (1995)].

\[39\] B. Chilian, K. Fredenhagen. The time slice axiom in perturbative quantum field theory on globally hyperbolic spacetimes. #link("https://doi.org/10.1007/s00220-008-0670-7")[Communications in Mathematical Physics 287, 513--522 (2009)].

\[40\] E. H. Lieb, D. W. Robinson. The finite group velocity of quantum spin systems. #link("https://doi.org/10.1007/BF01645779")[Communications in Mathematical Physics 28, 251--257 (1972)].

== 三种不同的恢复问题
对概率制备，问题是从可测单射的像上恢复原来的事件。参考文献 \[38\] 给出可测嵌入的背景。第 58.6 节只需像上的逆，毋须给不可能出现的切片数据赋予物理历史。

对算符场，问题是由某一时刻可及的代数得到跨时乘积。\[31,39\] 中的时间切片条件涉及含有柯西面的区域。本文用给定场表和逐层耦合推导式（233），没有直接引用该条件。

对局域量子系统，\[40\] 研究空间上的传播速度。第 57 节控制的是相互作用层次的累积时间，层号未必是空间距离。式（226）的阈值在本文直接证明。
]

#pagebreak()

// 参考文献　方向与引力场
#sheet(13.4pt,13.5pt,26pt,refs:true)[
= 参考文献　方向与引力场
\[41\] P. Delsarte, J. M. Goethals, J. J. Seidel. Spherical codes and designs. #link("https://doi.org/10.1007/BF03187604")[Geometriae Dedicata 6, 363--388 (1977)].

\[42\] A. H. Taub. Empty space-times admitting a three parameter group of motions. #link("https://doi.org/10.2307/1969567")[Annals of Mathematics 53, 472--490 (1951)].

\[43\] I. Anderson, C. Torre. A new non-inheriting homogeneous solution of the Einstein-Maxwell equations with cosmological term. #link("https://doi.org/10.1007/s10714-022-02913-8")[General Relativity and Gravitation 54, 27 (2022)].

\[44\] E. Kasner. Geometrical Theorems on Einstein's Cosmological Equations. #link("https://doi.org/10.2307/2370192")[American Journal of Mathematics 43, 217--221 (1921)].

== 方向设计和时空解
正二十面体的对径顶点给出六条无向轴线。\[41\] 提供球面设计的背景。第 59 节通过直接求和验证四次矩，并用无迹子空间上的平均值求得最优条件数。

第 66 节采用 \[42\] 所研究的齐性真空解族。式（299）限定所用坐标区间，所有比较都在正则部分进行。参考文献 \[43\] 给出电磁场不继承度规对称性的另一时空。第 69 节有额外的尘埃，文中直接核查所用解的分量方程。

附录 E 采用 \[44\] 的幂律度规。周期识别、轴标记、曲面族及误差模型在文中另行规定。
]

#pagebreak()

// 参考文献　量子输出与演化唯一性
#sheet(12.6pt,10.2pt,18pt,refs:true)[
= 参考文献　量子输出与演化唯一性
\[45\] E. Knill, R. Laflamme. Theory of quantum error-correcting codes. #link("https://doi.org/10.1103/PhysRevA.55.900")[Physical Review A 55, 900--911 (1997)].

\[46\] D. Kretschmann, D. Schlingemann, R. F. Werner. The information-disturbance tradeoff and the continuity of Stinespring's representation. #link("https://doi.org/10.1109/TIT.2008.917696")[IEEE Transactions on Information Theory 54, 1708--1717 (2008)].

\[47\] W. F. Osgood. Beweis der Existenz einer Lösung der Differentialgleichung dy/dx = f(x,y) ohne Hinzunahme der Cauchy-Lipschitz'schen Bedingung. #link("https://doi.org/10.1007/BF01707876")[Monatshefte für Mathematik und Physik 9, 331--345 (1898)].

\[48\] D. Kretschmann, D. W. Kribs, R. W. Spekkens. Complementarity of private and correctable subsystems in quantum cryptography and error correction. #link("https://doi.org/10.1103/PhysRevA.78.032330")[Physical Review A 78, 032330 (2008)].

== 这些文献在本文中的位置
\[45,46,48\] 给出纠错、扰动与环境记录的背景。定理 115 直接比较本文的平方判别收益。它包括等距扩张中任意多条支路的情形。

\[47\] 给出常微分方程唯一性检验的历史背景。本文在同一相空间内对一列阈值计时。定理 114 的反例还需检验场方程、势以及制备的完整过去。
]

#pagebreak()

// 参考文献　球对称物质与曲率测量
#sheet(12.6pt,10.2pt,18pt,refs:true)[
= 参考文献　球对称物质与曲率测量
\[49\] H. Bondi. Massive spheres in general relativity. #link("https://doi.org/10.1098/rspa.1964.0234")[Proceedings of the Royal Society of London A 282, 303--317 (1964)].

\[50\] M. Abdelqader, K. Lake. Invariant characterization of the Kerr spacetime. Locating the horizon and measuring the mass and spin of rotating black holes using curvature invariants. #link("https://doi.org/10.1103/PhysRevD.91.084017")[Physical Review D 91, 084017 (2015)].

\[51\] R. C. Tolman. Effect of inhomogeneity on cosmological models. #link("https://doi.org/10.1073/pnas.20.3.169")[Proceedings of the National Academy of Sciences 20, 169--176 (1934)].

\[52\] H. Bondi. Spherically symmetrical models in general relativity. #link("https://doi.org/10.1093/mnras/107.5-6.410")[Monthly Notices of the Royal Astronomical Society 107, 410--425 (1947)].

\[53\] G. Lemaître. The expanding universe. #link("https://doi.org/10.1023/A:1018855621348")[General Relativity and Gravitation 29, 641--680 (1997, English translation of the 1933 paper)].

== 质量与观测
\[49\] 讨论相对论性物体的质量。\[50\] 用曲率不变量测量黑洞的参数。本文（549）在球对称真空区使用截面及其两个方向导数。

\[51--53\] 给出非均匀球对称宇宙学模型的背景。这里直接指定（576）的分布，验算时空的运动学、爱因斯坦张量各项以及球壳积分。
]

#pagebreak()

// 参考文献　量子制备与引力反作用
#sheet(13.0pt,13.3pt,23.5pt,refs:true)[
= 参考文献　量子制备与引力反作用
\[54\] B. L. Hu, E. Verdaguer. Stochastic gravity. Theory and applications. #link("https://doi.org/10.12942/lrr-2008-3")[Living Reviews in Relativity 11, 3 (2008)].

\[55\] D. N. Page, C. D. Geilker. Indirect evidence for quantum gravity. #link("https://doi.org/10.1103/PhysRevLett.47.979")[Physical Review Letters 47, 979--982 (1981)].

\[56\] L. P. Hughston, R. Jozsa, W. K. Wootters. A complete classification of quantum ensembles having a given density matrix. #link("https://doi.org/10.1016/0375-9601(93)90880-9")[Physics Letters A 183, 14--18 (1993)].

\[57\] N. Gisin. Weinberg's non-linear quantum mechanics and supraluminal communications. #link("https://doi.org/10.1016/0375-9601(90)90786-N")[Physics Letters A 143, 1--2 (1990)].

\[58\] C. Simon, V. Bužek, N. Gisin. No-signaling condition and quantum dynamics. #link("https://doi.org/10.1103/PhysRevLett.87.170405")[Physical Review Letters 87, 170405 (2001)].

\[59\] D. D'Alessandro. On quantum state observability and measurement. #link("https://doi.org/10.1088/0305-4470/36/37/310")[Journal of Physics A 36, 9721--9735 (2003)].

\[60\] A. Barnes. On shear free normal flows of a perfect fluid. #link("https://doi.org/10.1007/BF00762798")[General Relativity and Gravitation 4, 105--129 (1973)].
]
