// Reference clocks, spatial limits and gravitational energy v5.5. Typst 0.15.2 with the nine calibration-*.svg figures.
#let zh = true
#set document(title: "参考钟、空间极限与引力能量", keywords: ("Quantum measurement","Gravity","Information","Lean","称序守恒"), date: none)
#let ink = rgb("#142732")
#let deep = rgb("#103448")
#let teal = rgb("#006662")
#let gray = rgb("#486170")
#let linecol = rgb("#b6cbd0")
#let pale = rgb("#f0f6f6")
#let sans = ("Segoe UI", "Microsoft YaHei", "Noto Sans SC")
#let bodyface = ("Libertinus Serif", "Noto Serif SC", "SimSun", "Microsoft YaHei")
#let section-name(n) = {
  if n <= 18 {if zh [参考钟] else [Reference clocks]}
  else if n <= 28 {if zh [量子标记] else [Quantum marks]}
  else if n <= 39 {if zh [探测器] else [Detectors]}
  else if n <= 52 {if zh [力计标定] else [Force calibration]}
  else if n <= 61 {if zh [静态守恒] else [Static conservation]}
  else if n <= 72 {if zh [封闭宇宙] else [Closed universes]}
  else if n <= 81 {if zh [方向功率] else [Directional power]}
  else if n <= 91 {if zh [切片] else [Slicing]}
  else if n <= 100 {if zh [核查与结论] else [Checks and conclusions]}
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
= 参考钟、空间极限与引力能量
#deck[从可辨识的历史到可测的功率]

#version[预印本　·　称序守恒定律第 5.5 版标定补论　·　2026 年 12 月 29 日]

#strong[摘要。] 两只受共同反馈的钟可以永不相遇，却越来越难区分。加入三只同驱动的参考钟可以构造连续、守恒、能分辨历史的读数。把这个读数写入量子标记后，在无限阵列上接收。我们证明，探测器取样权重的一致紧性恰好刻画一整类远处干扰何时会消失。

双载荷倍增试验固定了力计族的剩余参数。对满足材料和法向约束的系统，由称序和得出静态守恒及各方向尺度变化律。封闭解表明，即使全部尺度、速率和称序读数一致，功率也能异号。切片选择仍有物理影响。

#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/paper.md")[主论文]　#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/NETWORK.md")[网络补论]　#link("https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/CALIBRATION.proofs.md")[逐项证明]　#link("https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/calibration.html")[实验]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 1　要解决的三个反例
#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/NETWORK.md")[网络补论]给出的三个反例指向不同问题。

#strong[历史汇合。] 若载流缺少响应方程，两段光滑引力历史可在一个时间区间内完全相同。共同的干涉反馈能恢复唯一性。即便如此，两条不同的解也可能无限靠近。能否只用当下的读数保持一个连续的历史差别？

#strong[远处闪光。] 每个固定观测点最终都安静下来，沿一列更远的观测点却可持续看到信号。哪一种极限会在真实接收器上出现？

#strong[能量标定。] 法向校准相同的力计会对剪切给出不同的做功。能否用另一项局部实验选出一只力计？选定以后，什么条件允许把称序信息换成总量和功率？

以下三组解答有不同的前提。全篇不假设时间平移对称、能量守恒或渐近平直。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SmoothLoss.lean#L165")[Moving.loss] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FarNoise.lean#L254")[Lattice.nonuniform] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L193")[Needle.reference\_matters]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 2　测量对象与系统边界
取 $c = ℏ = 1$，号差为 $\( - \, + \, + \, + \)$。在给出能量的算例中再取 $8 pi G = 1$ 且 $Lambda = 0$。静态指同一物质标号的所有方向长度都不变。

#strong[隔离。] 令外激励端口为零，排除从空间端部在有限时间内进入有限区域的信号。局部载荷含量子装置、控制器、时钟与干涉项。相同的应力源还参与几何方程。

#strong[三项追加检验。] 第一，用同一响应方程驱动参考钟。第二，只允许接收权重沿信号可达路径传输。第三，同时加倍力计的两个载荷并复测方向。每项都可以独立失败。

这给出一项可被否决的研究方案。单凭关闭外口没有推出这些实验规律。量子读出采用给定的算符代数。引力采用明确的经典度规与源响应。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ElasticClock.lean#L183")[Elastic.local\_rate] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L658")[Array.history] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/DriftingArray.lean#L203")[Rig.strength] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L129")[Family.measured]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 3　同一条物质杆上的两种读数
沿用网络补论的双向无限圆柱，截面是单位二球。在标定的轴向物质坐标 $xi$ 上，度规、钟速和载体密度为

#numberedeq("1")[$ d s^2 & = - N^2 d t^2 + d xi^2 + d Omega^2 \,\ N^2 & = 1 + \( xi - z \( t \) \)^2 \, quad n = N^(- 4) . $]

这族场由该补论第 56 至 60 节的应力和曲率方程得到。在一根杆处，同时测量密度的轴向梯度和载流 $j$。则

#numberedeq("2")[$ xi + frac(partial_xi n, 4 n^(3 \/ 2)) = z \( t \) \, #h(2em) j \/ n = dot(z) \( t \) . $]

第一式来自求导。第二式使用载体连续性方程和因果速度界。它们排除了恒定的空间穿流。于是一个测点能同时给出位置与速度。

固定一把物质长度尺，把带符号的位置化为实相位。长度单位取一。保留整圈计数，允许位置超过任意个周期。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LineField.lean#L83")[Meridian.shape] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LineField.lean#L167")[LineField.local\_phase] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L78")[Carriers.velocity] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L98")[Carriers.identifies]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 4　公共反馈的可检验形式
#strong[提议 R　同驱动参考。] 让两个待测位置和三个参考位置分别服从相同的双端口律。端口输出严格为正，和为一。位置响应为两端口之差，满足

#numberedeq("3")[$ dot(z) = F \( t \, z \) \, quad F \( t \, z \) = A \( t \) + B \( t \) cos z + C \( t \) sin z . $]

每个端口均由两臂实振幅的二次型给出，含一个交叉项。展开半角的平方即可得到式（3）。允许系数随时间改变。

令 $k_t \( z \) = partial_z F \( t \, z \) \/ 2$。两次移相读数给出

#numberedeq("4")[$ k_t \( z \) = frac(F \( t \, z + pi \/ 2 \) - F \( t \, z - pi \/ 2 \), 4) \, quad \| k_t \( z \) \| < 1 / 2 . $]

这里只考虑已实现的可微轨道。参考可以是同一响应方程的重复标定轨道。在同一时空放置五套真实装置时，须另验它们的联合应力。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L34")[Port.phase] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L59")[Drive.shift] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhaseChord.lean#L38")[harmonic] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhaseChord.lean#L26")[small]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 5　一条弦怎样改变
对两条遵守式（3）的轨道 $x \, y$ 定义带方向的半弦

#numberedeq("5")[$ h \( x \, y \) = sin \( \( x - y \) \/ 2 \) . $]

#statement[#strong[引理 1　乘性演化。] 同一反馈下，]

#numberedeq("6")[$ frac(d, d t) h \( x \, y \) = \[ k_t \( x \) + k_t \( y \) \] h \( x \, y \) . $]

#strong[证明。] 在固定时刻记 $m = \( x + y \) \/ 2 \, med d = \( x - y \) \/ 2$。由加法公式，

#numberedeq("7")[$ \( F \( t \, x \) - F \( t \, y \) \) \/ 2 & = \( - B sin m + C cos m \) sin d \,\ k_t \( x \) + k_t \( y \) & = \( - B sin m + C cos m \) cos d . $]

第一式乘以 $cos d$ 就是左边的时间导数。第二式乘以 $sin d$ 得到相同结果。

没有除以半弦，所以它经过零点时也不出现代数奇点。常数项 $A$ 在两条轨道间抵消。整个证明只在同一时刻比较了两次响应。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhaseChord.lean#L30")[chord] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhaseChord.lean#L34")[rate\_bound] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhaseChord.lean#L51")[identity] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhaseChord.lean#L70")[change]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 6　分离可以缩小到什么程度
#statement[#strong[定理 2　有限时分离。] 写 $h_t = h \( x \( t \) \, y \( t \) \)$。对任意两个时刻，]

#numberedeq("8")[$ e^(- \| t - s \|) \| h_s \| lt.eq \| h_t \| lt.eq e^(\| t - s \|) \| h_s \| . $]

#strong[证明。] 式（6）的乘子绝对值至多为一。把同一方程的零解作为对照，正向应用格朗沃尔不等式。反向改用变量 $- t$，乘子换号但绝对值界不变。交换两时刻得到下界。

所以初始非零的半弦在每个有限时刻都非零。这一点不要求能量守恒或时间独立的驱动。下界随时间间隔增大而下降。

另一方面，实位置差也保持严格次序。若正负次序改变，由连续性必有相等时刻。此时网络补论定理 33 的双向估计将迫使两条历史相同，与先前严格不等矛盾。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhaseChord.lean#L80")[bound] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhaseChord.lean#L109")[persistent] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhaseChord.lean#L117")[ordered] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhaseChord.lean#L135")[turns]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 7　为什么要保留整圈
相差整圈时，两个不同的物质位置给出相同的周期读数。微分方程本身也不能区分这种平移。若 $x$ 满足式（3），则 $x + 2 pi$ 仍满足。

#statement[#strong[引理 3　整圈界保持。] 两位置的差是否小于一整圈，可以在任一时刻判定，]

#numberedeq("9")[$ \| x \( s \) - y \( s \) \| < 2 pi quad arrow.l.r.double quad \| x \( t \) - y \( t \) \| < 2 pi . $]

#strong[证明。] 左边等价于两项严格不等式

#numberedeq("10")[$ x \( s \) < y \( s \) + 2 pi \, #h(2em) y \( s \) < x \( s \) + 2 pi . $]

对两组轨道分别用第 6 节的保序结论。反向交换时刻即可。边界值相等时，由相移轨道的唯一性始终相等。

因此可以在当下比较两根带符号位置尺，另设一个整圈阈值。这个比较使用当前位置，不读取过去经过了哪些路径。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhaseChord.lean#L117")[ordered] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhaseChord.lean#L129")[next] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhaseChord.lean#L135")[turns] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhaseChord.lean#L142")[nearby]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 8　三个参考位置如何参与读数
选择三条同驱动的参考轨道，记它们在测量时刻的位置为 $a \, b \, c$。在初始标定时，检验

#numberedeq("11")[$ h \( a \, b \) h \( a \, c \) h \( b \, c \) eq.not 0 . $]

由定理 2，该条件一直成立。对于被测位置 $x$，组合两组同时测得的半弦乘积为两个实振幅，

#numberedeq("12")[$ X_x = h \( x \, a \) h \( b \, c \) \, #h(2em) Y_x = h \( x \, b \) h \( a \, c \) . $]

#strong[实验解释。] 每个乘积都恰好含一次被测位置和各一次参考位置。测量时两臂分别可能为零。下面将证明两臂不会同时为零。振幅的正负由共同相位约定确定。

这与同一正弦驱动下的相位交比不变量有关 \[1--3\]。取两个振幅的共同归一化，可以保留有向读数，并避免直接以一个可能为零的振幅作分母。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ChordDetector.lean#L33")[Reference] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L39")[Standards] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L53")[Standards.frame] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ChordDetector.lean#L44")[Reference.X]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 9　两个振幅为何不会同时消失
由半角正弦的展开式，任意四个位置都满足

#numberedeq("13")[$ h \( x \, a \) h \( y \, b \) - h \( y \, a \) h \( x \, b \) = h \( x \, y \) h \( a \, b \) . $]

#statement[#strong[引理 4　非退化。] 对所有实数 $x$，式（11）保证]

#numberedeq("14")[$ R_x = sqrt(X_x^2 + Y_x^2) > 0 . $]

#strong[证明。] 由式（13）直接计算行列式

#numberedeq("15")[$ X_x Y_y - X_y Y_x = h \( x \, y \) h \( a \, b \) h \( b \, c \) h \( a \, c \) . $]

取 $y = x + pi$，则第一因子为负一，其余因子均非零。若 $R_x = 0$，左边必为零，矛盾。

这只保证每次试验的总振幅为正。若三条参考轨道在极限中出现退化，分母可能任意小。将小信号放大到单位长度，可能需要不断提高仪器精度。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ChordDetector.lean#L24")[square] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ChordDetector.lean#L51")[Reference.area] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ChordDetector.lean#L57")[Reference.positive] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ChordDetector.lean#L70")[Reference.live]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 10　用归一化消去共同的放大
把 $x \, a \, b \, c$ 都沿共同反馈推进，记

#numberedeq("16")[$ K_x = k_t \( x \) + k_t \( a \) + k_t \( b \) + k_t \( c \) . $]

#statement[#strong[引理 5　双臂比例。] 半弦方程与乘积法则给出]

#numberedeq("17")[$ dot(X)_x = K_x X_x \, #h(2em) dot(Y)_x = K_x Y_x \, #h(2em) dot(R)_x = K_x R_x . $]

前两式来自每个乘积对四个位置都恰好使用一次。最后一式通过对 $R_x^2$ 求导并使用引理 4 得到。

#strong[推论 6　方向不变。] 计算两个商的导数。第一分量的分子为 $K_x X_x R_x - X_x K_x R_x = 0$，第二分量同理。因此

#numberedeq("18")[$ u \( x \) = R_x^(- 1) \( X_x \, Y_x \) \, #h(2em) dot(u) \( x \) = 0 . $]

读数由当时的五个位置中四个确定。归一化时没有用早先的标定值替代当时的参考钟位置。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L61")[Standards.factor] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L64")[Standards.first\_arm] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L71")[Standards.second\_arm] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L23")[normalized]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 11　暗端口与一整圈阈值
设 $u \( x \) \, u \( y \)$ 为两臂的实单位向量。测量差与和的平方，

#numberedeq("19")[$ D \( x \, y \) = frac(norm(u \( x \) - u \( y \))^2, 4) \, #h(2em) L \( x \, y \) = frac(norm(u \( x \) + u \( y \))^2, 4) . $]

由平行四边形恒等式，二者非负、和为一。用物质标尺补充实位置差的整圈判别。

#strong[定义 1　参考钟对比度。]

#numberedeq("20")[$ d \( x \, y \) = cases(delim: "{", D \( x \, y \) \, & \| x - y \| < 2 pi \,, 1 \, & \| x - y \| gt.eq 2 pi .) $]

#statement[#strong[命题 7　连续拼接。] 固定任一非退化参考组，对比度连续。]

#strong[证明。] 两臂的分母由引理 4 保证非零。边界上相差一整圈，两个半角正弦同时变号。因此 $u \( x \) = - u \( y \)$，暗端口读数本身已为一。两段在整个边界吻合。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ChordDetector.lean#L72")[Reference.unit] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ChordDetector.lean#L79")[Reference.counts] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ChordDetector.lean#L99")[Reference.spin] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ChordDetector.lean#L149")[Reference.stable]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 12　连续守恒且分辨实位置历史
#statement[#strong[定理 8　参考钟比较。] 任取同一驱动的两条可微轨道和满足式（11）的参考组。式（20）的对比度对称，介于零和一之间，并且]

#numberedeq("21")[$ d_s = d_t \, #h(2em) d_s = 0 med arrow.l.r.double med x = y med upright("on ") bb(R) . $]

#strong[证明。] 引理 3 保持阈值所在的分支。若超过或达到阈值，两次读数都为一。否则推论 6 分别固定两个方向，所以它们差的长度不变。对称性和界由式（19）直接得到。

零读数只能出现在阈值以内。两个单位向量相同，故式（15）的行列式为零。三个参考因子不为零，迫使半弦为零。在 $\| x - y \| < 2 pi$ 内，这要求两个实位置相同。再用双向唯一性推广到整段历史。反向直接代入。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ChordDetector.lean#L130")[Reference.separates] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L78")[Standards.outputs] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L92")[Standards.conserved] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L104")[Standards.equal]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 13　在一根测杆上分辨整条线
在两套第 3 节的引力场上，用密度和载流核对式（2）。每条历史只需在一处固定测站满足反馈律，允许两处站点不同。参考组共用同一驱动。

#statement[#strong[定理 9　场的等价判据。] 在任意两站计算式（2）中的带符号位置，把结果代入式（20）。所得读数与站点和比较时刻无关。在同站比较时，]

#numberedeq("22")[$ d = 0 quad arrow.l.r.double quad \( N \, N_xi \, N_(xi xi) \, n \, j \)_1 = \( N \, N_xi \, N_(xi xi) \, n \, j \)_2 $]

作为整个时空的函数成立。

#strong[证明。] 位置重建消去站点。定理 8 给出相等的整条位置历史，求导得到速度相等。式（1）、（2）及空间导数重建全部所列字段。反向由密度与梯度相等即得。

这个判据不声称复原未列出的内部材料自由度。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L122")[Standards.local\_comparison] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L127")[Standards.entire] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L132")[Standards.physical] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L130")[Carriers.all\_times]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 14　反例一　两条不同的轨道无限靠近
两端口取 $1 \/ 2 plus.minus sin z \/ 4$。均严格为正。于是 $dot(z) = sin z \/ 2$。令初值参数 $k > 0$，考虑

#numberedeq("23")[$ z_k \( t \) = 2 arctan \( k e^(t \/ 2) \) . $]

令 $r = k e^(t \/ 2)$，则

#numberedeq("24")[$ dot(z)_k = frac(r, 1 + r^2) = 1 / 2 sin z_k . $]

两条轨道 $z_1 \, z_2$ 在任意有限时间都不同，却同时趋向 $pi$。因此实位置间距趋零。

#statement[#strong[命题 10　双位置障碍。] 若时间无关函数 $f \( x \, y \)$ 在 $\( pi \, pi \)$ 连续且在该点为零，又要求 $f \( z_1 \( t \) \, z_2 \( t \) \)$ 严格守恒，则它在这对不同的历史上恒为零。]

#strong[证明。] 用连续性取正无穷极限，再用常值函数极限的唯一性。只需一个点处的连续性，不要求其他位置有任何正则性。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosingClocks.lean#L25")[Closing.read] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosingClocks.lean#L58")[Closing.flow] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosingClocks.lean#L81")[Closing.separate] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosingClocks.lean#L87")[Closing.approaching]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 15　同一对轨道用三只参考钟测量
取 $a = 0 \, med b = pi \, med c = z_1$。前两条是静止解。对任意有限时刻，三条参考半弦都非零。代入式（12）并取正的归一化，

#numberedeq("25")[$ u \( z_k \) = frac(\( k \, 1 \), sqrt(1 + k^2)) \, #h(2em) d \( z_1 \, z_2 \) = 1 / 2 \( 1 - 3 \/ sqrt(10) \) . $]

#graphic("calibration-phase.svg")[图 1　同一反馈下两相位趋同。右图比较缩小的相位差与放大十倍的参考钟读数。]

式（25）不违反命题 10。读数还依赖当时的参考组。随 $t$ 增大，第三只参考钟不断接近第二只，归一化所需的信号变弱。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosingClocks.lean#L100")[Closing.obstruction] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosingClocks.lean#L107")[Closing.references] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosingClocks.lean#L127")[Closing.comparison] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosingClocks.lean#L137")[Closing.instability]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 16　连续性没有给出统一精度
#strong[推论 11　无统一容差。] 存在一个固定的 $epsilon.alt > 0$，使得任给 $delta > 0$，都能找到有限时刻 $t$ 满足

#numberedeq("26")[$ \| z_1 \( t \) - z_2 \( t \) \| < delta \, #h(2em) d_t \( z_1 \( t \) \, z_2 \( t \) \) gt.eq epsilon.alt . $]

#strong[证明。] 取式（25）的正的常值作 $epsilon.alt$。式（23）给出趋零的相位差。由收敛定义就有符合条件的时刻。

这排除了适用于全部已实现参考组的单一误差阈值。每个固定参考组仍满足命题 7。若对分母另设统一下界，便排除了本例的晚期。此举需要仪器灵敏度和物质资源方面的新条件。

为了保持实验含义，以下将精确无噪声的等式与有限精度下的读数区分开。轨道可辨识性本身没有给出实验所需的重复次数。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ChordDetector.lean#L149")[Reference.stable] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosingClocks.lean#L95")[Closing.closer] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosingClocks.lean#L137")[Closing.instability]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 17　这个比较排除了哪些循环
#strong[响应来自哪里？] 式（3）是可独立复测的端口本构关系，允许驱动随时刻变化。力计、能量和量子评分没有参与其定义。若不满足同驱动条件，式（6）的抵消可能已经失效。

#strong[参考组知道过去吗？] 式（12）使用当下的标尺和参考读数，式（20）只补充整圈比较。驱动等同与初始非退化条件可由独立试验核对。保持历史差异来自测得的响应和微分方程。

#strong[为何还要量子标记？] $d$ 是两个场之间的对比度，它没有量纲，尚未说明一个测站能取得多少信息。下一步将它写进两种制备，在实际可用的算符代数上优化评分并传送读数。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L98")[Carriers.identifies] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L127")[Standards.entire] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L132")[Standards.physical] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L109")[Standards.detectable]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 18　同一单位的两种信息
用等概率的两个制备 $rho \, sigma$ 代表标签 $+ 1 \, - 1$。自伴评分 $B$ 的线性信号和二次代价分别为

#numberedeq("27")[$ ell \( B \) = \( rho - sigma \) \( B \) \/ 2 \, quad Q \( B \) = \( rho + sigma \) \( B^2 \) \/ 2 . $]

给定非负的联合代价 $m$，双臂收益取

#numberedeq("28")[$ F_m \( B \, C \) = \[ 2 ell \( B \) - Q \( B \) - m Q \( C \) \] \/ 2 . $]

#strong[定义 2　对称与有序。] 对称信息 $S$ 是在镜像标号使用相同算符并令 $B = C$ 时的最优收益。有序信息 $O$ 是在任一这种基准上允许任意修正时，最优增益对基准所取的下确界。

两项独立优化，量纲都是均方误差的改善。全体修正可到达整个评分空间。由网络补论定理 2，

#numberedeq("29")[$ S + O = I = 1 / 2 sup_B \[ 2 ell \( B \) - Q \( B \) \] . $]

这是同一时刻的恒等式。跨时刻守恒还需要证明。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L47")[Hybrid.gain] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L81")[Hybrid.split] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L77")[Hybrid.amount] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L129")[Family.measured]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 19　装置、控制器和钟怎样进入代价
用 $\[ a \] = a^(*) a$ 表示振幅平方。令装置、控制器和时钟振幅分别为 $d_0 \, c_0 \, k_0$，工作反射为 $U$，待机参数为 $u gt.eq 0$。取实际工作接线

#numberedeq("30")[$ T = \[ d_0 \] + \[ c_0 + U k_0 \] + u \( u + 2 \) \[ U k_0 \] . $]

合臂平方含两个交叉乘积。几何与工作接线在同一接触态 $omega$ 上产生评分代价

#numberedeq("31")[$ m = omega \[ \( X + lambda T + alpha upright(bold(1)) \)^2 \] + R \, #h(2em) R gt.eq 0 . $]

这里 $X$ 是自伴几何读数，$R$ 是另测的离差。可取 $X = q upright(bold(1))$ 为法向迹，$R = v$ 为方向离散度。不同读出设置允许选择各臂的线性组合。

期望及其对虚伸长的响应决定模型中的密度与应力。二次代价还保留了涨落。把各臂看成互不相关的经典数会改变该代价。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L195")[Meter.sum\_channels] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L74")[Meter.coherent] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L122")[Family.price] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L126")[Family.nn]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 20　把暗端口读数制备成两条射线
选网络补论式（99）的公共向量 $Z$ 和两个局部模式 $e_0 \, e_1$，三者正交归一。以 $d$ 表示当前对比度。按同一相位制备两条射线

#numberedeq("32")[$ psi_i = sqrt(1 - d \/ 2) thin Z + sqrt(d \/ 2) thin e_i \, #h(2em) i = 0 \, 1 . $]

#statement[#strong[命题 12　标记权重。] 记 $P$ 为沿 $Z$ 的投影，则]

#numberedeq("33")[$ P psi_0 = P psi_1 \, quad p = norm(P psi_i)^2 = chevron.l psi_0 \, psi_1 chevron.r = 1 - d \/ 2 . $]

展开内积可见，两条射线的其余部分正交。这个制备使相对重叠为非负实数，避免从模长反推符号。

两个端点也有意义。若 $d = 0$，两种制备相同。若 $d = 1$，公共模式与各自的局部模式各占一半。即使对比度饱和，两射线仍有重叠。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockCode.lean#L24")[encode] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockCode.lean#L32")[fraction] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/WeightedMarker.lean#L47")[PairSource.common] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/WeightedMarker.lean#L55")[PairSource.marked]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 21　量子接口确实有最优评分
#statement[#strong[定理 13　接口可达。] 记 $P_i$ 为沿 $psi_i$ 的秩一投影。格点代数包含最优评分 $B_(*) = P_0 - P_1$，所以两条实际制备可得到的称序和为]

#numberedeq("34")[$ I = F \( d \) = 1 / 2 \( 1 - p^2 \) = d \/ 2 - d^2 \/ 8 . $]

#strong[证明。] 令 $C_i = \| psi_i chevron.r chevron.l e_0 \|$。格点代数包含两个局部模式的列以及公共向量的列，后者由有限截断作范数极限得到。故 $C_i$ 属于格点代数，两个投影

#numberedeq("35")[$ P_i = C_i C_i^(*) . $]

取差后可实施完整实验的最优评分。应用网络补论引理 46 的平方损失结果，再代入标记权重。

这把历史对比换成一个具体可测的收益。符号 $F \( d \)$ 在本节只指编码函数，与作为时空响应的二元函数区分。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/WeightedMarker.lean#L67")[PairSource.column] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/WeightedMarker.lean#L72")[PairSource.accessible] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/WeightedMarker.lean#L82")[PairSource.information] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L159")[Port.implement]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 22　编码会放大多大的误差
#statement[#strong[引理 14　双向误差界。] 若 $0 lt.eq x \, y lt.eq 1$，则]

#numberedeq("36")[$ frac(\| x - y \|, 4) lt.eq \| F \( x \) - F \( y \) \| lt.eq frac(\| x - y \|, 2) . $]

因为差值可写成 $\( x - y \) \( 4 - x - y \) \/ 8$，其中第二因子在二与四之间。结合 $F \( 0 \) = 0 \, F \( 1 \) = 3 \/ 8$，得

#numberedeq("37")[$ d \/ 4 lt.eq I lt.eq 3 \/ 8 \, #h(2em) d = 2 \( 1 - sqrt(1 - 2 I) \) . $]

因此量子信息误差为 $delta$ 时，恢复的对比度误差至多为 $4 delta$。这是在编码范围内对两个有效读数的比较。

#strong[限制。] 不要把这个界套到第 16 节的原始相位上。相位与对比度之间还包含归一化所用的参考组。引理 14 只控制对比度与量子读数之间的误差。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockCode.lean#L38")[modulus] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockCode.lean#L49")[nonnegative] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockCode.lean#L77")[Trial.observed] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockCode.lean#L83")[Trial.identifies]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 23　两条谱线给出独立的源读数
取四臂标记接线和两条预先测得的参数 $b gt.eq 0 \, g > 0$。网络补论式（175）至（177）给出投影 $P$ 及其补空间的两个谱值 $b + 29 g \, b + 53 g$。两条射线的期望均为

#numberedeq("38")[$ M = p \( b + 29 g \) + \( 1 - p \) \( b + 53 g \) = b + \( 29 + 12 d \) g . $]

#graphic("calibration-code.svg")[图 2　左图为公共概率和称序和。右图为独立源读数的归一化值，中点取对比度二分之一。]

可达到的源区间是 $\[ b + 29 g \, b + 41 g \]$。下界为正来自指定谱线。若装置没有安装，或材料参数不满足此标定，不能沿用这个下界。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/WeightedMarker.lean#L90")[PairSource.normal] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockCode.lean#L101")[Trial.load] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockEnergy.lean#L48")[Trial.spectroscopy] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockEnergy.lean#L52")[Trial.strict]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 24　由场的可辨识性推出称序守恒
#statement[#strong[定理 15　同驱动标记的守恒。] 在定理 8 下，于任意时刻分别做式（32）的制备，允许两次选择不同的工作谱线和评分代价。完整标记实验的实际读数满足]

#numberedeq("39")[$ S_s + O_s = F \( d_s \) = F \( d_t \) = S_t + O_t . $]

并且每个和严格为正，当且仅当两条轨道不同。

#strong[证明。] 对式（31）取所有四条读出臂。按式（29）优化，得到定理 13 的函数值。中间一步是由局部反馈得到的几何对比度守恒。判零使用引理 14 和定理 8。

消去后时刻的对比度，得到独立的源预报

#numberedeq("40")[$ M_t = b_t + \( 53 - 24 sqrt(1 - 2 \( S_s + O_s \)) \) g_t . $]

这里比较两次制备。仍需验证一次制备在实际网络中的传输。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockCode.lean#L77")[Trial.observed] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockCode.lean#L83")[Trial.identifies] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockCode.lean#L96")[Trial.conserved] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockCode.lean#L106")[Trial.transfer]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 25　标记与供给态的不同职责
在一条选定的几何历史上，采用网络补论第 81 至 84 节的实际脉冲阵列。令 $n \, j$ 标记步骤和链路，$i = 0 \, 1$ 选择供给态。将两个待比较的标记输入同一已实现的通道。

#statement[#strong[定理 16　末端完整读出。] 任一合格的入口与步骤给出]

#numberedeq("41")[$ I_(i n j) \( t \) = F \( d_t \) = F \( d_0 \) . $]

#strong[证明。] 网络上的拉回可逆且保持平方。两个标记在相同的几何标签上，入口限制由命题 12 和定理 13 消去。最后使用定理 15。

#strong[物理边界。] 实际供给态参与决定脉冲与时空响应。标记用来探测这条已实现的通道。若用不同权重的标记替换供给态，须重新求源并验证场方程。式（41）本身没有完成这种替换。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SelfConsistent.lean#L84")[Instrument.complete] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockTerminal.lean#L32")[Trial.receives] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockTerminal.lean#L42")[Trial.intact] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockEnergy.lean#L65")[Trial.universal]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 26　零读数究竟排除了哪些历史
#statement[#strong[定理 17　末端判零。] 在定理 9 的场上，由同一参考组按式（32）制备并在一条通道传送。任何时刻、步骤和链路处的末端和为零，当且仅当式（22）右边的五个字段在整个时空上一致。]

#strong[证明。] 由式（41）和引理 14，

#numberedeq("42")[$ I_(i n j) \( t \) = 0 med arrow.l.r.double med d_t = 0 . $]

在同一根物质杆上计算两次读数，应用定理 9。无论选择哪一根杆，结果都一样。

#strong[推论 18　源传递。] 在式（40）中使用一次终端和，也能复原任一允许后续谱线对应的标记源，

#numberedeq("43")[$ M_t = b_t + (53 - 24 sqrt(1 - 2 I_(i n j) \( s \))) g_t . $]

这个结论同时使用了几何历史、量子制备和读出。源与场方程怎样结合，在第 39 节后讨论。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BulkLaw.lean#L26")[Standards.prepare] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BulkLaw.lean#L28")[Standards.measured] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BulkLaw.lean#L33")[Standards.complete] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockEnergy.lean#L60")[Trial.transports]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 27　逐点极限与移动闪光
#statement[#strong[命题 19　份额的空间极限。] 任取固定的试验历史和参考组。令 $I = F \( d_0 \)$，对接触处的四臂涨落代价 $m_(n j)$，有]

#numberedeq("44")[$ S_(n j) = frac(I, 1 + m_(n j)) \, #h(2em) O_(n j) = frac(I m_(n j), 1 + m_(n j)) . $]

由网络补论定理 52，公共标签上的最优镜像收益等于全部收益。两条式子相对于原供给实验都乘上同一个因子 $I \/ \( 3 \/ 8 \)$。因此每个固定站点在足够晚后只读到 $\( I \, 0 \)$。而沿

#numberedeq("45")[$ n = 2 l + 2 \, #h(2em) j = 2^n \, #h(2em) l arrow.r oo \, $]

读数趋向 $\( 0 \, I \)$。当 $I > 0$ 时，空间收敛不一致。

即使逐步更换制备时刻和谱线，只要沿用同一对轨道和参考组，式（44）的总和仍然固定。要讨论可接收的极限，必须指定采样规则。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockTerminal.lean#L46")[Trial.factors] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockTerminal.lean#L68")[Trial.spatial] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockScanner.lean#L53")[Trial.interval] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockScanner.lean#L68")[Trial.off]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 28　接收器必须先有空间权重
在可数站点集上，探测器用非负权重 $p \( j \)$ 表示，要求 $sum_j p \( j \) = 1$。对 $0 lt.eq f \( j \) lt.eq 1$，定义归一化接收和尾部概率

#numberedeq("46")[$ P \[ f \] = sum_(j gt.eq 0) p \( j \) f \( j \) \, #h(2em) T_P \( k \) = P \[ upright(bold(1))_({ j gt.eq k }) \] . $]

每个被加项都不超过对应权重，所以级数收敛。单站点接收就是点质量 $delta_j$。对同一个固定探测器，权重总和的收敛给出 $T_P \( k \) arrow.r 0$。

现在允许探测器随步骤变化。$P_n$ 既可以是按概率选择一个接收站，也可以是多站结果按归一化权重的平均。这两种实验给出相同的期望。

做功积分按固有体积计量。其总权重可以无穷。这里的概率归一化只用于接收试验，不能拿来替代能量积分。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTails.lean#L31")[Sampling.Detector] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTails.lean#L42")[Detector.exists\_sum] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTails.lean#L55")[Detector.const] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTails.lean#L99")[Detector.sample]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 29　给所有探测器一个共同的有限区域
#strong[定义 3　一致紧性。] 对每个 $epsilon.alt > 0$，存在一个整数 $k$，使全部步骤都满足

#numberedeq("47")[$ sup_n T_(P_n) \( k \) < epsilon.alt . $]

这是可数离散空间上的紧性。逐个探测器都满足尾部趋零，却未必能用同一个 $k$。固定探测器组成的常值序列自动满足。一般背景见 \[4\]。

#strong[接收检验。] 对任意 $0 lt.eq f_n \( j \) lt.eq 1$，要求

#numberedeq("48")[$ (forall j \, med lim_(n arrow.r oo) f_n \( j \) = 0) arrow.r.double lim_(n arrow.r oo) P_n \[ f_n \] = 0 . $]

#statement[#strong[定理 20　精确判据。] 式（47）与式（48）等价。充分性是对有限区域和尾部的独立控制。必要性需要构造一个沿探测器移动的信号。]

形式化使用对所有 $n$ 的严格界。把容差减半就得到式（47）的上确界写法。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTest.lean#L24")[Sampling.tight] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTest.lean#L26")[Sampling.detects] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTest.lean#L31")[Sampling.fixed] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTails.lean#L80")[Detector.normal]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 30　充分性与一个实际可用的界
先固定探测器 $P$ 和阈值 $k$。若前 $k$ 个站点的信号都不超过 $a gt.eq 0$，则

#numberedeq("49")[$ 0 lt.eq P \[ f \] lt.eq a + T_P \( k \) . $]

#strong[证明。] 每个站点都有 $f \( j \) lt.eq a + upright(bold(1))_({ j gt.eq k })$。乘以接收权重后求和，常数项恰为 $a$。

给定误差 $epsilon.alt > 0$，由一致紧性选出 $k$，使所有探测器的尾重小于 $epsilon.alt \/ 2$。由逐点收敛，可以对有限多个站点共用一个足够晚的步骤。此后式（49）给出

#numberedeq("50")[$ P_n \[ f_n \] lt.eq epsilon.alt \/ 2 + T_(P_n) \( k \) < epsilon.alt . $]

这完成充分性证明。也可以直接在有限区域记录最大残余量，再用独立测量的尾重给出误差上界。区域外的每个具体读数都不必知道。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTails.lean#L50")[Detector.compare] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTails.lean#L64")[Detector.truncate] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTest.lean#L36")[Sampling.stable]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 31　必要性与一个二值探针
假设一致紧性失败。取固定 $epsilon.alt > 0$，对每个 $k$ 选一个时刻 $u \( k \)$，使

#numberedeq("51")[$ T_(P_(u \( k \))) \( k \) gt.eq epsilon.alt . $]

构造允许的二值信号

#numberedeq("52")[$ f_n \( j \) = upright(bold(1))_({ exists thin r lt.eq j \, med u \( r \) = n }) . $]

对固定站点 $j$，只有前面有限个 $u \( r \)$ 可能令这个读数为一，故它最终为零。对每个 $k$，在时刻 $u \( k \)$，所有站号至少为 $k$ 的位置读数却都为一。所以

#numberedeq("53")[$ P_(u \( k \)) \[ f_(u \( k \)) \] gt.eq epsilon.alt . $]

又对任意有限多个早期时刻，其尾重最终都小于 $epsilon.alt$。所以 $u \( k \)$ 终将超过它们。式（53）与接收检验矛盾，必要性得证。

这个探针检验所有有界信号的命题。没有要求任一具体介质都能产生每个这样的探针。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTest.lean#L51")[Sampling.necessary] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTest.lean#L86")[Sampling.criterion] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CausalScan.lean#L63")[Sampling.lost]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 32　探测器的移动也要支付信号时间
在网络补论第 18 节的布局中，每站只接触有限条链路，每条链路只连接有限个站，且有正的传播延迟。记 $v arrow.r_T w$ 表示可以在时间预算 $T$ 内沿有限路径从一站到另一站。允许原地不动。

#strong[定义 4　因果转移。] 写 $P arrow.r_T Q$，若存在可数的配对 $\( a_i \, b_i \)$ 及概率权重 $r_i$，满足

#numberedeq("54")[$ r_i > 0 med arrow.r.double med a_i arrow.r_T b_i \, $]

#numberedeq("55")[$ T_P \( k \) = sum_(a_i gt.eq k) r_i \, #h(2em) T_Q \( k \) = sum_(b_i gt.eq k) r_i quad \( forall k \) . $]

相邻尾部概率作差可得单点概率，故式（55）规定了两个边缘分布。若一站到另一站可达，选择只有一项的权重，就得到对应点质量的转移。

转移对每个配对独立约束传播，只假设可达性。若另有容量限制，允许的转移更少。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L160")[Layout.coverage\_iff] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L116")[Layout.finite\_ball] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CausalScan.lean#L24")[Sampling.route] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CausalScan.lean#L32")[Sampling.atomic]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 33　由因果覆盖推出一致尾重界
#statement[#strong[引理 21　有限预算。] 在因果覆盖成立的网络上，对每个 $k \, T$，存在由布局、$k$ 和 $T$ 决定的有限阈值 $m$。所有合格转移都满足]

#numberedeq("56")[$ P arrow.r_T Q quad arrow.r.double quad T_Q \( m \) lt.eq T_P \( k \) . $]

#strong[证明。] 由网络补论定理 9，从前 $k$ 个站出发能到达的所有站构成有限集。令 $m$ 大于这个集合的全部站号。那么每个正权配对满足

#numberedeq("57")[$ b_i gt.eq m quad arrow.r.double quad a_i gt.eq k . $]

对配对权重求和即得。若初始序列 $P_n$ 一致紧，先选共同的 $k$ 再选 $m$，转移后的序列 $Q_n$ 也一致紧。

此界允许空间各处的延迟极不相同。它只需要每个已知起点的有限时间可达集有限。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L116")[Layout.finite\_ball] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CausalScan.lean#L37")[Sampling.uniform] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CausalScan.lean#L56")[Sampling.transport]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 34　用接收效果刻画空间覆盖
#statement[#strong[定理 22　因果覆盖的接收判据。] 在第 32 节的局部有限布局中，以下两项等价。]

#strong[一。] 不存在一条有无限多步的回溯路径使累计延迟有有限上界。

#strong[二。] 对每个固定预算 $T$，每个一致紧的输入序列 $P_n$ 及任意允许的逐次转移 $P_n arrow.r_T Q_n$，输出序列都通过式（48）的接收检验。

#strong[正向证明。] 第一项就是因果覆盖。由引理 21，输出序列一致紧，应用定理 20。

#strong[反向证明。] 若覆盖失败，从某站 $v$ 在有限预算内可达的站点无限多。依次选 $w_n > n$。每一步都可转移

#numberedeq("58")[$ delta_v arrow.r_T delta_(w_n) . $]

输出的一致紧性失败。由定理 20，它不能通过接收检验，矛盾。反向论证只需要单点转移。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTest.lean#L31")[Sampling.fixed] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CausalScan.lean#L63")[Sampling.lost] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CausalScan.lean#L72")[Sampling.equivalent]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 35　把判据接到实际量子阵列
在网络补论的平移圆柱上，取给定的同标签接触和测杆延迟。排除来自两端的有限时信号，再由局部传播检验得到因果覆盖。第 25 节的标记实验属于这套布局。

#statement[#strong[引理 23　归一化接收。] 任意选择制备时刻 $t_(n j)$ 和允许的材料谱线，但保持同一组历史与参考钟。用概率探测器 $Q$ 读第 $n$ 步，]

#numberedeq("59")[$ Q \[ S_n \] + Q \[ O_n \] = I \, #h(2em) 0 lt.eq Q \[ O_n \] lt.eq I . $]

#strong[证明。] 式（44）逐点给出非负的两项，其和恒定且不超过 $3 \/ 8$。两组加权级数都绝对收敛。按项相加，利用总权重为一，得到式（59）。

这里的平均作用于两个已分别优化的收益。如果同一评分必须同时用于所有站点，优化与平均未必交换。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockScanner.lean#L31")[Trial.secure] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockScanner.lean#L42")[Trial.at\_rest] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockScanner.lean#L45")[Trial.total] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockScanner.lean#L88")[Trial.balance\_scan]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 36　隔离网络恢复哪一种极限
#statement[#strong[定理 24　有界因果接收。] 在引理 23 的实验上，取任一一致紧的初始探测器序列 $P_n$。允许任意固定时间预算 $T$ 内的逐次转移 $P_n arrow.r_T Q_n$。则]

#numberedeq("60")[$ Q_n \[ S_n \] arrow.r I \, #h(2em) Q_n \[ O_n \] arrow.r 0 . $]

#strong[证明。] 当 $j < 2^n$，第 $j$ 站活动键尚未达到本步的开通区域，故 $O_n \( j \) = 0$。任一固定站最终都符合这个条件。又有 $0 lt.eq O_n \( j \) lt.eq I lt.eq 1$。定理 22 使有序份额的接收均值趋零。引理 23 给出另一极限。

起点可以是任意固定的概率探测器，允许它一开始就有无限支撑。无需假设全部站点的操作强度有统一上界。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockScanner.lean#L68")[Trial.off] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockScanner.lean#L83")[Trial.quiet] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhysicalReception.lean#L32")[Trial.retained] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhysicalReception.lean#L42")[Trial.from\_one]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 37　误差上界与追光失败
#strong[推论 25　任意精度的接收。] 给定初始截断 $k$ 及时间预算 $T$。取引理 21 的 $m$，只要 $2^n gt.eq m$，对每个允许的转移都有

#numberedeq("61")[$ 0 lt.eq Q \[ O_n \] lt.eq I T_P \( k \) . $]

这是因为开通区域全部位于第 $m$ 站及其以外。该界把可达范围和接收误差直接联系起来。

#strong[推论 26　追光失败。] 若要求接收器依次集中在式（45）的每一个位置，则不存在一个一致紧的初始序列和一个固定有限预算，使所有这些点质量都能实现。

#strong[证明。] 这些站号趋向无穷，所以点质量序列不紧，与引理 21 矛盾。特别地，从任一固定站出发，预算内可达站点有限。足够远的闪光都不可达。

若预算随步号增长，以上结论没有排除追光。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockScanner.lean#L94")[Trial.tail\_bound] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhysicalReception.lean#L48")[Trial.precision] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhysicalReception.lean#L55")[Trial.escapes] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhysicalReception.lean#L59")[Trial.impossible\_flash]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 38　几何权重的具体数值
在偶数步 $n = 2 m + 2$，令固定探测器只取偶数站。取 $0 < r < 1$，

#numberedeq("62")[$ P \( 2 l \) = \( 1 - r \) r^(l - 1) \, quad l gt.eq 1 \, #h(2em) T_P \( 2^n \) = r^(2^(n - 1) - 1) . $]

尾部等式由几何级数得到。若 $I > 0$，则固定探测器的归一化有序读数不超过这个尾重。

#graphic("calibration-scan.svg")[图 3　实心点表示第一个开通站，空心点表示固定接收。右图给出两种衰减参数的尾重。]

左图按网络补论式（110）求和到 $l = 4096$。截去的归一化贡献至多为 $r^4096$，另有浮点舍入。定理 24 的极限证明使用完整级数。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockTerminal.lean#L68")[Trial.spatial] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockScanner.lean#L88")[Trial.balance\_scan] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhysicalReception.lean#L48")[Trial.precision]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 39　用力的方向检验绝对标定
用相同的固定单位表示法向载荷 $x gt.eq 0$ 和剪切载荷 $s gt.eq 0$。复述网络补论第 98 至 104 节的仪器假设。两分量力针在第一象限内，有单位长度，在单位剪切时第二分量严格为正，正的法向载荷还给出正的第一分量。

取 $H \( x \) = X \( x \, 1 \) \/ Y \( x \, 1 \)$，要求在零点右连续。检验

#numberedeq("63")[$ H \( x \) Y \( x \, s \) = s X \( x \, s \) . $]

在 $\( x \, 1 \)$ 沿针的方向微调载荷，对每个 $x > 0$ 要求两分量一阶不变。由网络补论引理 55，$H' \( x \) = 1$。所以对某个 $kappa gt.eq 0$，

#numberedeq("64")[$ sqrt(\( kappa + x \)^2 + s^2) thin \( X \, Y \) = \( kappa + x \, s \) . $]

这一族仍有一个自由参数。要固定它，需要独立测量。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L37")[Needle.Test] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L78")[Needle.slope] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L149")[Needle.vector] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L105")[Stroke.difference]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 40　同时加倍法向与剪切载荷
#strong[提议 D　无偏的方向响应。] 在两组非零双载荷 $\( 1 \, 1 \)$ 和 $\( 2 \, 2 \)$ 上比较力针方向。要求

#numberedeq("65")[$ R \( 1 \) = R \( 2 \) \, #h(2em) R \( r \) = X \( r \, r \) \/ Y \( r \, r \) quad \( r > 0 \) . $]

这项检验不要求行程相同、做功成比例或总量守恒。只需复测两次方向，并且两次都使用同一套单位。

#statement[#strong[定理 27　唯一的参数。] 在第 39 节的条件下，]

#numberedeq("66")[$ R \( r \) = 1 + kappa \/ r \, #h(2em) kappa = 2 \[ R \( 1 \) - R \( 2 \) \] . $]

故提议 D 等价于 $kappa = 0$。

#strong[证明。] 在正的对角载荷上，式（64）的右边第二分量严格为正。左边两个因子也严格为正。因此可取分量之比。代入一和二，再相减即得。

将参数固定在这里完成，后面的能量计算不再拟合这个参数。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoublingTest.lean#L26")[Scale.ratio] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoublingTest.lean#L33")[Scale.measured] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoublingTest.lean#L44")[Scale.offset] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoublingTest.lean#L48")[Scale.selects]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 41　这项检验可以失败
#statement[#strong[命题 28　相容性与独立性。] 取式（64）给出的标准力计。零载荷若有分母为零，约定力针指向第一轴。$kappa = 0$ 和 $kappa = 1$ 都满足第 39 节所有实验。只有前者满足提议 D。]

#graphic("calibration-balance.svg")[图 4　左图应在一与二两处比较同一条曲线。右图给出两个比值的差如何确定剩余参数。]

#strong[推论 29。] 对通过第 39 节检验的力计，仅检验式（65）就等价于对全部 $r > 0$ 有

#numberedeq("67")[$ R \( r \) = 1 . $]

证明只需将定理 27 的参数消去。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoublingTest.lean#L91")[Scale.possible] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoublingTest.lean#L95")[Scale.independent] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoublingTest.lean#L52")[Scale.all\_scales] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L219")[Standard.test]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 42　通过检验以后如何确定做功
由空载向 $\( \| q \| \, sqrt(v) \)$ 施加一条允许的行程。这里 $q$ 为有符号的法向迹，$v gt.eq 0$ 为离散度。两载荷速度连续，行程内部总载荷为正。实际读数定义为

#numberedeq("68")[$ w = integral_0^1 \( X x' + Y s' \) thin d u . $]

#statement[#strong[定理 30　跨仪器的一致性。] 所有通过第 39 节和提议 D 的力计，在任意合规行程上都给出同一个值]

#numberedeq("69")[$ w_0 \( q \, v \) = sqrt(q^2 + v) . $]

#strong[证明。] 第 39 节的分类使被积函数为式（64）的根式沿行程的导数。由单位向量界可积。积分得到终点半径减起点半径，使用定理 27 消去参数。命题 28 给出至少一台合格力计，故一致性有实际的数学实例。

这里的绝对零点由两个载荷同时为空确定。它属于这族仪器的标定。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L109")[Stroke.independent] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L151")[Needle.absolute] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoublingTest.lean#L60")[Scale.absolute] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoublingTest.lean#L65")[Scale.unique]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 43　用一对非重合历史校验量子探针
取同一驱动下两条不同的参考试验历史。作为校验用的读数，任取一个实际传输步骤和链路，测量第 25 节的和 $I_(*)$。

#statement[#strong[引理 31　非零参考。] 该和严格为正，且等于入口量子问题的最优收益值。第 14 节的轨道 $z_1 \, z_2$ 就给出一个实例。]

#strong[证明。] 定理 16 提供末端与入口的一致性，定理 8 保证正对比度，再应用引理 14。

在任意正对角载荷 $r$，把力针方向制备为布洛赫向量，

#numberedeq("70")[$ upright(bold(b))_r = \( Y \( r \, r \) \, 0 \, X \( r \, r \) \) . $]

因为分量平方和为一，这是合法的纯态。力针到探针的转换可用独立的偏振测量核对。如果待测历史恰好相同，仍可使用这对独立的校验历史。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoubleQubit.lean#L54")[Pilot.standard] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoubleQubit.lean#L46")[Pilot.actual] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoubleQubit.lean#L49")[Pilot.live] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceReading.lean#L66")[Qubit.pure]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 44　两次偏振比与力针方向
对 $T = sigma_z \, sigma_x$，在校验问题上测四档偏移的对称收益 $S_T$。令

#numberedeq("71")[$ overline(T)_r = 1 / 8 sum_(a \, l = plus.minus 1) a l thin \[ I_(*) \/ S_T \( a \, l \) - 1 \] . $]

#statement[#strong[命题 32　探针等价。] 上式中的分母为正。用两套允许的校验台分别在一与二测量比值，]

#numberedeq("72")[$ R_(upright(o b s)) \( r \) = overline(sigma_z)_r \/ overline(sigma_x)_r = R \( r \) . $]

#strong[证明。] 一次评分的对称份额为 $I_(*) \/ \( 1 + m \)$。引理 31 允许取商。偏置和接线都取正负两档，在式（31）中只保留同时对两者为奇的混合项。得到 $T$ 的期望，分别为 $X \, Y$。由式（64），这里的 $Y$ 为正。

所以观测的两个比值相等当且仅当提议 D 通过。校验使用的是实测称序和，不以目标做功作为输入。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceReading.lean#L85")[Qubit.observed] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoubleQubit.lean#L70")[Pilot.read] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoubleQubit.lean#L78")[Pilot.test] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoubleQubit.lean#L81")[Pilot.bias]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 45　固定端点与可观测误差
力针的两分量可由两项固定端点虚位移求得。令作用量改变为

#numberedeq("73")[$ cal(A) \( r \) mapsto cal(A) \( r \) + f \( y_1 \) - f \( y_0 \) . $]

对位移参数 $r$ 求导时两端配置固定，所以导数不变。由此比值、检验结果和所有行程的读数都不变。所用端点函数可任意选取。

#statement[#strong[定理 33　未通过倍增时的偏差。] 若满足第 39 节，即使两个比值有差异，仍有]

#numberedeq("74")[$ 0 lt.eq sqrt(q^2 + v) - w lt.eq 2 \[ R_(upright(o b s)) \( 1 \) - R_(upright(o b s)) \( 2 \) \] . $]

#strong[证明。] 由式（64）积分，$w = sqrt(\( kappa + \| q \| \)^2 + v) - kappa$。令 $x = \| q \|$，向量 $\( x \, sqrt(v) \)$ 沿第一轴增加 $kappa$ 时，长度增量介于零与 $kappa$。再用定理 27 和命题 32。

对体积为 $V$ 的均匀单元，右边再乘体积。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceReading.lean#L40")[Assay.unchanged] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoublingTest.lean#L71")[Scale.uniform] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/SectionWork.lean#L89")[Patch.drift] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CalibratedWork.lean#L28")[Pilot.residual]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 46　把各方向的尺度变化率写进能量
取体积 $V > 0$、空间截面曲率在对偶标架中的矩阵 $cal(C)$ 和对称伸缩率张量 $H$。测量时钟速和长度须指向同一个法向。定义

#numberedeq("75")[$ J = cal(C) + "cof" H \, quad q = "tr" J \, #h(2em) v = 6 / 5 norm(J - q upright(bold(1)) \/ 3)_F^2 . $]

在平直空间的主方向，$H$ 的三个对角元为 $h_i = dot(a)_i \/ a_i$。于是

#numberedeq("76")[$ J = "diag" \( h_2 h_3 \, h_3 h_1 \, h_1 h_2 \) . $]

这保留了伸缩率张量的非线性信息。一般曲率与形变未必能同时对角化。应先在同一标架完成矩阵运算，再取迹和离散度。

为方便比较均匀单元的两部分贡献，记

#numberedeq("77")[$ L = V q \, #h(2em) A = V^2 v gt.eq 0 . $]

这些量取自几何，与待测的标记读数可以分别取得。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/SectionWork.lean#L32")[Patch.J] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/SectionWork.lean#L35")[Patch.load] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/SectionWork.lean#L36")[Patch.shearTerm] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/SectionWork.lean#L38")[Patch.positive]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 47　正性与真空零点
#statement[#strong[定理 34　单元报告。] 设体积 $V > 0$，仪器通过提议 D。把任一实际行程读数乘以该体积，则报告唯一，]

#numberedeq("78")[$ W = V sqrt(q^2 + v) = sqrt(L^2 + A) gt.eq \| L \| . $]

且

#numberedeq("79")[$ W = 0 med arrow.l.r.double med J = 0 . $]

#strong[证明。] 前式由定理 30 及正体积得到。若做功为零，迹和离散度同时为零。由式（75），矩阵的无迹部分为零，再用迹为零即得零矩阵。反向直接代入。

所以正性可由可检验的几何条件推出。零矩阵是这台仪器的零点，未必意味着所有四维曲率分量都为零。稍后会看到，封闭且真空的平直三环面可以给出严格的零报告。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/SectionWork.lean#L55")[Patch.value] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/SectionWork.lean#L63")[Patch.unique] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/SectionWork.lean#L66")[Patch.dominates] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/SectionWork.lean#L73")[Patch.silent]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 48　把物质源接到几何约束
#strong[物理输入 N。] 对所考察的单位制和物质模型，令四臂标记源给出整个单元的法向物质项。由爱因斯坦法向方程，

#numberedeq("80")[$ V_t "tr" J_t = M_t . $]

这是关于源和几何的同时刻检验。两边都能独立测量。它不含待求的做功，也没有规定两个时刻的源要相等。

#statement[#strong[定理 35　从早期读数预报单元做功。] 取一次同标签的末端和 $I_s$，力计通过第 39、40 节。令]

#numberedeq("81")[$ hat(M)_t = b_t + \( 53 - 24 sqrt(1 - 2 I_s) \) g_t . $]

则一个数是时刻 $t$ 的报告，当且仅当

#numberedeq("82")[$ W_t = sqrt(hat(M)_t^2 + A_t) . $]

#strong[证明。] 先由推论 18 将实际标记源换成式（81）。再以式（80）识别 $L_t$。将这同一项代入定理 34，得到等价性与 $W_t gt.eq hat(M)_t > 0$。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockEnergy.lean#L42")[Trial.normal] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockEnergy.lean#L60")[Trial.transports] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockEnergy.lean#L77")[Trial.law] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockEnergy.lean#L82")[Trial.recovered]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 49　从场测量直接进入做功公式
第 13 节的两条场允许使用不同的检测站，取同一参考时刻 $s$。由两次式（2）得到位置，按式（20）计算 $d_s$。

#statement[#strong[定理 36　观测标定。] 在定理 35 的条件下，另按第 43、44 节以实测探针比值检验倍增。若检验通过，对任意固定端点项，报告满足]

#numberedeq("83")[$ W_t^2 = \[ b_t + \( 29 + 12 d_s \) g_t \]^2 + V_t^2 v_t . $]

#strong[证明。] 命题 32 把探针比值等同于力分量比值。第 45 节排除作用量端点函数的影响。由式（41），标记信息等于 $F \( d_s \)$。代入式（81），使用 $1 - d_s \/ 2 > 0$ 选根，再用式（82）。

可在同一试验中用正的末端和兼作校验与源传递。若为零，另取参考试验即可。改变参考场会改变输入，必须重新标定。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BulkLaw.lean#L28")[Standards.measured] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BulkLaw.lean#L46")[Standards.forecast] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CalibratedWork.lean#L51")[Pilot.source] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CalibratedWork.lean#L46")[Pilot.one\_trial]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 50　非静态系统的精确差分律
#strong[推论 37　两个时刻的差。] 对两组满足定理 35 的数据，允许每次使用不同的合格力计。取共同的早期标记读数 $I$。令

#numberedeq("84")[$ B_t \( I \) = b_t + \( 53 - 24 sqrt(1 - 2 I) \) g_t . $]

则

#numberedeq("85")[$ W_t^2 - W_s^2 = B_t \( I \)^2 - B_s \( I \)^2 + A_t - A_s . $]

#strong[证明。] 用相同的 $I$ 两次代入式（82），平方相减即可。两个正报告之和不为零，故还可除以 $W_t + W_s$ 得到做功之差。

式（85）区分了两项来源。谱线响应由方向长度和材料决定。方向离散度还用到瞬时速率及空间曲率。若只知总和守恒，这些数据都没有被固定。

这是一条不同几何之间的检验关系。未知的未来标尺仍需由动力学求解或由观测取得。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockEnergy.lean#L65")[Trial.universal] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockEnergy.lean#L94")[Trial.change\_sq] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/SectionWork.lean#L70")[Patch.square]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 51　证明中哪些前提互相独立
#strong[时钟。] 由式（3）至（21）得到对比度守恒，只用了角度、因果载流和参考运动。它与能量单位无关。

#strong[接收。] 式（41）需要单标签接口和可逆的实际传输。标记可读性与材料供给自洽性是两个问题。若改动供给，应重新验证介质响应。

#strong[标定。] 空载与双载荷实验在不调用场方程的情况下推出式（69）。而式（80）使用场方程与物质模型，不用力计。只有合并这两项和标记传递，才能得到式（82）。

#strong[范围。] 在以下宇宙算例中，参考钟提供输入的无量纲标记参数。算例的实际应力按指定谱线计算。没有把一条无限标定圆柱作为附加物质塞进紧空间。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L78")[Standards.outputs] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockCode.lean#L96")[Trial.conserved] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CalibratedWork.lean#L38")[Pilot.calibrated] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/SectionWork.lean#L55")[Patch.value]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 52　六根标尺怎样读出完整张量
在同一局部休止空间内，取所有标尺的标签集 $X$。对每个固定的标签 $i$，长度 $ell_i > 0$ 满足

#numberedeq("86")[$ dot(ell)_i \( t \) = h_i \( t \) ell_i \( t \) . $]

每次可另选六个标签，分别沿下列直线和它们的循环置换。

#numberedeq("87")[$ n_plus.minus = \( sqrt(p) \, plus.minus sqrt(q) \, 0 \) \, quad p = 1 / 2 \( 1 - 1 \/ sqrt(5) \) \, quad q = 1 - p . $]

#statement[#strong[引理 38　方向反演。] 若六个变化率等于对应的 $n^top H n$，则唯一解码出整个对称矩阵 $H$。]

#strong[证明。] 同一对相减得到 $4 sqrt(p q) thin H_12$。三对均值由对角元经循环矩阵给出，行列式 $p^3 + q^3 > 0$。逐分量求逆即得结论。

式（86）的导数按固定标签取。选择标签的规则可以随时间改变。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L40")[Frame.correct] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L38")[Frame.speeds] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L44")[Frame.atTime]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 53　几何和材料各需要多少数据
把完整的标尺配置写成 $ell \( t \)$。输入还包括三个在区间内固定的函数

#numberedeq("88")[$ ell mapsto (V \( ell \) \, med cal(C) \( ell \) \, med \( b \( ell \) \, g \( ell \) \)) . $]

第一个函数给出正体积，第二个给出空间曲率，第三个给出谱线。曲率一般需要邻域数据，故标签可囊括一整片区域。只给一点的六个长度，通常无法重建曲率。

谱线函数是可反驳的材料假设。在相同标尺配置下若温度漂移使谱线变化，式（88）就不适用。可以另建状态方程并重新检验零功率条件。

再要求每时刻满足法向约束 N。它只匹配同一时刻的源与几何，没有在不同时刻之间施加能量等式。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L47")[Frame.band] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L77")[Frame.coupled] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L82")[Frame.directional]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 54　各方向伸缩下的预报式
#statement[#strong[定理 39　方向尺度律。] 设第 52、53 节各条件成立，力计通过检验。用早期试验中任意同标签的和 $I_s$，计算]

#numberedeq("89")[$ M_t & = b \( ell_t \) + \( 53 - 24 sqrt(1 - 2 I_s) \) g \( ell_t \) \,\ J_t & = cal(C) \( ell_t \) + "cof" H_t . $]

报告的充要条件是

#numberedeq("90")[$ W_t = sqrt(M_t^2 + 6 / 5 V \( ell_t \)^2 norm(J_t - \( "tr" J_t \) upright(bold(1)) \/ 3)_F^2) . $]

#strong[证明。] 用引理 38 将六个方向读数解码为 $H_t$，依式（88）构建单元并应用定理 35。反向由定理 35 恢复实际行程。

体积变化率只给出伸缩率的迹。余子式项保留各向异性，即使体积瞬时不变也会有贡献。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L82")[Frame.directional] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockEnergy.lean#L77")[Trial.law] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/SectionWork.lean#L32")[Patch.J]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 55　静态条件究竟约束了什么
#strong[定义。] 在一个实时间区间 $T$ 上，静态意指

#numberedeq("91")[$ forall t in T \, med forall i in X \, #h(2em) h_i \( t \) = 0 . $]

#statement[#strong[引理 40　静态的几何后果。] 对同一区间任意两点 $s \, t$，]

#numberedeq("92")[$ ell_s = ell_t \, #h(2em) H_t = 0 \, #h(2em) J_t = cal(C) \( ell_s \) . $]

#strong[证明。] 对每个固定标签，式（86）使长度导数处处为零。由中值定理，长度在区间上恒定。再对全部标签取函数外延。六个零读数解得零矩阵，其余子式也全为零。

此处未要求时钟、控制器或物质的内部态不变。也未要求某个时间坐标的平移保持四维度规。仅在两个孤立时刻测得零速率则不能使用中值定理。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L48")[Frame.still] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L52")[Frame.fixed] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L62")[Frame.rest] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L68")[Frame.intrinsic]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 56　由称序和到静态单元守恒
#statement[#strong[定理 41　静态单元守恒。] 在定理 39 的条件下再取式（91）。给定同一试验和两次合格的行程，允许更换力计。则]

#numberedeq("93")[$ W_s = W_t . $]

#strong[证明。] 在 $s$ 做一次同标签测量。两次应用定理 39，均使用这一个 $I_s$。推论 18 保证它在第二次应用中仍代表实际源。接着用引理 40 换掉第二次的标尺和张量，式（89）、（90）的每一项都相同。

同一台仪器若用探针通过倍增实验，允许两次使用不同的作用量端点函数，结论不变。

证明不需要先选定时间平移生成元，也没有用到全局功率为零的前提。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L92")[Frame.static] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CalibratedWork.lean#L61")[Pilot.static] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockEnergy.lean#L60")[Trial.transports] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L78")[Standards.outputs]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 57　从单元到整张切片
用固定测度空间 $\( Omega \, mu \)$ 标记材料单元。离散单元可用计数测度。连续描述下应约定 $V_t \( x \) thin d mu$ 是对应的物理体积元，避免把体积计算两次。

#statement[#strong[定理 42　扩展总量唯一。] 给每个标签配一台通过检验的力计。全体实际行程的非负积分唯一，取值于 $\[ 0 \, + oo \]$，]

#numberedeq("94")[$ E_t = integral_Omega sqrt(L_t \( x \)^2 + A_t \( x \)) thin d mu \( x \) . $]

#strong[证明。] 定理 34 在每点把任何报告改写为同一个函数值。反过来，这一函数逐点给出一份合格报告。故存在且积分唯一。

形式化使用扩展非负下积分。讨论通常的积分、零点和有限性时另要求 $L_t \, A_t$ 可测。更换材料测度或观察者需要另行比较。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockBulk.lean#L42")[Patch.sum] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockBulk.lean#L44")[Patch.bill] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockBulk.lean#L56")[Patch.charged] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockBulk.lean#L64")[Patch.exists\_one]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 58　积分收敛的两个独立检验
#statement[#strong[定理 43　有限性与零点。] 在定理 42 的可测情形，省略时刻下标。有]

#numberedeq("95")[$ E < oo med arrow.l.r.double med integral \| L \| thin d mu < oo med and med integral sqrt(A) thin d mu < oo \, $]

#numberedeq("96")[$ E = 0 med arrow.l.r.double med J = 0 quad mu upright("-a.e.") $]

#strong[证明。] 逐点有

#numberedeq("97")[$ max \( \| L \| \, sqrt(A) \) lt.eq W lt.eq \| L \| + sqrt(A) . $]

两侧均可平方验证。由非负积分的单调性和可加性得式（95）。非负可测函数积分为零等价于几乎处处为零，再用式（79）即得式（96）。

这给出了精确门槛。局部速率有界、历史可区分、远处仪器干扰消失，均未自动给出这两个空间积分。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockBulk.lean#L31")[Patch.bounds] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockBulk.lean#L49")[Patch.measurable] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockBulk.lean#L67")[Patch.finite] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockBulk.lean#L87")[Patch.zero]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 59　整体守恒的完整推导
#statement[#strong[定理 44　总做功的尺度律和静态守恒。] 对几乎处处的物理应用可先选取共同的满测度区域。在该区域每个标签上满足定理 39。令 $M_t \( x \)$ 使用该标签在 $s$ 的读数。则实际总量满足]

#numberedeq("98")[$ E_t = integral_Omega sqrt(M_t \( x \)^2 + V_t \( x \)^2 v_t \( x \)) thin d mu \( x \) . $]

若各标签在整个区间满足式（91），则

#numberedeq("99")[$ E_s = E_t . $]

#strong[证明。] 逐点使用定理 39 的两个方向，再用定理 42 即得式（98）。对静态情形，分别取出两次报告，由定理 41 逐点相等。对同一测度积分得到式（99）。

若一个时刻通过式（95），守恒量为有限实数。再有正测度的非零 $J$，则严格为正。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BulkLaw.lean#L69")[Frame.predict] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BulkLaw.lean#L87")[Frame.conserved] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L92")[Frame.static] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L82")[Frame.directional]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 60　删掉称序信息再做一次证明
#statement[#strong[命题 45　几何对照。] 对只用几何数据定义的力计，即使没有钟场传输和法向物质方程，仍有静态总量等式（99）。]

#strong[证明。] 引理 40 和式（88）使几何输入逐点满足

#numberedeq("100")[$ \( V_s \, cal(C)_s \, H_s \) = \( V_t \, cal(C)_t \, H_t \) . $]

由定理 42 立即得证。这里连谱线函数也不需要。

这个对照说明静态几何相等已足以说明同一力计静态读数相等。定理 44 另有可区分的实质内容。它用过去的称序数据与材料标定替代当前几何的迹，预报运动情况下的读数，因而可以与实际迹相互核验。

即使在形式证明中存在一条经过称序守恒的路径，也不能据此断言它是静态结论的必要前提。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockBulk.lean#L104")[Frame.geometric] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockBulk.lean#L115")[Frame.control] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BulkLaw.lean#L87")[Frame.conserved]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 61　用参考读数设定材料增益
选定一对钟和一个参考时刻零。用 $d_t$ 表示它们的对比度，取

#numberedeq("101")[$ c_t = 29 + 12 d_t \, #h(2em) g \( a \) = mu / c_0 a^k \, #h(2em) b = 0 . $]

这里 $mu > 0$ 为单位尺度的载荷参数，$a > 0$ 为无量纲的相对长度，$k$ 为实数。只在制备时测一次 $c_0$。随后材料只感受长度，不读取当前做功。

#statement[#strong[引理 46　实测标定。] 对任何时刻和虚拟尺度，]

#numberedeq("102")[$ M \( t \, a \) = c_t g \( a \) = mu a^k . $]

#strong[证明。] 对零基线、单位增益的试条，在时刻 $t$ 和零分别应用推论 18，两次都用时刻零的读数，得 $c_t = c_0 > 0$。乘以式（101）中的增益即得结论。

选指数是材料输入。称序守恒只让一次标定在以后仍然有效。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/VirtualPressure.lean#L26")[Trial.line\_pos] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/VirtualPressure.lean#L30")[Trial.standardizes] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/VirtualPressure.lean#L42")[Trial.attained] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/VirtualPressure.lean#L47")[Trial.calibrated]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 62　虚拟压缩与真实时间演化
#strong[物理输入 P。] 固定时刻与标记，改变试条尺度。以各向同性虚拟压缩测定压力，并检验这个压力是否给出空间应力。若 $V \( a \) = V_0 a^3$，约定

#numberedeq("103")[$ p \( t \, a \) = - frac(partial_a M \( t \, a \), 3 V_0 a^2) \, #h(2em) rho \( t \, a \) = frac(M \( t \, a \), V_0 a^3) . $]

#statement[#strong[引理 47　状态方程。] 在 $a \, V_0 > 0$ 时，]

#numberedeq("104")[$ partial_a M = k M \/ a \, #h(2em) p = - k rho \/ 3 . $]

#strong[证明。] 固定 $t$ 对式（101）求导，即得第一个等式。代入式（103）得第二式。

这里的微分在试验配置空间中进行。它不涉及真实时间导数。若标记在演化中漂移，即使瞬时压缩公式仍成立，实际功率也可能多出一项。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/VirtualPressure.lean#L50")[Trial.line\_response] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/VirtualPressure.lean#L58")[Trial.pressure] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/VirtualPressure.lean#L60")[Trial.pressure\_value] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/VirtualPressure.lean#L65")[Trial.trial\_work]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 63　均匀解的几何检验
考虑空间常曲率、各方向长度成比例的单元。以固有时求导，写 $H = dot(a) \/ a$，令 $K$ 为参考尺度的空间截面曲率。六个方向速率都等于 $H$。

#statement[#strong[引理 48　法向方程。] 在这种几何下]

#numberedeq("105")[$ J = \( K \/ a^2 + H^2 \) upright(bold(1)) \, #h(2em) v = 0 . $]

在 $8 pi G = 1 \, med Lambda = 0$ 的约定下检验

#numberedeq("106")[$ rho = 3 \( H^2 + K \/ a^2 \) \, #h(2em) p = - 2 dot(H) - 3 H^2 - K \/ a^2 . $]

#strong[证明。] 引理 38 将速率解为标量矩阵，其余子式为 $H^2 upright(bold(1))$。计算迹与离散度。第一条场方程乘以体积，借助式（103），就得到输入 N。

式（106）是几何与源的检验。下面构造的解还要逐分量核验完整的爱因斯坦张量。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/RoundCell.lean#L83")[Round.velocity] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/RoundCell.lean#L87")[Round.shape] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/RoundCell.lean#L74")[Round.Einstein] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/RoundCell.lean#L92")[Round.match\_field]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 64　真实功率的两种读法
#statement[#strong[定理 49　功率。] 在第 61 至 63 节的条件下，取一个开时间区间和一族合格读数。它们满足]

#numberedeq("107")[$ E \( t \) = mu a \( t \)^k \, #h(2em) dot(E) = - p thin dot(V) = k H E . $]

#strong[证明。] 由引理 48 和定理 35，读数等于正源，代入引理 46 得第一式。为计算在 $t$ 的导数，先在其邻域取任意 $s$。由标定不变，

#numberedeq("108")[$ E \( s \) = M \( s \, a \( s \) \) = M \( t \, a \( s \) \) . $]

右端现在只需沿尺度应用链式法则。由式（103）得到 $- p dot(V)$，由式（104）得到 $k H E$。不必假设报告可微，式（108）已经推出该性质。

式（108）的最后一步正是使虚拟压缩公式成为实际功率预报所需的传递。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/RoundCell.lean#L102")[Round.energy] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionWork.lean#L37")[Round.nearby] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionWork.lean#L43")[Round.mechanical] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionWork.lean#L49")[Round.growth]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 65　封闭三球面的正读数
#statement[#strong[定理 50　静止三球面。] 空间为圆三球面，取任意半径 $r > 0$，固有时间轴与空间正交。令]

#numberedeq("109")[$ K = 1 \, quad V_0 = 2 pi^2 \, quad a = r \, quad k = 1 \, quad mu = 6 pi^2 . $]

对任一通过检验的力计，整个无边界空间给出的报告为

#numberedeq("110")[$ rho = 3 \/ r^2 \, #h(2em) p = - 1 \/ r^2 \, #h(2em) E = 6 pi^2 r > 0 . $]

#strong[证明。] 球面的参考体积为 $2 pi^2$。用式（102）、（104）得源密度和负压。由于 $H = dot(H) = 0$，式（106）的两个等式都成立。第 67 节核验其余张量分量。能量值由定理 49 给出，两次读数相等也由定理 41 独立给出。

这里没有无穷远边界。严格正性来自具体的曲率和标定。半径不同的解有不同的读数。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosedStandards.lean#L42")[Closed.field] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosedStandards.lean#L59")[Closed.energy] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosedStandards.lean#L66")[Closed.conserved] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/TensorReading.lean#L71")[Tensor.fixed\_radius]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 66　反例二　同样封闭的真空三环面
取三条周期均为一的坐标，平直时空作空间平移商。度规为

#numberedeq("111")[$ d s^2 = - d t^2 + d x^2 + d y^2 + d z^2 . $]

#statement[#strong[命题 51　空载。] 它满足真空场方程和式（91）。对同一标定族，它的唯一报告为]

#numberedeq("112")[$ J = 0 \, #h(2em) E = 0 . $]

#strong[证明。] 在平直坐标中联络为零，商映射局部等距。空间曲率和伸缩率都为零，使用定理 34。也可在第 67 节的平直式中代入零速率和零导数。

若再声称存在严格正的标记源，输入 N 就使 $0 = V q = M > 0$。因此带源定理不能量化到这个真空例子。强制放入探针并让其引力起作用，会改变所求解的系统。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosedStandards.lean#L78")[Closed.flat] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosedStandards.lean#L85")[Closed.vacuum] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosedStandards.lean#L90")[Closed.unmarked] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/FrameTensor.lean#L40")[Tensor.isotropic]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 67　从曲率收缩到十六个分量
为检验这些例子，用正交标架，号差 $\( - \, + \, + \, + \)$。令前两轴速率为 $U$、第三轴为 $B$。使用方向补论的 Berger 标架参数 $y \, h$。平直和圆球情形分别代入 $\( 0 \, 0 \)$ 与 $\( 1 \/ r \, 2 \/ r \)$。

#statement[#strong[引理 52　全张量。] 爱因斯坦张量为 $"diag" \( Q \, P \, P \, Z \)$，其中]

#numberedeq("113")[$ Q & = U^2 + 2 U B + 2 h y - y^2 \,\ P & = - \( dot(U) + dot(B) + U^2 + B^2 + U B \) - y^2 \,\ Z & = - \( 2 dot(U) + 3 U^2 \) - 2 h y + 3 y^2 . $]

#strong[证明。] 对已核验的四维 Ricci 张量取带号迹，再减去一半标量曲率乘度规。枚举两指标的十六个取值，合并同类项得到式（113），非对角元全为零。

圆球取 $U = B = 0$ 恒成立，直接得到式（110）。平直且各向同性时还原式（106）中 $K = 0$ 的情形。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/FrameTensor.lean#L28")[Tensor.components] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/FrameTensor.lean#L35")[Tensor.flat] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/FrameTensor.lean#L46")[Tensor.round] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/FrameTensor.lean#L54")[Tensor.static]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 68　同一早期标记下的连续解族
在单位坐标体积的平直三环面上，取 $mu = 12$。固定同一个钟试验。允许指数 $- 1 lt.eq k lt.eq 1$ 改变。用公共固有时区间 $t > - 1 \/ 4$，写

#numberedeq("114")[$ lambda = 3 - k \, quad u = 1 + lambda t \, quad a = u^(2 \/ lambda) \, quad H = 2 \/ u . $]

#statement[#strong[引理 53　无奇异初值。] 在这个区间，]

#numberedeq("115")[$ a > 0 \, quad dot(a) = H a > 0 \, quad dot(H) = - lambda / 2 H^2 \, #h(2em) a^3 = a^k u^2 . $]

#strong[证明。] 由 $2 lt.eq lambda lt.eq 4$ 得 $u > 0$。对正底数的实幂求导，利用 $dot(u) = lambda$。最后一式由 $a^(3 - k) = u^2$ 得到。

每个成员在 $t = 0$ 都从同一物理尺度、同一膨胀率出发。参数改变的是材料在下一次虚拟压缩中表现出的响应。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PowerFlow.lean#L58")[Index.scale] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PowerFlow.lean#L62")[Index.clock] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PowerFlow.lean#L69")[Index.accel] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PowerFlow.lean#L75")[Index.volume]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 69　所有成员都满足场方程
#statement[#strong[命题 54　可实现的膨胀。] 对每个 $k$，式（114）满足完整的爱因斯坦方程，且]

#numberedeq("116")[$ rho = 3 H^2 > 0 \, quad p = - k H^2 \, quad 3 \| p \| lt.eq rho . $]

#strong[证明。] 由引理 53，

#numberedeq("117")[$ rho = frac(12 a^k, a^3) = 12 / u^2 \, #h(2em) - 2 dot(H) - 3 H^2 = \( lambda - 3 \) H^2 . $]

式（104）给出的压力就是最后一项。由引理 52 的平直特例，四维逐分量相等。最后用 $\| k \| lt.eq 1$ 得到式（116）的界。

这些解的密度为正，压力绝对值至多是密度的三分之一，因而在正交无热流标架内还满足主导能量条件。没有预设一个时间守恒的总能量。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionWork.lean#L76")[Index.material] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionWork.lean#L84")[Index.field] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionWork.lean#L96")[Index.dominant] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/FrameTensor.lean#L63")[Tensor.expanding]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 70　反例三　膨胀中三种功率符号
#statement[#strong[定理 55　同初值分岔。] 上述全体成员在零时刻满足]

#numberedeq("118")[$ a = 1 \, quad H = 2 \, quad E = 12 \, quad dot(E) = 24 k . $]

#graphic("calibration-power.svg")[图 5　左图为尺度，右图为总做功与初值之比。实线、点线、虚线分别取指数一、零和负一。]

#strong[证明。] 代入式（114）和定理 49 即得。特别取 $k = - 1 \, 0 \, 1$，功率依次为 $- 24 \, 0 \, 24$。第 15 节的钟可使每次共同的称序读数严格为正。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionSigns.lean#L41")[Index.accepted] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionSigns.lean#L61")[Index.slope] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionSigns.lean#L75")[Expansion.three] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionSigns.lean#L28")[Expansion.visible]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 71　材料响应无法由瞬时读数消去
#strong[推论 56　不存在统一的瞬时功率函数。] 即使加入当时的谱线对 $\( b \, g \)$，也不存在一个函数对上述全体成员都满足

#numberedeq("119")[$ dot(E) = f \( I \, a \, H \, E \, b \, g \) . $]

#strong[证明。] 由式（101），单位尺度时谱线对为 $\( 0 \, 12 \/ c_0 \)$，与指数无关。取同一试验，定理 55 在指数为一与负一时给出完全相同的六个输入和不同的输出。相减即矛盾。

若再测量 $g' \( 1 \)$，即可识别这个解族中的 $k$，恢复定理 49。场方程与所选压力律共同决定功率。

各向同性时离散项恒为零。下一步让它在匹配时刻也非零，并考察增加全部方向数据能否解决歧义。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionSigns.lean#L51")[Index.common\_signal] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionSigns.lean#L46")[Index.common\_band] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionSigns.lean#L55")[Index.equal\_data] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionSigns.lean#L80")[Expansion.impossible]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 72　让两个方向共同伸缩
在另一族无边界三环面上，各坐标周期仍为一。令 $u > 0$，固有时为 $tau = u^3$。取 $0 lt.eq lambda lt.eq 1$，度规和长度为

#numberedeq("120")[$ d s^2 & = - 9 u^4 d u^2 + a^2 d x^2 + b^2 d y^2 + c^2 d z^2 \,\ a = b & = u^2 \, #h(2em) c = \( 1 - lambda \) u + lambda \( 3 + u^4 \) \/ 4 . $]

本节的 $b \, c$ 只指方向长度。令 $D = \( 3 u^2 \)^(- 1) d \/ d u$。撇号仍表示对 $u$ 的普通导数。

#statement[#strong[引理 57　固有速率。] 体积和长度均严格为正，且]

#numberedeq("121")[$ V = u^4 c \, quad U = D a \/ a = frac(2, 3 u^3) \, quad B = D c \/ c = frac(c', 3 u^2 c) . $]

#strong[证明。] 纵向尺度是两个正函数的凸组合。分别对长度求导并除以正的钟速和长度。

这样可以区分坐标速度和实际固有速率。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialMetric.lean#L32")[Biaxial.proper] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialMetric.lean#L38")[Biaxial.velocity] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialMetric.lean#L80")[Mix.positive] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialMetric.lean#L93")[Mix.longitudinal]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 73　由横向标尺制备材料
用 $r = \( a b \)^(1 \/ 4)$ 控制增益。令基线为零，增益为 $M_lambda \( r \) \/ c_0$，其中 $c_0$ 取式（101）的标定因子，

#numberedeq("122")[$ M_lambda \( r \) = frac(8 \( 1 - lambda \), 9 r) + frac(lambda, 3 r^2) + frac(5 lambda r^2, 9) . $]

按引理 46 的同一标定步骤，实际源为 $M_lambda \( u \)$。单位尺度给出

#numberedeq("123")[$ M_lambda \( 1 \) = 8 \/ 9 \, quad M'_lambda \( 1 \) = 4 \( 3 lambda - 2 \) \/ 9 . $]

#graphic("calibration-levels.svg")[图 6　两端成员的纵向长度相切，标记源相交。实线为零，虚线为一。]

共同的谱线值没有固定谱线对标尺的导数。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialBand.lean#L57")[Mix.current] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialBand.lean#L62")[Mix.loaded] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialBand.lean#L27")[Mix.tuned] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialBand.lean#L29")[Mix.variation]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 74　把各向异性压力单独算出
#statement[#strong[命题 58　压力与正性。] 对每个方向分别取固定其余长度的虚拟压缩。取压力为源对该方向对数长度的负偏导除以体积。沿式（120）有]

#numberedeq("124")[$ rho = M / V \, #h(2em) p_x = p_y = P = - frac(u M', 4 V) \, #h(2em) p_z = 0 . $]

此处 $M = M_lambda \( u \)$。由此得到

#numberedeq("125")[$ 0 < rho \, #h(2em) 2 \| P \| lt.eq rho \, #h(2em) D M = - 2 U P V . $]

#strong[证明。] 两个横向对数导数各给出 $r \/ 4$，纵向导数为零。式（122）是正系数或零系数的幂之和，指数绝对值至多为二，故 $\| u M' \| lt.eq 2 M$。最后用 $D M = M' \/ \( 3 u^2 \)$ 和式（121）。

形式化从式（124）的压力定义出发。最后的等式由微分得到，没有用作演化公理。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialBand.lean#L70")[Mix.measured] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialBand.lean#L76")[Mix.elastic] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialBand.lean#L87")[Mix.dominant] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialWork.lean#L41")[Mix.pressure\_work]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 75　源、几何和应力的独立核对
定义带体积的两个截面量

#numberedeq("126")[$ X = V U B = frac(2 c', 9 u) \, #h(2em) Z = V U^2 = frac(4 c, 9 u^2) . $]

#statement[#strong[定理 59　双轴解。] 对每个成员每个 $u > 0$，都有]

#numberedeq("127")[$ 2 X + Z = M \, #h(2em) G_(alpha beta) = "diag" \( rho \, P \, P \, 0 \) $]

成立于正交标架。曲率矩阵为 $J = "diag" \( X \, X \, Z \) \/ V$。

#strong[证明。] 将 $c$ 和 $c' = 1 - lambda + lambda u^3$ 代入式（126）合并，即得第一式和法向分量。纵向分量用 $D U = - 2 \/ \( 3 u^6 \)$ 归零。横向分量将 $B$ 求导，代入引理 52，得到

#numberedeq("128")[$ - \( D U + D B + U^2 + B^2 + U B \) = - u M' \/ \( 4 V \) . $]

余下分量为零。由完整曲率的空间截面或直接取余子式得到同一个 $J$。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialField.lean#L39")[Mix.spectrum] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialField.lean#L64")[Mix.einstein] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/FrameTensor.lean#L70")[Tensor.shearing] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/FrameTensor.lean#L76")[Tensor.gravity]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 76　同一预报在两条路径上相遇
#statement[#strong[定理 60　含方向离散度的报告。] 在定理 59 的模型中，用任一同标签的早期读数 $I_s$ 及当地谱线，令 $hat(M)$ 取式（81），$Delta = X - Z$。则]

#numberedeq("129")[$ V G_00 & = hat(M) = M_lambda \( u \) > 0 \,\ E & = sqrt(hat(M)^2 + 4 / 5 Delta^2) . $]

#strong[证明。] 第一条路径从定理 59 的法向约束进入定理 35。三个截面量有两个相等，式（75）使离散项化为 $4 Delta^2 \/ 5$。这给出含早期读数的报告。

第二条路径先从单位时刻的标定求实际源，再由式（127）等同于 $V G_00$。由推论 18 两条路径相合，报告也被唯一确定。

此处源和总做功之差可直接测出。它在 $Delta eq.not 0$ 时严格为正。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialWork.lean#L27")[Mix.earlier] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialWork.lean#L35")[Mix.actual] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/TensorReading.lean#L39")[Tensor.realized] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/TensorReading.lean#L50")[Tensor.calibrated]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 77　反例四　相同的全部方向数据
#statement[#strong[引理 61　共同事件。] 在 $u = 1$，对固定钟试验改变材料参数。每个成员都有]

#numberedeq("130")[$ \( a \, b \, c \) = \( 1 \, 1 \, 1 \) \, #h(2em) \( U \, U \, B \) = \( 2 \/ 3 \, 2 \/ 3 \, 1 \/ 3 \) . $]

体积为一，空间平直，所以

#numberedeq("131")[$ J = "diag" \( 2 \, 2 \, 4 \) \/ 9 \, quad A = 16 \/ 405 \, quad E^2 = 112 \/ 135 . $]

在这个事件，源、谱线、称序和、力计读数和全部方向投影也都相同。

#strong[证明。] 两个端点函数及其一阶导数在一处都等于一，故任意凸组合亦然。用式（123）、（126）和（129），并用共同试验的读数传递。于是 $M = 8 \/ 9 \, med Delta = - 2 \/ 9$，立即算出式（131）。

这里匹配的是完整标尺和速率张量。没有要求加速度或切向应力相同。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialMetric.lean#L74")[Mix.joint] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialSigns.lean#L40")[Mix.matched] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialSigns.lean#L47")[Mix.faithful] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialWork.lean#L61")[Mix.first]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 78　以固有时计算两个斜率
#statement[#strong[命题 62　源与总量。] 在引理 61 的事件，]

#numberedeq("132")[$ D M = frac(4 \( 3 lambda - 2 \), 27) \, #h(2em) D \( E^2 \) = frac(32 \( 9 lambda - 7 \), 405) . $]

#strong[证明。] 第一式由式（123）除以钟速三。对式（126）逐项求导，用 $c'' \( 1 \) = 3 lambda$，得到

#numberedeq("133")[$ Delta' \( 1 \) = frac(2 \( 3 lambda + 1 \), 9) \, #h(2em) D Delta = frac(2 \( 3 lambda + 1 \), 27) . $]

对式（129）平方求导，

#numberedeq("134")[$ D \( E^2 \) = 2 M thin D M + 8 / 5 Delta thin D Delta . $]

代入引理 61 和式（133）即得第二式。因为 $E > 0$，除以 $2 E$ 得总量的固有时间导数。式（125）只决定第一项中的源变化率。

若误用坐标导数，两个数值都会相差三倍。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialSigns.lean#L56")[Mix.response] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialWork.lean#L52")[Mix.initial\_change] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialWork.lean#L65")[Mix.rate] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialWork.lean#L77")[Mix.slope\_work]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 79　源稳定和总量稳定的差别
#strong[推论 63　两种抵消。] 在同一个匹配事件，出现

#numberedeq("135")[$ lambda = 2 \/ 3 : & quad D M = 0 \, quad D E < 0 \,\ lambda = 7 \/ 9 : & quad D M > 0 \, quad D E = 0 . $]

#graphic("calibration-shear.svg")[图 7　上方实线为总量，下方虚线为源。左图只有源的切线水平，右图只有总量的切线水平。]

#strong[证明。] 在式（132）代入两参数，并用 $E > 0$ 判定符号。第一种材料的压力功为零，第二种材料的压力功恰好被式（134）中的几何贡献抵消。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialSigns.lean#L74")[Biaxial.independent] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialSigns.lean#L67")[Biaxial.speeds] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialWork.lean#L48")[Mix.displacement]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 80　无法把功率写成共同快照的函数
#statement[#strong[定理 64　方向数据仍然不够。] 把引理 61 的全部匹配输入记为 $cal(R)$。即使只在第 75 节的完整场解中，也不存在对每个材料都正确的函数]

#numberedeq("136")[$ D E = f \( cal(R) \) . $]

#graphic("calibration-slopes.svg")[图 8　实线与虚线的过零位置不同。右图放大两种抵消附近的材料区间。]

#strong[证明。] 定理 59、60 和命题 58 核验全部成员。取两端成员，由式（132）得到相反的功率符号，引理 61 却给出同一个函数输入。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/TensorReading.lean#L28")[Tensor.certified] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/TensorReading.lean#L39")[Tensor.realized] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialSigns.lean#L82")[Biaxial.no\_formula] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/TensorReading.lean#L45")[Tensor.fails]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 81　反例五　同一时空的两种同步
力计在同一切片上给出唯一报告，能否排除同步方式的影响？考虑紧空间 $S^1 times S^2$，圆周参数 $x$ 的周期为 $2 pi$，球面半径为一。取

#numberedeq("137")[$ d s^2 = - d t^2 + d x^2 + d Omega_2^2 . $]

这组坐标中的空间完全不动。保留同一个四维度规，在其中选取图面

#numberedeq("138")[$ t = T \( s \, x \) = s + 1 / 2 sin s sin x \, #h(2em) s in bb(R) . $]

直接对时标和空间求导，有

#numberedeq("139")[$ T_s = 1 + 1 / 2 cos s sin x \, #h(2em) v = T_x = 1 / 2 sin s cos x . $]

本节用 $v$ 表示图面斜率，离散度另写。所得图面和斜率均按空间周期闭合。$T_s$ 是固定坐标处两种时间的比值，有移位时要将其与法向钟速区分。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphClock.lean#L23")[Tilt.stamp] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphClock.lean#L28")[Tilt.clock] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphClock.lean#L31")[Tilt.spatial] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphClock.lean#L58")[Tilt.periodic]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 82　确实覆盖整个时空
#statement[#strong[引理 65　全局分叶。] 图面式（138）光滑、彼此不交，覆盖所有事件。诱导线元为]

#numberedeq("140")[$ d ell^2 = L^2 d x^2 + d Omega_2^2 \, #h(2em) L = sqrt(1 - v^2) gt.eq sqrt(3) \/ 2 . $]

#strong[证明。] 固定 $x$ 有 $T_s gt.eq 1 \/ 2$，因此严格单调。给定任意 $t$，因 $\| T \( s \, x \) - s \| lt.eq 1 \/ 2$，有

#numberedeq("141")[$ T \( t - 1 \, x \) lt.eq t - 1 \/ 2 < t < t + 1 \/ 2 lt.eq T \( t + 1 \, x \) . $]

由介值定理和严格单调性，$T$ 取目标值恰好一次。导数不消失使局部逆光滑。周期相容保证这些逆在圆周上相接。

在叶上 $d t = v thin d x$，代入式（137）并用 $\| v \| lt.eq 1 \/ 2$，即得式（140）。所以每个叶都类空，没有退化点或删去的空间端点。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphClock.lean#L43")[Tilt.future] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphClock.lean#L49")[Tilt.global] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphClock.lean#L68")[Tilt.spacelike] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphClock.lean#L72")[Tilt.induced]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 83　引力源保持相同的法向密度
取沿 $t \, x$ 的单位基向量 $T_0 \, X$ 和球面上的单位正交向量 $Y \, Z$。度规为正交直积，唯一独立的非零空间截面曲率为球面曲率一。

#statement[#strong[引理 66　正交投影。] 标量曲率为二，且]

#numberedeq("142")[$ G \( a \, b \) = a^0 b^0 - a^1 b^1 . $]

图面的未来单位法向和圆周单位切向为

#numberedeq("143")[$ n = \( T_0 + v X \) \/ L \, #h(2em) e = \( v T_0 + X \) \/ L . $]

#strong[证明。] 沿两球面方向分别收缩得 Ricci 对角元一，另两项为零。减去度规乘标量曲率之半得到式（142）。在式（143）代入 $L^2 = 1 - v^2$，即得正交归一和

#numberedeq("144")[$ G \( n \, n \) = 1 \, quad G \( n \, e \) = 0 \, quad G \( e \, e \) = - 1 . $]

球面方向的压力为零。可取沿圆周有张力的各向异性应力作源。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ProductGravity.lean#L46")[Tilt.stress] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ProductGravity.lean#L55")[Tilt.ortho] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ProductGravity.lean#L65")[Tilt.projection] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ProductConnection.lean#L32")[Tensor.archived]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 84　为什么非零伸缩率不改变此处的矩阵
#statement[#strong[引理 67　秩一弯曲。] 在基 $\( e \, Y \, Z \)$ 中，沿法向的空间伸缩率和曲率组合为]

#numberedeq("145")[$ H = "diag" \( v_x \/ L^3 \, 0 \, 0 \) \, #h(2em) J = J_0 = "diag" \( 1 \, 0 \, 0 \) . $]

#strong[证明。] 对式（143）的法向沿 $x$ 求导并与 $e$ 缩并。归一化因子的导数乘到正交项上而消失。再除以 $L$ 换为单位切向。由于球面独立，其他方向导数均无贡献。

秩至多为一的矩阵余子式全为零。圆周按弧长改写后，空间仍局部为直线和单位球面的乘积。代入式（75）得证。

在 $x = pi \/ 2$，第一项从 $s = 0$ 的零变为 $s = pi \/ 2$ 的负二分之一。倾斜叶族不满足定理 41 的静态条件。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphStrain.lean#L30")[Tilt.bending] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphStrain.lean#L45")[Tilt.differs] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphStrain.lean#L49")[Tilt.flat\_compound] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphStrain.lean#L57")[Tilt.gauss]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 85　不用数值积分估计固有周长
令 $ell \( s \) = integral_0^(2 pi) L thin d x$。因 $0 lt.eq v^2 lt.eq 1 \/ 4$，平方比较得

#numberedeq("146")[$ 1 - v^2 lt.eq L lt.eq 1 - v^2 \/ 2 . $]

#statement[#strong[引理 68　周长界。] 对每一叶，]

#numberedeq("147")[$ 2 pi - pi / 4 sin^2 s lt.eq ell \( s \) lt.eq 2 pi - pi / 8 sin^2 s . $]

#strong[证明。] 对任意常数 $a$，函数 $1 - a v^2$ 有原函数

#numberedeq("148")[$ x - frac(a sin^2 s, 4) (x / 2 + frac(sin 2 x, 4)) . $]

代入周期两端，并对式（146）积分。特别地，$ell \( 0 \) = 2 pi$，$ell \( pi \/ 2 \)$ 至少是初值的八分之七，最多是初值的十六分之十五。每一叶的周长都严格为正。

这些界已经足以证明严格差异，无需把椭圆积分的数值近似当作等号。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphClock.lean#L74")[Tilt.bounds] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphLength.lean#L47")[Tilt.total] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphLength.lean#L56")[Tilt.range] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphLength.lean#L74")[Tilt.later]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 86　只看曲率矩阵的任意密度
#statement[#strong[定理 69　切片障碍。] 设 $w$ 是从对称三阶矩阵到实数的任意单值函数。每次使用同一函数，按本叶固有体积积分。记]

#numberedeq("149")[$ E_w \( s \) = integral_0^(2 pi) 4 pi L \( s \, x \) thin w \( J \( s \, x \) \) thin d x . $]

则

#numberedeq("150")[$ E_w \( 0 \) = E_w \( pi \/ 2 \) med arrow.l.r.double med w \( J_0 \) = 0 . $]

#strong[证明。] 引理 67 使积分中的函数值为常数，所以

#numberedeq("151")[$ E_w \( s \) = 4 pi w \( J_0 \) ell \( s \) . $]

由引理 68，两周长不同，故两读数相等必使常数为零。反向成立且每一叶的积分都消失。

该结论不要求 $w$ 连续、线性或正定。允许使用另外的参考矢量、导数或非局部数据，会扩大候选范围。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/LeafTotals.lean#L28")[Tilt.factor] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/LeafTotals.lean#L34")[Tilt.obstruction] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/LeafTotals.lean#L39")[Tilt.all\_zero] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ProductConnection.lean#L60")[Tensor.separated]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 87　实际力计的有限差值
#strong[推论 70　定量误差。] 定理 34 的做功密度在 $J_0$ 上取正值 $sqrt(1 + 4 \/ 5)$。任意两台合格仪器的整叶报告 $E_0 \, E_1$ 分别在零和 $pi \/ 2$ 取得，满足

#numberedeq("152")[$ 0 < E_1 < E_0 \, #h(2em) E_0 \/ 16 lt.eq E_0 - E_1 lt.eq E_0 \/ 8 . $]

#graphic("calibration-slice.svg")[图 9　左图为同一时空中的三个叶。右图比较归一化的做功积分与带参考方向的积分。]

#strong[证明。] 由定理 42 在每一叶唯一确定报告，代入式（151）。乘以引理 68 的周长界，移项即得。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphStrain.lean#L71")[Tilt.work] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/LeafTotals.lean#L65")[Tilt.unique] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/LeafTotals.lean#L69")[Tilt.discrepancy] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/LeafTotals.lean#L48")[Tilt.nonzero]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 88　加入一个参考方向会发生什么
#statement[#strong[命题 71　参考积分。] 保留原度规的时间单位向量 $T_0$。用它替换两次法向投影中的一个，则每一叶都有]

#numberedeq("153")[$ Q \( s \) = integral_0^(2 pi) 4 pi L thin G \( n \, T_0 \) thin d x = 8 pi^2 . $]

#strong[证明。] 由式（142）、（143），

#numberedeq("154")[$ G \( n \, T_0 \) = 1 \/ L \, #h(2em) G \( n \, n \) = 1 . $]

因为 $L > 0$，第一式的分母恰好与固有体积中的因子抵消。对常数积分即可。

这两个积分回答不同的测量问题。一个沿各叶的法向取两次投影，另一个始终沿同一时空方向取一次投影。此解有天然的静止观测者，可以作这个对照。

一般系统未必有这样的方向，也没有从称序和选出它的推导。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/LeafTotals.lean#L81")[Tilt.compensated] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ProductGravity.lean#L65")[Tilt.projection] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ProductConnection.lean#L50")[Tensor.projection]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 89　四种独立性不能混用
#strong[扫描。] 固定同一探测器概率，问不同空间顺序是否得到同一读数。若连时刻也在改变，一致紧性决定第 29 节的干扰类能否消失。

#strong[行程。] 固定两个终载荷，问改变施力路径是否影响读数。第 42 节的结论来自力计本构关系及倍增试验。

#strong[端点。] 改变记账作用量的端点函数，重做同一力学实验。第 45 节的观测量保持不变。

#strong[同步。] 改变全空间的同时面。即使前三项已分别解决，定理 69 仍然适用。对正密度和固有体积的候选量，必须说明究竟在哪一族切片上宣称守恒。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoublingTest.lean#L60")[Scale.absolute] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CalibratedWork.lean#L38")[Pilot.calibrated] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTest.lean#L86")[Sampling.criterion] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/LeafTotals.lean#L34")[Tilt.obstruction]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 90　仍然存在的空间极限
#strong[非紧情形。] #link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/NETWORK.md")[网络补论]中，圆柱轴向的钟密度 $\( 1 + x^2 \)^(- 2)$ 可积。力计所见的截面矩阵有单位迹，横截面积为 $4 pi$。即使只取轴向半径 $R$ 以内，仍有

#numberedeq("155")[$ E \( \[ - R \, R \] \) gt.eq 8 pi R \, #h(2em) 4 pi integral_(bb(R)) \( 1 + x^2 \)^(- 2) thin d x = 2 pi^2 . $]

这正是式（95）中第一项发散的情形。局部钟有有限总数，按钟取样的平均值可以稳定。物理体积积分却没有有限极限。

#strong[紧情形。] 第 86 节的障碍甚至不依赖无穷远。两个叶上都只需对紧空间的光滑密度积分。

所以，指定接收概率、证明可积、指定同时面是三项独立的工作。归一化平均并不等于一个可加的广延总量。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockBulk.lean#L67")[Patch.finite] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockBulk.lean#L87")[Patch.zero] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/LeafTotals.lean#L81")[Tilt.compensated] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FiniteClock.lean#L94")[Population.coexist]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 91　怎样把提议交给一次独立实验
#strong[准备。] 核对三个参考钟的半弦不为零，测量两个端口的概率随相位的关系。用载流和杆上密度梯度复原位置。事先给出不再调整的读出权重。

#strong[传输。] 在两次本地制备和一次实际传输上分别比较式（39）、（41）。在有限时间预算下，对远处干扰测量尾重，并按式（61）报告误差。

#strong[标定。] 先在空载和两组等比例载荷上复测力针，核查第 39、40 节。独立测定谱线对虚拟尺度的响应。

#strong[预报。] 把得到的量代入式（90）。将结果与实测行程比较，同时保留对法向约束 N 的单独检验。若不一致，便可区分标记传递、材料响应和曲率输入三种可能来源。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BulkLaw.lean#L33")[Standards.complete] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhysicalReception.lean#L32")[Trial.retained] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoublingTest.lean#L48")[Scale.selects] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockEnergy.lean#L82")[Trial.recovered]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 92　从局部作用到过去是否可辨
#strong[局部作用。] #link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/NETWORK.md")[网络补论]的指针或应力试验给出局部强度界。推导需要介质和可读出的局部通道。只写边界无流，并不约束内部操作在一小片区域内做得多快。

#strong[过去可辨。] 对本补论的平移场，连续性方程把载流还原成速度。端口规律给出唯一轨道。参考钟把轨道差异化为守恒的无量纲对比度，标记把它传至末端。式（42）使一次零读数成为全部指定字段一致的判据。

#strong[分辨精度。] 对参考钟退化的邻域，不存在统一的相位精度。真实仪器应报告误差带，并单独给出是否能排除零。没有把理想的判零试验视为一次有限样本的确定结论。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L98")[Carriers.identifies] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L132")[Standards.physical] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BulkLaw.lean#L33")[Standards.complete] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosingClocks.lean#L137")[Closing.instability]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 93　静态全空间等式的证明链
静态推导可以沿 #link("https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/CALIBRATION.proofs.md")[证明索引] 逐层检查。以下为证明中使用的简名，外层命名空间见索引。

```text
Frame.conserved
  Frame.static
    Frame.fixed  +  Frame.rest
    Frame.directional
      Trial.law
        Patch.value
        Trial.transports
          Trial.transfer
            Trial.conserved
              Standards.conserved
                Standards.outputs
```

从下向上读，公共反馈给出参考方向的恒定性。经过量子优化与传输得到源。力计给出独立的几何报告。法向约束把它们相接，静态标尺再把两个时刻的结果等同。最后积分。

第 60 节另有独立的对照证明。它没有调用参考钟守恒。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BulkLaw.lean#L87")[Frame.conserved] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockBulk.lean#L115")[Frame.control] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockCode.lean#L106")[Trial.transfer] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L92")[Standards.conserved]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 94　Lean 实际核验的对象
#strong[分析。] 实数导数、连续性、单调性、级数、概率尾重、因果可达性和积分界均用精确对象。空间极限的全称量词保留在定理中。

#strong[量子。] 运算沿用网络补论的复算符代数和无限阵列。所证的传输等式给出指定的优化收益。它没有为任意装置构造供给态和引力场的联立解。

#strong[引力。] 在给定的正交标架或球对称联络数据中，收缩曲率、检验全部张量分量并验证算例的尺度方程。形式化从标架公式进入。空间商、坐标图的物理解读和仪器实现仍有纸面论证。

#strong[边界。] 这些证明检验假设之间的蕴含关系。物理提议 D、N、P 的适用性需要分别测量。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/FrameTensor.lean#L28")[Tensor.components] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ProductConnection.lean#L32")[Tensor.archived] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/TensorReading.lean#L50")[Tensor.calibrated] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/TensorReading.lean#L45")[Tensor.fails]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 95　从源码到内核重放
#strong[版本。] 本次用 Lean 4.24.0 和仓库锁定的 Mathlib。第 5.5 版的网络补论新增 42 个模块和 745 条命名定理，本补论再增加 39 个模块和 313 条。合计新增 1,058 条命名定理。

#strong[重放。] #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/check_calibration.py")[核验程序] 在新目录编译全部 97 个补论文件并核查公理报告。以警告为错误。#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CalibrationAudit.lean")[重放程序] 只在基础环境中保留上游依赖，重新检查 854 个项目模块的 22,148 个声明，包括 15,143 个定理常量。一个与上游相同的定理用新名重放。

#strong[统计。] 常量包括自动生成项。传递公理集只有命题外延、经典选择、商类型可靠性。#link("https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/CALIBRATION.txt")[运行记录] 和 #link("https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/CALIBRATION.proofs.md")[索引] 将本补论的命名定理逐条对应到公理报告。
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 96　防止证明绕开关键推导
#strong[覆盖。] 本补论选 97 个根结论，覆盖 313 条命名定理。核查内部可达对 3,046 个、指定的外部目标对 58 个，共 3,104 个。另从 73 个关键结论指定内部关系 300 条。118 组排除 4,671 个不应到达的目标。

#strong[切断。] 对 83 个三元组，先要求从起点可达终点，再移去中间结论的全部出边。此时应无法到达终点。例如删去源传递后，静态总量证明便无法到达参考钟响应。

#strong[并行推导。] 第 76 节有两条路径进入标定。另查 10 条直接引用以检测单支缺失。依赖图检验只能发现证明结构的变化。物理前提是否独立，仍需第 51 节的操作分析。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BulkLaw.lean#L69")[Frame.predict] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CalibratedWork.lean#L61")[Pilot.static] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialWork.lean#L35")[Mix.actual] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialBand.lean#L62")[Mix.loaded]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 97　反向测试和独立坐标计算
#strong[修改副本。] #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/check_calibration.py")[检查器] 对解析后的测试副本执行 370 项故障注入。其中包括一个错误模块、两份额外公理报告、73 条断开的关键路径、118 项禁止依赖、83 条缺失路线、83 条绕行和 10 项直接引用删除。每次都核对拒绝原因。

#strong[独立核算。] #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/calibration_cases.py")[符号程序] 含 61 组共 1,969 项正向检查和 15 组共 292 项反向检查。程序从坐标度规另算联络与 Ricci 张量，包含非单位钟速的各向异性三环面，以及同步倾斜产生非对角项的直积时空。

#strong[区别。] 算例能指出符号、系数和钟速换算的错误。全称定理和无限极限依靠形式化推导。二者的计数不相加。
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 98　复现实验与证明
在仓库验证目录打开 #link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/README.md")[环境说明]。首次运行需取得锁定工具链和数学库。按下列顺序运行

#commands[
```sh
python -m pip install -r requirements.txt
cd formal
lake exe cache get
lake build SymmetryOrder
cd ..
python check_calibration.py --lean
```
]

成功运行最后一行应为 CALIBRATION VERIFICATION PASSED。省略最后的选项只检验有限算例和源文件清单。另可运行

#commands[
```sh
python calibration_plot.py --check
node check_calibration.mjs
python check_calibration_editions.py --pdf
```
]

它们分别核验 #link("https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/calibration_plot.py")[插图]、#link("https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/check_calibration.mjs")[六组实验] 和 #link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/check_calibration_editions.py")[中英文版本]。#link("https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/calibration.html")[交互页] 可离线使用。实验回归对 198,406 个样本作 1,028,604 次比较，另检验两种语言下的小屏显示。浮点试验只用于检查演示。
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 99　结论与可证伪的范围
#strong[称序守恒。] 同驱动参考钟使一类引力场的历史差异可由当下的读数表示。完整标记传输保留这一差异。远处的逐点消失升级为实际接收的极限，需要因果覆盖和合适的输入权重。

#strong[引力做功。] 检验倍增、材料响应与场约束以后，定理 44 给出静态总量守恒和动态尺度律。定理 49 与命题 62 给出真实功率。材料响应缺失时，完全相同的方向数据可对应相反的功率。

#strong[普遍性。] 隔离本身没有给出读出动力学、空间可积性或优先切片。两份信息在所定义的实验中量纲相同。由此仍不能确认存在适用于任意量子和引力系统的绝对总能量。

#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/paper.md")[主论文]　#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/NETWORK.md")[网络补论]　#link("https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/CALIBRATION.proofs.md")[证明索引]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt,refs:true)[
= 100　参考文献　同驱动与紧性
文献 \[1--3\] 给出正弦耦合振子的积分与群作用背景。本文直接证明带整圈记录的对比度不变。文献 \[4\] 给出概率紧性的背景。第 29 至 31 节单独证明离散判据。

#strong[\[1\]] Shinya Watanabe, Steven H. Strogatz. Integrability of a globally coupled oscillator array. #emph[Physical Review Letters] #strong[70], 2391--2394 (1993). #link("https://doi.org/10.1103/physrevlett.70.2391")[DOI]

#strong[\[2\]] Shinya Watanabe, Steven H. Strogatz. Constants of motion for superconducting Josephson arrays. #emph[Physica D] #strong[74], 197--253 (1994). #link("https://doi.org/10.1016/0167-2789(94)90196-1")[DOI]

#strong[\[3\]] Seth A. Marvel, Renato E. Mirollo, Steven H. Strogatz. Identical phase oscillators with global sinusoidal coupling evolve by Möbius group action. #emph[Chaos] #strong[19], 043104 (2009). #link("https://doi.org/10.1063/1.3247089")[DOI]

#strong[\[4\]] Yu. V. Prokhorov. Convergence of Random Processes and Limit Theorems in Probability Theory. #emph[Theory of Probability & Its Applications] #strong[1], 157--214 (1956). #link("https://doi.org/10.1137/1101016")[DOI]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt,refs:true)[
= 101　参考文献　量子测量与传播
文献 \[5,6\] 讨论估计和可区分性，第 21 节指定平方损失。文献 \[7\] 讨论量子时空测量的限制。第 34 节研究带延迟的允许转移，文献 \[8\] 给出量子自旋系统的传播背景。

#strong[\[5\]] S. Personick. Application of quantum estimation theory to analog communication over quantum channels. #emph[IEEE Transactions on Information Theory] #strong[17], 240--246 (1971). #link("https://doi.org/10.1109/tit.1971.1054643")[DOI]

#strong[\[6\]] W. K. Wootters. Statistical distance and Hilbert space. #emph[Physical Review D] #strong[23], 357--362 (1981). #link("https://doi.org/10.1103/physrevd.23.357")[DOI]

#strong[\[7\]] H. Salecker, E. P. Wigner. Quantum Limitations of the Measurement of Space-Time Distances. #emph[Physical Review] #strong[109], 571--577 (1958). #link("https://doi.org/10.1103/physrev.109.571")[DOI]

#strong[\[8\]] Elliott H. Lieb, Derek W. Robinson. The finite group velocity of quantum spin systems. #emph[Communications in Mathematical Physics] #strong[28], 251--257 (1972). #link("https://doi.org/10.1007/bf01645779")[DOI]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt,refs:true)[
= 102　参考文献　材料、引力与静态
文献 \[9\] 讨论相对论性弹性。第 74 节使用具体的标尺响应。文献 \[10,11\] 分别给出引力初值与涨落背景。文献 \[12\] 的静态时空标准术语有别于式（91）的方向条件。

#strong[\[9\]] Brandon Carter, H. Quintana. Foundations of general relativistic high-pressure elasticity theory. #emph[Proceedings of the Royal Society of London A] #strong[331], 57--83 (1972). #link("https://doi.org/10.1098/rspa.1972.0164")[DOI]

#strong[\[10\]] Yvonne Choquet-Bruhat, Robert Geroch. Global aspects of the Cauchy problem in general relativity. #emph[Communications in Mathematical Physics] #strong[14], 329--335 (1969). #link("https://doi.org/10.1007/bf01645389")[DOI]

#strong[\[11\]] Bei Lok Hu, Enric Verdaguer. Stochastic Gravity: Theory and Applications. #emph[Living Reviews in Relativity] #strong[11], 3 (2008). #link("https://doi.org/10.12942/lrr-2008-3")[DOI]

#strong[\[12\]] Miguel Sánchez. On the geometry of static spacetimes. #emph[Nonlinear Analysis: Theory, Methods & Applications] #strong[63], e455--e463 (2005). #link("https://doi.org/10.1016/j.na.2004.09.009")[DOI]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt,refs:true)[
= 103　参考文献　引力能量的不同问题
文献 \[13,14\] 涉及准局域能量及参考选择。文献 \[15,16\] 的正质量结果使用相应的几何和无穷远条件。第 65、66 节研究紧宇宙内的做功读数，未与渐近平直质量等同。

#strong[\[13\]] J. David Brown, James W. York. Quasilocal energy and conserved charges derived from the gravitational action. #emph[Physical Review D] #strong[47], 1407--1419 (1993). #link("https://doi.org/10.1103/physrevd.47.1407")[DOI]

#strong[\[14\]] László B. Szabados. Quasi-Local Energy-Momentum and Angular Momentum in General Relativity. #emph[Living Reviews in Relativity] #strong[12], 4 (2009). #link("https://doi.org/10.12942/lrr-2009-4")[DOI]

#strong[\[15\]] Richard Schoen, Shing-Tung Yau. On the proof of the positive mass conjecture in general relativity. #emph[Communications in Mathematical Physics] #strong[65], 45--76 (1979). #link("https://doi.org/10.1007/bf01940959")[DOI]

#strong[\[16\]] Richard Schoen, Shing-Tung Yau. Positivity of the Total Mass of a General Space-Time. #emph[Physical Review Letters] #strong[43], 1457--1459 (1979). #link("https://doi.org/10.1103/physrevlett.43.1457")[DOI]
]
