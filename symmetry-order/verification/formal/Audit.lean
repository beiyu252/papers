import Lean.Replay
import Lean.Util.CollectAxioms
import Lean.Util.Path

/-!
# Replay the project in the Lean kernel and audit its axioms

This file deliberately does not import the project's environment.
The only preloaded declarations for replay come from upstream dependencies.
Local .olean files are read as *data*. Project declarations are replayed into
that fresh environment, including private results and generated auxiliaries.
-/

open Lean

namespace Audit

def localModule (n : Name) : Bool := (`SymmetryOrder).isPrefixOf n

structure Corpus where
  modules : NameSet := {}
  upstream : NameSet := {}
  decls : Std.HashMap Name ConstantInfo := {}
  owners : Std.HashMap Name Name := {}

/-- Follow the actual import graph, starting at the sole project root. -/
def readCorpus : IO Corpus := do
  let mut work := #[`SymmetryOrder]
  let mut c : Corpus := {}
  while !work.isEmpty do
    let mod := work.back!
    work := work.pop
    if c.modules.contains mod then continue
    let (data, _) ← readModuleData (← findOLean mod)
    if data.isModule then
      throw <| IO.userError s!"Unexpected split module data in {mod}"
    c := { c with modules := c.modules.insert mod }
    for i in data.imports do
      if localModule i.module then
        work := work.push i.module
      else
        c := { c with upstream := c.upstream.insert i.module }
    for ci in data.constants do
      if ci.isUnsafe || ci.isPartial then
        throw <| IO.userError s!"Uncheckable declaration {ci.name} in {mod}"
      if let .axiomInfo _ := ci then
        throw <| IO.userError s!"Project axiom {ci.name} in {mod}"
      -- Lean may realize exactly the same equational lemma on parallel
      -- import branches. Accept only identical theorem records.
      if let some previous := c.decls[ci.name]? then
        match previous, ci with
        | .thmInfo old, .thmInfo fresh =>
          if old != fresh then throw <| IO.userError s!"Conflicting theorem {ci.name} in {mod}"
        | _, _ => throw <| IO.userError s!"Duplicate declaration {ci.name} in {mod}"
        continue
      c := { c with decls := c.decls.insert ci.name ci, owners := c.owners.insert ci.name mod }
  if c.decls.isEmpty then throw <| IO.userError "Empty corpus"
  return c

/-- The state is shared so a large Mathlib lemma is traversed only once. -/
def transitiveAxioms (env : Environment) (ns : Array Name) : Array Name :=
  let pass : CollectAxioms.M Unit := ns.forM CollectAxioms.collect
  ((pass.run env).run {}).2.axioms

/-- Traverse project references in proof terms and their types. These checks
guard against accidentally replacing an end-to-end proof with a conditional
one during maintenance. They do not interpret physical assumptions. -/
def closure (c : Corpus) (root : Name) : IO (Std.HashMap Name Name) := do
  unless c.decls.contains root do throw <| IO.userError s!"No such declaration: {root}"
  -- Breadth first. Retain one shortest proof-term path to each dependency.
  let mut seen : Std.HashMap Name Name := {(root, root)}
  let mut work := #[root]
  let mut head := 0
  while head < work.size do
    let n := work[head]!
    head := head + 1
    for d in c.decls[n]!.getUsedConstantsAsSet do
      if c.decls.contains d && !seen.contains d then
        seen := seen.insert d n
        work := work.push d
  return seen

def pathTo (c : Corpus) (seen : Std.HashMap Name Name) (root target : Name) :
    IO (List String) := do
  let mut here := target
  let mut path := [target.toString]
  while here != root do
    let some parent := seen[here]? | throw <| IO.userError s!"No path to {here}"
    unless c.decls[parent]!.getUsedConstantsAsSet.contains here do
      throw <| IO.userError s!"Broken dependency path: {parent} -> {here}"
    if path.length >= seen.size then throw <| IO.userError "Cyclic dependency path"
    path := parent.toString :: path
    here := parent
  return path

def checkLinks (c : Corpus) (details : Bool) (root : Name) (required : Array Name) : IO Unit := do
  let some (.thmInfo _) := c.decls[root]? | throw <| IO.userError s!"No such theorem: {root}"
  let seen ← closure c root
  for n in required do
    let some (.thmInfo _) := c.decls[n]? | throw <| IO.userError s!"No such theorem: {n}"
    unless seen.contains n do throw <| IO.userError s!"Proof link missing: {root} -> {n}"
    let path ← pathTo c seen root n
    if details then IO.println ("PATH " ++ String.intercalate "\t" path)
  IO.println s!"Proof links: {root} ({required.size} required theorems)"

def checkProofs (c : Corpus) (details : Bool) : IO Unit := do
  checkLinks c details `SymmetryOrder.Prediction.Trial.chain #[
    `SymmetryOrder.Prediction.Trial.best_residual,
    `SymmetryOrder.Prediction.Trial.residual_gain,
    `SymmetryOrder.Prediction.Trial.test,
    `SymmetryOrder.Prediction.Trial.split]
  checkLinks c details `SymmetryOrder.Prediction.State.quantum #[
    `SymmetryOrder.Prediction.State.step,
    `SymmetryOrder.Prediction.State.transport,
    `SymmetryOrder.Prediction.State.risk_eq,
    `SymmetryOrder.Prediction.Trial.processing,
    `SymmetryOrder.Prediction.Trial.decompose,
    `SymmetryOrder.Prediction.Trial.split]
  checkLinks c details `SymmetryOrder.Prediction.Classical.histories #[
    `SymmetryOrder.Prediction.Classical.push,
    `SymmetryOrder.Prediction.Classical.conservation,
    `SymmetryOrder.Prediction.State.transport,
    `SymmetryOrder.Prediction.Trial.processing,
    `SymmetryOrder.Prediction.Trial.split]
  checkLinks c details `SymmetryOrder.Prediction.Joint.conservation #[
    `SymmetryOrder.Prediction.State.transport,
    `SymmetryOrder.Prediction.State.step,
    `SymmetryOrder.Prediction.Trial.split]
  checkLinks c details `SymmetryOrder.Prediction.MatrixStates.criterion #[
    `SymmetryOrder.Prediction.MatrixStates.vanishing,
    `SymmetryOrder.Prediction.MatrixStates.rotate_value,
    `SymmetryOrder.Prediction.MatrixStates.purity,
    `SymmetryOrder.Prediction.MatrixStates.spectrum_value,
    `SymmetryOrder.Prediction.MatrixStates.diagonal_value,
    `SymmetryOrder.Prediction.MatrixStates.stationarity,
    `SymmetryOrder.Prediction.MatrixStates.tangent,
    `SymmetryOrder.Prediction.MatrixStates.rigidity,
    `SymmetryOrder.Prediction.State.optimum,
    `SymmetryOrder.Prediction.MatrixStates.one_preparation,
    `SymmetryOrder.Kraus.normalized_three_probe,
    `SymmetryOrder.Kraus.three_probe,
    `SymmetryOrder.Kraus.representation,
    `SymmetryOrder.Kraus.unital,
    `SymmetryOrder.Probe.support]
  checkLinks c details `SymmetryOrder.Radial.EinsteinInput.fixed_prediction #[
    `SymmetryOrder.Radial.EinsteinInput.fixed_trials,
    `SymmetryOrder.Radial.EinsteinInput.same_planes,
    `SymmetryOrder.Radial.EinsteinInput.predict,
    `SymmetryOrder.Prediction.Trial.match_sum,
    `SymmetryOrder.Prediction.Trial.conserved,
    `SymmetryOrder.Prediction.Trial.processing,
    `SymmetryOrder.Prediction.Trial.decompose,
    `SymmetryOrder.Prediction.Trial.split,
    `SymmetryOrder.Prediction.Trial.best_residual,
    `SymmetryOrder.Prediction.Trial.residual_gain,
    `SymmetryOrder.Radial.EinsteinInput.information_energy,
    `SymmetryOrder.Radial.EinsteinInput.sum_of_information,
    `SymmetryOrder.Radial.EinsteinInput.accumulate,
    `SymmetryOrder.Radial.EinsteinInput.decode_local,
    `SymmetryOrder.Prediction.Analyzer.calibration,
    `SymmetryOrder.Prediction.Analyzer.channels,
    `SymmetryOrder.Prediction.Analyzer.readings,
    `SymmetryOrder.Prediction.Analyzer.unrestricted,
    `SymmetryOrder.Radial.EinsteinInput.gravitational_energy,
    `SymmetryOrder.Radial.Data.norm_eq_sum,
    `SymmetryOrder.Radial.Operational.conservation_theorem,
    `SymmetryOrder.Radial.EinsteinInput.measure_eq]
  checkLinks c details `SymmetryOrder.Radial.infinite_prediction #[
    `SymmetryOrder.Radial.LogStar.infinite_metric,
    `SymmetryOrder.Radial.EinsteinInput.fixed_prediction,
    `SymmetryOrder.Radial.EinsteinInput.decode_local,
    `SymmetryOrder.Radial.EinsteinInput.accumulate]
  checkLinks c details `SymmetryOrder.Radial.Closed.World.static_choice #[
    `SymmetryOrder.Radial.Closed.World.zero_tide,
    `SymmetryOrder.Radial.Closed.World.later_tide,
    `SymmetryOrder.Radial.Closed.World.space_peak,
    `SymmetryOrder.Radial.Closed.World.bounded_tide,
    `SymmetryOrder.Radial.Closed.World.fixed_trials,
    `SymmetryOrder.Radial.Closed.World.countermodel,
    `SymmetryOrder.Radial.Closed.World.form]
  checkLinks c details `SymmetryOrder.Radial.Rods.Motion.moving_readout #[
    `SymmetryOrder.Radial.Rods.Motion.reconstruction,
    `SymmetryOrder.Radial.Rods.Motion.compare,
    `SymmetryOrder.Radial.Rods.reconstruct,
    `SymmetryOrder.Radial.Rods.Record.recover,
    `SymmetryOrder.Radial.Rods.Record.transport,
    `SymmetryOrder.Prediction.Analyzer.calibration,
    `SymmetryOrder.Prediction.Trial.match_sum,
    `SymmetryOrder.Prediction.Trial.decompose]
  checkLinks c details `SymmetryOrder.Radial.Rods.Motion.measured_end #[
    `SymmetryOrder.Radial.Rods.Motion.reconstruction,
    `SymmetryOrder.Radial.Rods.Motion.end_iff,
    `SymmetryOrder.Radial.Rods.Motion.compare,
    `SymmetryOrder.Radial.Rods.Record.recover,
    `SymmetryOrder.Prediction.Analyzer.calibration]
  checkLinks c details `SymmetryOrder.Radial.Surface.family #[
    `SymmetryOrder.Radial.Surface.frozen,
    `SymmetryOrder.Radial.Surface.static_mass,
    `SymmetryOrder.Radial.Directions.carry,
    `SymmetryOrder.Radial.Directions.rigid,
    `SymmetryOrder.Radial.Directions.polarization,
    `SymmetryOrder.Radial.Directions.measure,
    `SymmetryOrder.Prediction.Analyzer.calibration,
    `SymmetryOrder.Prediction.Trial.match_sum]
  checkLinks c details `SymmetryOrder.Radial.Surface.Tracked.mass_law #[
    `SymmetryOrder.Radial.Surface.Tracked.lengths,
    `SymmetryOrder.Radial.Surface.Tracked.shape,
    `SymmetryOrder.Radial.Surface.Reference.compare,
    `SymmetryOrder.Radial.Surface.Reference.scaled_mass,
    `SymmetryOrder.Radial.Surface.Reference.scaled_area,
    `SymmetryOrder.Radial.Surface.Reference.scaled_bending,
    `SymmetryOrder.Radial.Directions.carry,
    `SymmetryOrder.Radial.Directions.polarization,
    `SymmetryOrder.Prediction.Analyzer.calibration]
  checkLinks c details `SymmetryOrder.Radial.Surface.Reference.end_iff #[
    `SymmetryOrder.Radial.Surface.Reference.compare,
    `SymmetryOrder.Radial.Surface.Reference.scaled_mass,
    `SymmetryOrder.Radial.Surface.Reference.scaled_bending]
  checkLinks c details `SymmetryOrder.Radial.Kinetic.Gas.particles_to_gravity #[
    `SymmetryOrder.Radial.Kinetic.Gas.source_from_tracks,
    `SymmetryOrder.Radial.Kinetic.first_integral,
    `SymmetryOrder.Radial.Kinetic.redshift,
    `SymmetryOrder.Radial.Kinetic.connection_term,
    `SymmetryOrder.Radial.Kinetic.Gas.tracking,
    `SymmetryOrder.Radial.Kinetic.Gas.scale_law,
    `SymmetryOrder.Radial.Kinetic.Gas.predict,
    `SymmetryOrder.Prediction.Trial.match_sum,
    `SymmetryOrder.Prediction.Trial.conserved,
    `SymmetryOrder.Prediction.Trial.decompose,
    `SymmetryOrder.Radial.Kinetic.Gas.information_mass,
    `SymmetryOrder.Radial.Kinetic.Gas.calibrated,
    `SymmetryOrder.Radial.Kinetic.Gas.occupancy,
    `SymmetryOrder.Prediction.Analyzer.memory,
    `SymmetryOrder.Prediction.Analyzer.calibration,
    `SymmetryOrder.Radial.Kinetic.Gas.constraint_mass,
    `SymmetryOrder.Radial.ProperRound.constraint,
    `SymmetryOrder.Radial.ProperRound.field,
    `SymmetryOrder.Radial.Frame.Separated.einstein_eq,
    `SymmetryOrder.Radial.Kinetic.Gas.spectrum_band,
    `SymmetryOrder.Radial.Kinetic.band]
  checkLinks c details `SymmetryOrder.Radial.ProperRound.gas #[
    `SymmetryOrder.Radial.ProperRound.total,
    `SymmetryOrder.Radial.ProperRound.two_caps,
    `SymmetryOrder.Radial.ProperRound.slope,
    `SymmetryOrder.Radial.Kinetic.Gas.scale_law,
    `SymmetryOrder.Radial.Kinetic.Gas.information_mass,
    `SymmetryOrder.Radial.Kinetic.Gas.spectrum_band]
  checkLinks c details `SymmetryOrder.Radial.ScalarCycle.counterexample #[
    `SymmetryOrder.Radial.ScalarCycle.spatial,
    `SymmetryOrder.Radial.Round.closed_space,
    `SymmetryOrder.Radial.ScalarCycle.solution,
    `SymmetryOrder.Radial.ProperRound.field,
    `SymmetryOrder.Radial.Frame.Separated.einstein_eq,
    `SymmetryOrder.Radial.Frame.Evolving.einstein,
    `SymmetryOrder.Radial.ScalarCycle.scalar_equation,
    `SymmetryOrder.Radial.ScalarCycle.stress,
    `SymmetryOrder.Radial.ScalarCycle.energy_conditions,
    `SymmetryOrder.Radial.ScalarCycle.bounds,
    `SymmetryOrder.Radial.ScalarCycle.d_a,
    `SymmetryOrder.Radial.ScalarCycle.d_speed,
    `SymmetryOrder.Radial.ScalarCycle.events,
    `SymmetryOrder.Radial.ScalarCycle.erasure,
    `SymmetryOrder.Prediction.Point.same,
    `SymmetryOrder.Prediction.Point.distinct,
    `SymmetryOrder.Radial.ScalarCycle.observed,
    `SymmetryOrder.Radial.LocalRecovery.sphere,
    `SymmetryOrder.Radial.ScalarCycle.gap,
    `SymmetryOrder.Radial.ScalarCycle.variation_gap,
    `SymmetryOrder.Radial.ProperRound.total,
    `SymmetryOrder.Radial.ProperRound.two_caps,
    `SymmetryOrder.Radial.ScalarCycle.impossible,
    `SymmetryOrder.Radial.ScalarCycle.whole_failure,
    `SymmetryOrder.Radial.ScalarCycle.same]
  checkLinks c details `SymmetryOrder.Radial.ScalarCycle.whole #[
    `SymmetryOrder.Radial.ScalarCycle.rescale,
    `SymmetryOrder.Radial.ScalarCycle.gap,
    `SymmetryOrder.Radial.ScalarCycle.events,
    `SymmetryOrder.Radial.ScalarCycle.same]
  checkLinks c details `SymmetryOrder.Radial.ScalarCycle.error_bound #[
    `SymmetryOrder.Radial.ScalarCycle.pair_bound,
    `SymmetryOrder.Radial.ScalarCycle.gap,
    `SymmetryOrder.Radial.ScalarCycle.same]
  checkLinks c details `SymmetryOrder.Radial.EinsteinInput.sampled_energy #[
    `SymmetryOrder.Radial.EinsteinInput.sample_agreement,
    `SymmetryOrder.Radial.EinsteinInput.compare_samples,
    `SymmetryOrder.Radial.EinsteinInput.sample_limit,
    `SymmetryOrder.Radial.EinsteinInput.sampled_finite,
    `SymmetryOrder.Radial.EinsteinInput.station_value,
    `SymmetryOrder.Radial.EinsteinInput.measure_eq,
    `SymmetryOrder.Radial.EinsteinInput.station_iff,
    `SymmetryOrder.Radial.EinsteinInput.energy_eq,
    `SymmetryOrder.Radial.Data.theorem4,
    `SymmetryOrder.Radial.Data.measured_balance,
    `SymmetryOrder.Radial.Data.total_visible,
    `SymmetryOrder.Radial.Cluster.unbounded_coefficient,
    `SymmetryOrder.Radial.Cluster.finite_coefficients]
  checkLinks c details `SymmetryOrder.Radial.EinsteinInput.sampled_stability #[
    `SymmetryOrder.Radial.EinsteinInput.compare_samples,
    `SymmetryOrder.Radial.EinsteinInput.sampled_finite,
    `SymmetryOrder.Radial.EinsteinInput.sample_limit,
    `SymmetryOrder.Radial.EinsteinInput.station_value,
    `SymmetryOrder.Radial.Data.theorem4,
    `SymmetryOrder.Radial.Data.station_limit]
  checkLinks c details `SymmetryOrder.Radial.EinsteinInput.sampled_sharp #[
    `SymmetryOrder.Radial.EinsteinInput.exact_gap,
    `SymmetryOrder.Radial.EinsteinInput.sampled_finite,
    `SymmetryOrder.Radial.Plummer.finite_metric,
    `SymmetryOrder.Radial.Data.measured_balance]
  checkLinks c details `SymmetryOrder.Radial.EinsteinInput.gravitational_energy #[
    `SymmetryOrder.Radial.EinsteinInput.law,
    `SymmetryOrder.Radial.EinsteinInput.observation,
    `SymmetryOrder.Radial.EinsteinInput.measure_eq,
    `SymmetryOrder.Radial.EinsteinInput.station_iff,
    `SymmetryOrder.Radial.EinsteinInput.reports_iff,
    `SymmetryOrder.Radial.EinsteinInput.energy_eq,
    `SymmetryOrder.Radial.EinsteinInput.distance_eq,
    `SymmetryOrder.Radial.EinsteinInput.covers,
    `SymmetryOrder.Radial.EinsteinInput.frame_eq,
    `SymmetryOrder.Radial.Frame.MetricChart.einstein_eq,
    `SymmetryOrder.Radial.Frame.MetricChart.curvature_eq,
    `SymmetryOrder.Radial.Frame.MetricChart.D_gamma,
    `SymmetryOrder.Radial.Frame.MetricChart.bracket_eq,
    `SymmetryOrder.Radial.Operational.conservation_theorem,
    `SymmetryOrder.Radial.Operational.from_signal,
    `SymmetryOrder.Radial.Data.norm_eq_sum,
    `SymmetryOrder.Radial.Data.theorem4,
    `SymmetryOrder.Radial.Data.station_limit,
    `SymmetryOrder.Radial.Data.finite_account,
    `SymmetryOrder.Radial.Cluster.unbounded_coefficient]
  checkLinks c details `SymmetryOrder.Radial.EinsteinInput.static_law #[
    `SymmetryOrder.Radial.EinsteinInput.sum_eq,
    `SymmetryOrder.Radial.Operational.law_of_fixed,
    `SymmetryOrder.Radial.Data.fixed_q]
  checkLinks c details `SymmetryOrder.Radial.Closed.World.full_counterexample #[
    `SymmetryOrder.Radial.Closed.counterexample,
    `SymmetryOrder.Radial.Closed.World.component_equations,
    `SymmetryOrder.Radial.Closed.World.static_space,
    `SymmetryOrder.Radial.Closed.World.no_timelike_killing,
    `SymmetryOrder.Radial.Closed.World.necessary,
    `SymmetryOrder.Radial.Closed.World.KillingEntries.not_timelike,
    `SymmetryOrder.Radial.Closed.World.not_unique,
    `SymmetryOrder.Radial.Frame.MetricChart.einstein_eq,
    `SymmetryOrder.Radial.Frame.MetricChart.D_gamma]
  checkLinks c details `SymmetryOrder.Radial.Plummer.finite_metric #[
    `SymmetryOrder.Radial.Data.Clock.metric_equations,
    `SymmetryOrder.Radial.Data.Clock.fixed,
    `SymmetryOrder.Radial.Plummer.finite,
    `SymmetryOrder.Radial.EinsteinInput.gravitational_energy]
  checkLinks c details `SymmetryOrder.Radial.LogStar.infinite_metric #[
    `SymmetryOrder.Radial.Data.Clock.metric_equations,
    `SymmetryOrder.Radial.Data.Clock.fixed,
    `SymmetryOrder.Radial.Data.Clock.energy_eq,
    `SymmetryOrder.Radial.LogStar.proposition5,
    `SymmetryOrder.Radial.Data.signal_bound]
  checkLinks c details `SymmetryOrder.Radial.Operational.conservation_theorem #[
    `SymmetryOrder.Radial.Operational.raw_invariance,
    `SymmetryOrder.Radial.Operational.from_signal,
    `SymmetryOrder.Radial.Operational.real_exists,
    `SymmetryOrder.Radial.Operational.positive_exists,
    `SymmetryOrder.Radial.Data.nonempty_iff,
    `SymmetryOrder.Radial.Data.all_readings,
    `SymmetryOrder.Radial.Data.theorem4,
    `SymmetryOrder.Radial.Data.measured_balance,
    `SymmetryOrder.Radial.Data.reports_iff,
    `SymmetryOrder.Radial.Data.finite_account,
    `SymmetryOrder.Radial.Data.signal_recovery,
    `SymmetryOrder.Radial.Data.norm_eq_sum,
    `SymmetryOrder.Radial.Cluster.finite_coefficients,
    `SymmetryOrder.Radial.Cluster.unbounded_coefficient,
    `SymmetryOrder.Radial.Cluster.finiteness_tests,
    `SymmetryOrder.Radial.Gauge.orbit_readout,
    `SymmetryOrder.Radial.Data.station_limit]
  checkLinks c details `SymmetryOrder.Radial.energy_obstructions #[
    `SymmetryOrder.Radial.LogStar.proposition5,
    `SymmetryOrder.Radial.Data.noncompact,
    `SymmetryOrder.Radial.Data.signal_bound,
    `SymmetryOrder.Radial.Operational.law_of_fixed,
    `SymmetryOrder.Radial.Vacuum.zero,
    `SymmetryOrder.Radial.Closed.counterexample,
    `SymmetryOrder.Radial.Closed.World.separated]
  checkLinks c details `SymmetryOrder.Radial.Operational.from_signal #[
    `SymmetryOrder.Radial.Data.norm_eq_sum,
    `SymmetryOrder.Spatial.eq18,
    `SymmetryOrder.Radial.Data.change_variables,
    `SymmetryOrder.Radial.Data.constraint,
    `SymmetryOrder.Radial.Frame.Jet.einstein,
    `SymmetryOrder.Radial.Cluster.finite_coefficients,
    `SymmetryOrder.Radial.Cluster.unbounded_coefficient,
    `SymmetryOrder.Radial.Cluster.recover,
    `SymmetryOrder.Radial.Data.signal_recovery,
    `SymmetryOrder.Radial.Data.balance,
    `SymmetryOrder.Radial.Data.assigned_iff,
    `SymmetryOrder.Radial.Data.station_limit,
    `SymmetryOrder.Radial.Data.station_iff,
    `SymmetryOrder.Radial.build_standard,
    `SymmetryOrder.Radial.Gauge.positive,
    `SymmetryOrder.Radial.Gauge.zero,
    `SymmetryOrder.Radial.Gauge.orbit_readout,
    `SymmetryOrder.Radial.Data.tide_value]
  checkLinks c details `SymmetryOrder.Radial.Operational.fixed_energy #[
    `SymmetryOrder.Radial.Data.fixed_q,
    `SymmetryOrder.Radial.Operational.fixed_signal,
    `SymmetryOrder.Radial.Operational.from_signal,
    `SymmetryOrder.Radial.Operational.signal_criterion,
    `SymmetryOrder.Radial.Slice.eq25]
  checkLinks c details `SymmetryOrder.Radial.no_universal_assignment #[
    `SymmetryOrder.Radial.LogStar.divergent,
    `SymmetryOrder.Radial.LogStar.infinite_energy,
    `SymmetryOrder.Radial.Data.assigned_iff]

  checkLinks c details `SymmetryOrder.Radial.Operational.physical_energy #[
    `SymmetryOrder.Radial.Operational.real_criterion,
    `SymmetryOrder.Radial.Operational.from_signal,
    `SymmetryOrder.Radial.Data.reports_iff,
    `SymmetryOrder.Radial.Data.finite_station,
    `SymmetryOrder.Radial.Data.finite_account,
    `SymmetryOrder.Radial.Data.across_scales,
    `SymmetryOrder.Radial.Data.visible_at_every_scale]
  checkLinks c details `SymmetryOrder.Radial.LogStar.proposition5 #[
    `SymmetryOrder.Radial.Data.path_complete,
    `SymmetryOrder.Radial.Data.length_lower,
    `SymmetryOrder.Radial.LogStar.divergent]
  checkLinks c details `SymmetryOrder.Radial.Closed.counterexample #[
    `SymmetryOrder.Radial.Round.closed_space,
    `SymmetryOrder.Radial.Closed.World.KillingEntries.not_timelike,
    `SymmetryOrder.Radial.Closed.World.field_equations,
    `SymmetryOrder.Radial.Closed.World.not_unique,
    `SymmetryOrder.Radial.curve_agrees]
  checkLinks c details `SymmetryOrder.Kraus.Extension.any_basis #[
    `SymmetryOrder.Kraus.representation,
    `SymmetryOrder.Kraus.fixed_transition,
    `SymmetryOrder.Kraus.Extension.collinear,
    `SymmetryOrder.Kraus.Extension.phase_matrix]
  checkLinks c details `SymmetryOrder.Kraus.theorem3 #[
    `SymmetryOrder.Kraus.eq11, `SymmetryOrder.Kraus.eq12, `SymmetryOrder.Kraus.eq13,
    `SymmetryOrder.Kraus.eq14, `SymmetryOrder.Kraus.eq15, `SymmetryOrder.Kraus.polar_close,
    `SymmetryOrder.Kraus.amplify_channel, `SymmetryOrder.Kraus.trace_error]
  checkLinks c details `SymmetryOrder.Density.density_theorem #[
    `SymmetryOrder.Density.compact_of_trace,
    `SymmetryOrder.Density.defect_bound,
    `SymmetryOrder.Density.spectral_theorem,
    `SymmetryOrder.Density.sum_eigenvalues,
    `SymmetryOrder.Density.enumerate,
    `SymmetryOrder.Density.Coordinates.exists_of_normalized,
    `SymmetryOrder.Density.Coordinates.root_unique,
    `SymmetryOrder.Density.Coordinates.response_formula,
    `SymmetryOrder.Density.Coordinates.covariance,
    `SymmetryOrder.Density.Coordinates.split,
    `SymmetryOrder.Density.Coordinates.eq2,
    `SymmetryOrder.Density.Coordinates.threeHalves_unique,
    `SymmetryOrder.Density.Coordinates.eq4,
    `SymmetryOrder.Levels.State.eq4]

  checkLinks c details `SymmetryOrder.Radial.EinsteinInput.gyroscope_energy #[
    `SymmetryOrder.Radial.EinsteinInput.static_law,
    `SymmetryOrder.Radial.EinsteinInput.gravitational_energy,
    `SymmetryOrder.Radial.EinsteinInput.gyro_iff,
    `SymmetryOrder.Radial.EinsteinInput.records_exist,
    `SymmetryOrder.Radial.EinsteinInput.record_limit,
    `SymmetryOrder.Radial.EinsteinInput.flight_station,
    `SymmetryOrder.Radial.EinsteinInput.flight_exists,
    `SymmetryOrder.Radial.EinsteinInput.connection_fixed,
    `SymmetryOrder.Radial.Frame.Turn.phase_rate,
    `SymmetryOrder.Radial.Frame.Turn.one_turn,
    `SymmetryOrder.Radial.Frame.Turn.exists_turn,
    `SymmetryOrder.Radial.Data.spinning,
    `SymmetryOrder.Radial.Frame.Jet.spin_parallel,
    `SymmetryOrder.Radial.Frame.Jet.rest_frame,
    `SymmetryOrder.Radial.Data.acceleration_eq,
    `SymmetryOrder.Radial.EinsteinInput.unbounded_spin,
    `SymmetryOrder.Radial.Data.theorem4,
    `SymmetryOrder.Radial.Apparatus.existence]
  checkLinks c details `SymmetryOrder.Radial.EinsteinInput.timed_limit #[
    `SymmetryOrder.Radial.EinsteinInput.timed_record,
    `SymmetryOrder.Radial.EinsteinInput.timed_iff,
    `SymmetryOrder.Radial.EinsteinInput.center_time,
    `SymmetryOrder.Radial.EinsteinInput.logarithmic_rate,
    `SymmetryOrder.Radial.Operational.lapse_fixed,
    `SymmetryOrder.Radial.EinsteinInput.gyroscope_energy]
  checkLinks c details `SymmetryOrder.Radial.spin_examples #[
    `SymmetryOrder.Radial.Plummer.finite_metric,
    `SymmetryOrder.Radial.LogStar.infinite_metric,
    `SymmetryOrder.Radial.EinsteinInput.gyroscope_energy,
    `SymmetryOrder.Radial.EinsteinInput.gyro_iff,
    `SymmetryOrder.Radial.EinsteinInput.records_exist]
  checkLinks c details `SymmetryOrder.Density.HS.haar_signal #[
    `SymmetryOrder.Density.density_theorem,
    `SymmetryOrder.Density.HS.average,
    `SymmetryOrder.Density.HS.representation,
    `SymmetryOrder.Density.HS.rotate_Y,
    `SymmetryOrder.Density.HS.conjugation,
    `SymmetryOrder.Density.HS.strong,
    `SymmetryOrder.Density.HS.weak,
    `SymmetryOrder.Density.HS.entry,
    `SymmetryOrder.Density.HS.inverse_continuous,
    `SymmetryOrder.Density.HS.basis_change,
    `SymmetryOrder.Density.HS.adjoint_sum,
    `SymmetryOrder.Density.HS.interchange,
    `SymmetryOrder.Density.HS.column,
    `SymmetryOrder.Density.HS.signal,
    `SymmetryOrder.Projection.Action.distance,
    `SymmetryOrder.Projection.Action.invariant,
    `SymmetryOrder.Projection.Action.orthogonal]
  checkLinks c details `SymmetryOrder.Kraus.Swap.readings #[
    `SymmetryOrder.Kraus.Swap.exchange,
    `SymmetryOrder.Kraus.Swap.fixed,
    `SymmetryOrder.Kraus.Swap.preserves]
  checkLinks c details `SymmetryOrder.Radial.EinsteinInput.scale_rigid #[
    `SymmetryOrder.Radial.EinsteinInput.report_scales,
    `SymmetryOrder.Radial.EinsteinInput.station_value,
    `SymmetryOrder.Radial.EinsteinInput.energy_scales,
    `SymmetryOrder.Radial.EinsteinInput.fixed_limit,
    `SymmetryOrder.Radial.EinsteinInput.energy_eq,
    `SymmetryOrder.Radial.Data.theorem4]
  checkLinks c details `SymmetryOrder.Radial.EinsteinInput.proportional_iff #[
    `SymmetryOrder.Radial.EinsteinInput.per_length,
    `SymmetryOrder.Radial.EinsteinInput.reports_iff,
    `SymmetryOrder.Radial.Data.measured_balance]
  checkLinks c details `SymmetryOrder.Radial.Cluster.similar_clusters #[
    `SymmetryOrder.Radial.Cluster.channels_scale,
    `SymmetryOrder.Radial.Cluster.energy_scale,
    `SymmetryOrder.Radial.Cluster.log_invariant]
  checkLinks c details `SymmetryOrder.Radial.GrowingCircle.counterexample #[
    `SymmetryOrder.Radial.GrowingCircle.components,
    `SymmetryOrder.Radial.GrowingCircle.channel,
    `SymmetryOrder.Radial.GrowingCircle.grows,
    `SymmetryOrder.Radial.GrowingCircle.pair,
    `SymmetryOrder.Radial.angular_pair,
    `SymmetryOrder.Radial.Cylinder.intensities,
    `SymmetryOrder.Radial.homogeneous_log,
    `SymmetryOrder.Radial.scale_log]
  checkLinks c details `SymmetryOrder.Radial.GrowingCircle.log_value #[
    `SymmetryOrder.Radial.GrowingCircle.components,
    `SymmetryOrder.Radial.homogeneous_log,
    `SymmetryOrder.Radial.scale_log]
  checkLinks c details `SymmetryOrder.Radial.Friedmann.logs #[
    `SymmetryOrder.Radial.Closed.World.logs,
    `SymmetryOrder.Radial.Closed.World.volume_value,
    `SymmetryOrder.Radial.scale_log]
  checkLinks c details `SymmetryOrder.Radial.Friedmann.no_matter_rule #[
    `SymmetryOrder.Radial.Friedmann.same_radius,
    `SymmetryOrder.Radial.Friedmann.dust_solution,
    `SymmetryOrder.Radial.Friedmann.radiation_solution,
    `SymmetryOrder.Radial.Friedmann.quasi_local]
  checkLinks c details `SymmetryOrder.Radial.Frame.Separated.connection #[
    `SymmetryOrder.Radial.Frame.Separated.rate_eq,
    `SymmetryOrder.Radial.Frame.Separated.bracket_eq,
    `SymmetryOrder.Radial.Frame.Evolving.torsion_free,
    `SymmetryOrder.Radial.Frame.Evolving.metric_compatible,
    `SymmetryOrder.Radial.Frame.Evolving.koszul,
    `SymmetryOrder.Radial.Frame.Evolving.connection_unique]
  checkLinks c details `SymmetryOrder.Radial.LocalRecovery.sphere #[
    `SymmetryOrder.Radial.LocalRecovery.tangential,
    `SymmetryOrder.Radial.LocalRecovery.inverse,
    `SymmetryOrder.Radial.LocalRecovery.oriented,
    `SymmetryOrder.Radial.LocalRecovery.deviation,
    `SymmetryOrder.Radial.angular_pair,
    `SymmetryOrder.Radial.Frame.Separated.sphere_data,
    `SymmetryOrder.Radial.Frame.Separated.sphere_mass]
  checkLinks c details `SymmetryOrder.Radial.LocalRecovery.balance #[
    `SymmetryOrder.Radial.LocalRecovery.sphere,
    `SymmetryOrder.Radial.LocalRecovery.tangential,
    `SymmetryOrder.Radial.Frame.Separated.end_iff,
    `SymmetryOrder.Radial.Frame.Separated.change,
    `SymmetryOrder.Radial.Frame.Separated.transport,
    `SymmetryOrder.Radial.Frame.Separated.mass_deriv,
    `SymmetryOrder.Radial.Frame.Separated.radius_deriv,
    `SymmetryOrder.Radial.Frame.Separated.speed_deriv,
    `SymmetryOrder.Radial.Frame.Separated.radial_deriv,
    `SymmetryOrder.Radial.Frame.Separated.sphere_data,
    `SymmetryOrder.Radial.Frame.Separated.einstein_eq,
    `SymmetryOrder.Radial.Frame.Separated.curvature_eq,
    `SymmetryOrder.Radial.Frame.Separated.D_gamma,
    `SymmetryOrder.Radial.Frame.Separated.D_expansion,
    `SymmetryOrder.Radial.Frame.Separated.D_h,
    `SymmetryOrder.Radial.Frame.Separated.D_c,
    `SymmetryOrder.Radial.Frame.Separated.bracket_eq,
    `SymmetryOrder.Radial.Frame.Evolving.einstein,
    `SymmetryOrder.Radial.Frame.Evolving.ricci]
  checkLinks c details `SymmetryOrder.Radial.DilationEnd.scale_iff #[
    `SymmetryOrder.Radial.DilationEnd.compare,
    `SymmetryOrder.Radial.DilationEnd.curvature_limit,
    `SymmetryOrder.Radial.DilationEnd.value]
  checkLinks c details `SymmetryOrder.Radial.DilationEnd.vanishing #[
    `SymmetryOrder.Radial.DilationEnd.scale_iff,
    `SymmetryOrder.Radial.DilationEnd.compare,
    `SymmetryOrder.Radial.DilationEnd.no_positive_coasting,
    `SymmetryOrder.Radial.DilationEnd.ratio_deriv,
    `SymmetryOrder.Radial.DilationEnd.null_formula,
    `SymmetryOrder.Radial.DilationEnd.curvature_limit,
    `SymmetryOrder.Radial.DilationEnd.outward,
    `SymmetryOrder.Radial.DilationEnd.zero_accel,
    `SymmetryOrder.Radial.DilationEnd.nonpositive,
    `SymmetryOrder.Radial.DilationEnd.tangent_formula,
    `SymmetryOrder.Radial.DilationEnd.product_deriv,
    `SymmetryOrder.Radial.DilationEnd.nonnegative,
    `SymmetryOrder.Radial.Frame.Separated.einstein_eq,
    `SymmetryOrder.Radial.Frame.Separated.curvature_eq,
    `SymmetryOrder.Radial.Frame.Separated.D_gamma,
    `SymmetryOrder.Radial.Frame.Evolving.einstein]
  checkLinks c details `SymmetryOrder.Radial.DilationEnd.Example.family #[
    `SymmetryOrder.Radial.DilationEnd.Example.df,
    `SymmetryOrder.Radial.DilationEnd.Example.df₂,
    `SymmetryOrder.Radial.DilationEnd.Example.unbounded,
    `SymmetryOrder.Radial.DilationEnd.Example.regular,
    `SymmetryOrder.Radial.DilationEnd.Example.mass,
    `SymmetryOrder.Radial.DilationEnd.Example.limit,
    `SymmetryOrder.Radial.DilationEnd.Example.contractions,
    `SymmetryOrder.Radial.DilationEnd.Example.signs,
    `SymmetryOrder.Radial.DilationEnd.value,
    `SymmetryOrder.Radial.DilationEnd.null_formula,
    `SymmetryOrder.Radial.DilationEnd.tangent_formula,
    `SymmetryOrder.Radial.DilationEnd.outward,
    `SymmetryOrder.Radial.Frame.Separated.einstein_eq]
  checkLinks c details `SymmetryOrder.Radial.DilationEnd.Example.vacuum #[
    `SymmetryOrder.Radial.DilationEnd.Example.mass,
    `SymmetryOrder.Radial.DilationEnd.Example.df₂,
    `SymmetryOrder.Radial.Frame.Separated.sphere_mass,
    `SymmetryOrder.Radial.Frame.Separated.einstein_eq,
    `SymmetryOrder.Radial.Frame.Evolving.einstein]
  checkLinks c details `SymmetryOrder.Radial.GrowingCircle.actual #[
    `SymmetryOrder.Radial.GrowingCircle.field,
    `SymmetryOrder.Radial.GrowingCircle.regular,
    `SymmetryOrder.Radial.Frame.Separated.einstein_eq,
    `SymmetryOrder.Radial.Frame.Evolving.einstein,
    `SymmetryOrder.Radial.angular_pair,
    `SymmetryOrder.Radial.Cylinder.intensities,
    `SymmetryOrder.Radial.Cylinder.matter]
  checkLinks c details `SymmetryOrder.Radial.Friedmann.comparison #[
    `SymmetryOrder.Radial.Friedmann.same_radius,
    `SymmetryOrder.Radial.Friedmann.dust_field,
    `SymmetryOrder.Radial.Friedmann.radiation_field,
    `SymmetryOrder.Radial.Friedmann.from_metric,
    `SymmetryOrder.Radial.Friedmann.field,
    `SymmetryOrder.Radial.Friedmann.sectional,
    `SymmetryOrder.Radial.Friedmann.regular,
    `SymmetryOrder.Radial.Friedmann.dust_solution,
    `SymmetryOrder.Radial.Friedmann.radiation_solution,
    `SymmetryOrder.Radial.Friedmann.spherical_mass,
    `SymmetryOrder.Radial.Friedmann.quasi_local,
    `SymmetryOrder.Radial.LocalRecovery.sphere,
    `SymmetryOrder.Radial.Frame.Separated.einstein_eq,
    `SymmetryOrder.Radial.angular_pair]
  checkLinks c details `SymmetryOrder.Radial.FlatRadiation.counterexample #[
    `SymmetryOrder.Radial.FlatRadiation.zero,
    `SymmetryOrder.Radial.FlatRadiation.empty,
    `SymmetryOrder.Radial.FlatRadiation.field,
    `SymmetryOrder.Radial.FlatRadiation.regular,
    `SymmetryOrder.Radial.FlatRadiation.sphere_mass,
    `SymmetryOrder.Radial.Frame.Separated.einstein_eq,
    `SymmetryOrder.Radial.Frame.Evolving.einstein,
    `SymmetryOrder.Radial.angular_pair]

/-- Keep observations, calibration and energy as separate definitions.
These are syntactic regression checks on reachability, not a proof of
statistical independence or of any interpretation of an instrument. -/
def checkSeparation (c : Corpus) : IO Unit := do
  let blocks := #[
    (`SymmetryOrder.Prediction.Trial.sym, #[
      `SymmetryOrder.Prediction.Trial.ord,
      `SymmetryOrder.Prediction.Trial.increment,
      `SymmetryOrder.Prediction.Trial.total,
      `SymmetryOrder.Radial.EinsteinInput.energy,
      `SymmetryOrder.Radial.Rods.Motion.mass]),
    (`SymmetryOrder.Prediction.Trial.ord, #[
      `SymmetryOrder.Prediction.Trial.sym,
      `SymmetryOrder.Prediction.Trial.total,
      `SymmetryOrder.Radial.EinsteinInput.energy,
      `SymmetryOrder.Radial.Rods.Motion.mass]),
    (`SymmetryOrder.Prediction.Trial.total, #[
      `SymmetryOrder.Prediction.Trial.ord,
      `SymmetryOrder.Prediction.Analyzer.calibration,
      `SymmetryOrder.Radial.EinsteinInput.energy,
      `SymmetryOrder.Radial.Rods.Motion.mass,
      `SymmetryOrder.Radial.Surface.mass]),
    (`SymmetryOrder.Prediction.State.transport, #[
      `SymmetryOrder.Prediction.MatrixStates.statistic,
      `SymmetryOrder.Kraus.unital,
      `SymmetryOrder.Radial.EinsteinInput.energy,
      `SymmetryOrder.Radial.Rods.Motion.mass]),
    (`SymmetryOrder.Prediction.Classical.histories, #[
      `SymmetryOrder.Radial.EinsteinInput.energy,
      `SymmetryOrder.Radial.EinsteinInput.sum,
      `SymmetryOrder.Radial.ProperRound.density,
      `SymmetryOrder.Radial.Rods.Motion.mass,
      `SymmetryOrder.Radial.Surface.mass]),
    (`SymmetryOrder.Prediction.MatrixStates.statistic, #[
      `SymmetryOrder.Kraus.detector,
      `SymmetryOrder.Kraus.channel,
      `SymmetryOrder.Kraus.HS]),
    (`SymmetryOrder.Prediction.Analyzer.meter, #[
      `SymmetryOrder.Radial.EinsteinInput.energy,
      `SymmetryOrder.Radial.EinsteinInput.reports,
      `SymmetryOrder.Radial.EinsteinInput.station,
      `SymmetryOrder.Radial.EinsteinInput.sum,
      `SymmetryOrder.Radial.EinsteinInput.binding,
      `SymmetryOrder.Radial.Frame.Separated.mass,
      `SymmetryOrder.Radial.Rods.Motion.mass,
      `SymmetryOrder.Radial.Surface.mass,
      `SymmetryOrder.Radial.ScalarCycle.top]),
    (`SymmetryOrder.Radial.EinsteinInput.experiment, #[
      `SymmetryOrder.Radial.EinsteinInput.energy,
      `SymmetryOrder.Radial.EinsteinInput.reports,
      `SymmetryOrder.Radial.EinsteinInput.sum,
      `SymmetryOrder.Radial.EinsteinInput.accumulated,
      `SymmetryOrder.Radial.Cluster.tailBound,
      `SymmetryOrder.Radial.EinsteinInput.binding,
      `SymmetryOrder.Radial.EinsteinInput.station]),
    (`SymmetryOrder.Radial.EinsteinInput.sameTotals, #[
      `SymmetryOrder.Radial.EinsteinInput.energy,
      `SymmetryOrder.Radial.EinsteinInput.reports,
      `SymmetryOrder.Radial.EinsteinInput.sum,
      `SymmetryOrder.Radial.EinsteinInput.accumulated,
      `SymmetryOrder.Radial.EinsteinInput.conserved,
      `SymmetryOrder.Radial.Cluster.tailBound,
      `SymmetryOrder.Radial.EinsteinInput.binding,
      `SymmetryOrder.Radial.EinsteinInput.station]),
    (`SymmetryOrder.Radial.EinsteinInput.information_energy, #[
      `SymmetryOrder.Radial.EinsteinInput.static_law,
      `SymmetryOrder.Radial.EinsteinInput.fixed_trials,
      `SymmetryOrder.Radial.EinsteinInput.same_planes,
      `SymmetryOrder.Radial.Operational.lapse_fixed]),
    (`SymmetryOrder.Radial.EinsteinInput.fixed_prediction, #[
      `SymmetryOrder.Radial.EinsteinInput.static_law,
      `SymmetryOrder.Radial.Operational.lapse_fixed]),
    (`SymmetryOrder.Radial.Kinetic.Gas.experiment, #[
      `SymmetryOrder.Radial.Kinetic.Gas.spectrum,
      `SymmetryOrder.Radial.Kinetic.Gas.forecast,
      `SymmetryOrder.Radial.Kinetic.energy,
      `SymmetryOrder.Radial.ProperRound.density,
      `SymmetryOrder.Radial.Frame.Separated.mass,
      `SymmetryOrder.Radial.ProperRound.variation]),
    (`SymmetryOrder.Radial.Kinetic.Gas.normal, #[
      `SymmetryOrder.Radial.Kinetic.energy,
      `SymmetryOrder.Radial.Kinetic.Gas.forecast,
      `SymmetryOrder.Radial.Kinetic.Gas.spectrum,
      `SymmetryOrder.Radial.Frame.Separated.mass,
      `SymmetryOrder.Radial.ProperRound.variation]),
    (`SymmetryOrder.Radial.Kinetic.redshift, #[
      `SymmetryOrder.Radial.Kinetic.Gas.forecast,
      `SymmetryOrder.Radial.Frame.Separated.mass,
      `SymmetryOrder.Radial.ProperRound.density,
      `SymmetryOrder.Radial.ProperRound.work,
      `SymmetryOrder.Radial.Kinetic.Gas.scale_law]),
    (`SymmetryOrder.Radial.ScalarCycle.solution, #[
      `SymmetryOrder.Radial.ScalarCycle.gap,
      `SymmetryOrder.Radial.ScalarCycle.same,
      `SymmetryOrder.Radial.ScalarCycle.variation_gap,
      `SymmetryOrder.Radial.Frame.Separated.mass,
      `SymmetryOrder.Radial.ProperRound.work,
      `SymmetryOrder.Radial.Frame.Separated.transport]),
    (`SymmetryOrder.Radial.ScalarCycle.erasure, #[
      `SymmetryOrder.Radial.ScalarCycle.gap,
      `SymmetryOrder.Radial.ScalarCycle.whole,
      `SymmetryOrder.Radial.ScalarCycle.top,
      `SymmetryOrder.Radial.ProperRound.variation]),
    (`SymmetryOrder.Radial.Directions.panel, #[
      `SymmetryOrder.Radial.Surface.mass,
      `SymmetryOrder.Radial.Rods.Motion.mass,
      `SymmetryOrder.Radial.Frame.Separated.mass,
      `SymmetryOrder.Radial.EinsteinInput.energy]),
    (`SymmetryOrder.Radial.Rods.Motion.read, #[
      `SymmetryOrder.Radial.Rods.Motion.mass,
      `SymmetryOrder.Radial.Rods.Motion.U,
      `SymmetryOrder.Radial.Rods.Motion.Q,
      `SymmetryOrder.Radial.Rods.Motion.correction]),
    (`SymmetryOrder.Radial.Surface.Tracked.shape, #[
      `SymmetryOrder.Radial.Surface.mass,
      `SymmetryOrder.Radial.Surface.hawking,
      `SymmetryOrder.Radial.Surface.Reference.moving]),
    (`SymmetryOrder.Radial.Closed.World.trialAt, #[
      `SymmetryOrder.Radial.Closed.World.mix,
      `SymmetryOrder.Radial.Closed.World.spaceMass,
      `SymmetryOrder.Radial.Closed.World.tideMass]),
    (`SymmetryOrder.Radial.EinsteinInput.within, #[
      `SymmetryOrder.Radial.EinsteinInput.energy,
      `SymmetryOrder.Radial.EinsteinInput.reports,
      `SymmetryOrder.Radial.EinsteinInput.sampleBound,
      `SymmetryOrder.Radial.Cluster.tailBound,
      `SymmetryOrder.Radial.estimate]),
    (`SymmetryOrder.Radial.EinsteinInput.sampleBound, #[
      `SymmetryOrder.Radial.EinsteinInput.energy,
      `SymmetryOrder.Radial.EinsteinInput.reports,
      `SymmetryOrder.Radial.Cluster.tailBound,
      `SymmetryOrder.Radial.estimate]),
    (`SymmetryOrder.Radial.EinsteinInput.sampled_energy, #[
      `SymmetryOrder.Radial.EinsteinInput.conserved,
      `SymmetryOrder.Radial.EinsteinInput.gravitational_energy,
      `SymmetryOrder.Radial.EinsteinInput.static_law,
      `SymmetryOrder.Radial.Operational.lapse_fixed,
      `SymmetryOrder.Radial.EinsteinInput.sampled_sharp]),
    (`SymmetryOrder.Radial.Frame.Turn.Valid, #[
      `SymmetryOrder.Radial.Frame.Jet.coupling,
      `SymmetryOrder.Radial.Frame.Turn.reading,
      `SymmetryOrder.Radial.Frame.Jet.spin,
      `SymmetryOrder.Radial.Apparatus,
      `SymmetryOrder.Radial.EinsteinInput.energy]),
    (`SymmetryOrder.Radial.EinsteinInput.gyroReport, #[
      `SymmetryOrder.Radial.Frame.Jet.coupling,
      `SymmetryOrder.Radial.EinsteinInput.station,
      `SymmetryOrder.Radial.EinsteinInput.sum,
      `SymmetryOrder.Radial.EinsteinInput.energy,
      `SymmetryOrder.Radial.EinsteinInput.reports,
      `SymmetryOrder.Radial.Cluster.tailBound,
      `SymmetryOrder.Radial.estimate]),
    (`SymmetryOrder.Radial.EinsteinInput.gyroscope_energy, #[
      `SymmetryOrder.Radial.EinsteinInput.timed,
      `SymmetryOrder.Radial.EinsteinInput.center_time,
      `SymmetryOrder.Radial.Operational.lapse_fixed]),
    (`SymmetryOrder.Density.HS.induced, #[
      `SymmetryOrder.Density.density_theorem,
      `SymmetryOrder.Density.Coordinates.Y,
      `SymmetryOrder.Density.spectral_theorem]),
    (`SymmetryOrder.Radial.EinsteinInput.sum, #[
      `SymmetryOrder.Radial.EinsteinInput.energy,
      `SymmetryOrder.Radial.EinsteinInput.reports,
      `SymmetryOrder.Radial.Data.energy,
      `SymmetryOrder.Radial.Data.reports,
      `SymmetryOrder.Radial.estimate]),
    (`SymmetryOrder.Radial.EinsteinInput.station, #[
      `SymmetryOrder.Radial.EinsteinInput.energy,
      `SymmetryOrder.Radial.EinsteinInput.sum,
      `SymmetryOrder.Radial.Data.energy,
      `SymmetryOrder.Radial.Data.totalRecord,
      `SymmetryOrder.Radial.estimate]),
    (`SymmetryOrder.Radial.EinsteinInput.energy, #[
      `SymmetryOrder.Radial.EinsteinInput.sum,
      `SymmetryOrder.Radial.EinsteinInput.reports,
      `SymmetryOrder.Radial.EinsteinInput.station,
      `SymmetryOrder.Radial.estimate]),
    (`SymmetryOrder.Radial.EinsteinInput.conserved, #[
      `SymmetryOrder.Radial.EinsteinInput.energy,
      `SymmetryOrder.Radial.EinsteinInput.reports,
      `SymmetryOrder.Radial.Cluster.tailBound,
      `SymmetryOrder.Radial.Operational.fixedSpace]),
    (`SymmetryOrder.Radial.EinsteinInput.gravitational_energy, #[
      `SymmetryOrder.Radial.Operational.lapse_fixed,
      `SymmetryOrder.Radial.EinsteinInput.static_law,
      `SymmetryOrder.Radial.Operational.static,
      `SymmetryOrder.Radial.Data.Clock.fixed]),
    (`SymmetryOrder.Radial.Operational.conservationLaw, #[
      `SymmetryOrder.Radial.Data.energy, `SymmetryOrder.Radial.Data.reports,
      `SymmetryOrder.Radial.Data.assigned, `SymmetryOrder.Radial.estimate,
      `SymmetryOrder.Radial.Cluster.tailBound, `SymmetryOrder.Radial.Operational.fixedSpace]),
    (`SymmetryOrder.Radial.Operational.conservation_theorem, #[
      `SymmetryOrder.Radial.Operational.lapse_fixed,
      `SymmetryOrder.Radial.Operational.fixed_signal,
      `SymmetryOrder.Radial.Operational.static,
      `SymmetryOrder.Radial.Operational.fixedSpace,
      `SymmetryOrder.Geometry.conserved_mass, `SymmetryOrder.Geometry.total_limit]),
    (`SymmetryOrder.Radial.Operational.law_of_fixed, #[
      `SymmetryOrder.Radial.Operational.lapse_fixed,
      `SymmetryOrder.Radial.Data.energy, `SymmetryOrder.Radial.Data.reports,
      `SymmetryOrder.Radial.estimate]),
    (`SymmetryOrder.Radial.Data.reports, #[
      `SymmetryOrder.Radial.Data.energy, `SymmetryOrder.Radial.Data.signalNorm,
      `SymmetryOrder.Radial.estimate]),
    (`SymmetryOrder.Radial.Data.signalNorm, #[
      `SymmetryOrder.Radial.Data.energy, `SymmetryOrder.Radial.Data.reports,
      `SymmetryOrder.Radial.estimate]),
    (`SymmetryOrder.Radial.Data.energy, #[
      `SymmetryOrder.Radial.Data.signalNorm, `SymmetryOrder.Radial.Data.reports,
      `SymmetryOrder.Radial.estimate]),
    (`SymmetryOrder.Radial.Operational.physical_energy, #[
      `SymmetryOrder.Radial.Operational.lapse_fixed,
      `SymmetryOrder.Radial.Operational.fixed_signal,
      `SymmetryOrder.Geometry.conserved_mass, `SymmetryOrder.Geometry.total_limit]),
    (`SymmetryOrder.Kraus.Extension.any_basis, #[
      `SymmetryOrder.Kraus.defect, `SymmetryOrder.Kraus.theorem2,
      `SymmetryOrder.Kraus.theorem3]),
    (`SymmetryOrder.Radial.EinsteinInput.similarTail, #[
      `SymmetryOrder.Radial.EinsteinInput.energy,
      `SymmetryOrder.Radial.EinsteinInput.reports,
      `SymmetryOrder.Radial.EinsteinInput.fixed_limit,
      `SymmetryOrder.Radial.EinsteinInput.energy_scales,
      `SymmetryOrder.Radial.estimate]),
    (`SymmetryOrder.Radial.EinsteinInput.shapeGap, #[
      `SymmetryOrder.Radial.EinsteinInput.energy,
      `SymmetryOrder.Radial.EinsteinInput.reports,
      `SymmetryOrder.Radial.EinsteinInput.proportional_iff,
      `SymmetryOrder.Radial.estimate]),
    (`SymmetryOrder.Radial.EinsteinInput.energy_scales, #[
      `SymmetryOrder.Radial.EinsteinInput.static_law,
      `SymmetryOrder.Radial.EinsteinInput.gravitational_energy,
      `SymmetryOrder.Radial.EinsteinInput.sampled_energy,
      `SymmetryOrder.Radial.EinsteinInput.scale_rigid]),
    (`SymmetryOrder.Radial.Friedmann.S, #[
      `SymmetryOrder.Radial.Friedmann.matter,
      `SymmetryOrder.Radial.Friedmann.mass,
      `SymmetryOrder.Radial.Friedmann.equations,
      `SymmetryOrder.Radial.Friedmann.light,
      `SymmetryOrder.Radial.Friedmann.dust]),
    (`SymmetryOrder.Radial.Friedmann.O, #[
      `SymmetryOrder.Radial.Friedmann.matter,
      `SymmetryOrder.Radial.Friedmann.mass,
      `SymmetryOrder.Radial.Friedmann.equations,
      `SymmetryOrder.Radial.Friedmann.light,
      `SymmetryOrder.Radial.Friedmann.dust]),
    (`SymmetryOrder.Radial.GrowingCircle.D, #[
      `SymmetryOrder.Radial.EinsteinInput.energy,
      `SymmetryOrder.Radial.GrowingCircle.counterexample,
      `SymmetryOrder.Radial.GrowingCircle.source,
      `SymmetryOrder.Radial.GrowingCircle.log_value]),
    (`SymmetryOrder.Kraus.Swap.twirl, #[
      `SymmetryOrder.Kraus.Swap.W,
      `SymmetryOrder.Kraus.Swap.read,
      `SymmetryOrder.Kraus.Swap.readings]),
    (`SymmetryOrder.Radial.Frame.Separated.mass, #[
      `SymmetryOrder.Radial.Frame.Separated.einstein,
      `SymmetryOrder.Radial.Frame.Separated.onSlab,
      `SymmetryOrder.Radial.Frame.Separated.rateOfMass,
      `SymmetryOrder.Radial.Frame.Separated.integrated,
      `SymmetryOrder.Radial.LocalRecovery.measured]),
    (`SymmetryOrder.Radial.Frame.Separated.onSlab, #[
      `SymmetryOrder.Radial.Frame.Separated.mass,
      `SymmetryOrder.Radial.Frame.Separated.end_iff,
      `SymmetryOrder.Radial.LocalRecovery.measured]),
    (`SymmetryOrder.Radial.LocalRecovery.measured, #[
      `SymmetryOrder.Radial.Frame.Separated.mass,
      `SymmetryOrder.Radial.Frame.Separated.integrated,
      `SymmetryOrder.Radial.Frame.Separated.onSlab,
      `SymmetryOrder.Radial.LocalRecovery.balance]),
    (`SymmetryOrder.Radial.Frame.Separated.rateOfMass, #[
      `SymmetryOrder.Radial.Frame.Separated.mass,
      `SymmetryOrder.Radial.Frame.Separated.integrated,
      `SymmetryOrder.Radial.LocalRecovery.measured]),
    (`SymmetryOrder.Radial.DilationEnd.scale_iff, #[
      `SymmetryOrder.Radial.DilationEnd.vanishing,
      `SymmetryOrder.Radial.DilationEnd.outer,
      `SymmetryOrder.Radial.Frame.Separated.end_iff,
      `SymmetryOrder.Radial.DilationEnd.no_positive_coasting]),
    (`SymmetryOrder.Radial.DilationEnd.outer, #[
      `SymmetryOrder.Radial.Frame.Separated.mass,
      `SymmetryOrder.Radial.DilationEnd.scale_iff,
      `SymmetryOrder.Radial.DilationEnd.vanishing,
      `SymmetryOrder.Radial.DilationEnd.ratio]),
    (`SymmetryOrder.Radial.DilationEnd.outward, #[
      `SymmetryOrder.Radial.DilationEnd.zero_accel,
      `SymmetryOrder.Radial.DilationEnd.nonpositive,
      `SymmetryOrder.Radial.DilationEnd.nonnegative,
      `SymmetryOrder.Radial.DilationEnd.outer,
      `SymmetryOrder.Radial.DilationEnd.null_formula,
      `SymmetryOrder.Radial.DilationEnd.tangent_formula]),
    (`SymmetryOrder.Radial.DilationEnd.nonpositive, #[
      `SymmetryOrder.Radial.DilationEnd.nonnegative,
      `SymmetryOrder.Radial.DilationEnd.tangent_formula,
      `SymmetryOrder.Radial.DilationEnd.product_deriv,
      `SymmetryOrder.Radial.DilationEnd.Example.family]),
    (`SymmetryOrder.Radial.DilationEnd.nonnegative, #[
      `SymmetryOrder.Radial.DilationEnd.nonpositive,
      `SymmetryOrder.Radial.DilationEnd.no_positive_coasting,
      `SymmetryOrder.Radial.DilationEnd.null_formula,
      `SymmetryOrder.Radial.DilationEnd.ratio_deriv,
      `SymmetryOrder.Radial.DilationEnd.Example.family]),
    (`SymmetryOrder.Radial.DilationEnd.Example.family, #[
      `SymmetryOrder.Radial.DilationEnd.nonnegative,
      `SymmetryOrder.Radial.DilationEnd.nonpositive,
      `SymmetryOrder.Radial.DilationEnd.vanishing,
      `SymmetryOrder.Radial.DilationEnd.scale_iff]),
    (`SymmetryOrder.Radial.FlatRadiation.reading, #[
      `SymmetryOrder.Radial.Frame.Separated.mass,
      `SymmetryOrder.Radial.Frame.Separated.rateOfMass,
      `SymmetryOrder.Radial.FlatRadiation.sphere_mass,
      `SymmetryOrder.Radial.FlatRadiation.counterexample])]
  for (root, blocked) in blocks do
    let seen ← closure c root
    for n in blocked do
      unless c.decls.contains n do throw <| IO.userError s!"Unknown declaration: {n}"
      if seen.contains n then throw <| IO.userError s!"Unwanted proof dependency: {root} -> {n}"
  IO.println s!"Separation checks passed: {blocks.size} dependency sets"

def run (details : Bool) : IO Unit := do
  initSearchPath (← findSysroot)
  let c ← readCorpus
  let mut upstream := #[]
  let mut count := 0
  for mod in c.modules do
    count := count + 1
    if details then IO.println s!"MODULE {mod}"
  for mod in c.upstream do
    upstream := upstream.push ({ module := mod } : Import)
  IO.println s!"Read {count} project modules, {c.decls.size} declarations"
  let base ← importModules upstream {} (trustLevel := 0)
  if base.header.moduleNames.any localModule then
    throw <| IO.userError "Project declaration in base environment"
  let mut names := #[]
  let mut workload := c.decls
  let mut copies := 0
  let mut theoremCount := 0
  for (n, ci) in c.decls do
    if let some baseInfo := base.find? n then
      -- A generic congruence lemma can also have been realized in an
      -- unrelated Mathlib module. Require identical theorem records.
      -- Replay the local proof under a *fresh* name even in this case.
      match baseInfo, ci with
      | .thmInfo original, .thmInfo localProof =>
        unless original == localProof do
          throw <| IO.userError s!"Conflicting upstream theorem: {n}"
        let fresh := `SymmetryOrderAuditReplay ++ n
        if base.contains fresh || workload.contains fresh then
          throw <| IO.userError s!"Name already used for replay: {fresh}"
        workload := (workload.erase n).insert fresh (.thmInfo { localProof with name := fresh })
        names := names.push fresh
        copies := copies + 1
      | _, _ => throw <| IO.userError s!"Already in base environment: {n}"
    else
      names := names.push n
    if let .thmInfo _ := ci then
      theoremCount := theoremCount + 1
      if details then
        IO.println s!"THEOREM {c.owners[n]!} {n}"
  checkProofs c details
  checkSeparation c
  if copies > 0 then
    IO.println s!"Identical upstream theorems replayed with fresh names: {copies}"
  unless workload.size == c.decls.size do throw <| IO.userError "Replay size mismatch"
  let env ← Environment.replay workload base
  for n in names do
    unless env.contains n do throw <| IO.userError s!"Declaration missing after replay: {n}"
  IO.println s!"Kernel replay passed: {names.size} declarations ({theoremCount} theorem constants)"
  let used := transitiveAxioms env names
  let allowed := #[`propext, `Classical.choice, `Quot.sound]
  for n in used do
    unless allowed.contains n do throw <| IO.userError s!"Unexpected axiom: {n}"
  IO.println s!"Transitive axioms: {used.map Name.toString |>.qsort (· < ·)}"
  IO.println "AUDIT OK"

end Audit

def main (args : List String) : IO Unit := do
  if !args.isEmpty && args != ["--list"] then throw <| IO.userError "Expected no arguments or --list"
  Audit.run (args == ["--list"])
