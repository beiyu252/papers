# Does isolation preserve history?

**From short quantum tests to a gravitational reading**

Preprint · Supplement to Symmetry–Order Conservation, version 5.3 · 29 December 2026

A device can change the geometry it measures. That geometry in turn changes the device’s quantum state. If two preparations could initially be told apart, can they still be distinguished? Can this ability provide the same reference for energy measurements at different times?

**Main result.** Allow time-dependent joint readouts that compose in chronological order. Test two effects over a short step, the missing probability and the mean square change of each probe. If both divided by the step length tend uniformly to zero on every compact time segment, the entire observable algebra can be transported in both directions. A bisection proof works in infinite dimensions. It presupposes no inverse evolution, differentiable generator, time-translation symmetry or energy conservation.

$$
S_t+O_t=I(p,q)=S_s+O_s .
$$

Symmetry and order are separately optimized predictive gains. Their sum supplies a reference for a four-reading measurement of a gravitational total that depends on directional lengths and rates. With a specified spatial calibration the readings coincide in a rigid geometry. Energy units, gravitational coupling, the choice of calibration and finiteness of the integral have separate physical content.

**Limit.** A probability-preserving dephasing channel leaves the field equations and geometric reading on a round universe unchanged while reducing the sum for a mirror pair. Absence of an outer boundary alone gives no guarantee of the short-time conditions.

Sections G.1–G.64 of the [main paper](https://github.com/beiyu252/papers/blob/main/symmetry-order/paper.en.md) give the field equations, counterexamples and calibration. This supplement develops the multichannel extension and its independent Lean audit.

---

## 1　What do symmetry and order measure?

Use a unital complex $C^*$ algebra $A$ for the device, system and observable geometric registers together. Give preparations $p,q$ equal priors and labels plus and minus one. For a self-adjoint score $x$ put

$$
L(x)=\frac{p(x)-q(x)}2,\qquad C(x)=\frac{p(x^2)+q(x^2)}2 ,
\tag{1}
$$

$$
I(p,q)=\sup_x\big[L(x)-C(x)/2\big] .
\tag{2}
$$

This is half the optimal reduction in squared loss relative to predicting zero. It depends on the pair and the allowed scores. A single quantum state does not specify the experiment.

**Two independent optimizations.** Give a second channel measurable nonnegative cost $D$. Use one objective for the two scores,

$$
F(x,y)=L(x)-\tfrac12[C(x)+D C(y)] .
\tag{3}
$$

Symmetry is the supremum with a common score. Order is the supremum over its orthogonal complement in the cost form. The latter can be computed along $(Dz,-z)$. Rescale optimizing sequences using linearity and quadratic homogeneity to obtain

$$
\begin{aligned}
S&=\sup_z F(z,z)=I/(1+D),\\
O&=\sup_z F(Dz,-z)=DI/(1+D) .
\end{aligned}
\tag{4}
$$

At zero cost the second supremum vanishes. In general one may first quotient out the null space of the cost. The definitions measure agreement and contrast between the channels. Their interpretation as absolute degrees of symmetry and order of an arbitrary object would need additional evidence.

Completing the squares gives a decomposition at one event. Comparing sums across time requires transport of both the available scores and their costs. Sections 2–5 establish that step.

Lean　[Cost decomposition](https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Gains.lean#L64)　[Joint cost](https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Joint.lean#L65)

---

## 2　Two tests on every short step

Let $P_{uv}$ pull an observable at time $v$ back to $u$. On a real time interval take bounded complex-linear maps satisfying

$$
P_{uv}P_{vw}=P_{uw},\qquad u\le v\le w .
\tag{5}
$$

One process acts on all preparations. A subsystem with memory may violate composition. One must then include the memory in the joint state or test composition independently.

Write $Q=P_{uv}$ and $h=v-u$. Test the missing unit effect and the mean square change of a probe. A star denotes the adjoint.

$$
\begin{aligned}
V_Q(x)&=Q(x^*x)-Q(x)^*Q(x),\\
N_Q(x)&=Q(x^*x)-Q(x^*)x-x^*Q(x)+x^*Q(1)x .
\end{aligned}
\tag{6}
$$

**Short-time response hypothesis.** On each compact time segment, for any $\epsilon>0$ there is a $\delta>0$ such that every step within it of duration $0\le h\le\delta$ preserves adjoints and satisfies, for all $x\in A$,

$$
\begin{aligned}
Q(1)&\le1,\qquad V_Q(x)\ge0,\\
\|1-Q(1)\|&\le\epsilon h,\qquad
\|N_Q(x)\|\le\epsilon h\|x\|^2 .
\end{aligned}
\tag{7}
$$

The first line follows for quantum instruments without amplification. The second is a falsifiable physical assumption. The two bounds control leakage and internal random disturbance separately. One bound must cover the whole segment, every input and every probe of unit norm. These short-step tests specify no change in preparation information over a finite interval.

See the formal [single-step test](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1029) and [interval condition](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1077).

---

## 3　An independent instrument calibration

In a finite-branch instrument each short step has a set of amplitudes. The number of branches can vary with time and duration. Suppose

$$
Q(x)=\sum_j W_j^*xW_j,\qquad \sum_j W_j^*W_j\le1 .
\tag{8}
$$

**Lemma 1 (Branch test).** Choose any reference amplitudes $Z_j$ commuting with every probe. If the missing probability obeys (7) and

$$
4\sum_j\|W_j-Z_j\|^2\le\epsilon h ,
\tag{9}
$$

then the remaining conditions in (7) hold.

**Proof.** Set $y=Q(x)$. Expanding positive squares gives

$$
\begin{aligned}
V_Q(x)&=\sum_j(xW_j-W_jy)^*(xW_j-W_jy)\\
&\quad +y^*(1-Q(1))y,\\
N_Q(x)&=\sum_j[x,W_j]^*[x,W_j] .
\end{aligned}
\tag{10}
$$

The first expression proves positivity. In the second, replacing $W_j$ by $W_j-Z_j$ leaves the commutators unchanged. Each has norm at most $2\|x\|\|W_j-Z_j\|$. Sum the squared bounds.

For example, bounded couplings in a finite instrument can give departures from the reference at most linear in the step size. A uniform bound on the sum of the squared coefficients then gives (9). Unobserved ports can likewise be tested through a sum of squared leakage amplitudes.

Reference amplitudes provide a sufficient test. Their numerical bound may change with the branch representation. Equation (6) depends only on the observable map and survives this change.

Lean　[Expansion](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L974)　[Positivity](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L986)　[Commutators](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L449)　[Bound](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1046)

---

## 4　From short steps to a finite interval

**Theorem 1 (Finite-time consequence).** Under (5) and (7), for all $s\le t$ the map $P=P_{st}$ preserves adjoints and satisfies

$$
\|P\|\le1,\qquad P(1)=1,\qquad V_P(x)=0 .
\tag{11}
$$

**Proof.** Start with positivity on one step and the $C^*$ identity,

$$
\|Qx\|^2\le\|Q(x^*x)\|\le\|Q\|\|x\|^2 .
$$

Taking a supremum gives contractivity. At a given tolerance bisect until each segment meets the short-step tests. Composition propagates contractivity and adjoint preservation to the entire interval. For adjacent steps $Q,R$,

$$
QR(1)-1=Q(R(1)-1)+Q(1)-1 .
\tag{12}
$$

Thus the norm of the total deficit is at most $\epsilon(t-s)$. Since the tolerance is arbitrary, the deficit vanishes. This holds on every subinterval too.

Using the normalization just proved yields

$$
N_Q(x)=V_Q(x)+(Qx-x)^*(Qx-x) .
\tag{13}
$$

Both terms are positive and inherit the same short-step bound. The square defect has its own exact composition rule,

$$
V_{QR}(x)=Q(V_R(x))+V_Q(Rx) .
\tag{14}
$$

Contractivity lets us add the estimates. The norm of the total defect is at most $\epsilon(t-s)\|x\|^2$ and hence vanishes. No time derivative of the maps has entered the argument.

Lean　[Bisection](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1005)　[Contraction](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1127)　[Unit effect](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1155)　[Defect](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1193)

---

## 5　History separation and conservation

**Theorem 2 (Complete scores).** Each $P_{st}$ is a unital star automorphism. With all joint self-adjoint scores available, terminal expectations determine all earlier records of the same process on the interval. The sum in (4) is invariant across times and costs.

**Proof.** Take $\epsilon=1$ and refine further until $h\le1/4$ on every piece. Equation (13) gives

$$
\|Q-\mathrm{id}\|\le\sqrt h\le\tfrac12 .
\tag{15}
$$

Each piece has a Neumann series inverse, hence every finite composition is invertible. In $V_P(x)=0$ substitute $x+y$ and $x+\mathrm i y$. Complex polarization gives

$$
P(xy)=P(x)P(y) .
\tag{16}
$$

Thus every initial self-adjoint score can be realized at the endpoint together with its square. If two preparations agree on all final scores, pulling back shows agreement on all initial scores. Every earlier reading can be pulled back to the initial algebra, so the histories agree on all readings. The converse includes the endpoint itself.

For every pair the sets of scores correspond in both directions. Preservation of first and second moments keeps (2) unchanged. Applying (4) yields

$$
S_t+O_t=I(p,q)=S_s+O_s .
\tag{17}
$$

Separation concerns expectations from repeated experiments. Nonorthogonal pure states still admit no error-free single-shot discrimination. A process or accessible algebra that varies with an unknown preparation calls for a new check of the hypotheses.

Lean　[Inverse](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1174)　[Polarization](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1246)　[History](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1311)　[Conservation](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1291)

---

## 6　A pointwise test for smooth processes

When only local responses at individual events are available there is a second route. Let the maps in (5) preserve adjoints and be separately differentiable in operator norm on the time triangle, with one-sided derivatives at the edges. Suppose

$$
P_{ss}=\mathrm{id},\quad
\partial_tP_{st}=P_{st}D_t,\quad D_t(1)=0 .
\tag{18}
$$

The last condition is equivalent to probability preservation at all times. The bounded complex-linear generator $D_t$ may vary in time.

**Theorem 3 (Equivalence).** The following universal statements are equivalent. For every starting time and probe the norm of the short-step $N$ is bounded by a constant times the squared step length. Its right derivative vanishes at every start. All maps $P_{st}$ preserve products.

**Proof.** The first condition implies the second. Differentiate the second at the initial instant and polarize over the complex numbers to obtain

$$
D_s(xy)=D_s(x)y+xD_s(y) .
\tag{19}
$$

Near the diagonal the maps are invertible linear operators. Composition makes invertibility locally constant along a connected time segment. Differentiate composition to obtain the earlier-time derivative. Equation (19) now gives

$$
\partial_u P_{ut}=-D_uP_{ut},\qquad
\frac{d}{du}P_{su}\big((P_{ut}x)(P_{ut}y)\big)=0 .
\tag{20}
$$

Compare endpoints to obtain multiplicativity. Conversely (13) and norm differentiability give the quadratic bound. If (8) admits a finite right-differentiable family of amplitudes near each start, the initial commutator squares sum to zero. Each vanishes and so does its right derivative.

Lean　[Equivalence](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L515)　[Earlier time](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L178)　[Branches](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L549)　[Scores](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L568)

---

## 7　How the device enters both gains

A measuring device also gravitates. Write $X$ for a geometric reading, $T$ for apparatus stress and $\omega$ for the joint state. In fixed units take self-adjoint operators and a nonnegative residual $R$. Define the dimensionless second-channel cost by

$$
D_{\alpha\ell}=\omega((X+\alpha 1+\ell T)^2)+R .
\tag{21}
$$

Repeated experiments can measure it directly. Even for noncommuting operators, with $x=\omega(X), f=\omega(T)$ we have

$$
\begin{aligned}
D_{\alpha\ell}&=(x+\alpha+\ell f)^2+R+\operatorname{Var}X\\
&\quad+\ell^2\operatorname{Var}T
+\ell\big[\omega(XT+TX)-2xf\big] .
\end{aligned}
\tag{22}
$$

Stress fluctuations and quantum correlations affect both gains in (4). Actual backreaction can also alter geometry and the joint state. Dynamics must determine those changes separately.

**Theorem 4 (Four readings).** On copies of the same present preparation take $\alpha,\ell=\pm1$. Let the current sum be $I_t>0$ and the stored reference be $i$. Then

$$
\frac i8\left(\frac1{S_{++}}-\frac1{S_{-+}}+
\frac1{S_{+-}}-\frac1{S_{--}}\right)=\frac i{I_t}\,\omega(X) .
\tag{23}
$$

**Proof.** Invert (4). Difference in the offset and sum over the two gain signs. Only the geometric mean reading survives. Theorem 2 gives $i=I_t$, validating the stored reference. The cancellation removes explicit stress terms in the readout circuit. The physical influence on geometry remains.

Lean　[Reference](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L302)　[Local decoding](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L339)　[Volume readout](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L350)

---

## 8　Where gravitational calibration enters

Use a positive clock rate to convert log-length derivatives in six marked directions to proper strain rates. Recover the symmetric tensor $H$ from these readings. Let $C$ represent intrinsic sectional curvatures. For operators use the symmetric product

$$
A\circ B=(AB+BA)/2,\qquad B_g=C+\operatorname{cof}_{\circ} H .
\tag{24}
$$

Use this product throughout the cofactors. On the six icosahedral axes of Appendix F write $W_j$ for three times the directional quadratic form, unrelated to the branch amplitudes in Section 3. Write $Q_g=\operatorname{tr}B_g$. For $\kappa\ge0$ take

$$
L_\kappa=\kappa^2 1+\tfrac16\sum_j W_j^2+2\kappa\sqrt{Q_g^2} .
\tag{25}
$$

In the common history algebra, the volume amplitude $D_V$ and intrinsic curvature follow fixed prescriptions from the current ruler field. Specify the reading

$$
X=D_V^*\sqrt{L_\kappa}D_V-\kappa D_V^*D_V,\qquad
E_\kappa=\int\frac{\omega(X)}{8\pi G}\,d\mu .
\tag{26}
$$

Take the operator square root before the expectation. The amplitude includes the volume weight. Integration uses a reference measure. Positivity and operator monotonicity of the square root give a nonnegative integrand for $G>0$.

This independent local calibration makes no use of action endpoints, a canonical Hamiltonian or flux at infinity. The main paper motivates the choice by a volume balance. The gain experiment leaves $\kappa$, the gravitational constant and the ruler prescriptions unspecified. Interpreting the reading as a physical total energy requires correspondence with source equations or independent calorimetry.

Lean　[Spectral bound](https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Spectral.lean#L46)　[Positivity](https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Intrinsic/Weighting.lean#L73)　[Observable](https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/OperatorMass.lean#L27)

---

## 9　From conserved gains to a static total

**Theorem 5 (Conditional total).** Use the joint readouts of Theorem 2, a distinguishable pair and a single history state. Adopt Section 8’s calibration. With measurable local readings, volume coverage and a countably additive recording rule, both scans yield the total (26). If the length operators for every marked direction at every point are fixed on an open interval, then

$$
E_\kappa(t)=E_\kappa(u),\qquad E_\kappa(t)\in [0,+\infty] .
\tag{27}
$$

**Proof.** Theorem 2 transports a strictly positive reference sum. Carry the calibrated operator into the algebra of each observation. Theorem 4 recovers its expectation. Volume coverage gives the same pushforward measure, so a change in scan parameters leaves the integral unchanged. The stress settings can vary throughout.

Under rigidity the log-length derivatives vanish and $H=0$. The intrinsic curvature and volume amplitude use unchanged rulers. Both integrands coincide. Neither the clock nor the matter has to be stationary. If one integral is finite, (27) is real-valued conservation. Two infinite readings supply no finite energy law.

**Logical check.** The conserved gain sum licenses reuse of the old reference in the four-reading protocol. Independent calibration and rigidity give equality of the geometric totals. With direct access to the geometric operators this static conclusion also follows directly. Conservation of the gains supplies the reference needed for calibration. By itself it cannot select or fix an arbitrary energy functional.

For example, take a unit sphere with lapse $N=1+\tfrac12\sin t\cos\chi$. In the solution of G.31–G.34 all directional lengths are fixed, the pressure depends on position and time, and there is no global timelike Killing field. This tests precisely the spatial notion of rigidity used here.

Lean　[From short steps to both scans](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1326)　[Smooth case](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L391)

---

## 10　Directional lengths and their rates

On a flat three-torus of unit coordinate periods take positive proper periods $a_i>0$. Differentiate in proper time and use classical homogeneous diagonal rulers. Then

$$
\begin{aligned}
h_i&=\dot a_i/a_i,\qquad V=a_1a_2a_3,\\
b&=(h_2h_3,h_3h_1,h_1h_2),\quad Q=\sum_i b_i,\\
v_B&=\tfrac65\sum_i(b_i-Q/3)^2 .
\end{aligned}
\tag{28}
$$

The three cofactors retain products of rates. The fourth moments of the six axes make the mean square in (25) equal to $Q^2+v_B$. Equation (26) reduces to the anisotropic formula in G.15,

$$
E_\kappa=\frac V{8\pi G}
\left(\sqrt{(\kappa+|Q|)^2+v_B}-\kappa\right) .
\tag{29}
$$

**Two direct tests.** At equal volume and $h\ne0$ compare $(h,h,h)$ and $(2h,h,0)$. They have equal total expansion. The first gives $Q=3h^2$ with zero shear cost. The second gives $Q=2h^2$ and $v_B=16h^4/5$. Volume and its rate alone miss that difference. This is a comparison of geometric data. It makes no assertion that both sets solve the same matter equations.

Now vary $\kappa$. Whenever the shear cost is strictly positive, the quantity in parentheses decreases strictly with the calibration parameter. The reference gain can stay the same. A flat torus with all rates zero gives zero. Both a nonzero value and uniqueness of the calibration need separate justification.

Curved, inhomogeneous or operator-valued geometries require (24)–(26).

Lean　[Geometric total](https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Balance.lean#L87)　[Device and strain](https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Energy.lean#L61)

---

## 11　A joint process without time-translation symmetry

Use two qubits for the device and the geometric register. Let the self-adjoint involution $B$ flip the second bit of a basis vector conditional on the first. For times $u\le v$ put

$$
\theta(t)=\max(t,0),\quad q=\theta(v)-\theta(u),
\quad U_q=\cos q\,1+\mathrm i\sin q\,B .
\tag{30}
$$

Set $P_{uv}(x)=U_q^*xU_q$. Two possible amplitudes are $\cos p\,U_q,\sin p\,U_q$, with $p$ arbitrary on each interval. Use each amplitude’s identity component as its reference. The left side of (9) becomes

$$
4\sin^2 q\le4(v-u)^2 .
\tag{31}
$$

The unit effects sum to one. The trigonometric addition formulas give composition. Theorem 2 applies even though the clock has a corner at the origin.

**Reciprocal action.** Use Pauli subscripts one and two for device and geometry. The readout from $-\pi/2$ to zero is the identity. The equally long interval from zero to $\pi/2$ gives

$$
Z_2\longmapsto Z_1Z_2,\qquad X_1\longmapsto X_1X_2 .
\tag{32}
$$

The device influences the geometric reading. The register influences a complementary device reading. This directly rules out propagation by elapsed time alone. The two branches share one coherent action and test independence of branch representation. A finite register makes no claim to be a metric satisfying Einstein’s equations. Section 13 treats curvature and its gravitational source separately.

Before the switch the geometric bit retains its value. Afterward, if its initial value is known, its final value also reveals the device bit. Dropping the device or restricting scores removes the guarantee of separation.

Lean　[Short bound](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1420)　[Feedback](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1482)　[Clock test](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1496)　[Sum](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1506)

---

## 12　Counterexample with no probability loss

For a two-level system let $Z$ be the longitudinal Pauli matrix. Measure time in coherence decay units and put $d=e^{s-t}$. For $s\le t$ define

$$
P_{st}(x)=\tfrac{1+d}{2}x+\tfrac{1-d}{2} ZxZ .
\tag{33}
$$

The coefficients are nonnegative and sum to one. Their square roots multiply the identity and the reflection to give two amplitudes. Two successive steps multiply the attenuation factors. The unit effect suffers no loss.

**Proposition 6 (Linear disturbance).** For any probe and the transverse Pauli matrix $X$,

$$
\begin{aligned}
N_P(x)&=\tfrac{1-d}{2}[x,Z]^*[x,Z],\\
N_P(X)&=2(1-d)1,\qquad V_P(X)=(1-d^2)1 .
\end{aligned}
\tag{34}
$$

**Proof.** Only the reflection branch contributes in (10). Anticommutation gives the second line. Mean square disturbance divided by duration tends to two, violating (7). Every branch realization of the same map encounters this obstruction.

Over any finite interval the transverse coordinates are multiplied by a positive number and the longitudinal coordinate stays fixed. The linear map remains invertible. Error-free terminal expectations still separate inputs. But the inverse sends an equatorial pure state outside the Bloch ball. Retaining distinctions, retaining the optimal predictive gain and admitting a physical inverse are three distinct requirements.

This is an effective channel. Including the environment responsible for dephasing and allowing all joint scores changes the physical system being tested.

Lean　[Amplitudes](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L678)　[Obstruction](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L1529)　[Separation](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L819)

---

## 13　An apparatus sourcing a closed universe

Use homogeneous round spatial sections of radius $a>0$ and unit volume $V_*=2\pi^2$. Put $8\pi G=\hbar=1$. In the semiclassical model independently calibrate the spectrum $0<g(a)\le a$, including the common level offset. Use the apparatus as the source,

$$
K=V_*g(a)(3\,1+Z),\qquad T=K/(V_*a^3),
\qquad W=-K'/(3V_*a^2) .
\tag{35}
$$

The last identity calibrates pressure by virtual work at fixed state. The radius sets the precession frequency. In return the device state $r$ determines the density in the normal gravitational constraint. In proper time,

$$
\dot r=2V_*g(a)e_3\times r,\qquad
3a(1+\dot a^2)=g(a)(3+r_3) .
\tag{36}
$$

Mirror preparations reverse the transverse components and keep the longitudinal one. Put $\nu=|r|^2$, obtainable from a two-copy purity measurement. Optimization in (2) gives $2I=r_1^2+r_2^2$. Both quantities are conserved under precession. The gravitational constraint selects $r_3\ge0$. Substitution into (26) gives

$$
\begin{aligned}
E_\kappa(t)&=3V_*a_t(1+\dot a_t^2)\\
&=V_*g(a_t)\big(3+\sqrt{\nu_s-2I_s}\big)
=\langle K\rangle_t .
\end{aligned}
\tag{37}
$$

The ratio of totals is $g(a_t)/g(a_s)$. At fixed radius the total is $6\pi^2a$. Equation (37) identifies the geometric reading with the source expectation. Adding them would count twice. Sections G.53–G.58 check the pressure equation and the existence of solutions.

With a differentiable spectrum, hold the reference fixed and differentiate to obtain

$$
\dot E_\kappa=-3V_*a^2\dot a\,\langle W\rangle .
$$

This power law holds even at a turning point. Deriving the spatial field equations from the normal constraint requires nonzero speed. Static solutions need an independent pressure check.

Lean　[Ratio](https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/SpectrumLaw.lean#L47)　[Power](https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/SpectrumLaw.lean#L58)　[Spatial equations](https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/SpectrumField.lean#L46)

---

## 14　A controlled comparison on the same geometry

Take a local expanding solution from either smooth sector in G.56–G.58. The initial state is pure with $r_3=3/4$. Starting at $s$, add effective dephasing (33) during precession. Write $d=e^{s-t}$ and denote dephased quantities by tildes.

$$
\begin{aligned}
\tilde r&=(dr_1,dr_2,r_3),\\
\dot{\tilde r}&=2V_*g(a)e_3\times\tilde r-
(\tilde r_1,\tilde r_2,0) .
\end{aligned}
\tag{38}
$$

**Theorem 7 (Loss with unchanged sources).** The new state stays in the Bloch ball and satisfies the same gravitational field equations. The expectations and variances of density and pressure agree with the original ones. Density variance is strictly positive. The geometric total still equals the mean apparatus level. Yet at every $t>s$,

$$
\tilde I_t=\tfrac7{32}d^2<\tfrac7{32},\quad
\tilde\nu_t=\tfrac9{16}+\tfrac7{16}d^2,\quad
\tilde\nu_t-2\tilde I_t=\tfrac9{16} .
\tag{39}
$$

**Proof.** Substitute (38) into (35). The sources and their squares depend only on the longitudinal component, leaving both normal and spatial equations intact. For a mirror pair the optimum in (2) scales as the squared transverse component. Taking the squared vector length gives the remaining identities.

The comparison uses two self-consistent mean sources. The field equations and probability preservation alone cannot imply (17). We model dephasing at the effective level and leave the environment outside the readout.

Explicitly, in both sectors

$$
\operatorname{Var}T=\frac{7g(a)^2}{16a^6},\qquad
\langle W\rangle=-\frac{5g'(a)}{4a^2} .
$$

The source is active throughout. In particular the input is not confined to a single stress eigenstate.

Lean　[Motion](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L842)　[Field](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L850)　[Fluctuations](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L859)　[Existence and strict bias](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L941)

---

## 15　Two distinct reference errors

![Figure C1　Time is in dephasing units. The left panel gives the mirror sum and the squared polarization recovered at matching times. The middle and right panels show percentage errors on separate scales.](channel.svg)

**Four-reading error.** Using the old sum in (23) multiplies the true mean by $d^{-2}$. Canceling the stress terms in the circuit leaves this bias intact. A new local reference from the six joint measurements of G.36 removes the multiplier.

**Polarization error.** In (37), combining initial pure-state data with the new mirror sum gives the following energy ratio,

$$
\frac{3+\sqrt{1-7d^2/16}}{15/4}>1\qquad(t>s) .
\tag{40}
$$

Using both current values in (39) recovers the original polarization exactly. Using both initial values also works because the longitudinal component is unchanged.

For example, at $d=1/2$ the first protocol gives four times the true reading, whereas the mixed purity estimate is high by about 5.17%. The curves compare normalized decoding formulas. On a specific geometry only use the interval of existence of the solution.

Lean　[Decay rate](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L887)　[Recovery](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L918)　[Strict bias](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean#L926)

---

## 16　Does this cover every isolated system?

**Dynamics.** Equation (5) uses one specified process. Sections G.22–G.24 construct two gravitational histories with apparatus stress and no external driving. Even their complete pasts coincide until a given event. Later their curvatures differ. Every causal information measure assigning zero to identical pasts and a positive value to distinct records must satisfy

$$
F_s(R_1,R_2)=0<F_t(R_1,R_2) .
\tag{41}
$$

Adding shear, higher powers of rates or past stresses still supplies the same past. This example uses a response that fails local Lipschitz regularity. It gives no evidence of branching for well-posed equations.

**Access.** In G.56–G.63 a complete initial state has a unique continuation, but a local detector misses a conserved sector label. The entire visible past can agree. Ideal joint scores, restricted scores and a mirror pair yield three different sums. Theorem 2 quantifies over every score in one joint algebra.

**Domain of the total.** The noncompact examples of G.50–G.51 allow infinitely many equivalent regions. If each contributes the same positive amount, the total over any finite disjoint collection grows at least linearly with its size. Positivity, translation equivalence and additivity then preclude a finite whole-space total. The zero reading on a rigid flat torus also rules out universal strict positivity for this calibration.

The result supplies two testable local conditions and an independent calibration. Removing them would extend the proposed law beyond what the proof and the measurements support.

In units $8\pi G=1$, equation (685) gives two examples at equal density. A unit two-sphere times a real line has infinitely many strips of equal weight. The other example is a flat torus with negative cosmological constant. Both devices precess.

Lean　[Branching](https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Obstruction.lean#L29)　[Infinite total](https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Counterweight.lean#L51)　[Zero total](https://github.com/beiyu252/papers/blob/d39af03d54c07c7d1863c5fee811ed8c6d101dab/symmetry-order/verification/formal/SymmetryOrder/Reaction/Counterweight.lean#L68)

---

## 17　Reproduction and scope

**Proofs.** We use Lean 4.24.0 and the Mathlib revision locked by the main paper. The [source](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean) contains 117 named theorems. After individual axiom reports, a [replay program](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ChannelAudit.lean) reads the supplement and all imported local modules as data. Starting from upstream dependencies only, it checks 15,532 declarations in 758 modules, including 10,890 theorem constants. These totals include the main library. Adding the two counts would double count it.

The axiom closure consists of propositional extensionality, classical choice and quotient soundness. Counts include generated declarations. All named theorems are covered by 22 proof roots, 401 checked paths and 69 exclusions. Four controls catch an unexpected axiom, a missing report, a cut path and a spurious dependence of gain conservation on total mass.

**Independent computations.** The [checker](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/check_channel.py) also computes 235 exact scalar residuals in seven SymPy groups, including optimized scores, correlated readouts, the pressure equation and both reference errors. The [run log](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/CHANNEL.txt) lists the formal theorems, axiom reports and paths.

From the main paper directory, install Lean, the Mathlib cache and Python dependencies following the verification guide. Then run

~~~sh
cd verification/formal
lake build SymmetryOrder
cd ..
python check_channel.py --lean
~~~

**Interpretation.** The kernel checks implications in the stated models. It cannot establish that a real apparatus meets the short-time bounds or certify one universally unique calibration of gravitational energy.

[Main paper](https://github.com/beiyu252/papers/blob/main/symmetry-order/paper.en.md)　[Verification guide](https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/README.en.md)　[Offline experiment](https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/channel.html)
