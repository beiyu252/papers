// Standalone manuscript for Typst 0.15.2 with the thirty-seven local SVG figures.
// Lean declaration links target proof revision 12e26e8b98e5.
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
  else if n <= 151 {if zh [方向与隔离] else [Directions and isolation]}
  else if n <= 153 {if zh [同一过去] else [Identical pasts]}
  else if n <= 156 {if zh [逐层响应] else [Response bounds]}
  else if n <= 159 {if zh [历史态] else [History states]}
  else if n <= 161 {if zh [六条轴线] else [Six axes]}
  else if n <= 164 {if zh [方向称序信息] else [Directional gains]}
  else if n <= 167 {if zh [含引力的总量] else [Gravity and totals]}
  else if n <= 170 {if zh [量子方向测量] else [Quantum measurements]}
  else if n <= 172 {if zh [量子反演] else [Quantum inversion]}
  else if n <= 174 {if zh [霍普夫扫描] else [Hopf sweeps]}
  else if n <= 177 {if zh [真空输运] else [Vacuum transport]}
  else if n <= 180 {if zh [真空反例] else [Vacuum tests]}
  else if n <= 182 {if zh [物质与引力] else [Matter and gravity]}
  else if n <= 184 {if zh [耦合输运] else [Coupled transport]}
  else if n <= 186 {if zh [静态闭宇宙] else [Static closed universe]}
  else if n <= 188 {if zh [空间无穷远] else [Spatial infinity]}
  else if n <= 191 {if zh [总量变化率] else [Power and extrema]}
  else if n <= 196 {if zh [时间反演] else [Temporal inversion]}
  else if n <= 197 {if zh [结论] else [Conclusions]}
  else if n <= 240 {if zh [附录与复验] else [Appendices]}
  else if n <= 252 {if zh [测量与系统尺寸] else [Measurement and size]}
  else if n <= 270 {if zh [三轴真空与测量精度] else [Triaxial vacuum and precision]}
  else if n <= 283 {if zh [三轴真空的形式化] else [Triaxial proofs]}
  else if n <= 292 {if zh [非线性读数与隔离] else [Nonlinear readings and isolation]}
  else if n <= 303 {if zh [体积标定与演化] else [Volume calibration and dynamics]}
  else if n <= 310 {if zh [算符标定] else [Operator calibration]}
  else if n <= 319 {if zh [球面与体积] else [Spheres and volumes]}
  else if n <= 323 {if zh [真空中的标尺] else [Rulers in vacuum]}
  else if n <= 331 {if zh [有源区与整体质量] else [Sources and total mass]}
  else if n <= 352 {if zh [附录 F 的形式化] else [Proofs for Appendix F]}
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
    #if zh [预印本　·　第 5.2 版　·　2026 年 12 月 28 日] else [Preprint　·　Version 5.2　·　28 December 2026]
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
#let guide() = block(width:100%, above:16pt)[
  #set par(justify:false,leading:5pt)
  #set text(font:sans,size:9.1pt,fill:gray)
  #line(length:100%,stroke:0.52pt+linecol)
  #v(4pt)
  #link(<rates>)[#if zh [变化率] else [Rates]　65]
  #h(1fr)
  #link(<directions>)[#if zh [剪切] else [Shear]　162]
  #h(1fr)
  #link(<newenergy>)[#if zh [能量] else [Energy]　166]
  #h(1fr)
  #link(<cosmos>)[#if zh [闭宇宙] else [Cosmos]　184]
  #h(1fr)
  #link(<proofs>)[#if zh [证明] else [Proofs]　199]
  #h(1fr)
  #link(<kasner>)[#if zh [三轴] else [Kasner]　253]
  #h(1fr)
  #link(<intrinsic>)[#if zh [非线性] else [Gains]　284]
]

#let leanfrag(t, tight:false) = block(width:100%,above:11pt,below:12pt,breakable:false,fill:rgb("#f1f5f6"),
    stroke:(left:1pt+linecol),inset:(x:9pt,y:9pt))[
  #set par(leading:if tight {5.55pt} else {4.9pt},justify:false)
  #show raw: set text(font:("Consolas","DejaVu Sans Mono","New Computer Modern Math","Cambria Math"),
    size:if tight {8.55pt} else {9.18pt},fill:deep,ligatures:false)
  #t]

#let excerpt(t,fs:9.45pt) = block(width:100%,above:16pt,below:16pt,breakable:false,fill:rgb("#f1f5f6"),
    stroke:(left:1pt+linecol),inset:(x:9pt,y:12pt))[
  #set par(leading:8.65pt,justify:false)
  #show raw: set text(font:("Consolas","DejaVu Sans Mono","New Computer Modern Math","Cambria Math"),
    size:fs,fill:deep,ligatures:false)
  #t]

// Symmetry–order conservation, gravitational mass and spatial scale
#sheet(12.8pt,8.55pt,15pt)[
#head[Symmetry--order conservation, gravitational mass and spatial scale]
#deck[Nonlinear directional measurements and physical isolation]

#version[Preprint · Version 5.2 · 28 December 2026 · Not peer reviewed]

== Abstract
For a pair of preparations we measure symmetry gain $S$ and residual order gain $O$ by reductions in squared prediction loss. Combine the rate tensor $H$ with the spatial curvature matrix $C$. In common units the six-axis experiment at zero added bias gives, for $B = C + "cof" H$,

#identity[$ S = frac(I, 1 + D) \, quad O = frac(I D, 1 + D) \, quad D = \( "tr" B \)^2 + 6 / 5 norm("dev" B)_F^2 . $]

The sum $I$ is conserved between slices that recover history preparations. We derive conditions from multiscale response and quantum output tests. In a closed universe two smooth histories share their entire past. Boundary closure alone is insufficient.

An independent balance experiment calibrates a volume reading. All volume-preserving scans on a slice agree. Fixed lengths in every direction imply conservation of the finite total. In dynamics, products of principal rates enter alongside curvature. We assume neither time translation symmetry nor energy conservation.

For spherical bodies with a regular centre and vacuum exterior, field equations and local signs give finite gravitational mass. Gain conservation permits recovery from a stored sum, one current symmetry reading and an areal radius. On a round three-sphere even the best positive additive fit to all cap masses has worst relative error about 40.41%. Gain conservation alone selects no universal physical energy.

#strong[Keywords]　symmetry and order　histories　shear　quantum measurement　quasi-local mass

#guide()
]

#pagebreak()

// 1　Questions and context
#sheet(12.45pt,8.55pt,14.85pt)[
= 1　Questions and context
Rotation averaging removes directional dependence. Phase averaging erases coherence while preserving diagonal entries. Do the retained and discarded components have complementary intensities? Can a few input states certify conservation for a whole physical process? For spatial curvature, how much can the scale dependence of those intensities tell us about gravitational energy?

== 1.1　Terminology and related work
“Symmetry” denotes the structure retained by averaging over a chosen group. “Order” measures departure from that symmetry. The term carries no implication of decreasing thermodynamic entropy. Changing the group generally alters both components, whereas their sum depends only on the original signal. Purity, group averaging and asymmetry measures have a substantial literature \[1--3\]. We use “symmetry--order conservation” for a dynamical assertion under stated conditions. The decomposition alone contains no time information.

The use of a few states to characterize a quantum gate has precedents. Reich, Gualdi and Koch studied target gates \[4\]. Goerz, Reich and Koch used three inputs in dissipative control \[5\]. Mayer and Knill bounded process fidelity from state fidelities \[6\], and Wallman et al. used purity to characterize the unitarity of noise \[7\]. We retain the design with a nondegenerate mixed state, a coherent state and the maximally mixed state. We compare a single scalar before and after the map on each input without specifying a target gate. The questions concern the admissible parameter range and error exponents. These tests do not identify the implementing unitary.

General relativity distinguishes quasi-local mass, boundary energy and global quantities on closed universes \[12--14\]. We compare structural information with the Misner--Sharp mass in spherical symmetry. The calculation uses neither a canonical Hamiltonian, a net gravitational flux nor scattering of distant light.

== 1.2　Scope and conventions
In Part I, completely positive trace-preserving maps include noisy processes to be tested. In the geometric part we use signature $\( - \, + \, + \, + \)$, set the speed of light to one and write $G$ for Newton\'s constant. In Part I, $c$ is the detector response parameter. A fixed space means that proper lengths in every spatial direction are fixed in common material coordinates. Local clock rates may vary with time.

An isolated whole includes the relevant matter and gravity, with no external inputs or interactions across the system boundary. This includes a whole space without boundary. Finiteness of mass is deliberately left open.

Sections 22--32 define the parts by prediction. Sections 33--54 add spatial rates. Sections 55--73 derive history identification from internal coupling and use directions and shear to measure gravitational totals. Appendix D distinguishes probe length, body size and expansion. Appendix E tests complete time records and precision in triaxial vacuum. Appendix F tests isolation, scanning and mass calibration using cofactors of the rate tensor.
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

#strong[Uniqueness of the operator.] For $c gt.eq 0$, assign the scalar $\( 1 + c p^2 \)^(- 1 \/ 2)$ to each eigenspace. This gives a positive solution $B$ of $B^2 \( I + c A^2 \) = I$. Any positive solution commutes with its square and takes the same positive square root on each spectral subspace. Thus $B$ is unique. Both $Y_c = A B$ and $A^(3 \/ 2)$ are independent of coordinates. See #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Quantum/CompactOperator.lean#L85")[compactness], #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Quantum/InverseRoot.lean#L116")[uniqueness of the positive root] and the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Quantum/DensityTheorem.lean#L30")[operator theorem].

#strong[Strong continuity.] Represent a Hilbert--Schmidt operator $T$ by its square-summable columns $\( T b_j \)_j$. Parseval\'s identity and interchange of two nonnegative sums show that adjoints, change of basis and unitary conjugation preserve the squared column norm. Strong continuity of $U_g$ makes every $U_g T U_g^dagger b_j$ continuous. Finite-column approximation gives weak continuity in the column space. Strong continuity follows from

$ norm(V_g T - V_h T)_2^2 = 2 norm(T)_2^2 - 2 "Re" chevron.l V_g T \, V_h T chevron.r_2 . $

We can now integrate in the column space and apply the result to any vector. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Quantum/StrongContinuity.lean#L78")[continuity proof] and the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Quantum/HaarSignal.lean#L69")[Haar theorem] connect this construction to Eqs. (1) and (2). The result holds without a fixed finite-dimensional truncation.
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

For each $c > 4 \/ 3$ a qubit channel and a choice of Eq. (5) satisfy the first condition but violate the second. Thus $\[ 0 \, 4 \/ 3 \]$ is the exact range valid uniformly over these designs. See the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L107")[Lean test] and the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Quantum/ExtensionProof.lean#L72")[proof in an arbitrary orthonormal basis].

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

Our diamond norm has no factor of $1 \/ 2$. It is the supremum of the induced trace norm over arbitrary finite ancillas \[10\]. The result takes bounds on the three errors as given. It does not include the statistical cost of estimating a spectral function from finitely many copies. The constants depend on dimension and spectral gap. For a small gap the bound may reduce to 2. See the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L114")[Lean error theorem] and the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Quantum/Diamond.lean#L91")[proof of Eq. (12)].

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

The infinite superposition is still normalizable and has infinite mean excitation. Only measured energy differences enter. The ground state of this device supplies no absolute zero for the universe. See the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Quantum/FunctionalCalculus.lean#L116")[two-level example] and the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Quantum/Pure.lean#L114")[unbounded excitation example].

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
Write $D = D_S + D_O$. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Intensity.lean#L98")[pointwise identity] and its #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ConservedSignal.lean#L27")[integrated form] allow direct accumulation of the squared response norm without storing both curves. If the spatial metric is fixed in material coordinates, so are $A \, B$ and the proper volume element. Every finite reading and any finite $J_S + J_O$ are then constant. For divergent integrals we have equality only in the extended reals. The bounded encoding $H \( v \) = v \/ \( 1 + v \)$, $H \( oo \) = 1$ is exactly invertible, although finite precision near saturation makes tail sizes hard to resolve.
]

#pagebreak()

// 12　Metric and matter assumptions
#sheet(12.9pt,9.4pt,17pt)[
= 12　Metric and matter assumptions
Begin with data at one time. Let $G > 0$, with zero cosmological constant, spherical symmetry and zero shift. Use radial proper distance $xi$ and areal radius $r$ defined by sphere area $4 pi r^2$. Allow a positive lapse $N$ that varies in space and time.

$ d ell_4^2 = - N \( t \, xi \)^2 d t^2 + d xi^2 + r \( xi \)^2 d Omega^2 . $

#strong[Inputs.] The proper radial coordinate runs over $\[ 0 \, oo \)$. At the center $r \( 0 \) = 0$ and $q \( 0 \) = 1$, where $q = d r \/ d xi$. Both functions are continuous. On the positive half-line require $r > 0$, $q > 0$ and $q^2 > 2 \/ 3$, with the local differentiability used below. The matter density satisfies $epsilon.alt gt.eq 0$. The normal and radial field equations are $G_(n n) = 8 pi G epsilon.alt$ and $G_11 = 0$. We assume no finite volume integral, asymptotic flatness or timelike Killing field.

Lean expresses $q$ as a continuously differentiable function of $x = r^3$ on $x > 0$. Frame calculations also use local differentiability of $N$ and its radial logarithmic derivative. The slope bound and the mean value theorem make $r$ strictly increasing and unbounded. Continuity then gives every positive radius, allowing a global change of radial variable. See #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/EinsteinInput.lean#L64")[coverage] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/MeasuredMetric.lean#L62")[coordinate agreement].

== 12.1　Local curvature determines a mass profile
Within each chart the spatial coefficients are independent of chart time, so the extrinsic curvature vanishes. The torsion-free metric connection gives tangential and radial sectional curvatures $k_T = \( 1 - q^2 \) \/ r^2$ and $k_R = - \( d q \/ d xi \) \/ r$. The normal field equation and differentiation give

#numberedeq("20")[$ 8 pi G epsilon.alt = k_T + 2 k_R = 3 A \, #h(2em) m = frac(r^3 k_T, 2 G) \, #h(2em) frac(d m, d xi) = 4 pi r^2 q epsilon.alt . $]

This is the Misner--Sharp mass in this geometry \[12, 13\]. The derivative also follows from $m = r \( 1 - q^2 \) \/ \( 2 G \)$. A prime will now denote differentiation with respect to $r$, so $m' = 4 pi r^2 epsilon.alt$. Substitution of the principal values $k_T \, k_R \, k_R$ into Eq. (17) yields

#numberedeq("21")[$ A = frac(2 G m', 3 r^2) \, #h(2em) B = sqrt(2) thin G lr(|m / r^3 - frac(m', 3 r^2)|) \, #h(2em) r k'_T = 3 \( A - k_T \) . $]

Both the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/MetricCurvature.lean#L92")[curvature] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/MetricCurvature.lean#L103")[Einstein tensor] calculations differentiate the metric coefficients. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ProperVolume.lean#L74")[mass derivative] follows from the component equations. At this point $m$ is a geometric quantity on a sphere. Section 13 establishes its relation to an independently calibrated reading.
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

Since $v^2 < 1 \/ 4$, the dominant energy condition holds. Nonnegative density is a matter assumption. Positivity of an information intensity gives no sign for the matter. See the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Orbit.lean#L114")[radial equation], #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Orbit.lean#L51")[transverse pressure] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Realization.lean#L102")[energy condition].

For fixed spatial geometry the right side of Eq. (22) is fixed. Normalize a continuous central clock by $N \( t \, 0 \) = 1$. The difference of $log N$ at two times has zero spatial derivative and zero central value. The mean value theorem gives equality. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Orbit.lean#L156")[central-clock proof] is specific to this model. Energy recovery below does not require this normalization in advance.

== 12.3　Where gravitational binding enters
After angular integration $d V_h = 4 pi r^2 d r \/ q$. In a ball of radius $R$ write $I_R$ for proper matter energy and $B_R$ for the nonnegative magnitude of the binding correction. The subscript distinguishes this integral from the anisotropy $B$.

$ I_R = integral_(r lt.eq R) epsilon.alt thin d V_h \, #h(2em) B_R = integral_(r lt.eq R) \( 1 - q \) epsilon.alt thin d V_h \, #h(2em) m \( R \) = integral_(r lt.eq R) q epsilon.alt thin d V_h . $

The last equality follows from Eq. (20). We have $m \( R \) + B_R = I_R$ and $m \( R \) lt.eq I_R lt.eq m \( R \) \/ q_(*)$. All three are finite on finite balls. Monotone convergence as $R arrow.r oo$ gives

$ E + B_(upright(b i n d)) = E_(upright(p r o p)) \, #h(2em) E lt.eq E_(upright(p r o p)) lt.eq q_(*)^(- 1) E \, #h(2em) E = lim_(R arrow.r oo) m \( R \) . $

Nonnegative addition remains valid even for infinite values. Subtract only once $E$ is finite. Gravity then contributes $- B_(upright(b i n d))$ relative to the proper matter sum. This is a global relation on the specified slices and requires no prescription for a local gravitational energy density in general spacetimes. See the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteBall.lean#L60")[finite ball] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ProperVolume.lean#L71")[whole-space identity].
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

The Lean proofs of the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Gyroscope.lean#L69")[phase rate], #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Gyroscope.lean#L94")[complete turn] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Gyroscope.lean#L113")[existence of a trajectory] check the differential equation, accumulated angle and realizability separately. A final orientation measured only modulo $2 pi$ is outside this protocol.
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

The comparison uses independently prepared solutions. The preparation parameter $L$ carries no assumption of mass conservation along a time evolution. See the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Experiment.lean#L30")[construction of standards], #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Standards.lean#L97")[inertial bounds], #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Calibration.lean#L56")[positive-mass calibration], #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Calibration.lean#L63")[zero point] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Experiment.lean#L159")[existence of an instrument]. This calibrates readings at finite positions. A rule for extending them to an entire space is still needed.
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

The definition uses no $D$, matter volume integral or conservation in time. One must establish existence of arrangements to avoid a vacuous universal quantifier. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L45")[existence theorem] supplies one at every positive distance. By #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DirectReadings.lean#L73")[station equivalence] and Eqs. (20), (23) and (30), every admissible reading equals the same $m \( r \( xi \) \)$. Consequently

$ cal(R)_t \( M \) quad arrow.l.r.double quad M gt.eq 0 quad and quad E_t = M < oo . $

Here $E_t$ is the extended nonnegative integral of Section 12.3. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L74")[real reading theorem] follows by uniqueness of limits. If $E_t = + oo$, every arrangement diverges to positive infinity and none gives a real value.

== 13.3　Endpoint terms and measurement conditions
Let $cal(A)$ be the action. Along a variation $z_lambda$ add the endpoint difference $F \( b \( z_lambda \) \) - F \( a \( z_lambda \) \)$. If both endpoints are fixed in a neighborhood of $lambda = 0$, the added term is constant and

$ frac(d, d lambda)\|_0 \[ cal(A) \( z_lambda \) + F \( b \( z_lambda \) \) - F \( a \( z_lambda \) \) \] = frac(d, d lambda)\|_0 cal(A) \( z_lambda \) . $

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Conservation.lean#L24")[variation lemma] proves equivalence of having any given derivative on the two sides. For a fixed physical solution and fixed physical boundary conditions the local geometry, standards and readings are unchanged. This argument excludes changes of physical boundary conditions. The energy zero comes from the experimental calibration.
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

#strong[Proof structure.] #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Operational.lean#L55")[Agreement of the four readings] combines the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalStation.lean#L113")[station limit], #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Tonelli.lean#L155")[weighted integral] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Tonelli.lean#L208")[scale limits]. Sections 14.2 and 15.1 prove the finite and unbounded cases respectively. Everything to this point concerns a single time. No comparison of energies across times has been used.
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

If $M = 0$, the profile vanishes identically. Restoring the factor gives $lim s D_O = 2 sqrt(2) pi^2 G M \/ 3$. See the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Finite.lean#L191")[vanishing correction], #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Finite.lean#L39")[kernel integral] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Finite.lean#L119")[reference limit].

== 14.3　Why measuring the sum suffices
For finite mass, $A gt.eq 0$, $q gt.eq q_(*)$ and Section 14.1 imply that $A$ is integrable in proper volume. Pointwise, $s^(- 2) Phi \( s^2 A \) arrow.r 0$ with majorant $A \/ 2$, so $s D_S \( s \) arrow.r 0$. This #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Finite.lean#L164")[vanishing invariant term] gives the same large-scale coefficient for the total and the order term. If $M$ is unbounded, it will suffice to prove $s D_O \( s \) arrow.r oo$, since adding the nonnegative invariant term preserves this limit.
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

#strong[Formal detail.] Lean lets $T$ grow with $k$, avoiding an estimate of the precise last crossing. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Unbounded.lean#L78")[last crossing] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Unbounded.lean#L127")[integral lower bound] use finite intervals. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Unbounded.lean#L152")[divergence proof] passes to a nonnegative extended integral. This avoids interpreting a default integral value for a nonintegrable real function as a physical reading.
]

#pagebreak()

// 15.2　Finiteness, nonzero readings and spatial distribution
#sheet(13.1pt,10.3pt,18.4pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 15.2　Finiteness, nonzero readings and spatial distribution
]
From $q_(*) < q lt.eq 1$ and Theorem 4, without an exterior boundary condition,

#numberedeq("25")[$ M < oo quad arrow.l.r.double quad integral_0^oo D_S \( s \) thin d s < oo quad arrow.l.r.double quad D_O \( s \) = O \( s^(- 1) \) quad \( s arrow.r oo \) . $]

The total version of Eq. (24) adds the equivalent test $D \( s \) = O \( s^(- 1) \)$. Write $cal(B) \( D \)$ for this tail condition. There exist $s_0 > 0$ and finite $b$ such that whenever $s gt.eq s_0$, $s D \( s \) lt.eq b$. A finite limit is eventually bounded. Conversely, Section 15.1 implies divergence of the scaled reading whenever mass is unbounded. See the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Operational.lean#L70")[finiteness tests].

#strong[Constraints across scales.] For $0 < s lt.eq t$, compare the pointwise responses in Eq. (3) first and integrate over both channels to get

$ s^3 D \( s \) lt.eq t^3 D \( t \) \, #h(2em) s D \( t \) lt.eq t D \( s \) . $

The first inequality uses monotonicity of $Phi$ on the nonnegative axis. The second uses the decrease of $Phi \( v \) \/ v^2 = 1 \/ \( 1 + v^2 \)$, checking $v = 0$ separately. A zero at any one scale forces zeros at every positive scale. Since density is continuous and nonnegative away from the center, if $epsilon.alt > 0$ somewhere then $A > 0$ on an interval by Eq. (20). This gives a positive reading at every scale. Conversely, if $epsilon.alt = 0$ everywhere, the center gives $m = 0$, so Eq. (21) implies $A = B = 0$. For any prescribed $s_(*) > 0$,

$ D \( s_(*) \) eq.not 0 med arrow.l.r.double med E > 0 med arrow.l.r.double med exists thin xi > 0 \, med epsilon.alt \( xi \) > 0 . $

This tests the sign and allows infinity. Both the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/AcrossScales.lean#L50")[scale constraints] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ConservationTheorem.lean#L29")[visibility test] concern the sum.

#strong[A volume test.] Set $V \( b \) = "Vol" { x : B \( x \) > b }$ and $z = s^(- 2)$. Layer integration gives

$ z / 2 V \( z \) lt.eq s D_O \( s \) = integral_0^oo frac(2 z t thin V \( z t \), \( 1 + t^2 \)^2) thin d t . $

If $J_O < oo$, then $b^(3 \/ 2) V \( b \) lt.eq J_O \/ kappa$ controls large thresholds. Boundedness of $b V \( b \)$ near zero now gives a global bound $b V \( b \) lt.eq C$. Substitution on the right gives $C pi \/ 2$ as an upper bound. Use the left side for the converse. Thus under this hypothesis finiteness of energy is equivalent to $limsup_(b arrow.b 0) b V \( b \) < oo$. See the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Superlevel.lean#L50")[superlevel-set criterion].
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

The outer equalities are single-time results. The middle equality uses only the sum of the two curvature responses in common units. The components need not be conserved separately. No time derivative is exchanged with a limit at infinity. In fact agreement at all sufficiently large scales for each $t$ suffices. See the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ConservedSignal.lean#L68")[proof for the unsplit squared norm].

Section 15.2 equates the reference bound with $E_(t_0) < oo$. Section 13.2 then forces the reported real value to equal this number and supplies at least one instrument arrangement. The nonzero test gives positivity. Section 12.3 ensures finiteness of both terms in the following identity at every time,

$ M = E_(upright(p r o p) \, t) - B_(upright(b i n d) \, t) = integral_(Sigma_t) epsilon.alt_t thin d V_t - integral_(Sigma_t) \( 1 - q_t \) epsilon.alt_t thin d V_t . $

The conserved real number includes the negative binding contribution. No separate conservation law for proper matter energy or binding was imposed. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L58")[metric theorem] gives both extended and real conclusions. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteEnergy.lean#L66")[finite balance identity] justifies subtraction.

#strong[How fixed space provides the premise.] In a common proper-distance coordinate fix $r_t^2 = r_(t_0)^2$. Positive radii give $r_t = r_(t_0)$ and uniqueness of differentiation gives $q_t = q_(t_0)$. The spatial curvature and volume in Eqs. (17) and (18) are fixed, so $D_t = D_(t_0)$. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L35")[static implication] stops here. It uses neither equality of energy nor stationarity of the lapse. For fixed space, Eq. (20) also fixes the enclosed mass directly. The scale argument identifies that same quantity from the observable sum and permits the weaker comparison of Section 15.5.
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

Substitution in the free-motion and transport equations gives a complete turn. Whenever $E > 0$, monotonicity ensures such records at every sufficiently large radius. See #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/OrbitReadings.lean#L34")[connection invariance], #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/OrbitReadings.lean#L68")[trajectory construction] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinLimit.lean#L45")[existence of distant records].

Thus for each $M > 0$, $cal(G) \( M \) arrow.l.r.double forall t \, med cal(R)_t \( M \)$. The reverse direction uses the nonvacuity just proved. The forward direction uses uniqueness of the limit of actual records and Section 15.3. Hence

$ \( exists ! thin M > 0 \, med cal(G) \( M \) \) med arrow.l.r.double med cal(B) \( D_(t_0) \) med and med D_(t_0) \( s_(*) \) eq.not 0 . $

If the tail bound fails, records exist and all diverge. Flat vacuum has no forward free circular turn. Neither case reports a positive real number. See the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinLimit.lean#L90")[complete-turn theorem].

#strong[Realization in coordinate time.] With real time and a continuous normalized central clock, Section 12.2 supplies a common $N \( xi \)$. For any starting time $t_i$ take $t \( tau \) = t_i + Gamma tau \/ N \( xi \)$, which increases strictly. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/TimedOrbit.lean#L93")[coordinate-time theorem] verifies this realization separately.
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

Lean checks #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L98")[sampled conservation], #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L36")[finiteness], #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L78")[stability], the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L155")[error limit] and the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L185")[equality case] separately.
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

Thus $m \( R \) = o \( R \)$. Compactness, orbital speed and precession per revolution tend to zero. This estimate cannot be improved to $m \( R \) = O \( 1 \)$ in general. Time conservation propagates finiteness of a known information integral. The initial value itself still needs to be checked. See the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Tail.lean#L178")[uniform tail], #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Compactness.lean#L73")[compactness decay] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SignalTails.lean#L75")[consequences across times].

== 16.2　Changing the response function
Replace $Phi$ by a measurable nonnegative $L$ satisfying $L \( v \) lt.eq C min \( v^p \, 1 \)$ with $p > 3 \/ 2$. For $0 < nu < 2 p$,

$ integral_0^oo s^(3 - nu) D_(j \, L) \( s \) thin frac(d s, s) = 1 / 2 (integral_0^oo L \( v \) v^(- 1 - nu \/ 2) thin d v) integral_Sigma a_j^(nu \/ 2) thin d V_h . $

Here $D_(j \, L)$ uses $L$ in Eq. (18). Substitute $v = s^2 a_j$ to obtain the formula. The logarithmic scale integral selects $nu = 3$ and the ordinary scale integral selects $nu = 2$. On a space of infinite volume these impose distinct integrability conditions. See the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Detectors.lean#L103")[Mellin integral proof].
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

#strong[One instrument on two metrics.] The integrand bound for Eq. (26) gives $sup_(s > 0) D \( s \) lt.eq \( J_S + J_O \) \/ kappa < oo$. Nevertheless $s D \( s \) arrow.r + oo$. Compare this metric with the finite one in Appendix A.1. Any common calibrated gyroscope admits complete turns at all sufficiently large distances in both. All readings diverge here and tend to $a \/ \( 16 G \)$ there. See the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/MetricExamples.lean#L99")[unbounded metric], #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/CompleteSpace.lean#L39")[spatial completeness] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinExamples.lean#L25")[paired experiments].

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

Here $A \( x_j \)$ denotes the intensity at dimensionless radius $x_j$. In the gaps choose $y_j = 9 R_j$. Then $A \( y_j \) = 0$ and $a^2 B \( y_j \) = O \( y_j^(- 3) \)$. Thus neither local intensity has a limit at infinity. See the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpikesLimit.lean#L67")[two subsequences] and the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpikesLimit.lean#L83")[pointwise counterexample].

== 17.2　Why integrated tails still vanish
On each layer $f'$ is bounded by a constant times $R_j^2$, so both $a^2 A$ and $a^2 B$ are uniformly bounded. Its proper volume is $O \( a^3 R_j^2 h_j \) = O \( a^3 d_j \)$. Since $sum_j d_j = 1$, the layers have finite total contributions to both logarithmic integrals. In the distant gaps the integrals are bounded by a constant times $integral_1^oo x^(- 5 \/ 2) thin d x$. Thus the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Spikes.lean#L106")[all-scale information is finite].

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

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/KillingEquation.lean#L68")[necessary components] follow from the full four-dimensional Killing equation without assuming a spherically symmetric candidate. See also the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/KillingEquation.lean#L98")[direct obstruction], #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Universe.lean#L30")[global space] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedMetric.lean#L74")[metric component equations].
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

Since $Y$ is time independent, $T \( n \, n \) = 3 C_0$ and the mixed normal-spatial components vanish. Along each unit spatial direction the pressure is $Lambda - 3 C_0 = C_0 \( - 3 + 2 \/ N \)$. This gives precisely the stresses needed in Section 18. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Matter.lean#L71")[internal field equations] and the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Stress.lean#L77")[stress variation] are checked separately.

== 18.2　Relation to global calibration
The constrained field and metric are consistent with each other. This tests logical compatibility. We claim neither perturbative stability nor a model of the actual matter content of the universe.

For the uniqueness question alone one may set $delta = 0$, so $N = 1$. With the unconstrained Lagrangian $cal(L) = - a^2 C_0 X$ the same map gives $epsilon.alt = 3 C_0$ and $p = - C_0$. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedCounterexample.lean#L67")[constant-lapse variant] retains the same spatial curvature and information curves. This separates two questions. Does fixed space force time-translation symmetry? Do the available instrument standards select a unique total on the universe?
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

Only when $V_(*) < oo$, add $alpha V_(*)^(1 \/ 3) \/ G$ to the order-channel expression in Eq. (24). Every $alpha > 0$ agrees with all cluster instruments and the flat zero, yet gives a different positive finite value $alpha \( 2 pi^2 \)^(1 \/ 3) a \/ G$ on the sphere. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/CalibrationFreedom.lean#L26")[agreement theorem] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/CalibrationFreedom.lean#L78")[nonuniqueness proof] show that these requirements do not select $alpha$.

#graphic("figures/closed.svg")[Figure 5　Enclosed mass, running maximum and cumulative variation from pole to pole. The curves separate beyond the equator. Ordinates are scaled by G/a.]
]

#pagebreak()

// 20　Limits on sign and spatial convergence
#sheet(13pt,10pt,17.9pt)[
= 20　Limits on sign and spatial convergence
== 20.1　When the matter sign is unrestricted
Flat vacuum has $A = B = m = 0$ and the continuous calibration of Section 13 gives zero. For a nonempty example in a larger stress model take $m = - mu f \( r \)$ with $mu > 0$ and smooth nondecreasing $f$ vanishing near the center and equal to one outside a finite radius. Set $q^2 = 1 - 2 G m \/ r$ and use the first relation in Eq. (22) to determine $N$. The field equations give

$ epsilon.alt = frac(m', 4 pi r^2) \, #h(2em) p_r = 0 \, #h(2em) p_T = frac(epsilon.alt thin G m, 2 \( r - 2 G m \)) . $

This is a smooth anisotropic stress solution with no radial energy flux. Both $J$ values are finite and constant, yet the exterior tidal calibration (30) gives $- mu$. It violates the weak energy condition and cannot be realized by ordinary particles on circular orbits. Excluding it requires a matter restriction. See #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Boundaries.lean#L45")[flat vacuum] and the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Sign.lean#L135")[negative-mass stress solution].

== 20.2　A translation-invariant noncompact system
Take the spacetime metric $- d t^2 + d z^2 + a^2 d Omega^2$, $z in bb(R)$. The principal sectional curvatures are $a^(- 2) \, 0 \, 0$, giving $A = 1 \/ \( 3 a^2 \)$ and $B = sqrt(2) \/ \( 3 a^2 \)$. The field equations give $epsilon.alt = C_0$, $p_z = - C_0$, $p_perp = 0$ with $C_0 = 1 \/ \( 8 pi G a^2 \)$. The angular identity map to the unit two-sphere with $cal(L) = - a^2 C_0 X \/ 2$ realizes this stress. Space is complete and the dominant energy condition holds.

Both intensities are positive constants, so both curves in Eq. (18) are infinite at every positive scale. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/RoundExamples.lean#L69")[complete cylinder] shows that fixed geometry alone does not imply spatial integrability of information.

Every intrinsic local scalar respecting translations is constant along $z$. More generally take a nonnegative translation-invariant measure on space. Split space into $\[ n \, n + 1 \) times S^2$ for $n in bb(Z)$. Every slab has the same measure, so countable additivity forces a total of zero or infinity. Such a #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Matter.lean#L119")[measure] cannot give a finite nonzero total for every fixed space. General nonlocal gravitational energy need not have this additivity.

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

Locality makes $U_k$ open. Every finite prefix extends to a compact-source standard of mass greater than $k$. By correctness this extension belongs to $U_k$, so $U_k$ is dense. The Baire category theorem gives an element common to all $U_k$. Choosing successively later steps gives a subsequence tending to positive infinity. See #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalData.lean#L125")[extension to a standard], #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteObserver.lean#L73")[diagonal selection] and the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteObserver.lean#L87")[proof of Proposition 6].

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

Commutation with the simple-spectrum $D$ forces a diagonal matrix. Commuting also with $P_(+)$, whose entries are all $1 \/ d$, forces equal diagonal entries. Thus every $K_a^dagger K_b$ is scalar. Choose a nonzero $K_a$. Then $K_a^dagger K_a = lambda I$ with $lambda > 0$, so division by $sqrt(lambda)$ gives a unitary. All $K_b$ are multiples of it and trace preservation gives the same unitary conjugation. See #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L101")[Eq. (32)], the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L124")[intertwining relations] and the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L158")[commutant proof].

== 21.5　What the formal proofs establish
The quantum proofs begin with operator and Hilbert basis conditions or with finite complex matrices. For finite channels Lean starts with linearity, complete positivity and trace preservation. It applies the map to half of an unnormalized maximally entangled state, factors the positive matrix and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L63")[constructs a Kraus representation]. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Quantum/ExtensionProof.lean#L72")[dilation proof] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L751")[matrix proof] give separate derivations. The stability proof includes the trace norm estimate with finite ancillas and the supremum over ancilla dimensions.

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

#strong[Reconstruction.] Let $I$ collect arbitrarily many invariant labels and let $L$ be the current system size. A single-valued relation $E = F \( I \, L \)$ exists exactly when any two events with equal inputs give equal target readings. This #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L93")[factorization criterion] leaves the choice of energy experiment open. Section 30 tests the criterion within a single cosmological history.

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

Always predicting zero incurs unit loss. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/States.lean#L39")[mean squared loss] after a measurement is

$ 1 - J \( A \) = 1 / 2 omega_(+) \( \( 1 - A \)^2 \) + 1 / 2 omega_(-) \( \( 1 + A \)^2 \) gt.eq 0 . $

Thus $J$ is the reduction in loss. The expectations can be estimated on independent samples. For noncommuting observables, use separate copies to estimate the cross moment $B \( C \, A \) = mu \( C A + A C \) \/ 2$, or polarize $Q \( C + A \)$.

Explicitly, $2 B \( C \, A \) = Q \( C + A \) - Q \( C \) - Q \( A \)$. The residual gain requires separate estimates of three second moments and a label mean. It does not assign simultaneous values to two noncommuting scores on the same run.

== 23.1　Two independent optimizations
Write $cal(A)$ for the additive group of admissible scores. Choose physically relevant transformations and let $V$ be the subgroup of scores fixed by all of them. Symmetry information is the best gain using those scores. Order information tests the signal left after fitting a symmetric predictor. Define

#numberedeq("34")[$ S_V = sup_(C in V) J \( C \) \, quad O_V = inf_(C in V) sup_(A in cal(A)) { 2 \[ L \( A \) - B \( C \, A \) \] - Q \( A \) } . $]

The outer fit selects a symmetric template. The inner test measures the remaining signal. This #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L70")[residual experiment] requires no prior value of a total. Here “order” is structure missed by the symmetric templates. Directional arrangements or phase coherence may contribute to it. No general monotone relation with thermodynamic entropy is implied.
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

For each $C$, translation is a bijection of the full score space. The inner optimum plus $J \( C \)$ therefore equals $I$. Taking the infimum over templates gives the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L113")[decomposition]. The residual predictor can always choose zero, so its optimal gain is nonnegative. Each term was defined by a separate optimization, and neither optimum needs to be attained. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L115")[bounds] also hold for a quadratic form with null directions.

== 23.3　What finer resolution adds
Suppose a finer measurement enlarges the score class from $V$ to $W$. Restrict the inner search in Eq. (34) to $W$ and call the resulting gain $Delta \( V \, W \)$. The same translation argument gives

#numberedeq("35")[$ S_W = S_V + Delta \( V \, W \) \, quad O_V = O_W + Delta \( V \, W \) \, quad Delta \( V \, W \) gt.eq 0 . $]

Thus $U subset.eq V subset.eq W$ implies $Delta \( U \, W \) = Delta \( U \, V \) + Delta \( V \, W \)$. This is a #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L127")[constraint across scales] when experiments refine one another. The increments along any finite nested chain sum to at most one. The bound does not control how much spatial volume lies far away. Instruments at two arbitrary wavelengths need not be nested. Section 27 treats spatial integration separately.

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

Density in the full space yields $I = norm(d)^2$. On the symmetric class, orthogonality reduces the first optimization to approximation of a projection. Theorem 7 then gives the second value. The Lean #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/Projection.lean#L82")[representation theorem] starts with a dense realization and a continuous linear functional. The preceding paragraph gives the boundedness argument for the quotient construction. The general optimization theorem needs neither of these data.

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

#strong[Proof.] By Eq. (33) a simulated score has at least the gain of the original. Taking a supremum gives the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L136")[processing inequality]. Apply it in the opposite direction and use Theorem 7 to obtain #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L145")[conservation]. The two simulations need not be inverse functions. The proof assumes no invariance of a structural norm.

== 24.1　When simulation is available in only one direction
For any candidate score the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/Risk.lean#L152")[loss decomposes exactly] as

$ I_P - J_Q \( b \) = \[ I_P - J_P \( f \( b \) \) \] + \[ q_Q \( b \) - q_P \( f \( b \) \) \] . $

The first term is the shortfall of the simulated score from the earlier optimum. The second is the extra second moment removed by simulation. Both are nonnegative. Conservation holds exactly when for every $epsilon.alt > 0$ a single candidate makes both terms smaller than $epsilon.alt$. Necessity follows by approaching the later supremum. Conversely the sum can then be made arbitrarily small, so the later supremum is at least the earlier one. This #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/Optimum.lean#L45")[equality criterion] covers measurements attaining the optimal value only in a limit.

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
#strong[Quantum systems.] Let the pullback $alpha$ from later to earlier observables be a unital star-algebra isomorphism. Evolve both states as $omega_(plus.minus \, t) = omega_(plus.minus \, 0) compose alpha$. The identity $alpha \( A^2 \) = alpha \( A \)^2$ transports the label mean and the second moment of a self-adjoint score. The inverse isomorphism supplies the reverse simulation, proving #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/States.lean#L86")[conservation]. In particular $alpha \( A \) = U^dagger A U$ works for any unitary. Each pair of epochs can use a different operator. No group depending only on time differences is required. The proof imposes no dimension bound on the underlying Hilbert space and applies to algebras of bounded observables.

#strong[Classical gravity.] Let $cal(H)$ be a space of physical solutions modulo gauge equivalence, with two probability measures for the preparations. Complete data include the spatial metric, extrinsic curvature, matter data and all retained gravitational degrees of freedom. Suppose that at both epochs evaluation $e_t : cal(H) arrow.r X_t$ is a measurable equivalence. Pull any bounded measurable score back by $e_t$. The pushforward integration formula applies to the score and its square. The sums at both epochs therefore equal the same optimum on solution space.

For either preparation measure $nu$ and any bounded measurable score $A$, the identity is

$ integral_(X_t) A^k thin d \( e_t \)_(*) nu = integral_(cal(H)) \( A compose e_t \)^k thin d nu \, #h(2em) k = 1 \, 2 . $

Composition with the inverse realizes any score on solution space as a present score. Each direction supplies one of the inequalities in Theorem 8.

This #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/Histories.lean#L22")[history-space theorem] treats compact and noncompact slices alike. Probabilities are normalized over preparations, with no normalization of spatial volume. The interpretation requires an appropriate well-posed initial value problem and measurable structure. Maximal globally hyperbolic development in general relativity provides context \[27\]. Global well-posedness of the Einstein equations is outside the Lean proof.

#strong[Joint experiments.] A bijection of classical records with a different unitary at each record gives the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/Joint.lean#L33")[same result] on an algebra of operator-valued functions. Both preparations may be correlated. This example specifies no general dynamics of quantum gravity.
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

For any record map $r$, this value is preserved for every pair precisely when $r$ is injective. A merger of two points exhibits unit loss. An injection preserves whether the points coincide. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/Histories.lean#L79")[Lean proof] uses real functions on arbitrary sets. For general probability spaces, a set-theoretic injection need not have a measurable inverse.

The quantifier “every pair” matters. A recorder can merge events three and four while preserving events one and two. Testing three against four reveals the loss. Testing one against two misses it entirely. Success for one experiment cannot certify that all degrees of freedom were recorded.

== 24.4　Why a reference matters
A statistic of just one point invariant under every bijection is #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/Histories.lean#L94")[constant], as seen by interchanging any two points. This quantifier ranges over all bijections. The realizable dynamics in a particular theory of gravity may form a much smaller class and allow other nontrivial invariants.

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

The optimization covers all self-adjoint matrices. Allowing off-diagonal scores gives no improvement. Substituting the optimizer and rotating back gives the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/Spectrum.lean#L105")[spectral formula]. The two parts for any additive subgroup #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/ThreeStates.lean#L49")[sum] to (37).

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

Since $f'_tau \( y \) = 1 \/ 2 - 2 tau^2 \/ \( y + tau \)^2$ increases with $y$, summation by parts gives $sum_i f'_tau \( z_i \) \( p_i - z_i \) gt.eq 0$. If the gains agree, every term on the right of (38) vanishes, so #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/Rigidity.lean#L36")[the spectra agree].

To see the sign explicitly, set $h_j = sum_(i = 1)^j \( p_i - z_i \)$. Majorization gives $h_d = 0$ and nonnegative remaining partial sums. Then

$ sum_i f'_tau \( z_i \) \( p_i - z_i \) = sum_(j = 1)^(d - 1) h_j [f'_tau \( z_j \) - f'_tau \( z_(j + 1) \)] . $

Each term on the right is nonnegative. Even with repeated output eigenvalues, the positive coefficient in (38) forces entrywise agreement.

All three inputs therefore retain their purity. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Core.lean#L262")[purity test] of §5 yields one common unitary conjugation. Conversely, unitary conjugation preserves every spectrum, so (37) gives the claim. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/ThreeStates.lean#L28")[full proof] uses exact equality. The error bounds in §§7--9 concern a different statistic and cannot be transferred directly.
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

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/Levels.lean#L53")[obstruction] applies to any state label invariant under all unitary conjugations, including an array of arbitrarily many such labels. The swap matrix only establishes that the inputs lie in the same orbit. There is no claim that $H$ generates the swap or that the energy of a given isolated system changes with time. The relative orientation of state and energy observable is physical information absent from the spectrum of the state alone.

== 25.4　A noncommuting complex example
Take the density matrices

$ P = 1 / 4 mat(delim: "(", 3, 1; 1, 1) \, #h(2em) Q_0 = 1 / 5 mat(delim: "(", 2, i; - i, 3) . $

Set $mu = \( P + Q_0 \) \/ 2 \, med Delta = \( P - Q_0 \) \/ 2$. Solving $mu A + A mu = 2 Delta$ gives

$ A = 1 / 350 mat(delim: "(", 97, 95 - 64 i; 95 + 64 i, - 157) . $

The same #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/Optimum.lean#L11")[squared difference identity] yields optimal gain $81 \/ 350$. The symbolic program in Appendix C separately checks these specific matrices, the optimum and a simultaneous rotation.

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

These #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/Analyzer.lean#L72")[readings] allow a test of conversion. Keep the scoring rule fixed and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/Analyzer.lean#L104")[exchange the arms] of both preparations. The two parts switch places and the total remains unchanged.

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

Thus the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/Calibration.lean#L66")[total alone] recovers the sum. If both parts are read, (39) also gives $x = 2 S \/ \( 1 - 2 i \)$ and $y = 2 O \/ \( 1 - 2 i \)$. To measure only the first input, set the contrast of the second arm to zero. Any record admitting two-way simulation with that experiment can then #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Prediction/Calibration.lean#L77")[recover] the input.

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

The first equality is an #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionEnergy.lean#L55")[identity of nonnegative integrals], since $4 pi r_t^2 d xi$ is the shell volume. The second follows from Theorem 4. Calibration starts with local orbits, spin and the normal field equation, and the reading includes a binding correction. Pointwise conservation makes all $D_t \( s \)$ identical across epochs, so the limits agree. This #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionEnergy.lean#L110")[inference] holds in the extended nonnegative reals.

To see the sign of the gravitational term, substitute $q = d r \/ d xi$ and shell density $epsilon.alt$ in (20). In the finite case, shell integration gives

$ E_t = integral q thin epsilon.alt thin d V_h = integral epsilon.alt thin d V_h - integral \( 1 - q \) epsilon.alt thin d V_h . $

The last term is the binding correction. By $q^2 > 2 \/ 3$ and $q > 0$ both terms are finite when the left side is finite. For unbounded energy use the additive identity of nonnegative integrals to avoid subtracting infinities.

== 27.1　When is spatial rigidity enough?
With common radial labels, fixed lengths in every direction give $r_t^2 = r_0^2$. Away from the centre the radii are positive. The radius functions on neighbouring spheres, and their first and second derivatives, therefore agree. Both spatial sectional curvatures agree, so identity maps simulate the experiments both ways. Apply Theorem 8, then (41). The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionEnergy.lean#L124")[full proof] does not require identical clock rates. Regularity at the centre, vanishing radial pressure and the matter hypotheses of §12 remain in force.
]

#pagebreak()

// 27.2　Finiteness, strict positivity and uniqueness
#sheet(13.35pt,12.46pt,21.0pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 27.2　Finiteness, strict positivity and uniqueness
]
Theorem 10 first gives a common limit. There is a unique finite real report precisely when $s D_0 \( s \)$ admits a common finite upper bound at sufficiently large scales. Given this condition, choose any one fixed $s_(*) > 0$. Strict positivity is then equivalent to $D_0 \( s_(*) \) eq.not 0$. These criteria can be checked independently on the original data, as in §15.

#strong[Finite with binding.] For the Plummer profile of scale $a > 0$, the instrument gives the unique report $a \/ \( 16 G \)$ at every epoch, with strictly positive binding. On the same #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionExamples.lean#L29")[metric data] the calibration in §13 and the predictive experiment satisfy

$ E_(upright(p r o p)) - B_(upright(b i n d)) = a \/ \( 16 G \) . $

#strong[Bounded readings can still diverge.] The positive-density noncompact cluster in §17 satisfies $0 lt.eq I_(t \, xi \, s) < 1 \/ 2$. Even $D_t \( s \)$ has a finite bound uniform in all epochs and scales. Yet mass grows without bound with radius, so $s D_t \( s \)$ tends to infinity. This is a #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionExamples.lean#L40")[direct counterexample] for the new definition. Compressing local quantities into a finite interval leaves the volume weight in place.

In the notation of (28),

$ frac(G m \( r \), r) = frac(lambda Z, L) arrow.r 0 \, #h(2em) frac(G m \( r \), a) = frac(lambda x Z, L) arrow.r oo . $

Mass relative to radius can fall while accumulated mass rises. Smallness of the first expression gives no uniform bound on the second.

#strong[Zero and closed extensions.] Two zero inputs yield #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionExamples.lean#L53")[zero] gain, consistent with the calibration of a flat empty region. On the closed geometry of §18, even recovery of all original local responses through (40) still #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionExamples.lean#L59")[permits] the two different positive extensions of §19. Spaces without an outer end require a specified whole-slice rule.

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

The first formula follows directly from (40). The second uses only symmetry and bilinearity of the metric. For any two positive definite metrics $h \, k$ this gives the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Directions.lean#L61")[equivalence]

$ \( forall v \, w \, med I_h \( v \, w \) = I_k \( v \, w \) \) quad arrow.l.r.double quad h = k . $

This is precisely the condition of no expansion or contraction in any direction. Volume alone is insufficient. For instance, stretching three orthogonal edges by $2 \, 1 \/ 2 \, 1$ keeps the volume fixed and quadruples the squared length of the first edge.

In three dimensions take a basis $e_1 \, e_2 \, e_3$ and the three pairwise sums. The basis gives the three diagonal entries of the metric matrix. For each sum, subtract the two diagonal readings and halve the result to obtain the corresponding off-diagonal entry. These six settings test anisotropic changes at each point.

== 28.1　Meaning of the family of readings
Under this identification every single-valued #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Directions.lean#L77")[functional] of the complete spatial metric and fixed markers stays constant with this family of totals. An entire family is used, with variable directions at every point. A spatial integral of them can discard data needed for polarization.

For repeated fresh measurements this conservation is equivalent to spatial rigidity. It transmits known rigidity and cannot also serve as an independent dynamical proof of rigidity. For stored experiments recover the reference metric first. An independently measured linear deformation $B$ then gives the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Directions.lean#L85")[deformed reading] $h \( B v \, B w \)$.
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

If the directional totals are fixed throughout the collar, $J \, B$ remain fixed, hence $T = 0$ and $H$ is fixed. Even with clock rates depending on position and time this gives #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Surface.lean#L114")[conservation on every surface]. A fixed aggregation function applied to the full family of masses therefore #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SurfaceScale.lean#L35")[stays constant].

Without rigidity, write $R_t \, C_t$ for the two geometric quantities. When $R_u > 0$, #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Surface.lean#L85")[subtraction] gives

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

The shape integral cancels between epochs, giving #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SurfaceMotion.lean#L60")[\(44)]. No smallness expansion of that integral is involved.

In particular, using $A_0 = 4 pi R_0^2$ separates the contributions,

$ integral T_t^2 thin d A_t = 16 pi R_0^2 v_t^2 \, #h(2em) integral H_t^2 thin d A_t = integral H_0^2 thin d A_0 . $

The first retains squared velocity. In the second the scaling of squared mean curvature exactly cancels the scaling of area.

== 28.4　An outer limit
Along one family of surfaces suppose $R_0 arrow.r oo$ and $M_u$ has a finite limit. Then $M_t$ has a finite limit #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SurfaceScale.lean#L118")[if and only if] $v_t^2 = v_u^2$. In that case the limits scale in proportion to the size. Otherwise the right-hand side grows without bound in magnitude as the cube of the radius. The criterion tests the second limit given the first. It does not guarantee the first. On finite surfaces the velocity term need not vanish.
]

#pagebreak()

// 28.5　Spheres under nonuniform deformation
#sheet(13.35pt,12.65pt,21.0pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 28.5　Spheres under nonuniform deformation
]
Use a dimensionless material label $x$. Let $R_0 \( x \) \, X_0 \( x \)$ be the reference area radius and radial width. Record two experiments with inputs $\( R_0 \, X_0 \) \/ ell$ and $\( R_0 \, 2 X_0 \) \/ ell$. Suppose each record admits two-way simulation with its original experiment. Decode the two stored totals by (40) as $d_1 \, d_2$. Then

$ R_0 = ell \( 2 d_1 - d_2 \) \, #h(2em) X_0 = ell \( d_2 - d_1 \) . $

Recovering functions on a neighbourhood recovers their derivatives. The first setting alone cannot #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Rods.lean#L70")[distinguish] length pairs $\( 1 \, 2 \)$ and $\( 2 \, 1 \)$.

Supply measured tangential and radial stretches $lambda \, beta > 0$ and a clock rate $N > 0$. Set $R = lambda R_0 \, med X = beta X_0$ and take $U = R_0 partial_t lambda \/ N \, med Q = partial_x \( lambda R_0 \) \/ X$. In spherical symmetry (43) gives $m = R \( 1 + U^2 - Q^2 \) \/ \( 2 G \)$. Subtract at the same marker,

#numberedeq("45")[$ m_t - lambda_t / lambda_u m_u = frac(R_t, 2 G) (U_t^2 - U_u^2 + Q_u^2 - Q_t^2) . $]

This #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Deformation.lean#L94")[reconstruction] distinguishes velocity and radial gradients. If the limits $m_u arrow.r M$ and $lambda_t \/ lambda_u arrow.r b$ at the outer end are finite, then $m_t arrow.r E$ precisely when the right-hand side tends to $E - b M$. This #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Deformation.lean#L115")[criterion] allows cancellation between the two corrections.

To make the required deformation data explicit, substitution gives

$ Q = frac(\( partial_x lambda \) \( 2 d_1 - d_2 \) + lambda \( 2 partial_x d_1 - partial_x d_2 \), beta \( d_2 - d_1 \)) . $

This requires consistent labels and units in a neighbourhood and nonzero reference radial width. Two numbers on a single sphere cannot give the spatial derivatives.

When both stretches are identically one, the velocity term vanishes and the gradient is fixed. Each sphere reading and every fixed #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Deformation.lean#L140")[whole-system function] of them then stay constant.
]

#pagebreak()

// 29　A closed system without an outer end
#sheet(13.2pt,10.8pt,18.5pt)[
= 29　A closed system without an outer end
Take a positive twice continuously differentiable scale factor $a \( t \)$ and set $v = dot(a)$ in comoving proper time. Consider spacetime on the entire three-sphere,

$ d s^2 = - d t^2 + a^2 \( t \) \( d chi^2 + sin^2 chi thin d Omega^2 \) \, #h(2em) 0 lt.eq chi lt.eq pi . $

A comoving sphere has area radius $R = a sin chi$, normal speed $v sin chi$ and unit radial derivative $cos chi$. The sphere mass used in (45) and the normal Einstein equation give

#numberedeq("46")[$ m \( t \, chi \) = M \( t \) sin^3 chi = frac(4 pi, 3) R^3 rho \, #h(2em) M \( t \) = frac(a \( 1 + v^2 \), 2 G) . $]

Here $M$ is the equatorial mass and the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ProperRound.lean#L59")[maximum mass] in this family of spheres. It contains both spatial curvature and motion. The effective volume $4 pi R^3 \/ 3$ differs from the proper volume of a curved hemisphere. A convention is needed for the whole space.

== 29.1　Weighting both hemispheres equally
Adding mass changes from each pole towards the equator gives the unsigned total variation on the whole slice,

$ E_(upright(v a r)) = integral_0^pi \| partial_chi m \| thin d chi = 2 M . $

Since $partial_chi m = 3 M sin^2 chi cos chi$, the profile rises on the first half and falls on the second. Integration on the two intervals gives #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedVariation.lean#L64")[this formula]. The signed change returns from zero to zero, and its integral #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedVariation.lean#L81")[vanishes].

If each monotone cap is assigned the peak less its polar value and the two caps are additive, the whole reading is #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedVariation.lean#L73")[uniquely] twice the peak. Uniqueness depends on these two measurement rules. The closed geometry alone does not prescribe them.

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

The coefficient in the second equation follows from the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Redshift.lean#L29")[connection] of the metric. The two terms in the product derivative cancel, giving

#numberedeq("47")[$ frac(d, d t) [a^2 \( epsilon^2 - m_(*)^2 \)] = 0 \, #h(2em) epsilon \( t \) = sqrt(m_(*)^2 + k^2 \/ a_t^2) \, quad k = a_r \| bold(p)_r \| . $]

The reference epoch is $r$. This #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Redshift.lean#L59")[redshift law] allows particle energies to change. It uses only the local free-motion equations and the positive-energy branch of the mass shell.

The vanishing derivative is explicitly

$ 2 a v \( epsilon^2 - m_(*)^2 \) + 2 a^2 epsilon dot(epsilon) = 2 a v \| bold(p) \|^2 - 2 a v \| bold(p) \|^2 . $

Evaluation at the reference epoch selects the nonnegative root in (47). Massive particles at rest are included, since the argument never divides by momentum.

== 29.3　Recording occupation numbers
Group particles by rest mass and reference momentum. Let $N_i \( t \)$ be the nonnegative total weight of group $i$. Use $cal(P) \( N_i \( t \) \, 0 \)$ to measure its total gain $I_(i \, t)$. If particles correspond bijectively between epochs and each particle retains its statistical weight, reindexing the finite sum gives the same inputs. The experiments are #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/KineticGas.lean#L54")[equivalent] and Theorem 8 applies.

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

#strong[Proof.] Conservation and (40) recover later weights from early total gains. Equation (47) gives the group energies. Substitution in (46) produces the coefficient from the effective ball volume divided by the volume of the whole space. Compare squares term by term for the bounds. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/GasFromTracks.lean#L43")[full argument] uses the field constraint at two epochs and free motion between them.

Put $b = a_r \/ a_t$. The two single-particle bounds follow from

$ epsilon_r^2 - epsilon_t^2 = \( 1 - b^2 \) k^2 \/ a_r^2 \, #h(2em) epsilon_t^2 - b^2 epsilon_r^2 = \( 1 - b^2 \) m_(*)^2 . $

Both right sides are nonnegative. Take positive roots before summing with nonnegative weights. A mixed spectrum need not obey a single power law.

#graphic("figures/kinetic.svg")[Figure 7　Mass ratio versus scale ratio. Dust at rest and massless particles attain the upper and lower bounds. The intermediate curve has reference momentum equal to rest mass.]

Both bounds are #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/GasFromTracks.lean#L63")[attainable]. The whole-slice reading $E_(upright(v a r))$ satisfies the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedVariation.lean#L86")[same bounds]. Equal sizes give equal masses. This statement concerns two events satisfying the hypotheses. It does not assert that these particles alone can sustain an eternally static closed universe.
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

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScalarCycle.lean#L42")[uniform estimates] hold at all real times. Each spatial slice is a three-sphere with intrinsic distances equal to the unit great-circle distances multiplied by $a \( t \)$. It is #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ObservedCycle.lean#L24")[compact, complete and without boundary]. The coordinate poles are regular. Completeness here refers to the intrinsic distance on a slice. No claim about four-dimensional geodesic completeness is needed.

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

Since $a \| w \| lt.eq \( 67 \/ 64 \) \( 13 \/ 64 \) < 1$, we obtain $\| 1 + v^2 + 2 a w \| < 3 \( 1 + v^2 \)$ and hence $rho > \| p \|$. The strict dominant energy condition #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScalarCycle.lean#L58")[holds everywhere].

Following scalar-field reconstruction \[30\], use the field argument $z$ to define two fixed functions

$ K \( z \) = rho \( z \) + p \( z \) \, #h(2em) V \( z \) = frac(rho \( z \) - p \( z \), 2) . $

Both functions are strictly positive. Take the scalar part of the matter Lagrangian density to be

$ cal(L) = - 1 / 2 K \( phi \) g^(a b) partial_a phi partial_b phi - V \( phi \) . $

On the solution $phi = t$, density and pressure are $K \/ 2 + V$ and $K \/ 2 - V$, respectively. The field equation reduces to

$ 3 v K \/ a + K' \/ 2 + V' = 0 . $

Substituting (50) and differentiating cancels the acceleration terms and the remaining terms separately. This #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScalarCycle.lean#L80")[direct check] uses no global energy conservation. Both coefficients depend only on the field value. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScalarCycle.lean#L113")[coupled equations] hold in regular coordinates and extend to the poles by smoothness.

In fact $K' \/ 2 + V' = rho'$ and

$ rho' = frac(3 v, 4 pi G a^3) [a w - \( 1 + v^2 \)] \, #h(2em) K = frac(1 + v^2 - a w, 4 pi G a^2) . $

These expressions cancel directly, including at the turning points $v = 0$.

The pressure work relation $dot(m) = - 4 pi p R^2 dot(R)$ #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ProperRound.lean#L75")[follows] from the metric and local field equations. It permits sphere mass to change without external exchange.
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

This #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Return.lean#L43")[difference] can be #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Return.lean#L32")[recovered] by the local observations of Appendix D.4, independently of distant scattering or a flux at infinity. For the rule covering both hemispheres, $E_(upright(v a r)) \( pi \) - E_(upright(v a r)) \( 0 \) = 1 \/ \( 128 G \)$, also #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ClosedVariation.lean#L104")[strictly positive].

The curves use the analytic formulas. Equality of scale and the mass gap are proved with exact trigonometric values, independently of plotting resolution and numerical tolerance.
]

#pagebreak()

// 30.4　Redefining the invariant cannot separate these events
#sheet(13.35pt,12.65pt,21.0pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 30.4　Redefining the invariant cannot separate these events
]
#statement[#strong[Theorem 13 (failure within one history)]　Let $I$ be constant on a history, with values in any set. Let $L$ be any single-valued function of the present intrinsic geometry and sign of expansion. No function gives $M = F \( I \, L \)$ at every epoch of (49). The same holds for $E_(upright(v a r))$.]

#strong[Proof.] Every quantity conserved along the history has equal values at the two epochs. By (51) the geometry and sign agree while the masses differ, violating the factorization criterion of §22. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ObservedCycle.lean#L50")[counterexample] also covers an array of arbitrarily many invariants. Whatever the estimator, at least one of the two absolute errors is at least

$ 1 / 2 \| M \( pi \) - M \( 0 \) \| = 1 \/ \( 512 G \) . $

Write $c$ for the common estimate. The triangle inequality gives

$ \| M \( pi \) - M \( 0 \) \| lt.eq \| M \( pi \) - c \| + \| M \( 0 \) - c \| lt.eq 2 max_(t in { 0 \, pi }) \| M \( t \) - c \| . $

The midpoint attains this #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Return.lean#L73")[sharp lower bound]. This also illustrates §24.3. For the full events the point-pair gain is one. Keeping only the stated data merges the events and the gain #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ObservedCycle.lean#L35")[falls to zero].

== 30.5　Which whole-slice rules are covered?
Put $f \( chi \) = sin^3 chi$. Suppose that at unit scale $H \( 1 \, c f \) = c H \( 1 \, f \)$ for every $c > 0$, with $H \( 1 \, f \) eq.not 0$. The rule $H \( a \, m \)$ then gives different answers at the two events of (51). This #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Return.lean#L100")[result] requires homogeneity on just one ray.

Adding an independent measurement of $v^2$ immediately #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Return.lean#L114")[recovers] mass by (46). The example leaves room for laws involving rates, equations of state, histories or different measurement conventions. Renaming or enlarging a list of invariants alone cannot restore the present state of motion.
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

#strong[Derivation.] The radial Einstein component in this frame is $2 cal(R)_(theta 00 theta) - cal(R)_(theta phi.alt phi.alt theta)$. Multiply by $r^3 \/ \( 2 G \)$ and use $G_(hat(r) hat(r)) = 8 pi G p_r$ to obtain the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/TidalChoice.lean#L26")[pressure term].

Both readings thus pass all the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/TidalChoice.lean#L34")[zero-radial-pressure standards] of §12. They use the metric, orthonormal frame and curvature directly. Adding an endpoint term to the action while keeping the bulk equations and physical solution fixed leaves both local numbers unchanged. Neither requires a canonical Hamiltonian, a net gravitational flux or distant light rays.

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

The first rule gives $E_(upright(a n g)) = a \/ \( 2 G \)$. At $t = 0$ the tidal reading vanishes everywhere, so $E_(upright(m i x)) = a \/ \( 4 G \)$. At $t = a$ the station $chi = pi \/ 3$ already gives a nonzero tidal reading and the mixed value #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/TidalChoice.lean#L140")[strictly increases]. The spatial metric and angular experiments are unchanged.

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
Retain the equal priors and quadratic loss of (33). Randomly select one of two arms with equal probability. Keep the pairing of labels and preparations in the signal arm. Independently resample labels in the control arm. The pooled second moment is the same in both arms, and the label correlation vanishes in the control arm. This gives #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Balanced.lean#L44")[a two-arm gain].

#numberedeq("53")[$ J_2 \( A \, B \) = frac(2 L \( A \) - Q \( A \) - Q \( B \), 2) \, quad I = sup J_2 = 1 / 2 sup J . $]

The dimensionless unit is reduction in mean squared error relative to predicting zero. The zero score and nonnegative risk imply $0 lt.eq I lt.eq 1 \/ 2$. The experiment requires repeated preparations or a theoretical state that supplies these statistics.

== 34.1　How a rate selects a symmetry
Let a local rod have length $ell$. Express its rate along a unit normal $n$ as $x = R thin n \( log ell \)$, using an independently measured area radius $R$. For an angular rod on a sphere this gives $x = n \( R \)$. Use this rate as a common setting for the trial. Take the line and reflection

#numberedeq("54")[$ V_x = { \( A \, x A \) } \, #h(2em) cal(R)_x = frac(1, 1 + x^2) mat(delim: "(", 1 - x^2, 2 x; 2 x, x^2 - 1) . $]

The transformation acts on pairs of scores and preserves pooled quadratic cost. By #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Reflection.lean#L40")[the fixed-point calculation], $V_x$ consists exactly of the fixed scores. The symmetry is a reflection between experimental channels. It does not count spacetime isometries.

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

Set $\( u \, w \) = \( 1 \, x \)$ to conclude. This #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Balanced.lean#L127")[orthogonal implementation] provides a second way to measure order by optimizing directly in the perpendicular arm.

== 34.3　What belongs to the system
For identical preparations $I = 0$ and all #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Readings.lean#L96")[readings vanish]. Perfectly distinguishable preparations give $I = 1 \/ 2$. The amount depends on the reference preparation. Merely rotating the template can redistribute gain without changing the system.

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

#strong[Proof.] Substitute the first inverse into the circle equation and cancel $4 s$ to get $s \( 1 + x^2 \) = I$. Both readings now agree. Necessity follows from (57). #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Readings.lean#L76")[The positive-reading condition] excludes the open point in the figure.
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

Under the conservation condition of Section 35, with $x$ differentiable in proper time, #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Inversion.lean#L64")[the transfer rate] is

#numberedeq("60")[$ dot(O)_x = - dot(S)_x = frac(2 I x dot(x), \( 1 + x^2 \)^2) . $]

The first derivative vanishes at zero speed even with nonzero acceleration. An instantaneously flat gain curve does not imply a static space.

== 34.6　Error intervals
Assume $I in \[ l \, j \]$, $s in \[ a \, b \]$, $l gt.eq 0$ and $a > 0$. Direct interval propagation gives #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Inversion.lean#L81")[the interval] without a small-error expansion.

$ max \( 0 \, l \/ b - 1 \) lt.eq x^2 lt.eq j \/ a - 1 . $

If also $d in \[ u \, v \]$, take the smaller of $\( 2 u - j \) \/ \( 2 a \)$ and $\( 2 u - j \) \/ \( 2 b \)$ for a lower bound. For the upper bound replace the numerator by $2 v - l$ and take the larger quotient. #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Inversion.lean#L88")[The signed bounds] remain valid across zero in the numerator. If the symmetric interval reaches zero, this argument gives no finite upper bound on speed.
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
Write $J_(*) \, J_t^(*)$ for the one-arm suprema on histories and on a slice, respectively. Restricting observations cannot increase the latter. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Slice.lean#L54")[parallelogram identity] for the quadratic cost gives

$ J \( B' \) + J \( 2 A - B' \) = 2 J \( A \) - 2 Q \( A - B' \) \, #h(2em) B' = j_t B . $

Consequently,

#numberedeq("62")[$ 0 lt.eq J_(*) - J_t^(*) lt.eq 2 \[ J_(*) - J \( A \) \] + 2 Q \( A - j_t B \) . $]

First make the optimization error small, then use (61). This yields $I_t = J_(*) \/ 2$. The sum agrees at any two epochs even with #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Slice.lean#L80")[different rates].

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

Here $H$ specifies the preparation direction. At $Y = B^(*) B$ the numerator is an expectation of a square. Centering makes the denominators equal. Real homogeneity on self-adjoint elements follows from #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Observables.lean#L64")[positivity].

Use this pair in (33) and write the score as $2 eta X$. Expansion, retaining the order of factors, gives

#numberedeq("64")[$ frac(D_eta J \( 2 eta X \), 4 eta^2) = q \( H \) - q \( X - H \) - eta^2 omega \( H X^2 H \) . $]

The slice map $j$ is a unital real star-algebra homomorphism. Denote the two-arm sum on the slice for these states by $I_j \( eta \)$. Form the loss observable

#numberedeq("65")[$ cal(L)_j \( eta \) = q \( H \) - frac(D_eta I_j \( eta \), 2 eta^2) med arrow.r med inf_B q \( j B - H \) . $]

#strong[Proof.] Scaling is bijective. By (64) the left side is the infimum of $q \( j B - H \) + eta^2 omega \( H \( j B \)^2 H \)$ over $B$. The extra term is nonnegative. Fix a score approaching the infimum of the first term, then send the amplitude to zero to obtain #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Sensitivity.lean#L27")[the limit]. No interchange of limits with infinite-dimensional optimization is required.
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

#strong[Proof.] B implies A. For a given pair apply B to #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Scope.lean#L33")[the pooled state] to obtain (61). Use (62) and Theorem 15.

A implies C. The history experiment may choose $X = H$. By (64) its loss lies between zero and $eta^2 omega \( H^4 \)$. A transfers the same #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Scope.lean#L48")[bound] to the slice.

C implies B. Given $A$, take $H = A - omega \( A \) 1$. Equation (65) gives approximants to $H$. Add back the constant to approximate the original score, since $j 1 = 1$. This step explains the role of constant scores. #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Scope.lean#L82")[This proves the equivalence.]

The quantifier covers all positive states of the chosen algebra. An observer inside a universe may have access to very few. For just one pair, (61) remains sufficient. Necessity depends on which preparations are accessible.
]

#pagebreak()

// 35.4　Isolation, reversibility and access
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 35.4　Isolation, reversibility and access
]
#strong[Quantum systems.] When each slice algebra is realized by a star isomorphism onto the history algebra, (61) holds with zero error. Any two #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/TimeSlice.lean#L59")[unitary conjugations] are examples. They need not generate a one-parameter group. Interactions, apparatus and quantum gravitational degrees of freedom can all be included if the theory supplies the relevant physical observables and states.

#strong[Classical gravity.] In a sector with a well-posed Cauchy problem, use the spatial metric, extrinsic curvature and full matter data subject to the constraints. Identify gauge-equivalent descriptions. If histories and full Cauchy data are measurably equivalent over their common interval of existence, (61) is exact for bounded measurable scores.

The physical background is uniqueness of Cauchy development \[27\]. The measurable quotient and relational markings must still be checked. Lean proves #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/TimeSlice.lean#L70")[the implication given this equivalence]. The space may be compact without boundary.

== 35.5　An erasure test
Use two distinct point histories as preparations. The full experiment can read the label exactly, so $I = 1 \/ 2$. If the recorder merges the histories, the conditional data are identical and $I' = 0$. This #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/TimeSlice.lean#L90")[counterexample] holds at every pair of rates.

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

The radial geodesic equation and the Einstein equation at zero radial pressure give $alpha = z y \/ R$ and $2 alpha y \/ R = \( 1 - y^2 \) \/ R^2$, respectively. Eliminating $alpha$ gives #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/WeakField.lean#L22")[the spatial reading].

$ y \( z \) = 1 / sqrt(1 + 2 z) . $

Supply only the Newtonian slope. Local clocks, orbits and radii set the units through $G$. The measured system requires no time-translation symmetry, canonical Hamiltonian or flux at infinity.

#numberedeq("69")[$ lim_(z arrow.b 0) frac(F \( y \( z \) \, - y \( z \) \), z) = R / G . $]

#statement[#strong[Theorem 18 (local calibration).] Under (67), the frame test, the flat zero and (69), the unique response is]

#numberedeq("70")[$ F_R \( p \, q \) = frac(R, 2 G) \( 1 + p q \) . $]

#strong[Proof.] By (68) the quotient in (69) is $2 a \( R \) \/ \( 1 + 2 z \)$. The coefficient follows from #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/WeakField.lean#L57")[uniqueness of limits]. Substitution verifies #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/WeakField.lean#L66")[existence].

== 36.3　Why mixing matters
Add $\( R \/ G \) max \( p q \, 0 \)^2$ to (70). This passes every frame test and agrees everywhere on $p q lt.eq 0$, yet doubles the response at $p = q = 1$. Observations in the untrapped regime alone #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/WeakField.lean#L75")[cannot determine] the extension to trapped surfaces.
]

#pagebreak()

// 37　What area rates determine
#sheet(13.7pt,12.1pt,22.2pt)[
= 37　What area rates determine
Consider a closed two-surface carried by spatial markings. Use local orthogonal normal coordinates $\( t \, z \)$ with clock and radial scale factors $N \, B > 0$. At $z = 0$ write $d A = J thin d mu$. Define

#numberedeq("71")[$ T = N^(- 1) partial_t log J \, quad H = B^(- 1) partial_z log J \, #h(2em) x = R T \/ 2 \, quad y = R H \/ 2 . $]

Here $H$ denotes the trace of the spatial second fundamental form. The area is finite and nonzero, the area density positive and the weighted moments below integrable. On a sphere (71) recovers the two rates of Section 36.

== 37.1　Two later symmetric readings suffice
Let $i > 0$ be the earlier sum. Transmit only $s = S_x \, c = S_y$ at the later event. By (61) and Theorem 15 the later sum is still $i$. Combining (58) with (70) gives #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Reconstruct.lean#L32")[the pointwise decoder].

#numberedeq("72")[$ hat(F)_R = frac(R, 2 G) [1 + i (1 / s - 1 / c)] = frac(R, 2 G) \( 1 + x^2 - y^2 \) . $]

Put $chevron.l f chevron.r_A = A^(- 1) integral f thin d A$ and $C = integral \( T^2 - H^2 \) thin d A$. The physical area average gives

#numberedeq("73")[$ m_(upright(H)) = chevron.l hat(F)_R chevron.r_A = frac(R, 2 G) (1 + frac(C, 16 pi)) . $]

The coefficient uses $R^2 = A \/ \( 4 pi \)$. This is #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Reconstruct.lean#L45")[the Hawking mass] \[28\]. It reduces to the Misner--Sharp mass in spherical symmetry \[12\]. The decoder needs an earlier reference and independent geometric inputs. Information conservation does not set $G$.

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

The raw readings can now be compared directly. #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Collar.lean#L63")[The geometric condition] gives identical settings. #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Collar.lean#L94")[The conserved reference] gives identical symmetric gains at those settings. Thus the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Collar.lean#L101")[raw averages] in (72) agree. Calibration identifies the mass only at the last step.

== 37.3　A test in flat vacuum
On a Euclidean slice let $kappa_1 \, kappa_2$ be the principal curvatures of a surface. For spherical topology, the Gauss equation and Gauss--Bonnet give #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/FlatCut.lean#L43")[a correction to the mass]

$ m_(upright(H)) = - frac(R, 32 pi G) integral \( kappa_1 - kappa_2 \)^2 thin d A . $

Given the total curvature integral, the mass #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/FlatCut.lean#L53")[is strictly negative] if the integral of the squared difference is positive. The trace alone leaves a shape term. The next experiment resolves two tangent directions and their cross term.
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

Theorem 18 fixes $a \( 1 \) = R \/ \( 2 G \)$ from round spheres and weak orbits. Let $D = upright(d i a g) \( 1 \, - 1 \)$ and write $E$ for the identity. Both $E plus.minus D$ are singular, so #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Directions.lean#L105")[the parallelogram identity] gives

$ 0 = B \( E + D \, E + D \) + B \( E - D \, E - D \) = 2 a \( 1 \) + 2 a \( - 1 \) . $

Thus $a \( k \) = k R \/ \( 2 G \)$ for either sign of curvature and at zero. Expanding $B \( Y + Z \, Y - Z \)$ proves (78). Polarization gives the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Directions.lean#L142")[full formula] for any inputs,

#numberedeq("79")[$ Phi \( k \, P \, Q \) = frac(R, 2 G) \( k + p_0 q_0 - p_1 q_1 - p_2 q_2 \) . $]

Direct substitution proves existence and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Planar.lean#L44")[invariance] under tangent rotations and reflections and all positive normal boosts.
]

#pagebreak()

// 38.3　The gravitational component being measured
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 38.3　The gravitational component being measured
]
Write the spacetime sectional curvature as $cal(K) = g \( upright(R i e m) \( e_1 \, e_2 \) e_2 \, e_1 \)$, positive on a round sphere in a positively curved spatial product. Use $T_(a b) = g \( nabla_(e_a) n \, e_b \)$ and $H_(a b) = g \( nabla_(e_a) s \, e_b \)$, so that $Y = R T \, med Z = R H$.

By metric compatibility the normal part of $nabla_(e_a) e_b$ is $T_(a b) n - H_(a b) s$. Substitute this in the two iterated derivatives defining curvature. The tangential terms combine into intrinsic curvature. The remaining terms give #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Planar.lean#L84")[the component Gauss equation].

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
#statement[#strong[Proposition 21 (sparse ambiguity).] At a common radius with $k = 1$, six gains alone do not identify the patch mass. Consider #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Sparse.lean#L34")[two experiments] in the triple notation.]

$ \( i \, Y \, Z \) = #scale(x: 120%, y: 120%)[\(] 1 \/ 4 \, \( 1 \, 0 \, 0 \) \, \( 0 \, 0 \, 0 \) #scale(x: 120%, y: 120%)[\)] \, $

$ \( i' \, Y' \, Z' \) = #scale(x: 120%, y: 120%)[\(] 1 \/ 2 \, \( sqrt(3) \, 1 \, 1 \) \, \( 1 \, 1 \, 1 \) #scale(x: 120%, y: 120%)[\)] . $

In both cases (56) gives $s = \( 1 \/ 8 \, 1 \/ 4 \, 1 \/ 4 \)$ and $c = \( 1 \/ 4 \, 1 \/ 4 \, 1 \/ 4 \)$. The responses in (78) differ by $R \/ \( 2 G \)$. Both references are realized by the four-outcome model of Section 26. An additional #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Sparse.lean#L50")[uncoupled gain] can also determine the reference locally.
]

#pagebreak()

// 39　From local readings to a static system
#sheet(13.7pt,12.1pt,22.2pt)[
= 39　From local readings to a static system
Fix spatial markings and surfaces carried by the normal flow. Write the spatial metric on their collars as $h_t \( z \, x \)$. Fixed coordinate values need not imply fixed lengths. For the same material or geometric marker $x$, collar position $z$ and every spatial direction $v$, the static hypothesis is

#numberedeq("83")[$ h_t \( z \, x \) \( v \, v \) = h_r \( z \, x \) \( v \, v \) quad upright("for all ") t \, r . $]

For normal evolution this excludes both expansion and shear. With a shift one must first pull back along the selected normals. Neither fixed volume nor coordinates preserving the coordinate volume element suffice.

== 39.1　Compare raw instruments first
Use (61) for the complete slice realizations and one early reference. By #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Inversion.lean#L36")[transport of gain] and Theorem 15, for every real setting $b$,

$ S_t \( b \) = i \/ \( 1 + b^2 \) = S_r \( b \) . $

By polarization (83) fixes all bilinear coefficients. The area measure, radius, intrinsic curvature and outward form follow from the same spatial collar and the same sampling prescription. Holding the current tangent rods fixed when differentiating gives

$ Y_(a b) = frac(R, 2 N) thin partial_t h_t \( e_a \, e_b \) = 0 . $

All six settings now agree at every patch. Equation (82) gives #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Rigid.lean#L78")[equality of the raw reconstructions]. Theorem 20, allowing separate calibrations at the two epochs, gives #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Rigid.lean#L84")[conservation on each surface]. The lapse need never be constant in time.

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

This total is invariant under #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Variation.lean#L89")[reversal and monotone relabeling]. Its range is $\[ 0 \, oo \]$. An infinite value is not a finite physical energy. For a nonempty class $cal(A)$ specified geometrically before observing the outcome, one may further define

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

#strong[Proof.] Section 39.1 fixes each surface value and hence each finite sum. Take the supremum and then the infimum. This #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Bridge.lean#L53")[system theorem] needs no condition at infinity. One finite value implies the same finite value at every epoch.

== 39.4　When shape and speed enter
Write $Xi_t = chevron.l k + det Y - det Z chevron.r_(A \, t)$, distinguishing this factor from the area-channel integral of (73). Suppress the sweep and leaf indices and put $lambda = R_t \/ R_r$. Equation (82) gives on each leaf

#numberedeq("87")[$ m_t = frac(R_t Xi_t, 2 G) \, quad delta = m_t - m_r = \( lambda - 1 \) m_r + frac(R_t, 2 G) \( Xi_t - Xi_r \) . $]

Set the correction to zero at a regular zero cap. Substitution of the mass in (87) into (84) gives the exact evolving total. Write $D_sigma = upright(V a r)_sigma delta$ and $D = sup_sigma D_sigma$. The partition triangle inequality gives

#numberedeq("88")[$ E_(*) \( t \) lt.eq E_(*) \( r \) + D \, #h(2em) E_(*) \( r \) lt.eq E_(*) \( t \) + D . $]

Each individual sweep satisfies #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Variation.lean#L111")[the corresponding inequalities]. These formulas avoid subtraction of infinities. Finite readings at individual leaves need not have a finite total.
]

#pagebreak()

// 39.5　Binding, noncompact ends and the zero point
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 39.5　Binding, noncompact ends and the zero point
]
The mass in Theorem 23 includes a geometric contribution. In the static spherical clusters of Section 27, let $R$ be area radius, $l$ proper radial distance and $y = d R \/ d l > 0$. Both normal forms are shear free. The angular reading gives

$ m \( R \) = frac(R, 2 G) \( 1 - y^2 \) \, #h(2em) d V_h = 4 pi R^2 thin d l . $

Along the monotone sweep from a regular center, the constraint $d m \/ d R = 4 pi R^2 epsilon.alt$ makes the finite variation sums telescope. Taking the supremum gives #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Ends.lean#L48")[the one-end identity] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Ends.lean#L57")[the binding correction].

#numberedeq("89")[$ E_sigma = integral y epsilon.alt thin d V_h \, #h(2em) E_sigma + integral \( 1 - y \) epsilon.alt thin d V_h = E_(upright(p r o p)) . $]

On this branch $0 < y lt.eq 1$. The additive form remains meaningful over extended nonnegative reals. The Plummer-type example in Section 27.2 gives $a \/ \( 16 G \)$ and a positive binding correction.

#strong[Convergence in space.] The noncompact cluster in (28) also fits the new calibration. Local symmetric gains stay bounded and $G m \( R \) \/ R arrow.r 0$. Yet $m \( R \) arrow.r oo$. Isotropy gives the same profile for the directional rule, so (84) #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Ends.lean#L74")[still diverges]. A reference fixed in time cannot bound sums over arbitrarily many spatial shells.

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

The profile increases from the north pole to the equator, then falls to zero at the south pole. Equation (84) therefore #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/ClosedTotal.lean#L53")[counts both hemispheres]. The signed difference of endpoint values vanishes.

On the equator the spatial normal rate vanishes. Transmit only $s = S_v$. Equation (58) gives

#numberedeq("91")[$ E_(upright(r o u n d)) = frac(a i, G s) \, #h(2em) E_t / E_r = a_t / a_r s_r / s_t = frac(a_t \( 1 + v_t^2 \), a_r \( 1 + v_r^2 \)) . $]

#statement[#strong[Proposition 24 (the two events distinguished).] In the solution of Section 30 two visits to $a = 1$ have speeds $1 \/ 32$ and $3 \/ 32$. The same positive reference gives]

#numberedeq("92")[$ s_0 / i = 1024 / 1025 \, quad s_pi / i = 1024 / 1033 \, quad E_pi - E_0 = frac(1, 128 G) . $]

The sum is unchanged and the symmetric gain strictly decreases. Equation (91) recovers the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Returned.lean#L65")[mass gap] in the original example. If the scale stays fixed throughout, the speed vanishes and $E_(upright(r o u n d)) = a \/ G$ is constant.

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

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Prediction.lean#L29")[The full proof] computes the right sides from the early spectrum and the specified later scale. A sign measurement is still needed to identify the direction of motion.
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

#strong[Proof.] Every term of (93) is nonincreasing, so the reserve is continuous and strictly decreasing. The bounds in (48) give opposite weak signs at the endpoints. Continuity and strict monotonicity give the unique zero. When the reserve is nonnegative take $v = sqrt(Delta \( b \) \/ b)$. #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Gate.lean#L70")[This proves the criterion.]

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

This holds for every admissible amplitude. To supplement the volume record, the two inputs in (100) suffice to #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Shear.lean#L79")[recover every sphere].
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

For example, $\[ e_0 \, e_1 \] = - alpha e_1$ and $\[ e_1 \, e_2 \] = - h e_2$. The brackets, zero torsion and metric compatibility uniquely determine #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Chart.lean#L87")[the connection]. Directional derivatives of the connection retain $cal(D) alpha \, cal(D) beta$.

Denote the normalized stress by $hat(T) = 8 pi G T$. Write $rho \, j \, p \, q$ for its $00 \, 01 \, 11 \, 22$ components, with both frame indices lowered. Contraction of the curvature gives

#numberedeq("103")[$ rho = K + 2 L + 2 alpha beta + beta^2 \, #h(2em) j = 2 \[ \( alpha - beta \) h - cal(D) beta \] \, $]

#numberedeq("104")[$ p = - K - beta^2 - 2 v \, #h(2em) q = - L - alpha beta - u - v . $]

The azimuthal pressure equals $q$, and the other independent components vanish. In particular the tangential sectional curvature is $K + beta^2$. Equation (80) thus yields the mass used in (101).

In general $j$ does not vanish. It is #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Components.lean#L93")[an internal momentum component]. Setting it to zero at the outset would exclude this example.
]

#pagebreak()

// 41.3　Poles and the dominant energy condition
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 41.3　Poles and the dominant energy condition
]
Set $z = sin^2 chi$, $b = f z$, $P \( b \) = \( 1 + b \)^2 \( 1 + 3 b \)$ and $P_1 \( b \) = 5 + 7 b + 3 b^2$. Use $P - 1 = b P_1$ to cancel the apparent polar denominator in $K$. Then

#numberedeq("105")[$ K = frac(P^2 - f P_1 \( P + 1 \), a^2 w^2) \, #h(2em) L = frac(w \[ P - 2 f \( 1 - z \) P' \], a^2) . $]

Also $j = - 2 dot(f) sin chi cos chi \( 5 + 9 b \) \/ a$. Write $Z = cos chi$, so $d Z = - sin chi thin d chi$. #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Poles.lean#L43")[The polar factorization] shows that $X^2 - a^2 w^2$ and $p - q$ both contain the factor $z$, while $j$ contains $sin chi$.

The spatial metric is a smooth multiple of the unit round metric plus a smooth multiple of $d Z^2$. The same decomposition handles the anisotropic stress and flux. The remaining coefficients are smooth global functions with only nonzero powers of $a \, w$ in denominators.

For (98) interval estimates give $17 \/ 20 lt.eq K \, L lt.eq 23 \/ 20$, $\| alpha \| \, \| beta \| lt.eq 1 \/ 40$ and $\| u \| \, \| v \| lt.eq 1 \/ 25$. Substituting in (103) and (104) and bounding the flux separately gives

#numberedeq("106")[$ rho gt.eq 5 \/ 2 \, #h(2em) \| j \| lt.eq 1 \/ 10 \, #h(2em) - 5 \/ 4 lt.eq p \, q lt.eq - 3 \/ 4 . $]

Normalize two nonzero future causal vectors to $\( 1 \, upright(bold(x)) \)$ and $\( 1 \, upright(bold(y)) \)$. The spatial bilinear term has magnitude at most $5 \/ 4$ and the combined flux terms at most $1 \/ 5$. The stress pairing is strictly positive, satisfying #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Material.lean#L51")[the strict dominant energy test].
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

Evaluate at the identity map with $g = g_0$. Since $1 / 2 upright(t r)_g M + V = 2$, the variational stress is exactly $M - 2 g = hat(T)_0$. This #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Divergence.lean#L58")[algebraic identity] holds in any frame.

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

Differentiate (98)--(105) and use $\[ partial_t \, cal(D) \] = - alpha cal(D)$. Both right sides vanish identically. Lean differentiates the functions and checks #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Equations.lean#L27")[both cancellations] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Euler.lean#L60")[the lowered field equations]. An independent program recomputes them in coordinates. No vanishing stress divergence is supplied as an input.

== 41.6　An identifiability bound
#statement[#strong[Theorem 27 (shear on one history).] For the spherical sweep of (97), any prediction $b_t$ based only on conserved tags, the current spatial metric, volume scale and its speed incurs at least the following error at one of the two observations.]

#numberedeq("111")[$ max { \| b_0 - E_0 \| \, \| b_pi - E_pi \| } gt.eq 4 epsilon.alt^2 \/ G . $]

#strong[Proof.] Equal inputs give equal predictions. Apply #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Shear.lean#L65")[the triangle inequality] to (102). By (99), adding the full volume history labeled by relative time still leaves the inputs equal.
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
At fixed $r$ put $s = sin chi$. Dividing the induced metric by $a^2$ gives diagonal entries $chi_u^2 + s^2 \/ \( 1 - u^2 \)$ and $s^2 \( 1 - u^2 \)$ with zero cross term. Thus #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Corrugation.lean#L48")[the area ratio] is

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

Include the prefactor in (114). The partition consisting of the two endpoints and the middle leaf then gives #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Width.lean#L66")[the lower bound on the total] by (112).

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

#strong[Proof.] At the specified leaf the mass is at least $M$. The three-point partition bounds each variation below by $2 M$. The round sweep attains it by (90). Finally apply (91). This is a #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Selection.lean#L25")[sufficient area criterion].

Take the paths in (113) with $omega = 0$ and all $omega gt.eq 64$. Equation (115) directly verifies #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Selection.lean#L46")[the test for every sweep]. The infimum in this class is finite and attained, while the supremum is infinite. Its #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Prediction.lean#L29")[particle forecast] remains (94).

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
Let $X$ act real-linearly on scores. At gain $lambda$ constrain the control arm to the graph. One implementation for a self-adjoint rate $V$ uses #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumRate.lean#L34")[the Jordan product].

#numberedeq("117")[$ W_lambda = { \( A \, lambda X A \) } \, #h(2em) X A = \( V A + A V \) \/ 2 . $]

Apply the two optimizations of (55) with $W_lambda$ as template set. A closed graph in a Hilbert realization is the fixed space of orthogonal reflection in it. For the general case, taking the suprema and infima over the original graph still gives the split.

#statement[#strong[Theorem 30 (graph conservation).] Under the slice condition the sums agree for arbitrary choices of rate operators and gains. In particular, two #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumRate.lean#L41")[unitary transformations] can use noncommuting rate operators.]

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
Suppose $d = j b$ and there is a vector $h$ satisfying $chevron.l j X b \, j X A chevron.r = chevron.l h \, j A chevron.r$ for all scores in the domain. Put $M = norm(j X b)^2 \/ 2$. A second pair of #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Domain.lean#L35")[finite-gain bounds] is

#numberedeq("120")[$ M - lambda^2 norm(h)^2 \/ 2 lt.eq q_X \( lambda \) lt.eq M . $]

Take $A = b$ for the upper bound. For the lower bound the right side of the next identity is a sum of nonnegative terms.

$ norm(d - j A)^2 + lambda^2 norm(j X A)^2 - 2 lambda^2 M + lambda^4 norm(h)^2 $

$ = norm(d - j A - lambda^2 h)^2 + lambda^2 norm(j X b - j X A)^2 . $

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Domain.lean#L25")[domain condition] need not hold for an arbitrary unbounded rate.
]

#pagebreak()

// 43.4　Surface response weighted by contrast
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 43.4　Surface response weighted by contrast
]
First keep the area radius classical. Extend the calibration of (70) by an independent test. Let the response to two Hilbert inputs be $F \( 0 \, 0 \) + B \( u \, v \)$ with $B$ symmetric bilinear. Match equal inputs to the scalar calibration,

$ F \( 0 \, 0 \) + B \( w \, w \) = F \( norm(w) \/ norm(d) \, norm(w) \/ norm(d) \) . $

For $i = I > 0$, #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Polarization.lean#L49")[polarization] by sums and differences gives uniquely

$ B \( u \, v \) = frac(R, 2 G) frac(chevron.l u \, v chevron.r, norm(d)^2) . $

Let $T \, W$ act in the temporal and spatial channels. Take $u = T d + W d \, med v = T d - W d$. The cross terms cancel, so

#numberedeq("121")[$ m_d = frac(R, 2 G) (1 + frac(M_T - M_W, i)) = lim_(lambda arrow.r 0) hat(m)_lambda . $]

In $hat(m)_lambda$ replace the two limiting moments by the observable statistics $q_T \, q_W$ from (119). With $b = R lambda^2 \/ \( 2 G i \)$, subtraction of the two pairs of bounds gives #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumSurface.lean#L43")[the deterministic interval].

#numberedeq("122")[$ hat(m)_lambda - b norm(W)^2 q_W lt.eq m_d lt.eq hat(m)_lambda + b norm(T)^2 q_T . $]

The interval covers bias due to finite gain. Sampling error requires separate analysis. A rate can annihilate a contrast in the cost space even when the rate has a substantial second moment in the original state.
]

#pagebreak()

// 43.5　An independent copy and a qubit blind spot
#sheet(13.7pt,12.1pt,20.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 43.5　An independent copy and a qubit blind spot
]
Use a separate rate sample $V$ and multiply only the control score by it. Put $m = bb(E) \( V^2 \)$. The quadratic cost admits the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Independent.lean#L24")[factorization]

$ bb(E) thin Q \( V B \) = m Q \( B \) . $

In this experiment the signal-arm gain is unchanged. The control cost is equivalent to changing the gain to $sqrt(m) thin lambda$. Independent optimization of the two components gives

#numberedeq("123")[$ S_lambda = frac(I, 1 + lambda^2 m) \, #h(2em) O_lambda = I - S_lambda \, #h(2em) m = frac(i \/ S_lambda - 1, lambda^2) . $]

The last equality requires $lambda eq.not 0$ and a transported $i = I > 0$. Even when $V$ has zero mean this detector can register fluctuations.

#statement[#strong[Proposition 32 (qubit counterexample).] Prepare the two eigenstates of Pauli $Z$ and use rate $X$. Since $X Z + Z X = 0$, the same-sample graph contains the perfect template $\( Z \, 0 \)$. Its residual gain vanishes. The independent copy instead measures $X^2 = 1$.]

#graphic("figures/spinrate.svg")[Figure 13　Both sums are one half. At unit gain the two symmetric readings are one half and one quarter.]

The difference is verified with #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Contrast.lean#L89")[explicit complex matrices].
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

#strong[Proof.] Even when $U V eq.not V U$, the mean of $\( U + V \) \( U - V \)$ and its reverse is $U^2 - V^2$. Theorem 18 fixes the offset and coefficient. The two moments #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumProbe.lean#L67")[are recovered exactly] from the symmetric gains on independent copies.

== 43.7　Order can affect the result
Take $rho = \( 1 + Z \/ 2 \) \/ 2$, $B = 2 + Z$ and $V = X$. The numerator of (124) is $7$. Reversing the order gives $upright(t r) \( rho X B^2 X \) = 3$. #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Ordering.lean#L32")[The two values] differ by four. This observable consequence prevents any claim that conservation of the sum uniquely selects a quantum ordering.
]

#pagebreak()

// 43.8　Six operators and the static implication
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 43.8　Six operators and the static implication
]
Represent the two directional rates by self-adjoint triples $Y \, Z$. Measure the dimensionless intrinsic curvature $hat(k)$ separately. On the three basis axes of (79) use the symmetrized moments of (124) and take a linear expectation of the intrinsic term. No joint spectrum of the six entries is required.

$ cal(Q) \( Y \) = Y_0^2 - Y_1^2 - Y_2^2 \, #h(2em) macron(k) = omega \( B^(*) hat(k) B \) \/ b . $

Write $s \, c$ for the two triples of symmetric readings at the same nonzero gain. Decoding componentwise by (81) and (123) yields #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumShape.lean#L102")[the ordered moment formula].

#numberedeq("126")[$ m = frac(b, 2 G) [macron(k) + frac(d_i \( s \) - d_i \( c \), lambda^2)] = frac(omega #scale(x: 120%, y: 120%)[\(] B^(*) \( hat(k) + cal(Q) \( Y \) - cal(Q) \( Z \) \) B #scale(x: 120%, y: 120%)[\)], 2 G) . $]

Denote the bracket by $Xi$. This gives #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumHistory.lean#L93")[the scale relation]

$ m_t - b_t / b_r m_r = frac(b_t, 2 G) \( Xi_t - Xi_r \) . $

#statement[#strong[Theorem 34 (quantum static implication).] In a common history algebra let directional length observables separate spatial records. Use fixed functions of the record for the filter, intrinsic and spatial settings. The time branch depends on the record and its derivative and vanishes at zero derivative. If each length observable is fixed and the slice condition holds, (126) is constant at each location. Ordered variations and their infimum over a fixed class are constant too.]

#strong[Proof.] Separation fixes the record. Its derivative vanishes. Reference transport fixes all six #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumHistory.lean#L56")[raw statistics]. Apply (126), then #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumHistory.lean#L75")[aggregate].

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

In (66) the approximating score can depend on the state. Equation (128) reverses the quantifiers. We prove this #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/CStarScope.lean#L31")[stronger conclusion] below.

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

Each self-adjoint reading needs some finite bound. In a unital $C^(*)$ algebra use $s = norm(X)$. Continuous functional calculus expresses both $s e plus.minus X$ as positive squares $Y^(*) Y$. Filtering preserves positivity. Lean #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/CStarScope.lean#L18")[uses functional calculus directly].

Bounded functions can probe unbounded fields. Reconstructing an unbounded operator still needs spectral and domain information. Equation (129) places no finiteness condition on spatial volume, shell count or total energy.

If $s > 0$ and (129) holds, filter by $s e - X$ and $s e + X$ respectively. Since $X$ commutes with its own polynomials, the sum of the two nonnegative readings gives

$ 0 lt.eq p #scale(x: 120%, y: 120%)[\(] \( s e - X \) \( s e + X \) \( s e - X \) + \( s e + X \) \( s e - X \) \( s e + X \) #scale(x: 120%, y: 120%)[\)] $

$ = 2 s thin \[ s^2 - p \( X^2 \) \] . $

From $p \( \( X - p \( X \) e \)^2 \) gt.eq 0$ we obtain #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Dispersion.lean#L17")[a uniform bound] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Dispersion.lean#L57")[the variance bound]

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
#statement[#strong[Theorem 36 (minimax witness).] Suppose every self-adjoint reading admits a finite bound in (129). For fixed $X$ and $r > 0$ the following three statements #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Minimax.lean#L62")[are equivalent].]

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

Both states are normalized since $e in U$. Positivity and projection to the self-adjoint part let them #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/PairStates.lean#L20")[extend to the algebra]. They agree on $U$, proving (132).

Put $m = \( p + q \) \/ 2$ and $Y = X - j B$. By (130) and the two-square inequality,

$ m \( Y^2 \) gt.eq frac(p \( Y \)^2 + q \( Y \)^2, 2) gt.eq frac(\( p \( Y \) - q \( Y \) \)^2, 4) = r^2 . $

This gives (133), which implies (131) immediately and completes the proof of Theorem 36.

#strong[Proof of Theorem 35.] If (128) fails, set $r = sqrt(delta)$. Equation (131) produces a pair violating (127). Conversely, if (127) fails, order the states to obtain a positive gap. Equation (133) contradicts (66). Apply Theorem 17.

#strong[A measurable witness.] Assume $W \( X \, L \)$ with $L > 0$. The pair in (132) has zero label signal on the slice. In the full experiment use the score $r X \/ L^2$. Equations (53) and (130) give

#numberedeq("136")[$ I_(upright(h i s t o r y)) gt.eq frac(r^2, 2 L^2) \, #h(2em) I_(upright(s l i c e)) = 0 . $]

This #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Visible.lean#L58")[lower bound on loss] holds for arbitrary choices of the two rates.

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

#strong[Proof.] The states agree initially. Equation (137) #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Propagation.lean#L38")[propagates] their agreement by induction. Uniqueness of the limit in (138) gives #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Propagation.lean#L52")[identifiability]. Apply Theorem 35.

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

#strong[Proof.] Theorems 35 and 15 give equality in (139). Take a separating score $X$ with a positive bound $L$. Use the trial score of the first part of (136) with $r$ equal to half the expectation gap. This gives strictly positive #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Anchor.lean#L23")[gain]. Identical states give zero.

For classical geometry the two calibrations need only pass the same independent tests. Equation (128) applies in the pooled state, and (139) supplies the denominator for inversion. Theorem 23 gives #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L46")[the static result] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L56")[the dynamic bounds].

The quantum branch keeps the filter order. Invert the independent-copy moments with the same reference and apply Theorem 34 for #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L75")[the static total] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L87")[the moving correction].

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

On a fixed leaf the normalized area measure is unchanged. Gaussian curvature is divided by $a^2$ and the outward shape operator by $a$, keeping the dimensionless $k \, Z$ fixed. Each tangential rod in (140) has the same #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/ScaledSurface.lean#L22")[temporal rate], giving $Y = R_0 v thin upright(bold(1))$.

With $chevron.l dot.op chevron.r_0$ denoting the reference area average, (82) gives two time-independent coefficients

#numberedeq("141")[$ A = frac(R_0, 2 G) chevron.l k - det Z chevron.r_0 \, #h(2em) B = frac(R_0^3, 2 G) \, #h(2em) m = a \( A + v^2 B \) . $]

Here $A \, B$ vary over the leaves. The first term contains the reference geometry. The second comes from the rate. Equation (141) can be #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/ScaledSurface.lean#L73")[measured independently] using the earlier reference and six current symmetric gains.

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

Thus $m = a \( A + v^2 B \)$ once again. The calculation never moves $F$ past $L$ or a directional observable. The six independent-copy gains of (123) #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/ScaledQuantum.lean#L88")[recover this value].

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

#strong[Proof.] For every finite partition, first express the calibrated masses in terms of six gains. Equation (141) or (143) factors the constant $a > 0$ out of each absolute value. Take the supremum, then the infimum. #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoScales.lean#L33")[Classical] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoScales.lean#L47")[quantum] proofs both derive the reference from identifiability.

At equal absolute speeds $a_r E_(*) \( t \) = a_t E_(*) \( r \)$, even between expansion and contraction. With every direction fixed, $v = 0$ and $a$ is constant. Equation (145) then gives static conservation.

Combine two inputs on a fixed sweep. The triangle inequality shows that $H_sigma$ #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Stretch.lean#L46")[is convex]. An infimum need not preserve convexity. With $D = sup_sigma upright(V a r)_sigma B_sigma$ we still have #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Stretch.lean#L59")[two-sided control]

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

#strong[Proof.] Each surface satisfies $m_j \/ a_j = A + q_j B$. Substitute the first two values in (147). The normalized weights sum to one and their weighted squared speed equals $q_3$. Apply the original variation and selection rules to this predicted profile for the third #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/ReadScale.lean#L55")[global result].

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

#strong[Proof.] For a real constant $c$ the partition definition gives #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Stretch.lean#L21")[homogeneity] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Variation.lean#L98")[the triangle inequality]

$ upright(V a r) \( c f \) = \| c \| thin upright(V a r) \( f \) \, #h(2em) upright(V a r) \( f + g \) lt.eq upright(V a r) \( f \) + upright(V a r) \( g \) . $

Given two finite values, subtract the normalized profiles. This gives finite variation of $\( p - q \) B$. Since $p eq.not q$, the profile $B$ has finite variation. Subtraction then gives the same for $A$. The converse is immediate and gives finiteness at every finite input.

If the reference areal radius is unbounded on the sweep, $B$ in (141) is unbounded. Comparing with one fixed point shows that #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/FiniteSpeeds.lean#L32")[its total variation is infinite]. Hence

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

Lean verifies #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/CapArea.lean#L23")[the angular constant], #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/CapArea.lean#L36")[the directional mean] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/CapArea.lean#L79")[the area implication and minimization]. The next section specifies the geometric data used for the path estimate and limits.
]

#pagebreak()

// 46.3　Checking the random arc estimate
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 46.3　Checking the random arc estimate
]
Measure lengths in units of the sphere radius and write $b = A \/ \( 4 pi a^2 \)$. Let $P_0 \, Q_0$ be the region indicators at the random endpoints. Their values are zero or one, so

$ \| Q_0 - P_0 \| = P_0 + Q_0 - 2 P_0 Q_0 . $

Both means equal $z$. Independence gives product mean $z^2$. We can therefore #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/EndpointLaw.lean#L35")[integrate this identity]. Write $t in \[ 0 \, 1 \]$ for the parameter along each arc and $F_n \( t \)$ for the smooth approximating reading.

Let $A_0 \( s \)$ be normalized parallel area. Let $nu$ have probability density $eta'$ and let $r_n$ denote tube widths tending to zero. At every fixed arc parameter, rotation invariance and change of variables give

#numberedeq("154")[$ g_n = integral A_0 \( r_n u \) thin d nu \( u \) \, #h(2em) bb(E) \| partial_t F_n \( t \) \| = pi / 2 thin 1 / 2 thin 2 / pi thin g_n . $]

The factors are the mean angle, mean absolute projection and ratio of area to volume normalizations. Given this factorization, apply the fundamental theorem of calculus on almost every arc, then #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/ArcTest.lean#L50")[interchange the integrals] to obtain

$ bb(E) \| F_n \( 1 \) - F_n \( 0 \) \| lt.eq g_n \/ 2 . $

Bounded convergence gives the limit $2 z \( 1 - z \)$ on the left. Area is bounded in a fixed small tube and continuous at zero. Thus $g_n arrow.r b$. This proves (152).

Lean obtains #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/ArcTest.lean#L80")[the area bound] from endpoint moments, arc derivatives, integrability, (154) and the local convergence data. The spherical rotation measure, tubular coordinates and geometric changes of variables are justified in the text.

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

Consequently we have #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Compression.lean#L49")[the bounds]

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

The volume bound follows from $0 < H lt.eq 1$ and $sqrt(1 - d) gt.eq 1 - d$. Lean checks both determinant expansions and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Compression.lean#L62")[the volume bound].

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

Apply (152) to the surface and its image. This gives #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/HalfLeaf.lean#L81")[two lower bounds]

#numberedeq("165")[$ b gt.eq 1 \, #h(2em) b' gt.eq 4 z' \( 1 - z' \) = 1 - \( 2 z' - 1 \)^2 gt.eq 1 - d^2 . $]

Integrate with $d mu = d A \/ \( 4 pi \)$. Since $b' = integral J thin d mu$ and $d^2 lt.eq eta \/ 20$, equation (164) gives

#numberedeq("166")[$ integral cal(K)_(+) thin d mu gt.eq b' + 13 / 10 eta b gt.eq 1 + 5 / 4 eta \, quad integral cal(K)_(-) thin d mu gt.eq 1 + eta . $]

Equation (80) gives $2 G m_plus.minus = sqrt(b) integral cal(K)_plus.minus thin d mu$. A partition at the start, this surface and the end makes the total at least twice the mass here. This holds for every sweep and passes to the infimum.

The latitude sweep gives the upper bounds in (102). The second equals the lower bound. This proves (155). Since the specified inputs agree by (98)--(99), the triangle inequality gives (156), #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Separated.lean#L72")[proving Theorem 43].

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

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Minimized.lean#L65")[The proof] derives the reference from (127) and retains the geometry of Theorem 43. Equation (156) excludes a forecast from volume data alone. Equation (168) uses additional directional readings.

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

The two #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/RodSignal.lean#L49")[directional responses] agree at the poles. Averaging over the three principal directions gives $V$. Cancellation of the second term in the volume is exact to all orders.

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

Write $P_k = v + k s \( 1 - z \)$. By (170) the tangential rate matrix multiplied by $rho$ is $tau \( P_k upright(bold(1)) - 3 k s thin u u^top \)$ with $u = \( u_1 \, u_2 \)^top$. Take its #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/RodSignal.lean#L63")[determinant] and use the Gauss equation. Spacetime sectional curvature multiplied by radius squared is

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

This #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/OptimalPair.lean#L65")[result] exhibits sweeps attaining the infimum. Uniqueness of the minimizer is unnecessary. When $s = 0$, both expressions reduce to (153). When $s > 0$,

$ L_(+) - L_(-) = 4 / 3 v s - 31 / 15 s^2 gt.eq 3 / 5 s^2 . $

This #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoRates.lean#L67")[effect of the relative sign] leaves a binary choice if only the magnitudes of the two rates are given.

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

Integrate a smooth approximation of the inside indicator along the arc. This length moment multiplies the directional bound. The normalized gradient integral in the tube still tends to $2 b \/ pi$. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/WeightedArc.lean#L68")[weighted endpoint inequality] follows,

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

Lean establishes the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/PolarMoment.lean#L52")[independent product expansion] by induction on the exponent. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Deficit.lean#L81")[height moment bound] also uses (176). Rotation averages for each weight enter as geometric inputs. At exactly the equatorial area all these even moments agree on both sides for every polar axis.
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

Here $a_1$ denotes the derivative of the auxiliary map. #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/PolarProfile.lean#L29")[Differentiation] gives $d y \/ d x = a_1 \( z \)$ and $L a_1 = A + C z - D z^2$. Conversely, integrating this derivative with the endpoint conditions gives (180). The construction uses no fit to the total energy of a candidate sweep.

From $2 s lt.eq v$ we have $A gt.eq 1$ and $2 D lt.eq C lt.eq 3 v s$. The rate bounds in Section 48.1 give

$ 1 lt.eq L lt.eq 2 \, #h(2em) 0 lt.eq q lt.eq p lt.eq 1 \/ 1000 \, #h(2em) L p lt.eq v s . $

The map is odd, fixes both poles and has #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/PolarProfile.lean#L60")[positive derivative] throughout. Every latitude has exactly one image and one preimage.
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

The identity $B - a_1 = \( 1 - z \) H$ writes the pullback as $B g - \( T \/ B \) thin d x ⊗ d x$ with no polar denominator. Its #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/FaceBound.lean#L32")[Gram determinants] on a tangent pair and a full frame give the area and volume factors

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

This #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/FaceBound.lean#L58")[coefficient bound] lets the extra curvature compensate for an increase of area as the normal turns. Substituting (179) and (182) gives

#numberedeq("184")[$ F_(+)^2 - L^2 J_2^2 = L \( 2 a_1 g_1 - L T \) n^2 + g_1^2 n^4 gt.eq 0 . $]

Both quantities being compared are nonnegative. Taking square roots gives the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/FaceBound.lean#L76")[second inequality].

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

Equation (177) gives $\| M_(j 0) \| lt.eq d$. Multiply (185) by $phi.alt z^j U^l$ and integrate for the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/MixedMeans.lean#L38")[recursion]

#numberedeq("186")[$ M_(j \, l + 1) = sum_(i = 1)^4 c_i M_(j + i \, l) - M_(j \, l + 2) \/ 8 . $]

The absolute value on the right is at most $3 M \/ 8$. Hence $M lt.eq max \( d \, 3 M \/ 8 \)$ and $M lt.eq d$. This #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/MixedMeans.lean#L58")[uniform estimate] requires neither exchange of an infinite series with an integral nor closure at finite order.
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

The sum of the five absolute coefficients is less than $1 \/ 2$. Use the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/VolumeTilt.lean#L73")[mixed moment estimate] in Section 49.6 and apply (152) to the image region. Then

#numberedeq("188")[$ \| delta \| lt.eq 1 / 2 sqrt(b - 1) \, #h(2em) b' gt.eq 1 - delta^2 gt.eq 1 - \( b - 1 \) \/ 4 . $]

This #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/VolumeBias.lean#L52")[bias bound] vanishes at $b = 1$. The coarser estimate (165) missed this property.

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

Thus $sqrt(b) I gt.eq L$, completing the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpLeaf.lean#L74")[separator proof]. The area radius in (172) is essential. It compensates for the possible volume bias of the image.

Along every sweep the enclosed fraction varies continuously from zero to one. The intermediate value theorem supplies a half-volume cut. A partition with the two endpoints and this cut gives at least twice its positive mass in (84). Hence

#numberedeq("191")[$ E_(sigma \, k) gt.eq rho / G L_k . $]

Taking the infimum over all sweeps gives the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/CrossSections.lean#L63")[lower bound] in Theorem 45. No calculation on a named competitor or assumption that the infimum is attained enters this step.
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

Using the two moments yields the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Rotated.lean#L59")[rotated average]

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

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/OptimalPair.lean#L47")[costs of these sweeps] and (191) give the two equalities in (174). #strong[This proves Theorem 45.]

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

#strong[Proof.] Both visits have $rho = 1$, $v = 2 epsilon.alt$ and $s = epsilon.alt$, with opposite relative signs. Equation (171) reduces to (158), so the surface masses are the same as in Section 47. Substitution into (173) and (174) yields the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/ExactVisits.lean#L68")[exact gap]. If the class is only known to contain the original latitude sweep, use the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/ExactVisits.lean#L50")[stronger lower bound] and the upper bound in (102) for the first value.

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

The triangle inequality gives the lower bound. The midpoint attains it, as verified in the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/ExactVisits.lean#L74")[two-event minimax result]. A predictor may be designed for this known pair of possible events. Performance in other universes is a separate question.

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

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/RodSignal.lean#L28")[orientation bound] gives $- 2 lt.eq lambda lt.eq 1$. Conversely every such value is realized on the equator by $r = \( 1 - lambda \) \/ 3$. A fixed direction can be any preassigned oblique direction.

Use a single location on the equator. Set $r = 1 \/ 3$ on the first rod and $r = 0$ on the second. Then

#numberedeq("199")[$ x_(1 \/ 3) = V \, #h(2em) x_0 = V + Sigma . $]

The first #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoRods.lean#L33")[response] equals the mean of the three principal rates. It requires no simultaneous volume measurement elsewhere. The second rod is angular. Since $2 s lt.eq v$, the two magnitudes are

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

#strong[Proof.] Theorem 38 gives a common positive reference at every setting. By (56), (201) recovers the two quantities in (200). If $s > 0$, comparing them determines the relative sign. Substitute $s = \| p - v \|$ in (174) for the two branches. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoRods.lean#L50")[complete implication] covers expansion, contraction and zero rates.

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

#strong[Proof.] First let $p gt.eq v$ and $q gt.eq u$. If $v + u = 0$, both points are the origin. Otherwise set $y = \( p + q \) \/ \( v + u \)$, so $1 lt.eq y lt.eq 3 \/ 2$. Expanding (202) gives the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Secant.lean#L20")[secant identity]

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

The first expression gives $m lt.eq 1 \/ 100$. Splitting at the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/AxisSwitch.lean#L21")[intersection] $\( m \, m \)$ gives squared-coordinate errors exactly $t e$ and $\( 1 - t \) e$. Apply the previous estimates on the two pieces and use the triangle inequality. Interchanging the endpoints handles the other order and completes the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/AxisSwitch.lean#L64")[global bound]. In rate coordinates the two maximum errors need not add up to the original one.

For example (207) gives $m^2 - v^2 = t \( u^2 - v^2 \)$ and the same coefficient for the other coordinate. The common factor is nonnegative and can be taken outside the maximum of the two absolute differences.

To show that the coefficient cannot be reduced take $b = 1 \/ 300$ and $0 < d lt.eq b \/ 5$. Move inward from the boundary point $\( v \, p \) = \( 2 b \, 3 b \)$ to $\( u \, q \) = \( 2 b + 3 d \, 3 b - 2 d \)$. Both points fall in the first case. Substitution gives

#numberedeq("208")[$ e = 12 b d + 9 d^2 \, #h(2em) D \( u \, q \) - D \( v \, p \) = 41 / 18 e - 169 / 6 d^2 . $]

As $d$ decreases to zero, $d^2 \/ e$ tends to zero. This proves #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpConstant.lean#L35")[optimality] over all input pairs in the specified region. A particular history may realize only a curve within it.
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

Since $\( 1 + 9 \/ 40000 \)^2 < 1001 \/ 1000$, (205) gives the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpConstant.lean#L77")[gain bound]. This rounded coefficient is convenient. We make no optimality claim for it.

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

All rows satisfy $2 \| Sigma \| lt.eq V lt.eq 1 \/ 100$. At $lambda = - 2$ both rates in the third row vanish. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Visits.lean#L34")[four evaluations] include this endpoint. Periodicity belongs to this particular solution. The derivation uses no continuous time translation symmetry.
]

#pagebreak()

// 53.2　Field equations between visits
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 53.2　Field equations between visits
]
Matching four visits alone would allow arbitrary splicing. Check (213) at all real times. Write $B = 1 + lambda J \/ 2$. Bounding sines and cosines by one and differentiating twice gives componentwise estimates

#numberedeq("214")[$ \( \| B \| \, \| dot(B) \| \, \| dot.double(B) \| \) & lt.eq \( 5 \/ 2 \, 1 \, 3 \/ 4 \) \,\ \( \| M \| \, \| dot(M) \| \, \| dot.double(M) \| \) & lt.eq \( 3 \/ 2 \, 1 \/ 2 \, 1 \/ 4 \) . $]

For example $\| dot.double(a) \| lt.eq epsilon.alt \( 4 dot.op 5 \/ 2 + 4 + 3 \/ 4 \)$ and $\| dot.double(f) \| lt.eq epsilon.alt \( 3 \/ 2 + 1 + 1 \/ 4 \)$. The amplitude restriction gives #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/UniformBands.lean#L38")[uniform bounds]

#numberedeq("215")[$ \( \| a - 1 \| \, \| dot(a) \| \, \| dot.double(a) \| \) & lt.eq \( 1 \/ 200 \, 1 \/ 100 \, 1 \/ 50 \) \,\ max { \| f \| \, \| dot(f) \| \, \| dot.double(f) \| } & lt.eq 1 \/ 200 . $]

The component calculations, pole cancellations and stress estimates of Sections 41.2--41.5 need only the derivative relations and these bounds. For each fixed direction and amplitude, specify the matter target functions once by (107) and (108), then vary independently. The identity field and the metric from (213) satisfy the Einstein and matter Euler equations and the strict dominant energy condition.

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L71")[component check] spans the history. All four visits use one matter model. Examples for different directions can have different couplings. Existence for a prescribed standard matter model remains open.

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

Insert the four rows of Section 53.1 in (198) and Theorem 45. With both axes available the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/VisitTable.lean#L40")[optimized results] are as follows.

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

Rows 1 and 3 have the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/VisitTable.lean#L60")[same signal], as do rows 2 and 4. All rows have $X = 1$ and $R = sin chi$. Even the full spatial shape together with one directional rate leaves at least one pair of visits indistinguishable with unequal totals.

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

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L80")[joint proof] connects the field equations, energy condition, identical inputs and strictly positive error bound on the same solution. A conserved information total appended to the rod still leaves the missing direction unresolved.
]

#pagebreak()

// 53.5　Attaining the bound
#sheet(13.7pt,12.1pt,22.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 53.5　Attaining the bound
]
Choose $lambda = 3 \/ 40$, realized by $r = 37 \/ 120$ on the equator. The signals $83 epsilon.alt \/ 40$ and $77 epsilon.alt \/ 40$ differ. Define a function of the raw rate alone that returns the arithmetic mean of the two true values at each signal and any value elsewhere. By (218) the two distances agree, so all four errors equal the right side of (217). With this #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L55")[attainment construction],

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

// 55　Part IV　Isolation, directions and shear
#sheet(12.9pt,8.7pt,15pt)[
= 55　Part IV　Isolation, directions and shear
One rod missed directional information in Section 53. Even a complete set of directions leaves a different question. In one physical theory with no outside world, can two preparations with identical data at one time become distinguishable later?

Separate three assertions. Write $I_s \( p \, q \)$ for the optimal gain (53) on slice $s$ and allow all history tests for $I_(upright(h))$. The two gains $S_(s \, c) \, O_(s \, c)$ use six directional offsets $c$. The last line requires a separate measurement protocol for $E$.

$ S_(s \, c) + O_(s \, c) = I_s \, #h(2em) I_s = I_(upright(h)) \, $

$ \[ thin forall i \, med ell_i \|_(\[ s \, t \]) = upright(c o n s t .) thin \] med arrow.r.double med E \( t \) = E \( s \) . $

The first equality is an orthogonal decomposition within one experiment. The second requires retention of correlations across times at each slice. The third also requires gravitational units and an aggregation rule. Each step admits a separate test.

#strong[Plan.] We first exhibit gravitational branching without external input. A proposed bound on internal couplings then leads to a sharp threshold. We measure shear in six directions, compare classical and quantum readings, and apply the full argument to two closed spacetime models. Spatial rest still means constant lengths in all comoving directions on an interval. Matter fields may evolve.

== 55.1　Two routes through the argument
For universality start with the shared past in Theorem 52, then the same round three-sphere in Theorem 72, the zero in Theorem 77 and the noncompact end in Theorem 85. These test identifiability, uniqueness, nonvanishing and finiteness separately. Repairing one need not repair the other three.

For the positive argument, Theorems 54 and 55 give dynamics, Theorems 61 and 62 give conservation and inversion, and Theorem 66 connects inversion to gravitational mass. Theorem 82 starts from specific matter equations. Theorem 84 supplies solutions for direct substitution. Appendix B matches inputs to proof parameters.
]

#pagebreak()

// 56　A common past without an external source
#sheet(12.65pt,7.8pt,14pt)[
= 56　A common past without an external source
Take a periodic space $T^3$ with metric $- d t^2 + a^2 \( t \) d upright(bold(x))^2$ and set $8 pi G = 1$. Matter is a spatially homogeneous canonical real scalar. Write $H = dot(a) \/ a \, med y = dot(phi.alt)$. Fix a single potential for all solutions. For real $x$ put

#numberedeq("220")[$ q = \( max { x \, 0 } \)^(1 \/ 4) \, quad f = - 1 - 8 / 7 x q^3 \, quad V \( x \) = 3 f^2 - 8 x q^2 . $]

The equations involve the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Potential.lean#L86")[continuous derivative] $V' \( x \) = - 12 f q^3 - 12 q^2$. At zero the difference quotients follow directly from the powers. Here $V'$ #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Failure.lean#L19")[fails local Lipschitz continuity]. At $x = u^4 \, med u arrow.b 0$ its leading term is $- 12 u^2$.

The density and pressure are $rho = y^2 \/ 2 + V$ and $p = y^2 \/ 2 - V$. For $x gt.eq 0$ expansion gives

#numberedeq("221")[$ V - 13 / 7 = 192 / 49 q^14 + 8 / 7 \( q - 1 \)^2 sum_(j = 0)^5 \( j + 1 \) q^j med gt.eq 0 . $]

On the other side $V = 3$. Thus all homogeneous data satisfy the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Torus.lean#L28")[dominant energy condition] $rho gt.eq \| p \|$. Branching requires no negative density, open boundary or externally switched source. We check this condition to characterize the example. The conservation proof below does not use it.

== 56.1　The waiting time labels a solution
The constrained equations, in proper time, are

#numberedeq("222")[$ 3 H^2 = rho \, quad 2 dot(H) = - 3 H^2 - p \, quad dot(y) = - 3 H y - V' \( phi.alt \) . $]

Choose $b in bb(R)$ and set $u = \( t - b \)_(+)$. The following functions solve the equations even at the join.

#numberedeq("223")[$ phi.alt = u^4 \, quad y = 4 u^3 \, quad H = - 1 - 8 / 7 u^7 \, quad a = exp \( - t - u^8 \/ 7 \) . $]

#strong[Check.] Along the solution $q = u \, med f = H$, so $y^2 \/ 2$ cancels the last term of the potential. The last two equations follow from $dot(H) = - 8 u^6$ and $dot(y) = 12 u^2$. Only powers of $u$ of degree at least two are differentiated at the join. The one-sided derivatives agree. The checks cover #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Torus.lean#L46")[the scalar equation and constraints] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/ScalarRicci.lean#L28")[all sixteen trace-reversed Ricci components].

Take $b < c$. For $t lt.eq b$ both complete homogeneous data sets $\( a \, H \, phi.alt \, y \)$ equal $\( e^(- t) \, - 1 \, 0 \, 0 \)$. By $t = c$ the volumes, rates and fields differ. From the same earlier clock surface these differences are specified by elapsed proper time and physical readings. The parameter $b$ never enters the potential or equations.
]

#pagebreak()

// 56.2　Limits on redefining the two parts
#sheet(12.9pt,8.7pt,15pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 56.2　Limits on redefining the two parts
]
#statement[#strong[Theorem 52 (Obstruction from identical pasts).] Allow any settings and the entire record up to the present. Suppose the sum vanishes on equal records and is strictly positive on unequal ones. On the two branches of (223) such a sum cannot agree at all times.]

#strong[Proof.] Apply #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/NoGo.lean#L26")[the two requirements] before and after the records diverge. Point preparations in (53) give #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/ScalarRicci.lean#L38")[a numerical refinement]. For $s lt.eq b < c$ all directions and offsets yield

#numberedeq("224")[$ S_s + O_s = 0 \, #h(2em) S_c + O_c = 1 \/ 2 . $]

#graphic("figures/directional-branch.svg")[Figure 19　One potential and one past. The scalar field and the spatial rate separately reveal the split.]

Storing the future branch label in the past requires an extra physical degree of freedom. The example allows a $C^1$ potential and leaves intact Einstein--matter results under the usual well-posedness hypotheses. It identifies a missing premise between absence of an exterior and distinguishability of histories.

#strong[Quantifiers.] Instruments may differ at every time and retain every past measurement. If matching records always give zero total gain, varying the instrument cannot remove the contradiction. Restricting isolated systems to those with unique initial-value evolution would exclude this example by adding a separate source of uniqueness.
]

#pagebreak()

// 57　From isolation to identifiable histories
#sheet(12.9pt,8.7pt,15pt)[
#metadata("coupling") <coupling>
= 57　From isolation to identifiable histories
== 57.1　A principle of bounded response across levels
Specify the fields, external inputs and clock independently. At each level $n = 0 \, 1 \, dots.h$ take normalized readings $X_(n i) \( t \)$ of norm at most one. The level may count support size, product degree or resolution. The family of indices $i$ may be arbitrarily large. Fix the levels and normalization before comparing states.

On each finite time window we propose the following #strong[internal coupling principle]. Take positive nondecreasing $w_n$. Next-level readings at the same time approximate each internal derivative in norm. Write $P_(n i)$ for the coupling to the exterior. The bar denotes norm closure and sums are finite.

#numberedeq("225")[$ dot(X)_(n i) - P_(n i) in overline({sum_k c_k X_(n + 1 \, j_k) : med c_k in bb(R) \, med sum_k \| c_k \| lt.eq w_n}) . $]

#numberedeq("226")[$ sum_(n = 0)^oo 1 / w_n = oo . $]

Physical isolation gives $P = 0$. Equations (225) and (226) require separate checks of interaction range and strength. They refer to no pair of times, history inversion or energy. Internal couplings may vary with time. We will prove that the second condition is the exact threshold for a uniform guarantee from these bounds.

#strong[Independent check.] Suppose an internal equation at level $n$ uses at most $m_n$ terms, each with normalized coefficient of magnitude at most $a_n$. Start with the bound $m_n a_n$. One plus its running maximum is a positive nondecreasing envelope. Test (226) on that envelope before solving for the time evolution of any pair of preparations.

Cancellations can improve a bound obtained by counting. Failure of (226) for a coarse estimate only limits that estimate. The counterexample below concerns a guarantee over an entire class of equations.
]

#pagebreak()

// 57.2　An estimate using finitely many levels
#sheet(12.65pt,7.8pt,14pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 57.2　An estimate using finitely many levels
]
Begin with real discrepancies $d_(k i)$ bounded by one in absolute value. Let $J_(s t)$ be the closed interval with endpoints $s \, t$. Whenever all next-level discrepancies on $J_(s t)$ are bounded in magnitude by $M gt.eq 0$, require

#numberedeq("227")[$ \| d_(k i) \( t \) - d_(k i) \( s \) \| lt.eq w_k \| t - s \| M . $]

Require this on every subinterval. A #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Locality.lean#L41")[two-sided mean-value bound] gives it for zero input and the corresponding pointwise derivative bound. We will also derive it directly from (225).

Let $B_n \( s \)$ mean that for all $k \, i$ we have $\| d_(k i) \( s \) \| lt.eq 2^(k - n)$. Normalization makes only $k < n$ relevant for precision. Put $delta_n = 1 \/ \( 4 w_n \)$.

#statement[#strong[Theorem 53 (Propagation at finite precision).] For nonnegative integers $n \, m$,]

#numberedeq("228")[$ B_(n + m) \( s \) \, quad \| t - s \| lt.eq sum_(k = n)^(n + m - 1) delta_k quad arrow.r.double quad B_n \( t \) . $]

In particular, if $0 < w_k lt.eq C \( k + 1 \)$ and $n gt.eq 1$,

#numberedeq("229")[$ B_(n 2^m) \( s \) \, quad \| t - s \| lt.eq m \/ \( 8 C \) quad arrow.r.double quad B_n \( t \) . $]

== 57.3　Descending one level at a time
#strong[Proof.] Suppose $B_(n + 1) \( s \)$ and $\| t - s \| lt.eq delta_n$. Start with a coarse bound $\| d_(k i) \| lt.eq \( 2^(- n) + A \) 2^k$ over the whole interval, initially with $A = 1$. For $k < n$, use $w_k lt.eq w_n$ and (227) to obtain, at every $u$ on the interval,

#numberedeq("230")[$ 2^(- k) \| d_(k i) \( u \) \| lt.eq 2^(- n - 1) + 1 / 4 thin 2 \( 2^(- n) + A \) = 2^(- n) + A \/ 2 . $]

For $k gt.eq n$ the unit bound suffices. We may therefore #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Threshold.lean#L77")[halve the excess] repeatedly on the same interval. Let it tend to zero to get $B_n \( t \)$. #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Arrival.lean#L33")[Split the interval] into the required durations and descend from larger indices to prove (228). No interchange of infinite differentiation and summation is needed.

Under the linear bound each term from $n$ to $2 n - 1$ is at least $1 \/ \( 8 C n \)$. Each doubling thus contributes at least $1 \/ \( 8 C \)$. Iteration proves (229).

#strong[Exact consequence.] If all initial discrepancies vanish, then for any $n$ condition (226) supplies a finite $m$ covering the given time span. Thus $B_n \( t \)$ holds for every $n$. Fix $k$ and let $n$ grow to conclude that #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Arrival.lean#L73")[all discrepancies vanish]. This proof works both into the past and into the future.
]

#pagebreak()

// 57.4　How fast may internal couplings grow?
#sheet(12.35pt,7.3pt,13pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 57.4　How fast may internal couplings grow?
]
#statement[#strong[Theorem 54 (Sharp threshold for a uniform guarantee).] Fix positive nondecreasing $w_n$. The following conditions are equivalent.]

#strong[A.] Condition (226) holds.

#strong[B.] In every differentiable real system with the unit bound, zero input and the pointwise derivative bound used in (227), simultaneous zeros at one instant persist.

#strong[C.] In every complex $C^(*)$ algebra, normalized zero-input fields satisfying (225) that all lie in a closed real star subalgebra at one instant remain in it in both directions.

#strong[Sufficiency.] B was proved above. For C, use the underlying real normed space and quotient by the closed subspace. The quotient map $T$ is contractive. Put $d_(k i) = norm(T X_(k i))$. By (225), whenever the next level is bounded by $M$,

#numberedeq("231")[$ norm(T dot(X)_(k i)) lt.eq w_k M \, quad \| d_(k i) \( t \) - d_(k i) \( s \) \| lt.eq norm(T X_(k i) \( t \) - T X_(k i) \( s \)) . $]

Apply the triangle inequality to finite sums and pass to norm limits. A mean-value bound on the vector curve gives (227) without differentiating a norm at zero. The initial quotient vanishes and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Subspace.lean#L47")[stays zero].

== 57.5　A counterexample with infinitely many levels
#strong[Necessity.] If the series in (226) converges, set $T_n = sum_(j gt.eq n) 2 \/ w_j$. Let $r \( x \)$ be zero for $x lt.eq 0$. For $0 < x < 1$ let it equal $3 x^2 - 2 x^3$. Set it to one for $x gt.eq 1$. Set

#numberedeq("232")[$ x_n = 1 / 2 w_n \( t - T_(n + 1) \) \, quad d_n = r \( x_n \) \, quad a_n = 1 / 2 w_n r' \( x_n \) . $]

When $a_n eq.not 0$ we have $d_(n + 1) = 1$. Hence $dot(d)_n = a_n \( t \) d_(n + 1)$ with $0 lt.eq a_n lt.eq w_n$. The zero solution and this nonzero one satisfy #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Cascade.lean#L76")[the same homogeneous equations]. All components vanish at zero. Level zero reaches one by $T_0$.

#graphic("figures/directional-cascade.svg")[Figure 20　Left, the rising segments for geometric growth. Right, cumulative durations for two coupling bounds.]

Multiply $d_n$ in $bb(C)^2$ by the projection $\( 0 \, 1 \)$. Initial values lie in the equal-coordinate subalgebra but #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Binary.lean#L55")[later leave it]. Both B and C fail. The threshold concerns a uniform guarantee. A particular system may admit better bounds or uniqueness through other constraints.
]

#pagebreak()

// 58　Identifying the entire history
#sheet(12.65pt,7.8pt,14pt)[
= 58　Identifying the entire history
== 58.1　From a slice to products across times
Specify a unital history $C^(*)$ algebra $frak(A)$. Use real star homomorphisms $j_s : frak(B)_s arrow.r frak(A)$ for unital slice readings. Impose two kinematic conditions. First, the current slice can approximate each current field. Second, fields at all times together generate the history algebra under real linear combinations, products, adjoints, the unit and norm limits. Include the imaginary unit as a constant field if needed.

#statement[#strong[Theorem 55 (Isolation and history states).] Under these kinematics, if bounded response holds on each finite window, physical isolation implies]

#numberedeq("233")[$ overline(j_s \( frak(B)_s \)) = frak(A) \, #h(2em) p compose j_s = q compose j_s med arrow.r.double med p = q . $]

#strong[Proof.] Fix $s$ and use C of Theorem 54 with the closed subalgebra on the left. It contains each field at every time, so #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Histories.lean#L44")[generation proves the first equality]. For every state, positivity and normalization give $\| p \( X \) \| lt.eq norm(X)$ on self-adjoint readings. Symmetrize approximants using $X + X^(*)$ to obtain #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/ClosedRange.lean#L53")[the second assertion]. Equality of states here is tested on all self-adjoint observables.

== 58.2　What isolation actually transmits
History includes products at several times. Equal one-point means at every time still allow different joint laws. Equation (233) puts every ordered product in one slice closure without presuming its expectation has already been measured on the slice. This relates to the time-slice condition in algebraic quantum field theory \[31,39\]. Here generation by one slice is a conditional conclusion.

By the full-state criterion in Theorem 35, for arbitrary preparations $p \, q$ and clock slices $s \, t$,

#numberedeq("234")[$ I_s \( p \, q \) = I_(upright(h)) \( p \, q \) = I_t \( p \, q \) . $]

The quantity transmitted is the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Histories.lean#L62")[optimal gain] in (53). This determines neither its split in a particular experiment nor a conversion from information to joules. A history test separating the preparations makes #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Conservation.lean#L60")[the saved reference strictly positive]. Identical preparations give a conserved zero, unusable as a divisor.

#strong[Independence check.] No input, bounds on internal couplings and completeness of the field list play separate roles. Adjoining an unlisted independent binary system to the history can leave (225) intact while breaking generation. Allowing branching makes (224) contradict (234) directly. Both failures are visible before introducing gravitational mass.
]

#pagebreak()

// 58.3　Local quantum interactions
#sheet(12.35pt,7.3pt,13pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 58.3　Local quantum interactions
]
Consider a Heisenberg reading $X$ and set $ℏ = 1$. At time $t$ only finitely many self-adjoint local terms $H_alpha$ act directly on this reading. They may depend on time and position. For each contact require a joint local algebra containing the pair of operators, with its whole unit ball covered by next-level readings.

#numberedeq("235")[$ dot(X) = P + sum_alpha i \[ H_alpha \, X \] \, #h(2em) 2 sum_alpha norm(H_alpha) lt.eq C \( n + 1 \) . $]

#statement[#strong[Theorem 56 (Local quantum systems).] If (235) holds for every reading at every level with a common $C > 0$ on each window, the kinematics of Section 58.1 hold and external input vanishes, then (233) and (234) follow.]

#strong[Proof.] For $norm(X) lt.eq 1$ we have $norm(i \[ H_alpha \, X \]) lt.eq 2 norm(H_alpha)$. Divide each nonzero term by this bound to obtain a next-level element. Zero terms may be dropped. This gives #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Commutator.lean#L50")[\(225)]. Apply #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Stability.lean#L56")[divergence for linear bounds] and Theorem 55.

For instance, grade two-site interactions on a bounded-degree graph by support size when each contact adds at most one site. Uniform bounds on contact count per site and local norms suffice. The estimate here controls errors from higher levels, a separate question from spatial propagation speed \[40\]. It requires no convergent sum defining a global Hamiltonian.

== 58.4　Time-dependent quadratic fields
On a finite window rescale all basic fields $z_i$ by one common factor to make their norms at most one. After isolation, let each derivative be a finite real combination of constants, linear terms and ordered quadratic terms with absolute coefficient sum at most $C$. Coefficients may vary while product order is retained.

#statement[#strong[Theorem 57 (Slice generation for quadratic fields).] If each slice has access to its basic fields and all times together generate the history, one slice distinguishes history states.]

#strong[Proof.] At level $n$ list ordered products of length at most $n + 1$, including the empty product. Submultiplicativity gives the unit bound. Differentiate a product of length $m$,

#numberedeq("236")[$ frac(d, d t) \( z_1 dots.h.c z_m \) = sum_(j = 1)^m z_1 dots.h.c z_(j - 1) dot(z)_j z_(j + 1) dots.h.c z_m . $]

Each term has length at most $m + 1$ and the combined coefficient sum is at most $m C$. This #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Quadratic.lean#L33")[constructs the hierarchy] for Theorem 54. Initial products lie in the same closed subalgebra. At the other endpoint take words of length one and undo the rescaling. Each window admits its own normalization.

Four real gravitational variables below have this form. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/EinsteinModel.lean#L48")[operator model with specified product order] also satisfies the conclusion. This extension concerns algebraic dynamics only. A constraint algebra and a physical state space for quantum gravity remain separate questions.
]

#pagebreak()

// 58.5　From classical trajectories to probability laws
#sheet(12.65pt,7.8pt,14pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 58.5　From classical trajectories to probability laws
]
An instantaneous state may be a point in a real normed space. Take differentiable paths with a common continuous clock factor $N$ and common input $P$. Let the internal vector field $F$ be $C^1$.

#numberedeq("237")[$ dot(x) = N F \( x \) + P \, quad dot(y) = N F \( y \) + P \, quad norm(dot(x) - dot(y)) lt.eq C norm(x - y) . $]

#strong[Derivation.] The union of segments joining $x \, y$ at each time of a finite window is compact as a continuous image of two compact intervals in product. Both $D F$ and the clock factor are bounded on the relevant sets. Apply the mean-value estimate along each segment. Scale the difference into the unit ball, repeat its norm at every level and take a constant bound. The argument for (227) gives #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Cauchy.lean#L20")[equality throughout from equality at one instant]. Here even a common known input is allowed. For isolation set it to zero.

#statement[#strong[Theorem 58 (From trajectories to preparations).] Let $Omega$ be a standard Borel space of distinct physical histories. For a measurable injective snapshot $f_s$ into a countably separated space, (234) holds for arbitrary probability laws $p \, q$ and the common gain is positive for distinct laws.]

== 58.6　Inverting probability laws and obtaining a reference
#strong[Proof.] By the measurable embedding theorem \[38\], $f_s$ has a #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/View.lean#L31")[measurable inverse] on its image. Push a probability law onto that image and back to obtain

#numberedeq("238")[$ \( f_s^(- 1) \)_(*) \( f_s \)_(*) p = p \, #h(2em) \( f_s \)_(*) p = \( f_s \)_(*) q med arrow.r.double med p = q . $]

Composition in both directions matches all bounded measurable predictors. Their first and second moments under both preparations agree, as do the supremal gains. Lean constructs #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/View.lean#L66")[this experiment] on the actual image.

For distinct measures choose a measurable event $B$ of unequal probabilities. Use the score $2 upright(bold(1))_B - 1$, whose square is one. Multiply it by the probability difference and use zero on the control arm. Substitution in (53) gives #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/EventTest.lean#L50")[the lower bound]

#numberedeq("239")[$ I_(upright(h)) \( p \, q \) gt.eq 1 / 2 \[ p \( B \) - q \( B \) \]^2 > 0 . $]

Below we do not presume injective snapshots. We first prove from the common equations and clock that agreement of gravity and matter data at one instant fixes the whole record. Only then do we apply Theorem 58. Coordinate labels describing the same physical history must first be removed.
]

#pagebreak()

// 59　All directions in one experiment
#sheet(12.35pt,7.3pt,13pt)[
= 59　All directions in one experiment
== 59.1　From lengths to the rate tensor
Fix a time slice at a marked spatial point. Use comoving coordinates transported along the temporal normal with lapse $N > 0$. Let $h$ be the spatial metric and $R > 0$ an independently measured length at this instant. On a surface use the area radius. Choose an orthonormal frame for $h$ at this point. Differentiate at fixed material vectors before taking frame components.

#numberedeq("240")[$ K = frac(R, 2 N) partial_t h \, #h(2em) ell_d = sqrt(h \( d \, d \)) \, #h(2em) d^top K d = R / N thin partial_t log ell_d . $]

The last formula holds for a direction $d$ of unit length at the event. It #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Lengths.lean#L92")[follows directly] from $2 ell_d dot(ell)_d = dot(h) \( d \, d \)$. This $K$ is dimensionless with expansion positive. In other coordinates remove the metric change due to the drift of the markings first.

#numberedeq("241")[$ theta = 1 / 3 "tr" K \, #h(2em) sigma = K - theta upright(bold(1)) \, #h(2em) d^top K d = theta + d^top sigma d . $]

Here $theta$ is one third of the usual volume expansion times $R$. Even a full history of the local volume element directly gives only trace information. Shear has five independent components and may persist at constant volume.

== 59.2　Six icosahedral lines
Set $g = 1 \/ sqrt(5) \, med p = \( 1 - g \) \/ 2 \, med q = \( 1 + g \) \/ 2$. In cyclic order $\( i \, j \) = \( 1 \, 2 \) \, \( 2 \, 3 \) \, \( 3 \, 1 \)$ choose six unoriented lines. Retain their labels on the instrument.

#numberedeq("242")[$ d_(i j)^plus.minus = sqrt(p) thin e_i plus.minus sqrt(q) thin e_j \, #h(2em) x_(i j)^plus.minus = p K_(i i) + q K_(j j) plus.minus 2 g K_(i j) . $]

#graphic("figures/directional-frame.svg")[Figure 21　Six lines yield six marked rates. Reversing a rod leaves the quadratic form unchanged.]

Since $p + q = 1 \, med p q = g^2 = 1 \/ 5$, each vector has unit length and the absolute cosine between any distinct lines is $g$. Equation (242) follows by #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Icosahedron.lean#L77")[expanding the quadratic form] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/RodExperiment.lean#L38")[reading actual rods]. This configuration is related to spherical designs \[41\]. All coefficients and the inverse below can be checked directly.
]

#pagebreak()

// 59.3　Why six rods cover all directions
#sheet(12.65pt,7.8pt,14pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 59.3　Why six rods cover all directions
]
#statement[#strong[Theorem 59 (Directional inversion and frame independence).] The map $K mapsto x$ is bijective. The mean of the six readings is $theta$. Their mean square depends only on the trace and the size of the shear.]

#numberedeq("243")[$ Q \( x \) = 1 / 6 sum_(j = 1)^6 x_j^2 = frac(\( "tr" K \)^2 + 2 norm(K)_F^2, 15) = theta^2 + 2 / 15 norm(sigma)_F^2 . $]

#strong[Proof.] Let $a \, b \, c$ denote the means within the three successive pairs. Use $\( p + q \, p q \) = \( 1 \, 1 \/ 5 \)$ to solve the cyclic linear system, obtaining

#numberedeq("244")[$ K_11 = frac(3 - 5 g, 4) a - 1 / 2 b + frac(3 + 5 g, 4) c \, quad K_12 = frac(5 g, 4) \( x_12^(+) - x_12^(-) \) . $]

Cycle the indices for the remaining components. Substitution verifies #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Icosahedron.lean#L97")[the left inverse] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Icosahedron.lean#L103")[the right inverse]. The linear step works for components in any real vector space. For real components sum the squares within pairs. The cross terms cancel and $p^2 + q^2 = 3 \/ 5$ gives (243).

Orthogonal changes preserve the trace and the trace of the square, hence #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Objectivity.lean#L32")[the mean square]. The labeled components still distinguish directions. Frame independence of the mean square is compatible with recovery of direction.

== 59.4　Why use these six lines?
#statement[#strong[Theorem 60 (Optimal conditioning for six directions).] For any six unit directions write $Q_D \( K \)$ for the equal-weight mean square. Suppose that for every real symmetric tensor]

#numberedeq("245")[$ a norm(K)_F^2 lt.eq Q_D \( K \) lt.eq b norm(K)_F^2 . $]

Then $a lt.eq 2 \/ 15 \, med b gt.eq 1 \/ 3$. The design (242) attains both bounds. For the Frobenius and root mean square norms on the two sides the minimum condition number is $sqrt(5 \/ 2)$.

#strong[Proof.] Testing the identity matrix gives the second inequality. For the first, use five trace-free matrices. Let $D = "diag" \( 1 \, - 1 \, 0 \)$ and $E = "diag" \( 1 \, 1 \, - 2 \)$. Each of $F \, L \, M$ has ones in one symmetric off-diagonal pair and zeros elsewhere. Expand the quartic for a unit direction and average to get

#numberedeq("246")[$ 3 \[ Q_D \( D \) + Q_D \( F \) + Q_D \( L \) + Q_D \( M \) \] + Q_D \( E \) = 4 . $]

The weighted sum of squared norms is $30$, so $30 a lt.eq 4$. Equation (243) and $norm(K)_F^2 = 3 theta^2 + norm(sigma)_F^2$ give #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/TightFrame.lean#L32")[the attaining design]. This optimality concerns the linear directional measurement. Gain errors require a separate calculation.
]

#pagebreak()

// 60　Directional symmetry and order information
#sheet(12.35pt,7.3pt,13pt)[
#metadata("directions") <directions>
= 60　Directional symmetry and order information
== 60.1　Choose the template before sampling a direction
Retain the signal and control arms of (53). On the control arm select one of the six directions uniformly and multiply its score $B$ by $x_j - c_j$. The instrument sets the offset $c$. Both arms use the same pair of preparations. Choose predictors before the draw, independently of which direction will be sampled. The draw is independent of the label and preparation being scored.

Write $Q_(upright(p))$ for the quadratic prediction cost in the pooled preparation. Quadratic scaling gives #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Gains.lean#L27")[the actual mean cost]

#numberedeq("247")[$ 1 / 6 sum_j Q_(upright(p)) \( \( x_j - c_j \) B \) = D_c Q_(upright(p)) \( B \) \, #h(2em) D_c = Q \( x - c \) . $]

Replace the cost in (55) by $\[ Q_(upright(p)) \( A \) + D_c Q_(upright(p)) \( B \) \] \/ 2$ and retain signal functional $L \( A \) \/ 2$. Define #strong[symmetry information] as the optimal gain on the template $A = B$. Define #strong[order information] as the least remaining predictive gain, taking a supremum over residual scores before the infimum over templates.

In equal-weight coordinates the template has reflection slope $sqrt(D_c)$. Optimizing separately before averaging defines a different experiment. Rods physically supply the directional settings. The preparation alone need not determine a metric.

== 60.2　Exchange between symmetry and order
#statement[#strong[Theorem 61 (Directional symmetry--order conservation).] The two quantities are nonnegative. For every slice and setting,]

#numberedeq("248")[$ S_(s \, c) = frac(I_s, 1 + D_c) \, #h(2em) O_(s \, c) = frac(D_c I_s, 1 + D_c) \, #h(2em) S_(s \, c) + O_(s \, c) = I_s . $]

At $c = 0$, equation (243) gives

#numberedeq("249")[$ O_(s \, 0) / S_(s \, 0) = theta^2 + 2 / 15 norm(sigma)_F^2 \, #h(2em) I_s > 0 . $]

Under Theorem 55 the sum at any time and setting equals the same history gain. Requiring this equality relative to history for all states is equivalent to slice identifiability.

#strong[Proof.] Change the control coordinate to $sqrt(D_c) B$ and use the residual experiment in (55) for #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Gains.lean#L34")[both optimizations]. Even for $D_c = 0$ a free signal arm with zero control gives the same supremum. Use (234) across times and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Conservation.lean#L49")[the criterion of Theorem 35] for the converse.

With positive reference, #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Gains.lean#L47")[zero order gain at zero offset is equivalent to a zero tensor]. This tests instantaneous rest. It makes no claim about thermodynamic entropy or a unique amount of information independent of the preparation pair.
]

#pagebreak()

// 60.3　Seven settings with a reference
#sheet(12.65pt,7.8pt,14pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 60.3　Seven settings with a reference
]
Save one early sum $i > 0$. At the later time transmit only symmetry gains. Now let $e_j$ denote the unit vectors of the six-dimensional offset space. All settings use the same tensor at the event. Repeated trials estimate the population gains.

#statement[#strong[Theorem 62 (Minimum with a reference).] For arbitrary real symmetric three-dimensional tensors, seven fixed settings in (248) are necessary and sufficient. Use zero and the six unit offsets to obtain]

#numberedeq("250")[$ D_c = i \/ S_(t \, c) - 1 \, #h(2em) x_j = frac(1 + 6 \( D_0 - D_(e_j) \), 2) . $]

#strong[Proof.] #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Conservation.lean#L56")[Transport across time] gives $I_t = i$. Subtract two squared distances. The cross term retains the signed component. Equation (244) then yields #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Gains.lean#L66")[the entire tensor].

For at most six offsets take one base point $b$. Differences from it span at most five dimensions. Choose a nonzero orthogonal vector $v$. The points $b + v \, b - v$ are equidistant from every offset. Surjectivity in (244) realizes them as #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Gains.lean#L70")[distinct admissible tensors], indistinguishable even if both gains are transmitted.

This counts offset settings of one instrument. A single plane determinant or prior knowledge of repeated eigenvalues can change the minimum.

== 60.4　What the saved reference buys
#statement[#strong[Theorem 63 (An eighth setting without a reference).] With unknown $I_t > 0$ and symmetry gains alone, universal recovery of the real tensor takes exactly eight fixed offsets. No choice of seven suffices.]

#strong[Sufficiency.] Add $- e_1$ to (250). A second difference of reciprocals eliminates every tensor component, yielding #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Calibration.lean#L93")[a local reference]

#numberedeq("251")[$ I_t^(- 1) = 3 (1 / S_(t \, e_1) + 1 / S_(t \, - e_1) - 2 / S_(t \, 0)) . $]

#strong[Necessity.] If the seven offsets lie in an affine hyperplane, use reflection again. Otherwise six linear equations obtained by subtraction give a #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Reflection.lean#L19")[circumcenter] $o$. Suppose $Q \( o - c \) = r$ for these offsets. Choose $Q \( z \) = \( 1 + r \) \/ 2$. For $x = o + z \, med y = o + 2 z$ expansion gives

#numberedeq("252")[$ 1 + Q \( y - c \) = 2 \[ 1 + Q \( x - c \) \] . $]

Take $I_t = 1 \/ 4 \, 1 \/ 2$ respectively. All seven symmetry gains agree. Both references are realized on #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Calibration.lean#L25")[a four-point system]. One saved sum therefore replaces exactly one current setting. If both gains are available now, their sum also supplies a reference.
]

#pagebreak()

// 60.5　Worst error for seven settings
#sheet(12.65pt,7.8pt,14pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 60.5　Worst error for seven settings
]
#statement[#strong[Theorem 64 (Sharp bound for calibrated errors).] Suppose corresponding values of $D_c$ in two records differ by at most $epsilon gt.eq 0$ at the seven settings. The tensors output by (250) and (244) satisfy]

#numberedeq("253")[$ norm(K - K')_F^2 lt.eq 225 / 2 epsilon^2 . $]

#strong[Proof.] Write $a$ for the discrepancy at zero offset, $v_j$ for the differences of reconstructed rates and $s$ for their sum. Using $\| v_j - 3 a \| lt.eq 3 epsilon$ and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/TightFrame.lean#L44")[the inverse norm identity],

#numberedeq("254")[$ norm(K - K')_F^2 = 5 / 4 sum_j v_j^2 - 1 / 8 s^2 lt.eq 135 / 2 epsilon^2 + 45 a^2 - 1 / 8 \( s - 30 a \)^2 . $]

Use $a^2 lt.eq epsilon^2$. For actual directional data set each of the first five entries to $1 \/ 10 plus.minus 3 epsilon$ respectively and both last entries to zero. The discrepancy at zero is $epsilon$, and each unit offset has that magnitude, with $s = 30 a$. This gives #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Noise.lean#L53")[exact attainment].

This constant applies after calibration. Taking reciprocals amplifies error near zero gain. The same number cannot simply be applied to raw data without a gain floor.

== 60.6　Returning to four round visits
The universe of Section 53 visits the same round metric four times. Use its length units and notation, with two tangential axes and one radial axis at the equator. Take $s$ signed.

#numberedeq("255")[$ K = "diag" \( v + s \, v + s \, v - 2 s \) \, quad theta = v \, quad Q \( x \) = v^2 + 4 / 5 s^2 . $]

#statement[#strong[Theorem 65 (Ambiguity and recovery at round visits).] At the first two visits, equal references give equal zero-offset gains separately for symmetry and order, yet the optimized totals differ. Under the sweep and geometry assumptions of Theorem 45 the seven equatorial symmetry gains and a positive reference reconstruct the optimized totals at all four visits in the same history.]

#strong[Proof.] Replace $s$ at a general latitude by $s sin^2 chi$ to check #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Revisit.lean#L24")[every actual rod]. The first two visits have identical mean rates and opposite shear. Thus #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Revisit.lean#L54")[both zero-offset gains agree] at every latitude. Formula (249) retains only squared shear.

Recover signed $K$ by (250). At the equator, insert $theta \, K_11$ into the two-rod rule (203). #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Revisit.lean#L72")[All four values agree] with the geometric computation, the first strictly exceeding the second. A scalar sensitive to shear can still miss orientation. For this restricted family the two-rod rule itself uses fewer readings.
]

#pagebreak()

// 61　From directional conservation to an energy including gravity
#sheet(12.65pt,7.8pt,14pt)[
= 61　From directional conservation to an energy including gravity
== 61.1　Which part of shear enters a surface?
At a point of a two-surface let $nu$ be the spatial unit normal and let $u \, v$ be an orthonormal tangent pair. Restrict $K$ to the tangent plane to obtain the dimensionless rate matrix $Y$ for the future normal. Write $"cof" K$ for the cofactor matrix.

#numberedeq("256")[$ d_nu \( K \) = det Y = K \( u \, u \) K \( v \, v \) - K \( u \, v \)^2 = nu^top "cof" \( K \) nu . $]

#numberedeq("257")[$ d_nu \( K \) = theta^2 - theta thin nu^top sigma nu + norm(sigma nu)^2 - 1 / 2 norm(sigma)_F^2 . $]

#strong[Proof.] Expand the product of the two quadratic forms and subtract the squared mixed term. This gives the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Cofactor.lean#L44")[cofactor form] on $u times v$. Since $u times v = plus.minus nu$, orientation sign cancels. Substitute $K = theta upright(bold(1)) + sigma$ and use zero trace to obtain #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Cofactor.lean#L56")[the second formula]. Both are polynomial identities valid at singular matrices.

In a principal frame let $K$ have eigenvalues $r_1 \, r_2 \, r_3$. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Cofactor.lean#L50")[directional weights] give

#numberedeq("258")[$ d_nu \( K \) = nu_1^2 r_2 r_3 + nu_2^2 r_3 r_1 + nu_3^2 r_1 r_2 . $]

== 61.2　Where gravitational calibration enters
A two-surface also supplies normalized area measure, area radius $R$, dimensionless intrinsic curvature $k$ and dimensionless deformation $Z$ along the spatial outward normal. They are read from the spatial metric on the surface and its neighborhood. The same marking rule chooses the tangent frame. Equal area alone does not determine these inputs.

Use the independent local tests of Section 38.1. Independent mixing and exchange constrain a bilinear term. Flat quadratic patches set the zero. Weak-field circular orbits supply the dimensional factor. Theorem 20 then polarizes the response for arbitrary inputs. This gives

#numberedeq("259")[$ m \( S \, t \) = frac(R, 2 G) ⟨k - det Z + d_nu \( K \)⟩_A = frac(R^3, 2 G) chevron.l cal(K) chevron.r_A . $]

The first equality combines #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Screen.lean#L52")[rods and calibration tests]. The second uses the Gauss equation in Section 38.3. The spacetime sectional curvature $cal(K)$ may be nonzero in vacuum. This mass includes gravity without adding a coordinate-dependent gravitational density pointwise to matter.

No canonical generator or temporal boundary variation enters. An endpoint term leaving the metric, markings, tests and equations unchanged leaves (259) unchanged. This establishes endpoint independence for the stated measurement. Choices of aggregation still produce a computable difference in a closed universe.
]

#pagebreak()

// 61.3　From six physical rods to a whole-system reading
#sheet(12.65pt,7.8pt,14pt)[
#metadata("newenergy") <newenergy>
#[#show heading.where(level:2):it=>firstsub(it.body)
== 61.3　From six physical rods to a whole-system reading
]
For a nonempty sweep class $cal(W)$ fix an ordered parameter set $J$ and all material labels. Each sweep should cover the system as in Section 39. Use zero at a degenerate end only after establishing a zero mass limit. Write $m_w \( l \, t \)$ for the surface mass (259) on sweep $w$ at $l$. Require integrable surface responses.

#numberedeq("260")[$ E_(cal(W)) \( t \) = inf_(w in cal(W)) "Var"_J m_w \( dot.op \, t \) med in \[ 0 \, + oo \] . $]

#statement[#strong[Theorem 66 (From rods to the aggregate).] Take an isolated system as in Theorem 55 and two preparations separated by a history test. Impose the local conditions and tests of Section 61.2 on every surface. Require differentiability of the metric components at measurement and an orthonormal tangent frame completed by a third direction. One earlier sum, seven later symmetry gains per point and spatial geometry determine (260). When all directional lengths remain fixed, both the full mass profiles and the total are strictly conserved.]

“Whole” here uses the additive variation rule of Section 39. The answer may be infinite for infinite systems. The theorem establishes equality of readings and bounds on their change without presuming an attaining sweep.

== 61.4　Steps of the static proof
#strong[Step 1. History.] Theorem 55 derives identifiability from internal coupling and zero input. Theorem 61 makes the saved sum available to later directional experiments. Distinguishable preparations give positivity. Curvature response plays no role here.

#strong[Step 2. Local reading.] Take the logarithmic length derivative in (240) along each marking. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/RodExperiment.lean#L38")[six physical directions] give (242). Apply (250) to the symmetry gains they produce. Restriction of the recovered $K$ gives $Y$. Three routes now agree surface by surface,

#numberedeq("261")[$ m_w^(upright(g a i n s)) \( l \, t \) = m_w^(upright(r o d s)) \( l \, t \) = m_w^(upright(c a l)) \( l \, t \) . $]

#strong[Step 3. Spatial rest.] Hold the lengths of every marked vector fixed throughout the time domain, including neighborhoods of each surface. Polarization fixes the metric and hence the area measure and $R \, k \, Z$. Vanishing temporal derivatives give #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Lengths.lean#L36")[the zero tensor] even with varying clock rates. Zero derivatives at one instant would be insufficient.

#strong[Step 4. Aggregation.] Equal surface masses give equal partition sums on each sweep. Take the supremum and then the infimum over the same class for #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Ledger.lean#L74")[strict conservation]. Complete metric data also suffice directly in step 3. The extra role of information conservation lies in remote reconstruction in step 2.
]

#pagebreak()

// 61.5　Moving systems and limits of the inference
#sheet(12.9pt,8.7pt,15pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 61.5　Moving systems and limits of the inference
]
For principal stretches with material metric $sum_j a_j^2 thin eta_j^2$ in a fixed comoving coframe we have $r_j = R dot(a)_j \/ \( N a_j \)$. Substitution of (258) and (259) in (260) gives

#numberedeq("262")[$ E_(cal(W)) = inf_w "Var"_J lr([frac(R, 2 G) ⟨k - det Z + sum_(upright(c y c)) nu_i^2 r_j r_k⟩_A], size: #85%) . $]

For rotating principal axes differentiate the material metric itself and use (257). Differentiating only instantaneous eigenvalues can miss the motion of the axes. Curvature and area also depend on the spatial distribution of scales. Formula (262) usually cannot reduce to a function of volume alone.

Put $Delta = sup_w "Var"_J \[ m_w \( dot.op \, t \) - m_w \( dot.op \, u \) \]$. Apply the triangle inequality for variation on each sweep and take infima to obtain #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Ledger.lean#L63")[the two bounds]

#numberedeq("263")[$ E_(cal(W)) \( t \) lt.eq E_(cal(W)) \( u \) + Delta \, #h(2em) E_(cal(W)) \( u \) lt.eq E_(cal(W)) \( t \) + Delta . $]

These bounds avoid subtracting infinities. They compare given geometric records. Forecasting from a single time still requires dynamics. We next treat quantum readings and then derive integrable transport laws in closed universes without spherical symmetry.

#strong[Local test.] Take a patch normal to the third principal axis with dimensionless rates $u \, - u \, 0$. Volume rate vanishes, yet the tangent contribution is $- u^2$. For a normal along the first axis the contribution is zero. Both ratios in (249) are $4 u^2 \/ 15$. Even when the shear norm is known its direction relative to the surface matters.

This also explains the variation of a mass difference in (263). Controlling its maximum value allows increasingly rapid oscillations along the sweep. On the unit interval $sin \( 2 pi n l \) \/ n$ tends uniformly to zero, yet its total variation is four for each positive integer $n$.
]

#pagebreak()

// 62　Quantum directional measurements
#sheet(12.35pt,7.3pt,13pt)[
= 62　Quantum directional measurements
== 62.1　Symmetry and order with fluctuations
Take an independently prepared probe state $omega$ and a filter $B$. Follow the ordering in Section 43 and let $b = omega \( B^(*) B \) > 0$. For self-adjoint $X$ put

#numberedeq("264")[$ m \( X \) = omega \( B^(*) X^2 B \) \/ b \, #h(2em) q \( Y \) = 1 / 6 sum_(i = 1)^6 m \( Y_i \) . $]

Take six self-adjoint components of $K$ and form the real combinations $Y$ in (242). On each copy measure just one selected combination. Replace the coefficient in (247) by $q \( Y \)$ and keep both optimizations. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/QuantumGain.lean#L25")[optimization formulas] still give

#numberedeq("265")[$ S = frac(I, 1 + q \( Y \)) \, quad O = frac(I q \( Y \), 1 + q \( Y \)) \, quad S + O = I . $]

Use the same definitions of operator mean $theta$ and trace-free part $sigma$. #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/QuantumFrame.lean#L69")[Polarization of operator squares] gives

#numberedeq("266")[$ q \( Y \) = m \( theta \) + 2 / 15 (sum_i m \( sigma_(i i) \) + 2 sum_(i < j) m \( sigma_(i j) \)) . $]

Expand squares of sums and differences. Cross terms cancel in pairs in their original order. No trace state or commutation between components is required. Variances contribute on the right. Squaring means would discard them.

== 62.2　A blind spot for all real offsets
Now write $K = \( X \, Y \, Z \, P \, Q \, T \)$ for the three diagonal and three cyclic off-diagonal entries. Denote the six readings (242) by $L \( K \)$. Mark direction three as surface normal. The quantity needed is

#numberedeq("267")[$ d = m \( \( X + Y \) \/ 2 \) - m \( \( X - Y \) \/ 2 \) - m \( P \) . $]

In the deterministic commuting limit this is $X Y - P^2$. In general one obtains the symmetric combination of $X Y$ and $Y X$, with both inside the filter.

#statement[#strong[Theorem 67 (Indistinguishability with the same filter).] Even with both gains for all real six-dimensional offsets and a positive reference, recovery of (267) need not be possible.]

#strong[Proof.] Use the maximally mixed two-level state and identity filter. For Pauli matrices $A = sigma_x \, med C = sigma_z$ we have $A^2 = C^2 = 1$ and $A C + C A = 0$. Set

#numberedeq("268")[$ K_1 = "diag" \( A \, A \, C \) \, quad K_2 = "diag" \( A \, C \, A \) \, #h(2em) \( d_1 \, d_2 \) = \( 1 \, 0 \) . $]

All directional means vanish, so offsets #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Offsets.lean#L40")[add only their mean square] $Q \( c \)$. Both unshifted mean squares are $11 \/ 15$. Hence #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Pauli.lean#L75")[the complete offset curves agree] while their marked-plane responses differ.
]

#pagebreak()

// 62.3　Uncertainty remaining after every offset
#sheet(12.9pt,8.7pt,15pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 62.3　Uncertainty remaining after every offset
]
#statement[#strong[Theorem 68 (Exact interval and minimax error).] Given $q = q \( L \( K \) \)$, every filter satisfies]

#numberedeq("269")[$ - 15 / 4 q lt.eq d lt.eq 9 / 4 q \, #h(2em) \| d + 3 / 4 q \| lt.eq 3 q . $]

For the common centered curve $c mapsto q + Q \( c \)$ with identity filter, every point of the interval is attained. The least worst-case absolute error using only this curve is $3 q$.

#graphic("figures/directional-quantum.svg")[Figure 22　A single offset curve allows an interval of curvature readings. The distance from the midpoint to either endpoint gives the worst error.]

#strong[Bound.] #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Interval.lean#L25")[Regroup the nonnegative terms] in (266) for the marked plane, obtaining

#numberedeq("270")[$ 15 q = 5 / 3 m \( X + Y \) + 3 m \( Z + \( X + Y \) \/ 3 \) + m \( X - Y \) + 4 \[ m \( P \) + m \( Q \) + m \( T \) \] . $]

Keep the squares controlling the positive or the negative terms in (267) to get the interval. Its midpoint is $- 3 q \/ 4$.

More explicitly, positivity of the second moments gives two inequalities that can be checked separately.

$ d lt.eq 1 / 4 m \( X + Y \) lt.eq 9 / 4 q \, #h(2em) - d lt.eq 1 / 4 m \( X - Y \) + m \( P \) lt.eq 15 / 4 q . $

The first uses coefficient $5 \/ 3$ in (270), the second uses $1 \, 4$. Without further moments no smaller common radius will cover both sides about the midpoint. We now check whether dropping these nonnegative terms permits equality.
]

#pagebreak()

// 62.4　Realizing the whole interval with two levels
#sheet(12.9pt,8.7pt,15pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 62.4　Realizing the whole interval with two levels
]
#strong[Endpoints and interior.] Keep the same mixed state and identity filter. Only one Pauli matrix $A$ is needed. For given $q \, d$ take nonnegative roots

#numberedeq("271")[$ u^2 = frac(45 q + 12 d, 32) \, #h(2em) v^2 = frac(45 q - 20 d, 32) . $]

Nonnegativity of both right sides is exactly the interval in (269). Put

#numberedeq("272")[$ K = "diag" \( \( u + v \) A \, \( u - v \) A \, - 2 u A \/ 3 \) . $]

Substitution into (270) and (267) gives

#numberedeq("273")[$ 15 q = 20 / 3 u^2 + 4 v^2 \, #h(2em) d = u^2 - v^2 . $]

Every directional observable is a real multiple of $A$ and hence centered. All $d$ produce #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Twin.lean#L45")[the same curve]. Any predictor outputs just one value on that curve. Its two possible endpoints differ by $6 q$. At one endpoint the error is at least $3 q$, making #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/SharpInterval.lean#L60")[the midpoint minimax].

This stronger ambiguity occurs even with commuting components. It arises from averaging six second moments and using only scalar shifts. Section 62.2 separately shows its presence for noncommuting components.

#strong[Endpoint check.] Fix $q = 1$. At $u = 0$ we get $v^2 = 15 \/ 4$ and contribution $- 15 \/ 4$. At $v = 0$ we get $u^2 = 9 \/ 4$ and contribution $9 \/ 4$. With the same positive reference both gains are $I \/ 2$ at zero offset. Even over all offsets the instrument returns the same function

$ c mapsto (frac(I, 2 + Q \( c \)) \, thin frac(I \[ 1 + Q \( c \) \], 2 + Q \( c \))) . $

The fixed mixed state and filter preclude explaining the gap by changing the preparation or instrument normalization. For $q = 0$ the endpoints merge and (269) already determines $d = 0$.
]

#pagebreak()

// 63　Completing the quantum measurements
#sheet(12.65pt,7.8pt,14pt)[
= 63　Completing the quantum measurements
== 63.1　Three fixed real combinations
#statement[#strong[Theorem 69 (Minimum extra measurements for a marked plane).] Given a positive reference, allow gains at all real offsets. If one may also measure fixed real combinations of the six original directional operators, universal recovery of (267) requires and is achieved by three combinations. Each can be probed on a separate preparation. It suffices to transmit one symmetry gain per combination.]

#strong[Upper bound.] Equation (244) remains an inverse on the real vector space of self-adjoint operators. This prescribes the following combinations in advance,

#numberedeq("274")[$ A_0 = \( X + Y \) \/ 2 \, #h(2em) A_1 = \( X - Y \) \/ 2 \, #h(2em) A_2 = P . $]

For each $A_j$ fill all six input slots with that observable. Equation (265) recovers its #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/QuantumGain.lean#L35")[filtered second moment]. Given $s_0 \, s_1 \, s_2$, use

#numberedeq("275")[$ d = \( i \/ s_0 - 1 \) - \( i \/ s_1 - 1 \) - \( i \/ s_2 - 1 \) . $]

Realize the linear combination on the instrument before measuring its square. Postprocessing six classical mean records alone cannot recover the mixed second moments. This distinction matters especially for noncommuting observables.

== 63.2　What any two settings miss
#strong[Lower bound.] First construct two real tensors. Split the coordinates using triples $a \, b$ indexed from zero,

#numberedeq("276")[$ J \( a \, b \) = \( a_0 + a_1 \, a_0 - a_1 \, b_0 - 2 a_0 \/ 3 \, a_2 \, b_1 \, b_2 \) . $]

Write $W \( b \) = 3 b_0^2 + 4 b_1^2 + 4 b_2^2$. In these coordinates let $q = Q \( L \( J \) \)$. Then

#numberedeq("277")[$ 15 q = 20 / 3 a_0^2 + 4 \( a_1^2 + a_2^2 \) + W \( b \) \, quad d = a_0^2 - a_1^2 - a_2^2 . $]

After composing any two fixed measurements with $L$, choose #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/TwoMaps.lean#L35")[nonzero common kernel vectors] $a \, b$ in the respective three-dimensional subspaces. With $w = \( a_0 \, - a_1 \, - a_2 \)$ put

#numberedeq("278")[$ gamma = - frac(20 a_0^2 \/ 3 - 4 \( a_1^2 + a_2^2 \), W \( b \)) \, quad K_plus.minus = J \( w plus.minus a \, \( gamma plus.minus 1 \) b \) . $]

The kernel conditions match the two readings. The choice of $gamma$ cancels the odd part of $q$, but $d_(+) - d_(-) = 4 norm(a)^2 > 0$. Multiply every component by one Pauli matrix. The two combinations agree #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/MinimumTaps.lean#L24")[even as operators]. Centering matches the whole offset family. This proves the claim for fixed combinations. Adaptive and general joint measurements lie outside this comparison.
]

#pagebreak()

// 63.3　From filtered readings to an energy including gravity
#sheet(12.65pt,7.8pt,14pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 63.3　From filtered readings to an energy including gravity
]
Return to the notation of Section 43. Use the filter weight $b$ as the length scale, $k$ for the intrinsic input and three self-adjoint components $Z_0 \, Z_1 \, Z_2$ for the spatial normal. Use (275) for the temporal normal and three square moments for the spatial normal. Define

#numberedeq("279")[$ F = frac(omega \( B^(*) k B \), b) + d - m \( Z_0 \) + m \( Z_1 \) + m \( Z_2 \) \, #h(2em) m_(upright(f)) = frac(b, 2 G) F . $]

By #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Ordered.lean#L40")[ordered calibration] this equals the reading in Section 43 with the full curvature operator between $B^(*) \, B$. Two probes using one positive reference give #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Ordered.lean#L55")[a local scale relation including fluctuations]

#numberedeq("280")[$ m_(upright(f)) \( t \) - b_t / b_u m_(upright(f)) \( u \) = frac(b_t, 2 G) \( F_t - F_u \) . $]

Under this rule take local state expectations before variation along a sweep. Taking absolute values of signed quantities before averaging generally changes the result. The order of operations and the sweep choice must be specified for both classical and quantum systems.

== 63.4　A quantum criterion for spatial rest
#statement[#strong[Theorem 70 (Whole-system consequence for quantum instruments).] Assume Theorem 55 applies and the preparations are separated by a history test. Use a fixed probe state and positive filter weights. At each site all marked length operators together determine the spatial configuration $g$. Filter, intrinsic and outward inputs depend only on that configuration. Temporal rates depend on $g \, dot(g)$ and vanish at zero velocity.]

All sums of the two gains agree. The sweep total from (279) is recovered by the measurements above and obeys the analogues of (263) in motion. Time-independent length operators in all directions imply strict conservation of the total.

#strong[Proof.] Reduce each reading by #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/QuantumChain.lean#L28")[the saved positive reference] and (265). Formula (275) gives #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/QuantumTotal.lean#L63")[the whole profile]. Apply the triangle inequality for variation. Under spatial rest, separation by lengths fixes the configuration. Its derivative vanishes, fixing #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/QuantumTotal.lean#L36")[all surface data]. This completes #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/QuantumChain.lean#L38")[the inference starting at isolation].

Fixed mean lengths alone generally do not suffice. Comparable length operators and filtered experiments are explicit inputs. Theories of quantum gravity lacking such clocks or instruments still require a separate construction.
]

#pagebreak()

// 64　A gravitational experiment with no outer boundary
#sheet(12.65pt,7.8pt,14pt)[
= 64　A gravitational experiment with no outer boundary
== 64.1　A three-sphere with two independent scales
On the unit three-sphere in $bb(C)^2$ use points $\( cos chi thin e^(i phi.alt) \, sin chi thin e^(i psi) \)$ with $0 lt.eq chi lt.eq pi \/ 2$ and both angles of period $2 pi$. In the interior set

#numberedeq("281")[$ alpha = sin chi cos chi thin \( d phi.alt - d psi \) \, #h(2em) beta = cos^2 chi thin d phi.alt + sin^2 chi thin d psi . $]

Use a biaxial homogeneous metric with $N \, a \, b$ positive functions of time $s$. Here $b$ is the length scale on the fiber. The two horizontal scales agree.

#numberedeq("282")[$ d s_4^2 = - N^2 d s^2 + a^2 \( d chi^2 + alpha^2 \) + b^2 beta^2 \, #h(2em) D = N^(- 1) partial_s . $]

The spatial metric is $a^2$ times the unit round metric plus $\( b^2 - a^2 \) beta^2$. The representation $beta = "Im" \( macron(z)_1 d z_1 + macron(z)_2 d z_2 \)$ gives a smooth extension over the two limiting circles and invariance under the unitary group. Only angular coordinates degenerate there.

#numberedeq("283")[$ x = 1 \/ a \, quad y = b \/ a^2 \, #h(2em) U = D a \/ a \, quad V = D b \/ b . $]

The principal rates are $U \, U \, V$. A nonzero $V - U$ directly measures anisotropic expansion.

== 64.2　Covering all of space by tori
The interior level sets of $chi$ are flat tori since their metric coefficients are angle independent. The regions $0 lt.eq chi' lt.eq chi$ grow from tubes about a circle to the whole three-sphere. Use this sweep and its isometric images as the admissible class of Hopf torus sweeps. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/HopfMetric.lean#L28")[two-dimensional determinant] gives

#numberedeq("284")[$ A = 4 pi^2 a b sin chi cos chi \, quad R = R_0 sqrt(sin \( 2 chi \)) \, quad R_0 = sqrt(pi a b \/ 2) . $]

Use the orthonormal surface coframe $\( a alpha \, b beta \)$ and outward normal $a^(- 1) partial_chi$. With $partial_chi alpha = 2 cot \( 2 chi \) alpha$ and $partial_chi beta = - 2 alpha$, differentiation of the metric gives

#numberedeq("285")[$ Y = R mat(delim: "(", U, 0; 0, V) \, #h(2em) Z = R mat(delim: "(", 2 x cot \( 2 chi \), - y; - y, 0) . $]

For example, let $m \, n$ be coframe readings on a fixed material vector. The outward deformation divided by $R$ is $2 x cot \( 2 chi \) m^2 - 2 y m n$. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/HopfMetric.lean#L49")[cross term] comes from twisting of the fiber direction in space. Diagonal entries alone would incorrectly give zero for $det Z$.
]

#pagebreak()

// 64.3　Exact total for the entire sweep
#sheet(12.35pt,7.3pt,13pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 64.3　Exact total for the entire sweep
]
#statement[#strong[Theorem 71 (Scaling for Hopf sweeps).] Put $u = 2 chi in \[ 0 \, pi \]$. Under the independent tests of Section 38 let $Psi = y^2 + U V$. The torus profile and sweep total are]

#numberedeq("286")[$ m \( u \) = frac(R_0^3, 2 G) Psi thin \( sin u \)^(3 \/ 2) \, #h(2em) E_(upright(H)) = R_0^3 / G \| Psi \| . $]

#strong[Proof.] Flatness gives $k = 0$. From (285), $det Y = R^2 U V \, med det Z = - R^2 y^2$. The latter is independent of the cotangent entry. Substitution in (259) gives #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/HopfMetric.lean#L85")[the signed mass].

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/HopfSweep.lean#L33")[continuous limits] of mass vanish at both ends even if individual deformation components diverge. Sine rises on the first half and falls on the second. Add the two variations for nonnegative profiles and use invariance under sign reversal for negative ones to obtain #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/HopfSweep.lean#L56")[twice the absolute peak]. All isometric images give the same profile, hence also the same infimum.

Equation (286) is invariant under increasing reparametrizations of the clock. It depends on scales, the spatial twist and two rates. No Einstein equation has yet been used.

== 64.4　Can one universe give two totals?
#statement[#strong[Theorem 72 (Two coverage rules).] On the same round three-sphere take $a = b \, med U = V$. Write $E_(upright(S))$ for the spherical sweep total. Both the spherical and the toroidal sweep cover the space and use the local response (259). They give]

#numberedeq("287")[$ E_(upright(S)) = a / G \( 1 + a^2 U^2 \) \, #h(2em) E_(upright(H)) = \( pi \/ 2 \)^(3 \/ 2) E_(upright(S)) > E_(upright(S)) > 0 . $]

#graphic("figures/directional-scans.svg")[Figure 23　Stereographic cross section of the tori and the two mass profiles. Their maximum area radii differ.]

#strong[Proof.] Use (153) for spheres. Substituting $R_0 = a sqrt(pi \/ 2)$ in (286) gives #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/PathChoice.lean#L39")[the strict inequality]. Taking the infimum over the union would simply select the smaller value. The comparison concerns two specified classes and leaves the global minimum over all surfaces open.

The difference persists even at $U = 0$. Endpoint independence of the local instrument and information conservation leave the aggregation rule undetermined.
]

#pagebreak()

// 65　Dynamics in a closed vacuum model
#sheet(12.65pt,7.8pt,14pt)[
= 65　Dynamics in a closed vacuum model
== 65.1　From metric to connection
To test the gravitational content of (286), first evaluate the vacuum Einstein equations. Put $eta = phi.alt + psi$. Rotate $\( d chi \, alpha \)$ in the horizontal plane and write

#numberedeq("288")[$ lambda_1 = cos eta thin d chi + sin eta thin alpha \, quad lambda_2 = - sin eta thin d chi + cos eta thin alpha \, quad lambda_3 = beta . $]

Using $d eta = 2 beta - 2 cot \( 2 chi \) alpha$ and the derivatives before (285), obtain the cyclic #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Coframe.lean#L39")[structure equations] $d lambda_i = - 2 lambda_j and lambda_k$. Thus $\( N d s \, a lambda_1 \, a lambda_2 \, b lambda_3 \)$ is an orthonormal coframe. Denote the dual frame by $T \, X \, Y \, Z$. These letters now denote vector fields.

Write $h = 2 \/ b$. The nonzero brackets follow by antisymmetry from

$ \[ T \, X \] = - U X \, quad \[ T \, Y \] = - U Y \, quad \[ T \, Z \] = - V Z \, $

#numberedeq("289")[$ \[ X \, Y \] = 2 y Z \, #h(2em) \[ Y \, Z \] = h X \, #h(2em) \[ Z \, X \] = h Y . $]

For example $nabla_X Y = y Z$, $nabla_Z X = \( h - y \) Y$ and $nabla_X X = U T$. Check the connection componentwise by #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Connection.lean#L58")[zero torsion] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Connection.lean#L63")[metric compatibility]. Only derivatives along $T$ can change the coefficients.

== 65.2　Spacetime curvature and the vacuum constraint
Set $H = 2 U + V$. Use $cal(R) \( A \, B \) = \[ nabla_A \, nabla_B \] - nabla_(\[ A \, B \])$ for curvature. Contract by tracing the map $A mapsto cal(R) \( A \, B \) C$. All off-diagonal entries vanish. Since $h y = 2 x^2$, #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Ricci.lean#L19")[the remaining entries] are

#numberedeq("290")[$ upright(R i c)_(T T) = - 2 \( D U + U^2 \) - \( D V + V^2 \) \, $]

#numberedeq("291")[$ upright(R i c)_(X X) = upright(R i c)_(Y Y) = D U + H U + 4 x^2 - 2 y^2 \, quad upright(R i c)_(Z Z) = D V + H V + 2 y^2 . $]

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Ricci.lean#L27")[sectional curvature] of the mixed spatial plane $X Z$ is exactly $Psi$. In the horizontal plane it is $4 x^2 - 3 y^2 + U^2$. This independently checks the curvature factor in (286).

#statement[#strong[Theorem 73 (Vacuum component equations).] Within (282), $upright(R i c) = Lambda g$ is #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Ricci.lean#L37")[equivalent] to the following equations with rates as in (283),]

#numberedeq("292")[$ C = 4 x^2 - y^2 + U^2 + 2 U V - Lambda = 0 \, $]

#numberedeq("293")[$ D U = Lambda - 4 x^2 + 2 y^2 - H U \, #h(2em) D V = Lambda - 2 y^2 - H V . $]

Solve the spatial equations for the derivatives, then use the temporal equation for the constraint. Reverse the substitution for sufficiency. Differentiating with $D x = - U x \, med D y = \( V - 2 U \) y$ gives $D C = - 2 H C$.
]

#pagebreak()

// 65.3　Why one slice identifies vacuum histories
#sheet(12.35pt,7.3pt,13pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 65.3　Why one slice identifies vacuum histories
]
Use a continuous positive $N$ and common $Lambda$ on one interval. Treat $\( x \, y \, U \, V \)$ as four basic fields. Equation (293) and the length derivatives give an internal quadratic law with zero input. No unique solution operator is presumed.

On a compact window take $M > 0$ bounding the lapse and the magnitudes of all four fields. Divide each field by $M$. One derivative produces constant and quadratic terms. The largest quadratic coefficient sum occurs in $D U$ and is $4 + 2 + 2 + 1 = 9$. Thus one can take

#numberedeq("294")[$ w_n = \( \| Lambda \| + 9 M^2 \) \( n + 1 \) . $]

#strong[Injectivity.] For two solutions on this clock, form one pair in $bb(C)^2$ per variable. If their initial $\( a \, b \, U \, V \)$ agree, all four pairs lie in the closed equal-coordinate star subalgebra. Equations (236) and (294) allow Theorem 54. Equality persists at the other endpoint. Using $a = 1 \/ x \, med b = y \/ x^2$ gives #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/VacuumUnique.lean#L54")[equality of the physical tuples].

After removing duplicate records every slice #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Ensemble.lean#L38")[separates history labels]. With the measurability conditions of Theorem 58, any two distinct probability laws on histories thus give a positive conserved reference.

== 65.4　A vacuum shear transport law
#statement[#strong[Theorem 74 (Shear-driven transport).] For vacuum solutions of (282) put $J = a^3 \( Psi - Lambda \/ 3 \)$. Then]

#numberedeq("295")[$ D Psi = U \( Lambda - 3 Psi \) + 3 \( V - U \) y^2 \, #h(2em) D J = 3 a^3 y^2 \( V - U \) . $]

#strong[Proof.] Differentiate $Psi = y^2 + U V$ and substitute (293). Before using the constraint the derivative contains one extra term $- V C$. Equation (292) removes it. Use $D \( a^3 \) = 3 U a^3$ in the product rule to cancel the terms proportional to $Psi$. No integration constant is postulated as energy.

Between two times the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Transport.lean#L55")[fundamental theorem of calculus] gives

#numberedeq("296")[$ J \( t \) = J \( s \) + integral_s^t 3 N a^3 y^2 \( V - U \) thin d z . $]

Evaluate the integrand at $z$. Equation (286) now yields

#numberedeq("297")[$ E_(upright(H)) \( t \) = frac(R_0 \( t \)^3, G) lr(|Lambda / 3 + frac(J \( t \), a \( t \)^3)|) . $]

Integrate signed curvature before taking the absolute value. Even if the source for $J$ vanishes, the area radius can change. Transport between two times uses no assumption of time translation symmetry.
]

#pagebreak()

// 65.5　Two instruments and an independent forecast
#sheet(12.9pt,8.7pt,15pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 65.5　Two instruments and an independent forecast
]
#statement[#strong[Theorem 75 (Complete inference for the closed vacuum model).] Take two distinct preparation laws on the vacuum history family above. Probe one specified actual history. The seven-offset instrument, one horizontal rod with the vacuum constraint, and initial signed curvature with transport (296) all give the total (286).]

#strong[Proof.] The preceding argument gives injectivity and a positive reference. Order rates along a horizontal tangent, fiber and spatial normal as $R thin "diag" \( U \, V \, U \)$. Recover this tensor by Theorem 62 and combine with spatial data for #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/HopfDetector.lean#L35")[all surface readings].

The second instrument uses $a$ as length unit. One of the six directions lies in the horizontal plane and has rate $a U$. Denote its single-direction symmetry gain (56) by $s_h$. Eliminate $U V$ by (292) to get

#numberedeq("298")[$ 2 Psi = Lambda - 4 x^2 + 3 y^2 - frac(i \/ s_h - 1, a^2) . $]

No division by $U$ is needed. Use (297) for the third calculation. In the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/VacuumMeter.lean#L27")[combined proof] the laws calibrate the instrument and the actual history supplies geometry. Averaging over geometries would change the question. Biaxial shape and the vacuum constraint are what make one rod sufficient.

#strong[Inputs of the three tests.] The first uses seven offsets and spatial data on each leaf, allowing a general symmetric tensor. The second uses a single horizontal channel given biaxial geometry and the vacuum constraint. The third also reads shear and lapse across the interval. It checks consistency between direct curvature measurements at the endpoints.

For example, two measurements with equal signed initial $J \( s \)$, equal final lengths and the same integral predict equal totals by (297). Supplying only $\| J \( s \) \|$ generally leaves inequivalent signs after adding a known nonzero integral. This identifies the sign the transport experiment must retain.
]

#pagebreak()

// 66　Counterexamples in vacuum itself
#sheet(12.35pt,7.3pt,13pt)[
= 66　Counterexamples in vacuum itself
== 66.1　An explicit Taub vacuum solution
Use the homogeneous region of a Taub solution \[42\]. Let $L > 0$, take a real parameter $mu$ and put $Lambda = 0$. On the open interval where $f > 0$ define

#numberedeq("299")[$ g = 1 + s^2 \, quad f = \( 1 + 2 mu s - s^2 \) \/ g \, quad N = frac(L, 2 sqrt(f)) \, quad a = L sqrt(g) \, quad b = 2 L sqrt(f) . $]

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Taub.lean#L85")[horizontal] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Taub.lean#L95")[fiber derivatives] in (283) give the rates

#numberedeq("300")[$ U = frac(2 s sqrt(f), L g) \, quad V = frac(f', L sqrt(f)) \, quad g f' = 2 mu - 2 s - 2 s f . $]

#strong[Vacuum check.] Differentiating the quadratic polynomial $g f$ yields

#numberedeq("301")[$ s g f' = \( 1 - s^2 \) f - g \, #h(2em) g f'' = - 2 - 2 f - 4 s f' . $]

After multiplication by $L^2 g^2 \/ 4$ the constraint reduces to $g - \( 1 - s^2 \) f + s g f'$. Differentiate (300) and eliminate $s g f'$ and $g f''$ by the two identities. This gives the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/TaubJet.lean#L50")[horizontal] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/TaubJet.lean#L64")[vertical] evolution equations. Theorem 73 verifies #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/TaubJet.lean#L79")[vacuum]. Only the regular region is needed, with no choice of extension.

== 66.2　Opposite shears on round slices
Given any $r eq.not 0$, take

#numberedeq("302")[$ s = r \, #h(2em) L = g \( r \)^(- 1 \/ 2) \, #h(2em) mu = frac(g \( r \)^2 \/ 4 - 1 + r^2, 2 r) . $]

Then $f \( r \) = g \( r \) \/ 4 > 0$, so $a = b = 1$. The horizontal rate is $r$. The vacuum constraint gives

#numberedeq("303")[$ V = - frac(3 + r^2, 2 r) \, #h(2em) theta.alt = frac(2 U + V, 3) = frac(r - 1 \/ r, 2) \, #h(2em) z = frac(U - V, 3) = frac(r + 1 \/ r, 2) . $]

The substitution $r mapsto - 1 \/ r$ preserves $theta.alt$ and reverses $z$. With a common rod unit $R$, the mean reading is $R theta.alt$ and the mean square is

#numberedeq("304")[$ Q_R = R^2 \( theta.alt^2 + 4 / 5 z^2 \) . $]

Thus for one common reference #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/VacuumPair.lean#L24")[both zero-offset gains agree] at every scale. Yet $Psi = - \( 1 + r^2 \) \/ 2$, so

#numberedeq("305")[$ E \( r \) = frac(\( pi \/ 2 \)^(3 \/ 2), 2 G) \( 1 + r^2 \) \, #h(2em) E \( r \) = r^2 E \( - 1 \/ r \) . $]

These events are on two vacuum solutions. Section 60.6 gave a separate example within one history.
]

#pagebreak()

// 66.3　No uniform multiplicative guarantee
#sheet(12.9pt,8.7pt,15pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 66.3　No uniform multiplicative guarantee
]
#statement[#strong[Theorem 76 (Unbounded multiplicative error from scalars).] Given the common round metric, $theta.alt$ and the entire function $R mapsto Q_R$, any estimate $F$ and any finite $B > 0$ violate a two-sided factor bound at some realized vacuum event,]

#numberedeq("306")[$ E > B F #h(2em) or #h(2em) F > B E . $]

#strong[Proof.] Choose $r^2 > B^2$. If both events met the bounds, #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Unbounded.lean#L22")[identical inputs] would give $E \( r \) lt.eq B^2 E \( - 1 \/ r \)$, contradicting (305) and positivity.

#graphic("figures/directional-pair.svg")[Figure 24　Normalized symmetry gains coincide on the left. The two totals separate on the right. The horizontal axis gives the first horizontal rate.]

For $r = 2 \, - 1 \/ 2$ take $\( U \, V \) = \( 2 \, - 7 \/ 4 \) \, \( - 1 \/ 2 \, 13 \/ 4 \)$ with $theta.alt = 3 \/ 4 \, med Q_1 = 29 \/ 16$. The totals #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Unbounded.lean#L40")[differ by a factor of four]. Adding the horizontal reading in (298) separates the two branches exactly.

The restriction here concerns the unbiased six-direction average. With directional additive offsets (250) still recovers the distinct tensors. Recording the same zero-offset gain before and after the event makes higher time derivatives available in Section 72. Each experiment provides different data.
]

#pagebreak()

// 66.4　A zero in nonflat vacuum
#sheet(12.9pt,8.7pt,15pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 66.4　A zero in nonflat vacuum
]
#statement[#strong[Theorem 77 (A regular crossing and cusp).] In (299) take $L = mu = 1$. The entire interval $0 lt.eq s lt.eq 2$ lies inside the regular region. All Hopf masses and the total vanish at an instant with nonzero spacetime curvature. The total is not differentiable there.]

#strong[Proof.] The numerator satisfies $1 + s \( 2 - s \) gt.eq 1$. Expand (300) to get

#numberedeq("307")[$ Psi = frac(4 \( 1 - s \) \( 1 + 4 s + s^2 \), \( 1 + s^2 \)^3) \, #h(2em) g \( cal(R) \( T \, X \) Y \, Z \) = \( V - U \) y . $]

At $s = 1$ we have $U = 1 \, V = - 1 \, y = 1$. The mixed component is $- 2$ while $Psi = 0 \, med Psi' = - 3$. The prefactor in (286) is smooth and strictly positive. The absolute value creates #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Crossing.lean#L52")[a nondifferentiable cusp] at the simple zero.

#graphic("figures/directional-zero.svg")[Figure 25　The teal curve is signed sectional curvature. The dashed curve is a different curvature component. The right panel shows the nonnegative total.]

The zero is distinct from the absence of an outer boundary. Cancellation occurs on each leaf, so variation cannot recover the missing curvature components. Section 71 establishes the cusp property at every zero in this biaxial vacuum model with vanishing cosmological constant.
]

#pagebreak()

// 67　Matter and gravity in one system
#sheet(12.65pt,7.8pt,14pt)[
= 67　Matter and gravity in one system
== 67.1　A source-free electromagnetic field
Keep spacetime (282). Denote the orthonormal coframe of Section 65.1 by $theta^0 \, theta^1 \, theta^2 \, theta^3$ and put $theta^(i j) = theta^i and theta^j$. Absorb $8 pi G$ into matter densities and its square root into the electromagnetic field normalization. Align electric and magnetic fields with the fiber,

#numberedeq("308")[$ cal(F) = E theta^03 + B theta^12 \, #h(2em) * cal(F) = B theta^03 - E theta^12 . $]

Here $E$ denotes the electric field and the subscripted $E_(upright(H))$ the total. The structure equations give $d theta^3 = V theta^03 - 2 y theta^12$ and $d theta^12 = 2 U theta^012$. The sole independent coefficient of $d cal(F)$ is $D B + 2 U B + 2 y E$. Apply the same computation to the dual.

Consequently $d cal(F) = d * cal(F) = 0$ #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Maxwell.lean#L60")[is equivalent to]

#numberedeq("309")[$ D E = 2 y B - 2 U E \, #h(2em) D B = - 2 y E - 2 U B . $]

Spatial twist converts the two components into each other. Put $W = \( E^2 + B^2 \) \/ 2$. #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Maxwell.lean#L75")[Contracting the electromagnetic stress tensor] using antisymmetry gives covariant frame components $"diag" \( W \, W \, W \, - W \)$. Fiber pressure has the opposite sign to horizontal pressure.

== 67.2　The constraint fixes the dust density
Add neutral pressureless comoving dust of density $L$. The trace-reversed Einstein equations require the diagonal entries of the Ricci tensor to be

#numberedeq("310")[$ L \/ 2 - Lambda + W \, quad L \/ 2 + Lambda + W \, quad L \/ 2 + Lambda + W \, quad L \/ 2 + Lambda - W . $]

#statement[#strong[Theorem 78 (Equivalent reduction with matter).] For positive scales and lapse assume differentiable metric rates and electromagnetic components. The Einstein component and source-free Maxwell equations are equivalent to (309) together with the following system, again with $H = 2 U + V$,]

#numberedeq("311")[$ L = 4 x^2 - y^2 + U^2 + 2 U V - Lambda - W \, $]

#numberedeq("312")[$ D U & = Lambda - 4 x^2 + 2 y^2 - H U + L \/ 2 + W \,\ D V & = Lambda - 2 y^2 - H V + L \/ 2 - W . $]

#strong[Proof.] Equate (291) with (310) to obtain the accelerations. Eliminate them in (290) to get (311). Reverse substitution recovers #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Physical.lean#L41")[all component equations]. No continuity equation for $L$ is imposed. For physical dust take $L gt.eq 0$. Both principal pressure magnitudes are then bounded by the total density.
]

#pagebreak()

// 67.3　Deriving two matter balances
#sheet(12.65pt,7.8pt,14pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 67.3　Deriving two matter balances
]
#statement[#strong[Theorem 79 (Matter balances).] On an open time interval the solutions in Theorem 78 satisfy]

#numberedeq("313")[$ D W = - 4 U W \, #h(2em) D L = - \( 2 U + V \) L . $]

#numberedeq("314")[$ D \( a^4 W \) = 0 \, #h(2em) D \( a^2 b L \) = 0 . $]

#strong[Proof.] Compute $E D E + B D B$. The cross terms in (309) cancel, giving #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Maxwell.lean#L79")[the first differential equation]. Differentiate the right side of (311) and insert $D x = - U x \, med D y = \( V - 2 U \) y$ and both accelerations. With $C$ the left side of (292), algebra gives

#numberedeq("315")[$ D \( C - W \) = - H L - 2 H \( C - L - W \) . $]

The differentiated expression on the left contains no dust derivative. The constraint removes the last term. Since $L = C - W$ throughout the open interval, this gives #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Laboratory.lean#L64")[the derivative of the supplied density]. Apply the product rule for (314).

Dust scales with inverse volume. The electromagnetic weight involves only the horizontal scale. Both local balances follow from the component equations. Neither is an input to the total-energy calculation.

== 67.4　Identifiability from physical data
Use a common continuous lapse and cosmological constant for all solutions on one open interval. Register six measurable channels,

#numberedeq("316")[$ z = \( x \, y \, U \, V \, E \, B \) \, #h(2em) partial_s z = N \( s \) F_Lambda \( z \) . $]

#statement[#strong[Theorem 80 (Identifying coupled histories).] Within the model (282) and (308), equality of the six channels at an instant makes the full physical records, including dust, equal throughout the common interval. For measurable histories as in Theorem 58, any one slice thus separates every pair of distinct probability laws.]

#strong[Proof.] Eliminate $L$ by (311). Then $F_Lambda$ consists of (309), (312) and the derivatives of the two length variables. This polynomial in six variables is #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/MatterODE.lean#L34")[continuously differentiable]. The response estimate proved for (237) implies that zero discrepancy #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/MatterHistory.lean#L19")[persists in both directions]. Recover scales from $x \, y$ and dust from the constraint.

Complete time records must separate history labels. Separation at a single instant is a conclusion. Dropping the marked electromagnetic fields while keeping their stress will give an explicit failure of identification below.
]

#pagebreak()

// 68　Instantaneous and integrated energy formulas
#sheet(12.9pt,8.7pt,15pt)[
= 68　Instantaneous and integrated energy formulas
== 68.1　How electromagnetism and shear change curvature
#statement[#strong[Theorem 81 (Transport with matter).] Keep $Psi = y^2 + U V$ and $J = a^3 \( Psi - Lambda \/ 3 \)$. From the physical equations of Section 67 we obtain]

#numberedeq("317")[$ cal(S) = \( V - U \) \( 3 y^2 - L \/ 2 \) - U W \, #h(2em) D Psi = U \( Lambda - 3 Psi \) + cal(S) . $]

#numberedeq("318")[$ J \( t \) = J \( s \) + integral_s^t N a^3 cal(S) thin d z . $]

#strong[Proof.] Expand $D \( y^2 + U V \)$ and replace both accelerations by (312). The only term beyond the right side of (317) is $- V \( C - L - W \)$, zero by (311). Applying the product rule to $J$ gives $D J = a^3 cal(S)$. Differentiable fields and continuous lapse give a continuous integrand, so we can #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/MatterTransport.lean#L64")[integrate across the interval].

Setting $L = W = 0$ gives (296). Even at an instant with zero shear the electromagnetic term $- U W$ may remain. The balances (314) cannot replace this transport equation since they do not track the same sectional curvature.

#strong[Sign test.] Consider a slice with $V = U$. The shear term vanishes, yet $U > 0 \, med W > 0$ gives $D J = - a^3 U W < 0$. With the electromagnetic field absent, the signs of $V - U$ and $3 y^2 - L \/ 2$ enter separately. The same mean rate need not distinguish these cases.

The transported $J$ is signed. Its increase or decrease need not match that of the measured total. The scan includes an area factor, and its endpoints can lie on opposite sides of a zero of curvature. Section 71 computes the rate of the measured total.
]

#pagebreak()

// 68.2　From isolation to the measured total
#sheet(12.65pt,7.8pt,14pt)[
#metadata("cosmos") <cosmos>
#[#show heading.where(level:2):it=>firstsub(it.body)
== 68.2　From isolation to the measured total
]
#statement[#strong[Theorem 82 (Complete inference with gravity and matter).] Take the history family of Theorem 80, two distinct probability preparations, common clock and markings, gravitational unit $G > 0$ and the Hopf sweep. Fix the actual history and at time $s$ save the sum $i$. At any $t$ the aggregate of the seven-offset instrument equals both expressions below,]

#numberedeq("319")[$ E_(upright(H)) = frac(R_0^3, 2 G) lr(|Lambda + L + W - 4 x^2 + 3 y^2 - frac(i \/ s_h - 1, a^2)|) \, $]

#numberedeq("320")[$ E_(upright(H)) \( t \) = frac(R_0 \( t \)^3, G) lr(|Lambda / 3 + frac(J \( s \) + integral_s^t N a^3 cal(S) thin d z, a \( t \)^3)|) . $]

If every directional scale remains fixed throughout the open interval, then

#numberedeq("321")[$ 0 < E_(upright(H)) \( t \) = E_(upright(H)) \( s \) = 1 / G (frac(pi a b, 2))^(3 \/ 2) b^2 / a^4 < oo . $]

All inputs on the right of the first formula are read at $t$ apart from the saved reference. Here $s_h$ is the horizontal symmetry gain of Section 65.5. The second uses known evolution or source data over the interval. The signed initial curvature must be retained.

== 68.3　Proof of the combined theorem
#strong[Physical inputs.] The open time interval may be bounded or unbounded. Use derivative bounds only on the compact interval between the clocks being compared. Source-free Maxwell and Einstein equations give (316). Theorem 80 separates all histories on each slice. Theorem 58 recovers the preparations. Equations (239) and (248) give

#numberedeq("322")[$ S_(t \, c) + O_(t \, c) = i > 0 #h(2em) \( forall t \, c \) . $]

#strong[From reference to total.] Recover rates by (250) and the outward determinant by (285). Equation (261) and Theorem 71 give #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/MatterMeter.lean#L55")[the full curve and its total variation]. Eliminate $U V$ by (311) to obtain (319). Substituting (318) into the algebraic expression in (297) gives (320).

#strong[Spatial rest.] Constant horizontal and vertical scales give $U = V = 0$. In (286) we have $Psi = y^2 > 0$, giving (321) directly. Finiteness follows from monotonicity on the two halves, positivity from spatial twist. #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Complete.lean#L30")[The complete proof] imposes no time translation invariance on electromagnetic fields.
]

#pagebreak()

// 69　Static space with an evolving matter field
#sheet(12.65pt,7.8pt,14pt)[
= 69　Static space with an evolving matter field
== 69.1　Which sources are forced by the equations?
#statement[#strong[Theorem 83 (Necessary static sources).] If $a \, b$ in Theorem 82 are constant on an open interval, the field equations force]

#numberedeq("323")[$ L = 2 y^2 > 0 \, #h(2em) W = 2 \( x^2 - y^2 \) \, #h(2em) Lambda = 2 x^2 - y^2 \, quad b lt.eq a . $]

#strong[Proof.] Constant lengths and positive lapse give $U = V = 0$. This holds throughout the interval, so $D U = D V = 0$. Substitute into (290), (291) and (310) to obtain

#numberedeq("324")[$ 0 = L \/ 2 - Lambda + W \, quad 4 x^2 - 2 y^2 = L \/ 2 + Lambda + W \, quad 2 y^2 = L \/ 2 + Lambda - W . $]

Solving this linear system gives #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Forced.lean#L19")[all three source parameters]. Use $W gt.eq 0$ and positive scales to obtain $b lt.eq a$. Since $y > 0$, this closed family has no static vacuum branch. Realization of (321) therefore calls for a matter solution.

Zero velocity at one instant does not imply zero acceleration. The open interval excludes solutions momentarily at rest at an extremum of a scale.

== 69.2　A solution on the entire time axis
#statement[#strong[Theorem 84 (A static closed universe with evolving electromagnetic fields).] Choose any $0 < b < a$ and hold both lengths constant. Set $N = 1$ and use the densities and cosmological constant in (323). For any real phase $c$ and all proper times $t$, set]

#numberedeq("325")[$ A = 2 sqrt(x^2 - y^2) \, #h(2em) E = A sin \( 2 y t + c \) \, #h(2em) B = A cos \( 2 y t + c \) . $]

This is a solution satisfying the dominant energy condition. At zero phase the electric field starts with strictly positive derivative. The whole-system reading in Section 68 gives a positive finite constant.

#strong[Proof.] Both rates vanish. Differentiation gives (309). With $E^2 + B^2 = A^2$ we have $W = 2 \( x^2 - y^2 \)$. Substitute into (324) and (311), then #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Physical.lean#L41")[reverse the reduction] to recover #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Standing.lean#L66")[the physical field equations]. Since $L > 0$, matter satisfies #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Coupled.lean#L47")[the principal pressure bounds].

Finally $dot(E) \( 0 \) = 2 y A > 0$ for $c = 0$. Thus spatial rest permits an evolving observable. The proof does not invoke the static symmetry of this metric. See \[43\] for another example of a field failing to inherit a metric symmetry.
]

#pagebreak()

// 69.3　Two preparations with the same stress
#sheet(12.35pt,7.3pt,13pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 69.3　Two preparations with the same stress
]
Fix a marked electromagnetic orientation and clock origin. Choose the phases $0 \, pi$ as two histories. Their fields are opposite everywhere with positive amplitude, hence distinguishable at every instant by the field components. Yet their #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/ClockStates.lean#L59")[metric, rates, densities] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/ClockStates.lean#L68")[full electromagnetic stress tensors] agree.

Take the two point preparations. The event consisting of the first history in (239) has probability difference one. The gain ceiling gives #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/StaticUniverse.lean#L36")[the exact reference]. Since $K = 0$ we obtain

#numberedeq("326")[$ i = 1 \/ 2 \, #h(2em) S_(t \, 0) = 1 \/ 2 \, #h(2em) O_(t \, 0) = 0 . $]

Two implications are worth separating. Metric and stress, even as full time series, need not identify matter-field histories. Also, zero order gain refers to the chosen spatial rate template. It cannot establish rest of every field.

The pair would be unavailable in a theory identifying these phases, or with a detector of stress alone. Here signed field strengths are observables. Gauge changes of the electromagnetic potential preserve field strength and do not by themselves identify it with its negative.

== 69.4　A numerical instance with exact checks
Let $a = 2 \, med b = 1 \, med N = 1$. Then $x = 1 \/ 2 \, med y = 1 \/ 4$. Equations (323) and (325) give

#numberedeq("327")[$ L = 1 / 8 \, quad W = 3 / 8 \, quad Lambda = 7 / 16 \, quad A = sqrt(3) / 2 \, quad 2 y = 1 / 2 . $]

#graphic("figures/directional-static.svg")[Figure 26　The components rotate in phase space and reverse after half a period. Stress, reference and total stay fixed.]

The preparations above give #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/StaticUniverse.lean#L52")[the complete instrument output]

#numberedeq("328")[$ R_0 = sqrt(pi) \, quad E_(upright(H)) = frac(pi^(3 \/ 2), 16 G) \, #h(2em) dot(E) \( 0 \) = sqrt(3) \/ 4 quad \( c = 0 \) . $]

This whole-space result includes gravity and matter without using net flux through a closed space. The local field density is distinct from the measured aggregate. Section 64.4 shows that a single local calibration can still admit different whole-space rules.
]

#pagebreak()

// 70　Does conservation constrain spatial infinity?
#sheet(12.65pt,7.8pt,14pt)[
= 70　Does conservation constrain spatial infinity?
== 70.1　Distinguishing two clusters at a finite radius
Return to the two static Einstein clusters of Appendix A.1 and (28), denoted by $P \, L$. Use the same length parameter $a > 0$, gravitational unit $G > 0$ and central proper time. With area radius $R$ and proper radial distance $ell$, write the spatial gradient as $q = d R \/ d ell$. Take these two physical histories as the preparation space.

Direct metric readings on the sphere of finite radius $R = a$ give

#numberedeq("329")[$ 1 - q_P^2 = frac(1, 16 sqrt(2)) \, #h(2em) 1 - q_L^2 = frac(1, 16 \( 1 + log 2 \)) . $]

#strong[Proof.] Put $x = R \/ a$ in the original metrics. Both expressions follow from $x^2 \/ \[ 8 \( 1 + x^2 \) h \( x \) \]$ with either $h = sqrt(1 + x^2)$ or $h = 1 + log \( 1 + x^2 \)$. Set $x = 1$. The values differ since $log 2 gt.eq 1 \/ 2$ and $sqrt(2) < 3 \/ 2$.

Thus the gradient at this one radius #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Profiles.lean#L56")[separates the labels] at every instant. Theorem 58 gives a positive conserved reference for any two distinct preparation laws. Selecting these preparations and proving injectivity require no knowledge of convergence at infinity.

== 70.2　One reference, two different tails
#statement[#strong[Theorem 85 (Directional conservation with spatial divergence).] The temporal rate tensor vanishes on the preparation space of Section 70.1. For any two distinct preparations use their common positive reference $i$. At all times and offsets,]

#numberedeq("330")[$ S_(t \, c) = i \/ \( 1 + Q \( c \) \) \, quad S_(t \, c) + O_(t \, c) = i \, quad O_(t \, 0) = 0 . $]

On a spherical sweep from the center through the entire end also read the spatial gradient gain $s_q$ on each sphere. The reconstructed totals are

#numberedeq("331")[$ E_P = frac(a, 16 G) \, #h(2em) E_L = + oo . $]

#strong[Proof.] Equation (250) recovers the zero tensor, and (58) gives $q^2 = i \/ s_q - 1$. Insert in (259) for the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/OuterMeter.lean#L33")[sphere reading] $R \( 1 - q^2 \) \/ \( 2 G \)$. It is the monotone mass starting at the regular center. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/OuterMeter.lean#L42")[variation equals the volume integral], giving the stated results.

The second example also has positive matter density and uniformly bounded structural signals of Part I at every positive scale. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/EndsPair.lean#L41")[combined result] shows why a positive temporal reference and decodable directional data do not supply summability of the spatial tail.
]

#pagebreak()

// 70.3　Experiments that can challenge the inference
#sheet(12.9pt,8.7pt,15pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 70.3　Experiments that can challenge the inference
]
#strong[Internal couplings.] For the chosen fields and normalizations, measure how the derivative at each level depends on the next one. With linear bounds, (229) gives an error test at a finite time separation. If it fails, check input isolation, measurement error and unregistered variables separately. One conserved number cannot distinguish these causes.

#strong[Directional readings.] At the same geometric event use (251) to measure the reference independently. Compare it with the saved sum. Then check (240) on additional directions. Even with a constant sum, failed prediction of a new direction would challenge the quadratic tensor input.

#strong[Gravity.] Compute (259) by spacetime curvature and integration. Independently reconstruct that surface from the gains and spatial rods. In vacuum also check (298). With matter compare (319) and (320) across several times. Retain curvature signs at crossings.

#strong[Domain.] These comparisons start with idealized readings. The error constants and counterexamples are mathematical results. No observational data are used here to establish a new universal law of nature. The combined theorems require distinguishable preparations, a common clock and a specified surface measurement rule.

== 70.4　What verification can answer
Lean starts from specified fields, frame components, surface data, regularity and lapse. An independent calculation checks components from the coordinate metric and differential forms. Identifying charts with one global manifold, determining whether an apparatus can measure an operator and choosing which coverage classes should represent physical energy still require geometric and physical arguments.

The next two sections distinguish constancy of the total from its recovery by a calibrated experiment. Recovery can hold even in a vacuum model where the total is nowhere locally constant.
]

#pagebreak()

// 71　Exactly when the total is conserved
#sheet(12.65pt,7.8pt,14pt)[
= 71　Exactly when the total is conserved
== 71.1　From curvature transport to the rate of the entire scan
Equation (320) evaluates the total at each time. Differentiating the absolute value to test constancy on an open interval would miss zeros. First define a signed reading. Here $C_0$ is a geometric prefactor, distinct from the constraint residual $C$.

#numberedeq("332")[$ C_0 = R_0^3 \/ G \, #h(2em) F = C_0 Psi \, #h(2em) E_(upright(H)) = \| F \| \, #h(2em) D C_0 = 3 / 2 \( U + V \) C_0 . $]

The last identity follows by differentiating $R_0^2 = pi a b \/ 2$. Substitute (317) in the product rule to obtain the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Power.lean#L76")[full rate]

#numberedeq("333")[$ D F = C_0 cal(P) \, #h(2em) cal(P) = U \( Lambda - W \) + \( V - U \) \( 3 / 2 Psi + 3 y^2 - L \/ 2 \) . $]

When $Psi eq.not 0$, $D E_(upright(H))$ equals $D F$ times the sign of $Psi$. At a zero the signed derivative and the two sides matter. The lapse is positive throughout. No lapse derivative enters.

== 71.2　Testing the measured total directly
#statement[#strong[Theorem 86 (Criterion on an open interval).] Under Theorem 82, on any connected open time interval $J_0$ one has]

#numberedeq("334")[$ \( forall s \, t in J_0 \, med E_(upright(H)) \( s \) = E_(upright(H)) \( t \) \) quad arrow.l.r.double quad \( forall t in J_0 \, med cal(P) \( t \) = 0 \) . $]

#strong[Proof.] Apply the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/PowerMeter.lean#L27")[instrument identity of Theorem 82] to replace the scan by (332). If the total vanishes throughout, so does $F$. For a positive constant total, continuity keeps the sign of $F$ fixed near every point. Either case gives $D F = 0$. Conversely, by $C_0 > 0$ and (333) the right side makes the ordinary derivative of $F$ zero everywhere. Apply the mean value theorem. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/PowerMeter.lean#L38")[combined proof] uses the actual dust density input.

At spatial rest set $U = V = 0$ to obtain conservation. Even without shear, $U \( Lambda - W \)$ may survive. The criterion supplies a source identity open to independent tests. Isolation alone does not force it to vanish.
]

#pagebreak()

// 71.3　Two sources of stationary points in vacuum
#sheet(12.65pt,7.8pt,14pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 71.3　Two sources of stationary points in vacuum
]
Consider any regular biaxial vacuum solution with $Lambda = 0$ on an open interval. We no longer select a particular solution. Write

#numberedeq("335")[$ delta = V - U \, #h(2em) Z_(*) = Psi + 2 y^2 \, #h(2em) cal(P) = 3 / 2 delta Z_(*) . $]

#statement[#strong[Theorem 87 (Vacuum zeros and extrema).] Whenever $Psi = 0$ the total vanishes and has a nondifferentiable strict local minimum. The total is differentiable with zero derivative exactly when $delta = 0$ or $Z_(*) = 0$. Every such point is a positive strict local maximum.]

#strong[Proof.] If $Psi = 0$, then $U V = - y^2 < 0$, the rates differ and $Z_(*) = 2 y^2 > 0$. Thus $F$ has nonzero derivative. Its absolute value #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Extrema.lean#L24")[has a cusp] there. At all other points (333) gives the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Extrema.lean#L38")[stationary point criterion].

To classify the points differentiate the smooth square, obtaining

#numberedeq("336")[$ g_(*) = Psi delta Z_(*) \, #h(2em) frac(d, d t) E_(upright(H))^2 = 3 N C_0^2 g_(*) . $]

== 71.4　Derivative signs on both branches
Equations (293) and (295) give

#numberedeq("337")[$ D delta & = 4 \( x^2 - y^2 \) - \( 2 U + V \) delta \,\ D Z_(*) & = - 3 U Z_(*) + \( 7 V - 5 U \) y^2 . $]

#strong[First branch.] At $delta = 0$ the constraint gives $y^2 = 4 x^2 + 3 U^2$. Hence $D delta < 0$ with $Psi \, Z_(*)$ both positive. Thus $D g_(*) < 0$.

#strong[Second branch.] At $Z_(*) = 0$ one has $Psi = - 2 y^2$ and $U V = - 3 y^2$. Opposite signs give $\( V - U \) \( 7 V - 5 U \) > 0$. Thus #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Critical.lean#L69")[this branch also has negative derivative].

On both branches $g_(*)$ changes from positive to negative. Its multiplier in (336) is positive. Apply the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/PeakTest.lean#L23")[mean value theorem] on short intervals to the left and right to get strict local maxima of the square and total. This also excludes constant open intervals. Testing a numerical derivative at one time could mistake evolution near a maximum for conservation.
]

#pagebreak()

// 71.5　Synchronizing the clocks
#sheet(12.65pt,7.8pt,14pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 71.5　Synchronizing the clocks
]
#statement[#strong[Theorem 88 (Conserved information with a varying vacuum total).] Take the vacuum family of Section 65 with $Lambda = 0$ on an open interval. Two distinct preparation laws give a common positive reference. On every actual history, for any $t$ and $epsilon.alt > 0$, a time $u$ on that history satisfies]

#numberedeq("338")[$ \| u - t \| < epsilon.alt \, #h(2em) E_(upright(H)) \( u \) eq.not E_(upright(H)) \( t \) . $]

#strong[Proof.] By Theorem 75 the instrument measures (286). Failure of the claim gives an open interval of constancy. Every point would be differentiable and stationary, contradicting strict maximality in Theorem 87. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/VacuumDrift.lean#L52")[conclusion] allows two different times to happen to give equal readings.

#strong[Concrete preparations.] To put the two branches of Section 66 in one population, set proper time zero at the round event of each orbit. For the original coordinate $s$ and event $s_(*)$ take

#numberedeq("339")[$ tau \( s \) = integral_(s_(*))^s N \( v \) thin d v \, #h(2em) frac(d s, d tau) = frac(1, N \( s \)) . $]

== 71.6　Two moving histories with a common reference
Near each event the lapse is continuous and strictly positive. Take a #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/ProperTime.lean#L42")[local inverse] and apply the chain rule to the four components to obtain unit lapse. The time intervals overlap in an open neighborhood of zero. To use real-line integration Lean bounds the square-root denominator below by a small positive constant. The physical comparison stays where this continuation agrees with the original.

Choose $r eq.not 0$. Horizontal rates at zero are $r \, - 1 \/ r$, which cannot agree. Hence the histories form a #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Synchronized.lean#L22")[distinguishable two-point family]. Take the two point masses as preparations. Theorem 58 and (239) give, at every time and offset,

#numberedeq("340")[$ S_(tau \, c) + O_(tau \, c) = 1 / 2 \, #h(2em) E_r \( 0 \) = r^2 E_(- 1 \/ r) \( 0 \) > 0 . $]

Probe each actual history by the same protocol. Use (305) for the ratio and (338) for variation along either history. This yields #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/MovingPair.lean#L46")[all conclusions in the same experiment]. Whether a time series resolves the degeneracy at zero depends on the order of derivatives available.
]

#pagebreak()

// 72　Can a scalar time series replace directional readings?
#sheet(12.65pt,7.8pt,14pt)[
= 72　Can a scalar time series replace directional readings?
== 72.1　Transmitting one channel
Restrict the experiment to the vacuum model of Section 71.3 with a common proper clock and origin. The slice at some $t_(*)$ is known to be round, so $a = b$. Its radius is unknown. Other slices need not be round. Take one fixed unit of reference length and use compatible derivative units throughout.

Keep the six-direction randomizer and record only its zero-offset symmetry gain. A saved experiment gives $i > 0$. Theorems 61 and 75 give the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/ScalarRecord.lean#L33")[scalar time series]

#numberedeq("341")[$ Q \( t \) = i \/ S_(t \, 0) - 1 = T^2 + 4 / 5 w \, quad T = \( 2 U + V \) \/ 3 \, quad z = \( U - V \) \/ 3 \, quad w = z^2 . $]

Here $Q$ denotes the function in (304) at unit reference length. A dot denotes a proper-time derivative. We allow its value and derivatives through a given order at $t_(*)$. Spatial reconstruction of arbitrary tensors at one time and temporal reconstruction within a solution class are different experiments.

== 72.2　Differentiate before imposing roundness
Write $X = x^2 \, med Y = y^2$. Along the actual solution near the event, Section 65 gives

#numberedeq("342")[$ dot(T) & = - T^2 - 2 w \, & dot(z) & = 4 / 3 \( Y - X \) - 3 T z \,\ dot(X) & = - 2 \( T + z \) X \, & dot(Y) & = - 2 \( T + 4 z \) Y . $]

The first equation eliminates spatial curvature by the vacuum constraint. Put $A = Y - X \, med B = 4 Y - X \, med m = z A$. By the product rule,

#numberedeq("343")[$ dot(w) & = 8 / 3 m - 6 T w \, & dot(m) & = 4 / 3 A^2 - 5 T m - 2 w B \,\ dot(A) & = - 2 T A - 2 z B \, & dot(B) & = - 2 T B - 2 z \( 16 Y - X \) . $]

Set $X = Y$ only at the round event. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/ScalarRates.lean#L69")[constraint and geometry] give $w = T^2 + X > 0$. Further differentiation yields

#numberedeq("344")[$ m = 0 \, quad dot(m) = - 6 w X \, #h(2em) dot.double(m) = 78 T w X + 60 w z X . $]

The last term comes from $dot(B)$. Treating $A$ as identically zero before differentiating would erase it.
]

#pagebreak()

// 72.3　Measuring the radius at low order
#sheet(12.15pt,7.1pt,12pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 72.3　Measuring the radius at low order
]
#statement[#strong[Theorem 89 (Radius without a radius input).] The values $Q \, dot(Q) \, dot.double(Q)$ at a known round event determine $X \, T \, w$ uniquely. No horizontal direction has to be marked separately.]

#strong[Proof.] Write $q = Q \, med f = dot(Q) \, med g = dot.double(Q) \, med u = T^2$. Evaluate (342)--(344) at the event to obtain

#numberedeq("345")[$ 0 & lt.eq u \, #h(2em) 9 u < 5 q \, #h(2em) f = - T \( 11 q - 9 u \) \,\ 2 g & = 15 q^2 + 186 q u - 189 u^2 . $]

To display the substitution explicitly, use $w$ for squared shear throughout, reserving $b$ for the fiber length. Before eliminating $w$ the derivative is

$ g = 6 u^2 + \( 432 u w + 24 w^2 \) \/ 5 \, #h(2em) w = 5 \( q - u \) \/ 4 . $

The two candidate roots of the quadratic are

#numberedeq("346")[$ c = 31 q \/ 63 \, #h(2em) u_plus.minus = c plus.minus sqrt(c^2 + \( 15 q^2 - 2 g \) \/ 189) . $]

Take a root satisfying the inequalities and $f^2 = u \( 11 q - 9 u \)^2$. Existence follows from the actual solution. Uniqueness requires proof.

== 72.4　Why at most one root qualifies
Suppose distinct roots $u \, v$ both qualify. Subtract the quadratics and the squares of the first-derivative identities in (345), then cancel $u - v$ to obtain

#numberedeq("347")[$ u + v = 62 / 63 q \, #h(2em) 81 u v = \[ 11 q - 9 \( u + v \) \]^2 = \( 15 q \/ 7 \)^2 . $]

Since $u \, v < 5 q \/ 9$, both exceed $3 q \/ 7$. Yet the second equality gives $u v = \( 5 q \/ 21 \)^2$, strictly below $\( 3 q \/ 7 \)^2$. This #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/RadiusRoot.lean#L47")[rules out distinct roots]. A repeated root has only one value. It follows that

#numberedeq("348")[$ X = frac(5 q - 9 u, 4) \, quad a = b = 1 / sqrt(X) \, quad T = - frac(f, 11 q - 9 u) \, quad w = u + X . $]

Since $X > 0$ and $11 q - 9 u > 6 q > 0$, all divisions are safe. The scale remains recoverable even at zero mean rate. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/ScaleFromTime.lean#L39")[constructive formula] tries the smaller root first and takes the larger if the test fails.

The sign of $z$ remains unresolved. When the spatial information only indicates roundness at this time, derivatives through order two cannot always distinguish the signs.
]

#pagebreak()

// 72.5　The only odd term at third order
#sheet(12.15pt,7.1pt,12pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 72.5　The only odd term at third order
]
Write $T_j \, w_j$ for derivatives of order $j$ at the round event. Recursion using (342) and (344) gives

#numberedeq("349")[$ T_1 & = - T^2 - 2 w \, #h(2em) w_1 = - 6 T w \,\ T_2 & = - 2 T T_1 - 2 w_1 \,\ w_2 & = - 16 w X - 6 \( T_1 w + T w_1 \) \,\ T_3 & = - 2 \( T_1^2 + T T_2 \) - 2 w_2 \,\ w_3 & = 208 T w X - 6 \( T_2 w + 2 T_1 w_1 + T w_2 \) + 160 X w z . $]

The terms with coefficients 208 and 160 come from $\( 8 \/ 3 \) dot.double(m)$. Write $w_3^(+)$ for the right side without its final term. Three derivatives of $Q = T^2 + 4 w \/ 5$ give

#numberedeq("350")[$ B_3 & = 6 T_1 T_2 + 2 T T_3 + 4 / 5 w_3^(+) \,\ Q^(\( 3 \)) & = B_3 + 128 X w z . $]

Equation (348) already determines $B_3$. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/ScalarJet.lean#L46")[derivative proof] uses the signal and dynamics only near the event. Extension outside the observation window is immaterial.

== 72.6　From one time series to the whole gravitational total
#statement[#strong[Theorem 90 (Third-order inversion at roundness).] Under Section 72.1, the recorded $Q$ and its first three derivatives determine both lengths, both principal rates, the actual history in the family and the Hopf total. Explicitly,]

#numberedeq("351")[$ z & = frac(Q^(\( 3 \)) - B_3, 128 X w) \, quad U = T + z \, quad V = T - 2 z \,\ E_(upright(H)) & = frac(\( pi a^2 \/ 2 \)^(3 \/ 2), G) \| X + U V \| . $]

#strong[Proof.] An earlier sum supplies a positive reference. Equation (341) gives $Q$. Theorem 89 gives $X \, T \, w$. Since $X w > 0$ we can solve (350). The four instantaneous quantities now determine #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/TemporalMeter.lean#L50")[the history] by the orbit uniqueness used in Theorem 75. Finally apply (286). The other side of the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/TemporalMeter.lean#L28")[instrument theorem] is the variation of the seven-offset mass profile. No energy at any time is supplied.

Uniqueness concerns the registered vacuum orbits, markings and sweep. Time unit, reference length, $G$ and recognition of roundness remain independent inputs.
]

#pagebreak()

// 72.7　Why second order still falls short
#sheet(12.15pt,7.1pt,12pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 72.7　Why second order still falls short
]
#statement[#strong[Theorem 91 (Minimum temporal order in the same experiment).] Fix any finite $C > 0$. Two vacuum histories of Section 71.6 on one open interval can use the same preparations. For any choice of reference time the following hold at their synchronized round events.]

#numberedeq("352")[$ Q_1^(\( j \)) \( 0 \) = Q_2^(\( j \)) \( 0 \) quad \( 0 lt.eq j lt.eq 2 \) \, #h(2em) E_1 \( 0 \) > C E_2 \( 0 \) > 0 . $]

Subscripts one and two label the histories. The difference at third order is

#numberedeq("353")[$ Q_1^(\( 3 \)) \( 0 \) - Q_2^(\( 3 \)) \( 0 \) = 256 z^3 eq.not 0 . $]

#strong[Proof.] Set $r = C + 1$. By (340) the ratio is $r^2 > C$. Both branches have $X = 1$, the same mean rate and opposite shear parameters. Equation (345) gives agreement through order two. Subtraction in (350) gives the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/ScalarTwins.lean#L55")[third-order difference] with $z = \( r + 1 \/ r \) \/ 2$. The reconstruction of Theorem 90 applies to #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/TemporalLimit.lean#L30")[that very pair].

This minimum refers to derivatives of one scalar at a point. Directional offsets or separate observations at other times would change the available data.

== 72.8　Reproducing the factor of four
Take $r = 2$ from Section 66.3. In common units, (345) and (350) give

#numberedeq("354")[$ \( q \, f \, g \) & = \( 29 \/ 16 \, - 357 \/ 32 \, 11463 \/ 128 \) \,\ \( Q_1^(\( 3 \)) \, Q_2^(\( 3 \)) \) & = \( - 94879 \/ 128 \, - 158879 \/ 128 \) . $]

Equation (346) gives $9 \/ 16$ and $1231 \/ 1008$. The latter violates $9 u < 5 q$. The former gives $X = 1 \, med T = 3 \/ 4 \, med w = 25 \/ 16$. Both have $B_3 = - 126879 \/ 128$. Remainders $250$ and $- 250$ give shear parameters $5 \/ 4$ and $- 5 \/ 4$. Substitution in (351) yields the factor of four.

#graphic("figures/directional-temporal.svg")[Figure 27　The two records use the same proper clock. The right panel subtracts their common quadratic and divides by time cubed. At zero the limit is one sixth of the third derivative.]

The curves are numerical illustrations. Estimating third derivatives from noisy samples can amplify error, especially on short windows. The order result concerns exact derivatives.
]

#pagebreak()

// 72.9　What each experiment presupposes
#sheet(12.9pt,8.7pt,15pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== 72.9　What each experiment presupposes
]
#strong[Seven offsets.] Treat the six directions at each time as samples of a general real symmetric tensor. Given a positive reference the reconstruction needs no field equations. The seven settings in Theorem 62 recover every component. Finding one plane determinant within a restricted solution class can be much easier.

#strong[One time series.] Theorem 90 uses a saved reference and a continuously recorded symmetry component. A constant sum alone loses this time series. Inversion requires measuring a component. The odd term at third order depends on the vacuum dynamics. Adding dust or an electromagnetic field changes (342) itself.

#strong[Quantum filtering.] In Section 62 fluctuations enter each squared reading. The interval in Theorem 68 persists even with every offset at one time. The three linear combinations in Theorem 69 are formed at operator level. Applying the present temporal method would require dynamics for those operators.

#strong[Test sequence.] First reject records with no admissible root in (345). Next invert by (351). Independently obtain the tensor with seven offsets and check the inferred components and total. Comparing only final totals can hide compensating sign errors.

== 72.10　Two numerical checks
#strong[Positivity can leave a choice.] With $a = b = 1 \, med r = 6$ one has $q = 1289 \/ 80$. The two candidates from (346) are $1225 \/ 144$ and $37043 \/ 5040$. Both lie below $5 q \/ 9 = 1289 \/ 144$. Only the former satisfies $u \( 11 q - 9 u \)^2 = f^2$. Choosing the smaller root of the quadratic alone would return an incorrect radius.

#strong[Changing the physical radius.] For round events with common $T \, X$ and shears $z \, - z$, subtracting (350) gives $256 X z^3$. Equation (353) used $X = 1$. For instance, with $a = b = 2 \, med T = 0 \, med z = 1 \/ 2$ and unchanged clock and rod units, the third-order difference is $8$. The regression check recurses directly on (293) and the scale equations through order three at three radii.
]

#pagebreak()

// 73　Conclusions and tests
#sheet(12.9pt,10.1pt,16.3pt)[
= 73　Conclusions and tests
#strong[How are the two parts measured?] For a pair of preparations we measure reductions in prediction loss in a template experiment and a residual experiment. A chosen reflection defines symmetry. Order measures the remaining predictable structure. Equation (248) incorporates all directional rates into both parts. Equation (249) resolves the contributions of mean strain and shear. This decomposition holds at a single time.

#strong[When is the sum conserved?] For all states, Theorems 35 and 61 reduce conservation relative to history to identifiability. With zero outside input alone, two histories can coincide and then separate in Theorem 52. Given fields accessible now, generation of history and the response bounds (225)--(226), Theorem 55 derives identifiability from isolation. Theorem 54 gives the sharp threshold for this class of bounds.

#strong[Why is energy conserved at spatial rest?] In Theorem 66 conservation transports a positive reference. Later symmetry gains recover directional data. With all lengths fixed, independently calibrated surface masses and their specified sweep total are constant. Theorems 82 and 84 exhibit a closed universe with an evolving electromagnetic field. Complete geometry also allows direct computation. Conservation reduces the measurements required.

#strong[What changes with scale?] Equation (262) retains directions, spatial curvature and sweep data. Uniform rescaling gives (145). Equations (318)--(320) give an integral relation between times for one class of closed universes. Theorem 86 tests constancy. Third-order inversion works at round vacuum events. In Appendix E identical ordinary scalar histories admit unbounded ratios in triaxial vacuum. One nonlinear gain and a positive reference recover the marked history. With quantum fluctuations even the full offset curve leaves ambiguity. Theorems 68 and 69 give the exact interval and additional measurements.

#strong[How general is the result?] The argument assumes neither time-translation symmetry nor energy conservation. Theorems 72, 77 and 85 exhibit dependence on coverage, a zero in curved vacuum and divergence at a noncompact end. Symmetry--order conservation alone cannot provide a unique, finite, nonzero absolute energy for every isolated system.

#strong[Further results.] In Appendix F calibrated volume scans agree on a fixed slice. Theorems 180--187 measure mass for spherical bodies and test a dynamic solution. Equation (575) isolates the use of gain conservation.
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

    [2--3], [Projection and quantum signal], [#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Quantum/HaarSignal.lean#L69")[Density.HS.haar\_signal]],
    [4--6], [Three-state test], [#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L107")[Kraus.theorem2]],
    [7--9], [Diamond-norm bound], [#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean#L114")[Kraus.theorem3]],
    [11--12], [Metric to Einstein tensor], [#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/MetricCurvature.lean#L103")[MetricChart.einstein\_eq]],
    [13.1], [Instrument calibration], [#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Experiment.lean#L151")[Apparatus.measured]],
    [13.2], [Real instrument limit], [#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L74")[EinsteinInput.station\_value]],
    [14--15.1], [Agreement of four readings], [#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Operational.lean#L55")[Data.theorem4]],
    [15.3], [Fixed space implies the law], [#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L35")[EinsteinInput.static\_law]],
    [15.3], [Gravitational energy], [#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L58")[EinsteinInput.gravitational\_energy]],
    [15.4], [Complete turns alone], [#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinLimit.lean#L90")[EinsteinInput.gyroscope\_energy]],
    [15.4], [Coordinate time], [#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/TimedOrbit.lean#L93")[EinsteinInput.timed\_limit]],
    [15.5], [Sparse-scale law], [#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L98")[EinsteinInput.sampled\_energy]],
    [15.5], [Sharp coefficient], [#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L185")[EinsteinInput.sampled\_sharp]],
    [17, A.1], [Finite and divergent readings], [#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinExamples.lean#L25")[Radial.spin\_examples]],
    [18--19], [Closed universe], [#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/KillingEquation.lean#L110")[World.full\_counterexample]],
    [20], [Three obstructions], [#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/EnergyObstructions.lean#L85")[Radial.energy\_obstructions]],
    [20.3], [Finite-region procedure], [#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/FiniteObserver.lean#L87")[Stream.finite\_observer]],
  )]
  , kind: table
  )

== B.1　Dependencies in the gravitational proof
Read the static implication before the metric theorem. The former takes fixed spatial geometry only as far as invariance of the signal. The latter starts with that invariance and uses separate scale limits at each time to prove energy equality. Its #link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L711")[20 checked paths] include metric differentiation, field equations, instruments, the lower bound for divergent integrals and the finite binding correction.

The complete-turn theorem has #link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L657")[18 checked paths], with records defined from differential equations for spin components. The sampling theorem has #link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L628")[13 paths] and uses single-time limits directly. It does not call the metric theorem for exact conservation at every scale. See Appendix C for commands.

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

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/PredictionEnergy.lean#L110")[information-to-energy theorem] uses B.3 and changes the estimator. It also gives the finiteness and positivity criteria. The #link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L477")[22 checked paths] include both optimizations in (34), decoding, pointwise integration and the gravitational conclusion with binding.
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

The two calls to #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/GasFromTracks.lean#L30")[source\_from\_tracks] use (47) at the two epochs. The last line derives two-way simulation from weight-preserving bijections. There are #link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L559")[21 checked paths].

== B.6　Scope of the conserved-label test
The #link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L590")[25 checked paths] of the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ObservedCycle.lean#L50")[counterexample] cover the scalar field equation, dominant energy, spatial distances, measured sphere mass, total variation and failure of general reconstruction. The label type is unrestricted. The only hypothesis on its value is constancy along one history. Geometry and the field equations determine the mass gap.

Lean checks statements given their definitions and hypotheses. Physical access to the inputs in one experiment still calls for the separate arguments in §§24, 26 and 29.
]

#pagebreak()

// B.7　Both directions of the universal criterion
#sheet(13.45pt,11.4pt,21.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.7　Both directions of the universal criterion
]
In #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Scope.lean#L72")[Scope.lean], `law` compares the slice and history totals for every pair of preparations. The predicate `complete` is density in (66). The two equivalences below compare conditions A and B, then A and C in Theorem 17.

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

The first equivalence has #link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1093")[15 checked paths] including centering, positivity of the weak states, loss bounds and pooling. For the converse, read #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Sensitivity.lean#L59")[criterion] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Scope.lean#L48")[vanishing]. The definition of `complete` contains no equality of totals.

== B.8　Inputs to mass calibration
Under the tests `h` of Section 38, #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Directions.lean#L136")[Directions.lean] yields (78). Here `A` and `B` give dimensionless directional rates along the two normals.

#leanfrag[
```lean
theorem resolve (k : ℝ) (A B : Form) :
    F k (A+B) (A-B) = R/(2*G)*(k + det A - det B) := by
  have he := h.difference k (A+B) (A-B)
  rw [h.polar,h.intercept,h.intercept,h.intercept] at he
  linarith
```
]

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Directions.lean#L94")[mixed increment] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Directions.lean#L122")[zero-rate intercept] are fixed separately. Neither a slice state nor a comparison of times enters this step.
]

#pagebreak()

// B.9　From slice completeness to global conservation
#sheet(13.45pt,11.4pt,21.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.9　From slice completeness to global conservation
]
In #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Bridge.lean#L53")[Bridge.lean], `full` is (61), `hp` requires a positive reference and `cal` requires independent calibration. The family `C` marks collars. An empty slot denotes a regular zero end. The functions `total` and `low` implement (84) and (85).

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

The #link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1181")[28 checked paths] for `whole` connect gains at different times through local readings to the static result. The #link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1211")[11 checked paths] for `moving` retain the change bounds without the static condition. The collar compatibility and fixed geometry conditions are explicit in the types.
]

#pagebreak()

// B.10　Different inputs for prediction and its obstruction
#sheet(13.45pt,11.4pt,21.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.10　Different inputs for prediction and its obstruction
]
The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Prediction.lean#L29")[track forecast] has #link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1253")[20 checked paths] using collisionless transport. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Solution.lean#L52")[shear example] below has #link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1282")[24 checked paths]. The tag type `Z` is arbitrary. Its only condition `hc` is constancy on one history.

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

The result `sky` concerns the underlying space. Component equations hold in regular charts. Pole factors and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Euler.lean#L60")[matter equations] have separate checks. Section 41 gives the geometric argument for smooth gluing.
]

#pagebreak()

// B.11　Static quantum geometry readings
#sheet(13.45pt,11.4pt,21.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.11　Static quantum geometry readings
]
#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumHistory.lean#L75")[QuantumHistory.lean] connects two experiments. The link `L` carries the label reference. The condition `pos` requires positive filter weights on an independent geometry copy. The condition `fix` is the operator hypothesis of Section 43.8. Check preparation, filtering and directional rates separately.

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

Among the #link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1371")[14 checked paths], #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumShape.lean#L102")[reconstruction] expresses the ordered expectation in six gains. The result #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumHistory.lean#L56")[same\_data] compares the readings at two times using the fixed geometry. The last two lines pass surface equality to the scan total.

== B.12　Limits of the verification
The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/QuantumHistory.lean#L93")[change law] omits `fix`. These results do not construct quantum states for arbitrary gravitational systems or infer static operators from a static classical metric. Both extensions require an independent physical theory.
]

#pagebreak()

// B.13　From identifiable histories to all preparations
#sheet(13.45pt,11.4pt,21.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.13　From identifiable histories to all preparations
]
In #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Identify.lean#L30")[Identify.lean], `determines` means that agreement on a slice implies agreement on histories. The hypothesis `bounded` supplies the order bounds (129). A contradiction gives uniform approximation. Evaluation at a single state then gives approximation for that state.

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

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Minimax.lean#L62")[minimax result] has #link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1396")[12 checked paths] for the witness states. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/CStarScope.lean#L31")[equivalence for all states] has #link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1418")[10 checked paths] including the order bounds and converse. A restricted set of physical states needs a separate argument.
]

#pagebreak()

// B.14　Obtaining a positive reference and static energy
#sheet(13.45pt,11.4pt,21.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.14　Obtaining a positive reference and static energy
]
In #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L46")[Physical.lean], `unique` is identifiability and `sep` distinguishes the two label preparations. The result `anchor` deduces a positive reference. The hypothesis `cal` contains only the local tests.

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

The #link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1444")[23 checked paths] cover the state criterion, the inversion denominator, a common reference across time and conservation for each sweep and for the total. Geometric compatibility `loc` and fixed lengths `fixed` remain hypotheses. There is no energy equality among the inputs.

The same file proves the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L56")[moving relation] without `fixed`. Its #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Physical.lean#L75")[quantum branch] needs a way to compare filters and operators on the geometry copy at different times.
]

#pagebreak()

// B.15　From a past reference to scale and squared speed
#sheet(13.45pt,11.4pt,21.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.15　From a past reference to scale and squared speed
]
#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoScales.lean#L33")[TwoScales.lean] uses a reference at `r` and symmetric readings at `t`. Here `a` is the scale factor and `v` its proper time derivative. The conclusion `law` gives both parts of (145).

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

The classical branch has #link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1506")[14 checked paths] and the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoScales.lean#L47")[quantum branch] has #link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1522")[15 checked paths]. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/CapArea.lean#L79")[minimum on a round space] has #link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1548")[7 checked paths]. Section 46 identifies the inputs to the area estimate.
]

#pagebreak()

// B.16　The optimized counterexample
#sheet(13.45pt,10.8pt,18.7pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.16　The optimized counterexample
]
The #link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1563")[10 checked paths] for the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/ArcTest.lean#L80")[area estimate] cover independent endpoints, arc derivatives, order of integration and the tube limit. They enter the #link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1582")[10 checked paths] in #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/HalfLeaf.lean#L95")[HalfLeaf.lean]. Here `f` supplies geometric data and `e` bounds the amplitude.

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

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/AllSweeps.lean#L92")[bounds for the total] have #link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1594")[12 checked paths] including latitude sweeps. The #link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1608")[20 checked paths] for the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Separated.lean#L72")[single-history example] reach the gravitational solution, volume history and prediction error.

== B.17　From identifiability to the observed gap
The #link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1630")[19 checked paths] in #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Minimized.lean#L65")[Minimized.lean] recover the gap using the reference and three directional gains.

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
The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpLeaf.lean#L74")[separator estimate] has #link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1687")[12 checked paths] including moments, volume bias and area compensation. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/OptimalPair.lean#L65")[two axes] have #link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1721")[14 checked paths]. Here `d` supplies both sweeps and `c` supplies the required geometry at bisections for every sweep in the class.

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

For the original periodic solution the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/ExactVisits.lean#L68")[specific gap] has #link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1737")[9 checked paths] including agreement of the two surface mass formulas.

#leanfrag[
```lean
theorem optimized_gap :
    (S.E G 1).toReal - (S.E G (-1)).toReal = 3*ε^2/(5*G) := by
  obtain ⟨a,b⟩ := both e S d c hg
  rw [a,b,ENNReal.toReal_ofReal (by positivity),ENNReal.toReal_ofReal (by positivity)]
  ring
```
]

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/ExactVisits.lean#L74")[two-point error with full volume history] has #link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1748")[5 checked paths]. Geometry determines the gap before equality of inputs restricts prediction.

#strong[Reading the proof.] The first two values cover equal and opposite signs of the shear and volume rates. The second excerpt sets the radius to one and inserts the rates of Section 41. The extended nonnegative reals allow infinite variation on individual sweeps. The conversion to real numbers for subtraction takes place only after finiteness of the two optima has been established.
]

#pagebreak()

// B.19　The two-rod proof
#sheet(13.45pt,11.4pt,21.2pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.19　The two-rod proof
]
#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/TwoRods.lean#L50")[TwoRods.lean] has #link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1766")[16 checked paths] to identifiability, reference, rods and optimization. The function `report` uses the radius, gravitational unit, early reference and two symmetric gains.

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
#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpConstant.lean#L35")[Optimality in squared coordinates] has #link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1833")[8 checked paths]. A coefficient works for all admissible input pairs exactly when it is at least $41 \/ 18$. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpConstant.lean#L17")[boundary perturbation] proves necessity. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/AxisSwitch.lean#L50")[mixed estimate] covers a crossing of the corner for sufficiency.

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/SharpConstant.lean#L77")[normalized bound] has #link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1843")[7 checked paths]. Here `band` specifies the region and `ratio` is the normalized gain introduced before (209). Each gain is first converted to squared rates, to which the optimal estimate applies.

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
The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L71")[four-visit field equations] have #link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1784")[11 checked paths]. Both histories satisfy the same derivative and range conditions. These are established before readings and masses are computed on each history.

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L80")[one-rod error bound] has #link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1808")[15 checked paths]. Here `w` fixes the orientation coefficient and amplitude, `hl` links the actual position and orientation to that coefficient, and `hc` makes the tag constant on this history. The estimator `F` is arbitrary.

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

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L55")[attainment result] has #link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1825")[6 checked paths] and does not use the lower bound. It returns the midpoint of a pair of energies at each of two distinct readings. The audit also checks that the two arguments are separate.

The code blocks reproduce the linked sources line by line. Their modules give the surrounding variables, spaces and function definitions.

For a direct check, read the equal-input proof before the mass table. The first uses the direction projection and intrinsic metric. Only the second uses the separator estimate. They meet at the error comparison.
]

#pagebreak()

// B.22　Where isolation falls short
#sheet(12.9pt,8pt,14pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.22　Where isolation falls short
]
#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/ScalarRicci.lean#L38")[Two scalar gravity solutions] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1852")[14 paths]) agree up to a common time. `P` and `Q` use the past records of the same two histories at two cuts. `ricci` and `stress` compare Ricci components with the trace-reversed source. `K,H` and both offsets are arbitrary.

#leanfrag(tight:true)[
```lean
theorem isolated_pair {s b c : ℝ} (hs : s ≤ b) (hb : b < c) (K H a d : Six ℝ) :
    let P := observe (Point.atPoint (past s b)) (Point.atPoint (past s c))
    let Q := observe (Point.atPoint (past c b)) (Point.atPoint (past c c))
    (∀ t, ricci b t = stress b t ∧ ricci c t = stress c t) ∧
    EinsteinScalar (scale b) (rate b) (φ b) (speed b) ∧
    EinsteinScalar (scale c) (rate c) (φ c) (speed c) ∧
    (∀ t ≤ s, data t b = data t c) ∧ (∀ x y, |pressure x y| ≤ density x y) ∧
    Axes.S P K a + Axes.O P K a = 0 ∧ Axes.S Q H d + Axes.O Q H d = 1/2 :=
  ⟨fun t => ⟨full _ t,full _ t⟩,obstruction hs hb K H a d⟩
```
]

For other decompositions the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/NoGo.lean#L26")[faithfulness test] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1868")[6 paths]) requires only a zero sum on identical records and a positive sum on distinct records. This already excludes conservation on all such past records.

#leanfrag(tight:true)[
```lean
theorem faithful {s b c : ℝ} (hs : s ≤ b) (hb : b < c)
    (S O : ∀ t, Record t → Record t → ℝ)
    (nil : ∀ t a, S t a a + O t a a = 0)
    (positive : ∀ t a a', a ≠ a' → 0 < S t a a' + O t a a') :
    S s (past s b) (past s c) + O s (past s b) (past s c) <
    S c (past c b) (past c c) + O c (past c b) (past c c) := by
  rw [identical hs hb.le,nil]
  exact positive _ _ _ (later hb)
```
]

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Failure.lean#L19")[force] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1876")[4 paths]) exceeds any given linear response bound arbitrarily close to the origin. The branching field has no external input and fails the regularity used below. The test concerns present and past records. Providing the entire future in advance would change the experiment.
]

#pagebreak()

// B.23　A threshold in both directions
#sheet(12.9pt,8pt,14pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.23　A threshold in both directions
]
#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Arrival.lean#L73")[Propagation through levels] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1882")[8 paths]) first controls every finite depth. Divergence in every tail then removes the residual. `h` is divergence and `hz` is equality at the initial time. `n` controls precision and `k` selects the observed level.

#leanfrag(tight:true)[
```lean
theorem propagate (h : ¬ Summable (step w)) : Silent d t := by
  have hc (n : ℕ) : Tendsto (travel w n) atTop atTop :=
    (not_summable_iff_tendsto_nat_atTop_of_nonneg (fun k => (step_pos r (k+n)).le)).mp
      (fun hs => h ((summable_nat_add_iff n).mp hs))
  have h₁ (n : ℕ) : Bound d (level n) t := by
    obtain ⟨m,hm⟩ := ((hc n).eventually (eventually_ge_atTop |t-s|)).exists
    exact finite_bound r e inside hz n m hm
  intro k i
  have lim : Tendsto level atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
  have lim' := lim.mul_const ((2:ℝ)^k)
  rw [zero_mul] at lim'
  exact abs_nonpos_iff.mp (ge_of_tendsto lim' (Eventually.of_forall fun n => h₁ n k i))
```
]

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Subspace.lean#L60")[finite bound] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1892")[7 paths]) uses a finite number of levels to trade initial tolerance for final error over a finite time. The converse to exact recovery needs an example that can cross all levels in finite time.

#leanfrag(tight:true)[
```lean
theorem all_orders {w : ℕ → ℝ} (r : Rates w) : Recovers w ↔ ¬ Summable (step w) := by
  constructor
  · intro h a
    obtain ⟨eq,inside,out⟩ := Binary.escaped r a
    exact out (h eq Binary.diagonal Binary.closed_diag inside 0 ())
  · intro time A I inst s t x eq U cl init
    exact closed r time eq (fun _ _ _ _ => rfl) U.toSubalgebra.toSubmodule cl init

theorem real_test {w : ℕ → ℝ} (r : Rates w) : Recovers w ↔ Resolves w :=
  (all_orders r).trans (sharp r).symm
```
]

The converse in the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/OptimalTime.lean#L32")[closed subalgebra test] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1901")[13 paths]) uses a two-point algebra. The forward proof treats the closed subalgebra as a closed subspace and eliminates the error in the quotient. The threshold concerns all internal equations allowed by a budget. A particular model with a loose bound may still identify histories.
]

#pagebreak()

// B.24　From zero outside input to history states
#sheet(12.9pt,8pt,14pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.24　From zero outside input to history states
]
#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Histories.lean#L44")[History generation] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1916")[5 paths]) starts with the closed algebra accessible at a chosen time. `here` registers the fields on a slice. `history` registers what the fields at all times generate together. Both leave open whether any one time can generate all the others.

#leanfrag(tight:true)[
```lean
structure Network (j : ℝ → B →⋆ₐ[ℝ] A) (I : Type*) where
  field : ℕ → I → ℝ → A
  port : ℕ → I → ℝ → A
  here : ∀ s n i, field n i s ∈ (j s).range.topologicalClosure
  history : ∀ U : StarSubalgebra ℝ A, IsClosed (U : Set A) →
    (∀ n i t, field n i t ∈ U) → U = ⊤
  coupling : ∀ s t, ∃ w, Rates w ∧ ¬ Summable (step w) ∧ Equation [[s,t]] w field port
```
]

#leanfrag(tight:true)[
```lean
def isolated := ∀ t n i, D.port n i t = 0

variable (iso : D.isolated)

include iso

omit po so in
theorem full (s : ℝ) : (j s).range.topologicalClosure = ⊤ := by
  let U := (j s).range.topologicalClosure
  have cl : IsClosed (U : Set A) := (j s).range.isClosed_topologicalClosure
  apply D.history U cl
  intro n i t
  obtain ⟨w,r,time,h⟩ := D.coupling s t
  exact closed r time h (fun v _ => iso v) U.toSubalgebra.toSubmodule cl (D.here s) n i

include po so

theorem identifies (s : ℝ) : determines (j s) :=
  determines_of_dense (j s) (D.full iso s)
```
]

`iso` removes the input. `closed` propagates the subspace constraint along the unordered interval. Only after density is proved do we infer #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Histories.lean#L54")[state identification] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1923")[5 paths]) and apply the prediction criterion.

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Quantum.lean#L61")[local quantum system] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1930")[5 paths]) and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Quadratic.lean#L97")[noncommuting quadratic fields] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1937")[10 paths]) obtain response bounds from interaction support and the product rule respectively. Field normalization and generation remain part of both tests.
]

#pagebreak()

// B.25　Dynamical and rod inputs
#sheet(12.9pt,8pt,14pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.25　Dynamical and rod inputs
]
#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Cauchy.lean#L20")[Comparison for smooth equations] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1949")[5 paths]) allows both paths to have the same outside input. It cancels on subtraction. A response bound is built on the two paths over a compact interval. Global existence for every initial state is unnecessary. `N` may vary with time.

#leanfrag(tight:true)[
```lean
theorem cauchy {x y : ℝ → X} {F : X → X} {N : ℝ → ℝ} {input : ℝ → X}
    (hf : ContDiff ℝ 1 F) (hn : ContinuousOn N [[s,t]])
    (hx : ∀ u ∈ [[s,t]], HasDerivAt x (N u • F (x u) + input u) u)
    (hy : ∀ u ∈ [[s,t]], HasDerivAt y (N u • F (y u) + input u) u)
    (eq : x s = y s) : x t = y t := by
  obtain ⟨C,hc,h⟩ := tube hf
    (x := x) (fun u hu => (hx u hu).continuousAt.continuousWithinAt)
    (y := y) (fun u hu => (hy u hu).continuousAt.continuousWithinAt) hn
  apply sub_eq_zero.mp
  apply silent_curve (z := fun u => x u-y u) hc _ (sub_eq_zero.mpr eq)
  intro u hu
  refine ⟨_,(hx u hu).fun_sub (hy u hu),?_⟩
  rw [add_sub_add_right_eq_sub,← smul_sub]
  exact h u hu
```
]

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/EinsteinModel.lean#L48")[four-field operator model] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1956")[9 paths]) treats ordered products by another route. Either model needs a separate connection between observations and geometry. Here is the statement of the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Lengths.lean#L92")[length formula in all directions] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1967")[4 paths]).

#leanfrag(tight:true)[
```lean
theorem all_lengths (r : Rods X V) (t : ℝ) (x : X)
    (reg : ∀ y z, DifferentiableAt ℝ (fun s => r.space s 0 x y z) t)
    (u v n : V) (a b c : ℝ)
    (unit : r.space t 0 x (vector u v n a b c) (vector u v n a b c) = 1) :
    ray (tensor (r.screen t).R (r.pace t x) u v n) a b c =
      (r.screen t).R * (deriv (fun s => log (length r x (vector u v n a b c) s)) t /
        r.room.N t x) := by
```
]

Normalize the vector at the event and hold its label fixed during differentiation. `R` is a length standard and `N` converts coordinate to local time. Renormalizing the length to one at every time before differentiation would erase the signal.
]

#pagebreak()

// B.26　How both gains measure shear
#sheet(12.9pt,8pt,14pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.26　How both gains measure shear
]
In shared loss units `evenMean` and `oddMean` optimize two predictions. All six entries of `read` use one template. `dist` returns the mean squared difference. The definitions and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Gains.lean#L40")[shear decomposition] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1973")[4 paths]) give (248) and (249).

#leanfrag(tight:true)[
```lean
def S (K c : Six ℝ) := evenMean P (nn (read K-c)) 1
def O (K c : Six ℝ) := oddMean P (nn (read K-c)) 1
def signal (i : ℝ) (x c : Six ℝ) := i / (1+dist x c)
```
]

#leanfrag(tight:true)[
```lean
theorem formula (K c : Six ℝ) :
    S P K c = signal P.I (read K) c ∧
    O P K c = dist (read K) c * P.I / (1+dist (read K) c) ∧
    S P K c + O P K c = P.I := by
  simpa only [S,O,signal,dist,one_pow,one_mul] using pair_mean P (nn (read K-c)) 1

theorem shear_gain (K : Six ℝ) :
    let d := theta K^2 + 2/15 * frobenius (shear K)
    S P K 0 = P.I / (1+d) ∧ O P K 0 = d * P.I / (1+d) := by
  dsimp only
  rw [← split,(formula P K 0).1,(formula P K 0).2.1,signal,dist,sub_zero]
  exact ⟨rfl,rfl⟩

theorem rest (hi : 0 < P.I) (K : Six ℝ) : O P K 0 = 0 ↔ K = 0 := by
  rw [(formula P K 0).2.1,dist,sub_zero,div_eq_zero_iff,
    or_iff_left (show (1+square (read K)) ≠ 0 by linarith [nn (read K)]),
    mul_eq_zero,or_iff_left hi.ne',zero]
```
]

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Gains.lean#L47")[rest test] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1979")[4 paths]) needs a positive reference. Otherwise both gains vanish. `frobenius` returns a squared norm. Under an orthogonal frame change, #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Objectivity.lean#L32")[objectivity] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1985")[3 paths]) preserves the mean square and squared shear norm. Comparing a nonzero offset requires specifying its directions as well.

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Optimal.lean#L45")[Optimality] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1990")[2 paths]) compares bounds for six equally weighted unit lines, using pure shear and pure dilation. This constrains conditioning and leaves the labeling of optimal lines open.
]

#pagebreak()

// B.27　Calibration, count and error
#sheet(12.9pt,8pt,14pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.27　Calibration, count and error
]
#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Gains.lean#L66")[Calibrated inversion] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1994")[3 paths]) uses zero and six coordinate offsets. #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Gains.lean#L70")[One fewer] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L1999")[4 paths]) allows an arbitrary fixed base and at most five more centers. Even reporting both gains admits collisions.

#leanfrag(tight:true)[
```lean
theorem seven {i : ℝ} (hi : 0 < i) (K : Six ℝ) :
    reconstruct i (signal i (read K)) = K := by
  rw [reconstruct,(calibrated hi _).2,recover,inverse]

theorem necessary {m : ℕ} (hm : m < 6) (base : Six ℝ) (c : Fin m → Six ℝ) :
    ∃ K H : Six ℝ, K ≠ H ∧
    (S P K base,O P K base) = (S P H base,O P H base) ∧
    ∀ i, (S P K (c i),O P K (c i)) = (S P H (c i),O P H (c i)) := by
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Calibration.lean#L93")[Without a saved reference] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2005")[3 paths]) one more opposite offset suffices. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Calibration.lean#L42")[seven-setting collision] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2010")[6 paths]) allows two realizable positive references and observes symmetry alone. Both lower bounds concern centers fixed in advance.

#leanfrag(tight:true)[
```lean
theorem independent {i : ℝ} (hi : 0 < i) (K : Six ℝ) (k : Fin 6) :
    let s := signal i (read K)
    contrast k s = i ∧ reconstruct (contrast k s) s = K := by
  dsimp only
  rw [eighth hi,seven hi]
  exact ⟨rfl,rfl⟩
```
]

#leanfrag(tight:true)[
```lean
theorem dark_seven (b : Six ℝ) (c : Fin 6 → Six ℝ) :
    ∃ i j : ℝ, realized i ∧ realized j ∧ 0 < i ∧ 0 < j ∧
      ∃ K H : Six ℝ, K ≠ H ∧ signal i (read K) b = signal j (read H) b ∧
        ∀ k, signal i (read K) (c k) = signal j (read H) (c k) := by
```
]

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Noise.lean#L32")[error bound] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2018")[4 paths]) concerns squared distances inferred from gains. The zero-offset error is shared by all six coordinates. #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Noise.lean#L53")[Attainment by tensors] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2024")[3 paths]) rules out an artificial loss from bounding errors independently.

#leanfrag(tight:true)[
```lean
theorem saturation (ε : ℝ) (he : 0 ≤ ε) :
    ∃ x y : Six ℝ, Close (dist x) (dist y) ε ∧
      frobenius (form (dist x) - form (dist y)) = 225/2 * ε^2 := by
```
]
]

#pagebreak()

// B.28　From local lengths to a static total
#sheet(12.9pt,8pt,14pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.28　From local lengths to a static total
]
#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/RodExperiment.lean#L38")[Six marked directions] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2029")[5 paths]) connect rods with tensor readings. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Conservation.lean#L49")[history criterion] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2036")[5 paths]) tests all pairs of preparations under restriction to a slice. A single pair that happens to give a constant reading cannot replace this quantifier.

#leanfrag(tight:true)[
```lean
theorem rods (h : Ready r t x n) :
    sixRates r t x n = read (atRod r t x n) := by
  have e (a b c : ℝ) (u : a^2+b^2+c^2 = 1) :
      actualRate r t x n a b c = ray (atRod r t x n) a b c :=
    (all_lengths r t x h.smooth _ _ _ _ _ _ ((h.frame a b c).trans u)).symm
  obtain ⟨a,b,_⟩ := roots
  rw [directions,sixRates]
  congr 1 <;> apply e <;> simp only [neg_sq,a,b] <;> linarith [weights.2.2.1]
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Screen.lean#L52")[Surface mass] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2043")[4 paths]) computed from lengths and shear equals the rule fixed by independent tests. `Local` records geometry and `Tests` records the calibration of the rule.

#leanfrag(tight:true)[
```lean
theorem gravity (r : Rods X V) (t : ℝ) (n : X → V) (G : ℝ) (h : r.Local)
    {F : Rule} (f : Tests G (r.screen t).R F) :
    fromLengths r t n G = (r.screen t).calibrated F := by
  unfold fromLengths Screen.calibrated
  simp_rw [f.resolve,← Axes.shear_section,Axes.restrict r h t]
```
]

This is the last part of the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Ledger.lean#L74")[static proof] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2049")[3 paths]). `fixed` eliminates the rate tensor and fixes the spatial term. `hm` equates instrument readings and `ha` equates the independent surface readings. The final rewrites pass to variation and the infimum over sweeps.

#leanfrag(tight:true)[
```lean
    | some r =>
      have fixed := f w l r e
      unfold fromLengths
      simp_rw [Axes.fixed r fixed,r.same (loc w l r e) fixed t u]
  have hm : meter C N U G i t = meter C N U G i u :=
    (readout C N U hi same t).trans (hg.trans (readout C N U hi same u).symm)
  have ha : actual C F t = actual C F u := (he t).symm.trans (hm.trans (he u))
  refine ⟨he t,he u,hm,?_,?_,?_⟩
  · intro w
    rw [hm]
  · rw [hm]
  · rw [ha]
```
]
]

#pagebreak()

// B.29　Checking the premises for energy conservation
#sheet(12.9pt,8pt,14pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.29　Checking the premises for energy conservation
]
The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Total.lean#L60")[zero-input network theorem] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2054")[15 paths]) packages its conclusions in `Result`. `i` is saved in a prediction experiment. `D` measures the difference of geometric profiles. Only the final implication uses fixed lengths in all directions. The comparisons allow extended nonnegative values.

#leanfrag(tight:true)[
```lean
def Result (j : ℝ → B →⋆ₐ[ℝ] A) : Prop :=
  let U := detector p q j
  let i := saved p q j r H c
  let A₁ := meter C N U G i
  let E := fun v => low (A₁ v) J
  let D := ⨆ w, total (fun l => geometry C N G t w l - geometry C N G u w l) J
  (∀ s, Universal (j s)) ∧ 0 < i ∧
  (∀ s K d, Axes.S (U s) K d + Axes.O (U s) K d = i) ∧
  (∀ s K, Axes.reconstruct i (Axes.S (U s) K) = K) ∧
  E t = low (geometry C N G t) J ∧ E t = low (actual C F t) J ∧
  E t ≤ E u + D ∧ E u ≤ E t + D ∧
  ((∀ w l a, C w l = some a → a.room.fixed) →
    A₁ t = A₁ u ∧ (∀ w, total (A₁ t w) J = total (A₁ u w) J) ∧
    E t = E u ∧ low (actual C F t) J = low (actual C F u) J)
```
]

#leanfrag(tight:true)[
```lean
variable (sep : distinguish p q)
    (loc : ∀ w l a, C w l = some a → a.Local)
    (cal : ∀ w l a, C w l = some a → ∀ s, Tests G (a.screen s).R (F w l s))

include po so sep loc cal

theorem energy (law : ∀ s, Universal (j s)) : Result p q C F N J G r H c t u j := by
  have hi := lit p q j cstar sep law r H c
  have eq := transfer p q j law r H c
  have m := moving C F N J (detector p q j) hi eq loc cal t u
  exact ⟨law,hi,eq,fun s => earlier hi (eq s),m.1,m.2.1,m.2.2.1,m.2.2.2,
    fun f => (stationary C F N J (detector p q j) hi eq loc cal f t u).2.2⟩

theorem closed_system (M : Response.Network j I) (iso : M.isolated) :
    Result p q C F N J G r H c t u j :=
  energy p q C F N J G r H c t u sep loc cal (isolate M iso)
```
]

`sep` selects distinguishable preparations. `loc` and `cal` specify the surface and independent mass tests. The inner theorem `energy` takes a symmetry--order law. The last line proves this input from isolation and internal equations. The value of `E` also depends on geometry, the gravitational constant and the sweep family.
]

#pagebreak()

// B.30　Two dynamics for the same geometry
#sheet(12.9pt,8pt,14pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.30　Two dynamics for the same geometry
]
#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Total.lean#L64")[Quadratic equations] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2071")[8 paths]) and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Total.lean#L68")[local quantum evolution] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2081")[8 paths]) separately give the symmetry--order law used by `energy`. Both use the same classical rod experiment. Operator-valued directions require a further treatment of fluctuations.

#leanfrag(tight:true)[
```lean
theorem field_system (M : Response.Quadratic j I) (iso : ∀ a v, M.port a v = 0) :
    Result p q C F N J G r H c t u j :=
  energy p q C F N J G r H c t u sep loc cal (nonlinear M iso)

theorem quantum_system (M : Response.Spin j I) (iso : ∀ v k l, M.port k l v = 0) :
    Result p q C F N J G r H c t u j :=
  energy p q C F N J G r H c t u sep loc cal (spin M iso)
```
]

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Revisit.lean#L54")[mean readings on four visits] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2091")[4 paths]) compare the first two events. `c` is a common scale parameter. Both zero-offset gains agree even though the mean signal includes squared shear.

#leanfrag(tight:true)[
```lean
theorem blind (c : ℝ) :
    let A := mark w 0 c
    let B := mark w π c
    Axes.S (P 0) A 0 = Axes.S (P π) B 0 ∧ Axes.O (P 0) A 0 = Axes.O (P π) B 0 := by
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Revisit.lean#L72")[Directional inversion] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2097")[3 paths]) returns the correct total at all four events and the first two totals differ strictly. In this excerpt `visits` provides the events, `table` the independently computed totals and `thresholds` the comparison inequalities.

#leanfrag(tight:true)[
```lean
theorem resolves {Y L : Type*} [MeasurableSpace L] (S : Family Y L)
    (d : S.Axes) (c : ∀ u, S.smooth u) {G : ℝ} (hg : 0 < G) :
    (∀ t ∈ ({0,π,2*π,3*π} : Set ℝ), estimate P w i G t = value S w G t) ∧
    value S w G π < value S w G 0 := by
  obtain ⟨a,b,p,q⟩ := w.visits
  obtain ⟨h₀,h₁,h₂,h₃⟩ := w.table S d c hg
  obtain ⟨u,v,r,l⟩ := w.thresholds
```
]

Detecting shear and identifying its signed directions are distinct goals. Here the latter resolves the mass difference.
]

#pagebreak()

// B.31　Quantum data lost at all offsets
#sheet(12.9pt,8pt,14pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.31　Quantum data lost at all offsets
]
In the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/QuantumGain.lean#L48")[operator shear formula] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2102")[6 paths]) `moment` takes the expectation of a filtered quadratic expression. The operator sum precedes squaring. Squaring a mean would omit variance.

#leanfrag(tight:true)[
```lean
theorem shear_gain (K : Six (selfAdjoint A)) :
    let d := moment ω B (theta K) + (2/15)*size ω B (shear K)
    S ω B P (Axes.read K) = P.I/(1+d) ∧ O ω B P (Axes.read K) = d*P.I/(1+d) := by
  dsimp only
  rw [← isotropic]
  exact ⟨(settings _ _ _ _).1,(settings _ _ _ _).2.1⟩
```
]

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Pauli.lean#L75")[Pauli pair] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2110")[6 paths]) agrees in both gains at every classical offset. Combining directions before measurement gives reconstructed values one and zero.

#leanfrag(tight:true)[
```lean
theorem blind {E : Type*} [AddCommGroup E] [Module ℝ E] (P : Experiment E)
    (c : Six ℝ) (h : 0 < P.I) :
    let X := shift (Axes.read K) c
    let Y := shift (Axes.read H) c
    S state 1 P X = S state 1 P Y ∧ O state 1 P X = O state 1 P Y ∧
    Directions.reduce P.I (taps state 1 P (Axes.read K)) = 1 ∧
    Directions.reduce P.I (taps state 1 P (Axes.read H)) = 0 := by
  dsimp only
  rw [(settings _ _ _ _).1,(settings _ _ _ _).1,
    (settings _ _ _ _).2.1,(settings _ _ _ _).2.1,indistinguishable,
    decode _ _ _ h rfl,decode _ _ _ h rfl]
  exact ⟨rfl,rfl,distinguish⟩
```
]

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Interval.lean#L45")[radius bound] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2118")[5 paths]) holds generally. For a particular centered family of curves the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/SharpInterval.lean#L49")[range theorem] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2125")[5 paths]) realizes every point in the interval. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/SharpInterval.lean#L60")[minimax lower bound] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2132")[5 paths]) allows access to the whole curve. Its midpoint estimate is sharp.

#leanfrag(tight:true)[
```lean
theorem exact_range (q d : ℝ) :
    (∃ K, compatible q K ∧ QShape.diagonal state 1 (plane K) = d) ↔
    -15*q/4 ≤ d ∧ d ≤ 9*q/4 := by
```
]
]

#pagebreak()

// B.32　Quantum measurements and classical rods
#sheet(12.9pt,8pt,14pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.32　Quantum measurements and classical rods
]
#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/MinimumTaps.lean#L36")[The two-measurement collision] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2139")[9 paths]) works for any two fixed sets of weights. Even the linear combinations of operators agree, so functions of those combinations cannot distinguish the pair.

#leanfrag(tight:true)[
```lean
theorem minimum {E : Type*} [AddCommGroup E] [Module ℝ E] (P : Experiment E)
    {i : ℝ} (hi : 0 < i) (ref : P.I = i) (w : Fin 2 → Six ℝ) :
    ∃ K H : Six (selfAdjoint M),
      (∀ c, S state 1 P (shift (Axes.read K) c) = S state 1 P (shift (Axes.read H) c) ∧
        O state 1 P (shift (Axes.read K) c) = O state 1 P (shift (Axes.read H) c)) ∧
      (∀ j, lin (w j) (Axes.read K) = lin (w j) (Axes.read H)) ∧
      Directions.reduce i (taps state 1 P (Axes.read H)) <
        Directions.reduce i (taps state 1 P (Axes.read K)) := by
```
]

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Ordered.lean#L55")[filtered local change formula] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2150")[4 paths]) retains both face weights and curvature terms. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/QuantumChain.lean#L38")[whole quantum experiment] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2156")[10 paths]) uses one positive reference derived from history. `pos` also requires positive filter weights.

#leanfrag(tight:true)[
```lean
theorem chain (M : Response.Network j I) (iso : M.isolated) (t u : ℝ) :
    let i := saved p q j r H c
    (∀ s, Universal (j s)) ∧ 0 < i ∧
    (∀ s B₀ Y, S ω B₀ (detector p q j s) Y + O ω B₀ (detector p q j s) Y = i) ∧
    Result ω (detector p q j) C G i S₀ t u := by
  have h := isolate M iso
  have hp := lit p q j cstar sep h r H c
  have hc (s : ℝ) : (detector p q j s).I = saved p q j r H c :=
    (Axes.formula _ 0 0).2.2.symm.trans (transfer p q j h r H c s 0 0)
  exact ⟨h,hp,fun s B₀ Y => (control p q ω r H c sep h s B₀ Y).2,
    both ω (detector p q j) C G _ S₀ hp hc pos t u⟩
```
]

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/ReadingChain.lean#L81")[rod version] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2168")[16 paths]) obtains classical directional data from length derivatives. `frames` checks orthonormality and regularity at each site.

#leanfrag(tight:true)[
```lean
theorem from_rods (frames : regular C N) (M : Response.Network j I) (iso : M.isolated) :
    Readout p q C F N J G r H c t u j := by
  unfold Readout
  simp only [equals C N _ frames]
  exact closed_system p q C F N J G r H c t u sep loc cal M iso
```
]
]

#pagebreak()

// B.33　How a surface mass becomes a sweep total
#sheet(12.9pt,8pt,14pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.33　How a surface mass becomes a sweep total
]
In a #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/HopfSweep.lean#L78")[Hopf sweep] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2186")[7 paths]) the profile goes from zero to a signed peak and back to zero. `absolute` gives twice the magnitude of that peak as total variation. The absolute value follows from partitions of the profile.

#leanfrag(tight:true)[
```lean
theorem absolute (m : ℝ) : total (curve m) (Icc 0 π) = ENNReal.ofReal (2*|m|) := by
  rcases le_total 0 m with h | h
  · rw [abs_of_nonneg h,positive h]
  · have e : (fun u => -curve m u) = curve (-m) := by funext u; simp [curve]
    rw [← invert (curve m),e,abs_of_nonpos h,positive (neg_nonneg.mpr h)]

def point (G a b U V : ℝ) := peak a b ^ 3/(2*G) * psi (twist a b) U V
def energy (G a b U V : ℝ) := peak a b ^ 3/G * |psi (twist a b) U V|

theorem energy_eq {G : ℝ} (hg : 0 < G) (a b U V : ℝ) :
    total (curve (point G a b U V)) (Icc 0 π) = ENNReal.ofReal (energy G a b U V) := by
  have h : 0 ≤ peak a b ^ 3/(2*G) := by unfold peak; positivity
  rw [absolute,point,abs_mul,abs_of_nonneg h,energy]
  congr 1
  ring
```
]

Once the rule passes its tests, different markings give the same profile. Taking the infimum over that family preserves the result. Geodesic spheres give a #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/PathChoice.lean#L39")[different finite total] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2195")[5 paths]) even on the same round three-sphere.

#leanfrag(tight:true)[
```lean
theorem two_totals {G t : ℝ} (hg : 0 < G)
    {a : ℝ → ℝ} (ha : 0 < a t) (U : ℝ) (speed : deriv a t = a t*U) :
    let S := total ((Radial.ProperRound.metric a).mass G t) (Icc 0 π)
    let T := total (curve (point G (a t) (a t) U U)) (Icc 0 π)
    0 < S ∧ S < T ∧ T < ⊤ ∧ T = ENNReal.ofReal factor * S := by
```
]

`S` and `T` each use one type of sweep. They share a factor containing the same gravitational constant and rate. Surface geometry gives the ratio. No adjustable rescaling of the separate local rules enters the proof. Combining the two options into one family would select the smaller value by the infimum. That choice still needs a physical reason.
]

#pagebreak()

// B.34　From the vacuum field to the total
#sheet(12.9pt,8pt,14pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.34　From the vacuum field to the total
]
The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Einstein.lean#L59")[Ricci tensor] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2202")[2 paths]) is computed component by component in an orthonormal frame. The constraint and two evolution equations in `At` imply the Einstein equations. `lapse` permits cancelling the time conversion.

#leanfrag(tight:true)[
```lean
theorem full :
    ric (U s) (V s) (Y a b s) (H b s) (D N U s) (D N V s)
      (D N (Y a b) s) (D N (H b) s) = diagonal (-Λ) Λ Λ := by
  have rel : H b s * Y a b s = 2 * (1/a s)^2 := by
    have ha := h.horizontal
    have hb := h.vertical
    unfold H Y twist
    field_simp
  apply (einstein _ _ _ _ _ _ _ _ rel).2
  rw [D,D,h.hu.deriv,h.hv.deriv,mul_div_cancel_left₀ _ h.lapse.ne',
    mul_div_cancel_left₀ _ h.lapse.ne']
  exact ⟨h.constraint,rfl,rfl⟩
```
]

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Transport.lean#L70")[integrated forecast] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2206")[5 paths]) combines initial signed data with a shear source. #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/VacuumUnique.lean#L54")[Orbit uniqueness] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2213")[10 paths]) compares two paths with a shared clock and initial values in either time order.

#leanfrag(tight:true)[
```lean
theorem predict (hp : p.Solves N Λ [[s,t]]) (hq : q.Solves N Λ [[s,t]])
    (hn : ContinuousOn N [[s,t]]) (start : p.snapshot s = q.snapshot s) :
    p.snapshot t = q.snapshot t := by
  obtain ⟨ha,hb,hU,hV⟩ := data (hp t right_mem_uIcc) (unique hp hq hn (read_eq start))
  rw [snapshot,snapshot,ha,hb,hU,hV]
```
]

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/VacuumMeter.lean#L27")[vacuum measurement theorem] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2225")[18 paths]) joins these steps to state identification and decoding. Its three expressions use the two-scale profile, one directional measurement and integrated transport.

#leanfrag(tight:true)[
```lean
    0 < i ∧ m = Hopf.profile F d (v.a t) (v.b t) (v.U t) (v.V t) ∧
    E = ENNReal.ofReal (energy G (v.a t) (v.b t) (v.U t) (v.V t)) ∧
    E = ENNReal.ofReal (gravity G M.Λ (v.a t) (v.b t)
      (squared i (tap P (v.a t) (v.U t) (v.V t))/(v.a t)^2)) ∧
    E = ENNReal.ofReal (peak (v.a t) (v.b t)^3 / G *
      |M.Λ/3 + (contrast v.a v.b v.U v.V M.Λ s +
        ∫ z in (s:ℝ)..(t:ℝ), source v.a v.b v.U v.V M.N z)/v.a t^3|) := by
```
]
]

#pagebreak()

// B.35　Same radius and mean, different masses
#sheet(12.9pt,8pt,14pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.35　Same radius and mean, different masses
]
The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/TaubJet.lean#L79")[Taub equations] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2245")[9 paths]) require positivity conditions on the parameters and interval. Both sets of data in the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Unbounded.lean#L40")[factor of four example] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2256")[6 paths]) lie on vacuum solutions. In common units the mean rate and squared shear agree.

#leanfrag(tight:true)[
```lean
theorem vacuum : At (a L) (b L μ) (U L μ) (V L μ) (N L μ s) 0 s := by
  obtain ⟨hn,ha,hb⟩ := lapse hf hl
  exact ⟨hn,ha,hb,horizontal hl hf,vertical hl hf,temporal hl hf,du hl hf,dv hl hf⟩
```
]

#leanfrag(tight:true)[
```lean
theorem anchor_pair (G : ℝ) :
    Event firstL firstM 2 2 (-7/4) ∧
    Event secondL secondM (-1/2) (-1/2) (13/4) ∧
    theta 2 = 3/4 ∧ shear 2 = 5/4 ∧
    Axes.square (Axes.read (K 2 1)) = 29/16 ∧
    energy G 1 1 2 (-7/4) = 4*energy G 1 1 (-1/2) (13/4) := by
```
]

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/VacuumPair.lean#L24")[zero-offset collision] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2264")[3 paths]) holds for every reference length. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Unbounded.lean#L31")[unbounded factor proof] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2269")[8 paths]) uses the square of the proposed factor as a threshold. If one prediction could approximate both values in both directions, the true ratio could not exceed that square.

#leanfrag(tight:true)[
```lean
theorem no_factor {G B : ℝ} (hg : 0 < G) (hb : 0 < B) (f : (ℝ × (ℝ → ℝ)) → ℝ) :
    ∃ v, Realized v ∧ (E G v > B * f (input v) ∨ f (input v) > B * E G v) := by
  obtain ⟨v,hv,ha,hc,_,_,he⟩ := unbounded hg (B^2)
  by_contra! h
  have hu := (h v ha).1
  have hl := (h (-1/v) hc).2
  rw [collapse hv] at hu
  linarith only [he,hu,mul_le_mul_of_nonneg_left hl hb.le]
```
]

A #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/VacuumPair.lean#L51")[horizontal measurement] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2279")[5 paths]) retains a selected direction and recovers the total using the vacuum constraint at the round slice.

#leanfrag(tight:true)[
```lean
theorem axis {A : Type*} [AddCommGroup A] [Module ℝ A] (P : Rate.Experiment A)
    {i : ℝ} (hi : 0 < i) (eq : P.I = i) (G : ℝ) :
    E G r = peak 1 1^3/(2*G) * (i/tap P 1 r (transverse r)) :=
  round P (initial (event hr)) hi eq
```
]
]

#pagebreak()

// B.36　Evolution in a coupled system
#sheet(12.9pt,8pt,14pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.36　Evolution in a coupled system
]
#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Physical.lean#L41")[Reduction of the physical equations] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2286")[9 paths]) goes both ways. Geometry and the source-free Maxwell equations imply evolution. Conversely one substitutes the solution back into the component equations. Dust density `L` must equal the constraint value computed from the other variables.

#leanfrag(tight:true)[
```lean
theorem reduce {p : Path} {N Λ L s : ℝ} :
    p.Physical N Λ L s ↔ p.On N Λ s ∧ L = p.dust Λ s := by
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/MatterBalance.lean#L38")[Comoving balances] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2297")[7 paths]) follow by differentiation. The scale powers differ. Neither balance supplies conservation of the whole mass.

#leanfrag(tight:true)[
```lean
theorem comoving :
    HasDerivAt (fun t => p.a t^2 * p.b t * p.dust Λ t) 0 s ∧
    HasDerivAt (fun t => p.a t^4 * p.light t) 0 s := by
  constructor
  · convert ((h.ha.fun_pow 2).fun_mul h.hb).fun_mul (dust_rate h) using 1
    norm_num
    ring
  · convert (h.ha.fun_pow 4).fun_mul (photon h) using 1
    norm_num
    ring
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/MatterHistory.lean#L19")[Uniqueness from six values] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2306")[6 paths]) applies smooth comparison to two solutions with the same initial data. Outside input is zero here.

#leanfrag(tight:true)[
```lean
theorem same {p q : Path} {N : ℝ → ℝ} {Λ s t : ℝ}
    (hn : ContinuousOn N [[s,t]])
    (hp : ∀ u ∈ [[s,t]], p.On (N u) Λ u)
    (hq : ∀ u ∈ [[s,t]], q.On (N u) Λ u)
    (e : p.read s = q.read s) : p.read t = q.read t :=
  Response.cauchy (input := 0) (smooth Λ) hn
    (fun u hu => Path.jet (hp u hu)) (fun u hu => Path.jet (hq u hu)) e
```
]

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/MatterTransport.lean#L81")[integral with matter] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2314")[6 paths]) still transports a signed value. `flow` includes dust, shear and electromagnetic terms. Take the absolute value after integration.

#leanfrag(tight:true)[
```lean
theorem forecast (G : ℝ) (h : ∀ r ∈ [[s,t]], p.On (N r) Λ r)
    (hn : ContinuousOn N [[s,t]]) :
    energy G (p.a t) (p.b t) (p.U t) (p.V t) =
      peak (p.a t) (p.b t)^3 / G *
      |Λ/3 + (contrast p.a p.b p.U p.V Λ s + ∫ z in s..t, p.flow N Λ z)/p.a t^3| := by
```
]
]

#pagebreak()

// B.37　Positivity and finiteness in a static closed universe
#sheet(12.9pt,8pt,14pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.37　Positivity and finiteness in a static closed universe
]
This register asks complete time records to separate samples. The premise in `separate` quantifies over all times in the interval. Separation by a single snapshot must be derived.

#leanfrag(tight:true)[
```lean
structure Laboratory (Ω : Type*) [MeasurableSpace Ω] (J : Set ℝ) where
  path : Ω → Path
  L : Ω → ℝ → ℝ
  N : ℝ → ℝ
  Λ : ℝ
  region : OrdConnected J
  interior : IsOpen J
  clock : ContinuousOn N J
  field : ∀ x, ∀ s ∈ J, (path x).Physical (N s) Λ (L x s) s
  separate : ∀ x y, (∀ t ∈ J, (path x).read t = (path y).read t ∧ L x t = L y t) → x = y
  observe : ∀ t ∈ J, Measurable (fun x => (path x).read t)
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Forced.lean#L32")[Staticity] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2322")[5 paths]) forces both rates to vanish and restricts the sources. Here is the proof of the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Complete.lean#L30")[full theorem] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2329")[21 paths]). `hs` already supplies identification, calibration and the total from the field equations. `fixed` is used afterwards.

#leanfrag(tight:true)[
```lean
  have hs (u : J) := M.sample.chain p q s u H c G x sep hg
  refine ⟨fun z => ⟨M.infer_dust x z z.property,M.balance x z⟩,hs t,?_⟩
  intro a b fixed
  have e (z : J) : M.sample.totalRead p q s H c G x z =
      ENNReal.ofReal (peak a b^3/G*(twist a b)^2) := by
    obtain ⟨hu,hv⟩ := M.rest fixed z
    obtain ⟨ha,hb⟩ := fixed z z.property
    refine (hs z).2.2.2.2.1.trans (congrArg ENNReal.ofReal ?_)
    change energy G ((M.path x).a z) ((M.path x).b z)
      ((M.path x).U z) ((M.path x).V z) = _
    rw [ha,hb,hu,hv,energy,psi,zero_mul,add_zero,abs_of_nonneg (sq_nonneg _)]
  obtain ⟨ha,hb⟩ := fixed t t.property
  have ha' := (M.field x t t.property).ah.trans_eq ha
  have hb' := (M.field x t t.property).bh.trans_eq hb
  have hp : 0 < peak a b^3/G*(twist a b)^2 := by unfold peak twist; positivity
  exact ⟨(e t).trans (e s).symm,e t,(ENNReal.ofReal_pos.mpr hp).trans_eq (e t).symm,
    (e t).trans_lt ENNReal.ofReal_lt_top⟩
```
]

Positivity uses positive lengths and gravitational constant. Finiteness follows from an explicit real value. Both arguments concern this family of Hopf sweeps.
]

#pagebreak()

// B.38　Evolving fields at fixed spatial lengths
#sheet(12.9pt,8pt,14pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.38　Evolving fields at fixed spatial lengths
]
#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/ClockStates.lean#L68")[Two electromagnetic histories] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2352")[5 paths]) have equal stress. Stress alone cannot distinguish them. The preparation retains the electric and magnetic directions. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/StaticUniverse.lean#L52")[explicit experiment] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2359")[6 paths]) obtains a positive reference of one half from two point preparations. `H,c` select the initial settings.

#leanfrag(tight:true)[
```lean
theorem observe_all (s t : (univ : Set ℝ)) (x : Bool) (H c : Axes.Six ℝ) :
    let M := sample ha hb lt
    let T := M.totalRead left right s H c G x
    let u := M.view.instrument left right t
    M.view.base left right s H c = 1/2 ∧
    Axes.S u 0 0 + Axes.O u 0 0 = 1/2 ∧
    T t = ENNReal.ofReal (fixed G a b) ∧
    0 < T t ∧ T t < ⊤ ∧ T t = T s := by
```
]

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Realization.lean#L38")[realization theorem] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2367")[16 paths]) proves a positive electric derivative at the origin, checks geometry, Maxwell equations and source inequalities at each time, and compares arbitrary times. `E` inside `M.path` denotes the electric field, `T` the total.

#leanfrag(tight:true)[
```lean
theorem realized (hg : 0 < G) (s t : (univ : Set ℝ)) :
    let M := lab ha hb lt
    let T := M.sample.totalRead left right s 0 0 G false
    0 < deriv (M.path false).E 0 ∧
    (∀ x u, (M.path x).Physical 1 M.Λ (M.L x u) u) ∧
    (∀ x u, let l := M.L x u
            let r := (M.path x).light u
            0 < l ∧ |r| ≤ l+r ∧ |-r| ≤ l+r) ∧
    M.sample.Outcome left right s t 0 0 G false ∧
    T t = T s ∧ T t = ENNReal.ofReal (fixed G a b) ∧ 0 < T t ∧ T t < ⊤ := by
  let M := lab ha hb lt
  have h := M.full left right s t 0 0 false distinct hg
  have k : ∀ x u, 0 < M.L x u := by
    intro x u
    have hp := (order ha hb lt.le).1
    change 0 < 2*twist a b^2
    positivity
  exact ⟨(moving ha hb lt.le 0 lt).1,fun x u => M.field x u (mem_univ _),
    fun x u => ⟨k x u,(positive_energy _ _ _ (k x u).le).2⟩,h.2.1,
    h.2.2 a b (fun _ _ => ⟨rfl,rfl⟩)⟩
```
]

Fixed spatial lengths leave a directly measurable change in the fields. This example separates the two conditions.
]

#pagebreak()

// B.39　Zeros and spatial infinity
#sheet(12.9pt,8pt,14pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.39　Zeros and spatial infinity
]
The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Crossing.lean#L52")[vacuum zero] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2385")[10 paths]) has a nonzero curvature component. Mixed curvature crosses zero with nonzero slope. The absolute value creates a cusp. The simultaneous conclusions are as follows.

#leanfrag(tight:true)[
```lean
theorem crossing {G : ℝ} (hg : 0 < G) :
    (∀ s ∈ Icc (0:ℝ) 2, At (a 1) (b 1 1) (U 1 1) (V 1 1) (N 1 1 s) 0 s) ∧
    cross 1 = -2 ∧ deriv (mixed (a 1) (b 1 1) (U 1 1) (V 1 1)) 1 = -3 ∧
    energy G (a 1 1) (b 1 1 1) (U 1 1 1) (V 1 1 1) = 0 ∧
    ¬ DifferentiableAt ℝ
      (fun u => energy G (a 1 u) (b 1 1 u) (U 1 1 u) (V 1 1 u)) 1 := by
```
]

A different issue occurs on noncompact space. #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Profiles.lean#L56")[Finite-radius separation] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2397")[4 paths]) precedes the limit. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/OuterMeter.lean#L42")[radial meter] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2403")[7 paths]) also takes spatial data. Its `data.q` input to `P.even` cannot be replaced by zero-offset strain readings.

#leanfrag(tight:true)[
```lean
theorem radial (hi : 0 < i) (same : ∀ K c, Axes.S P K c + Axes.O P K c = i)
    (data : EinsteinInput G) : result P G i data = data.energy := by
  rw [result,EinsteinInput.energy_eq,Data.energy_eq,Data.massEnergy_eq,
    Radial.Slice.energy_identity,← monotone_end]
  have e : (fun x => meter G i (radius x) (Axes.S P 0) (P.even (data.q x))) =
      data.data.spatial.cluster.m := by
    funext x
    exact local_meter P hi same _ _ _
  rw [e]
```
]

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/EndsPair.lean#L41")[cluster comparison] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2412")[12 paths]) uses one preparation pair and the same temporal curves. One end mass is finite and the other diverges. The final line also bounds the structural signal of Part I at every positive scale.

#leanfrag(tight:true)[
```lean
    (∀ v, ∀ μ ν : Measure Bool, μ.map (now ha hg v) = ν.map (now ha hg v) → μ = ν) ∧
    (∀ k, (scene ha hg s k).g = (scene ha hg t k).g) ∧
    0 < i ∧ (∀ K c, Axes.S U K c + Axes.O U K c = i) ∧
    (∀ c, Axes.S U 0 c = i/(1+Axes.square (-c))) ∧ Axes.O U 0 0 = 0 ∧
    result U G i (scene ha hg t false) = ENNReal.ofReal (a/(16*G)) ∧
    result U G i (scene ha hg t true) = ∞ ∧
    (∀ z > 0, 0 < (scene ha hg t true).ρ z) ∧
    (∃ B : ℝ≥0∞, B < ∞ ∧ ∀ v r, 0 < r → (scene ha hg v true).sum r ≤ B) := by
```
]
]

#pagebreak()

// B.40　When the total is conserved
#sheet(12.9pt,8pt,14pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.40　When the total is conserved
]
The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Power.lean#L76")[signed derivative] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2426")[6 paths]) includes a positive factor and an algebraic expression of variable sign. Taking an absolute value requires care at zero.

#leanfrag(tight:true)[
```lean
def factor (G : ℝ) (a b : ℝ → ℝ) (s : ℝ) := peak (a s) (b s)^3/G

def signed (G : ℝ) (a b U V : ℝ → ℝ) (s : ℝ) :=
  factor G a b s * mixed a b U V s

def reading (G : ℝ) (a b U V : ℝ → ℝ) (s : ℝ) :=
  energy G (a s) (b s) (U s) (V s)

def power (y U V Λ L W : ℝ) :=
  U*(Λ-W)+(V-U)*(3/2*psi y U V+3*y^2-L/2)
```
]

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/BalanceTest.lean#L61")[open interval criterion] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2434")[6 paths]) treats zeros before using the mean value theorem. `field` registers the coupled equations and `source` uses dust inferred from the constraint.

#leanfrag(tight:true)[
```lean
theorem test {G : ℝ} (hg : 0 < G) (p : Matter.Path) {N : ℝ → ℝ} {Λ : ℝ}
    {J : Set ℝ} (op : IsOpen J) (con : OrdConnected J) (field : ∀ s ∈ J, p.On (N s) Λ s) :
    (∀ s ∈ J, ∀ t ∈ J,
      reading G p.a p.b p.U p.V s = reading G p.a p.b p.U p.V t) ↔
      ∀ t ∈ J, source p Λ t = 0 := by
```
]

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/PowerMeter.lean#L38")[instrument test] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2442")[13 paths]) uses the actual dust density. Finiteness precedes conversion to a real value. The gain sum is constant regardless of the power. The total is constant if and only if power vanishes throughout the interval.

#leanfrag(tight:true)[
```lean
theorem power_test :
    let v := M.path x
    let E := M.sample.totalRead p q s H c G x
    let i := M.sample.view.base p q s H c
    0 < i ∧
    (∀ t : J, ∀ K b,
      Axes.S (M.sample.view.instrument p q t) K b +
      Axes.O (M.sample.view.instrument p q t) K b = i) ∧
    ((∀ u t : J, E u = E t) ↔
      ∀ t ∈ J, power (v.y t) (v.U t) (v.V t) M.Λ (M.L x t) (v.light t) = 0) := by
  have h := (M.full p q s s H c x sep hg).2.1
  refine ⟨h.2.2.1,h.2.1,?_⟩
  have e := M.read_eq p q s H c x sep hg
```
]
]

#pagebreak()

// B.41　Change on arbitrarily short intervals
#sheet(12.9pt,8pt,14pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.41　Change on arbitrarily short intervals
]
Here the cosmological constant vanishes in biaxial vacuum. At #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Critical.lean#L69")[both types of critical point] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2457")[6 paths]) `testField` crosses from positive to negative. A zero of mixed curvature cannot be such a point. The resulting #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Extrema.lean#L24")[cusp] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2465")[5 paths]) is a strict local minimum.

#leanfrag(tight:true)[
```lean
theorem descends (h : At a b U V n 0 s)
    (z : V s-U s = 0 ∨ level a b U V s = 0) :
    mixed a b U V s ≠ 0 ∧ testField a b U V s = 0 ∧
    ∃ r, r < 0 ∧ HasDerivAt (testField a b U V) r s := by
```
]

#leanfrag(tight:true)[
```lean
theorem zero_crossing (hg : 0 < G) (h : At a b U V n 0 s)
    (zero : mixed a b U V s = 0) :
    reading G a b U V s = 0 ∧
    ¬ DifferentiableAt ℝ (reading G a b U V) s ∧
    ∀ᶠ t in 𝓝[≠] s, 0 < reading G a b U V t := by
```
]

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Extrema.lean#L62")[strict maximum proof] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2472")[8 paths]) passes to the square of the signed value. Its derivative is a positive coefficient times `testField`. `peak_test` uses the mean value theorem on both sides.

#leanfrag(tight:true)[
```lean
  have law : ∀ᶠ t in 𝓝 s, ∃ c : ℝ, 0 < c ∧
      HasDerivAt (fun u => signed G a b U V u ^ 2) (c*testField a b U V t) t := by
    filter_upwards [field] with t ht
    refine ⟨3*N t*(factor G a b t)^2,?_,ledger G ht⟩
    exact mul_pos (mul_pos (by norm_num) ht.lapse)
      (sq_pos_of_pos (positive hg ht.horizontal ht.vertical))
  filter_upwards [peak_test law eq dr hr] with t ht
  exact sq_lt_sq.mp ht
```
]

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/VacuumDrift.lean#L52")[nearby change theorem] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2482")[10 paths]) excludes constancy in any neighborhood. Preparations, reference time and gravitational constant stay fixed.

#leanfrag(tight:true)[
```lean
theorem drift (vac : M.Λ = 0) (op : IsOpen J) (t : J) {ε : ℝ} (he : 0 < ε) :
    let E := M.totalRead p q s H c G x
    let i := M.view.base p q s H c
    0 < i ∧
    (∀ u : J, ∀ K b, Axes.S (M.view.instrument p q u) K b +
      Axes.O (M.view.instrument p q u) K b = i) ∧
    ∃ u : J, |(u:ℝ)-t| < ε ∧ (E u).toReal ≠ (E t).toReal := by
```
]
]

#pagebreak()

// B.42　One clock for two vacuum solutions
#sheet(12.9pt,8pt,14pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.42　One clock for two vacuum solutions
]
#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/Synchronized.lean#L22")[Proper time synchronization] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2494")[6 paths]) integrates each positive lapse and takes local inverses. Intersect the valid neighborhoods and choose an open interval containing zero. This allows comparison of actual time derivatives.

#leanfrag(tight:true)[
```lean
theorem synchronized {r : ℝ} (hr : r ≠ 0) :
    ∃ (J : Set ℝ) (M : Ensemble Bool J), matched M r := by
  have hn : -1/r ≠ 0 := div_ne_zero (by norm_num) hr
  obtain ⟨v,hv,sv⟩ := calibrated hr
  obtain ⟨w,hw,sw⟩ := calibrated hn
  obtain ⟨l,u,h0,sub⟩ := mem_nhds_iff_exists_Ioo_subset.mp (sv.and sw)
  let J := Ioo l u
```
]

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/MovingPair.lean#L46")[same moving histories] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2502")[11 paths]) meet all the following conditions. The reference is always one half. At the round event `z` both zero-offset gains agree for all reference lengths. For any saving time `s` there is a fixed ratio of totals, and both branches vary arbitrarily close to every time.

#leanfrag(tight:true)[
```lean
def trial (M : Ensemble Bool J) (z : J) (G r : ℝ) : Prop :=
  let P := M.view.instrument left right
  (∀ t : J, ∀ H c, Axes.S (P t) H c + Axes.O (P t) H c = 1/2) ∧
  (∀ R, Axes.S (P z) (K r R) 0 = Axes.S (P z) (K (-1/r) R) 0 ∧
        Axes.O (P z) (K r R) 0 = Axes.O (P z) (K (-1/r) R) 0) ∧
  (∀ s : J, let T := reported M s G
    0 < T true z ∧ T false z = r^2 * T true z ∧
    ∀ x (t : J), ∀ ε : ℝ, 0 < ε → ∃ u : J, |(u:ℝ)-t| < ε ∧ T x u ≠ T x t)
```
]

#leanfrag(tight:true)[
```lean
theorem two_histories (hr : r ≠ 0) (hg : 0 < G) :
    ∃ (J : Set ℝ) (M : Ensemble Bool J) (h : matched M r), trial M ⟨0,h.2.1⟩ G r := by
  obtain ⟨J,M,h⟩ := synchronized hr
  refine ⟨J,M,h,fun t H c => (M.view.history left right t H c).trans control,
    fun R => (equal hr _ R).2.2,?_⟩
  intro s
  have l := at_origin h hg s false
  have u := at_origin h hg s true
  have hv : -1/r ≠ 0 := div_ne_zero (by norm_num) hr
  refine ⟨(energy_pos hv hg).trans_eq u.symm,
    l.trans ((ratio hr G).trans (congrArg (fun e => r^2 * e) u.symm)),?_⟩
  intro x t ε he
  exact (M.drift left right s 0 0 G x distinct hg h.2.2.1 h.1 t he).2.2
```
]

`false` and `true` label two fixed trajectories throughout.
]

#pagebreak()

// B.43　Removing the unknown radius from the time record
#sheet(12.9pt,8pt,14pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.43　Removing the unknown radius from the time record
]
The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/ScalarJet.lean#L46")[derivative theorem] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2515")[8 paths]) starts with observed `q` agreeing locally with the geometric signal. Passing neighborhood equalities through two derivatives allows a third derivative at the center. Extensions outside the window need not satisfy the equations.

#leanfrag(tight:true)[
```lean
theorem reads {q : ℝ → ℝ} (law : ∀ᶠ t in 𝓝 s, Solution v t)
    (same : q =ᶠ[𝓝 s] Q v) :
    Samples q s (Q v s) (Q₁ v s) (Q₂ v s) (Q₃ v s) := by
  have e := law.self_of_nhds
  have d₁ : deriv q =ᶠ[𝓝 s] Q₁ v := by
    filter_upwards [law,same.deriv] with t ht he
    exact he.trans (dq ht).deriv
  have d₂ : deriv (deriv q) =ᶠ[𝓝 s] Q₂ v := by
    filter_upwards [law,d₁.deriv] with t ht he
    exact he.trans (dq₁ ht).deriv
  exact ⟨same.eq_of_nhds,(dq e).congr_of_eventuallyEq same,
    (dq₁ e).congr_of_eventuallyEq d₁,(dq₂ e).congr_of_eventuallyEq d₂⟩
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/ScalarInverse.lean#L49")[Inversion at known radius] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2525")[6 paths]) uses the odd third-order term to separate opposite shears. In #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/ScaleFromTime.lean#L39")[radius recovery] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2533")[7 paths]), `selects` chooses the admissible algebraic root. `j` replaces geometric expressions by the recorded value and two derivatives. Positivity fixes the square root.

#leanfrag(tight:true)[
```lean
theorem found {v : Orbit} {q : ℝ → ℝ} {s : ℝ} (law : ∀ᶠ t in 𝓝 s, Solution v t)
    (same : q =ᶠ[𝓝 s] Q v) (r : v.a s = v.b s) : radius q s = v.a s := by
  have e := law.self_of_nhds
  have ha := e.horizontal
  obtain ⟨pos,xy,b⟩ := round e r
  have j := reads law same
  obtain ⟨d₁,d₂,_⟩ := coefficients xy
  have sel : select (Q v s) (Q₁ v s) (Q₂ v s) = h v s^2 := by
    rw [d₁,d₂]
    exact selects (polynomial pos b)
  have eq : inverseRadius (Q v s) (Q₁ v s) (Q₂ v s) = X v s := by
    rw [inverseRadius,sel,Q,b]
    ring
  rw [radius,j.base,j.one.deriv,j.two.deriv,eq,X,
    sqrt_sq (by positivity : 0 ≤ 1/v.a s),one_div,one_div,inv_inv]
```
]

Order two suffices for the radius. We claim no lower bound here for recovering the radius alone.
]

#pagebreak()

// B.44　Output of the scalar time experiment
#sheet(12.9pt,8pt,14pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.44　Output of the scalar time experiment
]
#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/TemporalMeter.lean#L28")[Full inversion in one experiment] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2542")[14 paths]) requires positive gravitational constant, a round slice, distinct preparations, an open interval, zero cosmological constant and a unit proper clock. `S` denotes the time record inferred from symmetry gain. `s` saves the reference and `t` marks roundness.

#leanfrag(tight:true)[
```lean
    (s t : J) (sep : p ≠ q) (op : IsOpen J) (vac : M.Λ = 0) (clock : ∀ r, M.N r = 1)

include sep op vac clock

theorem timed {G : ℝ} (hg : 0 < G) (x : Ω) (r : (M.orbit x).a t = (M.orbit x).b t) :
    let S := record M p q s x
    let i := M.view.base p q s 0 0
    0 < i ∧
    (∀ u : J, ∀ H c, Axes.S (M.view.instrument p q u) H c +
      Axes.O (M.view.instrument p q u) H c = i) ∧
    infer S t = M.snap t x ∧
    total G (radius S t) S t = (M.totalRead p q s 0 0 G x t).toReal := by
  obtain ⟨f,e⟩ := on_window M p q s x sep op vac clock t
  have a := complete f e r G
  exact ⟨M.view.positive p q s 0 0 sep,M.view.equal p q s 0 0,a.1,
    a.2.trans (M.decodes p q s 0 0 G x sep hg t).2.symm⟩
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/TemporalMeter.lean#L50")[History identification] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2558")[7 paths]) equates snapshots by two inversions, then uses injectivity proved from the field equations. `one_pos` instantiates the gravitational constant at one for a theorem whose snapshot conclusion is used.

#leanfrag(tight:true)[
```lean
theorem identifies (x y : Ω) (rx : (M.orbit x).a t = (M.orbit x).b t)
    (ry : (M.orbit y).a t = (M.orbit y).b t)
    (eq : data (record M p q s x) t = data (record M p q s y) t) : x = y := by
  have a := timed M p q s t sep op vac clock one_pos x rx
  have b := timed M p q s t sep op vac clock one_pos y ry
  exact M.inject t (a.2.2.1.symm.trans ((from_data eq).trans b.2.2.1))
```
]

Derivatives are evaluated at the round event. Neighboring slices need not be round, and roundness imposes no equality of the instantaneous rates.
]

#pagebreak()

// B.45　Testing minimal order on the same solutions
#sheet(12.9pt,8pt,14pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== B.45　Testing minimal order on the same solutions
]
The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/ScalarTwins.lean#L55")[third-order gap] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2567")[7 paths]) compares records at a common proper time origin. `twice` stores data through order two. `comparison` includes a low-order collision, a third-order difference, an arbitrarily large factor and inversion identities on both branches.

#leanfrag(tight:true)[
```lean
def comparison {J : Set ℝ} (M : Ensemble Bool J) (z : J) (G C : ℝ) :=
  ∀ s : J,
    let q := record M left right s
    let T := reported M s G
    twice (q false) = twice (q true) ∧
    Trace.third (q false) z ≠ Trace.third (q true) z ∧
    C*T true z < T false z ∧
    ∀ x, Trace.infer (q x) z = M.snap z x ∧
      Trace.total G (Trace.radius (q x) z) (q x) z = T x z
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/TemporalLimit.lean#L30")[Optimal order] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2576")[18 paths]) depends on the quantifiers. First prescribe a factor, then construct one pair of histories. Any reference time can be used afterwards. The last two lines apply inversion in the same experiment.

#leanfrag(tight:true)[
```lean
theorem optimal {G : ℝ} (hg : 0 < G) (C : ℝ) :
    ∃ (r : ℝ) (J : Set ℝ) (M : Ensemble Bool J) (h : matched M r),
      trial M ⟨0,h.2.1⟩ G r ∧ comparison M ⟨0,h.2.1⟩ G C := by
  let r := |C|+1
  have hp : 0 < r := by unfold r; positivity
  have gt : C < r^2 := by
    unfold r
    nlinarith [sq_nonneg |C|,le_abs_self C,abs_nonneg C]
  obtain ⟨J,M,h,w⟩ := two_histories hp.ne' hg
  let z : J := ⟨0,h.2.1⟩
  refine ⟨r,J,M,h,w,?_⟩
  intro s
  have gap := third_gap h hp.ne' s
  have e := w.2.2 s
  refine ⟨gap.1,gap.2.2,(mul_lt_mul_of_pos_right gt e.1).trans_eq e.2.1.symm,?_⟩
  intro x
  have eq := h.2.2.2.2 x
  simp only [Orbit.snapshot,Prod.mk.injEq] at eq
  exact (Trace.timed M left right s z distinct h.1 h.2.2.1 h.2.2.2.1 hg x
    (eq.1.trans eq.2.1.symm)).2.2
```
]
]

#pagebreak()

// Appendix C　Verification results and reproduction
#sheet(12.35pt,9.3pt,13.6pt,td:true)[
= Appendix C　Verification results and reproduction
== C.1　Replay record
#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder.lean")[Proof revision 12e26e8b98e5] uses Lean 4.24.0 and pinned Mathlib. Independent checks use Python 3.12.16, SymPy 1.14.0 and mpmath 1.3.0 \[19--21\]. The table summarizes the #link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/RESULTS.txt")[run log].

#figure(
  align(center)[#table(
    columns: (1.04fr,2.53fr),
    align: (left,left),
    table.header([Check], [Result],),

    [Build and replay], [647 modules, 13,093 declarations, 9,212 theorem constants],
    [Transitive axioms], [Only `propext`, `Classical.choice`, `Quot.sound`],
    [Proof dependencies], [422 roots, 5,068 paths, 430 dependency separation checks],
    [Paper index], [1,744 entries, 586 numbered equations, 2,846 distinct proof citations],
    [Algebra and numerics], [30 groups, 181 exact scalar residuals, 56 assertions, 21 numerical comparisons],
    [Eight supplements], [Groups / exact residuals per file in order of citation, 11 / 90, 9 / 80, 13 / 86, 32 / 194, 27 / 130, 36 / 341, 15 / 96, 39 / 520],
  )]
  , kind: table
  )

Replay imports only external dependencies. Counts include generated helpers. One theorem identical to an upstream entry was replayed under a fresh name. Local axioms, incomplete proofs and unsafe or partial definitions fail the audit. Dependency exclusions check specified names. Physical hypotheses still need review.

The #link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/REVIEW.txt")[first] and #link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/MOVING.txt")[second] supplements check Appendix D. The #link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PREDICTION.txt")[third] checks prediction, surface mass and the scalar counterexample. The #link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/RATE.txt")[fourth] checks rates, curvature and matter equations. The #link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/SHARP.txt")[fifth] checks the two rates and four visits. The #link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/DIRECTIONAL.txt")[sixth] checks isolation, shear and coupled spacetimes. The #link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/KASNER.txt")[seventh] adds triaxial vacuum and nine integrals. The #link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/INTRINSIC.txt")[eighth] checks nonlinear measurements, stars and dust with 34 high-precision comparisons. #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/Applications.lean")[151 external applications] use the built library. #link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/TESTS.txt")[99 regression tests] include damaged formulas, proof extracts, links and declarations that should fail.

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

The last line prints all paths. For Theorem 180 replace `all` by `Intrinsic.Spherical.Body.Model.whole`. Look for `AUDIT OK` and `Lean: passed.`.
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

Here $G$ denotes a group only in this discussion. Since $P$ is a Hilbert--Schmidt orthogonal projection, $w_G = "Tr" \[ rho thin P \( rho \) \] = "Tr" \[ \( P rho \)^2 \]$. Thus $S = w_G$ and $O = w_0 - w_G$. Subtracting expectations avoids preparing an indefinite residual as a state. See the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L30")[observable], #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L38")[trace identity] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L67")[two protocols].

Closed unitary evolution preserves purity while allowing conversion between components. Order here quantifies deviation from the chosen symmetry. A link to crystallinity or thermodynamic order would require separate evidence. Dividing both terms by their sum makes the normalized sum one and removes the dynamical test.

For example, average identity and phase flip on a qubit. A diagonal pure state gives $\( S \, O \) = \( 1 \, 0 \)$. A balanced pure superposition twirls to the maximally mixed state and gives $\( 1 \/ 2 \, 1 \/ 2 \)$. Both components change at fixed total. Specifying the group is part of the experiment.

#strong[Reconstruction.] For readings $I$ and a target $E$ on a state space, equality of readings implies equality of energies for every pair exactly when some function $F$ on attained readings satisfies $E = F compose I$. Choose one representative at each reading. Equality on each fiber makes its energy independent of that choice. The converse follows by substitution. Distinct levels in Section 10.2 show that purity fails this #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Quantum/Swap.lean#L93")[test]. Physical trajectories may obey additional dynamical constraints.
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

Thus vanishing of the left side is necessary and sufficient for energy to scale with size between the two preparations. Their profiles can differ at small scales. See the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L31")[extended limit] and the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L92")[proportionality test].

If the absolute discrepancy on the left is eventually bounded by $delta$, the energies per unit length differ by at most $C_G delta$. The raw difference tending to zero says little. Curves with different finite energies both tend to zero. The comparison must include relative probe length.

If $D_1 \( lambda s \) = D_0 \( s \)$ for all sufficiently large $s$ with $lambda > 0$, a real report for the reference preparation alone suffices to obtain

$ E_1 = lambda E_0 . $

Evaluate the same limit with a rescaled argument. If the tails also agree at the same physical probe lengths and $0 < E_0 < oo$, then $lambda = 1$. See the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L48")[scaling identity], #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L58")[instrument reading] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L64")[rigidity result].

For a common dimensionless cluster profile, the spatial metric scales by $lambda^2$, the volume element by $lambda^3$ and curvature intensities by $lambda^(- 2)$. In Eqs. (18)--(19) both curves dilate horizontally while each logarithmic integral stays fixed. The energy $E = a \/ \( 16 G \)$ in Appendix A.1 doubles with $a$. This #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L114")[comparison] does not specify the evolution of one expanding object. That requires a calculation with a moving metric.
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

The proof proceeds from #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Separated.lean#L93")[normalization], #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Separated.lean#L129")[connection uniqueness] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Separated.lean#L214")[differentiation] to the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Evolving.lean#L102")[sectional terms] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Separated.lean#L238")[field tensor]. It assumes no time translation symmetry and recomputes the geometry with a moving spatial metric.
]

#pagebreak()

// D.4　Recovering a sphere mass from local responses
#sheet(13.15pt,10.2pt,18.6pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== D.4　Recovering a sphere mass from local responses
]
Write $U = dot(R) = H R$ and $Q = R'$. Use the Misner--Sharp mass in spherical symmetry \[12, 13\] as a reference. Substituting the squared gradient of areal radius gives

$ m = frac(R, 2 G) \( 1 + U^2 - Q^2 \) = frac(R^3, 2 G) \( K_t + H^2 \) . $

This geometric quantity belongs to a specified sphere. Its definition is insensitive to action endpoint terms. The expansion term vanishes on fixed space. In motion, even known intrinsic curvature must be supplemented by the magnitude of angular expansion. See the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L33")[two derivatives] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L50")[mass decomposition].

Use the local responses $w_S \, w_O$ in Eq. (18) before spatial integration. Put $macron(K) = \( K_t + 2 K_r \) \/ 3$. At a fixed positive probe length $s$, inverting $phi.alt \( z \) = z^2 \/ \( 1 + z^2 \)$ gives

$ b_s \( w \) = 1 / s^2 sqrt(frac(w, 1 - w)) \, #h(2em) b_s \( w_S \) = \| macron(K) \| \, quad b_s \( w_O \) = sqrt(2) / 3 \| K_t - K_r \| . $

The last term is the root mean square deviation of the three principal values. Supply the signs $sigma$ and $tau$ of $macron(K)$ and $K_t - K_r$, taking positive signs at zero. Solving the two linear combinations gives

$ K_t = sigma b_s \( w_S \) + sqrt(2) thin tau b_s \( w_O \) . $

Substitution recovers $m$ on this sphere. See the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L31")[inverse response], #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L49")[tangential curvature] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L80")[local recovery theorem]. The two components, signs and motion data provide more information than their spatially integrated sum.

At finite intensity the response is strictly below one. Near saturation the inverse can amplify measurement errors. Section 15.5 bounds discrepancies in the tail of an integrated curve and supplies no noise bound for this local inverse.

#strong[Loss of sign.] In common curvature units consider $\( K_t \, K_r \) = \( 5 \, 2 \)$ or $\( 1 \, 4 \)$. Both have mean $3$ and spread $sqrt(2)$. Each channel agrees at every probe length, yet the tangential curvatures differ. This #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L64")[pointwise counterexample] makes no claim of two global solutions satisfying all of Section 12.
]

#pagebreak()

// D.5　When sphere balance extends to a total
#sheet(13.15pt,10.9pt,20pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== D.5　When sphere balance extends to a total
]
Choose the outward radial frame vector. Put $p = T_11$ and $j = T_01$, so outward energy flux density is $- j$. At fixed comoving $x$ we have $dot(U) = beta R$ and $dot(Q) = \( H - H_parallel \) Q$. Differentiate the geometric mass in D.4, then substitute two Einstein equations to obtain

$ dot(m) = frac(R^2, 2 G) \( - U G_11 + Q G_01 \) = 4 pi R^2 \( - p U + j Q \) . $

For $j = 0$ this gives $d m = - p thin 4 pi R^2 d R$. The factor $4 pi R^2 d R$ is generally different from a change of proper volume on a curved slice. See the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L86")[geometric derivative], #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L99")[flux term] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L109")[pressure work].

#strong[Radial end test.] Specify an end on which the total is defined by the sphere-mass limit as $x arrow.r oo$. At each sufficiently large $x$, assume regularity and the stated equations between the two times, and time integrability of the following integrand. Integration on a finite sphere gives

$ W_x = integral_(t_0)^(t_1) 4 pi R^2 N \( - p U + j Q \) thin d t = m \( t_1 \, x \) - m \( t_0 \, x \) . $

Given a finite initial limit $m \( t_0 \, x \) arrow.r E_0$, for every real $E_1$ we have

$ m \( t_1 \, x \) arrow.r E_1 quad arrow.l.r.double quad W_x arrow.r E_1 - E_0 . $

In particular, conservation is equivalent to $W_x arrow.r 0$. The proof adds and subtracts limits. It never interchanges time differentiation with a limit at infinity. The readings in D.4 satisfy the same #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L88")[equivalence].

Retain the signs of both contributions. A zero limit permits cancellation of pressure work against flux. Even when flux across a comoving surface vanishes, the pressure work must be checked. The fixed spheres of Section 12 satisfy a stronger geometric restriction.

If $R arrow.r oo$ and $m arrow.r E$ is finite, D.4 further requires $K_t = - H^2 + 2 G E \/ R^3 + o \( R^(- 3) \)$. Finiteness implies this asymptotic form. Conservation of the sum alone does not supply the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/SphericalWork.lean#L121")[necessary limit]. A closed three-sphere has no such end.
]

#pagebreak()

// D.6　An exact test for dilation of one system
#sheet(13.15pt,10.2pt,18.6pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== D.6　An exact test for dilation of one system
]
In D.3 take proper time, $N = 1$, $X = Y = a \( t \) > 0$, with a fixed profile $f$ and $f \( x \) arrow.r oo$. Here $x \, f$ are dimensionless and $a$ has units of length. Write $f_x$ for the coordinate derivative. D.4 gives

$ m \( t \, x \) = frac(a f, 2 G) [1 + dot(a)^2 f^2 - f_x^2] . $

#strong[Dilation test.] Subscripts denote evaluation at two times. Assume the initial sphere-mass limit $E_0$ is real. For every real $E_1$ the following #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L58")[equivalence] holds.

$ lim_(x arrow.r oo) m \( t_1 \, x \) = E_1 med arrow.l.r.double med (dot(a)_1^2 = dot(a)_0^2 med and med E_1 = a_1 / a_0 E_0) . $

#strong[Proof.] Subtract the expressions at two times on one finite comoving sphere to obtain the exact difference

$ m \( t_1 \, x \) - a_1 / a_0 m \( t_0 \, x \) = frac(a_1 f^3, 2 G) \( dot(a)_1^2 - dot(a)_0^2 \) . $

If both limits are finite, the parenthesis on the right must vanish. Conversely, when it vanishes, sphere masses are already proportional at every radius and one may take the limit. See the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L47")[finite-sphere identity] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L34")[profile limit].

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

#strong[Step 1. Acceleration.] By D.6, $dot(a)^2$ is constant near the observation time. If $dot(a)_(*) eq.not 0$, differentiation gives $dot.double(a)_(*) = 0$. If $dot(a)_(*) = 0$, the speed vanishes throughout the neighbourhood, again giving $dot.double(a)_(*) = 0$. This includes the static case. See the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L179")[two speed cases].

#strong[Step 2. Radial derivative.] Evaluate all quantities at $t_(*)$. Finiteness gives

$ f_x^2 = 1 + dot(a)^2 f^2 - frac(2 G m, a f) \, #h(2em) frac(2 G m, a f) arrow.r 0 . $

Hence $f_x^2 > 1 \/ 2$ on a tail. Since $f arrow.r oo$, for each point on this tail there is a later point with larger value. The mean value theorem gives $f_x > 0$ somewhere between them. The derivative is continuous and has no zero on the tail, so $f_x > 0$ throughout it. See the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L142")[orientation proof].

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

Here $A \, B$ are local abbreviations. Set $dot.double(a) = 0$ in the tensor of D.3. Its #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L78")[radial] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L214")[tangential] contractions give

$ cal(N)_r = frac(2 A, a^2 f) \, #h(2em) cal(N)_theta = frac(f A + B, a^2 f^2) . $

Since $m = R B \/ \( 2 G \)$ and $B_x = 2 f_x A$, differentiation with two different radius weights gives

$ partial_x \( m \/ R \) = frac(a^2 f f_x, 2 G) cal(N)_r \, #h(2em) partial_x \( m R \) = frac(a^4 f^3 f_x, G) cal(N)_theta . $

Both coefficients are strictly positive on a tail. See the derivatives of the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L95")[ratio] and the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L231")[product].

#strong[Step 4. Limits.] If $cal(N)_r gt.eq 0$, then $m \/ R$ is nondecreasing on a tail. Since $m$ has a finite limit and $R arrow.r oo$, the ratio tends to zero. It must therefore be nonpositive on that tail, giving $E_(*) lt.eq 0$. This proves the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L200")[radial bound].

If $cal(N)_theta gt.eq 0$, then $m R$ is nondecreasing on a tail. Fix a point $x_0$ there. We have

$ m \( x \) gt.eq frac(m \( x_0 \) R \( x_0 \), R \( x \)) arrow.r 0 #h(2em) \( x arrow.r oo \) . $

Thus $E_(*) gt.eq 0$. See the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L251")[tangential bound]. Combine both bounds, then apply D.6 to any time with positive scale and a finite mass limit. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L287")[result across times] is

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

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L27")[first] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L34")[second derivatives] give an exterior with $f \, f_x > 0$ and $f arrow.r oo$. See #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L42")[unbounded growth] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L46")[regularity].

#strong[Determine the mass.] Substitute into D.6 and collect powers of $y$ to obtain

$ m = frac(t, 2 G) \( 1 - y^2 \/ 4 + b y^3 \) \( 6 b + b y^2 \/ 2 - 3 b^2 y^3 \) \, #h(2em) E \( t \) = frac(3 b t, G) . $

Every $b$ gives a finite limit. See the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L51")[finite-sphere identity] and the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L63")[limit].

#strong[Test the two conditions.] Substitution into the contractions in D.7.1 gives

$ cal(N)_r = frac(- 6 b y^2, t^2 f) \, #h(2em) cal(N)_theta = frac(b y \( 3 + 5 y^2 \/ 4 - 6 b y^3 \), t^2 f^2) . $

The parenthesis tends to $3$. On a tail the radial condition is equivalent to $b lt.eq 0$ and the tangential one to $b gt.eq 0$. See the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L72")[contractions], #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L92")[sign tests] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L113")[family theorem].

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

The middle row can be checked pointwise. At $b = 0$ the mass and the Einstein tensor vanish at every regular sphere, with $dot(a) = 1$. See the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L125")[vacuum example].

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

Space is compact without boundary. The change $T = t cosh z$, $Z = t sinh z$ exhibits local flatness in the first two dimensions. Periodic identification in $z$ acts by an isometry. Only the circle expands. See #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L40")[compactness] and the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L50")[local metric identity].

Substituting $N = 1 \, X = t \, Y = b \, f = 1$ in D.3 gives the mixed Einstein tensor $b^(- 2) "diag" \( - 1 \, - 1 \, 0 \, 0 \)$. As in Section 20.2, $epsilon.alt = 1 \/ \( 8 pi G b^2 \)$, longitudinal pressure is $- epsilon.alt$, and transverse pressure and flux vanish. The dominant energy condition holds. Each symmetry sphere has mass $b \/ \( 2 G \)$. A single sphere does not encompass all positions along the circle. See the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DynamicExamples.lean#L49")[metric calculation].

Set $A = 1 \/ \( 3 b^2 \)$ and $B = sqrt(2) \/ \( 3 b^2 \)$. The spatial volume is $V = 8 pi^2 t b^2$. Integration over one period gives

$ D_S \( s \) = V / s^3 phi.alt \( s^2 A \) \, #h(2em) D_O \( s \) = V / s^3 phi.alt \( s^2 B \) . $

For a nonnegative homogeneous intensity $p$ the logarithmic integral equals $kappa V p^(3 \/ 2)$ with $kappa = pi \/ \( 2 sqrt(2) \)$. Thus

$ J_S + J_O = frac(8 pi^2 kappa \( 1 + 2^(3 \/ 4) \), 3 sqrt(3)) t / b . $

At fixed $b$, both kernels are time independent and strictly positive at positive scales. Equal proper lengths contribute equally. The circumference grows in proportion to $t$. Dividing by volume would change the quantity and its mass calibration in Section 15.

Both terms increase strictly at every fixed positive scale, as do their logarithmic integrals. All are finite at finite positive times. See the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L97")[period integral], #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L81")[exact coefficient] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L146")[strict inequalities]. This rules out universal conservation for the proposed curvature definition.
]

#pagebreak()

// D.9　The same slice can support different energy laws
#sheet(12.85pt,9.2pt,17.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== D.9　The same slice can support different energy laws
]
Use conformal time $eta$ in a closed universe. Write $v = d a \/ d eta$, $w = d v \/ d eta$. Set $N = X = Y = a \( eta \)$ and $f \( chi \) = sin chi$. The round three-sphere gives

$ D_S \( s \; a \) = frac(2 pi^2 a^3 s, a^4 + s^4) \, #h(2em) D_O = 0 \, #h(2em) J_S + J_O = pi^3 / sqrt(2) . $

At fixed $s$, the sums for $a = s$ and $a = 2 s$ are $pi^2$ and $16 pi^2 \/ 17$. See the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DynamicExamples.lean#L89")[local projections], #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L25")[log integrals] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L40")[fixed-probe test].

All the field equations of D.3 reduce to the following pair \[23\].

$ 3 \( v^2 + a^2 \) = 8 pi G epsilon.alt a^4 \, #h(2em) v^2 - 2 a w - a^2 = 8 pi G p a^4 . $

Fix maximum radius $L$. Put $E_(upright(m a t)) = 2 pi^2 a^3 epsilon.alt$ and $E_L = 3 pi L \/ \( 4 G \)$. Differentiation and substitution verify the two solutions

$ p = 0 : quad & a = L \( 1 - cos eta \) \/ 2 \, quad E_(upright(m a t)) = E_L \,\ p = epsilon.alt \/ 3 : quad & a = L sin eta \, quad E_(upright(m a t)) = E_L thin L \/ a . $

The densities satisfy $8 pi G epsilon.alt = 3 L \/ a^3$ and $8 pi G epsilon.alt = 3 L^2 \/ a^4$, respectively. Both panels use the same unit of length.

#graphic("figures/size.svg")[Figure 28　Left, probe length on two round slices. Right, matter energy versus physical radius for dust and radiation. Dots mark one half on each horizontal axis.]

Both solutions obey $d E_(upright(m a t)) = - p thin d \( 2 pi^2 a^3 \)$. Pressure work accounts for the difference. See the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/DynamicExamples.lean#L122")[metric equations], #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L70")[dust], #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L90")[radiation] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L116")[work identity].
]

#pagebreak()

// D.10　Equal readings and conservation along a trajectory
#sheet(13.15pt,10.9pt,20pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== D.10　Equal readings and conservation along a trajectory
]
#strong[Degeneracy on closed slices.] Fix a comoving sphere $chi$. D.4 and the first field equation of D.9 give

$ R = a sin chi \, #h(2em) m = frac(R, 2 G) (1 + frac(v^2 sin^2 chi - a^2 cos^2 chi, a^2)) = frac(4 pi, 3) epsilon.alt R^3 . $

Take $eta = pi \/ 2$ for dust and $eta = pi \/ 6$ for radiation. Both solutions are expanding at radius $a = L \/ 2$. Their full spatial curves agree pointwise. Radiation has twice the matter energy and twice the sphere mass at $chi = pi \/ 2$. By D.1 even radius and both curves together fail to determine either quantity across these solutions. See the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L136")[mass formula], #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ExpandingExamples.lean#L24")[metric comparison] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/Friedmann.lean#L177")[reconstruction obstruction].

#strong[One trajectory.] Consider a noncompact spatially flat radiation solution. In fixed length units take $N = X = Y = eta > 0$ and $f \( x \) = x$. D.3 yields

$ 8 pi G epsilon.alt = 3 \/ eta^4 \, quad p = epsilon.alt \/ 3 \, #h(2em) K_t = K_r = 0 \, #h(2em) m \( eta \, x \) = frac(x^3, 2 G eta) . $

At every time and every positive probe length both components and their logarithmic integrals vanish. Yet the sphere mass at any $x > 0$ decreases strictly in time and diverges as $x arrow.r oo$. See the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ExpandingExamples.lean#L70")[field equations] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Gravity/ExpandingExamples.lean#L110")[trajectory counterexample]. A conserved spatial signal guarantees neither a constant sphere mass nor a finite total on the end.

The tests answer different questions. In D.8 a compact space fails conservation of the readings. D.9 compares states and tests uniqueness of reconstruction. Here one noncompact trajectory preserves the readings despite pressure work. This last example does not exhibit a finite global mass that changes in time.

#strong[Conclusion.] Section 15 recovers gravitational energy in static clusters under independent calibration. D.2 tests size proportionality between preparations. D.5--D.7 give mass balance and sign bounds for specified evolving models. Neither the matter integral nor mass on one sphere automatically defines a unique total energy of a closed universe.
]

#pagebreak()

// Appendix E　The shear spectrum and energy in triaxial vacuum
#sheet(13.8pt,13.6pt,20.5pt)[
#metadata("kasner") <kasner>
= Appendix E　The shear spectrum and energy in triaxial vacuum
== E.1　A cubic invariant in the gain experiment
Theorem 90 uses biaxial vacuum dynamics to recover directional information from a time series. How long a record do three unequal rates require? In the closed vacuum family below one signed ruler identifies the history at any instant. Pool the six directions into the ordinary scalar gain and even the entire time axis can lose information.

Start with any real symmetric three-by-three matrix $K$ of dimensionless rates from marked rulers. Put $theta = "tr" K \/ 3$, $sigma = K - theta I_3$ and $V = "tr" sigma^2$. Transform the tensor at the instrument before the common six-axis optimization of Sections 59--60. For any resulting tensor $H$ use a positive reference $i$ saved from an earlier experiment. The readout is

#numberedeq("355")[$ Q \( H \) & = frac(\( "tr" H \)^2 + 2 "tr" \( H^2 \), 15) \,\ S \( H \) & = frac(i, 1 + Q \( H \)) \, #h(2em) O \( H \) = frac(i Q \( H \), 1 + Q \( H \)) . $]

Both gains come from separate risk optimizations. Equation (355) uses the equality of total gains across slices. Send the inputs $K$, $K - I_3$ and $sigma + sigma^2$ through the device. Apply $i \/ S - 1$ in turn to obtain $D_0 \, D_1 \, D_s$.

#statement[#strong[Theorem 92 (three scalar readings).] Under these conditions three symmetry gains determine the principal rates with multiplicities.]

#numberedeq("356")[$ theta & = \( 1 + D_0 - D_1 \) \/ 2 \, #h(2em) V = 15 / 2 \( D_0 - theta^2 \) \,\ det sigma & = \( 15 D_s - 2 V - 2 V^2 \) \/ 12 . $]

The count concerns transmitted gains. Forming the third input requires the whole tensor and saves no raw rulers. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/ThreeGains.lean#L37")[three inversion formulas] use no energy.
]

#pagebreak()

// E.2　What the principal rates can determine
#sheet(14.05pt,14.5pt,22pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.2　What the principal rates can determine
]
#strong[Proof of Theorem 92.] First recover the three quadratic statistics from (355). Translation gives $Q \( K - I_3 \) = Q \( K \) - 2 theta + 1$, and $Q \( K \) = theta^2 + 2 V \/ 15$. For a real traceless symmetric matrix with eigenvalues $a \, b \, - a - b$, expansion gives

#numberedeq("357")[$ "tr" sigma^3 & = 3 det sigma \, quad "tr" sigma^4 = V^2 \/ 2 \,\ 15 Q \( sigma + lambda sigma^2 \) & = 2 V + 12 lambda det sigma + 2 lambda^2 V^2 . $]

Taking $lambda = 1$ proves (356). The sum of pairwise products of the three eigenvalues is $- V \/ 2$. With $w = z - theta$ this yields

#numberedeq("358")[$ det \( z I_3 - K \) = w^3 - 1 / 2 V w - det sigma . $]

The spectral theorem for real symmetric matrices finishes the argument. Lean checks the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Spectrum.lean#L43")[nonlinear response] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/ThreeGains.lean#L57")[determinant identity] directly in six entries, including repeated roots. Squaring here means matrix multiplication. Squaring projected rates separately on each rod generally gives a different experiment.

#statement[#strong[Theorem 93 (orientation).] Orthogonal conjugation preserves all three gains and can change the determinant on a fixed plane.]

#numberedeq("359")[$ K_1 = "diag" \( s \, s \, 0 \) \, #h(2em) K_2 = "diag" \( 0 \, s \, s \) . $]

#strong[Proof.] All three transformations commute with orthogonal conjugation, which preserves the trace and the trace of the square. Exchanging axes one and three relates the matrices. Keep the first two axes as the marked plane. The restricted determinants are $s^2$ and $0$. #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Rotations.lean#L55")[This difference] can enter gravitational calibration directly. We retain the axis labels below.
]

#pagebreak()

// E.3　Three scale factors and the vacuum equations
#sheet(14.05pt,14.5pt,22pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.3　Three scale factors and the vacuum equations
]
Give the three spatial coordinates of the Kasner solution \[44\] period $2 pi$. The quotient is a torus with no spatial boundary. Use a common length and proper-time unit with light speed one. Lengths and times below are numerical values in these units. All three scales equal one at $t = 1$. Take $u > 1$ and put $N = u^2 + u + 1$.

#numberedeq("360")[$ d s^2 & = - d t^2 + a^2 d xi^2 + b^2 d eta^2 + c^2 d zeta^2 \, #h(2em) t > 0 \,\ \( a \, b \, c \) & = \( t^p \, t^q \, t^r \) \, #h(2em) \( p \, q \, r \) = frac(\( u + 1 \, - u \, u \( u + 1 \) \), N) . $]

#statement[#strong[Theorem 94 (closed triaxial vacuum).] The metric (360) solves the vacuum equations with zero cosmological constant and has nonzero curvature everywhere. Volume divided by coordinate volume equals proper time.]

#strong[Proof.] Substitution gives $q < 0 < p < r < 1$ and

#numberedeq("361")[$ p + q + r & = p^2 + q^2 + r^2 = 1 \,\ \( H_1 \, H_2 \, H_3 \) & = \( p \, q \, r \) \/ t \, #h(2em) a b c = t . $]

Let $T = partial_t$ and take $X_j$ along each unit spatial direction. The only nonzero connection terms are $nabla_(X_j) T = H_j X_j$ and $nabla_(X_j) X_j = H_j T$. #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Frame.lean#L33")[Zero torsion] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Frame.lean#L37")[metric compatibility] determine the connection. #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Frame.lean#L62")[Contraction] gives the diagonal Ricci tensor

#numberedeq("362")[$ upright(R i c)_00 & = - sum_j \( dot(H)_j + H_j^2 \) = 0 \, quad upright(R i c)_(j j) = dot(H)_j + H_j sum_k H_k = 0 \,\ chevron.l R \( X_1 \, X_2 \) X_2 \, X_1 chevron.r & = p q \/ t^2 < 0 . $]

Equation (361) cancels all Ricci components. The local calculation descends to the quotient. Lean checks all sixteen entries. A separate calculation starts from the coordinate metric. The geometric interpretation of the quotient is given above.
]

#pagebreak()

// E.4　Why one ruler identifies the history
#sheet(14.4pt,15.75pt,24.55pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.4　Why one ruler identifies the history
]
Use $Omega = \( 1 \, oo \)$ as the history space. Each point represents a complete solution of (360) with the stated ordering, clock origin and units. There are no hidden material degrees of freedom within a label. Observe the signed logarithmic rate $H_2$ at the slice. The ruler is marked along the contracting axis and the device knows $t$.

#statement[#strong[Theorem 95 (from solutions to probability laws).] At any positive time the ruler distribution determines the history law. For any distinct pair of probability preparations the sum of gains is positive and independent of time and instrument setting.]

#strong[Proof.] Eliminate the other two powers using the Kasner constraints. Their sum is $1 - q$ and their product is $q^2 - q$. Thus

#numberedeq("363")[$ q & = t H_2 \, #h(2em) d_q = sqrt(\( 1 - q \) \( 1 + 3 q \)) \,\ p & = \( 1 - q - d_q \) \/ 2 \, #h(2em) r = \( 1 - q + d_q \) \/ 2 \, #h(2em) u = r \/ p . $]

The map $u mapsto q \/ t$ is a #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Snapshots.lean#L35")[continuous] #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Snapshots.lean#L40")[injection] on a standard Borel space. Its inverse on the image is measurable. Each history event can be read as a current ruler event. Write $mu \, nu$ for the preparations and $j_t$ for this map. Then

#numberedeq("364")[$ \( j_t \)_(*) mu = \( j_t \)_(*) nu & med arrow.r.double med mu = nu \,\ mu eq.not nu & med arrow.r.double med S_t \( H \) + O_t \( H \) = i > 0 . $]

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Directional/View.lean#L83")[transfer theorem] of Section 58 gives the second line. The proof uses vacuum constraints, the specified history space and access to the ruler. Removing all external inputs still allows the branching of Section 56.
]

#pagebreak()

// E.5　A full time record and one nonlinear setting
#sheet(13.8pt,13.5pt,19.6pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.5　A full time record and one nonlinear setting
]
Keep the raw rulers at the instrument. The receiver knows the positive reference $i$ for the same pair of preparations and can specify an independent probe length $L > 0$. Put $x = L \/ t$, $P = "diag" \( p \, q \, r \)$ and $K = x P$. The ordinary setting returns both gains. Even with the mean rate disclosed the data reduce to

#numberedeq("365")[$ theta = x \/ 3 \, quad V = 2 x^2 \/ 3 \, quad Q \( K \) = x^2 \/ 5 \, quad S = frac(i, 1 + x^2 \/ 5) . $]

#statement[#strong[Theorem 96 (loss and recovery).] All ordinary histories of gains are independent of $u$. Use $K + lambda K^2$ instead. At any given positive $lambda$ one exact symmetry gain recovers the history.]

#strong[Proof.] Equations (361) and (355) give (365). Put $Pi = p q r$. From $p q + q r + r p = 0$ we get $"tr" P^3 = 1 + 3 Pi$ and $"tr" P^4 = 1 + 4 Pi$. Substitution gives

#numberedeq("366")[$ Q \( K + lambda K^2 \) & = b_lambda + c_lambda Pi \,\ b_lambda & = frac(x^2 \( 1 + lambda x \)^2, 5) \, #h(2em) c_lambda = frac(4 lambda x^3 \( 3 + 2 lambda x \), 15) . $]

#numberedeq("367")[$ Pi & = \( i \/ S_lambda - 1 - b_lambda \) \/ c_lambda = q^3 - q^2 \,\ f & = - q = frac(u, u^2 + u + 1) in \( 0 \, 1 / 3 \) \, #h(2em) - Pi = f^2 \( 1 + f \) \,\ frac(i, 1 + b_lambda) & < S_lambda < frac(i, 1 + b_lambda - 4 / 27 c_lambda) . $]

Here $c_lambda > 0$. The cubic in the first line is strictly increasing on the negative half-line. Insert the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Signals.lean#L57")[unique negative root] into (363). This extra measurement sends one real number given the saved reference. #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Signals.lean#L38")[Coincident ordinary records] also have identical time derivatives wherever defined. The finite-order recovery of Theorem 90 depends on biaxial dynamics.

#strong[Admissibility.] The contraction magnitude decreases continuously from one third to zero, excluding both endpoints. The second cubic increases strictly. By (366) the last denominator expands into positive terms. Reciprocation gives the exact range in (367). The #link("https://github.com/beiyu252/papers/blob/c58b3fad9e7a9bb27244a8212c080a55f4c04610/symmetry-order/verification/Readout.lean")[receiver proof] constructs the unique marked history for each interior reading.
]

#pagebreak()

// E.6　A periodic sweep with regular endpoints
#sheet(14.05pt,14.5pt,22pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.6　A periodic sweep with regular endpoints
]
Register the surfaces before comparing their masses on a closed slice. Use the same angular chart at every time. For $0 lt.eq v lt.eq 2 pi$ sweep the space with tori invariant under translations along the second axis,

#numberedeq("368")[$ h \( v \) & = \( 1 - cos v \) \/ 2 \, #h(2em) zeta = v + h \( v \) sin xi \,\ partial_xi zeta & = h \( v \) cos xi \, quad partial_v zeta = 1 + 1 / 2 sin v sin xi gt.eq 1 / 2 . $]

#statement[#strong[Theorem 97 (coverage and area).] One period covers space once. The initial and final leaves are the same torus of positive area. The following formulas give the area and area radius of each leaf.]

#strong[Proof.] For each $xi$, (368) gives a strictly increasing lift on the real line. The endpoints map to $0$ and $2 pi$. The intermediate value theorem gives #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Foliation.lean#L49")[unique coverage], and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Foliation.lean#L44")[periodicity] permits identification. Put

#numberedeq("369")[$ Y & = \( c \/ a \)^2 \, #h(2em) y = Y h \( v \)^2 \, quad s = \( c \/ a \) h \( v \) cos xi \,\ W \( y \, xi \) & = sqrt(1 + y cos^2 xi) = sqrt(1 + s^2) \, #h(2em) d A = a b W thin d xi thin d eta . $]

Angle brackets denote the uniform coordinate average over a period in $xi$. Define the area radius by equating the area to $4 pi R^2$. Then

#numberedeq("370")[$ F \( y \) & = chevron.l W chevron.r \, quad J \( y \) = chevron.l cos^2 xi \/ W chevron.r \,\ \| Sigma_v \| & = 4 pi^2 a b F \( y \) \, #h(2em) R = sqrt(pi a b F \( y \)) . $]

The diagonal entries of the induced metric are $a^2 W^2 \, b^2$. Arc length along the first direction gives a flat product. The second direction is straight, so only the first diagonal entry of the spatial second fundamental form can be nonzero.
]

#pagebreak()

// E.7　Two calculations of the same mass curve
#sheet(14.05pt,14.5pt,22pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.7　Two calculations of the same mass curve
]
#statement[#strong[Theorem 98 (graph mass).] Let $G > 0$ and impose the tests of Section 38 at the appropriate local scale. The reading on (368) is given by (373), independently of the sign of transverse bending.]

#strong[Proof.] Use the orthonormal tangents $\( X_1 + s X_3 \) \/ W$ and $X_2$. Compute the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Plane.lean#L51")[spacetime sectional curvature] of their plane. The two mixed curvature components vanish, giving

#numberedeq("371")[$ cal(K) = frac(H_2 \( H_1 + s^2 H_3 \), 1 + s^2) = q / t^2 frac(p + r s^2, 1 + s^2) . $]

Now compute the same contribution from local tests. The dimensionless temporal and spatial forms on the tangent plane are

#numberedeq("372")[$ U & = R "diag" (frac(H_1 + s^2 H_3, 1 + s^2) \, H_2) \, #h(2em) Z = R "diag" \( d \, 0 \) \,\ cal(L) \( 0 \, U + Z \, U - Z \) & = frac(R, 2 G) \( det U - det Z \) = frac(R^3, 2 G) cal(K) . $]

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Plane.lean#L64")[calibration theorem] allows $d$ to vary with position. Take the coordinate mean of the local response with area weight $W \/ F$. Using $s^2 = y cos^2 xi$ yields

#numberedeq("373")[$ C & = frac(\( pi a b \)^(3 \/ 2), 2 G t^2) \, #h(2em) y = Y h \( v \)^2 \,\ m \( v \, t \) & = C q sqrt(F \( y \)) [p F \( y \) + \( r - p \) y J \( y \)] . $]

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Meter.lean#L42")[profile identity] holds for all pointwise rules passing the tests. The reference $i$ decodes the directional rates. Gravitational calibration supplies the mass unit. Equation (373) makes no direct identification of dimensionless information with energy.
]

#pagebreak()

// E.8　Variation over a full period
#sheet(13.7pt,13.8pt,21.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.8　Variation over a full period
]
Fix the sweep (368) and use the least additive total of Section 39.2. Introduce two geometric functions with no fitted parameters,

#numberedeq("374")[$ A \( y \) & = F \( y \)^(3 \/ 2) - 1 \, #h(2em) B \( y \) = sqrt(F \( y \)) thin y J \( y \) \,\ Delta \( y \) & = p A \( y \) + \( r - p \) B \( y \) . $]

#statement[#strong[Theorem 99 (positive finite variation).] At every $t > 0$ the specified sweep gives]

#numberedeq("375")[$ E_u \( t \) & = "Var"_(\[ 0 \, 2 pi \]) m \( dot.op \, t \) = 2 C \( - q \) Delta \( Y \)\  & = frac(\( pi a b \)^(3 \/ 2), G) \( - H_2 \) [H_1 A \( Y \) + \( H_3 - H_1 \) B \( Y \)] . $]

#strong[Proof.] The identity $y J = F - chevron.l 1 \/ W chevron.r$ makes $A \, B$ nondecreasing, both zero at the origin. At positive arguments $B > 0$. Mass decreases from $C q p < 0$ to its minimum at $v = pi$ and returns. Each leg contributes $C \( - q \) Delta \( Y \)$. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Shape.lean#L77")[concatenation proof] inserts no zero endpoint.

#graphic("figures/kasner-graphs.svg")[Figure 29　Sections of the tori in the first and third angular coordinates at left. The calibrated mass curves at the unit slice close up at right.]
]

#pagebreak()

// E.9　Two complete sweeps in one spacetime
#sheet(14.3pt,15.1pt,22.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.9　Two complete sweeps in one spacetime
]
Consider parallel tori $zeta = v$. The derivative of the lift with respect to $v$ is one and the derivative with respect to $xi$ is zero. This family also #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/FlatSweep.lean#L22")[covers] each slice, with every leaf regular. Keep the coordinate periods, preparations, rulers, gravitational constant and pointwise calibration tests fixed.

#statement[#strong[Theorem 100 (choice of sweep).] The parallel sweep has zero total at every positive time. The sweep (368) has strictly positive total at every positive time. Requiring equal initial masses for the two sweeps preserves this discrepancy.]

#numberedeq("376")[$ m_parallel \( v \, t \) & = m \( 0 \, t \) = C q p < 0 \,\ "Var"_(\[ 0 \, 2 pi \]) m_parallel \( dot.op \, t \) & = 0 < E_u \( t \) . $]

#strong[Proof.] The first two axes span the parallel tangent plane everywhere and its area radius is $sqrt(pi a b)$. Set $s = d = 0$ in (372). Integration gives #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/FlatSweep.lean#L40")[mass independent of the leaf label]. A constant function has zero variation. Equation (375) gives the strict inequality. Rules passing the tests exist for both #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/FlatSweep.lean#L37")[parallel] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Meter.lean#L28")[corrugated] leaves.

If the class in (85) includes the parallel planes, its infimum is zero by nonnegativity and the zero member. Coverage, continuity and the local experiments alone cannot select a strictly positive universal energy.

A specified sweep does admit a directional forecast. For any positive time $z$, recover $u$ by (367) and evolve the three scales and rates to that time. The resulting #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Recovery.lean#L48")[variation agrees with pointwise experiments]. Decoding needs no initial energy.
]

#pagebreak()

// E.10　A shape estimate without differentiating an integral
#sheet(14.05pt,14.5pt,22pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.10　A shape estimate without differentiating an integral
]
Fix the corrugated sweep (368) for the rest of the analysis. Increasing tilt and decreasing rates enter the same total. Comparing these effects requires control of the growth of $Delta$. We use algebra and order preservation of integration.

For $y \, z gt.eq 0$ abbreviate $W_y = W \( y \, xi \)$. For every real $ell$ use $\( W_y - ell W_z \)^2 gt.eq 0$ to obtain

#numberedeq("377")[$ 2 ell W_y & lt.eq \( ell^2 + 1 \) W_z + \( y - z \) frac(cos^2 xi, W_z) \,\ F \( y \)^2 & lt.eq F \( z \)^2 + \( y - z \) F \( z \) J \( z \) . $]

For the second line, average first and choose $ell = F \( y \) \/ F \( z \)$, using $F \( z \) gt.eq 1$. Put $a_0 = sqrt(F \( y \))$ and $b_0 = sqrt(F \( z \))$. The nonnegative left side of the identity below converts this estimate into one for the mass factor.

#numberedeq("378")[$ \( a_0 - b_0 \)^2 \( 3 a_0^2 + 2 a_0 b_0 + b_0^2 \) & = 3 a_0^4 - 4 b_0 a_0^3 + b_0^4 \,\ 4 b_0 \[ A \( y \) - A \( z \) \] & lt.eq 3 \[ F \( y \)^2 - F \( z \)^2 \] . $]

Write $l \( z \) = 3 sqrt(F \( z \)) J \( z \) \/ 4$. Combining (377) with (378) gives a #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Area.lean#L73")[supporting line]. It follows that for $0 < y lt.eq z$,

#numberedeq("379")[$ A \( y \) - A \( z \) & lt.eq \( y - z \) l \( z \) \,\ frac(A \( z \), z) & lt.eq frac(A \( y \), y) \, #h(2em) frac(B \( z \), z) lt.eq frac(B \( y \), y) \, #h(2em) frac(Delta \( z \), z) lt.eq frac(Delta \( y \), y) . $]

The first line holds for all nonnegative arguments. Exchange them to see that #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Area.lean#L84")[the slope is nonincreasing]. Use $y$ as the point of support and evaluate at zero and $z$ to get the bound for $A$. Finish with $B \( z \) \/ z = 4 l \( z \) \/ 3$ and (374). All comparisons integrate continuous functions over a finite interval.
]

#pagebreak()

// E.11　Strict decay between proper times
#sheet(14.25pt,15.15pt,23.75pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.11　Strict decay between proper times
]
#statement[#strong[Theorem 101 (transport in a moving geometry).] For fixed $u > 1$ and $G > 0$, the total on corrugated tori decreases strictly throughout the positive time axis. Define]

#numberedeq("380")[$ delta & = 2 \( r - p \) \, #h(2em) d = \( 1 + 3 r \) \/ 2 \, #h(2em) beta = \( 1 + 3 p \) \/ 2 \,\ gamma & = d - delta = \( 1 - r + 4 p \) \/ 2 \, #h(2em) C_(*) = pi^(3 \/ 2) \( - q \) \/ G . $]

All these constants are positive. For any $0 < s lt.eq t$,

#numberedeq("381")[$ (s / t)^d lt.eq frac(E_u \( t \), E_u \( s \)) lt.eq (s / t)^gamma . $]

#strong[Proof.] Here $s$ denotes the earlier time. Use $a b = t^(1 - r)$ and $Y = t^delta$ in (375) to obtain

#numberedeq("382")[$ t^d E_u \( t \) & = C_(*) Delta \( t^delta \) \,\ t^gamma E_u \( t \) & = C_(*) frac(Delta \( t^delta \), t^delta) . $]

By (374) and $0 < p < r$, the first right-hand side is nondecreasing. By (379) the second is nonincreasing. #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Bounds.lean#L45")[Combining the inequalities] with positivity from (375) proves (381). For $s < t$ the upper bound is strictly below one. Hence #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Bounds.lean#L57")[strict decrease].

The argument assumes neither a time derivative of the total nor time-translation symmetry. Volume always grows in proportion to $t$, yet the power bounds use different principal directions. Equation (381) supplies no single volume redshift law.
]

#pagebreak()

// E.12　Exact early and late powers
#sheet(14.05pt,14.5pt,22pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.12　Exact early and late powers
]
#statement[#strong[Theorem 102 (endpoint asymptotics).] Under the assumptions of Theorem 101 the leading terms satisfy]

#numberedeq("383")[$ lim_(t arrow.b 0) t^gamma E_u \( t \) & = C_(*) \( 4 r - p \) \/ 8 \,\ lim_(t arrow.r oo) t^beta E_u \( t \) & = 2^(3 \/ 2) \( - q \) r \/ G . $]

#strong[Proof.] First take $y arrow.b 0$. Use $1 lt.eq W lt.eq 1 + y$ and $J \( 0 \) = 1 \/ 2$. With (379) applied at zero and at $y$ as points of support, this gives

#numberedeq("384")[$ 1 lt.eq F \( y \) & lt.eq 1 + y \, #h(2em) frac(1, 2 \( 1 + y \)) lt.eq J \( y \) lt.eq 1 / 2 \,\ l \( y \) lt.eq A \( y \) \/ y & lt.eq l \( 0 \) = 3 / 8 \, #h(2em) B \( y \) \/ y = sqrt(F \( y \)) J \( y \) . $]

The two ratios tend to $3 \/ 8 \, 1 \/ 2$. Substitute into the second line of (382) for the strictly positive #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/FirstPower.lean#L33")[early coefficient].

Now let $z = t^(r - p) arrow.r oo$. Bound $W \( z^2 \, xi \)$ between $z \| cos xi \|$ and the same expression plus one. Use $F \( y \) - 1 lt.eq y J \( y \) lt.eq F \( y \)$ to conclude

#numberedeq("385")[$ frac(F \( z^2 \), z) \, med frac(z^2 J \( z^2 \), z) & arrow.r chevron.l \| cos xi \| chevron.r = 2 \/ pi \,\ frac(A \( z^2 \), z^(3 \/ 2)) \, med frac(B \( z^2 \), z^(3 \/ 2)) & arrow.r \( 2 \/ pi \)^(3 \/ 2) . $]

Since $t^d = t^beta z^(3 \/ 2)$, use the first line of (382) for the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/LastPower.lean#L56")[late coefficient]. Both limits use only positive times. The singular instant at zero lies outside the observation domain.
]

#pagebreak()

// E.13　Reading the time dependence
#sheet(13.7pt,13.8pt,21.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.13　Reading the time dependence
]
Take $u = 2$, with principal powers $\( 3 \/ 7 \, - 2 \/ 7 \, 6 \/ 7 \)$. Equation (380) gives

#numberedeq("386")[$ d = 25 \/ 14 \, #h(2em) gamma = 13 \/ 14 \, #h(2em) beta = 8 \/ 7 \, #h(2em) frac(4 r - p, 8) = 3 / 8 . $]

The endpoint rates of decay differ despite strictly linear growth in volume. Each curve on the right of Figure 30 decreases, but the ordering across histories can reverse. With $G = 1$ the table samples three times.

#figure(
  align(center)[#table(
    columns: (0.72fr,1fr,1.05fr,1fr),
    align: (auto,auto,auto,auto,),
    table.header([$u$], [$E_u \( 0.01 \)$], [$E_u \( 1 \)$], [$E_u \( 100 \)$],),

    [2], [42.775847], [0.51920540], [0.00348872],
    [10], [0.61634419], [0.20511381], [0.01272803],
    [1000], [0.00280635], [0.00233902], [0.00028058],
  )]
  , kind: table
  )

#graphic("figures/kasner-time.svg")[Figure 30　Directional scales at left and the total for the same prescribed sweep on three histories at right. Both axes use base-ten logarithms. Dots mark the common unit slice.]

For each entry integrate (371) against the area element directly. Separately evaluate $F$ and $y J$ by complete elliptic integrals of the first and second kinds and apply (375). The nine relative differences are below $10^(- 34)$. This checks numerical agreement. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Bounds.lean#L57")[proof of Theorem 101] establishes strict decrease.
]

#pagebreak()

// E.14　Identical scalar data for all times
#sheet(14.3pt,15.1pt,22.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.14　Identical scalar data for all times
]
Let $cal(D)_u$ contain the three scales at unit time, the entire volume and mean-rate histories and both ordinary zero-offset gains at every positive time and every independent probe length. The clock and preparations are fixed. The receiver lacks the individual length histories. The probe length encodes no evolving area radius.

#statement[#strong[Theorem 103 (unbounded ratios).] All $cal(D)_u$ coincide, and ratios of the positive corrugated totals at unit time are unbounded.]

#strong[Proof.] The first assertion follows from #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Indistinguishable.lean#L35")[equations (360), (361) and (365)]. Write $A_1 = A \( 1 \)$, $B_1 = B \( 1 \)$, $H = pi^(3 \/ 2) \/ G$ and $C_0 = H \( A_1 + B_1 \) > 0$. On the unit slice,

#numberedeq("387")[$ E_u \( 1 \) & = H frac(u \( u + 1 \), N^2) [A_1 + \( u - 1 \) B_1] \,\ E_2 \( 1 \) & = 6 C_0 \/ 49 . $]

Since $A_1 gt.eq 0$ and $B_1 > 0$, the bracket is smaller than $u \( A_1 + B_1 \)$. Also $u^3 \( u + 1 \) < N^2$, so

#numberedeq("388")[$ 0 < u E_u \( 1 \) < C_0 \, #h(2em) frac(E_2 \( 1 \), E_u \( 1 \)) > frac(6 u, 49) . $]

If an estimate $a$ guaranteed factor $M gt.eq 1$ for every history, identical data would require

#numberedeq("389")[$ E_2 \( 1 \) lt.eq M a \, #h(2em) a lt.eq M E_u \( 1 \) \, #h(2em) E_2 \( 1 \) lt.eq M^2 E_u \( 1 \) . $]

Choose $u > 49 M^2 \/ 6$ to obtain a #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Indistinguishable.lean#L44")[contradiction]. The ruler still identifies each history at the slice. Information is lost when the device transmits the pooled readings.
]

#pagebreak()

// E.15　Precision limits of nonlinear measurements
#sheet(13.7pt,13.8pt,21.5pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.15　Precision limits of nonlinear measurements
]
#statement[#strong[Theorem 104 (finite precision).] The positive reference is exact. Allow absolute error $epsilon > 0$ in each transmitted gain. For every $M gt.eq 1$ two histories have unit totals in a ratio greater than $M^2$, yet both gains at all positive times and all nonnegative $L \, lambda$ fit a single record.]

#strong[Proof.] Write $D = - Pi$. The parametrization and (366) yield

#numberedeq("390")[$ 0 < D = frac(u^2 \( u + 1 \)^2, N^3) < u^(- 2) \, #h(2em) 0 lt.eq c_lambda lt.eq 8 / 3 \( 1 + b_lambda \) . $]

Use $S_(*) = i \/ \( 1 + b_lambda \)$ and $O_(*) = i - S_(*)$ as the comparison record. Put $Q_lambda = b_lambda - c_lambda D gt.eq 0$. Then

#numberedeq("391")[$ 0 lt.eq S_lambda - S_(*) = O_(*) - O_lambda = frac(i c_lambda D, \( 1 + Q_lambda \) \( 1 + b_lambda \)) lt.eq frac(8 i, 3 u^2) . $]

First take $u$ large enough for the bound to fall below tolerance. Then use (388) to choose a still larger parameter giving the required ratio. A comparison record need only be admissible as noisy output. It need not be an exact solution in the sector. Thus #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Precision.lean#L54")[no fixed factor is guaranteed].

#graphic("figures/kasner-precision.svg")[Figure 31　The ratio at left is unbounded. At right the gain gap in (391) is divided by the positive reference. The dashed bound covers all nonnegative settings. The left endpoint is a limit.]
]

#pagebreak()

// E.16　From a determinant to absolute error
#sheet(14.3pt,15.1pt,22.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.16　From a determinant to absolute error
]
Relative error is hard to control near a vanishing total. Absolute error admits a uniform bound. Restrict attention to the corrugated sweep at $t = 1$. Write the total as a linear combination of two nonnegative coordinates,

#numberedeq("392")[$ f & = - q in \( 0 \, 1 \/ 3 \) \, quad D = f^2 \( 1 + f \) \,\ X & = f \( 1 + f \) \, quad Z = f \( r - p \) \,\ X^2 & = D \( 1 + f \) \, #h(2em) Z^2 = D \( 1 - 3 f \) \,\ E_u \( 1 \) & = H \[ A_1 \( X - Z \) \/ 2 + B_1 Z \] . $]

Equation (363) gives the second square identity and $3 f < 1$. Compare two histories with $f gt.eq g$. Primes denote quantities for contraction magnitude $g$. Then $delta_D = D - D' gt.eq 0$ and

#numberedeq("393")[$ delta_D & = \( f - g \) \[ f^2 + \( f + g \) \( 1 + g \) \] \,\ 0 & lt.eq 3 D' \( f - g \) lt.eq delta_D . $]

The second line uses $3 g^2 lt.eq f + g$. Subtracting the squared coordinates in (392) gives $delta_D \( 1 + f \) + D' \( f - g \)$ and $delta_D \( 1 - 3 f \) - 3 D' \( f - g \)$. Nonnegative numbers satisfy $\| x - y \|^2 lt.eq \| x^2 - y^2 \|$. Hence

#numberedeq("394")[$ \| X - X' \| & lt.eq 2 sqrt(delta_D) \, #h(2em) \| Z - Z' \| lt.eq sqrt(delta_D) \,\ \| E_u \( 1 \) - E_v \( 1 \) \| & lt.eq 2 C_0 sqrt(\| D - D' \|) . $]

For the last line substitute back into the total using $A_1 gt.eq 0$ and $B_1 > 0$. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Absolute.lean#L24")[resulting constant] is independent of the two history parameters. They need no compact prior interval.
]

#pagebreak()

// E.17　A bound using one fixed setting
#sheet(14.4pt,15.75pt,24.55pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.17　A bound using one fixed setting
]
#statement[#strong[Theorem 105 (one-setting upper bound).] Given the positive reference $i$, $G > 0$ and absolute tolerance $epsilon gt.eq 0$, observe the symmetry gain at $t = L = lambda = 1$. There is an estimator using only this one possibly noisy value such that]

#numberedeq("395")[$ \| hat(E) - E_u \( 1 \) \| lt.eq 2 C_0 sqrt(5 epsilon \/ i) #h(2em) \( u > 1 \) . $]

#strong[Proof.] Denote the exact gain at this setting by $S_u$ and its denominator by $b_u$. Equation (366) and nonnegativity of the quadratic statistic give

#numberedeq("396")[$ S_u & = i \/ b_u \, quad b_u = 9 \/ 5 - 4 D \/ 3 \, quad 1 lt.eq b_u lt.eq 9 \/ 5 \,\ i \| D - D' \| & = 3 / 4 b_u b_v \| S_u - S_v \| lt.eq 243 / 100 \| S_u - S_v \| . $]

Given a reported value $z$, choose any label satisfying $\| S_v - z \| lt.eq epsilon$ and return $E_v \( 1 \)$. Use any output for an empty set. The exact symmetry gains of the true and selected histories differ by at most $2 epsilon$. Consequently

#numberedeq("397")[$ i \| D - D' \| lt.eq 243 / 50 epsilon lt.eq 5 epsilon . $]

Equation (394) gives the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/WorstCase.lean#L37")[uniform bound]. The selector computes the model total for a compatible candidate without observing the true energy. Lean uses classical choice for existence. For numerical evaluation, intersect the reading interval with the allowed exact range, take a point in the intersection and solve (367) for its unique negative root.

#strong[A concrete selector.] Intersect the closed error interval with the open range in (367). If they meet, take the midpoint of the infimum and supremum of the intersection. Neither excluded endpoint can be the sole common point. The midpoint is feasible even at zero tolerance. Bisection on the cubic in the second line of (367) retains the root and halves the bracket width at each step. See the #link("https://github.com/beiyu252/papers/blob/c58b3fad9e7a9bb27244a8212c080a55f4c04610/symmetry-order/verification/readout.py")[receiver] and Section E.29.
]

#pagebreak()

// E.18　An error floor for every estimator
#sheet(14.3pt,15.1pt,22.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.18　An error floor for every estimator
]
#statement[#strong[Theorem 106 (sharp worst-case rate).] In the error model of Theorem 104 take $0 < 4 epsilon lt.eq 3 i$. Even a deterministic estimator given both gains at every allowed setting has a true history and compatible record on which]

#numberedeq("398")[$ \| hat(E) - E_u \( 1 \) \| > frac(H B_1, 72) sqrt(frac(epsilon, 3 i)) . $]

#strong[Proof.] For $u gt.eq 2$ use $N lt.eq 3 u^2$, $u - 1 gt.eq u \/ 2$ and (387) to get

#numberedeq("399")[$ frac(H B_1, 18) lt.eq u E_u \( 1 \) < C_0 . $]

Choose $u = sqrt(3 i \/ epsilon) gt.eq 2$ and then $v > max { u \, 2 C_0 \/ E_u \( 1 \) }$. Equation (391) gives error at most $8 epsilon \/ 9$ simultaneously for both histories, so the comparison record is compatible with both. Yet

#numberedeq("400")[$ E_u \( 1 \) - E_v \( 1 \) > frac(E_u \( 1 \), 2) gt.eq frac(H B_1, 36) sqrt(frac(epsilon, 3 i)) . $]

A single input receives one output. At least one error reaches half this separation, proving the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/WorstCase.lean#L47")[lower bound]. With Theorem 105 this gives the sharp worst-case absolute rate $sqrt(epsilon)$. The constants are not optimized. Errors may be arbitrarily correlated between settings. There is no independent random noise or averaging assumption.

The worst case allows the nonnegative settings of Section E.5 and the common known data. Sending raw rulers, disclosing surface areas or adding physical observations changes the estimation problem.
]

#pagebreak()

// E.19　From six entries to three numbers
#sheet(14pt,13.2pt,20pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.19　From six entries to three numbers
]
The following pages excerpt Lean sources. Links give full declarations and selected dependency paths. Start with the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/ThreeGains.lean#L57")[characteristic polynomial] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2596")[9 paths]). Here `i` is the history reference and `Input` contains three symmetry gains.

#excerpt(fs:9.12pt)[
```lean
def report (K : Six ℝ) : Input :=
  (S P K 0,S P (shifted K) 0,S P (bend 1 (shear K)) 0)

def mean (i : ℝ) (a : Input) := (1+squared i a.1 - squared i a.2.1)/2
def normSq (i : ℝ) (a : Input) := 15/2*(squared i a.1 - mean i a ^ 2)
def cubic (i : ℝ) (a : Input) := (15*squared i a.2.2 - 2*normSq i a - 2*normSq i a^2)/12
def recover (i : ℝ) (a : Input) := poly (mean i a) (normSq i a) (cubic i a)
```
]

#excerpt(fs:9.12pt)[
```lean
theorem characteristic (K : Six ℝ) (z : ℝ) :
    recover i (report P K) z = (z • (1 : Mat) - mat K).det := by
  obtain ⟨a,b,c⟩ := read_three P hi law K
  rw [recover,a,b,c,polynomial]
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Rotations.lean#L47")[Orthogonal invariance] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2607")[4 paths]) uses multiplication and transpose. Here is the statement of the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Rotations.lean#L55")[marked-plane example] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2613")[5 paths]).

#excerpt(fs:9.12pt)[
```lean
theorem orientation (s : ℝ) :
    report P (xFirst s) = report P (zFirst s) ∧
    sectional (xFirst s) = s^2 ∧ sectional (zFirst s) = 0 := by
```
]

Holding the plane fixed is part of the experiment. Rotating it with the tensor would change the comparison.

#strong[Checking seven gains.] Take a positive reference and seven positive readings. Recover six signed projections by (250). Their mean square equals the squared distance inferred at zero offset exactly when one compatible tensor exists. For sufficiency use (244), then differences to reconstruct all six other distances. The separate proofs `seven_test` and `calibrated_hopf` connect this check to the calibration in (286).
]

#pagebreak()

// E.20　Field equations and observation of histories
#sheet(14pt,13.2pt,20pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.20　Field equations and observation of histories
]
The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Metric.lean#L45")[vacuum equations] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2620")[4 paths]) and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Metric.lean#L63")[nonzero curvature] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2626")[3 paths]) are separate checks. The first excerpt contracts three independent rates and derivatives.

#excerpt(fs:9.6pt)[
```lean
theorem contract (A B C u v w : ℝ) :
    tensor A B C u v w =
      diag (-(u+v+w+A^2+B^2+C^2)) (u+(A+B+C)*A) (v+(A+B+C)*B) (w+(A+B+C)*C) := by
  funext i j
  cases i <;> cases j <;> simp [tensor,diag,R,diff,sum,gamma,bracket] <;> ring
```
]

The contracting rate fixes the label first. #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Snapshots.lean#L57")[Transfer between slices] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2631")[10 paths]) then treats any distinct pair of probability preparations.

#excerpt(fs:9.6pt)[
```lean
theorem detects (t : Time) : Function.Injective (ruler t) := by
  intro u v h
  have e : (powers u).q = (powers v).q := (div_left_inj' t.property.ne').mp h
  apply separate
  apply Powers.det_injective
  rw [Powers.value,Powers.value,e]
```
]

#excerpt(fs:9.6pt)[
```lean
theorem transfer (s t : Time) (h : p ≠ q) :
    (∀ μ ν : Measure Sector, μ.map (ruler t) = ν.map (ruler t) → μ = ν) ∧
    0 < saved p q s ∧ (apparatus.instrument p q t).I = saved p q s ∧
    ∀ K c, Axes.S (apparatus.instrument p q t) K c +
      Axes.O (apparatus.instrument p q t) K c = saved p q s := by
  have eq := apparatus.equal p q s 0 0 t
  exact ⟨apparatus.determines t,apparatus.positive p q s 0 0 h,
    (Axes.formula _ 0 0).2.2.symm.trans (eq 0 0),eq⟩
```
]

The last universal quantifier ranges over all tensors and offsets. No sweep total enters this step.
]

#pagebreak()

// E.21　Changing one input
#sheet(14pt,13.2pt,20pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.21　Changing one input
]
The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Moments.lean#L58")[moment formula] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2643")[7 paths]) multiplies the determinant by one explicit coefficient. At the ordinary setting it vanishes.

#excerpt(fs:10pt)[
```lean
def baseTerm (l x : ℝ) := x^2*(1+l*x)^2/5
def response (l x : ℝ) := 4*l*x^3*(3+2*l*x)/15

theorem moment (l x : ℝ) :
    square (read (P.probe l x)) = baseTerm l x + response l x * P.det := by
  rw [probe,cost3,P.first,P.second,baseTerm,response]
  ring
```
]

Function equality in the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Indistinguishable.lean#L35")[coincident data] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2652")[7 paths]) covers all positive times.

#excerpt(fs:10pt)[
```lean
theorem blind (h : p ≠ q) (u v : Sector) :
    signal p q 0 u = signal p q 0 v := by
  funext t R
  rw [(record p q t t h 0 u R).1,(record p q t t h 0 v R).1]
  simp [response]
```
]

With a positive setting and saved reference, #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Signals.lean#L57")[uniqueness] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2661")[8 paths]) ranges over the entire marked family.

#excerpt(fs:10pt)[
```lean
theorem single (s t : Time) (h : p ≠ q) {l R : ℝ} (hl : 0 < l) (hr : 0 < R)
    (u : Sector) :
    ∃! v : Sector, (powers v).det =
      invariant l (R/(t:ℝ)) (saved p q s) (signal p q l u t R).1 := by
  rw [decoded p q s t h hl hr]
  exact ⟨u,rfl,fun _ hv => separate (Powers.det_injective hv)⟩
```
]

Here `l` denotes the nonlinear coefficient and `R` the independent probe length.

#strong[Starting with a reported value.] In `admissible` and `from_reading` the raw symmetry gain lies in a prescribed interval. A unique history, exact decoding and calibrated forecasts at all positive times follow. Take both earlier gains equal to 1/4 and set the measurement time, probe length, nonlinear coefficient and gravitational constant to one. The value 1715/5694 gives parameter 2. The proof `forecast_example` identifies the forecast at time 3.
]

#pagebreak()

// E.22　Surface geometry and local experiments
#sheet(14pt,13.2pt,20pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.22　Surface geometry and local experiments
]
#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Foliation.lean#L49")[Unique coverage] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2684")[3 paths]) is checked on a lift over one closed interval. The first fragment gives periodicity and the coverage statement.

#excerpt(fs:9.4pt)[
```lean
theorem periodic (x v : ℝ) :
    lift x (v+2*π) = lift x v+2*π ∧ lift (x+2*π) v = lift x v := by
  simp [lift,h]
  ring

theorem covers (x : ℝ) :
    ∀ z ∈ Icc 0 (2*π), ∃! v, v ∈ Icc 0 (2*π) ∧ lift x v = z := by
```
]

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Plane.lean#L32")[area element] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2689")[3 paths]) follows from the metric of a graph.

#excerpt(fs:9.4pt)[
```lean
theorem metric {a : ℝ} (ha : 0 < a) (c v x : ℝ) :
    a^2 + (c * Graph.slope x v)^2 = (a*W (levelAt a c v) x)^2 := by
  rw [mul_pow a,Leaf.square (ynn a c v),← tilt_sq,tilt]
  field_simp
```
]

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Plane.lean#L51")[spacetime section] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2694")[1 paths]) uses frame curvature. #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Plane.lean#L64")[Independent calibration] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2697")[4 paths]) recovers the same quantity from local tests.

#excerpt(fs:9.4pt)[
```lean
def evaluate (P : Powers) (t R s d : ℝ) (L : Rule) :=
  let A := R • form (H P t s) (rate P.q t) 0
  let B := R • form d 0 0
  L 0 (A+B) (A-B)

theorem calibrated {G R : ℝ} {L : Rule} (h : Tests G R L) (P : Powers) (t s d : ℝ) :
    evaluate P t R s d L = R^3/(2*G) * curv P t s := by
  rw [evaluate,h.resolve,determinant,determinant,curv]
  ring
```
]

The tangent frame is orthonormal. Matrix `B` has zero determinant.
]

#pagebreak()

// E.23　Area averages and variation
#sheet(14pt,13.2pt,20pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.23　Area averages and variation
]
The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Meter.lean#L42")[mass profile] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2703")[7 paths]) retains the area weight. The rule may vary from point to point if it passes the independent tests.

#excerpt(fs:9.12pt)[
```lean
def measured (P : Powers) (t a b c : ℝ) (d : ℝ → ℝ → ℝ) (L : ℝ → ℝ → Rule) (v : ℝ) :=
  let y := levelAt a c v
  avg (fun x => W y x * evaluate P t (radius a b y) (tilt a c v x) (d v x) (L v x)) / F y

def Tested (G a b c : ℝ) (L : ℝ → ℝ → Rule) : Prop :=
  ∀ v x, Tests G (radius a b (levelAt a c v)) (L v x)
```
]

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Shape.lean#L77")[full variation] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2712")[11 paths]) starts from the three actual endpoint values, splitting before addition.

#excerpt(fs:9.12pt)[
```lean
theorem variation (hc : 0 < C) (hy : 0 ≤ y) :
    total (profile P C y) (Icc 0 (2*π)) = ENNReal.ofReal (2*C*(-P.q)*change P y) := by
  have h : π ≤ 2*π := by linarith only [pi_pos]
  obtain ⟨h₁,h₂,h₃⟩ := endpoint P C y
```
]

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Meter.lean#L58")[total reading] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2725")[6 paths]) includes strict positivity of a real expression. The type `ENNReal` permits infinite totals in general.

#excerpt(fs:9.12pt)[
```lean
theorem reading (ht : 0 < t) (hg : 0 < G) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (test : Tested G a b c L) :
    total (measured P t a b c d L) (Icc 0 (2*π)) = ENNReal.ofReal (law P G t a b c) ∧
    0 < law P G t a b c := by
  have h : 0 < unitFactor G t a b := by unfold unitFactor; positivity
  have e : 0 < amp a c := by unfold amp; positivity
  rw [entire P d t test]
  exact ⟨variation P h e.le,mul_pos (mul_pos (mul_pos two_pos h)
    (neg_pos.mpr P.neg)) (gain_pos P e)⟩
```
]
]

#pagebreak()

// E.24　A comparison of sweeps
#sheet(14pt,13.2pt,20pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.24　A comparison of sweeps
]
Fix the parallel tori in the same solution. Each spatial second fundamental form vanishes, and the area radius is independent of the leaf label.

#excerpt(fs:9.95pt)[
```lean
def mass (L : ℝ → ℝ → Rule) (v : ℝ) :=
  Leaf.avg (fun x => Surface.evaluate P t (rad P t) 0 0 (L v x))

def tested (G : ℝ) (L : ℝ → ℝ → Rule) := ∀ v x, Tests G (rad P t) (L v x)
```
]

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/FlatSweep.lean#L57")[comparison theorem] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2868")[8 paths]) addresses both initial mass and total variation. The first equality identifies every parallel mass with the start of the corrugated sweep. The second clause gives the strict inequality.

#excerpt(fs:9.95pt)[
```lean
theorem distinct {G : ℝ} (hg : 0 < G) (ht : 0 < t) (d : ℝ → ℝ → ℝ)
    {L F : ℝ → ℝ → Rule} (a : P.check G t L) (b : tested P t G F) :
    mass P t F = (fun _ => P.sweep t d L 0) ∧
    total (mass P t F) (Icc 0 (2*π)) < total (P.sweep t d L) (Icc 0 (2*π)) := by
  obtain ⟨e,h⟩ := P.measurement hg ht d a
  constructor
  · funext v
    rw [profile P t b,Powers.sweep,entire P d t a,(endpoint P _ _).1]
  · rw [zero P t b,e]
    exact ENNReal.ofReal_pos.mpr h
```
]

Both families of calibration rules use the same gravitational constant. Leaves of different areas require different radius inputs. Existence follows from the constructions for #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/FlatSweep.lean#L37")[parallel leaves] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Meter.lean#L28")[general graph leaves].
]

#pagebreak()

// E.25　Monotonicity after normalization
#sheet(14pt,13.2pt,20pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.25　Monotonicity after normalization
]
The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Area.lean#L73")[supporting inequality] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2733")[6 paths]) first multiplies by a positive factor and then uses (377).

#excerpt(fs:9.8pt)[
```lean
theorem tangent (hy : 0 ≤ y) (hz : 0 ≤ z) :
    A y-A z ≤ (y-z)*slope z := by
  apply le_of_mul_le_mul_left _ (show 0 < 4*√(F z) from
    mul_pos (by norm_num) (sqrt_pos_of_pos (fpos hz)))
  apply (power hy hz).trans
  rw [slope]
  have e := support hy hz
```
]

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Bounds.lean#L45")[two-time comparison] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2741")[10 paths]) fixes the same positive gravitational constant. The earlier time is positive.

#excerpt(fs:9.8pt)[
```lean
theorem bound :
    (s/t)^P.exponent ≤ P.energy G t/P.energy G s ∧
    P.energy G t/P.energy G s ≤ (s/t)^P.decay := by
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Bounds.lean#L57")[Strict decrease] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2753")[6 paths]) needs the upper comparison, positivity and a strictly positive exponent.

#excerpt(fs:9.8pt)[
```lean
theorem decreasing : StrictAntiOn (P.energy G) (Ioi 0) := by
  intro a ha b hb hab
  have e := P.upper hg ha hab.le
  have v := mul_lt_mul_of_pos_left
    (Real.rpow_lt_rpow (le_of_lt ha) hab P.decay_pos) (P.positive_energy hg hb)
  exact lt_of_mul_lt_mul_right (v.trans_le e) (Real.rpow_pos_of_pos ha _).le
```
]

The first two fragments are excerpts. The last gives the full local proof.
]

#pagebreak()

// E.26　Two different limiting normalizations
#sheet(14pt,13.2pt,20pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.26　Two different limiting normalizations
]
The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/FirstPower.lean#L33")[early limit] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2761")[8 paths]) approaches zero from the right. First take a limit of the area ratio, then substitute the squared tilt amplitude.

#excerpt(fs:9.6pt)[
```lean
theorem early_limit (G : ℝ) :
    Tendsto (fun t : ℝ => P.energy G t * t^P.decay) (𝓝[>] 0)
      (𝓝 (P.factor G*((4*P.r-P.p)/8))) := by
  apply ((P.near.comp P.small_angle).const_mul (P.factor G)).congr'
  filter_upwards [self_mem_nhdsWithin] with x hx
  dsimp only [Function.comp_def]
  rw [← mul_div_assoc,← P.times G hx,mul_div_cancel_right₀ _ (P.tilt_pos hx).ne']
```
]

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/LastPower.lean#L56")[late limit] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2771")[7 paths]) holds along the whole positive time axis at infinity, beyond any particular sampling sequence.

#excerpt(fs:9.6pt)[
```lean
theorem late_limit (G : ℝ) :
    Tendsto (fun t : ℝ => P.energy G t * t^P.finalExponent) atTop
      (𝓝 ((√2)^3/G * (-P.q) * P.r)) := by
  rw [← P.coefficient]
  apply ((P.far.comp P.aspect_limit).const_mul (P.factor G)).congr'
  filter_upwards [eventually_gt_atTop (0:ℝ)] with t ht
  have h := P.aspect_pos ht
  obtain ⟨hy,hf⟩ := P.law_factor ht
  dsimp only [Function.comp_def]
  rw [hy,← mul_div_assoc,← P.formula _ ht,hf,← mul_assoc,
    mul_div_cancel_right₀ _ (mul_pos (sqrt_pos_of_pos h) h).ne']
```
]

The term `factor` includes the calibration constant. Nonvanishing of the limits uses a positive gravitational constant.
]

#pagebreak()

// E.27　Equal records and arbitrary estimators
#sheet(14pt,13.2pt,20pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.27　Equal records and arbitrary estimators
]
In the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Indistinguishable.lean#L55")[all-times example] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2780")[10 paths]), `data` combines the unit-slice scales with three functions of time.

#excerpt(fs:10pt)[
```lean
def data (u : Sector) : Observations :=
  ((powers u).sizes 1, volume (powers u), expansion (powers u), signal p q 0 u)

theorem coincide (h : p ≠ q) (u v : Sector) : data p q u = data p q v := by
  have a (P : Powers) : volume P = fun t : Time => (t:ℝ) := by
    funext t
    exact P.volume t.property
  have b (P : Powers) : expansion P = fun (t : Time) R => R/(t:ℝ)/3 := by
    funext t R
    exact (P.ordinary _).1
  rw [data,data,Powers.unit,Powers.unit,a,a,b,b,blind p q h u v]
```
]

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Indistinguishable.lean#L44")[factor obstruction] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2792")[7 paths]) allows arbitrary real-valued functions, even discontinuous ones.

#excerpt(fs:10pt)[
```lean
theorem no_factor (h : p ≠ q) {G M : ℝ} (hg : 0 < G) (hm : 0 < M)
    (f : Observations → ℝ) :
    ∃ u : Sector, (powers u).energy G 1 > M * f (data p q u) ∨
      f (data p q u) > M * (powers u).energy G 1 := by
  obtain ⟨u,he⟩ := unbounded hg (M^2)
  by_contra! hv
  have hi := (hv ref).1
  have lo := (hv u).2
  rw [coincide p q h ref u] at hi
  linarith only [he,hi,mul_le_mul_of_nonneg_left lo hm.le]
```
]

Transmitting the directional length histories separately would break the equality.
]

#pagebreak()

// E.28　One noisy record for all settings
#sheet(14pt,13.2pt,20pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.28　One noisy record for all settings
]
The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Uniform.lean#L50")[uniform bound] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2801")[5 paths]) is stated for nonnegative settings with no upper cutoff on the probe length.

#excerpt(fs:10pt)[
```lean
theorem uniform {l x i : ℝ} (hl : 0 ≤ l) (hx : 0 ≤ x) (hi : 0 < i) :
    let d := baseTerm l x + response l x * (powers u).det
    0 ≤ i/(1+d) - (baseline i l x).1 ∧
    (i/(1+d) - (baseline i l x).1) * (u:ℝ)^2 ≤ 8*i/3 := by
```
]

Here `fits` checks both gains with a reference from the same earlier experiment.

#excerpt(fs:10pt)[
```lean
def fits (ε : ℝ) (u : Sector) : Prop :=
  ∀ t : Time, ∀ l ≥ 0, ∀ R ≥ 0,
    let a := signal p q l u t R
    let b := baseline (saved p q s) l (R/(t:ℝ))
    |a.1-b.1| < ε ∧ |a.2-b.2| < ε
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Precision.lean#L54")[Indistinguishability] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2808")[8 paths]) includes a disjunction that holds for every proposed estimate.

#excerpt(fs:10pt)[
```lean
theorem indistinguishable {ε G M : ℝ} (he : 0 < ε) (hg : 0 < G) (hm : 0 < M) :
    ∃ u v : Sector, fits p q s ε u ∧ fits p q s ε v ∧
      M^2*(powers v).energy G 1 < (powers u).energy G 1 ∧
      ∀ a : ℝ, (powers u).energy G 1 > M*a ∨ a > M*(powers v).energy G 1 := by
```
]

A limiting output serves as the record. Both true parameters in the example lie strictly inside the open sector.
]

#pagebreak()

// E.29　From controlled coordinates to an estimator
#sheet(14pt,13.2pt,20pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.29　From controlled coordinates to an estimator
]
The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Modulus.lean#L79")[two-coordinate bounds] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2818")[6 paths]) first control the squares and use nonnegativity. Here is the statement.

#excerpt(fs:9.4pt)[
```lean
theorem controls :
    |X P-X Q| ≤ 2 * √|D P-D Q| ∧ |Z P-Z Q| ≤ √|D P-D Q| := by
```
]

The selector reads one entry. For a given tolerance it picks any compatible parameter.

#excerpt(fs:9.4pt)[
```lean
def chooseAt (ε G z : ℝ) : ℝ :=
  open Classical in
  if e : ∃ v, |sample p q v-z| ≤ ε then (powers e.choose).energy G 1 else 0

def estimate (ε G : ℝ) (Y : Readings) := chooseAt p q ε G (Y ⟨1,by norm_num⟩ 1 1).1
```
]

The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/WorstCase.lean#L37")[absolute error bound] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2826")[9 paths]) uses the true parameter to prove that the feasible set is nonempty. That parameter is absent from the selector inputs.

#excerpt(fs:9.4pt)[
```lean
theorem upper {G ε : ℝ} (hg : 0 < G) (u : Sector) (Y : Readings)
    (ok : consistent p q ε u Y) :
    |(powers u).energy G 1-estimate p q ε G Y| ≤ 2*common G*√(5*ε/saved p q s) := by
  let z := (Y ⟨1,by norm_num⟩ 1 1).1
  have hu : |sample p q u-z| ≤ ε := (ok ⟨1,by norm_num⟩ 1 one_pos.le 1 one_pos.le).1
  have ex : ∃ v, |sample p q v-z| ≤ ε := ⟨u,hu⟩
  change |(powers u).energy G 1-chooseAt p q ε G z| ≤ _
  rw [chooseAt,dif_pos ex]
  exact diameter p q s h hg u _ z hu ex.choose_spec
```
]

#strong[Noisy input.] The theorem `midpoint_guarantee` proves (395) for the explicit midpoint in E.17. The theorem `bisection` encloses the real root. The program rejects intervals touching only an excluded endpoint. It then evaluates square roots, powers and integrals numerically. Equation (395) excludes these implementation errors.
]

#pagebreak()

// E.30　A single record gives a universal lower bound
#sheet(14pt,13.2pt,20pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.30　A single record gives a universal lower bound
]
The predicate `consistent` tests all times, every nonnegative setting and both gains. The error bound can be attained.

#excerpt(fs:9.6pt)[
```lean
def consistent (ε : ℝ) (u : Sector) (Y : Readings) : Prop :=
  ∀ t : Time, ∀ l ≥ 0, ∀ R ≥ 0,
    let a := signal p q l u t R
    let b := Y t l R
    |a.1-b.1| ≤ ε ∧ |a.2-b.2| ≤ ε
```
]

In the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/WorstCase.lean#L47")[worst-case lower bound] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2837")[7 paths]), the estimator `a` receives the entire record. Giving it the same record twice yields the contradiction.

#excerpt(fs:9.6pt)[
```lean
theorem unavoidable {G ε : ℝ} (hg : 0 < G) (he : 0 < ε)
    (small : 4*ε ≤ 3*saved p q s) (a : Readings → ℝ) :
    ∃ u Y, consistent p q ε u Y ∧
      floorFactor G / 4 * √(ε/(3*saved p q s)) < |(powers u).energy G 1-a Y| := by
  obtain ⟨u,v,hu,hv,gap⟩ := separation p q s h he hg small
  let Y : Readings := fun t l R => baseline (saved p q s) l (R/(t:ℝ))
  have swap (z : Sector) (e : fits p q s ε z) : consistent p q ε z Y := by
    intro t l hl R hr
    exact ⟨(e t l hl R hr).1.le,(e t l hl R hr).2.le⟩
  by_contra! bad
  have a₁ := (abs_le.mp (bad u Y (swap u hu))).2
  have a₂ := (abs_le.mp (bad v Y (swap v hv))).1
  linarith only [gap,a₁,a₂]
```
]

The lemma `separation` supplies strictly separated totals. The last step uses the impossibility of one real number approximating two sufficiently distant values.
]

#pagebreak()

// E.31　From a time slice to a calibrated total
#sheet(14pt,13.2pt,20pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== E.31　From a time slice to a calibrated total
]
The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Recovery.lean#L48")[calibrated forecast] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2671")[11 paths]) identifies the candidate total with measured variation. Here is the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Kasner/Conclusion.lean#L26")[combined theorem] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2846")[20 paths]) for any distinct pair of probability preparations and positive proper times.

#excerpt(fs:9.12pt)[
```lean
theorem full (s t : Time) (h : p ≠ q) {l R G : ℝ} (hl : 0 < l) (hr : 0 < R) (hg : 0 < G)
    (u : Sector) :
    let P := powers u
    let i := saved p q s
    let a := (signal p q l u t R).1
    (∀ z : Time, P.ric z = 0 ∧ (∀ μ ν : Measure Sector,
      μ.map (ruler z) = ν.map (ruler z) → μ = ν) ∧
      ∀ K c, Axes.S (apparatus.instrument p q z) K c +
        Axes.O (apparatus.instrument p q z) K c = i) ∧
    0 < i ∧ recover t l R i a = some u ∧
    (∀ z : Time, ∀ d L, P.check G z L →
      (predict t l R i a G z).map ENNReal.ofReal =
        some (total (P.sweep z d L) (Icc 0 (2*π)))) ∧
    StrictAntiOn (P.energy G) (Ioi 0) ∧
    Tendsto (fun z : ℝ => P.energy G z * z^P.decay) (𝓝[>] 0)
      (𝓝 (P.factor G*((4*P.r-P.p)/8))) ∧
    Tendsto (fun z : ℝ => P.energy G z * z^P.finalExponent) atTop
      (𝓝 ((√2)^3/G * (-P.q) * P.r)) :=
  ⟨fun z => ⟨(powers u).vacuum z.property,(transfer p q s z h).1,
    (transfer p q s z h).2.2.2⟩,(transfer p q s s h).2.1,
    exact_reading p q s t h hl hr u,
    fun z d _ test => calibrated_forecast p q s t h hl hr u hg z.property d test,
    (powers u).decreasing hg,(powers u).early_limit G,(powers u).late_limit G⟩
```
]

The vacuum equations here are frame components. Section E.22 checks coverage and local curvature separately.

#strong[Separate receiver check.] After building the library, run the command below in `verification`. The #link("https://github.com/beiyu252/papers/blob/c58b3fad9e7a9bb27244a8212c080a55f4c04610/symmetry-order/verification/READOUT.txt")[additional record] covers axiom checks for 20 Lean proofs outside the library and 10 program tests. These are separate from Appendix C. Tests include a static Hopf example and all nine values on p. 265.

```sh
python check_readout.py --lean
```
]

#pagebreak()

// Appendix F　Nonlinear gains and gravitational totals
#sheet(13.9pt,12.3pt,18.5pt)[
#metadata("intrinsic") <intrinsic>
= Appendix F　Nonlinear gains and gravitational totals
== F.1　How many totals can one space carry?
In Appendix E two families of surfaces each cover the same vacuum torus once. The ratio of the mass variations has no upper bound. Each sweep changes the very surfaces being measured. We now fix what is measured at a spatial point before the observer chooses a route. We also test the resulting total against independent standards of gravitational mass.

#strong[Findings.] Dependence on the sweep can be removed on a specified slice. Even positive local instruments can share an isotropic standard and disagree elsewhere. In a closed round universe no nonnegative additive assignment matches spherical mass on all small balls and hemispheres. We compute the exact error of the best approximation.

#strong[Two independent tests.] Can observations on a single slice distinguish preparations of entire histories? What energy does one calibration assign to different geometries? The questions meet at the receiver.

#numberedeq("401")[$ i = S_r + O_r > 0 \, #h(2em) d_t = i / S_t - 1 . $]

If the gain sum changes, (401) folds reference drift into the geometric signal. If the energy standard changes daily, a constant sum cannot secure a constant reading even for fixed geometry. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Complete.lean#L53")[combined theorem] lists the conditions for each step. Throughout this appendix static means that the same spatial markings keep their lengths in every direction.

#strong[Reading guide.] For identification of histories start with F.5--17. Volume surveys and calibration are in F.18--27, directional scales in F.28--38 and quantum instruments in F.39--52. Sections F.53--79 compare standards on stars and closed universes. F.80--93 give the full argument with matter and gravity and an exact solution. F.94--95 summarize falsifiability. The Lean guide begins at F.96.

#strong[Two spheres.] For two exterior readings at once (F.87), plot radius to the sixth power divided by symmetry gain against that power. The inverse slope gives the current sum. Intercept over slope gives a known multiple of squared mass.

#link("https://github.com/beiyu252/papers/blob/7bf1b9c0110cd7db63874beb9c35cfc4a0834020/symmetry-order/verification/TWO-SPHERE.en.md")[Derivation and bounds] · #link("https://github.com/beiyu252/papers/blob/7bf1b9c0110cd7db63874beb9c35cfc4a0834020/symmetry-order/verification/two-sphere.html")[Offline plot] · #link("https://github.com/beiyu252/papers/blob/7bf1b9c0110cd7db63874beb9c35cfc4a0834020/symmetry-order/verification/two_sphere.py")[Receiver] · #link("https://github.com/beiyu252/papers/blob/7bf1b9c0110cd7db63874beb9c35cfc4a0834020/symmetry-order/verification/TwoSphere.lean")[Lean proofs] · #link("https://github.com/beiyu252/papers/blob/7bf1b9c0110cd7db63874beb9c35cfc4a0834020/symmetry-order/verification/TWO-SPHERE.txt")[Run log]
]

#pagebreak()

// F.2　From directional lengths to sectional curvature
#sheet(11.82pt,8.51pt,11.77pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.2　From directional lengths to sectional curvature
]
Set the speed of light to one and use numerical readings in a fixed length unit. Rates, curvatures and energy densities have units of inverse length, inverse length squared and $1 \/ \( G L_0^2 \)$, respectively, where $L_0$ denotes the length unit. Transport the markings normally to remove coordinate drift. With positive lapse $N$, select the six unit axes (242) in the spatial metric $h$ at the instant of measurement. Freeze each marked vector at that instant for the derivative.

#numberedeq("402")[$ H = frac(1, 2 N) partial_t h \, #h(2em) d_j^top H d_j = 1 / N partial_t log ell_(d_j) \, quad ell_d^2 = h \( d \, d \) . $]

Let $C$ be the intrinsic three-dimensional curvature operator, indexed by plane normals using spatial duality. The sectional curvature of the plane with unit normal $n$ is $n^top C n$. It requires length data across a spatial neighbourhood. Six rods at one point supply the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Rulers.lean#L52")[whole rate tensor]. They alone cannot give $C$.

#numberedeq("403")[$ B & = C + "cof" H \, #h(2em) n = x times y \,\ n^top B n & = n^top C n + H \( x \, x \) H \( y \, y \) - H \( x \, y \)^2 . $]

Expanding the determinant gives the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Sectional.lean#L22")[second identity]. For orthonormal $x \, y$ the Gauss equation identifies it with spacetime sectional curvature in the spatial plane, with round spheres positive. Both terms #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Sectional.lean#L82")[transform by the same conjugation]. Their relative orientation survives.

== F.3　Using nonlinearity in two separate experiments
Distinguish two equally likely preparations $p \, q$ with a self-adjoint predictor $A$. Write $L \( A \) = \( p \( A \) - q \( A \) \) \/ 2$ and $Q \( A \) = \( p \( A^2 \) + q \( A^2 \) \) \/ 2$ for signal and cost. The full benchmark $I = 1 / 2 sup_A \( 2 L \( A \) - Q \( A \) \)$ measures the distinguishability of this pair in units of the loss without prediction.

#numberedeq("404")[$ x_j = 3 d_j^top \( "cof" H \) d_j \, #h(2em) D_c = 1 / 6 sum_j \( x_j - c_j \)^2 . $]

Use the shared template and residual experiments (55), drawing the direction uniformly after choosing the predictors. Multiply the control by $x_j - c_j$. Define symmetry information $S$ as the optimal gain on a common template and order information $O$ as the least residual optimal gain after template fitting. They have the same loss unit.

#statement[#strong[Theorem 107 (Nonlinear decomposition).] For any real symmetric $H$ and six offsets $c$, including zero control cost, the gains satisfy]

#numberedeq("405")[$ S = frac(I, 1 + D_c) \, #h(2em) O = frac(D_c I, 1 + D_c) \, #h(2em) S + O = I . $]

#strong[Proof.] The averaged control cost is $D_c Q \( A \)$. Substitute $3 "cof" H$ in (248) to obtain the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Nonlinear.lean#L32")[claim]. Symmetry refers to exchange of the signal and rescaled control. Order depends on the chosen comparison. The single-trial split says nothing about equality of $I$ at different times.
]

#pagebreak()

// F.4　Two shifts resolve sign and rank ambiguities
#sheet(11.56pt,8.1pt,11.03pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.4　Two shifts resolve sign and rank ambiguities
]
#statement[#strong[Theorem 108 (Recovery of directional rates).] Replace $H$ by $H + a I_3$ before taking cofactors. For any one $a$, two distinct tensors can give identical gains of both kinds for every subsequent offset. With $a = 0 \, 1$ and a known positive reference, seven symmetry readings per shift suffice to recover all labelled entries.]

#numberedeq("406")[$ "cof" \( H + a I_3 \) = "cof" H + a #scale(x: 120%, y: 120%)[\(] \( "tr" H \) I_3 - H #scale(x: 120%, y: 120%)[\)] + a^2 I_3 . $]

#strong[Proof.] #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Shift.lean#L22")[Expand] each minor. A single group is invariant under $H mapsto - H - 2 a I_3$. Any nonzero off-diagonal entry yields #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Shift.lean#L48")[distinct inputs]. Without a shift every minor of a rank-one rate vanishes as well.

For each group take $c$ equal to zero and to each coordinate vector in turn. Decode squared distances with (401). Recover all six responses from $6 \( D_0 - D_(e_j) \) = 2 x_j - 1$. Apply (244) and divide by three to get the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Shift.lean#L66")[cofactor matrix]. Subtraction gives

#numberedeq("407")[$ D & = "cof" \( H + I_3 \) - "cof" H - I_3 \,\ H & = 1 / 2 \( "tr" D \) I_3 - D . $]

This #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Shift.lean#L73")[recovery] needs neither an energy standard nor invertibility. The instrument shifts the raw data internally.

== F.5　Isolation and perturbations at one time
A space without boundary rules out injection through a boundary. How fast nearby internal states separate is a further question. Take the full phase variable $x$ in a real normed space with a physically fixed normalization. Both the constraint set $D_t$ and the law may depend explicitly on the clock.

#numberedeq("408")[$ dot(x) & = F \( t \, x \) + p \( t \) \, quad x \( t \) in D_t \, #h(2em) ell_n = 2^(- n) \,\ norm(a - b) & < ell_n med arrow.r.double med norm(F \( t \, a \) - F \( t \, b \)) lt.eq w_n ell_n \, quad a \, b in D_t . $]

Isolation sets $p = 0$. We propose a separate response condition. On each compact time interval use a common positive nondecreasing sequence $w_n$ satisfying (408) and the following test. The index $n$ describes the resolution of the same phase variable. Finer tests may allow larger slopes. Each comparison involves instantaneous inputs and outputs.

#numberedeq("409")[$ Delta_n = frac(1, 4 w_n) \, #h(2em) sum_(n gt.eq 0) Delta_n = oo . $]

#statement[#strong[Theorem 109 (Identification in both time directions).] Under these conditions two isolated solutions agreeing at one time agree throughout the common interval. Equal prescribed inputs suffice as well. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Tubular.lean#L28")[response test] need only hold at admissible phase points.]

Constant $w_n$ covers uniformly Lipschitz laws. One may also take $w_n = n + 1$. This is a discrete version of Osgood\'s uniqueness principle \[47\]. Any resolution can falsify a proposed bound. A finite run of successes cannot certify the infinite condition.
]

#pagebreak()

// F.6　From an error interval to an entire history
#sheet(12.4pt,9.45pt,13.4pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.6　From an error interval to an entire history
]
#strong[Proof of Theorem 109.] The inputs cancel in the difference $z$ of two solutions. Suppose its norm at $s$ is at most $ell_(n + 2)$. Until the first contact with $ell_(n + 1)$ the derivative bound at level $n$ applies. The vector mean value inequality gives

#numberedeq("410")[$ ell_(n + 1) - ell_(n + 2) lt.eq \| t - s \| thin w_n ell_n quad arrow.r.double quad \| t - s \| gt.eq Delta_n . $]

The first-contact argument includes the endpoint of equality. Applying it from fine to coarse gives a #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Transit.lean#L80")[finite-resolution guarantee] for every $m gt.eq 0$.

#numberedeq("411")[$ norm(z \( s \)) lt.eq ell_(n + m + 1) \, quad \| t - s \| lt.eq sum_(k = n)^(n + m - 1) Delta_k quad arrow.r.double quad norm(z \( t \)) lt.eq ell_(n + 1) . $]

For zero initial error, fix $n$ and choose $m$ sufficiently large. Then let $n$ tend to infinity. #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Transit.lean#L93")[Separation is impossible at any finite time]. The proof uses only the absolute time difference.

#strong[From trajectories to preparations.] Identify histories when all phase values agree, removing pure gauge labels first. The slice map is injective. For a standard Borel history space and a measurable slice map into a countably separated space, the inverse on the image is measurable. Equal slice laws therefore imply #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Instant.lean#L70")[equal history laws]. A comparison of two instants along one trajectory alone would miss this statistical assertion.

== F.7　How sharp is the divergence test?
#statement[#strong[Theorem 110 (Exact threshold for continuous scalar laws).] Suppose also that $w_n ell_n$ is nonincreasing. Every continuous real scalar law passing (408) has uniqueness from one point at zero input if and only if (409) holds. The test covers all real inputs on the whole time axis and permits explicit clock dependence.]

#strong[Proof.] Sufficiency follows from Theorem 109. For a convergent series, construct a solution departing from zero with disjoint pulses. Set

#numberedeq("412")[$ v_n = min { w_n \/ 2 \, \( 3 \/ 2 \)^n } \, #h(2em) T_n = 2 sum_(j gt.eq n) 1 \/ v_j . $]

On $\[ T_(n + 1) \, T_n \]$ use normalized time $u$ to set $P_n = 3 u^2 - 2 u^3$, extending by zero before and one after. Write $\[ z \]_0^1$ for clipping to the unit interval.

#numberedeq("413")[$ x \( t \) = sum_n ell_n P_n \( t \) \, #h(2em) F \( t \, y \) = sum_n ell_n P'_n \( t \) \[ y \/ ell_(n + 1) \]_0^1 . $]

The derivative terms are bounded by $\( 3 \/ 4 \)^n$, permitting termwise differentiation. During pulse $j$ the finer pulses already give $x gt.eq ell_(j + 1)$. Thus $x$ and zero both solve the law. At resolution $n$ if $j gt.eq n$ use the amplitude bound $w_j ell_j \/ 2$ and the slope bound $w_j$ otherwise. Both imply (408). The solutions agree in the past and differ by at least one at $T_0$, #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Sharp.lean#L76")[proving necessity].
]

#pagebreak()

// F.8　How one slice generates noncommuting fields
#sheet(11.59pt,8.14pt,11.1pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.8　How one slice generates noncommuting fields
]
Take a unital $C^(*)$ algebra $cal(A)$ of history observables. The accessible slice algebra enters through a unital star homomorphism $j_s$. Bounded real-linear maps $u_i$ read fields in the history algebra. Each slice can approximate its current fields. The fields at all times jointly generate the history algebra. Thus

#numberedeq("414")[$ u_i \( x_s \) in U_s = overline("ran" j_s) \, #h(2em) overline("alg"_(bb(R))^(*)) { u_i \( x_t \) : i \, t } = cal(A) . $]

For every closed unital real star subalgebra $U$ and substituted input $y$, if its fields lie in $U$ then so do the fields of the internal force. Sums, products, adjoints and norm limits with real coefficients meet this test. Require (408) on all substituted inputs.

#statement[#strong[Theorem 111 (Identification of quantum histories).] With (409) and zero external input, $U_s = cal(A)$. Every slice identifies all history states and preserves the gain sum of each pair.]

#strong[Proof.] Set $W = limits(∩)_i u_i^(- 1) \( U_s \)$, a closed real subspace. If the distance from $x$ to it is less than $ell_n$, choose a point in it meeting the same strict bound. The internal force test and (408) give

#numberedeq("415")[$ lr(norm(frac(d, d t) \( x_t + W \))) lt.eq w_n ell_n . $]

By (411) the quotient trajectory stays zero. All fields at every time lie in $U_s$. Now (414) gives #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Instant.lean#L119")[density]. Continuity and Theorem 35 yield #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Instant.lean#L138")[conservation].

== F.9　One matter theory on a space without boundary
Theorem 110 involved no gravity. We now test the Einstein equations on a spatially flat three-torus. Use $8 pi G = 1$ and proper time $t$ with metric $- d t^2 + a \( t \)^2 sum_i d x_i^2$, all three spatial coordinates periodic. The sole matter is a homogeneous canonical scalar. Define a fixed potential using an auxiliary function \[30\], with dimensionless logarithm arguments.

#numberedeq("416")[$ L_n \( x \) & = x \( - log \| x \| \)^n quad \( x eq.not 0 \) \, #h(2em) L_n \( 0 \) = 0 \,\ f \( x \) & = - 6 - 1 / 8 x \( 2 L_2 \( x \) + 2 L_1 \( x \) + x \) \,\ V \( x \) & = 3 f \( x \)^2 - 1 / 2 L_2 \( x \)^2 . $]

#statement[#strong[Theorem 112 (Regularity and the dominant energy condition).] On the entire real line $V$ is continuously differentiable and $V gt.eq f^2$. For every field value and velocity,]

#numberedeq("417")[$ \| P \| = lr(|y^2 \/ 2 - V \( x \)|) lt.eq y^2 \/ 2 + V \( x \) = rho . $]

#strong[Proof.] $L_n$ is continuous at zero, and $\( x L_n \)' = 2 L_n - n L_(n - 1)$ for positive integer orders, even at zero. Thus $f' = - L_2 \/ 2$ and $V' = - 3 f L_2 - L_4 + 2 L_3$ is continuous. For $r = \| x \| lt.eq 1$ we have $r log^2 r lt.eq 2$ by continuous extension. For $r gt.eq 1$ use $log r lt.eq r - 1$ and $2 log^2 r - 2 log r + 1 gt.eq log^2 r$, splitting at four to get $\| L_2 \| lt.eq - 2 f$. Substitution gives the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Potential.lean#L84")[potential bound] and (417).
]

#pagebreak()

// F.10　Smooth solutions with a common past
#sheet(11.55pt,8.05pt,10.97pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.10　Smooth solutions with a common past
]
#statement[#strong[Theorem 113 (Nonunique continuation in a closed Einstein--scalar system).] For any $b gt.eq 0$ the following formulas give smooth solutions of the same field equations at every finite proper time. Different values of $b$ can share an entire past. The parameter labels solutions and never enters the law.]

#numberedeq("418")[$ phi.alt_b \( t \) & = cases(delim: "{", 0 & t lt.eq b \,, exp \[ - 1 \/ \( t - b \) \] & t > b \,)\ h_b & = f \( phi.alt_b \) \, #h(2em) a_b \( t \) = exp #h(-1em) (integral_0^t h_b \( s \) thin d s) . $]

#strong[Proof.] After release $L_n \( phi.alt_b \) = phi.alt_b \/ \( t - b \)^n$. All these functions #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/FlatGate.lean#L24")[extend smoothly by zero] at release. The rate and scale are therefore smooth too. Suppress the subscript. Direct differentiation yields $y = dot(phi.alt) = L_2 \( phi.alt \)$ and $dot(y) = L_4 \( phi.alt \) - 2 L_3 \( phi.alt \)$. Hence

#numberedeq("419")[$ 3 h^2 & = y^2 \/ 2 + V \( phi.alt \) \, quad dot(h) = - y^2 \/ 2 \,\ dot(a) & = h a \, #h(2em) dot(y) = - 3 h y - V' \( phi.alt \) . $]

These are the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Release.lean#L79")[flat homogeneous reduced equations]. Homogeneity gives the momentum constraint. The force $V'$ fails to be Lipschitz near zero since the leading term of $V' \( x \) \/ x$ is $- log^4 \| x \|$. Smoothness of the solutions does not cure this property of the force. Geodesic completeness is not claimed. There is no conflict with Cauchy uniqueness for regular matter \[27\].

== F.11　Even all past derivatives can miss a branch
Let $cal(R)_b \( s \)$ contain at all times through $s$ all derivatives of $a_b \, h_b \, phi.alt_b \, dot(phi.alt)_b$, including order zero. Compare $0 lt.eq b < c$. At $t lt.eq b$ both solutions have $a = e^(- 6 t)$ and vanishing field and velocity. Derivatives agree on the open past and extend to the endpoint by continuity.

#numberedeq("420")[$ cal(R)_b \( b \) = cal(R)_c \( b \) \, quad h_b \( c \) < h_c \( c \) = - 6 \, quad 3 h_b \( c \)^2 > 108 . $]

#statement[#strong[Theorem 114 (Faithful discrimination versus universal conservation).] Suppose the sum of two information scores on such records vanishes for identical records and is positive for distinct ones. It cannot be constant for this pair of isolated histories. For point preparations in (405) every nonlinear setting gives]

#numberedeq("421")[$ \( S + O \)_b = 0 \, #h(2em) \( S + O \)_c = 1 / 2 . $]

#strong[Proof.] At $c$ the earlier branch has positive field, giving (420) by (416). Thus #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/BlindPast.lean#L46")[any faithful sum changes]. Two different points can be separated perfectly with signs, yielding (421). Both branches obey (417) and the constraint. By contraposition of Theorem 109, even on admissible data (408) #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Phase.lean#L39")[cannot coexist with (409)].

This rules out a universal inference from accessible records alone. Adding a future branch label to the present state changes the physical input.
]

#pagebreak()

// F.12　Testing quantum isolation at the output ports
#sheet(12.4pt,9.45pt,13.4pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.12　Testing quantum isolation at the output ports
]
For general quantum channels statistical identification and preservation of optimal gains are different requirements. We give a second criterion, necessary and sufficient in its model, without a differential equation. It uses outgoing intensities and interference. Its physical premise is a complete model of the joint output \[9,45,46,48\].

Let $E \, Z$ be complex Hilbert spaces. An isometry $V : E arrow.r Z$ gives the joint evolution and $sigma$ represents bounded system operators on $Z$ by a unital star homomorphism. Let contractions $pi_j : Z arrow.r E$ jointly separate vectors and satisfy

#numberedeq("422")[$ pi_j sigma \( Y \) = Y pi_j \, quad K_j = pi_j V \, #h(2em) Phi \( Y \) = V^(*) sigma \( Y \) V . $]

A tensor product with an environment gives the usual example, taking components along an environmental orthonormal basis. The index set may be uncountable. For every unit input $u$ test whether each number below is independent of the input. Use distinct ports in the two-arm test.

#numberedeq("423")[$ norm(K_i u)^2 \, #h(2em) 1 / 2 norm(K_i u + xi K_j u)^2 \, quad xi in { 1 \, upright(i) } . $]

The test asks if the outgoing ports carry any record of the input. It is stronger than absence of mean matter flux. It concerns histories only when the inputs are complete history preparations. Applied to a subsystem it concerns that subsystem alone.

== F.13　An exact output criterion
#statement[#strong[Theorem 115 (No outgoing record and conservation).] In model (422), test (423) is equivalent to preservation of the full input benchmark by the gain sum for $p compose Phi \, q compose Phi$ for every input pair and setting. Testing orthogonal pure pairs suffices. On passing the test, output expectations also determine all self-adjoint input expectations.]

#strong[First step.] Take the inner product linear in its second argument. Subtract half the sum of the single intensities. Interference gives the real part and the negative imaginary part of the cross term. Thus (423) is equivalent to the left side below. Complex polarization gives the right side.

#numberedeq("424")[$ chevron.l K_i u \, K_j u chevron.r = c_(i j) quad \( norm(u) = 1 \) quad arrow.l.r.double quad K_i^(*) K_j = c_(i j) 1 . $]

This is the error-correction condition \[45\] with the whole input as the code. We prove both implications for the actual quadratic loss. We first construct a #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/CompleteSpan.lean#L32")[common predictor] for arbitrary index sets. For finitely many arms a construction inside an abstract algebra is also possible.

For $w = \( w_i \)$ with finite support put $M_X w = sum_i K_i X w_i$. Moving operators across the inner product term by term using (424) gives

#numberedeq("425")[$ chevron.l M_X w \, M_Y v chevron.r = chevron.l M_1 w \, M_(X^(*) Y) v chevron.r . $]
]

#pagebreak()

// F.14　One output predictor restores both moments
#sheet(12.4pt,9.45pt,13.4pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.14　One output predictor restores both moments
]
Choose $D^(*) D = norm(X)^2 1 - X^(*) X$. Applying (425) twice gives a #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/SpanBound.lean#L83")[norm bound] independent of the chosen representation.

#numberedeq("426")[$ norm(M_X w)^2 + norm(M_D w)^2 = norm(X)^2 norm(M_1 w)^2 . $]

For self-adjoint $X$ the map $M_1 w mapsto M_X w$ is well defined, bounded and symmetric by (425). Its image stays in the original span. Extend continuously to the closure and by zero on the orthogonal complement, obtaining a self-adjoint $Y$. Evaluating on single terms and using joint separation gives

#numberedeq("427")[$ Y K_i = K_i X \, quad sigma \( Y \) V = V X \, quad Phi \( Y \) = X \, quad Phi \( Y^2 \) = X^2 . $]

Thus the output reproduces every input quadratic risk and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Resolved.lean#L37")[identifies the history state]. Conversely, any output observable $T$ and its input version $Phi \( T \)$ have the same signal. The cost cannot be smaller at the output. Indeed, put $R = sigma \( T \) V - V Phi \( T \)$ to get

#numberedeq("428")[$ Phi \( T^(*) T \) - Phi \( T \)^(*) Phi \( T \) = R^(*) R . $]

Taking the two suprema proves #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Resolved.lean#L44")[exact preservation]. No maximizing predictor or density matrix representation of all states is required.

== F.15　How leakage reduces optimal gain
#strong[Converse of Theorem 115.] Orthogonal unit vectors $u \, v$ are perfectly distinguished by the reflection $2 u u^(*) - 1$, so the input has $I = 1 \/ 2$. For any self-adjoint output $T$ put $x = K_i u$ and $y = K_j v$. Self-adjointness gives

#numberedeq("429")[$ 2 chevron.l x \, y chevron.r = chevron.l \( 1 - T \) x \, y chevron.r + chevron.l x \, \( 1 + T \) y chevron.r . $]

Both vectors have norm at most one. Cauchy\'s inequality bounds the sum of squared residuals below by $2 \| chevron.l x \, y chevron.r \|^2$. Each squared residual is at most its joint output loss since each component is a contraction. Taking the supremum with normalization (405) gives

#numberedeq("430")[$ I_(upright(o u t)) \( u \, v \) lt.eq 1 / 2 (1 - \| chevron.l K_i u \, K_j v chevron.r \|^2) . $]

If all orthogonal pairs retain full score, every cross term vanishes. Fix a unit $u$. For $w perp u$ apply the same result to the orthogonal pair $u + w \, w - norm(w)^2 u$. Expanding and cancelling the cross terms yields

#numberedeq("431")[$ chevron.l K_i w \, K_j w chevron.r = norm(w)^2 chevron.l K_i u \, K_j u chevron.r . $]

Decomposing any input along $u$ and its orthogonal complement gives (424), proving the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Resolved.lean#L79")[equivalence]. For example, an overlap of magnitude at least $1 \/ 2$ limits the score to $3 \/ 8$.
]

#pagebreak()

// F.16　Finite environments and abstract algebras
#sheet(12.26pt,9.22pt,12.99pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.16　Finite environments and abstract algebras
]
#statement[#strong[Theorem 116 (An algebraic construction for finitely many arms).] In any unital complex $C^(*)$ algebra take finitely many $K_i$ satisfying the right side of (424) and $sum K_i^(*) K_i = 1$. Then $Phi \( Y \) = sum K_i^(*) Y K_i$ preserves identification of history states and the gain sum for all pairs. No prior Hilbert space representation is needed.]

#strong[Proof.] Omit zero arms. Choose $v = K_i$ with $v^(*) v = c 1$ and $c > 0$. Put

#numberedeq("432")[$ P = v v^(*) \/ c \, quad Q = 1 - P \, quad \( Q K_j \)^(*) Q K_k = \( c_(j k) - c_(j i) c_(i k) \/ c \) 1 . $]

There is one fewer arm. By induction a self-adjoint $Z$ intertwines each remaining $Q K_j$. Direct multiplication gives

#numberedeq("433")[$ Y = v X v^(*) \/ c + Q Z Q \, #h(2em) Y K_j = K_j X . $]

Normalization gives (427). For any $T$ the second-moment defect equals $sum_j \( T K_j - K_j Phi \( T \) \)^(*) \( T K_j - K_j Phi \( T \) \)$, giving #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/RecoverCP.lean#L45")[both bounds] as before. Several output arms can coexist with perfect discrimination. The cross terms matter.

For finite arms on the full operator algebra, the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Environment.lean#L55")[orthogonal test] is equivalent to (423). A failed test provides an orthogonal input pair for which (430) certifies a strict loss.

== F.17　Why can identifiable states lose gain?
#statement[#strong[Theorem 117 (Statistical inversion with strict loss).] Let $X$ be the bit-flip matrix of a qubit. Flip with probability one quarter and leave the qubit unchanged otherwise. The output state determines the input state uniquely, yet the sum for the two basis preparations drops from $1 \/ 2$ to $1 \/ 8$.]

#numberedeq("434")[$ p' \( Y \) = frac(3 p \( Y \) + p \( X Y X \), 4) \, #h(2em) p \( Y \) = frac(3 p' \( Y \) - p' \( X Y X \), 2) . $]

#strong[Proof.] Use $X^2 = 1$ to verify the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Flip.lean#L33")[inverse]. It has a negative coefficient and need only reconstruct states on the image. The two basis states interchange. Hence $Q$ stays fixed and $L$ halves. Thus

#numberedeq("435")[$ 2 L' \( Y \) - Q' \( Y \) = 1 / 4 #scale(x: 120%, y: 120%)[\(] 2 L \( 2 Y \) - Q \( 2 Y \) #scale(x: 120%, y: 120%)[\)] . $]

Rescaling is bijective, so the optimum falls to one quarter. At the ports take $K_0 = sqrt(3) thin 1 \/ 2$ and $K_1 = X \/ 2$. Individual probabilities stay at $3 \/ 4 \, 1 \/ 4$, whereas in-phase interference gives

#numberedeq("436")[$ 1 / 2 norm(K_0 u + K_1 u)^2 = 1 / 2 + sqrt(3) / 4 chevron.l u \, X u chevron.r . $]

The two flip eigenstates give different intensities, failing (423). Single-port counts alone would misclassify isolation. This also explains why the homomorphism in Theorem 111 matters.
]

#pagebreak()

// F.18　A gravitational comparison at a fixed point
#sheet(11.56pt,8.1pt,11.03pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.18　A gravitational comparison at a fixed point
]
Return to classical geometry. Fix a slice and its normal. Use all plane data at each point as in (403). Run two six-arm measurements with opposite biases $a = plus.minus kappa$, where $kappa gt.eq 0$.

#numberedeq("437")[$ c_j \( a \) = - 3 d_j^top C d_j - a \, #h(2em) x_j - c_j \( a \) = 3 d_j^top B d_j + a . $]

#statement[#strong[Theorem 118 (Geometry of the nonlinear readings).] Put $m = "tr" B$ and $"dev" B = B - m I_3 \/ 3$. Whenever the same positive reference is available, the measured symmetry gain $S_a$ satisfies]

#numberedeq("438")[$ d_a = i / S_a - 1 = \( m + a \)^2 + v \, #h(2em) v = 6 / 5 norm("dev" B)_F^2 . $]

#strong[Proof.] The six-arm mean is $m + a$. Its second moment from (243) gives (438). Both parts are #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Sectional.lean#L96")[invariant under orthogonal changes]. For $kappa > 0$ subtraction gives $m = \( d_kappa - d_(- kappa) \) \/ \( 4 kappa \)$ and then $v$. A single unbiased reading generally cannot separate them.

In geometric data $m$ is the normal component of the Einstein tensor. With the cosmological term on the left, $m = 8 pi G rho + Lambda$. The trace-free part can respond to vacuum tidal curvature. Neither input uses distant rays, a gravitational flux or a time translation group.

== F.19　Local calibration against a reference field
We propose a calibration principle testable in its own right. For six real inputs measure an instrument response $L \( z \)$. Bench tests can use prescribed numbers without generating the corresponding spacetime. Impose four response relations.

#numberedeq("439")[$ L \( x + y \) + L \( x - y \) & = 2 L \( x \) + 2 L \( y \) \,\ L \( x + y \) & = L \( x - y \) quad \( x_j y_j = 0 med forall j \) \,\ L \( u e_i \) & = L \( u e_j \) \, #h(2em) L \( u upright(bold(1)) \) = u^2 . $]

#statement[#strong[Theorem 119 (Uniqueness of the six-arm response).] An instrument satisfying (439) exists. Its response must be the mean square. Neither continuity nor the full rotation group is needed.]

#strong[Proof.] The first two tests imply additivity on disjoint supports. Split into single arms and apply the last two tests to a uniform input to get $6 L \( u e_i \) = u^2$. Hence

#numberedeq("440")[$ L \( z \) = sum_j L \( z_j e_j \) = 1 / 6 sum_j z_j^2 . $]

Expansion #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Balance.lean#L30")[verifies all four tests]. No integration surface has been selected. At each point compare responses to opposite biases and keep the larger one. This rule ignores an overall sign reversal while retaining the stronger departure from zero. The choice is an additional physical prescription.

A positive isotropic reference source fixes the unit. For $G > 0$ the equal-arm increment at reference density $e$ is $8 pi G e$, in accordance with the Einstein constraint at zero cosmological term.
]

#pagebreak()

// F.20　From a null comparison to energy density
#sheet(11.86pt,8.57pt,11.87pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.20　From a null comparison to energy density
]
Increase the reference amplitude from $kappa$ until it balances the larger response. Divide the increment by $8 pi G$ to define the calibrated density. This convention selects a nonnegative reading. It does not imply positivity of every physical gravitational energy.

#numberedeq("441")[$ L \( \( kappa + 8 pi G e \) upright(bold(1)) \) = max_(a = plus.minus kappa) L \( x - c \( a \) \) \, quad e gt.eq 0 . $]

#statement[#strong[Theorem 120 (Existence, uniqueness and zero response).] For fixed $G \, kappa$ and these experiments there is exactly one solution. It vanishes precisely when $B = 0$.]

#numberedeq("442")[$ 8 pi G e_kappa \( B \) & = sqrt(\( kappa + \| m \| \)^2 + v) - kappa\  & = sqrt(max { i \/ S_kappa - 1 \, i \/ S_(- kappa) - 1 }) - kappa . $]

#strong[Proof.] By (440) and the mean-square identity in (438), the larger response is $\( kappa + \| m \| \)^2 + v$, at least $kappa^2$. There is a unique upward match. Subtracting the starting amplitude gives the first line. Vanishing of both components is equivalent to #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/NullTest.lean#L58")[vanishing of the whole sectional matrix]. Independently, transport the reference and apply (438) for the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Nonlinear.lean#L64")[second line].

The first line is independent of gain conservation. The second explains how conservation keeps an earlier reference valid. Both survive changes of action endpoint terms that leave the physical fields and standards unchanged.

== F.21　Freedom left by an isotropic standard
Write $R_kappa = 8 pi G e_kappa$. When $v = 0$ every bias returns $\| m \|$. Thus no number of isotropic comparisons selects a bias.

#statement[#strong[Theorem 121 (Observable effects of the bias).] For $v > 0$ the response strictly exceeds $\| m \|$ and decreases strictly with $kappa$. One known anisotropic sample and its reading determine the bias.]

#numberedeq("443")[$ \( R_kappa - \| m \| \) \( R_kappa + \| m \| + 2 kappa \) = v . $]

#strong[Proof.] Squaring (442) gives (443). Both factors are positive. If a larger bias did not lower the response, the product would grow strictly. Dividing by the first factor #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Pedestal.lean#L67")[determines the bias].

#statement[#strong[Theorem 122 (Selection by similarity).] Scaling curvature by $b > 0$ and rescaling the bias gives]

#numberedeq("444")[$ R_(b kappa) \( b m \, b^2 v \) = b R_kappa \( m \, v \) \, #h(2em) E_(kappa \/ L^2) \[ L^3 V \, B \/ L^2 \] = L E_kappa \[ V \, B \] . $]

The second identity holds for a uniform cell of volume $V$ and total $E = V e$ with $L > 0$. Both follow by substitution in (442). Requiring degree one with bias held fixed on even one sample with $v > 0$ at some $b > 1$ selects #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Similarity.lean#L25")[exactly zero bias] by Theorem 121. We shall see its cost in the far field.
]

#pagebreak()

// F.22　When a scan changes only the sampling
#sheet(11.55pt,7.76pt,10.46pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.22　When a scan changes only the sampling
]
Let $mu$ be proper volume on a specified slice $X$. The scan has parameter space $Y$, weights $nu$ and a measurable visit map $u : Y arrow.r X$. Revisits with multiplicity correction and omissions of null sets are allowed. Test volume on arbitrary measurable patches.

#numberedeq("445")[$ nu \( u^(- 1) A \) = mu \( A \) quad \( A in cal(B)_X \) . $]

Use three separate tests on a register $D$. It counts constant patches by volume, adds disjoint supports and respects increasing limits. Test fields are nonnegative measurable functions with extended values allowed.

#numberedeq("446")[$ D \( c 1_A \) & = c nu \( A \) \, quad D \( f + g \) = D \( f \) + D \( g \) quad \( f g = 0 \) \,\ D \( sup_n f_n \) & = sup_n D \( f_n \) #h(2em) \( f_n arrow.t \) . $]

#statement[#strong[Theorem 123 (Exact condition for scan independence).] For each register passing (446), the following equality on all test fields is equivalent to (445).]

#numberedeq("447")[$ D \( g compose u \) = integral_X g thin d mu . $]

#strong[Proof.] Pass from indicators to nonnegative simple functions and then to increasing limits. Take $g = 1_A$ for necessity. Thus #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Cells.lean#L70")[any two qualified scans agree]. Visiting every point once does not specify the weights without a physical volume. Agreement on a single special field need not imply (445).

== F.23　Revisiting the two sweeps of Appendix E
On the same vacuum three-torus compare parallel visits $z = v$ with the original corrugated visits. All three periods are $2 pi$. Absorb the proper volume factor and local reading in a nonnegative function $g$.

#numberedeq("448")[$ z = F_x \( v \) = v + 1 / 2 \( 1 - cos v \) sin x \, #h(2em) J = 1 + 1 / 2 sin v sin x . $]

#statement[#strong[Theorem 124 (Line-by-line correction of the corrugated visits).] The two scans yield the same total for every nonnegative measurable signal, including inhomogeneous signals and divergent totals.]

#numberedeq("449")[$ integral_0^(2 pi) g \( x \, y \, F_x \( v \) \) J thin d v = integral_0^(2 pi) g \( x \, y \, z \) thin d z . $]

#strong[Proof.] $F_x$ fixes both endpoints and $J gt.eq 1 \/ 2$, giving a strictly increasing surjection. One-dimensional substitution yields (449). Integrate the other coordinates. With (442), graph slope no longer selects the planes measured. #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Corrugated.lean#L77")[The same field gives the same reading].

Appendix E measures total variation of mass along surfaces that change with the sweep. Here the instrument measures pointwise responses in one fixed space. Theorem 100 remains valid and identifies which part of the experiment must change. The weight $J$ only corrects the coordinates. It cannot turn the earlier mass variations into one common volume integral.
]

#pagebreak()

// F.24　From physical hypotheses to static conservation
#sheet(11.86pt,8.57pt,11.87pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.24　From physical hypotheses to static conservation
]
#statement[#strong[Theorem 125 (Curvature readout from conserved gains).] Under Theorem 111 choose history preparations distinguished by a self-adjoint observable. Assume positive differentiable rulers as in (402). Fixed rules obtain volume, axes and intrinsic curvature from the whole current length field. Fix $G > 0 \, kappa gt.eq 0$. For measurable local readings every qualified scan yields]

#numberedeq("450")[$ E_kappa \( t \) = integral_X e_kappa \( B_t \) thin d mu_t = integral_X frac(sqrt(max_(a = plus.minus kappa) \( i \/ S_(t \, a) - 1 \)) - kappa, 8 pi G) thin d mu_t . $]

On an open interval of fixed lengths for all marked directions everywhere, $E_kappa$ is constant. When finite this is an exact real-valued conservation law.

#strong[Proof.] Theorems 111 and 107 give a #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Complete.lean#L39")[positive reference] independent of time and settings. Apply Theorem 120 locally and Theorem 123 to obtain (450). For any $s \, t$ in the interval, the fixed lengths further imply

#numberedeq("451")[$ H_s = H_t = 0 \, #h(2em) C_s = C_t \, quad mu_s = mu_t . $]

Indeed a locally constant function has zero derivative. Both sides of (450) are constant. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Complete.lean#L53")[complete proof] permits lapse variation in space and time. It invokes no time translation symmetry, canonical Hamiltonian or prior energy conservation.

== F.25　Which step uses conservation of the gains?
#strong[Identification.] For observation by a unital star homomorphism, the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Reading.lean#L31")[observation criterion] makes preservation relative to the history benchmark for all pairs equivalent to slice identification. Two equally incomplete slices can agree with each other. Their agreement cannot replace comparison to the full history.

#strong[Calibration.] Suppose the true present reference is $i_t$ but the receiver uses $i_r$. When $i_t > 0$, (405) immediately gives

#numberedeq("452")[$ 1 + hat(d)_(t \, a) = \( i_r \/ i_t \) \( 1 + d_(t \, a) \) . $]

Theorem 125 removes this error. If the receiver can remeasure the sum at every instant, local calibration suffices without transport in time. For indistinguishable preparations the reference is zero and (401) cannot be inverted.

#strong[Geometry.] Given all local geometric data independently, (451) directly fixes the first integral in (450). Gain conservation justifies using the same physical standard with a finite set of information readings. At fixed $S + O = i$ the ratio $O \/ S$ can still change, so the sum alone cannot constrain energy.

#strong[Scope.] Equation (450) responds to matter through the constraint and to vacuum curvature. Calling it a calibrated gravitational total specifies the quantity to compare. Its status as total physical energy requires separate tests against spherical mass, binding and the behaviour at infinity.
]

#pagebreak()

// F.26　Energy error from a weakened reference
#sheet(11.63pt,8.2pt,11.22pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.26　Energy error from a weakened reference
]
Fix a physical sample. Use the full preparation pair for reference $i$. Read the two symmetry gains only at the restricted output and insert the original $i$ in the second line of (442), calling the report $hat(e)$. Denote the actual sum at the output by $j$. Compression (428) ensures $j lt.eq i$. At $j = 0$ no signal can be read. A blank report cannot count as zero energy.

#statement[#strong[Theorem 126 (Minimum error from reference loss).] For $0 < j < i$ write $r = sqrt(i \/ j)$ and $z = kappa + 8 pi G e_kappa$. For every geometry,]

#numberedeq("453")[$ kappa + 8 pi G hat(e) = sqrt(r^2 \( 1 + z^2 \) - 1) . $]

#numberedeq("454")[$ hat(e) - e_kappa med gt.eq med delta = frac(r - 1 \/ r, 8 pi G) > 0 . $]

#strong[Proof.] A positive factor preserves the order of the two readings. Equation (452) gives (453). Rearranging and squaring in (454) leaves exactly

#numberedeq("455")[$ r^2 \( 1 + z^2 \) - 1 - \( z + r - 1 \/ r \)^2 = \( r^2 - 1 \) \( z - 1 \/ r \)^2 . $]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Distortion.lean#L39")[Equality] requires exactly $z = 1 \/ r$. Zero bias, zero spread and trace $1 \/ r$ attain the bound. It is sharp uniformly in geometry and bias. A large prescribed bias can exclude the equality point.

== F.27　Can one geometric standard test conservation?
Use the same pair and channel throughout space. In the presence of a readable but strictly reduced signal, integration of (454) gives

#numberedeq("456")[$ hat(E) gt.eq E_kappa + delta thin mu \( X \) . $]

There is no subtraction of potentially infinite quantities. On infinite volume the compromised report #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Overread.lean#L42")[diverges] even for a genuinely flat zero field. This can be tested separately from divergence caused by the geometry.

#statement[#strong[Theorem 127 (Equivalence with a single fixed standard).] Fix one standard of positive volume and finite direct comparator reading. A static flat three-torus suffices. In model (422) three statements are equivalent.]

#strong[A.] The outgoing ports pass (423). #strong[B.] Every preparation pair retains the full input sum. #strong[C.] For every orthogonal pure pair, the output is readable and the total reported with $i = 1 \/ 2$ on this one standard agrees with the independent comparator.

#strong[Proof.] Theorem 115 equates A and B. Equation (442) gives C from B. Under C the value $j$ for an orthogonal pair is at most $1 \/ 2$. Any strict loss forces a strict excess by (456) and finiteness. All orthogonal pairs therefore retain full score. Equations (430) and (431) imply A. #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/OneStandard.lean#L69")[Other geometries then follow].

C fixes the sample and still requires a complete family of input tests. A alone can supply conservation. C provides an independent converse experiment.
]

#pagebreak()

// F.28　How the three scales enter a varying total
#sheet(11.55pt,7.27pt,9.8pt)[
#show math.equation.where(block:true):set text(size:12.6pt, fill:deep)
#show math.equation.where(block:true):set block(above:9pt,below:9pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:9pt,below:9pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:10pt,below:10pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:6.1pt)
  #t]
== F.28　How the three scales enter a varying total
#statement[#strong[Theorem 128 (Principal directions at a finite time).] In a homogeneous cell use a principal frame of the current rate, with positive scales $a_1 \, a_2 \, a_3$. When the marked directions give those principal rates at the instant in question, write]

#numberedeq("457")[$ V = V_0 a_1 a_2 a_3 \, quad h_i = frac(dot(a)_i, N a_i) \, quad b_i = C_(i i) + h_j h_k \, quad \( i \, j \, k \) = \( 1 \, 2 \, 3 \) \, dots.h . $]

Then compute in that frame

#numberedeq("458")[$ m & = b_1 + b_2 + b_3 \,\ v & = 2 / 5 sum_(i < j) \( b_i - b_j \)^2 + 12 / 5 sum_(i < j) C_(i j)^2 \,\ E_kappa & = frac(V_0 a_1 a_2 a_3, 8 pi G) (sqrt(\( kappa + \| m \| \)^2 + v) - kappa) . $]

#strong[Proof.] A diagonal cofactor is the product of the other two rates. For three numbers, the sum of squared deviations from the mean is one third the sum of squared pairwise differences. Each off-diagonal entry occurs twice in the Frobenius norm. This yields #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Principal.lean#L37")[all coefficients]. Integration of a uniform density gives the last line.

For rotating principal frames, differentiation must still freeze the vectors as in (402). In an inhomogeneous space take spatial derivatives to form $C$ at every point and integrate by (450). Three global scale curves alone cannot replace these fields.

== F.29　Finite and differential changes
Use data $\( V \, m \, v \)$ and $\( W \, n \, w \)$ for one uniform cell at two times. Write $R = R_kappa \( m \, v \)$ and $R' = R_kappa \( n \, w \)$, where the prime only labels the second time.

#statement[#strong[Theorem 129 (Volume and curvature contributions).] For any two finite endpoints,]

#numberedeq("459")[$ 8 pi G Delta E & = \( W - V \) R + W \( R' - R \) \,\ R' - R & = frac(\( \| n \| - \| m \| \) \( 2 kappa + \| m \| + \| n \| \) + w - v, 2 kappa + R' + R) . $]

When the denominator vanishes both responses are zero and the difference is zero. For measurement errors a uniform estimate holds.

#numberedeq("460")[$ \| R' - R \| lt.eq sqrt(\( \| n \| - \| m \| \)^2 + \( sqrt(w) - sqrt(v) \)^2) . $]

#strong[Proof.] Add and subtract $W R$ and use a difference of squares. Interpret the square root as the length of $\( kappa + \| m \| \, sqrt(v) \)$ and apply the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Variation.lean#L45")[reverse triangle inequality]. Where the data and absolute trace are differentiable and the square root is positive, differentiation gives

#numberedeq("461")[$ 8 pi G dot(E) = dot(V) R + V frac(2 \( kappa + \| m \| \) partial_t \| m \| + dot(v), 2 \( kappa + R \)) . $]

Use (459) at zeros or cusps. Equation (461) involves derivatives of rates. Two endpoint readings and instantaneous power require different data.
]

#pagebreak()

// F.30　Pressure work from the spatial field equation
#sheet(11.55pt,7.96pt,10.8pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.30　Pressure work from the spatial field equation
]
#statement[#strong[Theorem 130 (Homogeneous isotropic limit).] Take scale $a > 0$, spatial curvature constant $K$, proper speed $u = dot(a) \/ N$ and comoving volume factor $V_0$. Every bias gives]

#numberedeq("462")[$ E_kappa = frac(3 V_0 a, 8 pi G) \| K + u^2 \| \, #h(2em) V = V_0 a^3 . $]

Where $K + u^2$ is locally nonnegative, the spatial Einstein equation implies

#numberedeq("463")[$ 2 a dot(u) / N + u^2 + K = - 8 pi G P a^2 quad arrow.r.double quad dot(E)_kappa = - P dot(V) . $]

#strong[Proof.] With $B = \( K + u^2 \) I_3 \/ a^2$ the trace-free part vanishes, yielding (462). Differentiation on the stated sign interval gives

#numberedeq("464")[$ 8 pi G dot(E)_kappa = 3 V_0 N u #scale(x: 120%, y: 120%)[\(] K + u^2 + 2 a dot(u) \/ N #scale(x: 120%, y: 120%)[\)] . $]

Substitution gives the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Work.lean#L33")[work law] without assuming fluid continuity. Include the pressure of the cosmological term when moving it to the matter side. On a round three-sphere with $K = 1$ and $V_0 = 2 pi^2$ the result is $3 pi a \( 1 + u^2 \) \/ \( 4 G \)$.

In this sector the Einstein constraint identifies the positive branch with effective matter density times proper volume. Adding matter energy once more would double count it. The result supplies no unique generator of gravitational time evolution for a whole universe.

== F.31　Every mean ruler stays fixed
#statement[#strong[Theorem 131 (Fixed mean lengths need not conserve mean energy).] Two equally weighted closed homogeneous preparations can keep every mean marked length fixed and every mean velocity zero while the mean total changes. Each satisfies the Einstein and continuity equations and the dominant energy condition.]

#numberedeq("465")[$ a_s \( t \) = 1 + s \( t + t^2 \/ 8 \) \, quad s = plus.minus 1 \, quad \| t \| lt.eq 1 / 2 \, quad N = 1 . $]

#strong[Proof.] Both scales are positive. Every marked length initially equal to $r$ still averages to $r$. Absorb $8 pi G$ into the sources and take

#numberedeq("466")[$ rho_s = 3 dot(a)_s^2 \/ a_s^2 \, #h(2em) P_s = - \( 2 a_s dot.double(a)_s + dot(a)_s^2 \) \/ a_s^2 . $]

Differentiating gives $dot(rho)_s = - 3 \( dot(a)_s \/ a_s \) \( rho_s + P_s \)$. The bounds $a_s lt.eq 49 \/ 32$, $dot(a)_s^2 gt.eq 49 \/ 64$ and $\| dot.double(a)_s \| = 1 \/ 4$ imply the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/FluidPair.lean#L50")[dominant energy condition]. Now average (462).

#numberedeq("467")[$ overline(E) \( t \) = frac(3 V_0, 8 pi G) \( 1 + t \/ 4 \)^2 \, #h(2em) overline(E) \( 1 \/ 2 \) = 81 / 64 overline(E) \( 0 \) . $]

The complete preparation retains its branch label. No common barotropic equation of state is imposed. The example rules out replacing equality of length fields in Theorem 125 by equality of their expectations.
]

#pagebreak()

// F.32　A closed gravitating system with evolving matter
#sheet(11.94pt,8.7pt,12.09pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.32　A closed gravitating system with evolving matter
]
Return to the biaxial three-sphere of Sections 67--69. The horizontal scales are $a$, the fibre scale is $b$ and the respective normal rates are $U \, V$. Define

#numberedeq("468")[$ psi = \( b \/ a^2 \)^2 + U V \, quad chi = 4 \/ a^2 - 3 \( b \/ a^2 \)^2 + U^2 \, quad B = "diag" \( psi \, psi \, chi \) . $]

#statement[#strong[Theorem 132 (A closed Einstein--Maxwell--dust example).] For complete preparations of the coupled system any two distinct history laws give the same positive reference across slices. The resulting total is]

#numberedeq("469")[$ m & = 2 psi + chi = Lambda + L + W \, quad v = 4 / 5 \( psi - chi \)^2 \,\ E_kappa & = frac(2 pi^2 a^2 b, 8 pi G) R_kappa \( m \, v \) . $]

#strong[Proof.] Compute three spatial sections and three mixed entries from the frame connection of Section 67 to obtain #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Squashed.lean#L39")[\(468)]. Use the constraint and (458). Finite-interval uniqueness in the polynomial system lets the complete instantaneous field identify histories, so the instrument can #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/CoupledClock.lean#L41")[transport its reference and read the total].

Take phases zero and $pi$ in (325), keeping $0 < b < a$ constant. The electric field has positive initial derivative on the first branch. Geometry agrees throughout, but the complete slice distinguishes the phases and gives $i = 1 \/ 2$. Since $psi > 0$, (469) is #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ClosedClock.lean#L42")[strictly positive, finite and constant] even with moving fields.

== F.33　A nonlinear signal on the vacuum torus
#statement[#strong[Theorem 133 (A volume calibration of vacuum curvature).] Take the Kasner vacuum family of Appendix E with scales $t^p \, t^q \, t^r$, $t > 0$ and $p + q + r = p^2 + q^2 + r^2 = 1$. Keep the three axes marked. Both scans give]

#numberedeq("470")[$ B = t^(- 2) "diag" \( q r \, r p \, p q \) \, quad m = 0 \, quad v = D \/ t^4 \, quad D = - 12 p q r \/ 5 . $]

#numberedeq("471")[$ E_kappa \( t \; D \) = frac(pi^2 t, G) (sqrt(kappa^2 + D \/ t^4) - kappa) . $]

#strong[Proof.] The spatial slice is intrinsically flat. Its three normal rates are the exponents divided by proper time. The constraints give $p q + q r + r p = 0$. Squaring yields $\( p q \)^2 + \( q r \)^2 + \( r p \)^2 = - 2 p q r$. Hence (438) gives (470). Proper volume is $\( 2 pi \)^3 t$, so (450) gives #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Triaxial.lean#L73")[\(471)]. Theorem 124 ensures agreement of the scans.

All curvature here comes from second-order combinations of directional rates. The matter tensor vanishes, directly testing sensitivity to vacuum gravity. For $D > 0$ the volume grows while the total strictly decreases. Isolation alone gives no reason to interpret this decrease as energy escaping.
]

#pagebreak()

// F.34　Transmitting just one nonlinear reading
#sheet(11.76pt,8.41pt,11.58pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.34　Transmitting just one nonlinear reading
]
#statement[#strong[Theorem 134 (One reading forecasts a whole time curve).] In the ordered open family of Appendix E obtain a positive reference $i$ from any two distinct history preparations. At $s > 0$ measure the target geometry and transmit only its unbiased symmetry gain $S$. Given the two clock readings and instrument constants, the receiver can infer the total at any $t > 0$.]

#numberedeq("472")[$ D = s^4 \( i \/ S - 1 \) \, #h(2em) E_kappa \( t \) = frac(pi^2 t, G) (sqrt(kappa^2 + \( s \/ t \)^4 \( i \/ S - 1 \)) - kappa) . $]

#strong[Proof.] A signed marked ruler identifies histories, so an earlier reference remains valid. Substitute (470) in (438) for the first identity and apply (471) for the second. The trace, quadratic trace and determinant determine the three ordered exponents. Thus $D$ also #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Forecast.lean#L47")[distinguishes all histories] here. The total is available even without knowing the permutation.

The ordinary gain was identical throughout these histories. Taking cofactors before squaring the responses removes that degeneracy. One number is sent, while the instrument still needs the local tensor. Equation (472) also uses vacuum dynamics. A single reading has no such predictive power with an unspecified matter law.

Set $G = s = t = 1$ and parameter $u = 2$. Recalculation gives $S \/ i approx 0.798789$. Biases zero and one yield $4.953470$ and $1.173310$ respectively.

== F.35　Strict time bounds for the vacuum total
#statement[#strong[Theorem 135 (Vacuum decay and response slope).] Take $D > 0$ and $0 < s < t$. Write $E \( t \) = E_kappa \( t \; D \)$. Then]

#numberedeq("473")[$ \( s \/ t \)^3 E \( s \) < E \( t \) lt.eq \( s \/ t \) E \( s \) < E \( s \) . $]

#numberedeq("474")[$ - 3 < frac(t dot(E) \( t \), E \( t \)) = - 1 - frac(2 kappa, sqrt(kappa^2 + D \/ t^4)) lt.eq - 1 . $]

#strong[Proof.] Rationalize (471) in two ways to avoid subtraction of nearly equal quantities.

#numberedeq("475")[$ t E \( t \) & = frac(pi^2 D \/ G, sqrt(D + kappa^2 t^4) + kappa t^2) \,\ t^3 E \( t \) & = frac(pi^2 D \/ G, sqrt(kappa^2 + D \/ t^4) + kappa) . $]

The first denominator is nondecreasing and the second strictly decreasing, giving #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Decay.lean#L47")[\(473)]. Differentiation of (471) gives (474). At zero bias $E = pi^2 sqrt(D) \/ \( G t \)$ exactly. For positive bias the early value of $t E$ tends to $pi^2 sqrt(D) \/ G$ and the late value of $t^3 E$ tends to $pi^2 D \/ \( 2 G kappa \)$.

Both laws concern the same vacuum geometry. The extra curvature scale in the calibration changes the late power. Instruments of different biases on the same geometry can test the distinction directly.
]

#pagebreak()

// F.36　Which vacuum solutions fit a noisy record?
#sheet(11.55pt,7.28pt,9.8pt)[
#show math.equation.where(block:true):set text(size:12.6pt, fill:deep)
#show math.equation.where(block:true):set block(above:9pt,below:9pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:9pt,below:9pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:10pt,below:10pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:6.1pt)
  #t]
== F.36　Which vacuum solutions fit a noisy record?
Set $x = 1 \/ u$ in Appendix E and include both endpoints. Put $d = 1 + x + x^2$ and take

#numberedeq("476")[$ \( p \, q \, r \) = 1 / d #scale(x: 120%, y: 120%)[\(] x \( 1 + x \) \, - x \, 1 + x #scale(x: 120%, y: 120%)[\)] \, quad D \( x \) = frac(12 x^2 \( 1 + x \)^2, 5 d^3) \, quad 0 lt.eq x lt.eq 1 . $]

#statement[#strong[Theorem 136 (Full range of realizable vacuum amplitudes).] Every parameter gives a vacuum metric. The amplitudes fill $\[ 0 \, D_(*) \]$ with $D_(*) = 16 \/ 45$. The signal and total formulas of (470)--(472) hold at both ends as well.]

#strong[Proof.] Substitute in the constraints and frame equations to check #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Span.lean#L37")[vacuum]. Put $y = x \( 1 + x \) in \[ 0 \, 2 \]$. The identity $4 \( 1 + y \)^3 - 27 y^2 = \( y - 2 \)^2 \( 4 y + 1 \)$ proves the upper bound. The endpoints realize both extremes. Continuity gives #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Span.lean#L78")[every intermediate value]. Substitution into (458) yields the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Endpoints.lean#L43")[energy formula].

Suppose only the normalized reading is noisy, with report $z$, tolerance $epsilon gt.eq 0$ and all other standards exact. Intersect with the physical range before inversion. Define

#numberedeq("477")[$ g \( D \) & = \( 1 + D \/ s^4 \)^(- 1) \,\ l & = max { g \( D_(*) \) \, z - epsilon } \, quad h = min { 1 \, z + epsilon } . $]

For $l > h$ the report is inconsistent with the model. Otherwise #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Band.lean#L57")[an actual vacuum solution] realizes each gain in the interval.

== F.37　Exact worst-case error
#statement[#strong[Theorem 137 (Unique optimal estimate for one report).] Let $l lt.eq h$ and set $F \( y \) = E_kappa \( t \; s^4 \( 1 \/ y - 1 \) \)$. Among all compatible histories the unique estimate minimizing worst-case absolute error and its radius are]

#numberedeq("478")[$ hat(E) = 1 / 2 \( F \( l \) + F \( h \) \) \, #h(2em) cal(R) = 1 / 2 \( F \( l \) - F \( h \) \) . $]

#strong[Proof.] We have $l > 0$ and $F$ is nonincreasing. Both endpoint energies are attained. The larger distance to the two endpoints is at least half their separation. Equality forces the midpoint even for a degenerate interval. This gives #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Noise.lean#L44")[both bounds and uniqueness].

#statement[#strong[Theorem 138 (Error order at the weak-signal endpoint).] At $z = 1$ for $0 lt.eq epsilon lt.eq 1 - g \( D_(*) \)$,]

#numberedeq("479")[$ cal(R) = frac(pi^2 t, 2 G) (sqrt(kappa^2 + \( s \/ t \)^4 frac(epsilon, 1 - epsilon)) - kappa) . $]

This gives square-root order at zero bias. At positive bias rationalization yields the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Accuracy.lean#L62")[right limit]

#numberedeq("480")[$ lim_(epsilon arrow.b 0) cal(R) / epsilon = frac(pi^2 s^4, 4 G kappa t^3) . $]

Changing the bias changes the target energy itself. A larger bias cannot improve inference of the zero-bias target from the same data.
]

#pagebreak()

// F.38　Two kinds of error in one experiment
#sheet(11.55pt,6.9pt,9.8pt)[
#show math.equation.where(block:true):set text(size:12.6pt, fill:deep)
#show math.equation.where(block:true):set block(above:9pt,below:9pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:9pt,below:9pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:10pt,below:10pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:6.1pt)
  #t]
== F.38　Two kinds of error in one experiment
#strong[A weaker reference.] For the flip channel of Theorem 117 we have $i = 1 \/ 2 \, j = 1 \/ 8$, so $r = 2$. At zero field and zero bias the direct comparator gives zero while the old reference yields $8 pi G hat(e) = sqrt(3)$. At $z = 1 \/ 2$ the error attains the minimum in Theorem 126.

#graphic("figures/intrinsic-errors.svg")[Figure 32　Left, excess reading caused by the flip channel. Right, the same gain uncertainty for two calibrated targets with unit gravitational constant and unit clock readings.]

#strong[A noisy report.] With an exact reference set $G = s = t = 1$ and take $z = 1 \, epsilon = 0.01$. Equation (479) gives worst-case radii about $0.495966$ and $0.024861$ for biases zero and one. Both axes on the right are logarithmic.

The left panel holds the contrast loss fixed across different sample strengths. The right fixes precision and compares two different physical targets. A lower error there does not signify a better estimate of the same target.

== F.39　Second minors for quantum rates
Take each independent entry of $C \, H$ to be a bounded self-adjoint observable in one unital $C^(*)$ algebra. Measure each setting on preparation $omega$. Each run requires one self-adjoint observable. Different settings may fail to commute. A square instrument and real linear combinations determine the Jordan product

#numberedeq("481")[$ X compose Y = 1 / 2 #scale(x: 120%, y: 120%)[\(] \( X + Y \)^2 - X^2 - Y^2 #scale(x: 120%, y: 120%)[\)] = 1 / 2 \( X Y + Y X \) . $]

Replace ordinary multiplication by this product in each second minor of (403), writing the result as $J \( H \)$. For instance,

#numberedeq("482")[$ B & = C + J \( H \) \,\ J_11 & = H_22 compose H_33 - H_23^2 \, quad J_12 = H_13 compose H_23 - H_12 compose H_33 . $]

Cyclic permutations give the other entries. Scalar multiples of the identity #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Jordan.lean#L58")[recover the classical formula exactly]. This specifies a quantum geometry instrument. Ordinary quantum mechanics supplies no such canonical bounded fields for arbitrary spacetimes.

Put $T = "tr" B$ and $Y_j = 3 d_j^top B d_j$. As in the directional experiment the control is chosen before the arm is known. The average multiplier of the quadratic cost is

#numberedeq("483")[$ d_a = 1 / 6 sum_j omega \( \( Y_j + a 1 \)^2 \) . $]

The preparation pair supplies risk scores and $omega$ supplies a separate control experiment. Correlated factors in the same system do not automatically factorize in expectation.
]

#pagebreak()

// F.40　Quantum fluctuations in the two gains
#sheet(12.4pt,9.45pt,13.4pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.40　Quantum fluctuations in the two gains
]
#statement[#strong[Theorem 139 (Trace and trace-free responses without commutativity).] In this experiment the gains remain $I \/ \( 1 + d_a \)$ and $I d_a \/ \( 1 + d_a \)$, summing to $I$. With a common transported positive reference the receiver obtains]

#numberedeq("484")[$ i \/ S_a - 1 & = \( omega \( T \) + a \)^2 + v_omega \,\ v_omega & = omega \( T^2 \) - omega \( T \)^2 + 6 / 5 sum_(i \, j) omega #scale(x: 120%, y: 120%)[\(] \( "dev" B \)_(i j)^2 #scale(x: 120%, y: 120%)[\)] . $]

#strong[Proof.] Expand the bias in (483). The six-arm mean is $omega \( T \)$. For the unbiased squares pair the axes as in Section 59. Mixed terms occur in symmetric order. Take expectations and complete the square for the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/QuantumBank.lean#L69")[decomposition]. The variance is $omega \( \( T - omega \( T \) 1 \)^2 \)$, so both contributions are nonnegative. Apply the two separate risk optimizations under independent sampling.

Consider the Pauli matrices $X \, Z$ on the equal mixture of the basis states. Put $C = 0$ and take

#numberedeq("485")[$ H_1 & = "diag" \( X \, X \, Z \) \, & J \( H_1 \) & = "diag" \( 0 \, 0 \, 1 \) \,\ H_2 & = "diag" \( X \, Z \, X \) \, & J \( H_2 \) & = "diag" \( 0 \, 1 \, 0 \) . $]

All entry means vanish. With $X compose Z = 0$ the second minors retain different directions. Both #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Spin.lean#L61")[unbiased costs equal] $9 \/ 5$. A single pooled reading still erases axis labels.

== F.41　First moments from quadratic channels
#statement[#strong[Theorem 140 (Two groups of six entries recover the tensor means).] Two bias trials on each of twelve observables recover the six labelled $omega \( H_(i j) \)$. The numerical value of $C$ need not be known, provided it stays fixed across the two groups.]

#strong[Proof.] Set all six arms to the same $Y$ and add opposite unit biases. By (483),

#numberedeq("486")[$ cal(P) \( Y \) = 1 / 4 \( i \/ S_(+) \( Y \) - i \/ S_(-) \( Y \) \) = omega \( Y \) . $]

Apply (486) to the six independent entries of each of $B \( H \)$ and $B \( H + I_3 \)$, shifting each diagonal by the algebra unit. Bilinearity and $X compose 1 = X$ give the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Displacement.lean#L43")[operator identity]

#numberedeq("487")[$ D & = B \( H + I_3 \) - B \( H \) - I_3 = \( "tr" H \) I_3 - H \,\ H & = 1 / 2 \( "tr" D \) I_3 - D . $]

Taking expectations proves #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Displacement.lean#L84")[recovery]. A single preparation yields six means. Identifying the operators requires a family of preparations separating them. The twelve observables are measured separately. No claim of a minimal trial count is involved.
]

#pagebreak()

// F.42　Why the root of a mean fails as an energy expectation
#sheet(11.81pt,8.49pt,11.73pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.42　Why the root of a mean fails as an energy expectation
]
Equation (484) is a valid gain experiment. Inserting it directly into the second line of (442) gives a preparation-dependent root-mean-square response. Can that response be the expectation of a fixed observable?

#statement[#strong[Theorem 141 (Two preparations and one mixture).] For every $kappa gt.eq 0$ there are two input states for one instrument such that this reading on their equal mixture strictly exceeds the mean reading.]

#strong[Proof.] On a qubit put $P = \( 1 + Z \) \/ 2$ and take $H = "diag" \( P \, P \, P \)$ with $C = 0$. Since $P^2 = P$ we have $B = H$. Write $q = omega \( P \)$. Then

#numberedeq("488")[$ d_a = omega \( \( 3 P + a 1 \)^2 \) = \( 9 + 6 a \) q + a^2 . $]

The positive bias gives the larger response. In curvature units the two basis states and their equal mixture give

#numberedeq("489")[$ R \( 1 \) = 3 \, quad R \( 0 \) = 0 \, quad R \( 1 \/ 2 \) = sqrt(kappa^2 + 3 kappa + 9 \/ 2) - kappa > 3 \/ 2 . $]

Squaring leaves a gap of $9 \/ 4$ in the last comparison. Any fixed observable satisfies the midpoint identity in expectation. Thus #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Mixing.lean#L75")[no such observable exists]. The failure occurs even for commuting components.

The calibration must specify at what stage mixing takes place. We set up the comparison at the operator level and take expectations at the end.

== F.43　A preparation-independent quantum calibration
Put $Q = sum_j Y_j^2 \/ 6$, obtainable from the square instruments. To extend the classical two-bias comparison, impose two balances on positive operators. Seek $U \, X gt.eq 0$ with

#numberedeq("490")[$ U^2 = T^2 \, #h(2em) \( X + kappa 1 \)^2 = kappa^2 1 + Q + 2 kappa U . $]

#statement[#strong[Theorem 142 (Unique operator solution for the stated tests).] Let $Z_kappa = kappa^2 1 + Q + 2 kappa \| T \|$. For bounded fields the solution exists uniquely and satisfies]

#numberedeq("491")[$ U = \| T \| \, #h(2em) X = sqrt(Z_kappa) - kappa 1 \, #h(2em) e_kappa \( omega \) = omega \( X \) \/ \( 8 pi G \) . $]

#strong[Proof.] Uniqueness of the positive root fixes $U$. Since $Q$ averages self-adjoint squares, $Z_kappa gt.eq kappa^2 1$. Continuous functional calculus gives $sqrt(Z_kappa) gt.eq kappa 1$. A second application of positive-root uniqueness gives the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/NullOperator.lean#L47")[unique solution]. No step requires $Q$ to commute with $T$.

For scalar data $Q = \( m^2 + v \) 1$ and $\| T \| = \| m \| 1$, so we #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ScalarLimit.lean#L43")[recover (442)]. In Theorem 141 the sample has $X = 3 P$, giving $3 \/ 2$ in the mixture.

Equation (490) is an additional calibration choice. No pointwise maximum of noncommuting operators is assumed. The classical limit and affinity on mixtures alone do not specify all quantum corrections.
]

#pagebreak()

// F.44　Why the quantum reading is independent of spatial frame
#sheet(11.6pt,8.15pt,11.14pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.44　Why the quantum reading is independent of spatial frame
]
#statement[#strong[Theorem 143 (Spatial orthogonal covariance).] Let the real matrix $R$ be orthogonal. Apply $R^top H R$ and $R^top C R$ together. Then $B$ transforms by the same conjugation, while $T \, Q \, Z_kappa$ and the density in (491) are unchanged.]

#strong[Proof.] Interchanging operator factors freely would invalidate the transformation of minors. Instead, use a basis for the real span of the finitely many self-adjoint elements in the calculation. There are real-linear coordinates $f_j$ and self-adjoint elements $Z_j$ such that on this list

#numberedeq("492")[$ A compose B = sum_j f_j \( A \) f_j \( B \) Z_j . $]

Indeed, substitute both expansions into the bilinear product. Diagonal products with $f + g \, f \, g$ express the mixed terms and give the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Polarize.lean#L32")[finite decomposition]. These coordinates serve only in the proof. They need not be states or physical measurements.

Apply the real covariance in (403) in each coordinate and recombine by (492) to obtain

#numberedeq("493")[$ J \( R^top H R \) = R^top J \( H \) R . $]

Apply (492) again to both sets of six signals and use (243) in each coordinate. This proves #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Invariance.lean#L36")[invariance of the sum of squares]. The trace transforms linearly. The ambient algebra may be infinite dimensional.

== F.45　When volume is itself a quantum observable
Use a fixed measure $mu$ on the markings and a separately specified volume amplitude $D_x$. The volume weight is $D_x^(*) D_x$. Given a bounded positive volume density $W_x$, for example, its positive square root can serve as amplitude. Specify the ordering by

#numberedeq("494")[$ e_x \( omega \) = frac(omega \( D_x^(*) X_x D_x \), 8 pi G) \, #h(2em) E_kappa \( omega \) = integral e_x \( omega \) thin d mu \( x \) . $]

#statement[#strong[Theorem 144 (Positivity, mixtures and the classical limit).] The local result is nonnegative and affine in the preparation. Zero weights are allowed and volume need not commute with curvature. For geometry entries proportional to the identity,]

#numberedeq("495")[$ e_x \( omega \) = omega \( D_x^(*) D_x \) thin e_kappa \( B_x \) . $]

#strong[Proof.] We have $D^(*) X D$ equal to $\( sqrt(X) D \)^(*) \( sqrt(X) D \)$. Positivity and affinity follow directly. Apply Theorem 142 for the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Weighting.lean#L44")[last formula]. In general, multiplying mean volume by mean curvature response loses correlations.

The full amplitude is part of the experiment. Replacing $D$ by $U D$ preserves the weight for a unitary left factor but replaces $X$ by $U^(*) X U$. The volume operation in the fixed frame is independent of the access route. Correct the reference measure just once, without reapplying the volume density already included in the amplitude.
]

#pagebreak()

// F.46　Approximating a positive root with finitely many squares
#sheet(11.75pt,8.4pt,11.56pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.46　Approximating a positive root with finitely many squares
]
Functional calculus fixes the target. An instrument that required the answer as input would give no independent measurement. We move both square roots into the error analysis. At each stage the transmitter needs only polynomials.

#statement[#strong[Theorem 145 (Uniform remainder for successive squares).] Take a positive operator $A$ with range parameter $L > 0$ satisfying $norm(A) lt.eq L^2$. Define]

#numberedeq("496")[$ p_0^L \( A \) = 0 \, quad p_(m + 1)^L \( A \) = p_m^L \( A \) + frac(A - \( p_m^L \( A \) \)^2, 2 L) . $]

Then $p_m^L \( A \)$ is nonnegative, increases with $m$ and satisfies the following bound even with zero in the spectrum.

#numberedeq("497")[$ 0 lt.eq sqrt(A) - p_m^L \( A \) lt.eq eta_m \( L \) 1 \, #h(2em) eta_m \( L \) = frac(2 L, m + 2) . $]

#strong[Proof.] First work on $0 lt.eq x lt.eq L^2$. For $0 lt.eq p lt.eq sqrt(x)$ the increment is nonnegative and the next error is

#numberedeq("498")[$ e' = e (1 - frac(sqrt(x) + p, 2 L)) lt.eq e - e^2 \/ \( 2 L \) \, #h(2em) e = sqrt(x) - p . $]

The factor is nonnegative. The right side increases on $\[ 0 \, L \]$ and at $eta_m$ is at most $eta_(m + 1)$. Functional calculus for this single operator gives the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Uniform.lean#L61")[operator inequality] and the norm estimate. Ranges may vary from point to point, without a spatially uniform bound.

== F.47　No commutation between the two iterations
#statement[#strong[Theorem 146 (Linear amplification bound for input errors).] For any two positive operators $A \, B$ with the same range bound $L^2$,]

#numberedeq("499")[$ norm(p_m^L \( A \) - p_m^L \( B \)) lt.eq frac(m, 2 L) norm(A - B) . $]

#strong[Proof.] Write $a = p_m^L \( A \)$, $b = p_m^L \( B \)$ and $d = a - b$. A simple difference-of-squares factorization would omit a commutator. Retaining a product on each side gives

#numberedeq("500")[$ 2 L #scale(x: 120%, y: 120%)[\(] p_(m + 1)^L \( A \) - p_(m + 1)^L \( B \) #scale(x: 120%, y: 120%)[\)] = \( L 1 - a \) d + d \( L 1 - b \) + \( A - B \) . $]

As $0 lt.eq a \, b lt.eq L 1$, the remaining two factors each have norm at most $L$. By the triangle inequality and submultiplicativity each step adds at most $norm(A - B) \/ \( 2 L \)$ to the gap. The initial gap is zero, giving the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Amplification.lean#L48")[linear bound].

We use this result between the two balances of (490). The intermediate load built by approximating $\| T \|$ typically fails to commute with the ideal $Z_kappa$. Equation (499) still controls the outer iteration.
]

#pagebreak()

// F.48　Eliminating a spectral input
#sheet(11.55pt,6.99pt,9.8pt)[
#show math.equation.where(block:true):set text(size:12.6pt, fill:deep)
#show math.equation.where(block:true):set block(above:9pt,below:9pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:9pt,below:9pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:10pt,below:10pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:6.1pt)
  #t]
== F.48　Eliminating a spectral input
Choose ranges $M \, L > 0$. Specify verifiable bounds only on the raw square average and squared trace.

#numberedeq("501")[$ norm(T^2) lt.eq M^2 \, #h(2em) kappa^2 + norm(Q) + 2 kappa M lt.eq L^2 . $]

#statement[#strong[Theorem 147 (Inner and outer polynomial errors).] Let $D$ be the volume amplitude. The inner load and its error satisfy]

#numberedeq("502")[$ Z_n & = kappa^2 1 + Q + 2 kappa p_n^M \( T^2 \) \,\ 0 & lt.eq Z_n lt.eq Z_kappa lt.eq L^2 1 \, quad norm(Z_kappa - Z_n) lt.eq 2 kappa eta_n \( M \) . $]

For outer precision $m$ choose the following count and observable.

#numberedeq("503")[$ n & = ⌈2 norm(D)^2 kappa M m \( m + 2 \) \/ L⌉ \,\ A_m & = D^(*) #scale(x: 120%, y: 120%)[\(] p_m^L \( Z_n \) - kappa 1 #scale(x: 120%, y: 120%)[\)] D . $]

#strong[Proof.] Equation (502) follows from (497) and $\| T \| lt.eq M 1$. Apply (499) to the two loads and multiply on the sides by the amplitude and its adjoint. Then

#numberedeq("504")[$ Y_m & = D^(*) \( p_m^L \( Z_kappa \) - kappa 1 \) D \,\ norm(A_m - Y_m) & lt.eq norm(D)^2 frac(m kappa eta_n \( M \), L) lt.eq frac(1, m + 2) . $]

At zero bias no inner steps are needed. Neither the range choices nor the finite settings use the energy to be measured.

== F.49　Operations restricted to the current slice
#statement[#strong[Theorem 148 (Accessible settings independent of preparation).] For a dense slice of Theorem 111 choose self-adjoint slice observables $A'_m$ satisfying the following bounds independently of the preparation. A channel passing Theorem 115 can recover the expectation of $A_m$ exactly.]

#numberedeq("505")[$ norm(j_t \( A'_m \) - A_m) lt.eq frac(1, m + 2) \, #h(2em) norm(j_t \( A'_m \) - Y_m) lt.eq epsilon.alt_m = frac(2, m + 2) . $]

At each stage read $cal(P) \( A'_m \)$ using two symmetry gains as in (486). In the channel model replace $A'_m$ by the common predictor in (427). Form the corrected local report

#numberedeq("506")[$ q_m & = frac(cal(P) \( A'_m \) - epsilon.alt_m, 8 pi G) \,\ 0 & lt.eq e_x \( omega \) - q_m lt.eq frac(eta_m \( L \) thin omega \( D^(*) D \) + 2 epsilon.alt_m, 8 pi G) . $]

#strong[Proof.] Density gives approximants and taking self-adjoint parts cannot increase the error. Apply (504) and the triangle inequality for (505). States contract on self-adjoint observables. The downward correction therefore costs at most $2 epsilon.alt_m$. Sandwich (497) with $D$ and take expectations for the first term. In the channel case use #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/FiniteRelay.lean#L34")[exact lifting and the same certificate].

Finiteness refers to operations and settings per stage. Exact gains are still statistical optima. Finite sampling errors require a separate analysis.
]

#pagebreak()

// F.50　Limits, integration and scanning
#sheet(11.55pt,7.37pt,9.8pt)[
#show math.equation.where(block:true):set text(size:12.6pt, fill:deep)
#show math.equation.where(block:true):set block(above:9pt,below:9pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:9pt,below:9pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:10pt,below:10pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:6.1pt)
  #t]
== F.50　Limits, integration and scanning
#statement[#strong[Theorem 149 (Readout without a spatial dominating function).] Clip the corrected values to $w_m = max \( 0 \, q_m \)$ and assume measurable stages. Every scan and register passing (445) and (446) satisfies]

#numberedeq("507")[$ lim_(m arrow.r oo) D_(upright(s c a n)) \( w_m compose u \) = integral_X e_x \( omega \) thin d mu \( x \) med in \[ 0 \, oo \] . $]

#strong[Proof.] By (506), pointwise $0 lt.eq w_m lt.eq e_x \( omega \)$ and convergence holds to the integrand. The stages need not be monotone. Theorem 123 lets us compare all integrals on one slice. Hence

#numberedeq("508")[$ integral e_x thin d mu lt.eq liminf_m integral w_m thin d mu lt.eq limsup_m integral w_m thin d mu lt.eq integral e_x thin d mu . $]

No dominated convergence theorem is needed. An infinite limit here certifies divergence and cannot count as a finite energy.

#strong[Measurable settings.] In the dense-slice case it suffices that each $A_m \( x \)$ be strongly measurable. Approximate pointwise by simple functions and choose the first index entering half the slice tolerance. Approximate each simple value in the slice within the other half. The index sets are measurable and each stage uses at most countably many settings. Any real postprocessing is therefore measurable. #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/FinitePorts.lean#L44")[This selection] requires no topology on the slice algebra.

== F.51　Numerical check of a noncommuting instrument
Use the Pauli matrices $X \, Y \, Z$ with $8 pi G = 1$ and $kappa = 1 \/ 2$. Take the sample and amplitude

#numberedeq("509")[$ B = "diag" \( 1 + Z \, X \, 0 \) \, #h(2em) D = \( 1 + Y \) \/ 2 . $]

Take the first basis state. Equation (483) gives $T = 1 + Z + X$ and $Q = \( 27 + 6 X + 18 Z \) \/ 5$, while $\| T \| = sqrt(2) thin 1 + \( X + Z \) \/ sqrt(2)$. The quadratic load and absolute trace do not commute. Choose $M = 3 \, L = 4$. The plot compares direct matrix iteration in (503) with an independent calculation using separate eigenvalues for the two layers.

#graphic("figures/intrinsic-nested.svg")[Figure 33　Left, five finite stages and the limit. Right, actual error after correction and the certificate in (506), on logarithmic scales.]

For $m = 64$ the inner count is $3168$, giving $0.961103$ after correction. Independent square roots give $0.991406$. The gap $0.030303$ is below the certificate $8 \/ 66$. The first report is about $- 0.49133$ and enters the integral as zero after clipping. This is a bounded matrix check. Theorems 145--149 establish convergence.
]

#pagebreak()

// F.52　From isolation tests to static quantum readings
#sheet(11.55pt,7.96pt,10.79pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.52　From isolation tests to static quantum readings
]
#statement[#strong[Theorem 150 (Complete quantum protocol).] In a common history representation specify marked log-length observables $cal(L)_d \( t \, x \)$, a positive real lapse $N$ and fixed rules obtaining the frame and $C \, D$ from the full current length field. Assume norm differentiability of the six log lengths and the local ranges and measurability above. Choose distinguishable history preparations. Either route below suffices.]

#strong[Field dynamics.] Internal operations, response and isolation as in Theorem 111 give slice density and gain conservation. Apply (505)--(508) to strongly measurable polynomial settings. #strong[Joint output.] The complete representation and outgoing tests at every time in Theorem 115 give identification and conservation. Apply (427) and use measurable finite-stage reports.

#numberedeq("510")[$ d_j^top H d_j & = N^(- 1) partial_t cal(L)_(d_j) \,\ cal(L)_d \( s \, x \) & = cal(L)_d \( t \, x \) med med \( forall d \, x \, med s \, t in J \) med arrow.r.double med E_kappa \( s \) = E_kappa \( t \) . $]

#strong[Proof.] Linear inversion (244) gives the first line. Both routes transport a positive reference and provide #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Protocol.lean#L27")[finite-stage readout] of (494). Fix one history state $omega$. If all marked observables stay fixed on an open time interval $J$ then $H = 0$, while $C \, D$ and the integral stay fixed. #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/QuantumFull.lean#L30")[This step] permits nontrivial matter evolution.

The result is rigorous in a bounded-operator model. Constructing the full data and verifying the experimental premises in a theory of quantum gravity remain physical questions.

== F.53　Comparison with gravitational mass in spherical symmetry
Return to classical spacetime. To test (450) independently, connect the same rulers to another instrument. It fixes a geometric sphere and measures spacetime sectional curvature in its tangent plane. Use a general local spherically symmetric metric.

#numberedeq("511")[$ d s^2 & = - N^2 d t^2 + A^2 d r^2 + R^2 d Omega^2 \,\ T & = N^(- 1) partial_t \, #h(2em) X = A^(- 1) partial_r . $]

Here $N \, A \, R$ are smooth and positive and $R$ is the areal radius. Write $alpha = X log N$, $h = T log A$, $u = T log R$ and $b = X log R$. As $\[ T \, X \] = alpha T - h X$ we have $T b - X u = alpha u - h b$.

#statement[#strong[Theorem 151 (Angular and radial contributions to curvature).] Denote the Einstein tensor by $cal(G)$. For the angular section $P$ and the radial section $W$ one has]

#numberedeq("512")[$ P & = R^(- 2) + u^2 - b^2 \, #h(2em) W = h u - X b - b^2 \,\ B & = "diag" \( P \, W \, W \) \,\ m & = cal(G)_(T T) = P + 2 W \, #h(2em) v = 4 / 5 \( P - W \)^2 . $]

#strong[First step.] Use unit angular vectors $Y \, Z$. The metric gives intrinsic block $"diag" \( R^(- 2) - b^2 \, - X b - b^2 \, - X b - b^2 \)$. Substitute $H = "diag" \( h \, u \, u \)$ in (403) and use (458). We check the contraction including the time components next.
]

#pagebreak()

// F.54　Curvature contraction with mixed entries retained
#sheet(12.11pt,8.97pt,12.57pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.54　Curvature contraction with mixed entries retained
]
In the orthonormal frame of (511) we have $nabla_T T = alpha X$ and $nabla_X T = h X$. For $D = Y \, Z$ we have $nabla_D T = u D$ and $nabla_D X = b D$. The angular connection coefficient is $cot theta \/ R$. The remaining entries follow from metric compatibility, absence of torsion and the frame definitions.

#numberedeq("513")[$ D_0 & = T h + h^2 - X alpha - alpha^2 \, & D_1 & = T u + u^2 - alpha b \,\ J_T & = T b + u b - alpha u \, & J_X & = X u + b u - h b . $]

#strong[Proof of Theorem 151 continued.] Apply $cal(R) \( i \, j \) k = nabla_i nabla_j k - nabla_j nabla_i k - nabla_(\[ i \, j \]) k$ to each frame triple and contract the first and last indices. The scalar curvature is $2 D_0 + 4 D_1 + 4 W + 2 P$, giving

#numberedeq("514")[$ cal(G)_(T T) & = P + 2 W \, & cal(G)_(X X) & = - 2 D_1 - P \,\ cal(G)_(T X) & = - 2 J_T \, & cal(G)_(X T) & = - 2 J_X \,\ cal(G)_(Y Y) & = cal(G)_(Z Z) = - D_0 - D_1 - W . $]

Other entries vanish. For one radius field the commutator makes the two $J$ quantities equal. Keeping them separate until now tests each derivative sign individually. Lean checks the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Einstein.lean#L23")[frame contraction] component by component. An independent symbolic calculation starts with the coordinate metric, constructs its connection and curvature, then returns to the frame.

== F.55　Calibrating a sphere with a dilute uniform source
Fix $R$. An instrument takes a signed angular curvature signal $s$ and returns $f_R \( s \)$. Stack two known signals and measure the slope in the dilute homogeneous source limit. Stacking occurs at the comparator and requires no superposition of spacetimes.

#numberedeq("515")[$ f_R \( x + y \) & = f_R \( x \) + f_R \( y \) \,\ frac(d, d rho) f_R \( 8 pi G rho \/ 3 \)\|_(rho = 0) & = 4 pi R^3 \/ 3 . $]

#statement[#strong[Theorem 152 (Angular calibration and Misner--Sharp mass).] For $G > 0$ the unique reading passing both tests is]

#numberedeq("516")[$ M = f_R \( P \) = frac(R^3 P, 2 G) = frac(R, 2 G) \( 1 + U^2 - q^2 \) \, #h(2em) U = T R \, quad q = X R . $]

#strong[Proof.] The slope test makes $f_R$ differentiable at zero with derivative $R^3 \/ \( 2 G \)$. Additivity transports the same derivative to every point and gives $f_R \( 0 \) = 0$. The mean value theorem fixes the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/BallScale.lean#L41")[unique linear function]. Substitution of (512) identifies the standard spherical mass \[12,13\].

Recover the angular minor with the first seven offsets of Theorem 108 and add intrinsic angular curvature to get $P$. Opposite biases separately give $cal(G)_(T T)$. #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/BallRead.lean#L62")[Both readings] can start from one conserved reference. Uniqueness here depends on (515).
]

#pagebreak()

// F.56　Two mass derivatives without an asymptotic boundary
#sheet(11.55pt,6.94pt,9.8pt)[
#show math.equation.where(block:true):set text(size:12.6pt, fill:deep)
#show math.equation.where(block:true):set block(above:9pt,below:9pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:9pt,below:9pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:10pt,below:10pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:6.1pt)
  #t]
== F.56　Two mass derivatives without an asymptotic boundary
#statement[#strong[Theorem 153 (Normal-frame invariance and local power).] At a fixed geometric sphere the mass is invariant under radial Lorentz frame changes and reversal of the spatial normal. Its two derivatives are]

#numberedeq("517")[$ T M & = frac(R^2, 2 G) #scale(x: 120%, y: 120%)[\(] q cal(G)_(T X) - U cal(G)_(X X) #scale(x: 120%, y: 120%)[\)] \,\ X M & = frac(R^2, 2 G) #scale(x: 120%, y: 120%)[\(] q cal(G)_(T T) - U cal(G)_(X T) #scale(x: 120%, y: 120%)[\)] . $]

#strong[Proof.] For $c^2 - d^2 = 1$ the transformed derivatives are $\( c U + d q \, plus.minus \( d U + c q \) \)$. Their squared difference is #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Boost.lean#L36")[unchanged]. Differentiate (516), using

#numberedeq("518")[$ T P & = - 2 u \/ R^2 + 2 u T u - 2 b T b \,\ X P & = - 2 b \/ R^2 + 2 u X u - 2 b X b . $]

Collect $3 u P + T P$ and $3 b P + X P$ using (514) to obtain (517). No mass balance law is assumed. With vanishing radial energy transport let $P_r$ be effective radial pressure by the Einstein equation. Then

#numberedeq("519")[$ T M = - 4 pi R^2 U P_r . $]

On a marked static interval $u = T b = 0$ and the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ShellLaw.lean#L86")[angular reading is constant]. A momentarily stationary radius gives only $u = 0$. With transport present this alone does not yield the static conclusion.

== F.57　When a shell integral matches its outer sphere
#statement[#strong[Theorem 154 (Agreement of shells and sphere).] On a fixed slice use proper distance $ell$ from a centre with $R \( 0 \) = 0$ to $ell = L > 0$. Assume positive interior radius, the indicated derivatives and $cal(G)_(X T) = 0$. Require continuous mass through both endpoints with zero central limit and an integrable shell reading. Then]

#numberedeq("520")[$ integral_0^L 4 pi R^2 q thin frac(cal(G)_(T T), 8 pi G) thin d ell = f_(R \( L \)) \( P \( L \) \) \, #h(2em) q = X R . $]

#strong[Proof.] Recover the signed $cal(G)_(T T)$ with the two unit biases in (438). Multiplication by the geometric weight yields the radial derivative in (517). Integrate and use (516). The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ShellLaw.lean#L61")[proof of agreement] allows singular frame coefficients at the centre.

#statement[#strong[Theorem 155 (Unique shell weight on a round three-sphere).] Matching every angular radius on a round three-sphere forces any continuous weight depending only on $q$ to equal $q$ itself.]

#numberedeq("521")[$ integral_0^alpha 3 sin^2 x thin w \( cos x \) thin d x = sin^3 alpha quad \( 0 lt.eq alpha lt.eq pi \) . $]

#strong[Proof.] Differentiate on the interior and extend by continuity to get $w \( q \) = q$. Direct integration proves sufficiency. Beyond the equator the weight is negative. The entire sphere integrates to zero, distinguishing signed shell mass from a positive volume calibration.
]

#pagebreak()

// F.58　Two readings on the same static star
#sheet(11.55pt,7.4pt,9.81pt)[
#show math.equation.where(block:true):set text(size:12.6pt, fill:deep)
#show math.equation.where(block:true):set block(above:9pt,below:9pt,breakable:false)
#let numberedeq(n,t)=block(width:100%,breakable:false,above:9pt,below:9pt)[
  #place(right+horizon,dx:1pt)[#text(font:bodyface,size:10.9pt,fill:gray)[(#n)]]
  #align(center)[#t]]
#let statement(t)=block(width:100%,above:10pt,below:10pt,inset:(x:10pt,y:7pt),
  fill:pale,stroke:(left:1.6pt+teal),breakable:false)[
  #set par(leading:6.1pt)
  #t]
== F.58　Two readings on the same static star
Take a uniform-density star of radius $R$. Put $c > 0$, $x = c R^2 lt.eq 3 \/ 4$, $m_0 = c R^3 \/ 2$ and $s = sqrt(1 - x)$. Use areal coordinate $r$ and set $q = 1 \/ A$. Choose the interior and exterior metrics by

#numberedeq("522")[$ r lt.eq R \, quad q & = sqrt(1 - c r^2) \, #h(2em) N = \( 3 s - q \) \/ 2 \,\ r gt.eq R \, quad q & = N = sqrt(1 - 2 m_0 \/ r) . $]

#statement[#strong[Theorem 156 (Exact static source and vacuum exterior).] The interior obeys the dominant energy condition and the exterior is Ricci flat. Every exterior sphere has calibrated mass $M = m_0 \/ G$.]

#numberedeq("523")[$ 8 pi G rho & = 3 c \, quad 8 pi G P_r = 3 c frac(q - s, 3 s - q) \, quad B_(upright(i n)) = c I_3 \,\ B_(upright(o u t)) & = m_0 / r^3 "diag" \( 2 \, - 1 \, - 1 \) . $]

#strong[Proof.] In each region compute $X = q partial_r$, $alpha = q N' \/ N$ and $b = q \/ r$ and substitute (522) in (514). All three interior pressures agree. The bounds $1 \/ 2 lt.eq s lt.eq q lt.eq 1$ imply $0 lt.eq P_r lt.eq rho$. At the surface pressure vanishes and $q \, N \, alpha$ #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Star.lean#L58")[agree from both sides], matching the induced metric and extrinsic curvature. Equation (516) with the exterior $q$ gives the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/StarField.lean#L91")[stellar mass].

This uses the classical constant-density solution \[49\]. Density may jump at the surface. Equation (523) gives one-sided limits there.

== F.59　A strict obstruction from binding energy
#statement[#strong[Theorem 157 (The interior already exceeds the exterior mass).] For the star of Theorem 156 any proper-volume additive assignment agreeing with the positive isotropic local standard and adding a nonnegative exterior exceeds $M$, regardless of how strongly it suppresses distant curvature.]

#numberedeq("524")[$ E_(upright(c o r e)) & = integral_0^R frac(3 c r^2, 2 G q) thin d r gt.eq \( 1 + 3 x \/ 10 \) M \,\ integral_0^R q thin frac(3 c r^2, 2 G q) thin d r & = M . $]

#strong[Proof.] Since $B_(upright(i n)) = c I_3$ the local standard gives $3 c \/ \( 8 pi G \)$. Multiply by proper volume. For $0 lt.eq y < 1$, squaring or convexity gives

#numberedeq("525")[$ \( 1 - y \)^(- 1 \/ 2) gt.eq 1 + y \/ 2 \, #h(2em) y = c r^2 . $]

Integrating the $r^2$ and $r^4$ terms gives the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Binding.lean#L78")[strict excess]. In the other integral $q$ cancels the proper-volume factor. With $G = R = 1$ and $c = 1 \/ 2$ the sphere mass is $1 \/ 4$, while the interior reads at least $23 \/ 80$.

This compares proper energy with gravitational mass. It does not describe every microscopic binding process by a local negative density. Setting the entire vacuum contribution to zero still leaves a conflict between positive local addition and the spherical standard.
]

#pagebreak()

// F.60　What decay is needed at spatial infinity?
#sheet(12.4pt,9.45pt,13.4pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.60　What decay is needed at spatial infinity?
]
#statement[#strong[Theorem 158 (Exact convergence criterion on arbitrary volume spaces).] For measurable geometric fields use the convention $kappa = v = 0$ implies $v \/ \( kappa + sqrt(v) \) = 0$. Then (450) is finite precisely when]

#numberedeq("526")[$ integral \| m \| thin d mu < oo \, #h(2em) integral frac(v, kappa + sqrt(v)) thin d mu < oo . $]

#strong[Proof.] Put $a = \| m \|$ and $b = v \/ \( kappa + sqrt(v) \)$, so that $0 lt.eq b lt.eq sqrt(v)$ and $v = \( kappa + sqrt(v) \) b$. The upper bound follows from (443) and $R_kappa + a + 2 kappa gt.eq kappa + sqrt(v)$. For the lower bound expand the squares to obtain

#numberedeq("527")[$ 4 \( \( kappa + a \)^2 + v \) & - \( 2 kappa + a + b \)^2\  & = 4 kappa a + 2 a^2 + 2 b^2 + \( a - b \)^2 + 4 b \( sqrt(v) - b \) . $]

This proves the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Tail.lean#L32")[pointwise comparison]

#numberedeq("528")[$ 1 / 2 \( a + b \) lt.eq R_kappa \( m \, v \) lt.eq a + b . $]

Integrate in the extended nonnegative reals. Bias changes the cost of weak trace-free fields. Zero bias requires $sqrt(v)$ integrable. A fixed positive bias on $sqrt(v) lt.eq kappa$ requires $v$ to be integrable. Preservation of distinguishability supplies no upper bound on these spatial integrals.

== F.61　Two tails on the same vacuum exterior
#statement[#strong[Theorem 159 (Finiteness threshold outside a star).] For the star of Theorem 156 take $G > 0$ and $kappa gt.eq 0$. Its exterior proper-volume calibration is finite if and only if $kappa > 0$.]

#numberedeq("529")[$ v = frac(36 m_0^2, 5 r^6) \, #h(2em) J_kappa \( r \) = frac(r^2, 2 G q) (sqrt(kappa^2 + v) - kappa) . $]

#strong[Proof.] The exterior trace vanishes. Equation (523) gives (529). Since $1 \/ 2 lt.eq q lt.eq 1$, taking the square root directly or rationalizing gives

#numberedeq("530")[$ J_0 \( r \) gt.eq frac(m_0, G r) \, #h(2em) 0 lt.eq J_kappa \( r \) lt.eq frac(36 m_0^2, 5 G kappa r^4) quad \( kappa > 0 \) . $]

From $R$ to infinity the first comparison integral diverges logarithmically. The second converges. This #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Infinity.lean#L56")[result] uses only exterior curvature and assumes no finite total.

Take $m_0 = 1 \/ 4$, $kappa = 1$ and $G = R = 1$. Equation (530) bounds the full exterior by $3 \/ 20$. Yet Theorem 157 rules out agreement with the sphere mass even with a zero exterior reading.
]

#pagebreak()

// F.62　Two independent tests on a star
#sheet(12.4pt,9.45pt,13.4pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.62　Two independent tests on a star
]
#graphic("figures/intrinsic-star.svg")[Figure 34　Left, accumulated proper energy and weighted shells compared with sphere mass inside the star. Right, cost per unit radius for the same vacuum exterior on logarithmic axes.]

Figure 34 uses the values in Theorem 157. The vertical gap at $r = R$ on the left is already determined inside the material. On the right a positive bias changes the weak-field response. Extending the range increases the discrepancy between the two calibrations.

#strong[How to falsify a proposal.] Requiring every exterior sphere to give the same mass rules out any net excess from the vacuum by test (520). Another requirement might assign strictly positive volume weight to tides in every direction. Then nonzero vacuum sections add to the reading. The same original signals can discriminate between these requirements.

== F.63　Zero flux permits infinity or zero
#statement[#strong[Theorem 160 (Product and flat spaces).] Let space be the static product $bb(R) times S^2 \( R \)$ with $R > 0$ and spacetime metric $- d t^2 + d z^2 + R^2 d Omega^2$. On each constant-time slice every scan passing the volume tests gives infinity. On a static flat three-torus the same calibration is identically zero.]

#numberedeq("531")[$ cal(G) = R^(- 2) "diag" \( 1 \, - 1 \, 0 \, 0 \) \, #h(2em) H = 0 \, #h(2em) B = R^(- 2) "diag" \( 1 \, 0 \, 0 \) . $]

#strong[Proof.] In (514) the sphere radius is constant and the flat two-dimensional factor has zero connection coefficients in this frame. Only the sphere section remains. The dominant energy condition holds, axial pressure equals minus the energy density and energy flux through each cross section is zero. The reading per unit proper length is

#numberedeq("532")[$ lambda_kappa = 4 pi R^2 thin frac(R_kappa \( R^(- 2) \, 4 \/ \( 5 R^4 \) \), 8 pi G) > 0 . $]

Integration over the line #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Cylinder.lean#L55")[diverges]. In a flat static space $B$ vanishes, giving the second result. Both cases allow the same nonzero reference. If an entire universe with no external input counts as isolated, conservation alone guarantees neither finiteness nor strict positivity here.
]

#pagebreak()

// F.64　Scanning a slice and changing the slice
#sheet(12.4pt,9.45pt,13.4pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.64　Scanning a slice and changing the slice
]
Compactify the axis of (531) with period $2 pi$. Space is now closed. Change the time label and the events sampled by setting

#numberedeq("533")[$ t = tau + 1 / 2 sin tau sin z \, #h(2em) u = partial_z t = 1 / 2 sin tau cos z . $]

#statement[#strong[Theorem 161 (Two finite readings in one spacetime).] These graphs form a smooth spacelike foliation. Despite a constant reading per unit proper length, a complete scan of each leaf yields]

#numberedeq("534")[$ E_kappa \( tau \) = lambda_kappa #h(-1em) integral_0^(2 pi) #h(-1em) sqrt(1 - u^2) thin d z \, quad 0 < E_kappa \( pi \/ 2 \) lt.eq 15 / 16 E_kappa \( 0 \) . $]

#strong[Proof.] We have $\| u \| lt.eq 1 \/ 2$, $partial_tau t gt.eq 1 \/ 2$ and bounded $t - tau$, so the time map at every axial coordinate is #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Leaves.lean#L58")[bijective]. The new normal is a boost in the flat factor. The sphere radius stays fixed. Only the axial rate can be nonzero, so all second minors vanish and (532) is unchanged.

Integrate using $1 - u^2 lt.eq sqrt(1 - u^2) lt.eq 1 - u^2 \/ 2$ and $integral_0^(2 pi) cos^2 z thin d z = pi$. Theorem 123 compares samples of one geometric slice. Proper axial length changes in the new foliation, keeping (534) consistent with the static theorem.

== F.65　Ten balls rule out exact agreement in a closed universe
On a round three-sphere put $R = a sin alpha$. Then $q = cos alpha$ and $U = u sin alpha$. By (516) closed balls about any centre have the same target

#numberedeq("535")[$ M_0 = frac(a \( 1 + u^2 \), 2 G) > 0 \, #h(2em) M \( alpha \) = M_0 sin^3 alpha \, quad 0 < alpha lt.eq pi \/ 2 . $]

#statement[#strong[Theorem 162 (A measurable test with ten closed balls).] If a finite nonnegative measure matches (535) within relative error $delta$ on the following ten balls, then $delta gt.eq 5 \/ 59$.]

#strong[Proof.] Embed the unit three-sphere in Euclidean four-space with coordinates $x_j$. Centre eight caps on the signed axes and take $plus.minus x_j gt.eq sqrt(5) \/ 3$. The angular radii have sine $2 \/ 3$. The caps are disjoint since a squared coordinate of at least $5 \/ 9$ excludes another such coordinate. Opposite signs on the same axis also exclude one another.

Cover the space by two opposite closed hemispheres. No zero-mass assumption on the equator is needed. Combining the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/EightCaps.lean#L80")[bounds] gives

#numberedeq("536")[$ 8 \( 1 - delta \) \( 2 \/ 3 \)^3 M_0 lt.eq mu \( S^3 \) lt.eq 2 \( 1 + delta \) M_0 . $]

Rearrangement gives the bound. This finite list alone excludes an exactly additive positive assignment even with nonuniform weights.
]

#pagebreak()

// F.66　An angular law from four-dimensional volume
#sheet(11.58pt,8.11pt,11.07pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.66　An angular law from four-dimensional volume
]
To find the least possible error divide masses by $M_0$ and let $mu$ denote a competing measure in these units. Sample $w$ uniformly in the solid unit four-ball and denote the law of $w \/ norm(w)$ by $sigma$. Assign any direction at the origin.

#statement[#strong[Theorem 163 (Closed-ball volume fraction at every centre).] Write $C \( x \, alpha \) = { y : x dot.op y gt.eq cos alpha }$. For any unit vector $x$ and radius in (535),]

#numberedeq("537")[$ sigma \( C \( x \, alpha \) \) = F \( alpha \) = frac(alpha - sin alpha cos alpha, pi) . $]

#strong[Proof.] An orthogonal reflection preserves volume and moves the centre to the first axis. Slice along its coordinate $s$ and cancel the unit three-ball volume. The integral over the full ball is $3 pi \/ 8$. The cone wall limits the first sections and the ball wall the remaining ones, giving numerator

#numberedeq("538")[$ integral_0^(cos alpha) #h(-1em) \( s tan alpha \)^3 thin d s + integral_(cos alpha)^1 \( 1 - s^2 \)^(3 \/ 2) thin d s = 3 / 4 integral_0^alpha sin^2 t thin d t . $]

At a hemisphere omit the first term. Put $s = cos t$ in the second integral and integrate by parts to cancel the first term. Division gives the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Sky.lean#L39")[formula] from Euclidean volume.

== F.67　Averaging over centres with arbitrary mass distributions
#statement[#strong[Theorem 164 (Necessary constraint for every finite competitor).] Let $mu$ be any finite nonnegative Borel measure. Suppose that for every centre and every radius in (535)]

#numberedeq("539")[$ lr(|frac(mu \( C \( x \, alpha \) \), sin^3 alpha) - 1|) lt.eq delta . $]

Then the total $W = mu \( S^3 \)$ satisfies

#numberedeq("540")[$ frac(3 pi, 2) \( 1 - delta \) lt.eq W lt.eq 2 \( 1 + delta \) . $]

#strong[Proof.] Integrate over centres against $sigma$. The incidence set is closed, the indicator bounded and both measures finite, so integration order may be exchanged. By $x dot.op y = y dot.op x$ and (537),

#numberedeq("541")[$ integral mu \( C \( x \, alpha \) \) thin d sigma \( x \) = W F \( alpha \) . $]

Hemispheres give the upper bound. For small angles use $\[ 0 \, alpha \]$ and $cos alpha lt.eq cos t lt.eq 1$ to bound the integral weighted by $sin^2 t$, giving

#numberedeq("542")[$ cos alpha thin F \( alpha \) lt.eq frac(2, 3 pi) sin^3 alpha lt.eq F \( alpha \) . $]

Sending the angular radius to zero yields the lower bound. No uniformity or density assumption on $mu$ was used.
]

#pagebreak()

// F.68　The least possible worst-case error
#sheet(12.4pt,9.45pt,13.4pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.68　The least possible worst-case error
]
#statement[#strong[Theorem 165 (Sharp minimax value).] Among all finite nonnegative Borel measures the least tolerance in (539) and an attaining distribution are]

#numberedeq("543")[$ delta_(*) = frac(3 pi - 4, 3 pi + 4) \, #h(2em) mu_(*) = W_(*) sigma \, #h(2em) W_(*) = frac(12 pi, 3 pi + 4) . $]

#strong[Proof.] Nonemptiness of (540) requires $delta gt.eq delta_(*)$. At equality its endpoints both equal $W_(*)$. Attainment requires ruling out larger errors at intermediate radii.

#numberedeq("544")[$ frac(2, 3 pi) lt.eq frac(F \( alpha \), sin^3 alpha) lt.eq 1 / 2 . $]

For the lower bound use (542). For the upper put $g \( alpha \) = 1 / 2 sin^3 alpha - F \( alpha \)$. Its endpoint values vanish and its derivative is $sin^2 alpha \( 3 cos alpha \/ 2 - 2 \/ pi \)$. The parenthesis changes sign once from positive to negative, hence $g gt.eq 0$. Multiplying (544) by $W_(*)$ gives endpoints $1 - delta_(*)$ and $1 + delta_(*)$, proving the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Sky.lean#L60")[minimax claim].

Optimality refers to the specified experiment. Absolute errors, a finite list of radii or weights that depend on the chosen centre lead to different problems.

== F.69　Why singular distributions cannot help
#statement[#strong[Theorem 166 (Uniqueness and stability of the optimum).] Assume (539) with $delta lt.eq 1$ and put $c_delta = 3 pi \( 1 - delta \) \/ 2$. Every Borel set $A$ then satisfies]

#numberedeq("545")[$ 0 lt.eq mu \( A \) - c_delta sigma \( A \) lt.eq frac(3 pi + 4, 2) \( delta - delta_(*) \) . $]

#strong[Proof.] Let $U$ be open and $K$ a compact subset. All sufficiently small balls centred in $K$ lie in $U$. Restrict $mu$ to $U$ and apply the average (541), retaining only these centres for the lower bound. Thus

#numberedeq("546")[$ mu \( U \) F \( alpha \) gt.eq sigma \( K \) \( 1 - delta \) sin^3 alpha . $]

By (542) let the radius decrease to zero to get $mu \( U \) gt.eq c_delta sigma \( K \)$. Finite Borel measures on compact metric spaces are regular. Take the supremum over compact subsets, then the infimum over open supersets for the lower bound in (545).

Apply the lower bound to the complement and (540) to the whole space for the upper bound. In particular at $delta = delta_(*)$ the remainder vanishes everywhere and $c_delta = W_(*)$, so the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Rigidity.lean#L86")[optimal measure is unique]. Competitors with atoms or singular components were allowed.
]

#pagebreak()

// F.70　Three calibrations in a closed universe
#sheet(12.2pt,9.13pt,12.84pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.70　Three calibrations in a closed universe
]
#graphic("figures/intrinsic-caps.svg")[Figure 35　Signed relative errors for different total weights on the same round three-sphere. From the small-ball limit to the hemisphere, the optimum balances opposite endpoint errors.]

#strong[Local density.] Equation (462) gives $W = 3 pi \/ 2$. The small-ball error vanishes in the limit and the hemisphere error is $3 pi \/ 4 - 1$. #strong[Hemisphere match.] Taking $W = 2$ gives exact hemispheres but a limiting signed error $4 \/ \( 3 pi \) - 1$ for small balls. #strong[Minimax.] Theorem 165 gives the third curve.

Each distribution is proportional to $sigma$ and each total varies as $a \( 1 + u^2 \)$. All are constant when every directional scale is fixed. Their absolute values differ. The same closed universe thus tests whether conservation can select a unique energy.

== F.71　Do nonlinear data at a single point suffice?
Theorem 157 concerns local additive calibration. Change the experiment and use a small vacuum neighbourhood to estimate one spherical mass. Can the neighbourhood shrink to just the values of $C \, H$ at a point?

#statement[#strong[Theorem 167 (Exact degeneracy of static exteriors).] Set $G = 1$. Even knowing that the star belongs to the constant-density family of Theorem 156, no function of the two point tensors returns the stellar mass in every vacuum exterior.]

#numberedeq("547")[$ \( c_1 \, R_1 \, r_1 \) & = \( 1 \/ 8 \, 1 \, 2 \) \, & M_1 & = 1 \/ 16 \,\ \( c_2 \, R_2 \, r_2 \) & = \( 1 \/ 8 \, 2 \, 4 \) \, & M_2 & = 1 \/ 2 . $]

#strong[Proof.] The compactnesses are $1 \/ 8$ and $1 \/ 2$. At each specified vacuum point take the radial direction first in the orthonormal frame. Equation (523) gives

#numberedeq("548")[$ H_1 = H_2 = 0 \, quad C_1 = C_2 = 1 / 128 "diag" \( 2 \, - 1 \, - 1 \) . $]

Thus repeated trials of (405) or (438) at any common settings with the same reference give identical data. Equal inputs cannot yield these two different masses, a #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Twins.lean#L42")[contradiction]. One may still measure area, radial distance or derivatives separately.
]

#pagebreak()

// F.72　Areal radius from neighbouring gains
#sheet(12.4pt,9.45pt,13.4pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.72　Areal radius from neighbouring gains
]
Assume the four components of $cal(G)$ in the two-dimensional normal plane vanish at the measured sphere. Ricci flatness suffices. Use the angular plane of the symmetry orbits with signed sectional curvature $P$. Write $p_t = T P$ and $p_x = X P$. Here $R$ is the local areal radius.

#statement[#strong[Theorem 168 (Spherical mass from three numbers).] For $P eq.not 0$ these data recover radius and mass, independently of radial boosts and orientation.]

#numberedeq("549")[$ D = P + frac(p_x^2 - p_t^2, 9 P^2) \, #h(2em) R = D^(- 1 \/ 2) \, #h(2em) M = frac(P, 2 G D^(3 \/ 2)) . $]

#strong[Proof.] From (512) we have $W = - P \/ 2$ and $v = 9 P^2 \/ 5$. Substitute the remaining components of (514) and differentiate the angular curvature to get

#numberedeq("550")[$ p_t = - 3 u P \, #h(2em) p_x = - 3 b P \, #h(2em) D = P + b^2 - u^2 = R^(- 2) . $]

Equation (516) now gives the mass. The signed difference of derivative squares is frame invariant. At $P = 0$ return zero mass directly, without inferring a radius from (549). Neither staticity nor a vanishing mass derivative was assumed.

== F.73　From the conserved reference to three measurements
#strong[Experiment.] At the event take local curves along $T$ and $X$, with proper time or proper radial distance as their parameters there. They meet at parameter zero. Nearby measurements need not all be in vacuum. Recover $P$ by (401), (407) and the independently measured intrinsic angular section. Take differences of the decoded sections.

#statement[#strong[Theorem 169 (Derivative readout on local probes).] Let $hat(P)_gamma \( s \)$ be the decoded value along a probe, referenced to a common pair of distinguishable preparations. Assume conservation of this positive reference, differentiability of the frame data at the intersection and derivatives aligned with the two frame directions. Then]

#numberedeq("551")[$ hat(P)_T \( 0 \) = P \, #h(2em) hat(P)'_T \( 0 \) = p_t \, #h(2em) hat(P)'_X \( 0 \) = p_x . $]

#strong[Proof.] Theorem 108 gives equality at every probe point, without differentiability of the individual gains. Along either probe write $R' = a R$. Differentiating (512) gives

#numberedeq("552")[$ hat(P)'_gamma = - 2 a \/ R^2 + 2 u u' - 2 b b' . $]

Take $a = u \, b$ in turn to get (551). Under Theorem 168 substitution into (549) #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Sounding.lean#L93")[returns sphere mass]. Local mass measurements with curvature invariants have precedents \[50\]. Here the question is how the gain experiments supply the required data.
]

#pagebreak()

// F.74　Conservation along arbitrary paths in vacuum
#sheet(12.4pt,9.45pt,13.4pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.74　Conservation along arbitrary paths in vacuum
]
#statement[#strong[Theorem 170 (A mass identity across slices).] In a spherical region suppose every event satisfies the normal-plane field conditions of Theorem 168. Assume a path of the kind specified below connects any two events. Their readings (549) coincide with the zero-section convention of Theorem 168.]

On a connected open parameter interval let the normal component of the tangent be $A T + B X$. Here $A \, B$ are scalar coefficients unrelated to the earlier tensor notation. Angular motion leaves the scalars unchanged. Require only the kinematics of three geometric quantities

#numberedeq("553")[$ R' = \( A u + B b \) R \, #h(2em) u' = A T u + B X u \, #h(2em) b' = A T b + B X b . $]

#strong[Proof.] Split (552) by direction and apply (550). This gives $P' = - 3 \( A u + B b \) P$ even at zero section. By the product rule

#numberedeq("554")[$ frac(d, d s) frac(R^3 P, 2 G) = frac(R^3, 2 G) #scale(x: 120%, y: 120%)[\(] 3 \( A u + B b \) P + P' #scale(x: 120%, y: 120%)[\)] = 0 . $]

The mean value theorem gives #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/VacuumPath.lean#L70")[agreement between the events]. No division by radial speed, time speed or Lorentz norm of the gradient occurred. Zero or null gradients are allowed. With matter crossing the region the source terms in (517) must be checked.

== F.75　When even the survey weights can vary
#statement[#strong[Theorem 171 (Gravitational mass by any probability survey in the region).] Assume the device hypotheses of Theorem 111, zero external forcing and a distinguishable pair of history preparations. In the region of Theorem 170 perform the experiment of Theorem 169 at each selected event. With visit label $y$, any probability law $nu$ and local reading $hat(M) \( y \)$, equip an arbitrary reference sphere $x$ with a comparator passing (515). Then]

#numberedeq("555")[$ integral hat(M) \( y \) thin d nu \( y \) = f_(R \( x \)) \( P \( x \) \) = frac(R \( x \)^3 P \( x \), 2 G) . $]

#strong[Proof.] Theorem 111 gives identification of history states. The reference step in Theorem 125 supplies one $i > 0$ on every probe even with different acquisition times. Equation (551) and Theorem 168 give the local sphere mass. By Theorem 170 the integrand is constant. Probability integration preserves it. Theorem 152 #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/VacuumScan.lean#L71")[completes the chain].

Every sample estimates one quantity. In contrast, (450) adds local contributions by volume. Even a point distribution works here, though the event still requires local probes. Outside the star of Theorem 156, (555) recovers its full gravitational mass. A general closed universe need not contain such a vacuum region.
]

#pagebreak()

// F.76　Choosing a reference curvature from the recovered radius
#sheet(12.4pt,9.45pt,13.4pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.76　Choosing a reference curvature from the recovered radius
]
Theorems 122 and 159 leave a question. Can the stellar volume tail be controlled without an external fixed length? On this vacuum exterior it can. Use the three numbers in (549) to set the instrument.

#statement[#strong[Theorem 172 (Covariance and integrability with local bias).] Fix dimensionless $d > 0$ and choose $kappa = d D$. Under a similarity of the sample the bias automatically scales as curvature. On the exterior of Theorem 156 the bias equals $d \/ r^2$ and]

#numberedeq("556")[$ 0 lt.eq J_(d \/ r^2) \( r \) lt.eq frac(36 m_0^2, 5 G d thin r^2) \, #h(2em) integral_R^oo J_(d \/ r^2) \( r \) thin d r < oo . $]

#strong[Proof.] If lengths scale by $1 \/ b$ with $b > 0$, (549) gives

#numberedeq("557")[$ D \( b^2 P \, b^3 p_t \, b^3 p_x \) = b^2 D \( P \, p_t \, p_x \) . $]

Equation (444) gives covariance of the response. Substitute the local bias at each radius into (530) and compare with an integrable function for #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Adaptive.lean#L63")[\(556)]. This varies the bias with position, outside the fixed-bias hypothesis of Theorem 122.

The dimensionless factor remains a choice. This gives convergence for these exteriors and leaves the interior excess in Theorem 157 intact.

== F.77　Exactness and stability of three readings
#statement[#strong[Theorem 173 (Unbounded mass at any positive absolute noise).] Give each of $P \, p_t \, p_x$ a positive absolute error allowance. In the absence of an independent distance or mass range a report of three zeros is compatible with arbitrarily large stellar mass. Every real estimator has unbounded worst-case absolute error.]

#strong[Proof.] In fixed numerical units choose $epsilon > 0$ no larger than any tolerance. Set $G = 1$. Take stellar radius $R$, choose $c = 1 \/ \( 2 R^2 \)$ and measure at $r = 2 R$. Compactness stays one half. Equations (523) and (550) yield

#numberedeq("558")[$ M = R \/ 4 \, #h(2em) P = frac(1, 16 R^2) \, #h(2em) p_t = 0 \, #h(2em) p_x = - frac(3 q, 32 R^3) . $]

For any desired lower bound $L$ choose $R > max \( 1 \, 4 L \, 1 \/ epsilon \)$. Since $0 < q lt.eq 1$, all absolute signals fall below tolerance while the true mass exceeds $L$. Taking the lower bound past the estimate at the zero report plus any proposed error gives the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Distant.lean#L83")[claim].

The centres are regular and the observing distance grows with the stars. Fixing a star and a bounded observing region changes the problem.
]

#pagebreak()

// F.78　Optimal report for independent intervals
#sheet(12.4pt,9.45pt,13.4pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.78　Optimal report for independent intervals
]
Consider a different instrument specification. It gives two closed intervals $P in \[ p_(-) \, p_(+) \]$ and $D in \[ d_(-) \, d_(+) \]$ with $0 < p_(-) lt.eq p_(+)$ and $2 p_(+) lt.eq d_(-) lt.eq d_(+)$. Here the combination in (549) has been calibrated. Absolute tolerances in Theorem 173 do not directly imply this specification.

#statement[#strong[Theorem 174 (Attainable error bounds on regular stars).] Given only those intervals, the smallest enclosing mass interval in the vacuum exteriors of Theorem 156 is]

#numberedeq("559")[$ M_(-) = frac(p_(-), 2 G d_(+)^(3 \/ 2)) \, #h(2em) M_(+) = frac(p_(+), 2 G d_(-)^(3 \/ 2)) . $]

#strong[Proof.] Equation (549) gives monotonicity. It remains to realize the corners physically. For any pair $P \, D$ in the rectangle use observation radius, stellar radius and density parameter

#numberedeq("560")[$ r = D^(- 1 \/ 2) \, #h(2em) R = 2 r \/ 3 \, #h(2em) c = 27 P \/ 8 . $]

Since $c R^2 = 3 P \/ \( 2 D \) lt.eq 3 \/ 4$ the star is regular. Equation (523) gives angular section $P$. Thus both endpoints are #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/PriceBand.lean#L35")[attained]. The midpoint uniquely minimizes absolute worst-case error with radius half the width. Any other report lies farther from one endpoint.

== F.79　Measurement precision and gravitational calibration
#graphic("figures/intrinsic-probes.svg")[Figure 36　Left, rising mass and falling angular section and gradient in Theorem 173. Right, independent intervals in Theorem 174. A regular star realizes every point of the rectangle.]

With $G = 1$, $P in \[ 0.08 \, 0.12 \]$ and $D in \[ 0.25 \, 1 \]$, (559) gives $M in \[ 0.04 \, 0.48 \]$. The midpoint is $0.26$ with worst-case error $0.22$. Substituting the two separate midpoints into (549) gives about $0.1012$, with worst-case error about $0.3788$.

#strong[Check.] Mass and section in the plot use fixed units. Construct stars at the two corners with (560), then insert the measured angular section and derivatives into (549). This tests source realization separately from receiver arithmetic.
]

#pagebreak()

// F.80　From a material centre to infinity
#sheet(12.4pt,9.45pt,13.4pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.80　From a material centre to infinity
]
We now connect the finite shell experiment of Theorem 154 to the vacuum reading of Theorem 171. In the spherical metric (511) label spheres by $xi in \( 0 \, oo \)$. The radial spacing is $A thin d xi$ and the lapse is $N$, both positive. Let $j$ denote the local frame data in (512)--(514). The slices can change with time.

#statement[#strong[Theorem 175 (Two derivatives in the measured coordinates).] Write $u = T log R$ and $b = X log R$ for angular rate and radial logarithmic derivative. Put $cal(M) = R^3 P \/ \( 2 G \)$. Kinematic alignment of derivatives of the primitive data in the two frame directions gives]

#numberedeq("561")[$ partial_xi cal(M) & = frac(A R^3, 2 G) \( b cal(G)_(T T) - u cal(G)_(X T) \) = : J \,\ partial_t cal(M) & = frac(N R^3, 2 G) \( b cal(G)_(T X) - u cal(G)_(X X) \) . $]

#strong[Proof.] Use $partial_xi R = A b R$ and $partial_t R = N u R$, differentiate $u \, b$ along the corresponding frame directions and substitute (514). This gives the weighted version of (517). Both the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/LogShell.lean#L50")[radial] and #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/LogShell.lean#L62")[temporal] proofs retain the mixed entries.

Here $cal(M)$ comes from the angular calibration. The whole-body instrument below adds local values of $J$ without a mass supplied at any sphere.

== F.81　Measuring one layer
#statement[#strong[Theorem 176 (Two biases and a local momentum correction).] Let $D_plus.minus = i \/ S_(plus.minus 1) - 1$ be the two readings in (438) with a preserved positive reference. Also measure $X u$ in a spatial neighbourhood. The independent shell readout is]

#numberedeq("562")[$ J = frac(A R^3, 2 G) [b thin frac(D_(+) - D_(-), 4) + 2 u \( X u + b u - h b \)] . $]

Suppose $b gt.eq 0$ and $cal(G)_(T T) gt.eq 0$ and pass either of the following tests at each point. Then $J gt.eq 0$.

#numberedeq("563")[$ cal(G)_(X T) = 0 quad upright("or") quad (\| u \| lt.eq b \, quad \| cal(G)_(X T) \| lt.eq cal(G)_(T T)) . $]

#strong[Proof.] Recover the signed trace using (438). Substituting the mixed component of (514) into (561) gives (562). On the second branch $u cal(G)_(X T) lt.eq \| u \| thin \| cal(G)_(X T) \| lt.eq b cal(G)_(T T)$. The first needs no assumption that the sphere is untrapped and gives

#numberedeq("564")[$ J = 4 pi A R^2 \( X R \) thin frac(cal(G)_(T T), 8 pi G) . $]

The weight comes from differentiating sphere mass and removes precisely the interior excess in (524). The sign conclusion depends on local source tests beyond isolation.
]

#pagebreak()

// F.82　Deriving spatial integrability
#sheet(12.4pt,9.45pt,13.4pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.82　Deriving spatial integrability
]
State the central limits on the rulers themselves. Put $R \( 0 \) = 0$ and require

#numberedeq("565")[$ R arrow.r 0 \, #h(2em) R u arrow.r 0 \, #h(2em) R b arrow.r 1 quad \( xi arrow.b 0 \) . $]

#statement[#strong[Theorem 177 (Finite measurable gravitational mass on a noncompact slice).] Assume the radial conditions of Theorem 175 and the sign hypotheses around (563). Outside a finite label $L > 0$ the Einstein tensor vanishes in the normal plane. Under (565), $J$ is integrable on the entire positive half-line. For any $x > L$ and instrument passing (515),]

#numberedeq("566")[$ E_(upright(s p h)) = integral_0^oo J \( xi \) thin d xi = cal(M) \( x \) = f_(R \( x \)) \( P \( x \) \) < oo . $]

#strong[Proof.] By (516) and (565) the mass extends continuously to zero at the centre. Outside, (561) vanishes. By the mean value theorem $cal(M)$ is constant there with value $cal(M) \( x \)$, giving a finite limit at infinity. The interior derivative is nonnegative. The fundamental theorem for improper integrals with nonnegative derivative gives #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Layer.lean#L136")[integrability] and the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Layer.lean#L142")[identity].

There is no assumption of asymptotic flatness, vanishing curvature at a boundary or a bounded integral. Confinement of the normal source components to a finite label range is substantive.

== F.83　Strict positivity and scan order
#statement[#strong[Theorem 178 (Local criterion for positive mass).] Under Theorem 177 the entire positive half-line satisfies]

#numberedeq("567")[$ 0 lt.eq cal(M) \( xi \) & lt.eq E_(upright(s p h)) \,\ E_(upright(s p h)) > 0 & med arrow.l.r.double med exists thin xi > 0 \, quad J \( xi \) > 0 . $]

#strong[Proof.] The nonnegative derivative and the central limit give a nondecreasing profile constant in the exterior. Zero total forces the profile to vanish throughout and hence its derivative to vanish everywhere. Conversely the absence of any positive layer gives zero integral. A positive value at a point was never assigned positive measure on its own.

#strong[Survey.] The shell reading includes all volume and directional weights. Write $lambda$ for Lebesgue measure on the positive half-line, $z$ for visits and $nu$ for survey weights. Apply (445) to all measurable label sets and use a register satisfying (446). For a measurable shell signal and a preserved positive reference $i$,

#numberedeq("568")[$ z_(*) nu = lambda quad arrow.r.double quad D_nu \( \( hat(J)_i \)_(+) compose z \) = E_(upright(s p h)) < oo . $]

Here $hat(J)_i$ uses (562). Nonnegativity makes clipping ineffective on measured layers. The #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ScanMass.lean#L66")[survey theorem] checks finiteness before conversion to real numbers to prevent a spurious zero.
]

#pagebreak()

// F.84　Conservation with a moving material edge
#sheet(12.4pt,9.45pt,13.4pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.84　Conservation with a moving material edge
]
#statement[#strong[Theorem 179 (Time conservation without one fixed outer shell).] On a connected open time interval impose the geometry and source tests of Theorems 175--177 at every time. For each $t$ assume a neighbourhood $U_t$ and a finite label $L_t > 0$ such that]

#numberedeq("569")[$ cal(G)_(a b) \( s \, xi \) = 0 #h(2em) \( s in U_t \, med xi > L_t \, med a \, b in { T \, X } \) . $]

Then $E_(upright(s p h))$ is constant throughout. The internal directional rates may be nonzero.

#strong[Proof.] Fix any $x > L_t$ in this neighbourhood. For every $s in U_t$, Theorem 177 gives $E_(upright(s p h)) \( s \) = cal(M) \( s \, x \)$ by the radial equation. Independently the time equation in (561) gives

#numberedeq("570")[$ E'_(upright(s p h)) \( t \) = partial_t cal(M) \( t \, x \) = frac(N R^3, 2 G) \( b cal(G)_(T X) - u cal(G)_(X X) \) \( t \, x \) = 0 . $]

The neighbourhood may depend on time. By the mean value theorem the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/SourceMotion.lean#L66")[total agrees throughout]. The edge need not be differentiable and internal pressure need not vanish. The proof specifies neither a timelike Killing vector nor a time unit at infinity.

== F.85　From the gain experiment to the mass of a body
#statement[#strong[Theorem 180 (The complete argument with matter).] Use the region of Theorem 179 with measurable layer signals. Assume the internal response and generation hypotheses of Theorem 111 and zero external input. For two distinguishable history preparations store their measured gain sum $i$ once. At every subsequent time use it in (562) with any tested survey. The reports agree, are finite and match the weak-source calibration at any sphere outside the material range. One strictly positive layer at any time makes every total positive.]

#numberedeq("571")[$ D_(nu_t) \( \( hat(J)_(i \, t) \)_(+) compose z_t \) = E_(upright(s p h)) \( t \) = E_(upright(s p h)) \( s \) = f_(R \( s \, x \)) \( P \( s \, x \) \) . $]

#strong[Proof.] Theorem 111 yields slice identification. The reference step of Theorem 125 gives $i > 0$ and reuse across times, layers and settings. For the first equality apply Theorem 176 and (568), then Theorem 179 for the second and Theorem 177 for the last. Positivity follows from Theorem 178. #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Whole.lean#L57")[One formal statement] combines these hypotheses.

This total includes gravitational effects measured through exterior curvature. A space without a centre or an exterior, or one filled with matter everywhere, needs a separate standard.
]

#pagebreak()

// F.86　One exterior symmetry reading suffices
#sheet(12.4pt,9.45pt,13.4pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.86　One exterior symmetry reading suffices
]
Choose any exterior sphere in Theorem 180. The receiver knows $G$, areal radius $R$ and stored sum $i$. At local $C \, H$ the sender sets $a = 0$ in (437) and transmits only $S$.

#statement[#strong[Theorem 181 (Single-gain formula for total mass).] For measurement time $t$ and any time $s$ in the same interval,]

#numberedeq("572")[$ E_(upright(s p h)) \( s \) = frac(R \( t \, x \)^3, 2 G) sqrt(5 / 9 (frac(i, S \( t \, x \)) - 1)) . $]

#strong[Proof.] By Theorem 168 the exterior has zero trace and $v = 9 P^2 \/ 5$. Equation (438) now gives

#numberedeq("573")[$ i \/ S - 1 = 9 / 5 P^2 \, #h(2em) frac(R^3, 2 G) sqrt(5 / 9 \( i \/ S - 1 \)) = \| cal(M) \| . $]

An isolated vacuum event determines only the absolute value here. With the regular centre and admissible sources Theorem 178 supplies the sign. Theorems 177 and 179 give #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/GainMass.lean#L65")[\(572)]. Neither gradient estimates nor transmission of history labels are required.

Equation (549) infers a radius from derivatives. Equation (572) uses the measured radius directly. Each respects the limitation of Theorem 167.

== F.87　Is conservation of the sum needed here?
#statement[#strong[Theorem 182 (Exact criterion for use of a stored reference).] Keep the physical conditions of Theorem 177 and suspend gain conservation. Take any present experiment with positive sum $I_t = S + O$. At any exterior sphere $S > 0$ and]

#numberedeq("574")[$ R^6 O / S = 36 / 5 thin G^2 E_(upright(s p h))^2 . $]

Transmitting only $S$ and using a stored $i$ in place of the present sum gives the exact residual

#numberedeq("575")[$ R^6 \( i \/ S - 1 \) - 36 / 5 G^2 E_(upright(s p h))^2 = R^6 / S \( i - I_t \) . $]

#strong[Proof.] By (405), $S$ is positive and $O \/ S = I_t \/ S - 1$. Apply (573) with the current reference and then (566) to get (574). Subtraction gives (575). Since $R \, S$ are strictly positive, the left side vanishes #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/RatioLaw.lean#L63")[if and only if] $i = I_t$.

Conservation lets the sender omit one current reading. With both readings the common reference cancels. Equality of physical masses at different times follows from the field equations and exterior conditions. Defining both conserved quantities through the same number would remove the independent check (575).
]

#pagebreak()

// F.88　An expanding dust ball
#sheet(12.4pt,9.45pt,13.4pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.88　An expanding dust ball
]
We test the whole construction on a Lemaître--Tolman--Bondi dust model \[51--53\]. Use $t > 0$, $xi > 0$, unit lapse and angular scale $R$. Choose the dimensionless initial profile

#numberedeq("576")[$ F \( xi \) = cases(delim: "{", xi - 2 / 3 xi^3 + 1 / 5 xi^5 & 0 lt.eq xi lt.eq 1 \,, 8 \/ 15 & xi > 1 .) $]

#statement[#strong[Theorem 183 (Regular noncompact space).] The following geometry satisfies (565). On every positive-time slice $R$ increases strictly to infinity and $A > 0$, so there are no shell crossings.]

#numberedeq("577")[$ w & = \( t + xi^2 \)^(1 \/ 3) \, & u & = frac(2, 3 \( t + xi^2 \)) \,\ R & = F w^2 \, & A & = F' w^2 + 2 xi R u . $]

#strong[Proof.] Inside $F' = \( 1 - xi^2 \)^2$ and the first two derivatives match zero at the edge. Thus $F > 0$ and $F' gt.eq 0$. Direct differentiation gives $partial_xi R = A > 0$ and $partial_t R = u R$. At the centre both $R$ and $u R$ approach zero and $X R = 1$. Outside, $F$ is a positive constant so the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustSignal.lean#L22")[radius is unbounded]. Each slice in the radial coordinate $R$ is Euclidean three-space.

== F.89　Time variation with shear
By (577) the radial and angular logarithmic rates generally differ. Put $h = dot(A) \/ A$ and $b = 1 \/ R$. Dots are proper-time derivatives at fixed label. Primes denote label derivatives.

#numberedeq("578")[$ u' = - 3 xi u^2 \, #h(2em) h = u - frac(3 xi R u^2, A) \, #h(2em) X u = \( h - u \) b \, #h(2em) X b = - b^2 . $]

#statement[#strong[Theorem 184 (Curvature entirely from rate products).] At every positive time and radius,]

#numberedeq("579")[$ dot(u) & = - 3 u^2 \/ 2 \, & dot(h) & = u^2 \/ 2 - h u - h^2 \, & dot(b) & = - u b \,\ C & = 0 \, & H & = "diag" \( h \, u \, u \) \, & B & = "diag" \( u^2 \, h u \, h u \) . $]

#strong[Proof.] Differentiate $w^3 = t + xi^2$. Equation (577) gives $dot(A) = u A - 3 xi R u^2$. Substitution into $X u = u' \/ A$ yields (578). For the derivative of $h$ eliminate $dot(A) \, dot(u) \, dot(R)$ by the preceding identities. Thus (512) has $P = u^2$ and $W = h u$, and the two mixed entries vanish. The second-order match of (576) makes the radial rate differentiable even at the interface.

Outside, $h = - u \/ 2$. Angular lengths increase, radial lengths decrease and the volume log rate is $3 u \/ 2 > 0$. The directional average alone loses these products.
]

#pagebreak()

// F.90　Checking the full field equations
#sheet(12.4pt,9.45pt,13.4pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.90　Checking the full field equations
]
#statement[#strong[Theorem 185 (A pressureless gravitational source).] In this spacetime take $Lambda = 0$. In the orthonormal frame the Einstein tensor is exactly]

#numberedeq("580")[$ cal(G) = "diag" \( 8 pi G rho \, 0 \, 0 \, 0 \) \, #h(2em) 8 pi G rho = u^2 + 2 h u = frac(3 u^2 F' w^2, A) . $]

#strong[Proof.] Substitute (578) and (579) in (514). The time-radial plane gives $dot(h) + h^2 = u^2 \/ 2 - h u$ and the time-angular planes give $dot(u) + u^2 = - u^2 \/ 2$. Their sum with $W$ vanishes. Radial pressure drops out by $- 2 \( dot(u) + u^2 \) - P = 0$. Finally $A \( h - u \) = - 3 xi R u^2$ yields (580).

Density is strictly positive for $0 < xi < 1$ and vanishes for $xi gt.eq 1$. In the exterior $P = u^2 > 0$ so gravitational curvature persists. Changing coordinates by $d R = A thin d xi + u R thin d t$ gives

#numberedeq("581")[$ d s^2 = - d t^2 + \( d R - u R thin d t \)^2 + R^2 d Omega^2 . $]

Since $R$ is twice continuously differentiable in the label and $A > 0$, the local inverse is also twice continuously differentiable at the edge. This explains why higher radial regularity of $A$ in comoving coordinates is unnecessary in the frame calculation.

== F.91　Mass on the entire noncompact slice
#statement[#strong[Theorem 186 (Global reading for the dust ball).] Under the experimental assumptions of Theorem 180 use the solution just given. For any $G > 0$, positive time, tested change of labels and admissible register, the report is finite, strictly positive and given by]

#numberedeq("582")[$ cal(M) \( t \, xi \) = frac(R^3 u^2, 2 G) = frac(2 F \( xi \)^3, 9 G) \, #h(2em) E_(upright(s p h)) \( t \) = frac(1024, 30375 G) . $]

#strong[Proof.] Use $X R = 1$ and (577) for the first identity. Equation (580) then reduces the layer signal in (561) to

#numberedeq("583")[$ J = frac(A R^2, 2 G) \( u^2 + 2 h u \) = frac(2 F^2 F', 3 G) = partial_xi cal(M) . $]

The function is measurable and vanishes at $xi > 1$. Integrate from the centre to any exterior sphere using (576) for the second part of (582). Theorem 180 identifies it with the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustEvery.lean#L51")[full experimental readout]. Finiteness here follows from the support in this solution. There is no artificial wall on the integration domain.

On the entire positive time axis, each fixed $xi > 1$ remains in vacuum. The same exterior shell witnesses the condition at every time. No translation of the history is used.

#strong[Worked example.] Two orthogonal states give a reference of one half. At label 2, from time 4 to 60, the radius quadruples and the gain ratio falls by a factor of 4096. Both readings give (582). The probe has no backreaction. #link("https://github.com/beiyu252/papers/blob/c5795b8d78affe399bc4001d60ac17d00e78d722/symmetry-order/verification/LABORATORY.en.md")[Qubit and dust] · #link("https://github.com/beiyu252/papers/blob/c5795b8d78affe399bc4001d60ac17d00e78d722/symmetry-order/verification/Laboratory.lean")[24 Lean proofs] · #link("https://github.com/beiyu252/papers/blob/c5795b8d78affe399bc4001d60ac17d00e78d722/symmetry-order/verification/LABORATORY.txt")[Run log]
]

#pagebreak()

// F.92　Exchange of the two gains at fixed mass
#sheet(11.68pt,8.28pt,11.36pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.92　Exchange of the two gains at fixed mass
]
#statement[#strong[Theorem 187 (Strict monotonicity of the two gains).] Fix any exterior label $xi > 1$ and the setting of (572). If $i > 0$ is the conserved sum, both angular lengths increase and the radial separation decreases throughout the positive time axis. Symmetry gain increases and order gain decreases, all strictly.]

#numberedeq("584")[$ h = - u \/ 2 \, #h(2em) S = frac(i, 1 + 9 u^4 \/ 5) \, #h(2em) O = i - S . $]

#strong[Proof.] Outside $F' = 0$. Equation (580) gives the first identity. Since $u > 0$ and it decreases strictly with time, (578) fixes the signs of the length changes. Insert $P = u^2$ in (573) and use the gain sum for the remaining identities and the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustSignal.lean#L57")[strict inequalities].

#numberedeq("585")[$ frac(O \( t \, xi \), S \( t \, xi \)) = frac(36, 5 R \( t \, xi \)^6) (1024 / 30375)^2 . $]

This gives a testable prediction. When the areal radius of one exterior shell doubles, the ratio drops to $1 \/ 64$ of its earlier value. Transmitting symmetry alone and using the stored reference in (572) still recovers (582).

== F.93　Three checks on one value
#graphic("figures/intrinsic-dust.svg")[Figure 37　Exterior label 1.1. Left, two rulers relative to their initial values. Right, the two fractions of total gain. Time is logarithmic in both panels.]

Set $G = 1$ and compute the geometry from (577) and (579). For quadrature retain the left expression of (583) to avoid integrating the derivative of the known answer. Repeat with scan parameter $y$ and $xi = y^3$. Independently differentiate the exterior radius in time at $xi = 2$.

#numberedeq("586")[$ integral_0^1 J thin d xi = integral_0^1 3 y^2 J \( t \, y^3 \) thin d y = frac(R \( partial_t R \)^2, 2)\|_(xi = 2) . $]

At $t = 0.1 \, 1 \, 10$ all nine evaluations give $0.0337119341563786$. The calculation uses 70 decimal working digits and checks against the fraction in (582) at tolerance $10^(- 40)$. INTRINSIC.txt records the run. Sampling tests the implementation. Theorems 186 and 187 quantify over all positive real times.
]

#pagebreak()

// F.94　How to test each step from gains to energy
#sheet(12.4pt,9.45pt,13.4pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.94　How to test each step from gains to energy
]
#strong[Identify the preparations.] Equation (405) is measured in reduction of squared prediction loss. Symmetry and order give comparable gains for the same pair of preparations and the same discrimination task. A change of template, marking or reference pair may change either term. This does not assign a task-independent order to each state in isolation.

#strong[Test isolation.] Specify phase variables, observations available on a slice and external ports. Test the instantaneous response and internal operations of Theorems 109 and 111, or the joint output of Theorem 115. Recording only mean power crossing a boundary cannot rule out the histories of Theorem 114 or diagnose the coherent leakage of Theorem 117.

#strong[Test the stored reference separately.] Under Theorem 127 one standard of known calibration, nonzero volume and finite total suffices when tested with every orthogonal pair. A single pair cannot stand in for that family. A zero reported gain makes the division in (401) undefined.

#strong[Choose a physical mass experiment.] The volume test prices local curvature. The sphere test uses a dilute homogeneous source. A vacuum survey repeatedly measures one mass. Compare them on a star using (524), (549) and (555). A fixed multiple of the gain sum would miss all these distinctions.

#strong[Check reference reuse.] Outside a spherical body first transmit symmetry alone, then transmit both gains. Equation (575) assigns the exact discrepancy to reference drift. Even when the two methods agree, conservation needs an independent test of the source and field equations.

== F.95　Scope of the static and dynamical conclusions
#strong[Static case.] With the same normal markings all directional lengths stay fixed everywhere on an open time interval. Theorems 125 and 150 give conservation of the specified readings under their respective hypotheses. Matter may keep moving, as in Theorem 132. A momentarily stationary volume, zero local mean expansion and fixed lengths only after ensemble averaging are all weaker.

#strong[Dynamics.] Equation (458) uses three scales, their three normal logarithmic derivatives and intrinsic spatial curvature. For nonuniform data apply the signals pointwise in (450). Prediction needs evolution of the length field or additional observations that determine the desired quantity. Theorem 134 provides an example on a particular vacuum family. In a fluid check the work term (463). Theorems 180--187 give another prediction for spherical bodies with a vacuum exterior.

#strong[Logical limits.] The readings use no action endpoint term, canonical energy zero, distant light scattering or net gravitational flux. Their values still depend on the standards. Theorems 114, 157, 160, 166 and 173 isolate the roles of branching, binding energy, spatial integrability, positive additivity and finite precision. Other nonlocal standards remain possible. The supplement in F.137 separates mass recovery from conservation along solutions.
]

#pagebreak()

// F.96　Start with two optimized gains
#sheet(12.95pt,10.2pt,13.9pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.96　Start with two optimized gains
]
Each section below quotes a declaration or proof fragment and links to code and measured dependency paths. Compare the two feasible sets for the same task, then see how two shifts cancel the quadratic term.

#excerpt(fs:9.6pt)[
```lean
theorem predictions (C H : Six ℝ) (a : ℝ) :
    let d := (trace3 (gauss C H)+a)^2+spread (gauss C H)
    sym P H (counter C a) = P.I/(1+d) ∧
    ord P H (counter C a) = d * P.I/(1+d) := by
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Nonlinear.lean#L32")[Sum of optimal cofactor gains in one experiment] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3080")[15 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Nonlinear.lean#L40")[Trace and directional spread in the nonlinear gains] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3097")[23 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Sectional.lean#L22")[Rate determinant on an arbitrary two-plane] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L6343")[1 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Shift.lean#L48")[A reflection ambiguity after any one pre-shift] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3122")[5 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Shift.lean#L73")[Two pre-shifts recover an arbitrary signed rate tensor] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3129")[24 paths])

== F.97　Time needed for propagation
Two equal slice states must cross infinitely many scales to reach positive separation. Sum the lower bounds and check that they obstruct the passage in both time directions.

#excerpt(fs:9.6pt)[
```lean
theorem isolated (r : Rates w) (long : ¬ Summable (step w))
    (test : Test w J F) (hx : Motion J F x p) (hy : Motion J F y q)
    (px : ∀ u ∈ J, p u = 0) (py : ∀ u ∈ J, q u = 0)
    (sub : [[s,t]] ⊆ J) (start : x s = y s) : x t = y t :=
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Transit.lean#L80")[A finite-resolution prediction bound from successive crossings] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2878")[3 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/LocalChange.lean#L37")[Bidirectional uniqueness from local perturbations and closed ports] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2883")[6 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/LocalChange.lean#L46")[Uniform Lipschitz response passes the scale tests] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2891")[4 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Sharp.lean#L76")[Exact threshold for the scalar perturbation tests] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2944")[25 paths])
]

#pagebreak()

// F.98　Does a slice identify the preparation?
#sheet(12.95pt,10.2pt,13.9pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.98　Does a slice identify the preparation?
]
Uniqueness of a trajectory, identification of all preparations and prediction from past data are distinct claims. Check the functions and probability laws quantified in each.

#excerpt(fs:9.6pt)[
```lean
theorem faithful (S O : ∀ t, Record t → Record t → ℝ)
    (nil : ∀ t a, S t a a + O t a a = 0)
    (pos : ∀ t a a', a ≠ a' → 0 < S t a a' + O t a a') :
    S s (past b s) (past c s) + O s (past b s) (past c s) <
    S c (past b c) (past c c) + O c (past b c) (past c c) := by
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Instant.lean#L70")[Classical slices determine probability laws on histories] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2897")[11 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Instant.lean#L138")[Closed operator dynamics identify full preparations] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2910")[32 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/BlindPast.lean#L40")[All past jets fail to predict the release time] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2971")[13 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/BlindPast.lean#L46")[A faithful causal discrimination score increases at branching] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L2986")[15 paths])

== F.99　Branching in the same closed space
Both branches share one scalar potential. Check its regularity, compare the experiments before and after release, and locate the failed perturbation test. The field equations are the same on both histories.

#excerpt(fs:9.6pt)[
```lean
theorem obstruction (H K a d : Six ℝ) :
    let P := observe (Point.atPoint (past b s)) (Point.atPoint (past c s))
    let Q := observe (Point.atPoint (past b c)) (Point.atPoint (past c c))
    EinsteinScalar (scale b) (rate b) (field b) (speed b) ∧
    EinsteinScalar (scale c) (rate c) (field c) (speed c) ∧
    (∀ t ≤ s, past b t = past c t) ∧ (∀ x y, |pressure x y| ≤ density x y) ∧
    3 * rate c c ^ 2 < 3 * rate b c ^ 2 ∧ gain P H a = 0 ∧ gain Q K d = 1/2 :=
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/BlindPast.lean#L65")[Smooth histories with one scalar potential and different gains] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3003")[32 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Potential.lean#L33")[Global continuous differentiability of the common potential] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3037")[5 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Phase.lean#L39")[Failure of the divergence test on admissible phase points] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3044")[34 paths])
]

#pagebreak()

// F.100　Cost of an environmental record
#sheet(12.95pt,10.2pt,13.9pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.100　Cost of an environmental record
]
Coherently mixing two outgoing arms tests an off-diagonal entry. One nonvanishing overlap gives a lower bound on loss.

#excerpt(fs:9.6pt)[
```lean
theorem loss_witness (h : ¬ P.Silent) :
    ∃ (u v : Ray E) (i j : I), ⟪(u:E),(v:E)⟫_ℂ = 0 ∧ 0 < ‖⟪P.K i u,P.K j v⟫_ℂ‖ ∧
    (observe (P.output (ray u)) (P.output (ray v))).I ≤
      (observe (ray u) (ray v)).I - ‖⟪P.K i u,P.K j v⟫_ℂ‖^2/2 := by
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Kraus.lean#L84")[Contraction of the optimal quadratic score with finite output ports] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3563")[11 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Multiplex.lean#L35")[Simultaneous reconstruction for finitely many amplitudes] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3576")[9 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/RecoverCP.lean#L38")[Identification with a silent finite register] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3587")[14 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Environment.lean#L48")[A silent register is equivalent to preservation of every optimum] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3603")[33 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Environment.lean#L60")[A quantitative loss witness for a nonsilent environment] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3638")[29 paths])

== F.101　Limits of statistical inversion
A random flip can identify the input through its output statistics while reducing the optimal discrimination gain. Trace the converse test from all orthogonal input pairs to the environment.

#excerpt(fs:9.6pt)[
```lean
theorem reduced (H c : Six ℝ) :
    gain (observe (basisState 0) (basisState 1)) H c = 1/2 ∧
    gain (observe (channel (basisState 0)) (channel (basisState 1))) H c = 1/8 ∧
    ∀ p q : State M, (∀ y : selfAdjoint M, (channel p).ev y = (channel q).ev y) →
      ∀ y : selfAdjoint M, p.ev y = q.ev y := by
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Relay.lean#L64")[Integrated finite-stage readout with finite output ports] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3669")[36 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Operational.lean#L65")[From single and coherent pair intensities to a gravitational readout] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3707")[45 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Environment.lean#L55")[An orthogonal-pair diagnostic for a finite output register] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4664")[32 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Operational.lean#L58")[Necessity of the output intensity test at every time] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4698")[32 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Flip.lean#L67")[Injective qubit statistics with strict loss of the score] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3754")[23 paths])
]

#pagebreak()

// F.102　An arbitrary number of arms
#sheet(12.95pt,10.2pt,13.9pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.102　An arbitrary number of arms
]
The square of the residual operator gives a positive cost difference. An arm-independent norm bound permits extension of the common operator from a linear span.

#excerpt(fs:9.6pt)[
```lean
theorem defect (T : Op E) :
    (P.residual T).adjoint.comp (P.residual T) =
    P.view (star T*T)-star (P.view T)*P.view T := by
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/CompleteSpan.lean#L32")[A bounded estimator for arbitrarily many branches] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3779")[17 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Compression.lean#L26")[The cost defect of an isometric dilation] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3798")[3 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Resolved.lean#L79")[An operational isolation criterion for arbitrarily many output arms] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3803")[32 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ChannelTotal.lean#L62")[From arbitrary arm tests to a total with noncommuting volume] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3837")[41 paths])

== F.103　Agreement of two experiments
Solve the balance condition for a positive scale first. Then compare it with the result of gain division. The inputs are the comparator and the raw reports respectively.

#excerpt(fs:9.6pt)[
```lean
theorem agreement {G k : ℝ} (hg : 0 < G) (hk : 0 ≤ k) {L : Bank}
    (h : Tests L) (C H : Six ℝ) (e : ℝ) :
    pass L G k (gauss C H) e ↔ e = screen P G k i C H := by
  rw [decode P hi law G hk,physical hg hk h]
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Balance.lean#L86")[Uniqueness of the quadratic six-channel load] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3155")[4 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Nonlinear.lean#L64")[Independent balancing agrees with gain inversion] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3161")[32 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/NullTest.lean#L63")[A nonzero spatial curvature block gives a positive cell value] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3195")[17 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/NullTest.lean#L66")[Orthogonal frame changes preserve the cell value] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3214")[11 paths])
]

#pagebreak()

// F.104　Freedom left by one standard
#sheet(12.95pt,10.2pt,13.9pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.104　Freedom left by one standard
]
Isotropic calibration alone leaves a bias undetermined. Test separately the effect of a single anisotropic standard and of requiring scale covariance.

#excerpt(fs:9.6pt)[
```lean
theorem nonunique {G k j : ℝ} (hg : 0 < G) (hj : 0 ≤ j) (hk : j < k)
    (B : Six ℝ) (h : 0 < spread B) :
    instrument square G j ∧ instrument square G k ∧
    (∀ m : ℝ, charge G j m 0 = charge G k m 0) ∧ density G k B < density G j B := by
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Pedestal.lean#L67")[A nonisotropic calibration fixes the bias] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3227")[4 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Similarity.lean#L39")[Volume and bias under a length rescaling] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3233")[1 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Similarity.lean#L47")[Different biases give different gravitational readings] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3236")[24 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Principal.lean#L46")[The integral of a constant cell reading] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4957")[1 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Similarity.lean#L25")[Necessity of zero fixed bias for scale covariance] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4960")[7 paths])

== F.105　Coverage and static conservation
Test the instrument on indicators before approximating arbitrary nonnegative fields. Apply this to flat and corrugated scans. Compare rulers across time only after that test.

#excerpt(fs:9.6pt)[
```lean
theorem two_scans {Z : Type*} [MeasurableSpace Z] {ζ : Measure Z}
    {u : Y → X} {v : Z → X} (hu : Measurable u) (hv : Measurable v)
    (a : covers ν u μ) (b : covers ζ v μ) {d : Register Y} {g : Register Z}
    (hd : Cells ν d) (hg : Cells ζ g) (hf : Measurable f) :
    d (f ∘ u) = g (f ∘ v) := (scan hu a hd hf).trans (scan hv b hg hf).symm
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Cells.lean#L56")[A necessary and sufficient test for all positive scans] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3262")[3 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Cells.lean#L70")[Agreement of two volume-calibrated surveys] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3267")[3 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Complete.lean#L53")[From port tests to the total for fixed marked lengths] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3272")[32 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Corrugated.lean#L77")[Parallel and corrugated scans agree for volume calibration] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3318")[17 paths])
]

#pagebreak()

// F.106　The test at infinity
#sheet(12.95pt,10.2pt,13.9pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.106　The test at infinity
]
A static cylinder repeats one positive signal to infinity. Compare the flat example and the general integrability criterion, distinguishing real from extended nonnegative values.

#excerpt(fs:9.6pt)[
```lean
theorem divergent {R G k : ℝ} (hr : 0 < R) (hg : 0 < G) (hk : 0 ≤ k)
    {d : Register ℝ} (h : Cells volume d) :
    d (fun _ => ENNReal.ofReal (lineCost G k R)) = ⊤ := by
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Convergence.lean#L52")[Exact integrability criterion for the biased volume reading] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3306")[10 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Cylinder.lean#L35")[Dominant source and zero momentum on a static cylinder] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4433")[7 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Cylinder.lean#L55")[Divergence on a noncompact cylinder for every bias] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4442")[22 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Cylinder.lean#L61")[Zero readout on flat static data] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4466")[18 paths])

== F.107　Drift in a stored reference
Keep the specimen fixed and compare the local reading with the remote report. Even when both are positive or zero the error can accumulate without bound over volume.

#excerpt(fs:9.6pt)[
```lean
theorem faithful (hi : 0 < i) (e : P.I ≤ i) :
    (0 < sym P H (counter C k) ∧
      screen P G k i C H = density G k (gauss C H)) ↔ P.I = i := by
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Distortion.lean#L49")[Equality at the sharp lower envelope] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4969")[3 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ReferenceGap.lean#L46")[Nonlinear propagation of a lost reference] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4974")[28 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ReferenceGap.lean#L75")[Faithfulness at one point characterizes the reference] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5004")[32 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Overread.lean#L42")[Accumulation of the error on infinite volume] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5038")[32 paths])
]

#pagebreak()

// F.108　Testing transmission on one specimen
#sheet(12.95pt,10.2pt,13.9pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.108　Testing transmission on one specimen
]
Fixing one specimen still requires all orthogonal preparation pairs. Exclude port records on that specimen before transferring the conclusion to other geometries.

#excerpt(fs:9.1pt)[
```lean
theorem transfer_all (passTest : P.agrees μ C H G k)
    (p q : State (Op E)) (sep : distinguish p q)
    {G' k' : ℝ} (hk' : 0 ≤ k') (D J : Six ℝ) :
    (∀ x y : State (Op E),
      (∀ Y : selfAdjoint (Op E), (P.output x).ev Y = (P.output y).ev Y) →
      ∀ X : selfAdjoint (Op E), x.ev X = y.ev X) ∧
    (∀ K c, gain (P.apparatus p q) K c = (observe p q).I) ∧
    screen (P.apparatus p q) G' k' (observe p q).I D J = density G' k' (gauss D J) := by
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Overread.lean#L49")[Both directions of the finite standard test] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5072")[32 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/OneStandard.lean#L65")[One fixed standard and all orthogonal probes test conservation] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5106")[32 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/OneStandard.lean#L69")[From one standard to every input and all geometries] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5140")[32 paths])

== F.109　Where pressure work enters
Differentiate the volume product and curvature response separately. Pressure enters from the spatial field equation in the final substitution. This identifies the extra input needed for the work law.

#excerpt(fs:9.1pt)[
```lean
theorem work (hg : 0 < G) (hk : 0 ≤ k)
    (a' : HasDerivAt a (N*u t) t) (u' : HasDerivAt u (N*g) t)
    (ha : 0 < a t) (q : ∀ᶠ s in 𝓝 t, 0 ≤ K+u s^2)
    (field : 2*a t*g+u t^2+K = -8*π*G*p*a t^2) :
    HasDerivAt (volume V a) (3*V*a t^2*N*u t) t ∧
    HasDerivAt (total G k V K a u) (-p * (3*V*a t^2*N*u t)) t := by
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Principal.lean#L37")[Principal expansion with nondiagonal spatial curvature] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3337")[2 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Variation.lean#L34")[Rationalized finite change between slices] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3341")[2 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Principal.lean#L63")[Scale and rate in a constant-curvature isotropic cell] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3345")[4 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Work.lean#L33")[The pressure work law from the spatial equation] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3351")[6 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Work.lean#L54")[Whole-slice reading of the round three-sphere] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4736")[6 paths])
]

#pagebreak()

// F.110　Two meanings of fixed length
#sheet(12.05pt,9.1pt,11.4pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.110　Two meanings of fixed length
]
Compare an equal mixture of two flat fluid solutions with a single closed solution containing an electromagnetic field. The mixture fixes mean rulers only. The single solution fixes every direction.

#excerpt(fs:9.25pt)[
```lean
theorem counter (hg : 0 < G) (hv : 0 < V) (hk : 0 ≤ k) :
    (∀ r t : ℝ, (r*scale 1 t + r*scale (-1) t)/2 = r) ∧
    (∀ t ∈ window, ∀ s : ℝ, s = 1 ∨ s = -1 →
      0 < density s t ∧ |pressure s t| ≤ density s t) ∧
    mix G k V 0 < mix G k V (1/2) ∧ mix G k V (1/2) = 81/64 * mix G k V 0 := by
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/MeanLength.lean#L46")[Fixed mean rulers with a changing mean total] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3359")[10 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/FluidPair.lean#L61")[Both fluid solutions in the fixed-mean counterexample] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4732")[2 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Squashed.lean#L39")[Full spatial curvature block in the biaxial closed universe] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3371")[2 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/CoupledClock.lean#L41")[Two-scale law for the coupled Einstein--Maxwell--dust family] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3375")[32 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ClosedClock.lean#L42")[Constant total with a changing electric field in a closed universe] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3409")[32 paths])

== F.111　From one reading to another time
Check the vacuum marking, clock normalization and probe length. Inversion is within this family. Substitute the result into the formula on the target slice.

#excerpt(fs:9.25pt)[
```lean
theorem record (s t : Time) (G k : ℝ) :
    (∀ μ ν : Measure Sector, μ.map (ruler t) = ν.map (ruler t) → μ = ν) ∧
    0 < saved p q s ∧ (∀ H c, gain (apparatus.instrument p q t) H c = saved p q s) ∧
    Function.Injective (message p q t) ∧
    ∀ u : Sector, ∀ w : Time,
      forecast G k t (saved p q s) (message p q t u) w =
      spatialLaw G k ((2*π)^3) 1
        (scale (powers u).p w) (scale (powers u).q w) (scale (powers u).r w)
        (deriv (scale (powers u).p) w) (deriv (scale (powers u).q) w)
        (deriv (scale (powers u).r) w) 0 := by
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Triaxial.lean#L73")[Three vacuum scale factors under the new calibration] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3443")[11 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Forecast.lean#L53")[One nonlinear gain identifies the marked triaxial history and predicts all times] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3456")[32 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Forecast.lean#L43")[Prediction at a second vacuum slice without the model label] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4923")[32 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Decay.lean#L47")[Comparison of vacuum curves for arbitrary bias] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3490")[4 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Slopes.lean#L43")[Logarithmic slope of the triaxial total] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3496")[3 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Triaxial.lean#L25")[Positive tidal amplitude on a nonflat torus] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L6337")[4 paths])
]

#pagebreak()

// F.112　Including both limiting endpoints
#sheet(12.95pt,10.2pt,13.9pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.112　Including both limiting endpoints
]
For a closed noise interval check attainability of both endpoints and the geometric constraints there. This allows extrema in the next worst-case calculation.

#excerpt(fs:9.6pt)[
```lean
theorem input {V : Type*} [AddCommGroup V] [Module ℝ V] (P : Experiment V)
    {i : ℝ} (hi : 0 < i) (law : ∀ H c, gain P H c = i) {x : ℝ}
    (s : ℝ) :
    sym P (field x s) (counter 0 0) / i = ratio s (strength x) := by
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Endpoints.lean#L43")[Triaxial volume calibration including both endpoints] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4905")[6 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Span.lean#L37")[Vacuum constraints on the closed parameter interval] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4913")[4 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Endpoints.lean#L18")[Volume evolution on the closed parameter interval] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4919")[2 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Span.lean#L29")[Physical solutions on the open parameter interval] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L6334")[1 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Endpoints.lean#L51")[Normalized input throughout the closed parameter sector] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3501")[31 paths])

== F.113　An optimal error radius
Find the two extremal states compatible with a report. They constrain every estimator. The midpoint attains the bound. Compare the orders at weak signal for two biases.

#excerpt(fs:9.6pt)[
```lean
theorem minimax (k : ℝ) (good : lower s z ε ≤ upper z ε) :
    (∀ x, fits s z ε x →
      |mass G k t (strength x) - center G k s t z ε| ≤ radius G k s t z ε) ∧
    ∀ y r, (∀ x, fits s z ε x → |mass G k t (strength x)-y| ≤ r) →
      radius G k s t z ε ≤ r ∧
      (r = radius G k s t z ε → y = center G k s t z ε) := by
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Noise.lean#L44")[Optimal forecast interval for one noisy reading] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3534")[14 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Accuracy.lean#L39")[Square-root radius near the flat unbiased signal] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3550")[4 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Accuracy.lean#L62")[First-order coefficient of the optimal positive-bias radius] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3556")[5 paths])
]

#pagebreak()

// F.114　Operator order and mixtures
#sheet(12.95pt,10.2pt,13.9pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.114　Operator order and mixtures
]
Polarize operator products before taking state averages. Reversing the order discards fluctuations. Check the entries obtained with noncommuting Pauli matrices.

#excerpt(fs:9.6pt)[
```lean
theorem intensity :
    Filtered.second state 1 (wires (minor K) 0) = 9/5 ∧
    Filtered.second state 1 (wires (minor H) 0) = 9/5 := by
  rw [example_pair.2.2.1,example_pair.2.2.2.1,sharp_signal,sharp_signal]
  norm_num [trace3,spread,Axes.frobenius,Axes.shear,Axes.theta]
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/QuantumSignals.lean#L49")[Mean-square inversion for noncommuting operators] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3880")[32 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Spin.lean#L61")[Nonlinear intensity of noncommuting Pauli rates] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3914")[17 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Displacement.lean#L84")[Recovering six means from two shifts of the operator minors] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3933")[33 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Mixing.lean#L75")[Failure of the preparation mixture law for the RMS reading] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3968")[26 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Invariance.lean#L69")[Orthogonal covariance of the operator signals] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L3996")[31 paths])

== F.115　Positivity of spectral calibration
Each balance condition has a positive solution. The polynomial bounds below are order inequalities and therefore apply in every state.

#excerpt(fs:9.6pt)[
```lean
theorem bounds (b : k^2 • (1:A) ≤ z) (h : IsSelfAdjoint z) (hL : 0 < L)
    (t : ‖z‖ ≤ L^2) (n : ℕ) :
    k • (1:A) ≤ root z ∧ 0 ≤ root z - poly L z n ∧
    root z - poly L z n ≤ margin L n • (1:A) := by
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Uniform.lean#L61")[An explicit square-root approximation bound for positive operators] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4029")[7 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/NullOperator.lean#L66")[Two operator balances fix the positive scale] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4038")[15 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ScalarLimit.lean#L43")[Scalar reduction of the operator calibration] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4744")[15 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Spectral.lean#L63")[Nonnegativity of the spectral standard] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4795")[13 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/QuantumBank.lean#L51")[Nonnegativity of the noncommuting scatter term] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4820")[4 paths])
]

#pagebreak()

// F.116　Cross-check against sharp fields
#sheet(12.95pt,10.2pt,13.9pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.116　Cross-check against sharp fields
]
Replace each operator by a real multiple of the identity. Check that the quadratic response, volume amplitude and limit give the corresponding classical quantities.

#excerpt(fs:9.3pt)[
```lean
theorem converges :
    Tendsto (estimate ω P G i hk B L) atTop (𝓝 (density ω G k B)) := by
  have h := (Series.vanishes L).div_const (8*π*G)
  rw [zero_div] at h
  have e := tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds h
    (fun n => (remainder ω P hk B hg hi law hL u n).1)
    (fun n => (remainder ω P hk B hg hi law hL u n).2)
  simpa only [sub_zero,sub_sub_cancel] using (tendsto_const_nhds
    (x := density ω G k B)).sub e
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ReadSpectral.lean#L53")[Convergence of polynomial gain tests to the spectral calibration] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4055")[32 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Weighting.lean#L44")[Scalar operators reproduce the classical volume reading] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4089")[15 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Doubles.lean#L54")[Classical reduction when operator fluctuations vanish] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4826")[33 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Weighting.lean#L40")[Unit amplitude recovers the density] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L6308")[1 paths])

== F.117　An accessible total on the slice
Density gives approximation. Require a measurable sequence of settings valid for all preparations, and check the effect of exhaustion after integration.

#excerpt(fs:9.3pt)[
```lean
theorem integrate (hL : ∀ x, 0 < L x) (b : ∀ x, ‖load k (F x)‖ ≤ L x^2)
    (m : ∀ n, Measurable (wireAt ω P D F L G i hk n))
    {μ : Measure X} {ν : Measure Y} {u : Y → X} (hu : Measurable u) (v : covers ν u μ)
    {d : Register Y} (hd : Cells ν d) :
    (⨆ n, d (wireAt ω P D F L G i hk n ∘ u)) = quantumTotal ω D F μ G k := by
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Integrated.lean#L50")[Monotone recovery of a quantum total with local bounds] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4106")[32 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/SliceTest.lean#L40")[An error certificate for an accessible slice test] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4140")[32 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/QuantumFull.lean#L55")[Measurable choice on dense slices and the noncommuting total] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4174")[43 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Exhaustion.lean#L65")[Monotone reconstruction at unit weight] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4761")[32 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/SliceTest.lean#L29")[Finite accuracy from a dense range] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4810")[8 paths])
]

#pagebreak()

// F.118　Propagation of inner error
#sheet(12.95pt,10.2pt,13.9pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.118　Propagation of inner error
]
Determine the two polynomial ranges from the raw data. Choose the inner depth after allowing for amplification by the outer iteration.

#excerpt(fs:9.6pt)[
```lean
theorem accuracy (m : ℕ) :
    ‖(polynomial D B k M L m:A) - (target D hk B L m:A)‖ ≤ margin 1 m / 2 := by
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Amplification.lean#L48")[Error propagation through noncommuting square tests] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5174")[12 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Raw.lean#L58")[Bounding the outer load from raw ranges] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5188")[6 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Raw.lean#L81")[Replacing the absolute trace by finitely many squares] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5196")[11 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Nested.lean#L62")[Explicit accuracy for nested polynomials with volume] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5209")[27 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Raw.lean#L31")[Existence of bounds on both spectral stages] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L6305")[1 paths])

== F.119　Finite tests and their limit
Each stage uses finitely many algebraic operations. Check the order of downward correction and truncation and the norm control when the number of arms varies.

#excerpt(fs:9.6pt)[
```lean
theorem finite_total (b : ∀ x, controlled k (M x) (L x) (F x))
    (m : ∀ n, Measurable (P.stream h p q ω D F M L G k i n))
    (hu : Measurable u) (v : covers ν u μ) (hd : Cells ν d) :
    Tendsto (fun n => d (P.stream h p q ω D F M L G k i n ∘ u)) atTop
      (𝓝 (quantumTotal ω D F μ G k)) := by
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/FinitePorts.lean#L57")[Selection and integration using only finite targets] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5238")[32 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/FiniteRelay.lean#L34")[Finite-stage error certificate at resolved ports] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5272")[32 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/FiniteRelay.lean#L58")[Total limit of polynomial measurements on calibrated scans] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5306")[32 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Protocol.lean#L27")[From port intensities to two-bias polynomial measurements and static conservation] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5340")[46 paths])
]

#pagebreak()

// F.120　A sphere with its own physical standard
#sheet(12.95pt,10.2pt,13.9pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.120　A sphere with its own physical standard
]
Use the angular section, areal radius and weak-source standard to obtain the mass. Change the normal frame at the same sphere and compare.

#excerpt(fs:9.3pt)[
```lean
theorem measured (M : Precision.Device j W I) (noport : ∀ t, M.port t = 0)
    (p q : State A) (sep : distinguish p q) (r : ℝ) (H c : Six ℝ)
    (hg : 0 < G) :
    let i := Intrinsic.reference p q j r H c
    (∀ t, determines (j t)) ∧ 0 < i ∧ (∀ t K d, gain (detector p q j t) K d = i) ∧
    ∀ t, ∀ U : Jet, ∀ R > 0, U.l = 1/R^2 →
      ∀ f, Tests G R f →
        f (message (detector p q j t) i U) = Jet.mass G R (R*U.u) (R*U.b) ∧
        signed (detector p q j t) i U = U.einstein T T := by
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Einstein.lean#L52")[Spherical sectional readings and the Einstein tensor] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4219")[4 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/BallRead.lean#L62")[From closed ports and nonlinear gains to a marked sphere mass] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4225")[32 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Boost.lean#L36")[Radial Lorentz invariance of a fixed sphere mass] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4259")[1 paths])

== F.121　Time dependence of a sphere
Check the signs of pressure and radial current separately. In the static case identify the fixed rulers before testing the derivative.

#excerpt(fs:9.3pt)[
```lean
theorem moving (hg : 0 < G) {J : Set ℝ} (o : IsOpen J)
    (h : ∀ s ∈ J, P.temporal s) (f : ℝ → ℝ → ℝ)
    (test : ∀ s ∈ J, Tests G (P.R s) (f (P.R s))) {s : ℝ} (hs : s ∈ J) :
    HasDerivAt (P.angularReading A f i)
      (P.R s^3*((P.jet s).b*(P.jet s).einstein T X-
        (P.jet s).u*(P.jet s).einstein X X)/(2*G)) s := by
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ShellLaw.lean#L61")[A shell integral recovers the sphere mass without radial flow] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4262")[32 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ShellLaw.lean#L74")[Mass evolution with radial pressure and momentum] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4296")[36 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ShellLaw.lean#L86")[Constancy at a static sphere] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4334")[37 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Boost.lean#L47")[Radial pressure in the absence of flux] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4861")[6 paths])
]

#pagebreak()

// F.122　Crossing the equator
#sheet(12.95pt,10.2pt,13.9pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.122　Crossing the equator
]
The sign of a layer weight can reverse. Under positive additivity even a few caps give a contradiction. Distinguish the finite sample bound from the optimum over all caps.

#excerpt(fs:9.45pt)[
```lean
theorem impossible (μ : Measure X) [IsFiniteMeasure μ] {m : ℝ} (hm : 0 < m)
    (small : ∀ i, μ.real (cap S (√5/3) i) = (2/3)^3*m)
    (big : ∀ sign, μ.real (cap S 0 (0,sign)) = m) : False := by
  linarith only [hm,bound S μ _ _ (fun i => (small i).ge) (fun i => (big i).le)]
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Shell.lean#L36")[Unique radial weight across the equator] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4373")[2 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Shell.lean#L71")[Equatorial obstruction for a nonnegative shell rule] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4377")[3 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/EightCaps.lean#L102")[Finite obstruction from eight caps and two hemispheres] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4519")[5 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/EightCaps.lean#L95")[A relative error floor from finitely many caps] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4657")[5 paths])

== F.123　The stellar interface
Check derivatives on each side, the lapse and acceleration, then the interior energy condition and exterior vacuum. Density can jump at the surface.

#excerpt(fs:9.45pt)[
```lean
theorem interior {r : ℝ} (h : r ∈ Ioc 0 B.R) (c : ℝ) :
    let j := B.insideJet r c
    j.einstein = Jet.block (3*B.c) 0 0 (B.pressure r) (B.pressure r) ∧
      gauss j.spatial j.speeds = diagonal B.c B.c B.c := by
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/StarField.lean#L25")[Dominant source in the constant-density star] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4382")[1 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/StarField.lean#L50")[Source and sectional curvature in the stellar interior] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4385")[8 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/StarField.lean#L81")[Vacuum Einstein tensor outside the star] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4395")[6 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/StarJet.lean#L33")[Interior frame data and radial derivatives] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4884")[1 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/StarJet.lean#L63")[Exterior frame data and radial derivatives] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4887")[2 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Star.lean#L58")[Metric and acceleration at the stellar surface] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L6331")[1 paths])
]

#pagebreak()

// F.124　Binding deficit inside the star
#sheet(12.95pt,10.2pt,13.9pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.124　Binding deficit inside the star
]
With the radial weight the interior integral equals the exterior spherical mass. No nonnegative exterior addition can cancel the unweighted interior excess.

#excerpt(fs:9.6pt)[
```lean
theorem weighted :
    (∫ r in (0:ℝ)..B.R, B.inner r * B.radial G r) = B.mass G := by
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/StarField.lean#L91")[Every exterior sphere reads the same stellar mass] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4403")[2 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Binding.lean#L62")[The radially weighted interior integral equals the marked mass] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4407")[1 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Binding.lean#L95")[Every nonnegative exterior addition retains the interior excess] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4410")[5 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Binding.lean#L30")[Measured volume readout per unit interior radius] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4891")[12 paths])

== F.125　Different tails on one exterior
Hold the geometry fixed. Check zero bias, constant positive bias and a locally varying bias in turn. Convergence and scale covariance are separate tests.

#excerpt(fs:9.6pt)[
```lean
theorem precise (hk : 0 ≤ k) :
    Tails.finite (volume.restrict (Ioi B.R)) (B.vacuumCost G k) ↔ 0 < k := by
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Infinity.lean#L56")[Exact convergence threshold in one vacuum exterior] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4417")[14 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Exterior.lean#L37")[Volume readout per unit exterior radius] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4873")[9 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Adaptive.lean#L23")[Scaling with a local reference] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5501")[2 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Adaptive.lean#L43")[Bias recovered from curvature and vacuum volume element] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5505")[19 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Adaptive.lean#L63")[Integrable exterior with adaptive bias] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5526")[12 paths])
]

#pagebreak()

// F.126　Reordering versus changing slices
#sheet(12.95pt,10.2pt,13.9pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.126　Reordering versus changing slices
]
Both slices cover all spatial labels. Compare their induced volumes to see why a theorem on reordering a fixed slice cannot justify arbitrary changes of slicing.

#excerpt(fs:9.05pt)[
```lean
theorem distinct {R G k : ℝ} (hr : 0 < R) (hg : 0 < G) (hk : 0 ≤ k) :
    0 < total G k R (π/2) ∧ total G k R (π/2) ≤ (15/16)*total G k R 0 ∧
    total G k R (π/2) < total G k R 0 := by
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Leaves.lean#L58")[Global graph slicing of the compact product] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4486")[2 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/SliceCost.lean#L60")[Strict volume deficit on another slice of the same spacetime] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4490")[27 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Leaves.lean#L72")[Cancellation of axial expansion on tilted slices] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4869")[2 paths])

== F.127　Uniqueness for the cap problem
The lower bound allows every finite positive measure. Average over centres and transfer the small-ball restriction to measurable sets. Uniqueness is for this error criterion.

#excerpt(fs:9.05pt)[
```lean
theorem minimax :
    (∀ (μ : Measure Sky) [IsFiniteMeasure μ] (δ : ℝ), roundSpace.error μ δ → optimum ≤ δ) ∧
    roundSpace.error roundSpace.best optimum ∧
    (∀ (μ : Measure Sky) [IsFiniteMeasure μ], roundSpace.error μ optimum →
      μ.real univ = scale) :=
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Sky.lean#L39")[Cap fraction on the three-sphere from sections of the four-ball] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4526")[26 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Sky.lean#L60")[Sharp worst-case error of arbitrary finite positive measures] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4554")[33 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Rigidity.lean#L53")[Stability on each measurable set for near-optimal measures] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4589")[32 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Rigidity.lean#L86")[Uniqueness of the uniform optimum] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L4623")[32 paths])
]

#pagebreak()

// F.128　Indistinguishable stellar samples
#sheet(12.95pt,10.2pt,13.9pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.128　Indistinguishable stellar samples
]
Compare point data and gradients on two complete solutions. Vary the scale to test the effect of nonzero errors, then find the optimum for bounded report intervals.

#excerpt(fs:9.6pt)[
```lean
theorem minimax :
    (∀ B r, fits W B r → |B.mass G-center W G| ≤ error W G) ∧
    ∀ m e, (∀ B r, fits W B r → |B.mass G-m| ≤ e) →
      error W G ≤ e ∧ (e = error W G → m = center W G) := by
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Twins.lean#L42")[The complete pair of point tensors fails to determine mass] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5540")[5 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Twins.lean#L59")[Angular-section derivatives separate two stars] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5547")[20 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Distant.lean#L83")[Unbounded error of every estimator at weak signals] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5569")[24 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/PriceBand.lean#L59")[Attainable intervals and optimal mass estimate] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5595")[27 paths])

== F.129　Inferring length from nearby data
Two derivatives of the angular section give a combination invariant under radial frame changes. Infer a length on the nonzero-curvature branch and handle the flat case separately.

#excerpt(fs:9.6pt)[
```lean
theorem exact_mass (G : ℝ) :
    weigh G p.round p.dT p.dX = Jet.mass G R (R*p.u) (R*p.b) := by
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Tidal.lean#L31")[Local gravitational readout under normal-frame changes] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5388")[1 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Tidal.lean#L55")[Trace and trace-free signals in vacuum] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5391")[9 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Tidal.lean#L77")[Areal radius and mass from curvature gradients] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5402")[10 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Sounding.lean#L93")[Two derivatives of the measured angular signal] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5414")[32 paths])
]

#pagebreak()

// F.130　Repeated observations of one mass
#sheet(12.95pt,10.2pt,13.9pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.130　Repeated observations of one mass
]
All admissible paths in the connected vacuum region give one value. Every probability weighting then gives that mass. This integral averages repeated reports.

#excerpt(fs:9.6pt)[
```lean
theorem recovered (M : Precision.Device j W I) (noport : ∀ t, M.port t = 0)
    (p q : State A) (sep : distinguish p q) (r : ℝ) (H c : Six ℝ)
    {G : ℝ} (hg : 0 < G) (S : Survey D v) (x : X) (f : ℝ → ℝ)
    (test : Tests G (D.chart x).R f) :
    let i := Intrinsic.reference p q j r H c
    (∀ t, determines (j t)) ∧ 0 < i ∧
    (∀ t K d, gain (detector p q j t) K d = i) ∧
    (∫ y, report S (detector p q j) G i y ∂ν) = f (D.chart x).j.round := by
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/VacuumPath.lean#L70")[Agreement along arbitrary kinematic paths] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5448")[12 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/VacuumScan.lean#L71")[From slice identification to sphere mass in any probability survey] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5462")[37 paths])

== F.131　The two source terms
Mixed source components have different coefficients in the two derivatives. Check how two balance settings give a layer reading corrected for momentum.

#excerpt(fs:9.6pt)[
```lean
theorem decoded (B : Experiment V) {i : ℝ} (hi : 0 < i) (w : ∀ H c, gain B H c = i)
    (G A s : ℝ) : P.receive B i G A s = P.shell G A s := by
  simp only [receive,shell,volume B hi w,(P.J s).actual_values.2.2.1,Jet.momentum]
  ring
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/LogShell.lean#L50")[Spherical source derivative at arbitrary radial spacing] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5624")[6 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/LogShell.lean#L62")[Radial work and transport at arbitrary lapse] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5632")[6 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Layer.lean#L35")[Shell sign from local matter and geometry tests] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5640")[2 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Layer.lean#L59")[Two biases with the local momentum correction] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5644")[36 paths])
]

#pagebreak()

// F.132　Extending the integral to infinity
#sheet(12.05pt,9.1pt,11.4pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.132　Extending the integral to infinity
]
Finiteness is a conclusion here. Check how the centre, exterior and interior sign conditions control both limits of the integral and its positivity.

#excerpt(fs:9.12pt)[
```lean
theorem total {x : ℝ} (a : L < x) :
    (∫ s in Ioi (0:ℝ), P.cost A G s) = P.value G x := by
  have d := integral_Ioi_of_hasDerivAt_of_tendsto (f' := P.cost A G) (P.origin h.1 G).2
    (fun s hs => P.radial (h.2.1 s hs) G)
    (P.integrable h v g) (P.at_infinity h v G a)
  rwa [(P.origin h.1 G).1,sub_zero] at d
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Layer.lean#L136")[Spatial integrability from regular centre and exterior vacuum] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5682")[13 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Layer.lean#L142")[Whole source integral equals exterior sphere mass] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5697")[14 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ScanMass.lean#L66")[Finite result of any calibrated shell scan] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5713")[32 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ScanMass.lean#L47")[Whole integral agrees with an exterior weak-source standard] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5747")[18 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/ScanMass.lean#L128")[Strict positivity exactly when one layer has a positive signal] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5767")[17 paths])

== F.133　The full statement for a body
The type lists both geometric and experimental conditions. Compare dependencies for the physical mass and for the equality at the receiver.

#excerpt(fs:9.12pt)[
```lean
theorem whole (X : Type*) [MeasurableSpace X]
    (O : Precision.Device j W I) (iso : ∀ t, O.port t = 0)
    (p q : State A) (sep : distinguish p q) (r : ℝ) (H c : Six ℝ)
    (g : 0 < G) {J : Set ℝ} (o : IsOpen J) (z : IsPreconnected J)
    (h : ∀ t ∈ J, M.active t) (v : ∀ t ∈ J, M.isolated t)
    (m : ∀ t ∈ J, Measurable ((M.slice t).cost (M.A t) G)) :
    let i := Intrinsic.reference p q j r H c
    (∀ t, determines (j t)) ∧ 0 < i ∧ (∀ t K d, gain (detector p q j t) K d = i) ∧
    (∀ t ∈ J, M.agreement (detector p q j) G i t X ∧
      IntegrableOn ((M.slice t).cost (M.A t) G) (Ioi 0) ∧ 0 ≤ M.energy G t ∧
      (0 < M.energy G t ↔ ∃ s > 0, 0 < (M.slice t).cost (M.A t) G s) ∧
      ∀ L, (M.slice t).surrounding L → ∀ x > L, ∀ f, Tests G (M.R t x) f →
        M.energy G t = f (M.J t x).round) ∧
    ∀ s ∈ J, ∀ t ∈ J, M.energy G s = M.energy G t := by
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/SourceMotion.lean#L46")[Vacuum comparison worldline selected locally in time] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5786")[19 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/SourceMotion.lean#L66")[Mass conservation for a dynamical material source] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5807")[20 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Whole.lean#L57")[Identification, gain reference, local fields and whole mass conservation] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5829")[53 paths])
]

#pagebreak()

// F.134　What conservation saves
#sheet(12.95pt,10.2pt,13.9pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.134　What conservation saves
]
Fix the stored reference and transmit one component. Now allow both current readings. Compare the exact residuals of these experiments.

#excerpt(fs:9.18pt)[
```lean
theorem one_gain (M : Model) (O : Precision.Device j W I) (c : ∀ s, O.port s = 0)
    (p q : State C) (e : distinguish p q) (r : ℝ) (l k : Six ℝ)
    (g : 0 < G) {J : Set ℝ} (o : IsOpen J) (z : IsPreconnected J)
    (h : ∀ t ∈ J, M.active t) (v : ∀ t ∈ J, M.isolated t) :
    let i := Intrinsic.reference p q j r l k
    (∀ t, determines (j t)) ∧ 0 < i ∧ (∀ t H d, gain (detector p q j t) H d = i) ∧
    ∀ t ∈ J, ∀ s ∈ J, ∀ L, (M.slice t).surrounding L → ∀ x > L,
      meter G (M.R t x) i (send (detector p q j t) (M.J t x)) = M.energy G s := by
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/GainMass.lean#L65")[Recovering the total at any time with one symmetry report] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5884")[44 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/RatioLaw.lean#L44")[Simultaneous ratio times the sixth power of radius] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5930")[32 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/RatioLaw.lean#L63")[Converse experiment for an accurate stored reference] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5964")[32 paths])

== F.135　An expanding body
Start from the polynomial profile and check the interface, kinematics and matter source. Verify vacuum outside and positivity at every positive interior label.

#excerpt(fs:9.18pt)[
```lean
theorem matter (c : ℝ) : (jet t x c).einstein = Jet.block (rho t x) 0 0 0 0 := by
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustProfile.lean#L99")[Matching the profile and proving both lengths positive] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L5998")[3 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustClock.lean#L88")[Time derivative of the radial strain] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L6003")[9 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustSpace.lean#L54")[Differentiability of radial strain at the interface] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L6014")[10 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustSpace.lean#L71")[Einstein tensor of the evolving dust body] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L6026")[11 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustEvery.lean#L24")[Positive matter at every interior label] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L6321")[4 paths])
]

#pagebreak()

// F.136　Lengths and mass on one solution
#sheet(12.95pt,10.2pt,13.9pt)[
#[#show heading.where(level:2):it=>firstsub(it.body)
== F.136　Lengths and mass on one solution
]
Check both lengths and the enclosed mass before examining the total at unbounded radius. Both label and time range over the positive half-line.

#excerpt(fs:9.35pt)[
```lean
theorem local_scales (G : ℝ) :
    let u := U t x
    (system.slice t).value G x = (R t x)^3 * u^2/(2*G) ∧
    HasDerivAt (fun s => R s x) (u*R t x) t ∧
    HasDerivAt (fun s => A s x) (H t x*A t x) t ∧
    HasDerivAt (fun s => H s x) (u^2/2-H t x*u-H t x^2) t := by
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustTotal.lean#L37")[Centre and complete temporal and spatial kinematics] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L6039")[27 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustTotal.lean#L69")[Positive constant mass on noncompact slices] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L6068")[41 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustEvery.lean#L35")[Marked lengths and mass of a sphere] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L6111")[12 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustSignal.lean#L22")[Unbounded areal radius at fixed positive time] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L6327")[2 paths])

== F.137　Checking the receiver
The integral report and one exterior reading each recover the same positive constant. Their common physical setting permits a separate check of the transmission assumptions.

#excerpt(fs:9.35pt)[
```lean
theorem observed (O : Precision.Device j W I) (c : ∀ s, O.port s = 0)
    (a b : State C) (e : distinguish a b) (r : ℝ) (l w : Six ℝ)
    {G : ℝ} (g : 0 < G) {u : Y → ℝ} {ν : Measure Y} {d : Register Y}
    (hu : Measurable u) (f : covers ν u Body.Line.labels) (hd : Cells ν d) :
    let i := Intrinsic.reference a b j r l w
    (∀ s, determines (j s)) ∧ 0 < i ∧ (∀ s K z, gain (detector a b j s) K z = i) ∧
    ∀ t > 0, let E := system.registered (detector a b j) G i t u d
      E ≠ ⊤ ∧ E.toReal = 2*(8/15)^3/(9*G) ∧ 0 < E.toReal := by
```
]

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustEvery.lean#L51")[From gain signals to the measured dust integral] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L6125")[87 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustSignal.lean#L57")[Opposite strict gain changes at fixed mass] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L6214")[32 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustSignal.lean#L73")[Single-gain total mass of expanding dust] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L6248")[55 paths])

#link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/DustTotal.lean#L46")[Exterior signs and curvature of dust] (#link("https://github.com/beiyu252/papers/blob/b78c0ee2faf9c17667928a05188833d28089fec1/symmetry-order/verification/PATHS.txt#L6311")[8 paths])

#strong[Absolute scale.] Extend F.71 to all relative radii. At fixed density parameter, the mass parameter in (523) scales as radius cubed. The curvature and rate profiles agree inside and out, as do both gains for the same experiment. The maximum mass is attained and the infimum is zero. The least worst-case absolute error is half the maximum. This compares distinct static solutions. #link("https://github.com/beiyu252/papers/blob/d9fe34820a34199f1e04584670c262df17245504/symmetry-order/verification/SCALE.en.md")[Implication and scale] · #link("https://github.com/beiyu252/papers/blob/d9fe34820a34199f1e04584670c262df17245504/symmetry-order/verification/ScaleTest.lean")[32 Lean theorems] · #link("https://github.com/beiyu252/papers/blob/d9fe34820a34199f1e04584670c262df17245504/symmetry-order/verification/SCALE.txt")[Run log]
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

\[21\] Lean proofs accompanying this article. #link("https://github.com/beiyu252/papers/tree/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal")[Archived sources and kernel replay driver], revision 12e26e8b98e5, 27 December 2026.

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

Reference \[35\] gives background on extending linear functionals and on operator algebras. Equation (134) in Section 44 specifies the cone in a product space. The Lean proof of Theorem 36 leads to the #link("https://github.com/beiyu252/papers/blob/12e26e8b98e5ceb15418f4dfde16f443bb56b40f/symmetry-order/verification/formal/SymmetryOrder/Rate/Margin.lean#L88")[positive extension step].

== From volume to area
\[36\] R. Osserman. The isoperimetric inequality. #link("https://doi.org/10.1090/S0002-9904-1978-14553-4")[Bulletin of the American Mathematical Society 84, 1182--1238 (1978)].

\[37\] J. M. Lee. #emph[Introduction to Smooth Manifolds]. 2nd ed. #link("https://doi.org/10.1007/978-1-4419-9982-5")[Graduate Texts in Mathematics 218, Springer (2013)].

Section 46 needs only an area bound sharp at half volume. Reference \[36\] surveys isoperimetric problems. The tubular neighborhood theorem in \[37\] supports the use of signed distance coordinates near a smooth boundary. The text computes the constant from random geodesics.
]

#pagebreak()

// References　Recovering histories
#sheet(12.6pt,9.7pt,23pt,refs:true)[
= References　Recovering histories
\[38\] A. S. Kechris. #emph[Classical Descriptive Set Theory]. #link("https://doi.org/10.1007/978-1-4612-4190-4")[Graduate Texts in Mathematics 156, Springer (1995)].

\[39\] B. Chilian, K. Fredenhagen. The time slice axiom in perturbative quantum field theory on globally hyperbolic spacetimes. #link("https://doi.org/10.1007/s00220-008-0670-7")[Communications in Mathematical Physics 287, 513--522 (2009)].

\[40\] E. H. Lieb, D. W. Robinson. The finite group velocity of quantum spin systems. #link("https://doi.org/10.1007/BF01645779")[Communications in Mathematical Physics 28, 251--257 (1972)].

== Three different recovery questions
For probability preparations the task is to recover events from the image of a measurable injection. Reference \[38\] gives background on measurable embeddings. Section 58.6 uses only an inverse on the image. Impossible slice data need no assigned history.

For operator fields the question concerns products across time in the algebra accessible at one instant. The time-slice condition in \[31,39\] concerns regions containing a Cauchy surface. Here (233) follows from specified fields and hierarchical coupling.

For local quantum systems \[40\] studies propagation in space. Section 57 bounds accumulated time across interaction levels. Level number need not be a distance. The threshold (226) is proved here.
]

#pagebreak()

// References　Directions and gravity
#sheet(13.65pt,13.5pt,24pt,refs:true)[
= References　Directions and gravity
\[41\] P. Delsarte, J. M. Goethals, J. J. Seidel. Spherical codes and designs. #link("https://doi.org/10.1007/BF03187604")[Geometriae Dedicata 6, 363--388 (1977)].

\[42\] A. H. Taub. Empty space-times admitting a three parameter group of motions. #link("https://doi.org/10.2307/1969567")[Annals of Mathematics 53, 472--490 (1951)].

\[43\] I. Anderson, C. Torre. A new non-inheriting homogeneous solution of the Einstein-Maxwell equations with cosmological term. #link("https://doi.org/10.1007/s10714-022-02913-8")[General Relativity and Gravitation 54, 27 (2022)].

\[44\] E. Kasner. Geometrical Theorems on Einstein's Cosmological Equations. #link("https://doi.org/10.2307/2370192")[American Journal of Mathematics 43, 217--221 (1921)].

== Directional designs and spacetime solutions
Antipodal vertices of an icosahedron give six unoriented lines. Reference \[41\] provides background on spherical designs. Section 59 sums fourth moments directly and uses the average on the traceless subspace to determine the best condition number.

Section 66 uses the homogeneous vacuum family of \[42\]. Equation (299) restricts the coordinate interval. Comparisons stay in the regular region. Reference \[43\] gives another spacetime in which an electromagnetic field fails to inherit a metric symmetry. Section 69 includes additional dust and checks the component equations of the solution directly.

Appendix E uses the power-law metric of \[44\]. The periodic identifications, axis labels, sweep and error model are specified here.
]

#pagebreak()

// References　Quantum output and uniqueness of evolution
#sheet(13.1pt,11.9pt,20pt,refs:true)[
= References　Quantum output and uniqueness of evolution
\[45\] E. Knill, R. Laflamme. Theory of quantum error-correcting codes. #link("https://doi.org/10.1103/PhysRevA.55.900")[Physical Review A 55, 900--911 (1997)].

\[46\] D. Kretschmann, D. Schlingemann, R. F. Werner. The information-disturbance tradeoff and the continuity of Stinespring's representation. #link("https://doi.org/10.1109/TIT.2008.917696")[IEEE Transactions on Information Theory 54, 1708--1717 (2008)].

\[47\] W. F. Osgood. Beweis der Existenz einer Lösung der Differentialgleichung dy/dx = f(x,y) ohne Hinzunahme der Cauchy-Lipschitz'schen Bedingung. #link("https://doi.org/10.1007/BF01707876")[Monatshefte für Mathematik und Physik 9, 331--345 (1898)].

\[48\] D. Kretschmann, D. W. Kribs, R. W. Spekkens. Complementarity of private and correctable subsystems in quantum cryptography and error correction. #link("https://doi.org/10.1103/PhysRevA.78.032330")[Physical Review A 78, 032330 (2008)].

== Use in this paper
References \[45,46,48\] give context for correction, disturbance and environmental records. Theorem 115 compares the squared discrimination gains used here and includes arbitrarily many arms in an isometric dilation.

Reference \[47\] gives historical context for uniqueness tests on differential equations. We time crossings of successive thresholds in a common phase space. The counterexample in Theorem 114 also checks the field equations, potential and complete preparation past.
]

#pagebreak()

// References　Spherical matter and curvature measurements
#sheet(13.1pt,11.9pt,20pt,refs:true)[
= References　Spherical matter and curvature measurements
\[49\] H. Bondi. Massive spheres in general relativity. #link("https://doi.org/10.1098/rspa.1964.0234")[Proceedings of the Royal Society of London A 282, 303--317 (1964)].

\[50\] M. Abdelqader, K. Lake. Invariant characterization of the Kerr spacetime. Locating the horizon and measuring the mass and spin of rotating black holes using curvature invariants. #link("https://doi.org/10.1103/PhysRevD.91.084017")[Physical Review D 91, 084017 (2015)].

\[51\] R. C. Tolman. Effect of inhomogeneity on cosmological models. #link("https://doi.org/10.1073/pnas.20.3.169")[Proceedings of the National Academy of Sciences 20, 169--176 (1934)].

\[52\] H. Bondi. Spherically symmetrical models in general relativity. #link("https://doi.org/10.1093/mnras/107.5-6.410")[Monthly Notices of the Royal Astronomical Society 107, 410--425 (1947)].

\[53\] G. Lemaître. The expanding universe. #link("https://doi.org/10.1023/A:1018855621348")[General Relativity and Gravitation 29, 641--680 (1997, English translation of the 1933 paper)].

== Mass and observation
Reference \[49\] discusses mass in relativistic bodies. Reference \[50\] uses curvature invariants to measure black-hole parameters. Here (549) uses a section and two directional derivatives in spherical vacuum.

References \[51--53\] give the background of inhomogeneous spherical cosmological models. We specify (576) directly, then check kinematics, the Einstein tensor components and the shell integral.
]
