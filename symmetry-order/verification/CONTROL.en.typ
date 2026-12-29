// Clocks, gravity and symmetry-order conservation v5.4. Typst 0.15.2 with the six control-*.svg figures.
#let zh = false
#set document(title: "Clocks, gravity and symmetry–order conservation", keywords: ("Quantum measurement","Gravity","Information","Lean","称序守恒"), date: none)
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



#sheet(13.4pt,11.3pt,18.5pt)[
#show heading.where(level:1):it=>head(it.body)
= Clocks, gravity and symmetry--order conservation
#deck[How strong is a local interaction and how far can a record travel?]

#version[Preprint · Supplement to version 5.4 · 29 December 2026]

Two quantum preparations remain perfectly distinguishable after every finite sequence of exchanges. As the exchanges move outwards, can the record traverse the whole chain in finite time on a reference clock? We let the apparatus, controller and clock source the geometry together. In an explicit construction the same operator drives the exchange.

Consider the calibrated serial chain with fixed optical positions. Write $W_i$ for the product of the source and clock bounds at link $i$, and $d_i$ for its optical length. In our normalization the necessary and sufficient condition for every compatible protocol to preserve distinguishability in finite time is

#identity[$ sum_i W_i^(- 1) = oo quad or quad sum_i d_i = oo . $]

A quantum marker also converts the sum of two independently optimized gains into a measured source. On a closed round space and a triaxial torus this gives a scale law for a calibrated total including gravity. Dynamics may depend on time.

#strong[Scope.] A closed control port alone is insufficient. Even in a closed universe a force of low regularity allows two histories to merge. The quantifier over protocols refers to a specified class. An assertion about all quantum gravitational systems remains unsupported.

#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/paper.en.md")[Main paper] · #link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/CHANNEL.en.md")[Previous supplement] · #link("https://github.com/beiyu252/papers/blob/daf4512e1ce9376d48e16d7795d8c803e8b41108/symmetry-order/verification/CONTROL.proofs.md")[Proof index] · #link("https://github.com/beiyu252/papers/blob/daf4512e1ce9376d48e16d7795d8c803e8b41108/symmetry-order/verification/CONTROL.txt")[Run log]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 1　Which history is being conserved?
Fix a pair of preparations and the available observables. Three questions enter the argument.

#strong[Preparations.] Can two initially distinct inputs merge under a common joint evolution? We allow all self-adjoint scores in the specified algebra. Two inputs are indistinguishable in this experiment if their expectations agree for every score.

#strong[Solutions.] When the quantum state also determines geometry, can two pasts of the same equations reach the same full instantaneous state? This requires a uniqueness result in addition to the comparison at fixed driving. A restriction to geometry raises a further question of observability.

#strong[Energy.] Can equality of a dimensionless gain determine an energy in physical units? We specify the source calibration, the geometric reading and the integral separately. Each admits an independent check.

Throughout, “static” means that the proper length of every direction at fixed material labels is constant. The rulers leave clock rates free. They imply no time-translation symmetry. We take $c = ℏ = 1$ and signature $\( - \, + \, + \, + \)$. Many examples use $8 pi G = 1$.

#strong[Reading guide.] The first part goes from local interactions to spatial limits. The second goes from a readable marker to closed universes and directional power. The final sections list experimental inputs, verification procedures and unresolved physical issues.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L112")[Run.history] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L558")[Fork.merge] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L466")[Recorder.static]]
]

#pagebreak()

#sheet(13.25pt,11pt,18pt)[
= 2　Two independently optimized gains
Use a unital complex $C^(*)$ algebra containing the system, apparatus, controller, clock and readable geometry. Preparations $rho \, sigma$ with equal priors carry labels plus and minus one. A score $x$ is self-adjoint. Put

#numberedeq("1")[$ L \( x \) = 1 / 2 \( rho \( x \) - sigma \( x \) \) \, quad C \( x \) = 1 / 2 \( rho \( x^2 \) + sigma \( x^2 \) \) . $]

The squared risk is $1 - 2 L \( x \) + C \( x \)$. Let $I$ be half the largest reduction relative to always guessing zero. It is dimensionless and refers to specified preparations and measurements.

#numberedeq("2")[$ I = sup_x { L \( x \) - C \( x \) \/ 2 } \, #h(2em) 0 lt.eq I lt.eq 1 \/ 2 . $]

Give a second channel a measured cost $D gt.eq 0$. Both scores enter the same objective

#numberedeq("3")[$ F \( x \, y \) = L \( x \) - 1 / 2 \[ C \( x \) + D C \( y \) \] . $]

The common direction $\( x \, x \)$ and the difference direction $\( D z \, - z \)$ are orthogonal in the cost form. After quotienting the null space, reflection about the common direction fixes the first and reverses the second. The two gains measure predictive content in these invariant and sign-changing components.

#numberedeq("4")[$ S = sup_x F \( x \, x \) \, #h(2em) O = sup_z F \( D z \, - z \) . $]

The experiment uses repeated preparations for incompatible settings. An object alone, without a test, has no unique symmetry score under (4).

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L221")[Bench.gains]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 3　One decomposition, two times
#statement[#strong[Proposition 1. Single-event decomposition.] The two optimizations in (3) share one scale factor.]

#numberedeq("5")[$ S = frac(I, 1 + D) \, #h(2em) O = frac(D I, 1 + D) \, #h(2em) S + O = I . $]

#strong[Proof.] Set $Q \( x \) = L \( x \) - C \( x \) \/ 2$. Quadratic homogeneity gives

#numberedeq("6")[$ F \( z \, z \) = frac(Q \( \( 1 + D \) z \), 1 + D) \, #h(2em) F \( D z \, - z \) = D F \( z \, z \) . $]

Rescaling is onto. Taking the suprema separately proves the claim even without an optimizer. At $D = 0$ the second gain vanishes. Neither gain is defined by subtracting its companion from a stipulated constant.

Let a readout pull a final score $x$ back to an initial score $Phi x$, preserving the unit, products and adjoints. If this map is onto, every initial score and its square can be realized at the end. Equation (2) gives

#numberedeq("7")[$ I \( rho compose Phi \, sigma compose Phi \) = I \( rho \, sigma \) . $]

Only now does (5) yield a conservation law between times. An isometry can have a small range. We shall derive surjectivity from the dynamics of finite contacts or calculate a missing score.

#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/CHANNEL.en.md")[Short-step definitions and proofs] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/check_control.py")[Current verification]

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L221")[Bench.gains] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L371")[Windows.history]]
]

#pagebreak()

#sheet(13.2pt,11.4pt,18.9pt)[
= 4　Rulers and sources determine the cost
Fix material labels and their orthogonal normal. Let $H$ give directional logarithmic strain rates per unit normal proper time. Write $cal(C)$ for the spatial dual of the sectional curvature operator. Put

#numberedeq("8")[$ J = cal(C) + "cof" H \, #h(2em) Q = "tr" J \, #h(2em) v_J = 6 / 5 norm(J - Q upright(bold(1)) \/ 3)_F^2 . $]

The cofactor retains products of rates. Six independent directional lengths and derivatives recover the symmetric $H$. Curvature also uses spatial variations of nearby rulers. For a homogeneous cell of volume $V$ the normal constraint requires a non-vacuum source

#numberedeq("9")[$ M = V \( Q - Lambda \) \/ gamma \, #h(2em) gamma = 8 pi G > 0 . $]

Use a geometric reading $X$, a selected instrument reading $T$ and a reference state $omega$. The cost is

#numberedeq("10")[$ D_T \( alpha \, ell \) = omega \[ \( X + alpha upright(bold(1)) + ell T \)^2 \] + R . $]

Scale each reading by a fixed laboratory unit. For classical geometry we can take $X = Q upright(bold(1))$ and $R = v_J$. With operators we allow correlations of geometry with source. The nonnegative residual $R$ is common to the settings. For example, with $cal(C) = 0$ and principal rates $\( h \, - h \, 0 \)$, volume has zero rate but $J$ has eigenvalues $\( 0 \, 0 \, - h^2 \)$. A volume comparison misses this signal. This is a kinematic comparison. Equation (9) separately tests for an admissible source.

Varying $T$ leaves the physical source in place. Equation (9) tests one constraint. Stress and momentum require separate checks.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L272")[CellData.mass] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L198")[Bench.channel] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L221")[Bench.gains]]
]

#pagebreak()

#sheet(13.55pt,11.5pt,19.3pt)[
= 5　Restoring the controller and clock to the source
#strong[Physical hypothesis A. Joint response.] Let $d \, c \, k$ be apparatus, controller and clock amplitudes in one possibly noncommutative algebra. A reflection $B = B^(*) = B^(- 1)$ selects the working port. Write $\[ a \] = a^(*) a$ and ${ a \, b }_(+) = a^(*) b + b^(*) a$ for squares and interference. Four self-adjoint arms at the same gain calibration are

#numberedeq("11")[$ T_d = \[ d \] \, quad T_c = \[ c \] \, quad T_k = \( 1 + u \)^2 \[ k \] \, quad T_b = { c \, B k }_(+) . $]

The parameter $u > 0$ prices the clock even under cancellation of the control signal. We require the normal wiring of the same cell to obey

#numberedeq("12")[$ M = omega \( T_d + T_c + T_k + T_b \) = omega \( \[ d \] + \[ c + B k \] + u \( u + 2 \) \[ k \] \) . $]

The reading $T$ in (10) may be any real combination of the four arms. Individual arms and interference are accessible. Equation (12) permits destructive interference and entanglement without a product state assumption.

For $c = - B k$ the combined working amplitude vanishes. The clock and controller leave $u \( u + 2 \) omega \( \[ k \] \)$, so even a quiet port can change the geometry. Any support stresses or standby supplies must enter the measured system and (12) must be retested.

Two independent checks are available. Calibrate the arms on repeated preparations, then compare with the geometry in (9). Failure to fit a common $u$ across wiring tests refutes this hypothesis for the apparatus. Neither gravitational field equations nor port closure specify (11).

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L89")[Source.arms] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L114")[Source.contact] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L104")[Source.expand]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 6　Resolving the arms with symmetry readings
Repeat one reference experiment with $I = i > 0$ and measure the symmetric gain at each setting. Put $D \( a \, l \) = i \/ S \( a \, l \) - 1$. By (5) this equals (10). The combinations below remove a common offset.

#numberedeq("13")[$ m \( T \) = 1 / 8 sum_(a \, l = plus.minus 1) a l D \( a \, l \) = omega \( T \) . $]

#numberedeq("14")[$ n \( T \) = 1 / 2 \[ D \( 0 \, 1 \) + D \( 0 \, - 1 \) \] - D \( 0 \, 0 \) = omega \( T^2 \) . $]

#strong[Proof.] Expand the square. Only the contribution of $2 a l omega \( T \)$ survives the signed sum. Only the contribution of $l^2 omega \( T^2 \)$ survives the second combination. Polarization for self-adjoint arms $Y \, Z$ gives

#numberedeq("15")[$ n \( Y + Z \) - n \( Y \) - n \( Z \) = omega \( Y Z + Z Y \) . $]

Subtract $m \( Y \) m \( Z \)$ from half of (15) for the real symmetric covariance. This misses antisymmetric correlations. For two Pauli directions with $Y^2 = Z^2 = upright(bold(1))$ and $Y Z = - Z Y$, the combined second moment is two and the covariance can still be negative. Elimination can fail if the knobs also change the reference state or residual cost.

The positive gain of the reference experiment is distinct from the gain under study, which can vanish. The same preparations can serve both roles once their gain is known to be positive.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L231")[Bench.decode] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L235")[Bench.first] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L240")[Bench.second] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L245")[Bench.covariance]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 7　Wiring tests and a single contact
#strong[Physical hypothesis B. Phase response.] Replace the working reflection by the positive and negative units on the same reference preparation. Write $p$ for an external bias. Two readings give the phase rates on the working branches

#numberedeq("16")[$ E_plus.minus = omega \( \[ d \] + \[ c plus.minus k \] + u \( u + 2 \) \[ k \] \) minus.plus p . $]

This specifies dynamics without a size estimate. Write $macron(E) = \( E_(+) + E_(-) \) \/ 2$. The splitting and proper duration $h$ set the relative rotation.

#numberedeq("17")[$ f = \( E_(-) - E_(+) \) \/ 2 = - omega \( { c \, k }_(+) \) + p . $]

#numberedeq("18")[$ U = sum_(epsilon.alt = plus.minus 1) e^(- i h E_epsilon.alt) frac(upright(bold(1)) + epsilon.alt B, 2) = e^(- i h macron(E)) \( cos \( f h \) upright(bold(1)) + i sin \( f h \) B \) . $]

#strong[Test.] Difference two readings from (13) to predict the sign and angle, then check by interferometry. Expanding the two orthogonal projections gives (18). In $U^(*) x U$ the common phase cancels exactly. Our interaction strength $\| f \|$ is independent of this phase convention.

For general amplitudes, the generator of this wiring experiment may differ from the source operator in (12). We verify coincidence separately in explicit static tubes and closed universes.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L254")[Bench.read\_source] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L359")[Contact.reduction] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L369")[Contact.read\_pulse]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 8　Strength after closing the bias port
#statement[#strong[Theorem 2. Local interaction bound.] Assume the two response laws, zero external bias and $u > 0$. Then]

#numberedeq("19")[$ omega \( \[ d \] \) + u \| f \| lt.eq M \, #h(2em) \| f \| h lt.eq M h \/ u . $]

#strong[Proof.] Set $t = 1 + u$ and $A = omega \( \[ c \] \) + t^2 omega \( \[ k \] \)$. Apply the positive state to $\[ c plus.minus t k \]$ and take the more restrictive sign. Repeat with clock amplitude $B k$, which has the same square. This gives two independent restrictions

#numberedeq("20")[$ t \| omega \( { c \, k }_(+) \) \| lt.eq A \, #h(2em) t \| omega \( { c \, B k }_(+) \) \| lt.eq A . $]

By (12) and the second restriction,

#numberedeq("21")[$ M - omega \( \[ d \] \) gt.eq \( 1 - 1 \/ t \) A gt.eq u \| f \| . $]

The last step uses the first restriction and $p = 0$. Multiply by the nonnegative duration. The proof uses positivity on the joint algebra and permits noncommuting arms. Equation (19) also proves nonnegativity of this class of non-vacuum sources.

With the port open, only the rate after bias subtraction is controlled. Omitting an external controller can invalidate the bound. No assumption has been made about conservation of laboratory energy, power or time symmetry.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L52")[mix\_bound] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L121")[Source.reserve] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L306")[Contact.local\_bound] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L316")[Contact.advance]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 9　Can we drop the clock cost?
#strong[Sharpness.] Take real scalar amplitudes, $B = upright(bold(1))$ and $c = - \( 1 + u \) k$. Direct substitution gives

#numberedeq("22")[$ f = 2 \( 1 + u \) k^2 \, #h(2em) M = d^2 + u \| f \| . $]

The coefficient in (19) cannot increase on these data. This reflection is degenerate. Its wiring trials have meaning, but this example alone cannot show saturation of observable motion.

#strong[Counterexample 1. Actual exchange.] Remove the standby cost by taking $u = 0$. Let $B$ exchange two orthogonal basis vectors. Use a reference state in its positive eigenspace and set $d = 1 \, c = - k$. The working wiring cancels and the port stays closed. Then

#numberedeq("23")[$ M = 1 \, #h(2em) f = 2 k^2 \, #h(2em) h = pi \/ \( 2 f \) . $]

Take $k > 0$ arbitrarily large. Equation (18) performs the exchange up to phase. It takes $upright(bold(1)) - 2 P_1$ to $upright(bold(1)) - 2 P_0$ for basis projections $P_j$. These unit-norm scores are two apart while the duration tends to zero. The source in the normal constraint is fixed.

No finite rate bound depending only on cell mass covers this family. This test specifies local wiring and a cell constraint. The full stress tensor remains unspecified here. Stronger spatial counterexamples follow.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L173")[Source.sharp] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L183")[Source.cancellation] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L471")[Rail.unbounded]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 10　Parallel arrays on a compact range
Many links can operate at once. Each row uses one proper time interval with commuting reflections. Between rows, reflections at least two places apart commute. Probes commuting with all reflections beyond some position are dense in the algebra. Rows follow time stamps of total duration at most $T$.

#statement[#strong[Theorem 3. Compact range.] Suppose all values of (9) come from a continuous function on one compact set, each port is closed and $u > 0$. Forward and inverse readouts have mutually inverse pointwise norm limits. The sum of gains is preserved for all preparations.]

#strong[Proof.] Choose a positive upper bound $W$ by compactness. By (19) take $nu = W \/ u$. At fixed spatial cutoff the variation in each row is bounded by its finite gate count times $2 nu$, the row duration and the probe norm. Time stamps converge, so the temporal tail vanishes.

For a probe $x$ commuting beyond $j$, cut at $j + k$. The row propagation estimate of the previous supplement bounds both errors for any $0 < r < 1$ by

#numberedeq("24")[$ 2 norm(x) exp \( 2 nu T \/ r \) thin r^k \/ \( 1 - r \) . $]

Remove the cutoff and use density. The argument needs a compact domain of continuous readings. Compact spatial topology alone permits a drive diverging in time.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L500")[ArrayLab.finite\_field] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L448")[chronological] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L549")[ArrayLab.outer] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L561")[ArrayLab.compact]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 11　Serial links admit unbounded profiles
Allow one active link at a time. Number positions from zero. Contact $i$ has address $n_i$ with arbitrary revisits and ordering. Retain distant commutation and density. For now use a common proper clock. A positive sequence $W_n$ bounds sources site by site.

#numberedeq("25")[$ M_i lt.eq W_(n_i) \, #h(2em) sum_(i < m) h_i lt.eq T quad \( m in bb(N) \) . $]

Write $G_i x = U_i^(*) x U_i$ and $F_m = G_0 dots.h.c G_(m - 1)$. The state meets the first gate first, so the final score pulls back in reverse order. Phase cancellation and $\| sin y \| lt.eq \| y \|$ give

#numberedeq("26")[$ norm(G_i x - x) lt.eq 2 \| f_i \| h_i norm(x) . $]

Collect the total action at each address as $a_n \( m \)$. For every finite set of positions $E$,

#numberedeq("27")[$ a_n \( m \) = 2 sum_(i < m \, med n_i = n) \| f_i \| h_i \, #h(2em) sum_(n in E) a_n \( m \) \/ W_n lt.eq 2 T \/ u . $]

Multiply (19) by the duration, divide by the local bound, and sum. Equation (27) only spends disjoint time intervals. Summing the same way across a parallel row could count a single time interval many times.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L521")[Line.full\_gate] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L576")[Line.allowance] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L585")[Line.budget] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L540")[Wire.single]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 12　Only the first omitted link enters the error
Replace every gate at address at least $n$ by the identity and denote the pullback by $F_(m \, n)$. A probe $x$ is inside cut $j$ when all gates at addresses at least that large fix it.

#statement[#strong[Lemma 4. Cut estimate.] For $n gt.eq j$ and every finite prefix,]

#numberedeq("28")[$ norm(F_m^(plus.minus 1) x - F_(m \, n)^(plus.minus 1) x) lt.eq a_n \( m \) norm(x) . $]

#strong[Proof.] Induct in the order in which a score meets the gates. Each retained gate is isometric, leaving the accumulated error unchanged. Omitted gates have two cases. An address greater than $n$ commutes past every retained gate and fixes $x$. At address exactly $n$ apply (26) to the truncated score. All intermediate norms remain unchanged. Summing gives (28).

Inverse gates have the same displacement estimate and commutation relations. Reversing the word preserves the action at each address, giving the inverse result.

The proof still works after cutting the full system first at $k gt.eq n$. Use position $n$ as a common reference. The distance from the full word to any such cutoff is at most twice the right side of (28). One cut thus controls all farther cutoffs.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L100")[Wire.remote] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L114")[Wire.barrier] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L130")[Wire.reverse\_barrier] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L185")[Wire.whole\_cut]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 13　Finding one cut valid for all times
Let $E$ be a finite nonempty set of positions at or beyond $j$. Write

#numberedeq("29")[$ R_E = sum_(n in E) W_n^(- 1) \, #h(2em) A_E = 2 T \/ \( u R_E \) . $]

#statement[#strong[Lemma 5. A common position.] There is an $n in E$ such that every prefix satisfies $a_n \( m \) lt.eq A_E$.]

#strong[Proof.] Suppose each position at some point strictly exceeds this threshold. Take the largest of these prefix lengths. Every accumulated action is nondecreasing in prefix length. All positions then exceed the threshold together, contradicting the weighted sum in (27).

If

#numberedeq("30")[$ sum_(n = 0)^oo W_n^(- 1) = oo \, $]

then outside any given probe a long enough interval makes $A_E$ arbitrarily small. Estimate (28) makes this cut effective for the entire process, including the inverse whose order changes with prefix length.

At fixed cutoff only finitely many site bounds enter. Use their maximum in (26). A constant times the remaining duration bounds the tail error. Forward words acquire a gate on the right. Inverses acquire one on the left. The latter input can change but its norm stays fixed. Both sequences are Cauchy.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L212")[Wire.screen] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L240")[Wire.small] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L593")[Line.finite\_time] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L390")[Ticks.resolution]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 14　Where the inverse comes from
#statement[#strong[Theorem 6. Recovery on the infinite chain.] In the serial model (25) assume (30), port closure and $u > 0$. Forward and reverse words have pointwise norm limits $F \, R$. Any jointly diverging time and space cutoffs give the same respective limits and $F R = R F = upright(i d)$.]

#strong[Proof.] For a local probe, use Lemma 5 to replace the full evolution by a fixed spatial cutoff with arbitrarily small error. The Cauchy property at that cutoff transfers to the original sequence. Isometry charges at most twice the approximation error for a general probe. Density and completeness give limits.

The doubled estimate at the end of Lemma 4 controls all more distant spatial cutoffs uniformly in the time prefix. This proves the joint limit claim. Finally,

#numberedeq("31")[$ norm(F_m^(- 1) \( F x \) - x) = norm(F x - F_m x) arrow.r 0 . $]

The left side tends to $norm(R \( F x \) - x)$. Exchange directions for the other identity. Products, units and adjoints pass to pointwise limits. Equation (7) applies.

The proof transfers a fixed score or its approximation. Pointwise score convergence alone cannot justify convergence of the optimal gain. We quantify finite recovery next, then exhibit a failure of such an interchange.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L628")[Line.recover] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L432")[Windows.simultaneous] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L459")[Windows.interchange] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L375")[Windows.past]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 15　How much past can a finite test recover?
Let $F^(\( m \))$ be the full-time pullback keeping addresses below $m$. Inside cut $j$ choose a self-adjoint score $x$. Take $m > j$ and choose the terminal score with the truncated inverse. Write $y$ for its actual pullback. By (28) and Lemma 5,

#numberedeq("32")[$ y = F \( \( F^(\( m \)) \)^(- 1) x \) \, quad norm(y - x) lt.eq frac(4 T norm(x), u sum_(n = j)^(m - 1) W_n^(- 1)) . $]

Isometry gives $norm(y) = norm(x)$. Since $y^2 - x^2 = y \( y - x \) + \( y - x \) x$, the objective in (2) changes by at most $\( 1 + norm(x) \) norm(x - y)$. This is an error bar determined by measured data and accessible space.

#strong[Converse test.] Even without (30), given a forward limit, choose the cut of Lemma 5 in a nonempty finite set $E$. Inverting at this very cut saves one factor of two. If two preparations agree on every final score despite an initial contrast $delta = \| rho \( x \) - sigma \( x \) \|$, then

#numberedeq("33")[$ delta u sum_(n in E) W_n^(- 1) lt.eq 4 T norm(x) . $]

Each state contributes one error. This restriction uses no inverse for the infinite system. It can test a proposed loss of information.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L638")[Line.error] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L381")[Windows.predict] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L788")[Line.test] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L813")[Line.loss]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 16　What escape requires at large distances
#strong[Corollary.] If two preparations merge at a finite-time limit, every admissible positive envelope must satisfy

#numberedeq("34")[$ sum_n W_n^(- 1) < oo \, #h(2em) lim_(m arrow.r oo) 1 / m^2 sum_(n < m) W_n = oo . $]

#strong[Proof.] Density and taking self-adjoint parts give a local score of positive contrast. Exhaust the tail in (33) for the first conclusion. For the second use the finite square inequality

#numberedeq("35")[$ \| E \|^2 lt.eq #scale(x: 180%, y: 180%)[\(] sum_E W_n #scale(x: 180%, y: 180%)[\)] #scale(x: 180%, y: 180%)[\(] sum_E W_n^(- 1) #scale(x: 180%, y: 180%)[\)] . $]

Given $C > 0$, choose $N$ with reciprocal tail below $1 \/ \( 4 C \)$. Use $E = \[ N \, m \)$ and $m > 2 N$. Equation (35) forces the prefix sum to exceed $C m^2$. No monotonicity is needed.

Consequently, at most quadratic growth along any unbounded subsequence ensures recovery. One easy test is a common upper bound on adjacent increases. It gives a linear envelope and a common positive lower bound on the reciprocal sum in each doubling interval.

The restriction concerns growth required for loss. The data force neither decay at infinity nor integrability. With the same positive source at every site, recovery holds and the sum still diverges.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L95")[Line.necessary] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L22")[Profile.estimate] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L74")[Profile.recurrent] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L704")[Profile.gradient]]
]

#pagebreak()

#sheet(14.15pt,12.75pt,22.8pt)[
= 17　An exchange chain with only a forward limit
Take $ell^2 \( bb(N) \)$ with standard basis $e_j$. The observable algebra is the norm closure generated by finite matrices and the unit. Write $P_j$ for basis projection $j$ and $B_i$ for the reflection exchanging adjacent basis vectors. Perform exchanges at addresses zero, one and so on.

Put $L e_j = e_(j + 1)$. Each matrix unit $E_(a b)$ pulls back to $E_(a + 1 \, b + 1)$ once the exchange count exceeds both indices. By norm density the limit is

#numberedeq("36")[$ F \( lambda upright(bold(1)) + K \) = lambda upright(bold(1)) + L K L^(*) \, #h(2em) K med upright("compact") . $]

The unit is fixed. The whole range commutes with $P_0$, hiding coherence between site zero and its complement. Yet prefix $m$ pulls $upright(bold(1)) - 2 P_m$ back to $upright(bold(1)) - 2 P_0$. The inverse sequence on this fixed probe has pairwise distances two.

This spatial counterexample from the previous supplement specified an algebra and an exchange order. Assigning arbitrarily short durations by hand would leave the main physical question open. We now determine the durations from three amplitudes and a geometric source.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L176")[Exchanges.order] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L184")[Exchanges.terminal] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L258")[Rail.fixes]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 18　Common gravity readings for two inputs
A drive secretly selected by the preparation label would fail to exhibit loss under common dynamics. To rule this out, pass an orthogonal pair through one phase plate,

#numberedeq("37")[$ Z = upright(bold(1)) - 2 P_0 \, #h(2em) xi_plus.minus = e^(i pi Z \/ 4) \( plus.minus e_0 + e_1 \) \/ sqrt(2) . $]

Only the sign of the component at zero differs. Write $omega_i^plus.minus$ for the states after $i$ completed exchanges. The next working reflection has equal means

#numberedeq("38")[$ omega_i^(+) \( B_i \) = omega_i^(-) \( B_i \) = p_i \, #h(2em) p_0 = 0 \, quad p_(i gt.eq 1) = 1 \/ 2 . $]

#strong[Proof.] Before the first exchange the amplitudes differ by a quarter turn, with zero real interference. Subsequently one component stays at zero while the other advances to site $i$. The next site is empty. Only the fixed component contributes to the exchange expectation. Partial rotations commute with $B_i$, preserving this expectation throughout each contact.

At every finite stage the algebra contains a score separating the orthogonal pair. By (36) their expectations agree on the entire limiting range. Thus for any finite measurement cost,

#numberedeq("39")[$ I_m = 1 \/ 2 quad \( m < oo \) \, #h(2em) I_(upright(e n d)) = 0 . $]

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L364")[Rail.populations] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L380")[Rail.constant] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L267")[Rail.erased] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L273")[Rail.record]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 19　Powering every exchange
Set $u = 1$ and close the external bias. For any positive envelope $W_i$ write $p_i$ for the working reflection mean. Take scalar amplitudes

#numberedeq("40")[$ alpha_i = 9 - 4 p_i \, quad r_i^2 = W_i \/ alpha_i \, #h(2em) \( d \, c \, k \) = r_i \( 1 \, - 2 \, 1 \) . $]

The spectrum gives $5 lt.eq alpha_i lt.eq 13$. In (12) the three squares contribute $9 r_i^2$ and interference contributes $- 4 p_i r_i^2$. Equation (17) gives the frequency. Thus

#numberedeq("41")[$ M_i = W_i \, quad f_i = 4 W_i \/ alpha_i \, quad h_i = frac(pi alpha_i, 8 W_i) \, quad f_i h_i = pi / 2 . $]

Each step implements the required exchange. Equation (38) makes amplitudes and durations identical for the two inputs at every address. For $W_i = 2^i$ the first coefficient is nine and subsequent ones are seven. The durations sum to $2 pi$.

#strong[Geometry check.] With $gamma = 1 \, Lambda = 0$, choose a round three-sphere at rest of radius $W_i \/ \( 6 pi^2 \)$ for each comparison. Equation (9) gives the specified reading. These are individual comparison cells. Their data do not establish a single smooth spacetime. Starting in §30 we construct an exchange history on one static background.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L403")[Rail.paired] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L125")[Rail.angle] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L221")[Rail.exact\_mass] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L40")[CellData.atRest\_mass]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 20　When is every protocol safe?
#statement[#strong[Theorem 7. Single-clock criterion.] Fix the algebra of §17 and $u = 1$. For a positive envelope, consider all serial protocols obeying (25), locality, density and bias closure. Every protocol admits a pointwise limit preserving preparation distinguishability and all sums of gains if and only if (30) holds.]

#strong[Proof.] Sufficiency follows from Theorem 6. If the reciprocal is summable, the total duration in (40) and (41) satisfies

#numberedeq("42")[$ sum_i h_i lt.eq frac(13 pi, 8) sum_i W_i^(- 1) < oo . $]

These contacts form an admissible protocol. Each prefix is the exchange pullback of §17. Norm convergence fixes its limit uniquely. Equation (39) rules out preservation of histories. This proves necessity.

The quantifier matters. An envelope permitting rapid exchanges still allows an idle protocol that preserves everything. The theorem tests whether the measured conditions exclude #strong[every] failure.

Relativistic clocks enter next. A single-clock bound refers to a specified clock. Even on a static space a distant clock can run arbitrarily fast relative to the origin. A signal also requires time to propagate. Both effects must be compared in the same time coordinate.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L206")[Rail.horizon] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L224")[Rail.metered] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L231")[Rail.criterion]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 21　Proper clocks and the recording clock
Let $J_t$ be a compact recording interval. At station $n$ the clock $tau_n$ has continuous positive lapse $N_n$. Write the recording duration of contact $i$ as $Delta t_i$. The mean value theorem gives

#numberedeq("43")[$ h_i = tau_(n_i) \( t_(i + 1) \) - tau_(n_i) \( t_i \) = N_(n_i) \( s_i \) Delta t_i . $]

Either endpoint works at zero duration. A continuous station envelope $M_n \( t \)$ covers the source readings at the starts of the contacts. In fixed units set

#numberedeq("44")[$ hat(g) = max \( 1 \, sup_(J_t) g \) \, quad W_n = hat(M)_n hat(N)_n . $]

Both peaks are finite at each site. No spatial supremum is taken. Closing the bias gives by (19)

#numberedeq("45")[$ \| f_i \| lt.eq hat(M)_(n_i) \/ u \, quad \| f_i \| N_(n_i) \( s_i \) lt.eq W_(n_i) \/ u . $]

Equation (27) thus survives in recording time. A device can appear slow locally and fast on the recording clock. Omitting the lapse in (44) can even change convergence into divergence.

The abstract model also accepts a positive measured mean clock rate with a continuous envelope. Both implementations give the same estimate.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L163")[Experiment.sample] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L127")[Ticks.maximum] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L214")[Chart.local\_bound] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L229")[Chart.budget]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 22　What counts as crossing a link?
#strong[Physical hypothesis C. Detectable propagation.] Give each cut $n$ a set of exterior tests $Y_n$. An interior score commutes with every such test. Denote the interior space by $cal(I)_n$. Require scores interior to every sufficiently distant cut to be dense. Working reflections to the left lie in $cal(I)_n$ and those to the right in $Y_n$.

Write $z_n$ for optical positions and $d_n$ for successive distances. When a contact at address $n$ takes an interior score outside, require a causal path connecting the two stations during this contact. In optical coordinates the speed is at most one. Hence

#numberedeq("46")[$ x in cal(I)_n \, quad G_i x in.not cal(I)_n quad arrow.r.double quad d_n lt.eq Delta t_i . $]

The effect of exterior operations on readings can test this requirement. Gates with insufficient travel time can still change the interior. Only the forward contact is tested.

The serial contact model specifies no local field algebra on every intermediate subinterval. Condition (46) is weaker than full relativistic microcausality. Parallel paths or nonlocal constraint variables require separate propagation results.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L415")[Cone.Relay] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L353")[Cone.time] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L112")[EndChart.projected]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 23　Why the inverse respects a causal cut
A cut $n$ is blocked if every contact there has recording duration strictly below the gap. This includes an unused link. By (46) each contact there preserves the interior. In infinite dimensions one-way invariance usually gives no two-way invariance.

#statement[#strong[Lemma 8. Reflection gates.] Let $G$ conjugate scores by a reflection gate with angle $theta$. Then]

#numberedeq("47")[$ G^(- 1) x = G^2 x - \( 4 cos^2 theta - 1 \) \( G x - x \) . $]

#strong[Proof.] Drop the common phase and write $U = cos theta thin upright(bold(1)) + i sin theta thin B$. Using $U + U^(*) = 2 cos theta thin upright(bold(1))$ and $U^(*) U = U U^(*) = upright(bold(1))$, replace the two squares in $G^2 x$ by linear terms and collect. There is no division by a sine, so zero and half turns are included.

Interiors are linear spaces. If $G$ preserves one, the right side stays inside. At a blocked cut every gate strictly to its right fixes interior scores in both directions by commutation. Gates to its left and their inverses preserve the interior. Thus in any finite word all gates strictly to its right can be deleted with exact equality of effects on these scores.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L329")[Cone.back] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L395")[Cone.rev] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L470")[Relay.stay] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L491")[Relay.equality]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 24　Exact truncation by optical length
If two stations are optically farther apart than the elapsed time $T$, some intervening cut is blocked. Otherwise select one contact of duration at least its gap at each intervening address. Distinct addresses give disjoint contacts. Their durations sum to at most the elapsed time yet cover at least the distance, a contradiction.

The argument also covers paths that double back. If every cut from some station onwards is unblocked, every finite tail segment has length at most $T$. The stations then form a Cauchy sequence with finite total tail length. Write $D$ for the blocked positions. Then

#numberedeq("48")[$ sum_n d_n = oo med arrow.r.double med forall j med exists n in D \, med n gt.eq j . $]

#statement[#strong[Theorem 9. Optical protection.] Under A through C, bias closure, continuous site envelopes and the left condition in (48), all protocols preserve distinguishability and the sum of gains. Forward and inverse cutoffs can be taken jointly.]

#strong[Proof.] For each local probe choose a sufficiently distant blocked cut. By Lemma 8 truncation beyond it is exact. Equation (45) bounds rates at the finitely many interior sites. As in Theorem 6 take time limits at fixed cutoff and extend by density. The argument permits superexponential growth of $W_n$ at infinity.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L520")[Relay.precise] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L794")[Relay.long] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L564")[Relay.history] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L594")[Relay.joint]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 25　What does erasing one contrast cost?
An interior score $x$ at all cuts $n gt.eq j$ loses its initial contrast $delta > 0$ entirely. Put $r = delta u \/ \( 4 norm(x) \)$. Sum the recording durations allocated to each address. Different addresses spend disjoint time.

#numberedeq("49")[$ sum_(n gt.eq j + 1) max \( d_n \, r \/ W_n \) lt.eq T . $]

A blocked cut would give an exact inverse measurement. Each address must therefore pay its gap. Apply the singleton proof of (33) with just the time allocated there to obtain the second bound. It starts one site later because interior scores commute with reflections strictly to the right. Take the maximum at each site before adding.

#graphic("control-range.svg")[Figure 1. Reciprocal sums at doubling cutoffs on the left. Alternating dominant durations on the right.]

The nine pairs on the right alternate between two and one half. Separate sums give twelve and ten and a half. The common lower bound in (49) is eighteen.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L737")[Chart.minimum] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L824")[Relay.forced] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L833")[Relay.price]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 26　Two series give an exact criterion
#statement[#strong[Theorem 10. Joint criterion.] Fix the algebra of §17, $u = 1$, real optical positions and the envelope $W_n gt.eq 1$ of (44). All closed serial protocols satisfying A through C, locality and clock conditions preserve distinguishability and the sum of gains if and only if]

#numberedeq("50")[$ sum_n d_n = oo quad or quad sum_n W_n^(- 1) = oo . $]

#strong[Proof.] Either divergent series suffices by Theorem 9 or 6. If both converge, take unit lapse and the pair of §18. With $alpha_n$ from (40) set

#numberedeq("51")[$ h_n = max \( d_n \, pi alpha_n \/ \( 8 W_n \) \) \, #h(2em) w_n = pi \/ \( 8 h_n \) . $]

#numberedeq("52")[$ k = sqrt(w_n) \, #h(2em) c = - 2 k \, #h(2em) d = sqrt(W_n - \( alpha_n - 1 \) w_n) . $]

The final radicand is at least $w_n$. The source is exactly $W_n$ and $f_n h_n = pi \/ 2$. A straight path connects the stations at speed at most one. Use reflections strictly to the right as exterior tests and finite matrices with the identity for density. Both series bound the total duration and (39) applies.

This criterion concerns positions and cell data. It quantifies over finite horizons. With a separate fixed deadline, (49) remains necessary.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/OpticalChain.lean#L65")[Optical.equal\_source] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/OpticalChain.lean#L106")[Optical.area] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/OpticalChain.lean#L166")[Optical.exact\_profile] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/OpticalChain.lean#L223")[Optical.criterion]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 27　An isolation test on the metric
Introduce a geometric condition independent of information. On a radially unbounded end take normal coordinates with

#numberedeq("53")[$ d s_(upright(r a d))^2 = - N^2 d t^2 + m^2 d x^2 \, #h(2em) F' \( x \) = m \/ N > 0 . $]

Clock and ruler may vary in time. Their ratio depends only on position. This allows a time-dependent conformal factor. On a past-directed incoming path parametrized outwards by $t = tau \( x \)$, causality requires

#numberedeq("54")[$ tau' lt.eq 0 \, #h(2em) - N^2 \( tau' \)^2 + m^2 lt.eq 0 . $]

#strong[Isolation condition D. Coverage by initial data.] Close all bias ports and require every path satisfying (54) beyond its starting point to reach $t lt.eq 0$. This excludes causal influence from this end that never crosses the designated initial surface. The condition tests paths without mentioning reversible readout or energy.

In a geometry with many ends one would need to check each and exclude missed transverse routes. Our proof covers a single controlled radial chain. D is stronger than an observation of no incident input. It concerns possible origins of signals. Zero net input cannot establish it.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L25")[Cone.EndChart] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L37")[EndChart.inward] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L161")[Experiment.isolated]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 28　From coverage to a finite region of action
#statement[#strong[Lemma 11. Optical distance.] Under (53) the path condition of D is equivalent to $lim_(x arrow.r oo) F \( x \) = oo$.]

#strong[Proof.] For any constant $b$, the path $tau = b - F$ saturates the causal inequality in (54). Coverage gives a point with $F gt.eq b$ beyond any starting position. Strict increase gives divergence. Conversely, (54) and positivity of the lapse imply

#numberedeq("55")[$ \( tau \( x \) + F \( x \) \)' lt.eq 0 . $]

If optical distance diverges, the incoming time eventually reaches zero or less. This proves the equivalence.

Let stations satisfy $x_n arrow.r oo$ and use positions $z_n = F \( x_n \)$. An actual path obeys $m \| dot(x) \| lt.eq N$, hence $\| dot(z) \| lt.eq 1$. Outside any local probe one can choose a station farther than the total duration in optical distance from the starting position. The argument of §24 gives an intervening blocked cut.

For this probe both directions of readout in any order therefore agree exactly with a finite spatial cutoff. Infinitely many contacts in time are still allowed. The number of required stations depends on the interval and the probe support. No uniform source bound on space enters the proof.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L70")[EndChart.tends] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L77")[EndChart.cauchy] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L232")[Signals.exact\_cut]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 29　Isolation, local strength and history
#statement[#strong[Theorem 12. Local control from isolation.] Consider the radial experiment (53) with A through C, continuous cell and clock readings, locality and density. Under D every local observation region and finite recording interval admit a finite cutoff and a constant $b > 0$ controlling every contact relevant to that region.]

Inside the cutoff both $\| f_i \| lt.eq b$ and $\| f_i \| N_(n_i) \( s_i \) lt.eq b$ hold. For each regional score $x$ and $i lt.eq l$,

#numberedeq("56")[$ norm(F_l^(plus.minus 1) x - F_i^(plus.minus 1) x) lt.eq 2 b \( t_l - t_i \) norm(x) . $]

#strong[Proof.] Lemma 11 gives an exact cutoff. Take the maximum of (45) over the finitely many sites and add one. Sum (26) over the gates, using the same displacement bound for inverses. Convergent time stamps give Cauchy sequences in both directions. Equation (31) yields mutual inverses and (7) gives history recovery and conservation.

Neither a strength bound nor an inverse readout occurs in isolation. The inputs also include separately testable responses, locality and regularity. Dropping them or reducing D to bias closure changes the question. We test the distinction in two gravitational backgrounds with the same local amplitudes.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L308")[Signals.strength] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L332")[Signals.conservation] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L274")[Chart.history]]
]

#pagebreak()

#sheet(14.15pt,12.75pt,22.8pt)[
= 30　Embedding the chain in one static space
Two examples use the same spatial metric and station layout. Take a unit two-sphere, $gamma = 1 \, Lambda = 0$ and

#numberedeq("57")[$ d s^2 = - N \( x \)^2 d t^2 + d x^2 + d Omega_2^2 \, #h(2em) N \( x \) in { e^x \, 1 } . $]

All directional strain rates vanish for stationary observers. The spatial principal sectional curvatures are $\( 1 \, 0 \, 0 \)$. Both normal source densities equal one. In a spherical orthonormal frame the Einstein tensor is

#numberedeq("58")[$ G_(hat(a) hat(b)) = "diag" \( 1 \, - 1 \, N'' \/ N \, N'' \/ N \) . $]

Product geometry supplies a direct check. The radial two-dimensional spacetime has Gaussian curvature $- N'' \/ N$ and the sphere has curvature one. The Ricci tensor on each factor equals its curvature times its metric. Subtract half the total scalar curvature times the metric to get (58).

Both tensors have principal pressures bounded in magnitude by the density and zero momentum flux. The exponential lapse gives the local product geometry of Bertotti \[1\]. All checks concern the displayed chart. We use no data from an exterior extension to restore quantum states.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L49")[Throat.lapse] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L59")[Throat.tensor] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/UniformTube.lean#L213")[Plain.pressure]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 31　How one clock represents a cell
Put $ell = log 2$. Locate stations at $x_i = i ell$ and left boundaries at $b_i = x_i + log ell$. Each station lies in its cell. The quantum chain occupies the end extending outwards from the first cell. Each proper volume is $V = 4 pi ell$.

#numberedeq("59")[$ 4 pi integral_(b_i)^(b_(i + 1)) e^x thin d x = 4 pi ell thin 2^i = V N \( x_i \) . $]

In the exponential geometry the station lapse therefore equals the cell volume average. This also holds for the constant lapse. A midpoint assignment on equal intervals would generally miss this exact equality.

#strong[Measurement convention.] Mean density and principal stresses are uniform within a cell. The station measures the proper time used by its quantum operation. Each cell supplies normal source $V$ in its own time. Conversion to recording time introduces the factor $N \( x_i \)$. We give a quantum implementation matching the full mean stress below.

Equation (59) is a volume average. It does not guarantee a finite generator obtained by summing phase rates over all of space. The infinite chain is defined by pointwise limits on observables.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L109")[Throat.enclosed] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L117")[Throat.cell\_average] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L141")[Throat.mass] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L148")[Throat.mean]]
]

#pagebreak()

#sheet(14.15pt,12.75pt,22.8pt)[
= 32　Letting the gravitational source drive rotation
At station $i$ use $B = B_i$ and represent an operator by its two real values on the positive and negative eigenspaces. Fix $p = p_i$ from (38), $f gt.eq 0$ and $a = V + p f gt.eq 5 f \/ 2$. Put $r = sqrt(f) \, s = sqrt(2 f)$. Choose a nonnegative device amplitude and set

#numberedeq("60")[$ \[ d \] = \( a - 2 f \, a - 5 f \/ 2 \) \, quad c = \( - r \, - s \) \, quad k = \( r \/ 2 \, s \/ 4 \) . $]

Take $u = 1$. The controller square, clock arm and interference are $\( f \, 2 f \) \, \( f \, f \/ 2 \) \, \( - f \, f \)$. Summing (11) gives

#numberedeq("61")[$ H_(upright(o p)) = a upright(bold(1)) - f B \, #h(2em) omega \( H_(upright(o p)) \) = V + f \( p - omega \( B \) \) . $]

In the wiring trials both eigenvalues of ${ c \, k }_(+)$ equal $- f$. The readings in (16) are exactly $a - f \, a + f$, agreeing with (61). Here $p$ denotes only a calibrated mean. External bias is zero.

By (38) both preparations have source expectation $V$ throughout each actual rotation. The independent tests of §6 can recover all apparatus, controller, clock and interference contributions.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/MatchedDrive.lean#L93")[Matched.arms] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/MatchedDrive.lean#L114")[Matched.joint] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/MatchedDrive.lean#L155")[Matched.trials] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/MatchedDrive.lean#L162")[Matched.match\_driver]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 33　Continuous rotation and quantum fluctuations
With $tau$ the proper time since contact began, set $q = min \( 1 \, max \( 0 \, tau - 1 \) \)$. Choose a continuously differentiable angle

#numberedeq("62")[$ A = pi / 2 \( 3 q^2 - 2 q^3 \) \, #h(2em) f = A' = 3 pi q \( 1 - q \) . $]

The first half waits. The second turns through a quarter cycle. The peak $3 pi \/ 4$ keeps the roots in (60) real. Put $w = f^2 \( 1 - p^2 \)$. In order of device, controller, clock, interference and total, the variances are

#numberedeq("63")[$ \( w \/ 16 \, med w \/ 4 \, med w \/ 16 \, med w \, med w \) . $]

#graphic("control-ramp.svg")[Figure 2. Normalized angle and rate at left. All variances at right use the peak total variance as denominator.]

For any eigenvalue pair, variance equals the squared half-difference times $1 - p^2$. Labels D, C, K, Z and H follow (63). All five variances can be positive inside a pulse at constant total mean.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/MatchedDrive.lean#L223")[Matched.derivative] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/MatchedDrive.lean#L185")[Matched.fluctuations] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L578")[Throat.peak]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 34　Two checks on one operator
In contact $i$ take the local proper time and angle (62). Set

#numberedeq("64")[$ U \( tau \) = e^(- i \( V tau + p A \)) \( cos A thin upright(bold(1)) + i sin A thin B \) . $]

#strong[Dynamics.] Differentiate the two eigencomponents separately to get

#numberedeq("65")[$ i thin d U \/ d tau = H_(upright(o p)) \( tau \) U \( tau \) \, #h(2em) U \( 0 \) = upright(bold(1)) . $]

This includes the waiting interval and both joins. Each component has unit modulus. Commutation of $U$ with $B$ preserves the initial reflection mean throughout the contact. Thus

#numberedeq("66")[$ omega \( U^(*) H_(upright(o p)) U \) = V . $]

#strong[Relay.] Each contact lasts two proper time units. Its completed pullback agrees with (18) at mean rate $pi \/ 4$. The next station starts in the previous terminal state, so readings match at the join. Other cells are outside their pulse windows, with zero rate and scalar total source.

These are direct checks of a time-dependent operator equation and its normal source. The start times are still a programmed part of the model. We have yet to derive such a schedule from an autonomous quantum controller with no external parameters.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/MatchedDrive.lean#L290")[Matched.matched] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/MatchedDrive.lean#L348")[Matched.reaction] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L461")[Throat.driven] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L624")[Throat.join]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 35　Do the pressures match in every cell?
Give a cell three positive virtual stretches $lambda \, mu \, nu$, in radial and two transverse directions. Hold the state fixed. Postulate two distinguishable material responses for exponential and uniform lapse. Multiply all amplitudes by $sqrt(lambda \/ \( mu nu \))$ in the first case and $sqrt(lambda)$ in the second. Quadratic response gives

#numberedeq("67")[$ M_e \( lambda \, mu \, nu \) = V lambda \/ \( mu nu \) \, #h(2em) M_1 \( lambda \, mu \, nu \) = V lambda . $]

Virtual work defines a principal pressure as minus the derivative in that stretch at unit stretches, divided by the original volume. The partial derivatives give

#numberedeq("68")[$ upright(bold(p))_e = \( - 1 \, 1 \, 1 \) \, #h(2em) upright(bold(p))_1 = \( - 1 \, 0 \, 0 \) . $]

Use vanishing momentum density and off-diagonal stresses. With (66) this matches (58). The active cell uses preservation of the reflection mean. In every other cell the rate vanishes and (61) is scalar. One state supplies compatible mean stresses to every cell even during a contact.

Both examples share undeformed amplitudes and local motion. Their transverse responses differ. Equation (67) is independent mechanical input, testable by local deformation. This semiclassical mean source leaves quantum metric fluctuations untreated.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/MatchedDrive.lean#L392")[Source.principal] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L154")[Throat.stress] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L570")[Throat.all\_cells] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/UniformTube.lean#L277")[Plain.all\_units]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 36　Two outcomes for one proper schedule
On the uniform tube station $i$ starts at $2 i$. On the exponential tube choose

#numberedeq("69")[$ t_i = 4 \( 1 - 2^(- i) \) \, quad N_i = 2^i \, quad N_i \( t_(i + 1) - t_i \) = 2 . $]

In the latter the optical coordinate is $1 - e^(- x)$ and the gap is $2^(- i) \/ 2$. Light takes half a local time unit. On the uniform tube it takes $log 2$. Both arrivals precede rotation at local time one.

#graphic("control-clocks.svg")[Figure 3. Exchange index horizontally and recording time vertically. Solid segments indicate active rotation.]

On the exponential tube mean proper frequency is $pi \/ 4$ and mean recording frequency is $2^i pi \/ 4$. Local strength is bounded on both tubes. Only the right panel reaches the limit of infinitely many exchanges in finite recording time.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L257")[Throat.lasts] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L103")[Throat.exact\_gap] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L732")[Throat.finite\_clock] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/UniformTube.lean#L50")[Plain.length]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 37　Checking arbitrary intermediate times
If any score has changed between the start of an exponential-tube contact and time $s$, (62) requires local time greater than one. Set $Delta = s - t_i$. A path to the next station is

#numberedeq("70")[$ e^(- x \( t \)) = 2^(- i) - v \( t - t_i \) \, #h(2em) v = frac(2^(- i), 2 Delta) lt.eq 1 . $]

Substitution in (57) verifies causality. This tests every effective prefix of the contact in addition to the full gate. It does not test travel from an intervention inserted at an arbitrary intermediate time.

Fix a score $x$. First use a finite matrix plus the identity and vary the partial rotation in step $i$. Far enough out, the rotation commutes with that score and the preceding exchange pullback has stabilized. By norm density and isometry, convergence is uniform in partial angle. Thus for $F$ of (36),

#numberedeq("71")[$ lim_(t arrow.t 4) norm(F_t x - F x) = 0 . $]

Both formulas at each join agree. The limit includes completed steps and arbitrary sequences approaching the endpoint within pulses. It provides no surjective extension to $t = 4$ and adds no boundary observables at infinity.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L263")[Throat.warning] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L667")[Throat.approaches] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L722")[Throat.actual\_schedule] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L696")[Throat.terminal]]
]

#pagebreak()

#sheet(14.15pt,12.75pt,22.8pt)[
= 38　Verdict on the static spatial limit
#strong[Counterexample 2. Exponential tube.] For $0 lt.eq t < 4$ the gain of the pair stays at $1 \/ 2$. The limiting readout of (71) gives zero. There is no uniform convergence justifying exchange of the optimization and limit.

#numberedeq("72")[$ lim_(t arrow.t 4) sup_x Q_t \( x \) = 1 \/ 2 \, #h(2em) sup_x lim_(t arrow.t 4) Q_t \( x \) = 0 . $]

Here $Q_t$ denotes the objective of (6). All bias ports are closed and zero momentum flux agrees with the Einstein tensor. Yet $tau \( x \) = e^(- x)$ is a strictly positive incoming null path. D fails. The limiting readout cannot establish isolation of the full spacetime evolution.

#strong[Control. Uniform tube.] Infinite optical distance ensures D. Every finite time preserves distinguishability. Only at $t arrow.r oo$ do the same pointwise limit and discrepancy appear. Isolation on every finite interval need not give an inverse at infinite time.

Static rulers allow internal dynamics in both examples. To turn a conserved sum of gains into a physical energy prediction, the sum must identify some internal variable that affects the gravitational source. We next exhibit and test this possibility.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L37")[Throat.escapes] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L749")[Throat.obstruction] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/UniformTube.lean#L133")[Plain.isolated] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/UniformTube.lean#L290")[Plain.comparison]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 39　Two pure states in arbitrary dimension
Take two unit vectors $u \, v$ in a complex Hilbert space and allow all bounded self-adjoint scores. Here $u$ denotes a vector. The dimensionless instrument standby parameter is fixed at one from now on.

#statement[#strong[Theorem 13. Optimal readout.] Let $P_u \, P_v$ be rank-one orthogonal projections. Then]

#numberedeq("73")[$ x_(*) = P_u - P_v \, #h(2em) I = \( 1 - \| chevron.l u \, v chevron.r \|^2 \) \/ 2 . $]

#strong[Proof.] For any score $x$, put $a = \( upright(bold(1)) - x \) u$ and $b = \( upright(bold(1)) + x \) v$. Self-adjointness cancels the score terms in

#numberedeq("74")[$ chevron.l a \, v chevron.r + chevron.l u \, b chevron.r = 2 chevron.l u \, v chevron.r . $]

Cauchy's inequality bounds the risk below,

#numberedeq("75")[$ \( norm(a)^2 + norm(b)^2 \) \/ 2 gt.eq \| chevron.l u \, v chevron.r \|^2 . $]

For $x_(*)$ the errors are $P_v u \, P_u v$, giving equality. Apply (2). This requires neither diagonalization of an infinite-dimensional density operator nor an absolute phase convention for rays.

Squared loss follows the tradition of quantum mean-square estimation \[2\]. Restricting the binary problem to hard yes-or-no decisions would change the optimum.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L26")[Tag.upper] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L49")[Tag.exact\_gain] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L60")[Tag.value]]
]

#pagebreak()

#sheet(13.5pt,11.5pt,19pt)[
= 40　Even with a time-dependent generator
On a connected open time interval, let strongly differentiable unit vectors belong at each time to a common domain and satisfy

#numberedeq("76")[$ dot(u) = - i D_t u + j_u \, #h(2em) dot(v) = - i D_t v + j_v . $]

Only symmetry of $D_t$ on that domain is required. The operator may be unbounded and the domain may vary. The result compares existing solutions. Symmetry alone is used for neither global self-adjoint extension nor existence.

#statement[#strong[Theorem 14. Common driving.] With both inputs closed, the inner product stays constant. The sum of gains is conserved at any instrument cost. If the two vectors coincide at one instant their histories agree throughout.]

#strong[Proof.] The inner product is conjugate linear in its first slot. Differentiate to obtain

#numberedeq("77")[$ frac(d, d t) chevron.l u \, v chevron.r = i chevron.l D_t u \, v chevron.r - i chevron.l u \, D_t v chevron.r = 0 . $]

Use connectedness and (73). At inner product one, the squared norm of the vector difference vanishes. For rays the corresponding test uses modulus one.

Cancellation depends on a common instantaneous drive. If backreaction changes geometry or control signals between preparations, (77) acquires an extra term. One must establish common driving or prove uniqueness directly for the coupled equations.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L77")[Tag.Driver] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L97")[Run.overlap] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L106")[Run.gain] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L112")[Run.history]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 41　Encoding a source variable in a marker
Fix an orthogonal projection $P$ and write $P^perp = upright(bold(1)) - P$. Prepare a common component with orthogonal residuals,

#numberedeq("78")[$ P u = P v \, #h(2em) chevron.l P^perp u \, P^perp v chevron.r = 0 . $]

This convention for amplitudes and relative phase can be tested by independent projection and interference measurements. The inner product is then a nonnegative probability $p$,

#numberedeq("79")[$ chevron.l u \, v chevron.r = p = norm(P u)^2 = sqrt(1 - 2 I) . $]

#strong[Persistence.] Require $P$ to preserve each instantaneous domain and commute there with $D_t$. Repeat the differentiation in (77) for $chevron.l u \, P v chevron.r$ and the other three combinations. The projected Gram matrix is constant, so $norm(P u - P v)^2$ stays zero. The residual cross term is the full inner product minus its projected counterpart, also zero. It suffices to check (78) at one initial event.

In dimension three, put the common component along the first basis vector and give the residuals separate orthogonal directions. The common probability can fill the unit interval. Without (78), all orthogonal pairs give the same gain while allowing differing weights on a fixed projection.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L177")[Plate.amplitude] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L187")[Plate.recover] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L216")[Plate.mixed] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L229")[Plate.persistent]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 42　Coupling the marker to four arms
Write $L \( x \, y \) = x P + y P^perp$. Choose separately testable parameters $b gt.eq 0 \, g > 0$ at fixed geometry. Take apparatus, controller and clock amplitudes

#numberedeq("80")[$ d = L \( sqrt(b + 16 g) \, sqrt(b + g) \) \, #h(2em) B = L \( 1 \, - 1 \) \, $]

#numberedeq("81")[$ c = L \( - 3 sqrt(g) \, - 6 sqrt(g) \) \, #h(2em) k = L \( 2 sqrt(g) \, sqrt(g) \) . $]

Multiplication of projections gives the four arms

#numberedeq("82")[$ L \( b + 16 g \, b + g \) \, quad L \( 9 g \, 36 g \) \, quad L \( 16 g \, 4 g \) \, quad L \( - 12 g \, 12 g \) . $]

The wiring trials give scalars $b + 29 g$ and $b + 53 g$. The total working operator is $L \( b + 29 g \, b + 53 g \)$. This is exactly the phase generator. It obeys the projection condition automatically. Both preparations give the same expectation, permitting a common solution of geometric equations depending only on that source.

Spectral separation fixes $24 g$. The common offset still needs a physical source reading against geometry or another absolute reference. Relative phases alone cannot calibrate $b$. These numbers arise from explicit amplitudes. They have no claim to universal status.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L388")[Plate.parts] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L397")[Plate.measured] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L421")[Plate.coincidence] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L466")[Reading.equal]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 43　A two-way test without dynamics
#statement[#strong[Theorem 15. Information and source.] In two trials each obeying (78) through (82), even on different Hilbert spaces,]

#numberedeq("83")[$ frac(M - b, g) = 53 - 24 sqrt(1 - 2 I) \, quad I_s = I_t med arrow.l.r.double med frac(M_s - b_s, g_s) = frac(M_t - b_t, g_t) . $]

#strong[Proof.] Weight the two source levels by probability $p$ to obtain $M = b + \( 53 - 24 p \) g$. Insert (79). In reverse cancel constants and square. Roots are nonnegative and scales positive.

#graphic("control-gains.svg")[Figure 4. Fractions of optimal gain at left. The marker weight affects information and normalized source differently at right.]

The theorem predicts an independently testable relation. At fixed parameters equal gains are equivalent to equal sources. With parameters varying with geometry, the normalized reading is the invariant.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L477")[Reading.fraction] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L492")[Reading.iff\_transfer] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L506")[Reading.iff\_rigid]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 44　Predicting a second event from the first
On a given geometric history prepare the marker at one event. Evolve with closed bias under the generator of §42. At any two times allow separate recorders satisfying Theorem 12 with arbitrary combinations of arms and cost settings. Let $I_s$ be the sum of gains actually optimized at the first event.

#strong[Corollary.] Theorem 12 preserves each transmission. Theorem 14 and persistence of the projection condition carry the same gain and marker convention to the second time. Theorem 15 gives

#numberedeq("84")[$ M_t = b_t + \( 53 - 24 sqrt(1 - 2 I_s) \) g_t . $]

Thus $b_t + 29 g_t lt.eq M_t lt.eq b_t + 53 g_t$ at calibrated parameters. Forward prediction works even for coincident preparations. Division in (13) still needs a nonzero reference gain.

#strong[Independence check.] The right side of (84) omits the later measured source. Initial marking, material curves and later rulers determine a prediction independently testable by (9). For this generator projection commutation also proves constant probability directly. The sum of gains provides a measurable transfer variable alongside other conserved quantities of the model.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L547")[Lab.gain] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L551")[Lab.law] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L368")[Recorder.actual] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L396")[Recorder.compare]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 45　If only an ordinary qubit is available
Take Bloch vectors $\( x \, y \, z \)$ and $\( - x \, - y \, z \)$ of length at most one. The squared-risk optimum of the main paper and (82) give

#numberedeq("85")[$ I = \( x^2 + y^2 \) \/ 2 \, #h(2em) M = b + \( 41 - 12 z \) g . $]

Flipping the sign of $z$ for both states preserves the gain but can change the source. A signed power prediction needs an extra test. Use the device mean from (13) to get

#numberedeq("86")[$ z = frac(2 \( m \( T_d \) - b \) - 17 g, 15 g) . $]

With $w = g^2 \( 1 - z^2 \)$ the symmetric covariance of controller and clock is $- 81 w$. Their variances are $729 w \/ 4$ and $36 w$. Dropping the covariance changes the joint cost.

The phase generator points along axis three. With bias closed the spin precesses around it, preserving transverse length and signed third component separately. Measure rulers and the device at any event with positive gain to predict the source at a later known scale by (85).

The qubit requires an extra signed measurement. In the marker experiment the preparation fixes the sign. The physical inputs differ.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockGravity.lean#L163")[Circuit.noise] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockGravity.lean#L266")[Cosmos.law] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockGravity.lean#L279")[Cosmos.signed] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockGravity.lean#L402")[Cosmos.experiment]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 46　Calibrating a geometric total
#strong[Physical hypothesis E. Directional calibration.] Use the ruler and sectional curvature experiment of the main paper. On a fixed material slicing take the normal trace and directional spread of (8). For a calibration parameter $kappa gt.eq 0$ set

#numberedeq("87")[$ epsilon_kappa \( J \) = frac(sqrt(\( kappa + \| Q \| \)^2 + v_J) - kappa, 8 pi G) \, quad E_kappa = integral epsilon_kappa thin d V . $]

First scale isotropic fields by $\| Q \| \/ \( 8 pi G \)$, then combine directional deviations in quadrature. Choices of $kappa$ agree under isotropy. Only anisotropic trials can distinguish them. We give an inversion below.

This integral includes spatial curvature, cofactors of directional rates and shear. It works without a spatial boundary. At fixed inputs it is insensitive to action endpoint terms. It uses no canonical Hamiltonian, distant scattering or boundary flux.

#strong[Interpretation.] “Total energy” below refers to this calibrated geometric total. Its interpretation as transferable physical energy still requires independent stress-work tests and gravitational experiments. General relativity admits several energy constructions with different boundary and observer choices \[3,4\]. Field equations do not uniquely select (87).

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L594")[Sphere.energy] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L248")[Periods.total]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 47　From information to energy on a round space
On a closed three-sphere let $a > 0 \, v = dot(a)$ in proper time and write $V_0 = 2 pi^2$ for the unit volume. The coupled examples below use $gamma = 1 \, Lambda = 0$. Equal principal sections give

#numberedeq("88")[$ J = frac(1 + v^2, a^2) upright(bold(1)) \, quad v_J = 0 \, quad E_kappa = 3 V_0 a \( 1 + v^2 \) . $]

Independently, the normal constraint is $3 \( 1 + v^2 \) \/ a^2 = M \/ \( V_0 a^3 \)$. Use fixed functions of the rulers for the parameters in §44. Put $C_s = 53 - 24 sqrt(1 - 2 I_s)$.

#statement[#strong[Theorem 16. Round prediction.] For any two times under the marker protocol and constraint,]

#numberedeq("89")[$ E_kappa \( t \) = b \( a_t \) + C_s g \( a_t \) \, #h(2em) frac(E_kappa \( t \) - b \( a_t \), g \( a_t \)) = C_s . $]

#strong[Proof.] Integrate (87) for (88). The constraint equates it to the total source. Insert (84), with no constancy assumed. The result is positive and finite. Equal radii imply equal readings. In particular, static rulers give a conserved total.

On a strictly static interval (88) already gives constancy. The added content of conserved gains is a source forecast between different scales and a separately testable normalized relation.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L609")[Sphere.calibrate] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L624")[Sphere.forecast] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L639")[Sphere.rigid] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L402")[Recorder.round]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 48　Power and common history
Measure pressure by virtual volume work at a fixed marker. Insert $z = 2 sqrt(1 - 2 I_s) - 1$ into the two-level response. Differentiating (89) gives

#numberedeq("90")[$ P \( a \, z \) = - frac(b' \( a \) + \( 41 - 12 z \) g' \( a \), 3 V_0 a^2) \, quad dot(E)_kappa = - P thin 3 V_0 a^2 v . $]

Pressure is measured by a virtual variation at fixed preparation. The derivative on the right follows actual motion. No energy balance defines the pressure. The independent spatial Einstein equation reduces to

#numberedeq("91")[$ dot(a) = v \, #h(2em) dot(v) = - frac(1 + v^2 + a^2 P \( a \, z \), 2 a) . $]

#statement[#strong[Theorem 17. Uniqueness of coupled solutions.] Take common material curves and projection, with equal radius, velocity and two vectors at one time. If pressure is $C^1$ in positive radius along the reference solution, geometry and both quantum histories agree on the common connected interval.]

#strong[Proof.] Equation (79) fixes a common parameter. Equation (91) is locally Lipschitz near the trajectory. The initial value is unique forwards and backwards. Common geometry gives a common generator. Apply Theorem 14. Clocks whose rates are fixed linear combinations of the two material curves also agree if synchronized once.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L680")[Sphere.work] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L776")[Sphere.reduce] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L847")[Sphere.history] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L870")[Sphere.same\_time]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 49　A smooth static closed universe
Let $P$ project onto $e_0$ in three dimensions. Mark the initial states

#numberedeq("92")[$ u_0 = \( e_0 + e_1 \) \/ sqrt(2) \, #h(2em) v_0 = \( e_0 + e_2 \) \/ sqrt(2) . $]

Then $p = 1 \/ 2 \, I = 3 \/ 8 \, z = 0$. Take $g = V_0 a \/ 20$ and $b = 19 V_0 a \/ 20$. Total source is $3 V_0 a$ and virtual pressure is $- 1 \/ a^2$. The constant solution $a = 1 \, v = 0$ obeys both field equations. Both marker components rotate at their eigenvalues. Relative phase advances. By Theorem 17 the solution through these complete initial data is unique on the common interval. Equation (89) gives constant positive total $3 V_0$.

#strong[Another strength bound.] For a general round marker experiment, eigenvalues lie between the two wiring levels. Using (88) and $b gt.eq 0$ gives

#numberedeq("93")[$ norm(D_t) lt.eq b + 53 g lt.eq 53 / 29 M = 53 / 29 thin 3 V_0 a \( 1 + v^2 \) . $]

With the spatial equation this is bounded on compact time intervals. The estimate controls the entire operator including common phase by using both absolute source levels. Even such a bound is insufficient for uniqueness with backreaction.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L470")[Three.mark] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L1071")[Fork.rigid] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L932")[Sphere.strength] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L947")[Sphere.compact]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 50　Changing just one material curve
Keep the marker and $g$ of §49. Change the baseline curve. Write $r_(+) = max \( r \, 0 \)$ for the positive part and take

#numberedeq("94")[$ b \( a \) = V_0 a \[ 19 \/ 20 + 3 \( a - 1 \) sqrt(\( a - 1 \)_(+)) \] . $]

This is continuously differentiable for positive radius, including the join. Pressure obtained by virtual work (90) need not be continuously differentiable. Low regularity permits a mechanism familiar from classical nonuniqueness \[5\]. Here the gravitational and quantum equations must also hold.

Let $d = 0 \, 1 \, - 1$ index three candidate solutions. Each uses the same curves and instrument definitions.

#numberedeq("95")[$ q = \( d t \/ 4 \)_(+) \, #h(2em) a = 1 + q^4 \, #h(2em) v = d q^3 \, quad dot(v) = 3 q^2 \/ 4 . $]

Direct differentiation gives first and second derivatives tending to zero from both sides at the join. All three radii remain positive. Radius, velocity and acceleration coincide at $t = 0$.

The branch parameter does not enter the equations of motion. It enumerates solutions. A counterexample still needs checks on the source, stresses, clock, both quantum states and the entire common continuation after the histories meet.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L52")[Fork.baseD] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L71")[Fork.smooth\_join] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L139")[Direction.motion] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L144")[Direction.acceleration]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 51　Checking every Einstein component
On (95) we have $\( a - 1 \)^(3 \/ 2) = q^6 = v^2$. Hence the marker source and geometric total satisfy

#numberedeq("96")[$ b + 41 g = 3 V_0 a \( 1 + q^6 \) = E_kappa . $]

Insert the material derivatives into virtual work (90) to obtain pointwise

#numberedeq("97")[$ rho = frac(3 \( 1 + v^2 \), a^2) \, #h(2em) P = - frac(1 + v^2 + 2 a dot(v), a^2) . $]

These give the normal and three spatial components on the round space. Momentum and off-diagonal components vanish. Pressure is negative and

#numberedeq("98")[$ a^2 \( rho + P \) = 1 + \( q^2 - 1 \)^2 \( q^2 + 2 \) \/ 2 > 0 . $]

Thus matter satisfies strict $rho > \| P \|$ at every event. Bound (93) holds on all compact time intervals.

#strong[Energy check.] Power law (90) still holds pointwise. At $t = 4$ the expanding branch has radius two and speed one. The geometric total is four times the stationary value. The contracting branch gives the same ratio at $t = - 4$. All branches have the same constant gain. Differences of geometry appear through the scale argument of (89).

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L639")[Direction.match\_field] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L203")[Direction.margin] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L675")[Direction.rate] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L700")[Direction.changes]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 52　Keeping the complete clock phase
Let $c$ take the values twenty-nine and fifty-three. For calculation put

#numberedeq("99")[$ J_n \( t \) = 4 d thin q^(n + 2) \/ \( n + 2 \) \, #h(2em) J'_n = q^(n + 1) . $]

The continuous phases measured from zero are

#numberedeq("100")[$ A_c = V_0 \[ \( 19 + c \) \( t + J_3 \) \/ 20 + 3 \( J_5 + J_9 \) \] . $]

Then $A'_c = b \( a \) + c thin g \( a \)$. For each initial vector $w$ in (92), the actual solution is

#numberedeq("101")[$ w \( t \) = e^(- i A_29) P w + e^(- i A_53) P^perp w . $]

Differentiate to verify the quantum equation with no external input. All four arms have positive variance. Both projected weights stay at one half and the gain at three eighths. This realizes the source in (96) with the evolving instrument.

Retain the unwrapped reading $Theta = A_53 - A_29$, including whole turns. It satisfies $0 < dot(Theta) = 24 g lt.eq 2 E_kappa$. The clock advances strictly with a rate bounded by its actual source. The histories below merge even with both phases and this reading retained. Neither a stalled clock nor phase periodicity explains the merger.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L243")[Direction.response] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L349")[Direction.step] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L617")[Direction.active] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L683")[Direction.run\_cost]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 53　Two pasts in a closed space
#strong[Counterexample 3. Merger and branching.] Keep radius, velocity, acceleration, density, pressure, three amplitudes, working reflection, both vectors, phases and clock. By (94) through (101) the contracting and stationary branches agree in every entry for $t gt.eq 0$ but have different radii for $t < 0$. Expanding and stationary histories have a common past and then split.

#graphic("control-fork.svg")[Figure 5. Solid for contraction, dashed for expansion and a horizontal dotted line for rest.]

These solutions share material curves and field equations. External drives vanish and space has no boundary. Even the #strong[entire future] from the merger fails to select a unique past.

Within each branch the two marker states retain their distinguishability. Here we compare different coupled solutions. Their drives depend on different geometries when apart, consistent with Theorem 14.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L558")[Fork.merge] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L549")[Fork.split] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L586")[Fork.concrete] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L568")[Fork.no\_history]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 54　Changing the information split cannot fix branching
#statement[#strong[Theorem 18. Causal and separating total scores.] For a score $J \( A \, B \, t \)$ on two solutions require only two properties. Identical histories up to that time give zero. Distinct current records give a strictly positive value. Such a score cannot be conserved for every pair in this class.]

#strong[Proof.] Take the stationary and expanding solutions. The score vanishes at zero and is positive at any positive time. This argument imposes no decomposition into symmetry and order. Any past readings and their derivatives may be used.

#strong[Missing physical condition.] Put $F \( a \) = - 3 V_0 a^2 P \( a \, 0 \)$ using (94). Then

#numberedeq("102")[$ F \( 1 + s^4 \) = 3 V_0 \( 1 + s^6 \) + 9 / 2 V_0 \( 1 + s^4 \) s^2 . $]

The force increment divided by the radius increment is unbounded near rest. Pressure lacks the regularity in Theorem 17. This is consistent with uniqueness for Einstein initial data under well-posed matter equations \[6\].

An extra internal memory would have to explain different readings within a common past. Assigning a retrospective identifier to each complete solution would violate the first property.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L577")[Fork.obstruction] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L718")[Fork.virtual\_force] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L725")[Fork.rough] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L984")[Fork.obstruction\_at\_rest]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 55　Three independent spatial periods
On a flat three-torus of unit coordinate periods, use proper time and write

#numberedeq("103")[$ d s^2 = - d t^2 + sum_(i = 1)^3 a_i \( t \)^2 d x_i^2 \, #h(2em) h_i = dot(a)_i \/ a_i \, quad y_i = a_i^(- 1) . $]

Write $V = a_1 a_2 a_3$, $n = 1 \/ V$ and $theta = sum_i h_i$. Equation (8) gives

#numberedeq("104")[$ J = "diag" \( h_2 h_3 \, h_3 h_1 \, h_1 h_2 \) \, #h(2em) Q = sum_(i < j) h_i h_j . $]

Use affine material curves in the three inverse periods. In the region $b gt.eq 0 \, g > 0$ take

#numberedeq("105")[$ b = b_0 + sum_i B_i y_i \, #h(2em) g = g_0 + sum_i G_i y_i . $]

The $G_i$ are material coefficients. Vary one period at a time and repeat the two wiring trials to recover slopes. Coupled equations will determine the actual evolving geometry.

Under §41 prepare a marker and use one initial gain to set the same $C_s$ as in the round case. Equation (84) predicts the actual source $M = b + C_s g$. It depends on three scales. Calibration E separately incorporates rates and shear into the total.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L34")[Rule.b] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L35")[Rule.g] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L221")[Periods.periods] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L163")[Periods.predict]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 56　Three virtual works and the source power
Set $A_i = B_i + C_s G_i$. At fixed preparation and fixed other periods impose a small relative stretch. Differentiating the reciprocal gives a minus sign, yielding principal pressure $i$,

#numberedeq("106")[$ p_i = - a_i / V partial_(a_i) M = n y_i A_i . $]

This differentiates static calibration data. Now let the system move under its own equations. The initial gain fixes the coefficient throughout, so no extra term from variation of the marker enters,

#numberedeq("107")[$ dot(y)_i = - h_i y_i \, #h(2em) dot(M) = - sum_i A_i h_i y_i = - V sum_i h_i p_i . $]

With source density $rho = n M$ the volume derivative $dot(V) = theta V$ gives

#numberedeq("108")[$ dot(rho) = - theta rho - sum_i h_i p_i . $]

This continuity equation follows from the marker and virtual work. It is used next to propagate the constraint.

Volume alone loses directional information. An infinitesimal stretch balanced by compression at fixed volume still does work when the two pressures differ. Even the marker gain and volume rate together cannot justify replacing the directional sum in (107) by an average pressure.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L88")[Rule.virtual] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L172")[Periods.derivative] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L227")[Periods.work]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 57　Checking the gravitational constraint once
With no external force use the spatial evolution equations

#numberedeq("109")[$ dot(h)_i = - theta h_i + p_i + 1 / 2 \( rho - sum_j p_j \) . $]

Impose $Q = rho$ at just one event. Let the constraint defect be $D = Q - rho$. Differentiating (104) with (109) gives

#numberedeq("110")[$ dot(Q) = sum_i \( theta - h_i \) dot(h)_i = - 2 theta Q + theta rho - sum_i h_i p_i . $]

Subtract (108) to get $dot(D) = - 2 theta D$. Hence $V^2 D$ has zero derivative. It vanishes at the initial event and the volume is positive. This proves the normal constraint throughout. Substitution in the spatial evolution equations gives each Einstein component in the orthonormal frame,

#numberedeq("111")[$ G_(hat(a) hat(b)) = "diag" \( n M \, p_1 \, p_2 \, p_3 \) . $]

#strong[Testable restriction.] For $M > 0$ there is no event with all $h_i$ zero in this model. Such data violate the normal constraint. The earlier static closed universe has positive spatial curvature. The later static flat torus includes a vacuum term. Neither is obtained by direct substitution in the present vacuum-free flat model.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L180")[Periods.physical] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L199")[Periods.pair] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L211")[Periods.einstein] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L296")[Periods.no\_rest]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 58　A joint law of directional scales and rates
Put $w = \( h_2 h_3 \, h_3 h_1 \, h_1 h_2 \)$. By (8),

#numberedeq("112")[$ v_J = 2 / 5 sum_(i < j) \( w_i - w_j \)^2 . $]

#statement[#strong[Theorem 19. Triaxial prediction.] Along a coupled solution of §57 use one marker trial to set $C_s$ and put $M = b + C_s g$. Then]

#numberedeq("113")[$ E_kappa = sqrt(\( kappa V + M \)^2 + V^2 v_J) - kappa V . $]

#strong[Proof.] Conservation and marking determine the source above. Constraint propagation gives $Q = M \/ V > 0$. Substitute (112) and the trace into (87) and integrate the homogeneous cell. This gives (113). Squaring and rearranging also gives

#numberedeq("114")[$ \( E_kappa - M \) \( E_kappa + M + 2 kappa V \) = V^2 v_J . $]

The total is at least the source. Equality requires and suffices for the three products to agree. With positive trace this also requires equal principal rates. The total is finite and positive at every admissible event.

Prediction uses the marker, three rulers and their directional rates. The last term cannot generally be dropped. Predicting unknown future scales additionally requires solving the initial value problem (107) and (109).

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L254")[Periods.forecast] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L266")[Periods.shear] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L417")[Recorder.directional]]
]

#pagebreak()

#sheet(14.15pt,12.75pt,22.8pt)[
= 59　Rate of change of the geometric total
Fix the calibration and put $D = sqrt(\( kappa + Q \)^2 + v_J)$. Here $Q > 0$, so neither the absolute value nor the root has a singular point. Differentiate (87) to get

#numberedeq("115")[$ dot(E)_kappa = theta E_kappa + V frac(2 \( kappa + Q \) dot(Q) + dot(v)_J, 2 D) . $]

Take $d_i = dot(h)_i$ from (109). For cyclic $\( i \, j \, k \)$ we have $dot(w)_i = d_j h_k + h_j d_k$. By (110) and the constraint,

#numberedeq("116")[$ dot(Q) = - theta Q - sum_i h_i p_i \, quad dot(v)_J = 12 / 5 \( w dot.op dot(w) - Q dot(Q) \/ 3 \) . $]

The right side uses just one marker trial, current scales and rates, and the material parameters. These formulas eliminate accelerations. No zero total power has been imposed.

At equal products the spread and its first derivative vanish. Substitution gives $dot(E)_kappa = - V sum_i h_i p_i$, equal to source power. In general (115) has an extra directional term. We next verify the existence of coupled solutions where these powers differ.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L227")[Periods.work] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L311")[Periods.power] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L278")[Periods.powered]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 60　Do these triaxial data have solutions?
#statement[#strong[Theorem 20. Local existence and uniqueness.] Take positive initial inverse periods and material readings $b \, g$, a marked preparation (78) and the normal constraint initially. A coupled solution exists on an open time interval. Two solutions sharing material, projection and full data at one time agree on the common connected interval.]

#strong[Construction.] To the three inverse periods and three principal rates add phases starting at zero with

#numberedeq("117")[$ dot(A)_29 = b \( y \) + 29 g \( y \) \, #h(2em) dot(A)_53 = b \( y \) + 53 g \( y \) . $]

Fix $z$ from the initial marker. Equations (106) through (109) and (117) give eight first-order equations. Their right sides are polynomial in these variables and locally Lipschitz on the admissible open set. Local existence gives a solution. Restrict time to keep the positive quantities positive.

Restore the two vectors by (101). Differentiation gives the quantum equations. Marker and source have the values used in the construction. The constraint propagates by §57. Thus the data extend to a dynamical solution.

Conversely, conserved gains fix the same parameter in any admissible solution, giving unique geometry and then unique vectors by Theorem 14. No continuation through zero volume is asserted.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L482")[Launch.solve] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L568")[Data.step] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L625")[Data.match\_probe] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L388")[Periods.history]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 61　Source and total powers can differ
Take the three-dimensional marker of (92). At time zero use $y = \( 1 \, 1 \, 1 \)$ and $h = \( 1 \, 2 \, 3 \)$. In (105) choose

#numberedeq("118")[$ b_0 = 9 \/ 10 \, quad g_0 = 1 \/ 25 \, quad B = \( 1 \, 2 \, 3 \) \, quad G_i = B_i \/ 100 . $]

The reading is $I = 3 \/ 8$, giving $b = 69 \/ 10 \, g = 1 \/ 10$ and $M = 11$. Principal pressures are $141 \/ 100 \, 141 \/ 50 \, 423 \/ 100$. From $w = \( 6 \, 3 \, 2 \)$ we obtain $Q = 11$ and $v_J = 52 \/ 5$. The initial constraint and positivity tests pass. Theorem 20 gives a solution through the event.

#strong[Counterexample 4. Equating the two powers.] Take $kappa = 0$ on this solution. Substitution in (107), (113), (115) and (116) gives

#numberedeq("119")[$ M = 11 \, #h(2em) E_0 = sqrt(657 \/ 5) \, $]

#numberedeq("120")[$ dot(M) = - 987 \/ 50 \, #h(2em) dot(E)_0 = - 61029 \/ \( 250 sqrt(657 \/ 5) \) . $]

Source power is about −19.74 and geometric power about −21.30. The difference has testable magnitude and sign. It comes from changing directional products. An additive energy offset cannot remove it.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L681")[Launch.initial] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L689")[Launch.triaxial] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L724")[Launch.unequal]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 62　What can one anisotropic event calibrate?
If $v_J > 0$, (114) gives $E_kappa > M$. An independent total reading $E$ would uniquely select the parameter within this response family,

#numberedeq("121")[$ kappa = frac(V^2 v_J - \( E - M \) \( E + M \), 2 V \( E - M \)) . $]

#graphic("control-shear.svg")[Figure 6. Percentage excess over the source at left. Total difference in solid and power difference in dashed at right.]

With the same initial data as §61, changing only $kappa$ gives different totals and powers at fixed gain, geometry and dynamics. The horizontal line on the left is the case of zero spread. It cannot identify the parameter.

Computing the total by (87) and substituting into (121) would test algebraic consistency alone. Absolute physical calibration still needs an independent anisotropic trial.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L771")[Periods.calibrator] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L791")[Periods.separate]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 63　From a cell to a continuous field of rulers
Let $L_t \( x \, v \)$ follow the same material point and direction, with local lapse $N_t \( x \) > 0$. Select six directions at time $t$ using the entire length field. Freeze their labels while differentiating and take

#numberedeq("122")[$ r_j \( t \, x \) = frac(1, N_t \( x \)) frac(d, d s) log L_s \( x \, v_j \)\|_(s = t) . $]

Require positive differentiable lengths on the selected directions. Reconstruct $H$ and form $J$ by (8). Intrinsic curvature and volume measure follow fixed rules applied to the same spatial field. Neither compactness nor asymptotic flatness is assumed.

At each material point use a marked pair. Let baseline, level spacing and number density depend on the whole ruler field, written $b_t \( x \) \, g_t \( x \) \, n_t \( x \)$. Write $i \( x \)$ for the gain from a qualified recorder at one reference time. Predict

#numberedeq("123")[$ m_t \( x \) = b_t \( x \) + \( 53 - 24 sqrt(1 - 2 i \( x \)) \) g_t \( x \) . $]

This is a field of local markers. Transmission and common driving at each point justify (123). Closing all exterior ports may still permit internal exchange. If that disrupts local markers this result cannot be applied directly.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L814")[Rulers.Survey] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L848")[Survey.signal] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L851")[Survey.source] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L444")[Recorder.identity]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 64　From recorded gains to a geometric total
Assume source density $n_t$ times the instrument load and impose the normal constraint. Allow a vacuum constant $Lambda$. Predict the trace, then use measured directional spread,

#numberedeq("124")[$ q_t \( x \) = Lambda + gamma n_t \( x \) m_t \( x \) \, #h(2em) gamma = 8 pi G . $]

#numberedeq("125")[$ cal(E)_t \( i \) = integral frac(sqrt(\( kappa + \| q_t \| \)^2 + v_(J_t)) - kappa, gamma) thin d V_t . $]

#statement[#strong[Theorem 21. Field transfer.] Under §63 at each point, the actual initial record gives $cal(E)_t \( i \) = E_kappa \( t \)$. On a connected open interval, if every material length in every direction has zero time derivative everywhere, then]

#numberedeq("126")[$ E_kappa \( s \) = cal(E)_s \( i \) = cal(E)_t \( i \) = E_kappa \( t \) . $]

#strong[Proof.] Theorems 12 and 14 preserve the gain. Equation (83) identifies each source, so (124) is the actual trace. Equation (125) now equals (87). Zero derivatives fix the entire length field and give zero rates. Curvature, volume and material parameters agree. Any fixed input field gives the middle equality. The outer equalities use actual markers.

Totals take values in the extended nonnegative reals. Equality at infinity gives no finite energy law.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L448")[Recorder.all\_directions] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L453")[Recorder.fixed\_label] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L466")[Recorder.static]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 65　Changing the scan and taking spatial limits
#strong[Scanning.] A measurable position map must push the scan measure to the volume measure. Require constant patches to register their level times volume, additivity on disjoint measurable supports and preservation of increasing nonnegative limits. For measurable readings in (125) every such scan gives the same total.

Apply the first two rules to simple functions, then the third to their limits. Repeated visits without reweighting need not preserve coverage. This independence leaves the slicing, observer and calibration choices in place.

#strong[Finiteness.] Write $A = \| q_t \|$ and set

#numberedeq("127")[$ B = frac(v_(J_t), kappa + sqrt(v_(J_t))) \, #h(2em) B = 0 quad \( v_(J_t) = 0 \) . $]

A comparison of squares gives

#numberedeq("128")[$ \( A + B \) \/ 2 lt.eq gamma thin epsilon_kappa lt.eq A + B . $]

For measurable terms the total is finite precisely when each is integrable. At $kappa = 0$ the directional term is the square root of the spread. With positive calibration it approaches spread divided by calibration at weak signals.

This criterion tests actual data. Conditions for local recovery bound travel times at infinity. They supply no spatial decay for the right side of (128).

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L908")[Survey.scan] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L917")[Survey.finite] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L892")[Survey.static]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 66　The same marker with an infinite total
#strong[Counterexample 5. Infinite static cylinder.] Extend the uniform tube of (57) over the entire real line. Use the marker of §49 with cell volume $L = 3 V_0$ and axial length $L \/ \( 4 pi \)$. Total source per cell is $L$, density is one, the clock advances and the gain is $3 \/ 8$.

Scale both material parameters by the axial virtual stretch, leaving them unchanged under transverse stretch. The axial source derivative is $L$, giving pressure minus one. Both transverse pressures vanish as required by (58).

With $J = "diag" \( 1 \, 0 \, 0 \)$ the trace is one and the spread is $4 \/ 5$. For $gamma = 1 \, Lambda = 0$ each unit of axial length contributes

#numberedeq("129")[$ 4 pi (sqrt(\( kappa + 1 \)^2 + 4 \/ 5) - kappa) > 0 . $]

Integration over growing intervals diverges. Every scan of §65 gives infinity.

Optical distance to infinity is infinite and all rulers stay fixed. The example allows positive local activity and finite-time history recovery. Excluding escape on the exponential tube still leaves the energy convergence problem.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L970")[Boundary.axial] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L977")[Boundary.active] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L1001")[Boundary.cylinder\_test]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 67　The same marker with zero total
#strong[Counterexample 6. Vacuum cancellation.] Take a static flat three-torus of volume $L$. Use the same marker and readings as above. Scale both material parameters proportionally under a relative virtual stretch of any principal direction. All pressures are minus one. Set $gamma = 1 \, Lambda = - 1$. The field equations give

#numberedeq("130")[$ rho + Lambda = 0 \, #h(2em) p_i - Lambda = 0 . $]

The zero Einstein tensor is compatible with a positive non-vacuum source. All rates vanish. Since $J = 0$, density (87) vanishes everywhere and integrates to zero. We still have $I = 3 \/ 8$, a strictly advancing clock and distinct phase rates.

#strong[Three outcomes.] The same marker can accompany a finite positive round total, an infinite noncompact cylinder total or a zero torus total. Geometry and material response are specified in each case and checked against the field equations. The information scalar alone cannot determine magnitude or strict positivity.

The zero case uses the vacuum term and the chosen energy convention. Counting the non-vacuum source alone gives a positive result here. Such a choice changes the physical quantity and needs its own treatment of directional shear and gravitational vacuum fields.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L958")[Boundary.fraction] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L1026")[Boundary.torus\_test] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L683")[Direction.run\_cost]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 68　When the geometric readings are operators
The coupled geometries above put mean sources into classical field equations. A separate measurement theorem is available. Let the six directional readings be self-adjoint operators $X_j$ with trace reading $Q$. Using a positive square root and volume amplitude $D$, define

#numberedeq("131")[$ R = sqrt(kappa^2 upright(bold(1)) + 1 / 6 sum_j X_j^2 + 2 kappa \| Q \|) \, quad \| Q \| = sqrt(Q^2) \, $]

#numberedeq("132")[$ e = omega #h(-1em) (D^(*) \( R - kappa upright(bold(1)) \) D) \/ gamma . $]

Use the six-axis calibration and volume conventions of the main operator experiment. Take the spectral root before expectation, preserving correlations and multiplication order. Putting expectations directly into a classical root changes the observable.

#strong[Readout.] Transmit a distinguishable pair on closed chains satisfying (30). Use the conserved positive gain and inverse readout to synthesize the self-adjoint score of (132). Bias inversion eliminates any four-arm load selected at a visit. Two admissible scans recover their respective totals, with equality when the ruler-derived operator data are fixed.

The theorem covers noncommuting measurements and volume weighting. It supplies no dynamical equation for quantum gravity. Field fluctuations, renormalized stresses and backreaction still require a fuller treatment \[7,8\].

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L741")[Observer.survey] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L655")[Line.decode] · #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L371")[Windows.history]]
]

#pagebreak()

#sheet(14.15pt,12.75pt,22.8pt)[
= 69　Which inputs can be tested separately?
#strong[Ports and response.] Vary external wiring to check bias closure. Joint response also requires checking squares, the standby cost under cancellation and interference. Measurement costs of clocks and relational time have distinct physical backgrounds \[9,10\]. Our standby coefficient needs independent measurement. Clock amplitudes are operators in the joint algebra. Recording stamps remain classical parameters.

#strong[Propagation.] Insert a controllable exterior operation and compare interior scores for a new cross-cut commutator. The model requires a causal path when a detectable effect occurs. Lattice speed estimates and thermodynamic limits have broader treatments \[11,12\]. A serial nearest-neighbor criterion cannot substitute for a field-theoretic propagation theorem.

#strong[Global conditions.] Coverage by an initial slice involves optical geometry and boundary conditions \[13,14\]. Zero net flux says little about access to infinity. The closed example shows the importance of regular constitutive response even without spatial ends.

#strong[Energy.] Record the calibration and observer conventions separately. Reproducing (87) in an independent work experiment is crucial for physical interpretation. A reproducible algebraic relation cannot substitute for this test.
]

#pagebreak()

#sheet(14.15pt,12.75pt,22.8pt)[
= 70　Scope and refutation criteria
#strong[Local.] Theorem 2 bounds a splitting from two wiring trials. It gives no norm estimate for arbitrary unbounded quantum generators. Quantum speed limits often use other observables and assumptions \[15\]. Theorem 14 compares existing strong solutions in the unbounded case.

#strong[Feedback.] At fixed geometry both marked states use a common drive. Conversely, their four-arm readings give the same normal source. The chosen marker family has explicit consistency checks. Nonlinear closure for arbitrary entangled inputs would also need operational consistency and no-signaling tests \[16\].

#strong[Conservation.] Specify the record algebra, preparation class and time domain. A reproducible difference of the sums in a calibrated protocol satisfying the stated conditions would mean that some physical input or measurement model had failed. Applying different coarse grainings to the same input can also break the comparison.

#strong[Generality.] Three issues remain logically distinct. Counterexample 1 tests rates. Examples 2 and 3 test spatial ends and solution uniqueness. Examples 4 through 6 test interpretation, convergence and strict positivity of the total. Omitting time translation and energy conservation as premises supplies none of the missing conditions.
]

#pagebreak()

#sheet(14.15pt,12.75pt,22.8pt)[
= 71　How formal proofs connect the physical steps
#strong[Isolation to history.] The #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L161")[isolation definition] contains path coverage and zero bias. The #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L308")[local bound] uses clock derivatives, projected causal paths, finite cuts and joint positivity. #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L332")[Recovery] also uses the inverse polynomial and the time limit at fixed cutoff. The proofs share local estimates without assuming a global inverse.

#strong[History to source.] An #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L368")[actual recorder] first gives lossless transmission. #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L547")[Laboratory gain] uses common-drive overlap and the pure-state squared-risk optimum. #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L229")[Marker persistence] follows from domain commutation. The #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L492")[two-way test] separately relates information to normalized source.

#strong[Source to energy.] The #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L402")[round] and #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L417")[triaxial forecasts] connect the constraint, material curves and geometric total. The #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L466")[full static theorem] includes a #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L453")[geometric identity at fixed input] and a separate identification of the correct input by actual readings.

#strong[Counterexamples.] The #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L722")[time-resolved check] covers the generator and every cell. #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L749")[Loss] additionally checks limits of partial pulses. #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L577")[Branching] tests a logical restriction on causal scores on another family of closed solutions.
]

#pagebreak()

#sheet(14.15pt,12.75pt,22.8pt)[
= 72　Kernel replay results
Thirteen new Lean modules contain #strong[595 named theorems]. In build order the first six have 46, 53, 34, 37, 60 and 74. The next seven have 64, 62, 16, 25, 41, 65 and 18. The #link("https://github.com/beiyu252/papers/blob/daf4512e1ce9376d48e16d7795d8c803e8b41108/symmetry-order/verification/CONTROL.proofs.md")[proof index] gives source, line and axiom report for each. Module names can differ from namespaces.

The #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/check_control.py")[checker] runs independent finite tests and compiles three prior supplements and thirteen new modules into a temporary directory, treating warnings as errors. It checks transitive axioms for every named theorem against an allowlist.

The #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ControlAudit.lean")[replay program] reads local compiled files as data and presents declarations to a kernel environment preloaded only with upstream dependencies. Combined coverage is #strong[773 project modules, 18,533 declarations and 12,781 theorem constants], including auxiliaries. One identical upstream theorem is replayed under a fresh name. The transitive axioms are classical choice, quotient soundness and propositional extensionality.

The #link("https://github.com/beiyu252/papers/blob/daf4512e1ce9376d48e16d7795d8c803e8b41108/symmetry-order/verification/CONTROL.txt")[run log] contains the reports. Named theorems and kernel constants are different counts and cannot be added. The kernel checks formal statements. It cannot certify hypotheses A through E experimentally.
]

#pagebreak()

#sheet(14.15pt,12.75pt,22.8pt)[
= 73　Checking circularity and counterexamples
#strong[Dependency graph.] Extract dependencies from types and proof bodies, traversing generated declarations. Check 105 roots, 3,855 internal reachability pairs and 54 pairs reaching earlier results. Specify another check of 121 required dependencies for 35 critical results. Check 1,630 exclusions in 39 groups. Retest the three previous supplements.

In test copies change ownership, insert an extra axiom, break six proof chains or insert eight forbidden dependencies. All 16 faults were rejected by the relevant checks. This catches disconnected results and specified reversals of dependency. It cannot decide automatically whether a physical postulate restates a conclusion. Section 71 separates hypotheses and definitions for that reason.

#strong[Independent calculations.] The #link("https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/control_cases.py")[exact cases] use rational arithmetic and symbolic matrices for 6,282 scalar or matrix-entry checks in 96 groups. They distinguish 105 changed predictions in 16 further groups, including omitted clock costs, ignored interference, deleted directional terms, skipped light travel and a common endpoint assigned to both tubes.

Finite cases check constants, signs and illustrations. Analytic arguments and the corresponding Lean statements carry the claims about all times, infinite dimensions and unbounded space.
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 74　Reproduction and figures
Start in the repository verification directory. Use Lean 4.24.0 and the locked mathematics library. On a first run install the Python requirements and build the main library. Run the following there.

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

The #link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/README.en.md")[verification guide] describes the environment and checks. Omitting the Lean flag runs only finite tests and source inventory. Compilation and replay are still needed. The last line of the recorded run should report complete success.

#commands[
```sh
python control_plot.py --check
node check_control.mjs
python check_control_editions.py --pdf
```
]

The #link("https://github.com/beiyu252/papers/blob/daf4512e1ce9376d48e16d7795d8c803e8b41108/symmetry-order/verification/control_plot.py")[plot program] generates all six figures from formulas. Download the #link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/control.html")[interactive experiment] to vary clocks, marker and calibration offline. The #link("https://github.com/beiyu252/papers/blob/daf4512e1ce9376d48e16d7795d8c803e8b41108/symmetry-order/verification/check_control.mjs")[page tests] check its formulas. The #link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/check_control_editions.py")[edition audit] checks bilingual equations, source links, figures and released files. The last test also requires PyMuPDF.

When reproducing a counterexample check which assumptions it meets and which it fails. In particular distinguish the left limit in (71) from ordinary finite-time evolution.
]

#pagebreak()

#sheet(14.15pt,12.75pt,22.8pt)[
= 75　Returning to the three questions
#strong[Can one quantity measure symmetry and order?] Yes, within a specified prediction experiment. Both use improvement in mean squared risk. The four arms change their shares. Conservation depends on how the full dynamics acts on accessible scores. This gives no unique value independent of preparation, observation and scale.

#strong[Does isolation bound interactions and recover history?] Theorem 12 gives a positive answer under specified response, propagation and radial coverage conditions. Theorem 10 gives the sharp spatial criterion for a class of serial protocols. Bias closure alone is insufficient. Histories including geometry require adequate uniqueness of matter evolution even in closed space. Theorem 18 proves an obstruction.

#strong[How can the sum predict energy?] Equation (83) converts marked gains into a source. Equations (89), (113) and (125) give totals for closed round space, triaxial tori and ruler fields. Equation (126) covers static geometry. Directional power also needs virtual work and spatial equations. No time translation or energy conservation has been presumed.

Conservation alone cannot select a unique energy response, guarantee integrability or rule out zero. Each theorem has explicit physical premises and identifiable failure conditions.
]

#pagebreak()

#sheet(14.75pt,14.9pt,27pt,refs:true)[
= References　Geometry and energy
Section 30 uses a product spacetime and §39 uses mean-square estimation. The last two references concern boundary and reference choices in gravitational energy. Equation (87) is the measurement convention proposed here.

#strong[\[1\]] B. Bertotti. Uniform Electromagnetic Field in the Theory of General Relativity. #emph[Physical Review] #strong[116], 1331--1333 (1959). #link("https://doi.org/10.1103/physrev.116.1331")[DOI]

#strong[\[2\]] S. Personick. Application of quantum estimation theory to analog communication over quantum channels. #emph[IEEE Transactions on Information Theory] #strong[17], 240--246 (1971). #link("https://doi.org/10.1109/tit.1971.1054643")[DOI]

#strong[\[3\]] László B. Szabados. Quasi-Local Energy-Momentum and Angular Momentum in General Relativity. #emph[Living Reviews in Relativity] #strong[12], 4 (2009). #link("https://doi.org/10.12942/lrr-2009-4")[DOI]

#strong[\[4\]] J. David Brown, James W. York. Quasilocal energy and conserved charges derived from the gravitational action. #emph[Physical Review D] #strong[47], 1407--1419 (1993). #link("https://doi.org/10.1103/physrevd.47.1407")[DOI]
]

#pagebreak()

#sheet(14.75pt,14.9pt,27pt,refs:true)[
= References　Initial data and backreaction
The first two works give background on low regularity and the gravitational initial value problem. The next two concern stochastic gravity and quantum fields in curved spacetime. Our checks cover specified mean stresses and operator readings.

#strong[\[5\]] John D. Norton. The Dome: An Unexpectedly Simple Failure of Determinism. #emph[Philosophy of Science] #strong[75], 786--798 (2008). #link("https://doi.org/10.1086/594524")[DOI]

#strong[\[6\]] Yvonne Choquet-Bruhat, Robert Geroch. Global aspects of the Cauchy problem in general relativity. #emph[Communications in Mathematical Physics] #strong[14], 329--335 (1969). #link("https://doi.org/10.1007/bf01645389")[DOI]

#strong[\[7\]] Bei Lok Hu, Enric Verdaguer. Stochastic Gravity: Theory and Applications. #emph[Living Reviews in Relativity] #strong[11], 3 (2008). #link("https://doi.org/10.12942/lrr-2008-3")[DOI]

#strong[\[8\]] Stefan Hollands, Robert M. Wald. Quantum fields in curved spacetime. #emph[Physics Reports] #strong[574], 1--35 (2015). #link("https://doi.org/10.1016/j.physrep.2015.02.001")[DOI]
]

#pagebreak()

#sheet(14.75pt,14.9pt,27pt,refs:true)[
= References　Clocks and propagation
Clock costs and travel times are distinct measurements. Our cut estimates concern serial reflection gates, including inverse readout. The equivalence in §26 applies to the specified protocols.

#strong[\[9\]] H. Salecker, E. P. Wigner. Quantum Limitations of the Measurement of Space-Time Distances. #emph[Physical Review] #strong[109], 571--577 (1958). #link("https://doi.org/10.1103/physrev.109.571")[DOI]

#strong[\[10\]] Don N. Page, William K. Wootters. Evolution without evolution: Dynamics described by stationary observables. #emph[Physical Review D] #strong[27], 2885--2892 (1983). #link("https://doi.org/10.1103/physrevd.27.2885")[DOI]

#strong[\[11\]] Elliott H. Lieb, Derek W. Robinson. The finite group velocity of quantum spin systems. #emph[Communications in Mathematical Physics] #strong[28], 251--257 (1972). #link("https://doi.org/10.1007/bf01645779")[DOI]

#strong[\[12\]] Bruno Nachtergaele, Anna Vershynina, Valentin Zagrebnov. Lieb-Robinson bounds and existence of the thermodynamic limit for a class of irreversible quantum dynamics. #emph[Entropy and the Quantum II, Contemporary Mathematics] #strong[552], 161--175 (2011). #link("https://doi.org/10.1090/conm/552/10916")[DOI]
]

#pagebreak()

#sheet(14.75pt,14.9pt,27pt,refs:true)[
= References　Causality and speed bounds
These works treat static geometry, choices of dynamics without global hyperbolicity, quantum speed limits and no-signaling. They provide background. The present isolation condition, responses and counterexamples are specified or derived in the text.

#strong[\[13\]] Miguel Sánchez. On the geometry of static spacetimes. #emph[Nonlinear Analysis: Theory, Methods & Applications] #strong[63], e455--e463 (2005). #link("https://doi.org/10.1016/j.na.2004.09.009")[DOI]

#strong[\[14\]] Akihiro Ishibashi, Robert M Wald. Dynamics in non-globally-hyperbolic static spacetimes: II. General analysis of prescriptions for dynamics. #emph[Classical and Quantum Gravity] #strong[20], 3815--3826 (2003). #link("https://doi.org/10.1088/0264-9381/20/16/318")[DOI]

#strong[\[15\]] Sebastian Deffner, Steve Campbell. Quantum speed limits: from Heisenberg's uncertainty principle to optimal quantum control. #emph[Journal of Physics A: Mathematical and Theoretical] #strong[50], 453001 (2017). #link("https://doi.org/10.1088/1751-8121/aa86c6")[DOI]

#strong[\[16\]] Christoph Simon, Vladimír Bužek, Nicolas Gisin. No-Signaling Condition and Quantum Dynamics. #emph[Physical Review Letters] #strong[87], 170405 (2001). #link("https://doi.org/10.1103/physrevlett.87.170405")[DOI]
]
