# Verifying symmetry–order conservation

[English text](../paper.en.md) · [PDF](../paper.en.pdf) · [Proof index](PROOFS.en.md) · [Run log](RESULTS.txt) · [Regression tests](TESTS.txt) · [中文说明](README.md) · [中文正文](../paper.md)

This guide accompanies the second edition of 26 December 2026. Both preprints have 42 pages. The conservation corollary is on page 23, the optimal sampling bound on page 25 and the proof guide, Lean source extracts and run summary on pages 37–40. Source links in the paper use [proof revision 5aaeb8863642](https://github.com/beiyu252/papers/commit/5aaeb886364231d45235a37b12be15e029ee5751). The [first preprint](https://github.com/beiyu252/papers/tree/1423d65a78c8a25e9d61aac1372bbfe6c42c4f26/symmetry-order) and [earlier formalization](https://github.com/beiyu252/papers/tree/aa9e4b1cb4982b5a3d5333570e51bf24f15d5d26/symmetry-order/verification) remain available.

**Main result.** In the spherical Einstein clusters of Section 12, conservation of the sum at every scale implies conservation of the calibrated energy including gravitational binding. The equality allows positive infinity. A separate necessary and sufficient condition decides when the common value is a real number. The proof has a specified class of local instruments and a specified extension from spheres to the whole system. The counterexamples delimit what follows outside these hypotheses.

## Following the gravitational implication

The [metric theorem](formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L58) starts in proper-distance coordinates. The [radial theorem](formal/SymmetryOrder/Gravity/ConservationTheorem.lean#L90) combines four measurements, finiteness tests and the binding correction. The time index can be any type with a designated reference time. No time-translation group is assumed.

1. **Local geometry.** The [input data](formal/SymmetryOrder/Gravity/EinsteinInput.lean) include $G>0$, a regular center, nonnegative density, the normal and radial Einstein equations with zero radial pressure, and a positive radial derivative $q=dr/d\xi$ satisfying $q^2>2/3$. Here $r$ is areal radius and $\xi$ is proper radial distance. These conditions imply $0\le Gm/r<1/6$. The [metric derivatives](formal/SymmetryOrder/Gravity/MetricDerivatives.lean) and [tensor calculations](formal/SymmetryOrder/Gravity/MetricCurvature.lean) allow a time-dependent lapse.
2. **Independent definitions.** The [original-coordinate definitions](formal/SymmetryOrder/Gravity/DirectReadings.lean) construct a sum from curvature, an instrument reading from spin or opposite-velocity tidal data, and an integral from density and geometry. Exterior orbit agreement, a weak-field comparison with local inertia and continuity at flat data fix the instrument scale. The global reading is the common limit along increasing radius. No canonical Hamiltonian, net gravitational flux or scattering of light at infinity enters the calculation.
3. **A comparison across times.** Write $D_t(s)=D_{S,t}(s)+D_{O,t}(s)$. The conservation premise compares just these sums for each $s>0$. The [fixed-space implication](formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L35) obtains it by fixing $r^2$ in a common proper-distance coordinate. Alternatively [eventual equality of the integrated squared signal](formal/SymmetryOrder/Gravity/ConservedSignal.lean#L68) suffices for equality of the extended energies.
4. **Taking limits.** At each time prove the recovery limit separately for finite and unbounded mass. Only then compare the limits by uniqueness. No time derivative passes through an infinite limit. When the energy is finite the field equations and lower bound on $q$ make both terms of the real subtraction finite.

With the speed of light set to one, the scale limit agrees with the limit of every admissible sequence of stations along the radius. In the notation of Sections 12–15,

$$
E_t=\lim_{s\to\infty}\frac{3sD_t(s)}{2\sqrt{2}\,\pi^2 G}
=\int_{\Sigma_t} q_t\epsilon_t\,dV_t ,
\qquad
E_t<\infty\ \Longrightarrow\
E_t=\int_{\Sigma_t}\epsilon_t\,dV_t-\int_{\Sigma_t}(1-q_t)\epsilon_t\,dV_t .
$$

| Question under conservation | Proven answer |
| --- | --- |
| Do the extended nonnegative energies agree? | Yes. Agreement includes the case of simultaneous divergence. |
| Is there a unique common real reading? | Exactly when the reference $sD_{t_0}(s)$ has a finite upper bound for all sufficiently large scales. |
| When is that real reading strictly positive? | Exactly when $D_{t_0}(s_*)\ne0$ at any one prescribed positive scale. Equivalently the reference density is positive somewhere away from the center. |

### Sparse scales and the optimal error coefficient

The [sampling theorem](formal/SymmetryOrder/Gravity/SampledScales.lean#L98) allows any sequence $s_n\to\infty$. Put $X_t(n)=s_nD_t(s_n)$. Suppose eventually $X_t(n)\le X_{t_0}(n)+e_t(n)$ and $X_{t_0}(n)\le X_t(n)+e_t(n)$ with nonnegative errors tending to zero. These inequalities remain meaningful for infinite readings. They imply conservation including binding. Finiteness is equivalent to eventual boundedness of the reference sequence.

For an eventually bounded reference and errors tending to a finite $\delta\ge0$, [stability](formal/SymmetryOrder/Gravity/SampledScales.lean#L78) bounds the difference of the actual real reports by $3\delta/(2\sqrt2\,\pi^2G)$. For any pair of finite readings, the [exact discrepancy limit](formal/SymmetryOrder/Gravity/SampledScales.lean#L155) gives the absolute energy difference divided by the recovery coefficient. A vanishing scaled discrepancy along one such sequence is equivalent to equal energies. Two Plummer metrics reporting 1 and 2 [attain the bound](formal/SymmetryOrder/Gravity/SampledScales.lean#L185). A finite set of samples cannot establish this limiting condition on its own.

### Reading an angle after a full turn

The [gyroscope theorem](formal/SymmetryOrder/Gravity/SpinLimit.lean#L90) tests real energy using only complete turns. Track orbital and spin angles continuously without reducing them modulo a full turn. When the azimuth reaches $2\pi$, read the spin phase $\beta$. The instrument inputs are $r$ and $(\beta/(2\pi))^2$. The definition does not prescribe a spin rate. The tidal instrument remains available where enclosed mass is zero.

- [Parallel transport](formal/SymmetryOrder/Gravity/Gyroscope.lean#L69) gives the phase derivative from two spin components. The proof derives the phase ratio after a full turn for every valid record and constructs such a record when the enclosed mass is positive.
- [Measurements along the orbit](formal/SymmetryOrder/Gravity/OrbitReadings.lean#L34) require fixed space and the radial field equation. The sampling times can depend on radius and proper time. With a continuous normalized central clock the [coordinate-time construction](formal/SymmetryOrder/Gravity/TimedOrbit.lean#L93) first proves equality of the lapses and obtains an increasing clock satisfying $dt/d\tau=\gamma/N$. The main recovery proof does not depend on this extra construction.
- [Two metrics](formal/SymmetryOrder/Gravity/SpinExamples.lean#L25) use the same admissible instrument. Complete turns exist sufficiently far out in each. The Plummer readings tend to $a/(16G)$. The readings for Eq. (28) tend to positive infinity.

### What the counterexamples establish

- The [finite and unbounded metrics](formal/SymmetryOrder/Gravity/MetricExamples.lean) use the same observation definitions. The finite example has a positive binding correction. In the unbounded example the entire curve is bounded, both logarithmic scale integrals are strictly positive and finite, yet $sD(s)$ diverges.
- [Three obstructions](formal/SymmetryOrder/Gravity/EnergyObstructions.lean#L85) collect the complete noncompact solution of positive density, flat vacuum with zero reading and a closed solution with multiple positive real extensions.
- The [closed universe](formal/SymmetryOrder/Gravity/KillingEquation.lean#L110) has fixed spatial metric on a compact three-sphere without boundary. Three necessary components of the four-dimensional Killing equation rule out an everywhere timelike $C^2$ Killing field. Two assignments from the full curves agree on all admissible clusters but disagree on this universe. Uniqueness in the positive result is relative to the calibration and radial extension.
- The [remaining examples](PROOFS.en.md#noncompact-space-the-closed-universe-and-appendix-a) include a negative-mass stress solution, a translation-invariant cylinder, narrow layers and an obstruction for procedures observing successively larger bounded regions.

## Quantum results

The [operator theorem](formal/SymmetryOrder/Quantum/DensityTheorem.lean#L30) starts with a bounded positive operator on a complex Hilbert space and trace one in one Hilbert basis. It derives compactness, a complete eigenbasis, countability of the nonzero spectrum, existence and uniqueness of the positive inverse square root in the probe, and the integral over all scales. The null space need not be separable.

The [conjugation theorem](formal/SymmetryOrder/Quantum/HaarSignal.lean#L69) starts with a strongly continuous unitary representation on the original space. Square-summable columns reconstruct bounded operators. The conjugation $X\mapsto U_gXU_g^\dagger$ acts isometrically on Hilbert–Schmidt space. Approximation by finitely many columns gives strong continuity there. [Theorem 1](formal/SymmetryOrder/Quantum/Projection.lean) then gives compact group averaging, a distance formula and conservation under isometries.

[Theorems 2 and 3](formal/SymmetryOrder/Quantum/Choi.lean) start from completely positive trace-preserving maps on equal finite dimensions. The construction derives a Kraus representation, the three-input test and a diamond-norm bound for all finite ancillary dimensions. Another proof uses an isometric extension and allows a change of basis. The [quantum proof index](PROOFS.en.md#quantum-criterion-and-scale-constraints) links to counterexamples at every $c>4/3$, omission of any input, optimal square-root and fourth-root exponents, and the limits of inferring energy from quantum readings.

Quantum states and classical spatial curvature share an orthogonal decomposition. The gravitational theorem has its own field and measurement assumptions. Conservation under unitary conjugation supplies no gravitational equation of motion.

## Running the checks

Install Git and [elan](https://github.com/leanprover/elan) so that `lake` is on the path. The project specifies [Lean 4.24.0](formal/lean-toolchain), a [Mathlib revision](https://github.com/leanprover-community/mathlib4/commit/f897ebcf72cd16f89ab4577d0c826cd14afaafc7) and a [manifest](formal/lake-manifest.json) pinning the remaining dependencies. Keep this manifest. The first run requires network access and several GB of disk space. Later runs can reuse the prepared dependencies.

**Formal project and proof index.** Starting in the repository root, run the following commands. This Python entry point needs only the standard library. The `--fetch` option retrieves the Mathlib cache needed for the imports. Omit it if the dependencies are ready.

```sh
cd symmetry-order/verification
python check_lean.py --fetch
```

**Combined check.** In that same directory use Python 3.10 or later. The recorded run used Python 3.12.

```sh
python -m pip install -r requirements.txt
python verify.py --check-files --lean
```

**Lean directly.** These commands build the project, replay declarations, audit dependencies and check three uses of the library. The Python driver additionally checks the source inventory, paper and proof index.

```sh
cd formal
lake build SymmetryOrder
lake env lean -DwarningAsError=true --run Audit.lean
lake env lean -DwarningAsError=true ../Applications.lean
```

### Three applications of the public theorems

[Applications.lean](Applications.lean) imports the built `SymmetryOrder` library. All three checks use the same metric input type and instrument predicate as the article.

- [Fixed-space conclusion](Applications.lean#L24) starts from fixed spatial lengths, a bounded scaled tail at the reference time and a nonzero reading at one positive scale. It derives the conservation premise and then a unique positive real report common to all times, finite proper and binding integrals, their difference and the scale limit of Section 15.3.
- [Two directions of the sampling criterion](Applications.lean#L44) show that two real reports agree exactly when the scaled discrepancy tends to zero along the specified sequence of scales tending to infinity, as in Section 15.5.
- [Why the scale factor matters](Applications.lean#L60) uses the metric of Eq. (28) to refute a universal inference. Fixed space, positive density, conservation and a uniform bound on the unscaled sum at all scales do not guarantee a common real report.

Both `python check_lean.py` and `python verify.py --check-files --lean` separately compile these applications and check the three names and their `#print axioms` outputs. These tests are outside the 165 modules and 3,992 replayed library declarations. The [run log](RESULTS.txt) lists them separately.

### Kernel replay and axioms

The [entry module](formal/SymmetryOrder.lean) imports all branches. The [driver](check_lean.py) compares the actual Lean import graph to the entire `formal/SymmetryOrder/` source tree. It rejects omitted files, treats warnings as errors and returns a nonzero exit status on failure.

[Audit.lean](formal/Audit.lean) reads project `.olean` files as data. In an environment containing only the external dependencies, it calls `Lean.Environment.replay` and checks the presence of every project declaration after replay. This uses Lean's own kernel and the pinned Mathlib library. There is no second independent kernel or new proof of Mathlib.

- Local axioms and `unsafe` or `partial` declarations fail the audit. Transitive dependencies of proofs and definitions may use only `propext`, `Classical.choice` and `Quot.sound`. Any `sorryAx` fails the check.
- Generated auxiliary theorems can share a name across imports. The auditor requires identical theorem records, including type and proof. When the same record already exists upstream, the local proof is replayed under a fresh name.
- The audit follows types and proof terms from 23 principal declarations, checks 201 required paths and runs 20 separation checks. For example, the conservation premise must be independent of total energy, the common instrument limit and the tail bound. The metric theorem must be independent of the fixed-space proof. Gyroscope records cannot invoke the derived spin ratio or energy formula. These tests detect specific dependencies. Assessing the definitions and physical assumptions still requires reading the statements.
- The recorded run covers 165 project modules and 3,992 declarations. The 3,048 theorem constants include compiler-generated auxiliary lemmas. The index has 131 entries citing 444 distinct declarations. The owner, name and line of every cited declaration are checked. These counts are not a count of independent scientific results.
- The [edition checker](editions.py) compares the [Chinese](PROOFS.md) and [English](PROOFS.en.md) proof indices row by row. It compares 827 inline and 103 displayed mathematical expressions in the two Markdown manuscripts. Each paper has 114 citations to 99 distinct Lean locations. Four code extracts must match their source lines. Counts in Appendix C are checked against live output. These checks cannot establish equivalence of translations.

### Inspecting dependencies

In `verification` request paths after kernel replay. See the [complete trace](PATHS.txt) or jump to the [metric theorem](PATHS.txt#L118), [gyroscope experiment](PATHS.txt#L64) or [sparse sampling](PATHS.txt#L35). The default shows the 20 paths for the metric theorem. The gyroscope theorem and the unsplit signal proof each have 18 paths. The sparse-scale theorem has 13. Select `--trace all` to print every path.

```sh
python check_lean.py --trace
python check_lean.py --trace Radial.EinsteinInput.gyroscope_energy
python check_lean.py --trace Radial.Operational.from_signal
python check_lean.py --trace Radial.EinsteinInput.sampled_energy
```

An arrow leads from a declaration to a project declaration that it uses. The auditor finds a shortest path by breadth-first search and checks each edge. Intermediate nodes may be definitions or generated helpers. Read the types and quantifiers in the linked source for the full mathematical meaning.

### Regression tests

Run `python -m unittest` in `verification` for 19 fast tests. The three kernel tests are opt-in. The suite detects missing modules, omitted entries, wrong lines, unexpected axioms, changed formulas, misquoted Lean code and mismatched appendix values or statistics. After building the project, run all 22 tests from `formal`.

```sh
lake env python ../test_check_lean.py --kernel
```

The [test program](test_check_lean.py) compiles temporary examples containing a local axiom, an unsafe definition and an unfinished proof. The same auditor must reject each for the expected reason. These examples stay outside the formal project. See the [test run](TESTS.txt).

## Independent algebra and numerical checks

By default `python verify.py` runs algebra and numerical checks. With `--check-files` it also verifies the [hashes](paper.sha256) of 11 files covering three formats per language and five shared figures, reads nine printed numerical values in both versions of Appendix A and checks formulas, proof links and code extracts. Duplicate values count once. Use `--lean` to invoke Lean. Once Python dependencies are installed, the algebra and numerical checks can run offline. Text files use LF line endings.

| Material | Check |
| --- | --- |
| Eqs. (1)–(10) | Group averaging, response, derivatives, majorization by summation by parts, rational identities and channel examples |
| Eqs. (11)–(16) and (32) | Commutators and Gram matrices for concrete complex Kraus matrices, two analytic limits of a nonunitary family and polarization |
| Eqs. (17)–(23) and (29)–(31) | Connection, curvature and Einstein tensor with time-dependent lapse, local spin, tidal probes, constrained matter in a closed space and alternative totals |
| Eqs. (24)–(28) | Kernel constants, algebraic remainders, derivatives and asymptotic terms of explicit profiles |
| Appendix A | Two grids for finite-cluster estimates, two changes of variable for the noncompact tail and exact error limits |

The numerical run uses 42 decimal digits of working precision. The two finite-cluster grids are compared at an absolute tolerance of $10^{-18}$, the logarithmic integrals at $10^{-24}$. Printed values retain ten decimal places with half a final digit allowed. Agreement between computations supplies no rigorous quadrature error enclosure.
The [recorded run](RESULTS.txt) contains 30 groups with 181 exact scalar residuals, 56 assertions and 21 numerical comparisons. Lean does not certify plots, decimal rounding, the suitability of real instruments or the stability of matter models. The geometric proofs use the stated charts, orthonormal frames and tensor conventions. Field equations, measurement protocols, matter restrictions and locality of observation procedures have the precise meanings given in the paper and source.
