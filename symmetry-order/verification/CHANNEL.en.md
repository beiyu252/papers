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

Sections G.1–G.64 of the [main paper](https://github.com/beiyu252/papers/blob/main/symmetry-order/paper.en.md) give the field equations, counterexamples and calibration. Sections 18–31 examine spatial limits. Sections 32–45 derive decay from local interaction bounds and compare two ways of operating the same chain.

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

## 17　Verifying the short-time tests

**Proofs.** We use Lean 4.24.0 and the Mathlib revision locked by the main paper. The [source](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/ClosedChannel.lean) for Sections 1–16 contains 117 named theorems. After individual axiom reports, a [replay program](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/ChannelAudit.lean) reads these proofs and all imported local modules as data. Starting from upstream dependencies only, it checks 15,532 declarations in 758 modules, including 10,890 theorem constants. These totals include the main library. Adding the two counts would double count it.

The axiom closure consists of propositional extensionality, classical choice and quotient soundness. Counts include generated declarations. All named theorems are covered by 22 proof roots, 401 checked paths and 69 exclusions. Four controls catch an unexpected axiom, a missing report, a cut path and a spurious dependence of gain conservation on total mass.

**Independent computations.** The [checker](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/check_channel.py) also computes 235 exact scalar residuals in seven SymPy groups, including optimized scores, correlated readouts, the pressure equation and both reference errors. The [run log](https://github.com/beiyu252/papers/blob/ce02419e74b31359722a2c06a7c21e49676b7414/symmetry-order/verification/CHANNEL.txt) lists the formal theorems, axiom reports and paths.

From the main paper directory, install Lean, the Mathlib cache and Python dependencies following the verification guide. Then run

~~~sh
cd verification/formal
lake build SymmetryOrder
cd ..
python check_channel.py --lean
~~~

**Interpretation.** The kernel checks implications in the stated models. It cannot establish that a real apparatus meets the short-time bounds or certify one universally unique calibration of gravitational energy.

[Main paper](https://github.com/beiyu252/papers/blob/main/symmetry-order/paper.en.md)　[Verification guide](https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/README.en.md)　[Offline experiment](https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/channel.html)

---

## 18　Removing the spatial cutoff

Section 5 proves reversibility for a given process. Suppose we can perform those tests only in successively larger regions. Does the conclusion survive in infinite space? Keep the joint algebra fixed and enlarge the operations we can perform. This lets us compare the same probe across cutoffs.

Let $A$ be a nonzero unital complex $C^*$-algebra. Write $P_n$ for the pullback from observation to preparation at cutoff $n$. Each cutoff may involve finitely many layers satisfying (5) and (7) separately. By Theorem 2 each $P_n$ is an isometric star automorphism. Neither depth nor short-step bounds need be uniform in the cutoff.

**Local limit.** Suppose that for each fixed $x$ in a norm-dense family of probes, $P_nx$ is norm Cauchy. For any $y\in A$,

$$
\|P_ny-P_my\|\le 2\|y-x\|+\|P_nx-P_mx\| .
\tag{42}
$$

Choose a nearby local probe first, then sufficiently large cutoffs. Completeness gives $Py=\lim_nP_ny$. Addition, complex scaling, adjoints, products and the unit pass to the limit. Also,

$$
\|Py-Px\|=\|y-x\| .
\tag{43}
$$

Thus $P$ is injective with closed range. Distinct terminal probes have distinct pullbacks. To identify a history we must also ask whether every initial score can be realized at the terminal face. That is a question of surjectivity.

For example, an initial state $p$ gives terminal expectation $p(Px)$. The approximation holds separately at each fixed $x$. It supplies no uniform estimate on the full family of scores that might optimize prediction.

Lean　[Dense extension](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L357)　[Limit](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L39)　[Isometry](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L53)　[Layer](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L436)

---

## 19　Testing surjectivity at finite cutoffs

For an initial probe $y$ measure the best readout error in operator norm,

$$
\Delta(y)=\inf_{x\in A}\|y-Px\| .
\tag{44}
$$

Positive error rules out exact realization by any terminal joint score.

**Definition.** Call $y$ covered if for every $\epsilon>0$ we can first choose a norm-compact control set $K$ such that at arbitrarily large cutoffs $n$ some $x\in K$ satisfies $\|y-P_nx\|<\epsilon$. Settings may adapt to the cutoff within the chosen set.

**Theorem 8 (Cutoff test).** We have $\Delta(y)\ge r$ exactly when for every compact $K$ and every $e<r$ there is $N$ such that

$$
n\ge N,\quad x\in K\quad\Longrightarrow\quad\|y-P_nx\|\ge e .
\tag{45}
$$

Take a finite net in the compact set. Equation (43) and the cutoff isometries promote pointwise convergence on the net to uniform convergence on the set. Thus any positive slack transfers the lower bound to finite cutoffs. Conversely, take singletons and let the slack tend to zero.

By closed range, coverage is equivalent to $y\in P(A)$. It is also equivalent to norm convergence of $P_n^{-1}y$, since

$$
\|P_n^{-1}y-x\|=\|y-P_nx\| .
\tag{46}
$$

Compactness matters. With only a norm bound we could always use $P_n^{-1}y$, whose norm is exactly $\|y\|$. Every sequence would pass that test.

Lean　[Compact sets](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L85)　[Bound](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L100)　[Coverage](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L116)　[Inverse](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L168)

---

## 20　How large a difference can go unseen?

Write $pP=qP$ for equality of expectations on every self-adjoint terminal score. We allow all algebraic states, beyond density matrices in a selected representation.

**Theorem 9 (Sharp error).** For self-adjoint $y$,

$$
\max_{pP=qP}\{p(y)-q(y)\}=2\Delta(y) .
\tag{47}
$$

**Upper bound.** The two states agree on the self-adjoint real part of $Px$. Taking this part of $y-Px$ cannot increase its norm, which bounds either absolute expectation. Take the infimum over $x$.

**Attainment.** Put $U=P(A_{\mathrm{sa}})$, $r=\Delta(y)$. For $b\in U$, if $-s1\le y-b\le s1$, the spectrum gives $s\ge r$. In two copies of the self-adjoint space form the cone of pairs satisfying

$$
u+tr1+(ty-b)\ge0,\qquad v+tr1-(ty-b)\ge0
\tag{48}
$$

for some real $t$ and $b\in U$. If $u=v=c1$ then $c\ge0$. Indeed, $c<0$ would force $t>0$ by addition. Division gives the impossible bound $r+c/t<r$.

Extend the diagonal value $c$ to a linear functional $f$ positive on this cone by positive extension. Both signs of the shifts in (48) are available. Thus $2f(0,\cdot)$ and $2f(\cdot,0)$ agree on $U$, are normalized, and differ on $y$ by exactly $2r$. No best probe is required.

The unit supplies the majorization needed for extension. Adding one sufficiently large scalar makes both entries positive. Evaluation on self-adjoint real parts now gives the expectations in (47).

Lean　[Spectrum](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L199)　[Attainment](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L249)　[Bound](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L286)　[Equality](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L314)

---

## 21　When conservation identifies a history

**Theorem 10.** Fix the common process and joint algebra of Section 18 and a norm-dense family of local probes. The following statements are equivalent.

1. Every local probe is covered.
2. The limiting pullback $P$ is onto.
3. Equality of all terminal expectations implies equality of all initial expectations for any two preparations.
4. For every pair, every apparatus state and all settings in (21) the terminal gains satisfy

$$
S_{\mathrm{end}}+O_{\mathrm{end}}=I(p,q) .
\tag{49}
$$

**Proof.** Theorem 8 and closed range equate the first two statements. Surjectivity transports scores and squares together in (2). Equation (4) gives the fourth.

If the third fails, take a pair agreeing at the terminal face but differing on some initial self-adjoint score. Choose its sign so $L(x)>0$. For sufficiently small $\lambda>0$,

$$
\lambda L(x)-\tfrac12\lambda^2 C(x)>0 .
\tag{50}
$$

The terminal optimum is zero, contradicting the fourth. Finally, by Theorem 9 the third forces zero error on every self-adjoint probe. Decomposition into real and imaginary parts gives surjectivity.

Under known common evolution each earlier reading pulls back to preparation. The third statement then identifies historical expectations. An unknown process or one prescribed pair alone does not justify this inference.

Lean　[Local test](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L133)　[Onto](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L323)　[Inference](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L337)　[Equivalence](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L346)

---

## 22　Causal radius at finite resolution

Let increasing finite-dimensional complex subspaces $L_j$ describe linear readings available within growing regions. Assume their union is norm dense. Can the required probes stay in a bounded region at fixed accuracy?

**Corollary 11.** For every $y\in L_j$ and $\epsilon>0$, suppose we can choose $k$ such that at arbitrarily large cutoffs $n$,

$$
\exists x\in L_k,\qquad \|y-P_nx\|<\epsilon .
\tag{51}
$$

Then historical expectations are identifiable and the gain sum is conserved. Conversely, conservation for all preparations implies this condition.

**Proof.** Isometry gives $\|x\|\le\|y\|+\epsilon$. Closed balls in finite dimension are compact, so apply Theorem 10. Conversely take an exact limiting probe by surjectivity. Approximate it in norm by one local probe. Pointwise convergence makes this work for all sufficiently large cutoffs.

**A radius from the hardware.** Suppose a local input at each layer can be read by enlarging the region by $R$ cells. For the layer pullback $Q$ this says

$$
y\in L_j\quad\Longrightarrow\quad
\exists x\in L_{j+R},\quad Qx=y .
\tag{52}
$$

With depth bounded by $m$, iteration gives $k=j+mR$. Check also that pullbacks of fixed local probes are Cauchy. Equation (52) assumes genuine readability at each layer. We next test isolation through the effect of distant operations on local readings.

Lean　[Compactness](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L393)　[Criterion](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L411)　[Radius](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L458)　[Layers](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L515)

---

## 23　Testing isolation by distant operations

Allow infinitely many degrees of freedom per region. Write $L_k$ for interior probes and $B_k$ for available exterior operations. Require a norm-dense union of interiors and

$$
x\in L_k,\ z\in B_k\quad\Longrightarrow\quad
[x,z]=0,\quad \|z\|\le1 .
\tag{53}
$$

Test the commutator of an initial reading $y$ with the pulled-back distant operation. For unitary $z$ its norm measures the operator change under conjugation. Say that the response obeys bound $c$ if

$$
\begin{aligned}
&\forall e>c,\;\exists k,N,\;\forall n\ge N,\;\forall z\in B_k,\\
&\qquad\qquad\|[y,P_nz]\|\le e .
\end{aligned}
\tag{54}
$$

The distant response vanishes if this holds for every local $y$ at $c=0$. Choose the region first. Outside it, the control may track the cutoff. Testing each fixed control separately is insufficient.

**Lemma 12.** For any $y$, (54) holds at $c=2\Delta(y)$. Given $e>2\Delta(y)$, density and (43) supply $x\in L_k$ with $\|y-Px\|<e/2$. At sufficiently large cutoffs,

$$
\|[y,P_nz]\|\le 2\|y-P_nx\|<e ,
\tag{55}
$$

since $P_nx$ and $P_nz$ commute. Coverage therefore suffices to make this response vanish. The converse requires sufficiently rich exterior operations.

If the identity is the only exterior operation, every process has zero response. An experiment must therefore report the available exterior controls along with any null result.

Lean　[Commutator](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L574)　[Quantifiers](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L606)　[Bound](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L609)

---

## 24　The converse by exterior averaging

**Exterior controls.** For every region $k$, operator $x$ and $\delta>0$, one can choose $m>0$ controls $z_i\in B_k$ with $z_i^*z_i=1$ and some $b\in L_k$ such that

$$
\left\|m^{-1}\sum_{i=1}^m z_i^*xz_i-b\right\|<\delta .
\tag{56}
$$

For example, in a finite tensor product average conjugation on an exterior qubit by $1,X,Z,XZ$ with equal weights. This gives the normalized partial trace tensored with the identity on that qubit. The test is independent of evolution. It needs separate verification under gravitational constraints.

**Local consistency.** For each region, beyond one cutoff all pullbacks agree throughout that region. They therefore equal the limit there.

**Theorem 13.** Under these hypotheses (54) implies $\Delta(y)\le c$. Thus vanishing distant response, identification of historical expectations and conservation for every pair are equivalent.

**Proof.** For $e>c$ take a region and cutoff from (54) large enough for consistency. Put $x=P_n^{-1}y$. Each term in (56) satisfies

$$
\|x-z_i^*xz_i\|\le\|[x,z_i]\|=\|[y,P_nz_i]\|\le e .
\tag{57}
$$

Average and use $Pb=P_nb$ to get $\Delta(y)\le\|x-b\|<e+\delta$. Send both margins to zero and apply Lemma 12 and Theorem 10.

Lean　[Averaging](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L633)　[Consistency](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L644)　[Bound](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L675)　[Equivalence](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L711)

---

## 25　Two readings in infinite space

**Theorem 14.** Start at one preparation and consider three protocols for storing the reference and performing the first and second surveys. At each cutoff each consists of finitely many layers satisfying (5) and (7). Require exterior averaging and local consistency. For every initial region $j$ also require $k,N$ such that

$$
n\ge N,\ y\in L_j,\ z\in B_k\quad\Longrightarrow\quad
[y,P_nz]=0 .
\tag{58}
$$

The three cutoffs, depths and radii may differ. Under the geometric, preparation and measurement conditions of Theorem 5 a single positive reference then gives

$$
\begin{aligned}
i&=I_t=I_u=I(p,q)>0,\\
\widehat E_t&=E_\kappa(t),\qquad \widehat E_u=E_\kappa(u) .
\end{aligned}
\tag{59}
$$

**Proof.** Theorem 2 gives two-way transport at each cutoff. Consistency supplies convergence for (42). Equation (58) makes the response in (54) vanish. Apply Theorem 13 to transport the reference and all scores separately. Recover both geometric means by (23), then integrate using volume coverage.

Fixed lengths in every direction give (27). For changing lengths one can use (29) or (37) under the corresponding geometry and source equations. We first take an algebraic limit and then integrate each reading. We never interchange a limit and a spatial integral. No integrable bound for an infinite space follows.

One may weaken (58) to the accuracy-dependent condition (54) at zero by applying Theorem 13 and Section 9 in turn. The linked two-survey proof starts directly from (58).

Lean　[Identification](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L767)　[Two surveys](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L782)　[Finite resolution](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L539)

---

## 26　A chain of nearest-neighbor swaps

In the one-particle space $\ell^2(\mathbb N)$ of a half-chain write $e_j$ for the site basis and $E_{ij}=|e_i\rangle\langle e_j|$ for matrix units. Take the norm closure $A$ of the star algebra generated by these units and the identity. It contains the matrix operations on every finite interval. All limits below are tested in this algebra.

**One step.** Set

$$
v_j=e_j-e_{j+1},\qquad B_j=1-|v_j\rangle\langle v_j| .
\tag{60}
$$

Since $\|v_j\|^2=2$, we have $B_j^*=B_j$ and $B_j^2=1$. This swaps two neighbors and fixes every other site. With $B=B_j$ in (30) the pulse from zero to $\pi/2$ acts by $X\mapsto B_jXB_j$. Every step passes the short tests.

**Cutoff.** Perform $n$ swaps. In pullback order,

$$
U_n=B_0B_1\cdots B_{n-1},\qquad P_nX=U_nXU_n^* .
\tag{61}
$$

Successive neighbor exchanges give

$$
U_ne_i=
\begin{cases}
e_{i+1},&i<n,\\
e_0,&i=n,\\
e_i,&i>n .
\end{cases}
\tag{62}
$$

Each cutoff is unitary. At observation the preparation vectors have been acted on by $U_n^*$. A swap travels one cell, but total depth grows with the cutoff. The depth bound in Section 22 fails.

After three swaps, for example, the amplitude at zero appears at site three and that at site one returns to zero. A score spanning those two sites can still detect their relative phase.

Lean　[Pulse](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L999)　[Composition](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L1010)　[Shift](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L1028)　[Last site](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L1288)

---

## 27　A phase retained at every cutoff

**Theorem 15.** The pullbacks in Section 26 converge in norm on every fixed probe. One pair of orthogonal pure states has maximal gain sum at every finite cutoff and zero sum in the limit.

**Proof.** A matrix unit has constant pullback once the cutoff passes both indices. Finite algebraic operations preserve stabilization. Density and (42) give

$$
PE_{ij}=E_{i+1,j+1},\quad P1=1,\quad
[PX,E_{00}]=0\quad(X\in A).
\tag{63}
$$

The last identity holds on generators and extends by closedness. Prepare opposite relative phases,

$$
u=(e_0+e_1)/\sqrt2,\qquad w=(e_1-e_0)/\sqrt2 .
\tag{64}
$$

These are eigenvectors of $B_0$ with eigenvalues plus and minus one. That score predicts the label without error. Equation (2) gives initial gain $1/2$. At each cutoff one can transport the score to the terminal face.

Yet $w=(1-2E_{00})u$, and all readings in (63) commute with this reflection. The two states agree on the range. Optimizing in (2) and using (4) gives, for every apparatus cost,

$$
I_n=S_n+O_n=\tfrac12,\qquad I_\infty=S_\infty+O_\infty=0 .
\tag{65}
$$

Subscripts denote cutoffs. Taking a limit on fixed scores and optimizing before taking a limit give different answers.

Lean　[Commutation](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L1140)　[Agreement](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L1202)　[Initial gain](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L1229)　[Example](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L1279)

---

## 28　Saturating the distant response bound

Take the phase flip $Z_j=1-2E_{jj}$ as control. Its norm is one. An operation at site $n$ becomes invisible to every fixed probe, yet at cutoff $n$ it returns exactly to the origin,

$$
\lim_n\|[X,Z_n]\|=0,\qquad P_nZ_n=Z_0 .
\tag{66}
$$

The first identity follows from the second and (63), or from eventual commutation with each local matrix. For any sequence $z_n$ of contractions satisfying the first identity,

$$
\limsup_n\|[y,P_nz_n]\|\le 2\Delta(y) .
\tag{67}
$$

Indeed subtract and add $P_nx$. Before the limit the norm is at most $2\|y-P_nx\|+\|[x,z_n]\|$. Take the upper limit at fixed $x$, then the infimum over probes.

On this chain set $y=B_0$. The commutator of two unitaries has norm at most two. Acting on $e_0$ gives $-2e_1$, so

$$
\|[B_0,P_nZ_n]\|=2,\qquad \Delta(B_0)=1 .
\tag{68}
$$

The zero probe gives the upper bound on the gap. The first equality and (67) give the lower bound. The factor two in (47) is also sharp.

Each pulse takes time $\pi/2$. Duration grows with cutoff. This cannot refute a finite-time theorem with a common propagation bound.

With distance measured in cells, (66) also tells us how to seek a falsifying test. Track the outermost phase flip and test its commutation with the fixed initial swap.

Lean　[General bound](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L829)　[Sequence](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L1315)　[Saturation](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L1341)　[Gap](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L1253)

---

## 29　Apparatus stress across the limit

Connect the phase experiment to the round calibration in Section 13. Compare source data only at preparation and observation. Take spectral curve $g(a)=a$, radius $a>0$ and $8\pi G=\hbar=1$. At each readout use

$$
Z=Z_0,\qquad T=(3\,1+Z)/a^2,\qquad W=-T/3 .
\tag{69}
$$

Both preparations give probability one half at sites zero and one. At the identity cutoff $P_0 Z=Z_0$. For $n>0$ we have $P_n Z=Z_1$ and $PZ=Z_1$. Thus at every cutoff and in the limit both states give $\langle Z\rangle=0$.

**Proposition 16.** Since $Z^2=1$, all these events have

$$
\begin{aligned}
\rho=\langle T\rangle&=3/a^2,\qquad \operatorname{Var}T=1/a^4,\\
\langle W\rangle&=-1/a^2,\qquad 2\pi^2 a^3\rho=6\pi^2a .
\end{aligned}
\tag{70}
$$

The means meet the density and pressure conditions of a rigid round space, with strictly positive fluctuations. Both sides of (65) have the same gravitational source readings. The old reference permits decoding on one side. On the other the denominator vanishes.

**Scope.** The chain indexes accessible sites. No embedding in a round space or stress history for clock and swap drives has been supplied. Equation (70) establishes endpoint moment compatibility only. Section 14 gives a comparison along a spacetime solution.

Lean　[Moments](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L866)　[Limit](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L1385)　[Cutoffs](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L1404)　[Calibration](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean#L1413)

---

## 30　Fixed region or moving detector?

![Figure C2　In A the green band covers five sites. The arc joins the two components. In B the axes give swaps and sites in reach. Numbers hold five sites fixed. Rings follow the record.](chain.svg)

For $n\ge1$ the terminal vectors are balanced superpositions at zero and $n$ with opposite relative signs. Allow any matrix score on the first $k$ sites and one scalar on the rest, without cross terms. With both endpoints inside, exchanging them distinguishes perfectly. Otherwise every allowed expectation agrees. Thus

$$
I_k(n)=\tfrac12\,\mathbf{1}_{n<k},\quad
\lim_k\lim_n I_k(n)=0,\quad \lim_n\lim_k I_k(n)=\tfrac12 .
\tag{71}
$$

In the [offline experiment](https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/chain.html) fix five sites, compare four and five swaps, then follow the record. With local $X=3\,1/a^2$ and $\alpha=R=0$, (21) gives

$$
D=\big[(3+3\ell)^2+\ell^2\big]/a^4 .
\tag{72}
$$

Varying the coupling redistributes the gains still accessible. It cannot recover the phase outside the region. The round total follows independently from (70).

[Matrix check](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/check_limit.py)　[Figure source](https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/chain_plot.py)　[Page tests](https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/check_chain.mjs)

---

## 31　Verifying the spatial limit

**Formal proofs.** The [spatial source](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/SpatialLimit.lean) adds 126 named theorems. Compile both parts and check every axiom report, then replay from upstream dependencies. This checks 15,874 declarations in 759 project modules, including 11,119 theorem constants. These totals include Section 17. The axiom closure is unchanged.

The [record](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/LIMIT.txt) checks 461 paths from 18 roots and 250 exclusions. Exterior averaging has no dependence on total mass. The survey uses local instruments, spatial transport and independent calibration. Six controls detect an extra axiom, a wrong module, a cut path and three forbidden dependencies.

**Independent calculations.** The [exact test](https://github.com/beiyu252/papers/blob/633cba011b7631e5aa482d113653302a99b6db27/symmetry-order/verification/check_limit.py) checks 55,317 scalar residuals in nine groups for one through nine swaps, including restricted scores in (71), exterior averaging and source moments. Lean separately proves the full algebra limit and (65). The page test makes 462,000 numerical comparisons across 42,000 cases.

After the setup in Section 17 run in the verification directory

~~~sh
python check_limit.py --lean
python chain_plot.py
node check_chain.mjs
python check_channel_editions.py --pdf
~~~

**Conclusion.** No external exchange, recoverability as regions grow and integrability over space are distinct requirements. Local response and propagation bounds can support the second. The integral still depends on geometry, sources and calibration.

[Main paper](https://github.com/beiyu252/papers/blob/main/symmetry-order/paper.en.md)　[Reproduction](https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/README.en.md)　[Chain experiment](https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/chain.html)

---

## 32　Can we derive a propagation bound?

Equation (58) requires an exactly zero response beyond some radius. A measured response might instead be small and nonzero at every distance. We derive a spatial estimate from local coupling and finite time. Each site in the joint algebra may have infinitely many degrees of freedom.

**Local pulses.** Number the interfaces between adjacent regions by nonnegative integers. At layer $i$ and interface $n$ a self-adjoint involution $B_{in}$ generates a pulse of angle $\theta_{in}$. An idle interface may use the identity and zero angle. Require

$$
\begin{aligned}
[B_{in},B_{im}]&=0\quad(m<n),\\
[B_{in},B_{lm}]&=0\quad(m+1<n).
\end{aligned}
\tag{73}
$$

Active operations in a layer can run together. Adjacent interfaces in different layers may fail to commute. A probe $x$ has radius $j$ if for all layers and $n\ge j$ it satisfies $[x,B_{in}]=0$. Assume the probes of some finite radius form a norm-dense set.

A schedule $w$ is a finite ordered list. Repetitions cost time again. For rate bound $J\ge0$ and layer durations $h_i\ge0$, every temporal refinement between the same events satisfies

$$
0\le\theta_{in}\le Jh_i,\qquad \sum_{i\in w} h_i\le T .
\tag{74}
$$

This specifies local angles. No speed of propagation, history law, gain sum or energy has been specified. Proper distance per cell requires separate rulers.

Lean　[Local conditions](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L521)　[Schedule](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L667)　[Time](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L541)　[Refinement](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L545)

---

## 33　What can one layer change?

Apply (30) to one step at one interface. Suppress the layer and site indices and write

$$
U=\cos\theta\,1+\mathrm{i}\sin\theta\,B,\qquad E(x)=U^*xU .
\tag{75}
$$

Each pulse satisfies (7). Theorem 2 yields an invertible isometric joint readout. This test applies to one control interval. Invertibility after removing the spatial cutoff remains to be proved.

**Lemma 17.** For any probe,

$$
\begin{aligned}
E(x)-x&=\mathrm{i}\sin\theta\,U^*(xB-Bx),\\
\|E(x)-x\|&\le 2\theta\|x\|\le b_i\|x\|,\qquad b_i=2Jh_i .
\end{aligned}
\tag{76}
$$

Use $U^*U=1$ and $|\sin\theta|\le\theta$. A probe commuting with $B$ stays fixed.

Write $A_{i,n}$ for the layer restricted to the first $n$ interfaces and $E_{i,n}$ for the next operation. Equation (73) gives

$$
A_{i,n+1}=A_{i,n}E_{i,n}=E_{i,n}A_{i,n}.
\tag{77}
$$

For $m<n$ we also have $E_{i,n}A_{l,m}=A_{l,m}E_{i,n}$. The largest index among the first $m$ interfaces is $m-1$, at least two below the new interface. Charging $b_i$ for the layer avoids adding strengths at all the independent interfaces in that layer.

Only the local involution and angle bound enter the displacement estimate. Many interfaces can act at once. A bound on the norm of an entire layer generator uniform in the spatial cutoff is unnecessary.

Lean　[Pulse](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L509)　[Strength](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L483)　[Edges](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L571)　[Total](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L598)

---

## 34　Error between neighboring cutoffs

Let $P_{w,n}$ be the pullback for list $w$ on the first $n$ interfaces. Prepending layer $i$ gives $P_{iw,n}=A_{i,n}P_{w,n}$. Fix a probe of radius $j$ and call it $x$. Define

$$
d_n(w)=\|P_{w,n+1}x-P_{w,n}x\| .
\tag{78}
$$

**Lemma 18.** For $n+1\ge j$,

$$
d_{n+1}(iw)\le d_{n+1}(w)+b_i d_n(w) .
\tag{79}
$$

**Proof.** Insert $A_{i,n+2}P_{w,n+1}x$. By isometry the first error equals the previous increment. By (77) the second is $\|E(y)-y\|$, where $E=E_{i,n+1}$ and $y=P_{w,n+1}x$.

Take $z=P_{w,n}x$. The new interface commutes with every layer of this shorter evolution and fixes $x$. Thus $Ez=z$. Apply (76) to the difference,

$$
\|E(y)-y\|=\|E(y-z)-(y-z)\|\le b_i\|y-z\| .
\tag{80}
$$

**Reverse order.** By isometry the inverse operation has the same displacement norm. Commutation survives inversion. The same recurrence applies after reversing the list. The short-time tests have already furnished the inverse for each finite list. No symmetry under time reversal has been imposed.

Compare the locality mechanism in the [Lieb–Robinson bound](https://doi.org/10.1007/BF01645779). Here the quantity propagated is the difference in readout when one interface is added. The recurrence controls both readout and recovery because it works in either order.

Lean　[Interior](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L119)　[Recurrence](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L139)　[Inversion](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L54)　[Reversal](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L98)

---

## 35　Spatial decay from interaction strength

Set $B(w)=\sum_{i\in w}b_i$. Equation (74) gives $B(w)\le 2JT$. Here $B(w)$ is dimensionless accumulated interaction strength.

**Theorem 19 (Two-sided decay).** Take $0<r<1$ and a nonnegative integer $k$. For a probe of radius $j$ denoted by $x$, both forward and inverse increments obey

$$
d_{k+j}(w)\le 2\|x\|\exp(B(w)/r)\,r^k .
\tag{81}
$$

**Proof.** Induct on depth. The empty list has zero error. At the innermost radius the crude bound is $2\|x\|$. Suppose (81) holds at all distances for the old list. By (79) the factor needed one cell farther out is controlled by

$$
r^{k+1}+b_i r^k
=r^{k+1}(1+b_i/r)\le r^{k+1}\exp(b_i/r) .
\tag{82}
$$

Strengths add in the exponent. Reversal preserves their sum. This completes the induction. Summing (81) from the current radius to any larger cutoff gives a uniform remainder bound

$$
\mathcal E_k(r)=\frac{2\|x\|\exp(2JT/r)\,r^k}{1-r} .
\tag{83}
$$

It holds simultaneously for all finite lists under a time bound, with no common depth bound. It controls the error of a specified local probe. It gives no estimate on spatial stress density and cannot prove integrability of gravitational energy.

Lean　[Exponent](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L160)　[Induction](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L174)　[Both ways](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L196)　[Sum](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L737)

---

## 36　Connecting two limits

Take schedules $w_l$ with increasing temporal resolution. At each fixed finite cutoff $n$, require that for every $\epsilon>0$ some $N$ works for all $a,b\ge N$ and probes,

$$
\|P_{w_a,n}x-P_{w_b,n}x\|\le\epsilon\|x\| .
\tag{84}
$$

This tests time discretization in operator norm on a finite region. The threshold may depend on that region. In Section 41 only finitely many pulses remain active at any fixed cutoff. The left side eventually vanishes.

**Theorem 20.** Under (73), (74), local density and (84), time refinement gives a limit $P_n$ at each cutoff. Removing the spatial cutoff gives a star automorphism $P$. The two limits commute. Any pair of diverging index sequences gives the same result, also for the inverses.

**Proof.** For finite pullbacks $F,G$,

$$
\|F^{-1}x-G^{-1}x\|=\|(G-F)G^{-1}x\| .
\tag{85}
$$

Thus (84) also holds in reverse. Equation (46) and completeness make each time limit bijective. Bound (81) passes to this limit. Summability makes both spatial sequences Cauchy on local probes. Extend to the full algebra by (42), then apply (46) again for surjectivity.

The time convergence test leads to spatial convergence because (83) is uniform in the refinement. We prove interchange next.

Lean　[Inverse](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L217)　[Passage](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L291)　[Onto](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L324)　[Both tails](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L342)

---

## 37　Joint refinement and prediction error

For a probe of radius $j$ denoted by $x$, choose $m=k+j$ so that (83) is below one third of the desired tolerance. For every $n\ge m$,

$$
\begin{aligned}
\|P_{w_l,n}x-Px\|&\le 2\mathcal E_k(r)\\
&\quad+\|P_{w_l,m}x-P_m x\| .
\end{aligned}
\tag{86}
$$

The last term tends to zero at fixed radius. Extend by density. If space is taken first, each finite schedule eventually stabilizes on local inputs. Starting from zero increments, (79) propagates at most one cell per layer. Thus each spatial limit exists. Send the cutoff in (86) to infinity for the same answer. Equation (85) also works with a fixed limiting inverse probe.

**Corollary 21 (Finite probes).** Write the gain of a single score as $f(x)=L(x)-C(x)/2$. For self-adjoint $x$ implement $v=P_{k+j}^{-1}x$ at the terminal face. Then

$$
\begin{aligned}
\|Pv-x\|&\le\mathcal E_k(r),\\
|f(Pv)-f(x)|&\le(1+\|x\|)\mathcal E_k(r).
\end{aligned}
\tag{87}
$$

The first line follows by the inverse tail and isometry. The scores have equal norms. Expand the square difference into two products. Its norm is at most $2\|x\|$ times the score difference. Bound each absolute expectation by the norm and use (1). No global optimizer is needed.

For $\|x\|=1$ an absolute gain tolerance of $0.01$ requires accounting for the second factor in (87). A norm error below $0.005$ certified by (83) suffices.

Lean　[Joint limit](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L785)　[Interchange](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L867)　[Gain](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L997)　[Error](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L1011)

---

## 38　Gravity with nonzero distant response

**Theorem 22.** For reference storage and for each of two surveys use separate protocols satisfying Theorem 20. Resolutions, rates and durations may differ. Use the same distinguishable preparations, all self-adjoint scores, one history state and the calibration and measurement conditions of Section 9. Historical expectations are then identified and

$$
\begin{aligned}
S_s+O_s&=S_t+O_t=S_u+O_u>0,\\
\widehat E_t&=E_\kappa(t),\qquad \widehat E_u=E_\kappa(u) .
\end{aligned}
\tag{88}
$$

**Proof.** Theorem 20 gives surjectivity for each protocol. All scores with their squares are realizable. Theorem 10 gives the first line. Known earlier readings pull back to preparation, so terminal expectations determine them. Normalize (23) by the first line and integrate by volume coverage. This uses no exterior averaging, strict causal radius or time-translation symmetry.

When all directional length operators are constant on the open interval, volume and intrinsic curvature stay fixed and rates vanish. The readings coincide. In changing geometry use (29) for a flat three-torus or (37) for the sourced round model under (35) and (36).

**Scope.** A dimensionless constant cannot select the unit of energy. The calibration supplies units and geometric dependence. Bound (83) controls local recovery errors. It places no bound on the number of disjoint positive contributions. Section 16 still applies.

Lean　[Preparations](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L650)　[Earlier readings](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L367)　[Full proof](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L686)

---

## 39　The cost of a complete exchange

**Proposition 23.** Suppose the origin phase $Z_0$ of (66) has radius $j$. At neighboring cutoffs $n=k+j$ and $n+1$, suppose the protocol pulls back the terminal phases $Z_n$ and $Z_{n+1}$ exactly to $Z_0$. A common bound $B$ on accumulated strength must satisfy

$$
B\ge k/\mathrm{e} .
\tag{89}
$$

**Proof.** The two reflections have unit norm. They act oppositely at site $n$, so their distance is two. Apply (81) in reverse with $r=\exp(-1)$ to obtain

$$
2\le 2\exp(\mathrm{e} B-k) .
\tag{90}
$$

This proves the claim. With $B=2JT$ from (74), the time required at fixed rate grows at least linearly in distance. No optimal constant is claimed.

**Allowing error.** Even without a prescribed radius for the origin phase, every protocol of Theorem 20 has, for each $\epsilon<1$, arbitrarily large $n$ with

$$
\|P_nZ_n-Z_0\|>\epsilon .
\tag{91}
$$

Otherwise isometry eventually bounds the distance between $P_n^{-1}Z_0$ and $Z_n$ by $\epsilon$. The inverse probes are Cauchy while two distinct site reflections always have distance two. This contradicts the triangle inequality.

The failure in Section 27 cannot be reproduced at fixed duration and rate under these pulse hypotheses. This argument supplies no bound for gravity outside them.

Lean　[Phase distance](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L1069)　[Strength](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L1089)　[Robust bound](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L1104)

---

## 40　Two optima in a finite region

Return to Section 30. For any number of swaps $n>0$ allow self-adjoint terminal scores that act as the same real scalar at every site numbered at least $k$, without mixing the two regions. Call the set $M_k$. It is closed under real scaling.

**Theorem 24.** For every $D\ge0$ both optima are attained and

$$
\begin{aligned}
\max_{z\in M_k}F(z,z)&=I_k(n)/(1+D),\\
\max_{z\in M_k}F(Dz,-z)&=D I_k(n)/(1+D) .
\end{aligned}
\tag{92}
$$

**Proof.** If $n\ge k$, all scores commute with $Z_n$. Their pullbacks commute with $Z_0$. The states agree, so zero is optimal. If $n<k$, use $P_n^{-1}B_0$. It acts as identity outside and distinguishes both labels perfectly inside. Nonnegative square loss precludes improvement. This proves the first equality of (71) at every cutoff.

Writing $f$ for the gain of one score, expand (3) to get

$$
f((1+D)z)=(1+D)F(z,z),\quad F(Dz,-z)=D F(z,z) .
\tag{93}
$$

Divide the optimizer by $1+D$ for (92). At $D=0$ the second term vanishes identically. A fixed region eventually loses all gain. Taking $k=n+1$ retains it throughout. This explains the two orders of limits by explicit scores.

Thus even exact optimum values at a given cutoff require specifying how the measured region changes with the experiment. An observer using a fixed window and one following the record can reach different conclusions from the same evolution.

Lean　[Regional optimum](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L1187)　[Both gains](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L1206)　[Limits](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L1225)

---

## 41　Two pulse schedules for one device

Keep the half-chain, swap generators (60), preparations, source observables and readout algebra. The first schedule uses full exchanges. In the second only one interface is active at a time, in increasing order, with

$$
\theta_i=h_i=2^{-(i+1)},\qquad J=1,\quad
\sum_{i=0}^{m-1}h_i=1-2^{-m} .
\tag{94}
$$

**Theorem 25.** The second schedule satisfies Theorem 20 and identifies histories after infinitely many layers. For the pair (64) at any cost,

$$
I_{\mathrm{full}}=0,\qquad I_{\mathrm{partial}}=\tfrac12,\qquad
\rho=3/a^2,\quad \operatorname{Var}T=1/a^4
\tag{95}
$$

where the last two readings coincide for both limits. Mean pressure agrees with (70).

**Proof.** Nonadjacent swaps commute. Finite matrices and scalars commute with sufficiently distant interfaces and generate a dense subalgebra. At fixed cutoff all later layers are inactive. This gives (84). Theorem 20 and (65) give the two different gains.

The first pulse changes only the global phase of each preparation. Every subsequent generator commutes with the origin reflection. Its expectation remains zero throughout partial pulses and at the limit. Apply (69) for equal moments. Those three source readings alone cannot distinguish the two kinds of history transport.

This remains the calibration comparison of Section 29. The schedules supply no full stress history of controller and clock.

Lean　[Time](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L1355)　[Refinement](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L1303)　[Identification](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L1386)　[Gains and source](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L1510)

---

## 42　A weak response at every distance

**Theorem 26.** For the limiting pullback $P$ of (94), the origin projection and distant reflections satisfy

$$
R_k=\|[E_{00},PZ_k]\|>0\quad(k\ge1),\qquad
\lim_{k\to\infty}R_k=0 .
\tag{96}
$$

**Proof.** Write the amplitude $a_{mj}=\langle e_m,V_m e_j\rangle$ with $V_m=U_{m-1}\cdots U_0$ and pulses (75). Put $c_m=\cos\theta_m$, $s_m=\mathrm{i}\sin\theta_m$. From site zero or one the next unreached site has zero amplitude, hence

$$
a_{10}=s_0,\qquad a_{11}=c_0,\qquad
a_{m+1,j}=s_m a_{mj}\quad(m\ge1,\ j=0,1).
\tag{97}
$$

Pulse $k$ leaves a fraction of the amplitude at site $k$ with factor $c_k$. Later pulses leave this projection unchanged. Thus

$$
\langle e_0,(PE_{kk})e_1\rangle
=\overline{c_k a_{k0}}\,c_k a_{k1}\ne0 .
\tag{98}
$$

Commutation with the origin projection would make this entry zero. Since $Z_k=1-2E_{kk}$, the response is positive. By isometry it also equals $\|[P^{-1}E_{00},Z_k]\|$. The inverse probe is fixed, so (66) gives decay.

A strict causal radius is therefore unnecessary for conservation. Distance here counts cells on a chain. Interpreting it as spacelike distance in a general spacetime would require additional geometry.

The witness needs only the entry involving sites zero, one and $k$. Decay in (96) concerns the norm of the entire commutator. Decay of one entry alone would not establish it.

Lean　[Amplitude](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L1603)　[Nonzero](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L1680)　[Decay](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L1719)　[Conservation](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L1728)

---

## 43　Choosing a finite measurement range

![Figure C3　Both vertical scales are base-ten logarithms. Solid and open markers in A show bounds (83). The dashed level is one percent. B shows the nonzero absolute matrix entry in (99).](propagation.svg)

**Error guarantee.** Take $\|x\|=J=T=1$. To keep the norm error in the recovered score below $0.01$, choose $r=1/2$ in (83). Fifteen extra cells suffice. With $r=1/4$, ten suffice. These are sufficient radii certified by the respective bounds. Varying the estimate leaves the device unchanged.

**Distant response.** Use the pulses (94). The commutator entry between sites zero and one bounds the norm from below. Equations (97) and (98) give

$$
R_k\ge L_k=\sin(1)\cos^2\theta_k
\prod_{m=1}^{k-1}\sin^2\theta_m\quad(k\ge1).
\tag{99}
$$

For example $L_1\approx0.790$ while $L_{12}\approx3.58\times10^{-47}$. Failure to resolve such a weak signal does not imply exact commutation.

The plotted lower bound rules out strict localization. Estimating the full response would also require control of the other entries.

[Interactive test](https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/propagation.html)　[Plot source](https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/propagation_plot.py)　[Independent checks](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/check_propagation.py)

---

## 44　Checking the proof from pulses to readings

**Formal proof.** The [propagation file](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean) has 134 named theorems. The three supplement files have 377 together. Compile and check axioms in import order. Starting with upstream dependencies only, replay the main library and all three files. The 760 project modules contain 16,340 declarations including 11,432 theorem constants. These totals include Sections 17 and 31. Only propositional extensionality, classical choice and quotient soundness occur in the axiom closure.

The [log](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/PROPAGATION.txt) checks both earlier dependency graphs again. The new audit traces 639 paths from 21 roots and checks 484 exclusions in 23 groups. For example, the derivation of decay from local strength must not invoke gravitational totals or history recovery. Eleven controls detect an extra axiom, a wrong module, three broken paths and six forbidden dependencies.

**Independent calculations.** The [checker](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/check_propagation.py) tests 14,650 exact residuals in 20 groups and makes 191 numerical comparisons at 95 decimal digits. The [web tests](https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/check_propagation.mjs) cover 133,149 parameter settings and 16 distant matrix entries with 532,628 numerical comparisons. These catch formula and implementation errors. The proofs establish the limits.

After the setup in Section 17, run in the verification directory

~~~sh
python check_propagation.py --lean
python propagation_plot.py
node check_propagation.mjs
python check_channel_editions.py --pdf
~~~

[Instructions](https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/README.en.md)　[Experiment](https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/propagation.html)　[Proof for two surveys](https://github.com/beiyu252/papers/blob/ddb775af4ba52820207dcb75e8c99577a61ae952/symmetry-order/verification/Propagation.lean#L686)

---

## 45　Experiments that separate the claims

**Change the observation range.** Choose two preparations distinguishable by the full scores. Keep the source mean and variance fixed and run the two schedules of Section 41. The gains sum to $1/2$ at every finite cutoff. In the limit complete swaps give zero. Successively halved angles retain $1/2$. Report the range, duration and accessible scores together. Source moments alone cannot decide history recovery.

**Test the stored reference.** Optimize both gains independently at each event. Decode the same four current readings with the old and current references. If the two estimates of the geometry differ, (23) quantifies a normalization failure. When the measured mean vanishes the comparison is blind. Use a probe of known unit mean. Attributing a discrepancy to information transfer requires control of both readouts and preparations.

**Test the energy calibration.** The same sum admits different $\kappa$. For $v_B>0$, (29) gives distinct predictions to compare with independent calorimetry. On a round space (37) relates geometry to the device levels. A static solution gives $6\pi^2a$. During evolution the ratio is $g(a_t)/g(a_s)$. Counting the source again would double count.

Conservation supplies a common reference across events. Absence of external exchange alone leaves room for branching, hidden records and transport to infinity. With the stated calibration a rigid geometry fixes the reading. A flat torus gives zero and an infinite cylinder gives a divergent integral. A unique, finite, strictly positive energy for every isolated system does not follow from this reference.

[Main paper](https://github.com/beiyu252/papers/blob/main/symmetry-order/paper.en.md)　[Dephasing](https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/channel.html)　[Swaps](https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/chain.html)　[Propagation](https://github.com/beiyu252/papers/blob/main/symmetry-order/verification/propagation.html)
