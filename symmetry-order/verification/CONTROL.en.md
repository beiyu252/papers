# Clocks, gravity and symmetry–order conservation

**How strong is a local interaction and how far can a record travel?**

Preprint · Supplement to version 5.4 · 29 December 2026

Two quantum preparations remain perfectly distinguishable after every finite sequence of exchanges. As the exchanges move outwards, can the record traverse the whole chain in finite time on a reference clock? We let the apparatus, controller and clock source the geometry together. In an explicit construction the same operator drives the exchange.

Consider the calibrated serial chain with fixed optical positions. Write $W_i$ for the product of the source and clock bounds at link $i$, and $d_i$ for its optical length. In our normalization the necessary and sufficient condition for every compatible protocol to preserve distinguishability in finite time is

$$
\sum_i W_i^{-1}=\infty\quad\lor\quad \sum_i d_i=\infty .
$$

A quantum marker also converts the sum of two independently optimized gains into a measured source. On a closed round space and a triaxial torus this gives a scale law for a calibrated total including gravity. Dynamics may depend on time.

**Scope.** A closed control port alone is insufficient. Even in a closed universe a force of low regularity allows two histories to merge. The quantifier over protocols refers to a specified class. An assertion about all quantum gravitational systems remains unsupported.

[Main paper](https://github.com/beiyu252/papers/blob/main/symmetry-order/paper.en.md) · [Previous supplement](https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/CHANNEL.en.md) · [Proof index](https://github.com/beiyu252/papers/blob/daf4512e1ce9376d48e16d7795d8c803e8b41108/symmetry-order/verification/CONTROL.proofs.md) · [Run log](https://github.com/beiyu252/papers/blob/daf4512e1ce9376d48e16d7795d8c803e8b41108/symmetry-order/verification/CONTROL.txt)

---

## 1　Which history is being conserved?

Fix a pair of preparations and the available observables. Three questions enter the argument.

**Preparations.** Can two initially distinct inputs merge under a common joint evolution? We allow all self-adjoint scores in the specified algebra. Two inputs are indistinguishable in this experiment if their expectations agree for every score.

**Solutions.** When the quantum state also determines geometry, can two pasts of the same equations reach the same full instantaneous state? This requires a uniqueness result in addition to the comparison at fixed driving. A restriction to geometry raises a further question of observability.

**Energy.** Can equality of a dimensionless gain determine an energy in physical units? We specify the source calibration, the geometric reading and the integral separately. Each admits an independent check.

Throughout, “static” means that the proper length of every direction at fixed material labels is constant. The rulers leave clock rates free. They imply no time-translation symmetry. We take $c=\hbar=1$ and signature $(-,+,+,+)$. Many examples use $8\pi G=1$.

**Reading guide.** The first part goes from local interactions to spatial limits. The second goes from a readable marker to closed universes and directional power. The final sections list experimental inputs, verification procedures and unresolved physical issues.

Lean  [Run.history](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L112) · [Fork.merge](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L558) · [Recorder.static](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L466)

---

## 2　Two independently optimized gains

Use a unital complex $C^*$ algebra containing the system, apparatus, controller, clock and readable geometry. Preparations $\rho,\sigma$ with equal priors carry labels plus and minus one. A score $x$ is self-adjoint. Put

$$
L(x)=\tfrac12(\rho(x)-\sigma(x)),\quad
C(x)=\tfrac12(\rho(x^2)+\sigma(x^2)).
\tag{1}
$$

The squared risk is $1-2L(x)+C(x)$. Let $I$ be half the largest reduction relative to always guessing zero. It is dimensionless and refers to specified preparations and measurements.

$$
I=\sup_x\{L(x)-C(x)/2\},\qquad 0\le I\le1/2.
\tag{2}
$$

Give a second channel a measured cost $D\ge0$. Both scores enter the same objective

$$
F(x,y)=L(x)-\tfrac12[C(x)+D C(y)].
\tag{3}
$$

The common direction $(x,x)$ and the difference direction $(Dz,-z)$ are orthogonal in the cost form. After quotienting the null space, reflection about the common direction fixes the first and reverses the second. The two gains measure predictive content in these invariant and sign-changing components.

$$
S=\sup_x F(x,x),\qquad O=\sup_z F(Dz,-z).
\tag{4}
$$

The experiment uses repeated preparations for incompatible settings. An object alone, without a test, has no unique symmetry score under (4).

Lean  [Bench.gains](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L221)

---

## 3　One decomposition, two times

**Proposition 1. Single-event decomposition.** The two optimizations in (3) share one scale factor.

$$
S=\frac I{1+D},\qquad O=\frac{DI}{1+D},\qquad S+O=I.
\tag{5}
$$

**Proof.** Set $Q(x)=L(x)-C(x)/2$. Quadratic homogeneity gives

$$
F(z,z)=\frac{Q((1+D)z)}{1+D},\qquad
F(Dz,-z)=D F(z,z).
\tag{6}
$$

Rescaling is onto. Taking the suprema separately proves the claim even without an optimizer. At $D=0$ the second gain vanishes. Neither gain is defined by subtracting its companion from a stipulated constant.

Let a readout pull a final score $x$ back to an initial score $\Phi x$, preserving the unit, products and adjoints. If this map is onto, every initial score and its square can be realized at the end. Equation (2) gives

$$
I(\rho\circ\Phi,\sigma\circ\Phi)=I(\rho,\sigma).
\tag{7}
$$

Only now does (5) yield a conservation law between times. An isometry can have a small range. We shall derive surjectivity from the dynamics of finite contacts or calculate a missing score.

[Short-step definitions and proofs](https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/CHANNEL.en.md) · [Current verification](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/check_control.py)

Lean  [Bench.gains](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L221) · [Windows.history](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L371)

---

## 4　Rulers and sources determine the cost

Fix material labels and their orthogonal normal. Let $H$ give directional logarithmic strain rates per unit normal proper time. Write $\mathcal C$ for the spatial dual of the sectional curvature operator. Put

$$
J=\mathcal C+\operatorname{cof}H,\qquad
Q=\operatorname{tr}J,\qquad
v_J=\tfrac65\|J-Q\mathbf1/3\|_F^2 .
\tag{8}
$$

The cofactor retains products of rates. Six independent directional lengths and derivatives recover the symmetric $H$. Curvature also uses spatial variations of nearby rulers. For a homogeneous cell of volume $V$ the normal constraint requires a non-vacuum source

$$
M=V(Q-\Lambda)/\gamma,\qquad \gamma=8\pi G>0 .
\tag{9}
$$

Use a geometric reading $X$, a selected instrument reading $T$ and a reference state $\omega$. The cost is

$$
D_T(\alpha,\ell)=\omega[(X+\alpha\mathbf1+\ell T)^2]+R .
\tag{10}
$$

Scale each reading by a fixed laboratory unit. For classical geometry we can take $X=Q\mathbf1$ and $R=v_J$. With operators we allow correlations of geometry with source. The nonnegative residual $R$ is common to the settings. For example, with $\mathcal C=0$ and principal rates $(h,-h,0)$, volume has zero rate but $J$ has eigenvalues $(0,0,-h^2)$. A volume comparison misses this signal. This is a kinematic comparison. Equation (9) separately tests for an admissible source.

Varying $T$ leaves the physical source in place. Equation (9) tests one constraint. Stress and momentum require separate checks.

Lean  [CellData.mass](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L272) · [Bench.channel](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L198) · [Bench.gains](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L221)

---

## 5　Restoring the controller and clock to the source

**Physical hypothesis A. Joint response.** Let $d,c,k$ be apparatus, controller and clock amplitudes in one possibly noncommutative algebra. A reflection $B=B^*=B^{-1}$ selects the working port. Write $[a]=a^*a$ and $\{a,b\}_+=a^*b+b^*a$ for squares and interference. Four self-adjoint arms at the same gain calibration are

$$
T_d=[d],\quad T_c=[c],\quad T_k=(1+u)^2[k],
\quad T_b=\{c,Bk\}_+ .
\tag{11}
$$

The parameter $u>0$ prices the clock even under cancellation of the control signal. We require the normal wiring of the same cell to obey

$$
M=\omega(T_d+T_c+T_k+T_b)
=\omega([d]+[c+Bk]+u(u+2)[k]).
\tag{12}
$$

The reading $T$ in (10) may be any real combination of the four arms. Individual arms and interference are accessible. Equation (12) permits destructive interference and entanglement without a product state assumption.

For $c=-Bk$ the combined working amplitude vanishes. The clock and controller leave $u(u+2)\omega([k])$, so even a quiet port can change the geometry. Any support stresses or standby supplies must enter the measured system and (12) must be retested.

Two independent checks are available. Calibrate the arms on repeated preparations, then compare with the geometry in (9). Failure to fit a common $u$ across wiring tests refutes this hypothesis for the apparatus. Neither gravitational field equations nor port closure specify (11).

Lean  [Source.arms](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L89) · [Source.contact](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L114) · [Source.expand](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L104)

---

## 6　Resolving the arms with symmetry readings

Repeat one reference experiment with $I=i>0$ and measure the symmetric gain at each setting. Put $D(a,l)=i/S(a,l)-1$. By (5) this equals (10). The combinations below remove a common offset.

$$
m(T)=\frac18 \sum_{a,l=\pm1} alD(a,l)=\omega(T).
\tag{13}
$$

$$
n(T)=\tfrac12[D(0,1)+D(0,-1)]-D(0,0)=\omega(T^2).
\tag{14}
$$

**Proof.** Expand the square. Only the contribution of $2al\omega(T)$ survives the signed sum. Only the contribution of $l^2\omega(T^2)$ survives the second combination. Polarization for self-adjoint arms $Y,Z$ gives

$$
n(Y+Z)-n(Y)-n(Z)=\omega(YZ+ZY).
\tag{15}
$$

Subtract $m(Y)m(Z)$ from half of (15) for the real symmetric covariance. This misses antisymmetric correlations. For two Pauli directions with $Y^2=Z^2=\mathbf1$ and $YZ=-ZY$, the combined second moment is two and the covariance can still be negative. Elimination can fail if the knobs also change the reference state or residual cost.

The positive gain of the reference experiment is distinct from the gain under study, which can vanish. The same preparations can serve both roles once their gain is known to be positive.

Lean  [Bench.decode](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L231) · [Bench.first](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L235) · [Bench.second](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L240) · [Bench.covariance](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L245)

---

## 7　Wiring tests and a single contact

**Physical hypothesis B. Phase response.** Replace the working reflection by the positive and negative units on the same reference preparation. Write $p$ for an external bias. Two readings give the phase rates on the working branches

$$
E_\pm=\omega([d]+[c\pm k]+u(u+2)[k])\mp p .
\tag{16}
$$

This specifies dynamics without a size estimate. Write $\bar E=(E_++E_-)/2$. The splitting and proper duration $h$ set the relative rotation.

$$
f=(E_--E_+)/2=-\omega(\{c,k\}_+)+p .
\tag{17}
$$

$$
U=\sum_{\epsilon=\pm1} e^{-ih E_\epsilon}
\frac{\mathbf1+\epsilon B}{2}
=e^{-ih\bar E}(\cos(fh)\mathbf1+i\sin(fh)B).
\tag{18}
$$

**Test.** Difference two readings from (13) to predict the sign and angle, then check by interferometry. Expanding the two orthogonal projections gives (18). In $U^*xU$ the common phase cancels exactly. Our interaction strength $|f|$ is independent of this phase convention.

For general amplitudes, the generator of this wiring experiment may differ from the source operator in (12). We verify coincidence separately in explicit static tubes and closed universes.

Lean  [Bench.read_source](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L254) · [Contact.reduction](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L359) · [Contact.read_pulse](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L369)

---

## 8　Strength after closing the bias port

**Theorem 2. Local interaction bound.** Assume the two response laws, zero external bias and $u>0$. Then

$$
\omega([d])+u|f|\le M,\qquad |f|h\le Mh/u .
\tag{19}
$$

**Proof.** Set $t=1+u$ and $A=\omega([c])+t^2\omega([k])$. Apply the positive state to $[c\pm tk]$ and take the more restrictive sign. Repeat with clock amplitude $Bk$, which has the same square. This gives two independent restrictions

$$
t|\omega(\{c,k\}_+)|\le A,\qquad
t|\omega(\{c,Bk\}_+)|\le A .
\tag{20}
$$

By (12) and the second restriction,

$$
M-\omega([d])\ge (1-1/t)A\ge u|f| .
\tag{21}
$$

The last step uses the first restriction and $p=0$. Multiply by the nonnegative duration. The proof uses positivity on the joint algebra and permits noncommuting arms. Equation (19) also proves nonnegativity of this class of non-vacuum sources.

With the port open, only the rate after bias subtraction is controlled. Omitting an external controller can invalidate the bound. No assumption has been made about conservation of laboratory energy, power or time symmetry.

Lean  [mix_bound](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L52) · [Source.reserve](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L121) · [Contact.local_bound](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L306) · [Contact.advance](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L316)

---

## 9　Can we drop the clock cost?

**Sharpness.** Take real scalar amplitudes, $B=\mathbf1$ and $c=-(1+u)k$. Direct substitution gives

$$
f=2(1+u)k^2,\qquad M=d^2+u|f| .
\tag{22}
$$

The coefficient in (19) cannot increase on these data. This reflection is degenerate. Its wiring trials have meaning, but this example alone cannot show saturation of observable motion.

**Counterexample 1. Actual exchange.** Remove the standby cost by taking $u=0$. Let $B$ exchange two orthogonal basis vectors. Use a reference state in its positive eigenspace and set $d=1,c=-k$. The working wiring cancels and the port stays closed. Then

$$
M=1,\qquad f=2k^2,\qquad h=\pi/(2f) .
\tag{23}
$$

Take $k>0$ arbitrarily large. Equation (18) performs the exchange up to phase. It takes $\mathbf1-2P_1$ to $\mathbf1-2P_0$ for basis projections $P_j$. These unit-norm scores are two apart while the duration tends to zero. The source in the normal constraint is fixed.

No finite rate bound depending only on cell mass covers this family. This test specifies local wiring and a cell constraint. The full stress tensor remains unspecified here. Stronger spatial counterexamples follow.

Lean  [Source.sharp](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L173) · [Source.cancellation](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L183) · [Rail.unbounded](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L471)

---

## 10　Parallel arrays on a compact range

Many links can operate at once. Each row uses one proper time interval with commuting reflections. Between rows, reflections at least two places apart commute. Probes commuting with all reflections beyond some position are dense in the algebra. Rows follow time stamps of total duration at most $T$.

**Theorem 3. Compact range.** Suppose all values of (9) come from a continuous function on one compact set, each port is closed and $u>0$. Forward and inverse readouts have mutually inverse pointwise norm limits. The sum of gains is preserved for all preparations.

**Proof.** Choose a positive upper bound $W$ by compactness. By (19) take $\nu=W/u$. At fixed spatial cutoff the variation in each row is bounded by its finite gate count times $2\nu$, the row duration and the probe norm. Time stamps converge, so the temporal tail vanishes.

For a probe $x$ commuting beyond $j$, cut at $j+k$. The row propagation estimate of the previous supplement bounds both errors for any $0<r<1$ by

$$
2\|x\|\exp(2\nu T/r)\,r^k/(1-r).
\tag{24}
$$

Remove the cutoff and use density. The argument needs a compact domain of continuous readings. Compact spatial topology alone permits a drive diverging in time.

Lean  [ArrayLab.finite_field](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L500) · [chronological](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L448) · [ArrayLab.outer](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L549) · [ArrayLab.compact](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L561)

---

## 11　Serial links admit unbounded profiles

Allow one active link at a time. Number positions from zero. Contact $i$ has address $n_i$ with arbitrary revisits and ordering. Retain distant commutation and density. For now use a common proper clock. A positive sequence $W_n$ bounds sources site by site.

$$
M_i\le W_{n_i},\qquad \sum_{i<m} h_i\le T
\quad(m\in\mathbb N) .
\tag{25}
$$

Write $G_i x=U_i^*xU_i$ and $F_m=G_0\cdots G_{m-1}$. The state meets the first gate first, so the final score pulls back in reverse order. Phase cancellation and $|\sin y|\le |y|$ give

$$
\|G_i x-x\|\le 2|f_i|h_i\|x\| .
\tag{26}
$$

Collect the total action at each address as $a_n(m)$. For every finite set of positions $E$,

$$
a_n(m)=2\sum_{i<m,\ n_i=n}|f_i|h_i,
\qquad \sum_{n\in E}a_n(m)/W_n\le 2T/u .
\tag{27}
$$

Multiply (19) by the duration, divide by the local bound, and sum. Equation (27) only spends disjoint time intervals. Summing the same way across a parallel row could count a single time interval many times.

Lean  [Line.full_gate](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L521) · [Line.allowance](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L576) · [Line.budget](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L585) · [Wire.single](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L540)

---

## 12　Only the first omitted link enters the error

Replace every gate at address at least $n$ by the identity and denote the pullback by $F_{m,n}$. A probe $x$ is inside cut $j$ when all gates at addresses at least that large fix it.

**Lemma 4. Cut estimate.** For $n\ge j$ and every finite prefix,

$$
\|F_m^{\pm1}x-F_{m,n}^{\pm1}x\|
\le a_n(m)\|x\| .
\tag{28}
$$

**Proof.** Induct in the order in which a score meets the gates. Each retained gate is isometric, leaving the accumulated error unchanged. Omitted gates have two cases. An address greater than $n$ commutes past every retained gate and fixes $x$. At address exactly $n$ apply (26) to the truncated score. All intermediate norms remain unchanged. Summing gives (28).

Inverse gates have the same displacement estimate and commutation relations. Reversing the word preserves the action at each address, giving the inverse result.

The proof still works after cutting the full system first at $k\ge n$. Use position $n$ as a common reference. The distance from the full word to any such cutoff is at most twice the right side of (28). One cut thus controls all farther cutoffs.

Lean  [Wire.remote](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L100) · [Wire.barrier](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L114) · [Wire.reverse_barrier](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L130) · [Wire.whole_cut](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L185)

---

## 13　Finding one cut valid for all times

Let $E$ be a finite nonempty set of positions at or beyond $j$. Write

$$
R_E=\sum_{n\in E}W_n^{-1},\qquad A_E=2T/(uR_E).
\tag{29}
$$

**Lemma 5. A common position.** There is an $n\in E$ such that every prefix satisfies $a_n(m)\le A_E$.

**Proof.** Suppose each position at some point strictly exceeds this threshold. Take the largest of these prefix lengths. Every accumulated action is nondecreasing in prefix length. All positions then exceed the threshold together, contradicting the weighted sum in (27).

If

$$
\sum_{n=0}^{\infty} W_n^{-1}=\infty,
\tag{30}
$$

then outside any given probe a long enough interval makes $A_E$ arbitrarily small. Estimate (28) makes this cut effective for the entire process, including the inverse whose order changes with prefix length.

At fixed cutoff only finitely many site bounds enter. Use their maximum in (26). A constant times the remaining duration bounds the tail error. Forward words acquire a gate on the right. Inverses acquire one on the left. The latter input can change but its norm stays fixed. Both sequences are Cauchy.

Lean  [Wire.screen](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L212) · [Wire.small](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L240) · [Line.finite_time](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L593) · [Ticks.resolution](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Controller.lean#L390)

---

## 14　Where the inverse comes from

**Theorem 6. Recovery on the infinite chain.** In the serial model (25) assume (30), port closure and $u>0$. Forward and reverse words have pointwise norm limits $F,R$. Any jointly diverging time and space cutoffs give the same respective limits and $FR=RF=\mathrm{id}$.

**Proof.** For a local probe, use Lemma 5 to replace the full evolution by a fixed spatial cutoff with arbitrarily small error. The Cauchy property at that cutoff transfers to the original sequence. Isometry charges at most twice the approximation error for a general probe. Density and completeness give limits.

The doubled estimate at the end of Lemma 4 controls all more distant spatial cutoffs uniformly in the time prefix. This proves the joint limit claim. Finally,

$$
\|F_m^{-1}(Fx)-x\|=\|Fx-F_m x\|\longrightarrow0 .
\tag{31}
$$

The left side tends to $\|R(Fx)-x\|$. Exchange directions for the other identity. Products, units and adjoints pass to pointwise limits. Equation (7) applies.

The proof transfers a fixed score or its approximation. Pointwise score convergence alone cannot justify convergence of the optimal gain. We quantify finite recovery next, then exhibit a failure of such an interchange.

Lean  [Line.recover](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L628) · [Windows.simultaneous](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L432) · [Windows.interchange](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L459) · [Windows.past](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L375)

---

## 15　How much past can a finite test recover?

Let $F^{(m)}$ be the full-time pullback keeping addresses below $m$. Inside cut $j$ choose a self-adjoint score $x$. Take $m>j$ and choose the terminal score with the truncated inverse. Write $y$ for its actual pullback. By (28) and Lemma 5,

$$
y=F((F^{(m)})^{-1}x),\quad
\|y-x\|\le\frac{4T\|x\|}{u\sum_{n=j}^{m-1}W_n^{-1}} .
\tag{32}
$$

Isometry gives $\|y\|=\|x\|$. Since $y^2-x^2=y(y-x)+(y-x)x$, the objective in (2) changes by at most $(1+\|x\|)\|x-y\|$. This is an error bar determined by measured data and accessible space.

**Converse test.** Even without (30), given a forward limit, choose the cut of Lemma 5 in a nonempty finite set $E$. Inverting at this very cut saves one factor of two. If two preparations agree on every final score despite an initial contrast $\delta=|\rho(x)-\sigma(x)|$, then

$$
\delta u\sum_{n\in E} W_n^{-1}\le4T\|x\|.
\tag{33}
$$

Each state contributes one error. This restriction uses no inverse for the infinite system. It can test a proposed loss of information.

Lean  [Line.error](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L638) · [Windows.predict](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L381) · [Line.test](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L788) · [Line.loss](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L813)

---

## 16　What escape requires at large distances

**Corollary.** If two preparations merge at a finite-time limit, every admissible positive envelope must satisfy

$$
\sum_n W_n^{-1}<\infty,\qquad
\lim_{m\to\infty}\frac1{m^2}\sum_{n<m}W_n=\infty .
\tag{34}
$$

**Proof.** Density and taking self-adjoint parts give a local score of positive contrast. Exhaust the tail in (33) for the first conclusion. For the second use the finite square inequality

$$
|E|^2\le\Big(\sum_E W_n\Big)\Big(\sum_E W_n^{-1}\Big).
\tag{35}
$$

Given $C>0$, choose $N$ with reciprocal tail below $1/(4C)$. Use $E=[N,m)$ and $m>2N$. Equation (35) forces the prefix sum to exceed $Cm^2$. No monotonicity is needed.

Consequently, at most quadratic growth along any unbounded subsequence ensures recovery. One easy test is a common upper bound on adjacent increases. It gives a linear envelope and a common positive lower bound on the reciprocal sum in each doubling interval.

The restriction concerns growth required for loss. The data force neither decay at infinity nor integrability. With the same positive source at every site, recovery holds and the sum still diverges.

Lean  [Line.necessary](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L95) · [Profile.estimate](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L22) · [Profile.recurrent](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L74) · [Profile.gradient](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L704)

---

## 17　An exchange chain with only a forward limit

Take $\ell^2(\mathbb N)$ with standard basis $e_j$. The observable algebra is the norm closure generated by finite matrices and the unit. Write $P_j$ for basis projection $j$ and $B_i$ for the reflection exchanging adjacent basis vectors. Perform exchanges at addresses zero, one and so on.

Put $L e_j=e_{j+1}$. Each matrix unit $E_{ab}$ pulls back to $E_{a+1,b+1}$ once the exchange count exceeds both indices. By norm density the limit is

$$
F(\lambda\mathbf1+K)=\lambda\mathbf1+LKL^*,
\qquad K\ \text{compact}.
\tag{36}
$$

The unit is fixed. The whole range commutes with $P_0$, hiding coherence between site zero and its complement. Yet prefix $m$ pulls $\mathbf1-2P_m$ back to $\mathbf1-2P_0$. The inverse sequence on this fixed probe has pairwise distances two.

This spatial counterexample from the previous supplement specified an algebra and an exchange order. Assigning arbitrarily short durations by hand would leave the main physical question open. We now determine the durations from three amplitudes and a geometric source.

Lean  [Exchanges.order](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L176) · [Exchanges.terminal](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L184) · [Rail.fixes](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L258)

---

## 18　Common gravity readings for two inputs

A drive secretly selected by the preparation label would fail to exhibit loss under common dynamics. To rule this out, pass an orthogonal pair through one phase plate,

$$
Z=\mathbf1-2P_0,\qquad
\xi_\pm=e^{i\pi Z/4}(\pm e_0+e_1)/\sqrt2 .
\tag{37}
$$

Only the sign of the component at zero differs. Write $\omega_i^\pm$ for the states after $i$ completed exchanges. The next working reflection has equal means

$$
\omega_i^+(B_i)=\omega_i^-(B_i)=p_i,
\qquad p_0=0,\quad p_{i\ge1}=1/2 .
\tag{38}
$$

**Proof.** Before the first exchange the amplitudes differ by a quarter turn, with zero real interference. Subsequently one component stays at zero while the other advances to site $i$. The next site is empty. Only the fixed component contributes to the exchange expectation. Partial rotations commute with $B_i$, preserving this expectation throughout each contact.

At every finite stage the algebra contains a score separating the orthogonal pair. By (36) their expectations agree on the entire limiting range. Thus for any finite measurement cost,

$$
I_m=1/2\quad(m<\infty),\qquad I_{\mathrm{end}}=0.
\tag{39}
$$

Lean  [Rail.populations](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L364) · [Rail.constant](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L380) · [Rail.erased](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L267) · [Rail.record](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L273)

---

## 19　Powering every exchange

Set $u=1$ and close the external bias. For any positive envelope $W_i$ write $p_i$ for the working reflection mean. Take scalar amplitudes

$$
\alpha_i=9-4p_i,\quad r_i^2=W_i/\alpha_i,\qquad
(d,c,k)=r_i(1,-2,1).
\tag{40}
$$

The spectrum gives $5\le\alpha_i\le13$. In (12) the three squares contribute $9r_i^2$ and interference contributes $-4p_i r_i^2$. Equation (17) gives the frequency. Thus

$$
M_i=W_i,\quad f_i=4W_i/\alpha_i,\quad
h_i=\frac{\pi\alpha_i}{8W_i},\quad f_i h_i=\frac\pi2 .
\tag{41}
$$

Each step implements the required exchange. Equation (38) makes amplitudes and durations identical for the two inputs at every address. For $W_i=2^i$ the first coefficient is nine and subsequent ones are seven. The durations sum to $2\pi$.

**Geometry check.** With $\gamma=1,\Lambda=0$, choose a round three-sphere at rest of radius $W_i/(6\pi^2)$ for each comparison. Equation (9) gives the specified reading. These are individual comparison cells. Their data do not establish a single smooth spacetime. Starting in §30 we construct an exchange history on one static background.

Lean  [Rail.paired](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L403) · [Rail.angle](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L125) · [Rail.exact_mass](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L221) · [CellData.atRest_mass](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L40)

---

## 20　When is every protocol safe?

**Theorem 7. Single-clock criterion.** Fix the algebra of §17 and $u=1$. For a positive envelope, consider all serial protocols obeying (25), locality, density and bias closure. Every protocol admits a pointwise limit preserving preparation distinguishability and all sums of gains if and only if (30) holds.

**Proof.** Sufficiency follows from Theorem 6. If the reciprocal is summable, the total duration in (40) and (41) satisfies

$$
\sum_i h_i\le\frac{13\pi}{8}\sum_i W_i^{-1}<\infty .
\tag{42}
$$

These contacts form an admissible protocol. Each prefix is the exchange pullback of §17. Norm convergence fixes its limit uniquely. Equation (39) rules out preservation of histories. This proves necessity.

The quantifier matters. An envelope permitting rapid exchanges still allows an idle protocol that preserves everything. The theorem tests whether the measured conditions exclude **every** failure.

Relativistic clocks enter next. A single-clock bound refers to a specified clock. Even on a static space a distant clock can run arbitrarily fast relative to the origin. A signal also requires time to propagate. Both effects must be compared in the same time coordinate.

Lean  [Rail.horizon](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L206) · [Rail.metered](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L224) · [Rail.criterion](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockChain.lean#L231)

---

## 21　Proper clocks and the recording clock

Let $J_t$ be a compact recording interval. At station $n$ the clock $\tau_n$ has continuous positive lapse $N_n$. Write the recording duration of contact $i$ as $\Delta t_i$. The mean value theorem gives

$$
h_i=\tau_{n_i}(t_{i+1})-\tau_{n_i}(t_i)
=N_{n_i}(s_i)\Delta t_i .
\tag{43}
$$

Either endpoint works at zero duration. A continuous station envelope $M_n(t)$ covers the source readings at the starts of the contacts. In fixed units set

$$
\widehat g=\max(1,\sup_{J_t}g),\quad
W_n=\widehat M_n\widehat N_n .
\tag{44}
$$

Both peaks are finite at each site. No spatial supremum is taken. Closing the bias gives by (19)

$$
|f_i|\le\widehat M_{n_i}/u,\quad
|f_i|N_{n_i}(s_i)\le W_{n_i}/u .
\tag{45}
$$

Equation (27) thus survives in recording time. A device can appear slow locally and fast on the recording clock. Omitting the lapse in (44) can even change convergence into divergence.

The abstract model also accepts a positive measured mean clock rate with a continuous envelope. Both implementations give the same estimate.

Lean  [Experiment.sample](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L163) · [Ticks.maximum](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L127) · [Chart.local_bound](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L214) · [Chart.budget](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L229)

---

## 22　What counts as crossing a link?

**Physical hypothesis C. Detectable propagation.** Give each cut $n$ a set of exterior tests $Y_n$. An interior score commutes with every such test. Denote the interior space by $\mathcal I_n$. Require scores interior to every sufficiently distant cut to be dense. Working reflections to the left lie in $\mathcal I_n$ and those to the right in $Y_n$.

Write $z_n$ for optical positions and $d_n$ for successive distances. When a contact at address $n$ takes an interior score outside, require a causal path connecting the two stations during this contact. In optical coordinates the speed is at most one. Hence

$$
x\in\mathcal I_n,\quad G_i x\notin\mathcal I_n
\quad\Longrightarrow\quad d_n\le\Delta t_i .
\tag{46}
$$

The effect of exterior operations on readings can test this requirement. Gates with insufficient travel time can still change the interior. Only the forward contact is tested.

The serial contact model specifies no local field algebra on every intermediate subinterval. Condition (46) is weaker than full relativistic microcausality. Parallel paths or nonlocal constraint variables require separate propagation results.

Lean  [Cone.Relay](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L415) · [Cone.time](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L353) · [EndChart.projected](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L112)

---

## 23　Why the inverse respects a causal cut

A cut $n$ is blocked if every contact there has recording duration strictly below the gap. This includes an unused link. By (46) each contact there preserves the interior. In infinite dimensions one-way invariance usually gives no two-way invariance.

**Lemma 8. Reflection gates.** Let $G$ conjugate scores by a reflection gate with angle $\theta$. Then

$$
G^{-1}x=G^2x-(4\cos^2\theta-1)(Gx-x).
\tag{47}
$$

**Proof.** Drop the common phase and write $U=\cos\theta\,\mathbf1+i\sin\theta\,B$. Using $U+U^*=2\cos\theta\,\mathbf1$ and $U^*U=UU^*=\mathbf1$, replace the two squares in $G^2x$ by linear terms and collect. There is no division by a sine, so zero and half turns are included.

Interiors are linear spaces. If $G$ preserves one, the right side stays inside. At a blocked cut every gate strictly to its right fixes interior scores in both directions by commutation. Gates to its left and their inverses preserve the interior. Thus in any finite word all gates strictly to its right can be deleted with exact equality of effects on these scores.

Lean  [Cone.back](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L329) · [Cone.rev](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L395) · [Relay.stay](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L470) · [Relay.equality](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L491)

---

## 24　Exact truncation by optical length

If two stations are optically farther apart than the elapsed time $T$, some intervening cut is blocked. Otherwise select one contact of duration at least its gap at each intervening address. Distinct addresses give disjoint contacts. Their durations sum to at most the elapsed time yet cover at least the distance, a contradiction.

The argument also covers paths that double back. If every cut from some station onwards is unblocked, every finite tail segment has length at most $T$. The stations then form a Cauchy sequence with finite total tail length. Write $D$ for the blocked positions. Then

$$
\sum_n d_n=\infty
\ \Longrightarrow\ \forall j\ \exists n\in D,\ n\ge j.
\tag{48}
$$

**Theorem 9. Optical protection.** Under A through C, bias closure, continuous site envelopes and the left condition in (48), all protocols preserve distinguishability and the sum of gains. Forward and inverse cutoffs can be taken jointly.

**Proof.** For each local probe choose a sufficiently distant blocked cut. By Lemma 8 truncation beyond it is exact. Equation (45) bounds rates at the finitely many interior sites. As in Theorem 6 take time limits at fixed cutoff and extend by density. The argument permits superexponential growth of $W_n$ at infinity.

Lean  [Relay.precise](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L520) · [Relay.long](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L794) · [Relay.history](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L564) · [Relay.joint](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L594)

---

## 25　What does erasing one contrast cost?

An interior score $x$ at all cuts $n\ge j$ loses its initial contrast $\delta>0$ entirely. Put $r=\delta u/(4\|x\|)$. Sum the recording durations allocated to each address. Different addresses spend disjoint time.

$$
\sum_{n\ge j+1}\max(d_n,r/W_n)\le T .
\tag{49}
$$

A blocked cut would give an exact inverse measurement. Each address must therefore pay its gap. Apply the singleton proof of (33) with just the time allocated there to obtain the second bound. It starts one site later because interior scores commute with reflections strictly to the right. Take the maximum at each site before adding.

![Figure 1. Reciprocal sums at doubling cutoffs on the left. Alternating dominant durations on the right.](control-range.svg)

The nine pairs on the right alternate between two and one half. Separate sums give twelve and ten and a half. The common lower bound in (49) is eighteen.

Lean  [Chart.minimum](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L737) · [Relay.forced](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L824) · [Relay.price](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L833)

---

## 26　Two series give an exact criterion

**Theorem 10. Joint criterion.** Fix the algebra of §17, $u=1$, real optical positions and the envelope $W_n\ge1$ of (44). All closed serial protocols satisfying A through C, locality and clock conditions preserve distinguishability and the sum of gains if and only if

$$
\sum_n d_n=\infty\quad\lor\quad\sum_n W_n^{-1}=\infty .
\tag{50}
$$

**Proof.** Either divergent series suffices by Theorem 9 or 6. If both converge, take unit lapse and the pair of §18. With $\alpha_n$ from (40) set

$$
h_n=\max(d_n,\pi\alpha_n/(8W_n)),\qquad
w_n=\pi/(8h_n).
\tag{51}
$$

$$
k=\sqrt{w_n},\qquad c=-2k,\qquad
d=\sqrt{W_n-(\alpha_n-1)w_n}.
\tag{52}
$$

The final radicand is at least $w_n$. The source is exactly $W_n$ and $f_nh_n=\pi/2$. A straight path connects the stations at speed at most one. Use reflections strictly to the right as exterior tests and finite matrices with the identity for density. Both series bound the total duration and (39) applies.

This criterion concerns positions and cell data. It quantifies over finite horizons. With a separate fixed deadline, (49) remains necessary.

Lean  [Optical.equal_source](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/OpticalChain.lean#L65) · [Optical.area](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/OpticalChain.lean#L106) · [Optical.exact_profile](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/OpticalChain.lean#L166) · [Optical.criterion](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/OpticalChain.lean#L223)

---

## 27　An isolation test on the metric

Introduce a geometric condition independent of information. On a radially unbounded end take normal coordinates with

$$
ds^2_{\mathrm{rad}}=-N^2dt^2+m^2dx^2,
\qquad F'(x)=m/N>0 .
\tag{53}
$$

Clock and ruler may vary in time. Their ratio depends only on position. This allows a time-dependent conformal factor. On a past-directed incoming path parametrized outwards by $t=\tau(x)$, causality requires

$$
\tau'\le0,\qquad -N^2(\tau')^2+m^2\le0 .
\tag{54}
$$

**Isolation condition D. Coverage by initial data.** Close all bias ports and require every path satisfying (54) beyond its starting point to reach $t\le0$. This excludes causal influence from this end that never crosses the designated initial surface. The condition tests paths without mentioning reversible readout or energy.

In a geometry with many ends one would need to check each and exclude missed transverse routes. Our proof covers a single controlled radial chain. D is stronger than an observation of no incident input. It concerns possible origins of signals. Zero net input cannot establish it.

Lean  [Cone.EndChart](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L25) · [EndChart.inward](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L37) · [Experiment.isolated](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L161)

---

## 28　From coverage to a finite region of action

**Lemma 11. Optical distance.** Under (53) the path condition of D is equivalent to $\lim_{x\to\infty} F(x)=\infty$.

**Proof.** For any constant $b$, the path $\tau=b-F$ saturates the causal inequality in (54). Coverage gives a point with $F\ge b$ beyond any starting position. Strict increase gives divergence. Conversely, (54) and positivity of the lapse imply

$$
(\tau(x)+F(x))'\le0 .
\tag{55}
$$

If optical distance diverges, the incoming time eventually reaches zero or less. This proves the equivalence.

Let stations satisfy $x_n\to\infty$ and use positions $z_n=F(x_n)$. An actual path obeys $m|\dot x|\le N$, hence $|\dot z|\le1$. Outside any local probe one can choose a station farther than the total duration in optical distance from the starting position. The argument of §24 gives an intervening blocked cut.

For this probe both directions of readout in any order therefore agree exactly with a finite spatial cutoff. Infinitely many contacts in time are still allowed. The number of required stations depends on the interval and the probe support. No uniform source bound on space enters the proof.

Lean  [EndChart.tends](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L70) · [EndChart.cauchy](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L77) · [Signals.exact_cut](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L232)

---

## 29　Isolation, local strength and history

**Theorem 12. Local control from isolation.** Consider the radial experiment (53) with A through C, continuous cell and clock readings, locality and density. Under D every local observation region and finite recording interval admit a finite cutoff and a constant $b>0$ controlling every contact relevant to that region.

Inside the cutoff both $|f_i|\le b$ and $|f_i|N_{n_i}(s_i)\le b$ hold. For each regional score $x$ and $i\le l$,

$$
\|F_l^{\pm1}x-F_i^{\pm1}x\|
\le 2b(t_l-t_i)\|x\| .
\tag{56}
$$

**Proof.** Lemma 11 gives an exact cutoff. Take the maximum of (45) over the finitely many sites and add one. Sum (26) over the gates, using the same displacement bound for inverses. Convergent time stamps give Cauchy sequences in both directions. Equation (31) yields mutual inverses and (7) gives history recovery and conservation.

Neither a strength bound nor an inverse readout occurs in isolation. The inputs also include separately testable responses, locality and regularity. Dropping them or reducing D to bias closure changes the question. We test the distinction in two gravitational backgrounds with the same local amplitudes.

Lean  [Signals.strength](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L308) · [Signals.conservation](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L332) · [Chart.history](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/CausalClock.lean#L274)

---

## 30　Embedding the chain in one static space

Two examples use the same spatial metric and station layout. Take a unit two-sphere, $\gamma=1,\Lambda=0$ and

$$
ds^2=-N(x)^2dt^2+dx^2+d\Omega_2^2 ,
\qquad N(x)\in\{e^x,1\} .
\tag{57}
$$

All directional strain rates vanish for stationary observers. The spatial principal sectional curvatures are $(1,0,0)$. Both normal source densities equal one. In a spherical orthonormal frame the Einstein tensor is

$$
G_{\hat a\hat b}=\operatorname{diag}
(1,-1,N''/N,N''/N).
\tag{58}
$$

Product geometry supplies a direct check. The radial two-dimensional spacetime has Gaussian curvature $-N''/N$ and the sphere has curvature one. The Ricci tensor on each factor equals its curvature times its metric. Subtract half the total scalar curvature times the metric to get (58).

Both tensors have principal pressures bounded in magnitude by the density and zero momentum flux. The exponential lapse gives the local product geometry of Bertotti [1]. All checks concern the displayed chart. We use no data from an exterior extension to restore quantum states.

Lean  [Throat.lapse](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L49) · [Throat.tensor](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L59) · [Plain.pressure](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/UniformTube.lean#L213)

---

## 31　How one clock represents a cell

Put $\ell=\log 2$. Locate stations at $x_i=i\ell$ and left boundaries at $b_i=x_i+\log\ell$. Each station lies in its cell. The quantum chain occupies the end extending outwards from the first cell. Each proper volume is $V=4\pi\ell$.

$$
4\pi\int_{b_i}^{b_{i+1}}e^x\,dx
=4\pi\ell\,2^i=V N(x_i).
\tag{59}
$$

In the exponential geometry the station lapse therefore equals the cell volume average. This also holds for the constant lapse. A midpoint assignment on equal intervals would generally miss this exact equality.

**Measurement convention.** Mean density and principal stresses are uniform within a cell. The station measures the proper time used by its quantum operation. Each cell supplies normal source $V$ in its own time. Conversion to recording time introduces the factor $N(x_i)$. We give a quantum implementation matching the full mean stress below.

Equation (59) is a volume average. It does not guarantee a finite generator obtained by summing phase rates over all of space. The infinite chain is defined by pointwise limits on observables.

Lean  [Throat.enclosed](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L109) · [Throat.cell_average](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L117) · [Throat.mass](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L141) · [Throat.mean](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L148)

---

## 32　Letting the gravitational source drive rotation

At station $i$ use $B=B_i$ and represent an operator by its two real values on the positive and negative eigenspaces. Fix $p=p_i$ from (38), $f\ge0$ and $a=V+pf\ge5f/2$. Put $r=\sqrt f,s=\sqrt{2f}$. Choose a nonnegative device amplitude and set

$$
[d]=(a-2f,a-5f/2),\quad c=(-r,-s),
\quad k=(r/2,s/4).
\tag{60}
$$

Take $u=1$. The controller square, clock arm and interference are $(f,2f),(f,f/2),(-f,f)$. Summing (11) gives

$$
H_{\mathrm{op}}=a\mathbf1-fB,\qquad
\omega(H_{\mathrm{op}})=V+f(p-\omega(B)).
\tag{61}
$$

In the wiring trials both eigenvalues of $\{c,k\}_+$ equal $-f$. The readings in (16) are exactly $a-f,a+f$, agreeing with (61). Here $p$ denotes only a calibrated mean. External bias is zero.

By (38) both preparations have source expectation $V$ throughout each actual rotation. The independent tests of §6 can recover all apparatus, controller, clock and interference contributions.

Lean  [Matched.arms](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/MatchedDrive.lean#L93) · [Matched.joint](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/MatchedDrive.lean#L114) · [Matched.trials](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/MatchedDrive.lean#L155) · [Matched.match_driver](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/MatchedDrive.lean#L162)

---

## 33　Continuous rotation and quantum fluctuations

With $\tau$ the proper time since contact began, set $q=\min(1,\max(0,\tau-1))$. Choose a continuously differentiable angle

$$
A=\tfrac\pi2(3q^2-2q^3),\qquad f=A'=3\pi q(1-q).
\tag{62}
$$

The first half waits. The second turns through a quarter cycle. The peak $3\pi/4$ keeps the roots in (60) real. Put $w=f^2(1-p^2)$. In order of device, controller, clock, interference and total, the variances are

$$
(w/16,\ w/4,\ w/16,\ w,\ w).
\tag{63}
$$

![Figure 2. Normalized angle and rate at left. All variances at right use the peak total variance as denominator.](control-ramp.svg)

For any eigenvalue pair, variance equals the squared half-difference times $1-p^2$. Labels D, C, K, Z and H follow (63). All five variances can be positive inside a pulse at constant total mean.

Lean  [Matched.derivative](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/MatchedDrive.lean#L223) · [Matched.fluctuations](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/MatchedDrive.lean#L185) · [Throat.peak](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L578)

---

## 34　Two checks on one operator

In contact $i$ take the local proper time and angle (62). Set

$$
U(\tau)=e^{-i(V\tau+pA)}
(\cos A\,\mathbf1+i\sin A\,B).
\tag{64}
$$

**Dynamics.** Differentiate the two eigencomponents separately to get

$$
i\,dU/d\tau=H_{\mathrm{op}}(\tau)U(\tau),\qquad U(0)=\mathbf1 .
\tag{65}
$$

This includes the waiting interval and both joins. Each component has unit modulus. Commutation of $U$ with $B$ preserves the initial reflection mean throughout the contact. Thus

$$
\omega(U^*H_{\mathrm{op}}U)=V .
\tag{66}
$$

**Relay.** Each contact lasts two proper time units. Its completed pullback agrees with (18) at mean rate $\pi/4$. The next station starts in the previous terminal state, so readings match at the join. Other cells are outside their pulse windows, with zero rate and scalar total source.

These are direct checks of a time-dependent operator equation and its normal source. The start times are still a programmed part of the model. We have yet to derive such a schedule from an autonomous quantum controller with no external parameters.

Lean  [Matched.matched](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/MatchedDrive.lean#L290) · [Matched.reaction](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/MatchedDrive.lean#L348) · [Throat.driven](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L461) · [Throat.join](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L624)

---

## 35　Do the pressures match in every cell?

Give a cell three positive virtual stretches $\lambda,\mu,\nu$, in radial and two transverse directions. Hold the state fixed. Postulate two distinguishable material responses for exponential and uniform lapse. Multiply all amplitudes by $\sqrt{\lambda/(\mu\nu)}$ in the first case and $\sqrt\lambda$ in the second. Quadratic response gives

$$
M_e(\lambda,\mu,\nu)=V\lambda/(\mu\nu),
\qquad M_1(\lambda,\mu,\nu)=V\lambda .
\tag{67}
$$

Virtual work defines a principal pressure as minus the derivative in that stretch at unit stretches, divided by the original volume. The partial derivatives give

$$
\mathbf p_e=(-1,1,1),\qquad \mathbf p_1=(-1,0,0).
\tag{68}
$$

Use vanishing momentum density and off-diagonal stresses. With (66) this matches (58). The active cell uses preservation of the reflection mean. In every other cell the rate vanishes and (61) is scalar. One state supplies compatible mean stresses to every cell even during a contact.

Both examples share undeformed amplitudes and local motion. Their transverse responses differ. Equation (67) is independent mechanical input, testable by local deformation. This semiclassical mean source leaves quantum metric fluctuations untreated.

Lean  [Source.principal](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/MatchedDrive.lean#L392) · [Throat.stress](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L154) · [Throat.all_cells](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L570) · [Plain.all_units](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/UniformTube.lean#L277)

---

## 36　Two outcomes for one proper schedule

On the uniform tube station $i$ starts at $2i$. On the exponential tube choose

$$
t_i=4(1-2^{-i}),\quad N_i=2^i,\quad
N_i(t_{i+1}-t_i)=2 .
\tag{69}
$$

In the latter the optical coordinate is $1-e^{-x}$ and the gap is $2^{-i}/2$. Light takes half a local time unit. On the uniform tube it takes $\log 2$. Both arrivals precede rotation at local time one.

![Figure 3. Exchange index horizontally and recording time vertically. Solid segments indicate active rotation.](control-clocks.svg)

On the exponential tube mean proper frequency is $\pi/4$ and mean recording frequency is $2^i\pi/4$. Local strength is bounded on both tubes. Only the right panel reaches the limit of infinitely many exchanges in finite recording time.

Lean  [Throat.lasts](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L257) · [Throat.exact_gap](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L103) · [Throat.finite_clock](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L732) · [Plain.length](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/UniformTube.lean#L50)

---

## 37　Checking arbitrary intermediate times

If any score has changed between the start of an exponential-tube contact and time $s$, (62) requires local time greater than one. Set $\Delta=s-t_i$. A path to the next station is

$$
e^{-x(t)}=2^{-i}-v(t-t_i),\qquad
v=\frac{2^{-i}}{2\Delta}\le1 .
\tag{70}
$$

Substitution in (57) verifies causality. This tests every effective prefix of the contact in addition to the full gate. It does not test travel from an intervention inserted at an arbitrary intermediate time.

Fix a score $x$. First use a finite matrix plus the identity and vary the partial rotation in step $i$. Far enough out, the rotation commutes with that score and the preceding exchange pullback has stabilized. By norm density and isometry, convergence is uniform in partial angle. Thus for $F$ of (36),

$$
\lim_{t\uparrow4}\|F_t x-Fx\|=0 .
\tag{71}
$$

Both formulas at each join agree. The limit includes completed steps and arbitrary sequences approaching the endpoint within pulses. It provides no surjective extension to $t=4$ and adds no boundary observables at infinity.

Lean  [Throat.warning](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L263) · [Throat.approaches](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L667) · [Throat.actual_schedule](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L722) · [Throat.terminal](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L696)

---

## 38　Verdict on the static spatial limit

**Counterexample 2. Exponential tube.** For $0\le t<4$ the gain of the pair stays at $1/2$. The limiting readout of (71) gives zero. There is no uniform convergence justifying exchange of the optimization and limit.

$$
\lim_{t\uparrow4}\sup_x Q_t(x)=1/2,\qquad
\sup_x\lim_{t\uparrow4}Q_t(x)=0 .
\tag{72}
$$

Here $Q_t$ denotes the objective of (6). All bias ports are closed and zero momentum flux agrees with the Einstein tensor. Yet $\tau(x)=e^{-x}$ is a strictly positive incoming null path. D fails. The limiting readout cannot establish isolation of the full spacetime evolution.

**Control. Uniform tube.** Infinite optical distance ensures D. Every finite time preserves distinguishability. Only at $t\to\infty$ do the same pointwise limit and discrepancy appear. Isolation on every finite interval need not give an inverse at infinite time.

Static rulers allow internal dynamics in both examples. To turn a conserved sum of gains into a physical energy prediction, the sum must identify some internal variable that affects the gravitational source. We next exhibit and test this possibility.

Lean  [Throat.escapes](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L37) · [Throat.obstruction](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L749) · [Plain.isolated](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/UniformTube.lean#L133) · [Plain.comparison](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/UniformTube.lean#L290)

---

## 39　Two pure states in arbitrary dimension

Take two unit vectors $u,v$ in a complex Hilbert space and allow all bounded self-adjoint scores. Here $u$ denotes a vector. The dimensionless instrument standby parameter is fixed at one from now on.

**Theorem 13. Optimal readout.** Let $P_u,P_v$ be rank-one orthogonal projections. Then

$$
x_*=P_u-P_v,\qquad I=(1-|\langle u,v\rangle|^2)/2 .
\tag{73}
$$

**Proof.** For any score $x$, put $a=(\mathbf1-x)u$ and $b=(\mathbf1+x)v$. Self-adjointness cancels the score terms in

$$
\langle a,v\rangle+\langle u,b\rangle=2\langle u,v\rangle .
\tag{74}
$$

Cauchy’s inequality bounds the risk below,

$$
(\|a\|^2+\|b\|^2)/2\ge|\langle u,v\rangle|^2 .
\tag{75}
$$

For $x_*$ the errors are $P_v u,P_u v$, giving equality. Apply (2). This requires neither diagonalization of an infinite-dimensional density operator nor an absolute phase convention for rays.

Squared loss follows the tradition of quantum mean-square estimation [2]. Restricting the binary problem to hard yes-or-no decisions would change the optimum.

Lean  [Tag.upper](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L26) · [Tag.exact_gain](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L49) · [Tag.value](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L60)

---

## 40　Even with a time-dependent generator

On a connected open time interval, let strongly differentiable unit vectors belong at each time to a common domain and satisfy

$$
\dot u=-iD_tu+j_u,\qquad \dot v=-iD_tv+j_v .
\tag{76}
$$

Only symmetry of $D_t$ on that domain is required. The operator may be unbounded and the domain may vary. The result compares existing solutions. Symmetry alone is used for neither global self-adjoint extension nor existence.

**Theorem 14. Common driving.** With both inputs closed, the inner product stays constant. The sum of gains is conserved at any instrument cost. If the two vectors coincide at one instant their histories agree throughout.

**Proof.** The inner product is conjugate linear in its first slot. Differentiate to obtain

$$
\frac d{dt}\langle u,v\rangle
=i\langle D_tu,v\rangle-i\langle u,D_tv\rangle=0 .
\tag{77}
$$

Use connectedness and (73). At inner product one, the squared norm of the vector difference vanishes. For rays the corresponding test uses modulus one.

Cancellation depends on a common instantaneous drive. If backreaction changes geometry or control signals between preparations, (77) acquires an extra term. One must establish common driving or prove uniqueness directly for the coupled equations.

Lean  [Tag.Driver](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L77) · [Run.overlap](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L97) · [Run.gain](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L106) · [Run.history](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L112)

---

## 41　Encoding a source variable in a marker

Fix an orthogonal projection $P$ and write $P^\perp=\mathbf1-P$. Prepare a common component with orthogonal residuals,

$$
Pu=Pv,\qquad \langle P^\perp u,P^\perp v\rangle=0 .
\tag{78}
$$

This convention for amplitudes and relative phase can be tested by independent projection and interference measurements. The inner product is then a nonnegative probability $p$,

$$
\langle u,v\rangle=p=\|Pu\|^2=\sqrt{1-2I}.
\tag{79}
$$

**Persistence.** Require $P$ to preserve each instantaneous domain and commute there with $D_t$. Repeat the differentiation in (77) for $\langle u,Pv\rangle$ and the other three combinations. The projected Gram matrix is constant, so $\|Pu-Pv\|^2$ stays zero. The residual cross term is the full inner product minus its projected counterpart, also zero. It suffices to check (78) at one initial event.

In dimension three, put the common component along the first basis vector and give the residuals separate orthogonal directions. The common probability can fill the unit interval. Without (78), all orthogonal pairs give the same gain while allowing differing weights on a fixed projection.

Lean  [Plate.amplitude](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L177) · [Plate.recover](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L187) · [Plate.mixed](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L216) · [Plate.persistent](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L229)

---

## 42　Coupling the marker to four arms

Write $L(x,y)=xP+yP^\perp$. Choose separately testable parameters $b\ge0,g>0$ at fixed geometry. Take apparatus, controller and clock amplitudes

$$
d=L(\sqrt{b+16g},\sqrt{b+g}),\qquad B=L(1,-1),
\tag{80}
$$

$$
c=L(-3\sqrt g,-6\sqrt g),\qquad k=L(2\sqrt g,\sqrt g).
\tag{81}
$$

Multiplication of projections gives the four arms

$$
L(b+16g,b+g),\quad L(9g,36g),\quad
L(16g,4g),\quad L(-12g,12g).
\tag{82}
$$

The wiring trials give scalars $b+29g$ and $b+53g$. The total working operator is $L(b+29g,b+53g)$. This is exactly the phase generator. It obeys the projection condition automatically. Both preparations give the same expectation, permitting a common solution of geometric equations depending only on that source.

Spectral separation fixes $24g$. The common offset still needs a physical source reading against geometry or another absolute reference. Relative phases alone cannot calibrate $b$. These numbers arise from explicit amplitudes. They have no claim to universal status.

Lean  [Plate.parts](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L388) · [Plate.measured](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L397) · [Plate.coincidence](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L421) · [Reading.equal](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L466)

---

## 43　A two-way test without dynamics

**Theorem 15. Information and source.** In two trials each obeying (78) through (82), even on different Hilbert spaces,

$$
\frac{M-b}{g}=53-24\sqrt{1-2I},
\quad
I_s=I_t\ \Longleftrightarrow\
\frac{M_s-b_s}{g_s}=\frac{M_t-b_t}{g_t}.
\tag{83}
$$

**Proof.** Weight the two source levels by probability $p$ to obtain $M=b+(53-24p)g$. Insert (79). In reverse cancel constants and square. Roots are nonnegative and scales positive.

![Figure 4. Fractions of optimal gain at left. The marker weight affects information and normalized source differently at right.](control-gains.svg)

The theorem predicts an independently testable relation. At fixed parameters equal gains are equivalent to equal sources. With parameters varying with geometry, the normalized reading is the invariant.

Lean  [Reading.fraction](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L477) · [Reading.iff_transfer](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L492) · [Reading.iff_rigid](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L506)

---

## 44　Predicting a second event from the first

On a given geometric history prepare the marker at one event. Evolve with closed bias under the generator of §42. At any two times allow separate recorders satisfying Theorem 12 with arbitrary combinations of arms and cost settings. Let $I_s$ be the sum of gains actually optimized at the first event.

**Corollary.** Theorem 12 preserves each transmission. Theorem 14 and persistence of the projection condition carry the same gain and marker convention to the second time. Theorem 15 gives

$$
M_t=b_t+(53-24\sqrt{1-2I_s})g_t .
\tag{84}
$$

Thus $b_t+29g_t\le M_t\le b_t+53g_t$ at calibrated parameters. Forward prediction works even for coincident preparations. Division in (13) still needs a nonzero reference gain.

**Independence check.** The right side of (84) omits the later measured source. Initial marking, material curves and later rulers determine a prediction independently testable by (9). For this generator projection commutation also proves constant probability directly. The sum of gains provides a measurable transfer variable alongside other conserved quantities of the model.

Lean  [Lab.gain](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L547) · [Lab.law](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L551) · [Recorder.actual](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L368) · [Recorder.compare](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L396)

---

## 45　If only an ordinary qubit is available

Take Bloch vectors $(x,y,z)$ and $(-x,-y,z)$ of length at most one. The squared-risk optimum of the main paper and (82) give

$$
I=(x^2+y^2)/2,\qquad M=b+(41-12z)g.
\tag{85}
$$

Flipping the sign of $z$ for both states preserves the gain but can change the source. A signed power prediction needs an extra test. Use the device mean from (13) to get

$$
z=\frac{2(m(T_d)-b)-17g}{15g}.
\tag{86}
$$

With $w=g^2(1-z^2)$ the symmetric covariance of controller and clock is $-81w$. Their variances are $729w/4$ and $36w$. Dropping the covariance changes the joint cost.

The phase generator points along axis three. With bias closed the spin precesses around it, preserving transverse length and signed third component separately. Measure rulers and the device at any event with positive gain to predict the source at a later known scale by (85).

The qubit requires an extra signed measurement. In the marker experiment the preparation fixes the sign. The physical inputs differ.

Lean  [Circuit.noise](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockGravity.lean#L163) · [Cosmos.law](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockGravity.lean#L266) · [Cosmos.signed](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockGravity.lean#L279) · [Cosmos.experiment](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockGravity.lean#L402)

---

## 46　Calibrating a geometric total

**Physical hypothesis E. Directional calibration.** Use the ruler and sectional curvature experiment of the main paper. On a fixed material slicing take the normal trace and directional spread of (8). For a calibration parameter $\kappa\ge0$ set

$$
\varepsilon_\kappa(J)=
\frac{\sqrt{(\kappa+|Q|)^2+v_J}-\kappa}{8\pi G},
\quad E_\kappa=\int\varepsilon_\kappa\,dV .
\tag{87}
$$

First scale isotropic fields by $|Q|/(8\pi G)$, then combine directional deviations in quadrature. Choices of $\kappa$ agree under isotropy. Only anisotropic trials can distinguish them. We give an inversion below.

This integral includes spatial curvature, cofactors of directional rates and shear. It works without a spatial boundary. At fixed inputs it is insensitive to action endpoint terms. It uses no canonical Hamiltonian, distant scattering or boundary flux.

**Interpretation.** “Total energy” below refers to this calibrated geometric total. Its interpretation as transferable physical energy still requires independent stress-work tests and gravitational experiments. General relativity admits several energy constructions with different boundary and observer choices [3,4]. Field equations do not uniquely select (87).

Lean  [Sphere.energy](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L594) · [Periods.total](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L248)

---

## 47　From information to energy on a round space

On a closed three-sphere let $a>0,v=\dot a$ in proper time and write $V_0=2\pi^2$ for the unit volume. The coupled examples below use $\gamma=1,\Lambda=0$. Equal principal sections give

$$
J=\frac{1+v^2}{a^2}\mathbf1,\quad v_J=0,\quad
E_\kappa=3V_0a(1+v^2).
\tag{88}
$$

Independently, the normal constraint is $3(1+v^2)/a^2=M/(V_0a^3)$. Use fixed functions of the rulers for the parameters in §44. Put $C_s=53-24\sqrt{1-2I_s}$.

**Theorem 16. Round prediction.** For any two times under the marker protocol and constraint,

$$
E_\kappa(t)=b(a_t)+C_s g(a_t),\qquad
\frac{E_\kappa(t)-b(a_t)}{g(a_t)}=C_s .
\tag{89}
$$

**Proof.** Integrate (87) for (88). The constraint equates it to the total source. Insert (84), with no constancy assumed. The result is positive and finite. Equal radii imply equal readings. In particular, static rulers give a conserved total.

On a strictly static interval (88) already gives constancy. The added content of conserved gains is a source forecast between different scales and a separately testable normalized relation.

Lean  [Sphere.calibrate](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L609) · [Sphere.forecast](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L624) · [Sphere.rigid](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L639) · [Recorder.round](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L402)

---

## 48　Power and common history

Measure pressure by virtual volume work at a fixed marker. Insert $z=2\sqrt{1-2I_s}-1$ into the two-level response. Differentiating (89) gives

$$
P(a,z)=-\frac{b'(a)+(41-12z)g'(a)}{3V_0a^2},
\quad \dot E_\kappa=-P\,3V_0a^2 v .
\tag{90}
$$

Pressure is measured by a virtual variation at fixed preparation. The derivative on the right follows actual motion. No energy balance defines the pressure. The independent spatial Einstein equation reduces to

$$
\dot a=v,\qquad \dot v=-\frac{1+v^2+a^2P(a,z)}{2a}.
\tag{91}
$$

**Theorem 17. Uniqueness of coupled solutions.** Take common material curves and projection, with equal radius, velocity and two vectors at one time. If pressure is $C^1$ in positive radius along the reference solution, geometry and both quantum histories agree on the common connected interval.

**Proof.** Equation (79) fixes a common parameter. Equation (91) is locally Lipschitz near the trajectory. The initial value is unique forwards and backwards. Common geometry gives a common generator. Apply Theorem 14. Clocks whose rates are fixed linear combinations of the two material curves also agree if synchronized once.

Lean  [Sphere.work](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L680) · [Sphere.reduce](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L776) · [Sphere.history](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L847) · [Sphere.same_time](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L870)

---

## 49　A smooth static closed universe

Let $P$ project onto $e_0$ in three dimensions. Mark the initial states

$$
u_0=(e_0+e_1)/\sqrt2,\qquad v_0=(e_0+e_2)/\sqrt2 .
\tag{92}
$$

Then $p=1/2,I=3/8,z=0$. Take $g=V_0a/20$ and $b=19V_0a/20$. Total source is $3V_0a$ and virtual pressure is $-1/a^2$. The constant solution $a=1,v=0$ obeys both field equations. Both marker components rotate at their eigenvalues. Relative phase advances. By Theorem 17 the solution through these complete initial data is unique on the common interval. Equation (89) gives constant positive total $3V_0$.

**Another strength bound.** For a general round marker experiment, eigenvalues lie between the two wiring levels. Using (88) and $b\ge0$ gives

$$
\|D_t\|\le b+53g\le\frac{53}{29}M
=\frac{53}{29}\,3V_0 a(1+v^2).
\tag{93}
$$

With the spatial equation this is bounded on compact time intervals. The estimate controls the entire operator including common phase by using both absolute source levels. Even such a bound is insufficient for uniqueness with backreaction.

Lean  [Three.mark](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L470) · [Fork.rigid](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L1071) · [Sphere.strength](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L932) · [Sphere.compact](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L947)

---

## 50　Changing just one material curve

Keep the marker and $g$ of §49. Change the baseline curve. Write $r_+=\max(r,0)$ for the positive part and take

$$
b(a)=V_0a[19/20+3(a-1)\sqrt{(a-1)_+}].
\tag{94}
$$

This is continuously differentiable for positive radius, including the join. Pressure obtained by virtual work (90) need not be continuously differentiable. Low regularity permits a mechanism familiar from classical nonuniqueness [5]. Here the gravitational and quantum equations must also hold.

Let $d=0,1,-1$ index three candidate solutions. Each uses the same curves and instrument definitions.

$$
q=(dt/4)_+,\qquad a=1+q^4,\qquad v=dq^3,
\quad \dot v=3q^2/4 .
\tag{95}
$$

Direct differentiation gives first and second derivatives tending to zero from both sides at the join. All three radii remain positive. Radius, velocity and acceleration coincide at $t=0$.

The branch parameter does not enter the equations of motion. It enumerates solutions. A counterexample still needs checks on the source, stresses, clock, both quantum states and the entire common continuation after the histories meet.

Lean  [Fork.baseD](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L52) · [Fork.smooth_join](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L71) · [Direction.motion](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L139) · [Direction.acceleration](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L144)

---

## 51　Checking every Einstein component

On (95) we have $(a-1)^{3/2}=q^6=v^2$. Hence the marker source and geometric total satisfy

$$
b+41g=3V_0a(1+q^6)=E_\kappa .
\tag{96}
$$

Insert the material derivatives into virtual work (90) to obtain pointwise

$$
\rho=\frac{3(1+v^2)}{a^2},\qquad
P=-\frac{1+v^2+2a\dot v}{a^2}.
\tag{97}
$$

These give the normal and three spatial components on the round space. Momentum and off-diagonal components vanish. Pressure is negative and

$$
a^2(\rho+P)=1+(q^2-1)^2(q^2+2)/2>0 .
\tag{98}
$$

Thus matter satisfies strict $\rho>|P|$ at every event. Bound (93) holds on all compact time intervals.

**Energy check.** Power law (90) still holds pointwise. At $t=4$ the expanding branch has radius two and speed one. The geometric total is four times the stationary value. The contracting branch gives the same ratio at $t=-4$. All branches have the same constant gain. Differences of geometry appear through the scale argument of (89).

Lean  [Direction.match_field](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L639) · [Direction.margin](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L203) · [Direction.rate](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L675) · [Direction.changes](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L700)

---

## 52　Keeping the complete clock phase

Let $c$ take the values twenty-nine and fifty-three. For calculation put

$$
J_n(t)=4d\,q^{n+2}/(n+2),\qquad J_n'=q^{n+1}.
\tag{99}
$$

The continuous phases measured from zero are

$$
A_c=V_0[(19+c)(t+J_3)/20+3(J_5+J_9)] .
\tag{100}
$$

Then $A'_c=b(a)+c\,g(a)$. For each initial vector $w$ in (92), the actual solution is

$$
w(t)=e^{-iA_{29}}Pw+e^{-iA_{53}}P^\perp w.
\tag{101}
$$

Differentiate to verify the quantum equation with no external input. All four arms have positive variance. Both projected weights stay at one half and the gain at three eighths. This realizes the source in (96) with the evolving instrument.

Retain the unwrapped reading $\Theta=A_{53}-A_{29}$, including whole turns. It satisfies $0<\dot\Theta=24g\le2E_\kappa$. The clock advances strictly with a rate bounded by its actual source. The histories below merge even with both phases and this reading retained. Neither a stalled clock nor phase periodicity explains the merger.

Lean  [Direction.response](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L243) · [Direction.step](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L349) · [Direction.active](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L617) · [Direction.run_cost](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L683)

---

## 53　Two pasts in a closed space

**Counterexample 3. Merger and branching.** Keep radius, velocity, acceleration, density, pressure, three amplitudes, working reflection, both vectors, phases and clock. By (94) through (101) the contracting and stationary branches agree in every entry for $t\ge0$ but have different radii for $t<0$. Expanding and stationary histories have a common past and then split.

![Figure 5. Solid for contraction, dashed for expansion and a horizontal dotted line for rest.](control-fork.svg)

These solutions share material curves and field equations. External drives vanish and space has no boundary. Even the **entire future** from the merger fails to select a unique past.

Within each branch the two marker states retain their distinguishability. Here we compare different coupled solutions. Their drives depend on different geometries when apart, consistent with Theorem 14.

Lean  [Fork.merge](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L558) · [Fork.split](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L549) · [Fork.concrete](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L586) · [Fork.no_history](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L568)

---

## 54　Changing the information split cannot fix branching

**Theorem 18. Causal and separating total scores.** For a score $J(A,B,t)$ on two solutions require only two properties. Identical histories up to that time give zero. Distinct current records give a strictly positive value. Such a score cannot be conserved for every pair in this class.

**Proof.** Take the stationary and expanding solutions. The score vanishes at zero and is positive at any positive time. This argument imposes no decomposition into symmetry and order. Any past readings and their derivatives may be used.

**Missing physical condition.** Put $F(a)=-3V_0a^2P(a,0)$ using (94). Then

$$
F(1+s^4)=3V_0(1+s^6)+\tfrac92 V_0(1+s^4)s^2.
\tag{102}
$$

The force increment divided by the radius increment is unbounded near rest. Pressure lacks the regularity in Theorem 17. This is consistent with uniqueness for Einstein initial data under well-posed matter equations [6].

An extra internal memory would have to explain different readings within a common past. Assigning a retrospective identifier to each complete solution would violate the first property.

Lean  [Fork.obstruction](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L577) · [Fork.virtual_force](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L718) · [Fork.rough](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L725) · [Fork.obstruction_at_rest](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L984)

---

## 55　Three independent spatial periods

On a flat three-torus of unit coordinate periods, use proper time and write

$$
ds^2=-dt^2+\sum_{i=1}^3 a_i(t)^2dx_i^2,\qquad
h_i=\dot a_i/a_i,\quad y_i=a_i^{-1}.
\tag{103}
$$

Write $V=a_1a_2a_3$, $n=1/V$ and $\theta=\sum_i h_i$. Equation (8) gives

$$
J=\operatorname{diag}(h_2h_3,h_3h_1,h_1h_2),
\qquad Q=\sum_{i<j}h_i h_j.
\tag{104}
$$

Use affine material curves in the three inverse periods. In the region $b\ge0,g>0$ take

$$
b=b_0+\sum_i B_i y_i,\qquad
g=g_0+\sum_i G_i y_i .
\tag{105}
$$

The $G_i$ are material coefficients. Vary one period at a time and repeat the two wiring trials to recover slopes. Coupled equations will determine the actual evolving geometry.

Under §41 prepare a marker and use one initial gain to set the same $C_s$ as in the round case. Equation (84) predicts the actual source $M=b+C_s g$. It depends on three scales. Calibration E separately incorporates rates and shear into the total.

Lean  [Rule.b](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L34) · [Rule.g](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L35) · [Periods.periods](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L221) · [Periods.predict](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L163)

---

## 56　Three virtual works and the source power

Set $A_i=B_i+C_s G_i$. At fixed preparation and fixed other periods impose a small relative stretch. Differentiating the reciprocal gives a minus sign, yielding principal pressure $i$,

$$
p_i=-\frac{a_i}{V}\partial_{a_i}M=n y_i A_i .
\tag{106}
$$

This differentiates static calibration data. Now let the system move under its own equations. The initial gain fixes the coefficient throughout, so no extra term from variation of the marker enters,

$$
\dot y_i=-h_i y_i,\qquad
\dot M=-\sum_i A_i h_i y_i=-V\sum_i h_i p_i .
\tag{107}
$$

With source density $\rho=nM$ the volume derivative $\dot V=\theta V$ gives

$$
\dot\rho=-\theta\rho-\sum_i h_i p_i .
\tag{108}
$$

This continuity equation follows from the marker and virtual work. It is used next to propagate the constraint.

Volume alone loses directional information. An infinitesimal stretch balanced by compression at fixed volume still does work when the two pressures differ. Even the marker gain and volume rate together cannot justify replacing the directional sum in (107) by an average pressure.

Lean  [Rule.virtual](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L88) · [Periods.derivative](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L172) · [Periods.work](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L227)

---

## 57　Checking the gravitational constraint once

With no external force use the spatial evolution equations

$$
\dot h_i=-\theta h_i+p_i+\tfrac12(\rho-\sum_jp_j).
\tag{109}
$$

Impose $Q=\rho$ at just one event. Let the constraint defect be $D=Q-\rho$. Differentiating (104) with (109) gives

$$
\dot Q=\sum_i(\theta-h_i)\dot h_i
=-2\theta Q+\theta\rho-\sum_i h_i p_i .
\tag{110}
$$

Subtract (108) to get $\dot D=-2\theta D$. Hence $V^2D$ has zero derivative. It vanishes at the initial event and the volume is positive. This proves the normal constraint throughout. Substitution in the spatial evolution equations gives each Einstein component in the orthonormal frame,

$$
G_{\hat a\hat b}=\operatorname{diag}(nM,p_1,p_2,p_3).
\tag{111}
$$

**Testable restriction.** For $M>0$ there is no event with all $h_i$ zero in this model. Such data violate the normal constraint. The earlier static closed universe has positive spatial curvature. The later static flat torus includes a vacuum term. Neither is obtained by direct substitution in the present vacuum-free flat model.

Lean  [Periods.physical](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L180) · [Periods.pair](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L199) · [Periods.einstein](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L211) · [Periods.no_rest](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L296)

---

## 58　A joint law of directional scales and rates

Put $w=(h_2h_3,h_3h_1,h_1h_2)$. By (8),

$$
v_J=\tfrac25\sum_{i<j}(w_i-w_j)^2 .
\tag{112}
$$

**Theorem 19. Triaxial prediction.** Along a coupled solution of §57 use one marker trial to set $C_s$ and put $M=b+C_s g$. Then

$$
E_\kappa=\sqrt{(\kappa V+M)^2+V^2 v_J}-\kappa V .
\tag{113}
$$

**Proof.** Conservation and marking determine the source above. Constraint propagation gives $Q=M/V>0$. Substitute (112) and the trace into (87) and integrate the homogeneous cell. This gives (113). Squaring and rearranging also gives

$$
(E_\kappa-M)(E_\kappa+M+2\kappa V)=V^2v_J .
\tag{114}
$$

The total is at least the source. Equality requires and suffices for the three products to agree. With positive trace this also requires equal principal rates. The total is finite and positive at every admissible event.

Prediction uses the marker, three rulers and their directional rates. The last term cannot generally be dropped. Predicting unknown future scales additionally requires solving the initial value problem (107) and (109).

Lean  [Periods.forecast](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L254) · [Periods.shear](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L266) · [Recorder.directional](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L417)

---

## 59　Rate of change of the geometric total

Fix the calibration and put $D=\sqrt{(\kappa+Q)^2+v_J}$. Here $Q>0$, so neither the absolute value nor the root has a singular point. Differentiate (87) to get

$$
\dot E_\kappa=\theta E_\kappa+
V\frac{2(\kappa+Q)\dot Q+\dot v_J}{2D}.
\tag{115}
$$

Take $d_i=\dot h_i$ from (109). For cyclic $(i,j,k)$ we have $\dot w_i=d_j h_k+h_j d_k$. By (110) and the constraint,

$$
\dot Q=-\theta Q-\sum_i h_i p_i,
\quad
\dot v_J=\tfrac{12}5(w\cdot\dot w-Q\dot Q/3).
\tag{116}
$$

The right side uses just one marker trial, current scales and rates, and the material parameters. These formulas eliminate accelerations. No zero total power has been imposed.

At equal products the spread and its first derivative vanish. Substitution gives $\dot E_\kappa=-V\sum_i h_ip_i$, equal to source power. In general (115) has an extra directional term. We next verify the existence of coupled solutions where these powers differ.

Lean  [Periods.work](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L227) · [Periods.power](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L311) · [Periods.powered](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L278)

---

## 60　Do these triaxial data have solutions?

**Theorem 20. Local existence and uniqueness.** Take positive initial inverse periods and material readings $b,g$, a marked preparation (78) and the normal constraint initially. A coupled solution exists on an open time interval. Two solutions sharing material, projection and full data at one time agree on the common connected interval.

**Construction.** To the three inverse periods and three principal rates add phases starting at zero with

$$
\dot A_{29}=b(y)+29g(y),\qquad
\dot A_{53}=b(y)+53g(y) .
\tag{117}
$$

Fix $z$ from the initial marker. Equations (106) through (109) and (117) give eight first-order equations. Their right sides are polynomial in these variables and locally Lipschitz on the admissible open set. Local existence gives a solution. Restrict time to keep the positive quantities positive.

Restore the two vectors by (101). Differentiation gives the quantum equations. Marker and source have the values used in the construction. The constraint propagates by §57. Thus the data extend to a dynamical solution.

Conversely, conserved gains fix the same parameter in any admissible solution, giving unique geometry and then unique vectors by Theorem 14. No continuation through zero volume is asserted.

Lean  [Launch.solve](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L482) · [Data.step](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L568) · [Data.match_probe](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L625) · [Periods.history](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L388)

---

## 61　Source and total powers can differ

Take the three-dimensional marker of (92). At time zero use $y=(1,1,1)$ and $h=(1,2,3)$. In (105) choose

$$
b_0=9/10,\quad g_0=1/25,\quad
B=(1,2,3),\quad G_i=B_i/100 .
\tag{118}
$$

The reading is $I=3/8$, giving $b=69/10,g=1/10$ and $M=11$. Principal pressures are $141/100,141/50,423/100$. From $w=(6,3,2)$ we obtain $Q=11$ and $v_J=52/5$. The initial constraint and positivity tests pass. Theorem 20 gives a solution through the event.

**Counterexample 4. Equating the two powers.** Take $\kappa=0$ on this solution. Substitution in (107), (113), (115) and (116) gives

$$
M=11,\qquad E_0=\sqrt{657/5},
\tag{119}
$$

$$
\dot M=-987/50,\qquad
\dot E_0=-61029/(250\sqrt{657/5}).
\tag{120}
$$

Source power is about −19.74 and geometric power about −21.30. The difference has testable magnitude and sign. It comes from changing directional products. An additive energy offset cannot remove it.

Lean  [Launch.initial](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L681) · [Launch.triaxial](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L689) · [Launch.unequal](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L724)

---

## 62　What can one anisotropic event calibrate?

If $v_J>0$, (114) gives $E_\kappa>M$. An independent total reading $E$ would uniquely select the parameter within this response family,

$$
\kappa=\frac{V^2v_J-(E-M)(E+M)}{2V(E-M)} .
\tag{121}
$$

![Figure 6. Percentage excess over the source at left. Total difference in solid and power difference in dashed at right.](control-shear.svg)

With the same initial data as §61, changing only $\kappa$ gives different totals and powers at fixed gain, geometry and dynamics. The horizontal line on the left is the case of zero spread. It cannot identify the parameter.

Computing the total by (87) and substituting into (121) would test algebraic consistency alone. Absolute physical calibration still needs an independent anisotropic trial.

Lean  [Periods.calibrator](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L771) · [Periods.separate](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L791)

---

## 63　From a cell to a continuous field of rulers

Let $L_t(x,v)$ follow the same material point and direction, with local lapse $N_t(x)>0$. Select six directions at time $t$ using the entire length field. Freeze their labels while differentiating and take

$$
r_j(t,x)=\frac1{N_t(x)}
\left.\frac{d}{ds}\log L_s(x,v_j)\right|_{s=t}.
\tag{122}
$$

Require positive differentiable lengths on the selected directions. Reconstruct $H$ and form $J$ by (8). Intrinsic curvature and volume measure follow fixed rules applied to the same spatial field. Neither compactness nor asymptotic flatness is assumed.

At each material point use a marked pair. Let baseline, level spacing and number density depend on the whole ruler field, written $b_t(x),g_t(x),n_t(x)$. Write $i(x)$ for the gain from a qualified recorder at one reference time. Predict

$$
m_t(x)=b_t(x)+(53-24\sqrt{1-2i(x)})g_t(x).
\tag{123}
$$

This is a field of local markers. Transmission and common driving at each point justify (123). Closing all exterior ports may still permit internal exchange. If that disrupts local markers this result cannot be applied directly.

Lean  [Rulers.Survey](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L814) · [Survey.signal](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L848) · [Survey.source](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L851) · [Recorder.identity](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L444)

---

## 64　From recorded gains to a geometric total

Assume source density $n_t$ times the instrument load and impose the normal constraint. Allow a vacuum constant $\Lambda$. Predict the trace, then use measured directional spread,

$$
q_t(x)=\Lambda+\gamma n_t(x)m_t(x),
\qquad \gamma=8\pi G .
\tag{124}
$$

$$
\mathcal E_t(i)=\int
\frac{\sqrt{(\kappa+|q_t|)^2+v_{J_t}}-\kappa}{\gamma}\,dV_t .
\tag{125}
$$

**Theorem 21. Field transfer.** Under §63 at each point, the actual initial record gives $\mathcal E_t(i)=E_\kappa(t)$. On a connected open interval, if every material length in every direction has zero time derivative everywhere, then

$$
E_\kappa(s)=\mathcal E_s(i)=\mathcal E_t(i)=E_\kappa(t).
\tag{126}
$$

**Proof.** Theorems 12 and 14 preserve the gain. Equation (83) identifies each source, so (124) is the actual trace. Equation (125) now equals (87). Zero derivatives fix the entire length field and give zero rates. Curvature, volume and material parameters agree. Any fixed input field gives the middle equality. The outer equalities use actual markers.

Totals take values in the extended nonnegative reals. Equality at infinity gives no finite energy law.

Lean  [Recorder.all_directions](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L448) · [Recorder.fixed_label](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L453) · [Recorder.static](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L466)

---

## 65　Changing the scan and taking spatial limits

**Scanning.** A measurable position map must push the scan measure to the volume measure. Require constant patches to register their level times volume, additivity on disjoint measurable supports and preservation of increasing nonnegative limits. For measurable readings in (125) every such scan gives the same total.

Apply the first two rules to simple functions, then the third to their limits. Repeated visits without reweighting need not preserve coverage. This independence leaves the slicing, observer and calibration choices in place.

**Finiteness.** Write $A=|q_t|$ and set

$$
B=\frac{v_{J_t}}{\kappa+\sqrt{v_{J_t}}},\qquad B=0
\quad(v_{J_t}=0).
\tag{127}
$$

A comparison of squares gives

$$
(A+B)/2\le \gamma\,\varepsilon_\kappa\le A+B .
\tag{128}
$$

For measurable terms the total is finite precisely when each is integrable. At $\kappa=0$ the directional term is the square root of the spread. With positive calibration it approaches spread divided by calibration at weak signals.

This criterion tests actual data. Conditions for local recovery bound travel times at infinity. They supply no spatial decay for the right side of (128).

Lean  [Survey.scan](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L908) · [Survey.finite](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L917) · [Survey.static](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L892)

---

## 66　The same marker with an infinite total

**Counterexample 5. Infinite static cylinder.** Extend the uniform tube of (57) over the entire real line. Use the marker of §49 with cell volume $L=3V_0$ and axial length $L/(4\pi)$. Total source per cell is $L$, density is one, the clock advances and the gain is $3/8$.

Scale both material parameters by the axial virtual stretch, leaving them unchanged under transverse stretch. The axial source derivative is $L$, giving pressure minus one. Both transverse pressures vanish as required by (58).

With $J=\operatorname{diag}(1,0,0)$ the trace is one and the spread is $4/5$. For $\gamma=1,\Lambda=0$ each unit of axial length contributes

$$
4\pi\left(\sqrt{(\kappa+1)^2+4/5}-\kappa\right)>0 .
\tag{129}
$$

Integration over growing intervals diverges. Every scan of §65 gives infinity.

Optical distance to infinity is infinite and all rulers stay fixed. The example allows positive local activity and finite-time history recovery. Excluding escape on the exponential tube still leaves the energy convergence problem.

Lean  [Boundary.axial](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L970) · [Boundary.active](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L977) · [Boundary.cylinder_test](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L1001)

---

## 67　The same marker with zero total

**Counterexample 6. Vacuum cancellation.** Take a static flat three-torus of volume $L$. Use the same marker and readings as above. Scale both material parameters proportionally under a relative virtual stretch of any principal direction. All pressures are minus one. Set $\gamma=1,\Lambda=-1$. The field equations give

$$
\rho+\Lambda=0,\qquad p_i-\Lambda=0 .
\tag{130}
$$

The zero Einstein tensor is compatible with a positive non-vacuum source. All rates vanish. Since $J=0$, density (87) vanishes everywhere and integrates to zero. We still have $I=3/8$, a strictly advancing clock and distinct phase rates.

**Three outcomes.** The same marker can accompany a finite positive round total, an infinite noncompact cylinder total or a zero torus total. Geometry and material response are specified in each case and checked against the field equations. The information scalar alone cannot determine magnitude or strict positivity.

The zero case uses the vacuum term and the chosen energy convention. Counting the non-vacuum source alone gives a positive result here. Such a choice changes the physical quantity and needs its own treatment of directional shear and gravitational vacuum fields.

Lean  [Boundary.fraction](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L958) · [Boundary.torus_test](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockAxes.lean#L1026) · [Direction.run_cost](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L683)

---

## 68　When the geometric readings are operators

The coupled geometries above put mean sources into classical field equations. A separate measurement theorem is available. Let the six directional readings be self-adjoint operators $X_j$ with trace reading $Q$. Using a positive square root and volume amplitude $D$, define

$$
R=\sqrt{\kappa^2\mathbf1+\tfrac16\sum_j X_j^2+2\kappa|Q|},
\quad |Q|=\sqrt{Q^2},
\tag{131}
$$

$$
e=\omega\!\left(D^*(R-\kappa\mathbf1)D\right)/\gamma .
\tag{132}
$$

Use the six-axis calibration and volume conventions of the main operator experiment. Take the spectral root before expectation, preserving correlations and multiplication order. Putting expectations directly into a classical root changes the observable.

**Readout.** Transmit a distinguishable pair on closed chains satisfying (30). Use the conserved positive gain and inverse readout to synthesize the self-adjoint score of (132). Bias inversion eliminates any four-arm load selected at a visit. Two admissible scans recover their respective totals, with equality when the ruler-derived operator data are fixed.

The theorem covers noncommuting measurements and volume weighting. It supplies no dynamical equation for quantum gravity. Field fluctuations, renormalized stresses and backreaction still require a fuller treatment [7,8].

Lean  [Observer.survey](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L741) · [Line.decode](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L655) · [Windows.history](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Reach.lean#L371)

---

## 69　Which inputs can be tested separately?

**Ports and response.** Vary external wiring to check bias closure. Joint response also requires checking squares, the standby cost under cancellation and interference. Measurement costs of clocks and relational time have distinct physical backgrounds [9,10]. Our standby coefficient needs independent measurement. Clock amplitudes are operators in the joint algebra. Recording stamps remain classical parameters.

**Propagation.** Insert a controllable exterior operation and compare interior scores for a new cross-cut commutator. The model requires a causal path when a detectable effect occurs. Lattice speed estimates and thermodynamic limits have broader treatments [11,12]. A serial nearest-neighbor criterion cannot substitute for a field-theoretic propagation theorem.

**Global conditions.** Coverage by an initial slice involves optical geometry and boundary conditions [13,14]. Zero net flux says little about access to infinity. The closed example shows the importance of regular constitutive response even without spatial ends.

**Energy.** Record the calibration and observer conventions separately. Reproducing (87) in an independent work experiment is crucial for physical interpretation. A reproducible algebraic relation cannot substitute for this test.

---

## 70　Scope and refutation criteria

**Local.** Theorem 2 bounds a splitting from two wiring trials. It gives no norm estimate for arbitrary unbounded quantum generators. Quantum speed limits often use other observables and assumptions [15]. Theorem 14 compares existing strong solutions in the unbounded case.

**Feedback.** At fixed geometry both marked states use a common drive. Conversely, their four-arm readings give the same normal source. The chosen marker family has explicit consistency checks. Nonlinear closure for arbitrary entangled inputs would also need operational consistency and no-signaling tests [16].

**Conservation.** Specify the record algebra, preparation class and time domain. A reproducible difference of the sums in a calibrated protocol satisfying the stated conditions would mean that some physical input or measurement model had failed. Applying different coarse grainings to the same input can also break the comparison.

**Generality.** Three issues remain logically distinct. Counterexample 1 tests rates. Examples 2 and 3 test spatial ends and solution uniqueness. Examples 4 through 6 test interpretation, convergence and strict positivity of the total. Omitting time translation and energy conservation as premises supplies none of the missing conditions.

---

## 71　How formal proofs connect the physical steps

**Isolation to history.** The [isolation definition](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L161) contains path coverage and zero bias. The [local bound](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L308) uses clock derivatives, projected causal paths, finite cuts and joint positivity. [Recovery](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L332) also uses the inverse polynomial and the time limit at fixed cutoff. The proofs share local estimates without assuming a global inverse.

**History to source.** An [actual recorder](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L368) first gives lossless transmission. [Laboratory gain](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L547) uses common-drive overlap and the pure-state squared-risk optimum. [Marker persistence](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L229) follows from domain commutation. The [two-way test](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/QuantumRecord.lean#L492) separately relates information to normalized source.

**Source to energy.** The [round](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L402) and [triaxial forecasts](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L417) connect the constraint, material curves and geometric total. The [full static theorem](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L466) includes a [geometric identity at fixed input](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Capture.lean#L453) and a separate identification of the correct input by actual readings.

**Counterexamples.** The [time-resolved check](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L722) covers the generator and every cell. [Loss](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/Throat.lean#L749) additionally checks limits of partial pulses. [Branching](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ClockBranch.lean#L577) tests a logical restriction on causal scores on another family of closed solutions.

---

## 72　Kernel replay results

Thirteen new Lean modules contain **595 named theorems**. In build order the first six have 46, 53, 34, 37, 60 and 74. The next seven have 64, 62, 16, 25, 41, 65 and 18. The [proof index](https://github.com/beiyu252/papers/blob/daf4512e1ce9376d48e16d7795d8c803e8b41108/symmetry-order/verification/CONTROL.proofs.md) gives source, line and axiom report for each. Module names can differ from namespaces.

The [checker](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/check_control.py) runs independent finite tests and compiles three prior supplements and thirteen new modules into a temporary directory, treating warnings as errors. It checks transitive axioms for every named theorem against an allowlist.

The [replay program](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/ControlAudit.lean) reads local compiled files as data and presents declarations to a kernel environment preloaded only with upstream dependencies. Combined coverage is **773 project modules, 18,533 declarations and 12,781 theorem constants**, including auxiliaries. One identical upstream theorem is replayed under a fresh name. The transitive axioms are classical choice, quotient soundness and propositional extensionality.

The [run log](https://github.com/beiyu252/papers/blob/daf4512e1ce9376d48e16d7795d8c803e8b41108/symmetry-order/verification/CONTROL.txt) contains the reports. Named theorems and kernel constants are different counts and cannot be added. The kernel checks formal statements. It cannot certify hypotheses A through E experimentally.

---

## 73　Checking circularity and counterexamples

**Dependency graph.** Extract dependencies from types and proof bodies, traversing generated declarations. Check 105 roots, 3,855 internal reachability pairs and 54 pairs reaching earlier results. Specify another check of 121 required dependencies for 35 critical results. Check 1,630 exclusions in 39 groups. Retest the three previous supplements.

In test copies change ownership, insert an extra axiom, break six proof chains or insert eight forbidden dependencies. All 16 faults were rejected by the relevant checks. This catches disconnected results and specified reversals of dependency. It cannot decide automatically whether a physical postulate restates a conclusion. Section 71 separates hypotheses and definitions for that reason.

**Independent calculations.** The [exact cases](https://github.com/beiyu252/papers/blob/43e792b250b6a40b0dc092dc4326bd4ea5122b41/symmetry-order/verification/control_cases.py) use rational arithmetic and symbolic matrices for 6,282 scalar or matrix-entry checks in 96 groups. They distinguish 105 changed predictions in 16 further groups, including omitted clock costs, ignored interference, deleted directional terms, skipped light travel and a common endpoint assigned to both tubes.

Finite cases check constants, signs and illustrations. Analytic arguments and the corresponding Lean statements carry the claims about all times, infinite dimensions and unbounded space.

---

## 74　Reproduction and figures

Start in the repository verification directory. Use Lean 4.24.0 and the locked mathematics library. On a first run install the Python requirements and build the main library. Run the following there.

```sh
python -m pip install -r requirements.txt
cd formal
lake exe cache get
lake build SymmetryOrder
cd ..
python check_control.py --lean
```

The [verification guide](https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/README.en.md) describes the environment and checks. Omitting the Lean flag runs only finite tests and source inventory. Compilation and replay are still needed. The last line of the recorded run should report complete success.

```sh
python control_plot.py --check
node check_control.mjs
python check_control_editions.py --pdf
```

The [plot program](https://github.com/beiyu252/papers/blob/daf4512e1ce9376d48e16d7795d8c803e8b41108/symmetry-order/verification/control_plot.py) generates all six figures from formulas. Download the [interactive experiment](https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/control.html) to vary clocks, marker and calibration offline. The [page tests](https://github.com/beiyu252/papers/blob/daf4512e1ce9376d48e16d7795d8c803e8b41108/symmetry-order/verification/check_control.mjs) check its formulas. The [edition audit](https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/check_control_editions.py) checks bilingual equations, source links, figures and released files. The last test also requires PyMuPDF.

When reproducing a counterexample check which assumptions it meets and which it fails. In particular distinguish the left limit in (71) from ordinary finite-time evolution.

---

## 75　Returning to the three questions

**Can one quantity measure symmetry and order?** Yes, within a specified prediction experiment. Both use improvement in mean squared risk. The four arms change their shares. Conservation depends on how the full dynamics acts on accessible scores. This gives no unique value independent of preparation, observation and scale.

**Does isolation bound interactions and recover history?** Theorem 12 gives a positive answer under specified response, propagation and radial coverage conditions. Theorem 10 gives the sharp spatial criterion for a class of serial protocols. Bias closure alone is insufficient. Histories including geometry require adequate uniqueness of matter evolution even in closed space. Theorem 18 proves an obstruction.

**How can the sum predict energy?** Equation (83) converts marked gains into a source. Equations (89), (113) and (125) give totals for closed round space, triaxial tori and ruler fields. Equation (126) covers static geometry. Directional power also needs virtual work and spatial equations. No time translation or energy conservation has been presumed.

Conservation alone cannot select a unique energy response, guarantee integrability or rule out zero. Each theorem has explicit physical premises and identifiable failure conditions.

---

## References　Geometry and energy

Section 30 uses a product spacetime and §39 uses mean-square estimation. The last two references concern boundary and reference choices in gravitational energy. Equation (87) is the measurement convention proposed here.

**[1]** B. Bertotti. Uniform Electromagnetic Field in the Theory of General Relativity. *Physical Review* **116**, 1331–1333 (1959). [DOI](https://doi.org/10.1103/physrev.116.1331)

**[2]** S. Personick. Application of quantum estimation theory to analog communication over quantum channels. *IEEE Transactions on Information Theory* **17**, 240–246 (1971). [DOI](https://doi.org/10.1109/tit.1971.1054643)

**[3]** László B. Szabados. Quasi-Local Energy-Momentum and Angular Momentum in General Relativity. *Living Reviews in Relativity* **12**, 4 (2009). [DOI](https://doi.org/10.12942/lrr-2009-4)

**[4]** J. David Brown, James W. York. Quasilocal energy and conserved charges derived from the gravitational action. *Physical Review D* **47**, 1407–1419 (1993). [DOI](https://doi.org/10.1103/physrevd.47.1407)

---

## References　Initial data and backreaction

The first two works give background on low regularity and the gravitational initial value problem. The next two concern stochastic gravity and quantum fields in curved spacetime. Our checks cover specified mean stresses and operator readings.

**[5]** John D. Norton. The Dome: An Unexpectedly Simple Failure of Determinism. *Philosophy of Science* **75**, 786–798 (2008). [DOI](https://doi.org/10.1086/594524)

**[6]** Yvonne Choquet-Bruhat, Robert Geroch. Global aspects of the Cauchy problem in general relativity. *Communications in Mathematical Physics* **14**, 329–335 (1969). [DOI](https://doi.org/10.1007/bf01645389)

**[7]** Bei Lok Hu, Enric Verdaguer. Stochastic Gravity: Theory and Applications. *Living Reviews in Relativity* **11**, 3 (2008). [DOI](https://doi.org/10.12942/lrr-2008-3)

**[8]** Stefan Hollands, Robert M. Wald. Quantum fields in curved spacetime. *Physics Reports* **574**, 1–35 (2015). [DOI](https://doi.org/10.1016/j.physrep.2015.02.001)

---

## References　Clocks and propagation

Clock costs and travel times are distinct measurements. Our cut estimates concern serial reflection gates, including inverse readout. The equivalence in §26 applies to the specified protocols.

**[9]** H. Salecker, E. P. Wigner. Quantum Limitations of the Measurement of Space-Time Distances. *Physical Review* **109**, 571–577 (1958). [DOI](https://doi.org/10.1103/physrev.109.571)

**[10]** Don N. Page, William K. Wootters. Evolution without evolution: Dynamics described by stationary observables. *Physical Review D* **27**, 2885–2892 (1983). [DOI](https://doi.org/10.1103/physrevd.27.2885)

**[11]** Elliott H. Lieb, Derek W. Robinson. The finite group velocity of quantum spin systems. *Communications in Mathematical Physics* **28**, 251–257 (1972). [DOI](https://doi.org/10.1007/bf01645779)

**[12]** Bruno Nachtergaele, Anna Vershynina, Valentin Zagrebnov. Lieb-Robinson bounds and existence of the thermodynamic limit for a class of irreversible quantum dynamics. *Entropy and the Quantum II, Contemporary Mathematics* **552**, 161–175 (2011). [DOI](https://doi.org/10.1090/conm/552/10916)

---

## References　Causality and speed bounds

These works treat static geometry, choices of dynamics without global hyperbolicity, quantum speed limits and no-signaling. They provide background. The present isolation condition, responses and counterexamples are specified or derived in the text.

**[13]** Miguel Sánchez. On the geometry of static spacetimes. *Nonlinear Analysis: Theory, Methods & Applications* **63**, e455–e463 (2005). [DOI](https://doi.org/10.1016/j.na.2004.09.009)

**[14]** Akihiro Ishibashi, Robert M Wald. Dynamics in non-globally-hyperbolic static spacetimes: II. General analysis of prescriptions for dynamics. *Classical and Quantum Gravity* **20**, 3815–3826 (2003). [DOI](https://doi.org/10.1088/0264-9381/20/16/318)

**[15]** Sebastian Deffner, Steve Campbell. Quantum speed limits: from Heisenberg’s uncertainty principle to optimal quantum control. *Journal of Physics A: Mathematical and Theoretical* **50**, 453001 (2017). [DOI](https://doi.org/10.1088/1751-8121/aa86c6)

**[16]** Christoph Simon, Vladimír Bužek, Nicolas Gisin. No-Signaling Condition and Quantum Dynamics. *Physical Review Letters* **87**, 170405 (2001). [DOI](https://doi.org/10.1103/physrevlett.87.170405)
