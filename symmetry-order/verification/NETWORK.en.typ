// From clock fluctuations to gravitational work v5.5. Typst 0.15.2 with the eleven network-*.svg figures.
#let zh = false
#set document(title: "From clock fluctuations to gravitational work", keywords: ("Quantum measurement","Gravity","Information","Lean","称序守恒"), date: none)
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



#sheet(13.8pt,12.05pt,20.5pt)[
#show heading.where(level:1):it=>head(it.body)
= From clock fluctuations to gravitational work
#deck[How much history does isolation protect?]

#version[Preprint　·　Symmetry--order conservation, supplement 5.5　·　29 December 2026]

#strong[Abstract.] Take a space with all directional lengths fixed. Impose Einstein\'s equations, exclude signals from either infinite end and conserve a finite clock population. Two smooth gravitational histories can still agree throughout a final interval. We give the fields explicitly and identify a missing current response.

We study three independent tests. A shear wave bounds local interactions. Interference at one rod resolves the clock history on a tube. A two-load force probe assigns work from a physical zero. On the specified infinite quantum networks, two optimal prediction gains have constant sum. A loss in that experiment bounds the error in reading a source.

#strong[Scope.] We obtain conditional static conservation and a triaxial law. Positive work per length can still make the spatial total infinite. The proposed tests are falsifiable physical inputs. Their universality remains open.

#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/paper.en.md")[Paper]　#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/CONTROL.en.md")[Clock supplement]　#link("https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/NETWORK.proofs.md")[Proof index]　#link("https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/network.html")[Lab]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 1　Three conservation questions
#strong[Isolation.] Set the external drive ports to zero. Over the time window in question exclude a causal path from a spatial end into a finite region. Include the apparatus, controller and clock. Rates may differ across clocks and vary in time. On a compact space without boundary there is no end to check.

#strong[Identifiability.] Can one recover the entire set of tests on two preparations? Can two histories of the same equations meet on a slice? The first question concerns quantum transmission. The second also concerns the equations for gravity and matter. Both enter a general claim.

#strong[Energy.] Even perfect recovery of a dimensionless score leaves a choice of source, a force standard and a rule for adding measurements across space. Each step has its own failure example.

We set $c = ℏ = 1$, use signature $\( - \, + \, + \, + \)$ and write $gamma = 8 pi G$. Static means fixed lengths in every material direction. We impose no time-translation symmetry, asymptotic flatness or prior energy conservation.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Unmarked.lean#L51")[Machine.sealed] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L141")[Family.determines] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FiniteClock.lean#L94")[Population.coexist]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 2　Two independent optimizations
For two preparations $rho \, sigma$ of the same system, use a self-adjoint test $b$ to predict equally likely signs $+ 1 \, - 1$. Define the signal, the quadratic term and the gain over predicting zero.

#numberedeq("1")[$ ell \( b \) = 1 / 2 \( rho - sigma \) \( b \) \, quad Q \( b \) = 1 / 2 \( rho + sigma \) \( b^2 \) . $]

#numberedeq("2")[$ G \( b \) = 2 ell \( b \) - Q \( b \) \, #h(2em) I = 1 / 2 sup_b G \( b \) . $]

Nonnegative mean squared error gives $0 lt.eq I lt.eq 1 \/ 2$. Let $V$ be the additive subgroup of tests respecting the experimental symmetry. Select a baseline in this subgroup and permit an arbitrary correction $z$.

#numberedeq("3")[$ S_0 = 1 / 2 sup_(b in V) G \( b \) \, quad O_0 = 1 / 2 inf_(b in V) sup_z \[ G \( b + z \) - G \( b \) \] . $]

#statement[#strong[Proposition 1. Decomposition.] Both gains are nonnegative and $S_0 + O_0 = I$. At each baseline the corrected test ranges over the full space. Hence the inner supremum equals $2 I - G \( b \)$. Take the infimum over baselines. No optimum need be attained.]

This is a decomposition at one time. Conservation requires recovery of tests and their squares under evolution. The experiment is relative to the chosen preparations and tests.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L43")[Hybrid.sum] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L45")[Hybrid.order] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L77")[Hybrid.amount]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 3　A test that includes backreaction
Take three operators $T_d \, T_c \, T_k$ for the device, controller and clock in common units. A cross term $T_times$ appears when arms combine. Normalize by laboratory units. In the actual contact state $omega$ measure

#numberedeq("4")[$ T = T_d + T_c + T_k + T_times \, #h(2em) m = omega \[ \( X + lambda T + alpha upright(bold(1)) \)^2 \] + R . $]

Here $X$ measures geometry, $R gt.eq 0$ captures additional spread, and $lambda \, alpha$ are settings. Self-adjointness ensures $m gt.eq 0$. Expanding the square retains correlations. Squaring a sum of separate means generally loses information.

#strong[Definition 1. Joint symmetry and order.] Use two scoring arms $b \, d$. Include the factor of one half from (3) in the new payoff

#numberedeq("5")[$ F_m \( b \, d \) = 1 / 2 \[ 2 ell \( b \) - Q \( b \) - m Q \( d \) \] . $]

The symmetric test requires $b in V$ and $d = b$. Its optimal gain is $S$. Independently optimize residual gains of arbitrary two-arm corrections to those baselines. The infimum as in (3) gives $O$. Both are defined by observable losses. A microscopic model for $T$ follows.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Controller.lean#L198")[Bench.channel] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Controller.lean#L221")[Bench.gains] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L122")[Family.price] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L129")[Family.measured]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 4　What the symmetric test retains
Write $a$ for a signed reading of the clock field. Let tests depend on that reading. At realized labels related by reflection, require the restricted test to give the same operator.

#numberedeq("6")[$ \| a \| = \| a' \| med arrow.r.double med b \( a \) = b \( a' \) . $]

#statement[#strong[Theorem 2. Cost and reflection.] For single-arm gains $S_0 \, O_0$ under this restriction, the joint definition gives]

#numberedeq("7")[$ S = frac(S_0, 1 + m) \, #h(2em) O = O_0 + frac(m S_0, 1 + m) \, #h(2em) S + O = I . $]

#strong[Proof.] The restricted payoff satisfies

#numberedeq("8")[$ \( 1 + m \) F_m \( b \, b \) = G \( \( 1 + m \) b \) \/ 2 . $]

The restriction is stable under real scaling, so the substitution works both ways. In the full test the second arm can be zero, giving supremum $I$. Apply the correction argument of Proposition 1.

A pair on one label gives the usual quantum gain. Distinct labels permit a signed identity test with total $1 \/ 2$. Geometric discrimination can thus mask a difference of quantum sources. We compute the resulting source error below.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L47")[Hybrid.gain] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L81")[Hybrid.split] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L91")[Hybrid.fibre] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L106")[Hybrid.distinct]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 5　What conservation must pass
Let $U$ pull final observables back to the initial time. A surjection preserving addition, unit, product and adjoint recovers tests and squares. Average a preimage with its adjoint to obtain a self-adjoint preimage. It follows that

#numberedeq("9")[$ I \( rho compose U \, sigma compose U \) = I \( rho \, sigma \) . $]

By Theorem 2, the two costs, strains and reflection classes may differ. With the evolved preparations and available tests,

#numberedeq("10")[$ S_t + O_t = S_s + O_s . $]

#strong[Positive task.] Derive surjectivity on the infinite network from contact dynamics. Then exclude merging gravitational histories by a one-rod test. Check both external driving and signals from infinity.

#strong[Converse test.] If distinct histories attain the same complete state on a slice, an instantaneous score vanishing on twins and positive on every distinct past cannot be conserved. We exhibit the fields. Retaining a separate past label changes this question.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L658")[Array.history] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L662")[Array.past] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L118")[Family.inversion] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L114")[Family.weighted]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 6　Three wirings of one source
Take joint amplitudes $d \, c \, k$ of the device, controller and clock, with $B = B^(*) = B^(- 1)$ on the working port. Set $\[ a \] = a^(*) a$ and ${ a \, b } = a^(*) b + b^(*) a$. Angle brackets refer to a single contact state. Write

#numberedeq("11")[$ D = chevron.l \[ d \] chevron.r \, quad C = chevron.l \[ c \] chevron.r \, quad K = chevron.l \[ k \] chevron.r \, quad J = chevron.l { c \, B k } chevron.r . $]

Take a clock reserve parameter $u gt.eq 0$. Require the normal source in working mode and the two comparison readings to satisfy

#numberedeq("12")[$ M = D + C + \( 1 + u \)^2 K + J \, $]

#numberedeq("13")[$ W_plus.minus = D + chevron.l \[ c plus.minus k \] chevron.r + u \( u + 2 \) K . $]

#strong[Physical input.] Over proper duration $h$ the half-difference and external signal $e$ drive a turn. The sign of the frequency selects its orientation. Closing the port gives

#numberedeq("14")[$ f = \( W_(-) - W_(+) \) \/ 2 = - chevron.l { c \, k } chevron.r . $]

The working reading is the expectation of $\[ d \] + \[ c + B k \] + u \( u + 2 \) \[ k \]$ and is nonnegative. This model connects the gravitational source to the rotation while permitting separate measurements. It sets no direct bound on frequency.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Controller.lean#L104")[Source.expand] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Controller.lean#L109")[Source.measured] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Controller.lean#L114")[Source.contact] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Controller.lean#L302")[Contact.zero\_input]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 7　Reading a joint source
Use the same finite set of Kraus operators $z_i$ on the two arms. Define

#numberedeq("15")[$ sum_i z_i^(*) z_i = upright(bold(1)) \, #h(2em) sum_i \[ z_i a \] = \[ a \] . $]

#numberedeq("16")[$ T_i = \[ z_i d \] + \[ z_i \( c + B k \) \] + u \( u + 2 \) \[ z_i B k \] . $]

#statement[#strong[Proposition 3. Recombination.] Real gains $g_i$ give a self-adjoint reading $T \( g \) = sum_i g_i T_i$ for (4). Unit gains recover the full working source operator, of mean $M$.]

#strong[Proof.] Combine the arms before reading the second square. Completeness retains the interference. The third square uses $\[ B k \] = \[ k \]$. Sum the three terms. The second moment of a weighted reading also retains ordered products across channels.

For scalar geometry $X$ one can offset the joint mean in (4) and measure fluctuations. Even when the field equation uses only the mean, the cost can be large. Distant stations will give an unbounded sequence.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L63")[Meter.resolution] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L74")[Meter.coherent] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L206")[Meter.normal] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L210")[Meter.gains]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 8　Contrast between the two arms
Let $p$ be the distribution on the isolated controller arm and $q$ that on the working clock arm. Specify the unnormalized counts by

#numberedeq("17")[$ chevron.l \[ z_i c \] chevron.r = C p_i \, #h(2em) chevron.l \[ z_i B k \] chevron.r = K q_i . $]

If one arm has zero intensity, any normalized law represents it. This avoids division by zero. Define affinity and contrast by

#numberedeq("18")[$ A = sum_i sqrt(p_i q_i) \, #h(2em) delta = 1 - A = 1 / 2 sum_i \( sqrt(p_i) - sqrt(q_i) \)^2 . $]

This is a normalization of squared Hellinger distance. It lies between zero and one, vanishes exactly for identical laws and varies continuously with both probability vectors.

#statement[#strong[Lemma 4. Common postprocessing.] For a common stochastic report $R$ we have $delta \( p R \, q R \) lt.eq delta \( p \, q \)$. At each output $j$ apply Cauchy--Schwarz,]

#numberedeq("19")[$ sum_i sqrt(p_i q_i) thin R_(i j) lt.eq sqrt(\( p R \)_j \( q R \)_j) . $]

Sum over outputs. Mixing reports can only weaken the rate constraint obtained from contrast.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L98")[Law.difference] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L110")[Law.zero] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L385")[Law.coarser] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L401")[Law.continuous]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 9　A sharp rate bound from the pointer
Put $L = 2 sqrt(C K)$. The cross term of the working arms satisfies the visibility bound

#numberedeq("20")[$ \| J \| lt.eq L A \, #h(2em) \| f \| lt.eq L . $]

#strong[Proof.] For any amplitudes $a \, b$, the quadratic $chevron.l \[ a + t b \] chevron.r$ is nonnegative for every real parameter. Its discriminant bounds the mixed term by twice the product of root mean squares. Apply this per outcome and sum. Apply it directly to (14) for the second bound.

#statement[#strong[Theorem 5. Pointer bound.] With the external port closed,]

#numberedeq("21")[$ D + \( u + delta \) \| f \| lt.eq M . $]

Expand the following remainder. Every term is nonnegative.

#numberedeq("22")[$ M - D - \( u + delta \) \| f \| & = \( sqrt(C) - \( 1 + u \) sqrt(K) \)^2\  & quad + J + L A\  & quad + \( u + delta \) \( L - \| f \| \) . $]

The result permits noncommuting amplitudes and general joint states. When both reserve and contrast vanish it bounds only the direct device cost. To test the coefficient we now build a source attaining equality.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L149")[Trials.each] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L158")[Trials.visibility] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L164")[Trials.residual] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L176")[Trials.bound]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 10　Equality for every pair of laws
Given any finite laws $p \, q$, take real nonnegative unit vectors $x_i = sqrt(p_i) \, y_i = sqrt(q_i)$ in complex Euclidean space. Their sum is nonzero and their inner product is the affinity. Put

#numberedeq("23")[$ B = 2 P_(x + y) - upright(bold(1)) \, #h(2em) B x = y \, #h(2em) B^2 = upright(bold(1)) \, $]

where $P$ denotes orthogonal projection. Read coordinate projections in state $x$. For real $r \, s$ take

#numberedeq("24")[$ d = s upright(bold(1)) \, quad c = - \( 1 + u \) r upright(bold(1)) \, quad k = r upright(bold(1)) . $]

The isolated arms have the prescribed laws. Substitution gives

#numberedeq("25")[$ f = 2 \( 1 + u \) r^2 \, #h(2em) J = - 2 \( 1 + u \) r^2 A . $]

All three terms in (22) vanish. Taking $r eq.not 0$ rules out every larger coefficient.

#strong[Implication.] With a closed port and no floor on reserve or contrast we can hold $M = 1$ at arbitrarily large frequency. A source attaining equality need not pass a further test of material response to shear. The two model classes can have different rate bounds.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L262")[Sharp.sends] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L319")[Sharp.reads] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L328")[Sharp.equality] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L364")[Sharp.maximal]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 11　From samples to a whole interval
Fix a finite alphabet for one link. Log the two sets of probabilities as continuous functions of reference time. They must agree with actual readings at pulse times. Define

#numberedeq("26")[$ eta \( t \) = u + delta \( p \( t \) \, q \( t \) \) \, #h(2em) eta_(*) = min_(t in \[ t_0 \, T \]) eta \( t \) . $]

#strong[Corollary 6. Closed interval test.] If $u > 0$ or the two laws differ everywhere on the closed interval, then $eta_(*) > 0$. At each sealed contact,

#numberedeq("27")[$ \| f_n \| lt.eq \( M_n - D_n \) \/ eta_(*) lt.eq M_n \/ eta_(*) . $]

#strong[Proof.] Square roots of probabilities and their finite sums are continuous. Compactness gives the minimum. A zero minimum would give identical laws and zero reserve there. Apply Theorem 5.

This does not prescribe one common positive threshold for all links. Their minima can be arbitrarily small. Checking only the sampled pulses misses a possible zero at an accumulation point.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L124")[Law.positive] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L426")[Log.minimum] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L445")[Log.positive] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L447")[Log.rate]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 12　Example 1. A blind endpoint
Use one qubit. Set $u = D = e = 0$ and swap the coordinates with $B = sigma_x$. Take

#numberedeq("28")[$ t_n = pi / 2 \( 1 - 2^(- n) \) \, quad delta_n = 2^(- n - 1) \, quad Delta t_n = pi delta_n \/ 2 . $]

Put $r_n = sqrt(delta_n \( 2 - delta_n \))$ and use the two arm distributions

#numberedeq("29")[$ p_n = 1 / 2 \( 1 + r_n \, 1 - r_n \) \, #h(2em) q_n = \( p_(n \, 2) \, p_(n \, 1) \) . $]

Number the entries from one. Use componentwise square roots of $p_n$ as input, clock amplitude $k_n = \( 2 delta_n \)^(- 1 \/ 2) upright(bold(1))$ and its negative for the controller. Evaluate the affinity and the working load.

#numberedeq("30")[$ A_n = 1 - delta_n \, #h(2em) M_n = 1 \, #h(2em) f_n = 1 \/ delta_n . $]

The probability records extend continuously to $T = pi \/ 2$ by substituting $delta \( t \) = 1 \/ 2 - t \/ pi$ in the laws. The distributions differ on every pulse and agree at the endpoint. The required amplitudes and rate diverge.

The contact states calibrate successive pulses. The transport test follows a single observable. The example does not generate all calibrating states from a single autonomously evolving input state.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/BlindClock.lean#L105")[Endpoint.continuous\_ctl] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/BlindClock.lean#L156")[Endpoint.law] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/BlindClock.lean#L161")[Endpoint.present] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/BlindClock.lean#L180")[Endpoint.calibration]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 13　No terminal quantum map
By (28) and (30), every turn has angle $pi \/ 2$. Up to a phase irrelevant to conjugation, each gate swaps the coordinates. Pull back $P = \| 0 chevron.r chevron.l 0 \|$ repeatedly.

#numberedeq("31")[$ norm(U_(n + 1) P - U_n P) = norm(B P B - P) > 0 . $]

There is no norm limit. Thus no terminal readout giving a norm limit on every input exists. The port stays closed throughout. Zero external drive alone cannot guarantee historical readout.

#graphic("network-pointer.svg")[Figure 1. Source and half modulus per unit rate at left. Log rate and elapsed time fraction at right.]

A separate experiment in the next section measures the half modulus. This saturated family can pass the corresponding causal test only at unit contrast.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/BlindClock.lean#L232")[Endpoint.angle] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/BlindClock.lean#L266")[Endpoint.jump] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/BlindClock.lean#L271")[Endpoint.unsettled] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/BlindClock.lean#L283")[Endpoint.failure]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 14　A differential strain test
#strong[Proposal A.] Hold the working reflection, state and device fixed. A small shear $r$ changes the control amplitude to $\( 1 + r \) c$ and the clock amplitude to $\( 1 - r \) k$. This is a measurable material response. Neither the source nor the angle is held fixed by the law.

Expanding the working load gives an exact quadratic.

#numberedeq("32")[$ M \( r \) = M + L_s r + 1 / 2 mu r^2 \, $]

#numberedeq("33")[$ L_s = 2 \[ C - \( 1 + u \)^2 K \] \, quad mu = 2 \[ C + \( 1 + u \)^2 K - J \] . $]

Reverse the clock amplitude alone and read $M_(upright(r e v))$. The combined square in this wiring remains nonnegative. Hence

#numberedeq("34")[$ mu = 2 \( M_(upright(r e v)) - D \) gt.eq 0 . $]

One can measure the same number without reversing the clock. At any nonzero test strain,

#numberedeq("35")[$ mu = \[ M \( r \) + M \( - r \) - 2 M \( 0 \) \] \/ r^2 . $]

A discrepancy refutes the amplitude model. The test detects cancelling amplitudes even for identical arm labels.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ElasticClock.lean#L46")[Elastic.series] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ElasticClock.lean#L52")[Elastic.reverse] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ElasticClock.lean#L65")[Elastic.positive] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ElasticClock.lean#L87")[Elastic.modulus\_read]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 15　Testing the modulus by propagation
#strong[Proposal B.] Freeze the background in a local frame. For a sample with $L_s = 0$ let $Pi$ denote transverse pressure integrated over the same volume. Require $0 < M + Pi$ and $Pi lt.eq M$. Test the local momentum equation for displacement $xi$,

#numberedeq("36")[$ \( M + Pi \) xi_(t t) = partial_z M' \( partial_z xi \) . $]

#statement[#strong[Lemma 7. Wave speed.] The harmonic family $xi = A cos \( z - v t \)$ solves this equation at all amplitudes and positions exactly when]

#numberedeq("37")[$ \( M + Pi \) v^2 = mu . $]

#strong[Proof.] The common cosine has coefficients $- A \( M + Pi \) v^2$ and $- A mu$. Evaluate at unit amplitude and zero phase for necessity. Substitute for sufficiency.

Equation (34) guarantees a real mode. Requiring all such speeds to stay within the light cone is equivalent to

#numberedeq("38")[$ mu lt.eq M + Pi lt.eq 2 M . $]

The speed test concerns nondispersive modes of this local equation. Further degrees of freedom or dispersion call for another test. Closing a port supplies no such equation.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ElasticClock.lean#L78")[Elastic.stress] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ElasticClock.lean#L139")[Elastic.dispersion] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ElasticClock.lean#L151")[Elastic.exists\_mode] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ElasticClock.lean#L156")[Elastic.cone]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 16　A rate bound without a pointer
#statement[#strong[Theorem 8. Shear bound.] Under A, B and the causal speed test, a closed port with $u gt.eq 0$ satisfies]

#numberedeq("39")[$ D \/ 2 + \( 1 + u \) \| f \| lt.eq M . $]

#strong[Proof.] A combination of source and modulus cancels the interference. Use (20) and the arithmetic--geometric mean inequality.

#numberedeq("40")[$ M + mu \/ 2 = D + 2 C + 2 \( 1 + u \)^2 K gt.eq D + 2 \( 1 + u \) \| f \| . $]

By (38) the left side is at most $2 M$. The bound remains informative at zero reserve with no pointer log.

#strong[Sharpness.] For each $u$ take a qubit with $B = sigma_x$ in the first basis state. Set $d = 0 \, k = upright(bold(1)) \, c = - \( 1 + u \) upright(bold(1))$. Then $J = L_s = 0$ and

#numberedeq("41")[$ M = 2 \( 1 + u \)^2 \, #h(2em) f = 2 \( 1 + u \) \, #h(2em) mu = 2 M . $]

Set $Pi = M$. The mode has speed one and equality holds. Any larger rate coefficient rejects this admissible sample.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ElasticClock.lean#L179")[Elastic.certificate] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ElasticClock.lean#L183")[Elastic.local\_rate] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrainClosure.lean#L45")[Edge.sharp] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrainClosure.lean#L57")[Edge.necessary]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 17　Which test rejects the example?
Return to Example 1. Cancellation holds the mean at one, but the strain exposes two large amplitudes. By (30) and (33),

#numberedeq("42")[$ mu_n \/ 2 = \( 2 - delta_n \) \| f_n \| = 2 \/ delta_n - 1 > 1 . $]

Even the largest permitted transverse pressure fails the speed test. This rejection can be observed on each pulse.

#strong[Two sufficient conditions.] Use (27) with a pointer log or (39) with a shear response. When both are available, take the smaller bound. A material equation realizing $M$ in (39) turns a geometric reading into a proper rate bound.

In our unit-radius tube the field equations also force $L_s = 0$. The remaining mechanics come from material tests. An angle bound on a reference clock requires multiplying (39) by a clock conversion factor, which can be unbounded in space.

We next find the finite region needed for a local observation.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrainClosure.lean#L67")[Edge.failure] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StressField.lean#L74")[Response.equivalence] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StressField.lean#L134")[Medium.control] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Unmarked.lean#L108")[Machine.strength]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 18　From signal times to a network
Number sites and links separately by natural numbers. Link $e$ can connect any finite set $F_e$. Each site touches finitely many links. Each link has a positive delay $d_e$. We need no common upper bound on degree, support ∅ or local rate.

#strong[Backward tracing.] Start at site $v$ with nonnegative time remaining $r$. If two sites share a link and time permits, allow a step

#numberedeq("43")[$ \( v \, r \) arrow.r \( w \, r - d_e \) \, quad v \, w in F_e \, quad d_e lt.eq r . $]

Denote sites reachable from a finite set $S$ within budget $r$ by $B \( S \, r \)$, including zero steps. Allow returns, repeated visits and steps staying at the same site.

#strong[Definition 2. Causal coverage.] Every backward walk terminates. Equivalently no starting site admits an infinite walk of finite total delay. We first analyze possible signal paths. Later we derive coverage from light cones and rods.

This condition still permits arbitrarily many brief contacts that keep the signal local.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L42")[Layout.earlier] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L54")[Layout.Reach] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L82")[Layout.ball] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L46")[Layout.covered]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 19　Finite reachable regions
#statement[#strong[Theorem 9. Spatial criterion.] In the locally finite network just defined, causal coverage is equivalent to]

#numberedeq("44")[$ forall v \, med r gt.eq 0 \, #h(2em) B \( { v } \, r \) med upright("finite") . $]

#strong[Forward direction.] Order states by treating successors in (43) as smaller. Absence of infinite descent permits well-founded induction. Each state has finitely many immediate successors. Its reachable set lies in the union of its starting site and the reachable sets of the successors. The induction hypothesis gives a finite union of finite sets. Take another finite union for the starting sites.

#strong[Converse.] An infinite walk stays inside one finite ball. Only finitely many links touch that ball, so all delays used have a positive lower bound $d$. After $n$ steps the remaining time satisfies

#numberedeq("45")[$ 0 lt.eq r_n lt.eq r_0 - n d . $]

This is impossible for large step counts. We only minimize delay inside a finite ball already located. A global minimum would exclude many redshift profiles.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L48")[Layout.wellFounded] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L98")[Layout.finite\_from] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L124")[Layout.delay\_floor] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L160")[Layout.coverage\_iff]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 20　Constructing a scalar witness
#statement[#strong[Theorem 10. Scalar form.] Causal coverage is also equivalent to a site function $b$ satisfying]

#numberedeq("46")[$ \# { v : b \( v \) lt.eq r } < oo \, #h(2em) \| b \( w \) - b \( v \) \| lt.eq d_e quad \( v \, w in F_e \) . $]

#strong[Construction.] Express delays in a fixed time unit. Over all starting sites and budgets reaching $z$ take

#numberedeq("47")[$ b \( z \) = inf { v + t : z in B \( { v } \, t \) \, med t gt.eq 0 } . $]

The site itself supplies an admissible start. All costs are nonnegative. Extending a path increases the cost by the delay of that step. Take the infimum and interchange endpoints to get the second part of (46).

If $b \( z \) lt.eq r < N$ for a natural number $N$, choose a cost strictly below $N$. Both its starting index and budget are below $N$. Theorem 9 gives finiteness. A cheapest path need not exist.

Conversely a bounded budget confines every path to a sublevel set. Apply (46) and Theorem 9. The enumeration helps construct a witness, but the criterion is invariant under relabeling.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L185")[Layout.available] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L195")[Layout.bound] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L204")[Layout.edge] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L212")[Layout.witnessed]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 21　Two outcomes for accelerating clocks
On the half-line connect consecutive positive integers. Link $j$ has delay $d_j$. Starting at the first station, reaching station $n + 1$ costs

#numberedeq("48")[$ b \( n + 1 \) = sum_(j = 1)^n d_j . $]

A divergent sum gives a witness in (46). A convergent sum gives an infinite outward walk at finite cost. The individual delays may tend to zero in either case. The test therefore adds costs along paths.

#graphic("network-transit.svg")[Figure 2. Harmonic and geometric delays at dyadic cutoffs. The right panel uses log lapse for three media with zero initial slope.]

The right panel anticipates the field equation calculation. A finite optical endpoint defeats this exclusion mechanism. If all gates are idle, the history is still recoverable.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L169")[Layout.test] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L160")[Layout.coverage\_iff] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MaterialLaw.lean#L156")[Timeline.threshold]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 22　Simultaneous contacts
Assign to each site set $S$ a local algebra $cal(A) \( S \)$. Inclusions of sets give inclusions of algebras. Disjoint regions commute. Finite-support probes are norm dense in the global $C^(*)$ algebra. Observables may be nonlocal limits.

The reference clock has countably many steps. Countably many links can act in a step provided their actual supports $D_(i e)$ are pairwise disjoint there. The matching may change at the next step. Let

#numberedeq("49")[$ D_(i e) subset F_e \, #h(2em) B_(i e) in cal(A) \( D_(i e) \) \, #h(2em) B_(i e)^2 = upright(bold(1)) . $]

Suppressing a scalar phase, the gate produced by an actual contact has the form

#numberedeq("50")[$ R = cos theta thin upright(bold(1)) - i sin theta thin B \, #h(2em) U x = R^(*) x R . $]

Take signed angle $theta = f h$. Disjointness implies commutation within a step. Gates missing a probe\'s support fix it. A gate and its inverse preserve each local algebra containing the gate\'s support.

We have not yet formed an infinite product. All estimates start with finite lists.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L220")[Network.Local] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L339")[Network.Array] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L371")[Array.physical] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L395")[Array.swap]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 23　The inverse obeys the same delay
#strong[Proposal C.] A gate can take an observable outside its region only when the step duration $Delta_i$ is at least the delay $d_e$ of link $e$. Local transmission tests can check this. A short contact may still rotate a state at one site.

#statement[#strong[Lemma 11. Inverse gate.] For (50) set $c = 2 cos theta$. Then]

#numberedeq("51")[$ U^(- 1) x = U^2 x - \( c^2 - 1 \) \( U x - x \) . $]

#strong[Proof.] From $R + R^(*) = c upright(bold(1))$ obtain $R^2 = c R - upright(bold(1))$. Substitute for the two squares in $U^2 x$ and use unitarity to get (51). A linear subspace invariant under the forward gate is therefore invariant under its inverse.

Proposal C follows for the inverse. The proof uses the quadratic relation of a reflection. A general isometric embedding in infinite dimensions can lack an inverse, so norm preservation alone is insufficient.

To invert a finite network, reverse both the steps and each layer\'s list.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/CausalClock.lean#L329")[Cone.back] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L241")[Local.restore] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L390")[Array.brief] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L500")[Array.reverse]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 24　One layer cannot relay a signal twice
#statement[#strong[Lemma 12. One layer.] Let the probe be in $B \( S \, r \)$. At step $i$ take a finite list containing every link touching this ball, without repetitions and in any order. All lists give the same probe, and]

#numberedeq("52")[$ U_i cal(A) \( B \( S \, r \) \) subset cal(A) \( B \( S \, r + Delta_i \) \) . $]

#strong[Proof.] Commute gates whose actual supports miss the original ball to act first. They fix the input and can be removed. Of the remaining gates, those that can enlarge support meet the delay test. Each has a site in the original ball, so its entire support lies in the enlarged ball.

Short contacts preserve the enlarged ball algebra. Long contacts have support inside it. This proves the inclusion. Disjointness prevents a newly reached site from relaying again in that layer. Commutation gives order independence.

Permitted link footprints can overlap. Disjointness concerns the parts actually used at the same step.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L267")[Layer.sweep] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L301")[Layer.switch] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L311")[Layer.scan] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L464")[Layer.pass]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 25　From isolation to a finite region
Let $T$ bound the window duration and take nonnegative time steps. Require causal coverage and closed external ports. The first test concerns entry from a spatial end. The second concerns external drive.

#statement[#strong[Theorem 13. Exact cuts both ways.] For any finite support $S$ take]

#numberedeq("53")[$ K \( S \, T \) = { e : F_e ∩ B \( S \, T \) eq.not ∅ } . $]

This is a finite set. Once each step contains those links, adding others or reordering within that step leaves forward and inverse readings of the local probe unchanged. The conclusion holds simultaneously at all finite step counts.

#strong[Proof.] Theorem 9 and local finiteness give the finite set. Apply Lemma 12 along the list. Its duration never exceeds $T$. For the inverse use Lemma 11 and invariance of duration under reversal. The cut may depend on region and time window, uniformly in the number of steps.

No summability of rates over space has been used. Excluding an infinite signal path confines each local experiment to finitely many links.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L367")[Array.isolated] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L510")[Array.two\_scans] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L497")[Array.finite\_near] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L625")[Array.stable\_cut]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 26　Rates on the reference clock
Let every link pass its own pointer or shear test. Proper duration is $h_(i e) = N_(i e) Delta_i$ with $N_(i e) > 0$. Require the normal source and lapse at contacts to lie below continuous envelopes $M_e \( t \) \, N_e \( t \)$ for that link. We derive them below from the tube field and cell volume.

#statement[#strong[Theorem 14. Local bounds.] Write $p \( g \) = max \( 1 \, max_t g \( t \) \)$. Use the minimum in (26) for $a_e$ on a pointer link, and $1 + u$ on an elastic link. Under isolation,]

#numberedeq("54")[$ C_e = frac(p \( M_e \) p \( N_e \), a_e) \, #h(2em) max \( \| f_(i e) \| \, N_(i e) \| f_(i e) \| \) lt.eq C_e . $]

#strong[Proof.] Port closure permits (27) or (39). The compact time window gives finite peaks. Maximize on the finite set (53), including one for the empty case, to bound all steps.

This controls the actual angular rate on each clock. It leaves rates arbitrarily far away free and does not bound the norm of the source operator by its mean.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ElasticClock.lean#L221")[Certificate.rate] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L525")[Array.cap] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L534")[Array.ceiling] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L581")[Array.strength]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 27　Convergence through infinitely many steps
For one link, (50) and $\| sin y \| lt.eq \| y \|$ give

#numberedeq("55")[$ norm(U_(i e) x - x) lt.eq 2 C_e Delta_i norm(x) . $]

Write the difference using the commutator of rotor and probe. The scalar cosine drops out. Conjugation is isometric, so add the errors along any finite layer list. The same estimate holds for inverse gates.

Fix a finite cut $K$. Let $U_(K \, n)$ be the pullback for the first $n$ steps. For $m gt.eq n$, both directions obey

#numberedeq("56")[$ norm(U_(K \, m)^(plus.minus 1) x - U_(K \, n)^(plus.minus 1) x) lt.eq 2 norm(x) sum_(e in K) C_e sum_(i = n)^(m - 1) Delta_i . $]

#strong[Proof.] Add one layer at a time. For a new left factor use invariance of the input norm. For a right factor cancel the common isometry. Sum in time. The last sum is a difference of bounded monotone timestamps and vanishes uniformly in the upper endpoint.

Theorem 13 now reduces the limit on a local probe to completeness at a fixed finite cut.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L546")[Array.jump] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L556")[Array.single] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L570")[Array.regular\_cut] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L633")[Array.direct]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 28　The limit remains invertible
Let $U_n$ retain the first $n$ steps and first $n$ links. By Theorem 13, both sequences on a finite-support probe eventually agree exactly with a fixed spatial cut. Equation (56) makes both sequences Cauchy.

For any global observable $x$ choose a local approximation $y$. In the forward direction,

#numberedeq("57")[$ norm(U_n x - U_m x) lt.eq 2 norm(x - y) + norm(U_n y - U_m y) . $]

The inverse satisfies the same estimate. Density and completeness yield pointwise norm limits $U \, V$. Continuity preserves unit, product and adjoint. Finally,

#numberedeq("58")[$ norm(U V x - x) lt.eq norm(\( U - U_n \) V x) + norm(V x - U_n^(- 1) x) . $]

Both terms vanish. Interchange the directions for $V U = 1$. Invertibility follows from two limits, without postulating recovery.

#statement[#strong[Theorem 15. Quantum history.] In the model of Theorem 14, the limit is an automorphism. Agreement on all final readings implies agreement on all initial readings. Equations (9) and (10) hold.]

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L625")[Array.stable\_cut] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L640")[Array.reversed] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L649")[Array.bijective] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L658")[Array.history]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 29　Exhaustions and iterated limits
At approximation $j$ use a finite list without repetition per layer. Require every fixed finite set of links to appear in every layer eventually. Let the time cutoff $n_j$ tend independently to infinity. The lists need not be nested.

#statement[#strong[Theorem 16. Common limit.] In both directions each observable converges to the result of Theorem 15. With rectangular cuts, taking space or time first gives]

#numberedeq("59")[$ lim_m lim_n U_(m \, n)^(plus.minus 1) x = lim_n lim_m U_(m \, n)^(plus.minus 1) x = U^(plus.minus 1) x . $]

#strong[Proof.] For a local probe, every exhaustion eventually contains (53), so exact truncation and (56) give the common limit. At fixed time cutoff, spatial scans stabilize. At fixed spatial cutoff, use (56) in time. Reapply the same exact cut and extend by (57).

Convergence is per probe. A detector moving out with the station index is outside this quantifier. Convergence of work on enlarging regions is another question.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L676")[Array.locality] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L704")[Array.simultaneous] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L792")[Array.interchange] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L712")[Array.conservation]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 30　Identifiability and single-shot success
#strong[Operational meaning.] Identifiability concerns expectations of all allowed tests. If one initial test separates two preparations, send it to the final time using the inverse. The difference is preserved. Conversely, agreement on all final readings gives agreement on all earlier allowed tests.

For a test of norm at most one, recovering it within $epsilon.alt$ changes the difference of expectations by at most $2 epsilon.alt$. Each normalized positive functional has norm one. Thus a sufficiently accurate finite-support approximation to the recovered test preserves a strict difference.

#strong[Limit.] Nonorthogonal quantum states need not be distinguished perfectly in one shot. Recovery of an observable does not copy the unknown state for multiple observers. We compare statistics on identically prepared trials.

The proof so far fixes the gate protocol. If different preparations change the geometry and hence the protocol, inserting different pullbacks in (9) is unjustified. We must identify the field branch as well.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L662")[Array.past] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L676")[Array.locality] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L141")[Family.determines]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 31　Which inputs must be measured?
Theorem 14 has three seemingly abstract inputs. We next use one clock material to determine light cones, normal source and proper durations at the stations, testing each input.

#strong[Spatial end.] Test the metric for a radial signal entering a positive time interval from infinity. From the reachable region and causal traffic on links construct the scalar in (46). The physical isolation test contains no assumption of finite graph balls.

#strong[Apparatus.] Strain derivatives give three principal stresses. Impose Einstein\'s equations on them. A wave speed test uses the second variation of this very contact. Positive pointer contrast will no longer be required.

#strong[Clock.] Sample inside the spacetime interval of each step. Only peaks on each fixed link are needed. Spatial volume and lapse may both be unbounded.

These tests require specific material dynamics. Every deduction from isolation below quantifies over a stated class of equations.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Unmarked.lean#L51")[Machine.sealed] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Unmarked.lean#L53")[Machine.law] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Unmarked.lean#L61")[Machine.bound] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Unmarked.lean#L118")[Machine.history]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 32　Static space with varying lapse
Take a unit two-sphere times a radial half-line with metric

#numberedeq("60")[$ d s^2 = - N \( t \, x \)^2 d t^2 + d x^2 + d Omega^2 \, #h(2em) x gt.eq 0 . $]

Use $gamma = 1 \, med Lambda = 0$. Set $N \( t \, 0 \) = 1$, so the origin records reference time. Initially assume $s \( t \) = N_x \( t \, 0 \) gt.eq 0$ continuous. The origin supplies radial initial data. We later construct a boundaryless full-line solution.

#statement[#strong[Lemma 17. Curvature.] In an orthonormal frame ordered normal, radial and two angular directions, the Einstein tensor and spatial curvature reading are]

#numberedeq("61")[$ G_(hat(a) hat(b)) = "diag" \( 1 \, - 1 \, N_(x x) \/ N \, N_(x x) \/ N \) \, $]

#numberedeq("62")[$ H = 0 \, #h(2em) J_(upright(g e o m)) = "diag" \( 1 \, 0 \, 0 \) . $]

#strong[Proof.] The two-dimensional time--radius factor has scalar curvature $- 2 N_(x x) \/ N$, the sphere $2$. In each block the Ricci tensor is half the scalar curvature times the metric. Subtract the four-dimensional trace term. Temporal lapse derivatives cancel.

Classical curvature here assumes smooth fields. For merely continuous time parameters we claim only the radial equations on each slice.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockMaterial.lean#L87")[Material.curvature] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockMaterial.lean#L96")[Material.reduction] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockMaterial.lean#L135")[Profile.equivalent]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 33　One joint source for all stresses
At fixed local lapse let $P = N^(- q)$ with material parameter $q$ to be tested. Use volume $V > 0$. For virtual logarithmic strain direction $\( a \, b \, c \)$ along the radial and two angular axes, extend A as follows.

#numberedeq("63")[$ W \( tau \) = e^(\[ a - P \( b + c \) \] tau) / V thin M \( \( b - c \) tau \) . $]

The function $M \( r \)$ is (32). Scale all amplitudes by the positive square root to obtain the exponential multiplier. Define stress by negative first variation. Then

#numberedeq("64")[$ - W' \( 0 \) = rho \[ - a + P \( b + c \) \] - \( b - c \) L_s \/ V \, #h(2em) rho = M \/ V . $]

Evaluate the three basis directions. With no extra momentum flux or off-diagonal stress the result is

#numberedeq("65")[$ T_(hat(a) hat(b)) = "diag" \( rho \, - rho \, P rho - L_s \/ V \, P rho + L_s \/ V \) . $]

This constitutive proposal ties together normal load, radial tension, transverse pressure and shear. The transverse pressure difference tests whether controller and clock balance. Equality of the two pressures is still to be derived.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrainClosure.lean#L84")[Elastic.full] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StressField.lean#L27")[Response.general] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StressField.lean#L60")[Response.difference] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockMaterial.lean#L53")[Sample.variation]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 34　Balance from the field equations
#statement[#strong[Theorem 18. Coupled reduction.] For positive lapse and volume, equality of (61) and (65) component by component is equivalent to]

#numberedeq("66")[$ M = V \, #h(2em) C = \( 1 + u \)^2 K \, #h(2em) N_(x x) = N^(1 - q) . $]

#strong[Proof.] The normal component gives the first equality. The transverse difference is $2 L_s \/ V$. Apply (33) for the second equality. The transverse average gives the third. Radial tension and the other components already agree. Substitute to prove sufficiency.

For $N gt.eq 1 \, med q gt.eq 0$ we have $0 < P lt.eq 1$. Hence transverse load $Pi = P V$ automatically supplies positive inertia and the pressure bound of B. With the causal wave test, Theorem 8 yields

#numberedeq("67")[$ D \/ 2 + \( 1 + u \) \| f \| lt.eq V . $]

The same source fixes mass through the normal component, balance through the stress difference and rate control through a second variation. Each is separately testable. Equation (66) assumes no pointer log and uses no conservation of field energy.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StressField.lean#L65")[Response.balance] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StressField.lean#L74")[Response.equivalence] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StressField.lean#L127")[Medium.realizes] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StressField.lean#L134")[Medium.control]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 35　Global radial solutions
#statement[#strong[Theorem 19. Existence and uniqueness.] For $q gt.eq 0$ and any central slope $s gt.eq 0$, (66) has a unique positive lapse profile on the half-line. Put $v = N_x$. First remove the singularity by solving]

#numberedeq("68")[$ N' = v \, #h(2em) v' = max \( 1 \, N \)^(1 - q) \, #h(2em) \( N \( 0 \) \, v \( 0 \) \) = \( 1 \, s \) . $]

The second component has derivative $\( 1 - q \) N^(- q)$ above the threshold and is constant below. With the maximum norm a Lipschitz constant on the plane is

#numberedeq("69")[$ L_q = max \( 1 \, \| 1 - q \| \) . $]

#strong[Proof.] A Lipschitz field grows at most linearly. On each bounded interval clip to a sufficiently large box and solve the local problem. A Gronwall bound keeps the solution inside the box. Uniqueness on overlaps gives a global solution.

Positive acceleration and nonnegative initial velocity give $N gt.eq 1$. Thus (68) solves the original equation. Every positive solution stays in that region by convexity, giving uniqueness.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PlaneFlow.lean#L121")[Plane.globalPath] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/RadialFlow.lean#L52")[Radial.lipschitz] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/RadialFlow.lean#L67")[Radial.solve] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/RadialFlow.lean#L116")[Profile.unique]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 36　Varying data and a fixed rod
For profiles with central slopes $s \, r$, compare the two solutions of (68). Gronwall\'s inequality gives

#numberedeq("70")[$ norm(\( N_s \, v_s \) \( x \) - \( N_r \, v_r \) \( x \))_oo lt.eq \| s - r \| e^(L_q x) . $]

A continuous $s \( t \)$ therefore produces continuous lapse at each rod. Time-dependent data such as $s \( t \) = t^2$ give changing profiles with the same spatial rulers.

#strong[Duration sampling.] The accumulated proper time satisfies

#numberedeq("71")[$ integral_(t_i)^(t_(i + 1)) N \( t \, x \) thin d t = N \( t_(*) \, x \) \( t_(i + 1) - t_i \) $]

for $t_(*)$ inside this step. This is the integral mean value theorem, also true for a zero interval. Thus the sampled lapse rule can be realized by an actual clock accumulating proper time.

Uniqueness here is for prescribed central slope. Equation (66) leaves its evolution unspecified. Nor does the half-line analysis exclude input at the origin. We use a boundaryless model below for full isolation.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/RadialFlow.lean#L107")[Profile.comparison] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/RadialFlow.lean#L128")[Timeline.exists\_all] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/RadialFlow.lean#L200")[Material.integrated] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/RadialFlow.lean#L206")[Material.changing]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 37　Growth at and above the threshold
Suppose $q gt.eq 2$. On a compact time window let $S$ bound the central slope. By convexity, (66) and $N gt.eq 1$,

#numberedeq("72")[$ N N_(x x) lt.eq 1 \, #h(2em) 0 lt.eq N_x lt.eq S + x \, #h(2em) N lt.eq 1 + x N_x . $]

Multiply the first inequality by $2 N_x \/ N$ and integrate. Bound the logarithm with the other two estimates.

#numberedeq("73")[$ N_x^2 lt.eq S^2 + 2 log N \, #h(2em) log N lt.eq S + 2 log \( 1 + x \) . $]

For instance bound the lapse by $\( 1 + S \) \( 1 + x \)^2$ and use $log \( 1 + S \) lt.eq S$. Put $A = S^2 + 2 S + 4$. Bounding the square root by a linear function gives

#numberedeq("74")[$ N \( t \, x \) lt.eq A \( 1 + x \) \[ 1 + log \( 1 + x \) \] . $]

This holds throughout the window. Its reciprocal still has divergent integral, including at the critical exponent. A conservative constant gives a common scalar comparison for time-varying profiles with no asymptotic expansion.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LapseBounds.lean#L89")[Profile.weak] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LapseBounds.lean#L144")[Profile.slow] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LapseBounds.lean#L128")[Profile.logarithm] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LapseBounds.lean#L158")[Profile.moderate]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 38　Lower growth below threshold
Take $q < 2$ and put $beta = \( 2 - q \) \/ 2 > 0$, $B = 5 + 2 beta$. By (66), $N N_(x x) gt.eq 1$. If $N \( 1 \) lt.eq 2$ the acceleration on the unit interval is at least one half. Otherwise convexity gives an even larger final speed. Thus

#numberedeq("75")[$ N_x gt.eq 1 / 2 \, quad N \( x \) gt.eq x \/ 2 #h(2em) \( x gt.eq 1 \) . $]

Compare derivatives and initial values to obtain

#numberedeq("76")[$ N^(2 beta) lt.eq 1 + beta N_x^2 \, #h(2em) N^beta lt.eq B N_x quad \( x gt.eq 1 \) . $]

The second inequality uses $1 lt.eq 4 N_x^2$ and $4 + beta lt.eq B^2$. Apply (75) at $x \/ 2$ and use the tangent bound on the second half by convexity,

#numberedeq("77")[$ N \( x \) gt.eq frac(x, 2 B) \( x \/ 4 \)^beta \, #h(2em) x gt.eq 2 . $]

#strong[Corollary 20. Domain.] If $q < 0$ then $beta > 1$ and $\( N^(1 - beta) \)' lt.eq - \( beta - 1 \) \/ B$. A positive quantity would reach zero in finite distance, a contradiction. By Theorem 19 a global positive profile exists exactly for $q gt.eq 0$.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LapseBounds.lean#L189")[Profile.attained] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LapseBounds.lean#L208")[Profile.boot] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LapseBounds.lean#L223")[Profile.accelerating] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LapseBounds.lean#L240")[Profile.steep]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 39　The radial isolation threshold
Trace incoming paths backward using radius, with $t = tau \( x \)$. Test all differentiable graphs satisfying

#numberedeq("78")[$ tau' lt.eq 0 \, #h(2em) N \( tau \( x \) \, x \)^2 tau' ""^2 gt.eq 1 . $]

#statement[#strong[Theorem 21. Threshold.] For global coupled profiles, every such incoming tail reaches the initial time or earlier if and only if $q gt.eq 2$.]

#strong[Sufficiency.] Suppose the graph stays positive. In the compact window between zero and its starting time use (74) to define

#numberedeq("79")[$ b \( x \) = A^(- 1) log \[ 1 + log \( 1 + x \) \] . $]

Along the graph $- tau' gt.eq b'$. The right side has an unbounded primitive, a contradiction.

#strong[Necessity.] At a smaller exponent take

#numberedeq("80")[$ tau \( x \) = frac(4 B, beta) \( x \/ 4 \)^(- beta) \, #h(2em) x gt.eq 2 . $]

By (77), $N \| tau' \| gt.eq 2$. This strictly timelike graph stays at positive time at every finite radius and tends to zero outward. It misses the initial slice.

The criterion tests radial graphs. For paths with transverse motion we next control the radial projection by the lapse envelope.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MaterialLaw.lean#L97")[Timeline.complete] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MaterialLaw.lean#L134")[Timeline.entry] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MaterialLaw.lean#L149")[Timeline.escape] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MaterialLaw.lean#L159")[Timeline.gravitational]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 40　Delays from light cones
On a causal curve, angular motion only reduces the available radial speed. Within the window of (74) the radial projection $x \( t \)$ satisfies

#numberedeq("81")[$ \| dot(x) \| lt.eq N \( t \, x \) \, #h(2em) lr(|frac(d, d t) b \( x \( t \) \)|) lt.eq 1 . $]

Hence any causal segment traversing $\[ l_e \, r_e \]$ in either direction requires duration at least

#numberedeq("82")[$ d_e = b \( r_e \) - b \( l_e \) > 0 . $]

Require such a segment when a contact transmits outside its starting region. Proposal C follows from (81) by the mean value theorem. This test applies to actual transmission across the interval.

#strong[Rods.] Rod $j$ is at $x_j$ with $x_j arrow.r oo$. All sites on a link lie in its interval. Then $b \( x_j \)$ satisfies both the jump bound and finite sublevel condition in (46). Apply Theorem 10 for coverage.

This permits turning paths and links spanning multiple sites. Accumulating infinitely many rods in a finite region would remove the reason for finite sublevels.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockRouting.lean#L38")[Timeline.rate] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockRouting.lean#L62")[Timeline.project] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockRouting.lean#L109")[Wiring.measured] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockRouting.lean#L126")[Wiring.use]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 41　Quantum history from physical isolation
#statement[#strong[Theorem 22. Sealed contact network.] Use the medium (60), (63), (65), with causal waves under the local momentum equation. Use the local algebras and parallel rules of §§22--24 with the propagation test of §40. Fix each link volume. Match every contact to the material sample there and then. Sample lapse inside its spacetime interval.]

If all ports close and the radial isolation test passes, each local observation involves finitely many relevant links. Proper and reference rates there are bounded. All exhaustions give the same reversible readout. Quantum histories are identifiable and the score sum is conserved.

#strong[Proof.] Theorem 21 gives $q gt.eq 2$. Use (74) at each right endpoint for its clock envelope. Theorem 18 supplies a fixed source and shear bound. Equation (82) gives delays and coverage. Apply Theorems 13--16.

The result is for each realized field and protocol. It does not say that a lapse snapshot determines a whole history.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Unmarked.lean#L101")[Machine.exponent] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Unmarked.lean#L108")[Machine.strength] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Unmarked.lean#L118")[Machine.history] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Unmarked.lean#L125")[Machine.past]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 42　Profiles for two central slopes
For $q = 4$ with prescribed central slope $s gt.eq 0$ the field has the explicit solution

#numberedeq("83")[$ N_s \( x \)^2 = 1 + 2 s x + \( 1 + s^2 \) x^2 \, #h(2em) P_s = N_s^(- 4) . $]

Substitution gives $N_s N'_s = s + \( 1 + s^2 \) x$. Differentiate once more and eliminate the first derivative for $N''_s = N_s^(- 3)$. Uniqueness follows by Theorem 19. Substituting smooth $s \( t \)$ gives time-varying examples as well.

#graphic("network-material.svg")[Figure 3. Solid for zero central slope, dashed for unit slope. A steeper outward lapse lowers transverse pressure.]

We next choose zero slope and build the joint reading of every station. Infinitely many steps accumulate at the terminal time, and each step contains infinitely many distant contacts.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/RadialFlow.lean#L128")[Timeline.exists\_all] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/RadialFlow.lean#L225")[Material.invariant] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TubeExperiment.lean#L56")[Tube.dynamics]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 43　Three optical integrals
Return to Figure 2. With zero central slope set $z = log N$. On a fixed time profile let $d = integral_0^x N^(- 1) d u$ be the radial optical distance from the center to this lapse level. Then

#numberedeq("84")[$ q = 0 & : quad N = cosh x \, quad d = arccos \( e^(- z) \) \,\ q = 2 & : quad N_x^2 = 2 z \, quad d = sqrt(2 z) \,\ q = 4 & : quad N^2 = 1 + x^2 \, quad d = "arcosh" \( e^z \) . $]

The first line integrates the reciprocal hyperbolic cosine. The second integrates $N_(x x) = 1 \/ N$. A primitive for the third is

#numberedeq("85")[$ b_4 \( x \) = log \( x + sqrt(1 + x^2) \) = "arsinh" x . $]

The first distance tends to $pi \/ 2$, the others to infinity. These are three analytic checks of Theorem 21. For time-varying profiles the signal crosses different slices. The common bound (74) is then essential.

#strong[Verification scope.] Lean proves the general threshold and the derivative in (85). The three plotted forms follow by direct integration here.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LapseBounds.lean#L144")[Profile.slow] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MaterialLaw.lean#L156")[Timeline.threshold] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/CausalCylinder.lean#L49")[Cylinder.slope] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/CausalCylinder.lean#L71")[Cylinder.both]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 44　An independent four-coordinate check
In coordinates $\( t \, x \, theta \, phi.alt \)$ take

#numberedeq("86")[$ g = "diag" \( - N \( t \, x \)^2 \, 1 \, 1 \, sin^2 theta \) . $]

The #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/network_cases.py")[independent program] differentiates all four coordinates and reconstructs every connection coefficient and Ricci entry. The nonzero time and radial terms include

#numberedeq("87")[$ Gamma_(t t)^t = N_t \/ N \, quad Gamma_(t x)^t = Gamma_(x t)^t = N_x \/ N \, quad Gamma_(t t)^x = N N_x . $]

Raise the first index and compare with the frame in (61). The time component changes sign. With $p = N_(x x) \/ N$ the check gives

#numberedeq("88")[$ G^a zws_b = "diag" \( - 1 \, - 1 \, p \, p \) \, #h(2em) nabla_a T^a zws_b = 0 quad \( T = G \) . $]

The program checks sixteen mixed components and four divergences. It keeps $N_t$ in the metric calculation. Lean instead reduces the curvature data of a spherical frame. The two calculations start at different levels.

Local covariant balance leaves both the global energy integral and the time evolution of the material clock law unspecified.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockMaterial.lean#L87")[Material.curvature] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StressField.lean#L74")[Response.equivalence] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MovingTube.lean#L72")[Path.metric]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 45　Two spatial integrals in one geometry
The spatial metric is fixed with proper volume $4 pi$ per coordinate length. Equation (66) fixes unit density, but transverse pressure decreases as clocks speed up. On the zero-slope profile of (83) compare

#numberedeq("89")[$ integral_0^R rho thin d x = R \, #h(2em) integral_0^R P thin d x = 1 / 2 (arctan R + frac(R, 1 + R^2)) . $]

Both integrals are per unit solid angle. Pressure is integrable. The normal source and the optical distance have divergent integrals. Causal access and spatial finiteness test different functions.

We have yet to assign a gravitational total. A force probe and reference stroke later determine a local work density. Under this calibration the same example has no finite full-space reading either.

We now construct a nontrivial infinite network meeting every local test, so the obstruction cannot be attributed to nonexistence of contacts.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TubeExperiment.lean#L220")[Timeline.constant] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TubeExperiment.lean#L225")[Timeline.actual] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TubeExperiment.lean#L246")[Timeline.distant] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SealedSystem.lean#L115")[Tube.instrument]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 46　Infinitely many simultaneous gates
Use $q = 4 \, med s = 0$. Link $j$ connects sites $j \, j + 1$. Its mean lapse is

#numberedeq("90")[$ macron(N)_j = integral_j^(j + 1) sqrt(1 + x^2) thin d x gt.eq j . $]

This average is attained inside the cell. Use reference times and durations

#numberedeq("91")[$ t_n = 2 pi \( 1 - 2^(- n) \) \, #h(2em) Delta_n = t_(n + 1) - t_n = pi 2^(- n) . $]

At step $n$ activate every link satisfying

#numberedeq("92")[$ j gt.eq 2 \, #h(2em) j equiv n med \( mod med 2 \) \, #h(2em) j gt.eq 2^n . $]

Parity makes each layer disjoint. Every layer has infinitely many active links. Every fixed site acts finitely often. The proper duration at an active link obeys

#numberedeq("93")[$ h_(n j) = macron(N)_j Delta_n gt.eq j Delta_n gt.eq pi . $]

Thus infinitely many reference steps do not require any one local clock to perform infinitely many gates in finite proper time. We next specify the reflection and its load.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/CausalCylinder.lean#L186")[Cylinder.length] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/CausalCylinder.lean#L198")[Cylinder.many] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/CausalCylinder.lean#L211")[Cylinder.period] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/CausalCylinder.lean#L218")[Cylinder.proper]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 47　A layer with causal propagation
Use the optical coordinate in (85). Its adjacent increments are link delays. Its sublevel sets on the nonnegative integers are finite. For a link activated by (92) take the linear path

#numberedeq("94")[$ x \( t \) = j + \( t - t_n \) \/ Delta_n \, #h(2em) t_n lt.eq t lt.eq t_(n + 1) . $]

Along this path,

#numberedeq("95")[$ \| dot(x) \| = 2^n \/ pi < j lt.eq x \( t \) lt.eq N \( x \( t \) \) . $]

There is enough time for a timelike crossing and hence for the delay condition (82). Inactive links use identity action. The test is performed separately on each crossing.

#strong[Two distinctions.] This verifies compatibility of a gate with the cone. A continuous local interaction field implementing every gate would be a finer model. Also, having active links arbitrarily far away does not let one fixed signal cross every link in finite time.

The reflections below really change a projection at each active link, making the parallel activity detectable.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/CausalCylinder.lean#L148")[Cylinder.covered] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/CausalCylinder.lean#L227")[Cylinder.speed] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/CausalCylinder.lean#L239")[Cylinder.flight] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/CylinderArray.lean#L80")[Lattice.parallel]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 48　Local observables and two-site reflections
Use site basis vectors in the single-excitation space $ell^2 \( bb(N) \)$. Label them $e_j$. On a finite set of sites generate the algebra by its matrix units and the identity. Close the finite-support probes in norm to get

#numberedeq("96")[$ cal(A) = bb(C) upright(bold(1)) + cal(K) \( ell^2 \( bb(N) \) \) . $]

Matrix units with disjoint support have zero product, so their algebras commute. Let $P_j$ project onto basis vector $j$. Put

#numberedeq("97")[$ v_j = e_j - 2 e_(j + 1) \, quad B_j = upright(bold(1)) - 2 / 5 v_j v_j^(*) . $]

The vector has squared norm five, so $B_j$ is a self-adjoint reflection. On its two-site subspace,

#numberedeq("98")[$ B_j = 1 / 5 mat(delim: "(", 3, 4; 4, - 3) \, #h(2em) B_j P_j B_j eq.not P_j . $]

It is identity elsewhere. Adjacent reflections need not commute. The parity in (92) enforces disjointness within one layer, allowing overlap between successive layers.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePair.lean#L38")[Lattice.finite\_matrix] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePair.lean#L70")[Lattice.compatible] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePair.lean#L141")[Lattice.location] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePair.lean#L151")[Lattice.invol]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 49　A common tail for every distant link
Construct two normalized preparations

#numberedeq("99")[$ Z = sqrt(3) / 2 sum_(ell gt.eq 0) 2^(- ell) e_(ell + 2) \, #h(2em) x_i = \( Z + e_i \) \/ sqrt(2) \, quad i = 0 \, 1 . $]

The geometric series gives $norm(Z) = 1$. The ray overlap is $1 \/ 2$. On every active link, consecutive coordinates have ratio two. Hence

#numberedeq("100")[$ v_j^(*) Z = 0 \, #h(2em) B_j x_i = x_i quad \( j gt.eq 2 \) . $]

The inputs have common distant-site probabilities

#numberedeq("101")[$ p_j = chevron.l x_i \, P_j x_i chevron.r = 3 / 8 thin 4^(thin 2 - j) > 0 quad \( j gt.eq 2 \) . $]

The positive probability falls rapidly to zero. One fixed preparation supplies a component at every distant link. There is no need to refresh the input before each interaction.

#strong[Formal detail.] Lean normalizes the tail by its norm and proves coordinate relations and positivity. The constants in (99) and (101) follow by summing the geometric series. The divergence proof only needs the decay of those coordinates.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePair.lean#L182")[Lattice.series] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePair.lean#L223")[Lattice.geometric] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePair.lean#L248")[Lattice.fixed] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePair.lean#L268")[Lattice.portion]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 50　One source drives both preparations
#strong[Construction.] At an active link target $f_(n j) = pi \/ \( 2 h_(n j) \)$. By (93), $0 < f_(n j) lt.eq 1 \/ 2$. Abbreviate $f = f_(n j)$. Set $u = 0$ and take

#numberedeq("102")[$ k = sqrt(frac(f, 2 p_j)) P_j \, quad c = - k \, quad d = sqrt(4 pi - 2 f \/ 5) thin upright(bold(1)) . $]

Use the reflection of (98). The readings in either preparation satisfy

#numberedeq("103")[$ C = K = f \/ 2 \, #h(2em) J = - 3 f \/ 5 \, #h(2em) W_(-) - W_(+) = 2 f . $]

Equations (12) and (14) give actual normal source $4 pi$ and the target frequency $f$. The two conditions hold together with the same gravitational source.

On inactive links take $c = k = 0$ with identity reflection and $d = sqrt(4 pi) upright(bold(1))$. This keeps the source and gives zero frequency. The resulting angles are

#numberedeq("104")[$ theta_(upright(o n)) = pi \/ 2 \, #h(2em) theta_(upright(o f f)) = 0 . $]

The quantum readings generate each gate with closed external ports. The target rate only guides amplitude selection.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePulse.lean#L46")[Lattice.transmitted] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePulse.lean#L55")[Lattice.evaluate] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePulse.lean#L167")[Lattice.normal] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePulse.lean#L226")[Lattice.exact\_angle]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 51　Passing both local tests
First use projections $P_j \, upright(bold(1)) - P_j$ on the controller and working clock arms separately. Equation (98) gives normalized counts

#numberedeq("105")[$ p = \( 1 \, 0 \) \, #h(2em) q = \( 9 \/ 25 \, 16 \/ 25 \) \, #h(2em) delta = 2 \/ 5 . $]

By (102), $D + delta \| f \| = 4 pi$. This saturates Theorem 5. Both arm intensities vanish off duty. Retaining the same normalized calibration then affects no counts.

Now test the shear response. From (33) and (103),

#numberedeq("106")[$ L_s = 0 \, quad mu = 16 f \/ 5 \, quad 0 lt.eq mu lt.eq 8 \/ 5 < 4 pi lt.eq M + Pi . $]

All active samples have shear modes inside the light cone in this lapse profile. Inactive samples have zero modulus and also pass.

#strong[Compatibility.] Pointer contrast limits interference. Strain probes cancellation. This network realizes both routes. Discarding the entire pointer log leaves enough input for Theorem 22 through the wave and stress tests.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePulse.lean#L74")[Lattice.gap] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePulse.lean#L207")[Lattice.saturated] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrainClosure.lean#L147")[Lattice.response] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrainClosure.lean#L173")[Lattice.sonic]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 52　Extending contacts across spacetime
On each time interval $\[ t_n \, t_(n + 1) \)$ and spatial cell $\[ j \, j + 1 \)$ use sample $\( n \, j \)$. Outside all these intervals, in particular at $t = 2 pi$ and later, use the inactive sample.

The normal expectation agrees at every event. By (106) the macroscopic stress in every direction is determined by the same lapse profile,

#numberedeq("107")[$ T_(hat(a) hat(b)) \( t \, x \) = "diag" \( 1 \, - 1 \, \( 1 + x^2 \)^(- 2) \, \( 1 + x^2 \)^(- 2) \) . $]

Switching samples creates no jump in the classical stress tensor. Substitute $N = sqrt(1 + x^2)$ in (61) to check pointwise equality. The operators themselves need not be continuous at a switching event.

#strong[Level of backreaction.] This classical gravity model uses joint expectations and material stresses as sources. Second moments enter the information experiment. The identification of operator fluctuations with curvature and the absence of quantum-gravity corrections are both left open.

Removing interference while retaining the geometry would break the field equation at active sites.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TubeExperiment.lean#L103")[Tube.current] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TubeExperiment.lean#L114")[Tube.terminal] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TubeExperiment.lean#L125")[Tube.distributed] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SealedSystem.lean#L72")[Tube.secure]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 53　Checking preparations and probes separately
On an active link, (104) reduces pulse conjugation to conjugation by $B_j$. By (100) both preparations keep every expectation. Use finite products and continuity to pass to any admitted limit,

#numberedeq("108")[$ chevron.l x_i \, U \( A \) x_i chevron.r = chevron.l x_i \, A x_i chevron.r quad \( i = 0 \, 1 \) . $]

This tests consistency. The preparations feeding (103) are precisely the preparations read after the steps. Both use the same operating protocol.

#statement[#strong[Theorem 23. Full endpoint.] Either the pointer or the wave test gives the same terminal pullback, an automorphism of the entire algebra.]

#strong[Proof.] Each finite list gives identical gates under the two certifications. Theorems 16 and 22 give pointwise limits, equal by uniqueness. Invariance of the two preparations alone gives (108) and cannot replace the argument on all probes.

A local projection may change in one layer while both expectations of it agree with their old values, as in (98).

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/CylinderArray.lean#L116")[Lattice.prepared] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/CylinderArray.lean#L134")[Lattice.terminal] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/CylinderArray.lean#L141")[Lattice.recovered] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SealedSystem.lean#L78")[Tube.restoration]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 54　Second moments far away
Set $X = 0 \, lambda = 1 \, alpha = - 4 pi \, R = 0$ in (4). Combining the arms in (102) gives the source and cost at an active site,

#numberedeq("109")[$ T = \( 4 pi - 2 f \/ 5 \) upright(bold(1)) + frac(2 f, 5 p_j) P_j \, $]

#numberedeq("110")[$ m = chevron.l \( T - 4 pi upright(bold(1)) \)^2 chevron.r \, #h(2em) m p_j = \( 2 f \/ 5 \)^2 \( 1 - p_j \) . $]

#statement[#strong[Theorem 24. No uniform ceiling at infinity.] The proper rate is at most $1 \/ 2$. Along the sequence below, both reference rate and cost diverge.]

#numberedeq("111")[$ n = 2 l + 2 \, #h(2em) j = 2^n \, #h(2em) macron(N)_j f = 2^(n - 1) . $]

#strong[Proof.] These links always fire. The duration gives the last identity. Since $j lt.eq macron(N)_j lt.eq j + 2$, we have $f gt.eq 1 \/ 4$. Equation (101) gives $p_j arrow.r 0$. The right side of (110) is eventually bounded away from zero, so cost diverges.

Expectations, second moments and clock conversion therefore require separate checks. A fixed mean alone does not fix either remaining quantity.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/CylinderArray.lean#L87")[Lattice.redshift] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FarNoise.lean#L102")[Lattice.balance] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FarNoise.lean#L140")[Lattice.intense] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FarNoise.lean#L169")[Lattice.explosion]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 55　Example 2. A moving detector
The two preparations have overlap $1 \/ 2$ and gain $I = 3 \/ 8$. We explain below why the interface attains this value. Use the same geometric label and the cost (110), so

#numberedeq("112")[$ S_(n j) = frac(3, 8 \( 1 + m_(n j) \)) \, #h(2em) O_(n j) = 3 / 8 - S_(n j) . $]

Every fixed site eventually stops and has zero cost. Along (111) cost diverges. Thus

#numberedeq("113")[$ \( S_(n j) \, O_(n j) \) & arrow.r \( 3 \/ 8 \, 0 \) &  & \( j med upright("fixed") \) \,\ \( S_(n j) \, O_(n j) \) & arrow.r \( 0 \, 3 \/ 8 \) &  & \( j = 2^n \, med n = 2 l + 2 \) . $]

#graphic("network-noise.svg")[Figure 4. Even sites at the first step. Log cost at left and the two information shares at right.]

Neither component converges uniformly in the site index. Their sum stays fixed and the two limits on fixed probes still exist.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FarNoise.lean#L233")[Lattice.each\_cell] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FarNoise.lean#L240")[Lattice.flash\_limit] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FarNoise.lean#L254")[Lattice.nonuniform] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TubeExperiment.lean#L191")[Tube.combined]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 56　A tube with two open ends
Extend the radial coordinate in (60) to the whole real line. Keep the quantum stress, the shear test and the fixed spatial metric. Choose the material exponent $q = 4$. The clock at the origin need no longer run at unit rate.

#strong[Normalization.] Require each slice to attain a minimum lapse of one somewhere. The minimizing point may move. Write $N$ for the lapse, twice differentiable in space and differentiable in time at every fixed rod.

#numberedeq("114")[$ N \( t \, x \) gt.eq 1 \, #h(2em) exists a in bb(R) \, quad N \( t \, a \) = 1 . $]

By Theorem 18 all rods give the same normal density and the lapse satisfies

#numberedeq("115")[$ rho = 1 \, #h(2em) N_(x x) = N^(- 3) \, #h(2em) P = N^(- 4) . $]

The causal shear test still gives (67). We now ask whether the rods retain the history of the entire field. Start with a single slice.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LineField.lean#L96")[Moving.LineField] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LineField.lean#L117")[LineField.read] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LineField.lean#L129")[LineField.control]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 57　One translation parameter survives
#statement[#strong[Theorem 25. Rigidity on a slice.] Under the preceding conditions there is exactly one minimum $a$ on each slice. On the whole line,]

#numberedeq("116")[$ N \( x \) = sqrt(1 + \( x - a \)^2) \, #h(2em) N_x \( x \) = \( x - a \) \/ N \( x \) . $]

#strong[Proof.] The derivative vanishes at any minimum. Differentiating the left side below and using (115) gives zero. Evaluation at the minimum fixes the constant.

#numberedeq("117")[$ \( N_x \)^2 + N^(- 2) = 1 . $]

Hence $\( N N_x \)_x = \( N_x \)^2 + N^(- 2) = 1$. Two integrations with data at the minimum give

#numberedeq("118")[$ N N_x = x - a \, #h(2em) N^2 = 1 + \( x - a \)^2 . $]

The positive root and the equality case give the assertion. Direct substitution proves the converse. At any instant this one point determines the lapse and stress everywhere. Its motion is still undetermined.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LineField.lean#L44")[Meridian.resting] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LineField.lean#L48")[Meridian.integral] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LineField.lean#L59")[Meridian.momentum] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LineField.lean#L70")[Meridian.explicit]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 58　One rod locates the minimum
Two fixed lapse readings determine the minimum. The transverse pressure and its derivative then follow.

#numberedeq("119")[$ a \( t \) & = 1 / 2 \[ 1 + N \( t \, 0 \)^2 - N \( t \, 1 \)^2 \] \,\ P \( t \, x \) & = \[ 1 + \( x - a \( t \) \)^2 \]^(- 2) \,\ P_x \( t \, x \) & = - 4 \( x - a \( t \) \) P \( t \, x \)^(3 \/ 2) . $]

#strong[Corollary 26. Local reading.] The first identity makes $a$ differentiable in time, without differentiating a minimization. At any rod with known coordinate, $P$ and its spatial gradient give

#numberedeq("120")[$ zeta \( t \, x \) = x + frac(P_x \( t \, x \), 4 P \( t \, x \)^(3 \/ 2)) = a \( t \) . $]

A derivative requires a small neighbourhood or a local gradient sensor. Its sign resolves the left-right ambiguity in pressure alone.

This is an exact identity. Pressure tends to zero far out, so uniform precision over all rods does not follow.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LineField.lean#L149")[LineField.time\_deriv] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LineField.lean#L160")[LineField.grad] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LineField.lean#L167")[LineField.local\_phase]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 59　A continuity equation for clock carriers
#strong[Physical proposal D, first part.] Use conserved carriers to record the clock. Choose units in which the count density $n$ per unit cross-section and proper radial length equals the transverse pressure. For the current $j$ per reference time, test

#numberedeq("121")[$ n = P \, quad partial_t n + partial_x j = 0 \, quad \| j \| < N n . $]

The last inequality bounds proper speed by the speed of light. The carriers are read within the material of (65). Their stress is included in the joint source. There is no second rest mass to add.

#statement[#strong[Lemma 27. Admissible currents.] By (119), $partial_t n = - a' partial_x n$. Hence]

#numberedeq("122")[$ partial_x \( j - a' n \) = 0 \, #h(2em) j \( t \, x \) = a' \( t \) n \( t \, x \) + c \( t \) . $]

The time-dependent constant is the freedom left by local continuity. Removing it takes information about the entire line.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L23")[Moving.Carriers] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L31")[Carriers.trace] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L37")[Carriers.parallel]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 60　The cone removes the constant current
#statement[#strong[Theorem 28. Uniqueness of the current.] For a differentiable field history, any current satisfying (121) must obey]

#numberedeq("123")[$ j = a' n \, #h(2em) \| a' \| < 1 \, #h(2em) lim_(x arrow.r plus.minus oo) j \( t \, x \) = 0 . $]

#strong[Proof.] Fix the reference time. At either end the lapse profile and (121) give

#numberedeq("124")[$ N arrow.r oo \, #h(2em) n = N^(- 4) arrow.r 0 \, #h(2em) \| j \| < N^(- 3) arrow.r 0 . $]

Taking only the right-end limit in (122) gives $c \( t \) = 0$. At the minimum, $N = n = 1$. The strict cone condition there bounds the translation speed.

Conversely any differentiable translation obeying this speed bound gives a current satisfying (121). Continuity and the cone have excluded an added uniform flow. Many translation histories remain possible.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L49")[Carriers.outside] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L78")[Carriers.velocity] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L88")[Carriers.speed] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L117")[Carriers.ends]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 61　Neither end can send a signal in finite time
#statement[#strong[Theorem 29. Finite reach.] Given a compact time window and a rod, all positions that can exchange signals with that rod within the window lie in a bounded coordinate interval.]

#strong[Proof.] Fix an admissible translation and put $A = max \| a \|$. The Euclidean triangle inequality bounds the lapse,

#numberedeq("125")[$ N \( t \, x \) lt.eq sqrt(1 + x^2) + A lt.eq \( 1 + A \) sqrt(1 + x^2) . $]

A causal path obeys $\| dot(x) \| lt.eq N$ in the radial direction. Differentiate the coordinate $chi \( x \) = "arsinh" x$ along it. On any segment,

#numberedeq("126")[$ \| chi \( x \( t \) \) - chi \( x \( s \) \) \| lt.eq \( 1 + A \) \( t - s \) \, #h(2em) t gt.eq s . $]

The inverse hyperbolic sine is unbounded at both ends. Applying its inverse proves the assertion. The estimate works in both directions and on finite concatenations. It requires no global upper bound on the lapse.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MovingTube.lean#L122")[Path.upper] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MovingTube.lean#L137")[Path.segment] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MovingTube.lean#L172")[Path.closed] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L112")[Carriers.no\_entry]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 62　Counterexample 3. Two smooth histories merge
Keep the first minimum at zero. For the second take

#numberedeq("127")[$ a \( t \) = cases(delim: "{", 1 / 4 exp \( 1 \/ \( t + 1 \) \) \, & t < - 1 \,, 0 \, & t gt.eq - 1 .) $]

The translation is smooth. With $y = - 1 \/ \( t + 1 \) > 0$, the moving branch satisfies $\| a' \| = y^2 e^(- y) \/ 4 < 1$. Substitution into (116) and (123) gives smooth lapse, pressure and current for both histories. Both pass the isolation test at both ends.

#graphic("network-merger.svg")[Figure 5. The minima meet in finite time. The histories agree throughout the shaded region.]

At $t = - 2$ one rod can tell the difference. Near $t = 0$ even the entire field and derivatives of every order agree.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SmoothLoss.lean#L189")[Moving.smooth\_pair] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SmoothLoss.lean#L174")[Moving.regularity] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SmoothLoss.lean#L141")[Moving.germ]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 63　A curvature witness to the earlier difference
Could the motion be a coordinate translation? A four-dimensional scalar settles this. Taking the trace of (61) gives scalar curvature $cal(R) = 2 - 2 P$, so $P$ is recoverable from geometry. For signature $\( - \, + \, + \, + \)$ set

#numberedeq("128")[$ Delta = 16 P^(5 \/ 2) \( 1 - sqrt(P) \) - nabla_mu P thin nabla^mu P . $]

#statement[#strong[Lemma 30. Scalar distinction.] Squaring the derivative in (119) shows that the first term is $P_x^2$. Substitute the temporal and spatial parts of the gradient to obtain]

#numberedeq("129")[$ Delta = P_t^2 / N^2 = (frac(a' P_x, N))^2 \, #h(2em) Delta \( t \, a \( t \) + 1 \) = frac(a' \( t \)^2, 8) . $]

The first history has zero scalar everywhere. The second has a positive value at an earlier event, shown at right in Figure 5. No isometry identifies the complete spacetimes. Their later agreement hides a genuine difference.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SmoothLoss.lean#L46")[Path.invariant] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SmoothLoss.lean#L74")[Path.witness] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SmoothLoss.lean#L155")[Moving.geometric]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 64　Which information laws are excluded?
Write $V_t$ for the full-line record and the spherical frame data used to compute curvature on a slice at time $t$. All these data on two entire slices are available for comparison.

#statement[#strong[Theorem 31. Obstruction to instantaneous discrimination.] Let $I = S + O$ be the sum of two real scores. Suppose]

#numberedeq("130")[$ I \( V \, V \) = 0 \, #h(2em) V eq.not W med arrow.r.double med I \( V \, W \) > 0 . $]

Then it cannot be conserved on every pair of histories admitted here. Counterexample 3 gives

#numberedeq("131")[$ I \( V_(- 2)^(\( 1 \)) \, V_(- 2)^(\( 2 \)) \) > 0 = I \( V_0^(\( 1 \)) \, V_0^(\( 2 \)) \) . $]

No continuity, additivity, nonnegative split or specific measurement theory is needed. Even data in a neighbourhood of the slice have this problem because the histories agree on an open time interval.

The theorem concerns the specified data. A hidden register retaining the earlier choice would require its own dynamics and stress in the model.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SmoothLoss.lean#L129")[Moving.snapshot] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SmoothLoss.lean#L145")[Moving.early] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SmoothLoss.lean#L165")[Moving.loss]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 65　An active quantum sample
Does Counterexample 3 pass the earlier material tests? Take the active sample at $n = 0 \, j = 2$ in Section 50. Use either preparation and hold it fixed. The amplitudes satisfy

#numberedeq("132")[$ 0 < f lt.eq 1 / 2 \, #h(2em) M = V = 4 pi \, #h(2em) L_s = 0 . $]

#strong[Verification.] Equations (102) and (103) give the working frequency and normal source. For any translation use the local lapse in the deformation test at each event. This gives

#numberedeq("133")[$ T_(hat(a) hat(b)) = "diag" \( 1 \, - 1 \, n \, n \) = G_(hat(a) hat(b)) . $]

Here $n$ denotes the carrier density in (121). The sample passes the transverse wave test on both histories. Its quantum calibration is fixed while its transverse response varies with the local geometry.

The example couples local samples consistently to the field. It identifies a missing material equation. It gives no reason to expect the same merger in a complete theory with a well-posed two-sided evolution.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MovingTube.lean#L205")[Matter.device] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MovingTube.lean#L207")[Matter.input] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MovingTube.lean#L216")[Matter.test] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MovingTube.lean#L226")[Matter.coupled]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 66　Feedback at one rod
#strong[Physical proposal D, second part.] Place an interferometer at one specified rod. Divide the position in (120) by a fixed length to obtain a phase $z$. Set the length to one. Measure two ports of the form

#numberedeq("134")[$ I_plus.minus \( t \, z \) = p_plus.minus cos^2 \( z \/ 2 \) + q_plus.minus sin^2 \( z \/ 2 \) + r_plus.minus sin z . $]

The coefficients can depend on reference time. At every trial phase both outputs must be positive and sum to one. Use their difference to drive the current. Require the following only at a fixed location $x_0$,

#numberedeq("135")[$ F = I_(+) - I_(-) \, #h(2em) j \( t \, x_0 \) = n \( t \, x_0 \) F \( t \, zeta \( t \, x_0 \) \) . $]

Both the phase responses and current can be measured independently. The proposal specifies a local response. The sample must carry the stress of preparation, supply and drive. Positive port readings alone do not construct the microscopic dynamics of such a device.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L30")[Port.read] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L43")[Moving.Drive] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L95")[Carriers.station]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 67　Two phase shifts measure the slope
#statement[#strong[Lemma 32. Measurable slope.] Positivity and normalization give $\| F \| < 1$. The double-angle identities give]

#numberedeq("136")[$ F \( t \, z \) = A \( t \) + B \( t \) cos z + C \( t \) sin z . $]

Shift the phase a quarter turn in each direction. Half the difference gives

#numberedeq("137")[$ partial_z F \( t \, z \) = frac(F \( t \, z + pi \/ 2 \) - F \( t \, z - pi \/ 2 \), 2) . $]

#strong[Proof.] The right side expands to $- B sin z + C cos z$. Both readings lie in the open interval $\( - 1 \, 1 \)$, so the absolute derivative is strictly less than one. The mean value theorem yields

#numberedeq("138")[$ \| F \( t \, z \) - F \( t \, w \) \| lt.eq \| z - w \| . $]

This bounds the response to position. It does not bound the time variation of the coefficients or prescribe the evolution of energy or information.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L34")[Port.phase] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L59")[Drive.shift] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L74")[Drive.small] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L80")[Drive.bound]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 68　How one reading fixes a history
#statement[#strong[Theorem 33. Two-sided estimate.] Let two fields obey proposal D with the same response $F$. For any two times in a common interval of existence,]

#numberedeq("139")[$ \| a \( t \) - b \( t \) \| lt.eq e^(\| t - s \|) \| a \( s \) - b \( s \) \| . $]

#strong[Proof.] Equation (123) makes the carrier velocity independent of position. Using (120) and cancelling the positive density at the specified rod gives

#numberedeq("140")[$ a' = F \( t \, a \) \, #h(2em) b' = F \( t \, b \) . $]

For forward time apply (138) and the Grönwall inequality. For reverse time take $tau = - t$ and use $- F \( - tau \, z \)$. The bound in position is unchanged. This yields (139) in both directions.

Equality at one time propagates throughout. This estimate compares realized differentiable solutions. It asserts no existence for an arbitrary irregular time-dependent control.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L98")[Carriers.identifies] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L99")[Drive.compare] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L117")[Drive.later] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L136")[Drive.same]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 69　What the observation recovers
#strong[Corollary 34. Field and current.] The same feedback protocol may be applied at different rods in the two experiments. Equality of $zeta$ at any common observation rod gives

#numberedeq("141")[$ \( N \, N_x \, N_(x x) \, n \, j \)_1 = \( N \, N_x \, N_(x x) \, n \, j \)_2 $]

at all times and places. For a reading difference at most $epsilon.alt$, the uncertainty in the translation at the other time is at most $e^(\| t - s \|) epsilon.alt$.

#strong[Proof.] The choice of observation rod drops out of (120). Theorem 33 recovers the translation. Substitution in (116), (115), (119) and (123) then restores every listed quantity.

Distinct quantum states may give the same stress and still require probes to tell them apart. If the protocol itself varies without being recorded, (139) need not apply.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L124")[Carriers.sensitivity] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L130")[Carriers.all\_times] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L149")[Drive.past]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 70　A time-dependent protocol
Put $b \( t \) = t \/ 4 - pi \/ 2$. Use the following pair of ports,

#numberedeq("142")[$ I_(+) = 5 / 8 + 1 / 4 sin \( z - b \) \, #h(2em) I_(-) = 3 / 8 - 1 / 4 sin \( z - b \) . $]

Both remain positive. Expanding the sine of the difference supplies the coefficients of (134). Two solutions separated by half a turn are

#numberedeq("143")[$ a_1 \( t \) = b \( t \) \, #h(2em) a_2 \( t \) = b \( t \) + pi . $]

#graphic("network-servo.svg")[Figure 6. The phase difference divided by pi runs horizontally. Left, the port counts. Right, the speed in solid and response slope in dashes.]

The two velocities agree while the positions differ. We use this protocol below in a quantum network with gravitational backreaction.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L164")[Pair.output] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L178")[Pair.control] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L195")[Pair.parallel]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 71　One lapse reading still fails
A lapse-only observation at the origin confuses the trajectories in Section 70. Their initial positions are $- pi \/ 2$ and $pi \/ 2$. Consequently,

#numberedeq("144")[$ N_1 \( 0 \, 0 \) = N_2 \( 0 \, 0 \) = sqrt(1 + pi^2 \/ 4) . $]

#statement[#strong[Proposition 35. A single coincidence.] The lapse readings at this point differ at every earlier or later time. By (116), equality requires]

#numberedeq("145")[$ b \( t \)^2 = \( b \( t \) + pi \)^2 quad arrow.l.r.double quad t = 0 . $]

The initial pressure gradients have opposite signs. Theorem 33 uses a signed reading. Discarding that sign removes its guarantee of instantaneous discrimination.

The next construction keeps two kinds of data. Position identifies the realized geometry history. The quantum state supplies probe statistics on that history.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L198")[Pair.distinct] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L201")[Pair.visible] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SmoothLoss.lean#L64")[Path.local\_read]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 72　Propagation fixes the network delay
Place stations along the line, finitely many per bounded coordinate interval. The finite support of each link $e$ lies in a span $\[ l_e \, r_e \]$. Each station meets only finitely many links.

#statement[#strong[Lemma 36. Geometric delay.] Let $K > 0$ be a common constant in (126) on the time window. Set]

#numberedeq("146")[$ d_e = frac(chi \( r_e \) - chi \( l_e \), K) \, #h(2em) r_e > l_e . $]

Require a contact capable of extending support to admit a signal across its span in either direction during that step. Its duration is then at least $d_e$. This wiring rule is independent of the conservation test.

#strong[Proof.] Apply (126) to the endpoints. On a link the difference of $chi \/ K$ between any two stations is bounded by the delay. Bounded scalar intervals contain only finitely many stations. The criterion of Section 20 gives causal coverage.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/DriftingArray.lean#L25")[Moving.Rods] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/DriftingArray.lean#L53")[Rods.delay] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/DriftingArray.lean#L70")[Rods.proper] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/DriftingArray.lean#L96")[Rods.secure]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 73　Two strength bounds on each link
Fix a volume $V_e > 0$ for each link. Match the contact at the start of the step to the field sample at its left endpoint. The lapse may be sampled anywhere in the spacetime rectangle of the step and span. This reading determines the proper duration.

#statement[#strong[Theorem 37. Bounded interaction.] With the external ports shut and $u gt.eq 0$, every link at every step satisfies]

#numberedeq("147")[$ \| f_(i e) \| & lt.eq V_e \/ \( 1 + u \) \,\ N_(i e) \| f_(i e) \| & lt.eq \( 1 + \| l_e \| + \| r_e \| + A \) V_e \/ \( 1 + u \) . $]

#strong[Proof.] Drop the nonnegative term in (67) for the first bound. For the second apply the first bound of (125) and $sqrt(1 + x^2) lt.eq 1 + \| x \|$.

By Lemma 36 only finitely many links matter to a fixed finite region. Their maximum controls both strengths at all steps in the time window.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/DriftingArray.lean#L130")[Rig.mass] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/DriftingArray.lean#L138")[Rig.act] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/DriftingArray.lean#L155")[Rig.estimate] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/DriftingArray.lean#L203")[Rig.strength]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 74　A protocol on each realized geometry
Let $F$ be the common feedback protocol and $cal(P)$ the set of realized translation histories. Give each history an experiment as in Sections 72 and 73 with a common quantum algebra and time grid. Reusing the same history must reproduce its protocol.

Links, field samples, propagation delays and proper durations may all depend on the history. Write $cal(A)$ for the quasi-local algebra. The construction of Section 28 gives a limiting map on each history,

#numberedeq("148")[$ U_r : cal(A) arrow.r cal(A) \, #h(2em) r in cal(P) . $]

#strong[Corollary 38.] Every $U_r$ is bijective and preserves products, addition and the adjoint. On each fixed history the two limits are independent of the exhaustion.

Apply Theorem 37 in the network results of Sections 25--30. The order of quantifiers permits the relevant region and the bounds to vary with the history.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/DriftingArray.lean#L213")[Rig.history] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L50")[Hybrid.Family] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L93")[Family.estimates]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 75　From histories to instantaneous labels
Use the signed physical position as the readable phase, including its turn count. Define

#numberedeq("149")[$ alpha_t \( r \) = zeta_r \( t \, 0 \) = a_r \( t \) \, #h(2em) X_t = { alpha_t \( r \) : r in cal(P) } . $]

#statement[#strong[Lemma 39.] Under a common protocol, $alpha_t : cal(P) arrow.r X_t$ is a bijection.]

#strong[Proof.] Surjectivity follows from the definition of the range. Equality of two labels gives equality of the position functions by Theorem 33. Differentiability gives equality of the velocities as well. This is equality of the translation histories.

For endpoints $s \, t$ we obtain the label bijection

#numberedeq("150")[$ Phi_(s t) = alpha_t compose alpha_s^(- 1) : X_s arrow.r X_t . $]

Only realized labels occur. The output of the interferometer is periodic. Keeping only the remainder modulo $2 pi$ discards part of (120).

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L67")[Family.reads] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L74")[Family.unique] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L79")[Family.index] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L89")[Family.track]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 76　The domain of joint states
Use the product ring with pointwise addition, multiplication and adjoint,

#numberedeq("151")[$ cal(B)_t = product_(x in X_t) cal(A) . $]

An element is a table specifying an operator for each readable label. A state is a real-valued additive map $omega$ satisfying

#numberedeq("152")[$ omega \( 1 \) = 1 \, #h(2em) omega \( b^(*) b \) gt.eq 0 . $]

This includes evaluation at a label $x$ followed by the real part of a quantum state $rho$, and finite probabilistic mixtures of such preparations. Write $\[ x \, rho \]$ for the former.

Tables need not be uniformly bounded across infinitely many labels. A probability integral on every such table has not been defined. Random geometries with continuous distributions require a choice of measurability and integrability. The results quantify over states defined on the displayed domain.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MirrorSignal.lean#L26")[Hybrid.atPhase] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MirrorSignal.lean#L33")[Hybrid.atom] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L28")[Hybrid.mirror]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 77　Reversible transport across labels
#statement[#strong[Theorem 40. Joint pullback.] Define $U : cal(B)_t arrow.r cal(B)_s$. In each row, locate the endpoint on the same history and apply its pullback,]

#numberedeq("153")[$ \( U b \) \( alpha_s \( r \) \) = U_r #scale(x: 120%, y: 120%)[\(] b \( alpha_t \( r \) \) #scale(x: 120%, y: 120%)[\)] . $]

This is a unital star-ring isomorphism with inverse

#numberedeq("154")[$ \( U^(- 1) c \) \( alpha_t \( r \) \) = U_r^(- 1) #scale(x: 120%, y: 120%)[\(] c \( alpha_s \( r \) \) #scale(x: 120%, y: 120%)[\)] . $]

#strong[Proof.] Lemma 39 ensures that each row in both tables is defined exactly once. Corollary 38 supplies the algebraic properties in that row. Substituting either formula into the other returns the original operator.

Both approximations converge in norm in a fixed row along any common exhaustion. This row-wise result gives no uniform error estimate for changing the selected history at each step.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L109")[Family.transport] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L112")[Family.operation] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L118")[Family.inversion] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L129")[Family.limit]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 78　Joint recovery and conservation
#statement[#strong[Theorem 41. Joint conservation.] In the model of Theorem 40, agreement of the transported states on all readouts implies agreement of the initial states on all tables. For any two initial states $p \, q$ and measured prices $m \, m'$,]

#numberedeq("155")[$ S_m \( p \, q \) + O_m \( p \, q \) & = I \( p \, q \)\  & = S_(m') \( p compose U \, q compose U \) + O_(m') \( p compose U \, q compose U \) . $]

#strong[Proof.] To recover the initial reading on $c$, evaluate the final state on $U^(- 1) c$. The pullback preserves self-adjointness and squares. Consequently the attainable gains in (2) form the same set at both ends. Apply Theorem 2 to each supremum.

Prices may come from different histories, stations and calibration settings. Backreaction can change the two shares and the actual transport. Its value need not be constant.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L141")[Family.determines] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L149")[Family.conservation] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L129")[Family.measured]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 79　Three cases for a reflection test
Compare $\[ x \, rho \]$ and $\[ y \, sigma \]$. Write $I_q$ for the gain in the quantum experiment alone. First consider the two parts without a price.

#statement[#strong[Proposition 42.] Equal labels, different reflection orbits, and distinct labels on one orbit give respectively]

#numberedeq("156")[$ x = y & : quad \( S_0 \, O_0 \) = \( I_q \, 0 \) \,\ \| x \| eq.not \| y \| & : quad \( S_0 \, O_0 \) = \( 1 \/ 2 \, 0 \) \,\ x eq.not y \, quad \| x \| = \| y \| & : quad \( S_0 \, O_0 \) = \( I_q \, 1 \/ 2 - I_q \) . $]

#strong[Proof.] Distinct labels can receive opposite unit scores, giving zero error. For different absolute values assign the scores to whole reflection orbits. The result is still even.

On the same orbit an even score must assign the same operator, so its best gain is at most $I_q$. Copying each quantum score into every row gives the same supremum. When labels agree this bound applies to all scores.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MirrorSignal.lean#L53")[Hybrid.win] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MirrorSignal.lean#L61")[Hybrid.full] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MirrorSignal.lean#L69")[Hybrid.free] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MirrorSignal.lean#L80")[Hybrid.linked]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 80　Exchange of shares on two histories
Use the two solutions of (143) with identical preparations. Their initial labels are reflections and the quantum score cannot distinguish identical preparations. At $t = 2 pi$ their labels are $0 \, pi$.

#strong[Corollary 43.] By Proposition 42 and Theorem 2, for final price $m$ we get

#numberedeq("157")[$ \( 0 \, 1 / 2 \) arrow.r (frac(1, 2 \( 1 + m \)) \, frac(m, 2 \( 1 + m \))) . $]

#graphic("network-mirror.svg")[Figure 7. Left, time as a fraction of the window. Right, the two final shares. At zero price the exchange is complete.]

Total gain stays at its maximum. The exchange measures how much symmetry the test can exploit as the readout and geometric labels change.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MirrorSignal.lean#L129")[Family.at\_output] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MirrorSignal.lean#L143")[Family.exchange] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TwoHistories.lean#L140")[Instrument.switch]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 81　Equipping each history with the same device
#strong[Construction.] For a realized translation $a \( t \)$ put stations on the time window $\[ 0 \, 2 pi \]$ at

#numberedeq("158")[$ x_j = L + j \, #h(2em) L = \| a \( 0 \) \| + 2 pi \, #h(2em) j = 0 \, 1 \, dots.h . $]

Equation (123) gives $a \( t \) lt.eq L$. Each active span lies to the right of the minimum throughout. The coordinates use only the initial position and the specified time window.

Install the piecewise quantum samples of Section 52 in the coordinate $x - L$. Keep the device, controller and clock amplitudes of both preparations fixed across translations. Check transverse waves at the actual lapse. Use the translation in (119) and (123) to obtain the current.

Extracting the minimum from the field recovers the original translation and its velocity. The field and carriers realize the label without an additional copy of the geometry.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PhaseField.lean#L41")[Instrument.bound] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PhaseField.lean#L53")[Instrument.lab] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PhaseField.lean#L93")[Instrument.realize] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PhaseField.lean#L116")[Instrument.actual]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 82　Keep the drive, remeasure the duration
Keep the grid and activation schedule in (91) and (92). The frequency was calibrated using the old average in (90). Only the proper duration changes on the new geometry. On active links,

#numberedeq("159")[$ f_(n j) = frac(pi, 2 macron(N)_j Delta_n) \, #h(2em) h_(n j)^(\( a \)) = N_a \( t_n \, L + j \) Delta_n . $]

The actual angle is

#numberedeq("160")[$ theta_(n j)^(\( a \)) = frac(pi N_a \( t_n \, L + j \), 2 macron(N)_j) . $]

#strong[Propagation test.] Shift the path in (94) to the right by $L$. Along it $x \( t \) - a \( t \) gt.eq j$. The lapse is therefore at least $j$ and crossing remains possible within the step. An inactive pulse has zero frequency and acts trivially.

Retuning the frequency to every actual duration would keep a right angle throughout. This test retains the effect of geometry on the gate.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TwoHistories.lean#L77")[Instrument.speed] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TwoHistories.lean#L79")[Instrument.port] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TwoHistories.lean#L54")[Instrument.passage] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TwoHistories.lean#L84")[Instrument.frequency]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 83　The first tick already differs
#statement[#strong[Proposition 44. Different clocks under the same load.] Use the histories in (143). Equation (158) gives the common origin $L = 5 pi \/ 2$. Both experiments have closed external ports and pass the feedback test at one rod.]

Initially the signed displacements of a fixed station from the two minima are $3 pi + j$ and $2 pi + j$. Hence

#numberedeq("161")[$ N_1 \( 0 \, L + j \) = sqrt(1 + \( 3 pi + j \)^2) > N_2 \( 0 \, L + j \) . $]

On link two, active at the first tick, (160) gives

#numberedeq("162")[$ theta_(0 \, 2)^(\( 1 \)) > theta_(0 \, 2)^(\( 2 \)) . $]

Angles denote accumulated phases. Unequal real angles alone do not guarantee different final projections. Here one can compare rates and pulse durations directly without inferring an angle from the final state.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TwoHistories.lean#L121")[Instrument.local\_test] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TwoHistories.lean#L119")[Instrument.closed] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SelfConsistent.lean#L93")[Instrument.distinct] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SelfConsistent.lean#L106")[Instrument.clocks]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 84　Both supply states keep their expectations
#statement[#strong[Theorem 45. Consistency at every angle.] On any realized geometry this protocol preserves expectations on both unit rays of Section 49. The conclusion holds for every finite list and admissible limit.]

#strong[Proof.] On an active link $j gt.eq 2$ the reflection of (100) fixes both vectors. At every real angle,

#numberedeq("163")[$ \( cos theta thin upright(bold(1)) + i sin theta thin B_j \) x_i = e^(i theta) x_i . $]

The phase cancels against its conjugate in every expectation. Inactive gates act trivially on all probes. Multiply the gates and pass to the norm limit to get

#numberedeq("164")[$ chevron.l x_i \, U_r \( A \) x_i chevron.r = chevron.l x_i \, A x_i chevron.r . $]

Thus the realized supply states are compatible with the two states used for the source and frequency. This argument checks their statistics. Reversible transport of arbitrary probes is a separate conclusion of Theorem 40.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SelfConsistent.lean#L42")[Instrument.eigen] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SelfConsistent.lean#L49")[Instrument.held] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SelfConsistent.lean#L74")[Instrument.finite] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SelfConsistent.lean#L84")[Instrument.complete]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 85　What joint conservation settles
The model now distinguishes three questions.

#strong[Geometry.] Theorem 33 recovers a translation history using a common feedback law and signed position. Removing feedback restores Counterexample 3. This is a uniqueness result for a specified class of matter.

#strong[Quantum operation.] Theorems 40 and 41 allow the transport operator to depend on the history, preserving access to all expectations and the total score. Corollary 43 permits either share to move from zero to its maximum or back.

#strong[Material source.] Neither result establishes whether the gain from distinguishing geometries can calibrate a quantum source. For $x eq.not y$ Proposition 42 gives

#numberedeq("165")[$ I \( \[ x \, rho \] \, \[ y \, sigma \] \) = 1 / 2 $]

independently of the two quantum preparations. The next step is to specify a comparison channel and check how much source information it actually reads.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MirrorSignal.lean#L143")[Family.exchange] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L129")[Family.measured] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L71")[Meter.counts]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 86　Two preparations on one geometry
Fix the realized geometry and control protocol. Let $x \, y$ be two unit vectors in a complex Hilbert space. Start with all bounded self-adjoint scores, then reconnect the actual interface. Write $r$ for the absolute overlap. The preparations may coincide.

#statement[#strong[Lemma 46. Full readout.] Write $P_x \, P_y$ for the rank-one orthogonal projections. One optimal score and its reading are]

#numberedeq("166")[$ X_(*) = P_x - P_y \, #h(2em) I_(*) = \( 1 - r^2 \) \/ 2 . $]

#strong[Proof.] Apply self-adjointness to $a = \( 1 - B \) x$ and $c = \( 1 + B \) y$ to get

#numberedeq("167")[$ 2 chevron.l x \, y chevron.r = chevron.l a \, y chevron.r + chevron.l x \, c chevron.r . $]

Cauchy\'s inequality bounds the mean square error $\( norm(a)^2 + norm(c)^2 \) \/ 2$ below by $r^2$. For $B = X_(*)$ the errors reduce to $P_y x \, P_x y$. This attains the bound. Equation (2) gives the result.

Only the span of the preparations enters this calculation. Our test below will likewise examine just two vectors.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/QuantumRecord.lean#L46")[Tag.score] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/QuantumRecord.lean#L26")[Tag.upper] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/QuantumRecord.lean#L49")[Tag.exact\_gain] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/QuantumRecord.lean#L60")[Tag.value]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 87　Exact loss around an optimum
Let $Q$ be the quadratic form in (1), with symmetric polarization $C$. For every self-adjoint increment $H$ and real parameter $t$ optimality gives

#numberedeq("168")[$ 2 t \[ ell \( H \) - C \( X_(*) \, H \) \] lt.eq t^2 Q \( H \) . $]

Call the linear coefficient on the left $d$. Taking $t = d \/ \( 1 + Q \( H \) \)$ gives $d^2 lt.eq 0$. Thus the linear term vanishes for every increment.

#statement[#strong[Lemma 47. Pythagoras.] Every score $B$ in this experiment satisfies]

#numberedeq("169")[$ 2 I_(*) - G \( B \) = Q \( B - X_(*) \) . $]

Expand (2) and cancel the linear term. This works even if there are null directions and the optimum is attained at several scores.

Restrict $B$ to a measurable subspace of scores. The infimum on the left is twice the difference of the optimal information values. Only the full experiment has to attain its optimum.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L26")[Resolution.critical] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L34")[Resolution.pythagoras] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L48")[Resolution.best]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 88　When is an interface sufficient?
Represent the available channel by a unital real star algebra homomorphism $j$. Use the same pair of states after restriction to compute $I_j$. For each self-adjoint $B$ in the network algebra define

#numberedeq("170")[$ D \( B \) = norm(\( j B - X_(*) \) x)^2 + norm(\( j B - X_(*) \) y)^2 . $]

#statement[#strong[Theorem 48. A two-vector test.] Put $epsilon.alt = inf_B D \( B \)$. Then]

#numberedeq("171")[$ epsilon.alt = 4 \( I_(*) - I_j \) \, #h(2em) 0 lt.eq I_j lt.eq I_(*) . $]

#strong[Proof.] The representation preserves squares, so the restricted gain equals the gain evaluated on $j B$. Also $D \( B \) = 2 Q \( j B - X_(*) \)$. Take the infimum in Lemma 47.

Thus $I_j = I_(*)$ holds exactly when for every positive tolerance a score has smaller combined error on these vectors. We call this a sufficient interface. Exact access to those two columns suffices. No operator norm approximation on the complement is required.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L89")[Port.physical] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L104")[Port.exact] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L155")[Port.iff\_value] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L159")[Port.implement]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 89　Computing gain at the terminal
Now change the input ray within one physical channel. The array on the realized geometry carries out the transport. Both gains retain the joint cost of apparatus, controller, clock and geometry.

#statement[#strong[Theorem 49. From terminal to entrance.] Let $I_(upright(o u t))$ denote the sum of the two gains measured at the terminal. For the histories in Theorems 40 and 41,]

#numberedeq("172")[$ I_(upright(o u t)) = S_(upright(o u t)) + O_(upright(o u t)) = I_j . $]

#strong[Proof.] Pull back the two scoring arms. Reversibility preserves the entire range of gains in the optimization. Both inputs select one label, at which constant extension realizes every entrance score. Apply Proposition 42.

The full loss is therefore determined by access to the optimal score at the entrance. Even exact recovery of every transmitted operation leaves any mismatch between preparation and transmission algebra in place at the terminal.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L71")[Meter.counts] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L76")[Meter.two] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L208")[Decoder.transmit] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L217")[Decoder.fair]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 90　Marking the sign of the overlap
The full reading $I_(*)$ gives only the absolute overlap. To obtain a material parameter with a definite phase, install the orthogonal projection $P$ of §41 of the clock supplement. Write $P^perp = 1 - P$ for its complement. Check at preparation that

#numberedeq("173")[$ P x = P y \, #h(2em) chevron.l P^perp x \, P^perp y chevron.r = 0 . $]

Orthogonal decomposition immediately gives

#numberedeq("174")[$ chevron.l x \, y chevron.r = norm(P x)^2 = r = sqrt(1 - 2 I_(*)) . $]

For example, route the common part of the two unit vectors to one storage mode and the remaining parts to separate orthogonal modes. Coincident and orthogonal preparations are both allowed.

When the common generator commutes with the projection, projected inner products persist. For an unbounded generator one must check preservation of each instantaneous domain by the projection and use differentiable vectors solving the evolution equation. This makes the preparation convention testable over time.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/QuantumRecord.lean#L174")[Plate.equal] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/QuantumRecord.lean#L177")[Plate.amplitude] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/QuantumRecord.lean#L183")[Plate.read] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/QuantumRecord.lean#L229")[Plate.persistent]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 91　How four arms yield two levels
Put $L \( u \, v \) = u P + v P^perp$. Fix parameters $b gt.eq 0 \, g > 0$ measured in the same batch. With the four arms of the clock supplement and unit standby coefficient, take apparatus amplitude and operation

#numberedeq("175")[$ d = L \( sqrt(b + 16 g) \, sqrt(b + g) \) \, quad B = L \( 1 \, - 1 \) . $]

Take controller and clock amplitudes

#numberedeq("176")[$ c = L \( - 3 sqrt(g) \, - 6 sqrt(g) \) \, #h(2em) k = L \( 2 sqrt(g) \, sqrt(g) \) . $]

Using $P P^perp = 0$, the two levels on successive arms for apparatus, controller, clock and interference are $\( b + 16 g \, b + g \)$, $\( 9 g \, 36 g \)$, $\( 16 g \, 4 g \)$ and $\( - 12 g \, 12 g \)$. Sum the columns and weight by (174) to get

#numberedeq("177")[$ M = b + \( 53 - 24 r \) g . $]

Both preparations give the same source. These coefficients come from a specific material and circuit. Changing the amplitudes requires recalibration.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/QuantumRecord.lean#L377")[Plate.circuit] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/QuantumRecord.lean#L388")[Plate.parts] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/QuantumRecord.lean#L403")[Plate.source] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/QuantumRecord.lean#L484")[Reading.prediction]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 92　Bias from an incomplete readout
#statement[#strong[Theorem 50. Calibration with error.] Insert the terminal reading into (177) and define]

#numberedeq("178")[$ hat(M) = b + \( 53 - 24 r_j \) g \, quad r_j = sqrt(1 - 2 I_j) . $]

Prediction agrees with the independently measured source exactly for sufficient interfaces. For all interfaces

#numberedeq("179")[$ 0 lt.eq M - hat(M) lt.eq 24 g sqrt(epsilon.alt \/ 2) . $]

#strong[Proof.] By Theorems 48 and 49, $r_j gt.eq r gt.eq 0$, and

#numberedeq("180")[$ \( r_j - r \) \( r_j + r \) = epsilon.alt \/ 2 . $]

The left side is at least $\( r_j - r \)^2$. Multiplying the difference of roots by $24 g$ gives the error bound. Since $g > 0$, equality of the readings is equivalent to equality of the roots, or $epsilon.alt = 0$. The reasoning includes the endpoint $r = 0$.

One trial value $D \( B \)$ can replace the infimum in the upper bound. A finite calibration test can thus certify accuracy without finding the restricted optimum.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L243")[Decoder.identity] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L249")[Decoder.limit] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L79")[Meter.matched] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L85")[Meter.error]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 93　Counterexample 4. Loss at the interface
Take $x = e_0 \, med y = r e_0 + sqrt(1 - r^2) e_1$. Allow diagonal scores and identity transport. In three dimensions one can install the projection in (173) by unitary equivalence with a marked pair having the same Gram matrix.

Maximizing separately gives diagonal entries $\( 1 - r^2 \) \/ \( 1 + r^2 \)$ and $- 1$. Thus

#numberedeq("181")[$ I_j = frac(1 - r^2, 2 \( 1 + r^2 \)) < I_(*) #h(2em) \( 0 < r < 1 \) . $]

#graphic("network-decoder.svg")[Figure 8. Full and diagonal scores at left. The solid line at right gives the normalized deficit, the dashed line its bound in (179).]

This example follows by completing squares. Lean checks the general theorems. Exact algebra tests check sample values separately.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L125")[Port.smaller] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L257")[Decoder.any] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L262")[Decoder.sharp]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 94　Two accessible columns of the infinite array
Return to (99). Mark the projection onto $Z$. Both preparations have projected vector $Z \/ sqrt(2)$. The remainders point along the orthogonal directions $e_0 \, e_1$. Hence

#numberedeq("182")[$ r = 1 / 2 \, #h(2em) I_(*) = 3 / 8 . $]

#statement[#strong[Proposition 51. Implementability.] The lattice interface is sufficient.]

#strong[Proof.] The finite matrices formed from truncated $Z$ and the first two basis vectors are in the lattice algebra. Norm convergence of the truncations puts the corresponding rank-one operators in its closure. In particular the difference

#numberedeq("183")[$ X_(*) = P_(x_0) - P_(x_1) $]

is implemented in the interface. Apply Theorem 48.

This proof does not require all bounded operators to belong to the lattice algebra. Access to the two columns protects the optimal gain of the specified preparations even if infinitely many other directions are restricted.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePair.lean#L298")[Lattice.complete] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePair.lean#L315")[Lattice.accessible] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePair.lean#L337")[Lattice.marked] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePair.lean#L349")[Lattice.index]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 95　Repeating the test with feedback
#statement[#strong[Theorem 52. Two spatial limits of one mark.] Use the same entrance and label within either feedback geometry of §82. Apply the four-arm fluctuation of §54 at the terminal. At each step and link,]

#numberedeq("184")[$ S = frac(3, 8 \( 1 + m \)) \, #h(2em) O = frac(3 m, 8 \( 1 + m \)) . $]

#strong[Proof.] Theorem 49 and Proposition 51 give the sum. On equal geometric labels, mirror scores already attain the full baseline value as a supremum. Insert the interference cost (110) into the optimization in (5).

By Counterexample 2 the pair at each fixed site is eventually $\( S \, O \) = \( 3 \/ 8 \, 0 \)$. Along the sites of (111),

#numberedeq("185")[$ \( S \, O \) arrow.r \( 0 \, 3 \/ 8 \) . $]

Feedback thus restores history identification while uniform spatial convergence still fails. The sum is exactly $3 \/ 8$ at every reading.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridTest.lean#L53")[Instrument.ready] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridTest.lean#L56")[Instrument.setting] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridTest.lean#L72")[Instrument.signal] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridTest.lean#L102")[Instrument.limits]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 96　The cost of comparing across geometries
#statement[#strong[Proposition 53. Two inferences for one supply.] The array\'s actual contact mean follows from (109). Keep the marker bench settings independent. Equation (178) at equal labels reproduces the actual mean exactly when]

#numberedeq("186")[$ b + 41 g = 4 pi . $]

Taking $0 < g lt.eq 4 pi \/ 41$ permits a nonnegative $b$. This equality calibrates two instruments against one another. It is independent of geometric feedback.

With the same calibration, switch to distinct geometric labels. By (165) we have $I = 1 \/ 2$. Therefore

#numberedeq("187")[$ hat(M)_(upright(c r o s s)) = b + 53 g = 4 pi + 12 g . $]

The excess is strictly positive. This reverses the sign of the bias in Counterexample 4. One procedure adds a distinguishing channel while the other restricts the available quantum scores.

Both effects occur under exact transmission. Testing conservation alone cannot pick a source comparison protocol.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridTest.lean#L114")[Instrument.response] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridTest.lean#L120")[Instrument.excess] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L106")[Hybrid.distinct]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 97　Forecasting a later source from an earlier mark
In a marked experiment evolve the two vectors with the commuting projection of §90. Let $b_t \, g_t$ be material spectral parameters determined by the rulers at that time. Use a sufficient interface at $s$ and write $i$ for its terminal sum.

#statement[#strong[Theorem 54. Source law across times.] At every admissible time $t$,]

#numberedeq("188")[$ M_t = b_t + \( 53 - 24 sqrt(1 - 2 i) \) g_t . $]

#strong[Proof.] A common self-adjoint generator makes the derivative of the overlap zero. By Lemma 46 and Theorems 48 and 49, $i$ equals the later full information. The marking conditions persist, allowing (177) at the later time.

If the entrance is insufficient, the right side is an estimate with error bounded by $24 g_t sqrt(epsilon.alt_s \/ 2)$. Positivity comes from two positive levels. Relating this source to a total including gravity still requires independent measurement of the anisotropic response.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/QuantumRecord.lean#L547")[Lab.gain] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/QuantumRecord.lean#L551")[Lab.law] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L347")[Decoder.compare] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L377")[Decoder.load]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 98　A force law open to experimental rejection
#strong[Physical proposal E. A two-load balance.] Provide two independently adjustable virtual displacement arms at a point. Measure nonnegative normal load $x$ and shear load $s$ in the same curvature unit. Test the dimensionless force components $X \, Y$ for

#numberedeq("189")[$ X^2 + Y^2 = 1 \, #h(2em) X \, Y gt.eq 0 . $]

At unit shear require $Y \( x \, 1 \) > 0$, with $x > 0$ also giving $X \( x \, 1 \) > 0$. Define the ratio $H \( x \) = X \( x \, 1 \) \/ Y \( x \, 1 \)$ and require right continuity at zero. Test the torque relation at every load pair,

#numberedeq("190")[$ H \( x \) Y \( x \, s \) = s X \( x \, s \) . $]

Finally apply a small change of load along the direction indicated by the needle itself. The next section specifies which derivatives to check. All inputs concern local angles and loads. No energy expression has yet been given.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L23")[Force.Needle] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L30")[Needle.ratio] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L37")[Needle.Test]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 99　A displacement along the needle
Fix $x > 0$ and set $A = X \( x \, 1 \) \, B = Y \( x \, 1 \)$. Scan with real parameter $z$ along

#numberedeq("191")[$ \( x_z \, s_z \) = \( x + z A \, 1 + z B \) . $]

Test that $F \( z \) = X \( x_z \, s_z \)$ and $L \( z \) = Y \( x_z \, s_z \)$ both have zero derivative at zero. This tests one direction starting from unit shear. Rotations in other directions are allowed.

#statement[#strong[Lemma 55. Slope from response.] Under these tests, $H' \( x \) = 1$.]

#strong[Proof.] Near zero $L$ stays positive. The torque relation gives

#numberedeq("192")[$ H \( x + z A \) = \( 1 + z B \) F \( z \) \/ L \( z \) . $]

The derivative of the right side at zero is $B A \/ B = A$. Since $A > 0$, invert the change of variable using $z = \( u - x \) \/ A$ and differentiate the composite at $u = x$. The resulting slope is one.

This argument establishes the necessary differentiability of the torque function along the way.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L32")[Needle.pull] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L33")[Needle.deflect] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L51")[Needle.along] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L78")[Needle.slope]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 100　One reference reading fixes the response
#statement[#strong[Theorem 56. Classification of balances.] Every balance passing the tests has parameter]

#numberedeq("193")[$ kappa = H \( 1 \) - 1 = H \( 0 \) gt.eq 0 . $]

Writing $R = sqrt(\( kappa + x \)^2 + s^2)$, we have

#numberedeq("194")[$ R X \( x \, s \) = kappa + x \, #h(2em) R Y \( x \, s \) = s . $]

#strong[Proof.] On the positive half-line Lemma 55 gives zero derivative for $H \( x \) - x$. It is constant. Let $x$ decrease to zero and use right continuity and the component signs for the first formula.

The torque test makes $\( X \, Y \)$ collinear with $\( kappa + x \, s \)$. Their components are nonnegative and the former vector has unit length, which gives the second formula. If $R = 0$ the equations hold with both sides zero.

In particular, the two components at the reference point $\( 1 \, 1 \)$ determine the force at every nonzero load.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L92")[Needle.offset] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L101")[Needle.origin] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L149")[Needle.vector] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L155")[Needle.identifies]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 101　Every nonnegative parameter passes the tests
#statement[#strong[Proposition 57. Realization.] Take any $kappa gt.eq 0$ and use the quotients in (194) when $R > 0$. The only possible singularity is $kappa = x = s = 0$. Set $X = 1 \, Y = 0$ there.]

#strong[Proof.] Direct substitution checks norm, signs, torque and reference ratio. Along the path of §99,

#numberedeq("195")[$ \( kappa + x_z \, s_z \) = (1 + frac(z, R \( x \, 1 \))) \( kappa + x \, 1 \) . $]

The factor is positive in a neighborhood of zero. Normalization leaves the direction unchanged, so both derivatives vanish. Since $H \( 1 \) = kappa + 1$, the readout returns exactly the chosen parameter.

The tests thus admit a family with one degree of freedom. Even complete data along the normal axis need not suffice. We next compute the effect of this freedom on gravitational work.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L178")[Standard.unit\_shear] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L187")[Standard.fixed] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L219")[Standard.test] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L256")[Standard.calibration]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 102　Accumulating force along a stroke
#strong[Definition 3. Stroke.] Parametrize a curve $u in \[ 0 \, 1 \]$ with loads $x \( u \) \, s \( u \)$. The loads are continuous and nonnegative, differentiable in the interior with velocities extending continuously to the ends. In the interior require $x + s > 0$. In common units integrate the force components,

#numberedeq("196")[$ W = integral_0^1 \[ X \( x \, s \) x' + Y \( x \, s \) s' \] thin d u . $]

Here $u$ indexes the instrument settings. The trial loads change along this curve. No alternative cosmic history has to be enacted.

The integral is meaningful even if both loads vanish at either end. By Theorem 56 the integrand is continuous in the interior, and unit length gives

#numberedeq("197")[$ \| X x' + Y s' \| lt.eq \| x' \| + \| s' \| . $]

The right side is integrable on the closed interval. Values of the force at individual endpoints cannot affect the integral.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L25")[Force.Stroke] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L43")[Stroke.read] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L83")[Stroke.speed] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L98")[Stroke.integrable]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 103　Why the stroke may be changed
#statement[#strong[Theorem 58. Path independence.] Two admissible strokes with matching initial and final loads give the same work (196) on a fixed balance.]

#strong[Proof.] In the interior of any stroke, (194) gives

#numberedeq("198")[$ R \( X x' + Y s' \) = \( kappa + x \) x' + s s' . $]

There $R > 0$. Differentiate the square of the radius and cancel $2 R$ to identify the integrand with the derivative of the radius. Continuity of the radius at the endpoints and integrability give, by the fundamental theorem of calculus,

#numberedeq("199")[$ W = R \( x \( 1 \) \, s \( 1 \) \) - R \( x \( 0 \) \, s \( 0 \) \) . $]

It suffices to match the endpoints. Intermediate settings and speeds are free.

The local force tests thus predict a potential difference. A discrepancy between measured integrals on admissible strokes calls for checks of torque, directional derivatives and instrument hysteresis.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L58")[Stroke.relation] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L64")[Stroke.derivative] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L105")[Stroke.difference] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L109")[Stroke.independent]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 104　Reference zero, positivity and existence
Let $q$ be the signed normal trace and $v gt.eq 0$ the directional dispersion. Start unloaded and end at loads $\| q \| \, sqrt(v)$. This step loses the sign of the trace. Retain its sign separately for the field equations.

#statement[#strong[Theorem 59. Unloaded reference.] Every such input pair yields one and only one work reading,]

#numberedeq("200")[$ w_kappa \( q \, v \) = sqrt(\( kappa + \| q \| \)^2 + v) - kappa . $]

#strong[Proof.] Even if both loads are zero there is an admissible test stroke,

#numberedeq("201")[$ x \( u \) = u \| q \| + u \( 1 - u \) \, #h(2em) s \( u \) = u sqrt(v) . $]

Apply Theorem 58. The initial radius is $kappa$. Evaluating the final radius gives the formula. The reading is at least $\| q \|$ and vanishes exactly at $q = v = 0$.

The unloaded stroke supplies a reproducible zero. Interpreting this work as a cosmic energy remains a physical hypothesis.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L118")[Stroke.route] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L151")[Needle.absolute] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L170")[Needle.unique] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L173")[Needle.positive\_work]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 105　Counterexample 5. Shear ambiguity
Take two balances passing the tests with different nonnegative parameters. For $v = 0$ both always return $\| q \|$. For $v > 0$, rationalize (200) to obtain

#numberedeq("202")[$ w_kappa - \| q \| = frac(v, sqrt(\( kappa + \| q \| \)^2 + v) + kappa + \| q \|) . $]

The denominator increases strictly. The two readings therefore differ at every positive shear load.

#graphic("network-work.svg")[Figure 9. Normal load fixed at one. Force components at left and stroke integrals for different reference settings at right.]

Even with common information and geometry, a directional standard is needed. The reference setting of §100 suffices.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L179")[Needle.anisotropic] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L193")[Needle.reference\_matters] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceReading.lean#L142")[Force.range]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 106　Why action endpoint terms drop out
For a virtual work realization, let $A_j \( x \, s \; r \)$ be the action at fixed loads in modes $j = 1 \, 2$. Vary the interior displacement $r$ while holding the trial\'s endpoint configurations $a_j \, b_j$ fixed. Require the derivatives to exist. Set

#numberedeq("203")[$ X = partial_r A_1 \|_(r = 0) \, #h(2em) Y = partial_r A_2 \|_(r = 0) . $]

#statement[#strong[Proposition 60. Endpoint invariance.] For any real function $F$ the change]

#numberedeq("204")[$ A_j mapsto A_j + F \( b_j \) - F \( a_j \) $]

leaves the two components and all stroke integrals unchanged. At fixed load the added term is independent of $r$. Hence the derivatives agree. Endpoint data may depend on the load or mode.

Only the interior variation is differentiated. Moving the endpoints during the variation would remove a premise. The derivation uses no canonical Hamiltonian, net gravitational flux or distant light scattering.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceReading.lean#L33")[Assay.needle] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceReading.lean#L40")[Assay.unchanged] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceReading.lean#L43")[Assay.work] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceReading.lean#L46")[Assay.measured]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 107　Recovering both forces from the gains
Prepare a probe with Bloch vector $\( Y \, 0 \, X \)$. Unit length makes it pure. Choose a test experiment of total gain $i > 0$. For each Pauli observable $T$ use four settings on the unrestricted calibration bench,

#numberedeq("205")[$ D \( a \, l \) = i \/ S \( a \, l \) - 1 \, quad a \, l in { - 1 \, 1 } . $]

#statement[#strong[Proposition 61. Quantum inversion.] Define]

#numberedeq("206")[$ macron(T) = 1 / 8 sum_(a \, l = plus.minus 1) a l D \( a \, l \) . $]

By (4) and (7), $D$ is the shifted quadratic cost. Taking the odd parts in both variables leaves only $2 a l$ times the expectation of $T$. Therefore $macron(Z) = X \, med macron(X) = Y$, where the barred letters denote measured Pauli operators. At unit loads,

#numberedeq("207")[$ kappa = macron(Z) \/ macron(X) - 1 . $]

A zero source gain cannot support this division. An independent reference pair with positive gain can. The transduction from needle to probe must itself be tested.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Controller.lean#L235")[Bench.first] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceReading.lean#L66")[Qubit.pure] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceReading.lean#L85")[Qubit.observed] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceReading.lean#L91")[Qubit.calibrates]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 108　Propagating uncertainty in the standard
At unit loads let $A \, B$ be the two reported components with absolute errors at most $delta < B$. Put

#numberedeq("208")[$ k_(-) = max (0 \, frac(A - delta, B + delta) - 1) \, #h(2em) k_(+) = frac(A + delta, B - delta) - 1 . $]

#statement[#strong[Theorem 62. Calibration error.] The true parameter lies in $\[ k_(-) \, k_(+) \]$. At every load,]

#numberedeq("209")[$ w_(k_(+)) lt.eq w_kappa lt.eq w_(k_(-)) \, quad w_(k_(-)) - w_(k_(+)) lt.eq k_(+) - k_(-) . $]

#strong[Proof.] Bound the quotient of §107 by the two extreme ratios with positive denominators, then apply nonnegativity from Theorem 56. With zero error the interval collapses to the measured parameter.

By (202) and the case of zero shear, the reading is nonincreasing in the parameter. The radical in (200) is nondecreasing. Subtraction gives the width bound.

When uncertainty includes a zero denominator this test supplies no finite upper bound.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceReading.lean#L117")[Trial.certified] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceReading.lean#L134")[Trial.exact] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceReading.lean#L142")[Force.range] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceReading.lean#L157")[Force.forecast]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 109　The geometric loads
Fix the material labels and the orthogonal normal. Let $H$ be the symmetric tensor of directional strain rates per proper time and $cal(C)$ the matrix of spatial sectional curvature in the dual representation. Here the tensor $H$ replaces the scalar ratio in §98. Set

#numberedeq("210")[$ J = cal(C) + "cof" H \, quad q = "tr" J \, quad v = 6 / 5 norm(J - q upright(bold(1)) \/ 3)_F^2 . $]

In an orthonormal frame $q$ is half the spatial scalar curvature plus the sum of pairwise products of principal rates. The normal Einstein equation gives

#numberedeq("211")[$ q = Lambda + gamma rho \, quad gamma = 8 pi G > 0 . $]

Here $rho$ is the nonvacuum density measured by the normal. It includes apparatus, controller and clock. Counting them again would duplicate the source. The remaining field equations test stresses and momentum.

Equation (210) retains products of rates. Equal rates of volume change can leave different shear loads.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Controller.lean#L272")[CellData.mass] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FieldWork.lean#L28")[Optics.channel] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FieldWork.lean#L41")[Optics.scalar] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FieldWork.lean#L52")[Optics.angular]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 110　Reading trace and dispersion from the gains
Use $X = q upright(bold(1)) \, med R = v$ in (4), retaining the joint source $T$. On a sufficient one-label bench obtain a positive total $i$ with the arms combined. Put

#numberedeq("212")[$ A \( a \) = i \/ S \( a \, 0 \) - 1 . $]

The second argument is the readout coupling. Setting it to zero changes the scoring and leaves the physical source installed. By (7), $A \( a \) = \( q + a \)^2 + v$.

#statement[#strong[Theorem 63. Load inversion.] Three bias settings give]

#numberedeq("213")[$ q = frac(A \( 1 \) - A \( - 1 \), 4) \, #h(2em) v = A \( 0 \) - q^2 . $]

#strong[Proof.] Subtract the two squares to retain the linear term, then remove the squared trace at zero bias. Substitution into (200) returns the independent force reading.

Direct ruler and sectional curvature data provide a cross-check. Prediction across times still requires later directional data or a solution of their dynamics.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FieldWork.lean#L39")[Optics.sum] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FieldWork.lean#L55")[Optics.mean] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FieldWork.lean#L59")[Optics.rest] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FieldWork.lean#L63")[Optics.read]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 111　From local strokes to a bulk report
#strong[Calibration convention.] On one material slice convert work from the unloaded reference into density by $1 \/ gamma$. Accumulate it with proper volume. The units recover the matter density for an isotropic load with zero cosmological constant and nonnegative source.

#statement[#strong[Theorem 64. Uniqueness of the report.] With the balance and geometric data fixed, all admissible reports give]

#numberedeq("214")[$ E_kappa \( t \) = 1 / gamma integral_(Sigma_t) w_kappa \( q_t \( x \) \, v_t \( x \) \) thin d V_t \( x \) . $]

#strong[Proof.] Theorem 59 gives a unique realizable work at every point. Those values yield an integral in the extended nonnegative reals. Conversely all reports must use the same values pointwise. Theorem 63 allows gain experiments to supply both inputs.

Physical integration uses measurable fields. The formal lower integral also handles more general functions. Uniqueness here is relative to the specified instrument and slice.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FieldWork.lean#L77")[Plate.reports] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FieldWork.lean#L84")[Plate.value] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FieldWork.lean#L95")[Plate.unique] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FieldWork.lean#L132")[Plate.instrument]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 112　Which inputs still have to be supplied?
Two independent checks can now be made on a single slice.

#strong[Geometric measurements.] Use directional rulers, nearby curvature and rates in (210), or the three bias settings in (213). This determines work given a calibrated balance, independently of how the marks were prepared.

#strong[Source measurements.] Combine an earlier terminal gain with later rulers to predict the source by Theorem 54. Use the density factor and normal constraint for $q_t$. The later measured source is absent from this prediction.

#strong[Remaining input.] Source data alone still lack $v_t$. The scalar constraint fixes only the trace. Diagonalize $J$ and denote its eigenvalues by $w_i$. Expanding squares gives

#numberedeq("215")[$ v = 2 / 5 sum_(i < j) \( w_i - w_j \)^2 . $]

In an evolving space this term can depend directly on the instantaneous rates in each direction.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L474")[Field.equality] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L857")[Survey.trace] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L149")[Survey.values]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 113　Material and pressure on a three-torus
Take the flat three-torus of §§55--58 of the clock supplement with $gamma = 1 \, Lambda = 0$ and unit coordinate periods. Use normal proper time and physical periods $a_i > 0$. Write

#numberedeq("216")[$ h_i = dot(a)_i \/ a_i \, quad y_i = 1 \/ a_i \, quad V = a_1 a_2 a_3 . $]

Use one sufficient reading $i_0$ and two affine spectral functions. With material coefficients $B_j \, G_j$ in those functions, (188) gives

#numberedeq("217")[$ C = 53 - 24 sqrt(1 - 2 i_0) \, #h(2em) M = sum_(j = 0)^3 \( B_j + C G_j \) y_j \, quad y_0 = 1 . $]

Hold the mark fixed and apply separate virtual elongations. The pressures are

#numberedeq("218")[$ p_i = - a_i / V partial_(a_i) M = frac(\( B_i + C G_i \) y_i, V) . $]

During evolution $C$ is fixed by marking and conservation. The chain rule gives $dot(M) = - V sum_i h_i p_i$. This is the source power. The bulk geometric work has an additional contribution.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L88")[Rule.virtual] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L163")[Periods.predict] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L172")[Periods.derivative] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L227")[Periods.work]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 114　Why the normal constraint persists
Put $theta = sum_i h_i \, med rho = M \/ V$. Use the spatial evolution equations

#numberedeq("219")[$ dot(h)_i = - theta h_i + p_i + 1 / 2 \( rho - sum_j p_j \) . $]

#statement[#strong[Lemma 65. Constraint propagation.] If $q = rho$ initially, equality holds throughout the connected interval of evolution.]

#strong[Proof.] Flatness gives $q = sum_(i < j) h_i h_j$ by (210). Substitute (219) and separately differentiate the source density,

#numberedeq("220")[$ dot(q) = - 2 theta q + theta rho - sum_i h_i p_i \, #h(2em) dot(rho) = - theta rho - sum_i h_i p_i . $]

Thus $V^2 \( q - rho \)$ has zero derivative. Its initial value is zero and $V > 0$. Substitution also checks all spatial and mixed components.

No conservation of $M$ is assumed. Its rate from material work enters the proof. Since the marked levels give $M > 0$, simultaneous vanishing of the three rates is inconsistent with this model\'s constraint.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L180")[Periods.physical] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L199")[Periods.pair] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L211")[Periods.einstein] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L296")[Periods.no\_rest]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 115　From terminal gains to three-axis work
#statement[#strong[Theorem 66. Three-axis prediction.] Under §§113--114 measure $i_0$ on the hybrid array at a fixed label. Use a sufficient source interface and a balance passing §§98--99. Define]

#numberedeq("221")[$ w = \( h_2 h_3 \, h_3 h_1 \, h_1 h_2 \) \, #h(2em) v = 2 / 5 sum_(i < j) \( w_i - w_j \)^2 . $]

Every report then has the same finite value satisfying

#numberedeq("222")[$ E_kappa = sqrt(\( kappa V + M \)^2 + V^2 v) - kappa V gt.eq M > 0 . $]

#strong[Proof.] Theorems 49 and 54 yield $M$ in (217). Lemma 65 gives $q = M \/ V$. The cofactor in (210) has eigenvalues $w_i$. Use (215) for dispersion. Apply Theorems 59 and 64 to a uniform cell and bring the positive volume inside the root.

When $i_0 > 0$, the same reading can normalize both quantum trials in Proposition 61, determining the unknown balance parameter independently.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/DirectionalWork.lean#L51")[Dynamic.relation] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/DirectionalWork.lean#L80")[Dynamic.prediction] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L96")[Meter.relation] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L107")[Meter.actual]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 116　Varying work at fixed trace and volume
By Theorem 66,

#numberedeq("223")[$ \( E_kappa - M \) \( E_kappa + M + 2 kappa V \) = V^2 v . $]

With positive trace, equality of the three products forces equality of the three rates. Set $V = 1$ and take any $r > 0$ with

#numberedeq("224")[$ h_1 = h_2 = r \, #h(2em) h_3 = \( 3 - r^2 \) \/ \( 2 r \) . $]

Then $q = 3$ is constant and $v = 9 \( r^2 - 1 \)^2 \/ 5$. These are choices of initial data at an event. Points need not lie on the same solution.

#graphic("network-axes.svg")[Figure 10. Two equal rates and a third maintain the trace. The right panel compares the excess work for two balances on the same geometry.]

Replacing all three-axis data by volume and source would erase a measurable difference in §115.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L266")[Periods.shear] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/DirectionalWork.lean#L36")[Dynamic.value] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L179")[Needle.anisotropic]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 117　What one more time derivative requires
Hold $kappa$ fixed in (222). Put $D = sqrt(\( kappa + q \)^2 + v) > 0$. Strict positivity of the normal trace allows direct differentiation of (214),

#numberedeq("225")[$ dot(E)_kappa = theta E_kappa + V thin frac(2 \( kappa + q \) dot(q) + dot(v), 2 D) . $]

For cyclic indices $i \, j \, k$ take $d_i = dot(h)_i$ from (219). Then $dot(w)_i = d_j h_k + h_j d_k$. Furthermore,

#numberedeq("226")[$ dot(v) = 12 / 5 (w dot.op dot(w) - q dot(q) \/ 3) \, #h(2em) dot(q) = - theta q - sum_i h_i p_i . $]

The power formula thus uses the present scales, rates, initial gain and material derivatives. The principal pressures follow from (218). Changing the lattice material can keep instantaneous $M$ and $q$ fixed while changing slopes.

Equal direction products give $v = dot(v) = 0$ at that instant and the total power reduces to source power. In general Theorem 66 is a state relation. The power calculation additionally invokes spatial dynamics.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L227")[Periods.work] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L311")[Periods.power] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L278")[Periods.powered]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 118　Controlling two errors separately
With geometry fixed replace the source in (222) by the forecast in (178), calling the result $Y \( k \)$. Set $e = 24 g_t sqrt(epsilon.alt_s \/ 2)$. Assume the reference error band of §108 covers the true needle.

#statement[#strong[Theorem 67. Joint interval.] Even for insufficient access we have]

#numberedeq("227")[$ Y \( k_(+) \) lt.eq E_kappa lt.eq Y \( k_(-) \) + e . $]

The width is at most

#numberedeq("228")[$ V \( k_(+) - k_(-) \) + e . $]

#strong[Proof.] At fixed calibration (222) increases strictly with a nonnegative source. Its radical is a planar norm. The reverse triangle inequality bounds the reading difference by the source difference, giving $e$ by Theorem 50. Apply Theorem 62 per unit volume and multiply by volume.

With exact calibration, prediction agrees exactly when the entrance suffices. This uses strict positivity of the source. A vacuum term allowing sign changes needs separate treatment.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L294")[Network.response] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L397")[Decoder.directional] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/DirectionalWork.lean#L102")[Dynamic.drift] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/DirectionalWork.lean#L116")[Dynamic.interval]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 119　Material labels and directional rates
For each material label $x$ and direction $d$ give positive proper length $L_t \( x \, d \)$ and positive clock rate $N_t \( x \)$. At the sampling time select six directions from the rulers that recover a symmetric tensor. Hold their labels fixed during differentiation and measure

#numberedeq("229")[$ r_d \( t \, x \) = frac(1, N_t \( x \)) frac(d, d u) log L_u \( x \, d \)\|_(u = t) . $]

The complete length field determines spatial curvature and proper volume. Insert the reconstructed rates into (210). Install the marks of §97 at each point. Let $n_t \, b_t \, g_t$ be nonnegative number density, nonnegative baseline and positive spectral parameter, determined by fixed functions of the length field.

Assume nonvacuum density equals number density times local source and impose the normal constraint. Use one observed gain field $i \( x \)$ to form

#numberedeq("230")[$ m_t = b_t + \( 53 - 24 sqrt(1 - 2 i) \) g_t \, #h(2em) q_t^i = Lambda + gamma n_t m_t . $]

Local marking must persist. Internal exchange can invalidate that condition.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L814")[Rulers.Survey] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L848")[Survey.signal] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L857")[Survey.trace] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L867")[Survey.total]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 120　Using a single initial field across time
Take one reference time $s$. At each material point use an admissible hybrid array and a sufficient single-label interface for $i \( x \)$ in §119. Define

#numberedeq("231")[$ cal(E)_t \( i \) = integral_(Sigma_t) frac(w_kappa \( q_t^i \, v_t \), gamma) thin d V_t . $]

#statement[#strong[Theorem 68. Actual terminal field to total work.] A value $e$ qualifies as a bulk work report at time $t$ exactly when]

#numberedeq("232")[$ e = cal(E)_t \( i \) . $]

#strong[Proof.] Theorem 49 identifies terminal readings with entrance gains. Sufficiency in Theorem 48 recovers the full preparation gain. By Theorem 54 the source in (230) is the actual one at $t$. The normal equation gives $q_t^i = q_t$. Keep the measured dispersion and apply Theorem 59 pointwise, then Theorem 64 for the equivalence.

The inputs omit future source and work values. Future geometry requires additional measurements or dynamics.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L474")[Field.equality] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L479")[Field.amount] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L149")[Survey.values] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L160")[Survey.motion]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 121　Strict conservation at rest in every direction
#statement[#strong[Theorem 69. Static conservation.] Use the same material labels as in Theorem 68 on a connected open interval. The condition of rest is that at every point, direction and time,]

#numberedeq("233")[$ partial_t L_t \( x \, d \) = 0 . $]

The balance reports are unique and equal at any two times. In the finite case,

#numberedeq("234")[$ E_kappa \( s \) = cal(E)_s \( i \) = cal(E)_t \( i \) = E_kappa \( t \) . $]

#strong[Proof.] Theorem 68 gives the outer equalities. Each ruler is constant by the mean value theorem. Length field, curvature, volume, spectral functions and number density are fixed. All normal rates vanish even with clock rates varying in space and time. With the fixed earlier field, (230) predicts identical traces. Dispersion also agrees. Integration gives the middle equality.

No time-translation symmetry was assumed. Two infinite integrals do not certify a conserved finite energy.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L888")[Survey.stationary] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Capture.lean#L453")[Recorder.fixed\_label] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L483")[Field.static] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L153")[Survey.static]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 122　An independent geometric check
There is an independent check on Theorem 69. Given the instrument definition (214) and full geometry, (233) directly gives

#numberedeq("235")[$ J_t = cal(C)_t = cal(C)_s = J_s \, #h(2em) d V_t = d V_s . $]

Consequently the work is equal. This argument uses no marks at all. Conservation of the gains in the preceding proof connects the earlier quantum trial to actual sources on different slices. A purely geometric report for fixed rulers has its own sufficient proof.

#strong[Compact check.] For a marked round three-sphere, equal radii at two events with radius-dependent material functions give the same $M$ by (188). At zero vacuum and $gamma = 1$ isotropy and the normal constraint yield

#numberedeq("236")[$ E_kappa = M = 6 pi^2 a \( 1 + dot(a)^2 \) . $]

Equal energy at equal radius also uses common marking and material. The radius alone cannot fix the rate across different solutions.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FieldWork.lean#L84")[Plate.value] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FieldWork.lean#L107")[Plate.static] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L124")[Meter.rigid]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 123　Interface errors on noncompact space
Allow insufficient interfaces at each point in §119. Let $A \, B$ denote the forecast from terminal data and the direct geometric report. Form the integrated margin

#numberedeq("237")[$ Delta = integral 24 n_t g_t sqrt(epsilon.alt_s \/ 2) thin d V_t . $]

#statement[#strong[Theorem 70. Spatial error.] For measurable margin and either sign of $Lambda$,]

#numberedeq("238")[$ A lt.eq B + Delta \, #h(2em) B lt.eq A + Delta . $]

For finite $Delta$ the reports are finite or divergent together. If $Lambda gt.eq 0$, even a divergent margin leaves

#numberedeq("239")[$ A lt.eq B lt.eq \( 53 \/ 29 \) A . $]

#strong[Proof.] Two reverse triangle inequalities make (200) 1-Lipschitz in the signed trace. Use Theorem 50 and (230), then integrate pointwise bounds. With nonnegative vacuum both traces are nonnegative. The two levels bound the true trace by $53 \/ 29$ times the estimate. Use work at least as large as the trace and the same Lipschitz bound.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L491")[Field.prediction] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L553")[Field.integrated] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L566")[Field.same\_domain] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L603")[Field.finiteness]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 124　Which spatial decay suffices?
#statement[#strong[Theorem 71. Finiteness criterion.] In Theorem 68 assume measurability of the nonnegative functions]

#numberedeq("240")[$ A = \| q_t^i \| \, #h(2em) B = frac(v_t, kappa + sqrt(v_t)) \, $]

setting $B = 0$ at zero numerator. Finiteness is equivalent to separate integrability of both terms in proper volume.

#strong[Proof.] Equation (202) gives $w_kappa lt.eq A + B$. Using $v_t = B \( kappa + sqrt(v_t) \) gt.eq kappa B + B^2$ and $\( A + B \)^2 \/ 4 lt.eq \( A^2 + B^2 \) \/ 2$, compare $R^2$ with $\[ kappa + \( A + B \) \/ 2 \]^2$ to obtain

#numberedeq("241")[$ 1 / 2 \( A + B \) lt.eq w_kappa \( q_t^i \, v_t \) lt.eq A + B . $]

Integrate. For scans pushing their sampling measure to proper volume with additive registration on disjoint sets, correct constant readings and preservation of increasing limits, first check simple functions and then pass to the limit. All such scans agree.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FieldWork.lean#L115")[Plate.convergence] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L917")[Survey.finite] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L908")[Survey.scan] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridWork.lean#L99")[Reading.scan]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 125　Counterexample 6. Infinite work with feedback
Return to the translating cylinder (116). The center may move under a common feedback protocol while all directional lengths remain fixed. The cross-section is a unit two-sphere and the axial direction is flat. Hence

#numberedeq("242")[$ J = "diag" \( 1 \, 0 \, 0 \) \, quad q = 1 \, quad v = 4 \/ 5 . $]

Calibrate one same-label experiment by (186) and take $gamma = 1 \, Lambda = 0$. By Proposition 53 the quantum source divided by the volume $4 pi$ per unit axial length predicts precisely the normal density one. For any measurable axial region $B$,

#numberedeq("243")[$ E_kappa \( B \) = 4 pi (sqrt(\( kappa + 1 \)^2 + 4 \/ 5) - kappa) \| B \| . $]

The coefficient is finite and positive. Every region of finite positive length gives a finite positive conserved reading. The whole space gives infinity. Even the reports on growing finite intervals have no common finite upper bound.

The space passes finite-time causal coverage and the feedback test at one rod. It fails the decay criterion in Theorem 71.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridWork.lean#L35")[Reading.physical] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridWork.lean#L146")[Instrument.forecast] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridWork.lean#L152")[Instrument.conclusion] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridWork.lean#L80")[Reading.convergence]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 126　Even a finite conserved clock count is insufficient
#statement[#strong[Theorem 72. Coexistence of two limits.] Per unit angular factor the clock count is finite and conserved. The work report in Counterexample 6 is simultaneously infinite.]

#strong[Proof.] Put $y = x - a \( t \)$. Clock number density equals transverse pressure. Direct integration gives

#numberedeq("244")[$ integral_(- R)^R frac(d y, \( 1 + y^2 \)^2) = arctan R + frac(R, 1 + R^2) arrow.r pi / 2 . $]

Translation preserves the integral. The interval length in (243) is $2 R$.

#graphic("network-tails.svg")[Figure 11. The clock count at left approaches a finite value. Work at right is normalized by the value per unit length and grows linearly with window size.]

Spatial decay of one conserved density cannot establish integrable tails for another.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FiniteClock.lean#L61")[Population.exact\_count] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FiniteClock.lean#L73")[Population.calibrated] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FiniteClock.lean#L81")[Population.no\_upper] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FiniteClock.lean#L94")[Population.coexist]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 127　A protocol for testing the local bound
#strong[Measure the contact.] Over a fixed proper interval measure operation, controller, clock and combined expectations separately. Repeat for both trial circuits and subtract the common baseline to obtain the working amplitude pairing. Measure $\| f \|$ from accumulated phase to avoid a final angle known only modulo a period.

#strong[Cross-check.] With readable arm labels use the resolution in (26) to check the pointer bound. Measure the second response to opposite strain and the wave speed. If the sample passes proposals A and B but violates (39), test local causality and the load accounting together.

#strong[Specify the region.] For a local observable trace delays back to its contributing links and compute a bound from (54). Recompute at a different site. Counterexample 2 explains why one cannot carry this number over unchanged to all of a noncompact space.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L176")[Trials.bound] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ElasticClock.lean#L179")[Elastic.certificate] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrainClosure.lean#L57")[Edge.necessary] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L581")[Array.strength]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 128　Testing a prediction of recovery
#strong[First.] At a chosen rod measure pressure and its spatial derivative. Recover signed position by (120) and velocity from current. A single unsigned lapse is insufficient. Without a physical reference for the origin, translation itself could amount to coordinate relabeling.

#strong[Second.] Keep one feedback protocol, check its two-port response at different positions and propagate measurement errors by (139). Longer time separations require higher precision in the earlier reading.

#strong[Third.] On one realized history perform the transport and inverse on finite regions. Compare local expectations across exhaustions. Theorem 41 concerns the entire set of accessible scores. Even exact agreement on a small probe set cannot establish invertibility for the full transformation.

Counterexample 3 fails at the second step, Counterexample 1 at the third. The two mechanisms can be investigated separately.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SmoothLoss.lean#L165")[Moving.loss] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L136")[Drive.same] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L98")[Carriers.identifies] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L141")[Family.determines]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 129　Three checks on the total
#strong[Material check.] Send both marks through one interface on the chosen geometry. Check the two-column error. Measure the material levels and a later source independently. Compare (188) and the error band in Theorem 50. Keep the later source out of the parameter fit.

#strong[Force check.] Determine the reference direction and predict work with two or more strokes to the same endpoint. Interchange the order of component readings to test for hysteresis. Disagreement calls for a review of the premises of Theorem 58.

#strong[Spatial check.] Fix observer and slice, enlarge the sample and test the two tails in §124 separately. An apparent plateau on finite regions can miss distant contributions. Changing slices also changes normal and volume, a separate issue.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L85")[Meter.error] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L107")[Meter.actual] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L153")[Survey.static] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FiniteClock.lean#L94")[Population.coexist]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 130　Scope of the Lean formalization
The #link("https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/NETWORK.proofs.md")[42 modules] of this supplement contain 745 individually registered theorems. Formal objects include complex star algebras, Hilbert spaces, optical integrals, differential equations, infinite products and nonnegative integration. Section links lead to source declarations.

#strong[Physical input.] Interference wiring, wave equation, causal propagation and material response are experimental premises. Lean proves their mathematical consequences and checks explicit data for counterexamples. Existence of a formal model does not establish that a real material realizes all proposals.

#strong[Field equations.] Gravity uses explicit metrics and curvature in the specified frames. An independent symbolic program also computes inverses, connection and Ricci tensor from coordinate metrics. Both checks are specific to the model families. They do not formalize the Einstein--matter initial value problem on all manifolds.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Unmarked.lean#L118")[Machine.history] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L93")[Carriers.path] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L136")[Drive.same] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L107")[Meter.actual]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 131　Replay and axiom dependencies
#strong[Environment.] The network run uses Lean 4.24.0 and the repository lock for Mathlib. The first four supplements and this one supply 58 files. Compile into a new temporary directory with warnings as errors. Check individual axiom reports for the registered theorems.

#strong[Replay.] The #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkAudit.lean")[kernel program] replays 21,052 declarations from 815 project modules over upstream imports alone. These include 14,432 theorem constants counting generated terms. One theorem identical to an upstream declaration is checked again under a fresh name.

#strong[Axioms.] The transitive set contains only propositional extensionality, classical choice and quotient soundness. See the #link("https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/NETWORK.txt")[full output] and #link("https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/NETWORK.proofs.md")[theorem index] linking each declaration to its report. These counts stop at the network supplement. Later extensions report separate cumulative totals.
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 132　Checking what the proof uses
The #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/check_network.py")[checker] extracts a graph from proof terms. Its 143 roots cover all 745 registered results. It checks 10,567 reachable pairs within this supplement and 44 selected targets in earlier proofs, giving 10,611 pairs. It also specifies 254 internal dependencies for 75 critical results.

#strong[Exclusions.] Across 75 groups, 4,949 forbidden targets are checked for absence. For instance the balance test must have no path to the work theorem. Graph reachability cannot detect a physical premise that rephrases the conclusion under a new name. The operational content still needs review.

#strong[Cut.] Four constructions each require two kinematic dependencies. Removing the carrier-to-path construction must break all eight connections. This catches direct references bypassing that construction.

#v(10pt)
#block(above:16pt,below:0pt,width:100%,inset:(x:10pt,y:8pt),fill:pale)[#set par(justify:false,leading:5.5pt)
#set text(font:sans,size:10.1pt,fill:gray)
#strong[Lean]  #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L78")[Carriers.velocity] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L93")[Carriers.path] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L50")[Hybrid.Family] · #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L32")[Hybrid.Meter]]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 133　Testing the checker with altered copies
#strong[41 checks expected to fail.] Modify only test copies and check the reason for each rejection. Reassign one theorem to the wrong module and add one extra axiom. Break 12 critical paths, introduce 18 forbidden dependencies, remove a kinematic proof and insert eight bypasses. All alterations are rejected.

For instance, forcing a calibration test to depend on its prediction should trigger an exclusion. These changes affect parsed reports or graphs. The original proofs and kernel environment remain intact.

#strong[Independent exact calculations.] The #link("https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/network_cases.py")[symbolic program] performs 5,374 positive checks in 79 groups and detects 460 negative cases in 19 groups. Topics include noncommuting matrices, travel times, field equations, two-column loss and virtual work. Example counts are separate from theorem counts.
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 134　Reproducing the checks
Start in the repository verification directory. For a new installation follow the #link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/README.en.md")[environment guide] for the toolchain, then run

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

Omitting the Lean option runs only the source inventory and finite examples. Success with the option ends in NETWORK VERIFICATION PASSED. Search the #link("https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/NETWORK.txt")[run log] for a theorem\'s qualified name.

#commands[
```sh
python network_plot.py --check
node check_network.mjs
python check_network_editions.py --pdf
```
]

The last three commands check #link("https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/network_plot.py")[figures], #link("https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/check_network.mjs")[lab calculations] and #link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/check_network_editions.py")[paired editions]. Download the #link("https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/network.html")[experiment] to open it offline. The six panels use 168,321 numerical samples and 1,000,758 comparisons. Floating-point comparisons do not certify infinite limits.
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 135　Answers to the original questions
#strong[Can one quantity measure both?] For specified preparations and scores, mean square prediction gain measures both shares. Mirror restrictions give an operational meaning. The four-arm cost includes actual backreaction in both optimizations. Theorem 41 gives a conserving joint experiment.

#strong[Does isolation suffice?] Counterexamples 1 and 3 obstruct unconditional quantum limits and history identification. In the specified medium, closing the ports combines with causal propagation and a constitutive response to bound interactions. Feedback at one rod then prevents merger of the translation histories.

#strong[Can the readings predict energy?] Marker and force tests connect observations to (222) and (231). Neither static Theorem 69 nor dynamic Theorem 66 assumes time-translation symmetry or energy conservation. Counterexamples 4--6 show that readout, calibration and spatial finiteness need independent justification.
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt)[
= 136　Physical tests left open
#strong[Backreaction.] Geometry here uses the first moment and stress response of the operation source. Scoring includes correlations and second moments. If fluctuations also drive geometry, clocks, controllers and gravity will change together. Coverage and recovery must then be retested. Stochastic gravity provides background \[8\].

#strong[Resolution.] Two histories distinct at every finite time can become increasingly difficult to tell apart. Counterexample 2 also calls for specifying the sampling weights of distant sites to distinguish pointwise convergence from an actual detector limit.

#strong[Total.] Scan independence within a slice leaves changes of slicing open. The #link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/CALIBRATION.en.md")[companion study] considers reference clocks, sampling weights, doubled loads and gravitational slices. It tests power on solutions with anisotropic stress.

#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/paper.en.md")[Main paper]　#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/CONTROL.en.md")[Previous supplement]　#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/README.en.md")[Reader guide]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt,refs:true)[
= 137　References　Readout and interaction strength
References \[1,2\] give background on quadratic estimation and statistical distance. Section 88 compares gain on two vectors. Full code recovery \[3\] and quantum speed limits \[4\] address different questions.

#strong[\[1\]] S. Personick. Application of quantum estimation theory to analog communication over quantum channels. #emph[IEEE Transactions on Information Theory] #strong[17], 240--246 (1971). #link("https://doi.org/10.1109/tit.1971.1054643")[DOI]

#strong[\[2\]] W. K. Wootters. Statistical distance and Hilbert space. #emph[Physical Review D] #strong[23], 357--362 (1981). #link("https://doi.org/10.1103/physrevd.23.357")[DOI]

#strong[\[3\]] Emanuel Knill, Raymond Laflamme. Theory of quantum error-correcting codes. #emph[Physical Review A] #strong[55], 900--911 (1997). #link("https://doi.org/10.1103/physreva.55.900")[DOI]

#strong[\[4\]] Sebastian Deffner, Steve Campbell. Quantum speed limits: from Heisenberg's uncertainty principle to optimal quantum control. #emph[Journal of Physics A: Mathematical and Theoretical] #strong[50], 453001 (2017). #link("https://doi.org/10.1088/1751-8121/aa86c6")[DOI]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt,refs:true)[
= 138　References　Matter and clocks
The local wave experiment of §15 draws on ideas from relativistic elasticity \[5\]. References \[6,7\] concern physical clocks and \[8\] addresses stress fluctuations and geometry. This work specifies its own amplitudes and wiring.

#strong[\[5\]] Brandon Carter, H. Quintana. Foundations of general relativistic high-pressure elasticity theory. #emph[Proceedings of the Royal Society A] #strong[331], 57--83 (1972). #link("https://doi.org/10.1098/rspa.1972.0164")[DOI]

#strong[\[6\]] H. Salecker, E. P. Wigner. Quantum Limitations of the Measurement of Space-Time Distances. #emph[Physical Review] #strong[109], 571--577 (1958). #link("https://doi.org/10.1103/physrev.109.571")[DOI]

#strong[\[7\]] Don N. Page, William K. Wootters. Evolution without evolution: Dynamics described by stationary observables. #emph[Physical Review D] #strong[27], 2885--2892 (1983). #link("https://doi.org/10.1103/physrevd.27.2885")[DOI]

#strong[\[8\]] Bei Lok Hu, Enric Verdaguer. Stochastic Gravity: Theory and Applications. #emph[Living Reviews in Relativity] #strong[11], 3 (2008). #link("https://doi.org/10.12942/lrr-2008-3")[DOI]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt,refs:true)[
= 139　References　Propagation and spacetime
References \[9,10\] treat bounds on quantum propagation and thermodynamic limits. Our network uses measured hard delays. References \[11,12\] discuss global static geometry and the choice of dynamics.

#strong[\[9\]] Elliott H. Lieb, Derek W. Robinson. The finite group velocity of quantum spin systems. #emph[Communications in Mathematical Physics] #strong[28], 251--257 (1972). #link("https://doi.org/10.1007/bf01645779")[DOI]

#strong[\[10\]] Bruno Nachtergaele, Anna Vershynina, Valentin Zagrebnov. Lieb-Robinson bounds and existence of the thermodynamic limit for a class of irreversible quantum dynamics. #emph[Entropy and the Quantum II, Contemporary Mathematics] #strong[552], 161--175 (2011). #link("https://doi.org/10.1090/conm/552/10916")[DOI]

#strong[\[11\]] Miguel Sánchez. On the geometry of static spacetimes. #emph[Nonlinear Analysis: Theory, Methods & Applications] #strong[63], e455--e463 (2005). #link("https://doi.org/10.1016/j.na.2004.09.009")[DOI]

#strong[\[12\]] Akihiro Ishibashi, Robert M Wald. Dynamics in non-globally-hyperbolic static spacetimes: II. General analysis of prescriptions for dynamics. #emph[Classical and Quantum Gravity] #strong[20], 3815--3826 (2003). #link("https://doi.org/10.1088/0264-9381/20/16/318")[DOI]
]

#pagebreak()

#sheet(13.8pt,12.05pt,20.5pt,refs:true)[
= 140　References　Gravity and totals
References \[13,14\] concern gravitational initial data and fields on curved spacetime. Counterexample 3 uses matter without a feedback law. References \[15,16\] discuss boundary and reference choices in gravitational energy. We use the stroke test (196).

#strong[\[13\]] Yvonne Choquet-Bruhat, Robert Geroch. Global aspects of the Cauchy problem in general relativity. #emph[Communications in Mathematical Physics] #strong[14], 329--335 (1969). #link("https://doi.org/10.1007/bf01645389")[DOI]

#strong[\[14\]] Stefan Hollands, Robert M. Wald. Quantum fields in curved spacetime. #emph[Physics Reports] #strong[574], 1--35 (2015). #link("https://doi.org/10.1016/j.physrep.2015.02.001")[DOI]

#strong[\[15\]] J. David Brown, James W. York. Quasilocal energy and conserved charges derived from the gravitational action. #emph[Physical Review D] #strong[47], 1407--1419 (1993). #link("https://doi.org/10.1103/physrevd.47.1407")[DOI]

#strong[\[16\]] László B. Szabados. Quasi-Local Energy-Momentum and Angular Momentum in General Relativity. #emph[Living Reviews in Relativity] #strong[12], 4 (2009). #link("https://doi.org/10.12942/lrr-2009-4")[DOI]
]
