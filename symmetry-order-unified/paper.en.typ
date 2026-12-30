#import "layout.typ": *
#show: frame.with(false, "A Unified Definition and Conservation Law for Symmetry–Order Information", "Conservation of symmetry–order information")

#opener(false, [A Unified Definition and Conservation Law for Symmetry–Order Information], [Binary prediction, relative entropy and the weakest conditions for mutual implication])

#sub[Abstract] <sec-front>

With a maximally mixed reference and fixed invariant scores, varying the prior of one binary experiment recovers symmetry and order for both definitions. The equal-prior gain $G$ is a point value. The entropy deficit $E$ is a weighted integral.

For optimal gain $G_t$ at prior $t$, including states with zero eigenvalues,

$ log_2 d - S_("vN") \( rho \) = frac(1, ln 2) integral_0^1 frac(G_t \( rho \), t) thin dif t . $

For arbitrary history families, either conservation law implies the other exactly when $d lt.eq 2$. We give necessary and sufficient spectral tests in higher dimensions. Finite chains or two-time limits can replace convexity and an actual visit to the maximally mixed state. Retaining either hypothesis alone admits full-rank analytic counterexamples in both directions. A largest admissible pair relation exists with jumps. For continuous paths it ceases to exist in dimension three and above.

The sharp uniform cost is $d - 1$ fixed fractions of one type. For a fixed nonisospectral family each reading has at most $d - 2$ exceptional fractions. On continuous histories joint conservation forces isospectrality exactly for $d lt.eq 3$. We formalize these results in Lean 4.

#v(1fr)
#block(width:100%, inset:(top:9pt), stroke:(top:0.58pt+rule))[
  #labeltext[Keywords] #h(6pt)#text(size:10.4pt,fill:steel)[symmetry–order conservation, quantum relative entropy, binary prediction, group averaging, isospectral evolution, Lean 4]
]

#pagebreak()

#head("")[Contents and notation] <sec-contents>

#tocrow("1", [Problem, background and main results], <sec-1>, sub: false)
#tocrow("2", [The binary prediction experiment], <sec-2>, sub: false)
#tocrow("3", [Two optimizations for symmetry and order], <sec-3>, sub: false)
#tocrow("4", [One definition indexed by a prior measure], <sec-4>, sub: false)
#tocrow("5", [A finite test for the full spectrum], <sec-5>, sub: false)
#tocrow("6", [Finite entropy tests by mixing], <sec-6>, sub: false)
#tocrow("6.1", [When the two laws imply each other], <sec-6-1>, sub: true)
#tocrow("7", [Conservation from preparation hypotheses], <sec-7>, sub: false)
#tocrow("8", [Finite tests for the scale family], <sec-8>, sub: false)
#tocrow("9", [One input through a unital channel], <sec-9>, sub: false)
#tocrow("10", [Two exact counterexamples in dimension three], <sec-10>, sub: false)
#tocrow("11", [What survives without preparation assumptions?], <sec-11>, sub: false)
#tocrow("11.3", [Weakest conditions for three quantifiers], <sec-11-3>, sub: true)
#tocrow("11.6", [Approximation at two times], <sec-11-6>, sub: true)
#tocrow("12", [How many fractions are necessary?], <sec-12>, sub: false)
#tocrow("12.4", [A sharp bound for both directions], <sec-12-4>, sub: true)
#tocrow("12.5", [Exceptional fractions for a fixed family], <sec-12-5>, sub: true)
#tocrow("13", [Entropy equality on a polynomial segment], <sec-13>, sub: false)
#tocrow("13.3", [Joint conservation of the original readings], <sec-13-3>, sub: true)
#tocrow("13.7", [The weakest pair condition for continuous paths], <sec-13-7>, sub: true)
#tocrow("14", [Formalization and verification], <sec-14>, sub: false)
#tocrow("15", [Discussion and conclusions], <sec-15>, sub: false)
#tocrow("", [References], <sec-refs>, sub: false)

#sub[Conventions]

Physical time is $s$. The prior $t$ is the probability of preparing $rho$. The mixing fraction $r$ specifies how much of $rho$ is retained in a test input. These variables are independent. We fix the physical dimension $d gt.eq 1$, write $a = 1 \/ d$ and $u = a I$, and count eigenvalues with all multiplicities, including zeros.

We use natural logarithms for $ln$. The von Neumann entropy and ordinary quantum relative entropy $D_2$ are in bits. The subscript 2 indicates the logarithm base only. The group has probability measure $mu$. The measure on priors is $nu$.

#sub[Reading guide]

See Theorem 3 for definitions and Theorems 6--7 for preparation and evolution. Start with §11 for implications, §12 for sampling and §13 for joint conservation and continuity. Footer links lead to Lean. D1--D7 and T1--T27 check the statements.

#pagebreak()

#head("1")[Problem, background and main results] <sec-1>

In a closed quantum experiment we can ask how much a measurement reduces prediction error, or how far the whole state falls short of maximal entropy. The first question depends on a preparation protocol and a loss function. The second depends only on the spectrum. Comparing their conservation laws requires an experiment to which both apply.

#sub[Two starting points]

Sections 23--25 of #basecite("1") define symmetry and order by restricted prediction and a residual experiment. The single-state version uses $u$ as a reference. Section 1 of #basecite("2") uses $D_2 \( sigma parallel u \)$ and $D_2 \( rho parallel sigma \)$ for a compact-group average $sigma$. We match the two components by restricting the scores in #basecite("1") to the invariant space of that same action. Section 8 treats the separate nonlinear scale construction in Section 3 of #basecite("1").

Quantum estimation under quadratic loss goes back to Personick #basecite("3"). Risk and divergence in binary experiments have a general theory #basecite("4"). Integral relations between relative entropy and chi-squared divergence appear in #basecite("5"). The entropy increase under twirling is the relative entropy of asymmetry #basecite("6"). These results provide the background for our integral representation.

#sub[Three questions]

How can one experiment recover both pairs of components? Sections 2--4 give the conversion. What forces isospectrality? Sections 5--10 treat finite measurements, preparations, scales, channels and counterexamples. What suffices for each implication? Section 11 distinguishes three quantifiers and gives exact tests and weaker preparation hypotheses. Sections 12--13 determine optimal setting counts and the joint threshold, then return to continuous paths.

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

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Qubit.lean#L181")[rotation\_coordinates] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Qubit.lean#L61")[Qubit.average] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Qubit.lean#L196")[Qubit.rotation\_gain] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Qubit.lean#L215")[rotation\_entropy] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Qubit.lean#L167")[distinct\_crossings]]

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

Differentiability is unnecessary. Here conservation covers the mixed histories too. The fourth clause quantifies over all measures. A single fixed measure can fail, as the zero measure shows. Section 11 separates necessary comparisons from sufficient preparation hypotheses.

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

#head("11")[What survives without preparation assumptions?] <sec-11>

Throughout the next sections a history is any map $rho : bb(R) arrow.r cal(D)_d$ into the density matrices of a fixed dimension. Write $G = G_(1 \/ 2)$, $E = log_2 d - S_("vN")$, and $X tilde.op Y$ for equality of spectra. Let $I \( Gamma \)$ mean that each history is isospectral. Set

#numbered("39", [$ K_F \( Gamma \) arrow.l.r.double forall rho in Gamma med forall s \, t \, quad F \( rho \( s \) \) = F \( rho \( t \) \) . $]) <eq-39>

#claim[#strong[Theorem 12. Universal implications.] Fix either direction $F arrow.r H$, with $\( F \, H \) = \( G \, E \)$ or $\( E \, G \)$. The implication $K_F \( Gamma \) arrow.r.double K_H \( Gamma \)$ holds for every $Gamma$ exactly when $d lt.eq 2$. Both predicates then coincide with $I \( Gamma \)$.]

#strong[Proof.] In dimension one there is a single state. In dimension two use $r = 1$ in Theorem 5. In dimension three a jump between the states in (37) or (38) suffices. Sections 11.8--11.9 give full-rank analytic examples for every $d gt.eq 3$, ruling out a remedy by smoothness alone.

#sub[Equivalence and isospectrality]

In any dimension $I \( Gamma \)$ is equivalent to $K_(C_nu) \( Gamma \)$ for every admissible $nu$, by Theorem 4 at each pair of times. The logical equivalence $K_G arrow.l.r.double K_E$ also holds when both predicates fail. Even joint truth need not imply $I \( Gamma \)$, as Theorem 24 shows.

A weakest hypothesis depends on the scope of the guarantee. We distinguish a fixed family, all its subfamilies and all families subject to a restriction on pairs.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L24")[Paper.T12] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Threshold.lean#L134")[dimension\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Threshold.lean#L38")[small\_family] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Comparison.lean#L113")[all\_measures] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Threshold.lean#L108")[separate\_failures]]

#pagebreak()

#head("11.1")[Conservation as a finite balance of spectral gaps] <sec-11-1>

#sub[Definition 4. A common grid and balance]

For states $X \, Y$ with spectra $p \, q$, sort the distinct entries of both spectra together with $0 \, 1$ as $x_0 < dots.h.c < x_(n + 1)$. Any strictly increasing nonnegative grid containing both spectra also works. Write $v_(+) = max \( v \, 0 \)$ and set

#numbered("40", [$ H_p \( x \) = sum_i \( p_i - x \)_(+) \, #h(1.4em) D_j = H_p \( x_j \) - H_q \( x_j \) . $]) <eq-40>

For a scalar function $f$ take secant slopes and their differences, with $0 lt.eq i lt.eq n$ and $1 lt.eq j lt.eq n$.

#numbered("41", [$ m_i^f = frac(f \( x_(i + 1) \) - f \( x_i \), x_(i + 1) - x_i) \, #h(1.4em) w_j^f = m_j^f - m_(j - 1)^f . $]) <eq-41>

Use $f_G \( x \) = \( x - a \)^2 \/ \[ 2 \( x + a \) \]$ and $f_E \( x \) = x ln x$ with $f_E \( 0 \) = 0$. For $F = G \, E$, write $B_F \( X \, Y \)$ when

#numbered("42", [$ sum_(j = 1)^n w_j^(f_F) \( D_j \)_(+) = sum_(j = 1)^n w_j^(f_F) \( - D_j \)_(+) . $]) <eq-42>

#sub[Both weights are positive]

The secant of $f_G$ on $\[ x \, y \]$ has slope $1 \/ 2 - 2 a^2 \/ \[ \( x + a \) \( y + a \) \]$, strictly increasing on successive intervals. The function $f_E$ is strictly convex on the positive axis. When $x_0 = 0$, the first slope is $ln x_1$, still below the next slope. No derivative at zero is needed.

Equation (42) balances the two signs of the same gaps. Theorem 13 makes its truth independent of the grid.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L28")[Paper.D4] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Interpolation.lean#L22")[exists\_grid] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Balance.lean#L20")[gain\_secant] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Balance.lean#L31")[gain\_bend] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Balance.lean#L13")[log\_bend] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Interpolation.lean#L78")[interpolation]]

#pagebreak()

#head("11.2")[Exact decomposition and comparable spectra] <sec-11-2>

#claim[#strong[Theorem 13. Balance criterion.] Write $Delta F = F \( X \) - F \( Y \)$. On every common grid of Definition 4,]

#numbered("43", [$ Delta G = sum_j w_j^(f_G) D_j \, #h(1.4em) \( ln 2 \) Delta E = sum_j w_j^(f_E) D_j . $]) <eq-43>

Thus $B_F \( X \, Y \) arrow.l.r.double F \( X \) = F \( Y \)$. All interior gaps vanish exactly when $X tilde.op Y$. If the gaps are all nonnegative or all nonpositive, either balance is equivalent to equality of spectra.

#sub[Proof]

For arbitrary nodal data $f$, the polygonal line below starts at the correct value. Its slope on interval $i$ telescopes to $m_i^f$. Thus at every knot $x$,

#numbered("44", [$ f \( x \) = f \( x_0 \) + m_0^f \( x - x_0 \) + sum_(j = 1)^n w_j^f \( x - x_j \)_(+) . $]) <eq-44>

Sum over each spectrum and subtract. The first two terms cancel by equal dimension and trace. The two choices of $f$ give (43). If all gaps vanish, the sums agree for every $f$. Node indicators recover all multiplicities. Permutation invariance gives the converse. Strict positivity of each weight proves the last assertion.

#sub[A sufficient condition without mixtures]

Write $X succ.curly.eq Y$ if $H_p \( x \) gt.eq H_q \( x \)$ for all real $x$. Both functions are affine between knots and agree outside the grid. Comparability therefore takes finitely many checks. Equivalently $sum_i f \( p_i \) gt.eq sum_i f \( q_i \)$ for every real convex $f$. Use $w_j^f gt.eq 0$ in (44) for one direction and $f \( z \) = \( z - x \)_(+)$ for the other. If every pair on each history is comparable, either conservation law is equivalent to isospectrality. For incomparable pairs, cancellation matters.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L33")[Paper.T13] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Balance.lean#L77")[deltas] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Balance.lean#L50")[cancel\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Balance.lean#L88")[balances] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Balance.lean#L96")[all\_cuts] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Balance.lean#L114")[ordered\_test] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FiniteOrder.lean#L30")[finite\_order] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FiniteOrder.lean#L34")[convex\_order]]

#pagebreak()

#head("11.3")[Weakest conditions for three quantifiers] <sec-11-3>

Fix $F arrow.r H$. Let $W_F \( Gamma \)$ assert that some two times on some history in $Gamma$ fail $B_F$. Write $J \( Gamma \)$ for $K_F \( Gamma \) arrow.r.double K_H \( Gamma \)$.

#claim[#strong[Theorem 14. Necessary and sufficient tests.] For one family and for its subfamilies, respectively,]

#numbered("45", [$ J \( Gamma \) arrow.l.r.double \( W_H \( Gamma \) arrow.r.double W_F \( Gamma \) \) \, $]) <eq-45>

#numbered("46", [$ \( forall Lambda subset.eq Gamma \, med J \( Lambda \) \) arrow.l.r.double forall rho in Gamma \, med J \( { rho } \) . $]) <eq-46>

If the only restriction is that every pair along a history belongs to a reflexive symmetric relation $R$, the largest relation guaranteeing $J$ for all such families is

#numbered("47", [$ R_(F arrow.r H) = { \( X \, Y \) : B_F \( X \, Y \) arrow.r.double B_H \( X \, Y \) } . $]) <eq-47>

#strong[Proof.] Theorem 13 gives $W_F = not K_F$, so (45) is contraposition. In (46) take singletons for necessity and apply the hypothesis history by history for sufficiency. Inclusion in (47) suffices. For any additional pair $X \, Y$, use $X$ at time zero and $Y$ elsewhere. Reflexivity and symmetry admit every pair on this jump. The source is constant and the target varies. This argument permits discontinuities.

For both directions intersect the two relations. In (45) the witnesses can come from different histories. Combining the two jumps of §10 makes both conservation predicates false and their equivalence true. This logical boundary alone gives no preparation procedure. The next tests use structure instead. For continuous histories see §§13.7--13.8.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L40")[Paper.T14] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Sharp.lean#L49")[family\_both] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Sharp.lean#L63")[every\_subfamily] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Sharp.lean#L77")[allowed\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Sharp.lean#L123")[jump\_read] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Sharp.lean#L134")[largest]]

#pagebreak()

#head("11.4")[Finite comparisons across histories] <sec-11-4>

Write $D_r X = r X + \( 1 - r \) u$ for $0 < r lt.eq 1$. Take all density matrices as vertices. Join two if they occur on one allowed history or if they have the same spectrum. Finite chains, including paths of length zero, define an equivalence relation $tilde.eq_Gamma$.

#sub[Definition 5. Available comparisons]

For states $X \, Y$ on one history put

#numbered("48", [$ A_Gamma \( X \, Y \) = { r in \( 0 \, 1 \] : D_r X tilde.eq_Gamma D_r Y } . $]) <eq-48>

Call the test complete if every such pair is comparable or $A_Gamma \( X \, Y \)$ contains at least $d - 1$ distinct numbers. Each pair may use its own fractions and chains. The fraction 1 is always available.

#claim[#strong[Theorem 15. Finite comparisons.] Completeness gives $K_G \( Gamma \) arrow.l.r.double I \( Gamma \) arrow.l.r.double K_E \( Gamma \)$. It suffices to require completeness conditionally, whenever every history meeting $u$ stays at $u$ for all times.]

#strong[Proof.] Assume $K_F$. Both types of edge preserve $F$, hence so does each chain. For comparable endpoints apply Theorem 13. Otherwise use equality at the fractions in (48) and Theorem 5 to recover the original spectra. Isospectrality implies both laws. The conditional form follows because $F \( X \) = 0 arrow.l.r.double X = u$.

Only endpoints enter the test. Neither a full mixed history nor the preparation of $u$ is required.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L48")[Paper.D5] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L54")[Paper.T15] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Connections.lean#L18")[linked\_value] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Connections.lean#L39")[connected\_tests] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Mixture.lean#L72")[mixed\_tests]]

#pagebreak()

#head("11.5")[When one contraction rule suffices] <sec-11-5>

#sub[Choosing a fraction for each pair]

Let $L$ contain all pairs on one history and be contained in $tilde.eq_Gamma$. For each incomparable pair in $L$ require some $0 < s < 1$ such that

#numbered("49", [$ \( X \, Y \) in L quad arrow.r.double quad \( D_s X \, D_s Y \) in L . $]) <eq-49>

This suffices for completeness in Theorem 15. Indeed the diluted spectrum satisfies

#numbered("50", [$ H_(D_r p) \( r x + \( 1 - r \) a \) = r H_p \( x \) \, #h(1.4em) D_s D_r = D_(s r) . $]) <eq-50>

Each positive part scales by $r$, preserving incomparability. Iterating (49) yields $1 \, s_1 \, s_1 s_2 \, dots.h$ in strictly decreasing order. Finite induction gives the required $d - 1$ fractions with the resulting pairs still in $L$. Neither infinitely many preparations nor convergence of the products to zero is needed.

#sub[Relation to the original hypotheses]

If $D_s rho in Gamma$ for every $rho in Gamma$ at one fixed $0 < s < 1$, take $L$ to be co-occurrence on a history. One repeatable operation suffices. Arbitrary histories need not be mixable and no history has to visit $u$.

Under Theorem 6, if every history meeting $u$ stays there, the constant history $u$ belongs to the family. Midpoints with it give the operation above. This proves the conditional test of Theorem 15 from the original hypotheses. A visit alone would not justify using a constant history.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Connections.lean#L79")[scaled\_cut] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Connections.lean#L88")[dominates\_reflect] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Adaptive.lean#L26")[descending] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Adaptive.lean#L61")[adaptive\_complete] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Adaptive.lean#L82")[one\_step\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Adaptive.lean#L92")[original\_implies] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Adaptive.lean#L102")[stationary\_iff]]

#pagebreak()

#head("11.6")[Approximation at two times] <sec-11-6>

#sub[Definition 6. Two-time mixing and limiting visits]

Use the ordinary matrix topology for closures. Let $P_(s t)$ be the pairs observed at prescribed times $s \, t$ on one history and $V$ the set of all visited states,

#numbered("51", [$ P_(s t) = { \( rho \( s \) \, rho \( t \) \) : rho in Gamma } \, quad V = union.big_(rho in Gamma) rho \( bb(R) \) . $]) <eq-51>

For each $s \, t$ require just one $r = r \( s \, t \) in \( 0 \, 1 \)$ such that for all $P \, Q in P_(s t)$, using the same fraction in both components,

#numbered("52", [$ r P + \( 1 - r \) Q in overline(P_(s t)) . $]) <eq-52>

#claim[#strong[Theorem 16. Limiting comparisons.] If $u in overline(V)$ and (52) holds, either conservation law is equivalent to isospectrality on each history. A separate sufficient condition is that every pair $P$ in every $overline(P_(s t))$ admit some $0 < b < 1$ with $D_b P in overline(P_(s t))$. This condition needs no limiting visit.]

#strong[Proof.] Start with the second condition. Under $K_F$, continuity of $F$ extends equality to every pair in the closure. Iterate the contraction finitely as in (50) and apply Theorem 5. Lean encodes these pairs as auxiliary jumps so that the adaptive comparison applies.

Now take $gamma_n \( t_n \) arrow.r u$. For fixed $s \, t$ compactness gives a convergent subsequence of $\( gamma_n \( s \) \, gamma_n \( t \) \)$. Conservation forces both limiting readings to be $F \( u \) = 0$, hence the limit is $\( u \, u \)$. Continuity extends (52) to two closure points. Taking $Q = \( u \, u \)$ gives the second condition.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L65")[Paper.D6] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L69")[Paper.T16] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/NearWhite.lean#L38")[pair\_equal] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/NearWhite.lean#L47")[simultaneous] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Approximate.lean#L39")[local\_suffices] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Approximate.lean#L50")[approximate]]

#pagebreak()

#head("11.7")[Continuity and a strict weakening] <sec-11-7>

#sub[Why the limit is valid]

The state space is compact. In its product with $\[ 0 \, 1 \]^d$ the equations $"Tr" X^k = sum_i p_i^k$ for $k gt.eq 0$ define a closed set. Interpolation recovers multiplicities from power sums. For a continuous symmetric sum, impose membership in a closed set and project to states. The projection is compact and equals the inverse image in question. This works for $x ln x$ at zero and for $f_G$.

#sub[A three-dimensional rotation]

Rotate in the first coordinate plane, leaving the third coordinate fixed. Put

$ U_s = mat(delim: "(", cos s, - sin s, 0; sin s, cos s, 0; 0, 0, 1) \, #h(1.4em) p = \( 1 \/ 2 \, 1 \/ 6 \, 1 \/ 3 \) . $

Set $gamma \( s \) = U_s "diag" \( p \) U_s^(*)$ and take the family

#numbered("53", [$ A = { 1 } union \( \( 0 \, 1 \) \\ bb(Q) \) \, #h(1.4em) Gamma = { D_r gamma : r in A } . $]) <eq-53>

Every history is full rank, analytic and periodic. The first two diagonal entries switch between $s = 0$ and $s = pi \/ 2$, so the original path varies. Equation (3) gives $G \( gamma \) = 1 \/ 60 + 1 \/ 36 = 2 \/ 45$. Density of $A$ gives limiting visits and approximate midpoints at any two times, proving (52). Each path is isospectral and positive fractions exclude $u$. A matrix at one time determines the fraction. Convexity fails at $1 \/ 2$, which lies between 1 and any irrational fraction below $1 \/ 2$.

No fixed $lambda in \( 0 \, 1 \)$ preserves the family. Rational $lambda$ sends 1 outside $A$. For irrational $lambda$ take rational $0 < q < lambda$. Then $q \/ lambda in A$ but $q in.not A$.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Continuity.lean#L37")[continuous\_reading] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Continuity.lean#L60")[level\_continuous] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Rays.lean#L22")[Rays.dense] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Rays.lean#L72")[Rays.no\_step] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DenseFamily.lean#L14")[Rays.not\_convex] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DenseFamily.lean#L68")[Rays.two\_time] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/StrictExample.lean#L30")[Rays.strict\_example] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Rotation.lean#L18")[Rays.rotation\_unitary] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Rotation.lean#L65")[Rays.changes] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Rotation.lean#L54")[Rays.rotation\_gain]]

#pagebreak()

#head("11.8")[Why neither original hypothesis suffices alone] <sec-11-8>

#claim[#strong[Theorem 17. Separate failures.] In every $d gt.eq 3$ and for either direction $F arrow.r H$, there are two counterfamilies. One is convex and misses $u$. The other visits $u$ and fails convexity. All histories are real analytic, periodic and everywhere positive definite.]

#sub[Two independent readings on the open simplex]

Start in $d = 3$, write $p = \( x \, y \, z \)$ with $z = 1 - x - y$, and set $Phi \( x \, y \) = \( E \( p \) \, G \( p \) \)$ near $p_(*) = \( 4 \, 2 \, 1 \) \/ 7$. For $xi = x \, y$ the chain rule gives

$ partial_xi E = frac(ln \( xi \/ z \), ln 2) \, #h(1.4em) partial_xi G = 2 a^2 (frac(1, \( z + a \)^2) - frac(1, \( xi + a \)^2)) . $

Here $partial_xi z = - 1$. At the centre the ratios $x \/ z$ and $y \/ z$ are 4 and 2. Thus

#numbered("54", [$ D Phi_(*) = mat(delim: "(", 2, 1; b, c) \, #h(1.4em) 2 c - b > 0 \, $]) <eq-54>

#numbered("55", [$ b = 98 (1 / 100 - 1 / 361) \, quad c = 98 (1 / 100 - 1 / 169) . $]) <eq-55>

Both components are real analytic in the interior. By the analytic inverse function theorem a ball around the central reading has a real analytic local inverse $psi$ with image still in the open simplex. Take a positive $epsilon$ smaller than the radius. With $e_H$ the coordinate of the target reading, set

#numbered("56", [$ \( x \( s \) \, y \( s \) \) = psi \( Phi_(*) + epsilon sin \( s \) e_H \) . $]) <eq-56>

This diagonal history exists for all real times. Its source coordinate stays fixed and its target increases strictly from $0$ to $pi \/ 2$. The two directions use different curves. Equality is exact. Linearization only certifies existence of the inverse.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L78")[Paper.T17] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LocalChart.lean#L22")[Chart.nonsingular] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LocalChart.lean#L54")[Chart.log\_ratios] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LocalChart.lean#L67")[Chart.derivative] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LocalChart.lean#L115")[Chart.independent] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AnalyticPaths.lean#L15")[trace\_bound]]

#pagebreak()

#head("11.9")[Lifting the paths to every higher dimension] <sec-11-9>

#sub[Keeping the reference consistent]

For $d gt.eq 3$ put $eta = 3 \/ d$. Send a three-point probability vector $p$ to

#numbered("57", [$ hat(p) = \( eta p_1 \, eta p_2 \, eta p_3 \, 1 \/ d \, dots.h \, 1 \/ d \) . $]) <eq-57>

The first three terms sum to $eta$ and the other $d - 3$ terms supply the missing mass. The new reference has entries $1 \/ d = eta \/ 3$. Scaling both the eigenvalue and the reference in (3) multiplies the term by $eta$. The new entries contribute zero. Thus for each $0 < t < 1$,

#numbered("58", [$ G_t^(\( d \)) \( hat(p) \) = eta G_t^(\( 3 \)) \( p \) \, #h(1.4em) E^(\( d \)) \( hat(p) \) = eta E^(\( 3 \)) \( p \) . $]) <eq-58>

The second equality follows by integration or from $E \( p \) = sum_i p_i log_2 \( d p_i \)$. Positivity and analyticity persist. Once a dimension has been chosen for the example, it stays fixed along the trajectory.

#sub[Conclusion of Theorem 17]

Let $rho$ be the resulting diagonal history. The singleton $Gamma_1 = { rho }$ is convex. The source is conserved and the target varies. A visit to $u$ would force the entire path to equal $u$ by the unique-zero property. Add the constant history $u$ to obtain $Gamma_2$. Since conservation is tested separately on each history, failure persists. Convexity of $Gamma_2$ would contradict Theorem 6.

Thus for $d gt.eq 3$, removing either assumption from the universal guarantee requires some other restriction on the admissible histories.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Padding.lean#L58")[pad\_density] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Padding.lean#L72")[pad\_read] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AnalyticPaths.lean#L36")[analytic\_paths] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Threshold.lean#L53")[analytic\_counter] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Threshold.lean#L84")[insert\_constant] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Threshold.lean#L108")[separate\_failures]]

#pagebreak()

#head("11.10")[Asymmetry on an autonomous linear orbit] <sec-11-10>

#claim[#strong[Theorem 18. A single orbit.] Even if $X \( s \)$ is a density matrix for every real $s$ and solves a fixed real-linear equation $dot(X) = L X$, conservation of $G$ need not imply conservation of $E$.]

Put $c = cos s$, $h = sin s$. Define the constant matrices $A \, B \, C$ by

#numbered("59", [$ X \( s \) = 1 / 18 mat(delim: "(", 7, sqrt(35) c, sqrt(14) h; sqrt(35) c, 9, 0; sqrt(14) h, 0, 2) = A + c B + h C . $]) <eq-59>

With indices starting at one, the following map gives $L X = c C - h B = dot(X)$,

#numbered("60", [$ L \( M \) = frac(18 thin upright(R e) thin M_12, sqrt(35)) C - frac(18 thin upright(R e) thin M_13, sqrt(14)) B . $]) <eq-60>

The matrix is Hermitian, has trace one and is $2 pi$-periodic. With $x \, y$ from (38), determinant expansion and $c^2 + h^2 = 1$ give

#numbered("61", [$ P_s \( z \) = det \( z I + X \( s \) \) = c^2 P_x \( z \) + h^2 P_y \( z \) . $]) <eq-61>

The right side is positive for $z > 0$, excluding negative eigenvalues. Both endpoint polynomials satisfy $P' = \( 27 \/ 5 \) P$ at $z = 1 \/ 3$, so the combination does too. Equation (17) yields $G \( X \( s \) \) = 1 \/ 5$, whereas (38) gives $E \( X \( pi \/ 2 \) \) < E \( X \( 0 \) \)$.

Only this orbit is required to be physical. Positivity of the flow on arbitrary inputs is not assumed. For the reverse direction, the entropy rigidity argument of #basecite("2"), §17, Theorem 18 gives isospectrality and hence constant $G$. Its analytic continuation step is outside the Lean proofs here.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L86")[Paper.T18] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Orbit.lean#L28")[Orbit.shifted] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Orbit.lean#L55")[Orbit.state] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Orbit.lean#L74")[Orbit.resolvent] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Autonomous.lean#L52")[Orbit.autonomous] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Autonomous.lean#L66")[exact\_failure]]

#pagebreak()

#head("11.11")[Checking two failures knot by knot] <sec-11-11>

Return to the two pairs in §10 and plot their gaps from (40). Both polygonal lines change sign, so neither comparison follows from one-sided ordering. The rational spectra determine all knots and crossings.

#fig("figures/gaps.svg", alt:"Positive-part differences and spectral knots")

#cap[Figure 3. Spectral threshold on the horizontal axis and $H_p - H_q$ or $H_x - H_y$ on the vertical axis. Dots mark spectral knots. Entropy weights balance on the left and prediction weights on the right.]

#sub[Entropy balance on the left]

The nonzero gaps in (37) occur at $1 \/ 6 \, 4 \/ 9 \, 1 \/ 2$ and equal $- 1 \/ 9 \, 1 \/ 6 \, 1 \/ 6$. By (43) and the integer identity behind (37), the signed entropy sum vanishes. The prediction sum is $1 \/ 9 - 13 \/ 105 = - 4 \/ 315$.

#sub[Prediction balance on the right]

In (38) the only nonzero gaps are $D \( 1 \/ 9 \) = - 1 \/ 9$ and $D \( 1 \/ 2 \) = 5 \/ 18$. Equation (41) gives prediction weights $9 \/ 10 \, 9 \/ 25$. Each side contributes $1 \/ 10$, while $Delta E > 0$. Positive weights alone do not guarantee the same cancellations.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ExactExamples.lean#L11")[Examples.common\_third] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Examples.lean#L48")[Examples.same\_gain\_different\_bits] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Balance.lean#L20")[gain\_secant] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L33")[Paper.T13] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L40")[Paper.T14] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FiniteOrder.lean#L45")[plotted\_cuts] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FiniteOrder.lean#L55")[plotted\_weights]]

#pagebreak()

#head("12")[How many fractions are necessary?] <sec-12>

#sub[Definition 7. Fixed lists]

A label $\( F \, r \)$ measures $F \( D_r X \)$, with $F = G$ or $E$ and $0 < r lt.eq 1$. A list contains distinct labels. For one type of reading write $R$ for the fractions and use the family

#numbered("62", [$ D_R Gamma = { s mapsto D_r rho \( s \) : rho in Gamma \, med r in R } . $]) <eq-62>

The predicate $K_F \( D_R Gamma \)$ requires constancy separately for each original history and fraction. Choose the list before the family to be tested. We count distinct settings, not repetitions of an experiment.

#claim[#strong[Theorem 19. Varying one reading.] Given any list of length at most $d - 1$ containing at least one entropy reading, designate any entry. There exists a full-rank diagonal real analytic $2 pi$-periodic history on which exactly that entry of the list varies.]

#sub[Reduction to spectral sums]

Put $z_r = a \( 2 - r \) \/ r$ and $b_r = a \( 1 - r \) \/ r$. For positive probability vectors, equality of the two readings is equivalent, respectively, to equality of

#numbered("63", [$ sum_i frac(1, p_i + z_r) \, #h(1.4em) sum_i \( p_i + b_r \) ln \( p_i + b_r \) . $]) <eq-63>

For the first use (22) and (17), whose resolvent coefficient is positive. For the second use $m_i \( r \) = r \( p_i + b_r \)$ and $sum_i m_i \( r \) = 1$ to obtain

#numbered("64", [$ \( ln 2 \) B_p \( r \) = ln d + ln r + r sum_i \( p_i + b_r \) ln \( p_i + b_r \) . $]) <eq-64>

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L93")[Paper.D7] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L97")[Paper.T19] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Labels.lean#L73")[Settings.sample\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Labels.lean#L53")[Settings.log\_sample] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Sampling.lean#L34")[gain\_shift] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Realize.lean#L75")[selective\_matrix]]

#pagebreak()

#head("12.1")[Independence of the derivatives] <sec-12-1>

Pad a shorter list to $d - 1$ entries with fresh prediction labels. Let $b$ be the least entropy shift $b_r$, possibly positive since the original state need not be listed. Adjoin the trace as a further coordinate. On $x > 0$ collect the $d$ scalar summands in a vector $f \( x \)$. Write $V \( x \) = f' \( x \)$ and let $e$ index the least-shift entropy entry. The components are

#numbered("65", [$ 1 \, quad 1 + ln \( x + b \) \, quad 1 + ln \( x + c \) \, quad - \( x + z \)^(- 2) \, $]) <eq-65>

Here $c > b$ runs through the remaining entropy shifts and $z > 0$ through the prediction shifts. Distinctness holds within each type. Different types may share a shift.

#sub[Independence after omitting coordinate $e$]

Differentiate a vanishing linear combination of the remaining components on $\( 0 \, delta \)$ to get

#numbered("66", [$ sum_c frac(A_c, x + c) + sum_z frac(2 B_z, \( x + z \)^3) = 0 . $]) <eq-66>

Among nonzero coefficients take the smallest shift $s$, then the highest pole order $m$ there. Multiply by $\( x + s \)^m$ and cancel the denominators at that point. The real analytic identity extends to $- s$, where just one nonzero coefficient survives, a contradiction. The constant coefficient in (65) must also vanish.

Keep the unit row $upright(bold(e))$ and choose the other $d - 1$ rows as $V \( p_i \)$ with $0 < p_i < 1 \/ d$ to obtain an invertible matrix. Replace identity rows one by one. Failure at a row would give a nonzero cofactor vector vanishing at $e$ and orthogonal to every $V \( x \)$, contrary to independence.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Selective.lean#L12")[extend\_list] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Encode.lean#L15")[first\_exists] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Encode.lean#L40")[make\_plan] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Sensors.lean#L86")[Settings.curvature] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Poles.lean#L11")[inverse\_powers] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Sensors.lean#L104")[separating] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Evaluation.lean#L31")[replace\_row] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Evaluation.lean#L71")[small\_nodes]]

#pagebreak()

#head("12.2")[Enforcing the trace constraint] <sec-12-2>

The nodes so far are free. Replacing the unit row by a genuine sample must also enforce trace one. Choose another sampled row $j$, keep all others fixed and put $C = 1 - sum_(i eq.not e \, j) p_i$. Then $C > p_j > 0$. Set the two free nodes to

#numbered("67", [$ p_e = t - b \, #h(1.4em) p_j = C + b - t \, #h(1.4em) b < t < C + b . $]) <eq-67>

Multiply row $e$ by $g \( x \) = product_s \( x + s \)^2$, using all labelled shifts in (65) other than the distinguished entry, with repetitions. On the physical interval $g \( t - b \) > 0$. Expanding in this row gives the scaled determinant

#numbered("68", [$ A \( t \) ln t + B \( t \) . $]) <eq-68>

Here $A$ is $g \( t - b \)$ times the determinant with row $upright(bold(e))$, analytic for $t < C + b$. Let $p_j^0$ be the old node in row $j$. Then

$ t_0 = C + b - p_j^0 in \( b \, C + b \) \, #h(1.4em) A \( t_0 \) = g \( C - p_j^0 \) det V_0 eq.not 0 . $

Here $V_0$ is the original matrix with a unit row. The multiplier clears all rational poles. Other logarithms have arguments $t + c - b > 0$. Thus $B$ is analytic near every point of $0 lt.eq t < C + b$.

Vanishing throughout the physical interval would imply vanishing on $0 < t < C + b$. At zero $A$ has finite order $n$. If $B$ has order $m gt.eq n$, then $- B \/ A$ is bounded, unlike $ln t$. If $m < n$, then $t^(n - m) ln t arrow.r 0$, contradicting the nonzero leading term of $B$. Local vanishing of $B$ is impossible too.

A nonsingular point exists inside (67). Only the determinant is continued. Every constructed state is strictly positive.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LogEdge.lean#L10")[Settings.log\_obstruction] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Normalize.lean#L43")[Settings.log\_continuation] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Normalize.lean#L66")[probability\_nodes] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Sensors.lean#L141")[clearing\_analytic] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Sensors.lean#L148")[boundary\_analytic] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Sensors.lean#L164")[singular\_split] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Sensors.lean#L178")[nonsingular\_nodes]]

#pagebreak()

#head("12.3")[Changing a single reading] <sec-12-3>

#sub[Analytic local inverse]

Take a strictly positive probability vector $p^(*)$ from §12.2. Work on the open positive orthant before fixing the trace coordinate in the image. Define

#numbered("69", [$ Psi \( p \) = sum_(i = 1)^d f \( p_i \) \, #h(1.4em) \( D Psi \( p \) \)_(k i) = V_k \( p_i \) . $]) <eq-69>

The derivative is the transpose of the evaluation matrix in §12.2. Hence $Psi$ has a real analytic local inverse $psi$ near $Psi \( p^(*) \)$. Shrink the ball in the image so that all coordinates of its inverse image are positive. For the designated entry $k$ take $epsilon > 0$ smaller than the radius and set

#numbered("70", [$ p \( s \) = psi \( Psi \( p^(*) \) + epsilon sin \( s \) upright(bold(e))_k \) . $]) <eq-70>

Since $k$ is distinct from the trace coordinate, $sum_i p_i \( s \) = 1$. At two times the designated sum agrees exactly when the sines agree. Every other sum is constant. Equations (63) and (64) transfer the equalities and inequalities to the physical readings.

#sub[Matrix realization and scope]

Set $rho \( s \) = "diag" p \( s \)$. This linear embedding in a fixed basis preserves analyticity and periodicity. The diluted eigenvalues are exactly $m_i \( r \)$. This proves Theorem 19. All states on the path commute, so the mechanism needs no eigenbasis variation.

The proof uses the singularity of one logarithmic derivative. The theorem requires an entropy entry. In the next section a prediction-only test acquires this entry by adjoining its entropy target.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Control.lean#L28")[record\_derivative] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Control.lean#L48")[local\_control] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Control.lean#L74")[prescribe] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Selective.lean#L33")[selective] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Realize.lean#L58")[diag\_regular] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Realize.lean#L67")[fixed\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Realize.lean#L75")[selective\_matrix]]

#pagebreak()

#head("12.4")[A sharp bound for both directions] <sec-12-4>

#claim[#strong[Theorem 20. Optimal fixed settings.] Fix a finite $R subset \( 0 \, 1 \]$ and either direction $F arrow.r H$. The list may be empty and need not contain 1.]

#numbered("71", [$ \[ forall Gamma \, med K_F \( D_R Gamma \) arrow.r.double K_H \( Gamma \) \] arrow.l.r.double \| R \| gt.eq d - 1 . $]) <eq-71>

#sub[Sufficiency]

Choose $d - 1$ fractions. For any pair of times on any original history, Theorem 5 gives isospectrality, hence $K_H$. In fact $K_F \( D_R Gamma \) arrow.l.r.double I \( Gamma \)$ because isospectrality preserves all diluted readings.

#sub[Necessity]

If $1 lt.eq \| R \| lt.eq d - 2$, adjoin the target $\( H \, 1 \)$ to the source list ${ \( F \, r \) : r in R }$. The result has an entropy entry and length at most $d - 1$. Apply Theorem 19 to vary only the target. For $d gt.eq 3$ and empty $R$, first add a source entry.

In dimension two with empty $R$, apply Theorem 19 to the single entry $\( E \, 1 \)$. Theorem 12 then forces $G$ to vary too. In dimension one no measurements are necessary.

#sub[Counting the original reading]

For $d gt.eq 2$, count 1 if the source is already conserved. The worst case still requires $d - 2$ additional fractions. A single operation in (49) may generate them by repetition. Equation (71) requires neither iteration on the transformed histories nor their membership in the original family.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L105")[Paper.T20] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Cost.lean#L15")[batch\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Cost.lean#L46")[enough] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LowerBound.lean#L18")[few\_nonempty] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LowerBound.lean#L47")[few\_settings] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Cost.lean#L65")[fixed\_cost]]

#pagebreak()

#head("12.5")[Exceptional fractions for a fixed family] <sec-12-5>

Reverse the quantifiers. Fix a family independently of the fraction to be chosen. It may contain uncountably many histories. For each reading put

#numbered("72", [$ Z_F \( Gamma \) = { r in \( 0 \, 1 \] : K_F \( D_({ r }) Gamma \) } . $]) <eq-72>

#claim[#strong[Theorem 21. Sharp exceptional sets.] If $I \( Gamma \)$ holds, both sets equal $\( 0 \, 1 \]$. Otherwise $d gt.eq 2$ and each set has at most $d - 2$ elements. For either direction, any prescribed set of $d - 2$ fractions occurs as the exact $Z_F$ of a full-rank analytic periodic diagonal history on which the original target $H$ varies.]

#strong[Proof.] Passing $d - 1$ fractions would force isospectrality on each history by Theorem 5. Conversely apply the necessity construction of Theorem 20. All prescribed fractions pass and the original target varies. The family is therefore not isospectral, and the bound leaves room for no further fractions.

#sub[Almost everywhere and uniformly]

Finite sets have measure zero for any atomless law. Taking the union of the exceptional sets for the two readings gives, for almost every $r in \( 0 \, 1 \]$,

#numbered("73", [$ K_G \( D_({ r }) Gamma \) arrow.l.r.double I \( Gamma \) arrow.l.r.double K_E \( D_({ r }) Gamma \) . $]) <eq-73>

One random fraction also works simultaneously for any countable collection of families fixed in advance. For $d gt.eq 3$ no single deterministic fraction works for all families. The test assumes exact constancy over a history. Finite time sampling, statistical noise and adaptive identification lie outside this model.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L110")[Paper.T21] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Exceptions.lean#L16")[exceptional] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Exceptions.lean#L31")[prescribed\_exceptions] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Exceptions.lean#L57")[almost\_every] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Exceptions.lean#L77")[countable\_tests]]

#pagebreak()

#head("13")[Entropy equality on a polynomial segment] <sec-13>

#claim[#strong[Theorem 22. Strict equality criterion.] Let $p \, q \, w$ be probability spectra and $P_w = lambda P_p + mu P_q$ with $lambda \, mu > 0$ and $lambda + mu = 1$. If $B_p \( v \) = B_q \( v \) = B_w \( v \)$ for some $0 < v lt.eq 1$, then $P_p = P_q$.]

#strong[Proof.] With the notation of (20), for $0 < r < 1$ set

#numbered("74", [$ M_p \( r \) = product_i m_i \( r \) = r^d P_p \( a \( 1 - r \) \/ r \) > 0 . $]) <eq-74>

Since $m_i - r m'_i = a$ and $sum_i m'_i = 0$,

#numbered("75", [$ \( ln 2 \) \( B_p \( r \) - r B'_p \( r \) \) = ln d + a ln M_p \( r \) . $]) <eq-75>

Write $W = B_w - lambda B_p - mu B_q$. Then $M_w = lambda M_p + mu M_q$ by (74). Strict concavity of the logarithm gives, on $0 < r < v$,

#numbered("76", [$ W - r W' = frac(a, ln 2) \( ln M_w - lambda ln M_p - mu ln M_q \) gt.eq 0 . $]) <eq-76>

Equality holds exactly when $M_p = M_q$. Equivalently, apply $ln x lt.eq x - 1$ to the two ratios with denominator $M_w$ and take the weighted sum. Section 6 gives $W \( 0 \) = W' \( 0 \) = 0$, so $W \( r \) \/ r$ extends continuously by zero. In the interior, (76) yields

$ frac(d, d r) (frac(W \( r \), r)) = - frac(W \( r \) - r W' \( r \), r^2) lt.eq 0 . $

Since $W \( v \) = 0$, the nonincreasing quotient has value zero at both ends. It vanishes throughout, forcing equality everywhere in (76).

Equation (74) now gives agreement at infinitely many distinct positive arguments, hence equality of polynomials. At $v = 1$ only continuity at the endpoint is used.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L120")[Paper.T22] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Profile.lean#L41")[entropy\_product] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LogGap.lean#L10")[log\_gap] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LogGap.lean#L37")[quotient\_rigidity] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Profile.lean#L30")[product\_unique] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/StrictPolynomial.lean#L12")[strict\_polynomial]]

#pagebreak()

#head("13.1")[At most two spectra for mixed readings] <sec-13-1>

#claim[#strong[Theorem 23. Two-spectrum bound.] Let $d gt.eq 2$. If a collection of states has common gains at $d - 2$ distinct interior priors and a common value of $B \( v \)$ for one $0 < v lt.eq 1$, it has at most two spectra. A nonempty collection continuously parametrized by a connected space has just one.]

#strong[Proof.] Choose one additional prior $t_(*) in \( 0 \, 1 \)$. By Theorem 4 different spectra have different gains there. If three occur, label them $p \, w \, q$ in increasing order of that gain. Put $z = a \( 1 - t_(*) \) \/ t_(*)$ and $R_i = P'_i \( z \) \/ P_i \( z \)$. The positive coefficient in (17) gives $R_p < R_w < R_q$. Set

#numbered("77", [$ m = \( R_q - R_w \) P_q \( z \) \, #h(1.4em) n = \( R_w - R_p \) P_p \( z \) . $]) <eq-77>

Both weights $lambda = m \/ \( m + n \)$ and $mu = n \/ \( m + n \)$ are positive. At the new point the polynomial $Q = lambda P_p + mu P_q$ satisfies

#numbered("78", [$ Q' \( z \) - R_w Q \( z \) = lambda \( R_p - R_w \) P_p \( z \) + mu \( R_q - R_w \) P_q \( z \) = 0 . $]) <eq-78>

At the other $d - 2$ points both polynomials already satisfy the equations for $P_w$. Their combination has the same two leading terms $z^d + z^(d - 1)$ since every spectrum has unit mass. Together with the $d - 1$ equations, these are precisely the data used in the reconstruction proof of Theorem 4. Uniqueness in the linear system of §5.1 gives $Q = P_w$. This step needs no assumption that arbitrary polynomial mixtures are spectra. Theorem 22 gives a contradiction.

Finally $G_(t_(*))$ is continuous. Two distinct values on a connected domain would give a third by the intermediate value property.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L127")[Paper.T23] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Between.lean#L10")[barycenter] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Between.lean#L23")[observed\_increases] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Between.lean#L34")[polynomial\_between] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Between.lean#L70")[no\_middle] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TwoSpectra.lean#L46")[at\_most\_two]]

#pagebreak()

#head("13.2")[One entropy setting and several gain settings] <sec-13-2>

Apply Theorem 23 to actual dilutions. Fix $d gt.eq 2$, $v in \( 0 \, 1 \]$ and a finite $R subset \( 0 \, 1 \]$. On a continuous history $rho$ require constancy of $E \( D_v rho \)$ and of $G \( D_r rho \)$ separately for all $r in R$. The fraction $v$ may equal a member of $R$. Two different readings at that fraction still count as two labels.

#sub[Corollary of Theorem 23]

Under this protocol, constancy of the readings forces isospectrality on every continuous history exactly when

#numbered("79", [$ \| R \| + 2 gt.eq d . $]) <eq-79>

#strong[Sufficiency.] Select $d - 2$ prediction fractions. By (22) they give $d - 2$ distinct priors $r \/ 2$. Apply Theorem 23 on the connected time axis. Conversely, an isospectral history keeps every labelled reading constant.

#strong[Necessity.] If $\| R \| + 2 < d$, choose $x in \( 0 \, 1 \) \\ R$ and adjoin $\( G \, x \)$. The enlarged list contains entropy and has at most $d - 1$ entries. Theorem 19 varies just the extra reading. All original tests pass but the changing extra reading excludes isospectrality.

#sub[Where continuity matters]

The single-type protocol in Theorem 20 needs no continuity. The linear equations and entropy equality test in Theorem 23 exclude a third spectrum. Continuity rules out switching between two solutions. The distinction already appears in dimension three.

In dimension four, for instance, taking the original $G \, E$ together with $G \( D_(1 \/ 2) rho \)$ attains (79). If the last test is omitted, the construction on the next page varies just that reading.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/HybridLaw.lean#L15")[Hybrid.matrix\_data] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TwoSpectra.lean#L77")[Hybrid.connected] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/HybridLaw.lean#L41")[Hybrid.hybrid\_suffices] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/HybridCost.lean#L13")[Hybrid.hybrid\_lower] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/HybridCost.lean#L48")[Hybrid.hybrid\_cost]]

#pagebreak()

#head("13.3")[Joint conservation of the original readings] <sec-13-3>

#claim[#strong[Theorem 24. Joint threshold.] Joint conservation of $G \, E$ forces isospectrality for every continuous density-matrix history exactly in dimensions $d lt.eq 3$. In dimension three the implication fails for jumps, even between full-rank commuting states.]

#sub[Proof and higher-dimensional examples]

Use Theorem 12 for $d lt.eq 2$. For $d = 3$ take $v = 1$ and $R = { 1 }$ in (79). If $d gt.eq 4$, take the three labels

#numbered("80", [$ \( E \, 1 \) \, #h(1.4em) \( G \, 1 \) \, #h(1.4em) \( G \, 1 \/ 2 \) . $]) <eq-80>

Theorem 19 gives a full-rank diagonal analytic periodic history on which only the third reading varies. An isospectral history stays isospectral after dilution, a contradiction. Both conservation predicates are true on this singleton, yet the test in Theorem 15 is incomplete. Completeness is therefore sufficient and not necessary for mutual implication.

#sub[Preparing a three-dimensional jump]

For $0 lt.eq x lt.eq 1 \/ 9$ put $p \( x \) = \( x \, l \, h \)$, where

#numbered("81", [$ D \( x \) = frac(x \( 27 x^2 - 66 x + 35 \), 27 x + 4) \, quad l \, h = frac(1 - x minus.plus sqrt(D \( x \)), 2) . $]) <eq-81>

Here $0 lt.eq D lt.eq 9 x$ and $D lt.eq \( 1 - 3 x \)^2$. Clearing the denominator in the last inequality gives $4 \( 1 - 9 x \) \( 1 + x - 6 x^2 \) gt.eq 0$. Thus $h gt.eq l gt.eq x$, the entries sum to one and $x$ is the minimum. The endpoints give the second and first spectra of (38), respectively.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L134")[Paper.T24] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/HybridLaw.lean#L51")[three\_continuous] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Both.lean#L12")[both\_without\_iso] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Joint.lean#L37")[Doublet.three\_jump] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Joint.lean#L53")[joint\_threshold]]

#pagebreak()

#head("13.4")[Two points on a three-dimensional level curve] <sec-13-4>

By (81), $l + h = 1 - x$ and $\( 27 x + 4 \) l h = \( 2 x - 1 \)^2$. Combining fractions gives

#numbered("82", [$ sum_(i = 1)^3 frac(1, p_i \( x \) + 1 \/ 3) = 27 / 5 \, #h(1.4em) G \( p \( x \) \) = 1 / 5 . $]) <eq-82>

Write $e \( x \) = E \( p \( x \) \)$ and take $delta = 2^(- 21)$. Equation (38) gives $e \( 1 \/ 9 \) > e \( 0 \)$. For the opposite inequality apply $ln z lt.eq z - 1$ to the last two terms. At $x > 0$,

#numbered("83", [$ \( ln 2 \) \( e \( x \) - e \( 0 \) \) = sum_i p_i ln \( 2 p_i \) lt.eq x ln \( 2 x \) + x^2 - x + D \( x \) . $]) <eq-83>

Indeed $2 \( l^2 + h^2 \) - l - h = x^2 - x + D \( x \)$. Also $ln 2 gt.eq 1 \/ 2$, so $ln \( 2 delta \) = - 20 ln 2 lt.eq - 10$. Since $D \( delta \) lt.eq 9 delta$, the upper bound is strictly negative. For any level strictly between $e \( delta \)$ and $e \( 0 \)$, continuity gives

#numbered("84", [$ 0 < x_1 < delta < x_2 < 1 \/ 9 \, #h(1.4em) e \( x_1 \) = e \( x_2 \) . $]) <eq-84>

The diagonal states are both full rank and differ in their least eigenvalue. Use the first at time zero and the second at every other time. Equations (82) and (84) preserve both original readings. This completes Theorem 24.

#sub[Logical distinction]

Both conservation predicates hold on this jump. Its role is to disprove the inference to isospectrality from their conjunction. The pairs in §10 each disprove a single direction instead.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Arc.lean#L17")[Doublet.bounds] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Arc.lean#L29")[Doublet.least] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Arc.lean#L48")[Doublet.inverse\_sum] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Arc.lean#L59")[constant\_gain] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Dip.lean#L15")[log\_small] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Dip.lean#L28")[Doublet.falls] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Dip.lean#L59")[two\_hits]]

#pagebreak()

#head("13.5")[Reading the three thresholds] <sec-13-5>

Figure 4 plots $e \( x \) - e \( 0 \)$ along (81) at constant gain. The second panel enlarges the left endpoint. At height $\[ e \( delta \) - e \( 0 \) \] \/ 2$ the markers locate the two occurrences in (84).

#fig("figures/doublet.svg", alt:"Entropy deficit on the arc and a close-up near zero")

#cap[Figure 4. Full arc and detail, with the latter in units of $delta = 2^(- 21)$ horizontally and millionths of a bit vertically. Bisection approximates the markers. Existence follows from (83) and continuity.]

#sub[Three distinct questions]

#strong[One original reading.] For all history families, either law forces the other exactly for $d lt.eq 2$. Analyticity and full rank leave this threshold unchanged.

#strong[Both original readings.] Joint conservation on continuous histories determines isospectrality for $d lt.eq 3$. The two isolated solutions in dimension three explain the role of continuity.

#strong[Fixed measurements.] A single-type list needs $d - 1$ fractions to guarantee the other law universally. For continuous histories with $d gt.eq 2$, one entropy reading plus $d - 2$ gains also attains that total for isospectrality.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Dip.lean#L51")[Doublet.entropy\_continuous] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Dip.lean#L59")[Doublet.two\_hits] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Joint.lean#L16")[Doublet.distinct] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L24")[Paper.T12] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L105")[Paper.T20] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L134")[Paper.T24]]

#pagebreak()

#head("13.6")[Minimum total size across all allocations] <sec-13-6>

Choose a fixed list $T$ with any allocation between the two types of reading. One label specifies a type and a fraction. Say that $T$ detects isospectrality if, on every continuous history, constancy of every listed reading forces a constant spectrum.

#claim[#strong[Theorem 25. Minimum total size.] The shortest detecting list has length $d - 1$. The lower bound persists even if detection is required only for full-rank, analytic, periodic paths diagonal in one fixed basis.]

#sub[A stronger failure statement]

Let $\| T \| lt.eq d - 2$ and choose any omitted label $k$. Whenever $T union { k }$ contains an entropy entry, Theorem 19 keeps all listed readings fixed while varying $k$. Write $K_l$ for conservation of label $l$. Choosing an unused entropy fraction $v$ always gives a path satisfying

#numbered("85", [$ \( forall l in T \, med K_l \) med and med not K_(\( E \, v \)) . $]) <eq-85>

Isospectrality would preserve every diluted reading. This path therefore changes spectrum. If the list includes the source and omits the original target of the other type, the same argument works with $k = \( H \, 1 \)$.

#sub[Existence of an optimal list]

In the other direction, take $d - 1$ settings of a single type. The sufficiency proof of Theorem 20 even dispenses with continuity. For the collection $cal(T)$ of detecting lists and every nonnegative integer $n$,

#numbered("86", [$ \( exists T in cal(T) \, med \| T \| lt.eq n \) arrow.l.r.double d lt.eq n + 1 . $]) <eq-86>

This is an existence statement. It does not assert that every allocation at this size succeeds.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L139")[Paper.T25] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AnyList.lean#L13")[omitted\_label] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AnyList.lean#L42")[short\_list] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AnyList.lean#L55")[optimal\_list]]

#pagebreak()

#head("13.7")[The weakest pair condition for continuous paths] <sec-13-7>

The proof of the largest relation in §11.3 used a jump. If a model permits only continuous paths, one must ask whether the endpoints can be joined within a single level set. Fix a direction $F arrow.r H$.

For a relation $R$ on states, call a set $S$ compatible if $R \( X \, Y \)$ holds for all $X \, Y in S$, including $X = Y$. For every such set and real $c$, put

#numbered("87", [$ S_c = { X in S : F \( X \) = c } . $]) <eq-87>

Write $X tilde.op_(S_c) Y$ when some continuous path $\[ 0 \, 1 \] arrow.r S_c$ joins the two states. The subscript distinguishes this from spectral equality.

#claim[#strong[Theorem 26. Path component criterion.] The implication $K_F arrow.r.double K_H$ holds for all families of continuous paths respecting $R$ at every pair of times if and only if for every compatible $S$ and every $c$,]

#numbered("88", [$ X tilde.op_(S_c) Y quad arrow.r.double quad H \( X \) = H \( Y \) . $]) <eq-88>

#strong[Necessity.] Extend a joining path constantly to the left of zero and to the right of one. The resulting real-time history is continuous, every pair is compatible, and the source stays at $c$. Apply the implication to its singleton family.

#strong[Sufficiency.] Take the range of one history for $S$. Under source conservation the range lies in one $S_c$. Any two points are joined by the intervening trajectory segment. Hence the target is constant on that history. For an unrestricted choice of paths in a given state domain, it suffices to test the path components of each source level in that domain.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L143")[Paper.T26] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Components.lean#L23")[Arcs.curves\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Components.lean#L55")[Arcs.components\_iff]]

#pagebreak()

#head("13.8")[Why there need not be a largest relation] <sec-13-8>

Require either one of the two directions, or both. A reflexive symmetric relation is safe if it guarantees the chosen implications for every family of continuous paths subject to it. A largest safe relation must contain every safe relation under inclusion.

#claim[#strong[Theorem 27. Existence of a largest relation.] For continuous histories a largest safe relation exists exactly when $d lt.eq 2$. In higher dimensions (88) remains exact, but no single safe relation contains all the others.]

#sub[Proof]

For any states $X \, Y$ let $Delta$ be the diagonal relation and put

#numbered("89", [$ R_(X Y) = Delta union { \( X \, Y \) \, \( Y \, X \) } . $]) <eq-89>

Such a path takes at most two values. Any two distinct values would have to be $X \, Y$. A continuous image of the real line is connected, whereas two distinct states form a disconnected set. Every such path is therefore constant. Both directions are safe. Lean uses the intermediate value property of the continuous target reading directly.

Any largest safe relation $R_(*)$ would contain each $R_(X Y)$. Thus

#numbered("90", [$ R_(*) = union.big_(X \, Y) R_(X Y) = cal(D)_d times cal(D)_d . $]) <eq-90>

In dimension at least three, Theorem 17 supplies an analytic counterexample to safety of the full relation in either prescribed direction. Through dimension two, Theorem 12 makes the full relation safe.

An exact test for a given restriction and the existence of one weakest restriction are separate questions. The latter depends on whether jumps are allowed.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L146")[Paper.T27] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Greatest.lean#L16")[Arcs.edge\_pair] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Greatest.lean#L24")[Arcs.edge\_three] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Greatest.lean#L29")[Arcs.edge\_protects] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Greatest.lean#L51")[Arcs.greatest\_full] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Greatest.lean#L57")[Arcs.greatest\_iff]]

#pagebreak()

#head("14")[Formalization and verification] <sec-14>

#sub[Mathematical objects and Lean declarations]

The proofs use Lean 4.24.0 #basecite("10") and a pinned version of mathlib #basecite("11"). On a nonempty finite index type, a state is a complex matrix with proofs of positivity and unit trace. Spectral equality counts the indices for each real eigenvalue, retaining zeros and degeneracies.

The project preserves 36 source modules from #basecite("1") and 16 from #basecite("2"). It adds 87 proof modules and a top-level import. The mathlib revision matches both originals.

#sub[What was checked]

Paper.lean and PaperExtension.lean check D1--D7 and T1--T27 in order. The bilingual audit links every displayed equation, key intermediate arguments and hypotheses to their declarations. It checks parameter ranges, quantifier order and equality conditions.

Starting with only external dependencies, the kernel replays 2,422 declarations from 140 project modules. The audit also checks 583 distinct theorems, 518 in the unified theory and 65 from the two original works. The only transitive axioms are propositional extensionality, classical choice and quotient soundness.

#sub[Scope of verification]

The kernel checks formal statements and proofs. Their correspondence to the prose is audited separately. The external analytic continuation argument cited in §11.10, figure rendering and numerical markers, finite-precision inference and physical realizability remain outside the kernel checks.

#block(width:100%,above:8pt)[#text(size:10pt,fill:teal)[#link(repo.replace("/tree/","/blob/")+"/REVIEW.en.md")[Review tables]  ·  #link(repo.replace("/tree/","/blob/")+"/verification/README.md")[Rebuild guide]  ·  #link(repo.replace("/tree/","/blob/")+"/verification/SIGNATURES.txt")[Statements]  ·  #link(repo.replace("/tree/","/blob/")+"/verification/REPLAY.txt")[Kernel replay]]]

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Paper.lean#L28")[Paper.D1] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L93")[Paper.D7] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Paper.lean#L55")[Paper.T1] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L24")[Paper.T12] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L97")[Paper.T19] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L134")[Paper.T24] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L146")[Paper.T27]]

#pagebreak()

#head("15")[Discussion and conclusions] <sec-15>

#sub[What is unified]

With the maximally mixed reference and a common invariant score space, Definition 3 keeps both components. The weight $b delta_b$ gives predictive gain at prior $b$, and $d t \/ ln 2$ gives relative entropy in bits. A single optimal gain uses a different normalization from a bit count.

With a free second preparation, the individual spectra leave the relative eigenbasis unspecified. At equal priors two preparations of $\| 0 chevron.r$ give zero total gain. The pair $\| 0 chevron.r \, \| 1 chevron.r$ gives one, with both inputs still pure. A common unitary preserves the optimum of (2).

#sub[Levels of conservation]

Use (45), (46) or (47) for a fixed family, its subfamilies or all histories obeying a pair constraint. For continuous paths use (88). No largest relation then exists from dimension three on. Theorems 15 and 16 supply operational conditions for equivalence with isospectrality without requiring exact mixing and an actual visit. Theorem 7 derives conservation directly from its own dynamical and preparation hypotheses.

For a family yet to be chosen, Theorem 20 gives the worst-case cost of a fixed single-type protocol. For a given family, Theorem 21 identifies the exceptional-set bound. Assuming both original readings constant changes the question. In three dimensions the answer then depends on continuity.

#sub[Conclusion]

The common object identified by these tests is the whole finite-dimensional spectrum with its multiplicities. Symmetry and order may still be redistributed for a fixed group. Conservation of the sum alone establishes no law for subsystems, gravitational mass or spatial scale. The latter applications require the physical constraints and independent calibrations in #basecite("1").

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Contrast.lean#L10")[identical\_total] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Contrast.lean#L23")[orthogonal\_total] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Binary.lean#L97")[pair\_conservation] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L40")[Paper.T14] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L105")[Paper.T20] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L134")[Paper.T24] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L146")[Paper.T27]]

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
