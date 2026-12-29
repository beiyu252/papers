// Short-time tests, version 5.3. Typst 0.15.2 and channel.svg.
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
  else {if zh [适用范围与复现] else [Scope and verification]}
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

Sections G.1--G.64 of the #link("https://github.com/beiyu252/papers/blob/main/symmetry-order/paper.en.md")[main paper] give the field equations, counterexamples and calibration. This supplement develops the multichannel extension and its independent Lean audit.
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
= 17　Reproduction and scope
#strong[Proofs.] We use Lean 4.24.0 and the Mathlib revision locked by the main paper. The #link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean")[source] contains 117 named theorems. After individual axiom reports, a #link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ChannelAudit.lean")[replay program] reads the supplement and all imported local modules as data. Starting from upstream dependencies only, it checks 15,532 declarations in 758 modules, including 10,890 theorem constants. These totals include the main library. Adding the two counts would double count it.

The axiom closure consists of propositional extensionality, classical choice and quotient soundness. Counts include generated declarations. All named theorems are covered by 22 proof roots, 401 checked paths and 69 exclusions. Four controls catch an unexpected axiom, a missing report, a cut path and a spurious dependence of gain conservation on total mass.

#strong[Independent computations.] The #link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/check_channel.py")[checker] also computes 235 exact scalar residuals in seven SymPy groups, including optimized scores, correlated readouts, the pressure equation and both reference errors. The #link("https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/CHANNEL.txt")[run log] lists the formal theorems, axiom reports and paths.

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
