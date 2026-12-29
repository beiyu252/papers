// Reference clocks, spatial limits and gravitational energy v5.5. Typst 0.15.2 with the nine calibration-*.svg figures.
#let zh = false
#set document(title: "Reference clocks, spatial limits and gravitational energy", keywords: ("Quantum measurement","Gravity","Information","Lean","称序守恒"), date: none)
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



#sheet(13.8pt,12.05pt,20.5pt)[
#show heading.where(level:1):it=>head(it.body)
= Reference clocks, spatial limits and gravitational energy
#deck[From identifiable histories to measurable power]

#version[Preprint　·　Symmetry--order conservation, calibration supplement 5.5　·　29 December 2026]

#strong[Abstract.] Two clocks under common feedback can remain distinct yet become increasingly hard to tell apart. Three co-driven references yield a continuous, conserved reading separating their histories. We encode it in quantum marks and receive it on an infinite array. Uniform tightness of detector weights exactly characterizes immunity to a class of receding signals.

A doubling test fixes the remaining force parameter. With material and normal constraints, the gain predicts static conservation and a directional law. Closed solutions with identical scales, rates and gains can have opposite powers. Slicing still matters.

#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/paper.en.md")[Paper]　#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/NETWORK.en.md")[Network supplement]　#link("https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/CALIBRATION.proofs.md")[Proofs]　#link("https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/calibration.html")[Lab]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 1　Three obstacles to a physical prediction
Three examples in the #link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/NETWORK.en.md")[network supplement] pose different problems.

#strong[Merging histories.] Without a current response law two smooth gravitational histories can agree on a whole interval. Common interference feedback restores uniqueness. Distinct solutions may still approach each other arbitrarily closely. Can a continuous comparison based on current readings retain their difference?

#strong[Remote flashes.] Each fixed station eventually goes quiet, while successively more distant stations can keep seeing a signal. Which limit reaches a physical receiver?

#strong[Energy calibration.] Balances with the same normal calibration can assign different work to shear. Can another local test select a balance? What permits inference of the total and its rate from the measured gains?

Each answer has its own premises. Time-translation symmetry, energy conservation and asymptotic flatness are left open.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SmoothLoss.lean#L165")[Moving.loss] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FarNoise.lean#L254")[Lattice.nonuniform] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L193")[Needle.reference\_matters]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 2　Measurements and the system boundary
Use $c = ℏ = 1$ and signature $\( - \, + \, + \, + \)$. In the energy models also set $8 pi G = 1$ and $Lambda = 0$. Rest means every directional length at the same material label is constant.

#strong[Isolation.] Set external drives to zero and exclude entry into finite regions from spatial ends in finite time. Local loads include the quantum apparatus, controller, clock and interference terms. The same stress source contributes to the geometry equations.

#strong[Three additional tests.] Drive the references with the same response equation. Transport reception weights only along reachable paths. Double both loads on the balance and measure the direction again. Each test can fail independently.

These proposals can be falsified. Closing the ports does not establish them. Quantum readings use specified operator algebras. Gravity uses explicit classical metrics and source responses.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ElasticClock.lean#L183")[Elastic.local\_rate] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L658")[Array.history] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/DriftingArray.lean#L203")[Rig.strength] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L129")[Family.measured]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 3　Two readings at one material rod
Use the doubly infinite cylinder of the network supplement with unit two-sphere sections. In the calibrated axial material coordinate $xi$ the metric, lapse and carrier density are

#numberedeq("1")[$ d s^2 & = - N^2 d t^2 + d xi^2 + d Omega^2 \,\ N^2 & = 1 + \( xi - z \( t \) \)^2 \, quad n = N^(- 4) . $]

The stress and curvature equations of §§56--60 of that supplement yield these fields. At one rod measure the axial gradient of number density and the current $j$. Then

#numberedeq("2")[$ xi + frac(partial_xi n, 4 n^(3 \/ 2)) = z \( t \) \, #h(2em) j \/ n = dot(z) \( t \) . $]

Differentiation gives the first formula. The second uses continuity of carrier number and the causal speed bound to exclude a spatially constant residual current. A single station therefore supplies position and velocity.

Use a fixed material ruler to express signed position as real phase in unit length. Keep the turn count, allowing excursions over any number of periods.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LineField.lean#L83")[Meridian.shape] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LineField.lean#L167")[LineField.local\_phase] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L78")[Carriers.velocity] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L98")[Carriers.identifies]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 4　A testable common drive
#strong[Proposal R. Co-driven references.] Require the two positions compared and three reference positions to follow the same two-port law. Outputs are positive and sum to one. The position response is their difference and obeys

#numberedeq("3")[$ dot(z) = F \( t \, z \) \, quad F \( t \, z \) = A \( t \) + B \( t \) cos z + C \( t \) sin z . $]

Each port comes from a quadratic form in two real arm amplitudes, including a cross term. Expanding half-angle squares gives (3). The coefficients may change with time.

Let $k_t \( z \) = partial_z F \( t \, z \) \/ 2$. Two shifted readings give

#numberedeq("4")[$ k_t \( z \) = frac(F \( t \, z + pi \/ 2 \) - F \( t \, z - pi \/ 2 \), 4) \, quad \| k_t \( z \) \| < 1 / 2 . $]

We study realized differentiable trajectories. References can be repeat calibrations of the response equation. Installing five physical devices in one spacetime requires another check of their combined stress.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L34")[Port.phase] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L59")[Drive.shift] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhaseChord.lean#L38")[harmonic] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhaseChord.lean#L26")[small]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 5　Evolution of a half-angle sine
For two trajectories $x \, y$ obeying (3) define the signed half-chord

#numberedeq("5")[$ h \( x \, y \) = sin \( \( x - y \) \/ 2 \) . $]

#statement[#strong[Lemma 1. Multiplicative evolution.] Under the common drive,]

#numberedeq("6")[$ frac(d, d t) h \( x \, y \) = \[ k_t \( x \) + k_t \( y \) \] h \( x \, y \) . $]

#strong[Proof.] At a fixed time put $m = \( x + y \) \/ 2 \, med d = \( x - y \) \/ 2$. The addition formulas give

#numberedeq("7")[$ \( F \( t \, x \) - F \( t \, y \) \) \/ 2 & = \( - B sin m + C cos m \) sin d \,\ k_t \( x \) + k_t \( y \) & = \( - B sin m + C cos m \) cos d . $]

Multiplying the first expression by $cos d$ gives the time derivative. Multiplying the second by $sin d$ gives the same result.

No division by the chord occurs. Zero chord causes no algebraic singularity. The constant term $A$ cancels between trajectories. The argument compares responses at the same time only.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhaseChord.lean#L30")[chord] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhaseChord.lean#L34")[rate\_bound] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhaseChord.lean#L51")[identity] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhaseChord.lean#L70")[change]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 6　How much can separation shrink?
#statement[#strong[Theorem 2. Separation in finite time.] Write $h_t = h \( x \( t \) \, y \( t \) \)$. At any two times,]

#numberedeq("8")[$ e^(- \| t - s \|) \| h_s \| lt.eq \| h_t \| lt.eq e^(\| t - s \|) \| h_s \| . $]

#strong[Proof.] The coefficient in (6) has magnitude at most one. Apply Grönwall\'s inequality forward against the zero solution. Reverse time using $- t$. The coefficient changes sign with the same bound. Interchanging times gives the lower estimate.

An initially nonzero chord stays nonzero at each finite time. This uses neither conserved energy nor a time-independent drive. The lower bound deteriorates with elapsed time.

The real positions also preserve strict order. A reversal would require equality at an intermediate time by continuity. The two-sided estimate in Theorem 33 of the network supplement then forces identical histories, contradicting the earlier strict order.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhaseChord.lean#L80")[bound] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhaseChord.lean#L109")[persistent] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhaseChord.lean#L117")[ordered] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhaseChord.lean#L135")[turns]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 7　Why keep a turn count?
Different material positions separated by a turn give the same periodic readings. The differential equation respects the same translation. If $x$ solves (3), so does $x + 2 pi$.

#statement[#strong[Lemma 3. The turn threshold is preserved.] One can determine at any instant whether the separation is less than one turn,]

#numberedeq("9")[$ \| x \( s \) - y \( s \) \| < 2 pi quad arrow.l.r.double quad \| x \( t \) - y \( t \) \| < 2 pi . $]

#strong[Proof.] The left side amounts to two strict inequalities,

#numberedeq("10")[$ x \( s \) < y \( s \) + 2 pi \, #h(2em) y \( s \) < x \( s \) + 2 pi . $]

Apply order preservation from §6 to each pair of trajectories. Interchange the times for the converse. Equality at the boundary persists by uniqueness of the translated trajectory.

One can thus compare the signed position rulers now and apply a separate one-turn threshold. This comparison uses present positions without consulting a stored path.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhaseChord.lean#L117")[ordered] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhaseChord.lean#L129")[next] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhaseChord.lean#L135")[turns] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhaseChord.lean#L142")[nearby]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 8　Using three reference positions
Choose three reference trajectories with the same drive. Denote their current positions by $a \, b \, c$. At initial calibration check

#numberedeq("11")[$ h \( a \, b \) h \( a \, c \) h \( b \, c \) eq.not 0 . $]

Theorem 2 preserves this condition. For a test position $x$ combine simultaneous chord measurements into two real amplitudes,

#numberedeq("12")[$ X_x = h \( x \, a \) h \( b \, c \) \, #h(2em) Y_x = h \( x \, b \) h \( a \, c \) . $]

#strong[Operational meaning.] Each product includes the test position and each reference exactly once. An individual arm can vanish. We next prove that simultaneous zeros are impossible. A common phase convention fixes amplitude signs.

This construction is related to phase cross-ratio invariants under common sinusoidal driving \[1--3\]. Normalizing both amplitudes together retains orientation and avoids division by one potentially vanishing arm.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ChordDetector.lean#L33")[Reference] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L39")[Standards] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L53")[Standards.frame] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ChordDetector.lean#L44")[Reference.X]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 9　The two amplitudes cannot vanish together
Expanding the half-angle sine gives an identity for any four positions,

#numberedeq("13")[$ h \( x \, a \) h \( y \, b \) - h \( y \, a \) h \( x \, b \) = h \( x \, y \) h \( a \, b \) . $]

#statement[#strong[Lemma 4. Nondegeneracy.] For every real $x$ condition (11) gives]

#numberedeq("14")[$ R_x = sqrt(X_x^2 + Y_x^2) > 0 . $]

#strong[Proof.] Use (13) to compute the determinant

#numberedeq("15")[$ X_x Y_y - X_y Y_x = h \( x \, y \) h \( a \, b \) h \( b \, c \) h \( a \, c \) . $]

Choose $y = x + pi$. The first factor is minus one, and every other factor is nonzero. If $R_x = 0$ the left side must vanish, a contradiction.

Only positivity at individual trials has been established. A degenerating reference triple may lead to arbitrarily small denominators. Rescaling a small signal to unit length may demand increasing instrument precision.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ChordDetector.lean#L24")[square] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ChordDetector.lean#L51")[Reference.area] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ChordDetector.lean#L57")[Reference.positive] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ChordDetector.lean#L70")[Reference.live]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 10　Removing common amplification
Evolve $x \, a \, b \, c$ with the common drive. Write

#numberedeq("16")[$ K_x = k_t \( x \) + k_t \( a \) + k_t \( b \) + k_t \( c \) . $]

#statement[#strong[Lemma 5. Common rate.] The chord equation and product rule give]

#numberedeq("17")[$ dot(X)_x = K_x X_x \, #h(2em) dot(Y)_x = K_x Y_x \, #h(2em) dot(R)_x = K_x R_x . $]

Each product uses every position once, which gives the first two identities. Differentiate $R_x^2$ and use Lemma 4 for the last one.

#strong[Corollary 6. Invariant direction.] Differentiate both quotients. The first numerator is $K_x X_x R_x - X_x K_x R_x = 0$. The second cancels in the same way. Hence

#numberedeq("18")[$ u \( x \) = R_x^(- 1) \( X_x \, Y_x \) \, #h(2em) dot(u) \( x \) = 0 . $]

Four of the five current positions determine this reading. Normalization uses the current reference positions throughout, without substituting values saved at calibration.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L61")[Standards.factor] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L64")[Standards.first\_arm] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L71")[Standards.second\_arm] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L23")[normalized]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 11　A dark port with a one-turn threshold
For the two real unit vectors $u \( x \) \, u \( y \)$ measure squared differences and sums,

#numberedeq("19")[$ D \( x \, y \) = frac(norm(u \( x \) - u \( y \))^2, 4) \, #h(2em) L \( x \, y \) = frac(norm(u \( x \) + u \( y \))^2, 4) . $]

The parallelogram identity makes these nonnegative readings sum to one. Use the material rulers for the one-turn test of real position difference.

#strong[Definition 1. Reference contrast.]

#numberedeq("20")[$ d \( x \, y \) = cases(delim: "{", D \( x \, y \) \, & \| x - y \| < 2 pi \,, 1 \, & \| x - y \| gt.eq 2 pi .) $]

#statement[#strong[Proposition 7. Continuous junction.] Contrast is continuous for each fixed nondegenerate reference triple.]

#strong[Proof.] Lemma 4 keeps both denominators nonzero. At a separation of one turn both half-angle sines reverse sign. Thus $u \( x \) = - u \( y \)$ and the dark-port reading already equals one. The pieces agree along the entire boundary.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ChordDetector.lean#L72")[Reference.unit] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ChordDetector.lean#L79")[Reference.counts] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ChordDetector.lean#L99")[Reference.spin] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ChordDetector.lean#L149")[Reference.stable]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 12　Continuous conservation and separation
#statement[#strong[Theorem 8. Reference comparison.] Take two differentiable histories under a common drive with references satisfying (11). Contrast (20) is symmetric, lies between zero and one and satisfies]

#numberedeq("21")[$ d_s = d_t \, #h(2em) d_s = 0 med arrow.l.r.double med x = y med upright("on ") bb(R) . $]

#strong[Proof.] Lemma 3 preserves the branch of the threshold test. At or beyond the threshold both readings equal one. Otherwise Corollary 6 fixes both directions, preserving the length of their difference. Symmetry and bounds follow from (19).

A zero is inside the threshold. The unit vectors coincide, so (15) vanishes. Three nonzero reference factors force zero chord. Within $\| x - y \| < 2 pi$ the real positions must coincide. Two-sided uniqueness gives equality throughout. The converse is immediate.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ChordDetector.lean#L130")[Reference.separates] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L78")[Standards.outputs] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L92")[Standards.conserved] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L104")[Standards.equal]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 13　Resolving the line at a single rod
In two gravitational fields of §3 check (2) with density and current. Each history needs the feedback law at only one fixed station. The stations may differ. The reference triple shares the drive.

#statement[#strong[Theorem 9. Field equivalence test.] Compute signed positions by (2) at any two stations and apply (20). The result is independent of stations and comparison time. At a common station,]

#numberedeq("22")[$ d = 0 quad arrow.l.r.double quad \( N \, N_xi \, N_(xi xi) \, n \, j \)_1 = \( N \, N_xi \, N_(xi xi) \, n \, j \)_2 $]

as functions over the full spacetime.

#strong[Proof.] Position reconstruction eliminates the station. Theorem 8 gives equality of the entire position histories. Differentiate to recover equal velocities. Equations (1), (2) and spatial derivatives reconstruct every listed field. Equal densities and gradients give the converse.

The criterion makes no claim about additional microscopic degrees of freedom.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L122")[Standards.local\_comparison] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L127")[Standards.entire] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L132")[Standards.physical] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L130")[Carriers.all\_times]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 14　Counterexample 1. Closing trajectories
Take port outputs $1 \/ 2 plus.minus sin z \/ 4$. Both are positive. Thus $dot(z) = sin z \/ 2$. For initial parameter $k > 0$ consider

#numberedeq("23")[$ z_k \( t \) = 2 arctan \( k e^(t \/ 2) \) . $]

Write $r = k e^(t \/ 2)$. We obtain

#numberedeq("24")[$ dot(z)_k = frac(r, 1 + r^2) = 1 / 2 sin z_k . $]

The trajectories $z_1 \, z_2$ are distinct at every finite time but both approach $pi$. Their real separation therefore vanishes in the limit.

#statement[#strong[Proposition 10. Two-position obstruction.] Suppose a time-independent function $f \( x \, y \)$ is continuous at $\( pi \, pi \)$ with value zero and $f \( z_1 \( t \) \, z_2 \( t \) \)$ is constant. Then its value on these distinct histories is always zero.]

#strong[Proof.] Take the limit at positive infinity using continuity, then use uniqueness of the limit of a constant function. Continuity at just one point suffices.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosingClocks.lean#L25")[Closing.read] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosingClocks.lean#L58")[Closing.flow] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosingClocks.lean#L81")[Closing.separate] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosingClocks.lean#L87")[Closing.approaching]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 15　The same pair with three references
Take $a = 0 \, med b = pi \, med c = z_1$. The first two are constant solutions. At every finite time all three reference chords are nonzero. Substitute in (12) and normalize by the positive length,

#numberedeq("25")[$ u \( z_k \) = frac(\( k \, 1 \), sqrt(1 + k^2)) \, #h(2em) d \( z_1 \, z_2 \) = 1 / 2 \( 1 - 3 \/ sqrt(10) \) . $]

#graphic("calibration-phase.svg")[Figure 1. The phases approach each other under common feedback. At right compare the shrinking gap with ten times the reference contrast.]

Equation (25) is consistent with Proposition 10. The reading also depends on the current references. As $t$ increases the third standard approaches the second. The signal used in normalization weakens.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosingClocks.lean#L100")[Closing.obstruction] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosingClocks.lean#L107")[Closing.references] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosingClocks.lean#L127")[Closing.comparison] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosingClocks.lean#L137")[Closing.instability]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 16　Continuity does not guarantee uniform precision
#strong[Corollary 11. No uniform tolerance.] There exists a fixed $epsilon.alt > 0$ such that for every $delta > 0$ some finite time $t$ satisfies

#numberedeq("26")[$ \| z_1 \( t \) - z_2 \( t \) \| < delta \, #h(2em) d_t \( z_1 \( t \) \, z_2 \( t \) \) gt.eq epsilon.alt . $]

#strong[Proof.] Use the positive constant in (25) for $epsilon.alt$. Equation (23) gives a phase gap tending to zero. The required time follows from the definition of convergence.

There is no single error threshold valid for all realized frames. Each fixed frame still satisfies Proposition 7. A common lower bound on signal denominators would exclude late stages of this example. It would require further assumptions about sensitivity and resources.

In what follows exact identities are distinct from finite-precision readouts. Identifiability alone gives no repetition count for an experiment.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ChordDetector.lean#L149")[Reference.stable] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosingClocks.lean#L95")[Closing.closer] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosingClocks.lean#L137")[Closing.instability]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 17　Logical dependencies of the comparison
#strong[Source of the response.] Equation (3) is an independently testable constitutive relation at the ports, allowing time-dependent drives. It has no balance, energy or quantum gain input. Different drives can already defeat the cancellation in (6).

#strong[Do the standards store a past?] Equation (12) uses current rulers and references. Equation (20) adds the turn test. Common drive and initial nondegeneracy can be checked separately. Preservation of a difference follows from response measurements and dynamics.

#strong[Why quantum marks?] The dimensionless comparison $d$ concerns two fields. It has yet to specify how much information reaches one station. We next encode it in two preparations and optimize scores on an accessible operator algebra before transmitting the result.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L98")[Carriers.identifies] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L127")[Standards.entire] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L132")[Standards.physical] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L109")[Standards.detectable]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 18　Two gains in one unit
Use two equiprobable preparations $rho \, sigma$ for labels $+ 1 \, - 1$. For self-adjoint score $B$ define signal and quadratic cost by

#numberedeq("27")[$ ell \( B \) = \( rho - sigma \) \( B \) \/ 2 \, quad Q \( B \) = \( rho + sigma \) \( B^2 \) \/ 2 . $]

With nonnegative joint cost $m$ the gain on two arms is

#numberedeq("28")[$ F_m \( B \, C \) = \[ 2 ell \( B \) - Q \( B \) - m Q \( C \) \] \/ 2 . $]

#strong[Definition 2. Symmetry and order.] Symmetry information $S$ is the optimum on equal scores at mirror labels with $B = C$. Order information $O$ is the infimum over these baselines of the best improvement by unrestricted correction.

The optimizations are separate, both measuring improvement in mean squared error. Corrections cover the entire score space. By Theorem 2 of the network supplement,

#numberedeq("29")[$ S + O = I = 1 / 2 sup_B \[ 2 ell \( B \) - Q \( B \) \] . $]

This identity holds at one time. Conservation across times still requires proof.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L47")[Hybrid.gain] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L81")[Hybrid.split] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L77")[Hybrid.amount] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L129")[Family.measured]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 19　Apparatus, controller and clock in the cost
Denote squared amplitude by $\[ a \] = a^(*) a$. Let $d_0 \, c_0 \, k_0$ be apparatus, controller and clock amplitudes, $U$ the working reflection and $u gt.eq 0$ a standby parameter. The operating circuit measures

#numberedeq("30")[$ T = \[ d_0 \] + \[ c_0 + U k_0 \] + u \( u + 2 \) \[ U k_0 \] . $]

The combined square includes two cross products. Geometry and circuit together give the cost in the contact state $omega$,

#numberedeq("31")[$ m = omega \[ \( X + lambda T + alpha upright(bold(1)) \)^2 \] + R \, #h(2em) R gt.eq 0 . $]

Here $X$ is a self-adjoint geometric reading and $R$ an independent dispersion. One can use the normal trace $X = q upright(bold(1))$ and directional dispersion $R = v$. Settings may select linear combinations of arm readings.

Expectations and responses to virtual extensions give model densities and stresses. The quadratic cost also retains fluctuations. Replacing arms by independent classical means can change it.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L195")[Meter.sum\_channels] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L74")[Meter.coherent] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L122")[Family.price] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L126")[Family.nn]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 20　Preparing two rays from the dark reading
Take the common vector $Z$ from (99) of the network supplement and local modes $e_0 \, e_1$. These form an orthonormal triple. With $d$ the current contrast, prepare two rays in a shared phase convention,

#numberedeq("32")[$ psi_i = sqrt(1 - d \/ 2) thin Z + sqrt(d \/ 2) thin e_i \, #h(2em) i = 0 \, 1 . $]

#statement[#strong[Proposition 12. Marker weight.] For the projection $P$ along $Z$,]

#numberedeq("33")[$ P psi_0 = P psi_1 \, quad p = norm(P psi_i)^2 = chevron.l psi_0 \, psi_1 chevron.r = 1 - d \/ 2 . $]

Expand the inner product. The residual vectors are orthogonal. This preparation fixes the relative overlap as a nonnegative real number, avoiding a sign inference from magnitude.

Both endpoints are allowed. For $d = 0$ the preparations coincide. At $d = 1$ each ray has half its weight on the common mode. Even at saturation the rays overlap.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockCode.lean#L24")[encode] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockCode.lean#L32")[fraction] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/WeightedMarker.lean#L47")[PairSource.common] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/WeightedMarker.lean#L55")[PairSource.marked]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 21　Access to an optimal score
#statement[#strong[Theorem 13. Access at the interface.] Write $P_i$ for the rank-one projections along $psi_i$. The lattice algebra contains the optimal score $B_(*) = P_0 - P_1$. The accessible sum of the gains is]

#numberedeq("34")[$ I = F \( d \) = 1 / 2 \( 1 - p^2 \) = d \/ 2 - d^2 \/ 8 . $]

#strong[Proof.] Set $C_i = \| psi_i chevron.r chevron.l e_0 \|$. The lattice algebra contains columns for the local modes and the common vector, the latter by norm convergence of finite truncations. Thus $C_i$ belongs to the lattice algebra. So do both projections,

#numberedeq("35")[$ P_i = C_i C_i^(*) . $]

The difference implements an optimum of the full experiment. Apply the quadratic loss result in Lemma 46 of the network supplement and insert the marker weight.

This converts history contrast into a measurable gain. Here the one-variable $F \( d \)$ denotes the encoding function, distinct from the two-argument drive response.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/WeightedMarker.lean#L67")[PairSource.column] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/WeightedMarker.lean#L72")[PairSource.accessible] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/WeightedMarker.lean#L82")[PairSource.information] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L159")[Port.implement]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 22　Error in the quantum code
#statement[#strong[Lemma 14. Two-sided error bounds.] For $0 lt.eq x \, y lt.eq 1$,]

#numberedeq("36")[$ frac(\| x - y \|, 4) lt.eq \| F \( x \) - F \( y \) \| lt.eq frac(\| x - y \|, 2) . $]

Indeed the difference is $\( x - y \) \( 4 - x - y \) \/ 8$ with the second factor between two and four. With $F \( 0 \) = 0 \, F \( 1 \) = 3 \/ 8$ we get

#numberedeq("37")[$ d \/ 4 lt.eq I lt.eq 3 \/ 8 \, #h(2em) d = 2 \( 1 - sqrt(1 - 2 I) \) . $]

A quantum information error $delta$ entails a contrast error of at most $4 delta$. This compares two valid readings within the encoding range.

#strong[Scope.] This bound does not extend to raw phases in §16. The conversion from phases to contrast still uses the normalized frame of references. Lemma 14 controls only the conversion between contrast and quantum gain.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockCode.lean#L38")[modulus] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockCode.lean#L49")[nonnegative] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockCode.lean#L77")[Trial.observed] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockCode.lean#L83")[Trial.identifies]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 23　Source spectroscopy on two levels
Use four-arm marking and two separately measured parameters $b gt.eq 0 \, g > 0$. Equations (175)--(177) of the network supplement give the levels of $P$ and its complement as $b + 29 g \, b + 53 g$. Both rays yield

#numberedeq("38")[$ M = p \( b + 29 g \) + \( 1 - p \) \( b + 53 g \) = b + \( 29 + 12 d \) g . $]

#graphic("calibration-code.svg")[Figure 2. Common probability and total gain at left. Normalized source at right with the midpoint at contrast one half.]

The attainable interval is $\[ b + 29 g \, b + 41 g \]$. Positivity follows from the specific levels. An absent apparatus or a material outside this calibration has no such guaranteed lower bound.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/WeightedMarker.lean#L90")[PairSource.normal] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockCode.lean#L101")[Trial.load] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockEnergy.lean#L48")[Trial.spectroscopy] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockEnergy.lean#L52")[Trial.strict]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 24　From identifiable fields to conserved gain
#statement[#strong[Theorem 15. Conservation of co-driven marks.] Under Theorem 8 prepare (32) separately at any two times. Allow different operating levels and scoring costs. The full marking trials give]

#numberedeq("39")[$ S_s + O_s = F \( d_s \) = F \( d_t \) = S_t + O_t . $]

Each sum is strictly positive exactly when the histories differ.

#strong[Proof.] Use all four sensing arms in (31). Optimizing as in (29) gives Theorem 13. The middle equality is conservation of geometric contrast from the local response. Lemma 14 and Theorem 8 settle the zero test.

Eliminate the later contrast for an independent prediction,

#numberedeq("40")[$ M_t = b_t + \( 53 - 24 sqrt(1 - 2 \( S_s + O_s \)) \) g_t . $]

This compares two preparations. Transport of a single preparation on the realized network still needs checking.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockCode.lean#L77")[Trial.observed] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockCode.lean#L83")[Trial.identifies] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockCode.lean#L96")[Trial.conserved] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockCode.lean#L106")[Trial.transfer]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 25　Distinct roles of mark and supply
On one selected geometry use the realized pulse array of §§81--84 of the network supplement. Let $n \, j$ index step and link, and $i = 0 \, 1$ select the supply. Feed both marks being compared through the same realized channel.

#statement[#strong[Theorem 16. Full terminal readout.] For each lattice entrance and setting,]

#numberedeq("41")[$ I_(i n j) \( t \) = F \( d_t \) = F \( d_0 \) . $]

#strong[Proof.] Pullback on the network is invertible and preserves squares. Both marks have the same geometric label. Proposition 12 and Theorem 13 remove the entrance restriction. Finish with Theorem 15.

#strong[Physical boundary.] The supply helps determine pulses and spacetime response. Marks interrogate this realized channel. Replacing the supply by marks with different weights requires recomputing the source and checking the field equations. Equation (41) alone does not establish that substitution.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SelfConsistent.lean#L84")[Instrument.complete] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockTerminal.lean#L32")[Trial.receives] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockTerminal.lean#L42")[Trial.intact] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockEnergy.lean#L65")[Trial.universal]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 26　What does a zero reading exclude?
#statement[#strong[Theorem 17. Terminal zero test.] On the fields in Theorem 9 use one reference triple to prepare (32) and transmit on one channel. At any time, step and link the terminal sum vanishes exactly when all five fields in (22) agree throughout spacetime.]

#strong[Proof.] By (41) and Lemma 14,

#numberedeq("42")[$ I_(i n j) \( t \) = 0 med arrow.l.r.double med d_t = 0 . $]

Measure twice at one material rod and apply Theorem 9. Any choice of rod gives the same answer.

#strong[Corollary 18. Source transfer.] Inserting a terminal sum in (40) recovers the marked source at any admissible later levels,

#numberedeq("43")[$ M_t = b_t + (53 - 24 sqrt(1 - 2 I_(i n j) \( s \))) g_t . $]

This result uses geometric history, quantum preparation and reception together. We connect the source to field equations after §39.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BulkLaw.lean#L26")[Standards.prepare] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BulkLaw.lean#L28")[Standards.measured] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BulkLaw.lean#L33")[Standards.complete] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockEnergy.lean#L60")[Trial.transports]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 27　Pointwise limits and a moving flash
#statement[#strong[Proposition 19. Spatial limits of the shares.] Fix the trial histories and references. Write $I = F \( d_0 \)$. With the four-arm fluctuation cost $m_(n j)$ at a contact,]

#numberedeq("44")[$ S_(n j) = frac(I, 1 + m_(n j)) \, #h(2em) O_(n j) = frac(I m_(n j), 1 + m_(n j)) . $]

As in Theorem 52 of the network supplement, equal labels give the full gain in the mirror experiment. Both shares of the original supply trial scale by $I \/ \( 3 \/ 8 \)$. Thus at each fixed site the eventual pair is $\( I \, 0 \)$. But along

#numberedeq("45")[$ n = 2 l + 2 \, #h(2em) j = 2^n \, #h(2em) l arrow.r oo \, $]

the pair tends to $\( 0 \, I \)$. For $I > 0$ spatial convergence is nonuniform.

Even changing preparation times and levels at every step preserves the sum in (44) for fixed trial histories and references. A reception limit calls for a sampling rule.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockTerminal.lean#L46")[Trial.factors] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockTerminal.lean#L68")[Trial.spatial] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockScanner.lean#L53")[Trial.interval] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockScanner.lean#L68")[Trial.off]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 28　Specifying the reception weights
On countably many sites a detector has weights $p \( j \)$ with $sum_j p \( j \) = 1$ and nonnegative entries. For $0 lt.eq f \( j \) lt.eq 1$ define the normalized reception and tail probability

#numberedeq("46")[$ P \[ f \] = sum_(j gt.eq 0) p \( j \) f \( j \) \, #h(2em) T_P \( k \) = P \[ upright(bold(1))_({ j gt.eq k }) \] . $]

Each summand is bounded by its weight, ensuring convergence. A single-station detector is a point mass $delta_j$. For one fixed detector, convergence of the weight sum gives $T_P \( k \) arrow.r 0$.

Now allow the detector to vary with the step. $P_n$ can describe random selection of one station or normalized averaging across several stations. Both experiments give the same expectation.

Work is integrated over proper volume, whose total weight may be infinite. Probability normalization here applies to reception experiments only. It cannot replace the energy integral.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTails.lean#L31")[Sampling.Detector] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTails.lean#L42")[Detector.exists\_sum] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTails.lean#L55")[Detector.const] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTails.lean#L99")[Detector.sample]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 29　One finite region for all detectors
#strong[Definition 3. Uniform tightness.] For each $epsilon.alt > 0$ some integer $k$ works at every step,

#numberedeq("47")[$ sup_n T_(P_n) \( k \) < epsilon.alt . $]

This is tightness on a countable discrete space. Individual tails tend to zero, yet there may be no common $k$. A constant detector sequence is automatically tight. For broader background see \[4\].

#strong[Reception test.] For every family $0 lt.eq f_n \( j \) lt.eq 1$ require

#numberedeq("48")[$ (forall j \, med lim_(n arrow.r oo) f_n \( j \) = 0) arrow.r.double lim_(n arrow.r oo) P_n \[ f_n \] = 0 . $]

#statement[#strong[Theorem 20. Exact criterion.] Equations (47) and (48) are equivalent. Sufficiency controls a finite region and its tail separately. Necessity constructs a signal moving with the detectors.]

The formal version bounds every $n$ strictly. Halving the tolerance gives the supremum version (47).

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTest.lean#L24")[Sampling.tight] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTest.lean#L26")[Sampling.detects] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTest.lean#L31")[Sampling.fixed] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTails.lean#L80")[Detector.normal]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 30　Sufficiency and a practical estimate
Fix a detector $P$ and threshold $k$. If signals at the first $k$ sites are all at most $a gt.eq 0$, then

#numberedeq("49")[$ 0 lt.eq P \[ f \] lt.eq a + T_P \( k \) . $]

#strong[Proof.] At every site $f \( j \) lt.eq a + upright(bold(1))_({ j gt.eq k })$. Multiply by the weights and sum. The constant contributes exactly $a$.

Given error $epsilon.alt > 0$, use tightness to choose $k$ making the tail weight of every detector less than $epsilon.alt \/ 2$. Pointwise convergence supplies a common late step for the finite set of sites. From then on (49) gives

#numberedeq("50")[$ P_n \[ f_n \] lt.eq epsilon.alt \/ 2 + T_(P_n) \( k \) < epsilon.alt . $]

This proves sufficiency. In practice measure the largest residual on a finite region and add an independently bounded tail. No detailed signal values beyond the region are needed.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTails.lean#L50")[Detector.compare] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTails.lean#L64")[Detector.truncate] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTest.lean#L36")[Sampling.stable]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 31　Necessity via a binary probe
Suppose uniform tightness fails. Fix $epsilon.alt > 0$ and choose for every $k$ a step $u \( k \)$ such that

#numberedeq("51")[$ T_(P_(u \( k \))) \( k \) gt.eq epsilon.alt . $]

Construct a permissible binary signal,

#numberedeq("52")[$ f_n \( j \) = upright(bold(1))_({ exists thin r lt.eq j \, med u \( r \) = n }) . $]

For any fixed $j$ only finitely many values $u \( r \)$ can light up the signal. It is eventually zero. For each $k$ at time $u \( k \)$ every site with index at least $k$ reads one. Therefore

#numberedeq("53")[$ P_(u \( k \)) \[ f_(u \( k \)) \] gt.eq epsilon.alt . $]

The tails of any finite list of early detectors eventually fall below $epsilon.alt$. Thus $u \( k \)$ eventually exceeds all of their indices. Equation (53) contradicts the reception test and proves necessity.

The probe tests the claim for all bounded signals. A specific medium need not realize every such probe.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTest.lean#L51")[Sampling.necessary] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTest.lean#L86")[Sampling.criterion] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CausalScan.lean#L63")[Sampling.lost]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 32　Moving a detector takes signal time
In the layout of §18 of the network supplement each site touches finitely many links. Each link joins finitely many sites and has positive transmission delay. Write $v arrow.r_T w$ for reachability along a finite path within budget $T$. Remaining at a site is allowed.

#strong[Definition 4. Causal transfer.] Write $P arrow.r_T Q$ if countably many pairs $\( a_i \, b_i \)$ and probability weights $r_i$ satisfy

#numberedeq("54")[$ r_i > 0 med arrow.r.double med a_i arrow.r_T b_i \, $]

#numberedeq("55")[$ T_P \( k \) = sum_(a_i gt.eq k) r_i \, #h(2em) T_Q \( k \) = sum_(b_i gt.eq k) r_i quad \( forall k \) . $]

Differences of consecutive tails give point probabilities. Equation (55) therefore specifies both marginals. For a reachable pair of sites a single atom transfers the corresponding point masses.

The transfer imposes reachability on each pair separately. Finite link capacities could further restrict the transfers.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L160")[Layout.coverage\_iff] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L116")[Layout.finite\_ball] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CausalScan.lean#L24")[Sampling.route] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CausalScan.lean#L32")[Sampling.atomic]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 33　Uniform tails from causal coverage
#statement[#strong[Lemma 21. Finite budget.] With causal coverage, for every $k \, T$ the layout, initial cutoff $k$ and budget $T$ determine a finite threshold $m$. All transfers obey]

#numberedeq("56")[$ P arrow.r_T Q quad arrow.r.double quad T_Q \( m \) lt.eq T_P \( k \) . $]

#strong[Proof.] Theorem 9 of the network supplement bounds the region reachable from the first $k$ stations by a finite set. Take $m$ larger than all its indices. Every positive-weight pair then satisfies

#numberedeq("57")[$ b_i gt.eq m quad arrow.r.double quad a_i gt.eq k . $]

Sum the weights. If the input sequence $P_n$ is tight, choose a common $k$ and then $m$. The transferred sequence $Q_n$ is tight as well.

Delays may differ widely over space. The estimate only needs the finite-time reachable set from each specified site to be finite.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L116")[Layout.finite\_ball] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CausalScan.lean#L37")[Sampling.uniform] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CausalScan.lean#L56")[Sampling.transport]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 34　Characterizing coverage by reception
#statement[#strong[Theorem 22. Reception criterion for causal coverage.] On the locally finite layout of §32 the following statements are equivalent.]

#strong[First.] No backward path of infinitely many steps has bounded accumulated delay.

#strong[Second.] For every fixed budget $T$, every tight input sequence $P_n$ and every sequence of allowed transfers $P_n arrow.r_T Q_n$, the output passes test (48).

#strong[Forward proof.] The first statement is causal coverage. Lemma 21 makes the output sequence tight. Apply Theorem 20.

#strong[Converse.] Failure of coverage gives infinitely many sites reachable from some $v$ within a finite budget. Choose $w_n > n$ successively. At each step one can transfer

#numberedeq("58")[$ delta_v arrow.r_T delta_(w_n) . $]

The outputs fail tightness, contradicting Theorem 20 and the reception test. Only point-mass transfers enter the converse.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTest.lean#L31")[Sampling.fixed] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CausalScan.lean#L63")[Sampling.lost] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CausalScan.lean#L72")[Sampling.equivalent]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 35　Applying the test to the quantum array
On the translating cylinder use the realized same-label contacts and rod delays. Exclude finite-time entry from the ends. The local propagation tests then give causal coverage. The marked trials of §25 use this layout.

#statement[#strong[Lemma 23. Normalized reception.] Vary preparation times $t_(n j)$ and admissible spectral settings while keeping the histories and reference clocks. A probability detector $Q$ at step $n$ reads]

#numberedeq("59")[$ Q \[ S_n \] + Q \[ O_n \] = I \, #h(2em) 0 lt.eq Q \[ O_n \] lt.eq I . $]

#strong[Proof.] Equation (44) gives nonnegative terms at each site with constant sum at most $3 \/ 8$. Both weighted series converge absolutely. Add termwise and use unit total weight to obtain (59).

This average combines gains optimized separately. If every site must use one common score, optimization need not commute with averaging.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockScanner.lean#L31")[Trial.secure] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockScanner.lean#L42")[Trial.at\_rest] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockScanner.lean#L45")[Trial.total] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockScanner.lean#L88")[Trial.balance\_scan]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 36　Which limit reaches an isolated receiver?
#statement[#strong[Theorem 24. Bounded causal reception.] In Lemma 23 use any tight initial detector sequence $P_n$. Allow arbitrary transfers with a fixed time budget $T$ satisfying $P_n arrow.r_T Q_n$. Then]

#numberedeq("60")[$ Q_n \[ S_n \] arrow.r I \, #h(2em) Q_n \[ O_n \] arrow.r 0 . $]

#strong[Proof.] For $j < 2^n$ the link at $j$ lies outside the active region and $O_n \( j \) = 0$. Each fixed station eventually meets this condition. Moreover $0 lt.eq O_n \( j \) lt.eq I lt.eq 1$. Theorem 22 sends the received order gain to zero. Lemma 23 gives the other limit.

Any fixed probability detector works as input, including those of infinite support. No uniform bound on operation strengths across all stations is needed.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockScanner.lean#L68")[Trial.off] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockScanner.lean#L83")[Trial.quiet] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhysicalReception.lean#L32")[Trial.retained] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhysicalReception.lean#L42")[Trial.from\_one]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 37　An error bound and a failed chase
#strong[Corollary 25. Reception at arbitrary accuracy.] Fix initial cutoff $k$ and budget $T$. Use $m$ from Lemma 21. Whenever $2^n gt.eq m$ every permitted transfer satisfies

#numberedeq("61")[$ 0 lt.eq Q \[ O_n \] lt.eq I T_P \( k \) . $]

The active region lies entirely at or beyond site $m$. This estimate relates reachability directly to reception error.

#strong[Corollary 26. Failed chase.] No tight starting sequence and fixed finite budget can realize the succession of point masses at every site in (45).

#strong[Proof.] The site indices tend to infinity. Their point masses are therefore not tight, contradicting Lemma 21. In particular the reachable set from a fixed station is finite. All sufficiently remote flashes are unreachable.

These conclusions leave open the case of a growing travel budget.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockScanner.lean#L94")[Trial.tail\_bound] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhysicalReception.lean#L48")[Trial.precision] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhysicalReception.lean#L55")[Trial.escapes] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhysicalReception.lean#L59")[Trial.impossible\_flash]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 38　A detector with geometric weights
At even steps $n = 2 m + 2$ use a fixed detector on even sites. For $0 < r < 1$ set

#numberedeq("62")[$ P \( 2 l \) = \( 1 - r \) r^(l - 1) \, quad l gt.eq 1 \, #h(2em) T_P \( 2^n \) = r^(2^(n - 1) - 1) . $]

Sum a geometric series for the tail. For $I > 0$ this tail bounds the normalized order reading of the fixed detector.

#graphic("calibration-scan.svg")[Figure 3. Solid points at left follow the first active site. Open points use fixed reception. The right panel compares tail weights for two parameters.]

The left panel uses (110) of the network supplement through $l = 4096$. Omitted normalized weight is at most $r^4096$ before floating-point rounding. Theorem 24 uses the full series.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockTerminal.lean#L68")[Trial.spatial] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockScanner.lean#L88")[Trial.balance\_scan] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhysicalReception.lean#L48")[Trial.precision]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 39　Testing an absolute force calibration
Express normal load $x gt.eq 0$ and shear load $s gt.eq 0$ in the same fixed units. Recall the balance assumptions in §§98--104 of the network supplement. The unit force vector lies in the closed first quadrant. At unit shear its second component is positive, as is the first component for positive normal loads.

Require right continuity at zero of $H \( x \) = X \( x \, 1 \) \/ Y \( x \, 1 \)$. Test

#numberedeq("63")[$ H \( x \) Y \( x \, s \) = s X \( x \, s \) . $]

At $\( x \, 1 \)$ vary the loads along the needle. Require both components stationary to first order for every $x > 0$. Lemma 55 there gives $H' \( x \) = 1$. Thus for some $kappa gt.eq 0$,

#numberedeq("64")[$ sqrt(\( kappa + x \)^2 + s^2) thin \( X \, Y \) = \( kappa + x \, s \) . $]

One degree of freedom remains. Fixing it requires an independent measurement.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L37")[Needle.Test] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L78")[Needle.slope] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L149")[Needle.vector] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L105")[Stroke.difference]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 40　Doubling normal and shear loads
#strong[Proposal D. Unbiased directional response.] Compare needle directions at the nonzero load pairs $\( 1 \, 1 \)$ and $\( 2 \, 2 \)$. Require

#numberedeq("65")[$ R \( 1 \) = R \( 2 \) \, #h(2em) R \( r \) = X \( r \, r \) \/ Y \( r \, r \) quad \( r > 0 \) . $]

The test requires two direction measurements in one system of units. No assumption concerns stroke equality, proportional work or conservation of the total.

#statement[#strong[Theorem 27. Unique parameter.] Under §39,]

#numberedeq("66")[$ R \( r \) = 1 + kappa \/ r \, #h(2em) kappa = 2 \[ R \( 1 \) - R \( 2 \) \] . $]

Thus proposal D is equivalent to $kappa = 0$.

#strong[Proof.] At positive diagonal loads the second component on the right of (64) is positive. Both factors on the left are positive as well. Divide the two components, evaluate at one and two and subtract.

This fixes the parameter before any energy calculation.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoublingTest.lean#L26")[Scale.ratio] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoublingTest.lean#L33")[Scale.measured] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoublingTest.lean#L44")[Scale.offset] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoublingTest.lean#L48")[Scale.selects]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 41　The extra test can fail
#statement[#strong[Proposition 28. Consistency and independence.] Use the standard balance from (64), pointing along the first axis at a zero denominator. Both $kappa = 0$ and $kappa = 1$ pass all tests of §39. Only the former passes proposal D.]

#graphic("calibration-balance.svg")[Figure 4. Compare the same curve at one and two on the left. At right the difference between ratios determines the residual parameter.]

#strong[Corollary 29.] Among the balances of §39, testing (65) alone is equivalent to the following identity for all $r > 0$,

#numberedeq("67")[$ R \( r \) = 1 . $]

Eliminate the parameter in Theorem 27.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoublingTest.lean#L91")[Scale.possible] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoublingTest.lean#L95")[Scale.independent] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoublingTest.lean#L52")[Scale.all\_scales] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L219")[Standard.test]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 42　Work after calibration
Use an admissible stroke from zero to $\( \| q \| \, sqrt(v) \)$ with signed trace $q$ and dispersion $v gt.eq 0$. Both load velocities are continuous. The load is nonzero in the interior. The experiment reads

#numberedeq("68")[$ w = integral_0^1 \( X x' + Y s' \) thin d u . $]

#statement[#strong[Theorem 30. Agreement across instruments.] Every balance passing §39 and proposal D gives the same value on all admissible strokes,]

#numberedeq("69")[$ w_0 \( q \, v \) = sqrt(q^2 + v) . $]

#strong[Proof.] The classification in §39 makes the integrand the derivative of the radical in (64) along the stroke. The unit-vector bound ensures integrability. Subtract the initial radius from the final radius and apply Theorem 27. Proposition 28 supplies a passing balance, so the agreement is nonvacuous.

Both loads absent determine the absolute zero within this instrument class.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L109")[Stroke.independent] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L151")[Needle.absolute] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoublingTest.lean#L60")[Scale.absolute] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoublingTest.lean#L65")[Scale.unique]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 43　A reference pair for the quantum probe
Take two distinct test histories under one drive. For calibration choose an actual transmission step and link and measure the sum $I_(*)$ of §25.

#statement[#strong[Lemma 31. Positive reference.] This sum is positive and equals the optimal information of the entrance experiment. The histories $z_1 \, z_2$ of §14 supply an example.]

#strong[Proof.] Theorem 16 gives agreement between terminal and entrance. Theorem 8 gives positive contrast. Apply Lemma 14.

At a positive equal load $r$ encode the needle direction as a Bloch vector,

#numberedeq("70")[$ upright(bold(b))_r = \( Y \( r \, r \) \, 0 \, X \( r \, r \) \) . $]

The components have squared sum one, so this is a valid pure state. Independent polarization measurements can check the transduction. If the target histories happen to coincide, the separate reference pair remains available.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoubleQubit.lean#L54")[Pilot.standard] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoubleQubit.lean#L46")[Pilot.actual] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoubleQubit.lean#L49")[Pilot.live] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceReading.lean#L66")[Qubit.pure]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 44　Two polarization ratios and the needle
For $T = sigma_z \, sigma_x$ measure symmetry gain $S_T$ on the reference problem at four offsets. Put

#numberedeq("71")[$ overline(T)_r = 1 / 8 sum_(a \, l = plus.minus 1) a l thin \[ I_(*) \/ S_T \( a \, l \) - 1 \] . $]

#statement[#strong[Proposition 32. Probe equivalence.] The denominators are positive. Use two admissible benches for ratios at one and two,]

#numberedeq("72")[$ R_(upright(o b s)) \( r \) = overline(sigma_z)_r \/ overline(sigma_x)_r = R \( r \) . $]

#strong[Proof.] The symmetry share is $I_(*) \/ \( 1 + m \)$. Lemma 31 allows division. Reversing both offsets in all combinations selects the term odd in each variable in (31). This gives the expectation of $T$, respectively $X \, Y$. By (64) this $Y$ is positive.

The observed ratios agree exactly when proposal D passes. Calibration uses a measured gain without the target work as input.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceReading.lean#L85")[Qubit.observed] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoubleQubit.lean#L70")[Pilot.read] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoubleQubit.lean#L78")[Pilot.test] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoubleQubit.lean#L81")[Pilot.bias]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 45　Fixed endpoints and observable error
Two fixed-endpoint virtual displacements can supply the force components. Change the action by

#numberedeq("73")[$ cal(A) \( r \) mapsto cal(A) \( r \) + f \( y_1 \) - f \( y_0 \) . $]

During differentiation with respect to displacement $r$ both endpoint configurations stay fixed. The derivative is unchanged. This preserves ratios, the selection test and all stroke readings for any endpoint function.

#statement[#strong[Theorem 33. Error when doubling fails.] Under §39, even if the two ratios differ,]

#numberedeq("74")[$ 0 lt.eq sqrt(q^2 + v) - w lt.eq 2 \[ R_(upright(o b s)) \( 1 \) - R_(upright(o b s)) \( 2 \) \] . $]

#strong[Proof.] Integrate (64) to get $w = sqrt(\( kappa + \| q \| \)^2 + v) - kappa$. Write $x = \| q \|$. Increasing the first component of $\( x \, sqrt(v) \)$ by $kappa$ increases the length by between zero and $kappa$. Apply Theorem 27 and Proposition 32.

For a uniform cell of volume $V$ multiply the error bound by the volume.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceReading.lean#L40")[Assay.unchanged] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoublingTest.lean#L71")[Scale.uniform] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/SectionWork.lean#L89")[Patch.drift] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CalibratedWork.lean#L28")[Pilot.residual]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 46　Directional rates in the energy reading
Use a volume $V > 0$, spatial sectional curvature in its dual frame $cal(C)$ and symmetric strain rate tensor $H$. Clock and length readings must refer to the same normal. Define

#numberedeq("75")[$ J = cal(C) + "cof" H \, quad q = "tr" J \, #h(2em) v = 6 / 5 norm(J - q upright(bold(1)) \/ 3)_F^2 . $]

In principal directions on a flat slice, $H$ has entries $h_i = dot(a)_i \/ a_i$. Thus

#numberedeq("76")[$ J = "diag" \( h_2 h_3 \, h_3 h_1 \, h_1 h_2 \) . $]

This retains nonlinear information on the rate tensor. Curvature and strain need not be simultaneously diagonalizable. Combine the matrices in a common frame before computing trace and dispersion.

For comparing the two contributions of a uniform cell write

#numberedeq("77")[$ L = V q \, #h(2em) A = V^2 v gt.eq 0 . $]

These geometric quantities can be acquired separately from the marker reading.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/SectionWork.lean#L32")[Patch.J] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/SectionWork.lean#L35")[Patch.load] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/SectionWork.lean#L36")[Patch.shearTerm] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/SectionWork.lean#L38")[Patch.positive]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 47　Positivity and the vacuum zero
#statement[#strong[Theorem 34. Cell report.] Take $V > 0$ with a balance passing proposal D and the basic tests. Multiply any admissible stroke reading by that volume. The report is unique,]

#numberedeq("78")[$ W = V sqrt(q^2 + v) = sqrt(L^2 + A) gt.eq \| L \| . $]

Furthermore,

#numberedeq("79")[$ W = 0 med arrow.l.r.double med J = 0 . $]

#strong[Proof.] The first formula follows from Theorem 30 and positive volume. Zero work forces zero trace and dispersion. By (75) the traceless part vanishes. Zero trace then gives the zero matrix. The converse follows by substitution.

Positivity thus has a geometric test. A zero matrix marks the instrument zero. It need not force all four-dimensional curvature components to vanish. A closed flat vacuum three-torus will give an exact zero report.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/SectionWork.lean#L55")[Patch.value] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/SectionWork.lean#L63")[Patch.unique] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/SectionWork.lean#L66")[Patch.dominates] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/SectionWork.lean#L73")[Patch.silent]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 48　Coupling the source to geometry
#strong[Physical input N.] In the units and matter model under consideration the four-arm marked source supplies the entire normal matter term of the cell. The normal Einstein equation gives

#numberedeq("80")[$ V_t "tr" J_t = M_t . $]

This same-time test concerns independently measurable source and geometry. It contains no work value and imposes no equality of the sources at two times.

#statement[#strong[Theorem 35. Cell prediction from an earlier reading.] Use one same-label terminal gain $I_s$ with a balance passing §§39--40. Set]

#numberedeq("81")[$ hat(M)_t = b_t + \( 53 - 24 sqrt(1 - 2 I_s) \) g_t . $]

A value is a report at $t$ exactly when

#numberedeq("82")[$ W_t = sqrt(hat(M)_t^2 + A_t) . $]

#strong[Proof.] Corollary 18 gives (81) for the true marked source. Equation (80) identifies $L_t$. Insert it into Theorem 34 for the equivalence and $W_t gt.eq hat(M)_t > 0$.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockEnergy.lean#L42")[Trial.normal] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockEnergy.lean#L60")[Trial.transports] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockEnergy.lean#L77")[Trial.law] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockEnergy.lean#L82")[Trial.recovered]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 49　From field measurements to work
Choose different stations if desired for the two fields of §13 at the common reference time $s$. Use (2) twice to get positions, then (20) for $d_s$.

#statement[#strong[Theorem 36. Observational calibration.] Under Theorem 35 test doubling by the measured probe ratios in §§43--44. If it passes then, for any fixed-endpoint term, the report satisfies]

#numberedeq("83")[$ W_t^2 = \[ b_t + \( 29 + 12 d_s \) g_t \]^2 + V_t^2 v_t . $]

#strong[Proof.] Proposition 32 identifies probe and force ratios. Section 45 removes the endpoint function. Equation (41) gives the marked information $F \( d_s \)$. Substitute in (81), choose the root using $1 - d_s \/ 2 > 0$ and apply (82).

A positive terminal sum can serve both calibration and transfer. Use a separate pilot for a zero sum. A change of reference fields changes the input and calls for recalibration.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BulkLaw.lean#L28")[Standards.measured] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BulkLaw.lean#L46")[Standards.forecast] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CalibratedWork.lean#L51")[Pilot.source] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CalibratedWork.lean#L46")[Pilot.one\_trial]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 50　An exact change law away from rest
#strong[Corollary 37. Change between events.] Use two instances of Theorem 35, allowing different passing balances. Take a common earlier marker reading $I$. Define

#numberedeq("84")[$ B_t \( I \) = b_t + \( 53 - 24 sqrt(1 - 2 I) \) g_t . $]

Then

#numberedeq("85")[$ W_t^2 - W_s^2 = B_t \( I \)^2 - B_s \( I \)^2 + A_t - A_s . $]

#strong[Proof.] Use the same $I$ in (82) twice, square and subtract. Since both reports are positive, division by $W_t + W_s$ also gives the work difference.

Equation (85) separates two contributions. Directional lengths and material determine the spectral response. Dispersion also uses instantaneous rates and spatial curvature. Conservation of the gain alone fixes none of these inputs.

This relation compares geometries. Unknown future rulers still have to come from dynamics or observation.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockEnergy.lean#L65")[Trial.universal] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockEnergy.lean#L94")[Trial.change\_sq] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/SectionWork.lean#L70")[Patch.square]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 51　Which ingredients are independent?
#strong[Clocks.] Equations (3)--(21) conserve contrast using angles, causal carrier motion and reference trajectories. No energy unit enters.

#strong[Reception.] Equation (41) needs a single-label interface and reversible realized transport. Access to a mark and consistency of a material supply are separate questions. Changing the supply calls for a fresh test of the medium.

#strong[Calibration.] Unloaded and doubled-load tests give (69) without field equations. Equation (80) uses the field equation and material model without the balance. Combining them with marker transfer yields (82).

#strong[Scope.] In the cosmological examples the references supply a dimensionless marker parameter. Specified spectral responses give the actual stresses. The infinite calibration cylinder is not an additional material subsystem inside a compact universe.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L78")[Standards.outputs] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockCode.lean#L96")[Trial.conserved] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CalibratedWork.lean#L38")[Pilot.calibrated] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/SectionWork.lean#L55")[Patch.value]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 52　Recovering the full tensor with six rulers
In a common local rest space, label all rulers by $X$. For every fixed label $i$, the positive length $ell_i > 0$ obeys

#numberedeq("86")[$ dot(ell)_i \( t \) = h_i \( t \) ell_i \( t \) . $]

At each event choose six labels along the following lines and their cyclic permutations.

#numberedeq("87")[$ n_plus.minus = \( sqrt(p) \, plus.minus sqrt(q) \, 0 \) \, quad p = 1 / 2 \( 1 - 1 \/ sqrt(5) \) \, quad q = 1 - p . $]

#statement[#strong[Lemma 38. Directional inversion.] If all six rates give the corresponding $n^top H n$, they determine the full symmetric matrix $H$ uniquely.]

#strong[Proof.] Subtraction in a pair gives $4 sqrt(p q) thin H_12$. The three means are a circulant transform of the diagonal with determinant $p^3 + q^3 > 0$. Invert each part separately.

Take the derivative in (86) at fixed label. The selection rule itself may vary in time.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L40")[Frame.correct] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L38")[Frame.speeds] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L44")[Frame.atTime]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 53　What geometry and material must supply
Write $ell \( t \)$ for the full ruler configuration. Supply three maps fixed throughout the interval,

#numberedeq("88")[$ ell mapsto (V \( ell \) \, med cal(C) \( ell \) \, med \( b \( ell \) \, g \( ell \) \)) . $]

They give the positive volume, spatial curvature and spectral band. Curvature generally needs data in a neighborhood. Labels may therefore cover an entire region. Six lengths at a single point will rarely suffice.

The band map is a falsifiable material assumption. Spectral drift with temperature at the same ruler configuration violates (88). One could supply another equation of state and test zero power anew.

Require the normal constraint N at every event. This matches source and geometry at the same time. It places no energy equality between events.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L47")[Frame.band] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L77")[Frame.coupled] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L82")[Frame.directional]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 54　The prediction under directional strain
#statement[#strong[Theorem 39. Directional scale law.] Under §§52--53 with a passing balance, use any same-label sum $I_s$ from the earlier trial to compute]

#numberedeq("89")[$ M_t & = b \( ell_t \) + \( 53 - 24 sqrt(1 - 2 I_s) \) g \( ell_t \) \,\ J_t & = cal(C) \( ell_t \) + "cof" H_t . $]

The necessary and sufficient condition for a report is

#numberedeq("90")[$ W_t = sqrt(M_t^2 + 6 / 5 V \( ell_t \)^2 norm(J_t - \( "tr" J_t \) upright(bold(1)) \/ 3)_F^2) . $]

#strong[Proof.] Decode the six readings as $H_t$ by Lemma 38. Build the cell from (88) and apply Theorem 35. Its converse recovers the actual stroke.

The volume rate only gives the trace of strain rate. The cofactor retains anisotropy and can contribute even at instantaneously constant volume.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L82")[Frame.directional] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockEnergy.lean#L77")[Trial.law] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/SectionWork.lean#L32")[Patch.J]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 55　What the static condition fixes
#strong[Definition.] On a real time interval $T$, rest means

#numberedeq("91")[$ forall t in T \, med forall i in X \, #h(2em) h_i \( t \) = 0 . $]

#statement[#strong[Lemma 40. Geometric consequences of rest.] For any two points $s \, t$ in the same interval,]

#numberedeq("92")[$ ell_s = ell_t \, #h(2em) H_t = 0 \, #h(2em) J_t = cal(C) \( ell_s \) . $]

#strong[Proof.] For each fixed label, (86) gives zero derivative everywhere. The mean value theorem gives constancy on the interval. Apply function extensionality across labels. Six zero readings decode to the zero matrix, whose cofactors all vanish.

The clocks, controller and internal states may evolve. No translation of a time coordinate has to preserve the spacetime metric. Zero rates at two isolated events would not suffice for the mean value argument.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L48")[Frame.still] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L52")[Frame.fixed] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L62")[Frame.rest] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L68")[Frame.intrinsic]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 56　From the conserved sum to static cell work
#statement[#strong[Theorem 41. Static cell conservation.] Add (91) to Theorem 39. Use one trial and two qualifying strokes, possibly with different balances. Then]

#numberedeq("93")[$ W_s = W_t . $]

#strong[Proof.] Measure once with a common label at $s$. Apply Theorem 39 twice with this one $I_s$. Corollary 18 ensures that it still represents the actual source in the second application. Use Lemma 40 to replace the rulers and tensor there. Every term in (89) and (90) now agrees.

With a pilot passing the doubling test on a single instrument, the result survives different action endpoint functions on the two occasions.

The proof uses neither a generator of time translations nor a premise of zero global power.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L92")[Frame.static] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CalibratedWork.lean#L61")[Pilot.static] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockEnergy.lean#L60")[Trial.transports] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L78")[Standards.outputs]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 57　From a cell to a whole slice
Use a fixed measure space $\( Omega \, mu \)$ for material cells. For discrete cells take counting measure. In a continuum choose $V_t \( x \) thin d mu$ as the corresponding proper volume element so volume enters once.

#statement[#strong[Theorem 42. Unique extended total.] Give each label a passing balance. The nonnegative integral of all actual strokes is unique in $\[ 0 \, + oo \]$,]

#numberedeq("94")[$ E_t = integral_Omega sqrt(L_t \( x \)^2 + A_t \( x \)) thin d mu \( x \) . $]

#strong[Proof.] Theorem 34 rewrites every report at every point as the same function value. Conversely that function supplies a valid report everywhere. This yields existence and uniqueness of the integral.

The formalization uses the extended nonnegative lower integral. For ordinary integration, vanishing and finiteness, require measurable $L_t \, A_t$. A change of material measure or observer requires a separate comparison.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockBulk.lean#L42")[Patch.sum] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockBulk.lean#L44")[Patch.bill] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockBulk.lean#L56")[Patch.charged] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockBulk.lean#L64")[Patch.exists\_one]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 58　Two tests for integrability
#statement[#strong[Theorem 43. Finiteness and vanishing.] In the measurable case of Theorem 42, suppress the time index. Then]

#numberedeq("95")[$ E < oo med arrow.l.r.double med integral \| L \| thin d mu < oo med and med integral sqrt(A) thin d mu < oo \, $]

#numberedeq("96")[$ E = 0 med arrow.l.r.double med J = 0 quad mu upright("-a.e.") $]

#strong[Proof.] Pointwise,

#numberedeq("97")[$ max \( \| L \| \, sqrt(A) \) lt.eq W lt.eq \| L \| + sqrt(A) . $]

Squaring verifies both bounds. Monotonicity and additivity of the nonnegative integral yield (95). A nonnegative measurable function integrates to zero exactly when it vanishes almost everywhere. Apply (79) to obtain (96).

These are exact thresholds. Bounded local rates, distinguishable histories and vanishing distant detector interference do not by themselves supply these two spatial integrals.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockBulk.lean#L31")[Patch.bounds] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockBulk.lean#L49")[Patch.measurable] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockBulk.lean#L67")[Patch.finite] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockBulk.lean#L87")[Patch.zero]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 59　The full derivation for the total
#statement[#strong[Theorem 44. Scale law and static conservation of total work.] For an almost-everywhere application first choose a common full-measure domain. Require Theorem 39 at every label there. Let $M_t \( x \)$ use the reading at $s$ for that label. The actual total satisfies]

#numberedeq("98")[$ E_t = integral_Omega sqrt(M_t \( x \)^2 + V_t \( x \)^2 v_t \( x \)) thin d mu \( x \) . $]

If every label satisfies (91) throughout the interval, then

#numberedeq("99")[$ E_s = E_t . $]

#strong[Proof.] Use both directions of Theorem 39 pointwise and apply Theorem 42 to obtain (98). At rest, unpack both sets of reports. Theorem 41 makes them equal pointwise. Integration against the same measure gives (99).

Passing (95) once gives a finite real conserved quantity. Nonzero $J$ on a set of positive measure makes it strictly positive.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BulkLaw.lean#L69")[Frame.predict] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BulkLaw.lean#L87")[Frame.conserved] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L92")[Frame.static] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L82")[Frame.directional]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 60　A control proof with the marker removed
#statement[#strong[Proposition 45. Geometric control.] For balances defined from geometry alone, (99) at rest persists even without clock transport and the normal matter equation.]

#strong[Proof.] Lemma 40 and (88) give pointwise agreement of geometric inputs,

#numberedeq("100")[$ \( V_s \, cal(C)_s \, H_s \) = \( V_t \, cal(C)_t \, H_t \) . $]

Apply Theorem 42 directly. Even the band map is dispensable here.

This control explains why identical static geometry suffices for equal readings on the same balance. Theorem 44 adds a distinct prediction. Past marker data with a material calibration can replace the current geometric trace, including in motion. One can then check the prediction against the measured trace.

The existence of a formal proof through marker conservation cannot establish its necessity for the static conclusion.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockBulk.lean#L104")[Frame.geometric] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockBulk.lean#L115")[Frame.control] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BulkLaw.lean#L87")[Frame.conserved]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 61　Setting the material gain from a reference reading
Choose a clock pair and reference time zero. With $d_t$ their contrast, put

#numberedeq("101")[$ c_t = 29 + 12 d_t \, #h(2em) g \( a \) = mu / c_0 a^k \, #h(2em) b = 0 . $]

Here $mu > 0$ is the load parameter at unit scale, $a > 0$ the dimensionless relative length and $k$ a real number. Measure $c_0$ once at preparation. The material then responds to length without reading current work.

#statement[#strong[Lemma 46. Measured calibration.] At every time and virtual scale,]

#numberedeq("102")[$ M \( t \, a \) = c_t g \( a \) = mu a^k . $]

#strong[Proof.] Use a test strip with zero baseline and unit gain. Apply Corollary 18 at $t$ and zero, using the reading at zero for both. This yields $c_t = c_0 > 0$. Multiply by the gain in (101).

The exponent is material input. Conservation keeps the initial calibration valid.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/VirtualPressure.lean#L26")[Trial.line\_pos] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/VirtualPressure.lean#L30")[Trial.standardizes] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/VirtualPressure.lean#L42")[Trial.attained] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/VirtualPressure.lean#L47")[Trial.calibrated]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 62　Virtual compression and actual evolution
#strong[Physical input P.] Vary the test scale with time and marker held fixed. Measure pressure by isotropic virtual compression and test whether this pressure supplies the spatial stress. For $V \( a \) = V_0 a^3$ set

#numberedeq("103")[$ p \( t \, a \) = - frac(partial_a M \( t \, a \), 3 V_0 a^2) \, #h(2em) rho \( t \, a \) = frac(M \( t \, a \), V_0 a^3) . $]

#statement[#strong[Lemma 47. Equation of state.] For $a \, V_0 > 0$,]

#numberedeq("104")[$ partial_a M = k M \/ a \, #h(2em) p = - k rho \/ 3 . $]

#strong[Proof.] Differentiate (101) at fixed $t$ with its prefactor held fixed. This gives the first equality. Substitute into (103) for the second.

This differentiation takes place in the space of test configurations. No time derivative occurs. A drifting marker could contribute an extra term to actual power even if the instantaneous compression rule held.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/VirtualPressure.lean#L50")[Trial.line\_response] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/VirtualPressure.lean#L58")[Trial.pressure] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/VirtualPressure.lean#L60")[Trial.pressure\_value] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/VirtualPressure.lean#L65")[Trial.trial\_work]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 63　Geometric tests for homogeneous solutions
Consider a cell of constant spatial curvature with proportional lengths. Use proper time, write $H = dot(a) \/ a$, and let $K$ denote spatial sectional curvature at reference scale. All six rates equal $H$.

#statement[#strong[Lemma 48. Normal equation.] In this geometry]

#numberedeq("105")[$ J = \( K \/ a^2 + H^2 \) upright(bold(1)) \, #h(2em) v = 0 . $]

In the convention $8 pi G = 1 \, med Lambda = 0$ test

#numberedeq("106")[$ rho = 3 \( H^2 + K \/ a^2 \) \, #h(2em) p = - 2 dot(H) - 3 H^2 - K \/ a^2 . $]

#strong[Proof.] Lemma 38 gives a scalar rate matrix with cofactor $H^2 upright(bold(1))$. Compute its trace contribution and dispersion. Multiply the first field equation by the volume and use (103) to obtain N.

Equation (106) tests the geometry against the source. The examples below also check the full Einstein tensor component by component.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/RoundCell.lean#L83")[Round.velocity] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/RoundCell.lean#L87")[Round.shape] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/RoundCell.lean#L74")[Round.Einstein] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/RoundCell.lean#L92")[Round.match\_field]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 64　Two readings of actual power
#statement[#strong[Theorem 49. Power.] Under §§61--63 take an open time interval and a family of passing readings. Then]

#numberedeq("107")[$ E \( t \) = mu a \( t \)^k \, #h(2em) dot(E) = - p thin dot(V) = k H E . $]

#strong[Proof.] By Lemma 48 and Theorem 35 the report equals the positive source. Lemma 46 gives the first equality. To differentiate at $t$, take any $s$ in a neighborhood. The unchanged calibration gives

#numberedeq("108")[$ E \( s \) = M \( s \, a \( s \) \) = M \( t \, a \( s \) \) . $]

Apply the chain rule on the right along scale alone. Equation (103) yields $- p dot(V)$ and (104) yields $k H E$. Differentiability of the report follows from (108).

The last step in (108) is the transfer needed to turn virtual compression into a prediction of actual power.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/RoundCell.lean#L102")[Round.energy] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionWork.lean#L37")[Round.nearby] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionWork.lean#L43")[Round.mechanical] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionWork.lean#L49")[Round.growth]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 65　A positive reading on a closed three-sphere
#statement[#strong[Theorem 50. Static three-sphere.] Take a round three-sphere of any radius $r > 0$ with orthogonal proper time. Set]

#numberedeq("109")[$ K = 1 \, quad V_0 = 2 pi^2 \, quad a = r \, quad k = 1 \, quad mu = 6 pi^2 . $]

Every passing balance reports for the entire boundaryless space

#numberedeq("110")[$ rho = 3 \/ r^2 \, #h(2em) p = - 1 \/ r^2 \, #h(2em) E = 6 pi^2 r > 0 . $]

#strong[Proof.] The unit sphere has volume $2 pi^2$. Equations (102) and (104) give the density and negative pressure. With $H = dot(H) = 0$, both equations in (106) hold. Section 67 checks the remaining tensor components. Theorem 49 gives the value and Theorem 41 also yields equality of two readings.

There is no boundary at infinity. Positivity follows from curvature and calibration. Different radii give different readings.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosedStandards.lean#L42")[Closed.field] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosedStandards.lean#L59")[Closed.energy] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosedStandards.lean#L66")[Closed.conserved] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/TensorReading.lean#L71")[Tensor.fixed\_radius]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 66　Counterexample 2. A closed vacuum three-torus
Take three coordinates of period one and quotient flat spacetime by spatial translations. The metric is

#numberedeq("111")[$ d s^2 = - d t^2 + d x^2 + d y^2 + d z^2 . $]

#statement[#strong[Proposition 51. Empty input.] The vacuum field equations and (91) hold. For the same calibration family the unique report is]

#numberedeq("112")[$ J = 0 \, #h(2em) E = 0 . $]

#strong[Proof.] The connection vanishes in flat coordinates and the quotient map is locally isometric. Spatial curvature and strain rate vanish. Apply Theorem 34. One can also set the rates and their derivatives to zero in the flat formula in §67.

A strictly positive marker would imply $0 = V q = M > 0$ by N. Hence the sourced theorem cannot quantify over this vacuum. Inserting a gravitating probe would change the solution under study.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosedStandards.lean#L78")[Closed.flat] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosedStandards.lean#L85")[Closed.vacuum] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosedStandards.lean#L90")[Closed.unmarked] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/FrameTensor.lean#L40")[Tensor.isotropic]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 67　From curvature contraction to sixteen components
Use an orthonormal frame of signature $\( - \, + \, + \, + \)$. Let the first two rates be $U$ and the third $B$. Use the Berger frame parameters $y \, h$ of the directional treatment. The flat and round cases take $\( 0 \, 0 \)$ and $\( 1 \/ r \, 2 \/ r \)$ respectively.

#statement[#strong[Lemma 52. Full tensor.] The Einstein tensor is $"diag" \( Q \, P \, P \, Z \)$ with]

#numberedeq("113")[$ Q & = U^2 + 2 U B + 2 h y - y^2 \,\ P & = - \( dot(U) + dot(B) + U^2 + B^2 + U B \) - y^2 \,\ Z & = - \( 2 dot(U) + 3 U^2 \) - 2 h y + 3 y^2 . $]

#strong[Proof.] Take the signed trace of the verified four-dimensional Ricci tensor. Subtract half that scalar times the metric. Enumerating all sixteen index pairs and collecting terms gives (113) with all off-diagonal entries zero.

For the sphere set $U = B = 0$ throughout to recover (110). Flat isotropic data recover (106) with $K = 0$.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/FrameTensor.lean#L28")[Tensor.components] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/FrameTensor.lean#L35")[Tensor.flat] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/FrameTensor.lean#L46")[Tensor.round] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/FrameTensor.lean#L54")[Tensor.static]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 68　A continuous family with one earlier marker
On the flat three-torus of unit coordinate volume take $mu = 12$. Keep one clock trial and vary the exponent $- 1 lt.eq k lt.eq 1$. On the common proper time interval $t > - 1 \/ 4$ put

#numberedeq("114")[$ lambda = 3 - k \, quad u = 1 + lambda t \, quad a = u^(2 \/ lambda) \, quad H = 2 \/ u . $]

#statement[#strong[Lemma 53. Regular initial data.] On the whole interval,]

#numberedeq("115")[$ a > 0 \, quad dot(a) = H a > 0 \, quad dot(H) = - lambda / 2 H^2 \, #h(2em) a^3 = a^k u^2 . $]

#strong[Proof.] The bounds $2 lt.eq lambda lt.eq 4$ give $u > 0$. Differentiate a real power of a positive base using $dot(u) = lambda$. The last equality follows from $a^(3 - k) = u^2$.

At $t = 0$ all members have the same physical scale and expansion rate. The parameter changes the response to the next virtual compression.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PowerFlow.lean#L58")[Index.scale] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PowerFlow.lean#L62")[Index.clock] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PowerFlow.lean#L69")[Index.accel] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PowerFlow.lean#L75")[Index.volume]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 69　All members satisfy the field equations
#statement[#strong[Proposition 54. Realizable expansion.] For every $k$, (114) satisfies the full Einstein equations with]

#numberedeq("116")[$ rho = 3 H^2 > 0 \, quad p = - k H^2 \, quad 3 \| p \| lt.eq rho . $]

#strong[Proof.] By Lemma 53,

#numberedeq("117")[$ rho = frac(12 a^k, a^3) = 12 / u^2 \, #h(2em) - 2 dot(H) - 3 H^2 = \( lambda - 3 \) H^2 . $]

The pressure from (104) equals the last expression. The flat case of Lemma 52 gives equality component by component in four dimensions. Use $\| k \| lt.eq 1$ to obtain the bound in (116).

The density is positive and the absolute pressure at most a third of the density. In the orthonormal frame with no energy flux they also satisfy the dominant energy condition. No constant total energy was imposed.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionWork.lean#L76")[Index.material] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionWork.lean#L84")[Index.field] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionWork.lean#L96")[Index.dominant] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/FrameTensor.lean#L63")[Tensor.expanding]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 70　Counterexample 3. Three signs of power in expansion
#statement[#strong[Theorem 55. Divergence from common data.] At time zero all the members above satisfy]

#numberedeq("118")[$ a = 1 \, quad H = 2 \, quad E = 12 \, quad dot(E) = 24 k . $]

#graphic("calibration-power.svg")[Figure 5. Scale on the left and total work relative to its initial value on the right. Solid, dotted and dashed curves use exponents one, zero and minus one.]

#strong[Proof.] Substitute into (114) and Theorem 49. At $k = - 1 \, 0 \, 1$ the respective powers are $- 24 \, 0 \, 24$. The clocks in §15 can make the common marker reading strictly positive throughout.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionSigns.lean#L41")[Index.accepted] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionSigns.lean#L61")[Index.slope] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionSigns.lean#L75")[Expansion.three] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionSigns.lean#L28")[Expansion.visible]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 71　Instantaneous readings cannot replace a material response
#strong[Corollary 56. No universal instantaneous power function.] Even including the current band $\( b \, g \)$, no one function works for every member above in

#numberedeq("119")[$ dot(E) = f \( I \, a \, H \, E \, b \, g \) . $]

#strong[Proof.] By (101) the band at unit scale is $\( 0 \, 12 \/ c_0 \)$, independently of the exponent. With the same trial, Theorem 55 at exponents one and minus one gives identical values for all six inputs and different outputs. Subtraction gives a contradiction.

Measuring $g' \( 1 \)$ would identify $k$ in this family and recover Theorem 49. The field equations and the chosen pressure law together fix the power.

Isotropy kills dispersion throughout. We next make it nonzero even at the matching event and ask whether all directional data can resolve the ambiguity.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionSigns.lean#L51")[Index.common\_signal] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionSigns.lean#L46")[Index.common\_band] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionSigns.lean#L55")[Index.equal\_data] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionSigns.lean#L80")[Expansion.impossible]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 72　Two directions expanding together
On another family of boundaryless three-tori retain unit coordinate periods. Take $u > 0$ with proper time $tau = u^3$. For $0 lt.eq lambda lt.eq 1$ use the metric and lengths

#numberedeq("120")[$ d s^2 & = - 9 u^4 d u^2 + a^2 d x^2 + b^2 d y^2 + c^2 d z^2 \,\ a = b & = u^2 \, #h(2em) c = \( 1 - lambda \) u + lambda \( 3 + u^4 \) \/ 4 . $]

Here $b \, c$ denote directional lengths only. Set $D = \( 3 u^2 \)^(- 1) d \/ d u$. A prime denotes the ordinary derivative in $u$.

#statement[#strong[Lemma 57. Proper rates.] All lengths and the volume are strictly positive, with]

#numberedeq("121")[$ V = u^4 c \, quad U = D a \/ a = frac(2, 3 u^3) \, quad B = D c \/ c = frac(c', 3 u^2 c) . $]

#strong[Proof.] The longitudinal scale is a convex combination of positive functions. Differentiate each length and divide by the positive lapse and length.

This distinguishes coordinate speeds from measured proper rates.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialMetric.lean#L32")[Biaxial.proper] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialMetric.lean#L38")[Biaxial.velocity] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialMetric.lean#L80")[Mix.positive] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialMetric.lean#L93")[Mix.longitudinal]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 73　Preparing material from transverse rulers
Let $r = \( a b \)^(1 \/ 4)$ control the gain. Choose zero baseline and gain $M_lambda \( r \) \/ c_0$, with $c_0$ the factor in (101) and

#numberedeq("122")[$ M_lambda \( r \) = frac(8 \( 1 - lambda \), 9 r) + frac(lambda, 3 r^2) + frac(5 lambda r^2, 9) . $]

The calibration step of Lemma 46 gives the actual source $M_lambda \( u \)$. At unit scale,

#numberedeq("123")[$ M_lambda \( 1 \) = 8 \/ 9 \, quad M'_lambda \( 1 \) = 4 \( 3 lambda - 2 \) \/ 9 . $]

#graphic("calibration-levels.svg")[Figure 6. The two endpoint lengths meet tangentially while the marked sources cross. Solid and dashed curves use zero and one.]

A shared band value leaves the response to changing rulers undetermined.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialBand.lean#L57")[Mix.current] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialBand.lean#L62")[Mix.loaded] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialBand.lean#L27")[Mix.tuned] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialBand.lean#L29")[Mix.variation]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 74　Computing anisotropic pressures separately
#statement[#strong[Proposition 58. Pressure and positivity.] Compress each direction holding the other lengths fixed. Take pressure as minus the partial derivative of the source with respect to that log length divided by volume. Along (120),]

#numberedeq("124")[$ rho = M / V \, #h(2em) p_x = p_y = P = - frac(u M', 4 V) \, #h(2em) p_z = 0 . $]

Here $M = M_lambda \( u \)$. It follows that

#numberedeq("125")[$ 0 < rho \, #h(2em) 2 \| P \| lt.eq rho \, #h(2em) D M = - 2 U P V . $]

#strong[Proof.] Each transverse log derivative of the argument gives $r \/ 4$, and the longitudinal derivative vanishes. Equation (122) is a nonnegative sum of powers with absolute exponents at most two, so $\| u M' \| lt.eq 2 M$. Finally use $D M = M' \/ \( 3 u^2 \)$ and (121).

The formal proof starts from the pressure definition in (124). Differentiation gives the last equality without a separate evolution axiom.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialBand.lean#L70")[Mix.measured] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialBand.lean#L76")[Mix.elastic] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialBand.lean#L87")[Mix.dominant] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialWork.lean#L41")[Mix.pressure\_work]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 75　Independent checks of source, geometry and stress
Define the two volume-weighted sectional quantities

#numberedeq("126")[$ X = V U B = frac(2 c', 9 u) \, #h(2em) Z = V U^2 = frac(4 c, 9 u^2) . $]

#statement[#strong[Theorem 59. Biaxial solutions.] For every member at every $u > 0$,]

#numberedeq("127")[$ 2 X + Z = M \, #h(2em) G_(alpha beta) = "diag" \( rho \, P \, P \, 0 \) $]

in an orthonormal frame. The curvature matrix is $J = "diag" \( X \, X \, Z \) \/ V$.

#strong[Proof.] Substitute $c$ and $c' = 1 - lambda + lambda u^3$ into (126) to obtain the first equality and normal component. The longitudinal component vanishes by $D U = - 2 \/ \( 3 u^6 \)$. Differentiate $B$ in the transverse component of Lemma 52 to find

#numberedeq("128")[$ - \( D U + D B + U^2 + B^2 + U B \) = - u M' \/ \( 4 V \) . $]

All other components vanish. Spatial sections of the full curvature and direct cofactors give the same $J$.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialField.lean#L39")[Mix.spectrum] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialField.lean#L64")[Mix.einstein] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/FrameTensor.lean#L70")[Tensor.shearing] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/FrameTensor.lean#L76")[Tensor.gravity]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 76　Two routes to the same prediction
#statement[#strong[Theorem 60. Report with directional dispersion.] In Theorem 59 take any earlier same-label reading $I_s$ and the local band. Use (81) for $hat(M)$ and write $Delta = X - Z$. Then]

#numberedeq("129")[$ V G_00 & = hat(M) = M_lambda \( u \) > 0 \,\ E & = sqrt(hat(M)^2 + 4 / 5 Delta^2) . $]

#strong[Proof.] The first route applies Theorem 35 with the normal constraint from Theorem 59. Two of the three sectional entries coincide. Equation (75) reduces the dispersion term to $4 Delta^2 \/ 5$. This gives a report using the earlier reading.

The second route computes the actual source from the initial calibration and identifies it with $V G_00$ by (127). Corollary 18 equates the routes and the report is unique.

The difference between total work and source is measurable here. It is strictly positive for $Delta eq.not 0$.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialWork.lean#L27")[Mix.earlier] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialWork.lean#L35")[Mix.actual] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/TensorReading.lean#L39")[Tensor.realized] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/TensorReading.lean#L50")[Tensor.calibrated]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 77　Counterexample 4. All directional data agree
#statement[#strong[Lemma 61. Matched event.] At $u = 1$ change the material parameter with the clock trial held fixed. Every member has]

#numberedeq("130")[$ \( a \, b \, c \) = \( 1 \, 1 \, 1 \) \, #h(2em) \( U \, U \, B \) = \( 2 \/ 3 \, 2 \/ 3 \, 1 \/ 3 \) . $]

The volume is one and the space is flat. Hence

#numberedeq("131")[$ J = "diag" \( 2 \, 2 \, 4 \) \/ 9 \, quad A = 16 \/ 405 \, quad E^2 = 112 \/ 135 . $]

At this event the source, band, conserved sum, balance report and every directional projection also agree.

#strong[Proof.] The endpoint functions and their first derivatives all equal one at unity, hence so does any convex combination. Use (123), (126) and (129) with the common trial transfer. Then $M = 8 \/ 9 \, med Delta = - 2 \/ 9$ yields (131).

The full ruler and rate tensors match. Accelerations and tangential stresses are free to differ.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialMetric.lean#L74")[Mix.joint] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialSigns.lean#L40")[Mix.matched] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialSigns.lean#L47")[Mix.faithful] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialWork.lean#L61")[Mix.first]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 78　Two slopes in proper time
#statement[#strong[Proposition 62. Source and total.] At the event of Lemma 61,]

#numberedeq("132")[$ D M = frac(4 \( 3 lambda - 2 \), 27) \, #h(2em) D \( E^2 \) = frac(32 \( 9 lambda - 7 \), 405) . $]

#strong[Proof.] For the first equality divide (123) by the lapse three. Differentiate (126) term by term using $c'' \( 1 \) = 3 lambda$ to get

#numberedeq("133")[$ Delta' \( 1 \) = frac(2 \( 3 lambda + 1 \), 9) \, #h(2em) D Delta = frac(2 \( 3 lambda + 1 \), 27) . $]

Differentiate the square in (129),

#numberedeq("134")[$ D \( E^2 \) = 2 M thin D M + 8 / 5 Delta thin D Delta . $]

Substitute Lemma 61 and (133) for the second equality. Since $E > 0$, divide by $2 E$ to obtain the proper time derivative of the total. Equation (125) only determines the source rate in the first term.

Using coordinate derivatives here would introduce a factor of three in both values.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialSigns.lean#L56")[Mix.response] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialWork.lean#L52")[Mix.initial\_change] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialWork.lean#L65")[Mix.rate] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialWork.lean#L77")[Mix.slope\_work]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 79　Stationary source and stationary total
#strong[Corollary 63. Two cancellations.] At the same matched event one obtains

#numberedeq("135")[$ lambda = 2 \/ 3 : & quad D M = 0 \, quad D E < 0 \,\ lambda = 7 \/ 9 : & quad D M > 0 \, quad D E = 0 . $]

#graphic("calibration-shear.svg")[Figure 7. The upper solid curve is total work and the lower dashed curve the source. Only the source has a horizontal tangent at the center on the left. Only the total does on the right.]

#strong[Proof.] Substitute both parameters into (132) and use $E > 0$ to read the signs. Pressure work vanishes for the first material. In the second, its contribution in (134) cancels the geometric one.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialSigns.lean#L74")[Biaxial.independent] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialSigns.lean#L67")[Biaxial.speeds] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialWork.lean#L48")[Mix.displacement]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 80　Power cannot be read from the common snapshot
#statement[#strong[Theorem 64. Directional data still fall short.] Write $cal(R)$ for all the matched inputs of Lemma 61. Even on the full field solutions of §75, no single function works for every material in]

#numberedeq("136")[$ D E = f \( cal(R) \) . $]

#graphic("calibration-slopes.svg")[Figure 8. Solid and dashed slopes cross zero at different points. The right panel enlarges the material interval around the two cancellations.]

#strong[Proof.] Theorems 59--60 and Proposition 58 certify every member. At the two endpoints (132) gives opposite power signs, while Lemma 61 gives the very same argument to the function.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/TensorReading.lean#L28")[Tensor.certified] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/TensorReading.lean#L39")[Tensor.realized] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialSigns.lean#L82")[Biaxial.no\_formula] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/TensorReading.lean#L45")[Tensor.fails]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 81　Counterexample 5. Two synchronizations in one spacetime
Does a unique balance report on a given slice remove the effect of synchronization? Take the compact space $S^1 times S^2$ with angular coordinate $x$ of period $2 pi$ and a unit sphere. Put

#numberedeq("137")[$ d s^2 = - d t^2 + d x^2 + d Omega_2^2 . $]

Space is at rest in these coordinates. Within the very same four-metric take the graphs

#numberedeq("138")[$ t = T \( s \, x \) = s + 1 / 2 sin s sin x \, #h(2em) s in bb(R) . $]

Differentiation in the clock label and spatial direction gives

#numberedeq("139")[$ T_s = 1 + 1 / 2 cos s sin x \, #h(2em) v = T_x = 1 / 2 sin s cos x . $]

Here $v$ denotes graph slope. Dispersion will be written separately. Both graph and slope respect the spatial period. $T_s$ compares times at a fixed coordinate and must be distinguished from the normal lapse in the presence of shift.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphClock.lean#L23")[Tilt.stamp] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphClock.lean#L28")[Tilt.clock] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphClock.lean#L31")[Tilt.spatial] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphClock.lean#L58")[Tilt.periodic]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 82　Coverage of the full spacetime
#statement[#strong[Lemma 65. Global foliation.] The smooth graphs (138) are disjoint and cover every event. The induced metric is]

#numberedeq("140")[$ d ell^2 = L^2 d x^2 + d Omega_2^2 \, #h(2em) L = sqrt(1 - v^2) gt.eq sqrt(3) \/ 2 . $]

#strong[Proof.] At fixed $x$, $T_s gt.eq 1 \/ 2$ gives strict monotonicity. For any $t$, since $\| T \( s \, x \) - s \| lt.eq 1 \/ 2$, we have

#numberedeq("141")[$ T \( t - 1 \, x \) lt.eq t - 1 \/ 2 < t < t + 1 \/ 2 lt.eq T \( t + 1 \, x \) . $]

The intermediate value theorem and strict monotonicity show that $T$ reaches the target exactly once. A nonvanishing derivative gives smooth local inverses and periodicity makes them agree around the circle.

On each leaf $d t = v thin d x$. Substitute into (137) and use $\| v \| lt.eq 1 \/ 2$ to obtain (140). Each leaf is spacelike with no degenerate points or missing spatial ends.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphClock.lean#L43")[Tilt.future] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphClock.lean#L49")[Tilt.global] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphClock.lean#L68")[Tilt.spacelike] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphClock.lean#L72")[Tilt.induced]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 83　Normal density remains unchanged
Along the $t \, x$ coordinates take unit vectors $T_0 \, X$, with orthonormal $Y \, Z$ on the sphere. The metric is a direct product. Its only independent nonzero sectional entry in this frame is the unit sphere curvature.

#statement[#strong[Lemma 66. Orthogonal projections.] The scalar curvature is two and]

#numberedeq("142")[$ G \( a \, b \) = a^0 b^0 - a^1 b^1 . $]

The future unit normal and unit circle tangent of the graph are

#numberedeq("143")[$ n = \( T_0 + v X \) \/ L \, #h(2em) e = \( v T_0 + X \) \/ L . $]

#strong[Proof.] Curvature contraction gives unit Ricci entries in both sphere directions and zero in the others. Subtracting half the trace times the metric gives (142). Substitution of $L^2 = 1 - v^2$ into (143) gives orthonormality and

#numberedeq("144")[$ G \( n \, n \) = 1 \, quad G \( n \, e \) = 0 \, quad G \( e \, e \) = - 1 . $]

Both spherical pressures vanish. An anisotropic source with tension along the circle supplies this stress.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ProductGravity.lean#L46")[Tilt.stress] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ProductGravity.lean#L55")[Tilt.ortho] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ProductGravity.lean#L65")[Tilt.projection] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ProductConnection.lean#L32")[Tensor.archived]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 84　Why a nonzero rate leaves this matrix unchanged
#statement[#strong[Lemma 67. Rank-one bending.] In the frame $\( e \, Y \, Z \)$ the normal strain rate and curvature combination are]

#numberedeq("145")[$ H = "diag" \( v_x \/ L^3 \, 0 \, 0 \) \, #h(2em) J = J_0 = "diag" \( 1 \, 0 \, 0 \) . $]

#strong[Proof.] Differentiate the normal in (143) along $x$ and contract with $e$. The normalization derivative multiplies an orthogonal term and drops out. Divide by $L$ for a unit tangent. The sphere factor is independent and contributes no other terms.

Every cofactor vanishes at rank at most one. Using arc length around the circle leaves the local spatial product of a line and a unit sphere. Apply (75).

At $x = pi \/ 2$, the first entry goes from zero at $s = 0$ to minus one half at $s = pi \/ 2$. The tilted family fails the rest condition of Theorem 41.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphStrain.lean#L30")[Tilt.bending] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphStrain.lean#L45")[Tilt.differs] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphStrain.lean#L49")[Tilt.flat\_compound] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphStrain.lean#L57")[Tilt.gauss]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 85　Bounding the proper circumference analytically
Put $ell \( s \) = integral_0^(2 pi) L thin d x$. Because $0 lt.eq v^2 lt.eq 1 \/ 4$, comparison of squares gives

#numberedeq("146")[$ 1 - v^2 lt.eq L lt.eq 1 - v^2 \/ 2 . $]

#statement[#strong[Lemma 68. Circumference bounds.] On every leaf,]

#numberedeq("147")[$ 2 pi - pi / 4 sin^2 s lt.eq ell \( s \) lt.eq 2 pi - pi / 8 sin^2 s . $]

#strong[Proof.] For every constant $a$, a primitive of $1 - a v^2$ is

#numberedeq("148")[$ x - frac(a sin^2 s, 4) (x / 2 + frac(sin 2 x, 4)) . $]

Evaluate at both ends of the period and integrate (146). In particular $ell \( 0 \) = 2 pi$ and $ell \( pi \/ 2 \)$ lies between seven eighths and fifteen sixteenths of that initial value. Every leaf has strictly positive circumference.

These bounds establish a strict difference without relying on a numerical evaluation of an elliptic integral.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphClock.lean#L74")[Tilt.bounds] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphLength.lean#L47")[Tilt.total] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphLength.lean#L56")[Tilt.range] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphLength.lean#L74")[Tilt.later]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 86　Any density using only the sectional matrix
#statement[#strong[Theorem 69. Slice obstruction.] Let $w$ be any single-valued real function of a symmetric three by three matrix. Use it unchanged on each leaf and integrate against proper volume. Write]

#numberedeq("149")[$ E_w \( s \) = integral_0^(2 pi) 4 pi L \( s \, x \) thin w \( J \( s \, x \) \) thin d x . $]

Then

#numberedeq("150")[$ E_w \( 0 \) = E_w \( pi \/ 2 \) med arrow.l.r.double med w \( J_0 \) = 0 . $]

#strong[Proof.] Lemma 67 makes the function value in the integrand constant, hence

#numberedeq("151")[$ E_w \( s \) = 4 pi w \( J_0 \) ell \( s \) . $]

By Lemma 68 the two circumferences differ. Equal readings force a zero constant. Conversely this gives zero on every leaf.

No continuity, linearity or positivity of $w$ is needed. Additional reference vectors, derivatives or nonlocal inputs enlarge the class of candidates.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/LeafTotals.lean#L28")[Tilt.factor] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/LeafTotals.lean#L34")[Tilt.obstruction] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/LeafTotals.lean#L39")[Tilt.all\_zero] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ProductConnection.lean#L60")[Tensor.separated]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 87　A finite discrepancy on actual balances
#strong[Corollary 70. Quantitative discrepancy.] The work density of Theorem 34 at $J_0$ has positive value $sqrt(1 + 4 \/ 5)$. Take whole-leaf reports $E_0 \, E_1$ from any two passing instruments at zero and $pi \/ 2$ respectively. Then

#numberedeq("152")[$ 0 < E_1 < E_0 \, #h(2em) E_0 \/ 16 lt.eq E_0 - E_1 lt.eq E_0 \/ 8 . $]

#graphic("calibration-slice.svg")[Figure 9. Three leaves in the same spacetime on the left. The right compares normalized work with an integral using a reference direction.]

#strong[Proof.] Theorem 42 fixes a unique report on each leaf. Use (151), multiply the bounds of Lemma 68 by the common factor and rearrange.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphStrain.lean#L71")[Tilt.work] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/LeafTotals.lean#L65")[Tilt.unique] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/LeafTotals.lean#L69")[Tilt.discrepancy] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/LeafTotals.lean#L48")[Tilt.nonzero]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 88　What a reference direction changes
#statement[#strong[Proposition 71. Reference integral.] Retain the original metric\'s unit time vector $T_0$. Use it for one of the two normal projections. Then on every leaf,]

#numberedeq("153")[$ Q \( s \) = integral_0^(2 pi) 4 pi L thin G \( n \, T_0 \) thin d x = 8 pi^2 . $]

#strong[Proof.] Equations (142) and (143) give

#numberedeq("154")[$ G \( n \, T_0 \) = 1 \/ L \, #h(2em) G \( n \, n \) = 1 . $]

Since $L > 0$, the denominator in the first expression cancels the proper volume factor. Integrate the resulting constant.

The two integrals answer different measurement questions. One takes both projections along the current normal. The other takes one projection along a common spacetime direction. This solution admits natural rest observers for the comparison.

A general system need not supply such a direction. The conserved sum has provided no selection rule for it.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/LeafTotals.lean#L81")[Tilt.compensated] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ProductGravity.lean#L65")[Tilt.projection] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ProductConnection.lean#L50")[Tensor.projection]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 89　Four separate independence questions
#strong[Scanning.] At fixed detector probability, ask if spatial order matters. When the observation time varies too, uniform tightness decides whether the disturbances of §29 vanish in the prescribed limit.

#strong[Stroke.] At fixed terminal loads, ask if the applied force path matters. Section 42 uses the constitutive tests and the doubling test.

#strong[Endpoints.] Repeat the same mechanical experiment with a different action endpoint function. The observables of §45 persist.

#strong[Synchronization.] Change simultaneity across space. Even if the other three questions are settled, Theorem 69 still applies. A proposal with positive density and proper volume must specify the family of slices on which it asserts conservation.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoublingTest.lean#L60")[Scale.absolute] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CalibratedWork.lean#L38")[Pilot.calibrated] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTest.lean#L86")[Sampling.criterion] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/LeafTotals.lean#L34")[Tilt.obstruction]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 90　The spatial limit that still remains
#strong[Noncompact case.] In the #link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/NETWORK.en.md")[network supplement], the axial clock density $\( 1 + x^2 \)^(- 2)$ is integrable. The sectional matrix has unit trace and the transverse area is $4 pi$. Already within axial radius $R$,

#numberedeq("155")[$ E \( \[ - R \, R \] \) gt.eq 8 pi R \, #h(2em) 4 pi integral_(bb(R)) \( 1 + x^2 \)^(- 2) thin d x = 2 pi^2 . $]

The first integral in (95) diverges here. The total clock count is finite and a clock-weighted average may stabilize. Proper volume integration still has no finite limit.

#strong[Compact case.] The obstruction in §86 needs no infinity at all. The example uses smooth densities on compact leaves.

Thus specifying a detector probability, proving integrability and specifying simultaneity are separate tasks. A normalized mean need not be an additive extensive total.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockBulk.lean#L67")[Patch.finite] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockBulk.lean#L87")[Patch.zero] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/LeafTotals.lean#L81")[Tilt.compensated] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FiniteClock.lean#L94")[Population.coexist]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 91　An independent experimental protocol
#strong[Preparation.] Check that all three reference half chords are nonzero. Measure port probabilities against phase. Recover positions from current and density gradient on the rod. Fix the reception weights before the test.

#strong[Transfer.] Compare (39) for two preparations with (41) for a transmitted pair. Under a finite time budget measure the tail weight for distant interference and report the error using (61).

#strong[Calibration.] Test the needle unloaded and under two proportional load pairs as in §§39--40. Measure the spectral response to virtual changes of scale independently.

#strong[Prediction.] Substitute the data in (90). Compare against an observed stroke and separately test N. A discrepancy can then be investigated through marker transfer, material response and curvature input.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BulkLaw.lean#L33")[Standards.complete] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhysicalReception.lean#L32")[Trial.retained] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoublingTest.lean#L48")[Scale.selects] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockEnergy.lean#L82")[Trial.recovered]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 92　From local action to distinguishable histories
#strong[Local action.] The pointer or stress tests in the #link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/NETWORK.en.md")[network supplement] bound local strength using the medium and an accessible local channel. A boundary condition of zero flow alone places no limit on how rapidly an internal operation can run in a small region.

#strong[Distinguishable pasts.] In the translating fields the continuity equation recovers velocity from current. The port law selects a unique trajectory. References turn differences into conserved dimensionless contrast and a marker carries it to the terminal. Equation (42) makes one zero reading a test of equality of all specified fields.

#strong[Resolution.] No uniform phase tolerance holds near reference degeneracy. A real instrument should report an uncertainty interval and whether it excludes zero. Exact zero testing goes beyond a finite sample.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L98")[Carriers.identifies] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L132")[Standards.physical] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BulkLaw.lean#L33")[Standards.complete] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosingClocks.lean#L137")[Closing.instability]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 93　Proof chain for the static whole-space equality
Follow the static argument in the #link("https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/CALIBRATION.proofs.md")[proof index]. The diagram uses short names within the namespace given there.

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

Read upwards. Common feedback fixes reference directions. Quantum optimization and transmission recover the source. The balance gives an independent geometric report. The normal constraint joins them. Static rulers equate the two results before integration.

Section 60 supplies a separate control proof that does not invoke reference clock conservation.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BulkLaw.lean#L87")[Frame.conserved] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockBulk.lean#L115")[Frame.control] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockCode.lean#L106")[Trial.transfer] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L92")[Standards.conserved]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 94　What Lean actually checks
#strong[Analysis.] Real derivatives, continuity, monotonicity, series, probability tails, causal reach and integral bounds use exact objects. The spatial limits retain their universal quantifiers.

#strong[Quantum.] The arguments use the complex operator algebra and infinite array of the network supplement. The transfer theorem gives the specified optimal gain. It supplies no general solution for the joint supply state and gravitational field of an arbitrary apparatus.

#strong[Gravity.] Starting from the given frame or spherical connection data, the proofs contract curvature, test every tensor component and verify the scale equations of the examples. Spatial quotients, physical interpretation of charts and instrument realization also rely on arguments in the text.

#strong[Scope.] The proofs check implications. Physical inputs D, N and P each require measurement.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/FrameTensor.lean#L28")[Tensor.components] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ProductConnection.lean#L32")[Tensor.archived] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/TensorReading.lean#L50")[Tensor.calibrated] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/TensorReading.lean#L45")[Tensor.fails]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 95　From source to kernel replay
#strong[Version.] The run uses Lean 4.24.0 with the repository\'s pinned Mathlib. The network supplement adds 42 modules with 745 named theorems and this supplement adds 39 modules with 313. Together the additions to version 5.5 comprise 1,058 named theorems.

#strong[Replay.] The #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/check_calibration.py")[checker] compiles all 97 supplement files in a fresh directory with warnings as errors and checks their axiom reports. The #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CalibrationAudit.lean")[replay] retains only upstream dependencies in its base environment and rechecks 22,148 declarations in 854 project modules, including 15,143 theorem constants. One theorem identical to an upstream result is replayed under a fresh name.

#strong[Accounting.] Constants include generated terms. Only propositional extensionality, classical choice and quotient soundness occur transitively. The #link("https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/CALIBRATION.txt")[log] and #link("https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/CALIBRATION.proofs.md")[index] pair each new theorem with its axiom report.
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 96　Checking for bypasses in the proof
#strong[Coverage.] The 97 roots cover 313 named theorems. The checks cover 3,046 internal pairs and 58 selected external pairs, 3,104 in all. Another list specifies 300 internal links from 73 critical conclusions. There are 4,671 prohibited targets across 118 groups.

#strong[Cuts.] For 83 triples, first require reachability from start to end. Then delete the outgoing edges of the middle result. Reachability must fail. For example, removing source transfer must disconnect the static total proof from reference clock response.

#strong[Parallel derivations.] Section 76 has two routes to calibration. Ten direct citation checks catch missing branches. Graph checks detect changes in proof structure. Physical independence still needs the operational analysis in §51.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BulkLaw.lean#L69")[Frame.predict] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CalibratedWork.lean#L61")[Pilot.static] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialWork.lean#L35")[Mix.actual] · #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialBand.lean#L62")[Mix.loaded]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 97　Negative controls and independent coordinates
#strong[Modified copies.] The #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/check_calibration.py")[checker] injects 370 faults into parsed test copies. These comprise one wrong module, two reports with an extra axiom, 73 broken paths, 118 forbidden dependencies, 83 missing routes, 83 bypasses and 10 direct citation deletions. Each test checks the rejection reason.

#strong[Independent calculation.] The #link("https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/calibration_cases.py")[symbolic program] runs 1,969 positive checks in 61 groups and 292 negative checks in 15 groups. It recomputes connections and Ricci tensors in coordinates for an anisotropic torus with variable lapse and a product spacetime with off-diagonal metric terms from tilted synchronization.

#strong[Interpretation.] Examples catch errors of sign, coefficient and lapse conversion. Universal statements and infinite limits use formal arguments. These counts remain separate.
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 98　Reproducing the experiments and proofs
Open the #link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/README.en.md")[environment guide] in the verification directory. The first run needs the pinned toolchain and mathematical library. Run in order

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

The final line should read CALIBRATION VERIFICATION PASSED. Omitting the last option checks finite examples and inventories only. Also run

#commands[
```sh
python calibration_plot.py --check
node check_calibration.mjs
python check_calibration_editions.py --pdf
```
]

These check #link("https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/calibration_plot.py")[figures], #link("https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/check_calibration.mjs")[six experiments] and #link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/check_calibration_editions.py")[both editions]. The #link("https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/calibration.html")[interactive page] works offline. The numerical regression makes 1,028,604 comparisons on 198,406 samples. Small screens were also tested in both languages. Floating point tests check the demonstration alone.
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 99　Conclusions and scope for falsification
#strong[Conservation.] Commonly driven references encode historical differences between specific gravitational fields in present readings. Complete marker transmission preserves the distinction. Causal coverage and appropriate initial weights turn pointwise decay at distant stations into a reception limit.

#strong[Gravitational work.] After tests of doubling, material response and field constraints, Theorem 44 gives static conservation and a dynamic scale law. Theorem 49 and Proposition 62 give actual power. Without material response, identical directional data can correspond to opposite power.

#strong[Universality.] Isolation alone supplies no readout dynamics, spatial integrability or preferred slicing. Both information shares use the same units in the specified experiments. This leaves an absolute total energy for arbitrary quantum and gravitational systems unestablished.

#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/paper.en.md")[Main paper] · #link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/NETWORK.en.md")[Network supplement] · #link("https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/CALIBRATION.proofs.md")[Proof index]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt,refs:true)[
= 100　References on common drive and tightness
References \[1--3\] give the background on integrals and group actions for sinusoidal oscillators. We prove invariance directly with whole turns recorded. Reference \[4\] gives context for tightness. Sections 29--31 prove the discrete criterion directly.

#strong[\[1\]] Shinya Watanabe, Steven H. Strogatz. Integrability of a globally coupled oscillator array. #emph[Physical Review Letters] #strong[70], 2391--2394 (1993). #link("https://doi.org/10.1103/physrevlett.70.2391")[DOI]

#strong[\[2\]] Shinya Watanabe, Steven H. Strogatz. Constants of motion for superconducting Josephson arrays. #emph[Physica D] #strong[74], 197--253 (1994). #link("https://doi.org/10.1016/0167-2789(94)90196-1")[DOI]

#strong[\[3\]] Seth A. Marvel, Renato E. Mirollo, Steven H. Strogatz. Identical phase oscillators with global sinusoidal coupling evolve by Möbius group action. #emph[Chaos] #strong[19], 043104 (2009). #link("https://doi.org/10.1063/1.3247089")[DOI]

#strong[\[4\]] Yu. V. Prokhorov. Convergence of Random Processes and Limit Theorems in Probability Theory. #emph[Theory of Probability & Its Applications] #strong[1], 157--214 (1956). #link("https://doi.org/10.1137/1101016")[DOI]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt,refs:true)[
= 101　References on quantum measurement and propagation
References \[5,6\] discuss estimation and distinguishability. Section 21 uses a specific square loss. Reference \[7\] concerns quantum limits of spacetime measurement. Section 34 studies permitted transfers with delays. Reference \[8\] gives context on propagation in quantum spin systems.

#strong[\[5\]] S. Personick. Application of quantum estimation theory to analog communication over quantum channels. #emph[IEEE Transactions on Information Theory] #strong[17], 240--246 (1971). #link("https://doi.org/10.1109/tit.1971.1054643")[DOI]

#strong[\[6\]] W. K. Wootters. Statistical distance and Hilbert space. #emph[Physical Review D] #strong[23], 357--362 (1981). #link("https://doi.org/10.1103/physrevd.23.357")[DOI]

#strong[\[7\]] H. Salecker, E. P. Wigner. Quantum Limitations of the Measurement of Space-Time Distances. #emph[Physical Review] #strong[109], 571--577 (1958). #link("https://doi.org/10.1103/physrev.109.571")[DOI]

#strong[\[8\]] Elliott H. Lieb, Derek W. Robinson. The finite group velocity of quantum spin systems. #emph[Communications in Mathematical Physics] #strong[28], 251--257 (1972). #link("https://doi.org/10.1007/bf01645779")[DOI]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt,refs:true)[
= 102　References on matter, gravity and rest
Reference \[9\] treats relativistic elasticity. Section 74 specifies a particular response to rulers. References \[10,11\] address gravitational initial data and fluctuations. Standard static spacetime terminology in \[12\] differs from the directional condition (91).

#strong[\[9\]] Brandon Carter, H. Quintana. Foundations of general relativistic high-pressure elasticity theory. #emph[Proceedings of the Royal Society of London A] #strong[331], 57--83 (1972). #link("https://doi.org/10.1098/rspa.1972.0164")[DOI]

#strong[\[10\]] Yvonne Choquet-Bruhat, Robert Geroch. Global aspects of the Cauchy problem in general relativity. #emph[Communications in Mathematical Physics] #strong[14], 329--335 (1969). #link("https://doi.org/10.1007/bf01645389")[DOI]

#strong[\[11\]] Bei Lok Hu, Enric Verdaguer. Stochastic Gravity: Theory and Applications. #emph[Living Reviews in Relativity] #strong[11], 3 (2008). #link("https://doi.org/10.12942/lrr-2008-3")[DOI]

#strong[\[12\]] Miguel Sánchez. On the geometry of static spacetimes. #emph[Nonlinear Analysis: Theory, Methods & Applications] #strong[63], e455--e463 (2005). #link("https://doi.org/10.1016/j.na.2004.09.009")[DOI]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt,refs:true)[
= 103　References on distinct gravitational energy problems
References \[13,14\] concern quasilocal energy and references. The positive mass results \[15,16\] use their own geometric and asymptotic hypotheses. Sections 65--66 study work in compact universes without identifying it with asymptotically flat mass.

#strong[\[13\]] J. David Brown, James W. York. Quasilocal energy and conserved charges derived from the gravitational action. #emph[Physical Review D] #strong[47], 1407--1419 (1993). #link("https://doi.org/10.1103/physrevd.47.1407")[DOI]

#strong[\[14\]] László B. Szabados. Quasi-Local Energy-Momentum and Angular Momentum in General Relativity. #emph[Living Reviews in Relativity] #strong[12], 4 (2009). #link("https://doi.org/10.12942/lrr-2009-4")[DOI]

#strong[\[15\]] Richard Schoen, Shing-Tung Yau. On the proof of the positive mass conjecture in general relativity. #emph[Communications in Mathematical Physics] #strong[65], 45--76 (1979). #link("https://doi.org/10.1007/bf01940959")[DOI]

#strong[\[16\]] Richard Schoen, Shing-Tung Yau. Positivity of the Total Mass of a General Space-Time. #emph[Physical Review Letters] #strong[43], 1457--1459 (1979). #link("https://doi.org/10.1103/physrevlett.43.1457")[DOI]
]
