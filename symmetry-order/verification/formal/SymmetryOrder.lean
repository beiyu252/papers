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

/-!
# Symmetry–order conservation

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

After building, `lake env lean --run Audit.lean` replays all local declarations
and checks the union of their transitive axiom dependencies.
-/
