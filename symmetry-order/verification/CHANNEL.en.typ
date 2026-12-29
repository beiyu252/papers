// Short-time tests and spatial limits, version 5.3. Typst 0.15.2, channel.svg, chain.svg and propagation.svg.
#let zh = false
#set document(title: "Does isolation preserve history?", keywords: ("Quantum measurement","Gravity","Information","Lean","称序守恒"), date: none)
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



#sheet(12.28pt,9.14pt,15.1pt)[
#show heading.where(level:1):it=>head(it.body)
= Does isolation preserve history?
#deck[From short quantum tests to a gravitational reading]

#version[Preprint · Supplement to Symmetry--Order Conservation, version 5.3 · 29 December 2026]

A device can change the geometry it measures. That geometry in turn changes the device's quantum state. If two preparations could initially be told apart, can they still be distinguished? Can this ability provide the same reference for energy measurements at different times?

#strong[Main result.] Allow time-dependent joint readouts that compose in chronological order. Test two effects over a short step, the missing probability and the mean square change of each probe. If both divided by the step length tend uniformly to zero on every compact time segment, the entire observable algebra can be transported in both directions. A bisection proof works in infinite dimensions. It presupposes no inverse evolution, differentiable generator, time-translation symmetry or energy conservation.

#identity[$ S_t + O_t = I \( p \, q \) = S_s + O_s . $]

Symmetry and order are separately optimized predictive gains. Their sum supplies a reference for a four-reading measurement of a gravitational total that depends on directional lengths and rates. With a specified spatial calibration the readings coincide in a rigid geometry. Energy units, gravitational coupling, the choice of calibration and finiteness of the integral have separate physical content.

#strong[Limit.] A probability-preserving dephasing channel leaves the field equations and geometric reading on a round universe unchanged while reducing the sum for a mirror pair. Absence of an outer boundary alone gives no guarantee of the short-time conditions.

Sections G.1--G.64 of the #link("https://github.com/beiyu252/papers/blob/main/symmetry-order/paper.en.md")[main paper] give the field equations, counterexamples and calibration. Sections 18--31 examine spatial limits. Sections 32--45 derive decay from local interaction bounds and compare two ways of operating the same chain.
]

#pagebreak()

#sheet(12.16pt,8.56pt,14.3pt)[
= 1　What do symmetry and order measure?
Use a unital complex $C^(*)$ algebra $A$ for the device, system and observable geometric registers together. Give preparations $p \, q$ equal priors and labels plus and minus one. For a self-adjoint score $x$ put

#numberedeq("1")[$ L \( x \) = frac(p \( x \) - q \( x \), 2) \, #h(2em) C \( x \) = frac(p \( x^2 \) + q \( x^2 \), 2) \, $]

#numberedeq("2")[$ I \( p \, q \) = sup_x #scale(x: 120%, y: 120%)[\[] L \( x \) - C \( x \) \/ 2 #scale(x: 120%, y: 120%)[\]] . $]

This is half the optimal reduction in squared loss relative to predicting zero. It depends on the pair and the allowed scores. A single quantum state does not specify the experiment.

#strong[Two independent optimizations.] Give a second channel measurable nonnegative cost $D$. Use one objective for the two scores,

#numberedeq("3")[$ F \( x \, y \) = L \( x \) - 1 / 2 \[ C \( x \) + D C \( y \) \] . $]

Symmetry is the supremum with a common score. Order is the supremum over its orthogonal complement in the cost form. The latter can be computed along $\( D z \, - z \)$. Rescale optimizing sequences using linearity and quadratic homogeneity to obtain

#numberedeq("4")[$ S & = sup_z F \( z \, z \) = I \/ \( 1 + D \) \,\ O & = sup_z F \( D z \, - z \) = D I \/ \( 1 + D \) . $]

At zero cost the second supremum vanishes. In general one may first quotient out the null space of the cost. The definitions measure agreement and contrast between the channels. Their interpretation as absolute degrees of symmetry and order of an arbitrary object would need additional evidence.

Completing the squares gives a decomposition at one event. Comparing sums across time requires transport of both the available scores and their costs. Sections 2--5 establish that step.

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Gains.lean#L64")[Cost decomposition]　#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Joint.lean#L65")[Joint cost]]
]

#pagebreak()

#sheet(12.58pt,10.57pt,17.05pt)[
= 2　Two tests on every short step
Let $P_(u v)$ pull an observable at time $v$ back to $u$. On a real time interval take bounded complex-linear maps satisfying

#numberedeq("5")[$ P_(u v) P_(v w) = P_(u w) \, #h(2em) u lt.eq v lt.eq w . $]

One process acts on all preparations. A subsystem with memory may violate composition. One must then include the memory in the joint state or test composition independently.

Write $Q = P_(u v)$ and $h = v - u$. Test the missing unit effect and the mean square change of a probe. A star denotes the adjoint.

#numberedeq("6")[$ V_Q \( x \) & = Q \( x^(*) x \) - Q \( x \)^(*) Q \( x \) \,\ N_Q \( x \) & = Q \( x^(*) x \) - Q \( x^(*) \) x - x^(*) Q \( x \) + x^(*) Q \( 1 \) x . $]

#strong[Short-time response hypothesis.] On each compact time segment, for any $epsilon.alt > 0$ there is a $delta > 0$ such that every step within it of duration $0 lt.eq h lt.eq delta$ preserves adjoints and satisfies, for all $x in A$,

#numberedeq("7")[$ Q \( 1 \) & lt.eq 1 \, #h(2em) V_Q \( x \) gt.eq 0 \,\ norm(1 - Q \( 1 \)) & lt.eq epsilon.alt h \, #h(2em) norm(N_Q \( x \)) lt.eq epsilon.alt h norm(x)^2 . $]

The first line follows for quantum instruments without amplification. The second is a falsifiable physical assumption. The two bounds control leakage and internal random disturbance separately. One bound must cover the whole segment, every input and every probe of unit norm. These short-step tests specify no change in preparation information over a finite interval.

See the formal #link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1029")[single-step test] and #link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1077")[interval condition].
]

#pagebreak()

#sheet(12.16pt,8.59pt,14.34pt)[
= 3　An independent instrument calibration
In a finite-branch instrument each short step has a set of amplitudes. The number of branches can vary with time and duration. Suppose

#numberedeq("8")[$ Q \( x \) = sum_j W_j^(*) x W_j \, #h(2em) sum_j W_j^(*) W_j lt.eq 1 . $]

#statement[#strong[Lemma 1 (Branch test).] Choose any reference amplitudes $Z_j$ commuting with every probe. If the missing probability obeys (7) and]

#numberedeq("9")[$ 4 sum_j norm(W_j - Z_j)^2 lt.eq epsilon.alt h \, $]

then the remaining conditions in (7) hold.

#strong[Proof.] Set $y = Q \( x \)$. Expanding positive squares gives

#numberedeq("10")[$ V_Q \( x \) & = sum_j \( x W_j - W_j y \)^(*) \( x W_j - W_j y \)\  & quad + y^(*) \( 1 - Q \( 1 \) \) y \,\ N_Q \( x \) & = sum_j \[ x \, W_j \]^(*) \[ x \, W_j \] . $]

The first expression proves positivity. In the second, replacing $W_j$ by $W_j - Z_j$ leaves the commutators unchanged. Each has norm at most $2 norm(x) norm(W_j - Z_j)$. Sum the squared bounds.

For example, bounded couplings in a finite instrument can give departures from the reference at most linear in the step size. A uniform bound on the sum of the squared coefficients then gives (9). Unobserved ports can likewise be tested through a sum of squared leakage amplitudes.

Reference amplitudes provide a sufficient test. Their numerical bound may change with the branch representation. Equation (6) depends only on the observable map and survives this change.

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L974")[Expansion]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L986")[Positivity]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L449")[Commutators]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1046")[Bound]]
]

#pagebreak()

#sheet(12.46pt,9.98pt,16.24pt)[
= 4　From short steps to a finite interval
#statement[#strong[Theorem 1 (Finite-time consequence).] Under (5) and (7), for all $s lt.eq t$ the map $P = P_(s t)$ preserves adjoints and satisfies]

#numberedeq("11")[$ norm(P) lt.eq 1 \, #h(2em) P \( 1 \) = 1 \, #h(2em) V_P \( x \) = 0 . $]

#strong[Proof.] Start with positivity on one step and the $C^(*)$ identity,

$ norm(Q x)^2 lt.eq norm(Q \( x^(*) x \)) lt.eq norm(Q) norm(x)^2 . $

Taking a supremum gives contractivity. At a given tolerance bisect until each segment meets the short-step tests. Composition propagates contractivity and adjoint preservation to the entire interval. For adjacent steps $Q \, R$,

#numberedeq("12")[$ Q R \( 1 \) - 1 = Q \( R \( 1 \) - 1 \) + Q \( 1 \) - 1 . $]

Thus the norm of the total deficit is at most $epsilon.alt \( t - s \)$. Since the tolerance is arbitrary, the deficit vanishes. This holds on every subinterval too.

Using the normalization just proved yields

#numberedeq("13")[$ N_Q \( x \) = V_Q \( x \) + \( Q x - x \)^(*) \( Q x - x \) . $]

Both terms are positive and inherit the same short-step bound. The square defect has its own exact composition rule,

#numberedeq("14")[$ V_(Q R) \( x \) = Q \( V_R \( x \) \) + V_Q \( R x \) . $]

Contractivity lets us add the estimates. The norm of the total defect is at most $epsilon.alt \( t - s \) norm(x)^2$ and hence vanishes. No time derivative of the maps has entered the argument.

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1005")[Bisection]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1127")[Contraction]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1155")[Unit effect]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1193")[Defect]]
]

#pagebreak()

#sheet(12.45pt,9.94pt,16.19pt)[
= 5　History separation and conservation
#statement[#strong[Theorem 2 (Complete scores).] Each $P_(s t)$ is a unital star automorphism. With all joint self-adjoint scores available, terminal expectations determine all earlier records of the same process on the interval. The sum in (4) is invariant across times and costs.]

#strong[Proof.] Take $epsilon.alt = 1$ and refine further until $h lt.eq 1 \/ 4$ on every piece. Equation (13) gives

#numberedeq("15")[$ norm(Q - upright(i d)) lt.eq sqrt(h) lt.eq 1 / 2 . $]

Each piece has a Neumann series inverse, hence every finite composition is invertible. In $V_P \( x \) = 0$ substitute $x + y$ and $x + upright(i) y$. Complex polarization gives

#numberedeq("16")[$ P \( x y \) = P \( x \) P \( y \) . $]

Thus every initial self-adjoint score can be realized at the endpoint together with its square. If two preparations agree on all final scores, pulling back shows agreement on all initial scores. Every earlier reading can be pulled back to the initial algebra, so the histories agree on all readings. The converse includes the endpoint itself.

For every pair the sets of scores correspond in both directions. Preservation of first and second moments keeps (2) unchanged. Applying (4) yields

#numberedeq("17")[$ S_t + O_t = I \( p \, q \) = S_s + O_s . $]

Separation concerns expectations from repeated experiments. Nonorthogonal pure states still admit no error-free single-shot discrimination. A process or accessible algebra that varies with an unknown preparation calls for a new check of the hypotheses.

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1174")[Inverse]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1246")[Polarization]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1311")[History]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1291")[Conservation]]
]

#pagebreak()

#sheet(12.45pt,9.96pt,16.21pt)[
= 6　A pointwise test for smooth processes
When only local responses at individual events are available there is a second route. Let the maps in (5) preserve adjoints and be separately differentiable in operator norm on the time triangle, with one-sided derivatives at the edges. Suppose

#numberedeq("18")[$ P_(s s) = upright(i d) \, quad partial_t P_(s t) = P_(s t) D_t \, quad D_t \( 1 \) = 0 . $]

The last condition is equivalent to probability preservation at all times. The bounded complex-linear generator $D_t$ may vary in time.

#statement[#strong[Theorem 3 (Equivalence).] The following universal statements are equivalent. For every starting time and probe the norm of the short-step $N$ is bounded by a constant times the squared step length. Its right derivative vanishes at every start. All maps $P_(s t)$ preserve products.]

#strong[Proof.] The first condition implies the second. Differentiate the second at the initial instant and polarize over the complex numbers to obtain

#numberedeq("19")[$ D_s \( x y \) = D_s \( x \) y + x D_s \( y \) . $]

Near the diagonal the maps are invertible linear operators. Composition makes invertibility locally constant along a connected time segment. Differentiate composition to obtain the earlier-time derivative. Equation (19) now gives

#numberedeq("20")[$ partial_u P_(u t) = - D_u P_(u t) \, #h(2em) frac(d, d u) P_(s u) #scale(x: 120%, y: 120%)[\(] \( P_(u t) x \) \( P_(u t) y \) #scale(x: 120%, y: 120%)[\)] = 0 . $]

Compare endpoints to obtain multiplicativity. Conversely (13) and norm differentiability give the quadratic bound. If (8) admits a finite right-differentiable family of amplitudes near each start, the initial commutator squares sum to zero. Each vanishes and so does its right derivative.

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L515")[Equivalence]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L178")[Earlier time]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L549")[Branches]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L568")[Scores]]
]

#pagebreak()

#sheet(12.62pt,10.75pt,17.3pt)[
= 7　How the device enters both gains
A measuring device also gravitates. Write $X$ for a geometric reading, $T$ for apparatus stress and $omega$ for the joint state. In fixed units take self-adjoint operators and a nonnegative residual $R$. Define the dimensionless second-channel cost by

#numberedeq("21")[$ D_(alpha ell) = omega \( \( X + alpha 1 + ell T \)^2 \) + R . $]

Repeated experiments can measure it directly. Even for noncommuting operators, with $x = omega \( X \) \, f = omega \( T \)$ we have

#numberedeq("22")[$ D_(alpha ell) & = \( x + alpha + ell f \)^2 + R + "Var" X\  & quad + ell^2 "Var" T + ell #scale(x: 120%, y: 120%)[\[] omega \( X T + T X \) - 2 x f #scale(x: 120%, y: 120%)[\]] . $]

Stress fluctuations and quantum correlations affect both gains in (4). Actual backreaction can also alter geometry and the joint state. Dynamics must determine those changes separately.

#statement[#strong[Theorem 4 (Four readings).] On copies of the same present preparation take $alpha \, ell = plus.minus 1$. Let the current sum be $I_t > 0$ and the stored reference be $i$. Then]

#numberedeq("23")[$ i / 8 (1 / S_(+ +) - 1 / S_(- +) + 1 / S_(+ -) - 1 / S_(- -)) = i / I_t thin omega \( X \) . $]

#strong[Proof.] Invert (4). Difference in the offset and sum over the two gain signs. Only the geometric mean reading survives. Theorem 2 gives $i = I_t$, validating the stored reference. The cancellation removes explicit stress terms in the readout circuit. The physical influence on geometry remains.

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L302")[Reference]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L339")[Local decoding]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L350")[Volume readout]]
]

#pagebreak()

#sheet(12.57pt,10.51pt,16.97pt)[
= 8　Where gravitational calibration enters
Use a positive clock rate to convert log-length derivatives in six marked directions to proper strain rates. Recover the symmetric tensor $H$ from these readings. Let $C$ represent intrinsic sectional curvatures. For operators use the symmetric product

#numberedeq("24")[$ A compose B = \( A B + B A \) \/ 2 \, #h(2em) B_g = C + "cof"_compose H . $]

Use this product throughout the cofactors. On the six icosahedral axes of Appendix F write $W_j$ for three times the directional quadratic form, unrelated to the branch amplitudes in Section 3. Write $Q_g = "tr" B_g$. For $kappa gt.eq 0$ take

#numberedeq("25")[$ L_kappa = kappa^2 1 + 1 / 6 sum_j W_j^2 + 2 kappa sqrt(Q_g^2) . $]

In the common history algebra, the volume amplitude $D_V$ and intrinsic curvature follow fixed prescriptions from the current ruler field. Specify the reading

#numberedeq("26")[$ X = D_V^(*) sqrt(L_kappa) D_V - kappa D_V^(*) D_V \, #h(2em) E_kappa = integral frac(omega \( X \), 8 pi G) thin d mu . $]

Take the operator square root before the expectation. The amplitude includes the volume weight. Integration uses a reference measure. Positivity and operator monotonicity of the square root give a nonnegative integrand for $G > 0$.

This independent local calibration makes no use of action endpoints, a canonical Hamiltonian or flux at infinity. The main paper motivates the choice by a volume balance. The gain experiment leaves $kappa$, the gravitational constant and the ruler prescriptions unspecified. Interpreting the reading as a physical total energy requires correspondence with source equations or independent calorimetry.

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Spectral.lean#L46")[Spectral bound]　#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Weighting.lean#L73")[Positivity]　#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/OperatorMass.lean#L27")[Observable]]
]

#pagebreak()

#sheet(12.51pt,10.24pt,16.61pt)[
= 9　From conserved gains to a static total
#statement[#strong[Theorem 5 (Conditional total).] Use the joint readouts of Theorem 2, a distinguishable pair and a single history state. Adopt Section 8's calibration. With measurable local readings, volume coverage and a countably additive recording rule, both scans yield the total (26). If the length operators for every marked direction at every point are fixed on an open interval, then]

#numberedeq("27")[$ E_kappa \( t \) = E_kappa \( u \) \, #h(2em) E_kappa \( t \) in \[ 0 \, + oo \] . $]

#strong[Proof.] Theorem 2 transports a strictly positive reference sum. Carry the calibrated operator into the algebra of each observation. Theorem 4 recovers its expectation. Volume coverage gives the same pushforward measure, so a change in scan parameters leaves the integral unchanged. The stress settings can vary throughout.

Under rigidity the log-length derivatives vanish and $H = 0$. The intrinsic curvature and volume amplitude use unchanged rulers. Both integrands coincide. Neither the clock nor the matter has to be stationary. If one integral is finite, (27) is real-valued conservation. Two infinite readings supply no finite energy law.

#strong[Logical check.] The conserved gain sum licenses reuse of the old reference in the four-reading protocol. Independent calibration and rigidity give equality of the geometric totals. With direct access to the geometric operators this static conclusion also follows directly. Conservation of the gains supplies the reference needed for calibration. By itself it cannot select or fix an arbitrary energy functional.

For example, take a unit sphere with lapse $N = 1 + 1 / 2 sin t cos chi$. In the solution of G.31--G.34 all directional lengths are fixed, the pressure depends on position and time, and there is no global timelike Killing field. This tests precisely the spatial notion of rigidity used here.

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1326")[From short steps to both scans]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L391")[Smooth case]]
]

#pagebreak()

#sheet(12.57pt,10.49pt,16.94pt)[
= 10　Directional lengths and their rates
On a flat three-torus of unit coordinate periods take positive proper periods $a_i > 0$. Differentiate in proper time and use classical homogeneous diagonal rulers. Then

#numberedeq("28")[$ h_i & = dot(a)_i \/ a_i \, #h(2em) V = a_1 a_2 a_3 \,\ b & = \( h_2 h_3 \, h_3 h_1 \, h_1 h_2 \) \, quad Q = sum_i b_i \,\ v_B & = 6 / 5 sum_i \( b_i - Q \/ 3 \)^2 . $]

The three cofactors retain products of rates. The fourth moments of the six axes make the mean square in (25) equal to $Q^2 + v_B$. Equation (26) reduces to the anisotropic formula in G.15,

#numberedeq("29")[$ E_kappa = frac(V, 8 pi G) (sqrt(\( kappa + \| Q \| \)^2 + v_B) - kappa) . $]

#strong[Two direct tests.] At equal volume and $h eq.not 0$ compare $\( h \, h \, h \)$ and $\( 2 h \, h \, 0 \)$. They have equal total expansion. The first gives $Q = 3 h^2$ with zero shear cost. The second gives $Q = 2 h^2$ and $v_B = 16 h^4 \/ 5$. Volume and its rate alone miss that difference. This is a comparison of geometric data. It makes no assertion that both sets solve the same matter equations.

Now vary $kappa$. Whenever the shear cost is strictly positive, the quantity in parentheses decreases strictly with the calibration parameter. The reference gain can stay the same. A flat torus with all rates zero gives zero. Both a nonzero value and uniqueness of the calibration need separate justification.

Curved, inhomogeneous or operator-valued geometries require (24)--(26).

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Balance.lean#L87")[Geometric total]　#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Energy.lean#L61")[Device and strain]]
]

#pagebreak()

#sheet(12.48pt,10.06pt,16.35pt)[
= 11　A joint process without time-translation symmetry
Use two qubits for the device and the geometric register. Let the self-adjoint involution $B$ flip the second bit of a basis vector conditional on the first. For times $u lt.eq v$ put

#numberedeq("30")[$ theta \( t \) = max \( t \, 0 \) \, quad q = theta \( v \) - theta \( u \) \, quad U_q = cos q thin 1 + upright(i) sin q thin B . $]

Set $P_(u v) \( x \) = U_q^(*) x U_q$. Two possible amplitudes are $cos p thin U_q \, sin p thin U_q$, with $p$ arbitrary on each interval. Use each amplitude's identity component as its reference. The left side of (9) becomes

#numberedeq("31")[$ 4 sin^2 q lt.eq 4 \( v - u \)^2 . $]

The unit effects sum to one. The trigonometric addition formulas give composition. Theorem 2 applies even though the clock has a corner at the origin.

#strong[Reciprocal action.] Use Pauli subscripts one and two for device and geometry. The readout from $- pi \/ 2$ to zero is the identity. The equally long interval from zero to $pi \/ 2$ gives

#numberedeq("32")[$ Z_2 mapsto Z_1 Z_2 \, #h(2em) X_1 mapsto X_1 X_2 . $]

The device influences the geometric reading. The register influences a complementary device reading. This directly rules out propagation by elapsed time alone. The two branches share one coherent action and test independence of branch representation. A finite register makes no claim to be a metric satisfying Einstein's equations. Section 13 treats curvature and its gravitational source separately.

Before the switch the geometric bit retains its value. Afterward, if its initial value is known, its final value also reveals the device bit. Dropping the device or restricting scores removes the guarantee of separation.

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1420")[Short bound]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1482")[Feedback]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1496")[Clock test]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1506")[Sum]]
]

#pagebreak()

#sheet(12.41pt,9.77pt,15.96pt)[
= 12　Counterexample with no probability loss
For a two-level system let $Z$ be the longitudinal Pauli matrix. Measure time in coherence decay units and put $d = e^(s - t)$. For $s lt.eq t$ define

#numberedeq("33")[$ P_(s t) \( x \) = frac(1 + d, 2) x + frac(1 - d, 2) Z x Z . $]

The coefficients are nonnegative and sum to one. Their square roots multiply the identity and the reflection to give two amplitudes. Two successive steps multiply the attenuation factors. The unit effect suffers no loss.

#statement[#strong[Proposition 6 (Linear disturbance).] For any probe and the transverse Pauli matrix $X$,]

#numberedeq("34")[$ N_P \( x \) & = frac(1 - d, 2) \[ x \, Z \]^(*) \[ x \, Z \] \,\ N_P \( X \) & = 2 \( 1 - d \) 1 \, #h(2em) V_P \( X \) = \( 1 - d^2 \) 1 . $]

#strong[Proof.] Only the reflection branch contributes in (10). Anticommutation gives the second line. Mean square disturbance divided by duration tends to two, violating (7). Every branch realization of the same map encounters this obstruction.

Over any finite interval the transverse coordinates are multiplied by a positive number and the longitudinal coordinate stays fixed. The linear map remains invertible. Error-free terminal expectations still separate inputs. But the inverse sends an equatorial pure state outside the Bloch ball. Retaining distinctions, retaining the optimal predictive gain and admitting a physical inverse are three distinct requirements.

This is an effective channel. Including the environment responsible for dephasing and allowing all joint scores changes the physical system being tested.

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L678")[Amplitudes]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1529")[Obstruction]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L819")[Separation]]
]

#pagebreak()

#sheet(12.29pt,9.18pt,15.15pt)[
= 13　An apparatus sourcing a closed universe
Use homogeneous round spatial sections of radius $a > 0$ and unit volume $V_(*) = 2 pi^2$. Put $8 pi G = ℏ = 1$. In the semiclassical model independently calibrate the spectrum $0 < g \( a \) lt.eq a$, including the common level offset. Use the apparatus as the source,

#numberedeq("35")[$ K = V_(*) g \( a \) \( 3 thin 1 + Z \) \, #h(2em) T = K \/ \( V_(*) a^3 \) \, #h(2em) W = - K' \/ \( 3 V_(*) a^2 \) . $]

The last identity calibrates pressure by virtual work at fixed state. The radius sets the precession frequency. In return the device state $r$ determines the density in the normal gravitational constraint. In proper time,

#numberedeq("36")[$ dot(r) = 2 V_(*) g \( a \) e_3 times r \, #h(2em) 3 a \( 1 + dot(a)^2 \) = g \( a \) \( 3 + r_3 \) . $]

Mirror preparations reverse the transverse components and keep the longitudinal one. Put $nu = \| r \|^2$, obtainable from a two-copy purity measurement. Optimization in (2) gives $2 I = r_1^2 + r_2^2$. Both quantities are conserved under precession. The gravitational constraint selects $r_3 gt.eq 0$. Substitution into (26) gives

#numberedeq("37")[$ E_kappa \( t \) & = 3 V_(*) a_t \( 1 + dot(a)_t^2 \)\  & = V_(*) g \( a_t \) #scale(x: 120%, y: 120%)[\(] 3 + sqrt(nu_s - 2 I_s) #scale(x: 120%, y: 120%)[\)] = chevron.l K chevron.r_t . $]

The ratio of totals is $g \( a_t \) \/ g \( a_s \)$. At fixed radius the total is $6 pi^2 a$. Equation (37) identifies the geometric reading with the source expectation. Adding them would count twice. Sections G.53--G.58 check the pressure equation and the existence of solutions.

With a differentiable spectrum, hold the reference fixed and differentiate to obtain

$ dot(E)_kappa = - 3 V_(*) a^2 dot(a) thin chevron.l W chevron.r . $

This power law holds even at a turning point. Deriving the spatial field equations from the normal constraint requires nonzero speed. Static solutions need an independent pressure check.

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/SpectrumLaw.lean#L47")[Ratio]　#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/SpectrumLaw.lean#L58")[Power]　#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/SpectrumField.lean#L46")[Spatial equations]]
]

#pagebreak()

#sheet(12.29pt,9.2pt,15.18pt)[
= 14　A controlled comparison on the same geometry
Take a local expanding solution from either smooth sector in G.56--G.58. The initial state is pure with $r_3 = 3 \/ 4$. Starting at $s$, add effective dephasing (33) during precession. Write $d = e^(s - t)$ and denote dephased quantities by tildes.

#numberedeq("38")[$ tilde(r) & = \( d r_1 \, d r_2 \, r_3 \) \,\ dot(tilde(r)) & = 2 V_(*) g \( a \) e_3 times tilde(r) - \( tilde(r)_1 \, tilde(r)_2 \, 0 \) . $]

#statement[#strong[Theorem 7 (Loss with unchanged sources).] The new state stays in the Bloch ball and satisfies the same gravitational field equations. The expectations and variances of density and pressure agree with the original ones. Density variance is strictly positive. The geometric total still equals the mean apparatus level. Yet at every $t > s$,]

#numberedeq("39")[$ tilde(I)_t = 7 / 32 d^2 < 7 / 32 \, quad tilde(nu)_t = 9 / 16 + 7 / 16 d^2 \, quad tilde(nu)_t - 2 tilde(I)_t = 9 / 16 . $]

#strong[Proof.] Substitute (38) into (35). The sources and their squares depend only on the longitudinal component, leaving both normal and spatial equations intact. For a mirror pair the optimum in (2) scales as the squared transverse component. Taking the squared vector length gives the remaining identities.

The comparison uses two self-consistent mean sources. The field equations and probability preservation alone cannot imply (17). We model dephasing at the effective level and leave the environment outside the readout.

Explicitly, in both sectors

$ "Var" T = frac(7 g \( a \)^2, 16 a^6) \, #h(2em) chevron.l W chevron.r = - frac(5 g' \( a \), 4 a^2) . $

The source is active throughout. In particular the input is not confined to a single stress eigenstate.

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L842")[Motion]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L850")[Field]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L859")[Fluctuations]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L941")[Existence and strict bias]]
]

#pagebreak()

#sheet(12.5pt,10.16pt,16.49pt)[
= 15　Two distinct reference errors
#graphic("channel.svg")[Figure C1　Time is in dephasing units. The left panel gives the mirror sum and the squared polarization recovered at matching times. The middle and right panels show percentage errors on separate scales.]

#strong[Four-reading error.] Using the old sum in (23) multiplies the true mean by $d^(- 2)$. Canceling the stress terms in the circuit leaves this bias intact. A new local reference from the six joint measurements of G.36 removes the multiplier.

#strong[Polarization error.] In (37), combining initial pure-state data with the new mirror sum gives the following energy ratio,

#numberedeq("40")[$ frac(3 + sqrt(1 - 7 d^2 \/ 16), 15 \/ 4) > 1 #h(2em) \( t > s \) . $]

Using both current values in (39) recovers the original polarization exactly. Using both initial values also works because the longitudinal component is unchanged.

For example, at $d = 1 \/ 2$ the first protocol gives four times the true reading, whereas the mixed purity estimate is high by about 5.17%. The curves compare normalized decoding formulas. On a specific geometry only use the interval of existence of the solution.

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L887")[Decay rate]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L918")[Recovery]　#link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L926")[Strict bias]]
]

#pagebreak()

#sheet(12.39pt,9.65pt,15.79pt)[
= 16　Does this cover every isolated system?
#strong[Dynamics.] Equation (5) uses one specified process. Sections G.22--G.24 construct two gravitational histories with apparatus stress and no external driving. Even their complete pasts coincide until a given event. Later their curvatures differ. Every causal information measure assigning zero to identical pasts and a positive value to distinct records must satisfy

#numberedeq("41")[$ F_s \( R_1 \, R_2 \) = 0 < F_t \( R_1 \, R_2 \) . $]

Adding shear, higher powers of rates or past stresses still supplies the same past. This example uses a response that fails local Lipschitz regularity. It gives no evidence of branching for well-posed equations.

#strong[Access.] In G.56--G.63 a complete initial state has a unique continuation, but a local detector misses a conserved sector label. The entire visible past can agree. Ideal joint scores, restricted scores and a mirror pair yield three different sums. Theorem 2 quantifies over every score in one joint algebra.

#strong[Domain of the total.] The noncompact examples of G.50--G.51 allow infinitely many equivalent regions. If each contributes the same positive amount, the total over any finite disjoint collection grows at least linearly with its size. Positivity, translation equivalence and additivity then preclude a finite whole-space total. The zero reading on a rigid flat torus also rules out universal strict positivity for this calibration.

The result supplies two testable local conditions and an independent calibration. Removing them would extend the proposed law beyond what the proof and the measurements support.

In units $8 pi G = 1$, equation (685) gives two examples at equal density. A unit two-sphere times a real line has infinitely many strips of equal weight. The other example is a flat torus with negative cosmological constant. Both devices precess.

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Obstruction.lean#L29")[Branching]　#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Counterweight.lean#L51")[Infinite total]　#link("https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Counterweight.lean#L68")[Zero total]]
]

#pagebreak()

#sheet(12.64pt,10.85pt,17.44pt)[
= 17　Verifying the short-time tests
#strong[Proofs.] We use Lean 4.24.0 and the Mathlib revision locked by the main paper. The #link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean")[source] for Sections 1--16 contains 117 named theorems. After individual axiom reports, a #link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/ChannelAudit.lean")[replay program] reads these proofs and all imported local modules as data. Starting from upstream dependencies only, it checks 15,532 declarations in 758 modules, including 10,890 theorem constants. These totals include the main library. Adding the two counts would double count it.

The axiom closure consists of propositional extensionality, classical choice and quotient soundness. Counts include generated declarations. All named theorems are covered by 22 proof roots, 401 checked paths and 69 exclusions. Four controls catch an unexpected axiom, a missing report, a cut path and a spurious dependence of gain conservation on total mass.

#strong[Independent computations.] The #link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/check_channel.py")[checker] also computes 235 exact scalar residuals in seven SymPy groups, including optimized scores, correlated readouts, the pressure equation and both reference errors. The #link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/CHANNEL.txt")[run log] lists the formal theorems, axiom reports and paths.

From the main paper directory, install Lean, the Mathlib cache and Python dependencies following the verification guide. Then run

#commands[
```sh
cd verification/formal
lake build SymmetryOrder
cd ..
python check_channel.py --lean
```
]

#strong[Interpretation.] The kernel checks implications in the stated models. It cannot establish that a real apparatus meets the short-time bounds or certify one universally unique calibration of gravitational energy.

#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/paper.en.md")[Main paper]　#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/README.en.md")[Verification guide]　#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/channel.html")[Offline experiment]
]

#pagebreak()

#sheet(12.56pt,10.48pt,17.01pt)[
= 18　Removing the spatial cutoff
Section 5 proves reversibility for a given process. Suppose we can perform those tests only in successively larger regions. Does the conclusion survive in infinite space? Keep the joint algebra fixed and enlarge the operations we can perform. This lets us compare the same probe across cutoffs.

Let $A$ be a nonzero unital complex $C^(*)$-algebra. Write $P_n$ for the pullback from observation to preparation at cutoff $n$. Each cutoff may involve finitely many layers satisfying (5) and (7) separately. By Theorem 2 each $P_n$ is an isometric star automorphism. Neither depth nor short-step bounds need be uniform in the cutoff.

#strong[Local limit.] Suppose that for each fixed $x$ in a norm-dense family of probes, $P_n x$ is norm Cauchy. For any $y in A$,

#numberedeq("42")[$ norm(P_n y - P_m y) lt.eq 2 norm(y - x) + norm(P_n x - P_m x) . $]

Choose a nearby local probe first, then sufficiently large cutoffs. Completeness gives $P y = lim_n P_n y$. Addition, complex scaling, adjoints, products and the unit pass to the limit. Also,

#numberedeq("43")[$ norm(P y - P x) = norm(y - x) . $]

Thus $P$ is injective with closed range. Distinct terminal probes have distinct pullbacks. To identify a history we must also ask whether every initial score can be realized at the terminal face. That is a question of surjectivity.

For example, an initial state $p$ gives terminal expectation $p \( P x \)$. The approximation holds separately at each fixed $x$. It supplies no uniform estimate on the full family of scores that might optimize prediction.

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L357")[Dense extension]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L39")[Limit]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L53")[Isometry]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L436")[Layer]]
]

#pagebreak()

#sheet(12.72pt,11.19pt,18.03pt)[
= 19　Testing surjectivity at finite cutoffs
For an initial probe $y$ measure the best readout error in operator norm,

#numberedeq("44")[$ Delta \( y \) = inf_(x in A) norm(y - P x) . $]

Positive error rules out exact realization by any terminal joint score.

#strong[Definition.] Call $y$ covered if for every $epsilon.alt > 0$ we can first choose a norm-compact control set $K$ such that at arbitrarily large cutoffs $n$ some $x in K$ satisfies $norm(y - P_n x) < epsilon.alt$. Settings may adapt to the cutoff within the chosen set.

#statement[#strong[Theorem 8 (Cutoff test).] We have $Delta \( y \) gt.eq r$ exactly when for every compact $K$ and every $e < r$ there is $N$ such that]

#numberedeq("45")[$ n gt.eq N \, quad x in K quad arrow.r.double quad norm(y - P_n x) gt.eq e . $]

Take a finite net in the compact set. Equation (43) and the cutoff isometries promote pointwise convergence on the net to uniform convergence on the set. Thus any positive slack transfers the lower bound to finite cutoffs. Conversely, take singletons and let the slack tend to zero.

By closed range, coverage is equivalent to $y in P \( A \)$. It is also equivalent to norm convergence of $P_n^(- 1) y$, since

#numberedeq("46")[$ norm(P_n^(- 1) y - x) = norm(y - P_n x) . $]

Compactness matters. With only a norm bound we could always use $P_n^(- 1) y$, whose norm is exactly $norm(y)$. Every sequence would pass that test.

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L85")[Compact sets]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L100")[Bound]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L116")[Coverage]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L168")[Inverse]]
]

#pagebreak()

#sheet(12.58pt,10.6pt,17.18pt)[
= 20　How large a difference can go unseen?
Write $p P = q P$ for equality of expectations on every self-adjoint terminal score. We allow all algebraic states, beyond density matrices in a selected representation.

#statement[#strong[Theorem 9 (Sharp error).] For self-adjoint $y$,]

#numberedeq("47")[$ max_(p P = q P) { p \( y \) - q \( y \) } = 2 Delta \( y \) . $]

#strong[Upper bound.] The two states agree on the self-adjoint real part of $P x$. Taking this part of $y - P x$ cannot increase its norm, which bounds either absolute expectation. Take the infimum over $x$.

#strong[Attainment.] Put $U = P \( A_(upright(s a)) \)$, $r = Delta \( y \)$. For $b in U$, if $- s 1 lt.eq y - b lt.eq s 1$, the spectrum gives $s gt.eq r$. In two copies of the self-adjoint space form the cone of pairs satisfying

#numberedeq("48")[$ u + t r 1 + \( t y - b \) gt.eq 0 \, #h(2em) v + t r 1 - \( t y - b \) gt.eq 0 $]

for some real $t$ and $b in U$. If $u = v = c 1$ then $c gt.eq 0$. Indeed, $c < 0$ would force $t > 0$ by addition. Division gives the impossible bound $r + c \/ t < r$.

Extend the diagonal value $c$ to a linear functional $f$ positive on this cone by positive extension. Both signs of the shifts in (48) are available. Thus $2 f \( 0 \, dot.op \)$ and $2 f \( dot.op \, 0 \)$ agree on $U$, are normalized, and differ on $y$ by exactly $2 r$. No best probe is required.

The unit supplies the majorization needed for extension. Adding one sufficiently large scalar makes both entries positive. Evaluation on self-adjoint real parts now gives the expectations in (47).

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L199")[Spectrum]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L249")[Attainment]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L286")[Bound]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L314")[Equality]]
]

#pagebreak()

#sheet(12.68pt,11.01pt,17.78pt)[
= 21　When conservation identifies a history
#statement[#strong[Theorem 10.] Fix the common process and joint algebra of Section 18 and a norm-dense family of local probes. The following statements are equivalent.]

+ Every local probe is covered.
+ The limiting pullback $P$ is onto.
+ Equality of all terminal expectations implies equality of all initial expectations for any two preparations.
+ For every pair, every apparatus state and all settings in (21) the terminal gains satisfy

#numberedeq("49")[$ S_(upright(e n d)) + O_(upright(e n d)) = I \( p \, q \) . $]

#strong[Proof.] Theorem 8 and closed range equate the first two statements. Surjectivity transports scores and squares together in (2). Equation (4) gives the fourth.

If the third fails, take a pair agreeing at the terminal face but differing on some initial self-adjoint score. Choose its sign so $L \( x \) > 0$. For sufficiently small $lambda > 0$,

#numberedeq("50")[$ lambda L \( x \) - 1 / 2 lambda^2 C \( x \) > 0 . $]

The terminal optimum is zero, contradicting the fourth. Finally, by Theorem 9 the third forces zero error on every self-adjoint probe. Decomposition into real and imaginary parts gives surjectivity.

Under known common evolution each earlier reading pulls back to preparation. The third statement then identifies historical expectations. An unknown process or one prescribed pair alone does not justify this inference.

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L133")[Local test]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L323")[Onto]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L337")[Inference]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L346")[Equivalence]]
]

#pagebreak()

#sheet(12.81pt,11.59pt,18.6pt)[
= 22　Causal radius at finite resolution
Let increasing finite-dimensional complex subspaces $L_j$ describe linear readings available within growing regions. Assume their union is norm dense. Can the required probes stay in a bounded region at fixed accuracy?

#strong[Corollary 11.] For every $y in L_j$ and $epsilon.alt > 0$, suppose we can choose $k$ such that at arbitrarily large cutoffs $n$,

#numberedeq("51")[$ exists x in L_k \, #h(2em) norm(y - P_n x) < epsilon.alt . $]

Then historical expectations are identifiable and the gain sum is conserved. Conversely, conservation for all preparations implies this condition.

#strong[Proof.] Isometry gives $norm(x) lt.eq norm(y) + epsilon.alt$. Closed balls in finite dimension are compact, so apply Theorem 10. Conversely take an exact limiting probe by surjectivity. Approximate it in norm by one local probe. Pointwise convergence makes this work for all sufficiently large cutoffs.

#strong[A radius from the hardware.] Suppose a local input at each layer can be read by enlarging the region by $R$ cells. For the layer pullback $Q$ this says

#numberedeq("52")[$ y in L_j quad arrow.r.double quad exists x in L_(j + R) \, quad Q x = y . $]

With depth bounded by $m$, iteration gives $k = j + m R$. Check also that pullbacks of fixed local probes are Cauchy. Equation (52) assumes genuine readability at each layer. We next test isolation through the effect of distant operations on local readings.

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L393")[Compactness]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L411")[Criterion]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L458")[Radius]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L515")[Layers]]
]

#pagebreak()

#sheet(12.6pt,10.68pt,17.3pt)[
= 23　Testing isolation by distant operations
Allow infinitely many degrees of freedom per region. Write $L_k$ for interior probes and $B_k$ for available exterior operations. Require a norm-dense union of interiors and

#numberedeq("53")[$ x in L_k \, med z in B_k quad arrow.r.double quad \[ x \, z \] = 0 \, quad norm(z) lt.eq 1 . $]

Test the commutator of an initial reading $y$ with the pulled-back distant operation. For unitary $z$ its norm measures the operator change under conjugation. Say that the response obeys bound $c$ if

#numberedeq("54")[$  & forall e > c \, #h(0em) exists k \, N \, #h(0em) forall n gt.eq N \, #h(0em) forall z in B_k \,\  & #h(2em) #h(2em) norm(\[ y \, P_n z \]) lt.eq e . $]

The distant response vanishes if this holds for every local $y$ at $c = 0$. Choose the region first. Outside it, the control may track the cutoff. Testing each fixed control separately is insufficient.

#statement[#strong[Lemma 12.] For any $y$, (54) holds at $c = 2 Delta \( y \)$. Given $e > 2 Delta \( y \)$, density and (43) supply $x in L_k$ with $norm(y - P x) < e \/ 2$. At sufficiently large cutoffs,]

#numberedeq("55")[$ norm(\[ y \, P_n z \]) lt.eq 2 norm(y - P_n x) < e \, $]

since $P_n x$ and $P_n z$ commute. Coverage therefore suffices to make this response vanish. The converse requires sufficiently rich exterior operations.

If the identity is the only exterior operation, every process has zero response. An experiment must therefore report the available exterior controls along with any null result.

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L574")[Commutator]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L606")[Quantifiers]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L609")[Bound]]
]

#pagebreak()

#sheet(12.84pt,11.73pt,18.8pt)[
= 24　The converse by exterior averaging
#strong[Exterior controls.] For every region $k$, operator $x$ and $delta > 0$, one can choose $m > 0$ controls $z_i in B_k$ with $z_i^(*) z_i = 1$ and some $b in L_k$ such that

#numberedeq("56")[$ lr(norm(m^(- 1) sum_(i = 1)^m z_i^(*) x z_i - b)) < delta . $]

For example, in a finite tensor product average conjugation on an exterior qubit by $1 \, X \, Z \, X Z$ with equal weights. This gives the normalized partial trace tensored with the identity on that qubit. The test is independent of evolution. It needs separate verification under gravitational constraints.

#strong[Local consistency.] For each region, beyond one cutoff all pullbacks agree throughout that region. They therefore equal the limit there.

#statement[#strong[Theorem 13.] Under these hypotheses (54) implies $Delta \( y \) lt.eq c$. Thus vanishing distant response, identification of historical expectations and conservation for every pair are equivalent.]

#strong[Proof.] For $e > c$ take a region and cutoff from (54) large enough for consistency. Put $x = P_n^(- 1) y$. Each term in (56) satisfies

#numberedeq("57")[$ norm(x - z_i^(*) x z_i) lt.eq norm(\[ x \, z_i \]) = norm(\[ y \, P_n z_i \]) lt.eq e . $]

Average and use $P b = P_n b$ to get $Delta \( y \) lt.eq norm(x - b) < e + delta$. Send both margins to zero and apply Lemma 12 and Theorem 10.

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L633")[Averaging]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L644")[Consistency]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L675")[Bound]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L711")[Equivalence]]
]

#pagebreak()

#sheet(12.63pt,10.78pt,17.44pt)[
= 25　Two readings in infinite space
#statement[#strong[Theorem 14.] Start at one preparation and consider three protocols for storing the reference and performing the first and second surveys. At each cutoff each consists of finitely many layers satisfying (5) and (7). Require exterior averaging and local consistency. For every initial region $j$ also require $k \, N$ such that]

#numberedeq("58")[$ n gt.eq N \, med y in L_j \, med z in B_k quad arrow.r.double quad \[ y \, P_n z \] = 0 . $]

The three cutoffs, depths and radii may differ. Under the geometric, preparation and measurement conditions of Theorem 5 a single positive reference then gives

#numberedeq("59")[$ i & = I_t = I_u = I \( p \, q \) > 0 \,\ hat(E)_t & = E_kappa \( t \) \, #h(2em) hat(E)_u = E_kappa \( u \) . $]

#strong[Proof.] Theorem 2 gives two-way transport at each cutoff. Consistency supplies convergence for (42). Equation (58) makes the response in (54) vanish. Apply Theorem 13 to transport the reference and all scores separately. Recover both geometric means by (23), then integrate using volume coverage.

Fixed lengths in every direction give (27). For changing lengths one can use (29) or (37) under the corresponding geometry and source equations. We first take an algebraic limit and then integrate each reading. We never interchange a limit and a spatial integral. No integrable bound for an infinite space follows.

One may weaken (58) to the accuracy-dependent condition (54) at zero by applying Theorem 13 and Section 9 in turn. The linked two-survey proof starts directly from (58).

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L767")[Identification]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L782")[Two surveys]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L539")[Finite resolution]]
]

#pagebreak()

#sheet(12.58pt,10.56pt,17.13pt)[
= 26　A chain of nearest-neighbor swaps
In the one-particle space $ell^2 \( bb(N) \)$ of a half-chain write $e_j$ for the site basis and $E_(i j) = \| e_i chevron.r chevron.l e_j \|$ for matrix units. Take the norm closure $A$ of the star algebra generated by these units and the identity. It contains the matrix operations on every finite interval. All limits below are tested in this algebra.

#strong[One step.] Set

#numberedeq("60")[$ v_j = e_j - e_(j + 1) \, #h(2em) B_j = 1 - \| v_j chevron.r chevron.l v_j \| . $]

Since $norm(v_j)^2 = 2$, we have $B_j^(*) = B_j$ and $B_j^2 = 1$. This swaps two neighbors and fixes every other site. With $B = B_j$ in (30) the pulse from zero to $pi \/ 2$ acts by $X mapsto B_j X B_j$. Every step passes the short tests.

#strong[Cutoff.] Perform $n$ swaps. In pullback order,

#numberedeq("61")[$ U_n = B_0 B_1 dots.h.c B_(n - 1) \, #h(2em) P_n X = U_n X U_n^(*) . $]

Successive neighbor exchanges give

#numberedeq("62")[$ U_n e_i = cases(delim: "{", e_(i + 1) \, & i < n \,, e_0 \, & i = n \,, e_i \, & i > n .) $]

Each cutoff is unitary. At observation the preparation vectors have been acted on by $U_n^(*)$. A swap travels one cell, but total depth grows with the cutoff. The depth bound in Section 22 fails.

After three swaps, for example, the amplitude at zero appears at site three and that at site one returns to zero. A score spanning those two sites can still detect their relative phase.

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L999")[Pulse]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L1010")[Composition]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L1028")[Shift]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L1288")[Last site]]
]

#pagebreak()

#sheet(12.73pt,11.25pt,18.12pt)[
= 27　A phase retained at every cutoff
#statement[#strong[Theorem 15.] The pullbacks in Section 26 converge in norm on every fixed probe. One pair of orthogonal pure states has maximal gain sum at every finite cutoff and zero sum in the limit.]

#strong[Proof.] A matrix unit has constant pullback once the cutoff passes both indices. Finite algebraic operations preserve stabilization. Density and (42) give

#numberedeq("63")[$ P E_(i j) = E_(i + 1 \, j + 1) \, quad P 1 = 1 \, quad \[ P X \, E_00 \] = 0 quad \( X in A \) . $]

The last identity holds on generators and extends by closedness. Prepare opposite relative phases,

#numberedeq("64")[$ u = \( e_0 + e_1 \) \/ sqrt(2) \, #h(2em) w = \( e_1 - e_0 \) \/ sqrt(2) . $]

These are eigenvectors of $B_0$ with eigenvalues plus and minus one. That score predicts the label without error. Equation (2) gives initial gain $1 \/ 2$. At each cutoff one can transport the score to the terminal face.

Yet $w = \( 1 - 2 E_00 \) u$, and all readings in (63) commute with this reflection. The two states agree on the range. Optimizing in (2) and using (4) gives, for every apparatus cost,

#numberedeq("65")[$ I_n = S_n + O_n = 1 / 2 \, #h(2em) I_oo = S_oo + O_oo = 0 . $]

Subscripts denote cutoffs. Taking a limit on fixed scores and optimizing before taking a limit give different answers.

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L1140")[Commutation]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L1202")[Agreement]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L1229")[Initial gain]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L1279")[Example]]
]

#pagebreak()

#sheet(12.6pt,10.66pt,17.27pt)[
= 28　Saturating the distant response bound
Take the phase flip $Z_j = 1 - 2 E_(j j)$ as control. Its norm is one. An operation at site $n$ becomes invisible to every fixed probe, yet at cutoff $n$ it returns exactly to the origin,

#numberedeq("66")[$ lim_n norm(\[ X \, Z_n \]) = 0 \, #h(2em) P_n Z_n = Z_0 . $]

The first identity follows from the second and (63), or from eventual commutation with each local matrix. For any sequence $z_n$ of contractions satisfying the first identity,

#numberedeq("67")[$ limsup_n norm(\[ y \, P_n z_n \]) lt.eq 2 Delta \( y \) . $]

Indeed subtract and add $P_n x$. Before the limit the norm is at most $2 norm(y - P_n x) + norm(\[ x \, z_n \])$. Take the upper limit at fixed $x$, then the infimum over probes.

On this chain set $y = B_0$. The commutator of two unitaries has norm at most two. Acting on $e_0$ gives $- 2 e_1$, so

#numberedeq("68")[$ norm(\[ B_0 \, P_n Z_n \]) = 2 \, #h(2em) Delta \( B_0 \) = 1 . $]

The zero probe gives the upper bound on the gap. The first equality and (67) give the lower bound. The factor two in (47) is also sharp.

Each pulse takes time $pi \/ 2$. Duration grows with cutoff. This cannot refute a finite-time theorem with a common propagation bound.

With distance measured in cells, (66) also tells us how to seek a falsifying test. Track the outermost phase flip and test its commutation with the fixed initial swap.

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L829")[General bound]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L1315")[Sequence]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L1341")[Saturation]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L1253")[Gap]]
]

#pagebreak()

#sheet(12.82pt,11.63pt,18.66pt)[
= 29　Apparatus stress across the limit
Connect the phase experiment to the round calibration in Section 13. Compare source data only at preparation and observation. Take spectral curve $g \( a \) = a$, radius $a > 0$ and $8 pi G = ℏ = 1$. At each readout use

#numberedeq("69")[$ Z = Z_0 \, #h(2em) T = \( 3 thin 1 + Z \) \/ a^2 \, #h(2em) W = - T \/ 3 . $]

Both preparations give probability one half at sites zero and one. At the identity cutoff $P_0 Z = Z_0$. For $n > 0$ we have $P_n Z = Z_1$ and $P Z = Z_1$. Thus at every cutoff and in the limit both states give $chevron.l Z chevron.r = 0$.

#statement[#strong[Proposition 16.] Since $Z^2 = 1$, all these events have]

#numberedeq("70")[$ rho = chevron.l T chevron.r & = 3 \/ a^2 \, #h(2em) "Var" T = 1 \/ a^4 \,\ chevron.l W chevron.r & = - 1 \/ a^2 \, #h(2em) 2 pi^2 a^3 rho = 6 pi^2 a . $]

The means meet the density and pressure conditions of a rigid round space, with strictly positive fluctuations. Both sides of (65) have the same gravitational source readings. The old reference permits decoding on one side. On the other the denominator vanishes.

#strong[Scope.] The chain indexes accessible sites. No embedding in a round space or stress history for clock and swap drives has been supplied. Equation (70) establishes endpoint moment compatibility only. Section 14 gives a comparison along a spacetime solution.

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L866")[Moments]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L1385")[Limit]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L1404")[Cutoffs]　#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L1413")[Calibration]]
]

#pagebreak()

#sheet(12.82pt,11.65pt,18.69pt)[
= 30　Fixed region or moving detector?
#graphic("chain.svg")[Figure C2　In A the green band covers five sites. The arc joins the two components. In B the axes give swaps and sites in reach. Numbers hold five sites fixed. Rings follow the record.]

For $n gt.eq 1$ the terminal vectors are balanced superpositions at zero and $n$ with opposite relative signs. Allow any matrix score on the first $k$ sites and one scalar on the rest, without cross terms. With both endpoints inside, exchanging them distinguishes perfectly. Otherwise every allowed expectation agrees. Thus

#numberedeq("71")[$ I_k \( n \) = 1 / 2 thin upright(bold(1))_(n < k) \, quad lim_k lim_n I_k \( n \) = 0 \, quad lim_n lim_k I_k \( n \) = 1 / 2 . $]

In the #link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/chain.html")[offline experiment] fix five sites, compare four and five swaps, then follow the record. With local $X = 3 thin 1 \/ a^2$ and $alpha = R = 0$, (21) gives

#numberedeq("72")[$ D = #scale(x: 120%, y: 120%)[\[] \( 3 + 3 ell \)^2 + ell^2 #scale(x: 120%, y: 120%)[\]] \/ a^4 . $]

Varying the coupling redistributes the gains still accessible. It cannot recover the phase outside the region. The round total follows independently from (70).

#link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/check_limit.py")[Matrix check]　#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/chain_plot.py")[Figure source]　#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/check_chain.mjs")[Page tests]
]

#pagebreak()

#sheet(12.86pt,11.81pt,18.92pt)[
= 31　Verifying the spatial limit
#strong[Formal proofs.] The #link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean")[spatial source] adds 126 named theorems. Compile both parts and check every axiom report, then replay from upstream dependencies. This checks 15,874 declarations in 759 project modules, including 11,119 theorem constants. These totals include Section 17. The axiom closure is unchanged.

The #link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/LIMIT.txt")[record] checks 461 paths from 18 roots and 250 exclusions. Exterior averaging has no dependence on total mass. The survey uses local instruments, spatial transport and independent calibration. Six controls detect an extra axiom, a wrong module, a cut path and three forbidden dependencies.

#strong[Independent calculations.] The #link("https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/check_limit.py")[exact test] checks 55,317 scalar residuals in nine groups for one through nine swaps, including restricted scores in (71), exterior averaging and source moments. Lean separately proves the full algebra limit and (65). The page test makes 462,000 numerical comparisons across 42,000 cases.

After the setup in Section 17 run in the verification directory

#commands[
```sh
python check_limit.py --lean
python chain_plot.py
node check_chain.mjs
python check_channel_editions.py --pdf
```
]

#strong[Conclusion.] No external exchange, recoverability as regions grow and integrability over space are distinct requirements. Local response and propagation bounds can support the second. The integral still depends on geometry, sources and calibration.

#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/paper.en.md")[Main paper]　#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/README.en.md")[Reproduction]　#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/chain.html")[Chain experiment]
]

#pagebreak()

#sheet(12.76pt,11.39pt,18.32pt)[
= 32　Can we derive a propagation bound?
Equation (58) requires an exactly zero response beyond some radius. A measured response might instead be small and nonzero at every distance. We derive a spatial estimate from local coupling and finite time. Each site in the joint algebra may have infinitely many degrees of freedom.

#strong[Local pulses.] Number the interfaces between adjacent regions by nonnegative integers. At layer $i$ and interface $n$ a self-adjoint involution $B_(i n)$ generates a pulse of angle $theta_(i n)$. An idle interface may use the identity and zero angle. Require

#numberedeq("73")[$ \[ B_(i n) \, B_(i m) \] & = 0 quad \( m < n \) \,\ \[ B_(i n) \, B_(l m) \] & = 0 quad \( m + 1 < n \) . $]

Active operations in a layer can run together. Adjacent interfaces in different layers may fail to commute. A probe $x$ has radius $j$ if for all layers and $n gt.eq j$ it satisfies $\[ x \, B_(i n) \] = 0$. Assume the probes of some finite radius form a norm-dense set.

A schedule $w$ is a finite ordered list. Repetitions cost time again. For rate bound $J gt.eq 0$ and layer durations $h_i gt.eq 0$, every temporal refinement between the same events satisfies

#numberedeq("74")[$ 0 lt.eq theta_(i n) lt.eq J h_i \, #h(2em) sum_(i in w) h_i lt.eq T . $]

This specifies local angles. No speed of propagation, history law, gain sum or energy has been specified. Proper distance per cell requires separate rulers.

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L521")[Local conditions]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L667")[Schedule]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L541")[Time]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L545")[Refinement]]
]

#pagebreak()

#sheet(12.86pt,11.81pt,18.92pt)[
= 33　What can one layer change?
Apply (30) to one step at one interface. Suppress the layer and site indices and write

#numberedeq("75")[$ U = cos theta thin 1 + upright(i) sin theta thin B \, #h(2em) E \( x \) = U^(*) x U . $]

Each pulse satisfies (7). Theorem 2 yields an invertible isometric joint readout. This test applies to one control interval. Invertibility after removing the spatial cutoff remains to be proved.

#statement[#strong[Lemma 17.] For any probe,]

#numberedeq("76")[$ E \( x \) - x & = upright(i) sin theta thin U^(*) \( x B - B x \) \,\ norm(E \( x \) - x) & lt.eq 2 theta norm(x) lt.eq b_i norm(x) \, #h(2em) b_i = 2 J h_i . $]

Use $U^(*) U = 1$ and $\| sin theta \| lt.eq theta$. A probe commuting with $B$ stays fixed.

Write $A_(i \, n)$ for the layer restricted to the first $n$ interfaces and $E_(i \, n)$ for the next operation. Equation (73) gives

#numberedeq("77")[$ A_(i \, n + 1) = A_(i \, n) E_(i \, n) = E_(i \, n) A_(i \, n) . $]

For $m < n$ we also have $E_(i \, n) A_(l \, m) = A_(l \, m) E_(i \, n)$. The largest index among the first $m$ interfaces is $m - 1$, at least two below the new interface. Charging $b_i$ for the layer avoids adding strengths at all the independent interfaces in that layer.

Only the local involution and angle bound enter the displacement estimate. Many interfaces can act at once. A bound on the norm of an entire layer generator uniform in the spatial cutoff is unnecessary.

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L509")[Pulse]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L483")[Strength]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L571")[Edges]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L598")[Total]]
]

#pagebreak()

#sheet(12.86pt,11.81pt,18.92pt)[
= 34　Error between neighboring cutoffs
Let $P_(w \, n)$ be the pullback for list $w$ on the first $n$ interfaces. Prepending layer $i$ gives $P_(i w \, n) = A_(i \, n) P_(w \, n)$. Fix a probe of radius $j$ and call it $x$. Define

#numberedeq("78")[$ d_n \( w \) = norm(P_(w \, n + 1) x - P_(w \, n) x) . $]

#statement[#strong[Lemma 18.] For $n + 1 gt.eq j$,]

#numberedeq("79")[$ d_(n + 1) \( i w \) lt.eq d_(n + 1) \( w \) + b_i d_n \( w \) . $]

#strong[Proof.] Insert $A_(i \, n + 2) P_(w \, n + 1) x$. By isometry the first error equals the previous increment. By (77) the second is $norm(E \( y \) - y)$, where $E = E_(i \, n + 1)$ and $y = P_(w \, n + 1) x$.

Take $z = P_(w \, n) x$. The new interface commutes with every layer of this shorter evolution and fixes $x$. Thus $E z = z$. Apply (76) to the difference,

#numberedeq("80")[$ norm(E \( y \) - y) = norm(E \( y - z \) - \( y - z \)) lt.eq b_i norm(y - z) . $]

#strong[Reverse order.] By isometry the inverse operation has the same displacement norm. Commutation survives inversion. The same recurrence applies after reversing the list. The short-time tests have already furnished the inverse for each finite list. No symmetry under time reversal has been imposed.

Compare the locality mechanism in the #link("https://doi.org/10.1007/BF01645779")[Lieb--Robinson bound]. Here the quantity propagated is the difference in readout when one interface is added. The recurrence controls both readout and recovery because it works in either order.

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L119")[Interior]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L139")[Recurrence]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L54")[Inversion]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L98")[Reversal]]
]

#pagebreak()

#sheet(12.84pt,11.71pt,18.77pt)[
= 35　Spatial decay from interaction strength
Set $B \( w \) = sum_(i in w) b_i$. Equation (74) gives $B \( w \) lt.eq 2 J T$. Here $B \( w \)$ is dimensionless accumulated interaction strength.

#statement[#strong[Theorem 19 (Two-sided decay).] Take $0 < r < 1$ and a nonnegative integer $k$. For a probe of radius $j$ denoted by $x$, both forward and inverse increments obey]

#numberedeq("81")[$ d_(k + j) \( w \) lt.eq 2 norm(x) exp \( B \( w \) \/ r \) thin r^k . $]

#strong[Proof.] Induct on depth. The empty list has zero error. At the innermost radius the crude bound is $2 norm(x)$. Suppose (81) holds at all distances for the old list. By (79) the factor needed one cell farther out is controlled by

#numberedeq("82")[$ r^(k + 1) + b_i r^k = r^(k + 1) \( 1 + b_i \/ r \) lt.eq r^(k + 1) exp \( b_i \/ r \) . $]

Strengths add in the exponent. Reversal preserves their sum. This completes the induction. Summing (81) from the current radius to any larger cutoff gives a uniform remainder bound

#numberedeq("83")[$ cal(E)_k \( r \) = frac(2 norm(x) exp \( 2 J T \/ r \) thin r^k, 1 - r) . $]

It holds simultaneously for all finite lists under a time bound, with no common depth bound. It controls the error of a specified local probe. It gives no estimate on spatial stress density and cannot prove integrability of gravitational energy.

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L160")[Exponent]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L174")[Induction]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L196")[Both ways]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L737")[Sum]]
]

#pagebreak()

#sheet(12.85pt,11.77pt,18.86pt)[
= 36　Connecting two limits
Take schedules $w_l$ with increasing temporal resolution. At each fixed finite cutoff $n$, require that for every $epsilon.alt > 0$ some $N$ works for all $a \, b gt.eq N$ and probes,

#numberedeq("84")[$ norm(P_(w_a \, n) x - P_(w_b \, n) x) lt.eq epsilon.alt norm(x) . $]

This tests time discretization in operator norm on a finite region. The threshold may depend on that region. In Section 41 only finitely many pulses remain active at any fixed cutoff. The left side eventually vanishes.

#statement[#strong[Theorem 20.] Under (73), (74), local density and (84), time refinement gives a limit $P_n$ at each cutoff. Removing the spatial cutoff gives a star automorphism $P$. The two limits commute. Any pair of diverging index sequences gives the same result, also for the inverses.]

#strong[Proof.] For finite pullbacks $F \, G$,

#numberedeq("85")[$ norm(F^(- 1) x - G^(- 1) x) = norm(\( G - F \) G^(- 1) x) . $]

Thus (84) also holds in reverse. Equation (46) and completeness make each time limit bijective. Bound (81) passes to this limit. Summability makes both spatial sequences Cauchy on local probes. Extend to the full algebra by (42), then apply (46) again for surjectivity.

The time convergence test leads to spatial convergence because (83) is uniform in the refinement. We prove interchange next.

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L217")[Inverse]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L291")[Passage]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L324")[Onto]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L342")[Both tails]]
]

#pagebreak()

#sheet(12.86pt,11.81pt,18.92pt)[
= 37　Joint refinement and prediction error
For a probe of radius $j$ denoted by $x$, choose $m = k + j$ so that (83) is below one third of the desired tolerance. For every $n gt.eq m$,

#numberedeq("86")[$ norm(P_(w_l \, n) x - P x) & lt.eq 2 cal(E)_k \( r \)\  & quad + norm(P_(w_l \, m) x - P_m x) . $]

The last term tends to zero at fixed radius. Extend by density. If space is taken first, each finite schedule eventually stabilizes on local inputs. Starting from zero increments, (79) propagates at most one cell per layer. Thus each spatial limit exists. Send the cutoff in (86) to infinity for the same answer. Equation (85) also works with a fixed limiting inverse probe.

#strong[Corollary 21 (Finite probes).] Write the gain of a single score as $f \( x \) = L \( x \) - C \( x \) \/ 2$. For self-adjoint $x$ implement $v = P_(k + j)^(- 1) x$ at the terminal face. Then

#numberedeq("87")[$ norm(P v - x) & lt.eq cal(E)_k \( r \) \,\ \| f \( P v \) - f \( x \) \| & lt.eq \( 1 + norm(x) \) cal(E)_k \( r \) . $]

The first line follows by the inverse tail and isometry. The scores have equal norms. Expand the square difference into two products. Its norm is at most $2 norm(x)$ times the score difference. Bound each absolute expectation by the norm and use (1). No global optimizer is needed.

For $norm(x) = 1$ an absolute gain tolerance of $0.01$ requires accounting for the second factor in (87). A norm error below $0.005$ certified by (83) suffices.

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L785")[Joint limit]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L867")[Interchange]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L997")[Gain]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L1011")[Error]]
]

#pagebreak()

#sheet(12.8pt,11.53pt,18.52pt)[
= 38　Gravity with nonzero distant response
#statement[#strong[Theorem 22.] For reference storage and for each of two surveys use separate protocols satisfying Theorem 20. Resolutions, rates and durations may differ. Use the same distinguishable preparations, all self-adjoint scores, one history state and the calibration and measurement conditions of Section 9. Historical expectations are then identified and]

#numberedeq("88")[$ S_s + O_s & = S_t + O_t = S_u + O_u > 0 \,\ hat(E)_t & = E_kappa \( t \) \, #h(2em) hat(E)_u = E_kappa \( u \) . $]

#strong[Proof.] Theorem 20 gives surjectivity for each protocol. All scores with their squares are realizable. Theorem 10 gives the first line. Known earlier readings pull back to preparation, so terminal expectations determine them. Normalize (23) by the first line and integrate by volume coverage. This uses no exterior averaging, strict causal radius or time-translation symmetry.

When all directional length operators are constant on the open interval, volume and intrinsic curvature stay fixed and rates vanish. The readings coincide. In changing geometry use (29) for a flat three-torus or (37) for the sourced round model under (35) and (36).

#strong[Scope.] A dimensionless constant cannot select the unit of energy. The calibration supplies units and geometric dependence. Bound (83) controls local recovery errors. It places no bound on the number of disjoint positive contributions. Section 16 still applies.

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L650")[Preparations]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L367")[Earlier readings]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L686")[Full proof]]
]

#pagebreak()

#sheet(12.72pt,11.19pt,18.03pt)[
= 39　The cost of a complete exchange
#statement[#strong[Proposition 23.] Suppose the origin phase $Z_0$ of (66) has radius $j$. At neighboring cutoffs $n = k + j$ and $n + 1$, suppose the protocol pulls back the terminal phases $Z_n$ and $Z_(n + 1)$ exactly to $Z_0$. A common bound $B$ on accumulated strength must satisfy]

#numberedeq("89")[$ B gt.eq k \/ upright(e) . $]

#strong[Proof.] The two reflections have unit norm. They act oppositely at site $n$, so their distance is two. Apply (81) in reverse with $r = exp \( - 1 \)$ to obtain

#numberedeq("90")[$ 2 lt.eq 2 exp \( upright(e) B - k \) . $]

This proves the claim. With $B = 2 J T$ from (74), the time required at fixed rate grows at least linearly in distance. No optimal constant is claimed.

#strong[Allowing error.] Even without a prescribed radius for the origin phase, every protocol of Theorem 20 has, for each $epsilon.alt < 1$, arbitrarily large $n$ with

#numberedeq("91")[$ norm(P_n Z_n - Z_0) > epsilon.alt . $]

Otherwise isometry eventually bounds the distance between $P_n^(- 1) Z_0$ and $Z_n$ by $epsilon.alt$. The inverse probes are Cauchy while two distinct site reflections always have distance two. This contradicts the triangle inequality.

The failure in Section 27 cannot be reproduced at fixed duration and rate under these pulse hypotheses. This argument supplies no bound for gravity outside them.

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L1069")[Phase distance]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L1089")[Strength]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L1104")[Robust bound]]
]

#pagebreak()

#sheet(12.86pt,11.81pt,18.92pt)[
= 40　Two optima in a finite region
Return to Section 30. For any number of swaps $n > 0$ allow self-adjoint terminal scores that act as the same real scalar at every site numbered at least $k$, without mixing the two regions. Call the set $M_k$. It is closed under real scaling.

#statement[#strong[Theorem 24.] For every $D gt.eq 0$ both optima are attained and]

#numberedeq("92")[$ max_(z in M_k) F \( z \, z \) & = I_k \( n \) \/ \( 1 + D \) \,\ max_(z in M_k) F \( D z \, - z \) & = D I_k \( n \) \/ \( 1 + D \) . $]

#strong[Proof.] If $n gt.eq k$, all scores commute with $Z_n$. Their pullbacks commute with $Z_0$. The states agree, so zero is optimal. If $n < k$, use $P_n^(- 1) B_0$. It acts as identity outside and distinguishes both labels perfectly inside. Nonnegative square loss precludes improvement. This proves the first equality of (71) at every cutoff.

Writing $f$ for the gain of one score, expand (3) to get

#numberedeq("93")[$ f \( \( 1 + D \) z \) = \( 1 + D \) F \( z \, z \) \, quad F \( D z \, - z \) = D F \( z \, z \) . $]

Divide the optimizer by $1 + D$ for (92). At $D = 0$ the second term vanishes identically. A fixed region eventually loses all gain. Taking $k = n + 1$ retains it throughout. This explains the two orders of limits by explicit scores.

Thus even exact optimum values at a given cutoff require specifying how the measured region changes with the experiment. An observer using a fixed window and one following the record can reach different conclusions from the same evolution.

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L1187")[Regional optimum]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L1206")[Both gains]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L1225")[Limits]]
]

#pagebreak()

#sheet(12.6pt,10.66pt,17.27pt)[
= 41　Two pulse schedules for one device
Keep the half-chain, swap generators (60), preparations, source observables and readout algebra. The first schedule uses full exchanges. In the second only one interface is active at a time, in increasing order, with

#numberedeq("94")[$ theta_i = h_i = 2^(- \( i + 1 \)) \, #h(2em) J = 1 \, quad sum_(i = 0)^(m - 1) h_i = 1 - 2^(- m) . $]

#statement[#strong[Theorem 25.] The second schedule satisfies Theorem 20 and identifies histories after infinitely many layers. For the pair (64) at any cost,]

#numberedeq("95")[$ I_(upright(f u l l)) = 0 \, #h(2em) I_(upright(p a r t i a l)) = 1 / 2 \, #h(2em) rho = 3 \/ a^2 \, quad "Var" T = 1 \/ a^4 $]

where the last two readings coincide for both limits. Mean pressure agrees with (70).

#strong[Proof.] Nonadjacent swaps commute. Finite matrices and scalars commute with sufficiently distant interfaces and generate a dense subalgebra. At fixed cutoff all later layers are inactive. This gives (84). Theorem 20 and (65) give the two different gains.

The first pulse changes only the global phase of each preparation. Every subsequent generator commutes with the origin reflection. Its expectation remains zero throughout partial pulses and at the limit. Apply (69) for equal moments. Those three source readings alone cannot distinguish the two kinds of history transport.

This remains the calibration comparison of Section 29. The schedules supply no full stress history of controller and clock.

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L1355")[Time]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L1303")[Refinement]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L1386")[Identification]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L1510")[Gains and source]]
]

#pagebreak()

#sheet(12.86pt,11.81pt,18.92pt)[
= 42　A weak response at every distance
#statement[#strong[Theorem 26.] For the limiting pullback $P$ of (94), the origin projection and distant reflections satisfy]

#numberedeq("96")[$ R_k = norm(\[ E_00 \, P Z_k \]) > 0 quad \( k gt.eq 1 \) \, #h(2em) lim_(k arrow.r oo) R_k = 0 . $]

#strong[Proof.] Write the amplitude $a_(m j) = chevron.l e_m \, V_m e_j chevron.r$ with $V_m = U_(m - 1) dots.h.c U_0$ and pulses (75). Put $c_m = cos theta_m$, $s_m = upright(i) sin theta_m$. From site zero or one the next unreached site has zero amplitude, hence

#numberedeq("97")[$ a_10 = s_0 \, #h(2em) a_11 = c_0 \, #h(2em) a_(m + 1 \, j) = s_m a_(m j) quad \( m gt.eq 1 \, med j = 0 \, 1 \) . $]

Pulse $k$ leaves a fraction of the amplitude at site $k$ with factor $c_k$. Later pulses leave this projection unchanged. Thus

#numberedeq("98")[$ chevron.l e_0 \, \( P E_(k k) \) e_1 chevron.r = overline(c_k a_(k 0)) thin c_k a_(k 1) eq.not 0 . $]

Commutation with the origin projection would make this entry zero. Since $Z_k = 1 - 2 E_(k k)$, the response is positive. By isometry it also equals $norm(\[ P^(- 1) E_00 \, Z_k \])$. The inverse probe is fixed, so (66) gives decay.

A strict causal radius is therefore unnecessary for conservation. Distance here counts cells on a chain. Interpreting it as spacelike distance in a general spacetime would require additional geometry.

The witness needs only the entry involving sites zero, one and $k$. Decay in (96) concerns the norm of the entire commutator. Decay of one entry alone would not establish it.

#block(above:15pt,below:0pt,width:100%)[#set text(font:sans,size:10pt,fill:gray)
#strong[Lean]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L1603")[Amplitude]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L1680")[Nonzero]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L1719")[Decay]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L1728")[Conservation]]
]

#pagebreak()

#sheet(12.86pt,11.81pt,18.92pt)[
= 43　Choosing a finite measurement range
#graphic("propagation.svg")[Figure C3　Both vertical scales are base-ten logarithms. Solid and open markers in A show bounds (83). The dashed level is one percent. B shows the nonzero absolute matrix entry in (99).]

#strong[Error guarantee.] Take $norm(x) = J = T = 1$. To keep the norm error in the recovered score below $0.01$, choose $r = 1 \/ 2$ in (83). Fifteen extra cells suffice. With $r = 1 \/ 4$, ten suffice. These are sufficient radii certified by the respective bounds. Varying the estimate leaves the device unchanged.

#strong[Distant response.] Use the pulses (94). The commutator entry between sites zero and one bounds the norm from below. Equations (97) and (98) give

#numberedeq("99")[$ R_k gt.eq L_k = sin \( 1 \) cos^2 theta_k product_(m = 1)^(k - 1) sin^2 theta_m quad \( k gt.eq 1 \) . $]

For example $L_1 approx 0.790$ while $L_12 approx 3.58 times 10^(- 47)$. Failure to resolve such a weak signal does not imply exact commutation.

The plotted lower bound rules out strict localization. Estimating the full response would also require control of the other entries.

#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/propagation.html")[Interactive test]　#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/propagation_plot.py")[Plot source]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/check_propagation.py")[Independent checks]
]

#pagebreak()

#sheet(12.86pt,11.81pt,18.92pt)[
= 44　Checking the proof from pulses to readings
#strong[Formal proof.] The #link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean")[propagation file] has 134 named theorems. The three supplement files have 377 together. Compile and check axioms in import order. Starting with upstream dependencies only, replay the main library and all three files. The 760 project modules contain 16,340 declarations including 11,432 theorem constants. These totals include Sections 17 and 31. Only propositional extensionality, classical choice and quotient soundness occur in the axiom closure.

The #link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/PROPAGATION.txt")[log] checks both earlier dependency graphs again. The new audit traces 639 paths from 21 roots and checks 484 exclusions in 23 groups. For example, the derivation of decay from local strength must not invoke gravitational totals or history recovery. Eleven controls detect an extra axiom, a wrong module, three broken paths and six forbidden dependencies.

#strong[Independent calculations.] The #link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/check_propagation.py")[checker] tests 14,650 exact residuals in 20 groups and makes 191 numerical comparisons at 95 decimal digits. The #link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/check_propagation.mjs")[web tests] cover 133,149 parameter settings and 16 distant matrix entries with 532,628 numerical comparisons. These catch formula and implementation errors. The proofs establish the limits.

After the setup in Section 17, run in the verification directory

#commands[
```sh
python check_propagation.py --lean
python propagation_plot.py
node check_propagation.mjs
python check_channel_editions.py --pdf
```
]

#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/README.en.md")[Instructions]　#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/propagation.html")[Experiment]　#link("https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L686")[Proof for two surveys]
]

#pagebreak()

#sheet(12.62pt,10.74pt,17.38pt)[
= 45　Experiments that separate the claims
#strong[Change the observation range.] Choose two preparations distinguishable by the full scores. Keep the source mean and variance fixed and run the two schedules of Section 41. The gains sum to $1 \/ 2$ at every finite cutoff. In the limit complete swaps give zero. Successively halved angles retain $1 \/ 2$. Report the range, duration and accessible scores together. Source moments alone cannot decide history recovery.

#strong[Test the stored reference.] Optimize both gains independently at each event. Decode the same four current readings with the old and current references. If the two estimates of the geometry differ, (23) quantifies a normalization failure. When the measured mean vanishes the comparison is blind. Use a probe of known unit mean. Attributing a discrepancy to information transfer requires control of both readouts and preparations.

#strong[Test the energy calibration.] The same sum admits different $kappa$. For $v_B > 0$, (29) gives distinct predictions to compare with independent calorimetry. On a round space (37) relates geometry to the device levels. A static solution gives $6 pi^2 a$. During evolution the ratio is $g \( a_t \) \/ g \( a_s \)$. Counting the source again would double count.

Conservation supplies a common reference across events. Absence of external exchange alone leaves room for branching, hidden records and transport to infinity. With the stated calibration a rigid geometry fixes the reading. A flat torus gives zero and an infinite cylinder gives a divergent integral. A unique, finite, strictly positive energy for every isolated system does not follow from this reference.

#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/paper.en.md")[Main paper]　#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/channel.html")[Dephasing]　#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/chain.html")[Swaps]　#link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/propagation.html")[Propagation]
]
