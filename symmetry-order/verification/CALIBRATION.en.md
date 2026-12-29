# Reference clocks, spatial limits and gravitational energy

**From identifiable histories to measurable power**

Preprint　·　Symmetry–order conservation, calibration supplement 5.5　·　29 December 2026

**Abstract.** Two clocks under common feedback can remain distinct yet become increasingly hard to tell apart. Three co-driven references yield a continuous, conserved reading separating their histories. We encode it in quantum marks and receive it on an infinite array. Uniform tightness of detector weights exactly characterizes immunity to a class of receding signals.

A doubling test fixes the remaining force parameter. With material and normal constraints, the gain predicts static conservation and a directional law. Closed solutions with identical scales, rates and gains can have opposite powers. Slicing still matters.

[Paper](https://github.com/beiyu252/papers/blob/main/symmetry-order/paper.en.md)　[Network supplement](https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/NETWORK.en.md)　[Proofs](https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/CALIBRATION.proofs.md)　[Lab](https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/calibration.html)

---

## 1　Three obstacles to a physical prediction

Three examples in the [network supplement](https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/NETWORK.en.md) pose different problems.

**Merging histories.** Without a current response law two smooth gravitational histories can agree on a whole interval. Common interference feedback restores uniqueness. Distinct solutions may still approach each other arbitrarily closely. Can a continuous comparison based on current readings retain their difference?

**Remote flashes.** Each fixed station eventually goes quiet, while successively more distant stations can keep seeing a signal. Which limit reaches a physical receiver?

**Energy calibration.** Balances with the same normal calibration can assign different work to shear. Can another local test select a balance? What permits inference of the total and its rate from the measured gains?

Each answer has its own premises. Time-translation symmetry, energy conservation and asymptotic flatness are left open.

Lean  [Moving.loss](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SmoothLoss.lean#L165) · [Lattice.nonuniform](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FarNoise.lean#L254) · [Needle.reference_matters](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L193)

---

## 2　Measurements and the system boundary

Use $c=\hbar=1$ and signature $(-,+,+,+)$. In the energy models also set $8\pi G=1$ and $\Lambda=0$. Rest means every directional length at the same material label is constant.

**Isolation.** Set external drives to zero and exclude entry into finite regions from spatial ends in finite time. Local loads include the quantum apparatus, controller, clock and interference terms. The same stress source contributes to the geometry equations.

**Three additional tests.** Drive the references with the same response equation. Transport reception weights only along reachable paths. Double both loads on the balance and measure the direction again. Each test can fail independently.

These proposals can be falsified. Closing the ports does not establish them. Quantum readings use specified operator algebras. Gravity uses explicit classical metrics and source responses.

Lean  [Elastic.local_rate](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ElasticClock.lean#L183) · [Array.history](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L658) · [Rig.strength](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/DriftingArray.lean#L203) · [Family.measured](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L129)

---

## 3　Two readings at one material rod

Use the doubly infinite cylinder of the network supplement with unit two-sphere sections. In the calibrated axial material coordinate $\xi$ the metric, lapse and carrier density are

$$
\begin{aligned}
ds^2&=-N^2dt^2+d\xi^2+d\Omega^2,\\
N^2&=1+(\xi-z(t))^2,\quad n=N^{-4}.
\end{aligned}
\tag{1}
$$

The stress and curvature equations of §§56–60 of that supplement yield these fields. At one rod measure the axial gradient of number density and the current $j$. Then

$$
\xi+\frac{\partial_\xi n}{4n^{3/2}}=z(t),\qquad
j/n=\dot z(t).
\tag{2}
$$

Differentiation gives the first formula. The second uses continuity of carrier number and the causal speed bound to exclude a spatially constant residual current. A single station therefore supplies position and velocity.

Use a fixed material ruler to express signed position as real phase in unit length. Keep the turn count, allowing excursions over any number of periods.

Lean  [Meridian.shape](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LineField.lean#L83) · [LineField.local_phase](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LineField.lean#L167) · [Carriers.velocity](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L78) · [Carriers.identifies](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L98)

---

## 4　A testable common drive

**Proposal R. Co-driven references.** Require the two positions compared and three reference positions to follow the same two-port law. Outputs are positive and sum to one. The position response is their difference and obeys

$$
\dot z=F(t,z),\quad F(t,z)=A(t)+B(t)\cos z+C(t)\sin z.
\tag{3}
$$

Each port comes from a quadratic form in two real arm amplitudes, including a cross term. Expanding half-angle squares gives (3). The coefficients may change with time.

Let $k_t(z)=\partial_z F(t,z)/2$. Two shifted readings give

$$
k_t(z)=\frac{F(t,z+\pi/2)-F(t,z-\pi/2)}4,\quad |k_t(z)|<\tfrac12.
\tag{4}
$$

We study realized differentiable trajectories. References can be repeat calibrations of the response equation. Installing five physical devices in one spacetime requires another check of their combined stress.

Lean  [Port.phase](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L34) · [Drive.shift](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L59) · [harmonic](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhaseChord.lean#L38) · [small](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhaseChord.lean#L26)

---

## 5　Evolution of a half-angle sine

For two trajectories $x,y$ obeying (3) define the signed half-chord

$$
h(x,y)=\sin((x-y)/2).
\tag{5}
$$

**Lemma 1. Multiplicative evolution.** Under the common drive,

$$
\frac{d}{dt}h(x,y)=[k_t(x)+k_t(y)]h(x,y).
\tag{6}
$$

**Proof.** At a fixed time put $m=(x+y)/2,\ d=(x-y)/2$. The addition formulas give

$$
\begin{aligned}
(F(t,x)-F(t,y))/2&=(-B\sin m+C\cos m)\sin d,\\
k_t(x)+k_t(y)&=(-B\sin m+C\cos m)\cos d .
\end{aligned}
\tag{7}
$$

Multiplying the first expression by $\cos d$ gives the time derivative. Multiplying the second by $\sin d$ gives the same result.

No division by the chord occurs. Zero chord causes no algebraic singularity. The constant term $A$ cancels between trajectories. The argument compares responses at the same time only.

Lean  [chord](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhaseChord.lean#L30) · [rate_bound](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhaseChord.lean#L34) · [identity](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhaseChord.lean#L51) · [change](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhaseChord.lean#L70)

---

## 6　How much can separation shrink?

**Theorem 2. Separation in finite time.** Write $h_t=h(x(t),y(t))$. At any two times,

$$
e^{-|t-s|}|h_s|\le |h_t|\le e^{|t-s|}|h_s| .
\tag{8}
$$

**Proof.** The coefficient in (6) has magnitude at most one. Apply Grönwall's inequality forward against the zero solution. Reverse time using $-t$. The coefficient changes sign with the same bound. Interchanging times gives the lower estimate.

An initially nonzero chord stays nonzero at each finite time. This uses neither conserved energy nor a time-independent drive. The lower bound deteriorates with elapsed time.

The real positions also preserve strict order. A reversal would require equality at an intermediate time by continuity. The two-sided estimate in Theorem 33 of the network supplement then forces identical histories, contradicting the earlier strict order.

Lean  [bound](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhaseChord.lean#L80) · [persistent](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhaseChord.lean#L109) · [ordered](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhaseChord.lean#L117) · [turns](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhaseChord.lean#L135)

---

## 7　Why keep a turn count?

Different material positions separated by a turn give the same periodic readings. The differential equation respects the same translation. If $x$ solves (3), so does $x+2\pi$.

**Lemma 3. The turn threshold is preserved.** One can determine at any instant whether the separation is less than one turn,

$$
|x(s)-y(s)|<2\pi\quad\Longleftrightarrow\quad
|x(t)-y(t)|<2\pi .
\tag{9}
$$

**Proof.** The left side amounts to two strict inequalities,

$$
x(s)<y(s)+2\pi,\qquad y(s)<x(s)+2\pi.
\tag{10}
$$

Apply order preservation from §6 to each pair of trajectories. Interchange the times for the converse. Equality at the boundary persists by uniqueness of the translated trajectory.

One can thus compare the signed position rulers now and apply a separate one-turn threshold. This comparison uses present positions without consulting a stored path.

Lean  [ordered](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhaseChord.lean#L117) · [next](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhaseChord.lean#L129) · [turns](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhaseChord.lean#L135) · [nearby](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhaseChord.lean#L142)

---

## 8　Using three reference positions

Choose three reference trajectories with the same drive. Denote their current positions by $a,b,c$. At initial calibration check

$$
h(a,b)h(a,c)h(b,c)\ne0.
\tag{11}
$$

Theorem 2 preserves this condition. For a test position $x$ combine simultaneous chord measurements into two real amplitudes,

$$
X_x=h(x,a)h(b,c),\qquad
Y_x=h(x,b)h(a,c).
\tag{12}
$$

**Operational meaning.** Each product includes the test position and each reference exactly once. An individual arm can vanish. We next prove that simultaneous zeros are impossible. A common phase convention fixes amplitude signs.

This construction is related to phase cross-ratio invariants under common sinusoidal driving [1–3]. Normalizing both amplitudes together retains orientation and avoids division by one potentially vanishing arm.

Lean  [Reference](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ChordDetector.lean#L33) · [Standards](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L39) · [Standards.frame](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L53) · [Reference.X](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ChordDetector.lean#L44)

---

## 9　The two amplitudes cannot vanish together

Expanding the half-angle sine gives an identity for any four positions,

$$
h(x,a)h(y,b)-h(y,a)h(x,b)=h(x,y)h(a,b).
\tag{13}
$$

**Lemma 4. Nondegeneracy.** For every real $x$ condition (11) gives

$$
R_x=\sqrt{X_x^2+Y_x^2}>0 .
\tag{14}
$$

**Proof.** Use (13) to compute the determinant

$$
X_xY_y-X_yY_x=h(x,y)h(a,b)h(b,c)h(a,c).
\tag{15}
$$

Choose $y=x+\pi$. The first factor is minus one, and every other factor is nonzero. If $R_x=0$ the left side must vanish, a contradiction.

Only positivity at individual trials has been established. A degenerating reference triple may lead to arbitrarily small denominators. Rescaling a small signal to unit length may demand increasing instrument precision.

Lean  [square](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ChordDetector.lean#L24) · [Reference.area](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ChordDetector.lean#L51) · [Reference.positive](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ChordDetector.lean#L57) · [Reference.live](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ChordDetector.lean#L70)

---

## 10　Removing common amplification

Evolve $x,a,b,c$ with the common drive. Write

$$
K_x=k_t(x)+k_t(a)+k_t(b)+k_t(c).
\tag{16}
$$

**Lemma 5. Common rate.** The chord equation and product rule give

$$
\dot X_x=K_x X_x,\qquad
\dot Y_x=K_x Y_x,\qquad
\dot R_x=K_x R_x .
\tag{17}
$$

Each product uses every position once, which gives the first two identities. Differentiate $R_x^2$ and use Lemma 4 for the last one.

**Corollary 6. Invariant direction.** Differentiate both quotients. The first numerator is $K_x X_x R_x-X_x K_x R_x=0$. The second cancels in the same way. Hence

$$
u(x)=R_x^{-1}(X_x,Y_x),\qquad \dot u(x)=0.
\tag{18}
$$

Four of the five current positions determine this reading. Normalization uses the current reference positions throughout, without substituting values saved at calibration.

Lean  [Standards.factor](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L61) · [Standards.first_arm](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L64) · [Standards.second_arm](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L71) · [normalized](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L23)

---

## 11　A dark port with a one-turn threshold

For the two real unit vectors $u(x),u(y)$ measure squared differences and sums,

$$
D(x,y)=\frac{\|u(x)-u(y)\|^2}{4},\qquad
L(x,y)=\frac{\|u(x)+u(y)\|^2}{4}.
\tag{19}
$$

The parallelogram identity makes these nonnegative readings sum to one. Use the material rulers for the one-turn test of real position difference.

**Definition 1. Reference contrast.**

$$
d(x,y)=\begin{cases}D(x,y),&|x-y|<2\pi,\\1,&|x-y|\ge2\pi.\end{cases}
\tag{20}
$$

**Proposition 7. Continuous junction.** Contrast is continuous for each fixed nondegenerate reference triple.

**Proof.** Lemma 4 keeps both denominators nonzero. At a separation of one turn both half-angle sines reverse sign. Thus $u(x)=-u(y)$ and the dark-port reading already equals one. The pieces agree along the entire boundary.

Lean  [Reference.unit](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ChordDetector.lean#L72) · [Reference.counts](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ChordDetector.lean#L79) · [Reference.spin](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ChordDetector.lean#L99) · [Reference.stable](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ChordDetector.lean#L149)

---

## 12　Continuous conservation and separation

**Theorem 8. Reference comparison.** Take two differentiable histories under a common drive with references satisfying (11). Contrast (20) is symmetric, lies between zero and one and satisfies

$$
d_s=d_t,\qquad d_s=0\ \Longleftrightarrow\ x=y\ \text{on }\mathbb R.
\tag{21}
$$

**Proof.** Lemma 3 preserves the branch of the threshold test. At or beyond the threshold both readings equal one. Otherwise Corollary 6 fixes both directions, preserving the length of their difference. Symmetry and bounds follow from (19).

A zero is inside the threshold. The unit vectors coincide, so (15) vanishes. Three nonzero reference factors force zero chord. Within $|x-y|<2\pi$ the real positions must coincide. Two-sided uniqueness gives equality throughout. The converse is immediate.

Lean  [Reference.separates](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ChordDetector.lean#L130) · [Standards.outputs](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L78) · [Standards.conserved](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L92) · [Standards.equal](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L104)

---

## 13　Resolving the line at a single rod

In two gravitational fields of §3 check (2) with density and current. Each history needs the feedback law at only one fixed station. The stations may differ. The reference triple shares the drive.

**Theorem 9. Field equivalence test.** Compute signed positions by (2) at any two stations and apply (20). The result is independent of stations and comparison time. At a common station,

$$
d=0\quad\Longleftrightarrow\quad
(N,N_\xi,N_{\xi\xi},n,j)_1=(N,N_\xi,N_{\xi\xi},n,j)_2
\tag{22}
$$

as functions over the full spacetime.

**Proof.** Position reconstruction eliminates the station. Theorem 8 gives equality of the entire position histories. Differentiate to recover equal velocities. Equations (1), (2) and spatial derivatives reconstruct every listed field. Equal densities and gradients give the converse.

The criterion makes no claim about additional microscopic degrees of freedom.

Lean  [Standards.local_comparison](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L122) · [Standards.entire](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L127) · [Standards.physical](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L132) · [Carriers.all_times](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L130)

---

## 14　Counterexample 1. Closing trajectories

Take port outputs $1/2\pm\sin z/4$. Both are positive. Thus $\dot z=\sin z/2$. For initial parameter $k>0$ consider

$$
z_k(t)=2\arctan(k e^{t/2}).
\tag{23}
$$

Write $r=k e^{t/2}$. We obtain

$$
\dot z_k=\frac{r}{1+r^2}=\tfrac12\sin z_k .
\tag{24}
$$

The trajectories $z_1,z_2$ are distinct at every finite time but both approach $\pi$. Their real separation therefore vanishes in the limit.

**Proposition 10. Two-position obstruction.** Suppose a time-independent function $f(x,y)$ is continuous at $(\pi,\pi)$ with value zero and $f(z_1(t),z_2(t))$ is constant. Then its value on these distinct histories is always zero.

**Proof.** Take the limit at positive infinity using continuity, then use uniqueness of the limit of a constant function. Continuity at just one point suffices.

Lean  [Closing.read](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosingClocks.lean#L25) · [Closing.flow](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosingClocks.lean#L58) · [Closing.separate](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosingClocks.lean#L81) · [Closing.approaching](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosingClocks.lean#L87)

---

## 15　The same pair with three references

Take $a=0,\ b=\pi,\ c=z_1$. The first two are constant solutions. At every finite time all three reference chords are nonzero. Substitute in (12) and normalize by the positive length,

$$
u(z_k)=\frac{(k,1)}{\sqrt{1+k^2}},\qquad
d(z_1,z_2)=\tfrac12(1-3/\sqrt{10}).
\tag{25}
$$

![Figure 1. The phases approach each other under common feedback. At right compare the shrinking gap with ten times the reference contrast.](calibration-phase.svg)

Equation (25) is consistent with Proposition 10. The reading also depends on the current references. As $t$ increases the third standard approaches the second. The signal used in normalization weakens.

Lean  [Closing.obstruction](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosingClocks.lean#L100) · [Closing.references](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosingClocks.lean#L107) · [Closing.comparison](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosingClocks.lean#L127) · [Closing.instability](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosingClocks.lean#L137)

---

## 16　Continuity does not guarantee uniform precision

**Corollary 11. No uniform tolerance.** There exists a fixed $\epsilon>0$ such that for every $\delta>0$ some finite time $t$ satisfies

$$
|z_1(t)-z_2(t)|<\delta,\qquad
d_t(z_1(t),z_2(t))\ge\epsilon .
\tag{26}
$$

**Proof.** Use the positive constant in (25) for $\epsilon$. Equation (23) gives a phase gap tending to zero. The required time follows from the definition of convergence.

There is no single error threshold valid for all realized frames. Each fixed frame still satisfies Proposition 7. A common lower bound on signal denominators would exclude late stages of this example. It would require further assumptions about sensitivity and resources.

In what follows exact identities are distinct from finite-precision readouts. Identifiability alone gives no repetition count for an experiment.

Lean  [Reference.stable](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ChordDetector.lean#L149) · [Closing.closer](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosingClocks.lean#L95) · [Closing.instability](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosingClocks.lean#L137)

---

## 17　Logical dependencies of the comparison

**Source of the response.** Equation (3) is an independently testable constitutive relation at the ports, allowing time-dependent drives. It has no balance, energy or quantum gain input. Different drives can already defeat the cancellation in (6).

**Do the standards store a past?** Equation (12) uses current rulers and references. Equation (20) adds the turn test. Common drive and initial nondegeneracy can be checked separately. Preservation of a difference follows from response measurements and dynamics.

**Why quantum marks?** The dimensionless comparison $d$ concerns two fields. It has yet to specify how much information reaches one station. We next encode it in two preparations and optimize scores on an accessible operator algebra before transmitting the result.

Lean  [Carriers.identifies](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L98) · [Standards.entire](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L127) · [Standards.physical](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L132) · [Standards.detectable](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L109)

---

## 18　Two gains in one unit

Use two equiprobable preparations $\rho,\sigma$ for labels $+1,-1$. For self-adjoint score $B$ define signal and quadratic cost by

$$
\ell(B)=(\rho-\sigma)(B)/2,\quad Q(B)=(\rho+\sigma)(B^2)/2 .
\tag{27}
$$

With nonnegative joint cost $m$ the gain on two arms is

$$
F_m(B,C)=[2\ell(B)-Q(B)-m Q(C)]/2 .
\tag{28}
$$

**Definition 2. Symmetry and order.** Symmetry information $S$ is the optimum on equal scores at mirror labels with $B=C$. Order information $O$ is the infimum over these baselines of the best improvement by unrestricted correction.

The optimizations are separate, both measuring improvement in mean squared error. Corrections cover the entire score space. By Theorem 2 of the network supplement,

$$
S+O=I=\tfrac12\sup_B[2\ell(B)-Q(B)] .
\tag{29}
$$

This identity holds at one time. Conservation across times still requires proof.

Lean  [Hybrid.gain](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L47) · [Hybrid.split](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L81) · [Hybrid.amount](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L77) · [Family.measured](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L129)

---

## 19　Apparatus, controller and clock in the cost

Denote squared amplitude by $[a]=a^*a$. Let $d_0,c_0,k_0$ be apparatus, controller and clock amplitudes, $U$ the working reflection and $u\ge0$ a standby parameter. The operating circuit measures

$$
T=[d_0]+[c_0+Uk_0]+u(u+2)[Uk_0].
\tag{30}
$$

The combined square includes two cross products. Geometry and circuit together give the cost in the contact state $\omega$,

$$
m=\omega[(X+\lambda T+\alpha\mathbf1)^2]+R,\qquad R\ge0.
\tag{31}
$$

Here $X$ is a self-adjoint geometric reading and $R$ an independent dispersion. One can use the normal trace $X=q\mathbf1$ and directional dispersion $R=v$. Settings may select linear combinations of arm readings.

Expectations and responses to virtual extensions give model densities and stresses. The quadratic cost also retains fluctuations. Replacing arms by independent classical means can change it.

Lean  [Meter.sum_channels](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L195) · [Meter.coherent](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L74) · [Family.price](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L122) · [Family.nn](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L126)

---

## 20　Preparing two rays from the dark reading

Take the common vector $Z$ from (99) of the network supplement and local modes $e_0,e_1$. These form an orthonormal triple. With $d$ the current contrast, prepare two rays in a shared phase convention,

$$
\psi_i=\sqrt{1-d/2}\,Z+\sqrt{d/2}\,e_i,\qquad i=0,1.
\tag{32}
$$

**Proposition 12. Marker weight.** For the projection $P$ along $Z$,

$$
P\psi_0=P\psi_1,\quad
p=\|P\psi_i\|^2=\langle\psi_0,\psi_1\rangle=1-d/2.
\tag{33}
$$

Expand the inner product. The residual vectors are orthogonal. This preparation fixes the relative overlap as a nonnegative real number, avoiding a sign inference from magnitude.

Both endpoints are allowed. For $d=0$ the preparations coincide. At $d=1$ each ray has half its weight on the common mode. Even at saturation the rays overlap.

Lean  [encode](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockCode.lean#L24) · [fraction](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockCode.lean#L32) · [PairSource.common](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/WeightedMarker.lean#L47) · [PairSource.marked](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/WeightedMarker.lean#L55)

---

## 21　Access to an optimal score

**Theorem 13. Access at the interface.** Write $P_i$ for the rank-one projections along $\psi_i$. The lattice algebra contains the optimal score $B_*=P_0-P_1$. The accessible sum of the gains is

$$
I=F(d)=\tfrac12(1-p^2)=d/2-d^2/8.
\tag{34}
$$

**Proof.** Set $C_i=|\psi_i\rangle\langle e_0|$. The lattice algebra contains columns for the local modes and the common vector, the latter by norm convergence of finite truncations. Thus $C_i$ belongs to the lattice algebra. So do both projections,

$$
P_i=C_i C_i^* .
\tag{35}
$$

The difference implements an optimum of the full experiment. Apply the quadratic loss result in Lemma 46 of the network supplement and insert the marker weight.

This converts history contrast into a measurable gain. Here the one-variable $F(d)$ denotes the encoding function, distinct from the two-argument drive response.

Lean  [PairSource.column](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/WeightedMarker.lean#L67) · [PairSource.accessible](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/WeightedMarker.lean#L72) · [PairSource.information](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/WeightedMarker.lean#L82) · [Port.implement](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L159)

---

## 22　Error in the quantum code

**Lemma 14. Two-sided error bounds.** For $0\le x,y\le1$,

$$
\frac{|x-y|}4\le |F(x)-F(y)|\le\frac{|x-y|}2 .
\tag{36}
$$

Indeed the difference is $(x-y)(4-x-y)/8$ with the second factor between two and four. With $F(0)=0,F(1)=3/8$ we get

$$
d/4\le I\le3/8,\qquad d=2(1-\sqrt{1-2I}).
\tag{37}
$$

A quantum information error $\delta$ entails a contrast error of at most $4\delta$. This compares two valid readings within the encoding range.

**Scope.** This bound does not extend to raw phases in §16. The conversion from phases to contrast still uses the normalized frame of references. Lemma 14 controls only the conversion between contrast and quantum gain.

Lean  [modulus](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockCode.lean#L38) · [nonnegative](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockCode.lean#L49) · [Trial.observed](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockCode.lean#L77) · [Trial.identifies](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockCode.lean#L83)

---

## 23　Source spectroscopy on two levels

Use four-arm marking and two separately measured parameters $b\ge0,g>0$. Equations (175)–(177) of the network supplement give the levels of $P$ and its complement as $b+29g,b+53g$. Both rays yield

$$
M=p(b+29g)+(1-p)(b+53g)=b+(29+12d)g .
\tag{38}
$$

![Figure 2. Common probability and total gain at left. Normalized source at right with the midpoint at contrast one half.](calibration-code.svg)

The attainable interval is $[b+29g,b+41g]$. Positivity follows from the specific levels. An absent apparatus or a material outside this calibration has no such guaranteed lower bound.

Lean  [PairSource.normal](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/WeightedMarker.lean#L90) · [Trial.load](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockCode.lean#L101) · [Trial.spectroscopy](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockEnergy.lean#L48) · [Trial.strict](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockEnergy.lean#L52)

---

## 24　From identifiable fields to conserved gain

**Theorem 15. Conservation of co-driven marks.** Under Theorem 8 prepare (32) separately at any two times. Allow different operating levels and scoring costs. The full marking trials give

$$
S_s+O_s=F(d_s)=F(d_t)=S_t+O_t.
\tag{39}
$$

Each sum is strictly positive exactly when the histories differ.

**Proof.** Use all four sensing arms in (31). Optimizing as in (29) gives Theorem 13. The middle equality is conservation of geometric contrast from the local response. Lemma 14 and Theorem 8 settle the zero test.

Eliminate the later contrast for an independent prediction,

$$
M_t=b_t+(53-24\sqrt{1-2(S_s+O_s)})g_t .
\tag{40}
$$

This compares two preparations. Transport of a single preparation on the realized network still needs checking.

Lean  [Trial.observed](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockCode.lean#L77) · [Trial.identifies](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockCode.lean#L83) · [Trial.conserved](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockCode.lean#L96) · [Trial.transfer](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockCode.lean#L106)

---

## 25　Distinct roles of mark and supply

On one selected geometry use the realized pulse array of §§81–84 of the network supplement. Let $n,j$ index step and link, and $i=0,1$ select the supply. Feed both marks being compared through the same realized channel.

**Theorem 16. Full terminal readout.** For each lattice entrance and setting,

$$
I_{inj}(t)=F(d_t)=F(d_0).
\tag{41}
$$

**Proof.** Pullback on the network is invertible and preserves squares. Both marks have the same geometric label. Proposition 12 and Theorem 13 remove the entrance restriction. Finish with Theorem 15.

**Physical boundary.** The supply helps determine pulses and spacetime response. Marks interrogate this realized channel. Replacing the supply by marks with different weights requires recomputing the source and checking the field equations. Equation (41) alone does not establish that substitution.

Lean  [Instrument.complete](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SelfConsistent.lean#L84) · [Trial.receives](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockTerminal.lean#L32) · [Trial.intact](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockTerminal.lean#L42) · [Trial.universal](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockEnergy.lean#L65)

---

## 26　What does a zero reading exclude?

**Theorem 17. Terminal zero test.** On the fields in Theorem 9 use one reference triple to prepare (32) and transmit on one channel. At any time, step and link the terminal sum vanishes exactly when all five fields in (22) agree throughout spacetime.

**Proof.** By (41) and Lemma 14,

$$
I_{inj}(t)=0\ \Longleftrightarrow\ d_t=0 .
\tag{42}
$$

Measure twice at one material rod and apply Theorem 9. Any choice of rod gives the same answer.

**Corollary 18. Source transfer.** Inserting a terminal sum in (40) recovers the marked source at any admissible later levels,

$$
M_t=b_t+\left(53-24\sqrt{1-2I_{inj}(s)}\right)g_t.
\tag{43}
$$

This result uses geometric history, quantum preparation and reception together. We connect the source to field equations after §39.

Lean  [Standards.prepare](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BulkLaw.lean#L26) · [Standards.measured](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BulkLaw.lean#L28) · [Standards.complete](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BulkLaw.lean#L33) · [Trial.transports](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockEnergy.lean#L60)

---

## 27　Pointwise limits and a moving flash

**Proposition 19. Spatial limits of the shares.** Fix the trial histories and references. Write $I=F(d_0)$. With the four-arm fluctuation cost $m_{nj}$ at a contact,

$$
S_{nj}=\frac{I}{1+m_{nj}},\qquad O_{nj}=\frac{I m_{nj}}{1+m_{nj}}.
\tag{44}
$$

As in Theorem 52 of the network supplement, equal labels give the full gain in the mirror experiment. Both shares of the original supply trial scale by $I/(3/8)$. Thus at each fixed site the eventual pair is $(I,0)$. But along

$$
n=2l+2,\qquad j=2^n,\qquad l\to\infty,
\tag{45}
$$

the pair tends to $(0,I)$. For $I>0$ spatial convergence is nonuniform.

Even changing preparation times and levels at every step preserves the sum in (44) for fixed trial histories and references. A reception limit calls for a sampling rule.

Lean  [Trial.factors](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockTerminal.lean#L46) · [Trial.spatial](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockTerminal.lean#L68) · [Trial.interval](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockScanner.lean#L53) · [Trial.off](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockScanner.lean#L68)

---

## 28　Specifying the reception weights

On countably many sites a detector has weights $p(j)$ with $\sum_jp(j)=1$ and nonnegative entries. For $0\le f(j)\le1$ define the normalized reception and tail probability

$$
P[f]=\sum_{j\ge0}p(j)f(j),\qquad
T_P(k)=P[\mathbf1_{\{j\ge k\}}].
\tag{46}
$$

Each summand is bounded by its weight, ensuring convergence. A single-station detector is a point mass $\delta_j$. For one fixed detector, convergence of the weight sum gives $T_P(k)\to0$.

Now allow the detector to vary with the step. $P_n$ can describe random selection of one station or normalized averaging across several stations. Both experiments give the same expectation.

Work is integrated over proper volume, whose total weight may be infinite. Probability normalization here applies to reception experiments only. It cannot replace the energy integral.

Lean  [Sampling.Detector](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTails.lean#L31) · [Detector.exists_sum](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTails.lean#L42) · [Detector.const](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTails.lean#L55) · [Detector.sample](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTails.lean#L99)

---

## 29　One finite region for all detectors

**Definition 3. Uniform tightness.** For each $\epsilon>0$ some integer $k$ works at every step,

$$
\sup_n T_{P_n}(k)<\epsilon.
\tag{47}
$$

This is tightness on a countable discrete space. Individual tails tend to zero, yet there may be no common $k$. A constant detector sequence is automatically tight. For broader background see [4].

**Reception test.** For every family $0\le f_n(j)\le1$ require

$$
\left(\forall j,\ \lim_{n\to\infty}f_n(j)=0\right)
\Longrightarrow\lim_{n\to\infty}P_n[f_n]=0.
\tag{48}
$$

**Theorem 20. Exact criterion.** Equations (47) and (48) are equivalent. Sufficiency controls a finite region and its tail separately. Necessity constructs a signal moving with the detectors.

The formal version bounds every $n$ strictly. Halving the tolerance gives the supremum version (47).

Lean  [Sampling.tight](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTest.lean#L24) · [Sampling.detects](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTest.lean#L26) · [Sampling.fixed](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTest.lean#L31) · [Detector.normal](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTails.lean#L80)

---

## 30　Sufficiency and a practical estimate

Fix a detector $P$ and threshold $k$. If signals at the first $k$ sites are all at most $a\ge0$, then

$$
0\le P[f]\le a+T_P(k).
\tag{49}
$$

**Proof.** At every site $f(j)\le a+\mathbf1_{\{j\ge k\}}$. Multiply by the weights and sum. The constant contributes exactly $a$.

Given error $\epsilon>0$, use tightness to choose $k$ making the tail weight of every detector less than $\epsilon/2$. Pointwise convergence supplies a common late step for the finite set of sites. From then on (49) gives

$$
P_n[f_n]\le\epsilon/2+T_{P_n}(k)<\epsilon.
\tag{50}
$$

This proves sufficiency. In practice measure the largest residual on a finite region and add an independently bounded tail. No detailed signal values beyond the region are needed.

Lean  [Detector.compare](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTails.lean#L50) · [Detector.truncate](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTails.lean#L64) · [Sampling.stable](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTest.lean#L36)

---

## 31　Necessity via a binary probe

Suppose uniform tightness fails. Fix $\epsilon>0$ and choose for every $k$ a step $u(k)$ such that

$$
T_{P_{u(k)}}(k)\ge\epsilon.
\tag{51}
$$

Construct a permissible binary signal,

$$
f_n(j)=\mathbf1_{\{\exists\, r\le j,\ u(r)=n\}} .
\tag{52}
$$

For any fixed $j$ only finitely many values $u(r)$ can light up the signal. It is eventually zero. For each $k$ at time $u(k)$ every site with index at least $k$ reads one. Therefore

$$
P_{u(k)}[f_{u(k)}]\ge\epsilon .
\tag{53}
$$

The tails of any finite list of early detectors eventually fall below $\epsilon$. Thus $u(k)$ eventually exceeds all of their indices. Equation (53) contradicts the reception test and proves necessity.

The probe tests the claim for all bounded signals. A specific medium need not realize every such probe.

Lean  [Sampling.necessary](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTest.lean#L51) · [Sampling.criterion](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTest.lean#L86) · [Sampling.lost](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CausalScan.lean#L63)

---

## 32　Moving a detector takes signal time

In the layout of §18 of the network supplement each site touches finitely many links. Each link joins finitely many sites and has positive transmission delay. Write $v\to_T w$ for reachability along a finite path within budget $T$. Remaining at a site is allowed.

**Definition 4. Causal transfer.** Write $P\to_T Q$ if countably many pairs $(a_i,b_i)$ and probability weights $r_i$ satisfy

$$
r_i>0\ \Longrightarrow\ a_i\to_T b_i,
\tag{54}
$$

$$
T_P(k)=\sum_{a_i\ge k}r_i,\qquad
T_Q(k)=\sum_{b_i\ge k}r_i\quad(\forall k).
\tag{55}
$$

Differences of consecutive tails give point probabilities. Equation (55) therefore specifies both marginals. For a reachable pair of sites a single atom transfers the corresponding point masses.

The transfer imposes reachability on each pair separately. Finite link capacities could further restrict the transfers.

Lean  [Layout.coverage_iff](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L160) · [Layout.finite_ball](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L116) · [Sampling.route](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CausalScan.lean#L24) · [Sampling.atomic](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CausalScan.lean#L32)

---

## 33　Uniform tails from causal coverage

**Lemma 21. Finite budget.** With causal coverage, for every $k,T$ the layout, initial cutoff $k$ and budget $T$ determine a finite threshold $m$. All transfers obey

$$
P\to_T Q\quad\Longrightarrow\quad T_Q(m)\le T_P(k).
\tag{56}
$$

**Proof.** Theorem 9 of the network supplement bounds the region reachable from the first $k$ stations by a finite set. Take $m$ larger than all its indices. Every positive-weight pair then satisfies

$$
b_i\ge m\quad\Longrightarrow\quad a_i\ge k .
\tag{57}
$$

Sum the weights. If the input sequence $P_n$ is tight, choose a common $k$ and then $m$. The transferred sequence $Q_n$ is tight as well.

Delays may differ widely over space. The estimate only needs the finite-time reachable set from each specified site to be finite.

Lean  [Layout.finite_ball](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L116) · [Sampling.uniform](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CausalScan.lean#L37) · [Sampling.transport](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CausalScan.lean#L56)

---

## 34　Characterizing coverage by reception

**Theorem 22. Reception criterion for causal coverage.** On the locally finite layout of §32 the following statements are equivalent.

**First.** No backward path of infinitely many steps has bounded accumulated delay.

**Second.** For every fixed budget $T$, every tight input sequence $P_n$ and every sequence of allowed transfers $P_n\to_T Q_n$, the output passes test (48).

**Forward proof.** The first statement is causal coverage. Lemma 21 makes the output sequence tight. Apply Theorem 20.

**Converse.** Failure of coverage gives infinitely many sites reachable from some $v$ within a finite budget. Choose $w_n>n$ successively. At each step one can transfer

$$
\delta_v\to_T\delta_{w_n}.
\tag{58}
$$

The outputs fail tightness, contradicting Theorem 20 and the reception test. Only point-mass transfers enter the converse.

Lean  [Sampling.fixed](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTest.lean#L31) · [Sampling.lost](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CausalScan.lean#L63) · [Sampling.equivalent](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CausalScan.lean#L72)

---

## 35　Applying the test to the quantum array

On the translating cylinder use the realized same-label contacts and rod delays. Exclude finite-time entry from the ends. The local propagation tests then give causal coverage. The marked trials of §25 use this layout.

**Lemma 23. Normalized reception.** Vary preparation times $t_{nj}$ and admissible spectral settings while keeping the histories and reference clocks. A probability detector $Q$ at step $n$ reads

$$
Q[S_n]+Q[O_n]=I,\qquad 0\le Q[O_n]\le I.
\tag{59}
$$

**Proof.** Equation (44) gives nonnegative terms at each site with constant sum at most $3/8$. Both weighted series converge absolutely. Add termwise and use unit total weight to obtain (59).

This average combines gains optimized separately. If every site must use one common score, optimization need not commute with averaging.

Lean  [Trial.secure](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockScanner.lean#L31) · [Trial.at_rest](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockScanner.lean#L42) · [Trial.total](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockScanner.lean#L45) · [Trial.balance_scan](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockScanner.lean#L88)

---

## 36　Which limit reaches an isolated receiver?

**Theorem 24. Bounded causal reception.** In Lemma 23 use any tight initial detector sequence $P_n$. Allow arbitrary transfers with a fixed time budget $T$ satisfying $P_n\to_T Q_n$. Then

$$
Q_n[S_n]\longrightarrow I,\qquad Q_n[O_n]\longrightarrow 0 .
\tag{60}
$$

**Proof.** For $j<2^n$ the link at $j$ lies outside the active region and $O_n(j)=0$. Each fixed station eventually meets this condition. Moreover $0\le O_n(j)\le I\le1$. Theorem 22 sends the received order gain to zero. Lemma 23 gives the other limit.

Any fixed probability detector works as input, including those of infinite support. No uniform bound on operation strengths across all stations is needed.

Lean  [Trial.off](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockScanner.lean#L68) · [Trial.quiet](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockScanner.lean#L83) · [Trial.retained](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhysicalReception.lean#L32) · [Trial.from_one](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhysicalReception.lean#L42)

---

## 37　An error bound and a failed chase

**Corollary 25. Reception at arbitrary accuracy.** Fix initial cutoff $k$ and budget $T$. Use $m$ from Lemma 21. Whenever $2^n\ge m$ every permitted transfer satisfies

$$
0\le Q[O_n]\le I T_P(k).
\tag{61}
$$

The active region lies entirely at or beyond site $m$. This estimate relates reachability directly to reception error.

**Corollary 26. Failed chase.** No tight starting sequence and fixed finite budget can realize the succession of point masses at every site in (45).

**Proof.** The site indices tend to infinity. Their point masses are therefore not tight, contradicting Lemma 21. In particular the reachable set from a fixed station is finite. All sufficiently remote flashes are unreachable.

These conclusions leave open the case of a growing travel budget.

Lean  [Trial.tail_bound](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockScanner.lean#L94) · [Trial.precision](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhysicalReception.lean#L48) · [Trial.escapes](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhysicalReception.lean#L55) · [Trial.impossible_flash](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhysicalReception.lean#L59)

---

## 38　A detector with geometric weights

At even steps $n=2m+2$ use a fixed detector on even sites. For $0<r<1$ set

$$
P(2l)=(1-r)r^{l-1},\quad l\ge1,\qquad
T_P(2^n)=r^{2^{n-1}-1}.
\tag{62}
$$

Sum a geometric series for the tail. For $I>0$ this tail bounds the normalized order reading of the fixed detector.

![Figure 3. Solid points at left follow the first active site. Open points use fixed reception. The right panel compares tail weights for two parameters.](calibration-scan.svg)

The left panel uses (110) of the network supplement through $l=4096$. Omitted normalized weight is at most $r^{4096}$ before floating-point rounding. Theorem 24 uses the full series.

Lean  [Trial.spatial](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockTerminal.lean#L68) · [Trial.balance_scan](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockScanner.lean#L88) · [Trial.precision](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhysicalReception.lean#L48)

---

## 39　Testing an absolute force calibration

Express normal load $x\ge0$ and shear load $s\ge0$ in the same fixed units. Recall the balance assumptions in §§98–104 of the network supplement. The unit force vector lies in the closed first quadrant. At unit shear its second component is positive, as is the first component for positive normal loads.

Require right continuity at zero of $H(x)=X(x,1)/Y(x,1)$. Test

$$
H(x)Y(x,s)=sX(x,s).
\tag{63}
$$

At $(x,1)$ vary the loads along the needle. Require both components stationary to first order for every $x>0$. Lemma 55 there gives $H'(x)=1$. Thus for some $\kappa\ge0$,

$$
\sqrt{(\kappa+x)^2+s^2}\,(X,Y)=(\kappa+x,s).
\tag{64}
$$

One degree of freedom remains. Fixing it requires an independent measurement.

Lean  [Needle.Test](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L37) · [Needle.slope](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L78) · [Needle.vector](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L149) · [Stroke.difference](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L105)

---

## 40　Doubling normal and shear loads

**Proposal D. Unbiased directional response.** Compare needle directions at the nonzero load pairs $(1,1)$ and $(2,2)$. Require

$$
R(1)=R(2),\qquad R(r)=X(r,r)/Y(r,r)\quad(r>0).
\tag{65}
$$

The test requires two direction measurements in one system of units. No assumption concerns stroke equality, proportional work or conservation of the total.

**Theorem 27. Unique parameter.** Under §39,

$$
R(r)=1+\kappa/r,\qquad
\kappa=2[R(1)-R(2)].
\tag{66}
$$

Thus proposal D is equivalent to $\kappa=0$.

**Proof.** At positive diagonal loads the second component on the right of (64) is positive. Both factors on the left are positive as well. Divide the two components, evaluate at one and two and subtract.

This fixes the parameter before any energy calculation.

Lean  [Scale.ratio](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoublingTest.lean#L26) · [Scale.measured](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoublingTest.lean#L33) · [Scale.offset](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoublingTest.lean#L44) · [Scale.selects](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoublingTest.lean#L48)

---

## 41　The extra test can fail

**Proposition 28. Consistency and independence.** Use the standard balance from (64), pointing along the first axis at a zero denominator. Both $\kappa=0$ and $\kappa=1$ pass all tests of §39. Only the former passes proposal D.

![Figure 4. Compare the same curve at one and two on the left. At right the difference between ratios determines the residual parameter.](calibration-balance.svg)

**Corollary 29.** Among the balances of §39, testing (65) alone is equivalent to the following identity for all $r>0$,

$$
R(r)=1 .
\tag{67}
$$

Eliminate the parameter in Theorem 27.

Lean  [Scale.possible](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoublingTest.lean#L91) · [Scale.independent](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoublingTest.lean#L95) · [Scale.all_scales](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoublingTest.lean#L52) · [Standard.test](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L219)

---

## 42　Work after calibration

Use an admissible stroke from zero to $(|q|,\sqrt v)$ with signed trace $q$ and dispersion $v\ge0$. Both load velocities are continuous. The load is nonzero in the interior. The experiment reads

$$
w=\int_0^1(X x'+Y s')\,du .
\tag{68}
$$

**Theorem 30. Agreement across instruments.** Every balance passing §39 and proposal D gives the same value on all admissible strokes,

$$
w_0(q,v)=\sqrt{q^2+v}.
\tag{69}
$$

**Proof.** The classification in §39 makes the integrand the derivative of the radical in (64) along the stroke. The unit-vector bound ensures integrability. Subtract the initial radius from the final radius and apply Theorem 27. Proposition 28 supplies a passing balance, so the agreement is nonvacuous.

Both loads absent determine the absolute zero within this instrument class.

Lean  [Stroke.independent](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L109) · [Needle.absolute](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L151) · [Scale.absolute](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoublingTest.lean#L60) · [Scale.unique](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoublingTest.lean#L65)

---

## 43　A reference pair for the quantum probe

Take two distinct test histories under one drive. For calibration choose an actual transmission step and link and measure the sum $I_*$ of §25.

**Lemma 31. Positive reference.** This sum is positive and equals the optimal information of the entrance experiment. The histories $z_1,z_2$ of §14 supply an example.

**Proof.** Theorem 16 gives agreement between terminal and entrance. Theorem 8 gives positive contrast. Apply Lemma 14.

At a positive equal load $r$ encode the needle direction as a Bloch vector,

$$
\mathbf b_r=(Y(r,r),0,X(r,r)).
\tag{70}
$$

The components have squared sum one, so this is a valid pure state. Independent polarization measurements can check the transduction. If the target histories happen to coincide, the separate reference pair remains available.

Lean  [Pilot.standard](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoubleQubit.lean#L54) · [Pilot.actual](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoubleQubit.lean#L46) · [Pilot.live](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoubleQubit.lean#L49) · [Qubit.pure](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceReading.lean#L66)

---

## 44　Two polarization ratios and the needle

For $T=\sigma_z,\sigma_x$ measure symmetry gain $S_T$ on the reference problem at four offsets. Put

$$
\overline T_r=\tfrac18\sum_{a,l=\pm1}al\,[I_*/S_T(a,l)-1].
\tag{71}
$$

**Proposition 32. Probe equivalence.** The denominators are positive. Use two admissible benches for ratios at one and two,

$$
R_{\mathrm{obs}}(r)=\overline{\sigma_z}_r/\overline{\sigma_x}_r=R(r).
\tag{72}
$$

**Proof.** The symmetry share is $I_*/(1+m)$. Lemma 31 allows division. Reversing both offsets in all combinations selects the term odd in each variable in (31). This gives the expectation of $T$, respectively $X,Y$. By (64) this $Y$ is positive.

The observed ratios agree exactly when proposal D passes. Calibration uses a measured gain without the target work as input.

Lean  [Qubit.observed](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceReading.lean#L85) · [Pilot.read](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoubleQubit.lean#L70) · [Pilot.test](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoubleQubit.lean#L78) · [Pilot.bias](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoubleQubit.lean#L81)

---

## 45　Fixed endpoints and observable error

Two fixed-endpoint virtual displacements can supply the force components. Change the action by

$$
\mathcal A(r)\longmapsto\mathcal A(r)+f(y_1)-f(y_0).
\tag{73}
$$

During differentiation with respect to displacement $r$ both endpoint configurations stay fixed. The derivative is unchanged. This preserves ratios, the selection test and all stroke readings for any endpoint function.

**Theorem 33. Error when doubling fails.** Under §39, even if the two ratios differ,

$$
0\le\sqrt{q^2+v}-w\le2[R_{\mathrm{obs}}(1)-R_{\mathrm{obs}}(2)].
\tag{74}
$$

**Proof.** Integrate (64) to get $w=\sqrt{(\kappa+|q|)^2+v}-\kappa$. Write $x=|q|$. Increasing the first component of $(x,\sqrt v)$ by $\kappa$ increases the length by between zero and $\kappa$. Apply Theorem 27 and Proposition 32.

For a uniform cell of volume $V$ multiply the error bound by the volume.

Lean  [Assay.unchanged](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceReading.lean#L40) · [Scale.uniform](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoublingTest.lean#L71) · [Patch.drift](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/SectionWork.lean#L89) · [Pilot.residual](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CalibratedWork.lean#L28)

---

## 46　Directional rates in the energy reading

Use a volume $V>0$, spatial sectional curvature in its dual frame $\mathcal C$ and symmetric strain rate tensor $H$. Clock and length readings must refer to the same normal. Define

$$
J=\mathcal C+\operatorname{cof}H,\quad
q=\operatorname{tr}J,\qquad v=\tfrac65\|J-q\mathbf1/3\|_F^2 .
\tag{75}
$$

In principal directions on a flat slice, $H$ has entries $h_i=\dot a_i/a_i$. Thus

$$
J=\operatorname{diag}(h_2h_3,h_3h_1,h_1h_2).
\tag{76}
$$

This retains nonlinear information on the rate tensor. Curvature and strain need not be simultaneously diagonalizable. Combine the matrices in a common frame before computing trace and dispersion.

For comparing the two contributions of a uniform cell write

$$
L=Vq,\qquad A=V^2v\ge0 .
\tag{77}
$$

These geometric quantities can be acquired separately from the marker reading.

Lean  [Patch.J](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/SectionWork.lean#L32) · [Patch.load](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/SectionWork.lean#L35) · [Patch.shearTerm](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/SectionWork.lean#L36) · [Patch.positive](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/SectionWork.lean#L38)

---

## 47　Positivity and the vacuum zero

**Theorem 34. Cell report.** Take $V>0$ with a balance passing proposal D and the basic tests. Multiply any admissible stroke reading by that volume. The report is unique,

$$
W=V\sqrt{q^2+v}=\sqrt{L^2+A}\ge |L|.
\tag{78}
$$

Furthermore,

$$
W=0\ \Longleftrightarrow\ J=0 .
\tag{79}
$$

**Proof.** The first formula follows from Theorem 30 and positive volume. Zero work forces zero trace and dispersion. By (75) the traceless part vanishes. Zero trace then gives the zero matrix. The converse follows by substitution.

Positivity thus has a geometric test. A zero matrix marks the instrument zero. It need not force all four-dimensional curvature components to vanish. A closed flat vacuum three-torus will give an exact zero report.

Lean  [Patch.value](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/SectionWork.lean#L55) · [Patch.unique](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/SectionWork.lean#L63) · [Patch.dominates](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/SectionWork.lean#L66) · [Patch.silent](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/SectionWork.lean#L73)

---

## 48　Coupling the source to geometry

**Physical input N.** In the units and matter model under consideration the four-arm marked source supplies the entire normal matter term of the cell. The normal Einstein equation gives

$$
V_t\operatorname{tr}J_t=M_t .
\tag{80}
$$

This same-time test concerns independently measurable source and geometry. It contains no work value and imposes no equality of the sources at two times.

**Theorem 35. Cell prediction from an earlier reading.** Use one same-label terminal gain $I_s$ with a balance passing §§39–40. Set

$$
\widehat M_t=b_t+(53-24\sqrt{1-2I_s})g_t.
\tag{81}
$$

A value is a report at $t$ exactly when

$$
W_t=\sqrt{\widehat M_t^2+A_t}.
\tag{82}
$$

**Proof.** Corollary 18 gives (81) for the true marked source. Equation (80) identifies $L_t$. Insert it into Theorem 34 for the equivalence and $W_t\ge\widehat M_t>0$.

Lean  [Trial.normal](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockEnergy.lean#L42) · [Trial.transports](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockEnergy.lean#L60) · [Trial.law](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockEnergy.lean#L77) · [Trial.recovered](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockEnergy.lean#L82)

---

## 49　From field measurements to work

Choose different stations if desired for the two fields of §13 at the common reference time $s$. Use (2) twice to get positions, then (20) for $d_s$.

**Theorem 36. Observational calibration.** Under Theorem 35 test doubling by the measured probe ratios in §§43–44. If it passes then, for any fixed-endpoint term, the report satisfies

$$
W_t^2=[b_t+(29+12d_s)g_t]^2+V_t^2v_t.
\tag{83}
$$

**Proof.** Proposition 32 identifies probe and force ratios. Section 45 removes the endpoint function. Equation (41) gives the marked information $F(d_s)$. Substitute in (81), choose the root using $1-d_s/2>0$ and apply (82).

A positive terminal sum can serve both calibration and transfer. Use a separate pilot for a zero sum. A change of reference fields changes the input and calls for recalibration.

Lean  [Standards.measured](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BulkLaw.lean#L28) · [Standards.forecast](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BulkLaw.lean#L46) · [Pilot.source](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CalibratedWork.lean#L51) · [Pilot.one_trial](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CalibratedWork.lean#L46)

---

## 50　An exact change law away from rest

**Corollary 37. Change between events.** Use two instances of Theorem 35, allowing different passing balances. Take a common earlier marker reading $I$. Define

$$
B_t(I)=b_t+(53-24\sqrt{1-2I})g_t .
\tag{84}
$$

Then

$$
W_t^2-W_s^2=B_t(I)^2-B_s(I)^2+A_t-A_s .
\tag{85}
$$

**Proof.** Use the same $I$ in (82) twice, square and subtract. Since both reports are positive, division by $W_t+W_s$ also gives the work difference.

Equation (85) separates two contributions. Directional lengths and material determine the spectral response. Dispersion also uses instantaneous rates and spatial curvature. Conservation of the gain alone fixes none of these inputs.

This relation compares geometries. Unknown future rulers still have to come from dynamics or observation.

Lean  [Trial.universal](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockEnergy.lean#L65) · [Trial.change_sq](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockEnergy.lean#L94) · [Patch.square](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/SectionWork.lean#L70)

---

## 51　Which ingredients are independent?

**Clocks.** Equations (3)–(21) conserve contrast using angles, causal carrier motion and reference trajectories. No energy unit enters.

**Reception.** Equation (41) needs a single-label interface and reversible realized transport. Access to a mark and consistency of a material supply are separate questions. Changing the supply calls for a fresh test of the medium.

**Calibration.** Unloaded and doubled-load tests give (69) without field equations. Equation (80) uses the field equation and material model without the balance. Combining them with marker transfer yields (82).

**Scope.** In the cosmological examples the references supply a dimensionless marker parameter. Specified spectral responses give the actual stresses. The infinite calibration cylinder is not an additional material subsystem inside a compact universe.

Lean  [Standards.outputs](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L78) · [Trial.conserved](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockCode.lean#L96) · [Pilot.calibrated](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CalibratedWork.lean#L38) · [Patch.value](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/SectionWork.lean#L55)

---

## 52　Recovering the full tensor with six rulers

In a common local rest space, label all rulers by $X$. For every fixed label $i$, the positive length $\ell_i>0$ obeys

$$
\dot\ell_i(t)=h_i(t)\ell_i(t).
\tag{86}
$$

At each event choose six labels along the following lines and their cyclic permutations.

$$
n_\pm=(\sqrt p,\pm\sqrt q,0),\quad
p=\tfrac12(1-1/\sqrt5),\quad q=1-p.
\tag{87}
$$

**Lemma 38. Directional inversion.** If all six rates give the corresponding $n^\top H n$, they determine the full symmetric matrix $H$ uniquely.

**Proof.** Subtraction in a pair gives $4\sqrt{pq}\,H_{12}$. The three means are a circulant transform of the diagonal with determinant $p^3+q^3>0$. Invert each part separately.

Take the derivative in (86) at fixed label. The selection rule itself may vary in time.

Lean  [Frame.correct](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L40) · [Frame.speeds](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L38) · [Frame.atTime](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L44)

---

## 53　What geometry and material must supply

Write $\ell(t)$ for the full ruler configuration. Supply three maps fixed throughout the interval,

$$
\ell\longmapsto
\left(V(\ell),\ \mathcal C(\ell),\ (b(\ell),g(\ell))\right).
\tag{88}
$$

They give the positive volume, spatial curvature and spectral band. Curvature generally needs data in a neighborhood. Labels may therefore cover an entire region. Six lengths at a single point will rarely suffice.

The band map is a falsifiable material assumption. Spectral drift with temperature at the same ruler configuration violates (88). One could supply another equation of state and test zero power anew.

Require the normal constraint N at every event. This matches source and geometry at the same time. It places no energy equality between events.

Lean  [Frame.band](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L47) · [Frame.coupled](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L77) · [Frame.directional](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L82)

---

## 54　The prediction under directional strain

**Theorem 39. Directional scale law.** Under §§52–53 with a passing balance, use any same-label sum $I_s$ from the earlier trial to compute

$$
\begin{aligned}
M_t&=b(\ell_t)+(53-24\sqrt{1-2I_s})g(\ell_t),\\
J_t&=\mathcal C(\ell_t)+\operatorname{cof} H_t .
\end{aligned}
\tag{89}
$$

The necessary and sufficient condition for a report is

$$
W_t=\sqrt{M_t^2+\tfrac65 V(\ell_t)^2
 \|J_t-(\operatorname{tr}J_t)\mathbf1/3\|_F^2}.
\tag{90}
$$

**Proof.** Decode the six readings as $H_t$ by Lemma 38. Build the cell from (88) and apply Theorem 35. Its converse recovers the actual stroke.

The volume rate only gives the trace of strain rate. The cofactor retains anisotropy and can contribute even at instantaneously constant volume.

Lean  [Frame.directional](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L82) · [Trial.law](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockEnergy.lean#L77) · [Patch.J](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/SectionWork.lean#L32)

---

## 55　What the static condition fixes

**Definition.** On a real time interval $T$, rest means

$$
\forall t\in T,\ \forall i\in X,\qquad h_i(t)=0.
\tag{91}
$$

**Lemma 40. Geometric consequences of rest.** For any two points $s,t$ in the same interval,

$$
\ell_s=\ell_t,\qquad H_t=0,\qquad
J_t=\mathcal C(\ell_s).
\tag{92}
$$

**Proof.** For each fixed label, (86) gives zero derivative everywhere. The mean value theorem gives constancy on the interval. Apply function extensionality across labels. Six zero readings decode to the zero matrix, whose cofactors all vanish.

The clocks, controller and internal states may evolve. No translation of a time coordinate has to preserve the spacetime metric. Zero rates at two isolated events would not suffice for the mean value argument.

Lean  [Frame.still](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L48) · [Frame.fixed](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L52) · [Frame.rest](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L62) · [Frame.intrinsic](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L68)

---

## 56　From the conserved sum to static cell work

**Theorem 41. Static cell conservation.** Add (91) to Theorem 39. Use one trial and two qualifying strokes, possibly with different balances. Then

$$
W_s=W_t.
\tag{93}
$$

**Proof.** Measure once with a common label at $s$. Apply Theorem 39 twice with this one $I_s$. Corollary 18 ensures that it still represents the actual source in the second application. Use Lemma 40 to replace the rulers and tensor there. Every term in (89) and (90) now agrees.

With a pilot passing the doubling test on a single instrument, the result survives different action endpoint functions on the two occasions.

The proof uses neither a generator of time translations nor a premise of zero global power.

Lean  [Frame.static](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L92) · [Pilot.static](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CalibratedWork.lean#L61) · [Trial.transports](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockEnergy.lean#L60) · [Standards.outputs](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L78)

---

## 57　From a cell to a whole slice

Use a fixed measure space $(\Omega,\mu)$ for material cells. For discrete cells take counting measure. In a continuum choose $V_t(x)\,d\mu$ as the corresponding proper volume element so volume enters once.

**Theorem 42. Unique extended total.** Give each label a passing balance. The nonnegative integral of all actual strokes is unique in $[0,+\infty]$,

$$
E_t=\int_\Omega
\sqrt{L_t(x)^2+A_t(x)}\,d\mu(x).
\tag{94}
$$

**Proof.** Theorem 34 rewrites every report at every point as the same function value. Conversely that function supplies a valid report everywhere. This yields existence and uniqueness of the integral.

The formalization uses the extended nonnegative lower integral. For ordinary integration, vanishing and finiteness, require measurable $L_t,A_t$. A change of material measure or observer requires a separate comparison.

Lean  [Patch.sum](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockBulk.lean#L42) · [Patch.bill](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockBulk.lean#L44) · [Patch.charged](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockBulk.lean#L56) · [Patch.exists_one](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockBulk.lean#L64)

---

## 58　Two tests for integrability

**Theorem 43. Finiteness and vanishing.** In the measurable case of Theorem 42, suppress the time index. Then

$$
E<\infty\ \Longleftrightarrow\
\int |L|\,d\mu<\infty\ \land\
\int\sqrt A\,d\mu<\infty ,
\tag{95}
$$

$$
E=0\ \Longleftrightarrow\ J=0\quad\mu\text{-a.e.}
\tag{96}
$$

**Proof.** Pointwise,

$$
\max(|L|,\sqrt A)\le W\le |L|+\sqrt A.
\tag{97}
$$

Squaring verifies both bounds. Monotonicity and additivity of the nonnegative integral yield (95). A nonnegative measurable function integrates to zero exactly when it vanishes almost everywhere. Apply (79) to obtain (96).

These are exact thresholds. Bounded local rates, distinguishable histories and vanishing distant detector interference do not by themselves supply these two spatial integrals.

Lean  [Patch.bounds](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockBulk.lean#L31) · [Patch.measurable](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockBulk.lean#L49) · [Patch.finite](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockBulk.lean#L67) · [Patch.zero](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockBulk.lean#L87)

---

## 59　The full derivation for the total

**Theorem 44. Scale law and static conservation of total work.** For an almost-everywhere application first choose a common full-measure domain. Require Theorem 39 at every label there. Let $M_t(x)$ use the reading at $s$ for that label. The actual total satisfies

$$
E_t=\int_\Omega\sqrt{M_t(x)^2+V_t(x)^2 v_t(x)}\,d\mu(x).
\tag{98}
$$

If every label satisfies (91) throughout the interval, then

$$
E_s=E_t.
\tag{99}
$$

**Proof.** Use both directions of Theorem 39 pointwise and apply Theorem 42 to obtain (98). At rest, unpack both sets of reports. Theorem 41 makes them equal pointwise. Integration against the same measure gives (99).

Passing (95) once gives a finite real conserved quantity. Nonzero $J$ on a set of positive measure makes it strictly positive.

Lean  [Frame.predict](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BulkLaw.lean#L69) · [Frame.conserved](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BulkLaw.lean#L87) · [Frame.static](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L92) · [Frame.directional](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockRulers.lean#L82)

---

## 60　A control proof with the marker removed

**Proposition 45. Geometric control.** For balances defined from geometry alone, (99) at rest persists even without clock transport and the normal matter equation.

**Proof.** Lemma 40 and (88) give pointwise agreement of geometric inputs,

$$
(V_s,\mathcal C_s,H_s)=(V_t,\mathcal C_t,H_t).
\tag{100}
$$

Apply Theorem 42 directly. Even the band map is dispensable here.

This control explains why identical static geometry suffices for equal readings on the same balance. Theorem 44 adds a distinct prediction. Past marker data with a material calibration can replace the current geometric trace, including in motion. One can then check the prediction against the measured trace.

The existence of a formal proof through marker conservation cannot establish its necessity for the static conclusion.

Lean  [Frame.geometric](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockBulk.lean#L104) · [Frame.control](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockBulk.lean#L115) · [Frame.conserved](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BulkLaw.lean#L87)

---

## 61　Setting the material gain from a reference reading

Choose a clock pair and reference time zero. With $d_t$ their contrast, put

$$
c_t=29+12d_t,\qquad
g(a)=\frac{\mu}{c_0}a^k,\qquad b=0 .
\tag{101}
$$

Here $\mu>0$ is the load parameter at unit scale, $a>0$ the dimensionless relative length and $k$ a real number. Measure $c_0$ once at preparation. The material then responds to length without reading current work.

**Lemma 46. Measured calibration.** At every time and virtual scale,

$$
M(t,a)=c_tg(a)=\mu a^k .
\tag{102}
$$

**Proof.** Use a test strip with zero baseline and unit gain. Apply Corollary 18 at $t$ and zero, using the reading at zero for both. This yields $c_t=c_0>0$. Multiply by the gain in (101).

The exponent is material input. Conservation keeps the initial calibration valid.

Lean  [Trial.line_pos](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/VirtualPressure.lean#L26) · [Trial.standardizes](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/VirtualPressure.lean#L30) · [Trial.attained](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/VirtualPressure.lean#L42) · [Trial.calibrated](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/VirtualPressure.lean#L47)

---

## 62　Virtual compression and actual evolution

**Physical input P.** Vary the test scale with time and marker held fixed. Measure pressure by isotropic virtual compression and test whether this pressure supplies the spatial stress. For $V(a)=V_0a^3$ set

$$
p(t,a)=-\frac{\partial_a M(t,a)}{3V_0a^2},\qquad
\rho(t,a)=\frac{M(t,a)}{V_0a^3} .
\tag{103}
$$

**Lemma 47. Equation of state.** For $a,V_0>0$,

$$
\partial_a M=kM/a,\qquad p=-k\rho/3 .
\tag{104}
$$

**Proof.** Differentiate (101) at fixed $t$ with its prefactor held fixed. This gives the first equality. Substitute into (103) for the second.

This differentiation takes place in the space of test configurations. No time derivative occurs. A drifting marker could contribute an extra term to actual power even if the instantaneous compression rule held.

Lean  [Trial.line_response](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/VirtualPressure.lean#L50) · [Trial.pressure](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/VirtualPressure.lean#L58) · [Trial.pressure_value](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/VirtualPressure.lean#L60) · [Trial.trial_work](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/VirtualPressure.lean#L65)

---

## 63　Geometric tests for homogeneous solutions

Consider a cell of constant spatial curvature with proportional lengths. Use proper time, write $H=\dot a/a$, and let $K$ denote spatial sectional curvature at reference scale. All six rates equal $H$.

**Lemma 48. Normal equation.** In this geometry

$$
J=(K/a^2+H^2)\mathbf1,\qquad v=0 .
\tag{105}
$$

In the convention $8\pi G=1,\ \Lambda=0$ test

$$
\rho=3(H^2+K/a^2),\qquad
p=-2\dot H-3H^2-K/a^2 .
\tag{106}
$$

**Proof.** Lemma 38 gives a scalar rate matrix with cofactor $H^2\mathbf1$. Compute its trace contribution and dispersion. Multiply the first field equation by the volume and use (103) to obtain N.

Equation (106) tests the geometry against the source. The examples below also check the full Einstein tensor component by component.

Lean  [Round.velocity](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/RoundCell.lean#L83) · [Round.shape](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/RoundCell.lean#L87) · [Round.Einstein](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/RoundCell.lean#L74) · [Round.match_field](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/RoundCell.lean#L92)

---

## 64　Two readings of actual power

**Theorem 49. Power.** Under §§61–63 take an open time interval and a family of passing readings. Then

$$
E(t)=\mu a(t)^k,\qquad
\dot E=-p\,\dot V=kHE.
\tag{107}
$$

**Proof.** By Lemma 48 and Theorem 35 the report equals the positive source. Lemma 46 gives the first equality. To differentiate at $t$, take any $s$ in a neighborhood. The unchanged calibration gives

$$
E(s)=M(s,a(s))=M(t,a(s)).
\tag{108}
$$

Apply the chain rule on the right along scale alone. Equation (103) yields $-p\dot V$ and (104) yields $kHE$. Differentiability of the report follows from (108).

The last step in (108) is the transfer needed to turn virtual compression into a prediction of actual power.

Lean  [Round.energy](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/RoundCell.lean#L102) · [Round.nearby](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionWork.lean#L37) · [Round.mechanical](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionWork.lean#L43) · [Round.growth](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionWork.lean#L49)

---

## 65　A positive reading on a closed three-sphere

**Theorem 50. Static three-sphere.** Take a round three-sphere of any radius $r>0$ with orthogonal proper time. Set

$$
K=1,\quad V_0=2\pi^2,\quad
a=r,\quad k=1,\quad \mu=6\pi^2 .
\tag{109}
$$

Every passing balance reports for the entire boundaryless space

$$
\rho=3/r^2,\qquad p=-1/r^2,\qquad E=6\pi^2 r>0 .
\tag{110}
$$

**Proof.** The unit sphere has volume $2\pi^2$. Equations (102) and (104) give the density and negative pressure. With $H=\dot H=0$, both equations in (106) hold. Section 67 checks the remaining tensor components. Theorem 49 gives the value and Theorem 41 also yields equality of two readings.

There is no boundary at infinity. Positivity follows from curvature and calibration. Different radii give different readings.

Lean  [Closed.field](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosedStandards.lean#L42) · [Closed.energy](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosedStandards.lean#L59) · [Closed.conserved](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosedStandards.lean#L66) · [Tensor.fixed_radius](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/TensorReading.lean#L71)

---

## 66　Counterexample 2. A closed vacuum three-torus

Take three coordinates of period one and quotient flat spacetime by spatial translations. The metric is

$$
ds^2=-dt^2+dx^2+dy^2+dz^2 .
\tag{111}
$$

**Proposition 51. Empty input.** The vacuum field equations and (91) hold. For the same calibration family the unique report is

$$
J=0,\qquad E=0 .
\tag{112}
$$

**Proof.** The connection vanishes in flat coordinates and the quotient map is locally isometric. Spatial curvature and strain rate vanish. Apply Theorem 34. One can also set the rates and their derivatives to zero in the flat formula in §67.

A strictly positive marker would imply $0=Vq=M>0$ by N. Hence the sourced theorem cannot quantify over this vacuum. Inserting a gravitating probe would change the solution under study.

Lean  [Closed.flat](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosedStandards.lean#L78) · [Closed.vacuum](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosedStandards.lean#L85) · [Closed.unmarked](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosedStandards.lean#L90) · [Tensor.isotropic](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/FrameTensor.lean#L40)

---

## 67　From curvature contraction to sixteen components

Use an orthonormal frame of signature $(-,+,+,+)$. Let the first two rates be $U$ and the third $B$. Use the Berger frame parameters $y,h$ of the directional treatment. The flat and round cases take $(0,0)$ and $(1/r,2/r)$ respectively.

**Lemma 52. Full tensor.** The Einstein tensor is $\operatorname{diag}(Q,P,P,Z)$ with

$$
\begin{aligned}
Q&=U^2+2UB+2hy-y^2,\\
P&=-(\dot U+\dot B+U^2+B^2+UB)-y^2,\\
Z&=-(2\dot U+3U^2)-2hy+3y^2 .
\end{aligned}
\tag{113}
$$

**Proof.** Take the signed trace of the verified four-dimensional Ricci tensor. Subtract half that scalar times the metric. Enumerating all sixteen index pairs and collecting terms gives (113) with all off-diagonal entries zero.

For the sphere set $U=B=0$ throughout to recover (110). Flat isotropic data recover (106) with $K=0$.

Lean  [Tensor.components](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/FrameTensor.lean#L28) · [Tensor.flat](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/FrameTensor.lean#L35) · [Tensor.round](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/FrameTensor.lean#L46) · [Tensor.static](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/FrameTensor.lean#L54)

---

## 68　A continuous family with one earlier marker

On the flat three-torus of unit coordinate volume take $\mu=12$. Keep one clock trial and vary the exponent $-1\le k\le 1$. On the common proper time interval $t>-1/4$ put

$$
\lambda=3-k,\quad u=1+\lambda t,\quad
a=u^{2/\lambda},\quad H=2/u .
\tag{114}
$$

**Lemma 53. Regular initial data.** On the whole interval,

$$
a>0,\quad \dot a=Ha>0,\quad
\dot H=-\tfrac\lambda2 H^2,\qquad a^3=a^ku^2.
\tag{115}
$$

**Proof.** The bounds $2\le\lambda\le4$ give $u>0$. Differentiate a real power of a positive base using $\dot u=\lambda$. The last equality follows from $a^{3-k}=u^2$.

At $t=0$ all members have the same physical scale and expansion rate. The parameter changes the response to the next virtual compression.

Lean  [Index.scale](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PowerFlow.lean#L58) · [Index.clock](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PowerFlow.lean#L62) · [Index.accel](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PowerFlow.lean#L69) · [Index.volume](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PowerFlow.lean#L75)

---

## 69　All members satisfy the field equations

**Proposition 54. Realizable expansion.** For every $k$, (114) satisfies the full Einstein equations with

$$
\rho=3H^2>0,\quad p=-kH^2,\quad 3|p|\le\rho .
\tag{116}
$$

**Proof.** By Lemma 53,

$$
\rho=\frac{12a^k}{a^3}=\frac{12}{u^2},\qquad
-2\dot H-3H^2=(\lambda-3)H^2 .
\tag{117}
$$

The pressure from (104) equals the last expression. The flat case of Lemma 52 gives equality component by component in four dimensions. Use $|k|\le1$ to obtain the bound in (116).

The density is positive and the absolute pressure at most a third of the density. In the orthonormal frame with no energy flux they also satisfy the dominant energy condition. No constant total energy was imposed.

Lean  [Index.material](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionWork.lean#L76) · [Index.field](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionWork.lean#L84) · [Index.dominant](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionWork.lean#L96) · [Tensor.expanding](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/FrameTensor.lean#L63)

---

## 70　Counterexample 3. Three signs of power in expansion

**Theorem 55. Divergence from common data.** At time zero all the members above satisfy

$$
a=1,\quad H=2,\quad E=12,\quad \dot E=24k.
\tag{118}
$$

![Figure 5. Scale on the left and total work relative to its initial value on the right. Solid, dotted and dashed curves use exponents one, zero and minus one.](calibration-power.svg)

**Proof.** Substitute into (114) and Theorem 49. At $k=-1,0,1$ the respective powers are $-24,0,24$. The clocks in §15 can make the common marker reading strictly positive throughout.

Lean  [Index.accepted](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionSigns.lean#L41) · [Index.slope](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionSigns.lean#L61) · [Expansion.three](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionSigns.lean#L75) · [Expansion.visible](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionSigns.lean#L28)

---

## 71　Instantaneous readings cannot replace a material response

**Corollary 56. No universal instantaneous power function.** Even including the current band $(b,g)$, no one function works for every member above in

$$
\dot E=f(I,a,H,E,b,g).
\tag{119}
$$

**Proof.** By (101) the band at unit scale is $(0,12/c_0)$, independently of the exponent. With the same trial, Theorem 55 at exponents one and minus one gives identical values for all six inputs and different outputs. Subtraction gives a contradiction.

Measuring $g'(1)$ would identify $k$ in this family and recover Theorem 49. The field equations and the chosen pressure law together fix the power.

Isotropy kills dispersion throughout. We next make it nonzero even at the matching event and ask whether all directional data can resolve the ambiguity.

Lean  [Index.common_signal](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionSigns.lean#L51) · [Index.common_band](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionSigns.lean#L46) · [Index.equal_data](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionSigns.lean#L55) · [Expansion.impossible](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ExpansionSigns.lean#L80)

---

## 72　Two directions expanding together

On another family of boundaryless three-tori retain unit coordinate periods. Take $u>0$ with proper time $\tau=u^3$. For $0\le\lambda\le1$ use the metric and lengths

$$
\begin{aligned}
 ds^2&=-9u^4du^2+a^2dx^2+b^2dy^2+c^2dz^2,\\
 a=b&=u^2,\qquad c=(1-\lambda)u+\lambda(3+u^4)/4 .
\end{aligned}
\tag{120}
$$

Here $b,c$ denote directional lengths only. Set $D=(3u^2)^{-1}d/du$. A prime denotes the ordinary derivative in $u$.

**Lemma 57. Proper rates.** All lengths and the volume are strictly positive, with

$$
V=u^4c,\quad U=Da/a=\frac{2}{3u^3},\quad B=Dc/c=\frac{c'}{3u^2c}.
\tag{121}
$$

**Proof.** The longitudinal scale is a convex combination of positive functions. Differentiate each length and divide by the positive lapse and length.

This distinguishes coordinate speeds from measured proper rates.

Lean  [Biaxial.proper](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialMetric.lean#L32) · [Biaxial.velocity](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialMetric.lean#L38) · [Mix.positive](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialMetric.lean#L80) · [Mix.longitudinal](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialMetric.lean#L93)

---

## 73　Preparing material from transverse rulers

Let $r=(ab)^{1/4}$ control the gain. Choose zero baseline and gain $M_\lambda(r)/c_0$, with $c_0$ the factor in (101) and

$$
M_\lambda(r)=\frac{8(1-\lambda)}{9r}+\frac{\lambda}{3r^2}
   +\frac{5\lambda r^2}{9} .
\tag{122}
$$

The calibration step of Lemma 46 gives the actual source $M_\lambda(u)$. At unit scale,

$$
M_\lambda(1)=8/9,\quad M'_\lambda(1)=4(3\lambda-2)/9.
\tag{123}
$$

![Figure 6. The two endpoint lengths meet tangentially while the marked sources cross. Solid and dashed curves use zero and one.](calibration-levels.svg)

A shared band value leaves the response to changing rulers undetermined.

Lean  [Mix.current](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialBand.lean#L57) · [Mix.loaded](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialBand.lean#L62) · [Mix.tuned](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialBand.lean#L27) · [Mix.variation](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialBand.lean#L29)

---

## 74　Computing anisotropic pressures separately

**Proposition 58. Pressure and positivity.** Compress each direction holding the other lengths fixed. Take pressure as minus the partial derivative of the source with respect to that log length divided by volume. Along (120),

$$
\rho=\frac{M}{V},\qquad
p_x=p_y=P=-\frac{uM'}{4V},\qquad p_z=0.
\tag{124}
$$

Here $M=M_\lambda(u)$. It follows that

$$
0<\rho,\qquad 2|P|\le\rho,\qquad
DM=-2UPV .
\tag{125}
$$

**Proof.** Each transverse log derivative of the argument gives $r/4$, and the longitudinal derivative vanishes. Equation (122) is a nonnegative sum of powers with absolute exponents at most two, so $|uM'|\le2M$. Finally use $DM=M'/(3u^2)$ and (121).

The formal proof starts from the pressure definition in (124). Differentiation gives the last equality without a separate evolution axiom.

Lean  [Mix.measured](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialBand.lean#L70) · [Mix.elastic](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialBand.lean#L76) · [Mix.dominant](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialBand.lean#L87) · [Mix.pressure_work](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialWork.lean#L41)

---

## 75　Independent checks of source, geometry and stress

Define the two volume-weighted sectional quantities

$$
X=VUB=\frac{2c'}{9u},\qquad Z=VU^2=\frac{4c}{9u^2} .
\tag{126}
$$

**Theorem 59. Biaxial solutions.** For every member at every $u>0$,

$$
2X+Z=M,\qquad G_{\alpha\beta}=\operatorname{diag}(\rho,P,P,0)
\tag{127}
$$

in an orthonormal frame. The curvature matrix is $J=\operatorname{diag}(X,X,Z)/V$.

**Proof.** Substitute $c$ and $c'=1-\lambda+\lambda u^3$ into (126) to obtain the first equality and normal component. The longitudinal component vanishes by $DU=-2/(3u^6)$. Differentiate $B$ in the transverse component of Lemma 52 to find

$$
-(DU+DB+U^2+B^2+UB)=-uM'/(4V).
\tag{128}
$$

All other components vanish. Spatial sections of the full curvature and direct cofactors give the same $J$.

Lean  [Mix.spectrum](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialField.lean#L39) · [Mix.einstein](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialField.lean#L64) · [Tensor.shearing](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/FrameTensor.lean#L70) · [Tensor.gravity](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/FrameTensor.lean#L76)

---

## 76　Two routes to the same prediction

**Theorem 60. Report with directional dispersion.** In Theorem 59 take any earlier same-label reading $I_s$ and the local band. Use (81) for $\widehat M$ and write $\Delta=X-Z$. Then

$$
\begin{aligned}
V G_{00}&=\widehat M=M_\lambda(u)>0,\\
E&=\sqrt{\widehat M^2+\tfrac45\Delta^2}.
\end{aligned}
\tag{129}
$$

**Proof.** The first route applies Theorem 35 with the normal constraint from Theorem 59. Two of the three sectional entries coincide. Equation (75) reduces the dispersion term to $4\Delta^2/5$. This gives a report using the earlier reading.

The second route computes the actual source from the initial calibration and identifies it with $VG_{00}$ by (127). Corollary 18 equates the routes and the report is unique.

The difference between total work and source is measurable here. It is strictly positive for $\Delta\ne0$.

Lean  [Mix.earlier](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialWork.lean#L27) · [Mix.actual](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialWork.lean#L35) · [Tensor.realized](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/TensorReading.lean#L39) · [Tensor.calibrated](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/TensorReading.lean#L50)

---

## 77　Counterexample 4. All directional data agree

**Lemma 61. Matched event.** At $u=1$ change the material parameter with the clock trial held fixed. Every member has

$$
(a,b,c)=(1,1,1),\qquad
(U,U,B)=(2/3,2/3,1/3).
\tag{130}
$$

The volume is one and the space is flat. Hence

$$
J=\operatorname{diag}(2,2,4)/9,\quad
A=16/405,\quad E^2=112/135.
\tag{131}
$$

At this event the source, band, conserved sum, balance report and every directional projection also agree.

**Proof.** The endpoint functions and their first derivatives all equal one at unity, hence so does any convex combination. Use (123), (126) and (129) with the common trial transfer. Then $M=8/9,\ \Delta=-2/9$ yields (131).

The full ruler and rate tensors match. Accelerations and tangential stresses are free to differ.

Lean  [Mix.joint](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialMetric.lean#L74) · [Mix.matched](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialSigns.lean#L40) · [Mix.faithful](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialSigns.lean#L47) · [Mix.first](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialWork.lean#L61)

---

## 78　Two slopes in proper time

**Proposition 62. Source and total.** At the event of Lemma 61,

$$
DM=\frac{4(3\lambda-2)}{27},\qquad
D(E^2)=\frac{32(9\lambda-7)}{405}.
\tag{132}
$$

**Proof.** For the first equality divide (123) by the lapse three. Differentiate (126) term by term using $c''(1)=3\lambda$ to get

$$
\Delta'(1)=\frac{2(3\lambda+1)}9,\qquad
D\Delta=\frac{2(3\lambda+1)}{27}.
\tag{133}
$$

Differentiate the square in (129),

$$
D(E^2)=2M\,DM+\tfrac85\Delta\,D\Delta .
\tag{134}
$$

Substitute Lemma 61 and (133) for the second equality. Since $E>0$, divide by $2E$ to obtain the proper time derivative of the total. Equation (125) only determines the source rate in the first term.

Using coordinate derivatives here would introduce a factor of three in both values.

Lean  [Mix.response](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialSigns.lean#L56) · [Mix.initial_change](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialWork.lean#L52) · [Mix.rate](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialWork.lean#L65) · [Mix.slope_work](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialWork.lean#L77)

---

## 79　Stationary source and stationary total

**Corollary 63. Two cancellations.** At the same matched event one obtains

$$
\begin{aligned}
\lambda=2/3:&\quad DM=0,\quad DE<0,\\
\lambda=7/9:&\quad DM>0,\quad DE=0 .
\end{aligned}
\tag{135}
$$

![Figure 7. The upper solid curve is total work and the lower dashed curve the source. Only the source has a horizontal tangent at the center on the left. Only the total does on the right.](calibration-shear.svg)

**Proof.** Substitute both parameters into (132) and use $E>0$ to read the signs. Pressure work vanishes for the first material. In the second, its contribution in (134) cancels the geometric one.

Lean  [Biaxial.independent](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialSigns.lean#L74) · [Biaxial.speeds](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialSigns.lean#L67) · [Mix.displacement](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialWork.lean#L48)

---

## 80　Power cannot be read from the common snapshot

**Theorem 64. Directional data still fall short.** Write $\mathcal R$ for all the matched inputs of Lemma 61. Even on the full field solutions of §75, no single function works for every material in

$$
DE=f(\mathcal R).
\tag{136}
$$

![Figure 8. Solid and dashed slopes cross zero at different points. The right panel enlarges the material interval around the two cancellations.](calibration-slopes.svg)

**Proof.** Theorems 59–60 and Proposition 58 certify every member. At the two endpoints (132) gives opposite power signs, while Lemma 61 gives the very same argument to the function.

Lean  [Tensor.certified](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/TensorReading.lean#L28) · [Tensor.realized](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/TensorReading.lean#L39) · [Biaxial.no_formula](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialSigns.lean#L82) · [Tensor.fails](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/TensorReading.lean#L45)

---

## 81　Counterexample 5. Two synchronizations in one spacetime

Does a unique balance report on a given slice remove the effect of synchronization? Take the compact space $S^1\times S^2$ with angular coordinate $x$ of period $2\pi$ and a unit sphere. Put

$$
ds^2=-dt^2+dx^2+d\Omega_2^2.
\tag{137}
$$

Space is at rest in these coordinates. Within the very same four-metric take the graphs

$$
t=T(s,x)=s+\tfrac12\sin s\sin x,\qquad s\in\mathbb R.
\tag{138}
$$

Differentiation in the clock label and spatial direction gives

$$
T_s=1+\tfrac12\cos s\sin x,\qquad v=T_x=\tfrac12\sin s\cos x.
\tag{139}
$$

Here $v$ denotes graph slope. Dispersion will be written separately. Both graph and slope respect the spatial period. $T_s$ compares times at a fixed coordinate and must be distinguished from the normal lapse in the presence of shift.

Lean  [Tilt.stamp](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphClock.lean#L23) · [Tilt.clock](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphClock.lean#L28) · [Tilt.spatial](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphClock.lean#L31) · [Tilt.periodic](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphClock.lean#L58)

---

## 82　Coverage of the full spacetime

**Lemma 65. Global foliation.** The smooth graphs (138) are disjoint and cover every event. The induced metric is

$$
d\ell^2=L^2dx^2+d\Omega_2^2,\qquad
L=\sqrt{1-v^2}\ge\sqrt{3}/2 .
\tag{140}
$$

**Proof.** At fixed $x$, $T_s\ge1/2$ gives strict monotonicity. For any $t$, since $|T(s,x)-s|\le1/2$, we have

$$
T(t-1,x)\le t-1/2<t<t+1/2\le T(t+1,x).
\tag{141}
$$

The intermediate value theorem and strict monotonicity show that $T$ reaches the target exactly once. A nonvanishing derivative gives smooth local inverses and periodicity makes them agree around the circle.

On each leaf $dt=v\,dx$. Substitute into (137) and use $|v|\le1/2$ to obtain (140). Each leaf is spacelike with no degenerate points or missing spatial ends.

Lean  [Tilt.future](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphClock.lean#L43) · [Tilt.global](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphClock.lean#L49) · [Tilt.spacelike](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphClock.lean#L68) · [Tilt.induced](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphClock.lean#L72)

---

## 83　Normal density remains unchanged

Along the $t,x$ coordinates take unit vectors $T_0,X$, with orthonormal $Y,Z$ on the sphere. The metric is a direct product. Its only independent nonzero sectional entry in this frame is the unit sphere curvature.

**Lemma 66. Orthogonal projections.** The scalar curvature is two and

$$
G(a,b)=a^0b^0-a^1b^1 .
\tag{142}
$$

The future unit normal and unit circle tangent of the graph are

$$
n=(T_0+vX)/L,\qquad e=(vT_0+X)/L .
\tag{143}
$$

**Proof.** Curvature contraction gives unit Ricci entries in both sphere directions and zero in the others. Subtracting half the trace times the metric gives (142). Substitution of $L^2=1-v^2$ into (143) gives orthonormality and

$$
G(n,n)=1,\quad G(n,e)=0,\quad G(e,e)=-1 .
\tag{144}
$$

Both spherical pressures vanish. An anisotropic source with tension along the circle supplies this stress.

Lean  [Tilt.stress](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ProductGravity.lean#L46) · [Tilt.ortho](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ProductGravity.lean#L55) · [Tilt.projection](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ProductGravity.lean#L65) · [Tensor.archived](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ProductConnection.lean#L32)

---

## 84　Why a nonzero rate leaves this matrix unchanged

**Lemma 67. Rank-one bending.** In the frame $(e,Y,Z)$ the normal strain rate and curvature combination are

$$
H=\operatorname{diag}(v_x/L^3,0,0),\qquad
J=J_0=\operatorname{diag}(1,0,0).
\tag{145}
$$

**Proof.** Differentiate the normal in (143) along $x$ and contract with $e$. The normalization derivative multiplies an orthogonal term and drops out. Divide by $L$ for a unit tangent. The sphere factor is independent and contributes no other terms.

Every cofactor vanishes at rank at most one. Using arc length around the circle leaves the local spatial product of a line and a unit sphere. Apply (75).

At $x=\pi/2$, the first entry goes from zero at $s=0$ to minus one half at $s=\pi/2$. The tilted family fails the rest condition of Theorem 41.

Lean  [Tilt.bending](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphStrain.lean#L30) · [Tilt.differs](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphStrain.lean#L45) · [Tilt.flat_compound](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphStrain.lean#L49) · [Tilt.gauss](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphStrain.lean#L57)

---

## 85　Bounding the proper circumference analytically

Put $\ell(s)=\int_0^{2\pi} L\,dx$. Because $0\le v^2\le1/4$, comparison of squares gives

$$
1-v^2\le L\le 1-v^2/2 .
\tag{146}
$$

**Lemma 68. Circumference bounds.** On every leaf,

$$
2\pi-\tfrac\pi4\sin^2s\le\ell(s)
 \le 2\pi-\tfrac\pi8\sin^2s .
\tag{147}
$$

**Proof.** For every constant $a$, a primitive of $1-av^2$ is

$$
x-\frac{a\sin^2s}{4}\left(\frac x2+\frac{\sin 2x}{4}\right).
\tag{148}
$$

Evaluate at both ends of the period and integrate (146). In particular $\ell(0)=2\pi$ and $\ell(\pi/2)$ lies between seven eighths and fifteen sixteenths of that initial value. Every leaf has strictly positive circumference.

These bounds establish a strict difference without relying on a numerical evaluation of an elliptic integral.

Lean  [Tilt.bounds](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphClock.lean#L74) · [Tilt.total](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphLength.lean#L47) · [Tilt.range](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphLength.lean#L56) · [Tilt.later](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphLength.lean#L74)

---

## 86　Any density using only the sectional matrix

**Theorem 69. Slice obstruction.** Let $w$ be any single-valued real function of a symmetric three by three matrix. Use it unchanged on each leaf and integrate against proper volume. Write

$$
E_w(s)=\int_0^{2\pi}4\pi L(s,x)\, w(J(s,x))\,dx .
\tag{149}
$$

Then

$$
E_w(0)=E_w(\pi/2)\ \Longleftrightarrow\ w(J_0)=0.
\tag{150}
$$

**Proof.** Lemma 67 makes the function value in the integrand constant, hence

$$
E_w(s)=4\pi w(J_0)\ell(s).
\tag{151}
$$

By Lemma 68 the two circumferences differ. Equal readings force a zero constant. Conversely this gives zero on every leaf.

No continuity, linearity or positivity of $w$ is needed. Additional reference vectors, derivatives or nonlocal inputs enlarge the class of candidates.

Lean  [Tilt.factor](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/LeafTotals.lean#L28) · [Tilt.obstruction](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/LeafTotals.lean#L34) · [Tilt.all_zero](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/LeafTotals.lean#L39) · [Tensor.separated](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ProductConnection.lean#L60)

---

## 87　A finite discrepancy on actual balances

**Corollary 70. Quantitative discrepancy.** The work density of Theorem 34 at $J_0$ has positive value $\sqrt{1+4/5}$. Take whole-leaf reports $E_0,E_1$ from any two passing instruments at zero and $\pi/2$ respectively. Then

$$
0<E_1<E_0,\qquad E_0/16\le E_0-E_1\le E_0/8 .
\tag{152}
$$

![Figure 9. Three leaves in the same spacetime on the left. The right compares normalized work with an integral using a reference direction.](calibration-slice.svg)

**Proof.** Theorem 42 fixes a unique report on each leaf. Use (151), multiply the bounds of Lemma 68 by the common factor and rearrange.

Lean  [Tilt.work](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/GraphStrain.lean#L71) · [Tilt.unique](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/LeafTotals.lean#L65) · [Tilt.discrepancy](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/LeafTotals.lean#L69) · [Tilt.nonzero](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/LeafTotals.lean#L48)

---

## 88　What a reference direction changes

**Proposition 71. Reference integral.** Retain the original metric's unit time vector $T_0$. Use it for one of the two normal projections. Then on every leaf,

$$
Q(s)=\int_0^{2\pi}4\pi L\,G(n,T_0)\,dx=8\pi^2 .
\tag{153}
$$

**Proof.** Equations (142) and (143) give

$$
G(n,T_0)=1/L,\qquad G(n,n)=1 .
\tag{154}
$$

Since $L>0$, the denominator in the first expression cancels the proper volume factor. Integrate the resulting constant.

The two integrals answer different measurement questions. One takes both projections along the current normal. The other takes one projection along a common spacetime direction. This solution admits natural rest observers for the comparison.

A general system need not supply such a direction. The conserved sum has provided no selection rule for it.

Lean  [Tilt.compensated](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/LeafTotals.lean#L81) · [Tilt.projection](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ProductGravity.lean#L65) · [Tensor.projection](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ProductConnection.lean#L50)

---

## 89　Four separate independence questions

**Scanning.** At fixed detector probability, ask if spatial order matters. When the observation time varies too, uniform tightness decides whether the disturbances of §29 vanish in the prescribed limit.

**Stroke.** At fixed terminal loads, ask if the applied force path matters. Section 42 uses the constitutive tests and the doubling test.

**Endpoints.** Repeat the same mechanical experiment with a different action endpoint function. The observables of §45 persist.

**Synchronization.** Change simultaneity across space. Even if the other three questions are settled, Theorem 69 still applies. A proposal with positive density and proper volume must specify the family of slices on which it asserts conservation.

Lean  [Scale.absolute](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoublingTest.lean#L60) · [Pilot.calibrated](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CalibratedWork.lean#L38) · [Sampling.criterion](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DetectorTest.lean#L86) · [Tilt.obstruction](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/LeafTotals.lean#L34)

---

## 90　The spatial limit that still remains

**Noncompact case.** In the [network supplement](https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/NETWORK.en.md), the axial clock density $(1+x^2)^{-2}$ is integrable. The sectional matrix has unit trace and the transverse area is $4\pi$. Already within axial radius $R$,

$$
E([-R,R])\ge 8\pi R,\qquad
4\pi\int_{\mathbb R}(1+x^2)^{-2}\,dx=2\pi^2 .
\tag{155}
$$

The first integral in (95) diverges here. The total clock count is finite and a clock-weighted average may stabilize. Proper volume integration still has no finite limit.

**Compact case.** The obstruction in §86 needs no infinity at all. The example uses smooth densities on compact leaves.

Thus specifying a detector probability, proving integrability and specifying simultaneity are separate tasks. A normalized mean need not be an additive extensive total.

Lean  [Patch.finite](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockBulk.lean#L67) · [Patch.zero](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockBulk.lean#L87) · [Tilt.compensated](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/LeafTotals.lean#L81) · [Population.coexist](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FiniteClock.lean#L94)

---

## 91　An independent experimental protocol

**Preparation.** Check that all three reference half chords are nonzero. Measure port probabilities against phase. Recover positions from current and density gradient on the rod. Fix the reception weights before the test.

**Transfer.** Compare (39) for two preparations with (41) for a transmitted pair. Under a finite time budget measure the tail weight for distant interference and report the error using (61).

**Calibration.** Test the needle unloaded and under two proportional load pairs as in §§39–40. Measure the spectral response to virtual changes of scale independently.

**Prediction.** Substitute the data in (90). Compare against an observed stroke and separately test N. A discrepancy can then be investigated through marker transfer, material response and curvature input.

Lean  [Standards.complete](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BulkLaw.lean#L33) · [Trial.retained](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/PhysicalReception.lean#L32) · [Scale.selects](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/DoublingTest.lean#L48) · [Trial.recovered](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockEnergy.lean#L82)

---

## 92　From local action to distinguishable histories

**Local action.** The pointer or stress tests in the [network supplement](https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/NETWORK.en.md) bound local strength using the medium and an accessible local channel. A boundary condition of zero flow alone places no limit on how rapidly an internal operation can run in a small region.

**Distinguishable pasts.** In the translating fields the continuity equation recovers velocity from current. The port law selects a unique trajectory. References turn differences into conserved dimensionless contrast and a marker carries it to the terminal. Equation (42) makes one zero reading a test of equality of all specified fields.

**Resolution.** No uniform phase tolerance holds near reference degeneracy. A real instrument should report an uncertainty interval and whether it excludes zero. Exact zero testing goes beyond a finite sample.

Lean  [Carriers.identifies](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L98) · [Standards.physical](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L132) · [Standards.complete](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BulkLaw.lean#L33) · [Closing.instability](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClosingClocks.lean#L137)

---

## 93　Proof chain for the static whole-space equality

Follow the static argument in the [proof index](https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/CALIBRATION.proofs.md). The diagram uses short names within the namespace given there.

```text
Frame.conserved
  Frame.static
    Frame.fixed  +  Frame.rest
    Frame.directional
      Trial.law
        Patch.value
        Trial.transports
          Trial.transfer
            Trial.conserved
              Standards.conserved
                Standards.outputs
```

Read upwards. Common feedback fixes reference directions. Quantum optimization and transmission recover the source. The balance gives an independent geometric report. The normal constraint joins them. Static rulers equate the two results before integration.

Section 60 supplies a separate control proof that does not invoke reference clock conservation.

Lean  [Frame.conserved](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BulkLaw.lean#L87) · [Frame.control](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockBulk.lean#L115) · [Trial.transfer](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ClockCode.lean#L106) · [Standards.conserved](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ReferenceMotion.lean#L92)

---

## 94　What Lean actually checks

**Analysis.** Real derivatives, continuity, monotonicity, series, probability tails, causal reach and integral bounds use exact objects. The spatial limits retain their universal quantifiers.

**Quantum.** The arguments use the complex operator algebra and infinite array of the network supplement. The transfer theorem gives the specified optimal gain. It supplies no general solution for the joint supply state and gravitational field of an arbitrary apparatus.

**Gravity.** Starting from the given frame or spherical connection data, the proofs contract curvature, test every tensor component and verify the scale equations of the examples. Spatial quotients, physical interpretation of charts and instrument realization also rely on arguments in the text.

**Scope.** The proofs check implications. Physical inputs D, N and P each require measurement.

Lean  [Tensor.components](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/FrameTensor.lean#L28) · [Tensor.archived](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/ProductConnection.lean#L32) · [Tensor.calibrated](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/TensorReading.lean#L50) · [Tensor.fails](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/TensorReading.lean#L45)

---

## 95　From source to kernel replay

**Version.** The run uses Lean 4.24.0 with the repository's pinned Mathlib. The network supplement adds 42 modules with 745 named theorems and this supplement adds 39 modules with 313. Together the additions to version 5.5 comprise 1,058 named theorems.

**Replay.** The [checker](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/check_calibration.py) compiles all 97 supplement files in a fresh directory with warnings as errors and checks their axiom reports. The [replay](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CalibrationAudit.lean) retains only upstream dependencies in its base environment and rechecks 22,148 declarations in 854 project modules, including 15,143 theorem constants. One theorem identical to an upstream result is replayed under a fresh name.

**Accounting.** Constants include generated terms. Only propositional extensionality, classical choice and quotient soundness occur transitively. The [log](https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/CALIBRATION.txt) and [index](https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/CALIBRATION.proofs.md) pair each new theorem with its axiom report.

---

## 96　Checking for bypasses in the proof

**Coverage.** The 97 roots cover 313 named theorems. The checks cover 3,046 internal pairs and 58 selected external pairs, 3,104 in all. Another list specifies 300 internal links from 73 critical conclusions. There are 4,671 prohibited targets across 118 groups.

**Cuts.** For 83 triples, first require reachability from start to end. Then delete the outgoing edges of the middle result. Reachability must fail. For example, removing source transfer must disconnect the static total proof from reference clock response.

**Parallel derivations.** Section 76 has two routes to calibration. Ten direct citation checks catch missing branches. Graph checks detect changes in proof structure. Physical independence still needs the operational analysis in §51.

Lean  [Frame.predict](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BulkLaw.lean#L69) · [Pilot.static](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/CalibratedWork.lean#L61) · [Mix.actual](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialWork.lean#L35) · [Mix.loaded](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/BiaxialBand.lean#L62)

---

## 97　Negative controls and independent coordinates

**Modified copies.** The [checker](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/check_calibration.py) injects 370 faults into parsed test copies. These comprise one wrong module, two reports with an extra axiom, 73 broken paths, 118 forbidden dependencies, 83 missing routes, 83 bypasses and 10 direct citation deletions. Each test checks the rejection reason.

**Independent calculation.** The [symbolic program](https://github.com/beiyu252/papers/blob/00c7c9b6960d556d098c427d9c902399dddd6325/symmetry-order/verification/calibration_cases.py) runs 1,969 positive checks in 61 groups and 292 negative checks in 15 groups. It recomputes connections and Ricci tensors in coordinates for an anisotropic torus with variable lapse and a product spacetime with off-diagonal metric terms from tilted synchronization.

**Interpretation.** Examples catch errors of sign, coefficient and lapse conversion. Universal statements and infinite limits use formal arguments. These counts remain separate.

---

## 98　Reproducing the experiments and proofs

Open the [environment guide](https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/README.en.md) in the verification directory. The first run needs the pinned toolchain and mathematical library. Run in order

```sh
python -m pip install -r requirements.txt
cd formal
lake exe cache get
lake build SymmetryOrder
cd ..
python check_calibration.py --lean
```

The final line should read CALIBRATION VERIFICATION PASSED. Omitting the last option checks finite examples and inventories only. Also run

```sh
python calibration_plot.py --check
node check_calibration.mjs
python check_calibration_editions.py --pdf
```

These check [figures](https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/calibration_plot.py), [six experiments](https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/check_calibration.mjs) and [both editions](https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/check_calibration_editions.py). The [interactive page](https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/calibration.html) works offline. The numerical regression makes 1,028,604 comparisons on 198,406 samples. Small screens were also tested in both languages. Floating point tests check the demonstration alone.

---

## 99　Conclusions and scope for falsification

**Conservation.** Commonly driven references encode historical differences between specific gravitational fields in present readings. Complete marker transmission preserves the distinction. Causal coverage and appropriate initial weights turn pointwise decay at distant stations into a reception limit.

**Gravitational work.** After tests of doubling, material response and field constraints, Theorem 44 gives static conservation and a dynamic scale law. Theorem 49 and Proposition 62 give actual power. Without material response, identical directional data can correspond to opposite power.

**Universality.** Isolation alone supplies no readout dynamics, spatial integrability or preferred slicing. Both information shares use the same units in the specified experiments. This leaves an absolute total energy for arbitrary quantum and gravitational systems unestablished.

[Main paper](https://github.com/beiyu252/papers/blob/main/symmetry-order/paper.en.md) · [Network supplement](https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/NETWORK.en.md) · [Proof index](https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/CALIBRATION.proofs.md)

---

## 100　References on common drive and tightness

References [1–3] give the background on integrals and group actions for sinusoidal oscillators. We prove invariance directly with whole turns recorded. Reference [4] gives context for tightness. Sections 29–31 prove the discrete criterion directly.

**[1]** Shinya Watanabe, Steven H. Strogatz. Integrability of a globally coupled oscillator array. *Physical Review Letters* **70**, 2391–2394 (1993). [DOI](https://doi.org/10.1103/physrevlett.70.2391)

**[2]** Shinya Watanabe, Steven H. Strogatz. Constants of motion for superconducting Josephson arrays. *Physica D* **74**, 197–253 (1994). [DOI](https://doi.org/10.1016/0167-2789(94)90196-1)

**[3]** Seth A. Marvel, Renato E. Mirollo, Steven H. Strogatz. Identical phase oscillators with global sinusoidal coupling evolve by Möbius group action. *Chaos* **19**, 043104 (2009). [DOI](https://doi.org/10.1063/1.3247089)

**[4]** Yu. V. Prokhorov. Convergence of Random Processes and Limit Theorems in Probability Theory. *Theory of Probability & Its Applications* **1**, 157–214 (1956). [DOI](https://doi.org/10.1137/1101016)

---

## 101　References on quantum measurement and propagation

References [5,6] discuss estimation and distinguishability. Section 21 uses a specific square loss. Reference [7] concerns quantum limits of spacetime measurement. Section 34 studies permitted transfers with delays. Reference [8] gives context on propagation in quantum spin systems.

**[5]** S. Personick. Application of quantum estimation theory to analog communication over quantum channels. *IEEE Transactions on Information Theory* **17**, 240–246 (1971). [DOI](https://doi.org/10.1109/tit.1971.1054643)

**[6]** W. K. Wootters. Statistical distance and Hilbert space. *Physical Review D* **23**, 357–362 (1981). [DOI](https://doi.org/10.1103/physrevd.23.357)

**[7]** H. Salecker, E. P. Wigner. Quantum Limitations of the Measurement of Space-Time Distances. *Physical Review* **109**, 571–577 (1958). [DOI](https://doi.org/10.1103/physrev.109.571)

**[8]** Elliott H. Lieb, Derek W. Robinson. The finite group velocity of quantum spin systems. *Communications in Mathematical Physics* **28**, 251–257 (1972). [DOI](https://doi.org/10.1007/bf01645779)

---

## 102　References on matter, gravity and rest

Reference [9] treats relativistic elasticity. Section 74 specifies a particular response to rulers. References [10,11] address gravitational initial data and fluctuations. Standard static spacetime terminology in [12] differs from the directional condition (91).

**[9]** Brandon Carter, H. Quintana. Foundations of general relativistic high-pressure elasticity theory. *Proceedings of the Royal Society of London A* **331**, 57–83 (1972). [DOI](https://doi.org/10.1098/rspa.1972.0164)

**[10]** Yvonne Choquet-Bruhat, Robert Geroch. Global aspects of the Cauchy problem in general relativity. *Communications in Mathematical Physics* **14**, 329–335 (1969). [DOI](https://doi.org/10.1007/bf01645389)

**[11]** Bei Lok Hu, Enric Verdaguer. Stochastic Gravity: Theory and Applications. *Living Reviews in Relativity* **11**, 3 (2008). [DOI](https://doi.org/10.12942/lrr-2008-3)

**[12]** Miguel Sánchez. On the geometry of static spacetimes. *Nonlinear Analysis: Theory, Methods & Applications* **63**, e455–e463 (2005). [DOI](https://doi.org/10.1016/j.na.2004.09.009)

---

## 103　References on distinct gravitational energy problems

References [13,14] concern quasilocal energy and references. The positive mass results [15,16] use their own geometric and asymptotic hypotheses. Sections 65–66 study work in compact universes without identifying it with asymptotically flat mass.

**[13]** J. David Brown, James W. York. Quasilocal energy and conserved charges derived from the gravitational action. *Physical Review D* **47**, 1407–1419 (1993). [DOI](https://doi.org/10.1103/physrevd.47.1407)

**[14]** László B. Szabados. Quasi-Local Energy-Momentum and Angular Momentum in General Relativity. *Living Reviews in Relativity* **12**, 4 (2009). [DOI](https://doi.org/10.12942/lrr-2009-4)

**[15]** Richard Schoen, Shing-Tung Yau. On the proof of the positive mass conjecture in general relativity. *Communications in Mathematical Physics* **65**, 45–76 (1979). [DOI](https://doi.org/10.1007/bf01940959)

**[16]** Richard Schoen, Shing-Tung Yau. Positivity of the Total Mass of a General Space-Time. *Physical Review Letters* **43**, 1457–1459 (1979). [DOI](https://doi.org/10.1103/physrevlett.43.1457)
