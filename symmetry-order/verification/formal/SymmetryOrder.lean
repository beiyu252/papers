import SymmetryOrder.Gravity.Deformation
import SymmetryOrder.Gravity.ObservedCycle
import SymmetryOrder.Gravity.SurfaceMotion
import SymmetryOrder.Gravity.TidalChoice
import SymmetryOrder.Prediction.Joint
import SymmetryOrder.Prediction.Levels
import SymmetryOrder.Prediction.Projection
import SymmetryOrder.Prediction.ThreeStates
import SymmetryOrder.Gravity.DilationExamples
import SymmetryOrder.Gravity.ExpandingExamples
import SymmetryOrder.Gravity.FiniteObserver
import SymmetryOrder.Gravity.KillingEquation
import SymmetryOrder.Gravity.SampledScales
import SymmetryOrder.Gravity.ScaleLaw
import SymmetryOrder.Gravity.Sign
import SymmetryOrder.Gravity.SpikesLimit
import SymmetryOrder.Gravity.SpinExamples
import SymmetryOrder.Gravity.Superlevel
import SymmetryOrder.Gravity.TimedOrbit
import SymmetryOrder.Quantum.DensityExamples
import SymmetryOrder.Quantum.ExtensionProof
import SymmetryOrder.Quantum.FunctionalCalculus
import SymmetryOrder.Quantum.HaarSignal
import SymmetryOrder.Quantum.MomentDerivative
import SymmetryOrder.Quantum.Swap
import SymmetryOrder.Quantum.Tests
import SymmetryOrder.Quantum.Transport
import SymmetryOrder.Rate.Bridge
import SymmetryOrder.Rate.Contrast
import SymmetryOrder.Rate.Domain
import SymmetryOrder.Rate.Ends
import SymmetryOrder.Rate.Euler
import SymmetryOrder.Rate.Prediction
import SymmetryOrder.Rate.QuantumHistory
import SymmetryOrder.Rate.QuantumSurface
import SymmetryOrder.Rate.Solution
import SymmetryOrder.Rate.Sparse
import SymmetryOrder.Rate.Sweeps
import SymmetryOrder.Rate.CapArea
import SymmetryOrder.Rate.FiniteSpeeds
import SymmetryOrder.Rate.FlatCut
import SymmetryOrder.Rate.Ordering
import SymmetryOrder.Rate.Propagation
import SymmetryOrder.Rate.TwoScales
import SymmetryOrder.Rate.Minimized
import SymmetryOrder.Rate.ExactVisits
import SymmetryOrder.Rate.TwoRods
import SymmetryOrder.Rate.SingleSignal
import SymmetryOrder.Rate.SharpConstant
import SymmetryOrder.Directional.Calibration
import SymmetryOrder.Directional.Coframe
import SymmetryOrder.Directional.Crossing
import SymmetryOrder.Directional.EinsteinModel
import SymmetryOrder.Directional.EndsPair
import SymmetryOrder.Directional.MinimumTaps
import SymmetryOrder.Directional.Noise
import SymmetryOrder.Directional.Objectivity
import SymmetryOrder.Directional.Optimal
import SymmetryOrder.Directional.OptimalTime
import SymmetryOrder.Directional.PathChoice
import SymmetryOrder.Directional.PowerMeter
import SymmetryOrder.Directional.QuantumChain
import SymmetryOrder.Directional.ReadingChain
import SymmetryOrder.Directional.Realization
import SymmetryOrder.Directional.Revisit
import SymmetryOrder.Directional.ScalarRicci
import SymmetryOrder.Directional.SharpInterval
import SymmetryOrder.Directional.TemporalLimit
import SymmetryOrder.Kasner.Conclusion
import SymmetryOrder.Kasner.FlatSweep
import SymmetryOrder.Kasner.Rotations
import SymmetryOrder.Kasner.WorstCase
import SymmetryOrder.Intrinsic.Accuracy
import SymmetryOrder.Intrinsic.Adaptive
import SymmetryOrder.Intrinsic.Binding
import SymmetryOrder.Intrinsic.BlindPast
import SymmetryOrder.Intrinsic.ClosedClock
import SymmetryOrder.Intrinsic.Corrugated
import SymmetryOrder.Intrinsic.Distant
import SymmetryOrder.Intrinsic.DustSignal
import SymmetryOrder.Intrinsic.EightCaps
import SymmetryOrder.Intrinsic.Endpoints
import SymmetryOrder.Intrinsic.Flip
import SymmetryOrder.Intrinsic.Forecast
import SymmetryOrder.Intrinsic.MeanLength
import SymmetryOrder.Intrinsic.Mixing
import SymmetryOrder.Intrinsic.Phase
import SymmetryOrder.Intrinsic.PriceBand
import SymmetryOrder.Intrinsic.Protocol
import SymmetryOrder.Intrinsic.RatioLaw
import SymmetryOrder.Intrinsic.Rigidity
import SymmetryOrder.Intrinsic.Sharp
import SymmetryOrder.Intrinsic.Shell
import SymmetryOrder.Intrinsic.SliceCost
import SymmetryOrder.Intrinsic.Slopes
import SymmetryOrder.Intrinsic.Variation
import SymmetryOrder.Intrinsic.Work
import SymmetryOrder.Reaction.Anisotropy
import SymmetryOrder.Reaction.Bell
import SymmetryOrder.Reaction.Correlated
import SymmetryOrder.Reaction.Drift
import SymmetryOrder.Reaction.Extremes
import SymmetryOrder.Reaction.Obstruction
import SymmetryOrder.Reaction.Pointwise
import SymmetryOrder.Reaction.Preparation
import SymmetryOrder.Reaction.Projective
import SymmetryOrder.Reaction.QuantumScan
import SymmetryOrder.Reaction.RegularPair
import SymmetryOrder.Reaction.Replication
import SymmetryOrder.Reaction.RigidGain
import SymmetryOrder.Reaction.Space
import SymmetryOrder.Reaction.Star
import SymmetryOrder.Reaction.Unbroken
import SymmetryOrder.Reaction.Work

/-!
# Symmetry–order conservation

For the predictive definition in Part II start with
`Prediction.Trial.split`, `Prediction.State.transport`,
`Prediction.Classical.histories` and `Prediction.MatrixStates.criterion`.
The calibrated bridge to binding energy is `Radial.EinsteinInput.fixed_prediction`.
The general surface results are `Radial.Surface.family`,
`Radial.Surface.Tracked.mass_law` and `Radial.Surface.Reference.end_iff`.
For nonuniform spherical deformations see `Radial.Rods.Motion.measured_end`.
Read `Radial.Kinetic.Gas.particles_to_gravity` with
`Radial.ScalarCycle.counterexample` and `Radial.Closed.World.static_choice`.
The three results use different hypotheses. None postulates conservation
of gravitational energy or a timelike isometry.


Start with `SymmetryOrder.Radial.EinsteinInput.gravitational_energy` for
the metric-level calculation and `Radial.EinsteinInput.gyroscope_energy`
for the full-orbit measurement. See `Radial.EinsteinInput.sampled_energy`
for sparse scales and `sampled_stability` for the sharp error estimate. `Radial.Operational.conservation_theorem`
collects the four measurement routes.
`Operational.law_of_fixed` supplies its premise in the static case. `Radial.energy_obstructions`
assembles the noncompact, vacuum and closed counterexamples.
For the operator proof in arbitrary Hilbert dimension, start with
`Density.density_theorem` and `Density.HS.haar_signal` for its Haar average.
The quantum equivalence and stability results
are `Kraus.theorem2` and `Kraus.theorem3`. See `../PROOFS.md` for the full cross-reference.

In Appendix D, start with `Kraus.Swap.readings`, `factor_iff`,
`Radial.EinsteinInput.proportional_iff`, `Radial.LocalRecovery.balance`,
`Radial.DilationEnd.scale_iff` and `Radial.DilationEnd.vanishing`.
For the signs on a moving end, see `Radial.DilationEnd.Example.family`.
The expanding examples are `Radial.GrowingCircle.counterexample`,
`Radial.Friedmann.comparison` and `Radial.FlatRadiation.counterexample`.

In Part III, start with the Rate namespace. The conservation argument is
in Slice.full, Link.transport and quantum_graph. Standard.unique calibrates
one cut independently. Survey.static works directly with readouts, and
from_information identifies the result on a specified sweep. See also
Shape.counterexample, Shape.material_equation, Shape.repair, forecast,
gate, operator_limit and calibrated_copy.

For the formulation in terms of distinguishability see
Tomography.minimax, Tomography.cstar_iff and Tomography.Propagation.conserve.
The complete implication from the history-state test, including the
derived positive reference, is in Tomography.stationary, Tomography.evolution,
Tomography.quantum_fixed and Tomography.quantum_change. For shape-preserving
scale changes see Stretch.spatial, Stretch.quantum, Stretch.third and
Stretch.exceptional. The geometric inputs to Ripple.optimal are stated
separately from the proof of the scalar limit and selection arguments.

The estimate on random arcs is in Ripple.Arc.estimate. For the
counterexample after optimizing over sweeps see Shape.Lens.Scans.bounds,
Shape.Lens.Scans.counterexample and Shape.Lens.Scans.gap_from_gains.

The sharp two-speed law is Shape.Sharp.Family.two_speed. To trace its
lower bound see Sampling.even, Sampling.bias_bound and separator in
the same namespace. For the measurements on a round visit see physical.
The one-rod error floor and its realization on four visits are in
Rod.obstruction and Rod.attains. Stability.optimal gives the sharp
constant in squared variables. The original pair is evaluated in
optimized_gap and minimax.

Part IV studies Directional. Begin with Branch.isolated_pair and
Response.all_orders for the role of the dynamics. Network.full and
Quadratic.full in Response establish generation by a slice.
For the static and evolving measurement chains see Survey.from_rods
and Filtered.chain. Axes.seven, Axes.eighth, Filtered.Twin.minimum and
Filtered.Twin.minimax quantify the resources and uncertainties.

For explicit gravitational models see Berger.Ensemble.chain,
Berger.Matter.Laboratory.full and Berger.Matter.Standing.realized.
For limitations read Taub.no_factor, Taub.crossing and Hopf.two_totals.
They cover exact vacuum pairs, a nonflat zero and the effect of
changing the scan class on one geometry.

For an exact power criterion with matter see Laboratory.power_test
in Berger.Matter. Berger.Output.maximum, Berger.Ensemble.drift and
Taub.two_histories concern moving vacuum solutions. In proper time,
Berger.Trace.timed and Taub.optimal recover the radius, both rates
and the calibrated total at a round event from one scalar channel.

Appendix E studies triaxial vacuum on a marked torus. In Kasner,
all_times gives identical scalar histories and unbounded ratios,
no_factor excludes every fixed-factor predictor, and full combines
the ruler, preparation, nonlinear measurement and spatial variation.
Noise.indistinguishable gives the uniform finite-precision obstruction.
Noise.upper and Noise.unavoidable match absolute error rates at one.
FlatSweep.distinct compares regular sweeps in the very same slice.
For a general tensor see Spectrum.characteristic and
Spectrum.orientation. The latter keeps the target plane fixed.

Appendix F uses the spatial curvature block and all minors of
the directional rate tensor. Start at Intrinsic.full. For a quantum
geometry see Intrinsic.Operator.full and Intrinsic.Exchange.Dilation.full.
The latter derives recovery from measured outgoing intensities.
Intrinsic.Exchange.Dilation.protocol also eliminates spectral input
at every finite stage by two nested polynomials.
Exchange.Dilation.one_standard relates the same tests to a finite
physical comparator on just one fixed geometry. Transfer.infinite
exhibits a distinct cause of divergent reports on infinite volume.
Precision.sharp tests uniqueness in a phase space, while the
Einstein–scalar example Delay.obstruction defeats even the full
smooth past. The two calibration objectives are separated by the
compact sphere bound and by the interior and exterior of a star.
Spherical.Tidal.recovered combines identification, differentiation
of the signed angular signal and arbitrary probability surveys of a
connected vacuum. Star.Twins.impossible excludes point-only rules.
Star.Distant.failure and Star.Box.minimax distinguish two noise models.
Spherical.Body.Model.whole treats compact material sources on an
unbounded radial domain. Spherical.Radio.one_gain and
Spherical.Radio.reference_test isolate the use of conservation.
For explicit time-dependent dust see Spherical.Dust.observed,
Spherical.Dust.trade and Spherical.Dust.recovered.
These results concern specified detectors, surfaces and slices.

Appendix G includes the reaction of the readout apparatus.
The following names are relative to SymmetryOrder.Reaction.
Start with partition, extract and bridge. For an arbitrary
differentiable coherent propagator with a closed port see
Coherent.Motion.closed_system and Coherent.Motion.stationary.
Cell.iff_test characterizes a geometric record of an interacting
torus. Cell.Family.chain, Cell.energyD and Cell.Ensemble.minimax
separate a directional balance from a claim about preparations.
Release.faithful concerns a different obstruction, a smooth
branching solution with a shared past and an active source.
Spectrum.Path.transport proves a more general scale law in
the round case. Spectrum.Radius.counterexample separates
full-sector access and the laboratory algebra of a smooth
two-sector apparatus. Spectrum.threshold and Spectrum.loss
give exact and noisy observability conditions.
In closed universes see Closed.Orbit and Pulse.obstruction,
Pulse.prediction and Pulse.constant. For binding see Material.measured.
Contrast the compact cloud with the test at infinity in Tail.
Support.whole and Support.balanced contrast two rigid examples.
Support.cannot_extend uses only finite additivity on slabs, translations
and monotonicity. These calibrations are model dependent.

After building, `lake env lean --run Audit.lean` replays all local declarations
and checks the union of their transitive axiom dependencies.
-/
