# Verifying symmetry–order conservation

[English text](../paper.en.md) · [PDF](../paper.en.pdf) · [Proof index](PROOFS.en.md) · [Run log](RESULTS.txt) · [Regression tests](TESTS.txt) · [中文说明](README.md) · [中文正文](../paper.md)

Version 5.5, 29 December 2026. The Chinese and English editions have 480 aligned pages. Part I introduces scale probes and the Einstein cluster. Part II (pp. 36–63) tests prediction gains. Part III (pp. 64–150) adds directional rates, a test on history states and optimized totals. See pp. 199–240 for proof extracts and logs, pp. 241–252 for Appendix D, pp. 253–283 for Appendix E, pp. 284–352 for Appendix F, pp. 353–406 for Appendix G, pp. 407–422 for Appendix H, pp. 423–445 for Appendix I, pp. 446–470 for Appendix J, pp. 471–480 for references and [version 3.0](https://github.com/beiyu252/papers/tree/4a7457f9bbc7e803c9730c376422728715bbca8c/symmetry-order) for the earlier comparisons. The [first preprint](https://github.com/beiyu252/papers/tree/1423d65a78c8a25e9d61aac1372bbfe6c42c4f26/symmetry-order) and [earlier formalization](https://github.com/beiyu252/papers/tree/aa9e4b1cb4982b5a3d5333570e51bf24f15d5d26/symmetry-order/verification) remain available.

Version 4.1 develops the two-rate law and the single-rod counterexample on pp. 123–150. [Version 4.0](https://github.com/beiyu252/papers/tree/5d8c63860b126d5043bd7091b249b24a64ce706d/symmetry-order) preserves the earlier bounds and proofs.

**Part I.** In the spherical Einstein clusters of Section 12, conservation of the sum at every scale implies conservation of the calibrated energy including gravitational binding. The equality allows positive infinity. A separate necessary and sufficient condition decides when the common value is a real number. The proof has a specified class of local instruments and a specified extension from spheres to the whole system. The counterexamples delimit what follows outside these hypotheses.

[Calculating a total from raw gains](#from-supplied-readings-to-a-prescribed-sweep) · [20 receiver proofs](Readout.lean)

## Replaying Appendices I and J

The [numbered guide](APPENDICES-IJ.md) covers 43 theorems, 11 counterexamples and 123 equations. D marks a setup or definition. M marks support that still involves algebra in the text or a physical identification. Each of the 223 additional citations in the paper has its own expected target. A simultaneous change to a different valid theorem in both languages must fail.

| Check | Network and readout | Calibration and scales |
|---|---|---|
| Main sections and supplements | I.1–I.23 · [Network](NETWORK.en.md) | J.1–J.25 · [Calibration](CALIBRATION.en.md) |
| Proof indices | [42 modules, 745 named theorems](NETWORK.proofs.md) | [39 further modules, 313 named theorems](CALIBRATION.proofs.md) |
| Cumulative replay | [815 modules, 21,052 declarations](NETWORK.txt) | [854 modules, 22,148 declarations](CALIBRATION.txt) |
| Dependency checks | 143 roots, 10,611 paths, 4,949 exclusions | 97 roots, 3,104 paths, 4,671 exclusions |
| Fault injection | [41 rejected](check_network.py) | [370 rejected](check_calibration.py) |
| Independent calculations | [5,374 positive, 460 negative](network_cases.py) | [1,969 positive, 292 negative](calibration_cases.py) |

Run these commands in `verification` after building the main library. Install SymPy and PyMuPDF. Open [network.html](network.html) and [calibration.html](calibration.html) locally for the offline demonstrations. The Node scripts check their calculations. Only the final two commands below run Lean. Each compiles the supplements in a fresh temporary directory and replays the declarations. The replays overlap and their totals cannot be added.

```text
python check_appendices_ij.py
python check_network.py
python check_calibration.py
python check_network_editions.py --pdf
python check_calibration_editions.py --pdf
python network_plot.py --check
python calibration_plot.py --check
node check_network.mjs
node check_calibration.mjs
python check_network.py --lean
python check_calibration.py --lean
```

**Dependencies worth inspecting.** Compare [causal coverage](ClockNetwork.lean#L160), [local strength](ClockNetwork.lean#L581) and [recovery](ClockNetwork.lean#L658). Moving geometry also requires [identification from current](Carriers.lean#L98). The calibration chain covers [reference directions](ReferenceMotion.lean#L78), [conservation across times](ClockCode.lean#L96), [source readout](ClockEnergy.lean#L60), [equivalence for work](ClockEnergy.lean#L77) and the [static integral](BulkLaw.lean#L87). There are 83 mandatory links checked by cuts and bypass injection, plus 10 direct citations. The [geometric control](ClockBulk.lean#L115) omits the reference readings.

**Scope.** The checks cover the exact mathematical claims and the lemmas actually used in their proofs. Operational interpretation, material choice, the frame used in applying Einstein’s equations and experimental uncertainty require independent scrutiny. The following sections retain the earlier reproduction instructions.

## Start with Appendix H and the clock supplement

[Guide by equation](APPENDIX-H.md) · [English supplement](CONTROL.en.md) · [PDF](CONTROL.en.pdf) · [Chinese supplement](CONTROL.md) · [595 results](CONTROL.proofs.md) · [Full log](CONTROL.txt) · [Interactive experiments](control.html)

Pages 407–422 contain Theorems 245–257, equations (709)–(754), Counterexamples H.1–H.5 and Figures 47–51. The 80-page supplement uses independent numbering. Run these commands from this directory. First use requires Git, elan, Python 3.10 or later and network access. The offline web tests use Node.js. The recorded run used Lean 4.24.0 and the locked Mathlib revision.

```sh
python -m pip install -r requirements.txt
cd formal
lake exe cache get
lake build SymmetryOrder
cd ..
python check_control.py --lean
python check_appendix_h.py
python editions.py
python control_plot.py --check
node check_control.mjs
python check_control_editions.py
```

**Choosing a check.** With no flag, [check_control.py](check_control.py) checks the source inventory and exact finite examples only. Include `--lean` for elaboration, axiom checks, kernel replay and proof dependencies. With PyMuPDF installed, run `python check_control_editions.py --pdf` to check both supplement PDFs for bookmarks, margins, equation labels and links. Use `python check_appendix_h.py --write` only when intentionally updating the correspondence.

| Starting point | Check | Proof entries |
| --- | --- | --- |
| Read the source | Verify that the same source combines all four arms and that two independent optimizations supply the gains. | [Wiring](Controller.lean#L114) · [Gains](Controller.lean#L221) · [Covariance](Controller.lean#L245) |
| Isolation to local strength | A positive standby cost, response and closed bias control the proper rate. Causal coverage gives finitely many stations. | [Contact](Controller.lean#L306) · [Incoming paths](Capture.lean#L70) · [Common bound](Capture.lean#L308) |
| Spatial limit | Two-sided cuts and dense local probes yield recovery. When both series converge, construct a common-source swapping protocol. | [Criterion](OpticalChain.lean#L223) · [Escape](Throat.lean#L749) · [Control](UniformTube.lean#L290) |
| Actual marker to joint source | Verify transport, preservation of overlap and marker, and calibration of both spectral lines. | [Recorder](Capture.lean#L368) · [Projection](QuantumRecord.lean#L229) · [Equivalence](QuantumRecord.lean#L492) |
| Total including gravity | Check the middle equality of (752) first, then the two outer equalities that use the actual marker. | [Fixed input](Capture.lean#L453) · [Static field](Capture.lean#L466) · [Three axes](Capture.lean#L417) |
| Counterexamples | An unwrapped clock permits merging histories. Local recovery allows divergent integrals. | [Same future](ClockBranch.lean#L558) · [Obstruction](ClockBranch.lean#L577) · [Integrability](ClockAxes.lean#L917) |

**Scope.** [ControlAudit.lean](ControlAudit.lean) replays 773 project modules in an environment preloaded only with upstream dependencies. These are 757 main modules, three previous supplement modules and 13 new ones. The 18,533 declarations include 12,781 theorem constants with auxiliary results. One identical upstream theorem is replayed under a fresh name. The only transitive axioms are `propext`, `Classical.choice` and `Quot.sound`. Do not add repeated replays of the same library.

The [audit](check_control.py) checks 105 roots, 3,909 dependency paths and 1,630 exclusions in 39 groups. It separately requires 121 links from 35 critical results. All 16 deliberate alterations were rejected. The [independent examples](control_cases.py) check 6,282 scalar or matrix entries in 96 groups and distinguish 105 altered predictions in 16 groups. Figures and numerical tests cannot establish the infinite-dimensional results. The kernel cannot give experimental authority to an instrument hypothesis.

**Separate replays.** `python verify.py --check-files --lean` runs the main library and earlier core calculations. It checks the paired main indices and the Appendix H guide. Replaying the controller modules still requires `python check_control.py --lean`. Appendix C counts the main library. Appendix H and the supplement report the expanded coverage separately.

## Appendix G and the three supplement checks

Pages 353–384 present Theorems 188–244, equations (587)–(708) and Figures 38–46. Pages 385–406 give 44 extracts and the 186 proof roots for Appendix G. The main library adds 611 named theorems in 110 modules. It adds 3,344 paths, 1,303 exclusions in 230 groups and 70 external applications. The supplement imports the main library with the same Lean and Mathlib versions.

**From a short-time test to a gravitational reading.** [English text](CHANNEL.en.md) · [PDF](CHANNEL.en.pdf) · [Typst](CHANNEL.en.typ) · [中文](CHANNEL.md) · [Short-step log](CHANNEL.txt)

1. [Test branch amplitudes](ClosedChannel.lean#L1046). The instrument has no probability amplification. Measure the missing probability and the sum of squared distances of the amplitudes from commuting references. If each divided by the step length tends uniformly to zero on compact segments, the [instrument conditions](ClosedChannel.lean#L1077) follow. This is an extra physical assumption even in a universe without an outer boundary.
2. [Transport the unit effect](ClosedChannel.lean#L1155), then [transport squared scores](ClosedChannel.lean#L1193). Bisection and contraction give the exact finite-time identities. [Complex polarization](ClosedChannel.lean#L1246) and [short-step inversion](ClosedChannel.lean#L1174) give a correspondence in both directions. Neither [the history test](ClosedChannel.lean#L1311) nor [the joint gain sum](ClosedChannel.lean#L1291) uses gravitational calibration. There is a separate [criterion for norm-differentiable processes](ClosedChannel.lean#L515).
3. For a distinguishable pair, use the same positive reference for both scans. The [two-scan theorem](ClosedChannel.lean#L1326) combines four settings, local nonnegativity, volume coverage and rigidity. The result is an extended nonnegative real. A real-valued conservation statement requires a finite integral. Compare the [infinite cylinder](formal/SymmetryOrder/Reaction/Counterweight.lean#L51) and the [zero reading on a torus](formal/SymmetryOrder/Reaction/Counterweight.lean#L68).
4. Test the hypotheses with [reciprocal action](ClosedChannel.lean#L1482) and [different actions on equal time spans](ClosedChannel.lean#L1506). Test their limits with the [obstruction for dephasing](ClosedChannel.lean#L1529) and a [sourced round solution](ClosedChannel.lean#L941). The latter tests the weaker requirement of probability preservation for a reduced channel. Its environment lies outside the readout.

Build the main library as described below. Then run from this directory

```sh
python check_lean.py --trace Reaction.Cell.Family.chain
python check_lean.py --trace Reaction.Closed.Orbit.from_information
python check_lean.py --trace Reaction.Coherent.Motion.stationary
python check_lean.py --trace Reaction.Spectrum.Radius.counterexample
python check_channel.py --lean
python check_limit.py --lean
python check_propagation.py --lean
python check_channel_editions.py
python channel_plot.py
node check_channel.mjs
python chain_plot.py
node check_chain.mjs
python propagation_plot.py
node check_propagation.mjs
```

The [supplement checker](check_channel.py) compiles [ClosedChannel.lean](ClosedChannel.lean) with warnings as errors and checks each of 117 axiom reports. [ChannelAudit.lean](ChannelAudit.lean) starts with upstream dependencies only. It replays 15,532 declarations including 10,890 theorem constants across 758 modules. These figures include the main library. Of 401 paths from 22 roots, 356 stay inside the supplement and 45 reach the main library. The audit also checks 69 exclusions in 10 groups and four fault controls. Paths detect specified dependencies. Physical equivalence of hypotheses requires separate review.

Omit `--lean` to check the source inventory and seven groups of 235 exact scalar residuals alone. The [edition check](check_channel_editions.py) uses the Python standard library. Install PyMuPDF and add `--pdf` to verify equation numbers, bookmarks and page links. The [plot script](channel_plot.py) constructs [Figure C1](channel.svg) from the formulas. The [bilingual offline experiment](channel.html) compares two reference errors under dephasing on the same geometry. It also varies directional rates at fixed volume and expansion. The [Node.js test](check_channel.mjs) independently averages six squared directional readings and checks 63 dephasing and 9,216 torus cases with 38,445 scalar comparisons.

### Spatial limits and local propagation

**Supplement pp. 19–32.** Follow the [sharp error](SpatialLimit.lean#L314) to the [spatial criterion](SpatialLimit.lean#L346) and the [gravitational survey](SpatialLimit.lean#L782). Compare the [infinite swap counterexample](SpatialLimit.lean#L1279) with the [best bounded-region scores](Propagation.lean#L1225). The [spatial checker](check_limit.py) adds 126 named theorems. Replay with the short-step file and main library covers 759 modules, 15,874 declarations and 11,119 theorem constants. The audit checks 461 paths from 18 roots, 250 exclusions and six fault controls. A separate calculation checks 55,317 exact residuals. [Log](LIMIT.txt) · [Figure C2](chain.svg) · [Offline test](chain.html) · [42,000 settings and 462,000 comparisons](check_chain.mjs)

**Supplement pp. 33–46.** [Decay in both directions](Propagation.lean#L196), [interchange](Propagation.lean#L867) and [prediction error](Propagation.lean#L1011) assume no integrability of global energy. The [two surveys](Propagation.lean#L686) use volume coverage and a geometric calibration. Check the time hypothesis using the [strength lower bound](Propagation.lean#L1089) and [two schedules on one device](Propagation.lean#L1510). The [propagation checker](check_propagation.py) adds 134 named theorems and verifies all 377 supplement axiom reports. The final replay includes the main library in its 760 project modules, 16,340 declarations and 11,432 theorem constants. It rechecks the two earlier sets of paths and exclusions and checks 639 new paths from 21 roots, 484 exclusions in 23 groups and eleven fault controls. The three replay counts overlap.

The [combined log](PROPAGATION.txt) also gives 14,650 exact residuals and 191 high-precision comparisons. Open the [offline test](propagation.html) to vary the range estimate and see the nonzero distant signal from successively halved angles. [Figure C3](propagation.svg) · [532,628 comparisons and twelve invalid inputs](check_propagation.mjs)

The extensions use the same Lean, Mathlib, SymPy and mpmath dependencies. See commands above to check plots and web experiments. Run `python check_channel_editions.py --pdf` to check 46 pages, 99 numbered equations and 138 proof links per edition.

### 40 routes through Appendix G

| Page | Physical question | Source | Proof paths |
| --- | --- | --- | --- |
| G.2 · 353 | Qubit scores | [`Pauli.contrast`](formal/SymmetryOrder/Reaction/Contrast.lean#L40) | [18](PATHS.txt#L6571) |
| G.3 · 354 | Changing local information | [`Pauli.local_drift`](formal/SymmetryOrder/Reaction/Rate.lean#L62) | [26](PATHS.txt#L6619) |
| G.4 · 354 | Gains with apparatus backreaction | [`partition`](formal/SymmetryOrder/Reaction/Gains.lean#L64) | [23](PATHS.txt#L6703) |
| G.5 · 355 | Five-setting inversion | [`extract`](formal/SymmetryOrder/Reaction/Five.lean#L59) | [16](PATHS.txt#L6754) |
| G.6 · 355 | Testing a stored reference | [`bridge`](formal/SymmetryOrder/Reaction/Bridge.lean#L21) | [21](PATHS.txt#L6832) |
| G.8 · 356 | Zero input and uniqueness | [`Flow.isolated`](formal/SymmetryOrder/Reaction/Flow.lean#L44) | [2](PATHS.txt#L6930) |
| G.10 · 357 | Local solutions with a gravitational constraint | [`Cell.local_solution`](formal/SymmetryOrder/Reaction/Constraint.lean#L63) | [26](PATHS.txt#L6983) |
| G.12 · 358 | Observability of a finite record | [`Cell.iff_test`](formal/SymmetryOrder/Reaction/Rank.lean#L49) | [26](PATHS.txt#L7193) |
| G.15 · 360 | From history to a gravitational total | [`Cell.Family.chain`](formal/SymmetryOrder/Reaction/Pipeline.lean#L44) | [26](PATHS.txt#L7123) |
| G.15 · 360 | Lengths and rates on three axes | [`Cell.Family.law3`](formal/SymmetryOrder/Reaction/Anisotropy.lean#L36) | [26](PATHS.txt#L7316) |
| G.17 · 361 | Power and directional pressures | [`Cell.energyD`](formal/SymmetryOrder/Reaction/Power.lean#L41) | [21](PATHS.txt#L7358) |
| G.19 · 362 | Forecast limits from one copy | [`Cell.Ensemble.minimax`](formal/SymmetryOrder/Reaction/Preparation.lean#L77) | [26](PATHS.txt#L7465) |
| G.22 · 363 | Smooth branches with an active source | [`Release.coupled`](formal/SymmetryOrder/Reaction/Torque.lean#L51) | [26](PATHS.txt#L7519) |
| G.24 · 364 | Limits on faithful causal scores | [`Release.faithful`](formal/SymmetryOrder/Reaction/Obstruction.lean#L29) | [21](PATHS.txt#L7596) |
| G.24 · 364 | Identical pasts and changing optimal scores | [`Release.failure`](formal/SymmetryOrder/Reaction/Obstruction.lean#L45) | [26](PATHS.txt#L7619) |
| G.26 · 365 | Recovering the longitudinal source | [`Closed.Orbit.longitudinal`](formal/SymmetryOrder/Reaction/Orbit.lean#L71) | [26](PATHS.txt#L7851) |
| G.27 · 366 | Round-universe scale law | [`Closed.Orbit.from_information`](formal/SymmetryOrder/Reaction/Closure.lean#L37) | [26](PATHS.txt#L7963) |
| G.28 · 366 | Equal gain sum and radius, different energies | [`Closed.Event.distinct`](formal/SymmetryOrder/Reaction/Pointwise.lean#L80) | [26](PATHS.txt#L7795) |
| G.33 · 369 | Timelike isometry obstruction | [`Pulse.obstruction`](formal/SymmetryOrder/Reaction/Rigid.lean#L39) | [10](PATHS.txt#L8613) |
| G.33 · 369 | Changing pressure with fixed total | [`Pulse.constant`](formal/SymmetryOrder/Reaction/RigidGain.lean#L51) | [26](PATHS.txt#L8681) |
| G.36 · 370 | Measuring stress and geometry correlations | [`Joint.extracted`](formal/SymmetryOrder/Reaction/Six.lean#L73) | [13](PATHS.txt#L8095) |
| G.38 · 371 | Reversibility in the coherent model | [`Coherent.Motion.onto`](formal/SymmetryOrder/Reaction/Defect.lean#L42) | [11](PATHS.txt#L8215) |
| G.39 · 372 | Joint identifiability | [`Coherent.Motion.closed_system`](formal/SymmetryOrder/Reaction/Backwards.lean#L71) | [26](PATHS.txt#L8253) |
| G.40 · 372 | Two scans of a fixed space | [`Coherent.Motion.stationary`](formal/SymmetryOrder/Reaction/Unbroken.lean#L44) | [26](PATHS.txt#L8332) |
| G.42 · 373 | Phase records shared between two bits | [`Kick.complete`](formal/SymmetryOrder/Reaction/Bell.lean#L18) | [26](PATHS.txt#L8402) |
| G.43 · 374 | Finite-sample lower bound | [`Copies.density_bound`](formal/SymmetryOrder/Reaction/Projective.lean#L52) | [25](PATHS.txt#L8523) |
| G.44 · 374 | Gravitational binding | [`Material.binding`](formal/SymmetryOrder/Reaction/Star.lean#L71) | [9](PATHS.txt#L8728) |
| G.46 · 375 | Conserved mass in evolving dust | [`Cloud.internal`](formal/SymmetryOrder/Reaction/CloudLaw.lean#L36) | [26](PATHS.txt#L8813) |
| G.48 · 376 | Weighted observation at infinity | [`Tail.Profile.iff_weighted`](formal/SymmetryOrder/Reaction/TailTest.lean#L38) | [26](PATHS.txt#L8995) |
| G.51 · 378 | Translation and finite additivity | [`Support.cannot_extend`](formal/SymmetryOrder/Reaction/Replication.lean#L42) | [26](PATHS.txt#L9534) |
| G.54 · 379 | Gravity with a nonlinear level curve | [`Spectrum.Path.transport`](formal/SymmetryOrder/Reaction/SpectrumLaw.lean#L33) | [26](PATHS.txt#L9618) |
| G.54 · 379 | Ratio of energies | [`Spectrum.Path.ratio`](formal/SymmetryOrder/Reaction/SpectrumLaw.lean#L47) | [26](PATHS.txt#L9654) |
| G.55 · 380 | Power and virtual work | [`Spectrum.Path.power`](formal/SymmetryOrder/Reaction/SpectrumLaw.lean#L58) | [26](PATHS.txt#L9710) |
| G.55 · 380 | Recovering the spatial field equation | [`Spectrum.Path.einstein`](formal/SymmetryOrder/Reaction/SpectrumField.lean#L46) | [26](PATHS.txt#L9738) |
| G.57 · 381 | Unique motion in a fixed sector | [`Spectrum.Radius.deterministic`](formal/SymmetryOrder/Reaction/RegularPair.lean#L48) | [25](PATHS.txt#L10193) |
| G.58 · 381 | Agreement to all orders | [`Spectrum.Radius.equal_jets`](formal/SymmetryOrder/Reaction/EqualJets.lean#L54) | [18](PATHS.txt#L9910) |
| G.59 · 382 | No energy forecast from visible past alone | [`Spectrum.Radius.no_future_reader`](formal/SymmetryOrder/Reaction/Signals.lean#L39) | [26](PATHS.txt#L10081) |
| G.61 · 383 | Exact observability threshold | [`Spectrum.available`](formal/SymmetryOrder/Reaction/Threshold.lean#L32) | [12](PATHS.txt#L9948) |
| G.62 · 383 | Regular counterexample and three scores | [`Spectrum.Radius.counterexample`](formal/SymmetryOrder/Reaction/RegularPair.lean#L60) | [26](PATHS.txt#L10220) |
| G.63 · 384 | Sharp measurement tolerance | [`Spectrum.threshold_noise`](formal/SymmetryOrder/Reaction/Sensitivity.lean#L41) | [3](PATHS.txt#L10039) |

## Reproducing Appendix F

Pages 284–331 present Theorems 107–187 and equations (401)–(586). Pages 332–352 give 42 extracts and the full list of new roots. The table selects 27 with links to the actual paths for each root. See the [full index](PROOFS.en.md) for the rest. Version 5.2 added 154 library modules, 177 audited roots, 3,114 paths and 943 exclusions in 225 groups.

**Check the two directions separately.** Theorem 111 obtains identification from independent response tests, algebra generation and zero external input. Theorem 114 gives a boundaryless counterexample in the absence of sufficient response control. Theorem 125 uses fixed spatial geometry and a specified volume calibration. For a material ball, inspect the radial and time equations of Theorems 177 and 179 first. Theorem 180 connects the gain receiver to this mass. Theorem 182 tests a stored reference. Inspect the types behind the three entry points below to separate identification, mass calibration and dynamics.

| Section · Page | Check | Lean declaration | Paths |
| --- | --- | --- | --- |
| F.85 · 326 | Full theorem | [`Body.Model.whole`](formal/SymmetryOrder/Intrinsic/Whole.lean#L57) | [53](PATHS.txt#L6015) |
| F.3 · 285 | Nonlinear gains | [`sum`](formal/SymmetryOrder/Intrinsic/Nonlinear.lean#L32) | [15](PATHS.txt#L3266) |
| F.4 · 286 | Rate signs | [`Shift.two`](formal/SymmetryOrder/Intrinsic/Shift.lean#L73) | [24](PATHS.txt#L3315) |
| F.6 · 287 | Propagation | [`Precision.isolated`](formal/SymmetryOrder/Intrinsic/LocalChange.lean#L37) | [6](PATHS.txt#L3069) |
| F.7 · 287 | History states | [`Precision.Device.reference`](formal/SymmetryOrder/Intrinsic/Instant.lean#L138) | [32](PATHS.txt#L3096) |
| F.11 · 289 | Smooth branches | [`Delay.faithful`](formal/SymmetryOrder/Intrinsic/BlindPast.lean#L46) | [15](PATHS.txt#L3172) |
| F.15 · 291 | Port records | [`Exchange.Dilation.criterion`](formal/SymmetryOrder/Intrinsic/Resolved.lean#L79) | [32](PATHS.txt#L3989) |
| F.17 · 292 | Identifiable loss | [`Exchange.Flip.reduced`](formal/SymmetryOrder/Intrinsic/Flip.lean#L67) | [23](PATHS.txt#L3940) |
| F.52 · 310 | Quantum protocol | [`Exchange.Dilation.protocol`](formal/SymmetryOrder/Intrinsic/Protocol.lean#L27) | [46](PATHS.txt#L5526) |
| F.24 · 296 | Static theorem | [`full`](formal/SymmetryOrder/Intrinsic/Complete.lean#L53) | [32](PATHS.txt#L3458) |
| F.22 · 295 | Scan criterion | [`scan_iff`](formal/SymmetryOrder/Intrinsic/Cells.lean#L56) | [3](PATHS.txt#L3448) |
| F.28 · 298 | Directional law | [`pair_signal`](formal/SymmetryOrder/Intrinsic/Principal.lean#L37) | [2](PATHS.txt#L3523) |
| F.30 · 299 | Pressure work | [`Homogeneous.work`](formal/SymmetryOrder/Intrinsic/Work.lean#L33) | [6](PATHS.txt#L3537) |
| F.34 · 301 | Forecasting | [`Torus.record`](formal/SymmetryOrder/Intrinsic/Forecast.lean#L53) | [32](PATHS.txt#L3642) |
| F.59 · 313 | Stellar binding | [`Star.Body.overcounts`](formal/SymmetryOrder/Intrinsic/Binding.lean#L95) | [5](PATHS.txt#L4596) |
| F.63 · 315 | Divergence | [`divergent`](formal/SymmetryOrder/Intrinsic/Cylinder.lean#L55) | [22](PATHS.txt#L4628) |
| F.68 · 318 | Cap errors | [`Balls.Cone.minimax`](formal/SymmetryOrder/Intrinsic/Sky.lean#L60) | [33](PATHS.txt#L4740) |
| F.69 · 318 | Optimal measure | [`Balls.Cone.optimum_iff`](formal/SymmetryOrder/Intrinsic/Rigidity.lean#L86) | [32](PATHS.txt#L4809) |
| F.71 · 319 | Point data | [`Star.Twins.impossible`](formal/SymmetryOrder/Intrinsic/Twins.lean#L42) | [5](PATHS.txt#L5726) |
| F.72 · 320 | Tidal ruler | [`Tidal.exact_mass`](formal/SymmetryOrder/Intrinsic/Tidal.lean#L77) | [10](PATHS.txt#L5588) |
| F.75 · 321 | Vacuum paths | [`Tidal.recovered`](formal/SymmetryOrder/Intrinsic/VacuumScan.lean#L71) | [37](PATHS.txt#L5648) |
| F.82 · 325 | Integrability | [`Body.Line.integrable`](formal/SymmetryOrder/Intrinsic/Layer.lean#L136) | [13](PATHS.txt#L5868) |
| F.84 · 326 | Moving matter | [`Body.Model.conserved`](formal/SymmetryOrder/Intrinsic/SourceMotion.lean#L66) | [20](PATHS.txt#L5993) |
| F.86 · 327 | One gain | [`Radio.one_gain`](formal/SymmetryOrder/Intrinsic/GainMass.lean#L65) | [44](PATHS.txt#L6070) |
| F.87 · 327 | Residual test | [`Radio.reference_test`](formal/SymmetryOrder/Intrinsic/RatioLaw.lean#L63) | [32](PATHS.txt#L6150) |
| F.91 · 329 | Moving dust | [`Dust.observed`](formal/SymmetryOrder/Intrinsic/DustEvery.lean#L51) | [87](PATHS.txt#L6311) |
| F.92 · 330 | Strict exchange | [`Dust.trade`](formal/SymmetryOrder/Intrinsic/DustSignal.lean#L57) | [32](PATHS.txt#L6400) |

After installing dependencies and building the library, run these commands here to inspect static readings, mass with matter and the expanding solution.

~~~sh
python check_lean.py --trace Intrinsic.full
python check_lean.py --trace Intrinsic.Spherical.Body.Model.whole
python check_lean.py --trace Intrinsic.Spherical.Dust.observed
python intrinsic_checks.py
python check_two_sphere.py --lean
python check_scale.py --lean
cd formal
lake build Mathlib.Analysis.CStarAlgebra.Matrix
cd ..
python check_laboratory.py --lean
~~~

The [two-sphere experiment](TWO-SPHERE.en.md) takes two simultaneous symmetry readings without a stored sum. Its [receiver](two_sphere.py) returns compatibility, the current sum, squared mass and an outward enclosure of mass. The [run log](TWO-SPHERE.txt) covers 13 tests and [36 Lean theorems](TwoSphere.lean). They are built separately from the main library and the 221 applications below. Download the [offline plot](two-sphere.html) and run `node check_spheres.mjs` to compare it with Python on 1,296 inputs. A finite sample cannot certify the criterion for all preparations.

[Conservation and scale](SCALE.en.md) applies the invariant criterion to stellar profiles indexed by relative radius. Its [32 Lean proofs](ScaleTest.lean) and [six tests](check_scale.py) have their own [run log](SCALE.txt).

[A qubit reference and a dust ball](LABORATORY.en.md) gives an end-to-end example. It specifies both preparations, a time-dependent device, a static star and the integral and exterior readings for expanding dust. See [24 Lean theorems](Laboratory.lean), [five rational checks](check_laboratory.py) and the [separate log](LABORATORY.txt).

## Checking Appendix E

Version 5.1 gives Theorems 92–106 on pp. 253–270 and proof extracts on pp. 271–283. Start with the [contracting ruler](formal/SymmetryOrder/Kasner/Snapshots.lean#L57) and recovery of the probability law on the marked vacuum family. Compare [ordinary gains](formal/SymmetryOrder/Kasner/Indistinguishable.lean#L35) with [one nonlinear measurement](formal/SymmetryOrder/Kasner/Signals.lean#L57). Equality of reports and equality of histories are different statements.

Follow [pointwise calibration](formal/SymmetryOrder/Kasner/Plane.lean#L64) through [variation over a full period](formal/SymmetryOrder/Kasner/Shape.lean#L77), retaining equal nonzero endpoint masses on each slice. Switch to [parallel tori](formal/SymmetryOrder/Kasner/FlatSweep.lean#L57) in the same spacetime with the same starting mass and local rule. Finally hold the corrugated sweep fixed to inspect [the two-time bounds](formal/SymmetryOrder/Kasner/Bounds.lean#L45) and [a precision limit with all readings](formal/SymmetryOrder/Kasner/WorstCase.lean#L47).

All paths below are relative to this directory. Counts refer to specific dependencies found after replay. Prefix each entry point with `Kasner.`.

| Pages | Result | Entry point | Checked paths |
| --- | --- | --- | --- |
| 253 | Three gains determine the characteristic polynomial | [`Spectrum.characteristic`](formal/SymmetryOrder/Kasner/ThreeGains.lean#L57) | [9](PATHS.txt#L2782) |
| 254 | Orthogonal invariance of the three readings | [`Spectrum.invariant`](formal/SymmetryOrder/Kasner/Rotations.lean#L47) | [4](PATHS.txt#L2793) |
| 254 | Same principal spectrum and different marked sections | [`Spectrum.orientation`](formal/SymmetryOrder/Kasner/Rotations.lean#L55) | [5](PATHS.txt#L2799) |
| 255 | Triaxial vacuum field equations | [`Powers.vacuum`](formal/SymmetryOrder/Kasner/Metric.lean#L45) | [4](PATHS.txt#L2806) |
| 255 | A nonzero section in triaxial vacuum | [`Powers.curved`](formal/SymmetryOrder/Kasner/Metric.lean#L63) | [3](PATHS.txt#L2812) |
| 256 | A contracting ruler and transfer of the reference | [`transfer`](formal/SymmetryOrder/Kasner/Snapshots.lean#L57) | [10](PATHS.txt#L2817) |
| 257 | A cubic invariant in the nonlinear probe | [`Powers.moment`](formal/SymmetryOrder/Kasner/Moments.lean#L58) | [7](PATHS.txt#L2829) |
| 257 | Coincidence of the complete scalar time records | [`coincide`](formal/SymmetryOrder/Kasner/Indistinguishable.lean#L35) | [7](PATHS.txt#L2838) |
| 257 | One nonlinear setting on the marked family | [`single`](formal/SymmetryOrder/Kasner/Signals.lean#L57) | [8](PATHS.txt#L2847) |
| 258 | Unique coverage by periodic graphs | [`Graph.covers`](formal/SymmetryOrder/Kasner/Foliation.lean#L49) | [3](PATHS.txt#L2870) |
| 258 | Area element of a tilted graph | [`Surface.metric`](formal/SymmetryOrder/Kasner/Plane.lean#L32) | [3](PATHS.txt#L2875) |
| 259 | Spacetime curvature on a tilted tangent plane | [`Surface.spatial`](formal/SymmetryOrder/Kasner/Plane.lean#L51) | [1](PATHS.txt#L2880) |
| 259 | Local calibration on the periodic graphs | [`Surface.calibrated`](formal/SymmetryOrder/Kasner/Plane.lean#L64) | [4](PATHS.txt#L2883) |
| 259 | The periodic mass curve from pointwise tests | [`entire`](formal/SymmetryOrder/Kasner/Meter.lean#L42) | [7](PATHS.txt#L2889) |
| 260 | Full-period variation with regular endpoints | [`variation`](formal/SymmetryOrder/Kasner/Shape.lean#L77) | [11](PATHS.txt#L2898) |
| 260 | Positive sweep total in terms of three scales | [`reading`](formal/SymmetryOrder/Kasner/Meter.lean#L58) | [6](PATHS.txt#L2911) |
| 261 | Two regular sweeps in a single triaxial vacuum | [`FlatSweep.distinct`](formal/SymmetryOrder/Kasner/FlatSweep.lean#L57) | [8](PATHS.txt#L3054) |
| 261 | From a single gain to a calibrated sweep at any positive time | [`calibrated_forecast`](formal/SymmetryOrder/Kasner/Recovery.lean#L48) | [11](PATHS.txt#L2857) |
| 262 | Global support inequality for the area function | [`Leaf.tangent`](formal/SymmetryOrder/Kasner/Area.lean#L73) | [6](PATHS.txt#L2919) |
| 263 | Power bounds between two proper times | [`Powers.bound`](formal/SymmetryOrder/Kasner/Bounds.lean#L45) | [10](PATHS.txt#L2927) |
| 263 | Strict decrease of the triaxial vacuum total | [`Powers.decreasing`](formal/SymmetryOrder/Kasner/Bounds.lean#L57) | [6](PATHS.txt#L2939) |
| 264 | Small slopes and the early power law | [`Powers.early_limit`](formal/SymmetryOrder/Kasner/FirstPower.lean#L33) | [8](PATHS.txt#L2947) |
| 264 | Large slopes and the late power law | [`Powers.late_limit`](formal/SymmetryOrder/Kasner/LastPower.lean#L56) | [7](PATHS.txt#L2957) |
| 266 | Unbounded ratios under identical complete scalar records | [`all_times`](formal/SymmetryOrder/Kasner/Indistinguishable.lean#L55) | [10](PATHS.txt#L2966) |
| 266 | No fixed-factor estimator from scalar histories | [`no_factor`](formal/SymmetryOrder/Kasner/Indistinguishable.lean#L44) | [7](PATHS.txt#L2978) |
| 267 | A uniform gain error bound over all settings | [`Noise.uniform`](formal/SymmetryOrder/Kasner/Uniform.lean#L50) | [5](PATHS.txt#L2987) |
| 267 | Relative error obstruction for noisy nonlinear data | [`Noise.indistinguishable`](formal/SymmetryOrder/Kasner/Precision.lean#L54) | [8](PATHS.txt#L2994) |
| 268 | Determinant control of two nonnegative coordinates | [`Noise.controls`](formal/SymmetryOrder/Kasner/Modulus.lean#L79) | [6](PATHS.txt#L3004) |
| 269 | Global absolute error bound using one noisy sample | [`Noise.upper`](formal/SymmetryOrder/Kasner/WorstCase.lean#L37) | [9](PATHS.txt#L3012) |
| 270 | Absolute error floor for every full-record estimator | [`Noise.unavoidable`](formal/SymmetryOrder/Kasner/WorstCase.lean#L47) | [7](PATHS.txt#L3023) |
| 283 | Identification, measurement and evolution in triaxial vacuum | [`full`](formal/SymmetryOrder/Kasner/Conclusion.lean#L26) | [20](PATHS.txt#L3032) |

```sh
python check_lean.py --trace Kasner.full
python check_lean.py --trace Kasner.FlatSweep.distinct
python check_lean.py --trace Kasner.Noise.unavoidable
python kasner_checks.py
```

## Checking Part IV

Version 5.0 adds directions, shear and a hierarchy of internal response bounds on pp. 151–196. Conclusions appear on p. 197. The [previous edition](https://github.com/beiyu252/papers/tree/8c87353e070e00673acd89ac069f5db4dab44b67/symmetry-order) preserves the earlier two-rate analysis.

### Tracing a conclusion to its physical inputs

1. Start with [source-free branching](formal/SymmetryOrder/Directional/ScalarRicci.lean#L38). Keep one scalar potential and compare histories with identical pasts and different futures. Here isolation cannot imply identification. A [more general statement](formal/SymmetryOrder/Directional/NoGo.lean#L26) requires only faithful separation of unequal past records.
2. Inspect the [network inputs](formal/SymmetryOrder/Directional/Histories.lean#L25). Each slice sees the current fields. The fields at all times together generate the history algebra. The next level and outside inputs control local changes. Isolation removes the inputs. The [threshold](formal/SymmetryOrder/Directional/OptimalTime.lean#L32) includes sufficiency and the converse construction. [Density](formal/SymmetryOrder/Directional/Histories.lean#L44) and [state identification](formal/SymmetryOrder/Directional/Histories.lean#L54) are conclusions.
3. The [reading criterion](formal/SymmetryOrder/Directional/Conservation.lean#L49) quantifies over preparations and offsets. A positive reference further needs distinguishable preparations. To check the [rod theorem](formal/SymmetryOrder/Directional/ReadingChain.lean#L81), inspect markings, clock conversion, reference length, local surface geometry and independent gravitational calibration. Use one sweep family across times. Rigidity fixes lengths in every direction.
4. For [gravity with dust and electromagnetism](formal/SymmetryOrder/Directional/Complete.lean#L30), start with the [laboratory inputs](formal/SymmetryOrder/Directional/Laboratory.lean#L21). Full time records separate the labels. Only after the field equations imply orbit uniqueness can we replace those records by one snapshot. Compare the [static realization](formal/SymmetryOrder/Directional/Realization.lean#L38) with the [power test](formal/SymmetryOrder/Directional/PowerMeter.lean#L38). Vanishing power throughout the open interval is equivalent to constancy of the total.
5. [Inversion of a scalar trace](formal/SymmetryOrder/Directional/TemporalMeter.lean#L28) and [failure at order two](formal/SymmetryOrder/Directional/TemporalLimit.lean#L30) use a shared proper clock, zero cosmological constant and a known round slice. The radius is unknown. Both orbits share one preparation pair. The formal version of Theorem 91 returns the inversion identities on each orbit as well.

**Scope.** Kernel checks cover implications, dependencies and selected exclusions. The interpretation of frames, areas and sweep data needs geometric review. Independent [coordinate calculations](directional_checks.py) check components from explicit metrics and differential forms. Global chart assemblies and experimental validation remain separate questions. The quantum results use specified algebras and filters. A universal definition of energy in quantum gravity remains open.

| Pages | Result | Entry point | Checked paths |
| --- | --- | --- | --- |
| 152–153 | Isolated Einstein–scalar branching | [`Branch.isolated_pair`](formal/SymmetryOrder/Directional/ScalarRicci.lean#L38) | [14](PATHS.txt#L2038) |
| 154–156 | Sharp threshold for closed subalgebras | [`Response.real_test`](formal/SymmetryOrder/Directional/OptimalTime.lean#L32) | [13](PATHS.txt#L2087) |
| 157 | Generating the full history in isolation | [`Response.Network.full`](formal/SymmetryOrder/Directional/Histories.lean#L44) | [5](PATHS.txt#L2102) |
| 158 | Quantum evolution with local coupling bounds | [`Response.Spin.tomography`](formal/SymmetryOrder/Directional/Quantum.lean#L61) | [5](PATHS.txt#L2116) |
| 160–162 | Expansion and shear in the two gains | [`Axes.shear_gain`](formal/SymmetryOrder/Directional/Gains.lean#L40) | [4](PATHS.txt#L2159) |
| 163 | Seven settings with a reference | [`Axes.seven`](formal/SymmetryOrder/Directional/Gains.lean#L66) | [3](PATHS.txt#L2180) |
| 164 | Sharp calibrated error bound | [`Axes.sharp`](formal/SymmetryOrder/Directional/Noise.lean#L32) | [4](PATHS.txt#L2204) |
| 165–166 | Isolation, conserved gains and the total | [`Survey.closed_system`](formal/SymmetryOrder/Directional/Total.lean#L60) | [15](PATHS.txt#L2240) |
| 166–167 | Measured lengths to whole-sweep energy | [`Survey.from_rods`](formal/SymmetryOrder/Directional/ReadingChain.lean#L81) | [16](PATHS.txt#L2354) |
| 169–170 | Attainable quantum interval | [`Filtered.Twin.exact_range`](formal/SymmetryOrder/Directional/SharpInterval.lean#L49) | [5](PATHS.txt#L2311) |
| 171–172 | Filtered quantum measurements to the total | [`Filtered.chain`](formal/SymmetryOrder/Directional/QuantumChain.lean#L38) | [10](PATHS.txt#L2342) |
| 173–174 | Two totals on a single round three-sphere | [`Hopf.two_totals`](formal/SymmetryOrder/Directional/PathChoice.lean#L39) | [5](PATHS.txt#L2381) |
| 175–177 | Closed vacuum measurement chain | [`Berger.Ensemble.chain`](formal/SymmetryOrder/Directional/VacuumMeter.lean#L27) | [18](PATHS.txt#L2411) |
| 178–179 | No bounded-factor scalar prediction | [`Taub.no_factor`](formal/SymmetryOrder/Directional/Unbounded.lean#L31) | [8](PATHS.txt#L2455) |
| 180 | Zero and cusp in a nonflat vacuum | [`Taub.crossing`](formal/SymmetryOrder/Directional/Crossing.lean#L52) | [10](PATHS.txt#L2571) |
| 181–182 | Physical equations to evolution equations | [`Berger.Matter.Path.reduce`](formal/SymmetryOrder/Directional/Physical.lean#L41) | [9](PATHS.txt#L2472) |
| 183 | Shear, electromagnetic field and total change | [`Berger.Matter.Path.forecast`](formal/SymmetryOrder/Directional/MatterTransport.lean#L81) | [6](PATHS.txt#L2500) |
| 184 | Full chain for matter and gravity | [`Berger.Matter.Laboratory.full`](formal/SymmetryOrder/Directional/Complete.lean#L30) | [21](PATHS.txt#L2515) |
| 185–186 | Static closed universe with evolving fields | [`Berger.Matter.Standing.realized`](formal/SymmetryOrder/Directional/Realization.lean#L38) | [16](PATHS.txt#L2553) |
| 187 | One reference with finite and divergent totals | [`Outer.compare`](formal/SymmetryOrder/Directional/EndsPair.lean#L41) | [12](PATHS.txt#L2598) |
| 189 | Constancy of the complete instrument | [`Berger.Matter.Laboratory.power_test`](formal/SymmetryOrder/Directional/PowerMeter.lean#L38) | [13](PATHS.txt#L2628) |
| 190–191 | Conserved contrast and arbitrarily nearby change | [`Berger.Ensemble.drift`](formal/SymmetryOrder/Directional/VacuumDrift.lean#L52) | [10](PATHS.txt#L2668) |
| 191 | Moving vacuum pair on a common population | [`Taub.two_histories`](formal/SymmetryOrder/Directional/MovingPair.lean#L46) | [11](PATHS.txt#L2688) |
| 192–194 | One scalar time series through to the total | [`Berger.Trace.timed`](formal/SymmetryOrder/Directional/TemporalMeter.lean#L28) | [14](PATHS.txt#L2728) |
| 195–196 | Sharp temporal order on the same physical pair | [`Taub.optimal`](formal/SymmetryOrder/Directional/TemporalLimit.lean#L30) | [18](PATHS.txt#L2762) |

With the dependencies installed, run any command below from this directory. Each command replays the full library. For inspection alone use [the archive](PATHS.txt) or the [interactive guide](proof-map.html).

```sh
python check_lean.py --trace Directional.Response.Network.full
python check_lean.py --trace Directional.Survey.from_rods
python check_lean.py --trace Directional.Berger.Matter.Laboratory.full
python check_lean.py --trace Directional.Berger.Matter.Laboratory.power_test
python check_lean.py --trace Directional.Berger.Trace.timed
python check_lean.py --trace Directional.Taub.optimal
```

## Checking Part III

Start with the two prediction problems. Normal strain fixes the reflection. Their optimal gains add to a pooled gain at one time. For conservation, test whether the slice distinguishes states of the full history algebra. This criterion mentions neither energy nor a translation group. Preservation relative to the full history is stronger than equality between two equally incomplete slices.

Next check the distinguishable pair, calibration and sweep assumptions in the statements. A nonzero contrast supplies a reference. Independent local tests set the mass scale. Holding all spatial lengths fixed then preserves the calibrated variation and its infimum over a fixed family. The quantum application specifies the operators, filters and independent copies. No hypothesis here guarantees finite mass at every open end or identifies a unique choice of total for every theory.

| Pages | What to inspect | Lean declaration | Paths |
| --- | --- | --- | --- |
| 65–72 | Independent optimizations for reflection and residuals | [`Experiment.characterize`](formal/SymmetryOrder/Rate/Readings.lean#L76) | [4](PATHS.txt#L1236) |
| 73–80 | Patch mixing, flat tests and normalization | [`Directions.Tests.unique`](formal/SymmetryOrder/Rate/Directions.lean#L142) | [9](PATHS.txt#L1344) |
| 81–84 | From a positive reference and rigidity to the sweep total | [`whole`](formal/SymmetryOrder/Rate/Bridge.lean#L53) | [28](PATHS.txt#L1367) |
| 88–93 | Two visits in one solution at a fixed sweep | [`Shape.counterexample`](formal/SymmetryOrder/Rate/Solution.lean#L52) | [24](PATHS.txt#L1468) |
| 97–102 | Quantum directional tests and fixed geometry | [`QShape.conservation`](formal/SymmetryOrder/Rate/QuantumHistory.lean#L75) | [14](PATHS.txt#L1557) |
| 103–107 | Identifiability on the full history state space | [`Tomography.cstar_iff`](formal/SymmetryOrder/Rate/CStarScope.lean#L31) | [10](PATHS.txt#L1604) |
| 103–107 | A sufficient condition using successive layers | [`Tomography.Propagation.conserve`](formal/SymmetryOrder/Rate/Propagation.lean#L59) | [5](PATHS.txt#L1616) |
| 108 | Identifiability to static totals | [`Tomography.stationary`](formal/SymmetryOrder/Rate/Physical.lean#L46) | [23](PATHS.txt#L1630) |
| 108 | Variation under a general deformation | [`Tomography.evolution`](formal/SymmetryOrder/Rate/Physical.lean#L56) | [11](PATHS.txt#L1655) |
| 108 | Static total in the quantum branch | [`Tomography.quantum_fixed`](formal/SymmetryOrder/Rate/Physical.lean#L75) | [12](PATHS.txt#L1668) |
| 109–113 | Classical homotheties | [`Stretch.spatial`](formal/SymmetryOrder/Rate/TwoScales.lean#L33) | [14](PATHS.txt#L1692) |
| 109–113 | Quantum homotheties | [`Stretch.quantum`](formal/SymmetryOrder/Rate/TwoScales.lean#L47) | [15](PATHS.txt#L1708) |
| 109–113 | Exceptional speed and unbounded ends | [`Stretch.exceptional`](formal/SymmetryOrder/Rate/FiniteSpeeds.lean#L78) | [4](PATHS.txt#L1728) |
| 114–116 | Random arcs and a separator area bound | [`Ripple.sampled_bound`](formal/SymmetryOrder/Rate/ArcTest.lean#L80) | [10](PATHS.txt#L1749) |
| 117–121 | Strict separation for the infima | [`Shape.Lens.Scans.counterexample`](formal/SymmetryOrder/Rate/Separated.lean#L72) | [20](PATHS.txt#L1794) |
| 122 | Recovering the gap using directions and a reference | [`Shape.Lens.Scans.gap_from_gains`](formal/SymmetryOrder/Rate/Minimized.lean#L65) | [19](PATHS.txt#L1816) |
| 123–125, 135 | Two rates | [`Sharp.Family.two_speed`](formal/SymmetryOrder/Rate/OptimalPair.lean#L65) | [14](PATHS.txt#L1907) |
| 126–127 | Height moments | [`Sharp.Sampling.even`](formal/SymmetryOrder/Rate/Deficit.lean#L81) | [10](PATHS.txt#L1837) |
| 128–130 | Tangent planes | [`Sharp.Rates.compare`](formal/SymmetryOrder/Rate/FaceBound.lean#L76) | [5](PATHS.txt#L1866) |
| 131–132 | Volume bias | [`Sharp.Sampling.bias_bound`](formal/SymmetryOrder/Rate/VolumeBias.lean#L52) | [8](PATHS.txt#L1849) |
| 133 | Separators | [`Sharp.separator`](formal/SymmetryOrder/Rate/SharpLeaf.lean#L74) | [12](PATHS.txt#L1873) |
| 134–135 | Attainment | [`Sharp.Family.Axes.costs`](formal/SymmetryOrder/Rate/OptimalPair.lean#L47) | [10](PATHS.txt#L1895) |
| 136 | Exact gap | [`Sharp.optimized_gap`](formal/SymmetryOrder/Rate/ExactVisits.lean#L68) | [9](PATHS.txt#L1923) |
| 137 | Volume-history error | [`Sharp.minimax`](formal/SymmetryOrder/Rate/ExactVisits.lean#L74) | [5](PATHS.txt#L1934) |
| 138–140 | Two rods | [`Sharp.physical`](formal/SymmetryOrder/Rate/TwoRods.lean#L50) | [16](PATHS.txt#L1952) |
| 141–142 | Sharp stability | [`Sharp.Stability.optimal`](formal/SymmetryOrder/Rate/SharpConstant.lean#L35) | [8](PATHS.txt#L2019) |
| 143 | Gain error | [`Sharp.Stability.normalized`](formal/SymmetryOrder/Rate/SharpConstant.lean#L77) | [7](PATHS.txt#L2029) |
| 144–146 | Four-visit solution | [`Sharp.Rod.fields`](formal/SymmetryOrder/Rate/SingleSignal.lean#L71) | [11](PATHS.txt#L1970) |
| 147 | Signals and totals | [`Sharp.Rod.table`](formal/SymmetryOrder/Rate/VisitTable.lean#L40) | [9](PATHS.txt#L1983) |
| 148 | One-rod floor | [`Sharp.Rod.obstruction`](formal/SymmetryOrder/Rate/SingleSignal.lean#L80) | [15](PATHS.txt#L1994) |
| 149 | Optimal orientation | [`Sharp.Rod.attains`](formal/SymmetryOrder/Rate/SingleSignal.lean#L55) | [6](PATHS.txt#L2011) |

From `verification`, inspect one route at a time. The first follows the static proof. The second checks the counterexample after optimization. The last command recomputes the coordinate identities independently.

```sh
python check_lean.py --trace Rate.Tomography.stationary
python check_lean.py --trace Rate.Shape.Lens.Scans.counterexample
python rate_checks.py
python check_lean.py --trace Rate.Shape.Sharp.Family.two_speed
python check_lean.py --trace Rate.Shape.Sharp.physical
python check_lean.py --trace Rate.Shape.Sharp.Rod.obstruction
```

The [audit](PATHS.txt) lists the paths after kernel replay. The [symbolic report](RATE.txt) also tests all 16 mixed Einstein components and the four matter equations in the sheared chart. Lean uses explicit hypotheses for geometric inputs. The manuscript supplies the geometric interpretation, including the tube coordinates and the change of variables.

Sections 48–53 have three separately checkable arguments.

1. Weighted height moments of a smooth volume bisection control the volume bias of an auxiliary map. A lower bound on integrated curvature follows. Two explicit sweeps attain it. This step uses no prediction conservation.
2. Two rod gains are decoded with a common early reference. The rates enter the geometric optimum already obtained. The sharp stability coefficient applies to squared rates. The gain estimate needs an additional conversion factor.
3. Fix one orientation, then compute four events in one closed history. Check the field equations, repeated readings and error bound. The construction may change with direction. Attainment is proved separately.

The [symbolic check](sharp_checks.py) covers area and volume Jacobians, mass curves, the secant identity, four visits and the optimum coefficient. Lean proves integral bounds for abstract sweep data. The continuous manifold realization, rotation averages and area change of variables are supplied by the article.

## Checking Part II

Start with the measurement assumptions on pages 36–42, then pages 48, 56 and 59. Appendices B.4–B.5 reproduce the static and moving proofs. The paper uses fixed revisions of the [source](https://github.com/beiyu252/papers/commit/d39af03d54c07c7d1863c5fee811ed8c6d101dab) and [run records](https://github.com/beiyu252/papers/commit/7679352dd210395ced713d586c1d1c4ba0f6acf9).

| Question | Entry point | Inputs to inspect |
| --- | --- | --- |
| Are both terms defined independently? | [`best_residual`](formal/SymmetryOrder/Prediction/Risk.lean#L70) → [`decompose`](formal/SymmetryOrder/Prediction/Risk.lean#L113) · [scales](PATHS.txt#L620) | Signed means, second moments, cross moments and the subgroup of invariant scores. Neither optimum need be attained. |
| Closed quantum evolution | [`quantum`](formal/SymmetryOrder/Prediction/States.lean#L121) · [paths](PATHS.txt#L626) | Unitary transport of both preparations, possibly different for every pair of epochs. The [fixed-reference test](PATHS.txt#L646) also requires a same-dimension completely positive trace-preserving channel. |
| Gravity and matter | [`histories`](formal/SymmetryOrder/Prediction/Histories.lean#L22) · [classical](PATHS.txt#L634) · [joint](PATHS.txt#L641) | Preparation measures on physical solutions and measurable equivalences to complete records. Reversibility needs physical support. General well-posedness of the Einstein equations is outside this formalization. |
| Static energy | [`fixed_prediction`](formal/SymmetryOrder/Gravity/PredictionEnergy.lean#L124) · [22 paths](PATHS.txt#L663) | Cluster data, common proper radial labels and fixed squared radius. Equality of energies is a conclusion. |
| Spatial ends and fixed surfaces | [`infinite_prediction`](formal/SymmetryOrder/Gravity/PredictionExamples.lean#L40) · [`family`](formal/SymmetryOrder/Gravity/SurfaceScale.lean#L35) · [divergence](PATHS.txt#L687) | An integral bounded without the scale factor allows infinite energy. Fixed families require regular collars, specified measures and meaningful derivatives. |
| Deformation | [`measured_end`](formal/SymmetryOrder/Gravity/Deformation.lean#L115) · [two settings](PATHS.txt#L702) · [nonspherical dilation](PATHS.txt#L729) | Stored reference geometry, current stretches and their derivatives. The criterion for a second outer limit starts from a finite first limit. |
| Collisionless bounds | [`particles_to_gravity`](formal/SymmetryOrder/Gravity/GasFromTracks.lean#L43) · [21 paths](PATHS.txt#L745) | Particle matching and weights, the mass shell, the time geodesic equation and the normal field constraint at both epochs. |
| Closed counterexample | [`counterexample`](formal/SymmetryOrder/Gravity/ObservedCycle.lean#L50) · [25 paths](PATHS.txt#L776) · [sharp error](PATHS.txt#L809) | Conserved labels have arbitrary type. All current intrinsic distances and the expansion sign agree at both events. |
| Calibration limits | [`static_choice`](formal/SymmetryOrder/Gravity/TidalChoice.lean#L140) · [pressure test](PATHS.txt#L693) | Two local curvature readings agree at zero radial pressure. The mixed peak tests ambiguity of extension. |

### The order of inference in Theorem 10

1. Positive radii with fixed square on a neighbourhood give the same radius function and spatial derivatives. [`same_planes`](formal/SymmetryOrder/Gravity/PredictionEnergy.lean#L61) and [`fixed_trials`](formal/SymmetryOrder/Gravity/PredictionEnergy.lean#L82) establish equivalence of experiments.
2. [`predict`](formal/SymmetryOrder/Gravity/PredictionEnergy.lean#L89) obtains equality of local totals using two-way simulation and the two optimizations. [`accumulate`](formal/SymmetryOrder/Gravity/PredictionEnergy.lean#L55) identifies the decoded integral with the original spatial signal separately at each epoch. [`sum_of_information`](formal/SymmetryOrder/Gravity/PredictionEnergy.lean#L93) then connects epochs.
3. [`information_energy`](formal/SymmetryOrder/Gravity/PredictionEnergy.lean#L110) invokes the metric theorem of §15 to obtain the instrument limit and the energy including binding. [`finite_prediction`](formal/SymmetryOrder/Gravity/PredictionExamples.lean#L29) gives a finite positive realization. Existence of a real report, the positivity criterion and divergence are checked separately.

The audit checks selected reverse dependencies. For example, `sameTotals` cannot refer to the energy, conservation of the accumulated signal or a tail bound. The particle experiment and normal constraint cannot invoke the final mass prediction. The scalar-field solution cannot invoke the mass gap or pressure-work theorem. These tests detect specified dependencies. Identifying a quantity with an absolute physical energy would still require independent physical grounds.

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

## New proofs in Appendix D

- **One observable.** For a finite-group unitary representation, the [swap protocols](formal/SymmetryOrder/Quantum/Swap.lean#L67) recover purity and the invariant term. Subtraction gives the residual. The [reconstruction criterion](formal/SymmetryOrder/Quantum/Swap.lean#L93) applies to arbitrary maps on attained readings.
- **Different preparations.** In fixed units at the same Newton constant, the [sparse tail test](formal/SymmetryOrder/Gravity/ScaleLaw.lean#L92) detects proportionality between two finite reports and their lengths. Both logarithmic integrals agree in [similar clusters](formal/SymmetryOrder/Gravity/ScaleLaw.lean#L114). [Fixed-probe agreement](formal/SymmetryOrder/Gravity/ScaleLaw.lean#L64) forces unit dilation for a positive finite report.
- **Moving slices.** The [unique connection](formal/SymmetryOrder/Gravity/Separated.lean#L129) and [field tensor](formal/SymmetryOrder/Gravity/Separated.lean#L238) are derived from $-N^2dt^2+X^2dx^2+Y^2f^2d\Omega^2$. The first three coefficients depend only on time and $f$ only on the radial coordinate. [Sphere-mass recovery](formal/SymmetryOrder/Gravity/LocalRecovery.lean#L80) uses the two local responses before integration, two signs, areal radius and angular expansion.
- **Physical size.** The [end balance](formal/SymmetryOrder/Gravity/LocalRecovery.lean#L88) integrates at finite radius before taking the spatial limit. In a common proper time the [dilation test](formal/SymmetryOrder/Gravity/DilationEnd.lean#L58) fixes the speed criterion. With finite nearby limits, the [two null directions](formal/SymmetryOrder/Gravity/DilationEnd.lean#L287) give opposite bounds on the same end mass. The [moving examples](formal/SymmetryOrder/Gravity/DilationExamples.lean#L113) test which hypotheses can hold together.
- **Counterexamples.** See the [expanding circle metric](formal/SymmetryOrder/Gravity/DynamicExamples.lean#L49), [simultaneous growth](formal/SymmetryOrder/Gravity/GrowingCircle.lean#L146), [two closed solutions at equal radius](formal/SymmetryOrder/Gravity/ExpandingExamples.lean#L24) and [zero readings in flat radiation](formal/SymmetryOrder/Gravity/ExpandingExamples.lean#L110). The field equation proofs use regular charts. Global smooth gluing at polar coordinate singularities, the interpretation as an isolated whole and the physical choice of a total remain separate issues.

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

### Trace a proof

Download the [bilingual proof guide](proof-map.html). Start with Theorem 180 for conservation with matter or Theorem 125 for static readings. Its 110 topics and search work offline. Underlined links open pinned sources on GitHub.

Paths displays 8,412 requested paths from 608 roots in [PATHS.txt](PATHS.txt). Exclusions displays the 660 checked groups from [Audit.lean](formal/Audit.lean), containing 3,312 entries including repeats across groups. Excluding a name cannot rule out an equivalent premise. Check the physical annotations against the paper and declaration types.

In this directory with Python 3.10 or later run `python proof_map.py --check` to compare the reader with the archive. Run `python proof_map.py` to regenerate it. Both commands process stored records. The Lean commands above perform the actual kernel replay and dependency traversal.

### Offline experiments

Download [explore.html](explore.html) and open it locally. The first eight bilingual experiments cover a qubit swap, finite-scale cluster estimates, moving ends, closed slices, the four-outcome experiment, particle bounds, two events on one history and the pressure calibration test. In “One history”, reverse the epochs to reverse the mass gap. In “Static pressure”, vary the clock at a fixed station. Experiments 9–12 show the signed rate, shear, the exceptional speed at an unbounded end and filter order. Experiment 13 compares two-rod inversion with the geometric total. Experiment 14 compares two pairs of visits with a single fixed rod. The shear experiment now gives exact gaps for the original axis and optimization with both axes. Experiments 15–20 test isolation, the response threshold, gains, noise, quantum ambiguity and noncompact tails. Experiments 21–26 cover two sweeps, static geometry with evolving fields, a vacuum cusp, opposite shears, radius recovery and time derivatives. Experiments 27–30 compare linear and nonlinear tensor settings, two families of tori, power bounds and finite precision in triaxial vacuum. Cases 31–42 cover branching histories, survey weights, a static closed space, stars, caps and expanding dust.

The page uses double precision and its own Simpson rule on log radius. It checks against Appendix A.1 and simple exact cases at an absolute tolerance of 10⁻¹⁰ when opened. The result appears under *Methods and assumptions*. These numerical illustrations are separate from the proofs, the 30 main check groups and the 126 regression tests. The tolerance applies to the selected values only. It provides no error bound for an entire plot.

Optionally use Node.js to run [`node check_explore.mjs`](check_explore.mjs) on the numerical model for cases 27–30. This checks 76,000 positive settings, 1,900 rejected inversions at the ordinary setting, 2,005 time samples and 4,550 pairs under noise. Maximum discrepancies refer to this grid only. The new cases add two sets of 2,121 parameter combinations and 12 independent quadratures.

### 221 applications of the public library

[Applications.lean](Applications.lean) imports the built `SymmetryOrder` library. The first three checks use the same metric input type and instrument predicate as the article.

- [Fixed-space conclusion](Applications.lean#L24) starts from fixed spatial lengths, a bounded scaled tail at the reference time and a nonzero reading at one positive scale. It derives the conservation premise and then a unique positive real report common to all times, finite proper and binding integrals, their difference and the scale limit of Section 15.3.
- [Two directions of the sampling criterion](Applications.lean#L44) show that two real reports agree exactly when the scaled discrepancy tends to zero along the specified sequence of scales tending to infinity, as in Section 15.5.
- [Why the scale factor matters](Applications.lean#L60) uses the metric of Eq. (28) to refute a universal inference. Fixed space, positive density, conservation and a uniform bound on the unscaled sum at all scales do not guarantee a common real report.
- [Similar preparations](Applications.lean#L76) scale a single positive report and check rigidity if the fixed-probe tails also agree.
- [Two equal radii](Applications.lean#L88) rule out reconstructing a specified sphere mass from the radius and two intrinsic spectra in both closed solutions.
- [Conservation at an end](Applications.lean#L103) tests the zero limit of cumulative boundary contributions using signed local measurements.
- [Finite limit and scale speed](Applications.lean#L112) tests existence at a second time, given only an initial mass limit.
- [Expanding vacuum](Applications.lean#L128) verifies both null inequalities, zero mass on every regular sphere and vanishing Einstein tensor, with unit scale speed.
- [Growing positive limit](Applications.lean#L152) verifies increasing finite mass at the same speed when the radial inequality fails.
- [Predictive totals and finite energy](Applications.lean#L169)
- [Bounded readings with infinite mass](Applications.lean#L177)
- [Three-state criterion](Applications.lean#L184)
- [Rigid nonspherical surfaces](Applications.lean#L192)
- [Varying two-cap reading on one history](Applications.lean#L201)
- [Particle bounds for both caps](Applications.lean#L211)
- [Pressure and extensions](Applications.lean#L218)
- [Testing all preparations](Applications.lean#L230)
- [Weak perturbations](Applications.lean#L234)
- [Patch tests to a static total](Applications.lean#L248)
- [One-sided change bound](Applications.lean#L255)
- [Complementary spin readings](Applications.lean#L261)
- [Dependence on the sweep](Applications.lean#L268)
- [Shear gap for a fixed sweep](Applications.lean#L271)
- [Matter equations and the energy condition](Applications.lean#L279)
- [History-state identifiability](Applications.lean#L298)
- [Worst pair of preparations](Applications.lean#L301)
- [Deriving a positive reference](Applications.lean#L308)
- [History states to static conservation](Applications.lean#L312)
- [Classical rescaling](Applications.lean#L322)
- [Quantum rescaling](Applications.lean#L332)
- [Exceptional speed at an unbounded end](Applications.lean#L352)
- [Order of filtering](Applications.lean#L358)
- [Area bound from random arcs](Applications.lean#L371)
- [Separation after optimization](Applications.lean#L375)
- [Error floor for volume forecasts](Applications.lean#L379)
- [Directional readings and the infimum](Applications.lean#L385)
- [Height moments at equality](Applications.lean#L404)
- [Equal volume after the map](Applications.lean#L409)
- [Comparison on a cut](Applications.lean#L414)
- [Costs of the two axes](Applications.lean#L418)
- [Exact values at two visits](Applications.lean#L426)
- [Error with the full volume record](Applications.lean#L431)
- [Two rods on contraction](Applications.lean#L438)
- [One-rod obstruction](Applications.lean#L452)
- [Best single orientation](Applications.lean#L460)
- [Perturbation across branches](Applications.lean#L465)
- [Best stability coefficient](Applications.lean#L470)
- [Gain stability](Applications.lean#L477)
- [Linear response and recovery](Applications.lean#L490)
- [Geometric budget failure](Applications.lean#L494)
- [Finite-time tolerance](Applications.lean#L506)
- [Delayed release](Applications.lean#L512)
- [Pure shear gains](Applications.lean#L519)
- [Six-setting collision](Applications.lean#L527)
- [An extra reference measurement](Applications.lean#L532)
- [Error saturation](Applications.lean#L537)
- [Oblique cofactor projection](Applications.lean#L544)
- [Two identical operator combinations](Applications.lean#L556)
- [Quantum interval endpoints](Applications.lean#L565)
- [Error floor for every estimator](Applications.lean#L571)
- [Radius bound in general states](Applications.lean#L579)
- [Ninefold vacuum gap](Applications.lean#L593)
- [Failure of a tenfold guarantee](Applications.lean#L598)
- [Two static sweeps](Applications.lean#L603)
- [Transport at zero shear](Applications.lean#L609)
- [No static lengths without dust in the model](Applications.lean#L613)
- [Evolving electromagnetic field](Applications.lean#L631)
- [Finite static total](Applications.lean#L641)
- [Cusp in curved vacuum](Applications.lean#L649)
- [Single-radius identification](Applications.lean#L656)
- [Common reference with divergence](Applications.lean#L660)
- [No vacuum plateau](Applications.lean#L675)
- [Power at zero shear](Applications.lean#L680)
- [Criterion on measured totals](Applications.lean#L684)
- [Recovering an unknown radius](Applications.lean#L691)
- [Two third-order inversions](Applications.lean#L697)
- [A thousandfold gap](Applications.lean#L703)
- [A determinant from three gains](Applications.lean#L715)
- [Sectional readings four and zero](Applications.lean#L721)
- [Product of the three scales](Applications.lean#L728)
- [Coverage over a period](Applications.lean#L734)
- [A nonzero endpoint mass](Applications.lean#L738)
- [Strict comparison at two times](Applications.lean#L743)
- [Early exponent and coefficient](Applications.lean#L748)
- [Over a hundredfold at unit time](Applications.lean#L758)
- [Zero total for parallel tori](Applications.lean#L765)
- [Equality of all ordinary records](Applications.lean#L775)
- [Forecast at time three with one additional measurement](Applications.lean#L778)
- [Failure of a factor of one hundred](Applications.lean#L782)
- [A ten-thousandfold gap at any positive error tolerance](Applications.lean#L787)
- [Absolute error with one measurement](Applications.lean#L794)
- [Error floor using all settings](Applications.lean#L800)

### The 59 new external applications

- Agreement through all past orders · [`all_orders`](Applications.lean#L815) · [`no_jet_forecast`](Applications.lean#L818) · [`late_geometry`](Applications.lean#L822) · [`broken_reference`](Applications.lean#L827)
- Shifted tensors and rank-one rates · [`arbitrary_bias`](Applications.lean#L836) · [`minus_reflection`](Applications.lean#L839) · [`rank_one_recovered`](Applications.lean#L844) · [`chosen_bias`](Applications.lean#L851)
- Calibration, cylinders and surveys · [`meter_scale`](Applications.lean#L855) · [`strict_bias`](Applications.lean#L861) · [`total_on_zero`](Applications.lean#L864) · [`two_cylinders`](Applications.lean#L868) · [`graph_shorter`](Applications.lean#L874)
- Stars, the exterior and shell contributions · [`star_outer`](Applications.lean#L881) · [`core_lower`](Applications.lean#L886) · [`no_added_energy`](Applications.lean#L891) · [`same_infinity`](Applications.lean#L895) · [`radial_reversal`](Applications.lean#L899) · [`nonnegative_shell`](Applications.lean#L903)
- Caps and error bounds · [`cap_optimum`](Applications.lean#L908) · [`reject_quarter`](Applications.lean#L912) · [`new_vacuum`](Applications.lean#L919) · [`sharp_limit`](Applications.lean#L925)
- Operators, quantum outputs and lower bounds · [`unbiased_radius`](Applications.lean#L930) · [`actual_flat`](Applications.lean#L936) · [`spin_signal`](Applications.lean#L939) · [`qubit_eighth`](Applications.lean#L943) · [`ports_only`](Applications.lean#L952) · [`operator_check`](Applications.lean#L954) · [`lost_quarter`](Applications.lean#L959) · [`two_arms`](Applications.lean#L964) · [`sharp_floor`](Applications.lean#L967) · [`floor_everywhere`](Applications.lean#L973)
- Static rulers and finite settings · [`remote_flat_iff`](Applications.lean#L977) · [`no_finite_report`](Applications.lean#L983) · [`flat_universal`](Applications.lean#L987) · [`static_diagnosis`](Applications.lean#L996) · [`steps64`](Applications.lean#L1002) · [`unbiased_steps`](Applications.lean#L1006)
- Closed loops, transformations and local inversion · [`admissible_control`](Applications.lean#L1009) · [`closed_loop`](Applications.lean#L1012) · [`boost_handshake`](Applications.lean#L1021) · [`point_only_fails`](Applications.lean#L1028) · [`eightfold`](Applications.lean#L1033) · [`remote_unbounded`](Applications.lean#L1042)
- Local controls and limits · [`adaptive_tail`](Applications.lean#L1047) · [`moving_bias`](Applications.lean#L1050) · [`sharp_corner`](Applications.lean#L1054) · [`two_intervals`](Applications.lean#L1060) · [`center_unique`](Applications.lean#L1069) · [`same_mean`](Applications.lean#L1075) · [`no_tail_bound`](Applications.lean#L1086)
- Mass outside matter · [`measured_outer`](Applications.lean#L1091) · [`some_source`](Applications.lean#L1096) · [`varies_inside`](Applications.lean#L1101)
- Exact dust solution · [`dust_positive`](Applications.lean#L1107) · [`net_normalized`](Applications.lean#L1110) · [`rate_signs`](Applications.lean#L1115) · [`two_dust_times`](Applications.lean#L1120)

**70 applications for Appendix G**

- Spin and stress · [`reaction_jump`](Applications.lean#L1130) · [`moving_inside`](Applications.lean#L1135) · [`response_zero`](Applications.lean#L1141) · [`estimate_both`](Applications.lean#L1147) · [`change_stress_only`](Applications.lean#L1154)
- History and forecasting · [`axes_sufficient`](Applications.lean#L1161) · [`no_geometry_test`](Applications.lean#L1164) · [`zero_precession`](Applications.lean#L1169) · [`separated_slopes`](Applications.lean#L1174) · [`same_ensemble`](Applications.lean#L1180) · [`reference_does_not_fix_branch`](Applications.lean#L1185)
- Operator correlations and finite samples · [`first_cost`](Applications.lean#L1193) · [`shift_slope`](Applications.lean#L1196) · [`entangled_change`](Applications.lean#L1201) · [`positive_jordan_record`](Applications.lean#L1207) · [`copies_needed`](Applications.lean#L1212) · [`attains_four`](Applications.lean#L1218)
- Coherent port and energy · [`invertible_amplitude`](Applications.lean#L1236) · [`restore_joint`](Applications.lean#L1240) · [`complete_access`](Applications.lean#L1244) · [`stress_present`](Applications.lean#L1248) · [`lack_of_commutation`](Applications.lean#L1254) · [`two_readings`](Applications.lean#L1259) · [`gravitational_units`](Applications.lean#L1272)
- Scale and speed on a closed universe · [`two_ratios`](Applications.lean#L1278) · [`unit_reference`](Applications.lean#L1282) · [`model_positive`](Applications.lean#L1286) · [`at_rest_once`](Applications.lean#L1289) · [`noise_invariant`](Applications.lean#L1293) · [`round_work`](Applications.lean#L1298) · [`same_information`](Applications.lean#L1303) · [`different_backgrounds`](Applications.lean#L1309)
- Rigid space and varying pressure · [`phase_at_start`](Applications.lean#L1320) · [`time_dependent`](Applications.lean#L1323) · [`invariant_slope`](Applications.lean#L1326) · [`restless`](Applications.lean#L1333) · [`fixed_volume`](Applications.lean#L1336)
- Compact body and binding · [`small_body`](Applications.lean#L1340) · [`small_G`](Applications.lean#L1344) · [`weighed`](Applications.lean#L1346) · [`deficit_detected`](Applications.lean#L1351) · [`binding_amount`](Applications.lean#L1356) · [`spin_prepared`](Applications.lean#L1367)
- Dust cloud and infinity · [`first_slice`](Applications.lean#L1369) · [`cloud_initial`](Applications.lean#L1371) · [`cloud_conservation`](Applications.lean#L1375) · [`external_reception`](Applications.lean#L1379) · [`thin_and_thick`](Applications.lean#L1388) · [`decay_only`](Applications.lean#L1393)
- Noncompact rigid space · [`uniform_device`](Applications.lean#L1403) · [`measured_cylinder`](Applications.lean#L1408) · [`uniform_flat_read`](Applications.lean#L1412) · [`no_finite_cylinder`](Applications.lean#L1419) · [`additive_cylinder`](Applications.lean#L1426)
- Strain-dependent levels · [`laboratory_law`](Applications.lean#L1436) · [`laboratory_cycle`](Applications.lean#L1442) · [`levels_visible`](Applications.lean#L1447) · [`levels_hidden`](Applications.lean#L1450) · [`gate_closed`](Applications.lean#L1453) · [`spin_removal`](Applications.lean#L1456)
- Resolution · [`exact_gate`](Applications.lean#L1459) · [`gate_margin`](Applications.lean#L1463) · [`midpoint_ambiguity`](Applications.lean#L1467) · [`near_failure`](Applications.lean#L1471)
- Visible history and sector labels · [`same_high_order`](Applications.lean#L1476) · [`restricted_start`](Applications.lean#L1479) · [`joint_start`](Applications.lean#L1483) · [`restricted_later`](Applications.lean#L1487) · [`changed_total`](Applications.lean#L1491) · [`cannot_forecast`](Applications.lean#L1495)

Both `python check_lean.py` and `python verify.py --check-files --lean` separately compile these applications and check all 221 names and their `#print axioms` outputs. These tests are outside the 757 modules and 15,221 replayed library declarations. The [run log](RESULTS.txt) lists them separately.

### Kernel replay and axioms

The [entry module](formal/SymmetryOrder.lean) imports all branches. The [driver](check_lean.py) compares the actual Lean import graph to the entire `formal/SymmetryOrder/` source tree. It rejects omitted files, treats warnings as errors and returns a nonzero exit status on failure.

[Audit.lean](formal/Audit.lean) reads project `.olean` files as data. In an environment containing only the external dependencies, it calls `Lean.Environment.replay` and checks the presence of every project declaration after replay. This uses Lean's own kernel and the pinned Mathlib library. There is no second independent kernel or new proof of Mathlib.

- Local axioms and `unsafe` or `partial` declarations fail the audit. Transitive dependencies of proofs and definitions may use only `propext`, `Classical.choice` and `Quot.sound`. Any `sorryAx` fails the check.
- Generated auxiliary theorems can share a name across imports. The auditor requires identical theorem records, including type and proof. When the same record already exists upstream, the local proof is replayed under a fresh name. A separate check rejects distinct internal names that collide after private names are converted to their public spelling.
- The audit follows types and proof terms from 608 principal declarations, checks 8,412 required paths and runs 660 separation checks. For example, the conservation premise must be independent of total energy, the common instrument limit and the tail bound. The metric theorem must be independent of the fixed-space proof. Gyroscope records cannot invoke the derived spin ratio or energy formula. These tests detect specific dependencies. Assessing the definitions and physical assumptions still requires reading the statements. The audit also checks that each sign proof omits the other sign proof and that the examples use neither as a premise. The audit also checks that the decoding formula omits the target total, the field equations omit the optimum and attainment omits the single-rod lower bound.
- The main library run covers 757 project modules and 15,221 declarations. The 10,659 theorem constants include compiler-generated auxiliary lemmas. The index has 2,219 entries citing 3,457 distinct declarations. The owner, name and line of every cited declaration are checked. These counts are not a count of independent scientific results.
- The [edition checker](editions.py) compares the [Chinese](PROOFS.md) and [English](PROOFS.en.md) proof indices row by row. It compares 4,477 inline and 1,106 displayed mathematical expressions in the two Markdown manuscripts. Each paper has 1,520 citations to 1,310 distinct Lean locations. All 205 code extracts must match their source lines. Counts in Appendix C are checked against live output. These checks cannot establish equivalence of translations. The checker separately verifies the signs in the table on page 249. The event speeds, mass gap, two-cap difference and sharp error are recomputed with rational arithmetic to detect identical transcription mistakes in both languages. Additional tests check the squared-speed criterion, directional decoder, compression coefficients and distinction between an exact difference and a lower bound. The checker covers the mathematical source through (877) and compares the Typst digests for all 877 numbered equations. Negative tests change coefficients, branches and signs.

### Inspecting dependencies

In `verification` request paths after kernel replay. See the [complete trace](PATHS.txt) or jump to the [metric theorem](PATHS.txt#L897), [gyroscope experiment](PATHS.txt#L843) or [sparse sampling](PATHS.txt#L814). The default shows the 20 paths for the metric theorem. The gyroscope theorem and the unsplit signal proof each have 18 paths. The sparse-scale theorem has 13. Select `--trace all` to print every path.
Appendix D paths include the [size test](PATHS.txt#L1074), [end balance](PATHS.txt#L1127), [dilation speed](PATHS.txt#L1148), [opposite bounds](PATHS.txt#L1153), [explicit profiles](PATHS.txt#L1171), [vacuum](PATHS.txt#L1186), [equal radii](PATHS.txt#L1202) and [flat radiation](PATHS.txt#L1218).

```sh
python check_lean.py --trace
python check_lean.py --trace Radial.EinsteinInput.gyroscope_energy
python check_lean.py --trace Radial.Operational.from_signal
python check_lean.py --trace Radial.EinsteinInput.sampled_energy
```

An arrow leads from a declaration to a project declaration that it uses. The auditor finds a shortest path by breadth-first search and checks each edge. Intermediate nodes may be definitions or generated helpers. Read the types and quantifiers in the linked source for the full mathematical meaning.

### Regression tests

Run `python -m unittest` in `verification` for 122 regular tests. The four kernel tests are opt-in. The suite detects missing modules, omitted entries, wrong lines, unexpected axioms, changed formulas, misquoted Lean code and mismatched appendix values or statistics. After building the project, run all 126 tests from `formal`.

```sh
lake env python ../test_check_lean.py --kernel
```

The [test program](test_check_lean.py) compiles temporary examples containing a local axiom, an unsafe definition, an unfinished proof and a pair of private names that collide. The same auditor must reject each for the expected reason. These examples stay outside the formal project. See the [test run](TESTS.txt).

## From supplied readings to a prescribed sweep

The [receiver](readout.py) takes an earlier pair of raw gains and later measurements. No history label, starting mass or target energy is an input. After installing the dependencies and building the library, run these commands here. See the [separate report](READOUT.txt).

```sh
python check_readout.py --lean
python readout.py --pair 1/4 1/4 hopf 1/2 3/7 3/7 3/7 3/7 3/7 3/7 --geometry 1 1/2 1
python readout.py --pair 1/4 1/4 kasner 1715/5694 --setting 1 1 1 --target 3 --G 1
python readout.py --pair 1/4 1/4 kasner 0.301194 --setting 1 1 1 --target 1 --G 1 --error 0.000001
```

The earlier sum supplies the positive reference $i$. In the examples the preparations are perfectly distinguishable, so $i=1/2$. An earlier setting with $D=1$ supplies the indicated pair. The program checks numerical ranges. Transport requires Theorem 61. The input alone cannot verify isolation, completeness of the fields, local calibration or the solution family.

1. **Fixed spatial lengths.** Line two uses Theorem 84 with $a=1,b=1/2,G=1$. Supply the raw symmetry gain at zero offset, then the six positive unit offsets in the $12^+,12^-,23^+,23^-,31^+,31^-$ order of (242). Equations (250) and (244) give $K=0$ exactly. Equation (286) gives central mass $\pi^{3/2}/64$ and Hopf variation $\pi^{3/2}/32$. A vanishing rate at one event is instantaneous. The fixed-scale solution on the whole interval gives conservation.
2. **Forecast in triaxial vacuum.** The settings in line three are $t,L,\lambda$. One raw gain gives $-pqr=36/343$. Inversion gives $u=2$. Advance the three scales and rates to time 3. Equation (375) gives about 0.166017290001531331 for the corrugated sweep. Parallel tori give zero. Offline experiment 27 displays gains divided by $i$, whereas the command takes the original gain.
3. **Precision and rejection.** Line four gives a rounded reading with absolute tolerance on the raw symmetry gain. This option applies to the unit setting and target of Theorem 105. Intersect the error interval with the exact range and take the midpoint. Contact only at an excluded endpoint is rejected. Rational bisection encloses the opposite of the negative root. Subsequent square roots, powers and area integrals are approximate. The bound from Theorem 105 applies before numerical error and rounding.

`tensor` takes the same seven gains as `hopf` without `--geometry` and returns only local tensor data, mean and squared shear norm. For `hopf` use the central torus area radius and the horizontal, horizontal, fibre principal frame. Each of the seven inputs may be a fraction or `a,b` for $a+b\sqrt5$. Decimals are exact fractions here. Seven rounded readings can fail the equality test. The `kasner` mode requires ordered axes, positive times, positive probe length, a positive nonlinear coefficient and a specified gravitational calibration. Extremely close to a boundary the receiver reports a numerical limitation if 2,048 bisections do not reach its relative resolution.

**Scope.** [Readout.lean](Readout.lean) is a separate client with 20 real-arithmetic theorems and axiom checks. Its 10 [Python tests](check_readout.py) include an off-diagonal tensor, signs, endpoints and all nine values on p. 265. Both groups are separate from the 757 library modules, 221 external applications and 126 regression tests. The Lean results do not certify the Python interpreter, floating-point implementation or numerical quadrature error.

[Consistency of seven gains](Readout.lean#L53) · [Hopf sweep](Readout.lean#L73) · [Static example](Readout.lean#L85) · [Determinant range on the ordered sector](Readout.lean#L163) · [Bisection enclosure](Readout.lean#L186) · [Range of the added measurement](Readout.lean#L251) · [From a reading to calibrated variation](Readout.lean#L280) · [Triaxial example](Readout.lean#L297) · [Feasible midpoint and error](Readout.lean#L328)

## Independent algebra and numerical checks

By default `python verify.py` runs algebra and numerical checks. With `--check-files` it also verifies the [hashes](paper.sha256) of 68 files covering three formats per language and 62 shared figures, reads nine printed values in Appendix A and nine more in E.13 in each language and checks formulas, proof links and code extracts. Duplicate values count once. Use `--lean` to invoke Lean. Once Python dependencies are installed, the algebra and numerical checks can run offline. Text files use LF line endings.

Nine supplements run in separate processes with independent group and scalar counts. With `--check-files`, the driver compares the reports line by line, checks Appendix C and rebuilds [Figures 6–8](prediction_plots.py), [Figures 9–15](rate_plots.py), [Figures 16–18](sharp_plots.py), [Figures 19–27](directional_plots.py), [Figure 28](size_plot.py), [Figures 29–31](kasner_plots.py), [Figures 32–37](intrinsic_plots.py) and [Figures 38–46](reaction_plots.py) from the formulas for a bytewise comparison.

| Material | Check |
| --- | --- |
| Eqs. (1)–(10) | Group averaging, response, derivatives, majorization by summation by parts, rational identities and channel examples |
| Eqs. (11)–(16) and (32) | Commutators and Gram matrices for concrete complex Kraus matrices, two analytic limits of a nonunitary family and polarization |
| Eqs. (17)–(23) and (29)–(31) | Connection, curvature and Einstein tensor with time-dependent lapse, local spin, tidal probes, constrained matter in a closed space and alternative totals |
| Eqs. (24)–(28) | Kernel constants, algebraic remainders, derivatives and asymptotic terms of explicit profiles |
| Appendix A | Two grids for finite-cluster estimates, two changes of variable for the noncompact tail and exact error limits |
| [Original questions](review_checks.py) | [11 groups, 90 exact residuals](REVIEW.txt) including swap, dilation and three concrete metrics |
| [Moving metrics](moving_checks.py) | [9 groups, 80 exact residuals](MOVING.txt) including all 16 mixed Einstein components from a general separated metric, pressure work, flux, both null directions, a family of moving ends and flat radiation |
| [Part II](prediction_checks.py) | [13 groups, 86 exact residuals](PREDICTION.txt) for dual optimizations, noncommuting preparations, surface motion, redshift, the scalar solution and pressure calibration |
| [Part III](rate_checks.py) | [32 groups, 194 exact residuals](RATE.txt) covering rate experiments, geometry, matter equations, forecasting errors, filtering and sweep optimization |
| [Two rates](sharp_checks.py) | [27 groups, 130 exact residuals](SHARP.txt) for separators, curvature comparison, inversion errors and the single-rod optimum |
| [Part IV](directional_checks.py) | [36 groups, 341 exact residuals](DIRECTIONAL.txt) for branching, shear, quantum bounds, surface contractions, coupled field equations and inversion of proper-time data |
| [Appendix E](kasner_checks.py) | [15 groups, 96 exact residuals](KASNER.txt) on curvature, spectra, endpoints, powers and precision, plus 9 quadrature comparisons |
| [Appendix F](intrinsic_checks.py) | [39 groups, 520 exact residuals](INTRINSIC.txt) plus 34 numerical comparisons at 70 digits with scaled tolerance 10⁻⁴⁰ |
| [Appendix G](reaction_checks.py) | [37 groups, 481 exact residuals](REACTION.txt) plus 57 numerical comparisons at 75 digits with scaled tolerance 10⁻⁴⁰ |

Appendix E uses 46 decimal digits of working precision. Integrate (371) against the area element, then evaluate (375) independently using complete elliptic integrals. The nine comparisons use a relative tolerance of $10^{-34}$. A separate check reads the log and tests rounding on p. 265. The limits, power bounds and order of the estimation error have Lean proofs.

Appendix A uses 42 decimal digits of working precision. The two finite-cluster grids are compared at an absolute tolerance of $10^{-18}$, the logarithmic integrals at $10^{-24}$. Printed values retain ten decimal places with half a final digit allowed. Agreement between computations supplies no rigorous quadrature error enclosure.

The [recorded run](RESULTS.txt) contains 30 groups with 181 exact scalar residuals, 56 assertions and 21 numerical comparisons. Lean does not certify plots, decimal rounding, the suitability of real instruments or the stability of matter models. The geometric proofs use the stated charts, orthonormal frames and tensor conventions. Field equations, measurement protocols, matter restrictions and locality of observation procedures have the precise meanings given in the paper and source.
