// Clocks, gravity and symmetry-order conservation v5.4. Typst 0.15.2 with the six control-*.svg figures.
#let zh = true
#set document(title: "时钟、引力与称序守恒", keywords: ("Quantum measurement","Gravity","Information","Lean","称序守恒"), date: none)
#let ink = rgb("#142732")
#let deep = rgb("#103448")
#let teal = rgb("#006662")
#let gray = rgb("#486170")
#let linecol = rgb("#b6cbd0")
#let pale = rgb("#f0f6f6")
#let sans = ("Segoe UI", "Microsoft YaHei", "Noto Sans SC")
#let bodyface = ("Libertinus Serif", "Noto Serif SC", "SimSun", "Microsoft YaHei")
#let section-name(n) = {
  if n <= 4 {if zh [两个收益] else [The two gains]}
  else if n <= 11 {if zh [联合反作用] else [Joint backreaction]}
  else if n <= 21 {if zh [无限链与空间极限] else [Infinite chains and spatial limits]}
  else if n <= 30 {if zh [光程与隔离] else [Optical length and isolation]}
  else if n <= 39 {if zh [两种静态管道] else [Two static tubes]}
  else if n <= 46 {if zh [从信息到源] else [From information to source]}
  else if n <= 55 {if zh [封闭宇宙] else [Closed universes]}
  else if n <= 63 {if zh [三轴动力学] else [Triaxial dynamics]}
  else if n <= 69 {if zh [场与总量] else [Fields and totals]}
  else if n <= 76 {if zh [核查与结论] else [Checks and conclusions]}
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
    #if zh [补论　·　第 5.4 版　·　2026 年 12 月 29 日] else [Supplement　·　Version 5.4　·　29 December 2026]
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
  #set text(size:15.4pt)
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
= 时钟、引力与称序守恒
#deck[局部作用有多强，历史信息能传多远？]

#version[预印本　·　称序守恒定律第 5.4 版补论　·　2026 年 12 月 29 日]

两种量子制备在任意有限次交换后都能被完美区分。若交换位置不断移向远处，在一只参考钟的有限时间内，信息能否走完整条链？我们让装置、控制器和时钟共同供给引力源，用同一算符产生交换，并求出这个问题的精确判据。

对光学位置给定、响应满足本文标定的串行近邻链，记 $W_i$ 为第 $i$ 条链路的源与钟速上界之积，$d_i$ 为该链路的光程。采用文中的归一化，保证所有兼容协议在有限时间内保持历史可辨的充要条件为

#identity[$ sum_i W_i^(- 1) = oo quad or quad sum_i d_i = oo . $]

我们还构造一种量子标记。它把两个独立优化的预测收益之和转成可测的源读数。在闭合三维球面和三轴环面中，读数给出含引力标定总量随空间变化的规律。推导允许时变动力学。

#strong[适用范围。] 关闭外部控制口无法单独保证上述结论。即使空间封闭，光滑性不足的压强响应也允许两条历史汇合。判据中的“所有”指指定模型类。对任意量子引力系统的普遍断言仍缺少依据。

#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/paper.md")[主论文]　#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/CHANNEL.md")[上一补论]　#link("https://github.com/beiyu252/papers/blob/daf4512e1ce9376d48e16d7795d8c803e8b41108/symmetry-order/verification/CONTROL.proofs.md")[证明索引]　#link("https://github.com/beiyu252/papers/blob/daf4512e1ce9376d48e16d7795d8c803e8b41108/symmetry-order/verification/CONTROL.txt")[运行记录]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 1　守恒涉及哪一种历史
对一对制备和指定的可观测量，比较三个问题。

#strong[制备。] 在给定的联合演化下，最初可区别的两个输入能否合并？这里允许测量系统的全部自伴评分。若两者在所有评分上的期望都相同，它们就在这个实验中不可辨。

#strong[解轨道。] 当几何也由量子态决定时，同一组方程是否允许不同的过去通向同一完整瞬时态？这是解的唯一性问题。它比固定驱动下的制备比较多一层要求。若只读取几何，还要验证几何是否足以分辨内部态。

#strong[能量。] 一个无量纲的预测收益在两个时刻相同，是否足以确定带量纲的总能量？我们分别给出源标定、几何测量和积分。它们允许独立复查。

全文把“静态”限定为同一组随体标记下每一方向的固有长度都不变。标尺条件不指定钟速，也不蕴含时间平移对称性。取 $c = ℏ = 1$，度规号差为 $\( - \, + \, + \, + \)$。完整例子常取 $8 pi G = 1$。

#strong[阅读路线。] 前半部从局部接触走向空间极限。后半部从可读的量子标记走向封闭宇宙和方向功率。末尾列出实验所需数据、验证方法和未解决的物理问题。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L112")[Run.history] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L558")[Fork.merge] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L466")[Recorder.static]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 2　两个可以独立优化的收益
在带单位的复 $C^(*)$ 代数中容纳系统、装置、控制器、时钟及可读的几何量。两个等先验制备 $rho \, sigma$ 的标签为正一和负一。评分 $x$ 取自伴元。记

#numberedeq("1")[$ L \( x \) = 1 / 2 \( rho \( x \) - sigma \( x \) \) \, quad C \( x \) = 1 / 2 \( rho \( x^2 \) + sigma \( x^2 \) \) . $]

平方风险等于 $1 - 2 L \( x \) + C \( x \)$。相对于总是猜零，取最优风险降幅的一半为 $I$。这是一个带有制备和测量约定的无量纲量。

#numberedeq("2")[$ I = sup_x { L \( x \) - C \( x \) \/ 2 } \, #h(2em) 0 lt.eq I lt.eq 1 \/ 2 . $]

引入带实测代价 $D gt.eq 0$ 的第二通道。两路评分共同使用目标函数

#numberedeq("3")[$ F \( x \, y \) = L \( x \) - 1 / 2 \[ C \( x \) + D C \( y \) \] . $]

在代价二次型诱导的内积下，公共方向 $\( x \, x \)$ 与差异方向 $\( D z \, - z \)$ 正交。在零空间取商后，关于公共方向的反射保留前者、翻转后者。称和序分别度量这次对称操作下不变与变号的预测分量。

#numberedeq("4")[$ S = sup_x F \( x \, x \) \, #h(2em) O = sup_z F \( D z \, - z \) . $]

我们使用重复实验。在互不对易的设置间需重新制备。若只给一个未说明测试方式的物体，式（4）没有指定唯一的对称度。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L221")[Bench.gains]]
]

#pagebreak()

#sheet(14.02pt,13.9pt,21.5pt)[
= 3　一次分解和两次测量
#statement[#strong[命题 1　同一事件的分解。] 在式（3）的实验中，两个优化问题有相同的尺度因子。]

#numberedeq("5")[$ S = frac(I, 1 + D) \, #h(2em) O = frac(D I, 1 + D) \, #h(2em) S + O = I . $]

#strong[证明。] 令 $Q \( x \) = L \( x \) - C \( x \) \/ 2$。二次齐次性给出

#numberedeq("6")[$ F \( z \, z \) = frac(Q \( \( 1 + D \) z \), 1 + D) \, #h(2em) F \( D z \, - z \) = D F \( z \, z \) . $]

伸缩映射是满射。分别取上确界即得结论，即使没有达到最优的评分也成立。$D = 0$ 时序的收益为零。这个推导没有把总量固定为常数，也没有用一个分量的测量值定义另一个分量。

设读出把最终评分 $x$ 送到初始评分 $Phi x$，并保持单位、乘法和伴随。若该映射是满射，则任一初始评分及其平方都能由最终评分实现。由式（2）可得

#numberedeq("7")[$ I \( rho compose Phi \, sigma compose Phi \) = I \( rho \, sigma \) . $]

式（5）此时才成为跨时守恒律。若读出只保持范数，像空间可能很小。我们将从有限接触的动力学推导满射性，或直接算出缺失的评分。

#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/CHANNEL.md")[短时补论的定义与证明]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/check_control.py")[本次形式验证]

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L221")[Bench.gains] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L371")[Windows.history]]
]

#pagebreak()

#sheet(14.05pt,13.2pt,21.9pt)[
= 4　由标尺和源共同确定代价
固定一组随体标记及其正交法向。令 $H$ 是按法向固有时微分的方向对数伸缩率张量，$cal(C)$ 是三维截面曲率算符经空间对偶后的矩阵。记

#numberedeq("8")[$ J = cal(C) + "cof" H \, #h(2em) Q = "tr" J \, #h(2em) v_J = 6 / 5 norm(J - Q upright(bold(1)) \/ 3)_F^2 . $]

其中余子式保留方向速率的乘积。用六个方向的长度及其导数可还原对称矩阵 $H$。空间曲率还要使用邻近标尺随位置的变化。法向约束给出体积为 $V$ 的均匀单元所需的非真空源

#numberedeq("9")[$ M = V \( Q - Lambda \) \/ gamma \, #h(2em) gamma = 8 pi G > 0 . $]

让 $X$ 代表几何读数，$T$ 代表仪器上选定的源读数。给定基准态 $omega$，使用

#numberedeq("10")[$ D_T \( alpha \, ell \) = omega \[ \( X + alpha upright(bold(1)) + ell T \)^2 \] + R . $]

读数先按固定实验单位无量纲化。经典几何可取 $X = Q upright(bold(1))$ 和 $R = v_J$。算符情形允许几何与源相关，$R$ 是各档共用的非负剩余代价。举例说，若 $cal(C) = 0$ 且主速率为 $\( h \, - h \, 0 \)$，体积速率为零，$J$ 的本征值却为 $\( 0 \, 0 \, - h^2 \)$。两种形变若只比较体积会丢失这一信号。这一例先作运动学比较，是否有允许的源另由式（9）检验。

下文切换 $T$ 时保持物理源不变。式（9）只检验一个约束，空间应力和动量还需另验。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L272")[CellData.mass] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L198")[Bench.channel] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L221")[Bench.gains]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 5　把控制器和时钟接回引力源
#strong[物理假说 A　联合响应。] 设 $d \, c \, k$ 是装置、控制器和时钟的振幅，可属于同一非交换代数。工作口由反射 $B = B^(*) = B^(- 1)$ 选择。用 $\[ a \] = a^(*) a$ 和 ${ a \, b }_(+) = a^(*) b + b^(*) a$ 记平方与干涉。在同一增益档标定下，仪器的四个自伴臂为

#numberedeq("11")[$ T_d = \[ d \] \, quad T_c = \[ c \] \, quad T_k = \( 1 + u \)^2 \[ k \] \, quad T_b = { c \, B k }_(+) . $]

参数 $u > 0$ 量度时钟即使在控制信号相消时仍付出的代价。规定同一单元的正常接线服从

#numberedeq("12")[$ M = omega \( T_d + T_c + T_k + T_b \) = omega \( \[ d \] + \[ c + B k \] + u \( u + 2 \) \[ k \] \) . $]

式（10）中的 $T$ 可取四臂的任意实线性组合。实验能单读某臂，也能测干涉。式（12）允许破坏性干涉和纠缠，未将联合态分解成三个独立态。

以 $c = - B k$ 为例，工作臂的合振幅为零。此时时钟与控制器留下 $u \( u + 2 \) omega \( \[ k \] \)$，故静置工作口仍能改变几何。若另有支撑应力或待机电源，必须将其归入被测系统并重新核对式（12）。

独立检验有两步。先用重复制备标定各臂，再与几何给出的式（9）比对。相同装置在改变接线后若无单一 $u$ 能符合数据，假说即失效。引力场方程和端口隔离本身都没有给出式（11）。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L89")[Source.arms] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L114")[Source.contact] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L104")[Source.expand]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 6　从称序读数分离各臂
用满足 $I = i > 0$ 的同一参考实验逐档测称信息，令 $D \( a \, l \) = i \/ S \( a \, l \) - 1$。由式（5）它等于式（10）。下列组合能消掉零点漂移中的共同部分。

#numberedeq("13")[$ m \( T \) = 1 / 8 sum_(a \, l = plus.minus 1) a l D \( a \, l \) = omega \( T \) . $]

#numberedeq("14")[$ n \( T \) = 1 / 2 \[ D \( 0 \, 1 \) + D \( 0 \, - 1 \) \] - D \( 0 \, 0 \) = omega \( T^2 \) . $]

#strong[证明。] 展开平方。带符号的四次求和只留下 $2 a l omega \( T \)$ 的贡献。第二次组合只留下 $l^2 omega \( T^2 \)$ 的贡献。对两个自伴臂 $Y \, Z$ 极化后得到

#numberedeq("15")[$ n \( Y + Z \) - n \( Y \) - n \( Z \) = omega \( Y Z + Z Y \) . $]

实对称协方差等于式（15）的一半减去 $m \( Y \) m \( Z \)$。反对称关联不会进入这个实验。以两个泡利方向为例，若 $Y^2 = Z^2 = upright(bold(1))$ 且 $Y Z = - Z Y$，则合臂二阶矩是二，协方差仍可为负。若不同旋钮改变了基准态或剩余代价，消元会失效。

须区分参考实验的正收益和待研究制备的收益。后者可以为零。也可以用同一对制备兼任参考，但此时必须先证其收益为正。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L231")[Bench.decode] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L235")[Bench.first] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L240")[Bench.second] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L245")[Bench.covariance]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 7　接线试验和一次接触
#strong[物理假说 B　相位响应。] 在相同的基准制备上把工作口分别换接为正负单位。记外接偏置为 $p$。两次读数给出工作反射的两支相位速率

#numberedeq("16")[$ E_plus.minus = omega \( \[ d \] + \[ c plus.minus k \] + u \( u + 2 \) \[ k \] \) minus.plus p . $]

这规定了过程，尚未对其强弱作任何估计。写 $macron(E) = \( E_(+) + E_(-) \) \/ 2$。两支之差和固有时长 $h$ 决定相对转角。

#numberedeq("17")[$ f = \( E_(-) - E_(+) \) \/ 2 = - omega \( { c \, k }_(+) \) + p . $]

#numberedeq("18")[$ U = sum_(epsilon.alt = plus.minus 1) e^(- i h E_epsilon.alt) frac(upright(bold(1)) + epsilon.alt B, 2) = e^(- i h macron(E)) \( cos \( f h \) upright(bold(1)) + i sin \( f h \) B \) . $]

#strong[检验。] 用式（13）两次求差可预测旋转的符号和角度，再用干涉实验核对。式（18）由两个正交投影展开，故 $U^(*) x U$ 的公共相位严格消去。下文的作用强度是 $\| f \|$，它与任意选择的公共相位无关。

对一般振幅，接线实验决定的发生元与式（12）的源算符可能不同。静态管道和封闭宇宙的构造会另外证明两者相合的具体情形。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L254")[Bench.read\_source] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L359")[Contact.reduction] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L369")[Contact.read\_pulse]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 8　关闭偏置后能有多强
#statement[#strong[定理 2　局部作用界。] 若联合响应和相位响应成立，外接偏置为零，且 $u > 0$，则]

#numberedeq("19")[$ omega \( \[ d \] \) + u \| f \| lt.eq M \, #h(2em) \| f \| h lt.eq M h \/ u . $]

#strong[证明。] 令 $t = 1 + u$，$A = omega \( \[ c \] \) + t^2 omega \( \[ k \] \)$。把正态作用在 $\[ c plus.minus t k \]$ 上并取较坏的符号。再把时钟振幅换为 $B k$，其平方不变。得到两条独立限制

#numberedeq("20")[$ t \| omega \( { c \, k }_(+) \) \| lt.eq A \, #h(2em) t \| omega \( { c \, B k }_(+) \) \| lt.eq A . $]

由式（12）和第二个限制有

#numberedeq("21")[$ M - omega \( \[ d \] \) gt.eq \( 1 - 1 \/ t \) A gt.eq u \| f \| . $]

末步用了第一个限制与 $p = 0$。乘以非负时长即可。推导只用联合态的正性，允许三臂不对易。式（19）同时给出这类非真空源的非负性。

偏置开通时，右侧只能控制扣除偏置后的速率。若有未计入的外部控制，把它设为零会误用这个定理。对整个实验室的能量、功率和时间对称性都没有作假设。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L52")[mix\_bound] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L121")[Source.reserve] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L306")[Contact.local\_bound] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L316")[Contact.advance]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 9　能否删掉时钟代价
#strong[尖锐性。] 取实标量振幅、$B = upright(bold(1))$ 和 $c = - \( 1 + u \) k$。直接代入得

#numberedeq("22")[$ f = 2 \( 1 + u \) k^2 \, #h(2em) M = d^2 + u \| f \| . $]

故仅根据这些数据无法增大式（19）的系数。这里反射退化，两支的标定仍有意义，但不能仅凭这个例子就断言可观测量变化达到了上界。

#strong[反例 1　真实交换。] 去掉待机代价，取 $u = 0$。令 $B$ 交换两个正交基向量，参考态处于其正本征空间，取 $d = 1 \, c = - k$。工作接线相消，端口仍关闭。此时

#numberedeq("23")[$ M = 1 \, #h(2em) f = 2 k^2 \, #h(2em) h = pi \/ \( 2 f \) . $]

取 $k > 0$ 任意大。式（18）给出相差公共相位的交换。把评分 $upright(bold(1)) - 2 P_1$ 变为 $upright(bold(1)) - 2 P_0$，其中 $P_j$ 为基态投影。两评分范数都是一，距离为二，接触时间却趋于零。法向约束所需的源始终不变。

因此没有只依赖单元质量的有限速率界可以涵盖这一族。这里检验的是局部接线与单元约束。它尚未指定完整的引力应力张量，后文将给出满足更多条件的空间极限反例。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L173")[Source.sharp] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L183")[Source.cancellation] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L471")[Rail.unbounded]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 10　紧致读数域上的并行阵列
先处理可同时打开许多链路的情形。每行使用同一段固有时间，行内反射两两对易。不同的行之间，位置相差至少二的反射对易。假定与某一位置以外全部反射对易的探针在代数中稠密。各行按时戳排序，总时长至多为 $T$。

#statement[#strong[定理 3　紧致域。] 若所有单元的式（9）都是同一紧集上连续函数的值，每个端口关闭且 $u > 0$，则正逆读出均有逐点范数极限。两极限互逆，全部制备的称序和守恒。]

#strong[证明。] 连续函数在紧集有上界，取正上界 $W$。由式（19）令 $nu = W \/ u$。固定空间截断时，每行只有有限个门，范数改变量由门数乘 $2 nu$、行时长和探针范数控制。时戳有有限极限，故行尾误差趋于零。

取探针 $x$，令它与 $j$ 及以外位置的反射对易，截断在 $j + k$。由前一补论的逐行传播估计，两种方向的截断误差对任意 $0 < r < 1$ 都不超过

#numberedeq("24")[$ 2 norm(x) exp \( 2 nu T \/ r \) thin r^k \/ \( 1 - r \) . $]

令截断趋向无穷，再按稠密性推广。这里用到的是实际读数域的紧致和连续性。单有空间拓扑紧致无法排除随时间发散的驱动。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L500")[ArrayLab.finite\_field] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L448")[chronological] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L549")[ArrayLab.outer] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L561")[ArrayLab.compact]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 11　串行链允许各处的读数无界
现在只许一次打开一条链路。位置从零编号，接触 $i$ 的位置为 $n_i$，允许重访和任意次序。除去行内同时性，沿用上一节的远距对易和稠密条件。暂取同一固有钟。设正数列 $W_n$ 逐处包住源读数。

#numberedeq("25")[$ M_i lt.eq W_(n_i) \, #h(2em) sum_(i < m) h_i lt.eq T quad \( m in bb(N) \) . $]

记 $G_i x = U_i^(*) x U_i$，$F_m = G_0 dots.h.c G_(m - 1)$。态先经历第一道门，因此最终评分按相反次序拉回。相位抵消和 $\| sin y \| lt.eq \| y \|$ 给出

#numberedeq("26")[$ norm(G_i x - x) lt.eq 2 \| f_i \| h_i norm(x) . $]

将同一位置的所有作用累加为 $a_n \( m \)$。对任意有限位置集合 $E$，

#numberedeq("27")[$ a_n \( m \) = 2 sum_(i < m \, med n_i = n) \| f_i \| h_i \, #h(2em) sum_(n in E) a_n \( m \) \/ W_n lt.eq 2 T \/ u . $]

最后一步将式（19）逐次乘以时长、除以该处上界，然后相加。式（27）只用了串行时间互不重叠。对整行同时打开的阵列作此加法会重复计算同一时段。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L521")[Line.full\_gate] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L576")[Line.allowance] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L585")[Line.budget] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L540")[Wire.single]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 12　截断误差只看第一条遗漏链路
把地址至少为 $n$ 的门换成恒等，记截断后的拉回为 $F_(m \, n)$。若探针 $x$ 被地址至少为 $j$ 的所有门固定，称它位于该切口之内。

#statement[#strong[引理 4　切口估计。] 对 $n gt.eq j$ 和任意有限前缀，]

#numberedeq("28")[$ norm(F_m^(plus.minus 1) x - F_(m \, n)^(plus.minus 1) x) lt.eq a_n \( m \) norm(x) . $]

#strong[证明。] 按评分经过各门的顺序归纳。两边都保留的门为等距映射，它不增大已有误差。只在完整系统中出现的门分两种。若地址大于 $n$，它与全部保留门对易，移到最内层便固定 $x$。若地址等于 $n$，用式（26）估计它在截断评分上增加的误差。所有评分范数保持不变。逐项相加得到式（28）。

逆门具有相同的范数位移界，且对易关系不变。反转次序后各地址的总作用不变，所以同一证明适用于逆向。

将完整系统先截到 $k gt.eq n$ 也可同样估计。用位置 $n$ 作共同参照，完整系统与任意这样的截断之差最多是式（28）右侧的两倍。这一步使一个切口能同时控制所有更远截断。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L100")[Wire.remote] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L114")[Wire.barrier] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L130")[Wire.reverse\_barrier] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L185")[Wire.whole\_cut]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 13　找到对所有时刻都有效的切口
设 $E$ 是非空有限集合，所有位置均不小于 $j$。写

#numberedeq("29")[$ R_E = sum_(n in E) W_n^(- 1) \, #h(2em) A_E = 2 T \/ \( u R_E \) . $]

#statement[#strong[引理 5　同一位置。] 存在 $n in E$，使每个前缀都满足 $a_n \( m \) lt.eq A_E$。]

#strong[证明。] 反设每个位置都曾严格超过这个值。取这些前缀长度的最大值。每个位置的累计作用随前缀长度单调不减。因此所有位置会同时超过界限，加权相加与式（27）矛盾。

若

#numberedeq("30")[$ sum_(n = 0)^oo W_n^(- 1) = oo \, $]

则无论初始探针位于哪里，都能在其外面取一段位置，使 $A_E$ 任意小。式（28）使这个位置的截断对全程都有效。逆向也是如此，虽然逆门次序随前缀长度改变。

在固定空间截断内，只有有限多个位置，故只需这些位置上界的最大值。由式（26），尾段误差被剩余时间乘以一个固定常数控制。正向在右边增加新门，逆向在左边增加逆门。后者的输入可以变动，但范数不变。因而两列都是柯西列。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L212")[Wire.screen] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L240")[Wire.small] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L593")[Line.finite\_time] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L390")[Ticks.resolution]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 14　极限的逆从哪里来
#statement[#strong[定理 6　无限链的可恢复性。] 在式（25）的串行模型中假设式（30）、端口关闭及 $u > 0$。则正向与逆向有逐点范数极限 $F \, R$。任取同时趋向无穷的时间前缀和空间截断，所得两极限相同，且 $F R = R F = upright(i d)$。]

#strong[证明。] 对局部探针，用引理 5 将全程换成固定空间截断，误差可任意小。由截断内柯西性知原序列也是柯西列。由等距性，逼近一个任意探针只需付出两倍逼近误差。稠密性与完备性给出极限。

用引理 4 末尾的两倍估计，可统一控制所有更远空间截断，且与前缀长度无关。这证明了同时取极限的结论。最后

#numberedeq("31")[$ norm(F_m^(- 1) \( F x \) - x) = norm(F x - F_m x) arrow.r 0 . $]

左边趋于 $norm(R \( F x \) - x)$。交换正逆可得另一个等式。乘法、单位、伴随均可逐点取极限。式（7）适用。

证明只转移一个固定评分或其近似。不能把逐点评分收敛直接替换成最优收益收敛。下一节给出有限测量的误差，之后将展示这种替换实际失败的情形。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L628")[Line.recover] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L432")[Windows.simultaneous] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L459")[Windows.interchange] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L375")[Windows.past]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 15　一个有限实验能看到多少过去
设 $F^(\( m \))$ 是只保留地址小于 $m$ 的全时段拉回。对切口 $j$ 之内的自伴评分 $x$，取 $m > j$，用截断系统的逆来选择末端评分。记实际拉回所得为 $y$。由式（28）及引理 5，

#numberedeq("32")[$ y = F \( \( F^(\( m \)) \)^(- 1) x \) \, quad norm(y - x) lt.eq frac(4 T norm(x), u sum_(n = j)^(m - 1) W_n^(- 1)) . $]

等距性给出 $norm(y) = norm(x)$。又因 $y^2 - x^2 = y \( y - x \) + \( y - x \) x$，式（2）内的目标值相差至多 $\( 1 + norm(x) \) norm(x - y)$。这提供由读数和可用空间决定的误差条。

#strong[逆向检验。] 即使不知道式（30），只要全程的正向极限存在，就能在非空有限集合 $E$ 中选取引理 5 的切口。只在这个切口内作逆，误差少一个因子二。若两个制备在所有末端评分上相同而最初有可见对比度 $delta = \| rho \( x \) - sigma \( x \) \|$，则

#numberedeq("33")[$ delta u sum_(n in E) W_n^(- 1) lt.eq 4 T norm(x) . $]

两态各贡献一次误差。这个限制没有使用无限系统的逆，适合检验声称发生信息丢失的实例。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L638")[Line.error] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L381")[Windows.predict] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L788")[Line.test] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L813")[Line.loss]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 16　信息外逃对远处读数的要求
#strong[推论。] 若有限时刻的极限合并了两种制备，则每个允许的正上界序列必须满足

#numberedeq("34")[$ sum_n W_n^(- 1) < oo \, #h(2em) lim_(m arrow.r oo) 1 / m^2 sum_(n < m) W_n = oo . $]

#strong[证明。] 由稠密性并取自伴部分，有局部评分可见正对比度。令式（33）的有限集合不断扩大，即得第一个结论。第二个结论用有限集上的平方和不等式

#numberedeq("35")[$ \| E \|^2 lt.eq #scale(x: 180%, y: 180%)[\(] sum_E W_n #scale(x: 180%, y: 180%)[\)] #scale(x: 180%, y: 180%)[\(] sum_E W_n^(- 1) #scale(x: 180%, y: 180%)[\)] . $]

任取 $C > 0$，选 $N$ 使倒数尾和小于 $1 \/ \( 4 C \)$。取 $E = \[ N \, m \)$ 且 $m > 2 N$。式（35）迫使前缀总和严格大于 $C m^2$。无需单调性。

反过来，只要在无穷多个截断上总和至多二次增长，就能恢复历史。一个易检验的条件是相邻上升量有统一上界。这给出线性包络，每个倍增区间的倒数和都有共同正下界。

这里约束的是允许丢失的远处驱动所需的增长。所用数据既没有强制源在无穷远衰减，也没有推出总源可积。若每处源相同，历史可恢复而总和仍可发散。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L95")[Line.necessary] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L22")[Profile.estimate] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L74")[Profile.recurrent] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L704")[Profile.gradient]]
]

#pagebreak()

#sheet(14.85pt,15.7pt,24.7pt)[
= 17　一个只有正向极限的交换链
取希尔伯特空间 $ell^2 \( bb(N) \)$，以 $e_j$ 为标准基。可测代数是有限矩阵与单位生成的范数闭代数。写 $P_j$ 为第 $j$ 个基投影，$B_i$ 为交换相邻两基向量的自伴反射。依次作零号、一号及后续交换。

令 $L e_j = e_(j + 1)$。对任意矩阵单位 $E_(a b)$，只要交换次数超过其两个指标，拉回就是 $E_(a + 1 \, b + 1)$。按范数稠密性，最终拉回满足

#numberedeq("36")[$ F \( lambda upright(bold(1)) + K \) = lambda upright(bold(1)) + L K L^(*) \, #h(2em) K med upright("compact") . $]

单位保持不变。极限像的所有元素都与 $P_0$ 对易，因此读不到零号与其余空间的相干性。另一方面，第 $m$ 次前缀将 $upright(bold(1)) - 2 P_m$ 拉回 $upright(bold(1)) - 2 P_0$。故逆向在这个固定探针上的各项两两距离为二。

这是上一补论的空间极限反例。它只指定了代数和交换顺序。若为每次交换任意指定越来越短的时间，就会把最重要的物理问题留在模型之外。现在我们由三臂振幅和几何源读数共同决定交换时间。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L176")[Exchanges.order] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L184")[Exchanges.terminal] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L258")[Rail.fixes]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 18　同样的引力读数适用于两种初态
若一套仪器按制备标签偷偷选择驱动，它就没有证明共同演化能丢失信息。为排除这种情况，先让一对正交向量经同一相位板，

#numberedeq("37")[$ Z = upright(bold(1)) - 2 P_0 \, #h(2em) xi_plus.minus = e^(i pi Z \/ 4) \( plus.minus e_0 + e_1 \) \/ sqrt(2) . $]

两态在零号的相对相位只是符号不同。设 $omega_i^plus.minus$ 是已完成前 $i$ 个交换的态。下一道工作反射在两个态上的均值为

#numberedeq("38")[$ omega_i^(+) \( B_i \) = omega_i^(-) \( B_i \) = p_i \, #h(2em) p_0 = 0 \, quad p_(i gt.eq 1) = 1 \/ 2 . $]

#strong[证明。] 第一次交换前，两振幅相差四分之一周，实干涉为零。此后，一个分量留在零号，另一个移到第 $i$ 号，下一位置为空。交换只保留固定分量对期望的贡献。部分转角的门与 $B_i$ 对易，因此在接触全程均值不变。

所有有限阶段的可测代数都含区分这两个正交态的评分。由式（36），两态对极限像的期望完全相同。于是对任意有限的测量代价，

#numberedeq("39")[$ I_m = 1 \/ 2 quad \( m < oo \) \, #h(2em) I_(upright(e n d)) = 0 . $]

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L364")[Rail.populations] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L380")[Rail.constant] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L267")[Rail.erased] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L273")[Rail.record]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 19　用仪器供给每次交换
取 $u = 1$ 并关闭外接偏置。给定任意正包络 $W_i$，令 $p_i$ 表示工作反射的均值。取标量振幅

#numberedeq("40")[$ alpha_i = 9 - 4 p_i \, quad r_i^2 = W_i \/ alpha_i \, #h(2em) \( d \, c \, k \) = r_i \( 1 \, - 2 \, 1 \) . $]

反射谱在正负一之间，故 $5 lt.eq alpha_i lt.eq 13$。式（12）给出三项平方之和为 $9 r_i^2$，干涉项为 $- 4 p_i r_i^2$。式（17）给出频率。因此

#numberedeq("41")[$ M_i = W_i \, quad f_i = 4 W_i \/ alpha_i \, quad h_i = frac(pi alpha_i, 8 W_i) \, quad f_i h_i = pi / 2 . $]

每步实现所需交换。式（38）保证两种输入在同一位置需要的振幅和时长完全相同。固定 $W_i = 2^i$ 时，首步系数为九，其余为七，时长总和为 $2 pi$。

#strong[几何核对。] 在 $gamma = 1 \, Lambda = 0$ 下，可为各次比较取静止圆三球，半径为 $W_i \/ \( 6 pi^2 \)$。式（9）恰给指定读数。这些是逐次比较单元。它们尚未拼成同一个光滑时空。第 30 节起将单独构造同一静态背景上的交换历程。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L403")[Rail.paired] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L125")[Rail.angle] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L221")[Rail.exact\_mass] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L40")[CellData.atRest\_mass]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 20　何时能保证每套协议都成功
#statement[#strong[定理 7　单钟判据。] 固定第 17 节的代数，$u = 1$。给定正包络，考虑所有满足式（25）、局部对易与稠密条件、关闭偏置的串行协议。对每个协议都存在保留制备可辨性和全部称序和的逐点极限，当且仅当式（30）成立。]

#strong[证明。] 充分性由定理 6。若倒数可和，式（40）和（41）给出的总时长满足

#numberedeq("42")[$ sum_i h_i lt.eq frac(13 pi, 8) sum_i W_i^(- 1) < oo . $]

这些接触构成允许的协议。每个前缀等于第 17 节的交换拉回。极限由范数收敛唯一确定。式（39）排除它保持历史的可能性。证毕。

上述量词很重要。若包络允许快速交换，仍然可以选择空闲协议保存一切。定理判断给定读数条件能否排除#strong[所有]失败协议。

接下来加入相对论时钟。任何单钟上界都只在指定钟下有意义。在静态空间，远处的钟相对原点可以任意快。另一方面，沿途信号必须有足够的传播时间。两个效应需要用同一时间坐标比较。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L206")[Rail.horizon] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L224")[Rail.metered] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L231")[Rail.criterion]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 21　固有钟与记录钟
设有限的记录时段为 $J_t$。第 $n$ 站的钟 $tau_n$ 具有连续正钟速 $N_n$。把接触 $i$ 在记录钟上的时长记为 $Delta t_i$，用微分中值定理得

#numberedeq("43")[$ h_i = tau_(n_i) \( t_(i + 1) \) - tau_(n_i) \( t_i \) = N_(n_i) \( s_i \) Delta t_i . $]

零时长可用任一端点。源包络 $M_n \( t \)$ 在各站连续，覆盖各次起点读数。用固定测量单位构造

#numberedeq("44")[$ hat(g) = max \( 1 \, sup_(J_t) g \) \, quad W_n = hat(M)_n hat(N)_n . $]

每一站的两个峰值都有限，未取全空间上界。关闭偏置后，式（19）蕴含

#numberedeq("45")[$ \| f_i \| lt.eq hat(M)_(n_i) \/ u \, quad \| f_i \| N_(n_i) \( s_i \) lt.eq W_(n_i) \/ u . $]

因此按记录时间计算仍有式（27）。一个固定的仪器可以在本地看来很慢，而在记录钟看来很快。若把式（44）中的钟速丢掉，甚至可能把一个收敛级数误判为发散。

抽象模型还允许直接读出正的平均钟速并给出连续包络。两种实现共用同一个估计。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L163")[Experiment.sample] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L127")[Ticks.maximum] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L214")[Chart.local\_bound] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L229")[Chart.budget]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 22　什么才算跨过一条链路
#strong[物理假说 C　可检出的传播。] 给每个切口 $n$ 指定一组外部测试 $Y_n$。若评分与这组测试中的每个元素对易，就叫它内部评分，记其空间为 $cal(I)_n$。假定足够远的所有切口都视为内部的评分稠密。切口左边的工作反射属于 $cal(I)_n$，右边的属于 $Y_n$。

令各站光学位置为 $z_n$，相邻距离为 $d_n$。当地址 $n$ 的一次接触使某个内部评分不再与全部外部测试对易时，要求此次接触期间有一条连接两站的因果路径。在光学坐标中，路径导数的范数至多为一，故

#numberedeq("46")[$ x in cal(I)_n \, quad G_i x in.not cal(I)_n quad arrow.r.double quad d_n lt.eq Delta t_i . $]

这个要求可以通过测量外部操作对读数的影响来检验。它允许门在光程不足时改变内部态，只限制能传到外部的作用。只检验正向接触。

这里的串行接触模型没有为每个中间子区间规定局域场代数。式（46）比完整的相对论微观因果性弱。对多条同时作用的通路或非局域约束变量，需要另给传播定理。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L415")[Cone.Relay] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L353")[Cone.time] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L112")[EndChart.projected]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 23　为什么逆读出也受因果切口限制
称切口 $n$ 被阻断，是指该地址每次接触的记录时长都严格小于相邻光程。若从未接触此处，同样视为阻断。式（46）使每次接触都保持这个切口的内部空间。无限维空间中，单向不变性通常无法推出双向不变性。

#statement[#strong[引理 8　反射产生的门。] 设 $G$ 是相对转角 $theta$ 的反射门对评分的共轭作用。则]

#numberedeq("47")[$ G^(- 1) x = G^2 x - \( 4 cos^2 theta - 1 \) \( G x - x \) . $]

#strong[证明。] 去掉公共相位，门为 $U = cos theta thin upright(bold(1)) + i sin theta thin B$。由 $U + U^(*) = 2 cos theta thin upright(bold(1))$ 及 $U^(*) U = U U^(*) = upright(bold(1))$，把 $G^2 x$ 中的两次方用一次项替换，整理即得。推导没有除以正弦，因此零角和半周也适用。

内部空间对线性组合封闭。若 $G$ 保持它，右侧仍在其中。对阻断切口右边的门，内部评分与工作反射对易，两个方向都固定它。左边门及其逆也保持内部。于是任意有限次序都可删去右边的全部门，效果严格相同。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L329")[Cone.back] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L395")[Cone.rev] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L470")[Relay.stay] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L491")[Relay.equality]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 24　光程足够长时的精确截断
若两站的光学距离大于全程时间 $T$，它们之间必有一个阻断切口。否则对沿途每一地址可选一次时长至少为其光程的接触。各地址不同，选中的接触不重叠。其时长之和最多为全程时间，却至少等于两站距离，矛盾。

同一论证还能处理链路折返的情形。若从某站起所有切口都未阻断，则每个有限尾段的光程和都不超过 $T$。所以站点列是柯西列，且尾段总光程有限。记被阻断的位置集为 $D$。因此

#numberedeq("48")[$ sum_n d_n = oo med arrow.r.double med forall j med exists n in D \, med n gt.eq j . $]

#statement[#strong[定理 9　光程保护。] 在假说 A 至 C、偏置关闭、各站连续包络和式（48）左端条件下，所有协议都保持历史可辨和称序和。正逆截断可同时取极限。]

#strong[证明。] 对每个局部探针选一个足够远的阻断切口。由引理 8，在它后面截断完全没有误差。由式（45）切口内的有限个站有共同速率界。和定理 6 一样先取固定截断的时间极限，再用稠密性推广。这个证明允许 $W_n$ 在远处超指数增长。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L520")[Relay.precise] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L794")[Relay.long] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L564")[Relay.history] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L594")[Relay.joint]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 25　丢失同一份对比度要用多少时间
设局部评分 $x$ 在每个 $n gt.eq j$ 的切口内，初始对比度 $delta > 0$ 在末端完全消失。记 $r = delta u \/ \( 4 norm(x) \)$。每一地址的全部时长都可在记录钟上相加，且不同地址分得的时间互不重叠。

#numberedeq("49")[$ sum_(n gt.eq j + 1) max \( d_n \, r \/ W_n \) lt.eq T . $]

任何阻断切口都会给出精确逆测量，故每处时间至少是光程。再把式（33）的单点证明限制到该站分得的时间，就得到另一个下界。第二个界从下一站开始，因为内部评分与右侧反射对易。每处先取较大值，再相加。

#graphic("control-range.svg")[图 1　左图按站数倍增比较两种包络的倒数和。右图的两种时长轮流占优。]

右图九站的两个下界在二和二分之一之间交替。分开加总得到十二和十点五。式（49）给出的共同下界是十八。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L737")[Chart.minimum] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L824")[Relay.forced] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L833")[Relay.price]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 26　两个级数给出充要条件
#statement[#strong[定理 10　双重判据。] 固定第 17 节的代数、$u = 1$、实光学位置和式（44）的包络 $W_n gt.eq 1$。对所有符合假说 A 至 C、局部条件和钟速条件的闭口串行协议，历史可辨与称序和都有保证，当且仅当]

#numberedeq("50")[$ sum_n d_n = oo quad or quad sum_n W_n^(- 1) = oo . $]

#strong[证明。] 任一级数发散即可用定理 9 或定理 6。若两者都收敛，取单位钟速，选第 18 节的制备。用式（40）的 $alpha_n$，设

#numberedeq("51")[$ h_n = max \( d_n \, pi alpha_n \/ \( 8 W_n \) \) \, #h(2em) w_n = pi \/ \( 8 h_n \) . $]

#numberedeq("52")[$ k = sqrt(w_n) \, #h(2em) c = - 2 k \, #h(2em) d = sqrt(W_n - \( alpha_n - 1 \) w_n) . $]

最后一个根号内至少为 $w_n$。代入得到源恰为 $W_n$，仍有 $f_n h_n = pi \/ 2$。两站之间的直线以至多单位速率走完。取外部测试为右侧各反射，有限支撑矩阵提供稠密探针。总时长由两个收敛级数控制，式（39）照样成立。

这是给定位置和单元数据的判据。时刻不是预先限定的常数。若另给固定截止时间，式（49）仍是必要条件。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/OpticalChain.lean#L65")[Optical.equal\_source] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/OpticalChain.lean#L106")[Optical.area] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/OpticalChain.lean#L166")[Optical.exact\_profile] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/OpticalChain.lean#L223")[Optical.criterion]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 27　由度规决定的隔离试验
引入独立于信息量的几何条件。考察一个向外无限延伸的径向端，在法向坐标中取

#numberedeq("53")[$ d s_(upright(r a d))^2 = - N^2 d t^2 + m^2 d x^2 \, #h(2em) F' \( x \) = m \/ N > 0 . $]

钟速与标尺可随时间变，要求比值只依赖位置。这允许非静态共形因子。对于任一朝外参数化、指向过去的径向来路 $t = tau \( x \)$，因果性要求

#numberedeq("54")[$ tau' lt.eq 0 \, #h(2em) - N^2 \( tau' \)^2 + m^2 lt.eq 0 . $]

#strong[隔离条件 D　初始数据覆盖。] 关闭一切偏置端口，并要求在每个起点以外持续满足式（54）的来路都达到 $t lt.eq 0$。这排除了从该端进入实验区、却从未穿过指定初始面的因果影响。条件只查路径，无涉读数可逆性或能量。

对于有多个端的几何，应逐端检查，还要排除遗漏的横向通路。此处证明限于一条受控的径向链。D 比没有观测到外部输入更强。它是一种关于可能信号来源的物理隔离定义，不能由净输入为零推出。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L25")[Cone.EndChart] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L37")[EndChart.inward] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L161")[Experiment.isolated]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 28　从覆盖到有限作用区
#statement[#strong[引理 11　光学距离。] 式（53）下，D 中的路径条件等价于 $lim_(x arrow.r oo) F \( x \) = oo$。]

#strong[证明。] 对任意常数 $b$，$tau = b - F$ 给出一条满足式（54）等号的来路。若覆盖成立，从任意起点继续向外总能找到 $F gt.eq b$ 的点。严格递增性即给出发散。反之，由式（54）和钟速正性，

#numberedeq("55")[$ \( tau \( x \) + F \( x \) \)' lt.eq 0 . $]

若光学距离发散，来路时间终将不大于零。证毕。

设站点 $x_n arrow.r oo$，取光学位置 $z_n = F \( x_n \)$。真实路径满足 $m \| dot(x) \| lt.eq N$，所以投影后 $\| dot(z) \| lt.eq 1$。任意局部探针外都能选择一站，使它与起点的光学距离大于总时长。第 24 节的论证在这两站之间给出阻断切口。

因此对该探针，任意次序的正逆读出都等于某个有限空间截断。可以保留无限多次时间接触。所需站数取决于实验时段和探针的空间支撑，证明没有对整个空间的源设统一上界。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L70")[EndChart.tends] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L77")[EndChart.cauchy] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L232")[Signals.exact\_cut]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 29　隔离、局部强度和历史可辨
#statement[#strong[定理 12　由隔离得到局部控制。] 在式（53）的径向实验中，给定假说 A 至 C、连续单元读数及钟速、局部对易与稠密性。若满足 D，则每个局部观测区和有限记录时段都存在有限截断及常数 $b > 0$，控制所有能影响这一区域的接触。]

具体说，在截断内同时有 $\| f_i \| lt.eq b$ 和 $\| f_i \| N_(n_i) \( s_i \) lt.eq b$。对该区域任意评分 $x$ 及 $i lt.eq l$，

#numberedeq("56")[$ norm(F_l^(plus.minus 1) x - F_i^(plus.minus 1) x) lt.eq 2 b \( t_l - t_i \) norm(x) . $]

#strong[证明。] 引理 11 给出精确截断。对有限个站的式（45）取最大值并加一，即可取作共同上界。沿每个门应用式（26）并求和，逆向用同一位移界。由时戳收敛，正逆都为柯西列。用式（31）得到互逆，再由式（7）得到历史可辨和称序和守恒。

这个推导没有把强度界或逆读出写入隔离条件。输入还包括可独立检验的响应、局部性和正则性。删去它们，或把 D 换成单纯关闭偏置，结论均需重审。下面用两种具有相同局部振幅的引力背景检验差别。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L308")[Signals.strength] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L332")[Signals.conservation] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L274")[Chart.history]]
]

#pagebreak()

#sheet(14.85pt,15.7pt,24.7pt)[
= 30　把整条链放进同一静态空间
下面的两个例子具有相同的空间度规和站点布局。取单位二球，$gamma = 1 \, Lambda = 0$，令

#numberedeq("57")[$ d s^2 = - N \( x \)^2 d t^2 + d x^2 + d Omega_2^2 \, #h(2em) N \( x \) in { e^x \, 1 } . $]

静止观察者测得的方向伸缩率全为零。空间的三个主截面曲率为 $\( 1 \, 0 \, 0 \)$。两种几何的法向源密度都等于一。由球对称正交标架中的爱因斯坦张量可得

#numberedeq("58")[$ G_(hat(a) hat(b)) = "diag" \( 1 \, - 1 \, N'' \/ N \, N'' \/ N \) . $]

可直接用乘积几何核对。径向时空二维因子的高斯曲率为 $- N'' \/ N$，二球曲率为一。各因子的里奇张量是本身度规乘其曲率。减去一半总标量曲率乘度规，即得式（58）。

两种应力都满足主压强绝对值不大于密度，且动量通量为零。指数钟速的例子在局部具有 Bertotti 乘积几何 \[1\]。以下验证限定于所列坐标域，不借助任何域外边界数据来复原量子态。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L49")[Throat.lapse] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L59")[Throat.tensor] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/UniformTube.lean#L213")[Plain.pressure]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 31　站点时钟如何代表整格
记 $ell = log 2$。将站放在 $x_i = i ell$，将对应格子的左边界放在 $b_i = x_i + log ell$。每站都在自己的格子内。整个量子链占据从首格起向外延伸的端。每格的固有体积为 $V = 4 pi ell$。

#numberedeq("59")[$ 4 pi integral_(b_i)^(b_(i + 1)) e^x thin d x = 4 pi ell thin 2^i = V N \( x_i \) . $]

因此指数情形的站点钟速恰为该格的体积平均。常数情形也有这一性质。不能只取等长格子的几何中点再假定它给出精确平均。

#strong[测量约定。] 格子内使用均匀的期望密度和主应力。一个量子操作的固有时以该站为准。每格在自身时间中供给的法向源是 $V$，所以到记录钟的换算含有因子 $N \( x_i \)$。我们随后给出对期望应力完全匹配的量子实现。

式（59）是一个体积平均关系。它本身不保证存在一个从全空间各格的相位速率求和得到的有限发生元。整条无限链的定义采用可观测量的逐点极限。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L109")[Throat.enclosed] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L117")[Throat.cell\_average] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L141")[Throat.mass] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L148")[Throat.mean]]
]

#pagebreak()

#sheet(14.85pt,15.7pt,24.7pt)[
= 32　让引力源本身产生旋转
在第 $i$ 站用 $B = B_i$，以一对实数表示在其正负本征空间上的取值。固定 $p = p_i$ 为式（38）的均值，令 $f gt.eq 0$，$a = V + p f gt.eq 5 f \/ 2$。记 $r = sqrt(f) \, s = sqrt(2 f)$。取非负的装置振幅，并设置

#numberedeq("60")[$ \[ d \] = \( a - 2 f \, a - 5 f \/ 2 \) \, quad c = \( - r \, - s \) \, quad k = \( r \/ 2 \, s \/ 4 \) . $]

取 $u = 1$。控制器平方、时钟臂和干涉臂依次为 $\( f \, 2 f \) \, \( f \, f \/ 2 \) \, \( - f \, f \)$。由式（11）相加，

#numberedeq("61")[$ H_(upright(o p)) = a upright(bold(1)) - f B \, #h(2em) omega \( H_(upright(o p)) \) = V + f \( p - omega \( B \) \) . $]

测试接线中 ${ c \, k }_(+)$ 的两个本征值同为 $- f$。故式（16）的两次读数恰为 $a - f \, a + f$，和式（61）完全一致。此处字母 $p$ 只表示预先标定的均值，外接偏置为零。

由式（38），在两种制备实际经历的每次转动中，源的均值都等于 $V$。装置、控制器、时钟和干涉对源的贡献都可通过第 6 节的独立测量还原。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/MatchedDrive.lean#L93")[Matched.arms] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/MatchedDrive.lean#L114")[Matched.joint] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/MatchedDrive.lean#L155")[Matched.trials] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/MatchedDrive.lean#L162")[Matched.match\_driver]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 33　连续转动与量子涨落
令 $tau$ 为从该站接触开始的固有时间，$q = min \( 1 \, max \( 0 \, tau - 1 \) \)$。取光滑接合到一阶的转角

#numberedeq("62")[$ A = pi / 2 \( 3 q^2 - 2 q^3 \) \, #h(2em) f = A' = 3 pi q \( 1 - q \) . $]

前半段静候，后半段旋转，终点为四分之一周。峰值 $3 pi \/ 4$ 保证式（60）的根号合法。记 $w = f^2 \( 1 - p^2 \)$，按装置、控制器、时钟、干涉、合源的顺序，各臂方差为

#numberedeq("63")[$ \( w \/ 16 \, med w \/ 4 \, med w \/ 16 \, med w \, med w \) . $]

#graphic("control-ramp.svg")[图 2　左图为归一化转角和速率。右图的方差都除以合源峰值。]

对任意本征值对，方差等于半差平方乘 $1 - p^2$。图中的 D、C、K、Z、H 依次对应式（63）。均值保持不变时，全部五个方差仍能在脉冲内部为正。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/MatchedDrive.lean#L223")[Matched.derivative] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/MatchedDrive.lean#L185")[Matched.fluctuations] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L578")[Throat.peak]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 34　同一算符的两次核对
在第 $i$ 次接触中，给定该站固有时及式（62）的转角。令

#numberedeq("64")[$ U \( tau \) = e^(- i \( V tau + p A \)) \( cos A thin upright(bold(1)) + i sin A thin B \) . $]

#strong[动力学。] 分别对两个本征分量求导，得到

#numberedeq("65")[$ i thin d U \/ d tau = H_(upright(o p)) \( tau \) U \( tau \) \, #h(2em) U \( 0 \) = upright(bold(1)) . $]

方程包括静候和转角接合点。两个分量模长为一。由于 $U$ 与 $B$ 对易，初始的反射均值在接触期间严格保持。于是

#numberedeq("66")[$ omega \( U^(*) H_(upright(o p)) U \) = V . $]

#strong[接力。] 一次接触历时二个固有时间单位。完整门与式（18）中取平均速率 $pi \/ 4$ 的门有相同拉回。下站从上站末态出发，故在拼接点没有评分跳跃。其他格子的脉冲均在本格工作时段之外，速率为零，合源为标量。

这里直接验证时变算符方程和法向源。各站的启动时刻仍是模型给定的程序。没有证明一个无外参的自治量子控制器必然会按这个时刻表启动。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/MatchedDrive.lean#L290")[Matched.matched] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/MatchedDrive.lean#L348")[Matched.reaction] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L461")[Throat.driven] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L624")[Throat.join]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 35　所有格子的压强是否也匹配
对格子施加三条正的虚伸长 $lambda \, mu \, nu$，依次沿径向和两个切向。保持量子态不变。提出两条可区分的材料响应律，分别配给指数钟速与均匀钟速。前者把全部振幅乘以 $sqrt(lambda \/ \( mu nu \))$，后者乘以 $sqrt(lambda)$。平方律给出

#numberedeq("67")[$ M_e \( lambda \, mu \, nu \) = V lambda \/ \( mu nu \) \, #h(2em) M_1 \( lambda \, mu \, nu \) = V lambda . $]

由虚功定义，主压强为在单位伸长处源对该方向伸长的负导数除以原体积。三个偏导数分别给出

#numberedeq("68")[$ upright(bold(p))_e = \( - 1 \, 1 \, 1 \) \, #h(2em) upright(bold(p))_1 = \( - 1 \, 0 \, 0 \) . $]

均取零动量密度与零非对角应力，结合式（66）恰好得到式（58）。活动格利用反射均值不变。对任何其他格，速率为零，式（61）是标量。故同一量子态在任意一次接触的中间时刻都给全部格子提供相容的期望应力。

两例的未变形振幅和局部运动相同，横向压强响应则不同。式（67）是独立的力学输入，须用局部形变试验检验。此处采用半经典期望源，没有求解量子化度规的涨落方程。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/MatchedDrive.lean#L392")[Source.principal] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L154")[Throat.stress] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L570")[Throat.all\_cells] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/UniformTube.lean#L277")[Plain.all\_units]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 36　同一固有时间表的两种结局
在均匀管道，第 $i$ 站于 $2 i$ 启动。在指数管道，取

#numberedeq("69")[$ t_i = 4 \( 1 - 2^(- i) \) \, quad N_i = 2^i \, quad N_i \( t_(i + 1) - t_i \) = 2 . $]

后者光学坐标为 $1 - e^(- x)$，相邻光程是 $2^(- i) \/ 2$。足速信号只需半个本地时间单位。均匀情形需要 $log 2$。两者均早于本地时间一的实际旋转。

#graphic("control-clocks.svg")[图 3　横坐标为交换序号，纵坐标为记录时间。实线为各站旋转阶段。]

指数管道中，一次接触的平均固有速率是 $pi \/ 4$，平均记录速率是 $2^i pi \/ 4$。局部作用在两种管道中都有界，记录钟下只有右图能在有限时间内完成无穷次交换的极限。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L257")[Throat.lasts] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L103")[Throat.exact\_gap] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L732")[Throat.finite\_clock] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/UniformTube.lean#L50")[Plain.length]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 37　核对任意中间时刻
当指数管道上某评分从一次接触开始到时刻 $s$ 确有改变时，式（62）要求本地时间大于一。设 $Delta = s - t_i$。沿路径

#numberedeq("70")[$ e^(- x \( t \)) = 2^(- i) - v \( t - t_i \) \, #h(2em) v = frac(2^(- i), 2 Delta) lt.eq 1 . $]

即可从本站到达下一站。代入式（57）验证路径为因果的。这比只验证完整门多检查了每个已产生作用的前缀。但它不要求从任意中途插入的干预也有足够传播时间。

固定评分 $x$。先对有限矩阵加单位的评分研究第 $i$ 步任意部分旋转。地址足够大时，旋转与该评分对易，且先前的交换拉回已稳定。再用范数稠密和等距性，可知收敛对部分转角一致。因此对于式（36）的 $F$，

#numberedeq("71")[$ lim_(t arrow.t 4) norm(F_t x - F x) = 0 . $]

接合点两种写法相合。这个极限既包括全部整步也包括沿脉冲内部接近终点的任意序列。它没有赋予 $t = 4$ 一个满射的延拓，更没有加入无穷远边界上的额外可测量。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L263")[Throat.warning] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L667")[Throat.approaches] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L722")[Throat.actual\_schedule] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L696")[Throat.terminal]]
]

#pagebreak()

#sheet(14.85pt,15.7pt,24.7pt)[
= 38　静态空间极限反例的裁决
#strong[反例 2　指数管道。] 在 $0 lt.eq t < 4$，两制备的收益始终为 $1 \/ 2$。由式（71）得到的极限读出却只给零收益。没有统一收敛保障把优化移过极限。

#numberedeq("72")[$ lim_(t arrow.t 4) sup_x Q_t \( x \) = 1 \/ 2 \, #h(2em) sup_x lim_(t arrow.t 4) Q_t \( x \) = 0 . $]

此处 $Q_t$ 指式（6）的评分目标。所有偏置关闭，零动量通量与爱因斯坦张量相符。可是 $tau \( x \) = e^(- x)$ 是永远为正的入射零线，D 失败。不能把上述读出当作已在整个时空上证明了完全隔离的演化。

#strong[对照　均匀管道。] 光学距离无穷，D 成立。每个有限时刻都可辨。只有在 $t arrow.r oo$ 时才出现同一逐点极限和同一差异。隔离保证每个有限区间的定理，不保证无穷时间极限的逆。

两例都显示，静态标尺不冻结内部过程。要把守恒的称序和转成可用的物理能量预言，还要让某个影响引力源的内部变量可由这个和识别。下一部分给出实现和反检验。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L37")[Throat.escapes] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L749")[Throat.obstruction] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/UniformTube.lean#L133")[Plain.isolated] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/UniformTube.lean#L290")[Plain.comparison]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 39　任意维的两种纯态
在复希尔伯特空间中，选两个单位向量 $u \, v$，允许一切有界自伴评分。这里 $u$ 为向量，仪器的无量纲待机参数从此固定为一。

#statement[#strong[定理 13　最优读出。] 令 $P_u \, P_v$ 为秩一正交投影。则]

#numberedeq("73")[$ x_(*) = P_u - P_v \, #h(2em) I = \( 1 - \| chevron.l u \, v chevron.r \|^2 \) \/ 2 . $]

#strong[证明。] 对任意评分 $x$，写 $a = \( upright(bold(1)) - x \) u$，$b = \( upright(bold(1)) + x \) v$。自伴性使两项中的评分消去，

#numberedeq("74")[$ chevron.l a \, v chevron.r + chevron.l u \, b chevron.r = 2 chevron.l u \, v chevron.r . $]

柯西不等式给出最小风险下界

#numberedeq("75")[$ \( norm(a)^2 + norm(b)^2 \) \/ 2 gt.eq \| chevron.l u \, v chevron.r \|^2 . $]

取 $x_(*)$ 时，两个误差向量分别为 $P_v u \, P_u v$，等号成立。用式（2）即得结论。无需对角化无限维密度算符，也不用在射线之间指定统一的相位。

这里使用平方损失，与量子最小均方估计的传统一致 \[2\]。若二元问题只允许输出离散的是非判决，最优目标会改变。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L26")[Tag.upper] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L49")[Tag.exact\_gain] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L60")[Tag.value]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 40　即使发生元随时间改变
取连通开时间区间。在每个时刻，两条强可微的单位向量解都落在同一个定义域中，满足

#numberedeq("76")[$ dot(u) = - i D_t u + j_u \, #h(2em) dot(v) = - i D_t v + j_v . $]

只要求 $D_t$ 在该域上对称。既可以是无界算符，定义域也可以随时间改变。以下结论比较已经存在的解，未由对称性推断全局自伴延拓或解的存在。

#statement[#strong[定理 14　共同驱动。] 当两个输入项都关闭时，向量的内积严格不变，故任意仪器代价下的称序和守恒。若两向量在某时刻相同，则整段历史相同。]

#strong[证明。] 内积第一项共轭线性。直接求导，

#numberedeq("77")[$ frac(d, d t) chevron.l u \, v chevron.r = i chevron.l D_t u \, v chevron.r - i chevron.l u \, D_t v chevron.r = 0 . $]

用连通性和式（73）即可。内积为一时向量差的平方范数为零。若只比较射线，内积模为一给出相应结论。

消去依赖的是同一瞬时驱动。若反作用使两种制备面对不同的几何或不同的控制信号，式（77）将多出一项。此时必须先证共同性，或者直接证明耦合方程的唯一性。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L77")[Tag.Driver] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L97")[Run.overlap] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L106")[Run.gain] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L112")[Run.history]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 41　把一个源变量写入量子标记
固定正交投影 $P$，令 $P^perp = upright(bold(1)) - P$。制备时使公共分量相同、其余两分量正交，

#numberedeq("78")[$ P u = P v \, #h(2em) chevron.l P^perp u \, P^perp v chevron.r = 0 . $]

这是对制备振幅和相对相位的约定，可用独立投影和干涉实验核对。于是两向量的内积等于一个非负的概率 $p$，

#numberedeq("79")[$ chevron.l u \, v chevron.r = p = norm(P u)^2 = sqrt(1 - 2 I) . $]

#strong[标记的保持。] 要求 $P$ 保持每个瞬时定义域，且在其上与 $D_t$ 对易。应用式（77）的求导步骤到 $chevron.l u \, P v chevron.r$ 和其余三个搭配。投影后的内积矩阵不变，故 $norm(P u - P v)^2$ 保持为零。补空间的交叉内积等于全内积减去投影内积，也为零。只在一个初始事件检验式（78）就足够。

例如在三维取公共分量沿第一基向量，另外两个分量各占一个正交方向。公共概率可覆盖整个单位区间。若擅自去掉式（78），任意正交对的收益都相同，却能在某一固定投影上给出不同概率。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L177")[Plate.amplitude] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L187")[Plate.recover] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L216")[Plate.mixed] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L229")[Plate.persistent]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 42　把标记接到四个源臂
记 $L \( x \, y \) = x P + y P^perp$。选两条可以在固定几何上逐一复测的仪器参数 $b gt.eq 0 \, g > 0$。装置、控制器和时钟振幅取为

#numberedeq("80")[$ d = L \( sqrt(b + 16 g) \, sqrt(b + g) \) \, #h(2em) B = L \( 1 \, - 1 \) \, $]

#numberedeq("81")[$ c = L \( - 3 sqrt(g) \, - 6 sqrt(g) \) \, #h(2em) k = L \( 2 sqrt(g) \, sqrt(g) \) . $]

由投影的乘法表，四臂依次为

#numberedeq("82")[$ L \( b + 16 g \, b + g \) \, quad L \( 9 g \, 36 g \) \, quad L \( 16 g \, 4 g \) \, quad L \( - 12 g \, 12 g \) . $]

两次试验接线给出标量 $b + 29 g$ 与 $b + 53 g$。正常接线的合算符为 $L \( b + 29 g \, b + 53 g \)$。它正是给定相位响应的发生元，自动满足上节的投影条件。两种制备给它的期望相同，因此只依赖这个源的几何方程可以共用同一条解。

两条谱线之差确定 $24 g$。公共偏移还需由对几何的实际源读数或另一项绝对参考测定。仅观察相对相位不能标定 $b$。这些数值由一组显式振幅产生，不主张它们是普适常数。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L388")[Plate.parts] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L397")[Plate.measured] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L421")[Plate.coincidence] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L466")[Reading.equal]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 43　不使用演化方程的双向检验
#statement[#strong[定理 15　信息与源。] 在两次分别满足式（78）至（82）的实验中，即使希尔伯特空间不同，也有]

#numberedeq("83")[$ frac(M - b, g) = 53 - 24 sqrt(1 - 2 I) \, quad I_s = I_t med arrow.l.r.double med frac(M_s - b_s, g_s) = frac(M_t - b_t, g_t) . $]

#strong[证明。] 用概率 $p$ 对两条源谱线加权，得到 $M = b + \( 53 - 24 p \) g$。代入式（79）。反向先消去常数再平方，因根号非负且尺度为正，等价性成立。

#graphic("control-gains.svg")[图 4　左图为两个最优收益占比。右图为标记概率对信息和归一化源读数的不同影响。]

定理是两次独立读数间的可证伪关系。若参数相同，收益相等就等价于源相等。若参数随几何变化，守恒的是由它们归一化后的读数。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L477")[Reading.fraction] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L492")[Reading.iff\_transfer] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L506")[Reading.iff\_rigid]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 44　怎样从一个时刻预报另一个时刻
对一条给定的几何历程，在某个事件制备标记，随后按第 42 节的发生元关闭偏置演化。任取两个时刻，各自还可通过满足定理 12 的记录仪读出，使用任意的四臂组合和代价档位。令 $I_s$ 为第一次实际优化得到的称序和。

#strong[推论。] 定理 12 使每次传输无损。定理 14 和投影的保持保证标记与总收益一致地传到另一个时刻。由定理 15，

#numberedeq("84")[$ M_t = b_t + \( 53 - 24 sqrt(1 - 2 I_s) \) g_t . $]

因此在已标定的参数下 $b_t + 29 g_t lt.eq M_t lt.eq b_t + 53 g_t$。即使制备完全重合也能正向预报。若要用式（13）作除法反演，仍需非零参考收益。

#strong[独立性检查。] 式（84）右边不含后时刻测得的源。标记初态、两条材料曲线和后时刻的标尺决定预言，可用独立的式（9）检验。对于这个具体发生元，也能直接用投影对易性证明概率不变。故称序和提供可测的传递变量，但并非这套动力学中唯一可用的守恒量。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L547")[Lab.gain] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L551")[Lab.law] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L368")[Recorder.actual] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L396")[Recorder.compare]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 45　若只有普通量子比特
取布洛赫向量 $\( x \, y \, z \)$ 和 $\( - x \, - y \, z \)$，长度不超过一。由主文的平方风险优化及式（82），

#numberedeq("85")[$ I = \( x^2 + y^2 \) \/ 2 \, #h(2em) M = b + \( 41 - 12 z \) g . $]

同时改变两态的 $z$ 符号不改变收益，却能改变源。若要预报带符号的功率，需要额外测量。装置臂的均值由式（13）给出，于是

#numberedeq("86")[$ z = frac(2 \( m \( T_d \) - b \) - 17 g, 15 g) . $]

以 $w = g^2 \( 1 - z^2 \)$ 表示涨落强度，控制器与时钟的对称协方差为 $- 81 w$，两者的方差分别为 $729 w \/ 4$ 和 $36 w$。忽略协方差会改变联合代价。

相位发生元沿第三轴。关闭偏置后的自旋方程为绕此轴进动，横向长度和带符号的第三分量分别保持。在任一有正收益的事件取得标尺和装置读数，即可用式（85）预报随后已知尺度处的源。

这里须用一次额外的带符号测量。量子标记实验则由制备过程确定符号。两种实验的物理输入并不相同。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockGravity.lean#L163")[Circuit.noise] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockGravity.lean#L266")[Cosmos.law] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockGravity.lean#L279")[Cosmos.signed] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockGravity.lean#L402")[Cosmos.experiment]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 46　如何把几何读数标为总量
#strong[物理假说 E　方向响应标定。] 采用主文的标尺及截面曲率实验。在固定随体切片上，以式（8）的法向迹和方向离散度确定局部读数。取标定参数 $kappa gt.eq 0$，规定

#numberedeq("87")[$ epsilon_kappa \( J \) = frac(sqrt(\( kappa + \| Q \| \)^2 + v_J) - kappa, 8 pi G) \, quad E_kappa = integral epsilon_kappa thin d V . $]

仪器先在各向同性场中以 $\| Q \| \/ \( 8 pi G \)$ 标度，再对方向偏差取平方合成。不同的 $kappa$ 在各向同性时有相同响应，只有各向异性实验能分开它们。下文给出参数反演法。

它计入空间曲率、方向伸缩率的余子式及剪切，适用于没有空间边界的积分。固定这些输入，改变作用量端点项不会改变结果。没有用到正则哈密顿量、远处散射或边界通量。

#strong[物理含义。] 下文的“总能量”专指在此假说下标定的几何总量。将其解释为可交换的物理能量，仍需独立的应力功检验及引力实验。一般相对论允许多种有不同边界与观察者约定的能量定义 \[3,4\]。式（87）不由场方程唯一指定。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L594")[Sphere.energy] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L248")[Periods.total]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 47　圆三球上的信息到能量推导
在闭合圆三球上，用固有时记 $a > 0 \, v = dot(a)$，单位球体积 $V_0 = 2 pi^2$。以下耦合算例均取 $gamma = 1 \, Lambda = 0$。三个主截面相同，所以

#numberedeq("88")[$ J = frac(1 + v^2, a^2) upright(bold(1)) \, quad v_J = 0 \, quad E_kappa = 3 V_0 a \( 1 + v^2 \) . $]

由独立的法向约束，$3 \( 1 + v^2 \) \/ a^2 = M \/ \( V_0 a^3 \)$。第 44 节的仪器参数取标尺的固定函数。令 $C_s = 53 - 24 sqrt(1 - 2 I_s)$。

#statement[#strong[定理 16　圆球预报。] 对任意两时刻，若满足上述标记实验和约束，则]

#numberedeq("89")[$ E_kappa \( t \) = b \( a_t \) + C_s g \( a_t \) \, #h(2em) frac(E_kappa \( t \) - b \( a_t \), g \( a_t \)) = C_s . $]

#strong[证明。] 先对式（87）积分得式（88）。约束给出它和合源相等。最后代入式（84），不需要预设总量恒定。式（89）为正且有限，两个事件半径相同就有相同读数。特别地，所有方向静止时总量守恒。

在严格静止区间，式（88）本身也给出常数。称序守恒增加的内容是不同尺度之间的源预报及可独立核对的归一化关系。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L609")[Sphere.calibrate] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L624")[Sphere.forecast] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L639")[Sphere.rigid] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L402")[Recorder.round]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 48　功率与共同历史
在固定标记下，用体积虚功测压强。把 $z = 2 sqrt(1 - 2 I_s) - 1$ 代入二能级响应。由式（89）直接求导，

#numberedeq("90")[$ P \( a \, z \) = - frac(b' \( a \) + \( 41 - 12 z \) g' \( a \), 3 V_0 a^2) \, quad dot(E)_kappa = - P thin 3 V_0 a^2 v . $]

这里没有用能量平衡方程定义压强。左式在固定制备上对标尺作虚变化，右式沿真实运动求导。再要求独立的空间爱因斯坦方程，可化成

#numberedeq("91")[$ dot(a) = v \, #h(2em) dot(v) = - frac(1 + v^2 + a^2 P \( a \, z \), 2 a) . $]

#statement[#strong[定理 17　耦合解的唯一性。] 若两个解共用材料曲线和投影，在某时刻半径、速度和两个态向量相同，且沿参考解压强关于正半径为 $C^1$，则整个公共连通区间上的几何和两种量子历史相同。]

#strong[证明。] 式（79）固定两解共同的参数。式（91）在轨道附近局部利普希茨，故同一初值正向和反向都唯一。几何既同，发生元相同，用定理 14。速率为两条材料曲线固定线性组合的钟，若同时对准，读数也处处相同。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L680")[Sphere.work] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L776")[Sphere.reduce] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L847")[Sphere.history] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L870")[Sphere.same\_time]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 49　一个光滑的静态闭宇宙
取 $P$ 为三维空间中投影到 $e_0$ 的算符，标记初态为

#numberedeq("92")[$ u_0 = \( e_0 + e_1 \) \/ sqrt(2) \, #h(2em) v_0 = \( e_0 + e_2 \) \/ sqrt(2) . $]

此时 $p = 1 \/ 2 \, I = 3 \/ 8 \, z = 0$。取 $g = V_0 a \/ 20$，$b = 19 V_0 a \/ 20$。合源为 $3 V_0 a$，虚压强为 $- 1 \/ a^2$。常数解 $a = 1 \, v = 0$ 同时满足两个场方程。标记的两个分量各按其本征值转相，相对相位仍在推进。由定理 17，穿过这个完整初态的解在公共区间上唯一。式（89）给出恒定正总量 $3 V_0$。

#strong[另一个强度界。] 对一般的圆球标记实验，发生元的两个本征值介于最低与最高接线读数之间。用式（88）以及 $b gt.eq 0$ 得

#numberedeq("93")[$ norm(D_t) lt.eq b + 53 g lt.eq 53 / 29 M = 53 / 29 thin 3 V_0 a \( 1 + v^2 \) . $]

有空间方程时，右边在紧时间段上有界。此界控制含公共相位的整个算符，利用了这里的两条绝对源谱线。即使如此，只有强度界仍不足以保证含反作用的历史唯一。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L470")[Three.mark] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L1071")[Fork.rigid] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L932")[Sphere.strength] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L947")[Sphere.compact]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 50　只改动材料曲线
保持第 49 节的标记和 $g$ 不变，改变基准曲线。用 $r_(+) = max \( r \, 0 \)$ 表示正部，取

#numberedeq("94")[$ b \( a \) = V_0 a \[ 19 \/ 20 + 3 \( a - 1 \) sqrt(\( a - 1 \)_(+)) \] . $]

作为正半径上的函数，它一阶连续可微，包括接合点。由虚功式（90）得到的压强却未必有连续一阶导数。这种低正则性允许和经典非唯一运动 \[5\] 相似的现象。这里还要满足引力和量子方程。

令 $d = 0 \, 1 \, - 1$ 标记三条候选解，每条使用同一套曲线和相同的仪器定义。

#numberedeq("95")[$ q = \( d t \/ 4 \)_(+) \, #h(2em) a = 1 + q^4 \, #h(2em) v = d q^3 \, quad dot(v) = 3 q^2 \/ 4 . $]

直接求导，在接合点两侧的一阶与二阶导数都趋于零。三条轨道正半径处处成立。它们都通过 $t = 0$ 的同一半径、速度和加速度。

表面上的分支参数没有放进运动方程。它只用来列举不同解。为构成反例，必须再核对源、应力、时钟、全部量子态和两条历史汇合后的整段轨道。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L52")[Fork.baseD] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L71")[Fork.smooth\_join] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L139")[Direction.motion] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L144")[Direction.acceleration]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 51　所有爱因斯坦分量的核对
在式（95）的轨道上，$\( a - 1 \)^(3 \/ 2) = q^6 = v^2$。故标记源与几何总量满足

#numberedeq("96")[$ b + 41 g = 3 V_0 a \( 1 + q^6 \) = E_kappa . $]

将材料曲线的导数代入虚功式（90），逐点得到

#numberedeq("97")[$ rho = frac(3 \( 1 + v^2 \), a^2) \, #h(2em) P = - frac(1 + v^2 + 2 a dot(v), a^2) . $]

这正是圆三球的法向与三个空间分量，动量和非对角分量为零。压强为负，且

#numberedeq("98")[$ a^2 \( rho + P \) = 1 + \( q^2 - 1 \)^2 \( q^2 + 2 \) \/ 2 > 0 . $]

故物质在每个事件都满足严格的 $rho > \| P \|$。强度界（93）在所有紧时间段都适用。

#strong[能量核对。] 式（90）的功率公式仍逐点成立。在 $t = 4$ 时，外扩分支的半径为二，速度为一，几何总量为静止分支的四倍。内收分支在 $t = - 4$ 时给出相同比值。三个分支各自的称序和始终相同，几何量的差异由式（89）的尺度自变量体现。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L639")[Direction.match\_field] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L203")[Direction.margin] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L675")[Direction.rate] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L700")[Direction.changes]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 52　把钟的完整相位也记下来
令 $c$ 依次取二十九与五十三。为便于核算，定义

#numberedeq("99")[$ J_n \( t \) = 4 d thin q^(n + 2) \/ \( n + 2 \) \, #h(2em) J'_n = q^(n + 1) . $]

两支从零开始的连续相位为

#numberedeq("100")[$ A_c = V_0 \[ \( 19 + c \) \( t + J_3 \) \/ 20 + 3 \( J_5 + J_9 \) \] . $]

于是 $A'_c = b \( a \) + c thin g \( a \)$。将初态 $w$ 分别取为式（92）的两向量，实际解为

#numberedeq("101")[$ w \( t \) = e^(- i A_29) P w + e^(- i A_53) P^perp w . $]

直接微分即满足无外接输入的量子方程。四臂都有非零方差。两态在投影上的权重始终是一半，称序和为八分之三。因此式（96）的源确实由实际演化的仪器产生。

记录完整钟数 $Theta = A_53 - A_29$，不对整周取余。有 $0 < dot(Theta) = 24 g lt.eq 2 E_kappa$。所以它严格前进，且速率受到真实源约束。后面的历史合并即使保留两支相位和这只不回绕的钟也成立，无法归咎于时钟停摆或相位周期。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L243")[Direction.response] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L349")[Direction.step] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L617")[Direction.active] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L683")[Direction.run\_cost]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 53　空间封闭仍会有两条过去
#strong[反例 3　汇合与分叉。] 完整记录含半径、速度、加速度、密度、压强、三臂振幅、工作反射、两个态向量、两支相位和时钟。由式（94）至（101），内收与静止分支在 $t gt.eq 0$ 上每项记录都相同，而在 $t < 0$ 上半径不同。外扩与静止分支的整个过去相同，随后分开。

#graphic("control-fork.svg")[图 5　实线是内收分支，虚线是外扩分支，水平点线为静止分支。]

这是一组相同材料曲线、同样的场方程、零外接驱动、无空间边界的解。即使知道从汇合点起的#strong[全部未来]，也无法在这组解中选出唯一过去。

同一分支内，两个标记态的可辨性当然保持。这里比较的是两条自洽解的历史，二者的驱动在分开时由不同的几何决定，故定理 14 没有被违反。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L558")[Fork.merge] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L549")[Fork.split] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L586")[Fork.concrete] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L568")[Fork.no\_history]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 54　重新命名信息也无法排除分叉
#statement[#strong[定理 18　因果且能分辨的总分。] 设 $J \( A \, B \, t \)$ 是两解的某个总分，只要求以下两条性质。若两解截至该时刻的全部历史相同，得分为零。若两解当下记录不同，得分严格为正。则它不能在上述解类中对每一对历史严格守恒。]

#strong[证明。] 取静止和外扩两解。在零时刻总分为零，在任何正时刻总分大于零。证明没有限制信息如何分成称和序，也允许使用过去的各级导数和读数。

#strong[缺失的物理条件。] 令 $F \( a \) = - 3 V_0 a^2 P \( a \, 0 \)$，其中材料曲线取式（94）。有

#numberedeq("102")[$ F \( 1 + s^4 \) = 3 V_0 \( 1 + s^6 \) + 9 / 2 V_0 \( 1 + s^4 \) s^2 . $]

在静止点附近，力的增量与半径增量之比没有有限上界。压强不满足定理 17 的正则性。这个例子没有推翻带有良定物质方程的爱因斯坦初值唯一性 \[6\]。

若引入额外的内部记忆，必须说明它如何在共同过去中产生不同读数。直接给每条完整解一个事后编号会破坏第一条性质。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L577")[Fork.obstruction] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L718")[Fork.virtual\_force] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L725")[Fork.rough] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L984")[Fork.obstruction\_at\_rest]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 55　三条独立的空间周期
在基本胞坐标周期为一的平直三环面上，用固有时写

#numberedeq("103")[$ d s^2 = - d t^2 + sum_(i = 1)^3 a_i \( t \)^2 d x_i^2 \, #h(2em) h_i = dot(a)_i \/ a_i \, quad y_i = a_i^(- 1) . $]

记 $V = a_1 a_2 a_3$，$n = 1 \/ V$，$theta = sum_i h_i$。式（8）给出

#numberedeq("104")[$ J = "diag" \( h_2 h_3 \, h_3 h_1 \, h_1 h_2 \) \, #h(2em) Q = sum_(i < j) h_i h_j . $]

仪器的两条材料曲线由三个倒周期的仿射组合给出。在 $b gt.eq 0 \, g > 0$ 的区域内取

#numberedeq("105")[$ b = b_0 + sum_i B_i y_i \, #h(2em) g = g_0 + sum_i G_i y_i . $]

这里的 $G_i$ 是材料系数。预先标定时每次只动一个周期并复测两条接线读数，即可解出斜率。变化的几何由后面的耦合方程决定。

在第 41 节的制备下，选择一次初始称序读数，取与圆球相同的 $C_s$。式（84）给出实际源的预报 $M = b + C_s g$。它依赖三个尺度，标定假说 E 还把速率和剪切计入总量。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L34")[Rule.b] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L35")[Rule.g] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L221")[Periods.periods] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L163")[Periods.predict]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 56　从三次虚功得到压强和源功率
令 $A_i = B_i + C_s G_i$。在固定制备和另两条周期时，对一个周期施加小的相对伸长。由于倒周期的导数带负号，得到的第 $i$ 个主压强为

#numberedeq("106")[$ p_i = - a_i / V partial_(a_i) M = n y_i A_i . $]

这是一条对静止标定数据作偏导的关系。接下来让系统按自己的规律运动。因为初始收益固定了整个区间的系数，沿轨道求导无需另加标记变化项，

#numberedeq("107")[$ dot(y)_i = - h_i y_i \, #h(2em) dot(M) = - sum_i A_i h_i y_i = - V sum_i h_i p_i . $]

以 $rho = n M$ 记源密度。由体积导数 $dot(V) = theta V$ 可得

#numberedeq("108")[$ dot(rho) = - theta rho - sum_i h_i p_i . $]

这个连续性方程是从量子标记与虚功算出来的。没有把它当成输入。它同时是下一节约束传播证明的关键步骤。

若只量总体积，方向信息丢失。例如保持体积的一次相对拉伸和反向压缩，在两轴压强不等时仍有非零功。即使知道标记收益和体积变化率，也不能用一个平均压强普遍替换式（107）。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L88")[Rule.virtual] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L172")[Periods.derivative] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L227")[Periods.work]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 57　引力约束只需在一次初值上核对
取无外力输入的空间演化方程

#numberedeq("109")[$ dot(h)_i = - theta h_i + p_i + 1 / 2 \( rho - sum_j p_j \) . $]

只在一个事件要求 $Q = rho$。考虑约束误差 $D = Q - rho$。对式（104）求导并用式（109），

#numberedeq("110")[$ dot(Q) = sum_i \( theta - h_i \) dot(h)_i = - 2 theta Q + theta rho - sum_i h_i p_i . $]

与式（108）相减，得 $dot(D) = - 2 theta D$。故 $V^2 D$ 的导数为零。它在初始事件为零，体积始终为正，所以整个区间的法向约束成立。再将其代回空间演化方程，可逐分量核对正交标架中的爱因斯坦张量，

#numberedeq("111")[$ G_(hat(a) hat(b)) = "diag" \( n M \, p_1 \, p_2 \, p_3 \) . $]

#strong[可检验限制。] 若 $M > 0$，不能在此模型中让所有 $h_i$ 同时为零。这样的初值违反法向约束。前面的静止闭宇宙有正空间曲率。后文的静止平直环面含真空项。二者都不能从本节的无真空平直模型中直接代入。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L180")[Periods.physical] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L199")[Periods.pair] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L211")[Periods.einstein] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L296")[Periods.no\_rest]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 58　方向尺度与速率的联合关系
令 $w = \( h_2 h_3 \, h_3 h_1 \, h_1 h_2 \)$。由式（8），

#numberedeq("112")[$ v_J = 2 / 5 sum_(i < j) \( w_i - w_j \)^2 . $]

#statement[#strong[定理 19　三轴预报。] 沿第 57 节的耦合解，用一次标记实验确定 $C_s$，令 $M = b + C_s g$。则]

#numberedeq("113")[$ E_kappa = sqrt(\( kappa V + M \)^2 + V^2 v_J) - kappa V . $]

#strong[证明。] 收益守恒和标记条件给出前述源。约束传播给出 $Q = M \/ V > 0$。将式（112）和这个迹代入式（87）并对齐次胞积分，得到式（113）。平方整理还给出

#numberedeq("114")[$ \( E_kappa - M \) \( E_kappa + M + 2 kappa V \) = V^2 v_J . $]

总量至少和源一样大，等号当且仅当三个乘积相等。在正迹条件下，这还要求三个主速率相同。每个允许事件的总量为有限正数。

这一结果同时使用了标记、三条标尺及其方向速率。不能普遍删除最后一项，也不能只由标记读数预报未知的未来尺度。后者要解式（107）和式（109）的初值问题。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L254")[Periods.forecast] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L266")[Periods.shear] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L417")[Recorder.directional]]
]

#pagebreak()

#sheet(14.85pt,15.7pt,24.7pt)[
= 59　几何总量的变化率
保持标定参数不变，记 $D = sqrt(\( kappa + Q \)^2 + v_J)$。在本节解类中 $Q > 0$，故没有绝对值折点，也没有根号为零的事件。由式（87）求导得

#numberedeq("115")[$ dot(E)_kappa = theta E_kappa + V frac(2 \( kappa + Q \) dot(Q) + dot(v)_J, 2 D) . $]

令 $d_i = dot(h)_i$ 由式（109）给出。对 $\( i \, j \, k \)$ 循环取值，$dot(w)_i = d_j h_k + h_j d_k$。用式（110）及约束，

#numberedeq("116")[$ dot(Q) = - theta Q - sum_i h_i p_i \, quad dot(v)_J = 12 / 5 \( w dot.op dot(w) - Q dot(Q) \/ 3 \) . $]

这两式使右边只需一次标记、当前尺度和速率以及材料参数。它们消去了待测加速度。推导未令总功率为零。

若三个乘积相等，方向离散度和它在该点的导数都为零。代入得 $dot(E)_kappa = - V sum_i h_i p_i$，与源的功率一致。一般情况下，式（115）含有额外的方向项。接下来要确认确有耦合解使两种功率不同。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L227")[Periods.work] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L311")[Periods.power] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L278")[Periods.powered]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 60　这些三轴数据有真实的解吗
#statement[#strong[定理 20　局部存在及唯一性。] 初始倒周期为正，材料读数 $b \, g$ 为正，标记按式（78）制备且初始法向约束成立。则有开时间区间上的局部耦合解。两个解若使用相同材料、投影和同一时刻的完整初值，就在共同连通区间内相同。]

#strong[构造。] 除三条倒周期和三条主速率外，再引入两条从零开始的相位，令

#numberedeq("117")[$ dot(A)_29 = b \( y \) + 29 g \( y \) \, #h(2em) dot(A)_53 = b \( y \) + 53 g \( y \) . $]

取初始标记得到常数 $z$。用式（106）至（109）和式（117）组成八维一阶方程。其右边是这些变量的多项式，故在允许的开集上局部利普希茨。局部存在定理给出解，缩短区间可使所有正量保持为正。

按式（101）恢复两个向量。逐项微分得到量子方程，标记和源恰为构造所用的值。由第 57 节传播法向约束。这排除了先任意填写一张与动力学无关的数据表的做法。

反过来，任意合格解由称序和固定同一参数，故几何唯一，再由定理 14 得向量唯一。没有断言解能穿过零体积事件。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L482")[Launch.solve] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L568")[Data.step] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L625")[Data.match\_probe] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L388")[Periods.history]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 61　源与总量的功率确实可以不同
采用式（92）的三维标记。在时刻零取 $y = \( 1 \, 1 \, 1 \)$，$h = \( 1 \, 2 \, 3 \)$。在式（105）中设

#numberedeq("118")[$ b_0 = 9 \/ 10 \, quad g_0 = 1 \/ 25 \, quad B = \( 1 \, 2 \, 3 \) \, quad G_i = B_i \/ 100 . $]

读出 $I = 3 \/ 8$，从而 $b = 69 \/ 10 \, g = 1 \/ 10$ 且 $M = 11$。三条主压强依次为 $141 \/ 100 \, 141 \/ 50 \, 423 \/ 100$。由 $w = \( 6 \, 3 \, 2 \)$ 得 $Q = 11$ 和 $v_J = 52 \/ 5$。初始约束及正性要求全部满足，定理 20 给出经过该点的解。

#strong[反例 4　把源功率当总功率。] 在这个解上取 $kappa = 0$。代入式（107）、（113）、（115）和（116），

#numberedeq("119")[$ M = 11 \, #h(2em) E_0 = sqrt(657 \/ 5) \, $]

#numberedeq("120")[$ dot(M) = - 987 \/ 50 \, #h(2em) dot(E)_0 = - 61029 \/ \( 250 sqrt(657 \/ 5) \) . $]

源功率约为负十九点七四，几何总功率约为负二十一点三零。两者的差有可检验的大小和方向。它来自各方向乘积的变化，不能由增加一个固定能量零点消掉。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L681")[Launch.initial] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L689")[Launch.triaxial] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L724")[Launch.unequal]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 62　一个各向异性事件能标定什么
若 $v_J > 0$，式（114）给出 $E_kappa > M$。若另有一个独立的总量测值 $E$，可唯一反解本响应族中的参数

#numberedeq("121")[$ kappa = frac(V^2 v_J - \( E - M \) \( E + M \), 2 V \( E - M \)) . $]

#graphic("control-shear.svg")[图 6　左图为总量相对合源的超出百分比。右图实线为总量差，虚线为功率差。]

用第 61 节的同一初值，只改变 $kappa$，就能在不改变称序实验、几何和动力学的条件下得到不同的总量和功率。左图水平线代表方向离散度为零时的情形，不能用它反解参数。

若先按式（87）计算总量再代回式（121），只能验证代数相容。要完成绝对物理标定，仍需要独立的各向异性实验。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L771")[Periods.calibrator] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L791")[Periods.separate]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 63　从单胞扩展到连续标尺场
设 $L_t \( x \, v \)$ 是一直跟踪同一物质点与方向的固有长度，$N_t \( x \) > 0$ 是当地钟速。在时刻 $t$ 根据整张标尺场选取六个方向。微分时冻结这些方向的标签，取

#numberedeq("122")[$ r_j \( t \, x \) = frac(1, N_t \( x \)) frac(d, d s) log L_s \( x \, v_j \)\|_(s = t) . $]

要求所选长度为正且可微。还原 $H$ 后按式（8）计算 $J$。内禀曲率及体积测度由同一空间标尺场按固定规则确定。这里不假定空间紧致或渐近平直。

在每个物质点配置一对标记态。允许基准、谱线间距和数量密度依赖整张标尺场，记为 $b_t \( x \) \, g_t \( x \) \, n_t \( x \)$。令 $i \( x \)$ 为各点在同一参考时刻由合格记录仪读出的称序和，定义预报

#numberedeq("123")[$ m_t \( x \) = b_t \( x \) + \( 53 - 24 sqrt(1 - 2 i \( x \)) \) g_t \( x \) . $]

这是局部标记的场。由各点的传输与共同驱动得到式（123）。整套系统关闭外部端口也可能允许内部交换。若它使各点标记失效，不能直接使用本节结论。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L814")[Rulers.Survey] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L848")[Survey.signal] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L851")[Survey.source] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L444")[Recorder.identity]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 64　从实际信息到整个几何总量
设物质源密度为 $n_t$ 乘以仪器的合源，且满足法向约束。允许真空常数 $Lambda$。先预测迹，再使用测得的方向离散度，

#numberedeq("124")[$ q_t \( x \) = Lambda + gamma n_t \( x \) m_t \( x \) \, #h(2em) gamma = 8 pi G . $]

#numberedeq("125")[$ cal(E)_t \( i \) = integral frac(sqrt(\( kappa + \| q_t \| \)^2 + v_(J_t)) - kappa, gamma) thin d V_t . $]

#statement[#strong[定理 21　整场传递。] 若各点满足第 63 节的实验要求，实际初始记录给出 $cal(E)_t \( i \) = E_kappa \( t \)$。在连通开时间区间内，若每个物质点和每个方向长度的时间导数处处为零，则]

#numberedeq("126")[$ E_kappa \( s \) = cal(E)_s \( i \) = cal(E)_t \( i \) = E_kappa \( t \) . $]

#strong[证明。] 先用定理 12 及 14 保存初始收益，再用式（83）逐点识别合源，故式（124）给出真实的迹。式（125）随即等于式（87）。全部方向导数为零推出整张长度场相同，速率为零，故空间曲率、体积和材料参数都相同。对任意固定输入场，中间等式成立。两端等式才需要实际标记。

总量在扩展非负实数中取值。无穷与无穷相等不能充当有限能量守恒。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L448")[Recorder.all\_directions] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L453")[Recorder.fixed\_label] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L466")[Recorder.static]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 65　改变扫描顺序和空间极限
#strong[扫描。] 令扫描参数空间的测度经可测位置映射推到真实体积测度。计量器对常量区域给出常量乘体积，对互不相交的可测区域可加，并保持非负递增极限。则对可测的式（125）读数，不同扫描方案给同一总量。

证明先在互不相交的简单函数上使用前两条规则，再用第三条取极限。只扫描同一个点多次却不调整权重不满足覆盖条件。这里的独立性也没有消去切片、观察者或材料标定。

#strong[有限性。] 写 $A = \| q_t \|$ 并令

#numberedeq("127")[$ B = frac(v_(J_t), kappa + sqrt(v_(J_t))) \, #h(2em) B = 0 quad \( v_(J_t) = 0 \) . $]

由平方比较可得

#numberedeq("128")[$ \( A + B \) \/ 2 lt.eq gamma thin epsilon_kappa lt.eq A + B . $]

故当两项可测时，总量有限当且仅当两项分别可积。在 $kappa = 0$ 时方向项为离散度的平方根。正标定参数下，弱信号时约为离散度除以标定参数。

这是一条关于实际数据的判据。局部可恢复的充分条件约束无穷远的信号传递时间。它没有给出式（128）右边的空间衰减。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L908")[Survey.scan] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L917")[Survey.finite] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L892")[Survey.static]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 66　同样的量子标记与无穷总量
#strong[反例 5　无限静态圆柱。] 取式（57）的均匀管道，沿整个实轴延伸。用第 49 节的标记实验，取每个标准单元的体积为 $L = 3 V_0$，轴长 $L \/ \( 4 pi \)$。合源恰为 $L$，密度为一，钟速严格为正，称序和为 $3 \/ 8$。

让两个材料参数随轴向虚伸长同比例变化，并保持其对横向虚伸长不变。合源的轴向导数为 $L$，相应压强为负一。两个横向压强均为零，满足式（58）。

由于 $J = "diag" \( 1 \, 0 \, 0 \)$，迹为一且方向离散度为 $4 \/ 5$。在 $gamma = 1 \, Lambda = 0$ 下，每单位轴向长度贡献

#numberedeq("129")[$ 4 pi (sqrt(\( kappa + 1 \)^2 + 4 \/ 5) - kappa) > 0 . $]

对长度逐渐增加的区间积分即发散。任何满足第 65 节条件的扫描都取无穷值。

空间无穷远的光学距离为无穷。所有标尺都保持不变。这个例子同时允许正的局部活动和有限时间的历史恢复。即使排除了指数管道的信息外逃，能量收敛问题仍然存在。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L970")[Boundary.axial] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L977")[Boundary.active] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L1001")[Boundary.cylinder\_test]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 67　同样的量子标记与零总量
#strong[反例 6　真空抵消。] 取平直静止三环面，体积 $L$。用与上节相同的标记和读数。让两条材料参数在任一主方向作相对虚伸长时都同比例响应。三个压强都为负一。取 $gamma = 1 \, Lambda = - 1$。相应场方程为

#numberedeq("130")[$ rho + Lambda = 0 \, #h(2em) p_i - Lambda = 0 . $]

所以零爱因斯坦张量与正的非真空源相容。三个主速率都为零。由于 $J = 0$，式（87）的密度逐点为零，积分结果为零。这里仍有 $I = 3 \/ 8$、严格前进的钟和不同的两支相位速率。

#strong[三个结果。] 同一标记可以伴随有限正的圆三球总量、发散的非紧圆柱总量或零环面总量。几何和材料响应分别给定，并在每个例子中核对场方程。这排除了仅凭一个信息标量就决定物理总量大小和严格正性的推断。

零例依赖真空项与能量约定。若决定单独计量非真空源，它在这里为正。这样的约定改变了待测物理量，也需要重新说明如何处理方向剪切和引力真空场。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L958")[Boundary.fraction] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L1026")[Boundary.torus\_test] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L683")[Direction.run\_cost]]
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 68　几何读数本身为算符时
前面的自洽几何算例把期望源代入经典场方程。还有一条可分别验证的测量定理。若六个定向读数为自伴算符 $X_j$，迹读数为 $Q$，取正平方根和体积振幅 $D$，定义

#numberedeq("131")[$ R = sqrt(kappa^2 upright(bold(1)) + 1 / 6 sum_j X_j^2 + 2 kappa \| Q \|) \, quad \| Q \| = sqrt(Q^2) \, $]

#numberedeq("132")[$ e = omega #h(-1em) (D^(*) \( R - kappa upright(bold(1)) \) D) \/ gamma . $]

要求六向标定和体积权重满足主文的算符实验。先求谱平方根再取期望，保留关联和乘法次序。直接把期望代入经典根式会改变测量量。

#strong[读出。] 取一对可区分制备，在满足式（30）的闭口链中传送。用守恒的正收益和逆读出合成式（132）的自伴评分。偏置反演可消去访问时任意选定的四臂合源。两场合格扫描分别恢复对应几何总量。当标尺场规定的算符数据冻结时，两次结果一致。

这个定理包括非交换测量与体积加权。它没有推导量子引力的动力学方程。对场的量子涨落、正则化应力和反作用，仍需要更完整的理论 \[7,8\]。

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L741")[Observer.survey] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L655")[Line.decode] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L371")[Windows.history]]
]

#pagebreak()

#sheet(14.85pt,15.7pt,24.7pt)[
= 69　哪些条件能够分别检验
#strong[端口与响应。] 关闭偏置可通过改变外接线作对照。联合响应还要求核对平方项、相消时的时钟待机项及干涉项。量子钟的测量代价和关系时间有各自的物理背景 \[9,10\]。本模型的待机系数必须独立测定。钟振幅在联合代数中是算符，记录时戳依然是经典参数。

#strong[传播。] 通过在外侧插入可控操作、比较内侧评分，测试是否出现跨切口的非对易作用。这个模型只要求在发生可检出作用时存在因果路径。有限传播速度的格点估计和热力学极限有更一般的研究 \[11,12\]。不能把近邻串行判据当作所有局域量子场的传播定理。

#strong[全局条件。] 初始面能否控制所有来路涉及光学度规和边界条件 \[13,14\]。零净通量没有说明信息能否抵达或离开无穷远。闭球反例则表明，即使去掉空间端，材料响应的正则性仍然重要。

#strong[能量。] 定标和观测者约定要单独记录。总量能否由另一个独立的功实验复现，是把式（87）赋予物理意义的关键。可复现的代数关系不能替代这种实验。
]

#pagebreak()

#sheet(14.85pt,15.7pt,24.7pt)[
= 70　适用域与反证条件
#strong[局部。] 定理 2 估计的是由两次接线试验确定的相位差。它不是任意无界量子发生元的范数界。量子速度极限通常采用其他可观测量和假设 \[15\]。无界情形的定理 14 只比较给定的强解。

#strong[反馈。] 对给定几何，标记对使用共同驱动。反过来，四臂读数在两态上给出相同的正常源。我们显式核对了指定标记族的自洽性。任意纠缠态之上的非线性闭合还需要操作一致性与无信号检验 \[16\]。

#strong[守恒。] 必须指明记录代数、制备集合和时间域。若在同一标定和满足所有条件的协议上，两个时刻的称序和有可重复的差异，定理要求至少一个物理输入或测量模型失效。若只有一个输入被不同粗粒化处理，也会破坏比较。

#strong[普遍性。] 下列三种缺口彼此独立。反例 1 涉及速率，反例 2 和 3 分别涉及空间端与解的唯一性，反例 4 至 6 涉及总量解释、收敛及严格正性。禁止预设时间平移或能量守恒并不能自动补上这些条件。
]

#pagebreak()

#sheet(14.85pt,15.7pt,24.7pt)[
= 71　形式证明怎样连接物理步骤
#strong[从隔离到历史。] #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L161")[隔离定义]只包含来路覆盖与零偏置。#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L308")[局部界]从实际钟导数、因果路径投影、有限切口和联合态的平方不等式得到。#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L332")[可恢复性]另外使用逆门多项式与固定空间截断内的时间极限。两条证明共享局部估计，后者没有把待证的全程逆当成前提。

#strong[从历史到源。] #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L368")[实际记录仪]先得到无损传输。#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L547")[实验收益]使用共同驱动的内积定理和纯态的最优平方风险。#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L229")[标记保持]由投影在定义域上的对易性推出。#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L492")[双向读数定理]单独核对信息与归一化源。

#strong[从源到能量。] #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L402")[圆球预报]和#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L417")[三轴预报]分别连接法向约束、仪器曲线与几何总量。#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L466")[全静态定理]包含#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L453")[固定输入的几何恒等式]，以及由实际读数确定正确输入的另一步。

#strong[反例。] #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L722")[逐时应力]检验发生元和所有格子。#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L749")[极限丢失]再检验部分脉冲极限。#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L577")[历史分叉]在另一组闭合解上检验因果评分的逻辑限制。
]

#pagebreak()

#sheet(14.85pt,15.7pt,24.7pt)[
= 72　内核重放结果
新增十三个 Lean 模块包含 #strong[595 个具名定理]。前六个模块按顺序有 46、53、34、37、60、74 个，随后七个有 64、62、16、25、41、65、18 个。#link("https://github.com/beiyu252/papers/blob/daf4512e1ce9376d48e16d7795d8c803e8b41108/symmetry-order/verification/CONTROL.proofs.md")[证明索引]逐项给出源文件、行号和公理报告。模块名与 Lean 命名空间不必相同。

#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/check_control.py")[核验程序]先运行独立的有限算例，再将此前三个补论模块与新增十三个模块编译到临时目录。所有警告按错误处理。分别收集每个具名定理的传递公理，拒绝未列入许可集合的公理。

#link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ControlAudit.lean")[重放程序]把本地编译文件作为数据读取，在只预装上游依赖的环境中交给内核。合并覆盖 #strong[773 个项目模块、18,533 个声明、12,781 个定理常量]。其中包括辅助声明。与上游同名且相同的一条定理用新名称重放。三个传递公理为选择公理、商类型的相容性和命题外延性。

#link("https://github.com/beiyu252/papers/blob/daf4512e1ce9376d48e16d7795d8c803e8b41108/symmetry-order/verification/CONTROL.txt")[运行记录]给出完整报告。具名定理数和内核常量数口径不同，不能相加。内核检验形式命题，未给现实世界是否遵循假说 A 至 E 作实验认证。
]

#pagebreak()

#sheet(14.85pt,15.7pt,24.7pt)[
= 73　怎样检查循环论证与反例
#strong[依赖图。] 从内核项的类型和证明体提取依赖，穿过自动生成的辅助声明。核查 105 个根结论、3,855 条内部可达关系和 54 条通向既有成果的关系。对 35 项关键结果另逐条指定 121 条必经依赖。同时核查 39 组共 1,630 项排除关系。此前三个补论的依赖条件也逐一重检。

用测试副本改动归属、加入额外公理、破坏六条证明链或插入八条禁用依赖。共 16 个故障都被相应检查拒绝。图的核查能发现漏接定理和指定的依赖倒置。它不能自动判断一条物理公设是否只是结论的换名。第 71 节为此单列定义与假说。

#strong[独立计算。] #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/control_cases.py")[精确算例]用有理数和符号矩阵做 96 组共 6,282 项标量或矩阵元核对。另有 16 组共 105 项修改后的预言被区分，包括漏计时钟、忽略干涉、删去方向项、跳过光程以及两条管道共用终点。

有限算例用于核对常数、符号和图示。关于全部时刻、无限维和无穷空间的结论由相应的解析证明与 Lean 命题承担。
]

#pagebreak()

#sheet(14.3pt,14.5pt,23.5pt)[
= 74　复现与读图
从仓库的验证目录开始。使用 Lean 4.24.0 和项目锁定的数学库。首次运行需安装 Python 依赖并构建主文的库。以下命令在该目录执行。

#commands[
```sh
python -m pip install -r requirements.txt
cd formal
lake exe cache get
lake build SymmetryOrder
cd ..
python check_control.py --lean
```
]

#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/README.md")[验证说明]给出构建环境和分层检查。去掉最后一个命令的 Lean 选项只进行有限算例与源码清单核对，不能替代编译和重放。运行记录的末行应报告全套验证成功。

#commands[
```sh
python control_plot.py --check
node check_control.mjs
python check_control_editions.py --pdf
```
]

#link("https://github.com/beiyu252/papers/blob/daf4512e1ce9376d48e16d7795d8c803e8b41108/symmetry-order/verification/control_plot.py")[绘图程序]从公式生成六幅图。#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/control.html")[交互实验]下载后可离线打开，改变时钟、标记和标定参数。#link("https://github.com/beiyu252/papers/blob/daf4512e1ce9376d48e16d7795d8c803e8b41108/symmetry-order/verification/check_control.mjs")[网页测试]核对交互公式，#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/check_control_editions.py")[版本检查]核对中英文公式、源链接、插图和已发布文件。最后一项还需安装 PyMuPDF。

复现一个反例时，应连同它满足和未满足的假设一起核对。特别要区分式（71）的左极限与普通有限时刻的演化。
]

#pagebreak()

#sheet(14.85pt,15.7pt,24.7pt)[
= 75　回到最初的三个问题
#strong[称与序能否用同一种物理量表示？] 在同一预测实验中，可以。两者都用最小均方风险的改善计量。四臂测量改变各自的份额。是否守恒取决于完整动力学对可用评分的作用。它们没有给任意物体指定脱离制备、观测和尺度的唯一信息值。

#strong[物理隔离能否给出局部界和历史可辨？] 定理 12 在指定的响应、传播和径向初始面覆盖下给出肯定答案。定理 10 还给出整类串行协议的精确空间判据。仅关闭偏置不足。对包含几何的历史，即使空间封闭，也需物质方程有足够唯一性。定理 18 给出严格障碍。

#strong[称序和如何预报能量？] 式（83）将经过标记的收益转成源。式（89）、（113）和（125）分别给出闭合圆球、三轴环面和标尺场的总量关系。静态时有式（126）。方向功率还要用到虚功和空间方程。过程没有预设时间平移对称性或能量守恒。

守恒本身无法挑出唯一的能量响应，无法保证空间可积，也不能排除零值。给出的定理有明确的物理前提和可复查的失败条件。
]

#pagebreak()

#sheet(14.75pt,14.9pt,27pt,refs:true)[
= 参考文献　几何与能量
第 30 节用到乘积时空，第 39 节使用均方估计。后两篇讨论不同引力能量构造的边界和参考选择。式（87）是本文提出的测量约定。

#strong[\[1\]] B. Bertotti. Uniform Electromagnetic Field in the Theory of General Relativity. #emph[Physical Review] #strong[116], 1331--1333 (1959). #link("https://doi.org/10.1103/physrev.116.1331")[DOI]

#strong[\[2\]] S. Personick. Application of quantum estimation theory to analog communication over quantum channels. #emph[IEEE Transactions on Information Theory] #strong[17], 240--246 (1971). #link("https://doi.org/10.1109/tit.1971.1054643")[DOI]

#strong[\[3\]] László B. Szabados. Quasi-Local Energy-Momentum and Angular Momentum in General Relativity. #emph[Living Reviews in Relativity] #strong[12], 4 (2009). #link("https://doi.org/10.12942/lrr-2009-4")[DOI]

#strong[\[4\]] J. David Brown, James W. York. Quasilocal energy and conserved charges derived from the gravitational action. #emph[Physical Review D] #strong[47], 1407--1419 (1993). #link("https://doi.org/10.1103/physrevd.47.1407")[DOI]
]

#pagebreak()

#sheet(14.75pt,14.9pt,27pt,refs:true)[
= 参考文献　初值与引力反作用
前两篇分别说明低正则性的风险和引力初值问题的背景。后两篇讨论随机引力及弯曲时空量子场。本文对量子源的检验限于指定的期望应力与算符读数。

#strong[\[5\]] John D. Norton. The Dome: An Unexpectedly Simple Failure of Determinism. #emph[Philosophy of Science] #strong[75], 786--798 (2008). #link("https://doi.org/10.1086/594524")[DOI]

#strong[\[6\]] Yvonne Choquet-Bruhat, Robert Geroch. Global aspects of the Cauchy problem in general relativity. #emph[Communications in Mathematical Physics] #strong[14], 329--335 (1969). #link("https://doi.org/10.1007/bf01645389")[DOI]

#strong[\[7\]] Bei Lok Hu, Enric Verdaguer. Stochastic Gravity: Theory and Applications. #emph[Living Reviews in Relativity] #strong[11], 3 (2008). #link("https://doi.org/10.12942/lrr-2008-3")[DOI]

#strong[\[8\]] Stefan Hollands, Robert M. Wald. Quantum fields in curved spacetime. #emph[Physics Reports] #strong[574], 1--35 (2015). #link("https://doi.org/10.1016/j.physrep.2015.02.001")[DOI]
]

#pagebreak()

#sheet(14.75pt,14.9pt,27pt,refs:true)[
= 参考文献　时钟与信息传播
时钟的物理代价和传播时间是两项不同的测量。这里的切口估计针对串行反射门，包括方向相反的读出。第 26 节的充要条件只对本文指定的协议成立。

#strong[\[9\]] H. Salecker, E. P. Wigner. Quantum Limitations of the Measurement of Space-Time Distances. #emph[Physical Review] #strong[109], 571--577 (1958). #link("https://doi.org/10.1103/physrev.109.571")[DOI]

#strong[\[10\]] Don N. Page, William K. Wootters. Evolution without evolution: Dynamics described by stationary observables. #emph[Physical Review D] #strong[27], 2885--2892 (1983). #link("https://doi.org/10.1103/physrevd.27.2885")[DOI]

#strong[\[11\]] Elliott H. Lieb, Derek W. Robinson. The finite group velocity of quantum spin systems. #emph[Communications in Mathematical Physics] #strong[28], 251--257 (1972). #link("https://doi.org/10.1007/bf01645779")[DOI]

#strong[\[12\]] Bruno Nachtergaele, Anna Vershynina, Valentin Zagrebnov. Lieb-Robinson bounds and existence of the thermodynamic limit for a class of irreversible quantum dynamics. #emph[Entropy and the Quantum II, Contemporary Mathematics] #strong[552], 161--175 (2011). #link("https://doi.org/10.1090/conm/552/10916")[DOI]
]

#pagebreak()

#sheet(14.75pt,14.9pt,27pt,refs:true)[
= 参考文献　因果性与速度界
以下文献分别讨论静态时空的几何、非整体双曲情形的演化选择、量子速度界和无信号条件。它们给出相关问题的背景。本文的隔离条件、响应律和反例由正文直接规定或推导。

#strong[\[13\]] Miguel Sánchez. On the geometry of static spacetimes. #emph[Nonlinear Analysis: Theory, Methods & Applications] #strong[63], e455--e463 (2005). #link("https://doi.org/10.1016/j.na.2004.09.009")[DOI]

#strong[\[14\]] Akihiro Ishibashi, Robert M Wald. Dynamics in non-globally-hyperbolic static spacetimes: II. General analysis of prescriptions for dynamics. #emph[Classical and Quantum Gravity] #strong[20], 3815--3826 (2003). #link("https://doi.org/10.1088/0264-9381/20/16/318")[DOI]

#strong[\[15\]] Sebastian Deffner, Steve Campbell. Quantum speed limits: from Heisenberg's uncertainty principle to optimal quantum control. #emph[Journal of Physics A: Mathematical and Theoretical] #strong[50], 453001 (2017). #link("https://doi.org/10.1088/1751-8121/aa86c6")[DOI]

#strong[\[16\]] Christoph Simon, Vladimír Bužek, Nicolas Gisin. No-Signaling Condition and Quantum Dynamics. #emph[Physical Review Letters] #strong[87], 170405 (2001). #link("https://doi.org/10.1103/physrevlett.87.170405")[DOI]
]
