// From clock fluctuations to gravitational work v5.5. Typst 0.15.2 with the eleven network-*.svg figures.
#let zh = true
#set document(title: "从时钟涨落到引力做功", keywords: ("Quantum measurement","Gravity","Information","Lean","称序守恒"), date: none)
#let ink = rgb("#142732")
#let deep = rgb("#103448")
#let teal = rgb("#006662")
#let gray = rgb("#486170")
#let linecol = rgb("#b6cbd0")
#let pale = rgb("#f0f6f6")
#let sans = ("Segoe UI", "Microsoft YaHei", "Noto Sans SC")
#let bodyface = ("Libertinus Serif", "Noto Serif SC", "SimSun", "Microsoft YaHei")
#let section-name(n) = {
  if n <= 6 {if zh [守恒问题] else [Conservation]}
  else if n <= 18 {if zh [局部作用界] else [Local interactions]}
  else if n <= 32 {if zh [量子网络] else [Quantum networks]}
  else if n <= 46 {if zh [物质与引力] else [Matter and gravity]}
  else if n <= 56 {if zh [远处测站] else [Distant detectors]}
  else if n <= 72 {if zh [引力历史] else [Gravitational histories]}
  else if n <= 86 {if zh [联合读出] else [Joint readout]}
  else if n <= 98 {if zh [源与误差] else [Source and error]}
  else if n <= 113 {if zh [力计与做功] else [Force and work]}
  else if n <= 127 {if zh [能量与空间] else [Energy and space]}
  else if n <= 137 {if zh [核查与结论] else [Checks and conclusions]}
  else {if zh [参考文献] else [References]}
}
#set page(paper:"iso-b5",margin:(left:44pt,right:44pt,top:54pt,bottom:51pt),
  header-ascent:32%,footer-descent:25%,
  header:[
    #set par(justify:false,leading:3pt,spacing:11pt)
    #set text(font:sans,fill:gray,size:8pt)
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
    #if zh [补论　·　第 5.5 版　·　2026 年 12 月 29 日] else [Supplement　·　Version 5.5　·　29 December 2026]
    #h(1fr) #context counter(page).display("1")　/　#context counter(page).final().first()
  ])
#set text(font:bodyface,lang:if zh {"zh"} else {"en"},fill:ink,size:12pt)
#set par(justify:true,leading:7pt,spacing:11pt)
#show heading.where(level:1):it=>block(above:0pt,below:23pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {17.2pt} else {16.0pt})[#it.body]]
#show heading.where(level:2):it=>block(above:18pt,below:12pt,sticky:true)[
  #set par(justify:false,leading:4pt)
  #text(font:sans,fill:teal,weight:"bold",size:if zh {13.3pt} else {13.5pt})[#it.body]]
#show strong:it=>text(font:if zh {sans} else {bodyface},weight:"bold",fill:deep,it.body)
#show link:set text(fill:teal)
#show raw:set text(font:("Consolas","DejaVu Sans Mono"),size:0.95em,fill:deep)
#show math.equation.where(block:true):set block(above:22pt,below:22pt,breakable:false)
#show math.equation.where(block:true):set text(size:13.1pt,fill:deep)
#set enum(indent:4pt,body-indent:7pt,spacing:6pt)
#set list(indent:4pt,body-indent:7pt,spacing:6pt)
#let head(t)=block(width:100%,below:10pt)[
  #set par(justify:false,leading:10pt)
  #text(font:if zh {sans} else {bodyface},fill:deep,size:if zh {21pt} else {22.6pt},weight:"bold",t)]
#let deck(t)=block(width:100%,above:14pt,below:15pt)[
  #set par(justify:false,leading:4.5pt)
  #text(font:sans,fill:teal,size:if zh {14.1pt} else {12.25pt},weight:"bold",t)]
#let version(t)=block(width:100%,above:11pt,below:24pt)[
  #text(font:sans,fill:gray,size:9.8pt,t)]
#let numberedeq(n,t)=block(width:100%,breakable:false,above:22pt,below:22pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:11.3pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let graphic(path,caption)=block(above:15pt,below:16pt,width:100%,breakable:false)[
  #image(path,width:100%)
  #v(3pt)
  #set text(size:10.85pt,fill:gray)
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
#let commands(t)=block(width:100%,above:17pt,below:17pt,inset:(x:14pt,y:10pt),fill:pale)[
  #set text(size:15.5pt)
  #set par(justify:false,leading:6.2pt)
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



#sheet(14.3pt,14.5pt,23.5pt)[
#show heading.where(level:1):it=>head(it.body)
= 从时钟涨落到引力做功
#deck[隔离条件究竟能保留多少历史？]

#version[预印本　·　称序守恒定律第 5.5 版补论　·　2026 年 12 月 29 日]

#strong[摘要。] 考虑三个方向都不伸缩的空间。即使物质响应满足爱因斯坦方程，每个方向的信号都无法从无穷远赶来，钟粒子总数也有限且守恒，两个不同的光滑引力历史仍可能在整个晚期区间完全相同。我们构造这样的场，指出缺少的是载流对局部测量的响应。

我们提出并检验三个独立实验。剪切波给出局部作用强度上界。单杆干涉使整条管道的钟速历史可辨。双载荷力计把引力读数化为有绝对零点的做功。在指定的无限量子网络上，我们证明两种最优预测收益之和保持不变，并由同一次实验定量估计源读数的误差。

#strong[范围。] 这些结果给出有条件的静态守恒和三轴变化律。沿管道每单位长度的做功仍可严格为正，故无限空间上的总量可发散。新实验是可证伪的物理提议。普遍适用性没有得到证明。

#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/paper.md")[主论文]　#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/CONTROL.md")[时钟补论]　#link("https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/NETWORK.proofs.md")[证明索引]　#link("https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/network.html")[实验]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 1　先区分三个守恒问题
#strong[隔离。] 我们把外部激励端口置零，并在指定时间窗排除从空间端部进入有限区域的因果路径。装置、控制器和钟都计入系统。允许各处钟速不同，允许同一只钟的速率随时间变化。对于无边界的紧空间，端部检验自动满足。

#strong[可辨识性。] 一个问题是两种制备的全套评分能否通过系统取回。另一个问题是同一组物理方程的两段完整历史在某张截面上会不会汇合。前者涉及量子传输，后者也涉及引力和介质方程。只要其中一个失败，普遍命题就缺少必要的一步。

#strong[能量。] 即使完整收回无量纲的评分，转成焦耳还需要确定读什么源，选择哪一种力计，以及怎样累计各点的读数。这三步各有独立反例。

全文取 $c = ℏ = 1$，度规号差为 $\( - \, + \, + \, + \)$，记 $gamma = 8 pi G$。静态指固定物质标号下各方向长度恒定。没有对时间平移、空间无穷远的平直性或能量守恒作假设。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Unmarked.lean#L51")[Machine.sealed] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L141")[Family.determines] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FiniteClock.lean#L94")[Population.coexist]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 2　两次独立优化
取同一系统的两个制备 $rho \, sigma$。用自伴评分 $b$ 猜测等概率标签 $+ 1 \, - 1$。定义信号、二次损失项和相对于零猜测的收益

#numberedeq("1")[$ ell \( b \) = 1 / 2 \( rho - sigma \) \( b \) \, quad Q \( b \) = 1 / 2 \( rho + sigma \) \( b^2 \) . $]

#numberedeq("2")[$ G \( b \) = 2 ell \( b \) - Q \( b \) \, #h(2em) I = 1 / 2 sup_b G \( b \) . $]

均方误差非负，故 $0 lt.eq I lt.eq 1 \/ 2$。记 $V$ 为尊重实验对称性的评分加法子群。先在其中选择基准，再允许任意修正 $z$。

#numberedeq("3")[$ S_0 = 1 / 2 sup_(b in V) G \( b \) \, quad O_0 = 1 / 2 inf_(b in V) sup_z \[ G \( b + z \) - G \( b \) \] . $]

#statement[#strong[命题 1　分解。] 两项均非负，且 $S_0 + O_0 = I$。给定基准，修正后的评分遍历全空间，故内层上确界等于 $2 I - G \( b \)$。再对基准取下确界即得。无需最优评分存在。]

这一步只是同时刻分解。总量能否跨时刻保持，取决于演化能否取回评分及其平方。全部结论均以所选制备和评分集合为参照。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L43")[Hybrid.sum] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L45")[Hybrid.order] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L77")[Hybrid.amount]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 3　把反作用写进实验
用三个有相同物理单位的算符表示装置、控制器和钟的读数，分别记为 $T_d \, T_c \, T_k$。干涉项 $T_times$ 在合臂时出现。用实验室标准无量纲化，在实际接触态 $omega$ 上测

#numberedeq("4")[$ T = T_d + T_c + T_k + T_times \, #h(2em) m = omega \[ \( X + lambda T + alpha upright(bold(1)) \)^2 \] + R . $]

这里 $X$ 是几何读数，$R gt.eq 0$ 为未放入算符的离差，$lambda \, alpha$ 为可调系数。自伴性使 $m gt.eq 0$。展开平方保留了交叉关联。把算符单独取均值再相加平方，通常会损失信息。

#strong[定义 1　联合称序信息。] 使用两个评分臂 $b \, d$，将式（3）的单臂收益除以二的约定纳入新收益

#numberedeq("5")[$ F_m \( b \, d \) = 1 / 2 \[ 2 ell \( b \) - Q \( b \) - m Q \( d \) \] . $]

对称试验要求 $b in V$ 且 $d = b$。取此时的最优收益为 $S$。在同一组基准上独立优化任意双臂修正的剩余收益，取式（3）的下确界为 $O$。两项由可操作的损失定义。下文给出产生 $T$ 的微观模型。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Controller.lean#L198")[Bench.channel] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Controller.lean#L221")[Bench.gains] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L122")[Family.price] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L129")[Family.measured]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 4　对称试验保留哪些信息
把钟速场的带符号读数记为 $a$。评分可以随这个读数变化。若两个实现的标号互为镜像，要求受限评分取相同算符，即

#numberedeq("6")[$ \| a \| = \| a' \| med arrow.r.double med b \( a \) = b \( a' \) . $]

#statement[#strong[定理 2　代价与镜像。] 记 $S_0 \, O_0$ 为该限制下的单臂收益。联合定义给出]

#numberedeq("7")[$ S = frac(S_0, 1 + m) \, #h(2em) O = O_0 + frac(m S_0, 1 + m) \, #h(2em) S + O = I . $]

#strong[证明。] 受限收益满足

#numberedeq("8")[$ \( 1 + m \) F_m \( b \, b \) = G \( \( 1 + m \) b \) \/ 2 . $]

镜像条件在任意实数伸缩下保持，故可双向换元。全体评分中令第二臂为零即得最优上界 $I$，再应用命题 1 的修正论证。

同一标号上的制备对给出通常的量子收益。不同标号允许用正负单位算符判别，总收益恰为 $1 \/ 2$。因此区分几何可能掩盖量子源的差别。稍后会算出用错通道造成的源误差。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L47")[Hybrid.gain] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L81")[Hybrid.split] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L91")[Hybrid.fibre] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L106")[Hybrid.distinct]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 5　守恒必须通过哪个检验
把末时的可观测量沿演化拉回初时，记为 $U$。若它保持加法、单位、乘法、伴随并且满射，那么自伴评分及其平方都可取回。任一自伴原像需求可用原像与其伴随的平均实现。于是

#numberedeq("9")[$ I \( rho compose U \, sigma compose U \) = I \( rho \, sigma \) . $]

由定理 2，两个时刻的代价、空间伸缩及镜像分类均可不同。对于演化后的制备和可用试验，有

#numberedeq("10")[$ S_t + O_t = S_s + O_s . $]

#strong[正向任务。] 从有限接触的动力学建立无限网络上的满射，再用单杆读数排除引力历史的汇合。两个控制口都要检查，既要排除外加驱动，也要排除从无穷远进入的信号。

#strong[反向检验。] 若两条曾有别的历史在同一截面具有一样的完整状态，任何仅依赖当前状态、对相同状态为零且对两段有别历史严格为正的量都无法守恒。我们会直接给出这样的场。把过去的标签写入状态会改变问题。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L658")[Array.history] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L662")[Array.past] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L118")[Family.inversion] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L114")[Family.weighted]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 6　同一组振幅的三种接线
在联合量子代数中取装置、控制器和钟的振幅 $d \, c \, k$，工作端取 $B = B^(*) = B^(- 1)$。令 $\[ a \] = a^(*) a$，${ a \, b } = a^(*) b + b^(*) a$。尖括号表示在同一接触态上的期望。记

#numberedeq("11")[$ D = chevron.l \[ d \] chevron.r \, quad C = chevron.l \[ c \] chevron.r \, quad K = chevron.l \[ k \] chevron.r \, quad J = chevron.l { c \, B k } chevron.r . $]

钟的独立储备系数取 $u gt.eq 0$。在工作接线和正负对照接线上，要求测得的法向总源及对照读数满足

#numberedeq("12")[$ M = D + C + \( 1 + u \)^2 K + J \, $]

#numberedeq("13")[$ W_plus.minus = D + chevron.l \[ c plus.minus k \] chevron.r + u \( u + 2 \) K . $]

#strong[独立输入。] 固有时间 $h$ 内的转角由半差和外口信号 $e$ 决定。工作方向的符号由频率决定。关闭外口得到

#numberedeq("14")[$ f = \( W_(-) - W_(+) \) \/ 2 = - chevron.l { c \, k } chevron.r . $]

工作读数是 $\[ d \] + \[ c + B k \] + u \( u + 2 \) \[ k \]$ 的期望，因此非负。该模型把引力源同转角联系起来，仍允许二者分别测量。没有从总源的大小直接规定频率上界。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Controller.lean#L104")[Source.expand] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Controller.lean#L109")[Source.measured] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Controller.lean#L114")[Source.contact] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Controller.lean#L302")[Contact.zero\_input]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 7　读出仪不拆散联合源
选择一台有限结果的仪器，在两条臂上用同一组 Kraus 算符 $z_i$。定义

#numberedeq("15")[$ sum_i z_i^(*) z_i = upright(bold(1)) \, #h(2em) sum_i \[ z_i a \] = \[ a \] . $]

#numberedeq("16")[$ T_i = \[ z_i d \] + \[ z_i \( c + B k \) \] + u \( u + 2 \) \[ z_i B k \] . $]

#statement[#strong[命题 3　重组。] 任意实增益 $g_i$ 给出式（4）可用的自伴读数 $T \( g \) = sum_i g_i T_i$。所有增益取一，恢复工作总源算符，其均值为 $M$。]

#strong[证明。] 对第二个平方先合臂再读出，完备性保留全部交叉项。第三个平方使用 $\[ B k \] = \[ k \]$。相加即得。对加权读数测二阶矩，还需保留不同结果算符乘积的顺序。

例如，选择几何标量 $X$ 并用偏移消去平均源，式（4）就能测量联合涨落。即使引力方程只含均值，这个代价仍可能很大。后面的远距离测站会给出无界实例。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L63")[Meter.resolution] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L74")[Meter.coherent] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L206")[Meter.normal] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L210")[Meter.gains]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 8　两条臂提供多少分辨度
控制器单独接通时得分布 $p$，工作钟臂单独接通时得 $q$。直接规定未归一化计数

#numberedeq("17")[$ chevron.l \[ z_i c \] chevron.r = C p_i \, #h(2em) chevron.l \[ z_i B k \] chevron.r = K q_i . $]

若一臂强度为零，允许任一归一化分布代表该臂，避免除以零。定义亲和度和分辨度

#numberedeq("18")[$ A = sum_i sqrt(p_i q_i) \, #h(2em) delta = 1 - A = 1 / 2 sum_i \( sqrt(p_i) - sqrt(q_i) \)^2 . $]

这正是平方 Hellinger 距离的一种归一化。取值在零和一之间，仅在分布相同时为零，并随两组概率连续变化。

#statement[#strong[引理 4　共同后处理。] 用同一随机矩阵 $R$ 汇报结果，则 $delta \( p R \, q R \) lt.eq delta \( p \, q \)$。对每个输出 $j$ 用柯西不等式]

#numberedeq("19")[$ sum_i sqrt(p_i q_i) thin R_(i j) lt.eq sqrt(\( p R \)_j \( q R \)_j) . $]

对输出求和。混合读数只能削弱由分辨度得出的作用强度约束。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L98")[Law.difference] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L110")[Law.zero] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L385")[Law.coarser] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L401")[Law.continuous]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 9　看得见的标记约束频率
设 $L = 2 sqrt(C K)$。工作臂的交叉项受可见度限制

#numberedeq("20")[$ \| J \| lt.eq L A \, #h(2em) \| f \| lt.eq L . $]

#strong[证明。] 对任意两个振幅 $a \, b$，$chevron.l \[ a + t b \] chevron.r$ 作为实参数的二次式非负。由判别式得混合项绝对值不超过两个均方根之积的两倍。逐结果应用并求和给出第一式。对式（14）直接应用得到第二式。

#statement[#strong[定理 5　指针界。] 关闭外口时]

#numberedeq("21")[$ D + \( u + delta \) \| f \| lt.eq M . $]

直接展开下列余项，每一项均非负

#numberedeq("22")[$ M - D - \( u + delta \) \| f \| & = \( sqrt(C) - \( 1 + u \) sqrt(K) \)^2\  & quad + J + L A\  & quad + \( u + delta \) \( L - \| f \| \) . $]

结果允许非对易振幅和任意联合态。若储备与分辨度同时为零，该式仅约束装置直接开销。能否改进系数，需要用实际达到等号的装置来判断。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L149")[Trials.each] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L158")[Trials.visibility] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L164")[Trials.residual] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L176")[Trials.bound]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 10　任意两组分布都能达到等号
给定任意有限分布 $p \, q$。在复欧氏空间中取实非负单位向量 $x_i = sqrt(p_i) \, y_i = sqrt(q_i)$。和向量非零，且内积为亲和度。令

#numberedeq("23")[$ B = 2 P_(x + y) - upright(bold(1)) \, #h(2em) B x = y \, #h(2em) B^2 = upright(bold(1)) \, $]

其中 $P$ 为正交投影。用态 $x$ 和坐标投影读出。取实数 $r \, s$，设

#numberedeq("24")[$ d = s upright(bold(1)) \, quad c = - \( 1 + u \) r upright(bold(1)) \, quad k = r upright(bold(1)) . $]

两个单臂分布正是给定的分布。逐项代入可得

#numberedeq("25")[$ f = 2 \( 1 + u \) r^2 \, #h(2em) J = - 2 \( 1 + u \) r^2 A . $]

于是式（22）的三项同时为零。只需取 $r eq.not 0$，任何更大的系数都被这个装置排除。

#strong[强度含义。] 若外口已经封闭，储备和分辨度都没有下限，可保持 $M = 1$ 而令频率任意大。若还要求给定介质对剪切的反应，这些达到等号的装置未必通过试验。两个模型的强度界因此可以不同。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L262")[Sharp.sends] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L319")[Sharp.reads] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L328")[Sharp.equality] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L364")[Sharp.maximal]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 11　从逐次读数到整段控制
给一条链路固定有限的输出字母表，把两臂概率记成参考时间的连续函数。要求它们在脉冲时刻等于实际读数。定义

#numberedeq("26")[$ eta \( t \) = u + delta \( p \( t \) \, q \( t \) \) \, #h(2em) eta_(*) = min_(t in \[ t_0 \, T \]) eta \( t \) . $]

#strong[推论 6　闭区间检验。] 若 $u > 0$，或两组分布在整个闭区间处处不同，则 $eta_(*) > 0$，而每一时刻的封闭接触满足

#numberedeq("27")[$ \| f_n \| lt.eq \( M_n - D_n \) \/ eta_(*) lt.eq M_n \/ eta_(*) . $]

#strong[证明。] 各概率平方根连续，有限和保持连续。紧致性给出最小值。若最小值为零，两臂分布必在最小点相同且储备为零。再用定理 5。

这一步没有设定一个正数作为每条链路的统一阈值。不同链路可有任意小的正最小值。仅在离散脉冲处检查两组分布是否不同，缺少对聚点的控制。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L124")[Law.positive] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L426")[Log.minimum] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L445")[Log.positive] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L447")[Log.rate]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 12　反例一　分辨度在终点消失
仅用一个量子比特。令 $u = D = e = 0$，工作反射交换两个坐标，记为 $B = sigma_x$。取

#numberedeq("28")[$ t_n = pi / 2 \( 1 - 2^(- n) \) \, quad delta_n = 2^(- n - 1) \, quad Delta t_n = pi delta_n \/ 2 . $]

令 $r_n = sqrt(delta_n \( 2 - delta_n \))$，两臂分布设为

#numberedeq("29")[$ p_n = 1 / 2 \( 1 + r_n \, 1 - r_n \) \, #h(2em) q_n = \( p_(n \, 2) \, p_(n \, 1) \) . $]

坐标按一、二编号。取 $p_n$ 逐项开方作输入，钟振幅为 $k_n = \( 2 delta_n \)^(- 1 \/ 2) upright(bold(1))$，控制器取其负。先算两臂亲和度，再用工作接线

#numberedeq("30")[$ A_n = 1 - delta_n \, #h(2em) M_n = 1 \, #h(2em) f_n = 1 \/ delta_n . $]

概率记录延拓到终点 $T = pi \/ 2$ 时仍连续。具体地，把分布中的分辨度换成 $delta \( t \) = 1 \/ 2 - t \/ pi$。所有脉冲上两臂都可区分，在终点恰好相同。发散的是产生读数所需的振幅和频率。

接触态用于标定脉冲，随序号而变。传输检验针对同一个输入可观测量。这个例子没有构造由同一自由量子态自动产生全部标定态的自治模型。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/BlindClock.lean#L105")[Endpoint.continuous\_ctl] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/BlindClock.lean#L156")[Endpoint.law] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/BlindClock.lean#L161")[Endpoint.present] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/BlindClock.lean#L180")[Endpoint.calibration]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 13　反例一的终点没有量子映射
由式（28）和（30），每个脉冲转过 $pi \/ 2$。忽略不影响共轭作用的相位，门就是坐标交换。将 $P = \| 0 chevron.r chevron.l 0 \|$ 反复拉回

#numberedeq("31")[$ norm(U_(n + 1) P - U_n P) = norm(B P B - P) > 0 . $]

这列读数没有范数极限。任何要求每个输入都有范数极限的终点映射都不存在。外部端口始终为零，故零输入本身不足以保证历史读出。

#graphic("network-pointer.svg")[图 1　左图比较每单位强度的源与半模量。右图在同一横轴上给出强度的二进对数及已用时间比例。]

左图的半模量将由下一节的另一次实验确定。只有当分辨度达到一时，这个饱和族才可能通过相应的因果检验。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/BlindClock.lean#L232")[Endpoint.angle] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/BlindClock.lean#L266")[Endpoint.jump] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/BlindClock.lean#L271")[Endpoint.unsettled] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/BlindClock.lean#L283")[Endpoint.failure]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 14　用反向形变测量隐藏开销
#strong[物理提议 A。] 保持工作反射、量子态和装置不变。在小剪切 $r$ 下使控制振幅变为 $\( 1 + r \) c$，钟振幅变为 $\( 1 - r \) k$。此处的振幅响应是可测的材料定律。没有要求总源或转角在形变中保持不变。

由工作接线逐项展开，得到精确二次式

#numberedeq("32")[$ M \( r \) = M + L_s r + 1 / 2 mu r^2 \, $]

#numberedeq("33")[$ L_s = 2 \[ C - \( 1 + u \)^2 K \] \, quad mu = 2 \[ C + \( 1 + u \)^2 K - J \] . $]

改变钟振幅的符号而不改变其他输入，读出 $M_(upright(r e v))$。反向接线中的合臂平方仍非负，因而

#numberedeq("34")[$ mu = 2 \( M_(upright(r e v)) - D \) gt.eq 0 . $]

不用切换钟的符号也可测得同一数。对任意非零试验剪切

#numberedeq("35")[$ mu = \[ M \( r \) + M \( - r \) - 2 M \( 0 \) \] \/ r^2 . $]

两种实验不一致即可否决振幅模型。即使两个单臂标记完全相同，这种实验仍能探测相消的振幅。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ElasticClock.lean#L46")[Elastic.series] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ElasticClock.lean#L52")[Elastic.reverse] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ElasticClock.lean#L65")[Elastic.positive] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ElasticClock.lean#L87")[Elastic.modulus\_read]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 15　用传播速度约束模量
#strong[物理提议 B。] 在局部标架冻结背景。在零横向偏载 $L_s = 0$ 的样品中，以 $Pi$ 表示同体积上的横向压强积分。要求 $0 < M + Pi$ 及 $Pi lt.eq M$。位移 $xi$ 服从局部动量方程

#numberedeq("36")[$ \( M + Pi \) xi_(t t) = partial_z M' \( partial_z xi \) . $]

#statement[#strong[引理 7　波速。] 正弦试探族 $xi = A cos \( z - v t \)$ 对一切振幅和位置满足该方程，当且仅当]

#numberedeq("37")[$ \( M + Pi \) v^2 = mu . $]

#strong[证明。] 两边分别等于同一余弦乘以 $- A \( M + Pi \) v^2$ 和 $- A mu$。取单位振幅和零相位得必要性。反向代入即得充分性。

式（34）保证存在实速度的试探解。要求全部这些模式的速度不超过光速，恰好等价于

#numberedeq("38")[$ mu lt.eq M + Pi lt.eq 2 M . $]

这里限速针对所列局部方程的无色散模式。若介质有其他自由度或色散，就需要另行检验。外口封闭本身没有指定这样的方程。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ElasticClock.lean#L78")[Elastic.stress] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ElasticClock.lean#L139")[Elastic.dispersion] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ElasticClock.lean#L151")[Elastic.exists\_mode] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ElasticClock.lean#L156")[Elastic.cone]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 16　无须指针的局部作用强度界
#statement[#strong[定理 8　剪切界。] 在提议 A、B 和因果波速检验下，若外口封闭且 $u gt.eq 0$，则]

#numberedeq("39")[$ D \/ 2 + \( 1 + u \) \| f \| lt.eq M . $]

#strong[证明。] 源与模量的组合恰好消去干涉项。由式（20）及算术几何平均不等式

#numberedeq("40")[$ M + mu \/ 2 = D + 2 C + 2 \( 1 + u \)^2 K gt.eq D + 2 \( 1 + u \) \| f \| . $]

由式（38）左边至多为 $2 M$。所得上界在储备为零、没有指针记录时仍非退化。

#strong[最优性。] 对每个 $u$，取量子比特 $B = sigma_x$ 和第一个基态。设 $d = 0 \, k = upright(bold(1)) \, c = - \( 1 + u \) upright(bold(1))$。此时 $J = L_s = 0$，且

#numberedeq("41")[$ M = 2 \( 1 + u \)^2 \, #h(2em) f = 2 \( 1 + u \) \, #h(2em) mu = 2 M . $]

令 $Pi = M$，波速恰为一，达到等号。任何更大的频率系数都会排除这个合格样品。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ElasticClock.lean#L179")[Elastic.certificate] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ElasticClock.lean#L183")[Elastic.local\_rate] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrainClosure.lean#L45")[Edge.sharp] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrainClosure.lean#L57")[Edge.necessary]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 17　反例在哪一项失效
回到反例一。相消使平均源保持为一，反向形变却暴露出两个大振幅。由式（30）和（33），

#numberedeq("42")[$ mu_n \/ 2 = \( 2 - delta_n \) \| f_n \| = 2 \/ delta_n - 1 > 1 . $]

因此即使取允许的最大横向压强，这列接触仍无法通过波速检验。这是可以逐次直接测到的失败。

#strong[两种充分条件。] 有指针记录时可用式（27）。有剪切响应时可用式（39）。若两者都能测得，可取两个上界中较小者。只要共同物质方程实现了式（39）中的 $M$，就能把几何读数转成固有作用界。

在单位半径的圆柱模型中，场方程还会迫使 $L_s = 0$。其余力学性质仍来自材料试验。将式（39）乘上时钟换算因子，才能控制参考钟上的转角。该因子在空间无穷远处可能没有共同上界。

下一步找出一次局部观测真正需要控制的有限区域。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrainClosure.lean#L67")[Edge.failure] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StressField.lean#L74")[Response.equivalence] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StressField.lean#L134")[Medium.control] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Unmarked.lean#L108")[Machine.strength]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 18　空间限制来自哪一段因果路径
让站点和链路各自用自然数编号。链路 $e$ 可连接任意有限组站点 $F_e$。每个站点只接触有限多条链路，给每条链路一个正延迟 $d_e$。不要求度数、支撑直径或局部作用强度有全局一致上界。

#strong[回溯。] 从站点 $v$ 和非负剩余时间 $r$ 开始。若两个站点同属一条链路且延迟可以支付，允许一步

#numberedeq("43")[$ \( v \, r \) arrow.r \( w \, r - d_e \) \, quad v \, w in F_e \, quad d_e lt.eq r . $]

记所有从有限集 $S$ 出发、在预算 $r$ 内可达的站点为 $B \( S \, r \)$，包括零步。允许折返、重访和停留。

#strong[定义 2　因果覆盖。] 每次回溯在有限步后停止。等价地，给定任一起点，不存在延迟总和有限的无限链。这里先检验可能的信号路径。以后用光锥和测杆推出此性质。

这与交换发生多少次不同。同一站点允许任意多次持续时间很短的局部接触。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L42")[Layout.earlier] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L54")[Layout.Reach] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L82")[Layout.ball] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L46")[Layout.covered]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 19　可达区域有限的充要条件
#statement[#strong[定理 9　空间判据。] 在上述局部有限的网络中，因果覆盖等价于]

#numberedeq("44")[$ forall v \, med r gt.eq 0 \, #h(2em) B \( { v } \, r \) med upright("finite") . $]

#strong[正向。] 将式（43）的后继视为更小的状态。不存在无限下降链，故可用良基归纳。每个状态只有有限多个直接后继。其可达集包含于起点和各后继可达集之并。后继的可达集由归纳假设有限，有限并仍有限。再对起点取有限并。

#strong[反向。] 若存在无限链，所有经过的站点都在同一个有限球中。球中站点接触的链路集也有限，故沿链使用的延迟有正下界 $d$。走完 $n$ 步后的剩余时间满足

#numberedeq("45")[$ 0 lt.eq r_n lt.eq r_0 - n d . $]

取足够大的步数即矛盾。证明只在已经定位的有限球内取最小延迟。先在全空间取最小值会丢掉许多引力红移模型。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L48")[Layout.wellFounded] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L98")[Layout.finite\_from] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L124")[Layout.delay\_floor] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L160")[Layout.coverage\_iff]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 20　由延迟构造一个标量检验
#statement[#strong[定理 10　标量形式。] 因果覆盖也等价于存在站点函数 $b$ 满足]

#numberedeq("46")[$ \# { v : b \( v \) lt.eq r } < oo \, #h(2em) \| b \( w \) - b \( v \) \| lt.eq d_e quad \( v \, w in F_e \) . $]

#strong[构造。] 将延迟用一个固定时间单位表示。对到达 $z$ 的全部起点及预算取

#numberedeq("47")[$ b \( z \) = inf { v + t : z in B \( { v } \, t \) \, med t gt.eq 0 } . $]

以自身为起点保证集合非空。所有费用非负。任一路径续接一步，费用增加至多该步延迟。取下确界再交换端点，得到式（46）的第二项。

若 $b \( z \) lt.eq r < N$ 且 $N$ 为自然数，可选费用严格小于 $N$ 的路径。其起点和预算都小于 $N$。定理 9 给出有限性。不必有最便宜的路径。

反过来，有界预算的路径只能经过某个次水平集。由式（46）和定理 9 得因果覆盖。编号参与构造，不参与最后的等价判据。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L185")[Layout.available] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L195")[Layout.bound] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L204")[Layout.edge] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L212")[Layout.witnessed]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 21　越来越快的时钟有两种结果
取半直线上连接相邻正整数的链路。第 $j$ 条链路的延迟为 $d_j$。若从第一站向外走，到达第 $n + 1$ 站需要支付

#numberedeq("48")[$ b \( n + 1 \) = sum_(j = 1)^n d_j . $]

延迟和发散时该函数满足式（46）。收敛时直接向外走即可产生一条有限预算的无限链。两种情形下，单次延迟都能趋于零。这个例子说明判据为什么要沿路径累计。

#graphic("network-transit.svg")[图 2　左图取调和与几何延迟，横轴为截断指标的二进对数。右图取中心斜率为零的三种介质，横轴为钟速的自然对数。]

右图是后面由场方程得到的连续版本。一个有限的光程端点只说明该排除机制失效。若所有门都静止，仍然可以取回历史。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L169")[Layout.test] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L160")[Layout.coverage\_iff] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MaterialLaw.lean#L156")[Timeline.threshold]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 22　无限多接触如何同时进行
对每个站点集 $S$ 给一个局部代数 $cal(A) \( S \)$。集合包含关系对应代数包含，不交区域的元素对易，有限支撑的探针在全体 $C^(*)$ 代数中范数稠密。观察量可为非局部极限。

参考钟把时间分为可数步。每一步允许可数多条链路同时工作，但实际支撑 $D_(i e)$ 在该步两两不交。下一步可以换组。设

#numberedeq("49")[$ D_(i e) subset F_e \, #h(2em) B_(i e) in cal(A) \( D_(i e) \) \, #h(2em) B_(i e)^2 = upright(bold(1)) . $]

把自由标量相位略去，每次由实际接触产生的门具有形式

#numberedeq("50")[$ R = cos theta thin upright(bold(1)) - i sin theta thin B \, #h(2em) U x = R^(*) x R . $]

取带符号转角 $theta = f h$。同一步的不交性保证各门对易。未接触探针支撑的门固定探针。门及其逆都保持包含该门支撑的每个局部代数。

这里尚未给无限多个门的乘积下定义。所有估计先在有限列表上进行。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L220")[Network.Local] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L339")[Network.Array] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L371")[Array.physical] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L395")[Array.swap]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 23　逆向传播也有同样的时延
#strong[物理提议 C。] 仅当本步时长 $Delta_i$ 至少为 $d_e$ 时，链路 $e$ 的作用才可把原属某区域的可观测量带出该区域。这可以通过局部可达性试验检查。短接触仍能在单站内转动状态。

#statement[#strong[引理 11　逆门。] 对式（50）的门，设 $c = 2 cos theta$，则]

#numberedeq("51")[$ U^(- 1) x = U^2 x - \( c^2 - 1 \) \( U x - x \) . $]

#strong[证明。] 由 $R + R^(*) = c upright(bold(1))$ 得 $R^2 = c R - upright(bold(1))$。在 $U^2 x$ 中替换两侧的平方，用酉性整理，即得式（51）。因此任何在正向门下不变的线性子空间，在逆向门下也不变。

提议 C 对逆门随即成立。证明利用了反射的二次关系。一般无限维等距嵌入可能没有逆映射，不能从范数守恒直接作此推论。

对整个有限网络求逆时，同时颠倒时间步序和每层列表次序。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/CausalClock.lean#L329")[Cone.back] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L241")[Local.restore] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L390")[Array.brief] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L500")[Array.reverse]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 24　同一层内不会连续越过两条链路
#statement[#strong[引理 12　单层截断。] 设探针位于 $B \( S \, r \)$。在第 $i$ 步选取包含所有接触此球的链路的有限列表，每条至多一次，顺序任意。所得探针相同，而且]

#numberedeq("52")[$ U_i cal(A) \( B \( S \, r \) \) subset cal(A) \( B \( S \, r + Delta_i \) \) . $]

#strong[证明。] 把实际支撑与原球不交的门移到最先作用的位置，它们固定输入，故可以删除。余下的门中，能扩大支撑的必须满足时延条件。每个这类门的支撑都有一点在原球内，整个支撑都位于扩大后的球内。

短接触保持扩大后的球代数。长接触的支撑已包含于其中。由此得到包含关系。同一层不交使新增的站点不能在该层继续传信。对所有保留门使用对易性得到列表无关性。

注意链路的允许支撑可以重叠，要求不交的是同一时刻真正工作的部分。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L267")[Layer.sweep] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L301")[Layer.switch] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L311")[Layer.scan] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L464")[Layer.pass]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 25　从隔离得到局部有限区域
在给定参考时间窗内令 $T$ 为总时长上界，所有步长非负。要求网络具备因果覆盖，全部外口关闭。第一项检验从空间端部进入的可能性，第二项检验局部驱动。

#statement[#strong[定理 13　双向精确截断。] 对任一有限支撑 $S$，取]

#numberedeq("53")[$ K \( S \, T \) = { e : F_e ∩ B \( S \, T \) eq.not ∅ } . $]

这是有限集。在每个时间步保留其中全部链路后，添加其他链路或重排该步都不会改变局部探针的正向和逆向结果。结论对任意有限步数同时成立。

#strong[证明。] 定理 9 和局部有限性给出有限集。沿列表逐步用引理 12，累计时长至多为 $T$。对逆向使用引理 11，逆序不改变总时长。截断可以依赖区域和时间窗，不依赖于将要达到的步数。

这一步不要求全空间的作用强度可求和。只要信号无法在时间窗中穿越无限区域，任意局部实验就只使用有限多条链路。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L367")[Array.isolated] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L510")[Array.two\_scans] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L497")[Array.finite\_near] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L625")[Array.stable\_cut]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 26　参考钟上的局部强度
设每条链路有独立的指针检验或剪切检验。固有时长 $h_(i e) = N_(i e) Delta_i$，其中 $N_(i e) > 0$。要求接触处的法向源和钟速分别不超过该链路的连续包络 $M_e \( t \) \, N_e \( t \)$。稍后从圆柱场和单元体积给出这些包络。

#statement[#strong[定理 14　局部界。] 用 $p \( g \) = max \( 1 \, max_t g \( t \) \)$。指针侧取式（26）的最小值作 $a_e$，剪切侧取 $1 + u$。在隔离条件下]

#numberedeq("54")[$ C_e = frac(p \( M_e \) p \( N_e \), a_e) \, #h(2em) max \( \| f_(i e) \| \, N_(i e) \| f_(i e) \| \) lt.eq C_e . $]

#strong[证明。] 端口为零，故式（27）或（39）适用。紧时间窗给出有限峰值。对式（53）的有限链路集再取最大值，与一取大，即得对任意步数都有效的正上界。

这条结论没有控制远处全部链路，也没有把平均强度当作局部源算符的范数。它控制的是实际转角除以相应钟的时长。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ElasticClock.lean#L221")[Certificate.rate] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L525")[Array.cap] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L534")[Array.ceiling] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L581")[Array.strength]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 27　无限步积累为何有极限
对一条链路，式（50）及 $\| sin y \| lt.eq \| y \|$ 给出

#numberedeq("55")[$ norm(U_(i e) x - x) lt.eq 2 C_e Delta_i norm(x) . $]

可直接写成转子和探针的交换子，其中标量余弦部分抵消。共轭保持范数，故同层有限列表的误差用逐项三角不等式相加。逆门也有同一估计。

固定有限截断 $K$，以 $U_(K \, n)$ 表示前 $n$ 步的拉回。对 $m gt.eq n$，正逆两个方向都满足

#numberedeq("56")[$ norm(U_(K \, m)^(plus.minus 1) x - U_(K \, n)^(plus.minus 1) x) lt.eq 2 norm(x) sum_(e in K) C_e sum_(i = n)^(m - 1) Delta_i . $]

#strong[证明。] 每次只添加一层。在公共乘积左边添加时用输入的范数不变性，在右边添加时消去共同等距作用。再对时间求和。末项为有界单调时间戳之差，一致趋于零。

定理 13 因此把任何局部探针的无限时间步极限化为有限截断上的完备性问题。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L546")[Array.jump] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L556")[Array.single] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L570")[Array.regular\_cut] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L633")[Array.direct]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 28　极限仍然可逆
令 $U_n$ 同时保留前 $n$ 个时间步和前 $n$ 条链路。由定理 13，任一有限支撑探针的正逆序列最终与一个固定空间截断完全相同。式（56）说明它们都是柯西列。

对任一全局可观测量 $x$，选局部近似 $y$。正向有

#numberedeq("57")[$ norm(U_n x - U_m x) lt.eq 2 norm(x - y) + norm(U_n y - U_m y) . $]

逆向完全相同。由稠密性和完备性得到两个逐点范数极限 $U \, V$。代数运算连续，故极限保留单位、乘法和伴随。最后

#numberedeq("58")[$ norm(U V x - x) lt.eq norm(\( U - U_n \) V x) + norm(V x - U_n^(- 1) x) . $]

两项都趋零。交换两方向得 $V U = 1$。这里的逆性从两个极限推出，没有预设历史可辨。

#statement[#strong[定理 15　量子历史。] 在定理 14 的模型内，极限是自同构。两种初始态若在极限后所有读数相同，则初始所有读数相同。式（9）和（10）成立。]

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L625")[Array.stable\_cut] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L640")[Array.reversed] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L649")[Array.bijective] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L658")[Array.history]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 29　任意穷尽和两种取极限次序
设第 $j$ 次近似每层使用一个无重复有限列表。对任一指定的有限链路集，要求从某次近似起每层都包含它。时间截断 $n_j$ 独立趋于无穷。列表无需嵌套。

#statement[#strong[定理 16　共同极限。] 这些近似的正逆作用对每个可观测量都收敛至定理 15 的结果。对于矩形截断，先扩大空间或先增加时间步数给出]

#numberedeq("59")[$ lim_m lim_n U_(m \, n)^(plus.minus 1) x = lim_n lim_m U_(m \, n)^(plus.minus 1) x = U^(plus.minus 1) x . $]

#strong[证明。] 固定局部探针。任意穷尽最终包含式（53），故由精确截断与式（56）得到共同极限。固定时间截断后，空间方向最终恒定。固定空间截断时，时间方向有式（56）。再用同一精确截断并以式（57）延拓到全空间。

这里收敛逐探针成立。跟随站号不断变化的探针没有被固定。总做功随空间区域扩大的极限也属于另一个问题。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L676")[Array.locality] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L704")[Array.simultaneous] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L792")[Array.interchange] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L712")[Array.conservation]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 30　历史可辨不等于一次就猜中
#strong[操作解释。] 历史可辨在本文中指两种初始制备的全部期望值能否由末态期望值区分。若一项初始评分有差异，把该评分通过逆映射送到末时，差异保持原值。反之末时全部期望一致，任何先前允许的读数也相同。

对范数不超过一的评分，取回误差若小于 $epsilon.alt$，两态期望差的误差至多为 $2 epsilon.alt$。因为每个归一化正泛函的范数为一。因此即使逆像仅由有限支撑逼近，也可用足够精细的实验保留一个严格非零的差异。

#strong[限制。] 非正交量子态不能保证一次测量就分清。取回一个可观测量也不会把未知量子态复制给多个观察者。我们对同一输入的实验统计作比较。

以上推导固定了门的整段协议。如果两个制备改变了引力场，使协议本身不同，就不能直接把两个不同的拉回代入式（9）。还须识别所处的场分支。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L662")[Array.past] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L676")[Array.locality] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L141")[Family.determines]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 31　把假设还给实验
定理 14 有三个看似抽象的输入。下一部分让同一批钟同时决定光锥、法向源和测站的局部时长，逐项检验它们。

#strong[端部。] 先用度规检验径向信号能否从无穷远进入正时间区间。再由实际可达区域和链路上限速的信号构造式（46）的标量。这里没有把有限球写入物理隔离的定义。

#strong[装置。] 由形变导数给出三个方向的应力。用爱因斯坦方程约束它们。剪切波的速度检验与同一接触的二阶形变相联系。正的读出分辨度将不再是必要输入。

#strong[时钟。] 在每一步的空间区间与时间区间内实际取样。只需固定链路上的局部峰值。整个空间既可有无限体积，也可有无界钟速。

这些实验要求具体的材料动力学。下述“由隔离推出”始终在明示的方程类内量化。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Unmarked.lean#L51")[Machine.sealed] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Unmarked.lean#L53")[Machine.law] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Unmarked.lean#L61")[Machine.bound] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Unmarked.lean#L118")[Machine.history]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 32　允许钟速变化的静态空间
单位二球与一条径向半直线的乘积有度规

#numberedeq("60")[$ d s^2 = - N \( t \, x \)^2 d t^2 + d x^2 + d Omega^2 \, #h(2em) x gt.eq 0 . $]

取 $gamma = 1 \, med Lambda = 0$。令 $N \( t \, 0 \) = 1$，故原点记录参考时间。先要求 $s \( t \) = N_x \( t \, 0 \) gt.eq 0$ 连续。原点是给出径向初值的测杆，稍后另造没有空间边界的整线解。

#statement[#strong[引理 17　曲率。] 在法向、径向及两个切向构成的正交单位标架中，爱因斯坦张量及空间曲率读数为]

#numberedeq("61")[$ G_(hat(a) hat(b)) = "diag" \( 1 \, - 1 \, N_(x x) \/ N \, N_(x x) \/ N \) \, $]

#numberedeq("62")[$ H = 0 \, #h(2em) J_(upright(g e o m)) = "diag" \( 1 \, 0 \, 0 \) . $]

#strong[证明。] 时间与径向部分的二维标量曲率为 $- 2 N_(x x) \/ N$，球面为 $2$。在直积的两个分块内分别用二维里奇张量等于半标量曲率乘度规，再减去四维迹项。钟速的时间导数在收缩前后相消。

经典曲率公式适用于光滑场。对仅连续的时间参数，后文只主张逐截面的径向等式。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockMaterial.lean#L87")[Material.curvature] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockMaterial.lean#L96")[Material.reduction] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockMaterial.lean#L135")[Profile.equivalent]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 33　由同一联合源产生各向应力
固定接触处的钟速，设 $P = N^(- q)$，其中 $q$ 是待检验的材料参数。体积为 $V > 0$。取径向及两切向的虚对数应变方向 $\( a \, b \, c \)$，将提议 A 扩展为下述试验

#numberedeq("63")[$ W \( tau \) = e^(\[ a - P \( b + c \) \] tau) / V thin M \( \( b - c \) tau \) . $]

其中 $M \( r \)$ 来自式（32）。乘子可由振幅同时乘以正平方根实现。应力定义为负的一阶变分，得到

#numberedeq("64")[$ - W' \( 0 \) = rho \[ - a + P \( b + c \) \] - \( b - c \) L_s \/ V \, #h(2em) rho = M \/ V . $]

对三个单位方向逐一代入，假定没有额外动量通量和非对角应力，得到

#numberedeq("65")[$ T_(hat(a) hat(b)) = "diag" \( rho \, - rho \, P rho - L_s \/ V \, P rho + L_s \/ V \) . $]

这是一条新的本构提议。它同时约束法向源、径向张力、切向压强和剪切响应。两切向压强差可直接检验控制器与钟振幅是否平衡。尚未规定两者相等。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrainClosure.lean#L84")[Elastic.full] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StressField.lean#L27")[Response.general] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StressField.lean#L60")[Response.difference] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockMaterial.lean#L53")[Sample.variation]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 34　场方程推出振幅平衡
#statement[#strong[定理 18　耦合方程化简。] 对正钟速和正体积，式（61）与式（65）的逐分量相等，等价于]

#numberedeq("66")[$ M = V \, #h(2em) C = \( 1 + u \)^2 K \, #h(2em) N_(x x) = N^(1 - q) . $]

#strong[证明。] 法向分量给出第一式。两切向分量之差为 $2 L_s \/ V$，由式（33）得第二式。切向平均给出第三式。径向张力和其余分量已自动满足。反代即得充分性。

当 $N gt.eq 1 \, med q gt.eq 0$ 时，$0 < P lt.eq 1$。于是横向压强积分 $Pi = P V$ 自动满足提议 B 的正惯性和压强界。再检验因果波速，便由定理 8 推出

#numberedeq("67")[$ D \/ 2 + \( 1 + u \) \| f \| lt.eq V . $]

同一个源经由法向应力决定质量，经由应力差决定平衡，经由二阶形变约束速率。三个作用独立可检。式（66）没有假定指针可以读出，也没有使用场能守恒。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StressField.lean#L65")[Response.balance] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StressField.lean#L74")[Response.equivalence] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StressField.lean#L127")[Medium.realizes] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StressField.lean#L134")[Medium.control]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 35　径向解在整条半直线上存在
#statement[#strong[定理 19　存在与唯一性。] 若 $q gt.eq 0$，给定任意中心斜率 $s gt.eq 0$，式（66）在整条半直线上有唯一正钟速剖面。令 $v = N_x$。先解截去奇点的系统]

#numberedeq("68")[$ N' = v \, #h(2em) v' = max \( 1 \, N \)^(1 - q) \, #h(2em) \( N \( 0 \) \, v \( 0 \) \) = \( 1 \, s \) . $]

右端在上半区的第二分量导数为 $\( 1 - q \) N^(- q)$，在下半区为常数函数的导数。采用最大范数，整个平面上的利普希茨常数可取

#numberedeq("69")[$ L_q = max \( 1 \, \| 1 - q \| \) . $]

#strong[证明。] 利普希茨向量场至多线性增长。在任一有界区间先截断到足够大的方盒，解局部初值问题。格朗沃尔估计保证解达不到截断边界。在重叠区使用唯一性拼接，得到全局解。

加速度为正，初速度非负，故 $N gt.eq 1$。于是式（68）就是原方程。任何正解也因凸性而留在这个区域，故唯一。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PlaneFlow.lean#L121")[Plane.globalPath] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/RadialFlow.lean#L52")[Radial.lipschitz] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/RadialFlow.lean#L67")[Radial.solve] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/RadialFlow.lean#L116")[Profile.unique]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 36　时变边界读数与固定测站
对两个中心斜率 $s \, r$ 生成的剖面，比较式（68）的两个解。格朗沃尔估计给出

#numberedeq("70")[$ norm(\( N_s \, v_s \) \( x \) - \( N_r \, v_r \) \( x \))_oo lt.eq \| s - r \| e^(L_q x) . $]

因此连续的 $s \( t \)$ 对每个固定测站产生连续钟速。选择一段时变边界读数，例如 $s \( t \) = t^2$，就能在相同空间标尺下得到变化的钟速剖面。

#strong[时长取样。] 连续记录的固有时间满足

#numberedeq("71")[$ integral_(t_i)^(t_(i + 1)) N \( t \, x \) thin d t = N \( t_(*) \, x \) \( t_(i + 1) - t_i \) $]

其中 $t_(*)$ 在本步时间窗内。这是积分中值定理，零时长时也成立。因而把实际累计时长写成一步内取样的钟速乘参考时长，有独立的实现方式。

给定中心斜率才有以上唯一性。若让它自由变化，式（66）未提供其演化方程。半直线问题也尚未排除通过原点输入信号。讨论完整隔离时将改用无端点模型。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/RadialFlow.lean#L107")[Profile.comparison] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/RadialFlow.lean#L128")[Timeline.exists\_all] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/RadialFlow.lean#L200")[Material.integrated] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/RadialFlow.lean#L206")[Material.changing]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 37　临界指数以上的钟速增长
设 $q gt.eq 2$。在任一紧时间窗，用 $S$ 表示中心斜率上界。由凸性、式（66）及 $N gt.eq 1$ 得

#numberedeq("72")[$ N N_(x x) lt.eq 1 \, #h(2em) 0 lt.eq N_x lt.eq S + x \, #h(2em) N lt.eq 1 + x N_x . $]

乘以 $2 N_x \/ N$ 并积分第一项。用其余两项估计对数

#numberedeq("73")[$ N_x^2 lt.eq S^2 + 2 log N \, #h(2em) log N lt.eq S + 2 log \( 1 + x \) . $]

例如先以 $\( 1 + S \) \( 1 + x \)^2$ 控制钟速，再用 $log \( 1 + S \) lt.eq S$。令 $A = S^2 + 2 S + 4$。把平方根用一次函数从上方估计，得到

#numberedeq("74")[$ N \( t \, x \) lt.eq A \( 1 + x \) \[ 1 + log \( 1 + x \) \] . $]

这个上界在整个时间窗上成立。其倒数积分仍发散，临界指数也被包括在内。选择保守的常数可以用同一标量控制所有时变剖面，无需推测精确渐近级数。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LapseBounds.lean#L89")[Profile.weak] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LapseBounds.lean#L144")[Profile.slow] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LapseBounds.lean#L128")[Profile.logarithm] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LapseBounds.lean#L158")[Profile.moderate]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 38　临界指数以下的下界
设 $q < 2$，记 $beta = \( 2 - q \) \/ 2 > 0$，$B = 5 + 2 beta$。式（66）给出 $N N_(x x) gt.eq 1$。若 $N \( 1 \) lt.eq 2$，单位区间上加速度至少为一半。否则凸性给出更大的末速度。于是

#numberedeq("75")[$ N_x gt.eq 1 / 2 \, quad N \( x \) gt.eq x \/ 2 #h(2em) \( x gt.eq 1 \) . $]

比较两个函数的导数及初值，得到

#numberedeq("76")[$ N^(2 beta) lt.eq 1 + beta N_x^2 \, #h(2em) N^beta lt.eq B N_x quad \( x gt.eq 1 \) . $]

第二式用 $1 lt.eq 4 N_x^2$ 和 $4 + beta lt.eq B^2$。在 $x \/ 2$ 处用式（75），再由凸性在后半段沿切线估计

#numberedeq("77")[$ N \( x \) gt.eq frac(x, 2 B) \( x \/ 4 \)^beta \, #h(2em) x gt.eq 2 . $]

#strong[推论 20　剖面存在域。] 若 $q < 0$ 则 $beta > 1$，而 $\( N^(1 - beta) \)' lt.eq - \( beta - 1 \) \/ B$。正量将在有限距离内降到零，矛盾。结合定理 19，全局正剖面存在当且仅当 $q gt.eq 0$。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LapseBounds.lean#L189")[Profile.attained] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LapseBounds.lean#L208")[Profile.boot] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LapseBounds.lean#L223")[Profile.accelerating] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LapseBounds.lean#L240")[Profile.steep]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 39　径向物理隔离有精确阈值
沿来路向外回溯，以半径为参数，令 $t = tau \( x \)$。检查所有满足

#numberedeq("78")[$ tau' lt.eq 0 \, #h(2em) N \( tau \( x \) \, x \)^2 tau' ""^2 gt.eq 1 . $]

#statement[#strong[定理 21　阈值。] 对全局耦合剖面，每一条这样的无穷来路都到达参考初始面或更早，当且仅当 $q gt.eq 2$。]

#strong[充分性。] 假设一直为正。在由零和起始读数确定的紧时间窗上，用式（74）定义

#numberedeq("79")[$ b \( x \) = A^(- 1) log \[ 1 + log \( 1 + x \) \] . $]

沿曲线有 $- tau' gt.eq b'$。右端的原函数无界，矛盾。

#strong[必要性。] 对较小指数取

#numberedeq("80")[$ tau \( x \) = frac(4 B, beta) \( x \/ 4 \)^(- beta) \, #h(2em) x gt.eq 2 . $]

由式（77），$N \| tau' \| gt.eq 2$。这是一条严格类时的来路，在每个有限半径处时间均为正，向外趋零，始终错过初始面。

该判据直接检验径向图。对于任意横向运动的路径，下面另用钟速上界控制其径向投影。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MaterialLaw.lean#L97")[Timeline.complete] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MaterialLaw.lean#L134")[Timeline.entry] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MaterialLaw.lean#L149")[Timeline.escape] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MaterialLaw.lean#L159")[Timeline.gravitational]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 40　用光锥证明链路延迟
沿满足度规因果条件的参数曲线，角运动只能减少可用径向速度。在式（74）的时间窗，径向函数 $x \( t \)$ 满足

#numberedeq("81")[$ \| dot(x) \| lt.eq N \( t \, x \) \, #h(2em) lr(|frac(d, d t) b \( x \( t \) \)|) lt.eq 1 . $]

因此任一正向或反向穿过区间 $\[ l_e \, r_e \]$ 的因果段，耗时至少为

#numberedeq("82")[$ d_e = b \( r_e \) - b \( l_e \) > 0 . $]

假定链路能扩张支撑的每次接触都伴有这样的传播段。提议 C 由式（81）和中值定理推出。只有实际需要过区间的接触才受这个检验。

#strong[站点条件。] 第 $j$ 根测杆位于 $x_j$，要求 $x_j arrow.r oo$。每条链路的全部站点都在相应区间内。于是 $b \( x_j \)$ 满足式（46）的跳跃界和有限次水平集条件。定理 10 给出因果覆盖。

这一步允许折返路径和跨越多个站点的链路。若允许在有限区域堆积无限多个站点，就失去有限次水平集的理由。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockRouting.lean#L38")[Timeline.rate] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockRouting.lean#L62")[Timeline.project] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockRouting.lean#L109")[Wiring.measured] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockRouting.lean#L126")[Wiring.use]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 41　由物理隔离得到量子历史
#statement[#strong[定理 22　封闭接触网络。] 取式（60）、（63）、（65）所定介质及局部波动方程，要求波速因果。按第 22 至 24 节的局部代数和并行规则铺设测杆，采用第 40 节的传播检验。各链路的体积固定，接触样品与同地同刻的介质样品一致，钟速在本步的时空区间内取样。]

若关闭全部外口且通过径向隔离检验，则任意局部观测只涉及有限个相关链路，其固有强度和参考钟强度同时有界。任意穷尽得到相同的可逆读出。完整量子历史可辨，称序和守恒。

#strong[证明。] 定理 21 先推出 $q gt.eq 2$，由式（74）对每条链路取右端点处的钟速包络。定理 18 给出固定源与剪切界。式（82）给出延迟并保证因果覆盖。依次应用定理 13 至 16。

定理针对每个已经实现的场与协议。它没有断言同一瞬时钟速决定全部历史。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Unmarked.lean#L101")[Machine.exponent] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Unmarked.lean#L108")[Machine.strength] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Unmarked.lean#L118")[Machine.history] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Unmarked.lean#L125")[Machine.past]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 42　两种中心梯度的解析读数
在 $q = 4$ 时，给定中心斜率 $s gt.eq 0$，方程可直接解出

#numberedeq("83")[$ N_s \( x \)^2 = 1 + 2 s x + \( 1 + s^2 \) x^2 \, #h(2em) P_s = N_s^(- 4) . $]

代入得到 $N_s N'_s = s + \( 1 + s^2 \) x$。再求一次导数并消去一阶项，得到 $N''_s = N_s^(- 3)$。由定理 19 唯一。这也给出一族时变例子，只需代入光滑的 $s \( t \)$。

#graphic("network-material.svg")[图 3　实线取零中心梯度，虚线取单位梯度。钟速随梯度增大而增加，切向压强下降。]

下一例选零梯度并显式配置每个站的联合读数。末时刻有无限多步累积，且在任一步都有无限多个远处接触。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/RadialFlow.lean#L128")[Timeline.exists\_all] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/RadialFlow.lean#L225")[Material.invariant] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TubeExperiment.lean#L56")[Tube.dynamics]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 43　三个可积的光程
回看图 2。中心斜率为零时，令 $z = log N$。沿同一时间剖面计算从中心到该钟速水平的径向光程 $d = integral_0^x N^(- 1) d u$，有

#numberedeq("84")[$ q = 0 & : quad N = cosh x \, quad d = arccos \( e^(- z) \) \,\ q = 2 & : quad N_x^2 = 2 z \, quad d = sqrt(2 z) \,\ q = 4 & : quad N^2 = 1 + x^2 \, quad d = "arcosh" \( e^z \) . $]

第一行对双曲余弦的倒数积分。第二行由 $N_(x x) = 1 \/ N$ 积分得出。第三行的原函数为

#numberedeq("85")[$ b_4 \( x \) = log \( x + sqrt(1 + x^2) \) = "arsinh" x . $]

第一行的光程趋于 $pi \/ 2$，另两行趋于无穷。式（84）只给出定理 21 的三个解析核对。对于时变剖面，信号会经历不同切片，必须改用在整个时间窗统一成立的式（74）。

#strong[验证边界。] Lean 证明一般阈值和式（85）的导数。图中三条曲线的初等闭式在这里直接积分得到。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LapseBounds.lean#L144")[Profile.slow] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MaterialLaw.lean#L156")[Timeline.threshold] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/CausalCylinder.lean#L49")[Cylinder.slope] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/CausalCylinder.lean#L71")[Cylinder.both]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 44　独立检验四维场方程
在坐标 $\( t \, x \, theta \, phi.alt \)$ 用

#numberedeq("86")[$ g = "diag" \( - N \( t \, x \)^2 \, 1 \, 1 \, sin^2 theta \) . $]

#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/network_cases.py")[独立程序]对所有四个坐标求导，按定义重建全部联络系数和里奇张量。时间及径向部分的非零联络包括

#numberedeq("87")[$ Gamma_(t t)^t = N_t \/ N \, quad Gamma_(t x)^t = Gamma_(x t)^t = N_x \/ N \, quad Gamma_(t t)^x = N N_x . $]

最后升起第一个指标，与式（61）的标架版本比较。时间分量随指标位置变号。设 $p = N_(x x) \/ N$，验证

#numberedeq("88")[$ G^a zws_b = "diag" \( - 1 \, - 1 \, p \, p \) \, #h(2em) nabla_a T^a zws_b = 0 quad \( T = G \) . $]

程序逐一核对十六个混合分量和四个散度分量。它没有在输入度规时删去 $N_t$。Lean 另从球对称标架的曲率数据进行化简。两者起点不同。

局部协变散度为零仍未指定全局能量积分，也未决定材料钟速的时间演化。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockMaterial.lean#L87")[Material.curvature] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StressField.lean#L74")[Response.equivalence] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MovingTube.lean#L72")[Path.metric]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 45　在同一场中比较两个空间积分
本例空间度量不变，单位坐标长度的固有体积就是 $4 pi$。式（66）固定单位密度，横向压强却随钟速下降。对式（83）的零梯度剖面，直接比较

#numberedeq("89")[$ integral_0^R rho thin d x = R \, #h(2em) integral_0^R P thin d x = 1 / 2 (arctan R + frac(R, 1 + R^2)) . $]

两项都按单位立体角计。压强积分有界，法向源积分发散。光学距离也发散。三个判断放在一起说明“信号到不了无穷远”和“总量可积”检验的是不同函数。

目前还没有把法向源积分认作包含引力的总能量。后文将通过力针与参考行程确定局部做功，并证明同一个例子在该标定下也没有有限的全空间读数。

要排除这是因为接触网络本身不存在，下面构造满足全部局部输入、产生非平凡作用的无限网络。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TubeExperiment.lean#L220")[Timeline.constant] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TubeExperiment.lean#L225")[Timeline.actual] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TubeExperiment.lean#L246")[Timeline.distant] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SealedSystem.lean#L115")[Tube.instrument]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 46　在无限多条链路上同时作用
取 $q = 4 \, med s = 0$。第 $j$ 条链路的站点为 $j \, j + 1$，同一格的平均钟速为

#numberedeq("90")[$ macron(N)_j = integral_j^(j + 1) sqrt(1 + x^2) thin d x gt.eq j . $]

平均值在该格实际取得。参考时刻及本步时长取为

#numberedeq("91")[$ t_n = 2 pi \( 1 - 2^(- n) \) \, #h(2em) Delta_n = t_(n + 1) - t_n = pi 2^(- n) . $]

在第 $n$ 步，开通所有满足下列条件的链路

#numberedeq("92")[$ j gt.eq 2 \, #h(2em) j equiv n med \( mod med 2 \) \, #h(2em) j gt.eq 2^n . $]

奇偶交替保证同层不交，每层都有无限多条活动链路。每个固定站只活动有限次。每条活动链路积累的固有时长满足

#numberedeq("93")[$ h_(n j) = macron(N)_j Delta_n gt.eq j Delta_n gt.eq pi . $]

所以无限多次参考钟的步进并不要求单一局部钟在有限固有时长内完成无限多次门操作。下面会给出每一门的具体反射与对应的载荷。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/CausalCylinder.lean#L186")[Cylinder.length] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/CausalCylinder.lean#L198")[Cylinder.many] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/CausalCylinder.lean#L211")[Cylinder.period] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/CausalCylinder.lean#L218")[Cylinder.proper]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 47　一个真实可传播的门层
取式（85）的光程标量，相邻差为链路延迟。它的次水平集在非负整数站点上有限。对式（92）打开的链路，取参考钟上的直线路径

#numberedeq("94")[$ x \( t \) = j + \( t - t_n \) \/ Delta_n \, #h(2em) t_n lt.eq t lt.eq t_(n + 1) . $]

沿路径有

#numberedeq("95")[$ \| dot(x) \| = 2^n \/ pi < j lt.eq x \( t \) lt.eq N \( x \( t \) \) . $]

故实际可用的时间允许类时穿越，并满足式（82）的要求。未开通链路选恒等作用。每一次实际传信都可以按式（94）检查。

#strong[两项区别。] 此处验证了门与光锥的相容性。给出每个门的微观连续局域相互作用场，还需要一个更细的模型。另一个区别是，任意远处存在活动链路，不表示某个固定信号可以在有限时间内依次跨过所有链路。

后面选取的反射确实改变每个活动键上的投影，所以并行性可直接检测。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/CausalCylinder.lean#L148")[Cylinder.covered] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/CausalCylinder.lean#L227")[Cylinder.speed] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/CausalCylinder.lean#L239")[Cylinder.flight] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/CylinderArray.lean#L80")[Lattice.parallel]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 48　局部可观测量与两站反射
在单激发空间 $ell^2 \( bb(N) \)$ 上，以标准基 $e_j$ 记站点。对有限站点集合取其矩阵单位和恒等算符生成的代数。对所有有限支撑探针取范数闭包，得到

#numberedeq("96")[$ cal(A) = bb(C) upright(bold(1)) + cal(K) \( ell^2 \( bb(N) \) \) . $]

不交支撑的矩阵单位乘积为零，故局部代数对易。以下记 $P_j$ 为第 $j$ 个基向量的正交投影。令

#numberedeq("97")[$ v_j = e_j - 2 e_(j + 1) \, quad B_j = upright(bold(1)) - 2 / 5 v_j v_j^(*) . $]

向量模平方为五，所以 $B_j$ 是自伴反射。在两站子空间上

#numberedeq("98")[$ B_j = 1 / 5 mat(delim: "(", 3, 4; 4, - 3) \, #h(2em) B_j P_j B_j eq.not P_j . $]

其余站点上为恒等。相邻反射不必对易。式（92）的奇偶条件只在同一层强制支撑不交，允许相继两层使用有重叠的支撑。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePair.lean#L38")[Lattice.finite\_matrix] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePair.lean#L70")[Lattice.compatible] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePair.lean#L141")[Lattice.location] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePair.lean#L151")[Lattice.invol]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 49　为所有远处链路供给量子态
构造两个归一化制备

#numberedeq("99")[$ Z = sqrt(3) / 2 sum_(ell gt.eq 0) 2^(- ell) e_(ell + 2) \, #h(2em) x_i = \( Z + e_i \) \/ sqrt(2) \, quad i = 0 \, 1 . $]

几何级数给出 $norm(Z) = 1$。两条射线的重叠为 $1 \/ 2$。每个活动键上，相邻两坐标之比为二，因而

#numberedeq("100")[$ v_j^(*) Z = 0 \, #h(2em) B_j x_i = x_i quad \( j gt.eq 2 \) . $]

两个标号的输入在远处有相同的单站概率

#numberedeq("101")[$ p_j = chevron.l x_i \, P_j x_i chevron.r = 3 / 8 thin 4^(thin 2 - j) > 0 quad \( j gt.eq 2 \) . $]

随站号增大，这个正数迅速趋于零。构造只用一个固定态就给每个远处链路留下可用分量。无需每次接触前重新制备不同的态。

#strong[形式化细节。] Lean 直接把尾向量按范数归一化，证明逐坐标关系和正性。式（99）及（101）的显式常数用等比级数求和写出。发散性证明只需这些坐标趋零。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePair.lean#L182")[Lattice.series] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePair.lean#L223")[Lattice.geometric] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePair.lean#L248")[Lattice.fixed] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePair.lean#L268")[Lattice.portion]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 50　同一载荷驱动两种制备
#strong[构造。] 在活动键上要求 $f_(n j) = pi \/ \( 2 h_(n j) \)$，由式（93）知 $0 < f_(n j) lt.eq 1 \/ 2$。暂记 $f = f_(n j)$。令 $u = 0$，并取

#numberedeq("102")[$ k = sqrt(frac(f, 2 p_j)) P_j \, quad c = - k \, quad d = sqrt(4 pi - 2 f \/ 5) thin upright(bold(1)) . $]

使用式（98）的工作反射。对两种制备中的任一种，三项读数为

#numberedeq("103")[$ C = K = f \/ 2 \, #h(2em) J = - 3 f \/ 5 \, #h(2em) W_(-) - W_(+) = 2 f . $]

由式（12）和式（14）可知，实际法向源恰为 $4 pi$，实际频率确为目标 $f$。这同时验证两个约束，不需要改变引力方程中的源。

未开通时令 $c = k = 0$，用恒等反射并取 $d = sqrt(4 pi) upright(bold(1))$。源不变，频率为零。两类门的转角因而为

#numberedeq("104")[$ theta_(upright(o n)) = pi \/ 2 \, #h(2em) theta_(upright(o f f)) = 0 . $]

这个网络由量子读数产生每一门，所有外口均为零。目标频率仅指导选择振幅。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePulse.lean#L46")[Lattice.transmitted] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePulse.lean#L55")[Lattice.evaluate] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePulse.lean#L167")[Lattice.normal] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePulse.lean#L226")[Lattice.exact\_angle]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 51　两种局部实验同时通过
首先用投影 $P_j \, upright(bold(1)) - P_j$ 分别测量控制臂和工作钟臂。式（98）给出两臂归一化计数

#numberedeq("105")[$ p = \( 1 \, 0 \) \, #h(2em) q = \( 9 \/ 25 \, 16 \/ 25 \) \, #h(2em) delta = 2 \/ 5 . $]

由式（102）知 $D + delta \| f \| = 4 pi$。这恰好达到定理 5 的等号。未开通时两臂都为零，继续使用同一归一化标定不会影响任何计数。

再检验剪切响应。由式（33）及（103）得

#numberedeq("106")[$ L_s = 0 \, quad mu = 16 f \/ 5 \, quad 0 lt.eq mu lt.eq 8 \/ 5 < 4 pi lt.eq M + Pi . $]

故在该钟速剖面上，所有活动样品的剪切模式都在光锥内。停用样品的模量为零，仍通过检验。

#strong[相容性。] 读出仪对干涉可见度的压低和形变对振幅相消的检验，给出两条独立路线。这个网络同时实现二者。即使丢掉全部指针记录，波速与应力检验仍足以推出定理 22。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePulse.lean#L74")[Lattice.gap] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePulse.lean#L207")[Lattice.saturated] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrainClosure.lean#L147")[Lattice.response] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrainClosure.lean#L173")[Lattice.sonic]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 52　把接触放进整个时空
在每个半开时间段 $\[ t_n \, t_(n + 1) \)$ 及半开空间格 $\[ j \, j + 1 \)$ 内放置第 $\( n \, j \)$ 个样品。在全部时间段之外，尤其在 $t = 2 pi$ 及以后，使用停用样品。

任一时空点的期望法向源都相同。由式（106），每个方向的宏观应力也由同一钟速剖面给出

#numberedeq("107")[$ T_(hat(a) hat(b)) \( t \, x \) = "diag" \( 1 \, - 1 \, \( 1 + x^2 \)^(- 2) \, \( 1 + x^2 \)^(- 2) \) . $]

所以样品切换不在经典应力张量上留下跳跃。将 $N = sqrt(1 + x^2)$ 代入式（61）即可逐点核对。量子算符自身无需在切换点连续。

#strong[反作用的层次。] 这里是以联合期望和材料应力为源的经典引力模型。二阶涨落进入称序信息。没有把算符涨落直接当成经典曲率，也没有假定所有量子引力修正都消失。

式（107）还给出一个反向检查。若在源中删去干涉项而保留原几何，活动样品就不再符合场方程。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TubeExperiment.lean#L103")[Tube.current] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TubeExperiment.lean#L114")[Tube.terminal] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TubeExperiment.lean#L125")[Tube.distributed] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SealedSystem.lean#L72")[Tube.secure]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 53　同时检查两个制备与全部探针
在活动键上，式（104）把脉冲共轭化成 $B_j$ 的共轭。式（100）保证两种制备的全部期望保持原值。由有限乘积和连续性，任意允许的极限也保持这些期望

#numberedeq("108")[$ chevron.l x_i \, U \( A \) x_i chevron.r = chevron.l x_i \, A x_i chevron.r quad \( i = 0 \, 1 \) . $]

这是一项自洽性检查。供给式（103）所用的态正是各步作用后读到的态。两种制备无需切换工作协议。

#statement[#strong[定理 23　完整终点。] 无论用指针还是剪切波认证每条链路，终点拉回都相同，且是整个代数的自同构。]

#strong[证明。] 两种认证下，每个有限列表逐门相等。定理 16 和定理 22 都给出逐探针极限，故由唯一性相同。两种制备均固定只证明式（108），不能代替对所有探针的论证。

特别地，某个局部投影可在一层改变而又保持这两个制备上的期望值。式（98）正是这样的例子。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/CylinderArray.lean#L116")[Lattice.prepared] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/CylinderArray.lean#L134")[Lattice.terminal] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/CylinderArray.lean#L141")[Lattice.recovered] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SealedSystem.lean#L78")[Tube.restoration]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 54　远处的二阶涨落
取式（4）的 $X = 0 \, lambda = 1 \, alpha = - 4 pi \, R = 0$。用式（102）合臂，得到活动站的源和代价

#numberedeq("109")[$ T = \( 4 pi - 2 f \/ 5 \) upright(bold(1)) + frac(2 f, 5 p_j) P_j \, $]

#numberedeq("110")[$ m = chevron.l \( T - 4 pi upright(bold(1)) \)^2 chevron.r \, #h(2em) m p_j = \( 2 f \/ 5 \)^2 \( 1 - p_j \) . $]

#statement[#strong[定理 24　远处无一致上界。] 固有速率始终至多为 $1 \/ 2$，但沿如下序列，参考钟强度和代价都趋于无穷]

#numberedeq("111")[$ n = 2 l + 2 \, #h(2em) j = 2^n \, #h(2em) macron(N)_j f = 2^(n - 1) . $]

#strong[证明。] 这一列总是活动键。上式最后一项来自脉冲时长。由 $j lt.eq macron(N)_j lt.eq j + 2$ 知 $f gt.eq 1 \/ 4$。由式（101）可知 $p_j arrow.r 0$。在式（110）中右边有严格正的渐近下界，故代价发散。

这也说明期望、二阶矩和参考时间换算各需分别检验。三个量中任意一个恒定都不能自动固定其余两个。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/CylinderArray.lean#L87")[Lattice.redshift] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FarNoise.lean#L102")[Lattice.balance] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FarNoise.lean#L140")[Lattice.intense] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FarNoise.lean#L169")[Lattice.explosion]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 55　反例二　局部静止与远处闪光
两个制备有重叠 $1 \/ 2$，最优二次收益为 $I = 3 \/ 8$。下一部分将解释接口为何取得全量。这里用同一几何标号，取式（110）的代价，故

#numberedeq("112")[$ S_(n j) = frac(3, 8 \( 1 + m_(n j) \)) \, #h(2em) O_(n j) = 3 / 8 - S_(n j) . $]

固定站点最终停用，代价为零。沿式（111）代价趋于无穷。由此

#numberedeq("113")[$ \( S_(n j) \, O_(n j) \) & arrow.r \( 3 \/ 8 \, 0 \) &  & \( j med upright("fixed") \) \,\ \( S_(n j) \, O_(n j) \) & arrow.r \( 0 \, 3 \/ 8 \) &  & \( j = 2^n \, med n = 2 l + 2 \) . $]

#graphic("network-noise.svg")[图 4　取第一步的偶数活动站。左图是代价的对数刻度，右图是两个份额。]

两个分量都缺少对站号的一致收敛。它们的和始终相同，固定探针的正逆极限仍然存在。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FarNoise.lean#L233")[Lattice.each\_cell] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FarNoise.lean#L240")[Lattice.flash\_limit] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FarNoise.lean#L254")[Lattice.nonuniform] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TubeExperiment.lean#L191")[Tube.combined]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 56　两端都无边界的管道
把式（60）的径向坐标延至整条实线。保留原有的量子应力、剪切检验和固定空间度规。选择材料指数 $q = 4$。不再要求原点处钟速为一。

#strong[标尺。] 要求每一张切片都有某处达到最小钟速一。这个最小点允许移动。记钟速为 $N$，要求空间上二次可微，每根固定测杆处对时间可微。

#numberedeq("114")[$ N \( t \, x \) gt.eq 1 \, #h(2em) exists a in bb(R) \, quad N \( t \, a \) = 1 . $]

由定理 18，每根测杆给出相同的法向密度，钟速满足

#numberedeq("115")[$ rho = 1 \, #h(2em) N_(x x) = N^(- 3) \, #h(2em) P = N^(- 4) . $]

剪切因果检验仍推出式（67）。问题转为确定测杆是否保留了整个场的历史。先只求单张切片。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LineField.lean#L96")[Moving.LineField] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LineField.lean#L117")[LineField.read] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LineField.lean#L129")[LineField.control]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 57　场方程只留下一个平移参数
#statement[#strong[定理 25　切片的刚性。] 在上一节的条件下，每张切片恰有一个最小点 $a$，且在整条线上]

#numberedeq("116")[$ N \( x \) = sqrt(1 + \( x - a \)^2) \, #h(2em) N_x \( x \) = \( x - a \) \/ N \( x \) . $]

#strong[证明。] 在任一最小点，导数为零。对下式左端求导，代入式（115）得到零，再在最小点定出常数。

#numberedeq("117")[$ \( N_x \)^2 + N^(- 2) = 1 . $]

于是 $\( N N_x \)_x = \( N_x \)^2 + N^(- 2) = 1$。在最小点作两次定标，得到

#numberedeq("118")[$ N N_x = x - a \, #h(2em) N^2 = 1 + \( x - a \)^2 . $]

由正根及等号条件得结论。反过来直接代入也成立。在每一时刻只要知道这个点，就能恢复整条线上的钟速和应力。定理还没有决定这个点如何运动。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LineField.lean#L44")[Meridian.resting] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LineField.lean#L48")[Meridian.integral] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LineField.lean#L59")[Meridian.momentum] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LineField.lean#L70")[Meridian.explicit]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 58　一根测杆如何读出位置
最小点由两根固定测杆的钟速平方确定。用它写出切向压强和导数

#numberedeq("119")[$ a \( t \) & = 1 / 2 \[ 1 + N \( t \, 0 \)^2 - N \( t \, 1 \)^2 \] \,\ P \( t \, x \) & = \[ 1 + \( x - a \( t \) \)^2 \]^(- 2) \,\ P_x \( t \, x \) & = - 4 \( x - a \( t \) \) P \( t \, x \)^(3 \/ 2) . $]

#strong[推论 26　局部读数。] 第一式给出 $a$ 对时间可微，无须对取最小值的操作求导。在任意一根已标定坐标的测杆，测得 $P$ 及其空间梯度即可计算

#numberedeq("120")[$ zeta \( t \, x \) = x + frac(P_x \( t \, x \), 4 P \( t \, x \)^(3 \/ 2)) = a \( t \) . $]

这里的梯度需要一小片邻域或相应的局部传感器。它比仅测压强多提供一项方向信息，可消除最小点在测杆左侧还是右侧的歧义。

该恒等式描述精确读数。远处的压强趋近零，不能据此推断任意远站都有相同的测量精度。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LineField.lean#L149")[LineField.time\_deriv] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LineField.lean#L160")[LineField.grad] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LineField.lean#L167")[LineField.local\_phase]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 59　加入钟载流的连续性方程
#strong[物理提议 D 的第一部分。] 另以守恒载体记录钟的状态。单位截面、单位径向固有长度的计数密度 $n$ 在所选单位下等于切向压强。按参考时间计载流 $j$，检验

#numberedeq("121")[$ n = P \, quad partial_t n + partial_x j = 0 \, quad \| j \| < N n . $]

最后一式表示固有速度的绝对值小于光速。载体读数取自式（65）的物质系统，其应力已计入联合源。这里没有再叠加一份独立的静质量。

#statement[#strong[引理 27　可能的流。] 由式（119），$partial_t n = - a' partial_x n$。所以]

#numberedeq("122")[$ partial_x \( j - a' n \) = 0 \, #h(2em) j \( t \, x \) = a' \( t \) n \( t \, x \) + c \( t \) . $]

这个随时间变化的常数是局部连续性方程所留下的自由度。消去它要用到整线的几何。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L23")[Moving.Carriers] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L31")[Carriers.trace] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L37")[Carriers.parallel]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 60　光锥消去常数载流
#statement[#strong[定理 28　载流的唯一性。] 给定可微的场历史，满足式（121）的载流若存在，就必有]

#numberedeq("123")[$ j = a' n \, #h(2em) \| a' \| < 1 \, #h(2em) lim_(x arrow.r plus.minus oo) j \( t \, x \) = 0 . $]

#strong[证明。] 固定参考时间。由钟速分布和式（121），在任一端有

#numberedeq("124")[$ N arrow.r oo \, #h(2em) n = N^(- 4) arrow.r 0 \, #h(2em) \| j \| < N^(- 3) arrow.r 0 . $]

在式（122）中只取右端的极限就有 $c \( t \) = 0$。在钟速最小处 $N = n = 1$，严格光锥条件给出平移速度的上界。

反过来，任何处处满足此速度界的可微平移都给出满足式（121）的载流。连续性和光锥排除了附加的均匀流，仍允许许多平移历史。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L49")[Carriers.outside] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L78")[Carriers.velocity] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L88")[Carriers.speed] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L117")[Carriers.ends]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 61　两端都不能送入有限时信号
#statement[#strong[定理 29　有限可达区。] 给定紧时间窗及一根测杆，所有在窗内可与它交换信号的位置都落在某个有限坐标区间内。]

#strong[证明。] 固定任一允许的平移，记 $A = max \| a \|$。用欧氏三角不等式控制钟速

#numberedeq("125")[$ N \( t \, x \) lt.eq sqrt(1 + x^2) + A lt.eq \( 1 + A \) sqrt(1 + x^2) . $]

径向因果路径满足 $\| dot(x) \| lt.eq N$。沿途对坐标 $chi \( x \) = "arsinh" x$ 求导，在任意一段上得到

#numberedeq("126")[$ \| chi \( x \( t \) \) - chi \( x \( s \) \) \| lt.eq \( 1 + A \) \( t - s \) \, #h(2em) t gt.eq s . $]

反双曲正弦在两端均无界，取反函数得到结论。该估计适用于信号的两个方向，也适用于有限段拼接。它没有要求钟速在全空间有界。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MovingTube.lean#L122")[Path.upper] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MovingTube.lean#L137")[Path.segment] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MovingTube.lean#L172")[Path.closed] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L112")[Carriers.no\_entry]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 62　反例三　两段光滑历史合并
让第一条历史的中心恒为零。取第二条历史为

#numberedeq("127")[$ a \( t \) = cases(delim: "{", 1 / 4 exp \( 1 \/ \( t + 1 \) \) \, & t < - 1 \,, 0 \, & t gt.eq - 1 .) $]

这是无穷次可微的平移。令 $y = - 1 \/ \( t + 1 \) > 0$，则运动段上 $\| a' \| = y^2 e^(- y) \/ 4 < 1$。代入式（116）和式（123），两段历史的钟速、压强和载流均光滑，均通过两端的隔离检验。

#graphic("network-merger.svg")[图 5　两个最小点在有限时间合并。阴影区域内两段历史完全相同。]

在 $t = - 2$，一根测杆就能读出差别。在 $t = 0$ 附近，即便知道完整的场和任意阶导数也分不出来。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SmoothLoss.lean#L189")[Moving.smooth\_pair] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SmoothLoss.lean#L174")[Moving.regularity] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SmoothLoss.lean#L141")[Moving.germ]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 63　早期差别可以由曲率测出
有人可能把中心移动看成坐标平移。可以直接用四维标量检验。由式（61）取迹，标量曲率 $cal(R) = 2 - 2 P$，故 $P$ 本身可由几何恢复。取度规号差 $\( - \, + \, + \, + \)$，定义

#numberedeq("128")[$ Delta = 16 P^(5 \/ 2) \( 1 - sqrt(P) \) - nabla_mu P thin nabla^mu P . $]

#statement[#strong[引理 30　标量差异。] 由式（119）平方可得首项正是 $P_x^2$。代入梯度的时间及空间分量，]

#numberedeq("129")[$ Delta = P_t^2 / N^2 = (frac(a' P_x, N))^2 \, #h(2em) Delta \( t \, a \( t \) + 1 \) = frac(a' \( t \)^2, 8) . $]

第一段历史处处为零，第二段在早期某点严格为正，见图 5 右图。因此两个完整时空不可能由等距映射联系。晚期一致是实际信息缺失的例子。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SmoothLoss.lean#L46")[Path.invariant] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SmoothLoss.lean#L74")[Path.witness] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SmoothLoss.lean#L155")[Moving.geometric]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 64　哪一种信息律被反例排除
用 $V_t$ 表示时刻 $t$ 的整线记录和曲率计算所用的球对称标架数据。这里允许比较两个完整切片上的全部这些量。

#statement[#strong[定理 31　瞬时可辨性的障碍。] 令 $I = S + O$ 为任意两个实值评分之和。若要求]

#numberedeq("130")[$ I \( V \, V \) = 0 \, #h(2em) V eq.not W med arrow.r.double med I \( V \, W \) > 0 . $]

则它不可能对本节每一对允许的历史守恒。由反例三直接得到

#numberedeq("131")[$ I \( V_(- 2)^(\( 1 \)) \, V_(- 2)^(\( 2 \)) \) > 0 = I \( V_0^(\( 1 \)) \, V_0^(\( 2 \)) \) . $]

无需连续性、可加性、非负分解或特定测量理论。取切片附近的整个场也有同样问题，因为它们在一个开时间区间内一致。

该定理限于所列数据。若另有隐藏寄存器保留过去的选择，必须把它的演化与应力也写进模型。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SmoothLoss.lean#L129")[Moving.snapshot] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SmoothLoss.lean#L145")[Moving.early] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SmoothLoss.lean#L165")[Moving.loss]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 65　加入工作中的量子样品
反例三能否通过前文的材料检验？取第 50 节中 $n = 0 \, j = 2$ 的活动样品。任选两种制备之一并保持不变。对这组振幅有

#numberedeq("132")[$ 0 < f lt.eq 1 / 2 \, #h(2em) M = V = 4 pi \, #h(2em) L_s = 0 . $]

#strong[验证。] 由式（102）和式（103）计算工作频率和法向源。对任一平移，在每个事件以当地钟速进行形变试验，得到

#numberedeq("133")[$ T_(hat(a) hat(b)) = "diag" \( 1 \, - 1 \, n \, n \) = G_(hat(a) hat(b)) . $]

这里 $n$ 改指式（121）的载体密度。两种历史的样品都能通过横波检验。样品的量子标定保持不变时，其横向响应仍随当地时空变化。

本例只要求局部样品和场自洽。它暴露了材料方程尚未闭合之处，不能据此断言有良定初值问题的完整物质理论允许相同的合并。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MovingTube.lean#L205")[Matter.device] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MovingTube.lean#L207")[Matter.input] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MovingTube.lean#L216")[Matter.test] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MovingTube.lean#L226")[Matter.coupled]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 66　单杆反馈原理
#strong[物理提议 D 的第二部分。] 在一根指定测杆装上干涉器。把式（120）的位置除以固定长度作为相位 $z$，下文取该长度为一。用两个端口分别测量

#numberedeq("134")[$ I_plus.minus \( t \, z \) = p_plus.minus cos^2 \( z \/ 2 \) + q_plus.minus sin^2 \( z \/ 2 \) + r_plus.minus sin z . $]

系数可以随参考时间变化。要求任一试验相位的两个输出严格为正，总和为一。以端口差驱动载流，只要求在固定位置 $x_0$ 满足

#numberedeq("135")[$ F = I_(+) - I_(-) \, #h(2em) j \( t \, x_0 \) = n \( t \, x_0 \) F \( t \, zeta \( t \, x_0 \) \) . $]

两端口的相位响应与载流都可独立测量。原理给出局部响应的具体形式。实际制备、供给和驱动的应力须由所在样品承担。正端口条件本身并不构造这种装置的微观动力学。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L30")[Port.read] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L43")[Moving.Drive] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L95")[Carriers.station]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 67　两次移相给出响应斜率
#statement[#strong[引理 32　可测斜率。] 由两个输出之和及严格正性得到 $\| F \| < 1$。把平方改写成二倍角，可写成]

#numberedeq("136")[$ F \( t \, z \) = A \( t \) + B \( t \) cos z + C \( t \) sin z . $]

分别移相四分之一圈，作差除以二，恰好得到

#numberedeq("137")[$ partial_z F \( t \, z \) = frac(F \( t \, z + pi \/ 2 \) - F \( t \, z - pi \/ 2 \), 2) . $]

#strong[证明。] 右端展开为 $- B sin z + C cos z$。由于两次读数都在开区间 $\( - 1 \, 1 \)$，导数绝对值严格小于一。中值定理随即给出

#numberedeq("138")[$ \| F \( t \, z \) - F \( t \, w \) \| lt.eq \| z - w \| . $]

这是对位置响应的界。它不控制系数随时间变化的速度，也没有规定能量或信息如何变化。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L34")[Port.phase] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L59")[Drive.shift] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L74")[Drive.small] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L80")[Drive.bound]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 68　一个测点如何确定整段历史
#statement[#strong[定理 33　双向估计。] 令两个场共用同一响应 $F$，各自通过提议 D。则在解的共同时间域内，任意两时刻满足]

#numberedeq("139")[$ \| a \( t \) - b \( t \) \| lt.eq e^(\| t - s \|) \| a \( s \) - b \( s \) \| . $]

#strong[证明。] 式（123）保证载流速度只依赖时间。又由式（120）和正密度，在指定的测杆处约去密度，得到

#numberedeq("140")[$ a' = F \( t \, a \) \, #h(2em) b' = F \( t \, b \) . $]

对正向时间用式（138）及格朗沃尔不等式。反向令 $tau = - t$，将右边换成 $- F \( - tau \, z \)$，其位置响应界相同，故也有式（139）。

一处相等便处处相等。估计针对已实现的可微解，对任意不规则的时变控制并未证明存在性。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L98")[Carriers.identifies] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L99")[Drive.compare] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L117")[Drive.later] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L136")[Drive.same]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 69　可恢复的物理量
#strong[推论 34　场与载流。] 两个实验使用同一反馈协议，可以在不同位置接入载流。在任一共同测杆读到相同的 $zeta$，就有

#numberedeq("141")[$ \( N \, N_x \, N_(x x) \, n \, j \)_1 = \( N \, N_x \, N_(x x) \, n \, j \)_2 $]

在所有位置和时刻成立。若读数只精确到 $epsilon.alt$，则位置参数的不确定度至多放大至 $e^(\| t - s \|) epsilon.alt$。

#strong[证明。] 测杆位置的选择在式（120）中消去。由定理 33 恢复平移历史。代回式（116）、（115）、（119）和（123）可得所列全部量。

该结论没有把同一应力对应的全部量子态认作相同。量子态仍要通过探针区分。若协议自身可以变化而没有记录，式（139）也不再适用。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L124")[Carriers.sensitivity] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L130")[Carriers.all\_times] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L149")[Drive.past]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 70　一个随时间变化的协议
令 $b \( t \) = t \/ 4 - pi \/ 2$。将左右端口设为

#numberedeq("142")[$ I_(+) = 5 / 8 + 1 / 4 sin \( z - b \) \, #h(2em) I_(-) = 3 / 8 - 1 / 4 sin \( z - b \) . $]

二者始终严格为正。展开正弦差即可读出式（134）的各项系数。两条相差半圈的解为

#numberedeq("143")[$ a_1 \( t \) = b \( t \) \, #h(2em) a_2 \( t \) = b \( t \) + pi . $]

#graphic("network-servo.svg")[图 6　横轴为相位差除以圆周率。左图是端口计数。右图实线是载流速度，虚线是响应斜率。]

两解速度相同，读数位置却不同。这组协议随后用于有引力反作用的量子网络。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L164")[Pair.output] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L178")[Pair.control] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L195")[Pair.parallel]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 71　只读一个钟速还会失败
在原点只测钟速会把第 70 节的两条轨道混为一谈。初始时刻两者分别位于 $- pi \/ 2$ 和 $pi \/ 2$，所以

#numberedeq("144")[$ N_1 \( 0 \, 0 \) = N_2 \( 0 \, 0 \) = sqrt(1 + pi^2 \/ 4) . $]

#statement[#strong[命题 35　相同读数只出现一次。] 此后或此前在该点钟速都不同。由式（116），相等的条件为]

#numberedeq("145")[$ b \( t \)^2 = \( b \( t \) + pi \)^2 quad arrow.l.r.double quad t = 0 . $]

初始时的压强梯度却符号相反。定理 33 用的是含方向的读数。丢失这个符号，便失去了它对瞬时可辨性的保证。

下一部分要同时保留两类资料。位置信号指明实际发生的几何历史，量子态指明该历史上不同探针的读数统计。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L198")[Pair.distinct] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L201")[Pair.visible] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SmoothLoss.lean#L64")[Path.local\_read]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 72　真实传播给出网络延迟
在整条管道放置站点，任意有界坐标区间只含有限多个站点。每条链路 $e$ 的有限支撑包含于空间段 $\[ l_e \, r_e \]$，每站只接有限多条链路。

#statement[#strong[引理 36　几何延迟。] 设 $K > 0$ 是式（126）中时间窗通用的常数。取]

#numberedeq("146")[$ d_e = frac(chi \( r_e \) - chi \( l_e \), K) \, #h(2em) r_e > l_e . $]

要求可能扩展支撑的接触能在该步内沿任一方向传信穿越整段。则该步时长至少为 $d_e$。这条接线规则独立于守恒检验。

#strong[证明。] 端点代入式（126）。同一链路的任意两站对标量 $chi \/ K$ 的取值差均不超过延迟。标量的有界区间只含有限站点。应用第 20 节的判据得到因果覆盖。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/DriftingArray.lean#L25")[Moving.Rods] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/DriftingArray.lean#L53")[Rods.delay] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/DriftingArray.lean#L70")[Rods.proper] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/DriftingArray.lean#L96")[Rods.secure]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 73　每条链路上的两个强度界
各链路的体积 $V_e > 0$ 固定。步首的接触样品与链路左端的场样品一致。钟速允许在该步覆盖的时空矩形内取样，固有时长使用这一读数。

#statement[#strong[定理 37　有界作用。] 当外口关闭且 $u gt.eq 0$，任一链路和步号都满足]

#numberedeq("147")[$ \| f_(i e) \| & lt.eq V_e \/ \( 1 + u \) \,\ N_(i e) \| f_(i e) \| & lt.eq \( 1 + \| l_e \| + \| r_e \| + A \) V_e \/ \( 1 + u \) . $]

#strong[证明。] 第一个不等式由式（67）舍去非负项得到。第二个由式（125）的第一个上界及 $sqrt(1 + x^2) lt.eq 1 + \| x \|$ 得到。

由引理 36，固定有限区域所能接触的链路只有有限多条。取最大值便得到整个有限时间窗内对所有步号有效的强度界。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/DriftingArray.lean#L130")[Rig.mass] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/DriftingArray.lean#L138")[Rig.act] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/DriftingArray.lean#L155")[Rig.estimate] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/DriftingArray.lean#L203")[Rig.strength]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 74　按已实现的几何历史配置实验
记共同反馈协议为 $F$，实际实现的平移历史集为 $cal(P)$。每条历史带一个符合第 72 和 73 节的实验，采用同一量子代数和参考时间表。只要求同一历史再次出现时采用同一套协议。

链路、场样品、传播延迟和固有时长可以随历史改变。设 $cal(A)$ 为拟局部代数，记第 28 节构造的每条历史上的极限映射为

#numberedeq("148")[$ U_r : cal(A) arrow.r cal(A) \, #h(2em) r in cal(P) . $]

#strong[推论 38。] 每个 $U_r$ 都是双射且保持乘法、加法和伴随。对任意固定历史，双向极限与穷尽次序无关。

证明是将定理 37 代入第 25 至 30 节的网络定理。这里的量词顺序允许相关区域和上界随历史变化。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/DriftingArray.lean#L213")[Rig.history] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L50")[Hybrid.Family] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L93")[Family.estimates]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 75　历史与瞬时标号的双射
把可读相位定义为带符号的实际位置，保留绕行圈数。令

#numberedeq("149")[$ alpha_t \( r \) = zeta_r \( t \, 0 \) = a_r \( t \) \, #h(2em) X_t = { alpha_t \( r \) : r in cal(P) } . $]

#statement[#strong[引理 39。] 在共同协议下，$alpha_t : cal(P) arrow.r X_t$ 是双射。]

#strong[证明。] 满射由值域的定义得到。若两条历史的标号相同，定理 33 给出位置函数处处相同，可微性又给出全部速度相同。这正是平移历史的相等。

对端点 $s \, t$，于是有标号之间的双射

#numberedeq("150")[$ Phi_(s t) = alpha_t compose alpha_s^(- 1) : X_s arrow.r X_t . $]

只有实际标号参与。干涉输出本身是周期函数，若只保留模 $2 pi$ 的余数，就没有用全式（120）的信息。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L67")[Family.reads] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L74")[Family.unique] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L79")[Family.index] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L89")[Family.track]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 76　联合状态的定义域
使用逐点加法、乘法和伴随的乘积环

#numberedeq("151")[$ cal(B)_t = product_(x in X_t) cal(A) . $]

每个元素给出一张表，说明每个可读标号上测量哪个算符。取满足下列条件的实值加法映射 $omega$ 作为态

#numberedeq("152")[$ omega \( 1 \) = 1 \, #h(2em) omega \( b^(*) b \) gt.eq 0 . $]

它包括在某个标号 $x$ 取值后应用量子态 $rho$ 的实部，以及这些制备的有限概率混合。记前者为 $\[ x \, rho \]$。

本节不要求无穷多标号上的表一致有界，也没有给每个表定义概率积分。若要表达连续分布的随机几何，必须先指定可测性和可积性。以下结论只对上述域内定义良好的态量化。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MirrorSignal.lean#L26")[Hybrid.atPhase] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MirrorSignal.lean#L33")[Hybrid.atom] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L28")[Hybrid.mirror]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 77　按标号拼接可逆传输
#statement[#strong[定理 40　联合拉回。] 定义 $U : cal(B)_t arrow.r cal(B)_s$。对每一行，先找出同一历史的终点，再应用那条历史的拉回]

#numberedeq("153")[$ \( U b \) \( alpha_s \( r \) \) = U_r #scale(x: 120%, y: 120%)[\(] b \( alpha_t \( r \) \) #scale(x: 120%, y: 120%)[\)] . $]

这是保单位的星环同构，逆映射为

#numberedeq("154")[$ \( U^(- 1) c \) \( alpha_t \( r \) \) = U_r^(- 1) #scale(x: 120%, y: 120%)[\(] c \( alpha_s \( r \) \) #scale(x: 120%, y: 120%)[\)] . $]

#strong[证明。] 引理 39 保证两张表每行恰好定义一次。代数性质逐行由推论 38 得到。将两式代入彼此，每一行都得到原算符。

任一共同穷尽在固定行上正逆都按范数收敛。若在每一步改换所读的历史，这个逐行结论不保证一致误差界。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L109")[Family.transport] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L112")[Family.operation] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L118")[Family.inversion] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L129")[Family.limit]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 78　联合历史可辨与称序守恒
#statement[#strong[定理 41　联合守恒。] 在定理 40 的模型中，若两个传输态的全部读数相同，则初态在所有表上的读数相同。对任意一对初态 $p \, q$ 和两次实际测得的代价 $m \, m'$，还成立]

#numberedeq("155")[$ S_m \( p \, q \) + O_m \( p \, q \) & = I \( p \, q \)\  & = S_(m') \( p compose U \, q compose U \) + O_(m') \( p compose U \, q compose U \) . $]

#strong[证明。] 为读出初态在 $c$ 上的值，测量终态在 $U^(- 1) c$ 上的值。因为拉回保持自伴性与平方，式（2）的可得收益集合在两端相同。分别用定理 2 分解两端的上确界。

代价可以来自不同历史、站点与校准设置。反作用会改变各项份额及实际传输。它无需取恒定值。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L141")[Family.determines] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L149")[Family.conservation] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L129")[Family.measured]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 79　镜像试验的三种情形
比较 $\[ x \, rho \]$ 与 $\[ y \, sigma \]$，记纯量子实验的收益为 $I_q$。先读无代价的两项。

#statement[#strong[命题 42。] 相同标号、不同镜像轨道、同一轨道不同标号，分别给出]

#numberedeq("156")[$ x = y & : quad \( S_0 \, O_0 \) = \( I_q \, 0 \) \,\ \| x \| eq.not \| y \| & : quad \( S_0 \, O_0 \) = \( 1 \/ 2 \, 0 \) \,\ x eq.not y \, quad \| x \| = \| y \| & : quad \( S_0 \, O_0 \) = \( I_q \, 1 \/ 2 - I_q \) . $]

#strong[证明。] 在不同标号上可分别用正、负单位算符，误差为零。若绝对值不同，这个规则可以按整个镜像轨道取常数，故仍是偶评分。

同一轨道上的偶评分必须给出相同算符，故受限收益至多为 $I_q$。把任一量子评分填入每一行便达到同一上确界。若标号相同，任意评分也受此界。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MirrorSignal.lean#L53")[Hybrid.win] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MirrorSignal.lean#L61")[Hybrid.full] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MirrorSignal.lean#L69")[Hybrid.free] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MirrorSignal.lean#L80")[Hybrid.linked]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 80　同一对历史的份额交换
采用式（143）的两解和同一个制备。起初二者标号互为镜像，量子评分无法区分同一制备。到 $t = 2 pi$，标号分别为 $0 \, pi$。

#strong[推论 43。] 由命题 42 和定理 2，末时刻测得代价 $m$ 时有

#numberedeq("157")[$ \( 0 \, 1 / 2 \) arrow.r (frac(1, 2 \( 1 + m \)) \, frac(m, 2 \( 1 + m \))) . $]

#graphic("network-mirror.svg")[图 7　左图横轴为窗内时间比例。右图为末态的两项。代价为零时发生完全交换。]

此例的总收益一直是上界。交换衡量可利用的对称性随读出方式和几何标号发生的变化。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MirrorSignal.lean#L129")[Family.at\_output] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MirrorSignal.lean#L143")[Family.exchange] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TwoHistories.lean#L140")[Instrument.switch]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 81　给每一段历史安装同一套仪器
#strong[构造。] 对任一已实现的平移 $a \( t \)$，在时间窗 $\[ 0 \, 2 pi \]$ 内安装测站

#numberedeq("158")[$ x_j = L + j \, #h(2em) L = \| a \( 0 \) \| + 2 pi \, #h(2em) j = 0 \, 1 \, dots.h . $]

由式（123）有 $a \( t \) lt.eq L$。这样，每条活动链路的整个跨度都在钟速最小点右方。坐标只用到初始位置与给定时间窗。

在横坐标 $x - L$ 上放置第 52 节的分段量子样品。两种制备所用的装置、控制器和钟振幅不随平移重新调整。代入实际钟速检验横波，并把平移代入式（119）与（123）生成载流。

提取场的最小位置再作一次重建，恰得原平移及速度。它由场和载流实现，未另附一份几何记录。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PhaseField.lean#L41")[Instrument.bound] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PhaseField.lean#L53")[Instrument.lab] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PhaseField.lean#L93")[Instrument.realize] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PhaseField.lean#L116")[Instrument.actual]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 82　保持振幅，重测固有时长
仍用式（91）和（92）安排时间及活动范围。原样品由式（90）的平均值预先标定工作频率。在新的几何中只改变固有时长。对活动键有

#numberedeq("159")[$ f_(n j) = frac(pi, 2 macron(N)_j Delta_n) \, #h(2em) h_(n j)^(\( a \)) = N_a \( t_n \, L + j \) Delta_n . $]

实际转角为

#numberedeq("160")[$ theta_(n j)^(\( a \)) = frac(pi N_a \( t_n \, L + j \), 2 macron(N)_j) . $]

#strong[传播检验。] 将式（94）的路径整体右移 $L$。沿途有 $x \( t \) - a \( t \) gt.eq j$，故钟速至少为 $j$，仍可在本步穿越。未开通时频率和作用都为零。

若重新按实际时长调节频率，转角总为直角，将掩盖时空对控制操作的影响。本试验保留了这项差别。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TwoHistories.lean#L77")[Instrument.speed] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TwoHistories.lean#L79")[Instrument.port] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TwoHistories.lean#L54")[Instrument.passage] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TwoHistories.lean#L84")[Instrument.frequency]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 83　第一步就出现可计算的差别
#statement[#strong[命题 44　相同载荷下的时钟差。] 用式（143）的两条历史。式（158）给出相同的位置基准 $L = 5 pi \/ 2$。两边所有外口都为零，都通过单杆反馈检验。]

初始时刻，固定站点到两个中心的有向距离分别为 $3 pi + j$ 与 $2 pi + j$，所以

#numberedeq("161")[$ N_1 \( 0 \, L + j \) = sqrt(1 + \( 3 pi + j \)^2) > N_2 \( 0 \, L + j \) . $]

取第一步开通的第二号键，式（160）立即给出

#numberedeq("162")[$ theta_(0 \, 2)^(\( 1 \)) > theta_(0 \, 2)^(\( 2 \)) . $]

角度是按累计相位记录的。单凭两个实数不相等不能排除某一投影的末态恰好相同。此处可以直接比较钟速和脉冲时长，无须从末态反推角度。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TwoHistories.lean#L121")[Instrument.local\_test] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TwoHistories.lean#L119")[Instrument.closed] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SelfConsistent.lean#L93")[Instrument.distinct] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SelfConsistent.lean#L106")[Instrument.clocks]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 84　两种供给态保持原来的期望
#statement[#strong[定理 45　任意转角下的自洽性。] 在任一实现的几何上，用这套协议作用后，第 49 节两条单位射线的期望都保持原值。此结论适用于任意有限列表和允许的极限。]

#strong[证明。] 对活动键 $j gt.eq 2$，式（100）的反射固定这两个向量。对任意实数角，

#numberedeq("163")[$ \( cos theta thin upright(bold(1)) + i sin theta thin B_j \) x_i = e^(i theta) x_i . $]

相位在期望中与其共轭相消。未开通的门对所有探针作用平凡。逐门相乘再取范数极限，就有

#numberedeq("164")[$ chevron.l x_i \, U_r \( A \) x_i chevron.r = chevron.l x_i \, A x_i chevron.r . $]

由此，实际供给态与形成引力源和频率的那两个态相容。这个证明仅固定两种指定制备的统计。定理 40 才处理任意探针的可逆传输。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SelfConsistent.lean#L42")[Instrument.eigen] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SelfConsistent.lean#L49")[Instrument.held] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SelfConsistent.lean#L74")[Instrument.finite] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SelfConsistent.lean#L84")[Instrument.complete]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 85　联合守恒解决了什么
同一模型内现已区分三层问题。

#strong[几何。] 定理 33 利用共同反馈协议和位置的符号决定整段平移历史。去掉反馈，反例三恢复。即便有反馈，也没有得到任意爱因斯坦物质系统的唯一性定理。

#strong[量子操作。] 定理 40 和 41 允许传输算符依赖历史，保留全套期望及称序和。由推论 43，二者中的每一份都能独自发生从零到最大或相反方向的变化。

#strong[物质源。] 以上两项还没有说明，联合实验用来区分几何的那一份收益能否标定某个量子源。若 $x eq.not y$，由命题 42 得

#numberedeq("165")[$ I \( \[ x \, rho \] \, \[ y \, sigma \] \) = 1 / 2 $]

与两种量子制备无关。下一步必须选定比较通道，并核对该通道实际能读出多少源信息。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MirrorSignal.lean#L143")[Family.exchange] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L129")[Family.measured] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L71")[Meter.counts]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 86　同一几何上的两种制备
固定已实现的几何和控制协议。让 $x \, y$ 是复希尔伯特空间中的两个单位向量。先允许所有有界自伴评分，再接回实际接口。内积的模记为 $r$。这里允许两种制备相同。

#statement[#strong[引理 46　完全读出。] 记相应的秩一正交投影为 $P_x \, P_y$。一个最优评分及其读数为]

#numberedeq("166")[$ X_(*) = P_x - P_y \, #h(2em) I_(*) = \( 1 - r^2 \) \/ 2 . $]

#strong[证明。] 对量 $a = \( 1 - B \) x$ 和 $c = \( 1 + B \) y$ 使用自伴性，

#numberedeq("167")[$ 2 chevron.l x \, y chevron.r = chevron.l a \, y chevron.r + chevron.l x \, c chevron.r . $]

由柯西不等式，均方误差 $\( norm(a)^2 + norm(c)^2 \) \/ 2$ 至少是 $r^2$。取 $B = X_(*)$，两个误差向量分别化成 $P_y x \, P_x y$。下界达到。由式（2）得结论。

该计算只涉及制备所在的二维以内的子空间。后面的判据也将只检验两个向量。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/QuantumRecord.lean#L46")[Tag.score] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/QuantumRecord.lean#L26")[Tag.upper] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/QuantumRecord.lean#L49")[Tag.exact\_gain] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/QuantumRecord.lean#L60")[Tag.value]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 87　最优值附近的精确损失
令 $Q$ 是式（1）的二次型，以 $C$ 表示其对称极化。对任何自伴扰动 $H$ 和实参数 $t$，最优性给出

#numberedeq("168")[$ 2 t \[ ell \( H \) - C \( X_(*) \, H \) \] lt.eq t^2 Q \( H \) . $]

若左边的一次系数是 $d$，取 $t = d \/ \( 1 + Q \( H \) \)$ 即得 $d^2 lt.eq 0$。因此所有扰动的一次项都消失。

#statement[#strong[引理 47　勾股等式。] 任意可比较的评分 $B$ 满足]

#numberedeq("169")[$ 2 I_(*) - G \( B \) = Q \( B - X_(*) \) . $]

直接展开式（2），用一次项为零即得。即使二次型有零方向，最优评分本身不唯一，等式也成立。

把 $B$ 限制在实际能测的子空间。等号左边取下确界，就得到两倍的最优信息差。只要求完全实验有最优评分。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L26")[Resolution.critical] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L34")[Resolution.pythagoras] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L48")[Resolution.best]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 88　接口充分性的充要条件
用保单位的实星代数同态 $j$ 表示允许的通道。限制后用同一对态计算 $I_j$。对网络代数中每个自伴 $B$ 定义

#numberedeq("170")[$ D \( B \) = norm(\( j B - X_(*) \) x)^2 + norm(\( j B - X_(*) \) y)^2 . $]

#statement[#strong[定理 48　两向量判据。] 设 $epsilon.alt = inf_B D \( B \)$。有]

#numberedeq("171")[$ epsilon.alt = 4 \( I_(*) - I_j \) \, #h(2em) 0 lt.eq I_j lt.eq I_(*) . $]

#strong[证明。] 同态保持平方，故接口收益就是用 $j B$ 打分得到的收益。又 $D \( B \) = 2 Q \( j B - X_(*) \)$。对引理 47 取下确界即得。

因此 $I_j = I_(*)$ 当且仅当每个正容差内存在一个评分，在两向量上的合计误差小于容差。称这种接口为充分接口。若恰能实现这两列，条件自动成立。对补空间的算符范数逼近没有要求。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L89")[Port.physical] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L104")[Port.exact] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L155")[Port.iff\_value] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L159")[Port.implement]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 89　在传输末端计算收益
现在只在同一个物理通道中替换输入射线。既定几何上的阵列负责传输。两项收益仍使用装置、控制器、时钟和几何的联合代价。

#statement[#strong[定理 49　从末端回到入口。] 以 $I_(upright(o u t))$ 表示通过末端实际评分得到的称序和。对定理 40 和 41 的历史族，]

#numberedeq("172")[$ I_(upright(o u t)) = S_(upright(o u t)) + O_(upright(o u t)) = I_j . $]

#strong[证明。] 拉回两臂评分。演化可逆，故优化的全体收益值不变。两种输入选择同一标签，在该标签上常值延拓可实现任意入口评分。应用命题 42 即得。

这就把总损失定位在入口是否能实施最优评分上。即使恢复了每个传过来的操作，制备与传输代数之间的错配仍会留到末端。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L71")[Meter.counts] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L76")[Meter.two] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L208")[Decoder.transmit] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L217")[Decoder.fair]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 90　标记投影决定重叠的符号
完全读出的 $I_(*)$ 只给出重叠的模。为得到一个具有确定相位的材料参数，按时钟补论第 41 节安装正交投影 $P$。以 $P^perp = 1 - P$ 记补投影，制备时核对

#numberedeq("173")[$ P x = P y \, #h(2em) chevron.l P^perp x \, P^perp y chevron.r = 0 . $]

正交分解立即给出

#numberedeq("174")[$ chevron.l x \, y chevron.r = norm(P x)^2 = r = sqrt(1 - 2 I_(*)) . $]

例如可把两个单位向量的公共部分放入同一个存储模，把各自其余部分送往两个正交模。重合和正交都允许。

若公共发生元保持投影的作用并与其对易，投影后的内积也保持。对无界发生元须核对各瞬时定义域由投影保持，并要求制备为满足演化方程的可微向量。这给出了可持续复查的制备约定。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/QuantumRecord.lean#L174")[Plate.equal] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/QuantumRecord.lean#L177")[Plate.amplitude] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/QuantumRecord.lean#L183")[Plate.read] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/QuantumRecord.lean#L229")[Plate.persistent]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 91　四臂如何给出两个谱值
写 $L \( u \, v \) = u P + v P^perp$。固定同批次测得的参数 $b gt.eq 0 \, g > 0$。以时钟补论的四臂接线和单位待机参数，取装置振幅与操作

#numberedeq("175")[$ d = L \( sqrt(b + 16 g) \, sqrt(b + g) \) \, quad B = L \( 1 \, - 1 \) . $]

控制器与时钟的振幅取

#numberedeq("176")[$ c = L \( - 3 sqrt(g) \, - 6 sqrt(g) \) \, #h(2em) k = L \( 2 sqrt(g) \, sqrt(g) \) . $]

利用 $P P^perp = 0$，装置、控制器、时钟、干涉四项的两个谱值依次为 $\( b + 16 g \, b + g \)$、$\( 9 g \, 36 g \)$、$\( 16 g \, 4 g \)$、$\( - 12 g \, 12 g \)$。两列分别相加，再按式（174）加权，

#numberedeq("177")[$ M = b + \( 53 - 24 r \) g . $]

两种制备给同一源。系数来自选定材料及接线，改变振幅就应重做标定。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/QuantumRecord.lean#L377")[Plate.circuit] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/QuantumRecord.lean#L388")[Plate.parts] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/QuantumRecord.lean#L403")[Plate.source] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/QuantumRecord.lean#L484")[Reading.prediction]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 92　读出不足时的偏差
#statement[#strong[定理 50　带误差的标定。] 将末端读数放入式（177），定义]

#numberedeq("178")[$ hat(M) = b + \( 53 - 24 r_j \) g \, quad r_j = sqrt(1 - 2 I_j) . $]

当且仅当接口充分，预报等于独立测量的源。即使不充分，仍有

#numberedeq("179")[$ 0 lt.eq M - hat(M) lt.eq 24 g sqrt(epsilon.alt \/ 2) . $]

#strong[证明。] 由定理 48 和 49，$r_j gt.eq r gt.eq 0$，并且

#numberedeq("180")[$ \( r_j - r \) \( r_j + r \) = epsilon.alt \/ 2 . $]

左边至少是 $\( r_j - r \)^2$。将根之差乘以 $24 g$ 即得误差界。又 $g > 0$，等读数等价于两根相同，即 $epsilon.alt = 0$。论证覆盖 $r = 0$ 的端点。

任一试验评分的 $D \( B \)$ 可代替上界中的下确界。因此有限的校验数据就可以给出保证，不必求出受限接口的精确最优评分。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L243")[Decoder.identity] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L249")[Decoder.limit] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L79")[Meter.matched] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L85")[Meter.error]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 93　反例四　完好传输仍能低估源
令 $x = e_0 \, med y = r e_0 + sqrt(1 - r^2) e_1$。只允许对角评分，令传输为恒等。在三维中可用与目标标记制备具有相同内积的酉等价来安装式（173）的投影。

分别最大化两项收益，最优对角元可取 $\( 1 - r^2 \) \/ \( 1 + r^2 \)$ 和 $- 1$。于是

#numberedeq("181")[$ I_j = frac(1 - r^2, 2 \( 1 + r^2 \)) < I_(*) #h(2em) \( 0 < r < 1 \) . $]

#graphic("network-decoder.svg")[图 8　左图比较完整和对角评分。右图实线为归一化低估量，虚线为式（179）的上界。]

这是可直接配方的有限维例子。Lean 核验一般定理，精确代数测试另核对本例数值。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L125")[Port.smaller] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L257")[Decoder.any] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L262")[Decoder.sharp]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 94　无限阵列的两个可达列
回到式（99）。用 $Z$ 方向的投影作标记。两种制备在该投影下的向量都等于 $Z \/ sqrt(2)$。其余部分沿 $e_0 \, e_1$，相互正交。因此

#numberedeq("182")[$ r = 1 / 2 \, #h(2em) I_(*) = 3 / 8 . $]

#statement[#strong[命题 51　可实施性。] 格点接口充分。]

#strong[证明。] 截断 $Z$ 所得有限列与头两个基向量组成的有限矩阵都在格点代数中。由截断的范数收敛，相关秩一算符也在其闭包中。特别是差

#numberedeq("183")[$ X_(*) = P_(x_0) - P_(x_1) $]

能在实际接口实现。由定理 48 即得结论。

该证明不需要任意有界算符都属于格点代数。只要两列能通过测试，即使其余无限多个方向受到限制，指定制备的最优收益也不会丢失。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePair.lean#L298")[Lattice.complete] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePair.lean#L315")[Lattice.accessible] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePair.lean#L337")[Lattice.marked] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePair.lean#L349")[Lattice.index]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 95　在反馈几何上复现实验
#statement[#strong[定理 52　同一标记的两种空间极限。] 在第 82 节两种反馈几何的任一种上，保持同一个入口和标签。把第 54 节四臂涨落用于末端。则对每个步号和链路，]

#numberedeq("184")[$ S = frac(3, 8 \( 1 + m \)) \, #h(2em) O = frac(3 m, 8 \( 1 + m \)) . $]

#strong[证明。] 定理 49 和命题 51 给出总和。对相同几何标签，允许的镜像评分已能得到全部基准收益。干涉代价由式（110）给出，代入式（5）的优化即可。

由反例二，对每个固定站点，足够晚以后有 $\( S \, O \) = \( 3 \/ 8 \, 0 \)$。沿式（111）的站点，则有

#numberedeq("185")[$ \( S \, O \) arrow.r \( 0 \, 3 \/ 8 \) . $]

因此反馈恢复了历史的可辨识性，空间上一致收敛仍然失败。两项的和在每个读数上都精确为 $3 \/ 8$。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridTest.lean#L53")[Instrument.ready] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridTest.lean#L56")[Instrument.setting] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridTest.lean#L72")[Instrument.signal] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridTest.lean#L102")[Instrument.limits]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 96　跨几何比较的定量代价
#statement[#strong[命题 53　同一供给的两种推断。] 阵列的实际接触均值由式（109）给定。把标记台的参数保持独立。式（178）在同一标签上复原实际均值的充要条件为]

#numberedeq("186")[$ b + 41 g = 4 pi . $]

选 $0 < g lt.eq 4 pi \/ 41$ 即可使 $b$ 非负。这一项是两套仪器之间的校准条件。它不由几何反馈产生。

在相同标定下，若改用两个不同的几何标签，式（165）给出 $I = 1 \/ 2$。于是

#numberedeq("187")[$ hat(M)_(upright(c r o s s)) = b + 53 g = 4 pi + 12 g . $]

过高的部分严格为正。这个偏差与反例四的方向相反。一个增加了可用的区分通道，另一个限制了可实施的量子评分。

两种效果都在传输严格保真的情况下出现。因此只检验称序和是否守恒，无法选择物质源的比较协议。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridTest.lean#L114")[Instrument.response] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridTest.lean#L120")[Instrument.excess] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L106")[Hybrid.distinct]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 97　从较早的标记预报后来的源
在一个标记实验中，让两向量按第 90 节的对易条件演化。参数 $b_t \, g_t$ 为由当时标尺确定的材料谱线。取 $s$ 时刻的充分接口，令 $i$ 为其末端称序和。

#statement[#strong[定理 54　跨时刻源律。] 对任一允许的时刻 $t$，]

#numberedeq("188")[$ M_t = b_t + \( 53 - 24 sqrt(1 - 2 i) \) g_t . $]

#strong[证明。] 共同自伴发生元使两制备内积的导数为零。由引理 46、定理 48 和 49，$i$ 等于后来的完全信息。投影条件保持，故可在后时刻使用式（177）。

若入口不充分，把右边看成估计值，误差可用 $24 g_t sqrt(epsilon.alt_s \/ 2)$ 控制。源的正性来自两条正谱线。要把源换成包含引力的总量，还要独立测量各向异性响应。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/QuantumRecord.lean#L547")[Lab.gain] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/QuantumRecord.lean#L551")[Lab.law] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L347")[Decoder.compare] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L377")[Decoder.load]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 98　一个可以被实验否决的力计
#strong[物理提议 E　双载荷力计。] 在同一位置装上两条可独立调节的虚位移臂。把法向载荷 $x$ 和剪切载荷 $s$ 以同一曲率单位表示，均取非负值。用无量纲力分量 $X \, Y$ 检验

#numberedeq("189")[$ X^2 + Y^2 = 1 \, #h(2em) X \, Y gt.eq 0 . $]

在单位剪切下，要求 $Y \( x \, 1 \) > 0$，在 $x > 0$ 时还要求 $X \( x \, 1 \) > 0$。定义比值 $H \( x \) = X \( x \, 1 \) \/ Y \( x \, 1 \)$，要求它在零点右连续。对每组载荷检验力矩关系

#numberedeq("190")[$ H \( x \) Y \( x \, s \) = s X \( x \, s \) . $]

最后按力针自己指出的方向，施加一次微小载荷变化。下一节规定须检验的导数。实验的输入只涉及局部角度与载荷，尚未给出任何能量表达式。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L23")[Force.Needle] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L30")[Needle.ratio] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L37")[Needle.Test]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 99　沿针尖方向的微扰
给定 $x > 0$，取 $A = X \( x \, 1 \) \, B = Y \( x \, 1 \)$。用实参数 $z$ 扫描

#numberedeq("191")[$ \( x_z \, s_z \) = \( x + z A \, 1 + z B \) . $]

检验 $F \( z \) = X \( x_z \, s_z \)$ 和 $L \( z \) = Y \( x_z \, s_z \)$ 两者在零点的导数都为零。这只约束从单位剪切起步的一种方向。其他方向允许发生转动。

#statement[#strong[引理 55　斜率由响应确定。] 在上述检验下，$H' \( x \) = 1$。]

#strong[证明。] 零点附近 $L$ 保持为正。由力矩关系，

#numberedeq("192")[$ H \( x + z A \) = \( 1 + z B \) F \( z \) \/ L \( z \) . $]

右边在零点导数为 $B A \/ B = A$。由 $A > 0$，可反解自变量，用 $z = \( u - x \) \/ A$ 求复合函数在 $u = x$ 的导数。所得斜率为一。

这样也推出了所需的可微性，无须另假设力矩函数可微。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L32")[Needle.pull] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L33")[Needle.deflect] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L51")[Needle.along] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L78")[Needle.slope]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 100　由一次参考读数固定整个响应
#statement[#strong[定理 56　力计的分类。] 全部通过测试的力计都有参数]

#numberedeq("193")[$ kappa = H \( 1 \) - 1 = H \( 0 \) gt.eq 0 . $]

记 $R = sqrt(\( kappa + x \)^2 + s^2)$，则

#numberedeq("194")[$ R X \( x \, s \) = kappa + x \, #h(2em) R Y \( x \, s \) = s . $]

#strong[证明。] 在正半轴上，引理 55 给出 $H \( x \) - x$ 的导数恒为零，故为常数。令 $x$ 从右趋零，利用连续性及分量非负得到第一式。

力矩检验使向量 $\( X \, Y \)$ 与 $\( kappa + x \, s \)$ 共线。二者分量非负，前者长度为一，故沿同一方向，得到第二式。若 $R = 0$ 则等式两边自动为零。

特别是参考点 $\( 1 \, 1 \)$ 处的两分量一旦测定，所有非零载荷下的力就已唯一确定。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L92")[Needle.offset] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L101")[Needle.origin] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L149")[Needle.vector] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L155")[Needle.identifies]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 101　每个非负参数都能通过检验
#statement[#strong[命题 57　实现。] 任取 $kappa gt.eq 0$，在 $R > 0$ 时使用式（194）给出的两个比值。唯一可能的奇点在 $kappa = x = s = 0$，此时取 $X = 1 \, Y = 0$。]

#strong[证明。] 长度、符号、力矩关系和参考比值可直接代入检验。沿第 99 节的路径，

#numberedeq("195")[$ \( kappa + x_z \, s_z \) = (1 + frac(z, R \( x \, 1 \))) \( kappa + x \, 1 \) . $]

括号内的系数在零点附近为正。归一化后力针方向保持不变，故两个导数都为零。由 $H \( 1 \) = kappa + 1$，读出的参数就是指定值。

因此这套局部测试有解且实际留下一个自由度。它也说明全套静态单轴数据未必足够。下文将计算这个自由度如何影响引力做功。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L178")[Standard.unit\_shear] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L187")[Standard.fixed] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L219")[Standard.test] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L256")[Standard.calibration]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 102　把力沿实际行程累加
#strong[定义 3　行程。] 以 $u in \[ 0 \, 1 \]$ 标记曲线 $x \( u \) \, s \( u \)$。载荷均非负且连续，开区间内可微，两条速度可连续延拓到端点。要求开区间内 $x + s > 0$。以相同的单位积分力分量，

#numberedeq("196")[$ W = integral_0^1 \[ X \( x \, s \) x' + Y \( x \, s \) s' \] thin d u . $]

这里 $u$ 是仪器调节参数，沿曲线改变的是试验载荷。这个过程中无需让宇宙沿另一条历史演化。

即使载荷在两端消失，积分仍有意义。由定理 56，开区间内被积函数连续，且单位长度条件给出

#numberedeq("197")[$ \| X x' + Y s' \| lt.eq \| x' \| + \| s' \| . $]

右边在闭区间上可积。力在个别端点的取值不影响积分。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L25")[Force.Stroke] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L43")[Stroke.read] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L83")[Stroke.speed] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L98")[Stroke.integrable]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 103　为何行程可以改变
#statement[#strong[定理 58　路径无关。] 同一力计在起点和终点载荷都相同的两条允许行程上，式（196）测得的做功相同。]

#strong[证明。] 在任意行程内部，由式（194），

#numberedeq("198")[$ R \( X x' + Y s' \) = \( kappa + x \) x' + s s' . $]

同时 $R > 0$。对半径的平方求导后消去 $2 R$，可见被积函数就是半径的导数。由于半径在两端连续，被积函数可积，微积分基本定理给出

#numberedeq("199")[$ W = R \( x \( 1 \) \, s \( 1 \) \) - R \( x \( 0 \) \, s \( 0 \) \) . $]

因此只需匹配两个端点，无需匹配中间步骤或速度。

这里先检验局部力，再推出可积的势差。路径无关性是可复核的预言。若两个合规行程的实测积分不一致，应当排查力矩关系、方向导数和仪器滞后。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L58")[Stroke.relation] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L64")[Stroke.derivative] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L105")[Stroke.difference] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L109")[Stroke.independent]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 104　零点、正性和存在性
用 $q$ 表示带符号的法向迹，$v gt.eq 0$ 表示方向离散度。力计从空载开始，终点载荷取 $\| q \| \, sqrt(v)$。有符号迹在这一步失去符号，须另行保存以核对场方程。

#statement[#strong[定理 59　空载基准。] 对每一对这些输入，存在且只存在一个做功读数]

#numberedeq("200")[$ w_kappa \( q \, v \) = sqrt(\( kappa + \| q \| \)^2 + v) - kappa . $]

#strong[证明。] 即使两项载荷都为零，也有允许的测试行程

#numberedeq("201")[$ x \( u \) = u \| q \| + u \( 1 - u \) \, #h(2em) s \( u \) = u sqrt(v) . $]

代入定理 58，起点半径为 $kappa$。计算终点半径即得。由非负性，读数至少为 $\| q \|$，且恰在 $q = v = 0$ 时为零。

空载行程给出了可复现的零点。将这个做功量用作宇宙能量仍是一条物理假说。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L118")[Stroke.route] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L151")[Needle.absolute] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L170")[Needle.unique] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L173")[Needle.positive\_work]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 105　反例五　法向标定不能决定剪切做功
令两只通过测试的力计具有不同的非负参数。若 $v = 0$，两者始终读出 $\| q \|$。若 $v > 0$，将式（200）有理化，

#numberedeq("202")[$ w_kappa - \| q \| = frac(v, sqrt(\( kappa + \| q \| \)^2 + v) + kappa + \| q \|) . $]

分母严格递增。故对每个非零剪切载荷，两只力计的读数都不同。

#graphic("network-work.svg")[图 9　固定法向载荷为一。左图为力分量，右图为不同参考参数下的行程积分。]

用相同的称序和及相同的几何读数，仍需补充一个方向响应标准。第 100 节的参考点足以完成这一步。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L179")[Needle.anisotropic] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L193")[Needle.reference\_matters] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceReading.lean#L142")[Force.range]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 106　作用量端点项为何消失
若力计由虚功试验实现，令 $A_j \( x \, s \; r \)$ 为给定载荷下的作用量，$j = 1 \, 2$ 标记两种模式。改变内部位移 $r$，保持各次试验的端点配置 $a_j \, b_j$ 不动。要求相应导数存在。取

#numberedeq("203")[$ X = partial_r A_1 \|_(r = 0) \, #h(2em) Y = partial_r A_2 \|_(r = 0) . $]

#statement[#strong[命题 60　端点项不变性。] 对任意实值函数 $F$，变换]

#numberedeq("204")[$ A_j mapsto A_j + F \( b_j \) - F \( a_j \) $]

保持两分量和每个行程的做功。因为对每个固定载荷，增加的项与 $r$ 无关，所以导数不变。允许端点随载荷或模式改变。

这里只对试验内部的变分求导。若同时移动端点，证明将缺少关键条件。推导没有使用正则哈密顿量、净引力通量或无穷远处的光线散射。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceReading.lean#L33")[Assay.needle] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceReading.lean#L40")[Assay.unchanged] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceReading.lean#L43")[Assay.work] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceReading.lean#L46")[Assay.measured]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 107　用称序读数复原两个力分量
以布洛赫向量 $\( Y \, 0 \, X \)$ 制备探针，单位长度条件使它成为纯态。选总收益 $i > 0$ 的校验实验。对于任一泡利读数 $T$，在无镜像限制的校验台上测量四组偏置，

#numberedeq("205")[$ D \( a \, l \) = i \/ S \( a \, l \) - 1 \, quad a \, l in { - 1 \, 1 } . $]

#statement[#strong[命题 61　量子反演。] 取]

#numberedeq("206")[$ macron(T) = 1 / 8 sum_(a \, l = plus.minus 1) a l D \( a \, l \) . $]

由式（4）及（7），$D$ 是偏移后的二次代价。两次奇部提取只留下 $2 a l$ 乘以 $T$ 的均值。故 $macron(Z) = X \, med macron(X) = Y$，其中横线下字母为泡利矩阵。在单位双载荷下，

#numberedeq("207")[$ kappa = macron(Z) \/ macron(X) - 1 . $]

若原始制备的称序和为零，不能直接作此除法。可另设一对有正收益的参考制备。力针到探针的转换本身须经检验。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Controller.lean#L235")[Bench.first] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceReading.lean#L66")[Qubit.pure] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceReading.lean#L85")[Qubit.observed] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceReading.lean#L91")[Qubit.calibrates]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 108　误差带怎样随力计标定传递
在单位双载荷下，两分量的报告值为 $A \, B$，绝对误差都不超过 $delta < B$。设

#numberedeq("208")[$ k_(-) = max (0 \, frac(A - delta, B + delta) - 1) \, #h(2em) k_(+) = frac(A + delta, B - delta) - 1 . $]

#statement[#strong[定理 62　力计误差。] 真实参数落在 $\[ k_(-) \, k_(+) \]$。对每个载荷，]

#numberedeq("209")[$ w_(k_(+)) lt.eq w_kappa lt.eq w_(k_(-)) \, quad w_(k_(-)) - w_(k_(+)) lt.eq k_(+) - k_(-) . $]

#strong[证明。] 用分母为正的两个极端比值夹住第 107 节的商，然后应用定理 56 的非负性。若误差为零，区间退化为实测参数。

由式（202）及零剪切情形，读数随参数不增。式（200）中的根式却随参数不减。两式相减即得宽度界。

当误差覆盖零分母时，本检验无法给出有限上界。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceReading.lean#L117")[Trial.certified] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceReading.lean#L134")[Trial.exact] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceReading.lean#L142")[Force.range] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceReading.lean#L157")[Force.forecast]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 109　几何载荷从哪里来
固定物质标号及正交法向。设 $H$ 是以固有时间测得的对称方向伸缩率张量，$cal(C)$ 是三维截面曲率作用在对偶空间中的矩阵。此处 $H$ 的张量记号取代第 98 节的标量比。取

#numberedeq("210")[$ J = cal(C) + "cof" H \, quad q = "tr" J \, quad v = 6 / 5 norm(J - q upright(bold(1)) \/ 3)_F^2 . $]

在正交标架中，$q$ 等于空间标量曲率的一半加上三个主伸缩率的两两乘积之和。爱因斯坦法向方程给出

#numberedeq("211")[$ q = Lambda + gamma rho \, quad gamma = 8 pi G > 0 . $]

这里 $rho$ 是法向测得的非真空总密度。装置、控制器和钟已在其内，不得再相加。空间应力与动量还要用其余场方程检验。

式（210）计入速率的乘积。即使体积变化率相同，两个张量也可以给出不同的剪切载荷。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Controller.lean#L272")[CellData.mass] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FieldWork.lean#L28")[Optics.channel] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FieldWork.lean#L41")[Optics.scalar] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FieldWork.lean#L52")[Optics.angular]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 110　直接从称序测出迹与离散度
在式（4）中置 $X = q upright(bold(1)) \, med R = v$，保留联合源 $T$。使用充分的单标签校验台，先在合臂时取得正的称序和 $i$。令

#numberedeq("212")[$ A \( a \) = i \/ S \( a \, 0 \) - 1 . $]

第二个自变量是读出耦合。把它调成零时，改变的是评分，不移走物理源。由式（7），$A \( a \) = \( q + a \)^2 + v$。

#statement[#strong[定理 63　载荷反演。] 三档偏置给出]

#numberedeq("213")[$ q = frac(A \( 1 \) - A \( - 1 \), 4) \, #h(2em) v = A \( 0 \) - q^2 . $]

#strong[证明。] 两个平方相减保留线性项，再用零偏置扣除迹的平方。代回式（200）即得独立力计的读数。

该方法可用标尺和截面曲率的直接读数作对照。若要跨时刻预报，仍需给出后时刻的方向数据，或求解它们的动力学。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FieldWork.lean#L39")[Optics.sum] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FieldWork.lean#L55")[Optics.mean] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FieldWork.lean#L59")[Optics.rest] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FieldWork.lean#L63")[Optics.read]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 111　从局部行程到整体报告
#strong[标定约定。] 在同一物质切片上，以 $1 \/ gamma$ 将空载起步的做功换为密度。对每个区域按其固有体积累加。这个单位选择使各向同性、零真空常数、非负源情形的读数与物质密度一致。

#statement[#strong[定理 64　报告的唯一性。] 固定力计及几何输入，所有合规的报告都有同一个值]

#numberedeq("214")[$ E_kappa \( t \) = 1 / gamma integral_(Sigma_t) w_kappa \( q_t \( x \) \, v_t \( x \) \) thin d V_t \( x \) . $]

#strong[证明。] 定理 59 在每点给出唯一可实现的局部功。以这些值作报告，积分存在于扩展非负实数中。反过来，任何报告都必须逐点采用相同值。定理 63 允许用称序试验取得这两个输入。

物理积分取可测场。形式化的非负下积分还能用于更一般的函数。这里的唯一性以已指定的仪器和切片为限。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FieldWork.lean#L77")[Plate.reports] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FieldWork.lean#L84")[Plate.value] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FieldWork.lean#L95")[Plate.unique] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FieldWork.lean#L132")[Plate.instrument]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 112　足够的输入与仍缺的输入
至此可在同一截面作两次独立检验。

#strong[几何组。] 用方向标尺、邻近曲率及其时间变化得到式（210），或用三档偏置得到式（213）。从这组数据可以计算做功。只要力计参数已知，无需知道标记态怎样制备。

#strong[源组。] 用更早时刻的末端收益与后时刻的标尺，按定理 54 预测合源。再用密度和法向约束得到 $q_t$。这一步不需要后时刻的实测源。

#strong[剩余输入。] 若只用源组，还缺 $v_t$。标量约束仅决定迹。为此，对角化 $J$，取其三个本征值 $w_i$。由平方展开，

#numberedeq("215")[$ v = 2 / 5 sum_(i < j) \( w_i - w_j \)^2 . $]

在非静态空间中，这一项可以直接依赖各方向的瞬时速率。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L474")[Field.equality] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L857")[Survey.trace] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L149")[Survey.values]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 113　三环面上的材料与压力
取时钟补论第 55 至 58 节的平直三环面模型，$gamma = 1 \, Lambda = 0$，坐标周期均为一。用法向固有时记三个周期为 $a_i > 0$，并写

#numberedeq("216")[$ h_i = dot(a)_i \/ a_i \, quad y_i = 1 \/ a_i \, quad V = a_1 a_2 a_3 . $]

取一次充分接口的读数 $i_0$，用两条仿射谱线。把材料参数的系数分别记作 $B_j \, G_j$，则由式（188）

#numberedeq("217")[$ C = 53 - 24 sqrt(1 - 2 i_0) \, #h(2em) M = sum_(j = 0)^3 \( B_j + C G_j \) y_j \, quad y_0 = 1 . $]

保持标记不变，逐条虚伸长，得到三个压强

#numberedeq("218")[$ p_i = - a_i / V partial_(a_i) M = frac(\( B_i + C G_i \) y_i, V) . $]

沿实际演化 $C$ 已由标记守恒固定。由链式法则有 $dot(M) = - V sum_i h_i p_i$。这是物质源的功率，整体几何做功还包含另一项。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L88")[Rule.virtual] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L163")[Periods.predict] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L172")[Periods.derivative] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L227")[Periods.work]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 114　为什么可以沿解使用法向约束
设 $theta = sum_i h_i \, med rho = M \/ V$。取空间演化方程

#numberedeq("219")[$ dot(h)_i = - theta h_i + p_i + 1 / 2 \( rho - sum_j p_j \) . $]

#statement[#strong[引理 65　约束传播。] 若任一初始时刻有 $q = rho$，则连通演化区间内处处相等。]

#strong[证明。] 空间平直，式（210）给出 $q = sum_(i < j) h_i h_j$。代入式（219），再分别对源密度求导，

#numberedeq("220")[$ dot(q) = - 2 theta q + theta rho - sum_i h_i p_i \, #h(2em) dot(rho) = - theta rho - sum_i h_i p_i . $]

故 $V^2 \( q - rho \)$ 的导数为零。该量初值为零，且 $V > 0$，结论成立。回代还可核对所有空间分量及混合分量。

这里不要求 $M$ 守恒。相反，上一节由材料作功得到的变化率用于证明。由于标记谱线给出 $M > 0$，三条速率同时为零与本模型的约束不相容。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L180")[Periods.physical] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L199")[Periods.pair] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L211")[Periods.einstein] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L296")[Periods.no\_rest]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 115　从终端称序到含引力的三轴做功
#statement[#strong[定理 66　三轴预报。] 在第 113、114 节条件下，用固定标签的混合阵列测得 $i_0$。以充分接口保证源读出。力计通过第 98、99 节的实验。令]

#numberedeq("221")[$ w = \( h_2 h_3 \, h_3 h_1 \, h_1 h_2 \) \, #h(2em) v = 2 / 5 sum_(i < j) \( w_i - w_j \)^2 . $]

则每次报告都有同一有限值，满足

#numberedeq("222")[$ E_kappa = sqrt(\( kappa V + M \)^2 + V^2 v) - kappa V gt.eq M > 0 . $]

#strong[证明。] 由定理 49 和 54 得到式（217）的 $M$。引理 65 给出 $q = M \/ V$。式（210）中的余子式有三个本征值 $w_i$，由式（215）得到离散度。对均匀胞使用定理 59 和 64，再将正体积移入根号。

当 $i_0 > 0$，还可以用这个同一读数归一化命题 61 的两组量子试验，独立消去未知的力计参数。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/DirectionalWork.lean#L51")[Dynamic.relation] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/DirectionalWork.lean#L80")[Dynamic.prediction] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L96")[Meter.relation] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L107")[Meter.actual]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 116　固定迹与体积仍能改变做功
由定理 66，

#numberedeq("223")[$ \( E_kappa - M \) \( E_kappa + M + 2 kappa V \) = V^2 v . $]

在正迹条件下，三个乘积相等就要求三个伸缩率相等。取 $V = 1$，对任意 $r > 0$ 令

#numberedeq("224")[$ h_1 = h_2 = r \, #h(2em) h_3 = \( 3 - r^2 \) \/ \( 2 r \) . $]

此时 $q = 3$ 恒定，$v = 9 \( r^2 - 1 \)^2 \/ 5$。这是同一事件的可选初值。不同曲线上的点未必在同一条解上。

#graphic("network-axes.svg")[图 10　两个相同的方向和一个不同的方向给出固定的迹。右图比较两只力计在相同几何数据上的额外做功。]

因此用体积和源替代全部三轴数据，会在第 115 节的预报中删去可测的差值。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L266")[Periods.shear] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/DirectionalWork.lean#L36")[Dynamic.value] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L179")[Needle.anisotropic]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 117　再求一次时间导数需要什么
在式（222）中固定 $kappa$。记 $D = sqrt(\( kappa + q \)^2 + v) > 0$。由于法向迹严格为正，式（214）可直接求导，

#numberedeq("225")[$ dot(E)_kappa = theta E_kappa + V thin frac(2 \( kappa + q \) dot(q) + dot(v), 2 D) . $]

对循环下标 $i \, j \, k$，由式（219）取 $d_i = dot(h)_i$，则 $dot(w)_i = d_j h_k + h_j d_k$。进一步有

#numberedeq("226")[$ dot(v) = 12 / 5 (w dot.op dot(w) - q dot(q) \/ 3) \, #h(2em) dot(q) = - theta q - sum_i h_i p_i . $]

因而闭合的功率公式使用当前尺度、伸缩率、初始收益和材料导数。其中三个主压强由式（218）给出。更换材料晶格时，瞬时的 $M$ 和 $q$ 可能保持，斜率却会改变。

若三个方向乘积相等，此时 $v = dot(v) = 0$，整体功率退化为物质源功率。一般情况下，定理 66 给出了状态关系，功率还用到了空间演化方程。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L227")[Periods.work] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L311")[Periods.power] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L278")[Periods.powered]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 118　两类误差可以分别控制
用同一几何数据，将式（222）的源改为式（178）的预报，记结果为 $Y \( k \)$。令 $e = 24 g_t sqrt(epsilon.alt_s \/ 2)$。假定第 108 节的参考误差带覆盖真实力针。

#statement[#strong[定理 67　联合区间。] 即使接口不充分，仍有]

#numberedeq("227")[$ Y \( k_(+) \) lt.eq E_kappa lt.eq Y \( k_(-) \) + e . $]

该区间宽度至多为

#numberedeq("228")[$ V \( k_(+) - k_(-) \) + e . $]

#strong[证明。] 固定力计时，式（222）随非负源严格递增。根式为平面向量的长度，反三角不等式使读数差至多为源差。由定理 50 得到区间中的 $e$。再对单位体积读数使用定理 62，乘以体积即得。

若力计参数精确，则预报与实测相等当且仅当入口充分。这里使用了实际源严格为正，真空项改变符号时需另作处理。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L294")[Network.response] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L397")[Decoder.directional] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/DirectionalWork.lean#L102")[Dynamic.drift] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/DirectionalWork.lean#L116")[Dynamic.interval]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 119　连续物质标号与各方向速率
对每个物质标号 $x$ 及方向 $d$ 给出正的固有长度 $L_t \( x \, d \)$ 和正的钟速 $N_t \( x \)$。在取样时刻由标尺场选六个能还原对称张量的方向。微分时保持方向标签不动，测

#numberedeq("229")[$ r_d \( t \, x \) = frac(1, N_t \( x \)) frac(d, d u) log L_u \( x \, d \)\|_(u = t) . $]

空间曲率及固有体积由整张长度场决定。将重建的伸缩率代入式（210）。每点安装第 97 节的标记。让 $n_t \, b_t \, g_t$ 分别为非负数量密度、非负基准、正谱线参数，均由长度场按固定规则确定。

设非真空密度等于数量密度乘以当地合源，且法向约束成立。输入是一次实测的称序和场 $i \( x \)$，

#numberedeq("230")[$ m_t = b_t + \( 53 - 24 sqrt(1 - 2 i) \) g_t \, #h(2em) q_t^i = Lambda + gamma n_t m_t . $]

局部标记的保持是额外要求。系统内部交换可能破坏它。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L814")[Rulers.Survey] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L848")[Survey.signal] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L857")[Survey.trace] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L867")[Survey.total]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 120　整场怎样使用同一批初始读数
取同一参考时刻 $s$。在每个物质点，用一个合规的混合阵列和充分的单标签接口取得第 119 节所用的 $i \( x \)$。定义

#numberedeq("231")[$ cal(E)_t \( i \) = integral_(Sigma_t) frac(w_kappa \( q_t^i \, v_t \), gamma) thin d V_t . $]

#statement[#strong[定理 68　实际末端场到整体做功。] 一个数值 $e$ 是时刻 $t$ 的整体做功报告，当且仅当]

#numberedeq("232")[$ e = cal(E)_t \( i \) . $]

#strong[证明。] 定理 49 将末端读数等同于入口评分。定理 48 的充分性使它等于完全制备的读数。由定理 54，式（230）中的源是时刻 $t$ 实际的合源。法向方程使 $q_t^i = q_t$。保持实际方向离散度不变，逐点应用定理 59，再用定理 64 得到等价性。

先验数据中没有未来的合源或未来的做功值。未来几何的获得需要额外的观测或动力学。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L474")[Field.equality] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L479")[Field.amount] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L149")[Survey.values] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L160")[Survey.motion]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 121　各方向静止时的严格守恒
#statement[#strong[定理 69　静态守恒。] 在定理 68 的同一组物质标号上，取连通开时间区间。静态的全部假设为对每个位置、每个方向和区间内每个时刻有]

#numberedeq("233")[$ partial_t L_t \( x \, d \) = 0 . $]

则任意两个时刻的力计报告唯一且相同。在有限的情形，

#numberedeq("234")[$ E_kappa \( s \) = cal(E)_s \( i \) = cal(E)_t \( i \) = E_kappa \( t \) . $]

#strong[证明。] 两端等式由定理 68 给出。由中值定理，每条标尺恒定。故长度场、曲率、体积、谱线与数量密度不变。所有法向伸缩率为零，即使钟速随时空变化也成立。将固定的早期输入场代入式（230），迹的预报相同，方向离散度也相同。积分给出中间等式。

没有假设时间平移对称。若两个积分都为无穷，则不能报告有限的守恒能量。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L888")[Survey.stationary] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Capture.lean#L453")[Recorder.fixed\_label] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L483")[Field.static] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L153")[Survey.static]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 122　用直接几何计算复核逻辑
定理 69 的证明可以用直接计算复查。若给定式（214）的仪器定义和完整几何，则由式（233）直接知道

#numberedeq("235")[$ J_t = cal(C)_t = cal(C)_s = J_s \, #h(2em) d V_t = d V_s . $]

所以做功相等。此处连标记态也没有使用。这说明称序守恒在前一个证明中承担的角色是把早期量子试验与不同截面的实际源连接起来。对固定标尺的纯几何报告，另有充分的证明。

#strong[紧空间检验。] 对标记圆三球，若两个事件半径相同，且材料函数只依赖半径，式（188）在两次给出相同的 $M$。零真空、$gamma = 1$ 时，由各向同性及法向约束，

#numberedeq("236")[$ E_kappa = M = 6 pi^2 a \( 1 + dot(a)^2 \) . $]

相同半径使能量相同还用到了相同标记及材料。只给定半径并不能在不同解之间确定速率。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FieldWork.lean#L84")[Plate.value] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FieldWork.lean#L107")[Plate.static] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L124")[Meter.rigid]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 123　非紧空间中的接口误差
在第 119 节的每一点允许接口不充分。以 $A \, B$ 表示实际末端数据的预报和直接几何报告。误差积分为

#numberedeq("237")[$ Delta = integral 24 n_t g_t sqrt(epsilon.alt_s \/ 2) thin d V_t . $]

#statement[#strong[定理 70　空间误差。] 当误差带可测时，不论 $Lambda$ 的符号，]

#numberedeq("238")[$ A lt.eq B + Delta \, #h(2em) B lt.eq A + Delta . $]

若 $Delta$ 有限，两个报告同时有限或同时发散。若 $Lambda gt.eq 0$，即使误差积分发散，仍有

#numberedeq("239")[$ A lt.eq B lt.eq \( 53 \/ 29 \) A . $]

#strong[证明。] 用反三角不等式两次，式（200）对带符号的迹为一阶利普希茨函数，常数为一。应用定理 50 及式（230），逐点估计后积分。非负真空项下，两迹非负。由两条谱线，真值至多为低估值的 $53 \/ 29$ 倍。结合做功至少等于迹及上述误差界，即得比值估计。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L491")[Field.prediction] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L553")[Field.integrated] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L566")[Field.same\_domain] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L603")[Field.finiteness]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 124　什么空间衰减才足够
#statement[#strong[定理 71　有限性判据。] 在定理 68 的条件下，设下列非负函数可测，]

#numberedeq("240")[$ A = \| q_t^i \| \, #h(2em) B = frac(v_t, kappa + sqrt(v_t)) \, $]

分子为零时取 $B = 0$。总量有限当且仅当两项分别在固有体积下可积。

#strong[证明。] 由式（202）有上界 $w_kappa lt.eq A + B$。由 $v_t = B \( kappa + sqrt(v_t) \) gt.eq kappa B + B^2$ 及 $\( A + B \)^2 \/ 4 lt.eq \( A^2 + B^2 \) \/ 2$，比较 $R^2$ 与 $\[ kappa + \( A + B \) \/ 2 \]^2$ 即得

#numberedeq("241")[$ 1 / 2 \( A + B \) lt.eq w_kappa \( q_t^i \, v_t \) lt.eq A + B . $]

积分即得。只要扫描的推前测度是实际体积，而且仪器对常值区域按体积计量，对不交区域可加并保递增极限，先在简单函数上核对，再取极限，所有扫描都得到同一结论。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FieldWork.lean#L115")[Plate.convergence] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L917")[Survey.finite] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L908")[Survey.scan] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridWork.lean#L99")[Reading.scan]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 125　反例六　反馈圆柱上的无穷做功
回到式（116）的平移圆柱。允许中心随同一反馈协议移动，所有方向的固有长度仍不变。截面为单位二球，轴向平直，故

#numberedeq("242")[$ J = "diag" \( 1 \, 0 \, 0 \) \, quad q = 1 \, quad v = 4 \/ 5 . $]

用式（186）标定一次同标签实验，取 $gamma = 1 \, Lambda = 0$。由命题 53，量子合源除以单位轴长的体积 $4 pi$，恰好预报出法向密度一。对任意可测的轴向区域 $B$，

#numberedeq("243")[$ E_kappa \( B \) = 4 pi (sqrt(\( kappa + 1 \)^2 + 4 \/ 5) - kappa) \| B \| . $]

系数为有限正数。每个有限正长度区域给出有限正值，且严格守恒。整个空间的积分等于无穷。即使只取越来越长的有限区域，报告也没有共同的有限上界。

这个空间满足有限时间的因果覆盖和单杆反馈检验。它没有满足定理 71 的衰减条件。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridWork.lean#L35")[Reading.physical] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridWork.lean#L146")[Instrument.forecast] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridWork.lean#L152")[Instrument.conclusion] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridWork.lean#L80")[Reading.convergence]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 126　有限守恒的钟粒子数也不够
#statement[#strong[定理 72　两个极限共存。] 按单位角向因子计量，钟粒子数有限且守恒。与此同时，反例六的整体报告为无穷。]

#strong[证明。] 令 $y = x - a \( t \)$，钟粒子密度等于横向压强。直接求原函数，

#numberedeq("244")[$ integral_(- R)^R frac(d y, \( 1 + y^2 \)^2) = arctan R + frac(R, 1 + R^2) arrow.r pi / 2 . $]

平移保持积分。另一方面，式（243）中的区间长度为 $2 R$。

#graphic("network-tails.svg")[图 11　左图的钟粒子数趋向有限值。右图用单位轴长做功归一化，整个报告随窗口线性增长。]

不能由一种局部守恒密度的空间衰减推断另一种密度也有可积尾部。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FiniteClock.lean#L61")[Population.exact\_count] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FiniteClock.lean#L73")[Population.calibrated] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FiniteClock.lean#L81")[Population.no\_upper] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FiniteClock.lean#L94")[Population.coexist]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 127　如何试验局部作用界
#strong[先测接触。] 在固定固有时窗内，分别记录操作臂、控制器、时钟和合臂的期望。对两种试验接线重复测量，扣除共同基线得到工作振幅的配对。用累计相位测 $\| f \|$，避免终态只能分辨模周期的转角。

#strong[交叉检验。] 若能读取臂标记，用式（26）的分辨度检查指针界。再测反向形变的二阶响应及波速。若样品通过提议 A、B，却违反式（39），就应当同时检查局部因果性与载荷账目。

#strong[明确量词。] 对具体局部观测，按延迟回溯出相关链路，再用式（54）计算一个界。换站点时应重新计算。反例二说明，把这个数直接复制到整个非紧空间会失败。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L176")[Trials.bound] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ElasticClock.lean#L179")[Elastic.certificate] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrainClosure.lean#L57")[Edge.necessary] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L581")[Array.strength]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 128　怎样证伪历史恢复
#strong[第一步。] 选择一根测杆，同时测量压强及空间导数。用式（120）还原带符号的位置，再由载流求速度。只读一个无符号钟速不够。若空间原点无物质标记，平移本身可能只是重贴坐标标签。

#strong[第二步。] 保持同一反馈协议，在不同位置核对两端口响应，再按式（139）放大时刻误差。观测间隔越大，对早期读数精度的要求越高。

#strong[第三步。] 对固定历史，分别实施有限区域的传输及逆操作。比较不同穷尽得到的局部期望。定理 41 针对整套可用评分。只测少数探针，即使完全符合预测，也不足以证明整套变换可逆。

反例三在第二步失效，反例一在第三步失效。由此可以独立查找两类失效机制。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SmoothLoss.lean#L165")[Moving.loss] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L136")[Drive.same] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L98")[Carriers.identifies] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L141")[Family.determines]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 129　对整体能量的三种核对
#strong[材料核对。] 让标记态通过指定几何上的同一接口，校验两列误差。独立测量两条材料谱线和一个较晚时刻的合源，比较式（188）与定理 50 的误差带。不要用后时刻的合源拟合预测该值的参数。

#strong[力计核对。] 测定单位双载荷的方向，再用至少两条行程预报相同终点的做功。重复前后交换两个分量的测量次序，以检查滞后。若不一致，定理 58 的实验前提需要复查。

#strong[空间核对。] 固定观察者与切片，扩大取样区域。用第 124 节的两项分别检验尾部。只在有限区域看见平台，不能排除更远处出现新的贡献。更换切片会同时改变法向及体积，是另一个问题。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L85")[Meter.error] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L107")[Meter.actual] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L153")[Survey.static] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FiniteClock.lean#L94")[Population.coexist]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 130　哪些结论交给了 Lean
本补论的 #link("https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/NETWORK.proofs.md")[42 个模块] 含 745 条逐名登记的定理。形式化对象包括复星代数、希尔伯特空间、光程积分、微分方程、无限乘积和非负积分。每节末的链接通向源码中相应声明。

#strong[物理输入。] 干涉接线、波动方程、因果传播与材料响应是实验前提。Lean 证明这些前提的数学后果。它也验证明确反例中的数据。一个形式化的模型存在，不等于已有材料实现了全部提议。

#strong[场方程。] 引力部分使用指定度规和正交标架中的曲率计算。独立符号程序另从坐标度规求逆、联络和里奇张量。两者都限于给定解类。任意流形上的爱因斯坦物质初值问题没有被形式化。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Unmarked.lean#L118")[Machine.history] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L93")[Carriers.path] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L136")[Drive.same] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L107")[Meter.actual]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 131　重放与公理依赖
#strong[环境。] 本次网络核验使用 Lean 4.24.0 和仓库锁定的 Mathlib。对前四份补论和本补论合计 58 个文件，先在新的临时目录生成目标文件，警告按错误处理。逐条核对公开定理的公理报告。

#strong[重放。] #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkAudit.lean")[内核程序] 在只导入上游依赖的环境中重放 815 个项目模块中的 21,052 个声明。其中 14,432 个是定理常量，包括自动生成的项。一个与上游相同的定理改名后再次检查。

#strong[公理。] 传递依赖仅出现命题外延、经典选择与商类型可靠性。见 #link("https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/NETWORK.txt")[完整输出] 及 #link("https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/NETWORK.proofs.md")[逐定理索引]。每行链接到对应声明与依赖报告。本次统计止于网络补论。后续扩展另列累计规模。
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 132　核查证明真正经过的步骤
#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/check_network.py")[核验程序] 从证明项提取依赖图。143 个根结论覆盖全部 745 条登记定理。核对 10,567 个本补论内的可达对和 44 个通向旧证明的指定目标，共 10,611 对。另对其中 75 个关键结果逐一指定了 254 项内部依赖。

#strong[排除检验。] 75 组共排除 4,949 个不应到达的目标。例如，力计检验不能调用做功定理。检查针对实际证明项的可达性。它不能排除在物理前提中换个名称重述结论，仍需检查每条前提的实验含义。

#strong[截断。] 四个构造各需两条运动学依赖。删除载流转成路径的证明后，这八条联系必须全部消失。由此查出绕过该构造的直接引用。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L78")[Carriers.velocity] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L93")[Carriers.path] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L50")[Hybrid.Family] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L32")[Hybrid.Meter]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 133　用错误副本检验核验程序
#strong[41 次应当失败的核验。] 只对测试副本改动信息，逐次检查失败原因。一次把定理移到错误模块，一次加入额外公理。另切断 12 条关键路径，加入 18 条禁止依赖，删除一次运动学证明并构造八条绕行。所有改动均被拒绝。

例如，故意让标定实验依赖预报定理，就应触发排除检验。修改的是解析后的报告或依赖图。原始证明和内核环境保持原样。

#strong[独立精确计算。] #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/network_cases.py")[符号程序] 进行 79 组共 5,374 项正向核对，并检出 19 组共 460 个反向样例。内容包括非对易矩阵、光程与时空场方程、两列误差和虚功。样例计数与定理计数分开。
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 134　怎样复现验证
从仓库的验证目录开始。首次使用先按 #link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/README.md")[环境说明] 安装对应工具链。在该目录中运行

#commands[
```sh
python -m pip install -r requirements.txt
cd formal
lake exe cache get
lake build SymmetryOrder
cd ..
python check_network.py --lean
```
]

省略 Lean 选项只会运行源码清单与有限算例。带选项的成功运行最后输出 NETWORK VERIFICATION PASSED。核对 #link("https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/NETWORK.txt")[运行记录] 时可按定理全名定位。

#commands[
```sh
python network_plot.py --check
node check_network.mjs
python check_network_editions.py --pdf
```
]

后面三项分别检查 #link("https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/network_plot.py")[插图]、#link("https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/check_network.mjs")[实验公式] 和 #link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/check_network_editions.py")[中英文版本]。可单独下载 #link("https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/network.html")[实验页]，离线打开。六个面板的数值回归包含 168,321 个样本和 1,000,758 次比较。浮点比较不用于证明无限极限。
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 135　对最初问题的回答
#strong[能否用同一物理量？] 可以在给定制备和评分规则下，用均方预测收益同时度量两份信息。镜像限制给出操作意义，四臂代价使实际反作用进入两份优化。定理 41 给出一类严格守恒的联合实验。

#strong[能否仅凭隔离？] 反例一和三分别阻断无条件的量子极限和历史可辨识性。对所给介质，关闭外口、因果传播和局部本构共同给出作用界。单杆反馈再排除平移历史汇合。

#strong[能否预言能量？] 标记和力计检验把实际读数接到式（222）和（231）。静态定理 69 与动态定理 66 均未假设时间平移对称或能量守恒。反例四至六说明，读出、标定和空间有限性仍需分别论证。
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 136　下一步要做的物理检验
#strong[反作用。] 这里把操作源的一阶矩和应力响应放入几何，把关联和二阶涨落放入评分。若涨落也驱动几何，时钟、控制器和引力将共同变化。须重做因果覆盖和历史检验。已有随机引力理论提供背景 \[8\]。

#strong[分辨率。] 两段历史在每个有限时刻可辨，也可能越来越难区分。反例二还提示，应当给远处测站取样权重，区分逐点收敛与探测器实际收到的极限。

#strong[总量。] 固定切片后的扫描无关性没有解决更换切片的问题。#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/CALIBRATION.md")[配套补论]研究参考钟、扫描权重、力计倍增检验和引力切片，并用具有各向异性应力的解检验功率。

#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/paper.md")[主论文]　#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/CONTROL.md")[上一份补论]　#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/README.md")[读者指南]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt,refs:true)[
= 137　参考文献　读出与强度
文献 \[1,2\] 给出平方损失估计与统计距离的背景。第 88 节只比较两向量上的最优收益。完整的编码恢复 \[3\] 和量子速度极限 \[4\] 处理不同问题。

#strong[\[1\]] S. Personick. Application of quantum estimation theory to analog communication over quantum channels. #emph[IEEE Transactions on Information Theory] #strong[17], 240--246 (1971). #link("https://doi.org/10.1109/tit.1971.1054643")[DOI]

#strong[\[2\]] W. K. Wootters. Statistical distance and Hilbert space. #emph[Physical Review D] #strong[23], 357--362 (1981). #link("https://doi.org/10.1103/physrevd.23.357")[DOI]

#strong[\[3\]] Emanuel Knill, Raymond Laflamme. Theory of quantum error-correcting codes. #emph[Physical Review A] #strong[55], 900--911 (1997). #link("https://doi.org/10.1103/physreva.55.900")[DOI]

#strong[\[4\]] Sebastian Deffner, Steve Campbell. Quantum speed limits: from Heisenberg's uncertainty principle to optimal quantum control. #emph[Journal of Physics A: Mathematical and Theoretical] #strong[50], 453001 (2017). #link("https://doi.org/10.1088/1751-8121/aa86c6")[DOI]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt,refs:true)[
= 138　参考文献　介质与时钟
第 15 节的局部波动试验借助相对论弹性的思路 \[5\]。文献 \[6,7\] 讨论物理时钟，文献 \[8\] 讨论应力涨落对几何的影响。本文的振幅与接线另行给出。

#strong[\[5\]] Brandon Carter, H. Quintana. Foundations of general relativistic high-pressure elasticity theory. #emph[Proceedings of the Royal Society A] #strong[331], 57--83 (1972). #link("https://doi.org/10.1098/rspa.1972.0164")[DOI]

#strong[\[6\]] H. Salecker, E. P. Wigner. Quantum Limitations of the Measurement of Space-Time Distances. #emph[Physical Review] #strong[109], 571--577 (1958). #link("https://doi.org/10.1103/physrev.109.571")[DOI]

#strong[\[7\]] Don N. Page, William K. Wootters. Evolution without evolution: Dynamics described by stationary observables. #emph[Physical Review D] #strong[27], 2885--2892 (1983). #link("https://doi.org/10.1103/physrevd.27.2885")[DOI]

#strong[\[8\]] Bei Lok Hu, Enric Verdaguer. Stochastic Gravity: Theory and Applications. #emph[Living Reviews in Relativity] #strong[11], 3 (2008). #link("https://doi.org/10.12942/lrr-2008-3")[DOI]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt,refs:true)[
= 139　参考文献　传播与时空
文献 \[9,10\] 研究量子传播界与热力学极限。这里的网络采用可实测的硬时延。文献 \[11,12\] 说明静态几何的全局条件如何影响传播和动力学选择。

#strong[\[9\]] Elliott H. Lieb, Derek W. Robinson. The finite group velocity of quantum spin systems. #emph[Communications in Mathematical Physics] #strong[28], 251--257 (1972). #link("https://doi.org/10.1007/bf01645779")[DOI]

#strong[\[10\]] Bruno Nachtergaele, Anna Vershynina, Valentin Zagrebnov. Lieb-Robinson bounds and existence of the thermodynamic limit for a class of irreversible quantum dynamics. #emph[Entropy and the Quantum II, Contemporary Mathematics] #strong[552], 161--175 (2011). #link("https://doi.org/10.1090/conm/552/10916")[DOI]

#strong[\[11\]] Miguel Sánchez. On the geometry of static spacetimes. #emph[Nonlinear Analysis: Theory, Methods & Applications] #strong[63], e455--e463 (2005). #link("https://doi.org/10.1016/j.na.2004.09.009")[DOI]

#strong[\[12\]] Akihiro Ishibashi, Robert M Wald. Dynamics in non-globally-hyperbolic static spacetimes: II. General analysis of prescriptions for dynamics. #emph[Classical and Quantum Gravity] #strong[20], 3815--3826 (2003). #link("https://doi.org/10.1088/0264-9381/20/16/318")[DOI]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt,refs:true)[
= 140　参考文献　引力与总量
文献 \[13,14\] 讨论引力初值问题及弯曲时空中的量子场。反例三采用尚未给出反馈律的介质。文献 \[15,16\] 讨论引力能量的边界及参考选择。这里采用式（196）的行程检验。

#strong[\[13\]] Yvonne Choquet-Bruhat, Robert Geroch. Global aspects of the Cauchy problem in general relativity. #emph[Communications in Mathematical Physics] #strong[14], 329--335 (1969). #link("https://doi.org/10.1007/bf01645389")[DOI]

#strong[\[14\]] Stefan Hollands, Robert M. Wald. Quantum fields in curved spacetime. #emph[Physics Reports] #strong[574], 1--35 (2015). #link("https://doi.org/10.1016/j.physrep.2015.02.001")[DOI]

#strong[\[15\]] J. David Brown, James W. York. Quasilocal energy and conserved charges derived from the gravitational action. #emph[Physical Review D] #strong[47], 1407--1419 (1993). #link("https://doi.org/10.1103/physrevd.47.1407")[DOI]

#strong[\[16\]] László B. Szabados. Quasi-Local Energy-Momentum and Angular Momentum in General Relativity. #emph[Living Reviews in Relativity] #strong[12], 4 (2009). #link("https://doi.org/10.12942/lrr-2009-4")[DOI]
]
