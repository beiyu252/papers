#import "layout.typ": *
#show: body => frame(false, "The Symmetry–Order Conservation Law", body)
#metadata("start") <front>
#front(false, "The Symmetry–Order Conservation Law")[
We ask when the sum of two structural information quantities is conserved in a finite isolated system. For a compact unitary average and the maximally mixed reference, the sum equals the entropy deficit of the whole state. Which physical preparations suffice to fix its spectrum without postulating microscopic reversibility?

Under the operational definitions used here, finite local capacity, absence of external boundary data, independent internal implementation of local interventions and local consistency between finite and infinite systems jointly allow a gain of about $0.41087$ bits in one tick. The whole state in the counterexample is analytic and full rank on the real line. It includes the clock, controller and records. Evolution preserves positivity on the actual domain. Some inputs outside it acquire a negative eigenvalue.

Our sufficient test uses the lowest eigenspace. Assume complete differentiable histories closed under finite mixing, with the derivative fixed by the whole state. If the lowest eigenspace of every nonuniform full-rank actual state supports one actual preparation, we recover all canonical spectral conditional states, prove isospectrality and construct a common Hamiltonian on the actual span. At most $2 r - 1$ queries suffice for a block of rank $r$. An overlap infimum equal to the least eigenvalue suffices for conservation even without attainment. For a finite-dimensional linear equation with constant coefficients, constant entropy on one complete trajectory is equivalent to isospectrality. We give a multiple-copy criterion and Lean proofs.
]
#pagebreak()
#metadata("contents") <contents>
#listing(false, (
  ("1", "Statement and physical setting", <s01a>),
  ("2", "Two-sided spectral tests", <s02a>),
  ("3", "A counterexample of full rank at all times", <s03a>),
  ("4", "Reachability and agreement can separate", <s04a>),
  ("5", "Finite reconstruction from the lowest layer", <s05a>),
  ("6", "Replacing attainment by approximation", <s06a>),
  ("7", "A common Hamiltonian", <s07a>),
  ("8", "From rare joint outcomes to one preparation", <s08a>),
  ("9", "Retaining a fraction of the lowest-layer bias", <s09a>),
  ("10", "What an internal record can do", <s10a>),
  ("11", "An infinitesimal test for positive extensions", <s11a>),
  ("12", "Recovering dynamics from discrimination", <s12a>),
  ("13", "Local jumps and complete histories", <s13a>),
  ("14", "Identifying a local law from six pure directions", <s14a>),
  ("15", "Finite volumes and infinite systems", <s15a>),
  ("16", "Backward depth and internal writes", <s16a>),
  ("17", "Recovering the spectrum from entropy alone", <s17a>),
  ("18", "Scope of the formal proofs", <s18a>),
  ("19", "References", <s19a>),
), "Contents")
#v(15pt)
#panel[
#set text(size:10.8pt)
#set par(leading:.63em,spacing:1.15em,justify:false)
*Reading paths*　Both editions use the same page and theorem numbers.

#link(<s03a>)[Scope of the physical assumptions.] Start with the apparatus in Section 3, then the record conditions in Section 10.

#link(<s05a>)[From the lowest layer to the law.] Sections 2 and 5–7 give the proof. Section 18 maps it to the Lean files.

#link(<s11a>)[Other sufficient conditions.] See Section 11 for extensions, Section 12 for discrimination and Sections 13–16 for local dynamics.

#link(<s17a>)[From entropy back to the spectrum.] Section 17 gives the equivalence, a two-copy example and a finite test.
]
#pagebreak()
#metadata("01a") <s01a>
#chapter(false, "01", "Statement and physical setting", sz:12.75pt, ld:0.78em, level:1, subtitle:"Symmetry–order conservation")[
#strong[The proposed law.] Fix a finite isolated system including every internal component. Must the following identity hold for every pair of times $s \, t$?

$ I_("sym") \( rho_s \) + I_("ord") \( rho_s \) = I_("sym") \( rho_t \) + I_("ord") \( rho_t \) thin ? $

The matrix dimension and reference state are fixed. Microscopic unitary evolution would imply this identity immediately. We specify evolution and realizable preparations separately to determine what weaker physical inputs imply.

#strong[Background A.] The mathematical states of the entire apparatus are density matrices on a complex Hilbert space. Actual histories are differentiable curves on the whole real line. Any instant can serve as the comparison time. Probabilities for a fixed experiment obey the Born rule. Statistical mixtures of finitely many actual histories keep the same weights for all times. The existence of an instrument that physically writes a mixing label is a separate operational question.

Write $K$ for the set of actual time slices of this apparatus. Invariance of the history family under time shifts makes $K$ independent of the comparison time. It is convex. Write $D$ for the physical dimension of the whole system and let $S$ be the span of the supports of all actual states. Set

$ d = dim S \, quad tau = I_S \/ d \, quad V = "span"_(bb(R)) K \, quad xi = I_D \/ D . $

In the preparation theorems, full rank and spectral blocks are understood relative to $S$. The reference $xi$ and the information quantities always use $D$. The supports of finitely many actual states already span $S$. A positive mixture of them has full rank on $S$. Whether $tau$ is actual remains open at this stage.

We use the ordinary matrix trace. The norms $bar.v.double X bar.v.double_1$, $bar.v.double X bar.v.double_2$ and $bar.v.double X bar.v.double_oo$ are the trace, Hilbert--Schmidt and operator norms, respectively.
]
#pagebreak()
#metadata("01b") <s01b>
#chapter(false, "1.1", "Operational meaning of the four requirements", sz:12.75pt, ld:0.78em, level:2, subtitle:"Statement and physical setting")[
#strong[A1. Finite local capacity.] The Hilbert dimension per site has a common finite bound. The system includes all physical degrees of freedom used in operation, including program words, sending and receiving registers, spare registers, clocks, readout and reset devices.

#strong[A2. No external boundary data.] One autonomous law describes complete histories. There is no distinguished first or last tick, external drive, reset supply or input from infinity. The set of all two-sided positive solutions of an autonomous equation is an admissible example. Specifying a slice to identify a solution does not start the apparatus at that instant.

#strong[A3. Independent local interventions implemented internally.] On a common working preparation, local programs can be chosen independently. Each finite combination has a complete history. Internal devices perform the specified writes, transmissions, readouts and resets. Independent changes of remote programs preserve the local guarantees. We specify the menu, times and backgrounds in the counterexample.

#strong[A4. Consistency of finite and infinite systems.] Sufficiently large finite devices using the same law can approximate readouts on a fixed finite interior of the infinite system. Our example admits a single finite ring reproducing any specified finite interior exactly at all times. The reverse embedding is available as well.

Three distinct questions remain. Can an internal program measure every mathematically valid effect? Does the conditional state of a measurement belong to the actual domain? Does every positive delay preserve positivity for all mathematical inputs? The quantifiers differ. A definition of isolation that already includes a quantum channel on the whole state space rules out our counterexample. Our negative result concerns Background A with A1--A4.
]
#pagebreak()
#metadata("01c") <s01c>
#chapter(false, "1.2", "The sum equals the entropy deficit", sz:12.75pt, ld:0.78em, level:2, subtitle:"Statement and physical setting")[
Let $cal(T)$ be the average of a unitary representation of a compact group on the whole system with respect to normalized Haar measure. Write $sigma = cal(T) rho$. The subscript in the ordinary quantum relative entropy $D_2 \( alpha bar.v.double beta \)$ indicates base-two logarithms. The value is infinite if support inclusion fails. Define

$ I_("sym") = D_2 \( sigma bar.v.double xi \) \, #h(2em) I_("ord") = D_2 \( rho bar.v.double sigma \) . $

#strong[Lemma 1.] With von Neumann entropy $S_("vN")$ in bits,

$ I_("sym") + I_("ord") = log_2 D - S_("vN") \( rho \) . $

#strong[Proof.] Every invariant observable $B$ satisfies $"Tr" B rho = "Tr" B sigma$. Apply this identity to the kernel projection of $sigma$. Its probability in $rho$ vanishes, so positivity gives support inclusion. Next take $B = log_2 \( sigma + epsilon.alt I \)$ and let $epsilon.alt arrow.b 0$. In finite dimension the sums retain only nonzero eigenvalues. Thus

$ I_("ord") = S_("vN") \( sigma \) - S_("vN") \( rho \) \, #h(2em) I_("sym") = log_2 D - S_("vN") \( sigma \) . $

Addition proves the claim. Alternatively, it suffices to test the trace identity for $B = sigma^n$ and interpolate on the finite spectrum to recover the kernel indicator and the logarithm on the support. The formal proof uses this second method.

This is the familiar decomposition of relative entropy under a group average \[1,2\]. We call the sum $I_("tot")$ the symmetry--order sum. It is independent of the chosen compact group. Its time invariance still requires a dynamical argument. A nonuniform fixed reference would also require control of the expectation of its logarithm. We restrict the law to the reference specified above.
]
#pagebreak()
#metadata("01d") <s01d>
#chapter(false, "1.3", "Dynamical assumptions and results", sz:12.75pt, ld:0.78em, level:2, subtitle:"Statement and physical setting")[
#strong[Condition U. Unique initial derivative.] Whenever two complete histories of the same apparatus pass through the same whole state, their derivatives there agree. A single-valued autonomous first-order equation provides U. The negative example in Section 3 satisfies U. The implication from lowest-layer preparation to conservation will use U explicitly.

Under U and finite mixing, the derivative is affine on $K$. It has a unique real-linear extension $L : V arrow.r V$. Indeed, taking the trace of a relation $sum_j c_j rho_j = 0$ gives $sum_j c_j = 0$. Separately normalizing the positive and negative groups yields equal actual mixtures. By U, their mean derivatives agree. Restoring their weights proves the linear relation among derivatives. Actual curves stay in $V$, so their derivatives lie in $V$. Consequently,

$ dot(rho) = L rho \, #h(2em) T_t = exp \( t L \) \, #h(2em) T_t K = K . $

The last equality follows from uniqueness for the constant-coefficient equation and completeness of histories. This argument leaves open both positivity on all mathematical inputs and preservation of the spectra of actual states.

#strong[Results.] Theorem 1 identifies the first-order readout error on ignoring the outcomes. Theorem 2 constructs a counterexample with a clock and records. Theorems 3 and 4 treat exact preparations and arbitrary approximations. Theorem 5 constructs a common Hamiltonian on the actual span. Theorems 6--8 treat copies, joint readouts and time translation. We then discuss implementation, local dissipation and infinite systems.

Section 17 proves that constant entropy on one complete trajectory of this equation is equivalent to isospectrality. It distinguishes single-system conservation from a common Hamiltonian across copies.
]
#pagebreak()
#metadata("01e") <s01e>
#chapter(false, "1.4", "Relation to earlier work", sz:12.75pt, ld:0.78em, level:2, subtitle:"Statement and physical setting")[
The relative entropy of a state with respect to its compact group average measures asymmetry in the theory of reference frames \[1\]. For dephasing in one basis it is the relative entropy of coherence \[2\]. Here we call this term ordered structural information. The deficit left after averaging is symmetric structural information. Section 1.2 shows why testing their sum is independent of the group. The question concerns which histories are allowed.

In standard open-system theory, completely positive semigroups have a specific generator form \[9,10\]. Preserved information in channels and the long-time state spaces of semigroups have a structural theory \[11,12\]. This motivates distinguishing the states admitting histories from arbitrarily early times from the generator acting on the entire matrix space. All complete histories may be isospectral while the generator still dissipates other directions. Section 13 treats both questions.

A second approach starts with preparation. Finite-dimensional Jordan algebras describe important classes of positive cones and projections \[3,4\]. Section 5 constructs this structure from a minimum overlap condition. Recovering a few conditional states for a known input and programming a measuring device for all inputs have different resource requirements \[6\].

Statistical discrimination provides a further approach \[5,8\]. Sections 8--12 investigate which joint readouts connect actual waiting to a positive map on all mathematical states. Section 17 distinguishes conservation on a trajectory, a common implementation for all actual inputs, and conservation on correlated preparations of independent copies.
]
#pagebreak()
#metadata("02a") <s02a>
#chapter(false, "02", "Two-sided spectral tests", sz:12.75pt, ld:0.78em, level:1, subtitle:"Symmetry–order conservation")[
Fix an actual history $rho_s$ and a time $t$. Let $P$ be the spectral projection of $rho_t$ for a single distinct eigenvalue, including its full multiplicity. Set

$ p \( s \) = "Tr" P rho_s \, #h(2em) r = p \( t \) . $

Keep $P$ fixed in every comparison. Each instant and each spectral block may use a separate test. For $0 < r < 1$ require two complete differentiable histories $sigma_1 \, sigma_0$ such that

$ q_i \( s \) = "Tr" P sigma_i \( s \) \, #h(2em) q_i \( t \) = i \, quad i = 0 \, 1 . $

Call these determinate branches. First-order agreement on this projection after ignoring the outcome means

$ p \( t + u \) - r q_1 \( t + u \) - \( 1 - r \) q_0 \( t + u \) = o \( u \) \, #h(2em) u arrow.b 0 . $

The weights are fixed at the comparison time. For $r = 0$ or $1$, the original history suffices. An event of probability zero does not determine a conditional state. If $S$ is proper, a demand for a determinate branch outside the common support would contradict the definition of $S$.

#strong[Theorem 1.] Whenever the two determinate branches exist, the limit of the left-hand side divided by $u$ equals $"Tr" P dot(rho)_t$ for every choice of branches. Vanishing of these traces at every time for all distinct eigenvalues is equivalent to isospectrality of the entire history, with multiplicities.

Existence of the branches is separate from this equivalence. The actual domain of an isospectral curve can lack determinate branches. Section 4 gives an example.
]
#pagebreak()
#metadata("02b") <s02b>
#chapter(false, "2.1", "Proof and degeneracies", sz:12.75pt, ld:0.78em, level:2, subtitle:"Two-sided spectral tests")[
#strong[Proof.] At the interior point $t$, $q_1$ attains its maximum one and $q_0$ its minimum zero. Two-sided differentiability gives $q'_1 \( t \) = q'_0 \( t \) = 0$. Taking the difference quotient proves the first assertion. Any finite mixture of branches with the same outcome and fixed weights still has zero derivative. Endpoint probabilities follow by applying the extremum argument to the original history.

Write $rho_t = sum_lambda lambda P_lambda$ and $g_lambda = "Tr" P_lambda dot(rho)_t$. Cyclicity of the trace gives

$ frac(d, d t) "Tr" rho_t^m = m "Tr" rho_t^(m - 1) dot(rho)_t = m sum_lambda lambda^(m - 1) g_lambda \, #h(2em) m gt.eq 1 . $

If the right side always vanishes, all power sums are constant. For any two times, interpolate the indicator of a single point by a polynomial on the union of the two finite spectra. Both zeroth power sums are $D$, so that point has equal multiplicity at the two times. This includes the kernel. Conversely, for an isospectral history, taking $m = 1 \, dots.h \, k$ at a point with $k$ distinct eigenvalues yields an invertible Vandermonde system, giving $g_lambda = 0$ for each block. This proves the result.

#strong[Why every instant matters.] At one degenerate point, opposite slopes may cancel within a block. For instance take $rho_t = I \/ 2 + c sin t thin Z$ with $0 < c < 1 \/ 2$ and $Z$ the third Pauli matrix. At time zero the only spectral projection is $I$, whose readout is constant, although the nearby spectra vary. The proof uses every comparison time and never differentiates eigenvectors.
]
#pagebreak()
#metadata("02c") <s02c>
#chapter(false, "2.2", "From canonical states to first-order agreement", sz:12.75pt, ld:0.78em, level:2, subtitle:"Two-sided spectral tests")[
Let $Q = I - P$ and $0 < r < 1$. Requiring the initial whole state to be recovered determines both determinate branches uniquely as

$ sigma_1 \( t \) = P rho_t P \/ r \, #h(2em) sigma_0 \( t \) = Q rho_t Q \/ \( 1 - r \) . $

Positivity forces the states with readings one and zero to be supported on $P$ and $Q$, respectively. Sandwiching $r sigma_1 \( t \) + \( 1 - r \) sigma_0 \( t \) = rho_t$ by $P$ and $Q$ proves the assertion. Conversely these two states reproduce $rho_t$ upon mixing with the prescribed weights since $P$ commutes with $rho_t$.

#strong[Corollary 1.] Under Background A and U, if both canonical conditional states are actual slices of the same apparatus, all whole-state readouts agree to first order after the outcome is ignored.

#strong[Proof.] Choose histories through the two slices and mix them with weights $r \, 1 - r$. This mixture and the original history have the same whole state at the comparison time. Condition U gives

$ dot(rho)_t = r dot(sigma)_1 \( t \) + \( 1 - r \) dot(sigma)_0 \( t \) . $

Taking the pairing with $P$ gives zero by Theorem 1. Uniqueness for the constant-coefficient equation also ensures that the two mean trajectories agree on the whole real line.

The corollary uses two states at a single time. Replacing their histories by evolution under an external instrument may change the derivative law. Even internally, establishing the existence of both preparations and constructing one program that produces the outcomes with a readable flag are distinct tasks. Section 10 quantifies a program-space requirement for the latter.
]
#pagebreak()
#metadata("03a") <s03a>
#chapter(false, "03", "A counterexample of full rank at all times", sz:12.75pt, ld:0.78em, level:1, subtitle:"Symmetry–order conservation")[
#strong[Theorem 2.] Background A, A1--A4 and U admit a finite isolated system with an analytic actual history of full rank at every time for which the following holds. Here $P$ is the top spectral projection frozen at half a tick and $h_2$ denotes binary entropy.

$ "Tr" P dot(Omega)_(1 \/ 2) = frac(pi, 4 sqrt(5)) \, #h(2em) I_("tot") \( 1 \) - I_("tot") \( 0 \) = h_2 \( 3 \/ 8 \) - h_2 \( 1 \/ 8 \) > 0 . $

#strong[Construction.] Begin with one qubit in logical coordinates, with Pauli matrices $X \, Y \, Z$. Set $s = 1 \/ 3$ and $theta = pi t \/ 2$. Let $T_t$ fix $I \, Y$ and act by

$ T_t Z = cos theta thin Z + s^(- 1) sin theta thin X \, #h(2em) T_t X = cos theta thin X - s sin theta thin Z . $

This is uniform rotation in the basis $s Z \, X$, so $T_(t + u) = T_t T_u$ with a constant generator. Extend complex linearly from the Hermitian basis. For a mathematical state $\( I + x X + y Y + z Z \) \/ 2$, positivity along the whole real axis is equivalent to

$ x^2 + y^2 + z^2 \/ s^2 lt.eq 1 . $

Indeed, the vector $\( x \, z \/ s \)$ rotates at fixed radius and can be aligned with the horizontal axis. Use all two-sided positive solutions of this equation. Their slices form an ellipsoid with nonempty interior. The pure positive $Z$ state is a mathematical state. After one formal tick it becomes $\( I + 3 X \) \/ 2$ with minimum eigenvalue minus one, so it lies outside the actual domain. Positivity of a channel on the entire state space would exclude this model.
]
#pagebreak()
#metadata("03b") <s03b>
#chapter(false, "3.1", "A fixed internal controller", sz:12.75pt, ld:0.78em, level:2, subtitle:"A counterexample of full rank at all times")[
Place a four-state clock, a spare qubit, a bit $C$, a program word, sending and receiving registers, and records of the program, message and two readouts alongside the signal. The one-tick clock shift is a four-cycle $V_c$. Choose a logarithm in its eigenbasis so that $U_t = e^(- i t H_c)$ and $U_1 = V_c$. The period is four ticks.

Define a fixed unitary $W$ controlled by orthogonal clock and program values. A blank record carries sign $+ 1$. Multiplying a sign into a target is a binary exclusive-or in sign encoding. Reading an eigenvalue sign means controlling two permutations on the positive and negative spectral subspaces.

#strong[Clock zero.] In read mode multiply $C$ into the initial record $J_0$. Write mode is idle. #strong[Clock two.] Use the identity in every mode.

#strong[Clocks one and three.] Copy the program and sent sign to their records and multiply the latter into the adjacent receiving register. Update $C$ by the signal eigenvalue sign of $X$ at one and $- X$ at three. In read mode apply the same sign to $J_1$. In write mode exchange the signal and spare, then apply the selected unitary to the new signal. A standard pure spare allows all six axial pure writes.

Let $cal(W) \( R \) = W R W^dagger$. The whole-system translation is

$ cal(L)_t = cal(W) compose \( T_t ⊗ "Ad"_(U_t) ⊗ "id" \) compose cal(W)^(- 1) . $

Only the clock undergoes $"Ad"_(U_t)$. The actual equation is $dot(Omega) = cal(L)'_0 Omega$. The same law describes the intervals between ticks, with no external gate switching.
]
#pagebreak()
#metadata("03c") <s03c>
#chapter(false, "3.2", "Working records admit conditioning", sz:12.75pt, ld:0.78em, level:2, subtitle:"A counterexample of full rank at all times")[
Take a label $x = plus.minus 1$ and the logical trajectory $rho_t^x = T_t \[ \( I + x s Z \) \/ 2 \]$. An independent biased sign $r$ is positive with probability $2 \/ 3$. Denote a sign or clock projection by $\[ c \]$. The read-mode history is

$ Gamma_t^(x \, r) = cal(W) #scale(x: 120%, y: 120%)[\(] rho_t^x ⊗ U_t \[ 0 \] U_t^dagger ⊗ \[ x r \] ⊗ gamma #scale(x: 120%, y: 120%)[\)] . $

Here $gamma$ contains the chosen program, outgoing bit, standard spare and blank records. The biased coin occupies just the physical register $C$. Its logical value is $x r$. At tick minus one, the signal has eigenvalue sign $x$ for $- X$, so physical $C$ holds $r$, independently of the label. At zero, $J_0 = C = x r$. At one, $C$ returns to $r$ and $J_1 = x$. At two the records reset.

Every promised reading is definite on a fixed $\( x \, r \)$ history. Conditioning on any positive-probability string of working records selects the compatible labels and renormalizes their weights, yielding a complete history. Ignoring the outcomes preserves the original mixture. The write mode stores the original signal in the spare, writes the chosen direction and resets by tick two.

Undoing the fixed basis change at zero gives two diagonal tables for the two labels after removing identical factors. The order of $Z \, C$ signs is $\( + + \, + - \, - + \, - - \)$.

$ A = "diag" \( 4 \, 2 \, 2 \, 1 \) \/ 9 \, #h(2em) B = "diag" \( 1 \, 2 \, 2 \, 4 \) \/ 9 . $

The initial half trace distance is $1 \/ 3$. After one tick $J_1$ distinguishes the labels perfectly. The comparison includes all records. Conditioning on the working records thus leaves open whether delayed readings can be represented at the initial time.
]
#pagebreak()
#metadata("03d") <s03d>
#chapter(false, "3.3", "Spatial independence and finite approximation", sz:12.75pt, ld:0.78em, level:2, subtitle:"A counterexample of full rank at all times")[
Use all two-sided positive solutions for a single unit. Place each complete unit on a lattice edge, with its receiver at the adjacent site. Different edges use disjoint factors. Each site has a fixed finite number of factors and propagation within a unit crosses at most one edge.

For a finite set of units $Lambda$ take the joint actual domain

$ K_Lambda = {R in cal(D)_Lambda thin #scale(x: 240%, y: 240%)[\|] thin (⨂_(j in Lambda) cal(L)_(u_j)) \( R \) gt.eq 0 med upright("for every ") \( u_j \) in bb(R)^Lambda} . $

Physical time advances together. Independent offsets define admissibility here, permitting distinct choices of starting times. The domain contains arbitrary working program combinations, separate shifts and finite statistical mixtures. Remote trace-preserving operations leave the local marginal unchanged. Conditioning by any positive effect on other complete units keeps the remaining marginal in its actual domain. Indeed, translate only the remaining units, sandwich by the square root of the effect elsewhere and trace out those sites. Normalize whenever the probability is positive.

Use consistent finite marginals on the infinite chain. For a prescribed finite interior, collect every complete unit touching it. Place their joint marginal on a sufficiently large finite ring, filling the exterior with independent maximally mixed units. With no coupling between units, this same ring reproduces all interior readouts at all times. Finite groups of units also embed into the unbounded chain.

This verifies A1--A4. The commitments of A3 concern a common working preparation. Requiring arbitrary measurements and state updates on entirely unknown whole states would enlarge the intervention class.
]
#pagebreak()
#metadata("03e") <s03e>
#chapter(false, "3.4", "Sharp spectral probabilities in the actual domain", sz:12.75pt, ld:0.78em, level:2, subtitle:"A counterexample of full rank at all times")[
On the same apparatus, take the clock and all other auxiliary factors maximally mixed, with total auxiliary dimension $N$. Set $b = 3 \/ 4$ and define

$ Omega_t = cal(W) (frac(I + b v_t thin n_t dot.op bold(sigma), 2) ⊗ I_N / N) \, quad v_t = sqrt(sin^2 theta + s^2 cos^2 theta) \, $

$ n_t = \( sin theta \, 0 \, s cos theta \) \/ v_t \, #h(2em) bold(sigma) = \( X \, Y \, Z \) . $

This is an actual complete history. The two eigenvalues $\( 1 plus.minus b v_t \) \/ \( 2 N \)$ have multiplicity $N$ each, with a uniform lower bound $1 \/ \( 8 N \)$. Freeze the upper spectral projection

$ P_(+) \( t \) = cal(W) #scale(x: 120%, y: 120%)[\(] \( I + n_t dot.op bold(sigma) \) \/ 2 ⊗ I_N #scale(x: 120%, y: 120%)[\)] . $

Undoing the basis change and reducing any actual state to the signal gives a point in the ellipsoid of Section 3, since auxiliary translations preserve trace. Conversely, any signal there can be paired with an independent auxiliary state. The exact range of the readout on actual preparations is therefore

$ \[ \( 1 - h_t \) \/ 2 \, \( 1 + h_t \) \/ 2 \] \, #h(2em) h_t = sqrt(n_(t \, x)^2 + s^2 n_(t \, z)^2) . $

This follows by optimizing the inner product of $\( n_(t \, x) \, s n_(t \, z) \)$ with $\( x \, z \/ s \)$ over a unit disk. At zero the interval is $\[ 1 \/ 3 \, 2 \/ 3 \]$. At half a tick the direction is $\( 3 \, 0 \, 1 \) \/ sqrt(10)$, hence $h_(1 \/ 2) = sqrt(41 \/ 45) < 1$. Even arbitrary correlations between the signal and all auxiliaries cannot provide determinate branches.
]
#pagebreak()
#metadata("03f") <s03f>
#chapter(false, "3.5", "Fixed readout derivative and information change", sz:12.75pt, ld:0.78em, level:2, subtitle:"A counterexample of full rank at all times")[
Freeze $P_(+) \( t \)$ at time $t$ and differentiate with respect to $u$. Since $n_t dot.op dot(n)_t = 0$,

$ frac(d, d u) "Tr" P_(+) \( t \) Omega_(t + u)\|_(u = 0) = frac(b dot(v)_t, 2) = frac(b pi \( 1 - s^2 \) sin \( pi t \), 8 v_t) . $

At half a tick $v_(1 \/ 2) = sqrt(5) \/ 3$, giving $pi \/ \( 4 sqrt(5) \)$. Every candidate pair of determinate branches would give zero derivative after averaging. This single instant excludes universal first-order agreement. At zero the derivative vanishes, yet no determinate branch exists.

The basis change preserves the spectrum and the auxiliary entropy is $log_2 N$. Lemma 1 gives

$ I_("tot") \( t \) = 1 - h_2 \( \( 1 - b v_t \) \/ 2 \) . $

The gain from zero to one is $log_2 \( 7^7 \/ \( 3^3 5^5 \) \) \/ 8$, approximately $0.41086956$ bits. At two ticks the original value returns. This change concerns the entire finite apparatus and proves Theorem 2.

#fig("figures/orbit.svg", "Figure 1. Left, the actual signal domain and the full-rank orbit. Right, the whole-system symmetry–order sum in bits against time in ticks.")
]
#pagebreak()
#metadata("03g") <s03g>
#chapter(false, "3.6", "Removing degeneracy and returning to the working state", sz:12.75pt, ld:0.78em, level:2, subtitle:"A counterexample of full rank at all times")[
#strong[Simple spectrum.] Replace the auxiliary spectrum in Section 3.4 by $gamma_j = c thin 8^(- j)$ for $0 lt.eq j < N$, with $c$ normalizing the sum. Auxiliary motion is unitary in logical coordinates. The whole-system eigenvalues become

$ gamma_j \( 1 + b v_t \) \/ 2 \, #h(2em) gamma_j \( 1 - b v_t \) \/ 2 . $

Within each pair the ratio is at most seven, below the ratio eight between neighboring auxiliary weights. All eigenvalues remain positive and simple for all times. The largest spectral projection is dominated by the original $P_(+) \( t \)$, so the determinate branch is still absent at half a tick. Its fixed-projection derivative becomes $gamma_0 pi \/ \( 4 sqrt(5) \)$ because the auxiliary eigenvector has unit overlap probability with itself and zero overlap derivative. The information difference is unchanged.

#strong[Working state.] Return to the positive label in the read mode of Section 3.2, average over the biased coin and take the other working factors pure. The largest whole-system eigenvalue is $\( 1 + v_t \) \/ 3$, simple. Freezing its projection at half a tick gives probability derivative

$ dot(v)_(1 \/ 2) \/ 3 = 2 pi \/ \( 9 sqrt(5) \) > 0 . $

This trajectory itself admits determinate conditional histories for every promised record. Replacing the working trajectory $Gamma_t$ by $\( 1 - epsilon.alt \) Gamma_t + epsilon.alt I_D \/ D$ with $0 < epsilon.alt < 1$ gives a full-rank history with the same spectral projections and the derivative multiplied by $1 - epsilon.alt$. The exact working commitments apply to the original preparation.

Thus choices of basis in a degenerate block, omitted control or record registers and singular behavior at a zero eigenvalue are all dispensable.
]
#pagebreak()
#metadata("03h") <s03h>
#chapter(false, "3.7", "How the joint equation acts on correlated inputs", sz:12.75pt, ld:0.78em, level:2, subtitle:"A counterexample of full rank at all times")[
Section 3.4 used the whole orbit to constrain the signal. A block form of the equation will isolate one positive delay that already excludes determinate branches.

For any joint state $R$, split $W^dagger R W$ into four blocks $K_(i j)$ according to the logical signal, with $i \, j = 0 \, 1$. Each acts on the entire auxiliary space. Write

$ S = K_00 + K_11 \, quad D_0 = K_01 - K_10 \, quad B = K_01 + K_10 \, quad C = K_00 - K_11 . $

For an offset $u$ put $c = cos \( pi u \/ 2 \)$ and $s_u = sin \( pi u \/ 2 \)$. The linear action in Section 3 gives

$ B' = c B + 3 s_u C \, #h(2em) C' = c C - s_u B \/ 3 . $

The other two components $S \, D_0$ are unchanged. The signal update therefore produces

$ 1 / 2 mat(delim: "(", S + C', B' + D_0; B' - D_0, S - C') . $

Conjugate each block by the same auxiliary unitary $V_u$, then return to physical coordinates with $W$. This gives the joint delay $cal(L)_u R$. Taking $V_u$ to be the clock shift extended to the auxiliary space recovers Section 3.1.

Write $x = "Re" "Tr" B$ and $z = "Re" "Tr" C$. The block formula gives $x' = c x + 3 s_u z$. Conjugation on the auxiliary space leaves every block trace unchanged. This calculation permits arbitrary correlations between signal and auxiliary, including entanglement. Positivity is needed only at times where probabilities are used.

For the full-rank state in Section 3.4 with maximally mixed auxiliary, the equation takes the state to the point on the same orbit at offset $u$ for every $V_u$.
]
#pagebreak()
#metadata("03i") <s03i>
#chapter(false, "3.8", "A sharp bound from one delay and its error margin", sz:12.75pt, ld:0.78em, level:2, subtitle:"A counterexample of full rank at all times")[
Freeze $P = P_(+) \( 1 \/ 2 \)$. For any candidate joint state $R$ put $p = "Tr" P R$. Use the single waiting time

$ h = 2 / pi arctan \( 1 \/ 9 \) \, #h(2em) kappa = sqrt(41 \/ 45) . $

#strong[Proposition.] If $R$ and $cal(L)_h R$ are density matrices, then $\( 2 p - 1 \)^2 lt.eq 41 \/ 45$. Complete histories attain both endpoints.

#strong[Proof.] The logical direction of $P$ is $\( 3 \, 0 \, 1 \) \/ sqrt(10)$. Using the $X$ component in Section 3.7 gives

$ x_h = \( 9 x + 3 z \) \/ sqrt(82) \, #h(2em) 2 p - 1 = \( 3 x + z \) \/ sqrt(10) = kappa x_h . $

Positivity at the delayed time implies $\| x_h \| lt.eq 1$. Take either pure $X$ eigenstate at that time and a maximally mixed auxiliary. Locate the comparison point on the elliptic orbit an interval $h$ earlier. Both histories remain positive and give the two values $2 p - 1 = plus.minus kappa$.

#strong[Errors.] Suppose another valid joint state gives probability $q$ for the positive logical $X$ outcome, with $\| q - \( 1 + x_h \) \/ 2 \| lt.eq delta$. Then $\| x_h \| lt.eq 1 + 2 delta$, so

$ \( 2 p - 1 \)^2 lt.eq \( 41 \/ 45 \) \( 1 + 2 delta \)^2 . $

For $delta = 1 \/ 50$ the right side is $27716 \/ 28125 < \( 149 \/ 150 \)^2$. Thus $1 \/ 300 < p < 299 \/ 300$. The tolerance refers to the probability of one delayed readout. The conclusion concerns candidate inputs to this model. It gives no universal accuracy requirement for isolated systems.
]
#pagebreak()
#metadata("04a") <s04a>
#chapter(false, "04", "Reachability and agreement can separate", sz:12.75pt, ld:0.78em, level:1, subtitle:"Symmetry–order conservation")[
#strong[Example 1. Determinate branches with a first-order mismatch.] Add $m gt.eq 1$ static two-dimensional direct summands to the active signal. The generator acts only on the active diagonal block and vanishes on every other block, including the off-diagonal ones. Use all two-sided positive solutions. The original working programs act on the active sector and extend by direct sum.

Let $rho_t$ be the logical signal of Section 3.4 and $t_(*) = 1 \/ 2$. Suppress the common maximally mixed auxiliary and basis change. Set

$ R_t = frac(1, m + 1) (rho_t xor \( rho_(t_(*)) \)^(xor m)) . $

At $t_(*)$ the top spectral projection requires the same positive direction in each sector. Prepare the positive and negative pure directions in a static sector. Both have complete histories and read one and zero. Yet the original probability derivative is $pi \/ \( 4 \( m + 1 \) sqrt(5) \) > 0$. By Theorem 1 no other choice of determinate branches can restore first-order agreement.

#strong[Minimum reconstruction error.] If the active block of a determinate branch had positive trace, its normalized state would have to be the positive or negative pure direction at half a tick, contradicting Section 3.4. Thus both branches and every mixture vanish there. The original probability of the active sector is $1 \/ \( m + 1 \)$, a lower bound on half trace distance. Distributing the two directions uniformly over the static sectors and mixing with the original weights attains it.

This example concerns one projection at one instant. A lowest-layer preparation for every full-rank mixture imposes stronger joint constraints, as Theorem 3 will show.
]
#pagebreak()
#metadata("04b") <s04b>
#chapter(false, "4.1", "Isospectrality need not supply conditional histories", sz:12.75pt, ld:0.78em, level:2, subtitle:"Reachability and agreement can separate")[
#strong[Example 2. All actual trajectories are stationary.] On a three-level system take the real subspace and Hilbert--Schmidt orthogonal projection

$ V_0 = "span"_(bb(R)) { I_3 \, "diag" \( - 1 \, 0 \, 1 \) } \, #h(2em) Pi_0 : "Herm"_3 arrow.r V_0 . $

The equation $dot(R) = \( "id" - Pi_0 \) R$ preserves trace. Its solutions are

$ R_t = Pi_0 R_0 + e^t \( R_0 - Pi_0 R_0 \) . $

Positive trace-one matrices are bounded. The complete positive solutions are exactly the static states in $V_0$. Their diagonals are $\( 1 \/ 3 - u \, 1 \/ 3 \, 1 \/ 3 + u \)$ with $\| u \| lt.eq 1 \/ 3$. For $0 < u < 1 \/ 3$ the middle level is a distinct block. Its probability in every actual slice is $1 \/ 3$. No determinate branch is available. Conservation alone does not furnish the additional preparations.

#strong[Example 3. The current matrix leaves the derivative unspecified.] Consider all curves $rho_t = R + C cos t + B sin t$ that are states at every time. The family is closed under shifts and mixing. Every density matrix can be stationary. All canonical conditional states therefore have complete histories. Take $R = I \/ 2$, $C = Z \/ 6$, $B = Z \/ 8$. At zero the positive $Z$ probability has derivative $1 \/ 8$, whereas the stationary trajectory through the same slice gives zero.

The latter example isolates the role of U. If velocities or other variables carry physical information, they must be included in the whole state before applying the law. The main counterexample already satisfies U and requires no such omitted variables.
]
#pagebreak()
#metadata("04c") <s04c>
#chapter(false, "4.2", "All proper marginals can be stationary", sz:12.75pt, ld:0.78em, level:2, subtitle:"Reachability and agreement can separate")[
#strong[Example 4. Change confined to joint correlations.] Take an interaction region of $k gt.eq 2$ qubits. Define

$ U = Z^(⊗ k) \, quad V = X ⊗ Z^(⊗ \( k - 1 \)) \, quad U^2 = V^2 = I \, quad U V + V U = 0 . $

Replace $Z \, X$ in Section 3 by $U \, V$ and fix every other Pauli string. The varying terms are traceless on each factor. All proper marginals are stationary on every input. Any state of any proper subregion, tensored with independent maximally mixed states elsewhere in the region, has a stationary complete history.

Set $D = 2^k$. By anticommutation, the full-rank actual history

$ R_t = #scale(x: 120%, y: 120%)[\(] I + b \( s cos theta thin U + sin theta thin V \) #scale(x: 120%, y: 120%)[\)] \/ D $

has eigenvalues $\( 1 plus.minus b v_t \) \/ D$, each with multiplicity $D \/ 2$. All proper subregions stay maximally mixed. The global information difference and half-tick slope of Theorem 2 persist.

#strong[Independent simultaneous weak biases.] For local Bloch vectors of length at most $delta$, the product $Omega$ has $lambda_min \( Omega \) gt.eq \( 1 - delta \)^k \/ D$. The two joint expectations $w = \( chevron.l U chevron.r \, chevron.l V chevron.r \)$ form a vector of length at most $delta^k$. Its evolved length is at most $delta^k \/ s$. Hence

$ bar.v.double Omega_t - Omega bar.v.double_oo = \| w_t - w \| \/ D lt.eq \( 1 + s^(- 1) \) delta^k \/ D . $

For $s = 1 \/ 3$ and $delta = 1 \/ 4$ the right side lies strictly below the eigenvalue bound. Every product of the independent weak preparations has a complete history. Together they span all Hermitian matrices over the reals. The nonnegative weights required for physical mixtures still impose constraints.
]
#pagebreak()
#metadata("04d") <s04d>
#chapter(false, "4.3", "A commuting probability model", sz:12.75pt, ld:0.78em, level:2, subtitle:"Reachability and agreement can separate")[
#strong[Example 5.] Divide $k$ trits into three equal sectors according to the sum of their values modulo three. Let $P_j$ be their projections, of rank $r = 3^(k - 1)$. Set $p_j = "Tr" P_j R$. Rotate $p - \( 1 \, 1 \, 1 \) \/ 3$ uniformly in the plane of zero-sum vectors and keep the remaining matrix $R - sum_j p_j P_j \/ r$ fixed. Multiplying the uniform vector by $"Tr" R$ for general matrices gives a linear equation.

The sector distribution of any complete positive solution lies in the inscribed disk of the probability triangle. Otherwise some rotation would make one probability negative. Conversely, each point of that disk is realized by $sum_j p_j P_j \/ r$. The maximum probability of any sector is $2 \/ 3$, and all proper marginals stay fixed.

Take $p_j \( t \) = \( 1 + b cos \( t + 2 pi j \/ 3 \) \) \/ 3$ with $0 < b < 1$. At zero $P_0$ is the top spectral projection and admits no determinate branch. At $t = pi \/ 6$ the three probabilities are distinct and the frozen $P_0$ derivative is $- b \/ 6$. All states and spectral projections on this curve commute.

Purity alone misses the change. Plane rotation preserves $sum_j p_j^2$ and hence $"Tr" R_t^2$. However,

$ sum_(j = 0)^2 p_j \( t \)^3 = 1 / 9 + b^2 / 6 + b^3 / 36 cos \( 3 t \) . $

The third moment varies. In general dimension a constant second moment cannot replace the full set of spectral tests in Theorem 1.
]
#pagebreak()
#metadata("05a") <s05a>
#chapter(false, "05", "Finite reconstruction from the lowest layer", sz:12.75pt, ld:0.78em, level:1, subtitle:"Symmetry–order conservation")[
We first study $K$ without dynamics. All matrices are restricted to the common support $S$. Write $cal(D) \( S \)$ for all density matrices on it. Allow arbitrary finite statistical mixtures. The set $K$ need not be closed.

#strong[Theorem 3.] For any nonempty convex set of slices $K$, the following conditions are equivalent.

#strong[M. Lowest layer.] Every nonuniform full-rank $rho in K$ admits at least one $sigma in K$ with

$ "Tr" rho sigma = lambda_min \( rho \) . $

#strong[P. All layers.] For every $rho in K$ and each nonzero spectral projection $P$, the normalized projection $P \/ "Tr" P$ belongs to $K$. This includes any nonzero kernel projection within $S$.

#strong[J. Jordan structure.] The space $V$ contains $I_S$, is closed under the Jordan product and contains all its mathematical states as actual states. That is,

$ X \, Y in V med arrow.r.double med \( X Y + Y X \) \/ 2 in V \, #h(2em) K = V ∩ cal(D) \( S \) . $

Under M, the uniform state on a lowest layer of rank $r$ can be constructed exactly with at most $2 r - 1$ queries to M. An input of full rank with $k$ distinct eigenvalues requires at most $2 d - k$ queries to process all layers. The count assumes an exact, known response to each query. It does not count samples needed to estimate an unknown matrix.

P implies M immediately. J implies P since spectral projections are real polynomials and powers are obtained by Jordan multiplication. The main steps construct P from M and then deduce J.
]
#pagebreak()
#metadata("05b") <s05b>
#chapter(false, "5.1", "How an overlap restricts support", sz:12.75pt, ld:0.78em, level:2, subtitle:"Finite reconstruction from the lowest layer")[
#strong[First step of the proof.] Let $lambda_1 < dots.h.c < lambda_k$ be the distinct eigenvalues of the full-rank actual state $rho$, with projections $P_j$. Put $P = P_1$ and $Delta = lambda_2 - lambda_1$. For any mathematical state $sigma$,

$ "Tr" rho sigma - lambda_1 = sum_(j = 2)^k \( lambda_j - lambda_1 \) "Tr" P_j sigma . $

Each term is nonnegative. Equality in M is therefore equivalent to $sigma = P sigma P$. If the left side is at most $delta$, the probability outside the layer is at most $delta \/ Delta$. The exact test prescribes neither uniformity within the layer nor purity of the response.

Suppose several available states are supported in $P$ and let $mu$ be any convex combination of them. Query

$ rho' = \( 1 - epsilon.alt \) rho + epsilon.alt mu \, #h(2em) 0 < epsilon.alt < Delta \/ \( 1 + Delta \) . $

Inside $P$ the eigenvalues are at most $\( 1 - epsilon.alt \) lambda_1 + epsilon.alt$ and outside they are at least $\( 1 - epsilon.alt \) lambda_2$. Thus $rho'$ has full rank and is nonuniform. Its lowest layer is precisely that of $mu$ restricted to $P$, including any null directions there. Every query within $P$ below uses this full-rank actual input.

For two independent preparations the swap $F$ satisfies $"Tr" F \( rho ⊗ sigma \) = "Tr" rho sigma$. An internal swap comparator and an independent calibration of the lowest eigenvalue would allow an overlap check on a candidate. Access to the comparator and to the candidate are physical requirements in their own right.
]
#pagebreak()
#metadata("05c") <s05c>
#chapter(false, "5.2", "Filling gaps and refining supports", sz:12.75pt, ld:0.78em, level:2, subtitle:"Finite reconstruction from the lowest layer")[
#strong[Second step.] Maintain a list of actual states $B_i$ with mutually orthogonal support projections $Q_i lt.eq P$. Query $rho$ directly and put the first response in the empty list. Then use two rules.

#strong[Fill.] If $sum_i Q_i eq.not P$, form the uniform mixture $mu$ of the current list. Its kernel within $P$ is exactly the uncovered part. A query as in Section 5.1 must return an actual state supported in the gap. Append it. All supports remain pairwise orthogonal even if the response occupies only part of the gap.

#strong[Refine.] Suppose the supports cover $P$ and some $B_i$ is nonuniform on its own support. Reduce its weight. If other terms exist, let $C$ be their uniform mixture and let $gamma > 0$ be its smallest eigenvalue on $P - Q_i$. Put

$ mu = a B_i + \( 1 - a \) C \, #h(2em) 0 < a < gamma \/ \( 1 + gamma \) . $

All eigenvalues inside $Q_i$ are below the other blocks. The lowest layer is that of $B_i$ on $Q_i$. If the list has only one member, take $mu = B_i$ directly. As that state is nonuniform, the response has support strictly smaller than $Q_i$. Replace the old entry with the response. A gap now exists, so use the fill rule again.

Both operations form positive mixtures of known preparations and then call M. Replacement changes the list used for the next preparation. It never subtracts a physical state with negative probability. Prior access to the complementary state of an arbitrary projection is unnecessary.
]
#pagebreak()
#metadata("05d") <s05d>
#chapter(false, "5.3", "Why twice the rank minus one suffices", sz:12.75pt, ld:0.78em, level:2, subtitle:"Finite reconstruction from the lowest layer")[
Let $r = "Tr" P$. Only filling increases the list length. The initial response counts as a fill. Nonzero mutually orthogonal supports allow at most $r$ fills. Each refinement must be followed by a fill before another refinement or termination, giving at most $r - 1$ refinements. More formally let $l$ be the list length and let $e$ be one for a gap and zero otherwise. Each query strictly decreases the nonnegative integer

$ B = 2 \( r - l \) - e $

Its initial value is $2 r - 1$, ruling out an infinite run. At termination the supports sum to $P$ and $B_i = Q_i \/ r_i$ where $r_i = "Tr" Q_i$. The required preparation is

$ sum_i \( r_i \/ r \) B_i = P \/ r . $

#strong[Example 6.] In a rank-three layer let the first response have probabilities $\( 1 \/ 5 \, 1 \/ 5 \, 3 \/ 5 \)$ in its eigenbasis. The next lowest-layer response can be $\( 1 \/ 3 \, 2 \/ 3 \, 0 \)$. Fill the third axis, refine the first two axes and finally fill the second. This run takes five queries. It attains the bound for this algorithm. We make no optimality claim across all possible strategies.

#fig("figures/refine.svg", "Figure 2. Each cell is a support direction. Colors identify list entries. Empty cells are gaps. The lower row gives the remaining query budget.")
]
#pagebreak()
#metadata("05e") <s05e>
#chapter(false, "5.4", "Recovering every block and every spectral cut", sz:12.75pt, ld:0.78em, level:2, subtitle:"Finite reconstruction from the lowest layer")[
#strong[Third step.] Suppose the first $j < k$ uniform block states have been obtained. Put $Q = sum_(i lt.eq j) P_i$ and $R = "Tr" Q$. Mixing in proportion to multiplicities gives $Q \/ R$. Now take

$ rho' = \( 1 - a \) rho + a Q \/ R \, #h(2em) R \/ \( 1 + R \) < a < 1 . $

Processed eigenvalues are at least $a \/ R$, while all others are at most $1 - a$ and retain their original ordering. Thus the new input is full rank and nonuniform, with lowest block exactly $P_(j + 1)$. Repeat the first two steps. All uniform block states are obtained in at most $sum_i \( 2 "Tr" P_i - 1 \) = 2 d - k$ queries.

Mixing with weights given by multiplicities divided by $d$ yields $tau$. Skip this step if the initial full-rank state is uniform. For a possibly singular $rho in K$ use $\( rho + tau \) \/ 2$. It has full rank and preserves every spectral projection within $S$, including the original kernel. Thus M implies P.

For a union of whole blocks $P = sum_(i in J) P_i$ write $p = "Tr" P rho > 0$ and $r_i = "Tr" P_i$. Then

$ frac(P rho P, p) = sum_(i in J) frac(lambda_i r_i, p) P_i / r_i . $

The right side is a convex combination of actual slices. Treat the complementary outcome similarly when its probability is positive. Choose one history through each positive-weight slice and mix those histories with the same weights. This gives complete differentiable canonical conditional histories. Adding U, Corollary 1 and Theorem 1 give isospectrality and symmetry--order conservation.
]
#pagebreak()
#metadata("05f") <s05f>
#chapter(false, "5.5", "Why the span is closed under squaring", sz:12.75pt, ld:0.78em, level:2, subtitle:"Finite reconstruction from the lowest layer")[
#strong[Fourth step.] P gives $tau in K$. Take a strictly positive mixture $rho_0$ of finitely many actual states that affinely span $K$. It lies in the relative interior of $K$ and has full rank. Both $rho_0$ and $tau$ are strictly positive mixtures of the uniform spectral blocks of $rho_0$. If they differ, the segment from $rho_0$ to $tau$ can be extended slightly beyond $tau$ within that convex hull. Hence $tau$ is in the relative interior of $K$.

For any $X in V$, the direction $X - tau "Tr" X$ is a real combination of actual states with coefficients summing to zero. For sufficiently small $epsilon.alt > 0$,

$ tau + epsilon.alt \( X - tau "Tr" X \) in K . $

This state has the same spectral projectors as $X$. By P they lie in $V$ and their normalized versions in $K$. Hence $X^2 in V$, giving Jordan closure by polarization. Any density matrix in $V$ is a convex combination of its own uniform block states, so belongs to $K$. This proves J and completes Theorem 3.

#strong[An operational restriction.] If $V$ is all Hermitian matrices, M is equivalent to availability of every density matrix as a complete slice. Real linear spanning by local choices leaves the nonnegativity of mixing weights unresolved. Section 4.2 provides an example with every weak product direction.

When $V$ is the entire diagonal Hermitian subspace, J requires the full classical simplex. The space of real symmetric matrices also admits J. In general M need not provide pure histories along every complex direction inside a degenerate block.
]
#pagebreak()
#metadata("06a") <s06a>
#chapter(false, "06", "Replacing attainment by approximation", sz:12.75pt, ld:0.78em, level:1, subtitle:"Symmetry–order conservation")[
#strong[Theorem 4.] Under Background A and U, suppose that every nonuniform full-rank actual state $rho$ satisfies

$ inf_(sigma in K) "Tr" rho sigma = lambda_min \( rho \) \, $

Then all actual histories are isospectral and the symmetry--order sum is conserved. A dense family of full-rank trials suffices. The infimum need not be attained and the precision or resources for different inputs need not be uniform.

#strong[Proof.] Put $f \( A \) = inf_(sigma in K) "Tr" A sigma - lambda_min \( A \)$. The bound on linear expectations and the variational formula for the least eigenvalue give

$ \| f \( A \) - f \( B \) \| lt.eq 2 bar.v.double A - B bar.v.double_oo . $

Adding an arbitrarily small positive weight of a fixed full-rank actual state shows that full-rank actual states are dense in $overline(K)$. The uniform state automatically satisfies $f \( tau \) = 0$. Thus $f$ vanishes on the closure. The closure is compact, so the infimum is attained there. Theorem 3 gives $overline(K) = V ∩ cal(D) \( S \)$ and Jordan closure.

The map $T_t$ of Section 1.3 is continuous in finite dimension and satisfies $T_t K = K$. Thus $T_t overline(K) = overline(K)$ for every real $t$. Each limit state $sigma$ defines a positive curve $u mapsto T_u sigma$ on the real line under one equation. Apply the extremum argument to the canonical conditional states on these curves. Linearity of $L$ transfers the vanishing derivative to the original state. Theorem 1 concludes the proof.

Take $K$ to be all strictly positive states with static trajectories. The infimum condition holds, yet no actual state is supported inside a proper spectral block. Theorem 4 alone cannot guarantee exact preparations.
]
#pagebreak()
#metadata("06b") <s06b>
#chapter(false, "6.1", "An independent compact convex proof", sz:12.75pt, ld:0.78em, level:2, subtitle:"Replacing attainment by approximation")[
Here is a proof suited to formal checking. Let $K$ be a nonempty compact convex set in a real inner product space, $a in K$ and $y$ a target. Suppose $chevron.l a \, x - y chevron.r gt.eq 0$ for every $x in K$, with equality defining a face $F$. Assume also

$ chevron.l y \, x - y chevron.r = 0 quad \( x in F \) \, $

$ forall u in K quad exists w in K quad chevron.l u \, w - y chevron.r lt.eq 0 . $

#strong[Lemma 2.] These hypotheses imply $y in K$.

#strong[Proof.] Taking $u = a$ proves $F$ nonempty. Choose a point $z$ of least norm in $F$. For each $c > 0$ use the trial $\( c a + z \) \/ \( c + 1 \)$ to obtain $w_c in K$ satisfying

$ 0 lt.eq c chevron.l a \, w_c - y chevron.r lt.eq - chevron.l z \, w_c - y chevron.r . $

Take a convergent subsequence of the responses as $c$ tends to infinity. The right-hand side stays bounded. The limit $w$ lies in $F$ and satisfies $chevron.l z \, w - y chevron.r lt.eq 0$. The first variation along a segment at the minimum-norm point gives $chevron.l z \, w - z chevron.r gt.eq 0$. Subtraction yields $chevron.l z \, z - y chevron.r lt.eq 0$. By the first displayed assumption,

$ bar.v.double z - y bar.v.double_2^2 = chevron.l z \, z - y chevron.r - chevron.l y \, z - y chevron.r lt.eq 0 . $

Thus $y = z in K$. If the trial condition holds only on a dense subset, the set of pairs satisfying it is compact in $K times K$. Its projection onto the first coordinate remains compact and hence covers $K$.
]
#pagebreak()
#metadata("06c") <s06c>
#chapter(false, "6.2", "Testing a limit state by overlaps", sz:12.75pt, ld:0.78em, level:2, subtitle:"Replacing attainment by approximation")[
Apply Lemma 2 to Hermitian matrices with inner product $"Tr" A B$. Use the closure of the actual domain as the compact convex set. Let $P$ be the lowest spectral projection of $a$ with rank $r$ and put $y = P \/ r$. The variational principle gives the supporting inequality. Equality forces $x$ to be supported in $P$, hence

$ "Tr" y x = 1 \/ r = "Tr" y^2 . $

For each trial $u$ the least overlap in the closure is $lambda_min \( u \) lt.eq "Tr" u y$. This checks every hypothesis of Lemma 2. It gives $P \/ r in overline(K)$ directly without splitting any degenerate directions.

#strong[Two limits.] For a fixed input suppose the probability outside the layer in a candidate $sigma$ is $eta < 1$. Put $hat(sigma) = P sigma P \/ \( 1 - eta \)$. Project a purification of $sigma$ by $P ⊗ I$ and normalize. The squared overlap of the two purifying vectors is $1 - eta$. The pure-state distance formula and contractivity under partial trace give

$ 1 / 2 bar.v.double sigma - hat(sigma) bar.v.double_1 lt.eq sqrt(eta) . $

This only approximates some mathematical state supported on $P$. If $r > 1$, it may remain far from $P \/ r$. Lemma 2 uses other actual trials. Those extra directions promote the existence of a state in the layer to the existence of its uniform state. A check on a single input of a particular history cannot dispense with this distinction.
]
#pagebreak()
#metadata("07a") <s07a>
#chapter(false, "07", "A common Hamiltonian", sz:12.75pt, ld:0.78em, level:1, subtitle:"Symmetry–order conservation")[
#strong[Theorem 5.] Under the hypotheses of Theorem 4 there is a fixed Hermitian matrix $H$ on the whole apparatus such that

$ L \( X \) = - i \[ H \, X \] quad \( X in V \) \, #h(2em) T_t rho = e^(- i t H) rho e^(i t H) quad \( rho in K \) . $

We set $ℏ = 1$. There is no assumption that $L$ generates a positive semigroup on the entire matrix space. The theorem does not determine off-domain dynamics, interaction range or the additive constant of $H$ from the actual states.

#strong[Proof.] Work on $S$. The proof of Theorem 4 gives isospectrality throughout $overline(K)$, hence $T_t tau = tau$. For $X in V$ choose $epsilon.alt > 0$ small enough that

$ tau + epsilon.alt \( X - tau "Tr" X \) $

belongs to $overline(K) = V ∩ cal(D) \( S \)$. It follows that $T_t X$ and $X$ also have the same spectrum. Polarization of the quadratic trace gives preservation of $chevron.l X \, Y chevron.r = "Tr" X Y$. Comparing the coefficients linear in $a$ in $"Tr" \( X + a Y \)^3$ before and after translation gives

$ "Tr" \( T_t X \)^2 T_t Y = "Tr" X^2 Y = "Tr" T_t \( X^2 \) T_t Y . $

Since $V$ is closed under squaring and $T_t Y$ runs over $V$, we obtain $T_t \( X^2 \) = \( T_t X \)^2$. Polarizing again gives preservation of the Jordan product. Differentiation at zero shows that $L$ is skew-adjoint and obeys the derivation rule.
]
#pagebreak()
#metadata("07b") <s07b>
#chapter(false, "7.1", "Recovering the generator by linear algebra", sz:12.75pt, ld:0.78em, level:2, subtitle:"A common Hamiltonian")[
Write $X compose Y = \( X Y + Y X \) \/ 2$ and let $M_X Y = X compose Y$. Cyclicity of the trace makes $M_X$ symmetric on the real space $V$. Direct expansion gives

$ \[ M_X \, M_Y \] Z = 1 / 4 \[ \[ X \, Y \] \, Z \] . $

The right side obeys the Jordan derivation rule and the left side is skew-adjoint. Orthogonally project $L$, in the Hilbert--Schmidt inner product of real operators, onto the real span of these commutators. The residual $G$ is still a skew-adjoint derivation, so $\[ G \, M_X \] = M_(G X)$.

Use $"Tr"_V$ for the real operator trace on $V$. Skew-adjointness, orthogonality and cyclicity yield

$ 0 = "Tr"_V G \[ M_X \, M_Y \] = "Tr"_V \[ G \, M_X \] M_Y = "Tr"_V M_(G X) M_Y . $

Taking $Y = G X$ shows that the symmetric operator $M_(G X)$ has zero trace of its square. Hence $M_(G X) = 0$. Applying it to $I_S$ gives $G X = 0$. Thus $G = 0$. A finite real linear system gives coefficients $c_j$ with

$ L = sum_j c_j \[ M_(X_j) \, M_(Y_j) \] \, #h(2em) H = i / 4 sum_j c_j \[ X_j \, Y_j \] . $

The matrix $H$ is Hermitian and implements the formula of Theorem 5 on $V$. An arbitrary uncoupled Hermitian block extends it over the orthogonal complement of $S$. This proves the theorem. The argument uses the concrete matrix representation of a Jordan algebra and needs no classification of the finite-dimensional algebras \[3\].
]
#pagebreak()
#metadata("07c") <s07c>
#chapter(false, "7.2", "Delayed effects and mathematical extensions", sz:12.75pt, ld:0.78em, level:2, subtitle:"A common Hamiltonian")[
#strong[Corollary 2.] Under Theorem 5 each delay $h$ and effect $0 lt.eq E lt.eq I$ have a single initial effect reproducing the delayed probability on all actual inputs,

$ E_0 = e^(i h H) E e^(- i h H) \, #h(2em) "Tr" E_0 rho = "Tr" E T_h rho . $

Thus the delayed discrimination advantage on two actual statistical preparations is bounded by their initial half trace distance. The whole-state distance itself is conserved. If $V$ consists of all Hermitian matrices, the given linear equation agrees with the Hamiltonian commutator everywhere.

There is another extension using Jordan structure alone. Work on $S$ and let $Pi_V$ be trace-orthogonal projection onto $V$. If $R gt.eq 0$ and $Pi_V R$ has negative spectral projection $P$, J gives $P in V$. This would imply

$ 0 > "Tr" P Pi_V R = "Tr" P R gt.eq 0 \, $

a contradiction. Thus $Pi_V$ is positive, trace preserving and unital since $I_S in V$. The map $T_h Pi_V$ gives a positive trace-preserving extension \[4\]. Projection onto real symmetric matrices, for instance, averages transposition and identity. It can lose positivity in the presence of a spectator qubit. Theorem 5 also gives a unitary extension compatible with every static ancilla.

Different mathematical extensions can implement the same delay on the actual domain. The three-dimensional static example in Section 4.1 shows why positivity of one extension cannot certify the off-domain values of a separately specified equation. An internal controller\'s ability to read $E_0$ remains a further issue.
]
#pagebreak()
#metadata("08a") <s08a>
#chapter(false, "08", "From rare joint outcomes to one preparation", sz:12.75pt, ld:0.78em, level:1, subtitle:"Symmetry–order conservation")[
Can a many-copy experiment replace exact preparation? We first specify additional inputs for this limit.

#strong[Condition C.] A given family of Hermiticity- and trace-preserving real-linear translations $T_t$ acts on all Hermitian matrices of the apparatus. The one-copy set consists of all two-sided positive solutions,

$ K = { R in cal(D) \( S \) : T_t R gt.eq 0 med med forall t in bb(R) } . $

Here the domain is fixed on $S$, which may be the entire physical space. Use complex-linear extension to form tensor products. The allowed $g$-copy states $K_g$ include independent products of one-copy actual states. Each $Gamma in K_g$ satisfies $T_t^(⊗ g) Gamma gt.eq 0$ for every common time $t$. Copies may be correlated and need not be independently shiftable.

For a fixed nonzero projection $P$ write

$ q_g \( P \) = sup_(Gamma in K_g) "Tr" P^(⊗ g) Gamma . $

#strong[Theorem 6.] Under C, exactly one of the following alternatives holds.

#strong[Attainable.] An actual one-copy state is supported inside $P$. Then $q_g \( P \) = 1$ for every $g$.

#strong[Unattainable.] There is $a in \( 0 \, 1 \]$ independent of $g$ such that for every $g$,

$ q_g \( P \) lt.eq exp \( - g a^3 \/ 512 \) . $

Thus for the lowest projection of one fixed input, $q_g \( P \)^(1 \/ g) arrow.r 1$ along an unbounded subsequence already implies M for that input. Repeat the test separately for the required inputs. The supremum concerns allowed preparations. Implementing the joint projection remains a separate issue.
]
#pagebreak()
#metadata("08b") <s08b>
#chapter(false, "8.1", "A finite certificate for nonattainment", sz:12.75pt, ld:0.78em, level:2, subtitle:"From rare joint outcomes to one preparation")[
#strong[Proof of Theorem 6.] In the attainable case take a product of the one-copy state. Otherwise let $cal(D)_P$ be all mathematical states supported on $P$. By C, for every $R in cal(D)_P$ there are a time $t$ and an effect $E$ with $"Tr" E T_t R < 0$. A rank-one projection on a negative direction suffices. The strict inequality persists in a neighborhood of $R$.

Compactness gives a finite cover by pairs $\( t_j \, E_j \)$. Write $T_t^(*)$ for the trace adjoint and define

$ M_j = max \( 1 \, bar.v.double T_(t_j)^(*) E_j bar.v.double_oo \) \, #h(2em) X_j = T_(t_j)^(*) E_j \/ M_j . $

Then $bar.v.double X_j bar.v.double_oo lt.eq 1$. The compact convex set of vectors $\( "Tr" X_j R \)_j$ is disjoint from the closed nonnegative orthant. A strict separating normal can be taken nonnegative, since otherwise it is unbounded below on the orthant. Normalize its components to probabilities $p_j$. There is $a > 0$ such that

$ A = sum_j p_j X_j \, #h(2em) P A P lt.eq - a P \, #h(2em) bar.v.double A bar.v.double_oo lt.eq 1 . $

The compression inequality uses every pure state in $cal(D)_P$. For a fixed finite certificate the largest margin $a$ is obtainable by semidefinite programming. The single-witness argument is shorter, as shown in Section 8.4.

The matrices $X_j$ may come from different times and need not commute. Positivity for each common delay does not justify choosing a different delay for each member of the array.
]
#pagebreak()
#metadata("08c") <s08c>
#chapter(false, "8.2", "Exponential moments from common delays", sz:12.75pt, ld:0.78em, level:2, subtitle:"From rare joint outcomes to one preparation")[
Fix $Gamma in K_g$ and $0 < r lt.eq 1 \/ 2$. Let $B_j = I - r X_j$. Common-time positivity, preservation of trace and the effect bounds give

$ "Tr" B_j^(⊗ g) Gamma = "Tr" \( I - r E_j \/ M_j \)^(⊗ g) T_(t_j)^(⊗ g) Gamma lt.eq 1 . $

Write $A_i$ for $A$ acting on copy $i$. Define

$ H_g = sum_(i = 1)^g A_i \, #h(2em) Z \( s \) = "Tr" e^(- s H_g) Gamma \, #h(2em) Gamma_s = frac(e^(- s H_g \/ 2) Gamma e^(- s H_g \/ 2), Z \( s \)) . $

The auxiliary state $Gamma_s$ is used only for estimation. Its physical availability is unnecessary. The $A_i$ on distinct sites commute, so the exponential factors as a tensor product. For $s gt.eq 0$ we have $Z \( s \) gt.eq e^(- g s)$. The spectrum of $B_j$ lies in $\[ 1 \/ 2 \, 3 \/ 2 \]$. A similarity transform and the matrix exponential norm bound give

$ bar.v.double B_j^(1 \/ 2) e^(- s A \/ 2) B_j^(- 1 \/ 2) bar.v.double_oo lt.eq exp \( sqrt(3) thin s \/ 2 \) . $

Indeed, the transformed generator $B_j^(1 \/ 2) A B_j^(- 1 \/ 2)$ has norm at most $sqrt(3)$. Insert tensor powers of $B_j^(- 1 \/ 2) B_j^(1 \/ 2)$ on the two sides of the numerator of $"Tr" B_j^(⊗ g) Gamma_s$. For positive $Y$ use $"Tr" C Y C^dagger lt.eq bar.v.double C bar.v.double_oo^2 "Tr" Y$. This gives

$ "Tr" B_j^(⊗ g) Gamma_s lt.eq e^(\( 1 + sqrt(3) \) g s) lt.eq e^(3 g s) . $

Each step uses a single test index $j$. No operators belonging to distinct tests have been interchanged.
]
#pagebreak()
#metadata("08d") <s08d>
#chapter(false, "8.3", "From exponential moments to a joint probability", sz:12.75pt, ld:0.78em, level:2, subtitle:"From rare joint outcomes to one preparation")[
Let $macron(X)_j$ be the arithmetic mean of $X_j$ across the copies. Apply scalar log concavity to the spectral distribution of $B_j^(⊗ g)$. Using $ln \( 1 - u \) gt.eq - u - u^2$ for $\| u \| lt.eq 1 \/ 2$ gives

$ 3 g s gt.eq "Tr" Gamma_s ln \( B_j^(⊗ g) \) gt.eq - r g "Tr" macron(X)_j Gamma_s - g r^2 . $

Average with weights $p_j$ and set $r = a \/ 8$. For $0 lt.eq s lt.eq s_(*) = a^2 \/ 256$,

$ frac(\( ln Z \)' \( s \), g) = - frac("Tr" H_g Gamma_s, g) lt.eq r + 3 s \/ r lt.eq 7 a \/ 32 lt.eq a \/ 4 . $

Integration yields $Z \( s_(*) \) lt.eq e^(g a s_(*) \/ 4)$. On the other hand $P A P lt.eq - a P$ and $bar.v.double A bar.v.double_oo lt.eq 1$ give the Taylor estimate

$ P e^(s_(*) A) P lt.eq \( 1 - a s_(*) + s_(*)^2 e^(s_(*)) \/ 2 \) P lt.eq e^(- 3 a s_(*) \/ 4) P . $

For $B > 0$, $P lt.eq q B$ is equivalent to $bar.v.double P B^(- 1) P bar.v.double_oo lt.eq q$. Sandwich by $B^(- 1 \/ 2)$ and use equality of the nonzero spectra of the two product orders. Take $B = e^(- s_(*) A)$ and tensor the positive order inequality to obtain

$ "Tr" P^(⊗ g) Gamma lt.eq e^(- 3 g a s_(*) \/ 4) Z \( s_(*) \) lt.eq exp \( - g a^3 \/ 512 \) . $

The bound holds uniformly for all allowed joint states, proving the theorem. No separability, permutation symmetry or arbitrary extendibility of $Gamma$ was used.
]
#pagebreak()
#metadata("08e") <s08e>
#chapter(false, "8.4", "Single witnesses and remote conditioning", sz:12.75pt, ld:0.78em, level:2, subtitle:"From rare joint outcomes to one preparation")[
#strong[Separation at a single time.] If $bar.v.double X bar.v.double_oo lt.eq 1$ and $P X P lt.eq - a P$, put $r = a \/ 4$ and $B = I - r X$. A geometric series gives

$ P B^(- 1) P lt.eq \( 1 - r a + r^2 \/ \( 1 - r \) \) P lt.eq \( 1 - a^2 \/ 6 \) P . $

The first inequality in Section 8.2 now gives $q_g \( P \) lt.eq \( 1 - a^2 \/ 6 \)^g$. For rank-one $P$, the sole mathematical state supported there must lose positivity at some time if it is not actual under C. The stronger bound applies.

#strong[If remote conditioning is available.] A different short proof requires a compact one-copy set, independent products, compatible marginals and closure of the remaining array under positive-probability conditioning with $P$ on one member. Conditioning successively gives

$ q_g \( P \) lt.eq q_1 \( P \) q_(g - 1) \( P \) \, #h(2em) q_g \( P \) = q_1 \( P \)^g . $

Independent products give the lower bound. This version needs no global linear law of the kind assumed in C. The array of Section 3.3 has the required conditioning property. For the half-tick projection of Section 3.4 we obtain

$ q_g \( P_(+) \( 1 \/ 2 \) \) = (frac(1 + sqrt(41 \/ 45), 2))^g . $

Requiring only single-copy marginals to belong to $K$ cannot justify the product rule. For the ellipsoid, mix all-positive and all-negative pure $Z$ strings with weights $2 \/ 3 \, 1 \/ 3$. Each marginal is admissible, yet all-positive probability remains $2 \/ 3$ for any number of sites. This static marginal test says nothing about positivity under joint translation.
]
#pagebreak()
#metadata("09a") <s09a>
#chapter(false, "09", "Retaining a fraction of the lowest-layer bias", sz:12.75pt, ld:0.78em, level:1, subtitle:"Symmetry–order conservation")[
The previous section placed a lower bound on joint probability for one fixed projection. This section gives an alternative sufficient route. Exact preparation of particular pure states may remain unavailable. The cost is a uniform guarantee on all actual mixture trials of an array.

Let $K_g$ be the convex set of actual $g$-copy slices with joint support $S^(⊗ g)$ and $d_g = d^g$. Assume Background A and U for each array. Independent product histories are jointly realizable and evolve as independent products. Correlated histories are allowed. Each one-copy marginal must lie in the one-copy closure. Write $V_g = "span"_(bb(R)) K_g$ and $tau_g = I \/ d_g$.

#strong[Theorem 7.] Suppose that along an unbounded sequence of $g$ there is a common $alpha_g in \( 0 \, 1 \]$ for each $g$ such that every nonuniform full-rank $R in K_g$ satisfies

$ inf_(B in K_g) "Tr" R B lt.eq \( 1 - alpha_g \) \/ d_g + alpha_g lambda_min \( R \) . $

If $- ln alpha_g = o \( g \)$ along this sequence, every real-time translation preserves the trace norm of every Hermitian matrix in the one-copy space $V$. All actual one-copy histories are isospectral and the symmetry--order sum is conserved.

Here $alpha_g$ is the fraction of the shift from the uniform expectation towards the minimum that can be attained. It may tend to zero, for example as $alpha_g = \( 1 + g \)^(- 2)$. Neither exact attainment of the minimum nor prior availability of $tau_g$ is required. We first prove the norm statement, then use Theorem 8 for isospectrality.

To apply Theorem 7 to a fixed finite system, take that whole system as one unit. The array trials remain an additional physical accessibility hypothesis.
]
#pagebreak()
#metadata("09b") <s09b>
#chapter(false, "9.1", "Why the uniform state lies in the relative interior", sz:12.75pt, ld:0.78em, level:2, subtitle:"Retaining a fraction of the lowest-layer bias")[
#strong[Proof of Theorem 7.] Suppress array subscripts. Replace $K$ by its compact convex closure. The condition extends by continuity. Write $n$ for the present dimension, $tau = I \/ n$ and $alpha > 0$. For any $A in K$ take

$ c = alpha \/ \( 2 n \) \, #h(2em) Y = tau - c \( A - tau \) . $

Then $Y = \( 1 - alpha \) tau + alpha R$ where $R = tau - \( A - tau \) \/ \( 2 n \)$ is a density matrix since $lambda_max \( A \) lt.eq 1$. Choose $Z in K$ nearest to $Y$ in Hilbert--Schmidt norm. The nearest-point inequality gives

$ "Tr" \( Z - Y \) \( B - Y \) gt.eq bar.v.double Z - Y bar.v.double_2^2 #h(2em) \( B in K \) . $

The trial $U = \( Z + c A \) \/ \( 1 + c \)$ belongs to $K$ and satisfies $\( 1 + c \) \( U - tau \) = Z - Y$. The hypothesis gives $B in K$ with

$ "Tr" U B lt.eq \( 1 - alpha \) \/ n + alpha lambda_min \( U \) lt.eq "Tr" U Y . $

Since $B$ and $Y$ have equal trace, the nearest-point inequality forces $Z = Y$. Every $A$ therefore has a short reflected extension through $tau$ that belongs to $K$. Mixing $A$ with $Y$ yields $tau$. Take a finite affinely spanning family of choices of $A$. The convex hull of these positive and negative directions gives a relative neighborhood of $tau$.

This establishes relative interior in the closure without presupposing a procedure on arbitrary mathematical states or using $Y$ as an actual trial.
]
#pagebreak()
#metadata("09c") <s09c>
#chapter(false, "9.2", "A bounded extension from biased preparations", sz:12.75pt, ld:0.78em, level:2, subtitle:"Retaining a fraction of the lowest-layer bias")[
Let $Pi$ be trace-orthogonal projection onto the current $V$. Given $X in V$, take a small perturbation $tau + epsilon.alt \( X - tau "Tr" X \)$ in the relative neighborhood just obtained. Subtract the uniform contribution and divide by $epsilon.alt$. The hypothesis yields

$ min_(B in K) "Tr" X B lt.eq \( 1 - alpha \) "Tr" X \/ n + alpha lambda_min \( X \) . $

Consequently, for every mathematical state $R$,

$ \( 1 - alpha \) tau + alpha Pi R in K . $

Indeed, this point lies in $V$ and its expectation in any direction $X in V$ is at least the minimum on the left of the first display. A point outside the compact convex set $K$ would contradict this by strict separation. No positivity assumption on $Pi$ has entered.

Write $T_t^(\[ g \])$ for the translation of the array. It maps $K$ to itself. Apply it to the preceding inclusion and rearrange. Since both states have unit trace norm,

$ bar.v.double T_t^(\[ g \]) Pi R bar.v.double_1 lt.eq 2 \/ alpha - 1 . $

The positive and negative spectral parts of a Hermitian $Y$ are trace weights times density matrices whenever nonzero. The weights sum to $bar.v.double Y bar.v.double_1$. Thus

$ bar.v.double T_t^(\[ g \]) Pi Y bar.v.double_1 lt.eq \( 2 \/ alpha - 1 \) bar.v.double Y bar.v.double_1 . $

This bound is the same for either sign of time. It controls amplification of a linear extension, without claiming positivity on all inputs.
]
#pagebreak()
#metadata("09d") <s09d>
#chapter(false, "9.3", "Tensor powers remove subexponential cost", sz:12.75pt, ld:0.78em, level:2, subtitle:"Retaining a fraction of the lowest-layer bias")[
Restore the array subscripts. Let $X in V$ be any one-copy Hermitian matrix, possibly with negative eigenvalues. Expand $X^(⊗ g)$ using a finite real combination of actual states. Independent product histories and U give

$ X^(⊗ g) in V_g \, #h(2em) T_t^(\[ g \]) X^(⊗ g) = \( T_t X \)^(⊗ g) . $

The array equation need not coincide with a tensor power of the one-copy translation on arbitrary correlated inputs. We used consistency only on the independent products spanning this particular matrix. The previous bound and trace-norm multiplicativity give

$ bar.v.double T_t X bar.v.double_1^g lt.eq \( 2 \/ alpha_g - 1 \) bar.v.double X bar.v.double_1^g . $

Take $g$th roots and pass to the specified subsequence. Since $ln \( 2 \/ alpha_g - 1 \) = o \( g \)$ this proves nonexpansion. Applying the same result to $- t$ and $T_t X$ proves equality.

We also need $I_S$ in the one-copy space $V$. For any array passing the test, $tau_g$ is in the array closure. If every one-copy marginal belongs to the one-copy closure, partial trace yields $tau in overline(K)$. This is the marginal compatibility assumed in this section. Directly assuming $I_S in V$ would also suffice. The next theorem gives the remaining step.

#strong[Quantitative converse.] If some nonzero $X$ has ratio $b = bar.v.double T_t X bar.v.double_1 \/ bar.v.double X bar.v.double_1 > 1$, every admissible $alpha_g$ must satisfy $alpha_g lt.eq 2 \/ \( 1 + b^g \)$. In Theorem 2, take $Z$ tensored with a uniform auxiliary in logical coordinates to get $b = 3$.
]
#pagebreak()
#metadata("09e") <s09e>
#chapter(false, "9.4", "Trace-norm rigidity on a subspace", sz:12.75pt, ld:0.78em, level:2, subtitle:"Retaining a fraction of the lowest-layer bias")[
#strong[Theorem 8.] Let $V$ be a real subspace of finite Hermitian matrices containing the identity. Let $T_t$ be a continuous one-parameter group of trace-preserving real-linear trace-norm isometries of $V$. Then $T_t I = I$ and the spectrum of every $X in V$ is preserved with multiplicities. Closure under squaring is unnecessary.

#strong[Lemma 3.] If $B > 0$, $Y = Y^dagger$ and $lambda mapsto bar.v.double Y - lambda B bar.v.double_1$ is piecewise affine with finitely many pieces, then $Y$ and $B$ commute.

#strong[Proof.] Induct on dimension. If $B^(- 1 \/ 2) Y B^(- 1 \/ 2)$ has just one distinct eigenvalue, $Y$ is a scalar multiple of $B$. Otherwise select an open interval between consecutive distinct eigenvalues, avoiding every breakpoint. On this interval $D_lambda = Y - lambda B$ is invertible and indefinite by invariance of inertia under congruence.

For invertible Hermitian $D$ the maximization

$ bar.v.double D bar.v.double_1 = max_(- I lt.eq C lt.eq I) "Tr" C D $

has the unique solution $"sgn" D$. In an eigenbasis of $D$ the diagonal entries are forced to their respective signs. Positivity of $I plus.minus C$ forces the associated off-diagonal entries to vanish.

Take the optimizer $C$ at one interior point. The affine function $"Tr" C D_lambda$ lies below the affine norm on this interval and agrees at an interior point. It agrees throughout. Thus $C$ commutes with every $D_lambda$ there, hence with $Y$ and $B$. Both sign subspaces are nonzero and give a common reducing decomposition.
]
#pagebreak()
#metadata("09f") <s09f>
#chapter(false, "9.5", "Recovering every multiplicity from the norm", sz:12.75pt, ld:0.78em, level:2, subtitle:"Retaining a fraction of the lowest-layer bias")[
In this reducing decomposition both block norms are convex functions whose sum is the original piecewise affine norm. On each affine interval the two nonnegative convexity gaps add to zero. Each block norm is therefore affine there as well. Apply induction to the two blocks to get $\[ Y \, B \] = 0$. This proves Lemma 3.

#strong[Proof of Theorem 8.] For a Hermitian matrix, positivity is equivalent to equality of trace and trace norm. Thus $T_t \, T_(- t)$ preserve order in $V$. Write $B_t = T_t I$. Take $c$ large enough that $T_(- t) I lt.eq c I$. Then $I lt.eq c B_t$ and $B_t > 0$.

For any $Y in V$ set $X = T_(- t) Y$. Isometry gives

$ bar.v.double Y - lambda B_t bar.v.double_1 = bar.v.double X - lambda I bar.v.double_1 = sum_j \| lambda_j \( X \) - lambda \| . $

Lemma 3 shows that $B_t$ commutes with all of $V$. The entire family $B_t$ is simultaneously diagonalizable. Its real span $W$ is translation invariant. In that basis the trace-norm unit ball of $W$ is a section of a finite-dimensional $ell^1$ ball by a subspace, a polytope with finitely many vertices. A continuous group fixes this finite vertex set pointwise. Hence it fixes their span $W$, in particular $I = B_0$.

The displayed absolute-value sum is now identical before and after translation. At each real $a$ the right derivative minus the left derivative equals twice the multiplicity of $a$. All multiplicities agree. This proves Theorems 8 and 7.
]
#pagebreak()
#metadata("09g") <s09g>
#chapter(false, "9.6", "Delayed discrimination and the cost of retries", sz:12.75pt, ld:0.78em, level:2, subtitle:"Retaining a fraction of the lowest-layer bias")[
Let $A \, B$ be two known statistical preparations of a finite group. The initial half trace distance $d_0 = bar.v.double A - B bar.v.double_1 \/ 2$ is the maximum probability gap over mathematical binary readouts \[5\]. If a delayed readout has probabilities $p \, q$ and one initial effect approximates each to error at most $epsilon.alt$, then

$ \| p - q \| lt.eq d_0 + 2 epsilon.alt . $

The working records in Section 3.2 have $d_0 = 1 \/ 3$ and $\( p \, q \) = \( 1 \, 0 \)$, hence $epsilon.alt gt.eq 1 \/ 3$. Reading $J_0$ initially attains equality. A common error guarantee of $1 \/ 8192$ fails on this apparatus.

#strong[Parity mixtures.] Mix products of $g$ copies uniformly within each label parity to obtain $A_g \, B_g$. Expansion gives

$ A_g - B_g = 2^(1 - g) \( A - B \)^(⊗ g) \, #h(2em) bar.v.double A_g - B_g bar.v.double_1 \/ 2 = d_0^g . $

The product of the delayed $J_1$ signs distinguishes the preparations perfectly. For $m$ independent initial retries the difference of output probabilities is at most $m d_0^g$, by telescoping the difference of the product states. For advantage $a > 0$ this gives $ln \( m \/ a \) gt.eq g ln 3$. Repeating the same group $N$ times gives initial distance at most $N 3^(- g)$. By itself this last estimate gives no positive exponent in $N$ at fixed $g$.

The example separates the guarantees associated with a common effect, arbitrary group size and small preparation cost. The array hypothesis in Theorem 7 explicitly covers all actual mixture backgrounds.
]
#pagebreak()
#metadata("09h") <s09h>
#chapter(false, "9.7", "Amplifying a single quadratic advantage", sz:12.75pt, ld:0.78em, level:2, subtitle:"Retaining a fraction of the lowest-layer bias")[
Let $F$ index a pair of preparations of initial half trace distance $d_F \( 0 \)$. Use $A \, B$ for the delayed states and put $M = \( A + B \) \/ 2$ and $C = \( A - B \) \/ 2$. Under equal priors, for a delayed projective measurement $E_j$ write $p_j = "Tr" M E_j$ and $z_j = "Tr" C E_j \/ p_j$, omitting zero probabilities. The posterior mean of the label is $z_j$. Define $w = sum_j p_j z_j^2$ and let $w_F \( h \)$ be the supremum over such measurements. Since $\| z_j \| lt.eq 1$, $w$ is bounded by the current half trace distance.

#strong[Corollary 3.] Suppose all finite repetitions, parity samplings and their joint decisions are available. Whenever the sum of delayed errors is sufficiently small, suppose one initial effect approximates both probabilities to some fixed $epsilon.alt < 1 \/ 2$. Then $w_F \( h \) lt.eq d_F \( 0 \)$.

#strong[Proof.] Suppose a readout gives $w > d = d_F \( 0 \)$. Take the parity mixture of $k$ copies, of initial distance $d^k$. The delayed distributions are $\( 1 plus.minus Z \) product_i p_(j_i)$ with $Z = product_i z_(j_i)$. Their square-root overlap satisfies

$ bb(E) sqrt(1 - Z^2) lt.eq 1 - w^k \/ 2 . $

Draw $m$ independent mixtures under the same new label and choose the more likely label. The error sum is at most the $m$th power of the overlap, while the initial distance is at most $m d^k$. Set $m = ceil.l 2 ln \( 1 \/ eta \) \/ w^k ceil.r$ and take $k$ sufficiently large. Both are at most $eta$. Section 9.6 forces $epsilon.alt gt.eq 1 \/ 2 - eta$, a contradiction.

This implication from common precision at unrestricted group sizes to the discrimination bound uses no conservation assumption.
]
#pagebreak()
#metadata("10a") <s10a>
#chapter(false, "10", "What an internal record can do", sz:12.75pt, ld:0.78em, level:1, subtitle:"Symmetry–order conservation")[
#strong[Proposition 1. Support of an exact record.] Fix an actual whole state $rho$ of full rank on $S$ and a proper spectral projection $P$. Suppose ignoring the outcomes recovers the entire current state and the same record effect $0 lt.eq R lt.eq I$ reads one and zero on the two branches. The compression of $R$ to $S$ must equal $P$.

#strong[Proof.] By Section 2.2 the two branch states are faithful on $P$ and $I_S - P$, respectively. The first gives $"Tr" \( I - R \) sigma_1 = 0$, so $\( I - R \) P = 0$. The second gives $R \( I_S - P \) = 0$. Combine the two equations.

If $S$ is the whole space and a specified independent record factor can read only $I_("rest") ⊗ R_0$, we must already have $P = I_("rest") ⊗ R_0$. A general whole-system spectral projection lacks this tensor form. Adding a blank register omitted from the original accounting changes the whole input and the problem itself.

This conclusion concerns the same instant and the same whole state, with exact reconstruction of the matrix on ignoring the outcome. If writing a record may change the whole state, or decoding occurs later, first-order agreement must be checked anew. The argument allows reading an existing classical record on promised inputs.

The existence of canonical conditional histories suffices for isospectrality. If producing a branch also means measuring the original apparatus and retaining a readable flag, the extra record constraint applies.
]
#pagebreak()
#metadata("10b") <s10b>
#chapter(false, "10.1", "Universal programs and promised inputs", sz:12.75pt, ld:0.78em, level:2, subtitle:"What an internal record can do")[
#strong[Proposition 2. Orthogonality of exact sharp programs \[6\].] Let $0 lt.eq G lt.eq I$ be one fixed effect on finite-dimensional data and program spaces. If program states $alpha \, beta$ implement distinct projections $P \, Q$ on every data input, their supports must be orthogonal.

#strong[Proof.] A product of a vector in the certain subspace of $P$ and a support vector of $alpha$ lies in the eigenvalue-one space of $G$. In the spectral decomposition of $alpha$, every positive-weight expectation is at most one and their average is one. The same argument for impossible outcomes gives the kernel. If $\( I - Q \) P eq.not 0$, choose $psi in "ran" P$ and $phi.alt in ker Q$ with $chevron.l psi \, phi.alt chevron.r eq.not 0$. For any program support vectors $a \, b$,

$ 0 = chevron.l psi ⊗ a \, phi.alt ⊗ b chevron.r = chevron.l psi \, phi.alt chevron.r chevron.l a \, b chevron.r . $

If $\( I - Q \) P = 0$, distinctness implies $\( I - P \) Q eq.not 0$ and one can exchange them. This proves orthogonality.

A fixed finite program register therefore cannot implement a continuum of different sharp projections exactly on all unknown data inputs. A guarantee restricted to two candidates may lack the cross inputs needed for this argument.

#strong[Scope.] Theorem 3 permits a preparation chosen separately for each trial. Proposition 2 concerns a fixed joint effect. The former entails no universal exact programmer. A program dimension bound alone cannot disprove first-order conditions on specified inputs.
]
#pagebreak()
#metadata("10c") <s10c>
#chapter(false, "10.2", "Near certainty and finite time steps", sz:12.75pt, ld:0.78em, level:2, subtitle:"What an internal record can do")[
Fix a projection $P$ and time $t$. Suppose branch readings $q_i$ lie in the unit interval on the real line, are twice differentiable and obey $\| q''_i \| lt.eq B$. For nominal outcomes $b_i in { 0 \, 1 }$ choose $f_i = q_i$ or $1 - q_i$ so that $f_i \( t \) = \| q_i \( t \) - b_i \|$. From

$ 0 lt.eq f_i \( t + u \) lt.eq f_i \( t \) + u f'_i \( t \) + B u^2 \/ 2 $

take $u$ of sign opposite to the derivative with magnitude $sqrt(2 f_i \( t \) \/ B)$. Then $\| q'_i \( t \) \| lt.eq sqrt(2 B f_i \( t \))$. A bounded affine function is constant when $B = 0$. For $f_i \( t \) = 0$ use the interior extremum.

Suppose the average certainty error under the fixed initial weights $w_i$ is at most $eta$. If the original probability agrees with the average reading to within $delta$ at both $t \, t + Delta$, Cauchy--Schwarz and Taylor expansion give

$ \| p \( t + Delta \) - p \( t \) \| lt.eq 2 delta + Delta sqrt(2 B eta) + B Delta^2 \/ 2 . $

Here $Delta > 0$. Put $g_P \( t \) = p' \( t \)$. If also $\| p'' \| lt.eq B_0$, then

$ \| g_P \( t \) \| lt.eq 2 delta \/ Delta + sqrt(2 B eta) + \( B + B_0 \) Delta \/ 2 . $

A fixed positive slope therefore precludes bounded curvature together with $eta arrow.r 0$ and $delta = o \( Delta \)$. If the same fixed readout passes the two-point check at every step over a delay $h$, the total error in $n$ equal steps is at most $2 n delta + h sqrt(2 B eta) + B h^2 \/ \( 2 n \)$. Readings of different moving spectral projections cannot simply be telescoped.
]
#pagebreak()
#metadata("10d") <s10d>
#chapter(false, "10.3", "An exact speed for the spectrum", sz:12.75pt, ld:0.78em, level:2, subtitle:"What an internal record can do")[
#strong[Proposition 3.] For a finite-dimensional $C^1$ history write $x \( t \)$ for the ordered eigenvalue vector. Sum over distinct eigenvalues at each instant and define

$ v_("sp") \( t \) = 1 / 2 sum_lambda \| "Tr" P_lambda dot(rho)_t \| . $

Then $v_("sp") \( t \) = bar.v.double dot(x) \( t \) bar.v.double_1 \/ 2$ almost everywhere. Hence

$ 1 / 2 bar.v.double x \( u \) - x \( t \) bar.v.double_1 lt.eq integral_t^u v_("sp") \( s \) thin d s #h(2em) \( t < u \) . $

#strong[Proof.] The variational bound for Hermitian perturbations makes each ordered eigenvalue locally Lipschitz on compact time intervals, hence absolutely continuous and differentiable almost everywhere \[7\]. At times when all components are differentiable, equal consecutive eigenvalues have equal derivatives, since their nonnegative gaps attain a minimum of zero.

Isolate a degenerate cluster by a small contour. Continue its projection $P \( s \)$ nearby at fixed rank. The resolvent integral gives differentiability of $P \( s \)$. Differentiating $P^2 = P$ makes both diagonal blocks of $dot(P)$ vanish, while $rho_t$ is block diagonal in this decomposition. Thus $"Tr" dot(P) rho_t = 0$. The sum of the eigenvalue derivatives in the cluster is $"Tr" P dot(rho)_t$. Within the cluster the derivatives have the same sign, so the absolute values may be summed blockwise. Integration gives the second claim.

For the full-rank trajectory of Theorem 2 the spectrum moves monotonically from tick zero to tick one. Both sides of the bound equal $1 \/ 4$. This lower-bounds the integrated first-order discrepancies across all spectral blocks.
]
#pagebreak()
#metadata("10e") <s10e>
#chapter(false, "10.4", "What a discrete calibration can miss", sz:12.75pt, ld:0.78em, level:2, subtitle:"What an internal record can do")[
For the system in Section 3.4 choose the current top spectral projection at each instant and define $g \( t \) = "Tr" P_(+) \( t \) dot(Omega)_t$. The chosen projection is frozen during each differentiation. Write $e \( t \) = \( 1 - h_t \) \/ 2$ for the smallest attainable single-branch certainty error.

At zero $g = 0$ and $e = 1 \/ 3$. The rate vanishes even though the required endpoints are unavailable. At one both quantities vanish. Halfway,

$ e = frac(1 - sqrt(41 \/ 45), 2) \, #h(2em) g = frac(pi, 4 sqrt(5)) . $

The maximum of $g$ occurs earlier. Use $v_t^2 = \( 1 + 8 sin^2 theta \) \/ 9$ and Section 3.5. Setting $u = sin^2 theta$ reduces the calculation to maximizing $u \( 1 - u \) \/ \( 1 + 8 u \)$ at $u = 1 \/ 4$. Thus on $0 lt.eq t lt.eq 1$,

$ g \( 1 \/ 3 \) = pi \/ 8 = max_t g \( t \) . $

Even exact repeatable working records at integer ticks need not supply the spectral branches at intervening times.

#fig("figures/slope.svg", "Figure 3. Green gives the frozen readout derivative per tick. Brown gives the minimum certainty error. Guides mark one third and one half of a tick.")
]
#pagebreak()
#metadata("11a") <s11a>
#chapter(false, "11", "An infinitesimal test for positive extensions", sz:12.45pt, ld:0.71em, level:1, subtitle:"Symmetry–order conservation")[
Section 7 obtained a common unitary implementation from lowest-layer preparations. Here we fit the evolution of a basis of actual inputs over very short positive delays. This test does not require preparing all canonical conditional states.

Under Background A and U choose a basis $rho_1 \, dots.h \, rho_m$ of $V$ from $K$. Let $cal(P)$ consist of real-linear maps on all Hermitian matrices of the apparatus that are positive and trace preserving. We assume neither complete positivity nor invertibility. Define

$ delta \( h \) = min_(Phi in cal(P)) max_j 1 / 2 bar.v.double Phi rho_j - T_h rho_j bar.v.double_1 . $

Positive trace-preserving maps contract the trace norm on Hermitian inputs, as seen by separating the positive and negative parts. Thus $cal(P)$ is closed and bounded. The minimum is attained.

#strong[Theorem 9.] The following are equivalent.

#strong[\(a)] There is a sequence $h_n arrow.b 0$ with $delta \( h_n \) \/ h_n arrow.r 0$.

#strong[\(b)] For every $h > 0$ some linear positive trace-preserving map on the full space implements $T_h$ on all actual inputs.

#strong[\(c)] A fixed whole-system Hamiltonian $H$ gives $L \( X \) = - i \[ H \, X \]$ for all $X in V$.

If they fail, $delta \( h \) \/ h$ has a strictly positive limit as $h arrow.b 0$. Its value may depend on the actual basis. Whether it vanishes is independent of that choice.

Unitary conjugation proves (c) implies (b), and (b) implies (a) directly. We prove the other two implications below. When passing from (b) to (c) we allow separate choices of extension for each delay. They need not satisfy a semigroup law on inaccessible inputs.
]
#pagebreak()
#metadata("11b") <s11b>
#chapter(false, "11.1", "From short-time error to every delay", sz:12.75pt, ld:0.78em, level:2, subtitle:"An infinitesimal test for positive extensions")[
#strong[From (a) to (b).] Choose a minimizer $Phi_n$ for step $h_n$. The sum of absolute coordinates of an actual state in the chosen basis has a uniform bound $C$ since the coordinate map is continuous and $K$ is bounded. The one-step half trace distance error on any actual state is therefore at most $C delta \( h_n \)$.

Fix $t > 0$ and set $k_n = floor.l t \/ h_n floor.r$. Telescope along the true trajectory. The outer powers of $Phi_n$ in each summand are contractions, so

$ 1 / 2 bar.v.double Phi_n^(k_n) rho - T_(k_n h_n) rho bar.v.double_1 lt.eq k_n C delta \( h_n \) arrow.r 0 . $

Extract a convergent subsequence of these powers in compact $cal(P)$. Continuity of the actual translations makes the limit a common extension of $T_t$.

#strong[Negative delays.] Fix $t > 0$. For every integer $l$, $T_(l t)$ takes our actual basis into states. These operators are uniformly bounded on $V$. Take a strictly increasing sequence $n_j$ with diverging gaps along which $T_(n_j t)$ converges. Write $l_j = n_(j + 1) - n_j$. Then

$ T_(l_j t) - I = \( T_(n_(j + 1) t) - T_(n_j t) \) T_(- n_j t) arrow.r 0 . $

Condition (b) gives positive trace-preserving extensions for $\( l_j - 1 \) t$. A subsequential limit extends $T_(- t)$. The resulting backward map need only invert the forward extension on $V$.

Choose an actual state $R$ of full rank relative to $S$. Every positive matrix supported on $S$ is bounded above by some $c R$. Positivity and $Phi R = T_t R$ keep its image supported on $S$. We henceforth restrict extensions to $S$, where $R > 0$.
]
#pagebreak()
#metadata("11c") <s11c>
#chapter(false, "11.2", "Observables fixed by all zero-delay maps", sz:12.75pt, ld:0.78em, level:2, subtitle:"An infinitesimal test for positive extensions")[
#strong[From (b) to (c).] Let $cal(N)_t$ consist of the trace duals of all extensions on $S$ implementing time $t$. Thus $N in cal(N)_t$ is positive and unital, and

$ "Tr" rho N \( X \) = "Tr" T_t rho X #h(2em) \( rho in K \, med X = X^dagger \) . $

Composition adds the times. Introduce the common fixed space

$ J = ⋂_(N in cal(N)_0) ker \( N - I \) . $

It contains $I_S$. In finite dimension, adding a map that removes any excess direction strictly reduces the dimension. Finitely many maps $N_1 \, dots.h \, N_k$ give the same intersection. Include the identity if needed.

Every unital positive map satisfies $N \( X^2 \) gt.eq N \( X \)^2$. For $X = sum_j x_j P_j$ the difference equals

$ sum_j \( x_j I - N \( X \) \) thin N \( P_j \) thin \( x_j I - N \( X \) \) . $

Also $N_i^(*) R = R$. Thus each $N_i$ contracts the real Hilbert norm $bar.v.double X bar.v.double_R^2 = "Tr" R X^2$. If their average $A$ fixes $X$, the average of the squared distances from $N_i X$ to $X$ is at most zero. The fixed space of $A$ is precisely $J$.

Average the first $n$ nonnegative powers of $A$. The limit is a projection $E$. On $ker \( I - A \)$ each average acts identically. On $"ran" \( I - A \)$ it tends to zero by telescoping. The intersection is trivial, and their dimensions sum to the full dimension. Hence

$ E in cal(N)_0 \, #h(2em) E^2 = E \, #h(2em) "ran" E = J . $
]
#pagebreak()
#metadata("11d") <s11d>
#chapter(false, "11.3", "Independence of the compressed action", sz:12.75pt, ld:0.78em, level:2, subtitle:"An infinitesimal test for positive extensions")[
For $X in J$, the difference $E \( X^2 \) - X^2$ is positive and has zero expectation in the faithful state $R$. Hence $E \( X^2 \) = X^2$, so $J$ is closed under squares and the Jordan product. Replace $X$ by $X + u Y$ in the square inequality for both signs of real $u$. The constant term vanishes, forcing the linear term to vanish. For any Hermitian $Y$ we obtain

$ E \( X compose Y \) = X compose E \( Y \) \, #h(2em) E M_X = M_X E . $

This property will transfer the action on $J$ back to the whole apparatus.

Pick any $N_t in cal(N)_t$ and set $C_t = E N_t \|_J$. Every reverse choice $C_(- t)$ is its two-sided inverse. Indeed, both $E N_(- t) E N_t$ and $E N_t E N_(- t)$ belong to $cal(N)_0$ and hence fix $J$ pointwise. Fixing one inverse proves uniqueness of the forward choice. Composing again gives

$ C_(t + u) = C_t C_u \, #h(2em) C_0 = I_J . $

Let $t_n arrow.r t$ and choose corresponding extensions. By compactness, every subsequence has a convergent further subsequence. The limit belongs to $cal(N)_t$. Its compression is always $C_t$, proving continuity.

Both $C_t$ and its inverse are unital and positive. Apply the square inequality to $C_t$ and then to its inverse on $J$. This yields $C_t \( X^2 \) = \( C_t X \)^2$. The inequality is available from the full-space composition $E N_t$. Thus $C_t$ is a continuous one-parameter group of Jordan automorphisms on $J$.
]
#pagebreak()
#metadata("11e") <s11e>
#chapter(false, "11.4", "Lifting the generator to the whole system", sz:12.75pt, ld:0.78em, level:2, subtitle:"An infinitesimal test for positive extensions")[
For small $b > 0$, $B = integral_0^b C_s thin d s$ is invertible since $B \/ b arrow.r I_J$. The product $C_t B = integral_t^(t + b) C_s thin d s$ is differentiable. Thus $C_t$ is differentiable, and its generator $G$ is a Jordan derivation of $J$.

Section 7.1 used skew symmetry. Here equip $J$ with the real inner product

$ gamma \( X \, Y \) = "Tr"_J \( M_X M_Y \) . $

It is positive definite since $M_X$ is self-adjoint for the ordinary trace inner product and $M_X I_S = X$. Each derivation $A$ satisfies $\[ A \, M_X \] = M_(A X)$. Cyclicity gives $gamma \( A X \, Y \) + gamma \( X \, A Y \) = 0$. Hence $- "Tr"_J \( A B \)$ is a positive definite inner product on derivations.

A derivation $A$ orthogonal to every $\[ M_X \, M_Y \]$ satisfies

$ 0 = "Tr"_J A \[ M_X \, M_Y \] = "Tr"_J M_(A X) M_Y = gamma \( A X \, Y \) . $

Thus $A = 0$ and $G$ is a real linear combination of these commutators. Use the same combination on the full space as in Section 7.1 to obtain $i \[ H \, dot.op \]$. Its exponential $U_t \( X \) = e^(i t H) X e^(- i t H)$ commutes with $E$ because each $M_X$ does. It restricts to $C_t$ on $J$.

For every actual state $rho$ and every Hermitian readout $Y$,

$ "Tr" T_t rho Y = "Tr" rho N_t E \( Y \) = "Tr" rho C_t E \( Y \) = "Tr" rho U_t \( Y \) . $

Here $E^(*)$ fixes the actual states at both endpoints. This proves $T_t rho = e^(- i t H) rho e^(i t H)$, giving (c). Extend $H$ by zero on $S^perp$.
]
#pagebreak()
#metadata("11f") <s11f>
#chapter(false, "11.5", "Short-time slope of the best extension error", sz:12.75pt, ld:0.78em, level:2, subtitle:"An infinitesimal test for positive extensions")[
Put $upright(bold(a)) = \( rho_j \)_j$ and $upright(bold(v)) = \( L rho_j \)_j$. Equip matrix tuples with the maximum of their component half trace norms. Define the compact convex set

$ cal(C) = { \( Phi rho_j \)_j : Phi in cal(P) } . $

It contains $upright(bold(a))$. Since $T_h = exp \( h L \)$ and distance is 1-Lipschitz,

$ frac(delta \( h \), h) = "dist" #scale(x: 120%, y: 120%)[\(] upright(bold(v)) \, \( cal(C) - upright(bold(a)) \) \/ h #scale(x: 120%, y: 120%)[\)] + O \( h \) . $

The sets inside the distance increase as $h arrow.b 0$ by convexity. Writing $Q$ for the closure of their union yields

$ lim_(h arrow.b 0) frac(delta \( h \), h) = "dist" \( upright(bold(v)) \, Q \) . $

Zero distance gives (a). Failure of (c) forces strictly positive distance. This completes Theorem 9. To decide whether the slope vanishes, solve the real linear equations $- i \[ H \, rho_j \] = L rho_j$ with a single Hermitian unknown $H$.

#strong[An explicit slope.] For the bare signal of Section 3 take $n = \( e_x + e_z \) \/ sqrt(2)$. Use as a basis the actual states with Bloch vectors $plus.minus n \/ 3 \, e_y \/ 3 \, e_z \/ 3$. In the $x \, z$ plane the generator is

$ A = pi / 2 mat(delim: "(", 0, 3; - 1 \/ 3, 0) . $

Its symmetric part has top eigenvector $n$ with eigenvalue $2 pi \/ 3$. The half trace distance of the first two states increases at rate $2 pi \/ 9$. Any common positive extension therefore has worst single-input error slope at least $pi \/ 9$. Fit with the genuine rotation generated by the skew part. Since the symmetric part has norm $2 pi \/ 3$, this gives the matching upper bound $pi \/ 9$. The distance for this basis is exactly $pi \/ 9$.
]
#pagebreak()
#metadata("12a") <s12a>
#chapter(false, "12", "Recovering dynamics from discrimination", sz:12.75pt, ld:0.78em, level:1, subtitle:"Symmetry–order conservation")[
We complete the passage from the bound in Section 9.7 to a common Hamiltonian. Assume Background A, U and availability of product histories and finite mixtures for any finite number of independent copies. A comparison $F$ ranges over all pairs of such mixture tables on $g$ copies. Joint projective readouts are allowed.

#strong[Theorem 10.] Suppose that for every $h > 0$ and every $F$,

$ w_F \( h \) lt.eq d_F \( 0 \) . $

Then one common Hamiltonian implements all actual single-system translations. Conversely, such a Hamiltonian implies the bound. Even $K_g d_F \( 0 \)$ on the right suffices if $K_g gt.eq 1$ and $ln K_g = o \( g \)$.

#strong[Removing the factor.] Suppose some measurement on a $g$-copy pair gives $w > d_F \( 0 \)$. Form the parity mixture of $k$ copies of the pair. By Section 9.7 its attainable score is $w^k$ and its initial distance is $d_F \( 0 \)^k$. Zero initial distance already contradicts the relaxed bound. Otherwise $ln K_(k g) gt.eq k ln \( w \/ d_F \( 0 \) \)$, contradicting subexponential growth.

Fix $h$ and write $d_0 = d_F \( 0 \)$ and $d_h = d_F \( h \)$. For the optimal binary discrimination projection at the delayed end, $sum_j p_j \| z_j \| = d_h$. Cauchy--Schwarz gives

$ d_h^2 lt.eq w_F \( h \) lt.eq d_0 \, #h(2em) 1 - d_0 lt.eq 2 \( 1 - d_h \) . $

The second inequality controls the sum of the two errors. To remove the factor of two we vary the priors, repeat the experiment and use finite-dimensional recurrence. The converse follows from unitary invariance of the distance and $w_F \( h \) lt.eq d_h$.
]
#pagebreak()
#metadata("12b") <s12b>
#chapter(false, "12.1", "Changing priors with independent flags", sz:12.75pt, ld:0.78em, level:2, subtitle:"Recovering dynamics from discrimination")[
For two whole states $A \, B$ define

$ e_lambda \( A \, B \) = min_(0 lt.eq E lt.eq I) "Tr" #scale(x: 120%, y: 120%)[\(] A \( I - E \) + lambda B E #scale(x: 120%, y: 120%)[\)] \, #h(2em) lambda > 0 . $

The positive spectral projection of $A - lambda B$ is optimal. Use $e_lambda \( 0 \) \, e_lambda \( h \)$ for the initial and delayed values. Since $e_1 = 1 - d$, Section 12 gives the equal-weight bound. We now show

$ e_lambda \( 0 \) lt.eq 2 e_lambda \( h \) . $

A singleton actual domain already gives conservation. Otherwise choose distinct actual single-system states $P \, Q$. Injectivity of $T_h$ on $V$ makes $P_h \, Q_h$ distinct. For $0 < lambda lt.eq 1$ append $l$ independent flags to the original $g$ systems and compare

$ A ⊗ P^(⊗ l) \, #h(2em) lambda B ⊗ P^(⊗ l) + \( 1 - lambda \) B ⊗ Q^(⊗ l) . $

The initial equal-weight error sum is at least $e_lambda \( 0 \)$. Drop the nonnegative term involving $Q$. Taking the partial expectation in the common flag state $P^(⊗ l)$ produces a valid effect on the original group.

At the delayed end, use a binary readout with different probabilities in $P_h \, Q_h$ on each flag. Decide by the empirical frequency. The error tends to zero as $l$ increases. On a verdict of $Q$ choose the second table. On a verdict of $P$ use the original optimal weighted projection. The error sum is at most $e_lambda \( h \) + o \( 1 \)$. Apply the equal-weight bound to the enlarged pair and pass to the limit. For $lambda > 1$ exchange the labels and restore the overall factor.
]
#pagebreak()
#metadata("12c") <s12c>
#chapter(false, "12.2", "Spectral overlap and optimal error", sz:12.75pt, ld:0.78em, level:2, subtitle:"Recovering dynamics from discrimination")[
Let $A = sum_a a P_a$ and $B = sum_b b Q_b$. For $0 < s < 1$ put

$ Q_s \( A \, B \) = "Tr" A^s B^(1 - s) = sum_(a \, b > 0) a^s b^(1 - s) "Tr" P_a Q_b . $

Each term is nonnegative. For a fixed positive pair $a \, b$ take $lambda = a \/ b$. Then

$ 1 / 2 a^s b^(1 - s) "Tr" P_a Q_b lt.eq lambda^(s - 1) e_lambda \( A \, B \) lt.eq Q_s \( A \, B \) . $

#strong[Lower bound.] Use the optimizing projection $E$ from Section 12.1. In eigenbases $i \, j$ of the two states the complete error, including null directions, is a sum of terms

$ a_i \| chevron.l i \| \( I - E \) \| j chevron.r \|^2 + lambda b_j \| chevron.l i \| E \| j chevron.r \|^2 . $

Keep just the terms with $a_i = a \, b_j = b$. The coefficients now coincide. The two amplitudes sum to $chevron.l i \| j chevron.r$, so their squared moduli sum to at least half the squared modulus of the sum. Summing gives the lower bound.

#strong[Upper bound \[8\].] This holds for any $lambda > 0$. Put $Y = lambda B$ and $Z = Y + \( A - Y \)_(+)$, so $Z gt.eq A \, Y$. The power $s$ preserves positive order since $x^s$ is a positive multiple of the integral of $x \/ \( x + t \)$ against $t^(s - 1) d t$, and inversion reverses positive definite order. Thus

$ "Tr" A^s \( A^(1 - s) - Y^(1 - s) \) lt.eq "Tr" Z^s \( Z^(1 - s) - Y^(1 - s) \) lt.eq "Tr" \( Z - Y \) . $

First increase the first term inside the parentheses, then increase the left factor. The last step uses $Z^s gt.eq Y^s$. Now use $e_lambda = "Tr" A - "Tr" \( Z - Y \)$.
]
#pagebreak()
#metadata("12d") <s12d>
#chapter(false, "12.3", "Taking roots and using recurrence", sz:12.75pt, ld:0.78em, level:2, subtitle:"Recovering dynamics from discrimination")[
Fix a pair of mixture tables on $g$ systems. Repeat independently $n$ times under each label. Write $D_(*)$ for the original group dimension. A tensor eigenvalue depends only on the counts of the factors. Thus there are at most $L_n = \( n + 1 \)^(2 D_(*))$ distinct positive spectral pairs.

The overlap $Q_s$ is multiplicative. If its initial value is nonzero, choose the largest contribution after repetition. Use Section 12.2 to select $lambda_n$. At this same weight apply the lower bound initially and the upper bound after the delay. Section 12.1 yields

$ frac(Q_s \( A_0 \, B_0 \)^n, 2 L_n) lt.eq lambda_n^(s - 1) e_(lambda_n)^(\( n \)) \( 0 \) lt.eq 2 Q_s \( A_h \, B_h \)^n . $

Take $n$th roots and let $n arrow.r oo$. We obtain $Q_s \( A_0 \, B_0 \) lt.eq Q_s \( A_h \, B_h \)$. A zero initial value gives the inequality directly. Each comparison uses finitely many systems.

The recurrence argument of Section 11.1 only uses boundedness of the actual domain and translation of complete histories. It applies to the present $T_h$. The same sequence of powers gives recurrence for each fixed tensor power with $g$ factors. The inequality holds from any starting time. Hence $Q_s$ is nondecreasing along integer steps and has a subsequence returning to the original value. By continuity,

$ Q_s \( A_h \, B_h \) = Q_s \( A_0 \, B_0 \) . $

This holds for every $s in \( 0 \, 1 \)$, every positive delay and every fixed group. Continuity extends it to the closure of the mixture tables. Recurrence alone would be insufficient. The example in Section 3 is periodic.
]
#pagebreak()
#metadata("12e") <s12e>
#chapter(false, "12.4", "From fixed spectral ratios to isospectrality", sz:12.75pt, ld:0.78em, level:2, subtitle:"Recovering dynamics from discrimination")[
Let $mu$ be the volume centroid of $overline(K)$ in its affine hull, using the point itself for a singleton. Each $T_t$ acts there by an affine bijection with constant volume factor and fixes the centroid. For any nonzero vector in $S$, its expectation is nonnegative in every state and positive in some actual state. By convexity and continuity it is positive on a set of positive relative volume. Hence $mu > 0$.

Take $R = mu^(⊗ g)$, an invariant reference approximable by actual tables. For a mixture table $A_t$ on this group, let $a_i \( t \) \, r_j$ be the eigenvalues of $A_t \, R$ with eigenvectors $i \( t \) \, j$. Section 12.3 gives

$ Q_s \( A_t \, R \) = sum_(i : a_i \( t \) > 0 \, j) r_j \| chevron.l i \( t \) \| j chevron.r \|^2 (frac(a_i \( t \), r_j))^s = Q_s \( A_0 \, R \) . $

The powers of finitely many distinct positive bases are linearly independent as functions of $s$ on an open interval. Differentiate at an interior point. Column scaling yields a Vandermonde matrix of the logarithms of these bases. The distinct ratios with positive mass and their combined weights are therefore independent of time.

Every positive eigenvalue has an eigenvector overlapping at least one reference direction. At all times the spectrum therefore lies in a fixed finite set consisting of zero and the ratios multiplied by the $r_j$. Ordered eigenvalues are continuous in time, so each is constant.

Every group is strictly isospectral, including multiplicities and zeros outside the common support. This argument has not differentiated any moving eigenvector.
]
#pagebreak()
#metadata("12f") <s12f>
#chapter(false, "12.5", "Resolving product order with copies", sz:12.75pt, ld:0.78em, level:2, subtitle:"Recovering dynamics from discrimination")[
Simultaneous unitary equivalence is a classical matrix invariant problem \[21\]. We recover the required traces directly from correlated sampling. Choose $m$ actual single-system inputs $A_1 \, dots.h \, A_m$ and put $A_j \( t \) = T_t A_j$. On one copy the trace of a power of a mixture gives a sum over orderings. Instead let $g$ copies share each label. For arbitrary $x_j > 0$ the expression

$ "Tr" (sum_(j = 1)^m x_j A_j \( t \)^(⊗ g))^m $

is constant in time, since the matrix inside becomes a mixture table upon division by $sum_j x_j$. Comparing the coefficient of $x_1 dots.h.c x_m$ gives a time-independent power sum.

$ sum_(pi in frak(S)_m) ("Tr" A_(pi \( 1 \)) \( t \) dots.h.c A_(pi \( m \)) \( t \))^g . $

Every $g gt.eq 1$ is available. Power sums determine the elementary symmetric polynomials of these finitely many complex numbers and hence their multiset. Equivalently, interpolate over the union of the values at two times. Each individual ordered trace is continuous, so each is constant.

Let $cal(A)$ be the complex matrix algebra generated by $K$ and the identity. Replace factors $A_j$ in each word by $A_j \( t \)$, preserve the identity and extend complex linearly. If a combination of words $W$ is zero, expand $"Tr" W^dagger W$. Every ordered trace is preserved. The transformed combination is therefore zero as well. This defines a group of adjoint-preserving algebra automorphisms.

It is differentiable on a finite word basis and preserves the trace inner product. Restrict its generator to the Hermitian part of $cal(A)$ and apply the derivation argument of Section 7.1 to obtain one $H$. This proves Theorem 10 and supplies all positive extensions in Theorem 9.
]
#pagebreak()
#metadata("12g") <s12g>
#chapter(false, "12.6", "Global measurability and local readouts", sz:12.75pt, ld:0.78em, level:2, subtitle:"Recovering dynamics from discrimination")[
#strong[Corollary 4.] Fix a delay $h$. In independent batch $j$, select the first table with probability $p$ and the second with probability $1 - p$. Assume summable initial half trace distances between the pairs. Let $Omega_p \( h \)$ denote the delayed consistent family of marginals and $d_oo$ the supremum of the half trace distances over all finite regions. Borel measurability of every such map $p mapsto Omega_p \( h \)$ in $d_oo$ implies $w_F \( h \) lt.eq d_F \( 0 \)$.

#strong[Proof.] Given $w > d$, construct a new pair in each batch as in Section 9.7. Set $eta = epsilon.alt 2^(- j)$ for $j gt.eq 1$. Initial distances sum to at most $epsilon.alt$. Each batch has a delayed binary decision with error sum at most $epsilon.alt 2^(- j)$.

Under parameter $p$ the decisions are independent. The frequency of first-table verdicts over the first $n$ batches has mean within $epsilon.alt \/ n$ of $p$ and variance at most $1 \/ \( 4 n \)$. For any $p eq.not q$, thresholding at the midpoint has vanishing error. Thus

$ d_oo \( Omega_p \( h \) \, Omega_q \( h \) \) = 1 . $

Choose a non-Borel subset of $\[ 0 \, 1 \]$. The union of open balls of radius $1 \/ 3$ centered at its image has precisely that subset as preimage, a contradiction.

Each fixed finite-region probability can be polynomial in $p$. Even exact local finite-volume realizations need not give global measurability. Conversely, with the Hamiltonian of Theorem 10, telescoping products gives $d_oo lt.eq \| p - q \| sum_j d_j \( 0 \)$, hence continuity. These claims quantify over all batch families.
]
#pagebreak()
#metadata("12h") <s12h>
#chapter(false, "12.7", "A single flag and distant joint readout", sz:12.45pt, ld:0.71em, level:2, subtitle:"Recovering dynamics from discrimination")[
Use the working tables $A \, B$ of Section 3.2. Place a fair sign $F = plus.minus 1$ in a stationary orthogonal program register at site zero of a half-line. In the blocks $\[ 2^j \, 2^(j + 1) - 1 \]$, $j gt.eq 0$, sample label strings independently conditional on $F$, uniformly over strings of sign product $F$.

For a block of length $k = 2^j$ the two conditional tables initially have distance $3^(- k)$. Omitting even one system leaves identical conditional tables of independent fair labels. The distance between the two conditional marginals on a finite region excluding the flag is bounded by the sum of $3^(- k)$ over the blocks it contains in full.

#strong[Initially.] Let nonempty finite sets $U \, V$ have separation $r gt.eq 2$. No complete block can meet both sets while lying entirely in their union. Hence the regions are independent given $F$. At least one region lies entirely at positions at least $r$. Its distance between the two flag conditions is bounded by $sum_(k gt.eq r) 3^(- k)$. Averaging the conditional products and subtracting the product of the marginals yields

$ 1 / 2 bar.v.double rho_(U V) - rho_U ⊗ rho_V bar.v.double_1 lt.eq sum_(k gt.eq r) 3^(- k) . $

Increase the constant at distance one. The exponential bound is independent of region size. We used whole units as sites. For physical sites as in Section 3.3, complete the units touching the two regions and take partial traces. Separation decreases by at most two, changing only the constant.

#strong[One tick later.] The product of the $J_1$ signs in any complete block gives $F$. No signal travels from the flag. A correlation selected at preparation becomes fully readable. Replacing the program at site zero alone without resampling distant blocks leaves their marginals unchanged.

This separates the operational predictions of remote noninterference and asymptotic statistical independence.
]
#pagebreak()
#metadata("12i") <s12i>
#chapter(false, "12.8", "An exact lower bound on retries", sz:12.75pt, ld:0.78em, level:2, subtitle:"Recovering dynamics from discrimination")[
Use two levels of parity sampling with the working tables. Each inner group has $g$ systems. Conditional on its group label, sample uniformly from the corresponding parity class. At the outer level, conditional on the final label, sample $N$ group labels uniformly among strings whose sign product is that label.

The $g N$ individual labels are then uniform within the prescribed overall product class. Each group uses exactly the same delayed binary readout, the product of its $g$ signs from $J_1$. Multiplying the $N$ results gives zero final error. By Section 9.6 the initial distance is exactly

$ d_(g \, N) = 3^(- g N) . $

Allow $m_N$ independent redraws of the entire sample followed by a binary output. Write $a_N > 0$ for the difference of the two output-one probabilities. Even allowing arbitrary mathematical joint effects initially,

$ a_N lt.eq m_N d_(g \, N) \, #h(2em) 1 / N ln \( m_N \/ a_N \) gt.eq g ln 3 . $

The bound is attained. Take just one sample and multiply all signs from $J_0$, giving $a_N = 3^(- g N)$. This optimizes the cost-to-advantage ratio. It does not require the advantage to remain constant in $N$.

These samplings admit neither a subexponential ratio guarantee at fixed $g$ nor a finite exponential rate bound uniform over fixed group sizes. Unlike Section 9.6, the $N$ groups are independent conditional on their individual labels. Requiring identical independent groups conditional on the final label would exclude this outer sampling. The distinction matters for the retry cost.
]
#pagebreak()
#metadata("13a") <s13a>
#chapter(false, "13", "Local jumps and complete histories", sz:12.75pt, ld:0.78em, level:1, subtitle:"Symmetry–order conservation")[
This section adds a common physical hypothesis. Assume that the forward law on all density matrices of the apparatus is a finite-dimensional time-homogeneous completely positive trace-preserving semigroup, with generator \[9,10\]

$ cal(G) \( rho \) = - i \[ H_0 \, rho \] + sum_ell (J_ell rho J_ell^dagger - 1 / 2 { J_ell^dagger J_ell \, rho }) . $

Here ${ A \, B } = A B + B A$. Each $J_ell$ is a jump operator. It is supported in $F$ if it acts there tensored with the identity outside. Interactions, internal clocks, programs and ancillary registers count at their actual locations.

#strong[Corollary 5.] For this equation every complete history is strictly isospectral and a common Hamiltonian $H$ realizes all complete histories. If actual slices span all Hermitian matrices of the apparatus, every $J_ell$ is scalar.

#strong[Proof.] The forward semigroup itself supplies condition (b) of Theorem 9. Thus $cal(G)$ coincides with $- i \[ H \, dot.op \]$ on $V$. For full $V$, every pure state $P_psi$ satisfies

$ 0 = - "Tr" P_psi cal(G) \( P_psi \) = sum_ell bar.v.double \( I - P_psi \) J_ell psi bar.v.double^2 . $

Every vector is an eigenvector of every jump. A basis and pairwise sums of its vectors suffice to show scalarity.

In general the conclusion about $cal(G)$ holds on the actual span. Section 3 does not treat a nonpositive map as a quantum channel. Adopting the forward semigroup of this section as a model of isolation excludes the earlier example by positivity. See also \[11,12\] on complete histories and degrees of freedom retained at long times.
]
#pagebreak()
#metadata("13b") <s13b>
#chapter(false, "13.1", "Which jumps do pure marginals exclude?", sz:12.75pt, ld:0.78em, level:2, subtitle:"Local jumps and complete histories")[
#strong[Proposition 4.] Fix a possible jump region $F$ of dimension $d_F$. Suppose the $d_F$ pure directions of an orthonormal basis and one additional pure direction with every coefficient nonzero in that basis can each occur as the $F$ marginal of a complete history. Every jump supported in $F$ is scalar. The whole-system equation of Section 13 is still assumed.

#strong[Proof.] For a specified direction $psi$ put $P = P_psi ⊗ I$ and $Q = I - P$. At the specified instant $"Tr" P rho = 1$, so $rho = P rho P$. Two-sided differentiability gives $"Tr" Q dot(rho) = 0$. Both the Hamiltonian and anticommutator terms vanish in this pairing. Thus

$ 0 = sum_ell "Tr" Q J_ell rho J_ell^dagger = sum_ell bar.v.double Q J_ell sqrt(rho) bar.v.double_2^2 . $

For $J_ell = B_ell ⊗ I$ supported in $F$, the term is exactly $bar.v.double \( I_F - P_psi \) B_ell psi bar.v.double^2$. Other jumps, including those crossing the boundary, also contribute nonnegatively. Hence $B_ell$ is diagonal in the given basis. The extra direction forces equal diagonal entries.

For $k$ qubits use all $Z$ words and the all-plus $X$ word. Only $2^k + 1$ directions are needed. Each may have a different exterior state. Global purity is unnecessary. Limits of complete slices suffice for the same fixed equation.

To exclude every nonscalar jump the tested regions must cover every actual jump support. Testing only the data registers leaves possible dissipation in clocks and controllers unchecked. The proposition does not infer these pure marginals from independent program choice.
]
#pagebreak()
#metadata("13c") <s13c>
#chapter(false, "13.2", "The joint commutant of two complete states", sz:12.75pt, ld:0.78em, level:2, subtitle:"Local jumps and complete histories")[
#strong[Theorem 11.] Under the equation of Section 13, suppose two actual whole states $rho_1 \, rho_2$ satisfy

$ { X : \[ X \, rho_1 \] = \[ X \, rho_2 \] = 0 } = bb(C) I \, $

Every jump is scalar. More generally it suffices that the joint commutant of all actual states be scalar. The original semigroup need not be unital.

#strong[Proof.] Take a finite set of actual states with scalar commutant. Starting with the whole family, select states successively that strictly reduce the commutant until it is scalar. Form a positive weighted average $R$. Its kernel projection would commute with each state, so $R > 0$.

Use the common $H$ of Corollary 5 and set $cal(B) = cal(G) + i \[ H \, dot.op \]$. It is a generator of the same kind. Its jumps are unchanged, its Hamiltonian becomes $H_0 - H$, and all actual states are stationary for it.

Consider the fixed observable space $cal(A) = ker cal(B)^(*)$ on complex matrices. For $X in cal(A)$ direct expansion gives

$ cal(B)^(*) \( X^dagger X \) = sum_ell \[ J_ell \, X \]^dagger \[ J_ell \, X \] . $

The cross terms cancel since $cal(B)^(*) X = cal(B)^(*) X^dagger = 0$. The left side has zero expectation in $R$, so all terms vanish. Replacing $X$ by $X^dagger$ shows that $X$ commutes with each $J_ell \, J_ell^dagger$. Substituting back gives commutation with $H_0 - H$. The converse is immediate. Thus $cal(A)$ is the common commutant of these matrices, a unital algebra closed under adjoints.

Stationary states need not be fixed observables. We next relate the two spaces using the faithful reference.
]
#pagebreak()
#metadata("13d") <s13d>
#chapter(false, "13.3", "From fixed observables to stationary states", sz:12.75pt, ld:0.78em, level:2, subtitle:"Local jumps and complete histories")[
Average $e^(t cal(B)^(*))$ over $\[ 0 \, T \]$. Positive unital maps are uniformly bounded. The average is the identity on $ker cal(B)^(*)$ and tends to zero on $"ran" cal(B)^(*)$ by an endpoint difference divided by $T$. The limit is a positive unital projection $E$ onto $cal(A)$. Its dual fixes all actual states. By the preceding commutation relations, for $X \, Z in cal(A)$ and arbitrary $Y$,

$ E \( X Y Z \) = X E \( Y \) Z . $

For a central projection $P$ of $cal(A)$, $E \( \[ P \, Y \] \) = \[ P \, E \( Y \) \] = 0$. All actual states satisfy $"Tr" rho \[ P \, Y \] = 0$, hence $\[ P \, rho \] = 0$. The center is scalar.

Consequently in some basis $cal(A) = M_m ⊗ I_n$. To see this, decompose the identity into orthogonal minimal projections of the algebra. Each diagonal corner is scalar by minimality and spectral decomposition. A nonzero corner between two projections yields a partial isometry after normalization. The sum over each connected component is central. Trivial center forces equal rank throughout. Choosing connections through one reference projection gives matrix units with common multiplicity $n$.

The displayed identity and commutation of $I_m ⊗ Y$ with $cal(A)$ now give

$ E \( X ⊗ Y \) = X ⊗ I_n thin "Tr" \( eta Y \) $

for a fixed state $eta$. Thus each actual state has form $R_rho ⊗ eta$. For $n > 1$ a proper projection diagonal in an eigenbasis of $eta$, tensored with the first identity, would lie in the joint commutant. Hence $n = 1$, $cal(A)$ is the full matrix algebra, and all jumps commuting with it are scalar.
]
#pagebreak()
#metadata("13e") <s13e>
#chapter(false, "13.4", "A sharp error bound for two write bases", sz:12.75pt, ld:0.78em, level:2, subtitle:"Local jumps and complete histories")[
Add the unitality condition $cal(G) \( I \) = 0$. On a region of dimension $d_F = n gt.eq 2$ take two mutually unbiased bases $Z \, X$, so any cross-basis squared overlap is $1 \/ n$. For each target word $psi$ choose a complete slice with regional marginal $sigma_psi$. Define the mean whole-word error

$ e = frac(1, 2 n) sum_(psi in Z union X) #scale(x: 120%, y: 120%)[\(] 1 - chevron.l psi \| sigma_psi \| psi chevron.r #scale(x: 120%, y: 120%)[\)] . $

#strong[Theorem 12.] A nonscalar jump supported in $F$ implies

$ e med gt.eq med frac(min { 1 \, thin 2 - 2 \/ sqrt(n) }, 2 n) . $

The bound is attained when the only constraint on outputs is membership in complete histories. It remains a lower bound with a common earlier preparation, a fixed controller and matched exterior marginals. Attainability under those additional constraints is left open here.

#strong[Proof.] Expanding the equation of Section 13 gives

$ frac(d, d t) "Tr" rho^2 = - sum_ell bar.v.double \[ J_ell \, rho \] bar.v.double_2^2 + "Tr" rho^2 cal(G) \( I \) . $

The left side vanishes by Corollary 5 and the last term vanishes by unitality. Thus every actual state commutes with the jumps and their adjoints. Take a nonscalar Hermitian real or imaginary part of a nonscalar regional jump. Select a proper spectral projection $P$, passing to its complement if needed, with $1 lt.eq r = "Tr" P lt.eq n \/ 2$. All corresponding marginals commute with $P$.

Write $p_psi = chevron.l psi \| P \| psi chevron.r$. The compressions of the target projection to $P$ and its complement have norms $p_psi \, 1 - p_psi$. The success probability cannot exceed their maximum. Each error is therefore at least their minimum.
]
#pagebreak()
#metadata("13f") <s13f>
#chapter(false, "13.5", "Why a single hidden direction suffices", sz:12.75pt, ld:0.78em, level:2, subtitle:"Local jumps and complete histories")[
Mutual unbiasedness makes the two traceless diagonal subspaces orthogonal under the trace inner product. Projecting $P - r I \/ n$ onto them yields

$ sum_(psi in Z union X) \( p_psi - r \/ n \)^2 lt.eq r - r^2 \/ n . $

Each basis separately has $sum p_psi = r$. Hence

$ 2 n e gt.eq sum_psi p_psi \( 1 - p_psi \) gt.eq r \( 1 - r \/ n \) . $

For $r gt.eq 2$ the right side is at least one.

If $r = 1$, write $P = P_u$. Each basis has at most one $p_psi > 1 \/ 2$. With none in either basis the error sum is at least two. With one in just one basis, the other already contributes at least one. With one in each, denote the selected vectors by $z \, x$. Now $sum_psi min \( p_psi \, 1 - p_psi \)$ is $4 - 2 \( p_z + p_x \)$, and

$ p_z + p_x lt.eq bar.v.double P_z + P_x bar.v.double_oo = 1 + 1 \/ sqrt(n) . $

Combining the cases proves Theorem 12.

#strong[Attainment.] Use zero Hamiltonian and the single jump $P_u$. Every commuting state is stationary. For each target normalize the longer projection into $P_u$ or its complement. This achieves each minimum error. For $n gt.eq 4$ take $u$ from the $Z$ basis, giving total error one. For $n = 2 \, 3$ take a top eigenvector of $P_z + P_x$. Both selected probabilities exceed $1 \/ 2$ and the error sum is $2 - 2 \/ sqrt(n)$.

For $k$ bits the mean count of wrong bits dominates the whole-word error. With unitality, a bound of $10^(- 5)$ on this count alone thus excludes nonscalar jumps in tested regions of up to fifteen bits. This does not establish sharpness for the bit-count version.
]
#pagebreak()
#metadata("13g") <s13g>
#chapter(false, "13.6", "Local calibration without unitality", sz:12.75pt, ld:0.78em, level:2, subtitle:"Local jumps and complete histories")[
Drop unitality but retain the forward law of Section 13. Set $C = cal(G) \( I \) = sum_ell \[ J_ell \, J_ell^dagger \]$. Every complete slice $rho$ satisfies

$ q \( rho \) = "Tr" rho C gt.eq sum_ell bar.v.double \[ J_ell \, sqrt(rho) \] bar.v.double_2^2 gt.eq 0 . $

#strong[Proof.] In an eigenbasis of $rho$ write its probabilities as $r_i$ and put $w_(i j) = sum_ell \| \( J_ell \)_(i j) \|^2$. The common commutator of Corollary 5 has zero diagonal in this basis. The diagonal entries of the whole-system equation give

$ 0 = sum_j \( w_(i j) r_j - w_(j i) r_i \) \, #h(2em) q \( rho \) = sum_(i \, j) \( r_i - r_j \) w_(i j) . $

If $r_i = 0 < r_j$, then $w_(i j) = 0$. Multiply the rows of positive probability by $ln r_i$, sum, and exchange the indices of the second term. This gives

$ sum_(i \, j : r_i r_j > 0) r_j w_(i j) ln \( r_i \/ r_j \) = 0 . $

Subtract this zero term from $q$. For $x \, y > 0$,

$ x - y - y ln \( x \/ y \) gt.eq \( sqrt(x) - sqrt(y) \)^2 \, $

The difference equals $2 y \( u - 1 - ln u \)$ with $u = sqrt(x \/ y)$. For $r_j = 0$ the original contribution is exactly $r_i w_(i j)$. Summing over matrix entries proves the inequality.

In particular, $q \( rho \) = 0$ is equivalent to commutation of all jumps with $rho$. The forward implication follows from the bound and $rho = \( sqrt(rho) \)^2$. The reverse follows by cyclicity. This argument allows kernels and repeated eigenvalues. It requires no inverse of $rho$ or ordering assumption on the individual jumps.
]
#pagebreak()
#metadata("13h") <s13h>
#chapter(false, "13.7", "Common bias and a computable commutator bound", sz:12.75pt, ld:0.78em, level:2, subtitle:"Local jumps and complete histories")[
#strong[Theorem 13.] Fix complete states $rho_a$ and one strictly positive probability vector $p_a$. Write $rho_(a F)$ for the marginals on regions of dimension $d_F gt.eq 2$. Compute for every allowed jump region

$ delta_F = ∥sum_a p_a rho_(a F) - I_F \/ d_F∥_1 \, $

$ kappa_F = min_("Tr" B = 0 \, med bar.v.double B bar.v.double_2 = 1) sum_a p_a bar.v.double \[ B \, rho_(a F) \] bar.v.double_2^2 . $

Use all complex matrices. The value $kappa_F$ is the smallest eigenvalue of a weighted sum of squared commutator maps on the traceless space. If $kappa_F > 4 delta_F$ for every allowed region, all jumps are scalar. The threshold is independent of exterior dimension.

#strong[Proof.] Choose a tested support $F$ for $J_ell$ and write it as $\( B_ell + c_ell I_F \) ⊗ I$ with $B_ell$ traceless. Trace norm contraction of partial trace and the product norm bound give

$ bar.v.double \[ B_ell \, rho_(a F) \] bar.v.double_2 lt.eq bar.v.double \[ J_ell \, rho_a \] bar.v.double_1 lt.eq 2 bar.v.double \[ J_ell \, sqrt(rho_a) \] bar.v.double_2 . $

The first step works for non-Hermitian inputs by operator norm duality. For the last step expand the commutator of the product and use $bar.v.double sqrt(rho_a) bar.v.double_2 = 1$. Average with the same weights and apply Section 13.6 to obtain

$ 1 / 4 sum_ell kappa_(F_ell) bar.v.double B_ell bar.v.double_2^2 lt.eq sum_a p_a q \( rho_a \) lt.eq sum_ell delta_(F_ell) bar.v.double B_ell bar.v.double_2^2 . $

The upper bound uses tracelessness of $\[ B_ell \, B_ell^dagger \]$ and its expression as a difference of two positive matrices between zero and $bar.v.double B_ell bar.v.double_oo^2 I$. The strict gap forces every $B_ell = 0$.
]
#pagebreak()
#metadata("13i") <s13i>
#chapter(false, "13.8", "Joint calibration by weak writes", sz:12.75pt, ld:0.78em, level:2, subtitle:"Local jumps and complete histories")[
Theorem 13 admits a direct test with weakly biased targets. On each region choose two mutually unbiased bases in dimension $n$. For the same sample of whole states and the same weights, assign targets $P_psi$ uniformly over the $2 n$ projections in each region. Assignments across regions may be correlated and samples may repeat. For $0 < b lt.eq 1$ put

$ R_psi = \( 1 - b \) I \/ n + b P_psi \, #h(2em) t^2 = sum_a p_a bar.v.double rho_(a F) - R_(psi \( a \)) bar.v.double_1^2 . $

#strong[Corollary 6.] If every allowed jump region satisfies $t lt.eq b^2 \/ \( 8 n \)$, all jumps are scalar. Both $b$ and $n$ may depend on the region.

#strong[Proof.] The targets average to $I \/ n$, so $delta_F lt.eq t$. For traceless $B$ with $bar.v.double B bar.v.double_2 = 1$,

$ sum_(psi in Z union X) bar.v.double \[ B \, P_psi \] bar.v.double_2^2 = 4 - 2 sum_psi \| chevron.l psi \| B \| psi chevron.r \|^2 gt.eq 2 . $

This uses orthogonality of the two traceless diagonal spaces in Section 13.5. For Hermitian error $E$, evaluating entries in its eigenbasis bounds $bar.v.double \[ B \, E \] bar.v.double_2$ by its spectral width, hence by $bar.v.double E bar.v.double_1$. The triangle inequality for the weighted quadratic norm gives

$ sqrt(kappa_F) gt.eq b \/ sqrt(n) - t gt.eq 7 b \/ \( 8 sqrt(n) \) . $

Thus $kappa_F > 4 delta_F$. For $b = 1$, half trace distance to a pure state is at most the square root of the error probability. Mean whole-word error at most $1 \/ \( 256 n^2 \)$ therefore suffices.

For overlapping regions the hypothesis can be demanding. Compatibility of the assignments with the same actual whole states requires verification. Different weights chosen independently for each region would not provide the common quantity $sum_a p_a q \( rho_a \)$ in Section 13.7.
]
#pagebreak()
#metadata("14a") <s14a>
#chapter(false, "14", "Identifying a local law from six pure directions", sz:12.75pt, ld:0.78em, level:1, subtitle:"Symmetry–order conservation")[
We now drop the completely positive semigroup hypothesis. The apparatus consists of finitely many qubits with a fixed complex-linear Hermiticity-preserving trace-annihilating equation $dot(R) = G \( R \)$. Write $G = sum_Z G_Z$, each term extended by the identity map outside $Z$. Include every participating degree of freedom.

#strong[Theorem 14.] For each inclusion-maximal support $F$ choose a pure direction from $plus.minus X \, plus.minus Y \, plus.minus Z$ independently at each site. If every regional product occurs as the $F$ marginal of a two-sided local positive solution, there is a Hermitian matrix $H$ decomposed over the original supports such that

$ G \( R \) = - i \[ H \, R \] $

for all matrices. Two-sided here requires only a short interval on each side of the comparison time. Exterior backgrounds may differ between trials. The support information is useful for the propagation estimates in Section 15.

#strong[Proof.] Write $\[ v \]$ for a pure state and $Q = I - \[ v \]$. At $R_F \( 0 \) = \[ v \]$ positivity requires $R \( 0 \) = \[ v \] ⊗ beta$. The probability for every $z perp v$ has a minimum there. Polarization gives

$ Q dot(R)_F \( 0 \) Q = 0 . $

Use the unique expansion in left and right multiplications by Pauli strings $P_a$, with $P_0 = I$ and support $S_a$,

$ G \( R \) = sum_(a \, b) c_(a b) P_a R P_b^dagger \, #h(2em) c_(a b) = overline(c_(b a)) . $

Left and right multiplication by matrix units can send any input entry to any output entry. Passing to the Pauli basis preserves this basis property. Every nonzero coefficient has $S_a union S_b$ contained in an original support.
]
#pagebreak()
#metadata("14b") <s14b>
#chapter(false, "14.1", "Elimination in descending support order", sz:12.75pt, ld:0.78em, level:2, subtitle:"Identifying a local law from six pure directions")[
First consider any one-site complex-linear map $M$. For the six inputs $v$ take $z perp v$ and arbitrary $w$. If all $chevron.l z \| M \( \[ v \] \) \| w chevron.r$ vanish, then $M \( \[ v \] \) = \[ v \] M \( \[ v \] \)$. Using the sum of opposite projections gives $M \( \[ v \] \) = \[ v \] M \( I \)$. The six projections span the matrices, so the common kernel consists precisely of right multiplications. These readouts therefore span the coefficient functionals with nonzero left label. The opposite side works likewise.

For $a \, b eq.not 0$ with $F = S_a union S_b$ of size at least two, proceed in descending support order. Select distinct sites $i in S_a \, j in S_b$. Require left orthogonality at $i$ and right orthogonality at $j$. At each remaining site choose a side with nonzero target label and require orthogonality there. The other vector at each site is free.

Take products of the vectors over the region. Both global sides are orthogonal to $v$. The compression in Section 14 gives zero. The regional factor for any pair $a' \, b'$ is

$ product_(k in F) chevron.l z_k \| P_(a'_k) \| v_k chevron.r overline(chevron.l w_k \| P_(b'_k) \| v_k chevron.r) . $

A surviving pair has both strings nontrivial inside the region and joint support covering $F$. A nonzero exterior label would put it among the previously eliminated coefficients. The remaining exterior factor is always $"Tr" beta = 1$. Thus all readouts concern the same coefficient table. Sitewise linear combinations isolate $c_(a b) = 0$.

Nonmaximal inputs can be completed inside larger supports. Only single-site terms can still have both labels nonzero.
]
#pagebreak()
#metadata("14c") <s14c>
#chapter(false, "14.2", "The remaining one-site symmetric parts", sz:12.75pt, ld:0.78em, level:2, subtitle:"Identifying a local law from six pure directions")[
Collect terms with an identity on at least one side into $K R + R K^dagger$ and call the remaining one-site terms $L_i$. With $A_i = L_i^(*) \( I \)$, trace annihilation gives $K + K^dagger = - sum_i A_i$. Set

$ D_i \( R \) = L_i \( R \) - 1 / 2 { A_i \, R } \, #h(2em) H_0 = i \( K - K^dagger \) \/ 2 . $

Then $G = - i \[ H_0 \, dot.op \] + sum_i D_i$ with each $D_i$ trace annihilating. At a pure input $\[ v_i \]$ on one site, all other one-site terms vanish under partial trace. The Hamiltonian gives a local commutator depending on the background. Its diagonal entry in the orthogonal direction vanishes.

Write the Bloch velocity of $D_i$ as $r mapsto c_i + N_i r$. For $r = plus.minus e_j$, compression to the kernel gives

$ r^(sans(T)) \( c_i + N_i r \) = 0 . $

Adding and subtracting the opposite-axis equations yields $c_i = 0$ and zero diagonal for $N_i$. Absorb the skew part into a one-site Hamiltonian. This gives

$ G = cal(H) + cal(S) \, #h(2em) cal(H) = - i \[ H \, dot.op \] \, #h(2em) cal(S) = sum_i S_i . $

Each $S_i$ annihilates trace and identity and is self-adjoint in the Hilbert--Schmidt inner product. Its Bloch matrix $M_i$ is real symmetric with zero diagonal. In the eigenbasis of any of the six axial inputs, $S_i \( \[ v_i \] \)$ has only off-diagonal entries. Every term in $H$ is still supported inside an original support.

Three extra pure marginal directions $\( e_j + e_l \) \/ sqrt(2)$ at each site would immediately force $M_i = 0$ by the quadratic form. Second-order positivity removes those extra requirements.
]
#pagebreak()
#metadata("14d") <s14d>
#chapter(false, "14.3", "Second-order positivity and multiple flips", sz:12.75pt, ld:0.78em, level:2, subtitle:"Identifying a local law from six pure directions")[
For a product trial on a region first change basis on the entire apparatus, setting $Z \( t \) = e^(- t cal(H)) R \( t \)$. This is unitary conjugation. The constant-coefficient equation makes the curve analytic. Differentiation gives

$ Z'' \( 0 \) = \( cal(S)^2 + \[ cal(S) \, cal(H) \] \) R \( 0 \) . $

Let $E$ be the exterior and $R \( 0 \) = \[ v \] ⊗ beta$. Write $cal(S)_F \, cal(S)_E$ for the sums over interior and exterior sites. Put $H_B = "Tr"_E \( H \( I ⊗ B \) \)$ and $cal(H)_B = - i \[ H_B \, dot.op \]$. Outermost exterior terms vanish under partial trace. Expanding yields

$ Z''_F \( 0 \) = cal(S)_F^2 \( \[ v \] \) + \[ cal(S)_F \, cal(H)_beta \] \( \[ v \] \) - cal(H)_(cal(S)_E \( beta \)) \( \[ v \] \) . $

The last term vanishes under compression to $Q = I - \[ v \]$. The probability of any $z perp v$ has a minimum at zero, hence $Q Z''_F \( 0 \) Q gt.eq 0$.

Let $u_A$ be the product vector obtained by replacing $v$ by orthogonal directions at sites in $A subset.eq F$, with $u_i = u_({ i })$. For $\| A \| gt.eq 2$ the second-order diagonal entry at $u_A$ vanishes. Indeed $S_i^2$ acts at one site, while $S_i S_j$ at distinct sites yields two off-diagonal factors. In a commutator term the Hamiltonian acts on one side, leaving at most a single flip on the other.

A vanishing diagonal entry of a positive matrix forces its entire row to vanish. Therefore

$ chevron.l u_A \| Z''_F \( 0 \) \| u_i chevron.r = 0 #h(2em) \( i in A \, med \| A \| gt.eq 2 \) . $

Changing basis on the whole system first removed the $cal(H)^2$ term that could otherwise populate these diagonal entries.
]
#pagebreak()
#metadata("14e") <s14e>
#chapter(false, "14.4", "A mixed entry excludes hidden couplings", sz:12.75pt, ld:0.78em, level:2, subtitle:"Identifying a local law from six pure directions")[
Fix $i in A$ with $\| A \| gt.eq 2$. Write $d_i = chevron.l v_i^perp \| S_i \( \[ v_i \] \) \| v_i chevron.r$ and $h_A = chevron.l u_A \| H_beta \| v chevron.r$. In this trial,

$ 0 = chevron.l u_A \| Z''_F \( 0 \) \| u_i chevron.r = 2 upright(i) thin overline(d_i) thin h_A . $

#strong[Calculation.] The square term produces at most two flips in total across both sides and cannot connect these directions. Label $v_i \, v_i^perp$ by $0 \, 1$. Self-adjointness and annihilation of the identity give

$ chevron.l 1 \| S_i \( \| 1 chevron.r chevron.l 0 \| \) \| 1 chevron.r = "Tr" S_i \( \[ 1 \] \) \| 1 chevron.r chevron.l 0 \| = - overline(d_i) . $

In $cal(S)_F cal(H)_beta \( \[ v \] \)$ the Hamiltonian must act on the left first. Only $S_i$ can flip the right side as required. If the left site $i$ did not flip, the bottom diagonal entry of $S_i \( \[ 0 \] \)$ vanishes. The remaining contribution is $upright(i) thin overline(d_i) h_A$. In $- cal(H)_beta cal(S)_F \( \[ v \] \)$ only left multiplication by $upright(i) H_beta$ on $overline(d_i) \| v chevron.r chevron.l u_i \|$ contributes, giving the same value.

If $M_i eq.not 0$, symmetry and zero diagonal require at least two nonzero columns. Both signs of these two axes have $d_i eq.not 0$. Suppose $H$ has a multisite coupling involving $i$. Among nonzero Pauli strings choose an inclusion-maximal multisite support $F$ containing $i$. Take $A = F$. A string missing even one site gives zero in $h_F$, and no string strictly contains $F$. Thus $h_F$ tests exactly the coefficients with support $F$, independently of the exterior background.
]
#pagebreak()
#metadata("14f") <s14f>
#chapter(false, "14.5", "Volume equality settles the one-site term", sz:12.45pt, ld:0.71em, level:2, subtitle:"Identifying a local law from six pure directions")[
Use the four available rays at site $i$ and all six at the other sites. Every such choice gives $h_F = 0$. In dimension two a traceless matrix $B$ with $chevron.l v^perp \| B \| v chevron.r = 0$ on three distinct rays must vanish. All three would be eigenrays, whereas a nonscalar two-by-two matrix has at most two eigenrays.

These one-site functionals therefore span the dual of the traceless space. Their tensor products separate all Pauli coefficients of exact support $F$. Vanishing contradicts the choice of $F$. Hence $M_i eq.not 0$ rules out every multisite Hamiltonian coupling at that site.

The Bloch vector of this site on any actual trajectory then obeys one closed equation

$ dot(r) = N r \, #h(2em) N = Omega_i + M_i \, $

where $Omega_i$ is skew symmetric. Since $"Tr" N = 0$, we have $det e^(t N) = 1$. Intersect the three time windows of the positive axial inputs. In that interval the columns of $e^(t N)$ are Bloch vectors of length at most one. The determinant bound gives

$ 1 = \| det e^(t N) \| lt.eq product_(j = 1)^3 bar.v.double e^(t N) e_j bar.v.double lt.eq 1 . $

Thus all three columns are mutually orthogonal unit vectors. Differentiating $\( e^(t N) \)^(sans(T)) e^(t N) = I$ at zero yields $2 M_i = N^(sans(T)) + N = 0$, a contradiction. This proves Theorem 14.

Volume equality followed from the previously determined trace of $N$. Each prescribed product must occur simultaneously within its tested region. Section 4.2 shows that arbitrary proper-subregion preparations and independent weak products on the full region can still fall short of the pure-state condition.
]
#pagebreak()
#metadata("14g") <s14g>
#chapter(false, "14.6", "A test with two real maximally entangled pairs", sz:12.75pt, ld:0.78em, level:2, subtitle:"Identifying a local law from six pure directions")[
#strong[Theorem 15.] Fix $D gt.eq 2$. Let $A$ rotate the first coordinate plane by $2 pi \/ 5$, fixing the other axes. Set $C e_j = e_(j + 1)$ for $j < D$ and $C e_D = - e_1$. On two isomorphic stations prepare, separately for $R = A \, C$,

$ Phi_R = D^(- 1 \/ 2) sum_j R e_j ⊗ e_j \, #h(2em) S_R = \[ Phi_R \] . $

Suppose each has a two-sided differentiable positive history. Let the original system use a Hermiticity-preserving trace-annihilating complex-linear equation $G$. Assume that at the comparison instant the joint derivative agrees with $\( G ⊗ "id" + "id" ⊗ G \) S_R$ after compression to $I - S_R$. Then $G$ is a Hamiltonian commutator. The test requires no independence proof for the two stations on other inputs.

#strong[Proof.] Vectorize by rows, $\| M chevron.r = sum M_(a k) e_a ⊗ e_k$. Put $E_(k l) = \| e_k chevron.r chevron.l e_l \|$ and use the Choi matrix $W$ of $G$ \[13\],

$ W_(a k \, b l) = G \( E_(k l) \)_(a b) \, quad P = I - \| I chevron.r chevron.l I \| \/ D \, quad B = P W P . $

Hermiticity preservation makes $W$ Hermitian. Set $J \| M chevron.r = \| M^(sans(T)) chevron.r$ and $D_R \| M chevron.r = \| R M R^dagger chevron.r$. These commute for real orthogonal $R$.

At $S_I$ the station contributions multiplied by $D$ are $W \, J W J$. At $S_R$ change basis by $R^dagger ⊗ I$. The first station\'s left and right multipliers $U \, V$ become $R^dagger U R \, R^dagger V R$ while the second station is unchanged. Vanishing of the kernel compression gives

$ D_R^dagger B D_R = - J B J \, #h(2em) R = A \, C . $
]
#pagebreak()
#metadata("14h") <s14h>
#chapter(false, "14.7", "Why the two pairs eliminate every direction", sz:12.75pt, ld:0.78em, level:2, subtitle:"Identifying a local law from six pure directions")[
Applying the equation for $A$ twice shows that $B$ commutes with $D_(A^2)$. Since $A = \( A^2 \)^3$, substitution into the two equations gives

$ J B J = - B \, #h(2em) \[ B \, D_A \] = \[ B \, D_C \] = 0 . $

Let $A \( t \)$ rotate the same plane by $t$. Each entry of $\[ B \, D_(A \( t \)) \]$ has only frequencies $0 \, plus.minus 1 \, plus.minus 2$. Multiplying by $e^(2 i t)$ gives a polynomial of degree at most four in $e^(i t)$. Its five distinct fifth roots of unity force it to vanish identically. Conjugating by powers of $C$ gives adjacent coordinate rotations, which generate $S O \( D \)$ by column elimination.

On the traceless space $J B J = - B$ interchanges the symmetric and antisymmetric sectors. For $D gt.eq 3$ take a real traceless diagonal matrix. It is fixed by every even number of coordinate sign flips. Its image under $B$ is also fixed and antisymmetric. For $i eq.not j$, flipping $i$ and a third coordinate reverses entry $i \, j$, so that entry vanishes. Real orthogonal diagonalization and complex linearity give zero on all traceless symmetric matrices. Hermiticity kills the reverse block. For $D = 2$, $D_C = - J$ on traceless matrices, giving $B = 0$ directly.

Finally $P W P = 0$ and $W = W^dagger$ give

$ W = \| K chevron.r chevron.l I \| + \| I chevron.r chevron.l K \| $

for some $K$, by splitting the diagonal entry along $\| I chevron.r$ equally. Thus $G \( R \) = K R + R K^dagger$. Trace annihilation implies $K + K^dagger = 0$. Take $H = i K$.

Both pairs must cover the selected whole system. Preparing a pair and matching the station derivatives are separate tests.
]
#pagebreak()
#metadata("15a") <s15a>
#chapter(false, "15", "Finite volumes and infinite systems", sz:12.75pt, ld:0.78em, level:1, subtitle:"Symmetry–order conservation")[
For a consistent state family $omega$ on a countable lattice define from the marginals on finite regions $F$

$ I_F \( omega \) = log_2 D_F - S_("vN") \( omega_F \) \, #h(2em) I_oo \( omega \) = sup_(F med "finite") I_F \( omega \) . $

One may apply the group decomposition in each region before taking the supremum of the sum. Subadditivity makes $I_F$ monotone under inclusion. The absolute quantity $I_oo$ can be infinite. Separately, along specified growing regions consider the limit or upper and lower limits of $I_F \/ \| F \|$.

#strong[One active cell.] Use disjoint complete cells as in Section 3.3. Put the full-rank orbit of Section 3.4 on one edge and the maximally mixed state on every other cell, independently. The background is stationary. Any finite region is contained in a union of complete cells, and some finite region contains the selected cell. Hence

$ I_oo \( t \) = I_("cell") \( t \) \, #h(2em) I_oo \( 1 \) - I_oo \( 0 \) = h_2 \( 3 \/ 8 \) - h_2 \( 1 \/ 8 \) . $

Both endpoints are finite and the density stays zero.

#strong[Identical cells.] Put an identical active cell on every edge and take their product. An interval of $n$ sites contains $n - 1$ complete cells and two boundary pieces of uniformly bounded contribution. Thus

$ lim_(n arrow.r oo) frac(I_(\[ 1 \, n \]) \( t \), n) = I_("cell") \( t \) . $

The density now has the same gain. In both examples propagation between complete cells is exactly zero. One finite ring reproduces any specified fixed interior at all times. A remote-response bound alone does not control the spectral drift inside a cell.
]
#pagebreak()
#metadata("15b") <s15b>
#chapter(false, "15.1", "Conditions for the infinite-volume limit", sz:12.75pt, ld:0.78em, level:2, subtitle:"Finite volumes and infinite systems")[
#strong[Theorem 16.] Fix a delay. In increasing finite volumes assume pairs of initial and final states converge jointly on every fixed region to the marginals of $omega_0 \, omega_h$. Let each pair be connected by a finite unitary, with Heisenberg action $alpha_n$ that may vary with volume. For every finite $F$ and radius $r$ let $B = F^(\( r \))$ be a fixed finite neighborhood. Write $bb(E)_B$ for partial expectation in the normalized trace outside $B$.

Assume for both signs

$ limsup_(n arrow.r oo) sup_(0 lt.eq X lt.eq I \, med X in cal(A)_F) bar.v.double alpha_n^(plus.minus 1) \( X \) - bb(E)_B alpha_n^(plus.minus 1) \( X \) bar.v.double_oo lt.eq epsilon.alt \( F \, r \) \, $

where $cal(A)_F$ is the full local matrix algebra. Extend the partial expectation by the identity outside. If $epsilon.alt \( F \, r \) arrow.r 0$ for each fixed $F$, then

$ I_oo \( omega_h \) = I_oo \( omega_0 \) . $

If each site\'s log dimension is at most $C$ and the growing regions have radii $r_F$ with $b_F = \| B \\ F \| = o \( \| F \| \)$ and $epsilon.alt_F = epsilon.alt \( F \, r_F \) arrow.r 0$, both upper and lower information densities are preserved.

The theorem transfers a single pair of times. It needs no prior group on the infinite algebra and no convergence of the finite Hamiltonians themselves. Propagation in both directions must hold for the chosen implementations. A dense matrix $H$ from Section 7 or 11 may lack such locality, which needs separate verification. Section 14 preserves supports, but uniform bounds on interaction strengths are still needed.
]
#pagebreak()
#metadata("15c") <s15c>
#chapter(false, "15.2", "Comparing entropy in one finite neighborhood", sz:12.75pt, ld:0.78em, level:2, subtitle:"Finite volumes and infinite systems")[
#strong[Proof.] Fix $F \, r$ and work first in a sufficiently large finite volume with the observable map

$ Phi_n \( X \) = bb(E)_B alpha_n \( X \) \, #h(2em) X in cal(A)_F . $

It is positive, unital and preserves normalized trace from $F$ to $B$. Write $rho$ for the finite initial marginal on $B$. Define a state $sigma$ on $F$ by ordinary trace duality, $"Tr" sigma X = "Tr" rho Phi_n \( X \)$.

Take eigenbases $i \, j$ for $rho \, sigma$. The matrix $p_(i j) = chevron.l i \| Phi_n \( \[ j \] \) \| i chevron.r$ is nonnegative with unit row sums. It takes the spectrum of $rho$ as a row vector to that of $sigma$. Each column sums to $D_B \/ D_F$, so uniform distributions also correspond. The classical log-sum inequality gives

$ I_F \( sigma \) lt.eq I_B \( rho \) . $

By the effect bound in Section 15.1, the upper limit of the half trace distance from $sigma$ to the true finite output on $F$ is at most $epsilon.alt \( F \, r \)$. At distance at most $epsilon.alt lt.eq 1 \/ 2$, the entropy difference is at most $h_2 \( epsilon.alt \) + epsilon.alt log_2 D_F$ \[14\]. One can measure both in an eigenbasis of the lower-entropy state. The other state\'s diagonal entropy cannot decrease. Then use an optimal classical coupling.

Take the volume limit, first increasing the tolerance slightly and then decreasing it if necessary. For $epsilon.alt = epsilon.alt \( F \, r \) < 1 \/ 2$,

$ I_F \( omega_h \) lt.eq I_B \( omega_0 \) + h_2 \( epsilon.alt \) + epsilon.alt log_2 D_F . $

Let $r$ tend to infinity. The right side has upper limit at most $I_oo \( omega_0 \)$. Take the supremum over $F$ and repeat backwards to obtain equality, including infinite values, without subtracting infinities.
]
#pagebreak()
#metadata("15d") <s15d>
#chapter(false, "15.3", "Growing regions and Lieb–Robinson bounds", sz:12.75pt, ld:0.78em, level:2, subtitle:"Finite volumes and infinite systems")[
Adding $b_F$ sites gives, by subadditivity and the entropy triangle inequality \[18\],

$ 0 lt.eq I_B \( omega \) - I_F \( omega \) lt.eq 2 C b_F . $

Apply Section 15.2 in both directions. For all sufficiently large regions,

$ \| I_F \( omega_h \) - I_F \( omega_0 \) \| lt.eq 2 C b_F + h_2 \( epsilon.alt_F \) + C \| F \| epsilon.alt_F . $

After division by $\| F \|$ the right side vanishes. Thus the upper and lower limits of the density are separately preserved. This completes Theorem 16.

For boxes on a finite-dimensional cubic lattice, suppose both directions obey a fixed-delay quasi-local estimate \[15,16\]

$ epsilon.alt \( F \, r \) lt.eq C_h \| F \| e^(- mu r) \, #h(2em) mu > 0 \, $

Then $r = ceil.l 2 ln \| F \| \/ mu ceil.r$ suffices. Given a uniform commutator estimate for unitaries outside the neighborhood, Haar averaging those unitaries bounds the deviation from partial expectation. A single-site estimate first requires a sum over exterior sites with control of lattice growth.

#strong[A different transfer condition.] Suppose every fixed $F$ admits finite conserving trajectories approximating the target output on $F$, with initial absolute information at most $I_oo \( omega_0 \) + o \( 1 \)$. Monotonicity and entropy continuity in fixed dimension give forward nonincrease directly. Another sequence meeting the reversed condition gives equality of absolute quantities. This route controls all the additional initial information without requiring a propagation estimate.

Both arguments specify what finite-volume approximation must provide. Local consistency alone gives neither finite conservation nor control of information in the added exterior.
]
#pagebreak()
#metadata("16a") <s16a>
#chapter(false, "16", "Backward depth and internal writes", sz:12.75pt, ld:0.78em, level:1, subtitle:"Symmetry–order conservation")[
Return to the finite-dimensional quantum semigroup $Phi_t = e^(t cal(G))$ of Section 13. In units of one tick write $K_m = Phi_m \( cal(D) \)$. Here take all two-sided positive solutions. Then $K_oo = ⋂_(m gt.eq 1) K_m$ is precisely the set of complete slices. The matrix exponential is invertible as a linear operator. The earlier preimages are unique at each depth and consistent with one another. Forward positivity fills in noninteger times.

#strong[Sufficient past histories.] Suppose the maximally mixed state $xi$ and the two weakly biased states

$ \( I + epsilon.alt_x X_x \) \/ D \, #h(2em) \( I + eta_x Z_x \) \/ D $

belong to $K_oo$ for every physical qubit $x$, with nonzero biases of magnitude at most one. Then every jump is scalar. Corollary 5 makes the trajectory through $xi$ isospectral and thus stationary. Hence $cal(G) \( I \) = 0$. The purity identity of Section 13.4 forces all jumps to commute with the listed states and therefore with all $X_x \, Z_x$. These generate the whole matrix algebra.

#strong[Failure of depth.] For one bit set $cal(G) \( R \) = gamma \( Z R Z - R \)$ with $gamma > 0$. Off-diagonal entries acquire the factor $e^(- 2 gamma m)$ after $m$ ticks. Thus

$ R in K_m med arrow.r.double med \| R_01 \| lt.eq e^(- 2 gamma m) \/ 2 . $

All two-sided positive solutions are diagonal. The maximally mixed and diagonally biased states have arbitrary depth, while every nonzero $X$ bias fails. Independent program menus on a separate factor of the cell can retain working records, leaving this bit untested. Complete histories still conserve the sum.
]
#pagebreak()
#metadata("16b") <s16b>
#chapter(false, "16.1", "A graph of phase-compatible coherences", sz:12.75pt, ld:0.78em, level:2, subtitle:"Backward depth and internal writes")[
On a qubit region $F$ fix a product basis. Let $cal(U)_F$ act independently at each site by $"diag" \( 1 \, i^j \)$ for $j = 0 \, 1 \, 2 \, 3$, and trivially outside. Set

$ A_m = ⋂_(U in cal(U)_F) U^dagger K_m U \, #h(2em) A_oo = ⋂_(m gt.eq 1) A_m . $

Membership is tested on the complete matrix, including records. For distinct basis strings $s \, t$ let $b_(s t) \( m \)$ be the maximum of $"Re" \( R_F \)_(s t)$ over $R in A_m$, with zero for the empty set. Define

$ beta_F \( m \, 0 \) = max_(sans(T)) min_({ s \, t } in sans(T)) b_(s t) \( m \) \, $

where $sans(T)$ runs over spanning trees on the strings. Each edge can have a separate witness. Draw an edge if some state in $A_oo$ has a nonzero corresponding marginal entry.

#strong[Theorem 17.] For a connected graph, $inf_m beta_F \( m \, 0 \) > 0$. Otherwise $beta_F \( m \, 0 \) lt.eq C r^m$ for constants $C < oo$ and $0 < r < 1$. In the connected case the marginals from $A_oo$ have scalar joint commutant.

#strong[Connected case.] Choose a spanning tree and a witness for each edge. A quarter-turn phase choice at a differing site makes the real part strictly positive. The rotated state remains in $A_oo$. A positive bound from finitely many edges works for every depth.

For a disconnected graph, nested compact sets alone give only vanishing edge weights across a cut. The exponential estimate below uses the finite-dimensional semigroup spectrum. It assumes no prior rate of information loss.
]
#pagebreak()
#metadata("16c") <s16c>
#chapter(false, "16.2", "Exponential control from the recurrent space", sz:12.75pt, ld:0.78em, level:2, subtitle:"Backward depth and internal writes")[
Write $Phi = Phi_1$. Its powers are uniformly bounded, so there are no nontrivial Jordan blocks on the unit circle. For the finitely many unit-modulus phases, choose powers tending simultaneously to one. Take a convergent subsequence of the phase vectors and divide terms with diverging gaps. Thus

$ E = lim_j Phi^(n_j) \, #h(2em) E^2 = E \, #h(2em) bar.v.double \( I - E \) Phi^m bar.v.double lt.eq C r^m . $

Choose $r < 1$ larger than all remaining eigenvalue moduli to absorb the polynomial Jordan factors. The map $E$ is positive and trace preserving. Nested closedness gives $E \( cal(D) \) subset.eq K_oo$. Conversely, arbitrary depth and the bound give $E R = R$ on $K_oo$.

Put $E_U = "Ad"_(U^dagger) E "Ad"_U$ and let $W$ be their common fixed space on Hermitian matrices. On $A_m$, each $bar.v.double \( I - E_U \) R bar.v.double_2$ is bounded by $C' r^m$. The map $R mapsto \( \( I - E_U \) R \)_U$ has a positive minimum norm on the unit sphere of $W^perp$, giving

$ "dist"_2 \( R \, W \) lt.eq C'' r^m . $

If $W^perp$ is zero the distance vanishes.

For $B in W$ write $B = B_(+) - B_(-)$. Each $E_U$ fixes $B$ and preserves positivity and the traces of the two parts. The trace norm of the difference equals the sum of the traces. The images are therefore orthogonal and fixed individually by uniqueness of the decomposition. Their nonzero normalizations belong to $A_oo$. For a disconnected graph choose a separating cut. Every entry across it vanishes on $W$. The distance bound controls each such entry on $A_m$. Every spanning tree crosses the cut, proving the exponential estimate.
]
#pagebreak()
#metadata("16d") <s16d>
#chapter(false, "16.3", "Phase components and the joint commutant", sz:12.75pt, ld:0.78em, level:2, subtitle:"Backward depth and internal writes")[
Suppose the graph is connected. Let $cal(B)$ be the joint commutant of all $F$ marginals from $A_oo$. It is invariant under conjugation by $cal(U)_F$. A diagonal matrix $"diag" \( c_s \)$ in $cal(B)$ has $c_s = c_t$ on each edge. It must be scalar.

For $B in cal(B)$ classify its entries by directed differences $Delta = s - t in { - 1 \, 0 \, 1 }^(\| F \|)$. The components are separated by finite phase averaging. With $U_j$ the diagonal phase determined by exponent vector $j$,

$ B_Delta = 4^(- \| F \|) sum_j i^(- j dot.op Delta) U_j B U_j^dagger med in cal(B) . $

Distinct directed differences remain distinct modulo four. At fixed difference there is at most one entry per row and column. Thus $B_Delta B_Delta^dagger$ is diagonal and belongs to $cal(B)$. For $Delta eq.not 0$ at least one row bit is fixed. Some rows are missing, so this scalar diagonal matrix vanishes. Only the scalar diagonal component survives. This proves Theorem 17.

#strong[Consequences.] For unital semigroups, connected graphs on every allowed support force all local jumps to be scalar since they commute with the marginals. Without unitality, a connected whole-system graph suffices by Theorem 11. With local graphs alone, finitely many witnesses suffice for $kappa_F > 0$ in each region. The common bias bound of Section 13.7 still needs checking.

A single dephased bit can cut every edge between its two sectors while the other bits retain exact coherent control. An individual coherence or a phase-dependent instruction need not cover a spanning tree.
]
#pagebreak()
#metadata("16e") <s16e>
#chapter(false, "16.4", "Joint writing events and local gains", sz:12.75pt, ld:0.78em, level:2, subtitle:"Backward depth and internal writes")[
Fix one working preparation, one time and internal programs. The input $zeta$ may be entangled across sites. Suppose execution is separate and each designated transverse readout pulls back to a positive contraction $0 lt.eq B_y lt.eq I$ on its input. The joint bias and the probability of joint effectiveness are

$ T_F = "Tr" zeta ⨂_(y in F) B_y \, #h(2em) q_F = "Tr" zeta ⨂_(y in F) E_y \, $

where $E_y$ projects onto the support of $B_y$. For nonzero gains let $b_y$ be the smallest positive eigenvalue. Tensor order gives

$ q_F product_y b_y lt.eq T_F lt.eq q_F . $

Strict positivity is equivalent. If any gain vanishes both quantities vanish. Signed gains would require an additional cancellation test.

#strong[Example.] For $k gt.eq 2$ enable bits, sample uniformly over the $k$ words with exactly one bit off. Take $B_y = E_y$ to check whether the local bit is on. Each probability is $1 - 1 \/ k$ but joint success is zero. Phase programs can be independently selectable while active periods exclude one another. This example isolates a limitation of marginal data.

#strong[Two sufficient guarantees.] First, full rank of $zeta$ and nonzero gains imply $q_F gt.eq lambda_min \( zeta \) product_y "rank" E_y > 0$. Second, keep $zeta$ fixed. Suppose each site has finitely many independently combinable internal settings with average gains $macron(B)_y gt.eq c_y I > 0$ under some local distributions. Averaging over the product distribution gives $bb(E) T_F gt.eq product_y c_y$. Some combination therefore has strictly positive joint bias without requiring separability of $zeta$.
]
#pagebreak()
#metadata("16f") <s16f>
#chapter(false, "16.5", "Mutual information and all background directions", sz:12.75pt, ld:0.78em, level:2, subtitle:"Backward depth and internal writes")[
Take one bit $x$ and a background $R$. Keep the same diagonal blocks in two outputs. In the current basis take transverse axes $P_plus.minus = cos h thin X plus.minus sin h thin Y$ for two phases and write

$ r_plus.minus = \[ 0 \] ⊗ D_0 + \[ 1 \] ⊗ D_1 + P_plus.minus ⊗ C_x \, #h(2em) C_x = C_x^dagger . $

Let $rho_R = D_0 + D_1$ and $b = 2 "Tr" C_x > 0$. For either sign and any unit vector $v$, the observable $P_plus.minus ⊗ \[ v \]$ has expectation $2 chevron.l v \| C_x \| v chevron.r$ in the joint state and $b chevron.l v \| rho_R \| v chevron.r$ in the product of marginals.

Write $I \( x : R \)$ for mutual information in bits, the relative entropy of the joint state to that product. The quantum Pinsker inequality \[17\] gives

$ 2 C_x gt.eq #scale(x: 120%, y: 120%)[\(] b lambda_min \( rho_R \) - sqrt(2 ln \( 2 \) thin I \( x : R \)) #scale(x: 120%, y: 120%)[\)] I_R . $

Strict positivity on the right for one output of the same preparation suffices for $C_x gt.eq mu_x I_R > 0$. If $rho_R$ has a kernel, positivity restricts $r_plus.minus$ to the tensor product with the background support. Response on the kernel vanishes, precluding a strictly positive bound over the whole background.

Even full background rank and $b > 0$ alone do not suffice. In dimension two take $D_0 = D_1 = I \/ 4$ and $C_x = \[ 0 \] \/ 4$. Both outputs are states and $b = 1 \/ 2$, yet response in the other background direction vanishes.

Mutual information controls deviation from a specified product. The smallest background eigenvalue and the local bias must be assessed in the same preparation. Low mutual information at another time does not serve this purpose.
]
#pagebreak()
#metadata("16g") <s16g>
#chapter(false, "16.6", "Variation directions and repeatable instructions", sz:12.75pt, ld:0.78em, level:2, subtitle:"Backward depth and internal writes")[
Stay with a unital quantum semigroup. For a region $F$ of dimension $n$, a nonscalar regional jump forces every complete marginal to commute with some proper projection $P$ by Section 13.4. Write $r$ for its rank. The real span of differences of these marginals has dimension at most

$ r^2 + \( n - r \)^2 - 1 lt.eq \( n - 1 \)^2 . $

Exceeding this dimension excludes the jump. For differences within single trajectories one more dimension can be removed. Complete states commute with the jumps and their adjoints. Unitality cancels the dissipative part. Since $\[ P ⊗ I \, rho_t \] = 0$, we have $"Tr" \( P ⊗ I \) \[ H_0 \, rho_t \] = 0$. Both block traces are constant. In particular $n^2 - 3$ directions suffice for any $n gt.eq 2$.

#strong[One instruction.] Suppose a Hermitian whole-system readout $A_0$ has a Heisenberg orbit $A_u = e^(u cal(G)^(*)) A_0$ preserving $"Tr" A_u^2$ on an interval starting at zero. Matching the endpoint square traces suffices by monotonicity. Apply the purity calculation of Section 13.4 to the dual generator,

$ 0 = - frac(d, d u) "Tr" A_u^2 = sum_ell bar.v.double \[ J_ell^dagger \, A_u \] bar.v.double_2^2 . $

Consequently $dot(A)_u = i \[ H_0 \, A_u \]$. A scalar joint commutant of the whole orbit forces scalar jumps. The square trace test concerns a whole-system observable. Equal transmission probabilities on a few backgrounds leave this equality unverified.

These linear tests specify which supports and inaccessible directions have been examined. Reading a degree of freedom once or realizing each local direction separately need not supply enough joint variation.
]
#pagebreak()
#metadata("16h") <s16h>
#chapter(false, "16.7", "Testing the sender and the actual Hamiltonian", sz:12.75pt, ld:0.78em, level:2, subtitle:"Backward depth and internal writes")[
In Section 16.6 irreducibility of the observable orbit can be tested with just two matrices. Assume the interval of square-trace preservation has positive length. Let $cal(A)$ be the complex algebra generated by $I$ and the orbit on this interval. It is closed under adjoints since the observables are Hermitian. Differentiability, one-sided at the endpoints, gives $\[ H_0 \, A_u \] in cal(A)$. The product rule implies

$ \[ H_0 \, cal(A) \] subset.eq cal(A) . $

Decompose $H_0 = H_bar.v.double + H_perp$ by the Hilbert--Schmidt inner product, with the first term in $cal(A)$ and the second orthogonal to it. For any $X in cal(A)$ we have $\[ H_perp \, X \] in cal(A)$, but for each $Y in cal(A)$,

$ "Tr" Y^dagger \[ H_perp \, X \] = "Tr" \[ X \, Y^dagger \] H_perp = 0 . $

Thus $H_perp$ commutes with the whole algebra, in particular with $A_0 \, H_bar.v.double$ and therefore with $H_0$. If $A_0 \, H_0$ have only scalar joint commutant, $H_perp$ is scalar and $H_0 in cal(A)$. The entire readout orbit then has scalar commutant. Section 16.6 excludes every nonscalar jump.

#strong[Missing one condition.] A device may transmit an instruction exactly on a data factor with dephasing as in Section 16 on another factor. A $Z$ on the second factor may commute with both the Hamiltonian and the sender. An irreducible pair of matrices might instead lose square trace immediately. Checking the two properties on different instructions does not establish the claim.
]
#pagebreak()
#metadata("17a") <s17a>
#chapter(false, "17", "Recovering the spectrum from entropy alone", sz:12.45pt, ld:0.71em, level:1, subtitle:"Symmetry–order conservation")[
We have used isospectrality to prove conservation. Equal entropy is only a scalar constraint on arbitrary states. Along one complete trajectory of an autonomous linear equation, constant entropy is enough to fix every eigenvalue.

#strong[Theorem 18.] Let $rho \( t \)$ be a finite-dimensional density matrix for every real $t$, solving a fixed real-linear constant-coefficient equation $dot(rho) = L rho$. The following are equivalent.

#strong[\(a)] $I_("tot") \( rho \( t \) \)$ is constant for all real times.

#strong[\(b)] The eigenvalue multiset of $rho \( t \)$ is constant.

#strong[\(c)] Every spectral block at every time satisfies $"Tr" P_lambda dot(rho) \( t \) = 0$.

Theorem 1 gives the equivalence of (b) and (c). By Lemma 1, (b) implies (a). We prove (a) implies (b). Background A and U imply this equation by Section 1.3. The theorem itself needs only one trajectory solving such an equation.

#strong[First step.] Complexify $L$ and use Jordan decomposition. Boundedness in both time directions removes all exponential terms with nonzero real part and all nonconstant polynomial factors. This follows separately on each generalized eigenspace. Thus finitely many real frequencies suffice,

$ rho \( t \) = sum_(j = 1)^m B_j e^(i nu_j t) . $

Choose a rational basis of their span and divide the basis frequencies by a common denominator. This gives rationally independent $omega_1 \, dots.h \, omega_l$ with all $nu_j$ integral combinations. The case $l = 0$ is immediate. Otherwise there is a matrix Laurent polynomial $R$ with

$ rho \( t \) = R \( e^(i omega_1 t) \, dots.h \, e^(i omega_l t) \) . $

The finite frequency structure will convert a single entropy value into algebraic constraints.
]
#pagebreak()
#metadata("17b") <s17b>
#chapter(false, "17.1", "Reduction to a circle", sz:12.75pt, ld:0.78em, level:2, subtitle:"Recovering the spectrum from entropy alone")[
The phase trajectory is dense on the $l$-torus. Each nonconstant integer character has zero time average because its frequency is a nonzero integer combination. Uniform density of trigonometric polynomials gives the torus average for every continuous function. Missing an open set would contradict this for a nonnegative, nonzero function supported there.

By continuity $R$ is a density matrix of constant entropy on the whole torus. Fix all but one variable, calling the remaining complex variable $z$. It suffices to prove that the characteristic polynomial

$ p \( z \, w \) = det \( w I - R \( z \) \) $

is independent of $z$ on $\| z \| = 1$. Repeat for every coordinate.

#strong[Second step.] The coefficients are Laurent polynomials in $z$. Remove the identically zero roots as a factor $w^k$. Use square-free factorization of the remaining monic polynomial over $bb(C) \( z \)$, retaining multiplicities. Delete finitely many points from the Riemann sphere, including zero, infinity, poles of the factor coefficients, collisions of distinct roots and zeros of the remaining roots.

On the connected complement the distinct roots are locally holomorphic and continue along every path. Pick a remaining point on the unit circle and a small neighborhood. List the roots with multiplicity as $lambda_1 \( z \) \, dots.h \, lambda_r \( z \)$. They are positive on the arc. Choose logarithms real on this arc. Constant entropy and the holomorphic identity theorem \[19\] give the germ identity

$ sum_(i = 1)^r lambda_i \( z \) log lambda_i \( z \) = c $

Here we use natural logarithms and $c$ is constant. Identically zero roots do not enter this sum.
]
#pagebreak()
#metadata("17c") <s17c>
#chapter(false, "17.2", "Linear identities from logarithmic continuation", sz:12.75pt, ld:0.78em, level:2, subtitle:"Recovering the spectrum from entropy alone")[
#strong[Third step.] Continue around based loops that return every distinct root to its original label. The logarithm increments are $2 pi i n_j$ for integers $n_j$. The right side of the preceding identity is constant. Subtracting the original identity after continuation gives

$ sum_j n_j lambda_j \( z \) = 0 . $

Let $W subset.eq bb(R)^r$ be the real span of all these integer vectors. Each root vector $lambda \( z \)$ on the arc lies in $W^perp$. For any $k in bb(Z)^r ∩ W^perp$ we claim that the following function is locally constant,

$ f \( z \) = product_j lambda_j \( z \)^(k_j) . $

Root continuations yield only finitely many permutations, so $f$ has finitely many branches. Near a deleted point use a coordinate $u$ vanishing there. A circuit of the punctured disk permutes finitely many roots. Substitute $u = v^q$ with $q$ a multiple of the permutation order. All roots become single-valued holomorphic functions on the punctured $v$ disk.

Since the polynomial is monic and its coefficients have at most poles, its roots grow at most as $\| v \|^(- M)$ for some finite $M$. The modulus of a root is bounded by one plus the largest remaining coefficient modulus. Each root therefore extends meromorphically across zero, as does $f$.

Follow any path from the base point to this branch, circle $v = 0$ once and return along the reversed path. Every root returns. The winding number of $f$ is $k dot.op n = 0$. The path segments cancel, so the local order at $v = 0$ is zero. Its extension is finite and nonzero.
]
#pagebreak()
#metadata("17d") <s17d>
#chapter(false, "17.3", "Strict monotonicity fixes every eigenvalue", sz:12.75pt, ld:0.78em, level:2, subtitle:"Recovering the spectrum from entropy alone")[
Over the remaining domain form the monic polynomial $product_j \( w - f_j \( z \) \)$ over the finitely many analytic branches of $f$, counting reachable root orderings if needed. Closed loops only permute the branches. The coefficients are single-valued and holomorphic. The preceding argument bounds every branch near every deleted point. Hence the coefficients extend holomorphically to the entire Riemann sphere and are constant. This puts $f$ in a fixed finite set of values, forcing local constancy.

#strong[Fourth step.] The space $W$ is spanned by finitely many integer vectors. Rational elimination and clearing denominators give a real basis of $W^perp$ consisting of integer vectors. Denote the positive root vectors at any two points on the small arc by $x \, y$. Constancy of $f$ for each such basis vector $k$ implies

$ k dot.op \( ln x - ln y \) = 0 . $

Consequently $ln x - ln y$ lies in $W$ while $x - y$ lies in $W^perp$. Hence

$ 0 = sum_j \( x_j - y_j \) \( ln x_j - ln y_j \) . $

The logarithm is strictly increasing on the positive axis. Each term is nonnegative with equality only for $x_j = y_j$. Every root is constant on the arc. The Laurent coefficients of the original characteristic polynomial are therefore constant everywhere. This includes the deleted collisions, zero crossings and fixed zero multiplicities. Theorem 18 follows.

Only constancy of the sum on one complete trajectory entered this argument. It creates no missing conditional preparations and supplies no automatic common unitary for different trajectories. The next example shows that the latter limitation is genuine.
]
#pagebreak()
#metadata("17e") <s17e>
#chapter(false, "17.4", "An isospectral plane in dimension four", sz:12.75pt, ld:0.78em, level:2, subtitle:"Recovering the spectrum from entropy alone")[
#strong[Example 7.] Isospectral Hermitian pencils are related to circular higher rank numerical ranges \[20\]. In dimension four take the real matrix $A$ and Hermitian pencil $X \( t \)$,

$ A = mat(delim: "(", 0, 1, 2, 0; 0, 0, 1, - 1; 0, 0, 0, 2; 0, 0, 0, 0) \, #h(2em) X \( t \) = e^(i t) A + e^(- i t) A^dagger . $

Direct multiplication gives traces $0 \, 22 \, 0 \, 178$ for the first four powers of $X \( t \)$. For example the cubic term has $"Tr" A^2 A^dagger = 2 - 2 = 0$. At order four $"Tr" A^3 A^dagger = 0$, four adjacent arrangements give $14$ each and two alternating arrangements give $61$ each. Thus

$ det \( w I - X \( t \) \) = w^4 - 11 w^2 + 16 . $

On the trace-one plane $R \( z \) = I \/ 4 + z A + macron(z) A^dagger$, prescribe $T_t R \( z \) = R \( e^(i t) z \)$ and take all its positive semidefinite matrices. By the characteristic polynomial this entire disk consists of complete isospectral histories closed under convex mixing. Its radius is $1 \/ \( 4 sqrt(\( 11 + sqrt(57) \) \/ 2) \)$. For a full-space equation use this rotation and fix the identity on the real span, and multiply the trace-orthogonal complement by $e^t$. A bounded complete trajectory has zero complementary component, so its states are exactly of the stipulated form.

No single $H$ realizes these translations. Otherwise complexification gives $\[ H \, A \] = - A$, so $H$ preserves all $ker A^k$. These are the spans of the first $k$ standard basis vectors. Hermiticity forces $H$ to be diagonal. The nonzero entries $A_12 \, A_23 \, A_13$ require $h_1 - h_2 = h_2 - h_3 = h_1 - h_3 = - 1$, a contradiction.
]
#pagebreak()
#metadata("17f") <s17f>
#chapter(false, "17.5", "Two correlated copies change the fifth moment", sz:12.75pt, ld:0.78em, level:2, subtitle:"Recovering the spectrum from entropy alone")[
In Example 7 take $epsilon.alt = 1 \/ 16$ and $rho \( t \) = I \/ 4 + epsilon.alt X \( t \)$. Use four equiprobable labels to select opposite initial phases for two independently evolving copies,

$ Gamma \( t \) = 1 / 4 sum_(j = 0)^3 rho \( t + j pi \/ 2 \) ⊗ rho \( t - j pi \/ 2 \) . $

Each summand is a full-rank product state. Both marginals stay at $I \/ 4$. The phase average removes the linear and two cross terms, leaving

$ Gamma \( t \) = I_16 \/ 16 + epsilon.alt^2 Y \( t \) \, #h(2em) Y \( t \) = e^(2 i t) A ⊗ A + e^(- 2 i t) A^dagger ⊗ A^dagger . $

Among length-five words with three copies of $A$ and two of $A^dagger$, the ten arrangements fall into two cyclic classes of five each. The representative traces are

$ "Tr" A^3 \( A^dagger \)^2 = 6 \, #h(2em) "Tr" A^2 A^dagger A A^dagger = - 6 . $

The classes cancel on a single system. For two copies, each word contributes the square of its trace. Terms with four or five identical letters vanish by $A^4 = 0$ and cyclicity. Including conjugate words,

$ "Tr" Y \( t \)^5 = 720 cos \( 2 t \) . $

Thus $Gamma \( t \)$ is not isospectral. It is a complete finite-frequency density matrix trajectory. Theorem 18 implies that its symmetry--order sum also varies. Direct computation gives approximately $0.04361965$ bits at $t = 0$ and $0.04362765$ bits at $t = pi \/ 2$. The strict conclusion follows analytically.

Independent dynamics permits statistically correlated preparations. Testing only independent products with no shared labels would hide this distinction by additivity of entropy.
]
#pagebreak()
#metadata("17g") <s17g>
#chapter(false, "17.6", "A finite number of copies suffices", sz:12.75pt, ld:0.78em, level:2, subtitle:"Recovering the spectrum from entropy alone")[
#strong[Theorem 19.] Under Background A and U let $n = d^2$ and $q = \( 2 n - 1 \) !$. For each $1 lt.eq g lt.eq q$, assume constant symmetry--order sum on every trajectory of the following form, for arbitrary actual inputs $rho_j$ and probabilities $p_j$.

$ Gamma_g \( t \) = sum_j p_j \( T_t rho_j \)^(⊗ g) . $

One fixed Hamiltonian then implements all actual single-system translations. The converse holds as well. Only a shared label is needed. Entangled inputs are unnecessary.

#strong[Proof.] Each trajectory solves a constant linear equation with generator the sum of $L$ acting on the factors. Theorem 18 gives isospectrality. For word lengths $m lt.eq 2 n$, the coefficient comparison of Section 12.5 needs only $\( m - 1 \) !$ power sums. Cyclic rotations give $m$ equal terms per class. Dividing by $m$ leaves $\( m - 1 \) !$ entries. Newton identities recover their multiset and continuity fixes each ordered trace.

Let $E_k$ be the complex span of the identity and words of length at most $k$. If $E_k = E_(k + 1)$, right multiplication by any generator preserves the space, so growth stops. The dimension bound $n$ implies that $E_(n - 1)$ is the full generated algebra.

All relations among words of length at most $n$ are preserved since squared norms of combinations require traces of length at most $2 n$. Substitution is therefore well defined on $E_(n - 1)$ and intertwines right multiplication by each generator. Iterating gives multiplicativity. Apply Section 12.5 to obtain the common implementation. The converse follows by unitary conjugation on each factor. No optimality of the bound is claimed.
]
#pagebreak()
#metadata("17h") <s17h>
#chapter(false, "17.7", "A finite test for a known trajectory", sz:12.75pt, ld:0.78em, level:2, subtitle:"Recovering the spectrum from entropy alone")[
#strong[Corollary 7.] Given the actual span $V$ and generator $L$, a finite test using real algebraic operations decides conservation along a given complete trajectory. Put $p = dim_(bb(R)) V$. On $S$ define, for $1 lt.eq m lt.eq d$,

$ s_m \( t \) = "Tr" \[ \( T_t rho \)^m \] \, #h(2em) N_m = binom(p + m - 1, m) . $

The necessary and sufficient conditions are

$ s_m^(\( k \)) \( 0 \) = 0 \, #h(2em) 1 lt.eq k lt.eq N_m \, quad 1 lt.eq m lt.eq d . $

Necessity follows from Theorem 18. For sufficiency, use the linear functional $ell_m$ on the $m$th symmetric tensor power of $V$ that sends $B^(⊗ m)$ to $"Tr" B^m$. For the operator $L_m = sum_(a = 1)^m L^(\( a \))$ on this space,

$ s_m^(\( k \)) \( 0 \) = ell_m L_m^k rho^(⊗ m) . $

The dimension is $N_m$. Multiplying the Cayley--Hamilton identity by positive powers shows that every positive-order derivative vanishes. Analyticity of matrix exponentials and Newton identities now imply isospectrality.

To test every actual trajectory, check that each $ell_m L_m^k$ vanishes on the entire symmetric tensor power. For necessity, choose a basis of $V$ from actual states. If the test holds on actual states, homogeneity and convexity make the associated polynomial vanish on all strictly positive combinations of this basis. This set is open, so the polynomial vanishes identically. Polarization gives the zero functional.

Completeness is assumed in this test. It does not decide exact equality from finite-precision observations. Rational or real algebraic input permits implementation in exact arithmetic.
]
#pagebreak()
#metadata("17i") <s17i>
#chapter(false, "17.8", "A polynomial bound with different inputs", sz:12.75pt, ld:0.78em, level:2, subtitle:"Recovering the spectrum from entropy alone")[
#strong[Theorem 20.] Retain Background A and U. Allow arbitrary finite mixtures of products as in Section 12. Under one label the inputs may differ across copies. If the symmetry--order sum is constant on each trajectory below, one fixed Hamiltonian implements all actual single-system translations. The converse holds.

$ Gamma_g \( t \) = sum_j p_j ⨂_(a = 1)^g T_t R_(j a) \, #h(2em) 1 lt.eq g lt.eq 2 \( d^2 - 1 \)^2 + 2 \, quad R_(j a) in K . $

If some full-rank fixed $mu in overline(K)$ commutes with all of $V$, it suffices to use $g lt.eq 2 d^2 - 1$. The bounds concern copy number. Input choices and statistical accuracy carry separate costs.

#strong[Proof.] By Theorem 18 all specified trajectories are isospectral. For a word of length $m$ put

$ w_pi \( B_1 \, dots.h \, B_m \) = "Tr" \( B_(pi \( 1 \)) dots.h.c B_(pi \( m \)) \) . $

As in Section 12.5, compare mixture coefficients in the trace of the $m$th power, now using different matrices on each copy. Thus

$ sum_(pi in frak(S)_m) product_(a = 1)^g w_pi \( T_t B_(1 a) \, dots.h \, T_t B_(m a) \) $

is constant in time for any $B_(j a) in V$, by linear extension in each slot separately. Already $g = 1$ makes $T_t$ an isometry of the trace inner product on $V$, by comparing quadratic traces on actual mixtures.

Choose the relative volume centroid of $overline(K)$ as a faithful fixed $mu$, as in Section 12.4. If a commuting reference is given, use it directly. Additional copies will weight the cyclic orderings of the desired word.
]
#pagebreak()
#metadata("17j") <s17j>
#chapter(false, "17.9", "Detecting adjacent positions with copies", sz:12.75pt, ld:0.78em, level:2, subtitle:"Recovering the spectrum from entropy alone")[
Take a real orthonormal basis $B_a$ of $V$ in the trace inner product. In one copy put the same $B_a$ in two specified slots and $mu$ in every other slot, then sum over $a$. This takes linear combinations of the preceding identities. Since $T_t B_a$ is also an orthonormal basis and $mu$ is fixed, the resulting factor in each permutation is time independent.

#strong[First case.] Suppose $mu$ fails to commute with some basis matrix. The shorter cyclic distance $k$ between the two labels ranges from $1$ to $r = floor.l m \/ 2 floor.r$. The factor is

$ f \( k \) = sum_a "Tr" B_a mu^(k - 1) B_a mu^(m - k - 1) . $

In an eigenbasis of $mu$, let $u_i > 0$ be the eigenvalues. Extend $k$ to a real variable,

$ f \( k \) = sum_(a \, i \, j) \| \( B_a \)_(i j) \|^2 u_j^(k - 1) u_i^(m - k - 1) . $

Each second derivative summand acquires the factor $\( ln u_j - ln u_i \)^2$. Noncommutation makes at least one term strictly positive. Thus $f$ is strictly convex and symmetric about $m \/ 2$, giving distinct values at the $r$ distances.

With the interpolation polynomial

$ p \( x \) = product_(l = 2)^r frac(x - f \( l \), f \( 1 \) - f \( l \)) $

the expression $p \( f \( k \) \)$ is the adjacency indicator. Each extra power in its expansion costs one copy. The constant costs none. Multiply such indicators for $\( 1 \, 2 \) \, \( 2 \, 3 \) \, dots.h \, \( m - 2 \, m - 1 \)$. The first $m - 1$ labels then form a contiguous path, leaving one place for the last. Only the intended cyclic order and its reverse remain. This uses at most $\( m - 2 \) \( r - 1 \)$ extra copies.
]
#pagebreak()
#metadata("17k") <s17k>
#chapter(false, "17.10", "Four positions with a commuting reference", sz:12.75pt, ld:0.78em, level:2, subtitle:"Recovering the spectrum from entropy alone")[
#strong[Second case.] Suppose $mu$ commutes with $V$. If $V$ is also pairwise commuting, each coordinate of each actual input in a common diagonal basis is continuous and confined to its fixed spectrum. Then every state is fixed. Otherwise some two basis matrices fail to commute.

For $m gt.eq 4$, place $B_a$ in two slots, $B_b$ in another two and $mu$ elsewhere on one copy. Sum independently over $a \, b$. Both basis indices occur in pairs, so orthogonal changes of basis leave the factor unchanged. Put $M = mu^(m - 4)$. There are only two possible values.

$ C = sum_(a \, b) "Tr" M B_a^2 B_b^2 \, #h(2em) D = sum_(a \, b) "Tr" M B_a B_b B_a B_b . $

Nonalternating pairs on the circle give $C$ and alternating pairs give $D$. By commutation with $M$ and cyclicity,

$ C - D = 1 / 2 sum_(a \, b) "Tr" M \[ B_a \, B_b \]^dagger \[ B_a \, B_b \] > 0 . $

An affine function of this factor therefore yields the exact alternation indicator.

For every $3 lt.eq j lt.eq m - 1$ require the pairs $\( 1 \, j \)$ and $\( 2 \, j + 1 \)$ to alternate. Starting at label $1$, the four labels can occur only in order $1 \, 2 \, j \, j + 1$ or $1 \, j + 1 \, j \, 2$. Consecutive tests share $1 \, 2 \, j + 1$, so their orientations must agree. Multiplying all indicators recovers the intended cycle and its reverse using at most $m - 3$ extra copies.

These linear combinations establish identities. Negative coefficients have no interpretation as probabilities. The physical tests use only the positive mixtures in Theorem 20.
]
#pagebreak()
#metadata("17l") <s17l>
#chapter(false, "17.11", "Recovering a complex trace from two orders", sz:12.75pt, ld:0.78em, level:2, subtitle:"Recovering the spectrum from entropy alone")[
For any $A_1 \, dots.h \, A_m in K$ write

$ z \( t \) = "Tr" #scale(x: 120%, y: 120%)[\(] \( T_t A_1 \) dots.h.c \( T_t A_m \) #scale(x: 120%, y: 120%)[\)] . $

The reverse order gives $overline(z \( t \))$. Use first one copy for the desired factors, then two identical copies for them. In each case multiply by the appropriate indicators above, sum over permutations and divide by the cyclic multiplicity. The identities of Section 17.8 show that both quantities below are constant.

$ z + macron(z) \, #h(2em) z^2 + macron(z)^2 . $

They determine the real part and the square of the imaginary part. Continuity fixes its sign, so $z$ is constant. Lengths one and two are already fixed. At length three there are only two cyclic orders, hence the target copies alone suffice.

The algebra argument in Section 17.6 needs only $m lt.eq 2 d^2$. In the first case the total number of copies is at most

$ 2 + \( m - 2 \) \( floor.l m \/ 2 floor.r - 1 \) lt.eq 2 + 2 \( d^2 - 1 \)^2 . $

In the second case $2 + \( m - 3 \) = m - 1$ suffices for $m gt.eq 4$, and $d = 1$ is trivial. Apply Section 17.6 to extend to the generated algebra and obtain a common Hamiltonian. The converse follows by tensor product unitaries. This proves Theorem 20.

#strong[Finite input selection.] For each $g$ use all $g$-fold products of a real basis chosen from $K$. For the $m$th trace power use unnormalized nonnegative weights on a grid of $0 \, 1 \, dots.h \, m$, then normalize. The value at the origin is known. Each variable has degree at most $m$, so interpolation recovers every coefficient. The test family can thus be finite, albeit large.
]
#pagebreak()
#metadata("17z") <s17z>
#chapter(false, "17.12", "Conclusions and scope", sz:12.1pt, ld:0.66em, level:2, subtitle:"Recovering the spectrum from entropy alone")[
#strong[Answer to the original question.] Under the operational definitions of Section 1.1 the four physical requirements do not ensure complete determinate branches for every spectral projection, or first-order agreement after ignoring outcomes. They are insufficient for universal conservation in isolated systems. Section 3 satisfies U, keeps the signal physical at all times and supplies the specified internal records, yet the whole-system sum changes strictly.

#strong[Sufficient additions.] First, attaining minimum overlap on every nonuniform full-rank actual state of each fixed finite system gives the canonical conditional states by Theorem 3. Arbitrary approximation gives conservation and a common Hamiltonian by Theorems 4 and 5. Both dynamical arguments require mixture histories and unique initial derivatives.

Second, Theorem 9 applies if one common positive trace-preserving map fits an actual basis at each of a sequence of shrinking positive delays, with error of smaller order than the delay. Lowest-layer preparation need not be known. Theorem 10 gives an alternative using statistical comparisons over arbitrarily many independent copies.

Third, identifying the original generator as a Hamiltonian commutator on every mathematical input requires control of directions outside the actual histories. Theorems 11, 13, 14 and 15 give different tests. For actual complete histories in the quantum semigroup model, Corollary 5 already suffices.

Theorem 18 gives a spectral test for conservation along a single trajectory. In Example 7, conservation on one system fails under correlated sampling on two. Theorems 19 and 20 bound the copies needed for common implementation under two input rules.

#panel[#strong[Conditional symmetry--order law.] For the compact unitary average and maximally mixed reference, any one of the sufficient sets of assumptions in Theorems 4, 9 and 10 guarantees time invariance of the sum of symmetric and ordered structural information on all complete actual histories of a finite isolated system. Theorem 16 gives a sufficient transfer condition for infinite systems.]
]
#pagebreak()
#metadata("18a") <s18a>
#chapter(false, "18", "Scope of the formal proofs", sz:12.75pt, ld:0.78em, level:1, subtitle:"Symmetry–order conservation")[
Lean 4.24.0 uses a pinned revision of mathlib. Matrices are indexed by arbitrary finite types. The formal statements retain their quantifiers and premises. File names below are relative to `verification/formal/SymmetryOrderLaw/`.

#strong[Sections 1 and 2.] In `Branches.lean`, `branch_rate_zero` uses differentiability, two-sided extrema and a right-hand comparison. `Spectral.lean` defines whole spectral blocks and real trace readouts. `Moments.lean` and `Conservation.lean` prove equality of eigenvalue multiplicities via derivatives of trace powers and finite interpolation. In `Equivalence.lean`, `drift_iff_spectrum` also proves the converse.

In `Twirl.lean`, `MomentMatch` requires the following pairing, where $B$ is the average.

$ "Re" "Tr" \( B^m A \) = "Re" "Tr" \( B^m B \) \, #h(2em) m gt.eq 0 . $

`finite_twirl` derives it from a finite weighted unitary average invariant under the individual conjugations. `kernel_weight_zero` and `twirl_sum` handle zero spectral weight and the information identity. Section 1.2 treats compact group integration.

In `Mechanism.lean`, `law_of_internal_pairs` combines conditional histories through the relevant states with a common linear equation. It requires neither prior isospectrality nor a device able to measure arbitrary projections.

#strong[Section 3.] The files `Ellipse.lean`, `Qubit.lean` and `Witness.lean` verify all-time positive definiteness of the real-plane signal, its frozen-projection derivative at half a tick, failure of minimum attainment and strict increase of the sum for a concrete binary unitary average. Section 18.3 describes the verification of the joint matrix equation.
]
#pagebreak()
#metadata("18b") <s18b>
#chapter(false, "18.1", "From dense trials to conservation in Lean", sz:12.75pt, ld:0.78em, level:2, subtitle:"Scope of the formal proofs")[
#strong[Sections 5 and 6.] `Minimum.lean` proves the compact convex face lemma in a real inner product space. `Refinement.lean` independently checks the finite rank budget. Sections 5.1--5.4 realize the matrix queries.

`Density.lean` and `Lowest.lean` recover the lowest face for complex matrices. `Recovery.lean` uses induction over spectral levels and actual convex mixtures to prove `all_layers`, `binary_pair` and `pairs_from_minimum`. The compact theorem `law_from_minimum` gives multiplicity and symmetry--order equalities between arbitrary times.

For a possibly nonclosed actual domain, `law_from_approximation` in `Approximation.lean` requires the following condition on a dense trial set $D_0 subset.eq K$.

$ forall U in D_0 \, med forall Y in cal(D) \( S \) \, med forall epsilon.alt > 0 \, quad exists W in K \, quad "Tr" U W lt.eq "Tr" U Y + epsilon.alt . $

Taking $Y$ to be any lowest eigenvector projection gives the infimum condition. Conversely, every comparison state has overlap at least the infimum. The program uses the displayed quantifiers with trial-dependent accuracy.

This intermediate statement lists a common linear equation, continuity in the input at every time, compactness of the closure and its density matrix property as premises. The next section derives these premises in Lean from finite dimension, mixing and U. Any real-linear extension of the generator to matrix space defines the formal flow. No positivity is stipulated outside the domain.

#strong[Section 17.] In `Rigidity.lean`, `spectra_of_periods` verifies the implication from period orthogonality and the span condition on logarithmic increments to equality root by root. Torus density, analytic continuation and derivation of these premises are proved in the article. Sections 7--16 and Theorems 19 and 20 also lie outside the scope of this kernel replay.
]
#pagebreak()
#metadata("18c") <s18c>
#chapter(false, "18.2", "The operational theorem from histories", sz:12.75pt, ld:0.78em, level:2, subtitle:"Scope of the formal proofs")[
#strong[Inputs.] In `Mixing.lean`, `HistoryData` takes a family $cal(H)$ of complete histories and a set $K$ of density matrices. Each curve is differentiable on the real line, stays in $K$ and every slice occurs at time zero on some curve. The family allows convex mixing. Equal whole states have equal derivatives.

#strong[Dynamics.] `HistoryData.generator` considers the convex graph of pairs $\( gamma \( 0 \) \, dot(gamma) \( 0 \) \)$. Each point of its span is a difference of two nonnegative multiples of such pairs. If the first component vanishes, tracing gives equal multipliers, and U makes the second component zero. This gives a real-linear generator. `Histories.lean` constructs the evolution by operator exponentiation and ODE uniqueness. `StateSpace.lean` proves compactness of the closure using positivity and unit trace. The result is `law_from_histories`.

#strong[Preparation.] Given a full-rank actual state on the common support, `law_from_full_rank` in `FullRank.lean` requires only the following test for each nonuniform full-rank $U in K$.

$ forall epsilon.alt > 0 quad exists W in K quad forall i \, quad "Tr" U W lt.eq lambda_i \( U \) + epsilon.alt . $

Together with moment matching for the average, this proves preservation of spectral multiplicities and the sum at all times. No evolution operator is supplied as input. For closed $K$, `actual_spectral_branches` in `ActualBranches.lean` also gives two conditional histories in the original family. Their mixture restores the entire original trajectory with an explicit derivative identity.

#strong[Countertest.] `Plane.lean` treats the real elliptic section of the signal in Section 3. Within the same history definition, `plane_counterexample` combines completeness, positive definiteness throughout, moment matching, spectral change and strict information gain. The minimum preparation guarantee can fail independently.
]
#pagebreak()
#metadata("18x") <s18x>
#chapter(false, "18.3", "Formal proof for the entire finite device", sz:12.75pt, ld:0.78em, level:2, subtitle:"Scope of the formal proofs")[
#strong[Joint states.] `Wired.lean` takes two finite states and a unitary on their product space. Trace powers and interpolation recover all pairwise products of eigenvalues with multiplicities and give entropy additivity. `Device.lean` proves that undoing the wiring and tracing out the auxiliary recovers the logical signal. The readout identity holds for correlated inputs.

#strong[Upper block.] `Upper.lean` identifies the entire top spectral projection of a Hermitian matrix from $A = x I + y P$, $P^2 = P eq.not 0$ and $y > 0$. In `Joint.lean`, `joint_upper` and `joint_rate` treat the half-tick readout. The exact change in the information sum in `joint_gain` includes the auxiliary and permits different global unitary changes of basis at the two times.

#strong[Delay and complete histories.] `Delay.lean` and `Evolution.lean` prove the single-delay bound for the full matrix action in Section 3.7. `Stability.lean` proves the error margin and endpoint attainment in Section 3.8. The family in `Complete.lean` includes all differentiable density matrix curves satisfying the joint delay equation. Mixing, time shifts and uniqueness of the derivative at equal states are checked.

In `Whole.lean`, `whole_counterexample` gives the full-rank trajectory, upper spectral projection, absence of determinate branches, failure of the first-order test and strict gain in the information sum. The auxiliary index type can be any nonempty finite type. The global wiring and auxiliary clock unitaries are parameters. Sections 3.1--3.3 specify how these parameters implement the programs and records and prove finite--infinite consistency. Those physical constructions are justified in the text.
]
#pagebreak()
#metadata("18d") <s18d>
#chapter(false, "18.4", "Reproduction and numerical evidence", sz:12.75pt, ld:0.78em, level:2, subtitle:"Scope of the formal proofs")[
#strong[Formal verification.] Run these commands in the `formal/` directory of the #link("https://github.com/beiyu252/papers/tree/main/symmetry-order-conservation-law/verification")[public project]. The first run requires access to dependencies pinned in `lake-manifest.json`.

```sh
lake exe cache get
lake build
lake env lean -DwarningAsError=true --run Audit.lean
```

`Audit.lean` replays the project in an environment containing only external dependencies. It checks named conclusions and all transitive axioms. Version 1.1 has 33 modules, 247 statements declared with `theorem`, 491 kernel declarations and 50 named conclusions. Declarations include definitions and generated auxiliaries. The only axioms found were `propext`, `Classical.choice` and `Quot.sound`. See `REPLAY.txt`.

#strong[Computation.] In `verification/`, use Python 3.10 or later with NumPy 1.24 or later.

```sh
python -B -W error experiments.py
python -B -W error exact.py
```

The first command runs 21 checks with explicit tolerances and random seed 271228. The second tests Corollary 7 using integers and rational numbers. The one-system pencil in Example 7 passes the polynomial test on its entire parameter space. The correlated pair gives

$ frac(d^2, d t^2) "Tr" Gamma \( t \)^5\|_(t = 0) = - 45 / 17179869184 . $

The derivative has order two. Five is the order of the spectral moment. This avoids numerical differentiation of the small entropy difference. For the ellipse in Section 3, using the angle $theta$ in radians as time, the second derivative of the second moment at zero is $1 \/ 2$. The program also checks both indicators in Theorem 20 for all 46,230 cyclic orders of lengths four through nine. See `RESULTS.txt`.
]
#pagebreak()
#metadata("19a") <s19a>
#chapter(false, "19", "References", sz:12.75pt, ld:0.78em, level:1, subtitle:"Symmetry–order conservation")[
#strong[Information and matrix geometry.] References \[1,2\] give the information-theoretic setting of the relative entropy decomposition. References \[3,4\] concern Jordan structure and positive projections. Reference \[5\] gives the binary quantum discrimination framework in Sections 9--12. Linked titles lead to publication records.

#strong[\[1\]] G. Gour, I. Marvian, R. W. Spekkens. #link("https://doi.org/10.1103/PhysRevA.80.012307")[Measuring the quality of a quantum reference frame: The relative entropy of frameness]. Physical Review A #strong[80], 012307 (2009).

#strong[\[2\]] T. Baumgratz, M. Cramer, M. B. Plenio. #link("https://doi.org/10.1103/PhysRevLett.113.140401")[Quantifying Coherence]. Physical Review Letters #strong[113], 140401 (2014).

#strong[\[3\]] J. Faraut, A. Korányi. #link("https://doi.org/10.1093/oso/9780198534778.001.0001")[Analysis on Symmetric Cones]. Oxford Mathematical Monographs, Clarendon Press, Oxford (1994).

#strong[\[4\]] E. G. Effros, E. Størmer. #link("https://doi.org/10.7146/math.scand.a-11830")[Positive projections and Jordan structure in operator algebras]. Mathematica Scandinavica #strong[45], 127 (1979).

#strong[\[5\]] C. W. Helstrom. #emph[Quantum Detection and Estimation Theory]. Mathematics in Science and Engineering #strong[123], Academic Press, New York (1976).
]
#pagebreak()
#metadata("19b") <s19b>
#chapter(false, "19.1", "Measurements, discrimination and semigroups", sz:12.75pt, ld:0.78em, level:2, subtitle:"References")[
#strong[Scope.] Reference \[6\] treats orthogonality of programs for exact measurements. Reference \[7\] gives background on Hermitian perturbations. Reference \[8\] concerns the trace inequality in Section 12.2. References \[9,10\] give the quantum dynamical semigroup setting assumed in Section 13. Its applicability does not follow from the four operational requirements.

#strong[\[6\]] T. Heinosaari, M. Tukiainen. #link("https://doi.org/10.1007/s11128-015-1025-x")[Notes on deterministic programming of quantum observables and channels]. Quantum Information Processing #strong[14], 3097--3114 (2015).

#strong[\[7\]] R. Bhatia. #link("https://doi.org/10.1007/978-1-4612-0653-8")[Matrix Analysis]. Graduate Texts in Mathematics #strong[169], Springer, New York (1997).

#strong[\[8\]] K. M. R. Audenaert, J. Calsamiglia, R. Muñoz-Tapia, E. Bagan, Ll. Masanes, A. Acín, F. Verstraete. #link("https://doi.org/10.1103/PhysRevLett.98.160501")[Discriminating States: The Quantum Chernoff Bound]. Physical Review Letters #strong[98], 160501 (2007).

#strong[\[9\]] G. Lindblad. #link("https://doi.org/10.1007/BF01608499")[On the generators of quantum dynamical semigroups]. Communications in Mathematical Physics #strong[48], 119--130 (1976).

#strong[\[10\]] V. Gorini, A. Kossakowski, E. C. G. Sudarshan. #link("https://doi.org/10.1063/1.522979")[Completely positive dynamical semigroups of N-level systems]. Journal of Mathematical Physics #strong[17], 821--825 (1976).
]
#pagebreak()
#metadata("19c") <s19c>
#chapter(false, "19.2", "Preserved information, entropy and propagation", sz:12.75pt, ld:0.78em, level:2, subtitle:"References")[
#strong[Scope.] References \[11,12\] address preserved information and state-space structure in quantum processes. Reference \[13\] gives the background for the matrix representation in Section 14.6. Reference \[14\] concerns local entropy continuity. Reference \[15\] introduced the finite propagation estimate.

#strong[\[11\]] R. Blume-Kohout, H. K. Ng, D. Poulin, L. Viola. #link("https://doi.org/10.1103/PhysRevLett.100.030501")[Characterizing the Structure of Preserved Information in Quantum Processes]. Physical Review Letters #strong[100], 030501 (2008).

#strong[\[12\]] B. Baumgartner, H. Narnhofer. #link("https://doi.org/10.1142/S0129055X12500018")[The structures of state space concerning quantum dynamical semigroups]. Reviews in Mathematical Physics #strong[24], 1250001 (2012).

#strong[\[13\]] M.-D. Choi. #link("https://doi.org/10.1016/0024-3795(75)90075-0")[Completely positive linear maps on complex matrices]. Linear Algebra and its Applications #strong[10], 285--290 (1975).

#strong[\[14\]] K. M. R. Audenaert. #link("https://doi.org/10.1088/1751-8113/40/28/S18")[A sharp continuity estimate for the von Neumann entropy]. Journal of Physics A, Mathematical and Theoretical #strong[40], 8127--8136 (2007).

#strong[\[15\]] E. H. Lieb, D. W. Robinson. #link("https://doi.org/10.1007/BF01645779")[The finite group velocity of quantum spin systems]. Communications in Mathematical Physics #strong[28], 251--257 (1972).
]
#pagebreak()
#metadata("19d") <s19d>
#chapter(false, "19.3", "Local limits and spectral invariants", sz:12.75pt, ld:0.78em, level:2, subtitle:"References")[
#strong[Scope.] Reference \[16\] treats quasi-locality. References \[17,18\] address relative entropy and entropy inequalities. Reference \[19\] gives complex analysis background for Section 17. References \[20,21\] concern isospectral pencils and simultaneous unitary invariants.

#strong[\[16\]] B. Nachtergaele, R. Sims, A. Young. #link("https://doi.org/10.1063/1.5095769")[Quasi-locality bounds for quantum lattice systems. I. Lieb--Robinson bounds, quasi-local maps, and spectral flow automorphisms]. Journal of Mathematical Physics #strong[60], 061101 (2019).

#strong[\[17\]] F. Hiai, M. Ohya, M. Tsukada. #link("https://doi.org/10.2140/pjm.1981.96.99")[Sufficiency, KMS condition and relative entropy in von Neumann algebras]. Pacific Journal of Mathematics #strong[96], 99--109 (1981).

#strong[\[18\]] H. Araki, E. H. Lieb. #link("https://doi.org/10.1007/BF01646092")[Entropy inequalities]. Communications in Mathematical Physics #strong[18], 160--170 (1970).

#strong[\[19\]] L. V. Ahlfors. #emph[Complex Analysis]. 3rd ed., McGraw-Hill, New York (1979).

#strong[\[20\]] E. Poon, H. J. Woerdeman. #link("https://doi.org/10.1016/j.laa.2021.08.025")[Isospectrality and matrices with concentric circular higher rank numerical ranges]. Linear Algebra and its Applications #strong[631], 174--180 (2021).

#strong[\[21\]] H. Radjavi. #link("https://doi.org/10.4153/CJM-1968-098-4")[Simultaneous Unitary Invariants for Sets of Matrices]. Canadian Journal of Mathematics #strong[20], 1012--1019 (1968).
]
