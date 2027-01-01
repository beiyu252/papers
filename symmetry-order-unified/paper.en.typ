#import "layout.typ": *
#show: frame.with(false, "A Unified Definition and Conservation Law for Symmetry–Order Information", "Conservation of symmetry–order information")

#opener(false, [A Unified Definition and Conservation Law for Symmetry–Order Information], [From binary prediction and entropy rigidity to fields and gravity])

#sub[Abstract] <sec-front>

With a maximally mixed reference and fixed invariant scores, varying the prior of one binary experiment recovers symmetry and order for both definitions. The equal-prior gain $G$ is a point value. The entropy deficit $E$ is a weighted integral.

For optimal gain $G_t$ at prior $t$, including states with zero eigenvalues,

$ log_2 d - S_("vN") \( rho \) = frac(1, ln 2) integral_0^1 frac(G_t \( rho \), t) thin dif t . $

The two conservation laws are universally equivalent on arbitrary histories exactly for $d lt.eq 2$. Under a fixed real-linear equation, validity and constant entropy on a nontrivial interval force isospectrality. Given the generator, the sharp guarantee for sampling within prescribed open sets is $d^2 + 1$.

Without assuming a global unitary we characterize finite all-state conservation by preparation histories. In infinite dimensions a spectral representation and cost comparison for two inputs yield conservation from complete Cauchy data. Quantized tensor modes on an expanding background give a positive finite example without endpoint implementation in the chosen Gaussian representation. Lean 4 checks the mathematics. Application to our universe needs physical evidence.

#v(1fr)
#block(width:100%, inset:(top:9pt), stroke:(top:0.58pt+rule))[
  #labeltext[Keywords] #h(6pt)#text(size:10.4pt,fill:steel)[symmetry–order conservation, quantum relative entropy, binary prediction, entropy rigidity, fields, gravity, Lean 4]
]

#pagebreak()

#head("")[Contents I   Definitions and conservation laws] <sec-contents>

#tocrow("1", [Problem, background and main results], <sec-1>, sub: false)
#tocrow("2", [The binary prediction experiment], <sec-2>, sub: false)
#tocrow("3", [Two optimizations for symmetry and order], <sec-3>, sub: false)
#tocrow("4", [One definition indexed by a prior measure], <sec-4>, sub: false)
#tocrow("5", [A finite test for the full spectrum], <sec-5>, sub: false)
#tocrow("6", [Finite entropy tests by mixing], <sec-6>, sub: false)
#tocrow("7", [Conservation from preparation hypotheses], <sec-7>, sub: false)
#tocrow("8", [Finite tests for the scale family], <sec-8>, sub: false)
#tocrow("9", [One input through a unital channel], <sec-9>, sub: false)
#tocrow("10", [Two exact counterexamples in dimension three], <sec-10>, sub: false)
#tocrow("11", [What survives without preparation assumptions?], <sec-11>, sub: false)
#tocrow("12", [How many fractions are necessary?], <sec-12>, sub: false)
#tocrow("13", [Entropy equality on a polynomial segment], <sec-13>, sub: false)
#tocrow("14", [Entropy rigidity on one complete orbit], <sec-14>, sub: false)
#tocrow("15", [Continuing algebraic roots and logarithms], <sec-15>, sub: false)
#tocrow("16", [Punctured disks and finite returns], <sec-16>, sub: false)
#tocrow("17", [A second proof using the product as parameter], <sec-17>, sub: false)
#tocrow("18", [Differential algebra in the original time], <sec-18>, sub: false)
#tocrow("19", [Local analytic labels from power sums], <sec-19>, sub: false)
#tocrow("20", [Exactly which monomials are constant], <sec-20>, sub: false)

#sub[Conventions]

Time $s$, preparation prior $t$ and retained fraction $r$ are independent. Fix $d gt.eq 1$, $a = 1 \/ d$ and $u = a I$. Spectra include multiplicity and zeros. Sections 14--35 reuse letters locally, including $a$ for a limit point and $t$ for time.

We write $ln$ for the natural logarithm. Von Neumann entropy and relative entropy $D_2$ use bits. The subscript is the base. The group has probability measure $mu$ and the weight on priors is $nu$.

#sub[Reading guide]

Sections 11--13 compare the laws. Section 11.10 poses the orbit question and §§14--20 prove the global result. The next page covers finite intervals and sampling.

#pagebreak()

#head("")[Contents II   Finite intervals and sampling] <sec-window>

#tocrow("21", [A finite interval determines the orbit], <sec-21>, sub: false)
#tocrow("22", [Analytic readings and rank], <sec-22>, sub: false)
#tocrow("23", [Drift data need one valid anchor], <sec-23>, sub: false)
#tocrow("24", [Testing for a generator without specifying one], <sec-24>, sub: false)
#tocrow("25", [Recovering a model from local translates], <sec-25>, sub: false)
#tocrow("26", [Conditions on the spectrum alone], <sec-26>, sub: false)
#tocrow("27", [Exact sampling with no dimension bound], <sec-27>, sub: false)
#tocrow("28", [Finite tests at fixed dimension], <sec-28>, sub: false)
#tocrow("29", [Analytic zeros isolated at fixed parameters], <sec-29>, sub: false)
#tocrow("30", [Explicit sufficient counts for entropy alone], <sec-30>, sub: false)
#tocrow("31", [A lower bound even for a known generator], <sec-31>, sub: false)
#tocrow("32", [An exact criterion with reading errors], <sec-32>, sub: false)
#tocrow("33", [Allowing errors in the measured matrix], <sec-33>, sub: false)
#tocrow("34", [Both errors must be controlled at common samples], <sec-34>, sub: false)
#tocrow("35", [Exact counts for a given generator], <sec-35>, sub: false)

#sub[How much time is needed?]

For the finite interval see Theorem 39. Section 22 removes the logarithmic obstruction at zero eigenvalues before invoking §§14--19. Theorems 47 and 49 cover hidden variables and moment data respectively.

#sub[Which quantities are fixed?]

With no bound on dimension see Theorem 51. For spectra or drift see Theorem 53. For entropy alone see Theorem 55 for an unknown generator and Theorems 69--70 for the sharp count with a given generator. For errors see Theorem 65 and (305).

The next page covers conservation without a global unitary and the formalization.

#pagebreak()

#head("")[Contents III   Fields and gravity] <sec-cosmos>

#tocrow("36", [Conservation without a global unitary], <sec-36>, sub: false)
#tocrow("37", [Information from two costs], <sec-37>, sub: false)
#tocrow("38", [Where does the reference come from?], <sec-38>, sub: false)
#tocrow("39", [Integration and spectra in infinite dimension], <sec-39>, sub: false)
#tocrow("40", [Priors with a limit point determine the spectrum], <sec-40>, sub: false)
#tocrow("41", [Physical histories, gauge and Cauchy data], <sec-41>, sub: false)
#tocrow("42", [Infinitely many modes on an expanding spacetime], <sec-42>, sub: false)
#tocrow("43", [A quantum field in an expanding universe], <sec-43>, sub: false)
#tocrow("44", [From field generators to a von Neumann algebra], <sec-44>, sub: false)
#tocrow("45", [Empirical scope and a gravity derivation], <sec-45>, sub: false)
#tocrow("46", [Formalization and verification], <sec-46>, sub: false)
#tocrow("47", [Discussion and conclusions], <sec-47>, sub: false)
#tocrow("", [References I], <sec-refs>, sub: false)
#tocrow("", [References II   Fields and gravity], <sec-fieldrefs>, sub: false)

#sub[From preparation to dynamics]

Section 36 keeps the finite-dimensional definition. Sections 37--40 extend it to two specified inputs, with prior $t$ or $s$ and $K$ in nats. Sections 41--44 derive conservation from field equations, using $tau$ for conformal time. Section 45 separates physical inputs and conclusions.

#sub[Checking the proofs]

Footer links lead to Lean sources. The review tables cover D1--D10, T1--T98, 484 numbered equations and 245 auxiliary steps. See §46 for verification.

#pagebreak()

#head("1")[Problem, background and main results] <sec-1>

In a closed quantum experiment we can ask how much a measurement reduces prediction error, or how far the whole state falls short of maximal entropy. The first question depends on a preparation protocol and a loss function. The second depends only on the spectrum. Comparing their conservation laws requires an experiment to which both apply.

#sub[Two starting points]

Sections 23--25 of #basecite("1") define symmetry and order by restricted prediction and a residual experiment. The single-state version uses $u$ as a reference. Section 1 of #basecite("2") uses $D_2 \( sigma parallel u \)$ and $D_2 \( rho parallel sigma \)$ for a compact-group average $sigma$. We match the two components by restricting the scores in #basecite("1") to the invariant space of that same action. Section 8 treats the separate nonlinear scale construction in Section 3 of #basecite("1").

Quantum estimation under quadratic loss goes back to Personick #basecite("3"). Risk and divergence in binary experiments have a general theory #basecite("4"). Integral relations between relative entropy and chi-squared divergence appear in #basecite("5"). The entropy increase under twirling is the relative entropy of asymmetry #basecite("6"). These results provide the background for our integral representation.

#sub[From definitions to conservation]

Sections 2--4 derive both definitions from one experiment. Sections 5--10 study measurements and preparations forcing isospectrality. Sections 11--13 separate the quantifiers in the implications and give exact tests, optimal counts and dimension thresholds for continuous paths.

Section 11.10 poses the single-orbit problem. Sections 14--35 treat continuation, intervals and sampling. Sections 36--45 derive conditions from preparations, observables and Cauchy evolution and analyze gravitational examples.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Bridge.lean#L58")[first\_paper] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Information.lean#L42")[prediction\_case] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperOrbit.lean#L22")[Paper.T28] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L49")[Paper.T71] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperClosure.lean#L26")[Paper.T96]]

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

Theorem 28 proves the converse for globally valid paths. Sections 15--16 justify the continuation in #basecite("2"), §17. Theorem 39 needs validity and equal entropy only on a short open interval or on samples with a real cluster point.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L86")[Paper.T18] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Orbit.lean#L28")[Orbit.shifted] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Orbit.lean#L55")[Orbit.state] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Orbit.lean#L74")[Orbit.resolvent] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Autonomous.lean#L52")[Orbit.autonomous] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Autonomous.lean#L66")[exact\_failure] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperOrbit.lean#L22")[Paper.T28] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSamples.lean#L21")[Paper.T35] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperWindow.lean#L16")[Paper.T39]]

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

#head("14")[Entropy rigidity on one complete orbit] <sec-14>

#claim[#strong[Theorem 28. Complete orbit.] Let $A \( s \)$ be a density matrix in fixed finite dimension for every real time, with $dot(A) \( s \) = L \( A \( s \) \)$ for one fixed real-linear operator $L$. The following are equivalent. Each implies constant $G$.]

#numbered("91", [$ E \( A \( s \) \) = upright(c o n s t) med arrow.l.r.double med upright(s p e c) thin A \( s \) = upright(c o n s t) $]) <eq-91>

#numbered("92", [$ arrow.l.r.double quad "Tr" \( P_lambda \( s \) dot(A) \( s \) \) = 0 quad \( forall s \, med lambda in upright(s p e c) thin A \( s \) \) . $]) <eq-92>

Here $P_lambda \( s \)$ projects onto the whole eigenspace. By §7.2 the remaining step is entropy to spectrum. Constant $G$ is insufficient by Theorem 18. Positivity for other initial data is unnecessary.

#sub[The sum and the complex trace]

By §4.2, $D_2 \( sigma parallel u \) + D_2 \( A parallel sigma \) = E \( A \)$ for any fixed compact group action, with finite terms even for singular states. Real differentiation of $A^(*) = A$ gives $dot(A)^(*) = dot(A)$. Conjugation and cyclicity give $overline("Tr" \( P_lambda dot(A) \)) = "Tr" \( dot(A) P_lambda \) = "Tr" \( P_lambda dot(A) \)$. Vanishing of the real part is thus equivalent to (92).

#sub[Plan of proof]

Sections 14--16 prove Theorem 18 of #basecite("2"), §17, including logarithm branches, finite covers and infinity. Section 17 gives a second proof using the product itself as parameter. Section 18 uses differential algebra without complex loops. Section 19 reduces the data to a sequence of equal readings with a finite accumulation point.

#numbered("93", [$ H_(*) \( A \) = sum_j lambda_j ln lambda_j = \( ln 2 \) E \( A \) - ln d . $]) <eq-93>

We use the natural-log sum (93), with $0 ln 0 = 0$.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperOrbit.lean#L22")[Paper.T28] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperOrbit.lean#L111")[Paper.T28\_source] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperOrbit.lean#L127")[Paper.T28\_compact] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperOrbit.lean#L104")[Paper.full\_trace\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LoopOrbit.lean#L18")[monodromy\_rigidity] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LoopOrbit.lean#L23")[loop\_rigidity] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/EntropyOrbit.lean#L38")[EntropyOrbit.equivalence]]

#pagebreak()

#head("14.1")[Implications for families of orbits] <sec-14-1>

#claim[#strong[Theorem 29. Orbitwise consequence.] Suppose each history in $Gamma$ meets the hypotheses of Theorem 28. The operator $L$ may depend on the history. Conservation of $E$ is equivalent to isospectrality along every history and implies conservation of $G$.]

#numbered("94", [$ \( forall A in Gamma \) \( exists L_A \) \( forall s in bb(R) \) quad dot(A) \( s \) = L_A \( A \( s \) \) . $]) <eq-94>

#strong[Proof.] Fix $A$, apply Theorem 28 and quantify over $A$. Conversely the spectral sums in (3) and (93) depend only on the spectrum with multiplicities. The argument never compares two different histories at a given time.

#sub[Relation to §11]

Section 11 allows arbitrary histories. Preparation conditions turn one equality into equalities at several mixing fractions. Here a single operator constrains the time curve. The implication from $E$ to $G$ needs neither convexity of the family nor an actual visit to the maximally mixed state.

For the converse take just the orbit (59). Its singleton family is convex and $G = 1 \/ 5$ throughout, yet $E$ varies. Even orbitwise isospectrality supplies no construction here of one unitary group implementing all histories at once.

With a compact group average $sigma$, the same conversion applies at each time in (94). Even if the eigenprojections rotate, the sum still depends only on the spectrum. Separate conservation of the two terms is not assumed.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperOrbit.lean#L34")[Paper.T29] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/EntropyOrbit.lean#L48")[EntropyOrbit.family] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/EntropyOrbit.lean#L59")[EntropyOrbit.prediction] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L78")[Paper.T17] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L86")[Paper.T18]]

#pagebreak()

#head("14.2")[Differentiating scalar observations] <sec-14-2>

Let $V$ be the real vector space of complex matrices. The solution $A \( s \) = exp \( s L \) A \( 0 \)$ is real analytic. Consider the following complex space of functions, where complex scalars act on the output of an observation.

#numbered("95", [$ cal(V) = { s mapsto b \( A \( s \) \) : b in "Hom"_(bb(R)) \( V \, bb(C) \) } . $]) <eq-95>

It has finite dimension. Compactness of the state set bounds every function in it. Differentiation $T$ replaces $b$ by $b compose L$. Uniqueness of derivatives makes this independent of the representative and makes $T$ complex linear.

#sub[Excluding Jordan chains of length two]

Suppose $f' = w f + g$ and $g' = w g$. Fix any $a in bb(R)$ and set $r = 2 a - s$. The product rule cancels $w$, giving

#numbered("96", [$ g \( s \) g \( r \) = g \( a \)^2 \, #h(1.4em) frac(d, d s) \[ f \( s \) g \( r \) \] = g \( a \)^2 . $]) <eq-96>

The second product is bounded, so its constant slope is zero and $g \( a \) = 0$. This holds at every $a$. For $D = T - w I$ we have $ker D^2 = ker D$. Applying this to $D^(m - 2) f$ repeatedly reduces all higher kernels to the first.

The square of $g \( a \)$ is an ordinary complex square. In fact the second product equals $f \( a \) g \( a \) + \( s - a \) g \( a \)^2$. A nonzero slope would give unbounded modulus as $s$ tends to positive infinity. The argument decomposes only scalar functions seen on this orbit. It places no restriction on Jordan blocks of $L$ in other subspaces.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/OrbitObservations.lean#L37")[Observations.time\_operator] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/OrbitObservations.lean#L52")[Observations.bounded] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/OrbitObservations.lean#L61")[orbit\_analytic] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/BoundedChain.lean#L35")[BoundedChain.reflection] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/BoundedModes.lean#L16")[BoundedChain.no\_chain]]

#pagebreak()

#head("14.3")[Frequencies and the phase closure] <sec-14-3>

Over the complex numbers the generalized eigenspaces span $cal(V)$. Each equals its ordinary eigenspace by the preceding argument. Take a finite spanning family of eigenfunctions. For $f' = w f$, multiplying by $exp \( - w s \)$ gives zero derivative. Hence

#numbered("97", [$ f \( s \) = f \( 0 \) e^(w s) \, #h(1.4em) f eq.not 0 med arrow.r.double med "Re" w = 0 . $]) <eq-97>

The final step uses boundedness in both time directions. Since every matrix entry is an observation, there are common real frequencies $omega_j$ and constant matrices $B_j$ such that

#numbered("98", [$ u \( s \)_j = e^(i omega_j s) \, #h(1.4em) A \( s \) = R \( u \( s \) \) \, quad R \( z \) = sum_j z_j B_j . $]) <eq-98>

#sub[Where constant entropy extends]

Let $K$ be the closure of $u \( bb(R) \)$ in the unit torus. It is compact, contains the identity and is closed under coordinatewise multiplication. If $H_(*) = c$ on the orbit, then

#numbered("99", [$ z in K quad arrow.r.double quad R \( z \) gt.eq 0 \, quad "Tr" R \( z \) = 1 \, quad H_(*) \( R \( z \) \) = c . $]) <eq-99>

Indeed the state set is compact and the spectral sum is continuous there, using the extension of $x ln x$ at zero. Its level set stays compact in matrix space. Take the preimage under the continuous map $R$.

The closure can be a proper subset of the torus. For example, a zero frequency fixes one coordinate at $1$. We vary only directions realized in the closure. Sections 14.4--14.5 construct the directions and justify this approximation.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/BoundedModes.lean#L43")[finite\_modes] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Oscillations.lean#L15")[Phases.solution] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Oscillations.lean#L27")[pure\_frequency] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MatrixPhases.lean#L29")[Phases.expansion] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PhaseClosure.lean#L44")[joint\_compact] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MatrixPhases.lean#L64")[extend\_level]]

#pagebreak()

#head("14.4")[Admissible integer directions] <sec-14-4>

Frequencies may satisfy integer relations. For an integer vector $k$ put $v_k \( theta \)_j = e^(i k_j theta)$. Call the direction admissible when

#numbered("100", [$ n in bb(Z)^m \, quad n dot.op omega = 0 quad arrow.r.double quad n dot.op k = 0 . $]) <eq-100>

The additive group generated by the frequencies is finitely generated and torsion free. Take an integral basis $r_1 \, dots.h \, r_ell$. Expanding the frequencies in this basis, uniqueness makes every row $k_alpha$ admissible and gives

#numbered("101", [$ omega_j = sum_alpha k_(alpha j) r_alpha \, #h(1.4em) u \( s \) = product_alpha v_(k_alpha) \( r_alpha s \) . $]) <eq-101>

#sub[A bounded primitive for a translation difference]

Fix an admissible direction. Take a finite complex linear combination $F \( s \, theta \)$ of the following functions. Products add the indices $n$, so this class is closed under multiplication.

#numbered("102", [$ exp #h(-1em) \( i \[ \( n dot.op omega \) s + \( n dot.op k \) theta \] \) \, #h(1.4em) n in bb(Z)^m . $]) <eq-102>

For any real $a \, b$, the difference $F \( s - a \, 0 \) - F \( s \, b \)$ has a bounded primitive. Terms with $n dot.op omega = 0$ cancel by (100). For every other term divide by $i \( n dot.op omega \)$ to obtain a bounded primitive, then sum.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/IntegralCoordinates.lean#L22")[ProductParameter.decompose] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PhaseReduction.lean#L33")[Phases.product\_form] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PhaseClosure.lean#L50")[Phases.joint\_mul] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Resonance.lean#L51")[Phases.translated] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Waves.lean#L56")[Phases.wave\_primitive]]

#pagebreak()

#head("14.5")[Why each whole circle lies in the closure] <sec-14-5>

Use a positive function $P$ on the torus with a unique maximum at the identity. The function $P \( u \( s \) v_k \( theta \) \)$ and all its natural powers are sums of the preceding kind, since the real part of a unit complex number is half the sum of that number and its inverse.

#numbered("103", [$ P \( z \) = 1 + sum_(j = 1)^m \( 1 + "Re" z_j \) \, #h(1.4em) P \( 1 \) = 1 + 2 m . $]) <eq-103>

If $v_k \( b \) in.not K$, the maximum $r$ of $P \( z v_k \( - b \) \)$ on $K$ is below $P \( 1 \)$. Choose $r < q < P \( 1 \)$. For each $z in K$, take $u \( a \)$ close enough to $z$ that $P \( z u \( - a \) \) > q$. Compactness gives a finite cover by these open sets. Write $T$ for its times.

#numbered("104", [$ sum_(a in T) P \( u \( s - a \) \)^N - \# T thin P \( u \( s \) v_k \( - b \) \)^N gt.eq q^N - \# T thin r^N . $]) <eq-104>

Choose $N$ with $\( q \/ r \)^N > \# T$. The left side has a bounded primitive, but the right side is a positive constant. The mean value theorem on the real part gives a contradiction. Thus every admissible $v_k \( b \)$ lies in $K$. This proves precisely the phase approximation needed.

The left side of (104) sums translated differences, each covered by (102). At least one term from the finite cover exceeds $q^N$ and the others remain nonnegative. This is why the lower bound holds uniformly in $s$. Strict separation at a single time would not suffice.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PhasePeak.lean#L52")[Phases.cover] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PeakCombination.lean#L35")[Phases.peak\_mem] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FiniteTranslates.lean#L14")[Phases.translate\_nonpos] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FiniteTranslates.lean#L28")[Phases.impossible] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PhaseReduction.lean#L15")[Phases.reaches]]

#pagebreak()

#head("14.6")[Reduction to a single circle] <sec-14-6>

Fix $z in K$ and an admissible direction $k$. Then $z v_k \( theta \) in K$ for every real $theta$. With $zeta = e^(i theta)$ as complex variable, the restriction to this circle is a matrix Laurent polynomial.

#numbered("105", [$ C \( theta \) = R \( z v_k \( theta \) \) = sum_j z_j zeta^(k_j) B_j . $]) <eq-105>

Equation (99) gives the state condition and constant $H_(*)$ for $C \( theta \)$. If every such circle is isospectral, set $F_n \( z \) = "Re" "Tr" \( R \( z \)^n \)$. Then

#numbered("106", [$ F_n \( z v_k \( theta \) \) = F_n \( z \) \, #h(1.4em) F_n \( u \( s \) \) = F_n \( 1 \) . $]) <eq-106>

For the second identity apply the first to successive factors in (101). With no nonzero frequency we have $u \( s \) = 1$ directly. Finite interpolation recovers the spectrum with multiplicity from all power sums.

#sub[Local target on a circle]

The next three pages treat real analytic density matrix curves. They reduce the circle to a local question. For positive real analytic germs algebraic over $bb(C) \( e^(i theta) \)$, does constant $sum f_j ln f_j$ force each germ to be constant? Sections 15--16 prove that it does.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PhaseReduction.lean#L46")[Phases.transfer] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LaurentCircle.lean#L30")[Phases.arc\_field] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LaurentCircle.lean#L55")[Phases.circle\_of] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/EntropyCircles.lean#L31")[Phases.phase\_moments] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/EntropyCircles.lean#L43")[Phases.from\_criterion]]

#pagebreak()

#head("14.7")[Accumulation with fixed multiplicities] <sec-14-7>

For a real analytic density matrix curve $C \( s \)$ take any labelling $p_i \( s \)$ of its eigenvalues. For each natural $n$ the following function is analytic. This needs only Hermiticity and analytic entries. Nonnegativity will be used for entropy.

#numbered("107", [$ m_n \( s \) = sum_i p_i \( s \)^n = "Re" "Tr" \( C \( s \)^n \) . $]) <eq-107>

#sub[Recording zeros and coincidences]

Let $S$ be an uncountable set of equal-entropy times, for example the entire real line. Attach a finite discrete label and take the graph

#numbered("108", [$ s mapsto \( s \, p \( s \) \, { i : p_i \( s \) = 0 } \, { \( i \, j \) : p_i \( s \) = p_j \( s \) } \) . $]) <eq-108>

The graph is second countable. If every point were isolated, distinct points would require distinct isolating basic opens, making it countable. Thus at some $a in S$ other samples approach $a$ with $p \( s \) arrow.r x = p \( a \)$ and both discrete markers unchanged.

We check identities on these samples before using analytic uniqueness. The chosen point may have repeated roots. The markers need not agree at an arbitrary prescribed accumulation point. Section 19 treats that case separately.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TimeContinuation.lean#L17")[TimeContinuation.moments] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RecurringPattern.lean#L15")[Recurring.graph] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RecurringPattern.lean#L50")[Recurring.recurring] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RecurringPattern.lean#L65")[Recurring.same\_zero] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SpectralCoordinates.lean#L49")[SpectralChart.polynomials]]

#pagebreak()

#head("14.8")[Analytic coordinates at a repeated root] <sec-14-8>

For $x = p \( a \)$ put $B_i = { j : x_j = x_i }$. Interpolate at the distinct values $x_j$ and integrate the polynomial term by term to find $P_i$ satisfying

#numbered("109", [$ P'_i \( x_j \) = frac(upright(bold(1))_({ j in B_i }), \# B_i) . $]) <eq-109>

For every vector $y$ define

#numbered("110", [$ Phi_i \( y \) = y_i + sum_j \( P_i \( y_j \) - P'_i \( x_j \) y_j \) \, #h(1.4em) D Phi \( x \) = I . $]) <eq-110>

Each parenthesis has zero derivative at the relevant component of $x$. For $y$ constant on each block, the subtracted terms sum to $y_i$. Thus $Phi_i \( y \) = sum_j P_i \( y_j \)$. Let $Psi$ be the local analytic inverse at $x$ and put

#numbered("111", [$ f \( s \) = Psi #h(-1em) ((sum_j P_i \( p_j \( s \) \))_i) . $]) <eq-111>

By (107) this is analytic near $a$. The inverse gives $f \( a \) = x$ and $f \( s \) = p \( s \)$ on the samples of §14.7 sufficiently close to the graph point. This avoids inverting the ordinary power-sum map at a repeated root.

Indeed $\( D Phi \( x \) h \)_i = h_i + sum_j \( P'_i \( x_j \) - P'_i \( x_j \) \) h_j = h_i$ for any direction $h$. On the samples preserving equality within each block, the correction cancels because $sum_(j in B_i) y_j \/ \# B_i = y_i$. Invertibility holds on the full coordinate space. Recovery from the power sums is used only on selected samples.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SpectralCoordinates.lean#L49")[SpectralChart.polynomials] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SpectralCoordinates.lean#L85")[SpectralChart.identity\_jacobian] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LocalBranches.lean#L29")[SpectralChart.chart\_inverse] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LocalBranches.lean#L38")[SpectralChart.select]]

#pagebreak()

#head("14.9")[From local positive roots to the entire spectrum] <sec-14-9>

Identify analytic functions agreeing near $a$ as one germ. Use the fraction field of complex-valued real analytic germs. If a subfield $B$ contains all matrix entry germs, each $f_i$ is algebraic over $B$. The following identity holds on the samples and its left side is real analytic, so it holds near $a$.

#numbered("112", [$ det \( f_i \( s \) I - C \( s \) \) = 0 . $]) <eq-112>

If $f_i \( a \) = 0$, the zero marker supplies accumulating zeros, so this germ vanishes. Temporarily replace each such entry by $1$, obtaining $g_i$. Both contributions are zero. This auxiliary list need not have unit trace. Every other entry is strictly positive nearby. Thus

#numbered("113", [$ sum_i g_i \( s \) ln g_i \( s \) = c \, #h(1.4em) g_i \( a \) > 0 . $]) <eq-113>

This follows by analytic uniqueness on the samples. For (105) use $B = bb(C) \( e^(i s) \)$. Once the positive germs are constant, restore the zero slots. Every power sum is constant on the samples and therefore on the real axis by analyticity of $m_n$. Interpolation recovers the whole spectrum, including collisions away from the samples.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DeterminantGerm.lean#L40")[DeterminantGerm.continues] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DeterminantGerm.lean#L63")[DeterminantGerm.algebraic] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ZeroBranches.lean#L46")[SpectralChart.via\_positive] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TimeContinuation.lean#L38")[TimeContinuation.via\_criterion] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TimeContinuation.lean#L23")[TimeContinuation.continue\_spectrum]]

#pagebreak()

#head("15")[Continuing algebraic roots and logarithms] <sec-15>

Write $z \( s \) = e^(i s)$ and relabel the positive germs in (113) as $f_i$. Assume each is algebraic over $bb(C) \( z \)$. Since $z' \( s \) = i z \( s \) eq.not 0$, the germ of $z$ is transcendental over the constants. Otherwise its values on an interval belong to the finite root set of a nonzero polynomial and continuity makes it constant.

#sub[One equation per label]

In $bb(C) \( z \) \[ w \]$ take the minimal polynomial $m$ of $f_i$. Its constant coefficient is nonzero. Characteristic zero implies separability, so $u m + v partial_w m = 1$ for some $u \, v$. Clear denominators separately in $m \, u \, v$, writing $P_i = b m$, $U = d u$, $V = e v$. Then

#numbered("114", [$ \( e U \) P_i + \( d V \) partial_w P_i = b d e eq.not 0 \, #h(1.4em) P_i \( z \, 0 \) equiv.not 0 . $]) <eq-114>

#numbered("115", [$ P_i in bb(C) \[ z \, w \] \, #h(1.4em) P_i \( z \( s \) \, f_i \( s \) \) = 0 . $]) <eq-115>

This implements the square-free step of #basecite("2") one root at a time. Repeated factors keep all their entropy slots. Roots of different equations may meet. Simplicity is required within each individual equation.

Here $b \, d \, e$ are nonzero polynomials in $z$. Clearing denominators first produces an identity of germs, hence an equality on a short right interval. Both sides are analytic, so it extends to a neighborhood of $a$ on both sides. Intersect the resulting neighborhoods for the finitely many labels.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/CircleElement.lean#L30")[Monodromy.angle\_trans] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/BranchModel.lean#L14")[BranchModel.parameter\_model] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ClearBranches.lean#L51")[ClearBranches.model] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ClearBranches.lean#L27")[ClearBranches.bezout] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/BranchModel.lean#L72")[BranchModel.local\_equation]]

#pagebreak()

#head("15.1")[Regular points and local logarithms] <sec-15-1>

Call $z$ regular when each $P_i \( z \, dot.op \)$ retains its degree, has nonzero constant coefficient and is separable. Write $Omega$ for the regular locus. Excluding the zeros of the leading and constant coefficients and of the right side of (114) suffices. Thus $bb(C) \\ Omega$ is finite and $Omega$ is open. Infinity will be handled separately.

Choose $b$ near $a$ with $z_0 = e^(i b) in Omega$, keeping all root equations, positivity and (113) valid near $b$. Finitely many bad values cannot cover a nonconstant arc.

#sub[Solving for the logarithm itself]

#numbered("116", [$ cal(F) \( z \, ell \) = \( z \, P_i \( z \, e^ell \) \) \, #h(1.4em) det D cal(F) = e^ell partial_w P_i \( z \, e^ell \) . $]) <eq-116>

At any $P_i \( z_0 \, e^(ell_0) \) = 0$ this derivative is invertible. Apply the local holomorphic inverse to $\( z \, 0 \)$ and take its second component. This gives the unique local solution $L_i$ with any specified initial logarithm $ell_0$.

#numbered("117", [$ P_i \( z \, exp L_i \( z \) \) = 0 \, #h(1.4em) L_i \( z_0 \) = ell_0 . $]) <eq-117>

Local uniqueness holds even for continuous solutions. If $z$ and $ell$ are close enough to the initial data and satisfy the equation, $\( z \, ell \)$ lies in the region where the inverse is unique. Thus $ell = L_i \( z \)$. This is the pointwise uniqueness used for paths in §15.2.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RegularFiber.lean#L19")[regular\_cofinite] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RegularFiber.lean#L49")[BranchModel.simple] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/HolomorphicRoot.lean#L38")[BranchModel.invertible] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/HolomorphicRoot.lean#L64")[BranchModel.log\_chart] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/CircleElement.lean#L24")[Monodromy.angle\_avoid]]

#pagebreak()

#head("15.2")[Uniform charts and lifts of continuous paths] <sec-15-2>

#claim[#strong[Theorem 30. Path lifting.] For this finite system let $gamma : \[ 0 \, 1 \] arrow.r Omega$ be continuous and prescribe logarithms $ell$ of roots at the start. A unique continuous lift $F$ satisfies the equations below. Locally along the path it is a holomorphic solution in the base coordinate composed with $gamma$.]

#numbered("118", [$ F \( 0 \) = ell \, #h(1.4em) P_i \( gamma \( t \) \, exp F_i \( t \) \) = 0 . $]) <eq-118>

#strong[Uniform chart.] Choose an initial log for every root of each equation at one point and apply (117). Shrink to one disk so that exponentials remain distinct within each equation. Their number still equals the degree, so every root at every point is covered. Any prescribed logarithm inside this disk is obtained by adding a constant integral period to the appropriate branch.

#strong[Lift.] Consider parameters reachable by a lift from zero. Between nearby parameters the path stays in one disk. Extend by gluing forward or restrict backward. Reachability is locally constant and holds at zero, hence everywhere. Two lifts agree on an open set by local uniqueness and on a closed set by continuity. They agree throughout. The same local uniqueness supplies the holomorphic representation.

At each parameter $t$, choose the disk first, then a relatively open interval about $t$ mapping entirely into that disk. Given a lift up to an earlier parameter, paste on the next closed interval at the common value. The pasting lemma gives continuity, including at the two endpoints. No derivative of the path is required.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperOrbit.lean#L42")[Paper.T30] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RootNeighborhood.lean#L50")[BranchModel.neighborhood] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RegularDisks.lean#L32")[Monodromy.Good.disk] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PathLifting.lean#L56")[Monodromy.path\_lift] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/UniquePathLift.lean#L21")[Monodromy.FollowsLog.unique] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/UniquePathLift.lean#L37")[Monodromy.FollowsLog.germs]]

#pagebreak()

#head("15.3")[Continuation chains and labelled returns] <sec-15-3>

Keep the root labels fixed, write $e^ell$ for coordinatewise exponentiation, and put $tau = 2 pi i$. The space of regular logarithm values is

#numbered("119", [$ cal(X) = { \( z \, ell \) : z in Omega \, med P_j \( z \, e^(ell_j) \) = 0 med \( forall j \) } . $]) <eq-119>

A step joins two points on the graph of one tuple of holomorphic solutions over a connected open set. Allow zero steps and finite concatenations, writing $tilde.op$ for the resulting relation. Each step can be reversed or translated at both ends by the same $tau n$.

This is exactly path connectivity in $cal(X)$. A connected open subset of the plane is path connected, so each step has a graph path. Conversely a lifted path lies locally on a single chart, making its class locally constant. Connectedness of the parameter interval places its endpoints in the same class.

#sub[Fixing a base point and initial values]

#numbered("120", [$ cal(N) = { n in bb(Z)^r : \( z_0 \, ell^0 \) tilde.op \( z_0 \, ell^0 + tau n \) } . $]) <eq-120>

Here $r$ is the list length. Loops may permute roots. Formula (120) keeps precisely the returns restoring each label, with every logarithmic increment recorded.

The increment in (120) is unambiguous. For a loop restoring the labels, the exponential of each difference between final and initial logarithms is $1$, so the difference is some $tau n_i$. Conversely a path in the definition projects to just such a loop, whose lift is fixed by Theorem 30.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ContinuationChain.lean#L42")[Monodromy.Chain.shift] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ReachableTuples.lean#L15")[Monodromy.along] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PathMonodromy.lean#L52")[Monodromy.chain\_iff\_joined] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PathMonodromy.lean#L56")[Monodromy.returns\_iff]]

#pagebreak()

#head("15.4")[From real entropy to a holomorphic identity] <sec-15-4>

Choose $ell_j^0 = ln f_j \( b \)$ and apply (117) at $z_0 = e^(i b)$. On the nearby real arc, $ln f_j \( s \)$ and $L_j \( z \( s \) \)$ solve the same logarithmic equation continuously with the same initial value. They agree. The chosen logs there are real logs of positive roots.

#numbered("121", [$ lambda_j \( z \) = e^(L_j \( z \)) \, #h(1.4em) cal(H)_L \( z \) = sum_j e^(L_j \( z \)) L_j \( z \) . $]) <eq-121>

The function $cal(H)_L$ is holomorphic and equals $c$ on the arc by (113). Since $z' \( b \) eq.not 0$, distinct arc points accumulate at the base point. The complex identity theorem gives

#numbered("122", [$ cal(H)_L \( z \) equiv c quad \( z upright(" near ") z_0 \) . $]) <eq-122>

#sub[Why the constant travels along a chain]

At a junction, solutions with the same logarithm values have identical germs by local uniqueness. The identity holds first on a small part of the next chart, then throughout it by connectedness and analytic uniqueness. Induction along a finite chain gives the same constant germ at every reachable endpoint.

The identity theorem for the real arc needs an accumulation point interior to the holomorphic domain. The arc itself need have no complex interior. The logarithms in the identity are carried along with the solution. Resetting them to principal values in another chart would discard the increments recorded by (120).

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RealSheet.lean#L14")[ProductParameter.enter] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/CircleElement.lean#L15")[Monodromy.angle\_separate] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RegularStart.lean#L58")[ProductParameter.extend] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/CircleProducts.lean#L16")[Monodromy.positive\_arc] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/EntropyPeriod.lean#L44")[Monodromy.Chain.entropic]]

#pagebreak()

#head("15.5")[Constraints from return periods] <sec-15-5>

#claim[#strong[Theorem 31. Returns and products.] Given logarithm germs at a regular base point, (122) implies (123) for every $n in cal(N)$. For each integer vector $k$ orthogonal to all returns, the product (124) is constant at all reachable points. The product conclusion needs only the regular algebraic system and orthogonality.]

#numbered("123", [$ sum_j n_j lambda_j \( z \) = 0 quad \( n in cal(N) \, med z upright(" near ") z_0 \) . $]) <eq-123>

The returned germs equal $L + tau n$ by their values at the base point. Subtract (122) and divide by $tau$. All relations hold on one disk. First choose a common disk of holomorphy for the $L_j$, then apply the identity theorem for each $n$.

#numbered("124", [$ H_k \( ell \) = sum_j k_j ell_j \, #h(1.4em) M_k \( w \) = product_j w_j^(k_j) \, quad M_k \( e^ell \) = e^(H_k \( ell \)) . $]) <eq-124>

If reachable $ell \, m$ over the same $z$ have equal exponentials, write $ell = m + tau n$. Follow the first chain and reverse the second after shifting it by $tau n$. Thus $n in cal(N)$ and $H_k \( ell \) - H_k \( m \) = tau thin k dot.op n = 0$. Section 16 completes the product argument.

#fig("figures/returns.svg", alt:"Two logarithmic lifts combined by translation and reversal to form a labelled return")

#cap[Figure 5. Chains $gamma_1 \, gamma_2$ start at the same value (A). Translate the second chain, then follow it backwards (B). The resulting log increment is $tau n$. Dashed arrows show translation.]

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperOrbit.lean#L51")[Paper.T31] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/EntropyPeriod.lean#L56")[Monodromy.period\_relation] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ContinuationChain.lean#L65")[Monodromy.agree\_height] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ClosedProducts.lean#L42")[Monodromy.on\_chain] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PeriodSpace.lean#L31")[Monodromy.simultaneous\_relations]]

#pagebreak()

#head("15.6")[Single-valued continuation on convex domains] <sec-15-6>

For a punctured disk we will lift an entire domain along a holomorphic map $Z : U arrow.r Omega$. Let $U subset bb(C)$ be open and convex, with $s_0 in U$. Fix one equation $P$ and one allowed logarithm $ell$. We prove the existence of a single-valued holomorphic function satisfying

#numbered("125", [$ P \( Z \( s \) \, e^(L \( s \)) \) = 0 quad \( s in U \) \, #h(1.4em) L \( s_0 \) = ell . $]) <eq-125>

#sub[Gluing along a segment]

For $x in U$ and $t in \[ 0 \, 1 \]$ put $F \( t \) = \( 1 - t \) s_0 + t x$. Let $Q \( t \)$ mean that a solution exists on some open convex subset containing $s_0 \, F \( t \)$. Uniform charts give $Q \( 0 \)$. Around $F \( t \)$ choose a small convex open $W$ whose image under $Z$ lies in a uniform chart.

Given a solution on $V$ for $Q \( t \)$, extend it to $W$ from $F \( t \)$ whenever $F \( t' \) in W$. The solutions agree on the convex intersection. For $t' lt.eq t$ the new segment lies in $V$ by convexity. For $t' > t$ the extra portion $F \( \[ t \, t' \] \)$ lies in $W$ by convexity. Thus the segment lies in $V union W$ and has a convex open thickening there by compactness. This proves $Q \( t' \)$. Interchanging the points gives the converse, hence $Q \( 1 \)$ by connectedness.

For the thickening take the Minkowski sum of the compact segment and an open ball of radius smaller than its distance to the closed complement. If the complement is empty any positive radius works. Convexity keeps intersections connected when comparing solutions at the initial point.

Solutions for different endpoints agree on overlaps because each starts at $s_0$ with the prescribed value. They glue to (125).

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LogSection.lean#L26")[Monodromy.uniform] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ConvexTubes.lean#L18")[Monodromy.thicken] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ConvexTubes.lean#L37")[Monodromy.slide] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ConvexTubes.lean#L50")[Monodromy.radial] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ConvexLift.lean#L16")[Monodromy.lift\_convex]]

#pagebreak()

#head("15.7")[Enumerating reachable root tuples] <sec-15-7>

At a regular point $z$ count only ordered exponential tuples reachable from the initial lift. Put

#numbered("126", [$ cal(A)_z = { e^ell : \( z_0 \, ell^0 \) tilde.op \( z \, ell \) } \, #h(1.4em) \# cal(A)_z lt.eq product_i deg_w P_i . $]) <eq-126>

For $Z$ in (125) take $J = cal(A)_(Z \( s_0 \))$. Choose reachable logarithms above each $j in J$ and lift each coordinate over all of $U$, obtaining $L_(j i) \( s \)$. Define

#numbered("127", [$ j mapsto \( exp L_(j i) \( s \) \)_i in cal(A)_(Z \( s \)) . $]) <eq-127>

To see that the image in (127) is reachable, take the segment from $s_0$ to $s$ in $U$. Its image under $Z$ and the chosen logarithms is a continuous path in $cal(X)$. Concatenate it with the path witnessing the initial reachability.

#sub[Why this map is bijective]

If two images coincide, their logarithms at $s$ differ coordinatewise by integral periods. Shift one tuple to agree there. Local uniqueness and the identity theorem give equal exponentials throughout $U$, in particular at $s_0$. Thus (127) is injective.

Repeat the construction starting at $s$ to obtain an injection in reverse. The finite sets have equal cardinality, so the original injection is onto. This excludes lost branches without a single-valued enumeration over the entire regular locus.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ReachableTuples.lean#L43")[Monodromy.accessible\_finite] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TupleEnumeration.lean#L37")[Monodromy.Region.frame] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TupleEnumeration.lean#L45")[Monodromy.Frame.reached] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TupleEnumeration.lean#L56")[Monodromy.Frame.inj] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TupleEnumeration.lean#L65")[Monodromy.Frame.bij]]

#pagebreak()

#head("15.8")[A monic polynomial independent of labelling] <sec-15-8>

Fix an integer vector $k$. Form a monic polynomial at each regular point. Its factors are indexed by reachable ordered tuples. Different tuples giving the same product still contribute separate factors.

#numbered("128", [$ Q_z \( X \) = product_(w in cal(A)_z) \( X - M_k \( w \) \) . $]) <eq-128>

For arbitrary $xi in bb(C)$ first study the scalar function $N_xi \( z \) = Q_z \( xi \)$. In any convex parameter domain put $H_j \( s \) = sum_i k_i L_(j i) \( s \)$. The bijection (127) gives

#numbered("129", [$ N_xi \( Z \( s \) \) = product_(j in J) \( xi - exp H_j \( s \) \) . $]) <eq-129>

Each factor is holomorphic. Taking $Z$ to be the identity on a small disk proves that $N_xi$ is single valued and holomorphic on $Omega$. No global ordering and no division by a potentially zero $xi - M_k \( w \)$ is needed.

#sub[The remaining step]

Now require $k dot.op n = 0$ for every $n in cal(N)$. We will show that $N_xi$ has finite limits at every excluded point and at infinity, and hence is constant. Varying $xi$ will give constancy of the whole polynomial.

If no label is reachable at a given point, (128) still makes sense as the empty product $1$. The base point contains at least the initial tuple. Extension works for an empty product as well, avoiding an extra global connectivity hypothesis.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ReachablePolynomial.lean#L27")[Monodromy.monic\_branches] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ReachablePolynomial.lean#L34")[Monodromy.vanishes] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ReachablePolynomial.lean#L44")[Monodromy.Frame.formula] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ReachablePolynomial.lean#L52")[Monodromy.analytic\_value]]

#pagebreak()

#head("16")[Punctured disks and finite returns] <sec-16>

Use a punctured coordinate $u$. Take $alpha \( u \) = z_(*) + u$ at a finite point $z_(*)$ and $alpha \( u \) = 1 \/ u$ at infinity. Both are meromorphic at zero. As there are finitely many exceptions, for some real $R$ the following map is holomorphic with regular values.

#numbered("130", [$ Z \( s \) = alpha \( e^s \) \, #h(1.4em) s in D_R = { s in bb(C) : "Re" s < R } . $]) <eq-130>

Here $s$ is complex. In (129) on $D_R$ fix one label and suppress it. Write $w_i \( s \) = exp L_i \( s \)$ and $H \( s \) = sum_i k_i L_i \( s \)$. All $s_(*) + m tau$ for $m = 0 \, 1 \, dots.h$ have the same base value. By (126) two exponential tuples coincide with a positive separation of $q$ turns.

#numbered("131", [$ w_i \( s + q tau \) = w_i \( s \) \, #h(1.4em) H \( s + q tau \) = H \( s \) . $]) <eq-131>

The first equality holds at one point. Align the logs there by a period and use uniqueness on the half-plane. For the second, both endpoints are reachable, so §15.5 applies. The integer $q$ may depend on the tuple. We handle each separately.

Explicitly, let the two occurrences be $m_1 < m_2$ and put $q = m_2 - m_1$. The solutions $L_i \( s \)$ and $L_i \( s + q tau \)$ obey the same equation and have equal exponentials at $s_(*) + m_1 tau$. After a constant period shift, local uniqueness gives equality on an open set, then holomorphic uniqueness extends it.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LogOrder.lean#L15")[Monodromy.small\_exp] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FiniteReturn.lean#L55")[Monodromy.first\_return] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FiniteReturn.lean#L74")[Monodromy.height\_repeats] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SphereExtension.lean#L41")[Monodromy.finite\_center] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SphereExtension.lean#L56")[Monodromy.infinite\_center]]

#pagebreak()

#head("16.1")[Removing branching by a power map] <sec-16-1>

Set $u = v^q$ locally, with $0 < \| v \| < exp \( R \/ q \)$. For a holomorphic $F$ on $D_R$ with period $q tau$, choose any logarithm of each $v$ and put

#numbered("132", [$ hat(F) \( v \) = F \( q log v \) \, #h(1.4em) hat(F) \( e^s \) = F \( q s \) . $]) <eq-132>

Two logs differ by an integral multiple of $tau$, so the value is independent of the choice. Near each $v_0 eq.not 0$ use $log \( v \/ v_0 \) + log v_0$, evaluating the first term only near $1$. This is a local holomorphic representation, even when $v_0$ lies on the cut of a principal logarithm.

#sub[Roots and product on the cover]

#numbered("133", [$ P_i \( alpha \( v^q \) \, hat(w)_i \( v \) \) = 0 \, #h(1.4em) F_k \( v \) = product_i hat(w)_i \( v \)^(k_i) = exp hat(H) \( v \) . $]) <eq-133>

Equation (131) applies to $w_i$ and $H$. Each root in (133) is single valued, holomorphic and nonzero on the punctured disk. The product has a single-valued holomorphic logarithm. Removability at the center still requires a growth estimate.

The functions descending to the punctured disk are the $w_i$ and their weighted logarithm $H$. Individual $L_i$ may still pick up nonzero periods after $q$ turns. We need a single valued logarithm of the product alone.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PowerDescent.lean#L15")[Monodromy.local\_log] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PowerDescent.lean#L34")[Monodromy.Repeats.on\_exp] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PowerDescent.lean#L64")[Monodromy.Repeats.holomorphic] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PunctureUnit.lean#L16")[Monodromy.root\_after\_power]]

#pagebreak()

#head("16.2")[A root bound excludes essential singularities] <sec-16-2>

Fix $p_v \( w \) = P_i \( alpha \( v^q \) \, w \) = sum_(j = 0)^d a_j \( v \) w^j$, where $d$ on this page denotes the polynomial degree. Its coefficients are meromorphic at $0$, and regularity keeps $a_d \( v \)$ nonzero on the punctured disk. Put $b_j = a_j \/ a_d$. The Cauchy root bound gives

#numbered("134", [$ \| hat(w)_i \( v \) \| lt.eq 1 + max_(0 lt.eq j < d) \| b_j \( v \) \| . $]) <eq-134>

For instance, if a root has modulus $r > 1$, summing the lower terms gives $r^d lt.eq B \( r^d - 1 \) \/ \( r - 1 \)$ with $B$ the maximum over those terms. Each $b_j$ extends analytically after multiplication by some nonnegative power. Choose $M$ strictly greater than all these powers and zero.

#numbered("135", [$ v^M b_j \( v \) arrow.r 0 quad \( j < d \) \, #h(1.4em) v^M hat(w)_i \( v \) arrow.r 0 . $]) <eq-135>

The second limit follows from (134). Assign zero to the scaled root at the center. Continuity there and holomorphy off it give a removable singularity. Each $hat(w)_i$ is therefore meromorphic at zero. Integer powers and finite products preserve meromorphy, so $F_k$ is meromorphic and has no zeros off the center.

For a direct estimate fix $epsilon > 0$ and make $\| v^M \|$ and all $\| v^M b_j \( v \) \|$ smaller than $epsilon \/ 3$ simultaneously. Equation (134) gives $\| v^M hat(w)_i \( v \) \| lt.eq 2 epsilon \/ 3$. Constancy of the polynomial degree is needed only for $v eq.not 0$.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ScaledCauchy.lean#L43")[Monodromy.common\_exponent] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ScaledCauchy.lean#L16")[Monodromy.scaled\_cauchy] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MeromorphicRoots.lean#L14")[Monodromy.root\_limit] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MeromorphicRoots.lean#L39")[Monodromy.meromorphic\_root] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MeromorphicRoots.lean#L64")[Monodromy.algebraic\_pole]]

#pagebreak()

#head("16.3")[How one turn determines the order] <sec-16-3>

A nonzero meromorphic germ has an integer order $m$. Write $F_k \( v \) = v^m g \( v \)$ with $g$ holomorphic at zero and $g \( 0 \) eq.not 0$. Positive order means a zero and negative order a pole. Choose a holomorphic log $h$ of $g$ on a small disk by taking a log of $g \( v \) \/ g \( 0 \)$ near $1$ and adding a log of $g \( 0 \)$.

#numbered("136", [$ exp H \( q s \) = F_k \( e^s \) = exp \( m s + h \( e^s \) \) . $]) <eq-136>

Equation (136) holds in a sufficiently far left half-plane. The difference of the exponents $D \( s \) = H \( q s \) - m s - h \( e^s \)$ is continuous with values in the discrete set $tau bb(Z)$, so it is constant. Compare $s$ with $s + tau$.

#numbered("137", [$ 0 = D \( s + tau \) - D \( s \) = - m tau \, #h(1.4em) m = 0 . $]) <eq-137>

This uses periodicity of $H$ itself in (131). Periodicity of $exp H$ alone would allow a nonzero $m$. Since $tau eq.not 0$, the extension of $F_k$ at the center of the cover is holomorphic with finite nonzero value.

This also explains cancellation along the outward and return paths. Section 15.5 turns two paths to the same ordered tuple into a labelled return. Their weighted logarithms agree exactly at the endpoints, leaving only the local integer order in (137).

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LogOrder.lean#L22")[Monodromy.exp\_constant] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LogOrder.lean#L50")[Monodromy.order\_zero] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PunctureUnit.lean#L34")[Monodromy.unit\_after\_power] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PunctureUnit.lean#L52")[Monodromy.covered\_unit]]

#pagebreak()

#head("16.4")[Returning to the original coordinate] <sec-16-4>

Each label $j$ may have its own $q_j$ and extended function $g_j$. To compare them at the same $u$, choose one logarithm of $u$ pointwise and put

#numbered("138", [$ v_j \( u \) = exp #h(-1em) \( \( log u \) \/ q_j \) \, #h(1.4em) \| v_j \( u \) \| = \| u \|^(1 \/ q_j) . $]) <eq-138>

Each $v_j \( u \)$ is nonzero and tends to zero as $u arrow.r 0$. In (132) take $s = \( log u \) \/ q_j$ to obtain

#numbered("139", [$ exp H_j \( log u \) = g_j \( v_j \( u \) \) med arrow.r med g_j \( 0 \) eq.not 0 . $]) <eq-139>

This uses convergence in modulus alone. The selected root need not be a global holomorphic branch. Substituting (139) into (129) and taking the finite product of the limits gives

#numbered("140", [$ N_xi \( alpha \( u \) \) med arrow.r med product_(j in J) \( xi - g_j \( 0 \) \) . $]) <eq-140>

The left side is independent of the enumeration. Taking $alpha \( u \) = z_(*) + u$ gives every finite punctured limit. Taking $alpha \( u \) = u^(- 1)$ gives the limit at infinity.

Use the same choice of $log u$ for all $j$ in this enumeration to apply (129) directly. A different choice can permute the factors but leaves the product unchanged. Even for different $q_j$, all limits use the same $u arrow.r 0$ and can be controlled on the intersection of finitely many neighborhoods.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/BranchLimits.lean#L16")[Monodromy.pickRoot\_limit] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/BranchLimits.lean#L34")[Monodromy.from\_cover] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/BranchLimits.lean#L51")[Monodromy.puncture\_limit] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SphereExtension.lean#L56")[Monodromy.infinite\_center]]

#pagebreak()

#head("16.5")[Extension to the sphere and constant products] <sec-16-5>

Assign the punctured limit (140) at each finite point to define $tilde(N)_xi$. At regular points this agrees with the original value. Near any exceptional point all other points are regular. Thus the extension is continuous there and holomorphic off the point, making the singularity removable. This gives an entire function.

It has a finite limit at infinity, so it is bounded outside a large disk and bounded inside it by compactness. Liouville's theorem makes it constant. Apply this to every $xi$. Since the complex field is infinite,

#numbered("141", [$ N_xi \( z \) = N_xi \( z_0 \) quad \( forall xi \) \, #h(1.4em) Q_z = Q_(z_0) quad \( z in Omega \) . $]) <eq-141>

#sub[Recovering each product]

The fixed polynomial $Q_(z_0)$ is monic and nonzero, so its root set is finite. On each chart of any reachable continuation chain, $M_k$ is continuous and takes values in that set. Connectedness makes the product constant there. Each junction fixes the value on the next chart. It follows that

#numbered("142", [$ \( z_0 \, ell^0 \) tilde.op \( z \, ell \) med arrow.r.double med M_k \( e^ell \) = M_k \( e^(ell^0) \) . $]) <eq-142>

This proves Theorem 31 without assuming a holomorphic root at any excluded point.

This recovers the coefficient formulation of #basecite("2") as well. For each regular $z$ the difference $Q_z - Q_(z_0)$ vanishes at every $xi$. A nonzero polynomial has only finitely many roots. The corresponding coefficients therefore agree.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SphereExtension.lean#L14")[Monodromy.sphere] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SphereExtension.lean#L69")[Monodromy.value\_constant] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ClosedProducts.lean#L17")[Monodromy.branchPoly\_constant] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ClosedProducts.lean#L21")[Monodromy.finite\_choices] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ClosedProducts.lean#L42")[Monodromy.on\_chain]]

#pagebreak()

#head("16.6")[Integer coordinates in the orthogonal complement] <sec-16-6>

Let $W = "span"_(bb(R)) cal(N)$ with the ordinary real dot product. Write $K_(bb(Z))$ for the integral exponents allowed in (124). We need the second equality below.

#numbered("143", [$ K_(bb(Z)) = bb(Z)^r inter W^perp \, #h(1.4em) W^perp = "span"_(bb(R)) K_(bb(Z)) . $]) <eq-143>

Take $x in W^perp$. Choose an integral basis $r_j$ of the additive subgroup of the reals generated by the $x_i$. Insert $x_i = sum_j k_(j i) r_j$ into each return relation to obtain

#numbered("144", [$ 0 = n dot.op x = sum_j \( n dot.op k_j \) r_j quad \( n in cal(N) \) . $]) <eq-144>

Every coefficient $n dot.op k_j$ is an integer and must vanish. Thus $x$ is a real combination of elements of $K_(bb(Z))$. The other inclusion is immediate. A maximal independent subset gives a finite real basis with integer coordinates. No claim that it generates the full integer lattice is needed.

Also $\( W^perp \)^perp = W$. If $v in.not W$, choose a linear functional vanishing on $W$ but nonzero on $v$. Its values on the standard basis form a vector in $W^perp$ with nonzero dot product against $v$, proving the nontrivial inclusion.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/IntegralOrthogonal.lean#L39")[IntegralSpace.orthogonality] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/IntegralOrthogonal.lean#L58")[IntegralSpace.lattice] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/IntegralOrthogonal.lean#L68")[IntegralSpace.integral\_span] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/IntegralOrthogonal.lean#L86")[IntegralSpace.finite\_basis] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PeriodPairing.lean#L16")[IntegralSpace.twice]]

#pagebreak()

#head("16.7")[Strict monotonicity fixes each positive root] <sec-16-7>

Compare two positive real root tuples $x \, y$ on one chart at the base. By (123), $x \, y in W^perp$. For each integer vector in the real basis from §16.6 the products agree by (142). Taking real logarithms gives

#numbered("145", [$ sum_i k_i \( ln x_i - ln y_i \) = 0 quad \( k in K_(bb(Z)) \) . $]) <eq-145>

In fact (145) holds for all admissible integral exponents. By (143) and double orthogonality, $ln x - ln y in W$ whereas $x - y in W^perp$. Therefore

#numbered("146", [$ sum_i \( x_i - y_i \) \( ln x_i - ln y_i \) = 0 . $]) <eq-146>

Strict increase of the logarithm on the positive half-line makes every summand nonnegative and forces equality term by term. This two-point proof needs neither eigenvalue derivatives nor a prescribed lower bound on spectral gaps.

#sub[Role of multiplicity]

Permanently equal slots still occur separately in (146). A constant $1$ used for a zero slot in (113) contributes zero.

The two orthogonality statements have different sources. The entropy identity gives the linear constraints on roots in (123). Behavior of algebraic branches at punctures gives the constraints on log differences in (145). Applying both to the same two positive tuples yields (146).

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PeriodSpace.lean#L41")[Monodromy.simultaneous\_products] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PeriodSpace.lean#L51")[Monodromy.real\_perp] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PeriodPairing.lean#L35")[IntegralSpace.log\_difference] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/StrictLogPairing.lean#L22")[Monodromy.strict\_pairing] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PeriodSpace.lean#L60")[Monodromy.positive\_points]]

#pagebreak()

#head("16.8")[From an arc back to physical time] <sec-16-8>

Near $b$ from §15.1 we have $f_i \( s \) = exp L_i \( e^(i s) \) > 0$. In (146) keep one tuple at the base and move the other along the real arc. Thus $f_i \( s \) = f_i \( b \)$. Each $f_i$ is analytic on the original connected real interval containing $a \, b$, so

#numbered("147", [$ f_i \( s \) = f_i \( a \) quad \( s upright(" near ") a \) . $]) <eq-147>

#sub[Three distinct continuations]

First, continue labelled logs only over regular complex values and use the increments. Second, control the product on a power cover at each puncture and extend the evaluations of (128) in the original coordinate. Third, continue trace moments of the original matrix in real time. Each step concerns a different object and domain.

Section 14.9 recovers the spectrum on the entire circle from (147). Section 14.6 combines all circles to make every original moment $m_n$ constant. This fixes the spectrum with multiplicities. Equations (5), (93) and §7.2 finish Theorems 28 and 29.

Both proofs below start from the same dynamics. Section 17 retains the circle reduction. Section 18 uses the finite frequencies directly.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MonodromyRigidity.lean#L16")[Monodromy.rigidity] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/CircleProducts.lean#L16")[Monodromy.positive\_arc] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RegularStart.lean#L39")[ProductParameter.travel] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LaurentCircle.lean#L55")[Phases.circle\_of] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LoopOrbit.lean#L18")[Phases.monodromy\_rigidity] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperOrbit.lean#L22")[Paper.T28]]

#pagebreak()

#head("17")[A second proof using the product as parameter] <sec-17>

#claim[#strong[Theorem 32. One-parameter algebraic germs.] Let $f_i$ be real analytic near $a$ with $f_i \( a \) > 0$. Suppose their germs $x_i$ are algebraic over one field $bb(C) \( z \)$, where $z$ is any fraction of complex-valued real analytic germs. If $sum_i f_i ln f_i$ has one value at distinct times approaching $a$, every $f_i$ is constant near $a$.]

Let $D$ differentiate in real time. Analytic uniqueness first gives a local entropy identity. Choose an integer vector $k$ satisfying the following condition on germs.

#numbered("148", [$ sum_i n_i x_i = 0 med arrow.r.double med k dot.op n = 0 quad \( n in bb(Z)^r \) \, #h(1.4em) h = product_i x_i^(k_i) . $]) <eq-148>

If $D h eq.not 0$, then $h$ is transcendental over $bb(C)$, since a derivation killing constants kills their algebraic extensions. Yet $h$ is algebraic over $bb(C) \( z \)$. Clearing denominators gives a nonzero bivariate relation. Transcendence of $h$ keeps the equation in $z$ nonzero after exchanging variables.

#numbered("149", [$ z upright(" algebraic over ") bb(C) \( h \) quad arrow.r.double quad x_i upright(" algebraic over ") bb(C) \( h \) . $]) <eq-149>

If $z$ is already algebraic over $bb(C)$, each $x_i$ is algebraic over the constant field. Separability as in §18.2 immediately gives $D x_i = 0$. This is why Theorem 32 has no separate hypothesis of nonconstancy for $z$.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperOrbit.lean#L60")[Paper.T32] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ConstantProducts.lean#L65")[ProductParameter.constant\_product] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ProductParameter.lean#L16")[ProductParameter.exchange] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LoopFisher.lean#L51")[ProductParameter.rigidity] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LoopOrbit.lean#L23")[Phases.loop\_rigidity]]

#pagebreak()

#head("17.1")[Choosing a regular circle] <sec-17-1>

Rebuild the equations of §15 with $h$ in place of the angle parameter and $w$ as base variable. By (114) only finitely many values, hence only finitely many radii, are bad. The real function $h \( s \) = product f_i \( s \)^(k_i)$ is positive, analytic and nonconstant on the interval. Choose $b$ near $a$ so the equations hold and

#numbered("150", [$ w_0 = h \( b \) > 0 \, #h(1.4em) { w : \| w \| = w_0 } subset Omega . $]) <eq-150>

At $w_0$ choose $L_i$ agreeing with the real logs. The zeros of the nonconstant analytic function $h \( s \) - h \( b \)$ are isolated. Thus identities along $h \( s \)$ extend to a complex neighborhood without requiring $h' \( b \) eq.not 0$.

#numbered("151", [$ sum_i e^(L_i) L_i = c \, #h(1.4em) exp (sum_i k_i L_i \( w \)) = w . $]) <eq-151>

Pull any germ relation $sum n_i e^(L_i) = 0$ back along $w = h \( s \)$ near $b$ and continue on the real interval to $a$. By (148), $k dot.op n = 0$. Retain this condition on all integral relations together with (151) on each chart.

Only finitely many radii are forbidden for the real values $h \( s \) > 0$. If no such $b$ existed, the continuous image of an interval would be finite and connected, forcing $h$ to be constant there, contrary to $D h eq.not 0$. Equation (149) uses only algebraic dependence. The change of parameter requires no single-valued expression for the old $z$ in terms of $w$.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RegularStart.lean#L26")[ProductParameter.avoid] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RegularStart.lean#L33")[ProductParameter.ordinary] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RegularStart.lean#L46")[ProductParameter.accumulate] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RealSheet.lean#L35")[ProductParameter.from\_real] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ClosedLoop.lean#L31")[LogPeriods.circles]]

#pagebreak()

#head("17.2")[Finitely many weighted log values at one point] <sec-17-2>

Call a local solution admissible here if it satisfies the root equations, (151) and the preceding condition on integral relations. Along a connected chart the equations and (151) continue forward. Each relation at the endpoint continues back to the start by analytic uniqueness, so $k$ kills it too. This reverse step transports the full condition.

#numbered("152", [$ cal(V)_w = { sum_i k_i L_i \( w \) : L upright(" admissible at ") w } . $]) <eq-152>

At a regular point, solutions with identical exponentials differ as log germs by $tau n$. Subtracting the entropy identities gives $sum_i n_i e^(L_i) = 0$, so their weighted logs agree. Distinct members of $cal(V)_w$ thus require distinct ordered root tuples. The set is finite.

#sub[Transport in the logarithm plane]

If $v in cal(V)_(exp v)$, take a solution attaining it. Near $v$, the functions $sum k_i L_i \( exp u \)$ and $u$ have equal exponentials and agree initially, so they agree. Uniform local charts allow transport in both directions. Thus $u in cal(V)_(exp u)$ is locally constant as a proposition over regular points.

Choose a chart about $exp v$ valid for every initial logarithm, then a disk about $v$ mapping into it under the exponential. Transport works backwards in the same disk. Thus local constancy covers both membership and nonmembership.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LogPeriods.lean#L45")[LogPeriods.periods] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LogPeriods.lean#L72")[LogPeriods.return\_value] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LogPeriods.lean#L81")[LogPeriods.finite\_heights] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SheetContinuation.lean#L46")[LogPeriods.propagate] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/HeightTransport.lean#L58")[LogPeriods.local\_transport]]

#pagebreak()

#head("17.3")[Repeated turns and a sum of squares] <sec-17-3>

Take $v in cal(V)_(w_0)$ from (151). Then $e^v = w_0$. The exponential of $u \( t \) = v + t tau$ stays on the regular circle (150). Local constancy and connectedness of the real line give $u \( t \) in cal(V)_(exp u \( t \))$ for every real $t$, so

#numbered("153", [$ { v + m tau : m in bb(Z) } subset.eq cal(V)_(w_0) . $]) <eq-153>

The left side is infinite, a contradiction. Hence $D h = 0$ for every $k$ in (148). Take an integral basis $r_j$ of the additive group generated by the $x_i$ and write $x_i = sum_j k_(j i) r_j$. Every row satisfies (148). Logarithmic differentiation of the products gives

#numbered("154", [$ sum_i k_(j i) frac(D x_i, x_i) = 0 \, #h(1.4em) sum_i frac(\( D x_i \)^2, x_i) = 0 . $]) <eq-154>

For the second identity multiply by $D r_j$ and sum over $j$. On positive real representatives all terms are nonnegative, forcing every derivative to vanish on a small open interval. Analytic uniqueness gives constant germs, proving Theorem 32. Substitution into §14.9 proves Theorem 28 again.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ClosedLoop.lean#L16")[LogPeriods.path] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ClosedLoop.lean#L44")[LogPeriods.loop] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ConstantProducts.lean#L65")[ProductParameter.constant\_product] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LoopFisher.lean#L32")[ProductParameter.fisher] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GermRigidity.lean#L36")[Germs.positive\_rigidity]]

#pagebreak()

#head("18")[Differential algebra in the original time] <sec-18>

#claim[#strong[Theorem 33. Uncountable samples.] Under the hypotheses of Theorem 28, one common value of $E \( A \( s \) \)$ on an uncountable set of times forces the entire orbit to be isospectral. Equivalently, every entropy level set of a nonisospectral orbit is at most countable.]

First choose $a$ in that set by §14.7, keeping the collision and zero patterns fixed along an accumulating sequence. Return to the observation space of §14.2. Choose an eigenbasis for differentiation and let $S_0$ be the finite set of its germs at $a$. Write $D$ for the time derivative. All matrix entries as germs lie in the following field, with one rate per mode.

#numbered("155", [$ B = bb(C) \( S_0 \) \, #h(1.4em) D z = w_z z \, quad w_z in bb(C) quad \( z in S_0 \) . $]) <eq-155>

Apply §§14.8--14.9 directly to $C = A$. Let $x_i$ be the germs of the positive functions in (113), with real logarithm germs $ell_i$. We have

#numbered("156", [$ \[ B \( x_1 \, dots.h \, x_d \) : B \] < oo \, #h(1.4em) sum_i x_i ell_i = c . $]) <eq-156>

We derive the sum of squares in (154) from these facts. Arbitrary integral relations between frequencies are allowed. This argument needs neither phase approximation nor complex loops.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperOrbit.lean#L65")[Paper.T33] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/EntropyOrbit.lean#L16")[EntropyOrbit.uncountable] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/EntropyOrbit.lean#L32")[EntropyOrbit.fibers] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/OrbitModes.lean#L59")[Observations.matrix\_modes] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GermRigidity.lean#L51")[Germs.rigidity]]

#pagebreak()

#head("18.1")[Analytic fractions and the constant field] <sec-18-1>

For (156), let $F$ consist of right germs of quotients of complex valued functions real analytic at $a$. The denominator must be nonzero throughout some $\( a \, a + epsilon \)$. Representatives agree if they agree pointwise after shrinking that interval.

#numbered("157", [$ F = { \[ p \/ q \]_(a +) : p \, q upright(" analytic at ") a \, med \[ q \]_(a +) eq.not 0 } . $]) <eq-157>

A nonzero numerator germ also has isolated zeros, so exchange numerator and denominator to invert. Sums, products and derivatives are analytic fractions. Equality on an open interval entails equality of derivatives there, making $D$ well defined. If the derivative germ vanishes, the representative is constant on a right interval by the mean value theorem. Hence

#numbered("158", [$ ker \( D : F arrow.r F \) = bb(C) \, #h(1.4em) D ell_i = D x_i \/ x_i . $]) <eq-158>

For representatives analytic at $a$, agreement of right germs extends to a full neighborhood by analytic uniqueness. This returns the two-sided conclusion for the original curve.

A denominator may vanish at $a$. For example, $1 \/ \( t - a \)$ is a valid element with no finite value there. When two fractions agree on the right, cross multiplication gives an analytic difference with zeros accumulating at $a$, hence a zero germ. In particular the map from two-sided analytic germs to this field is injective.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AnalyticFractions.lean#L51")[Germs.nonzero] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GermValues.lean#L22")[Germs.rep\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GermDerivative.lean#L36")[Germs.rate\_exists] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GermLogarithm.lean#L33")[Germs.constants] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GermLogarithm.lean#L65")[Germs.log\_rate]]

#pagebreak()

#head("18.2")[Restricting differentiation to the extension] <sec-18-2>

Set $K = B \( x_1 \, dots.h \, x_d \) subset F$. Equation (155) and the quotient rule give $D B subset.eq B$. For $y in K$, write $P in B \[ X \]$ for its monic minimal polynomial and $P^D$ for the result of differentiating the coefficients.

#numbered("159", [$ 0 = P^D \( y \) + P' \( y \) D y \, #h(1.4em) D y = - P^D \( y \) \/ P' \( y \) . $]) <eq-159>

In characteristic zero $P' \( y \) eq.not 0$, whence $D y in B \( y \)$. Thus $D$ restricts to $K$, whose constant field remains $bb(C)$. The same formula shows that derivations agreeing on the base field agree throughout an algebraic extension.

#sub[Existence of the extension]

Conversely, in a simple algebraic extension prescribe $D y$ by (159). Send $Q \( y \)$ to $Q^D \( y \) + Q' \( y \) D y$. By the product rule the expression vanishes on multiples of $P$, so it descends to the field $B \[ X \] \/ \( P \)$. Iterate for finite extensions.

Indeed, if $Q = P R$, all terms containing $P \( y \)$ vanish upon evaluation and the remaining term is $R \( y \) \( P^D \( y \) + P' \( y \) D y \) = 0$. This proves independence of representatives in the quotient. Irreducibility makes that quotient a field and the quotient rule then follows from the product rule.

We use $ell_i$ in $F$. By (158) their derivatives already belong to $K$.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DifferentialFields.lean#L21")[DiffField.stable\_generated] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DifferentialFields.lean#L58")[DiffField.simple\_root] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DifferentialFields.lean#L70")[DiffField.algebraic\_rate] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AlgebraicModes.lean#L57")[AlgebraicModes.stable\_cover] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AlgebraicModes.lean#L64")[AlgebraicModes.cover\_constants]]

#pagebreak()

#head("18.3")[Eliminating logarithmic relations] <sec-18-3>

Write $q_i = D x_i \/ x_i$. Consider the following $K$ vector space, with the dot denoting a bilinear pairing without conjugation.

#numbered("160", [$ R = { b in K^d : b dot.op ell in K } \, quad x in R . $]) <eq-160>

Differentiate term by term and use $q_i in K$ to get

#numbered("161", [$ \( D b \) dot.op ell = D \( b dot.op ell \) - b dot.op q in K quad \( b in R \) . $]) <eq-161>

#sub[Reduction to constant rows]

Suppose every constant row in $R$ annihilates $q$. Induct on the size of the support. The zero row is immediate. Divide a nonzero row by a nonzero entry to make $b_j = 1$. If $D b = 0$, use (158) and the hypothesis. Otherwise choose $k$ with $v_k eq.not 0$ for $v = D b$.

#numbered("162", [$ v \, quad b - \( b_k \/ v_k \) v med in R . $]) <eq-162>

Both rows vanish off the original support and lose entries $j$ and $k$, respectively. By induction both annihilate $q$. A linear combination recovers $b$, and scaling back finishes the induction.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LogRows.lean#L19")[LogRows.scale] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LogRows.lean#L23")[LogRows.sub] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/EntropyRows.lean#L17")[LogRows.differentiate] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/EntropyRows.lean#L27")[LogRows.closed] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LogRows.lean#L28")[LogRows.eliminate]]

#pagebreak()

#head("18.4")[Independent modes and Euler derivations] <sec-18-4>

For a constant row $b in R inter bb(C)^d$, put $h = b dot.op ell in K$. Our goal is $D h = b dot.op q = 0$. Take a subset $S$ of $S_0$ of smallest size for which $K$ is finite over $bb(C) \( S \)$. For $z in S$ put

#numbered("163", [$ U = bb(C) \( S \\ { z } \) \, #h(1.4em) \[ K : U \( z \) \] < oo . $]) <eq-163>

If $z$ were algebraic over $U$, transitivity of finiteness would contradict minimality. Thus $z$ is transcendental. Differentiate rational functions in $U \( z \)$ formally by the quotient rule, multiply by $z$ and extend to $K$ as in §18.2. This gives

#numbered("164", [$ delta_z z = z \, #h(1.4em) delta_z \|_U = 0 \, #h(1.4em) \[ D \, delta_z \] = 0 . $]) <eq-164>

Independence of presentation follows by differentiating the polynomial identity obtained by cross multiplication. The commutator kills $U$ since $D U subset.eq U$, and kills $z$ by (155). Being a derivation, it vanishes on $K$ by (159).

The set $S_0$ itself satisfies the finiteness condition, so a smallest cardinality exists. For $p \, q in U \[ X \]$ with $q eq.not 0$, the rule is $delta_z \( p \( z \) \/ q \( z \) \) = z \( p' q - p q' \) \( z \) \/ q \( z \)^2$. The denominator is nonzero by transcendence of $z$ over $U$.

On the generator, $D \( delta_z z \) = w_z z = delta_z \( D z \)$ since $w_z in bb(C) subset U$. Expanding the two product rules cancels the mixed terms in the commutator, proving it is again a derivation.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DirectionBasis.lean#L51")[DirectionBasis.minimal] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DirectionBasis.lean#L43")[DirectionBasis.remove\_one] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RationalDirection.lean#L33")[RationalDirection.unique] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RationalDirection.lean#L79")[RationalDirection.euler\_exists] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/CommutingDirections.lean#L42")[Directions.commutes]]

#pagebreak()

#head("18.5")[Absorbing a constant and exchanging parameters] <sec-18-5>

Fix $z$ and write $delta = delta_z$. From $D h = sum_i b_i D x_i \/ x_i$ and commutation, using $y eq.not 0$ in the first formula, we obtain

#numbered("165", [$ D (frac(delta y, y)) = delta (frac(D y, y)) \, quad D (delta h - sum_i b_i frac(delta x_i, x_i)) = 0 . $]) <eq-165>

The difference in parentheses is a complex number $b_(*)$. Since $delta z \/ z = 1$, put $y_(*) = z \, med y_i = x_i$ and include the difference in the sum. We never apply $delta$ to the $ell_i$.

#numbered("166", [$ delta h = sum_(j in I union { * }) b_j thin frac(delta y_j, y_j) . $]) <eq-166>

If $delta h eq.not 0$, then $h$ is transcendental over $U$ by (159). Yet $h$ is algebraic over $U \( z \)$. If $z$ were transcendental over $U \( h \)$ the pair would be algebraically independent over $U$, a contradiction. Hence $z$ is algebraic over $U \( h \)$ and the tower law gives

#numbered("167", [$ \[ K : U \( h \) \] < oo \, quad T = \( delta h \)^(- 1) delta \, quad T h = 1 . $]) <eq-167>

To see the exchange explicitly, clear denominators in a relation for $h$ to get a nonzero $P in U \[ X \, Y \]$ with $P \( z \, h \) = 0$. Viewed as a polynomial in $X$, it retains a nonzero coefficient upon setting $Y = h$, by transcendence of $h$. Thus $U \( z \, h \) \/ U \( h \)$ is finite and the degree of $K \/ U \( z \, h \)$ is bounded by the degree in (163).

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/CommutingDirections.lean#L20")[Directions.mixed] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/CommutingDirections.lean#L26")[Directions.discrepancy] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DifferentialFields.lean#L63")[DiffField.kills\_algebraic] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DirectionBasis.lean#L15")[DirectionBasis.exchange] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DirectionBasis.lean#L33")[DirectionBasis.change\_parameter]]

#pagebreak()

#head("18.6")[Descent to rational functions by conjugation] <sec-18-6>

Put $H = U \( h \)$. On $H$, $T$ is differentiation with respect to $h$. Embed $K$ in a finite normal closure $N$ over $H$. Characteristic zero makes $N \/ H$ Galois. By §18.2 the extension of $T$ to $N$ is unique, so it commutes with each $H$ automorphism.

Write $Gamma = "Gal" \( N \/ H \)$ and $n = \| Gamma \|$. Take the field norm of $y in N^times$. Differentiating the product and dividing by it gives

#numbered("168", [$ u = product_(sigma in Gamma) sigma y in H^times \, #h(1.4em) frac(T u, u) = sum_(sigma in Gamma) sigma #h(-1em) (frac(T y, y)) . $]) <eq-168>

Divide (166) by $delta h$ and sum over the conjugates. The coefficients $b_j$ and the left side $1$ lie in $H$. Taking $u_j$ to be the norm above of $y_j$ gives

#numbered("169", [$ n = sum_j b_j thin frac(T u_j, u_j) \, #h(1.4em) 0 eq.not n in U . $]) <eq-169>

The essential point is that every $u_j$ is now rational in $h$ and every $b_j$ belongs to $U$.

Fix an embedding $iota : K arrow.r N$. Transporting the derivation along $iota$ or restricting the derivation on $N$ gives the same extension on $iota \( K \)$ by uniqueness over $H$. Likewise $sigma^(- 1) T sigma$ extends the given derivation on $H$ and equals $T$ for each $sigma in Gamma$. We can therefore use (168) for every $iota \( y_j \)$.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/BranchNorm.lean#L18")[BranchNorm.sum\_branches] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/BranchNorm.lean#L28")[BranchNorm.galois\_descent] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/BranchNorm.lean#L42")[BranchNorm.descent] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LogObstruction.lean#L17")[LogObstruction.normalized]]

#pagebreak()

#head("18.7")[The degree obstruction at infinity] <sec-18-7>

Take $u = p \( h \) \/ q \( h \)$ with nonzero $p \, q in U \[ X \]$. The quotient rule gives

#numbered("170", [$ frac(T u, u) = frac(p' \( h \), p \( h \)) - frac(q' \( h \), q \( h \)) . $]) <eq-170>

Each fraction has smaller numerator degree than denominator degree, with degree $- oo$ for zero. Addition over a common denominator and scaling by $U$ preserve this property. As $h$ is transcendental, such a proper fraction cannot be a nonzero constant. This contradicts (169), proving $delta_z h = 0$.

#sub[Reconstructing time differentiation]

Repeat for each $z in S$. The two derivations below agree on $bb(C)$ and on each generator, hence on $K$ by the quotient rule and (159).

#numbered("171", [$ D = sum_(z in S) w_z delta_z \, #h(1.4em) D h = 0 . $]) <eq-171>

If $S$ is empty, $K$ is algebraic over the constants and (159) directly gives $D = 0$. This proves the constant row case required in §18.3.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ProperFraction.lean#L84")[AtInfinity.rat\_log] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ProperFraction.lean#L47")[AtInfinity.sum\_terms] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ProperFraction.lean#L54")[AtInfinity.excludes\_constant] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LogObstruction.lean#L45")[LogObstruction.no\_primitive] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ModeRigidity.lean#L66")[Directions.primitive]]

#pagebreak()

#head("18.8")[From a sum of squares to the global spectrum] <sec-18-8>

Elimination in §18.3 gives $b dot.op q = 0$ for every $b in R$. Since $x in R$, equation (161) permits the choice $b = D x$. Thus

#numbered("172", [$ 0 = \( D x \) dot.op q = sum_i frac(\( D x_i \)^2, x_i) . $]) <eq-172>

The squares in the field are ordinary squares. Take the positive real analytic representatives $g_i$. On a common short right interval this yields

#numbered("173", [$ 0 = sum_i frac(g'_i \( s \)^2, g_i \( s \)) \, #h(1.4em) g'_i \( s \) = 0 quad \( forall i \) . $]) <eq-173>

Each summand is nonnegative, forcing each derivative to vanish pointwise. Connectedness and analytic uniqueness make every $g_i$ constant near $a$. Restore the zero terms and extend the power sums along the real line as in §14.9. This proves Theorem 33.

Taking the whole line in Theorem 33 gives the key implication of Theorem 28. This argument retains all multiplicities but chooses a cluster point with recurring zero labels. We next handle any prescribed finite accumulation point.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/EntropyRows.lean#L35")[LogRows.annihilate] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/EntropyRows.lean#L50")[LogRows.fisher] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FisherIdentity.lean#L34")[AlgebraicModes.fisher] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GermRigidity.lean#L36")[Germs.positive\_rigidity] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TimeContinuation.lean#L23")[TimeContinuation.continue\_spectrum]]

#pagebreak()

#head("19")[Local analytic labels from power sums] <sec-19>

#claim[#strong[Theorem 34. Local analytic splitting.] Let $p : bb(R) arrow.r bb(R)^I$ with $I$ finite. Assume each power sum $m_n \( t \) = sum_i p_i \( t \)^n$ is real analytic on the line. For any $a$ there are real analytic functions $f_i$ near $a$ such that, for every $t$ in one common neighborhood and every real $y$,]

#numbered("174", [$ \# { i : f_i \( t \) = y } = \# { i : p_i \( t \) = y } . $]) <eq-174>

The original labels may be discontinuous. Applying §14.8 at a prescribed $a$ is difficult because distinct branches may coalesce at the limit. We first separate them using meromorphic coefficients.

An expression $q$ applies a common polynomial to each entry of $p$, with coefficients real meromorphic at $a$, that is, locally quotients of real analytic functions. Work on punctured neighborhoods.

#numbered("175", [$ q_i = sum_k c_k p_i^k \, #h(1.4em) chevron.l q \, r chevron.r = sum_i q_i r_i . $]) <eq-175>

Pairings are meromorphic scalars since expansion gives meromorphic linear combinations of finitely many $m_n$.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSamples.lean#L16")[Paper.T34] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MomentPolynomials.lean#L93")[Splitting.Expr.pairing] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SampleSplitting.lean#L45")[Splitting.split\_samples] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AnalyticSplitting.lean#L32")[Splitting.local\_spectrum]]

#pagebreak()

#head("19.1")[Normalization by two-sided nonnegativity] <sec-19-1>

If an expression $q$ vanishes identically on no punctured neighborhood, $chevron.l q \, q chevron.r$ is a nonzero meromorphic germ. Factor out its integer order. Nonnegativity on the right forces a positive analytic unit at $a$. On the left it forces even order, including for poles. Thus for some $k in bb(Z)$,

#numbered("176", [$ chevron.l q \, q chevron.r = \( t - a \)^(2 k) g \( t \) \, #h(1.4em) g \( a \) > 0 . $]) <eq-176>

Put $v = \( t - a \)^(- k) q$. Its squared norm tends to a strictly positive finite number. Only integer powers are needed, so $v$ remains an expression.

#sub[Choosing a largest orthogonal family]

Choose a finite family $cal(V)$ of maximum size satisfying (177). Limits are taken as $t arrow.r a$, and orthogonality is required on a punctured neighborhood.

#numbered("177", [$ chevron.l v \, v chevron.r arrow.r L_v > 0 \, quad chevron.l v \, w chevron.r = 0 quad \( v eq.not w \) . $]) <eq-177>

The empty family qualifies. Evaluating a finite candidate at one common nearby point gives nonzero orthogonal vectors, so its size is at most $\| I \|$. A nonzero expression orthogonal to the family could be normalized by (176) and added, a contradiction.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RealNormOrder.lean#L15")[Splitting.even\_order] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RealNormOrder.lean#L48")[Splitting.normalize] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/OrthogonalFamily.lean#L29")[Splitting.Frame.bound] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/OrthogonalFamily.lean#L50")[Splitting.Frame.enlarge] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/OrthogonalFamily.lean#L74")[Splitting.maximal]]

#pagebreak()

#head("19.2")[The projection commutes with multiplication] <sec-19-2>

Subtract from an expression $q$ its orthogonal projection onto $cal(V)$. Equation (175) makes the projection coefficients meromorphic. The residual is an expression orthogonal to the family, hence vanishes on a punctured neighborhood by maximality. Thus

#numbered("178", [$ q = P q \, #h(1.4em) P_(i j) = sum_(v in cal(V)) frac(v_i v_j, chevron.l v \, v chevron.r) . $]) <eq-178>

The neighborhood may depend on $q$. We use (178) simultaneously only for the vector of ones and the finitely many products $p v$ taken entrywise. Set $M = "diag" \( p \)$. Substituting $M v = P M v$ into $M P$ gives

#numbered("179", [$ \( M P \)_(i j) = sum_(v \, w in cal(V)) frac(chevron.l M v \, w chevron.r w_i v_j, chevron.l v \, v chevron.r chevron.l w \, w chevron.r) . $]) <eq-179>

Since $chevron.l M v \, w chevron.r = chevron.l M w \, v chevron.r$, the expression is symmetric in $i \, j$. Hence $M P = P M$ and entrywise

#numbered("180", [$ \( p_i - p_j \) P_(i j) = 0 . $]) <eq-180>

All these matrices depend on the real parameter. At a fixed parameter value $P$ is symmetric and $M$ is real diagonal, so $\( M P \)^(upright(T)) = P M$. Equation (180) says that wherever $p_i$ and $p_j$ differ, the projection entry joining the two slots is zero.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MomentProjection.lean#L19")[Splitting.Frame.project\_expr] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MomentProjection.lean#L26")[Splitting.Frame.projects] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MomentProjection.lean#L50")[Splitting.weighted\_symm] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MomentProjection.lean#L65")[Splitting.Frame.commutes]]

#pagebreak()

#head("19.3")[Selecting limits and identifying collisions] <sec-19-3>

Choose an ultrafilter $cal(U)$ containing every punctured neighborhood of $a$. A statement holds along the samples if its truth set belongs to $cal(U)$. Finitely many such conditions hold simultaneously at points arbitrarily close to $a$ other than $a$ itself.

By (177) and continuity of $m_2$, the tuples $v$ and $p$ are locally bounded. In compact finite dimensional balls they have limits $X_v$ and $x$ along $cal(U)$. Then $parallel X_v parallel^2 = L_v$ and

#numbered("181", [$ P_(i j) arrow.r Q_(i j) = sum_(v in cal(V)) frac(X_(v \, i) X_(v \, j), L_v) . $]) <eq-181>

Since $P upright(bold(1)) = upright(bold(1))$, also $Q upright(bold(1)) = upright(bold(1))$. Each row has some $X_(v \, i) eq.not 0$. If all limiting coordinates agree at $i \, j$, then $Q_(i j) = Q_(i i) > 0$. By (180), along the samples

#numbered("182", [$ \( forall v \, med X_(v \, i) = X_(v \, j) \) quad arrow.r.double quad p_i \( t \) = p_j \( t \) . $]) <eq-182>

Indeed, if all $X_(v \, i)$ vanished, row $i$ would sum to zero. Otherwise its diagonal entry is a sum of squares with at least one positive term. When $Q_(i j) = Q_(i i) > 0$, the inequality $\| P_(i j) - Q_(i j) \| < Q_(i i) \/ 2$ holds along the samples, allowing cancellation of $P_(i j)$ in (180).

This rules out a separation of arbitrarily high order hidden in the limiting coordinates.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LimitingFrame.lean#L23")[Splitting.tuple\_limit] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LimitingFrame.lean#L45")[Splitting.base\_limit] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LimitingFrame.lean#L53")[Splitting.Frame.limits] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ProjectionBlocks.lean#L16")[Splitting.Frame.support] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ProjectionBlocks.lean#L39")[Splitting.Frame.blocks]]

#pagebreak()

#head("19.4")[Separating limit blocks with one expression] <sec-19-4>

One real linear combination can retain the joint equality pattern of a finite list of vectors. Indeed, given $u \, v in bb(R)^I$, take a sufficiently small nonzero real $c$. Every pair with $u_i eq.not u_j$ stays distinct upon adding $c v$. Hence

#numbered("183", [$ u_i + c v_i = u_j + c v_j med arrow.r.double med \( u_i \, v_i \) = \( u_j \, v_j \) . $]) <eq-183>

Iterate for all $X_v$ and combine the original expressions with the same coefficients, obtaining $q arrow.r y$. By (182), equal limits give $p_i = p_j$ along the samples and hence $q_i = q_j$. Distinct limits stay distinct along the samples. Consequently

#numbered("184", [$ y_i = y_j med arrow.l.r.double med q_i \( t \) = q_j \( t \) med arrow.l.r.double med p_i \( t \) = p_j \( t \) . $]) <eq-184>

The reverse implication uses the definition of an expression. At a point where $p_i = p_j$, the vector of ones agrees in those slots. Addition, scalar multiplication and entrywise multiplication by $p$ preserve the agreement. Thus all expressions have equal values there.

Apply (183) again to $y \, x$ to choose $c eq.not 0$. The tuple $r = q + c p$ has the same separation property. Subtract from each of $q \, r$ a constant avoiding its finite set of limit values. Now both zero flags are empty and the equality patterns are unchanged.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SeparatingTuple.lean#L14")[Splitting.combine] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SeparatingTuple.lean#L29")[Splitting.compress] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SeparatingTuple.lean#L51")[Splitting.separator] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MomentPolynomials.lean#L49")[Splitting.Expr.same] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SampleSplitting.lean#L15")[Splitting.separated\_branches]]

#pagebreak()

#head("19.5")[Removing poles of symmetric statistics] <sec-19-5>

For now let $q \, y$ denote the shifted expression and its limit. Use $y$ in place of $x$ in §14.8 to construct $P_i \, Phi \, Psi$. By (184) we have along the samples

#numbered("185", [$ Y_i \( t \) = sum_j P_i \( q_j \( t \) \) = Phi_i \( q \( t \) \) arrow.r Phi_i \( y \) . $]) <eq-185>

Each $Y_i$ is meromorphic at $a$. A pole would force its absolute value to diverge on every approach, contradicting (185). Filling in the limit gives an analytic vector $tilde(Y)$. The local inverse $Psi \( tilde(Y) \)$ agrees entrywise with $q$ along the samples.

Two facts enter separately. Expanding $P_i$ into monomials and using (175) proves meromorphicity of each $Y_i$ even before analytic labels for the $q_j$ are known. As $q arrow.r y$ along the samples, $q$ eventually lies in the neighborhood where $Psi \( Phi \( q \) \) = q$.

Repeat for both expressions and undo the shifts, giving analytic vectors $F \, G$ agreeing with the original $q \, r$ respectively. Then

#numbered("186", [$ f_i = \( G_i - F_i \) \/ c \, #h(1.4em) f_i \( t \) = p_i \( t \) quad \( cal(U) \) . $]) <eq-186>

This recovers the given labels only on the selected samples. Power sums will extend the label independent conclusion to an entire neighborhood.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SampleChart.lean#L15")[Splitting.remove\_pole] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SampleChart.lean#L35")[Splitting.inverse\_chart] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SampleSplitting.lean#L15")[Splitting.separated\_branches] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SampleSplitting.lean#L45")[Splitting.split\_samples]]

#pagebreak()

#head("19.6")[All power sums on one neighborhood] <sec-19-6>

Choose $r > 0$ so that all $f_i$ are analytic on $J = \( a - r \, a + r \)$. This uses only finiteness of $I$. Now fix any $n in bb(N)$ and form

#numbered("187", [$ H_n \( t \) = sum_i f_i \( t \)^n - m_n \( t \) $]) <eq-187>

This analytic function vanishes on samples accumulating at $a$, hence on all of $J$. The interval is independent of $n$. No countable intersection of neighborhoods is needed. Thus at every $t in J$ all power sums agree.

#sub[Recovering each multiplicity]

Fix $t$. Let $Z$ be the set of distinct real values in the two lists. For each $y in Z$ take the interpolation polynomial

#numbered("188", [$ P_y \( X \) = product_(z in Z \\ { y }) frac(X - z, y - z) . $]) <eq-188>

By (187) the sums of $P_y$ over the two lists coincide and each counts the multiplicity of $y$. Values outside $Z$ occur in neither list. This proves (174), including at $t = a$, and completes Theorem 34.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AnalyticSplitting.lean#L15")[Splitting.analytic\_splitting] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AnalyticSplitting.lean#L32")[Splitting.local\_spectrum] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AnalyticSplitting.lean#L39")[Splitting.locate] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSamples.lean#L16")[Paper.T34]]

#pagebreak()

#head("19.7")[One finite accumulation point suffices] <sec-19-7>

#claim[#strong[Theorem 35. Entropy levels.] Under the hypotheses of Theorem 28, if an entropy level set has a real accumulation point $a$, the orbit is isospectral. Consequently every entropy level of a nonisospectral orbit meets every compact set in only finitely many points.]

Apply Theorem 34 to the spectrum with any labels. The local analytic branches $f_i$ are nonnegative and preserve the entropy sum and all multiplicities. By (93), $sum_i f_i ln f_i = c$ at distinct times approaching $a$ for some $c$.

#sub[The logarithmic term at a rank drop]

For a nonzero germ write $f_i = \( t - a \)^(n_i) g_i$ with integer $n_i gt.eq 0$ and analytic $g_i$ satisfying $g_i \( a \) eq.not 0$. On a punctured neighborhood

#numbered("189", [$ f_i ln f_i = f_i ln \| g_i \| + n_i f_i ln \| t - a \| . $]) <eq-189>

A zero germ contributes zero to both terms. Put $U = sum_i f_i ln \| g_i \|$ and $V = sum_i n_i f_i$, omitting the zero germs. Both are analytic at $a$ and on the samples

#numbered("190", [$ c - U \( t \) = V \( t \) ln \| t - a \| . $]) <eq-190>

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSamples.lean#L21")[Paper.T35] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/OrbitLevelSets.lean#L58")[EntropyOrbit.accumulating] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RankEntropy.lean#L16")[Splitting.log\_term] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RankEntropy.lean#L43")[Splitting.fixed\_zeros]]

#pagebreak()

#head("19.8")[Analytic terms cannot cancel the logarithm] <sec-19-8>

Suppose $V$ is a nonzero germ. Shrink the punctured neighborhood so that $V$ has no zeros there. Then $R = \( c - U \) \/ V$ is real meromorphic. Equation (190) gives $R \( t \) = ln \| t - a \|$ only on the samples. Consider

#numbered("191", [$ w \( t \) = \( t - a \) R \( t \) \, #h(1.4em) lim_(t arrow.r a) \( t - a \) ln \| t - a \| = 0 . $]) <eq-191>

Since $w$ tends to zero on the samples, it has no pole. Filling in $w \( a \) = 0$ makes it analytic. Its difference quotient must tend to a finite derivative $w' \( a \)$, yet on the same samples

#numbered("192", [$ frac(w \( t \) - w \( a \), t - a) = ln \| t - a \| arrow.r - oo . $]) <eq-192>

Thus $V$ is a zero germ, and so is $c - U$ by (190) and uniqueness. Every term of $V$ is nonnegative on the samples. A nonzero germ with $f_i \( a \) = 0$ would have $n_i > 0$, forcing zeros on accumulating samples and hence identical vanishing, a contradiction. Therefore

#numbered("193", [$ f_i \( a \) = 0 quad arrow.r.double quad f_i = 0 upright(" near ") a . $]) <eq-193>

We assume no analyticity of entropy at a rank drop. The analytic functions are the separated coefficients $U \, V$. Testing the difference quotient only on the equal-entropy samples suffices. They can lie on one side of $a$ and may have measure zero.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LimitingFrame.lean#L16")[Splitting.refine\_samples] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SampleChart.lean#L15")[Splitting.remove\_pole] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LogSingularGerm.lean#L18")[Splitting.log\_obstruction] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LogSingularGerm.lean#L46")[Splitting.log\_coefficients] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RankEntropy.lean#L43")[Splitting.fixed\_zeros]]

#pagebreak()

#head("19.9")[Global continuation and local finiteness] <sec-19-9>

By (174), every $f_i \( t \)$ is an eigenvalue of $A \( t \)$. The mode field $B$ of §18 contains the matrix entry germs, so every $f_i$ is algebraic over $B$. By (193) replace zero germs by $1$. The remaining germs are positive at $a$.

Equal entropy samples and analytic uniqueness give (156). Section 18 makes all positive branches constant. Restoring the zero branches shows that every original power sum is locally constant at $a$. Analytic uniqueness on the line now gives

#numbered("194", [$ m_n \( t \) = m_n \( a \) #h(1.4em) \( t in bb(R) \, med n in bb(N) \) . $]) <eq-194>

Finite interpolation recovers every multiplicity. If a nonisospectral orbit met a fixed level infinitely often in a compact set $K$, compactness would supply a real accumulation point, contradicting the result just proved. Thus

#numbered("195", [$ \# { t in K : E \( A \( t \) \) = c } < oo . $]) <eq-195>

This proves Theorem 35. Covering the line by $\[ - m \, m \]$ recovers the countability conclusion of Theorem 33.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/OrbitLevelSets.lean#L18")[EntropyOrbit.accumulating\_natural] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/OrbitLevelSets.lean#L58")[EntropyOrbit.accumulating] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/OrbitLevelSets.lean#L69")[EntropyOrbit.finite\_on\_compact] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ZeroBranches.lean#L81")[SpectralChart.nonnegative\_rigidity]]

#pagebreak()

#head("19.10")[Infinite recurrence can coexist with spectral change] <sec-19-10>

#claim[#strong[Theorem 36. A limit of infinite sampling.] A nonisospectral orbit satisfying the dynamical hypotheses of Theorem 28 can have an entropy level set unbounded above.]

Take the orbit and generator of (59) and (60). Theorem 18 verifies the state condition at every time and gives

#numbered("196", [$ E \( X \( pi \/ 2 \) \) < E \( X \( 0 \) \) \, #h(1.4em) X \( t + 2 pi \) = X \( t \) . $]) <eq-196>

If the spectrum were constant, (93) would make the entropy constant, contrary to the strict inequality. On the other hand, for any proposed upper bound $b$ choose a natural number $n > b \/ \( 2 pi \)$. Then

#numbered("197", [$ 2 pi n > b \, #h(1.4em) E \( X \( 2 pi n \) \) = E \( X \( 0 \) \) . $]) <eq-197>

Thus an infinite sample alone cannot force isospectrality. Theorem 35 uses a finite accumulation point. The displayed sampling times escape to infinity, and each bounded interval contains only finitely many of them.

This example also has constant $G$. Even conservation of $G$ at every time together with these equal entropy samples does not suffice.

#fig("figures/orbit.svg", alt:"Constant prediction gain and varying entropy deficit along a periodic unitary orbit")

#cap[Figure 6. Numerical plot of (59). The gain stays at $1 \/ 5$ (A) while the deficit varies (B). Markers are spaced by $pi \/ 2$. Theorem 18 gives the exact comparison.]

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSamples.lean#L31")[Paper.T36] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L86")[Paper.T18] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Autonomous.lean#L60")[Orbit.periodic] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Autonomous.lean#L52")[Orbit.autonomous] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/EntropyOrbit.lean#L38")[EntropyOrbit.equivalence]]

#pagebreak()

#head("20")[Exactly which monomials are constant] <sec-20>

#claim[#strong[Theorem 37. Exact period criterion.] Take the regular algebraic setting, base point and local logarithms of §15. Let $W$ be the real span of the returns $cal(N)$ in (120). Let $cal(K)$ consist of the integer exponents $k$ for which $M_k \( e^L \)$ is constant near the base point. Then]

#numbered("198", [$ cal(K) = bb(Z)^r inter W^perp \, #h(1.4em) W^perp = "span"_(bb(R)) cal(K) . $]) <eq-198>

Moreover $W^perp$ has a finite real basis in $cal(K)$. No entropy hypothesis is needed. Section 16 proves constancy from orthogonality. In the reverse direction, a constant product gives on a small disk

#numbered("199", [$ H_k \( L \( z \) \) - H_k \( ell^0 \) in tau bb(Z) . $]) <eq-199>

The difference is continuous and zero at the base, hence identically zero. Continue the identity for $H_k$ itself along any returning chain to get

#numbered("200", [$ 0 = H_k \( ell^0 + tau n \) - H_k \( ell^0 \) = tau \( k dot.op n \) . $]) <eq-200>

Thus $k in W^perp$. Sections 15.3 and 16.6 give the remaining assertions.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperPeriods.lean#L16")[Paper.T37] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PathMonodromy.lean#L56")[Monodromy.returns\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ConstantExponent.lean#L71")[Monodromy.constant\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PeriodSpace.lean#L27")[Monodromy.spaces\_exact] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/IntegralOrthogonal.lean#L86")[IntegralSpace.finite\_basis]]

#pagebreak()

#head("20.1")[Positive tuples in one path component] <sec-20-1>

#claim[#strong[Theorem 38. Global uniqueness of a positive tuple.] In Theorem 37 assume also (122). Suppose $\( z \, ell \) \, \( w \, m \)$ lie in the path component of the base point in (119). If $x = e^ell$ and $y = e^m$ are entrywise positive real tuples, then $x_i = y_i$ for each label.]

For each $n in cal(N)$, continue the holomorphic identity (123) along both chains. Evaluate at the endpoints and use injectivity of the inclusion of the reals to get

#numbered("201", [$ n dot.op x = n dot.op y = 0 \, #h(1.4em) x - y in W^perp . $]) <eq-201>

By §16 each exponent in $cal(K)$ gives a constant product along the accessible component. Positivity allows fresh real logarithms at the endpoints, so

#numbered("202", [$ M_k \( x \) = M_k \( y \) med \( k in cal(K) \) \, #h(1.4em) ln x - ln y in W . $]) <eq-202>

Equation (146) again gives entrywise equality. Intermediate roots can be complex and the endpoint logarithms can differ by periods. The result concerns exponential values. It requires no equality of $z \, w$ and asserts no equality of $ell \, m$.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperPeriods.lean#L29")[Paper.T38] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PositiveReturn.lean#L19")[Monodromy.Chain.relation] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PositiveReturn.lean#L35")[Monodromy.endpoint\_perp] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PositiveReturn.lean#L48")[Monodromy.positive\_connected] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PeriodPairing.lean#L45")[IntegralSpace.separate]]

#pagebreak()

#head("21")[A finite interval determines the orbit] <sec-21>

Let $cal(D)_d$ denote the density matrices of size $d gt.eq 1$. Recall that $E = log_2 d - S_("vN")$. In a fixed dimension, constant entropy and constant deficit express the same condition. We return to the time domain in §11.10.

#claim[#strong[Theorem 39. Finite interval.] Let $a < b$ and let $A$ be continuous on $\[ a \, b \]$. On the open interval suppose it is a density matrix, solves one fixed real-linear equation and satisfies $E \( A \( t \) \) = c$. There is a unique solution $B$ on the real line extending $A$. It is a density matrix at every real time, its spectrum with multiplicities is constant and $E \( B \( t \) \) = c$.]

#numbered("203", [$ dot(A) \( t \) = L \( A \( t \) \) \, #h(1.4em) L : M_d \( bb(C) \) arrow.r M_d \( bb(C) \) . $]) <eq-203>

For any $s in \[ a \, b \]$ the only possible extension is

#numbered("204", [$ B \( t \) = exp \( \( t - s \) L \) A \( s \) \, #h(1.4em) t in bb(R) . $]) <eq-204>

#sub[Order of proof]

First construct an analytic matrix solution. Next recover validity and constant entropy on the entire line from the observations. Only then does the bounded-orbit argument of Theorem 28 apply. Sections 21.1--22.4 prove a stronger sampling statement that implies this theorem.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperWindow.lean#L16")[Paper.T39] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperWindow.lean#L26")[Paper.T39\_samples] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperWindow.lean#L31")[Paper.T39\_bounded] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/WindowFlow.lean#L82")[Window.Solves.unique] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PartialOrbit.lean#L32")[at\_limit]]

#pagebreak()

#head("21.1")[Validity and the reading as one observation] <sec-21-1>

Let $J$ be any real interval, open, closed, half-open or unbounded. Write $"Sol"_J \( L \, A \)$ when $A$ is continuous on $J$ and differentiable with (203) in its interior. Any assigned values outside $J$ play no role.

#numbered("205", [$ R \( X \, c \) med arrow.l.r.double med X in cal(D)_d med upright(" and ") med E \( X \) = c . $]) <eq-205>

In (205) entropy is read only on a state. Write $a in S'$ if for every $r > 0$ some $t in S$ satisfies $0 < \| t - a \| < r$. The point $a$ may be an omitted endpoint and the approach may be one-sided.

#sub[Sampling form of Theorem 39]

Keep the interval equation and continuity. The remaining hypotheses can be reduced together to

#numbered("206", [$ S subset.eq J \, #h(1.4em) S' eq.not ∅ \, #h(1.4em) R \( A \( t \) \, c \) quad \( t in S \) . $]) <eq-206>

All conclusions of Theorem 39 still hold. In particular, any bounded infinite set suffices. Every open subinterval of positive length supplies such samples. Section 27 proves that infinitude is also necessary for bounded schedules uniform over all finite dimensions.

#sub[A one-sided example]

Take $J = \( a \, b \)$ with $a < b$ and the same valid reading at $t_n = a + \( b - a \) \/ \( n + 2 \)$ for $n = 0 \, 1 \, dots.h$. The times decrease strictly to $a$. Even though $A \( a \)$ is unspecified, the solution on $J$ has a uniquely determined extension value there.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperWindow.lean#L26")[Paper.T39\_samples] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperWindow.lean#L31")[Paper.T39\_bounded] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AnalyticStates.lean#L20")[read\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AccumulationSets.lean#L14")[bounded\_samples] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/WindowSamples.lean#L31")[Window.independent]]

#pagebreak()

#head("21.2")[Uniqueness up to the endpoints] <sec-21-2>

Fix $u < v$ in $J$ and choose $m$ in $\( u \, v \)$. A linear map in finite dimension is Lipschitz. Uniqueness for the equation on $\[ u \, v \]$ identifies $A$ with the global solution $B_m$ through $A \( m \)$. This uses derivatives in the interior and continuity at the two endpoints.

#numbered("207", [$ B_m \( u \) = A \( u \) \, #h(1.4em) B_m \( v \) = A \( v \) . $]) <eq-207>

Fix $s in J$ and take (204) as $B_s$. For any $t in J$ distinct from $s$, use $s \, t$ as the two endpoints. The solutions $B_m$ and $B_s$ agree at $s$, so global uniqueness for the same equation identifies them everywhere. Hence $A \( t \) = B_s \( t \)$. A singleton interval requires no comparison.

#sub[What is unique]

Even extensions solving different fixed linear equations coincide as curves if they agree on a set with a real accumulation point. This follows by analytic uniqueness. Their operators need agree only on the real span of the trajectory.

#numbered("208", [$ \( L_1 - L_2 \) B \( t \) = 0 #h(1.4em) \( t in bb(R) \) . $]) <eq-208>

#sub[Why endpoint continuity is explicit]

For an open interval one may omit endpoint data entirely. If endpoint values are supplied without continuity, a constant pure state in the interior can be replaced at an endpoint by the maximally mixed state. In dimension at least two this changes its spectrum and prevents continuous extension with that endpoint.

At this stage positivity, normalization and boundedness of $B$ are still open.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/WindowFlow.lean#L48")[segment] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/WindowFlow.lean#L62")[Window.Solves.pair] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/WindowFlow.lean#L35")[unique\_at] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/WindowFlow.lean#L68")[agree] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/WindowSamples.lean#L31")[Window.independent]]

#pagebreak()

#head("21.3")[Why positivity needs a proof] <sec-21-3>

A real-linear equation can have a solution on the whole real line whose lifetime as a density matrix is finite. Consider the following two-level example.

#numbered("209", [$ A \( t \) = "diag" \( t \, 1 - t \) \, #h(1.4em) H = "diag" \( 1 \, - 1 \) . $]) <eq-209>

#numbered("210", [$ L \( X \) = upright(R e) thin "Tr" \( X \) thin H \, #h(1.4em) dot(A) \( t \) = L \( A \( t \) \) . $]) <eq-210>

The trace is identically one. Positivity requires both diagonal entries to be nonnegative, hence

#numbered("211", [$ A \( t \) in cal(D)_2 quad arrow.l.r.double quad 0 lt.eq t lt.eq 1 . $]) <eq-211>

The endpoints have the same spectrum and zero entropy. The midpoint is $I \/ 2$. Validity throughout the interval and equal endpoint readings therefore fail to force a constant spectrum. Extending positivity by an analytic identity, as one can do for Hermiticity, would give a false conclusion here.

#fig("figures/lifetime.svg", alt:"Two-level spectrum and entropy on the interval of validity")

#cap[Figure 7. Solid curves give the two eigenvalues (A) and entropy (B) on the valid interval. Dashed segments extend the eigenvalues outside, where one is negative.]

#sub[The possible obstruction]

An analytic eigenvalue branch could cross zero at a boundary. Can the crossing persist if equal-entropy samples converge to that point from one side? We show that the branch must vanish throughout a neighborhood.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FiniteLifetime.lean#L33")[ShortExamples.dynamics] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FiniteLifetime.lean#L22")[legal] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FiniteLifetime.lean#L52")[endpoints] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FiniteLifetime.lean#L43")[finite\_lifetime] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FiniteLifetime.lean#L48")[level\_finite]]

#pagebreak()

#head("21.4")[Continuing the equality constraints first] <sec-21-4>

Suppose $B : bb(R) arrow.r M_d \( bb(C) \)$ is real analytic. For now use only validity at the samples and $a in S'$. The adjoint is continuous and real-linear, so both real-analytic maps below vanish on $S$.

#numbered("212", [$ t mapsto B \( t \)^(*) - B \( t \) \, #h(1.4em) t mapsto upright(R e) thin "Tr" B \( t \) - 1 . $]) <eq-212>

The identity principle makes both vanish on the real line. A Hermitian matrix has real trace, hence trace one here. The spectrum is real and $m_j \( t \) = "Tr" \( B \( t \)^j \)$ is analytic. The splitting theorem of §19 needs only real roots and analytic power sums, giving analytic labels $u_1 \, dots.h \, u_d$ near $a$.

#numbered("213", [$ sum_i u_i \( t \)^j = m_j \( t \) \, #h(1.4em) j = 0 \, 1 \, dots.h $]) <eq-213>

In that neighborhood validity is exactly $u_i gt.eq 0$ for every $i$. This is guaranteed only at the samples so far. The labels in (213) allow roots to meet, split or exchange order. No ordered eigenvalue is differentiated.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AnalyticStates.lean#L30")[hermitian\_global] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AnalyticStates.lean#L42")[trace\_global] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ReadingPropagation.lean#L17")[fit\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AnalyticSplitting.lean#L15")[analytic\_splitting]]

#pagebreak()

#head("22")[Analytic readings and rank] <sec-22>

#claim[#strong[Theorem 40. Continuation of an analytic reading.] Let $B : bb(R) arrow.r M_d \( bb(C) \)$ and $r : bb(R) arrow.r bb(R)$ be real analytic. If $R \( B \( t \) \, r \( t \) \)$ holds at a set of times with a real accumulation point, it holds everywhere and the rank of $B$ is constant.]

#strong[Local form.] For an everywhere valid analytic curve, $E \( B \( t \) \)$ is real analytic at $a$ exactly when the rank is constant near $a$. Existence of some global analytic reading as in Theorem 40 is likewise equivalent to validity and constant rank on the line.

#sub[Local equation]

Let $a$ be a sample accumulation point. Using the labels of §21.4, convert the reading to natural logarithms. Put $phi.alt \( x \) = x ln \| x \|$ with $phi.alt \( 0 \) = 0$. At the sample times we have

#numbered("214", [$ u_i \( t \) gt.eq 0 \, #h(1.4em) sum_i phi.alt \( u_i \( t \) \) = r \( t \) ln 2 - ln d = : C \( t \) . $]) <eq-214>

Extending $phi.alt$ to negative arguments helps analyze the singularity. Quantum entropy remains defined only on states.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperWindow.lean#L36")[Paper.T40] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperWindow.lean#L41")[Paper.T40\_local] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RankProfile.lean#L48")[profile\_iff\_rank] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RankContact.lean#L27")[rank\_near] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ReadingPropagation.lean#L38")[open\_profile]]

#pagebreak()

#head("22.1")[A one-sided test at a zero eigenvalue] <sec-22-1>

For each $u_i$ with nonzero germ write $u_i \( t \) = \( t - a \)^(n_i) v_i \( t \)$ with $v_i \( a \) eq.not 0$. Define two analytic functions, summing over precisely these branches.

#numbered("215", [$ U = sum_i u_i ln \| v_i \| \, #h(1.4em) V = sum_i n_i u_i . $]) <eq-215>

On a punctured neighborhood the sum of the $phi.alt \( u_i \)$ equals $U + V ln \| t - a \|$. Hence on the samples

#numbered("216", [$ C - U = V ln \| t - a \| . $]) <eq-216>

By §19.8 both $C - U$ and $V$ vanish as germs. Indeed, if $V$ has nonzero germ, $\( C - U \) \/ V$ is meromorphic. After multiplication by $t - a$ its limit along the samples is zero, so the singularity is removable. Yet the difference quotients tend to minus infinity there. If $V$ vanishes as a germ, analytic uniqueness handles $C - U$ directly.

Crucially, every $n_i u_i$ is nonnegative on the samples. Their sum is zero. Thus every branch with $n_i > 0$ vanishes at these samples and hence as a germ. No branch vanishing at $a$ can leave zero.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/EntropyContact.lean#L18")[vanished] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/EntropyContact.lean#L37")[pattern] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RankEntropy.lean#L16")[log\_term] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LogSingularGerm.lean#L46")[log\_coefficients] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LogSingularGerm.lean#L18")[Splitting.log\_obstruction]]

#pagebreak()

#head("22.2")[From one accumulation point to the line] <sec-22-2>

Continuity gives $u_i \( a \) gt.eq 0$. By the preceding argument there is a single neighborhood on which each branch is identically zero or strictly positive. The sum in (214) is now analytic there, so uniqueness gives equality throughout that neighborhood.

#numbered("217", [$ H = { t : R \( B \( t \) \, r \( t \) \) } \, #h(1.4em) H' subset.eq "int" H . $]) <eq-217>

#sub[Continuation without global labels]

Put $O = "int" H$. The hypothesis and (217) give $O eq.not ∅$. If $b in overline(O) \\ O$, every punctured neighborhood of $b$ meets $O$ and therefore $H$. Equation (217) puts $b$ in $O$, a contradiction. Thus

#numbered("218", [$ overline(O) = O \, #h(1.4em) O = bb(R) . $]) <eq-218>

This step gives both validity and the reading identity. Every point is now an accumulation point of $H$, so the number of positive local branches is locally constant. This number is the matrix rank and is constant on the line. This proves the forward assertion of Theorem 40.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/EntropyContact.lean#L59")[Contact.neighborhood] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ReadingPropagation.lean#L38")[open\_profile] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AccumulationSets.lean#L24")[propagates] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ReadingPropagation.lean#L50")[profile] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RankContact.lean#L27")[rank\_near]]

#pagebreak()

#head("22.3")[When rank permits analytic entropy] <sec-22-3>

Let $B$ be a real-analytic curve of states on the line. If $E \( B \( t \) \)$ is analytic at $a$, use its own germ for the reading in (214). Section 22.1 uses analyticity of $r$ only near $a$, so every label zero at $a$ vanishes locally.

#numbered("219", [$ "rank" B \( t \) = \# { i : u_i \( t \) eq.not 0 } . $]) <eq-219>

Conversely, suppose the rank is locally constant. Those labels already nonzero at $a$ remain so on a smaller neighborhood. By (219) no other label can become nonzero there. Positive labels have analytic logarithms and zero labels make zero contribution. Thus entropy is analytic.

#numbered("220", [$ E compose B med upright("analytic at ") a quad arrow.l.r.double quad "rank" B med upright("locally constant at ") a . $]) <eq-220>

If validity and rank constancy hold on the whole line, $r = E compose B$ supplies the analytic reading in Theorem 40. Section 22.2 proved the converse. Individual positive eigenvalues can still vary.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperWindow.lean#L41")[Paper.T40\_local] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RankContact.lean#L22")[rank\_slots] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RankContact.lean#L45")[fixed\_slots] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RankProfile.lean#L14")[analytic\_of\_rank] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RankProfile.lean#L48")[profile\_iff\_rank]]

#pagebreak()

#head("22.4")[The dichotomy for one entropy level] <sec-22-4>

For any matrix solution $B$ on the line put $F_c = { t : R \( B \( t \) \, c \) }$. Call $B$ rigid when it is everywhere valid and its spectrum with multiplicities is independent of time.

#claim[#strong[Theorem 41. Joint levels.] A solution of a fixed real-linear equation is rigid exactly when at least one $F_c$ has a real accumulation point. For each $c$, either $F_c$ is the whole line or it meets every compact interval in a finite set.]

#numbered("221", [$ F'_c eq.not ∅ quad arrow.l.r.double quad F_c = bb(R) . $]) <eq-221>

#strong[Proof.] The solution is analytic. Given an accumulation point, take $r = c$ in Theorem 40 to get (221). The entire trajectory now lies in the compact state space. Its boundedness makes the continuation proof of Theorem 28 applicable and yields isospectrality. The reverse implication follows from the spectral formula. Infinitely many hits in a compact set would supply a real accumulation point.

Apply this result to the unique extension of §21.2. Condition (206) gives rigidity and completes the proof of Theorem 39.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperWindow.lean#L46")[Paper.T41] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PartialOrbit.lean#L32")[at\_limit] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PartialOrbit.lean#L39")[accumulation\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PartialOrbit.lean#L55")[Contact.finite\_hits] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperOrbit.lean#L22")[Paper.T28] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperWindow.lean#L26")[Paper.T39\_samples]]

#pagebreak()

#head("23")[Drift data need one valid anchor] <sec-23>

For Hermitian $X$ let $P_lambda \( X \)$ project orthogonally onto the entire eigenspace at $lambda$, including the zero level when present. Write $Q_L \( X \)$ when $X$ is Hermitian and

#numbered("222", [$ "Tr" \( P_lambda \( X \) L \( X \) \) = 0 quad \( lambda in "spec" X \) . $]) <eq-222>

#claim[#strong[Theorem 42. Drift samples.] Assume $"Sol"_J \( L \, A \)$ and validity at one $b in J$. If $S subset.eq J$ has a real accumulation point and $Q_L \( A \( t \) \)$ holds on $S$, the unique global extension is rigid. The anchor $b$ may lie outside $S$.]

#strong[Proof.] Extend to $B$ and recover Hermiticity everywhere. Put $m_n \( t \) = upright(R e) "Tr" \( B \( t \)^n \)$. For $n gt.eq 1$, cyclicity and the spectral decomposition give at each sample

#numbered("223", [$ m'_n = n sum_lambda lambda^(n - 1) upright(R e) "Tr" \( P_lambda L \( B \) \) = 0 . $]) <eq-223>

Every $m'_n$ is analytic and thus identically zero. The spectrum equals that at $b$, giving validity. Conversely a rigid solution satisfies (222) everywhere. The zero matrix path passes every drift test, so validity cannot be inferred without an anchor.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperWindow.lean#L52")[Paper.T42] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DriftSamples.lean#L60")[drift\_limit] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DriftSamples.lean#L42")[constant\_moments] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DriftSamples.lean#L70")[Contact.stationary\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/WindowSamples.lean#L39")[drift]]

#pagebreak()

#head("23.1")[Differential equivalence of drift and spectrum] <sec-23-1>

#claim[#strong[Theorem 43. Interval equivalences.] A curve of states continuous on $J$ and differentiable in its interior is isospectral exactly when $"Tr" \( P_lambda dot(A) \) = 0$ at every interior point and spectral level. With a fixed real-linear equation on a nondegenerate $J$ we also have the following implications.]

#numbered("224", [$ E med upright("constant") med arrow.l.r.double med upright("isospectral") med arrow.r.double med G med upright("constant") . $]) <eq-224>

#strong[Proof.] Zero drift annihilates the derivatives of all trace powers as in (223). For $u < v$ in $J$ apply the mean value theorem on $\[ u \, v \]$. The power sums agree at the endpoints. Finite interpolation recovers multiplicities.

Conversely, all trace powers are constant. At a fixed interior time interpolate a polynomial equal to one at the chosen level and zero at the others. Combine the power derivatives divided by their orders to obtain zero real drift for that block. The velocity is Hermitian because adjoint commutes with real differentiation. The product of two Hermitian matrices has real trace, so the full complex trace vanishes.

Theorem 39 and the spectral formulas give (224).

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperWindow.lean#L57")[Paper.T43] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperWindow.lean#L61")[Paper.T43\_linear] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/IntervalDifferential.lean#L45")[differential\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/IntervalDifferential.lean#L34")[hermitian\_deriv] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/IntervalDifferential.lean#L18")[zero\_interior]]

#pagebreak()

#head("23.2")[Observing the sum of two relative entropies] <sec-23-2>

Let $u = I \/ d$. At a sample suppose the two states $A = A \( t \)$ and $sigma = sigma \( t \)$ satisfy the moment matching of §4.2. For every $n gt.eq 0$ this means

#numbered("225", [$ upright(R e) "Tr" \( sigma^n A \) = upright(R e) "Tr" \( sigma^(n + 1) \) . $]) <eq-225>

#claim[#strong[Theorem 44. Sparse observations of the sum.] Assume $"Sol"_J \( L \, A \)$ and a subset $S subset.eq J$ with a real accumulation point. Require the preceding conditions and the common value $C$ below only on $S$. Then $C$ is finite and the unique global extension is rigid with deficit $C$ everywhere.]

#numbered("226", [$ D_2 \( sigma parallel u \) + D_2 \( A parallel sigma \) = C \, #h(1.4em) C in bb(R) union { + oo } . $]) <eq-226>

#strong[Proof.] Interpolation in (225) gives $"supp" A subset.eq "supp" sigma$. Interpolate the logarithm on the positive spectrum next. Both terms are finite and sum to $E \( A \)$. One sample fixes a real constant. Each remaining observation gives (205), so Theorem 39 applies.

A compact-group average for a continuous unitary representation matches moments. In general the references need only be supplied at the samples, with no continuity or common averaging operation.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperWindow.lean#L67")[Paper.T44] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/WindowTotals.lean#L16")[source\_samples] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/WindowTotals.lean#L25")[matching\_bits] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/WindowTotals.lean#L44")[compact\_samples]]

#pagebreak()

#head("23.3")[Two implications and their limits] <sec-23-3>

#sub[A fixed generator and constant prediction gain]

Restrict the three-dimensional periodic orbit of §11.10 to $J = \[ 0 \, pi \/ 2 \]$. The generator stays fixed and the deficits at the two endpoints differ. On this finite interval

#numbered("227", [$ G \( A \( t \) \) = 1 \/ 5 \, #h(1.4em) E \( A \( pi \/ 2 \) \) < E \( A \( 0 \) \) . $]) <eq-227>

#sub[Analyticity and constant entropy]

For every $d gt.eq 3$ the local coordinates of §§11.8--11.9 also yield an everywhere positive definite, periodic, real-analytic curve of states. Fix the entropy coordinate and vary the prediction coordinate along a sufficiently small sinusoid. Then

#numbered("228", [$ E \( A \( t \) \) = E \( A \( 0 \) \) \, #h(1.4em) G \( A \( pi \/ 2 \) \) eq.not G \( A \( 0 \) \) . $]) <eq-228>

By Theorem 43 this curve cannot solve any fixed real-linear equation even on $J$. Analyticity of the entries alone allows the use of Theorem 40 but cannot promote constant entropy to a constant spectrum.

The next three sections treat a generator on the observed matrices, a linear system with hidden variables and a condition on spectral moments alone. They address different questions of necessity.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/WindowExamples.lean#L25")[prediction\_only] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/WindowExamples.lean#L33")[analytic\_only] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L86")[Paper.T18] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperWindow.lean#L61")[Paper.T43\_linear]]

#pagebreak()

#head("24")[Testing for a generator without specifying one] <sec-24>

Write $cal(R)_J$ for continuity on $J$ and differentiability in the interior. Write $C_m$ if for all $0 lt.eq k lt.eq m$, all interior times $t \, s_1 \, dots.h \, s_k$ and all real coefficients $a_i$, one has

#numbered("229", [$ A \( t \) = sum_(i = 1)^k a_i A \( s_i \) med arrow.r.double med dot(A) \( t \) = sum_(i = 1)^k a_i dot(A) \( s_i \) . $]) <eq-229>

#claim[#strong[Theorem 45. Linear relations.] Let $J$ be an interval. For curves Hermitian in its interior the following equivalence holds. For unrestricted complex matrices replace the index by $2 d^2$.]

#numbered("230", [$ \( exists L \) med "Sol"_J \( L \, A \) quad arrow.l.r.double quad cal(R)_J med upright(" and ") med C_(d^2) . $]) <eq-230>

Necessity follows by linearity. In particular a return to the same point forces equality of velocities. Sufficiency requires simultaneous preservation of all observed relations. A finite length bound still quantifies over all choices of times.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperDynamics.lean#L21")[Paper.T45] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/IntervalGenerator.lean#L37")[general] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/IntervalGenerator.lean#L49")[Relations.hermitian] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LinearConsistency.lean#L38")[Relations.sufficient]]

#pagebreak()

#head("24.1")[Building the operator from observed relations] <sec-24-1>

Let $V$ be the real span of the interior values and let $r = dim V$. Choose a basis $A \( s_1 \) \, dots.h \, A \( s_r \)$ among those values. A Hermitian matrix has $d$ real diagonal entries and $d \( d - 1 \) \/ 2$ independent complex off-diagonal entries, so $r lt.eq d^2$.

#numbered("231", [$ L_0 (sum_(i = 1)^r b_i A \( s_i \)) = sum_(i = 1)^r b_i dot(A) \( s_i \) . $]) <eq-231>

Apply (229) to the basis expansion of every $A \( t \)$. This gives $L_0 A \( t \) = dot(A) \( t \)$. Extend $L_0$ by zero on a complement. Even if $V$ has dimension zero, the empty-sum test forces every corresponding velocity to be zero. This proves Theorem 45.

#sub[Actual dimension and uniform bound]

If $r$ is known, $C_r$ suffices. In fact, after one such basis has been fixed, it suffices to test the corresponding expansion for each $t$. Trace-one Hermitian matrices lie in an affine hyperplane but their real linear span may still have dimension $d^2$.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LinearConsistency.lean#L25")[extend\_independent] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LinearConsistency.lean#L38")[Relations.sufficient] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/IntervalGenerator.lean#L49")[Relations.hermitian] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/HermitianSpace.lean#L78")[herm\_dimension]]

#pagebreak()

#head("24.2")[Why one fewer term fails] <sec-24-2>

#claim[#strong[Theorem 46. Sharp relation length.] For every $d gt.eq 2$ there is a real-analytic curve of positive definite states on $\[ - 1 \, 1 \]$ satisfying $C_(d^2 - 1)$ but admitting no fixed real-linear generator. For unrestricted complex matrices even $2 d^2 - 1$ terms need not suffice.]

#strong[Proof.] Work first in $bb(R)^m$ with $m gt.eq 2$. Set

#numbered("232", [$ q \( t \) = frac(1 + t^3, 2) \, #h(1.4em) v \( t \) = \( 1 \, q \( t \) \, dots.h \, q \( t \)^(m - 1) \) . $]) <eq-232>

Choose $j lt.eq m$ distinct times. Restriction to the first $j$ coordinates gives a Vandermonde matrix at distinct nodes, so the vectors are independent. If $k lt.eq m - 1$ in (229), moving all terms to one side involves at most $m$ distinct times. After collecting repeated indices every coefficient is zero. Any assignment of velocities therefore passes these tests.

Yet $v' \( 0 \) = 0$ and $v$ varies. If $D v$ solved a fixed equation for a real-linear injection $D$, then $L \( D v \( 0 \) \) = 0$. The stationary solution would meet $D v$ at zero, contradicting uniqueness.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperDynamics.lean#L25")[Paper.T46] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RelationOptimal.lean#L17")[moment\_independent] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ShortRelations.lean#L18")[automatic] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FlatCurve.lean#L40")[flat] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FlatCurve.lean#L56")[Relations.impossible]]

#pagebreak()

#head("24.3")[Embedding the example in positive states] <sec-24-3>

Take $m = d^2$ and a real basis $H_1 \, dots.h \, H_(m - 1)$ of traceless Hermitian matrices. Choose $c_i gt.eq 0$ with $c_i I + H_i$ positive semidefinite. For $0 lt.eq x_i lt.eq 1$ we have

#numbered("233", [$ c_i I + x_i H_i = \( 1 - x_i \) c_i I + x_i \( c_i I + H_i \) succ.curly.eq 0 . $]) <eq-233>

Put $C = 1 + sum_i c_i$. Summing and adding $I$ gives strict positivity. Define

#numbered("234", [$ D \( x \) = frac(x_0 C I + sum_(i = 1)^(m - 1) x_i H_i, C d) . $]) <eq-234>

The trace gives $x_0$, and the basis determines the remaining coefficients. Thus $D$ is injective. In (232), $v_0 \( t \) = 1$ and all coordinates lie in $\[ 0 \, 1 \]$ on the chosen interval. Hence $A = D v$ is the required positive definite example. Without state constraints take $m = 2 d^2$ and any real-linear isomorphism onto the space of complex matrices.

#sub[Scope of the bound]

Theorem 46 concerns existence of a generator. Less structure can suffice to infer the spectrum from readings.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PositiveCube.lean#L32")[cube] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PositiveCube.lean#L22")[segment\_positive] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TraceEmbedding.lean#L28")[place\_trace] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TraceEmbedding.lean#L38")[place\_injective] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TraceEmbedding.lean#L47")[cube\_image]]

#pagebreak()

#head("25")[Recovering a model from local translates] <sec-25>

Allow the observed matrix to be a linear output of a finite-dimensional system. Let $J$ be a nondegenerate interval. At each $a in J^compose$ take open intervals $U in.rev a$ and $H in.rev 0$ with $U + H subset.eq J^compose$. Consider the following space of functions on the common domain $U$.

#numbered("235", [$ V_(U \, H) = "span"_(bb(R)) { t mapsto A \( t + h \) : h in H } . $]) <eq-235>

Say that $A$ has locally finite translation rank if it is continuous on $J$ and at every interior point the intervals can be chosen so this space is finite dimensional. Its dimension may depend on the point.

#claim[#strong[Theorem 47. Realization criterion.] This condition is equivalent to existence of a unique function $B$ on the line agreeing with $A$ on $J$ and admitting the following representation with real-linear $M \, b$ on a finite-dimensional internal space.]

#numbered("236", [$ B \( t \) = b \( e^(t M) v \) . $]) <eq-236>

Necessity follows from the exponential addition law. Each translate is the image of $w = e^(h M) v$ under the same linear map $w mapsto \( t mapsto b \( e^(t M) w \) \)$. Theorem 39 uses the identity output.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperDynamics.lean#L33")[Paper.T47] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TranslateCriterion.lean#L51")[Realization.criterion] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TranslateCriterion.lean#L22")[finite\_patch] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TranslateCriterion.lean#L60")[of\_solves] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GlueModels.lean#L50")[one\_patch]]

#pagebreak()

#head("25.1")[How continuity leads to differentiability] <sec-25-1>

For sufficiency choose real coordinates $V = bb(R)^k$ for (235). Let $p \( t \)$ be evaluation at $t$ in these coordinates and let $q \( h \)$ be the coordinates of the translate. Then

#numbered("237", [$ p \( t \) q \( h \) = A \( t + h \) \, #h(1.4em) "span" q \( H \) = V . $]) <eq-237>

The map sending $h$ to its translate is continuous for pointwise convergence. Coordinates on the finite-dimensional subspace are continuous, so $q$ is continuous. Define a linear subspace

#numbered("238", [$ W = { y in V : exists z in V \, med \( p \( t \) y \)' = p \( t \) z med med \( t in U \) } . $]) <eq-238>

For $alpha \, beta in H$ let $y = integral_alpha^beta q \( s \) thin dif s$. Move evaluation inside the integral. After substitution both endpoints move, so the fundamental theorem of calculus gives

#numbered("239", [$ \( p \( t \) y \)' = A \( t + beta \) - A \( t + alpha \) = p \( t \) \( q \( beta \) - q \( alpha \) \) . $]) <eq-239>

Thus $y in W$. As $beta arrow.r alpha$ the averages $y \/ \( beta - alpha \)$ converge to $q \( alpha \)$. The finite-dimensional subspace $W$ is closed and contains every $q \( alpha \)$, so $W = V$.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TranslateSpace.lean#L23")[factor] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MovingIntegral.lean#L15")[window\_derivative] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DerivativeSubspace.lean#L27")[averaged] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DerivativeSubspace.lean#L42")[good\_of\_average]]

#pagebreak()

#head("25.2")[Constructing and joining the local solutions] <sec-25-2>

For each standard basis vector $e_j$ choose a witness $z_j$ in (238). Set $X_j \( t \) = p \( t \) e_j$. The tuple $X$ satisfies a constant-coefficient equation and gives back the observed function.

#numbered("240", [$ X'_j = sum_i \( z_j \)_i X_i \, #h(1.4em) A \( t \) = sum_i q \( 0 \)_i X_i \( t \) . $]) <eq-240>

Write $M$ for the operator on the right. Differentiation on $U$ makes $e^(- t M) X \( t \)$ constant. Thus near $a$, $A$ agrees with an analytic function on the whole line of the form (236). Repeating at every interior point proves real analyticity throughout the interior.

#sub[One local representation suffices]

Fix any of the representations. The real analytic identity theorem gives agreement with $A$ on the connected set $J^compose$. Continuity and $J subset.eq overline(J^compose)$ include the endpoints. Any two representations agreeing on $J$ agree on the line. If interior analyticity is given in advance, it suffices to check finite dimension in (235) at one interior point.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LocalSystem.lean#L30")[derive\_system] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LocalSystem.lean#L41")[local\_system] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LocalRealization.lean#L44")[local\_model] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GlueModels.lean#L50")[one\_patch] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GlueModels.lean#L60")[glue]]

#pagebreak()

#head("25.3")[Unbounded internal variables and bounded output] <sec-25-3>

#claim[#strong[Theorem 48. Output rigidity.] Under Theorem 47, suppose $S subset.eq J$ has a real cluster point and a common valid reading $c$ on $S$. The unique output extension $B$ is rigid on the line and retains the reading $c$.]

By Theorem 40, $B$ is everywhere valid with constant reading, so its entries are bounded. For the internal solution $X \( t \) = e^(t M) v in V$ take the finite-dimensional complex function space

#numbered("241", [$ cal(V) = { ell compose X : ell in "Hom"_(bb(R)) \( V \, bb(C) \) \, med sup_t \| ell \( X \( t \) \) \| < oo } . $]) <eq-241>

Translation preserves this space. For $f in cal(V)$, difference quotients with nonzero steps belong to it and converge pointwise to $f'$. A finite-dimensional subspace is closed for pointwise convergence, hence

#numbered("242", [$ D cal(V) subset.eq cal(V) \, #h(1.4em) D f = f' . $]) <eq-242>

Uniqueness of derivatives makes $D$ complex linear. Applying the bounded-function argument of §§14.2--14.3 to this space places the entry germs in a field generated by finitely many exponential modes. Positive-spectrum rigidity in §18 and the spectral branches of §19 finish the proof.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperDynamics.lean#L37")[Paper.T48] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RankRigidity.lean#L24")[Realization.from\_samples] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/HiddenRigidity.lean#L42")[Realization.rigidity] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/BoundedPart.lean#L49")[Realization.derivative] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/HiddenRigidity.lean#L34")[fields]]

#pagebreak()

#head("25.4")[Families without a common generator] <sec-25-4>

Let each history $A_k$ be valid and have locally finite translation rank on its own nondegenerate interval $J_k$. Apply Theorem 48 separately and quantify over $k$ to get

#numbered("243", [$ \( forall k \, med E_k upright(" const.") \) arrow.l.r.double \( forall k \, med A_k upright(" isospectral") \) med arrow.r.double med \( forall k \, med G_k upright(" const.") \) . $]) <eq-243>

A non-isospectral history on a bounded interval hits each prescribed reading only finitely often. The following pure state shows that Theorem 48 genuinely enlarges the class of dynamics. Put

#numbered("244", [$ \( x \, y \, z \) = \( cos 2 t \, med sin 2 t cos t \, med sin 2 t sin t \) \, $]) <eq-244>

#numbered("245", [$ P \( t \) = 1 / 2 mat(delim: "(", 1 + x, y + i z; y - i z, 1 - x) . $]) <eq-245>

Since $x^2 + y^2 + z^2 = 1$, we have $P^2 = P$ and spectrum ${ 1 \, 0 }$. Translates involve only frequencies $0 \, 1 \, 2 \, 3$. Yet $P \( 0 \) = P \( pi \)$ while $P \( pi \/ 4 \) eq.not P \( 5 pi \/ 4 \)$. A fixed $L$ on $\[ 0 \, 2 pi \]$ would give a solution and its translate with the same initial value, violating uniqueness.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperDynamics.lean#L42")[Paper.T48\_family] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RankRigidity.lean#L31")[Realization.equivalence] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RankRigidity.lean#L42")[Realization.finite\_hits] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/HiddenExample.lean#L28")[strict] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/QubitLoop.lean#L37")[harmonic]]

#pagebreak()

#head("26")[Conditions on the spectrum alone] <sec-26>

Now put the cluster point $a$ inside a connected open interval $J$. Suppose every punctured neighborhood of $a$ contains a time satisfying $R \( A \( t \) \, c \)$. Matrix entries need not be continuous. Let $G_a$ be the field of fractions of analytic germs in §18.1. Fix a subfield $F$ containing $bb(C)$.

Require the following positive-branch criterion for $F$. If $d$ real analytic germs $u_i$ are positive at $a$, algebraic over $F$, and $sum_i u_i ln u_i$ has a common value at distinct times tending to $a$, then each germ is constant. Section 26.3 gives fields for which this condition is proved.

#numbered("246", [$ m_k \( t \) = "Re" "Tr" \( A \( t \)^k \) \, quad 1 lt.eq k lt.eq d . $]) <eq-246>

#claim[#strong[Theorem 49. Moment criterion.] Under the stated observations, $A$ is valid and isospectral throughout $J$ if and only if it is Hermitian there, its first $d$ positive moments are analytic on $J$, and the germs of $m_2 \, dots.h \, m_d$ at $a$ are algebraic over $F$.]

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperDynamics.lean#L52")[Paper.T49] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ExactTrace.lean#L56")[exact\_trace] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ExactTrace.lean#L23")[rigid\_of\_test] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SpectralContact.lean#L25")[fixed\_near]]

#pagebreak()

#head("26.1")[From finitely many moments to analytic branches] <sec-26-1>

At each $t$ take any list of real eigenvalues with multiplicity. No ordering in time is needed. Write $e_j$ for their elementary symmetric functions, with $e_0 = 1$. Newton's identities give

#numbered("247", [$ k e_k = sum_(j = 1)^k \( - 1 \)^(j - 1) e_(k - j) m_j . $]) <eq-247>

First obtain analyticity of $e_1 \, dots.h \, e_d$ by induction. For $k > d$, we have $e_k = 0$ and the same identity solves for $m_k$, giving analyticity of every higher moment. The zeroth moment is $d$.

#sub[Transferring the local problem to the line]

Choose $r > 0$ with $\( a - r \, a + r \) subset.eq J$. Change the time variable by

#numbered("248", [$ u \( s \) = a + \( r \/ 2 \) sin s \, #h(1.4em) u \( 0 \) = a \, quad u' \( 0 \) = r \/ 2 . $]) <eq-248>

The composed moments are analytic on the line and have real representing lists at each time. The splitting theorem of §19 gives analytic labels near zero. Compose with a local analytic inverse of $u$ to obtain analytic functions $f_i$ on one neighborhood of $a$ representing every moment simultaneously.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/NewtonRoots.lean#L14")[newton] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PowerRegularity.lean#L21")[SpectralTest.recurrence] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PowerRegularity.lean#L57")[all] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TimePatch.lean#L16")[time\_chart] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/IntervalSplitting.lean#L16")[local\_split]]

#pagebreak()

#head("26.2")[Passing algebraicity through multiple roots] <sec-26-2>

The analytic function $m_1 - 1$ vanishes at the samples, so its germ at $a$ is zero. The remaining required moments are algebraic by hypothesis. Write $\[ f \]$ for a germ. Applying (247) to germs puts all $\[ e_j \]$ in the relative algebraic closure $K$ of $F$ in $G_a$.

#numbered("249", [$ product_(i = 1)^d \( X - \[ f_i \] \) = sum_(j = 0)^d \( - 1 \)^j \[ e_j \] X^(d - j) in K \[ X \] . $]) <eq-249>

Thus each $\[ f_i \]$ is algebraic over $F$, including at repeated roots. At sample times, matching all moments gives identical multiplicities, so the labels are nonnegative and their entropy sum agrees. By the zero analysis of §22, labels with $f_i \( a \) = 0$ vanish identically nearby. All others are strictly positive there.

Replace each zero by one solely to apply the positive-branch criterion, using $1 ln 1 = 0$. Normalization is unnecessary at this step. Constant label germs make all moments constant on $J$ by analytic continuation. One sample in $J$ propagates validity and the reading. Conversely constant moments are algebraic over any such $F$.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AlgebraicSlots.lean#L29")[algebraic\_slots] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/NewtonRoots.lean#L27")[newton\_root] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MomentGerms.lean#L47")[algebraic\_list] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SpectralContact.lean#L25")[fixed\_near] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SpectralContact.lean#L47")[exact\_test]]

#pagebreak()

#head("26.3")[Two proved field criteria] <sec-26-3>

#claim[#strong[Theorem 50. Two classes of base fields.] Theorem 49 holds for either field below. In the first class $z in G_a$ is arbitrary. In the second $q$ is finite, $omega_j in bb(C)$, and $D$ denotes differentiation in time.]

#numbered("250", [$ F = bb(C) \( z \) \, #h(1.4em) F = bb(C) \( z_1 \, dots.h \, z_q \) \, quad D z_j = omega_j z_j . $]) <eq-250>

The first case uses the product-parameter theorem of §17. The second uses the differential-algebra theorem of §18. Both supply precisely the positive-branch criterion of §26. For example, taking the time coordinate as $z$ in the first case allows moments algebraic in time.

#sub[Quantifiers in a claim of minimality]

Among paths with the stated accumulating observations, the conditions of Theorem 49 are necessary and sufficient. With a class of dynamics fixed in advance, a different question asks which observation times force rigidity. We distinguish whether the dimension is fixed, when the generator is chosen and which errors are allowed.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperDynamics.lean#L59")[Paper.T50] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ExactTrace.lean#L63")[one\_parameter] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ExactTrace.lean#L67")[many\_modes] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ExactTrace.lean#L56")[exact\_trace]]

#pagebreak()

#head("27")[Exact sampling with no dimension bound] <sec-27>

Fix a bounded set $S subset.eq bb(R)$ of times. For all finite dimensions, fixed real-linear generators $L$ and global solutions $A$, ask separately whether each of three data sets forces rigidity.

#block[
#set enum(numbering: "(i)", start: 1)
+ A common $R \( A \( t \) \, c \)$ on $S$. (ii) One valid time and $Q_L \( A \( t \) \)$ on $S$. (iii) Positive definite states on the line and both readings on $S$.
]

#claim[#strong[Theorem 51. Bounded sets of times.] For each of these data sets, universal determination of rigidity is equivalent to $S$ being infinite.]

An infinite bounded set has a real cluster point, so sufficiency follows from Theorems 41 and 42. To prove necessity we construct an explicit example for a finite set. The empty set inherits a singleton example on dropping its one constraint.

#sub[Restriction to a finite interval]

For a nondegenerate interval containing $S$, use (204) first to prove sufficiency. The example fails isospectrality on every nondegenerate interval. Otherwise its analytic moments would be constant on the line, contradicting the construction.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSampling.lean#L18")[Paper.T51] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ExactSampling.lean#L57")[exact\_bounded] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ExactSampling.lean#L37")[entropy\_decides] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ExactSampling.lean#L41")[drift\_decides] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ExactSampling.lean#L50")[together\_infinite]]

#pagebreak()

#head("27.1")[Matching velocities at any finite set of times] <sec-27-1>

#claim[#strong[Theorem 52. Finite samples.] Given $m gt.eq 1$ times, there are two globally positive definite state trajectories in dimension at most $4 m + 4$, each solving a fixed equation. Their matrices and velocities agree at all given times. One is rigid and the other is not.]

Write $u \( t \) = e^(i t)$ and $T = u \( S \)$, and let $r = \| T \|$ count distinct phases. Construct

#numbered("251", [$ p \( X \) = product_(w in T) \( X - w \)^2 = sum_(j = 0)^(2 r) p_j X^j . $]) <eq-251>

#numbered("252", [$ x_j \( t \) = u \( t \)^j \, #h(1.4em) f \( x \) = frac(sum_j p_j x_j, 1 + sum_j \| p_j \|) . $]) <eq-252>

We have $x' = D x$ with $D_(j j) = i j$. Put $g \( t \) = f \( x \( t \) \)$. The triangle inequality gives $\| g \| lt.eq 1$. Double roots make $g = g' = 0$ at each sample. Infinitely many phases occur on the circle, so $g eq.not 0$ at some other time. This also works for unbounded sets of times having only finitely many phases.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSampling.lean#L23")[Paper.T52] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FiniteSchedule.lean#L48")[finite\_counter] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FiniteSchedule.lean#L32")[phases\_counter] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ObservationFailure.lean#L35")[witness] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FiniteSchedule.lean#L28")[dimension\_count]]

#pagebreak()

#head("27.2")[Encoding the harmonics in positive states] <sec-27-2>

Set $N = 2 r + 2$, $z \( t \) = \( g \( t \) \, x \( t \) \) in bb(C)^N$ and $sigma = 1 \/ \( 4 N \)$. With $Z = "diag" \( z \)$ put

#numbered("253", [$ H \( z \) = mat(delim: "(", 0, Z; Z^(*), 0) \, #h(1.4em) A \( t \) = sigma \( 2 I + H \( z \( t \) \) \) . $]) <eq-253>

Each coordinate has modulus at most one, so $I + H \( z \)$ is positive semidefinite. Pairing coordinates in the quadratic form bounds the absolute cross term by the sum of two modulus squares. Adding $I$ gives positive definiteness and $"Tr" A = 1$.

Let $C$ extract the diagonal of the upper right block. Then $C \( A \( t \) \) = sigma z \( t \)$. Define

#numbered("254", [$ K_f \( w \, y \) = \( f \( D y \) \, D y \) \, #h(1.4em) L_f = H compose K_f compose C . $]) <eq-254>

Since $z' = K_f z$, we get $A' = L_f \( A \)$. The entire matrix including the fixed background solves a homogeneous real-linear equation. Its dimension is $2 N = 4 r + 4 lt.eq 4 m + 4$.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PairedStates.lean#L57")[Sampling.valid] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PairedStates.lean#L54")[Sampling.positive] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PairedDynamics.lean#L38")[evolution] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ObservationBlock.lean#L55")[Sampling.dynamics] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PairedStates.lean#L42")[coordinate]]

#pagebreak()

#head("27.3")[Matching samples with changing purity] <sec-27-3>

Set $f$ to zero to obtain the reference path $B$. Every $x_j$ has modulus one, so its vectors at any two times differ only by coordinate phases. Let $U$ be the diagonal unitary of those phases. Conjugation by $"diag" \( U \, I \)$ takes one reference matrix to the other, proving rigidity of $B$.

#numbered("255", [$ t in S quad arrow.r.double quad A \( t \) = B \( t \) \, #h(1.4em) A' \( t \) = B' \( t \) . $]) <eq-255>

All samples have the same entropy. The trace of the velocity on each spectral block agrees with that of the reference, hence vanishes. Squaring and taking the trace gives

#numbered("256", [$ "Tr" \( A \( t \)^2 \) = sigma^2 (8 N + 2 sum_j \| z_j \( t \) \|^2) . $]) <eq-256>

Only $\| g \( t \) \|^2$ varies, attaining both zero and a positive value, so $A$ is nonrigid. By Theorems 39 and 43 it cannot have constant entropy or everywhere vanishing drift on any nondegenerate interval.

#fig("figures/samples.svg", alt:"Amplitude and purity gap between samples in the twelve-dimensional example")

#cap[Figure 8. Take $p \( Z \) = \( Z^2 - 1 \)^2$, $d = 12$. The amplitude is $\| g \| = 4 sin^2 \( t \) \/ 5$. By (256) the purity gap is $Delta = "Tr" \( A^2 \) - "Tr" \( B^2 \) = sin^4 \( t \) \/ 450$. At the dark markers both state and velocity match.]

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ObservationHits.lean#L31")[reference] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ObservationHits.lean#L54")[tangency] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PairedPurity.lean#L22")[purity] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ObservationFailure.lean#L17")[Sampling.distinct] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ExactSampling.lean#L68")[failure\_on\_interval]]

#pagebreak()

#head("28")[Finite tests at fixed dimension] <sec-28>

Fix the dimension $d$. First allow observation of the full spectrum or testing the velocity trace in every spectral block. For a reference time $b$ put

#numbered("257", [$ M \( X \, Y \) arrow.l.r.double X = X^(*) med and med forall n gt.eq 0 \, med "Tr" \( X^n \) = "Tr" \( Y^n \) . $]) <eq-257>

Call a set $T$ containing $b$ a test set if, for every global solution valid at least once, each of the following conditions is equivalent to rigidity.

#numbered("258", [$ forall t in T \, med Q_L \( A \( t \) \) #h(1.4em) upright("or") #h(1.4em) forall t in T \, med M \( A \( t \) \, A \( b \) \) . $]) <eq-258>

#claim[#strong[Theorem 53. Finite selection.] Given $L$, a set $S$ with a real cluster point and $b in S$, one can choose a finite test subset containing $b$. There is also an integer $m$ depending only on the dimension such that the following test set with reference $a$ works for all $L$, all $a$ and all $delta > 0$.]

#numbered("259", [$ T = { a + delta "frac" \( n sqrt(2) \) : 0 lt.eq n lt.eq m \, med n in bb(N) } . $]) <eq-259>

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSampling.lean#L29")[Paper.T53] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/StepParameters.lean#L21")[known] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FixedDimension.lean#L21")[two\_steps] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FixedDimension.lean#L65")[FiniteTests.uniform] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TestPrefix.lean#L72")[prefix\_bound]]

#pagebreak()

#head("28.1")[Reducing infinitely many tests to finite times] <sec-28-1>

First express drift by polynomial conditions. Spectral expansion and Lagrange interpolation give

#numbered("260", [$ Q_L \( X \) arrow.l.r.double X = X^(*) med and med forall n gt.eq 0 \, med "Tr" \( X^n L \( X \) \) = 0 . $]) <eq-260>

Expand $X^n$ as $sum_lambda lambda^n P_lambda$ in the forward direction. Conversely interpolate at the distinct eigenvalues to obtain $P_lambda$. Applying the real-part interpolation lemma to $L \( X \)$ and $i L \( X \)$ recovers the complex trace.

For fixed $L$, $A \( t \) = e^(\( t - b \) L) A \( b \)$ is real linear in $A \( b \)$. The residuals in (257) and (260), including Hermiticity, are complex polynomials in finitely many real coordinates.

#sub[What finite generation selects]

The ideal they generate is finitely generated. Each generator uses finitely many of the original polynomials. Collect their times. Passing all tests there annihilates the ideal, giving every identity on $S$. Analytic uniqueness at the cluster point and one valid time then give rigidity.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MomentTests.lean#L18")[drift\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MomentTests.lean#L63")[select\_drift] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MomentTests.lean#L71")[select\_spectrum] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/NoetherianTests.lean#L38")[FiniteTests.compress] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/StepParameters.lean#L21")[known]]

#pagebreak()

#head("28.2")[Choosing times before the generator] <sec-28-2>

If $S$ has a real cluster point and each time can be written $a + n h + m k$ for nonnegative integers $n \, m$, finite selection can precede the choice of $L$. Introduce four independent parameters $X \, L \, U \, V$ and consider

#numbered("261", [$ Y_(n \, m) = V^m U^n X \, #h(1.4em) L \( Y_(n \, m) \) . $]) <eq-261>

Choose one pair of indices per time. These expressions are polynomial in the real coordinates of all parameters, so the selection lemma of §28.1 applies. Only after selection substitute $X = A \( a \)$, $U = e^(h L)$ and $V = e^(k L)$. Then $Y_(n \, m)$ is the solution at that time.

In (259) take $h = delta sqrt(2)$ and $k = - delta$. The infinite sequence lies in $\[ a \, a + delta \)$ and its points are distinct by irrationality of $sqrt(2)$. It has a real cluster point. Select a finite subset at $a = 0 \, delta = 1$ and take a prefix covering it.

#numbered("262", [$ frac(d, d s) A \( a + delta s \) = delta L \( A \( a + delta s \) \) . $]) <eq-262>

The scaled generator is still covered by the universal quantifier. Thus the same prefix length works on every interval.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/StepParameters.lean#L77")[polynomial\_sample] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FixedDimension.lean#L21")[two\_steps] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FixedDimension.lean#L40")[schedule\_inj] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FixedDimension.lean#L55")[schedule\_grid] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TestPrefix.lean#L36")[rescale]]

#pagebreak()

#head("28.3")[Using the test on an interval] <sec-28-3>

Let $J$ be a nondegenerate interval, $A$ a valid solution there and $b in T subset.eq J$ with $T$ a test set of Theorem 53. Extend the solution. Either test in (258) is equivalent to constant entropy on the interval. Passing a test gives rigidity. The converse follows from Theorem 39 and the block conditions for a rigid solution.

#sub[Dimensions one and two]

When $d lt.eq 2$ either individual reading separates different spectra. It suffices to test finitely many scalar identities. With $E_t = E \( A \( t \) \)$ and $G_t = G \( A \( t \) \)$, we obtain

#numbered("263", [$ E upright(" constant on ") J arrow.l.r.double forall t in T \, med E_t = E_b \, $]) <eq-263>

#numbered("264", [$ E upright(" constant on ") J arrow.l.r.double forall t in T \, med G_t = G_b . $]) <eq-264>

In higher dimensions a common entropy can allow several spectra. For a finite test using entropy alone we next bound the size of the set of time tuples that could give a false conclusion.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/WindowCertificate.lean#L19")[local\_test] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/WindowCertificate.lean#L43")[small\_readings] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MomentTests.lean#L47")[matches\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TestPrefix.lean#L72")[prefix\_bound]]

#pagebreak()

#head("29")[Analytic zeros isolated at fixed parameters] <sec-29>

Let $P \, V$ be finite-dimensional real normed spaces. Write $p in P$ for parameters and $y in V$ for the remaining variables. A real-valued function $f$ need only be analytic at the points of a set $Z subset.eq P times V$.

#claim[#strong[Theorem 54. Dimension of isolated zeros.] Suppose for each $\( p \, y \) in Z$ that $y$ is an isolated zero of $f \( p \, dot.op \)$. The Hausdorff dimension of $Z$ is bounded by the parameter dimension.]

#numbered("265", [$ dim_(upright(H)) Z lt.eq dim_(bb(R)) P . $]) <eq-265>

If $V$ has dimension zero the claim is immediate. Otherwise fix $0 eq.not u in V$ and let $v = \( 0 \, u \)$. The analytic restriction along $x + t v$ cannot have all Taylor coefficients zero at zero, by isolation. Taking the order preceding the first nonzero derivative gives a countable cover

#numbered("266", [$ Z = union.big_(k gt.eq 0) { x in Z : D_v^k f \( x \) = 0 \, med D_v^(k + 1) f \( x \) eq.not 0 } . $]) <eq-266>

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSampling.lean#L36")[Paper.T54] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/IsolatedDimension.lean#L57")[dimension] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/IsolatedDimension.lean#L26")[isolated\_bound] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DirectionalZeros.lean#L50")[Incidence.regular]]

#pagebreak()

#head("29.1")[Reducing dimension while preserving parameters] <sec-29-1>

On the $k$th set in (266) put $g = D_v^k f$. Choose a real linear functional $b$ with $b \( u \) = 1$ and set $K = ker b$. Near any point of this set use the change of coordinates

#numbered("267", [$ Phi \( p \, y \) = \( p \, y \) + \( g \( p \, y \) - b \( y \) \) v . $]) <eq-267>

The new $b$ coordinate equals $g$. If $D Phi$ kills a vector $w$, then $w$ is a multiple of $v$. But $D Phi \( v \) = D_v g dot.op v eq.not 0$, so the derivative is invertible. Restrict the local analytic inverse to $P times K$ and call it $chi$.

Locally the set lies in the image of $chi$. The parameters are unchanged and $chi$ is locally injective, so the pulled-back zeros of $f compose chi$ are still isolated at fixed parameters. Induction bounds the pulled-back dimension by $dim P$. Analytic maps are locally Lipschitz, so mapping back cannot increase Hausdorff dimension.

The local bounds give the same bound on each set. Their countable union proves Theorem 54.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RegularGraph.lean#L35")[change\_deriv] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RegularGraph.lean#L54")[change\_inverse] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FiberChart.lean#L38")[pullback] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DimensionDrop.lean#L18")[reduction] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/IsolatedDimension.lean#L18")[analytic\_image]]

#pagebreak()

#head("29.2")[Analytic reading equations including zeros] <sec-29-2>

To use Theorem 54 for entropy we need analytic equations even at deficient rank. Adjoin real variables $x_i \, w_i$ to a matrix $Y$ and a reading $c$. Combine the following equations by sums of squares of real residuals, separating real and imaginary parts of complex equations.

#numbered("268", [$ Y^(*) = Y \, quad "Re" "Tr" Y = 1 \, quad sum_i x_i^k = "Re" "Tr" \( Y^k \) quad \( 0 lt.eq k lt.eq 2 d \) \, $]) <eq-268>

#numbered("269", [$ \( x_i^2 + w_i^2 \) \( x_i - e^(w_i) \) = 0 \, #h(1.4em) sum_i x_i w_i = c ln 2 - ln d . $]) <eq-269>

The second line forces each pair to be $\( 0 \, 0 \)$ or $\( x \, ln x \)$ with $x > 0$. The first line fixes the multiset of eigenvalues. Indeed on the union of the real spectrum and the $x_i$, interpolation of degree at most $2 d - 1$ can extract each multiplicity. Thus solvability is equivalent to $R \( Y \, c \)$.

For fixed $Y \, c$ only finitely many permutations of the auxiliary data are possible. Every equation is real analytic, with no logarithm evaluated at zero.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FinitePowers.lean#L42")[finite\_powers] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LogEquation.lean#L32")[log\_zero] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ReadingEquation.lean#L59")[sound] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ReadingEquation.lean#L76")[complete] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AnalyticResidual.lean#L51")[analytic\_residual]]

#pagebreak()

#head("29.3")[Time tuples excluding all nonrigid solutions] <sec-29-3>

Let $cal(B)_(d \, m)$ consist of time tuples for which some nonrigid global solution has the same valid reading at all $m$ times. Both generator and reading may depend on the tuple. First take parameters

#numbered("270", [$ p = \( L \, X \, c \) \, #h(1.4em) Y_p \( t \) = e^(t L) X . $]) <eq-270>

Introduce $\( t_j \, x_j \, w_j \)$ per sample and take $Y = Y_p \( t_j \)$ in (268) and (269). Retain the zeros corresponding to nonrigid solutions. For fixed parameters the sample times are isolated by Theorem 41. Finitely many choices for the auxiliary data then isolate the entire tuple.

Apply Theorem 54 and project onto the $t_j$. The projection is Lipschitz. The real matrix dimension is $2 d^2$, giving

#numbered("271", [$ dim_(upright(H)) cal(B)_(d \, m) lt.eq \( 2 d^2 \)^2 + 2 d^2 + 1 . $]) <eq-271>

When $m$ exceeds the right side, the exceptional set is Lebesgue null with dense complement. Each time can therefore lie in a prescribed nonempty open set. We next reduce this upper bound.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/IsolatedSamples.lean#L40")[isolated\_fit] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/IsolatedSamples.lean#L71")[isolated\_incidence] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ExceptionalTimes.lean#L41")[projection] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ExceptionalTimes.lean#L84")[exceptional\_dimension] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GenericEntropy.lean#L31")[generic]]

#pagebreak()

#head("30")[Explicit sufficient counts for entropy alone] <sec-30>

Call a time tuple effective if for every interval $J$ containing its entries and every path continuous on $J$ solving (203) in its interior, a common valid reading at the samples forces its unique global extension to be valid, isospectral and to keep that reading. No validity between samples is assumed.

#claim[#strong[Theorem 55. Unknown generator.] Let $d gt.eq 1$. Under the following bound almost every $m$-tuple is effective simultaneously for all real-linear generators. Its entries can be chosen in any $m$ prescribed nonempty open intervals.]

#numbered("272", [$ m > max { 4 d^2 \, med d^4 + 1 - d^2 } . $]) <eq-272>

For example, take $17$ at $d = 2$ and $74$ at $d = 3$. These are sufficient counts. First identify the paths that stay Hermitian of trace one on the line. Then eliminate redundant parameters due to unitary conjugation on those paths.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSampling.lean#L42")[Paper.T55] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSlice.lean#L16")[Paper.T55\_refined] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSlice.lean#L27")[Paper.T55\_box] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SliceBound.lean#L45")[slice\_bound] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SliceBound.lean#L63")[slice\_generic] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GenericEntropy.lean#L49")[succeeds\_on]]

#pagebreak()

#head("30.1")[Detecting Hermiticity and trace one first] <sec-30-1>

The real matrix dimension is $n = 2 d^2$. For a real linear scalar observation $u$, set $y \( t \) = u \( A \( t \) \)$. By Cayley--Hamilton there are real coefficients depending on $L$ such that

#numbered("273", [$ y^(\( n \)) = sum_(j = 0)^(n - 1) alpha_j y^(\( j \)) \, #h(1.4em) y^(\( j \)) \( t \) = u \( L^j A \( t \) \) . $]) <eq-273>

Take the $n$ coefficients and $n$ initial derivative values including order zero as independent parameters. The companion exponential is analytic jointly in time and all $2 n$ parameters. For fixed $r in { 0 \, 1 }$, unless $y$ is identically $r$, every solution of $y = r$ is isolated. Theorem 54 gives

#numbered("274", [$ dim_(upright(H)) { \( t_j \) : exists y equiv.not r \, med forall j \, med y \( t_j \) = r } lt.eq 4 d^2 . $]) <eq-274>

Use $r = 0$ for each real coordinate of $A - A^(*)$ and $r = 1$ for the real trace. Outside these two exceptional sets, validity of all samples forces the corresponding identities on the line.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ScalarRecurrence.lean#L17")[Incidence.recurrence] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ScalarRecurrence.lean#L49")[intertwine] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ScalarResponse.lean#L72")[scalar\_representation] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ScalarExceptions.lean#L60")[scalar\_bound] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AffineDetection.lean#L51")[affine\_of\_samples]]

#pagebreak()

#head("30.2")[Reduction to the trace-one Hermitian affine space] <sec-30-2>

Write $cal(H)$ for the Hermitian space, $cal(H)_0$ for its traceless part and $Omega = I \/ d$. For an everywhere Hermitian solution of trace one, $A' \( t \)$ lies in $cal(H)_0$. Take the Hermitian part and subtract its trace times $Omega$ to define the projection $Pi_0$.

#numbered("275", [$ g = Pi_0 L \|_(cal(H)) \, #h(1.4em) X = A \( 0 \) - Omega \, #h(1.4em) A' = g \( A \) . $]) <eq-275>

Thus $\( g \, X \, c \)$ describes every remaining exception. The map $g : cal(H) arrow.r cal(H)_0$ can be arbitrary and is extended to all matrices by first taking the Hermitian part. The parameter dimension is

#numbered("276", [$ d^2 \( d^2 - 1 \) + \( d^2 - 1 \) + 1 = d^4 . $]) <eq-276>

Analytic substitution of model parameters preserves joint analyticity. Fixing the new parameters still determines one path and preserves isolation of the samples. Theorem 54 and (274) give the preliminary bound $max \( 4 d^2 \, d^4 \)$, equal to $d^4$ for $d gt.eq 2$.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TraceSpace.lean#L65")[tangent\_velocity] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ReducedModel.lean#L26")[reduced\_solution] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ReducedModel.lean#L48")[reduced\_dimension] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AnalyticSubfamily.lean#L39")[restricted\_bound]]

#pagebreak()

#head("30.3")[Counting parameters removed by unitary conjugation] <sec-30-3>

Use unitary conjugation to diagonalize $A \( 0 \)$, transforming the generator as well. Then conjugate by a diagonal unitary. Fix phase $a$ and choose the others column by column to make row $a$ of $g \( I \)$ real. Zero entries allow any phase. The initial value stays diagonal. All readings and nonrigidity are preserved.

Let $"off"$ discard the diagonal. The transformed parameters belong to the kernel of

#numbered("277", [$ Gamma \( g \, X \, c \) = Pi_0 \( "off" X + "diag"_j "Im" g \( I \)_(a j) \) . $]) <eq-277>

This map is onto $cal(H)_0$. Given $Y in cal(H)_0$, take $X = Y$ and set

#numbered("278", [$ S_(i j) = i_(bb(C)) \( Y_(j j) - Y_(i i) \) \, #h(1.4em) g \( Z \) = frac("Tr" Z, d) S quad \( Z in cal(H) \) . $]) <eq-278>

Before projection we obtain $Y - Y_(a a) I$, giving $Y$ after projection. The kernel has dimension $d^4 - \( d^2 - 1 \)$. Apply the substitution argument of §30.2 to the kernel and combine with (274) to prove Theorem 55. No free group action is assumed.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/UnitaryCoordinates.lean#L47")[rotate\_valid] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RowPhases.lean#L36")[set\_row] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SliceCodimension.lean#L53")[gauge\_onto] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SliceCodimension.lean#L72")[slice\_dimension] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SliceWitness.lean#L27")[in\_slice] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SliceBound.lean#L45")[slice\_bound]]

#pagebreak()

#head("30.4")[The bound when the generator is given first] <sec-30-4>

#claim[#strong[Theorem 56. Known generator.] For each fixed $L$, if $m > d^2$, almost every $m$-tuple detects rigidity from common valid entropy readings for all solutions of this $L$.]

The first exception is a path failing to be Hermitian of trace one somewhere. Choose one valid sample time $s$ and use its state as the initial condition. The parameters are $X in cal(H)_0$ and $s in bb(R)$.

#numbered("279", [$ Y \( t \) = e^(\( t - s \) L) \( Omega + X \) . $]) <eq-279>

Combine Hermiticity and trace-one residuals by sums of squares. The analytic function is nonzero somewhere and each sample is an isolated zero. Theorem 54 gives a bound of $d^2$.

The second exception stays Hermitian of trace one. Place the initial value at zero and use $X$ and the common reading $c$ as parameters instead. Section 29.3 gives $d^2$ again. The union retains that bound.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSampling.lean#L53")[Paper.T56] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AnalyticFamily.lean#L34")[family\_bound] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FixedGenerator.lean#L59")[affine\_from\_anchor] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/KnownBound.lean#L41")[fixed\_dimension] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/KnownBound.lean#L49")[fixed\_generic]]

#pagebreak()

#head("31")[A lower bound even for a known generator] <sec-31>

#claim[#strong[Theorem 57. A generator defeating every schedule.] For each $d gt.eq 2$ one fixed generator has the following property. For every $1 lt.eq m lt.eq d \( d - 1 \)$ and every tuple of $m$ times, some nonrigid solution has a common valid reading there. The solution can be positive definite everywhere.]

#claim[#strong[Theorem 58. Adding velocities.] If $1 lt.eq m$ and $2 m lt.eq d \( d - 1 \)$, then for every tuple the matrices and velocities of a rigid reference can also be matched as in Theorem 52 within dimension $d$.]

#sub[Choosing the frequencies]

Number the indices $0 \, dots.h \, d - 1$ and set

#numbered("280", [$ omega_j = j sqrt(2) + j^2 \, #h(1.4em) nu_(i j) = omega_i - omega_j . $]) <eq-280>

Equality of two off-diagonal gaps forces equality of the index differences and of the differences of squares by irrationality of $sqrt(2)$. Dividing by the nonzero difference gives equality of the sums, hence of the ordered pairs.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperBounds.lean#L16")[Paper.T57] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperBounds.lean#L22")[Paper.T58] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SamplingLowerBound.lean#L57")[lower] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SamplingLowerBound.lean#L36")[all\_fail] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SamplingLowerBound.lean#L45")[joint\_fail]]

#pagebreak()

#head("31.1")[Retaining a nonzero real signal] <sec-31-1>

Conjugate a Hermitian matrix $X$ by diagonal unitaries. Write $D$ for the real-linear velocity operator and $phi.alt \( Y \) = "Re" sum_(i \, j) Y_(i j)$. Put

#numbered("281", [$ \( R_t X \)_(i j) = e^(upright(i) t nu_(i j)) X_(i j) \, #h(1.4em) \( D Y \)_(i j) = upright(i) nu_(i j) Y_(i j) . $]) <eq-281>

#numbered("282", [$ z \( t \) = phi.alt \( R_t X \) + w \, #h(1.4em) z' \( t \) = phi.alt \( D R_t X \) . $]) <eq-282>

The unknown pair $\( X \, w \)$ has $d^2 + 1$ real degrees of freedom. Set the diagonal of $X$ to zero and impose zero values of $z$ at $m$ times and of its derivative at $k$ times. These are $d + m + k$ homogeneous real linear constraints. A nonzero solution exists whenever this count is at most $d^2$.

If $z$ vanished identically, independence of distinct complex characters of the real additive group would force every off-diagonal coefficient to vanish by (280). This gives $X = 0$ and then $w = 0$, a contradiction.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/WaveCoefficients.lean#L53")[Lower.coefficient] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DiagonalFlow.lean#L54")[spin\_follows] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/OffDiagonalSignal.lean#L33")[amplitude\_zero] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Undersampling.lean#L45")[invisible]]

#pagebreak()

#head("31.2")[Constructing the common generator] <sec-31-2>

Fix two different indices. Let $B$ be diagonal with entries $1 \, - 1$ at those indices and zero elsewhere. For the data just chosen take $C$ sufficiently large and write $sigma = \( C d \)^(- 1)$. Set

#numbered("283", [$ Y \( t \) = sigma \( C I + R_t X \) \, #h(1.4em) A \( t \) = Y \( t \) + sigma z \( t \) B . $]) <eq-283>

Take $r I + X succ.curly.eq 0$ and use unitary invariance of positivity. The signal is bounded, so $C > r + sup_t \| z \( t \) \|$ guarantees positive definiteness. The zero diagonal and $"Tr" B = 0$ give normalization. Since $D I = D B = 0$ we have

#numbered("284", [$ A' = L \( A \) \, #h(1.4em) L \( W \) = D W + phi.alt \( D W \) B . $]) <eq-284>

At $z = 0$ we have $A = Y$, and imposing $z' = 0$ matches velocities too. The reference $Y$ is isospectral and $"Tr" \( Y B \) = 0$ gives

#numbered("285", [$ "Tr" \( A^2 \) - "Tr" \( Y^2 \) = 2 sigma^2 z^2 . $]) <eq-285>

The signal vanishes at the samples and is nonzero elsewhere. Taking $k = 0$ or $k = m$ proves Theorems 57 and 58 respectively.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SignalOrbit.lean#L48")[orbit\_ode] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SignalStates.lean#L54")[reference\_rigid] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SignalStates.lean#L31")[safe] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SignalPurity.lean#L21")[excess] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SignalPurity.lean#L35")[not\_rigid]]

#pagebreak()

#head("31.3")[Preliminary bounds for a given generator] <sec-31-3>

Call a positive integer $m$ adequate if for each known generator and any $m$ prescribed nonempty open sets one can choose a time in each so that common valid readings force rigidity for that generator. Let $m_d$ be the least such integer.

#claim[#strong[Theorem 59. Bounds on the minimum.] For $d gt.eq 2$ this least integer exists and satisfies the bounds below.]

#numbered("286", [$ d \( d - 1 \) + 1 lt.eq m_d lt.eq d^2 + 1 . $]) <eq-286>

Theorem 57 gives the lower bound directly. Density of effective tuples in Theorem 56 gives the upper bound. Well-ordering gives the minimum. In §35 an open set of counterexamples proves that this minimum equals the upper endpoint.

#sub[Example in dimension three]

One generator can defeat all six-time schedules. Theorem 68 gives a whole open box of failures even at nine times. Ten times can always be selected successfully. For selection before learning the generator, Theorem 55 gives a sufficient count of seventy-four.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperBounds.lean#L34")[Paper.T59] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ScheduleBounds.lean#L44")[adequate] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ScheduleBounds.lean#L49")[Incidence.necessary] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ScheduleBounds.lean#L57")[bracket] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCritical.lean#L31")[Paper.T69]]

#pagebreak()

#head("31.4")[Determination without finite accumulation] <sec-31-4>

#claim[#strong[Theorem 60. Unbounded sampling.] Prescribe a nonempty open set $U_j$ for each natural number $j$. Times $t_j in U_j$ exist such that common valid entropy readings there force rigidity in every finite dimension for every fixed generator. In particular an unbounded determining set with no real cluster point exists.]

Use a pairing of natural numbers to allocate indices to dimensions $d = 1 \, 2 \, dots.h$. Reserve the following number of distinct indices for dimension $d$.

#numbered("287", [$ N_d = 1 + max \( 4 d^2 \, d^4 \) . $]) <eq-287>

Choose each block using §30.2 and density. Any finite index set can be relabelled to fit a block, so that block alone suffices. With $U_j = \( j \, oo \)$ every bounded interval contains only finitely many selected times.

Conversely $2 pi bb(Z)$ has no real cluster point either, yet has only one phase and admits the example of §27.1. Beyond bounded intervals neither infinitude nor the presence of a real cluster point fully characterizes determination.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperBounds.lean#L39")[Paper.T60] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SparseSchedule.lean#L27")[select\_in] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SparseSchedule.lean#L55")[escape] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SparseSchedule.lean#L70")[sparse] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ChangeBasis.lean#L87")[bad\_transfer] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FiniteSchedule.lean#L32")[phases\_counter]]

#pagebreak()

#head("32")[An exact criterion with reading errors] <sec-32>

Let $S subset.eq J$. Assume validity at the samples but allow the deficit to differ from the same $c$ by at most $epsilon \( t \) gt.eq 0$ bits. Write

#numbered("288", [$ R_epsilon \( t \) arrow.l.r.double A \( t \) in cal(D)_d \, quad \| E \( A \( t \) \) - c \| lt.eq epsilon \( t \) . $]) <eq-288>

Define $cal(C) \( S \, epsilon \, a \)$ by requiring that for every $n in bb(N)$ and every $rho > 0$ there is $t in S$ such that

#numbered("289", [$ 0 < \| t - a \| < rho \, #h(1.4em) epsilon \( t \) lt.eq \| t - a \|^n . $]) <eq-289>

#claim[#strong[Theorem 61. Contact to arbitrary order.] For an interval solution, assume (288) on $S$ and the condition above at some $a$. The unique global solution extending it is everywhere valid and isospectral with reading exactly $c$.]

Equivalently take one sequence $t_n in S$ satisfying (289) with $rho = 1 \/ \( n + 1 \)$. Conversely for any prescribed order and radius choose a sufficiently large index. At distance below one, increasing the exponent decreases the bound.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperTolerance.lean#L16")[Paper.T61] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperTolerance.lean#L21")[Paper.T61\_sequence] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ToleranceSequence.lean#L21")[sequence\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ExactContact.lean#L51")[exact\_window]]

#pagebreak()

#head("32.1")[Even approximation to the logarithm is impossible] <sec-32-1>

Let $F \, G$ be analytic at $a$. Suppose that for every $n$ there are points in arbitrarily small punctured neighborhoods satisfying

#numbered("290", [$ lr(|F \( t \) - G \( t \) ln \| t - a \||) lt.eq \| t - a \|^n . $]) <eq-290>

Then both germs vanish. Indeed, factoring the leading term of a nonzero analytic germ $G$ gives $\| G \( t \) \| > \| t - a \|^q$ in a sufficiently small punctured neighborhood, with $q$ one above its order. Take $n = q + 1$ to obtain

#numbered("291", [$ lr(|frac(F \( t \), G \( t \)) - ln \| t - a \||) lt.eq \| t - a \| . $]) <eq-291>

Along these points the meromorphic quotient times $t - a$ tends to zero, excluding any pole. Yet the quotient tends to minus infinity, a contradiction. Thus $G$ vanishes as a germ. The same power lower bound rules out nonzero $F$.

Apply this to $F = C - U \, G = V$ of §22.1. Conversion of the error multiplies it by $ln 2 < 1$. The logarithmic sum is now exact throughout a punctured neighborhood. Valid samples there give exact readings, so the accumulation form of Theorem 39 applies.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/NearLog.lean#L19")[minimum\_power] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/NearLog.lean#L32")[no\_near\_log] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FlatLog.lean#L19")[flat\_log] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FlatSamples.lean#L37")[flat\_sum] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ExactContact.lean#L19")[exact\_hits]]

#pagebreak()

#head("32.2")[Necessity for bounded sampling] <sec-32-2>

#claim[#strong[Theorem 62. Exact tolerance criterion.] Let $J$ be nondegenerate and $S subset.eq J$ bounded, with nonnegative errors on $S$. Condition (288) forces validity and isospectrality on $J$ for solutions of all finite-dimensional fixed equations exactly when there exists $a$ satisfying all quantifiers of (289).]

The criterion is unchanged for paths of locally finite translation rank. It also holds if we require only constant entropy on $J$ for globally positive definite solutions. Sufficiency follows from Theorem 61 and §25. For necessity suppose no $a$ satisfies the condition.

#sub[From pointwise failure to a finite cover]

For each $a$ there is a neighborhood and an exponent $k$ such that every sample in it distinct from $a$ satisfies $epsilon \( t \) > \| t - a \|^k$. Compactness of $overline(S)$ gives a finite subcover. Add $0$ to the centers $T$ to ensure nonemptiness. Let $N$ be the sum of the selected exponents. Each sample then satisfies

#numbered("292", [$ exists a in T \, quad t = a med or med exists k lt.eq N \, med \| t - a \|^k lt.eq epsilon \( t \) . $]) <eq-292>

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperTolerance.lean#L24")[Paper.T62] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ToleranceCriterion.lean#L67")[criterion\_on] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ToleranceCriterion.lean#L49")[Tolerance.sufficient] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ToleranceCriterion.lean#L57")[Tolerance.necessary] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ToleranceCover.lean#L26")[power\_cover]]

#pagebreak()

#head("32.3")[A nonconstant amplitude within tolerance] <sec-32-3>

Use the finitely many centers from (292) to form a polynomial. With $u \( t \) = e^(i t)$ put

#numbered("293", [$ q \( Z \) = product_(a in T) frac(Z - u \( a \), 2) \, #h(1.4em) p = q^(N + 1) . $]) <eq-293>

Each factor has modulus at most one and a chord is no longer than its arc. Thus for every $a in T$,

#numbered("294", [$ \| q \( u \( t \) \) \| lt.eq min \( 1 \, \| t - a \| \) . $]) <eq-294>

The polynomial $p$ vanishes at the centers. For other samples take $a \, k$ from (292). First reduce the exponent and then compare with the distance to obtain

#numbered("295", [$ \| p \( u \( t \) \) \| lt.eq \| q \( u \( t \) \) \|^k lt.eq \| t - a \|^k lt.eq epsilon \( t \) . $]) <eq-295>

Finitely many phases cannot cover the circle, so a nonzero value also occurs. Normalization as in (252) gives a linear observation $h \( t \)$ of finitely many harmonics. We have $\| h \| lt.eq 1$ on the line and $\| h \| lt.eq epsilon$ on $S$, with both zero and nonzero values attained.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ChordMinorant.lean#L38")[chord\_time] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ChordMinorant.lean#L48")[chord\_factor] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SmallClock.lean#L18")[minorant] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SmallClock.lean#L37")[small\_clock]]

#pagebreak()

#head("32.4")[From amplitude control to entropy control] <sec-32-4>

Take $z = \( s \, 1 \, dots.h \, 1 \)$ in (253) and denote the matrix by $P \( s \)$. It is analytic in $s$ and a positive definite state for $\| s \| lt.eq 1$. By §19 the analytic labels are strictly positive near zero, so $D \( s \) = E \( P \( s \) \)$ is analytic at zero.

Thus for some $K \, r > 0$ we have $\| D \( s \) - D \( 0 \) \| lt.eq K \| s \|$ for $\| s \| < r$. Choose $0 < delta lt.eq 1$ with $delta < r$ and $K delta lt.eq 1$.

#numbered("296", [$ \| D \( delta y \) - D \( 0 \) \| lt.eq y #h(1.4em) \( 0 lt.eq y lt.eq 1 \) . $]) <eq-296>

Use the equation of §27.2 with extra coordinate $delta h \( t \)$. Removing coordinate phases gives unitary similarity to $P \( delta \| h \( t \) \| \)$. Hence (288) holds at every sample with $c = D \( 0 \)$. But (256) shows a change of purity. This globally positive definite solution fails constant entropy on every nondegenerate interval, proving Theorem 62.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PositiveReading.lean#L19")[proxy] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PositiveReading.lean#L45")[attenuate] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AmplitudeLine.lean#L43")[gain\_control] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ToleranceWitness.lean#L21")[phase\_control] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ToleranceWitness.lean#L33")[attenuated\_orbit] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ToleranceWitness.lean#L54")[Tolerance.counter]]

#pagebreak()

#head("33")[Allowing errors in the measured matrix] <sec-33>

Measure matrix error by the Hilbert--Schmidt norm, with $parallel Z parallel_2^2 = sum_(i \, j) \| Z_(i j) \|^2$. The following bound includes rank-deficient states.

#claim[#strong[Theorem 63. Continuity bound for the deficit.] If $X \, Y in cal(D)_d$ and $parallel X - Y parallel_2 lt.eq delta$ with $delta gt.eq 0$, then the following bound holds.]

#numbered("297", [$ \| E \( X \) - E \( Y \) \| lt.eq C_d sqrt(delta) \, #h(1.4em) C_d = frac(3 d^(3 \/ 4), ln 2) . $]) <eq-297>

#sub[A scalar estimate near zero]

Put $phi.alt \( x \) = x ln x$ with $phi.alt \( 0 \) = 0$. Let $0 lt.eq y lt.eq x lt.eq 1$ and $q = x - y > 0$. Write the difference as $q ln x + y \( ln x - ln y \)$, taking the second term as zero at $y = 0$. By $ln z lt.eq z - 1$ that term lies between zero and $q$.

The first term has modulus at most $- q ln q$. Applying the same logarithm inequality to $1 \/ sqrt(q)$ gives $- q ln q lt.eq 2 sqrt(q)$. Symmetry and the equality case give

#numbered("298", [$ \| phi.alt \( x \) - phi.alt \( y \) \| lt.eq 3 sqrt(\| x - y \|) quad \( 0 lt.eq x \, y lt.eq 1 \) . $]) <eq-298>

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperTolerance.lean#L31")[Paper.T63] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/EntropyModulus.lean#L54")[scalar] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/StateModulus.lean#L23")[comparison] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SpectralDistance.lean#L42")[distance\_formula] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/OverlapAverage.lean#L36")[square\_root\_average]]

#pagebreak()

#head("33.1")[Comparing spectra by overlaps of eigenbases] <sec-33-1>

Take unitary eigenbasis matrices $U \, V$ of $X \, Y$ with eigenvalues $x_i \, y_j$. Let $w_(i j) = \| \( U^(*) V \)_(i j) \|^2$. Unitarity gives row and column sums one. Multiply the difference on the left by $U^(*)$ and on the right by $V$ to obtain

#numbered("299", [$ parallel X - Y parallel_2^2 = sum_(i \, j) w_(i j) \( x_i - y_j \)^2 . $]) <eq-299>

Write $Delta_(i j) = \| x_i - y_j \|$. Total weight is $d$. Two applications of Cauchy--Schwarz give

#numbered("300", [$ sum_(i j) w_(i j) Delta_(i j) lt.eq sqrt(d) thin delta \, #h(1.4em) sum_(i j) w_(i j) sqrt(Delta_(i j)) lt.eq d^(3 \/ 4) sqrt(delta) . $]) <eq-300>

For states $x_i \, y_j in \[ 0 \, 1 \]$. Use the row and column sums to rewrite the difference of the two spectral sums. Apply (298) and the last bounds and divide by $ln 2$ to get (297).

#sub[The remaining positivity issue]

A measured state may be close to a solution whose validity has yet to be proved. Applying Theorem 63 to the two matrices requires a further step.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MatrixDistance.lean#L44")[weight\_row] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MatrixDistance.lean#L52")[weight\_column] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SpectralDistance.lean#L42")[distance\_formula] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/OverlapAverage.lean#L28")[Nearby.discrepancy] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/StateModulus.lean#L23")[comparison]]

#pagebreak()

#head("33.2")[When validity of the true samples is unknown] <sec-33-2>

At each $t in S$ require only one state $Y_t$ satisfying both error bounds. Let $eta \, epsilon$ be nonnegative on $S$ and write $tau = max \( eta \, epsilon \)$ pointwise.

#numbered("301", [$ parallel A \( t \) - Y_t parallel_2 lt.eq eta \( t \) \, #h(1.4em) \| E \( Y_t \) - c \| lt.eq epsilon \( t \) . $]) <eq-301>

#claim[#strong[Theorem 64. Observations by nearby states.] Suppose $S subset.eq J$ and $cal(C) \( S \, tau \, a \)$ holds. Given (301) on $S$, the unique global extension of an interval solution is valid, isospectral and has reading $c$ everywhere. The same conclusion holds for outputs of locally finite translation rank.]

Take the global analytic extension $B$. If a real linear functional $b$ equals $w$ on states, the modulus of $b \( B \( t \) \) - w$ at samples is at most a constant times $tau \( t \)$. By (289) and the power lower bound for nonzero analytic germs, this function vanishes as a germ at $a$ and hence everywhere.

Apply this to the real trace and real coordinates of $B - B^(*)$ to get Hermiticity and trace one on the line.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperTolerance.lean#L36")[Paper.T64] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperTolerance.lean#L44")[Paper.T64\_hidden] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperTolerance.lean#L50")[Paper.T64\_profile] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ApproximateStates.lean#L37")[linear\_value] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ApproximateStates.lean#L57")[Nearby.affine] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/NearbyReadings.lean#L17")[realized]]

#pagebreak()

#head("33.3")[Excluding negative branches using the error bound] <sec-33-3>

Choose analytic eigenvalue labels $u_i$ for $B$ near $a$. If $u_i \( t \) < 0$ at a sample, write $y_j$ for the eigenvalues of $Y_t$. From (299) and $sum_j w_(i j) = 1$ we get

#numbered("302", [$ \| u_i \( t \) \|^2 lt.eq sum_j w_(i j) \( u_i \( t \) - y_j \)^2 lt.eq tau \( t \)^2 . $]) <eq-302>

Finitely many nonzero germs admit a common power lower bound. In a smaller punctured neighborhood every nonzero branch value has modulus strictly above $\| t - a \|^k$ for some common $k$. Samples with $tau \( t \) lt.eq \| t - a \|^k$ are therefore valid. Restricting to valid samples preserves (289) by increasing the requested order to at least $k$.

We can now apply Theorem 63 to obtain

#numbered("303", [$ \| E \( B \( t \) \) - c \| lt.eq C_d sqrt(tau \( t \)) + tau \( t \) . $]) <eq-303>

The right side still satisfies (289), using order $2 n + 2$. Theorem 61 and its output version apply. For an analytic reading profile the same steps and Theorem 40 still recover validity, exact readings and constant rank.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/NegativeCost.lean#L16")[negative] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/NegativeCost.lean#L39")[power\_gap] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SmallBudgets.lean#L31")[Nearby.shrink] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/NearbyReadings.lean#L35")[Nearby.transfer] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/NearbyReadings.lean#L42")[near\_hits]]

#pagebreak()

#head("34")[Both errors must be controlled at common samples] <sec-34>

Throughout this section let $J$ be nondegenerate and $S subset.eq J$ bounded, with both tolerances nonnegative on $S$. Determination means that (301) forces validity and isospectrality for every finite-dimensional interval solution.

#claim[#strong[Theorem 65. Joint errors.] Determination is equivalent to existence of one point $a$ satisfying $cal(C) \( S \, max \( eta \, epsilon \) \, a \)$. The equivalence persists with locally finite translation rank in place of interval dynamics.]

Sufficiency is Theorem 64. If the condition fails, apply §§32.3--32.4 with $tau$ to obtain a globally positive definite nonrigid solution $A$ and a rigid reference $B$. They differ only in the extra coordinate $delta h \( t \)$. At the samples we have

#numbered("304", [$ parallel A - B parallel_2^2 = 2 sigma^2 \| delta h \|^2 lt.eq tau^2 \, #h(1.4em) \| E \( A \) - c \| lt.eq tau . $]) <eq-304>

If $eta \( t \) gt.eq epsilon \( t \)$ use $Y_t = B \( t \)$, with zero reading error. Otherwise use $Y_t = A \( t \)$, with zero matrix error. Thus (301) holds at every sample while the actual solution is nonrigid.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperNearby.lean#L15")[Paper.T65] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperNearby.lean#L21")[Paper.T65\_pair] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/JointCriterion.lean#L46")[Nearby.sharp] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/JointObstruction.lean#L27")[Nearby.obstruction] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/JointBudget.lean#L29")[choose\_witness]]

#pagebreak()

#head("34.1")[An equivalent real polynomial test] <sec-34-1>

#claim[#strong[Theorem 66. Polynomial test.] Under the hypotheses of this section determination is equivalent to the implication below. Replacing real polynomials by real analytic functions on the line gives another equivalent condition.]

#numbered("305", [$ forall p in bb(R) \[ t \] \, quad \( forall t in S \, med \| p \( t \) \| lt.eq tau \( t \) \) med arrow.r.double med p = 0 . $]) <eq-305>

With a common cluster point as in (289), the lower power bound contradicts a nonzero germ of any analytic function satisfying the error bound. It vanishes nearby and hence everywhere. In particular a real polynomial vanishing as a function is the zero polynomial.

Conversely take $T \, N$ from (292). Choose $R gt.eq 1$ with $\| t - a \| lt.eq R$ for all $t in S \, a in T$. Construct the nonzero real polynomial

#numbered("306", [$ p \( t \) = (product_(a in T) frac(t - a, R))^(N + 1) . $]) <eq-306>

The product has modulus at most one and at most each $\| t - a \|$. Repeating (295) gives $\| p \( t \) \| lt.eq tau \( t \)$, contradicting (305).

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperNearby.lean#L26")[Paper.T66] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PolynomialTolerance.lean#L24")[polynomial\_test] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PolynomialTolerance.lean#L49")[analytic\_test] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MinorantPolynomial.lean#L38")[poly\_bound] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MinorantPolynomial.lean#L24")[poly\_nonzero]]

#pagebreak()

#head("34.2")[Analytic and strictly positive tolerances] <sec-34-2>

#claim[#strong[Theorem 67. Regularity of the tolerances.] If both tolerances are analytic at every point of $overline(S)$, determination is equivalent to having infinitely many samples with both errors zero.]

At a cluster point from Theorem 65 both error germs must vanish, since any nonzero germ has a power lower bound. Hence both vanish on a common neighborhood. Conversely an infinite bounded set has a real cluster point.

#sub[Two boundary cases]

If some $K > 0$, natural number $m$ and real $b$ satisfy

#numbered("307", [$ tau \( t \) gt.eq K \| t - b \|^m #h(1.4em) \( t in S \) \, $]) <eq-307>

then $K \( t - b \)^m$ violates (305). Yet for every infinite bounded set choose a cluster point $a$ and use the following strictly positive function for both errors.

#numbered("308", [$ epsilon \( t \) = cases(delim: "{", exp \( - 1 \/ \| t - a \| \) & t eq.not a \,, 1 & t = a .) $]) <eq-308>

Since $s^n e^(- s) arrow.r 0$ as $s arrow.r + oo$, (289) holds. This example is discontinuous at $a$, consistent with Theorem 67.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperNearby.lean#L34")[Paper.T67] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperNearby.lean#L40")[Paper.T67\_positive] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperNearby.lean#L47")[Paper.T67\_power] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AnalyticTolerance.lean#L40")[analytic\_zeros] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RapidTolerance.lean#L23")[rapid\_small]]

#pagebreak()

#head("35")[Exact counts for a given generator] <sec-35>

We return to §31.3. Fix the dimension $d$ and the real-linear generator $L$. After the times have been chosen, both the initial state and the common level $c$ may vary. A successful tuple must work for every such choice.

#sub[When sampling fails]

Let $cal(B)_L^m$ contain the labelled tuples hit at one common valid level by some nonrigid global solution. The equation is the only condition imposed at every real time.

#numbered("309", [$ cal(B)_L^m = { tau in bb(R)^m : exists A \, c \, med dot(A) = L A \, med not "Rigid" \( A \) \, med forall j thin R \( A \( tau_j \) \, c \) } . $]) <eq-309>

#claim[#strong[Theorem 68. An open set of counterexamples.] Let $d gt.eq 2$ and $a < b$. There is one $L$ such that for every $1 lt.eq m lt.eq d^2$ there are nonempty open sets $U_j subset.eq \( a \, b \)$ with the following property. Each $tau in product_j U_j$ admits a solution of (203) and a level as below.]

#numbered("310", [$ A \( s \) in cal(D)_d \, quad A \( s \) succ 0 quad \( a lt.eq s lt.eq b \) \, #h(1.4em) R \( A \( tau_j \) \, c \) quad \( forall j \) . $]) <eq-310>

#numbered("311", [$ \# { s in \[ a \, b \] : R \( A \( s \) \, r \) } < oo #h(1.4em) \( r in bb(R) \) . $]) <eq-311>

These counterexamples survive full rank and validity throughout the interval. We state the counts before constructing the open set.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCritical.lean#L17")[Paper.T68] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCritical.lean#L31")[Paper.T69] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCritical.lean#L40")[Paper.T70] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/CriticalWindows.lean#L45")[critical\_windows] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/CriticalWindows.lean#L87")[window]]

#pagebreak()

#head("35.1")[Two sampling requirements, one threshold] <sec-35-1>

#claim[#strong[Theorem 69. Exact threshold.] Let $d gt.eq 1$. Write $cal(A)_d \( m \)$ for adequacy in §31.3. The following conditions are equivalent. Nullity is required separately for each $L$.]

#numbered("312", [$ cal(A)_d \( m \) med arrow.l.r.double med \( forall L \, med \| cal(B)_L^m \| = 0 \) med arrow.l.r.double med m > d^2 . $]) <eq-312>

#numbered("313", [$ m_d = d^2 + 1 . $]) <eq-313>

#sub[Validity given throughout the window]

#claim[#strong[Theorem 70. Positive definite window.] Let $d gt.eq 2$ and $a < b$. Restrict to continuous, positive definite, trace-one Hermitian curves on $\[ a \, b \]$ satisfying (203) in the interior. The following guarantee holds if and only if $m > d^2$. For every $L$ and every family of nonempty open sets $U_j subset.eq \( a \, b \)$ there exists a tuple $tau_j in U_j$ such that for every such solution agreement at the selected times forces the same reading throughout the window.]

The order is $forall L #h(0em) forall \( U_j \) #h(0em) exists tau #h(0em) forall A #h(0em) forall c$. Times may depend on $L$ and must work simultaneously for all initial values and levels.

Theorem 39 then gives isospectrality. The same threshold holds for semidefinite states even with a unique global isospectral extension required, as shown in §35.11. In dimension one a valid curve is identically the scalar one.

For $d = 3$ the exact count is ten. Choosing times before learning $L$ is the distinct problem of Theorem 55, for which 74 is a sufficient bound.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperBounds.lean#L34")[Paper.T59] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCritical.lean#L31")[Paper.T69] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCritical.lean#L36")[Paper.T69\_minimum] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCritical.lean#L40")[Paper.T70] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCritical.lean#L44")[Paper.T70\_one]]

#pagebreak()

#head("35.2")[An entropy chart at the mixed state] <sec-35-2>

We prove Theorem 68. Write $Omega = I_d \/ d$ and identify the real space $V$ of traceless Hermitian matrices with the coordinates used in (279). Its dimension is $d^2 - 1$. We need an analytic function $H$ on a neighbourhood of zero in $V$.

#numbered("314", [$ H \( X \) = E \( Omega + X \) = frac("Re" "Tr" \( \( Omega + X \) log \( I_d + d X \) \), ln 2) . $]) <eq-314>

#sub[Analyticity at a repeated eigenvalue]

Regard the full matrix algebra as a real space. The derivative of the exponential at zero is the identity, so it has a real analytic inverse $g$ near the identity matrix. For Hermitian $Z$, the exponentials of $g \( Z \)^(*)$ and $g \( Z \)$ coincide. Shrink the neighbourhood so both lie in the injectivity domain. Then $g \( Z \)$ is Hermitian.

Set $Y = g \( I_d + d X \)$ and denote its eigenvalues by $q_i$. The same unitary diagonalizes $Omega + X$, giving

#numbered("315", [$ p_i = d^(- 1) e^(q_i) > 0 \, #h(1.4em) sum_i p_i = 1 \, #h(1.4em) ln d + sum_i p_i ln p_i = sum_i p_i q_i . $]) <eq-315>

This proves (314). Trace and multiplication preserve analyticity. We never differentiate a sorted eigenvalue list.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/EntropyChart.lean#L21")[SharpSamples.local\_log] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/EntropyChart.lean#L115")[SharpSamples.normalized] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/EntropyChart.lean#L167")[chart] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SamplingWindow.lean#L22")[full\_rank]]

#pagebreak()

#head("35.3")[A plane and a regular radius] <sec-35-3>

Choose distinct indices $a_0 \, b_0$. Using matrix units $e_(i j)$, take the following elements of $V$.

#numbered("316", [$ U = e_(a_0 b_0) + e_(b_0 a_0) \, #h(1.4em) W = i \( e_(a_0 b_0) - e_(b_0 a_0) \) . $]) <eq-316>

A diagonal unitary changes the selected entry by any phase and the opposite entry by the conjugate phase. Put $h \( r \) = H \( r U \)$. Whenever both inputs are in the chart,

#numbered("317", [$ H \( x U + y W \) = h \( r \) \, #h(1.4em) r = \( x^2 + y^2 \)^(1 \/ 2) > 0 . $]) <eq-317>

#sub[Choosing a nonzero derivative]

We have $h \( 0 \) = 0$ and $h \( s \) eq.not 0$ for small $s > 0$, since otherwise uniqueness of the mixed state gives $s U = 0$. The mean value theorem gives arbitrarily small $r > 0$ with $h' \( r \) eq.not 0$. Differentiate along straight lines at points of that circle.

#numbered("318", [$ D H_(x U + y W) \( u U + v W \) = frac(x u + y v, r) thin h' \( r \) . $]) <eq-318>

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/CoherencePlane.lean#L87")[turn] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/CoherencePlane.lean#L118")[phase] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RadialFrame.lean#L39")[radius] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RadialFrame.lean#L73")[SharpSamples.radial] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RadialFrame.lean#L79")[polar]]

#pagebreak()

#head("35.4")[Three phases at the same level] <sec-35-4>

We need repeated hits at one level with distinct responses to changes in the initial value. Take an ellipse with displaced centre in our plane. Put $delta = r \/ 5$ and set

#numbered("319", [$ \( C \, P \, Q \) = delta \( 3 W \, 4 U \, 2 W \) \, quad X_0 \( t \) = C + P cos t + Q sin t . $]) <eq-319>

First require $r$ to be sufficiently small. Replace sine and cosine in (319) by any pair in the compact square $\[ - 1 \, 1 \]^2$. The resulting matrix tends to zero uniformly as $r arrow.r 0$. Hence the entire ellipse and a neighbourhood lie in the chart with positive definite states. Select a regular radius this small as above. Put $c_0 = h \( r \)$.

#numbered("320", [$ H \( C + P \) = H \( C + Q \) = H \( C - P \) = c_0 \, quad k = frac(r h' \( r \), 25) eq.not 0 . $]) <eq-320>

#sub[The three directional derivatives]

For $Y = u P + v Q$, write $g \( X \) = D H_X \( Y \)$. Apply (318) in the order above.

#numbered("321", [$ \( g \( C + P \) \, g \( C + Q \) \, g \( C - P \) \) = k \( 16 u + 6 v \, 10 v \, - 16 u + 6 v \) . $]) <eq-321>

In particular, $X'_0 \( 0 \) = Q$. The reading crosses $c_0$ with speed $6 k eq.not 0$ at zero. This will exclude constant readings for nearby initial values.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SamplingWindow.lean#L56")[full\_frame] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RadialFrame.lean#L134")[scaled\_hit] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SamplingDirections.lean#L102")[cross\_reading]]

#pagebreak()

#head("35.5")[Making the remaining directions visible] <sec-35-5>

Let $n = d^2 - 3$, so $2 + n = dim V$. Write a point of $bb(R)^2 times bb(R)^n$ as $\( u \, v \, z \)$, indexing $z$ from $0$ to $n - 1$. Write $ell = D H_(C + P)$ for the differential at the first sampling phase. By (321), $ell \( P \) = 16 k eq.not 0$.

#sub[Extend the basis and adjust it]

The vectors $P \, Q$ are independent. Choose a complement of their span and identify it linearly with $bb(R)^n$. This gives a linear isomorphism $B$ satisfying

#numbered("322", [$ B \( u \, v \, 0 \) = u P + v Q . $]) <eq-322>

If $ell$ annihilates a complementary direction, the first variation along it vanishes at every return. Add a suitable multiple of $P$ to each complementary vector by defining

#numbered("323", [$ D \( u \, v \, z \) = B \( u \, v \, z \) + frac(sum_j z_j - ell \( B \( 0 \, 0 \, z \) \), ell \( P \)) thin P . $]) <eq-323>

This is a shear in $u$ before applying $B$. Subtracting the same linear term reverses the shear. Thus $D$ is invertible, with

#numbered("324", [$ D \( u \, v \, 0 \) = u P + v Q \, #h(1.4em) ell \( D \( 0 \, 0 \, z \) \) = sum_(j = 0)^(n - 1) z_j . $]) <eq-324>

For $d = 2$ there is exactly one additional direction. Even in this smallest example it must enter the sampling equations.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/VisibleModes.lean#L27")[pair\_inj] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/VisibleModes.lean#L33")[complement] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/VisibleModes.lean#L65")[tilted]]

#pagebreak()

#head("35.6")[One generator for the whole family] <sec-35-6>

Let $R_t$ denote the planar rotation through $t$ counterclockwise. For an initial parameter $w = \( u \, v \, z \)$, define

#numbered("325", [$ lambda_j = frac(ln \( j + 2 \), 2 pi) \, #h(1.4em) M_t w = \( R_t \( u \, v \) \, \( e^(lambda_j t) z_j \)_j \) . $]) <eq-325>

#numbered("326", [$ J w = \( - v \, u \, \( lambda_j z_j \)_j \) \, #h(1.4em) frac(d, d t) M_t w = J M_t w . $]) <eq-326>

Put $A_(*) = Omega + C$. View $D$ as an injection into the real space of all complex matrices and take a real-linear left inverse $G$. The following operator works for every initial value.

#numbered("327", [$ A_w \( t \) = A_(*) + D M_t w \, #h(1.4em) L \( X \) = D J G \( X - \( "Re" "Tr" X \) A_(*) \) . $]) <eq-327>

#sub[Checking the original equation]

The image of $D$ is traceless and Hermitian. Thus $A_w \( t \)$ is Hermitian with trace one. Substitution into (327) cancels $A_(*)$. With $G D = I$ and $w_0 = \( 1 \, 0 \, 0 \)$ we obtain

#numbered("328", [$ L \( A_w \( t \) \) = D J M_t w = dot(A)_w \( t \) \, #h(1.4em) A_(w_0) \( t \) = Omega + X_0 \( t \) . $]) <eq-328>

All parameters give global solutions. The base solution is everywhere positive definite. Perturbations with growing coordinates need positivity only on a prescribed compact interval.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SampleEvolution.lean#L44")[march\_ode] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SampleEvolution.lean#L81")[follow\_analytic] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SampleEvolution.lean#L86")[realize]]

#pagebreak()

#head("35.7")[Separating the modes at full turns] <sec-35-7>

Use $n + 1$ full turns including time zero, and two further phases, giving $n + 3 = d^2$ distinct times. The initial value has $d^2 - 1$ real parameters and the common level supplies one more. At fixed times the system is square.

#numbered("329", [$ tau^(*) = \( 0 \, 2 pi \, dots.h \, 2 pi n \, pi \/ 2 \, pi \) \, quad F_i \( tau \, w \, c \) = H \( C + D M_(tau_i) w \) - c . $]) <eq-329>

At $\( tau^(*) \, w_0 \, c_0 \)$, equation (320) gives $F = 0$. Suppose $\( u \, v \, z \, gamma \)$ lies in the kernel of the differential in $\( w \, c \)$, with $gamma$ the variation in the level. Differentiating each sampling equation gives

#numbered("330", [$ D H_(X_0 \( tau_i^(*) \)) \( D M_(tau_i^(*)) \( u \, v \, z \) \) = gamma . $]) <eq-330>

#sub[Subtract adjacent equations]

At $2 pi q$ the plane returns to its starting position. Combining (321), (324) and (325) gives

#numbered("331", [$ k \( 16 u + 6 v \) + sum_(j = 0)^(n - 1) z_j \( j + 2 \)^q = gamma #h(1.4em) \( 0 lt.eq q lt.eq n \) . $]) <eq-331>

#numbered("332", [$ sum_(j = 0)^(n - 1) \( j + 1 \) z_j \( j + 2 \)^q = 0 #h(1.4em) \( 0 lt.eq q < n \) . $]) <eq-332>

Equation (332) subtracts row $q$ from row $q + 1$. The nodes $2 \, dots.h \, n + 1$ are distinct, so the Vandermonde matrix is invertible. Thus each $\( j + 1 \) z_j = 0$ and $z = 0$.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SamplingDirections.lean#L33")[samples] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SamplingDirections.lean#L52")[row\_return] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SampleEvolution.lean#L150")[SharpSamples.separate] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SamplingInverse.lean#L106")[SharpSamples.direction]]

#pagebreak()

#head("35.8")[Inverting the critical system] <sec-35-8>

The remaining perturbation is planar. Its coordinates at $0 \, pi \/ 2 \, pi$ are $\( u \, v \) \, \( - v \, u \) \, \( - u \, - v \)$, respectively. Inserting these coordinates into the corresponding components of (321) gives

#numbered("333", [$ k \( 16 u + 6 v \) = gamma \, #h(1.4em) 10 k u = gamma \, #h(1.4em) k \( 16 u - 6 v \) = gamma . $]) <eq-333>

Subtracting the last equation from the first gives $12 k v = 0$. The first two then give $6 k u = 0$. Since $k eq.not 0$, we obtain $u = v = gamma = 0$. The kernel is trivial and the dimensions agree, so $D_(\( w \, c \)) F$ is invertible. Counting parameters alone would not prove this.

#sub[Moving all sampling times independently]

Write $y = \( w \, c \)$ and $y_0 = \( w_0 \, c_0 \)$. The map $F$ is real analytic near the base point. To handle times and parameters together, consider

#numbered("334", [$ Psi \( tau \, y \) = \( tau \, F \( tau \, y \) \) \, quad D Psi \( xi \, eta \) = \( xi \, D_tau F thin xi + D_y F thin eta \) . $]) <eq-334>

This triangular derivative is invertible. By the inverse function theorem the image of any neighbourhood $N$ of the base point contains a neighbourhood of $\( tau^(*) \, 0 \)$. Setting the second output to zero gives

#numbered("335", [$ exists epsilon > 0 \, med forall tau in B_epsilon \( tau^(*) \) \, med exists y \, med \( tau \, y \) in N \, quad F \( tau \, y \) = 0 . $]) <eq-335>

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SamplingDirections.lean#L66")[rows\_separate] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SamplingInverse.lean#L124")[SharpSamples.nonsingular] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SamplingInverse.lean#L21")[line\_test] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SamplingInverse.lean#L43")[vary]]

#pagebreak()

#head("35.9")[Preserving positivity on a compact interval] <sec-35-9>

Fix any compact $K subset bb(R)$. There are three requirements on $N$ in (335). First, the finitely many observations at the base point are inside the analytic chart. By continuity we can keep them there, so that $F = 0$ gives a valid common reading.

#sub[From pointwise to uniform control]

Second, the base state is positive definite at each $s in K$. Positivity is open among Hermitian matrices and $\( w \, t \) mapsto A_w \( t \)$ is continuous. Choose product neighbourhoods of $w_0$ and $s$ preserving positivity. Cover $K$ by finitely many time neighbourhoods and intersect the corresponding initial neighbourhoods to obtain

#numbered("336", [$ exists r > 0 \, med forall w in B_r \( w_0 \) \, med forall s in K \, quad A_w \( s \) succ 0 \, quad "Tr" A_w \( s \) = 1 . $]) <eq-336>

#sub[Excluding constant readings]

Third, the nonzero derivative at zero gives a nearby $s_1$ where the base reading differs from that at zero. Both readings remain valid and distinct for nearby initial values. Thus

#numbered("337", [$ exists r' > 0 \, med forall w in B_(r') \( w_0 \) \, quad not "Rigid" \( A_w \) . $]) <eq-337>

Intersect the three neighbourhoods before applying (335). The generator is independent of $K$, while the permitted perturbations of the times can depend on $K$.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SamplingWindow.lean#L127")[usable] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SamplingDirections.lean#L126")[open\_failure] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SamplingWindow.lean#L149")[local\_failure] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SamplingWindow.lean#L165")[bad\_open]]

#pagebreak()

#head("35.10")[Placing the schedule inside the window] <sec-35-10>

Given $a < b$, take $s in \( a \, b \)$. There are only finitely many reference times, so we may fix $rho > 0$ large enough that

#numbered("338", [$ phi.alt \( t \) = rho \( t - s \) \, quad v_i = s + tau_i^(*) \/ rho in \( a \, b \) quad \( forall i \) \, #h(1.4em) K = phi.alt \( \[ a \, b \] \) . $]) <eq-338>

For each tuple $t$ near $v$, apply the preceding result to $\( phi.alt \( t_i \) \)_i$ and this compact set $K$. Pull the resulting solution $A$ back to the original time variable.

#numbered("339", [$ B = A compose phi.alt \, #h(1.4em) dot(B) = \( rho L \) B \, #h(1.4em) B \( t_i \) = A \( phi.alt \( t_i \) \) . $]) <eq-339>

Surjectivity of $phi.alt$ preserves nonrigidity, and $B$ is positive definite throughout $\[ a \, b \]$. Shrinking the neighbourhood gives an open box $product_i U_i subset.eq \( a \, b \)^(d^2)$. The generator $rho L$ has been fixed before the times in the box are chosen.

#sub[Dropping times and restricting the path]

Keep any $m lt.eq d^2$ coordinates and fill the remaining positions with their centre values. Each shorter tuple now has a completion, and its solution satisfies all retained equations. By Theorem 41 each level has finitely many hits in $\[ a \, b \]$ and cannot cover $\( a \, b \)$. Restriction to the interval proves Theorem 68.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SamplingClock.lean#L34")[fit\_times] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SamplingClock.lean#L20")[retime] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/CriticalWindows.lean#L20")[failure\_box] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/CriticalWindows.lean#L87")[window]]

#pagebreak()

#head("35.11")[Minimality and the almost-everywhere test] <sec-35-11>

Let $d gt.eq 2$. The construction of Theorem 68 gives both global nonrigid solutions and their positive definite restrictions. Hence for $1 lt.eq m lt.eq d^2$ this generator satisfies

#numbered("340", [$ ∅ eq.not product_(j = 1)^m U_j subset.eq cal(B)_L^m \, #h(1.4em) \| cal(B)_L^m \| > 0 . $]) <eq-340>

Every choice inside the box fails, defeating both selection requirements. Theorem 70 asks only for the same reading throughout the given window, and even this is ruled out by (311).

#sub[Sufficiency for local solutions]

Conversely, let $m > d^2$. For each given $L$, Theorem 56 gives

#numbered("341", [$ \| cal(B)_L^m \| = 0 \, #h(1.4em) \( product_(j = 1)^m U_j \) \\ cal(B)_L^m eq.not ∅ . $]) <eq-341>

Choose such an effective tuple. Each local solution extends uniquely to the line and agrees at the samples. If the extension were nonrigid, (309) would put the tuple in the bad set. Rigidity gives a constant reading, and one sample fixes its value as $c$. Restricting back to the interval proves sufficiency in Theorem 70.

Both criteria thus hold exactly for $m gt.eq d^2 + 1$, proving Theorem 69 in these dimensions.

#sub[Admissible matrices on the window]

More generally, require $A \( s \) in P$ throughout the window, for any set $P$ containing all positive definite states. The threshold for forcing a unique global isospectral extension is unchanged. Sufficiency used validity only at samples. The counterexamples of Theorem 68 stay in $P$ throughout the window. Taking $P = cal(D)_d$ allows zero eigenvalues.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/CriticalWindows.lean#L125")[sharp\_volume] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCritical.lean#L51")[Paper.T70\_extension] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCritical.lean#L77")[Paper.T70\_states] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/KnownBound.lean#L55")[fixed\_window]]

#pagebreak()

#head("35.12")[Dimension one and the order of choices] <sec-35-12>

If $d = 1$ and validity is required only at samples, a single time $s$ is insufficient. Take the identity operator as generator. The following path gives the unique state at $s$ and has trace $e$ at $s + 1$.

#numbered("342", [$ L = "Id" \, #h(1.4em) A \( t \) = e^(t - s) Omega \, #h(1.4em) dot(A) = A . $]) <eq-342>

The global minimum is therefore $2 = 1^2 + 1$, completing Theorem 69. If the interval is known to be valid, the matrix is identically the scalar one. Any one reading fixes the level on the interval, the one-dimensional supplement to Theorem 70.

#sub[Three different questions]

A particular generator may need fewer samples. For example one suffices when $L = 0$. Theorem 69 gives the smallest guarantee over all generators when selection may depend on the generator.

For one tuple testing all unknown generators, Theorem 55 still gives only a sufficient bound. Theorem 57 defeats every tuple up to $d \( d - 1 \)$ with globally positive definite solutions. Theorem 68 reaches $d^2$ with positivity on the whole specified window and an open set of failing tuples.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SharpSampling.lean#L20")[scalar\_failure] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCritical.lean#L36")[Paper.T69\_minimum] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCritical.lean#L44")[Paper.T70\_one] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCritical.lean#L88")[Paper.T70\_state\_one]]

#pagebreak()

#head("35.13")[Four hits in two dimensions] <sec-35-13>

To illustrate the base path in dimension two, set $delta = 1 \/ 20$. In units of $delta$ the plane coordinates in (319) are $x = 4 cos t$ and $y = 3 + 2 sin t$. The eigenvalues are $1 \/ 2 plus.minus sqrt(x^2 + y^2) \/ 20$.

#fig("figures/ellipse.svg", alt:"Three observations on an equal-entropy circle and a two-level elliptical orbit")

#cap[Figure 9. The ellipse meets the circle of radius five at three points. The entropy deficit is shown at right. The first and last hits come from the same position.]

Since $x^2 + y^2 = 25 + 12 sin t - 12 sin^2 t lt.eq 28$, the state stays positive definite. At $0 \, pi \/ 2 \, pi \, 2 pi$ the eigenvalues are $3 \/ 4 \, 1 \/ 4$. At $3 pi \/ 2$ they are $11 \/ 20 \, 9 \/ 20$ and the reading has changed.

The plot illustrates only the base orbit. Moving all four times independently also requires the extra direction of (325), with growth factor two per turn. The minimum guarantee in Theorem 70 is five.

#sub[Moving the four times separately]

In the supplementary script #link(repo.replace("/tree/","/blob/")+"/verification/critical.py", text(fill:teal)[critical.py]) the times are $\( 1 \, 158 \, 323 \, 636 \)$ in units of $pi \/ 320$. Rescaling $z$ in (325), put $Z = 2^(t \/ \( 2 pi \)) z$, $X = 4 \( u cos t - v sin t \) + Z$ and $Y = 3 + 2 \( u sin t + v cos t \)$. The diagonal entries are $1 \/ 2 plus.minus Z \/ 20$ and the upper right entry is $\( X + i Y \) \/ 20$.

A rational interval test solves the four equations for the initial value and the common squared radius. It places the common value of $X^2 + Y^2 + Z^2$ between 25 and 26. At $3 pi \/ 2$ it is below 2. Both eigenvalues exceed $3 \/ 20$ on $\[ 0 \, 9 pi \/ 4 \]$. Binary entropy decreases strictly with the larger eigenvalue above $1 \/ 2$, so the reading changes. This calculation is separate from the open-set proof in Lean.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SamplingWindow.lean#L56")[full\_frame] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SampleEvolution.lean#L44")[march\_ode] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SamplingDirections.lean#L33")[samples] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCritical.lean#L17")[Paper.T68]]

#pagebreak()

#head("36")[Conservation without a global unitary] <sec-36>

Here the universe means the complete physical system specified by a model. We must decide which data describe the same history, which experiments compare the preparations and how to transfer the reference between slices. A state at one time cannot settle a conservation law.

#sub[Three distinct questions]

In finite dimensions consider a fixed step of a dynamical law. What preparation condition forces it to preserve every state spectrum? Sections 36.1--36.5 give an equivalence. The test uses different preparations. A single history can conserve the quantity under weaker conditions.

In infinite dimensions a uniform density matrix generally does not exist. Sections 37--40 reconstruct the readings from two inputs and two costs and recover the earlier total and components. Given one direction of information comparison, when is equality of a single finite integral enough?

Sections 41--44 address the mechanism. Complete Cauchy data determine observables on solutions. We derive this from supports, constraints and equations of motion and construct a field on an expanding spacetime. Its information is strictly positive and conserved, yet no unitary in the chosen Gaussian representation implements the specified label evolution.

#cap[The conclusions concern models. Section 45 discusses the missing evidence for our universe.]

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L49")[Paper.T71] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L243")[Paper.T78] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L478")[Paper.T88] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L604")[Paper.T94] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperClosure.lean#L26")[Paper.T96]]

#pagebreak()

#head("36.1")[How far back can a preparation be traced?] <sec-36-1>

Let $D$ consist of all density matrices in $M_d \( bb(C) \)$, $d gt.eq 1$. Fix a complex-linear map $F$ subject only to $F \( D \) subset.eq D$. This entails forward validity and consistency on mixtures. We assume no complete positivity, unitality, inverse or Hamiltonian.

#sub[Definition 8. Preparations with predecessors and a common reachable set]

#numbered("343", [$ cal(A) \( F \) : quad exists K subset.eq D \, quad "span"_(bb(C)) K = M_d \, #h(1.4em) K subset.eq overline(F \( K \)) . $]) <eq-343>

#numbered("344", [$ C_F = inter.big_(n gt.eq 0) overline(F^n \( D \)) \, #h(1.4em) cal(C) \( F \) : quad "span"_(bb(C)) C_F = M_d . $]) <eq-344>

Each Hermitian matrix is a real linear combination of rank-one states. Decomposing any matrix into Hermitian and skew-Hermitian parts shows that $D$ spans the complex space. Under $cal(C)$, extract $d^2$ fixed targets from $C_F$. Compactness of each $F^n \( D \)$ makes every limiting target exactly reachable at that depth.

For any $B in D$ and $0 < r lt.eq 1$, the preparations $\( 1 - r \) B + r D$ still span. They include $B$, so subtraction recovers $r D$. Small variations can therefore suffice for spanning. The predecessor condition needs a separate test.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L17")[Paper.D8] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L49")[Paper.T71] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Calibration.lean#L71")[core\_basis] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Calibration.lean#L36")[dilute\_span]]

#pagebreak()

#head("36.2")[Constructing an inverse from arbitrarily deep predecessors] <sec-36-2>

#claim[#strong[Theorem 71. Finite-dimensional equivalences.] Under §36.1 fix any $0 < t < 1$. The following seven conditions are equivalent. Each conservation test quantifies over all input states.]

#numbered("345", [$ cal(A) \( F \) arrow.l.r.double cal(C) \( F \) arrow.l.r.double F \( D \) = D arrow.l.r.double "spec" \( F rho \) = "spec" \( rho \) med med \( rho in D \) . $]) <eq-345>

#numbered("346", [$ cal(C) \( F \) arrow.l.r.double P compose F = P arrow.l.r.double G_t compose F = G_t arrow.l.r.double S compose F = S . $]) <eq-346>

Start with $cal(A)$. Compactness makes $F \( overline(K) \)$ closed, giving $overline(K) subset.eq F \( overline(K) \)$. Iteration gives $K subset.eq C_F$. Surjectivity allows $K = D$. It remains to derive surjectivity from $cal(C)$.

Evaluate operators on a fixed target basis $p_j$. The evaluation map has a continuous linear left inverse and the tuples for $F^n$ lie in the compact set $D^(d^2)$. Extract $F^(n_i) arrow.r B$ with increasing indices. For each $j$ take a convergent subsequence of predecessors of $p_j$ at those depths. Then $p_j in B \( D \)$, so $B$ is onto.

#numbered("347", [$ r_i = n_(i + 1) - n_i - 1 \, quad F^(r_(i_k)) arrow.r C \, #h(1.4em) C F B = F C B = B . $]) <eq-347>

The same compactness gives the last subsequence. Cancel the surjection $B$ to get $C F = F C = 1$. Closedness gives $C \( D \) subset.eq D$.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L49")[Paper.T71] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FiniteCosmos.lean#L18")[access\_core] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DeepHistories.lean#L70")[compact\_steps] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DeepHistories.lean#L90")[reverse\_step]]

#pagebreak()

#head("36.3")[Why surjectivity preserves multiplicities] <sec-36-3>

Let $P_j \, Q_i$ be rank-one projections in orthonormal eigenbases of the input and output. The following real matrix is nonnegative. Each column sums to one since $F \( P_j \) in D$. It transports the two eigenvalue lists.

#numbered("348", [$ M_(i j) = "Tr" \( Q_i F \( P_j \) \) \, #h(1.4em) p = lambda \( rho \) \, quad q = lambda \( F rho \) = M p . $]) <eq-348>

For each $i$, surjectivity on $D$ provides $Y in D$ with $F \( Y \) = Q_i$. Write $Y = sum_k u_k R_k$ in its own eigenbasis. Each $u_k lt.eq 1$ and all responses are nonnegative. Thus

#numbered("349", [$ 1 = sum_k u_k "Tr" \( Q_i F \( R_k \) \) lt.eq "Tr" \( Q_i F \( 1 \) \) = sum_j M_(i j) . $]) <eq-349>

The total is $d$, forcing each row sum to one. The doubly stochastic comparison yields both strict inequalities below unless the lists agree up to permutation. Equivalently use strict convexity on each row. Equality requires mixing only equal input values, and column sums then force multiplicities.

#numbered("350", [$ G_t \( F rho \) < G_t \( rho \) \, #h(1.4em) E \( F rho \) < E \( rho \) . $]) <eq-350>

The inverse from §36.2 is itself onto $D$. A spectral change would give the opposite strict inequalities on reversal. Thus the entire spectrum is preserved, including nullity.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L49")[Paper.T71] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FrameTransport.lean#L88")[response\_one] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FrameTransport.lean#L108")[frame\_doubly] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FrameTransport.lean#L123")[eigen\_transport] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PositiveStep.lean#L51")[reverse\_spectrum]]

#pagebreak()

#head("36.4")[One reading across all inputs] <sec-36-4>

If $G_t \( F rho \) = G_t \( rho \)$ for every input at one fixed prior, take $rho = 1 \/ d$ with $1$ denoting the identity matrix. The gain is a sum of nonnegative terms with positive denominators. The output must be uniform. For entropy conservation the same follows from the unique zero of the entropy deficit. By linearity,

#numbered("351", [$ F \( 1 \/ d \) = 1 \/ d \, #h(1.4em) F \( 1 \) = 1 . $]) <eq-351>

The row sums of §36.3 are now one directly. Either conservation test excludes the strict branch and forces equal spectra. Equal spectra preserve every symmetric spectral function.

#sub[Measuring only purity]

Let $P \( X \) = "Tr" \( X^2 \)$ and use the Hilbert--Schmidt norm. Apply purity conservation to two states and their midpoint. Linearity and the following identity make $F$ an isometry on $D$.

#numbered("352", [$ parallel X - Y parallel_2^2 = 2 P \( X \) + 2 P \( Y \) - 4 P \( \( X + Y \) \/ 2 \) . $]) <eq-352>

If $X in.not F \( D \)$, compactness gives positive distance $delta$ from the image. For $m > n$ the distance between iterates equals $parallel F^(m - n) X - X parallel_2 gt.eq delta$, contradicting compactness. This proves surjectivity and completes Theorem 71.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L49")[Paper.T71] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PositiveStep.lean#L79")[prior\_spectrum] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PositiveStep.lean#L96")[entropy\_spectrum] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PurityReturn.lean#L70")[purity\_onto]]

#pagebreak()

#head("36.5")[The finite total and two counterexamples] <sec-36-5>

#claim[#strong[Theorem 72. Conservation from preparations.] If $F \( D \) subset.eq D$ and $cal(A) \( F \)$ holds, then $F \( 1 \) = 1$. All gains relative to the maximally mixed input and their totals are conserved. In (353) take a prior measure $nu$ finite on compact sets. Section 38 identifies the experiments.]

#numbered("353", [$ integral_(\( 0 \, 1 \)) G_t \( F rho \) thin frac(d nu \( t \), t) = integral_(\( 0 \, 1 \)) G_t \( rho \) thin frac(d nu \( t \), t) . $]) <eq-353>

By Theorem 71 only the order of eigenvalues can change. Take $d = 2$ for both examples. Transposition $X mapsto X^top$ satisfies the conclusions. It reverses products, and the units $E_01 \, E_10$ exclude implementation by a single unitary conjugation. This example tests the stated assumptions.

#sub[An invertible linear formula can lose information]

#numbered("354", [$ F \( X \) = X \/ 2 + "Tr" \( X \) 1 \/ 4 \, #h(1.4em) \( 1 \, 0 \) mapsto \( 3 \/ 4 \, 1 \/ 4 \) . $]) <eq-354>

The map is the identity on scalars and halves traceless matrices. It is injective, but the equal-prior gain falls from $1 \/ 3$ to $1 \/ 15$. For any $N$ choose a basis in $F^N \( D \)$. It is reachable at every depth $m lt.eq N$. A basis independent of $N$ would contradict the strict loss by Theorem 71.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L66")[Paper.T72] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L81")[Paper.T72\_transpose] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L93")[Paper.T72\_noise] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L106")[Paper.T72\_panels]]

#pagebreak()

#head("37")[Information from two costs] <sec-37>

Drop the dimension bound. An experiment $A$ specifies a set $S$ of decisions and two nonnegative real costs $m \, a$. For each real $r$ require a constant decision with costs $\( \( 1 - r \)^2 \, r^2 \)$. This calibration supplies a common baseline across experiments.

#sub[Definition 9. Risk, gain and integrated total]

#numbered("355", [$ R_t \( z \) = t m \( z \) + \( 1 - t \) a \( z \) \, quad b_A \( t \) = inf_(z in S) R_t \( z \) \, #h(1.4em) 0 < t < 1 . $]) <eq-355>

#numbered("356", [$ G_A \( t \) = 1 - frac(b_A \( t \), t \( 1 - t \)) \, #h(1.4em) I_nu \( A \) = integral_(\( 0 \, 1 \)) G_A \( t \) thin frac(d nu \( t \), t) . $]) <eq-356>

Choosing $r = t$ gives $0 lt.eq b_A \( t \) lt.eq t \( 1 - t \)$ and $0 lt.eq G_A lt.eq 1$. An infimum of affine functions is concave. It is finite and hence continuous in the open interval. Thus $G_A$ is continuous and measurable. No topology on decisions or attainment of the infimum is needed.

For $S subset.eq T$ with the same costs, $G_S lt.eq G_T$. As in the earlier decomposition, integrate the restricted reading and the increase obtained by adding decisions separately.

#numbered("357", [$ I_nu \( T \) = I_nu \( S \) + integral_(\( 0 \, 1 \)) frac(G_T \( t \) - G_S \( t \), t) thin dif nu \( t \) . $]) <eq-357>

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L29")[Paper.D9] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DecisionRisk.lean#L57")[bayes\_bounds] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/DecisionRisk.lean#L84")[continuous\_profile] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PriorLaws.lean#L24")[split\_total]]

#pagebreak()

#head("37.1")[An exact test for comparison of decisions] <sec-37-1>

Use the error vector $e_A \( x \) = \( m_A \( x \) \, a_A \( x \) \)$ with coordinatewise order. Write $A prec.curly.eq_delta B$ if $B$ can simulate $A$ to tolerance $delta gt.eq 0$ as follows. The same $y$ must control both costs. Write $prec.curly.eq = prec.curly.eq_0$.

#numbered("358", [$ forall x in S_A med forall epsilon > 0 med exists y in S_B \, quad e_B \( y \) lt.eq e_A \( x \) + \( delta + epsilon \) \( 1 \, 1 \) . $]) <eq-358>

#claim[#strong[Theorem 73. Comparison.] Both experiments are calibrated. If $U_B = e_B \( S_B \) + \[ 0 \, oo \)^2$ is convex, the following equivalence holds.]

#numbered("359", [$ A prec.curly.eq_delta B arrow.l.r.double forall t in \( 0 \, 1 \) \, quad b_B \( t \) lt.eq b_A \( t \) + delta . $]) <eq-359>

For necessity take the weighted sum, send $epsilon$ to zero and take the infimum. Conversely fix $x$ and put $p = e_A \( x \) + delta \( 1 \, 1 \)$. If $p$ lies outside $overline(U_B)$, strict separation supplies a linear functional $ell$ and a constant $c$.

#numbered("360", [$ ell \( p \) < c < ell \( u \) quad \( u in overline(U_B) \) \, #h(1.4em) ell \( v \) = alpha v_1 + beta v_2 . $]) <eq-360>

Upward rays force $alpha \, beta gt.eq 0$. A zero coefficient contradicts $p gt.eq 0$ and a calibration point $\( 1 \, 0 \)$ or $\( 0 \, 1 \)$. Normalize by $alpha + beta$ to get $t = alpha \/ \( alpha + beta \)$ in the interior. Then $b_B \( t \) > R_t^A \( x \) + delta$, a contradiction. Thus $p$ is in the closure and arbitrarily small neighborhoods supply $y$.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L120")[Paper.T73] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ErrorComparison.lean#L86")[sharp\_comparison] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ErrorComparison.lean#L68")[error\_closure] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ErrorComparison.lean#L44")[positive\_axes]]

#pagebreak()

#head("37.2")[When does one integral suffice?] <sec-37-2>

#claim[#strong[Theorem 74. Converse from one finite total.] Suppose $A prec.curly.eq B$, both experiments are calibrated, and $U_A$ is convex. Let $nu$ charge each nonempty open interval and $I_nu \( A \) < oo$. Then]

#numbered("361", [$ I_nu \( A \) = I_nu \( B \) arrow.l.r.double G_A \|_(\( 0 \, 1 \)) = G_B \|_(\( 0 \, 1 \)) arrow.l.r.double B prec.curly.eq A . $]) <eq-361>

The gap $G_B - G_A$ is nonnegative, so equality of finite integrals forces it to vanish almost everywhere. A positive value would persist on an open interval by continuity. Theorem 73 gives reverse simulation. Conversely the two simulation inequalities give pointwise equality and equality of every total. Separate choices for individual decisions do not entail a common recovery channel.

#sub[Equal infinite totals can hide loss]

Take three outcomes with $p = \( 1 \/ 2 \, 1 \/ 2 \, 0 \)$ and $q = \( 0 \, 0 \, 1 \)$ under squared loss. Unrestricted real scores distinguish perfectly. When the last two outcomes are merged the optimal score is $\( 1 \, t \/ \( 2 - t \) \, t \/ \( 2 - t \) \)$.

#numbered("362", [$ G_A \( t \) = frac(1 - t, 2 - t) < 1 = G_B \( t \) \, #h(1.4em) I_(d t) \( A \) = I_(d t) \( B \) = + oo . $]) <eq-362>

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L134")[Paper.T74] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L147")[Paper.T74\_infinite] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PriorLaws.lean#L40")[one\_finite] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SingularLoss.lean#L99")[infinite\_warning]]

#pagebreak()

#head("37.3")[Quantum inputs and the order of multiplication] <sec-37-3>

Let $cal(M)$ be a unital real star algebra with involution compatible with real scalars. A complex operator algebra may be viewed as real while retaining all elements. Use $omega \, eta$ for actual and reference readings in the following sense. The real part of a complex state gives such a functional.

#sub[Definition 10. Quantum experiment for two inputs]

#numbered("363", [$ omega in "Hom"_(bb(R)) \( cal(M) \, bb(R) \) \, quad omega \( 1 \) = 1 \, quad omega \( X^(*) \) = omega \( X \) \, quad omega \( X^(*) X \) gt.eq 0 . $]) <eq-363>

#numbered("364", [$ m \( Z \) = omega \( \( 1 - Z \)^(*) \( 1 - Z \) \) \, #h(1.4em) a \( Z \) = eta \( Z Z^(*) \) . $]) <eq-364>

Decisions $Z$ need not be self-adjoint. The order in the second term corresponds to the variational formula for relative entropy, as the substitution in §39.1 shows. Any real linear decision space containing $1$ has the constant decisions $r 1$ with the required costs.

Write $Q \( X \) = omega \( X^(*) X \)$. For $a + b = 1$, expansion and real linearity give

#numbered("365", [$ Q \( a X + b Y \) = a Q \( X \) + b Q \( Y \) - a b Q \( X - Y \) . $]) <eq-365>

For nonnegative weights both costs are convex. A convex decision set thus has a convex upper cost set, as needed in Theorem 73.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L34")[Paper.D10] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FieldStates.lean#L28")[opposite] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FieldStates.lean#L41")[Cosmos.normalized] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/QuantumComparison.lean#L15")[quantum\_convex] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L162")[Paper.T75]]

#pagebreak()

#head("37.4")[One-way operations and reverse simulation] <sec-37-4>

Consider a real-linear unital star-preserving map $L : cal(M) arrow.r cal(N)$. Specify source inputs $\( omega \, eta \)$ and target inputs $\( rho \, sigma \)$. Demand compatible readings and test the Schwarz inequalities only against these two target inputs.

#numbered("366", [$ rho L = omega \, quad sigma L = eta \, #h(1.4em) tau \( \( L X \)^(*) L X \) lt.eq tau \( L \( X^(*) X \) \) quad \( tau = rho \, sigma \) . $]) <eq-366>

#claim[#strong[Theorem 75. Two-input transport.] Let $A \, B$ use all decisions in the respective algebras. The displayed conditions imply $A prec.curly.eq B$. If $nu$ charges nonempty open sets and $I_nu \( A \)$ is finite, its conservation is equivalent to $B prec.curly.eq A$.]

Insert $1 - Z$ into the first comparison and $Z^(*)$ into the second. The same decision $L Z$ realizes both bounds, and Theorem 74 applies. For a homomorphism the costs are identical for each image decision. One must still check whether decisions outside the image provide extra information.

#sub[Density supplies the other direction]

If a decision set contains constants and is dense in a topology making both costs continuous, intersect the two admissible neighborhoods to get simulation. Continuity of multiplication, subtraction, involution and the inputs is sufficient. Section 44 obtains the required approximation directly from the bicommutant.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L162")[Paper.T75] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/QuantumComparison.lean#L31")[schwarz] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/QuantumComparison.lean#L42")[exact\_observables] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/QuantumComparison.lean#L59")[complete\_slice]]

#pagebreak()

#head("37.5")[An optimality certificate without inversion] <sec-37-5>

For the unrestricted quantum experiment introduce the positive semidefinite real symmetric form $B_t$ and the linear residual $d_Z$. Symmetry follows from invariance of readings under the adjoint.

#numbered("367", [$ B_t \( X \, Y \) = t omega \( X^(*) Y \) + \( 1 - t \) eta \( Y X^(*) \) \, #h(1.4em) d_Z \( Y \) = t omega \( Y \) - B_t \( Z \, Y \) . $]) <eq-367>

#numbered("368", [$ R_t \( Z + r Y \) - R_t \( Z \) = r^2 B_t \( Y \, Y \) - 2 r d_Z \( Y \) . $]) <eq-368>

Writing $b$ for the unrestricted infimum gives an exact certificate for any $delta gt.eq 0$,

#numbered("369", [$ R_t \( Z \) lt.eq b + delta arrow.l.r.double forall Y \, quad d_Z \( Y \)^2 lt.eq delta B_t \( Y \, Y \) . $]) <eq-369>

The left side says the increment plus $delta$ is nonnegative along every line. Complete the square for positive quadratic coefficient. For coefficient zero, nonnegativity on the real line forces the linear term to vanish. Conversely set $Y = W - Z$ and $r = 1$ and take the infimum over $W$.

Consequently a restriction is lossless exactly when its decisions satisfy the right side for arbitrarily small positive $delta$. If the residual vanishes identically at $Z$, substituting $Y = Z$ gives $b = t - t omega \( Z \)$. The certificate needs neither compactness, invertible normal equations nor attainment.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SquareGap.lean#L71")[certificate] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SquareGap.lean#L39")[increment] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SquareGap.lean#L49")[scalar\_increment] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SquareGap.lean#L100")[sufficient\_decisions]]

#pagebreak()

#head("38")[Where does the reference come from?] <sec-38>

#claim[#strong[Theorem 76. Scope of a tracial reference.] Suppose the input $tau$ is cyclic, so $tau \( X Y \) = tau \( Y X \)$. On a full matrix algebra there is exactly one such input. In an algebra with two isometries of orthogonal ranges there is none.]

#numbered("370", [$ tau \( X \) = frac("Re" "Tr" X, d) quad \( X in M_d \( bb(C) \) \) . $]) <eq-370>

Matrix units give $tau \( E_(i i) \) = tau \( E_(i j) E_(j i) \) = tau \( E_(j j) \)$. These diagonal values sum to one. Cycling diagonal projections kills off-diagonal terms. Taking adjoints kills the readings on $i E_(j j)$. Real linearity proves the formula, and cyclicity of ordinary trace gives existence.

Now suppose $u^(*) u = v^(*) v = 1$ and $u^(*) v = 0$. The projections $P = u u^(*)$ and $Q = v v^(*)$ are orthogonal. Cyclicity requires $tau \( P \) = tau \( Q \) = 1$. Hence

#numbered("371", [$ 0 lt.eq tau \( \( 1 - P - Q \)^(*) \( 1 - P - Q \) \) = 1 - 1 - 1 = - 1 . $]) <eq-371>

For example, sending a countable orthonormal basis to its even and odd positions gives such isometries. The physical source of the second input must therefore be specified in the extension. Different references generally give different values.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L180")[Paper.T76] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L193")[Paper.T76\_infinite] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/IntrinsicTrace.lean#L93")[mixed\_cyclic] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/IntrinsicTrace.lean#L16")[no\_trace]]

#pagebreak()

#head("38.1")[Recovering the original matrix gain] <sec-38-1>

Take $omega \( X \) = "Re" "Tr" \( rho X \)$ and the tracial reference of §38. Write $a = 1 \/ d$ and $rho = V "diag" \( p \) V^(*)$. For fixed $0 < t < 1$ set

#numbered("372", [$ z_i = frac(t p_i, t p_i + \( 1 - t \) a) \, #h(1.4em) Z = V "diag" \( z \) V^(*) . $]) <eq-372>

Multiply by each denominator and conjugate back. Multiply the resulting identity on the right by $Y$ and take the real trace. Self-adjointness of $Z$ and cyclicity give a vanishing residual in §37.5.

#numbered("373", [$ t rho Z + \( 1 - t \) a Z = t rho \, #h(1.4em) b \( t \) = t - t "Tr" \( rho Z \) . $]) <eq-373>

Thus inclusion of non-self-adjoint decisions leaves the optimum unchanged. Using $sum_i p_i = sum_i a = 1$ gives

#numbered("374", [$ G_(omega \, tau) \( t \) = sum_i frac(t \( 1 - t \) \( p_i - a \)^2, t p_i + \( 1 - t \) a) = G_t \( rho \) . $]) <eq-374>

Every matrix commuting with $rho$ preserves its eigenspaces and hence commutes with $Z$. This remains true at degeneracies and will be needed for the symmetry restriction.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MatrixPrior.lean#L93")[matrix\_minimizer] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MatrixPrior.lean#L124")[matrix\_profile] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MatrixPrior.lean#L61")[stationarity] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MatrixPrior.lean#L72")[decision\_identity]]

#pagebreak()

#head("38.2")[Matching both components and the total] <sec-38-2>

Use the unitary action, probability measure and weak averaging hypotheses of the earlier sections. Write $macron(rho)$ for the averaged state. Within all matrix decisions $T$, let $S$ consist of the $Z$ for which both $Z$ and $Z^(*)$ commute with every $U_g$.

#claim[#strong[Theorem 77. Agreement with Definition 3.] For the tracial reference and a prior measure $nu$ finite on compact sets, the restricted integral gives the earlier symmetry term and the increment gives order. Their sum is the original total.]

#numbered("375", [$ G_S \( t \) = G_t \( macron(rho) \) \, quad G_T \( t \) = G_t \( rho \) \, quad G_T \( t \) - G_S \( t \) = O_t . $]) <eq-375>

#numbered("376", [$ cal(I)_nu \( rho \, U \) = (I_nu \( S \) \, integral_(\( 0 \, 1 \)) \( G_T - G_S \) thin frac(d nu \( t \), t)) \, quad C_nu = I_nu \( T \) . $]) <eq-376>

Proof. For $Z in S$, the square $\( 1 - Z \)^(*) \( 1 - Z \)$ is invariant. The original and averaged states therefore give identical values for this cost. The other cost uses only the reference. The averaged state commutes with the representation. By §38.1 its unrestricted optimum belongs to $S$. This proves the pointwise identities. Integration finishes the proof.

Conservation of the total still permits transfer between components. For fields without a specified restriction we discuss the total alone.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L208")[Paper.T77] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L227")[Paper.T77\_total] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MatrixSplit.lean#L38")[fixed\_risk] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MatrixSplit.lean#L51")[fixed\_profile]]

#pagebreak()

#head("38.3")[How to compare different time slices] <sec-38-3>

Fix two inputs $omega \, eta$ on a solution algebra $cal(B)$. A unital real star homomorphism $j_s$ maps the slice algebra $cal(A)_s$ into $cal(B)$. The slice inputs are obtained by composition. The same solution can then have different coordinate readings at different times.

#numbered("377", [$ omega_s = omega compose j_s \, #h(1.4em) eta_s = eta compose j_s \, #h(1.4em) G_s \( t \) = G_(j_s \( cal(A)_s \)) \( t \) . $]) <eq-377>

#claim[#strong[Theorem 78. Slice conservation.] Suppose each of two slice images can simulate the full solution algebra at zero tolerance in the sense of §37.1. Then the gains coincide at every prior and all prior integrals agree.]

A homomorphism sends both squares to the corresponding image squares. This proves the display. The inclusion gives simulation in the other direction, so the forward argument of Theorem 73 suffices. Both readings equal the solution-algebra reading. The argument also applies after quotienting out gauge directions if both inputs descend to the quotient.

For full matrix slices of the same size, assume density-matrix actual readings and a cyclic reference on the solution algebra. Cyclicity survives pullback. Theorems 76--77 recover the original $G_t$ and all prior integrals. Without a cyclic reference the conserved quantity describes distinguishability of the specified pair.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L243")[Paper.T78] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L265")[Paper.T78\_finite] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/CovariantSlice.lean#L36")[pull\_cost] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/CovariantSlice.lean#L58")[slice\_independence]]

#pagebreak()

#head("39")[Integration and spectra in infinite dimension] <sec-39>

Write $K$ for the total of Definition 9 with $d nu = d t$, measured in nats. We first give a variational identity for all calibrated experiments. We then construct a unique scalar spectral representation for the gains of any real linear space of quantum decisions containing the unit.

#sub[A change of variables for nonnegative integrands]

#numbered("378", [$ k \( r \) = inf_z (frac(m \( z \), r) + a \( z \)) \, #h(1.4em) t = \( 1 + r \)^(- 1) \, quad r > 0 . $]) <eq-378>

Since $t \/ \( 1 - t \) = 1 \/ r$, we have $k \( r \) = b \( t \) \/ \( 1 - t \)$. Constant decisions give $k \( r \) lt.eq t$. The substitution is a decreasing bijection from the positive half-line onto the open unit interval with derivative $- t^2$.

#numbered("379", [$ frac(1, 1 + r) - k \( r \) = t^2 frac(G \( t \), t) \, #h(1.4em) K = integral_0^oo (frac(1, 1 + r) - k \( r \)) d r . $]) <eq-379>

Keep the difference inside the integral. Integrating the two terms separately can give divergent expressions. The derivation allows $K = + oo$ and does not require an optimizer at any scale. Division by $ln 2$ converts to bits. In the matrix experiment of §38.1 this yields the original entropy deficit.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/KosakiRisk.lean#L75")[kosaki\_identity] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/KosakiRisk.lean#L44")[parallel\_eq] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L283")[Paper.T79] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L310")[Paper.T80]]

#pagebreak()

#head("39.1")[Connection with operator relative entropy] <sec-39-1>

Allow decisions in the full algebra of Definition 10. Put $s = 1 - t$. Use the quadratic expression of #basecite("13"), Proposition 3.5, equation (39), with normalized inputs and natural logarithm units.

#numbered("380", [$ V_s \( A \) = frac(1 + omega \( A + A^(*) \) + \( 1 - s \) omega \( A^(*) A \) + s eta \( A A^(*) \), s) . $]) <eq-380>

Set $Z = - t A$. Expand $m \( Z \)$ and use $a \( Z \) = t^2 eta \( A A^(*) \)$ to get

#numbered("381", [$ V_(1 - t) \( A \) = 1 / t (frac(R_t \( - t A \), t \( 1 - t \)) - 1) \, quad inf_A V_(1 - t) \( A \) = - frac(G \( t \), t) . $]) <eq-381>

#numbered("382", [$ K = integral_0^1 - inf_A V_(1 - t) \( A \) thin dif t . $]) <eq-382>

#sub[Which identification uses the literature?]

For normal states on a von Neumann algebra, in the setting of the Kosaki variational formula, this unrestricted integral gives Araki relative entropy $D \( omega parallel eta \)$, see #basecite("12") #basecite("13"). The squares and signs fix the order of the arguments. Incompatible supports can lead to infinity.

Lean verifies the identity from the quadratic expression to our integral. Identification with the definition by relative modular operators uses the cited results. The spectral representation and conservation proofs below take place entirely within the quadratic experiment and also apply to real linear subspaces.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L296")[Paper.T79\_variational] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/VariationalEntropy.lean#L29")[variational\_glb] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/VariationalEntropy.lean#L18")[cost\_substitution]]

#pagebreak()

#head("39.2")[Scalar experiments on measurable spaces] <sec-39-2>

Let $lambda$ be a countable sum of finite measures and $p \, q$ nonnegative measurable probability densities. Decisions are bounded measurable real functions. The costs integrate $\( 1 - z \)^2 p$ and $z^2 q$ respectively. Put $h_t = t p + \( 1 - t \) q$. Set fractions to zero at common zeros.

#numbered("383", [$ z_t = frac(t p, h_t) \, #h(1.4em) H_t \( p \, q \) = frac(\( 1 - t \) \( p - q \)^2, h_t) . $]) <eq-383>

For pointwise weighted loss $r_t \( z \) = t p \( 1 - z \)^2 + \( 1 - t \) q z^2$, completing the square gives

#numbered("384", [$ r_t \( z \) = t \( 1 - t \) \( \( 1 - t \) p + t q - t H_t \( p \, q \) \) + h_t \( z - z_t \)^2 . $]) <eq-384>

The first term is nonnegative, so $H_t lt.eq \( \( 1 - t \) p + t q \) \/ t$. This ensures integrability for each interior prior. Integrate for every admissible decision and use attainment by $z_t$ and normalization of both densities to obtain

#numbered("385", [$ b \( t \) = integral frac(t \( 1 - t \) p q, h_t) thin dif lambda \, #h(1.4em) frac(G \( t \), t) = integral H_t \( p \, q \) thin dif lambda . $]) <eq-385>

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L283")[Paper.T79] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SpectralKernel.lean#L35")[scalar\_gap] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SpectralRisk.lean#L74")[bayes\_formula] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SpectralEntropy.lean#L25")[kernel\_profile]]

#pagebreak()

#head("39.3")[Singular endpoints and extended relative entropy] <sec-39-3>

#claim[#strong[Theorem 79. Scalar entropy formula.] Under §39.2, $K$ equals the extended relative entropy of the probability densities. The identities remain valid for an infinite value.]

Put $Psi \( p \, q \) = p ln \( p \/ q \) - p + q$, with $Psi \( 0 \, q \) = q$ and $Psi \( p \, 0 \) = + oo$ for $p > 0$. For $p \, q > 0$ write $h = q + t \( p - q \)$. When $p eq.not q$, $H_t = p \( p - q \) \/ h - \( p - q \)$. Integration gives

#numbered("386", [$ integral_0^1 H_t \( p \, q \) thin dif t = Psi \( p \, q \) . $]) <eq-386>

For $p = 0 < q$ the kernel is $q$. For $q = 0 < p$ it is $p \( 1 - t \) \/ t$ and diverges on integration near zero. Common zeros contribute zero. The kernel and its pointwise integral are nonnegative. Tonelli gives

#numbered("387", [$ K = integral_0^1 #h(-1em) integral H_t \( p \, q \) thin dif lambda thin dif t = integral Psi \( p \, q \) thin dif lambda . $]) <eq-387>

The correction $- p + q$ is integrable with zero integral. It keeps the proof within nonnegative integration and bounds the negative part of the usual logarithmic expression.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L283")[Paper.T79] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SpectralKernel.lean#L89")[integrate\_kernel] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SpectralKernel.lean#L68")[singular\_atom] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SpectralEntropy.lean#L36")[kernel\_tonelli]]

#pagebreak()

#head("39.4")[A scalar spectrum for quantum experiments] <sec-39-4>

#claim[#strong[Theorem 80. Unique spectral representation.] Let $omega \, eta$ be as in Definition 10 and $S subset.eq cal(M)$ a real linear space containing $1$. There is a unique finite positive Borel measure $mu$ satisfying the following identities, with $s in \[ 0 \, 1 \]$ and all $mu$ integrals taken on this closed interval.]

#numbered("388", [$ integral s thin dif mu = integral \( 1 - s \) thin dif mu = 1 \, #h(1.4em) mu \( \[ 0 \, 1 \] \) = 2 . $]) <eq-388>

#numbered("389", [$ b_S \( t \) = integral v_t \( s \) thin dif mu \( s \) \, quad v_t \( s \) = frac(t \( 1 - t \) s \( 1 - s \), t s + \( 1 - t \) \( 1 - s \)) \, quad 0 < t < 1 . $]) <eq-389>

These densities give a probability pair of the kind in §39.2. By Theorem 79,

#numbered("390", [$ frac(G_S \( t \), t) = integral H_t \( s \, 1 - s \) thin dif mu \( s \) \, #h(1.4em) K_S = integral Psi \( s \, 1 - s \) thin dif mu \( s \) . $]) <eq-390>

The two quadratic forms, the unit and the decision space determine this measure. Its definition survives the absence of a trace or density matrix. In general it cannot reconstruct all quantum correlations of the pair. The next three pages prove existence and §40 gives uniqueness.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L310")[Paper.T80] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L324")[Paper.T80\_integral] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PencilRepresentation.lean#L21")[Pencil.representation] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SparseSpectrum.lean#L40")[unique\_spectrum]]

#pagebreak()

#head("39.5")[The common null space and two real forms] <sec-39-5>

First restrict to any finite-dimensional real subspace $V subset.eq S$ containing the unit. Consider the symmetric positive semidefinite forms

#numbered("391", [$ P \( X \, Y \) = omega \( X^(*) Y \) \, #h(1.4em) Q \( X \, Y \) = eta \( Y X^(*) \) \, #h(1.4em) N = ker P inter ker Q . $]) <eq-391>

If $P \( X \, X \) = 0$, nonnegativity of $P \( Y + r X \, Y + r X \)$ for every real $r$ gives $P \( Y \, X \) = 0$. The same argument applies to $Q$. Thus $\( P + Q \) \( X \, X \) = 0$ exactly on $N$, and each quadratic form is constant on its cosets.

Take $V = N xor U$ with inner product $P + Q$ on $U$. Finite-dimensional representation gives a self-adjoint $D$ with $P \( X \, Y \) = chevron.l D X \, Y chevron.r$. Thus $Q$ is represented by $1 - D$, putting the eigenvalues $s_j$ of $D$ in $\[ 0 \, 1 \]$.

Project onto $U$ and take coordinates in an orthonormal eigenbasis. This gives a surjection $r : V arrow.r bb(R)^n$ with

#numbered("392", [$ P \( Z \, Z \) = sum_j s_j r_j \( Z \)^2 \, #h(1.4em) Q \( Z \, Z \) = sum_j \( 1 - s_j \) r_j \( Z \)^2 . $]) <eq-392>

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RemoveKernel.lean#L37")[null\_iff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RemoveKernel.lean#L73")[finite\_diagonal] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/JointForms.lean#L55")[normalized\_model] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RemoveKernel.lean#L47")[positive\_diagonal]]

#pagebreak()

#head("39.6")[One finite model for every prior] <sec-39-6>

Put $u_j = r_j \( 1 \)$ and $w_j = u_j^2$. Both square readings at the identity equal one, so

#numbered("393", [$ sum_j w_j s_j = sum_j w_j \( 1 - s_j \) = 1 \, #h(1.4em) sum_j w_j = 2 . $]) <eq-393>

For $x_j = r_j \( Z \)$ the risk sums $t s_j \( u_j - x_j \)^2 + \( 1 - t \) \( 1 - s_j \) x_j^2$ over coordinates. Set $d_j = t s_j + \( 1 - t \) \( 1 - s_j \) > 0$. Completing each square gives

#numbered("394", [$ R_t \( Z \) = sum_j w_j v_t \( s_j \) + sum_j d_j (x_j - frac(t s_j u_j, d_j))^2 . $]) <eq-394>

Coordinate surjectivity makes the second sum vanish for an admissible decision. A single finite atomic measure therefore works for every prior.

#numbered("395", [$ mu_V = sum_j w_j delta_(s_j) \, #h(1.4em) b_V \( t \) = integral v_t thin dif mu_V . $]) <eq-395>

Increasing the space can only lower optimal risk. Different priors can use different decisions while the atoms and weights for all optimal values come from a single finite-dimensional problem.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FinitePencil.lean#L76")[Pencil.finite\_model] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FinitePencil.lean#L67")[diagonal\_gap] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FinitePencil.lean#L48")[mass] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FieldCuts.lean#L36")[packet\_cut]]

#pagebreak()

#head("39.7")[From finite tests to one limiting measure] <sec-39-7>

Direct the finite subsets $J$ of $S$ by inclusion. Let $V_J$ be the real span of $J$ and the unit. For any fixed $t$ and $epsilon > 0$ take $Z$ of risk below $b_S \( t \) + epsilon$. Whenever $J$ contains $Z$,

#numbered("396", [$ b_S \( t \) lt.eq integral v_t thin dif mu_(V_J) = b_(V_J) \( t \) < b_S \( t \) + epsilon . $]) <eq-396>

Choose one ultrafilter $cal(U)$ containing all tails. For every continuous real $f$ the finite-model integrals are bounded by $2 parallel f parallel_oo$ in absolute value. They have a unique limit along this ultrafilter in a compact real interval. Using the same $cal(U)$ throughout makes the functional linear and positive. Riesz--Markov--Kakutani representation gives

#numbered("397", [$ Lambda \( f \) = lim_(cal(U)) integral f thin dif mu_(V_J) = integral_(\[ 0 \, 1 \]) f thin dif mu . $]) <eq-397>

All continuous functions on the compact interval have compact support. Test with $s$ and $1 - s$ to get both normalizations. For each interior prior, $v_t$ is continuous and the optimal risks converge along the full net. The formula therefore gives $b_S \( t \)$ simultaneously for all priors. No preassigned spectrum, separability or operator norm convergence is needed.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FieldCuts.lean#L62")[cut\_limit] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PencilMeasure.lean#L34")[limit\_functional] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PencilMeasure.lean#L57")[weak\_limit] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PencilRepresentation.lean#L21")[Pencil.representation]]

#pagebreak()

#head("40")[Priors with a limit point determine the spectrum] <sec-40>

#claim[#strong[Theorem 81. Uniqueness from sparse priors.] For experiments as in Theorem 80, suppose the gains agree on a set of distinct priors with a limit point in $\( 0 \, 1 \)$. Then the representing measures agree, as do all gains.]

Use divided differences of rational functions to avoid differentiating an infinite series for an unknown measure. Write $Delta = 2 s - 1$ and introduce a point-separating coordinate,

#numbered("398", [$ y_t \( s \) = frac(Delta, t s + \( 1 - t \) \( 1 - s \)) = 2 Delta - frac(2 t - 1, 1 - t) H_t \( s \, 1 - s \) . $]) <eq-398>

Since $integral Delta thin dif mu = 0$, Theorem 80 gives the transform identity. A common denominator yields the second identity.

#numbered("399", [$ integral y_t thin dif mu = - frac(2 t - 1, t \( 1 - t \)) G \( t \) \, #h(1.4em) y_t - y_c = \( c - t \) y_c y_t . $]) <eq-399>

Consequently the two measures give equal integrals of $y_t$ at every observed prior. The next step extracts moments successively.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L341")[Paper.T81] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ResolventTests.lean#L69")[Pencil.transform] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ResolventTests.lean#L28")[divided] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ResolventTests.lean#L22")[coord\_inj]]

#pagebreak()

#head("40.1")[Recovering every moment by divided differences] <sec-40-1>

Let $c$ be an interior limit point and take observed $t_k eq.not c$ tending to $c$. For $n gt.eq 0$ put

#numbered("400", [$ M_n^mu \( t \) = integral y_c^n y_t thin dif mu \, #h(1.4em) M_n^mu \( t \) - M_n^mu \( c \) = \( c - t \) M_(n + 1)^mu \( t \) . $]) <eq-400>

On a compact neighborhood of $c$ in the interior the denominator is bounded below by its distance to the endpoints. Thus $M_n^mu$ is continuous. The previous page gives the sample identity for $n = 0$. An identity at the samples for index $n$ extends to $c$ by continuity. Subtract and divide by $c - t_k$ to get equality at the samples for index $n + 1$.

#numbered("401", [$ integral y_c^(n + 1) thin dif mu = M_n^mu \( c \) = M_n^(mu') \( c \) = integral y_c^(n + 1) thin dif mu' . $]) <eq-401>

Cross multiplication gives injectivity of $y_c$. Its polynomial algebra contains constants and separates points. Real Stone--Weierstrass gives uniform density. Continuity of integration yields equality on all continuous tests, hence equality of finite Borel measures. The risk representation then gives equality of the full curves. Applying this to two representations of one risk proves uniqueness in Theorem 80.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PriorMoments.lean#L14")[moment\_cont] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PriorMoments.lean#L28")[moment\_step] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PriorMoments.lean#L40")[interior\_moments] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/AxisDetermination.lean#L38")[Pencil.determined]]

#pagebreak()

#head("40.2")[A conservation test that is always finite] <sec-40-2>

Take a finite positive measure $pi$, possibly concentrated on countably many points. For any calibrated experiment integrate its bounded gain. Normalization of $pi$ is optional.

#numbered("402", [$ J_pi \( A \) = integral_(\( 0 \, 1 \)) G_A \( t \) thin dif pi \( t \) = I_(t thin dif pi) \( A \) lt.eq pi \( \( 0 \, 1 \) \) . $]) <eq-402>

#claim[#strong[Theorem 82. A single finite integral.] Let $A \, B$ satisfy Theorem 80 and $A prec.curly.eq B$. Suppose some $c in \( 0 \, 1 \)$ has the property that every open neighborhood of $c$ has positive $pi$ measure after removal of $c$. Then]

#numbered("403", [$ J_pi \( A \) = J_pi \( B \) arrow.l.r.double B prec.curly.eq A . $]) <eq-403>

The gain difference is nonnegative by simulation. Equality of finite integrals forces it to vanish $pi$-almost everywhere. Every sufficiently small punctured neighborhood therefore contains a point of equality. Theorems 81 and 73 give full curve equality and reverse simulation. The converse follows by integration.

For example choose $t_n = 1 \/ 2 + 1 \/ \( 4 n \)$ with weights $2^(- n)$ for $n gt.eq 1$. Even when both relative entropies diverge, this average detects any strict loss under the one-sided comparison.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L359")[Paper.T82] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SparseRecovery.lean#L41")[mean\_finite] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SparseRecovery.lean#L51")[mean\_ae] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SparseRecovery.lean#L15")[accumulation\_filter]]

#pagebreak()

#head("40.3")[Blind spots of any finite prior list] <sec-40-3>

#claim[#strong[Theorem 83. Finite-list counterexample.] For any set $L$ of $k$ interior priors, there are strictly positive probability laws on $k + 2$ outcomes and a real linear decision space containing constants whose gain equals the unrestricted gain exactly on $L$. Every other interior prior incurs strict loss.]

Take uniform $q$ and $p_i$ proportional to $i + 1$, starting at zero. The ratios $a_i = p_i \/ q_i$ are distinct. Put

#numbered("404", [$ D \( X \) = product_(u in L) \( u X + 1 - u \) \, quad S = {(frac(P \( a_i \), D \( a_i \)))_i : deg P lt.eq k} . $]) <eq-404>

Constants belong to $S$. The unrestricted optimal score is $z_i = t a_i \/ \( t a_i + 1 - t \)$. Completing squares bounds excess risk below by $\( 1 - t \) q_i$ times each squared coordinate error. Closedness in finite dimensions makes equality of infima equivalent to $z in S$. Listed priors permit cancellation of the corresponding factor. For an unlisted prior, the polynomial on the left below has degree at most $k + 1$ and vanishes at the $k + 2$ distinct points $a_i$. Hence

#numbered("405", [$ P \( X \) \( t X + 1 - t \) - t X D \( X \) equiv 0 . $]) <eq-405>

Setting $X = - \( 1 - t \) \/ t$ kills the first term with $X D \( X \) eq.not 0$, a contradiction. The dimension may grow with the list. This is consistent with finite tests at fixed dimension and fixed decision rules.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L372")[Paper.T83] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RationalDecisions.lean#L44")[listed] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RationalDecisions.lean#L60")[only\_listed] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FiniteScores.lean#L71")[PriorObstruction.exact\_test]]

#pagebreak()

#head("41")[Physical histories, gauge and Cauchy data] <sec-41>

Let $H$ be the allowed spacetime histories, $q : H arrow.r Q$ their physical equivalence classes and $d : H arrow.r D$ a candidate data record. When coordinates have gauge freedom the data should carry the corresponding identification. Call the data complete if

#numbered("406", [$ d \( x \) = d \( y \) arrow.l.r.double q \( x \) = q \( y \) #h(1.4em) \( x \, y in H \) . $]) <eq-406>

#claim[#strong[Theorem 84. Relational observables.] Given complete data, fix a candidate class of decisions and their costs. Restriction to decisions depending only on $d$ or only on $q$ yields identical gains, integrated totals and $K$. Conversely, with all bounded real scores, equality of the gains for every pair of point states at one interior prior implies completeness.]

Proof. A function factors through the image of a map precisely when constant on its fibers. The fibers agree and bounded functions extend by zero off the image. Point states with the same data have only the constant baseline. For different data an indicator of one data value gives zero risk.

#numbered("407", [$ G_(x \, y)^d \( t \) = upright(bold(1))_(d \( x \) eq.not d \( y \)) . $]) <eq-407>

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L387")[Paper.T84] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L402")[Paper.T84\_detection] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RelationalGravity.lean#L20")[descends] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RelationalGravity.lean#L37")[bounded\_factor]]

#pagebreak()

#head("41.1")[Using complete initial data for gravity] <sec-41-1>

#sub[Application to classical gravity]

In vacuum general relativity take maximal globally hyperbolic developments with a specified initial embedding. Use constraint-satisfying induced metric and extrinsic curvature, fixing normal and time orientation and the required boundary markings. Identifying developments by isometries compatible with the embedding, classical Cauchy uniqueness gives the implication from identical initial data to the same physical history #basecite("17"). The converse follows by preservation of those data under isometry.

This application takes classical existence and uniqueness as external input. If topology, boundary flux or matter data can vary, the ability of the record to separate physical histories must be checked again. With no distinguished slice, specify a relational clock or markings that identify the slice.

#sub[From classical histories to quantum fields]

Theorem 84 is a classical criterion. For quantum fields one also needs an argument showing how the field equation permits generation of the observables from different time bands. We derive the time-slice property from locality and one-sided source solutions in the solution-algebra approach of #basecite("14") #basecite("15") #basecite("16").

#cap[Completeness depends on the chosen system. A local region, a record inside a cosmological horizon and data on an entire Cauchy surface require separate tests.]

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L387")[Paper.T84] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RelationalGravity.lean#L37")[bounded\_factor] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RelationalGravity.lean#L71")[point\_profile] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L418")[Paper.T85] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L441")[Paper.T86]]

#pagebreak()

#head("41.2")[Starting from one-sided source solutions] <sec-41-2>

Let spacetime be a topological space $M$ with compact subsets $cal(K) \( M \)$. A support is the closure of the nonzero set. Use an additive subgroup $R$ of regular sections with values in a real vector space, an auxiliary class $W$ and operators $P : R arrow.r R$, $D : R arrow.r W$, $T : W arrow.r R$. The operators $P \, D$ are local in the sense that agreement near a point gives agreement of outputs there. Require additivity of $D$ on regular sections and $P 0 = T 0 = 0$. Assume

#numbered("408", [$ D P = 0 \, #h(1.4em) L = P + T D \, #h(1.4em) cal(F) = { f in R : "supp" f in cal(K) \( M \) \, med D f = 0 } . $]) <eq-408>

A band $O$ comes with a switch $chi$ locally equal to zero or one at each exterior point. Require regularity of $\( 1 - chi \) u + chi v$ for regular $u \, v$. Given $f in cal(F)$, require for each of $alpha = 1 - chi$ and $alpha = chi$ a regular $u$ and a set $K$ with

#numbered("409", [$ L u = f \, #h(1.4em) "supp" u subset.eq K \, #h(1.4em) K inter "supp" alpha in cal(K) \( M \) . $]) <eq-409>

In each such $K$ require uniqueness for the homogeneous auxiliary equation. Only these conditions will be used.

#numbered("410", [$ w in W \, quad "supp" w subset.eq K \, quad D T w = 0 quad arrow.r.double quad w = 0 . $]) <eq-410>

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GreenCut.lean#L139")[green\_representative] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GreenCut.lean#L116")[subsidiary] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GreenCut.lean#L19")[local\_support] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GreenCut.lean#L113")[constraint\_zero]]

#pagebreak()

#head("41.3")[Moving a physical source into the band] <sec-41-3>

#sub[Enforce the constraint before cutting off]

Apply $D$ to each one-sided solution. Locality and $D 0 = 0$ put the support of $D u$ inside $K$. The preceding assumptions give

#numbered("411", [$ 0 = D f = D \( P u \) + D \( T D u \) = D T \( D u \) \, quad D u = 0 \, quad P u = f . $]) <eq-411>

Write $u \, v$ for the solutions associated to $1 - chi \, chi$ respectively. From the same physical source form

#numbered("412", [$ g = \( 1 - chi \) u + chi v \, #h(1.4em) f_O = f - P g . $]) <eq-412>

The supports of both products are closed subsets of the respective compact intersections. Thus $g$ has compact support, as does $P g$ by locality and preservation of zero. Since $D P = 0$, we have $D f_O = 0$. Near each point outside the band, $g$ equals one of the one-sided solutions. Locality gives $P g = f$ on that neighborhood. Consequently

#numbered("413", [$ f_O in cal(F) \, #h(1.4em) "supp" f_O subset.eq O \, #h(1.4em) f - f_O = P g . $]) <eq-413>

If the generators satisfy the field equation $Phi \( f - P g \) = Phi \( f \)$, every global generator therefore has a representative inside the band. Equality of the band algebras follows from the source construction.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GreenCut.lean#L116")[subsidiary] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GreenCut.lean#L47")[cut\_compact] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GreenCut.lean#L130")[stays\_physical] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GreenCut.lean#L139")[green\_representative]]

#pagebreak()

#head("41.4")[Time slices for matter fields] <sec-41-4>

Fix a real star algebra $cal(B)$ and generators $Phi$. Require $Phi \( f - P g \) = Phi \( f \)$ for all physical sources $f$ and compactly supported regular $g$. Allow a common collection $C$ of additional observables. Write $"alg"^(*)$ for generation of a unital real star algebra.

#numbered("414", [$ cal(B)_O = "alg"^(*) \( C union { Phi \( f \) : f in cal(F) \, med "supp" f subset.eq O } \) = cal(B)_M . $]) <eq-414>

#claim[#strong[Theorem 85. Matter fields.] Set $D = T = 0$. Assume $P$ preserves regularity, is local and preserves zero, and that splicing preserves regularity. For each compactly supported regular source and each cutoff give a regular solution of $P u = f$ with the compact intersection of §41.2. Then the display holds. If $cal(B)_M$ is dense in $cal(B)$ for a topology making both costs continuous, the band and full algebra give equal gains, all integrated totals and $K$.]

Proof. Use auxiliary class ${ 0 }$ and $K = "supp" u$. Section 41.3 gives representatives in the band. The opposite inclusion follows by definition. Apply §37.4 for density. For comparison of two such bands, equality of their algebras suffices without a topology.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L418")[Paper.T85] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FieldNet.lean#L24")[time\_slice] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FieldNet.lean#L41")[equality\_algebra] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FieldConservation.lean#L19")[field\_costs]]

#pagebreak()

#head("41.5")[Linearized gravity on flat spacetime] <sec-41-5>

On a flat four-dimensional background take $gamma = "diag" \( - 1 \, 1 \, 1 \, 1 \)$. Describe perturbations by a trace-reversed symmetric tensor $h$. The calculation needs only four commuting real-linear partial derivatives. Use $gamma$ to raise and lower indices and $square.stroked = partial^mu partial_mu$.

#numbered("415", [$ \( D h \)_nu = partial^mu h_(mu nu) \, quad \( T w \)_(mu nu) = partial_mu w_nu + partial_nu w_mu - gamma_(mu nu) partial^alpha w_alpha . $]) <eq-415>

#numbered("416", [$ P h = square.stroked h - T D h \, #h(1.4em) D T w = square.stroked w \, #h(1.4em) P + T D = square.stroked . $]) <eq-416>

In the second identity $partial^mu partial_nu w_mu$ cancels $partial_nu partial^alpha w_alpha$. Commutation of derivatives gives $D square.stroked = square.stroked D$ and $square.stroked T = T square.stroked$ term by term. Consequently,

#numbered("417", [$ D P = D square.stroked - D T D = 0 \, #h(1.4em) P T = square.stroked T - T D T = 0 . $]) <eq-417>

These differential identities concern the flat background. Covariant derivatives on curved backgrounds generally fail to commute, so direct substitution misses curvature terms. The expanding model in §42 starts from a separate tensor-mode action.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FlatEinstein.lean#L67")[subsidiary\_wave] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FlatEinstein.lean#L100")[linear\_bianchi] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FlatEinstein.lean#L108")[fixed\_wave] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FlatEinstein.lean#L118")[pure\_gauge]]

#pagebreak()

#head("41.6")[The constrained gravitational field] <sec-41-6>

#claim[#strong[Theorem 86. Band conservation for linearized gravity.] Realize the operators of §41.5 locally on regular fields. Assume the wave data below on both sides, regular splicing, the on-shell relation of §41.4, dense generation and continuity of both costs. Then $P T = 0$ and each such band recovers the two-input gain, every integrated total and $K$ of the full algebra.]

Require additive tensor and vector realizations compatible with $P \, D \, T$, with injective vector realization. Regular fields are images of symmetric tensors. For every compactly supported regular $f$ and each cutoff $alpha$ there are symmetric $h$ and a set $K$ such that

#numbered("418", [$ square.stroked h = f \, quad "supp" h subset.eq K \, quad K inter "supp" alpha in cal(K) \( M \) . $]) <eq-418>

Require also that homogeneous vector waves supported in the same $K$ vanish. The identity $D T = square.stroked$ and injectivity give auxiliary uniqueness. Now $P + T D = square.stroked$ and $D P = 0$ permit the construction in §§41.2--41.4. This proves the theorem.

Existence and support uniqueness for Green operators can be checked separately in suitable globally hyperbolic problems #basecite("15") #basecite("16"). Sections 45.3--45.6 derive the generator relation from integration by parts. We do not construct these operators from manifold geometry or quantize the full nonlinear metric.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L441")[Paper.T86] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GravitySystem.lean#L119")[gravity\_band] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GravitySystem.lean#L107")[from\_waves] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GreenCut.lean#L139")[green\_representative]]

#pagebreak()

#head("42")[Infinitely many modes on an expanding spacetime] <sec-42>

Use conformal time $tau$ and scale factor $a \( tau \)$ on a spatially flat Friedmann--Lemaître--Robertson--Walker background. Fix a compact interval $J = \[ l \, h \]$ with $a$ continuous and strictly positive. Start with a reduced action for real modes. For each label $i$ give a constant $lambda_i$ and a continuous real potential $V_i$.

#numbered("419", [$ L_i = a^2 / 2 \( \( q'_i \)^2 - \( lambda_i + V_i \) q_i^2 \) \, #h(1.4em) p_i = a^2 q'_i . $]) <eq-419>

Set $r = a^(- 2)$ and $k_i = a^2 \( lambda_i + V_i \)$. The Legendre transform and its partial derivatives give

#numbered("420", [$ cal(H)_i = 1 / 2 \( r p_i^2 + k_i q_i^2 \) \, #h(1.4em) q'_i = r p_i \, quad p'_i = - k_i q_i . $]) <eq-420>

Where $a$ is differentiable, elimination of $p_i$ gives

#numbered("421", [$ q''_i + 2 \( a' \/ a \) q'_i + \( lambda_i + V_i \) q_i = 0 . $]) <eq-421>

For example, minimally coupled free scalar modes use $V_i = m^2 a^2$. Source-free transverse traceless tensor modes use $V_i = 0$. The second variation of the Einstein action, tensor reduction and harmonic expansion enter as model input #basecite("18"). The Lean derivation starts with the reduced Lagrangian above.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FLRWModes.lean#L23")[legendre] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/HamiltonMode.lean#L27")[hamilton\_eq] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FLRWModes.lean#L41")[friction] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L463")[Paper.T87]]

#pagebreak()

#head("42.1")[From local existence to the entire interval] <sec-42-1>

First consider $z' = A \( tau \) z$ in a real Banach space. Assume the bounded linear operator $A$ is continuous in operator norm on $J$. Compactness supplies $K > 0$ with $parallel A \( tau \) parallel lt.eq K$ throughout. For arbitrary data $x$ at the left end of a subinterval put

#numbered("422", [$ R = parallel x parallel + 1 \, #h(1.4em) L = 2 K R \, #h(1.4em) delta = \( 2 K \)^(- 1) . $]) <eq-422>

In the closed ball of radius $R$ about $x$ one has $parallel z parallel lt.eq 2 R$. The vector field is bounded by $L$ and has Lipschitz constant at most $K$. On intervals of length at most $delta$, $L delta = R$ gives the Picard--Lindelöf existence bound.

#sub[The equation at junctions]

Use the right endpoint value of one piece as initial data for the next. The two one-sided derivatives at the junction equal $A \( tau \) z \( tau \)$, so the glued function solves the equation on the union. Finitely many pieces cover $J$. At the endpoints derivatives are taken within the interval.

Apply this to $A_i \( q \, p \) = \( r p \, - k_i q \)$ for each mode. Each mode has its own bound and partition. What matters is existence on the entire interval for each mode, without a uniform bound on all $K_i$.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/LinearSlab.lean#L13")[linear\_steps] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PatchFlow.lean#L15")[Slab.glue] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PatchFlow.lean#L65")[across] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/HamiltonMode.lean#L44")[cauchy]]

#pagebreak()

#head("42.2")[An explicit inverse from the symplectic form] <sec-42-2>

For solutions $u \, v$ in the same mode put $\[ u \, v \] = u_q v_p - u_p v_q$. Differentiating with the canonical equations gives

#numbered("423", [$ \[ u \, v \]' = r u_p v_p - k_i u_q v_q + k_i u_q v_q - r u_p v_p = 0 . $]) <eq-423>

Take $u \( l \) = \( 1 \, 0 \)$ and $v \( l \) = \( 0 \, 1 \)$. Then $\[ u \, v \] = 1$ throughout. Define linear maps

#numbered("424", [$ F_tau \( x \) = x_q u \( tau \) + x_p v \( tau \) \, #h(1.4em) B_tau \( y \) = \( \[ y \, v \( tau \) \] \, \[ u \( tau \) \, y \] \) . $]) <eq-424>

Expanding determinants gives three identities below. The two brackets of any solution $z$ against this basis are constant, so $B_tau z \( tau \) = z \( l \)$. Applying $F_tau$ gives uniqueness.

#numbered("425", [$ B_tau F_tau = F_tau B_tau = 1 \, #h(1.4em) \[ F_tau x \, F_tau y \] = \[ x \, y \] . $]) <eq-425>

For data $x$ at any $sigma in J$, the full solution is $tau mapsto F_tau B_sigma x$. This inverse comes from the differential equation. A symplectic transformation alone does not supply a unitary implementer in an infinite-dimensional quantum representation.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/HamiltonMode.lean#L59")[wronskian] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/CanonicalFlow.lean#L52")[area] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/CanonicalFlow.lean#L61")[reconstruction] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/CanonicalFlow.lean#L79")[Slab.determined]]

#pagebreak()

#head("42.3")[The Cauchy problem without a common ultraviolet cutoff] <sec-42-3>

Let $I$ be any index set. Use the algebraic direct sum of canonical planes for phase space. Each label has finite support, while the experiment can involve arbitrarily many modes and unbounded frequencies.

#numbered("426", [$ cal(P) = xor.big_(i in I) bb(R)^2 \, #h(1.4em) Omega \( x \, y \) = sum_(i in I) \[ x_i \, y_i \] . $]) <eq-426>

The form is bilinear and alternating. A nonzero coordinate pairs nontrivially with a vector supported at that coordinate, proving nondegeneracy. Take the modewise sums $upright(bold(F))_tau \, upright(bold(B))_tau$. Zero data remain zero, preserving finite support.

#numbered("427", [$ upright(bold(B))_tau = upright(bold(F))_tau^(- 1) \, #h(1.4em) Omega \( upright(bold(F))_tau x \, upright(bold(F))_tau y \) = Omega \( x \, y \) . $]) <eq-427>

#claim[#strong[Theorem 87. Cauchy problem on the whole interval.] Under the continuity and positivity conditions of §42, for every $sigma in J$ and $x in cal(P)$ there is a unique modewise solution with value $x$ at $sigma$. Uniqueness is on $J$.]

Take $z \( tau \) = upright(bold(F))_tau upright(bold(B))_sigma x$. Section 42.2 proves the equation and the specified data in every coordinate. Another solution agrees in every coordinate and hence as a finitely supported function.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L463")[Paper.T87] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ModeSpace.lean#L62")[nondegenerate] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SlabDynamics.lean#L31")[canonical] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SlabDynamics.lean#L35")[canonical\_back] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SlabDynamics.lean#L56")[cauchy\_data]]

#pagebreak()

#head("42.4")[Cosmological conservation on a field algebra] <sec-42-4>

Let $W_tau \( x \)$ be slice-labelled generators in one solution algebra. Identify labels propagated along the same classical solution, requiring for each solution $z$ that

#numbered("428", [$ W_tau \( z \( tau \) \) = W_l \( z \( l \) \) \, #h(1.4em) cal(B)_tau = "alg"^(*) \( C union W_tau \( cal(P) \) \) . $]) <eq-428>

#claim[#strong[Theorem 88. Conservation for the complete mode system.] Under Theorem 87 and the solution relation above, any fixed pair of inputs on the solution algebra yields the same gains, all prior totals, $K$ and the unique spectral measure of Theorem 80 on every slice.]

Proof. For any label $x$ at $tau$, Theorem 87 constructs a solution through it. Its generator therefore belongs to the initial range. Arbitrary initial data give the opposite inclusion. Hence

#numbered("429", [$ W_tau \( cal(P) \) = W_l \( cal(P) \) \, #h(1.4em) cal(B)_tau = cal(B)_l \, #h(1.4em) mu_tau = mu_l . $]) <eq-429>

The identity reduces the optimizations to one decision set. It does not require $W_tau \( x \) = W_l \( x \)$ at a fixed label or postulate a global unitary group acting on the pair.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L478")[Paper.T88] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SlabDynamics.lean#L76")[slice\_range] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/CosmicField.lean#L21")[equal\_sector] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SlabDynamics.lean#L70")[local\_relation]]

#pagebreak()

#head("42.5")[When is the result global?] <sec-42-5>

#claim[#strong[Theorem 89. Extension to a specified full algebra.] Retain Theorem 88. Suppose the real star algebra generated on the initial slice is dense in an ambient algebra in a topology making the two costs continuous. Every slice then has the same gains, all integrated totals and $K$ as the ambient algebra.]

Proof. The range argument in Theorem 88 identifies the generated algebras. Continuity gives simultaneous approximation of the two costs of each ambient decision. Inclusion supplies the other direction of simulation and proves the equalities.

#sub[Roles of dynamics and of the comparison]

The equations provide two-way determination of slice data. The quantization rule identifies labels for the same solution. Inputs come from a common pair of preparations on solutions. The proof uses all three steps. Choosing an instantaneous vacuum anew at each time may fail to give pullbacks of one $eta$.

The next section constructs a realization from scratch and proves coexistence with failure of unitary implementation in that representation. Section 44 then gives an extension without operator-norm density.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L499")[Paper.T89] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/CosmicField.lean#L44")[cosmic\_complete] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L243")[Paper.T78] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperClosure.lean#L11")[Paper.T95]]

#pagebreak()

#head("43")[A quantum field in an expanding universe] <sec-43>

Take any mode set $I$ and positive widths $d_i$. Start with a Gaussian representation on the initial slice. Write $upright(i)$ for the imaginary unit and take the complex inner product linear in the second argument. For $x = \( q_i \, p_i \)_i in cal(P)$ set

#numbered("430", [$ z_i \( x \) = d_i q_i + upright(i) thin p_i \/ \( 2 d_i \) \, #h(1.4em) N \( x \) = sum_i \| z_i \( x \) \|^2 . $]) <eq-430>

Label supports make the following sums finite. Taking real and imaginary parts gives

#numbered("431", [$ g \( x \, y \) = sum_i overline(z_i \( x \)) z_i \( y \) = frac(N \( x \) + N \( y \) - N \( y - x \), 2) + upright(i) / 2 Omega \( x \, y \) . $]) <eq-431>

Write $A \( x \) = e^(- N \( x \) \/ 2)$. Define the proposed coherent-vector inner product by

#numbered("432", [$ cal(K) \( x \, y \) = A \( y - x \) e^(upright(i) Omega \( x \, y \) \/ 2) = overline(A \( x \)) A \( y \) e^(g \( x \, y \)) . $]) <eq-432>

Here $N$ is the quadratic form of the chosen representation. Symplectic evolution preserves $Omega$ and may change $N$. This distinction lets us test conservation and unitary implementation separately.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L518")[Paper.T90] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L532")[Paper.T91] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L571")[Paper.T92\_field] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L604")[Paper.T94] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperClosure.lean#L26")[Paper.T96]]

#pagebreak()

#head("43.1")[Positivity of the Gaussian kernel] <sec-43-1>

Given finitely many labels $S$ and complex coefficients $c_x$, take $M$ to be the finite union of their supports. Consider the forms of the entrywise powers

#numbered("433", [$ Q_n \( c \) = sum_(x \, y in S) overline(c_x) c_y thin g \( x \, y \)^n \, #h(1.4em) Q_0 \( c \) = lr(|sum_x c_x|)^2 . $]) <eq-433>

Expand one extra factor $g$, interchange the finite sums and obtain the recursion

#numbered("434", [$ Q_(n + 1) \( c \) = sum_(i in M) Q_n \( \( c_x z_i \( x \) \)_(x in S) \) . $]) <eq-434>

The complex exponential series converges entrywise and can be interchanged with a finite quadratic sum. The coefficients $1 \/ n !$ are nonnegative, and the limiting real part stays nonnegative. Hermitian symmetry makes the form real. Multiplying the coefficients by $A \( x \)$ gives

#numbered("435", [$ sum_(x \, y in S) overline(c_x) c_y cal(K) \( x \, y \) = sum_(n = 0)^oo frac(Q_n \( c A \), n !) gt.eq 0 . $]) <eq-435>

We can now use the kernel on finite formal sums. The separated completion identifies zero-norm vectors, so strict positive definiteness of the Gram matrices is unnecessary.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GramPositive.lean#L19")[gram\_power] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GramPositive.lean#L44")[exp\_gram] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GaussianKernel.lean#L68")[Coherent.positive] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GaussianKernel.lean#L58")[Coherent.factor]]

#pagebreak()

#head("43.2")[Hilbert completion and the Weyl relations] <sec-43-2>

#claim[#strong[Theorem 90. Gaussian realization.] For any positive widths there exist a complex Hilbert space $cal(H)$, a total family of unit vectors $e_x$ with overlap $cal(K)$ and Weyl operators $W \( u \)$ acting as follows. Totality means density of the linear span.]

#numbered("436", [$ W \( u \) e_x = e^(- upright(i) Omega \( u \, x \) \/ 2) thin e_(u + x) . $]) <eq-436>

Use the kernel to define a semi-inner product on finite formal sums $sum_x c_x e_x$. Cancellation of phases gives

#numbered("437", [$ chevron.l W \( u \) e_x \, W \( u \) e_y chevron.r = cal(K) \( x \, y \) . $]) <eq-437>

These maps preserve the null space and extend continuously to the separated completion. Apply the action twice to each $e_x$, use bilinearity of $Omega$ and extend by density to obtain

#numbered("438", [$ W \( 0 \) = 1 \, quad W \( u \) W \( v \) = e^(- upright(i) Omega \( u \, v \) \/ 2) W \( u + v \) \, quad W \( u \)^(*) = W \( - u \) . $]) <eq-438>

With $x = 0$ we see that $e_0$ is cyclic and $chevron.l e_0 \, W \( u \) e_0 chevron.r = A \( u \)$ is the vacuum expectation.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L518")[Paper.T90] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/KetSpace.lean#L45")[ket\_pair] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/KetSpace.lean#L63")[isometry] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/WeylRelations.lean#L39")[canonical\_relations]]

#pagebreak()

#head("43.3")[Regularity and infinite dimension] <sec-43-3>

Fix $x \, y$. Since $N \( r x \) = r^2 N \( x \)$, the kernel gives $chevron.l e_(r x + y) \, e_(s x + y) chevron.r arrow.r 1$ as $s arrow.r r$. Squared distance between unit vectors is two minus twice the real overlap. Hence coherent vectors are continuous along lines. Including the phase gives continuity of $W \( r x \) v$ for finite coherent sums $v$.

#numbered("439", [$ parallel W \( r x \) v - W \( r x \) v_n parallel = parallel v - v_n parallel . $]) <eq-439>

This gives Weyl regularity, namely strong continuity of $r mapsto W \( r x \)$. Take a label $k_j \( b \)$ supported on the momentum of mode $j$ only. Set

#numbered("440", [$ k_j \( b \)_j = \( 0 \, 2 d_j b \) \, quad g_b = e^(- b^2 \/ 2) \, quad f_j = e_(k_j \( 1 \)) - g_1 e_0 . $]) <eq-440>

Different indices give disjoint supports and zero symplectic pairing. Their overlap factors as a product of two amplitudes. Therefore

#numbered("441", [$ chevron.l f_j \, f_k chevron.r = 0 quad \( j eq.not k \) \, #h(1.4em) f_j eq.not 0 . $]) <eq-441>

The diagonal calculation gives $parallel f_j parallel^2 = 1 - e^(- 1) > 0$. For infinite $I$ this produces infinitely many pairwise orthogonal nonzero vectors. The constructed space is therefore infinite dimensional.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RegularWeyl.lean#L29")[ket\_line] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RegularWeyl.lean#L46")[Weyl\_on\_span] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/RegularWeyl.lean#L58")[strong] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/InfiniteField.lean#L34")[Coherent.independent] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/InfiniteField.lean#L46")[unbounded\_dimension]]

#pagebreak()

#head("43.4")[A direct obstruction to implementation] <sec-43-4>

For finite linear combinations $v \, w$ of coherent vectors, $k_j \( b \)$ is disjoint from all the relevant supports outside a finite set of indices. The kernel and Weyl action give

#numbered("442", [$ chevron.l v \, W \( k_j \( b \) \) w chevron.r = g_b chevron.l v \, w chevron.r #h(1.4em) \( j in.not F_(v \, w) \, med \| F_(v \, w) \| < oo \) . $]) <eq-442>

We need the following consequence. If $chevron.l v \, W \( k_j \( b \) \) v chevron.r = z$ for infinitely many $j$ for some $v in cal(H)$, then $z = g_b parallel v parallel^2$. For any finite sum $w$ choose one such $j$ outside its exceptional set. Unitarity and Cauchy--Schwarz give

#numbered("443", [$ lr(|z - g_b parallel w parallel^2|) lt.eq parallel v - w parallel \( parallel v parallel + parallel w parallel \) . $]) <eq-443>

#claim[#strong[Theorem 91. An isometric obstruction.] For $b > 1$ there is no complex-linear isometry $U$ for which the next identity holds for infinitely many $j$.]

#numbered("444", [$ W \( k_j \( b \) \) U e_0 = U W \( k_j \( 1 \) \) e_0 . $]) <eq-444>

Otherwise take $v = U e_0$. The preceding consequence gives $g_1 = g_b$, contradicting $b > 1$.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L532")[Paper.T91] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FiniteExcitation.lean#L53")[finite\_coeff] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/NoImplementer.lean#L23")[tail\_frequent] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/NoImplementer.lean#L55")[no\_spatial\_unitary]]

#pagebreak()

#head("43.5")[Radiation background and integer-frequency solutions] <sec-43-5>

#claim[#strong[Theorem 92. Expansion and nonimplementability.] Take $J = \[ 0 \, 2 pi \]$, $a \( tau \) = 1 + tau$, $kappa > 0$ and zero cosmological constant. The following background satisfies the reduced flat radiation equations. For $V_i = 0$, if infinitely many $lambda_i$ are squares of positive integers, the original slice labels on the next page have no common unitary implementer in the Gaussian representation of Theorem 90, and Theorem 88 holds.]

#numbered("445", [$ rho = frac(3, kappa a^4) \, #h(1.4em) P = rho / 3 \, #h(1.4em) cal(H) = a' / a . $]) <eq-445>

#numbered("446", [$ 3 cal(H)^2 = kappa a^2 rho \, quad 2 a'' \/ a - cal(H)^2 = - kappa a^2 P \, quad rho' = - 3 cal(H) \( rho + P \) . $]) <eq-446>

When $lambda_i = n^2$ with positive integer $n$, the exact solution starting at $\( q \, p \) = \( 0 \, m \)$ is

#numbered("447", [$ q = frac(m sin \( n tau \), n a) \, #h(1.4em) p = m (a cos \( n tau \) - frac(sin \( n tau \), n)) . $]) <eq-447>

Differentiation gives $a^2 q' = p$ and $p' = - a^2 n^2 q$. At the endpoint the sine vanishes and the cosine is one. Uniqueness gives $upright(bold(F))_(2 pi) \( 0 \, m \) = \( 0 \, b m \)$ on these modes with $b = 1 + 2 pi > 1$.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L543")[Paper.T92] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L559")[Paper.T92\_response] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Radiation.lean#L37")[pulse\_mode] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Radiation.lean#L46")[endpoint]]

#pagebreak()

#head("43.6")[Unitary implementation at unchanged labels] <sec-43-6>

In the representation of Theorem 90 define

#numbered("448", [$ W_tau \( x \) = W \( upright(bold(B))_tau x \) \, #h(1.4em) W_tau \( upright(bold(F))_tau x \) = W \( x \) = W_0 \( x \) . $]) <eq-448>

Reconstruction makes $W_tau \( z \( tau \) \)$ constant along every solution $z$. Symplecticity of the inverse gives the same Weyl relations on each slice. Theorem 88 proves conservation for any common pair of inputs. Now suppose a unitary $U$ satisfied

#numbered("449", [$ W_(2 pi) \( x \) U = U W_0 \( x \) #h(1.4em) \( x in cal(P) \) . $]) <eq-449>

Substitute $x = upright(bold(F))_(2 pi) y$ and rearrange to get

#numbered("450", [$ W \( upright(bold(F))_(2 pi) y \) U^(- 1) = U^(- 1) W \( y \) . $]) <eq-450>

Apply Theorem 91 on the vacuum to get a contradiction. The Gaussian representation and the unrescaled canonical variables are fixed. Changing the field variables, complex structure or representation requires a new implementation analysis.

#cap[This excludes spatial implementation of the specified label change. It gives no general verdict on unitarity in quantum gravity.]

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L571")[Paper.T92\_field] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ExpandingWeyl.lean#L44")[label\_CCR] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ExpandingWeyl.lean#L35")[label\_law] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ExpandingWeyl.lean#L54")[Radiation.impossible] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ExpandingWeyl.lean#L17")[dilation]]

#pagebreak()

#head("43.7")[Choosing a positive finite experiment] <sec-43-7>

#claim[#strong[Theorem 93. A half-bit bound.] In a real linear decision space containing the unit, suppose some $Y$ gives $omega \( Y \) eq.not sigma \( Y \)$. Take $eta = \( 3 omega + sigma \) \/ 4$. Every interior gain is positive and satisfies the following bounds.]

#numbered("451", [$ 0 < G_(omega \, eta) \( t \) lt.eq frac(t, 2 \( 1 + t \)) \, #h(1.4em) 0 < K_(omega \, eta) lt.eq frac(ln 2, 2) . $]) <eq-451>

If the gain vanished, the constant $Z = t 1$ would be optimal. The residual along $Y$ is $t \( 1 - t \) \( omega \( Y \) - eta \( Y \) \) eq.not 0$, contradicting the line test of §37.5. Integration of the continuous positive gain is strictly positive.

First take $beta = \( omega + sigma \) \/ 2$. Using $omega \( X \)^2 lt.eq omega \( X^(*) X \)$ with $u = omega \( Z \)$ gives

#numbered("452", [$ R_t^(omega \, beta) \( Z \) gt.eq t \( 1 - u \)^2 + \( 1 - t \) u^2 \/ 2 gt.eq frac(t \( 1 - t \), 1 + t) . $]) <eq-452>

Hence $G_(omega \, beta) lt.eq t \/ \( 1 + t \)$. Mix the reference equally with $omega$ again. For identical inputs risk is at least $t \( 1 - t \)$. The mixed infimum is at least the mean of the two infima, so the gain is at most half the previous gain. Integration yields the bound.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L592")[Paper.T93] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FiniteSignal.lean#L35")[finite\_signal] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/MixedReference.lean#L21")[prior\_positive] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/HalfBit.lean#L40")[dilute\_total]]

#pagebreak()

#head("43.8")[Two tensor polarizations at each nonzero wave vector] <sec-43-8>

Use a flat three-torus of period $2 pi$ in each direction. Wave vectors are $k in bb(Z)^3 \\ { 0 }$ with $lambda_k = \| k \|^2$. For a pair ${ k \, - k }$ one label denotes a cosine and the other a sine. Homogeneous tensor modes are omitted.

On real symmetric three by three matrices consider the following linear map. Its kernel imposes transversality and zero trace.

#numbered("453", [$ cal(L)_k \( H \) = \( H k \, "tr" H \) in bb(R)^3 times bb(R) . $]) <eq-453>

For prescribed $\( x \, s \)$ let $N = k^top k > 0$ and $D = x^top k$. The following symmetric matrix is a preimage.

#numbered("454", [$ H = frac(x k^top + k x^top, N) - frac(D k k^top, N^2) + frac(s - D \/ N, 2) (1 - frac(k k^top, N)) . $]) <eq-454>

The first two terms together send $k$ to $x$ and have trace $D \/ N$. Thus the rank is four and the nullity is $6 - 4 = 2$. This supplies two independent real polarization coordinates. Absorb the reduced tensor action's constant into mode normalization and use §42 with $V_i = 0$.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L626")[Paper.T94\_tensor] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TensorTrace.lean#L32")[onto] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TensorTorus.lean#L17")[positive\_freq] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TensorTorus.lean#L39")[band]]

#pagebreak()

#head("43.9")[Four conclusions in a single model] <sec-43-9>

Labels pair nonzero lattice vectors with two polarizations. Fix $d_i = sqrt(sqrt(lambda_i) \/ 2)$. Choose the first polarization $j$ at $\( 1 \, 0 \, 0 \)$ and take the vacuum $e_0$ and displaced vector $e_v$ for $omega \, sigma$. Use $eta = \( 3 omega + sigma \) \/ 4$.

#numbered("455", [$ v_j = \( pi \/ \( 2 d_j \) \, 0 \) \, quad v_i = 0 med \( i eq.not j \) \, quad Omega \( v \, k_j \( 1 \) \) = pi . $]) <eq-455>

#numbered("456", [$ Y = W \( k_j \( 1 \) \) \, #h(1.4em) omega \( Y \) = e^(- 1 \/ 2) \, #h(1.4em) sigma \( Y \) = - e^(- 1 \/ 2) . $]) <eq-456>

#claim[#strong[Theorem 94. Radiation on the torus.] For any $kappa > 0$ the background equations of §43.5 hold and each nonzero wave vector has two tensor polarizations. There is an infinite-dimensional regular Weyl representation without a unitary implementing the endpoint change of the original labels. In it the stated pair satisfies the conservation of Theorem 88 and the positive finite bound of Theorem 93 on every slice.]

Proof. The vectors $\( n \, 0 \, 0 \)$, $n = 1 \, 2 \, dots.h$, provide infinitely many resonances. Theorems 87 and 90 construct the solutions and representation. Section 43.3 proves regularity and infinite dimension. Theorem 92 excludes implementation. The display supplies the distinguishing decision of Theorem 93.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L604")[Paper.T94] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PhysicalSector.lean#L17")[regular\_infinite] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TensorTorus.lean#L75")[Torus.witness] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GaussianSignal.lean#L45")[signal] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/GaussianSignal.lean#L26")[opposite\_value]]

#pagebreak()

#head("44")[From field generators to a von Neumann algebra] <sec-44>

Field measurements often use a closure of the generator algebra. Since the reading uses an infimum over all allowed decisions, enlarging the algebra could improve the gain. We prove invariance under passage to the bicommutant for an explicit class of states.

Let $H$ be any complex Hilbert space and $S subset B \( H \)$ a unital complex star subalgebra. A prime denotes the commutant in all bounded operators. Set $M = S''$. Take two inputs of Definition 10 on $B \( H \)$, implemented by square-summable families $x = \( x_i \)_(i in I)$ and $y = \( y_j \)_(j in J)$ in this sense.

#numbered("457", [$ omega \( L^(*) L \) = sum_i parallel L x_i parallel^2 \, #h(1.4em) eta \( L^(*) L \) = sum_j parallel L y_j parallel^2 #h(1.4em) \( L in B \( H \) \) . $]) <eq-457>

#claim[#strong[Theorem 95. Invariance under closure.] The algebra $M$ is the smallest von Neumann algebra containing $S$. For each decision in $M$ a single decision in $S$ can approximate both costs to any prescribed accuracy. Consequently]

#numbered("458", [$ G_S \( s \) = G_M \( s \) med \( 0 < s < 1 \) \, quad I_nu \( S \) = I_nu \( M \) med \( forall nu \) \, quad K_S = K_M . $]) <eq-458>

Proof. Taking commutants reverses inclusion and $S subset.eq S''$, so $S''' = S'$. Hence $M = M''$ and $M subset.eq N$ whenever $S subset.eq N = N''$. We now prove the cost approximation.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperClosure.lean#L11")[Paper.T95] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/NormalCosts.lean#L31")[sub\_generated] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ClosedField.lean#L12")[smallest] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/NormalCosts.lean#L19")[generated\_eq] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/NormalVectors.lean#L21")[implements\_iff]]

#pagebreak()

#head("44.1")[Testing a square-summable family at once] <sec-44-1>

Let $L^(\( I \))$ act coordinatewise on $H_I = ell^2 \( I \, H \)$. It is bounded and lifting respects adjoints. Write $iota_j$ for insertion into coordinate $j$ and $pi_i$ for projection onto coordinate $i$.

#numbered("459", [$ parallel L^(\( I \)) x parallel^2 lt.eq parallel L parallel^2 parallel x parallel^2 \, #h(1.4em) P_(i j) = pi_i P iota_j quad \( P in B \( H_I \) \) . $]) <eq-459>

#numbered("460", [$ P L^(\( I \)) = L^(\( I \)) P arrow.l.r.double forall i \, j \, quad P_(i j) L = L P_(i j) . $]) <eq-460>

If $P$ commutes with every lift from $S$, then all $P_(i j)$ lie in $S'$. Given $T in S''$, it commutes with each $P_(i j)$. The converse implication gives commutation of $P$ with $T^(\( I \))$.

Let $P$ be the orthogonal projection onto the following closed subspace. Its range is invariant under the lifts of $L in S$ and their adjoints because $S$ is closed under multiplication and adjoints. The orthogonal complement is invariant too, giving the required commutation.

#numbered("461", [$ K_x = overline({ L^(\( I \)) x : L in S }) \, #h(1.4em) T^(\( I \)) x = T^(\( I \)) P x = P T^(\( I \)) x in K_x . $]) <eq-461>

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/OperatorMatrices.lean#L59")[amplify\_commutation] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/JointOrbit.lean#L55")[joint\_approximation] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/JointOrbit.lean#L41")[Amplify.commutes] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/Amplification.lean#L56")[lift\_at]]

#pagebreak()

#head("44.2")[A decision and its adjoint together] <sec-44-2>

The false-alarm cost uses $L L^(*)$, so we also need to approximate $L^(*)$. Separate approximations using different operators would leave a gap. Regard $H_I$ as a real Hilbert space. For binary selectors $b_i$ define a real-linear test.

#numbered("462", [$ F_x \( L \)_i = cases(delim: "{", L x_i & b_i = 1 \,, L^(*) x_i & b_i = 0 .) $]) <eq-462>

Take $z$ orthogonal to $F_x \( S \)$. Set $\( u_i \, v_i \) = \( x_i \, z_i \)$ when $b_i = 1$ and $\( z_i \, x_i \)$ otherwise. Conjugation preserves real parts, so summing over coordinates gives

#numbered("463", [$ chevron.l F_x \( L \) \, z chevron.r_(bb(R)) = chevron.l L^(\( I \)) u \, v chevron.r_(bb(R)) . $]) <eq-463>

The right side vanishes for $L in S$. Apply §44.1 to $u$ and use continuity of the inner product to get zero also at $T in S''$. Thus $F_x \( T \)$ belongs to the double real orthogonal complement of $F_x \( S \)$.

#numbered("464", [$ F_x \( T \) in F_x \( S \)^(perp perp) = overline(F_x \( S \)) . $]) <eq-464>

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/StrongStar.lean#L67")[double\_approximation] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/StrongStar.lean#L58")[Amplify.pairing] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/StrongStar.lean#L47")[tests\_at] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/StrongStar.lean#L53")[real\_sum]]

#pagebreak()

#head("44.3")[Two-way simulation and equality at closure] <sec-44-3>

Use the disjoint union of $I$ and $J$, with $x$ and selector one on the first part, $y$ and selector zero on the second. Restriction to each set of coordinates is continuous. Section 44.2 now gives

#numbered("465", [$ \( T^(\( I \)) x \, \( T^(*) \)^(\( J \)) y \) in overline({ \( L^(\( I \)) x \, \( L^(*) \)^(\( J \)) y \) : L in S }) . $]) <eq-465>

For a vector pair $\( u \, v \)$ on either side, implementation writes the two costs as continuous functions.

#numbered("466", [$ m = parallel x - u parallel^2 \, #h(1.4em) a = parallel v parallel^2 . $]) <eq-466>

For any $epsilon > 0$ the open set where both costs lie within $epsilon$ of their targets contains the image of some $L in S$. Thus $M prec.curly.eq S$. Inclusion gives $S prec.curly.eq M$. Both contain all real scalar decisions, so two-way comparison proves Theorem 95.

#sub[Scope of the assumptions]

The proof requires no norm density of operators, separability or optimal decision. We assume the two vector implementations directly. For inputs given only on an abstract algebra one must check this condition in the chosen representation.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PairedTest.lean#L51")[Amplify.simultaneous] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/NormalCosts.lean#L40")[realizes] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/NormalCosts.lean#L51")[normal\_recovery] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/NormalCosts.lean#L71")[same\_information] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperClosure.lean#L11")[Paper.T95]]

#pagebreak()

#head("44.4")[Verifying the states on the field algebra] <sec-44-4>

For a unit vector $v$ use the real reading $omega_v \( L \) = "Re" chevron.l v \, L v chevron.r$. A singleton and a pair suffice to implement the inputs of §43.9. The two vectors need not be orthogonal.

#numbered("467", [$ omega_v \( L^(*) L \) = parallel L v parallel^2 \, quad x = \( v \) \, quad y = \( sqrt(3 \/ 4) thin v \, med w \/ 2 \) \, quad parallel w parallel = 1 . $]) <eq-467>

Let $W_tau$ be the solution readout of Theorem 88. Upon adjoining $i 1$ to the common set, the real star algebra is closed under complex scalars. Indeed $z 1 = \( "Re" z \) 1 + \( "Im" z \) i 1$, so viewing it as a complex star algebra preserves its underlying decisions.

#numbered("468", [$ S_tau = "alg"_(bb(C))^(*) { 1 \, W_tau \( f \) : f in cal(P) } \, #h(1.4em) M_tau = S''_tau . $]) <eq-468>

Two-sided extension of solutions gives $S_l = S_tau$. Apply Theorem 95. For any implemented pair and any background allowed in §42 we obtain

#numbered("469", [$ G_(S_l) = G_(M_tau) \, #h(1.4em) I_nu \( S_l \) = I_nu \( M_tau \) \, #h(1.4em) K_(S_l) = K_(M_tau) . $]) <eq-469>

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/NormalVectors.lean#L31")[vector\_square] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/NormalVectors.lean#L38")[pure\_test] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/NormalVectors.lean#L44")[mixed\_test] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ClosedField.lean#L12")[smallest] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ClosedField.lean#L43")[von\_neumann\_field]]

#pagebreak()

#head("44.5")[The expanding example after closure] <sec-44-5>

#claim[#strong[Theorem 96. Conservation in the same infinite-dimensional representation.] There exist a regular representation, solutions and inputs as in Theorem 94 giving both the conclusions of §43.9 and the following closed-algebra statements. For every $tau in \[ 0 \, 2 pi \]$,]

#numbered("470", [$ G_(M_tau) = G_(M_0) \, quad I_nu \( M_tau \) = I_nu \( M_0 \) med \( forall nu \) \, quad K_(M_tau) = K_(M_0) . $]) <eq-470>

#numbered("471", [$ 0 < G_(M_tau) \( s \) lt.eq frac(s, 2 \( 1 + s \)) quad \( 0 < s < 1 \) \, #h(1.4em) 0 < K_(M_tau) lt.eq frac(ln 2, 2) . $]) <eq-471>

Proof. Use the mode solutions $F$ and Gaussian family $G$ of Theorem 94. Substitute the vacuum and displaced vectors in §44.4 and apply its last identities at $tau$ and zero. The readings all agree with those of the initial algebra, giving the bounds and conservation. The obstruction at the endpoints still needs only the original Weyl operators.

The conclusion requires neither $M_tau = B \( H \)$ nor a prescribed form of time-dependent vacuum at every instant. Choosing an instantaneous vacuum afresh as reference requires a separate comparison with the original reference.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperClosure.lean#L26")[Paper.T96] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L604")[Paper.T94] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ClosedTorus.lean#L24")[closed\_signal] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PhysicalSector.lean#L17")[regular\_infinite] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L571")[Paper.T92\_field]]

#pagebreak()

#head("44.6")[A nonzero lower bound from one field probe] <sec-44-6>

#claim[#strong[Theorem 97. Explicit two-sided bounds.] In the model of Theorem 96 the following hold on every slice for either $D = S_tau$ or $D = M_tau$.]

#numbered("472", [$ frac(s \( 1 - s \), 4 e) lt.eq G_D \( s \) lt.eq frac(s, 3 + s) quad \( 0 < s < 1 \) \, #h(1.4em) frac(1, 8 e) lt.eq K_D lt.eq ln 4 / 3 . $]) <eq-472>

Proof. Let a unital real decision space contain a unitary probe $Y$. Put $Delta = omega \( Y \) - eta \( Y \)$ and $d = s \( 1 - s \) Delta$. As $Y^(*) Y = Y Y^(*) = 1$, the quadratic coefficient along $Y$ is one. Expanding risk around the scalar baseline gives

#numbered("473", [$ R_s \( s 1 + d Y \) = s \( 1 - s \) - 2 d^2 + d^2 \, #h(1.4em) G_D \( s \) gt.eq s \( 1 - s \) Delta^2 . $]) <eq-473>

For $Y$ from §43.9 we get $Delta = e^(- 1 \/ 2) \/ 2$. For any decision $Z$ set $u = omega \( Z \)$. Drop the nonnegative contribution from $sigma$ and use nonnegative variances for both squares.

#numbered("474", [$ R_s \( Z \) gt.eq s \( 1 - u \)^2 + 3 / 4 \( 1 - s \) u^2 gt.eq frac(3 s \( 1 - s \), 3 + s) . $]) <eq-474>

Take the infimum to get the upper bound on gain. Both bounds hold in $S_tau$ and pass to $M_tau$ by Theorem 95. Integration follows on the next page.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSignal.lean#L18")[Paper.T97] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ProbeAmplitude.lean#L12")[signal\_size] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SignalBounds.lean#L14")[probe\_lower] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SignalBounds.lean#L33")[reference\_upper] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/ProbeAmplitude.lean#L28")[signal\_interval]]

#pagebreak()

#head("44.7")[From the prior curve to total information] <sec-44-7>

The total $K_D$ is the area under $G_D \( s \) \/ s$ on the unit interval. The factor $s$ in the lower bound cancels the singular weight. Both endpoints lie outside the integration domain.

#numbered("475", [$ integral_0^1 frac(1 - s, 4 e) thin dif s = frac(1, 8 e) lt.eq K_D lt.eq integral_0^1 frac(d s, 3 + s) = ln 4 / 3 . $]) <eq-475>

#fig("figures/bounds.svg", alt:"Analytic envelopes for the prior integrand with the half-bit comparison")

#cap[Figure 10. The horizontal axis is the prior $s$. Shading shows the region allowed by the analytic bounds from a single probe and the reference weight. Dashes show the looser upper bound of Theorem 93.]

Divide by $ln 2$ to convert to bits. The two endpoints are approximately $0.06634223$ and $0.41503750$ bits. The theorem gives an interval. The plot assumes no optimizer and specifies no exact gain curve.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSignal.lean#L18")[Paper.T97] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SignalIntegral.lean#L45")[Cosmos.between] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SignalIntegral.lean#L30")[integral\_lower] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SignalIntegral.lean#L9")[log\_upper]]

#pagebreak()

#head("45")[Empirical scope and a gravity derivation] <sec-45>

#sub[Model implications and empirical evidence]

These theorems do not establish conservation for the observable universe or for our entire universe. Theorem 96 answers a more precise question. A model with a gravitational background, infinitely many quantum modes and no global unitary implementing the specified evolution can have a strictly positive finite total that is constant over a nonzero time interval.

There are two steps. The equations allow recovery of all solution labels from a complete slice, so the same tests can be performed on another slice. Both preparations transfer along this identification, preserving the two costs of each test together. Optimization and integration come afterwards.

#sub[What remains a physical input]

Specify the system boundary and the algebra of physical observations, treating gauge equivalence classes and boundary charges when constraints are present. Give a preparation rule for the actual and reference states. In infinite dimensions Theorem 76 blocks direct use of a maximally mixed reference on many algebras. Different references can give different numbers.

Finally establish data completeness or prove two-way cost simulation for that pair. Calling the system closed, citing energy conservation or writing local equations alone leaves transfer and completeness unverified. The noise example in Theorem 72 already shows loss under a valid injective forward evolution.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L49")[Paper.T71] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L243")[Paper.T78] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L359")[Paper.T82] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L387")[Paper.T84] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperClosure.lean#L26")[Paper.T96] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSignal.lean#L18")[Paper.T97]]

#pagebreak()

#head("45.1")[Three levels of gravitational conclusions] <sec-45-1>

#sub[Physical equivalence classes of classical spacetimes]

For a chosen family of general relativistic developments, geometric uniqueness of Cauchy evolution can identify a physical history, see #basecite("17"). Applying Theorem 84 also requires equivalence relations on data, embeddings and histories that give both fiber implications. The theorem constructs no Einstein development and makes no assertion of continuation through singularities.

#sub[Physical algebras in linear theory]

Theorems 85--86 derive time-band conclusions from one-sided solutions, support control, splicing, constraints and field-algebra relations. Component calculations with commuting derivatives give the operator identities in four flat dimensions. Green solutions and uniqueness on concrete regular function spaces are analytic inputs in an application.

#sub[Quantized tensor modes on an expanding background]

Starting with the reduced tensor action, Theorems 87--97 include solution existence and uniqueness, two polarizations, regular representation and quantitative conservation on the chosen interval. The background satisfies the reduced Friedmann equations. The tensor perturbations are linear, omitting backreaction, zero modes, general matter perturbations and quantized background geometry.

#cap[A universal law in full nonlinear quantum gravity remains open.]

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L387")[Paper.T84] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L418")[Paper.T85] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L441")[Paper.T86] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L463")[Paper.T87] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L478")[Paper.T88] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L543")[Paper.T92] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L626")[Paper.T94\_tensor] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperClosure.lean#L26")[Paper.T96]]

#pagebreak()

#head("45.2")[How to test a proposed conservation law] <sec-45-2>

#sub[From an observation window to the full system]

Suppose visible decisions $A$ form part of the complete decisions $B$. Inclusion gives $A prec.curly.eq B$. An observation can estimate a restricted statistic without exhausting $B$. Degrees of freedom across a horizon or flux at a boundary can make visible data incomplete. A changing visible reading is compatible with conservation for the full system.

Under Theorem 82, equality of the finite integrals $J_pi$ certifies reverse simulation. This is an exact mathematical equality. Equal infinite totals can miss loss by the counterexample to the converse in Theorem 74. For any prescribed finite list of priors, Theorem 83 also shows that equality there can coexist with strict loss.

#sub[Totals, components and calibration]

Separate conservation of the two components requires a further comparison for the chosen restricted experiment. Thermodynamic entropy, horizon area or matter energy requires an additional correspondence law to serve as a reading here. Extending the mass calibration of #basecite("1") to a dynamical spacetime in particular requires a mass definition, units and a reference.

An empirical test should specify the system, reference, observation range and potentially missing physical degrees of freedom before assessing evidence for conservation. We return to linear gravity to remove an assumption using integration by parts on test fields.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L147")[Paper.T74\_infinite] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L208")[Paper.T77] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L341")[Paper.T81] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L359")[Paper.T82] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L372")[Paper.T83] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperClosure.lean#L11")[Paper.T95]]

#pagebreak()

#head("45.3")[Deriving the field relation by integration by parts] <sec-45-3>

Return to the flat linear system of §41.5. Section 41.4 requires sources differing by a field equation to define the same observable. We derive that relation from tests on solutions and explain the physical source constraint.

Let $E$ be a real space of component fields and $U$ a test subspace stable under the four real-linear derivatives $partial_i$. For a bilinear pairing $p : U times E arrow.r bb(R)$ require for every $f \, g in U$ and $h in E$

#numbered("476", [$ p \( f \, g \) = p \( g \, f \) \, #h(1.4em) p \( partial_i f \, h \) = - p \( f \, partial_i h \) . $]) <eq-476>

A typical interpretation uses compactly supported smooth functions to test smooth fields. For algebraic convenience choose a linear complement and let $R$ project onto $U$. Define

#numbered("477", [$ b \( x \, y \) = p \( R x \, y \) + p \( R y \, x \) - p \( R x \, R y \) . $]) <eq-477>

For $x in U$ the last two terms cancel, so $b$ extends $p$. Every actual test has at least one argument in $U$ and is independent of the complement. No convergent product integral for two noncompact solutions is needed.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSources.lean#L22")[Paper.T98] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSources.lean#L13")[Paper.T98\_gauge] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TestExtension.lean#L12")[extend\_tests] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TestExtension.lean#L36")[same\_test\_probe]]

#pagebreak()

#head("45.4")[Trace reversal and the gauge test] <sec-45-4>

Write $epsilon.alt_i = gamma^(i i)$ and $c \( f \) = sum_i epsilon.alt_i f_(i i)$. Take a symmetric test tensor $f$ with all components in $U$. In trace-reversed variables use the pairing

#numbered("478", [$ B \( f \, h \) = sum_(i \, j) epsilon.alt_i epsilon.alt_j b \( f_(i j) \, h_(i j) \) - 1 / 2 b \( c \( f \) \, c \( h \) \) . $]) <eq-478>

In the diagonal contraction of $T$ in §41.5, two divergences are added and four subtracted. Thus the metric term cancels the trace correction in the pairing. Symmetry equates the two remaining terms.

#numbered("479", [$ c \( T w \) = - 2 partial^j w_j \, #h(1.4em) B \( f \, T w \) = 2 sum_(i \, j) epsilon.alt_i epsilon.alt_j b \( f_(i j) \, partial_i w_j \) . $]) <eq-479>

Put $V \( v \, w \) = sum_j epsilon.alt_j b \( v_j \, w_j \)$. Integration by parts gives the next identity. Its converse test uses separation, meaning that $x in U$ with $p \( x \, y \) = 0$ for all $y in E$ implies $x = 0$.

#numbered("480", [$ B \( f \, T w \) = - 2 V \( D f \, w \) \, #h(1.4em) \( forall w \, med B \( f \, T w \) = 0 \) arrow.l.r.double D f = 0 . $]) <eq-480>

Vary component $j$ of $w$ alone. Since $epsilon.alt_j eq.not 0$ and $\( D f \)_j in U$, separation gives the claim component by component.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TracePair.lean#L54")[gauge\_trace] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TracePair.lean#L65")[contract\_trace] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TracePair.lean#L75")[probe\_gauge] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TraceDivergence.lean#L27")[gauge\_adjoint] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TraceDivergence.lean#L51")[gauge\_constraint] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSources.lean#L13")[Paper.T98\_gauge]]

#pagebreak()

#head("45.5")[Formal self-adjointness and solution labels] <sec-45-5>

Take symmetric $g$ with components in $U$ and symmetric $h$ with components in $E$. Two integrations by parts cancel the signs on test components. Contraction commutes with the wave operator, hence

#numbered("481", [$ b \( square.stroked x \, y \) = b \( x \, square.stroked y \) med \( x in U \) \, #h(1.4em) B \( square.stroked g \, h \) = B \( g \, square.stroked h \) . $]) <eq-481>

With a test gauge parameter, moving the derivative onto the general tensor also gives the identity in §45.4. The components of $D g$ remain in $U$, so symmetry gives

#numbered("482", [$ B \( T D g \, h \) = - 2 V \( D h \, D g \) = B \( g \, T D h \) \, #h(1.4em) B \( P g \, h \) = B \( g \, P h \) . $]) <eq-482>

Let $cal(H)$ consist of all symmetric solutions of $P h = 0$. Define $ell_f \( h \) = B \( f \, h \)$. Formal self-adjointness and §45.4 give

#numbered("483", [$ ell_(f - P g) = ell_f \, #h(1.4em) D f = 0 med arrow.r.double med ell_f \( h - T w \) = ell_f \( h \) . $]) <eq-483>

Only $g$ needs to be a test tensor in the first identity. The second removes pure gauge directions. Both hold before choosing a quantization rule.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FormalAdjoint.lean#L25")[tensor\_box\_pair] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/TraceDivergence.lean#L39")[gauge\_dual] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FormalAdjoint.lean#L34")[einstein\_pair] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FormalAdjoint.lean#L42")[on\_solutions] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SolutionGravity.lean#L35")[label\_gauge]]

#pagebreak()

#head("45.6")[Time-band conservation from physical tests] <sec-45-6>

#claim[#strong[Theorem 98. Generators from solutions.] Use the realization, commuting derivatives, wave data on both sides and regular splicing of §41.6. Assume the realization $J$ of symmetric tensors is injective and compact support of $J f$ implies test components. Assume the pairing conditions of §45.3. Take any map $Q : bb(R)^(cal(H)) arrow.r cal(B)$ assigning a generator to each real function on solutions. The following choice satisfies the field relation in §41.4.]

#numbered("484", [$ Phi \( J f \) = Q \( ell_f \) \, #h(1.4em) Phi \( J f - J \( P g \) \) = Phi \( J f \) . $]) <eq-484>

Proof. Injectivity recovers a symmetric tensor from $J f$. Values off the image are arbitrary. For compactly supported regular $J g$, the tensor $f - P g$ is symmetric and §45.5 equates the labels. Apply the same $Q$. Injectivity of the vector realization reduces the source constraint to $D f = 0$, so the labels are gauge invariant as well.

Section 41.3 now equates the generator sets from the band and from all physical sources. With dense generation and continuous costs, the readings of Theorem 86 follow. The field relation is derived for $Q$. A meaningful choice of $Q$ that distinguishes preparations remains a modeling task.

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSources.lean#L22")[Paper.T98] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SolutionGravity.lean#L52")[generate\_shell] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/SolutionGravity.lean#L42")[realized\_constraint] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/QuantumGravity.lean#L13")[quantum\_gravity] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/FieldNet.lean#L24")[time\_slice]]

#pagebreak()

#head("46")[Formalization and verification] <sec-46>

#sub[Mathematical objects and Lean declarations]

The proofs use Lean 4.24.0 #basecite("10") and a pinned version of mathlib #basecite("11"). On a nonempty finite index type, a state is a complex matrix with proofs of positivity and unit trace. Spectral equality counts the indices for each real eigenvalue, retaining zeros and degeneracies.

We retain 36 modules from #basecite("1") and 16 from #basecite("2"), with 444 unified modules and a root import. Field inputs are real-linear on star algebras. Concrete representations use complex Hilbert spaces.

#sub[What was checked]

Seventeen Paper modules check D1--D10 and T1--T98. Tracing proof terms and types at 110 entries checks 802 required and 197 excluded dependencies.

Starting with external dependencies alone, kernel replay checks 6,143 declarations across 497 project modules. Of 2,258 theorem names, 2,193 belong to the unified theory and 65 to the sources. Transitive axioms are propositional extensionality, classical choice and quotient soundness.

#sub[Scope of verification]

The kernel checks formal statements. Prose is reviewed separately. See §§39, 41, 42 and 45 for modular identification, concrete Green operators, tensor action reduction and empirical applicability.

#block(width:100%,above:8pt)[#text(size:10pt,fill:teal)[#link(repo.replace("/tree/","/blob/")+"/verification/CosmosCheck.lean")[Cosmology]  ·  #link(repo.replace("/tree/","/blob/")+"/REVIEW.en.md")[Review tables]  ·  #link(repo.replace("/tree/","/blob/")+"/verification/README.md")[Rebuild guide]  ·  #link(repo.replace("/tree/","/blob/")+"/verification/SIGNATURES.txt")[Statements]  ·  #link(repo.replace("/tree/","/blob/")+"/verification/REPLAY.txt")[Kernel replay]  ·  #link(repo.replace("/tree/","/blob/")+"/verification/ROUTE_PATHS.txt")[Proof paths]]]

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperOrbit.lean#L22")[Paper.T28] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCritical.lean#L40")[Paper.T70] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L441")[Paper.T86] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L604")[Paper.T94] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperClosure.lean#L11")[Paper.T95] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSources.lean#L22")[Paper.T98]]

#pagebreak()

#head("47")[Discussion and conclusions] <sec-47>

#sub[What is unified]

With the maximally mixed reference and a common invariant score space, Definition 3 keeps both components. The weight $b delta_b$ gives predictive gain at prior $b$, and $d t \/ ln 2$ gives relative entropy in bits. A single optimal gain uses a different normalization from a bit count.

With a free second preparation, the individual spectra leave the relative eigenbasis unspecified. At equal priors two preparations of $\| 0 chevron.r$ give zero total gain. The pair $\| 0 chevron.r \, \| 1 chevron.r$ gives one, with both inputs still pure. A common unitary preserves the optimum of (2).

#sub[Levels of conservation]

Equations (45), (46) and (47) treat a fixed family, subfamilies and endpoint constraints. For continuous paths use (88). No largest safe relation exists from dimension three on. Theorems 15 and 16 recover equivalence with isospectrality under weaker preparation rules. Theorems 20 and 21 distinguish costs of preselection from exceptional sets for fixed families.

For a fixed real-linear equation, validity and constant entropy on any nontrivial interval imply isospectrality and constant $G$. Theorem 18 refutes the converse. Bounded schedules require infinitely many distinct samples across unrestricted dimensions. At fixed dimension, with the generator given, the sharp guarantee for selection in arbitrary open sets is $d^2 + 1$.

#sub[Conclusion]

In infinite dimensions the common object is the spectral measure of a specified binary experiment. Complete slices can preserve it even without a global implementer in the chosen representation. The components may exchange information. Gravitational mass and scale still require the physical constraints and independent calibration in #basecite("1").

#proofnames[#link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L40")[Paper.T14] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperExtension.lean#L86")[Paper.T18] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperWindow.lean#L16")[Paper.T39] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCritical.lean#L31")[Paper.T69] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperCosmos.lean#L310")[Paper.T80] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperClosure.lean#L26")[Paper.T96] · #link(repo.replace("/tree/","/blob/")+"/verification/formal/Unified/PaperSources.lean#L22")[Paper.T98]]

#pagebreak()

#head("")[References I] <sec-refs>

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

#pagebreak()

#head("")[References II   Fields and gravity] <sec-fieldrefs>

#bib("12", [H. Kosaki], [Relative entropy of states: a variational expression], [Journal of Operator Theory 16 (1986), 335–348.], "https://www.jstor.org/stable/24714805") <ref-12>

#bib("13", [P. Brown, H. Fawzi and O. Fawzi], [Device-independent lower bounds on the conditional von Neumann entropy], [arXiv:2106.13692, Prop. 3.5, Eq. (39).], "https://arxiv.org/abs/2106.13692") <ref-13>

#bib("14", [R. Brunetti, K. Fredenhagen and R. Verch], [The generally covariant locality principle: a new paradigm for local quantum field theory], [arXiv:math-ph/0112041.], "https://arxiv.org/abs/math-ph/0112041") <ref-14>

#bib("15", [C. Bär], [Green-hyperbolic operators on globally hyperbolic spacetimes], [arXiv:1310.0738, Thm. 3.8 and Cor. 3.9.], "https://arxiv.org/abs/1310.0738") <ref-15>

#bib("16", [T.-P. Hack and A. Schenkel], [Linear bosonic and fermionic quantum gauge theories on curved spacetimes], [arXiv:1205.3484, Ex. 3.8 and Prop. 4.11.], "https://arxiv.org/abs/1205.3484") <ref-16>

#bib("17", [J. Sbierski], [On the existence of a maximal Cauchy development for the Einstein equations: a dezornification], [arXiv:1309.7591.], "https://arxiv.org/abs/1309.7591") <ref-17>

#bib("18", [D. Baumann], [TASI Lectures on Inflation], [arXiv:0907.5424, §12.3.1, Eqs. (208)–(212).], "https://arxiv.org/abs/0907.5424") <ref-18>
