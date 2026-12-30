#import "layout.typ": *
#show: frame.with(false, "A Unified Definition and Conservation Law for Symmetry–Order Information", "Conservation of symmetry–order information")

#opener(false, [A Unified Definition and Conservation Law for Symmetry–Order Information], [From binary prediction gain to quantum relative entropy])

#sub[Abstract] <sec-front>

We compare two measures of symmetry and order in a finite quantum system. One uses binary prediction against the maximally mixed reference. The other uses relative entropies before and after group averaging. With the same invariant scores, a family of binary experiments recovers both components of each definition.

Let $G_t$ be the optimal gain at preparation prior $t$. Evaluation at equal priors gives the predictive sum. Integration gives the entropy deficit in bits. The identity holds even for singular density matrices.

$ log_2 d - S_("vN") \( rho \) = frac(1, ln 2) integral_0^1 frac(G_t \( rho \), t) thin dif t . $

In dimension $d$, exact gains at any $d - 1$ distinct interior priors determine whether two spectra agree. So do entropies at $d - 1$ distinct positive fractions of the input mixed with the maximally mixed state. On a convex family of histories visiting that state, conservation of either the equal-prior gain or the entropy deficit on every history is equivalent to isospectrality on each. Under separate preparation and evolution hypotheses, approximation of the minimum overlap implies conservation for every admissible prior measure.

Lean 4 proofs cover the main theorems, channel tests, reconstruction and three-dimensional counterexamples.

#v(1fr)
#block(width:100%, inset:(top:9pt), stroke:(top:0.58pt+rule))[
  #labeltext[Keywords] #h(6pt)#text(size:10.4pt,fill:steel)[symmetry–order conservation, quantum relative entropy, binary prediction, group averaging, isospectral evolution, Lean 4]
]

#pagebreak()

#head("")[Contents and notation] <sec-contents>

#tocrow("1", [Problem, background and main results], <sec-1>, sub: false)
#tocrow("2", [The binary prediction experiment], <sec-2>, sub: false)
#tocrow("2.1", [Optimal scores and the spectral formula], <sec-2-1>, sub: true)
#tocrow("3", [Two optimizations for symmetry and order], <sec-3>, sub: false)
#tocrow("3.1", [Redistribution at fixed total information], <sec-3-1>, sub: true)
#tocrow("4", [One definition indexed by a prior measure], <sec-4>, sub: false)
#tocrow("4.1", [The integral kernel at the spectral boundary], <sec-4-1>, sub: true)
#tocrow("4.2", [Relative entropies after group averaging], <sec-4-2>, sub: true)
#tocrow("5", [A finite test for the full spectrum], <sec-5>, sub: false)
#tocrow("5.1", [Reconstruction in dimension three], <sec-5-1>, sub: true)
#tocrow("6", [Finite entropy tests by mixing], <sec-6>, sub: false)
#tocrow("6.1", [When the two laws imply each other], <sec-6-1>, sub: true)
#tocrow("7", [Conservation from preparation hypotheses], <sec-7>, sub: false)
#tocrow("7.1", [From mixtures to the lowest spectral projection], <sec-7-1>, sub: true)
#tocrow("7.2", [Recovering every layer and proving zero drift], <sec-7-2>, sub: true)
#tocrow("8", [Finite tests for the scale family], <sec-8>, sub: false)
#tocrow("8.1", [Recovering entropy from the scale curve], <sec-8-1>, sub: true)
#tocrow("9", [One input through a unital channel], <sec-9>, sub: false)
#tocrow("9.1", [Three inputs for a single channel], <sec-9-1>, sub: true)
#tocrow("10", [Two exact counterexamples in dimension three], <sec-10>, sub: false)
#tocrow("11", [Formalization and verification], <sec-11>, sub: false)
#tocrow("12", [Discussion and conclusions], <sec-12>, sub: false)
#tocrow("", [References], <sec-refs>, sub: false)

#sub[Conventions]

Physical time is $s$. The prior $t$ is the probability of preparing $rho$. The mixing fraction $r$ specifies how much of $rho$ is retained in a test input. These variables are independent. We fix the physical dimension $d gt.eq 1$, write $a = 1 \/ d$ and $u = a I$, and count eigenvalues with all multiplicities, including zeros.

We use natural logarithms for $ln$. The von Neumann entropy and ordinary quantum relative entropy $D_2$ are in bits. The subscript 2 indicates the logarithm base only. The group has probability measure $mu$. The measure on priors is $nu$.

#sub[Reading guide]

For the components see Theorem 3. Compare states with Theorems 4, 5, 8 and 10, and histories with Theorem 6. Theorem 7 uses preparation hypotheses. Lean links D1--D3 and T1--T11 follow the definitions and theorems.

#pagebreak()

#head("1")[Problem, background and main results] <sec-1>

In a closed quantum experiment we can ask how much a measurement reduces prediction error, or how far the whole state falls short of maximal entropy. The first question depends on a preparation protocol and a loss function. The second depends only on the spectrum. Comparing their conservation laws requires an experiment to which both apply.

#sub[Two starting points]

Sections 23--25 of #basecite("1") define symmetry and order by restricted prediction and a residual experiment. The single-state version uses $u$ as a reference. Section 1 of #basecite("2") uses $D_2 \( sigma parallel u \)$ and $D_2 \( rho parallel sigma \)$ for a compact-group average $sigma$. We match the two components by restricting the scores in #basecite("1") to the invariant space of that same action. Section 8 treats the separate nonlinear scale construction in Section 3 of #basecite("1").

Quantum estimation under quadratic loss goes back to Personick #basecite("3"). Risk and divergence in binary experiments have a general theory #basecite("4"). Integral relations between relative entropy and chi-squared divergence appear in #basecite("5"). The entropy increase under twirling is the relative entropy of asymmetry #basecite("6"). These results provide the background for our integral representation.

#sub[Three questions]

Can one experiment recover the two components separately? Sections 2--4 construct the two optimizations and their prior integrals. Which finite data determine the spectrum? Sections 5--6 use resolvents and two applications of Rolle's theorem, distinguishing two snapshots from a family of histories. What forces conservation? Section 7 treats physical preparations. Sections 8--10 cover scales, channels and counterexamples.

The object throughout is a whole density matrix of fixed dimension. Observing a subsystem, changing the dimension or allowing an arbitrary second preparation requires specifying the reference and the available scores anew.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Bridge.lean#L58")[first\_paper] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Information.lean#L42")[prediction\_case] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RelativeEntropy.lean#L122")[compact\_relative] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MinimumOverlap.lean#L84")[conservation\_from\_overlap]]

#pagebreak()

#head("2")[The binary prediction experiment] <sec-2>

Let $rho \, eta$ be density matrices on the same $d$-dimensional complex Hilbert space, positive semidefinite with trace one. Prepare $rho$ with probability $t in \( 0 \, 1 \)$ and $eta$ otherwise. To keep the baseline loss fixed as the prior varies, assign the two real labels

#numbered("1", [$ z_(+) = sqrt(frac(1 - t, t)) \, #h(1.4em) z_(-) = - sqrt(frac(t, 1 - t)) . $]) <eq-1>

The labels have mean zero and second moment one. A constant guess $c$ has loss $1 + c^2$, minimized at zero. Use the outcome of the spectral measurement of $Y = sum_j y_j P_j$, a Hermitian score. Given input $X$, the mean squared error is

$ L \( X \, z \; Y \) = sum_j \( z - y_j \)^2 "Tr" \( X P_j \) = "Tr" \[ X \( z I - Y \)^2 \] . $

#sub[Definition 1. Prediction gain]

Define $J_t \( rho \, eta \; Y \) = 1 - t L \( rho \, z_(+) \; Y \) - \( 1 - t \) L \( eta \, z_(-) \; Y \)$ by subtracting the weighted error from the baseline. Put $M_t = t rho + \( 1 - t \) eta$. Expanding the square and substituting the labels gives

#numbered("2", [$ J_t \( rho \, eta \; Y \) = 2 sqrt(t \( 1 - t \)) "Tr" \[ \( rho - eta \) Y \] - "Tr" \( M_t Y^2 \) . $]) <eq-2>

The supremum of (2) over Hermitian $Y$ is the fraction of baseline loss removed. Zero is feasible and loss is nonnegative, so this total is in $\[ 0 \, 1 \]$. For Hermitian $A \, B$ we have $overline("Tr" \( A B \)) = "Tr" \( B A \) = "Tr" \( A B \)$, justifying the real trace pairing used in Lean.

#sub[Common unitary action]

Conjugate $rho \, eta \, Y$ by the same unitary. Cyclicity preserves (2), and conjugation permutes the score space. Thus the total for any pair is invariant under a common unitary. Fixing each spectrum separately leaves the relative eigenbasis undetermined.

Hereafter set $eta = u$, abbreviate the objective to $J_t \( rho \, Y \)$ and denote its optimum by $G_t \( rho \)$. Every input now has the same reference.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Paper.lean#L28")[Paper.D1] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Quadratic.lean#L10")[label\_formulas] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Binary.lean#L14")[standardized] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Quadratic.lean#L26")[constant\_risk] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Quadratic.lean#L47")[risk\_by\_levels] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Quadratic.lean#L38")[hermitian\_pair\_real] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Binary.lean#L53")[pair\_risk] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Binary.lean#L84")[binary\_gain] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Binary.lean#L97")[pair\_conservation]]

#pagebreak()

#head("2.1")[Optimal scores and the spectral formula] <sec-2-1>

#claim[#strong[Theorem 1.] Let $p = \( p_1 \, dots.h \, p_d \)$ be the spectrum of $rho$. Each interior prior admits a unique optimal Hermitian score. The optimal gain is]

#numbered("3", [$ G_t \( rho \) = sum_(i = 1)^d frac(t \( 1 - t \) \( p_i - a \)^2, t p_i + \( 1 - t \) a) . $]) <eq-3>

#strong[Proof.] Work in an eigenbasis of $rho$. Set $m_i = t p_i + \( 1 - t \) a$ and $b_i = sqrt(t \( 1 - t \)) \( p_i - a \)$. We have $m_i > 0$ even when $p_i = 0$. Hermiticity gives $Y_(i i) in bb(R)$ and $\( Y^2 \)_(i i) = sum_j \| Y_(i j) \|^2$. Consequently

$ J_t \( rho \, Y \) = 2 sum_i b_i Y_(i i) - sum_i m_i sum_j \| Y_(i j) \|^2 . $

Completing the square in each diagonal entry and retaining all off-diagonal terms yields

#numbered("4", [$ sum_i b_i^2 / m_i - J_t \( rho \, Y \) = sum_i m_i (Y_(i i) - b_i / m_i)^2 + sum_i m_i sum_(j eq.not i) \| Y_(i j) \|^2 . $]) <eq-4>

Since each $m_i > 0$, the right side vanishes exactly for diagonal $Y$ with $Y_(i i) = b_i \/ m_i$. This score is scalar on each degenerate eigenspace and independent of the basis within it. This proves (3) and uniqueness.

#sub[Equal priors]

At $t = 1 \/ 2$ the labels return to $+ 1 \, - 1$, giving

#numbered("5", [$ G_(1 \/ 2) \( rho \) = 1 / 2 sum_i frac(\( p_i - a \)^2, p_i + a) . $]) <eq-5>

This is the normalization of (37) in #basecite("1"), and half the triangular discrimination between the spectrum and the uniform distribution. We optimize over all Hermitian scores. Defining the experiment needs no eigenbasis. Attaining the optimum requires implementing the appropriate spectral score.

Every term in (3) is nonnegative. At any interior prior the gain vanishes exactly when $rho = u$. This unique zero will matter in Section 6.1.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Paper.lean#L55")[Paper.T1] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Twirl.lean#L21")[diagonal\_value] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Quadratic.lean#L80")[experiment\_gap] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Quadratic.lean#L131")[unique\_value\_optimum] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Twirl.lean#L94")[value\_witness] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Bridge.lean#L38")[half\_atom] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Bridge.lean#L58")[first\_paper] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Correspondence.lean#L30")[gain\_zero\_iff]]

#pagebreak()

#head("3")[Two optimizations for symmetry and order] <sec-3>

Let $U$ be a continuous unitary representation of a compact Hausdorff group $K$ with normalized left Haar measure $mu$. Define the twirled state and the admissible invariant scores by

#numbered("6", [$ sigma = integral_K U_g rho U_g^dagger thin dif mu \( g \) \, #h(1.4em) V = { C = C^dagger : med C U_g = U_g C med forall g } . $]) <eq-6>

The state space is closed and convex, so the integral is a state. Left invariance gives $U_h sigma U_h^dagger = sigma$. Continuous trace pairings pass through the integral. If $C in V$, then $C^2$ is also invariant, whence

$ "Tr" \( rho C^j \) = "Tr" \( sigma C^j \) \, #h(1.4em) j = 1 \, 2 . $

#sub[Definition 2. The two experiments]

Symmetry is the best gain under the restriction. Order uses a second experiment. First choose an invariant template. Then allow an arbitrary Hermitian correction to maximize the additional gain. The first choice minimizes this residual opportunity.

#numbered("7", [$ S_t = max_(C in V) J_t \( rho \, C \) \, #h(1.4em) O_t = min_(C in V) max_(Y = Y^dagger) [J_t \( rho \, C + Y \) - J_t \( rho \, C \)] . $]) <eq-7>

#claim[#strong[Theorem 2.] Both optima are attained, with $S_t = G_t \( sigma \)$ and $O_t = G_t \( rho \) - G_t \( sigma \)$. Both are nonnegative and their sum is $G_t \( rho \)$.]

#strong[Proof.] For $C in V$ the trace equalities give $J_t \( rho \, C \) = J_t \( sigma \, C \)$. The optimal score for $sigma$ in Theorem 1 is a spectral function of $sigma$. It commutes with every $U_g$, so the restricted optimum is exactly $G_t \( sigma \)$.

For fixed $C$, translation $Y mapsto C + Y$ is a bijection of the Hermitian scores. The inner optimum is $G_t \( rho \) - J_t \( rho \, C \)$. Minimizing over $C$ proves the formula for order. The zero score and inclusion of the feasible sets prove nonnegativity.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Paper.lean#L38")[Paper.D2] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Paper.lean#L81")[Paper.T2] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Compact.lean#L47")[compact\_average] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Haar.lean#L27")[WeakAverage.invariant] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Haar.lean#L54")[WeakAverage.same\_value] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Haar.lean#L68")[haar\_optimum] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Haar.lean#L82")[haar\_minimax] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Operational.lean#L83")[trial\_parts]]

#pagebreak()

#head("3.1")[Redistribution at fixed total information] <sec-3-1>

Consider a qubit and the two-element group ${ I \, Z }$ with $Z = "diag" \( 1 \, - 1 \)$. Uniform averaging removes off-diagonal entries in the computational basis. Rotate the pure state along a great semicircle by setting

$ \| psi_theta chevron.r = cos \( theta \/ 2 \) \| 0 chevron.r + sin \( theta \/ 2 \) \| 1 chevron.r \, #h(1.4em) 0 lt.eq theta lt.eq pi . $

Write $z = cos theta$. The original spectrum is $\( 1 \, 0 \)$ and the averaged spectrum is $\( \( 1 + z \) \/ 2 \, \( 1 - z \) \/ 2 \)$. Equation (5) and Theorem 2 give

#numbered("8", [$ S_(1 \/ 2) = frac(z^2, 4 - z^2) \, #h(1.4em) O_(1 \/ 2) = 1 / 3 - S_(1 \/ 2) . $]) <eq-8>

In bits, Section 4 will give the two components as $1 - h_2 \( \( 1 + z \) \/ 2 \)$ and $h_2 \( \( 1 + z \) \/ 2 \)$, respectively. Here $h_2 \( x \) = - x log_2 x - \( 1 - x \) log_2 \( 1 - x \)$ with continuous endpoint values.

#fig("figures/exchange.svg", alt:"Symmetry and order during a rotation at fixed total")

#cap[Figure 1. Solid curves show symmetry and dashed curves show order. Units are fractions of baseline loss on the left and bits on the right.]

At $theta = pi \/ 2$ the average is $u$ and all information lies in order. At both endpoints it lies in symmetry. Unitary motion can redistribute a fixed total for a fixed group.

A left crossing gives $z^2 = 4 \/ 7$, hence $\| z \| < 7 \/ 9$. By symmetry and concavity, $h_2 \( \( 1 + z \) \/ 2 \) gt.eq h_2 \( 8 \/ 9 \) = log_2 9 - 8 \/ 3 > 1 \/ 2$, since $9^6 > 2^19$. Thus no crossing is shared.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Qubit.lean#L181")[rotation\_coordinates] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Qubit.lean#L61")[Qubit.average] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Qubit.lean#L196")[rotation\_gain] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Qubit.lean#L215")[rotation\_entropy] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Qubit.lean#L167")[distinct\_crossings]]

#pagebreak()

#head("4")[One definition indexed by a prior measure] <sec-4>

Fix the group action and Haar probability $mu$. Choose a nonnegative Borel measure $nu$ on the line, finite on compact sets. Its restriction to $\( 0 \, 1 \)$ weights the prior readings. Normalization is optional and atoms at the endpoints do not contribute.

#sub[Definition 3. The information pair and its sum]

For a state and a group action define

#numbered("9", [$ cal(I)_nu \( rho \, U \) = (integral_(\( 0 \, 1 \)) S_t / t thin dif nu \( t \) \, quad integral_(\( 0 \, 1 \)) O_t / t thin dif nu \( t \)) . $]) <eq-9>

Write $C_nu$ for the sum of the components. Theorem 2 and the integrability established below give

#numbered("10", [$ C_nu \( rho \, U \) = integral_(\( 0 \, 1 \)) frac(G_t \( rho \), t) thin dif nu \( t \) . $]) <eq-10>

#claim[#strong[Theorem 3. Componentwise unification.] If $nu = b delta_b$ with $0 < b < 1$, then $cal(I)_nu = \( S_b \, O_b \)$. At $b = 1 \/ 2$ these are the single-state prediction quantities of #basecite("1") with the same invariant scores. The choice $d nu = d t \/ ln 2$ gives the two relative entropies of #basecite("2").]

#numbered("11", [$ cal(I)_(d t \/ ln 2) \( rho \, U \) = \( D_2 \( sigma parallel u \) \, D_2 \( rho parallel sigma \) \) . $]) <eq-11>

#strong[First step of the proof.] The mass $b$ cancels the denominator. At equal priors (1) gives the labels of #basecite("1") and (2) agrees with its objective at each score. Its residual objective equals $J_t \( rho \, C + Y \) - J_t \( rho \, C \)$. Taking optima over the same sets identifies each component. The next two sections prove (11).

The right side of (10) is independent of $U$. Totals can be compared even across different groups if dimension, reference and prior measure remain fixed. A comparison of components must specify the two symmetry restrictions.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Paper.lean#L49")[Paper.D3] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Paper.lean#L96")[Paper.T3] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Correspondence.lean#L22")[point\_information] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Information.lean#L42")[prediction\_case] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Information.lean#L49")[information\_nonnegative] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Information.lean#L79")[information\_integrable] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Information.lean#L95")[information\_total] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RelativeEntropy.lean#L122")[compact\_relative]]

#pagebreak()

#head("4.1")[The integral kernel at the spectral boundary] <sec-4-1>

#sub[From one eigenvalue to the entropy deficit]

Fix $x gt.eq 0$ and $a = 1 \/ d > 0$. By (3), each term in $G_t \/ t$ for $0 < t < 1$ is

#numbered("12", [$ K \( a \, x \, t \) = frac(\( 1 - t \) \( x - a \)^2, a + t \( x - a \)) . $]) <eq-12>

For $x > 0$ the denominator stays positive on the closed interval. Combining the terms in the derivative gives

$ K \( a \, x \, t \) = frac(d, d t) [x ln \( a + t \( x - a \) \) - t \( x - a \)] . $

For $x = 0$ cancellation of $1 - t$ on the open interval gives the constant $a$, extending continuously to both endpoints. With $0 ln 0 = 0$, both cases yield

#numbered("13", [$ integral_0^1 K \( a \, x \, t \) thin dif t = x ln x - x ln a - \( x - a \) . $]) <eq-13>

The linear terms cancel upon summation. With $S_("vN") \( rho \) = - sum_i p_i log_2 p_i$ we obtain

#numbered("14", [$ E \( rho \) := log_2 d - S_("vN") \( rho \) = frac(1, ln 2) integral_0^1 frac(G_t \( rho \), t) thin dif t . $]) <eq-14>

The continuous extension of the sum takes values $d sum_i p_i^2 - 1$ at $t = 0$ and $\( dim ker rho \) \/ d$ at $t = 1$. It is bounded on the closed interval. Apply this also to $sigma$ and subtract as in Theorem 2. Both densities in (9) then extend continuously and are nonnegative and integrable since $nu \( \[ 0 \, 1 \] \) < oo$.

#sub[Relation to classical divergences]

Put $m_i = t p_i + \( 1 - t \) a$. Then $chi^2 \( p parallel m \) = sum_i \( p_i - m_i \)^2 \/ m_i = \( 1 - t \) G_t \/ t$. Thus (14) also follows from the relation between relative entropy and chi-squared divergence #basecite("5").

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Integral.lean#L87")[density\_eq] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Endpoints.lean#L11")[density\_continuous] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Endpoints.lean#L16")[density\_at\_zero] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Endpoints.lean#L33")[density\_at\_one] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Integral.lean#L55")[integrate\_atom] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Law.lean#L21")[prior\_integral] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Endpoints.lean#L39")[chi\_square\_identity]]

#pagebreak()

#head("4.2")[Relative entropies after group averaging] <sec-4-2>

#sub[Support inclusion]

For states $X \, Y$, the inclusion $"supp" X subset.eq "supp" Y$ is equivalent to $ker Y subset.eq ker X$. In this case set $D_2 \( X parallel Y \) = "Tr" \[ X \( ln X - ln Y \) \] \/ ln 2$, with logarithms evaluated on their respective supports and extended by zero on the kernels. Otherwise set $D_2 = + oo$.

Since $sigma$ commutes with each $U_g$, for every nonnegative integer $n$ we have

#numbered("15", [$ "Tr" \( rho sigma^n \) = "Tr" \( sigma^(n + 1) \) . $]) <eq-15>

Polynomial interpolation on the distinct eigenvalues of $sigma$ replaces $sigma^n$ by any real spectral function $f \( sigma \)$ in the trace pairing. Choosing the indicator of zero gives the kernel projection $P_0$ and

$ 0 = "Tr" \( sigma P_0 \) = "Tr" \( rho P_0 \) = "Tr" \[ \( P_0 sqrt(rho) \)^dagger \( P_0 sqrt(rho) \) \] . $

Thus $P_0 sqrt(rho) = 0$. Taking the adjoint and multiplying on the left by $sqrt(rho)$ gives $rho P_0 = 0$. Since $P_0$ fixes every vector in $ker sigma$, we get $ker sigma subset.eq ker rho$.

#sub[Completion of the proof of Theorem 3]

Let $f \( x \) = ln x$ on positive eigenvalues and set $f \( 0 \) = 0$. The same interpolation gives $"Tr" \( rho ln sigma \) = "Tr" \( sigma ln sigma \)$, with no commutation assumption on $rho$ and $sigma$. Substitution and $ln u = - \( ln d \) I$ give

#numbered("16", [$ D_2 \( sigma parallel u \) = E \( sigma \) \, #h(1.4em) D_2 \( rho parallel sigma \) = E \( rho \) - E \( sigma \) . $]) <eq-16>

Apply (14) to both states and use Theorem 2 to obtain (11). The second term equals the entropy increase under twirling #basecite("6"). The experiment optimizes the invariant template at each prior and measures the residual gain. The reference state remains $u$ throughout.

$ D_2 \( sigma parallel u \) = frac(1, ln 2) integral_0^1 S_t / t thin dif t \, #h(1.4em) D_2 \( rho parallel sigma \) = frac(1, ln 2) integral_0^1 O_t / t thin dif t . $

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Haar.lean#L63")[WeakAverage.matching] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/SymmetryOrderLaw/Twirl.lean#L33")[averaging\_identity] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Support.lean#L82")[zero\_block\_sqrt] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Support.lean#L97")[supported\_of\_moments] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RelativeEntropy.lean#L90")[relative\_uniform] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RelativeEntropy.lean#L59")[relative\_twirl] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RelativeEntropy.lean#L122")[compact\_relative]]

#pagebreak()

#head("5")[A finite test for the full spectrum] <sec-5>

#claim[#strong[Theorem 4. Finite prior test.] Let the probability spectra $p \, q$ have length $d$. Choose any $d - 1$ distinct interior priors. Equality of the gains at those priors, equality of spectra with multiplicity and equality of the totals for every measure in Definition 3 are equivalent.]

#sub[Writing the gain as a logarithmic derivative]

Put $z = a \( 1 - t \) \/ t > 0$. Distinct priors give distinct shifts. Let $P \( z \) = product_i \( z + p_i \)$ and $Q \( z \) = product_i \( z + q_i \)$. Using $P' \/ P = sum_i 1 \/ \( z + p_i \)$ and dividing $\( p_i - a \)^2$ by $p_i + z$ gives

#numbered("17", [$ G_t \( p \) = \( 1 - t \) (- 1 - d z + \( z + a \)^2 frac(P' \( z \), P \( z \))) . $]) <eq-17>

If the gains agree, let $H = P - Q$. Both $P \, Q$ are positive on the positive axis, so $H' Q - H Q' = 0$ at each sample. Both polynomials are monic with next coefficient one. Thus if $H eq.not 0$, its degree $m$ is at most $d - 2$.

#sub[Counting positive zeros]

For any nonzero $H$ of degree $m$ and any $Q$ of higher degree with nonnegative coefficients, $H' Q - H Q'$ has at most $m$ distinct positive zeros. On the positive axis $Q \, Q' > 0$, settling $m = 0$. For $m > 0$ put

#numbered("18", [$ W = Q H' / Q' - H \, #h(1.4em) W' = frac(Q, \( Q' \)^2) \( H'' Q' - H' Q'' \) . $]) <eq-18>

With $m + 1$ positive zeros, $W$ would have the same zeros. Rolle's theorem gives at least $m$ distinct positive zeros of $W'$, contradicting the induction bound for $H' \, Q'$. Thus $d - 1$ points force $P = Q$. The multiset of roots recovers the entire spectrum, including zeros.

Equal spectra give all totals by (3) and (10). Taking $t delta_t$ recovers the sampled gains. In dimension one the only spectrum is $\( 1 \)$, so no sample is needed.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Paper.lean#L116")[Paper.T4] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Reconstruction.lean#L13")[gain\_resolvent] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Rolle.lean#L58")[step\_deriv] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Rolle.lean#L72")[wr\_zero\_above] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Polynomial.lean#L94")[enough\_shifts] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Sampling.lean#L55")[finite\_test] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Master.lean#L31")[universal\_iff]]

#pagebreak()

#head("5.1")[Reconstruction in dimension three] <sec-5-1>

Theorem 4 tests equality of spectra. Its proof also suggests a reconstruction of the polynomial coefficients. The dimension and trace fix the first two terms in

$ P \( z \) = z^d + z^(d - 1) + sum_(j = 2)^d e_j z^(d - j) . $

Each optimum gives $R = P' \( z \) \/ P \( z \)$ by (17). The condition $P' \( z \) = R P \( z \)$ is linear in the unknowns. The true spectrum gives a solution $P$. The difference $H$ of any other solution and $P$ has degree at most $d - 2$ if nonzero and satisfies $H' P - H P' = 0$ at all samples, contradicting the zero bound. The candidate need not come from a spectrum.

#sub[Three eigenvalues from two rational readings]

Let $d = 3$ and use priors $1 \/ 3 \, 2 \/ 3$ in that order. Suppose the observed gains are $4 \/ 105 \, 1 \/ 24$. With $a = 1 \/ 3$ we obtain

$ \( z_1 \, R_1 \) = (2 / 3 \, 107 / 35) \, #h(1.4em) \( z_2 \, R_2 \) = (1 / 6 \, 13 / 2) . $

Substituting $P \( z \) = z^3 + z^2 + e_2 z + e_3$ gives two equations of the form

#numbered("19", [$ \( z R - 1 \) e_2 + R e_3 = 3 z^2 + 2 z - R \( z^3 + z^2 \) . $]) <eq-19>

Solving gives $e_2 = 11 \/ 36$ and $e_3 = 1 \/ 36$. Factoring,

$ P \( z \) = (z + 1 / 2) (z + 1 / 3) (z + 1 / 6) . $

Thus the input has eigenvalues $\( 1 \/ 2 \, 1 \/ 3 \, 1 \/ 6 \)$. The eigenvectors remain undetermined.

#sub[Exact identification and statistical estimation]

The count $d - 1$ is sufficient for exact optimal values. An experiment must separately estimate each optimum. Nearby priors can yield ill-conditioned equations, and repeated roots can amplify reconstruction errors. This argument gives neither a stability bound nor a count of state preparations.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Reconstruction.lean#L59")[polynomial\_fits] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Reconstruction.lean#L70")[unique\_reconstruction] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Reconstruction.lean#L127")[cubic\_data] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Reconstruction.lean#L109")[cubic\_equation\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Reconstruction.lean#L115")[cubic\_solution] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Reconstruction.lean#L137")[cubic\_recovery]]

#pagebreak()

#head("6")[Finite entropy tests by mixing] <sec-6>

Mix the test state with an independently prepared maximally mixed state. Write $Delta_i = p_i - a$ and set

#numbered("20", [$ rho_r = r rho + \( 1 - r \) u \, #h(1.4em) m_i \( r \) = a + r Delta_i \, #h(1.4em) B_p \( r \) = E \( rho_r \) . $]) <eq-20>

Since $u$ is scalar, the $m_i \( r \)$ are the eigenvalues of $rho_r$. Preparing this mixture requires no knowledge of an eigenbasis of $rho$.

#claim[#strong[Theorem 5. Mixture test.] Choose any $d - 1$ distinct fractions $r in \( 0 \, 1 \]$. The entropy deficits of the two mixtures agree at every selected fraction if and only if the original states are isospectral. The same holds for equal-prior gains.]

#strong[Proof.] $B_p$ is continuous on $\[ 0 \, 1 \]$. For $0 lt.eq r < 1$, every $m_i \( r \) > 0$, allowing termwise differentiation. From $sum_i Delta_i = 0$ we get $B_p \( 0 \) = B'_p \( 0 \) = 0$. For $0 < r < 1$ we have

$ \( ln 2 \) B'_p \( r \) = sum_i Delta_i \( ln m_i \( r \) + 1 \) . $

#numbered("21", [$ \( ln 2 \) B''_p \( r \) = sum_i frac(Delta_i^2, m_i \( r \)) \, #h(1.4em) G_r \( rho \) = r \( 1 - r \) \( ln 2 \) B''_p \( r \) . $]) <eq-21>

Let $H = B_p - B_q$. Order the selected zeros and adjoin $H \( 0 \) = 0$. Between consecutive zeros, Rolle's theorem gives $d - 1$ distinct interior zeros of $H'$. Adjoin $H' \( 0 \) = 0$ and repeat to get $d - 1$ distinct interior zeros of $H''$. The endpoint $1$ can occur only in the first step, which requires just continuity there. Now apply (21) and Theorem 4.

For prediction, substitute (20) into (5) for $0 < r lt.eq 1$ to get

#numbered("22", [$ G_(1 \/ 2) \( rho_r \) = frac(r, 2 - r) thin G_(r \/ 2) \( rho \) . $]) <eq-22>

The factor is positive and the induced priors are distinct interior points. Theorem 4 proves the gain test. Both converses follow by permutation invariance.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Paper.lean#L133")[Paper.T5] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Mixture.lean#L20")[blend\_spectrum] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Dilution.lean#L73")[slope\_entropy] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Dilution.lean#L85")[curvature\_entropy] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Dilution.lean#L97")[gain\_curvature] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Dilution.lean#L12")[rolle\_anchored] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/EntropySamples.lean#L11")[entropy\_samples] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Law.lean#L30")[dilution] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Mixture.lean#L72")[mixed\_tests]]

#pagebreak()

#head("6.1")[When the two laws imply each other] <sec-6-1>

Let $Gamma$ be a family of histories, each mapping the real line to density matrices. For $rho \, tau in Gamma$ require the pointwise mixture $s mapsto r rho \( s \) + \( 1 - r \) tau \( s \)$ to lie in $Gamma$ for every fixed $r in \[ 0 \, 1 \]$. Assume also that some $tau in Gamma$ attains $u$ at some time $s_0$.

#claim[#strong[Theorem 6. Family equivalence.] Fix any action as in Section 3. The following are equivalent. (i) $G_(1 \/ 2)$ is constant on every history. (ii) $E$ is constant on every history. (iii) Every history is isospectral. (iv) For every admissible $nu$, $C_nu$ is constant on every history. Constants may depend on the history.]

#sub[Proof]

Equation (10) gives (iv) from (iii). The two weights in Theorem 3 yield (i) and (ii) from (iv). Conversely let $T$ be either scalar. Each has unique zero $u$. For gain use (3). For entropy, any nonuniform spectrum has positive gain at every interior prior, so (14) is strictly positive.

If $T$ is constant on every history, then $T \( tau \( s \) \) = T \( tau \( s_0 \) \) = 0$, so $tau \( s \) = u$ for every $s$. For any $rho in Gamma$ and any times $s_1 \, s_2$, mixture closure and family conservation therefore give

#numbered("23", [$ T \( r rho \( s_1 \) + \( 1 - r \) u \) = T \( r rho \( s_2 \) + \( 1 - r \) u \) . $]) <eq-23>

Take $r_j = j \/ d$ for $1 lt.eq j lt.eq d - 1$. These distinct interior points work for either $T$. Theorem 5 gives (iii). No sample is needed for $d = 1$.

#sub[The role of the quantifier]

No differentiability is needed. Conservation must cover the mixed histories. Clause (iv) quantifies over all measures. An arbitrary fixed measure need not suffice, since the zero measure gives zero on every input. Section 10 treats isolated pairs.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Paper.lean#L147")[Paper.T6] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Family.lean#L15")[sampling\_grid] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Family.lean#L46")[white\_prediction] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Family.lean#L61")[white\_entropy] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Family.lean#L69")[white\_path] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Family.lean#L88")[convex\_family\_equivalence] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Correspondence.lean#L74")[family\_total\_iff]]

#pagebreak()

#head("7")[Conservation from preparation hypotheses] <sec-7>

We now derive conservation from preparation and evolution hypotheses without assuming that either scalar is constant. We use the minimum spectral layer theorem of #basecite("2") and give the steps of its proof needed here.

#sub[Histories and the accessible state space]

Let $cal(A)$ be the set of accessible whole-system states and $Gamma$ a family of differentiable histories on the entire real line. Every slice belongs to $cal(A)$, and every accessible state occurs at time zero on some history. Histories are closed under pointwise mixtures with fixed probabilities. Whenever two histories, possibly identical, pass through the same state, even at different times, their instantaneous derivatives agree there.

#sub[Approximation of minimum overlap]

Assume $cal(A)$ contains a positive definite state. For every nonuniform full-rank $A in cal(A)$ and every $epsilon > 0$, require some $W in cal(A)$ such that

#numbered("24", [$ "Tr" \( A W \) lt.eq lambda_("min") \( A \) + epsilon . $]) <eq-24>

The overlap is a convex combination of eigenvalues. Thus (24) specifies the infimum, allowing it to be unattained. Equivalently, the same $W$ must satisfy $"Tr" \( A W \) lt.eq lambda_i \( A \) + epsilon$ for every $i$. This is the formal condition in #basecite("2").

#claim[#strong[Theorem 7. Unified conservation law.] Under these hypotheses every history is isospectral with all multiplicities. For every continuous unitary representation $U$ of a compact Hausdorff group, every fixed measure $nu$ of Definition 3 and any two times,]

#numbered("25", [$ C_nu \( rho \( s_1 \) \, U \) = C_nu \( rho \( s_2 \) \, U \) . $]) <eq-25>

These sufficient hypotheses do not presuppose access to $u$ or unitary dynamics. Theorem 3 gives both scalar conservation laws. Sections 7.1--7.2 give the proof.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Paper.lean#L159")[Paper.T7] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MinimumOverlap.lean#L26")[nonscalar\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MinimumOverlap.lean#L17")[bottom\_le] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MinimumOverlap.lean#L49")[minimum\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MinimumOverlap.lean#L62")[minimum\_glb] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/SymmetryOrderLaw/FullRank.lean#L69")[law\_from\_full\_rank] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MinimumOverlap.lean#L84")[conservation\_from\_overlap]]

#pagebreak()

#head("7.1")[From mixtures to the lowest spectral projection] <sec-7-1>

#sub[A common linear evolution]

On Hermitian matrices let $chevron.l A \, B chevron.r = "Tr" \( A B \)$. The derivative is a function of the state, affine by differentiation of mixtures. In a nontrivial real relation $sum_i c_i A_i = 0$, traces give $sum_i c_i = 0$. Separating and normalizing the positive and negative coefficients gives two mixtures of the same state. Their derivatives agree, so the derivatives obey the original relation.

Difference quotients and their limits lie in the finite-dimensional span. Thus $dot(rho) = L rho$ for a common real-linear $L$. Uniqueness gives the flow $e^(s L) A$. For each real $s$ this maps $cal(A)$ into itself and by continuity preserves its compact convex closure $K_0$.

#sub[The minimum-norm point on the lowest face]

Mixing in a vanishing fraction of a positive definite state makes full-rank accessible states dense in $K_0$. For any $B in K_0$ and any state $Y$,

#numbered("26", [$ exists W in K_0 \, #h(1.4em) chevron.l B \, W - Y chevron.r lt.eq 0 . $]) <eq-26>

Indeed apply (24) along full-rank approximants $B_n$, using $lambda_("min") \( B_n \) lt.eq chevron.l B_n \, Y chevron.r$. Let the errors vanish and take a convergent subsequence of the witnesses. Uniform inputs give equality. Fix $A in K_0$ with lowest projection $P$ and take $Y = P \/ "Tr" P$. By (26) the face $F = { X in K_0 : chevron.l A \, X - Y chevron.r = 0 }$ is nonempty. All higher spectral weights vanish there, so $"Tr" \( P X \) = 1$ and $chevron.l Y \, X - Y chevron.r = 0$.

Minimize the norm on $F$ at $Z$. Use (26) with $B = \( 1 - e \) A + e Z$, $0 < e < 1$. Since $chevron.l A \, W_e - Y chevron.r gt.eq 0$, we get $chevron.l Z \, W_e - Y chevron.r lt.eq 0$. Take a subsequential limit $W in F$ as $e arrow.r 0$. The right derivative of squared norm along $Z W$ gives $chevron.l Z \, W - Z chevron.r gt.eq 0$. Thus $parallel Z - Y parallel^2 = chevron.l Z \, Z - Y chevron.r lt.eq 0$ and $Y = Z in K_0$.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/SymmetryOrderLaw/Mixing.lean#L113")[HistoryData.generator] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/SymmetryOrderLaw/Histories.lean#L56")[HistoryData.flow] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/SymmetryOrderLaw/FullRank.lean#L27")[full\_rank\_dense] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/SymmetryOrderLaw/Approximation.lean#L28")[closure\_trials] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/SymmetryOrderLaw/Minimum.lean#L97")[beats\_of\_dense] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/SymmetryOrderLaw/Minimum.lean#L77")[minimum\_layer] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/SymmetryOrderLaw/Density.lean#L144")[recover\_face]]

#pagebreak()

#head("7.2")[Recovering every layer and proving zero drift] <sec-7-2>

#sub[Turning any layer into the lowest one]

Proceed in increasing eigenvalue order. Suppose every normalized projection $P_b \/ "Tr" P_b$ with $b < lambda$ is already in $K_0$. Form

#numbered("27", [$ A' = A + sum_(b < lambda) \( lambda + 1 - b \) P_b . $]) <eq-27>

After dividing by its trace this is a convex mixture of known states in $K_0$. The lower eigenvalues have been raised to $lambda + 1$ before normalization. Thus the target is now the lowest layer, and Section 7.1 gives $P_lambda \/ "Tr" P_lambda in K_0$. Induction covers every distinct eigenvalue.

#sub[Freeze the projection and use two-sided extrema]

Fix a time $s_0$, put $A = rho \( s_0 \)$ and freeze $P = P_lambda$. Let $w = "Tr" \( P A \)$. If $0 < w < 1$, write $A = w Y + \( 1 - w \) Z$ using $Y = P \/ "Tr" P$ and the normalized mixture $Z$ of all remaining layers. Both states belong to $K_0$.

The functions $"Tr" \( P e^(s L) Y \)$ and $"Tr" \( P e^(s L) Z \)$ stay in $\[ 0 \, 1 \]$ and attain 1 and 0 respectively at $s = 0$. Both derivatives vanish. Linearity of $L$ gives (28). When $w = 0$ or $1$, apply the extremum argument directly to the original history.

#numbered("28", [$ "Tr" \( P_lambda \( s_0 \) dot(rho) \( s_0 \) \) = 0 quad forall s_0 in bb(R) \, med forall lambda in "spec" rho \( s_0 \) . $]) <eq-28>

#sub[Power traces and multiplicities]

For $k gt.eq 1$ use the product rule and cyclicity, with $lambda^0 = 1$, to obtain

#numbered("29", [$ frac(d, d s) "Tr" \( rho^k \) = k sum_lambda lambda^(k - 1) "Tr" \( P_lambda dot(rho) \) . $]) <eq-29>

All power traces are constant, including the zeroth trace $d$. Interpolate each indicator on the union of two spectra and take traces to recover multiplicities. Conversely, isospectrality makes (29) vanish. Since $k - 1$ runs over all nonnegative integers, interpolation at each time isolates every block in (28). Equation (10) completes Theorem 7. On any differentiable state history, (28) is also equivalent to conservation for all admissible measures, by Theorem 4.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/SymmetryOrderLaw/Lowest.lean#L41")[raised\_ray] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/SymmetryOrderLaw/Lowest.lean#L142")[all\_layers] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/SymmetryOrderLaw/Recovery.lean#L106")[pairs\_from\_minimum] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/SymmetryOrderLaw/Branches.lean#L41")[branch\_rate\_zero] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MinimumOverlap.lean#L76")[block\_power\_rate] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/SymmetryOrderLaw/Equivalence.lean#L91")[drift\_iff\_spectrum] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Correspondence.lean#L98")[drift\_iff\_every\_total]]

#pagebreak()

#head("8")[Finite tests for the scale family] <sec-8>

Equation (2) of #basecite("1") also introduces a symmetry--order sum indexed by a nonnegative scale $c$. For a probability spectrum $p$, write

#numbered("30", [$ F_c \( p \) = sum_(i = 1)^d frac(p_i^2, 1 + c p_i^2) \, #h(1.4em) F_0 \( p \) = "Tr" \( rho^2 \) . $]) <eq-30>

Theorem 7 implies conservation at each fixed scale under the preparation hypotheses. There is a finite converse.

#claim[#strong[Theorem 8. Scale test.] Fix any $d - 1$ distinct positive scales. Two states are isospectral if and only if the purities and the values of $F_c$ at all chosen scales agree. This test is equivalent to the finite prior test of Theorem 4.]

#strong[Proof.] Set $P_2 \( z \) = product_i \( z + p_i^2 \)$ and define $Q_2$ similarly for $q$. Equal purities give equal second coefficients. For positive scales, elementary division gives

#numbered("31", [$ frac(1, p_i^2 + c^(- 1)) = c - c^2 frac(p_i^2, 1 + c p_i^2) . $]) <eq-31>

Summation gives $P'_2 \( 1 \/ c \) \/ P_2 \( 1 \/ c \) = d c - c^2 F_c \( p \)$. The logarithmic derivatives therefore agree at $d - 1$ distinct positive shifts. The two leading coefficients agree, so a nonzero $P_2 - Q_2$ has degree at most $d - 2$. Since $Q_2$ has nonnegative coefficients, the zero bound in (18) forces $P_2 = Q_2$. The squared spectra coincide, and nonnegativity allows taking square roots. The converse follows from (30).

#sub[What each test measures]

The prior test varies preparation probabilities and labels. The mixture test varies the input for a fixed scoring rule. The scale test varies a nonlinear spectral function and also measures purity. These exact tests establish the same spectral statement. Their units, normalizations and experimental costs may differ.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Paper.lean#L179")[Paper.T8] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Endpoints.lean#L51")[purity\_zero\_scale] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Scales.lean#L9")[scale\_resolvent] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Polynomial.lean#L94")[enough\_shifts] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Scales.lean#L21")[scale\_test] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Scales.lean#L62")[scales\_iff\_priors]]

#pagebreak()

#head("8.1")[Recovering entropy from the scale curve] <sec-8-1>

Write $F_c \( u \) = d a^2 \/ \( 1 + c a^2 \)$. The scale totals of #basecite("1") determine the deficit of #basecite("2").

#claim[#strong[Theorem 9. Scale integral.] For every probability spectrum the following integral converges absolutely and gives the same total as (14).]

#numbered("32", [$ E \( rho \) = - frac(1, 2 pi ln 2) integral_0^oo frac(ln c, sqrt(c)) \[ F_c \( rho \) - F_c \( u \) \] thin dif c . $]) <eq-32>

#strong[Proof.] Put $L \( y \) = ln y \/ \( 1 + y^2 \)$. On $\( 0 \, 1 \]$, $\| L \( y \) \| lt.eq \| ln y \|$ is integrable. In the tail use $y = 1 \/ z$, giving $L \( 1 \/ z \) \/ z^2 = - L \( z \)$. The integral on the positive axis therefore converges absolutely and equals zero. We also have $integral_0^oo \( 1 + y^2 \)^(- 1) thin dif y = pi \/ 2$.

For $x > 0$ substitute $y = v x$ to obtain

#numbered("33", [$ integral_0^oo frac(x^2 ln v, 1 + v^2 x^2) thin dif v = x integral_0^oo frac(ln y - ln x, 1 + y^2) thin dif y = - pi / 2 x ln x . $]) <eq-33>

When $x = 0$ both sides vanish. Sum over the spectrum and subtract the corresponding uniform sum to get

$ integral_0^oo ln v thin \[ F_(v^2) \( rho \) - F_(v^2) \( u \) \] thin dif v = - pi / 2 \( ln 2 \) E \( rho \) . $

Now set $c = v^2$, so $\( ln c \) thin dif c \/ sqrt(c) = 4 ln v thin dif v$. This gives (32).

#sub[Why the transform concerns totals]

The weight changes sign at $c = 1$. In #basecite("1") the scale symmetry term is $parallel P Y_c \( rho \) parallel_2^2$, where $P$ averages and $Y_c \( rho \) = rho \( I + c rho^2 \)^(- 1 \/ 2)$. The norm is Hilbert--Schmidt. Take the pure state at $theta = pi \/ 2$ in Section 3.1. Then $P rho = u$ and $Y_1 = rho \/ sqrt(2)$. Its symmetry term is $"Tr" \( u^2 \) \/ 2 = 1 \/ 4$, whereas $F_1 \( u \) = 2 \/ 5$. Averaging first would change the answer.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Paper.lean#L197")[Paper.T9] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Endpoints.lean#L57")[uniform\_scale] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ScaleIntegral.lean#L46")[logMoment\_zero] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ScaleIntegral.lean#L55")[scale\_atom\_integral] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ScaleIntegral.lean#L96")[scale\_entropy] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ScaleIntegral.lean#L118")[scale\_transform] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ScaleSplit.lean#L89")[scale\_counterexample]]

#pagebreak()

#head("9")[One input through a unital channel] <sec-9>

Access to mixtures at every time is one way of deducing isospectrality from a scalar conservation law. If a unital channel of the same dimension connects two states, one scalar comparison on that pair suffices.

#claim[#strong[Theorem 10. Single-input criterion.] Let $Phi$ be completely positive and trace preserving with $Phi \( I \) = I$. Let $p \, q$ be the spectra of $rho \, Phi \( rho \)$. For any fixed $0 < t < 1$,]

#numbered("34", [$ G_t \( q \) = G_t \( p \) med arrow.l.r.double med E \( q \) = E \( p \) med arrow.l.r.double med q tilde.op p . $]) <eq-34>

Here $q tilde.op p$ means equality up to permutation.

#strong[Proof.] Choose input and output eigenbases $v_j \, w_i$ and Kraus operators $K_alpha$ #basecite("9"). Set $T_(i j) = sum_alpha \| chevron.l w_i \, K_alpha v_j chevron.r \|^2$. Trace preservation and unitality make every column and row sum one, and $q = T p$. This is a doubly stochastic mixing #basecite("7").

Write $m \( x \) = t x + \( 1 - t \) a$ and $g \( x \) = t \( 1 - t \) \( x - a \)^2 \/ m \( x \)$. For $x \, y gt.eq 0$, differentiation gives $g' \( y \) = \( 1 - t \) \( 1 - a^2 \/ m \( y \)^2 \)$ with exact remainder

#numbered("35", [$ g \( x \) - g \( y \) - g' \( y \) \( x - y \) = frac(t \( 1 - t \) a^2 \( x - y \)^2, m \( x \) m \( y \)^2) . $]) <eq-35>

Set $x = p_j \, y = q_i$ and sum with weights $T_(i j)$. Linear terms cancel in each row since $q = T p$. The remainders give $G_t \( p \) gt.eq G_t \( q \)$ with equality exactly when $T_(i j) > 0$ implies $p_j = q_i$. For any value $b$, the total weight from columns with $p_j = b$ then equals that received by rows with $q_i = b$. Unit column and row sums give equal multiplicities.

If the spectra differ, the drop is strict at every interior prior. Equation (14) then gives a strict drop in deficit. Equal spectra preserve both. One preserved input cannot certify a unitary channel. Complete dephasing, for example, fixes every diagonal state.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Paper.lean#L208")[Paper.T10] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/SymmetryOrder/Quantum/Choi.lean#L63")[representation] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/SymmetryOrder/Core.lean#L656")[transition\_doubly] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/OneInput.lean#L11")[atom\_hasDerivAt] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Strict.lean#L20")[remainder] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/OneInput.lean#L26")[transfer\_remainder] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/OneInput.lean#L50")[transition\_equality] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/OneInput.lean#L86")[unital\_spectrum]]

#pagebreak()

#head("9.1")[Three inputs for a single channel] <sec-9-1>

Assume only complete positivity and trace preservation in the same dimension. Following (5) of #basecite("1"), choose three inputs in a fixed basis, with $p$ a probability vector of distinct entries. For $d = 1$ all three coincide.

#numbered("36", [$ u \, #h(1.4em) D = "diag" \( p \) \, #h(1.4em) \| + chevron.r chevron.l + \| \, quad \| + chevron.r = d^(- 1 \/ 2) sum_j \| j chevron.r . $]) <eq-36>

These inputs are related to the use of a nondegenerate state and a coherent state in gate characterization #basecite("8"). We compare scalar readings before and after the channel, without specifying a target unitary.

#claim[#strong[Theorem 11. Three-input criterion.] Fix $0 lt.eq c lt.eq 4 \/ 3$. Each of the following tests, applied to all three inputs, is equivalent to the existence of one unitary $V$ such that $Phi \( X \) = V X V^dagger$ for every $X$. The tests are preservation of $E$, preservation of $G_(1 \/ 2)$ and preservation of $F_c$.]

#strong[Proof.] Preservation of $E$ or $G_(1 \/ 2)$ fixes $u$ by uniqueness of the zero. Thus the channel is unital. Theorem 10 gives equal spectra for the other two inputs and their outputs. Order both spectra for $D$ identically. Equality of the gains after summing (35) allows $T_(i j) > 0$ only when $p_i = p_j$. Distinctness and row sums give $T = I$.

Rotate the output basis back. Each off-diagonal sum of squared moduli vanishes, so every Kraus operator is diagonal. The sum of outer products of $K_alpha \| + chevron.r$ has rank one, so these vectors are collinear. Every coordinate of $\| + chevron.r$ is nonzero, giving $K_alpha = b_alpha H$. Trace preservation yields $\( sum_alpha \| b_alpha \|^2 \) H^dagger H = I$. Normalize and undo the rotation to obtain unitary conjugation.

Sufficiency of the scale test is the three-state theorem of #basecite("1") on the stated interval. The converse follows because unitary conjugation preserves every spectral function. All three inputs must pass through the same channel.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Paper.lean#L224")[Paper.T11] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Channels.lean#L82")[entropy\_white] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Probes.lean#L30")[entropy\_criterion] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/SymmetryOrder/Prediction/ThreeStates.lean#L28")[criterion] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/SymmetryOrder/Quantum/Exact.lean#L109")[three\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Master.lean#L86")[three\_tests]]

#pagebreak()

#head("10")[Two exact counterexamples in dimension three] <sec-10>

#sub[Example 1. Equal deficits and unequal gains]

Take diagonal states with $p = \( 1 \/ 6 \, 1 \/ 6 \, 2 \/ 3 \)$ and $q = \( 1 \/ 18 \, 4 \/ 9 \, 1 \/ 2 \)$. With denominator 18, the numerators are $\( 3 \, 3 \, 12 \)$ and $\( 1 \, 8 \, 9 \)$. Since $3^6 dot.op 12^12 = 8^8 dot.op 9^9$, the entropies agree. Expanding that of $p$ gives $log_2 3 - 1 \/ 3$ bits. Thus

#numbered("37", [$ E \( p \) = E \( q \) = 1 / 3 \, #h(1.4em) G_(1 \/ 2) \( p \) = 1 / 9 \, #h(1.4em) G_(1 \/ 2) \( q \) = 13 / 105 . $]) <eq-37>

#sub[Example 2. Equal gains and unequal deficits]

Take $x = \( 1 \/ 9 \, 1 \/ 9 \, 7 \/ 9 \)$ and $y = \( 0 \, 1 \/ 2 \, 1 \/ 2 \)$. Their entropies in natural units are $ln 9 - \( 7 \/ 9 \) ln 7$ and $ln 2$. Since $9^9 < 2^9 dot.op 7^7$, we have

#numbered("38", [$ G_(1 \/ 2) \( x \) = G_(1 \/ 2) \( y \) = 1 / 5 \, #h(1.4em) E \( y \) < E \( x \) . $]) <eq-38>

#fig("figures/separation.svg", alt:"Gain densities for the two counterexamples")

#cap[Figure 2. The ordinate is $G_t \/ t$. The left pair has equal areas and unequal midpoints. The right pair has equal midpoints and unequal areas. The continuous extension gives $1 \/ 3$ for $y$ at $t = 1$.]

These are comparisons of two states. They do not supply the family hypotheses of Theorem 6. In dimension two, Theorems 4 and 5 require only one setting each, with $r = 1$ in the latter.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ExactExamples.lean#L26")[Examples.integer\_checks] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ExactExamples.lean#L11")[Examples.common\_third] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Examples.lean#L23")[Examples.same\_bits\_different\_gain] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Examples.lean#L48")[Examples.same\_gain\_different\_bits] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ExactExamples.lean#L40")[Examples.matrix\_separations]]

#pagebreak()

#head("11")[Formalization and verification] <sec-11>

#sub[Mathematical objects and Lean declarations]

The proofs use Lean 4.24.0 #basecite("10") and a pinned version of mathlib #basecite("11"). On a nonempty finite index type, a state is a complex matrix with proofs of positivity and unit trace. Spectral equality counts the indices for each real eigenvalue, retaining zeros and degeneracies.

The project includes 36 modules from #basecite("1") and 16 from #basecite("2") unchanged, plus 38 proof modules for this paper and one import module. Spectral witnesses and real trace pairings connect the preparation and score model in #basecite("1") to the spectral statistics and minimum-layer argument in #basecite("2").

#sub[What was checked]

Paper.lean restates the definitions and main theorems as D1--D3 and T1--T11 and derives them from the library. The review tables map every display to its sources. New proofs cover the gap and uniqueness in (4), support and relative entropy for singular inputs, unique linear reconstruction, the minimum-overlap condition and the analytic results behind both figures.

Starting with only external dependencies, the Lean kernel replayed 1,742 distinct declarations from 91 project modules. The audit also checked 315 distinct names as theorems, 250 in the unified theory and 65 from the source papers. Transitive axioms are limited to propositional extensionality, classical choice and quotient soundness.

#sub[Scope of verification]

The kernel checks the Lean propositions and proofs. Matching the text to those propositions is a separate review. Rendering, historical claims, statistical feasibility under noise and the physical truth of preparation hypotheses lie outside the proofs. The verification guide gives versions, commands, signatures and the replay record.

#block(width:100%,above:8pt)[#text(size:10pt,fill:teal)[#link(repo.replace("/tree/","/blob/")+"/REVIEW.en.md")[Review tables]  ·  #link(repo.replace("/tree/","/blob/")+"/verification/README.md")[Rebuild guide]  ·  #link(repo.replace("/tree/","/blob/")+"/verification/SIGNATURES.txt")[Statements]  ·  #link(repo.replace("/tree/","/blob/")+"/verification/REPLAY.txt")[Kernel replay]]]

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Paper.lean#L28")[Paper.D1] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Paper.lean#L55")[Paper.T1] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Paper.lean#L96")[Paper.T3] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Paper.lean#L147")[Paper.T6] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Paper.lean#L159")[Paper.T7] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Paper.lean#L224")[Paper.T11]]

#pagebreak()

#head("12")[Discussion and conclusions] <sec-12>

#sub[What is unified]

With the maximally mixed reference and a common invariant score space, Definition 3 keeps both components. The weight $b delta_b$ gives predictive gain at prior $b$, and $d t \/ ln 2$ gives relative entropy in bits. A single optimal gain uses a different normalization from a bit count.

With a free second preparation, the individual spectra leave the relative eigenbasis unspecified. At equal priors two preparations of $\| 0 chevron.r$ give zero total gain. The pair $\| 0 chevron.r \, \| 1 chevron.r$ gives one, with both inputs still pure. A common unitary preserves the optimum of (2).

#sub[Levels of conservation]

For arbitrary pairs of states, equality of the totals for every measure is equivalent to isospectrality. A single fixed measure can be insufficient. For a mixture-closed family reaching $u$, or for a pair connected by a unital channel, the extra structure makes the two scalar conservation statements equivalent. The preparation theorem derives isospectrality directly and hence all the conservation laws for totals.

Theorem 18 of #basecite("2") gives a separate analytic argument for a single complete trajectory of a constant linear generator. Theorem 6 uses mixtures of histories. The single-trajectory analytic argument is outside this formalization. Restricting to a common support changes the reference if the dimension is changed and can alter the prediction readings.

#sub[Conclusion]

The common object identified by these tests is the whole finite-dimensional spectrum with its multiplicities. Symmetry and order may still be redistributed for a fixed group. Conservation of the sum alone establishes no law for subsystems, gravitational mass or spatial scale. The latter applications require the physical constraints and independent calibrations in #basecite("1").

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Contrast.lean#L10")[identical\_total] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Contrast.lean#L23")[orthogonal\_total] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Binary.lean#L97")[pair\_conservation] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Master.lean#L31")[universal\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Correspondence.lean#L74")[family\_total\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Correspondence.lean#L98")[drift\_iff\_every\_total]]

#pagebreak()

#head("")[References] <sec-refs>

#bib("1", [], [Symmetry–order conservation, gravitational mass and spatial scale], [Preprint v5.5 (2026), §§3–5, 23–25.], "https://github.com/beiyu252/papers/tree/aa3e8eb364126bd4de329bddc9659ed24ab9f5aa/symmetry-order") <ref-1>

#bib("2", [], [The Symmetry–Order Conservation Law], [Preprint v1.1 (2026), §§1–2, 5–6, 17.], "https://github.com/beiyu252/papers/tree/aa3e8eb364126bd4de329bddc9659ed24ab9f5aa/symmetry-order-conservation-law") <ref-2>

#bib("3", [S. D. Personick], [Application of quantum estimation theory to analog communication over quantum channels], [IEEE Transactions on Information Theory 17, 240–246 (1971).], "https://doi.org/10.1109/TIT.1971.1054643") <ref-3>

#bib("4", [M. D. Reid and R. C. Williamson], [Information, divergence and risk for binary experiments], [Journal of Machine Learning Research 12, 731–817 (2011).], "https://jmlr.org/papers/v12/reid11a.html") <ref-4>

#bib("5", [T. Nishiyama and I. Sason], [On relations between the relative entropy and χ²-divergence, generalizations and applications], [Entropy 22, 563 (2020).], "https://doi.org/10.3390/e22050563") <ref-5>

#bib("6", [G. Gour, I. Marvian and R. W. Spekkens], [Measuring the quality of a quantum reference frame: The relative entropy of frameness], [Physical Review A 80, 012307 (2009).], "https://doi.org/10.1103/PhysRevA.80.012307") <ref-6>

#bib("7", [R. Bhatia], [Matrix Analysis], [Graduate Texts in Mathematics 169. Springer (1997), chapter II.], "https://doi.org/10.1007/978-1-4612-0653-8") <ref-7>

#bib("8", [D. M. Reich, G. Gualdi and C. P. Koch], [Minimum number of input states required for quantum gate characterization], [Physical Review A 88, 042309 (2013).], "https://doi.org/10.1103/PhysRevA.88.042309") <ref-8>

#bib("9", [J. Watrous], [The Theory of Quantum Information], [Cambridge University Press (2018), chapters 2–3.], "https://doi.org/10.1017/9781316848142") <ref-9>

#bib("10", [L. de Moura and S. Ullrich], [The Lean 4 theorem prover and programming language], [CADE 28, LNCS 12699, 625–635 (2021).], "https://doi.org/10.1007/978-3-030-79876-5_37") <ref-10>

#bib("11", [The mathlib community], [The Lean mathematical library], [CPP 2020, 367–381 (2020).], "https://doi.org/10.1145/3372885.3373824") <ref-11>

#v(1fr)
#cap[The versions of references 1 and 2 are pinned to commit #link("https://github.com/beiyu252/papers/commit/aa3e8eb364126bd4de329bddc9659ed24ab9f5aa", text(font:mono,size:8.5pt)[aa3e8eb]).]
