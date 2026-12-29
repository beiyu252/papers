# The Symmetry–Order Conservation Law

**Whole-system spectral projections, internal conditional histories and structural information in isolated systems**

Preprint 1.1 · 29 December 2026 · Not peer reviewed

[PDF](paper.en.pdf) · [中文版](paper.md) · [Lean and verification](verification/)

## Abstract

We ask when the sum of two structural information quantities is conserved in a finite isolated system. For a compact unitary average and the maximally mixed reference, the sum equals the entropy deficit of the whole state. Which physical preparations suffice to fix its spectrum without postulating microscopic reversibility?

Under the operational definitions used here, finite local capacity, absence of external boundary data, independent internal implementation of local interventions and local consistency between finite and infinite systems jointly allow a gain of about $0.41087$ bits in one tick. The whole state in the counterexample is analytic and full rank on the real line. It includes the clock, controller and records. Evolution preserves positivity on the actual domain. Some inputs outside it acquire a negative eigenvalue.

Our sufficient test uses the lowest eigenspace. Assume complete differentiable histories closed under finite mixing, with the derivative fixed by the whole state. If the lowest eigenspace of every nonuniform full-rank actual state supports one actual preparation, we recover all canonical spectral conditional states, prove isospectrality and construct a common Hamiltonian on the actual span. At most $2r-1$ queries suffice for a block of rank $r$. An overlap infimum equal to the least eigenvalue suffices for conservation even without attainment. For a finite-dimensional linear equation with constant coefficients, constant entropy on one complete trajectory is equivalent to isospectrality. We give a multiple-copy criterion and Lean proofs.

## Contents

- [1　Statement and physical setting](#sec-01a)
- [2　Two-sided spectral tests](#sec-02a)
- [3　A counterexample of full rank at all times](#sec-03a)
- [4　Reachability and agreement can separate](#sec-04a)
- [5　Finite reconstruction from the lowest layer](#sec-05a)
- [6　Replacing attainment by approximation](#sec-06a)
- [7　A common Hamiltonian](#sec-07a)
- [8　From rare joint outcomes to one preparation](#sec-08a)
- [9　Retaining a fraction of the lowest-layer bias](#sec-09a)
- [10　What an internal record can do](#sec-10a)
- [11　An infinitesimal test for positive extensions](#sec-11a)
- [12　Recovering dynamics from discrimination](#sec-12a)
- [13　Local jumps and complete histories](#sec-13a)
- [14　Identifying a local law from six pure directions](#sec-14a)
- [15　Finite volumes and infinite systems](#sec-15a)
- [16　Backward depth and internal writes](#sec-16a)
- [17　Recovering the spectrum from entropy alone](#sec-17a)
- [18　Scope of the formal proofs](#sec-18a)
- [19　References](#sec-19a)

<a id="sec-01a"></a>

## 1　Statement and physical setting

**The proposed law.** Fix a finite isolated system including every internal component. Must the following identity hold for every pair of times $s,t$?

$$
I_{\rm sym}(\rho_s)+I_{\rm ord}(\rho_s)
=I_{\rm sym}(\rho_t)+I_{\rm ord}(\rho_t) \,?
$$

The matrix dimension and reference state are fixed. Microscopic unitary evolution would imply this identity immediately. We specify evolution and realizable preparations separately to determine what weaker physical inputs imply.

**Background A.** The mathematical states of the entire apparatus are density matrices on a complex Hilbert space. Actual histories are differentiable curves on the whole real line. Any instant can serve as the comparison time. Probabilities for a fixed experiment obey the Born rule. Statistical mixtures of finitely many actual histories keep the same weights for all times. The existence of an instrument that physically writes a mixing label is a separate operational question.

Write $K$ for the set of actual time slices of this apparatus. Invariance of the history family under time shifts makes $K$ independent of the comparison time. It is convex. Write $D$ for the physical dimension of the whole system and let $S$ be the span of the supports of all actual states. Set

$$
d=\dim S,\quad \tau=I_S/d,\quad
V=\operatorname{span}_{\mathbb R}K,\quad \xi=I_D/D .
$$

In the preparation theorems, full rank and spectral blocks are understood relative to $S$. The reference $\xi$ and the information quantities always use $D$. The supports of finitely many actual states already span $S$. A positive mixture of them has full rank on $S$. Whether $\tau$ is actual remains open at this stage.

We use the ordinary matrix trace. The norms $\|X\|_1$, $\|X\|_2$ and $\|X\|_\infty$ are the trace, Hilbert–Schmidt and operator norms, respectively.

<a id="sec-01b"></a>

### 1.1　Operational meaning of the four requirements

**A1. Finite local capacity.** The Hilbert dimension per site has a common finite bound. The system includes all physical degrees of freedom used in operation, including program words, sending and receiving registers, spare registers, clocks, readout and reset devices.

**A2. No external boundary data.** One autonomous law describes complete histories. There is no distinguished first or last tick, external drive, reset supply or input from infinity. The set of all two-sided positive solutions of an autonomous equation is an admissible example. Specifying a slice to identify a solution does not start the apparatus at that instant.

**A3. Independent local interventions implemented internally.** On a common working preparation, local programs can be chosen independently. Each finite combination has a complete history. Internal devices perform the specified writes, transmissions, readouts and resets. Independent changes of remote programs preserve the local guarantees. We specify the menu, times and backgrounds in the counterexample.

**A4. Consistency of finite and infinite systems.** Sufficiently large finite devices using the same law can approximate readouts on a fixed finite interior of the infinite system. Our example admits a single finite ring reproducing any specified finite interior exactly at all times. The reverse embedding is available as well.

Three distinct questions remain. Can an internal program measure every mathematically valid effect? Does the conditional state of a measurement belong to the actual domain? Does every positive delay preserve positivity for all mathematical inputs? The quantifiers differ. A definition of isolation that already includes a quantum channel on the whole state space rules out our counterexample. Our negative result concerns Background A with A1–A4.

<a id="sec-01c"></a>

### 1.2　The sum equals the entropy deficit

Let $\mathcal T$ be the average of a unitary representation of a compact group on the whole system with respect to normalized Haar measure. Write $\sigma=\mathcal T\rho$. The subscript in the ordinary quantum relative entropy $D_2(\alpha\Vert\beta)$ indicates base-two logarithms. The value is infinite if support inclusion fails. Define

$$
I_{\rm sym}=D_2(\sigma\Vert\xi),\qquad
I_{\rm ord}=D_2(\rho\Vert\sigma).
$$

**Lemma 1.** With von Neumann entropy $S_{\rm vN}$ in bits,

$$
I_{\rm sym}+I_{\rm ord}=\log_2D-S_{\rm vN}(\rho).
$$

**Proof.** Every invariant observable $B$ satisfies $\operatorname{Tr}B\rho=\operatorname{Tr}B\sigma$. Apply this identity to the kernel projection of $\sigma$. Its probability in $\rho$ vanishes, so positivity gives support inclusion. Next take $B=\log_2(\sigma+\epsilon I)$ and let $\epsilon\downarrow0$. In finite dimension the sums retain only nonzero eigenvalues. Thus

$$
I_{\rm ord}=S_{\rm vN}(\sigma)-S_{\rm vN}(\rho),\qquad
I_{\rm sym}=\log_2D-S_{\rm vN}(\sigma).
$$

Addition proves the claim. Alternatively, it suffices to test the trace identity for $B=\sigma^n$ and interpolate on the finite spectrum to recover the kernel indicator and the logarithm on the support. The formal proof uses this second method.

This is the familiar decomposition of relative entropy under a group average [1,2]. We call the sum $I_{\rm tot}$ the symmetry–order sum. It is independent of the chosen compact group. Its time invariance still requires a dynamical argument. A nonuniform fixed reference would also require control of the expectation of its logarithm. We restrict the law to the reference specified above.

<a id="sec-01d"></a>

### 1.3　Dynamical assumptions and results

**Condition U. Unique initial derivative.** Whenever two complete histories of the same apparatus pass through the same whole state, their derivatives there agree. A single-valued autonomous first-order equation provides U. The negative example in Section 3 satisfies U. The implication from lowest-layer preparation to conservation will use U explicitly.

Under U and finite mixing, the derivative is affine on $K$. It has a unique real-linear extension $L:V\to V$. Indeed, taking the trace of a relation $\sum_j c_j\rho_j=0$ gives $\sum_j c_j=0$. Separately normalizing the positive and negative groups yields equal actual mixtures. By U, their mean derivatives agree. Restoring their weights proves the linear relation among derivatives. Actual curves stay in $V$, so their derivatives lie in $V$. Consequently,

$$
\dot\rho=L\rho,\qquad T_t=\exp(tL),\qquad T_t K=K .
$$

The last equality follows from uniqueness for the constant-coefficient equation and completeness of histories. This argument leaves open both positivity on all mathematical inputs and preservation of the spectra of actual states.

**Results.** Theorem 1 identifies the first-order readout error on ignoring the outcomes. Theorem 2 constructs a counterexample with a clock and records. Theorems 3 and 4 treat exact preparations and arbitrary approximations. Theorem 5 constructs a common Hamiltonian on the actual span. Theorems 6–8 treat copies, joint readouts and time translation. We then discuss implementation, local dissipation and infinite systems.

Section 17 proves that constant entropy on one complete trajectory of this equation is equivalent to isospectrality. It distinguishes single-system conservation from a common Hamiltonian across copies.

<a id="sec-01e"></a>

### 1.4　Relation to earlier work

The relative entropy of a state with respect to its compact group average measures asymmetry in the theory of reference frames [1]. For dephasing in one basis it is the relative entropy of coherence [2]. Here we call this term ordered structural information. The deficit left after averaging is symmetric structural information. Section 1.2 shows why testing their sum is independent of the group. The question concerns which histories are allowed.

In standard open-system theory, completely positive semigroups have a specific generator form [9,10]. Preserved information in channels and the long-time state spaces of semigroups have a structural theory [11,12]. This motivates distinguishing the states admitting histories from arbitrarily early times from the generator acting on the entire matrix space. All complete histories may be isospectral while the generator still dissipates other directions. Section 13 treats both questions.

A second approach starts with preparation. Finite-dimensional Jordan algebras describe important classes of positive cones and projections [3,4]. Section 5 constructs this structure from a minimum overlap condition. Recovering a few conditional states for a known input and programming a measuring device for all inputs have different resource requirements [6].

Statistical discrimination provides a further approach [5,8]. Sections 8–12 investigate which joint readouts connect actual waiting to a positive map on all mathematical states. Section 17 distinguishes conservation on a trajectory, a common implementation for all actual inputs, and conservation on correlated preparations of independent copies.

<a id="sec-02a"></a>

## 2　Two-sided spectral tests

Fix an actual history $\rho_s$ and a time $t$. Let $P$ be the spectral projection of $\rho_t$ for a single distinct eigenvalue, including its full multiplicity. Set

$$
p(s)=\operatorname{Tr}P\rho_s,\qquad r=p(t).
$$

Keep $P$ fixed in every comparison. Each instant and each spectral block may use a separate test. For $0<r<1$ require two complete differentiable histories $\sigma_1,\sigma_0$ such that

$$
q_i(s)=\operatorname{Tr}P\sigma_i(s),\qquad q_i(t)=i,\quad i=0,1 .
$$

Call these determinate branches. First-order agreement on this projection after ignoring the outcome means

$$
p(t+u)-r q_1(t+u)-(1-r) q_0(t+u)=o(u),\qquad u\downarrow0 .
$$

The weights are fixed at the comparison time. For $r=0$ or $1$, the original history suffices. An event of probability zero does not determine a conditional state. If $S$ is proper, a demand for a determinate branch outside the common support would contradict the definition of $S$.

**Theorem 1.** Whenever the two determinate branches exist, the limit of the left-hand side divided by $u$ equals $\operatorname{Tr}P\dot\rho_t$ for every choice of branches. Vanishing of these traces at every time for all distinct eigenvalues is equivalent to isospectrality of the entire history, with multiplicities.

Existence of the branches is separate from this equivalence. The actual domain of an isospectral curve can lack determinate branches. Section 4 gives an example.

<a id="sec-02b"></a>

### 2.1　Proof and degeneracies

**Proof.** At the interior point $t$, $q_1$ attains its maximum one and $q_0$ its minimum zero. Two-sided differentiability gives $q'_1(t)=q'_0(t)=0$. Taking the difference quotient proves the first assertion. Any finite mixture of branches with the same outcome and fixed weights still has zero derivative. Endpoint probabilities follow by applying the extremum argument to the original history.

Write $\rho_t=\sum_\lambda\lambda P_\lambda$ and $g_\lambda=\operatorname{Tr}P_\lambda\dot\rho_t$. Cyclicity of the trace gives

$$
\frac{d}{dt}\operatorname{Tr}\rho_t^m
=m\operatorname{Tr}\rho_t^{m-1}\dot\rho_t
=m\sum_\lambda\lambda^{m-1}g_\lambda,\qquad m\ge1 .
$$

If the right side always vanishes, all power sums are constant. For any two times, interpolate the indicator of a single point by a polynomial on the union of the two finite spectra. Both zeroth power sums are $D$, so that point has equal multiplicity at the two times. This includes the kernel. Conversely, for an isospectral history, taking $m=1,\ldots,k$ at a point with $k$ distinct eigenvalues yields an invertible Vandermonde system, giving $g_\lambda=0$ for each block. This proves the result.

**Why every instant matters.** At one degenerate point, opposite slopes may cancel within a block. For instance take $\rho_t=I/2+c\sin t\,Z$ with $0<c<1/2$ and $Z$ the third Pauli matrix. At time zero the only spectral projection is $I$, whose readout is constant, although the nearby spectra vary. The proof uses every comparison time and never differentiates eigenvectors.

<a id="sec-02c"></a>

### 2.2　From canonical states to first-order agreement

Let $Q=I-P$ and $0<r<1$. Requiring the initial whole state to be recovered determines both determinate branches uniquely as

$$
\sigma_1(t)=P\rho_tP/r,\qquad
\sigma_0(t)=Q\rho_tQ/(1-r).
$$

Positivity forces the states with readings one and zero to be supported on $P$ and $Q$, respectively. Sandwiching $r\sigma_1(t)+(1-r)\sigma_0(t)=\rho_t$ by $P$ and $Q$ proves the assertion. Conversely these two states reproduce $\rho_t$ upon mixing with the prescribed weights since $P$ commutes with $\rho_t$.

**Corollary 1.** Under Background A and U, if both canonical conditional states are actual slices of the same apparatus, all whole-state readouts agree to first order after the outcome is ignored.

**Proof.** Choose histories through the two slices and mix them with weights $r,1-r$. This mixture and the original history have the same whole state at the comparison time. Condition U gives

$$
\dot\rho_t=r\dot\sigma_1(t)+(1-r)\dot\sigma_0(t).
$$

Taking the pairing with $P$ gives zero by Theorem 1. Uniqueness for the constant-coefficient equation also ensures that the two mean trajectories agree on the whole real line.

The corollary uses two states at a single time. Replacing their histories by evolution under an external instrument may change the derivative law. Even internally, establishing the existence of both preparations and constructing one program that produces the outcomes with a readable flag are distinct tasks. Section 10 quantifies a program-space requirement for the latter.

<a id="sec-03a"></a>

## 3　A counterexample of full rank at all times

**Theorem 2.** Background A, A1–A4 and U admit a finite isolated system with an analytic actual history of full rank at every time for which the following holds. Here $P$ is the top spectral projection frozen at half a tick and $h_2$ denotes binary entropy.

$$
\operatorname{Tr}P\dot\Omega_{1/2}=\frac{\pi}{4\sqrt5},\qquad
I_{\rm tot}(1)-I_{\rm tot}(0)=h_2(3/8)-h_2(1/8)>0 .
$$

**Construction.** Begin with one qubit in logical coordinates, with Pauli matrices $X,Y,Z$. Set $s=1/3$ and $\theta=\pi t/2$. Let $T_t$ fix $I,Y$ and act by

$$
T_t Z=\cos\theta\, Z+s^{-1}\sin\theta\, X,\qquad
T_t X=\cos\theta\, X-s\sin\theta\, Z.
$$

This is uniform rotation in the basis $sZ,X$, so $T_{t+u}=T_tT_u$ with a constant generator. Extend complex linearly from the Hermitian basis. For a mathematical state $(I+xX+yY+zZ)/2$, positivity along the whole real axis is equivalent to

$$
x^2+y^2+z^2/s^2\le1.
$$

Indeed, the vector $(x,z/s)$ rotates at fixed radius and can be aligned with the horizontal axis. Use all two-sided positive solutions of this equation. Their slices form an ellipsoid with nonempty interior. The pure positive $Z$ state is a mathematical state. After one formal tick it becomes $(I+3X)/2$ with minimum eigenvalue minus one, so it lies outside the actual domain. Positivity of a channel on the entire state space would exclude this model.

<a id="sec-03b"></a>

### 3.1　A fixed internal controller

Place a four-state clock, a spare qubit, a bit $C$, a program word, sending and receiving registers, and records of the program, message and two readouts alongside the signal. The one-tick clock shift is a four-cycle $V_c$. Choose a logarithm in its eigenbasis so that $U_t=e^{-itH_c}$ and $U_1=V_c$. The period is four ticks.

Define a fixed unitary $W$ controlled by orthogonal clock and program values. A blank record carries sign $+1$. Multiplying a sign into a target is a binary exclusive-or in sign encoding. Reading an eigenvalue sign means controlling two permutations on the positive and negative spectral subspaces.

**Clock zero.** In read mode multiply $C$ into the initial record $J_0$. Write mode is idle. **Clock two.** Use the identity in every mode.

**Clocks one and three.** Copy the program and sent sign to their records and multiply the latter into the adjacent receiving register. Update $C$ by the signal eigenvalue sign of $X$ at one and $-X$ at three. In read mode apply the same sign to $J_1$. In write mode exchange the signal and spare, then apply the selected unitary to the new signal. A standard pure spare allows all six axial pure writes.

Let $\mathcal W(R)=WRW^\dagger$. The whole-system translation is

$$
\mathcal L_t=\mathcal W\circ
(T_t\otimes\operatorname{Ad}_{U_t}\otimes\operatorname{id})\circ\mathcal W^{-1}.
$$

Only the clock undergoes $\operatorname{Ad}_{U_t}$. The actual equation is $\dot\Omega=\mathcal L'_0\Omega$. The same law describes the intervals between ticks, with no external gate switching.

<a id="sec-03c"></a>

### 3.2　Working records admit conditioning

Take a label $x=\pm1$ and the logical trajectory $\rho_t^x=T_t[(I+xsZ)/2]$. An independent biased sign $r$ is positive with probability $2/3$. Denote a sign or clock projection by $[c]$. The read-mode history is

$$
\Gamma_t^{x,r}=\mathcal W\bigl(\rho_t^x\otimes
U_t[0]U_t^\dagger\otimes[xr]\otimes\gamma\bigr).
$$

Here $\gamma$ contains the chosen program, outgoing bit, standard spare and blank records. The biased coin occupies just the physical register $C$. Its logical value is $xr$. At tick minus one, the signal has eigenvalue sign $x$ for $-X$, so physical $C$ holds $r$, independently of the label. At zero, $J_0=C=xr$. At one, $C$ returns to $r$ and $J_1=x$. At two the records reset.

Every promised reading is definite on a fixed $(x,r)$ history. Conditioning on any positive-probability string of working records selects the compatible labels and renormalizes their weights, yielding a complete history. Ignoring the outcomes preserves the original mixture. The write mode stores the original signal in the spare, writes the chosen direction and resets by tick two.

Undoing the fixed basis change at zero gives two diagonal tables for the two labels after removing identical factors. The order of $Z,C$ signs is $(++,+-,-+,--)$.

$$
A=\operatorname{diag}(4,2,2,1)/9,\qquad
B=\operatorname{diag}(1,2,2,4)/9.
$$

The initial half trace distance is $1/3$. After one tick $J_1$ distinguishes the labels perfectly. The comparison includes all records. Conditioning on the working records thus leaves open whether delayed readings can be represented at the initial time.

<a id="sec-03d"></a>

### 3.3　Spatial independence and finite approximation

Use all two-sided positive solutions for a single unit. Place each complete unit on a lattice edge, with its receiver at the adjacent site. Different edges use disjoint factors. Each site has a fixed finite number of factors and propagation within a unit crosses at most one edge.

For a finite set of units $\Lambda$ take the joint actual domain

$$
K_\Lambda=\left\{R\in\mathcal D_\Lambda\,\bigg|\,
\left(\bigotimes_{j\in\Lambda}\mathcal L_{u_j}\right)(R)\ge0
\ \text{for every } (u_j)\in\mathbb R^\Lambda\right\}.
$$

Physical time advances together. Independent offsets define admissibility here, permitting distinct choices of starting times. The domain contains arbitrary working program combinations, separate shifts and finite statistical mixtures. Remote trace-preserving operations leave the local marginal unchanged. Conditioning by any positive effect on other complete units keeps the remaining marginal in its actual domain. Indeed, translate only the remaining units, sandwich by the square root of the effect elsewhere and trace out those sites. Normalize whenever the probability is positive.

Use consistent finite marginals on the infinite chain. For a prescribed finite interior, collect every complete unit touching it. Place their joint marginal on a sufficiently large finite ring, filling the exterior with independent maximally mixed units. With no coupling between units, this same ring reproduces all interior readouts at all times. Finite groups of units also embed into the unbounded chain.

This verifies A1–A4. The commitments of A3 concern a common working preparation. Requiring arbitrary measurements and state updates on entirely unknown whole states would enlarge the intervention class.

<a id="sec-03e"></a>

### 3.4　Sharp spectral probabilities in the actual domain

On the same apparatus, take the clock and all other auxiliary factors maximally mixed, with total auxiliary dimension $N$. Set $b=3/4$ and define

$$
\Omega_t=\mathcal W\left(\frac{I+bv_t\,n_t\cdot\boldsymbol{\sigma}}{2}
\otimes\frac{I_N}{N}\right),\quad
v_t=\sqrt{\sin^2\theta+s^2\cos^2\theta},
$$

$$
n_t=(\sin\theta,0,s\cos\theta)/v_t,\qquad
\boldsymbol{\sigma}=(X,Y,Z).
$$

This is an actual complete history. The two eigenvalues $(1\pm bv_t)/(2N)$ have multiplicity $N$ each, with a uniform lower bound $1/(8N)$. Freeze the upper spectral projection

$$
P_+(t)=\mathcal W\bigl((I+n_t\cdot\boldsymbol{\sigma})/2\otimes I_N\bigr).
$$

Undoing the basis change and reducing any actual state to the signal gives a point in the ellipsoid of Section 3, since auxiliary translations preserve trace. Conversely, any signal there can be paired with an independent auxiliary state. The exact range of the readout on actual preparations is therefore

$$
[(1-h_t)/2,(1+h_t)/2],\qquad
h_t=\sqrt{n_{t,x}^2+s^2 n_{t,z}^2}.
$$

This follows by optimizing the inner product of $(n_{t,x},s n_{t,z})$ with $(x,z/s)$ over a unit disk. At zero the interval is $[1/3,2/3]$. At half a tick the direction is $(3,0,1)/\sqrt{10}$, hence $h_{1/2}=\sqrt{41/45}<1$. Even arbitrary correlations between the signal and all auxiliaries cannot provide determinate branches.

<a id="sec-03f"></a>

### 3.5　Fixed readout derivative and information change

Freeze $P_+(t)$ at time $t$ and differentiate with respect to $u$. Since $n_t\cdot\dot n_t=0$,

$$
\left.\frac{d}{du}\operatorname{Tr}P_+(t)\Omega_{t+u}\right|_{u=0}
=\frac{b\dot v_t}{2}
=\frac{b\pi(1-s^2)\sin(\pi t)}{8v_t}.
$$

At half a tick $v_{1/2}=\sqrt5/3$, giving $\pi/(4\sqrt5)$. Every candidate pair of determinate branches would give zero derivative after averaging. This single instant excludes universal first-order agreement. At zero the derivative vanishes, yet no determinate branch exists.

The basis change preserves the spectrum and the auxiliary entropy is $\log_2N$. Lemma 1 gives

$$
I_{\rm tot}(t)=1-h_2((1-bv_t)/2).
$$

The gain from zero to one is $\log_2(7^7/(3^3 5^5))/8$, approximately $0.41086956$ bits. At two ticks the original value returns. This change concerns the entire finite apparatus and proves Theorem 2.

![Figure 1. Left, the actual signal domain and the full-rank orbit. Right, the whole-system symmetry–order sum in bits against time in ticks.](figures/orbit.svg)

Figure 1. Left, the actual signal domain and the full-rank orbit. Right, the whole-system symmetry–order sum in bits against time in ticks.

<a id="sec-03g"></a>

### 3.6　Removing degeneracy and returning to the working state

**Simple spectrum.** Replace the auxiliary spectrum in Section 3.4 by $\gamma_j=c\,8^{-j}$ for $0\le j<N$, with $c$ normalizing the sum. Auxiliary motion is unitary in logical coordinates. The whole-system eigenvalues become

$$
\gamma_j(1+bv_t)/2,\qquad \gamma_j(1-bv_t)/2 .
$$

Within each pair the ratio is at most seven, below the ratio eight between neighboring auxiliary weights. All eigenvalues remain positive and simple for all times. The largest spectral projection is dominated by the original $P_+(t)$, so the determinate branch is still absent at half a tick. Its fixed-projection derivative becomes $\gamma_0\pi/(4\sqrt5)$ because the auxiliary eigenvector has unit overlap probability with itself and zero overlap derivative. The information difference is unchanged.

**Working state.** Return to the positive label in the read mode of Section 3.2, average over the biased coin and take the other working factors pure. The largest whole-system eigenvalue is $(1+v_t)/3$, simple. Freezing its projection at half a tick gives probability derivative

$$
\dot v_{1/2}/3=2\pi/(9\sqrt5)>0 .
$$

This trajectory itself admits determinate conditional histories for every promised record. Replacing the working trajectory $\Gamma_t$ by $(1-\epsilon)\Gamma_t+\epsilon I_D/D$ with $0<\epsilon<1$ gives a full-rank history with the same spectral projections and the derivative multiplied by $1-\epsilon$. The exact working commitments apply to the original preparation.

Thus choices of basis in a degenerate block, omitted control or record registers and singular behavior at a zero eigenvalue are all dispensable.

<a id="sec-03h"></a>

### 3.7　How the joint equation acts on correlated inputs

Section 3.4 used the whole orbit to constrain the signal. A block form of the equation will isolate one positive delay that already excludes determinate branches.

For any joint state $R$, split $W^\dagger R W$ into four blocks $K_{ij}$ according to the logical signal, with $i,j=0,1$. Each acts on the entire auxiliary space. Write

$$
S=K_{00}+K_{11},\quad D_0=K_{01}-K_{10},\quad
B=K_{01}+K_{10},\quad C=K_{00}-K_{11}.
$$

For an offset $u$ put $c=\cos(\pi u/2)$ and $s_u=\sin(\pi u/2)$. The linear action in Section 3 gives

$$
B'=cB+3s_u C,\qquad C'=cC-s_u B/3 .
$$

The other two components $S,D_0$ are unchanged. The signal update therefore produces

$$
\frac12\begin{pmatrix}
 S+C'&B'+D_0\\
 B'-D_0&S-C'
\end{pmatrix}.
$$

Conjugate each block by the same auxiliary unitary $V_u$, then return to physical coordinates with $W$. This gives the joint delay $\mathcal L_u R$. Taking $V_u$ to be the clock shift extended to the auxiliary space recovers Section 3.1.

Write $x=\operatorname{Re}\operatorname{Tr}B$ and $z=\operatorname{Re}\operatorname{Tr}C$. The block formula gives $x'=cx+3s_u z$. Conjugation on the auxiliary space leaves every block trace unchanged. This calculation permits arbitrary correlations between signal and auxiliary, including entanglement. Positivity is needed only at times where probabilities are used.

For the full-rank state in Section 3.4 with maximally mixed auxiliary, the equation takes the state to the point on the same orbit at offset $u$ for every $V_u$.

<a id="sec-03i"></a>

### 3.8　A sharp bound from one delay and its error margin

Freeze $P=P_+(1/2)$. For any candidate joint state $R$ put $p=\operatorname{Tr}PR$. Use the single waiting time

$$
h=\frac{2}{\pi}\arctan(1/9),\qquad \kappa=\sqrt{41/45}.
$$

**Proposition.** If $R$ and $\mathcal L_h R$ are density matrices, then $(2p-1)^2\le 41/45$. Complete histories attain both endpoints.

**Proof.** The logical direction of $P$ is $(3,0,1)/\sqrt{10}$. Using the $X$ component in Section 3.7 gives

$$
x_h=(9x+3z)/\sqrt{82},\qquad
2p-1=(3x+z)/\sqrt{10}=\kappa x_h .
$$

Positivity at the delayed time implies $|x_h|\le1$. Take either pure $X$ eigenstate at that time and a maximally mixed auxiliary. Locate the comparison point on the elliptic orbit an interval $h$ earlier. Both histories remain positive and give the two values $2p-1=\pm\kappa$.

**Errors.** Suppose another valid joint state gives probability $q$ for the positive logical $X$ outcome, with $|q-(1+x_h)/2|\le\delta$. Then $|x_h|\le 1+2\delta$, so

$$
(2p-1)^2\le (41/45)(1+2\delta)^2 .
$$

For $\delta=1/50$ the right side is $27716/28125<(149/150)^2$. Thus $1/300<p<299/300$. The tolerance refers to the probability of one delayed readout. The conclusion concerns candidate inputs to this model. It gives no universal accuracy requirement for isolated systems.

<a id="sec-04a"></a>

## 4　Reachability and agreement can separate

**Example 1. Determinate branches with a first-order mismatch.** Add $m\ge1$ static two-dimensional direct summands to the active signal. The generator acts only on the active diagonal block and vanishes on every other block, including the off-diagonal ones. Use all two-sided positive solutions. The original working programs act on the active sector and extend by direct sum.

Let $\rho_t$ be the logical signal of Section 3.4 and $t_*=1/2$. Suppress the common maximally mixed auxiliary and basis change. Set

$$
R_t=\frac{1}{m+1}\left(\rho_t\oplus
(\rho_{t_*})^{\oplus m}\right).
$$

At $t_*$ the top spectral projection requires the same positive direction in each sector. Prepare the positive and negative pure directions in a static sector. Both have complete histories and read one and zero. Yet the original probability derivative is $\pi/(4(m+1)\sqrt5)>0$. By Theorem 1 no other choice of determinate branches can restore first-order agreement.

**Minimum reconstruction error.** If the active block of a determinate branch had positive trace, its normalized state would have to be the positive or negative pure direction at half a tick, contradicting Section 3.4. Thus both branches and every mixture vanish there. The original probability of the active sector is $1/(m+1)$, a lower bound on half trace distance. Distributing the two directions uniformly over the static sectors and mixing with the original weights attains it.

This example concerns one projection at one instant. A lowest-layer preparation for every full-rank mixture imposes stronger joint constraints, as Theorem 3 will show.

<a id="sec-04b"></a>

### 4.1　Isospectrality need not supply conditional histories

**Example 2. All actual trajectories are stationary.** On a three-level system take the real subspace and Hilbert–Schmidt orthogonal projection

$$
V_0=\operatorname{span}_{\mathbb R}
\{I_3,\operatorname{diag}(-1,0,1)\},\qquad \Pi_0:\operatorname{Herm}_3\to V_0 .
$$

The equation $\dot R=(\operatorname{id}-\Pi_0)R$ preserves trace. Its solutions are

$$
R_t=\Pi_0R_0+e^t(R_0-\Pi_0R_0).
$$

Positive trace-one matrices are bounded. The complete positive solutions are exactly the static states in $V_0$. Their diagonals are $(1/3-u,1/3,1/3+u)$ with $|u|\le1/3$. For $0<u<1/3$ the middle level is a distinct block. Its probability in every actual slice is $1/3$. No determinate branch is available. Conservation alone does not furnish the additional preparations.

**Example 3. The current matrix leaves the derivative unspecified.** Consider all curves $\rho_t=R+C\cos t+B\sin t$ that are states at every time. The family is closed under shifts and mixing. Every density matrix can be stationary. All canonical conditional states therefore have complete histories. Take $R=I/2$, $C=Z/6$, $B=Z/8$. At zero the positive $Z$ probability has derivative $1/8$, whereas the stationary trajectory through the same slice gives zero.

The latter example isolates the role of U. If velocities or other variables carry physical information, they must be included in the whole state before applying the law. The main counterexample already satisfies U and requires no such omitted variables.

<a id="sec-04c"></a>

### 4.2　All proper marginals can be stationary

**Example 4. Change confined to joint correlations.** Take an interaction region of $k\ge2$ qubits. Define

$$
U=Z^{\otimes k},\quad V=X\otimes Z^{\otimes(k-1)},\quad
U^2=V^2=I,\quad UV+VU=0 .
$$

Replace $Z,X$ in Section 3 by $U,V$ and fix every other Pauli string. The varying terms are traceless on each factor. All proper marginals are stationary on every input. Any state of any proper subregion, tensored with independent maximally mixed states elsewhere in the region, has a stationary complete history.

Set $D=2^k$. By anticommutation, the full-rank actual history

$$
R_t=\bigl(I+b(s\cos\theta\,U+\sin\theta\,V)\bigr)/D
$$

has eigenvalues $(1\pm bv_t)/D$, each with multiplicity $D/2$. All proper subregions stay maximally mixed. The global information difference and half-tick slope of Theorem 2 persist.

**Independent simultaneous weak biases.** For local Bloch vectors of length at most $\delta$, the product $\Omega$ has $\lambda_{\min}(\Omega)\ge(1-\delta)^k/D$. The two joint expectations $w=(\langle U\rangle,\langle V\rangle)$ form a vector of length at most $\delta^k$. Its evolved length is at most $\delta^k/s$. Hence

$$
\|\Omega_t-\Omega\|_\infty=|w_t-w|/D\le(1+s^{-1})\delta^k/D .
$$

For $s=1/3$ and $\delta=1/4$ the right side lies strictly below the eigenvalue bound. Every product of the independent weak preparations has a complete history. Together they span all Hermitian matrices over the reals. The nonnegative weights required for physical mixtures still impose constraints.

<a id="sec-04d"></a>

### 4.3　A commuting probability model

**Example 5.** Divide $k$ trits into three equal sectors according to the sum of their values modulo three. Let $P_j$ be their projections, of rank $r=3^{k-1}$. Set $p_j=\operatorname{Tr}P_jR$. Rotate $p-(1,1,1)/3$ uniformly in the plane of zero-sum vectors and keep the remaining matrix $R-\sum_j p_jP_j/r$ fixed. Multiplying the uniform vector by $\operatorname{Tr}R$ for general matrices gives a linear equation.

The sector distribution of any complete positive solution lies in the inscribed disk of the probability triangle. Otherwise some rotation would make one probability negative. Conversely, each point of that disk is realized by $\sum_j p_jP_j/r$. The maximum probability of any sector is $2/3$, and all proper marginals stay fixed.

Take $p_j(t)=(1+b\cos(t+2\pi j/3))/3$ with $0<b<1$. At zero $P_0$ is the top spectral projection and admits no determinate branch. At $t=\pi/6$ the three probabilities are distinct and the frozen $P_0$ derivative is $-b/6$. All states and spectral projections on this curve commute.

Purity alone misses the change. Plane rotation preserves $\sum_j p_j^2$ and hence $\operatorname{Tr}R_t^2$. However,

$$
\sum_{j=0}^{2}p_j(t)^3
=\frac19+\frac{b^2}{6}+\frac{b^3}{36}\cos(3t) .
$$

The third moment varies. In general dimension a constant second moment cannot replace the full set of spectral tests in Theorem 1.

<a id="sec-05a"></a>

## 5　Finite reconstruction from the lowest layer

We first study $K$ without dynamics. All matrices are restricted to the common support $S$. Write $\mathcal D(S)$ for all density matrices on it. Allow arbitrary finite statistical mixtures. The set $K$ need not be closed.

**Theorem 3.** For any nonempty convex set of slices $K$, the following conditions are equivalent.

**M. Lowest layer.** Every nonuniform full-rank $\rho\in K$ admits at least one $\sigma\in K$ with

$$
\operatorname{Tr}\rho\sigma=\lambda_{\min}(\rho).
$$

**P. All layers.** For every $\rho\in K$ and each nonzero spectral projection $P$, the normalized projection $P/\operatorname{Tr}P$ belongs to $K$. This includes any nonzero kernel projection within $S$.

**J. Jordan structure.** The space $V$ contains $I_S$, is closed under the Jordan product and contains all its mathematical states as actual states. That is,

$$
X,Y\in V\ \Longrightarrow\ (XY+YX)/2\in V,\qquad
K=V\cap\mathcal D(S).
$$

Under M, the uniform state on a lowest layer of rank $r$ can be constructed exactly with at most $2r-1$ queries to M. An input of full rank with $k$ distinct eigenvalues requires at most $2d-k$ queries to process all layers. The count assumes an exact, known response to each query. It does not count samples needed to estimate an unknown matrix.

P implies M immediately. J implies P since spectral projections are real polynomials and powers are obtained by Jordan multiplication. The main steps construct P from M and then deduce J.

<a id="sec-05b"></a>

### 5.1　How an overlap restricts support

**First step of the proof.** Let $\lambda_1<\cdots<\lambda_k$ be the distinct eigenvalues of the full-rank actual state $\rho$, with projections $P_j$. Put $P=P_1$ and $\Delta=\lambda_2-\lambda_1$. For any mathematical state $\sigma$,

$$
\operatorname{Tr}\rho\sigma-\lambda_1
=\sum_{j=2}^k (\lambda_j-\lambda_1)\operatorname{Tr}P_j\sigma .
$$

Each term is nonnegative. Equality in M is therefore equivalent to $\sigma=P\sigma P$. If the left side is at most $\delta$, the probability outside the layer is at most $\delta/\Delta$. The exact test prescribes neither uniformity within the layer nor purity of the response.

Suppose several available states are supported in $P$ and let $\mu$ be any convex combination of them. Query

$$
\rho'=(1-\epsilon)\rho+\epsilon\mu,\qquad
0<\epsilon<\Delta/(1+\Delta).
$$

Inside $P$ the eigenvalues are at most $(1-\epsilon)\lambda_1+\epsilon$ and outside they are at least $(1-\epsilon)\lambda_2$. Thus $\rho'$ has full rank and is nonuniform. Its lowest layer is precisely that of $\mu$ restricted to $P$, including any null directions there. Every query within $P$ below uses this full-rank actual input.

For two independent preparations the swap $F$ satisfies $\operatorname{Tr}F(\rho\otimes\sigma)=\operatorname{Tr}\rho\sigma$. An internal swap comparator and an independent calibration of the lowest eigenvalue would allow an overlap check on a candidate. Access to the comparator and to the candidate are physical requirements in their own right.

<a id="sec-05c"></a>

### 5.2　Filling gaps and refining supports

**Second step.** Maintain a list of actual states $B_i$ with mutually orthogonal support projections $Q_i\le P$. Query $\rho$ directly and put the first response in the empty list. Then use two rules.

**Fill.** If $\sum_i Q_i\ne P$, form the uniform mixture $\mu$ of the current list. Its kernel within $P$ is exactly the uncovered part. A query as in Section 5.1 must return an actual state supported in the gap. Append it. All supports remain pairwise orthogonal even if the response occupies only part of the gap.

**Refine.** Suppose the supports cover $P$ and some $B_i$ is nonuniform on its own support. Reduce its weight. If other terms exist, let $C$ be their uniform mixture and let $\gamma>0$ be its smallest eigenvalue on $P-Q_i$. Put

$$
\mu=aB_i+(1-a)C,\qquad 0<a<\gamma/(1+\gamma).
$$

All eigenvalues inside $Q_i$ are below the other blocks. The lowest layer is that of $B_i$ on $Q_i$. If the list has only one member, take $\mu=B_i$ directly. As that state is nonuniform, the response has support strictly smaller than $Q_i$. Replace the old entry with the response. A gap now exists, so use the fill rule again.

Both operations form positive mixtures of known preparations and then call M. Replacement changes the list used for the next preparation. It never subtracts a physical state with negative probability. Prior access to the complementary state of an arbitrary projection is unnecessary.

<a id="sec-05d"></a>

### 5.3　Why twice the rank minus one suffices

Let $r=\operatorname{Tr}P$. Only filling increases the list length. The initial response counts as a fill. Nonzero mutually orthogonal supports allow at most $r$ fills. Each refinement must be followed by a fill before another refinement or termination, giving at most $r-1$ refinements. More formally let $l$ be the list length and let $e$ be one for a gap and zero otherwise. Each query strictly decreases the nonnegative integer

$$
B=2(r-l)-e
$$

Its initial value is $2r-1$, ruling out an infinite run. At termination the supports sum to $P$ and $B_i=Q_i/r_i$ where $r_i=\operatorname{Tr}Q_i$. The required preparation is

$$
\sum_i(r_i/r)B_i=P/r.
$$

**Example 6.** In a rank-three layer let the first response have probabilities $(1/5,1/5,3/5)$ in its eigenbasis. The next lowest-layer response can be $(1/3,2/3,0)$. Fill the third axis, refine the first two axes and finally fill the second. This run takes five queries. It attains the bound for this algorithm. We make no optimality claim across all possible strategies.

![Figure 2. Each cell is a support direction. Colors identify list entries. Empty cells are gaps. The lower row gives the remaining query budget.](figures/refine.svg)

Figure 2. Each cell is a support direction. Colors identify list entries. Empty cells are gaps. The lower row gives the remaining query budget.

<a id="sec-05e"></a>

### 5.4　Recovering every block and every spectral cut

**Third step.** Suppose the first $j<k$ uniform block states have been obtained. Put $Q=\sum_{i\le j}P_i$ and $R=\operatorname{Tr}Q$. Mixing in proportion to multiplicities gives $Q/R$. Now take

$$
\rho'=(1-a)\rho+aQ/R,\qquad R/(1+R)<a<1.
$$

Processed eigenvalues are at least $a/R$, while all others are at most $1-a$ and retain their original ordering. Thus the new input is full rank and nonuniform, with lowest block exactly $P_{j+1}$. Repeat the first two steps. All uniform block states are obtained in at most $\sum_i(2\operatorname{Tr}P_i-1)=2d-k$ queries.

Mixing with weights given by multiplicities divided by $d$ yields $\tau$. Skip this step if the initial full-rank state is uniform. For a possibly singular $\rho\in K$ use $(\rho+\tau)/2$. It has full rank and preserves every spectral projection within $S$, including the original kernel. Thus M implies P.

For a union of whole blocks $P=\sum_{i\in J}P_i$ write $p=\operatorname{Tr}P\rho>0$ and $r_i=\operatorname{Tr}P_i$. Then

$$
\frac{P\rho P}{p}=\sum_{i\in J}\frac{\lambda_i r_i}{p}\frac{P_i}{r_i}.
$$

The right side is a convex combination of actual slices. Treat the complementary outcome similarly when its probability is positive. Choose one history through each positive-weight slice and mix those histories with the same weights. This gives complete differentiable canonical conditional histories. Adding U, Corollary 1 and Theorem 1 give isospectrality and symmetry–order conservation.

<a id="sec-05f"></a>

### 5.5　Why the span is closed under squaring

**Fourth step.** P gives $\tau\in K$. Take a strictly positive mixture $\rho_0$ of finitely many actual states that affinely span $K$. It lies in the relative interior of $K$ and has full rank. Both $\rho_0$ and $\tau$ are strictly positive mixtures of the uniform spectral blocks of $\rho_0$. If they differ, the segment from $\rho_0$ to $\tau$ can be extended slightly beyond $\tau$ within that convex hull. Hence $\tau$ is in the relative interior of $K$.

For any $X\in V$, the direction $X-\tau\operatorname{Tr}X$ is a real combination of actual states with coefficients summing to zero. For sufficiently small $\epsilon>0$,

$$
\tau+\epsilon(X-\tau\operatorname{Tr}X)\in K .
$$

This state has the same spectral projectors as $X$. By P they lie in $V$ and their normalized versions in $K$. Hence $X^2\in V$, giving Jordan closure by polarization. Any density matrix in $V$ is a convex combination of its own uniform block states, so belongs to $K$. This proves J and completes Theorem 3.

**An operational restriction.** If $V$ is all Hermitian matrices, M is equivalent to availability of every density matrix as a complete slice. Real linear spanning by local choices leaves the nonnegativity of mixing weights unresolved. Section 4.2 provides an example with every weak product direction.

When $V$ is the entire diagonal Hermitian subspace, J requires the full classical simplex. The space of real symmetric matrices also admits J. In general M need not provide pure histories along every complex direction inside a degenerate block.

<a id="sec-06a"></a>

## 6　Replacing attainment by approximation

**Theorem 4.** Under Background A and U, suppose that every nonuniform full-rank actual state $\rho$ satisfies

$$
\inf_{\sigma\in K}\operatorname{Tr}\rho\sigma=\lambda_{\min}(\rho),
$$

Then all actual histories are isospectral and the symmetry–order sum is conserved. A dense family of full-rank trials suffices. The infimum need not be attained and the precision or resources for different inputs need not be uniform.

**Proof.** Put $f(A)=\inf_{\sigma\in K}\operatorname{Tr}A\sigma-\lambda_{\min}(A)$. The bound on linear expectations and the variational formula for the least eigenvalue give

$$
|f(A)-f(B)|\le 2\|A-B\|_\infty .
$$

Adding an arbitrarily small positive weight of a fixed full-rank actual state shows that full-rank actual states are dense in $\overline K$. The uniform state automatically satisfies $f(\tau)=0$. Thus $f$ vanishes on the closure. The closure is compact, so the infimum is attained there. Theorem 3 gives $\overline K=V\cap\mathcal D(S)$ and Jordan closure.

The map $T_t$ of Section 1.3 is continuous in finite dimension and satisfies $T_tK=K$. Thus $T_t\overline K=\overline K$ for every real $t$. Each limit state $\sigma$ defines a positive curve $u\mapsto T_u\sigma$ on the real line under one equation. Apply the extremum argument to the canonical conditional states on these curves. Linearity of $L$ transfers the vanishing derivative to the original state. Theorem 1 concludes the proof.

Take $K$ to be all strictly positive states with static trajectories. The infimum condition holds, yet no actual state is supported inside a proper spectral block. Theorem 4 alone cannot guarantee exact preparations.

<a id="sec-06b"></a>

### 6.1　An independent compact convex proof

Here is a proof suited to formal checking. Let $K$ be a nonempty compact convex set in a real inner product space, $a\in K$ and $y$ a target. Suppose $\langle a,x-y\rangle\ge0$ for every $x\in K$, with equality defining a face $F$. Assume also

$$
\langle y,x-y\rangle=0\quad(x\in F),
$$

$$
\forall u\in K\quad\exists w\in K\quad\langle u,w-y\rangle\le0 .
$$

**Lemma 2.** These hypotheses imply $y\in K$.

**Proof.** Taking $u=a$ proves $F$ nonempty. Choose a point $z$ of least norm in $F$. For each $c>0$ use the trial $(ca+z)/(c+1)$ to obtain $w_c\in K$ satisfying

$$
0\le c\langle a,w_c-y\rangle\le-\langle z,w_c-y\rangle.
$$

Take a convergent subsequence of the responses as $c$ tends to infinity. The right-hand side stays bounded. The limit $w$ lies in $F$ and satisfies $\langle z,w-y\rangle\le0$. The first variation along a segment at the minimum-norm point gives $\langle z,w-z\rangle\ge0$. Subtraction yields $\langle z,z-y\rangle\le0$. By the first displayed assumption,

$$
\|z-y\|_2^2=\langle z,z-y\rangle-\langle y,z-y\rangle\le0 .
$$

Thus $y=z\in K$. If the trial condition holds only on a dense subset, the set of pairs satisfying it is compact in $K\times K$. Its projection onto the first coordinate remains compact and hence covers $K$.

<a id="sec-06c"></a>

### 6.2　Testing a limit state by overlaps

Apply Lemma 2 to Hermitian matrices with inner product $\operatorname{Tr}AB$. Use the closure of the actual domain as the compact convex set. Let $P$ be the lowest spectral projection of $a$ with rank $r$ and put $y=P/r$. The variational principle gives the supporting inequality. Equality forces $x$ to be supported in $P$, hence

$$
\operatorname{Tr}yx=1/r=\operatorname{Tr}y^2 .
$$

For each trial $u$ the least overlap in the closure is $\lambda_{\min}(u)\le\operatorname{Tr}uy$. This checks every hypothesis of Lemma 2. It gives $P/r\in\overline K$ directly without splitting any degenerate directions.

**Two limits.** For a fixed input suppose the probability outside the layer in a candidate $\sigma$ is $\eta<1$. Put $\widehat\sigma=P\sigma P/(1-\eta)$. Project a purification of $\sigma$ by $P\otimes I$ and normalize. The squared overlap of the two purifying vectors is $1-\eta$. The pure-state distance formula and contractivity under partial trace give

$$
\frac12\|\sigma-\widehat\sigma\|_1\le\sqrt\eta .
$$

This only approximates some mathematical state supported on $P$. If $r>1$, it may remain far from $P/r$. Lemma 2 uses other actual trials. Those extra directions promote the existence of a state in the layer to the existence of its uniform state. A check on a single input of a particular history cannot dispense with this distinction.

<a id="sec-07a"></a>

## 7　A common Hamiltonian

**Theorem 5.** Under the hypotheses of Theorem 4 there is a fixed Hermitian matrix $H$ on the whole apparatus such that

$$
L(X)=-i[H,X]\quad(X\in V),\qquad
T_t\rho=e^{-itH}\rho e^{itH}\quad(\rho\in K).
$$

We set $\hbar=1$. There is no assumption that $L$ generates a positive semigroup on the entire matrix space. The theorem does not determine off-domain dynamics, interaction range or the additive constant of $H$ from the actual states.

**Proof.** Work on $S$. The proof of Theorem 4 gives isospectrality throughout $\overline K$, hence $T_t\tau=\tau$. For $X\in V$ choose $\epsilon>0$ small enough that

$$
\tau+\epsilon(X-\tau\operatorname{Tr}X)
$$

belongs to $\overline K=V\cap\mathcal D(S)$. It follows that $T_t X$ and $X$ also have the same spectrum. Polarization of the quadratic trace gives preservation of $\langle X,Y\rangle=\operatorname{Tr}XY$. Comparing the coefficients linear in $a$ in $\operatorname{Tr}(X+aY)^3$ before and after translation gives

$$
\operatorname{Tr}(T_tX)^2T_tY
=\operatorname{Tr}X^2Y
=\operatorname{Tr}T_t(X^2)T_tY .
$$

Since $V$ is closed under squaring and $T_tY$ runs over $V$, we obtain $T_t(X^2)=(T_tX)^2$. Polarizing again gives preservation of the Jordan product. Differentiation at zero shows that $L$ is skew-adjoint and obeys the derivation rule.

<a id="sec-07b"></a>

### 7.1　Recovering the generator by linear algebra

Write $X\circ Y=(XY+YX)/2$ and let $M_XY=X\circ Y$. Cyclicity of the trace makes $M_X$ symmetric on the real space $V$. Direct expansion gives

$$
[M_X,M_Y]Z=\frac14[[X,Y],Z] .
$$

The right side obeys the Jordan derivation rule and the left side is skew-adjoint. Orthogonally project $L$, in the Hilbert–Schmidt inner product of real operators, onto the real span of these commutators. The residual $G$ is still a skew-adjoint derivation, so $[G,M_X]=M_{GX}$.

Use $\operatorname{Tr}_V$ for the real operator trace on $V$. Skew-adjointness, orthogonality and cyclicity yield

$$
0=\operatorname{Tr}_V G[M_X,M_Y]
=\operatorname{Tr}_V [G,M_X]M_Y
=\operatorname{Tr}_V M_{GX}M_Y .
$$

Taking $Y=GX$ shows that the symmetric operator $M_{GX}$ has zero trace of its square. Hence $M_{GX}=0$. Applying it to $I_S$ gives $GX=0$. Thus $G=0$. A finite real linear system gives coefficients $c_j$ with

$$
L=\sum_jc_j[M_{X_j},M_{Y_j}],\qquad
H=\frac{i}{4}\sum_jc_j[X_j,Y_j].
$$

The matrix $H$ is Hermitian and implements the formula of Theorem 5 on $V$. An arbitrary uncoupled Hermitian block extends it over the orthogonal complement of $S$. This proves the theorem. The argument uses the concrete matrix representation of a Jordan algebra and needs no classification of the finite-dimensional algebras [3].

<a id="sec-07c"></a>

### 7.2　Delayed effects and mathematical extensions

**Corollary 2.** Under Theorem 5 each delay $h$ and effect $0\le E\le I$ have a single initial effect reproducing the delayed probability on all actual inputs,

$$
E_0=e^{ihH}Ee^{-ihH},\qquad
\operatorname{Tr}E_0\rho=\operatorname{Tr}E T_h\rho .
$$

Thus the delayed discrimination advantage on two actual statistical preparations is bounded by their initial half trace distance. The whole-state distance itself is conserved. If $V$ consists of all Hermitian matrices, the given linear equation agrees with the Hamiltonian commutator everywhere.

There is another extension using Jordan structure alone. Work on $S$ and let $\Pi_V$ be trace-orthogonal projection onto $V$. If $R\ge0$ and $\Pi_VR$ has negative spectral projection $P$, J gives $P\in V$. This would imply

$$
0>\operatorname{Tr}P\Pi_VR=\operatorname{Tr}PR\ge0 ,
$$

a contradiction. Thus $\Pi_V$ is positive, trace preserving and unital since $I_S\in V$. The map $T_h\Pi_V$ gives a positive trace-preserving extension [4]. Projection onto real symmetric matrices, for instance, averages transposition and identity. It can lose positivity in the presence of a spectator qubit. Theorem 5 also gives a unitary extension compatible with every static ancilla.

Different mathematical extensions can implement the same delay on the actual domain. The three-dimensional static example in Section 4.1 shows why positivity of one extension cannot certify the off-domain values of a separately specified equation. An internal controller's ability to read $E_0$ remains a further issue.

<a id="sec-08a"></a>

## 8　From rare joint outcomes to one preparation

Can a many-copy experiment replace exact preparation? We first specify additional inputs for this limit.

**Condition C.** A given family of Hermiticity- and trace-preserving real-linear translations $T_t$ acts on all Hermitian matrices of the apparatus. The one-copy set consists of all two-sided positive solutions,

$$
K=\{R\in\mathcal D(S): T_tR\ge0\ \ \forall t\in\mathbb R\}.
$$

Here the domain is fixed on $S$, which may be the entire physical space. Use complex-linear extension to form tensor products. The allowed $g$-copy states $K_g$ include independent products of one-copy actual states. Each $\Gamma\in K_g$ satisfies $T_t^{\otimes g}\Gamma\ge0$ for every common time $t$. Copies may be correlated and need not be independently shiftable.

For a fixed nonzero projection $P$ write

$$
q_g(P)=\sup_{\Gamma\in K_g}\operatorname{Tr}P^{\otimes g}\Gamma .
$$

**Theorem 6.** Under C, exactly one of the following alternatives holds.

**Attainable.** An actual one-copy state is supported inside $P$. Then $q_g(P)=1$ for every $g$.

**Unattainable.** There is $a\in(0,1]$ independent of $g$ such that for every $g$,

$$
q_g(P)\le\exp(-g a^3/512).
$$

Thus for the lowest projection of one fixed input, $q_g(P)^{1/g}\to1$ along an unbounded subsequence already implies M for that input. Repeat the test separately for the required inputs. The supremum concerns allowed preparations. Implementing the joint projection remains a separate issue.

<a id="sec-08b"></a>

### 8.1　A finite certificate for nonattainment

**Proof of Theorem 6.** In the attainable case take a product of the one-copy state. Otherwise let $\mathcal D_P$ be all mathematical states supported on $P$. By C, for every $R\in\mathcal D_P$ there are a time $t$ and an effect $E$ with $\operatorname{Tr}E T_t R<0$. A rank-one projection on a negative direction suffices. The strict inequality persists in a neighborhood of $R$.

Compactness gives a finite cover by pairs $(t_j,E_j)$. Write $T_t^*$ for the trace adjoint and define

$$
M_j=\max(1,\|T_{t_j}^*E_j\|_\infty),\qquad X_j=T_{t_j}^*E_j/M_j .
$$

Then $\|X_j\|_\infty\le1$. The compact convex set of vectors $(\operatorname{Tr}X_jR)_j$ is disjoint from the closed nonnegative orthant. A strict separating normal can be taken nonnegative, since otherwise it is unbounded below on the orthant. Normalize its components to probabilities $p_j$. There is $a>0$ such that

$$
A=\sum_jp_jX_j,\qquad PAP\le-aP,\qquad \|A\|_\infty\le1 .
$$

The compression inequality uses every pure state in $\mathcal D_P$. For a fixed finite certificate the largest margin $a$ is obtainable by semidefinite programming. The single-witness argument is shorter, as shown in Section 8.4.

The matrices $X_j$ may come from different times and need not commute. Positivity for each common delay does not justify choosing a different delay for each member of the array.

<a id="sec-08c"></a>

### 8.2　Exponential moments from common delays

Fix $\Gamma\in K_g$ and $0<r\le1/2$. Let $B_j=I-rX_j$. Common-time positivity, preservation of trace and the effect bounds give

$$
\operatorname{Tr}B_j^{\otimes g}\Gamma
=\operatorname{Tr}(I-rE_j/M_j)^{\otimes g}T_{t_j}^{\otimes g}\Gamma\le1 .
$$

Write $A_i$ for $A$ acting on copy $i$. Define

$$
H_g=\sum_{i=1}^g A_i,\qquad Z(s)=\operatorname{Tr}e^{-sH_g}\Gamma,\qquad
\Gamma_s=\frac{e^{-sH_g/2}\Gamma e^{-sH_g/2}}{Z(s)} .
$$

The auxiliary state $\Gamma_s$ is used only for estimation. Its physical availability is unnecessary. The $A_i$ on distinct sites commute, so the exponential factors as a tensor product. For $s\ge0$ we have $Z(s)\ge e^{-gs}$. The spectrum of $B_j$ lies in $[1/2,3/2]$. A similarity transform and the matrix exponential norm bound give

$$
\|B_j^{1/2}e^{-sA/2}B_j^{-1/2}\|_\infty
\le\exp(\sqrt3\,s/2).
$$

Indeed, the transformed generator $B_j^{1/2}A B_j^{-1/2}$ has norm at most $\sqrt3$. Insert tensor powers of $B_j^{-1/2}B_j^{1/2}$ on the two sides of the numerator of $\operatorname{Tr}B_j^{\otimes g}\Gamma_s$. For positive $Y$ use $\operatorname{Tr}CYC^\dagger\le\|C\|_\infty^2\operatorname{Tr}Y$. This gives

$$
\operatorname{Tr}B_j^{\otimes g}\Gamma_s\le e^{(1+\sqrt3)gs}\le e^{3gs}.
$$

Each step uses a single test index $j$. No operators belonging to distinct tests have been interchanged.

<a id="sec-08d"></a>

### 8.3　From exponential moments to a joint probability

Let $\bar X_j$ be the arithmetic mean of $X_j$ across the copies. Apply scalar log concavity to the spectral distribution of $B_j^{\otimes g}$. Using $\ln(1-u)\ge-u-u^2$ for $|u|\le1/2$ gives

$$
3gs\ge\operatorname{Tr}\Gamma_s\ln(B_j^{\otimes g})
\ge -rg\operatorname{Tr}\bar X_j\Gamma_s-gr^2 .
$$

Average with weights $p_j$ and set $r=a/8$. For $0\le s\le s_*=a^2/256$,

$$
\frac{(\ln Z)'(s)}{g}=-\frac{\operatorname{Tr}H_g\Gamma_s}{g}
\le r+3s/r\le7a/32\le a/4.
$$

Integration yields $Z(s_*)\le e^{gas_*/4}$. On the other hand $PAP\le-aP$ and $\|A\|_\infty\le1$ give the Taylor estimate

$$
Pe^{s_*A}P\le(1-as_*+s_*^2 e^{s_*}/2)P\le e^{-3as_*/4}P .
$$

For $B>0$, $P\le qB$ is equivalent to $\|P B^{-1}P\|_\infty\le q$. Sandwich by $B^{-1/2}$ and use equality of the nonzero spectra of the two product orders. Take $B=e^{-s_* A}$ and tensor the positive order inequality to obtain

$$
\operatorname{Tr}P^{\otimes g}\Gamma\le e^{-3gas_*/4}Z(s_*)
\le \exp(-ga^3/512).
$$

The bound holds uniformly for all allowed joint states, proving the theorem. No separability, permutation symmetry or arbitrary extendibility of $\Gamma$ was used.

<a id="sec-08e"></a>

### 8.4　Single witnesses and remote conditioning

**Separation at a single time.** If $\|X\|_\infty\le1$ and $PXP\le-aP$, put $r=a/4$ and $B=I-rX$. A geometric series gives

$$
PB^{-1}P\le(1-ra+r^2/(1-r))P\le(1-a^2/6)P.
$$

The first inequality in Section 8.2 now gives $q_g(P)\le(1-a^2/6)^g$. For rank-one $P$, the sole mathematical state supported there must lose positivity at some time if it is not actual under C. The stronger bound applies.

**If remote conditioning is available.** A different short proof requires a compact one-copy set, independent products, compatible marginals and closure of the remaining array under positive-probability conditioning with $P$ on one member. Conditioning successively gives

$$
q_g(P)\le q_1(P)q_{g-1}(P),\qquad q_g(P)=q_1(P)^g .
$$

Independent products give the lower bound. This version needs no global linear law of the kind assumed in C. The array of Section 3.3 has the required conditioning property. For the half-tick projection of Section 3.4 we obtain

$$
q_g(P_+(1/2))=\left(\frac{1+\sqrt{41/45}}{2}\right)^g .
$$

Requiring only single-copy marginals to belong to $K$ cannot justify the product rule. For the ellipsoid, mix all-positive and all-negative pure $Z$ strings with weights $2/3,1/3$. Each marginal is admissible, yet all-positive probability remains $2/3$ for any number of sites. This static marginal test says nothing about positivity under joint translation.

<a id="sec-09a"></a>

## 9　Retaining a fraction of the lowest-layer bias

The previous section placed a lower bound on joint probability for one fixed projection. This section gives an alternative sufficient route. Exact preparation of particular pure states may remain unavailable. The cost is a uniform guarantee on all actual mixture trials of an array.

Let $K_g$ be the convex set of actual $g$-copy slices with joint support $S^{\otimes g}$ and $d_g=d^g$. Assume Background A and U for each array. Independent product histories are jointly realizable and evolve as independent products. Correlated histories are allowed. Each one-copy marginal must lie in the one-copy closure. Write $V_g=\operatorname{span}_{\mathbb R}K_g$ and $\tau_g=I/d_g$.

**Theorem 7.** Suppose that along an unbounded sequence of $g$ there is a common $\alpha_g\in(0,1]$ for each $g$ such that every nonuniform full-rank $R\in K_g$ satisfies

$$
\inf_{B\in K_g}\operatorname{Tr}RB
\le(1-\alpha_g)/d_g+\alpha_g\lambda_{\min}(R).
$$

If $-\ln\alpha_g=o(g)$ along this sequence, every real-time translation preserves the trace norm of every Hermitian matrix in the one-copy space $V$. All actual one-copy histories are isospectral and the symmetry–order sum is conserved.

Here $\alpha_g$ is the fraction of the shift from the uniform expectation towards the minimum that can be attained. It may tend to zero, for example as $\alpha_g=(1+g)^{-2}$. Neither exact attainment of the minimum nor prior availability of $\tau_g$ is required. We first prove the norm statement, then use Theorem 8 for isospectrality.

To apply Theorem 7 to a fixed finite system, take that whole system as one unit. The array trials remain an additional physical accessibility hypothesis.

<a id="sec-09b"></a>

### 9.1　Why the uniform state lies in the relative interior

**Proof of Theorem 7.** Suppress array subscripts. Replace $K$ by its compact convex closure. The condition extends by continuity. Write $n$ for the present dimension, $\tau=I/n$ and $\alpha>0$. For any $A\in K$ take

$$
c=\alpha/(2n),\qquad Y=\tau-c(A-\tau).
$$

Then $Y=(1-\alpha)\tau+\alpha R$ where $R=\tau-(A-\tau)/(2n)$ is a density matrix since $\lambda_{\max}(A)\le1$. Choose $Z\in K$ nearest to $Y$ in Hilbert–Schmidt norm. The nearest-point inequality gives

$$
\operatorname{Tr}(Z-Y)(B-Y)\ge\|Z-Y\|_2^2\qquad(B\in K).
$$

The trial $U=(Z+cA)/(1+c)$ belongs to $K$ and satisfies $(1+c)(U-\tau)=Z-Y$. The hypothesis gives $B\in K$ with

$$
\operatorname{Tr}UB\le(1-\alpha)/n+\alpha\lambda_{\min}(U)
\le\operatorname{Tr}UY .
$$

Since $B$ and $Y$ have equal trace, the nearest-point inequality forces $Z=Y$. Every $A$ therefore has a short reflected extension through $\tau$ that belongs to $K$. Mixing $A$ with $Y$ yields $\tau$. Take a finite affinely spanning family of choices of $A$. The convex hull of these positive and negative directions gives a relative neighborhood of $\tau$.

This establishes relative interior in the closure without presupposing a procedure on arbitrary mathematical states or using $Y$ as an actual trial.

<a id="sec-09c"></a>

### 9.2　A bounded extension from biased preparations

Let $\Pi$ be trace-orthogonal projection onto the current $V$. Given $X\in V$, take a small perturbation $\tau+\epsilon(X-\tau\operatorname{Tr}X)$ in the relative neighborhood just obtained. Subtract the uniform contribution and divide by $\epsilon$. The hypothesis yields

$$
\min_{B\in K}\operatorname{Tr}XB
\le (1-\alpha)\operatorname{Tr}X/n+\alpha\lambda_{\min}(X).
$$

Consequently, for every mathematical state $R$,

$$
(1-\alpha)\tau+\alpha\Pi R\in K .
$$

Indeed, this point lies in $V$ and its expectation in any direction $X\in V$ is at least the minimum on the left of the first display. A point outside the compact convex set $K$ would contradict this by strict separation. No positivity assumption on $\Pi$ has entered.

Write $T_t^{[g]}$ for the translation of the array. It maps $K$ to itself. Apply it to the preceding inclusion and rearrange. Since both states have unit trace norm,

$$
\|T_t^{[g]}\Pi R\|_1\le 2/\alpha-1 .
$$

The positive and negative spectral parts of a Hermitian $Y$ are trace weights times density matrices whenever nonzero. The weights sum to $\|Y\|_1$. Thus

$$
\|T_t^{[g]}\Pi Y\|_1\le(2/\alpha-1)\|Y\|_1 .
$$

This bound is the same for either sign of time. It controls amplification of a linear extension, without claiming positivity on all inputs.

<a id="sec-09d"></a>

### 9.3　Tensor powers remove subexponential cost

Restore the array subscripts. Let $X\in V$ be any one-copy Hermitian matrix, possibly with negative eigenvalues. Expand $X^{\otimes g}$ using a finite real combination of actual states. Independent product histories and U give

$$
X^{\otimes g}\in V_g,\qquad
T_t^{[g]} X^{\otimes g}=(T_t X)^{\otimes g}.
$$

The array equation need not coincide with a tensor power of the one-copy translation on arbitrary correlated inputs. We used consistency only on the independent products spanning this particular matrix. The previous bound and trace-norm multiplicativity give

$$
\|T_tX\|_1^g\le(2/\alpha_g-1)\|X\|_1^g .
$$

Take $g$th roots and pass to the specified subsequence. Since $\ln(2/\alpha_g-1)=o(g)$ this proves nonexpansion. Applying the same result to $-t$ and $T_tX$ proves equality.

We also need $I_S$ in the one-copy space $V$. For any array passing the test, $\tau_g$ is in the array closure. If every one-copy marginal belongs to the one-copy closure, partial trace yields $\tau\in\overline K$. This is the marginal compatibility assumed in this section. Directly assuming $I_S\in V$ would also suffice. The next theorem gives the remaining step.

**Quantitative converse.** If some nonzero $X$ has ratio $b=\|T_tX\|_1/\|X\|_1>1$, every admissible $\alpha_g$ must satisfy $\alpha_g\le2/(1+b^g)$. In Theorem 2, take $Z$ tensored with a uniform auxiliary in logical coordinates to get $b=3$.

<a id="sec-09e"></a>

### 9.4　Trace-norm rigidity on a subspace

**Theorem 8.** Let $V$ be a real subspace of finite Hermitian matrices containing the identity. Let $T_t$ be a continuous one-parameter group of trace-preserving real-linear trace-norm isometries of $V$. Then $T_t I=I$ and the spectrum of every $X\in V$ is preserved with multiplicities. Closure under squaring is unnecessary.

**Lemma 3.** If $B>0$, $Y=Y^\dagger$ and $\lambda\mapsto\|Y-\lambda B\|_1$ is piecewise affine with finitely many pieces, then $Y$ and $B$ commute.

**Proof.** Induct on dimension. If $B^{-1/2}YB^{-1/2}$ has just one distinct eigenvalue, $Y$ is a scalar multiple of $B$. Otherwise select an open interval between consecutive distinct eigenvalues, avoiding every breakpoint. On this interval $D_\lambda=Y-\lambda B$ is invertible and indefinite by invariance of inertia under congruence.

For invertible Hermitian $D$ the maximization

$$
\|D\|_1=\max_{-I\le C\le I}\operatorname{Tr}CD
$$

has the unique solution $\operatorname{sgn}D$. In an eigenbasis of $D$ the diagonal entries are forced to their respective signs. Positivity of $I\pm C$ forces the associated off-diagonal entries to vanish.

Take the optimizer $C$ at one interior point. The affine function $\operatorname{Tr}CD_\lambda$ lies below the affine norm on this interval and agrees at an interior point. It agrees throughout. Thus $C$ commutes with every $D_\lambda$ there, hence with $Y$ and $B$. Both sign subspaces are nonzero and give a common reducing decomposition.

<a id="sec-09f"></a>

### 9.5　Recovering every multiplicity from the norm

In this reducing decomposition both block norms are convex functions whose sum is the original piecewise affine norm. On each affine interval the two nonnegative convexity gaps add to zero. Each block norm is therefore affine there as well. Apply induction to the two blocks to get $[Y,B]=0$. This proves Lemma 3.

**Proof of Theorem 8.** For a Hermitian matrix, positivity is equivalent to equality of trace and trace norm. Thus $T_t,T_{-t}$ preserve order in $V$. Write $B_t=T_t I$. Take $c$ large enough that $T_{-t}I\le cI$. Then $I\le cB_t$ and $B_t>0$.

For any $Y\in V$ set $X=T_{-t}Y$. Isometry gives

$$
\|Y-\lambda B_t\|_1=\|X-\lambda I\|_1
=\sum_j|\lambda_j(X)-\lambda|.
$$

Lemma 3 shows that $B_t$ commutes with all of $V$. The entire family $B_t$ is simultaneously diagonalizable. Its real span $W$ is translation invariant. In that basis the trace-norm unit ball of $W$ is a section of a finite-dimensional $\ell^1$ ball by a subspace, a polytope with finitely many vertices. A continuous group fixes this finite vertex set pointwise. Hence it fixes their span $W$, in particular $I=B_0$.

The displayed absolute-value sum is now identical before and after translation. At each real $a$ the right derivative minus the left derivative equals twice the multiplicity of $a$. All multiplicities agree. This proves Theorems 8 and 7.

<a id="sec-09g"></a>

### 9.6　Delayed discrimination and the cost of retries

Let $A,B$ be two known statistical preparations of a finite group. The initial half trace distance $d_0=\|A-B\|_1/2$ is the maximum probability gap over mathematical binary readouts [5]. If a delayed readout has probabilities $p,q$ and one initial effect approximates each to error at most $\epsilon$, then

$$
|p-q|\le d_0+2\epsilon .
$$

The working records in Section 3.2 have $d_0=1/3$ and $(p,q)=(1,0)$, hence $\epsilon\ge1/3$. Reading $J_0$ initially attains equality. A common error guarantee of $1/8192$ fails on this apparatus.

**Parity mixtures.** Mix products of $g$ copies uniformly within each label parity to obtain $A_g,B_g$. Expansion gives

$$
A_g-B_g=2^{1-g}(A-B)^{\otimes g},\qquad \|A_g-B_g\|_1/2=d_0^g .
$$

The product of the delayed $J_1$ signs distinguishes the preparations perfectly. For $m$ independent initial retries the difference of output probabilities is at most $m d_0^g$, by telescoping the difference of the product states. For advantage $a>0$ this gives $\ln(m/a)\ge g\ln 3$. Repeating the same group $N$ times gives initial distance at most $N3^{-g}$. By itself this last estimate gives no positive exponent in $N$ at fixed $g$.

The example separates the guarantees associated with a common effect, arbitrary group size and small preparation cost. The array hypothesis in Theorem 7 explicitly covers all actual mixture backgrounds.

<a id="sec-09h"></a>

### 9.7　Amplifying a single quadratic advantage

Let $F$ index a pair of preparations of initial half trace distance $d_F(0)$. Use $A,B$ for the delayed states and put $M=(A+B)/2$ and $C=(A-B)/2$. Under equal priors, for a delayed projective measurement $E_j$ write $p_j=\operatorname{Tr}ME_j$ and $z_j=\operatorname{Tr}CE_j/p_j$, omitting zero probabilities. The posterior mean of the label is $z_j$. Define $w=\sum_j p_j z_j^2$ and let $w_F(h)$ be the supremum over such measurements. Since $|z_j|\le1$, $w$ is bounded by the current half trace distance.

**Corollary 3.** Suppose all finite repetitions, parity samplings and their joint decisions are available. Whenever the sum of delayed errors is sufficiently small, suppose one initial effect approximates both probabilities to some fixed $\epsilon<1/2$. Then $w_F(h)\le d_F(0)$.

**Proof.** Suppose a readout gives $w>d=d_F(0)$. Take the parity mixture of $k$ copies, of initial distance $d^k$. The delayed distributions are $(1\pm Z)\prod_i p_{j_i}$ with $Z=\prod_i z_{j_i}$. Their square-root overlap satisfies

$$
\mathbb E\sqrt{1-Z^2}\le1-w^k/2 .
$$

Draw $m$ independent mixtures under the same new label and choose the more likely label. The error sum is at most the $m$th power of the overlap, while the initial distance is at most $md^k$. Set $m=\lceil2\ln(1/\eta)/w^k\rceil$ and take $k$ sufficiently large. Both are at most $\eta$. Section 9.6 forces $\epsilon\ge1/2-\eta$, a contradiction.

This implication from common precision at unrestricted group sizes to the discrimination bound uses no conservation assumption.

<a id="sec-10a"></a>

## 10　What an internal record can do

**Proposition 1. Support of an exact record.** Fix an actual whole state $\rho$ of full rank on $S$ and a proper spectral projection $P$. Suppose ignoring the outcomes recovers the entire current state and the same record effect $0\le R\le I$ reads one and zero on the two branches. The compression of $R$ to $S$ must equal $P$.

**Proof.** By Section 2.2 the two branch states are faithful on $P$ and $I_S-P$, respectively. The first gives $\operatorname{Tr}(I-R)\sigma_1=0$, so $(I-R)P=0$. The second gives $R(I_S-P)=0$. Combine the two equations.

If $S$ is the whole space and a specified independent record factor can read only $I_{\rm rest}\otimes R_0$, we must already have $P=I_{\rm rest}\otimes R_0$. A general whole-system spectral projection lacks this tensor form. Adding a blank register omitted from the original accounting changes the whole input and the problem itself.

This conclusion concerns the same instant and the same whole state, with exact reconstruction of the matrix on ignoring the outcome. If writing a record may change the whole state, or decoding occurs later, first-order agreement must be checked anew. The argument allows reading an existing classical record on promised inputs.

The existence of canonical conditional histories suffices for isospectrality. If producing a branch also means measuring the original apparatus and retaining a readable flag, the extra record constraint applies.

<a id="sec-10b"></a>

### 10.1　Universal programs and promised inputs

**Proposition 2. Orthogonality of exact sharp programs [6].** Let $0\le G\le I$ be one fixed effect on finite-dimensional data and program spaces. If program states $\alpha,\beta$ implement distinct projections $P,Q$ on every data input, their supports must be orthogonal.

**Proof.** A product of a vector in the certain subspace of $P$ and a support vector of $\alpha$ lies in the eigenvalue-one space of $G$. In the spectral decomposition of $\alpha$, every positive-weight expectation is at most one and their average is one. The same argument for impossible outcomes gives the kernel. If $(I-Q)P\ne0$, choose $\psi\in\operatorname{ran}P$ and $\phi\in\ker Q$ with $\langle\psi,\phi\rangle\ne0$. For any program support vectors $a,b$,

$$
0=\langle\psi\otimes a,\phi\otimes b\rangle
=\langle\psi,\phi\rangle\langle a,b\rangle .
$$

If $(I-Q)P=0$, distinctness implies $(I-P)Q\ne0$ and one can exchange them. This proves orthogonality.

A fixed finite program register therefore cannot implement a continuum of different sharp projections exactly on all unknown data inputs. A guarantee restricted to two candidates may lack the cross inputs needed for this argument.

**Scope.** Theorem 3 permits a preparation chosen separately for each trial. Proposition 2 concerns a fixed joint effect. The former entails no universal exact programmer. A program dimension bound alone cannot disprove first-order conditions on specified inputs.

<a id="sec-10c"></a>

### 10.2　Near certainty and finite time steps

Fix a projection $P$ and time $t$. Suppose branch readings $q_i$ lie in the unit interval on the real line, are twice differentiable and obey $|q_i''|\le B$. For nominal outcomes $b_i\in\{0,1\}$ choose $f_i=q_i$ or $1-q_i$ so that $f_i(t)=|q_i(t)-b_i|$. From

$$
0\le f_i(t+u)\le f_i(t)+u f'_i(t)+Bu^2/2
$$

take $u$ of sign opposite to the derivative with magnitude $\sqrt{2f_i(t)/B}$. Then $|q'_i(t)|\le\sqrt{2B f_i(t)}$. A bounded affine function is constant when $B=0$. For $f_i(t)=0$ use the interior extremum.

Suppose the average certainty error under the fixed initial weights $w_i$ is at most $\eta$. If the original probability agrees with the average reading to within $\delta$ at both $t,t+\Delta$, Cauchy–Schwarz and Taylor expansion give

$$
|p(t+\Delta)-p(t)|
\le2\delta+\Delta\sqrt{2B\eta}+B\Delta^2/2 .
$$

Here $\Delta>0$. Put $g_P(t)=p'(t)$. If also $|p''|\le B_0$, then

$$
|g_P(t)|\le2\delta/\Delta+\sqrt{2B\eta}+(B+B_0)\Delta/2 .
$$

A fixed positive slope therefore precludes bounded curvature together with $\eta\to0$ and $\delta=o(\Delta)$. If the same fixed readout passes the two-point check at every step over a delay $h$, the total error in $n$ equal steps is at most $2n\delta+h\sqrt{2B\eta}+Bh^2/(2n)$. Readings of different moving spectral projections cannot simply be telescoped.

<a id="sec-10d"></a>

### 10.3　An exact speed for the spectrum

**Proposition 3.** For a finite-dimensional $C^1$ history write $x(t)$ for the ordered eigenvalue vector. Sum over distinct eigenvalues at each instant and define

$$
v_{\rm sp}(t)=\tfrac12\sum_\lambda|\operatorname{Tr}P_\lambda\dot\rho_t|.
$$

Then $v_{\rm sp}(t)=\|\dot x(t)\|_1/2$ almost everywhere. Hence

$$
\frac12\|x(u)-x(t)\|_1\le\int_t^u v_{\rm sp}(s)\,ds\qquad(t<u).
$$

**Proof.** The variational bound for Hermitian perturbations makes each ordered eigenvalue locally Lipschitz on compact time intervals, hence absolutely continuous and differentiable almost everywhere [7]. At times when all components are differentiable, equal consecutive eigenvalues have equal derivatives, since their nonnegative gaps attain a minimum of zero.

Isolate a degenerate cluster by a small contour. Continue its projection $P(s)$ nearby at fixed rank. The resolvent integral gives differentiability of $P(s)$. Differentiating $P^2=P$ makes both diagonal blocks of $\dot P$ vanish, while $\rho_t$ is block diagonal in this decomposition. Thus $\operatorname{Tr}\dot P\rho_t=0$. The sum of the eigenvalue derivatives in the cluster is $\operatorname{Tr}P\dot\rho_t$. Within the cluster the derivatives have the same sign, so the absolute values may be summed blockwise. Integration gives the second claim.

For the full-rank trajectory of Theorem 2 the spectrum moves monotonically from tick zero to tick one. Both sides of the bound equal $1/4$. This lower-bounds the integrated first-order discrepancies across all spectral blocks.

<a id="sec-10e"></a>

### 10.4　What a discrete calibration can miss

For the system in Section 3.4 choose the current top spectral projection at each instant and define $g(t)=\operatorname{Tr}P_+(t)\dot\Omega_t$. The chosen projection is frozen during each differentiation. Write $e(t)=(1-h_t)/2$ for the smallest attainable single-branch certainty error.

At zero $g=0$ and $e=1/3$. The rate vanishes even though the required endpoints are unavailable. At one both quantities vanish. Halfway,

$$
e=\frac{1-\sqrt{41/45}}2,\qquad g=\frac{\pi}{4\sqrt5}.
$$

The maximum of $g$ occurs earlier. Use $v_t^2=(1+8\sin^2\theta)/9$ and Section 3.5. Setting $u=\sin^2\theta$ reduces the calculation to maximizing $u(1-u)/(1+8u)$ at $u=1/4$. Thus on $0\le t\le1$,

$$
g(1/3)=\pi/8=\max_t g(t).
$$

Even exact repeatable working records at integer ticks need not supply the spectral branches at intervening times.

![Figure 3. Green gives the frozen readout derivative per tick. Brown gives the minimum certainty error. Guides mark one third and one half of a tick.](figures/slope.svg)

Figure 3. Green gives the frozen readout derivative per tick. Brown gives the minimum certainty error. Guides mark one third and one half of a tick.

<a id="sec-11a"></a>

## 11　An infinitesimal test for positive extensions

Section 7 obtained a common unitary implementation from lowest-layer preparations. Here we fit the evolution of a basis of actual inputs over very short positive delays. This test does not require preparing all canonical conditional states.

Under Background A and U choose a basis $\rho_1,\ldots,\rho_m$ of $V$ from $K$. Let $\mathcal P$ consist of real-linear maps on all Hermitian matrices of the apparatus that are positive and trace preserving. We assume neither complete positivity nor invertibility. Define

$$
\delta(h)=\min_{\Phi\in\mathcal P}\max_j
\frac12\|\Phi\rho_j-T_h\rho_j\|_1 .
$$

Positive trace-preserving maps contract the trace norm on Hermitian inputs, as seen by separating the positive and negative parts. Thus $\mathcal P$ is closed and bounded. The minimum is attained.

**Theorem 9.** The following are equivalent.

**(a)** There is a sequence $h_n\downarrow0$ with $\delta(h_n)/h_n\to0$.

**(b)** For every $h>0$ some linear positive trace-preserving map on the full space implements $T_h$ on all actual inputs.

**(c)** A fixed whole-system Hamiltonian $H$ gives $L(X)=-i[H,X]$ for all $X\in V$.

If they fail, $\delta(h)/h$ has a strictly positive limit as $h\downarrow0$. Its value may depend on the actual basis. Whether it vanishes is independent of that choice.

Unitary conjugation proves (c) implies (b), and (b) implies (a) directly. We prove the other two implications below. When passing from (b) to (c) we allow separate choices of extension for each delay. They need not satisfy a semigroup law on inaccessible inputs.

<a id="sec-11b"></a>

### 11.1　From short-time error to every delay

**From (a) to (b).** Choose a minimizer $\Phi_n$ for step $h_n$. The sum of absolute coordinates of an actual state in the chosen basis has a uniform bound $C$ since the coordinate map is continuous and $K$ is bounded. The one-step half trace distance error on any actual state is therefore at most $C\delta(h_n)$.

Fix $t>0$ and set $k_n=\lfloor t/h_n\rfloor$. Telescope along the true trajectory. The outer powers of $\Phi_n$ in each summand are contractions, so

$$
\frac12\|\Phi_n^{k_n}\rho-T_{k_nh_n}\rho\|_1
\le k_n C\delta(h_n)\longrightarrow0 .
$$

Extract a convergent subsequence of these powers in compact $\mathcal P$. Continuity of the actual translations makes the limit a common extension of $T_t$.

**Negative delays.** Fix $t>0$. For every integer $l$, $T_{lt}$ takes our actual basis into states. These operators are uniformly bounded on $V$. Take a strictly increasing sequence $n_j$ with diverging gaps along which $T_{n_jt}$ converges. Write $l_j=n_{j+1}-n_j$. Then

$$
T_{l_jt}-I=(T_{n_{j+1}t}-T_{n_jt})T_{-n_jt}\longrightarrow0 .
$$

Condition (b) gives positive trace-preserving extensions for $(l_j-1)t$. A subsequential limit extends $T_{-t}$. The resulting backward map need only invert the forward extension on $V$.

Choose an actual state $R$ of full rank relative to $S$. Every positive matrix supported on $S$ is bounded above by some $cR$. Positivity and $\Phi R=T_tR$ keep its image supported on $S$. We henceforth restrict extensions to $S$, where $R>0$.

<a id="sec-11c"></a>

### 11.2　Observables fixed by all zero-delay maps

**From (b) to (c).** Let $\mathcal N_t$ consist of the trace duals of all extensions on $S$ implementing time $t$. Thus $N\in\mathcal N_t$ is positive and unital, and

$$
\operatorname{Tr}\rho N(X)=\operatorname{Tr}T_t\rho X
\qquad(\rho\in K,\ X=X^\dagger).
$$

Composition adds the times. Introduce the common fixed space

$$
J=\bigcap_{N\in\mathcal N_0}\ker(N-I).
$$

It contains $I_S$. In finite dimension, adding a map that removes any excess direction strictly reduces the dimension. Finitely many maps $N_1,\ldots,N_k$ give the same intersection. Include the identity if needed.

Every unital positive map satisfies $N(X^2)\ge N(X)^2$. For $X=\sum_j x_jP_j$ the difference equals

$$
\sum_j(x_jI-N(X))\,N(P_j)\,(x_jI-N(X)).
$$

Also $N_i^*R=R$. Thus each $N_i$ contracts the real Hilbert norm $\|X\|_R^2=\operatorname{Tr}RX^2$. If their average $A$ fixes $X$, the average of the squared distances from $N_iX$ to $X$ is at most zero. The fixed space of $A$ is precisely $J$.

Average the first $n$ nonnegative powers of $A$. The limit is a projection $E$. On $\ker(I-A)$ each average acts identically. On $\operatorname{ran}(I-A)$ it tends to zero by telescoping. The intersection is trivial, and their dimensions sum to the full dimension. Hence

$$
E\in\mathcal N_0,\qquad E^2=E,\qquad \operatorname{ran}E=J .
$$

<a id="sec-11d"></a>

### 11.3　Independence of the compressed action

For $X\in J$, the difference $E(X^2)-X^2$ is positive and has zero expectation in the faithful state $R$. Hence $E(X^2)=X^2$, so $J$ is closed under squares and the Jordan product. Replace $X$ by $X+uY$ in the square inequality for both signs of real $u$. The constant term vanishes, forcing the linear term to vanish. For any Hermitian $Y$ we obtain

$$
E(X\circ Y)=X\circ E(Y),\qquad EM_X=M_X E .
$$

This property will transfer the action on $J$ back to the whole apparatus.

Pick any $N_t\in\mathcal N_t$ and set $C_t=EN_t|_J$. Every reverse choice $C_{-t}$ is its two-sided inverse. Indeed, both $EN_{-t}EN_t$ and $EN_tEN_{-t}$ belong to $\mathcal N_0$ and hence fix $J$ pointwise. Fixing one inverse proves uniqueness of the forward choice. Composing again gives

$$
C_{t+u}=C_tC_u,\qquad C_0=I_J .
$$

Let $t_n\to t$ and choose corresponding extensions. By compactness, every subsequence has a convergent further subsequence. The limit belongs to $\mathcal N_t$. Its compression is always $C_t$, proving continuity.

Both $C_t$ and its inverse are unital and positive. Apply the square inequality to $C_t$ and then to its inverse on $J$. This yields $C_t(X^2)=(C_tX)^2$. The inequality is available from the full-space composition $EN_t$. Thus $C_t$ is a continuous one-parameter group of Jordan automorphisms on $J$.

<a id="sec-11e"></a>

### 11.4　Lifting the generator to the whole system

For small $b>0$, $B=\int_0^b C_s\,ds$ is invertible since $B/b\to I_J$. The product $C_tB=\int_t^{t+b} C_s\,ds$ is differentiable. Thus $C_t$ is differentiable, and its generator $G$ is a Jordan derivation of $J$.

Section 7.1 used skew symmetry. Here equip $J$ with the real inner product

$$
\gamma(X,Y)=\operatorname{Tr}_J(M_X M_Y) .
$$

It is positive definite since $M_X$ is self-adjoint for the ordinary trace inner product and $M_X I_S=X$. Each derivation $A$ satisfies $[A,M_X]=M_{AX}$. Cyclicity gives $\gamma(AX,Y)+\gamma(X,AY)=0$. Hence $-\operatorname{Tr}_J(AB)$ is a positive definite inner product on derivations.

A derivation $A$ orthogonal to every $[M_X,M_Y]$ satisfies

$$
0=\operatorname{Tr}_J A[M_X,M_Y]
=\operatorname{Tr}_J M_{AX}M_Y=\gamma(AX,Y) .
$$

Thus $A=0$ and $G$ is a real linear combination of these commutators. Use the same combination on the full space as in Section 7.1 to obtain $i[H,\cdot]$. Its exponential $U_t(X)=e^{itH}Xe^{-itH}$ commutes with $E$ because each $M_X$ does. It restricts to $C_t$ on $J$.

For every actual state $\rho$ and every Hermitian readout $Y$,

$$
\operatorname{Tr}T_t\rho Y
=\operatorname{Tr}\rho N_t E(Y)
=\operatorname{Tr}\rho C_t E(Y)
=\operatorname{Tr}\rho U_t(Y) .
$$

Here $E^*$ fixes the actual states at both endpoints. This proves $T_t\rho=e^{-itH}\rho e^{itH}$, giving (c). Extend $H$ by zero on $S^\perp$.

<a id="sec-11f"></a>

### 11.5　Short-time slope of the best extension error

Put $\mathbf a=(\rho_j)_j$ and $\mathbf v=(L\rho_j)_j$. Equip matrix tuples with the maximum of their component half trace norms. Define the compact convex set

$$
\mathcal C=\{(\Phi\rho_j)_j:\Phi\in\mathcal P\}.
$$

It contains $\mathbf a$. Since $T_h=\exp(hL)$ and distance is 1-Lipschitz,

$$
\frac{\delta(h)}{h}
=\operatorname{dist}\bigl(\mathbf v,(\mathcal C-\mathbf a)/h\bigr)+O(h).
$$

The sets inside the distance increase as $h\downarrow0$ by convexity. Writing $Q$ for the closure of their union yields

$$
\lim_{h\downarrow0}\frac{\delta(h)}h
=\operatorname{dist}(\mathbf v,Q).
$$

Zero distance gives (a). Failure of (c) forces strictly positive distance. This completes Theorem 9. To decide whether the slope vanishes, solve the real linear equations $-i[H,\rho_j]=L\rho_j$ with a single Hermitian unknown $H$.

**An explicit slope.** For the bare signal of Section 3 take $n=(e_x+e_z)/\sqrt2$. Use as a basis the actual states with Bloch vectors $\pm n/3,e_y/3,e_z/3$. In the $x,z$ plane the generator is

$$
A=\frac{\pi}{2}\begin{pmatrix}0&3\\-1/3&0\end{pmatrix}.
$$

Its symmetric part has top eigenvector $n$ with eigenvalue $2\pi/3$. The half trace distance of the first two states increases at rate $2\pi/9$. Any common positive extension therefore has worst single-input error slope at least $\pi/9$. Fit with the genuine rotation generated by the skew part. Since the symmetric part has norm $2\pi/3$, this gives the matching upper bound $\pi/9$. The distance for this basis is exactly $\pi/9$.

<a id="sec-12a"></a>

## 12　Recovering dynamics from discrimination

We complete the passage from the bound in Section 9.7 to a common Hamiltonian. Assume Background A, U and availability of product histories and finite mixtures for any finite number of independent copies. A comparison $F$ ranges over all pairs of such mixture tables on $g$ copies. Joint projective readouts are allowed.

**Theorem 10.** Suppose that for every $h>0$ and every $F$,

$$
w_F(h)\le d_F(0) .
$$

Then one common Hamiltonian implements all actual single-system translations. Conversely, such a Hamiltonian implies the bound. Even $K_gd_F(0)$ on the right suffices if $K_g\ge1$ and $\ln K_g=o(g)$.

**Removing the factor.** Suppose some measurement on a $g$-copy pair gives $w>d_F(0)$. Form the parity mixture of $k$ copies of the pair. By Section 9.7 its attainable score is $w^k$ and its initial distance is $d_F(0)^k$. Zero initial distance already contradicts the relaxed bound. Otherwise $\ln K_{kg}\ge k\ln(w/d_F(0))$, contradicting subexponential growth.

Fix $h$ and write $d_0=d_F(0)$ and $d_h=d_F(h)$. For the optimal binary discrimination projection at the delayed end, $\sum_j p_j|z_j|=d_h$. Cauchy–Schwarz gives

$$
d_h^2\le w_F(h)\le d_0,\qquad
1-d_0\le 2(1-d_h).
$$

The second inequality controls the sum of the two errors. To remove the factor of two we vary the priors, repeat the experiment and use finite-dimensional recurrence. The converse follows from unitary invariance of the distance and $w_F(h)\le d_h$.

<a id="sec-12b"></a>

### 12.1　Changing priors with independent flags

For two whole states $A,B$ define

$$
e_\lambda(A,B)=\min_{0\le E\le I}
\operatorname{Tr}\bigl(A(I-E)+\lambda BE\bigr),\qquad \lambda>0 .
$$

The positive spectral projection of $A-\lambda B$ is optimal. Use $e_\lambda(0),e_\lambda(h)$ for the initial and delayed values. Since $e_1=1-d$, Section 12 gives the equal-weight bound. We now show

$$
e_\lambda(0)\le2e_\lambda(h).
$$

A singleton actual domain already gives conservation. Otherwise choose distinct actual single-system states $P,Q$. Injectivity of $T_h$ on $V$ makes $P_h,Q_h$ distinct. For $0<\lambda\le1$ append $l$ independent flags to the original $g$ systems and compare

$$
A\otimes P^{\otimes l},\qquad
\lambda B\otimes P^{\otimes l}+(1-\lambda)B\otimes Q^{\otimes l}.
$$

The initial equal-weight error sum is at least $e_\lambda(0)$. Drop the nonnegative term involving $Q$. Taking the partial expectation in the common flag state $P^{\otimes l}$ produces a valid effect on the original group.

At the delayed end, use a binary readout with different probabilities in $P_h,Q_h$ on each flag. Decide by the empirical frequency. The error tends to zero as $l$ increases. On a verdict of $Q$ choose the second table. On a verdict of $P$ use the original optimal weighted projection. The error sum is at most $e_\lambda(h)+o(1)$. Apply the equal-weight bound to the enlarged pair and pass to the limit. For $\lambda>1$ exchange the labels and restore the overall factor.

<a id="sec-12c"></a>

### 12.2　Spectral overlap and optimal error

Let $A=\sum_a aP_a$ and $B=\sum_b bQ_b$. For $0<s<1$ put

$$
Q_s(A,B)=\operatorname{Tr}A^sB^{1-s}
=\sum_{a,b>0}a^s b^{1-s}\operatorname{Tr}P_a Q_b .
$$

Each term is nonnegative. For a fixed positive pair $a,b$ take $\lambda=a/b$. Then

$$
\frac12 a^s b^{1-s}\operatorname{Tr}P_aQ_b
\le\lambda^{s-1}e_\lambda(A,B)\le Q_s(A,B) .
$$

**Lower bound.** Use the optimizing projection $E$ from Section 12.1. In eigenbases $i,j$ of the two states the complete error, including null directions, is a sum of terms

$$
a_i|\langle i|(I-E)|j\rangle|^2
+\lambda b_j|\langle i|E|j\rangle|^2 .
$$

Keep just the terms with $a_i=a,b_j=b$. The coefficients now coincide. The two amplitudes sum to $\langle i|j\rangle$, so their squared moduli sum to at least half the squared modulus of the sum. Summing gives the lower bound.

**Upper bound [8].** This holds for any $\lambda>0$. Put $Y=\lambda B$ and $Z=Y+(A-Y)_+$, so $Z\ge A,Y$. The power $s$ preserves positive order since $x^s$ is a positive multiple of the integral of $x/(x+t)$ against $t^{s-1}dt$, and inversion reverses positive definite order. Thus

$$
\operatorname{Tr} A^s(A^{1-s}-Y^{1-s})
\le\operatorname{Tr} Z^s(Z^{1-s}-Y^{1-s})
\le\operatorname{Tr}(Z-Y).
$$

First increase the first term inside the parentheses, then increase the left factor. The last step uses $Z^s\ge Y^s$. Now use $e_\lambda=\operatorname{Tr}A-\operatorname{Tr}(Z-Y)$.

<a id="sec-12d"></a>

### 12.3　Taking roots and using recurrence

Fix a pair of mixture tables on $g$ systems. Repeat independently $n$ times under each label. Write $D_*$ for the original group dimension. A tensor eigenvalue depends only on the counts of the factors. Thus there are at most $L_n=(n+1)^{2D_*}$ distinct positive spectral pairs.

The overlap $Q_s$ is multiplicative. If its initial value is nonzero, choose the largest contribution after repetition. Use Section 12.2 to select $\lambda_n$. At this same weight apply the lower bound initially and the upper bound after the delay. Section 12.1 yields

$$
\frac{Q_s(A_0,B_0)^n}{2L_n}
\le\lambda_n^{s-1}e_{\lambda_n}^{(n)}(0)
\le2Q_s(A_h,B_h)^n .
$$

Take $n$th roots and let $n\to\infty$. We obtain $Q_s(A_0,B_0)\le Q_s(A_h,B_h)$. A zero initial value gives the inequality directly. Each comparison uses finitely many systems.

The recurrence argument of Section 11.1 only uses boundedness of the actual domain and translation of complete histories. It applies to the present $T_h$. The same sequence of powers gives recurrence for each fixed tensor power with $g$ factors. The inequality holds from any starting time. Hence $Q_s$ is nondecreasing along integer steps and has a subsequence returning to the original value. By continuity,

$$
Q_s(A_h,B_h)=Q_s(A_0,B_0).
$$

This holds for every $s\in(0,1)$, every positive delay and every fixed group. Continuity extends it to the closure of the mixture tables. Recurrence alone would be insufficient. The example in Section 3 is periodic.

<a id="sec-12e"></a>

### 12.4　From fixed spectral ratios to isospectrality

Let $\mu$ be the volume centroid of $\overline K$ in its affine hull, using the point itself for a singleton. Each $T_t$ acts there by an affine bijection with constant volume factor and fixes the centroid. For any nonzero vector in $S$, its expectation is nonnegative in every state and positive in some actual state. By convexity and continuity it is positive on a set of positive relative volume. Hence $\mu>0$.

Take $R=\mu^{\otimes g}$, an invariant reference approximable by actual tables. For a mixture table $A_t$ on this group, let $a_i(t),r_j$ be the eigenvalues of $A_t,R$ with eigenvectors $i(t),j$. Section 12.3 gives

$$
Q_s(A_t,R)=\sum_{i:a_i(t)>0,j}
r_j|\langle i(t)|j\rangle|^2\left(\frac{a_i(t)}{r_j}\right)^s
= Q_s(A_0,R).
$$

The powers of finitely many distinct positive bases are linearly independent as functions of $s$ on an open interval. Differentiate at an interior point. Column scaling yields a Vandermonde matrix of the logarithms of these bases. The distinct ratios with positive mass and their combined weights are therefore independent of time.

Every positive eigenvalue has an eigenvector overlapping at least one reference direction. At all times the spectrum therefore lies in a fixed finite set consisting of zero and the ratios multiplied by the $r_j$. Ordered eigenvalues are continuous in time, so each is constant.

Every group is strictly isospectral, including multiplicities and zeros outside the common support. This argument has not differentiated any moving eigenvector.

<a id="sec-12f"></a>

### 12.5　Resolving product order with copies

Simultaneous unitary equivalence is a classical matrix invariant problem [21]. We recover the required traces directly from correlated sampling. Choose $m$ actual single-system inputs $A_1,\ldots,A_m$ and put $A_j(t)=T_t A_j$. On one copy the trace of a power of a mixture gives a sum over orderings. Instead let $g$ copies share each label. For arbitrary $x_j>0$ the expression

$$
\operatorname{Tr}\left(\sum_{j=1}^m x_j A_j(t)^{\otimes g}\right)^m
$$

is constant in time, since the matrix inside becomes a mixture table upon division by $\sum_jx_j$. Comparing the coefficient of $x_1\cdots x_m$ gives a time-independent power sum.

$$
\sum_{\pi\in\mathfrak S_m}
\left(\operatorname{Tr} A_{\pi(1)}(t)\cdots A_{\pi(m)}(t)\right)^g .
$$

Every $g\ge1$ is available. Power sums determine the elementary symmetric polynomials of these finitely many complex numbers and hence their multiset. Equivalently, interpolate over the union of the values at two times. Each individual ordered trace is continuous, so each is constant.

Let $\mathcal A$ be the complex matrix algebra generated by $K$ and the identity. Replace factors $A_j$ in each word by $A_j(t)$, preserve the identity and extend complex linearly. If a combination of words $W$ is zero, expand $\operatorname{Tr}W^\dagger W$. Every ordered trace is preserved. The transformed combination is therefore zero as well. This defines a group of adjoint-preserving algebra automorphisms.

It is differentiable on a finite word basis and preserves the trace inner product. Restrict its generator to the Hermitian part of $\mathcal A$ and apply the derivation argument of Section 7.1 to obtain one $H$. This proves Theorem 10 and supplies all positive extensions in Theorem 9.

<a id="sec-12g"></a>

### 12.6　Global measurability and local readouts

**Corollary 4.** Fix a delay $h$. In independent batch $j$, select the first table with probability $p$ and the second with probability $1-p$. Assume summable initial half trace distances between the pairs. Let $\Omega_p(h)$ denote the delayed consistent family of marginals and $d_\infty$ the supremum of the half trace distances over all finite regions. Borel measurability of every such map $p\mapsto\Omega_p(h)$ in $d_\infty$ implies $w_F(h)\le d_F(0)$.

**Proof.** Given $w>d$, construct a new pair in each batch as in Section 9.7. Set $\eta=\epsilon 2^{-j}$ for $j\ge1$. Initial distances sum to at most $\epsilon$. Each batch has a delayed binary decision with error sum at most $\epsilon 2^{-j}$.

Under parameter $p$ the decisions are independent. The frequency of first-table verdicts over the first $n$ batches has mean within $\epsilon/n$ of $p$ and variance at most $1/(4n)$. For any $p\ne q$, thresholding at the midpoint has vanishing error. Thus

$$
d_\infty(\Omega_p(h),\Omega_q(h))=1 .
$$

Choose a non-Borel subset of $[0,1]$. The union of open balls of radius $1/3$ centered at its image has precisely that subset as preimage, a contradiction.

Each fixed finite-region probability can be polynomial in $p$. Even exact local finite-volume realizations need not give global measurability. Conversely, with the Hamiltonian of Theorem 10, telescoping products gives $d_\infty\le |p-q|\sum_j d_j(0)$, hence continuity. These claims quantify over all batch families.

<a id="sec-12h"></a>

### 12.7　A single flag and distant joint readout

Use the working tables $A,B$ of Section 3.2. Place a fair sign $F=\pm1$ in a stationary orthogonal program register at site zero of a half-line. In the blocks $[2^j,2^{j+1}-1]$, $j\ge0$, sample label strings independently conditional on $F$, uniformly over strings of sign product $F$.

For a block of length $k=2^j$ the two conditional tables initially have distance $3^{-k}$. Omitting even one system leaves identical conditional tables of independent fair labels. The distance between the two conditional marginals on a finite region excluding the flag is bounded by the sum of $3^{-k}$ over the blocks it contains in full.

**Initially.** Let nonempty finite sets $U,V$ have separation $r\ge2$. No complete block can meet both sets while lying entirely in their union. Hence the regions are independent given $F$. At least one region lies entirely at positions at least $r$. Its distance between the two flag conditions is bounded by $\sum_{k\ge r}3^{-k}$. Averaging the conditional products and subtracting the product of the marginals yields

$$
\tfrac12\|\rho_{UV}-\rho_U\otimes\rho_V\|_1
\le\sum_{k\ge r}3^{-k} .
$$

Increase the constant at distance one. The exponential bound is independent of region size. We used whole units as sites. For physical sites as in Section 3.3, complete the units touching the two regions and take partial traces. Separation decreases by at most two, changing only the constant.

**One tick later.** The product of the $J_1$ signs in any complete block gives $F$. No signal travels from the flag. A correlation selected at preparation becomes fully readable. Replacing the program at site zero alone without resampling distant blocks leaves their marginals unchanged.

This separates the operational predictions of remote noninterference and asymptotic statistical independence.

<a id="sec-12i"></a>

### 12.8　An exact lower bound on retries

Use two levels of parity sampling with the working tables. Each inner group has $g$ systems. Conditional on its group label, sample uniformly from the corresponding parity class. At the outer level, conditional on the final label, sample $N$ group labels uniformly among strings whose sign product is that label.

The $gN$ individual labels are then uniform within the prescribed overall product class. Each group uses exactly the same delayed binary readout, the product of its $g$ signs from $J_1$. Multiplying the $N$ results gives zero final error. By Section 9.6 the initial distance is exactly

$$
d_{g,N}=3^{-gN}.
$$

Allow $m_N$ independent redraws of the entire sample followed by a binary output. Write $a_N>0$ for the difference of the two output-one probabilities. Even allowing arbitrary mathematical joint effects initially,

$$
a_N\le m_N d_{g,N},\qquad
\frac1N\ln(m_N/a_N)\ge g\ln 3 .
$$

The bound is attained. Take just one sample and multiply all signs from $J_0$, giving $a_N=3^{-gN}$. This optimizes the cost-to-advantage ratio. It does not require the advantage to remain constant in $N$.

These samplings admit neither a subexponential ratio guarantee at fixed $g$ nor a finite exponential rate bound uniform over fixed group sizes. Unlike Section 9.6, the $N$ groups are independent conditional on their individual labels. Requiring identical independent groups conditional on the final label would exclude this outer sampling. The distinction matters for the retry cost.

<a id="sec-13a"></a>

## 13　Local jumps and complete histories

This section adds a common physical hypothesis. Assume that the forward law on all density matrices of the apparatus is a finite-dimensional time-homogeneous completely positive trace-preserving semigroup, with generator [9,10]

$$
\mathcal G(\rho)=-i[H_0,\rho]
+\sum_\ell\left(J_\ell\rho J_\ell^\dagger
-\tfrac12\{J_\ell^\dagger J_\ell,\rho\}\right).
$$

Here $\{A,B\}=AB+BA$. Each $J_\ell$ is a jump operator. It is supported in $F$ if it acts there tensored with the identity outside. Interactions, internal clocks, programs and ancillary registers count at their actual locations.

**Corollary 5.** For this equation every complete history is strictly isospectral and a common Hamiltonian $H$ realizes all complete histories. If actual slices span all Hermitian matrices of the apparatus, every $J_\ell$ is scalar.

**Proof.** The forward semigroup itself supplies condition (b) of Theorem 9. Thus $\mathcal G$ coincides with $-i[H,\cdot]$ on $V$. For full $V$, every pure state $P_\psi$ satisfies

$$
0=-\operatorname{Tr}P_\psi\mathcal G(P_\psi)
=\sum_\ell\|(I-P_\psi)J_\ell\psi\|^2.
$$

Every vector is an eigenvector of every jump. A basis and pairwise sums of its vectors suffice to show scalarity.

In general the conclusion about $\mathcal G$ holds on the actual span. Section 3 does not treat a nonpositive map as a quantum channel. Adopting the forward semigroup of this section as a model of isolation excludes the earlier example by positivity. See also [11,12] on complete histories and degrees of freedom retained at long times.

<a id="sec-13b"></a>

### 13.1　Which jumps do pure marginals exclude?

**Proposition 4.** Fix a possible jump region $F$ of dimension $d_F$. Suppose the $d_F$ pure directions of an orthonormal basis and one additional pure direction with every coefficient nonzero in that basis can each occur as the $F$ marginal of a complete history. Every jump supported in $F$ is scalar. The whole-system equation of Section 13 is still assumed.

**Proof.** For a specified direction $\psi$ put $P=P_\psi\otimes I$ and $Q=I-P$. At the specified instant $\operatorname{Tr}P\rho=1$, so $\rho=P\rho P$. Two-sided differentiability gives $\operatorname{Tr}Q\dot\rho=0$. Both the Hamiltonian and anticommutator terms vanish in this pairing. Thus

$$
0=\sum_\ell\operatorname{Tr}QJ_\ell\rho J_\ell^\dagger
=\sum_\ell\|QJ_\ell\sqrt\rho\|_2^2 .
$$

For $J_\ell=B_\ell\otimes I$ supported in $F$, the term is exactly $\|(I_F-P_\psi)B_\ell\psi\|^2$. Other jumps, including those crossing the boundary, also contribute nonnegatively. Hence $B_\ell$ is diagonal in the given basis. The extra direction forces equal diagonal entries.

For $k$ qubits use all $Z$ words and the all-plus $X$ word. Only $2^k+1$ directions are needed. Each may have a different exterior state. Global purity is unnecessary. Limits of complete slices suffice for the same fixed equation.

To exclude every nonscalar jump the tested regions must cover every actual jump support. Testing only the data registers leaves possible dissipation in clocks and controllers unchecked. The proposition does not infer these pure marginals from independent program choice.

<a id="sec-13c"></a>

### 13.2　The joint commutant of two complete states

**Theorem 11.** Under the equation of Section 13, suppose two actual whole states $\rho_1,\rho_2$ satisfy

$$
\{X:[X,\rho_1]=[X,\rho_2]=0\}=\mathbb C I ,
$$

Every jump is scalar. More generally it suffices that the joint commutant of all actual states be scalar. The original semigroup need not be unital.

**Proof.** Take a finite set of actual states with scalar commutant. Starting with the whole family, select states successively that strictly reduce the commutant until it is scalar. Form a positive weighted average $R$. Its kernel projection would commute with each state, so $R>0$.

Use the common $H$ of Corollary 5 and set $\mathcal B=\mathcal G+i[H,\cdot]$. It is a generator of the same kind. Its jumps are unchanged, its Hamiltonian becomes $H_0-H$, and all actual states are stationary for it.

Consider the fixed observable space $\mathcal A=\ker\mathcal B^*$ on complex matrices. For $X\in\mathcal A$ direct expansion gives

$$
\mathcal B^*(X^\dagger X)
=\sum_\ell[J_\ell,X]^\dagger[J_\ell,X] .
$$

The cross terms cancel since $\mathcal B^*X=\mathcal B^*X^\dagger=0$. The left side has zero expectation in $R$, so all terms vanish. Replacing $X$ by $X^\dagger$ shows that $X$ commutes with each $J_\ell,J_\ell^\dagger$. Substituting back gives commutation with $H_0-H$. The converse is immediate. Thus $\mathcal A$ is the common commutant of these matrices, a unital algebra closed under adjoints.

Stationary states need not be fixed observables. We next relate the two spaces using the faithful reference.

<a id="sec-13d"></a>

### 13.3　From fixed observables to stationary states

Average $e^{t\mathcal B^*}$ over $[0,T]$. Positive unital maps are uniformly bounded. The average is the identity on $\ker\mathcal B^*$ and tends to zero on $\operatorname{ran}\mathcal B^*$ by an endpoint difference divided by $T$. The limit is a positive unital projection $E$ onto $\mathcal A$. Its dual fixes all actual states. By the preceding commutation relations, for $X,Z\in\mathcal A$ and arbitrary $Y$,

$$
E(XYZ)=X E(Y) Z .
$$

For a central projection $P$ of $\mathcal A$, $E([P,Y])=[P,E(Y)]=0$. All actual states satisfy $\operatorname{Tr}\rho[P,Y]=0$, hence $[P,\rho]=0$. The center is scalar.

Consequently in some basis $\mathcal A=M_m\otimes I_n$. To see this, decompose the identity into orthogonal minimal projections of the algebra. Each diagonal corner is scalar by minimality and spectral decomposition. A nonzero corner between two projections yields a partial isometry after normalization. The sum over each connected component is central. Trivial center forces equal rank throughout. Choosing connections through one reference projection gives matrix units with common multiplicity $n$.

The displayed identity and commutation of $I_m\otimes Y$ with $\mathcal A$ now give

$$
E(X\otimes Y)=X\otimes I_n\,\operatorname{Tr}(\eta Y)
$$

for a fixed state $\eta$. Thus each actual state has form $R_\rho\otimes\eta$. For $n>1$ a proper projection diagonal in an eigenbasis of $\eta$, tensored with the first identity, would lie in the joint commutant. Hence $n=1$, $\mathcal A$ is the full matrix algebra, and all jumps commuting with it are scalar.

<a id="sec-13e"></a>

### 13.4　A sharp error bound for two write bases

Add the unitality condition $\mathcal G(I)=0$. On a region of dimension $d_F=n\ge2$ take two mutually unbiased bases $Z,X$, so any cross-basis squared overlap is $1/n$. For each target word $\psi$ choose a complete slice with regional marginal $\sigma_\psi$. Define the mean whole-word error

$$
e=\frac1{2n}\sum_{\psi\in Z\cup X}
\bigl(1-\langle\psi|\sigma_\psi|\psi\rangle\bigr).
$$

**Theorem 12.** A nonscalar jump supported in $F$ implies

$$
e\ \ge\ \frac{\min\{1,\,2-2/\sqrt n\}}{2n}.
$$

The bound is attained when the only constraint on outputs is membership in complete histories. It remains a lower bound with a common earlier preparation, a fixed controller and matched exterior marginals. Attainability under those additional constraints is left open here.

**Proof.** Expanding the equation of Section 13 gives

$$
\frac d{dt}\operatorname{Tr}\rho^2
=-\sum_\ell\|[J_\ell,\rho]\|_2^2
+\operatorname{Tr}\rho^2\mathcal G(I).
$$

The left side vanishes by Corollary 5 and the last term vanishes by unitality. Thus every actual state commutes with the jumps and their adjoints. Take a nonscalar Hermitian real or imaginary part of a nonscalar regional jump. Select a proper spectral projection $P$, passing to its complement if needed, with $1\le r=\operatorname{Tr}P\le n/2$. All corresponding marginals commute with $P$.

Write $p_\psi=\langle\psi|P|\psi\rangle$. The compressions of the target projection to $P$ and its complement have norms $p_\psi,1-p_\psi$. The success probability cannot exceed their maximum. Each error is therefore at least their minimum.

<a id="sec-13f"></a>

### 13.5　Why a single hidden direction suffices

Mutual unbiasedness makes the two traceless diagonal subspaces orthogonal under the trace inner product. Projecting $P-rI/n$ onto them yields

$$
\sum_{\psi\in Z\cup X}(p_\psi-r/n)^2
\le r-r^2/n .
$$

Each basis separately has $\sum p_\psi=r$. Hence

$$
2ne\ge\sum_\psi p_\psi(1-p_\psi)\ge r(1-r/n).
$$

For $r\ge2$ the right side is at least one.

If $r=1$, write $P=P_u$. Each basis has at most one $p_\psi>1/2$. With none in either basis the error sum is at least two. With one in just one basis, the other already contributes at least one. With one in each, denote the selected vectors by $z,x$. Now $\sum_\psi\min(p_\psi,1-p_\psi)$ is $4-2(p_z+p_x)$, and

$$
p_z+p_x\le\|P_z+P_x\|_\infty=1+1/\sqrt n.
$$

Combining the cases proves Theorem 12.

**Attainment.** Use zero Hamiltonian and the single jump $P_u$. Every commuting state is stationary. For each target normalize the longer projection into $P_u$ or its complement. This achieves each minimum error. For $n\ge4$ take $u$ from the $Z$ basis, giving total error one. For $n=2,3$ take a top eigenvector of $P_z+P_x$. Both selected probabilities exceed $1/2$ and the error sum is $2-2/\sqrt n$.

For $k$ bits the mean count of wrong bits dominates the whole-word error. With unitality, a bound of $10^{-5}$ on this count alone thus excludes nonscalar jumps in tested regions of up to fifteen bits. This does not establish sharpness for the bit-count version.

<a id="sec-13g"></a>

### 13.6　Local calibration without unitality

Drop unitality but retain the forward law of Section 13. Set $C=\mathcal G(I)=\sum_\ell[J_\ell,J_\ell^\dagger]$. Every complete slice $\rho$ satisfies

$$
q(\rho)=\operatorname{Tr}\rho C
\ge\sum_\ell\|[J_\ell,\sqrt\rho]\|_2^2\ge0 .
$$

**Proof.** In an eigenbasis of $\rho$ write its probabilities as $r_i$ and put $w_{ij}=\sum_\ell |(J_\ell)_{ij}|^2$. The common commutator of Corollary 5 has zero diagonal in this basis. The diagonal entries of the whole-system equation give

$$
0=\sum_j(w_{ij}r_j-w_{ji}r_i),\qquad
q(\rho)=\sum_{i,j}(r_i-r_j)w_{ij}.
$$

If $r_i=0<r_j$, then $w_{ij}=0$. Multiply the rows of positive probability by $\ln r_i$, sum, and exchange the indices of the second term. This gives

$$
\sum_{i,j:r_ir_j>0}r_j w_{ij}\ln(r_i/r_j)=0 .
$$

Subtract this zero term from $q$. For $x,y>0$,

$$
x-y-y\ln(x/y)\ge(\sqrt x-\sqrt y)^2 ,
$$

The difference equals $2y(u-1-\ln u)$ with $u=\sqrt{x/y}$. For $r_j=0$ the original contribution is exactly $r_iw_{ij}$. Summing over matrix entries proves the inequality.

In particular, $q(\rho)=0$ is equivalent to commutation of all jumps with $\rho$. The forward implication follows from the bound and $\rho=(\sqrt\rho)^2$. The reverse follows by cyclicity. This argument allows kernels and repeated eigenvalues. It requires no inverse of $\rho$ or ordering assumption on the individual jumps.

<a id="sec-13h"></a>

### 13.7　Common bias and a computable commutator bound

**Theorem 13.** Fix complete states $\rho_a$ and one strictly positive probability vector $p_a$. Write $\rho_{aF}$ for the marginals on regions of dimension $d_F\ge2$. Compute for every allowed jump region

$$
\delta_F=\left\|\sum_a p_a\rho_{aF}-I_F/d_F\right\|_1 ,
$$

$$
\kappa_F=\min_{\operatorname{Tr}B=0,\ \|B\|_2=1}
\sum_a p_a\|[B,\rho_{aF}]\|_2^2 .
$$

Use all complex matrices. The value $\kappa_F$ is the smallest eigenvalue of a weighted sum of squared commutator maps on the traceless space. If $\kappa_F>4\delta_F$ for every allowed region, all jumps are scalar. The threshold is independent of exterior dimension.

**Proof.** Choose a tested support $F$ for $J_\ell$ and write it as $(B_\ell+c_\ell I_F)\otimes I$ with $B_\ell$ traceless. Trace norm contraction of partial trace and the product norm bound give

$$
\|[B_\ell,\rho_{aF}]\|_2
\le\|[J_\ell,\rho_a]\|_1
\le2\|[J_\ell,\sqrt{\rho_a}]\|_2 .
$$

The first step works for non-Hermitian inputs by operator norm duality. For the last step expand the commutator of the product and use $\|\sqrt{\rho_a}\|_2=1$. Average with the same weights and apply Section 13.6 to obtain

$$
\frac14\sum_\ell\kappa_{F_\ell}\|B_\ell\|_2^2
\le\sum_a p_a q(\rho_a)
\le\sum_\ell\delta_{F_\ell}\|B_\ell\|_2^2 .
$$

The upper bound uses tracelessness of $[B_\ell,B_\ell^\dagger]$ and its expression as a difference of two positive matrices between zero and $\|B_\ell\|_\infty^2I$. The strict gap forces every $B_\ell=0$.

<a id="sec-13i"></a>

### 13.8　Joint calibration by weak writes

Theorem 13 admits a direct test with weakly biased targets. On each region choose two mutually unbiased bases in dimension $n$. For the same sample of whole states and the same weights, assign targets $P_\psi$ uniformly over the $2n$ projections in each region. Assignments across regions may be correlated and samples may repeat. For $0<b\le1$ put

$$
R_\psi=(1-b)I/n+bP_\psi,\qquad
t^2=\sum_a p_a\|\rho_{aF}-R_{\psi(a)}\|_1^2.
$$

**Corollary 6.** If every allowed jump region satisfies $t\le b^2/(8n)$, all jumps are scalar. Both $b$ and $n$ may depend on the region.

**Proof.** The targets average to $I/n$, so $\delta_F\le t$. For traceless $B$ with $\|B\|_2=1$,

$$
\sum_{\psi\in Z\cup X}\|[B,P_\psi]\|_2^2
=4-2\sum_\psi|\langle\psi|B|\psi\rangle|^2\ge2 .
$$

This uses orthogonality of the two traceless diagonal spaces in Section 13.5. For Hermitian error $E$, evaluating entries in its eigenbasis bounds $\|[B,E]\|_2$ by its spectral width, hence by $\|E\|_1$. The triangle inequality for the weighted quadratic norm gives

$$
\sqrt{\kappa_F}\ge b/\sqrt n-t\ge7b/(8\sqrt n).
$$

Thus $\kappa_F>4\delta_F$. For $b=1$, half trace distance to a pure state is at most the square root of the error probability. Mean whole-word error at most $1/(256n^2)$ therefore suffices.

For overlapping regions the hypothesis can be demanding. Compatibility of the assignments with the same actual whole states requires verification. Different weights chosen independently for each region would not provide the common quantity $\sum_a p_a q(\rho_a)$ in Section 13.7.

<a id="sec-14a"></a>

## 14　Identifying a local law from six pure directions

We now drop the completely positive semigroup hypothesis. The apparatus consists of finitely many qubits with a fixed complex-linear Hermiticity-preserving trace-annihilating equation $\dot R=G(R)$. Write $G=\sum_ZG_Z$, each term extended by the identity map outside $Z$. Include every participating degree of freedom.

**Theorem 14.** For each inclusion-maximal support $F$ choose a pure direction from $\pm X,\pm Y,\pm Z$ independently at each site. If every regional product occurs as the $F$ marginal of a two-sided local positive solution, there is a Hermitian matrix $H$ decomposed over the original supports such that

$$
G(R)=-i[H,R]
$$

for all matrices. Two-sided here requires only a short interval on each side of the comparison time. Exterior backgrounds may differ between trials. The support information is useful for the propagation estimates in Section 15.

**Proof.** Write $[v]$ for a pure state and $Q=I-[v]$. At $R_F(0)=[v]$ positivity requires $R(0)=[v]\otimes\beta$. The probability for every $z\perp v$ has a minimum there. Polarization gives

$$
Q\dot R_F(0)Q=0 .
$$

Use the unique expansion in left and right multiplications by Pauli strings $P_a$, with $P_0=I$ and support $S_a$,

$$
G(R)=\sum_{a,b}c_{ab}P_a R P_b^\dagger,\qquad
c_{ab}=\overline{c_{ba}} .
$$

Left and right multiplication by matrix units can send any input entry to any output entry. Passing to the Pauli basis preserves this basis property. Every nonzero coefficient has $S_a\cup S_b$ contained in an original support.

<a id="sec-14b"></a>

### 14.1　Elimination in descending support order

First consider any one-site complex-linear map $M$. For the six inputs $v$ take $z\perp v$ and arbitrary $w$. If all $\langle z|M([v])|w\rangle$ vanish, then $M([v])=[v]M([v])$. Using the sum of opposite projections gives $M([v])=[v]M(I)$. The six projections span the matrices, so the common kernel consists precisely of right multiplications. These readouts therefore span the coefficient functionals with nonzero left label. The opposite side works likewise.

For $a,b\ne0$ with $F=S_a\cup S_b$ of size at least two, proceed in descending support order. Select distinct sites $i\in S_a,j\in S_b$. Require left orthogonality at $i$ and right orthogonality at $j$. At each remaining site choose a side with nonzero target label and require orthogonality there. The other vector at each site is free.

Take products of the vectors over the region. Both global sides are orthogonal to $v$. The compression in Section 14 gives zero. The regional factor for any pair $a',b'$ is

$$
\prod_{k\in F}\langle z_k|P_{a'_k}|v_k\rangle
\overline{\langle w_k|P_{b'_k}|v_k\rangle}.
$$

A surviving pair has both strings nontrivial inside the region and joint support covering $F$. A nonzero exterior label would put it among the previously eliminated coefficients. The remaining exterior factor is always $\operatorname{Tr}\beta=1$. Thus all readouts concern the same coefficient table. Sitewise linear combinations isolate $c_{ab}=0$.

Nonmaximal inputs can be completed inside larger supports. Only single-site terms can still have both labels nonzero.

<a id="sec-14c"></a>

### 14.2　The remaining one-site symmetric parts

Collect terms with an identity on at least one side into $KR+RK^\dagger$ and call the remaining one-site terms $L_i$. With $A_i=L_i^*(I)$, trace annihilation gives $K+K^\dagger=-\sum_i A_i$. Set

$$
D_i(R)=L_i(R)-\tfrac12\{A_i,R\},\qquad
H_0=i(K-K^\dagger)/2 .
$$

Then $G=-i[H_0,\cdot]+\sum_iD_i$ with each $D_i$ trace annihilating. At a pure input $[v_i]$ on one site, all other one-site terms vanish under partial trace. The Hamiltonian gives a local commutator depending on the background. Its diagonal entry in the orthogonal direction vanishes.

Write the Bloch velocity of $D_i$ as $r\mapsto c_i+N_i r$. For $r=\pm e_j$, compression to the kernel gives

$$
r^\mathsf{T}(c_i+N_i r)=0 .
$$

Adding and subtracting the opposite-axis equations yields $c_i=0$ and zero diagonal for $N_i$. Absorb the skew part into a one-site Hamiltonian. This gives

$$
G=\mathcal H+\mathcal S,\qquad
\mathcal H=-i[H,\cdot],\qquad \mathcal S=\sum_i S_i .
$$

Each $S_i$ annihilates trace and identity and is self-adjoint in the Hilbert–Schmidt inner product. Its Bloch matrix $M_i$ is real symmetric with zero diagonal. In the eigenbasis of any of the six axial inputs, $S_i([v_i])$ has only off-diagonal entries. Every term in $H$ is still supported inside an original support.

Three extra pure marginal directions $(e_j+e_l)/\sqrt2$ at each site would immediately force $M_i=0$ by the quadratic form. Second-order positivity removes those extra requirements.

<a id="sec-14d"></a>

### 14.3　Second-order positivity and multiple flips

For a product trial on a region first change basis on the entire apparatus, setting $Z(t)=e^{-t\mathcal H}R(t)$. This is unitary conjugation. The constant-coefficient equation makes the curve analytic. Differentiation gives

$$
Z''(0)=(\mathcal S^2+[\mathcal S,\mathcal H])R(0).
$$

Let $E$ be the exterior and $R(0)=[v]\otimes\beta$. Write $\mathcal S_F,\mathcal S_E$ for the sums over interior and exterior sites. Put $H_B=\operatorname{Tr}_E(H(I\otimes B))$ and $\mathcal H_B=-i[H_B,\cdot]$. Outermost exterior terms vanish under partial trace. Expanding yields

$$
Z_F''(0)=\mathcal S_F^2([v])
+[\mathcal S_F,\mathcal H_\beta]([v])
-\mathcal H_{\mathcal S_E(\beta)}([v]).
$$

The last term vanishes under compression to $Q=I-[v]$. The probability of any $z\perp v$ has a minimum at zero, hence $QZ_F''(0)Q\ge0$.

Let $u_A$ be the product vector obtained by replacing $v$ by orthogonal directions at sites in $A\subseteq F$, with $u_i=u_{\{i\}}$. For $|A|\ge2$ the second-order diagonal entry at $u_A$ vanishes. Indeed $S_i^2$ acts at one site, while $S_i S_j$ at distinct sites yields two off-diagonal factors. In a commutator term the Hamiltonian acts on one side, leaving at most a single flip on the other.

A vanishing diagonal entry of a positive matrix forces its entire row to vanish. Therefore

$$
\langle u_A|Z_F''(0)|u_i\rangle=0
\qquad(i\in A,\ |A|\ge2).
$$

Changing basis on the whole system first removed the $\mathcal H^2$ term that could otherwise populate these diagonal entries.

<a id="sec-14e"></a>

### 14.4　A mixed entry excludes hidden couplings

Fix $i\in A$ with $|A|\ge2$. Write $d_i=\langle v_i^\perp|S_i([v_i])|v_i\rangle$ and $h_A=\langle u_A|H_\beta|v\rangle$. In this trial,

$$
0=\langle u_A|Z_F''(0)|u_i\rangle
=2\mathrm i\,\overline{d_i}\, h_A .
$$

**Calculation.** The square term produces at most two flips in total across both sides and cannot connect these directions. Label $v_i,v_i^\perp$ by $0,1$. Self-adjointness and annihilation of the identity give

$$
\langle1|S_i(|1\rangle\langle0|)|1\rangle
=\operatorname{Tr}S_i([1])|1\rangle\langle0|
=-\overline{d_i}.
$$

In $\mathcal S_F\mathcal H_\beta([v])$ the Hamiltonian must act on the left first. Only $S_i$ can flip the right side as required. If the left site $i$ did not flip, the bottom diagonal entry of $S_i([0])$ vanishes. The remaining contribution is $\mathrm i\,\overline{d_i}h_A$. In $-\mathcal H_\beta\mathcal S_F([v])$ only left multiplication by $\mathrm i H_\beta$ on $\overline{d_i}|v\rangle\langle u_i|$ contributes, giving the same value.

If $M_i\ne0$, symmetry and zero diagonal require at least two nonzero columns. Both signs of these two axes have $d_i\ne0$. Suppose $H$ has a multisite coupling involving $i$. Among nonzero Pauli strings choose an inclusion-maximal multisite support $F$ containing $i$. Take $A=F$. A string missing even one site gives zero in $h_F$, and no string strictly contains $F$. Thus $h_F$ tests exactly the coefficients with support $F$, independently of the exterior background.

<a id="sec-14f"></a>

### 14.5　Volume equality settles the one-site term

Use the four available rays at site $i$ and all six at the other sites. Every such choice gives $h_F=0$. In dimension two a traceless matrix $B$ with $\langle v^\perp|B|v\rangle=0$ on three distinct rays must vanish. All three would be eigenrays, whereas a nonscalar two-by-two matrix has at most two eigenrays.

These one-site functionals therefore span the dual of the traceless space. Their tensor products separate all Pauli coefficients of exact support $F$. Vanishing contradicts the choice of $F$. Hence $M_i\ne0$ rules out every multisite Hamiltonian coupling at that site.

The Bloch vector of this site on any actual trajectory then obeys one closed equation

$$
\dot r=Nr,\qquad N=\Omega_i+M_i ,
$$

where $\Omega_i$ is skew symmetric. Since $\operatorname{Tr}N=0$, we have $\det e^{tN}=1$. Intersect the three time windows of the positive axial inputs. In that interval the columns of $e^{tN}$ are Bloch vectors of length at most one. The determinant bound gives

$$
1=|\det e^{tN}|\le\prod_{j=1}^3\|e^{tN}e_j\|\le1 .
$$

Thus all three columns are mutually orthogonal unit vectors. Differentiating $(e^{tN})^\mathsf{T}e^{tN}=I$ at zero yields $2M_i=N^\mathsf{T}+N=0$, a contradiction. This proves Theorem 14.

Volume equality followed from the previously determined trace of $N$. Each prescribed product must occur simultaneously within its tested region. Section 4.2 shows that arbitrary proper-subregion preparations and independent weak products on the full region can still fall short of the pure-state condition.

<a id="sec-14g"></a>

### 14.6　A test with two real maximally entangled pairs

**Theorem 15.** Fix $D\ge2$. Let $A$ rotate the first coordinate plane by $2\pi/5$, fixing the other axes. Set $Ce_j=e_{j+1}$ for $j<D$ and $Ce_D=-e_1$. On two isomorphic stations prepare, separately for $R=A,C$,

$$
\Phi_R=D^{-1/2}\sum_j Re_j\otimes e_j,\qquad S_R=[\Phi_R].
$$

Suppose each has a two-sided differentiable positive history. Let the original system use a Hermiticity-preserving trace-annihilating complex-linear equation $G$. Assume that at the comparison instant the joint derivative agrees with $(G\otimes\operatorname{id}+\operatorname{id}\otimes G)S_R$ after compression to $I-S_R$. Then $G$ is a Hamiltonian commutator. The test requires no independence proof for the two stations on other inputs.

**Proof.** Vectorize by rows, $|M\rangle=\sum M_{ak}e_a\otimes e_k$. Put $E_{kl}=|e_k\rangle\langle e_l|$ and use the Choi matrix $W$ of $G$ [13],

$$
W_{ak,bl}=G(E_{kl})_{ab},\quad
P=I-|I\rangle\langle I|/D,\quad B=PWP .
$$

Hermiticity preservation makes $W$ Hermitian. Set $J|M\rangle=|M^\mathsf{T}\rangle$ and $D_R|M\rangle=|RMR^\dagger\rangle$. These commute for real orthogonal $R$.

At $S_I$ the station contributions multiplied by $D$ are $W,JWJ$. At $S_R$ change basis by $R^\dagger\otimes I$. The first station's left and right multipliers $U,V$ become $R^\dagger U R,R^\dagger V R$ while the second station is unchanged. Vanishing of the kernel compression gives

$$
D_R^\dagger B D_R=-JBJ,\qquad R=A,C.
$$

<a id="sec-14h"></a>

### 14.7　Why the two pairs eliminate every direction

Applying the equation for $A$ twice shows that $B$ commutes with $D_{A^2}$. Since $A=(A^2)^3$, substitution into the two equations gives

$$
JBJ=-B,\qquad [B,D_A]=[B,D_C]=0 .
$$

Let $A(t)$ rotate the same plane by $t$. Each entry of $[B,D_{A(t)}]$ has only frequencies $0,\pm1,\pm2$. Multiplying by $e^{2it}$ gives a polynomial of degree at most four in $e^{it}$. Its five distinct fifth roots of unity force it to vanish identically. Conjugating by powers of $C$ gives adjacent coordinate rotations, which generate $SO(D)$ by column elimination.

On the traceless space $JBJ=-B$ interchanges the symmetric and antisymmetric sectors. For $D\ge3$ take a real traceless diagonal matrix. It is fixed by every even number of coordinate sign flips. Its image under $B$ is also fixed and antisymmetric. For $i\ne j$, flipping $i$ and a third coordinate reverses entry $i,j$, so that entry vanishes. Real orthogonal diagonalization and complex linearity give zero on all traceless symmetric matrices. Hermiticity kills the reverse block. For $D=2$, $D_C=-J$ on traceless matrices, giving $B=0$ directly.

Finally $PWP=0$ and $W=W^\dagger$ give

$$
W=|K\rangle\langle I|+|I\rangle\langle K|
$$

for some $K$, by splitting the diagonal entry along $|I\rangle$ equally. Thus $G(R)=KR+RK^\dagger$. Trace annihilation implies $K+K^\dagger=0$. Take $H=iK$.

Both pairs must cover the selected whole system. Preparing a pair and matching the station derivatives are separate tests.

<a id="sec-15a"></a>

## 15　Finite volumes and infinite systems

For a consistent state family $\omega$ on a countable lattice define from the marginals on finite regions $F$

$$
I_F(\omega)=\log_2D_F-S_{\rm vN}(\omega_F),\qquad
I_\infty(\omega)=\sup_{F\ {\rm finite}}I_F(\omega).
$$

One may apply the group decomposition in each region before taking the supremum of the sum. Subadditivity makes $I_F$ monotone under inclusion. The absolute quantity $I_\infty$ can be infinite. Separately, along specified growing regions consider the limit or upper and lower limits of $I_F/|F|$.

**One active cell.** Use disjoint complete cells as in Section 3.3. Put the full-rank orbit of Section 3.4 on one edge and the maximally mixed state on every other cell, independently. The background is stationary. Any finite region is contained in a union of complete cells, and some finite region contains the selected cell. Hence

$$
I_\infty(t)=I_{\rm cell}(t),\qquad
I_\infty(1)-I_\infty(0)=h_2(3/8)-h_2(1/8).
$$

Both endpoints are finite and the density stays zero.

**Identical cells.** Put an identical active cell on every edge and take their product. An interval of $n$ sites contains $n-1$ complete cells and two boundary pieces of uniformly bounded contribution. Thus

$$
\lim_{n\to\infty}\frac{I_{[1,n]}(t)}n=I_{\rm cell}(t).
$$

The density now has the same gain. In both examples propagation between complete cells is exactly zero. One finite ring reproduces any specified fixed interior at all times. A remote-response bound alone does not control the spectral drift inside a cell.

<a id="sec-15b"></a>

### 15.1　Conditions for the infinite-volume limit

**Theorem 16.** Fix a delay. In increasing finite volumes assume pairs of initial and final states converge jointly on every fixed region to the marginals of $\omega_0,\omega_h$. Let each pair be connected by a finite unitary, with Heisenberg action $\alpha_n$ that may vary with volume. For every finite $F$ and radius $r$ let $B=F^{(r)}$ be a fixed finite neighborhood. Write $\mathbb E_B$ for partial expectation in the normalized trace outside $B$.

Assume for both signs

$$
\limsup_{n\to\infty}
\sup_{0\le X\le I,\ X\in\mathcal A_F}
\|\alpha_n^{\pm1}(X)-\mathbb E_B\alpha_n^{\pm1}(X)\|_\infty
\le\epsilon(F,r),
$$

where $\mathcal A_F$ is the full local matrix algebra. Extend the partial expectation by the identity outside. If $\epsilon(F,r)\to0$ for each fixed $F$, then

$$
I_\infty(\omega_h)=I_\infty(\omega_0).
$$

If each site's log dimension is at most $C$ and the growing regions have radii $r_F$ with $b_F=|B\setminus F|=o(|F|)$ and $\epsilon_F=\epsilon(F,r_F)\to0$, both upper and lower information densities are preserved.

The theorem transfers a single pair of times. It needs no prior group on the infinite algebra and no convergence of the finite Hamiltonians themselves. Propagation in both directions must hold for the chosen implementations. A dense matrix $H$ from Section 7 or 11 may lack such locality, which needs separate verification. Section 14 preserves supports, but uniform bounds on interaction strengths are still needed.

<a id="sec-15c"></a>

### 15.2　Comparing entropy in one finite neighborhood

**Proof.** Fix $F,r$ and work first in a sufficiently large finite volume with the observable map

$$
\Phi_n(X)=\mathbb E_B\alpha_n(X),\qquad X\in\mathcal A_F .
$$

It is positive, unital and preserves normalized trace from $F$ to $B$. Write $\rho$ for the finite initial marginal on $B$. Define a state $\sigma$ on $F$ by ordinary trace duality, $\operatorname{Tr}\sigma X=\operatorname{Tr}\rho\Phi_n(X)$.

Take eigenbases $i,j$ for $\rho,\sigma$. The matrix $p_{ij}=\langle i|\Phi_n([j])|i\rangle$ is nonnegative with unit row sums. It takes the spectrum of $\rho$ as a row vector to that of $\sigma$. Each column sums to $D_B/D_F$, so uniform distributions also correspond. The classical log-sum inequality gives

$$
I_F(\sigma)\le I_B(\rho).
$$

By the effect bound in Section 15.1, the upper limit of the half trace distance from $\sigma$ to the true finite output on $F$ is at most $\epsilon(F,r)$. At distance at most $\epsilon\le1/2$, the entropy difference is at most $h_2(\epsilon)+\epsilon\log_2D_F$ [14]. One can measure both in an eigenbasis of the lower-entropy state. The other state's diagonal entropy cannot decrease. Then use an optimal classical coupling.

Take the volume limit, first increasing the tolerance slightly and then decreasing it if necessary. For $\epsilon=\epsilon(F,r)<1/2$,

$$
I_F(\omega_h)\le I_B(\omega_0)+h_2(\epsilon)+\epsilon\log_2D_F .
$$

Let $r$ tend to infinity. The right side has upper limit at most $I_\infty(\omega_0)$. Take the supremum over $F$ and repeat backwards to obtain equality, including infinite values, without subtracting infinities.

<a id="sec-15d"></a>

### 15.3　Growing regions and Lieb–Robinson bounds

Adding $b_F$ sites gives, by subadditivity and the entropy triangle inequality [18],

$$
0\le I_B(\omega)-I_F(\omega)\le2Cb_F .
$$

Apply Section 15.2 in both directions. For all sufficiently large regions,

$$
|I_F(\omega_h)-I_F(\omega_0)|
\le2Cb_F+h_2(\epsilon_F)+C|F|\epsilon_F .
$$

After division by $|F|$ the right side vanishes. Thus the upper and lower limits of the density are separately preserved. This completes Theorem 16.

For boxes on a finite-dimensional cubic lattice, suppose both directions obey a fixed-delay quasi-local estimate [15,16]

$$
\epsilon(F,r)\le C_h |F|e^{-\mu r},\qquad \mu>0 ,
$$

Then $r=\lceil2\ln|F|/\mu\rceil$ suffices. Given a uniform commutator estimate for unitaries outside the neighborhood, Haar averaging those unitaries bounds the deviation from partial expectation. A single-site estimate first requires a sum over exterior sites with control of lattice growth.

**A different transfer condition.** Suppose every fixed $F$ admits finite conserving trajectories approximating the target output on $F$, with initial absolute information at most $I_\infty(\omega_0)+o(1)$. Monotonicity and entropy continuity in fixed dimension give forward nonincrease directly. Another sequence meeting the reversed condition gives equality of absolute quantities. This route controls all the additional initial information without requiring a propagation estimate.

Both arguments specify what finite-volume approximation must provide. Local consistency alone gives neither finite conservation nor control of information in the added exterior.

<a id="sec-16a"></a>

## 16　Backward depth and internal writes

Return to the finite-dimensional quantum semigroup $\Phi_t=e^{t\mathcal G}$ of Section 13. In units of one tick write $K_m=\Phi_m(\mathcal D)$. Here take all two-sided positive solutions. Then $K_\infty=\bigcap_{m\ge1}K_m$ is precisely the set of complete slices. The matrix exponential is invertible as a linear operator. The earlier preimages are unique at each depth and consistent with one another. Forward positivity fills in noninteger times.

**Sufficient past histories.** Suppose the maximally mixed state $\xi$ and the two weakly biased states

$$
(I+\epsilon_x X_x)/D,\qquad (I+\eta_x Z_x)/D
$$

belong to $K_\infty$ for every physical qubit $x$, with nonzero biases of magnitude at most one. Then every jump is scalar. Corollary 5 makes the trajectory through $\xi$ isospectral and thus stationary. Hence $\mathcal G(I)=0$. The purity identity of Section 13.4 forces all jumps to commute with the listed states and therefore with all $X_x,Z_x$. These generate the whole matrix algebra.

**Failure of depth.** For one bit set $\mathcal G(R)=\gamma(ZRZ-R)$ with $\gamma>0$. Off-diagonal entries acquire the factor $e^{-2\gamma m}$ after $m$ ticks. Thus

$$
R\in K_m\ \Longrightarrow\ |R_{01}|\le e^{-2\gamma m}/2 .
$$

All two-sided positive solutions are diagonal. The maximally mixed and diagonally biased states have arbitrary depth, while every nonzero $X$ bias fails. Independent program menus on a separate factor of the cell can retain working records, leaving this bit untested. Complete histories still conserve the sum.

<a id="sec-16b"></a>

### 16.1　A graph of phase-compatible coherences

On a qubit region $F$ fix a product basis. Let $\mathcal U_F$ act independently at each site by $\operatorname{diag}(1,i^j)$ for $j=0,1,2,3$, and trivially outside. Set

$$
A_m=\bigcap_{U\in\mathcal U_F} U^\dagger K_m U,\qquad
A_\infty=\bigcap_{m\ge1} A_m .
$$

Membership is tested on the complete matrix, including records. For distinct basis strings $s,t$ let $b_{st}(m)$ be the maximum of $\operatorname{Re}(R_F)_{st}$ over $R\in A_m$, with zero for the empty set. Define

$$
\beta_F(m,0)=\max_{\mathsf T}\min_{\{s,t\}\in\mathsf T} b_{st}(m) ,
$$

where $\mathsf T$ runs over spanning trees on the strings. Each edge can have a separate witness. Draw an edge if some state in $A_\infty$ has a nonzero corresponding marginal entry.

**Theorem 17.** For a connected graph, $\inf_m\beta_F(m,0)>0$. Otherwise $\beta_F(m,0)\le Cr^m$ for constants $C<\infty$ and $0<r<1$. In the connected case the marginals from $A_\infty$ have scalar joint commutant.

**Connected case.** Choose a spanning tree and a witness for each edge. A quarter-turn phase choice at a differing site makes the real part strictly positive. The rotated state remains in $A_\infty$. A positive bound from finitely many edges works for every depth.

For a disconnected graph, nested compact sets alone give only vanishing edge weights across a cut. The exponential estimate below uses the finite-dimensional semigroup spectrum. It assumes no prior rate of information loss.

<a id="sec-16c"></a>

### 16.2　Exponential control from the recurrent space

Write $\Phi=\Phi_1$. Its powers are uniformly bounded, so there are no nontrivial Jordan blocks on the unit circle. For the finitely many unit-modulus phases, choose powers tending simultaneously to one. Take a convergent subsequence of the phase vectors and divide terms with diverging gaps. Thus

$$
E=\lim_j\Phi^{n_j},\qquad E^2=E,\qquad
\|(I-E)\Phi^m\|\le C r^m .
$$

Choose $r<1$ larger than all remaining eigenvalue moduli to absorb the polynomial Jordan factors. The map $E$ is positive and trace preserving. Nested closedness gives $E(\mathcal D)\subseteq K_\infty$. Conversely, arbitrary depth and the bound give $ER=R$ on $K_\infty$.

Put $E_U=\operatorname{Ad}_{U^\dagger}E\operatorname{Ad}_U$ and let $W$ be their common fixed space on Hermitian matrices. On $A_m$, each $\|(I-E_U)R\|_2$ is bounded by $C'r^m$. The map $R\mapsto((I-E_U)R)_U$ has a positive minimum norm on the unit sphere of $W^\perp$, giving

$$
\operatorname{dist}_2(R,W)\le C''r^m .
$$

If $W^\perp$ is zero the distance vanishes.

For $B\in W$ write $B=B_+-B_-$. Each $E_U$ fixes $B$ and preserves positivity and the traces of the two parts. The trace norm of the difference equals the sum of the traces. The images are therefore orthogonal and fixed individually by uniqueness of the decomposition. Their nonzero normalizations belong to $A_\infty$. For a disconnected graph choose a separating cut. Every entry across it vanishes on $W$. The distance bound controls each such entry on $A_m$. Every spanning tree crosses the cut, proving the exponential estimate.

<a id="sec-16d"></a>

### 16.3　Phase components and the joint commutant

Suppose the graph is connected. Let $\mathcal B$ be the joint commutant of all $F$ marginals from $A_\infty$. It is invariant under conjugation by $\mathcal U_F$. A diagonal matrix $\operatorname{diag}(c_s)$ in $\mathcal B$ has $c_s=c_t$ on each edge. It must be scalar.

For $B\in\mathcal B$ classify its entries by directed differences $\Delta=s-t\in\{-1,0,1\}^{|F|}$. The components are separated by finite phase averaging. With $U_j$ the diagonal phase determined by exponent vector $j$,

$$
B_\Delta=4^{-|F|}\sum_j i^{-j\cdot\Delta} U_j B U_j^\dagger
\ \in\mathcal B .
$$

Distinct directed differences remain distinct modulo four. At fixed difference there is at most one entry per row and column. Thus $B_\Delta B_\Delta^\dagger$ is diagonal and belongs to $\mathcal B$. For $\Delta\ne0$ at least one row bit is fixed. Some rows are missing, so this scalar diagonal matrix vanishes. Only the scalar diagonal component survives. This proves Theorem 17.

**Consequences.** For unital semigroups, connected graphs on every allowed support force all local jumps to be scalar since they commute with the marginals. Without unitality, a connected whole-system graph suffices by Theorem 11. With local graphs alone, finitely many witnesses suffice for $\kappa_F>0$ in each region. The common bias bound of Section 13.7 still needs checking.

A single dephased bit can cut every edge between its two sectors while the other bits retain exact coherent control. An individual coherence or a phase-dependent instruction need not cover a spanning tree.

<a id="sec-16e"></a>

### 16.4　Joint writing events and local gains

Fix one working preparation, one time and internal programs. The input $\zeta$ may be entangled across sites. Suppose execution is separate and each designated transverse readout pulls back to a positive contraction $0\le B_y\le I$ on its input. The joint bias and the probability of joint effectiveness are

$$
T_F=\operatorname{Tr}\zeta\bigotimes_{y\in F}B_y,\qquad
q_F=\operatorname{Tr}\zeta\bigotimes_{y\in F}E_y ,
$$

where $E_y$ projects onto the support of $B_y$. For nonzero gains let $b_y$ be the smallest positive eigenvalue. Tensor order gives

$$
q_F\prod_y b_y\le T_F\le q_F .
$$

Strict positivity is equivalent. If any gain vanishes both quantities vanish. Signed gains would require an additional cancellation test.

**Example.** For $k\ge2$ enable bits, sample uniformly over the $k$ words with exactly one bit off. Take $B_y=E_y$ to check whether the local bit is on. Each probability is $1-1/k$ but joint success is zero. Phase programs can be independently selectable while active periods exclude one another. This example isolates a limitation of marginal data.

**Two sufficient guarantees.** First, full rank of $\zeta$ and nonzero gains imply $q_F\ge\lambda_{\min}(\zeta)\prod_y\operatorname{rank}E_y>0$. Second, keep $\zeta$ fixed. Suppose each site has finitely many independently combinable internal settings with average gains $\bar B_y\ge c_y I>0$ under some local distributions. Averaging over the product distribution gives $\mathbb E T_F\ge\prod_y c_y$. Some combination therefore has strictly positive joint bias without requiring separability of $\zeta$.

<a id="sec-16f"></a>

### 16.5　Mutual information and all background directions

Take one bit $x$ and a background $R$. Keep the same diagonal blocks in two outputs. In the current basis take transverse axes $P_\pm=\cos h\,X\pm\sin h\,Y$ for two phases and write

$$
r_\pm=[0]\otimes D_0+[1]\otimes D_1+P_\pm\otimes C_x,
\qquad C_x=C_x^\dagger .
$$

Let $\rho_R=D_0+D_1$ and $b=2\operatorname{Tr} C_x>0$. For either sign and any unit vector $v$, the observable $P_\pm\otimes[v]$ has expectation $2\langle v|C_x|v\rangle$ in the joint state and $b\langle v|\rho_R|v\rangle$ in the product of marginals.

Write $I(x:R)$ for mutual information in bits, the relative entropy of the joint state to that product. The quantum Pinsker inequality [17] gives

$$
2C_x\ge
\bigl(b\lambda_{\min}(\rho_R)-\sqrt{2\ln(2)\,I(x:R)}\bigr) I_R .
$$

Strict positivity on the right for one output of the same preparation suffices for $C_x\ge\mu_x I_R>0$. If $\rho_R$ has a kernel, positivity restricts $r_\pm$ to the tensor product with the background support. Response on the kernel vanishes, precluding a strictly positive bound over the whole background.

Even full background rank and $b>0$ alone do not suffice. In dimension two take $D_0=D_1=I/4$ and $C_x=[0]/4$. Both outputs are states and $b=1/2$, yet response in the other background direction vanishes.

Mutual information controls deviation from a specified product. The smallest background eigenvalue and the local bias must be assessed in the same preparation. Low mutual information at another time does not serve this purpose.

<a id="sec-16g"></a>

### 16.6　Variation directions and repeatable instructions

Stay with a unital quantum semigroup. For a region $F$ of dimension $n$, a nonscalar regional jump forces every complete marginal to commute with some proper projection $P$ by Section 13.4. Write $r$ for its rank. The real span of differences of these marginals has dimension at most

$$
r^2+(n-r)^2-1\le(n-1)^2 .
$$

Exceeding this dimension excludes the jump. For differences within single trajectories one more dimension can be removed. Complete states commute with the jumps and their adjoints. Unitality cancels the dissipative part. Since $[P\otimes I,\rho_t]=0$, we have $\operatorname{Tr}(P\otimes I)[H_0,\rho_t]=0$. Both block traces are constant. In particular $n^2-3$ directions suffice for any $n\ge2$.

**One instruction.** Suppose a Hermitian whole-system readout $A_0$ has a Heisenberg orbit $A_u=e^{u\mathcal G^*}A_0$ preserving $\operatorname{Tr}A_u^2$ on an interval starting at zero. Matching the endpoint square traces suffices by monotonicity. Apply the purity calculation of Section 13.4 to the dual generator,

$$
0=-\frac d{du}\operatorname{Tr} A_u^2
=\sum_\ell\|[J_\ell^\dagger,A_u]\|_2^2 .
$$

Consequently $\dot A_u=i[H_0,A_u]$. A scalar joint commutant of the whole orbit forces scalar jumps. The square trace test concerns a whole-system observable. Equal transmission probabilities on a few backgrounds leave this equality unverified.

These linear tests specify which supports and inaccessible directions have been examined. Reading a degree of freedom once or realizing each local direction separately need not supply enough joint variation.

<a id="sec-16h"></a>

### 16.7　Testing the sender and the actual Hamiltonian

In Section 16.6 irreducibility of the observable orbit can be tested with just two matrices. Assume the interval of square-trace preservation has positive length. Let $\mathcal A$ be the complex algebra generated by $I$ and the orbit on this interval. It is closed under adjoints since the observables are Hermitian. Differentiability, one-sided at the endpoints, gives $[H_0,A_u]\in\mathcal A$. The product rule implies

$$
[H_0,\mathcal A]\subseteq\mathcal A .
$$

Decompose $H_0=H_\parallel+H_\perp$ by the Hilbert–Schmidt inner product, with the first term in $\mathcal A$ and the second orthogonal to it. For any $X\in\mathcal A$ we have $[H_\perp,X]\in\mathcal A$, but for each $Y\in\mathcal A$,

$$
\operatorname{Tr}Y^\dagger[H_\perp,X]
=\operatorname{Tr}[X,Y^\dagger]H_\perp=0 .
$$

Thus $H_\perp$ commutes with the whole algebra, in particular with $A_0,H_\parallel$ and therefore with $H_0$. If $A_0,H_0$ have only scalar joint commutant, $H_\perp$ is scalar and $H_0\in\mathcal A$. The entire readout orbit then has scalar commutant. Section 16.6 excludes every nonscalar jump.

**Missing one condition.** A device may transmit an instruction exactly on a data factor with dephasing as in Section 16 on another factor. A $Z$ on the second factor may commute with both the Hamiltonian and the sender. An irreducible pair of matrices might instead lose square trace immediately. Checking the two properties on different instructions does not establish the claim.

<a id="sec-17a"></a>

## 17　Recovering the spectrum from entropy alone

We have used isospectrality to prove conservation. Equal entropy is only a scalar constraint on arbitrary states. Along one complete trajectory of an autonomous linear equation, constant entropy is enough to fix every eigenvalue.

**Theorem 18.** Let $\rho(t)$ be a finite-dimensional density matrix for every real $t$, solving a fixed real-linear constant-coefficient equation $\dot\rho=L\rho$. The following are equivalent.

**(a)** $I_{\rm tot}(\rho(t))$ is constant for all real times.

**(b)** The eigenvalue multiset of $\rho(t)$ is constant.

**(c)** Every spectral block at every time satisfies $\operatorname{Tr}P_\lambda\dot\rho(t)=0$.

Theorem 1 gives the equivalence of (b) and (c). By Lemma 1, (b) implies (a). We prove (a) implies (b). Background A and U imply this equation by Section 1.3. The theorem itself needs only one trajectory solving such an equation.

**First step.** Complexify $L$ and use Jordan decomposition. Boundedness in both time directions removes all exponential terms with nonzero real part and all nonconstant polynomial factors. This follows separately on each generalized eigenspace. Thus finitely many real frequencies suffice,

$$
\rho(t)=\sum_{j=1}^m B_j e^{i\nu_jt}.
$$

Choose a rational basis of their span and divide the basis frequencies by a common denominator. This gives rationally independent $\omega_1,\ldots,\omega_l$ with all $\nu_j$ integral combinations. The case $l=0$ is immediate. Otherwise there is a matrix Laurent polynomial $R$ with

$$
\rho(t)=R(e^{i\omega_1 t},\ldots,e^{i\omega_l t}).
$$

The finite frequency structure will convert a single entropy value into algebraic constraints.

<a id="sec-17b"></a>

### 17.1　Reduction to a circle

The phase trajectory is dense on the $l$-torus. Each nonconstant integer character has zero time average because its frequency is a nonzero integer combination. Uniform density of trigonometric polynomials gives the torus average for every continuous function. Missing an open set would contradict this for a nonnegative, nonzero function supported there.

By continuity $R$ is a density matrix of constant entropy on the whole torus. Fix all but one variable, calling the remaining complex variable $z$. It suffices to prove that the characteristic polynomial

$$
p(z,w)=\det(wI-R(z))
$$

is independent of $z$ on $|z|=1$. Repeat for every coordinate.

**Second step.** The coefficients are Laurent polynomials in $z$. Remove the identically zero roots as a factor $w^k$. Use square-free factorization of the remaining monic polynomial over $\mathbb C(z)$, retaining multiplicities. Delete finitely many points from the Riemann sphere, including zero, infinity, poles of the factor coefficients, collisions of distinct roots and zeros of the remaining roots.

On the connected complement the distinct roots are locally holomorphic and continue along every path. Pick a remaining point on the unit circle and a small neighborhood. List the roots with multiplicity as $\lambda_1(z),\ldots,\lambda_r(z)$. They are positive on the arc. Choose logarithms real on this arc. Constant entropy and the holomorphic identity theorem [19] give the germ identity

$$
\sum_{i=1}^{r}\lambda_i(z)\log\lambda_i(z)=c
$$

Here we use natural logarithms and $c$ is constant. Identically zero roots do not enter this sum.

<a id="sec-17c"></a>

### 17.2　Linear identities from logarithmic continuation

**Third step.** Continue around based loops that return every distinct root to its original label. The logarithm increments are $2\pi i n_j$ for integers $n_j$. The right side of the preceding identity is constant. Subtracting the original identity after continuation gives

$$
\sum_j n_j\lambda_j(z)=0 .
$$

Let $W\subseteq\mathbb R^r$ be the real span of all these integer vectors. Each root vector $\lambda(z)$ on the arc lies in $W^\perp$. For any $k\in\mathbb Z^r\cap W^\perp$ we claim that the following function is locally constant,

$$
f(z)=\prod_j\lambda_j(z)^{k_j}.
$$

Root continuations yield only finitely many permutations, so $f$ has finitely many branches. Near a deleted point use a coordinate $u$ vanishing there. A circuit of the punctured disk permutes finitely many roots. Substitute $u=v^q$ with $q$ a multiple of the permutation order. All roots become single-valued holomorphic functions on the punctured $v$ disk.

Since the polynomial is monic and its coefficients have at most poles, its roots grow at most as $|v|^{-M}$ for some finite $M$. The modulus of a root is bounded by one plus the largest remaining coefficient modulus. Each root therefore extends meromorphically across zero, as does $f$.

Follow any path from the base point to this branch, circle $v=0$ once and return along the reversed path. Every root returns. The winding number of $f$ is $k\cdot n=0$. The path segments cancel, so the local order at $v=0$ is zero. Its extension is finite and nonzero.

<a id="sec-17d"></a>

### 17.3　Strict monotonicity fixes every eigenvalue

Over the remaining domain form the monic polynomial $\prod_j(w-f_j(z))$ over the finitely many analytic branches of $f$, counting reachable root orderings if needed. Closed loops only permute the branches. The coefficients are single-valued and holomorphic. The preceding argument bounds every branch near every deleted point. Hence the coefficients extend holomorphically to the entire Riemann sphere and are constant. This puts $f$ in a fixed finite set of values, forcing local constancy.

**Fourth step.** The space $W$ is spanned by finitely many integer vectors. Rational elimination and clearing denominators give a real basis of $W^\perp$ consisting of integer vectors. Denote the positive root vectors at any two points on the small arc by $x,y$. Constancy of $f$ for each such basis vector $k$ implies

$$
k\cdot(\ln x-\ln y)=0 .
$$

Consequently $\ln x-\ln y$ lies in $W$ while $x-y$ lies in $W^\perp$. Hence

$$
0=\sum_j(x_j-y_j)(\ln x_j-\ln y_j).
$$

The logarithm is strictly increasing on the positive axis. Each term is nonnegative with equality only for $x_j=y_j$. Every root is constant on the arc. The Laurent coefficients of the original characteristic polynomial are therefore constant everywhere. This includes the deleted collisions, zero crossings and fixed zero multiplicities. Theorem 18 follows.

Only constancy of the sum on one complete trajectory entered this argument. It creates no missing conditional preparations and supplies no automatic common unitary for different trajectories. The next example shows that the latter limitation is genuine.

<a id="sec-17e"></a>

### 17.4　An isospectral plane in dimension four

**Example 7.** Isospectral Hermitian pencils are related to circular higher rank numerical ranges [20]. In dimension four take the real matrix $A$ and Hermitian pencil $X(t)$,

$$
A=\begin{pmatrix}
0&1&2&0\\0&0&1&-1\\0&0&0&2\\0&0&0&0
\end{pmatrix},
\qquad X(t)=e^{it}A+e^{-it}A^\dagger.
$$

Direct multiplication gives traces $0,22,0,178$ for the first four powers of $X(t)$. For example the cubic term has $\operatorname{Tr}A^2A^\dagger=2-2=0$. At order four $\operatorname{Tr}A^3A^\dagger=0$, four adjacent arrangements give $14$ each and two alternating arrangements give $61$ each. Thus

$$
\det(wI-X(t))=w^4-11w^2+16 .
$$

On the trace-one plane $R(z)=I/4+z A+\bar z A^\dagger$, prescribe $T_tR(z)=R(e^{it}z)$ and take all its positive semidefinite matrices. By the characteristic polynomial this entire disk consists of complete isospectral histories closed under convex mixing. Its radius is $1/(4\sqrt{(11+\sqrt{57})/2})$. For a full-space equation use this rotation and fix the identity on the real span, and multiply the trace-orthogonal complement by $e^t$. A bounded complete trajectory has zero complementary component, so its states are exactly of the stipulated form.

No single $H$ realizes these translations. Otherwise complexification gives $[H,A]=-A$, so $H$ preserves all $\ker A^k$. These are the spans of the first $k$ standard basis vectors. Hermiticity forces $H$ to be diagonal. The nonzero entries $A_{12},A_{23},A_{13}$ require $h_1-h_2=h_2-h_3=h_1-h_3=-1$, a contradiction.

<a id="sec-17f"></a>

### 17.5　Two correlated copies change the fifth moment

In Example 7 take $\epsilon=1/16$ and $\rho(t)=I/4+\epsilon X(t)$. Use four equiprobable labels to select opposite initial phases for two independently evolving copies,

$$
\Gamma(t)=\frac14\sum_{j=0}^3
\rho(t+j\pi/2)\otimes\rho(t-j\pi/2).
$$

Each summand is a full-rank product state. Both marginals stay at $I/4$. The phase average removes the linear and two cross terms, leaving

$$
\Gamma(t)=I_{16}/16+\epsilon^2 Y(t),\qquad
Y(t)=e^{2it}A\otimes A+e^{-2it}A^\dagger\otimes A^\dagger .
$$

Among length-five words with three copies of $A$ and two of $A^\dagger$, the ten arrangements fall into two cyclic classes of five each. The representative traces are

$$
\operatorname{Tr}A^3(A^\dagger)^2=6,\qquad
\operatorname{Tr}A^2 A^\dagger A A^\dagger=-6 .
$$

The classes cancel on a single system. For two copies, each word contributes the square of its trace. Terms with four or five identical letters vanish by $A^4=0$ and cyclicity. Including conjugate words,

$$
\operatorname{Tr}Y(t)^5=720\cos(2t).
$$

Thus $\Gamma(t)$ is not isospectral. It is a complete finite-frequency density matrix trajectory. Theorem 18 implies that its symmetry–order sum also varies. Direct computation gives approximately $0.04361965$ bits at $t=0$ and $0.04362765$ bits at $t=\pi/2$. The strict conclusion follows analytically.

Independent dynamics permits statistically correlated preparations. Testing only independent products with no shared labels would hide this distinction by additivity of entropy.

<a id="sec-17g"></a>

### 17.6　A finite number of copies suffices

**Theorem 19.** Under Background A and U let $n=d^2$ and $q=(2n-1)!$. For each $1\le g\le q$, assume constant symmetry–order sum on every trajectory of the following form, for arbitrary actual inputs $\rho_j$ and probabilities $p_j$.

$$
\Gamma_g(t)=\sum_j p_j (T_t\rho_j)^{\otimes g}.
$$

One fixed Hamiltonian then implements all actual single-system translations. The converse holds as well. Only a shared label is needed. Entangled inputs are unnecessary.

**Proof.** Each trajectory solves a constant linear equation with generator the sum of $L$ acting on the factors. Theorem 18 gives isospectrality. For word lengths $m\le2n$, the coefficient comparison of Section 12.5 needs only $(m-1)!$ power sums. Cyclic rotations give $m$ equal terms per class. Dividing by $m$ leaves $(m-1)!$ entries. Newton identities recover their multiset and continuity fixes each ordered trace.

Let $E_k$ be the complex span of the identity and words of length at most $k$. If $E_k=E_{k+1}$, right multiplication by any generator preserves the space, so growth stops. The dimension bound $n$ implies that $E_{n-1}$ is the full generated algebra.

All relations among words of length at most $n$ are preserved since squared norms of combinations require traces of length at most $2n$. Substitution is therefore well defined on $E_{n-1}$ and intertwines right multiplication by each generator. Iterating gives multiplicativity. Apply Section 12.5 to obtain the common implementation. The converse follows by unitary conjugation on each factor. No optimality of the bound is claimed.

<a id="sec-17h"></a>

### 17.7　A finite test for a known trajectory

**Corollary 7.** Given the actual span $V$ and generator $L$, a finite test using real algebraic operations decides conservation along a given complete trajectory. Put $p=\dim_{\mathbb R}V$. On $S$ define, for $1\le m\le d$,

$$
s_m(t)=\operatorname{Tr}[(T_t\rho)^m],\qquad
N_m=\binom{p+m-1}{m}.
$$

The necessary and sufficient conditions are

$$
s_m^{(k)}(0)=0,\qquad 1\le k\le N_m,\quad 1\le m\le d .
$$

Necessity follows from Theorem 18. For sufficiency, use the linear functional $\ell_m$ on the $m$th symmetric tensor power of $V$ that sends $B^{\otimes m}$ to $\operatorname{Tr}B^m$. For the operator $L_m=\sum_{a=1}^m L^{(a)}$ on this space,

$$
s_m^{(k)}(0)=\ell_m L_m^k \rho^{\otimes m}.
$$

The dimension is $N_m$. Multiplying the Cayley–Hamilton identity by positive powers shows that every positive-order derivative vanishes. Analyticity of matrix exponentials and Newton identities now imply isospectrality.

To test every actual trajectory, check that each $\ell_m L_m^k$ vanishes on the entire symmetric tensor power. For necessity, choose a basis of $V$ from actual states. If the test holds on actual states, homogeneity and convexity make the associated polynomial vanish on all strictly positive combinations of this basis. This set is open, so the polynomial vanishes identically. Polarization gives the zero functional.

Completeness is assumed in this test. It does not decide exact equality from finite-precision observations. Rational or real algebraic input permits implementation in exact arithmetic.

<a id="sec-17i"></a>

### 17.8　A polynomial bound with different inputs

**Theorem 20.** Retain Background A and U. Allow arbitrary finite mixtures of products as in Section 12. Under one label the inputs may differ across copies. If the symmetry–order sum is constant on each trajectory below, one fixed Hamiltonian implements all actual single-system translations. The converse holds.

$$
\Gamma_g(t)=\sum_j p_j\bigotimes_{a=1}^g T_t R_{ja},
\qquad 1\le g\le 2(d^2-1)^2+2,\quad R_{ja}\in K .
$$

If some full-rank fixed $\mu\in\overline K$ commutes with all of $V$, it suffices to use $g\le 2d^2-1$. The bounds concern copy number. Input choices and statistical accuracy carry separate costs.

**Proof.** By Theorem 18 all specified trajectories are isospectral. For a word of length $m$ put

$$
w_\pi(B_1,\ldots,B_m)=
\operatorname{Tr}(B_{\pi(1)}\cdots B_{\pi(m)}).
$$

As in Section 12.5, compare mixture coefficients in the trace of the $m$th power, now using different matrices on each copy. Thus

$$
\sum_{\pi\in\mathfrak S_m}
\prod_{a=1}^g w_\pi(T_t B_{1a},\ldots,T_t B_{ma})
$$

is constant in time for any $B_{ja}\in V$, by linear extension in each slot separately. Already $g=1$ makes $T_t$ an isometry of the trace inner product on $V$, by comparing quadratic traces on actual mixtures.

Choose the relative volume centroid of $\overline K$ as a faithful fixed $\mu$, as in Section 12.4. If a commuting reference is given, use it directly. Additional copies will weight the cyclic orderings of the desired word.

<a id="sec-17j"></a>

### 17.9　Detecting adjacent positions with copies

Take a real orthonormal basis $B_a$ of $V$ in the trace inner product. In one copy put the same $B_a$ in two specified slots and $\mu$ in every other slot, then sum over $a$. This takes linear combinations of the preceding identities. Since $T_tB_a$ is also an orthonormal basis and $\mu$ is fixed, the resulting factor in each permutation is time independent.

**First case.** Suppose $\mu$ fails to commute with some basis matrix. The shorter cyclic distance $k$ between the two labels ranges from $1$ to $r=\lfloor m/2\rfloor$. The factor is

$$
f(k)=\sum_a\operatorname{Tr} B_a\mu^{k-1}B_a\mu^{m-k-1}.
$$

In an eigenbasis of $\mu$, let $u_i>0$ be the eigenvalues. Extend $k$ to a real variable,

$$
f(k)=\sum_{a,i,j}|(B_a)_{ij}|^2 u_j^{k-1}u_i^{m-k-1}.
$$

Each second derivative summand acquires the factor $(\ln u_j-\ln u_i)^2$. Noncommutation makes at least one term strictly positive. Thus $f$ is strictly convex and symmetric about $m/2$, giving distinct values at the $r$ distances.

With the interpolation polynomial

$$
p(x)=\prod_{l=2}^{r}\frac{x-f(l)}{f(1)-f(l)}
$$

the expression $p(f(k))$ is the adjacency indicator. Each extra power in its expansion costs one copy. The constant costs none. Multiply such indicators for $(1,2),(2,3),\ldots,(m-2,m-1)$. The first $m-1$ labels then form a contiguous path, leaving one place for the last. Only the intended cyclic order and its reverse remain. This uses at most $(m-2)(r-1)$ extra copies.

<a id="sec-17k"></a>

### 17.10　Four positions with a commuting reference

**Second case.** Suppose $\mu$ commutes with $V$. If $V$ is also pairwise commuting, each coordinate of each actual input in a common diagonal basis is continuous and confined to its fixed spectrum. Then every state is fixed. Otherwise some two basis matrices fail to commute.

For $m\ge4$, place $B_a$ in two slots, $B_b$ in another two and $\mu$ elsewhere on one copy. Sum independently over $a,b$. Both basis indices occur in pairs, so orthogonal changes of basis leave the factor unchanged. Put $M=\mu^{m-4}$. There are only two possible values.

$$
C=\sum_{a,b}\operatorname{Tr}M B_a^2 B_b^2,\qquad
D=\sum_{a,b}\operatorname{Tr}M B_a B_b B_a B_b.
$$

Nonalternating pairs on the circle give $C$ and alternating pairs give $D$. By commutation with $M$ and cyclicity,

$$
C-D=\frac12\sum_{a,b}
\operatorname{Tr}M[B_a,B_b]^\dagger[B_a,B_b]>0 .
$$

An affine function of this factor therefore yields the exact alternation indicator.

For every $3\le j\le m-1$ require the pairs $(1,j)$ and $(2,j+1)$ to alternate. Starting at label $1$, the four labels can occur only in order $1,2,j,j+1$ or $1,j+1,j,2$. Consecutive tests share $1,2,j+1$, so their orientations must agree. Multiplying all indicators recovers the intended cycle and its reverse using at most $m-3$ extra copies.

These linear combinations establish identities. Negative coefficients have no interpretation as probabilities. The physical tests use only the positive mixtures in Theorem 20.

<a id="sec-17l"></a>

### 17.11　Recovering a complex trace from two orders

For any $A_1,\ldots,A_m\in K$ write

$$
z(t)=\operatorname{Tr}\bigl((T_t A_1)\cdots(T_t A_m)\bigr) .
$$

The reverse order gives $\overline{z(t)}$. Use first one copy for the desired factors, then two identical copies for them. In each case multiply by the appropriate indicators above, sum over permutations and divide by the cyclic multiplicity. The identities of Section 17.8 show that both quantities below are constant.

$$
z+\bar z,\qquad z^2+\bar z^2.
$$

They determine the real part and the square of the imaginary part. Continuity fixes its sign, so $z$ is constant. Lengths one and two are already fixed. At length three there are only two cyclic orders, hence the target copies alone suffice.

The algebra argument in Section 17.6 needs only $m\le2d^2$. In the first case the total number of copies is at most

$$
2+(m-2)(\lfloor m/2\rfloor-1)\le 2+2(d^2-1)^2 .
$$

In the second case $2+(m-3)=m-1$ suffices for $m\ge4$, and $d=1$ is trivial. Apply Section 17.6 to extend to the generated algebra and obtain a common Hamiltonian. The converse follows by tensor product unitaries. This proves Theorem 20.

**Finite input selection.** For each $g$ use all $g$-fold products of a real basis chosen from $K$. For the $m$th trace power use unnormalized nonnegative weights on a grid of $0,1,\ldots,m$, then normalize. The value at the origin is known. Each variable has degree at most $m$, so interpolation recovers every coefficient. The test family can thus be finite, albeit large.

<a id="sec-17z"></a>

### 17.12　Conclusions and scope

**Answer to the original question.** Under the operational definitions of Section 1.1 the four physical requirements do not ensure complete determinate branches for every spectral projection, or first-order agreement after ignoring outcomes. They are insufficient for universal conservation in isolated systems. Section 3 satisfies U, keeps the signal physical at all times and supplies the specified internal records, yet the whole-system sum changes strictly.

**Sufficient additions.** First, attaining minimum overlap on every nonuniform full-rank actual state of each fixed finite system gives the canonical conditional states by Theorem 3. Arbitrary approximation gives conservation and a common Hamiltonian by Theorems 4 and 5. Both dynamical arguments require mixture histories and unique initial derivatives.

Second, Theorem 9 applies if one common positive trace-preserving map fits an actual basis at each of a sequence of shrinking positive delays, with error of smaller order than the delay. Lowest-layer preparation need not be known. Theorem 10 gives an alternative using statistical comparisons over arbitrarily many independent copies.

Third, identifying the original generator as a Hamiltonian commutator on every mathematical input requires control of directions outside the actual histories. Theorems 11, 13, 14 and 15 give different tests. For actual complete histories in the quantum semigroup model, Corollary 5 already suffices.

Theorem 18 gives a spectral test for conservation along a single trajectory. In Example 7, conservation on one system fails under correlated sampling on two. Theorems 19 and 20 bound the copies needed for common implementation under two input rules.

> **Conditional symmetry–order law.** For the compact unitary average and maximally mixed reference, any one of the sufficient sets of assumptions in Theorems 4, 9 and 10 guarantees time invariance of the sum of symmetric and ordered structural information on all complete actual histories of a finite isolated system. Theorem 16 gives a sufficient transfer condition for infinite systems.

<a id="sec-18a"></a>

## 18　Scope of the formal proofs

Lean 4.24.0 uses a pinned revision of mathlib. Matrices are indexed by arbitrary finite types. The formal statements retain their quantifiers and premises. File names below are relative to `verification/formal/SymmetryOrderLaw/`.

**Sections 1 and 2.** In `Branches.lean`, `branch_rate_zero` uses differentiability, two-sided extrema and a right-hand comparison. `Spectral.lean` defines whole spectral blocks and real trace readouts. `Moments.lean` and `Conservation.lean` prove equality of eigenvalue multiplicities via derivatives of trace powers and finite interpolation. In `Equivalence.lean`, `drift_iff_spectrum` also proves the converse.

In `Twirl.lean`, `MomentMatch` requires the following pairing, where $B$ is the average.

$$
\operatorname{Re}\operatorname{Tr}(B^m A)
=\operatorname{Re}\operatorname{Tr}(B^m B),\qquad m\ge0 .
$$

`finite_twirl` derives it from a finite weighted unitary average invariant under the individual conjugations. `kernel_weight_zero` and `twirl_sum` handle zero spectral weight and the information identity. Section 1.2 treats compact group integration.

In `Mechanism.lean`, `law_of_internal_pairs` combines conditional histories through the relevant states with a common linear equation. It requires neither prior isospectrality nor a device able to measure arbitrary projections.

**Section 3.** The files `Ellipse.lean`, `Qubit.lean` and `Witness.lean` verify all-time positive definiteness of the real-plane signal, its frozen-projection derivative at half a tick, failure of minimum attainment and strict increase of the sum for a concrete binary unitary average. Section 18.3 describes the verification of the joint matrix equation.

<a id="sec-18b"></a>

### 18.1　From dense trials to conservation in Lean

**Sections 5 and 6.** `Minimum.lean` proves the compact convex face lemma in a real inner product space. `Refinement.lean` independently checks the finite rank budget. Sections 5.1–5.4 realize the matrix queries.

`Density.lean` and `Lowest.lean` recover the lowest face for complex matrices. `Recovery.lean` uses induction over spectral levels and actual convex mixtures to prove `all_layers`, `binary_pair` and `pairs_from_minimum`. The compact theorem `law_from_minimum` gives multiplicity and symmetry–order equalities between arbitrary times.

For a possibly nonclosed actual domain, `law_from_approximation` in `Approximation.lean` requires the following condition on a dense trial set $D_0\subseteq K$.

$$
\forall U\in D_0,\ \forall Y\in\mathcal D(S),\ \forall\epsilon>0,\quad
\exists W\in K,\quad
\operatorname{Tr}UW\le\operatorname{Tr}UY+\epsilon .
$$

Taking $Y$ to be any lowest eigenvector projection gives the infimum condition. Conversely, every comparison state has overlap at least the infimum. The program uses the displayed quantifiers with trial-dependent accuracy.

This intermediate statement lists a common linear equation, continuity in the input at every time, compactness of the closure and its density matrix property as premises. The next section derives these premises in Lean from finite dimension, mixing and U. Any real-linear extension of the generator to matrix space defines the formal flow. No positivity is stipulated outside the domain.

**Section 17.** In `Rigidity.lean`, `spectra_of_periods` verifies the implication from period orthogonality and the span condition on logarithmic increments to equality root by root. Torus density, analytic continuation and derivation of these premises are proved in the article. Sections 7–16 and Theorems 19 and 20 also lie outside the scope of this kernel replay.

<a id="sec-18c"></a>

### 18.2　The operational theorem from histories

**Inputs.** In `Mixing.lean`, `HistoryData` takes a family $\mathcal H$ of complete histories and a set $K$ of density matrices. Each curve is differentiable on the real line, stays in $K$ and every slice occurs at time zero on some curve. The family allows convex mixing. Equal whole states have equal derivatives.

**Dynamics.** `HistoryData.generator` considers the convex graph of pairs $(\gamma(0),\dot\gamma(0))$. Each point of its span is a difference of two nonnegative multiples of such pairs. If the first component vanishes, tracing gives equal multipliers, and U makes the second component zero. This gives a real-linear generator. `Histories.lean` constructs the evolution by operator exponentiation and ODE uniqueness. `StateSpace.lean` proves compactness of the closure using positivity and unit trace. The result is `law_from_histories`.

**Preparation.** Given a full-rank actual state on the common support, `law_from_full_rank` in `FullRank.lean` requires only the following test for each nonuniform full-rank $U\in K$.

$$
\forall\epsilon>0\quad\exists W\in K\quad\forall i,\quad
\operatorname{Tr}UW\le\lambda_i(U)+\epsilon .
$$

Together with moment matching for the average, this proves preservation of spectral multiplicities and the sum at all times. No evolution operator is supplied as input. For closed $K$, `actual_spectral_branches` in `ActualBranches.lean` also gives two conditional histories in the original family. Their mixture restores the entire original trajectory with an explicit derivative identity.

**Countertest.** `Plane.lean` treats the real elliptic section of the signal in Section 3. Within the same history definition, `plane_counterexample` combines completeness, positive definiteness throughout, moment matching, spectral change and strict information gain. The minimum preparation guarantee can fail independently.

<a id="sec-18x"></a>

### 18.3　Formal proof for the entire finite device

**Joint states.** `Wired.lean` takes two finite states and a unitary on their product space. Trace powers and interpolation recover all pairwise products of eigenvalues with multiplicities and give entropy additivity. `Device.lean` proves that undoing the wiring and tracing out the auxiliary recovers the logical signal. The readout identity holds for correlated inputs.

**Upper block.** `Upper.lean` identifies the entire top spectral projection of a Hermitian matrix from $A=xI+yP$, $P^2=P\ne 0$ and $y>0$. In `Joint.lean`, `joint_upper` and `joint_rate` treat the half-tick readout. The exact change in the information sum in `joint_gain` includes the auxiliary and permits different global unitary changes of basis at the two times.

**Delay and complete histories.** `Delay.lean` and `Evolution.lean` prove the single-delay bound for the full matrix action in Section 3.7. `Stability.lean` proves the error margin and endpoint attainment in Section 3.8. The family in `Complete.lean` includes all differentiable density matrix curves satisfying the joint delay equation. Mixing, time shifts and uniqueness of the derivative at equal states are checked.

In `Whole.lean`, `whole_counterexample` gives the full-rank trajectory, upper spectral projection, absence of determinate branches, failure of the first-order test and strict gain in the information sum. The auxiliary index type can be any nonempty finite type. The global wiring and auxiliary clock unitaries are parameters. Sections 3.1–3.3 specify how these parameters implement the programs and records and prove finite–infinite consistency. Those physical constructions are justified in the text.

<a id="sec-18d"></a>

### 18.4　Reproduction and numerical evidence

**Formal verification.** Run these commands in the `formal/` directory of the [public project](https://github.com/beiyu252/papers/tree/main/symmetry-order-conservation-law/verification). The first run requires access to dependencies pinned in `lake-manifest.json`.

~~~sh
lake exe cache get
lake build
lake env lean -DwarningAsError=true --run Audit.lean
~~~

`Audit.lean` replays the project in an environment containing only external dependencies. It checks named conclusions and all transitive axioms. Version 1.1 has 33 modules, 247 statements declared with `theorem`, 491 kernel declarations and 50 named conclusions. Declarations include definitions and generated auxiliaries. The only axioms found were `propext`, `Classical.choice` and `Quot.sound`. See `REPLAY.txt`.

**Computation.** In `verification/`, use Python 3.10 or later with NumPy 1.24 or later.

~~~sh
python -B -W error experiments.py
python -B -W error exact.py
~~~

The first command runs 21 checks with explicit tolerances and random seed 271228. The second tests Corollary 7 using integers and rational numbers. The one-system pencil in Example 7 passes the polynomial test on its entire parameter space. The correlated pair gives

$$
\left.\frac{d^2}{dt^2}\operatorname{Tr}\Gamma(t)^5\right|_{t=0}
=-\frac{45}{17179869184}.
$$

The derivative has order two. Five is the order of the spectral moment. This avoids numerical differentiation of the small entropy difference. For the ellipse in Section 3, using the angle $\theta$ in radians as time, the second derivative of the second moment at zero is $1/2$. The program also checks both indicators in Theorem 20 for all 46,230 cyclic orders of lengths four through nine. See `RESULTS.txt`.

<a id="sec-19a"></a>

## 19　References

**Information and matrix geometry.** References [1,2] give the information-theoretic setting of the relative entropy decomposition. References [3,4] concern Jordan structure and positive projections. Reference [5] gives the binary quantum discrimination framework in Sections 9–12. Linked titles lead to publication records.

**[1]** G. Gour, I. Marvian, R. W. Spekkens. [Measuring the quality of a quantum reference frame: The relative entropy of frameness](https://doi.org/10.1103/PhysRevA.80.012307). Physical Review A **80**, 012307 (2009).

**[2]** T. Baumgratz, M. Cramer, M. B. Plenio. [Quantifying Coherence](https://doi.org/10.1103/PhysRevLett.113.140401). Physical Review Letters **113**, 140401 (2014).

**[3]** J. Faraut, A. Korányi. [Analysis on Symmetric Cones](https://doi.org/10.1093/oso/9780198534778.001.0001). Oxford Mathematical Monographs, Clarendon Press, Oxford (1994).

**[4]** E. G. Effros, E. Størmer. [Positive projections and Jordan structure in operator algebras](https://doi.org/10.7146/math.scand.a-11830). Mathematica Scandinavica **45**, 127 (1979).

**[5]** C. W. Helstrom. *Quantum Detection and Estimation Theory*. Mathematics in Science and Engineering **123**, Academic Press, New York (1976).

<a id="sec-19b"></a>

### 19.1　Measurements, discrimination and semigroups

**Scope.** Reference [6] treats orthogonality of programs for exact measurements. Reference [7] gives background on Hermitian perturbations. Reference [8] concerns the trace inequality in Section 12.2. References [9,10] give the quantum dynamical semigroup setting assumed in Section 13. Its applicability does not follow from the four operational requirements.

**[6]** T. Heinosaari, M. Tukiainen. [Notes on deterministic programming of quantum observables and channels](https://doi.org/10.1007/s11128-015-1025-x). Quantum Information Processing **14**, 3097–3114 (2015).

**[7]** R. Bhatia. [Matrix Analysis](https://doi.org/10.1007/978-1-4612-0653-8). Graduate Texts in Mathematics **169**, Springer, New York (1997).

**[8]** K. M. R. Audenaert, J. Calsamiglia, R. Muñoz-Tapia, E. Bagan, Ll. Masanes, A. Acín, F. Verstraete. [Discriminating States: The Quantum Chernoff Bound](https://doi.org/10.1103/PhysRevLett.98.160501). Physical Review Letters **98**, 160501 (2007).

**[9]** G. Lindblad. [On the generators of quantum dynamical semigroups](https://doi.org/10.1007/BF01608499). Communications in Mathematical Physics **48**, 119–130 (1976).

**[10]** V. Gorini, A. Kossakowski, E. C. G. Sudarshan. [Completely positive dynamical semigroups of N-level systems](https://doi.org/10.1063/1.522979). Journal of Mathematical Physics **17**, 821–825 (1976).

<a id="sec-19c"></a>

### 19.2　Preserved information, entropy and propagation

**Scope.** References [11,12] address preserved information and state-space structure in quantum processes. Reference [13] gives the background for the matrix representation in Section 14.6. Reference [14] concerns local entropy continuity. Reference [15] introduced the finite propagation estimate.

**[11]** R. Blume-Kohout, H. K. Ng, D. Poulin, L. Viola. [Characterizing the Structure of Preserved Information in Quantum Processes](https://doi.org/10.1103/PhysRevLett.100.030501). Physical Review Letters **100**, 030501 (2008).

**[12]** B. Baumgartner, H. Narnhofer. [The structures of state space concerning quantum dynamical semigroups](https://doi.org/10.1142/S0129055X12500018). Reviews in Mathematical Physics **24**, 1250001 (2012).

**[13]** M.-D. Choi. [Completely positive linear maps on complex matrices](https://doi.org/10.1016/0024-3795(75)90075-0). Linear Algebra and its Applications **10**, 285–290 (1975).

**[14]** K. M. R. Audenaert. [A sharp continuity estimate for the von Neumann entropy](https://doi.org/10.1088/1751-8113/40/28/S18). Journal of Physics A, Mathematical and Theoretical **40**, 8127–8136 (2007).

**[15]** E. H. Lieb, D. W. Robinson. [The finite group velocity of quantum spin systems](https://doi.org/10.1007/BF01645779). Communications in Mathematical Physics **28**, 251–257 (1972).

<a id="sec-19d"></a>

### 19.3　Local limits and spectral invariants

**Scope.** Reference [16] treats quasi-locality. References [17,18] address relative entropy and entropy inequalities. Reference [19] gives complex analysis background for Section 17. References [20,21] concern isospectral pencils and simultaneous unitary invariants.

**[16]** B. Nachtergaele, R. Sims, A. Young. [Quasi-locality bounds for quantum lattice systems. I. Lieb–Robinson bounds, quasi-local maps, and spectral flow automorphisms](https://doi.org/10.1063/1.5095769). Journal of Mathematical Physics **60**, 061101 (2019).

**[17]** F. Hiai, M. Ohya, M. Tsukada. [Sufficiency, KMS condition and relative entropy in von Neumann algebras](https://doi.org/10.2140/pjm.1981.96.99). Pacific Journal of Mathematics **96**, 99–109 (1981).

**[18]** H. Araki, E. H. Lieb. [Entropy inequalities](https://doi.org/10.1007/BF01646092). Communications in Mathematical Physics **18**, 160–170 (1970).

**[19]** L. V. Ahlfors. *Complex Analysis*. 3rd ed., McGraw-Hill, New York (1979).

**[20]** E. Poon, H. J. Woerdeman. [Isospectrality and matrices with concentric circular higher rank numerical ranges](https://doi.org/10.1016/j.laa.2021.08.025). Linear Algebra and its Applications **631**, 174–180 (2021).

**[21]** H. Radjavi. [Simultaneous Unitary Invariants for Sets of Matrices](https://doi.org/10.4153/CJM-1968-098-4). Canadian Journal of Mathematics **20**, 1012–1019 (1968).
