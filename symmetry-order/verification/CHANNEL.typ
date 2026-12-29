// Short-time tests and spatial limits, version 5.3. Typst 0.15.2, channel.svg, chain.svg and propagation.svg.
#let zh = true
#set document(title: "物理隔离能保留历史信息吗？", keywords: ("Quantum measurement","Gravity","Information","Lean","称序守恒"), date: none)
#let ink = rgb("#142732")
#let deep = rgb("#103448")
#let teal = rgb("#006662")
#let gray = rgb("#486170")
#let linecol = rgb("#b6cbd0")
#let pale = rgb("#f0f6f6")
#let sans = ("Segoe UI", "Microsoft YaHei", "Noto Sans SC")
#let bodyface = ("Libertinus Serif", "Noto Serif SC", "SimSun", "Microsoft YaHei")
#let section-name(n) = {
  if n <= 2 {if zh [称与序] else [The two gains]}
  else if n <= 7 {if zh [短时条件与历史] else [Short steps and histories]}
  else if n <= 11 {if zh [引力读数] else [Gravitational readings]}
  else if n <= 13 {if zh [两个量子过程] else [Two quantum processes]}
  else if n <= 16 {if zh [封闭空间] else [Closed geometry]}
  else if n <= 18 {if zh [适用范围与复现] else [Scope and verification]}
  else if n <= 22 {if zh [空间极限] else [The spatial limit]}
  else if n <= 26 {if zh [局部推理与引力] else [Local tests and gravity]}
  else if n <= 31 {if zh [相位与应力] else [Phase and stress]}
  else if n <= 32 {if zh [空间极限核查] else [Checking the spatial limit]}
  else if n <= 38 {if zh [局部作用与衰减] else [Local pulses and decay]}
  else if n <= 41 {if zh [引力测量与范围] else [Gravitational surveys and range]}
  else if n <= 44 {if zh [两种脉冲表] else [Two pulse schedules]}
  else {if zh [核查与结论] else [Checks and conclusions]}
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
    #if zh [补论　·　第 5.3 版　·　2026 年 12 月 29 日] else [Supplement　·　Version 5.3　·　29 December 2026]
    #h(1fr) #context counter(page).display("1")　/　#context counter(page).final().first()
  ])
#set text(font:bodyface,lang:if zh {"zh"} else {"en"},fill:ink,size:12pt)
#set par(justify:true,leading:7pt,spacing:11pt)
#show heading.where(level:1):it=>block(above:0pt,below:19pt,sticky:true)[
  #set par(justify:false,leading:5pt)
  #text(font:sans,fill:deep,weight:"bold",size:if zh {17.2pt} else {16.0pt})[#it.body]]
#show heading.where(level:2):it=>block(above:18pt,below:12pt,sticky:true)[
  #set par(justify:false,leading:4pt)
  #text(font:sans,fill:teal,weight:"bold",size:if zh {13.3pt} else {13.5pt})[#it.body]]
#show strong:it=>text(font:if zh {sans} else {bodyface},weight:"bold",fill:deep,it.body)
#show link:set text(fill:teal)
#show raw:set text(font:("Consolas","DejaVu Sans Mono"),size:0.87em,fill:deep)
#show math.equation.where(block:true):set block(above:17pt,below:17pt,breakable:false)
#show math.equation.where(block:true):set text(size:12.15pt,fill:deep)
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
#let numberedeq(n,t)=block(width:100%,breakable:false,above:17pt,below:17pt)[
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



#sheet(13.13pt,12.43pt,18.95pt)[
#show heading.where(level:1):it=>head(it.body)
= 物理隔离能保留历史信息吗？
#deck[从量子装置的短时响应到含引力的总量读数]

#version[预印本　·　称序守恒定律第 5.3 版补论　·　2026 年 12 月 29 日]

在封闭空间内，装置会改变它所测量的几何，几何又会改变装置的量子态。若两种制备原本可区分，一段时间后还能区分吗？这种能力能否在不同时刻给能量读数提供同一参照？

#strong[主要结果。] 对可以依时变化、按时间次序复合的联合读出，检验极短一步的两项效应。第一项是未收回的概率，第二项是各读数相对于初始值的均方扰动。只要在每个有限时间段上，两者除以步长后都一致趋零，全部联合观测量就能双向传递。证明使用区间二分，允许无限维代数，不需要预设逆演化、可微生成元、时间平移对称性或能量守恒。

#identity[$ S_t + O_t = I \( p \, q \) = S_s + O_s . $]

这里的称与序是两项独立优化的预测收益。上式给出跨时传递的参照。把它用于四次发送，可以读出依各方向标尺及伸缩率而定的引力总量。在给定的空间标定下，静止时两次读数相等。能量的单位、引力耦合、标定选择和积分有限性各有自己的物理内容。

#strong[界限。] 我们构造了一个保概率的退相位通道。它保持圆球宇宙的场方程和几何读数，却降低镜像制备的称序和。仅凭无外部边界无法保证上述短时条件。

#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/paper.md")[主论文] 的 G.1--G.64 给出场方程、反例和标定的完整推导。第 18--31 节研究空间极限。第 32--45 节从局部作用强度推导衰减界，比较同一量子链上可辨和不可辨的两种结果。
]

#pagebreak()

#sheet(13.01pt,11.86pt,18.16pt)[
= 1　称和序各测量什么
在含单位元的复 $C^(*)$ 代数 $A$ 中，把装置、系统和可观测的几何寄存器放在一起。对等先验制备 $p \, q$，标签分别为正一和负一。取自伴评分 $x$。令

#numberedeq("1")[$ L \( x \) = frac(p \( x \) - q \( x \), 2) \, #h(2em) C \( x \) = frac(p \( x^2 \) + q \( x^2 \), 2) \, $]

#numberedeq("2")[$ I \( p \, q \) = sup_x #scale(x: 120%, y: 120%)[\[] L \( x \) - C \( x \) \/ 2 #scale(x: 120%, y: 120%)[\]] . $]

这是相对于猜零最优平方损失改进量的一半。它取决于制备对和允许的评分。一个量子态并不独自指定这个实验。

#strong[两个独立的优化问题。] 给辅助通道一个可测的非负代价 $D$。对两路评分使用同一目标

#numberedeq("3")[$ F \( x \, y \) = L \( x \) - 1 / 2 \[ C \( x \) + D C \( y \) \] . $]

称取两路用同一评分时的上确界，序取代价正交补上的上确界。后者可沿 $\( D z \, - z \)$ 计算。由线性和二次齐次性分别缩放最优序列，得到

#numberedeq("4")[$ S & = sup_z F \( z \, z \) = I \/ \( 1 + D \) \,\ O & = sup_z F \( D z \, - z \) = D I \/ \( 1 + D \) . $]

零代价时第二个上确界为零。一般情形可先除去代价的零空间。上式刻画了两路读数对共同变化和差异的响应，不能直接解释成任意物体的绝对对称度与有序度。

配方只证明同一事件的分解。要比较两个时刻的和，还须证明可选评分及其代价可以一起传递。第 2--5 节给出这一步。

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Gains.lean#L64")[代价分解]　#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Joint.lean#L65")[联合代价]]
]

#pagebreak()

#sheet(13.39pt,13.66pt,20.62pt)[
= 2　对每一短步做两个检验
设 $P_(u v)$ 把时刻 $v$ 的可观测量拉回 $u$。在一个实时间区间上，各映射有界、复线性，并满足

#numberedeq("5")[$ P_(u v) P_(v w) = P_(u w) \, #h(2em) u lt.eq v lt.eq w . $]

同一过程适用于所有制备。若只观察子系统，有记忆的装置未必满足这个复合律。此时需要把记忆并入联合状态，或另行检验复合律。

记 $Q = P_(u v)$，$h = v - u$。第一项测未返回的单位效应，第二项测一个探针的均方变化。用星号表示伴随。

#numberedeq("6")[$ V_Q \( x \) & = Q \( x^(*) x \) - Q \( x \)^(*) Q \( x \) \,\ N_Q \( x \) & = Q \( x^(*) x \) - Q \( x^(*) \) x - x^(*) Q \( x \) + x^(*) Q \( 1 \) x . $]

#strong[短时响应假设。] 对每个紧时间段及任意 $epsilon.alt > 0$，可选 $delta > 0$，使该段内 $0 lt.eq h lt.eq delta$ 的每一步保持伴随，并且对所有 $x in A$ 都满足

#numberedeq("7")[$ Q \( 1 \) & lt.eq 1 \, #h(2em) V_Q \( x \) gt.eq 0 \,\ norm(1 - Q \( 1 \)) & lt.eq epsilon.alt h \, #h(2em) norm(N_Q \( x \)) lt.eq epsilon.alt h norm(x)^2 . $]

第一行来自无放大的量子仪器。第二行是可被实验推翻的物理假设。两项分别限制外泄和内部随机扰动。时间步、输入和所有单位范数探针共用同一个界。这里只约束短步，未规定任一有限时段内制备信息的变化。

形式定义见 #link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1029")[单步检验] 与 #link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1077")[时间段条件]。
]

#pagebreak()

#sheet(12.88pt,11.25pt,17.32pt)[
= 3　可以独立标定的仪器条件
在有限分支的仪器模型中，每个短步给出一组振幅。分支数可以随步长和时刻变化。假定

#numberedeq("8")[$ Q \( x \) = sum_j W_j^(*) x W_j \, #h(2em) sum_j W_j^(*) W_j lt.eq 1 . $]

#statement[#strong[引理 1（分支校验）。] 选任意与所有探针对易的参考振幅 $Z_j$。若未回收的概率满足式（7），且]

#numberedeq("9")[$ 4 sum_j norm(W_j - Z_j)^2 lt.eq epsilon.alt h \, $]

则式（7）中其余条件成立。

#strong[证明。] 令 $y = Q \( x \)$。展开非负平方得到

#numberedeq("10")[$ V_Q \( x \) & = sum_j \( x W_j - W_j y \)^(*) \( x W_j - W_j y \)\  & quad + y^(*) \( 1 - Q \( 1 \) \) y \,\ N_Q \( x \) & = sum_j \[ x \, W_j \]^(*) \[ x \, W_j \] . $]

第一式给出正性。第二式中把 $W_j$ 换成 $W_j - Z_j$ 不改变对易子。逐项取范数，每个对易子至多为 $2 norm(x) norm(W_j - Z_j)$。求和即得结论。

例如，在有界耦合的有限通道中，若各分支偏离参考的幅度至多与步长成正比，且相应系数的平方和一致有界，就满足式（9）。未观测的端口也可由其泄漏振幅的平方和检验。

参考振幅给出一个充分检验。换一组分支表示会改变它的数值。式（6）仅依赖实际读出映射，因而不受这种改变影响。

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L974")[平方展开]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L986")[正性]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L449")[对易子]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1046")[分支界]]
]

#pagebreak()

#sheet(13.16pt,12.6pt,19.17pt)[
= 4　从短步到整个时间段
#statement[#strong[定理 1（无穷小检验的有限时结论）。] 在式（5）和式（7）下，对所有 $s lt.eq t$，映射 $P = P_(s t)$ 保持伴随，并满足]

#numberedeq("11")[$ norm(P) lt.eq 1 \, #h(2em) P \( 1 \) = 1 \, #h(2em) V_P \( x \) = 0 . $]

#strong[证明。] 先在一步上使用正性和 $C^(*)$ 恒等式，

$ norm(Q x)^2 lt.eq norm(Q \( x^(*) x \)) lt.eq norm(Q) norm(x)^2 . $

取上确界给出收缩性。对给定精度，反复二分直至每段都满足短步检验。由复合律，收缩性和保持伴随传到整个时间段。对相邻两步 $Q \, R$ 有

#numberedeq("12")[$ Q R \( 1 \) - 1 = Q \( R \( 1 \) - 1 \) + Q \( 1 \) - 1 . $]

于是总缺额的范数至多为 $epsilon.alt \( t - s \)$。精度任意，总缺额必为零。这个结论对每个子段也成立。

现在用已经证明的单位效应守恒得到

#numberedeq("13")[$ N_Q \( x \) = V_Q \( x \) + \( Q x - x \)^(*) \( Q x - x \) . $]

两项均非负，故分别满足同一个短步上界。对平方偏差还有精确的复合公式

#numberedeq("14")[$ V_(Q R) \( x \) = Q \( V_R \( x \) \) + V_Q \( R x \) . $]

由收缩性逐段相加，总偏差的范数至多为 $epsilon.alt \( t - s \) norm(x)^2$，也必须为零。整个证明没有对映射求时间导数。

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1005")[二分]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1127")[收缩]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1155")[单位效应]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1193")[平方偏差]]
]

#pagebreak()

#sheet(13.25pt,13.0pt,19.73pt)[
= 5　历史态的可辨识性和称序守恒
#statement[#strong[定理 2（完整评分）。] 每个 $P_(s t)$ 都是保单位元的星自同构。允许一切联合自伴评分时，同一过程在终点的期望值记录确定区间内全部较早记录。式（4）的和在不同时间、不同代价下保持不变。]

#strong[证明。] 取 $epsilon.alt = 1$，进一步二分使每步 $h lt.eq 1 \/ 4$。由式（13）得

#numberedeq("15")[$ norm(Q - upright(i d)) lt.eq sqrt(h) lt.eq 1 / 2 . $]

每步有诺伊曼级数逆，有限次复合仍有逆。对 $V_P \( x \) = 0$ 分别代入 $x + y$ 和 $x + upright(i) y$，作复极化即可证明

#numberedeq("16")[$ P \( x y \) = P \( x \) P \( y \) . $]

因此每个初始自伴评分都能在终点实现，平方也一同传递。若两个制备对所有终点评分给出相同期望，回搬后便对所有初始评分给出相同期望。较早的任何读数均能拉回初始代数，故两段历史在全体读数上相同。反向蕴含由取终点得到。

对任一制备对，评分集合双向对应。一阶和二阶矩使式（2）的优化值不变，再使用式（4），得到

#numberedeq("17")[$ S_t + O_t = I \( p \, q \) = S_s + O_s . $]

辨识指重复实验的期望值可以区分。非正交纯态仍不能靠一次测量无误区分。过程或可用代数随未知制备改变时，须重新检验证明的前提。

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1174")[可逆]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1246")[极化]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1311")[历史]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1291")[称序守恒]]
]

#pagebreak()

#sheet(13.17pt,12.64pt,19.23pt)[
= 6　光滑过程的逐点判据
若仪器只给出每一事件的局部响应，可以改用第二个定理。设式（5）的映射保持伴随，沿时间三角形两变量分别按算符范数可微，边界用单侧导数。假定

#numberedeq("18")[$ P_(s s) = upright(i d) \, quad partial_t P_(s t) = P_(s t) D_t \, quad D_t \( 1 \) = 0 . $]

末项等价于全部时刻保概率。这里 $D_t$ 是有界复线性生成元，允许依时变化。

#statement[#strong[定理 3（等价判据）。] 对每个时刻和探针，下列三个全称命题等价。其一，短步 $N$ 的范数是步长的二阶小量或更小。其二，它的右导数为零。其三，所有 $P_(s t)$ 保乘积。]

#strong[证明。] 首项推出次项。对次项在初始时刻求导并作复极化，得

#numberedeq("19")[$ D_s \( x y \) = D_s \( x \) y + x D_s \( y \) . $]

对角线附近映射在线性算子代数中可逆。由复合律，可逆性在连通时间段上局部恒定，故处处可逆。微分复合律可得较早时间的导数。代入式（19）后，

#numberedeq("20")[$ partial_u P_(u t) = - D_u P_(u t) \, #h(2em) frac(d, d u) P_(s u) #scale(x: 120%, y: 120%)[\(] \( P_(u t) x \) \( P_(u t) y \) #scale(x: 120%, y: 120%)[\)] = 0 . $]

比较两个端点得到保乘积。反向利用式（13）和范数可微性即得二阶界。另若式（8）在每个初始事件附近存在一组有限且右可微的振幅，初始的对易子平方和为零，每一项都为零。故每一项的右导数也为零。

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L515")[等价性]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L178")[较早时间]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L549")[多分支]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L568")[联合评分]]
]

#pagebreak()

#sheet(13.31pt,13.27pt,20.09pt)[
= 7　量子装置怎样进入两个收益
装置既是测量者的工具，又是引力源。记 $X$ 为几何读数，$T$ 为装置应力，$omega$ 为联合态。在固定单位下取自伴算符及非负余项 $R$，定义第二路的无量纲代价

#numberedeq("21")[$ D_(alpha ell) = omega \( \( X + alpha 1 + ell T \)^2 \) + R . $]

这可用重复实验直接测量。即使两个算符不对易，令 $x = omega \( X \) \, f = omega \( T \)$，仍有

#numberedeq("22")[$ D_(alpha ell) & = \( x + alpha + ell f \)^2 + R + "Var" X\  & quad + ell^2 "Var" T + ell #scale(x: 120%, y: 120%)[\[] omega \( X T + T X \) - 2 x f #scale(x: 120%, y: 120%)[\]] . $]

应力的涨落和量子关联都会改变式（4）的两项。真实反作用还会改变几何和联合态本身，须由动力学另行确定。

#statement[#strong[定理 4（四次读数）。] 在同一当下制备的副本上分别取 $alpha \, ell = plus.minus 1$。设当下称序和 $I_t > 0$，先前保存的参照为 $i$。则]

#numberedeq("23")[$ i / 8 (1 / S_(+ +) - 1 / S_(- +) + 1 / S_(+ -) - 1 / S_(- -)) = i / I_t thin omega \( X \) . $]

#strong[证明。] 由式（4）取倒数。先对偏移取差，再对增益的两个符号求和，仅剩几何均值。定理 2 给出 $i = I_t$，使旧参照有效。此消元只处理读出电路中的应力项，几何里已有的引力效应依然存在。

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L302")[共同参照]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L339")[局部解码]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L350")[体积接收]]
]

#pagebreak()

#sheet(13.22pt,12.86pt,19.53pt)[
= 8　引力标定在哪里进入
用正的钟速把六个标记方向的对数长度导数换成固有伸缩率。从六个方向读出恢复对称张量 $H$，令 $C$ 为内禀截面曲率的矩阵表示。对于算符取对称乘积

#numberedeq("24")[$ A compose B = \( A B + B A \) \/ 2 \, #h(2em) B_g = C + "cof"_compose H . $]

余子式中的乘法均按此规则计算。沿主论文附录 F 的六条二十面体对轴，设 $W_j$ 为三倍的方向二次型。此处符号仅用于方向读数。记 $Q_g = "tr" B_g$。给定 $kappa gt.eq 0$，取

#numberedeq("25")[$ L_kappa = kappa^2 1 + 1 / 6 sum_j W_j^2 + 2 kappa sqrt(Q_g^2) . $]

在共同历史代数中，体积振幅 $D_V$ 和内禀曲率均由同一时刻的标尺场按固定规则确定。指定测量

#numberedeq("26")[$ X = D_V^(*) sqrt(L_kappa) D_V - kappa D_V^(*) D_V \, #h(2em) E_kappa = integral frac(omega \( X \), 8 pi G) thin d mu . $]

先取算符平方根，再取期望。体积权重已包含于振幅中，积分用基准测度。由正性和平方根的算符单调性，$G > 0$ 时被积函数非负。

这是一个独立的局部几何标定。它不引用作用量端点、正则哈密顿量或无穷远通量。主论文用体积配平说明这一选择。称序实验本身没有选定 $kappa$、引力常数或标尺规则。给这个读数赋予物理总能量的意义，须说明它与源方程或独立量热实验的对应。

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Spectral.lean#L46")[谱下界]　#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Weighting.lean#L73")[局部正性]　#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/OperatorMass.lean#L27")[标定算符]]
]

#pagebreak()

#sheet(13.3pt,13.23pt,20.04pt)[
= 9　从称序守恒到静态总量
#statement[#strong[定理 5（有条件的总量定律）。] 取符合定理 2 的联合读出、可区分的制备对和同一历史态。取第 8 节的标定。若局部读数可测，扫描按体积覆盖且读出遵守可数可加的记录规则，两次扫描都给出式（26）的总量。若开区间上每一点、每个标记方向的长度算符都不随时间变化，则]

#numberedeq("27")[$ E_kappa \( t \) = E_kappa \( u \) \, #h(2em) E_kappa \( t \) in \[ 0 \, + oo \] . $]

#strong[证明。] 先用定理 2 传递一个严格为正的参照和。把标定算符搬至各次读出的代数。定理 4 恢复它的均值。体积覆盖给出推前测度相同，故更换扫描参数不会改变积分。整个过程允许应力设置改变。

在静态条件下，对数长度导数为零，$H = 0$。内禀曲率和体积振幅使用不变的标尺场，故两次被积函数相同。没有要求时钟或物质场静止。若一次积分有限，式（27）即为实数守恒。两次均无穷大不构成有限的能量守恒律。

#strong[逻辑核查。] 跨时保持的称序和使四次发送可以共用旧参照。独立标定和静态性使几何总量相同。若能直接读出所有几何算符，这部分静态结论也可直接得到。因而称序守恒足以传递标定所需的参照，却无法单独选择或固定任意能量泛函。

例如，取圆球半径为一，钟速 $N = 1 + 1 / 2 sin t cos chi$。G.31--G.34 给出的场解中，各方向长度固定，压力随位置和时间改变，且不存在覆盖全时空的类时 Killing 场。它检验了这里使用的空间静态条件。

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1326")[从短步到两次扫描]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L391")[光滑情形]]
]

#pagebreak()

#sheet(13.29pt,13.19pt,19.98pt)[
= 10　空间尺度与伸缩率的作用
在坐标周期为一的平坦三维环面上，令三个方向的固有周期为 $a_i > 0$。以固有时间求导，取经典、对角、均匀的标尺。于是

#numberedeq("28")[$ h_i & = dot(a)_i \/ a_i \, #h(2em) V = a_1 a_2 a_3 \,\ b & = \( h_2 h_3 \, h_3 h_1 \, h_1 h_2 \) \, quad Q = sum_i b_i \,\ v_B & = 6 / 5 sum_i \( b_i - Q \/ 3 \)^2 . $]

三个余子式保留了方向之间的乘积。六条对轴的四阶矩使式（25）的平方平均等于 $Q^2 + v_B$。式（26）成为主论文 G.15 的各向异性公式

#numberedeq("29")[$ E_kappa = frac(V, 8 pi G) (sqrt(\( kappa + \| Q \| \)^2 + v_B) - kappa) . $]

#strong[两个直接检验。] 在相同体积下，令 $h eq.not 0$，比较伸缩率 $\( h \, h \, h \)$ 和 $\( 2 h \, h \, 0 \)$。总膨胀率相同。前者给出 $Q = 3 h^2$ 和零剪切代价。后者给出 $Q = 2 h^2$ 和 $v_B = 16 h^4 \/ 5$。仅用体积及其变化率会漏掉这个差别。这是几何数据比较，未主张两组数据满足同一物质源方程。

再令 $kappa$ 改变。只要剪切代价严格为正，对根式求导所得的值严格小于一，故括号内的量随标定参数严格下降。此时称序参照完全可以相同。相反，平坦且全部静止的环面给出零。非零性和标定唯一性都需要额外解释。

对弯曲、非均匀或算符几何，须返回式（24）至式（26）。

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Balance.lean#L87")[几何总量]　#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Energy.lean#L61")[装置与形变]]
]

#pagebreak()

#sheet(13.25pt,13.0pt,19.73pt)[
= 11　一个没有时间平移对称性的联合过程
用两个量子比特分别表示装置和几何寄存器。令自伴对合 $B$ 将基矢的第二位按第一位条件翻转。对时刻 $u lt.eq v$，取

#numberedeq("30")[$ theta \( t \) = max \( t \, 0 \) \, quad q = theta \( v \) - theta \( u \) \, quad U_q = cos q thin 1 + upright(i) sin q thin B . $]

定义 $P_(u v) \( x \) = U_q^(*) x U_q$。两个振幅可选为 $cos p thin U_q \, sin p thin U_q$，其中 $p$ 可随区间任意改变。取每个振幅的单位项作为参考，式（9）左端成为

#numberedeq("31")[$ 4 sin^2 q lt.eq 4 \( v - u \)^2 . $]

两个分支的单位效应之和等于一。三角函数加法公式给出复合律。因此定理 2 适用，尽管时钟在原点有折角。

#strong[双向作用。] 记装置与几何的泡利算符下标分别为一和二。从 $- pi \/ 2$ 到零的读出为恒等映射。从零到 $pi \/ 2$ 的等长区间却给出

#numberedeq("32")[$ Z_2 mapsto Z_1 Z_2 \, #h(2em) X_1 mapsto X_1 X_2 . $]

装置的状态影响几何读数，几何寄存器也影响装置的互补读数。由此直接排除仅依赖时间差的传播律。两分支共享同一相干作用，是检验分支表示无关性的例子。这个有限模型未把寄存器等同于满足爱因斯坦方程的度规。第 13 节另行处理实际曲率和引力源。

在原点之前，几何位保持自己的值。作用之后，给定几何位的初值，末态的几何位还读出了装置位。若丢弃装置位或限制评分，同样的辨识结论并无保证。

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1420")[短时界]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1482")[反馈]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1496")[等时段比较]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1506")[称序和]]
]

#pagebreak()

#sheet(13.18pt,12.68pt,19.28pt)[
= 12　反例　保概率却损失预测收益
在二能级系统上，令 $Z$ 为纵向泡利矩阵。时间以相干衰减时间为单位，置 $d = e^(s - t)$。对 $s lt.eq t$ 定义

#numberedeq("33")[$ P_(s t) \( x \) = frac(1 + d, 2) x + frac(1 - d, 2) Z x Z . $]

两个系数非负且和为一。取系数的平方根分别乘以恒等和反射，得到两条振幅。连续两步的衰减因子相乘。单位效应丝毫没有损失。

#statement[#strong[命题 6（线性扰动）。] 对任意探针及横向泡利矩阵 $X$，]

#numberedeq("34")[$ N_P \( x \) & = frac(1 - d, 2) \[ x \, Z \]^(*) \[ x \, Z \] \,\ N_P \( X \) & = 2 \( 1 - d \) 1 \, #h(2em) V_P \( X \) = \( 1 - d^2 \) 1 . $]

#strong[证明。] 在式（10）中仅反射分支有贡献。第二行由反对易关系得到。均方扰动除以步长趋于二，违反式（7）。任何产生相同映射的分支分解都有相同的障碍。

对任意有限时段，两条横向坐标乘以正数，纵向坐标固定。线性映射仍然可逆，终点的无误差期望值仍能区分不同输入。但它的逆把赤道上的纯态映到布洛赫球外。因此保存区别、保存最优预测收益和存在物理逆过程是三个不同要求。

这描述有效通道。把产生退相位的环境也纳入状态并允许完整联合评分，会改变被检验的物理系统。

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L678")[振幅]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1529")[表示无关的障碍]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L819")[期望辨识]]
]

#pagebreak()

#sheet(13.09pt,12.25pt,18.69pt)[
= 13　装置在封闭宇宙中供源
取圆球空间的均匀各向同性度规，半径 $a > 0$，单位球体积 $V_(*) = 2 pi^2$。令 $8 pi G = ℏ = 1$。在半经典模型中独立测定能谱曲线 $0 < g \( a \) lt.eq a$，包括能级的共同偏移。装置是源。取

#numberedeq("35")[$ K = V_(*) g \( a \) \( 3 thin 1 + Z \) \, #h(2em) T = K \/ \( V_(*) a^3 \) \, #h(2em) W = - K' \/ \( 3 V_(*) a^2 \) . $]

末式是固定量子态的虚功对压力的标定。几何通过半径改变进动频率，反过来，装置态 $r$ 决定法向引力约束中的密度。取固有时，有

#numberedeq("36")[$ dot(r) = 2 V_(*) g \( a \) e_3 times r \, #h(2em) 3 a \( 1 + dot(a)^2 \) = g \( a \) \( 3 + r_3 \) . $]

镜像制备反转两个横向分量，保留纵向分量。记 $nu = \| r \|^2$，可由两份独立制备的纯度测量取得。式（2）的优化给出 $2 I = r_1^2 + r_2^2$。两者在进动中都保持不变。引力约束选定 $r_3 gt.eq 0$。代入式（26）得到

#numberedeq("37")[$ E_kappa \( t \) & = 3 V_(*) a_t \( 1 + dot(a)_t^2 \)\  & = V_(*) g \( a_t \) #scale(x: 120%, y: 120%)[\(] 3 + sqrt(nu_s - 2 I_s) #scale(x: 120%, y: 120%)[\)] = chevron.l K chevron.r_t . $]

故两次总量之比为 $g \( a_t \) \/ g \( a_s \)$。若半径恒定，总量为 $6 pi^2 a$。这个等式将几何读数与源的能级期望相联系，不能再把二者相加。主论文 G.53--G.58 同时检查压力方程和解的存在。

若能谱可微，固定参照后再求导，得到

$ dot(E)_kappa = - 3 V_(*) a^2 dot(a) thin chevron.l W chevron.r . $

这是功率公式，即使速度瞬时为零也成立。若用法向约束求出空间方程，则需先排除速度为零的情形。严格静态的解仍须单独检验压力。

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/SpectrumLaw.lean#L47")[倍率]　#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/SpectrumLaw.lean#L58")[功率]　#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/SpectrumField.lean#L46")[空间方程]]
]

#pagebreak()

#sheet(13.15pt,12.52pt,19.06pt)[
= 14　同一引力背景上的受控比较
取 G.56--G.58 两个光滑扇区之一的局部膨胀解。初始为纯态，纵向分量 $r_3 = 3 \/ 4$。从 $s$ 起，在进动的同时加入式（33）的有效退相位。记 $d = e^(s - t)$，用波浪号标记退相位后的量。

#numberedeq("38")[$ tilde(r) & = \( d r_1 \, d r_2 \, r_3 \) \,\ dot(tilde(r)) & = 2 V_(*) g \( a \) e_3 times tilde(r) - \( tilde(r)_1 \, tilde(r)_2 \, 0 \) . $]

#statement[#strong[定理 7（保源的辨识损失）。] 退相位后的态仍在布洛赫球中，满足同一组引力场方程。密度和压力的期望与方差均不变，密度方差严格为正。几何总量仍等于装置能级期望。然而对任意 $t > s$，]

#numberedeq("39")[$ tilde(I)_t = 7 / 32 d^2 < 7 / 32 \, quad tilde(nu)_t = 9 / 16 + 7 / 16 d^2 \, quad tilde(nu)_t - 2 tilde(I)_t = 9 / 16 . $]

#strong[证明。] 将式（38）代入式（35）。所有源算符及其平方只读纵向分量，故法向和空间方程不变。由式（2）在镜像对上的最优值，第一式随横向分量的平方缩放。再取向量长度平方即得其余两式。

比较的是两种自洽的平均源。它说明从场方程和概率守恒无法推出式（17）。我们没有把耗散通道认作封闭宇宙全部微观自由度的动力学。

具体地，在这两个扇区都有

$ "Var" T = frac(7 g \( a \)^2, 16 a^6) \, #h(2em) chevron.l W chevron.r = - frac(5 g' \( a \), 4 a^2) . $

这排除了通过关闭引力源或把态取为单一应力本征态而产生的退化反例。

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L842")[运动]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L850")[引力场]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L859")[涨落]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L941")[存在与严格误差]]
]

#pagebreak()

#sheet(13.23pt,12.92pt,19.62pt)[
= 15　两种参照误差怎样区分
#graphic("channel.svg")[图 C1　横轴是以退相位时间为单位的间隔。左图是镜像称序和及同步恢复的极化平方。中图和右图给出两种百分误差，纵轴尺度不同。]

#strong[四次发送的误差。] 把早先的称序和代入式（23），读数被放大为真实均值的 $d^(- 2)$ 倍。即使应力的贡献已在电路中消去，误差仍在。用 G.36 的六次联合测量重新取当下参照，可以消去倍率。

#strong[纵向极化的误差。] 在式（37）中把纯态的初值与新的镜像称序和混用，能量与真实值之比成为

#numberedeq("40")[$ frac(3 + sqrt(1 - 7 d^2 \/ 16), 15 \/ 4) > 1 #h(2em) \( t > s \) . $]

使用当下两项，式（39）精确恢复原极化。同时使用初始的两项也给出原极化，因为纵向分量没变。

举例说，当 $d = 1 \/ 2$ 时，四次读数放大为四倍，混用纯度则高估约 5.17%。曲线比较归一化解码公式。具体时空上只能采用解实际存在的那段时间。

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L887")[衰减率]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L918")[同步恢复]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L926")[严格高估]]
]

#pagebreak()

#sheet(13.04pt,12.03pt,18.39pt)[
= 16　能否把结论推广到任意孤立系统
#strong[第一道限制是动力学。] 式（5）使用同一条确定的时间过程。主论文 G.22--G.24 构造了无外部驱动、带量子装置应力的两条引力历史。它们在某一时刻之前连完整过去都相同，此后出现不同的曲率。若一对过去相同就赋零，不同就赋正值，那么任意这样的因果信息量都必须满足

#numberedeq("41")[$ F_s \( R_1 \, R_2 \) = 0 < F_t \( R_1 \, R_2 \) . $]

把剪切、高次伸缩率或过去的应力加进记录仍给出同一个过去。这个例子使用不满足局部利普希茨条件的响应，不能据此断言良定方程也会发生分支。

#strong[第二道限制是可见性。] G.56--G.63 中每个完整初态都有唯一延拓，但局部仪器漏掉了一个守恒的扇区标记。其所有可见过去仍可相同。理想联合评分、实际受限评分与镜像制备给出三种不同的称序和。定理 2 的量词是同一联合代数中所有评分。

#strong[第三道限制是总量的定义域。] G.50--G.51 给出的非紧例子允许无穷多个等价区域。若每区贡献同一正数，任取有限个不交区域的并，其总量至少随个数线性增长。正性、平移等价和相加性让全空间总量无法有限。静态平坦环面的零读数又排除了普遍的严格正性。

因此本结果给出两项可检验的局部条件和一套独立标定。若把它们从陈述中删去，所要求的普遍定律就超出了证明及实验的支持。

在 $8 pi G = 1$ 的单位下，式（685）给出同一密度的两例。单位球面乘实直线有无穷多等重的带。另一例是含负宇宙学常数的平坦环面。两例装置都在进动。

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Obstruction.lean#L29")[分支限制]　#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Counterweight.lean#L51")[无穷总量]　#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Counterweight.lean#L68")[零总量]]
]

#pagebreak()

#sheet(13.34pt,13.45pt,20.34pt)[
= 17　短时检验的复现与范围
#strong[证明。] 第 1--16 节使用 Lean 4.24.0 与主论文同一锁定版本的 Mathlib。#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean")[形式化源码] 有 117 条具名定理。逐条打印公理依赖后，#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/ChannelAudit.lean")[重放程序] 将短时检验及导入的全部项目模块作为数据读取。在仅含上游依赖的环境中重新核查 758 个模块的 15,532 个声明，含 10,890 个定理常量。此计数包含主库，不能再与主库计数相加。

公理闭包只有命题外延性、经典选择和商类型的可靠性。计数包含自动生成的声明。图中 22 个检查起点覆盖全部具名定理，核查 401 条依赖路径和 69 项排除关系。人为加入意外公理、删掉一条报告、切断路径或把总量接到称序守恒的证明上，四项测试均能检出。

#strong[复算。] #link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/check_channel.py")[独立检验] 还用 SymPy 直接计算了七组共 235 个精确标量残差，包括最优评分、相关读数、压力方程及两种参照误差。#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/CHANNEL.txt")[原始记录] 给出每条形式化定理、公理和路径。

在主论文目录下，按照验证说明安装 Lean、Mathlib 缓存和 Python 依赖，然后执行

#commands[
```sh
cd verification/formal
lake build SymmetryOrder
cd ..
python check_channel.py --lean
```
]

#strong[解释范围。] 内核核查给定模型内的蕴含。它不能确认一台真实装置满足短时界，也不能把指定的引力标定认证为普遍唯一的物理能量。

#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/paper.md")[主论文]　#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/README.md")[验证说明]　#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/channel.html")[离线实验文件]
]

#pagebreak()

#sheet(13.27pt,12.98pt,19.57pt)[
= 18　当空间截断趋向无穷
第 5 节对给定时间过程证明了可逆性。若只能在一系列越来越大的区域内实施这些检验，能把结论直接带到无穷空间吗？以下保持联合代数不变，改变能实际执行的操作。这样就可以比较同一探针在不同截断下的读数。

设 $A$ 是非零含幺复 $C^(*)$ 代数。令 $P_n$ 为第 $n$ 个截断下从观测端到制备端的拉回。每个截断可以由有限多层组成，每层分别满足式（5）和式（7）。由定理 2，每个 $P_n$ 都是等距星自同构。暂不要求层数或短步常数对截断一致。

#strong[局部极限。] 设对某个范数稠密的探针族，每个固定的 $x$ 都使 $P_n x$ 构成范数柯西列。对任意 $y in A$，

#numberedeq("42")[$ norm(P_n y - P_m y) lt.eq 2 norm(y - x) + norm(P_n x - P_m x) . $]

先选足够接近的局部探针，再令截断充分大。完备性给出 $P y = lim_n P_n y$。取极限传递加法、复数乘、伴随、乘积和单位元，并有

#numberedeq("43")[$ norm(P y - P x) = norm(y - x) . $]

因此 $P$ 是单射，像又是闭的。但这只保证两个不同的终端探针仍有不同的拉回。辨识历史还要问，每个初始评分能否在终端取得。这个问题涉及满射性。

具体地，初始态 $p$ 在终端给出期望 $p \( P x \)$。截断对极限的逼近只逐个固定 $x$，没有对最优预测中可能用到的整族评分给出一致估计。

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L357")[稠密延拓]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L39")[逐点极限]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L53")[等距]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L436")[单层操作]]
]

#pagebreak()

#sheet(13.34pt,13.32pt,20.05pt)[
= 19　如何用有限截断检验满射性
给定初始探针 $y$，用算符范数衡量最小读出误差

#numberedeq("44")[$ Delta \( y \) = inf_(x in A) norm(y - P x) . $]

若误差为正，再精细的终端联合测量也不能精确实现这一评分。

#strong[定义。] 称 $y$ 可覆盖，若对每个 $epsilon.alt > 0$，能先选一个范数紧的控制集合 $K$，在任意大的截断中仍有某些 $n$ 及 $x in K$ 满足 $norm(y - P_n x) < epsilon.alt$。允许根据截断调节探针，控制集合一经选定就保持不变。

#statement[#strong[定理 8（截断判据）。] $Delta \( y \) gt.eq r$ 当且仅当对每个紧集 $K$ 和每个 $e < r$，都存在 $N$ 使得]

#numberedeq("45")[$ n gt.eq N \, quad x in K quad arrow.r.double quad norm(y - P_n x) gt.eq e . $]

证明使用紧集上的有限网。式（43）和每个截断的等距性把网点的逐点收敛提升为紧集上的一致收敛。故下界在留出任意正余量后传到有限截断。反过来只需取单点集，再让余量趋零。

由像闭可知，可覆盖恰好等价于 $y in P \( A \)$，也等价于 $P_n^(- 1) y$ 按范数收敛。最后一个等价式来自

#numberedeq("46")[$ norm(P_n^(- 1) y - x) = norm(y - P_n x) . $]

紧性是关键。若只要求控制的范数有界，每次都可取 $P_n^(- 1) y$，其范数恰为 $norm(y)$。如此得到的检验对任何序列都会通过。

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L85")[紧集]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L100")[下界]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L116")[覆盖]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L168")[逆探针]]
]

#pagebreak()

#sheet(13.24pt,12.86pt,19.4pt)[
= 20　读不出的差别有多大
写 $p P = q P$ 表示两种制备在所有终端自伴评分上的期望相等。这里量化遍及代数上的全部态，未限制为某个表示中的密度矩阵。

#statement[#strong[定理 9（精确误差）。] 对自伴 $y$，]

#numberedeq("47")[$ max_(p P = q P) { p \( y \) - q \( y \) } = 2 Delta \( y \) . $]

#strong[上界。] 两态在 $P x$ 的自伴实部上相同。把 $y - P x$ 换成它的自伴实部不会增大范数。每一态对该差的绝对期望都至多是这个范数。对 $x$ 取下确界即可。

#strong[达到上界。] 令 $U = P \( A_(upright(s a)) \)$，$r = Delta \( y \)$。对 $b in U$，若 $- s 1 lt.eq y - b lt.eq s 1$，谱界给出 $s gt.eq r$。在自伴空间的两个副本上，取由下式刻画的锥

#numberedeq("48")[$ u + t r 1 + \( t y - b \) gt.eq 0 \, #h(2em) v + t r 1 - \( t y - b \) gt.eq 0 $]

其中允许任选实数 $t$ 与 $b in U$。若 $u = v = c 1$，则 $c gt.eq 0$。若 $c < 0$，相加迫使 $t > 0$。两边除以它就给出偏差上界 $r + c \/ t < r$，矛盾。

由正线性泛函延拓定理，将对角线上的取值 $c$ 延拓为锥上非负的 $f$。式（48）的平移可正反使用，故 $2 f \( 0 \, dot.op \)$ 和 $2 f \( dot.op \, 0 \)$ 在 $U$ 上相同，均归一，在 $y$ 上恰差 $2 r$。不必假定最佳探针存在。

延拓所需的支配条件来自单位元。给任意一对自伴元素加上同一充分大的常数就使两者都为正。最后按自伴实部取值，得到式（47）中的两个期望。

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L199")[谱界]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L249")[达到]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L286")[上界]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L314")[等式]]
]

#pagebreak()

#sheet(13.46pt,13.85pt,20.82pt)[
= 21　称序守恒与历史辨识等价的条件
#statement[#strong[定理 10。] 固定第 18 节的共同过程、联合代数和一族范数稠密的局部探针。以下四条陈述等价。]

+ 每个局部探针都可覆盖。
+ 极限拉回 $P$ 满射。
+ 两种制备的全部终端期望相同即推出全部初始期望相同。
+ 对每一制备对、每个装置态和式（21）的所有设置，终端两项收益满足

#numberedeq("49")[$ S_(upright(e n d)) + O_(upright(e n d)) = I \( p \, q \) . $]

#strong[证明。] 用定理 8 和像的闭性得到前两条等价。满射把式（2）中的评分与平方一起传递，式（4）给出第四条。

若第三条不成立，取终端完全相同而有一个初始自伴评分期望不同的制备对。调整评分符号使 $L \( x \) > 0$。当 $lambda > 0$ 充分小时，

#numberedeq("50")[$ lambda L \( x \) - 1 / 2 lambda^2 C \( x \) > 0 . $]

终端最优收益却为零，与第四条矛盾。最后，第三条由定理 9 迫使所有自伴探针的误差为零。分解任意算符的实部与虚部就得到满射。

在同一已知演化下，每个较早事件的读数都可拉回初始端。第三条于是给出历史期望的辨识。若联合过程本身未知，或只允许一对指定制备，上述逆推不成立。

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L133")[局部探针]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L323")[满射]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L337")[辨识]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L346")[等价性]]
]

#pagebreak()

#sheet(13.46pt,13.83pt,20.79pt)[
= 22　有限分辨率下的因果半径
用递增的有限维复子空间 $L_j$ 表示各个探测区域能实现的线性读数，假定并集范数稠密。问能否在固定精度下始终把所需的探针留在一个有界区域。

#strong[推论 11。] 对每个 $y in L_j$ 及 $epsilon.alt > 0$，若能选定 $k$，在任意大的截断中找到某些 $n$ 满足

#numberedeq("51")[$ exists x in L_k \, #h(2em) norm(y - P_n x) < epsilon.alt . $]

则历史期望可辨识，称序和守恒。反过来，全体制备的称序和守恒也保证这一条件。

#strong[证明。] 等距性保证 $norm(x) lt.eq norm(y) + epsilon.alt$。有限维闭球紧，故可用定理 10。反过来，由满射先取一个精确的极限探针，再用一个局部探针按范数逼近。逐点收敛保证它对所有充分大的截断都有效。

#strong[从器件得到半径。] 假定每层的每个局部输入都能用扩大 $R$ 格后的控制读回，即对该层拉回 $Q$ 有

#numberedeq("52")[$ y in L_j quad arrow.r.double quad exists x in L_(j + R) \, quad Q x = y . $]

若层数有统一上界 $m$，逐层传递只需 $k = j + m R$。再验证固定局部探针的拉回是柯西列即可。式（52）是有内容的单层可读性假设。下一节改用远处操作对局部读数的影响来检验隔离。

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L393")[紧性]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L411")[充要性]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L458")[半径]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L515")[逐层推导]]
]

#pagebreak()

#sheet(13.5pt,14.01pt,21.05pt)[
= 23　用远处的操作检验隔离
允许每个局部区域有无限多个自由度。用 $L_k$ 表示内部探针集合，$B_k$ 表示其外部可做的操作。只要求内部并集范数稠密，且

#numberedeq("53")[$ x in L_k \, med z in B_k quad arrow.r.double quad \[ x \, z \] = 0 \, quad norm(z) lt.eq 1 . $]

选定初始读数 $y$，检验它与拉回的远处操作的对易子。若 $z$ 是酉算符，对易子的范数等于共轭引起的最大算符变化量。定义响应满足界 $c$，若

#numberedeq("54")[$  & forall e > c \, #h(0em) exists k \, N \, #h(0em) forall n gt.eq N \, #h(0em) forall z in B_k \,\  & #h(2em) #h(2em) norm(\[ y \, P_n z \]) lt.eq e . $]

对所有局部 $y$ 在 $c = 0$ 成立即称远处响应消失。这里先选区域，再允许在其外按截断任选操作。只逐一检查每个固定操作是不够的。

#statement[#strong[引理 12。] 对任何 $y$，式（54）在 $c = 2 Delta \( y \)$ 时成立。取 $e > 2 Delta \( y \)$，由稠密性和式（43）取 $x in L_k$ 使 $norm(y - P x) < e \/ 2$。对足够大的截断，]

#numberedeq("55")[$ norm(\[ y \, P_n z \]) lt.eq 2 norm(y - P_n x) < e \, $]

因为 $P_n x$ 和 $P_n z$ 对易。故探针可覆盖就足以消去这个响应。反推则需外部操作足够丰富。

以单位效应为唯一外部操作时，对易子恒为零，任何过程都会通过。因而实际应用中需要同时交代可用的外部操作，不能只报告一个零响应。

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L574")[对易子]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L606")[量词次序]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L609")[上界]]
]

#pagebreak()

#sheet(13.54pt,14.19pt,21.3pt)[
= 24　外部平均给出反向推理
#strong[外部控制假设。] 对每个区域 $k$，任意 $x$ 及 $delta > 0$，可选 $m > 0$ 个外部操作 $z_i in B_k$，满足 $z_i^(*) z_i = 1$，使某个 $b in L_k$ 满足

#numberedeq("56")[$ lr(norm(m^(- 1) sum_(i = 1)^m z_i^(*) x z_i - b)) < delta . $]

例如，在有限张量积中，对一个外部量子比特用 $1 \, X \, Z \, X Z$ 等权共轭平均，得到该比特上的单位算符乘以归一化偏迹。这一能力不涉及时间演化。在有引力约束的代数上须另行核实。

#strong[局部相容假设。] 固定区域后，存在一个共同截断阈值，此后所有拉回在该区域内完全相同，故都等于极限拉回。

#statement[#strong[定理 13。] 在两项假设下，式（54）推出 $Delta \( y \) lt.eq c$。因此远处响应消失、历史期望可辨识和全体制备的称序和守恒等价。]

#strong[证明。] 取 $e > c$，按式（54）选区域和充分大的截断，使局部相容也成立。取 $x = P_n^(- 1) y$。式（56）中每项满足

#numberedeq("57")[$ norm(x - z_i^(*) x z_i) lt.eq norm(\[ x \, z_i \]) = norm(\[ y \, P_n z_i \]) lt.eq e . $]

平均后由 $P b = P_n b$ 得 $Delta \( y \) lt.eq norm(x - b) < e + delta$。让两处余量趋零，再用引理 12 和定理 10。

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L633")[平均]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L644")[相容]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L675")[反向界]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L711")[等价性]]
]

#pagebreak()

#sheet(13.52pt,14.11pt,21.19pt)[
= 25　无穷空间中的两次总量读出
#statement[#strong[定理 14。] 从共同制备事件分别到参照存储、第一次扫描和第二次扫描。三种操作都由满足式（5）和式（7）的有限截断分层构成。要求外部平均和局部相容。再要求对每个初始区域 $j$，都存在 $k \, N$ 使]

#numberedeq("58")[$ n gt.eq N \, med y in L_j \, med z in B_k quad arrow.r.double quad \[ y \, P_n z \] = 0 . $]

三种操作的截断、层数及半径可以不同。加上定理 5 的几何、制备与测量条件，即可在空间极限中使用同一个正参照，得到

#numberedeq("59")[$ i & = I_t = I_u = I \( p \, q \) > 0 \,\ hat(E)_t & = E_kappa \( t \) \, #h(2em) hat(E)_u = E_kappa \( u \) . $]

#strong[证明。] 定理 2 先在每个截断中给出双向传递。局部相容给出式（42）所需的收敛。式（58）使式（54）的响应消失。由定理 13 分别传递参照和全部评分。式（23）恢复两次几何均值，再依覆盖的体积测度积分。

所有方向长度不变时，式（27）成立。变化时，按具体几何及源方程可用式（29）或式（37）。此证明先在联合代数上得到极限，再对各次读数积分，未交换极限与空间积分。它没有给无穷空间的总量提供可积上界。

式（58）可弱化为逐精度的式（54）。此时用定理 13 和第 9 节逐次推理即可。下方的两次扫描定理直接从式（58）出发。

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L767")[辨识]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L782")[两次扫描]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L539")[有限分辨率]]
]

#pagebreak()

#sheet(13.36pt,13.42pt,20.2pt)[
= 26　一个只交换近邻的量子链
在半无限链的单粒子空间 $ell^2 \( bb(N) \)$ 上，记位置基为 $e_j$，矩阵单位为 $E_(i j) = \| e_i chevron.r chevron.l e_j \|$。取这些矩阵单位和恒等算符生成的星代数的范数闭包 $A$。它含有所有有限区间上的矩阵操作。以下极限始终在这个代数中检验。

#strong[单步操作。] 令

#numberedeq("60")[$ v_j = e_j - e_(j + 1) \, #h(2em) B_j = 1 - \| v_j chevron.r chevron.l v_j \| . $]

由 $norm(v_j)^2 = 2$ 得 $B_j^(*) = B_j$ 和 $B_j^2 = 1$。它交换相邻两点，保持其余位置不变。在式（30）中令 $B = B_j$，从零到 $pi \/ 2$ 的脉冲对探针施行 $X mapsto B_j X B_j$。短时假设对每一步都成立。

#strong[截断。] 做 $n$ 次交换。注意拉回的顺序，

#numberedeq("61")[$ U_n = B_0 B_1 dots.h.c B_(n - 1) \, #h(2em) P_n X = U_n X U_n^(*) . $]

逐次应用近邻交换，可得

#numberedeq("62")[$ U_n e_i = cases(delim: "{", e_(i + 1) \, & i < n \,, e_0 \, & i = n \,, e_i \, & i > n .) $]

每个截断都是酉过程，制备矢量在观测端变为 $U_n^(*)$ 作用后的矢量。虽然每次交换只跨一格，总层数随截断增大。第 22 节的统一层数界在这里失效。

例如做三次交换，原点的振幅在观测端出现在第三个编号处，位置一的振幅回到原点。两项之间的相位仍可用一次跨越这两处的评分测量。

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L999")[脉冲]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L1010")[复合]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L1028")[移位]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L1288")[末端]]
]

#pagebreak()

#sheet(13.45pt,13.79pt,20.73pt)[
= 27　每个截断都保留的相位
#statement[#strong[定理 15。] 第 26 节的拉回对每个固定探针都按范数收敛。存在同一对正交纯态，在每个有限截断下称序和均取最大值，而在极限中降到零。]

#strong[证明。] 对每个矩阵单位，只要截断越过两个下标，拉回就固定下来。有限次代数运算仍有此性质。由稠密性和式（42）得到

#numberedeq("63")[$ P E_(i j) = E_(i + 1 \, j + 1) \, quad P 1 = 1 \, quad \[ P X \, E_00 \] = 0 quad \( X in A \) . $]

最后一项先对生成元检验，再用闭性。制备两种相对相位，

#numberedeq("64")[$ u = \( e_0 + e_1 \) \/ sqrt(2) \, #h(2em) w = \( e_1 - e_0 \) \/ sqrt(2) . $]

它们是 $B_0$ 的正一和负一本征矢。用该评分就能零误差预测标签。式（2）给出初始收益 $1 \/ 2$。在每个截断中可将评分搬到终端，达到相同最优值。

另一方面，$w = \( 1 - 2 E_00 \) u$，而式（63）的全部读数都与此反射对易。因此两态在像上的期望完全相等。对式（2）取最优值，再用式（4），任意装置代价下都有

#numberedeq("65")[$ I_n = S_n + O_n = 1 / 2 \, #h(2em) I_oo = S_oo + O_oo = 0 . $]

此式中的下标指截断。对固定评分先取极限与先优化再取极限给出不同答案。

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L1140")[对易]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L1202")[期望相同]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L1229")[初始收益]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L1279")[反例]]
]

#pagebreak()

#sheet(13.37pt,13.46pt,20.25pt)[
= 28　远处响应可以达到上界
用相位翻转 $Z_j = 1 - 2 E_(j j)$ 作控制。它的范数为一。位置 $n$ 上的操作对每个固定探针渐近不可见，而在第 $n$ 个截断下却正好回到原点，

#numberedeq("66")[$ lim_n norm(\[ X \, Z_n \]) = 0 \, #h(2em) P_n Z_n = Z_0 . $]

第一式可由第二式及式（63）取极限，也可先验证每个局部矩阵最终都与它对易。对任何范数至多为一且满足第一式的序列 $z_n$，都有

#numberedeq("67")[$ limsup_n norm(\[ y \, P_n z_n \]) lt.eq 2 Delta \( y \) . $]

事实上，减去 $P_n x$ 再加回，左端取极限前至多为 $2 norm(y - P_n x) + norm(\[ x \, z_n \])$。先对固定 $x$ 取上极限，再对它取下确界。

在这条链上，用 $y = B_0$，两个酉算符的对易子范数至多为二。作用于 $e_0$ 后得到 $- 2 e_1$，所以

#numberedeq("68")[$ norm(\[ B_0 \, P_n Z_n \]) = 2 \, #h(2em) Delta \( B_0 \) = 1 . $]

后一等式的上界只需用零探针。前一等式和式（67）给出下界。这也解释了为什么式（47）中系数二不能减小。

每次脉冲用时 $pi \/ 2$。这族处理所需时间随截断增加，不能用来否定有限时间内有共同传播界的模型。

若按格数解释为距离，式（66）也给出了如何寻找反证的操作。跟踪最外层的相位翻转，测它与固定的初始交换是否对易。

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L829")[一般界]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L1315")[远处序列]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L1341")[饱和]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L1253")[距离]]
]

#pagebreak()

#sheet(13.59pt,14.41pt,21.62pt)[
= 29　极限两侧的装置应力
把这个相位实验与第 13 节的圆球标定相接。只比较制备和观测事件的源数据。取 $g \( a \) = a$ 的能谱、半径 $a > 0$ 及 $8 pi G = ℏ = 1$，在每个读出端用

#numberedeq("69")[$ Z = Z_0 \, #h(2em) T = \( 3 thin 1 + Z \) \/ a^2 \, #h(2em) W = - T \/ 3 . $]

两种制备在位置零和一的概率都各为一半。恒等截断下 $P_0 Z = Z_0$。对 $n > 0$ 有 $P_n Z = Z_1$，且 $P Z = Z_1$。所以在每个截断及其极限中，两态都给出 $chevron.l Z chevron.r = 0$。

#statement[#strong[命题 16。] 由 $Z^2 = 1$，所有这些事件都有]

#numberedeq("70")[$ rho = chevron.l T chevron.r & = 3 \/ a^2 \, #h(2em) "Var" T = 1 \/ a^4 \,\ chevron.l W chevron.r & = - 1 \/ a^2 \, #h(2em) 2 pi^2 a^3 rho = 6 pi^2 a . $]

这组均值满足静止圆球的密度、压力条件，涨落严格为正。式（65）的两端有相同的引力源读数，而用旧称序和作参照时，一端可以解码，另一端因分母为零而不能解码。

#strong[范围。] 单粒子链的指标描述可访问的位置。还没有把这些位置嵌入圆球，或把交换驱动和时钟的应力计入整个演化。式（70）只证明端点的矩相容。第 14 节才是在一条时空解上逐时刻的受控比较。

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L866")[源的矩]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L1385")[极限]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L1404")[有限截断]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L1413")[共同标定]]
]

#pagebreak()

#sheet(13.4pt,13.59pt,20.45pt)[
= 30　固定范围还是跟随记录
#graphic("chain.svg")[图 C2　A 图的绿色底带含前五个位置，弧线连接两项叠加。B 图横轴为交换次数，纵轴为探测位置数。数字行固定五个位置，圆圈随记录移动。]

对 $n gt.eq 1$，终端制备是位置零与 $n$ 的等权叠加，相对符号相反。允许在前 $k$ 个位置做任意矩阵评分，在其余空间只读一个标量，两个区域间没有交叉项。若两端都在区域内，交换它们的评分可完美区分。否则所有允许的期望相同。于是

#numberedeq("71")[$ I_k \( n \) = 1 / 2 thin upright(bold(1))_(n < k) \, quad lim_k lim_n I_k \( n \) = 0 \, quad lim_n lim_k I_k \( n \) = 1 / 2 . $]

在#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/chain.html")[离线实验]里固定五个位置，比较四次和五次交换，再选择跟随记录。取局部 $X = 3 thin 1 \/ a^2$ 和 $alpha = R = 0$。式（21）变为

#numberedeq("72")[$ D = #scale(x: 120%, y: 120%)[\[] \( 3 + 3 ell \)^2 + ell^2 #scale(x: 120%, y: 120%)[\]] \/ a^4 . $]

改变耦合会重新分配尚能读出的称与序，不能恢复区域外的相位。圆球总量仍由式（70）独立给出。

#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/check_limit.py")[矩阵复算]　#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/chain_plot.py")[图形源码]　#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/check_chain.mjs")[页面测试]
]

#pagebreak()

#sheet(13.41pt,13.61pt,20.48pt)[
= 31　空间极限的独立核查
#strong[形式证明。] #link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean")[空间极限源码] 新增 126 条具名定理。先从源码编译两部分补论并逐条核查公理报告，再从上游依赖开始重放 759 个项目模块，共 15,874 个声明，含 11,119 个定理常量。这里已经包含第 17 节的核查对象。公理闭包未变。

#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/LIMIT.txt")[依赖记录] 从 18 个起点核查 461 条路径及 250 项排除关系。例如，外部平均的假设不依赖于总量定义。引力读数的证明使用局部仪器、空间传递和独立标定。引入额外公理、错报模块、切断路径以及插入三种禁止的依赖，六项错误都能检出。

#strong[独立计算。] #link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/check_limit.py")[精确矩阵检验] 对一至九次交换计算了九组共 55,317 个标量残差，包括区域限制、外部平均及源矩。式（71）的有限区域计算由此复查。全代数上的极限和式（65）另有 Lean 证明。页面脚本检验 42,000 组输入和 462,000 项数值比较。

完成第 17 节的准备后，在验证目录运行

#commands[
```sh
python check_limit.py --lean
python chain_plot.py
node check_chain.mjs
python check_channel_editions.py --pdf
```
]

#strong[结论。] 单一系统中不与外界交换、可以在任意大的区域中读回、整个空间上的能量积分有限，是三项不同的物理要求。局部响应与传播范围可以支持第二项。全空间求和还取决于几何、源和标定。

#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/paper.md")[主论文]　#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/README.md")[复现说明]　#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/chain.html")[量子链实验]
]

#pagebreak()

#sheet(13.43pt,13.69pt,20.59pt)[
= 32　能否不假设传播半径
式（58）要求足够远处的响应完全为零。实际测到的响应可能在任何距离都非零，只是越来越小。以下从局部耦合和有限用时推导空间估计。我们保留同一联合代数，允许每个位置有无限多个自由度。

#strong[局部脉冲假设。] 用非负整数给相邻区域的接口编号。每一层 $i$ 在接口 $n$ 使用自伴对合 $B_(i n)$，施加角度 $theta_(i n)$ 的脉冲。未使用的接口可取单位元和零转角。要求

#numberedeq("73")[$ \[ B_(i n) \, B_(i m) \] & = 0 quad \( m < n \) \,\ \[ B_(i n) \, B_(l m) \] & = 0 quad \( m + 1 < n \) . $]

同层的活跃操作可同时执行。不同层可以在相邻接口上不对易。称探针 $x$ 有半径 $j$，若对所有层及 $n gt.eq j$ 都有 $\[ x \, B_(i n) \] = 0$。假定具有某个有限半径的探针在范数下稠密。

一份时序表 $w$ 是有限层的有序列表。同一层可以重复，重复用时也要计算。设角速度上界为 $J gt.eq 0$，每层用时 $h_i gt.eq 0$。在同一制备与观测事件之间，各次时间细分满足

#numberedeq("74")[$ 0 lt.eq theta_(i n) lt.eq J h_i \, #h(2em) sum_(i in w) h_i lt.eq T . $]

这里只规定局部转角。还没有规定历史、称序和、传播速度或能量。空间格数如何对应固有距离，要由标尺另行测定。

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L521")[局部条件]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L667")[时序表]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L541")[用时]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L545")[细分]]
]

#pagebreak()

#sheet(13.59pt,14.41pt,21.62pt)[
= 33　一层能改变多少读数
把式（30）应用于同一接口的一步。为简化记号，略去层和位置下标，记

#numberedeq("75")[$ U = cos theta thin 1 + upright(i) sin theta thin B \, #h(2em) E \( x \) = U^(*) x U . $]

式（7）在每次脉冲上成立。由定理 2 得到可逆、等距的联合读出。这个检验只在单次控制的时间段上进行，没有假定整个空间极限可逆。

#statement[#strong[引理 17。] 接口对任何探针的改变满足]

#numberedeq("76")[$ E \( x \) - x & = upright(i) sin theta thin U^(*) \( x B - B x \) \,\ norm(E \( x \) - x) & lt.eq 2 theta norm(x) lt.eq b_i norm(x) \, #h(2em) b_i = 2 J h_i . $]

用 $U^(*) U = 1$ 及 $\| sin theta \| lt.eq theta$ 即得。与 $B$ 对易的探针完全不变。

记 $A_(i \, n)$ 为该层前 $n$ 个接口的拉回，$E_(i \, n)$ 是下一接口的操作。式（73）给出

#numberedeq("77")[$ A_(i \, n + 1) = A_(i \, n) E_(i \, n) = E_(i \, n) A_(i \, n) . $]

若 $m < n$，还有 $E_(i \, n) A_(l \, m) = A_(l \, m) E_(i \, n)$。这是因为前 $m$ 个接口的最大下标为 $m - 1$，和新接口至少相差二。把一层的作用强度取为 $b_i$，就不必把整层所有互不影响的接口强度相加。

本步估计用到对合及转角界。允许同一层在许多接口同时作用，并不要求全层生成元的范数在空间截断变化时一致有界。

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L509")[脉冲]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L483")[强度]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L571")[边界关系]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L598")[累计量]]
]

#pagebreak()

#sheet(13.59pt,14.41pt,21.62pt)[
= 34　相邻截断的误差递推
设 $P_(w \, n)$ 是时序表 $w$ 在前 $n$ 个接口上的拉回。把新的一层 $i$ 加到左边，即 $P_(i w \, n) = A_(i \, n) P_(w \, n)$。固定半径为 $j$ 的探针 $x$。定义

#numberedeq("78")[$ d_n \( w \) = norm(P_(w \, n + 1) x - P_(w \, n) x) . $]

#statement[#strong[引理 18。] 对 $n + 1 gt.eq j$，]

#numberedeq("79")[$ d_(n + 1) \( i w \) lt.eq d_(n + 1) \( w \) + b_i d_n \( w \) . $]

#strong[证明。] 插入中间读数 $A_(i \, n + 2) P_(w \, n + 1) x$。由等距性，第一段误差正是旧的相邻差。由式（77），第二段误差为 $norm(E \( y \) - y)$，其中 $E = E_(i \, n + 1)$，$y = P_(w \, n + 1) x$。

取 $z = P_(w \, n) x$。新接口与这段较短的演化逐层对易，也保持 $x$。于是 $E z = z$。把式（76）用于差而非整个读数，

#numberedeq("80")[$ norm(E \( y \) - y) = norm(E \( y - z \) - \( y - z \)) lt.eq b_i norm(y - z) . $]

#strong[反向。] 由等距性，逆操作的改变与正操作一样大。对易关系取逆仍成立。反转时序表后可用相同递推。时间方向的逆在每个有限表上已经由短时检验得到。没有假设动力学在时间反演下对称。

这与 #link("https://doi.org/10.1007/BF01645779")[Lieb 和 Robinson 的传播界]有共同的局部性依据。这里直接估计增减一个接口引起的读数差。递推对两种时间次序都有效，故同时控制读出和恢复。

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L119")[内部读数]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L139")[递推]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L54")[逆操作]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L98")[倒序]]
]

#pagebreak()

#sheet(13.55pt,14.25pt,21.39pt)[
= 35　从作用强度推导空间衰减
令 $B \( w \) = sum_(i in w) b_i$，由式（74）有 $B \( w \) lt.eq 2 J T$。这里 $B \( w \)$ 表示无量纲的累计作用强度。

#statement[#strong[定理 19（双向衰减）。] 任取 $0 < r < 1$ 以及非负整数 $k$。对半径为 $j$ 的探针 $x$，正、逆两个方向的相邻差都满足]

#numberedeq("81")[$ d_(k + j) \( w \) lt.eq 2 norm(x) exp \( B \( w \) \/ r \) thin r^k . $]

#strong[证明。] 对层数作归纳，空表的误差为零。最内一层半径上的粗界是 $2 norm(x)$。设式（81）对旧表的每个距离成立。由式（79），把距离增加一格时，上界中需要的因子由下式控制，

#numberedeq("82")[$ r^(k + 1) + b_i r^k = r^(k + 1) \( 1 + b_i \/ r \) lt.eq r^(k + 1) exp \( b_i \/ r \) . $]

指数中的强度正好逐层相加。倒序不改变总强度。由此完成归纳。把式（81）从当前位置加到任一更远截断，得到统一的余项界

#numberedeq("83")[$ cal(E)_k \( r \) = frac(2 norm(x) exp \( 2 J T \/ r \) thin r^k, 1 - r) . $]

该界对每个有限表同时成立，用时有界即足够，层数无须有统一上限。它估计指定局部探针的误差。它不估计应力密度随空间位置的变化，不能作为引力能量可积性的证明。

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L160")[指数因子]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L174")[归纳]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L196")[双向]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L737")[求和]]
]

#pagebreak()

#sheet(13.35pt,13.36pt,20.11pt)[
= 36　两个极限怎样衔接
取一组不断细分的时序表 $w_l$。在每个固定的有限截断 $n$ 上，要求对每个 $epsilon.alt > 0$，存在 $N$ 使得对所有 $a \, b gt.eq N$ 和所有探针，

#numberedeq("84")[$ norm(P_(w_a \, n) x - P_(w_b \, n) x) lt.eq epsilon.alt norm(x) . $]

这是有限区域上按算符范数检验时间离散误差。阈值可依赖区域，没有要求它在整个空间上一致。第 41 节的例子中，每个区域只需执行有限个活跃脉冲，式（84）的左端最终为零。

#statement[#strong[定理 20。] 在式（73）、式（74）、局部稠密性和式（84）下，每个截断的时间细分极限 $P_n$ 存在。去掉空间截断后得到星自同构 $P$。两次极限可以换序，沿任意共同趋于无穷的下标也得到同一个结果，逆操作同样如此。]

#strong[证明。] 对两个有限拉回 $F \, G$，

#numberedeq("85")[$ norm(F^(- 1) x - G^(- 1) x) = norm(\( G - F \) G^(- 1) x) . $]

故式（84）对逆操作也成立。由式（46）及完备性，每个时间极限都是双射。式（81）传到这个极限。可求和性使空间截断在两个方向对每个局部探针都是柯西列，式（42）把结论延拓到全代数。再次使用式（46），即得极限满射。

这里给出时间收敛条件和空间收敛结论。二者之间的关键是式（83）与细分无关。下一节证明换序。

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L217")[逆操作]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L291")[传递]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L324")[满射]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L342")[双向余项]]
]

#pagebreak()

#sheet(13.59pt,14.41pt,21.62pt)[
= 37　任意共同细分与预测误差
对半径为 $j$ 的 $x$，给定误差后先选 $m = k + j$ 使式（83）小于所给误差的三分之一。对每个 $n gt.eq m$，

#numberedeq("86")[$ norm(P_(w_l \, n) x - P x) & lt.eq 2 cal(E)_k \( r \)\  & quad + norm(P_(w_l \, m) x - P_m x) . $]

末项在固定区域上趋零，再用稠密性。若先取空间极限，每张有限时序表对局部输入最终稳定。事实上，式（79）从全零误差开始，每层最多向外传一格。固定表的空间极限因此存在。令式（86）中的截断趋于无穷便得同一结果。式（85）对极限中固定的逆探针也适用。

#strong[推论 21（有限探针）。] 记单个评分的收益为 $f \( x \) = L \( x \) - C \( x \) \/ 2$。对自伴 $x$，在终端实际采用 $v = P_(k + j)^(- 1) x$。则

#numberedeq("87")[$ norm(P v - x) & lt.eq cal(E)_k \( r \) \,\ \| f \( P v \) - f \( x \) \| & lt.eq \( 1 + norm(x) \) cal(E)_k \( r \) . $]

第一式来自逆操作余项及等距性。两评分同范数。把平方差写成两个乘积之和，范数至多为评分差的 $2 norm(x)$ 倍。每一态对自伴差的绝对期望受范数控制。代入式（1）得第二式。评分无须达到全局最优。

例如取 $norm(x) = 1$。若希望收益绝对差不超过 $0.01$，必须把式（87）的第二个因子也算进去。用式（83）保证范数差小于 $0.005$ 即足够。

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L785")[共同极限]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L867")[换序]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L997")[收益]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L1011")[误差]]
]

#pagebreak()

#sheet(13.49pt,13.99pt,21.02pt)[
= 38　带有远处响应的引力测量
#statement[#strong[定理 22。] 让参照存储与两次扫描各用一份符合定理 20 的操作。它们可有不同的细分、角速度和用时。对相同的可区分制备，采用全部自伴评分、共同的历史态与第 9 节的标定和测量条件。此时历史期望可辨识，且]

#numberedeq("88")[$ S_s + O_s & = S_t + O_t = S_u + O_u > 0 \,\ hat(E)_t & = E_kappa \( t \) \, #h(2em) hat(E)_u = E_kappa \( u \) . $]

#strong[证明。] 先用定理 20 在三次操作中分别得到满射，评分和平方的可实现集合完全相同。定理 10 给出第一式。任何已知较早读数都能拉回共同制备事件，因此由终端期望确定。把第一式用作式（23）的归一化，再按覆盖测度积分，即得第二式。此路线没有使用外部平均、严格传播半径或时间平移对称性。

各方向的长度算符在整个开区间不变时，体积与内禀曲率不变，伸缩率为零。因此读数相等。对变化的几何，平坦三维环面用式（29），有源圆球在式（35）和式（36）下用式（37）。

#strong[逻辑界限。] 式（88）没有从一个无量纲常数选出能量单位。引力标定提供单位和几何依赖。式（83）只控制局部读数的恢复误差，不限制有多少互不相交的正贡献。第 16 节的例子仍适用。

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L650")[共同制备]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L367")[过去读数]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L686")[完整推导]]
]

#pagebreak()

#sheet(13.4pt,13.57pt,20.42pt)[
= 39　完整交换需要多大作用强度
#statement[#strong[命题 23。] 取式（66）的原点相位 $Z_0$ 为半径 $j$ 的探针。若某一程序在两个相邻截断 $n = k + j$ 和 $n + 1$ 分别精确地把末端的 $Z_n$ 和 $Z_(n + 1)$ 拉回 $Z_0$，则其统一累计强度上界 $B$ 满足]

#numberedeq("89")[$ B gt.eq k \/ upright(e) . $]

#strong[证明。] 两个反射都为单位范数，在位置 $n$ 上作用相反，故距离为二。将式（81）用于逆方向，取 $r = exp \( - 1 \)$ 得

#numberedeq("90")[$ 2 lt.eq 2 exp \( upright(e) B - k \) . $]

即得结论。若如式（74）有 $B = 2 J T$，所需时间至少随跨越的格数线性增加。这个常数只给出下界。

#strong[容许误差。] 对定理 20 中的任一过程，即使没有指定原点相位的半径，对每个 $epsilon.alt < 1$ 都有任意大的 $n$ 使

#numberedeq("91")[$ norm(P_n Z_n - Z_0) > epsilon.alt . $]

否则，用等距性得 $P_n^(- 1) Z_0$ 与 $Z_n$ 最终相距至多 $epsilon.alt$。逆探针构成柯西列，而不同位置的两个反射总相距二。三角不等式产生矛盾。

因此第 27 节的失效无法由一组固定时长、固定速率且服从本地脉冲条件的操作重现。对不满足这些条件的引力动力学，这个推理没有给出传播界。

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L1069")[相位距离]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L1089")[强度下界]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L1104")[误差下界]]
]

#pagebreak()

#sheet(13.56pt,14.29pt,21.44pt)[
= 40　有限区域内的两个最优值
回到第 30 节。对任意交换次数 $n > 0$，将终端评分限制为自伴算符，在编号至少为 $k$ 的所有位置上取同一个实标量，并且不混合内外两个区域。记这样的集合为 $M_k$。它对实数缩放封闭。

#statement[#strong[定理 24。] 对每个 $D gt.eq 0$，两个最优值都能达到，且]

#numberedeq("92")[$ max_(z in M_k) F \( z \, z \) & = I_k \( n \) \/ \( 1 + D \) \,\ max_(z in M_k) F \( D z \, - z \) & = D I_k \( n \) \/ \( 1 + D \) . $]

#strong[证明。] 若 $n gt.eq k$，所有允许的评分与 $Z_n$ 对易。拉回后都与 $Z_0$ 对易。两态于是有相同的期望，零评分即最优。若 $n < k$，使用 $P_n^(- 1) B_0$。它在外部为单位元，内部无误差地区分两个标签。平方损失非负，所以不能再改进。这就对所有截断证明了式（71）的第一个等式。

令 $f$ 为单评分收益。直接展开式（3）得到

#numberedeq("93")[$ f \( \( 1 + D \) z \) = \( 1 + D \) F \( z \, z \) \, quad F \( D z \, - z \) = D F \( z \, z \) . $]

把刚找到的最优评分除以 $1 + D$ 即得式（92）。当 $D = 0$ 时第二项恒为零。固定区域最终完全漏读，而取 $k = n + 1$ 则始终完整读出。两种极限次序的差别有了精确的评分解释。

因此即使知道单个截断的两个最优值，也须说明测量区域随实验怎样变化。固定范围的测量者与携带探针跟随记录的测量者，可从同一次演化得出不同的结论。

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L1187")[区域最优]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L1206")[两个收益]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L1225")[极限次序]]
]

#pagebreak()

#sheet(13.25pt,12.9pt,19.46pt)[
= 41　同一装置的两种脉冲表
在同一半无限链上保留式（60）的交换生成元、制备对、源算符与读出代数。第一种表仍在每个接口执行完整交换。第二种表按位置依次只作用一个接口，取

#numberedeq("94")[$ theta_i = h_i = 2^(- \( i + 1 \)) \, #h(2em) J = 1 \, quad sum_(i = 0)^(m - 1) h_i = 1 - 2^(- m) . $]

#statement[#strong[定理 25。] 第二种表满足定理 20，在无限层极限仍辨识历史。对式（64）的制备对，任意装置代价下有]

#numberedeq("95")[$ I_(upright(f u l l)) = 0 \, #h(2em) I_(upright(p a r t i a l)) = 1 / 2 \, #h(2em) rho = 3 \/ a^2 \, quad "Var" T = 1 \/ a^4 $]

其中后两项对两个极限相同，压力均值同式（70）。

#strong[证明。] 非相邻交换对易。有限矩阵和常数与足够远的接口对易，并生成稠密子代数。对每个固定截断，超过其范围的层不再做任何事。这给出式（84）。由定理 20 和式（65）得到两个不同的收益。

首个脉冲对两制备各自只改变整体相位。随后的生成元都与原点反射对易，所以任意部分脉冲和端点都使该反射的期望为零。用式（69）得到相同的源矩。即使保持这三个源读数，也不能从它们单独反推出是哪一种历史传递。

这仍是第 29 节的标定比较。控制器和时钟的完整应力历史没有由脉冲表给出。

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L1355")[用时]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L1303")[细分]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L1386")[辨识]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L1510")[收益与源]]
]

#pagebreak()

#sheet(13.59pt,14.41pt,21.62pt)[
= 42　任意远处都有微弱响应
#statement[#strong[定理 26。] 对式（94）的极限拉回 $P$，原点投影与远处反射的响应满足]

#numberedeq("96")[$ R_k = norm(\[ E_00 \, P Z_k \]) > 0 quad \( k gt.eq 1 \) \, #h(2em) lim_(k arrow.r oo) R_k = 0 . $]

#strong[证明。] 记振幅 $a_(m j) = chevron.l e_m \, V_m e_j chevron.r$，其中 $V_m = U_(m - 1) dots.h.c U_0$，各脉冲用式（75）。写 $c_m = cos theta_m$，$s_m = upright(i) sin theta_m$。初态从位置零或一出发，下一处尚无振幅，故

#numberedeq("97")[$ a_10 = s_0 \, #h(2em) a_11 = c_0 \, #h(2em) a_(m + 1 \, j) = s_m a_(m j) quad \( m gt.eq 1 \, med j = 0 \, 1 \) . $]

第 $k$ 个脉冲把到达位置 $k$ 的振幅留下一份系数 $c_k$。以后此处的投影不再改变。于是

#numberedeq("98")[$ chevron.l e_0 \, \( P E_(k k) \) e_1 chevron.r = overline(c_k a_(k 0)) thin c_k a_(k 1) eq.not 0 . $]

若原点投影与此投影对易，这个矩阵元就为零。由 $Z_k = 1 - 2 E_(k k)$ 得响应严格为正。另一方面，等距性把它写成 $norm(\[ P^(- 1) E_00 \, Z_k \])$。这是一个固定探针，故由式（66）趋零。

可见严格的有限传播半径并非称序守恒的必要条件。这里的距离是链上的格数，尚不能解释为任意时空上的类空距离。

这个非零见证只需原点、位置一和位置 $k$ 对应的矩阵元。式（96）的趋零结论则针对整个对易子的范数，单个趋零的矩阵元不足以证明它。

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L1603")[振幅]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L1680")[非零]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L1719")[衰减]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L1728")[守恒]]
]

#pagebreak()

#sheet(13.56pt,14.27pt,21.41pt)[
= 43　怎样选择有限测量范围
#graphic("propagation.svg")[图 C3　两图纵轴均取以十为底的对数。A 中实心点和空心点为式（83）的两个界，虚线是百分之一。B 中各点为式（99）的非零矩阵元绝对值。]

#strong[误差保证。] 取 $norm(x) = J = T = 1$。要让读回评分的范数误差小于 $0.01$，在式（83）取 $r = 1 \/ 2$ 时，多读十五格即可。改取 $r = 1 \/ 4$ 时，十格就够。这两个数是相应上界给出的充分半径。改变估计参数不会改变装置。

#strong[远处响应。] 取式（94）的脉冲。对易子在位置零、一间的矩阵元给出下界。由式（97）和式（98）得

#numberedeq("99")[$ R_k gt.eq L_k = sin \( 1 \) cos^2 theta_k product_(m = 1)^(k - 1) sin^2 theta_m quad \( k gt.eq 1 \) . $]

例如 $L_1 approx 0.790$，而 $L_12 approx 3.58 times 10^(- 47)$。测量分辨不出这样小的信号时，不能据此断言对易子严格为零。

图中下界可用于否定严格局域化。要估计完整响应的大小，还要控制其余矩阵元。

#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/propagation.html")[交互实验]　#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/propagation_plot.py")[绘图程序]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/check_propagation.py")[独立复算]
]

#pagebreak()

#sheet(13.59pt,14.41pt,21.62pt)[
= 44　从局部条件到读数的机器核查
#strong[形式证明。] #link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean")[传播源码] 有 134 条具名定理。三份补论源码合计 377 条。按导入次序编译并核查公理，再在只载入上游依赖的环境中重放主库和全部补论。共 760 个项目模块、16,340 个声明，含 11,432 个定理常量。计数已覆盖第 17、31 节。公理闭包仍只有命题外延性、经典选择和商类型的可靠性。

#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/PROPAGATION.txt")[原始记录] 复查了前两部分的依赖。新增审计从 21 个起点跟踪 639 条路径，检验 23 组共 484 项排除关系。比如，由局部强度推出衰减的过程不能调用引力总量或历史恢复结论。加入额外公理、误报模块、切断三条路径或插入六项禁止的依赖，十一项故障均被检出。

#strong[独立复算。] #link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/check_propagation.py")[检验程序] 核对 20 组共 14,650 个精确残差，另以 95 位十进制精度作 191 次数值核对。#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/check_propagation.mjs")[网页检验] 遍历 133,149 组参数，另查 16 个远处矩阵元，共 532,628 次数值比较。数值核对用于发现公式或实现错误。极限结论由证明给出。

完成第 17 节的准备后，在验证目录运行

#commands[
```sh
python check_propagation.py --lean
python propagation_plot.py
node check_propagation.mjs
python check_channel_editions.py --pdf
```
]

#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/README.md")[复现说明]　#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/propagation.html")[补论实验]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L686")[两次引力测量的证明]
]

#pagebreak()

#sheet(13.42pt,13.67pt,20.56pt)[
= 45　什么实验能区分这些命题
#strong[先改变观察范围。] 选取能被完整评分区分的两个制备。保持源的均值和方差，分别执行第 41 节的两份脉冲表。每个有限截断上的最优收益之和都是 $1 \/ 2$。去掉截断以后，完整交换使它降为零，逐次减半的脉冲仍给出 $1 \/ 2$。因此要同时报告测量范围、作用时间和哪些评分可实现。只复核源矩不足以判断历史能否恢复。

#strong[再检验旧参照。] 在各时刻独立优化称与序。用同一当下的四次读数，分别代入旧参照和当下参照。若两次解码的几何均值不同，式（23）就给出归一化失效的量化检验。几何均值为零时，此检验没有分辨力。可改用已知均值为一的探针。仅在联合读数和制备均受控时，才能把偏差归因于信息传递。

#strong[最后检验能量标定。] 同一称序和容许不同的 $kappa$。当 $v_B > 0$ 时，式（29）给出不同预测，可用独立量热数据判别。在圆球模型中，式（37）已经把几何量与装置能级相联系。静态解给出 $6 pi^2 a$，变化时两次读数之比为 $g \( a_t \) \/ g \( a_s \)$。不能把同一源再加一次。

称序守恒回答的是跨时可用的参照是否保持。无外部交换本身未排除分支、漏读和向无穷远转移。在给出的标定下，静态几何固定读数。平坦环面与无限圆柱又分别给出零与发散。适用于任意孤立系统的唯一、有限、严格正的能量，仍不能从这一参照推出。

#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/paper.md")[主论文]　#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/channel.html")[退相位]　#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/chain.html")[交换链]　#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/propagation.html")[传播误差]
]
