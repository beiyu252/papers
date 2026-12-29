# Reviewing symmetry–order conservation against the original questions

29 December 2026 · [Earlier edition reviewed](https://github.com/beiyu252/papers/blob/b408e9bb9b26456a26d52e7b8004526383d62084/symmetry-order/paper.md) · [中文版](REVIEW.md) · [Exact checks](verification/review_checks.py) · [Run log](verification/REVIEW.txt)

## Version 5.5 review

[177 numbered claims in the two new appendices](verification/APPENDICES-IJ.md) · [Network and limits](verification/NETWORK.en.md) · [Calibration and work](verification/CALIBRATION.en.md)

### Can symmetry and order be measured in a common unit?

**Yes, for a specified preparation and set of operations.** Compare two equally likely preparations by squared prediction loss. First restrict the scores to a mirror-invariant subspace, then allow arbitrary corrections. The first improvement measures symmetry and the additional improvement measures order. Both use the reduction in mean squared loss as their unit. Let $S_0$ be the best restricted gain without a price and $I$ the full optimum. Measure the price using the apparatus connected at that event,

$$
T=[d]+[c+Bk]+u(u+2)[k],\quad
m=\langle(X+\ell T+a\mathbf1)^2\rangle+\nu,\qquad [r]=r^*r.
$$

The wiring retains interference between the device $d$, controller $c$ and clock $k$. The field $X$ and the residual $\nu$ can encode the geometric response to directional strain rates and shear. The two optimizations give

$$
S=S_0/(1+m),\qquad O=I-S_0+mS_0/(1+m).
$$

The [decomposition](verification/JointMirror.lean#L81) gives a sum for one experiment. If initially distinct preparations become indistinguishable, their optimum can change. Preservation of distinguishability therefore needs a separate dynamical proof. The experiment specifies its mirror operation. A new scoring space or reference calls for a new check.

### Does closing the external port bound local action and recover history?

**Closing the port alone is insufficient.** In counterexample I.1 the instantaneous pointer distributions always differ slightly. The normal source equals one while the frequency grows without bound. An infinite sequence of pulses in finite time has no limit. The [pointer test](verification/PointerMeter.lean#L176) gives $D+(u+1-A)|f|\le M$. The independent [wave test](verification/ElasticClock.lean#L179) gives $D/2+(1+u)|f|\le M$. The first needs sustained resolution. The second depends on opposite strains and a causal response to transverse waves.

[Causal coverage](verification/ClockNetwork.lean#L160) reduces each finite experiment to finitely many contacts. Local control then allows [interchange of spatial and temporal limits](verification/ClockNetwork.lean#L792). When the geometry moves, the current law also requires a test. A smooth cylinder can [lose part of its past](verification/SmoothLoss.lean#L165). Harmonic feedback on one rod suffices to [identify the whole path](verification/HarmonicServo.lean#L136). Together these mechanisms give [transport of the joint experiment](verification/HybridHistory.lean#L149). Distinguishability here refers to all permitted observations. It cannot ensure perfect single-shot discrimination of nonorthogonal states.

In counterexample I.2 every fixed site eventually becomes quiet while a moving detector can still see a flash. Averages of every bounded nonnegative test sequence tending pointwise to zero vanish precisely for [uniformly tight receivers](verification/DetectorTest.lean#L86). Preserving this property for all transfers under a fixed time budget characterizes [causal coverage](verification/CausalScan.lean#L72). Neither statement prescribes spatial decay of energy density.

### What enters the argument from the conserved sum to energy?

For a single material label the derivation has four steps.

1. Three reference clocks and two phases under comparison follow the same feedback. The [transport of the reference directions](verification/ReferenceMotion.lean#L78) gives the conserved contrast $d_t$. A [quantum preparation](verification/WeightedMarker.lean#L82) with a common component and orthogonal labels gives $I_t=d_t/2-d_t^2/8$. [Equality across time](verification/ClockCode.lean#L96) is proved before introducing a work reading.
2. The two lines lie at $b_t+29g_t$ and $b_t+53g_t$. [Marker inversion](verification/ClockEnergy.lean#L60) converts an earlier reading to the present material source. The instantaneous normal equation tests the connection between that source and gravity.
3. Apply the [doubling test](verification/DoublingTest.lean#L48) to the force meter. It eliminates nonzero offsets within the classified family. Given material volume $V_t$, sectional curvature $\mathcal C_t$ and directional strain rate $H_t$, write

$$
J_t=\mathcal C_t+\operatorname{cof}H_t,\qquad
v_t=\tfrac65\|\operatorname{dev}J_t\|_F^2.
$$

4. The [reading equivalence](verification/ClockEnergy.lean#L77) and [six-direction reconstruction](verification/ClockRulers.lean#L82) yield

$$
E_t^2=\big[b_t+(53-24\sqrt{1-2I_s})g_t\big]^2+V_t^2v_t.
$$

Material functions depend on current rod lengths. If all directional rates vanish, the lengths stay fixed on a connected time interval. Using the same earlier experiment at both events gives equal right sides. Take the nonnegative root and integrate with a fixed material measure to obtain [conditional conservation of the total](verification/BulkLaw.lean#L87). The [geometric control](verification/ClockBulk.lean#L115) shows that the same standard and complete geometric data suffice independently for the static equality. The information sum lets us replace a current geometric trace by an earlier experiment. Its logical necessity has not been established.

### How far does the result extend?

On a closed sphere, in units $8\pi G=1$, the reading is $6\pi^2r$. The [vacuum three-torus](verification/ClosedStandards.lean#L85) gives zero. A [cylinder with a finite clock count](verification/FiniteClock.lean#L94) gives infinite total work. Finiteness requires [two independent integrability checks](verification/ClockBulk.lean#L67). Reordering samples of a fixed measure and changing the simultaneity surface also have different effects. A [family of graph slices](verification/LeafTotals.lean#L34) preserves the local matrix while changing its integral.

The dynamical scale relation leaves instantaneous power sensitive to material response. In [matched biaxial solutions](verification/TensorReading.lean#L45) every current direction, curvature, information sum and total agree, yet $D(E^2)=32(9\lambda-7)/405$ can have either sign. Round solutions with a known material index obey the [corresponding power law](verification/ExpansionWork.lean#L49) $\dot E=kHE$. Any added spectral marker used as an actual supply needs a new stress and field check. The derivation does not cover arbitrary quantum and gravitational systems or establish a universal, unique, finite and nonzero absolute energy.

## Version 5.4 review

**How far can the original proposal be proved?** The apparatus, controller and clock can enter one measurable symmetry–order experiment. With specified instrument responses, geometric isolation implies a local interaction bound and reversible readout in finite time. Extending those results to arbitrary isolated gravitating systems encounters a closed-universe counterexample. Even the entire future may fail to identify the past.

[Appendix H, pp. 407–422](paper.en.pdf) · [Clocks, gravity and symmetry–order conservation](verification/CONTROL.en.md) · [64 entries by equation and claim](verification/APPENDIX-H.md) · [Run log](verification/CONTROL.txt) · [Interactive experiments](verification/control.html)

### How the controller and clock enter both gains

Compare two equiprobable preparations with repeated access to the joint system. Optimize twice, once on the invariant directions of a reflection and once on the directions it reverses. Use apparatus, controller and clock amplitudes $d,c,k$, working reflection $B$ and measurable standby coefficient $u$ to construct four source arms. Write $[a]=a^*a$. Each arm can enter the quadratic cost separately. Together they face two different tests.

* **Working connection.** The sum of the four expectations must match the normal source required by geometry. It includes interference and standby contributions.
* **Wiring trials.** Replacing the reflection with the two signs of the identity gives two source readings. Half their difference must predict the actual relative rotation rate. Conjugation on scores eliminates the common phase.

$$
M=\omega([d]+[c+Bk]+u(u+2)[k]),\qquad
S=\frac{I}{1+D},\qquad O=\frac{DI}{1+D}.
$$

The cost $D$ is sensitive to cofactors of directional strain rates, spatial curvature, arm fluctuations and symmetrized covariances. Changing the cost reallocates the two components. Their sum $I$ is half the optimal reduction in squared risk in a binary prediction experiment. It depends on the preparation pair and the available observations. Adding the two optima at one event establishes a decomposition. Transport between events is a further question.

[Two optima](verification/Controller.lean#L221) · [Joint source](verification/Controller.lean#L114) · [Interference and fluctuations](verification/Controller.lean#L245) · [Phase response](verification/Controller.lean#L359)

### What bounds the interaction under isolation?

Close the bias port. The two independently falsifiable responses and positivity of the joint state imply a bound on the actual proper rate $f$.

$$
\omega([d])+u|f|\le M .
$$

The isolation test does not contain this inequality. For $u>0$ it bounds the rate in each cell. For $u=0$ a swap reflection can exchange orthogonal projections arbitrarily fast while the measured source stays at one. The independent response condition matters.

Now consider serial nearest-neighbor protocols with at most one active contact at a time. Source readings and clock speeds have continuous envelopes at each station. Let $W_n$ be the product of the two peaks after taking each to be at least one in the chosen units. Let $d_n$ be the optical length of that link. Assume dense local probes, commutation at a distance and enough time for a causal path whenever a contact can be detected across its cut. For the algebra in Section 26 of the supplement, calibration $u=1$ and fixed optical positions, **every** compatible protocol preserves distinguishability and the sum in finite recording time if and only if

$$
\sum_n W_n^{-1}=\infty\quad\lor\quad\sum_n d_n=\infty .
$$

The first condition supplies arbitrarily distant cuts with arbitrarily small total action. The second forces a distant link that cannot be crossed. The inverse of conjugation by a reflection gate is a polynomial in the forward action, so the same cut works in reverse. If both sums converge, a failing protocol exists. Other protocols may still work.

On a radial end strengthen isolation by closing the bias port and requiring every incoming causal route traced outwards into the past to reach the specified initial surface. When the ratio of radial ruler to clock rate depends only on position, this coverage test forces infinite optical distance. A local experiment over a finite interval then needs only finitely many stations. The cell estimates give a common bound there without prescribing a global bound.

[Local bound](verification/Controller.lean#L306) · [Cancellation](verification/ClockChain.lean#L471) · [Two-series criterion](verification/OpticalChain.lean#L223) · [Coverage and optical length](verification/Capture.lean#L70) · [Finite region](verification/Capture.lean#L308) · [Reversible readout](verification/Capture.lean#L332)

### Can a clock that never stops distinguish two pasts?

Comparing preparations under a common drive and comparing self-consistent solutions on different geometries are distinct experiments.

| Experiment | Direct check | Consequence |
| --- | --- | --- |
| Static tube with exponential lapse | Each local exchange takes two proper units. The recording durations sum to four. Detectable actions allow signal travel, but a null path bypasses the initial surface. | Each finite prefix has $I=1/2$. The terminal readout gives $I=0$. Strengthened isolation fails. |
| Static tube with uniform lapse | The spatial metric, cell volumes and proper pulses are unchanged. The material response to transverse stretch differs. | Strengthened isolation holds. Distinguishability survives each finite time. The same loss appears only in an infinite-time limit. |
| Marker on a closed three-sphere | One material, no external drive and no spatial boundary. The generator is bounded on compact intervals and matter obeys $\rho>\lvert P\rvert$. | Pressure lacks regularity near rest. Different pasts can merge even with both unwrapped phases retained. |

The last row directly tests whether redefining information can help. Use $d=0,\pm1$ only to enumerate solutions. Write $q=(dt/4)_+$. The three solutions have $a=1+q^4$ and $\dot a=dq^3$. The contracting and stationary solutions share every record throughout $t\ge0$. The expanding and stationary solutions agree throughout $t\le0$. This excludes a score on all pairs of histories in this class that vanishes on identical pasts, is positive for different current records and remains constant. Both components may use the entire accessible past.

The marker remains conserved within each solution. If pressure is continuously differentiable in positive radius, the geometry problem at fixed marker is locally Lipschitz. Equal initial data determine the same geometry. A common drive then gives identical quantum histories. This locates the role of regularity.

A third question remains. Does uniqueness of the equations preserve the original gain of every pair of quantum preparations? If feedback gives the two branches spin generators $k,l$ and the pure states have Bloch vectors $r,s$, the [local drift theorem](verification/formal/SymmetryOrder/Reaction/Rate.lean#L62) in Appendix G gives

$$
\dot I=-\tfrac12(k-l)\cdot(r\times s).
$$

Uniqueness alone does not cancel this triple product. The formula describes the local gain from reading spin alone. If geometry carries an accessible branch record, the joint algebra requires a separate test. H.8 uses a common drive. H.10 compares the full records of self-consistent solutions.

[Exponential tube](verification/Throat.lean#L749) · [Uniform tube](verification/UniformTube.lean#L290) · [Merging histories](verification/ClockBranch.lean#L558) · [General obstruction](verification/ClockBranch.lean#L577) · [Regular pressure](verification/ClockBranch.lean#L847)

### From the conserved sum to a reading including gravity

Choose two quantum vectors with equal projections onto a common subspace and orthogonal remainders. Test the initial marker and commutation of the generator with its projection independently. The two source levels are $b+29g$ and $b+53g$, where $b\ge0,g>0$ are separately calibrated material functions. Common driving and faithful readout carry one measured gain $I_s$ to subsequent events. The prediction is

$$
C_s=53-24\sqrt{1-2I_s},\qquad M_t=b_t+C_sg_t .
$$

With this marker, equal sums are equivalent to equal normalized sources. Without the preparation condition the same gain can accompany different sources. Commutation itself also preserves the marker probability. The sum is one measurable invariant of this dynamics.

Equation (733) calibrates the geometric total by the normal trace and directional dispersion. It is unaffected by endpoint terms in an action and uses neither net gravitational flux nor distant scattering. With calibration fixed, admissible scans give the same integral. Take $8\pi G=1,\Lambda=0$ in the following homogeneous examples.

* **Closed sphere.** The field equations give $E_\kappa=3V_0a(1+\dot a^2)=b(a)+C_sg(a)$. Fixed lengths in all directions give a constant total. For differentiable curves, $\dot E_\kappa=-3V_0a^2\dot a P$ with pressure measured by virtual work at fixed preparation.
* **Three-torus.** Set $h_i=\dot a_i/a_i$, $w=(h_2h_3,h_3h_1,h_1h_2)$ and $v_J=(2/5)\sum_{i<j}(w_i-w_j)^2$. The coupled solutions constructed in the supplement require the normal constraint only once in the initial data. Directional virtual work and the spatial equations propagate it and yield

$$
E_\kappa=\sqrt{(\kappa V+M_t)^2+V^2v_J}-\kappa V,\qquad V=a_1a_2a_3 .
$$

For an actual solution at unit periods and rates $(1,2,3)$, $M=11$ and $E_0=\sqrt{657/5}$. The powers are about $-19.74$ and $-21.30$ respectively. Substituting source power for total power would miss a directional contribution.

**Static fields.** For systems allowing marker preparation and recovery point by point, the initial readings predict the correct normal trace. If every comoving directional length derivative vanishes throughout the interval, the strain rates vanish and spatial curvature, material readings and volume measure stay fixed. So does the total. Geometry alone also explains constancy for a fixed static calibration. The sum adds source identification from actual records and predictions across scales. Neither time translation symmetry nor total energy conservation enters as a premise.

[Information and source in both directions](verification/QuantumRecord.lean#L492) · [Sphere](verification/Capture.lean#L402) · [Three axes](verification/Capture.lean#L417) · [Power discrepancy](verification/ClockAxes.lean#L724) · [Static field theorem](verification/Capture.lean#L466)

### Which stronger claims remain unsupported?

The same marker $I=3/8$ fits three geometries. The stationary sphere has a positive finite calibrated total. A uniform infinite cylinder has infinite optical distance at both ends but contributes the same positive amount per unit length, so the integral diverges. A stationary flat torus with a cancelling vacuum term has zero geometric total. At a single anisotropic event, different choices of $\kappa$ can also yield different totals for the same readings and dynamics.

Recovery does not force sufficient spatial decay. A positive instrument source does not ensure a strictly positive geometric total. Information alone does not choose an absolute energy scale. The calibration must face an independent test of anisotropic stress and work. The instrument source is an operator. The geometric examples use semiclassical expectations and reduced field equations. They leave general quantized metric dynamics open.

[Integrability](verification/ClockAxes.lean#L917) · [Cylinder](verification/ClockAxes.lean#L1001) · [Flat torus](verification/ClockAxes.lean#L1026) · [Parameter separation](verification/ClockAxes.lean#L791) · [Reproduction](verification/README.en.md)

## Version 5.3 review

**There are three questions.** A single loss defines symmetry and order separately, allowing both to respond to the gravitating apparatus. Comparing two times requires knowing which readings the joint system can transport. Expressing a total in energy units also requires a rule relating the rulers to stress, curvature and volume. Appendix G and the [supplement on short steps and spatial limits](verification/CHANNEL.en.md) give proofs and failure tests for each step.

### 1　What do the two gains measure?

Compare preparations $p,q$ with equal priors in repeated trials. Allow self-adjoint scores $x$. Write $L(x)=(p(x)-q(x))/2$ and $C(x)=(p(x^2)+q(x^2))/2$. Use the joint state $\omega$ to read geometry $X$ and apparatus stress $T$. In common units set

$$
D=\omega((X+\alpha 1+\ell T)^2)+R,\qquad R\ge0,\qquad
F(x,y)=L(x)-\tfrac12[C(x)+D C(y)] .
$$

$D$ includes stress variance and symmetrized covariance between geometry and stress. Changes in the mean source also modify the geometry through the field equations. Take $I=\sup_z F(z,0)$ and optimize separately over common scores and the cost-orthogonal scores. Rescaling gives

$$
S=\sup_z F(z,z)=\frac I{1+D},\qquad
O=\sup_z F(Dz,-z)=\frac{D I}{1+D}.
$$

The [decomposition theorem](verification/formal/SymmetryOrder/Reaction/Gains.lean#L64) defines each part separately. At zero weight the second optimum vanishes. Six settings separate [operator correlations](verification/formal/SymmetryOrder/Reaction/Correlated.lean#L34). $I$ measures the best predictive gain for a pair under specified access. A context-free degree of symmetry and order for a single object remains unestablished.

### 2　What must supplement physical isolation?

**Semiclassical rulers.** Vanishing external input gives both trajectories the same internal equation. Local Lipschitz regularity makes solutions that meet agree throughout the connected interval. Three spatial Einstein equations recover directional pressures. In G.11 let $v_i$ denote the Pauli vectors of the directional responses and $k$ the precession vector. A geometric record including pressure derivatives distinguishes histories uniformly over the allowed initial rates and spins exactly when

$$
(\exists\,i,\ v_i\times k\ne 0)\quad\lor\quad \det(v_1,v_2,v_3)\ne 0 .
$$

See [uniqueness from a phase point](verification/formal/SymmetryOrder/Reaction/Flow.lean#L44), the [observability criterion](verification/formal/SymmetryOrder/Reaction/Rank.lean#L49) and the [derivation from history laws to a total](verification/formal/SymmetryOrder/Reaction/Pipeline.lean#L44). The criterion refers to this specific finite-order record.

**Joint quantum readings.** We propose separate short-step tests. Maps on one joint algebra compose in time order, preserve adjoints and do not amplify probability. In the finite-branch example $Q(x)=\sum_j W_j^*xW_j$, impose the following uniform bounds as the step length $h$ goes to zero on each compact segment,

$$
\|1-Q(1)\|=o(h),\qquad
\sup_{\|x\|\le1}\left\|\sum_j[x,W_j]^*[x,W_j]\right\|=o(h).
$$

The bounds control leakage and disturbance separately. A [branch-amplitude test](verification/ClosedChannel.lean#L1046) suffices. [Bisection](verification/ClosedChannel.lean#L1155) recovers the unit effect, then eliminates the [square defect](verification/ClosedChannel.lean#L1193). Polarization and local inversion give a multiplicative bijection. All terminal joint expectations determine the [earlier expectation records](verification/ClosedChannel.lean#L1311). The scores and their quadratic costs transfer in both directions, [preserving the sum](verification/ClosedChannel.lean#L1291). No time-translation symmetry, energy conservation or inverse evolution is assumed. This result gives no error-free single-copy discrimination.

**How can we test infinite space?** Sections 18–31 of the supplement pull finite-cutoff readings back to the preparation event. For the limiting pullback $P$ and a self-adjoint probe $y$, let $\Delta(y)$ be its operator-norm distance to the readable set $P(A)$. Among pairs indistinguishable at the terminal event, the [largest initial expectation difference](verification/SpatialLimit.lean#L314) is exactly $2\Delta(y)$. Zero distance for every probe permits recovery of all initial expectations. A [test using distant operations](verification/SpatialLimit.lean#L711) also works if the exterior menu is rich enough.

**Can local interactions imply this condition?** Sections 32–43 assume dense local probes, commutation within each layer and across non-neighboring bonds as in (73), bounded angular rates and finite duration. These imply [spatial tails in both directions](verification/Propagation.lean#L342). Convergent time refinement on finite regions then gives [interchange of limits](verification/Propagation.lean#L867). For a local score of unit norm, add $k$ cells to its radius. With rate and duration bounded by $J,T$, choose any $0<r<1$. Then

$$
\|P v-x\|\le\frac{2\exp(2JT/r)r^k}{1-r}.
$$

Here $v$ is the terminal score obtained by inverting the finite cutoff. This gives the [prediction error](verification/Propagation.lean#L1011) and leads to [two gravitational readings](verification/Propagation.lean#L686). The argument assumes neither a strict propagation radius nor spatial convergence. It controls recovery of one local score. Total energy still depends on the source and volume.

### 3　Where does the sum enter the energy proof?

Store a positive reference $i=I_s$. On identically prepared copies at the present time use $\alpha,\ell=\pm1$. The decomposition directly gives

$$
\frac i8\left(S_{++}^{-1}-S_{-+}^{-1}+S_{+-}^{-1}-S_{--}^{-1}\right)
=\frac{i}{I_t}\omega(X).
$$

Conservation cancels the bias factor. Changes of curvature already caused by the apparatus remain in $X$. An independent volume calibration uses $B=C_{\mathrm{geom}}+\operatorname{cof}H$ with proper strain-rate tensor $H$. Equations (24)–(26) of the supplement specify operator order, volume weighting and coupling. The [two-scan theorem](verification/ClosedChannel.lean#L1326) requires measurability, volume coverage and countably additive recordings. With all marked length operators fixed on an open interval, $H=0$ and both intrinsic curvature and volume weighting stay fixed. The two integrals agree. Real-valued conservation requires finiteness. Direct geometric measurements also give static equality. The testable role of gain conservation is to license the stored reference.

**Directional scale law.** On a flat three-torus take proper periods $a_i>0$, $h_i=\dot a_i/a_i$, $b=(h_2h_3,h_3h_1,h_1h_2)$ and $Q=\sum_i b_i$. For specified $\kappa\ge0$ and $G>0$ the [result in (616)](verification/formal/SymmetryOrder/Reaction/Anisotropy.lean#L36) reads

$$
E_\kappa=\frac{\prod_i a_i}{8\pi G}
\left(\sqrt{(\kappa+|Q|)^2+\tfrac65\sum_i(b_i-Q/3)^2}-\kappa\right).
$$

**Closed three-sphere.** Use $8\pi G=\hbar=1$, $V_*=2\pi^2$ and an independently calibrated level curve $0<g(a)\le a$, including the common offset. For mirror preparations, precession preserves $I$ and the squared Bloch length $\nu$. The normal constraint fixes the sign of the longitudinal polarization. Equations [(691)](verification/formal/SymmetryOrder/Reaction/SpectrumLaw.lean#L33) and [(692)](verification/formal/SymmetryOrder/Reaction/SpectrumLaw.lean#L47) give

$$
E_\kappa(t)=3V_*a_t(1+\dot a_t^2)=V_*g(a_t)\big(3+\sqrt{\nu_s-2I_s}\big),\qquad
\frac{E_\kappa(t)}{E_\kappa(s)}=\frac{g(a_t)}{g(a_s)} .
$$

Here the source expectation and the geometric total coincide. Summing both would count twice. Constant radius gives $6\pi^2a$. The moving case has a [separate pressure check](verification/formal/SymmetryOrder/Reaction/SpectrumField.lean#L46). G.31–G.34 also give a solution with [rigid lengths and varying pressure](verification/formal/SymmetryOrder/Reaction/RigidGain.lean#L51) and [no timelike isometry flow](verification/formal/SymmetryOrder/Reaction/Rigid.lean#L39).

### 4　Which obstructions survive?

- **Dynamics.** [Theorem 209](verification/formal/SymmetryOrder/Reaction/Obstruction.lean#L29) gives smooth solutions with one internal law, the same entire past and strictly positive stress fluctuations. Their geometries later differ. No causal separation score vanishing on equal records and positive on distinct records can be constant. The interaction lacks local Lipschitz regularity.
- **Access.** The [sector example in Theorem 243](verification/formal/SymmetryOrder/Reaction/RegularPair.lean#L60) has unique full dynamics. The joint, restricted and mirror tests give $1/2$, a change from $0$ to $1/2$, and $7/32$ respectively. Zero input cannot specify the accessible observables.
- **Probability alone.** On the [same sourced geometry](verification/ClosedChannel.lean#L941), reduced dephasing lowers the mirror gain to $7d^2/32$ with unchanged density and pressure means and variances. This comparison tests an effective channel with its environment outside the readout. The [half-amplitude experiment](verification/channel.html) gives a fourfold reading and a separate bias of about 5.17%.
- **Spatial limit.** [Complete swaps](verification/SpatialLimit.lean#L1279) preserve $1/2$ at every finite cutoff and give zero in the limit. [Halve each new angle on the same chain](verification/Propagation.lean#L1510) and the limit retains $1/2$ with the same selected source moments. The latter has [a response at every distance](verification/Propagation.lean#L1728). The former cannot run with uniformly bounded time and rate under the same local rules. The comparison fixes calibrated source readings and leaves the controller’s full gravitational response unresolved. [Swap test](verification/chain.html) · [Error test](verification/propagation.html)
- **Domain of energy.** Equal positive strip readings on an [infinite cylinder](verification/formal/SymmetryOrder/Reaction/Replication.lean#L42) exclude a finite, nonnegative, finitely additive total. A [rigid flat torus](verification/formal/SymmetryOrder/Reaction/Counterweight.lean#L68) can read zero. In anisotropy, changing $\kappa$ can change the result. Universal uniqueness, finiteness and a nonzero physical energy remain undetermined by the gain data.

[Version 5.3 verification guide](verification/README.en.md) · [Main run](verification/RESULTS.txt) · [Appendix G checks](verification/REACTION.txt) · [Short steps](verification/CHANNEL.txt) · [Spatial limit](verification/LIMIT.txt) · [Combined replay](verification/PROPAGATION.txt) · [English supplement PDF](verification/CHANNEL.en.pdf)

## Version 5.2 review

**Short answer.** Both gains can be measured in one loss unit. Their sum is conserved under explicit conditions. Specified geometries and an independent calibration then give static constancy and a relation for changing scales. The stronger demand that isolation alone imply the entire chain conflicts with solutions on closed spatial sections. The following tests separate these claims.

### One measurement, preservation and identification of histories

For an equiprobable pair of preparations, optimize squared prediction loss for a shared template and for the remaining prediction task. Take the cofactor of the marked rate tensor $H$. Let $C$ denote the spatial curvature operator indexed by plane normals. In the fixed units and at zero bias in (437),

$$
B=C+\operatorname{cof}H,\qquad
D=(\operatorname{tr}B)^2+\tfrac65\|\operatorname{dev}B\|_F^2,\qquad
S=\frac{I}{1+D},\quad O=\frac{DI}{1+D}.
$$

The two optimizations give a [single-time decomposition](verification/formal/SymmetryOrder/Intrinsic/Nonlinear.lean#L32). Symmetry refers to the exchange constraint on the prediction template. Order measures the remaining predictability when it is relaxed. The values depend on the preparations, accessible observables and apparatus. This makes tasks comparable without defining an observation-independent constant of the universe. The cofactor alone loses the sign and rank-one information. Two [pre-bias settings](verification/formal/SymmetryOrder/Intrinsic/Shift.lean#L73) and directional marks recover arbitrary tensors as in F.4.

**A direct test of the universal claim.** In one Einstein–scalar theory on a boundaryless three-torus take the continuously differentiable potential (416). Its derivative is not locally Lipschitz near zero. The dominant energy condition holds. Two smooth solutions have scalar fields that start moving after times $b<c$, respectively. All records and derivatives of every order through $b$ agree. At $c$ the rates differ. A sum computed from these causal records that vanishes on identical records and is positive on distinct records cannot be conserved for this pair. The experimental sum changes from $0$ to $1/2$. See [Theorem 114](verification/formal/SymmetryOrder/Intrinsic/BlindPast.lean#L46). Measuring arbitrary nonlinear functions of the present tensor cannot reveal a branch before the histories separate. This example is consistent with uniqueness theorems for well-posed Einstein–matter models.

**Positive result.** Closing the port removes external forcing. Bounds on the internal response at each resolution and a divergent crossing time exclude branching. The step from [trajectory uniqueness](verification/formal/SymmetryOrder/Intrinsic/LocalChange.lean#L37) to [identification of all preparations](verification/formal/SymmetryOrder/Intrinsic/Instant.lean#L138) also needs slice access, preservation of subalgebras by internal operations and generation of the history algebra by fields at all times. For a joint isometric output the test $K_i^*K_j=c_{ij}1$ gives another [necessary and sufficient criterion](verification/formal/SymmetryOrder/Intrinsic/Resolved.lean#L79). It checks if unread degrees of freedom carry an input record. Isolation of the whole system cannot ensure this property for each local readout. Section F.52 provides a quantum protocol under the stated bounded-operator and measurability hypotheses. A universal dynamics of quantum gravity remains outside the proof.

### Why is the static reading constant?

1. The history criterion lets one distinguishable pair supply a positive reference across times. A receiver can convert one symmetry reading into a geometric response. No energy variable enters this step.
2. Separate channels, equal-amplitude references and a balance test give the local standard (442). A visit map gives the same integral for every nonnegative signal exactly when it sends the survey weights to proper volume. The [survey theorem](verification/formal/SymmetryOrder/Intrinsic/Cells.lean#L56) allows changes of order and compensated revisits. A new slice, a new local standard or uncorrected multiplicities are outside its scope.
3. If lengths in every direction at every point remain fixed for the same normal markings on an open interval, polarization fixes the whole spatial metric. Then $H=0$ and both $C$ and the volume element computed from the full length field stay fixed. Hence the integral for a fixed calibration stays constant. [Theorem 125](verification/formal/SymmetryOrder/Intrinsic/Complete.lean#L53) assumes no time-translation symmetry. Direct access to the geometric fields gives the same constancy without gain communication. Conservation of the sum permits reference reuse.

In a changing homogeneous cell the scales are $a_i$ and the principal rates are $h_i=\dot a_i/(Na_i)$. In a principal frame $B_{ii}=C_{ii}+h_jh_k$ for cyclic $(i,j,k)$, with $B_{ij}=C_{ij}$ off the diagonal. Put $m=\operatorname{tr}B$ and $v=\tfrac65\|\operatorname{dev}B\|_F^2$. Then [equation (458)](verification/formal/SymmetryOrder/Intrinsic/Principal.lean#L37) gives

$$
E_\kappa=\frac{V_0a_1a_2a_3}{8\pi G}
\left(\sqrt{(\kappa+|m|)^2+v}-\kappa\right).
$$

Integrate the local signals for a general field. With homogeneity, isotropy, the spatial field equation and the sign conditions, [pressure work](verification/formal/SymmetryOrder/Intrinsic/Work.lean#L33) gives $\dot E_\kappa=-P\dot V$. A volume or three global scales alone leave out intrinsic curvature, directional data and evolution laws.

### Cross-checking against an independent gravitational mass

**Scope of failure.** A volume standard [overcounts binding effects](verification/formal/SymmetryOrder/Intrinsic/Binding.lean#L95) for the uniform-density star. It gives zero on a static flat three-torus and [diverges](verification/formal/SymmetryOrder/Intrinsic/Cylinder.lean#L55) on the static infinite cylinder with zero net energy flow. Test all balls up to hemisphere size at all centres of the round three-sphere. The [smallest worst-case relative error](verification/formal/SymmetryOrder/Intrinsic/Sky.lean#L60) for fitting spherical mass by a finite nonnegative additive measure is $(3\pi-4)/(3\pi+4)$, about 40.41%. Two stars can also have equal $C,H$ at vacuum points and [eightfold different masses](verification/formal/SymmetryOrder/Intrinsic/Twins.lean#L42). This excludes specific universal prescriptions while allowing extra radius data, neighbourhoods and nonlocal approaches.

**Necessity of scale.** [Conservation and absolute scale](verification/SCALE.en.md) extends the star example to entire profiles labelled by relative radius. At fixed density parameter all tensor readings and the two associated gains agree pointwise while mass scales as the cube of surface radius. The profile with any further observation recovers mass exactly when together they resolve the radius. This also holds for one exterior symmetry gain at a fixed relative radius. Indistinguishability of different static solutions leaves open whether energy is conserved on each one.

**A complete conditional derivation.** In spherical symmetry with a regular centre, local source signs and a finite matter range locally uniform in time, the radial equation proves [integrability on the noncompact slice](verification/formal/SymmetryOrder/Intrinsic/Layer.lean#L136) and agreement with exterior mass. The time equation proves [conservation across time](verification/formal/SymmetryOrder/Intrinsic/SourceMotion.lean#L66). [Theorem 180](verification/formal/SymmetryOrder/Intrinsic/Whole.lean#L57) connects the resulting physical quantity, including gravitational effects, to the gain receiver. Strict positivity requires evidence of a nonzero source. The measuring sphere may vary in the exterior. This route requires no asymptotic flatness. There is no such exterior in a closed universe.

**Test for circularity.** In [Theorem 182](verification/formal/SymmetryOrder/Intrinsic/RatioLaw.lean#L63) simultaneous readings cancel the current sum in $O/S$. A stored reference leaves a testable residual. The new [two-sphere experiment](verification/TWO-SPHERE.en.md) receives only two simultaneous exterior symmetry gains and radii. It first recovers the sum and the mass separately, then compares epochs. It can distinguish reference drift from a change in physical mass. The [expanding dust ball](verification/formal/SymmetryOrder/Intrinsic/DustEvery.lean#L51) has constant total mass $1024/(30375G)$ while $O/S$ at a fixed exterior label varies as the inverse sixth power of areal radius. This tests the conserved total, exchange of the two gains and changing directional scales together.

**Can the device be instantiated?** The [worked example](verification/LABORATORY.en.md) uses two orthogonal qubit states and explicitly time-dependent internal response to supply a reference of one half. At label 2 from time 4 to 60, the areal radius quadruples and the gain ratio falls by a factor of 4096. Each reading returns the same mass as the source integral. The device is a test probe. Its backreaction is omitted from the Einstein equations. See [24 proofs](verification/Laboratory.lean) and the [run log](verification/LABORATORY.txt).

[Version 5.2 guide](https://github.com/beiyu252/papers/blob/7d837850411df66ee7de12ae3e678e7160cd10e0/symmetry-order/verification/README.en.md) · [Appendix F checks](verification/INTRINSIC.txt) · [Two-sphere log](verification/TWO-SPHERE.txt) · [Article](paper.en.pdf)

## Version 5.1 review

**Where is information lost?** Appendix E fixes the axis order, clock, preparations and units. One signed rate on the contracting axis identifies the triaxial vacuum history. Its distribution therefore determines the probability law on histories. For two distinct preparations the prediction gains have the same loss unit and their sum is conserved between slices. Both the dynamics and slice access are explicit. The isolated solutions in Section 56 share a past and differ in the future, so isolation alone cannot imply this recovery.

A receiver given only the two ordinary unshifted gains sees the same values for all histories at every time and every probe length. Even with all three scales at unit time, volume history and mean expansion, the receiver cannot estimate the specified sweep total at unit time within any uniform factor. Aggregation discards directional data. Feeding a matrix square into the same prediction experiment makes exact recovery possible, at the cost of having the tensor available before transmission.

| Test | Positive result | Condition or limit |
| --- | --- | --- |
| Directional rates and shear | Three [scalar gains](verification/formal/SymmetryOrder/Kasner/ThreeGains.lean#L57) and a positive reference determine the characteristic polynomial of a real symmetric three-by-three matrix. | Isospectral matrices can give [different sections](verification/formal/SymmetryOrder/Kasner/Rotations.lean#L55). |
| Isolation and conservation | A [marked family and a ruler](verification/formal/SymmetryOrder/Kasner/Snapshots.lean#L57) recover the history law and transfer the reference. | This uses a solution family and a measurable observation. Arbitrary quantum gravity remains outside its scope. |
| Static gravitational reading | With every directional length fixed throughout an interval, Theorems 66, 82 and 84 give the corresponding calibrated results. | Calibration and sweep selection add physical input. The closed and noncompact counterexamples of version 5.0 still apply. |
| Moving geometry | [Equation (375)](verification/formal/SymmetryOrder/Kasner/Meter.lean#L58) predicts a sweep from three scales and rates. It yields [two-time bounds](verification/formal/SymmetryOrder/Kasner/Bounds.lean#L45) and exact powers at the two ends of time. | [Two full sweeps](verification/formal/SymmetryOrder/Kasner/FlatSweep.lean#L57) of one spacetime give zero and a strictly positive value. |
| Exact measurement | For the ordered triaxial family, [one nonlinear gain](verification/formal/SymmetryOrder/Kasner/Recovery.lean#L48) and the positive reference predict the sweep at any positive time. | [Ordinary histories](verification/formal/SymmetryOrder/Kasner/Indistinguishable.lean#L55) admit unbounded ratios. |
| Bounded error | Fix the exact positive reference and gravitational constant. A [one-sample upper bound](verification/formal/SymmetryOrder/Kasner/WorstCase.lean#L37) and an [all-data lower bound](verification/formal/SymmetryOrder/Kasner/WorstCase.lean#L47) give square-root order for worst-case absolute error at unit time. | [Any positive tolerance](verification/formal/SymmetryOrder/Kasner/Precision.lean#L54) defeats a uniform multiplicative guarantee. Errors may be correlated across settings. |

Conservation of the sum supplies a reference for comparing slices. Independent surface tests and the gravitational constant supply the energy scale. This determines a reading for a specified procedure. Conservation alone cannot give a unique finite nonzero total for every isolated system. The counterexamples concern the listed observations and rules. They leave room for physical postulates with different content.

[Appendix E](paper.en.md) · [New proofs](verification/formal/SymmetryOrder/Kasner/) · [Checks](verification/KASNER.txt) · [From recognition to evolution](verification/formal/SymmetryOrder/Kasner/Conclusion.lean#L26) · [Verification guide](verification/README.en.md)

## Version 5.0 review

Sections 55–73 of the [English paper](paper.en.md) revisit the original questions using six directions, internal response bounds, biaxial gravitational models and tests of the converse. See the [formal proofs](verification/PROOFS.en.md), [coordinate checks](verification/DIRECTIONAL.txt) and [audit](verification/RESULTS.txt).

| Original question | Result | Limitation to check |
| --- | --- | --- |
| Can symmetry and order share a unit? | Given preparations, a symmetry template and a loss, measure two prediction gains. | [Shear affects both gains](verification/formal/SymmetryOrder/Directional/Gains.lean#L40). The sum loses its direction. |
| Can isolation imply history identification? | Yes, with the response condition, slice access and generation of histories. | [Two isolated solutions](verification/formal/SymmetryOrder/Directional/ScalarRicci.lean#L38) share a past and then separate. |
| Can the framework accommodate quantum and gravitational models? | [Local quantum interactions](verification/formal/SymmetryOrder/Directional/Quantum.lean#L61) and [coupled gravitational dynamics](verification/formal/SymmetryOrder/Directional/MatterHistory.lean#L19) each give a route to recovery. | [Quantum ambiguity at all offsets](verification/formal/SymmetryOrder/Directional/SharpInterval.lean#L49) needs additional measurements. Arbitrary quantum gravity is outside the result. |
| Is the total including gravity conserved at spatial rest? | The [rod experiment](verification/formal/SymmetryOrder/Directional/ReadingChain.lean#L81) gives conservation for a fixed sweep prescription. The [static closed example](verification/formal/SymmetryOrder/Directional/Realization.lean#L38) has a positive finite total. | [Choice of sweep](verification/formal/SymmetryOrder/Directional/PathChoice.lean#L39) affects the value. Temporal conservation permits [spatial divergence](verification/formal/SymmetryOrder/Directional/EndsPair.lean#L41). |
| How does the total depend on changing scales? | The general expression retains directional and surface data. Given field equations, one can [integrate the change](verification/formal/SymmetryOrder/Directional/MatterTransport.lean#L81). | In [biaxial vacuum](verification/formal/SymmetryOrder/Directional/TemporalLimit.lean#L30), an unbiased scalar through second order still permits arbitrary ratios of totals. |

### Why adding shear leaves an ambiguity

On one slice fix the preparations, loss and reference length. Write $\theta$ for the mean rate and $\sigma$ for the traceless part. The gain ratio is captured by $D=\theta^2+2\|\sigma\|_F^2/15$. It cannot tell opposite shears apart. A tangent-plane determinant requires directions relative to the surface normal. With a saved positive reference, [seven settings](verification/formal/SymmetryOrder/Directional/Gains.lean#L66) recover the classical tensor. One fewer admits [collisions](verification/formal/SymmetryOrder/Directional/Gains.lean#L70) even with both gains. The bound concerns fixed settings and general tensors. A particular gravitational family may need less.

### Where isolation enters

The response principle bounds which next-level fields can produce each derivative and at what cost. Isolation sets the outside input to zero. Passing to the quotient by the closed space observable on one slice leaves only invisible differences. For positive nondecreasing coupling budgets, divergence of the reciprocal sum [eliminates the discrepancies](verification/formal/SymmetryOrder/Directional/Arrival.lean#L73) and gives [identification of history states](verification/formal/SymmetryOrder/Directional/Histories.lean#L54). If the sum converges, the [converse construction](verification/formal/SymmetryOrder/Directional/OptimalTime.lean#L32) exhibits an admissible failure.

The principle can be tested separately. Measure local couplings and the registered observables before checking whether later gains preserve the reference. A single pair with constant gain sum cannot establish identification of all histories. Giving every slice a complete history label would skip the step requiring proof.

### Is the static implication circular?

Trace the [main proof](verification/formal/SymmetryOrder/Directional/Total.lean#L60) back to its inputs. Given distinguishable preparations, conservation transports the early positive reference. Dividing by the later symmetry gain allows directional reconstruction. Use areal radius, spatial curvature and normal data to compute mass. Compare it with a surface rule passing independent physical tests. At fixed lengths in every direction, all temporal rates vanish and the spatial terms agree. Surface equality implies identical variation sums on every partition, hence identical suprema and equal infima over the given sweep family.

Here conservation saves a later calibration. Complete geometric data would also allow direct evaluation. A dimensionless conserved sum cannot by itself supply the gravitational constant or a sweep prescription. The dependency audit checks specified reverse calls. Assessing the physical assumptions still requires an argument.

### Two reproducible experiments

1. [Fix space and vary the electromagnetic field](verification/formal/SymmetryOrder/Directional/Realization.lean#L38). Take $a=2,\ b=1,\ G=1$. The reference is $1/2$. Both electromagnetic components change while the Hopf total stays at $\pi^{3/2}/16$. An opposite phase history has the same stress. Registering stress alone would break identification in this experiment.
2. [Fix the reference and change the vacuum history](verification/formal/SymmetryOrder/Directional/MovingPair.lean#L46). Take $r=2$ and $-1/2$. At a common unit round slice the mean rate, squared shear and all unbiased gains agree. The totals differ by a factor of four. The recorded values and first two derivatives agree. The third derivatives differ by $500$. **This number uses both a unit radius and a unit reference length.** With a common arbitrary radius, (350) gives $256z^3/a^2$ for opposite shears. See the [exact inversion application](verification/Applications.lean#L697).

### What could falsify the inference?

If histories collide in a device thought to satisfy the response bounds, check for omitted degrees of freedom, outside inputs, insufficient precision or inadequate regularity. If eight-setting calibration disagrees with the saved reference, stop using seven-setting inversion. If two independent local tests agree but two global sweeps differ, that is precisely the phenomenon in Theorem 72. These premises still leave absolute total energy, strict positivity and spatial convergence undetermined for arbitrary isolated systems.

## Version 4.1 review

### What the earlier counterexample measures

In (169) only $a^3$ enters the spatial volume factor. Its derivative detects the volume scale rate $V=\dot a$. The difference between radial and angular strain also contains the shear $\Sigma=a\dot f$. The spatial shape itself misses this rate at a round visit with $f=0$.

Both visits in Section 41 have radius one and $V=2\epsilon$, with shear $\epsilon$ and $-\epsilon$. Take $0<\epsilon\le1/200$. Minimize the total variation of surface mass over sweeps. Section 47 bounded the gap. Section 50 determines it when both axes are allowed.

| Question | Result in one solution |
| --- | --- |
| Use the original polar sweep only | The totals differ by $8\epsilon^2/G$ |
| Allow arbitrary smooth volume separators and include both axes | The totals are $(1+8\epsilon^2/5)/G$ and $(1+\epsilon^2)/G$ |
| Supply the same volume history and conserved tags | The smallest maximum error on the two events with these inputs is $3\epsilon^2/(10G)$ |
| Add two directions at the equator | Equations (201)–(203) resolve both events. Equation (205) controls the error |

### Independence and scope

1. **Physical starting point.** Specify observables and history states first. Equations (137) and (138) describe propagation and approximation without energy, information conservation or a time translation group. They imply slice identifiability. Assuming (127) directly has the same logical strength on the full state space as conservation for all preparation pairs relative to the history. Equivalence by itself supplies no independent dynamics.
2. **Reference.** The gain split does not compare times. The evolution condition transports the early sum $i$. Inferring a rate still requires the later symmetric gain. Indistinguishable preparations give $i=0$, invalidating this inversion.
3. **Gravity.** Curvature calibration and sweep rules are separate inputs. The geometric gap in (196) can be computed before a symmetry–order experiment. Equation (203) specifies readings recovering this independent target. A single abstract constant does not fix gravitational units, a zero or a sweep class.
4. **Static and moving systems.** Fixed lengths in every direction and fixed prescribed geometric observables preserve the total for a fixed class. Common rescaling gives (145). Shear requires directional inputs. The two-rod result uses specified round visits, a rate range and an identifiable equator. The existence of such rods in general quantum geometry remains open.

### Why another conserved tag cannot replace the second rod

For any preset rod, (213) constructs a closed solution adapted to its direction. The four visits have identical intrinsic metrics. The signed rod rates agree in pairs. A tag constant on the history cannot separate their members. For $0<\epsilon\le1/1000$, (217) bounds the error below by $4329\epsilon^2/(3200G)$. At coefficient $3/40$ a midpoint rule for each pair attains equality. A different orientation may use a different solution. This leaves protocols measuring in many locations open.

[Two-rod proof](verification/formal/SymmetryOrder/Rate/TwoRods.lean#L50) · [One-rod obstruction](verification/formal/SymmetryOrder/Rate/SingleSignal.lean#L80) · [Independent checks](verification/SHARP.txt) · [Version 4.0 archive](https://github.com/beiyu252/papers/tree/5d8c63860b126d5043bd7091b249b24a64ce706d/symmetry-order)

Earlier reviews follow. Their lower bounds still hold under their original conditions.

## Version 4.0 findings

**Question.** In version 3.0 a single closed solution revisited the same spatial metric while expanding, with all conserved tags unchanged. Version 4.0 incorporates a rate into the experiment and asks which ambiguities this resolves.

| Requirement | Test in version 4.0 | Finding |
| --- | --- | --- |
| One unit for symmetry and order | Pages 65–68. Two constrained prediction experiments | Both reflection symmetry and residual predictability can be measured by gains. The interpretation depends on the chosen symmetry and preparation |
| Quantum and classical preparations including gravity | Pages 69–72 and 103–108. [Identifiability](verification/formal/SymmetryOrder/Rate/CStarScope.lean#L31) and [propagation](verification/formal/SymmetryOrder/Rate/Propagation.lean#L59) | The full state criterion is proved. Each theory must supply physical histories, observables and slice maps |
| Static energy with fixed lengths in every direction | Pages 73–84, 102 and 108. [Classical](verification/formal/SymmetryOrder/Rate/Physical.lean#L46) and [quantum](verification/formal/SymmetryOrder/Rate/Physical.lean#L75) results | Conservation follows under local mass calibration and fixed sweep rules. In the quantum experiment the filters, ordering and fixed operators must be specified |
| Relation to changing scale | Pages 83 and 109–113. [Classical](verification/formal/SymmetryOrder/Rate/TwoScales.lean#L33) and [quantum](verification/formal/SymmetryOrder/Rate/TwoScales.lean#L47) rescaling, with a [finiteness test](verification/formal/SymmetryOrder/Rate/FiniteSpeeds.lean#L78) | Uniform rescaling gives $E_*=aH(\dot a^2)$. General spaces require directional and curvature data. Noncompact ends can diverge |
| Volume scale, speed and arbitrary conserved tags alone | Pages 88–93 and 117–122. [Obstruction after minimization](verification/formal/SymmetryOrder/Rate/Separated.lean#L72) | Even the full relative volume history is insufficient. A unique, finite and strictly positive absolute energy for every isolated system does not follow |

### Where conservation enters

1. Equation (55) optimizes two experiments separately. Decomposition gives a sum at a single time.
2. Condition (127) compares states alone. Proposition 37 uses propagation without gains or energy. On the full state space Theorem 35 proves equivalence with preservation for all pairs relative to the history experiment. Identifiability therefore needs independent support.
3. Distinguishable label preparations give a positive reference. A receiver given only selected later symmetric gains uses that reference to invert the readings. Proposition 21 shows the ambiguity without it. Complete geometric data also permit direct curvature reconstruction.
4. Flat patches, separate mixing and weak-field orbits calibrate gravity. Total variation combines segments. A further infimum can select among specified sweeps. A pure endpoint term in the action cannot alter fixed physical readings. The protocol still needs a physical justification.

### Two checks by hand

- **Earlier example.** At $a=1$ with $v=1/32,3/32$, the normalized gains in (92) are $1024/1025$ and $1024/1033$. They recover a two-cap total gap of $1/(128G)$.
- **Stronger example.** Take $\epsilon=1/200$ and $G=1$. The latitude sweeps differ by $1/5000$ in (102). After taking the infimum over continuous volume sweeps, (155) guarantees a gap of at least $1/160000$. Every single-valued forecast on the common inputs errs by at least $1/320000$ on one visit.

With three additional directional gains, (168) permits [reconstruction of the gap](verification/formal/SymmetryOrder/Rate/Minimized.lean#L65). Extra geometric information resolves these two events. The conserved number alone does not predict an unknown rate.

[Exact checks](verification/RATE.txt) · [Interactive experiments](verification/explore.html) · [Version 3.0 archive](https://github.com/beiyu252/papers/tree/4a7457f9bbc7e803c9730c376422728715bbca8c/symmetry-order)

## Version 3.0 findings

This review uses §§22–32 of the [current article](paper.en.md) and the [new independent checks](verification/PREDICTION.txt). The earlier review below explains why we introduced a prediction experiment.

| Question | What follows under the new definition | What the counterexamples test |
| --- | --- | --- |
| Can the sum be conserved? | Optimize the symmetric and residual predictors separately in one binary experiment. Theorem 7 gives the decomposition. Theorem 8 derives conservation under two-way simulation. Complete unitary quantum evolution and gravitational data with measurable reversible development are examples. | D.8 shows how a spatial curvature snapshot can omit dynamical information. A result for complete experiments need not apply to every freshly measured local instrument. |
| Static energy | Page 48 starts with rigidity and uses conserved local gains to recover independently calibrated cluster energy. Page 51 proves conservation of Hawking mass on fixed surface families. | Page 49 allows infinite mass despite bounded readings. Page 62 exhibits different pressure responses indistinguishable on zero-radial-pressure standards. |
| Energy and size | Pages 52–56 give exact identities and bounds using dilation rates, deformation gradients or a collisionless spectrum. | Page 59 tests one history twice. Even the entire intrinsic distance function together with arbitrary conserved labels is insufficient to determine the specified masses. |

### Avoiding circularity

Specify two physical preparations, the symmetry action and accessible scores first. In a single experiment the gain is the reduction of mean squared error compared with always predicting zero. Across epochs the simulation conditions need justification through transport of the states or record maps. Keeping the entire solution available in an external archive would make this a bookkeeping convention. Section 24 asks what records are actually accessible.

Energy comes separately from instruments and field equations. The static argument links [local totals, integrals and calibration](verification/PATHS.txt#L663). The [collisionless calculation](verification/PATHS.txt#L745) uses early occupations, redshift and the normal constraint. Particle matching supplies the preservation of weights. The dynamics of matter cannot be inferred from that record alone.

### A reproducible negative test

The closed universe of §30 has an internal scalar source. At $t=0,\pi$ both scales equal one and the speeds are $1/32$ and $3/32$. Equatorial mass $M=a(1+\dot a^2)/(2G)$ differs by $1/(256G)$, while two-cap variation differs by $1/(128G)$. Any estimate of equatorial mass using only conserved labels and intrinsic scale errs by at least $1/(512G)$ at one of these events. See the [one-history example](verification/PATHS.txt#L776) and [error bound](verification/PATHS.txt#L809).

In the [offline experiments](verification/explore.html), select “One history” and reverse the two epochs. The gap changes sign. In “Static pressure”, leave the station fixed and vary the time to isolate pressure response. The examples use numerical evaluation. For exact proofs see the [index](verification/PROOFS.en.md).

---

## Initial review findings

| Original question | Finding | Important distinction |
| --- | --- | --- |
| Can one measured physical quantity describe symmetry and order with a conserved sum in an isolated system? | There is an operational quantum realization. The geometric realization in the paper is not universally conserved. | A decomposition is an identity. Time conservation requires dynamics. |
| Does conservation of the sum imply energy conservation in a spatially fixed isolated system? | Yes for the clusters of Section 12 with independent calibration and a radial extension rule. The inference fails in general. | Time independence, a finite real report and uniqueness of calibration are different issues. |
| Does the law determine how total energy depends on system size? | Energy is proportional to length for similar clusters with a common dimensionless profile. Conservation alone gives no universal expansion law. | Detector length, physical size and evolution in time play different roles. |

Here “static” means that proper distances remain fixed in every direction in material coordinates. No time-translation symmetry is assumed. The two expanding universes below test claims about **general isolated systems** only.

## 1　Two orthogonal parts measured with the same observable

Specify a signal $X$, an inner product and a symmetry group. Write $P$ for the orthogonal projection given by averaging over the group. Equation (1) gives

$$
S=\|PX\|^2,\qquad O=\|(1-P)X\|^2,\qquad S+O=\|X\|^2.
$$

Isometric evolution preserves the right-hand side. A linear map preserving the sum for all inputs is necessarily isometric. The absence of external exchange by itself does not specify how the signal transforms.

Take $c=0$ and $X=\rho$ in Eq. (2). We have $S+O=\operatorname{Tr}\rho^2$. Let $W$ swap two copies of the system. Then

$$
S=\int \operatorname{Tr}\big[W(\rho\otimes U_g\rho U_g^\dagger)\big]\,dg,\qquad
S+O=\operatorname{Tr}\big[W(\rho\otimes\rho)\big].
$$

Since $\operatorname{Tr}[W(A\otimes B)]=\operatorname{Tr}(AB)$ and $P$ is orthogonal, one may use the same swap observable in two preparations. Subtraction gives $O$. This assumes access to two independently prepared copies and the group operations. Arbitrary unitary conjugation preserves purity while allowing transfer between components. “Order” here measures departure from the chosen symmetry. Crystallinity, complexity or thermodynamic order would require a link to the corresponding physical order parameter.

The ratios $S/(S+O)$ and $O/(S+O)$ describe relative contributions when the denominator is nonzero. Their sum is identically one and cannot test dynamics. For swap measurements see [Ekert et al., 2002](https://doi.org/10.1103/PhysRevLett.88.217901).

## 2　Scope of the energy implication

To deduce conservation of energy solely from equality of readings one must explain why equal readings force equal energies. For all pairs of admissible states this is equivalent to energy being a function of the reading. Choose a representative of each realized reading and check that its energy is independent of the choice. If only particular physical trajectories are compared, their independent restrictions matter.

Section 10.2 gives two eigenstates at distinct energies with identical $F_c$ for all parameters. That blocks unique energy reconstruction from those numbers. It shows no violation of energy conservation in an actual isolated quantum system.

For Section 12 take the speed of light equal to one, $G>0$, vanishing cosmological constant, a regular center, nonnegative density, zero radial pressure and the increasing branch with $q^2>2/3$. Here $q=dr/d\xi$, $r$ is areal radius and $\xi$ is proper radial distance.

1. Fixed space fixes the curvature and volume in Eqs. (17)–(18). At each positive detector length $s$ the sum $D_t(s)=D_{S,t}(s)+D_{O,t}(s)$ is constant.
2. Equation (20) gives the derivative of the enclosed mass. Local spin and tidal experiments, weak-field standards and a radial limit specify the physical reading. Equation (24) gives $E_t=C_G\lim_{s\to\infty}sD_t(s)$ separately at each time, with $C_G=3/(2\sqrt2\,\pi^2G)$.
3. Equality at every scale gives $E_t=E_{t_0}$ by taking the same limit. Both sides may diverge. Equation (25) and the total version of Eq. (24) give a real-value criterion. The quantity $sD_{t_0}(s)$ must be bounded at large scales. Under this condition,

$$
E_t=\int_{\Sigma_t}\epsilon_t\,dV_t-\int_{\Sigma_t}(1-q_t)\epsilon_t\,dV_t .
$$

The second term is the nonnegative magnitude of gravitational binding. In this finite case a nonzero reading at one prescribed positive scale is equivalent to strictly positive energy. The field equations also fix enclosed mass directly for fixed space. The recovery theorem identifies this quantity from independent readings and allows comparison on a tail of scales alone.

Section 17 gives a noncompact positive-density solution with finite information integrals and unbounded mass. Flat vacuum calibrates to zero. The closed example in Sections 18–19 permits two totals $a/(2G)$ and $a/G$ consistent with the same local standards. Each is constant. This example concerns uniqueness. See the [metric theorem](verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L58) and [three obstructions](verification/formal/SymmetryOrder/Gravity/EnergyObstructions.lean#L85).

## 3　The conditional size law

In common physical units with fixed $G$, compare similar clusters with $h_\lambda=\lambda^2h$ for $\lambda>0$. Lengths scale by $\lambda$, the volume element by $\lambda^3$ and curvature amplitudes by $\lambda^{-2}$. Equations (18)–(19) give

$$
D_{j,\lambda}(s)=D_j(s/\lambda),\qquad J_{j,\lambda}=J_j,\qquad j=S,O .
$$

Where Eq. (24) applies, substitute $u=s/\lambda$ to obtain

$$
E_\lambda=C_G\lim_{s\to\infty}sD(s/\lambda)=\lambda E .
$$

For example, at fixed $G$ the profile in Appendix A.1 has $E=a/(16G)$. Doubling $a$ preserves both logarithmic integrals and doubles the energy. The [Lean change of scale](verification/formal/SymmetryOrder/Gravity/Units.lean#L136) starts with a normalized profile. The [mass conversion](verification/formal/SymmetryOrder/Gravity/Units.lean#L102) applied at two different length parameters gives the stated ratio. The physical comparison is between separately prepared solutions in common units. Changing units does not cause physical expansion.

For finite positive energy, if the entire curve is also unchanged **at each fixed physical detector length**, we have $E_\lambda=E$, forcing $\lambda=1$. Conservation of the logarithmic integrals alone does not have that implication. For a system with independently measurable length $L_t$, put $F_t(u)=D_t(L_tu)$. Wherever the recovery formula remains valid,

$$
\frac{E_t}{L_t}=C_G\lim_{u\to\infty}uF_t(u).
$$

Thus proportionality to length requires the coefficient on the right to stay fixed. An integral does not determine this tail coefficient. In a genuinely evolving space the mass formula also needs a new derivation, since extrinsic curvature need not vanish.

## 4　Two new dynamical checks

### Both components can grow on a compact isolated space

Take $t>0$, $b>0$ and spatial topology $S^1\times S^2$. With $z$ of period $2\pi$, use

$$
d\ell_4^2=-dt^2+t^2dz^2+b^2d\Omega^2 .
$$

The substitution $T=t\cosh z,\ Z=t\sinh z$ proves local flatness in the first two dimensions. The periodic identification is an isometry. Thus the local fields and stresses of the cylinder in Section 20.2 apply, with mixed Einstein tensor $b^{-2}\operatorname{diag}(-1,-1,0,0)$. The energy density is $1/(8\pi Gb^2)$. Longitudinal pressure is its negative, transverse pressure and energy flux vanish, and the dominant energy condition holds. Space is compact without boundary.

The spatial curvature amplitudes $A=1/(3b^2)$ and $B=\sqrt2/(3b^2)$ are fixed. Volume is $8\pi^2tb^2$. For each fixed $s>0$ both $D_j(s)$ are positive and proportional to $t$. Equation (19) gives

$$
J_S+J_O=\frac{8\pi^2\kappa (1+2^{3/4})}{3\sqrt3}\frac{t}{b},
\qquad \kappa=\frac{\pi}{2\sqrt2}.
$$

Both integrals are finite at every finite positive time. Isolation alone guarantees neither conservation at each scale nor conservation after logarithmic integration for these curvature readings. This tests the particular geometric definition in the paper and leaves other definitions open.

### A conserved integral does not select the energy law in expansion

For a closed universe with round three-sphere slices, set $d\ell_4^2=a^2(\eta)(-d\eta^2+d\chi^2+\sin^2\chi\,d\Omega^2)$. Equations (18)–(19) give

$$
D_S(s;a)=\frac{2\pi^2a^3s}{a^4+s^4},\quad D_O=0,\qquad J_S+J_O=\pi^3/\sqrt2 .
$$

At one fixed detector length, $a=s$ and $a=2s$ give $\pi^2$ and $16\pi^2/17$ respectively. Compare the expanding intervals of two solutions with maximum radius $L$ and zero cosmological constant.

| Matter | Scale factor | $8\pi G\epsilon$ | Proper matter energy $2\pi^2a^3\epsilon$ |
| --- | --- | --- | --- |
| Dust | $L(1-\cos\eta)/2$ | $3L/a^3$ | $3\pi L/(4G)$ |
| Radiation | $L\sin\eta$ | $3L^2/a^4$ | $3\pi L^2/(4Ga)$ |

At equal $a$ the two models have the same intrinsic curvature readings. Pressure work accounts for the different energy laws. For a fixed comoving sphere, $R=a\sin\chi$ and the Misner–Sharp mass $4\pi\epsilon R^3/3$ is respectively constant and proportional to $1/a$. Neither the matter integral nor a quasi-local mass automatically gives a unique total including gravity for a whole closed universe. For background see [Carroll, Lecture Notes on General Relativity, Section 8](https://arxiv.org/abs/gr-qc/9712019).

## Scope of the checks

In `symmetry-order/verification` install the dependencies in `requirements.txt` and run `python review_checks.py`. The program calculates the connection, Ricci tensor and mixed Einstein tensor from diagonal metrics. It checks swap readings, size scaling, curvature signals and the energy relations in both cosmologies. All 90 exact scalar residuals in 11 groups vanish. Symbolic tests of explicit examples cannot exclude alternative definitions or replace general proofs.

## Proofs added after the review

Pages 241–252 of [the current paper](paper.en.md) carry this review forward. Pages 246–249 give criteria for dilation of one system over time. This question has different metric assumptions from the comparison of two static preparations above.

1. [Swap measurements](verification/formal/SymmetryOrder/Quantum/Swap.lean#L67) and the [reconstruction test](verification/formal/SymmetryOrder/Quantum/Swap.lean#L93) now have general proofs. For finite-group protocols the expectations give purity and the projected term. For arbitrary reading and energy maps one needs a reconstruction function only on attained values.
2. The [exact test](verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L92) for independent finite clusters is $\lim_{n\to\infty}u_n(F_1(u_n)-F_0(u_n))=(E_1/L_1-E_0/L_0)/C_G$ on any $u_n\to\infty$. Similarity at small scales is unnecessary.
3. In the moving metrics of Appendix D.3, $m=R^3(K_t+H^2)/(2G)$, where $K_t$ is intrinsic tangential sectional curvature and $H$ the angular expansion. [Local recovery and end balance](verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L88) use two signed local responses, areal radius and motion data. Absence of external driving does not eliminate pressure work on finite spheres.
4. With a proper-time spatial metric $a(t)^2(dx^2+f(x)^2d\Omega^2)$ choose an end with $f(x)\to\infty$ and use the sphere-mass limit. Given a finite initial limit, [a finite final limit](verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L58) exists exactly when the squared scale speeds match. Then $E_1=(a_1/a_0)E_0$. This uses a prescribed end and a mass formula from the moving metric.
5. [Two closed slices](verification/formal/SymmetryOrder/Gravity/ExpandingExamples.lean#L24) at equal radius have matter energies and sphere masses differing by a factor of two. A [spatially flat radiation universe](verification/formal/SymmetryOrder/Gravity/ExpandingExamples.lean#L110) has identically zero signals, decreasing comoving masses and an infinite radial limit. This last example exhibits no change of a finite global mass.

### Can the assumptions of the sign theorem hold together?

A valid implication with incompatible premises would give no physical example. Appendix D.7 therefore proves the two bounds separately and gives a metric satisfying both premises. Each null energy condition means a nonnegative contraction of stress with a specified null vector.

Assume finite sphere-mass limits throughout a neighbourhood of the observation time in D.6, with a regular second-order exterior at that time. Constant squared speed implies $\ddot a=0$, including the case of zero speed. [Outward growth](verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L142) also follows from a finite limit and regularity. Write $m$ for sphere mass and $R=af$. At the observation time,

$$
\partial_x(m/R)=\frac{a^2 f f_x}{2G}(G_{00}+G_{11}),\qquad
\partial_x(mR)=\frac{a^4 f^3 f_x}{G}(G_{00}+G_{22}).
$$

The [radial inequality](verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L200) makes $m/R$ nondecreasing on a tail with limit zero, so $E\le0$. This already rules out a positive finite end mass even at constant scale. The [tangential inequality](verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L251) bounds $mR$ below. Division by the growing radius gives $E\ge0$. Together [they force a zero limit](verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L287), which the scale formula transfers to other times with finite limits. Static clusters in Section 12 allow radially varying clock rates and fall outside this common proper-time model.

The [explicit family](verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L113) uses $a(t)=t>0$ and $f(x)=e^x-e^{-x}/4+b e^{-2x}$. Its limit is $E(t)=3bt/G$. The radial and tangential tests are equivalent to $b\le0$ and $b\ge0$, respectively. At $b=0$ the [vacuum example](verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L125) still expands. For a nonzero parameter at least one null inequality fails. These examples test conditions on an exterior. No regular centre or finite whole-space structural reading is assumed.

See the new [proof index](verification/PROOFS.en.md), [run log](verification/RESULTS.txt) and [9 further groups with 80 exact residuals](verification/MOVING.txt). The [original review commit](https://github.com/beiyu252/papers/commit/41ba6c17f0aec00d781641f46b55fdf2a6157148) preserves the initial comparison.
