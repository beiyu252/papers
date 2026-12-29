# From clock fluctuations to gravitational work

**How much history does isolation protect?**

Preprint　·　Symmetry–order conservation, supplement 5.5　·　29 December 2026

**Abstract.** Take a space with all directional lengths fixed. Impose Einstein's equations, exclude signals from either infinite end and conserve a finite clock population. Two smooth gravitational histories can still agree throughout a final interval. We give the fields explicitly and identify a missing current response.

We study three independent tests. A shear wave bounds local interactions. Interference at one rod resolves the clock history on a tube. A two-load force probe assigns work from a physical zero. On the specified infinite quantum networks, two optimal prediction gains have constant sum. A loss in that experiment bounds the error in reading a source.

**Scope.** We obtain conditional static conservation and a triaxial law. Positive work per length can still make the spatial total infinite. The proposed tests are falsifiable physical inputs. Their universality remains open.

[Paper](https://github.com/beiyu252/papers/blob/main/symmetry-order/paper.en.md)　[Clock supplement](https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/CONTROL.en.md)　[Proof index](https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/NETWORK.proofs.md)　[Lab](https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/network.html)

---

## 1　Three conservation questions

**Isolation.** Set the external drive ports to zero. Over the time window in question exclude a causal path from a spatial end into a finite region. Include the apparatus, controller and clock. Rates may differ across clocks and vary in time. On a compact space without boundary there is no end to check.

**Identifiability.** Can one recover the entire set of tests on two preparations? Can two histories of the same equations meet on a slice? The first question concerns quantum transmission. The second also concerns the equations for gravity and matter. Both enter a general claim.

**Energy.** Even perfect recovery of a dimensionless score leaves a choice of source, a force standard and a rule for adding measurements across space. Each step has its own failure example.

We set $c=\hbar=1$, use signature $(-,+,+,+)$ and write $\gamma=8\pi G$. Static means fixed lengths in every material direction. We impose no time-translation symmetry, asymptotic flatness or prior energy conservation.

Lean  [Machine.sealed](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Unmarked.lean#L51) · [Family.determines](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L141) · [Population.coexist](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FiniteClock.lean#L94)

---

## 2　Two independent optimizations

For two preparations $\rho,\sigma$ of the same system, use a self-adjoint test $b$ to predict equally likely signs $+1,-1$. Define the signal, the quadratic term and the gain over predicting zero.

$$
\ell(b)=\tfrac12(\rho-\sigma)(b),\quad
Q(b)=\tfrac12(\rho+\sigma)(b^2).
\tag{1}
$$

$$
G(b)=2\ell(b)-Q(b),\qquad I=\tfrac12\sup_b G(b).
\tag{2}
$$

Nonnegative mean squared error gives $0\le I\le1/2$. Let $V$ be the additive subgroup of tests respecting the experimental symmetry. Select a baseline in this subgroup and permit an arbitrary correction $z$.

$$
S_0=\tfrac12\sup_{b\in V}G(b),\quad
O_0=\tfrac12\inf_{b\in V}\sup_z[G(b+z)-G(b)].
\tag{3}
$$

**Proposition 1. Decomposition.** Both gains are nonnegative and $S_0+O_0=I$. At each baseline the corrected test ranges over the full space. Hence the inner supremum equals $2I-G(b)$. Take the infimum over baselines. No optimum need be attained.

This is a decomposition at one time. Conservation requires recovery of tests and their squares under evolution. The experiment is relative to the chosen preparations and tests.

Lean  [Hybrid.sum](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L43) · [Hybrid.order](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L45) · [Hybrid.amount](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L77)

---

## 3　A test that includes backreaction

Take three operators $T_d,T_c,T_k$ for the device, controller and clock in common units. A cross term $T_\times$ appears when arms combine. Normalize by laboratory units. In the actual contact state $\omega$ measure

$$
T=T_d+T_c+T_k+T_\times,\qquad
m=\omega[(X+\lambda T+\alpha\mathbf1)^2]+R.
\tag{4}
$$

Here $X$ measures geometry, $R\ge0$ captures additional spread, and $\lambda,\alpha$ are settings. Self-adjointness ensures $m\ge0$. Expanding the square retains correlations. Squaring a sum of separate means generally loses information.

**Definition 1. Joint symmetry and order.** Use two scoring arms $b,d$. Include the factor of one half from (3) in the new payoff

$$
F_m(b,d)=\tfrac12[2\ell(b)-Q(b)-mQ(d)].
\tag{5}
$$

The symmetric test requires $b\in V$ and $d=b$. Its optimal gain is $S$. Independently optimize residual gains of arbitrary two-arm corrections to those baselines. The infimum as in (3) gives $O$. Both are defined by observable losses. A microscopic model for $T$ follows.

Lean  [Bench.channel](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Controller.lean#L198) · [Bench.gains](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Controller.lean#L221) · [Family.price](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L122) · [Family.measured](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L129)

---

## 4　What the symmetric test retains

Write $a$ for a signed reading of the clock field. Let tests depend on that reading. At realized labels related by reflection, require the restricted test to give the same operator.

$$
|a|=|a'|\ \Longrightarrow\ b(a)=b(a').
\tag{6}
$$

**Theorem 2. Cost and reflection.** For single-arm gains $S_0,O_0$ under this restriction, the joint definition gives

$$
S=\frac{S_0}{1+m},\qquad O=O_0+\frac{mS_0}{1+m},\qquad S+O=I.
\tag{7}
$$

**Proof.** The restricted payoff satisfies

$$
(1+m)F_m(b,b)=G((1+m)b)/2.
\tag{8}
$$

The restriction is stable under real scaling, so the substitution works both ways. In the full test the second arm can be zero, giving supremum $I$. Apply the correction argument of Proposition 1.

A pair on one label gives the usual quantum gain. Distinct labels permit a signed identity test with total $1/2$. Geometric discrimination can thus mask a difference of quantum sources. We compute the resulting source error below.

Lean  [Hybrid.gain](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L47) · [Hybrid.split](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L81) · [Hybrid.fibre](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L91) · [Hybrid.distinct](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L106)

---

## 5　What conservation must pass

Let $U$ pull final observables back to the initial time. A surjection preserving addition, unit, product and adjoint recovers tests and squares. Average a preimage with its adjoint to obtain a self-adjoint preimage. It follows that

$$
I(\rho\circ U,\sigma\circ U)=I(\rho,\sigma).
\tag{9}
$$

By Theorem 2, the two costs, strains and reflection classes may differ. With the evolved preparations and available tests,

$$
S_t+O_t=S_s+O_s.
\tag{10}
$$

**Positive task.** Derive surjectivity on the infinite network from contact dynamics. Then exclude merging gravitational histories by a one-rod test. Check both external driving and signals from infinity.

**Converse test.** If distinct histories attain the same complete state on a slice, an instantaneous score vanishing on twins and positive on every distinct past cannot be conserved. We exhibit the fields. Retaining a separate past label changes this question.

Lean  [Array.history](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L658) · [Array.past](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L662) · [Family.inversion](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L118) · [Family.weighted](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L114)

---

## 6　Three wirings of one source

Take joint amplitudes $d,c,k$ of the device, controller and clock, with $B=B^*=B^{-1}$ on the working port. Set $[a]=a^*a$ and $\{a,b\}=a^*b+b^*a$. Angle brackets refer to a single contact state. Write

$$
D=\langle[d]\rangle,\quad C=\langle[c]\rangle,\quad
K=\langle[k]\rangle,\quad J=\langle\{c,Bk\}\rangle .
\tag{11}
$$

Take a clock reserve parameter $u\ge0$. Require the normal source in working mode and the two comparison readings to satisfy

$$
M=D+C+(1+u)^2K+J ,
\tag{12}
$$

$$
W_\pm=D+\langle[c\pm k]\rangle+u(u+2)K .
\tag{13}
$$

**Physical input.** Over proper duration $h$ the half-difference and external signal $e$ drive a turn. The sign of the frequency selects its orientation. Closing the port gives

$$
f=(W_- - W_+)/2=-\langle\{c,k\}\rangle .
\tag{14}
$$

The working reading is the expectation of $[d]+[c+Bk]+u(u+2)[k]$ and is nonnegative. This model connects the gravitational source to the rotation while permitting separate measurements. It sets no direct bound on frequency.

Lean  [Source.expand](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Controller.lean#L104) · [Source.measured](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Controller.lean#L109) · [Source.contact](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Controller.lean#L114) · [Contact.zero_input](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Controller.lean#L302)

---

## 7　Reading a joint source

Use the same finite set of Kraus operators $z_i$ on the two arms. Define

$$
\sum_i z_i^*z_i=\mathbf1,\qquad
\sum_i [z_i a]=[a].
\tag{15}
$$

$$
T_i=[z_i d]+[z_i(c+Bk)]+u(u+2)[z_i Bk].
\tag{16}
$$

**Proposition 3. Recombination.** Real gains $g_i$ give a self-adjoint reading $T(g)=\sum_i g_i T_i$ for (4). Unit gains recover the full working source operator, of mean $M$.

**Proof.** Combine the arms before reading the second square. Completeness retains the interference. The third square uses $[Bk]=[k]$. Sum the three terms. The second moment of a weighted reading also retains ordered products across channels.

For scalar geometry $X$ one can offset the joint mean in (4) and measure fluctuations. Even when the field equation uses only the mean, the cost can be large. Distant stations will give an unbounded sequence.

Lean  [Meter.resolution](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L63) · [Meter.coherent](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L74) · [Meter.normal](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L206) · [Meter.gains](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L210)

---

## 8　Contrast between the two arms

Let $p$ be the distribution on the isolated controller arm and $q$ that on the working clock arm. Specify the unnormalized counts by

$$
\langle[z_i c]\rangle=Cp_i,\qquad
\langle[z_i Bk]\rangle=Kq_i .
\tag{17}
$$

If one arm has zero intensity, any normalized law represents it. This avoids division by zero. Define affinity and contrast by

$$
A=\sum_i\sqrt{p_i q_i},\qquad
\delta=1-A=\tfrac12\sum_i(\sqrt{p_i}-\sqrt{q_i})^2 .
\tag{18}
$$

This is a normalization of squared Hellinger distance. It lies between zero and one, vanishes exactly for identical laws and varies continuously with both probability vectors.

**Lemma 4. Common postprocessing.** For a common stochastic report $R$ we have $\delta(pR,qR)\le\delta(p,q)$. At each output $j$ apply Cauchy–Schwarz,

$$
\sum_i\sqrt{p_i q_i}\,R_{ij}
\le \sqrt{(pR)_j(qR)_j} .
\tag{19}
$$

Sum over outputs. Mixing reports can only weaken the rate constraint obtained from contrast.

Lean  [Law.difference](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L98) · [Law.zero](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L110) · [Law.coarser](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L385) · [Law.continuous](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L401)

---

## 9　A sharp rate bound from the pointer

Put $L=2\sqrt{CK}$. The cross term of the working arms satisfies the visibility bound

$$
|J|\le LA,\qquad |f|\le L .
\tag{20}
$$

**Proof.** For any amplitudes $a,b$, the quadratic $\langle[a+t b]\rangle$ is nonnegative for every real parameter. Its discriminant bounds the mixed term by twice the product of root mean squares. Apply this per outcome and sum. Apply it directly to (14) for the second bound.

**Theorem 5. Pointer bound.** With the external port closed,

$$
D+(u+\delta)|f|\le M .
\tag{21}
$$

Expand the following remainder. Every term is nonnegative.

$$
\begin{aligned}
M-D-(u+\delta)|f|
&=(\sqrt C-(1+u)\sqrt K)^2\\
&\quad+J+LA\\
&\quad+(u+\delta)(L-|f|).
\end{aligned}
\tag{22}
$$

The result permits noncommuting amplitudes and general joint states. When both reserve and contrast vanish it bounds only the direct device cost. To test the coefficient we now build a source attaining equality.

Lean  [Trials.each](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L149) · [Trials.visibility](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L158) · [Trials.residual](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L164) · [Trials.bound](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L176)

---

## 10　Equality for every pair of laws

Given any finite laws $p,q$, take real nonnegative unit vectors $x_i=\sqrt{p_i},y_i=\sqrt{q_i}$ in complex Euclidean space. Their sum is nonzero and their inner product is the affinity. Put

$$
B=2P_{x+y}-\mathbf1,\qquad Bx=y,\qquad B^2=\mathbf1 ,
\tag{23}
$$

where $P$ denotes orthogonal projection. Read coordinate projections in state $x$. For real $r,s$ take

$$
d=s\mathbf1,\quad c=-(1+u)r\mathbf1,\quad k=r\mathbf1 .
\tag{24}
$$

The isolated arms have the prescribed laws. Substitution gives

$$
f=2(1+u)r^2,\qquad J=-2(1+u)r^2 A .
\tag{25}
$$

All three terms in (22) vanish. Taking $r\ne0$ rules out every larger coefficient.

**Implication.** With a closed port and no floor on reserve or contrast we can hold $M=1$ at arbitrarily large frequency. A source attaining equality need not pass a further test of material response to shear. The two model classes can have different rate bounds.

Lean  [Sharp.sends](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L262) · [Sharp.reads](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L319) · [Sharp.equality](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L328) · [Sharp.maximal](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L364)

---

## 11　From samples to a whole interval

Fix a finite alphabet for one link. Log the two sets of probabilities as continuous functions of reference time. They must agree with actual readings at pulse times. Define

$$
\eta(t)=u+\delta(p(t),q(t)),\qquad
\eta_*=\min_{t\in[t_0,T]}\eta(t).
\tag{26}
$$

**Corollary 6. Closed interval test.** If $u>0$ or the two laws differ everywhere on the closed interval, then $\eta_*>0$. At each sealed contact,

$$
|f_n|\le (M_n-D_n)/\eta_*\le M_n/\eta_* .
\tag{27}
$$

**Proof.** Square roots of probabilities and their finite sums are continuous. Compactness gives the minimum. A zero minimum would give identical laws and zero reserve there. Apply Theorem 5.

This does not prescribe one common positive threshold for all links. Their minima can be arbitrarily small. Checking only the sampled pulses misses a possible zero at an accumulation point.

Lean  [Law.positive](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L124) · [Log.minimum](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L426) · [Log.positive](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L445) · [Log.rate](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L447)

---

## 12　Example 1. A blind endpoint

Use one qubit. Set $u=D=e=0$ and swap the coordinates with $B=\sigma_x$. Take

$$
t_n=\tfrac\pi2(1-2^{-n}),\quad
\delta_n=2^{-n-1},\quad \Delta t_n=\pi\delta_n/2 .
\tag{28}
$$

Put $r_n=\sqrt{\delta_n(2-\delta_n)}$ and use the two arm distributions

$$
p_n=\tfrac12(1+r_n,1-r_n),\qquad q_n=(p_{n,2},p_{n,1}).
\tag{29}
$$

Number the entries from one. Use componentwise square roots of $p_n$ as input, clock amplitude $k_n=(2\delta_n)^{-1/2}\mathbf1$ and its negative for the controller. Evaluate the affinity and the working load.

$$
A_n=1-\delta_n,\qquad M_n=1,\qquad f_n=1/\delta_n .
\tag{30}
$$

The probability records extend continuously to $T=\pi/2$ by substituting $\delta(t)=1/2-t/\pi$ in the laws. The distributions differ on every pulse and agree at the endpoint. The required amplitudes and rate diverge.

The contact states calibrate successive pulses. The transport test follows a single observable. The example does not generate all calibrating states from a single autonomously evolving input state.

Lean  [Endpoint.continuous_ctl](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/BlindClock.lean#L105) · [Endpoint.law](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/BlindClock.lean#L156) · [Endpoint.present](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/BlindClock.lean#L161) · [Endpoint.calibration](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/BlindClock.lean#L180)

---

## 13　No terminal quantum map

By (28) and (30), every turn has angle $\pi/2$. Up to a phase irrelevant to conjugation, each gate swaps the coordinates. Pull back $P=|0\rangle\langle0|$ repeatedly.

$$
\|U_{n+1}P-U_n P\|=\|B P B-P\|>0 .
\tag{31}
$$

There is no norm limit. Thus no terminal readout giving a norm limit on every input exists. The port stays closed throughout. Zero external drive alone cannot guarantee historical readout.

![Figure 1. Source and half modulus per unit rate at left. Log rate and elapsed time fraction at right.](network-pointer.svg)

A separate experiment in the next section measures the half modulus. This saturated family can pass the corresponding causal test only at unit contrast.

Lean  [Endpoint.angle](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/BlindClock.lean#L232) · [Endpoint.jump](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/BlindClock.lean#L266) · [Endpoint.unsettled](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/BlindClock.lean#L271) · [Endpoint.failure](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/BlindClock.lean#L283)

---

## 14　A differential strain test

**Proposal A.** Hold the working reflection, state and device fixed. A small shear $r$ changes the control amplitude to $(1+r)c$ and the clock amplitude to $(1-r)k$. This is a measurable material response. Neither the source nor the angle is held fixed by the law.

Expanding the working load gives an exact quadratic.

$$
M(r)=M+L_s r+\tfrac12\mu r^2,
\tag{32}
$$

$$
L_s=2[C-(1+u)^2K],\quad
\mu=2[C+(1+u)^2K-J].
\tag{33}
$$

Reverse the clock amplitude alone and read $M_{\mathrm{rev}}$. The combined square in this wiring remains nonnegative. Hence

$$
\mu=2(M_{\mathrm{rev}}-D)\ge0 .
\tag{34}
$$

One can measure the same number without reversing the clock. At any nonzero test strain,

$$
\mu=[M(r)+M(-r)-2M(0)]/r^2 .
\tag{35}
$$

A discrepancy refutes the amplitude model. The test detects cancelling amplitudes even for identical arm labels.

Lean  [Elastic.series](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ElasticClock.lean#L46) · [Elastic.reverse](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ElasticClock.lean#L52) · [Elastic.positive](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ElasticClock.lean#L65) · [Elastic.modulus_read](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ElasticClock.lean#L87)

---

## 15　Testing the modulus by propagation

**Proposal B.** Freeze the background in a local frame. For a sample with $L_s=0$ let $\Pi$ denote transverse pressure integrated over the same volume. Require $0<M+\Pi$ and $\Pi\le M$. Test the local momentum equation for displacement $\xi$,

$$
(M+\Pi)\xi_{tt}=\partial_z M'(\partial_z\xi).
\tag{36}
$$

**Lemma 7. Wave speed.** The harmonic family $\xi=A\cos(z-vt)$ solves this equation at all amplitudes and positions exactly when

$$
(M+\Pi)v^2=\mu .
\tag{37}
$$

**Proof.** The common cosine has coefficients $-A(M+\Pi)v^2$ and $-A\mu$. Evaluate at unit amplitude and zero phase for necessity. Substitute for sufficiency.

Equation (34) guarantees a real mode. Requiring all such speeds to stay within the light cone is equivalent to

$$
\mu\le M+\Pi\le2M .
\tag{38}
$$

The speed test concerns nondispersive modes of this local equation. Further degrees of freedom or dispersion call for another test. Closing a port supplies no such equation.

Lean  [Elastic.stress](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ElasticClock.lean#L78) · [Elastic.dispersion](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ElasticClock.lean#L139) · [Elastic.exists_mode](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ElasticClock.lean#L151) · [Elastic.cone](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ElasticClock.lean#L156)

---

## 16　A rate bound without a pointer

**Theorem 8. Shear bound.** Under A, B and the causal speed test, a closed port with $u\ge0$ satisfies

$$
D/2+(1+u)|f|\le M .
\tag{39}
$$

**Proof.** A combination of source and modulus cancels the interference. Use (20) and the arithmetic–geometric mean inequality.

$$
M+\mu/2=D+2C+2(1+u)^2K
\ge D+2(1+u)|f| .
\tag{40}
$$

By (38) the left side is at most $2M$. The bound remains informative at zero reserve with no pointer log.

**Sharpness.** For each $u$ take a qubit with $B=\sigma_x$ in the first basis state. Set $d=0,k=\mathbf1,c=-(1+u)\mathbf1$. Then $J=L_s=0$ and

$$
M=2(1+u)^2,\qquad f=2(1+u),\qquad \mu=2M .
\tag{41}
$$

Set $\Pi=M$. The mode has speed one and equality holds. Any larger rate coefficient rejects this admissible sample.

Lean  [Elastic.certificate](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ElasticClock.lean#L179) · [Elastic.local_rate](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ElasticClock.lean#L183) · [Edge.sharp](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrainClosure.lean#L45) · [Edge.necessary](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrainClosure.lean#L57)

---

## 17　Which test rejects the example?

Return to Example 1. Cancellation holds the mean at one, but the strain exposes two large amplitudes. By (30) and (33),

$$
\mu_n/2=(2-\delta_n)|f_n|=2/\delta_n-1>1 .
\tag{42}
$$

Even the largest permitted transverse pressure fails the speed test. This rejection can be observed on each pulse.

**Two sufficient conditions.** Use (27) with a pointer log or (39) with a shear response. When both are available, take the smaller bound. A material equation realizing $M$ in (39) turns a geometric reading into a proper rate bound.

In our unit-radius tube the field equations also force $L_s=0$. The remaining mechanics come from material tests. An angle bound on a reference clock requires multiplying (39) by a clock conversion factor, which can be unbounded in space.

We next find the finite region needed for a local observation.

Lean  [Edge.failure](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrainClosure.lean#L67) · [Response.equivalence](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StressField.lean#L74) · [Medium.control](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StressField.lean#L134) · [Machine.strength](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Unmarked.lean#L108)

---

## 18　From signal times to a network

Number sites and links separately by natural numbers. Link $e$ can connect any finite set $F_e$. Each site touches finitely many links. Each link has a positive delay $d_e$. We need no common upper bound on degree, support diameter or local rate.

**Backward tracing.** Start at site $v$ with nonnegative time remaining $r$. If two sites share a link and time permits, allow a step

$$
(v,r)\longrightarrow(w,r-d_e),\quad
v,w\in F_e,\quad d_e\le r .
\tag{43}
$$

Denote sites reachable from a finite set $S$ within budget $r$ by $B(S,r)$, including zero steps. Allow returns, repeated visits and steps staying at the same site.

**Definition 2. Causal coverage.** Every backward walk terminates. Equivalently no starting site admits an infinite walk of finite total delay. We first analyze possible signal paths. Later we derive coverage from light cones and rods.

This condition still permits arbitrarily many brief contacts that keep the signal local.

Lean  [Layout.earlier](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L42) · [Layout.Reach](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L54) · [Layout.ball](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L82) · [Layout.covered](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L46)

---

## 19　Finite reachable regions

**Theorem 9. Spatial criterion.** In the locally finite network just defined, causal coverage is equivalent to

$$
\forall v,\ r\ge0,\qquad B(\{v\},r)\ \text{finite} .
\tag{44}
$$

**Forward direction.** Order states by treating successors in (43) as smaller. Absence of infinite descent permits well-founded induction. Each state has finitely many immediate successors. Its reachable set lies in the union of its starting site and the reachable sets of the successors. The induction hypothesis gives a finite union of finite sets. Take another finite union for the starting sites.

**Converse.** An infinite walk stays inside one finite ball. Only finitely many links touch that ball, so all delays used have a positive lower bound $d$. After $n$ steps the remaining time satisfies

$$
0\le r_n\le r_0-nd .
\tag{45}
$$

This is impossible for large step counts. We only minimize delay inside a finite ball already located. A global minimum would exclude many redshift profiles.

Lean  [Layout.wellFounded](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L48) · [Layout.finite_from](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L98) · [Layout.delay_floor](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L124) · [Layout.coverage_iff](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L160)

---

## 20　Constructing a scalar witness

**Theorem 10. Scalar form.** Causal coverage is also equivalent to a site function $b$ satisfying

$$
\#\{v:b(v)\le r\}<\infty,\qquad
|b(w)-b(v)|\le d_e\quad(v,w\in F_e).
\tag{46}
$$

**Construction.** Express delays in a fixed time unit. Over all starting sites and budgets reaching $z$ take

$$
b(z)=\inf\{v+t:z\in B(\{v\},t),\ t\ge0\} .
\tag{47}
$$

The site itself supplies an admissible start. All costs are nonnegative. Extending a path increases the cost by the delay of that step. Take the infimum and interchange endpoints to get the second part of (46).

If $b(z)\le r<N$ for a natural number $N$, choose a cost strictly below $N$. Both its starting index and budget are below $N$. Theorem 9 gives finiteness. A cheapest path need not exist.

Conversely a bounded budget confines every path to a sublevel set. Apply (46) and Theorem 9. The enumeration helps construct a witness, but the criterion is invariant under relabeling.

Lean  [Layout.available](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L185) · [Layout.bound](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L195) · [Layout.edge](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L204) · [Layout.witnessed](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L212)

---

## 21　Two outcomes for accelerating clocks

On the half-line connect consecutive positive integers. Link $j$ has delay $d_j$. Starting at the first station, reaching station $n+1$ costs

$$
b(n+1)=\sum_{j=1}^n d_j .
\tag{48}
$$

A divergent sum gives a witness in (46). A convergent sum gives an infinite outward walk at finite cost. The individual delays may tend to zero in either case. The test therefore adds costs along paths.

![Figure 2. Harmonic and geometric delays at dyadic cutoffs. The right panel uses log lapse for three media with zero initial slope.](network-transit.svg)

The right panel anticipates the field equation calculation. A finite optical endpoint defeats this exclusion mechanism. If all gates are idle, the history is still recoverable.

Lean  [Layout.test](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L169) · [Layout.coverage_iff](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L160) · [Timeline.threshold](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MaterialLaw.lean#L156)

---

## 22　Simultaneous contacts

Assign to each site set $S$ a local algebra $\mathcal A(S)$. Inclusions of sets give inclusions of algebras. Disjoint regions commute. Finite-support probes are norm dense in the global $C^*$ algebra. Observables may be nonlocal limits.

The reference clock has countably many steps. Countably many links can act in a step provided their actual supports $D_{ie}$ are pairwise disjoint there. The matching may change at the next step. Let

$$
D_{ie}\subset F_e,\qquad B_{ie}\in\mathcal A(D_{ie}),
\qquad B_{ie}^2=\mathbf1 .
\tag{49}
$$

Suppressing a scalar phase, the gate produced by an actual contact has the form

$$
R=\cos\theta\,\mathbf1-i\sin\theta\,B,\qquad Ux=R^*xR .
\tag{50}
$$

Take signed angle $\theta=fh$. Disjointness implies commutation within a step. Gates missing a probe's support fix it. A gate and its inverse preserve each local algebra containing the gate's support.

We have not yet formed an infinite product. All estimates start with finite lists.

Lean  [Network.Local](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L220) · [Network.Array](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L339) · [Array.physical](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L371) · [Array.swap](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L395)

---

## 23　The inverse obeys the same delay

**Proposal C.** A gate can take an observable outside its region only when the step duration $\Delta_i$ is at least the delay $d_e$ of link $e$. Local transmission tests can check this. A short contact may still rotate a state at one site.

**Lemma 11. Inverse gate.** For (50) set $c=2\cos\theta$. Then

$$
U^{-1}x=U^2 x-(c^2-1)(Ux-x).
\tag{51}
$$

**Proof.** From $R+R^*=c\mathbf1$ obtain $R^2=cR-\mathbf1$. Substitute for the two squares in $U^2x$ and use unitarity to get (51). A linear subspace invariant under the forward gate is therefore invariant under its inverse.

Proposal C follows for the inverse. The proof uses the quadratic relation of a reflection. A general isometric embedding in infinite dimensions can lack an inverse, so norm preservation alone is insufficient.

To invert a finite network, reverse both the steps and each layer's list.

Lean  [Cone.back](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/CausalClock.lean#L329) · [Local.restore](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L241) · [Array.brief](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L390) · [Array.reverse](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L500)

---

## 24　One layer cannot relay a signal twice

**Lemma 12. One layer.** Let the probe be in $B(S,r)$. At step $i$ take a finite list containing every link touching this ball, without repetitions and in any order. All lists give the same probe, and

$$
U_i\mathcal A(B(S,r))
\subset\mathcal A(B(S,r+\Delta_i)).
\tag{52}
$$

**Proof.** Commute gates whose actual supports miss the original ball to act first. They fix the input and can be removed. Of the remaining gates, those that can enlarge support meet the delay test. Each has a site in the original ball, so its entire support lies in the enlarged ball.

Short contacts preserve the enlarged ball algebra. Long contacts have support inside it. This proves the inclusion. Disjointness prevents a newly reached site from relaying again in that layer. Commutation gives order independence.

Permitted link footprints can overlap. Disjointness concerns the parts actually used at the same step.

Lean  [Layer.sweep](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L267) · [Layer.switch](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L301) · [Layer.scan](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L311) · [Layer.pass](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L464)

---

## 25　From isolation to a finite region

Let $T$ bound the window duration and take nonnegative time steps. Require causal coverage and closed external ports. The first test concerns entry from a spatial end. The second concerns external drive.

**Theorem 13. Exact cuts both ways.** For any finite support $S$ take

$$
K(S,T)=\{e:F_e\cap B(S,T)\ne\varnothing\} .
\tag{53}
$$

This is a finite set. Once each step contains those links, adding others or reordering within that step leaves forward and inverse readings of the local probe unchanged. The conclusion holds simultaneously at all finite step counts.

**Proof.** Theorem 9 and local finiteness give the finite set. Apply Lemma 12 along the list. Its duration never exceeds $T$. For the inverse use Lemma 11 and invariance of duration under reversal. The cut may depend on region and time window, uniformly in the number of steps.

No summability of rates over space has been used. Excluding an infinite signal path confines each local experiment to finitely many links.

Lean  [Array.isolated](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L367) · [Array.two_scans](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L510) · [Array.finite_near](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L497) · [Array.stable_cut](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L625)

---

## 26　Rates on the reference clock

Let every link pass its own pointer or shear test. Proper duration is $h_{ie}=N_{ie}\Delta_i$ with $N_{ie}>0$. Require the normal source and lapse at contacts to lie below continuous envelopes $M_e(t),N_e(t)$ for that link. We derive them below from the tube field and cell volume.

**Theorem 14. Local bounds.** Write $p(g)=\max(1,\max_t g(t))$. Use the minimum in (26) for $a_e$ on a pointer link, and $1+u$ on an elastic link. Under isolation,

$$
C_e=\frac{p(M_e)p(N_e)}{a_e},\qquad
\max(|f_{ie}|,N_{ie}|f_{ie}|)\le C_e .
\tag{54}
$$

**Proof.** Port closure permits (27) or (39). The compact time window gives finite peaks. Maximize on the finite set (53), including one for the empty case, to bound all steps.

This controls the actual angular rate on each clock. It leaves rates arbitrarily far away free and does not bound the norm of the source operator by its mean.

Lean  [Certificate.rate](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ElasticClock.lean#L221) · [Array.cap](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L525) · [Array.ceiling](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L534) · [Array.strength](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L581)

---

## 27　Convergence through infinitely many steps

For one link, (50) and $|\sin y|\le |y|$ give

$$
\|U_{ie}x-x\|\le 2 C_e\Delta_i\|x\| .
\tag{55}
$$

Write the difference using the commutator of rotor and probe. The scalar cosine drops out. Conjugation is isometric, so add the errors along any finite layer list. The same estimate holds for inverse gates.

Fix a finite cut $K$. Let $U_{K,n}$ be the pullback for the first $n$ steps. For $m\ge n$, both directions obey

$$
\|U_{K,m}^{\pm1}x-U_{K,n}^{\pm1}x\|
\le 2\|x\|\sum_{e\in K} C_e\sum_{i=n}^{m-1}\Delta_i .
\tag{56}
$$

**Proof.** Add one layer at a time. For a new left factor use invariance of the input norm. For a right factor cancel the common isometry. Sum in time. The last sum is a difference of bounded monotone timestamps and vanishes uniformly in the upper endpoint.

Theorem 13 now reduces the limit on a local probe to completeness at a fixed finite cut.

Lean  [Array.jump](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L546) · [Array.single](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L556) · [Array.regular_cut](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L570) · [Array.direct](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L633)

---

## 28　The limit remains invertible

Let $U_n$ retain the first $n$ steps and first $n$ links. By Theorem 13, both sequences on a finite-support probe eventually agree exactly with a fixed spatial cut. Equation (56) makes both sequences Cauchy.

For any global observable $x$ choose a local approximation $y$. In the forward direction,

$$
\|U_nx-U_mx\|\le2\|x-y\|+\|U_ny-U_my\| .
\tag{57}
$$

The inverse satisfies the same estimate. Density and completeness yield pointwise norm limits $U,V$. Continuity preserves unit, product and adjoint. Finally,

$$
\|UVx-x\|\le\|(U-U_n)Vx\|+\|Vx-U_n^{-1}x\| .
\tag{58}
$$

Both terms vanish. Interchange the directions for $VU=1$. Invertibility follows from two limits, without postulating recovery.

**Theorem 15. Quantum history.** In the model of Theorem 14, the limit is an automorphism. Agreement on all final readings implies agreement on all initial readings. Equations (9) and (10) hold.

Lean  [Array.stable_cut](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L625) · [Array.reversed](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L640) · [Array.bijective](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L649) · [Array.history](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L658)

---

## 29　Exhaustions and iterated limits

At approximation $j$ use a finite list without repetition per layer. Require every fixed finite set of links to appear in every layer eventually. Let the time cutoff $n_j$ tend independently to infinity. The lists need not be nested.

**Theorem 16. Common limit.** In both directions each observable converges to the result of Theorem 15. With rectangular cuts, taking space or time first gives

$$
\lim_m\lim_n U_{m,n}^{\pm1}x
=\lim_n\lim_m U_{m,n}^{\pm1}x
=U^{\pm1}x .
\tag{59}
$$

**Proof.** For a local probe, every exhaustion eventually contains (53), so exact truncation and (56) give the common limit. At fixed time cutoff, spatial scans stabilize. At fixed spatial cutoff, use (56) in time. Reapply the same exact cut and extend by (57).

Convergence is per probe. A detector moving out with the station index is outside this quantifier. Convergence of work on enlarging regions is another question.

Lean  [Array.locality](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L676) · [Array.simultaneous](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L704) · [Array.interchange](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L792) · [Array.conservation](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L712)

---

## 30　Identifiability and single-shot success

**Operational meaning.** Identifiability concerns expectations of all allowed tests. If one initial test separates two preparations, send it to the final time using the inverse. The difference is preserved. Conversely, agreement on all final readings gives agreement on all earlier allowed tests.

For a test of norm at most one, recovering it within $\epsilon$ changes the difference of expectations by at most $2\epsilon$. Each normalized positive functional has norm one. Thus a sufficiently accurate finite-support approximation to the recovered test preserves a strict difference.

**Limit.** Nonorthogonal quantum states need not be distinguished perfectly in one shot. Recovery of an observable does not copy the unknown state for multiple observers. We compare statistics on identically prepared trials.

The proof so far fixes the gate protocol. If different preparations change the geometry and hence the protocol, inserting different pullbacks in (9) is unjustified. We must identify the field branch as well.

Lean  [Array.past](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L662) · [Array.locality](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L676) · [Family.determines](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L141)

---

## 31　Which inputs must be measured?

Theorem 14 has three seemingly abstract inputs. We next use one clock material to determine light cones, normal source and proper durations at the stations, testing each input.

**Spatial end.** Test the metric for a radial signal entering a positive time interval from infinity. From the reachable region and causal traffic on links construct the scalar in (46). The physical isolation test contains no assumption of finite graph balls.

**Apparatus.** Strain derivatives give three principal stresses. Impose Einstein's equations on them. A wave speed test uses the second variation of this very contact. Positive pointer contrast will no longer be required.

**Clock.** Sample inside the spacetime interval of each step. Only peaks on each fixed link are needed. Spatial volume and lapse may both be unbounded.

These tests require specific material dynamics. Every deduction from isolation below quantifies over a stated class of equations.

Lean  [Machine.sealed](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Unmarked.lean#L51) · [Machine.law](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Unmarked.lean#L53) · [Machine.bound](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Unmarked.lean#L61) · [Machine.history](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Unmarked.lean#L118)

---

## 32　Static space with varying lapse

Take a unit two-sphere times a radial half-line with metric

$$
ds^2=-N(t,x)^2dt^2+dx^2+d\Omega^2,\qquad x\ge0 .
\tag{60}
$$

Use $\gamma=1,\ \Lambda=0$. Set $N(t,0)=1$, so the origin records reference time. Initially assume $s(t)=N_x(t,0)\ge0$ continuous. The origin supplies radial initial data. We later construct a boundaryless full-line solution.

**Lemma 17. Curvature.** In an orthonormal frame ordered normal, radial and two angular directions, the Einstein tensor and spatial curvature reading are

$$
G_{\hat a\hat b}=\operatorname{diag}(1,-1,N_{xx}/N,N_{xx}/N),
\tag{61}
$$

$$
H=0,\qquad J_{\mathrm{geom}}=\operatorname{diag}(1,0,0).
\tag{62}
$$

**Proof.** The two-dimensional time–radius factor has scalar curvature $-2N_{xx}/N$, the sphere $2$. In each block the Ricci tensor is half the scalar curvature times the metric. Subtract the four-dimensional trace term. Temporal lapse derivatives cancel.

Classical curvature here assumes smooth fields. For merely continuous time parameters we claim only the radial equations on each slice.

Lean  [Material.curvature](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockMaterial.lean#L87) · [Material.reduction](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockMaterial.lean#L96) · [Profile.equivalent](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockMaterial.lean#L135)

---

## 33　One joint source for all stresses

At fixed local lapse let $P=N^{-q}$ with material parameter $q$ to be tested. Use volume $V>0$. For virtual logarithmic strain direction $(a,b,c)$ along the radial and two angular axes, extend A as follows.

$$
W(\tau)=\frac{e^{[a-P(b+c)]\tau}}{V}\,
 M((b-c)\tau).
\tag{63}
$$

The function $M(r)$ is (32). Scale all amplitudes by the positive square root to obtain the exponential multiplier. Define stress by negative first variation. Then

$$
-W'(0)=\rho[-a+P(b+c)]-(b-c)L_s/V,
\qquad \rho=M/V .
\tag{64}
$$

Evaluate the three basis directions. With no extra momentum flux or off-diagonal stress the result is

$$
T_{\hat a\hat b}=
\operatorname{diag}(\rho,-\rho,P\rho-L_s/V,P\rho+L_s/V).
\tag{65}
$$

This constitutive proposal ties together normal load, radial tension, transverse pressure and shear. The transverse pressure difference tests whether controller and clock balance. Equality of the two pressures is still to be derived.

Lean  [Elastic.full](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrainClosure.lean#L84) · [Response.general](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StressField.lean#L27) · [Response.difference](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StressField.lean#L60) · [Sample.variation](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockMaterial.lean#L53)

---

## 34　Balance from the field equations

**Theorem 18. Coupled reduction.** For positive lapse and volume, equality of (61) and (65) component by component is equivalent to

$$
M=V,\qquad C=(1+u)^2 K,\qquad N_{xx}=N^{1-q} .
\tag{66}
$$

**Proof.** The normal component gives the first equality. The transverse difference is $2L_s/V$. Apply (33) for the second equality. The transverse average gives the third. Radial tension and the other components already agree. Substitute to prove sufficiency.

For $N\ge1,\ q\ge0$ we have $0<P\le1$. Hence transverse load $\Pi=PV$ automatically supplies positive inertia and the pressure bound of B. With the causal wave test, Theorem 8 yields

$$
D/2+(1+u)|f|\le V .
\tag{67}
$$

The same source fixes mass through the normal component, balance through the stress difference and rate control through a second variation. Each is separately testable. Equation (66) assumes no pointer log and uses no conservation of field energy.

Lean  [Response.balance](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StressField.lean#L65) · [Response.equivalence](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StressField.lean#L74) · [Medium.realizes](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StressField.lean#L127) · [Medium.control](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StressField.lean#L134)

---

## 35　Global radial solutions

**Theorem 19. Existence and uniqueness.** For $q\ge0$ and any central slope $s\ge0$, (66) has a unique positive lapse profile on the half-line. Put $v=N_x$. First remove the singularity by solving

$$
N'=v,\qquad v'=\max(1,N)^{1-q},
\qquad (N(0),v(0))=(1,s).
\tag{68}
$$

The second component has derivative $(1-q)N^{-q}$ above the threshold and is constant below. With the maximum norm a Lipschitz constant on the plane is

$$
L_q=\max(1,|1-q|).
\tag{69}
$$

**Proof.** A Lipschitz field grows at most linearly. On each bounded interval clip to a sufficiently large box and solve the local problem. A Gronwall bound keeps the solution inside the box. Uniqueness on overlaps gives a global solution.

Positive acceleration and nonnegative initial velocity give $N\ge1$. Thus (68) solves the original equation. Every positive solution stays in that region by convexity, giving uniqueness.

Lean  [Plane.globalPath](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PlaneFlow.lean#L121) · [Radial.lipschitz](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/RadialFlow.lean#L52) · [Radial.solve](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/RadialFlow.lean#L67) · [Profile.unique](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/RadialFlow.lean#L116)

---

## 36　Varying data and a fixed rod

For profiles with central slopes $s,r$, compare the two solutions of (68). Gronwall's inequality gives

$$
\|(N_s,v_s)(x)-(N_r,v_r)(x)\|_\infty
\le |s-r|e^{L_q x} .
\tag{70}
$$

A continuous $s(t)$ therefore produces continuous lapse at each rod. Time-dependent data such as $s(t)=t^2$ give changing profiles with the same spatial rulers.

**Duration sampling.** The accumulated proper time satisfies

$$
\int_{t_i}^{t_{i+1}}N(t,x)\,dt
=N(t_*,x)(t_{i+1}-t_i)
\tag{71}
$$

for $t_*$ inside this step. This is the integral mean value theorem, also true for a zero interval. Thus the sampled lapse rule can be realized by an actual clock accumulating proper time.

Uniqueness here is for prescribed central slope. Equation (66) leaves its evolution unspecified. Nor does the half-line analysis exclude input at the origin. We use a boundaryless model below for full isolation.

Lean  [Profile.comparison](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/RadialFlow.lean#L107) · [Timeline.exists_all](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/RadialFlow.lean#L128) · [Material.integrated](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/RadialFlow.lean#L200) · [Material.changing](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/RadialFlow.lean#L206)

---

## 37　Growth at and above the threshold

Suppose $q\ge2$. On a compact time window let $S$ bound the central slope. By convexity, (66) and $N\ge1$,

$$
NN_{xx}\le1,\qquad
0\le N_x\le S+x,\qquad N\le1+xN_x .
\tag{72}
$$

Multiply the first inequality by $2N_x/N$ and integrate. Bound the logarithm with the other two estimates.

$$
N_x^2\le S^2+2\log N,\qquad
\log N\le S+2\log(1+x).
\tag{73}
$$

For instance bound the lapse by $(1+S)(1+x)^2$ and use $\log(1+S)\le S$. Put $A=S^2+2S+4$. Bounding the square root by a linear function gives

$$
N(t,x)\le A(1+x)[1+\log(1+x)] .
\tag{74}
$$

This holds throughout the window. Its reciprocal still has divergent integral, including at the critical exponent. A conservative constant gives a common scalar comparison for time-varying profiles with no asymptotic expansion.

Lean  [Profile.weak](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LapseBounds.lean#L89) · [Profile.slow](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LapseBounds.lean#L144) · [Profile.logarithm](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LapseBounds.lean#L128) · [Profile.moderate](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LapseBounds.lean#L158)

---

## 38　Lower growth below threshold

Take $q<2$ and put $\beta=(2-q)/2>0$, $B=5+2\beta$. By (66), $NN_{xx}\ge1$. If $N(1)\le2$ the acceleration on the unit interval is at least one half. Otherwise convexity gives an even larger final speed. Thus

$$
N_x\ge\tfrac12,\quad N(x)\ge x/2\qquad(x\ge1).
\tag{75}
$$

Compare derivatives and initial values to obtain

$$
N^{2\beta}\le1+\beta N_x^2,\qquad
N^\beta\le B N_x\quad(x\ge1).
\tag{76}
$$

The second inequality uses $1\le4N_x^2$ and $4+\beta\le B^2$. Apply (75) at $x/2$ and use the tangent bound on the second half by convexity,

$$
N(x)\ge \frac x{2B}(x/4)^\beta,\qquad x\ge2 .
\tag{77}
$$

**Corollary 20. Domain.** If $q<0$ then $\beta>1$ and $(N^{1-\beta})'\le-(\beta-1)/B$. A positive quantity would reach zero in finite distance, a contradiction. By Theorem 19 a global positive profile exists exactly for $q\ge0$.

Lean  [Profile.attained](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LapseBounds.lean#L189) · [Profile.boot](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LapseBounds.lean#L208) · [Profile.accelerating](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LapseBounds.lean#L223) · [Profile.steep](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LapseBounds.lean#L240)

---

## 39　The radial isolation threshold

Trace incoming paths backward using radius, with $t=\tau(x)$. Test all differentiable graphs satisfying

$$
\tau'\le0,\qquad N(\tau(x),x)^2\tau'^2\ge1 .
\tag{78}
$$

**Theorem 21. Threshold.** For global coupled profiles, every such incoming tail reaches the initial time or earlier if and only if $q\ge2$.

**Sufficiency.** Suppose the graph stays positive. In the compact window between zero and its starting time use (74) to define

$$
b(x)=A^{-1}\log[1+\log(1+x)] .
\tag{79}
$$

Along the graph $-\tau'\ge b'$. The right side has an unbounded primitive, a contradiction.

**Necessity.** At a smaller exponent take

$$
\tau(x)=\frac{4B}{\beta}(x/4)^{-\beta},\qquad x\ge2 .
\tag{80}
$$

By (77), $N|\tau'|\ge2$. This strictly timelike graph stays at positive time at every finite radius and tends to zero outward. It misses the initial slice.

The criterion tests radial graphs. For paths with transverse motion we next control the radial projection by the lapse envelope.

Lean  [Timeline.complete](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MaterialLaw.lean#L97) · [Timeline.entry](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MaterialLaw.lean#L134) · [Timeline.escape](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MaterialLaw.lean#L149) · [Timeline.gravitational](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MaterialLaw.lean#L159)

---

## 40　Delays from light cones

On a causal curve, angular motion only reduces the available radial speed. Within the window of (74) the radial projection $x(t)$ satisfies

$$
|\dot x|\le N(t,x),\qquad
\left|\frac{d}{dt}b(x(t))\right|\le1 .
\tag{81}
$$

Hence any causal segment traversing $[l_e,r_e]$ in either direction requires duration at least

$$
d_e=b(r_e)-b(l_e)>0 .
\tag{82}
$$

Require such a segment when a contact transmits outside its starting region. Proposal C follows from (81) by the mean value theorem. This test applies to actual transmission across the interval.

**Rods.** Rod $j$ is at $x_j$ with $x_j\to\infty$. All sites on a link lie in its interval. Then $b(x_j)$ satisfies both the jump bound and finite sublevel condition in (46). Apply Theorem 10 for coverage.

This permits turning paths and links spanning multiple sites. Accumulating infinitely many rods in a finite region would remove the reason for finite sublevels.

Lean  [Timeline.rate](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockRouting.lean#L38) · [Timeline.project](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockRouting.lean#L62) · [Wiring.measured](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockRouting.lean#L109) · [Wiring.use](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockRouting.lean#L126)

---

## 41　Quantum history from physical isolation

**Theorem 22. Sealed contact network.** Use the medium (60), (63), (65), with causal waves under the local momentum equation. Use the local algebras and parallel rules of §§22–24 with the propagation test of §40. Fix each link volume. Match every contact to the material sample there and then. Sample lapse inside its spacetime interval.

If all ports close and the radial isolation test passes, each local observation involves finitely many relevant links. Proper and reference rates there are bounded. All exhaustions give the same reversible readout. Quantum histories are identifiable and the score sum is conserved.

**Proof.** Theorem 21 gives $q\ge2$. Use (74) at each right endpoint for its clock envelope. Theorem 18 supplies a fixed source and shear bound. Equation (82) gives delays and coverage. Apply Theorems 13–16.

The result is for each realized field and protocol. It does not say that a lapse snapshot determines a whole history.

Lean  [Machine.exponent](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Unmarked.lean#L101) · [Machine.strength](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Unmarked.lean#L108) · [Machine.history](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Unmarked.lean#L118) · [Machine.past](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Unmarked.lean#L125)

---

## 42　Profiles for two central slopes

For $q=4$ with prescribed central slope $s\ge0$ the field has the explicit solution

$$
N_s(x)^2=1+2sx+(1+s^2)x^2,\qquad P_s=N_s^{-4} .
\tag{83}
$$

Substitution gives $N_s N_s'=s+(1+s^2)x$. Differentiate once more and eliminate the first derivative for $N_s''=N_s^{-3}$. Uniqueness follows by Theorem 19. Substituting smooth $s(t)$ gives time-varying examples as well.

![Figure 3. Solid for zero central slope, dashed for unit slope. A steeper outward lapse lowers transverse pressure.](network-material.svg)

We next choose zero slope and build the joint reading of every station. Infinitely many steps accumulate at the terminal time, and each step contains infinitely many distant contacts.

Lean  [Timeline.exists_all](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/RadialFlow.lean#L128) · [Material.invariant](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/RadialFlow.lean#L225) · [Tube.dynamics](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TubeExperiment.lean#L56)

---

## 43　Three optical integrals

Return to Figure 2. With zero central slope set $z=\log N$. On a fixed time profile let $d=\int_0^x N^{-1}du$ be the radial optical distance from the center to this lapse level. Then

$$
\begin{aligned}
q=0&:\quad N=\cosh x,\quad d=\arccos(e^{-z}),\\
q=2&:\quad N_x^2=2z,\quad d=\sqrt{2z},\\
q=4&:\quad N^2=1+x^2,\quad d=\operatorname{arcosh}(e^z).
\end{aligned}
\tag{84}
$$

The first line integrates the reciprocal hyperbolic cosine. The second integrates $N_{xx}=1/N$. A primitive for the third is

$$
b_4(x)=\log(x+\sqrt{1+x^2})=\operatorname{arsinh} x .
\tag{85}
$$

The first distance tends to $\pi/2$, the others to infinity. These are three analytic checks of Theorem 21. For time-varying profiles the signal crosses different slices. The common bound (74) is then essential.

**Verification scope.** Lean proves the general threshold and the derivative in (85). The three plotted forms follow by direct integration here.

Lean  [Profile.slow](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LapseBounds.lean#L144) · [Timeline.threshold](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MaterialLaw.lean#L156) · [Cylinder.slope](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/CausalCylinder.lean#L49) · [Cylinder.both](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/CausalCylinder.lean#L71)

---

## 44　An independent four-coordinate check

In coordinates $(t,x,\theta,\phi)$ take

$$
g=\operatorname{diag}(-N(t,x)^2,1,1,\sin^2\theta).
\tag{86}
$$

The [independent program](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/network_cases.py) differentiates all four coordinates and reconstructs every connection coefficient and Ricci entry. The nonzero time and radial terms include

$$
\Gamma^t_{tt}=N_t/N,\quad
\Gamma^t_{tx}=\Gamma^t_{xt}=N_x/N,\quad
\Gamma^x_{tt}=NN_x .
\tag{87}
$$

Raise the first index and compare with the frame in (61). The time component changes sign. With $p=N_{xx}/N$ the check gives

$$
G^a{}_b=\operatorname{diag}(-1,-1,p,p),\qquad
\nabla_a T^a{}_b=0\quad(T=G).
\tag{88}
$$

The program checks sixteen mixed components and four divergences. It keeps $N_t$ in the metric calculation. Lean instead reduces the curvature data of a spherical frame. The two calculations start at different levels.

Local covariant balance leaves both the global energy integral and the time evolution of the material clock law unspecified.

Lean  [Material.curvature](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockMaterial.lean#L87) · [Response.equivalence](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StressField.lean#L74) · [Path.metric](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MovingTube.lean#L72)

---

## 45　Two spatial integrals in one geometry

The spatial metric is fixed with proper volume $4\pi$ per coordinate length. Equation (66) fixes unit density, but transverse pressure decreases as clocks speed up. On the zero-slope profile of (83) compare

$$
\int_0^R \rho\,dx=R,\qquad
\int_0^R P\,dx=\tfrac12\left(\arctan R+\frac R{1+R^2}\right).
\tag{89}
$$

Both integrals are per unit solid angle. Pressure is integrable. The normal source and the optical distance have divergent integrals. Causal access and spatial finiteness test different functions.

We have yet to assign a gravitational total. A force probe and reference stroke later determine a local work density. Under this calibration the same example has no finite full-space reading either.

We now construct a nontrivial infinite network meeting every local test, so the obstruction cannot be attributed to nonexistence of contacts.

Lean  [Timeline.constant](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TubeExperiment.lean#L220) · [Timeline.actual](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TubeExperiment.lean#L225) · [Timeline.distant](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TubeExperiment.lean#L246) · [Tube.instrument](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SealedSystem.lean#L115)

---

## 46　Infinitely many simultaneous gates

Use $q=4,\ s=0$. Link $j$ connects sites $j,j+1$. Its mean lapse is

$$
\bar N_j=\int_j^{j+1}\sqrt{1+x^2}\,dx\ge j .
\tag{90}
$$

This average is attained inside the cell. Use reference times and durations

$$
t_n=2\pi(1-2^{-n}),\qquad
\Delta_n=t_{n+1}-t_n=\pi2^{-n}.
\tag{91}
$$

At step $n$ activate every link satisfying

$$
j\ge2,\qquad j\equiv n\pmod2,\qquad j\ge2^n .
\tag{92}
$$

Parity makes each layer disjoint. Every layer has infinitely many active links. Every fixed site acts finitely often. The proper duration at an active link obeys

$$
h_{nj}=\bar N_j\Delta_n\ge j\Delta_n\ge\pi .
\tag{93}
$$

Thus infinitely many reference steps do not require any one local clock to perform infinitely many gates in finite proper time. We next specify the reflection and its load.

Lean  [Cylinder.length](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/CausalCylinder.lean#L186) · [Cylinder.many](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/CausalCylinder.lean#L198) · [Cylinder.period](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/CausalCylinder.lean#L211) · [Cylinder.proper](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/CausalCylinder.lean#L218)

---

## 47　A layer with causal propagation

Use the optical coordinate in (85). Its adjacent increments are link delays. Its sublevel sets on the nonnegative integers are finite. For a link activated by (92) take the linear path

$$
x(t)=j+(t-t_n)/\Delta_n,\qquad
t_n\le t\le t_{n+1} .
\tag{94}
$$

Along this path,

$$
|\dot x|=2^n/\pi<j\le x(t)\le N(x(t)) .
\tag{95}
$$

There is enough time for a timelike crossing and hence for the delay condition (82). Inactive links use identity action. The test is performed separately on each crossing.

**Two distinctions.** This verifies compatibility of a gate with the cone. A continuous local interaction field implementing every gate would be a finer model. Also, having active links arbitrarily far away does not let one fixed signal cross every link in finite time.

The reflections below really change a projection at each active link, making the parallel activity detectable.

Lean  [Cylinder.covered](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/CausalCylinder.lean#L148) · [Cylinder.speed](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/CausalCylinder.lean#L227) · [Cylinder.flight](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/CausalCylinder.lean#L239) · [Lattice.parallel](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/CylinderArray.lean#L80)

---

## 48　Local observables and two-site reflections

Use site basis vectors in the single-excitation space $\ell^2(\mathbb N)$. Label them $e_j$. On a finite set of sites generate the algebra by its matrix units and the identity. Close the finite-support probes in norm to get

$$
\mathcal A=\mathbb C\mathbf1+\mathcal K(\ell^2(\mathbb N)) .
\tag{96}
$$

Matrix units with disjoint support have zero product, so their algebras commute. Let $P_j$ project onto basis vector $j$. Put

$$
v_j=e_j-2e_{j+1},\quad
B_j=\mathbf1-\tfrac25 v_jv_j^* .
\tag{97}
$$

The vector has squared norm five, so $B_j$ is a self-adjoint reflection. On its two-site subspace,

$$
B_j=\tfrac15\begin{pmatrix}3&4\\4&-3\end{pmatrix},
\qquad B_jP_jB_j\ne P_j .
\tag{98}
$$

It is identity elsewhere. Adjacent reflections need not commute. The parity in (92) enforces disjointness within one layer, allowing overlap between successive layers.

Lean  [Lattice.finite_matrix](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePair.lean#L38) · [Lattice.compatible](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePair.lean#L70) · [Lattice.location](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePair.lean#L141) · [Lattice.invol](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePair.lean#L151)

---

## 49　A common tail for every distant link

Construct two normalized preparations

$$
Z=\tfrac{\sqrt3}{2}\sum_{\ell\ge0}2^{-\ell}e_{\ell+2},
\qquad x_i=(Z+e_i)/\sqrt2,\quad i=0,1 .
\tag{99}
$$

The geometric series gives $\|Z\|=1$. The ray overlap is $1/2$. On every active link, consecutive coordinates have ratio two. Hence

$$
v_j^*Z=0,\qquad B_jx_i=x_i\quad(j\ge2).
\tag{100}
$$

The inputs have common distant-site probabilities

$$
p_j=\langle x_i,P_j x_i\rangle
=\tfrac38\,4^{\,2-j}>0\quad(j\ge2).
\tag{101}
$$

The positive probability falls rapidly to zero. One fixed preparation supplies a component at every distant link. There is no need to refresh the input before each interaction.

**Formal detail.** Lean normalizes the tail by its norm and proves coordinate relations and positivity. The constants in (99) and (101) follow by summing the geometric series. The divergence proof only needs the decay of those coordinates.

Lean  [Lattice.series](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePair.lean#L182) · [Lattice.geometric](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePair.lean#L223) · [Lattice.fixed](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePair.lean#L248) · [Lattice.portion](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePair.lean#L268)

---

## 50　One source drives both preparations

**Construction.** At an active link target $f_{nj}=\pi/(2h_{nj})$. By (93), $0<f_{nj}\le1/2$. Abbreviate $f=f_{nj}$. Set $u=0$ and take

$$
k=\sqrt{\frac{f}{2p_j}}P_j,\quad c=-k,\quad
d=\sqrt{4\pi-2f/5}\,\mathbf1 .
\tag{102}
$$

Use the reflection of (98). The readings in either preparation satisfy

$$
C=K=f/2,\qquad J=-3f/5,\qquad W_- -W_+=2f .
\tag{103}
$$

Equations (12) and (14) give actual normal source $4\pi$ and the target frequency $f$. The two conditions hold together with the same gravitational source.

On inactive links take $c=k=0$ with identity reflection and $d=\sqrt{4\pi}\mathbf1$. This keeps the source and gives zero frequency. The resulting angles are

$$
\theta_{\mathrm{on}}=\pi/2,\qquad \theta_{\mathrm{off}}=0 .
\tag{104}
$$

The quantum readings generate each gate with closed external ports. The target rate only guides amplitude selection.

Lean  [Lattice.transmitted](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePulse.lean#L46) · [Lattice.evaluate](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePulse.lean#L55) · [Lattice.normal](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePulse.lean#L167) · [Lattice.exact_angle](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePulse.lean#L226)

---

## 51　Passing both local tests

First use projections $P_j,\mathbf1-P_j$ on the controller and working clock arms separately. Equation (98) gives normalized counts

$$
p=(1,0),\qquad q=(9/25,16/25),\qquad\delta=2/5 .
\tag{105}
$$

By (102), $D+\delta |f|=4\pi$. This saturates Theorem 5. Both arm intensities vanish off duty. Retaining the same normalized calibration then affects no counts.

Now test the shear response. From (33) and (103),

$$
L_s=0,\quad\mu=16f/5,\quad
0\le\mu\le8/5<4\pi\le M+\Pi .
\tag{106}
$$

All active samples have shear modes inside the light cone in this lapse profile. Inactive samples have zero modulus and also pass.

**Compatibility.** Pointer contrast limits interference. Strain probes cancellation. This network realizes both routes. Discarding the entire pointer log leaves enough input for Theorem 22 through the wave and stress tests.

Lean  [Lattice.gap](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePulse.lean#L74) · [Lattice.saturated](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePulse.lean#L207) · [Lattice.response](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrainClosure.lean#L147) · [Lattice.sonic](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrainClosure.lean#L173)

---

## 52　Extending contacts across spacetime

On each time interval $[t_n,t_{n+1})$ and spatial cell $[j,j+1)$ use sample $(n,j)$. Outside all these intervals, in particular at $t=2\pi$ and later, use the inactive sample.

The normal expectation agrees at every event. By (106) the macroscopic stress in every direction is determined by the same lapse profile,

$$
T_{\hat a\hat b}(t,x)=
\operatorname{diag}(1,-1,(1+x^2)^{-2},(1+x^2)^{-2}).
\tag{107}
$$

Switching samples creates no jump in the classical stress tensor. Substitute $N=\sqrt{1+x^2}$ in (61) to check pointwise equality. The operators themselves need not be continuous at a switching event.

**Level of backreaction.** This classical gravity model uses joint expectations and material stresses as sources. Second moments enter the information experiment. The identification of operator fluctuations with curvature and the absence of quantum-gravity corrections are both left open.

Removing interference while retaining the geometry would break the field equation at active sites.

Lean  [Tube.current](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TubeExperiment.lean#L103) · [Tube.terminal](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TubeExperiment.lean#L114) · [Tube.distributed](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TubeExperiment.lean#L125) · [Tube.secure](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SealedSystem.lean#L72)

---

## 53　Checking preparations and probes separately

On an active link, (104) reduces pulse conjugation to conjugation by $B_j$. By (100) both preparations keep every expectation. Use finite products and continuity to pass to any admitted limit,

$$
\langle x_i,U(A)x_i\rangle=\langle x_i,A x_i\rangle
\quad(i=0,1).
\tag{108}
$$

This tests consistency. The preparations feeding (103) are precisely the preparations read after the steps. Both use the same operating protocol.

**Theorem 23. Full endpoint.** Either the pointer or the wave test gives the same terminal pullback, an automorphism of the entire algebra.

**Proof.** Each finite list gives identical gates under the two certifications. Theorems 16 and 22 give pointwise limits, equal by uniqueness. Invariance of the two preparations alone gives (108) and cannot replace the argument on all probes.

A local projection may change in one layer while both expectations of it agree with their old values, as in (98).

Lean  [Lattice.prepared](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/CylinderArray.lean#L116) · [Lattice.terminal](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/CylinderArray.lean#L134) · [Lattice.recovered](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/CylinderArray.lean#L141) · [Tube.restoration](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SealedSystem.lean#L78)

---

## 54　Second moments far away

Set $X=0,\lambda=1,\alpha=-4\pi,R=0$ in (4). Combining the arms in (102) gives the source and cost at an active site,

$$
T=(4\pi-2f/5)\mathbf1+\frac{2f}{5p_j}P_j ,
\tag{109}
$$

$$
m=\langle(T-4\pi\mathbf1)^2\rangle,\qquad
m p_j=(2f/5)^2(1-p_j).
\tag{110}
$$

**Theorem 24. No uniform ceiling at infinity.** The proper rate is at most $1/2$. Along the sequence below, both reference rate and cost diverge.

$$
n=2l+2,\qquad j=2^n,\qquad
\bar N_j f=2^{n-1} .
\tag{111}
$$

**Proof.** These links always fire. The duration gives the last identity. Since $j\le\bar N_j\le j+2$, we have $f\ge1/4$. Equation (101) gives $p_j\to0$. The right side of (110) is eventually bounded away from zero, so cost diverges.

Expectations, second moments and clock conversion therefore require separate checks. A fixed mean alone does not fix either remaining quantity.

Lean  [Lattice.redshift](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/CylinderArray.lean#L87) · [Lattice.balance](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FarNoise.lean#L102) · [Lattice.intense](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FarNoise.lean#L140) · [Lattice.explosion](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FarNoise.lean#L169)

---

## 55　Example 2. A moving detector

The two preparations have overlap $1/2$ and gain $I=3/8$. We explain below why the interface attains this value. Use the same geometric label and the cost (110), so

$$
S_{nj}=\frac{3}{8(1+m_{nj})},\qquad O_{nj}=\frac38-S_{nj} .
\tag{112}
$$

Every fixed site eventually stops and has zero cost. Along (111) cost diverges. Thus

$$
\begin{aligned}
(S_{nj},O_{nj})&\to(3/8,0) &&(j\ \text{fixed}),\\
(S_{nj},O_{nj})&\to(0,3/8) &&(j=2^n,\ n=2l+2).
\end{aligned}
\tag{113}
$$

![Figure 4. Even sites at the first step. Log cost at left and the two information shares at right.](network-noise.svg)

Neither component converges uniformly in the site index. Their sum stays fixed and the two limits on fixed probes still exist.

Lean  [Lattice.each_cell](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FarNoise.lean#L233) · [Lattice.flash_limit](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FarNoise.lean#L240) · [Lattice.nonuniform](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FarNoise.lean#L254) · [Tube.combined](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TubeExperiment.lean#L191)

---

## 56　A tube with two open ends

Extend the radial coordinate in (60) to the whole real line. Keep the quantum stress, the shear test and the fixed spatial metric. Choose the material exponent $q=4$. The clock at the origin need no longer run at unit rate.

**Normalization.** Require each slice to attain a minimum lapse of one somewhere. The minimizing point may move. Write $N$ for the lapse, twice differentiable in space and differentiable in time at every fixed rod.

$$
N(t,x)\ge1,\qquad \exists a\in\mathbb R,\quad N(t,a)=1 .
\tag{114}
$$

By Theorem 18 all rods give the same normal density and the lapse satisfies

$$
\rho=1,\qquad N_{xx}=N^{-3},\qquad P=N^{-4} .
\tag{115}
$$

The causal shear test still gives (67). We now ask whether the rods retain the history of the entire field. Start with a single slice.

Lean  [Moving.LineField](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LineField.lean#L96) · [LineField.read](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LineField.lean#L117) · [LineField.control](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LineField.lean#L129)

---

## 57　One translation parameter survives

**Theorem 25. Rigidity on a slice.** Under the preceding conditions there is exactly one minimum $a$ on each slice. On the whole line,

$$
N(x)=\sqrt{1+(x-a)^2},\qquad N_x(x)=(x-a)/N(x).
\tag{116}
$$

**Proof.** The derivative vanishes at any minimum. Differentiating the left side below and using (115) gives zero. Evaluation at the minimum fixes the constant.

$$
(N_x)^2+N^{-2}=1.
\tag{117}
$$

Hence $(NN_x)_x=(N_x)^2+N^{-2}=1$. Two integrations with data at the minimum give

$$
NN_x=x-a,\qquad N^2=1+(x-a)^2 .
\tag{118}
$$

The positive root and the equality case give the assertion. Direct substitution proves the converse. At any instant this one point determines the lapse and stress everywhere. Its motion is still undetermined.

Lean  [Meridian.resting](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LineField.lean#L44) · [Meridian.integral](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LineField.lean#L48) · [Meridian.momentum](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LineField.lean#L59) · [Meridian.explicit](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LineField.lean#L70)

---

## 58　One rod locates the minimum

Two fixed lapse readings determine the minimum. The transverse pressure and its derivative then follow.

$$
\begin{aligned}a(t)&=\tfrac12[1+N(t,0)^2-N(t,1)^2],\\ P(t,x)&=[1+(x-a(t))^2]^{-2},\\ P_x(t,x)&=-4(x-a(t))P(t,x)^{3/2}.\end{aligned}
\tag{119}
$$

**Corollary 26. Local reading.** The first identity makes $a$ differentiable in time, without differentiating a minimization. At any rod with known coordinate, $P$ and its spatial gradient give

$$
\zeta(t,x)=x+\frac{P_x(t,x)}{4P(t,x)^{3/2}}=a(t).
\tag{120}
$$

A derivative requires a small neighbourhood or a local gradient sensor. Its sign resolves the left-right ambiguity in pressure alone.

This is an exact identity. Pressure tends to zero far out, so uniform precision over all rods does not follow.

Lean  [LineField.time_deriv](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LineField.lean#L149) · [LineField.grad](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LineField.lean#L160) · [LineField.local_phase](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LineField.lean#L167)

---

## 59　A continuity equation for clock carriers

**Physical proposal D, first part.** Use conserved carriers to record the clock. Choose units in which the count density $n$ per unit cross-section and proper radial length equals the transverse pressure. For the current $j$ per reference time, test

$$
n=P,\quad \partial_t n+\partial_x j=0,\quad |j|<Nn.
\tag{121}
$$

The last inequality bounds proper speed by the speed of light. The carriers are read within the material of (65). Their stress is included in the joint source. There is no second rest mass to add.

**Lemma 27. Admissible currents.** By (119), $\partial_t n=-a'\partial_x n$. Hence

$$
\partial_x(j-a'n)=0,\qquad j(t,x)=a'(t)n(t,x)+c(t).
\tag{122}
$$

The time-dependent constant is the freedom left by local continuity. Removing it takes information about the entire line.

Lean  [Moving.Carriers](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L23) · [Carriers.trace](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L31) · [Carriers.parallel](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L37)

---

## 60　The cone removes the constant current

**Theorem 28. Uniqueness of the current.** For a differentiable field history, any current satisfying (121) must obey

$$
j=a'n,\qquad |a'|<1,\qquad \lim_{x\to\pm\infty} j(t,x)=0 .
\tag{123}
$$

**Proof.** Fix the reference time. At either end the lapse profile and (121) give

$$
N\to\infty,\qquad n=N^{-4}\to0,\qquad |j|<N^{-3}\to0 .
\tag{124}
$$

Taking only the right-end limit in (122) gives $c(t)=0$. At the minimum, $N=n=1$. The strict cone condition there bounds the translation speed.

Conversely any differentiable translation obeying this speed bound gives a current satisfying (121). Continuity and the cone have excluded an added uniform flow. Many translation histories remain possible.

Lean  [Carriers.outside](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L49) · [Carriers.velocity](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L78) · [Carriers.speed](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L88) · [Carriers.ends](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L117)

---

## 61　Neither end can send a signal in finite time

**Theorem 29. Finite reach.** Given a compact time window and a rod, all positions that can exchange signals with that rod within the window lie in a bounded coordinate interval.

**Proof.** Fix an admissible translation and put $A=\max |a|$. The Euclidean triangle inequality bounds the lapse,

$$
N(t,x)\le\sqrt{1+x^2}+A\le(1+A)\sqrt{1+x^2}.
\tag{125}
$$

A causal path obeys $|\dot x|\le N$ in the radial direction. Differentiate the coordinate $\chi(x)=\operatorname{arsinh} x$ along it. On any segment,

$$
|\chi(x(t))-\chi(x(s))|\le (1+A)(t-s),\qquad t\ge s .
\tag{126}
$$

The inverse hyperbolic sine is unbounded at both ends. Applying its inverse proves the assertion. The estimate works in both directions and on finite concatenations. It requires no global upper bound on the lapse.

Lean  [Path.upper](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MovingTube.lean#L122) · [Path.segment](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MovingTube.lean#L137) · [Path.closed](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MovingTube.lean#L172) · [Carriers.no_entry](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L112)

---

## 62　Counterexample 3. Two smooth histories merge

Keep the first minimum at zero. For the second take

$$
a(t)=\begin{cases}\tfrac14\exp(1/(t+1)),& t<-1,\\0,&t\ge-1.\end{cases}
\tag{127}
$$

The translation is smooth. With $y=-1/(t+1)>0$, the moving branch satisfies $|a'|=y^2e^{-y}/4<1$. Substitution into (116) and (123) gives smooth lapse, pressure and current for both histories. Both pass the isolation test at both ends.

![Figure 5. The minima meet in finite time. The histories agree throughout the shaded region.](network-merger.svg)

At $t=-2$ one rod can tell the difference. Near $t=0$ even the entire field and derivatives of every order agree.

Lean  [Moving.smooth_pair](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SmoothLoss.lean#L189) · [Moving.regularity](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SmoothLoss.lean#L174) · [Moving.germ](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SmoothLoss.lean#L141)

---

## 63　A curvature witness to the earlier difference

Could the motion be a coordinate translation? A four-dimensional scalar settles this. Taking the trace of (61) gives scalar curvature $\mathcal R=2-2P$, so $P$ is recoverable from geometry. For signature $(-,+,+,+)$ set

$$
\Delta=16P^{5/2}(1-\sqrt P)-\nabla_\mu P\,\nabla^\mu P.
\tag{128}
$$

**Lemma 30. Scalar distinction.** Squaring the derivative in (119) shows that the first term is $P_x^2$. Substitute the temporal and spatial parts of the gradient to obtain

$$
\Delta=\frac{P_t^2}{N^2}=\left(\frac{a'P_x}{N}\right)^2,\qquad
\Delta(t,a(t)+1)=\frac{a'(t)^2}{8}.
\tag{129}
$$

The first history has zero scalar everywhere. The second has a positive value at an earlier event, shown at right in Figure 5. No isometry identifies the complete spacetimes. Their later agreement hides a genuine difference.

Lean  [Path.invariant](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SmoothLoss.lean#L46) · [Path.witness](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SmoothLoss.lean#L74) · [Moving.geometric](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SmoothLoss.lean#L155)

---

## 64　Which information laws are excluded?

Write $V_t$ for the full-line record and the spherical frame data used to compute curvature on a slice at time $t$. All these data on two entire slices are available for comparison.

**Theorem 31. Obstruction to instantaneous discrimination.** Let $I=S+O$ be the sum of two real scores. Suppose

$$
I(V,V)=0,\qquad V\ne W\ \Longrightarrow\ I(V,W)>0 .
\tag{130}
$$

Then it cannot be conserved on every pair of histories admitted here. Counterexample 3 gives

$$
I(V_{-2}^{(1)},V_{-2}^{(2)})>0=I(V_0^{(1)},V_0^{(2)}).
\tag{131}
$$

No continuity, additivity, nonnegative split or specific measurement theory is needed. Even data in a neighbourhood of the slice have this problem because the histories agree on an open time interval.

The theorem concerns the specified data. A hidden register retaining the earlier choice would require its own dynamics and stress in the model.

Lean  [Moving.snapshot](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SmoothLoss.lean#L129) · [Moving.early](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SmoothLoss.lean#L145) · [Moving.loss](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SmoothLoss.lean#L165)

---

## 65　An active quantum sample

Does Counterexample 3 pass the earlier material tests? Take the active sample at $n=0,j=2$ in Section 50. Use either preparation and hold it fixed. The amplitudes satisfy

$$
0<f\le\tfrac12,\qquad M=V=4\pi,\qquad L_s=0 .
\tag{132}
$$

**Verification.** Equations (102) and (103) give the working frequency and normal source. For any translation use the local lapse in the deformation test at each event. This gives

$$
T_{\hat a\hat b}=\operatorname{diag}(1,-1,n,n)=G_{\hat a\hat b} .
\tag{133}
$$

Here $n$ denotes the carrier density in (121). The sample passes the transverse wave test on both histories. Its quantum calibration is fixed while its transverse response varies with the local geometry.

The example couples local samples consistently to the field. It identifies a missing material equation. It gives no reason to expect the same merger in a complete theory with a well-posed two-sided evolution.

Lean  [Matter.device](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MovingTube.lean#L205) · [Matter.input](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MovingTube.lean#L207) · [Matter.test](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MovingTube.lean#L216) · [Matter.coupled](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MovingTube.lean#L226)

---

## 66　Feedback at one rod

**Physical proposal D, second part.** Place an interferometer at one specified rod. Divide the position in (120) by a fixed length to obtain a phase $z$. Set the length to one. Measure two ports of the form

$$
I_\pm(t,z)=p_\pm\cos^2(z/2)+q_\pm\sin^2(z/2)+r_\pm\sin z .
\tag{134}
$$

The coefficients can depend on reference time. At every trial phase both outputs must be positive and sum to one. Use their difference to drive the current. Require the following only at a fixed location $x_0$,

$$
F=I_+-I_-,\qquad j(t,x_0)=n(t,x_0)F(t,\zeta(t,x_0)).
\tag{135}
$$

Both the phase responses and current can be measured independently. The proposal specifies a local response. The sample must carry the stress of preparation, supply and drive. Positive port readings alone do not construct the microscopic dynamics of such a device.

Lean  [Port.read](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L30) · [Moving.Drive](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L43) · [Carriers.station](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L95)

---

## 67　Two phase shifts measure the slope

**Lemma 32. Measurable slope.** Positivity and normalization give $|F|<1$. The double-angle identities give

$$
F(t,z)=A(t)+B(t)\cos z+C(t)\sin z .
\tag{136}
$$

Shift the phase a quarter turn in each direction. Half the difference gives

$$
\partial_zF(t,z)=\frac{F(t,z+\pi/2)-F(t,z-\pi/2)}2.
\tag{137}
$$

**Proof.** The right side expands to $-B\sin z+C\cos z$. Both readings lie in the open interval $(-1,1)$, so the absolute derivative is strictly less than one. The mean value theorem yields

$$
|F(t,z)-F(t,w)|\le |z-w| .
\tag{138}
$$

This bounds the response to position. It does not bound the time variation of the coefficients or prescribe the evolution of energy or information.

Lean  [Port.phase](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L34) · [Drive.shift](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L59) · [Drive.small](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L74) · [Drive.bound](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L80)

---

## 68　How one reading fixes a history

**Theorem 33. Two-sided estimate.** Let two fields obey proposal D with the same response $F$. For any two times in a common interval of existence,

$$
|a(t)-b(t)|\le e^{|t-s|}|a(s)-b(s)|.
\tag{139}
$$

**Proof.** Equation (123) makes the carrier velocity independent of position. Using (120) and cancelling the positive density at the specified rod gives

$$
a'=F(t,a),\qquad b'=F(t,b).
\tag{140}
$$

For forward time apply (138) and the Grönwall inequality. For reverse time take $\tau=-t$ and use $-F(-\tau,z)$. The bound in position is unchanged. This yields (139) in both directions.

Equality at one time propagates throughout. This estimate compares realized differentiable solutions. It asserts no existence for an arbitrary irregular time-dependent control.

Lean  [Carriers.identifies](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L98) · [Drive.compare](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L99) · [Drive.later](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L117) · [Drive.same](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L136)

---

## 69　What the observation recovers

**Corollary 34. Field and current.** The same feedback protocol may be applied at different rods in the two experiments. Equality of $\zeta$ at any common observation rod gives

$$
(N,N_x,N_{xx},n,j)_1=(N,N_x,N_{xx},n,j)_2
\tag{141}
$$

at all times and places. For a reading difference at most $\epsilon$, the uncertainty in the translation at the other time is at most $e^{|t-s|}\epsilon$.

**Proof.** The choice of observation rod drops out of (120). Theorem 33 recovers the translation. Substitution in (116), (115), (119) and (123) then restores every listed quantity.

Distinct quantum states may give the same stress and still require probes to tell them apart. If the protocol itself varies without being recorded, (139) need not apply.

Lean  [Carriers.sensitivity](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L124) · [Carriers.all_times](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L130) · [Drive.past](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L149)

---

## 70　A time-dependent protocol

Put $b(t)=t/4-\pi/2$. Use the following pair of ports,

$$
I_+=\tfrac58+\tfrac14\sin(z-b),\qquad I_-=\tfrac38-\tfrac14\sin(z-b).
\tag{142}
$$

Both remain positive. Expanding the sine of the difference supplies the coefficients of (134). Two solutions separated by half a turn are

$$
a_1(t)=b(t),\qquad a_2(t)=b(t)+\pi .
\tag{143}
$$

![Figure 6. The phase difference divided by pi runs horizontally. Left, the port counts. Right, the speed in solid and response slope in dashes.](network-servo.svg)

The two velocities agree while the positions differ. We use this protocol below in a quantum network with gravitational backreaction.

Lean  [Pair.output](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L164) · [Pair.control](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L178) · [Pair.parallel](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L195)

---

## 71　One lapse reading still fails

A lapse-only observation at the origin confuses the trajectories in Section 70. Their initial positions are $-\pi/2$ and $\pi/2$. Consequently,

$$
N_1(0,0)=N_2(0,0)=\sqrt{1+\pi^2/4}.
\tag{144}
$$

**Proposition 35. A single coincidence.** The lapse readings at this point differ at every earlier or later time. By (116), equality requires

$$
b(t)^2=(b(t)+\pi)^2\quad\Longleftrightarrow\quad t=0 .
\tag{145}
$$

The initial pressure gradients have opposite signs. Theorem 33 uses a signed reading. Discarding that sign removes its guarantee of instantaneous discrimination.

The next construction keeps two kinds of data. Position identifies the realized geometry history. The quantum state supplies probe statistics on that history.

Lean  [Pair.distinct](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L198) · [Pair.visible](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L201) · [Path.local_read](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SmoothLoss.lean#L64)

---

## 72　Propagation fixes the network delay

Place stations along the line, finitely many per bounded coordinate interval. The finite support of each link $e$ lies in a span $[l_e,r_e]$. Each station meets only finitely many links.

**Lemma 36. Geometric delay.** Let $K>0$ be a common constant in (126) on the time window. Set

$$
d_e=\frac{\chi(r_e)-\chi(l_e)}K,\qquad r_e>l_e .
\tag{146}
$$

Require a contact capable of extending support to admit a signal across its span in either direction during that step. Its duration is then at least $d_e$. This wiring rule is independent of the conservation test.

**Proof.** Apply (126) to the endpoints. On a link the difference of $\chi/K$ between any two stations is bounded by the delay. Bounded scalar intervals contain only finitely many stations. The criterion of Section 20 gives causal coverage.

Lean  [Moving.Rods](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/DriftingArray.lean#L25) · [Rods.delay](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/DriftingArray.lean#L53) · [Rods.proper](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/DriftingArray.lean#L70) · [Rods.secure](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/DriftingArray.lean#L96)

---

## 73　Two strength bounds on each link

Fix a volume $V_e>0$ for each link. Match the contact at the start of the step to the field sample at its left endpoint. The lapse may be sampled anywhere in the spacetime rectangle of the step and span. This reading determines the proper duration.

**Theorem 37. Bounded interaction.** With the external ports shut and $u\ge0$, every link at every step satisfies

$$
\begin{aligned}
 |f_{ie}|&\le V_e/(1+u),\\
 N_{ie}|f_{ie}|&\le (1+|l_e|+|r_e|+A)V_e/(1+u).
\end{aligned}
\tag{147}
$$

**Proof.** Drop the nonnegative term in (67) for the first bound. For the second apply the first bound of (125) and $\sqrt{1+x^2}\le 1+|x|$.

By Lemma 36 only finitely many links matter to a fixed finite region. Their maximum controls both strengths at all steps in the time window.

Lean  [Rig.mass](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/DriftingArray.lean#L130) · [Rig.act](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/DriftingArray.lean#L138) · [Rig.estimate](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/DriftingArray.lean#L155) · [Rig.strength](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/DriftingArray.lean#L203)

---

## 74　A protocol on each realized geometry

Let $F$ be the common feedback protocol and $\mathcal P$ the set of realized translation histories. Give each history an experiment as in Sections 72 and 73 with a common quantum algebra and time grid. Reusing the same history must reproduce its protocol.

Links, field samples, propagation delays and proper durations may all depend on the history. Write $\mathcal A$ for the quasi-local algebra. The construction of Section 28 gives a limiting map on each history,

$$
U_r:\mathcal A\longrightarrow\mathcal A,\qquad r\in\mathcal P .
\tag{148}
$$

**Corollary 38.** Every $U_r$ is bijective and preserves products, addition and the adjoint. On each fixed history the two limits are independent of the exhaustion.

Apply Theorem 37 in the network results of Sections 25–30. The order of quantifiers permits the relevant region and the bounds to vary with the history.

Lean  [Rig.history](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/DriftingArray.lean#L213) · [Hybrid.Family](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L50) · [Family.estimates](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L93)

---

## 75　From histories to instantaneous labels

Use the signed physical position as the readable phase, including its turn count. Define

$$
\alpha_t(r)=\zeta_r(t,0)=a_r(t),\qquad
X_t=\{\alpha_t(r):r\in\mathcal P\}.
\tag{149}
$$

**Lemma 39.** Under a common protocol, $\alpha_t:\mathcal P\to X_t$ is a bijection.

**Proof.** Surjectivity follows from the definition of the range. Equality of two labels gives equality of the position functions by Theorem 33. Differentiability gives equality of the velocities as well. This is equality of the translation histories.

For endpoints $s,t$ we obtain the label bijection

$$
\Phi_{st}=\alpha_t\circ\alpha_s^{-1}:X_s\longrightarrow X_t.
\tag{150}
$$

Only realized labels occur. The output of the interferometer is periodic. Keeping only the remainder modulo $2\pi$ discards part of (120).

Lean  [Family.reads](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L67) · [Family.unique](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L74) · [Family.index](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L79) · [Family.track](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L89)

---

## 76　The domain of joint states

Use the product ring with pointwise addition, multiplication and adjoint,

$$
\mathcal B_t=\prod_{x\in X_t}\mathcal A .
\tag{151}
$$

An element is a table specifying an operator for each readable label. A state is a real-valued additive map $\omega$ satisfying

$$
\omega(1)=1,\qquad \omega(b^*b)\ge0 .
\tag{152}
$$

This includes evaluation at a label $x$ followed by the real part of a quantum state $\rho$, and finite probabilistic mixtures of such preparations. Write $[x,\rho]$ for the former.

Tables need not be uniformly bounded across infinitely many labels. A probability integral on every such table has not been defined. Random geometries with continuous distributions require a choice of measurability and integrability. The results quantify over states defined on the displayed domain.

Lean  [Hybrid.atPhase](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MirrorSignal.lean#L26) · [Hybrid.atom](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MirrorSignal.lean#L33) · [Hybrid.mirror](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L28)

---

## 77　Reversible transport across labels

**Theorem 40. Joint pullback.** Define $U:\mathcal B_t\to\mathcal B_s$. In each row, locate the endpoint on the same history and apply its pullback,

$$
(Ub)(\alpha_s(r))=U_r\bigl(b(\alpha_t(r))\bigr).
\tag{153}
$$

This is a unital star-ring isomorphism with inverse

$$
(U^{-1}c)(\alpha_t(r))=U_r^{-1}\bigl(c(\alpha_s(r))\bigr).
\tag{154}
$$

**Proof.** Lemma 39 ensures that each row in both tables is defined exactly once. Corollary 38 supplies the algebraic properties in that row. Substituting either formula into the other returns the original operator.

Both approximations converge in norm in a fixed row along any common exhaustion. This row-wise result gives no uniform error estimate for changing the selected history at each step.

Lean  [Family.transport](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L109) · [Family.operation](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L112) · [Family.inversion](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L118) · [Family.limit](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L129)

---

## 78　Joint recovery and conservation

**Theorem 41. Joint conservation.** In the model of Theorem 40, agreement of the transported states on all readouts implies agreement of the initial states on all tables. For any two initial states $p,q$ and measured prices $m,m'$,

$$
\begin{aligned}
 S_m(p,q)+O_m(p,q)&=I(p,q)\\
 &=S_{m'}(p\circ U,q\circ U)+O_{m'}(p\circ U,q\circ U).
\end{aligned}
\tag{155}
$$

**Proof.** To recover the initial reading on $c$, evaluate the final state on $U^{-1}c$. The pullback preserves self-adjointness and squares. Consequently the attainable gains in (2) form the same set at both ends. Apply Theorem 2 to each supremum.

Prices may come from different histories, stations and calibration settings. Backreaction can change the two shares and the actual transport. Its value need not be constant.

Lean  [Family.determines](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L141) · [Family.conservation](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L149) · [Family.measured](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L129)

---

## 79　Three cases for a reflection test

Compare $[x,\rho]$ and $[y,\sigma]$. Write $I_q$ for the gain in the quantum experiment alone. First consider the two parts without a price.

**Proposition 42.** Equal labels, different reflection orbits, and distinct labels on one orbit give respectively

$$
\begin{aligned}
x=y&:\quad(S_0,O_0)=(I_q,0),\\
|x|\ne|y|&:\quad(S_0,O_0)=(1/2,0),\\
x\ne y,\quad |x|=|y|&:\quad(S_0,O_0)=(I_q,1/2-I_q).
\end{aligned}
\tag{156}
$$

**Proof.** Distinct labels can receive opposite unit scores, giving zero error. For different absolute values assign the scores to whole reflection orbits. The result is still even.

On the same orbit an even score must assign the same operator, so its best gain is at most $I_q$. Copying each quantum score into every row gives the same supremum. When labels agree this bound applies to all scores.

Lean  [Hybrid.win](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MirrorSignal.lean#L53) · [Hybrid.full](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MirrorSignal.lean#L61) · [Hybrid.free](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MirrorSignal.lean#L69) · [Hybrid.linked](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MirrorSignal.lean#L80)

---

## 80　Exchange of shares on two histories

Use the two solutions of (143) with identical preparations. Their initial labels are reflections and the quantum score cannot distinguish identical preparations. At $t=2\pi$ their labels are $0,\pi$.

**Corollary 43.** By Proposition 42 and Theorem 2, for final price $m$ we get

$$
(0,\tfrac12)\longrightarrow
 \left(\frac{1}{2(1+m)},\frac{m}{2(1+m)}\right).
\tag{157}
$$

![Figure 7. Left, time as a fraction of the window. Right, the two final shares. At zero price the exchange is complete.](network-mirror.svg)

Total gain stays at its maximum. The exchange measures how much symmetry the test can exploit as the readout and geometric labels change.

Lean  [Family.at_output](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MirrorSignal.lean#L129) · [Family.exchange](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MirrorSignal.lean#L143) · [Instrument.switch](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TwoHistories.lean#L140)

---

## 81　Equipping each history with the same device

**Construction.** For a realized translation $a(t)$ put stations on the time window $[0,2\pi]$ at

$$
x_j=L+j,\qquad L=|a(0)|+2\pi,\qquad j=0,1,\ldots .
\tag{158}
$$

Equation (123) gives $a(t)\le L$. Each active span lies to the right of the minimum throughout. The coordinates use only the initial position and the specified time window.

Install the piecewise quantum samples of Section 52 in the coordinate $x-L$. Keep the device, controller and clock amplitudes of both preparations fixed across translations. Check transverse waves at the actual lapse. Use the translation in (119) and (123) to obtain the current.

Extracting the minimum from the field recovers the original translation and its velocity. The field and carriers realize the label without an additional copy of the geometry.

Lean  [Instrument.bound](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PhaseField.lean#L41) · [Instrument.lab](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PhaseField.lean#L53) · [Instrument.realize](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PhaseField.lean#L93) · [Instrument.actual](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PhaseField.lean#L116)

---

## 82　Keep the drive, remeasure the duration

Keep the grid and activation schedule in (91) and (92). The frequency was calibrated using the old average in (90). Only the proper duration changes on the new geometry. On active links,

$$
f_{nj}=\frac{\pi}{2\bar N_j\Delta_n},\qquad
h^{(a)}_{nj}=N_a(t_n,L+j)\Delta_n .
\tag{159}
$$

The actual angle is

$$
\theta^{(a)}_{nj}=\frac{\pi N_a(t_n,L+j)}{2\bar N_j}.
\tag{160}
$$

**Propagation test.** Shift the path in (94) to the right by $L$. Along it $x(t)-a(t)\ge j$. The lapse is therefore at least $j$ and crossing remains possible within the step. An inactive pulse has zero frequency and acts trivially.

Retuning the frequency to every actual duration would keep a right angle throughout. This test retains the effect of geometry on the gate.

Lean  [Instrument.speed](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TwoHistories.lean#L77) · [Instrument.port](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TwoHistories.lean#L79) · [Instrument.passage](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TwoHistories.lean#L54) · [Instrument.frequency](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TwoHistories.lean#L84)

---

## 83　The first tick already differs

**Proposition 44. Different clocks under the same load.** Use the histories in (143). Equation (158) gives the common origin $L=5\pi/2$. Both experiments have closed external ports and pass the feedback test at one rod.

Initially the signed displacements of a fixed station from the two minima are $3\pi+j$ and $2\pi+j$. Hence

$$
N_1(0,L+j)=\sqrt{1+(3\pi+j)^2}
>N_2(0,L+j).
\tag{161}
$$

On link two, active at the first tick, (160) gives

$$
\theta^{(1)}_{0,2}>\theta^{(2)}_{0,2} .
\tag{162}
$$

Angles denote accumulated phases. Unequal real angles alone do not guarantee different final projections. Here one can compare rates and pulse durations directly without inferring an angle from the final state.

Lean  [Instrument.local_test](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TwoHistories.lean#L121) · [Instrument.closed](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/TwoHistories.lean#L119) · [Instrument.distinct](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SelfConsistent.lean#L93) · [Instrument.clocks](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SelfConsistent.lean#L106)

---

## 84　Both supply states keep their expectations

**Theorem 45. Consistency at every angle.** On any realized geometry this protocol preserves expectations on both unit rays of Section 49. The conclusion holds for every finite list and admissible limit.

**Proof.** On an active link $j\ge2$ the reflection of (100) fixes both vectors. At every real angle,

$$
(\cos\theta\,\mathbf1+i\sin\theta\,B_j)x_i=e^{i\theta}x_i.
\tag{163}
$$

The phase cancels against its conjugate in every expectation. Inactive gates act trivially on all probes. Multiply the gates and pass to the norm limit to get

$$
\langle x_i,U_r(A)x_i\rangle=\langle x_i,A x_i\rangle .
\tag{164}
$$

Thus the realized supply states are compatible with the two states used for the source and frequency. This argument checks their statistics. Reversible transport of arbitrary probes is a separate conclusion of Theorem 40.

Lean  [Instrument.eigen](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SelfConsistent.lean#L42) · [Instrument.held](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SelfConsistent.lean#L49) · [Instrument.finite](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SelfConsistent.lean#L74) · [Instrument.complete](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SelfConsistent.lean#L84)

---

## 85　What joint conservation settles

The model now distinguishes three questions.

**Geometry.** Theorem 33 recovers a translation history using a common feedback law and signed position. Removing feedback restores Counterexample 3. This is a uniqueness result for a specified class of matter.

**Quantum operation.** Theorems 40 and 41 allow the transport operator to depend on the history, preserving access to all expectations and the total score. Corollary 43 permits either share to move from zero to its maximum or back.

**Material source.** Neither result establishes whether the gain from distinguishing geometries can calibrate a quantum source. For $x\ne y$ Proposition 42 gives

$$
I([x,\rho],[y,\sigma])=\tfrac12
\tag{165}
$$

independently of the two quantum preparations. The next step is to specify a comparison channel and check how much source information it actually reads.

Lean  [Family.exchange](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/MirrorSignal.lean#L143) · [Family.measured](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L129) · [Meter.counts](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L71)

---

## 86　Two preparations on one geometry

Fix the realized geometry and control protocol. Let $x,y$ be two unit vectors in a complex Hilbert space. Start with all bounded self-adjoint scores, then reconnect the actual interface. Write $r$ for the absolute overlap. The preparations may coincide.

**Lemma 46. Full readout.** Write $P_x,P_y$ for the rank-one orthogonal projections. One optimal score and its reading are

$$
X_*=P_x-P_y,\qquad I_*=(1-r^2)/2.
\tag{166}
$$

**Proof.** Apply self-adjointness to $a=(1-B)x$ and $c=(1+B)y$ to get

$$
2\langle x,y\rangle=\langle a,y\rangle+\langle x,c\rangle.
\tag{167}
$$

Cauchy's inequality bounds the mean square error $(\|a\|^2+\|c\|^2)/2$ below by $r^2$. For $B=X_*$ the errors reduce to $P_y x,P_x y$. This attains the bound. Equation (2) gives the result.

Only the span of the preparations enters this calculation. Our test below will likewise examine just two vectors.

Lean  [Tag.score](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/QuantumRecord.lean#L46) · [Tag.upper](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/QuantumRecord.lean#L26) · [Tag.exact_gain](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/QuantumRecord.lean#L49) · [Tag.value](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/QuantumRecord.lean#L60)

---

## 87　Exact loss around an optimum

Let $Q$ be the quadratic form in (1), with symmetric polarization $C$. For every self-adjoint increment $H$ and real parameter $t$ optimality gives

$$
2t[\ell(H)-C(X_*,H)]\le t^2Q(H).
\tag{168}
$$

Call the linear coefficient on the left $d$. Taking $t=d/(1+Q(H))$ gives $d^2\le0$. Thus the linear term vanishes for every increment.

**Lemma 47. Pythagoras.** Every score $B$ in this experiment satisfies

$$
2I_*-G(B)=Q(B-X_*).
\tag{169}
$$

Expand (2) and cancel the linear term. This works even if there are null directions and the optimum is attained at several scores.

Restrict $B$ to a measurable subspace of scores. The infimum on the left is twice the difference of the optimal information values. Only the full experiment has to attain its optimum.

Lean  [Resolution.critical](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L26) · [Resolution.pythagoras](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L34) · [Resolution.best](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L48)

---

## 88　When is an interface sufficient?

Represent the available channel by a unital real star algebra homomorphism $j$. Use the same pair of states after restriction to compute $I_j$. For each self-adjoint $B$ in the network algebra define

$$
D(B)=\|(jB-X_*)x\|^2+\|(jB-X_*)y\|^2.
\tag{170}
$$

**Theorem 48. A two-vector test.** Put $\epsilon=\inf_B D(B)$. Then

$$
\epsilon=4(I_*-I_j),\qquad 0\le I_j\le I_* .
\tag{171}
$$

**Proof.** The representation preserves squares, so the restricted gain equals the gain evaluated on $jB$. Also $D(B)=2Q(jB-X_*)$. Take the infimum in Lemma 47.

Thus $I_j=I_*$ holds exactly when for every positive tolerance a score has smaller combined error on these vectors. We call this a sufficient interface. Exact access to those two columns suffices. No operator norm approximation on the complement is required.

Lean  [Port.physical](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L89) · [Port.exact](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L104) · [Port.iff_value](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L155) · [Port.implement](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L159)

---

## 89　Computing gain at the terminal

Now change the input ray within one physical channel. The array on the realized geometry carries out the transport. Both gains retain the joint cost of apparatus, controller, clock and geometry.

**Theorem 49. From terminal to entrance.** Let $I_{\mathrm{out}}$ denote the sum of the two gains measured at the terminal. For the histories in Theorems 40 and 41,

$$
I_{\mathrm{out}}=S_{\mathrm{out}}+O_{\mathrm{out}}=I_j.
\tag{172}
$$

**Proof.** Pull back the two scoring arms. Reversibility preserves the entire range of gains in the optimization. Both inputs select one label, at which constant extension realizes every entrance score. Apply Proposition 42.

The full loss is therefore determined by access to the optimal score at the entrance. Even exact recovery of every transmitted operation leaves any mismatch between preparation and transmission algebra in place at the terminal.

Lean  [Meter.counts](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L71) · [Meter.two](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L76) · [Decoder.transmit](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L208) · [Decoder.fair](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L217)

---

## 90　Marking the sign of the overlap

The full reading $I_*$ gives only the absolute overlap. To obtain a material parameter with a definite phase, install the orthogonal projection $P$ of §41 of the clock supplement. Write $P^\perp=1-P$ for its complement. Check at preparation that

$$
Px=Py,\qquad \langle P^\perp x,P^\perp y\rangle=0.
\tag{173}
$$

Orthogonal decomposition immediately gives

$$
\langle x,y\rangle=\|Px\|^2=r=\sqrt{1-2I_*}.
\tag{174}
$$

For example, route the common part of the two unit vectors to one storage mode and the remaining parts to separate orthogonal modes. Coincident and orthogonal preparations are both allowed.

When the common generator commutes with the projection, projected inner products persist. For an unbounded generator one must check preservation of each instantaneous domain by the projection and use differentiable vectors solving the evolution equation. This makes the preparation convention testable over time.

Lean  [Plate.equal](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/QuantumRecord.lean#L174) · [Plate.amplitude](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/QuantumRecord.lean#L177) · [Plate.read](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/QuantumRecord.lean#L183) · [Plate.persistent](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/QuantumRecord.lean#L229)

---

## 91　How four arms yield two levels

Put $L(u,v)=uP+vP^\perp$. Fix parameters $b\ge0,g>0$ measured in the same batch. With the four arms of the clock supplement and unit standby coefficient, take apparatus amplitude and operation

$$
d=L(\sqrt{b+16g},\sqrt{b+g}),\quad B=L(1,-1).
\tag{175}
$$

Take controller and clock amplitudes

$$
c=L(-3\sqrt g,-6\sqrt g),\qquad k=L(2\sqrt g,\sqrt g).
\tag{176}
$$

Using $P P^\perp=0$, the two levels on successive arms for apparatus, controller, clock and interference are $(b+16g,b+g)$, $(9g,36g)$, $(16g,4g)$ and $(-12g,12g)$. Sum the columns and weight by (174) to get

$$
M=b+(53-24r)g.
\tag{177}
$$

Both preparations give the same source. These coefficients come from a specific material and circuit. Changing the amplitudes requires recalibration.

Lean  [Plate.circuit](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/QuantumRecord.lean#L377) · [Plate.parts](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/QuantumRecord.lean#L388) · [Plate.source](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/QuantumRecord.lean#L403) · [Reading.prediction](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/QuantumRecord.lean#L484)

---

## 92　Bias from an incomplete readout

**Theorem 50. Calibration with error.** Insert the terminal reading into (177) and define

$$
\widehat M=b+(53-24r_j)g,\quad r_j=\sqrt{1-2I_j}.
\tag{178}
$$

Prediction agrees with the independently measured source exactly for sufficient interfaces. For all interfaces

$$
0\le M-\widehat M\le24g\sqrt{\epsilon/2}.
\tag{179}
$$

**Proof.** By Theorems 48 and 49, $r_j\ge r\ge0$, and

$$
(r_j-r)(r_j+r)=\epsilon/2.
\tag{180}
$$

The left side is at least $(r_j-r)^2$. Multiplying the difference of roots by $24g$ gives the error bound. Since $g>0$, equality of the readings is equivalent to equality of the roots, or $\epsilon=0$. The reasoning includes the endpoint $r=0$.

One trial value $D(B)$ can replace the infimum in the upper bound. A finite calibration test can thus certify accuracy without finding the restricted optimum.

Lean  [Decoder.identity](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L243) · [Decoder.limit](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L249) · [Meter.matched](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L79) · [Meter.error](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L85)

---

## 93　Counterexample 4. Loss at the interface

Take $x=e_0,\ y=r e_0+\sqrt{1-r^2}e_1$. Allow diagonal scores and identity transport. In three dimensions one can install the projection in (173) by unitary equivalence with a marked pair having the same Gram matrix.

Maximizing separately gives diagonal entries $(1-r^2)/(1+r^2)$ and $-1$. Thus

$$
I_j=\frac{1-r^2}{2(1+r^2)}<I_*\qquad(0<r<1).
\tag{181}
$$

![Figure 8. Full and diagonal scores at left. The solid line at right gives the normalized deficit, the dashed line its bound in (179).](network-decoder.svg)

This example follows by completing squares. Lean checks the general theorems. Exact algebra tests check sample values separately.

Lean  [Port.smaller](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L125) · [Decoder.any](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L257) · [Decoder.sharp](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L262)

---

## 94　Two accessible columns of the infinite array

Return to (99). Mark the projection onto $Z$. Both preparations have projected vector $Z/\sqrt2$. The remainders point along the orthogonal directions $e_0,e_1$. Hence

$$
r=\tfrac12,\qquad I_*=\tfrac38.
\tag{182}
$$

**Proposition 51. Implementability.** The lattice interface is sufficient.

**Proof.** The finite matrices formed from truncated $Z$ and the first two basis vectors are in the lattice algebra. Norm convergence of the truncations puts the corresponding rank-one operators in its closure. In particular the difference

$$
X_*=P_{x_0}-P_{x_1}
\tag{183}
$$

is implemented in the interface. Apply Theorem 48.

This proof does not require all bounded operators to belong to the lattice algebra. Access to the two columns protects the optimal gain of the specified preparations even if infinitely many other directions are restricted.

Lean  [Lattice.complete](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePair.lean#L298) · [Lattice.accessible](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePair.lean#L315) · [Lattice.marked](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePair.lean#L337) · [Lattice.index](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/LatticePair.lean#L349)

---

## 95　Repeating the test with feedback

**Theorem 52. Two spatial limits of one mark.** Use the same entrance and label within either feedback geometry of §82. Apply the four-arm fluctuation of §54 at the terminal. At each step and link,

$$
S=\frac{3}{8(1+m)},\qquad O=\frac{3m}{8(1+m)}.
\tag{184}
$$

**Proof.** Theorem 49 and Proposition 51 give the sum. On equal geometric labels, mirror scores already attain the full baseline value as a supremum. Insert the interference cost (110) into the optimization in (5).

By Counterexample 2 the pair at each fixed site is eventually $(S,O)=(3/8,0)$. Along the sites of (111),

$$
(S,O)\longrightarrow (0,3/8).
\tag{185}
$$

Feedback thus restores history identification while uniform spatial convergence still fails. The sum is exactly $3/8$ at every reading.

Lean  [Instrument.ready](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridTest.lean#L53) · [Instrument.setting](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridTest.lean#L56) · [Instrument.signal](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridTest.lean#L72) · [Instrument.limits](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridTest.lean#L102)

---

## 96　The cost of comparing across geometries

**Proposition 53. Two inferences for one supply.** The array's actual contact mean follows from (109). Keep the marker bench settings independent. Equation (178) at equal labels reproduces the actual mean exactly when

$$
b+41g=4\pi .
\tag{186}
$$

Taking $0<g\le4\pi/41$ permits a nonnegative $b$. This equality calibrates two instruments against one another. It is independent of geometric feedback.

With the same calibration, switch to distinct geometric labels. By (165) we have $I=1/2$. Therefore

$$
\widehat M_{\mathrm{cross}}=b+53g=4\pi+12g.
\tag{187}
$$

The excess is strictly positive. This reverses the sign of the bias in Counterexample 4. One procedure adds a distinguishing channel while the other restricts the available quantum scores.

Both effects occur under exact transmission. Testing conservation alone cannot pick a source comparison protocol.

Lean  [Instrument.response](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridTest.lean#L114) · [Instrument.excess](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridTest.lean#L120) · [Hybrid.distinct](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/JointMirror.lean#L106)

---

## 97　Forecasting a later source from an earlier mark

In a marked experiment evolve the two vectors with the commuting projection of §90. Let $b_t,g_t$ be material spectral parameters determined by the rulers at that time. Use a sufficient interface at $s$ and write $i$ for its terminal sum.

**Theorem 54. Source law across times.** At every admissible time $t$,

$$
M_t=b_t+(53-24\sqrt{1-2i})g_t.
\tag{188}
$$

**Proof.** A common self-adjoint generator makes the derivative of the overlap zero. By Lemma 46 and Theorems 48 and 49, $i$ equals the later full information. The marking conditions persist, allowing (177) at the later time.

If the entrance is insufficient, the right side is an estimate with error bounded by $24g_t\sqrt{\epsilon_s/2}$. Positivity comes from two positive levels. Relating this source to a total including gravity still requires independent measurement of the anisotropic response.

Lean  [Lab.gain](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/QuantumRecord.lean#L547) · [Lab.law](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/QuantumRecord.lean#L551) · [Decoder.compare](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L347) · [Decoder.load](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L377)

---

## 98　A force law open to experimental rejection

**Physical proposal E. A two-load balance.** Provide two independently adjustable virtual displacement arms at a point. Measure nonnegative normal load $x$ and shear load $s$ in the same curvature unit. Test the dimensionless force components $X,Y$ for

$$
X^2+Y^2=1,\qquad X,Y\ge0 .
\tag{189}
$$

At unit shear require $Y(x,1)>0$, with $x>0$ also giving $X(x,1)>0$. Define the ratio $H(x)=X(x,1)/Y(x,1)$ and require right continuity at zero. Test the torque relation at every load pair,

$$
H(x)Y(x,s)=sX(x,s).
\tag{190}
$$

Finally apply a small change of load along the direction indicated by the needle itself. The next section specifies which derivatives to check. All inputs concern local angles and loads. No energy expression has yet been given.

Lean  [Force.Needle](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L23) · [Needle.ratio](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L30) · [Needle.Test](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L37)

---

## 99　A displacement along the needle

Fix $x>0$ and set $A=X(x,1),B=Y(x,1)$. Scan with real parameter $z$ along

$$
(x_z,s_z)=(x+zA,1+zB).
\tag{191}
$$

Test that $F(z)=X(x_z,s_z)$ and $L(z)=Y(x_z,s_z)$ both have zero derivative at zero. This tests one direction starting from unit shear. Rotations in other directions are allowed.

**Lemma 55. Slope from response.** Under these tests, $H'(x)=1$.

**Proof.** Near zero $L$ stays positive. The torque relation gives

$$
H(x+zA)=(1+zB)F(z)/L(z).
\tag{192}
$$

The derivative of the right side at zero is $BA/B=A$. Since $A>0$, invert the change of variable using $z=(u-x)/A$ and differentiate the composite at $u=x$. The resulting slope is one.

This argument establishes the necessary differentiability of the torque function along the way.

Lean  [Needle.pull](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L32) · [Needle.deflect](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L33) · [Needle.along](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L51) · [Needle.slope](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L78)

---

## 100　One reference reading fixes the response

**Theorem 56. Classification of balances.** Every balance passing the tests has parameter

$$
\kappa=H(1)-1=H(0)\ge0.
\tag{193}
$$

Writing $R=\sqrt{(\kappa+x)^2+s^2}$, we have

$$
RX(x,s)=\kappa+x,\qquad RY(x,s)=s.
\tag{194}
$$

**Proof.** On the positive half-line Lemma 55 gives zero derivative for $H(x)-x$. It is constant. Let $x$ decrease to zero and use right continuity and the component signs for the first formula.

The torque test makes $(X,Y)$ collinear with $(\kappa+x,s)$. Their components are nonnegative and the former vector has unit length, which gives the second formula. If $R=0$ the equations hold with both sides zero.

In particular, the two components at the reference point $(1,1)$ determine the force at every nonzero load.

Lean  [Needle.offset](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L92) · [Needle.origin](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L101) · [Needle.vector](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L149) · [Needle.identifies](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L155)

---

## 101　Every nonnegative parameter passes the tests

**Proposition 57. Realization.** Take any $\kappa\ge0$ and use the quotients in (194) when $R>0$. The only possible singularity is $\kappa=x=s=0$. Set $X=1,Y=0$ there.

**Proof.** Direct substitution checks norm, signs, torque and reference ratio. Along the path of §99,

$$
(\kappa+x_z,s_z)=\left(1+\frac{z}{R(x,1)}\right)(\kappa+x,1).
\tag{195}
$$

The factor is positive in a neighborhood of zero. Normalization leaves the direction unchanged, so both derivatives vanish. Since $H(1)=\kappa+1$, the readout returns exactly the chosen parameter.

The tests thus admit a family with one degree of freedom. Even complete data along the normal axis need not suffice. We next compute the effect of this freedom on gravitational work.

Lean  [Standard.unit_shear](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L178) · [Standard.fixed](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L187) · [Standard.test](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L219) · [Standard.calibration](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceStandard.lean#L256)

---

## 102　Accumulating force along a stroke

**Definition 3. Stroke.** Parametrize a curve $u\in[0,1]$ with loads $x(u),s(u)$. The loads are continuous and nonnegative, differentiable in the interior with velocities extending continuously to the ends. In the interior require $x+s>0$. In common units integrate the force components,

$$
W=\int_0^1 [X(x,s)x'+Y(x,s)s']\,du.
\tag{196}
$$

Here $u$ indexes the instrument settings. The trial loads change along this curve. No alternative cosmic history has to be enacted.

The integral is meaningful even if both loads vanish at either end. By Theorem 56 the integrand is continuous in the interior, and unit length gives

$$
|X x'+Y s'|\le |x'|+|s'|.
\tag{197}
$$

The right side is integrable on the closed interval. Values of the force at individual endpoints cannot affect the integral.

Lean  [Force.Stroke](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L25) · [Stroke.read](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L43) · [Stroke.speed](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L83) · [Stroke.integrable](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L98)

---

## 103　Why the stroke may be changed

**Theorem 58. Path independence.** Two admissible strokes with matching initial and final loads give the same work (196) on a fixed balance.

**Proof.** In the interior of any stroke, (194) gives

$$
R(Xx'+Ys')=(\kappa+x)x'+ss'.
\tag{198}
$$

There $R>0$. Differentiate the square of the radius and cancel $2R$ to identify the integrand with the derivative of the radius. Continuity of the radius at the endpoints and integrability give, by the fundamental theorem of calculus,

$$
W=R(x(1),s(1))-R(x(0),s(0)).
\tag{199}
$$

It suffices to match the endpoints. Intermediate settings and speeds are free.

The local force tests thus predict a potential difference. A discrepancy between measured integrals on admissible strokes calls for checks of torque, directional derivatives and instrument hysteresis.

Lean  [Stroke.relation](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L58) · [Stroke.derivative](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L64) · [Stroke.difference](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L105) · [Stroke.independent](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L109)

---

## 104　Reference zero, positivity and existence

Let $q$ be the signed normal trace and $v\ge0$ the directional dispersion. Start unloaded and end at loads $|q|,\sqrt v$. This step loses the sign of the trace. Retain its sign separately for the field equations.

**Theorem 59. Unloaded reference.** Every such input pair yields one and only one work reading,

$$
w_\kappa(q,v)=\sqrt{(\kappa+|q|)^2+v}-\kappa.
\tag{200}
$$

**Proof.** Even if both loads are zero there is an admissible test stroke,

$$
x(u)=u|q|+u(1-u),\qquad s(u)=u\sqrt v .
\tag{201}
$$

Apply Theorem 58. The initial radius is $\kappa$. Evaluating the final radius gives the formula. The reading is at least $|q|$ and vanishes exactly at $q=v=0$.

The unloaded stroke supplies a reproducible zero. Interpreting this work as a cosmic energy remains a physical hypothesis.

Lean  [Stroke.route](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L118) · [Needle.absolute](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L151) · [Needle.unique](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L170) · [Needle.positive_work](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L173)

---

## 105　Counterexample 5. Shear ambiguity

Take two balances passing the tests with different nonnegative parameters. For $v=0$ both always return $|q|$. For $v>0$, rationalize (200) to obtain

$$
w_\kappa-|q|=\frac{v}{\sqrt{(\kappa+|q|)^2+v}+\kappa+|q|}.
\tag{202}
$$

The denominator increases strictly. The two readings therefore differ at every positive shear load.

![Figure 9. Normal load fixed at one. Force components at left and stroke integrals for different reference settings at right.](network-work.svg)

Even with common information and geometry, a directional standard is needed. The reference setting of §100 suffices.

Lean  [Needle.anisotropic](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L179) · [Needle.reference_matters](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L193) · [Force.range](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceReading.lean#L142)

---

## 106　Why action endpoint terms drop out

For a virtual work realization, let $A_j(x,s;r)$ be the action at fixed loads in modes $j=1,2$. Vary the interior displacement $r$ while holding the trial's endpoint configurations $a_j,b_j$ fixed. Require the derivatives to exist. Set

$$
X=\partial_r A_1|_{r=0},\qquad Y=\partial_r A_2|_{r=0}.
\tag{203}
$$

**Proposition 60. Endpoint invariance.** For any real function $F$ the change

$$
A_j\longmapsto A_j+F(b_j)-F(a_j)
\tag{204}
$$

leaves the two components and all stroke integrals unchanged. At fixed load the added term is independent of $r$. Hence the derivatives agree. Endpoint data may depend on the load or mode.

Only the interior variation is differentiated. Moving the endpoints during the variation would remove a premise. The derivation uses no canonical Hamiltonian, net gravitational flux or distant light scattering.

Lean  [Assay.needle](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceReading.lean#L33) · [Assay.unchanged](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceReading.lean#L40) · [Assay.work](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceReading.lean#L43) · [Assay.measured](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceReading.lean#L46)

---

## 107　Recovering both forces from the gains

Prepare a probe with Bloch vector $(Y,0,X)$. Unit length makes it pure. Choose a test experiment of total gain $i>0$. For each Pauli observable $T$ use four settings on the unrestricted calibration bench,

$$
D(a,l)=i/S(a,l)-1,\quad a,l\in\{-1,1\}.
\tag{205}
$$

**Proposition 61. Quantum inversion.** Define

$$
\bar T=\tfrac18\sum_{a,l=\pm1}alD(a,l).
\tag{206}
$$

By (4) and (7), $D$ is the shifted quadratic cost. Taking the odd parts in both variables leaves only $2al$ times the expectation of $T$. Therefore $\bar Z=X,\ \bar X=Y$, where the barred letters denote measured Pauli operators. At unit loads,

$$
\kappa=\bar Z/\bar X-1.
\tag{207}
$$

A zero source gain cannot support this division. An independent reference pair with positive gain can. The transduction from needle to probe must itself be tested.

Lean  [Bench.first](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Controller.lean#L235) · [Qubit.pure](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceReading.lean#L66) · [Qubit.observed](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceReading.lean#L85) · [Qubit.calibrates](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceReading.lean#L91)

---

## 108　Propagating uncertainty in the standard

At unit loads let $A,B$ be the two reported components with absolute errors at most $\delta<B$. Put

$$
k_-=\max\left(0,\frac{A-\delta}{B+\delta}-1\right),\qquad k_+=\frac{A+\delta}{B-\delta}-1.
\tag{208}
$$

**Theorem 62. Calibration error.** The true parameter lies in $[k_-,k_+]$. At every load,

$$
w_{k_+}\le w_\kappa\le w_{k_-},\quad
w_{k_-}-w_{k_+}\le k_+-k_-.
\tag{209}
$$

**Proof.** Bound the quotient of §107 by the two extreme ratios with positive denominators, then apply nonnegativity from Theorem 56. With zero error the interval collapses to the measured parameter.

By (202) and the case of zero shear, the reading is nonincreasing in the parameter. The radical in (200) is nondecreasing. Subtraction gives the width bound.

When uncertainty includes a zero denominator this test supplies no finite upper bound.

Lean  [Trial.certified](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceReading.lean#L117) · [Trial.exact](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceReading.lean#L134) · [Force.range](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceReading.lean#L142) · [Force.forecast](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ForceReading.lean#L157)

---

## 109　The geometric loads

Fix the material labels and the orthogonal normal. Let $H$ be the symmetric tensor of directional strain rates per proper time and $\mathcal C$ the matrix of spatial sectional curvature in the dual representation. Here the tensor $H$ replaces the scalar ratio in §98. Set

$$
J=\mathcal C+\operatorname{cof}H,\quad q=\operatorname{tr}J,\quad
v=\tfrac65\|J-q\mathbf1/3\|_F^2.
\tag{210}
$$

In an orthonormal frame $q$ is half the spatial scalar curvature plus the sum of pairwise products of principal rates. The normal Einstein equation gives

$$
q=\Lambda+\gamma\rho,\quad \gamma=8\pi G>0.
\tag{211}
$$

Here $\rho$ is the nonvacuum density measured by the normal. It includes apparatus, controller and clock. Counting them again would duplicate the source. The remaining field equations test stresses and momentum.

Equation (210) retains products of rates. Equal rates of volume change can leave different shear loads.

Lean  [CellData.mass](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Controller.lean#L272) · [Optics.channel](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FieldWork.lean#L28) · [Optics.scalar](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FieldWork.lean#L41) · [Optics.angular](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FieldWork.lean#L52)

---

## 110　Reading trace and dispersion from the gains

Use $X=q\mathbf1,\ R=v$ in (4), retaining the joint source $T$. On a sufficient one-label bench obtain a positive total $i$ with the arms combined. Put

$$
A(a)=i/S(a,0)-1 .
\tag{212}
$$

The second argument is the readout coupling. Setting it to zero changes the scoring and leaves the physical source installed. By (7), $A(a)=(q+a)^2+v$.

**Theorem 63. Load inversion.** Three bias settings give

$$
q=\frac{A(1)-A(-1)}4,\qquad v=A(0)-q^2 .
\tag{213}
$$

**Proof.** Subtract the two squares to retain the linear term, then remove the squared trace at zero bias. Substitution into (200) returns the independent force reading.

Direct ruler and sectional curvature data provide a cross-check. Prediction across times still requires later directional data or a solution of their dynamics.

Lean  [Optics.sum](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FieldWork.lean#L39) · [Optics.mean](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FieldWork.lean#L55) · [Optics.rest](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FieldWork.lean#L59) · [Optics.read](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FieldWork.lean#L63)

---

## 111　From local strokes to a bulk report

**Calibration convention.** On one material slice convert work from the unloaded reference into density by $1/\gamma$. Accumulate it with proper volume. The units recover the matter density for an isotropic load with zero cosmological constant and nonnegative source.

**Theorem 64. Uniqueness of the report.** With the balance and geometric data fixed, all admissible reports give

$$
E_\kappa(t)=\frac1\gamma\int_{\Sigma_t}
w_\kappa(q_t(x),v_t(x))\,dV_t(x).
\tag{214}
$$

**Proof.** Theorem 59 gives a unique realizable work at every point. Those values yield an integral in the extended nonnegative reals. Conversely all reports must use the same values pointwise. Theorem 63 allows gain experiments to supply both inputs.

Physical integration uses measurable fields. The formal lower integral also handles more general functions. Uniqueness here is relative to the specified instrument and slice.

Lean  [Plate.reports](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FieldWork.lean#L77) · [Plate.value](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FieldWork.lean#L84) · [Plate.unique](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FieldWork.lean#L95) · [Plate.instrument](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FieldWork.lean#L132)

---

## 112　Which inputs still have to be supplied?

Two independent checks can now be made on a single slice.

**Geometric measurements.** Use directional rulers, nearby curvature and rates in (210), or the three bias settings in (213). This determines work given a calibrated balance, independently of how the marks were prepared.

**Source measurements.** Combine an earlier terminal gain with later rulers to predict the source by Theorem 54. Use the density factor and normal constraint for $q_t$. The later measured source is absent from this prediction.

**Remaining input.** Source data alone still lack $v_t$. The scalar constraint fixes only the trace. Diagonalize $J$ and denote its eigenvalues by $w_i$. Expanding squares gives

$$
v=\tfrac25\sum_{i<j}(w_i-w_j)^2.
\tag{215}
$$

In an evolving space this term can depend directly on the instantaneous rates in each direction.

Lean  [Field.equality](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L474) · [Survey.trace](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L857) · [Survey.values](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L149)

---

## 113　Material and pressure on a three-torus

Take the flat three-torus of §§55–58 of the clock supplement with $\gamma=1,\Lambda=0$ and unit coordinate periods. Use normal proper time and physical periods $a_i>0$. Write

$$
h_i=\dot a_i/a_i,\quad y_i=1/a_i,\quad V=a_1a_2a_3 .
\tag{216}
$$

Use one sufficient reading $i_0$ and two affine spectral functions. With material coefficients $B_j,G_j$ in those functions, (188) gives

$$
C=53-24\sqrt{1-2i_0},\qquad
M=\sum_{j=0}^3(B_j+C G_j)y_j,\quad y_0=1.
\tag{217}
$$

Hold the mark fixed and apply separate virtual elongations. The pressures are

$$
p_i=-\frac{a_i}V\partial_{a_i}M=\frac{(B_i+C G_i)y_i}{V}.
\tag{218}
$$

During evolution $C$ is fixed by marking and conservation. The chain rule gives $\dot M=-V\sum_i h_i p_i$. This is the source power. The bulk geometric work has an additional contribution.

Lean  [Rule.virtual](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L88) · [Periods.predict](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L163) · [Periods.derivative](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L172) · [Periods.work](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L227)

---

## 114　Why the normal constraint persists

Put $\theta=\sum_i h_i,\ \rho=M/V$. Use the spatial evolution equations

$$
\dot h_i=-\theta h_i+p_i+\tfrac12(\rho-\sum_j p_j).
\tag{219}
$$

**Lemma 65. Constraint propagation.** If $q=\rho$ initially, equality holds throughout the connected interval of evolution.

**Proof.** Flatness gives $q=\sum_{i<j} h_i h_j$ by (210). Substitute (219) and separately differentiate the source density,

$$
\dot q=-2\theta q+\theta\rho-\sum_i h_i p_i,\qquad
\dot\rho=-\theta\rho-\sum_i h_i p_i.
\tag{220}
$$

Thus $V^2(q-\rho)$ has zero derivative. Its initial value is zero and $V>0$. Substitution also checks all spatial and mixed components.

No conservation of $M$ is assumed. Its rate from material work enters the proof. Since the marked levels give $M>0$, simultaneous vanishing of the three rates is inconsistent with this model's constraint.

Lean  [Periods.physical](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L180) · [Periods.pair](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L199) · [Periods.einstein](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L211) · [Periods.no_rest](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L296)

---

## 115　From terminal gains to three-axis work

**Theorem 66. Three-axis prediction.** Under §§113–114 measure $i_0$ on the hybrid array at a fixed label. Use a sufficient source interface and a balance passing §§98–99. Define

$$
w=(h_2h_3,h_3h_1,h_1h_2),\qquad
v=\tfrac25\sum_{i<j}(w_i-w_j)^2.
\tag{221}
$$

Every report then has the same finite value satisfying

$$
E_\kappa=\sqrt{(\kappa V+M)^2+V^2v}-\kappa V\ge M>0.
\tag{222}
$$

**Proof.** Theorems 49 and 54 yield $M$ in (217). Lemma 65 gives $q=M/V$. The cofactor in (210) has eigenvalues $w_i$. Use (215) for dispersion. Apply Theorems 59 and 64 to a uniform cell and bring the positive volume inside the root.

When $i_0>0$, the same reading can normalize both quantum trials in Proposition 61, determining the unknown balance parameter independently.

Lean  [Dynamic.relation](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/DirectionalWork.lean#L51) · [Dynamic.prediction](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/DirectionalWork.lean#L80) · [Meter.relation](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L96) · [Meter.actual](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L107)

---

## 116　Varying work at fixed trace and volume

By Theorem 66,

$$
(E_\kappa-M)(E_\kappa+M+2\kappa V)=V^2v.
\tag{223}
$$

With positive trace, equality of the three products forces equality of the three rates. Set $V=1$ and take any $r>0$ with

$$
h_1=h_2=r,\qquad h_3=(3-r^2)/(2r).
\tag{224}
$$

Then $q=3$ is constant and $v=9(r^2-1)^2/5$. These are choices of initial data at an event. Points need not lie on the same solution.

![Figure 10. Two equal rates and a third maintain the trace. The right panel compares the excess work for two balances on the same geometry.](network-axes.svg)

Replacing all three-axis data by volume and source would erase a measurable difference in §115.

Lean  [Periods.shear](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L266) · [Dynamic.value](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/DirectionalWork.lean#L36) · [Needle.anisotropic](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrokeWork.lean#L179)

---

## 117　What one more time derivative requires

Hold $\kappa$ fixed in (222). Put $D=\sqrt{(\kappa+q)^2+v}>0$. Strict positivity of the normal trace allows direct differentiation of (214),

$$
\dot E_\kappa=\theta E_\kappa+
V\,\frac{2(\kappa+q)\dot q+\dot v}{2D}.
\tag{225}
$$

For cyclic indices $i,j,k$ take $d_i=\dot h_i$ from (219). Then $\dot w_i=d_jh_k+h_jd_k$. Furthermore,

$$
\dot v=\tfrac{12}5\left(w\cdot\dot w-q\dot q/3\right),\qquad
\dot q=-\theta q-\sum_i h_i p_i .
\tag{226}
$$

The power formula thus uses the present scales, rates, initial gain and material derivatives. The principal pressures follow from (218). Changing the lattice material can keep instantaneous $M$ and $q$ fixed while changing slopes.

Equal direction products give $v=\dot v=0$ at that instant and the total power reduces to source power. In general Theorem 66 is a state relation. The power calculation additionally invokes spatial dynamics.

Lean  [Periods.work](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L227) · [Periods.power](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L311) · [Periods.powered](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L278)

---

## 118　Controlling two errors separately

With geometry fixed replace the source in (222) by the forecast in (178), calling the result $Y(k)$. Set $e=24g_t\sqrt{\epsilon_s/2}$. Assume the reference error band of §108 covers the true needle.

**Theorem 67. Joint interval.** Even for insufficient access we have

$$
Y(k_+)\le E_\kappa\le Y(k_-)+e .
\tag{227}
$$

The width is at most

$$
V(k_+-k_-)+e.
\tag{228}
$$

**Proof.** At fixed calibration (222) increases strictly with a nonnegative source. Its radical is a planar norm. The reverse triangle inequality bounds the reading difference by the source difference, giving $e$ by Theorem 50. Apply Theorem 62 per unit volume and multiply by volume.

With exact calibration, prediction agrees exactly when the entrance suffices. This uses strict positivity of the source. A vacuum term allowing sign changes needs separate treatment.

Lean  [Network.response](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L294) · [Decoder.directional](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L397) · [Dynamic.drift](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/DirectionalWork.lean#L102) · [Dynamic.interval](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/DirectionalWork.lean#L116)

---

## 119　Material labels and directional rates

For each material label $x$ and direction $d$ give positive proper length $L_t(x,d)$ and positive clock rate $N_t(x)$. At the sampling time select six directions from the rulers that recover a symmetric tensor. Hold their labels fixed during differentiation and measure

$$
r_d(t,x)=\frac1{N_t(x)}
\left.\frac{d}{du}\log L_u(x,d)\right|_{u=t}.
\tag{229}
$$

The complete length field determines spatial curvature and proper volume. Insert the reconstructed rates into (210). Install the marks of §97 at each point. Let $n_t,b_t,g_t$ be nonnegative number density, nonnegative baseline and positive spectral parameter, determined by fixed functions of the length field.

Assume nonvacuum density equals number density times local source and impose the normal constraint. Use one observed gain field $i(x)$ to form

$$
m_t=b_t+(53-24\sqrt{1-2i})g_t,\qquad
q_t^i=\Lambda+\gamma n_t m_t.
\tag{230}
$$

Local marking must persist. Internal exchange can invalidate that condition.

Lean  [Rulers.Survey](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L814) · [Survey.signal](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L848) · [Survey.trace](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L857) · [Survey.total](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L867)

---

## 120　Using a single initial field across time

Take one reference time $s$. At each material point use an admissible hybrid array and a sufficient single-label interface for $i(x)$ in §119. Define

$$
\mathcal E_t(i)=\int_{\Sigma_t}
\frac{w_\kappa(q_t^i,v_t)}\gamma\,dV_t .
\tag{231}
$$

**Theorem 68. Actual terminal field to total work.** A value $e$ qualifies as a bulk work report at time $t$ exactly when

$$
e=\mathcal E_t(i).
\tag{232}
$$

**Proof.** Theorem 49 identifies terminal readings with entrance gains. Sufficiency in Theorem 48 recovers the full preparation gain. By Theorem 54 the source in (230) is the actual one at $t$. The normal equation gives $q_t^i=q_t$. Keep the measured dispersion and apply Theorem 59 pointwise, then Theorem 64 for the equivalence.

The inputs omit future source and work values. Future geometry requires additional measurements or dynamics.

Lean  [Field.equality](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L474) · [Field.amount](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L479) · [Survey.values](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L149) · [Survey.motion](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L160)

---

## 121　Strict conservation at rest in every direction

**Theorem 69. Static conservation.** Use the same material labels as in Theorem 68 on a connected open interval. The condition of rest is that at every point, direction and time,

$$
\partial_t L_t(x,d)=0 .
\tag{233}
$$

The balance reports are unique and equal at any two times. In the finite case,

$$
E_\kappa(s)=\mathcal E_s(i)=\mathcal E_t(i)=E_\kappa(t).
\tag{234}
$$

**Proof.** Theorem 68 gives the outer equalities. Each ruler is constant by the mean value theorem. Length field, curvature, volume, spectral functions and number density are fixed. All normal rates vanish even with clock rates varying in space and time. With the fixed earlier field, (230) predicts identical traces. Dispersion also agrees. Integration gives the middle equality.

No time-translation symmetry was assumed. Two infinite integrals do not certify a conserved finite energy.

Lean  [Survey.stationary](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L888) · [Recorder.fixed_label](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Capture.lean#L453) · [Field.static](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L483) · [Survey.static](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L153)

---

## 122　An independent geometric check

There is an independent check on Theorem 69. Given the instrument definition (214) and full geometry, (233) directly gives

$$
J_t=\mathcal C_t=\mathcal C_s=J_s,\qquad dV_t=dV_s.
\tag{235}
$$

Consequently the work is equal. This argument uses no marks at all. Conservation of the gains in the preceding proof connects the earlier quantum trial to actual sources on different slices. A purely geometric report for fixed rulers has its own sufficient proof.

**Compact check.** For a marked round three-sphere, equal radii at two events with radius-dependent material functions give the same $M$ by (188). At zero vacuum and $\gamma=1$ isotropy and the normal constraint yield

$$
E_\kappa=M=6\pi^2 a(1+\dot a^2).
\tag{236}
$$

Equal energy at equal radius also uses common marking and material. The radius alone cannot fix the rate across different solutions.

Lean  [Plate.value](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FieldWork.lean#L84) · [Plate.static](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FieldWork.lean#L107) · [Meter.rigid](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L124)

---

## 123　Interface errors on noncompact space

Allow insufficient interfaces at each point in §119. Let $A,B$ denote the forecast from terminal data and the direct geometric report. Form the integrated margin

$$
\Delta=\int 24n_t g_t\sqrt{\epsilon_s/2}\,dV_t.
\tag{237}
$$

**Theorem 70. Spatial error.** For measurable margin and either sign of $\Lambda$,

$$
A\le B+\Delta,\qquad B\le A+\Delta.
\tag{238}
$$

For finite $\Delta$ the reports are finite or divergent together. If $\Lambda\ge0$, even a divergent margin leaves

$$
A\le B\le(53/29)A .
\tag{239}
$$

**Proof.** Two reverse triangle inequalities make (200) 1-Lipschitz in the signed trace. Use Theorem 50 and (230), then integrate pointwise bounds. With nonnegative vacuum both traces are nonnegative. The two levels bound the true trace by $53/29$ times the estimate. Use work at least as large as the trace and the same Lipschitz bound.

Lean  [Field.prediction](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L491) · [Field.integrated](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L553) · [Field.same_domain](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L566) · [Field.finiteness](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkEnergy.lean#L603)

---

## 124　Which spatial decay suffices?

**Theorem 71. Finiteness criterion.** In Theorem 68 assume measurability of the nonnegative functions

$$
A=|q_t^i|,\qquad B=\frac{v_t}{\kappa+\sqrt{v_t}},
\tag{240}
$$

setting $B=0$ at zero numerator. Finiteness is equivalent to separate integrability of both terms in proper volume.

**Proof.** Equation (202) gives $w_\kappa\le A+B$. Using $v_t=B(\kappa+\sqrt{v_t})\ge \kappa B+B^2$ and $(A+B)^2/4\le(A^2+B^2)/2$, compare $R^2$ with $[\kappa+(A+B)/2]^2$ to obtain

$$
\tfrac12(A+B)\le w_\kappa(q_t^i,v_t)\le A+B.
\tag{241}
$$

Integrate. For scans pushing their sampling measure to proper volume with additive registration on disjoint sets, correct constant readings and preservation of increasing limits, first check simple functions and then pass to the limit. All such scans agree.

Lean  [Plate.convergence](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FieldWork.lean#L115) · [Survey.finite](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L917) · [Survey.scan](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockAxes.lean#L908) · [Reading.scan](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridWork.lean#L99)

---

## 125　Counterexample 6. Infinite work with feedback

Return to the translating cylinder (116). The center may move under a common feedback protocol while all directional lengths remain fixed. The cross-section is a unit two-sphere and the axial direction is flat. Hence

$$
J=\operatorname{diag}(1,0,0),\quad q=1,\quad v=4/5.
\tag{242}
$$

Calibrate one same-label experiment by (186) and take $\gamma=1,\Lambda=0$. By Proposition 53 the quantum source divided by the volume $4\pi$ per unit axial length predicts precisely the normal density one. For any measurable axial region $B$,

$$
E_\kappa(B)=4\pi\left(\sqrt{(\kappa+1)^2+4/5}-\kappa\right)|B| .
\tag{243}
$$

The coefficient is finite and positive. Every region of finite positive length gives a finite positive conserved reading. The whole space gives infinity. Even the reports on growing finite intervals have no common finite upper bound.

The space passes finite-time causal coverage and the feedback test at one rod. It fails the decay criterion in Theorem 71.

Lean  [Reading.physical](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridWork.lean#L35) · [Instrument.forecast](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridWork.lean#L146) · [Instrument.conclusion](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridWork.lean#L152) · [Reading.convergence](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridWork.lean#L80)

---

## 126　Even a finite conserved clock count is insufficient

**Theorem 72. Coexistence of two limits.** Per unit angular factor the clock count is finite and conserved. The work report in Counterexample 6 is simultaneously infinite.

**Proof.** Put $y=x-a(t)$. Clock number density equals transverse pressure. Direct integration gives

$$
\int_{-R}^R\frac{dy}{(1+y^2)^2}
=\arctan R+\frac{R}{1+R^2}\longrightarrow\frac\pi2 .
\tag{244}
$$

Translation preserves the integral. The interval length in (243) is $2R$.

![Figure 11. The clock count at left approaches a finite value. Work at right is normalized by the value per unit length and grows linearly with window size.](network-tails.svg)

Spatial decay of one conserved density cannot establish integrable tails for another.

Lean  [Population.exact_count](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FiniteClock.lean#L61) · [Population.calibrated](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FiniteClock.lean#L73) · [Population.no_upper](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FiniteClock.lean#L81) · [Population.coexist](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FiniteClock.lean#L94)

---

## 127　A protocol for testing the local bound

**Measure the contact.** Over a fixed proper interval measure operation, controller, clock and combined expectations separately. Repeat for both trial circuits and subtract the common baseline to obtain the working amplitude pairing. Measure $|f|$ from accumulated phase to avoid a final angle known only modulo a period.

**Cross-check.** With readable arm labels use the resolution in (26) to check the pointer bound. Measure the second response to opposite strain and the wave speed. If the sample passes proposals A and B but violates (39), test local causality and the load accounting together.

**Specify the region.** For a local observable trace delays back to its contributing links and compute a bound from (54). Recompute at a different site. Counterexample 2 explains why one cannot carry this number over unchanged to all of a noncompact space.

Lean  [Trials.bound](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/PointerMeter.lean#L176) · [Elastic.certificate](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ElasticClock.lean#L179) · [Edge.necessary](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/StrainClosure.lean#L57) · [Array.strength](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/ClockNetwork.lean#L581)

---

## 128　Testing a prediction of recovery

**First.** At a chosen rod measure pressure and its spatial derivative. Recover signed position by (120) and velocity from current. A single unsigned lapse is insufficient. Without a physical reference for the origin, translation itself could amount to coordinate relabeling.

**Second.** Keep one feedback protocol, check its two-port response at different positions and propagate measurement errors by (139). Longer time separations require higher precision in the earlier reading.

**Third.** On one realized history perform the transport and inverse on finite regions. Compare local expectations across exhaustions. Theorem 41 concerns the entire set of accessible scores. Even exact agreement on a small probe set cannot establish invertibility for the full transformation.

Counterexample 3 fails at the second step, Counterexample 1 at the third. The two mechanisms can be investigated separately.

Lean  [Moving.loss](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/SmoothLoss.lean#L165) · [Drive.same](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L136) · [Carriers.identifies](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L98) · [Family.determines](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L141)

---

## 129　Three checks on the total

**Material check.** Send both marks through one interface on the chosen geometry. Check the two-column error. Measure the material levels and a later source independently. Compare (188) and the error band in Theorem 50. Keep the later source out of the parameter fit.

**Force check.** Determine the reference direction and predict work with two or more strokes to the same endpoint. Interchange the order of component readings to test for hysteresis. Disagreement calls for a review of the premises of Theorem 58.

**Spatial check.** Fix observer and slice, enlarge the sample and test the two tails in §124 separately. An apparent plateau on finite regions can miss distant contributions. Changing slices also changes normal and volume, a separate issue.

Lean  [Meter.error](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L85) · [Meter.actual](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L107) · [Survey.static](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L153) · [Population.coexist](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/FiniteClock.lean#L94)

---

## 130　Scope of the Lean formalization

The [42 modules](https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/NETWORK.proofs.md) of this supplement contain 745 individually registered theorems. Formal objects include complex star algebras, Hilbert spaces, optical integrals, differential equations, infinite products and nonnegative integration. Section links lead to source declarations.

**Physical input.** Interference wiring, wave equation, causal propagation and material response are experimental premises. Lean proves their mathematical consequences and checks explicit data for counterexamples. Existence of a formal model does not establish that a real material realizes all proposals.

**Field equations.** Gravity uses explicit metrics and curvature in the specified frames. An independent symbolic program also computes inverses, connection and Ricci tensor from coordinate metrics. Both checks are specific to the model families. They do not formalize the Einstein–matter initial value problem on all manifolds.

Lean  [Machine.history](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Unmarked.lean#L118) · [Carriers.path](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L93) · [Drive.same](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HarmonicServo.lean#L136) · [Meter.actual](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L107)

---

## 131　Replay and axiom dependencies

**Environment.** The network run uses Lean 4.24.0 and the repository lock for Mathlib. The first four supplements and this one supply 58 files. Compile into a new temporary directory with warnings as errors. Check individual axiom reports for the registered theorems.

**Replay.** The [kernel program](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/NetworkAudit.lean) replays 21,052 declarations from 815 project modules over upstream imports alone. These include 14,432 theorem constants counting generated terms. One theorem identical to an upstream declaration is checked again under a fresh name.

**Axioms.** The transitive set contains only propositional extensionality, classical choice and quotient soundness. See the [full output](https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/NETWORK.txt) and [theorem index](https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/NETWORK.proofs.md) linking each declaration to its report. These counts stop at the network supplement. Later extensions report separate cumulative totals.

---

## 132　Checking what the proof uses

The [checker](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/check_network.py) extracts a graph from proof terms. Its 143 roots cover all 745 registered results. It checks 10,567 reachable pairs within this supplement and 44 selected targets in earlier proofs, giving 10,611 pairs. It also specifies 254 internal dependencies for 75 critical results.

**Exclusions.** Across 75 groups, 4,949 forbidden targets are checked for absence. For instance the balance test must have no path to the work theorem. Graph reachability cannot detect a physical premise that rephrases the conclusion under a new name. The operational content still needs review.

**Cut.** Four constructions each require two kinematic dependencies. Removing the carrier-to-path construction must break all eight connections. This catches direct references bypassing that construction.

Lean  [Carriers.velocity](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L78) · [Carriers.path](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/Carriers.lean#L93) · [Hybrid.Family](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridHistory.lean#L50) · [Hybrid.Meter](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/HybridEnergy.lean#L32)

---

## 133　Testing the checker with altered copies

**41 checks expected to fail.** Modify only test copies and check the reason for each rejection. Reassign one theorem to the wrong module and add one extra axiom. Break 12 critical paths, introduce 18 forbidden dependencies, remove a kinematic proof and insert eight bypasses. All alterations are rejected.

For instance, forcing a calibration test to depend on its prediction should trigger an exclusion. These changes affect parsed reports or graphs. The original proofs and kernel environment remain intact.

**Independent exact calculations.** The [symbolic program](https://github.com/beiyu252/papers/blob/3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63/symmetry-order/verification/network_cases.py) performs 5,374 positive checks in 79 groups and detects 460 negative cases in 19 groups. Topics include noncommuting matrices, travel times, field equations, two-column loss and virtual work. Example counts are separate from theorem counts.

---

## 134　Reproducing the checks

Start in the repository verification directory. For a new installation follow the [environment guide](https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/README.en.md) for the toolchain, then run

```sh
python -m pip install -r requirements.txt
cd formal
lake exe cache get
lake build SymmetryOrder
cd ..
python check_network.py --lean
```

Omitting the Lean option runs only the source inventory and finite examples. Success with the option ends in NETWORK VERIFICATION PASSED. Search the [run log](https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/NETWORK.txt) for a theorem's qualified name.

```sh
python network_plot.py --check
node check_network.mjs
python check_network_editions.py --pdf
```

The last three commands check [figures](https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/network_plot.py), [lab calculations](https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/check_network.mjs) and [paired editions](https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/check_network_editions.py). Download the [experiment](https://github.com/beiyu252/papers/blob/f4c5675dd2777a116d1285b618d8d2d989e54a64/symmetry-order/verification/network.html) to open it offline. The six panels use 168,321 numerical samples and 1,000,758 comparisons. Floating-point comparisons do not certify infinite limits.

---

## 135　Answers to the original questions

**Can one quantity measure both?** For specified preparations and scores, mean square prediction gain measures both shares. Mirror restrictions give an operational meaning. The four-arm cost includes actual backreaction in both optimizations. Theorem 41 gives a conserving joint experiment.

**Does isolation suffice?** Counterexamples 1 and 3 obstruct unconditional quantum limits and history identification. In the specified medium, closing the ports combines with causal propagation and a constitutive response to bound interactions. Feedback at one rod then prevents merger of the translation histories.

**Can the readings predict energy?** Marker and force tests connect observations to (222) and (231). Neither static Theorem 69 nor dynamic Theorem 66 assumes time-translation symmetry or energy conservation. Counterexamples 4–6 show that readout, calibration and spatial finiteness need independent justification.

---

## 136　Physical tests left open

**Backreaction.** Geometry here uses the first moment and stress response of the operation source. Scoring includes correlations and second moments. If fluctuations also drive geometry, clocks, controllers and gravity will change together. Coverage and recovery must then be retested. Stochastic gravity provides background [8].

**Resolution.** Two histories distinct at every finite time can become increasingly difficult to tell apart. Counterexample 2 also calls for specifying the sampling weights of distant sites to distinguish pointwise convergence from an actual detector limit.

**Total.** Scan independence within a slice leaves changes of slicing open. The [companion study](https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/CALIBRATION.en.md) considers reference clocks, sampling weights, doubled loads and gravitational slices. It tests power on solutions with anisotropic stress.

[Main paper](https://github.com/beiyu252/papers/blob/main/symmetry-order/paper.en.md)　[Previous supplement](https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/CONTROL.en.md)　[Reader guide](https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/README.en.md)

---

## 137　References　Readout and interaction strength

References [1,2] give background on quadratic estimation and statistical distance. Section 88 compares gain on two vectors. Full code recovery [3] and quantum speed limits [4] address different questions.

**[1]** S. Personick. Application of quantum estimation theory to analog communication over quantum channels. *IEEE Transactions on Information Theory* **17**, 240–246 (1971). [DOI](https://doi.org/10.1109/tit.1971.1054643)

**[2]** W. K. Wootters. Statistical distance and Hilbert space. *Physical Review D* **23**, 357–362 (1981). [DOI](https://doi.org/10.1103/physrevd.23.357)

**[3]** Emanuel Knill, Raymond Laflamme. Theory of quantum error-correcting codes. *Physical Review A* **55**, 900–911 (1997). [DOI](https://doi.org/10.1103/physreva.55.900)

**[4]** Sebastian Deffner, Steve Campbell. Quantum speed limits: from Heisenberg’s uncertainty principle to optimal quantum control. *Journal of Physics A: Mathematical and Theoretical* **50**, 453001 (2017). [DOI](https://doi.org/10.1088/1751-8121/aa86c6)

---

## 138　References　Matter and clocks

The local wave experiment of §15 draws on ideas from relativistic elasticity [5]. References [6,7] concern physical clocks and [8] addresses stress fluctuations and geometry. This work specifies its own amplitudes and wiring.

**[5]** Brandon Carter, H. Quintana. Foundations of general relativistic high-pressure elasticity theory. *Proceedings of the Royal Society A* **331**, 57–83 (1972). [DOI](https://doi.org/10.1098/rspa.1972.0164)

**[6]** H. Salecker, E. P. Wigner. Quantum Limitations of the Measurement of Space-Time Distances. *Physical Review* **109**, 571–577 (1958). [DOI](https://doi.org/10.1103/physrev.109.571)

**[7]** Don N. Page, William K. Wootters. Evolution without evolution: Dynamics described by stationary observables. *Physical Review D* **27**, 2885–2892 (1983). [DOI](https://doi.org/10.1103/physrevd.27.2885)

**[8]** Bei Lok Hu, Enric Verdaguer. Stochastic Gravity: Theory and Applications. *Living Reviews in Relativity* **11**, 3 (2008). [DOI](https://doi.org/10.12942/lrr-2008-3)

---

## 139　References　Propagation and spacetime

References [9,10] treat bounds on quantum propagation and thermodynamic limits. Our network uses measured hard delays. References [11,12] discuss global static geometry and the choice of dynamics.

**[9]** Elliott H. Lieb, Derek W. Robinson. The finite group velocity of quantum spin systems. *Communications in Mathematical Physics* **28**, 251–257 (1972). [DOI](https://doi.org/10.1007/bf01645779)

**[10]** Bruno Nachtergaele, Anna Vershynina, Valentin Zagrebnov. Lieb-Robinson bounds and existence of the thermodynamic limit for a class of irreversible quantum dynamics. *Entropy and the Quantum II, Contemporary Mathematics* **552**, 161–175 (2011). [DOI](https://doi.org/10.1090/conm/552/10916)

**[11]** Miguel Sánchez. On the geometry of static spacetimes. *Nonlinear Analysis: Theory, Methods & Applications* **63**, e455–e463 (2005). [DOI](https://doi.org/10.1016/j.na.2004.09.009)

**[12]** Akihiro Ishibashi, Robert M Wald. Dynamics in non-globally-hyperbolic static spacetimes: II. General analysis of prescriptions for dynamics. *Classical and Quantum Gravity* **20**, 3815–3826 (2003). [DOI](https://doi.org/10.1088/0264-9381/20/16/318)

---

## 140　References　Gravity and totals

References [13,14] concern gravitational initial data and fields on curved spacetime. Counterexample 3 uses matter without a feedback law. References [15,16] discuss boundary and reference choices in gravitational energy. We use the stroke test (196).

**[13]** Yvonne Choquet-Bruhat, Robert Geroch. Global aspects of the Cauchy problem in general relativity. *Communications in Mathematical Physics* **14**, 329–335 (1969). [DOI](https://doi.org/10.1007/bf01645389)

**[14]** Stefan Hollands, Robert M. Wald. Quantum fields in curved spacetime. *Physics Reports* **574**, 1–35 (2015). [DOI](https://doi.org/10.1016/j.physrep.2015.02.001)

**[15]** J. David Brown, James W. York. Quasilocal energy and conserved charges derived from the gravitational action. *Physical Review D* **47**, 1407–1419 (1993). [DOI](https://doi.org/10.1103/physrevd.47.1407)

**[16]** László B. Szabados. Quasi-Local Energy-Momentum and Angular Momentum in General Relativity. *Living Reviews in Relativity* **12**, 4 (2009). [DOI](https://doi.org/10.12942/lrr-2009-4)
