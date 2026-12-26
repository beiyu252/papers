// Standalone manuscript for Typst 0.15.2 with the nineteen local SVG figures.
// Lean declaration links target proof revision e9792573447c.
#let zh = false
#set document(title: "Symmetry–order conservation, gravitational mass and spatial scale", keywords: ("symmetry–order conservation","quantum channels","predictive gain","gravitational energy","scaling laws","shear","spatial rates","quasi-local mass","Lean"), date: none)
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
  else if n <= 151 {if zh [结论] else [Conclusions]}
  else if n <= 170 {if zh [附录与复验] else [Appendices]}
  else if n <= 182 {if zh [测量与系统尺寸] else [Measurement and size]}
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
    #if zh [预印本　·　第 4.1 版　·　2026 年 12 月 27 日] else [Preprint　·　Version 4.1　·　27 December 2026]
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
#let guide() = block(width:100%, above:21pt)[
  #set par(justify:false,leading:5pt)
  #set text(font:sans,size:9.1pt,fill:gray)
  #line(length:100%,stroke:0.52pt+linecol)
  #v(4pt)
  #link(<rates>)[#if zh [速率读数] else [Rates]　65]
  #h(1fr)
  #link(<static>)[#if zh [静态守恒] else [Conservation]　83]
  #h(1fr)
  #link(<identify>)[#if zh [可辨识性] else [History states]　103]
  #h(1fr)
  #link(<scalinglaw>)[#if zh [伸缩律] else [Scaling]　111]
  #h(1fr)
  #link(<tworate>)[#if zh [双速率] else [Two rates]　125]
  #h(1fr)
  #link(<proofs>)[#if zh [证明] else [Proofs]　153]
]

#let leanfrag(t, tight:false) = block(width:100%,above:11pt,below:12pt,breakable:false,fill:rgb("#f1f5f6"),
    stroke:(left:1pt+linecol),inset:(x:9pt,y:9pt))[
  #set par(leading:if tight {5.55pt} else {4.9pt},justify:false)
  #show raw: set text(font:("Consolas","DejaVu Sans Mono","New Computer Modern Math","Cambria Math"),
    size:if tight {8.55pt} else {9.18pt},fill:deep,ligatures:false)
  #t]

// Symmetry–order conservation, gravitational mass and spatial scale
#sheet(12.8pt,8.55pt,15pt)[
#head[Symmetry--order conservation, gravitational mass and spatial scale]
#deck[Spatial rates, two rods and energy including gravity]

#version[Preprint · Version 4.1 · 27 December 2026 · Not peer reviewed]

== Abstract
Can one quantity measure symmetry and order? We use reductions in mean squared prediction loss relative to a zero predictor. A rod's normal rate of strain selects a reflection. One experiment optimizes invariant readings. Another finds the signal predictable after a template is removed.

Write $x = R thin n \( log ell \)$ for the dimensionless rate and $I$ for the total gain of a two-arm experiment. On the full state space of a unital $C^(*)$ algebra a slice preserves this gain for all pairs relative to the full history exactly when it distinguishes distinct history states. The two parts are

#identity[$ S_x = frac(I, 1 + x^2) \, #h(2em) O_x = frac(x^2 I, 1 + x^2) . $]

The criterion applies to quantum or classical readings in a common history algebra. Conservation transports a reference. Flat patches, separate mixing and weak-field orbits independently calibrate local mass. Take its total variation over specified nested surfaces. Fixed lengths in all directions and fixed associated observables imply conservation of this total. The argument assumes neither time-translation symmetry nor energy conservation.

Uniform rescaling gives $E_(*) = a H \( dot(a)^2 \)$ for a function fixed by the reference surfaces. A closed round universe gives $E = a \( 1 + dot(a)^2 \) \/ G$. In another closed solution shear yields an exact gap at equal metric and volume history. At round visits of a specified shape family, two preset rods recover the optimized total. Every single fixed rod has a positive worst-case error.

Lean proofs and an independent coordinate calculation identify the roles of slice access, apparatus and aggregation. Isolation alone does not supply these conditions or select a universal absolute energy.

#strong[Keywords]　symmetry--order conservation, rates, quantum measurement, quasilocal mass, formal proof

#guide()
]

#pagebreak()

// 1　Questions and context
#sheet(12.5pt,8.85pt,15.3pt)[
= 1　Questions and context
Rotation averaging removes directional dependence. Phase averaging erases coherence while preserving diagonal entries. Do the retained and discarded components have complementary intensities? Can a few input states certify conservation for a whole physical process? For spatial curvature, how much can the scale dependence of those intensities tell us about gravitational energy?

== 1.1　Terminology and related work
“Symmetry” denotes the structure retained by averaging over a chosen group. “Order” measures departure from that symmetry. The term carries no implication of decreasing thermodynamic entropy. Changing the group generally alters both components, whereas their sum depends only on the original signal. Purity, group averaging and asymmetry measures have a substantial literature \[1--3\]. We use “symmetry--order conservation” for a dynamical assertion under stated conditions. The decomposition alone contains no time information.

The use of a few states to characterize a quantum gate has precedents. Reich, Gualdi and Koch studied target gates \[4\]. Goerz, Reich and Koch used three inputs in dissipative control \[5\]. Mayer and Knill bounded process fidelity from state fidelities \[6\], and Wallman et al. used purity to characterize the unitarity of noise \[7\]. We retain the design with a nondegenerate mixed state, a coherent state and the maximally mixed state. We compare a single scalar before and after the map on each input without specifying a target gate. The questions concern the admissible parameter range and error exponents. These tests do not identify the implementing unitary.

General relativity distinguishes quasi-local mass, boundary energy and global quantities on closed universes \[12--14\]. We compare structural information with the Misner--Sharp mass in spherical symmetry. The calculation uses neither a canonical Hamiltonian, a net gravitational flux nor scattering of distant light.

== 1.2　Scope and conventions
In the quantum part, completely positive trace-preserving maps include noisy processes to be tested. In the geometric part we use signature $\( - \, + \, + \, + \)$, set the speed of light to one and write $G$ for Newton\'s constant. In Part I, $c$ is the detector response parameter. A fixed space means that proper lengths in every spatial direction are fixed in common material coordinates. Local clock rates may vary with time.

An isolated whole includes the relevant matter and gravity, with no external drive or exchange of energy with an exterior. This includes a whole space without boundary. Finiteness of mass is deliberately left open.

Sections 22--32 define the parts by prediction. Sections 33--55 add rates, history tests and gravitational totals. Appendix D distinguishes probe length, body size and expansion.
]

#pagebreak()

// 2　Orthogonal decomposition
#sheet(12.05pt,5.6pt,10.2pt)[
= 2　Orthogonal decomposition
Let $cal(H)$ be a real or complex Hilbert space and let a compact group $cal(G)$ act by a strongly continuous orthogonal or unitary representation $V_g$. Using normalized Haar measure, put

$ P X = integral_(cal(G)) V_g X thin d g \, #h(2em) Q = I - P \, #h(2em) S \( X \) = norm(P X)^2 \, quad O \( X \) = norm(Q X)^2 . $

Left invariance gives $V_h P X = P X$, hence $P^2 = P$. Invariance under inversion and $V_g^dagger = V_(g^(- 1))$ give $P^dagger = P$. Thus $P$ projects onto the fixed vectors. For a finite group the integral is an arithmetic mean.

#statement[#strong[Theorem 1 (symmetry--order conservation).] The first identity holds for any orthogonal projection $P_t$ at each time. The second uses the group average above.]

#numberedeq("1")[$ S_t + O_t = norm(X_t)^2 \, #h(2em) O \( X \) = 1 / 2 integral_(cal(G)) norm(X - V_g X)^2 thin d g . $]

If $X_t = W_t X_0$ with $W_t$ a linear isometry, the sum is conserved exactly. Conversely, a linear map preserving this sum on every initial signal is an isometry. Neither statement requires $W_t$ to commute with $P$.

#strong[Proof.] Orthogonality follows from $chevron.l X \, P_t \( I - P_t \) X chevron.r = 0$. Expanding the squared distance and using $chevron.l X \, P X chevron.r = norm(P X)^2$ gives the second formula. Polarization gives the converse. The dynamical question is which maps satisfy the isometry condition. $square.stroked.tiny$

== 2.1　Exchange between the components
Along a differentiable trajectory with fixed $P$, $dot(S) = 2 "Re" chevron.l P X \, dot(X) chevron.r$. Isometric evolution gives $dot(O) = - dot(S)$. With a moving projection the sum identity remains valid and changes of the reference frame also enter the individual rates.

For a qubit use conjugation by ${ I \, Z }$ with $Z = "diag" \( 1 \, - 1 \)$. Take the density matrix of the pure state with amplitudes $\( cos theta \, sin theta \)$ and the Hilbert--Schmidt norm. Direct computation gives

$ S = 1 - 1 / 2 sin^2 \( 2 theta \) \, #h(2em) O = 1 / 2 sin^2 \( 2 theta \) . $

From $theta = 0$ to $pi \/ 4$, half the intensity moves from diagonal to off-diagonal entries. Conservation permits structural change.

#graphic("figures/split.svg")[Figure 1　Intensities under phase averaging. Each equals 1/2 at π/4. Their sum is 1 throughout.]
]

#pagebreak()

// 3　Quantum signals at different scales
#sheet(12.9pt,9.4pt,17pt)[
= 3　Quantum signals at different scales
Let $rho$ be a positive trace-class operator with $"Tr" rho = 1$. On the Hilbert--Schmidt space use $V_g X = U_g X U_g^dagger$. Spectral calculus gives

$ Y_c \( rho \) = rho \( I + c rho^2 \)^(- 1 \/ 2) \, #h(2em) f_c \( x \) = frac(x^2, 1 + c x^2) \, #h(2em) c gt.eq 0 . $

Set $S_c = norm(P Y_c)_2^2$ and $O_c = norm(\( I - P \) Y_c)_2^2$, where the subscript 2 denotes the Hilbert--Schmidt norm. For the eigenvalues $p_j$ of $rho$, Eq. (1) gives

#numberedeq("2")[$ F_c = S_c + O_c = sum_j f_c \( p_j \) lt.eq sum_j p_j^2 lt.eq 1 . $]

Any time-dependent unitary conjugation acts on $Y_c$ by the same conjugation. The total is therefore conserved at each $c$, with no requirement that the evolution form a time-translation group. At $c = 0$ we recover purity. In finite dimension, centering the signal $rho$ at $I \/ d$ changes this intensity to $"Tr" rho^2 - 1 \/ d$ and gives the same conservation test.

== 3.1　A single eigenvalue at several scales
For dimensionless sensitivity $sigma > 0$ set $c = sigma^4$ and $Phi \( v \) = v^2 \/ \( 1 + v^2 \)$. For one eigenvalue $p$, the response $y = Phi \( sigma^2 p \)$ obeys

#numberedeq("3")[$ y \( b sigma \) = frac(b^4 y \( sigma \), 1 + \( b^4 - 1 \) y \( sigma \)) \, #h(2em) frac(d y, d ln sigma) = 4 y \( 1 - y \) . $]

Consequently $D \( sigma \) = sigma^(- 3) sum_j y_j = sigma F_(sigma^4)$. For $m_n = sum_j y_j^n$ and $Delta m_n = m_(n + 1) - m_n$, termwise calculation yields

$ frac(d m_n, d ln sigma) = 4 n \( m_n - m_(n + 1) \) \, #h(2em) \( - 1 \)^k Delta^k m_n = sum_j y_j^n \( 1 - y_j \)^k gt.eq 0 . $

Here $n gt.eq 1$ and $k gt.eq 0$. On compact scale intervals each term and its first derivative are bounded by a constant times $p_j^2$. The nonlinear rule (3) applies to individual responses. Summation generally destroys that rule.

== 3.2　Integration over all scales
Nonnegativity permits interchanging summation and integration. For $p > 0$ substitute $u = sigma sqrt(p)$ to obtain

#numberedeq("4")[$ integral_0^oo D \( sigma \) thin frac(d sigma, sigma) = kappa thin "Tr" rho^(3 \/ 2) \, #h(2em) kappa = integral_0^oo frac(d u, 1 + u^4) = frac(pi, 2 sqrt(2)) . $]

The quantum integral is finite and at most $kappa$. The three-input test below uses only one chosen scale and requires no prior spectral reconstruction.
]

#pagebreak()

// 3.3　From a trace in one basis to the Haar average
#sheet(13.1pt,10.4pt,18.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 3.3　From a trace in one basis to the Haar average
]
The Lean proofs of Eqs. (2) and (4) start with a bounded positive operator $A$ on an arbitrary complex Hilbert space and a Hilbert basis $\( b_j \)_(j in J)$. The only normalization is $sum_j chevron.l b_j \, A b_j chevron.r = 1$. The index set $J$ may be uncountable. Sums are limits over finite subsets.

#strong[Compactness and spectrum.] Positivity gives

$ norm(A b_j)^2 lt.eq norm(A) chevron.l b_j \, A b_j chevron.r \, #h(2em) sum_j norm(A b_j)^2 lt.eq norm(A) . $

Keeping finitely many columns yields a finite-rank operator. The omitted operator norm is at most the square root of the sum of squared norms of the remaining columns. Thus $A$ is compact. Restrict the operator to the orthogonal complement of a maximal orthonormal family of eigenvectors. A nonzero restriction would supply a further eigenvector by compactness, a contradiction. We may therefore take a complete eigenbasis. Expansion of the diagonal and rearrangement of nonnegative sums give $sum_j p_j = 1$. Only the nonzero eigenvalues need to be enumerated by natural numbers. The kernel may be nonseparable.

#strong[Uniqueness of the operator.] For $c gt.eq 0$, assign the scalar $\( 1 + c p^2 \)^(- 1 \/ 2)$ to each eigenspace. This gives a positive solution $B$ of $B^2 \( I + c A^2 \) = I$. Any positive solution commutes with its square and takes the same positive square root on each spectral subspace. Thus $B$ is unique. Both $Y_c = A B$ and $A^(3 \/ 2)$ are independent of coordinates. See #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/CompactOperator.lean#L85")[compactness], #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/InverseRoot.lean#L116")[uniqueness of the positive root] and the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/DensityTheorem.lean#L30")[operator theorem].

#strong[Strong continuity.] Represent a Hilbert--Schmidt operator $T$ by its square-summable columns $\( T b_j \)_j$. Parseval\'s identity and interchange of two nonnegative sums show that adjoints, change of basis and unitary conjugation preserve the squared column norm. Strong continuity of $U_g$ makes every $U_g T U_g^dagger b_j$ continuous. Finite-column approximation gives weak continuity in the column space. Strong continuity follows from

$ norm(V_g T - V_h T)_2^2 = 2 norm(T)_2^2 - 2 "Re" chevron.l V_g T \, V_h T chevron.r_2 . $

We can now integrate in the column space and apply the result to any vector. The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/StrongContinuity.lean#L78")[continuity proof] and the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/HaarSignal.lean#L69")[Haar theorem] connect this construction to Eqs. (1) and (2). The result holds without a fixed finite-dimensional truncation.
]

#pagebreak()

// 4　The three-state test and its sharp threshold
#sheet(13pt,9.9pt,17.8pt)[
#metadata("quantum") <quantum>
= 4　The three-state test and its sharp threshold
Let $d gt.eq 2$ and let $cal(E) : M_d \( bb(C) \) arrow.r M_d \( bb(C) \)$ be completely positive and trace preserving. In any orthonormal basis $\| i chevron.r$, prepare

#numberedeq("5")[$ u = I \/ d \, quad D = "diag" \( p_1 \, dots.h \, p_d \) \, quad P_(+) = \| + chevron.r chevron.l + \| \, #h(2em) \| + chevron.r = d^(- 1 \/ 2) sum_i \| i chevron.r . $]

Here $p_1 > dots.h.c > p_d gt.eq 0$, $sum_i p_i = 1$. One choice is $p_i = 2 \( d + 1 - i \) \/ \[ d \( d + 1 \) \]$. The rank-one state $P_(+)$ is distinct from the group-averaging projection $P$ on operator space.

#statement[#strong[Theorem 2 (sufficiency of three scalar tests).] Fix $0 lt.eq c lt.eq 4 \/ 3$. The following conditions are equivalent.]

+ For each of the three inputs $X$ in Eq. (5), $F_c \( cal(E) \( X \) \) = F_c \( X \)$.
+ There is a unitary matrix $U$ such that for every $X$ we have $cal(E) \( X \) = U X U^dagger$.
+ For every $c' gt.eq 0$ the channel preserves $F_(c')$ on every density matrix.

For each $c > 4 \/ 3$ a qubit channel and a choice of Eq. (5) satisfy the first condition but violate the second. Thus $\[ 0 \, 4 \/ 3 \]$ is the exact range valid uniformly over these designs. See the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L107")[Lean test] and the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/ExtensionProof.lean#L72")[proof in an arbitrary orthonormal basis].

== 4.1　The scalar estimate behind majorization
For $x \, y gt.eq 0$ and $x + y lt.eq 1$, direct subtraction gives

$ f'_c \( x \) - f'_c \( y \) = 2 \( x - y \) R_c \( x \, y \) \, $

#numberedeq("6")[$ R_c = frac(1 - 2 c x y - c^2 x y \( x^2 + x y + y^2 \), \( 1 + c x^2 \)^2 \( 1 + c y^2 \)^2) . $]

Put $a = x y$ and $b = x + y$. Then $a lt.eq 1 \/ 4$ and $a \( b^2 - a \) lt.eq a \( 1 - a \) lt.eq 3 \/ 16$. The numerator is at least $\( 1 + c \/ 4 \) \( 1 - 3 c \/ 4 \) + 2 c \( 1 \/ 4 - a \)$. Also $1 \/ 4 - a gt.eq \( x - y \)^2 \/ 4$ and $\( 1 + c x^2 \) \( 1 + c y^2 \) = 1 + c b^2 - c a \( 2 - c a \) lt.eq 1 + c$. In the stated range,

#numberedeq("7")[$ R_c \( x \, y \) gt.eq K_c + frac(c \( x - y \)^2, 2 \( 1 + c \)^2) \, #h(2em) K_c = frac(\( 1 + c \/ 4 \) \( 1 - 3 c \/ 4 \), \( 1 + c \)^2) . $]

The lower bound is positive for $x eq.not y$ even at the endpoint. The constraint on the sum of the two eigenvalues is essential here. Convexity of $f_c$ on the entire unit interval would give a narrower sufficient range.
]

#pagebreak()

// 5　From majorization to unitary conjugation
#sheet(12.9pt,9.4pt,17pt)[
= 5　From majorization to unitary conjugation
For decreasing probability vectors $x \, z$, write $x succ z$ if $h_i = sum_(j lt.eq i) \( x_j - z_j \) gt.eq 0$ and $h_d = 0$. Write $F_c \( x \) = sum_i f_c \( x_i \)$. Let $g_x$ be the smallest positive gap between adjacent entries of $x$, set to zero for a constant vector.

#statement[#strong[Lemma 1 (quantitative majorization).] Put $Delta_2 = norm(x)_2^2 - norm(z)_2^2$. If $x succ z$ and $0 lt.eq c lt.eq 4 \/ 3$, then]

#numberedeq("8")[$ F_c \( x \) - F_c \( z \) gt.eq k_x Delta_2 \, #h(2em) k_x = K_c + frac(c thin g_x^2, 8 \( 1 + c \)^2) . $]

#strong[Proof.] Write $w \( t \) = \( 1 - t \) x + t z$ and $delta_i = w_i - w_(i + 1)$. Integrating the derivative along this segment and summing by parts yields

$ F_c \( x \) - F_c \( z \) = 2 integral_0^1 sum_(i < d) h_i delta_i R_c \( w_i \, w_(i + 1) \) thin d t . $

Insert Eq. (7). The constant term gives $K_c Delta_2$. Using $delta_i gt.eq \( 1 - t \) \( x_i - x_(i + 1) \)$ bounds the other term below by $c sum_(i < d) h_i \( x_i - x_(i + 1) \)^3 \/ \[ 4 \( 1 + c \)^2 \]$. Equation (8) follows from $2 sum h_i \( x_i - x_(i + 1) \) = Delta_2 + norm(x - z)_2^2$. Similarly $Delta_2 = norm(x - z)_2^2 + 2 sum h_i \( z_i - z_(i + 1) \)$. For $x eq.not z$, $x$ cannot be constant, so $k_x > 0$ and $Delta_2 > 0$. This proves strict decrease. $square.stroked.tiny$

== 5.1　Proof of the forward implication in Theorem 2
Every probability vector majorizes the uniform vector. The first test and Lemma 1 force $cal(E) \( u \) = u$, hence the channel is unital. For a state $X$, take input and output eigenbases $\| i chevron.r$ and $\| j' chevron.r$. The matrix

$ T_(j i) = chevron.l j' \| cal(E) \( \| i chevron.r chevron.l i \| \) \| j' chevron.r $

is nonnegative with every row and column sum equal to one. The output spectrum $z = T x$ thus satisfies $x succ z$ \[8\]. Lemma 1 forces equality of the input and output spectra for both $D$ and $P_(+)$.

Order the input and output eigenvalues of $D$ alike. Because the $p_i$ are distinct, a convex combination equal to $p_1$ must place all weight on the first entry. Deleting rows and columns in turn gives $T = I$. Positivity forces each basis projector to map to the corresponding output projector. In an isometric dilation $V$ \[9, 10\] we then have $V \| i chevron.r = \| i' chevron.r ⊗ \| e_i chevron.r$. Purity of the output of $P_(+)$ forces the unit vectors $e_i$ to be collinear. Absorbing their phases into $\| i' chevron.r$ gives a single unitary. The other implications follow from Eq. (2).
]

#pagebreak()

// 6　Counterexamples beyond the threshold
#sheet(12.2pt,7pt,12.7pt)[
= 6　Counterexamples beyond the threshold
For a qubit put $P = P_(+)$ and $Q = I - P$. All the maps below are completely positive and trace preserving. Write $f = f_c$ and $x_plus.minus = 1 \/ 2 plus.minus z$. Clearing denominators gives

#numberedeq("9")[$ f \( x_(+) \) + f \( x_(-) \) - 2 f \( 1 \/ 2 \) = frac(z^2 \( 4 - 3 c + 4 c z^2 \), 2 \( 1 + c \/ 4 \) \( 1 + c x_(+)^2 \) \( 1 + c x_(-)^2 \)) \, $]

#numberedeq("10")[$ f \( x \) + f \( 1 - x \) - f \( 1 \) = frac(v \[ c \( c + 2 \) v - 2 \], \( 1 + c \) \( 1 + c x^2 \) \[ 1 + c \( 1 - x \)^2 \]) \, #h(2em) v = x \( 1 - x \) . $]

== 6.1　Two mechanisms of failure
#strong[For $4 \/ 3 < c < 2$.] Choose $z = sqrt(\( 3 c - 4 \) \/ \( 4 c \)) in \( 0 \, 1 \/ 2 \)$ and $D = "diag" \( 1 \/ 2 + z \, 1 \/ 2 - z \)$. Measure two outcomes and prepare the corresponding states by

$ cal(E) \( X \) = "Tr" \( P X \) P + "Tr" \( Q X \) thin \[ 2 z P + \( 1 - 2 z \) Q \] . $

The map fixes $P$ and sends both $u$ and $D$ to $\( 1 \/ 2 + z \) P + \( 1 \/ 2 - z \) Q$. This has the spectrum of $D$ and, by Eq. (9), the scalar reading of $u$. The channel moves $u$ and therefore cannot be unitary.

#strong[For $c gt.eq 2$.] Choose $x in \[ 1 \/ 2 \, 1 \)$ with $x \( 1 - x \) = 2 \/ \[ c \( c + 2 \) \]$. Let $Delta$ dephase in the diagonal basis and take

$ cal(E) = \( 2 x - 1 \) "id" + 2 \( 1 - x \) Delta . $

This fixes $u$ and every diagonal $D$. It sends $P$ to a mixed state with spectrum $\( x \, 1 - x \)$, passing the third test by Eq. (10). Together these constructions prove sharpness in Theorem 2.

== 6.2　Each input matters for this design
In any dimension, omitting $P_(+)$ allows complete dephasing in the basis of $D$. Omitting $D$ allows dephasing in a basis containing $\| + chevron.r$. If $u$ is omitted, measure $P_(+) \, I - P_(+)$ and prepare $E_1 = \| 1 chevron.r chevron.l 1 \|$ or $\( D - E_1 \/ d \) \/ \( 1 - 1 \/ d \)$ respectively. The latter is a density matrix since $p_1 > 1 \/ d$. The channel fixes $D$, sends $P_(+)$ to a pure state and sends $u$ to $D$. These examples establish irredundancy for this choice of probes. Other designs remain possible.

#graphic("figures/threshold.svg")[Figure 2　Reading difference in Eq. (9) against spectral displacement. The marked point is a nonzero root for c = 1.7.]
]

#pagebreak()

// 7　Stability under errors in the readings
#sheet(12.9pt,9.4pt,17pt)[
= 7　Stability under errors in the readings
Let $epsilon.alt_X = \| F_c \( cal(E) \( X \) \) - F_c \( X \) \|$ for $X = u \, D \, P_(+)$ and let $g = min_(i < d) \( p_i - p_(i + 1) \)$. Use $k_D \, k_(+)$ for Eq. (8) applied to the spectra of $D$ and $P_(+)$ respectively, with $g_x = 1$ in the second case. Put

$ a_c = K_c + frac(c \[ 1 - \( 1 \/ 2 + 1 \/ d \)^2 \], 8 \( 1 + c \)^2) \, #h(2em) b_c = frac(c, 2 \( d - 1 \) \( 1 + c \)^2) . $

When $c = 0$ omit the term involving $1 \/ b_c$. When $a_c = 0$ omit the term involving $1 \/ a_c$. Define

#numberedeq("11")[$ eta = d min {sqrt(epsilon.alt_u \/ a_c) \, thin \( epsilon.alt_u \/ b_c \)^(1 \/ 4)} \, #h(2em) B_X = frac(epsilon.alt_X + 2 eta, k_X) + eta \, quad X = D \, P_(+) . $]

#statement[#strong[Theorem 3 (deterministic error bound).] Fix the inputs in Eq. (5) and $0 lt.eq c lt.eq 4 \/ 3$. There exists a unitary matrix $U$ such that, with $cal(U) \( X \) = U X U^dagger$,]

#numberedeq("12")[$ norm(cal(E) - cal(U))_diamond.stroked.small lt.eq min {2 \, med 6 [frac(d + 1, g^2) B_D + d B_(P_(+))]} . $]

Our diamond norm has no factor of $1 \/ 2$. It is the supremum of the induced trace norm over arbitrary finite ancillas \[10\]. The result takes bounds on the three errors as given. It does not include the statistical cost of estimating a spectral function from finitely many copies. The constants depend on dimension and spectral gap. For a small gap the bound may reduce to 2. See the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L114")[Lean error theorem] and the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Diamond.lean#L91")[proof of Eq. (12)].

== 7.1　Controlling the defect of unitality
Let $v$ be the spectrum of $cal(E) \( u \)$ minus the uniform vector, and set $w_i \( t \) = 1 \/ d + t v_i$. Since $sum v_i = 0$,

$ epsilon.alt_u = 2 / d integral_0^1 t sum_(i < j) \( v_i - v_j \)^2 R_c \( w_i \, w_j \) thin d t . $

For $0 lt.eq t lt.eq 1 \/ 2$, $w_i + w_j lt.eq 1 \/ 2 + 1 \/ d$. The term $2 c \( 1 \/ 4 - w_i w_j \)$ retained in the proof of Eq. (7) is therefore at least $c \[ 1 - \( 1 \/ 2 + 1 \/ d \)^2 \] \/ 2$. Using $sum_(i < j) \( v_i - v_j \)^2 = d norm(v)_2^2$ gives $epsilon.alt_u gt.eq a_c norm(v)_2^2$. Integrating the squared-difference term in Eq. (7) also gives

$ epsilon.alt_u gt.eq frac(c sum_(i < j) \( v_i - v_j \)^4, 4 d \( 1 + c \)^2) gt.eq b_c norm(v)_2^4 . $

The last step applies Cauchy--Schwarz to the $d \( d - 1 \) \/ 2$ pairs. Thus $W = cal(E) \( I \) - I$ satisfies $norm(W)_2 lt.eq eta$.
]

#pagebreak()

// 8　From three errors to a channel distance
#sheet(13.1pt,10.3pt,18.4pt)[
= 8　From three errors to a channel distance
== 8.1　From spectral deviations to commutators
For $X = D \, P_(+)$ form $T$ as in Section 5, with input and output spectra $x \, y$. The matrix $T$ is column stochastic. Its vector $r$ of row sums minus one is the diagonal of $W$ in the output eigenbasis, so $norm(r)_2 lt.eq eta$. Remove excess mass from rows whose sum exceeds one, then distribute it within each column to rows with a deficit. Total excess equals total demand. Redistribution in proportion to the deficits gives a doubly stochastic matrix $T'$. All changes within each row have the same sign. Hence

$ z = T' x \, #h(2em) \| z_i - y_i \| lt.eq \| r_i \| \, #h(2em) norm(z - y)_2 lt.eq eta . $

Reordering $z$ preserves spectral functions and norms. Set $G_x \( w \) = F_c \( w \) - k_x norm(w)_2^2$. Since $0 < k_x lt.eq 1$ and $0 lt.eq f'_c \( w_i \) lt.eq 2 w_i$, $norm(nabla G_x)_2 lt.eq 2$ on the probability simplex. From $x succ z^arrow.b$ and Eq. (8), $G_x \( x \) gt.eq G_x \( z \)$. Thus

#numberedeq("13")[$ "Tr" X^2 - "Tr" cal(E) \( X \)^2 lt.eq \( epsilon.alt_X + 2 eta \) \/ k_X . $]

Choose a Kraus representation $cal(E) \( X \) = sum_a K_a X K_a^dagger$ with $sum_a K_a^dagger K_a = I$ \[11\]. Put $C_(a b) = K_a^dagger K_b$. Expand the commutators and cycle factors under the trace to obtain

#numberedeq("14")[$ 1 / 2 sum_(a \, b) norm(\[ X \, C_(a b) \])_2^2 = "Tr" \[ cal(E) \( X^2 \) cal(E) \( I \) \] - "Tr" cal(E) \( X \)^2 lt.eq B_X . $]

Indeed $cal(E) \( X^2 \) gt.eq 0$ with trace at most one, so its correction from $W$ is at most $eta$.

== 8.2　Two commutators bound the distance to scalar matrices
Write any matrix $C = L + N$ as a diagonal and an off-diagonal part. Put $lambda = "Tr" C \/ d$. Entrywise comparison gives $norm(N)_2 lt.eq norm(\[ D \, C \])_2 \/ g$, and

$ norm(\[ P_(+) \, L \])_2^2 = 2 / d norm(L - lambda I)_2^2 \, #h(2em) norm(\[ P_(+) \, N \])_2 lt.eq norm(N)_2 . $

The second inequality follows directly in an eigenbasis of $P_(+)$. The triangle inequality and $\( s + t \)^2 lt.eq 2 s^2 + 2 t^2$ give

#numberedeq("15")[$ norm(C - lambda I)_2^2 lt.eq frac(d + 1, g^2) norm(\[ D \, C \])_2^2 + d norm(\[ P_(+) \, C \])_2^2 . $]
]

#pagebreak()

// 9　Sharp error exponents for qubit examples
#sheet(12.2pt,6.7pt,12.4pt)[
= 9　Sharp error exponents for qubit examples
== 9.1　Completion of the proof of Theorem 3
Put $tau_(a b) = "Tr" C_(a b) \/ d$. This is a Gram matrix of trace one. Denote the sum over $a \, b$ of the left side of Eq. (15) by $L_(*)$. Since $sum_(a \, b) norm(C_(a b))_2^2 = "Tr" cal(E) \( I \)^2$,

$ d \( 1 - lambda_max \( tau \) \) lt.eq d \( 1 - "Tr" tau^2 \) = L_(*) - norm(W)_2^2 lt.eq L_(*) . $

Unitarily mix the $K_a$ so the first term corresponds to the largest eigenvalue of $tau$. In the polar decomposition $K_1 = U \| K_1 \|$, extend the partial isometry to a unitary. Put $R = I - K_1^dagger K_1$. Then $0 lt.eq R lt.eq I$, $"Tr" R lt.eq L_(*)$ and $norm(K_1 - U)_oo lt.eq norm(R)_oo$, where $oo$ denotes the operator norm.

For any ancilla and any input of trace norm one, the first term differs from unitary conjugation by at most $2 norm(K_1 - U)_oo$ in trace norm. The other terms together contribute at most $sum_(a > 1) norm(K_a)_oo^2 lt.eq "Tr" R$. Thus the diamond distance is at most $3 L_(*)$. Equations (14) and (15) give Eq. (12). $square.stroked.tiny$

== 9.2　Optimality of the square and fourth roots
Take $d = 2$, $D = "diag" \( 3 \/ 4 \, 1 \/ 4 \)$ and $P \, Q$ as in Section 6. For $0 < t < 1$ set

$ b = frac(t, 2 \( 1 + sqrt(1 - t^2) \)) \, quad T_b = "diag" \( 1 - b \, b \) . $

$ cal(E)_t \( X \) = \( 1 - t \) X + t \[ "Tr" \( P X \) P + "Tr" \( Q X \) T_b \] . $

The channel fixes $P$. In $cal(E)_t \( D \)$ the diagonal difference is $\( 1 - 2 t b \) \/ 2$ and each off-diagonal entry is $t \/ 4$. The identity $\( 1 - 2 t b \)^2 + t^2 = 1$ preserves the spectrum of $D$. The spectrum of $cal(E)_t \( u \)$ is $1 \/ 2 plus.minus z_t$, with

$ z_t = t / 4 sqrt(1 + \( 1 - 2 b \)^2) \, #h(2em) inf_U norm(cal(E)_t - cal(U))_diamond.stroked.small gt.eq 2 z_t gt.eq t \/ 2 . $

Equation (9) gives the only nonzero error $epsilon.alt_u$. For $0 lt.eq c < 4 \/ 3$ it has order $t^2$ and for $c = 4 \/ 3$ it has order $t^4$. The square-root and fourth-root bounds in Eq. (12) are therefore sharp in these regimes. At the endpoint with $d > 2$, $a_c > 0$ still gives a square-root upper bound. We make no optimality claim in each such dimension.

#graphic("figures/errors.svg")[Figure 3　Channel distance lower bound and errors for the maximally mixed state. The left-hand log–log slopes tend to 1, 2 and 4.]
]

#pagebreak()

// 10　What is conserved and how energy is calibrated
#sheet(12.9pt,9.4pt,17pt)[
= 10　What is conserved and how energy is calibrated
== 10.1　Observables recovered from the readings
For $c = 0$ the total information of two states $rho \, tau$ and their equal mixture $m$ determines

#numberedeq("16")[$ "Tr" \( rho tau \) = 2 F_0 \( m \) - 1 / 2 F_0 \( rho \) - 1 / 2 F_0 \( tau \) . $]

A channel preserving statistical mixtures and passing Theorem 2 preserves Eq. (16) under common evolution. Suppose also that $tau$ is a fixed reference state and $A = a I + b tau$ is an independently calibrated observable. Then $"Tr" \[ rho \( t \) A \]$ is conserved. The same holds for real linear combinations of fixed references. The physical issue is which experiment selects the appropriate states, constants and units.

In dimension $d$, choose an orthonormal basis. Use the basis projectors and projectors onto equal superpositions of each pair with relative phase zero or $pi \/ 2$. Equation (16) recovers every matrix entry. These references must either travel with the system or be kept fixed by an independent procedure. If they rotate too, invariance of the relative overlap need not keep an external instrument\'s reading fixed.

== 10.2　Why total information alone cannot select energy
Consider a two-level device with measured excitation gap $E_1 - E_0 eq.not 0$. For every $c$, both energy eigenstates have $F_c = 1 \/ \( 1 + c \)$. With dephasing in the energy basis even their individual $S_c$ and $O_c$ values agree. The readings cannot distinguish their energies.

In infinite dimension consider pure states $psi_N$ of one fixed-frequency mode. Give particle number $2^j$ probability $2^(- j) \/ \( 1 - 2^(- N) \)$ for $1 lt.eq j lt.eq N$. All these states have identical $F_c$. The mean excitation number measured by a common absorber is

$ chevron.l n chevron.r_N = frac(N, 1 - 2^(- N)) arrow.r oo . $

The infinite superposition is still normalizable and has infinite mean excitation. Only measured energy differences enter. The ground state of this device supplies no absolute zero for the universe. See the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/FunctionalCalculus.lean#L116")[two-level example] and the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Pure.lean#L114")[unbounded excitation example].

== 10.3　Limits of general reversible transport
A classical evolution $T_t$ that carries a record $X$ and sampling measure $mu$ to $X compose T_t^(- 1)$ and $\( T_t \)_(*) mu$ preserves the squared norm by change of variables. This describes transport of a record. For freshly measured curvature to agree, one must also establish the relevant geometry at each time.
]

#pagebreak()

// 11　Two structural readings from spatial curvature
#sheet(12.9pt,9.4pt,17pt)[
= 11　Two structural readings from spatial curvature
On a three-dimensional spatial slice $\( Sigma \, h \)$, index sectional curvatures by the normals to their planes. For the resulting curvature operator $K$, raising one index gives

#numberedeq("17")[$ K = 1 / 2 R_h I - "Ric"_h \, quad A = 1 / 3 "tr" K = 1 / 6 R_h \, quad B = sqrt(1 / 3 "tr" \( K - A I \)^2) . $]

Averaging uniformly over rotations of the local frame gives $A I$. In the squared norm $"tr" \( C^dagger C \) \/ 3$, the scalar and traceless parts have norms $\| A \|$ and $B$. They can be determined from spatial geodesic deviation or the angle excess of small triangles.

== 11.1　Response, integrals and dimensions
Give $s > 0$ units of length. For $a_S = \| A \|$ and $a_O = B$, put

#numberedeq("18")[$ i_j \( s \, x \) = Phi \( s^2 a_j \( x \) \) \, #h(2em) D_j \( s \) = s^(- 3) integral_Sigma i_j \( s \, x \) thin d V_h \, #h(2em) j = S \, O . $]

We first split the curvature and then saturate each amplitude. Set $g_s \( v \) = s^2 v \/ sqrt(1 + s^4 v^2)$. Applying Eq. (1) to the signal $g_s \( A \) I + g_s \( B \) \( K - A I \) \/ B$, with the second term zero at $B = 0$, gives Eq. (18). No curvature trace is being used as a quantum probability. The models share a squared norm and a response function, with distinct dimensions and observables.

By Eq. (3), one scale determines all other scales of the same channel at a point. The substitution in Eq. (4) and Tonelli\'s theorem give

#numberedeq("19")[$ J_j = integral_0^oo D_j \( s \) thin frac(d s, s) = kappa integral_Sigma a_j^(3 \/ 2) thin d V_h \, #h(2em) integral_0^oo D_j \( s \) thin d s = pi / 4 integral_Sigma a_j thin d V_h . $]

The first integral is dimensionless, the second has units of length. Nonnegative integrals may take the value $+ oo$. Finiteness is checked separately whenever a real-valued conservation law is asserted.

== 11.2　Fixed space and conservation of the sum
Write $D = D_S + D_O$. The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Intensity.lean#L98")[pointwise identity] and its #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ConservedSignal.lean#L27")[integrated form] allow direct accumulation of the squared response norm without storing both curves. If the spatial metric is fixed in material coordinates, so are $A \, B$ and the proper volume element. Every finite reading and any finite $J_S + J_O$ are then constant. For divergent integrals we have equality only in the extended reals. The bounded encoding $H \( v \) = v \/ \( 1 + v \)$, $H \( oo \) = 1$ is exactly invertible, although finite precision near saturation makes tail sizes hard to resolve.
]

#pagebreak()

// 12　Metric and matter assumptions
#sheet(12.9pt,9.4pt,17pt)[
= 12　Metric and matter assumptions
Begin with data at one time. Let $G > 0$, with zero cosmological constant, spherical symmetry and zero shift. Use radial proper distance $xi$ and areal radius $r$ defined by sphere area $4 pi r^2$. Allow a positive lapse $N$ that varies in space and time.

$ d ell_4^2 = - N \( t \, xi \)^2 d t^2 + d xi^2 + r \( xi \)^2 d Omega^2 . $

#strong[Inputs.] The proper radial coordinate runs over $\[ 0 \, oo \)$. At the center $r \( 0 \) = 0$ and $q \( 0 \) = 1$, where $q = d r \/ d xi$. Both functions are continuous. On the positive half-line require $r > 0$, $q > 0$ and $q^2 > 2 \/ 3$, with the local differentiability used below. The matter density satisfies $epsilon.alt gt.eq 0$. The normal and radial field equations are $G_(n n) = 8 pi G epsilon.alt$ and $G_11 = 0$. We assume no finite volume integral, asymptotic flatness or timelike Killing field.

Lean expresses $q$ as a continuously differentiable function of $x = r^3$ on $x > 0$. Frame calculations also use local differentiability of $N$ and its radial logarithmic derivative. The slope bound and the mean value theorem make $r$ strictly increasing and unbounded. Continuity then gives every positive radius, allowing a global change of radial variable. See #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/EinsteinInput.lean#L64")[coverage] and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/MeasuredMetric.lean#L62")[coordinate agreement].

== 12.1　Local curvature determines a mass profile
Within each chart the spatial coefficients are independent of chart time, so the extrinsic curvature vanishes. The torsion-free metric connection gives tangential and radial sectional curvatures $k_T = \( 1 - q^2 \) \/ r^2$ and $k_R = - \( d q \/ d xi \) \/ r$. The normal field equation and differentiation give

#numberedeq("20")[$ 8 pi G epsilon.alt = k_T + 2 k_R = 3 A \, #h(2em) m = frac(r^3 k_T, 2 G) \, #h(2em) frac(d m, d xi) = 4 pi r^2 q epsilon.alt . $]

This is the Misner--Sharp mass in this geometry \[12, 13\]. The derivative also follows from $m = r \( 1 - q^2 \) \/ \( 2 G \)$. A prime will now denote differentiation with respect to $r$, so $m' = 4 pi r^2 epsilon.alt$. Substitution of the principal values $k_T \, k_R \, k_R$ into Eq. (17) yields

#numberedeq("21")[$ A = frac(2 G m', 3 r^2) \, #h(2em) B = sqrt(2) thin G lr(|m / r^3 - frac(m', 3 r^2)|) \, #h(2em) r k'_T = 3 \( A - k_T \) . $]

Both the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/MetricCurvature.lean#L92")[curvature] and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/MetricCurvature.lean#L103")[Einstein tensor] calculations differentiate the metric coefficients. The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ProperVolume.lean#L74")[mass derivative] follows from the component equations. At this point $m$ is a geometric quantity on a sphere. Section 13 establishes its relation to an independently calibrated reading.
]

#pagebreak()

// 12.2　Einstein clusters and the lapse
#sheet(12.9pt,9.4pt,17pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 12.2　Einstein clusters and the lapse
]
An Einstein cluster consists of neutral particles on circular orbits with isotropically distributed orbital planes and both senses of motion \[15, 16\]. Radial pressure and macroscopic radial energy flux vanish. The center gives $m \( 0 \) = 0$. From Eq. (20) and $epsilon.alt gt.eq 0$, $m$ is nondecreasing. Put $u_r = G m \( r \) \/ r$. Then $0 lt.eq u_r < 1 \/ 6$ and $q_(*) = sqrt(2 \/ 3) < q lt.eq 1$.

The radial field equation, free circular motion and tangential stress components imply the following relations. Here $v$ is the speed relative to a normal observer and $p_T$ is each tangential principal pressure.

#numberedeq("22")[$ partial_r log N = frac(u_r, r \( 1 - 2 u_r \)) \, quad q^2 = 1 - 2 u_r \, quad v^2 = frac(u_r, 1 - 2 u_r) \, quad p_T = 1 / 2 epsilon.alt v^2 . $]

Since $v^2 < 1 \/ 4$, the dominant energy condition holds. Nonnegative density is a matter assumption. Positivity of an information intensity gives no sign for the matter. See the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Orbit.lean#L114")[radial equation], #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Orbit.lean#L51")[transverse pressure] and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Realization.lean#L102")[energy condition].

For fixed spatial geometry the right side of Eq. (22) is fixed. Normalize a continuous central clock by $N \( t \, 0 \) = 1$. The difference of $log N$ at two times has zero spatial derivative and zero central value. The mean value theorem gives equality. The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Orbit.lean#L156")[central-clock proof] is specific to this model. Energy recovery below does not require this normalization in advance.

== 12.3　Where gravitational binding enters
After angular integration $d V_h = 4 pi r^2 d r \/ q$. In a ball of radius $R$ write $I_R$ for proper matter energy and $B_R$ for the nonnegative magnitude of the binding correction. The subscript distinguishes this integral from the anisotropy $B$.

$ I_R = integral_(r lt.eq R) epsilon.alt thin d V_h \, #h(2em) B_R = integral_(r lt.eq R) \( 1 - q \) epsilon.alt thin d V_h \, #h(2em) m \( R \) = integral_(r lt.eq R) q epsilon.alt thin d V_h . $

The last equality follows from Eq. (20). We have $m \( R \) + B_R = I_R$ and $m \( R \) lt.eq I_R lt.eq m \( R \) \/ q_(*)$. All three are finite on finite balls. Monotone convergence as $R arrow.r oo$ gives

$ E + B_(upright(b i n d)) = E_(upright(p r o p)) \, #h(2em) E lt.eq E_(upright(p r o p)) lt.eq q_(*)^(- 1) E \, #h(2em) E = lim_(R arrow.r oo) m \( R \) . $

Nonnegative addition remains valid even for infinite values. Subtract only once $E$ is finite. Gravity then contributes $- B_(upright(b i n d))$ relative to the proper matter sum. This is a global relation on the specified slices and requires no prescription for a local gravitational energy density in general spacetimes. See the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteBall.lean#L60")[finite ball] and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ProperVolume.lean#L71")[whole-space identity].
]

#pagebreak()

// 13　Mass from one revolution of a gyroscope
#sheet(13.2pt,10.7pt,19pt)[
= 13　Mass from one revolution of a gyroscope
How can the geometric quantity of Section 12 be tested as a physical reading? Start without a curvature integral. In a local orthonormal frame use the normal $n$, radial vector $e_1$ and azimuthal vector $e_3$. At the equator let $Gamma = \( 1 - v^2 \)^(- 1 \/ 2)$, $U = Gamma \( n + v e_3 \)$, $Z = Gamma \( v n + e_3 \)$ and $a_1 = partial_xi log N$. In proper time $tau$ the orbital azimuth satisfies $dot(phi) = Gamma v \/ r$. The connection gives \[17, 18\]

$ nabla_U U = Gamma^2 \( a_1 - v^2 q \/ r \) e_1 \, #h(2em) frac(chevron.l Z \, nabla_U e_1 chevron.r, d phi \/ d tau) = Gamma \( q - r a_1 \) . $

On a forward free circular orbit $v > 0$, the first expression vanishes, so $a_1 = v^2 q \/ r$. Put $Omega = chevron.l Z \, nabla_U e_1 chevron.r$. Then $Omega = Gamma^2 v \( q \/ r - a_1 \) = v q \/ r$. In the comoving rest frame $nabla_U e_1 = Omega Z$ and $nabla_U Z = - Omega e_1$.

#strong[Definition of a record.] Start with a radial spin and $phi \( 0 \) = beta \( 0 \) = 0$. Track its unwrapped angle $beta$ relative to the comoving frame, retaining whole turns. Require $Sigma = cos beta thin e_1 - sin beta thin Z$ to satisfy parallel transport $nabla_U Sigma = 0$. The record contains neither a mass profile nor a prescribed spin rate. The two components give

$ sin beta thin \( dot(beta) - Omega \) = 0 \, #h(2em) cos beta thin \( dot(beta) - Omega \) = 0 . $

Multiply by the sine and cosine respectively and add. This gives $dot(beta) = Omega$ even at zeros of either component. On a circular orbit with fixed connection, let $phi \( tau_(*) \) = 2 pi$. Then $omega = beta \( tau_(*) \) \/ \( 2 pi \) = Omega \/ \( Gamma v \/ r \) = q sqrt(1 - v^2)$. Equation (22) yields

#numberedeq("23")[$ omega^2 = 1 - 3 G m \/ r \, #h(2em) M_(upright(s p i n)) \( r \) = frac(r, 3 G) \( 1 - omega^2 \) = m \( r \) . $]

Equation (23) is an inversion. The next section asks why independent experiments require precisely this calibration. At $m = 0$, the circular speed $v$ vanishes and a full-turn ratio is unavailable. Equation (30) supplies a tidal reading there.

The Lean proofs of the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Gyroscope.lean#L69")[phase rate], #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Gyroscope.lean#L94")[complete turn] and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Gyroscope.lean#L113")[existence of a trajectory] check the differential equation, accumulated angle and realizability separately. A final orientation measured only modulo $2 pi$ is outside this protocol.
]

#pagebreak()

// 13.1　How standards fix the unit and zero
#sheet(13.1pt,10.3pt,18.4pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 13.1　How standards fix the unit and zero
]
Write the unknown instrument rule as $F \( r \, w \)$ with $w = omega^2$. Its inputs come from sphere area and a full turn. Ordinary weak-field measurements fix $G$. A standard of compact matter support has $m \( r \) = M > 0$ in its vacuum exterior. At this stage the geometric mass labels a prepared metric. Its relation to the instrument output remains to be proved. Impose three independently testable requirements.

+ #strong[Exterior orbit independence.] All exterior vacuum orbits with $r > 6 G M$ give the same reading for a given standard. The instrument uses only $r \, w$ and applies to all standards.
+ #strong[Weak-field inertia.] Along the independently prepared dilute family below, the ratio of the exterior reading to the sum of local inertial energies tends to one.
+ #strong[Continuity at flat data.] For fixed $r > 0$, $F \( r \, w \)$ is continuous at $w = 1$.

#strong[Uniqueness of the scale.] Given $M > 0$ and two admissible radii, one can choose a smooth standard with outer edge inside both and compactness below $1 \/ 6$. Standards of equal mass give identical inputs in their common exterior. The first condition and Eq. (23) therefore give a function $g$ of $M$ alone with

$ F \( r \, 1 - 3 G M \/ r \) = g \( M \) #h(2em) \( r > 6 G M \) . $

Now take $L > 6 G M$. Choose a smooth nondecreasing profile whose enclosed mass rises on $\[ L \, 2 L \]$ from zero to $M$. The maximum compactness is at most $G M \/ L$ and the maximum squared speed also tends to zero. Equation (20) gives

$ M lt.eq integral epsilon.alt thin d V_h = integral_0^M frac(d m, q) lt.eq M / sqrt(1 - 2 G M \/ L) . $

Fix $M$, let $L arrow.r oo$ and read at $r = 3 L$. The squeeze and the second condition give $g \( M \) = M$. Now fix $r$ and let $M arrow.b 0$. The third condition gives $F \( r \, 1 \) = 0$. Hence on the physical domain $1 \/ 2 < w lt.eq 1$ we uniquely obtain $F \( r \, w \) = r \( 1 - w \) \/ \( 3 G \)$. This function also satisfies all three requirements.

The comparison uses independently prepared solutions. The preparation parameter $L$ carries no assumption of mass conservation along a time evolution. See the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Experiment.lean#L30")[construction of standards], #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Standards.lean#L97")[inertial bounds], #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Calibration.lean#L56")[positive-mass calibration], #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Calibration.lean#L63")[zero point] and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Experiment.lean#L159")[existence of an instrument]. This calibrates readings at finite positions. A rule for extending them to an entire space is still needed.
]

#pagebreak()

// 13.2　A global reading independent of the signal integral
#sheet(13.1pt,10.3pt,18.4pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 13.2　A global reading independent of the signal integral
]
At each $xi > 0$ allow either of two local instruments. One uses the instantaneous ratio of spin to orbital angular speed on a free circular orbit with the calibration of Section 13.1. Section 15.4 replaces rates by a complete turn. The other measures $k_T$ by the opposite-velocity tidal experiment of Eq. (30) and reads $r^3 k_T \/ \( 2 G \)$. The instruments agree wherever both apply. The tidal experiment is also defined in vacuum, including flat regions with $m = 0$.

Let $ell \( xi \)$ denote a choice of readings along the radius. The choice between spin and tides can vary with position. We require compliance with the local experiment at every sufficiently large $xi$. Write $cal(R)_t \( M \)$ for the following assertion.

#statement[#strong[Instrument limit.] For every admissible instrument and every admissible arrangement, $ell \( xi \) arrow.r M$ for a real number $M$. On noncompact spherical spaces we adopt this common radial limit as the extension rule for the total reading.]

The definition uses no $D$, matter volume integral or conservation in time. One must establish existence of arrangements to avoid a vacuous universal quantifier. The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L45")[existence theorem] supplies one at every positive distance. By #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DirectReadings.lean#L73")[station equivalence] and Eqs. (20), (23) and (30), every admissible reading equals the same $m \( r \( xi \) \)$. Consequently

$ cal(R)_t \( M \) quad arrow.l.r.double quad M gt.eq 0 quad and quad E_t = M < oo . $

Here $E_t$ is the extended nonnegative integral of Section 12.3. The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L74")[real reading theorem] follows by uniqueness of limits. If $E_t = + oo$, every arrangement diverges to positive infinity and none gives a real value.

== 13.3　Endpoint terms and measurement conditions
Let $cal(A)$ be the action. Along a variation $z_lambda$ add the endpoint difference $F \( b \( z_lambda \) \) - F \( a \( z_lambda \) \)$. If both endpoints are fixed in a neighborhood of $lambda = 0$, the added term is constant and

$ frac(d, d lambda)\|_0 \[ cal(A) \( z_lambda \) + F \( b \( z_lambda \) \) - F \( a \( z_lambda \) \) \] = frac(d, d lambda)\|_0 cal(A) \( z_lambda \) . $

The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Conservation.lean#L24")[variation lemma] proves equivalence of having any given derivative on the two sides. For a fixed physical solution and fixed physical boundary conditions the local geometry, standards and readings are unchanged. This argument excludes changes of physical boundary conditions. The energy zero comes from the experimental calibration.
]

#pagebreak()

// 14　Recovering calibrated energy from the sum
#sheet(12.9pt,9.4pt,17pt)[
= 14　Recovering calibrated energy from the sum
In each chart of Section 12 set $M = lim_(r arrow.r oo) m \( r \) in \[ 0 \, oo \]$. Monotonicity gives this limit. Section 13.2 has related it to local instruments. We now recover it from spatial curvature and volume. Define a weighted channel by

$ D_S^q \( s \) = s^(- 3) integral_Sigma q thin i_S \( s \, x \) thin d V_h . $

#statement[#strong[Theorem 4 (recovery of mass from the sum).] For the clusters of Section 12 the following identities hold in the extended nonnegative reals. The spin expression uses its continuous zero extension in regions of zero mass.]

#numberedeq("24")[$ M = lim_(r arrow.r oo) M_(upright(s p i n)) \( r \) = frac(3, 2 pi^2 G) integral_0^oo D_S^q \( s \) thin d s = frac(3, 2 sqrt(2) thin pi^2 G) lim_(s arrow.r oo) s D_O \( s \) . $]

In the last limit $D_O$ may also be replaced by $D = D_S + D_O$. Explicitly, with $C_G = 3 \/ \( 2 sqrt(2) thin pi^2 G \)$,

$ lim_(s arrow.r oo) C_G thin s D \( s \) = E = M . $

This formula uses only the unsplit intensity. Mass does not occur in the definition (18). The quantity $D$ is dimensionless and $s D$ has units of length. By Eq. (23), $G$ has units of length per mass. The recovery coefficient therefore supplies the correct energy units.

== 14.1　Testing the binding correction with the invariant part
Equations (19), (20), $A gt.eq 0$ and interchange of nonnegative integrals give

$ integral_0^oo D_S^q \( s \) thin d s = pi / 4 integral_Sigma q A thin d V_h = frac(2 pi^2 G, 3) integral_0^oo m' \( r \) thin d r . $

Removing $q$ gives the same coefficient times $E_(upright(p r o p))$. For a finite system the difference of the scale integrals thus gives that coefficient times the magnitude of the binding energy. This route uses a geometric weight. The total intensity limit below needs no such additional detector weight.

#strong[Proof structure.] #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Operational.lean#L55")[Agreement of the four readings] combines the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalStation.lean#L113")[station limit], #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Tonelli.lean#L155")[weighted integral] and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Tonelli.lean#L208")[scale limits]. Sections 14.2 and 15.1 prove the finite and unbounded cases respectively. Everything to this point concerns a single time. No comparison of energies across times has been used.
]

#pagebreak()

// 14.2　The exact coefficient for finite mass
#sheet(13.1pt,10.2pt,18.3pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 14.2　The exact coefficient for finite mass
]
Use the volume coordinate $x = r^3$ as in Lean. Write $mu \( x \) = m \( x^(1 \/ 3) \)$, $p = d mu \/ d x$, $k = sqrt(2) G s^2$ and $W \( x \) = 1 \/ q$. Then $1 lt.eq W lt.eq 1 \/ q_(*)$, $p gt.eq 0$, $A = 2 G p$ and $B = sqrt(2) G \| mu \/ x - p \|$. By Eq. (18),

$ s D_O \( s \) = frac(4 pi sqrt(2) G, 3) integral_0^oo W \( x \) frac(Phi \( k \( mu \( x \) \/ x - p \( x \) \) \), k) thin d x . $

Suppose $M < oo$. Integration on finite intervals followed by limits at the endpoints gives $integral_0^oo p thin d x = M$ by the central condition and monotonicity. Drop $p$ inside the response to form a reference kernel. Since $0 lt.eq Phi lt.eq 1$ and $\| Phi' \| lt.eq 1$, the absolute difference of integrands satisfies

$ frac(W \( x \), k) lr(|Phi \( k \( mu \/ x - p \) \) - Phi \( k mu \/ x \)|) lt.eq q_(*)^(- 1) min { 1 \/ k \, p \( x \) } . $

The right side tends to zero at every $x > 0$ and is dominated by the integrable function $p \/ q_(*)$. The correction therefore integrates to a quantity tending to zero. This step uses the original coordinate and needs no pointwise monotonicity of density near infinity.

In the reference kernel substitute $x = k t$. At fixed $t > 0$, $mu \( k t \) arrow.r M$. Finite mass implies $G m \/ r arrow.r 0$, hence $W \( k t \) arrow.r 1$ by Eq. (22). The transformed integrand is bounded by $q_(*)^(- 1) Phi \( M \/ t \)$. Consequently

$ lim_(k arrow.r oo) integral_0^oo W \( k t \) Phi \( mu \( k t \) \/ t \) thin d t = integral_0^oo frac(M^2, t^2 + M^2) thin d t = frac(pi M, 2) . $

If $M = 0$, the profile vanishes identically. Restoring the factor gives $lim s D_O = 2 sqrt(2) pi^2 G M \/ 3$. See the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Finite.lean#L191")[vanishing correction], #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Finite.lean#L39")[kernel integral] and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Finite.lean#L119")[reference limit].

== 14.3　Why measuring the sum suffices
For finite mass, $A gt.eq 0$, $q gt.eq q_(*)$ and Section 14.1 imply that $A$ is integrable in proper volume. Pointwise, $s^(- 2) Phi \( s^2 A \) arrow.r 0$ with majorant $A \/ 2$, so $s D_S \( s \) arrow.r 0$. This #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Finite.lean#L164")[vanishing invariant term] gives the same large-scale coefficient for the total and the order term. If $M$ is unbounded, it will suffice to prove $s D_O \( s \) arrow.r oo$, since adding the nonnegative invariant term preserves this limit.
]

#pagebreak()

// 15　Unbounded mass, conservation and real values
#sheet(13.3pt,11pt,19.4pt)[
= 15　Unbounded mass, conservation and real values
== 15.1　An integral lower bound for the unbounded branch
Keep $x = r^3$, $k = sqrt(2) G s^2$ and $mu \, p \, W$. Suppose $mu$ is unbounded. By $G m \/ r < 1 \/ 6$ for each fixed $k > 0$ we have $k mu \( x \) \/ x arrow.r 0$. For any target $n > 0$ take $b_0 = 2 \( n + 1 \)$ and $T = k b_0$. For sufficiently large $k$, $mu \( T \) gt.eq b_0$, so $T lt.eq k mu \( T \)$. By continuity the set

$ { x gt.eq T : x lt.eq k mu \( x \) } $

is nonempty, bounded and closed, so it has a largest member $R$ in the volume coordinate. For $x > R$ set $y = k \( mu \( x \) \/ x - p \( x \) \)$ and $a = R \/ x$. Then $y lt.eq 1$, $a gt.eq 0$ and

$ Phi \( y \) gt.eq a y - a^2 / 2 . $

For $y lt.eq 0$ the right side is nonpositive. For $0 lt.eq y lt.eq 1$ use $Phi \( y \) gt.eq y^2 \/ 2$ and complete the square. This allows spikes in the density, since $y$ may change sign. Introduce the primitive

$ H \( x \) = frac(- R k mu \( x \) \/ x + R^2 \/ \( 2 x \), k) \, #h(2em) H' \( x \) = frac(a y - a^2 \/ 2, k) . $

Since $W gt.eq 1$, for $x > R$ the order integrand of Section 14.2 dominates $H' \( x \)$. Integrate on $\[ R \, b \]$ and let $b arrow.r oo$. We have $H \( b \) arrow.r 0$, whereas $R lt.eq k mu \( R \)$ gives $H \( R \) lt.eq - R \/ \( 2 k \)$. Therefore

$ integral_0^oo W \( x \) frac(Phi \( k \( mu \/ x - p \) \), k) thin d x gt.eq frac(R, 2 k) gt.eq frac(T, 2 k) = n + 1 . $

The last step only uses $R gt.eq T$. For any target $n$ the bound holds for all sufficiently large $k$. Hence $s D_O \( s \) arrow.r + oo$, completing the proof of Theorem 4.

#strong[Formal detail.] Lean lets $T$ grow with $k$, avoiding an estimate of the precise last crossing. The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Unbounded.lean#L78")[last crossing] and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Unbounded.lean#L127")[integral lower bound] use finite intervals. The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Unbounded.lean#L152")[divergence proof] passes to a nonnegative extended integral. This avoids interpreting a default integral value for a nonintegrable real function as a physical reading.
]

#pagebreak()

// 15.2　Finiteness, nonzero readings and spatial distribution
#sheet(13.1pt,10.3pt,18.4pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 15.2　Finiteness, nonzero readings and spatial distribution
]
From $q_(*) < q lt.eq 1$ and Theorem 4, without an exterior boundary condition,

#numberedeq("25")[$ M < oo quad arrow.l.r.double quad integral_0^oo D_S \( s \) thin d s < oo quad arrow.l.r.double quad D_O \( s \) = O \( s^(- 1) \) quad \( s arrow.r oo \) . $]

The total version of Eq. (24) adds the equivalent test $D \( s \) = O \( s^(- 1) \)$. Write $cal(B) \( D \)$ for this tail condition. There exist $s_0 > 0$ and finite $b$ such that whenever $s gt.eq s_0$, $s D \( s \) lt.eq b$. A finite limit is eventually bounded. Conversely, Section 15.1 implies divergence of the scaled reading whenever mass is unbounded. See the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Operational.lean#L70")[finiteness tests].

#strong[Constraints across scales.] For $0 < s lt.eq t$, compare the pointwise responses in Eq. (3) first and integrate over both channels to get

$ s^3 D \( s \) lt.eq t^3 D \( t \) \, #h(2em) s D \( t \) lt.eq t D \( s \) . $

The first inequality uses monotonicity of $Phi$ on the nonnegative axis. The second uses the decrease of $Phi \( v \) \/ v^2 = 1 \/ \( 1 + v^2 \)$, checking $v = 0$ separately. A zero at any one scale forces zeros at every positive scale. Since density is continuous and nonnegative away from the center, if $epsilon.alt > 0$ somewhere then $A > 0$ on an interval by Eq. (20). This gives a positive reading at every scale. Conversely, if $epsilon.alt = 0$ everywhere, the center gives $m = 0$, so Eq. (21) implies $A = B = 0$. For any prescribed $s_(*) > 0$,

$ D \( s_(*) \) eq.not 0 med arrow.l.r.double med E > 0 med arrow.l.r.double med exists thin xi > 0 \, med epsilon.alt \( xi \) > 0 . $

This tests the sign and allows infinity. Both the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/AcrossScales.lean#L50")[scale constraints] and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ConservationTheorem.lean#L29")[visibility test] concern the sum.

#strong[A volume test.] Set $V \( b \) = "Vol" { x : B \( x \) > b }$ and $z = s^(- 2)$. Layer integration gives

$ z / 2 V \( z \) lt.eq s D_O \( s \) = integral_0^oo frac(2 z t thin V \( z t \), \( 1 + t^2 \)^2) thin d t . $

If $J_O < oo$, then $b^(3 \/ 2) V \( b \) lt.eq J_O \/ kappa$ controls large thresholds. Boundedness of $b V \( b \)$ near zero now gives a global bound $b V \( b \) lt.eq C$. Substitution on the right gives $C pi \/ 2$ as an upper bound. Use the left side for the converse. Thus under this hypothesis finiteness of energy is equivalent to $limsup_(b arrow.b 0) b V \( b \) < oo$. See the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Superlevel.lean#L50")[superlevel-set criterion].
]

#pagebreak()

// 15.3　How the conserved sum fixes gravitational energy
#sheet(12.63pt,8.5pt,16pt)[
#metadata("energy") <energy>
#[#show heading.where(level:2):it=>firstsub(it.body)
== 15.3　How the conserved sum fixes gravitational energy
]
Let $T$ be any set of times with $t_0 in T$. Each $t$ supplies metric and matter data as in Section 12, with common $G$ and units. Each chart has zero extrinsic curvature. Comparing such charts does not construct a four-dimensional solution for an arbitrarily evolving spatial metric.

#statement[#strong[Conservation corollary.] Suppose that for all $t in T$ and $s > 0$ we have $D_t \( s \) = D_(t_0) \( s \)$. Then all extended instrument limits coincide, $E_t = E_(t_0)$ and $E_(t_0) + B_(upright(b i n d) \, t) = E_(upright(p r o p) \, t)$. A unique real $M$ is reported at every time if and only if $cal(B) \( D_(t_0) \)$ holds. For any prescribed $s_(*) > 0$, strict positivity of that real number is equivalent to the additional condition $D_(t_0) \( s_(*) \) eq.not 0$.]

#strong[Proof.] First obtain $cal(R)_t$ from local experiments at one time and the scale limit from Theorem 4. We now use conservation across times for the first time,

#identity[$ E_t = lim_(s arrow.r oo) C_G s D_t \( s \) = lim_(s arrow.r oo) C_G s D_(t_0) \( s \) = E_(t_0) . $]

The outer equalities are single-time results. The middle equality uses only the sum of the two curvature responses in common units. The components need not be conserved separately. No time derivative is exchanged with a limit at infinity. In fact agreement at all sufficiently large scales for each $t$ suffices. See the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ConservedSignal.lean#L68")[proof for the unsplit squared norm].

Section 15.2 equates the reference bound with $E_(t_0) < oo$. Section 13.2 then forces the reported real value to equal this number and supplies at least one instrument arrangement. The nonzero test gives positivity. Section 12.3 ensures finiteness of both terms in the following identity at every time,

$ M = E_(upright(p r o p) \, t) - B_(upright(b i n d) \, t) = integral_(Sigma_t) epsilon.alt_t thin d V_t - integral_(Sigma_t) \( 1 - q_t \) epsilon.alt_t thin d V_t . $

The conserved real number includes the negative binding contribution. No separate conservation law for proper matter energy or binding was imposed. The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L58")[metric theorem] gives both extended and real conclusions. The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteEnergy.lean#L66")[finite balance identity] justifies subtraction.

#strong[How fixed space provides the premise.] In a common proper-distance coordinate fix $r_t^2 = r_(t_0)^2$. Positive radii give $r_t = r_(t_0)$ and uniqueness of differentiation gives $q_t = q_(t_0)$. The spatial curvature and volume in Eqs. (17) and (18) are fixed, so $D_t = D_(t_0)$. The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L35")[static implication] stops here. It uses neither equality of energy nor stationarity of the lapse. For fixed space, Eq. (20) also fixes the enclosed mass directly. The scale argument identifies that same quantity from the observable sum and permits the weaker comparison of Section 15.5.
]

#pagebreak()

// 15.4　Testing conservation using complete turns alone
#sheet(13pt,10.1pt,18.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 15.4　Testing conservation using complete turns alone
]
Section 15.3 allowed tidal instruments at each radius. Now fix the spatial metric and use only two recorded angles per revolution. For a calibrated $F$, record a turn at proper distance $xi$ according to Section 13 and read

$ ell \( xi \) = F #h(-1em) (r \( xi \) \, [frac(beta \( tau_(*) \), 2 pi)]^2) . $

#strong[Nonvacuity.] Write $cal(G) \( M \)$ if at least one admissible instrument and a family of records completed at all sufficiently large distances exist, and every admissible instrument, sampling choice and record gives $ell \( xi \) arrow.r M$. This definition contains no $m$, $epsilon.alt$, $D$ or gravitational energy formula.

At fixed $xi$ the spatial metric gives common $r \, q$ and the radial equation gives common $a_1$. Thus all connection coefficients required along the equatorial orbit agree at every sampling time. Each valid record reduces to the constant-coefficient problem of Section 13. Conversely, if $m \( r \) > 0$, Eq. (22) gives $0 < v^2 < 1 \/ 4$. Choose forward speed and the corresponding $Gamma$, and put

$ phi \( tau \) = Gamma v tau \/ r \, #h(2em) beta \( tau \) = v q tau \/ r \, #h(2em) tau_(*) = 2 pi r \/ \( Gamma v \) . $

Substitution in the free-motion and transport equations gives a complete turn. Whenever $E > 0$, monotonicity ensures such records at every sufficiently large radius. See #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/OrbitReadings.lean#L34")[connection invariance], #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/OrbitReadings.lean#L68")[trajectory construction] and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinLimit.lean#L45")[existence of distant records].

Thus for each $M > 0$, $cal(G) \( M \) arrow.l.r.double forall t \, med cal(R)_t \( M \)$. The reverse direction uses the nonvacuity just proved. The forward direction uses uniqueness of the limit of actual records and Section 15.3. Hence

$ \( exists ! thin M > 0 \, med cal(G) \( M \) \) med arrow.l.r.double med cal(B) \( D_(t_0) \) med and med D_(t_0) \( s_(*) \) eq.not 0 . $

If the tail bound fails, records exist and all diverge. Flat vacuum has no forward free circular turn. Neither case reports a positive real number. See the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinLimit.lean#L90")[complete-turn theorem].

#strong[Realization in coordinate time.] With real time and a continuous normalized central clock, Section 12.2 supplies a common $N \( xi \)$. For any starting time $t_i$ take $t \( tau \) = t_i + Gamma tau \/ N \( xi \)$, which increases strictly. The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/TimedOrbit.lean#L93")[coordinate-time theorem] verifies this realization separately.
]

#pagebreak()

// 15.5　Sparse scales and the optimal error coefficient
#sheet(12.6pt,8pt,14pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 15.5　Sparse scales and the optimal error coefficient
]
Comparison on the entire scale axis is unnecessary. Take any positive sequence $s_n arrow.r oo$ and write $X_t \( n \) = s_n D_t \( s_n \)$. No spacing condition is imposed. To compare $t$ with $t_0$, suppose that for all sufficiently large $n$

$ X_t \( n \) lt.eq X_(t_0) \( n \) + e_n \, #h(2em) X_(t_0) \( n \) lt.eq X_t \( n \) + e_n \, #h(2em) e_n arrow.r delta gt.eq 0 . $

Here $e_n$ is nonnegative and $delta$ finite. Different times may use different error sequences. The two inequalities make sense even for extended nonnegative readings.

#statement[#strong[Sampling corollary.] If $delta = 0$, then $E_t = E_(t_0)$. The reference energy is finite exactly when $X_(t_0) \( n \)$ eventually has a finite upper bound. Given that bound, even for $delta > 0$ both energies have unique real instrument readings and]

$ \| E_t - E_(t_0) \| lt.eq C_G delta \, #h(2em) C_G = frac(3, 2 sqrt(2) thin pi^2 G) . $

#strong[Proof.] Theorem 4 gives $C_G X_t \( n \) arrow.r E_t$ along every such sequence. Since $C_G > 0$, finite reference energy implies eventual boundedness of the reference sequence. Conversely, a finite upper bound passes to the limit and rules out positive infinity. Multiply the two comparisons by $C_G$ and pass to the limit separately,

$ E_t lt.eq E_(t_0) + C_G delta \, #h(2em) E_(t_0) lt.eq E_t + C_G delta . $

Vanishing error gives equality even when both limits are infinite. For a finite reference the first inequality guarantees finiteness of the other energy before any subtraction. Now let $delta = 0$ at every time. If the reference sequence is eventually bounded and one positive reference scale gives a nonzero reading, Section 15.2 gives a unique positive real value with the binding formula of Section 15.3.

#strong[Converse and sharpness.] For two finite readings subtract the convergent real sequences and take absolute values to obtain

$ lim_(n arrow.r oo) \| X_t \( n \) - X_(t_0) \( n \) \| = frac(\| E_t - E_(t_0) \|, C_G) . $

Thus equal energies are equivalent to a vanishing scaled difference along one such sequence, and then along every such sequence. The Plummer metrics of Appendix A.1 with $a = 16 G$ and $a = 32 G$ report 1 and 2. Taking $e_n = \| X_t \( n \) - X_(t_0) \( n \) \|$ gives $e_n arrow.r 1 \/ C_G$, so $C_G$ cannot be decreased. A finite prefix alone cannot test the limiting condition.

Lean checks #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L98")[sampled conservation], #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L36")[finiteness], #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L78")[stability], the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L155")[error limit] and the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L185")[equality case] separately.
]

#pagebreak()

// 16　How much decay follows from finite information?
#sheet(12.9pt,9.4pt,17pt)[
= 16　How much decay follows from finite information?
Suppose $J = J_S + J_O < oo$ and define

$ T \( R \) = kappa integral_(r gt.eq R) \( \| A \|^(3 \/ 2) + B^(3 \/ 2) \) thin d V_h . $

Finiteness here is a test on the information reading. The next section gives an explicit solution passing it. Nonnegative integral tails give $T \( R \) arrow.r 0$. For $a gt.eq 0$ and $s > 0$, $s^(- 3) Phi \( s^2 a \) lt.eq a^(3 \/ 2)$, hence

#numberedeq("26")[$ sup_(s > 0) s^(- 3) integral_(r gt.eq R) \( i_S + i_O \) thin d V_h lt.eq T \( R \) \/ kappa arrow.r 0 . $]

== 16.1　Bounding compactness by the information tail
Equation (21) implies $\| k_T \| lt.eq \| A \| + sqrt(2) thin B$. Hölder\'s inequality with conjugate exponents $3 \/ 2$ and $3$ gives

$ \| A \|^(3 \/ 2) + B^(3 \/ 2) gt.eq frac(\| k_T \|^(3 \/ 2), sqrt(1 + 2 sqrt(2))) . $

Use $k_T = 2 G m \/ r^3$, $m \( r \) gt.eq m \( R \)$ outside the ball and $q lt.eq 1$. Radial integration yields

#numberedeq("27")[$ T \( R \) gt.eq frac(8 pi^2, 3 sqrt(1 + 2 sqrt(2))) (frac(G m \( R \), R))^(3 \/ 2) . $]

Thus $m \( R \) = o \( R \)$. Compactness, orbital speed and precession per revolution tend to zero. This estimate cannot be improved to $m \( R \) = O \( 1 \)$ in general. Time conservation propagates finiteness of a known information integral. The initial value itself still needs to be checked. See the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Tail.lean#L178")[uniform tail], #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Compactness.lean#L73")[compactness decay] and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SignalTails.lean#L75")[consequences across times].

== 16.2　Changing the response function
Replace $Phi$ by a measurable nonnegative $L$ satisfying $L \( v \) lt.eq C min \( v^p \, 1 \)$ with $p > 3 \/ 2$. For $0 < nu < 2 p$,

$ integral_0^oo s^(3 - nu) D_(j \, L) \( s \) thin frac(d s, s) = 1 / 2 (integral_0^oo L \( v \) v^(- 1 - nu \/ 2) thin d v) integral_Sigma a_j^(nu \/ 2) thin d V_h . $

Here $D_(j \, L)$ uses $L$ in Eq. (18). Substitute $v = s^2 a_j$ to obtain the formula. The logarithmic scale integral selects $nu = 3$ and the ordinary scale integral selects $nu = 2$. On a space of infinite volume these impose distinct integrability conditions. See the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Detectors.lean#L103")[Mellin integral proof].
]

#pagebreak()

// 17　A noncompact example of positive density
#sheet(12.3pt,7pt,13pt)[
#metadata("examples") <examples>
= 17　A noncompact example of positive density
#statement[#strong[Proposition 5 (finite information and unbounded mass).] There is a spatially complete cluster with a regular center satisfying the dominant energy condition. Both logarithmic scale integrals are positive, finite and conserved, yet the limit in Eq. (24) is positive infinity.]

Take $a > 0$, $x = r \/ a$, $Z = x^2 \/ \( 1 + x^2 \)$, $L = 1 + log \( 1 + x^2 \)$ and $lambda = 1 \/ 16$. Set

#numberedeq("28")[$ m \( r \) = frac(lambda a, G) thin frac(x Z, L) \, #h(2em) u_r = lambda Z \/ L \, #h(2em) frac(r m', m) = 3 - 2 Z \( 1 + 1 \/ L \) . $]

Since $L gt.eq 1 + Z$ and $0 < Z < 1$, we have $2 Z \( 1 + 1 \/ L \) lt.eq 2 Z \( 1 + 1 \/ \( 1 + Z \) \) < 3$. Thus $m' > 0$ and $u_r < 1 \/ 6$. At the center the dimensionless mass is $x^3$ times a smooth function of $x^2$. Integrating Eq. (22) outward gives a positive lapse. Since $q$ has a positive lower bound and $q lt.eq 1$, the spatial metric in areal coordinates lies between the Euclidean metric and $q_(*)^(- 2)$ times that metric. Comparison of piecewise smooth path lengths gives completeness of the intrinsic distance, including nonradial paths and the center. Pressures and flux satisfy Section 12.

As $r m' \/ m arrow.r 1$, Eq. (21) puts $A \, B$ both of order $1 \/ \( r^2 L \)$. Each tail in Eq. (19) for the logarithmic integral is bounded by a constant times

$ integral_X^oo frac(d x, x \( log x \)^(3 \/ 2)) = 2 / sqrt(log X) \, #h(2em) X > 1 . $

Yet $m \( r \) tilde.op r \/ \[ 32 G log \( r \/ a \) \] arrow.r oo$. Also $d log N \/ d x = \( lambda \/ 2 \) thin d log L \/ d x + 2 u_r^2 \/ \[ x \( 1 - 2 u_r \) \]$, with integrable remainder. Thus $N tilde.op C L^(lambda \/ 2)$. No constant rescaling normalizes the lapse at infinity. $square.stroked.tiny$

#strong[One instrument on two metrics.] The integrand bound for Eq. (26) gives $sup_(s > 0) D \( s \) lt.eq \( J_S + J_O \) \/ kappa < oo$. Nevertheless $s D \( s \) arrow.r + oo$. Compare this metric with the finite one in Appendix A.1. Any common calibrated gyroscope admits complete turns at all sufficiently large distances in both. All readings diverge here and tend to $a \/ \( 16 G \)$ there. See the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/MetricExamples.lean#L99")[unbounded metric], #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/CompleteSpace.lean#L39")[spatial completeness] and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinExamples.lean#L25")[paired experiments].

#graphic("figures/tail.svg")[Figure 4　Mass and compactness in Eq. (28). The horizontal variable h is the base-ten logarithm of r/a. Mass grows while compactness tends to zero.]
]

#pagebreak()

// 17.1　Finite mass need not give pointwise decay
#sheet(13.2pt,10.7pt,19pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 17.1　Finite mass need not give pointwise decay
]
In the preceding example local curvature decays and the logarithmic integrals are finite while the enclosed mass grows without bound. Conversely, can finite mass ensure pointwise decay? Keep $lambda = 1 \/ 16$ and $x = r \/ a$, and write $m = \( lambda a \/ G \) f \( x \)$. Let $P$ be a smooth monotone step from 0 to 1 with transition on $\( 0 \, 1 \)$ and $P' \( 1 \/ 2 \) = 2$. Section 20.3 gives an explicit expression.

For $j gt.eq 1$ take $R_j = 16^(j + 1)$, $d_j = 2^(- j)$ and $h_j = d_j \/ R_j^2$. Add disjoint thin layers to an initial profile with transition on $\( 7 \, 8 \)$,

$ f \( x \) = P \( x - 7 \) + sum_(j gt.eq 1) d_j P \( \( x - R_j \) \/ h_j \) . $

The sum is locally finite, the mass vanishes near the center and $f lt.eq 2$. The limiting mass is $2 lambda a \/ G$ and $G m \/ r < 1 \/ 6$. At each layer midpoint $x_j = R_j + h_j \/ 2$ we have $f' \( x_j \) = 2 R_j^2$. Since $x_j \/ R_j arrow.r 1$, Eq. (21) gives

$ lim_j a^2 A \( x_j \) = frac(4 lambda, 3) = 1 / 12 \, #h(2em) lim_j a^2 B \( x_j \) = frac(2 sqrt(2) lambda, 3) = sqrt(2) / 24 . $

Here $A \( x_j \)$ denotes the intensity at dimensionless radius $x_j$. In the gaps choose $y_j = 9 R_j$. Then $A \( y_j \) = 0$ and $a^2 B \( y_j \) = O \( y_j^(- 3) \)$. Thus neither local intensity has a limit at infinity. See the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpikesLimit.lean#L67")[two subsequences] and the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpikesLimit.lean#L83")[pointwise counterexample].

== 17.2　Why integrated tails still vanish
On each layer $f'$ is bounded by a constant times $R_j^2$, so both $a^2 A$ and $a^2 B$ are uniformly bounded. Its proper volume is $O \( a^3 R_j^2 h_j \) = O \( a^3 d_j \)$. Since $sum_j d_j = 1$, the layers have finite total contributions to both logarithmic integrals. In the distant gaps the integrals are bounded by a constant times $integral_1^oo x^(- 5 \/ 2) thin d x$. Thus the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Spikes.lean#L106")[all-scale information is finite].

This is consistent with Eq. (26), which integrates over the exterior before taking a supremum over detector scales. The total volume occupied by distant peaks can vanish while peak heights remain bounded away from zero. Section 14.2 uses integrability of the mass derivative, which is why the recovery formula still applies to this profile.
]

#pagebreak()

// 18　A closed universe without time-translation symmetry
#sheet(13.1pt,10.3pt,18.5pt)[
= 18　A closed universe without time-translation symmetry
Take $a > 0$, $0 lt.eq chi lt.eq pi$ and $0 < delta lt.eq 1 \/ 4$. Space is a compact three-sphere without boundary. The coordinate poles are regular. Consider

#numberedeq("29")[$ d ell_4^2 = - N^2 d t^2 + a^2 \( d chi^2 + sin^2 chi thin d Omega^2 \) \, #h(2em) N = 1 + delta tanh \( t \/ a \) cos chi . $]

The spatial metric is fixed in every direction. The global radial assumptions of Section 12 fail because $q$ vanishes at the equator and becomes negative in the southern hemisphere. In detail $r = a sin chi$, $q = cos chi$, $A = a^(- 2)$ and $B = 0$. Therefore

$ D_S \( s \) = 2 pi^2 a^3 s^(- 3) Phi \( s^2 \/ a^2 \) \, quad J_S = pi^3 \/ sqrt(2) \, quad D_O \( s \) = J_O = 0 . $

Put $C_0 = 1 \/ \( 8 pi G a^2 \)$. On the spatial sphere $nabla_i nabla_j N = - \( N - 1 \) h_(i j) \/ a^2$. The field equations give $epsilon.alt = 3 C_0$, three equal pressures $p = C_0 \( - 3 + 2 \/ N \)$ and zero energy flux. Since $3 \/ 4 lt.eq N lt.eq 5 \/ 4$, $\| p \| < epsilon.alt$. The four-dimensional scalar curvature satisfies

$ R_4 = frac(12 - 6 \/ N, a^2) \, #h(2em) \( partial_t R_4 \)_(t = 0) = frac(6 delta cos chi, a^3) . $

At $t = 0$ the spatial gradient vanishes everywhere. Where $cos chi eq.not 0$, every timelike vector differentiates $R_4$ to a nonzero value. A Killing vector must preserve scalar curvature. Thus no everywhere timelike Killing vector exists.

#strong[A direct Killing-equation test.] For a $C^2$ solution write $F \, L$ for the time and radial components at fixed angles. The $chi chi \, t chi \, t t$ equations give

$ L_chi = 0 \, #h(2em) a^2 L_t = N^2 F_chi \, #h(2em) N F_t + F N_t + L N_chi = 0 . $

At $t = 0$, $F_chi$ is independent of $chi$. Differentiate the second equation in $t$. The third gives $F_t = - \( delta \/ a \) cos chi thin F$ on the initial slice. Interchanging mixed derivatives now makes $cos chi thin F_chi + sin chi thin F$ independent of $chi$ there. Differentiating once more in space gives $cos chi thin F = 0$. The time component vanishes on an open part of the slice, precluding an everywhere timelike field.

The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/KillingEquation.lean#L68")[necessary components] follow from the full four-dimensional Killing equation without assuming a spherically symmetric candidate. See also the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/KillingEquation.lean#L98")[direct obstruction], #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Universe.lean#L30")[global space] and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedMetric.lean#L74")[metric component equations].
]

#pagebreak()

// 18.1　Matter supported without an external drive
#sheet(13.2pt,10.7pt,19pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 18.1　Matter supported without an external drive
]
To test whether internal fields can support the geometry (29), let $Y$ take values in the unit three-sphere and put $X = g^(mu nu) partial_mu Y dot.op partial_nu Y$. Choose a constrained matter Lagrangian with multiplier $Lambda$,

$ cal(L) = - 3 C_0 + 1 / 2 Lambda \( 3 - a^2 X \) . $

Map each spatial point to the corresponding point on the unit sphere and make $Y$ independent of time. The pullback metric is $h_(i j) \/ a^2$, hence $X = 3 \/ a^2$ satisfies the multiplier equation. Set $Lambda = 2 C_0 \/ N$. Since $N Lambda$ is spatially constant, the equation for $Y$ reduces to the harmonic map equation for the identity. Embed the unit sphere in Euclidean four-space. Then $Delta_h Y = - 3 Y \/ a^2$, whose tangential projection vanishes.

#strong[Stress check.] Under variation of the inverse metric the volume factor varies by $- 1 / 2 sqrt(\| g \|) thin g_(mu nu) delta g^(mu nu)$. On the constraint surface this gives

$ T_(mu nu) = a^2 Lambda thin partial_mu Y dot.op partial_nu Y - 3 C_0 g_(mu nu) . $

Since $Y$ is time independent, $T \( n \, n \) = 3 C_0$ and the mixed normal-spatial components vanish. Along each unit spatial direction the pressure is $Lambda - 3 C_0 = C_0 \( - 3 + 2 \/ N \)$. This gives precisely the stresses needed in Section 18. The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Matter.lean#L71")[internal field equations] and the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Stress.lean#L77")[stress variation] are checked separately.

== 18.2　Relation to global calibration
The constrained field and metric are consistent with each other. This tests logical compatibility. We claim neither perturbative stability nor a model of the actual matter content of the universe.

For the uniqueness question alone one may set $delta = 0$, so $N = 1$. With the unconstrained Lagrangian $cal(L) = - a^2 C_0 X$ the same map gives $epsilon.alt = 3 C_0$ and $p = - C_0$. The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedCounterexample.lean#L67")[constant-lapse variant] retains the same spatial curvature and information curves. This separates two questions. Does fixed space force time-translation symmetry? Do the available instrument standards select a unique total on the universe?
]

#pagebreak()

// 19　Why calibration on a closed space is nonunique
#sheet(12.1pt,6.4pt,11pt)[
= 19　Why calibration on a closed space is nonunique
Without exterior circular orbits one can use freely falling pairs to probe sectional curvature. Choose orthonormal tangent vectors $e_2 \, e_3$ and set $U_plus.minus = Gamma \( n plus.minus v e_2 \)$. Write $T \( U \) = R \( e_3 \, U \, e_3 \, U \)$, taking relative acceleration to be minus curvature times separation. Bilinearity and zero extrinsic curvature give

#numberedeq("30")[$ k_T = 1 / v^2 (frac(T \( U_(+) \) + T \( U_(-) \), 2 Gamma^2) - T \( n \)) . $]

The resulting $r^3 k_T \/ \( 2 G \)$ agrees with Eq. (23) on the common domain. In the closed universe (29),

$ m \( chi \) = frac(a, 2 G) sin^3 chi . $

It vanishes at both regular centers and peaks at the equator. For every nonnegative cluster in Section 12, $sup m$ and total variation $integral \| d m \|$ along the radius both give $M$ of Eq. (24). Across the full three-sphere,

#numberedeq("31")[$ sup m = frac(a, 2 G) \, #h(2em) integral \| d m \| = a / G \, #h(2em) lim_(s arrow.r oo) s D_O \( s \) = 0 . $]

All convex combinations of the first two prescriptions agree on standards and yield an interval of strictly positive finite constants on this universe. For comparison, proper matter energy is $3 pi a \/ \( 4 G \)$. Selecting one operational quantity as the unique total requires an additional experiment or dynamical law.

== 19.1　Would the complete information curves suffice?
Put $V_(*) = lim_(s arrow.r oo) s^3 \( D_S + D_O \)$. Monotone convergence identifies it with the sum of the volumes where each channel is nonzero. Any nonempty cluster of Section 12 has $m > 0$ at all sufficiently large radii, hence $k_T > 0$ and at least one nonzero channel there. Thus $V_(*) = oo$. Flat vacuum gives zero. Equation (29) gives $V_(*) = 2 pi^2 a^3$.

Only when $V_(*) < oo$, add $alpha V_(*)^(1 \/ 3) \/ G$ to the order-channel expression in Eq. (24). Every $alpha > 0$ agrees with all cluster instruments and the flat zero, yet gives a different positive finite value $alpha \( 2 pi^2 \)^(1 \/ 3) a \/ G$ on the sphere. The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/CalibrationFreedom.lean#L26")[agreement theorem] and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/CalibrationFreedom.lean#L78")[nonuniqueness proof] show that these requirements do not select $alpha$.

#graphic("figures/closed.svg")[Figure 5　Enclosed mass, running maximum and cumulative variation from pole to pole. The curves separate beyond the equator. Ordinates are scaled by G/a.]
]

#pagebreak()

// 20　Limits on sign and spatial convergence
#sheet(13pt,10pt,17.9pt)[
= 20　Limits on sign and spatial convergence
== 20.1　When the matter sign is unrestricted
Flat vacuum has $A = B = m = 0$ and the continuous calibration of Section 13 gives zero. For a nonempty example in a larger stress model take $m = - mu f \( r \)$ with $mu > 0$ and smooth nondecreasing $f$ vanishing near the center and equal to one outside a finite radius. Set $q^2 = 1 - 2 G m \/ r$ and use the first relation in Eq. (22) to determine $N$. The field equations give

$ epsilon.alt = frac(m', 4 pi r^2) \, #h(2em) p_r = 0 \, #h(2em) p_T = frac(epsilon.alt thin G m, 2 \( r - 2 G m \)) . $

This is a smooth anisotropic stress solution with no radial energy flux. Both $J$ values are finite and constant, yet the exterior tidal calibration (30) gives $- mu$. It violates the weak energy condition and cannot be realized by ordinary particles on circular orbits. Excluding it requires a matter restriction. See #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Boundaries.lean#L45")[flat vacuum] and the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Sign.lean#L135")[negative-mass stress solution].

== 20.2　A translation-invariant noncompact system
Take the spacetime metric $- d t^2 + d z^2 + a^2 d Omega^2$, $z in bb(R)$. The principal sectional curvatures are $a^(- 2) \, 0 \, 0$, giving $A = 1 \/ \( 3 a^2 \)$ and $B = sqrt(2) \/ \( 3 a^2 \)$. The field equations give $epsilon.alt = C_0$, $p_z = - C_0$, $p_perp = 0$ with $C_0 = 1 \/ \( 8 pi G a^2 \)$. The angular identity map to the unit two-sphere with $cal(L) = - a^2 C_0 X \/ 2$ realizes this stress. Space is complete and the dominant energy condition holds.

Both intensities are positive constants, so both curves in Eq. (18) are infinite at every positive scale. The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/RoundExamples.lean#L69")[complete cylinder] shows that fixed geometry alone does not imply spatial integrability of information.

Every intrinsic local scalar respecting translations is constant along $z$. More generally take a nonnegative translation-invariant measure on space. Split space into $\[ n \, n + 1 \) times S^2$ for $n in bb(Z)$. Every slab has the same measure, so countable additivity forces a total of zero or infinity. Such a #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Matter.lean#L119")[measure] cannot give a finite nonzero total for every fixed space. General nonlocal gravitational energy need not have this additivity.

#strong[Scope of the examples.] Section 17 has no real instrument limit even with nonnegative matter, completeness, finite $J$ values and uniformly bounded readings. The negative example relaxes the matter sign. The cylinder tests countable additivity. Section 19 gives nonuniqueness on a compact space. Each example addresses its own hypotheses.
]

#pagebreak()

// 20.3　Procedures using successively larger finite regions
#sheet(12.9pt,9.4pt,17pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 20.3　Procedures using successively larger finite regions
]
#statement[#strong[Proposition 6.] Suppose a deterministic procedure uses physical data in a bounded region at each step and converges to the correct mass on every standard of Section 13. Some smooth cluster has two finite logarithmic information integrals but a subsequence of outputs tending to positive infinity. The region may depend on the input and step.]

#strong[Proof.] Write $m = \( lambda a \/ G \) f$ with $lambda = 1 \/ 16$. Set $P \( t \) = 0$ for $t lt.eq 0$ and $P \( t \) = 1$ for $t gt.eq 1$, using $\[ 1 + exp \( 1 \/ t - 1 \/ \( 1 - t \) \) \]^(- 1)$ in between. For $R_j = 16^j$ and arbitrary $e_j in { 0 \, 1 }$ take

$ f \( x \) = P \( x - 7 \) + sum_(j gt.eq 1) e_j P (frac(log \( x \/ R_j \), log 8)) . $

Use $f = 0$ near the center. Layers are disjoint, $f = O \( 1 + log x \)$, $x f'$ is bounded and $G m \/ r < 1 \/ 6$. By Eq. (21) both intensities are eventually bounded by a constant times $\( 1 + log x \) \/ x^3$, giving finite $J$ values. With a normalized central clock, outer changes do not affect interior data.

Choose the bits in stages. At stage $k$ append enough ones, temporarily filling the rest with zeros, to make the standard mass exceed $2 k lambda a \/ G$. By convergence a later step gives output above $k lambda a \/ G$. Extend the frozen prefix to cover its entire observation region, retaining all the appended ones. Make future changes only farther out. The final solution preserves every selected reading and has infinite output limsup. $square.stroked.tiny$

== 20.4　Locality and selection in Lean
On binary sequence space let $A_i \( e \)$ be the output at step $i$. Locality means that for each $e \, i$ some finite ball suffices for equality of all data there to imply the same output. For these profiles a sufficiently long common prefix suffices. In fixed positive mass units set

$ U_k = { e : exists thin i > k \, med A_i \( e \) > k } . $

Locality makes $U_k$ open. Every finite prefix extends to a compact-source standard of mass greater than $k$. By correctness this extension belongs to $U_k$, so $U_k$ is dense. The Baire category theorem gives an element common to all $U_k$. Choosing successively later steps gives a subsequence tending to positive infinity. See #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalData.lean#L125")[extension to a standard], #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteObserver.lean#L73")[diagonal selection] and the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteObserver.lean#L87")[proof of Proposition 6].

Both proofs realize smoothness, finite information and unbounded outputs on one solution. A procedure may be correct on compact sources while lacking a finite limit for some wider inputs. Section 15.5 uses an infinite sequence and gives no such universal guarantee.
]

#pagebreak()

// 21　Part I conclusions and scope of the tests
#sheet(12.6pt,8.6pt,15.4pt)[
= 21　Part I conclusions and scope of the tests
== 21.1　The dynamical content of conservation
There are two logical levels. The first equality in Eq. (1) holds for any orthogonal projection. The dynamical result requires a separate proof that the process preserves the norm of the signal. In the inverse direction Theorem 2 gives a response family and an exact parameter range for which preservation of each of three input totals certifies a unitary channel in equal dimensions. Equation (12) gives a finite-precision guarantee. No time-translation group is specified in advance.

Fixing the spatial metric fixes Eq. (18) scale by scale and allows Eq. (24) to establish strict conservation of finite mass. Constancy of every four-dimensional metric component is a stronger requirement that fails in Eq. (29).

== 21.2　Conservation, finiteness, sign and uniqueness
In Section 12 the energy unit comes from weak-field inertia. The sign depends on the matter and orbital conditions. Equation (25) gives necessary and sufficient tests for finiteness. Equation (28) allows unbounded mass even when both logarithmic information integrals are finite positive constants. Equation (31) exhibits different global assignments consistent with the same standards.

Thus temporal conservation of structural information alone cannot ensure a unique, finite, strictly positive total energy including gravity for every isolated system with fixed space. Any additional physical principle must specify what it measures on the noncompact positive-density example and how to distinguish extensions on a universe without boundary.

== 21.3　How to audit the implication
First define the quantities separately. Curvature response gives $D_t$, local orbital or tidal experiments define $cal(R)_t$, and the matter and geometry integral gives $E_t$. Second establish agreement at one time. Weak-field standards calibrate the instruments and the field equations and scale limit link the independent readings. Third use conservation across times. Only here are $D_t$ and $D_(t_0)$ compared. Fourth test boundedness and a nonzero reading to obtain a unique positive real value.

The bound in Section 15.5 is no finite-sample confidence interval. It requires error control along an unbounded sequence of scales. Changing the matter model, dropping spherical symmetry or adopting another extension rule requires a new proof that the local calibration agrees with the scale limit. Conservation alone cannot supply that step.

Appendix D shows why proportionality across similar static clusters does not prescribe evolution. Expansion also involves speed, pressure and flux. A conserved sum alone supplies no universal energy--size law.
]

#pagebreak()

// 21.4　An alternative matrix proof of Theorem 2
#sheet(12.9pt,10pt,17.9pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 21.4　An alternative matrix proof of Theorem 2
]
Section 5 uses majorization and an isometric dilation. A second formal proof works directly with an arbitrary finite Kraus family. The maximally mixed test has already given unitality. Expand and sum with $Z_a = cal(E) \( X \) K_a - K_a X$ to obtain

#numberedeq("32")[$ sum_a Z_a Z_a^dagger = cal(E) \( X X^dagger \) - cal(E) \( X \) cal(E) \( X \)^dagger . $]

For $X = D \, P_(+)$, Eq. (8) gives identical spectra and in particular equal purities. Trace preservation makes the trace on the right zero. The trace on the left is a sum of nonnegative squares, so every $Z_a = 0$. Taking adjoints for these two self-adjoint inputs and combining the relations gives commutation of each $K_a^dagger K_b$ with both $D$ and $P_(+)$.

Commutation with the simple-spectrum $D$ forces a diagonal matrix. Commuting also with $P_(+)$, whose entries are all $1 \/ d$, forces equal diagonal entries. Thus every $K_a^dagger K_b$ is scalar. Choose a nonzero $K_a$. Then $K_a^dagger K_a = lambda I$ with $lambda > 0$, so division by $sqrt(lambda)$ gives a unitary. All $K_b$ are multiples of it and trace preservation gives the same unitary conjugation. See #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L101")[Eq. (32)], the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L124")[intertwining relations] and the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L158")[commutant proof].

== 21.5　What the formal proofs establish
The quantum proofs begin with operator and Hilbert basis conditions or with finite complex matrices. For finite channels Lean starts with linearity, complete positivity and trace preservation. It applies the map to half of an unnormalized maximally entangled state, factors the positive matrix and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L63")[constructs a Kraus representation]. The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/ExtensionProof.lean#L72")[dilation proof] and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L751")[matrix proof] give separate derivations. The stability proof includes the trace norm estimate with finite ancillas and the supremum over ancilla dimensions.

The gravitational inputs are the metric functions, regularity, matter restrictions and field equation components of Section 12. The formalization checks frame differentiation, coordinate changes, nonnegative integrals, limits, local measurement equations and counterexamples. The choice of physical model, empirical adequacy of the instrument rules and interpretation of the common radial limit as total energy require physical judgment and experiments.

Kernel checking establishes validity relative to each declaration\'s stated premises. A dependency audit can detect specified forbidden dependencies. Names and call graphs alone cannot establish equivalence of physical concepts. Appendices B and C give proof entry points and the replay record.
]

#pagebreak()

// 22　From spatial patterns to prediction experiments
#sheet(13.2pt,10.8pt,18.5pt)[
= 22　From spatial patterns to prediction experiments
Part I splits a structural signal by an orthogonal projection. Appendix D.8 identifies a difficulty. One direction of a compact space can lengthen without external exchange, increasing both spatial curvature readings. In the flat radiation model of D.10 both readings vanish throughout an evolution in which the gravitational mass of a sphere changes. Renormalizing curvature alone can miss information about motion.

== 22.1　Three separate questions
#strong[Measurement.] An observer predicts which of two equally likely preparations was used, based on a real score. First restrict the observer to tests invariant under a chosen physical symmetry. Then measure how much predictable structure remains. Both optimal gains have the same unit of squared loss. The symmetry, the preparations and the full set of accessible observables specify the experiment.

#strong[Conservation.] Isolation concerns exchange with the exterior. The proof also asks whether observations at two epochs can simulate one another. Reversible closed quantum dynamics and complete gravitational data with unique reversible Cauchy development meet corresponding conditions. Partial records require a separate test.

#strong[Reconstruction.] Let $I$ collect arbitrarily many invariant labels and let $L$ be the current system size. A single-valued relation $E = F \( I \, L \)$ exists exactly when any two events with equal inputs give equal target readings. This #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L93")[factorization criterion] leaves the choice of energy experiment open. Section 30 tests the criterion within a single cosmological history.

== 22.2　Scope
We set the speed of light to one and retain Newton's constant. Static means that proper lengths in every spatial direction remain fixed in the orthogonal spaces of a specified comoving congruence. Clock rates may vary in time and position. Each use of a total will specify the surface family, the limit at an end, or the summation rule covering a whole slice.

For instance, two light beams can have different spectra. A common change of coordinates preserves the spectral data. Recording only photon counts can give identical records for distinct spectra. The protocol must say whether previously distinguishable preparations can still be distinguished later.
]

#pagebreak()

// 23　One prediction gain for symmetry and order
#sheet(13.35pt,11.8pt,20.18pt)[
#metadata("predict") <predict>
= 23　One prediction gain for symmetry and order
The label $Z = plus.minus 1$ has equal prior probabilities. Two normalized positive functionals $omega_plus.minus$ describe the preparations. Use the real space of self-adjoint observables in quantum theory, or bounded measurable real functions in the classical case. The score $A$ estimates the label. Write $mu = \( omega_(+) + omega_(-) \) \/ 2$ and define

#numberedeq("33")[$ L \( A \) = 1 / 2 \( omega_(+) \( A \) - omega_(-) \( A \) \) \, quad Q \( A \) = mu \( A^2 \) \, quad J \( A \) = 2 L \( A \) - Q \( A \) . $]

Always predicting zero incurs unit loss. The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/States.lean#L39")[mean squared loss] after a measurement is

$ 1 - J \( A \) = 1 / 2 omega_(+) \( \( 1 - A \)^2 \) + 1 / 2 omega_(-) \( \( 1 + A \)^2 \) gt.eq 0 . $

Thus $J$ is the reduction in loss. The expectations can be estimated on independent samples. For noncommuting observables, use separate copies to estimate the cross moment $B \( C \, A \) = mu \( C A + A C \) \/ 2$, or polarize $Q \( C + A \)$.

Explicitly, $2 B \( C \, A \) = Q \( C + A \) - Q \( C \) - Q \( A \)$. The residual gain requires separate estimates of three second moments and a label mean. It does not assign simultaneous values to two noncommuting scores on the same run.

== 23.1　Two independent optimizations
Write $cal(A)$ for the additive group of admissible scores. Choose physically relevant transformations and let $V$ be the subgroup of scores fixed by all of them. Symmetry information is the best gain using those scores. Order information tests the signal left after fitting a symmetric predictor. Define

#numberedeq("34")[$ S_V = sup_(C in V) J \( C \) \, quad O_V = inf_(C in V) sup_(A in cal(A)) { 2 \[ L \( A \) - B \( C \, A \) \] - Q \( A \) } . $]

The outer fit selects a symmetric template. The inner test measures the remaining signal. This #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L70")[residual experiment] requires no prior value of a total. Here “order” is structure missed by the symmetric templates. Directional arrangements or phase coherence may contribute to it. No general monotone relation with thermodynamic entropy is implied.
]

#pagebreak()

// 23.2　Decomposition and constraints across scales
#sheet(13.2pt,10.8pt,18.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 23.2　Decomposition and constraints across scales
]
#statement[#strong[Theorem 7 (decomposition of optimal gain)]　Let $I = sup_(A in cal(A)) J \( A \)$. For every additive subgroup $V$ we have $S_V + O_V = I$. Both terms are nonnegative and $0 lt.eq I lt.eq 1$. The symmetry being tested can change while the preparations stay fixed.]

#strong[Proof.] The zero score gives a lower bound and squared loss gives an upper bound. Expanding the cross moment yields

$ 2 \[ L \( A \) - B \( C \, A \) \] - Q \( A \) + J \( C \) = J \( C + A \) . $

For each $C$, translation is a bijection of the full score space. The inner optimum plus $J \( C \)$ therefore equals $I$. Taking the infimum over templates gives the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L113")[decomposition]. The residual predictor can always choose zero, so its optimal gain is nonnegative. Each term was defined by a separate optimization, and neither optimum needs to be attained. The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L115")[bounds] also hold for a quadratic form with null directions.

== 23.3　What finer resolution adds
Suppose a finer measurement enlarges the score class from $V$ to $W$. Restrict the inner search in Eq. (34) to $W$ and call the resulting gain $Delta \( V \, W \)$. The same translation argument gives

#numberedeq("35")[$ S_W = S_V + Delta \( V \, W \) \, quad O_V = O_W + Delta \( V \, W \) \, quad Delta \( V \, W \) gt.eq 0 . $]

Thus $U subset.eq V subset.eq W$ implies $Delta \( U \, W \) = Delta \( U \, V \) + Delta \( V \, W \)$. This is a #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L127")[constraint across scales] when experiments refine one another. The increments along any finite nested chain sum to at most one. The bound does not control how much spatial volume lies far away. Instruments at two arbitrary wavelengths need not be nested. Section 27 treats spatial integration separately.

Summing the nonnegative increments along $V_0 subset.eq dots.h.c subset.eq V_n$ gives

$ sum_(j = 1)^n Delta \( V_(j - 1) \, V_j \) = S_(V_n) - S_(V_0) = O_(V_0) - O_(V_n) . $

This relation can be tested one step at a time. If both parts increase, check whether the preparations, the full score class or the unit of loss changed.
]

#pagebreak()

// 23.4　When the optima are orthogonal projections
#sheet(13.2pt,10.8pt,18.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 23.4　When the optima are orthogonal projections
]
On a real linear score space the bilinear form $B$ has quadratic form $Q$. For every real $t$ we have $1 - 2 t L \( A \) + t^2 Q \( A \) gt.eq 0$. If the second moment vanishes, the linear term must vanish. Otherwise minimizing the quadratic gives $\| L \( A \) \|^2 lt.eq Q \( A \)$. The label functional thus descends to the quotient by null directions and extends continuously to its completion. Let $j$ map scores into this real Hilbert space.

Riesz representation gives a unique vector $d$ with $L \( A \) = chevron.l d \, j A chevron.r$. Assume $K = overline(j V)$ is a closed linear subspace. Completing the square gives

#numberedeq("36")[$ J \( A \) = norm(d)^2 - norm(d - j A)^2 \, quad \( S_V \, O_V \) = \( norm(P_K d)^2 \, norm(P_(K^perp) d)^2 \) . $]

Density in the full space yields $I = norm(d)^2$. On the symmetric class, orthogonality reduces the first optimization to approximation of a projection. Theorem 7 then gives the second value. The Lean #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Projection.lean#L82")[representation theorem] starts with a dense realization and a continuous linear functional. The preceding paragraph gives the boundedness argument for the quotient construction. The general optimization theorem needs neither of these data.

Indeed, when $j C in K$,

$ norm(d - j C)^2 = norm(P_(K^perp) d)^2 + norm(P_K d - j C)^2 . $

Since $j V$ is dense in $K$, the second term can be arbitrarily small. Even if no instrument realizes the projection directly, a sequence of admissible scores can approach the same supremum.

== 23.5　What the experiment calls symmetric
If the action preserves the average preparation and averaging projects onto the closure of the invariant scores, the projection in Eq. (36) agrees with the group average in Part I. Without an invariant average preparation, equal group weights need justification. Distances must use the second moments of the observations.

Identical preparations give zero optimal gains even if each has complex internal structure. Conversely, different patterns can be distinguished by a rotation invariant if their radial profiles differ. The two readings measure identifiable structure in the specified task. A null reading cannot diagnose the absence of matter.
]

#pagebreak()

// 24　Dynamics preserving the predictive gain
#sheet(13.2pt,10.8pt,18.5pt)[
= 24　Dynamics preserving the predictive gain
#statement[#strong[Theorem 8 (processing and conservation)]　Write $P \, Q$ for two experiments at earlier and later epochs and $q$ for a second moment. Suppose each later score $b$ has an earlier simulation $f \( b \)$ such that]

$ L_P \( f \( b \) \) = L_Q \( b \) \, #h(2em) q_P \( f \( b \) \) lt.eq q_Q \( b \) . $

Then $I_Q lt.eq I_P$. If a simulation also exists in the opposite direction, any two symmetric score classes $V \, W$ satisfy

$ S_V \( P \) + O_V \( P \) = S_W \( Q \) + O_W \( Q \) . $

#strong[Proof.] By Eq. (33) a simulated score has at least the gain of the original. Taking a supremum gives the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L136")[processing inequality]. Apply it in the opposite direction and use Theorem 7 to obtain #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L145")[conservation]. The two simulations need not be inverse functions. The proof assumes no invariance of a structural norm.

== 24.1　When simulation is available in only one direction
For any candidate score the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L152")[loss decomposes exactly] as

$ I_P - J_Q \( b \) = \[ I_P - J_P \( f \( b \) \) \] + \[ q_Q \( b \) - q_P \( f \( b \) \) \] . $

The first term is the shortfall of the simulated score from the earlier optimum. The second is the extra second moment removed by simulation. Both are nonnegative. Conservation holds exactly when for every $epsilon.alt > 0$ a single candidate makes both terms smaller than $epsilon.alt$. Necessity follows by approaching the later supremum. Conversely the sum can then be made arbitrarily small, so the later supremum is at least the earlier one. This #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Optimum.lean#L45")[equality criterion] covers measurements attaining the optimal value only in a limit.

An instrument retaining only a constant independent of the preparation erases the label signal. Coarse graining within an isolated system may have precisely this effect.

For example, changing the symmetry class while retaining the optimum can change the symmetry gain. Theorem 7 only requires

$ S_W \( Q \) - S_V \( P \) = - \[ O_W \( Q \) - O_V \( P \) \] . $

Section 26 gives an experiment that exchanges the two components exactly.
]

#pagebreak()

// 24.2　Quantum observables and gravitational Cauchy data
#sheet(13.2pt,10.8pt,18.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 24.2　Quantum observables and gravitational Cauchy data
]
#strong[Quantum systems.] Let the pullback $alpha$ from later to earlier observables be a unital star-algebra isomorphism. Evolve both states as $omega_(plus.minus \, t) = omega_(plus.minus \, 0) compose alpha$. The identity $alpha \( A^2 \) = alpha \( A \)^2$ transports the label mean and the second moment of a self-adjoint score. The inverse isomorphism supplies the reverse simulation, proving #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/States.lean#L86")[conservation]. In particular $alpha \( A \) = U^dagger A U$ works for any unitary. Each pair of epochs can use a different operator. No group depending only on time differences is required. The proof imposes no dimension bound on the underlying Hilbert space and applies to algebras of bounded observables.

#strong[Classical gravity.] Let $cal(H)$ be a space of physical solutions modulo gauge equivalence, with two probability measures for the preparations. Complete data include the spatial metric, extrinsic curvature, matter data and all retained gravitational degrees of freedom. Suppose that at both epochs evaluation $e_t : cal(H) arrow.r X_t$ is a measurable equivalence. Pull any bounded measurable score back by $e_t$. The pushforward integration formula applies to the score and its square. The sums at both epochs therefore equal the same optimum on solution space.

For either preparation measure $nu$ and any bounded measurable score $A$, the identity is

$ integral_(X_t) A^k thin d \( e_t \)_(*) nu = integral_(cal(H)) \( A compose e_t \)^k thin d nu \, #h(2em) k = 1 \, 2 . $

Composition with the inverse realizes any score on solution space as a present score. Each direction supplies one of the inequalities in Theorem 8.

This #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Histories.lean#L22")[history-space theorem] treats compact and noncompact slices alike. Probabilities are normalized over preparations, with no normalization of spatial volume. The interpretation requires an appropriate well-posed initial value problem and measurable structure. Maximal globally hyperbolic development in general relativity provides context \[27\]. Global well-posedness of the Einstein equations is outside the Lean proof.

#strong[Joint experiments.] A bijection of classical records with a different unitary at each record gives the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Joint.lean#L33")[same result] on an algebra of operator-valued functions. Both preparations may be correlated. This example specifies no general dynamics of quantum gravity.
]

#pagebreak()

// 24.3　Two events test the completeness of a record
#sheet(13.2pt,10.8pt,18.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 24.3　Two events test the completeness of a record
]
If an entire solution is always available as a record, a change of equivalent coordinates on solution space preserves predictive power. For this result to be a physical statement about evolution, corresponding records must actually be accessible at the given epochs. Some spacetimes lack a global Cauchy surface. In a spacetime with a horizon, retaining only exterior observations can also change the task.

Take two possible early data sets $x \, y$. Use their point distributions as the two preparations. For $x = y$ the label is unpredictable. For $x eq.not y$, if scores can separate the two points, choose $A \( x \) = 1 \, A \( y \) = - 1$ to attain zero loss. Hence

$ I \( delta_x \, delta_y \) = cases(delim: "{", 0 & x = y \,, 1 & x eq.not y .) $

For any record map $r$, this value is preserved for every pair precisely when $r$ is injective. A merger of two points exhibits unit loss. An injection preserves whether the points coincide. The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Histories.lean#L79")[Lean proof] uses real functions on arbitrary sets. For general probability spaces, a set-theoretic injection need not have a measurable inverse.

The quantifier “every pair” matters. A recorder can merge events three and four while preserving events one and two. Testing three against four reveals the loss. Testing one against two misses it entirely. Success for one experiment cannot certify that all degrees of freedom were recorded.

== 24.4　Why a reference matters
A statistic of just one point invariant under every bijection is #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Histories.lean#L94")[constant], as seen by interchanging any two points. This quantifier ranges over all bijections. The realizable dynamics in a particular theory of gravity may form a much smaller class and allow other nontrivial invariants.

The preparations may be controlled initial states of one experiment, or an actual state and a theoretically selected reference. Different choices generally give different numbers. Postulating a uniform probability on an infinite space or a normalized identity density operator in infinite dimension may leave the proposed experiment undefined.
]

#pagebreak()

// 25　A maximally mixed reference
#sheet(13.2pt,10.8pt,18.5pt)[
= 25　A maximally mixed reference
In finite dimension there is a reference fixed by every unitary. Put $tau = 1 \/ d$ and use the density matrix $rho$ and the maximally mixed state $tau upright(bold(1))$ as the two preparations. Write the total gain as $I_(upright(t r)) \( rho \)$. Only the first preparation needs to be varied. To test an unknown channel, use the same standard reference at its input and output.

If the eigenvalues of $rho$ are $p_i$, then

#numberedeq("37")[$ I_(upright(t r)) \( rho \) = sum_i f_tau \( p_i \) \, #h(2em) f_tau \( x \) = frac(\( x - tau \)^2, 2 \( x + tau \)) . $]

In an eigenbasis let $B_(*)$ have diagonal entries $\( p_i - tau \) \/ \( p_i + tau \)$ and zero off-diagonal entries. For every self-adjoint matrix $A$ the cross moment satisfies $B \( B_(*) \, A \) = L \( A \)$. Consequently

$ J \( B_(*) \) - J \( A \) = Q \( A - B_(*) \) gt.eq 0 . $

The optimization covers all self-adjoint matrices. Allowing off-diagonal scores gives no improvement. Substituting the optimizer and rotating back gives the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Spectrum.lean#L105")[spectral formula]. The two parts for any additive subgroup #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/ThreeStates.lean#L49")[sum] to (37).

Writing the cross moment in matrix entries explains why the off-diagonal terms drop out,

$ B \( B_(*) \, A \) = 1 / 2 sum_i \( p_i + tau \) frac(p_i - tau, p_i + tau) A_(i i) = 1 / 2 sum_i \( p_i - tau \) A_(i i) . $

The reference has full rank, so no alternative inverse is needed even when a preparation probability vanishes.

== 25.1　Relation to estimation theory
For two commuting preparations, replace the uniform weights by the probabilities of the second distribution and omit terms on which both vanish. The result is half the triangular discrimination. Quadratic loss, binary experiments and optimal observables have established theories \[24--26\]. We apply these tools to the allocation and conservation of gain across symmetry classes. The processing inequality for two transported preparations does not apply directly to the fixed-reference experiment unless the process also preserves the reference.
]

#pagebreak()

// 25.2　An exact test with three inputs
#sheet(13.35pt,11.49pt,19.66pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 25.2　An exact test with three inputs
]
#statement[#strong[Theorem 9 (three-state prediction test)]　Let input and output have the same finite dimension and let $cal(E)$ be completely positive and trace preserving. Preservation of (37) separately on the three inputs in (5) is equivalent both to unitary conjugation and to preservation of (37) on all inputs.]

#strong[Proof.] The maximally mixed state has zero gain. All terms in (37) are nonnegative with strictly positive denominators. Zero output gain forces every eigenvalue to equal $tau$. The channel fixes the maximally mixed state and linearity gives $cal(E) \( upright(bold(1)) \) = upright(bold(1))$.

For another input write $p$ for the decreasing input spectrum and $z$ for the decreasing output spectrum. Summing squared moduli of Kraus matrix entries over the channel index in the two eigenbases gives a doubly stochastic matrix. Thus $p succ z$. Subtraction gives

#numberedeq("38")[$ f_tau \( x \) - f_tau \( y \) - f'_tau \( y \) \( x - y \) = frac(2 tau^2 \( x - y \)^2, \( x + tau \) \( y + tau \)^2) . $]

Since $f'_tau \( y \) = 1 \/ 2 - 2 tau^2 \/ \( y + tau \)^2$ increases with $y$, summation by parts gives $sum_i f'_tau \( z_i \) \( p_i - z_i \) gt.eq 0$. If the gains agree, every term on the right of (38) vanishes, so #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Rigidity.lean#L36")[the spectra agree].

To see the sign explicitly, set $h_j = sum_(i = 1)^j \( p_i - z_i \)$. Majorization gives $h_d = 0$ and nonnegative remaining partial sums. Then

$ sum_i f'_tau \( z_i \) \( p_i - z_i \) = sum_(j = 1)^(d - 1) h_j [f'_tau \( z_j \) - f'_tau \( z_(j + 1) \)] . $

Each term on the right is nonnegative. Even with repeated output eigenvalues, the positive coefficient in (38) forces entrywise agreement.

All three inputs therefore retain their purity. The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L262")[purity test] of §5 yields one common unitary conjugation. Conversely, unitary conjugation preserves every spectrum, so (37) gives the claim. The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/ThreeStates.lean#L28")[full proof] uses exact equality. The error bounds in §§7--9 concern a different statistic and cannot be transferred directly.
]

#pagebreak()

// 25.3　What is missing between two levels
#sheet(13.2pt,10.8pt,18.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 25.3　What is missing between two levels
]
In a two-level system of fixed size prepare the two basis states $rho_0 \, rho_1$. They have the same spectrum. Thus for any chosen symmetry subgroup, even with independently chosen observation classes,

$ I_(upright(t r)) \( rho_0 \) = I_(upright(t r)) \( rho_1 \) = 1 \/ 3 . $

Choose an independently specified energy observable $H = "diag" \( e_0 \, e_1 \)$ with $e_0 eq.not e_1$. The mean energies are $e_0 \, e_1$, respectively. A single-valued function reading only total gain and size would have to return two different values at one input.

The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Levels.lean#L53")[obstruction] applies to any state label invariant under all unitary conjugations, including an array of arbitrarily many such labels. The swap matrix only establishes that the inputs lie in the same orbit. There is no claim that $H$ generates the swap or that the energy of a given isolated system changes with time. The relative orientation of state and energy observable is physical information absent from the spectrum of the state alone.

== 25.4　A noncommuting complex example
Take the density matrices

$ P = 1 / 4 mat(delim: "(", 3, 1; 1, 1) \, #h(2em) Q_0 = 1 / 5 mat(delim: "(", 2, i; - i, 3) . $

Set $mu = \( P + Q_0 \) \/ 2 \, med Delta = \( P - Q_0 \) \/ 2$. Solving $mu A + A mu = 2 Delta$ gives

$ A = 1 / 350 mat(delim: "(", 97, 95 - 64 i; 95 + 64 i, - 157) . $

The same #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Optimum.lean#L11")[squared difference identity] yields optimal gain $81 \/ 350$. The symbolic program in Appendix C separately checks these specific matrices, the optimum and a simultaneous rotation.

One more trace checks optimality. The normal equation and cyclicity give

$ "Tr" \( mu A^2 \) = "Tr" \( Delta A \) = J \( A \) . $

Thus the reading follows from the preparation matrices without assigning a simultaneous eigenbasis to two incompatible states.
]

#pagebreak()

// 26　Reading the two parts separately
#sheet(12.7pt,9pt,15pt)[
= 26　Reading the two parts separately
Consider a repeatable experiment with four outcomes. Prepare an equiprobable label $z = plus.minus 1$. The detector selects an arm $i = 1 \, 2$ uniformly, then gives a sign $y = plus.minus 1$. The two contrasts $u_1 = u \, u_2 = v$ have absolute values at most one. The conditional probabilities are

$ p_z \( i \, y \) = 1 / 4 \( 1 + z y u_i \) . $

The symmetry operation interchanges only the two signs in the second arm. An invariant predictor must therefore assign them the same value. Both outcomes in the first arm remain individually accessible.

#graphic("figures/analyzer.svg")[Figure 6　Four outcomes. Solid lines retain two separate scores. Dashed lines group the outcomes of the second arm into one class.]

Assign values $a \, b \, c \, d$ in order to the four outcomes. Completing the square gives

$ J = frac(u^2 + v^2, 2) - frac(\( a - u \)^2 + \( b + u \)^2 + \( c - v \)^2 + \( d + v \)^2, 4) . $

Without restriction all four squares can vanish simultaneously. Under $c = d$ the optimal common value is zero. Theorem 7 gives

#numberedeq("39")[$ S = u^2 / 2 \, #h(2em) O = v^2 / 2 \, #h(2em) I = frac(u^2 + v^2, 2) . $]

These #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Analyzer.lean#L72")[readings] allow a test of conversion. Keep the scoring rule fixed and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Analyzer.lean#L104")[exchange the arms] of both preparations. The two parts switch places and the total remains unchanged.

For $u = 4 \/ 5 \, med v = 3 \/ 5$ the first readings are $\( S \, O \) = \( 8 \/ 25 \, 9 \/ 50 \)$. The exchanged readings are $\( 9 \/ 50 \, 8 \/ 25 \)$. Both totals are $1 \/ 2$. Erasing the signs in both arms instead gives identical uniform arm distributions for both preparations and the total falls to zero.
]

#pagebreak()

// 26.1　From instrument inputs to dimensionless information
#sheet(13.2pt,10.8pt,18.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 26.1　From instrument inputs to dimensionless information
]
Given independently measured nonnegative dimensionless inputs $x \, y$, set the detector to

$ u = sqrt(frac(x, 1 + x + y)) \, #h(2em) v = sqrt(frac(y, 1 + x + y)) . $

Denote the experiment by $cal(P) \( x \, y \)$ and its optimal total gain by $i \( x \, y \)$. Both preparations give valid probabilities. By (39),

#numberedeq("40")[$ i \( x \, y \) = frac(x + y, 2 \( 1 + x + y \)) < 1 / 2 \, #h(2em) cal(D) \( i \) = frac(2 i, 1 - 2 i) \, #h(2em) cal(D) \( i \( x \, y \) \) = x + y . $]

Thus the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Calibration.lean#L66")[total alone] recovers the sum. If both parts are read, (39) also gives $x = 2 S \/ \( 1 - 2 i \)$ and $y = 2 O \/ \( 1 - 2 i \)$. To measure only the first input, set the contrast of the second arm to zero. Any record admitting two-way simulation with that experiment can then #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Prediction/Calibration.lean#L77")[recover] the input.

== 26.2　Remeasurement and storage
#strong[Remeasurement.] At each epoch use the geometry to obtain current values $x_t \, y_t$ and generate fresh samples. Whether the two experiments simulate each other must be checked against the dynamics. Monotonicity of a scale does not imply conservation. For the totals, equality is exactly equivalent to preservation of the sum of the two raw inputs.

#strong[Storage.] After the first measurement, carry the record with material markers and independently measure their subsequent deformation. As long as storage admits two-way simulation, (40) retrieves the reference values. It cannot report a deformation that has yet to be measured.

The distinction determines how information conservation can be used. A different monotone scale could retain the same resolving power. Assigning energy units to the decoded value still requires independent dynamics or calibration.

Decoding can amplify errors. For two readings $i \, j$ below one half, subtraction gives

$ \| cal(D) \( i \) - cal(D) \( j \) \| = frac(2 \| i - j \|, \( 1 - 2 i \) \( 1 - 2 j \)) . $

Close to saturation, a small difference between readings can represent a large input difference. Using finite precision near a spatial end requires control of the error in the recovered inputs.
]

#pagebreak()

// 27　From local conservation to gravitational energy
#sheet(13.2pt,10.8pt,18.5pt)[
#metadata("calibrated") <calibrated>
= 27　From local conservation to gravitational energy
#statement[#strong[Theorem 10 (cluster experiments)]　For each Einstein cluster data set of §12, label spheres by proper radial distance $xi$ and write $r_t \( xi \)$ for the area radius. Fix a common probe length $s > 0$. Multiply both channels of (18) by $4 pi r_t^2 \/ s^2$ and use them as the two inputs of (40). Write $I_(t \, xi \, s)$ for the resulting gain. If this total agrees with its reference at every sphere and every probe length, so does the energy independently calibrated in §13.]

#strong[Proof.] Decode on each sphere before integrating. Equation (40) gives

#numberedeq("41")[$ D_t \( s \) = integral_0^oo frac(cal(D) \( I_(t \, xi \, s) \), s) thin d xi \, #h(2em) E_t = frac(3, 2 sqrt(2) thin pi^2 G) lim_(s arrow.r oo) s D_t \( s \) . $]

The first equality is an #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionEnergy.lean#L55")[identity of nonnegative integrals], since $4 pi r_t^2 d xi$ is the shell volume. The second follows from Theorem 4. Calibration starts with local orbits, spin and the normal field equation, and the reading includes a binding correction. Pointwise conservation makes all $D_t \( s \)$ identical across epochs, so the limits agree. This #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionEnergy.lean#L110")[inference] holds in the extended nonnegative reals.

To see the sign of the gravitational term, substitute $q = d r \/ d xi$ and shell density $epsilon.alt$ in (20). In the finite case, shell integration gives

$ E_t = integral q thin epsilon.alt thin d V_h = integral epsilon.alt thin d V_h - integral \( 1 - q \) epsilon.alt thin d V_h . $

The last term is the binding correction. By $q^2 > 2 \/ 3$ and $q > 0$ both terms are finite when the left side is finite. For unbounded energy use the additive identity of nonnegative integrals to avoid subtracting infinities.

== 27.1　When is spatial rigidity enough?
With common radial labels, fixed lengths in every direction give $r_t^2 = r_0^2$. Away from the centre the radii are positive. The radius functions on neighbouring spheres, and their first and second derivatives, therefore agree. Both spatial sectional curvatures agree, so identity maps simulate the experiments both ways. Apply Theorem 8, then (41). The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionEnergy.lean#L124")[full proof] does not require identical clock rates. Regularity at the centre, vanishing radial pressure and the matter hypotheses of §12 remain in force.
]

#pagebreak()

// 27.2　Finiteness, strict positivity and uniqueness
#sheet(13.35pt,12.46pt,21.0pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 27.2　Finiteness, strict positivity and uniqueness
]
Theorem 10 first gives a common limit. There is a unique finite real report precisely when $s D_0 \( s \)$ admits a common finite upper bound at sufficiently large scales. Given this condition, choose any one fixed $s_(*) > 0$. Strict positivity is then equivalent to $D_0 \( s_(*) \) eq.not 0$. These criteria can be checked independently on the original data, as in §15.

#strong[Finite with binding.] For the Plummer profile of scale $a > 0$, the instrument gives the unique report $a \/ \( 16 G \)$ at every epoch, with strictly positive binding. On the same #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionExamples.lean#L29")[metric data] the calibration in §13 and the predictive experiment satisfy

$ E_(upright(p r o p)) - B_(upright(b i n d)) = a \/ \( 16 G \) . $

#strong[Bounded readings can still diverge.] The positive-density noncompact cluster in §17 satisfies $0 lt.eq I_(t \, xi \, s) < 1 \/ 2$. Even $D_t \( s \)$ has a finite bound uniform in all epochs and scales. Yet mass grows without bound with radius, so $s D_t \( s \)$ tends to infinity. This is a #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionExamples.lean#L40")[direct counterexample] for the new definition. Compressing local quantities into a finite interval leaves the volume weight in place.

In the notation of (28),

$ frac(G m \( r \), r) = frac(lambda Z, L) arrow.r 0 \, #h(2em) frac(G m \( r \), a) = frac(lambda x Z, L) arrow.r oo . $

Mass relative to radius can fall while accumulated mass rises. Smallness of the first expression gives no uniform bound on the second.

#strong[Zero and closed extensions.] Two zero inputs yield #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionExamples.lean#L53")[zero] gain, consistent with the calibration of a flat empty region. On the closed geometry of §18, even recovery of all original local responses through (40) still #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionExamples.lean#L59")[permits] the two different positive extensions of §19. Spaces without an outer end require a specified whole-slice rule.

Defining the experiment, proving invariance of its readings and establishing a unique finite positive energy calibration thus have distinct tests.
]

#pagebreak()

// 28　All directions and arbitrary surface shapes
#sheet(13.2pt,10.8pt,18.5pt)[
= 28　All directions and arbitrary surface shapes
Use comoving markers to identify spatial points and tangent vectors at different epochs. At each point a positive length standard $ell > 0$ and spatial metric $h$ specify the directional experiments

$ cal(P)_h \( v \, w \) = cal(P) #scale(x: 120%, y: 120%)[\(] h \( v \, v \) \/ ell^2 \, h \( w \, w \) \/ ell^2 #scale(x: 120%, y: 120%)[\)] . $

Write $I_h \( v \, w \)$ for their total gain. Recover a squared length by repeating one direction, then polarize,

#numberedeq("42")[$ q \( v \) = ell^2 / 2 cal(D) \( I_h \( v \, v \) \) \, #h(2em) h \( v \, w \) = frac(q \( v + w \) - q \( v \) - q \( w \), 2) . $]

The first formula follows directly from (40). The second uses only symmetry and bilinearity of the metric. For any two positive definite metrics $h \, k$ this gives the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Directions.lean#L61")[equivalence]

$ \( forall v \, w \, med I_h \( v \, w \) = I_k \( v \, w \) \) quad arrow.l.r.double quad h = k . $

This is precisely the condition of no expansion or contraction in any direction. Volume alone is insufficient. For instance, stretching three orthogonal edges by $2 \, 1 \/ 2 \, 1$ keeps the volume fixed and quadruples the squared length of the first edge.

In three dimensions take a basis $e_1 \, e_2 \, e_3$ and the three pairwise sums. The basis gives the three diagonal entries of the metric matrix. For each sum, subtract the two diagonal readings and halve the result to obtain the corresponding off-diagonal entry. These six settings test anisotropic changes at each point.

== 28.1　Meaning of the family of readings
Under this identification every single-valued #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Directions.lean#L77")[functional] of the complete spatial metric and fixed markers stays constant with this family of totals. An entire family is used, with variable directions at every point. A spatial integral of them can discard data needed for polarization.

For repeated fresh measurements this conservation is equivalent to spatial rigidity. It transmits known rigidity and cannot also serve as an independent dynamical proof of rigidity. For stored experiments recover the reference metric first. An independently measured linear deformation $B$ then gives the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Directions.lean#L85")[deformed reading] $h \( B v \, B w \)$.
]

#pagebreak()

// 28.2　Hawking mass of a fixed family of surfaces
#sheet(13.2pt,10.8pt,18.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 28.2　Hawking mass of a fixed family of surfaces
]
Let smooth closed comoving surfaces admit regular orthogonal collars. In each collar place the surface at $z = 0$ and write

$ d s^2 = - N^2 d t^2 + B^2 d z^2 + q_(A B) d y^A d y^B \, #h(2em) N \, B > 0 . $

Relative to a fixed reference measure $d mu$, write $J$ for the area density. For coordinate area it is $sqrt(det q)$. Use (42) to obtain the tangent Gram determinant and normal width. Choose future null normals equal to the unit time normal plus or minus the unit spatial normal. Their inner product is minus two. Set

$ T = frac(partial_t J, N J) \, #h(2em) H = frac(partial_z J, B J) \, #h(2em) theta_plus.minus = T plus.minus H . $

Write $d A = J d mu \, med A = integral d A \, med R = sqrt(A \/ \( 4 pi \))$. Use the spherical-topology normalization of Hawking mass \[28\],

#numberedeq("43")[$ C = integral theta_(+) theta_(-) thin d A = integral \( T^2 - H^2 \) thin d A \, #h(2em) m_H = frac(R, 2 G) (1 + frac(C, 16 pi)) . $]

If the directional totals are fixed throughout the collar, $J \, B$ remain fixed, hence $T = 0$ and $H$ is fixed. Even with clock rates depending on position and time this gives #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Surface.lean#L114")[conservation on every surface]. A fixed aggregation function applied to the full family of masses therefore #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SurfaceScale.lean#L35")[stays constant].

Without rigidity, write $R_t \, C_t$ for the two geometric quantities. When $R_u > 0$, #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Surface.lean#L85")[subtraction] gives

$ m_H \( t \) - R_t / R_u m_H \( u \) = frac(R_t, 32 pi G) \( C_t - C_u \) . $

The ratio of area radii controls only one part. The other measures how the integral of the product of null expansions changes.

Suitable surfaces, markers and integrable area and curvature densities are required. Lean handles determinants, derivatives, real integrals and equalities for the supplied data. No general existence theorem for orthogonal collars in arbitrary spacetimes or for limits of arbitrary surface families is assumed.
]

#pagebreak()

// 28.3　Uniform dilation without spherical symmetry
#sheet(13.35pt,11.71pt,20.03pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 28.3　Uniform dilation without spherical symmetry
]
#statement[#strong[Theorem 11 (surface mass under dilation)]　In proper time let the metric dilate as $h_t = a_t^2 h_0$. Subscript zero denotes the reference shape, $a_t > 0$ and $v_t = d a_t \/ d t$. For any surface satisfying the preceding conditions let $R_0$ denote its reference area radius and $t$ its Hawking mass at epoch $M_t$. Then]

#numberedeq("44")[$ M_t - a_t / a_u M_u = frac(a_t R_0^3, 2 G) \( v_t^2 - v_u^2 \) . $]

#strong[Proof.] The transported directional experiments recover the reference shape. An independently measured dilation determines the current metric. The determinant and normal width give $J_t = a_t^2 J_0$ and $B_t = a_t B_0$. Thus $T_t = 2 v_t \/ a_t \, med H_t = H_0 \/ a_t$. Substitution in (43) gives

$ M_t = frac(a_t R_0, 2 G) (1 - frac(1, 16 pi) integral H_0^2 thin d A_0 + R_0^2 v_t^2) . $

The shape integral cancels between epochs, giving #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SurfaceMotion.lean#L60")[\(44)]. No smallness expansion of that integral is involved.

In particular, using $A_0 = 4 pi R_0^2$ separates the contributions,

$ integral T_t^2 thin d A_t = 16 pi R_0^2 v_t^2 \, #h(2em) integral H_t^2 thin d A_t = integral H_0^2 thin d A_0 . $

The first retains squared velocity. In the second the scaling of squared mean curvature exactly cancels the scaling of area.

== 28.4　An outer limit
Along one family of surfaces suppose $R_0 arrow.r oo$ and $M_u$ has a finite limit. Then $M_t$ has a finite limit #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SurfaceScale.lean#L118")[if and only if] $v_t^2 = v_u^2$. In that case the limits scale in proportion to the size. Otherwise the right-hand side grows without bound in magnitude as the cube of the radius. The criterion tests the second limit given the first. It does not guarantee the first. On finite surfaces the velocity term need not vanish.
]

#pagebreak()

// 28.5　Spheres under nonuniform deformation
#sheet(13.35pt,12.65pt,21.0pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 28.5　Spheres under nonuniform deformation
]
Use a dimensionless material label $x$. Let $R_0 \( x \) \, X_0 \( x \)$ be the reference area radius and radial width. Record two experiments with inputs $\( R_0 \, X_0 \) \/ ell$ and $\( R_0 \, 2 X_0 \) \/ ell$. Suppose each record admits two-way simulation with its original experiment. Decode the two stored totals by (40) as $d_1 \, d_2$. Then

$ R_0 = ell \( 2 d_1 - d_2 \) \, #h(2em) X_0 = ell \( d_2 - d_1 \) . $

Recovering functions on a neighbourhood recovers their derivatives. The first setting alone cannot #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Rods.lean#L70")[distinguish] length pairs $\( 1 \, 2 \)$ and $\( 2 \, 1 \)$.

Supply measured tangential and radial stretches $lambda \, beta > 0$ and a clock rate $N > 0$. Set $R = lambda R_0 \, med X = beta X_0$ and take $U = R_0 partial_t lambda \/ N \, med Q = partial_x \( lambda R_0 \) \/ X$. In spherical symmetry (43) gives $m = R \( 1 + U^2 - Q^2 \) \/ \( 2 G \)$. Subtract at the same marker,

#numberedeq("45")[$ m_t - lambda_t / lambda_u m_u = frac(R_t, 2 G) (U_t^2 - U_u^2 + Q_u^2 - Q_t^2) . $]

This #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Deformation.lean#L94")[reconstruction] distinguishes velocity and radial gradients. If the limits $m_u arrow.r M$ and $lambda_t \/ lambda_u arrow.r b$ at the outer end are finite, then $m_t arrow.r E$ precisely when the right-hand side tends to $E - b M$. This #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Deformation.lean#L115")[criterion] allows cancellation between the two corrections.

To make the required deformation data explicit, substitution gives

$ Q = frac(\( partial_x lambda \) \( 2 d_1 - d_2 \) + lambda \( 2 partial_x d_1 - partial_x d_2 \), beta \( d_2 - d_1 \)) . $

This requires consistent labels and units in a neighbourhood and nonzero reference radial width. Two numbers on a single sphere cannot give the spatial derivatives.

When both stretches are identically one, the velocity term vanishes and the gradient is fixed. Each sphere reading and every fixed #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Deformation.lean#L140")[whole-system function] of them then stay constant.
]

#pagebreak()

// 29　A closed system without an outer end
#sheet(13.2pt,10.8pt,18.5pt)[
= 29　A closed system without an outer end
Take a positive twice continuously differentiable scale factor $a \( t \)$ and set $v = dot(a)$ in comoving proper time. Consider spacetime on the entire three-sphere,

$ d s^2 = - d t^2 + a^2 \( t \) \( d chi^2 + sin^2 chi thin d Omega^2 \) \, #h(2em) 0 lt.eq chi lt.eq pi . $

A comoving sphere has area radius $R = a sin chi$, normal speed $v sin chi$ and unit radial derivative $cos chi$. The sphere mass used in (45) and the normal Einstein equation give

#numberedeq("46")[$ m \( t \, chi \) = M \( t \) sin^3 chi = frac(4 pi, 3) R^3 rho \, #h(2em) M \( t \) = frac(a \( 1 + v^2 \), 2 G) . $]

Here $M$ is the equatorial mass and the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ProperRound.lean#L59")[maximum mass] in this family of spheres. It contains both spatial curvature and motion. The effective volume $4 pi R^3 \/ 3$ differs from the proper volume of a curved hemisphere. A convention is needed for the whole space.

== 29.1　Weighting both hemispheres equally
Adding mass changes from each pole towards the equator gives the unsigned total variation on the whole slice,

$ E_(upright(v a r)) = integral_0^pi \| partial_chi m \| thin d chi = 2 M . $

Since $partial_chi m = 3 M sin^2 chi cos chi$, the profile rises on the first half and falls on the second. Integration on the two intervals gives #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedVariation.lean#L64")[this formula]. The signed change returns from zero to zero, and its integral #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedVariation.lean#L81")[vanishes].

If each monotone cap is assigned the peak less its polar value and the two caps are additive, the whole reading is #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedVariation.lean#L73")[uniquely] twice the peak. Uniqueness depends on these two measurement rules. The closed geometry alone does not prescribe them.

For homogeneous matter we can also compare the proper matter energy $E_(upright(m a t)) = 2 pi^2 a^3 rho$. Equation (46) gives

$ frac(2, 3 pi) E_(upright(m a t)) = M \, #h(2em) frac(4, 3 pi) E_(upright(m a t)) = E_(upright(v a r)) . $

Thus even if all local observers agree on the density, the volume and orientation conventions for the whole-space reading still matter.
]

#pagebreak()

// 29.2　What collisionless particles say about scale
#sheet(13.35pt,11.99pt,20.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 29.2　What collisionless particles say about scale
]
Consider homogeneous isotropic collisionless matter \[29\]. Represent the spectrum by finitely many momentum magnitudes and weights, with directions averaged isotropically. For one free particle let $epsilon > 0$ be the energy in a comoving frame, $bold(p)$ the spatial momentum and $m_(*)$ the rest mass. On a connected open time interval the mass shell and the time component of the geodesic equation give

$ epsilon^2 = m_(*)^2 + \| bold(p) \|^2 \, #h(2em) epsilon dot(epsilon) + v / a \| bold(p) \|^2 = 0 . $

The coefficient in the second equation follows from the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Redshift.lean#L29")[connection] of the metric. The two terms in the product derivative cancel, giving

#numberedeq("47")[$ frac(d, d t) [a^2 \( epsilon^2 - m_(*)^2 \)] = 0 \, #h(2em) epsilon \( t \) = sqrt(m_(*)^2 + k^2 \/ a_t^2) \, quad k = a_r \| bold(p)_r \| . $]

The reference epoch is $r$. This #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Redshift.lean#L59")[redshift law] allows particle energies to change. It uses only the local free-motion equations and the positive-energy branch of the mass shell.

The vanishing derivative is explicitly

$ 2 a v \( epsilon^2 - m_(*)^2 \) + 2 a^2 epsilon dot(epsilon) = 2 a v \| bold(p) \|^2 - 2 a v \| bold(p) \|^2 . $

Evaluation at the reference epoch selects the nonnegative root in (47). Massive particles at rest are included, since the argument never divides by momentum.

== 29.3　Recording occupation numbers
Group particles by rest mass and reference momentum. Let $N_i \( t \)$ be the nonnegative total weight of group $i$. Use $cal(P) \( N_i \( t \) \, 0 \)$ to measure its total gain $I_(i \, t)$. If particles correspond bijectively between epochs and each particle retains its statistical weight, reindexing the finite sum gives the same inputs. The experiments are #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/KineticGas.lean#L54")[equivalent] and Theorem 8 applies.

This experiment records particle numbers or statistical weights. Trackability comes from the matter model. It does not specify the energy of the population, and it need not hold for sources with creation, annihilation or scattering between groups.
]

#pagebreak()

// 29.4　Predicting later gravitational mass from early data
#sheet(12.7pt,9pt,15pt)[
#metadata("particles") <particles>
#[#show heading.where(level:2):it=>firstsub(it.body)
== 29.4　Predicting later gravitational mass from early data
]
#statement[#strong[Theorem 12 (collisionless scaling bounds)]　Under §§29.2--29.3 suppose the normal Einstein equation holds at both epochs with source density $rho_t = sum_i N_i \( t \) epsilon_i \( t \) \/ \( 2 pi^2 a_t^3 \)$. If $a_t gt.eq a_r$, then]

#numberedeq("48")[$ M_t = frac(2, 3 pi) sum_i cal(D) \( I_(i \, r) \) sqrt(m_i^2 + k_i^2 / a_t^2) \, #h(2em) a_r / a_t M_r lt.eq M_t lt.eq M_r . $]

#strong[Proof.] Conservation and (40) recover later weights from early total gains. Equation (47) gives the group energies. Substitution in (46) produces the coefficient from the effective ball volume divided by the volume of the whole space. Compare squares term by term for the bounds. The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GasFromTracks.lean#L43")[full argument] uses the field constraint at two epochs and free motion between them.

Put $b = a_r \/ a_t$. The two single-particle bounds follow from

$ epsilon_r^2 - epsilon_t^2 = \( 1 - b^2 \) k^2 \/ a_r^2 \, #h(2em) epsilon_t^2 - b^2 epsilon_r^2 = \( 1 - b^2 \) m_(*)^2 . $

Both right sides are nonnegative. Take positive roots before summing with nonnegative weights. A mixed spectrum need not obey a single power law.

#graphic("figures/kinetic.svg")[Figure 7　Mass ratio versus scale ratio. Dust at rest and massless particles attain the upper and lower bounds. The intermediate curve has reference momentum equal to rest mass.]

Both bounds are #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GasFromTracks.lean#L63")[attainable]. The whole-slice reading $E_(upright(v a r))$ satisfies the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedVariation.lean#L86")[same bounds]. Equal sizes give equal masses. This statement concerns two events satisfying the hypotheses. It does not assert that these particles alone can sustain an eternally static closed universe.
]

#pagebreak()

// 30　Two expansions to the same size in one universe
#sheet(13.35pt,11.99pt,20.5pt)[
= 30　Two expansions to the same size in one universe
Section 29 used specific equations of collisionless matter. We now change the test within a single history of a closed universe. Allow an experimenter to choose any conserved information and then supply the complete intrinsic geometry of the current slice and the sign of expansion. Even these data can fail to recover the current gravitational mass.

== 30.1　An everywhere positive scale
In the metric of §29 choose a fixed length and its light travel time as units. Set

#numberedeq("49")[$ a \( t \) = 1 + frac(4 sin \( 2 t \) - sin \( 3 t \) - sin t, 128) . $]

Differentiation gives

$ v \( t \) = frac(8 cos \( 2 t \) - 3 cos \( 3 t \) - cos t, 128) \, #h(2em) w \( t \) = frac(- 16 sin \( 2 t \) + 9 sin \( 3 t \) + sin t, 128) . $

Here $w = dot.double(a)$. Bounds on the sine function yield

$ 61 / 64 lt.eq a \( t \) lt.eq 67 / 64 \, #h(2em) \| w \( t \) \| lt.eq 13 / 64 . $

The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScalarCycle.lean#L42")[uniform estimates] hold at all real times. Each spatial slice is a three-sphere with intrinsic distances equal to the unit great-circle distances multiplied by $a \( t \)$. It is #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ObservedCycle.lean#L24")[compact, complete and without boundary]. The coordinate poles are regular. Completeness here refers to the intrinsic distance on a slice. No claim about four-dimensional geodesic completeness is needed.

The three frequencies in (49) have a simple purpose. At $t = 0 \, pi$ every sine vanishes. In the derivative the even-frequency term keeps its sign while both odd-frequency terms reverse signs. The even amplitude exceeds the sum of the two odd amplitudes, so the slopes differ and both are positive.

It remains to verify that internal matter can produce the geometric history. A prescribed scale curve alone would leave open the possibility of external control.
]

#pagebreak()

// 30.2　An internal scalar field and dominant energy
#sheet(13.2pt,10.8pt,18.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 30.2　An internal scalar field and dominant energy
]
The orthonormal Einstein tensor gives vanishing energy flux. Its density and isotropic pressure are

#numberedeq("50")[$ rho = frac(3 \( 1 + v^2 \), 8 pi G a^2) \, #h(2em) p = - frac(1 + v^2 + 2 a w, 8 pi G a^2) . $]

Since $a \| w \| lt.eq \( 67 \/ 64 \) \( 13 \/ 64 \) < 1$, we obtain $\| 1 + v^2 + 2 a w \| < 3 \( 1 + v^2 \)$ and hence $rho > \| p \|$. The strict dominant energy condition #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScalarCycle.lean#L58")[holds everywhere].

Following scalar-field reconstruction \[30\], use the field argument $z$ to define two fixed functions

$ K \( z \) = rho \( z \) + p \( z \) \, #h(2em) V \( z \) = frac(rho \( z \) - p \( z \), 2) . $

Both functions are strictly positive. Take the scalar part of the matter Lagrangian density to be

$ cal(L) = - 1 / 2 K \( phi \) g^(a b) partial_a phi partial_b phi - V \( phi \) . $

On the solution $phi = t$, density and pressure are $K \/ 2 + V$ and $K \/ 2 - V$, respectively. The field equation reduces to

$ 3 v K \/ a + K' \/ 2 + V' = 0 . $

Substituting (50) and differentiating cancels the acceleration terms and the remaining terms separately. This #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScalarCycle.lean#L80")[direct check] uses no global energy conservation. Both coefficients depend only on the field value. The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScalarCycle.lean#L113")[coupled equations] hold in regular coordinates and extend to the poles by smoothness.

In fact $K' \/ 2 + V' = rho'$ and

$ rho' = frac(3 v, 4 pi G a^3) [a w - \( 1 + v^2 \)] \, #h(2em) K = frac(1 + v^2 - a w, 4 pi G a^2) . $

These expressions cancel directly, including at the turning points $v = 0$.

The pressure work relation $dot(m) = - 4 pi p R^2 dot(R)$ #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ProperRound.lean#L75")[follows] from the metric and local field equations. It permits sphere mass to change without external exchange.
]

#pagebreak()

// 30.3　Two distinguishable mass readings
#sheet(12.7pt,9pt,15pt)[
#metadata("cycle") <cycle>
#[#show heading.where(level:2):it=>firstsub(it.body)
== 30.3　Two distinguishable mass readings
]
Choose $t = 0$ and $t = pi$. By (49),

$ a \( 0 \) = a \( pi \) = 1 \, #h(2em) v \( 0 \) = 1 \/ 32 \, #h(2em) v \( pi \) = 3 \/ 32 . $

Both epochs are expanding. All intrinsic distances and every spatial direction reading of §28 agree. Equation (46) gives

#numberedeq("51")[$ M \( 0 \) = frac(1025, 2048 G) \, quad M \( pi \) = frac(1033, 2048 G) \, quad M \( pi \) - M \( 0 \) = frac(1, 256 G) . $]

#graphic("figures/cycle.svg")[Figure 8　Scale and motion in one solution. Both marked events have unit scale. Subtracting the rest term in the lower plot magnifies the contribution from squared velocity.]

Subtracting the rest contribution at the current size in (46) gives the ordinate of the lower panel,

$ 2048 G M \( t \) - 1024 a \( t \) = 1024 a \( t \) v \( t \)^2 . $

At the marks it equals $1$ and $9$, respectively. Subtract and divide by $2048 G$ to recover the mass gap in (51).

This #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Return.lean#L43")[difference] can be #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Return.lean#L32")[recovered] by the local observations of Appendix D.4, independently of distant scattering or a flux at infinity. For the rule covering both hemispheres, $E_(upright(v a r)) \( pi \) - E_(upright(v a r)) \( 0 \) = 1 \/ \( 128 G \)$, also #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedVariation.lean#L104")[strictly positive].

The curves use the analytic formulas. Equality of scale and the mass gap are proved with exact trigonometric values, independently of plotting resolution and numerical tolerance.
]

#pagebreak()

// 30.4　Redefining the invariant cannot separate these events
#sheet(13.35pt,12.65pt,21.0pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 30.4　Redefining the invariant cannot separate these events
]
#statement[#strong[Theorem 13 (failure within one history)]　Let $I$ be constant on a history, with values in any set. Let $L$ be any single-valued function of the present intrinsic geometry and sign of expansion. No function gives $M = F \( I \, L \)$ at every epoch of (49). The same holds for $E_(upright(v a r))$.]

#strong[Proof.] Every quantity conserved along the history has equal values at the two epochs. By (51) the geometry and sign agree while the masses differ, violating the factorization criterion of §22. The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ObservedCycle.lean#L50")[counterexample] also covers an array of arbitrarily many invariants. Whatever the estimator, at least one of the two absolute errors is at least

$ 1 / 2 \| M \( pi \) - M \( 0 \) \| = 1 \/ \( 512 G \) . $

Write $c$ for the common estimate. The triangle inequality gives

$ \| M \( pi \) - M \( 0 \) \| lt.eq \| M \( pi \) - c \| + \| M \( 0 \) - c \| lt.eq 2 max_(t in { 0 \, pi }) \| M \( t \) - c \| . $

The midpoint attains this #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Return.lean#L73")[sharp lower bound]. This also illustrates §24.3. For the full events the point-pair gain is one. Keeping only the stated data merges the events and the gain #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ObservedCycle.lean#L35")[falls to zero].

== 30.5　Which whole-slice rules are covered?
Put $f \( chi \) = sin^3 chi$. Suppose that at unit scale $H \( 1 \, c f \) = c H \( 1 \, f \)$ for every $c > 0$, with $H \( 1 \, f \) eq.not 0$. The rule $H \( a \, m \)$ then gives different answers at the two events of (51). This #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Return.lean#L100")[result] requires homogeneity on just one ray.

Adding an independent measurement of $v^2$ immediately #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Return.lean#L114")[recovers] mass by (46). The example leaves room for laws involving rates, equations of state, histories or different measurement conventions. Renaming or enlarging a list of invariants alone cannot restore the present state of motion.
]

#pagebreak()

// 31　Calibration choices at fixed spatial size
#sheet(13.2pt,10.8pt,18.5pt)[
= 31　Calibration choices at fixed spatial size
The preceding example involves motion. When every directional length is fixed, a separate question remains. If two local instruments agree on every available standard, must they also agree on systems outside the calibration class?

== 31.1　Spatial and tidal readings
Use a spherical orthonormal frame with the curvature convention of §12. Write $e_theta \, e_phi.alt$ for the angular unit vectors and $e_0$ for the unit time vector. Consider two combinations with dimensions of mass,

$ m = frac(r^3, 2 G) cal(R)_(theta phi.alt phi.alt theta) \, #h(2em) m_(upright(a c t)) = r^3 / G cal(R)_(theta 00 theta) . $

The first uses an angular section of spacetime curvature, the second an angular tidal acceleration. The radial Einstein equation gives

#numberedeq("52")[$ m_(upright(a c t)) - m = 4 pi r^3 p_r . $]

#strong[Derivation.] The radial Einstein component in this frame is $2 cal(R)_(theta 00 theta) - cal(R)_(theta phi.alt phi.alt theta)$. Multiply by $r^3 \/ \( 2 G \)$ and use $G_(hat(r) hat(r)) = 8 pi G p_r$ to obtain the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/TidalChoice.lean#L26")[pressure term].

Both readings thus pass all the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/TidalChoice.lean#L34")[zero-radial-pressure standards] of §12. They use the metric, orthonormal frame and curvature directly. Adding an endpoint term to the action while keeping the bulk equations and physical solution fixed leaves both local numbers unchanged. Neither requires a canonical Hamiltonian, a net gravitational flux or distant light rays.

Specifically, on the zero-radial-pressure standards the two instruments satisfy at every radius

$ m_(upright(a c t)) = m = frac(r, 2 G) \( 1 - q^2 \) . $

Since $q$ comes from sphere radii and radial length, this connects the pressure test with the orbital calibration in §13. Agreement on the standards alone does not measure sensitivity to nonzero pressure.

Outside the zero-radial-pressure class, (52) specifies how to test their difference. Choosing a physical energy requires specifying pressure response and the whole-system aggregation rule.
]

#pagebreak()

// 31.2　Changing pressure in a rigid space
#sheet(13.35pt,12.65pt,21.0pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 31.2　Changing pressure in a rigid space
]
#statement[#strong[Proposition 14 (two extensions of one calibration)]　There exists a closed system with fixed directional lengths and fixed totals for all spatial curvature prediction experiments. Two positive whole-slice readings can be constructed from the local quantities in (52). They agree on zero-radial-pressure standards. In this system one stays fixed and the other varies.]

#strong[Proof.] Take the solution of §18. Put $b = delta tanh \( t \/ a \)$, with clock rate $N = 1 + b cos chi$ and area radius $r = a sin chi$. Substitution of (29) in the two instruments gives

$ m = frac(a sin^3 chi, 2 G) \, #h(2em) m_(upright(a c t)) = - frac(a b cos chi sin^3 chi, G N) . $

The expressions extend continuously by zero at the poles. Both are bounded since $N gt.eq 3 \/ 4$. Using $norm(f)_oo = sup_(0 lt.eq chi lt.eq pi) \| f \( chi \) \|$ for aggregation, compare

$ E_(upright(a n g)) = norm(m)_oo \, #h(2em) E_(upright(m i x)) = 1 / 2 \( norm(m)_oo + norm(m_(upright(a c t)))_oo \) . $

The first rule gives $E_(upright(a n g)) = a \/ \( 2 G \)$. At $t = 0$ the tidal reading vanishes everywhere, so $E_(upright(m i x)) = a \/ \( 4 G \)$. At $t = a$ the station $chi = pi \/ 3$ already gives a nonzero tidal reading and the mixed value #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/TidalChoice.lean#L140")[strictly increases]. The spatial metric and angular experiments are unchanged.

In this example $p_r = \( 2 \/ N - 3 \) \/ \( 8 pi G a^2 \)$. Substitution in (52) checks the relative sign and normalization of both readings. The pressure term changes with the lapse even though the area of each sphere remains fixed.

The mixed quantity tests the sufficiency of calibration. The proposition does not identify it as the physical total energy. If angular sphere mass alone is specified independently, spatial rigidity suffices for conservation. Agreement on zero-radial-pressure standards leaves that choice open.
]

#pagebreak()

// 32　Conclusions of Part II
#sheet(13.35pt,12.43pt,21.0pt)[
= 32　Conclusions of Part II
== 32.1　Can both parts be measured in the same units?
Yes, once two preparations, a symmetry and the accessible scores are specified. Two optimizations in (34) measure the predictive gain of invariant observations and the residual gain. Their sum is independent of the symmetry class. Changing the class or refining the resolution reveals the transfer between the parts.

For complete experiments admitting two-way simulation, the total is strictly conserved. The proof covers quantum algebras, complete classical gravitational data and quantum systems with classical records. Extension to every physically isolated system still requires applicable state spaces, evolution and access to complete observations. No universal dynamics of quantum gravity is established here.

== 32.2　Does spatial rigidity give energy conservation?
For independently calibrated clusters, (41) transfers local information conservation to energy including the binding correction. For fixed comoving surfaces, (43) gives another proof without assuming time translation symmetry. Rigidity alone cannot ensure a finite outer limit or select a unique whole-slice rule in a closed universe. Section 31 shows that even common calibration standards leave room for different pressure responses.

== 32.3　What else is needed during motion?
With deformation rates and spatial gradients, (44) and (45) give the mass difference. With a collisionless spectrum, (48) uses conserved occupation experiments and current scale to give the mass and sharp bounds.

Equation (51) tests any conserved labels on one history. Given only present intrinsic geometry and direction of expansion, two observable masses remain indistinguishable from the supplied data. Specify the physical energy reading first, then test whether conserved information and scale suffice to recover it. This order avoids building the desired conservation law into the information definition.
]

#pagebreak()

// 33　Part III. Rates in the experiment
#sheet(13.7pt,12.1pt,20.2pt)[
= 33　Part III. Rates in the experiment
Section 30 gives a direct test. Two observers in the same closed universe see identical spatial metrics and carry the same conserved record. They obtain different gravitational masses. Both observations take place during expansion. The first missing datum is the derivative of spatial scale with respect to proper time.

== 33.1　Three experiments that can fail separately
#strong[Preparation.] Record matter and geometry together. Calibrate the later detector with the total predictive gain of an earlier trial. If the slice loses distinguishable histories, turning the detector may not help. Section 35 gives a necessary and sufficient condition for conservation for all preparations.

#strong[Local gravity.] Use the area radius $R = sqrt(A \/ \( 4 pi \))$ of a smooth spatial two-surface as the unit of length. Measure strain along both normals at each point. Calibrate on curved patches in flat spacetime and on weak-field circular orbits. Sections 36--38 examine two resolutions.

#strong[Aggregation.] Read the mass along nested surfaces exhausting space. Require each segment to have a nonnegative cost, additive under concatenation and sufficient to cover the absolute change in mass between its ends. Section 39 determines the least such cost on each sweep. Section 42 studies the price of changing the sweep.

== 33.2　Reconstruction and prediction
Can the current scale and both normal rates determine the mass? This is a calibration problem. Can an earlier preparation and a later scale predict the later rate? This is a dynamics problem. Section 40 answers both in a particle model. Section 41 shows that even the entire volume history is insufficient in another family of solutions.

We set $c = 1$, take $G > 0$ and use signature $\( - \, + \, + \, + \)$. Static continues to mean that lengths in every spatial direction remain fixed.
]

#pagebreak()

// 34　Symmetry and order at a given rate
#sheet(13.7pt,12.1pt,20.2pt)[
#metadata("rates") <rates>
= 34　Symmetry and order at a given rate
Retain the equal priors and quadratic loss of (33). Randomly select one of two arms with equal probability. Keep the pairing of labels and preparations in the signal arm. Independently resample labels in the control arm. The pooled second moment is the same in both arms, and the label correlation vanishes in the control arm. This gives #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Balanced.lean#L44")[a two-arm gain].

#numberedeq("53")[$ J_2 \( A \, B \) = frac(2 L \( A \) - Q \( A \) - Q \( B \), 2) \, quad I = sup J_2 = 1 / 2 sup J . $]

The dimensionless unit is reduction in mean squared error relative to predicting zero. The zero score and nonnegative risk imply $0 lt.eq I lt.eq 1 \/ 2$. The experiment requires repeated preparations or a theoretical state that supplies these statistics.

== 34.1　How a rate selects a symmetry
Let a local rod have length $ell$. Express its rate along a unit normal $n$ as $x = R thin n \( log ell \)$, using an independently measured area radius $R$. For an angular rod on a sphere this gives $x = n \( R \)$. Use this rate as a common setting for the trial. Take the line and reflection

#numberedeq("54")[$ V_x = { \( A \, x A \) } \, #h(2em) cal(R)_x = frac(1, 1 + x^2) mat(delim: "(", 1 - x^2, 2 x; 2 x, x^2 - 1) . $]

The transformation acts on pairs of scores and preserves pooled quadratic cost. By #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Reflection.lean#L40")[the fixed-point calculation], $V_x$ consists exactly of the fixed scores. The symmetry is a reflection between experimental channels. It does not count spacetime isometries.

Write $C \, D$ for score pairs. Obtain $L_2 \, Q_2 \, B_2$ from (53) and polarization. Define

#numberedeq("55")[$ S_x = sup_(C in V_x) J_2 \( C \) \, quad O_x = inf_(C in V_x) sup_D { 2 L_2 \( D \) - 2 B_2 \( C \, D \) - Q_2 \( D \) } . $]

One experiment restricts the predictor. The other optimizes the remaining signal after fitting that template. Neither definition uses gravitational mass.
]

#pagebreak()

// 34.2　Why the two optima add
#sheet(13.7pt,12.1pt,20.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 34.2　Why the two optima add
]
#statement[#strong[Theorem 15 (rate-dependent split).] Suppose scores admit real linear combinations. For every finite $x$ both gains are nonnegative and]

#numberedeq("56")[$ S_x = frac(I, 1 + x^2) \, #h(2em) O_x = frac(x^2 I, 1 + x^2) \, #h(2em) S_x + O_x = I . $]

#strong[Proof.] At a fixed template $C$ the inner objective of (55) equals $J_2 \( C + D \) - J_2 \( C \)$. As $D$ ranges over all scores, the supremum is $I - J_2 \( C \)$. Taking the infimum proves the sum. This step uses translation of the space of scores and works even when no maximizing score exists.

For the line with weights $\( u \, w \) eq.not \( 0 \, 0 \)$, equation (53) becomes

$ J_2 \( u A \, w A \) = u L \( A \) - frac(u^2 + w^2, 2) Q \( A \) . $

For $u eq.not 0$ make the invertible substitution $A' = \( u^2 + w^2 \) A \/ u$. The right-hand side is $u^2 J \( A' \) \/ \[ 2 \( u^2 + w^2 \) \]$. At $u = 0$ the zero template is optimal. Thus

$ S \( u \, w \) = frac(u^2 I, u^2 + w^2) \, #h(2em) O \( u \, w \) = S \( - w \, u \) . $

Set $\( u \, w \) = \( 1 \, x \)$ to conclude. This #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Balanced.lean#L127")[orthogonal implementation] provides a second way to measure order by optimizing directly in the perpendicular arm.

== 34.3　What belongs to the system
For identical preparations $I = 0$ and all #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Readings.lean#L96")[readings vanish]. Perfectly distinguishable preparations give $I = 1 \/ 2$. The amount depends on the reference preparation. Merely rotating the template can redistribute gain without changing the system.

Report the labels, reference, available scores and rod with the data. Equation (56) solves the optimization at one event. Equality of $I$ at two events requires a further argument.
]

#pagebreak()

// 34.4　A second orientation recovers the sign
#sheet(13.7pt,12.1pt,20.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 34.4　A second orientation recovers the sign
]
The value $S_x$ alone cannot distinguish contraction from expansion. Turn the line by forty-five degrees to $\( 1 + x \, x - 1 \)$ and denote the new symmetric gain by $D_x$. The calculation leading to (56) gives

#numberedeq("57")[$ 2 D_x - I = 2 x S_x \, #h(2em) \( 2 S_x - I \)^2 + \( 2 D_x - I \)^2 = I^2 . $]

#statement[#strong[Theorem 16 (circle test).] Fix $I > 0$. A pair $\( s \, d \)$ comes from a unique finite rate if and only if $s > 0$ and the pair satisfies the circle equation in (57). Then]

#numberedeq("58")[$ x = frac(2 d - I, 2 s) \, #h(2em) x^2 = I / s - 1 . $]

#graphic("figures/rate.svg")[Figure 9　How the readings move with signed rate. The open point on the right is a limit at infinite speed.]

#strong[Proof.] Substitute the first inverse into the circle equation and cancel $4 s$ to get $s \( 1 + x^2 \) = I$. Both readings now agree. Necessity follows from (57). #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Readings.lean#L76")[The positive-reading condition] excludes the open point in the figure.
]

#pagebreak()

// 34.5　Constraints across detector scales
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 34.5　Constraints across detector scales
]
Fix geometry and preparation with $I > 0$. Change the dimensionless gain $lambda$ of the detector arm, replacing $x$ by $lambda x$. At every nonzero gain (58) gives the same invariant

#numberedeq("59")[$ frac(I \/ S_(lambda x) - 1, lambda^2) = x^2 \, #h(2em) S_(lambda x) gt.eq I \/ 2 quad arrow.l.r.double quad \| lambda x \| lt.eq 1 . $]

One positive reference suffices to compare any two settings. Failure near half gain calls for checking noise, drift of the reference and label randomization. This operation changes detector gain. A change in the size of a body can also alter curvature and its rates.

Under the conservation condition of Section 35, with $x$ differentiable in proper time, #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Inversion.lean#L64")[the transfer rate] is

#numberedeq("60")[$ dot(O)_x = - dot(S)_x = frac(2 I x dot(x), \( 1 + x^2 \)^2) . $]

The first derivative vanishes at zero speed even with nonzero acceleration. An instantaneously flat gain curve does not imply a static space.

== 34.6　Error intervals
Assume $I in \[ l \, j \]$, $s in \[ a \, b \]$, $l gt.eq 0$ and $a > 0$. Direct interval propagation gives #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Inversion.lean#L81")[the interval] without a small-error expansion.

$ max \( 0 \, l \/ b - 1 \) lt.eq x^2 lt.eq j \/ a - 1 . $

If also $d in \[ u \, v \]$, take the smaller of $\( 2 u - j \) \/ \( 2 a \)$ and $\( 2 u - j \) \/ \( 2 b \)$ for a lower bound. For the upper bound replace the numerator by $2 v - l$ and take the larger quotient. #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Inversion.lean#L88")[The signed bounds] remain valid across zero in the numerator. If the symmetric interval reaches zero, this argument gives no finite upper bound on speed.
]

#pagebreak()

// 35　Which slices preserve the sum?
#sheet(13.7pt,12.1pt,20.2pt)[
= 35　Which slices preserve the sum?
The algebra of observables on physical histories may include relational measurements of matter and geometry. Two preparations specify means and costs on histories. At slice $t$ the score $B$ asks the question $j_t B$ of a history. The labels and the corresponding first and second moments refer to the same experiment.

$ L_t \( B \) = L \( j_t B \) \, #h(2em) Q_t \( B \) = Q \( j_t B \) . $

#strong[Slice completeness condition.] For a complete isolated system at each epoch of comparison, scores on histories can be approximated arbitrarily well in pooled mean square by scores on that slice. The proposed condition is

#numberedeq("61")[$ forall A \, med forall epsilon.alt > 0 \, quad exists B \, #h(2em) Q \( A - j_t B \) < epsilon.alt . $]

Section 44.1 derives this criterion from an independent physical hypothesis. Its motivation comes from the time-slice axiom of local quantum field theory \[31\]. It asks for density in the preparation seminorm. It requires no reconstruction of the entire spacetime and refers to no energy, symmetric gain or group action.

== 35.1　Proof without an optimal predictor
Write $J_(*) \, J_t^(*)$ for the one-arm suprema on histories and on a slice, respectively. Restricting observations cannot increase the latter. The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Slice.lean#L54")[parallelogram identity] for the quadratic cost gives

$ J \( B' \) + J \( 2 A - B' \) = 2 J \( A \) - 2 Q \( A - B' \) \, #h(2em) B' = j_t B . $

Consequently,

#numberedeq("62")[$ 0 lt.eq J_(*) - J_t^(*) lt.eq 2 \[ J_(*) - J \( A \) \] + 2 Q \( A - j_t B \) . $]

First make the optimization error small, then use (61). This yields $I_t = J_(*) \/ 2$. The sum agrees at any two epochs even with #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Slice.lean#L80")[different rates].

Approximation of a single score suffices. For each tolerance choose a nearly optimal history score, then approximate just that score on the slice. Conversely, two instruments missing the same signal can agree at every time. A comparison with the full history can reveal the common loss.
]

#pagebreak()

// 35.2　Weak preparations expose missing scores
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 35.2　Weak preparations expose missing scores
]
To test whether (61) is too strong, fix a normalized positive state $omega$. Only additivity, positivity on squares and unit expectation are required. Neither normality nor a trace is assumed. Take a self-adjoint score $H$ with $omega \( H \) = 0$ and write $q \( X \) = omega \( X^2 \)$. For amplitude $eta eq.not 0$ prepare two new states

#numberedeq("63")[$ omega_plus.minus \( Y \) = frac(omega \( \( 1 plus.minus eta H \) Y \( 1 plus.minus eta H \) \), D_eta) \, #h(2em) D_eta = 1 + eta^2 q \( H \) . $]

Here $H$ specifies the preparation direction. At $Y = B^(*) B$ the numerator is an expectation of a square. Centering makes the denominators equal. Real homogeneity on self-adjoint elements follows from #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Observables.lean#L64")[positivity].

Use this pair in (33) and write the score as $2 eta X$. Expansion, retaining the order of factors, gives

#numberedeq("64")[$ frac(D_eta J \( 2 eta X \), 4 eta^2) = q \( H \) - q \( X - H \) - eta^2 omega \( H X^2 H \) . $]

The slice map $j$ is a unital real star-algebra homomorphism. Denote the two-arm sum on the slice for these states by $I_j \( eta \)$. Form the loss observable

#numberedeq("65")[$ cal(L)_j \( eta \) = q \( H \) - frac(D_eta I_j \( eta \), 2 eta^2) med arrow.r med inf_B q \( j B - H \) . $]

#strong[Proof.] Scaling is bijective. By (64) the left side is the infimum of $q \( j B - H \) + eta^2 omega \( H \( j B \)^2 H \)$ over $B$. The extra term is nonnegative. Fix a score approaching the infimum of the first term, then send the amplitude to zero to obtain #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Sensitivity.lean#L27")[the limit]. No interchange of limits with infinite-dimensional optimization is required.
]

#pagebreak()

// 35.3　A necessary and sufficient criterion
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 35.3　A necessary and sufficient criterion
]
#statement[#strong[Theorem 17 (all-preparations criterion).] In the real star-algebra setting of (63), for a unital slice map $j$, the following conditions are equivalent.]

#strong[A.] For every pair of history states, the history and slice experiments have equal symmetry--order sums. Their rod rates can be chosen independently.

#strong[B.] For every normalized positive state $omega$ and every self-adjoint history score $A$,

#numberedeq("66")[$ inf_(B = B^(*)) omega #scale(x: 120%, y: 120%)[\(] \( j B - A \)^2 #scale(x: 120%, y: 120%)[\)] = 0 . $]

#strong[C.] For every state and every centered direction the weak-preparation loss in (65) tends to zero.

#strong[Proof.] B implies A. For a given pair apply B to #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Scope.lean#L33")[the pooled state] to obtain (61). Use (62) and Theorem 15.

A implies C. The history experiment may choose $X = H$. By (64) its loss lies between zero and $eta^2 omega \( H^4 \)$. A transfers the same #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Scope.lean#L48")[bound] to the slice.

C implies B. Given $A$, take $H = A - omega \( A \) 1$. Equation (65) gives approximants to $H$. Add back the constant to approximate the original score, since $j 1 = 1$. This step explains the role of constant scores. #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Scope.lean#L82")[This proves the equivalence.]

The quantifier covers all positive states of the chosen algebra. An observer inside a universe may have access to very few. For just one pair, (61) remains sufficient. Necessity depends on which preparations are accessible.
]

#pagebreak()

// 35.4　Isolation, reversibility and access
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 35.4　Isolation, reversibility and access
]
#strong[Quantum systems.] When each slice algebra is realized by a star isomorphism onto the history algebra, (61) holds with zero error. Any two #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/TimeSlice.lean#L59")[unitary conjugations] are examples. They need not generate a one-parameter group. Interactions, apparatus and quantum gravitational degrees of freedom can all be included if the theory supplies the relevant physical observables and states.

#strong[Classical gravity.] In a sector with a well-posed Cauchy problem, use the spatial metric, extrinsic curvature and full matter data subject to the constraints. Identify gauge-equivalent descriptions. If histories and full Cauchy data are measurably equivalent over their common interval of existence, (61) is exact for bounded measurable scores.

The physical background is uniqueness of Cauchy development \[27\]. The measurable quotient and relational markings must still be checked. Lean proves #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/TimeSlice.lean#L70")[the implication given this equivalence]. The space may be compact without boundary.

== 35.5　An erasure test
Use two distinct point histories as preparations. The full experiment can read the label exactly, so $I = 1 \/ 2$. If the recorder merges the histories, the conditional data are identical and $I' = 0$. This #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/TimeSlice.lean#L90")[counterexample] holds at every pair of rates.

This example tests coarse graining. It does not show that a closed universe must erase information. Conversely, lack of an exterior alone cannot establish (66). Proposition 37 gives a sufficient condition based on propagation.
]

#pagebreak()

// 36　From readings to gravitational mass
#sheet(13.7pt,12.1pt,22.2pt)[
= 36　From readings to gravitational mass
A dimensionless gain alone cannot supply an absolute energy scale. We propose an independent set of local tests. Fix a marked surface of area radius $R$ and denote its dimensionless null rates by $p \, q$. For a round sphere use

$ p = x + y \, #h(2em) q = x - y \, #h(2em) x = n \( R \) \, quad y = s \( R \) . $

Here $n$ is the future unit normal and $s$ the outward unit spatial normal. The null vectors $n plus.minus s$ have inner product $- 2$. The response $F_R \( p \, q \)$ has dimensions of mass and is averaged with physical area weights.

== 36.1　Independent mixing tests
Hold one null rate fixed and mix two values of the other. Require the response to the mixed input to equal the area-weighted responses of the two patches at the same radius. Apply this in both slots. Write $F = F_R$. For $0 lt.eq t lt.eq 1$,

#numberedeq("67")[$ F \( \( 1 - t \) p + t p' \, q \) = \( 1 - t \) F \( p \, q \) + t F \( p' \, q \) . $]

Add one normal-frame test $F \( 2 p \, q \/ 2 \) = F \( p \, q \)$ and the flat round-sphere zero $F \( 1 \, - 1 \) = 0$. These specifications concern repeatable inputs. They assign no total energy and impose no equality of outputs at different times.

#strong[Derivation.] Equation (67) gives affinity on the unit interval. Express zero or one as a convex combination of an exterior point and the other endpoint to extend it to the real line. Applying this twice gives $a + b p + c q + d p q$. The frame test forces $b = c = 0$, and the flat sphere gives $a = d$. Hence

#numberedeq("68")[$ F \( p \, q \) = a \( R \) \( 1 + p q \) \, quad F \( lambda p \, q \/ lambda \) = F \( p \, q \) #h(2em) \( lambda > 0 \) . $]
]

#pagebreak()

// 36.2　Setting the scale by weak circular orbits
#sheet(13.7pt,12.1pt,20.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 36.2　Setting the scale by weak circular orbits
]
Use a separate family of standards to determine the coefficient in (68). In a static spherical calibrator take proper distance $l$ as radial coordinate and write $y = d R \/ d l > 0$. Let $z$ be the squared speed of a local circular orbit and $alpha$ the radial logarithmic gradient of the static clocks.

The radial geodesic equation and the Einstein equation at zero radial pressure give $alpha = z y \/ R$ and $2 alpha y \/ R = \( 1 - y^2 \) \/ R^2$, respectively. Eliminating $alpha$ gives #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/WeakField.lean#L22")[the spatial reading].

$ y \( z \) = 1 / sqrt(1 + 2 z) . $

Supply only the Newtonian slope. Local clocks, orbits and radii set the units through $G$. The measured system requires no time-translation symmetry, canonical Hamiltonian or flux at infinity.

#numberedeq("69")[$ lim_(z arrow.b 0) frac(F \( y \( z \) \, - y \( z \) \), z) = R / G . $]

#statement[#strong[Theorem 18 (local calibration).] Under (67), the frame test, the flat zero and (69), the unique response is]

#numberedeq("70")[$ F_R \( p \, q \) = frac(R, 2 G) \( 1 + p q \) . $]

#strong[Proof.] By (68) the quotient in (69) is $2 a \( R \) \/ \( 1 + 2 z \)$. The coefficient follows from #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/WeakField.lean#L57")[uniqueness of limits]. Substitution verifies #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/WeakField.lean#L66")[existence].

== 36.3　Why mixing matters
Add $\( R \/ G \) max \( p q \, 0 \)^2$ to (70). This passes every frame test and agrees everywhere on $p q lt.eq 0$, yet doubles the response at $p = q = 1$. Observations in the untrapped regime alone #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/WeakField.lean#L75")[cannot determine] the extension to trapped surfaces.
]

#pagebreak()

// 37　What area rates determine
#sheet(13.7pt,12.1pt,22.2pt)[
= 37　What area rates determine
Consider a closed two-surface carried by spatial markings. Use local orthogonal normal coordinates $\( t \, z \)$ with clock and radial scale factors $N \, B > 0$. At $z = 0$ write $d A = J thin d mu$. Define

#numberedeq("71")[$ T = N^(- 1) partial_t log J \, quad H = B^(- 1) partial_z log J \, #h(2em) x = R T \/ 2 \, quad y = R H \/ 2 . $]

Here $H$ denotes the trace of the spatial second fundamental form. The area is finite and nonzero, the area density positive and the weighted moments below integrable. On a sphere (71) recovers the two rates of Section 36.

== 37.1　Two later symmetric readings suffice
Let $i > 0$ be the earlier sum. Transmit only $s = S_x \, c = S_y$ at the later event. By (61) and Theorem 15 the later sum is still $i$. Combining (58) with (70) gives #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Reconstruct.lean#L32")[the pointwise decoder].

#numberedeq("72")[$ hat(F)_R = frac(R, 2 G) [1 + i (1 / s - 1 / c)] = frac(R, 2 G) \( 1 + x^2 - y^2 \) . $]

Put $chevron.l f chevron.r_A = A^(- 1) integral f thin d A$ and $C = integral \( T^2 - H^2 \) thin d A$. The physical area average gives

#numberedeq("73")[$ m_(upright(H)) = chevron.l hat(F)_R chevron.r_A = frac(R, 2 G) (1 + frac(C, 16 pi)) . $]

The coefficient uses $R^2 = A \/ \( 4 pi \)$. This is #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Reconstruct.lean#L45")[the Hawking mass] \[28\]. It reduces to the Misner--Sharp mass in spherical symmetry \[12\]. The decoder needs an earlier reference and independent geometric inputs. Information conservation does not set $G$.

On a standard sphere at rest in flat spacetime $x = 0$ and $y = 1$. The first channel retains the full reference and the second retains half. In (72) the spatial gradient cancels the constant term. This test explains the need for the outward rate.
]

#pagebreak()

// 37.2　Static and evolving area readings
#sheet(13.7pt,12.1pt,20.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 37.2　Static and evolving area readings
]
#statement[#strong[Theorem 19 (area channel).] Two observations may use different instrument realizations. If both satisfy (61) and the calibration tests of Section 36, then]

#numberedeq("74")[$ m_(upright(H) \, t) - R_t / R_r m_(upright(H) \, r) = frac(R_t, 32 pi G) \( C_t - C_r \) . $]

#strong[Proof.] Use (72) to recover both averages and (73) to eliminate the constant term. The radius ratio accounts for rescaling. The right side measures the change in the weighted normal rates.

If every directional length in the marked collar is fixed, polarization recovers the whole spatial metric. The area density $J$ and normal width $B$ on both sides are then fixed. Thus $T = 0$ and $H$ is constant in time. The lapse $N$ may depend on position and time.

The raw readings can now be compared directly. #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Collar.lean#L63")[The geometric condition] gives identical settings. #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Collar.lean#L94")[The conserved reference] gives identical symmetric gains at those settings. Thus the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Collar.lean#L101")[raw averages] in (72) agree. Calibration identifies the mass only at the last step.

== 37.3　A test in flat vacuum
On a Euclidean slice let $kappa_1 \, kappa_2$ be the principal curvatures of a surface. For spherical topology, the Gauss equation and Gauss--Bonnet give #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/FlatCut.lean#L43")[a correction to the mass]

$ m_(upright(H)) = - frac(R, 32 pi G) integral \( kappa_1 - kappa_2 \)^2 thin d A . $

Given the total curvature integral, the mass #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/FlatCut.lean#L53")[is strictly negative] if the integral of the squared difference is positive. The trace alone leaves a shape term. The next experiment resolves two tangent directions and their cross term.
]

#pagebreak()

// 38　Calibration with resolved shear
#sheet(13.7pt,12.1pt,20.2pt)[
= 38　Calibration with resolved shear
Choose orthonormal tangent vectors $e_1 \, e_2$. For each normal, multiply the logarithmic rates of length by $R$, forming symmetric matrices $Y \, Z$. The first matrix $Y$ uses the future normal and $Z$ uses the outward spatial normal. Measuring both basis directions and their normalized sum recovers the off-diagonal entry by polarization.

#numberedeq("75")[$ Y = mat(delim: "(", y_0 + y_1, y_2; y_2, y_0 - y_1) \, #h(2em) det Y = y_0^2 - y_1^2 - y_2^2 . $]

Use the same representation for $Z$. Section 37 retained only the half traces $y_0 \, z_0$. Define the null matrices $P = Y + Z \, med Q = Y - Z$ and dimensionless intrinsic Gaussian curvature $k = R^2 K_(upright(i n t))$. The latter is determined by the intrinsic surface geometry.

== 38.1　Independently falsifiable tests
Write the patch response as $Phi \( k \, P \, Q \)$, suppressing $R$. Apply (67) separately to the matrix inputs, allow exchange of the two null directions and retain the single frame test. Require the response increment over zero rates to be independent of the intrinsic curvature setting. Thus

#numberedeq("76")[$ Phi \( k \, P \, Q \) - Phi \( k \, 0 \, 0 \) = Phi \( 1 \, P \, Q \) - Phi \( 1 \, 0 \, 0 \) . $]

Finally take a quadratic graph $h \( xi \) = xi^top Z xi \/ 2$ in a static flat slice, using $R$ as length unit. Its slope vanishes at the vertex, and a choice of normal gives $k = det Z$. Require zero response at all these vertices.

#numberedeq("77")[$ Phi \( det Z \, Z \, - Z \) = 0 . $]

Use (69) on isotropic inputs. These tests can be made at one epoch.

The mixing experiments require compatibility with independently randomized inputs. Joining two distinct surface patches usually changes both null directions and the intrinsic curvature. Such a procedure does not hold the remaining inputs fixed as required by the test.
]

#pagebreak()

// 38.2　Why the determinant appears
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 38.2　Why the determinant appears
]
#statement[#strong[Theorem 20 (directional calibration).] If the tests of Section 38.1 hold for arbitrary real symmetric inputs, the unique response satisfies]

#numberedeq("78")[$ Phi \( k \, Y + Z \, Y - Z \) = frac(R, 2 G) #scale(x: 120%, y: 120%)[\(] k + det Y - det Z #scale(x: 120%, y: 120%)[\)] . $]

#strong[Proof.] Put $a \( k \) = Phi \( k \, 0 \, 0 \)$ and call the common difference in (76) $B \( P \, Q \)$. Restrict to any two lines through zero and eliminate the linear terms as in the argument for (68). Then $B \( P \, 0 \) = B \( 0 \, Q \) = 0$. Separate affinity and exchange symmetry make $B$ symmetric bilinear.

Equation (77) implies $B \( Z \, Z \) = a \( det Z \)$. Taking $Z = 0$ gives $a \( 0 \) = 0$. Replacing $Z$ by $t Z$ yields

$ a \( t^2 det Z \) = t^2 a \( det Z \) . $

Theorem 18 fixes $a \( 1 \) = R \/ \( 2 G \)$ from round spheres and weak orbits. Let $D = upright(d i a g) \( 1 \, - 1 \)$ and write $E$ for the identity. Both $E plus.minus D$ are singular, so #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Directions.lean#L105")[the parallelogram identity] gives

$ 0 = B \( E + D \, E + D \) + B \( E - D \, E - D \) = 2 a \( 1 \) + 2 a \( - 1 \) . $

Thus $a \( k \) = k R \/ \( 2 G \)$ for either sign of curvature and at zero. Expanding $B \( Y + Z \, Y - Z \)$ proves (78). Polarization gives the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Directions.lean#L142")[full formula] for any inputs,

#numberedeq("79")[$ Phi \( k \, P \, Q \) = frac(R, 2 G) \( k + p_0 q_0 - p_1 q_1 - p_2 q_2 \) . $]

Direct substitution proves existence and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Planar.lean#L44")[invariance] under tangent rotations and reflections and all positive normal boosts.
]

#pagebreak()

// 38.3　The gravitational component being measured
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 38.3　The gravitational component being measured
]
Write the spacetime sectional curvature as $cal(K) = g \( upright(R i e m) \( e_1 \, e_2 \) e_2 \, e_1 \)$, positive on a round sphere in a positively curved spatial product. Use $T_(a b) = g \( nabla_(e_a) n \, e_b \)$ and $H_(a b) = g \( nabla_(e_a) s \, e_b \)$, so that $Y = R T \, med Z = R H$.

By metric compatibility the normal part of $nabla_(e_a) e_b$ is $T_(a b) n - H_(a b) s$. Substitute this in the two iterated derivatives defining curvature. The tangential terms combine into intrinsic curvature. The remaining terms give #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Planar.lean#L84")[the component Gauss equation].

$ cal(K) = K_(upright(i n t)) + \( T_22 T_11 - H_22 H_11 \) - \( T_12^2 - H_12^2 \) . $

On a fixed surface (78) therefore measures

#numberedeq("80")[$ m_(upright(s e c)) = chevron.l Phi chevron.r_A = frac(R^3, 2 G) chevron.l cal(K) chevron.r_A . $]

This averages a spacetime curvature over the surface. Even when the Ricci tensor vanishes in vacuum it can respond to Weyl curvature. A Schwarzschild sphere has tangential curvature $2 G M \/ R^3$ and hence $m_(upright(s e c)) = M$. Flat ambient spacetime gives zero for every shape.

== 38.4　Comparison with existing masses
If both normal strains are isotropic and the mean intrinsic Gaussian curvature is $1 \/ R^2$, (80) agrees with (73). Other surfaces require the shear terms in (75). The combination is related to the curvature and shear terms of the Hawking--Hayward construction \[28, 32\]. The normal-bundle twist term is absent here.

Equation (80) carries no general positivity guarantee. Other quasi-local energies use reference embeddings and observer choices \[14, 33, 34\]. Uniqueness here is relative to the stated inputs and calibration tests.
]

#pagebreak()

// 38.5　Six later symmetric gains
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 38.5　Six later symmetric gains
]
Use each component in (75) as a separate setting in (54). Let $s = \( S_(y_0) \, S_(y_1) \, S_(y_2) \)$ and $c = \( S_(z_0) \, S_(z_1) \, S_(z_2) \)$. Define

#numberedeq("81")[$ d_i \( s \) = (i / s_0 - 1) - (i / s_1 - 1) - (i / s_2 - 1) . $]

If the same earlier reference $i > 0$ is transported by (61), equation (58) gives $d_i \( s \) = det Y$. The same calculation applies to $c$. Therefore

#numberedeq("82")[$ m_(upright(s e c)) = frac(R, 2 G) #scale(x: 120%, y: 120%)[chevron.l] k + d_i \( s \) - d_i \( c \) #scale(x: 120%, y: 120%)[chevron.r]_A . $]

The instrument must couple to local strain to generate these six gains. Equation (82) specifies what the receiver needs to reconstruct mass. A single constant does not predict the six new inputs.

== 38.6　What the conserved reference adds
#statement[#strong[Proposition 21 (sparse ambiguity).] At a common radius with $k = 1$, six gains alone do not identify the patch mass. Consider #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Sparse.lean#L34")[two experiments] in the triple notation.]

$ \( i \, Y \, Z \) = #scale(x: 120%, y: 120%)[\(] 1 \/ 4 \, \( 1 \, 0 \, 0 \) \, \( 0 \, 0 \, 0 \) #scale(x: 120%, y: 120%)[\)] \, $

$ \( i' \, Y' \, Z' \) = #scale(x: 120%, y: 120%)[\(] 1 \/ 2 \, \( sqrt(3) \, 1 \, 1 \) \, \( 1 \, 1 \, 1 \) #scale(x: 120%, y: 120%)[\)] . $

In both cases (56) gives $s = \( 1 \/ 8 \, 1 \/ 4 \, 1 \/ 4 \)$ and $c = \( 1 \/ 4 \, 1 \/ 4 \, 1 \/ 4 \)$. The responses in (78) differ by $R \/ \( 2 G \)$. Both references are realized by the four-outcome model of Section 26. An additional #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Sparse.lean#L50")[uncoupled gain] can also determine the reference locally.
]

#pagebreak()

// 39　From local readings to a static system
#sheet(13.7pt,12.1pt,22.2pt)[
= 39　From local readings to a static system
Fix spatial markings and surfaces carried by the normal flow. Write the spatial metric on their collars as $h_t \( z \, x \)$. Fixed coordinate values need not imply fixed lengths. For the same material or geometric marker $x$, collar position $z$ and every spatial direction $v$, the static hypothesis is

#numberedeq("83")[$ h_t \( z \, x \) \( v \, v \) = h_r \( z \, x \) \( v \, v \) quad upright("for all ") t \, r . $]

For normal evolution this excludes both expansion and shear. With a shift one must first pull back along the selected normals. Neither fixed volume nor coordinates preserving the coordinate volume element suffice.

== 39.1　Compare raw instruments first
Use (61) for the complete slice realizations and one early reference. By #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Inversion.lean#L36")[transport of gain] and Theorem 15, for every real setting $b$,

$ S_t \( b \) = i \/ \( 1 + b^2 \) = S_r \( b \) . $

By polarization (83) fixes all bilinear coefficients. The area measure, radius, intrinsic curvature and outward form follow from the same spatial collar and the same sampling prescription. Holding the current tangent rods fixed when differentiating gives

$ Y_(a b) = frac(R, 2 N) thin partial_t h_t \( e_a \, e_b \) = 0 . $

All six settings now agree at every patch. Equation (82) gives #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Rigid.lean#L78")[equality of the raw reconstructions]. Theorem 20, allowing separate calibrations at the two epochs, gives #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Rigid.lean#L84")[conservation on each surface]. The lapse need never be constant in time.

A clock field with a changing spatial pattern need not realize time translations of the spacetime. The comparison uses the spatial rods and adjacent patches after pullback. It needs no isometry identifying the four-dimensional metrics at different times.
]

#pagebreak()

// 39.2　Combining the layers
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 39.2　Combining the layers
]
Use an ordered family of surfaces exhausting the region under study. Write $sigma$ for a sweep, $u$ for its parameter and $m_t^sigma \( u \)$ for its mass profile. A closed space can have two regular centers. Assign zero at a degenerate endpoint only when the limit is zero.

#strong[Global calibration principle.] Each segment has a nonnegative cost. Costs add under concatenation, and each covers at least the absolute difference of endpoint masses. Retain the least cost meeting these tests. In particular, opposite changes on two hemispheres cannot cancel.

#statement[#strong[Theorem 22 (least additive total).] On each closed interval the least cost is the total variation of the mass profile. On an unbounded sweep take the supremum over finite measurements.]

#numberedeq("84")[$ E_sigma \( t \) = sup_(u_0 lt.eq dots.h.c lt.eq u_n) sum_(j = 1)^n \| m_t^sigma \( u_j \) - m_t^sigma \( u_(j - 1) \) \| . $]

#strong[Proof.] Every feasible cost bounds every finite sum and thus the supremum. Conversely, inserting a prescribed join into a partition never decreases the sum. Combining partitions of the two parts gives the reverse inequality, proving additivity of (84). Two points give the endpoint condition.

This total is invariant under #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Variation.lean#L89")[reversal and monotone relabeling]. Its range is $\[ 0 \, oo \]$. An infinite value is not a finite physical energy. For a nonempty class $cal(A)$ specified geometrically before observing the outcome, one may further define

#numberedeq("85")[$ E_(*) \( t \) = inf_(sigma in cal(A)) E_sigma \( t \) . $]

Taking the infimum is an additional global choice. Different classes need not agree.

A signed endpoint difference would vanish between regular centers. Adding a nonzero nonnegative additive term respects the three constraints but loses minimality. This identifies the extra physical choice in the global prescription.
]

#pagebreak()

// 39.3　Static totals and a dynamic remainder
#sheet(13.7pt,12.1pt,22.2pt)[
#metadata("static") <static>
#[#show heading.where(level:2):it=>firstsub(it.body)
== 39.3　Static totals and a dynamic remainder
]
#statement[#strong[Theorem 23 (conditional gravitational result).] Use one preparation pair satisfying (61), a positive reference, the tests of Section 38 and the rules (84)--(85) on a fixed sweep class. If (83) holds on each marked collar, then]

#numberedeq("86")[$ E_sigma \( t \) = E_sigma \( r \) quad \( sigma in cal(A) \) \, #h(2em) E_(*) \( t \) = E_(*) \( r \) . $]

#strong[Proof.] Section 39.1 fixes each surface value and hence each finite sum. Take the supremum and then the infimum. This #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Bridge.lean#L53")[system theorem] needs no condition at infinity. One finite value implies the same finite value at every epoch.

== 39.4　When shape and speed enter
Write $Xi_t = chevron.l k + det Y - det Z chevron.r_(A \, t)$, distinguishing this factor from the area-channel integral of (73). Suppress the sweep and leaf indices and put $lambda = R_t \/ R_r$. Equation (82) gives on each leaf

#numberedeq("87")[$ m_t = frac(R_t Xi_t, 2 G) \, quad delta = m_t - m_r = \( lambda - 1 \) m_r + frac(R_t, 2 G) \( Xi_t - Xi_r \) . $]

Set the correction to zero at a regular zero cap. Substitution of the mass in (87) into (84) gives the exact evolving total. Write $D_sigma = upright(V a r)_sigma delta$ and $D = sup_sigma D_sigma$. The partition triangle inequality gives

#numberedeq("88")[$ E_(*) \( t \) lt.eq E_(*) \( r \) + D \, #h(2em) E_(*) \( r \) lt.eq E_(*) \( t \) + D . $]

Each individual sweep satisfies #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Variation.lean#L111")[the corresponding inequalities]. These formulas avoid subtraction of infinities. Finite readings at individual leaves need not have a finite total.
]

#pagebreak()

// 39.5　Binding, noncompact ends and the zero point
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 39.5　Binding, noncompact ends and the zero point
]
The mass in Theorem 23 includes a geometric contribution. In the static spherical clusters of Section 27, let $R$ be area radius, $l$ proper radial distance and $y = d R \/ d l > 0$. Both normal forms are shear free. The angular reading gives

$ m \( R \) = frac(R, 2 G) \( 1 - y^2 \) \, #h(2em) d V_h = 4 pi R^2 thin d l . $

Along the monotone sweep from a regular center, the constraint $d m \/ d R = 4 pi R^2 epsilon.alt$ makes the finite variation sums telescope. Taking the supremum gives #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Ends.lean#L48")[the one-end identity] and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Ends.lean#L57")[the binding correction].

#numberedeq("89")[$ E_sigma = integral y epsilon.alt thin d V_h \, #h(2em) E_sigma + integral \( 1 - y \) epsilon.alt thin d V_h = E_(upright(p r o p)) . $]

On this branch $0 < y lt.eq 1$. The additive form remains meaningful over extended nonnegative reals. The Plummer-type example in Section 27.2 gives $a \/ \( 16 G \)$ and a positive binding correction.

#strong[Convergence in space.] The noncompact cluster in (28) also fits the new calibration. Local symmetric gains stay bounded and $G m \( R \) \/ R arrow.r 0$. Yet $m \( R \) arrow.r oo$. Isotropy gives the same profile for the directional rule, so (84) #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Ends.lean#L74")[still diverges]. A reference fixed in time cannot bound sums over arbitrarily many spatial shells.

#strong[Positivity.] Every calibrated directional patch in flat vacuum reads zero even with a positive-contrast test record. Nonnegativity of the variation is a property of the aggregation rule. Strict positivity on a sweep requires a nonzero mass difference somewhere.

#strong[Endpoint terms.] Keeping the metric, clocks, matter and protocol fixed, a pure endpoint addition to the action leaves every surface reading unchanged. It therefore leaves (84) unchanged. Different global rules can still combine the same readings differently.
]

#pagebreak()

// 40　Resolving the two expanding visits
#sheet(13.7pt,12.1pt,22.2pt)[
= 40　Resolving the two expanding visits
Take a closed round geometry with proper time $t$, $a > 0$ and $v = dot(a)$. Use polar angle $chi$ to mark nested spheres.

$ d s^2 = - d t^2 + a^2 \( d chi^2 + sin^2 chi thin d Omega^2 \) \, #h(2em) R = a sin chi . $

The angular rates are $x = v sin chi \, med y = cos chi$. The normalized intrinsic curvature is one, and there is no shear. Both (70) and (78) give

#numberedeq("90")[$ m \( chi \) = M sin^3 chi \, #h(2em) M = frac(a, 2 G) \( 1 + v^2 \) \, #h(2em) E_(upright(r o u n d)) = 2 M . $]

The profile increases from the north pole to the equator, then falls to zero at the south pole. Equation (84) therefore #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ClosedTotal.lean#L53")[counts both hemispheres]. The signed difference of endpoint values vanishes.

On the equator the spatial normal rate vanishes. Transmit only $s = S_v$. Equation (58) gives

#numberedeq("91")[$ E_(upright(r o u n d)) = frac(a i, G s) \, #h(2em) E_t / E_r = a_t / a_r s_r / s_t = frac(a_t \( 1 + v_t^2 \), a_r \( 1 + v_r^2 \)) . $]

#statement[#strong[Proposition 24 (the two events distinguished).] In the solution of Section 30 two visits to $a = 1$ have speeds $1 \/ 32$ and $3 \/ 32$. The same positive reference gives]

#numberedeq("92")[$ s_0 / i = 1024 / 1025 \, quad s_pi / i = 1024 / 1033 \, quad E_pi - E_0 = frac(1, 128 G) . $]

The sum is unchanged and the symmetric gain strictly decreases. Equation (91) recovers the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Returned.lean#L65")[mass gap] in the original example. If the scale stays fixed throughout, the speed vanishes and $E_(upright(r o u n d)) = a \/ G$ is constant.

The small effect in (92) can be checked with rational arithmetic. The squared speed difference is $\( 9 - 1 \) \/ 1024$. Half enters the equatorial mass gap. Including both caps gives the full difference.
]

#pagebreak()

// 40.1　Prediction without the later speed
#sheet(13.7pt,12.1pt,22.2pt)[
#metadata("forecast") <forecast>
#[#show heading.where(level:2):it=>firstsub(it.body)
== 40.1　Prediction without the later speed
]
Equation (91) uses the current coupling of the instrument. The closed collisionless model of Section 29 permits a forecast. Use earlier observed weights $N_(j \, r)$, rest masses $m_j$ and the labels $k_j$ obtained from the early physical momenta. Define

#numberedeq("93")[$ F_r \( b \) = frac(2, 3 pi) sum_j N_(j \, r) sqrt(m_j^2 + k_j^2 \/ b^2) #h(2em) \( b > 0 \) . $]

#statement[#strong[Theorem 25 (from trajectories to gains).] Assume the free paths of Section 29, one-to-one tracking of labels with fixed statistical weights, the Einstein normal constraint at both events and (61) for the detector. For endpoints with $a_t gt.eq a_r$,]

#numberedeq("94")[$ s_t = frac(a_t i, 2 G F_r \( a_t \)) \, #h(2em) v_t^2 = frac(2 G F_r \( a_t \), a_t) - 1 \, #h(2em) E_t = 2 F_r \( a_t \) . $]

#strong[Proof.] The free equations in the radial frame give a zero derivative for $a^2 \( epsilon_j^2 - m_j^2 \)$. This yields the particle energies in (93). Matched tracking makes the count sums equal. Neither step assumes that a particle keeps its energy.

The normal constraint and (48) give $M_t = F_r \( a_t \)$. Combining (90) and (91) proves (94). Put $lambda = a_t \/ a_r$. Since $lambda^(- 1) M_r lt.eq M_t lt.eq M_r$ and $s_t lt.eq i$,

#numberedeq("95")[$ lambda s_r lt.eq s_t lt.eq lambda^2 s_r \, #h(2em) lambda lt.eq 1 + v_r^2 . $]

#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Prediction.lean#L29")[The full proof] computes the right sides from the early spectrum and the specified later scale. A sign measurement is still needed to identify the direction of motion.
]

#pagebreak()

// 40.2　Which scales admit a real speed?
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 40.2　Which scales admit a real speed?
]
Fix the earlier spectrum. Put $c = 1 + v_r^2$ and $Delta \( b \) = 2 G F_r \( b \) - b$. The sign of this one-variable function determines whether the given scale admits a real speed.

#statement[#strong[Theorem 26 (upper scale).] There is exactly one positive $b_(*)$ with $Delta \( b_(*) \) = 0$, and]

#numberedeq("96")[$ a_r sqrt(c) lt.eq b_(*) lt.eq a_r c \, quad exists v in bb(R) : med b \( 1 + v^2 \) = 2 G F_r \( b \) quad arrow.l.r.double quad b lt.eq b_(*) . $]

#strong[Proof.] Every term of (93) is nonincreasing, so the reserve is continuous and strictly decreasing. The bounds in (48) give opposite weak signs at the endpoints. Continuity and strict monotonicity give the unique zero. When the reserve is nonnegative take $v = sqrt(Delta \( b \) \/ b)$. #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Gate.lean#L70")[This proves the criterion.]

#graphic("figures/gate.svg")[Figure 10　Initial c = 4. Symmetric fractions for massless particles, an intermediate momentum and cold dust reach one at different scales.]

The middle curve has initial momentum equal to rest mass. The speed vanishes at a root. The constraint tests admissible states. It does not guarantee that a solution reaches that scale or bounces there.
]

#pagebreak()

// 41　A volume rate still misses shear
#sheet(13.7pt,12.1pt,22.2pt)[
#metadata("shear") <shear>
= 41　A volume rate still misses shear
Strengthen the input once more. Give the observer the entire instantaneous intrinsic metric, the overall scale and speed, even the full history of each local volume element relative to the observation epoch. We construct two events in one gravitating solution.

Take a synchronous spherical metric on $bb(R) times S^3$ with $0 < epsilon.alt lt.eq 1 \/ 200$. Here $epsilon.alt$ denotes the amplitude.

#numberedeq("97")[$ d s^2 = - d t^2 + X^2 d chi^2 + R^2 d Omega^2 \, #h(2em) 0 lt.eq chi lt.eq pi . $]

Set the reference length and time units to one. Let

#numberedeq("98")[$ a = 1 + epsilon.alt sin \( 2 t \) \, quad f = epsilon.alt sin t \, quad w = 1 + f sin^2 chi \, quad X = a \/ w^2 \, quad R = a w sin chi . $]

Since $a \, w gt.eq 1 - epsilon.alt > 0$, the radial coefficient stays positive and the area radius is positive in the interior. The key cancellation is exact in the local volume element.

#numberedeq("99")[$ X R^2 = a^3 sin^2 chi \, #h(2em) d V \( t + pi \) = d V \( t \) . $]

The two times $0 \, pi$ have identical intrinsic metrics and the same volume scale and speed $a = 1 \, med dot(a) = 2 epsilon.alt > 0$. Yet $dot(f)$ reverses sign. Angular rods give

#numberedeq("100")[$ U = dot(R) = \( dot(a) w + a dot(f) sin^2 chi \) sin chi \, quad Q = R_chi / X = w^2 \( 1 + 3 f sin^2 chi \) cos chi . $]

At the equator these give $U = 3 epsilon.alt$ and $U = epsilon.alt$. Shear here means unequal radial and angular expansion in three dimensions. Within each orbit sphere the two tangent rates still agree.
]

#pagebreak()

// 41.1　The gap at identical volume histories
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 41.1　The gap at identical volume histories
]
Equation (72) gives the mass profiles at the two events,

#numberedeq("101")[$ m_plus.minus \( chi \) = frac(sin^3 chi, 2 G) [1 + epsilon.alt^2 \( 2 plus.minus sin^2 chi \)^2] . $]

The plus sign denotes time zero. Put $z = sin chi$. On $0 lt.eq z lt.eq 1$ the derivative of $2 G m_plus.minus$ is

$ z^2 #scale(x: 120%, y: 120%)[\[] 3 + epsilon.alt^2 \( 2 plus.minus z^2 \) \( 6 plus.minus 7 z^2 \) #scale(x: 120%, y: 120%)[\]] gt.eq 0 . $

Both profiles therefore increase to the equator and decrease to zero. For this spherical sweep (84) gives

#numberedeq("102")[$ E_0 = frac(1 + 9 epsilon.alt^2, G) \, #h(2em) E_pi = frac(1 + epsilon.alt^2, G) \, #h(2em) E_0 - E_pi = frac(8 epsilon.alt^2, G) . $]

#graphic("figures/shear.svg")[Figure 11　Coincident volume records and distinct masses. On the right the static term is removed and the result divided by squared amplitude.]

This holds for every admissible amplitude. To supplement the volume record, the two inputs in (100) suffice to #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Shear.lean#L79")[recover every sphere].
]

#pagebreak()

// 41.2　Computing the source from the metric
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 41.2　Computing the source from the metric
]
To test the geometry as a gravitating system, first compute the Einstein tensor, then construct a local model satisfying the matter equations. Use the orthonormal frame

$ e_0 = partial_t \, quad e_1 = X^(- 1) partial_chi \, quad e_2 = R^(- 1) partial_theta \, quad e_3 = \( R sin theta \)^(- 1) partial_phi . $

Put $cal(D) = e_1$, $alpha = dot(X) \/ X$, $beta = dot(R) \/ R$ and $h = Q \/ R$, and write

$ K = frac(1 - Q^2, R^2) \, quad L = - frac(cal(D) Q, R) \, quad u = dot.double(X) / X \, quad v = dot.double(R) / R . $

For example, $\[ e_0 \, e_1 \] = - alpha e_1$ and $\[ e_1 \, e_2 \] = - h e_2$. The brackets, zero torsion and metric compatibility uniquely determine #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Chart.lean#L87")[the connection]. Directional derivatives of the connection retain $cal(D) alpha \, cal(D) beta$.

Denote the normalized stress by $hat(T) = 8 pi G T$. Write $rho \, j \, p \, q$ for its $00 \, 01 \, 11 \, 22$ components, with both frame indices lowered. Contraction of the curvature gives

#numberedeq("103")[$ rho = K + 2 L + 2 alpha beta + beta^2 \, #h(2em) j = 2 \[ \( alpha - beta \) h - cal(D) beta \] \, $]

#numberedeq("104")[$ p = - K - beta^2 - 2 v \, #h(2em) q = - L - alpha beta - u - v . $]

The azimuthal pressure equals $q$, and the other independent components vanish. In particular the tangential sectional curvature is $K + beta^2$. Equation (80) thus yields the mass used in (101).

In general $j$ does not vanish. It is #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Components.lean#L93")[an internal momentum component]. Setting it to zero at the outset would exclude this example.
]

#pagebreak()

// 41.3　Poles and the dominant energy condition
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 41.3　Poles and the dominant energy condition
]
Set $z = sin^2 chi$, $b = f z$, $P \( b \) = \( 1 + b \)^2 \( 1 + 3 b \)$ and $P_1 \( b \) = 5 + 7 b + 3 b^2$. Use $P - 1 = b P_1$ to cancel the apparent polar denominator in $K$. Then

#numberedeq("105")[$ K = frac(P^2 - f P_1 \( P + 1 \), a^2 w^2) \, #h(2em) L = frac(w \[ P - 2 f \( 1 - z \) P' \], a^2) . $]

Also $j = - 2 dot(f) sin chi cos chi \( 5 + 9 b \) \/ a$. Write $Z = cos chi$, so $d Z = - sin chi thin d chi$. #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Poles.lean#L43")[The polar factorization] shows that $X^2 - a^2 w^2$ and $p - q$ both contain the factor $z$, while $j$ contains $sin chi$.

The spatial metric is a smooth multiple of the unit round metric plus a smooth multiple of $d Z^2$. The same decomposition handles the anisotropic stress and flux. The remaining coefficients are smooth global functions with only nonzero powers of $a \, w$ in denominators.

For (98) interval estimates give $17 \/ 20 lt.eq K \, L lt.eq 23 \/ 20$, $\| alpha \| \, \| beta \| lt.eq 1 \/ 40$ and $\| u \| \, \| v \| lt.eq 1 \/ 25$. Substituting in (103) and (104) and bounding the flux separately gives

#numberedeq("106")[$ rho gt.eq 5 \/ 2 \, #h(2em) \| j \| lt.eq 1 \/ 10 \, #h(2em) - 5 \/ 4 lt.eq p \, q lt.eq - 3 \/ 4 . $]

Normalize two nonzero future causal vectors to $\( 1 \, upright(bold(x)) \)$ and $\( 1 \, upright(bold(y)) \)$. The spatial bilinear term has magnitude at most $5 \/ 4$ and the combined flux terms at most $1 \/ 5$. The stress pairing is strictly positive, satisfying #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Material.lean#L51")[the strict dominant energy test].
]

#pagebreak()

// 41.4　An explicit local matter model
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 41.4　An explicit local matter model
]
Assigning an Einstein tensor leaves open which matter realizes it. Use four local field coordinates defining a map $phi.alt$ into an internal copy of $bb(R) times S^3$. The model is reconstructed for this particular family of solutions.

Prescribe the functions in (97)--(104) on the target, denoting its reference metric and normalized stress by $g_0 \, hat(T)_0$. Choose a target metric $M$ and a potential $V$ as

#numberedeq("107")[$ M = hat(T)_0 + 2 g_0 \, #h(2em) V = frac(rho - p - 2 q, 2) - 2 . $]

By (106) the temporal coefficient is at least $1 \/ 2$ and the spatial ones at least $3 \/ 4$. The cross term obeys $2 \| j t x \| lt.eq \( t^2 + x^2 \) \/ 10$. Thus $M$ is positive definite and $V > 0$. Take the matter Lagrangian

#numberedeq("108")[$ 8 pi G cal(L)_m = - 1 / 2 g^(mu nu) M_(a b) \( phi.alt \) partial_mu phi.alt^a partial_nu phi.alt^b - V \( phi.alt \) . $]

Evaluate at the identity map with $g = g_0$. Since $1 / 2 upright(t r)_g M + V = 2$, the variational stress is exactly $M - 2 g = hat(T)_0$. This #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Divergence.lean#L58")[algebraic identity] holds in any frame.

The couplings depend on field values. In the variation keep the target functions fixed and vary the spacetime metric and fields independently. No external driver is present. The reconstruction makes no claim that this material occurs in nature or that its solution is stable.
]

#pagebreak()

// 41.5　Direct field-equation test
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 41.5　Direct field-equation test
]
Lower the target index of the Euler equation of (108). At the identity map the trace of the connection difference minus the potential gradient takes the following form in spacetime covariant derivatives,

$ cal(E)_a = g^(b c) #scale(x: 120%, y: 120%)[\(] nabla_b M_(c a) + nabla_c M_(b a) - nabla_a M_(b c) #scale(x: 120%, y: 120%)[\)] \/ 2 - partial_a V . $

Substitution of (107) makes both angular components vanish. The remaining components are

#numberedeq("109")[$ cal(E)_0 = - dot(rho) + cal(D) j + 2 h j - alpha \( rho + p \) - 2 beta \( rho + q \) \, $]

#numberedeq("110")[$ cal(E)_1 = - dot(j) + cal(D) p - 2 \( alpha + beta \) j + 2 h \( p - q \) . $]

Differentiate (98)--(105) and use $\[ partial_t \, cal(D) \] = - alpha cal(D)$. Both right sides vanish identically. Lean differentiates the functions and checks #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Equations.lean#L27")[both cancellations] and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Euler.lean#L60")[the lowered field equations]. An independent program recomputes them in coordinates. No vanishing stress divergence is supplied as an input.

== 41.6　An identifiability bound
#statement[#strong[Theorem 27 (shear on one history).] For the spherical sweep of (97), any prediction $b_t$ based only on conserved tags, the current spatial metric, volume scale and its speed incurs at least the following error at one of the two observations.]

#numberedeq("111")[$ max { \| b_0 - E_0 \| \, \| b_pi - E_pi \| } gt.eq 4 epsilon.alt^2 \/ G . $]

#strong[Proof.] Equal inputs give equal predictions. Apply #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Shear.lean#L65")[the triangle inequality] to (102). By (99), adding the full volume history labeled by relative time still leaves the inputs equal.
]

#pagebreak()

// 42　Different sweeps on one round sky
#sheet(13.7pt,12.1pt,22.2pt)[
= 42　Different sweeps on one round sky
Once all local calibrations are fixed, is (84) independent of the family of surfaces? On the same round slice as in Section 40, isotropy makes the spacetime sectional curvature of every spatial tangent plane $\( 1 + v^2 \) \/ a^2$. Equation (80) gives

#numberedeq("112")[$ m_(upright(s e c)) = M (frac(A, 4 pi a^2))^(3 \/ 2) \, #h(2em) M = frac(a \( 1 + v^2 \), 2 G) . $]

Only the area along the sweep remains to be studied. Write $chi$ for polar distance in angular units and put $u = cos theta$. Use a sweep parameter $r in \[ 0 \, pi \]$. Replace the standard spheres by the radial graphs

#numberedeq("113")[$ chi \( r \, u \) = r + 1 / 2 sin r thin sin \( omega u \) . $]

Along each direction $partial_r chi gt.eq 1 \/ 2$ and the endpoints remain $0 \, pi$. Each ray is covered exactly once. Every regular leaf is a smooth embedded two-sphere. The function $u$ is the height on the unit two-sphere, smooth also at the poles.

== 42.1　Computing the area
At fixed $r$ put $s = sin chi$. Dividing the induced metric by $a^2$ gives diagonal entries $chi_u^2 + s^2 \/ \( 1 - u^2 \)$ and $s^2 \( 1 - u^2 \)$ with zero cross term. Thus #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Corrugation.lean#L48")[the area ratio] is

#numberedeq("114")[$ B_omega \( r \) = frac(A, 4 pi a^2) = 1 / 2 integral_(- 1)^1 s sqrt(s^2 + \( 1 - u^2 \) chi_u^2) thin d u . $]

Without deformation $B_0 \( r \) = sin^2 r$. The two endpoint areas vanish at every frequency. For fixed frequency the integrand in (114) extends continuously to the boundary of the parameter rectangle.
]

#pagebreak()

// 42.2　Unbounded variation between the same poles
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 42.2　Unbounded variation between the same poles
]
#statement[#strong[Theorem 28 (dependence on the sweep).] On one round slice, (84) has no common finite bound over sweeps, even with spherical topology and fixed centers. For $omega gt.eq 64$,]

#numberedeq("115")[$ B_omega \( pi \/ 2 \) gt.eq omega / 32 \, #h(2em) E_omega gt.eq 2 M omega / 32 > E_0 = 2 M . $]

#strong[Proof.] At mid-sweep $s gt.eq 1 \/ 2$. The integrand in (114) is at least $omega sqrt(1 - u^2) \| cos \( omega u \) \| \/ 4$ and hence at least $omega \( cos^2 \( omega u \) - u^2 \) \/ 4$. The integral of the parenthesis is

$ 1 / 3 + frac(sin \( 2 omega \), 2 omega) gt.eq 1 / 4 . $

Include the prefactor in (114). The partition consisting of the two endpoints and the middle leaf then gives #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Width.lean#L66")[the lower bound on the total] by (112).

#graphic("figures/sweep.svg")[Figure 12　Two sweeps in the same round space. Polar angle against height on the left and normalized area along each sweep on the right.]

Changing the shapes of the leaves differs from relabeling a sweep. Finite individual surface readings do not ensure a finite supremum over all sweeps.
]

#pagebreak()

// 42.3　How much does minimization remove?
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 42.3　How much does minimization remove?
]
Consider sweeps by spheres starting and ending at zero area. Require that the class contain the round sweep and that every sweep contain at least one leaf of area at least $4 pi a^2$. This test uses only geometry.

#statement[#strong[Proposition 29 (minimization for a sweep class).] Over a class passing the area test, the minimum total variation of (112) satisfies]

#numberedeq("116")[$ E_(*) = frac(a \( 1 + v^2 \), G) = frac(a i, G S_v) . $]

#strong[Proof.] At the specified leaf the mass is at least $M$. The three-point partition bounds each variation below by $2 M$. The round sweep attains it by (90). Finally apply (91). This is a #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Selection.lean#L25")[sufficient area criterion].

Take the paths in (113) with $omega = 0$ and all $omega gt.eq 64$. Equation (115) directly verifies #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Selection.lean#L46")[the test for every sweep]. The infimum in this class is finite and attained, while the supremum is infinite. Its #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Prediction.lean#L29")[particle forecast] remains (94).

== 42.4　Limits of the example
The area test is not imposed on arbitrary spaces. Equation (116) neither establishes the required sweep class on every topology nor identifies sweep minimization with optimization over reference isometric embeddings \[33\].

Different paths can use different normal frames. Normal boosts leave the patch response invariant. Replacing the surface can change both the area and which sectional curvatures are sampled. These choices have different consequences.
]

#pagebreak()

// 43　Two experiments for quantum rates
#sheet(13.7pt,12.1pt,22.2pt)[
#metadata("quantumrate") <quantumrate>
= 43　Two experiments for quantum rates
Replacing an operator rate with its mean in (56) can discard fluctuations. Distinguish a rate acting within the same preparation from a multiplier supplied by an independent copy. Both experiments can conserve the sum while their components differ substantially.

== 43.1　A rate acting on the same score
Let $X$ act real-linearly on scores. At gain $lambda$ constrain the control arm to the graph. One implementation for a self-adjoint rate $V$ uses #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumRate.lean#L34")[the Jordan product].

#numberedeq("117")[$ W_lambda = { \( A \, lambda X A \) } \, #h(2em) X A = \( V A + A V \) \/ 2 . $]

Apply the two optimizations of (55) with $W_lambda$ as template set. A closed graph in a Hilbert realization is the fixed space of orthogonal reflection in it. For the general case, taking the suprema and infima over the original graph still gives the split.

#statement[#strong[Theorem 30 (graph conservation).] Under the slice condition the sums agree for arbitrary choices of rate operators and gains. In particular, two #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumRate.lean#L41")[unitary transformations] can use noncommuting rate operators.]

#strong[Proof.] The residual translation argument in Theorem 15 works for every additive subgroup. Equation (62) gives slice independence. Take a dense linear realization $j$ with $Q \( A \) = norm(j A)^2$ and $L \( A \) = chevron.l d \, j A chevron.r$, so $I = norm(d)^2 \/ 2$. Completing squares yields

#numberedeq("118")[$ O_lambda = 1 / 2 inf_A {norm(d - j A)^2 + lambda^2 norm(j \( X A \))^2} . $]
]

#pagebreak()

// 43.2　Which second moment is recovered?
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 43.2　Which second moment is recovered?
]
Suppose a bounded operator $T$ satisfies $T j A = j \( X A \)$. This requires a well-defined action after quotienting out zero-cost scores. Write $M_T = norm(T d)^2 \/ 2$ and $q_T \( lambda \) = O_lambda \/ lambda^2$.

#statement[#strong[Theorem 31 (finite-resolution bound).] For $lambda eq.not 0$,]

#numberedeq("119")[$ frac(M_T, 1 + lambda^2 norm(T)^2) lt.eq q_T \( lambda \) lt.eq M_T \, #h(2em) lim_(lambda arrow.r 0) q_T \( lambda \) = M_T . $]

#strong[Proof.] Approximate $d$ by the dense image in (118) for the upper bound. The triangle and two-term Cauchy inequalities give

$ lambda^2 norm(T d)^2 lt.eq \( 1 + lambda^2 norm(T)^2 \) #scale(x: 120%, y: 120%)[\(] norm(d - j A)^2 + lambda^2 norm(j \( X A \))^2 #scale(x: 120%, y: 120%)[\)] . $

Taking the infimum gives the lower bound. This moment weights the rate by the preparation contrast vector $d$.

== 43.3　Without a uniform operator norm
Suppose $d = j b$ and there is a vector $h$ satisfying $chevron.l j X b \, j X A chevron.r = chevron.l h \, j A chevron.r$ for all scores in the domain. Put $M = norm(j X b)^2 \/ 2$. A second pair of #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Domain.lean#L35")[finite-gain bounds] is

#numberedeq("120")[$ M - lambda^2 norm(h)^2 \/ 2 lt.eq q_X \( lambda \) lt.eq M . $]

Take $A = b$ for the upper bound. For the lower bound the right side of the next identity is a sum of nonnegative terms.

$ norm(d - j A)^2 + lambda^2 norm(j X A)^2 - 2 lambda^2 M + lambda^4 norm(h)^2 $

$ = norm(d - j A - lambda^2 h)^2 + lambda^2 norm(j X b - j X A)^2 . $

The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Domain.lean#L25")[domain condition] need not hold for an arbitrary unbounded rate.
]

#pagebreak()

// 43.4　Surface response weighted by contrast
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 43.4　Surface response weighted by contrast
]
First keep the area radius classical. Extend the calibration of (70) by an independent test. Let the response to two Hilbert inputs be $F \( 0 \, 0 \) + B \( u \, v \)$ with $B$ symmetric bilinear. Match equal inputs to the scalar calibration,

$ F \( 0 \, 0 \) + B \( w \, w \) = F \( norm(w) \/ norm(d) \, norm(w) \/ norm(d) \) . $

For $i = I > 0$, #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Polarization.lean#L49")[polarization] by sums and differences gives uniquely

$ B \( u \, v \) = frac(R, 2 G) frac(chevron.l u \, v chevron.r, norm(d)^2) . $

Let $T \, W$ act in the temporal and spatial channels. Take $u = T d + W d \, med v = T d - W d$. The cross terms cancel, so

#numberedeq("121")[$ m_d = frac(R, 2 G) (1 + frac(M_T - M_W, i)) = lim_(lambda arrow.r 0) hat(m)_lambda . $]

In $hat(m)_lambda$ replace the two limiting moments by the observable statistics $q_T \, q_W$ from (119). With $b = R lambda^2 \/ \( 2 G i \)$, subtraction of the two pairs of bounds gives #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumSurface.lean#L43")[the deterministic interval].

#numberedeq("122")[$ hat(m)_lambda - b norm(W)^2 q_W lt.eq m_d lt.eq hat(m)_lambda + b norm(T)^2 q_T . $]

The interval covers bias due to finite gain. Sampling error requires separate analysis. A rate can annihilate a contrast in the cost space even when the rate has a substantial second moment in the original state.
]

#pagebreak()

// 43.5　An independent copy and a qubit blind spot
#sheet(13.7pt,12.1pt,20.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 43.5　An independent copy and a qubit blind spot
]
Use a separate rate sample $V$ and multiply only the control score by it. Put $m = bb(E) \( V^2 \)$. The quadratic cost admits the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Independent.lean#L24")[factorization]

$ bb(E) thin Q \( V B \) = m Q \( B \) . $

In this experiment the signal-arm gain is unchanged. The control cost is equivalent to changing the gain to $sqrt(m) thin lambda$. Independent optimization of the two components gives

#numberedeq("123")[$ S_lambda = frac(I, 1 + lambda^2 m) \, #h(2em) O_lambda = I - S_lambda \, #h(2em) m = frac(i \/ S_lambda - 1, lambda^2) . $]

The last equality requires $lambda eq.not 0$ and a transported $i = I > 0$. Even when $V$ has zero mean this detector can register fluctuations.

#statement[#strong[Proposition 32 (qubit counterexample).] Prepare the two eigenstates of Pauli $Z$ and use rate $X$. Since $X Z + Z X = 0$, the same-sample graph contains the perfect template $\( Z \, 0 \)$. Its residual gain vanishes. The independent copy instead measures $X^2 = 1$.]

#graphic("figures/spinrate.svg")[Figure 13　Both sums are one half. At unit gain the two symmetric readings are one half and one quarter.]

The difference is verified with #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Contrast.lean#L89")[explicit complex matrices].
]

#pagebreak()

// 43.6　Ordering when the radius fluctuates
#sheet(13.7pt,12.1pt,20.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 43.6　Ordering when the radius fluctuates
]
Take a positive radius observable $B^(*) B$. Specify the filter $B$ itself in the calibration. Apply it before measuring rates. For a normalized state $omega$ write

#numberedeq("124")[$ b = omega \( B^(*) B \) > 0 \, #h(2em) m \( V \) = frac(omega \( \( V B \)^(*) \( V B \) \), b) gt.eq 0 . $]

This second moment supplies the independent control cost. Prepare the quantum control separately from the signal to obtain the factorization used in (123). Independence is an experimental condition. Isolation alone does not give it.

#statement[#strong[Theorem 33 (radius-first calibration).] Use the symmetric product for the mixed null term. For self-adjoint temporal and spatial rates $U \, V$, calibration by (124) gives]

#numberedeq("125")[$ frac(b, 2 G) \[ 1 + m \( U \) - m \( V \) \] = frac(omega \( B^(*) \( 1 + U^2 - V^2 \) B \), 2 G) . $]

#strong[Proof.] Even when $U V eq.not V U$, the mean of $\( U + V \) \( U - V \)$ and its reverse is $U^2 - V^2$. Theorem 18 fixes the offset and coefficient. The two moments #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumProbe.lean#L67")[are recovered exactly] from the symmetric gains on independent copies.

== 43.7　Order can affect the result
Take $rho = \( 1 + Z \/ 2 \) \/ 2$, $B = 2 + Z$ and $V = X$. The numerator of (124) is $7$. Reversing the order gives $upright(t r) \( rho X B^2 X \) = 3$. #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Ordering.lean#L32")[The two values] differ by four. This observable consequence prevents any claim that conservation of the sum uniquely selects a quantum ordering.
]

#pagebreak()

// 43.8　Six operators and the static implication
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 43.8　Six operators and the static implication
]
Represent the two directional rates by self-adjoint triples $Y \, Z$. Measure the dimensionless intrinsic curvature $hat(k)$ separately. On the three basis axes of (79) use the symmetrized moments of (124) and take a linear expectation of the intrinsic term. No joint spectrum of the six entries is required.

$ cal(Q) \( Y \) = Y_0^2 - Y_1^2 - Y_2^2 \, #h(2em) macron(k) = omega \( B^(*) hat(k) B \) \/ b . $

Write $s \, c$ for the two triples of symmetric readings at the same nonzero gain. Decoding componentwise by (81) and (123) yields #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumShape.lean#L102")[the ordered moment formula].

#numberedeq("126")[$ m = frac(b, 2 G) [macron(k) + frac(d_i \( s \) - d_i \( c \), lambda^2)] = frac(omega #scale(x: 120%, y: 120%)[\(] B^(*) \( hat(k) + cal(Q) \( Y \) - cal(Q) \( Z \) \) B #scale(x: 120%, y: 120%)[\)], 2 G) . $]

Denote the bracket by $Xi$. This gives #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumHistory.lean#L93")[the scale relation]

$ m_t - b_t / b_r m_r = frac(b_t, 2 G) \( Xi_t - Xi_r \) . $

#statement[#strong[Theorem 34 (quantum static implication).] In a common history algebra let directional length observables separate spatial records. Use fixed functions of the record for the filter, intrinsic and spatial settings. The time branch depends on the record and its derivative and vanishes at zero derivative. If each length observable is fixed and the slice condition holds, (126) is constant at each location. Ordered variations and their infimum over a fixed class are constant too.]

#strong[Proof.] Separation fixes the record. Its derivative vanishes. Reference transport fixes all six #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumHistory.lean#L56")[raw statistics]. Apply (126), then #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumHistory.lean#L75")[aggregate].

Fixed mean lengths can hide changes in higher moments. Noncommuting filters also require an order. The theorem imposes rigidity on the observables themselves, which is stronger than constancy of selected macroscopic averages.
]

#pagebreak()

// 44　A physical starting point for conservation
#sheet(13.7pt,12.1pt,22.2pt)[
#metadata("identify") <identify>
= 44　A physical starting point for conservation
Equation (61) is an approximation criterion. Theorem 17 relates it closely to a universal conservation claim. Can the argument start with a physical question involving no prediction, loss or energy? It suffices to ask which preparations a slice can distinguish.

== 44.1　Identifiability of history states
Use a history algebra $frak(A)$ including observables of interactions and gravity, a slice algebra $frak(B)$ and a unital star homomorphism $j$. The letters $X$ and $B$ range over their respective self-adjoint parts.

#strong[Physical hypothesis.] On every complete slice of an isolated system, two history states indistinguishable by all bounded slice experiments are indistinguishable by all bounded history experiments. For states $p \, q$, write

#numberedeq("127")[$ \[ thin forall B \, med p \( j B \) = q \( j B \) thin \] quad arrow.r.double quad \[ thin forall X \, med p \( X \) = q \( X \) thin \] . $]

Complete data are thus required to determine the probability law of the history. Correlations count among the tests. Pointwise means alone generally do not suffice. The hypothesis imposes no common group of transformations between times.

#statement[#strong[Theorem 35 (bounded algebras).] For a unital $C^(*)$ algebra with its full state space, (127) is equivalent to A, B and C in Theorem 17. Moreover, for every $X$ and $delta > 0$ there is a single $B$ satisfying]

#numberedeq("128")[$ p \( \( X - j B \)^2 \) < delta #h(2em) upright("for every state ") p . $]

In (66) the approximating score can depend on the state. Equation (128) reverses the quantifiers. We prove this #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/CStarScope.lean#L31")[stronger conclusion] below.

The history algebra must be specified independently. Defining histories to contain only slice-accessible data would make (127) impossible to falsify. One can include correlation measurements at separated times in the original list of experiments.
]

#pagebreak()

// 44.2　Bounded readings on spaces of arbitrary size
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 44.2　Bounded readings on spaces of arbitrary size
]
In the real vector space $V = frak(A)_(upright(s a))$, let $e$ denote the unit. Define a positive cone $C$. For every state $p$ and filter $Z$ require $p \( Z^(*) X Z \) gt.eq 0$ for membership $X in C$. Define a two-sided bound

#numberedeq("129")[$ W \( X \, s \) quad arrow.l.r.double quad s e + X in C \, quad s e - X in C . $]

Each self-adjoint reading needs some finite bound. In a unital $C^(*)$ algebra use $s = norm(X)$. Continuous functional calculus expresses both $s e plus.minus X$ as positive squares $Y^(*) Y$. Filtering preserves positivity. Lean #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/CStarScope.lean#L18")[uses functional calculus directly].

Bounded functions can probe unbounded fields. Reconstructing an unbounded operator still needs spectral and domain information. Equation (129) places no finiteness condition on spatial volume, shell count or total energy.

If $s > 0$ and (129) holds, filter by $s e - X$ and $s e + X$ respectively. Since $X$ commutes with its own polynomials, the sum of the two nonnegative readings gives

$ 0 lt.eq p #scale(x: 120%, y: 120%)[\(] \( s e - X \) \( s e + X \) \( s e - X \) + \( s e + X \) \( s e - X \) \( s e + X \) #scale(x: 120%, y: 120%)[\)] $

$ = 2 s thin \[ s^2 - p \( X^2 \) \] . $

From $p \( \( X - p \( X \) e \)^2 \) gt.eq 0$ we obtain #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Dispersion.lean#L17")[a uniform bound] and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Dispersion.lean#L57")[the variance bound]

#numberedeq("130")[$ p \( X \)^2 lt.eq p \( X^2 \) lt.eq s^2 . $]

The argument does not require a trace state and holds for noncommuting observables.

Quantifying over all filters makes the test stable under further filtering. The identity filter gives ordinary positivity of expectations. An experiment allowing only one prescribed filter need not support this cone extension argument.
]

#pagebreak()

// 44.3　One pair witnessing a failure of approximation
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 44.3　One pair witnessing a failure of approximation
]
#statement[#strong[Theorem 36 (minimax witness).] Suppose every self-adjoint reading admits a finite bound in (129). For fixed $X$ and $r > 0$ the following three statements #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Minimax.lean#L62")[are equivalent].]

#numberedeq("131")[$ forall B \, med exists p : quad p \( \( X - j B \)^2 \) gt.eq r^2 . $]

#numberedeq("132")[$ exists p \, q : quad p \( j B \) = q \( j B \) med med \( forall B \) \, #h(2em) p \( X \) - q \( X \) = 2 r . $]

#numberedeq("133")[$ exists m \, med forall B : quad m \( \( X - j B \)^2 \) gt.eq r^2 . $]

#strong[Proof.] Assume (131). Set $U = j \( frak(B)_(upright(s a)) \)$. For $u in U$, (130) implies that $W \( X - u \, s \)$ requires $s gt.eq r$. Otherwise enlarging the bound to a positive number below $r$ still contradicts (131).

In $V times V$ write $D = \( e \, e \)$ and $J \( y \) = \( y \, - y \)$. Enlarge $C times C$ to the cone

#numberedeq("134")[$ K = C times C + { J \( u \) + t \[ J \( X \) + r D \] : u in U \, med t in bb(R) } . $]

If $c D in K$, use the negative of the subspace vector to write $\( c + t r \) e plus.minus \( t X - u \) in C$. Addition gives $c + t r gt.eq 0$. If $c < 0$, necessarily $t > 0$. Dividing by $t$ gives $W \( X - u \/ t \, r + c \/ t \)$, contradicting the previous paragraph.

Thus $c D mapsto c$ is positive on the diagonal line. Boundedness puts every pair in $K$ after a sufficiently large common shift. The Riesz positive extension theorem \[35\] gives a positive linear functional $f$ with $f \( D \) = 1$.

The enlarged cone may contain entire lines. Every positive functional must vanish along them. These equalities will split one functional into two normalized states that agree on the slice.
]

#pagebreak()

// 44.4　From positive extension to an observable loss
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 44.4　From positive extension to an observable loss
]
The subspace in (134) contains the negatives of its vectors, so $f$ vanishes on it. Set

#numberedeq("135")[$ p \( y \) = 2 f \( 0 \, y \) \, quad q \( y \) = 2 f \( y \, 0 \) \, #h(2em) p \( X \) - q \( X \) = 2 r . $]

Both states are normalized since $e in U$. Positivity and projection to the self-adjoint part let them #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/PairStates.lean#L20")[extend to the algebra]. They agree on $U$, proving (132).

Put $m = \( p + q \) \/ 2$ and $Y = X - j B$. By (130) and the two-square inequality,

$ m \( Y^2 \) gt.eq frac(p \( Y \)^2 + q \( Y \)^2, 2) gt.eq frac(\( p \( Y \) - q \( Y \) \)^2, 4) = r^2 . $

This gives (133), which implies (131) immediately and completes the proof of Theorem 36.

#strong[Proof of Theorem 35.] If (128) fails, set $r = sqrt(delta)$. Equation (131) produces a pair violating (127). Conversely, if (127) fails, order the states to obtain a positive gap. Equation (133) contradicts (66). Apply Theorem 17.

#strong[A measurable witness.] Assume $W \( X \, L \)$ with $L > 0$. The pair in (132) has zero label signal on the slice. In the full experiment use the score $r X \/ L^2$. Equations (53) and (130) give

#numberedeq("136")[$ I_(upright(h i s t o r y)) gt.eq frac(r^2, 2 L^2) \, #h(2em) I_(upright(s l i c e)) = 0 . $]

This #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Visible.lean#L58")[lower bound on loss] holds for arbitrary choices of the two rates.

#strong[Sharpness.] Take two outcomes with readings $L \, - L$. Each preparation is concentrated on one outcome. Only constants are accessible on the slice. Then $r = L$, the full gain is $1 \/ 2$ and (136) is attained.
]

#pagebreak()

// 44.5　Checking identifiability from local evolution
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 44.5　Checking identifiability from local evolution
]
Equation (127) contains none of the quantities whose conservation is at issue. Theorem 35 shows that in these algebras it is as strong as the universal claim. It therefore needs an independent dynamical justification.

#statement[#strong[Proposition 37 (staged propagation).] Consider history observables $X_(n \, i)$. The stage index $n = 0 \, 1 \, dots.h$ can enumerate both past and future relative to a slice. Every initial observable comes from the slice. For each output at the next stage suppose finitely many inputs and a fixed function suffice, for all states, to give]

#numberedeq("137")[$ p \( X_(n + 1 \, i) \) = F_(n \, i) #scale(x: 120%, y: 120%)[\(] p \( X_(n \, k_1) \) \, dots.h \, p \( X_(n \, k_m) \) #scale(x: 120%, y: 120%)[\)] . $]

Suppose further that each history reading $X$ is recovered in expectation by one sequence independent of the state,

#numberedeq("138")[$ lim_(j arrow.r oo) p \( X_(n_j \, i_j) \) = p \( X \) #h(2em) upright("for every state ") p . $]

Then (127) holds. In the setting of Theorem 35, conservation for all preparations follows.

#strong[Proof.] The states agree initially. Equation (137) #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Propagation.lean#L38")[propagates] their agreement by induction. Uniqueness of the limit in (138) gives #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Propagation.lean#L52")[identifiability]. Apply Theorem 35.

The updates can change at every stage. Inputs may include correlations of arbitrary order. The criterion applies to models with local propagation or a convergent truncation scheme. Closing an approximate system on finitely many moments need not give (138).

If only a subset of states is available, the witnesses of Theorem 36 may be inaccessible. One can instead test (61) for each pair.

In finite dimensions a self-adjoint matrix basis turns each prescribed unitary step into a linear update of expectations, including joint observables. The matrix may change from step to step, and inverse steps can propagate backwards.
]

#pagebreak()

// 44.6　From history states to totals including gravity
#sheet(13.7pt,12.1pt,20.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 44.6　From history states to totals including gravity
]
#statement[#strong[Theorem 38 (starting from identifiability).] Suppose physical histories are described by a unital $C^(*)$ algebra and its states. Assume (127) on every comparison slice. Choose two history states $p \, q$ that differ on a self-adjoint reading. At arbitrary times and rate settings,]

#numberedeq("139")[$ S_(x \, t) + O_(x \, t) = S_(y \, u) + O_(y \, u) = i > 0 . $]

With the local calibration and scan rules of Sections 38--39, the classical geometry obeys the static and moving conclusions of (86)--(88) as applicable. With the independent geometry copy, positive filter weights and nonzero detector gain of Sections 43.6--43.8, the quantum readings obey (126) and the two conclusions following it.

#strong[Proof.] Theorems 35 and 15 give equality in (139). Take a separating score $X$ with a positive bound $L$. Use the trial score of the first part of (136) with $r$ equal to half the expectation gap. This gives strictly positive #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Anchor.lean#L23")[gain]. Identical states give zero.

For classical geometry the two calibrations need only pass the same independent tests. Equation (128) applies in the pooled state, and (139) supplies the denominator for inversion. Theorem 23 gives #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L46")[the static result] and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L56")[the dynamic bounds].

The quantum branch keeps the filter order. Invert the independent-copy moments with the same reference and apply Theorem 34 for #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L75")[the static total] and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L87")[the moving correction].

The label preparations supply a positive reference. It ensures neither strictly positive mass nor a finite global total.

#strong[Logical check.] Changing the gravitational calibration or the rule for combining segments can leave (139) fixed while changing energy. The inference uses identifiability, geometry and calibration jointly.
]

#pagebreak()

// 45　A scale law at fixed shape
#sheet(13.7pt,12.1pt,22.2pt)[
= 45　A scale law at fixed shape
Section 41 shows how a volume rate can miss shear. We now give an exact law when the shape is preserved. The reference space may have nonuniform sectional curvature and the leaves need not be round.

== 45.1　From rod rates to two geometric coefficients
Fix spatial labels and normal proper time $tau$. Give the reference metric $h_0$ length units and take the scale factor $a$ to be dimensionless. The physical radius of Section 40 is now the reference radius times $a$.

#numberedeq("140")[$ h_tau = a \( tau \)^2 h_0 \, quad a > 0 \, quad v = frac(d a, d tau) \, quad R = a R_0 \, quad R thin partial_tau log \( a ell_0 \) = R_0 v . $]

On a fixed leaf the normalized area measure is unchanged. Gaussian curvature is divided by $a^2$ and the outward shape operator by $a$, keeping the dimensionless $k \, Z$ fixed. Each tangential rod in (140) has the same #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ScaledSurface.lean#L22")[temporal rate], giving $Y = R_0 v thin upright(bold(1))$.

With $chevron.l dot.op chevron.r_0$ denoting the reference area average, (82) gives two time-independent coefficients

#numberedeq("141")[$ A = frac(R_0, 2 G) chevron.l k - det Z chevron.r_0 \, #h(2em) B = frac(R_0^3, 2 G) \, #h(2em) m = a \( A + v^2 B \) . $]

Here $A \, B$ vary over the leaves. The first term contains the reference geometry. The second comes from the rate. Equation (141) can be #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ScaledSurface.lean#L73")[measured independently] using the earlier reference and six current symmetric gains.

This kinematic condition restricts the deformation. A prescribed $a \( tau \)$ and matter model need not jointly solve the gravitational equations.
]

#pagebreak()

// 45.2　Scaling with a fluctuating radius
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 45.2　Scaling with a fluctuating radius
]
Keep the order of Section 43.6. To avoid confusion with the coefficients in (141), write $F$ for the reference filter and $L = F^(*) F$ for the radius operator. Hold the intrinsic operator and spatial triple fixed. Extend the measurement rule of (140) by

#numberedeq("142")[$ F_a = sqrt(a) thin F \, quad F_a^(*) F_a = a L \, #h(2em) Y = \( v L \, 0 \, 0 \) \, quad cal(Q) \( Y \) = v^2 L^2 . $]

This specifies the scaling experiment. Scaling of the mean radius alone cannot guarantee (142). Assume the same independent geometry state $omega$ satisfies $omega \( L \) > 0$. Then $b_a = a thin omega \( L \)$, and (126) yields

#numberedeq("143")[$ A = frac(omega \( F^(*) \( hat(k) - cal(Q) \( Z \) \) F \), 2 G) \, #h(2em) B = frac(omega \( \( L F \)^(*) \( L F \) \), 2 G) gt.eq 0 . $]

#strong[Derivation.] Pull one square-root factor out of each side of the expectation. Linearity and (142) give

$ omega \( F_a^(*) \( hat(k) + cal(Q) \( Y \) - cal(Q) \( Z \) \) F_a \) $

$ = a [omega \( F^(*) \( hat(k) - cal(Q) \( Z \) \) F \) + v^2 omega \( F^(*) L^2 F \)] . $

Thus $m = a \( A + v^2 B \)$ once again. The calculation never moves $F$ past $L$ or a directional observable. The six independent-copy gains of (123) #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ScaledQuantum.lean#L88")[recover this value].

Taking a scalar filter $F = sqrt(R_0) thin upright(bold(1))$ and area averaging as the state gives (141). In general $B$ can differ from $omega \( L \)^3 \/ \( 2 G \)$.

Reversing the filter order replaces $L F$ in (143) by $F L$. Two experiments can have the same powers of the scale factor yet predict different coefficients.
]

#pagebreak()

// 45.3　One scaling law for both experiments
#sheet(13.7pt,12.1pt,22.2pt)[
#metadata("scalinglaw") <scalinglaw>
#[#show heading.where(level:2):it=>firstsub(it.body)
== 45.3　One scaling law for both experiments
]
Fix a family of comoving sweeps. Use zero coefficients at regular zero ends. Denote the two profiles in (141) or (143) by $A_sigma \, B_sigma$. For real $q$ define

#numberedeq("144")[$ H_sigma \( q \) = upright(V a r)_sigma \( A_sigma + q B_sigma \) \, #h(2em) H \( q \) = inf_sigma H_sigma \( q \) . $]

#statement[#strong[Theorem 39 (homothetic scaling).] Under the preparation and calibration conditions of Theorem 38, use the geometry in (140) or (142) as appropriate. Then]

#numberedeq("145")[$ E_sigma \( tau \) = a \( tau \) H_sigma \( v^2 \) \, #h(2em) E_(*) \( tau \) = a \( tau \) H \( v^2 \) . $]

#strong[Proof.] For every finite partition, first express the calibrated masses in terms of six gains. Equation (141) or (143) factors the constant $a > 0$ out of each absolute value. Take the supremum, then the infimum. #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoScales.lean#L33")[Classical] and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoScales.lean#L47")[quantum] proofs both derive the reference from identifiability.

At equal absolute speeds $a_r E_(*) \( t \) = a_t E_(*) \( r \)$, even between expansion and contraction. With every direction fixed, $v = 0$ and $a$ is constant. Equation (145) then gives static conservation.

Combine two inputs on a fixed sweep. The triangle inequality shows that $H_sigma$ #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Stretch.lean#L46")[is convex]. An infimum need not preserve convexity. With $D = sup_sigma upright(V a r)_sigma B_sigma$ we still have #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Stretch.lean#L59")[two-sided control]

#numberedeq("146")[$ H \( p \) lt.eq H \( q \) + \| p - q \| D \, #h(2em) H \( q \) lt.eq H \( p \) + \| p - q \| D . $]

These inequalities hold in the extended nonnegative reals with zero times infinity defined as zero.

#graphic("figures/profiles.svg")[Figure 14　Example following (147). Left, three normalized profiles. Right, interpolating endpoint totals (dashed) misses the true variation.]
]

#pagebreak()

// 45.4　Predicting a third observation from two earlier ones
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 45.4　Predicting a third observation from two earlier ones
]
The function $H$ in (145) depends on the whole space. Two totals generally do not determine it. Keeping the labeled profiles instead gives a direct test at a third event.

#statement[#strong[Proposition 40 (two calibrations).] Measure the complete profiles $m_1 \, m_2$ on the same templates. Suppose the scales $a_j$ and $q_j = v_j^2$ are known, with $q_1 eq.not q_2$. Given the third scale and squared speed,]

#numberedeq("147")[$ m_3 = frac(a_3, q_2 - q_1) [\( q_2 - q_3 \) m_1 / a_1 + \( q_3 - q_1 \) m_2 / a_2] . $]

#strong[Proof.] Each surface satisfies $m_j \/ a_j = A + q_j B$. Substitute the first two values in (147). The normalized weights sum to one and their weighted squared speed equals $q_3$. Apply the original variation and selection rules to this predicted profile for the third #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ReadScale.lean#L55")[global result].

The forecast does not use the third symmetric gains or require all three masses as inputs. Fresh gains and the same reference give an independent check. A disagreement indicates a failure of at least one condition, such as changed leaf labels or additional shear.

#strong[Two limits.] Use (147) before taking absolute values and suprema. Small $\| q_2 - q_1 \|$ can amplify experimental error in interpolation or extrapolation. The formula does not predict speed from initial data. For that, dynamical inputs such as those of Section 40.1 are still needed.

For example take squared speeds zero and one with three-point coefficients $A = \( 0 \, - 1 \, 2 \)$ and $B = \( 0 \, 2 \, 1 \)$. The normalized variations are four and three. At squared speed one half, interpolation gives $\( 0 \, 0 \, 5 \/ 2 \)$ with variation $5 \/ 2$. Averaging the two variations gives $7 \/ 2$. This example tests only the profile algebra.
]

#pagebreak()

// 45.5　At most one exceptional squared speed on an unbounded end
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 45.5　At most one exceptional squared speed on an unbounded end
]
Fix a sweep and suppress its index. Take any two distinct real numbers $p \, q$. No finiteness of the total is assumed.

#statement[#strong[Theorem 41 (two finite visits).] On a single sweep in (144),]

#numberedeq("148")[$ H_sigma \( p \) \, H_sigma \( q \) < oo quad arrow.l.r.double quad upright(V a r) thin A \, upright(V a r) thin B < oo . $]

#strong[Proof.] For a real constant $c$ the partition definition gives #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Stretch.lean#L21")[homogeneity] and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Variation.lean#L98")[the triangle inequality]

$ upright(V a r) \( c f \) = \| c \| thin upright(V a r) \( f \) \, #h(2em) upright(V a r) \( f + g \) lt.eq upright(V a r) \( f \) + upright(V a r) \( g \) . $

Given two finite values, subtract the normalized profiles. This gives finite variation of $\( p - q \) B$. Since $p eq.not q$, the profile $B$ has finite variation. Subtraction then gives the same for $A$. The converse is immediate and gives finiteness at every finite input.

If the reference areal radius is unbounded on the sweep, $B$ in (141) is unbounded. Comparing with one fixed point shows that #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/FiniteSpeeds.lean#L32")[its total variation is infinite]. Hence

#numberedeq("149")[$ E_sigma \( t \) \, E_sigma \( u \) < oo quad arrow.r.double quad v_t^2 = v_u^2 . $]

Both scale factors must be strictly positive. One squared speed might cancel two unbounded terms. Existence of such a value is not guaranteed. Finiteness along different sweeps cannot replace finiteness along the same one in (149).

Convergence at spatial infinity carries extra geometric information that transport of a single reference cannot supply.

#strong[Example.] For reference curvature minus one, use spheres of radius $r = sinh chi$. The temporal rate is $r v$ and the squared outward rate is $1 + r^2$. Thus $m = a \( v^2 - 1 \) r^3 \/ \( 2 G \)$. At $v^2 = 1$ the two terms cancel everywhere. Otherwise the truncated variation grows cubically.
]

#pagebreak()

// 46　Continuous volume sweeps in round space
#sheet(13.7pt,12.1pt,22.2pt)[
= 46　Continuous volume sweeps in round space
The area test of Section 42.3 can follow from continuous change in enclosed volume. We give a direct argument sharp at half volume, without requiring the full spherical isoperimetric inequality \[36\].

== 46.1　An area bound from random geodesics
On the round three-sphere of radius $a$, a smooth region occupies volume fraction $z$ and has boundary area $A$. Draw $P \, Q$ independently from normalized volume. Their distance is $a theta$. The polar volume element gives angle density $2 sin^2 theta \/ pi$.

At a given angle the initial tangent is uniform on the unit two-sphere. At each fixed fraction of the shortest arc the position and tangent remain jointly uniform. Orthogonal rotations act transitively on ordered orthonormal two-frames and commute with great-circle transport. Antipodal pairs form a null set.

The mean angle and the mean absolute projection of a unit tangent on a fixed direction are respectively

#numberedeq("150")[$ 2 / pi integral_0^pi theta sin^2 theta thin d theta = pi / 2 \, #h(2em) 1 / 2 integral_(- 1)^1 \| u \| thin d u = 1 / 2 . $]

For smooth $f$, bound the endpoint difference by integrating the absolute directional derivative over the shortest arc. Average over positions and directions at fixed angle, then apply (150) with volume $V = 2 pi^2 a^3$ to get

#numberedeq("151")[$ bb(E) \| f \( P \) - f \( Q \) \| lt.eq frac(pi a, 4 V) integral \| nabla f \| thin d V . $]

Smoothness and compactness justify exchanging the integrals.
]

#pagebreak()

// 46.2　From a boundary to the minimum sweep total
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 46.2　From a boundary to the minimum sweep total
]
Use signed distance $s$ positive inside, in a tube around the smooth compact boundary. Choose a smooth nondecreasing $eta$ equal to zero for $s lt.eq - 1$ and one for $s gt.eq 1$. For large $n$, take $f_n = eta \( n s \)$ and extend constantly on either side.

The endpoints hit the boundary with probability zero. Dominated convergence gives the limit $2 z \( 1 - z \)$ on the left of (151). The gradient is supported in a tube of width $2 \/ n$. Substitute $u = n s$ and use continuity of parallel surface area at zero \[37\] to obtain

$ integral \| nabla f_n \| thin d V = integral_(- 1)^1 eta' \( u \) A \( u \/ n \) thin d u arrow.r A . $

Here $A \( s \)$ is the area at signed distance. Substitution in (151) gives

#numberedeq("152")[$ frac(A, 4 pi a^2) gt.eq 4 z \( 1 - z \) . $]

#statement[#strong[Theorem 42 (selection on a round sky).] Consider sweeps with zero endpoint areas, enclosed volume fraction continuous from zero to one and interior leaves bounding smooth regions. If the class includes a round sweep, then]

#numberedeq("153")[$ E_(*) = frac(a \( 1 + dot(a)^2 \), G) . $]

#strong[Proof.] The intermediate value theorem gives a leaf enclosing half the volume. Equation (152) forces its normalized area to be at least one. Apply Proposition 29.

Lean verifies #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/CapArea.lean#L23")[the angular constant], #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/CapArea.lean#L36")[the directional mean] and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/CapArea.lean#L79")[the area implication and minimization]. The next section specifies the geometric data used for the path estimate and limits.
]

#pagebreak()

// 46.3　Checking the random arc estimate
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 46.3　Checking the random arc estimate
]
Measure lengths in units of the sphere radius and write $b = A \/ \( 4 pi a^2 \)$. Let $P_0 \, Q_0$ be the region indicators at the random endpoints. Their values are zero or one, so

$ \| Q_0 - P_0 \| = P_0 + Q_0 - 2 P_0 Q_0 . $

Both means equal $z$. Independence gives product mean $z^2$. We can therefore #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/EndpointLaw.lean#L35")[integrate this identity]. Write $t in \[ 0 \, 1 \]$ for the parameter along each arc and $F_n \( t \)$ for the smooth approximating reading.

Let $A_0 \( s \)$ be normalized parallel area. Let $nu$ have probability density $eta'$ and let $r_n$ denote tube widths tending to zero. At every fixed arc parameter, rotation invariance and change of variables give

#numberedeq("154")[$ g_n = integral A_0 \( r_n u \) thin d nu \( u \) \, #h(2em) bb(E) \| partial_t F_n \( t \) \| = pi / 2 thin 1 / 2 thin 2 / pi thin g_n . $]

The factors are the mean angle, mean absolute projection and ratio of area to volume normalizations. Given this factorization, apply the fundamental theorem of calculus on almost every arc, then #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ArcTest.lean#L50")[interchange the integrals] to obtain

$ bb(E) \| F_n \( 1 \) - F_n \( 0 \) \| lt.eq g_n \/ 2 . $

Bounded convergence gives the limit $2 z \( 1 - z \)$ on the left. Area is bounded in a fixed small tube and continuous at zero. Thus $g_n arrow.r b$. This proves (152).

Lean obtains #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ArcTest.lean#L80")[the area bound] from endpoint moments, arc derivatives, integrability, (154) and the local convergence data. The spherical rotation measure, tubular coordinates and geometric changes of variables are justified in the text.

The test functions for each fixed tube width are differentiable along almost every arc. Their absolute derivatives are integrable along the arcs and jointly integrable. Endpoint differences are bounded by one. Interchanging the integrals for each width does not require a uniform derivative bound across all widths.
]

#pagebreak()

// 47　Can an optimized sweep eliminate the shear example?
#sheet(13.7pt,12.1pt,22.2pt)[
#metadata("compressed") <compressed>
= 47　Can an optimized sweep eliminate the shear example?
Theorem 27 fixes a latitude sweep. One could ask whether choosing the least expensive sweep afresh at each visit would make the readings coincide. We now compare the two infima.

Use the same closed solution and spatial markings as in (97)--(108). The class includes the latitude sweep. Each sweep has zero area at both ends. The volume fraction across its smooth interior boundaries varies continuously from zero to one. Both visits have the intrinsic metric of the unit round three-sphere.

#statement[#strong[Theorem 43 (shear after optimization).] With the calibration in (80), (84) and (85), every such class satisfies]

#numberedeq("155")[$ 1 + 5 / 4 epsilon.alt^2 lt.eq G E_(*) \( 0 \) lt.eq 1 + 9 epsilon.alt^2 \, #h(2em) G E_(*) \( pi \) = 1 + epsilon.alt^2 . $]

Even the entire relative volume history at every point, combined with a conserved tag, the current spatial metric, volume scale and rate, fails to determine both totals. Every forecast $hat(E)$ on those inputs satisfies

#numberedeq("156")[$ max { \| E_(*) \( 0 \) - hat(E) \( 0 \) \| \, \| E_(*) \( pi \) - hat(E) \( pi \) \| } gt.eq frac(epsilon.alt^2, 8 G) . $]

#strong[Proof strategy.] Section 46 forces every sweep through a sufficiently large separator. At the second visit all sectional curvatures have a strong enough lower bound. At the first, some directions have low curvature. A pointwise minimum loses too much. We compress the same surface slightly and use the area estimate again.

The comparison changes only an auxiliary geometry. It needs no third physical visit or minimizing path.
]

#pagebreak()

// 47.1　The two visits on an arbitrary tangent plane
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 47.1　The two visits on an arbitrary tangent plane
]
Use polar height $x = cos chi$ on the unit three-sphere. Choose orthonormal surface tangents $e_1 \, e_2$ and spatial unit normal $nu$. Put $u = e_1 \( x \)$, $v = e_2 \( x \)$ and $n = nu \( x \)$. Resolve the polar unit vector of the ambient four-space along the position and these three directions. Then

$ x^2 + u^2 + v^2 + n^2 = 1 . $

Use $k = 1 \, - 1$ for $t = 0 \, pi$ respectively. This sign only labels the visits. Differentiating (98) gives angular rate $beta = epsilon.alt p$ and radial rate $alpha = epsilon.alt \[ p - 3 k \( 1 - x^2 \) \]$, where $p = 2 + k \( 1 - x^2 \)$.

Since $d x = - sin chi thin d chi$, the spatial rate tensor and its tangential determinant are

#numberedeq("157")[$ T = epsilon.alt \( p h - 3 k thin d x ⊗ d x \) \, #h(2em) det T_parallel = epsilon.alt^2 p thin \[ p - 3 k \( u^2 + v^2 \) \] . $]

Here $h$ is the unit round metric. Write $eta = epsilon.alt^2$. The Gauss equation adds the determinant in (157) to spatial sectional curvature one. With $cal(K)_plus.minus = 1 + eta D_plus.minus$ we get

#numberedeq("158")[$ D_(+) = \( 3 - x^2 \) \( 2 x^2 + 3 n^2 \) \, #h(2em) D_(-) = \( 1 + x^2 \) \( 1 + x^2 + 3 u^2 + 3 v^2 \) . $]

Consequently we have #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Compression.lean#L49")[the bounds]

#numberedeq("159")[$ D_(+) gt.eq 4 x^2 + 6 n^2 \, #h(2em) D_(-) gt.eq 1 . $]

On the equator the first quantity can vanish for a tangent plane containing the polar direction. The minimum curvature alone cannot prove (155).

The radial eigenvalue is the logarithmic derivative of the radial length coefficient. Both transverse eigenvalues are the logarithmic derivative of the angular radius. Multiplying the radial projector by their difference gives the second term of (157). This expression stays smooth at both poles, where no preferred radial direction exists.
]

#pagebreak()

// 47.2　Controlling area and volume by polar compression
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 47.2　Controlling area and volume by polar compression
]
In the ambient Euclidean four-space let $L$ multiply only the polar coordinate by $sqrt(1 - d)$. At a unit position vector $P$ set

#numberedeq("160")[$ d = 13 / 5 eta \, quad H = \| L P \|^2 = 1 - d x^2 \, quad Psi \( P \) = frac(L P, sqrt(H)) . $]

Since $0 < epsilon.alt lt.eq 1 \/ 200$, we have $0 < d < 1 \/ 1000$. Applying the inverse linear map and normalizing gives an inverse, hence a diffeomorphism of the whole sphere.

#strong[Area and volume elements.] For a tangent vector $e_i$ let $a_i = e_i \( x \)$. Project $L e_i$ perpendicular to $L P$ and divide by $sqrt(H)$. In any orthonormal frame $chevron.l L P \, L e_i chevron.r = - d thin x a_i$ gives

#numberedeq("161")[$ chevron.l d Psi \( e_i \) \, d Psi \( e_j \) chevron.r = delta_(i j) / H - frac(d thin a_i a_j, H^2) . $]

Use two tangent vectors for surface area and three for volume. The positive square roots of the two Gram determinants give the factors. The unit-vector identity preceding (157) reduces them to

#numberedeq("162")[$ J = sqrt(1 - d + d n^2) / H^(3 \/ 2) \, #h(2em) W = sqrt(1 - d) / H^2 gt.eq 1 - d . $]

The volume bound follows from $0 < H lt.eq 1$ and $sqrt(1 - d) gt.eq 1 - d$. Lean checks both determinant expansions and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Compression.lean#L62")[the volume bound].

For two tangents the matrix is a multiple of the identity with a rank-one correction. Its determinant is $H^(- 3) \[ H - d \( u^2 + v^2 \) \]$. Including the normal gives the three-dimensional determinant $H^(- 4) \[ H - d \( u^2 + v^2 + n^2 \) \]$. These are precisely the squares of (162).
]

#pagebreak()

// 47.3　Pointwise comparison of curvature with area change
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 47.3　Pointwise comparison of curvature with area change
]
Set $z = d thin x^2$, so $0 lt.eq z lt.eq 1 \/ 1000$. The following elementary inequalities leave room for a strict comparison

#numberedeq("163")[$ \( 1 - z \)^(- 3 \/ 2) lt.eq 1 + 20 / 13 z \, #h(2em) sqrt(1 - d + d n^2) lt.eq 1 - d / 2 \( 1 - n^2 \) . $]

#strong[Verification.] Square the first inequality and clear the positive denominator. With $\( 1 - z \)^3 gt.eq 1 - 3 z$ we obtain

$ (1 + 20 / 13 z)^2 \( 1 - z \)^3 gt.eq (1 + 40 / 13 z) \( 1 - 3 z \) $

$ = 1 + frac(z \( 1 - 120 z \), 13) gt.eq 1 . $

The second bound is the tangent to the square root at one. Its right side is at most one. Substitution into (162) yields

$ J lt.eq 1 - 13 / 10 eta + 13 / 10 eta n^2 + 4 eta x^2 . $

The compression in (160) matches the height term in (159) and leaves a margin in the normal term. Thus at every point

#numberedeq("164")[$ cal(K)_(+) gt.eq J + 13 / 10 eta \, #h(2em) cal(K)_(-) gt.eq 1 + eta . $]

One and the same map reduces the area factor where curvature is low at the first visit. To integrate the comparison we still need to control the volume of the deformed region.

Two competing conditions explain the coefficient. Too little compression would leave a constant term below the second visit's curvature increment. Too much would make the positive height term too large for (159). The rational value meets both conditions and leaves room for the volume error in Section 47.4.
]

#pagebreak()

// 47.4　From a separator to the energy gap
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 47.4　From a separator to the energy gap
]
On any sweep the intermediate value theorem gives a half-volume surface $Sigma$. Write $b$ for its normalized area, $b'$ for the normalized area after compression, and $z'$ for the transformed volume fraction. The map is bijective. Apply (162) to each side to get

$ z' gt.eq \( 1 - d \) \/ 2 \, #h(2em) 1 - z' gt.eq \( 1 - d \) \/ 2 . $

Apply (152) to the surface and its image. This gives #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/HalfLeaf.lean#L81")[two lower bounds]

#numberedeq("165")[$ b gt.eq 1 \, #h(2em) b' gt.eq 4 z' \( 1 - z' \) = 1 - \( 2 z' - 1 \)^2 gt.eq 1 - d^2 . $]

Integrate with $d mu = d A \/ \( 4 pi \)$. Since $b' = integral J thin d mu$ and $d^2 lt.eq eta \/ 20$, equation (164) gives

#numberedeq("166")[$ integral cal(K)_(+) thin d mu gt.eq b' + 13 / 10 eta b gt.eq 1 + 5 / 4 eta \, quad integral cal(K)_(-) thin d mu gt.eq 1 + eta . $]

Equation (80) gives $2 G m_plus.minus = sqrt(b) integral cal(K)_plus.minus thin d mu$. A partition at the start, this surface and the end makes the total at least twice the mass here. This holds for every sweep and passes to the infimum.

The latitude sweep gives the upper bounds in (102). The second equals the lower bound. This proves (155). Since the specified inputs agree by (98)--(99), the triangle inequality gives (156), #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Separated.lean#L72")[proving Theorem 43].

#graphic("figures/minimized.svg")[Figure 15　Bounds for the first infimum and exact value for the second. The enlarged view shows the guaranteed gap.]
]

#pagebreak()

// 47.5　Observing the gap through symmetric gains
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 47.5　Observing the gap through symmetric gains
]
#statement[#strong[Theorem 44 (measurement test).] Use identifiable histories and distinguishable label preparations as in Theorem 38. Transport the same positive reference $i$ to both visits. The spatial sectional curvature at both visits is known to be one. Three temporal gains per patch then reconstruct both totals in (155) under (80) and (84)--(85).]

#strong[Proof.] Use the curvature radius of the reference space as the unit of length. On a nondegenerate surface adjust the gain by the reciprocal area radius. Write $A \, B \, C$ for the two diagonal entries and cross term of the rate tensor on the tangent plane. As in (81), measure

#numberedeq("167")[$ s = #scale(x: 120%, y: 120%)[\(] S_(\( A + B \) \/ 2) \, S_(\( A - B \) \/ 2) \, S_C #scale(x: 120%, y: 120%)[\)] \, #h(2em) 1 + d_i \( s \) = 1 + A B - C^2 . $]

The right side is the spacetime sectional curvature from (157). Use the integrals of (166) to recover mass. Set degenerate ends to zero. The reconstructed profiles agree pointwise with the geometric ones. Taking variation and then infima gives

#numberedeq("168")[$ E_(*)^(upright(o b s)) \( pi \) = frac(1 + epsilon.alt^2, G) \, #h(2em) E_(*)^(upright(o b s)) \( 0 \) - E_(*)^(upright(o b s)) \( pi \) gt.eq frac(epsilon.alt^2, 4 G) . $]

#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Minimized.lean#L65")[The proof] derives the reference from (127) and retains the geometry of Theorem 43. Equation (156) excludes a forecast from volume data alone. Equation (168) uses additional directional readings.

When the spatial sectional curvature is unknown, the intrinsic and outward readings in (82) are still required.

The first infimum is known here only through bounds. Reconstruction means that the required readings over the stated class give the same infimum. This neither produces an optimal sweep nor proves that finitely many stations suffice for exact evaluation.
]

#pagebreak()

// 48　An exact total from volume change and shear
#sheet(13.7pt,12.1pt,22.2pt)[
= 48　An exact total from volume change and shear
Section 47 separates two infima but bounds the first only within an interval. We now vary volume speed and shear independently and compute the infima on a family of round slices. The two directional readings needed at the end can be taken at the same point.

== 48.1　Different motions at an identical shape
Use the synchronous coordinates of (97). Allow separate smooth functions $a \( t \) > 0$ and $f \( t \)$ for scale and shape. Write

#numberedeq("169")[$ W = 1 + f sin^2 chi > 0 \, #h(2em) X = a \/ W^2 \, #h(2em) R = a W sin chi . $]

At a visit with $f = 0$, space is a round three-sphere of radius $rho = a$. Put $V = dot(a)$ and $Sigma = rho dot(f)$, with dots for normal proper time. The volume determines the first term since $X R^2 = a^3 sin^2 chi$. Logarithmic derivatives of radial and angular lengths give

#numberedeq("170")[$ rho alpha = V - 2 Sigma sin^2 chi \, #h(2em) rho beta = V + Sigma sin^2 chi . $]

The two #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/RodSignal.lean#L49")[directional responses] agree at the poles. Averaging over the three principal directions gives $V$. Cancellation of the second term in the volume is exact to all orders.

Set $V = tau v$ and $Sigma = tau k s$ with $tau \, k in { - 1 \, 1 }$. We work on

$ 0 lt.eq 2 s lt.eq v lt.eq 1 \/ 100 . $

Reversing time orientation changes both signed rates together. The sign $k$ records their relative orientation. Either branch can be used when $s = 0$. The range covers both closed examples. Its maximal extent remains open.
]

#pagebreak()

// 48.2　Mass of an arbitrary cut
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 48.2　Mass of an arbitrary cut
]
On the unit reference sphere put $x = cos chi$ and $z = x^2$. Resolve the polar unit vector into components $n$ along the surface normal and $u_1 \, u_2$ along two orthonormal surface tangents. Thus $z + n^2 + u_1^2 + u_2^2 = 1$. Areas below refer to the unit sphere.

Write $P_k = v + k s \( 1 - z \)$. By (170) the tangential rate matrix multiplied by $rho$ is $tau \( P_k upright(bold(1)) - 3 k s thin u u^top \)$ with $u = \( u_1 \, u_2 \)^top$. Take its #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/RodSignal.lean#L63")[determinant] and use the Gauss equation. Spacetime sectional curvature multiplied by radius squared is

#numberedeq("171")[$ F_k = 1 + P_k #scale(x: 120%, y: 120%)[\[] P_k - 3 k s \( 1 - z - n^2 \) #scale(x: 120%, y: 120%)[\]] . $]

The sign $tau$ drops out on squaring. For a reference surface of area $4 pi b$ the physical area radius is $rho sqrt(b)$. Substituting (171) into (80) with $d mu = d A \/ \( 4 pi \)$ gives

#numberedeq("172")[$ m_k = frac(rho, 2 G) sqrt(b) integral F_k thin d mu . $]

Here $b$ is the normalized area. The total measure of $d mu$ is also $b$. Replacing this integral by an average would lose two powers of radius.

We use three geometric conditions. Each sweep starts and ends at zero area. Interior cuts are smooth embedded closed separators. Enclosed volume fraction varies continuously from zero to one. A sweep may double back. Equation (84) takes total variation along it and (85) takes the infimum over a prescribed nonempty class.

The class may contain only sweeps available to certain observers or include all sweeps satisfying the conditions. Specify a common class before comparing events. Changing the admissible class in response to the measurements would mix a change of prescription with the change of the total.
]

#pagebreak()

// 48.3　The choice between two axes
#sheet(13.7pt,12.1pt,22.2pt)[
#metadata("tworate") <tworate>
#[#show heading.where(level:2):it=>firstsub(it.body)
== 48.3　The choice between two axes
]
#statement[#strong[Theorem 45 (two speeds on a round slice).] Assume the rates in Section 48.1, calibration (172) and the geometric conditions in Section 48.2. Define]

#numberedeq("173")[$ L_(+) = 1 + v^2 - 2 / 3 v s - 16 / 15 s^2 \, #h(2em) L_(-) = 1 + \( v - s \)^2 . $]

Then $G E_(* \, k) \/ rho gt.eq L_k$. Equality on the positive branch holds if the class contains a latitude sweep about an axis perpendicular to the original polar axis. Equality on the negative branch holds for a class containing the original latitude sweep. With both families present,

#numberedeq("174")[$ E_(* \, +) = rho / G L_(+) \, #h(2em) E_(* \, -) = rho / G L_(-) . $]

This #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/OptimalPair.lean#L65")[result] exhibits sweeps attaining the infimum. Uniqueness of the minimizer is unnecessary. When $s = 0$, both expressions reduce to (153). When $s > 0$,

$ L_(+) - L_(-) = 4 / 3 v s - 31 / 15 s^2 gt.eq 3 / 5 s^2 . $

This #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoRates.lean#L67")[effect of the relative sign] leaves a binary choice if only the magnitudes of the two rates are given.

#strong[Proof plan.] First bound (172) from below on every surface dividing volume equally. This requires control of area, curvature and the volume bias of an auxiliary map. Then exhibit two perpendicular sweeps attaining the respective bounds. Section 51 gives a measurement procedure that avoids scanning every surface.
]

#pagebreak()

// 49　Sharp bounds at half volume
#sheet(13.7pt,12.1pt,22.2pt)[
= 49　Sharp bounds at half volume
== 49.1　Weighting pairs of endpoints
Normalize spatial volume to a probability measure $nu$. Denote the sides of the cut by $phi.alt$, equal to $1$ inside and $- 1$ outside. We use a half-volume cut, so $integral phi.alt thin d nu = 0$. Let $P \, Q$ be independent uniform points with angular separation $theta$. For every integer $j gt.eq 0$, give the whole shortest arc the same weight

#numberedeq("175")[$ W_j = 1 - \( P dot.op Q \)^(2 j) = 1 - cos^(2 j) theta . $]

Since $0 lt.eq W_j lt.eq 1$, the smooth cutoffs, dominated convergence and exchange of integrals in Section 46 still apply. At fixed angular distance, rotation invariance makes the point at each fixed fraction of the arc uniform. Conditional on that point, the direction is uniform on the unit two-sphere. Its mean absolute projection is still $1 \/ 2$. Replacing $Q$ by $- Q$ preserves the distribution and weight but changes the angle to $pi - theta$. Thus

$ bb(E) \[ W_j theta \] = pi / 2 thin bb(E) W_j . $

Integrate a smooth approximation of the inside indicator along the arc. This length moment multiplies the directional bound. The normalized gradient integral in the tube still tends to $2 b \/ pi$. The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/WeightedArc.lean#L68")[weighted endpoint inequality] follows,

#numberedeq("176")[$ bb(E) #h(-1em) [W_j lr(|frac(phi.alt \( P \) - phi.alt \( Q \), 2)|)] lt.eq b / 2 thin bb(E) W_j . $]

The weight is constant along each arc. Reweighting the endpoint pairs leaves the spatial metric unchanged.
]

#pagebreak()

// 49.2　What excess area controls
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 49.2　What excess area controls
]
#statement[#strong[Theorem 46 (height moments of a separator).] Consider a smooth half-volume separator with normalized area $b$. Choose any polar axis and let $z$ be squared height along it. Then]

#numberedeq("177")[$ lr(|integral phi.alt thin z^j thin d nu|) lt.eq sqrt(b - 1) #h(2em) \( j = 0 \, 1 \, dots.h \) . $]

#strong[Proof.] Equation (152) gives $b gt.eq 1$. The absolute value in (176) is $\( 1 - phi.alt \( P \) phi.alt \( Q \) \) \/ 2$ by the sign convention. The endpoints are independent and the sign has zero mean. Expand and rearrange to get

#numberedeq("178")[$ bb(E) \[ phi.alt \( P \) phi.alt \( Q \) \( P dot.op Q \)^(2 j) \] lt.eq \( b - 1 \) bb(E) W_j lt.eq b - 1 . $]

Use the polar direction as first coordinate. Expanding the power of the dot product gives the left side as

$ sum_(i_1 \, dots.h \, i_(2 j) = 1)^4 (integral phi.alt \( P \) P_(i_1) dots.h.c P_(i_(2 j)) thin d nu \( P \))^2 . $

Every term is nonnegative. Keeping only the term with all indices equal to one gives (177). For $j = 0$ its left side vanishes. The shape of the separator is unrestricted.

Lean establishes the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/PolarMoment.lean#L52")[independent product expansion] by induction on the exponent. The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Deficit.lean#L81")[height moment bound] also uses (176). Rotation averages for each weight enter as geometric inputs. At exactly the equatorial area all these even moments agree on both sides for every polar axis.
]

#pagebreak()

// 49.3　Matching a height map to curvature
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 49.3　Matching a height map to curvature
]
We treat the positive branch first. Separate the normal component in (171) and write

$ A = 1 + \( v + s \) \( v - 2 s \) \, #h(2em) C = v s + 4 s^2 \, #h(2em) D = 2 s^2 \, $

#numberedeq("179")[$ F_(+) = A + C z - D z^2 + 3 s P_(+) n^2 \, #h(2em) L = L_(+) = A + C \/ 3 - D \/ 5 . $]

On tangent planes with $n = 0$ we want the first part to be exactly a constant times the surface Jacobian. Change the height at fixed longitude using

$ p = frac(C \/ 3 - D \/ 5, L) \, #h(2em) q = frac(D, 5 L) \, #h(2em) h = p - q z \, $

#numberedeq("180")[$ y \( x \) = x \[ 1 - \( 1 - z \) h \] \, #h(2em) a_1 \( z \) = 1 - p + 3 \( p + q \) z - 5 q z^2 . $]

Here $a_1$ denotes the derivative of the auxiliary map. #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/PolarProfile.lean#L29")[Differentiation] gives $d y \/ d x = a_1 \( z \)$ and $L a_1 = A + C z - D z^2$. Conversely, integrating this derivative with the endpoint conditions gives (180). The construction uses no fit to the total energy of a candidate sweep.

From $2 s lt.eq v$ we have $A gt.eq 1$ and $2 D lt.eq C lt.eq 3 v s$. The rate bounds in Section 48.1 give

$ 1 lt.eq L lt.eq 2 \, #h(2em) 0 lt.eq q lt.eq p lt.eq 1 \/ 1000 \, #h(2em) L p lt.eq v s . $

The map is odd, fixes both poles and has #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/PolarProfile.lean#L60")[positive derivative] throughout. Every latitude has exactly one image and one preimage.
]

#pagebreak()

// 49.4　Factors for area and volume
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 49.4　Factors for area and volume
]
Write a point on the unit sphere as $\( x \, upright(bold(w)) \)$ with $\| upright(bold(w)) \|^2 = 1 - z$. Put

#numberedeq("181")[$ B = 1 + 2 z h - z \( 1 - z \) h^2 \, #h(2em) Psi \( x \, upright(bold(w)) \) = \( y \( x \) \, sqrt(B) thin upright(bold(w)) \) . $]

Since $1 - y^2 = \( 1 - z \) B$, the image lies on the sphere. The bounds in (180) give $1 \/ 2 lt.eq a_1 lt.eq 2$ and $1 lt.eq B lt.eq 5 \/ 4$. At each pole the tangent derivative is a positive scalar multiple of the identity. The map is a smooth diffeomorphism everywhere.

Write the reference metric as $d x^2 \/ \( 1 - x^2 \) + \( 1 - x^2 \) d Omega^2$. The pullback metric has relative eigenvalues $a_1^2 \/ B \, B \, B$. Set

$ H = h - 2 z q - z h^2 \, #h(2em) T = H \( B + a_1 \) . $

The identity $B - a_1 = \( 1 - z \) H$ writes the pullback as $B g - \( T \/ B \) thin d x ⊗ d x$ with no polar denominator. Its #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/FaceBound.lean#L32")[Gram determinants] on a tangent pair and a full frame give the area and volume factors

#numberedeq("182")[$ J_2^2 = a_1^2 + T n^2 \, #h(2em) J_3 = a_1 sqrt(B) . $]

Indeed the first determinant equals $B^2 - T \( u_1^2 + u_2^2 \)$. Substitute the frame identity just before (171) to obtain the result. Both factors are positive.

On a latitude the squared normal projection takes its largest possible value at that height. The area factor is the product of the two angular stretches. When the polar gradient lies in the tangent plane, the normal projection vanishes and the area factor is the derivative of the height map. Both extremes check the determinant independently.
]

#pagebreak()

// 49.5　Pointwise comparison
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 49.5　Pointwise comparison
]
#strong[Lemma.] On every tangent plane,

#numberedeq("183")[$ F_(+) gt.eq 1 \, #h(2em) F_(+) gt.eq L J_2 \, #h(2em) F_(-) gt.eq L_(-) . $]

#strong[Proof.] For the positive branch, $C z - D z^2 gt.eq 0$, $A gt.eq 1$ and the normal term is nonnegative. This gives the first inequality. The third follows directly from (171). On the negative branch $P_(-) gt.eq v - s gt.eq 0$ and the other factor in brackets is at least $P_(-)$.

For the middle inequality set $g_1 = 3 s P_(+)$. From $H lt.eq p$, $B + a_1 lt.eq 6 a_1$ and $L p lt.eq v s$ we get

$ L T lt.eq L p \( B + a_1 \) lt.eq 6 a_1 v s lt.eq 2 a_1 g_1 . $

This #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/FaceBound.lean#L58")[coefficient bound] lets the extra curvature compensate for an increase of area as the normal turns. Substituting (179) and (182) gives

#numberedeq("184")[$ F_(+)^2 - L^2 J_2^2 = L \( 2 a_1 g_1 - L T \) n^2 + g_1^2 n^4 gt.eq 0 . $]

Both quantities being compared are nonnegative. Taking square roots gives the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/FaceBound.lean#L76")[second inequality].

Equality in (184) holds at $n = 0$. A great two-sphere whose ambient three-plane contains the original polar axis has this property everywhere. It is the middle cut of the rotated sweep.

Applying an area bound to the image still requires care. A surface dividing the original volume equally can have an image with unequal volumes.
]

#pagebreak()

// 49.6　The square root in the volume factor
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 49.6　The square root in the volume factor
]
Put $d = sqrt(b - 1)$. We need the signed mean $integral phi.alt J_3 thin d nu$. Equation (177) handles every integer power. The remaining square root in $J_3$ can be treated by a bounded recursion.

Set $U = 4 \( sqrt(B) - 1 \)$. By (181), $0 lt.eq U lt.eq 1$. Expand $2 \( B - 1 \)$ and use the defining identity of the square root to obtain

#numberedeq("185")[$ U = c_1 z + c_2 z^2 + c_3 z^3 + c_4 z^4 - U^2 \/ 8 \, $]

$ c_1 = 4 p - 2 p^2 \, quad c_2 = - 4 q + 2 p^2 + 4 p q \, $

$ c_3 = - 4 p q - 2 q^2 \, #h(2em) c_4 = 2 q^2 . $

The coefficient bounds in (180) give $sum_(i = 1)^4 \| c_i \| lt.eq 1 \/ 4$ with room to spare. Define

$ M_(j l) = integral phi.alt z^j U^l thin d nu \, #h(2em) M = sup_(j \, l gt.eq 0) \| M_(j l) \| lt.eq 1 . $

Equation (177) gives $\| M_(j 0) \| lt.eq d$. Multiply (185) by $phi.alt z^j U^l$ and integrate for the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/MixedMeans.lean#L38")[recursion]

#numberedeq("186")[$ M_(j \, l + 1) = sum_(i = 1)^4 c_i M_(j + i \, l) - M_(j \, l + 2) \/ 8 . $]

The absolute value on the right is at most $3 M \/ 8$. Hence $M lt.eq max \( d \, 3 M \/ 8 \)$ and $M lt.eq d$. This #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/MixedMeans.lean#L58")[uniform estimate] requires neither exchange of an infinite series with an integral nor closure at finite order.
]

#pagebreak()

// 49.7　Volume bias and area compensation
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 49.7　Volume bias and area compensation
]
Let the image enclose volume fraction $w'$ with area $4 pi b'$. Change of variables and (182) give

#numberedeq("187")[$ delta = 2 w' - 1 = integral phi.alt J_3 thin d nu \, #h(2em) b' = integral J_2 thin d mu . $]

Substitute $J_3 = a_1 \( 1 + U \/ 4 \)$. Since $M_00 = 0$,

$ delta = 3 \( p + q \) M_10 - 5 q M_20 + 1 / 4 \( 1 - p \) M_01 $

$ #h(2em) + 3 / 4 \( p + q \) M_11 - 5 / 4 q M_21 . $

The sum of the five absolute coefficients is less than $1 \/ 2$. Use the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/VolumeTilt.lean#L73")[mixed moment estimate] in Section 49.6 and apply (152) to the image region. Then

#numberedeq("188")[$ \| delta \| lt.eq 1 / 2 sqrt(b - 1) \, #h(2em) b' gt.eq 1 - delta^2 gt.eq 1 - \( b - 1 \) \/ 4 . $]

This #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/VolumeBias.lean#L52")[bias bound] vanishes at $b = 1$. The coarser estimate (165) missed this property.

#strong[Geometric inputs.] Uniform rotations at fixed angle give the directional moment used in (176). The area and volume changes of variables use the smooth bijection $Psi$. Lean takes the weighted directional averages, smooth cutoff and tubular data, and corresponding image data as inputs. It proves the integral inequalities and recursion. The article supplies the construction of these coordinates and measures on continuous manifolds.
]

#pagebreak()

// 49.8　A bound simultaneous over all sweeps
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 49.8　A bound simultaneous over all sweeps
]
#statement[#strong[Theorem 47 (separator bound).] Under the hypotheses of Theorem 45 every half-volume separator satisfies]

#numberedeq("189")[$ sqrt(b) integral F_k thin d mu gt.eq L_k . $]

#strong[Proof.] For the negative branch this follows from (183) and $b gt.eq 1$. For the positive branch put $I = integral F_(+) thin d mu$. By (183) and (187),

$ I gt.eq b \, #h(2em) I gt.eq L b' . $

If $b gt.eq 2$, use $L lt.eq 2$. Otherwise $1 lt.eq b lt.eq 2$. Write $r = sqrt(b)$, so $r \( r + 1 \) lt.eq 4$. Substitution into (188) yields

#numberedeq("190")[$ r b' - 1 gt.eq \( r - 1 \) #scale(x: 120%, y: 120%)[\[] 1 - r \( r + 1 \) \/ 4 #scale(x: 120%, y: 120%)[\]] gt.eq 0 . $]

Thus $sqrt(b) I gt.eq L$, completing the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpLeaf.lean#L74")[separator proof]. The area radius in (172) is essential. It compensates for the possible volume bias of the image.

Along every sweep the enclosed fraction varies continuously from zero to one. The intermediate value theorem supplies a half-volume cut. A partition with the two endpoints and this cut gives at least twice its positive mass in (84). Hence

#numberedeq("191")[$ E_(sigma \, k) gt.eq rho / G L_k . $]

Taking the infimum over all sweeps gives the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/CrossSections.lean#L63")[lower bound] in Theorem 45. No calculation on a named competitor or assumption that the infimum is attained enters this step.
]

#pagebreak()

// 50　Two sweeps attaining the bounds
#sheet(13.7pt,12.1pt,22.2pt)[
= 50　Two sweeps attaining the bounds
== 50.1　Average after rotating the axis
Consider the positive branch. Take a unit vector $E$ perpendicular to the original polar axis. With $E$ as new axis, a point of each latitude has the form

$ P = cos theta thin E + r Q \, #h(2em) r = sin theta \, #h(2em) Q in S^2 subset E^perp . $

Let $y$ denote the component of $Q$ along the original polar axis. Its area distribution is uniform on $\[ - 1 \, 1 \]$ because a band on a unit two-sphere has area equal to its height difference times $2 pi$. The unit surface normal $- sin theta thin E + cos theta thin Q$ gives

#numberedeq("192")[$ z = r^2 y^2 \, quad n^2 = \( 1 - r^2 \) y^2 \, quad chevron.l y^2 chevron.r = 1 \/ 3 \, quad chevron.l y^4 chevron.r = 1 \/ 5 . $]

Substitution into (171) before averaging gives

$ F_(+) = A + s \[ 3 v + 3 s - \( 2 v - s \) r^2 \] y^2 - s^2 r^2 \( 3 - r^2 \) y^4 . $

Using the two moments yields the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Rotated.lean#L59")[rotated average]

#numberedeq("193")[$ overline(F)_(+) \( r \) = 1 + v^2 - s^2 - (2 / 3 v s + 4 / 15 s^2) r^2 + 1 / 5 s^2 r^4 . $]

On the middle cut at $r = 1$, (193) equals $L_(+)$. This great two-sphere contains the original poles. It has the same area as the equator but a different orientation relative to the shear.
]

#pagebreak()

// 50.2　From the middle mass to the entire curve
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 50.2　From the middle mass to the entire curve
]
For the negative branch keep the original axis. The two tangential rods have the same angular rate at any latitude. Thus

#numberedeq("194")[$ overline(F)_(-) \( r \) = 1 + \( v - s r^2 \)^2 . $]

Both families have $b = r^2$, so (172) gives $m_k = rho r^3 overline(F)_k \( r \) \/ \( 2 G \)$. The middle mass alone cannot give the total variation of the curve. We must rule out extra cost from reversals.

Equations (193) and (194) have the form $A_0 - D_0 r^2 + C_0 r^4$ with $A_0 gt.eq 1$, $0 lt.eq D_0 lt.eq 1 \/ 10$ and $C_0 gt.eq 0$. Consequently

#numberedeq("195")[$ frac(d, d r) (r^3 overline(F)_k \( r \)) = r^2 \( 3 A_0 - 5 D_0 r^2 + 7 C_0 r^4 \) gt.eq 0 $]

on $0 lt.eq r lt.eq 1$. As $theta$ runs from zero to $pi$, the radius first increases and then decreases. Both endpoint masses vanish. Total variation is exactly twice the middle mass.

The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/OptimalPair.lean#L47")[costs of these sweeps] and (191) give the two equalities in (174). #strong[This proves Theorem 45.]

With only the original latitude sweep, the positive value changes to $rho \[ 1 + \( v + s \)^2 \] \/ G$ by direct differentiation of that mass. Specifying the admissible class has physical content. Optimization can use (193) only when the class permits the rotated axis.
]

#pagebreak()

// 50.3　An exact gap in one universe
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 50.3　An exact gap in one universe
]
#statement[#strong[Theorem 48 (optimized gap for the original example).] In the single matter and gravity solution of Section 41, under the sweep conditions in Section 48.2, $G E_(*) \( 0 \) gt.eq 1 + 8 epsilon.alt^2 \/ 5$. If the class contains latitude sweeps for both axes, then]

#numberedeq("196")[$ G E_(*) \( 0 \) = 1 + 8 / 5 epsilon.alt^2 \, #h(2em) G E_(*) \( pi \) = 1 + epsilon.alt^2 \, #h(2em) E_(*) \( 0 \) - E_(*) \( pi \) = frac(3 epsilon.alt^2, 5 G) . $]

#strong[Proof.] Both visits have $rho = 1$, $v = 2 epsilon.alt$ and $s = epsilon.alt$, with opposite relative signs. Equation (171) reduces to (158), so the surface masses are the same as in Section 47. Substitution into (173) and (174) yields the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ExactVisits.lean#L68")[exact gap]. If the class is only known to contain the original latitude sweep, use the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ExactVisits.lean#L50")[stronger lower bound] and the upper bound in (102) for the first value.

The fixed-sweep difference, the general lower bound and the attained optimized difference now have separate meanings. The vertical axis subtracts the static contribution common to the visits.

#graphic("figures/axes.svg")[Figure 16　Normalized mass increments for the two axes. The heavy curves attain the respective minima at the two visits.]

The parallel symbol denotes the original axis and the perpendicular symbol the rotated one. The horizontal coordinate is the latitude's area radius on the unit three-sphere. The thin curve at right follows by reversing shear in (193).
]

#pagebreak()

// 50.4　Ambiguity with the entire volume history
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 50.4　Ambiguity with the entire volume history
]
Retain the forecast inputs in Theorem 43. Even if they include the entire relative volume history at each point, (99) keeps the inputs identical. The forecast must give a common number $e$ on both visits. By (196),

#numberedeq("197")[$ min_(e in bb(R)) max { \| E_(*) \( 0 \) - e \| \, \| E_(*) \( pi \) - e \| } = frac(3 epsilon.alt^2, 10 G) . $]

The triangle inequality gives the lower bound. The midpoint attains it, as verified in the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ExactVisits.lean#L74")[two-event minimax result]. A predictor may be designed for this known pair of possible events. Performance in other universes is a separate question.

At $epsilon.alt = 1 \/ 200$ and $G = 1$ the four quantities are

#figure(
  align(center)[#table(
    columns: (1fr,2.55fr),
    align: (auto,auto,),
    table.header([Comparison], [Value],),

    [Fixed polar sweep difference, (102)], [$1 \/ 5000$],
    [Earlier lower bound on the gap, (155)], [$1 \/ 160000$],
    [Exact difference with both axes, (196)], [$3 \/ 200000$],
    [Least worst error for the pair, (197)], [$3 \/ 400000$],
  )]
  , kind: table
  )

#strong[Scope.] The lower bound permits arbitrary additional smooth separators in the sweep class. Once both axes are admitted, adding further admissible sweeps cannot lower (196). Cutting the surfaces open, changing coverage or cancelling signed endpoint differences changes the global prescription.
]

#pagebreak()

// 51　Measuring the optimized total with two rods
#sheet(13.7pt,12.1pt,22.2pt)[
= 51　Measuring the optimized total with two rods
== 51.1　A rod insensitive to shear
Let $r$ be the squared radial projection of the rod's unit direction, so $0 lt.eq r lt.eq 1$. Here $r$ labels orientation only. With the notation of Section 48, multiply the relative rate by the curvature radius. Equation (170) gives

#numberedeq("198")[$ x_r = rho \[ r alpha + \( 1 - r \) beta \] = V + lambda Sigma \, #h(2em) lambda = \( 1 - 3 r \) sin^2 chi . $]

The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/RodSignal.lean#L28")[orientation bound] gives $- 2 lt.eq lambda lt.eq 1$. Conversely every such value is realized on the equator by $r = \( 1 - lambda \) \/ 3$. A fixed direction can be any preassigned oblique direction.

Use a single location on the equator. Set $r = 1 \/ 3$ on the first rod and $r = 0$ on the second. Then

#numberedeq("199")[$ x_(1 \/ 3) = V \, #h(2em) x_0 = V + Sigma . $]

The first #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoRods.lean#L33")[response] equals the mean of the three principal rates. It requires no simultaneous volume measurement elsewhere. The second rod is angular. Since $2 s lt.eq v$, the two magnitudes are

#numberedeq("200")[$ v = \| V \| \, #h(2em) p = \| V + Sigma \| = v + k s . $]

From here on $p$ denotes the magnitude for the second rod. The coefficient in (180) is no longer used. The two magnitudes preserve the relative sign. Reversing both signs leaves (171) unchanged.

The radius agrees with Section 34. At the equator the symmetry sphere has area radius equal to the curvature radius. The same common radius sets the units for single rods at other locations.
]

#pagebreak()

// 51.2　From an early reference to two later measurements
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 51.2　From an early reference to two later measurements
]
#statement[#strong[Theorem 49 (two-rod inversion).] Use the history-state condition and distinguishable preparations of Theorem 38. At a round slice of Section 48 allow sweeps about both axes. The inputs are an early symmetry--order sum $i$, the current radius $rho$ and later symmetric gains $S_1 \, S_2$ at the two settings of (199). With calibrated $G$ put]

#numberedeq("201")[$ v = sqrt(i \/ S_1 - 1) \, #h(2em) p = sqrt(i \/ S_2 - 1) . $]

For $p gt.eq v$ set

#numberedeq("202")[$ D \( v \, p \) = 1 + v^2 - 2 / 3 v \( p - v \) - 16 / 15 \( p - v \)^2 . $]

For $p lt.eq v$ set $D \( v \, p \) = 1 + p^2$. Both agree at equality. Then

#numberedeq("203")[$ E_(*) = rho / G D \( v \, p \) > 0 . $]

#strong[Proof.] Theorem 38 gives a common positive reference at every setting. By (56), (201) recovers the two quantities in (200). If $s > 0$, comparing them determines the relative sign. Substitute $s = \| p - v \|$ in (174) for the two branches. The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoRods.lean#L50")[complete implication] covers expansion, contraction and zero rates.

The instrument receives no later total energy, shear sign or minimizing axis. A local reading determines a global quantity here because (169) and the round visit already restrict the entire spatial rate field. Beyond this family a local measurement need not be representative.
]

#pagebreak()

// 51.3　Response to the second reading
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 51.3　Response to the second reading
]
Fix the radius and a positive $v$. Write $z = p \/ v$. Equation (202) gives

#numberedeq("204")[$ frac(D - 1, v^2) = cases(delim: "{", z^2 \, & 1 \/ 2 lt.eq z lt.eq 1 \,, \( 9 + 22 z - 16 z^2 \) \/ 15 \, & 1 lt.eq z lt.eq 3 \/ 2 .) $]

At $1$ the slope tends to $2$ from the left and to $- 2 \/ 3$ from the right. The total peaks at zero shear. Reversing the shear also switches the axis attaining the minimum.

#graphic("figures/transfer.svg")[Figure 17　Response at fixed volume rate. The endpoints represent the two visits in Theorem 48.]

In Section 50.4, for example, the first setting gives $S_1 \/ i = 10000 \/ 10001$ on both visits. The second gives $S_2 \/ i = 40000 \/ 40009$ and $40000 \/ 40001$ in turn. Substitution in (201) gives $z = 3 \/ 2$ and $z = 1 \/ 2$. The vertical separation is $3 \/ 20$. Multiplication by $v^2 = 1 \/ 10000$ gives the exact difference in the table.
]

#pagebreak()

// 52　Stability of the inversion
#sheet(13.7pt,12.1pt,22.2pt)[
= 52　Stability of the inversion
#statement[#strong[Theorem 50 (best coefficient for squared rates).] Take two pairs $\( v \, p \)$ and $\( u \, q \)$ in the region defined by $0 lt.eq v lt.eq 1 \/ 100$ and $v \/ 2 lt.eq p lt.eq 3 v \/ 2$. Put $e = max { \| v^2 - u^2 \| \, \| p^2 - q^2 \| }$. Then]

#numberedeq("205")[$ \| D \( v \, p \) - D \( u \, q \) \| lt.eq 41 / 18 e . $]

The smallest coefficient valid throughout this region is $41 \/ 18$. The readings may cross the corner in Figure 17. We compare $G E_(*) \/ rho$, so for a common calibration and radius one multiplies by $rho \/ G$ to recover the energy error.

#strong[Proof.] First let $p gt.eq v$ and $q gt.eq u$. If $v + u = 0$, both points are the origin. Otherwise set $y = \( p + q \) \/ \( v + u \)$, so $1 lt.eq y lt.eq 3 \/ 2$. Expanding (202) gives the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Secant.lean#L20")[secant identity]

#numberedeq("206")[$ D \( v \, p \) - D \( u \, q \) = frac(9 + 11 y, 15) \( v^2 - u^2 \) + frac(11 \/ y - 16, 15) \( p^2 - q^2 \) . $]

For the product difference use $2 \( v p - u q \) = \( p + q \) \( v - u \) + \( v + u \) \( p - q \)$. The two absolute coefficients are bounded by $17 \/ 10$ and $26 \/ 45$, respectively. Their sum gives (205).

If $p lt.eq v$ and $q lt.eq u$, the absolute difference is exactly $\| p^2 - q^2 \|$ and the coefficient $1$ suffices.
]

#pagebreak()

// 52.1　Crossing the corner and proving optimality
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 52.1　Crossing the corner and proving optimality
]
When $p gt.eq v$ and $q lt.eq u$, join the points in #strong[squared coordinates]. The difference of the coordinates is affine along the segment, with opposite weak signs at its ends. Thus there are $0 lt.eq t lt.eq 1$ and $m gt.eq 0$ satisfying

#numberedeq("207")[$ m^2 = \( 1 - t \) v^2 + t u^2 = \( 1 - t \) p^2 + t q^2 . $]

The first expression gives $m lt.eq 1 \/ 100$. Splitting at the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/AxisSwitch.lean#L21")[intersection] $\( m \, m \)$ gives squared-coordinate errors exactly $t e$ and $\( 1 - t \) e$. Apply the previous estimates on the two pieces and use the triangle inequality. Interchanging the endpoints handles the other order and completes the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/AxisSwitch.lean#L64")[global bound]. In rate coordinates the two maximum errors need not add up to the original one.

For example (207) gives $m^2 - v^2 = t \( u^2 - v^2 \)$ and the same coefficient for the other coordinate. The common factor is nonnegative and can be taken outside the maximum of the two absolute differences.

To show that the coefficient cannot be reduced take $b = 1 \/ 300$ and $0 < d lt.eq b \/ 5$. Move inward from the boundary point $\( v \, p \) = \( 2 b \, 3 b \)$ to $\( u \, q \) = \( 2 b + 3 d \, 3 b - 2 d \)$. Both points fall in the first case. Substitution gives

#numberedeq("208")[$ e = 12 b d + 9 d^2 \, #h(2em) D \( u \, q \) - D \( v \, p \) = 41 / 18 e - 169 / 6 d^2 . $]

As $d$ decreases to zero, $d^2 \/ e$ tends to zero. This proves #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpConstant.lean#L35")[optimality] over all input pairs in the specified region. A particular history may realize only a curve within it.
]

#pagebreak()

// 52.2　Comparing instrument readings directly
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 52.2　Comparing instrument readings directly
]
Equation (201) involves square roots. Near a reading of $i$, a small change can produce a relatively large change in the recovered speed. The total can still be controlled directly in normalized gains.

Write $g \( x \) = 1 \/ \( 1 + x^2 \)$ for the symmetric gain divided by the early symmetry--order sum. Define $delta = max { \| g \( v \) - g \( u \) \| \, \| g \( p \) - g \( q \) \| }$. In the region of Theorem 50,

#numberedeq("209")[$ \| D \( v \, p \) - D \( u \, q \) \| lt.eq 41 / 18 1001 / 1000 thin delta . $]

#strong[Derivation.] Each squared rate is at most $9 \/ 40000$. For any two such rates $x \, y$,

$ \| x^2 - y^2 \| = \( 1 + x^2 \) \( 1 + y^2 \) \| g \( x \) - g \( y \) \| . $

Since $\( 1 + 9 \/ 40000 \)^2 < 1001 \/ 1000$, (205) gives the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpConstant.lean#L77")[gain bound]. This rounded coefficient is convenient. We make no optimality claim for it.

#strong[Use.] Suppose two physical fits agree with the observations to within $eta$ on each normalized gain. Then $delta lt.eq 2 eta$ between fits. Equation (209) bounds the possible separation of their totals. Even a central reading outside the allowed region permits this comparison if physical fits exist within the error bands.

The estimate omits systematic errors in the radius, gravitational unit and reference preparation. It offers no guarantee for a misspecified spatial deformation.
]

#pagebreak()

// 53　Can one fixed rod replace two?
#sheet(13.7pt,12.1pt,22.2pt)[
= 53　Can one fixed rod replace two?
Section 50 rules out a pure volume record, but an oblique rod also responds to shear. Can one choose an optimal direction in advance and infer the total uniquely from its signal? Fix the following observation protocol.

Preselect $chi \, r$ in (198), fixing $lambda in \[ - 2 \, 1 \]$. Give the estimator the full signed rate $x_r$, both intrinsic profile functions and any tag $C$ constant on the whole history. Allow an arbitrary function

#numberedeq("210")[$ hat(E) \( t \) = F #scale(x: 120%, y: 120%)[\(] C \, X \( t \, dot.op \) \, R \( t \, dot.op \) \, x_r \( t \) #scale(x: 120%, y: 120%)[\)] . $]

The tag can include every conserved quantity, the experimental design and even the candidate history. Inputs omit the visit time, readings in other directions and past records that change between visits. Given $x_r$ and the normalization rule, one can compute both gains for that direction. Granting the signed rate therefore strengthens the observer.

Evaluate the largest absolute error at four visits,

#numberedeq("211")[$ cal(R)_lambda \( F \) = max_(j = 0 \, 1 \, 2 \, 3) lr(|E_(*) \( j pi \) - hat(E) \( j pi \)|) . $]

#strong[Order of quantifiers.] For each preselected direction we construct one admissible history depending only on the direction and amplitude. The estimator may then be tailored to this history. The four events being compared lie in the same history. Changing direction may change the construction.

The extreme cases help interpret the protocol. A radial rod at the equator is most sensitive to shear. Moving away from the equator weakens that sensitivity. Even a designer free to choose both location and orientation receives only one signed linear combination.
]

#pagebreak()

// 53.1　Constructing four visits
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 53.1　Constructing four visits
]
Use (169) with $0 < epsilon.alt lt.eq 1 \/ 1000$. To reproduce the two sheared readings at two shear-free visits, put

#numberedeq("212")[$ J \( t \) & = 1 / 2 \[ cos t - cos \( t \/ 2 \) + sin \( t \/ 2 \) \] \,\ M \( t \) & = 1 / 2 \[ 1 + cos \( t \/ 2 \) + sin \( t \/ 2 \) \] . $]

Choose the scale and deformation as

#numberedeq("213")[$ a \( t \) & = 1 + epsilon.alt sin \( 2 t \) \[ 1 + lambda J \( t \) \/ 2 \] \,\ f \( t \) & = epsilon.alt sin t thin M \( t \) . $]

Both functions have period $4 pi$. At the four visits $sin t = sin \( 2 t \) = 0$, so $a = 1$ and $f = 0$. The same intrinsic geometry recurs. Differentiation leaves just $V = epsilon.alt \( 2 + lambda J \)$ and $Sigma = epsilon.alt cos t thin M$.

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

All rows satisfy $2 \| Sigma \| lt.eq V lt.eq 1 \/ 100$. At $lambda = - 2$ both rates in the third row vanish. The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Visits.lean#L34")[four evaluations] include this endpoint. Periodicity belongs to this particular solution. The derivation uses no continuous time translation symmetry.
]

#pagebreak()

// 53.2　Field equations between visits
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 53.2　Field equations between visits
]
Matching four visits alone would allow arbitrary splicing. Check (213) at all real times. Write $B = 1 + lambda J \/ 2$. Bounding sines and cosines by one and differentiating twice gives componentwise estimates

#numberedeq("214")[$ \( \| B \| \, \| dot(B) \| \, \| dot.double(B) \| \) & lt.eq \( 5 \/ 2 \, 1 \, 3 \/ 4 \) \,\ \( \| M \| \, \| dot(M) \| \, \| dot.double(M) \| \) & lt.eq \( 3 \/ 2 \, 1 \/ 2 \, 1 \/ 4 \) . $]

For example $\| dot.double(a) \| lt.eq epsilon.alt \( 4 dot.op 5 \/ 2 + 4 + 3 \/ 4 \)$ and $\| dot.double(f) \| lt.eq epsilon.alt \( 3 \/ 2 + 1 + 1 \/ 4 \)$. The amplitude restriction gives #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/UniformBands.lean#L38")[uniform bounds]

#numberedeq("215")[$ \( \| a - 1 \| \, \| dot(a) \| \, \| dot.double(a) \| \) & lt.eq \( 1 \/ 200 \, 1 \/ 100 \, 1 \/ 50 \) \,\ max { \| f \| \, \| dot(f) \| \, \| dot.double(f) \| } & lt.eq 1 \/ 200 . $]

The component calculations, pole cancellations and stress estimates of Sections 41.2--41.5 need only the derivative relations and these bounds. For each fixed direction and amplitude, specify the matter target functions once by (107) and (108), then vary independently. The identity field and the metric from (213) satisfy the Einstein and matter Euler equations and the strict dominant energy condition.

The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L71")[component check] spans the history. All four visits use one matter model. Examples for different directions can have different couplings. Existence for a prescribed standard matter model remains open.

A common period only guarantees equal readings one full period apart. It leaves open what happens to the chosen total within a period, where the next section compares four events.
]

#pagebreak()

// 53.3　Identical signals, different totals
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 53.3　Identical signals, different totals
]
Write $y = x_r \/ epsilon.alt$ and subtract the static contribution from the optimized total,

#numberedeq("216")[$ h = frac(G E_(*) - 1, epsilon.alt^2) . $]

Insert the four rows of Section 53.1 in (198) and Theorem 45. With both axes available the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/VisitTable.lean#L40")[optimized results] are as follows.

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

Rows 1 and 3 have the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/VisitTable.lean#L60")[same signal], as do rows 2 and 4. All rows have $X = 1$ and $R = sin chi$. Even the full spatial shape together with one directional rate leaves at least one pair of visits indistinguishable with unequal totals.

#graphic("figures/visits.svg")[Figure 18　Four visits at the optimal orientation. Each vertical midpoint gives the best estimate for that reading.]
]

#pagebreak()

// 53.4　An error bound for every orientation
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 53.4　An error bound for every orientation
]
#statement[#strong[Theorem 51 (best one-rod guarantee).] In the protocol of Section 53, fix $G > 0$, $0 < epsilon.alt lt.eq 1 \/ 1000$ and a sweep class satisfying both attainment conditions of Theorem 45. For each $lambda in \[ - 2 \, 1 \]$ take the history (213). Every tag and estimator satisfy]

#numberedeq("217")[$ cal(R)_lambda \( F \) gt.eq 4329 / 3200 epsilon.alt^2 / G . $]

The coefficient is optimal for this family of four-visit tests.

#strong[Proof.] Equal inputs in each pair force equal estimates. The larger error on a pair is at least half the distance between the true values. From the table the two normalized differences, later minus earlier, are

#numberedeq("218")[$ d_1 = \( 2 + lambda \)^2 - 8 / 5 \, #h(2em) d_2 = \( 2 - lambda \)^2 - 1 . $]

For $lambda gt.eq 3 \/ 40$ the first is at least $\( 83 \/ 40 \)^2 - 8 \/ 5 = 4329 \/ 1600$. For $lambda lt.eq 3 \/ 40$ the second is at least $\( 77 \/ 40 \)^2 - 1 = 4329 \/ 1600$. One difference may be negative. Only the one attaining the bound is used. Multiplying it by $epsilon.alt^2 \/ \( 2 G \)$ gives (217).

The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L80")[joint proof] connects the field equations, energy condition, identical inputs and strictly positive error bound on the same solution. A conserved information total appended to the rod still leaves the missing direction unresolved.
]

#pagebreak()

// 53.5　Attaining the bound
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 53.5　Attaining the bound
]
Choose $lambda = 3 \/ 40$, realized by $r = 37 \/ 120$ on the equator. The signals $83 epsilon.alt \/ 40$ and $77 epsilon.alt \/ 40$ differ. Define a function of the raw rate alone that returns the arithmetic mean of the two true values at each signal and any value elsewhere. By (218) the two distances agree, so all four errors equal the right side of (217). With this #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L55")[attainment construction],

#numberedeq("219")[$ min_(- 2 lt.eq lambda lt.eq 1) med min_F cal(R)_lambda \( F \) = 4329 / 3200 epsilon.alt^2 / G . $]

Moving away from this value makes at least one inequality in the proof strict. The optimal orientation coefficient can be realized at different locations and directions. In particular, at $lambda = 0$ all four signals coincide and one cannot return distinct midpoints for the pairs. Equation (217) still applies.

#strong[Comparison with two rods.] Two preset directions achieve zero error on every admissible round visit of this model. Each single fixed direction fails on at least one history. Thus two settings are necessary and sufficient for this instantaneous, local protocol with separate directional measurements.

This count places no limit on arbitrary encodings. An instrument that combines several directional readings into one real number already uses extra inputs. A spatial survey, a record of a rod's history or a rotation based on another reading is also outside Theorem 51.
]

#pagebreak()

// 54　How to test the relation
#sheet(13.7pt,12.1pt,22.2pt)[
= 54　How to test the relation
Equation (203) offers a cross-check. Specify the sweeps, reference rods and preparations. Infer the mass (80) from geometry and local curvature readings. At the specified round visits measure the profile variations for the two axes and take the smaller one. Separately predict the total from the early symmetry--order sum and two later gains. Neither route takes the target total as an input.

#strong[Three distinct tests.] First, look for two history states agreeing on every test at one slice but distinguishable elsewhere. Such a pair violates the identifiability condition of Theorem 35. Second, use rods elsewhere to test the directional and spatial dependence in (170). A mismatch invalidates reconstruction of the rate field from two readings. Third, within the verified range propagate reading errors by (209) and compare with direct curvature measurements. An experiment must also budget for calibration and geometric errors.

#strong[Machine checks.] Lean checks the state criterion, rate readout, explicit component equations, moment estimates, sweep bounds, attaining curves and error proofs. Interpreting abstract surface data as smooth embeddings, applying spherical isoperimetry and the area formula, and realizing preparations, clocks and gravitational calibration still rely on the geometric and physical arguments in the text.

#strong[Scope.] Away from round visits, or with a different shape family or total, (203) needs a new derivation. Section 53 rules out a particular single reading. It leaves theories using an entire directional field open. Quantum geometries lacking common slices and comparable rods would require a separate definition of the inputs.
]

#pagebreak()

// 55　Conclusions and empirical scope
#sheet(13.7pt,12.1pt,20.2pt)[
= 55　Conclusions and empirical scope
#strong[Can one quantity measure both symmetry and order?] Equation (55) uses gains in mean square prediction. A measured rate sets the reflection axis. A restriction of the template measures symmetry. A residual experiment measures order. Equations (57) and (59) test the dependence on detector gain for a given preparation and choice of readings.

#strong[Does isolation suffice?] On the full state space of a unital $C^(*)$ algebra, Theorem 35 equates conservation relative to histories for all preparations with identifiability. Proposition 37 supplies a separate propagation test. A pair of distinct histories indistinguishable on a slice incurs the loss in (136). Isolation alone does not rule out such a pair.

#strong[Why is static energy constant?] Theorem 38 links four steps. Conservation transports a positive reference. Rigidity fixes the settings. A gravitational calibration supplies masses. A rule for combining them gives the total. With complete geometry there is a direct curvature proof. Proposition 21 isolates the role of the reference with partial data.

#strong[What determines a moving total?] Under uniform rescaling, (145) separates scale and rate and (147) predicts a third profile. A round universe gives (153). General geometries also need curvature, shear and sweep data by Theorems 27 and 28. Theorem 41 limits cancellations on noncompact slices. Theorems 45--51 give exact optima for a family of round visits. A volume history misses shear. Two rods recover the total. One fixed rod incurs irreducible error on the four-visit test.

The proofs assume neither time-translation symmetry nor conservation of energy. They do not establish these conditions for every theory of quantum gravity or a unique, finite and strictly positive absolute energy for every isolated system.
]

#pagebreak()

// Appendix A　Numerical checks and analytic limits
#sheet(12.2pt,7pt,13pt)[
= Appendix A　Numerical checks and analytic limits
== A.1　Finite cluster
Take $x = r \/ a$, $lambda = 1 \/ 16$, $M = lambda a \/ G$ and $m \( r \) = M x^3 \/ \( 1 + x^2 \)^(3 \/ 2)$. This profile extends from the center to infinity with $m \( r \) arrow.r M$. Substitution into Eq. (21) gives

$ a^2 A = frac(2 lambda, \( 1 + x^2 \)^(5 \/ 2)) \, #h(2em) a^2 B = frac(sqrt(2) lambda x^2, \( 1 + x^2 \)^(5 \/ 2)) . $

Let $C = 3 \/ \( 2 sqrt(2) pi^2 G \)$. At finite $s$ estimate mass by $C s D_O \( s \)$ and $C s \[ D_S \( s \) + D_O \( s \) \]$. Values are in units of the model\'s $M$. The calculation integrates Eq. (18) directly without inserting its limiting mass from Eq. (24).

#figure(
  align(center)[#table(
    columns: (1fr,1.45fr,1.45fr),
    align: (right,right,right,),
    table.header([Scale ratio s/a], [Order estimate / M], [Total estimate / M],),

    [100], [0.9889922350], [1.0459589281],
    [10 000], [1.0003102151], [1.0018326247],
    [100 000 000], [1.0000007518], [1.0000017112],
  )]
  , kind: table
  )

With $x = tan theta$, independent integration using Eq. (20) gives

$ 1 / M integral epsilon.alt thin d V_h = integral_0^(pi \/ 2) frac(3 sin^2 theta cos theta, sqrt(1 - 2 lambda sin^2 theta cos theta)) thin d theta tilde.eq 1.0189862447 . $

At the largest tested scale the total estimate differs by about 1.71 parts per million. Omitting $q$ and summing proper matter energy gives about 1.90% more. A finite-scale estimate may approach its limit from either side.

== A.2　Integrated readings for the positive-density example
For Eq. (28), calculation from Eq. (19) gives $J_S tilde.eq 0.1071254303$ and $J_O tilde.eq 0.1726790658$. In the tail $x > e$ first substitute $t = log x$, then use $u = t^(- 1 \/ 2)$ and $u = t^(- 1 \/ 4)$ in separate evaluations. Each maps the infinite tail to the unit interval, avoiding misleading truncation of slow decay.

The working precision is 42 decimal digits. Two piecewise Gaussian quadrature grids in log radius for the finite cluster agree to absolute differences below $10^(- 18)$ at the tested scales. The two tail transformations agree below $10^(- 24)$. These are consistency checks. Sections 14--17 establish convergence and divergence analytically.

== A.3　Quantum error constants
Substitute $z_t$ of Section 9.2 in Eq. (9). Since $z_t^2 \/ t^2 arrow.r 1 \/ 8$, the quadratic coefficient vanishes only at the critical value. At parameter $c$, denote the absolute reading error by $epsilon.alt_u \( c \, t \)$. Then

$ lim_(t arrow.b 0) frac(epsilon.alt_u \( 1 \, t \), t^2) = 4 / 125 \, #h(2em) lim_(t arrow.b 0) frac(epsilon.alt_u \( 4 \/ 3 \, t \), t^4) = 9 / 512 . $

The program takes limits of rationalized expressions to avoid inferring orders from subtraction of nearly equal floating-point numbers.
]

#pagebreak()

// Appendix B　Guide to the Lean proofs
#sheet(12.1pt,7.8pt,14pt,td:true)[
#metadata("proofs") <proofs>
= Appendix B　Guide to the Lean proofs
Names below are clickable declaration suffixes. Each points to a line in the proof revision \[21\]. Full names begin with `SymmetryOrder.`. The #link("https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/PROOFS.en.md")[complete index] includes all numbered equations, auxiliary results and counterexamples.

#figure(
  align(center)[#table(
    columns: (0.61fr,1.76fr,2.32fr),
    align: (left,left,left),
    table.header([Section], [Claim to inspect], [Lean declaration],),

    [2--3], [Projection and quantum signal], [#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/HaarSignal.lean#L69")[Density.HS.haar\_signal]],
    [4--6], [Three-state test], [#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L107")[Kraus.theorem2]],
    [7--9], [Diamond-norm bound], [#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L114")[Kraus.theorem3]],
    [11--12], [Metric to Einstein tensor], [#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/MetricCurvature.lean#L103")[MetricChart.einstein\_eq]],
    [13.1], [Instrument calibration], [#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Experiment.lean#L151")[Apparatus.measured]],
    [13.2], [Real instrument limit], [#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L74")[EinsteinInput.station\_value]],
    [14--15.1], [Agreement of four readings], [#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Operational.lean#L55")[Data.theorem4]],
    [15.3], [Fixed space implies the law], [#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L35")[EinsteinInput.static\_law]],
    [15.3], [Gravitational energy], [#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L58")[EinsteinInput.gravitational\_energy]],
    [15.4], [Complete turns alone], [#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinLimit.lean#L90")[EinsteinInput.gyroscope\_energy]],
    [15.4], [Coordinate time], [#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/TimedOrbit.lean#L93")[EinsteinInput.timed\_limit]],
    [15.5], [Sparse-scale law], [#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L98")[EinsteinInput.sampled\_energy]],
    [15.5], [Sharp coefficient], [#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L185")[EinsteinInput.sampled\_sharp]],
    [17, A.1], [Finite and divergent readings], [#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinExamples.lean#L25")[Radial.spin\_examples]],
    [18--19], [Closed universe], [#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/KillingEquation.lean#L110")[World.full\_counterexample]],
    [20], [Three obstructions], [#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/EnergyObstructions.lean#L85")[Radial.energy\_obstructions]],
    [20.3], [Finite-region procedure], [#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteObserver.lean#L87")[Stream.finite\_observer]],
  )]
  , kind: table
  )

== B.1　Dependencies in the gravitational proof
Read the static implication before the metric theorem. The former takes fixed spatial geometry only as far as invariance of the signal. The latter starts with that invariance and uses separate scale limits at each time to prove energy equality. Its #link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L422")[20 checked paths] include metric differentiation, field equations, instruments, the lower bound for divergent integrals and the finite binding correction.

The complete-turn theorem has #link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L368")[18 checked paths], with records defined from differential equations for spin components. The sampling theorem has #link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L339")[13 paths] and uses single-time limits directly. It does not call the metric theorem for exact conservation at every scale. See Appendix C for commands.

The audit fails if `conserved` depends directly or indirectly on `energy`, `reports` or `tailBound`. This guards against specific ways of assuming the conclusion. Physical interpretation still requires separate scrutiny.
]

#pagebreak()

// B.2　Conservation and uniqueness of limits in Lean
#sheet(12.1pt,7.5pt,10.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.2　Conservation and uniqueness of limits in Lean
]
These extracts and the proof overleaf use the original module contexts in \[21\]. The first block defines conservation and translates the metric sum into radial data. Here `S` is a family of metrics. The predicate `conserved` mentions neither energy nor a tail bound.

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

For fixed space the following proof transfers equality of the angular coefficients to the signal. This supplies one route to the premise used on the next page.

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

In the radial layer, `D` denotes a data family and `signalNorm` integrates the squared norm of the unsplit response. The relation `=ᶠ[atTop]` means equality at all sufficiently large scales. The two applications of `signal_recovery` meet in uniqueness of limits.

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

The local result `he` is obtained from the limits. The final three lines transport the energy balance and use `assigned_iff` to prove uniqueness in the extended reals. The extracts retain their respective namespace contexts. Reproduction compiles the complete modules.
]

#pagebreak()

// B.3　Metric theorem in Lean, with its complete proof
#sheet(12.2pt,7.4pt,12.7pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.3　Metric theorem in Lean, with its complete proof
]
These are lines 58--93 of `GravitationalEnergy.lean`, with variables as on the preceding page. The premise `h` is symmetry--order conservation. The type `EinsteinInput` carries the metric, matter and field equation assumptions.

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

The six conclusions concern conservation and binding, existence and convergence of stations, a unique real report, its positive version, the matter test and finite subtraction with recovery. The `obtain` line invokes radial conservation. The remaining steps transfer the results back to the original metric coordinates by the proved changes of variables.

#strong[Reading the conversions.] `ENNReal.ofReal` embeds nonnegative real measurements in the extended nonnegative reals. The final conjunct includes `inertia ≠ ∞` and `binding ≠ ∞` before the physical subtraction with `toReal`. Applying `toReal` directly to infinity gives a conventional zero, which would not establish zero physical energy.
]

#pagebreak()

// B.4　From predictive experiments to static energy
#sheet(13.35pt,10.9pt,18.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.4　From predictive experiments to static energy
]
Lines 76--98 of PredictionEnergy.lean distinguish two-way simulation from equality of total gains, derive the latter from the former and then obtain the integral conservation condition of §15.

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

Lines 124--127 add spatial rigidity to the data class of §12.

#leanfrag[
```lean
theorem fixed_prediction (h : ∀ t x, 0 < x → (S t).g.r x^2 = (S t₀).g.r x^2) :
    sameTotals S t₀ ∧ conclusion S t₀ := by
  have hp := predict S t₀ (fixed_trials S t₀ h)
  exact ⟨hp,information_energy S t₀ hp⟩
```
]

The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionEnergy.lean#L110")[information-to-energy theorem] uses B.3 and changes the estimator. It also gives the finiteness and positivity criteria. The #link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L188")[22 checked paths] include both optimizations in (34), decoding, pointwise integration and the gravitational conclusion with binding.
]

#pagebreak()

// B.5　Particle scaling and the single-history test
#sheet(13.35pt,10.9pt,18.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.5　Particle scaling and the single-history test
]
Lines 43--59 of GasFromTracks.lean give the premises and proof of Theorem 12. FreeAt contains the mass shell and geodesic equation. The normal constraint uses actual particle energies as sources.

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

The two calls to #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GasFromTracks.lean#L30")[source\_from\_tracks] use (47) at the two epochs. The last line derives two-way simulation from weight-preserving bijections. There are #link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L270")[21 checked paths].

== B.6　Scope of the conserved-label test
The #link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L301")[25 checked paths] of the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ObservedCycle.lean#L50")[counterexample] cover the scalar field equation, dominant energy, spatial distances, measured sphere mass, total variation and failure of general reconstruction. The label type is unrestricted. The only hypothesis on its value is constancy along one history. Geometry and the field equations determine the mass gap.

Lean checks statements given their definitions and hypotheses. Physical access to the inputs in one experiment still calls for the separate arguments in §§24, 26 and 29.
]

#pagebreak()

// B.7　Both directions of the universal criterion
#sheet(13.45pt,11.4pt,21.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.7　Both directions of the universal criterion
]
In #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Scope.lean#L72")[Scope.lean], `law` compares the slice and history totals for every pair of preparations. The predicate `complete` is density in (66). The two equivalences below compare conditions A and B, then A and C in Theorem 17.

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

The first equivalence has #link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L804")[15 checked paths] including centering, positivity of the weak states, loss bounds and pooling. For the converse, read #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Sensitivity.lean#L59")[criterion] and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Scope.lean#L48")[vanishing]. The definition of `complete` contains no equality of totals.

== B.8　Inputs to mass calibration
Under the tests `h` of Section 38, #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Directions.lean#L136")[Directions.lean] yields (78). Here `A` and `B` give dimensionless directional rates along the two normals.

#leanfrag[
```lean
theorem resolve (k : ℝ) (A B : Form) :
    F k (A+B) (A-B) = R/(2*G)*(k + det A - det B) := by
  have he := h.difference k (A+B) (A-B)
  rw [h.polar,h.intercept,h.intercept,h.intercept] at he
  linarith
```
]

The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Directions.lean#L94")[mixed increment] and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Directions.lean#L122")[zero-rate intercept] are fixed separately. Neither a slice state nor a comparison of times enters this step.
]

#pagebreak()

// B.9　From slice completeness to global conservation
#sheet(13.45pt,11.4pt,21.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.9　From slice completeness to global conservation
]
In #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Bridge.lean#L53")[Bridge.lean], `full` is (61), `hp` requires a positive reference and `cal` requires independent calibration. The family `C` marks collars. An empty slot denotes a regular zero end. The functions `total` and `low` implement (84) and (85).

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

The #link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L892")[28 checked paths] for `whole` connect gains at different times through local readings to the static result. The #link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L922")[11 checked paths] for `moving` retain the change bounds without the static condition. The collar compatibility and fixed geometry conditions are explicit in the types.
]

#pagebreak()

// B.10　Different inputs for prediction and its obstruction
#sheet(13.45pt,11.4pt,21.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.10　Different inputs for prediction and its obstruction
]
The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Prediction.lean#L29")[track forecast] has #link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L964")[20 checked paths] using collisionless transport. The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Solution.lean#L52")[shear example] below has #link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L993")[24 checked paths]. The tag type `Z` is arbitrary. Its only condition `hc` is constancy on one history.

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

The result `sky` concerns the underlying space. Component equations hold in regular charts. Pole factors and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Euler.lean#L60")[matter equations] have separate checks. Section 41 gives the geometric argument for smooth gluing.
]

#pagebreak()

// B.11　Static quantum geometry readings
#sheet(13.45pt,11.4pt,21.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.11　Static quantum geometry readings
]
#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumHistory.lean#L75")[QuantumHistory.lean] connects two experiments. The link `L` carries the label reference. The condition `pos` requires positive filter weights on an independent geometry copy. The condition `fix` is the operator hypothesis of Section 43.8. Check preparation, filtering and directional rates separately.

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

Among the #link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1082")[14 checked paths], #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumShape.lean#L102")[reconstruction] expresses the ordered expectation in six gains. The result #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumHistory.lean#L56")[same\_data] compares the readings at two times using the fixed geometry. The last two lines pass surface equality to the scan total.

== B.12　Limits of the verification
The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumHistory.lean#L93")[change law] omits `fix`. These results do not construct quantum states for arbitrary gravitational systems or infer static operators from a static classical metric. Both extensions require an independent physical theory.
]

#pagebreak()

// B.13　From identifiable histories to all preparations
#sheet(13.45pt,11.4pt,21.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.13　From identifiable histories to all preparations
]
In #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Identify.lean#L30")[Identify.lean], `determines` means that agreement on a slice implies agreement on histories. The hypothesis `bounded` supplies the order bounds (129). A contradiction gives uniform approximation. Evaluation at a single state then gives approximation for that state.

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

The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Minimax.lean#L62")[minimax result] has #link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1107")[12 checked paths] for the witness states. The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/CStarScope.lean#L31")[equivalence for all states] has #link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1129")[10 checked paths] including the order bounds and converse. A restricted set of physical states needs a separate argument.
]

#pagebreak()

// B.14　Obtaining a positive reference and static energy
#sheet(13.45pt,11.4pt,21.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.14　Obtaining a positive reference and static energy
]
In #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L46")[Physical.lean], `unique` is identifiability and `sep` distinguishes the two label preparations. The result `anchor` deduces a positive reference. The hypothesis `cal` contains only the local tests.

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

The #link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1155")[23 checked paths] cover the state criterion, the inversion denominator, a common reference across time and conservation for each sweep and for the total. Geometric compatibility `loc` and fixed lengths `fixed` remain hypotheses. There is no energy equality among the inputs.

The same file proves the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L56")[moving relation] without `fixed`. Its #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L75")[quantum branch] needs a way to compare filters and operators on the geometry copy at different times.
]

#pagebreak()

// B.15　From a past reference to scale and squared speed
#sheet(13.45pt,11.4pt,21.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.15　From a past reference to scale and squared speed
]
#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoScales.lean#L33")[TwoScales.lean] uses a reference at `r` and symmetric readings at `t`. Here `a` is the scale factor and `v` its proper time derivative. The conclusion `law` gives both parts of (145).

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

The classical branch has #link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1217")[14 checked paths] and the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoScales.lean#L47")[quantum branch] has #link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1233")[15 checked paths]. The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/CapArea.lean#L79")[minimum on a round space] has #link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1259")[7 checked paths]. Section 46 identifies the inputs to the area estimate.
]

#pagebreak()

// B.16　The optimized counterexample
#sheet(13.45pt,10.8pt,18.7pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.16　The optimized counterexample
]
The #link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1274")[10 checked paths] for the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ArcTest.lean#L80")[area estimate] cover independent endpoints, arc derivatives, order of integration and the tube limit. They enter the #link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1293")[10 checked paths] in #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/HalfLeaf.lean#L95")[HalfLeaf.lean]. Here `f` supplies geometric data and `e` bounds the amplitude.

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

The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/AllSweeps.lean#L92")[bounds for the total] have #link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1305")[12 checked paths] including latitude sweeps. The #link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1319")[20 checked paths] for the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Separated.lean#L72")[single-history example] reach the gravitational solution, volume history and prediction error.

== B.17　From identifiability to the observed gap
The #link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1341")[19 checked paths] in #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Minimized.lean#L65")[Minimized.lean] recover the gap using the reference and three directional gains.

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

The lower bound in Theorem 43 uses no conservation of gains. Theorem 44 uses the conserved reference to recover mass from partial later readings.
]

#pagebreak()

// B.18　Two rates and the exact gap in one history
#sheet(13.45pt,11.4pt,21.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.18　Two rates and the exact gap in one history
]
The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpLeaf.lean#L74")[separator estimate] has #link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1398")[12 checked paths] including moments, volume bias and area compensation. The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/OptimalPair.lean#L65")[two axes] have #link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1432")[14 checked paths]. Here `d` supplies both sweeps and `c` supplies the required geometry at bisections for every sweep in the class.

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

For the original periodic solution the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ExactVisits.lean#L68")[specific gap] has #link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1448")[9 checked paths] including agreement of the two surface mass formulas.

#leanfrag[
```lean
theorem optimized_gap :
    (S.E G 1).toReal - (S.E G (-1)).toReal = 3*ε^2/(5*G) := by
  obtain ⟨a,b⟩ := both e S d c hg
  rw [a,b,ENNReal.toReal_ofReal (by positivity),ENNReal.toReal_ofReal (by positivity)]
  ring
```
]

The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/ExactVisits.lean#L74")[two-point error with full volume history] has #link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1459")[5 checked paths]. Geometry determines the gap before equality of inputs restricts prediction.

#strong[Reading the proof.] The first two values cover equal and opposite signs of the shear and volume rates. The second excerpt sets the radius to one and inserts the rates of Section 41. The extended nonnegative reals allow infinite variation on individual sweeps. The conversion to real numbers for subtraction takes place only after finiteness of the two optima has been established.
]

#pagebreak()

// B.19　The two-rod proof
#sheet(13.45pt,11.4pt,21.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.19　The two-rod proof
]
#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoRods.lean#L50")[TwoRods.lean] has #link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1477")[16 checked paths] to identifiability, reference, rods and optimization. The function `report` uses the radius, gravitational unit, early reference and two symmetric gains.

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

// B.20　Stability of two-rod inversion
#sheet(13.45pt,11.4pt,21.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.20　Stability of two-rod inversion
]
#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpConstant.lean#L35")[Optimality in squared coordinates] has #link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1544")[8 checked paths]. A coefficient works for all admissible input pairs exactly when it is at least $41 \/ 18$. The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpConstant.lean#L17")[boundary perturbation] proves necessity. The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/AxisSwitch.lean#L50")[mixed estimate] covers a crossing of the corner for sufficiency.

The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpConstant.lean#L77")[normalized bound] has #link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1554")[7 checked paths]. Here `band` specifies the region and `ratio` is the normalized gain introduced before (209). Each gain is first converted to squared rates, to which the optimal estimate applies.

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

This compares two feasible real input pairs. Translating instrument noise, uncertainty in the positive reference and radius errors to intervals requires additional experimental data.

When both rates vanish, the branch label identifying a minimizing axis is ambiguous but the two mass readings agree. Stability controls error in the total. It imposes no requirement that noisy measurements identify which axis attains the minimum.
]

#pagebreak()

// B.21　A joint obstruction
#sheet(13.45pt,11.4pt,21.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.21　A joint obstruction
]
The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L71")[four-visit field equations] have #link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1495")[11 checked paths]. Both histories satisfy the same derivative and range conditions. These are established before readings and masses are computed on each history.

The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L80")[one-rod error bound] has #link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1519")[15 checked paths]. Here `w` fixes the orientation coefficient and amplitude, `hl` links the actual position and orientation to that coefficient, and `hc` makes the tag constant on this history. The estimator `F` is arbitrary.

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

The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L55")[attainment result] has #link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PATHS.txt#L1536")[6 checked paths] and does not use the lower bound. It returns the midpoint of a pair of energies at each of two distinct readings. The audit also checks that the two arguments are separate.

The code blocks reproduce the linked sources line by line. Their modules give the surrounding variables, spaces and function definitions.

For a direct check, read the equal-input proof before the mass table. The first uses the direction projection and intrinsic metric. Only the second uses the separator estimate. They meet at the error comparison.
]

#pagebreak()

// Appendix C　Verification results and reproduction
#sheet(12.7pt,9.4pt,16.3pt,td:true)[
= Appendix C　Verification results and reproduction
== C.1　Replay record
#link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder.lean")[Proof revision e9792573447c] uses Lean 4.24.0 and pinned Mathlib. Independent checks use Python 3.12.16, SymPy 1.14.0 and mpmath 1.3.0 \[19--21\]. The table summarizes the #link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/RESULTS.txt")[run log].

#figure(
  align(center)[#table(
    columns: (1.04fr,2.53fr),
    align: (left,left),
    table.header([Check], [Result],),

    [Build and replay], [332 modules, 7,818 declarations, 5,559 theorem constants],
    [Transitive axioms], [Only `propext`, `Classical.choice`, `Quot.sound`],
    [Proof dependencies], [133 roots, 1,152 paths, 120 dependency separation checks],
    [Paper index], [637 entries, 219 numbered equations, 1,322 distinct proof citations],
    [Algebra and numerics], [30 groups, 181 exact scalar residuals, 56 assertions, 21 numerical comparisons],
    [Five supplements], [11 groups, 90 exact residuals, 9 groups, 80 exact residuals, 13 groups, 86 exact residuals, 32 groups, 194 exact residuals, 27 groups, 130 exact residuals],
  )]
  , kind: table
  )

Replay imports only external dependencies. Counts include generated helpers. One theorem identical to an upstream entry was replayed under a fresh name. Local axioms, incomplete proofs and unsafe or partial definitions fail the audit. Dependency exclusions check specified names. Physical hypotheses still need review.

The #link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/REVIEW.txt")[first] and #link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/MOVING.txt")[second] supplements check Appendix D. The #link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/PREDICTION.txt")[third] checks prediction, surface mass and the scalar counterexample. The #link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/RATE.txt")[fourth] checks rates, curvature and matter equations. The #link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/SHARP.txt")[fifth] checks the two rates and four visits. #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/Applications.lean")[48 external applications] use the built library. #link("https://github.com/beiyu252/papers/blob/51794b963219ffd52fa39c1e5107b387c9c4a5c9/symmetry-order/verification/TESTS.txt")[63 regression tests] include damaged formulas, proof extracts, links and declarations that should fail.

== C.2　Reproduction
With Git, elan and Python 3.10 or later, run the following in `symmetry-order/verification`. The first run downloads pinned dependencies.

#commands[
```sh
python -m pip install -r requirements.txt
python check_lean.py --fetch
python verify.py --check-files --lean
python check_lean.py --trace all
```
]

The last line prints all paths. Replace `all` by `Rate.whole` for Theorem 23 alone. Look for `AUDIT OK` and `Lean: passed.`.
]

#pagebreak()

// Appendix D　Measurable structure and physical size
#sheet(13.15pt,10.2pt,18.6pt)[
#metadata("size") <size>
= Appendix D　Measurable structure and physical size
== D.1　One observable for both terms
Take a finite-dimensional density matrix with $c = 0$. Prepare two independent copies of $rho$ at the same time. The swap $W$ takes $v ⊗ w$ to $w ⊗ v$. It is a self-adjoint involution with outcomes $+ 1$ and $- 1$. Expanding in a product basis gives \[22\]

$ "Tr" \[ W \( A ⊗ B \) \] = sum_(i \, j) A_(j i) B_(i j) = "Tr" \( A B \) . $

Fix an implementable finite-group unitary representation $U_g$ with average $P$. First measure swap directly. In a second protocol sample $g$ uniformly on every trial, rotate only the second copy, and measure swap again. The expectations are

$ w_0 = "Tr" rho^2 \, #h(2em) w_G = frac(1, \| G \|) sum_(g in G) "Tr" \[ W \( rho ⊗ U_g rho U_g^dagger \) \] . $

Here $G$ denotes a group only in this discussion. Since $P$ is a Hilbert--Schmidt orthogonal projection, $w_G = "Tr" \[ rho thin P \( rho \) \] = "Tr" \[ \( P rho \)^2 \]$. Thus $S = w_G$ and $O = w_0 - w_G$. Subtracting expectations avoids preparing an indefinite residual as a state. See the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L30")[observable], #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L38")[trace identity] and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L67")[two protocols].

Closed unitary evolution preserves purity while allowing conversion between components. Order here quantifies deviation from the chosen symmetry. A link to crystallinity or thermodynamic order would require separate evidence. Dividing both terms by their sum makes the normalized sum one and removes the dynamical test.

For example, average identity and phase flip on a qubit. A diagonal pure state gives $\( S \, O \) = \( 1 \, 0 \)$. A balanced pure superposition twirls to the maximally mixed state and gives $\( 1 \/ 2 \, 1 \/ 2 \)$. Both components change at fixed total. Specifying the group is part of the experiment.

#strong[Reconstruction.] For readings $I$ and a target $E$ on a state space, equality of readings implies equality of energies for every pair exactly when some function $F$ on attained readings satisfies $E = F compose I$. Choose one representative at each reading. Equality on each fiber makes its energy independent of that choice. The converse follows by substitution. Distinct levels in Section 10.2 show that purity fails this #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L93")[test]. Physical trajectories may obey additional dynamical constraints.
]

#pagebreak()

// D.2　Probe length and physical size
#sheet(13.15pt,10.2pt,18.6pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== D.2　Probe length and physical size
]
Keep the units and Newton\'s constant $G$ fixed. In the clusters of Section 12 the probe length is $s$. Independently measure a characteristic size $L$, such as the length parameter of a mass profile. Put $C_G = 3 \/ \( 2 sqrt(2) thin pi^2 G \)$ and $F \( u \) = D \( L u \)$. Changing variables in Eq. (24) gives

$ E / L = C_G lim_(u arrow.r oo) u F \( u \) . $

#strong[Test for two preparations.] Suppose both $E_1 \, E_0$ are finite instrument readings. On any sequence $u_n arrow.r oo$, subtract the two limits to get

$ lim_(n arrow.r oo) u_n \[ F_1 \( u_n \) - F_0 \( u_n \) \] = 1 / C_G (E_1 / L_1 - E_0 / L_0) . $

Thus vanishing of the left side is necessary and sufficient for energy to scale with size between the two preparations. Their profiles can differ at small scales. See the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L31")[extended limit] and the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L92")[proportionality test].

If the absolute discrepancy on the left is eventually bounded by $delta$, the energies per unit length differ by at most $C_G delta$. The raw difference tending to zero says little. Curves with different finite energies both tend to zero. The comparison must include relative probe length.

If $D_1 \( lambda s \) = D_0 \( s \)$ for all sufficiently large $s$ with $lambda > 0$, a real report for the reference preparation alone suffices to obtain

$ E_1 = lambda E_0 . $

Evaluate the same limit with a rescaled argument. If the tails also agree at the same physical probe lengths and $0 < E_0 < oo$, then $lambda = 1$. See the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L48")[scaling identity], #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L58")[instrument reading] and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L64")[rigidity result].

For a common dimensionless cluster profile, the spatial metric scales by $lambda^2$, the volume element by $lambda^3$ and curvature intensities by $lambda^(- 2)$. In Eqs. (18)--(19) both curves dilate horizontally while each logarithmic integral stays fixed. The energy $E = a \/ \( 16 G \)$ in Appendix A.1 doubles with $a$. This #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L114")[comparison] does not specify the evolution of one expanding object. That requires a calculation with a moving metric.
]

#pagebreak()

// D.3　Curvature and expansion on moving slices
#sheet(13.15pt,10.9pt,20pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== D.3　Curvature and expansion on moving slices
]
Consider a separate family of spherical metrics. Take positive time functions $N \, X \, Y$ and a profile $f = f \( x \) > 0$ with the required two derivatives on a regular chart. Set the cosmological constant to zero. The areal radius is $R = Y f$.

$ d ell_4^2 = - N^2 d t^2 + X^2 d x^2 + R^2 d Omega^2 \, #h(2em) dot(F) = N^(- 1) partial_t F \, quad F' = X^(- 1) partial_x F . $

A dot denotes the comoving proper-time derivative and a prime the proper radial derivative. Define the longitudinal and angular expansion rates $H_parallel = dot(X) \/ X$, $H = dot(Y) \/ Y$ and put $h = R' \/ R$. Tangential and radial sectional curvatures on a spatial slice are

$ K_t = frac(1 - \( R' \)^2, R^2) \, #h(2em) K_r = - R'' / R . $

Divide the four coordinate vectors by $N \, X \, R \, R sin theta$. The brackets, zero torsion and metric compatibility fix the connection. The spacetime sectional terms on the two types of spatial planes are $K_t + H^2$ and $K_r + H_parallel H$. Intrinsic measurements alone can therefore lose dynamical information.

In this orthonormal frame set $alpha = dot.double(X) \/ X$ and $beta = dot.double(Y) \/ Y$. Contraction gives the following covariant components. The other independent entries vanish.

$ G_00 & = K_t + 2 K_r + 2 H_parallel H + H^2 \,\ G_01 & = 2 \( H_parallel - H \) h \,\ G_11 & = - K_t - H^2 - 2 beta \,\ G_22 & = G_33 = - K_r - H_parallel H - alpha - beta . $

For example, in the time component the Ricci term contributes $- alpha - 2 beta$. Half the scalar curvature restores $alpha + 2 beta$. The remaining intrinsic and expansion terms together determine density. This cancellation checks the signature in the contraction.

The proof proceeds from #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Separated.lean#L93")[normalization], #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Separated.lean#L129")[connection uniqueness] and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Separated.lean#L214")[differentiation] to the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Evolving.lean#L102")[sectional terms] and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Separated.lean#L238")[field tensor]. It assumes no time translation symmetry and recomputes the geometry with a moving spatial metric.
]

#pagebreak()

// D.4　Recovering a sphere mass from local responses
#sheet(13.15pt,10.2pt,18.6pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== D.4　Recovering a sphere mass from local responses
]
Write $U = dot(R) = H R$ and $Q = R'$. Use the Misner--Sharp mass in spherical symmetry \[12, 13\] as a reference. Substituting the squared gradient of areal radius gives

$ m = frac(R, 2 G) \( 1 + U^2 - Q^2 \) = frac(R^3, 2 G) \( K_t + H^2 \) . $

This geometric quantity belongs to a specified sphere. Its definition is insensitive to action endpoint terms. The expansion term vanishes on fixed space. In motion, even known intrinsic curvature must be supplemented by the magnitude of angular expansion. See the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L33")[two derivatives] and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L50")[mass decomposition].

Use the local responses $w_S \, w_O$ in Eq. (18) before spatial integration. Put $macron(K) = \( K_t + 2 K_r \) \/ 3$. At a fixed positive probe length $s$, inverting $phi.alt \( z \) = z^2 \/ \( 1 + z^2 \)$ gives

$ b_s \( w \) = 1 / s^2 sqrt(frac(w, 1 - w)) \, #h(2em) b_s \( w_S \) = \| macron(K) \| \, quad b_s \( w_O \) = sqrt(2) / 3 \| K_t - K_r \| . $

The last term is the root mean square deviation of the three principal values. Supply the signs $sigma$ and $tau$ of $macron(K)$ and $K_t - K_r$, taking positive signs at zero. Solving the two linear combinations gives

$ K_t = sigma b_s \( w_S \) + sqrt(2) thin tau b_s \( w_O \) . $

Substitution recovers $m$ on this sphere. See the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L31")[inverse response], #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L49")[tangential curvature] and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L80")[local recovery theorem]. The two components, signs and motion data provide more information than their spatially integrated sum.

At finite intensity the response is strictly below one. Near saturation the inverse can amplify measurement errors. Section 15.5 bounds discrepancies in the tail of an integrated curve and supplies no noise bound for this local inverse.

#strong[Loss of sign.] In common curvature units consider $\( K_t \, K_r \) = \( 5 \, 2 \)$ or $\( 1 \, 4 \)$. Both have mean $3$ and spread $sqrt(2)$. Each channel agrees at every probe length, yet the tangential curvatures differ. This #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L64")[pointwise counterexample] makes no claim of two global solutions satisfying all of Section 12.
]

#pagebreak()

// D.5　When sphere balance extends to a total
#sheet(13.15pt,10.9pt,20pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== D.5　When sphere balance extends to a total
]
Choose the outward radial frame vector. Put $p = T_11$ and $j = T_01$, so outward energy flux density is $- j$. At fixed comoving $x$ we have $dot(U) = beta R$ and $dot(Q) = \( H - H_parallel \) Q$. Differentiate the geometric mass in D.4, then substitute two Einstein equations to obtain

$ dot(m) = frac(R^2, 2 G) \( - U G_11 + Q G_01 \) = 4 pi R^2 \( - p U + j Q \) . $

For $j = 0$ this gives $d m = - p thin 4 pi R^2 d R$. The factor $4 pi R^2 d R$ is generally different from a change of proper volume on a curved slice. See the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L86")[geometric derivative], #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L99")[flux term] and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L109")[pressure work].

#strong[Radial end test.] Specify an end on which the total is defined by the sphere-mass limit as $x arrow.r oo$. At each sufficiently large $x$, assume regularity and the stated equations between the two times, and time integrability of the following integrand. Integration on a finite sphere gives

$ W_x = integral_(t_0)^(t_1) 4 pi R^2 N \( - p U + j Q \) thin d t = m \( t_1 \, x \) - m \( t_0 \, x \) . $

Given a finite initial limit $m \( t_0 \, x \) arrow.r E_0$, for every real $E_1$ we have

$ m \( t_1 \, x \) arrow.r E_1 quad arrow.l.r.double quad W_x arrow.r E_1 - E_0 . $

In particular, conservation is equivalent to $W_x arrow.r 0$. The proof adds and subtracts limits. It never interchanges time differentiation with a limit at infinity. The readings in D.4 satisfy the same #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L88")[equivalence].

Retain the signs of both contributions. A zero limit permits cancellation of pressure work against flux. Even when flux across a comoving surface vanishes, the pressure work must be checked. The fixed spheres of Section 12 satisfy a stronger geometric restriction.

If $R arrow.r oo$ and $m arrow.r E$ is finite, D.4 further requires $K_t = - H^2 + 2 G E \/ R^3 + o \( R^(- 3) \)$. Finiteness implies this asymptotic form. Conservation of the sum alone does not supply the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L121")[necessary limit]. A closed three-sphere has no such end.
]

#pagebreak()

// D.6　An exact test for dilation of one system
#sheet(13.15pt,10.2pt,18.6pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== D.6　An exact test for dilation of one system
]
In D.3 take proper time, $N = 1$, $X = Y = a \( t \) > 0$, with a fixed profile $f$ and $f \( x \) arrow.r oo$. Here $x \, f$ are dimensionless and $a$ has units of length. Write $f_x$ for the coordinate derivative. D.4 gives

$ m \( t \, x \) = frac(a f, 2 G) [1 + dot(a)^2 f^2 - f_x^2] . $

#strong[Dilation test.] Subscripts denote evaluation at two times. Assume the initial sphere-mass limit $E_0$ is real. For every real $E_1$ the following #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L58")[equivalence] holds.

$ lim_(x arrow.r oo) m \( t_1 \, x \) = E_1 med arrow.l.r.double med (dot(a)_1^2 = dot(a)_0^2 med and med E_1 = a_1 / a_0 E_0) . $

#strong[Proof.] Subtract the expressions at two times on one finite comoving sphere to obtain the exact difference

$ m \( t_1 \, x \) - a_1 / a_0 m \( t_0 \, x \) = frac(a_1 f^3, 2 G) \( dot(a)_1^2 - dot(a)_0^2 \) . $

If both limits are finite, the parenthesis on the right must vanish. Conversely, when it vanishes, sphere masses are already proportional at every radius and one may take the limit. See the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L47")[finite-sphere identity] and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L34")[profile limit].

The initial finite limit also constrains the profile. Rearranging the initial sphere-mass identity yields

$ frac(f_x^2 - 1, f^2) = dot(a)_0^2 - frac(2 G m \( t_0 \, x \), a_0 f^3) med arrow.r med dot(a)_0^2 . $

At a second time with finite limit the same left side cannot tend to a different constant.

If all limits are finite on an interval, both $E \/ a$ and $dot(a)^2$ are constant. Zero mass is allowed. The argument never divides by mass or presumes a final limit.

A constant rescaling of the spatial metric leaves the logarithmic integrals in Eq. (19) invariant. The speed test also uses the moving mass formula and a finite initial limit. Equality of logarithmic integrals alone specifies neither the speed nor the extension rule at infinity.
]

#pagebreak()

// D.7　Two sign bounds on a finite end mass
#sheet(13.15pt,10.9pt,20pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== D.7　Two sign bounds on a finite end mass
]
Use D.6 with $G > 0$ and $f \( x \) arrow.r oo$. In an open neighbourhood of $t_(*)$ assume $a > 0$ and a finite sphere-mass limit at each time. At $t_(*)$ impose the second-order regularity of D.3 sufficiently far out. In the orthonormal frame put

$ cal(N)_r = G_00 + G_11 \, #h(2em) cal(N)_theta = G_00 + G_22 . $

The mixed time-space components vanish. By the Einstein equations these sums are the radial and tangential null contractions of the stress tensor multiplied by $8 pi G$. Each null energy condition requires a nonnegative contraction.

#statement[
#strong[Sign theorem.] Write $E_(*) = E \( t_(*) \)$. Each condition below is needed only at time $t_(*)$ for sufficiently large $x$.

$ cal(N)_r gt.eq 0 med arrow.r.double med E_(*) lt.eq 0 \, #h(2em) cal(N)_theta gt.eq 0 med arrow.r.double med E_(*) gt.eq 0 . $

Together they give $E_(*) = 0$ and zero end mass on all slices of this profile with finite limits. The scale may still vary.
]

#strong[Step 1. Acceleration.] By D.6, $dot(a)^2$ is constant near the observation time. If $dot(a)_(*) eq.not 0$, differentiation gives $dot.double(a)_(*) = 0$. If $dot(a)_(*) = 0$, the speed vanishes throughout the neighbourhood, again giving $dot.double(a)_(*) = 0$. This includes the static case. See the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L179")[two speed cases].

#strong[Step 2. Radial derivative.] Evaluate all quantities at $t_(*)$. Finiteness gives

$ f_x^2 = 1 + dot(a)^2 f^2 - frac(2 G m, a f) \, #h(2em) frac(2 G m, a f) arrow.r 0 . $

Hence $f_x^2 > 1 \/ 2$ on a tail. Since $f arrow.r oo$, for each point on this tail there is a later point with larger value. The mean value theorem gives $f_x > 0$ somewhere between them. The derivative is continuous and has no zero on the tail, so $f_x > 0$ throughout it. See the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L142")[orientation proof].

The first step compares nearby times. The second uses only a single mass limit and spatial regularity. Neither assumes a mass sign or an outward orientation of the profile.
]

#pagebreak()

// D.7.1　The ratio and product of mass and radius
#sheet(13.15pt,10.2pt,18.6pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== D.7.1　The ratio and product of mass and radius
]
#strong[Step 3. Null directions.] At $t_(*)$ write

$ R = a f \, #h(2em) A = dot(a)^2 f - f_(x x) \, #h(2em) B = 1 + dot(a)^2 f^2 - f_x^2 . $

Here $A \, B$ are local abbreviations. Set $dot.double(a) = 0$ in the tensor of D.3. Its #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L78")[radial] and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L214")[tangential] contractions give

$ cal(N)_r = frac(2 A, a^2 f) \, #h(2em) cal(N)_theta = frac(f A + B, a^2 f^2) . $

Since $m = R B \/ \( 2 G \)$ and $B_x = 2 f_x A$, differentiation with two different radius weights gives

$ partial_x \( m \/ R \) = frac(a^2 f f_x, 2 G) cal(N)_r \, #h(2em) partial_x \( m R \) = frac(a^4 f^3 f_x, G) cal(N)_theta . $

Both coefficients are strictly positive on a tail. See the derivatives of the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L95")[ratio] and the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L231")[product].

#strong[Step 4. Limits.] If $cal(N)_r gt.eq 0$, then $m \/ R$ is nondecreasing on a tail. Since $m$ has a finite limit and $R arrow.r oo$, the ratio tends to zero. It must therefore be nonpositive on that tail, giving $E_(*) lt.eq 0$. This proves the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L200")[radial bound].

If $cal(N)_theta gt.eq 0$, then $m R$ is nondecreasing on a tail. Fix a point $x_0$ there. We have

$ m \( x \) gt.eq frac(m \( x_0 \) R \( x_0 \), R \( x \)) arrow.r 0 #h(2em) \( x arrow.r oo \) . $

Thus $E_(*) gt.eq 0$. See the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L251")[tangential bound]. Combine both bounds, then apply D.6 to any time with positive scale and a finite mass limit. The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L287")[result across times] is

#identity[$ E \( t \) = frac(a \( t \), a \( t_(*) \)) E_(*) = 0 . $]

The radial condition alone excludes a positive finite limit even for constant scale. Static clusters in Section 12 allow a radially varying clock rate. Here we use a common proper time, a fixed profile and an unbounded end. A closed slice has no such end.
]

#pagebreak()

// D.7.2　Three mass signs at the same expansion speed
#sheet(13.15pt,10.2pt,18.6pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== D.7.2　Three mass signs at the same expansion speed
]
Take $a \( t \) = t > 0$, $b in bb(R)$ and $y = e^(- x)$. On a spherical exterior use

$ f \( x \) = e^x - y \/ 4 + b y^2 \, #h(2em) f_x = e^x + y \/ 4 - 2 b y^2 \, #h(2em) f_(x x) = f + 3 b y^2 . $

The #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L27")[first] and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L34")[second derivatives] give an exterior with $f \, f_x > 0$ and $f arrow.r oo$. See #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L42")[unbounded growth] and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L46")[regularity].

#strong[Determine the mass.] Substitute into D.6 and collect powers of $y$ to obtain

$ m = frac(t, 2 G) \( 1 - y^2 \/ 4 + b y^3 \) \( 6 b + b y^2 \/ 2 - 3 b^2 y^3 \) \, #h(2em) E \( t \) = frac(3 b t, G) . $

Every $b$ gives a finite limit. See the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L51")[finite-sphere identity] and the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L63")[limit].

#strong[Test the two conditions.] Substitution into the contractions in D.7.1 gives

$ cal(N)_r = frac(- 6 b y^2, t^2 f) \, #h(2em) cal(N)_theta = frac(b y \( 3 + 5 y^2 \/ 4 - 6 b y^3 \), t^2 f^2) . $

The parenthesis tends to $3$. On a tail the radial condition is equivalent to $b lt.eq 0$ and the tangential one to $b gt.eq 0$. See the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L72")[contractions], #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L92")[sign tests] and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L113")[family theorem].

#figure(
  align(center)[#table(
    columns: (0.88fr,1fr,1.16fr,1.7fr),
    align: (auto,auto,auto,auto,),
    table.header([Parameter], [Radial test], [Tangential test], [End mass],),

    [$b > 0$], [Negative], [Positive], [Positive, increasing],
    [$b = 0$], [Zero], [Zero], [Identically zero],
    [$b < 0$], [Positive], [Negative], [Negative, decreasing],
  )]
  , kind: table
  )

The middle row can be checked pointwise. At $b = 0$ the mass and the Einstein tensor vanish at every regular sphere, with $dot(a) = 1$. See the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L125")[vacuum example].

Finiteness and both null conditions are compatible, and zero end mass allows a varying scale. These examples specify only an exterior. They require no regular centre and assign no total energy to a closed universe.
]

#pagebreak()

// D.8　Both terms can grow on a compact isolated space
#sheet(13.15pt,10.9pt,20pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== D.8　Both terms can grow on a compact isolated space
]
Take spatial topology $S^1 times S^2$ with $z$ of period $2 pi$. For $t \, b > 0$ let

$ d ell_4^2 = - d t^2 + t^2 d z^2 + b^2 d Omega^2 . $

Space is compact without boundary. The change $T = t cosh z$, $Z = t sinh z$ exhibits local flatness in the first two dimensions. Periodic identification in $z$ acts by an isometry. Only the circle expands. See #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L40")[compactness] and the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L50")[local metric identity].

Substituting $N = 1 \, X = t \, Y = b \, f = 1$ in D.3 gives the mixed Einstein tensor $b^(- 2) "diag" \( - 1 \, - 1 \, 0 \, 0 \)$. As in Section 20.2, $epsilon.alt = 1 \/ \( 8 pi G b^2 \)$, longitudinal pressure is $- epsilon.alt$, and transverse pressure and flux vanish. The dominant energy condition holds. Each symmetry sphere has mass $b \/ \( 2 G \)$. A single sphere does not encompass all positions along the circle. See the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DynamicExamples.lean#L49")[metric calculation].

Set $A = 1 \/ \( 3 b^2 \)$ and $B = sqrt(2) \/ \( 3 b^2 \)$. The spatial volume is $V = 8 pi^2 t b^2$. Integration over one period gives

$ D_S \( s \) = V / s^3 phi.alt \( s^2 A \) \, #h(2em) D_O \( s \) = V / s^3 phi.alt \( s^2 B \) . $

For a nonnegative homogeneous intensity $p$ the logarithmic integral equals $kappa V p^(3 \/ 2)$ with $kappa = pi \/ \( 2 sqrt(2) \)$. Thus

$ J_S + J_O = frac(8 pi^2 kappa \( 1 + 2^(3 \/ 4) \), 3 sqrt(3)) t / b . $

At fixed $b$, both kernels are time independent and strictly positive at positive scales. Equal proper lengths contribute equally. The circumference grows in proportion to $t$. Dividing by volume would change the quantity and its mass calibration in Section 15.

Both terms increase strictly at every fixed positive scale, as do their logarithmic integrals. All are finite at finite positive times. See the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L97")[period integral], #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L81")[exact coefficient] and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L146")[strict inequalities]. This rules out universal conservation for the proposed curvature definition.
]

#pagebreak()

// D.9　The same slice can support different energy laws
#sheet(12.85pt,9.2pt,17.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== D.9　The same slice can support different energy laws
]
Use conformal time $eta$ in a closed universe. Write $v = d a \/ d eta$, $w = d v \/ d eta$. Set $N = X = Y = a \( eta \)$ and $f \( chi \) = sin chi$. The round three-sphere gives

$ D_S \( s \; a \) = frac(2 pi^2 a^3 s, a^4 + s^4) \, #h(2em) D_O = 0 \, #h(2em) J_S + J_O = pi^3 / sqrt(2) . $

At fixed $s$, the sums for $a = s$ and $a = 2 s$ are $pi^2$ and $16 pi^2 \/ 17$. See the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DynamicExamples.lean#L89")[local projections], #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L25")[log integrals] and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L40")[fixed-probe test].

All the field equations of D.3 reduce to the following pair \[23\].

$ 3 \( v^2 + a^2 \) = 8 pi G epsilon.alt a^4 \, #h(2em) v^2 - 2 a w - a^2 = 8 pi G p a^4 . $

Fix maximum radius $L$. Put $E_(upright(m a t)) = 2 pi^2 a^3 epsilon.alt$ and $E_L = 3 pi L \/ \( 4 G \)$. Differentiation and substitution verify the two solutions

$ p = 0 : quad & a = L \( 1 - cos eta \) \/ 2 \, quad E_(upright(m a t)) = E_L \,\ p = epsilon.alt \/ 3 : quad & a = L sin eta \, quad E_(upright(m a t)) = E_L thin L \/ a . $

The densities satisfy $8 pi G epsilon.alt = 3 L \/ a^3$ and $8 pi G epsilon.alt = 3 L^2 \/ a^4$, respectively. Both panels use the same unit of length.

#graphic("figures/size.svg")[Figure 19　Left, probe length on two round slices. Right, matter energy versus physical radius for dust and radiation. Dots mark one half on each horizontal axis.]

Both solutions obey $d E_(upright(m a t)) = - p thin d \( 2 pi^2 a^3 \)$. Pressure work accounts for the difference. See the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/DynamicExamples.lean#L122")[metric equations], #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L70")[dust], #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L90")[radiation] and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L116")[work identity].
]

#pagebreak()

// D.10　Equal readings and conservation along a trajectory
#sheet(13.15pt,10.9pt,20pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== D.10　Equal readings and conservation along a trajectory
]
#strong[Degeneracy on closed slices.] Fix a comoving sphere $chi$. D.4 and the first field equation of D.9 give

$ R = a sin chi \, #h(2em) m = frac(R, 2 G) (1 + frac(v^2 sin^2 chi - a^2 cos^2 chi, a^2)) = frac(4 pi, 3) epsilon.alt R^3 . $

Take $eta = pi \/ 2$ for dust and $eta = pi \/ 6$ for radiation. Both solutions are expanding at radius $a = L \/ 2$. Their full spatial curves agree pointwise. Radiation has twice the matter energy and twice the sphere mass at $chi = pi \/ 2$. By D.1 even radius and both curves together fail to determine either quantity across these solutions. See the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L136")[mass formula], #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ExpandingExamples.lean#L24")[metric comparison] and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L177")[reconstruction obstruction].

#strong[One trajectory.] Consider a noncompact spatially flat radiation solution. In fixed length units take $N = X = Y = eta > 0$ and $f \( x \) = x$. D.3 yields

$ 8 pi G epsilon.alt = 3 \/ eta^4 \, quad p = epsilon.alt \/ 3 \, #h(2em) K_t = K_r = 0 \, #h(2em) m \( eta \, x \) = frac(x^3, 2 G eta) . $

At every time and every positive probe length both components and their logarithmic integrals vanish. Yet the sphere mass at any $x > 0$ decreases strictly in time and diverges as $x arrow.r oo$. See the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ExpandingExamples.lean#L70")[field equations] and #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Gravity/ExpandingExamples.lean#L110")[trajectory counterexample]. A conserved spatial signal guarantees neither a constant sphere mass nor a finite total on the end.

The tests answer different questions. In D.8 a compact space fails conservation of the readings. D.9 compares states and tests uniqueness of reconstruction. Here one noncompact trajectory preserves the readings despite pressure work. This last example does not exhibit a finite global mass that changes in time.

#strong[Conclusion.] Section 15 recovers gravitational energy in static clusters under independent calibration. D.2 tests size proportionality between preparations. D.5--D.7 give mass balance and sign bounds for specified evolving models. Neither the matter integral nor mass on one sphere automatically defines a unique total energy of a closed universe.
]

#pagebreak()

// References　Quantum information and matrices
#sheet(12.8pt,10.9pt,27.3pt,refs:true)[
= References　Quantum information and matrices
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

// References　Gravitation and computation
#sheet(12.55pt,9.3pt,22.3pt,refs:true)[
= References　Gravitation and computation
\[12\] C. W. Misner and D. H. Sharp. Relativistic equations for adiabatic, spherically symmetric gravitational collapse. #link("https://doi.org/10.1103/PhysRev.136.B571")[Physical Review 136, B571--B576 (1964)].

\[13\] S. A. Hayward. Gravitational energy in spherical symmetry. #link("https://doi.org/10.1103/PhysRevD.53.1938")[Physical Review D 53, 1938--1949 (1996)].

\[14\] L. B. Szabados. Quasi-local energy-momentum and angular momentum in general relativity. #link("https://doi.org/10.12942/lrr-2009-4")[Living Reviews in Relativity 12, 4 (2009)].

\[15\] A. Einstein. On a stationary system with spherical symmetry consisting of many gravitating masses. #link("https://doi.org/10.2307/1968902")[Annals of Mathematics 40, 922--936 (1939)].

\[16\] K. Lake. Galactic halos are Einstein clusters of WIMPs. #link("https://arxiv.org/abs/gr-qc/0607057")[arXiv:gr-qc/0607057 (2006)].

\[17\] T. Rothman, G. F. R. Ellis and J. Murugan. Holonomy in the Schwarzschild-Droste geometry. #link("https://doi.org/10.1088/0264-9381/18/7/306")[Classical and Quantum Gravity 18, 1217--1233 (2001)].

\[18\] C. W. F. Everitt et al. Gravity Probe B: Final results of a space experiment to test general relativity. #link("https://doi.org/10.1103/PhysRevLett.106.221101")[Physical Review Letters 106, 221101 (2011)].

== Software and libraries
\[19\] L. de Moura and S. Ullrich. The Lean 4 theorem prover and programming language. #link("https://doi.org/10.1007/978-3-030-79876-5_37")[Automated Deduction -- CADE 28, 625--635 (2021)]. Replay used #link("https://github.com/leanprover/lean4/releases/tag/v4.24.0")[Lean 4.24.0] and #link("https://github.com/leanprover-community/mathlib4/tree/f897ebcf72cd16f89ab4577d0c826cd14afaafc7")[Mathlib 4.24.0].

\[20\] A. Meurer et al. SymPy: Symbolic computing in Python. #link("https://doi.org/10.7717/peerj-cs.103")[PeerJ Computer Science 3, e103 (2017)]. Symbolic checks used #link("https://pypi.org/project/sympy/1.14.0/")[SymPy 1.14.0]. Numerical integration used #link("https://pypi.org/project/mpmath/1.3.0/")[mpmath 1.3.0].

\[21\] Lean proofs accompanying this article. #link("https://github.com/beiyu252/papers/tree/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal")[Archived sources and kernel replay driver], revision e9792573447c, 27 December 2026.

== Further reading for Appendix D
\[22\] A. K. Ekert, C. Moura Alves, D. K. L. Oi, M. Horodecki, P. Horodecki and L. C. Kwek. Direct estimations of linear and nonlinear functionals of a quantum state. #link("https://doi.org/10.1103/PhysRevLett.88.217901")[Physical Review Letters 88, 217901 (2002)].

\[23\] S. M. Carroll. Lecture notes on general relativity. #link("https://arxiv.org/abs/gr-qc/9712019")[arXiv:gr-qc/9712019 (1997)], §8.
]

#pagebreak()

// References　Prediction and gravitational dynamics
#sheet(13.3pt,13.2pt,32.4pt,refs:true)[
= References　Prediction and gravitational dynamics
== Binary experiments and quantum estimation
\[24\] M. D. Reid and R. C. Williamson. Information, divergence and risk for binary experiments. #link("https://jmlr.org/papers/v12/reid11a.html")[Journal of Machine Learning Research 12, 731--817 (2011)].

\[25\] S. D. Personick. Application of quantum estimation theory to analog communication over quantum channels. #link("https://doi.org/10.1109/TIT.1971.1054643")[IEEE Transactions on Information Theory 17, 240--246 (1971)].

\[26\] S. L. Braunstein and C. M. Caves. Statistical distance and the geometry of quantum states. #link("https://doi.org/10.1103/PhysRevLett.72.3439")[Physical Review Letters 72, 3439--3443 (1994)].

== Cauchy data, surface mass and cosmological models
\[27\] Y. Choquet-Bruhat and R. Geroch. Global aspects of the Cauchy problem in general relativity. #link("https://doi.org/10.1007/BF01645389")[Communications in Mathematical Physics 14, 329--335 (1969)].

\[28\] S. W. Hawking. Gravitational radiation in an expanding universe. #link("https://doi.org/10.1063/1.1664615")[Journal of Mathematical Physics 9, 598--604 (1968)].

\[29\] H. Andréasson. The Einstein--Vlasov system/kinetic theory. #link("https://doi.org/10.12942/lrr-2011-4")[Living Reviews in Relativity 14, 4 (2011)].

\[30\] G. F. R. Ellis and M. S. Madsen. Exact scalar field cosmologies. #link("https://doi.org/10.1088/0264-9381/8/4/012")[Classical and Quantum Gravity 8, 667--676 (1991)].
]

#pagebreak()

// References　Slice conditions and surface masses
#sheet(13.35pt,12.7pt,26.9pt,refs:true)[
= References　Slice conditions and surface masses
== The time-slice condition in local algebra
\[31\] R. Brunetti, K. Fredenhagen and R. Verch. The generally covariant locality principle -- A new paradigm for local quantum field theory. #link("https://doi.org/10.1007/s00220-003-0815-7")[Communications in Mathematical Physics 237, 31--68 (2003)].

Equation (66) tests mean-square approximation for each state of a specified history algebra. The time-slice axiom of \[31\] concerns algebra maps induced by causal embeddings. Section 35 discusses the relationship and the difference in quantifiers.

== Choices of gravitational surface quantities
\[32\] S. A. Hayward. Quasilocal gravitational energy. #link("https://doi.org/10.1103/PhysRevD.49.831")[Physical Review D 49, 831--839 (1994)].

\[33\] M.-T. Wang and S.-T. Yau. Quasilocal mass in general relativity. #link("https://doi.org/10.1103/PhysRevLett.102.021101")[Physical Review Letters 102, 021101 (2009)].

\[34\] R. J. Epp. Angular momentum and an invariant quasilocal energy in general relativity. #link("https://doi.org/10.1103/PhysRevD.62.124018")[Physical Review D 62, 124018 (2000)].

Sections 37--38 compare (73) and (80) with \[28\] and \[32\]. References \[33\] and \[34\] consider other reference geometries and calibrations. Equation (84) separately prescribes how to aggregate readings from multiple surfaces.
]

#pagebreak()

// References　Extension and surface estimates
#sheet(13.35pt,12.7pt,26.9pt,refs:true)[
= References　Extension and surface estimates
== From order bounds to states
\[35\] J. B. Conway. #emph[A Course in Functional Analysis]. 2nd ed. #link("https://doi.org/10.1007/978-1-4757-4383-8")[Graduate Texts in Mathematics 96, Springer (1990)].

Reference \[35\] gives background on extending linear functionals and on operator algebras. Equation (134) in Section 44 specifies the cone in a product space. The Lean proof of Theorem 36 leads to the #link("https://github.com/beiyu252/papers/blob/e9792573447c3a8f91d0c865d3018624ddf43a16/symmetry-order/verification/formal/SymmetryOrder/Rate/Margin.lean#L88")[positive extension step].

== From volume to area
\[36\] R. Osserman. The isoperimetric inequality. #link("https://doi.org/10.1090/S0002-9904-1978-14553-4")[Bulletin of the American Mathematical Society 84, 1182--1238 (1978)].

\[37\] J. M. Lee. #emph[Introduction to Smooth Manifolds]. 2nd ed. #link("https://doi.org/10.1007/978-1-4419-9982-5")[Graduate Texts in Mathematics 218, Springer (2013)].

Section 46 needs only an area bound sharp at half volume. Reference \[36\] surveys isoperimetric problems. The tubular neighborhood theorem in \[37\] supports the use of signed distance coordinates near a smooth boundary. The text computes the constant from random geodesics.
]
