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
  checkLinks c details `SymmetryOrder.Rate.Experiment.residual #[
    `SymmetryOrder.Rate.Experiment.sum,
    `SymmetryOrder.Rate.Experiment.symmetric,
    `SymmetryOrder.Rate.Experiment.pooled,
    `SymmetryOrder.Rate.Experiment.rescale,
    `SymmetryOrder.Prediction.Trial.decompose,
    `SymmetryOrder.Prediction.Trial.best_residual]
  checkLinks c details `SymmetryOrder.Rate.Experiment.characterize #[
    `SymmetryOrder.Rate.Experiment.readings,
    `SymmetryOrder.Rate.Experiment.tilt,
    `SymmetryOrder.Rate.Experiment.circle,
    `SymmetryOrder.Rate.Experiment.inverse]
  checkLinks c details `SymmetryOrder.Rate.pooled_invariant #[
    `SymmetryOrder.Rate.cost_mix,
    `SymmetryOrder.Rate.flip_mix,
    `SymmetryOrder.Rate.right]
  checkLinks c details `SymmetryOrder.Rate.polar #[
    `SymmetryOrder.Rate.scale_sa,
    `SymmetryOrder.Rate.scale_square,
    `SymmetryOrder.Rate.real_map]
  checkLinks c details `SymmetryOrder.Rate.Slice.full #[
    `SymmetryOrder.Rate.Slice.deficit,
    `SymmetryOrder.Rate.Slice.mirror,
    `SymmetryOrder.Rate.Slice.equal_gain,
    `SymmetryOrder.Rate.Slice.restrict,
    `SymmetryOrder.Prediction.Trial.processing]
  checkLinks c details `SymmetryOrder.Rate.quantum #[
    `SymmetryOrder.Rate.Slice.conserved,
    `SymmetryOrder.Rate.Slice.full,
    `SymmetryOrder.Rate.complete_equiv,
    `SymmetryOrder.Rate.Slice.exact_data,
    `SymmetryOrder.Rate.quadratic,
    `SymmetryOrder.Rate.Experiment.sum]
  checkLinks c details `SymmetryOrder.Rate.classical_data #[
    `SymmetryOrder.Rate.Slice.conserved,
    `SymmetryOrder.Rate.Slice.full,
    `SymmetryOrder.Rate.complete_equiv,
    `SymmetryOrder.Rate.quadratic,
    `SymmetryOrder.Prediction.Classical.push]
  checkLinks c details `SymmetryOrder.Rate.erase #[
    `SymmetryOrder.Rate.Experiment.panel,
    `SymmetryOrder.Prediction.Point.distinct,
    `SymmetryOrder.Prediction.Point.same]
  checkLinks c details `SymmetryOrder.Rate.Test.iff_all #[
    `SymmetryOrder.Rate.Test.vanishing,
    `SymmetryOrder.Rate.Test.criterion,
    `SymmetryOrder.Rate.Test.limit,
    `SymmetryOrder.Rate.Test.upper,
    `SymmetryOrder.Rate.Test.lower,
    `SymmetryOrder.Rate.Test.scaled,
    `SymmetryOrder.Rate.Test.observed,
    `SymmetryOrder.Rate.Test.score,
    `SymmetryOrder.Rate.Test.formula,
    `SymmetryOrder.Rate.Test.positive,
    `SymmetryOrder.Rate.Test.centered,
    `SymmetryOrder.Rate.Test.pair,
    `SymmetryOrder.Rate.Test.translate,
    `SymmetryOrder.Rate.Slice.full,
    `SymmetryOrder.Rate.Experiment.panel]
  checkLinks c details `SymmetryOrder.Rate.Test.iff_weak #[
    `SymmetryOrder.Rate.Test.iff_all,
    `SymmetryOrder.Rate.Test.criterion,
    `SymmetryOrder.Rate.Test.limit,
    `SymmetryOrder.Rate.Test.positive]
  checkLinks c details `SymmetryOrder.Rate.Standard.unique #[
    `SymmetryOrder.Rate.Mixing.flat,
    `SymmetryOrder.Rate.Mixing.product,
    `SymmetryOrder.Rate.Mixing.axes,
    `SymmetryOrder.Rate.linear_blend,
    `SymmetryOrder.Rate.weak]
  checkLinks c details `SymmetryOrder.Rate.beyond #[
    `SymmetryOrder.Rate.Standard.unique,
    `SymmetryOrder.Rate.standard,
    `SymmetryOrder.Rate.Mixing.boost]
  checkLinks c details `SymmetryOrder.Rate.from_information #[
    `SymmetryOrder.Rate.rigid,
    `SymmetryOrder.Rate.Survey.static,
    `SymmetryOrder.Rate.Survey.settings,
    `SymmetryOrder.Rate.Survey.gains,
    `SymmetryOrder.Rate.identify,
    `SymmetryOrder.Rate.Cut.both,
    `SymmetryOrder.Rate.Cut.identify,
    `SymmetryOrder.Rate.Cut.expansion_integral,
    `SymmetryOrder.Rate.calibrate,
    `SymmetryOrder.Rate.Standard.unique,
    `SymmetryOrder.Rate.Mixing.flat,
    `SymmetryOrder.Rate.Mixing.product,
    `SymmetryOrder.Rate.Link.between,
    `SymmetryOrder.Rate.Link.decode,
    `SymmetryOrder.Rate.Link.transport,
    `SymmetryOrder.Rate.Slice.full,
    `SymmetryOrder.Rate.Slice.mirror,
    `SymmetryOrder.Rate.Experiment.symmetric,
    `SymmetryOrder.Prediction.Trial.decompose]
  checkLinks c details `SymmetryOrder.Rate.whole_change #[
    `SymmetryOrder.Rate.deform,
    `SymmetryOrder.Rate.Cut.growth,
    `SymmetryOrder.Rate.Survey.measured,
    `SymmetryOrder.Rate.Cut.surface,
    `SymmetryOrder.Rate.identify,
    `SymmetryOrder.Rate.change,
    `SymmetryOrder.Rate.triangle]
  checkLinks c details `SymmetryOrder.Rate.Directions.Tests.unique #[
    `SymmetryOrder.Rate.Directions.Tests.resolve,
    `SymmetryOrder.Rate.Directions.Tests.polar,
    `SymmetryOrder.Rate.Directions.Tests.intercept,
    `SymmetryOrder.Rate.Directions.Tests.parallelogram,
    `SymmetryOrder.Rate.Directions.Tests.scaled,
    `SymmetryOrder.Rate.Directions.Tests.scalar,
    `SymmetryOrder.Rate.Directions.Tests.lines,
    `SymmetryOrder.Rate.Directions.affine.sum,
    `SymmetryOrder.Rate.Standard.unique]
  checkLinks c details `SymmetryOrder.Rate.Directions.gauss #[
    `SymmetryOrder.Rate.Directions.Tests.resolve,
    `SymmetryOrder.Rate.Directions.determinant,
    `SymmetryOrder.Rate.Directions.Tests.intercept,
    `SymmetryOrder.Rate.Standard.unique]
  checkLinks c details `SymmetryOrder.Rate.Directions.sparse #[
    `SymmetryOrder.Rate.Directions.size,
    `SymmetryOrder.Rate.Directions.Tests.resolve,
    `SymmetryOrder.Rate.Experiment.readings,
    `SymmetryOrder.Prediction.Analyzer.unrestricted]
  checkLinks c details `SymmetryOrder.Rate.whole #[
    `SymmetryOrder.Rate.all_times,
    `SymmetryOrder.Rate.Directions.constant,
    `SymmetryOrder.Rate.Directions.Rods.conservation,
    `SymmetryOrder.Rate.Directions.Rods.readings,
    `SymmetryOrder.Rate.Directions.Rods.same,
    `SymmetryOrder.Rate.Directions.Rods.zero,
    `SymmetryOrder.Rate.Directions.Rods.field,
    `SymmetryOrder.Rate.Directions.Screen.local_rule,
    `SymmetryOrder.Rate.Directions.six,
    `SymmetryOrder.Rate.Directions.Tests.resolve,
    `SymmetryOrder.Rate.Directions.Tests.intercept,
    `SymmetryOrder.Rate.Directions.Tests.polar,
    `SymmetryOrder.Rate.Directions.Tests.scalar,
    `SymmetryOrder.Rate.Standard.unique,
    `SymmetryOrder.Rate.Mixing.flat,
    `SymmetryOrder.Rate.weak,
    `SymmetryOrder.Rate.Directions.read_det,
    `SymmetryOrder.Rate.Link.decode,
    `SymmetryOrder.Rate.Link.transport,
    `SymmetryOrder.Rate.Slice.conserved,
    `SymmetryOrder.Rate.Slice.full,
    `SymmetryOrder.Rate.Slice.deficit,
    `SymmetryOrder.Rate.Slice.mirror,
    `SymmetryOrder.Rate.Survey.gains,
    `SymmetryOrder.Rate.Test.pair,
    `SymmetryOrder.Rate.Test.translate,
    `SymmetryOrder.Rate.Experiment.symmetric,
    `SymmetryOrder.Prediction.Trial.decompose]
  checkLinks c details `SymmetryOrder.Rate.moving #[
    `SymmetryOrder.Rate.Directions.relation,
    `SymmetryOrder.Rate.Directions.history,
    `SymmetryOrder.Rate.Directions.perturb,
    `SymmetryOrder.Rate.Directions.Screen.scale,
    `SymmetryOrder.Rate.Directions.Screen.local_rule,
    `SymmetryOrder.Rate.Directions.six,
    `SymmetryOrder.Rate.change,
    `SymmetryOrder.Rate.triangle,
    `SymmetryOrder.Rate.Link.transport,
    `SymmetryOrder.Rate.Test.pair,
    `SymmetryOrder.Rate.Slice.full]
  checkLinks c details `SymmetryOrder.Rate.binding #[
    `SymmetryOrder.Rate.end_identity,
    `SymmetryOrder.Rate.monotone_end,
    `SymmetryOrder.Rate.recover_eq,
    `SymmetryOrder.Rate.Link.between,
    `SymmetryOrder.Radial.Slice.proper_split]
  checkLinks c details `SymmetryOrder.Rate.divergent #[
    `SymmetryOrder.Rate.end_identity,
    `SymmetryOrder.Rate.monotone_end,
    `SymmetryOrder.Radial.infinite_prediction,
    `SymmetryOrder.Radial.LogStar.proposition5]
  checkLinks c details `SymmetryOrder.Rate.closed #[
    `SymmetryOrder.Rate.round_profile,
    `SymmetryOrder.Rate.two_sides,
    `SymmetryOrder.Rate.calibrated_equator,
    `SymmetryOrder.Radial.ProperRound.two_caps,
    `SymmetryOrder.Radial.ProperRound.profile,
    `SymmetryOrder.Rate.Standard.unique,
    `SymmetryOrder.Rate.Link.decode]
  checkLinks c details `SymmetryOrder.Rate.resolve #[
    `SymmetryOrder.Rate.Link.across,
    `SymmetryOrder.Rate.Link.transport,
    `SymmetryOrder.Rate.Experiment.readings,
    `SymmetryOrder.Radial.ScalarCycle.gap,
    `SymmetryOrder.Radial.ScalarCycle.events]
  checkLinks c details `SymmetryOrder.Rate.predict #[
    `SymmetryOrder.Rate.forecast,
    `SymmetryOrder.Rate.gate,
    `SymmetryOrder.Rate.decreasing,
    `SymmetryOrder.Rate.bracket,
    `SymmetryOrder.Rate.partition_bounds,
    `SymmetryOrder.Rate.calibrated_equator,
    `SymmetryOrder.Rate.Link.decode,
    `SymmetryOrder.Rate.Link.transport,
    `SymmetryOrder.Rate.Ripple.result,
    `SymmetryOrder.Rate.Ripple.select,
    `SymmetryOrder.Rate.Ripple.crossing,
    `SymmetryOrder.Rate.Ripple.lower,
    `SymmetryOrder.Rate.Ripple.strip,
    `SymmetryOrder.Radial.Kinetic.Gas.source_from_tracks,
    `SymmetryOrder.Radial.Kinetic.Gas.tracking,
    `SymmetryOrder.Radial.Kinetic.redshift,
    `SymmetryOrder.Radial.Kinetic.first_integral,
    `SymmetryOrder.Radial.Kinetic.Gas.constraint_mass,
    `SymmetryOrder.Radial.Kinetic.Gas.predict,
    `SymmetryOrder.Radial.Frame.Separated.einstein_eq]
  checkLinks c details `SymmetryOrder.Rate.Ripple.unbounded #[
    `SymmetryOrder.Rate.Ripple.large,
    `SymmetryOrder.Rate.Ripple.trip,
    `SymmetryOrder.Rate.Ripple.lower,
    `SymmetryOrder.Rate.Ripple.antiderivative,
    `SymmetryOrder.Rate.Ripple.strip]
  checkLinks c details `SymmetryOrder.Rate.Shape.counterexample #[
    `SymmetryOrder.Rate.Shape.no_rule,
    `SymmetryOrder.Rate.Shape.gap,
    `SymmetryOrder.Rate.Shape.readings,
    `SymmetryOrder.Rate.Shape.shape_budget,
    `SymmetryOrder.Rate.Shape.gradient_sign,
    `SymmetryOrder.Rate.Shape.profiles,
    `SymmetryOrder.Rate.Shape.all_volumes,
    `SymmetryOrder.Rate.Shape.indistinguishable,
    `SymmetryOrder.Rate.Shape.solution,
    `SymmetryOrder.Rate.Shape.components,
    `SymmetryOrder.Rate.Shape.sectional,
    `SymmetryOrder.Rate.Shape.curvature_eq,
    `SymmetryOrder.Rate.Shape.diff_connection,
    `SymmetryOrder.Rate.Shape.acceleration,
    `SymmetryOrder.Rate.Shape.regular_source,
    `SymmetryOrder.Rate.Shape.bounds,
    `SymmetryOrder.Rate.Warp.dominant,
    `SymmetryOrder.Rate.Warp.material,
    `SymmetryOrder.Rate.Shape.momentum_band,
    `SymmetryOrder.Rate.Warp.einstein,
    `SymmetryOrder.Rate.Warp.contraction,
    `SymmetryOrder.Rate.Shape.tangential,
    `SymmetryOrder.Rate.Shape.radial,
    `SymmetryOrder.Rate.Shape.momentum]
  checkLinks c details `SymmetryOrder.Rate.Shape.material_equation #[
    `SymmetryOrder.Rate.Warp.reduced,
    `SymmetryOrder.Rate.Shape.equations,
    `SymmetryOrder.Rate.Warp.bianchi,
    `SymmetryOrder.Rate.Shape.time_density,
    `SymmetryOrder.Rate.Shape.space_pressure,
    `SymmetryOrder.Rate.Shape.time_flux,
    `SymmetryOrder.Rate.Shape.space_flux,
    `SymmetryOrder.Rate.Shape.temporal_K,
    `SymmetryOrder.Rate.Shape.temporal_L,
    `SymmetryOrder.Rate.Shape.spatial_K,
    `SymmetryOrder.Rate.Shape.spatial_s,
    `SymmetryOrder.Rate.Shape.spatial_v]
  checkLinks c details `SymmetryOrder.Rate.Shape.repair #[
    `SymmetryOrder.Rate.recover_eq,
    `SymmetryOrder.Rate.Link.between,
    `SymmetryOrder.Rate.Link.decode,
    `SymmetryOrder.Rate.Link.transport,
    `SymmetryOrder.Rate.Slice.full]
  checkLinks c details `SymmetryOrder.Rate.quantum_graph #[
    `SymmetryOrder.Rate.transported,
    `SymmetryOrder.Rate.partition,
    `SymmetryOrder.Rate.complete_equiv,
    `SymmetryOrder.Rate.Slice.full,
    `SymmetryOrder.Rate.quadratic,
    `SymmetryOrder.Prediction.Trial.decompose]
  checkLinks c details `SymmetryOrder.Rate.operator_limit #[
    `SymmetryOrder.Rate.Extension.on_normals,
    `SymmetryOrder.Rate.Lift.limit,
    `SymmetryOrder.Rate.Lift.sandwich,
    `SymmetryOrder.Rate.Lift.test,
    `SymmetryOrder.Rate.Representation.upper,
    `SymmetryOrder.Rate.Representation.lower,
    `SymmetryOrder.Rate.Representation.loss_eq,
    `SymmetryOrder.Rate.Link.transport,
    `SymmetryOrder.Rate.Standard.unique]
  checkLinks c details `SymmetryOrder.Rate.Representation.domain_limit #[
    `SymmetryOrder.Rate.Representation.domain_bound,
    `SymmetryOrder.Rate.Representation.complete_squares,
    `SymmetryOrder.Rate.Representation.upper,
    `SymmetryOrder.Rate.Representation.lower,
    `SymmetryOrder.Rate.Representation.loss_eq]
  checkLinks c details `SymmetryOrder.Rate.Spin.example_spin #[
    `SymmetryOrder.Rate.blind,
    `SymmetryOrder.Rate.partition,
    `SymmetryOrder.Rate.pair_mean,
    `SymmetryOrder.Rate.match_scores,
    `SymmetryOrder.Rate.Experiment.readings]
  checkLinks c details `SymmetryOrder.Rate.calibrated_copy #[
    `SymmetryOrder.Rate.mean_square,
    `SymmetryOrder.Rate.match_scores,
    `SymmetryOrder.Rate.effective,
    `SymmetryOrder.Rate.Link.decode,
    `SymmetryOrder.Rate.order_eq,
    `SymmetryOrder.Rate.mixed,
    `SymmetryOrder.Rate.Standard.unique]
  checkLinks c details `SymmetryOrder.Rate.QShape.conservation #[
    `SymmetryOrder.Rate.QShape.Geometry.frozen,
    `SymmetryOrder.Rate.QShape.same_data,
    `SymmetryOrder.Rate.QShape.reconstruction,
    `SymmetryOrder.Rate.QShape.component,
    `SymmetryOrder.Rate.QShape.expect,
    `SymmetryOrder.Rate.QShape.split,
    `SymmetryOrder.Rate.QShape.squares,
    `SymmetryOrder.Rate.mean_square,
    `SymmetryOrder.Rate.pair_mean,
    `SymmetryOrder.Rate.mixed,
    `SymmetryOrder.Rate.Link.transport,
    `SymmetryOrder.Rate.Slice.full,
    `SymmetryOrder.Rate.Directions.tests,
    `SymmetryOrder.Rate.Directions.Tests.unique]
  checkLinks c details `SymmetryOrder.Rate.QShape.change #[
    `SymmetryOrder.Rate.QShape.reconstruction,
    `SymmetryOrder.Rate.QShape.component,
    `SymmetryOrder.Rate.QShape.expect,
    `SymmetryOrder.Rate.QShape.split,
    `SymmetryOrder.Rate.mean_square,
    `SymmetryOrder.Rate.Link.transport,
    `SymmetryOrder.Rate.Directions.Tests.unique]
  checkLinks c details `SymmetryOrder.Rate.Tomography.minimax #[
    `SymmetryOrder.Rate.Tomography.hidden,
    `SymmetryOrder.Rate.Tomography.order,
    `SymmetryOrder.Rate.Tomography.extend,
    `SymmetryOrder.Rate.Margin.dual,
    `SymmetryOrder.Rate.Margin.witness,
    `SymmetryOrder.Rate.Margin.shifts,
    `SymmetryOrder.Rate.Margin.diagonal,
    `SymmetryOrder.Rate.Tomography.to_order,
    `SymmetryOrder.Rate.Tomography.pooled,
    `SymmetryOrder.Rate.Tomography.variance,
    `SymmetryOrder.Rate.Tomography.interval,
    `SymmetryOrder.Rate.Tomography.widen]
  checkLinks c details `SymmetryOrder.Rate.Tomography.failure #[
    `SymmetryOrder.Rate.Tomography.minimax,
    `SymmetryOrder.Rate.Tomography.hidden,
    `SymmetryOrder.Rate.Tomography.visible,
    `SymmetryOrder.Rate.Tomography.invisible,
    `SymmetryOrder.Rate.Experiment.panel,
    `SymmetryOrder.Prediction.Trial.universal]
  checkLinks c details `SymmetryOrder.Rate.Tomography.cstar_iff #[
    `SymmetryOrder.Rate.Tomography.equivalent,
    `SymmetryOrder.Rate.Tomography.cstar,
    `SymmetryOrder.Rate.Tomography.certified,
    `SymmetryOrder.Rate.Tomography.complete,
    `SymmetryOrder.Rate.Tomography.uniform,
    `SymmetryOrder.Rate.Tomography.minimax,
    `SymmetryOrder.Rate.Tomography.necessary,
    `SymmetryOrder.Rate.Test.iff_all,
    `SymmetryOrder.Rate.Test.vanishing,
    `SymmetryOrder.Rate.Test.pair]
  checkLinks c details `SymmetryOrder.Rate.Tomography.Propagation.conserve #[
    `SymmetryOrder.Rate.Tomography.Propagation.forward,
    `SymmetryOrder.Rate.Tomography.Propagation.unique,
    `SymmetryOrder.Rate.Tomography.equivalent,
    `SymmetryOrder.Rate.Tomography.uniform,
    `SymmetryOrder.Rate.Test.iff_all]
  checkLinks c details `SymmetryOrder.Rate.Tomography.reference_iff #[
    `SymmetryOrder.Rate.Tomography.reference_pos,
    `SymmetryOrder.Rate.Tomography.signal,
    `SymmetryOrder.Rate.Tomography.invisible,
    `SymmetryOrder.Rate.Tomography.visible,
    `SymmetryOrder.Rate.Tomography.equivalent]
  checkLinks c details `SymmetryOrder.Rate.Tomography.stationary #[
    `SymmetryOrder.Rate.Tomography.anchor,
    `SymmetryOrder.Rate.Tomography.cstar_iff,
    `SymmetryOrder.Rate.Tomography.cstar,
    `SymmetryOrder.Rate.Tomography.complete,
    `SymmetryOrder.Rate.Tomography.uniform,
    `SymmetryOrder.Rate.Tomography.minimax,
    `SymmetryOrder.Rate.Tomography.hidden,
    `SymmetryOrder.Rate.Margin.dual,
    `SymmetryOrder.Rate.Tomography.visible,
    `SymmetryOrder.Rate.Test.iff_all,
    `SymmetryOrder.Rate.Test.vanishing,
    `SymmetryOrder.Rate.whole,
    `SymmetryOrder.Rate.all_times,
    `SymmetryOrder.Rate.Directions.constant,
    `SymmetryOrder.Rate.Directions.Rods.field,
    `SymmetryOrder.Rate.Directions.Rods.zero,
    `SymmetryOrder.Rate.Directions.Rods.readings,
    `SymmetryOrder.Rate.Directions.Rods.conservation,
    `SymmetryOrder.Rate.Directions.Screen.local_rule,
    `SymmetryOrder.Rate.Directions.six,
    `SymmetryOrder.Rate.Directions.Tests.resolve,
    `SymmetryOrder.Rate.Experiment.sum,
    `SymmetryOrder.Rate.Slice.full]
  checkLinks c details `SymmetryOrder.Rate.Tomography.evolution #[
    `SymmetryOrder.Rate.Tomography.anchor,
    `SymmetryOrder.Rate.Tomography.all_gains,
    `SymmetryOrder.Rate.Tomography.conserve,
    `SymmetryOrder.Rate.Tomography.complete,
    `SymmetryOrder.Rate.Tomography.cstar,
    `SymmetryOrder.Rate.Tomography.minimax,
    `SymmetryOrder.Rate.moving,
    `SymmetryOrder.Rate.Directions.relation,
    `SymmetryOrder.Rate.Directions.history,
    `SymmetryOrder.Rate.Directions.Screen.scale,
    `SymmetryOrder.Rate.Directions.perturb]
  checkLinks c details `SymmetryOrder.Rate.Tomography.quantum_fixed #[
    `SymmetryOrder.Rate.Tomography.anchor,
    `SymmetryOrder.Rate.Tomography.minimax,
    `SymmetryOrder.Rate.Tomography.complete,
    `SymmetryOrder.Rate.Tomography.cstar,
    `SymmetryOrder.Rate.QShape.conservation,
    `SymmetryOrder.Rate.QShape.reconstruction,
    `SymmetryOrder.Rate.QShape.Geometry.frozen,
    `SymmetryOrder.Rate.QShape.same_data,
    `SymmetryOrder.Rate.QShape.component,
    `SymmetryOrder.Rate.QShape.split,
    `SymmetryOrder.Rate.QShape.expect,
    `SymmetryOrder.Rate.Link.transport]
  checkLinks c details `SymmetryOrder.Rate.Tomography.quantum_change #[
    `SymmetryOrder.Rate.Tomography.anchor,
    `SymmetryOrder.Rate.Tomography.minimax,
    `SymmetryOrder.Rate.Tomography.complete,
    `SymmetryOrder.Rate.Tomography.cstar,
    `SymmetryOrder.Rate.QShape.change,
    `SymmetryOrder.Rate.QShape.expect,
    `SymmetryOrder.Rate.QShape.component,
    `SymmetryOrder.Rate.QShape.reconstruction]
  checkLinks c details `SymmetryOrder.Rate.Stretch.spatial #[
    `SymmetryOrder.Rate.Tomography.anchor,
    `SymmetryOrder.Rate.Tomography.complete,
    `SymmetryOrder.Rate.Tomography.minimax,
    `SymmetryOrder.Rate.Tomography.cstar,
    `SymmetryOrder.Rate.Stretch.combine,
    `SymmetryOrder.Rate.Stretch.split,
    `SymmetryOrder.Rate.Stretch.multiply,
    `SymmetryOrder.Rate.Stretch.Template.read,
    `SymmetryOrder.Rate.Stretch.Template.shape,
    `SymmetryOrder.Rate.Directions.Screen.local_rule,
    `SymmetryOrder.Rate.Directions.six,
    `SymmetryOrder.Rate.Directions.tests,
    `SymmetryOrder.Rate.Directions.Tests.resolve,
    `SymmetryOrder.Rate.Slice.full]
  checkLinks c details `SymmetryOrder.Rate.Stretch.quantum #[
    `SymmetryOrder.Rate.Tomography.anchor,
    `SymmetryOrder.Rate.Tomography.complete,
    `SymmetryOrder.Rate.Tomography.minimax,
    `SymmetryOrder.Rate.Tomography.cstar,
    `SymmetryOrder.Rate.Stretch.combine,
    `SymmetryOrder.Rate.Stretch.split,
    `SymmetryOrder.Rate.Stretch.multiply,
    `SymmetryOrder.Rate.Stretch.Quantum.read,
    `SymmetryOrder.Rate.Stretch.Quantum.shape,
    `SymmetryOrder.Rate.Stretch.Quantum.scale_filter,
    `SymmetryOrder.Rate.QShape.reconstruction,
    `SymmetryOrder.Rate.QShape.component,
    `SymmetryOrder.Rate.QShape.expect,
    `SymmetryOrder.Rate.QShape.split,
    `SymmetryOrder.Rate.Directions.Tests.unique]
  checkLinks c details `SymmetryOrder.Rate.Stretch.third #[
    `SymmetryOrder.Rate.Stretch.extrapolate]
  checkLinks c details `SymmetryOrder.Rate.Stretch.exceptional #[
    `SymmetryOrder.Rate.Stretch.difference,
    `SymmetryOrder.Rate.Stretch.multiply,
    `SymmetryOrder.Rate.Stretch.add_finite,
    `SymmetryOrder.Rate.triangle]
  checkLinks c details `SymmetryOrder.Rate.Ripple.optimal #[
    `SymmetryOrder.Rate.Ripple.volume,
    `SymmetryOrder.Rate.Ripple.area_bound,
    `SymmetryOrder.Rate.Ripple.angle_mean,
    `SymmetryOrder.Rate.Ripple.cosine_mean,
    `SymmetryOrder.Rate.Ripple.select,
    `SymmetryOrder.Rate.Ripple.trip,
    `SymmetryOrder.Rate.round_profile]
  checkLinks c details `SymmetryOrder.Rate.Cut.negative #[
    `SymmetryOrder.Rate.Cut.shear_penalty,
    `SymmetryOrder.Rate.Cut.trace,
    `SymmetryOrder.Rate.Cut.identify,
    `SymmetryOrder.Rate.Cut.expansion_integral]
  checkLinks c details `SymmetryOrder.Rate.Ripple.sampled_bound #[
    `SymmetryOrder.Rate.Ripple.tested,
    `SymmetryOrder.Rate.Ripple.Arc.checked,
    `SymmetryOrder.Rate.Ripple.Arc.estimate,
    `SymmetryOrder.Rate.Ripple.Arc.segment,
    `SymmetryOrder.Rate.Ripple.Pair.difference,
    `SymmetryOrder.Rate.Ripple.Pair.endpoint,
    `SymmetryOrder.Rate.Ripple.Tube.limit,
    `SymmetryOrder.Rate.Ripple.angle_mean,
    `SymmetryOrder.Rate.Ripple.cosine_mean,
    `SymmetryOrder.Rate.Ripple.area_bound]
  checkLinks c details `SymmetryOrder.Rate.Shape.Lens.comparison #[
    `SymmetryOrder.Rate.Shape.Lens.area_change,
    `SymmetryOrder.Rate.Shape.Lens.small_d,
    `SymmetryOrder.Rate.Shape.Lens.visit_bounds,
    `SymmetryOrder.Rate.Shape.Lens.stretch,
    `SymmetryOrder.Rate.Shape.Lens.Frame.bounds]
  checkLinks c details `SymmetryOrder.Rate.Shape.Lens.Leaf.integrated #[
    `SymmetryOrder.Rate.Shape.Lens.Leaf.images,
    `SymmetryOrder.Rate.Shape.Lens.Leaf.comparison_average,
    `SymmetryOrder.Rate.Shape.Lens.Leaf.zeroth,
    `SymmetryOrder.Rate.Shape.Lens.Leaf.mapped_volume,
    `SymmetryOrder.Rate.Shape.Lens.density,
    `SymmetryOrder.Rate.Shape.Lens.comparison,
    `SymmetryOrder.Rate.Ripple.sampled_bound,
    `SymmetryOrder.Rate.Ripple.Arc.segment,
    `SymmetryOrder.Rate.Ripple.Pair.endpoint,
    `SymmetryOrder.Rate.Ripple.Tube.limit]
  checkLinks c details `SymmetryOrder.Rate.Shape.Lens.Scans.bounds #[
    `SymmetryOrder.Rate.Shape.Lens.Scans.sweep,
    `SymmetryOrder.Rate.Shape.Lens.Leaf.half_mass,
    `SymmetryOrder.Rate.Shape.Lens.Leaf.integrated,
    `SymmetryOrder.Rate.Shape.Lens.Scans.upper,
    `SymmetryOrder.Rate.Shape.Lens.Scans.latitude_mass,
    `SymmetryOrder.Rate.Shape.Lens.Scans.crossing,
    `SymmetryOrder.Rate.Ripple.trip,
    `SymmetryOrder.Rate.Shape.profiles,
    `SymmetryOrder.Rate.Shape.readings,
    `SymmetryOrder.Rate.Shape.shape_budget,
    `SymmetryOrder.Rate.Shape.Lens.comparison,
    `SymmetryOrder.Rate.Ripple.sampled_bound]
  checkLinks c details `SymmetryOrder.Rate.Shape.Lens.Scans.counterexample #[
    `SymmetryOrder.Rate.Shape.Lens.Scans.separated,
    `SymmetryOrder.Rate.Shape.Lens.Scans.prediction_error,
    `SymmetryOrder.Rate.Shape.Lens.Scans.equal_inputs,
    `SymmetryOrder.Rate.Shape.Lens.same,
    `SymmetryOrder.Rate.Shape.Lens.Scans.bounds,
    `SymmetryOrder.Rate.Shape.Lens.Scans.crossing,
    `SymmetryOrder.Rate.Shape.Lens.Leaf.half_mass,
    `SymmetryOrder.Rate.Shape.Lens.Leaf.images,
    `SymmetryOrder.Rate.Shape.Lens.Leaf.mapped_volume,
    `SymmetryOrder.Rate.Shape.Lens.comparison,
    `SymmetryOrder.Rate.Shape.Lens.area_change,
    `SymmetryOrder.Rate.Ripple.Arc.estimate,
    `SymmetryOrder.Rate.Ripple.sampled_bound,
    `SymmetryOrder.Rate.Shape.counterexample,
    `SymmetryOrder.Rate.Shape.events,
    `SymmetryOrder.Rate.Shape.solution,
    `SymmetryOrder.Rate.Shape.all_volumes,
    `SymmetryOrder.Rate.Shape.regular_source,
    `SymmetryOrder.Rate.Shape.components,
    `SymmetryOrder.Radial.ScalarCycle.pair_bound]
  checkLinks c details `SymmetryOrder.Rate.Shape.Lens.Scans.gap_from_gains #[
    `SymmetryOrder.Rate.Shape.Lens.Scans.recovered,
    `SymmetryOrder.Rate.Shape.Lens.decoded,
    `SymmetryOrder.Rate.Shape.Lens.restriction,
    `SymmetryOrder.Rate.Link.decode,
    `SymmetryOrder.Rate.Link.transport,
    `SymmetryOrder.Rate.Slice.full,
    `SymmetryOrder.Rate.Tomography.anchor,
    `SymmetryOrder.Rate.Tomography.reference_pos,
    `SymmetryOrder.Rate.Tomography.complete,
    `SymmetryOrder.Rate.Tomography.cstar,
    `SymmetryOrder.Rate.Tomography.uniform,
    `SymmetryOrder.Rate.Tomography.minimax,
    `SymmetryOrder.Rate.Shape.Lens.Scans.separated,
    `SymmetryOrder.Rate.Shape.Lens.Scans.bounds,
    `SymmetryOrder.Rate.Shape.Lens.Leaf.integrated,
    `SymmetryOrder.Rate.Shape.Lens.area_change,
    `SymmetryOrder.Rate.Ripple.sampled_bound,
    `SymmetryOrder.Rate.Ripple.Arc.estimate,
    `SymmetryOrder.Rate.Shape.readings]

def checkSharp (c : Corpus) (details : Bool) : IO Unit := do
  checkLinks c details `SymmetryOrder.Rate.Shape.Sharp.Sampling.even #[
    `SymmetryOrder.Rate.Shape.Sharp.Sampling.deficit,
    `SymmetryOrder.Rate.Shape.Sharp.positive_kernel,
    `SymmetryOrder.Rate.Shape.Sharp.Sampling.area,
    `SymmetryOrder.Rate.Shape.Sharp.EvenWeight.endpoint,
    `SymmetryOrder.Rate.Shape.Sharp.EvenWeight.estimate,
    `SymmetryOrder.Rate.Shape.Sharp.EvenWeight.step,
    `SymmetryOrder.Rate.Ripple.Arc.segment,
    `SymmetryOrder.Rate.Ripple.angle_mean,
    `SymmetryOrder.Rate.Ripple.cosine_mean,
    `SymmetryOrder.Rate.Ripple.Tube.limit]
  checkLinks c details `SymmetryOrder.Rate.Shape.Sharp.Sampling.bias_bound #[
    `SymmetryOrder.Rate.Shape.Sharp.Sampling.bias_identity,
    `SymmetryOrder.Rate.Shape.Sharp.Sampling.mixed,
    `SymmetryOrder.Rate.Shape.Sharp.Mixed.shift,
    `SymmetryOrder.Rate.Shape.Sharp.Mixed.control,
    `SymmetryOrder.Rate.Shape.Sharp.Sampling.even,
    `SymmetryOrder.Rate.Shape.Sharp.Rates.small_sum,
    `SymmetryOrder.Rate.Shape.Sharp.Rates.recurs,
    `SymmetryOrder.Rate.Shape.Sharp.Rates.improve]
  checkLinks c details `SymmetryOrder.Rate.Shape.Sharp.Rates.gram #[
    `SymmetryOrder.Rate.Shape.Sharp.Rates.full,
    `SymmetryOrder.Rate.Shape.Sharp.Rates.residual,
    `SymmetryOrder.Rate.Shape.Sharp.Rates.interval,
    `SymmetryOrder.Rate.Shape.Sharp.Rates.coeff,
    `SymmetryOrder.Rate.Shape.Sharp.Rates.constants]
  checkLinks c details `SymmetryOrder.Rate.Shape.Sharp.Rates.compare #[
    `SymmetryOrder.Rate.Shape.Sharp.Rates.response,
    `SymmetryOrder.Rate.Shape.Sharp.Rates.normal,
    `SymmetryOrder.Rate.Shape.Sharp.Rates.slope,
    `SymmetryOrder.Rate.Shape.Sharp.Rates.coeff,
    `SymmetryOrder.Rate.Shape.Sharp.Rates.interval]
  checkLinks c details `SymmetryOrder.Rate.Shape.Sharp.separator #[
    `SymmetryOrder.Rate.Shape.Sharp.compare_averages,
    `SymmetryOrder.Rate.Shape.Sharp.Rates.compare,
    `SymmetryOrder.Rate.Shape.Sharp.Rates.floor_one,
    `SymmetryOrder.Rate.Shape.Sharp.Rates.negative,
    `SymmetryOrder.Rate.Shape.Sharp.Sampling.area,
    `SymmetryOrder.Rate.Shape.Sharp.Sampling.bias_bound,
    `SymmetryOrder.Rate.Shape.Sharp.Sampling.even,
    `SymmetryOrder.Rate.Shape.Sharp.Sampling.deficit,
    `SymmetryOrder.Rate.Shape.Sharp.positive_kernel,
    `SymmetryOrder.Rate.Shape.Sharp.EvenWeight.estimate,
    `SymmetryOrder.Rate.Shape.Sharp.absorb,
    `SymmetryOrder.Rate.Ripple.sampled_bound]
  checkLinks c details `SymmetryOrder.Rate.Shape.Sharp.Family.lower #[
    `SymmetryOrder.Rate.Shape.Sharp.Family.sweep,
    `SymmetryOrder.Rate.Shape.Sharp.Family.crossing,
    `SymmetryOrder.Rate.Shape.Sharp.separator,
    `SymmetryOrder.Rate.Ripple.trip,
    `SymmetryOrder.Rate.Shape.Sharp.Sampling.bias_bound,
    `SymmetryOrder.Rate.Shape.Sharp.Rates.compare]
  checkLinks c details `SymmetryOrder.Rate.Shape.Sharp.Family.Axes.costs #[
    `SymmetryOrder.Rate.Shape.Sharp.Family.Axes.east_mass,
    `SymmetryOrder.Rate.Shape.Sharp.Family.Axes.north_mass,
    `SymmetryOrder.Rate.Shape.Sharp.Uniform.average,
    `SymmetryOrder.Rate.Shape.Sharp.Rates.mean_value,
    `SymmetryOrder.Rate.Shape.Sharp.Rates.meridian_value,
    `SymmetryOrder.Rate.Shape.Sharp.Rates.latitude_value,
    `SymmetryOrder.Rate.Shape.Sharp.Curve.variation,
    `SymmetryOrder.Rate.Shape.Sharp.Curve.derivative,
    `SymmetryOrder.Rate.Shape.Sharp.Curve.increasing,
    `SymmetryOrder.Rate.Shape.Sharp.Rates.peaks]
  checkLinks c details `SymmetryOrder.Rate.Shape.Sharp.Family.two_speed #[
    `SymmetryOrder.Rate.Shape.Sharp.Family.exact_pair,
    `SymmetryOrder.Rate.Shape.Sharp.Family.lower,
    `SymmetryOrder.Rate.Shape.Sharp.Family.sweep,
    `SymmetryOrder.Rate.Shape.Sharp.Family.crossing,
    `SymmetryOrder.Rate.Shape.Sharp.Family.Axes.costs,
    `SymmetryOrder.Rate.Shape.Sharp.Uniform.average,
    `SymmetryOrder.Rate.Shape.Sharp.separator,
    `SymmetryOrder.Rate.Shape.Sharp.absorb,
    `SymmetryOrder.Rate.Shape.Sharp.Rates.compare,
    `SymmetryOrder.Rate.Shape.Sharp.EvenWeight.endpoint,
    `SymmetryOrder.Rate.Shape.Sharp.positive_kernel,
    `SymmetryOrder.Rate.Shape.Sharp.Sampling.bias_bound,
    `SymmetryOrder.Rate.Shape.Sharp.Curve.variation,
    `SymmetryOrder.Rate.Shape.Sharp.Rates.exact_form]
  checkLinks c details `SymmetryOrder.Rate.Shape.Sharp.optimized_gap #[
    `SymmetryOrder.Rate.Shape.Sharp.both,
    `SymmetryOrder.Rate.Shape.Sharp.visit_values,
    `SymmetryOrder.Rate.Shape.Sharp.same_energy,
    `SymmetryOrder.Rate.Shape.Sharp.Family.exact_pair,
    `SymmetryOrder.Rate.Shape.Sharp.Family.lower,
    `SymmetryOrder.Rate.Shape.Sharp.Family.Axes.costs,
    `SymmetryOrder.Rate.Shape.Sharp.Rates.compare,
    `SymmetryOrder.Rate.Shape.Sharp.Sampling.bias_bound,
    `SymmetryOrder.Rate.Shape.Sharp.Uniform.average]
  checkLinks c details `SymmetryOrder.Rate.Shape.Sharp.minimax #[
    `SymmetryOrder.Rate.Shape.Sharp.optimized_gap,
    `SymmetryOrder.Rate.Shape.Lens.Scans.equal_inputs,
    `SymmetryOrder.Rate.Shape.Lens.same,
    `SymmetryOrder.Rate.Shape.all_volumes,
    `SymmetryOrder.Rate.Shape.events]
  checkLinks c details `SymmetryOrder.Rate.Shape.Sharp.from_two #[
    `SymmetryOrder.Rate.Shape.Sharp.read,
    `SymmetryOrder.Rate.Shape.Sharp.branches,
    `SymmetryOrder.Rate.Link.decode,
    `SymmetryOrder.Rate.Link.transport,
    `SymmetryOrder.Rate.Tomography.anchor,
    `SymmetryOrder.Rate.Tomography.all_gains,
    `SymmetryOrder.Rate.Tomography.complete,
    `SymmetryOrder.Rate.Tomography.minimax,
    `SymmetryOrder.Rate.Shape.Sharp.Family.two_speed]
  checkLinks c details `SymmetryOrder.Rate.Shape.Sharp.physical #[
    `SymmetryOrder.Rate.Shape.Sharp.two_rods,
    `SymmetryOrder.Rate.Shape.Sharp.reversed,
    `SymmetryOrder.Rate.Shape.Sharp.rod_read,
    `SymmetryOrder.Rate.Shape.Sharp.polar,
    `SymmetryOrder.Rate.Shape.Sharp.branches,
    `SymmetryOrder.Rate.Link.decode,
    `SymmetryOrder.Rate.Link.transport,
    `SymmetryOrder.Rate.Slice.full,
    `SymmetryOrder.Rate.Tomography.anchor,
    `SymmetryOrder.Rate.Tomography.minimax,
    `SymmetryOrder.Rate.Tomography.uniform,
    `SymmetryOrder.Rate.Tomography.all_gains,
    `SymmetryOrder.Rate.Shape.Sharp.Family.two_speed,
    `SymmetryOrder.Rate.Shape.Sharp.Family.Axes.costs,
    `SymmetryOrder.Rate.Shape.Sharp.separator,
    `SymmetryOrder.Rate.Shape.Sharp.Sampling.bias_bound]
  checkLinks c details `SymmetryOrder.Rate.Shape.Sharp.Rod.fields #[
    `SymmetryOrder.Rate.Shape.solution,
    `SymmetryOrder.Rate.Shape.regular_source,
    `SymmetryOrder.Rate.Shape.components,
    `SymmetryOrder.Rate.Shape.material_equation,
    `SymmetryOrder.Rate.Shape.equations,
    `SymmetryOrder.Rate.Shape.bounds,
    `SymmetryOrder.Rate.Warp.dominant,
    `SymmetryOrder.Rate.Shape.Sharp.Rod.jet,
    `SymmetryOrder.Rate.Shape.Sharp.Rod.bands,
    `SymmetryOrder.Rate.Shape.Sharp.Rod.amplitudes,
    `SymmetryOrder.Rate.Shape.Sharp.Rod.harmonics]
  checkLinks c details `SymmetryOrder.Rate.Shape.Sharp.Rod.table #[
    `SymmetryOrder.Rate.Shape.Sharp.Rod.visits,
    `SymmetryOrder.Rate.Shape.Sharp.Rod.sample,
    `SymmetryOrder.Rate.Shape.Sharp.Rod.rounded,
    `SymmetryOrder.Rate.Shape.Sharp.exact_event,
    `SymmetryOrder.Rate.Shape.Sharp.identified,
    `SymmetryOrder.Rate.Shape.Sharp.Family.exact_pair,
    `SymmetryOrder.Rate.Shape.Sharp.Family.lower,
    `SymmetryOrder.Rate.Shape.Sharp.Family.Axes.costs,
    `SymmetryOrder.Rate.Shape.Sharp.Rod.thresholds]
  checkLinks c details `SymmetryOrder.Rate.Shape.Sharp.Rod.obstruction #[
    `SymmetryOrder.Rate.Shape.Sharp.Rod.fields,
    `SymmetryOrder.Rate.Shape.Sharp.Rod.one_probe,
    `SymmetryOrder.Rate.Shape.Sharp.Rod.floor,
    `SymmetryOrder.Rate.Shape.Sharp.Rod.spread,
    `SymmetryOrder.Rate.Shape.Sharp.Rod.paired,
    `SymmetryOrder.Rate.Shape.Sharp.Rod.repeats,
    `SymmetryOrder.Rate.Shape.Sharp.Rod.signal,
    `SymmetryOrder.Rate.Shape.Sharp.rod_read,
    `SymmetryOrder.Rate.Shape.Sharp.Rod.table,
    `SymmetryOrder.Rate.Shape.Sharp.Rod.visits,
    `SymmetryOrder.Rate.Shape.Sharp.Family.exact_pair,
    `SymmetryOrder.Rate.Shape.Sharp.separator,
    `SymmetryOrder.Rate.Shape.solution,
    `SymmetryOrder.Rate.Shape.material_equation,
    `SymmetryOrder.Rate.Warp.dominant]
  checkLinks c details `SymmetryOrder.Rate.Shape.Sharp.Rod.attains #[
    `SymmetryOrder.Rate.Shape.Sharp.Rod.sharp,
    `SymmetryOrder.Rate.Shape.Sharp.Rod.repeats,
    `SymmetryOrder.Rate.Shape.Sharp.Rod.signal,
    `SymmetryOrder.Rate.Shape.Sharp.Rod.table,
    `SymmetryOrder.Rate.Shape.Sharp.Family.exact_pair,
    `SymmetryOrder.Rate.Shape.Sharp.Rod.visits]
  checkLinks c details `SymmetryOrder.Rate.Shape.Sharp.Stability.optimal #[
    `SymmetryOrder.Rate.Shape.Sharp.Stability.stable,
    `SymmetryOrder.Rate.Shape.Sharp.Stability.mixed,
    `SymmetryOrder.Rate.Shape.Sharp.Stability.slope,
    `SymmetryOrder.Rate.Shape.Sharp.Stability.line,
    `SymmetryOrder.Rate.Shape.Sharp.Stability.other,
    `SymmetryOrder.Rate.Shape.Sharp.Stability.piece,
    `SymmetryOrder.Rate.Shape.Sharp.Stability.crossing,
    `SymmetryOrder.Rate.Shape.Sharp.Stability.displacement]
  checkLinks c details `SymmetryOrder.Rate.Shape.Sharp.Stability.normalized #[
    `SymmetryOrder.Rate.Shape.Sharp.Stability.invert,
    `SymmetryOrder.Rate.Shape.Sharp.Stability.stable,
    `SymmetryOrder.Rate.Shape.Sharp.Stability.slope,
    `SymmetryOrder.Rate.Shape.Sharp.Stability.other,
    `SymmetryOrder.Rate.Shape.Sharp.Stability.crossing,
    `SymmetryOrder.Rate.Shape.Sharp.Stability.piece,
    `SymmetryOrder.Rate.Shape.Sharp.Stability.box]

def checkDirectional0 (c : Corpus) (details : Bool) : IO Unit := do
  checkLinks c details `SymmetryOrder.Directional.Branch.isolated_pair #[
    `SymmetryOrder.Directional.Branch.full,
    `SymmetryOrder.Directional.Berger.tensor,
    `SymmetryOrder.Directional.Branch.obstruction,
    `SymmetryOrder.Directional.Branch.measured,
    `SymmetryOrder.Directional.Branch.dominant,
    `SymmetryOrder.Directional.Branch.solves,
    `SymmetryOrder.Directional.Branch.balance,
    `SymmetryOrder.Directional.Branch.dV,
    `SymmetryOrder.Directional.Branch.d_rate,
    `SymmetryOrder.Directional.Branch.d_scale,
    `SymmetryOrder.Directional.Branch.d_gate,
    `SymmetryOrder.Directional.Branch.floor_bound,
    `SymmetryOrder.Directional.Branch.identical,
    `SymmetryOrder.Directional.Axes.formula]
  checkLinks c details `SymmetryOrder.Directional.Branch.faithful #[
    `SymmetryOrder.Directional.Branch.identical,
    `SymmetryOrder.Directional.Branch.later,
    `SymmetryOrder.Directional.Branch.branching,
    `SymmetryOrder.Directional.Branch.separate,
    `SymmetryOrder.Directional.Branch.solves,
    `SymmetryOrder.Directional.Branch.dV]
  checkLinks c details `SymmetryOrder.Directional.Branch.steep #[
    `SymmetryOrder.Directional.Branch.dV,
    `SymmetryOrder.Directional.Branch.read_fourth,
    `SymmetryOrder.Directional.Branch.d_shift,
    `SymmetryOrder.Directional.Branch.inactive]
  checkLinks c details `SymmetryOrder.Directional.Response.propagate #[
    `SymmetryOrder.Directional.Response.finite_bound,
    `SymmetryOrder.Directional.Response.split_window,
    `SymmetryOrder.Directional.Response.add_stage,
    `SymmetryOrder.Directional.Response.descend,
    `SymmetryOrder.Directional.Response.shrink,
    `SymmetryOrder.Directional.Response.improve,
    `SymmetryOrder.Directional.Response.half,
    `SymmetryOrder.Directional.Response.high]
  checkLinks c details `SymmetryOrder.Directional.Response.finite #[
    `SymmetryOrder.Directional.Response.observed,
    `SymmetryOrder.Directional.Response.resolution,
    `SymmetryOrder.Directional.Response.doubling,
    `SymmetryOrder.Directional.Response.finite_data,
    `SymmetryOrder.Directional.Response.descend,
    `SymmetryOrder.Directional.Response.test,
    `SymmetryOrder.Directional.Response.difference]
  checkLinks c details `SymmetryOrder.Directional.Response.real_test #[
    `SymmetryOrder.Directional.Response.all_orders,
    `SymmetryOrder.Directional.Response.Binary.escaped,
    `SymmetryOrder.Directional.Response.Binary.fits,
    `SymmetryOrder.Directional.Response.law,
    `SymmetryOrder.Directional.Response.drive_bound,
    `SymmetryOrder.Directional.Response.ready,
    `SymmetryOrder.Directional.Response.off,
    `SymmetryOrder.Directional.Response.sharp,
    `SymmetryOrder.Directional.Response.smooth_pulse,
    `SymmetryOrder.Directional.Response.closed,
    `SymmetryOrder.Directional.Response.observed,
    `SymmetryOrder.Directional.Response.propagate,
    `SymmetryOrder.Directional.Response.unique]
  checkLinks c details `SymmetryOrder.Directional.Response.Network.full #[
    `SymmetryOrder.Directional.Response.closed,
    `SymmetryOrder.Directional.Response.propagate,
    `SymmetryOrder.Directional.Response.observed,
    `SymmetryOrder.Directional.Response.test,
    `SymmetryOrder.Directional.Response.difference]
  checkLinks c details `SymmetryOrder.Directional.Response.Network.identifies #[
    `SymmetryOrder.Directional.Response.Network.full,
    `SymmetryOrder.Directional.Response.determines_of_dense,
    `SymmetryOrder.Directional.Response.continuous,
    `SymmetryOrder.Directional.Response.contract_sa,
    `SymmetryOrder.Directional.Response.closed]
  checkLinks c details `SymmetryOrder.Directional.Response.Spin.tomography #[
    `SymmetryOrder.Directional.Response.commutators,
    `SymmetryOrder.Directional.Response.kick_bound,
    `SymmetryOrder.Directional.Response.Network.identifies,
    `SymmetryOrder.Directional.Response.divergent,
    `SymmetryOrder.Directional.Response.linear_ok]
  checkLinks c details `SymmetryOrder.Directional.Response.Quadratic.tomography #[
    `SymmetryOrder.Directional.Response.Quadratic.full,
    `SymmetryOrder.Directional.Response.lift_equation,
    `SymmetryOrder.Directional.Response.product,
    `SymmetryOrder.Directional.Response.weaken,
    `SymmetryOrder.Directional.Response.short,
    `SymmetryOrder.Directional.Response.evaluation,
    `SymmetryOrder.Directional.Response.closed,
    `SymmetryOrder.Directional.Response.divergent,
    `SymmetryOrder.Directional.Response.Expansion.row,
    `SymmetryOrder.Directional.Response.determines_of_dense]
  checkLinks c details `SymmetryOrder.Directional.Response.cauchy #[
    `SymmetryOrder.Directional.Response.tube,
    `SymmetryOrder.Directional.Response.silent_curve,
    `SymmetryOrder.Directional.Response.propagate,
    `SymmetryOrder.Directional.Response.divergent,
    `SymmetryOrder.Directional.Response.difference]
  checkLinks c details `SymmetryOrder.Directional.Field.Model.isolate #[
    `SymmetryOrder.Directional.Survey.nonlinear,
    `SymmetryOrder.Directional.Field.window,
    `SymmetryOrder.Directional.Field.bound,
    `SymmetryOrder.Directional.Field.row,
    `SymmetryOrder.Directional.Field.pair,
    `SymmetryOrder.Directional.Field.constant,
    `SymmetryOrder.Directional.Response.Quadratic.tomography,
    `SymmetryOrder.Directional.Response.lift_equation,
    `SymmetryOrder.Directional.Response.determines_of_dense]
  checkLinks c details `SymmetryOrder.Directional.Axes.all_lengths #[
    `SymmetryOrder.Directional.Axes.logarithm,
    `SymmetryOrder.Directional.Axes.ray_rate,
    `SymmetryOrder.Directional.Axes.combine,
    `SymmetryOrder.Radial.Directions.positive_sq]
  checkLinks c details `SymmetryOrder.Directional.Axes.shear_gain #[
    `SymmetryOrder.Directional.Axes.formula,
    `SymmetryOrder.Directional.Axes.split,
    `SymmetryOrder.Directional.Axes.g_sq,
    `SymmetryOrder.Rate.pair_mean]
  checkLinks c details `SymmetryOrder.Directional.Axes.rest #[
    `SymmetryOrder.Directional.Axes.zero,
    `SymmetryOrder.Directional.Axes.null,
    `SymmetryOrder.Directional.Axes.inverse,
    `SymmetryOrder.Directional.Axes.formula]
  checkLinks c details `SymmetryOrder.Directional.Axes.rotate #[
    `SymmetryOrder.Directional.Axes.matrix_rule,
    `SymmetryOrder.Directional.Axes.traces,
    `SymmetryOrder.Directional.Axes.energy]

def checkDirectional1 (c : Corpus) (details : Bool) : IO Unit := do
  checkLinks c details `SymmetryOrder.Directional.Axes.optimal #[
    `SymmetryOrder.Directional.Axes.traceless,
    `SymmetryOrder.Directional.Axes.average5]
  checkLinks c details `SymmetryOrder.Directional.Axes.seven #[
    `SymmetryOrder.Directional.Axes.calibrated,
    `SymmetryOrder.Directional.Axes.diff,
    `SymmetryOrder.Directional.Axes.inverse]
  checkLinks c details `SymmetryOrder.Directional.Axes.necessary #[
    `SymmetryOrder.Directional.Axes.too_few,
    `SymmetryOrder.Directional.Axes.orthogonal,
    `SymmetryOrder.Directional.Axes.mirror,
    `SymmetryOrder.Directional.Axes.onto]
  checkLinks c details `SymmetryOrder.Directional.Axes.independent #[
    `SymmetryOrder.Directional.Axes.eighth,
    `SymmetryOrder.Directional.Axes.opposite,
    `SymmetryOrder.Directional.Axes.seven]
  checkLinks c details `SymmetryOrder.Directional.Axes.dark_seven #[
    `SymmetryOrder.Directional.Axes.possible,
    `SymmetryOrder.Directional.Axes.double,
    `SymmetryOrder.Directional.Axes.reflected,
    `SymmetryOrder.Directional.Axes.flat_square,
    `SymmetryOrder.Directional.Axes.sphere,
    `SymmetryOrder.Directional.Axes.onto]
  checkLinks c details `SymmetryOrder.Directional.Axes.sharp #[
    `SymmetryOrder.Directional.Axes.scalar_bound,
    `SymmetryOrder.Directional.Axes.norm_decode,
    `SymmetryOrder.Directional.Axes.norm,
    `SymmetryOrder.Directional.Axes.linear]
  checkLinks c details `SymmetryOrder.Directional.Axes.saturation #[
    `SymmetryOrder.Directional.Axes.norm_decode,
    `SymmetryOrder.Directional.Axes.diff,
    `SymmetryOrder.Directional.Axes.recover]
  checkLinks c details `SymmetryOrder.Directional.Axes.rods #[
    `SymmetryOrder.Directional.Axes.all_lengths,
    `SymmetryOrder.Directional.Axes.logarithm,
    `SymmetryOrder.Directional.Axes.directions,
    `SymmetryOrder.Directional.Axes.roots,
    `SymmetryOrder.Directional.Axes.weights]
  checkLinks c details `SymmetryOrder.Directional.Survey.criterion #[
    `SymmetryOrder.Directional.Survey.iff_old,
    `SymmetryOrder.Directional.Survey.value,
    `SymmetryOrder.Rate.Tomography.equivalent,
    `SymmetryOrder.Rate.Tomography.necessary,
    `SymmetryOrder.Rate.Tomography.complete]
  checkLinks c details `SymmetryOrder.Directional.Survey.gravity #[
    `SymmetryOrder.Directional.Axes.restrict,
    `SymmetryOrder.Directional.Axes.tangent,
    `SymmetryOrder.Directional.Axes.shear_section,
    `SymmetryOrder.Rate.Directions.Tests.resolve]
  checkLinks c details `SymmetryOrder.Directional.Survey.stationary #[
    `SymmetryOrder.Directional.Survey.readout,
    `SymmetryOrder.Directional.Axes.fixed,
    `SymmetryOrder.Directional.Survey.gravity]
  checkLinks c details `SymmetryOrder.Directional.Survey.closed_system #[
    `SymmetryOrder.Directional.Survey.energy,
    `SymmetryOrder.Directional.Survey.isolate,
    `SymmetryOrder.Directional.Survey.criterion,
    `SymmetryOrder.Directional.Survey.lit,
    `SymmetryOrder.Directional.Survey.transfer,
    `SymmetryOrder.Directional.Survey.earlier,
    `SymmetryOrder.Directional.Survey.moving,
    `SymmetryOrder.Directional.Survey.stationary,
    `SymmetryOrder.Directional.Response.Network.identifies,
    `SymmetryOrder.Directional.Response.closed,
    `SymmetryOrder.Directional.Response.propagate,
    `SymmetryOrder.Directional.Axes.seven,
    `SymmetryOrder.Directional.Axes.shear_section,
    `SymmetryOrder.Rate.Directions.Tests.resolve,
    `SymmetryOrder.Rate.Tomography.signal]
  checkLinks c details `SymmetryOrder.Directional.Survey.field_system #[
    `SymmetryOrder.Directional.Survey.energy,
    `SymmetryOrder.Directional.Survey.nonlinear,
    `SymmetryOrder.Directional.Survey.moving,
    `SymmetryOrder.Directional.Survey.stationary,
    `SymmetryOrder.Directional.Response.Quadratic.tomography,
    `SymmetryOrder.Directional.Response.lift_equation,
    `SymmetryOrder.Directional.Response.product,
    `SymmetryOrder.Directional.Response.propagate]
  checkLinks c details `SymmetryOrder.Directional.Survey.quantum_system #[
    `SymmetryOrder.Directional.Survey.energy,
    `SymmetryOrder.Directional.Survey.spin,
    `SymmetryOrder.Directional.Survey.isolate,
    `SymmetryOrder.Directional.Response.commutators,
    `SymmetryOrder.Directional.Response.Network.identifies,
    `SymmetryOrder.Directional.Survey.transfer,
    `SymmetryOrder.Directional.Survey.moving,
    `SymmetryOrder.Directional.Survey.stationary]
  checkLinks c details `SymmetryOrder.Directional.Revisit.blind #[
    `SymmetryOrder.Directional.Revisit.codes,
    `SymmetryOrder.Directional.Axes.formula,
    `SymmetryOrder.Directional.Axes.split,
    `SymmetryOrder.Rate.Shape.Sharp.Rod.visits]
  checkLinks c details `SymmetryOrder.Directional.Revisit.resolves #[
    `SymmetryOrder.Directional.Revisit.arrives,
    `SymmetryOrder.Directional.Revisit.event,
    `SymmetryOrder.Directional.Axes.seven]

def checkDirectional2 (c : Corpus) (details : Bool) : IO Unit := do
  checkLinks c details `SymmetryOrder.Directional.Filtered.shear_gain #[
    `SymmetryOrder.Directional.Filtered.isotropic,
    `SymmetryOrder.Directional.Filtered.decomposition,
    `SymmetryOrder.Directional.Filtered.split6,
    `SymmetryOrder.Directional.Filtered.threefold,
    `SymmetryOrder.Directional.Filtered.avg,
    `SymmetryOrder.Directional.Filtered.settings]
  checkLinks c details `SymmetryOrder.Directional.Filtered.Pauli.blind #[
    `SymmetryOrder.Directional.Filtered.Pauli.distinguish,
    `SymmetryOrder.Directional.Filtered.Pauli.indistinguishable,
    `SymmetryOrder.Directional.Filtered.Pauli.algebra,
    `SymmetryOrder.Directional.Filtered.offsets,
    `SymmetryOrder.Directional.Filtered.decode,
    `SymmetryOrder.Directional.Filtered.settings]
  checkLinks c details `SymmetryOrder.Directional.Filtered.radius #[
    `SymmetryOrder.Directional.Filtered.interval,
    `SymmetryOrder.Directional.Filtered.boxes,
    `SymmetryOrder.Directional.Filtered.split6,
    `SymmetryOrder.Directional.Filtered.opposite,
    `SymmetryOrder.Directional.Filtered.avg]
  checkLinks c details `SymmetryOrder.Directional.Filtered.Twin.exact_range #[
    `SymmetryOrder.Directional.Filtered.interval,
    `SymmetryOrder.Directional.Filtered.Twin.reach,
    `SymmetryOrder.Directional.Filtered.Twin.pair,
    `SymmetryOrder.Directional.Filtered.Twin.every_shift,
    `SymmetryOrder.Directional.Filtered.Twin.marked]
  checkLinks c details `SymmetryOrder.Directional.Filtered.Twin.minimax #[
    `SymmetryOrder.Directional.Filtered.Twin.reach,
    `SymmetryOrder.Directional.Filtered.Twin.pair,
    `SymmetryOrder.Directional.Filtered.Twin.every_shift,
    `SymmetryOrder.Directional.Filtered.Twin.unbiased,
    `SymmetryOrder.Directional.Filtered.Twin.marked]
  checkLinks c details `SymmetryOrder.Directional.Filtered.Twin.minimum #[
    `SymmetryOrder.Directional.Filtered.Twin.obstruction,
    `SymmetryOrder.Directional.Axes.Two.fewer,
    `SymmetryOrder.Directional.Axes.Two.constant,
    `SymmetryOrder.Directional.Axes.Two.kernel,
    `SymmetryOrder.Directional.Axes.Two.gap,
    `SymmetryOrder.Directional.Axes.Two.even,
    `SymmetryOrder.Directional.Filtered.Twin.evaluate,
    `SymmetryOrder.Directional.Filtered.Twin.every_shift,
    `SymmetryOrder.Directional.Filtered.decode]
  checkLinks c details `SymmetryOrder.Directional.Filtered.change #[
    `SymmetryOrder.Rate.QShape.split,
    `SymmetryOrder.Directional.Filtered.decode,
    `SymmetryOrder.Directional.Filtered.measure,
    `SymmetryOrder.Rate.Directions.tests]
  checkLinks c details `SymmetryOrder.Directional.Filtered.chain #[
    `SymmetryOrder.Directional.Survey.isolate,
    `SymmetryOrder.Directional.Survey.lit,
    `SymmetryOrder.Directional.Response.Network.identifies,
    `SymmetryOrder.Directional.Filtered.control,
    `SymmetryOrder.Directional.Filtered.both,
    `SymmetryOrder.Directional.Filtered.exact_profile,
    `SymmetryOrder.Directional.Filtered.Instrument.unchanged,
    `SymmetryOrder.Directional.Filtered.directly,
    `SymmetryOrder.Directional.Filtered.decode,
    `SymmetryOrder.Directional.Filtered.measure]
  checkLinks c details `SymmetryOrder.Directional.Survey.from_rods #[
    `SymmetryOrder.Directional.Survey.equals,
    `SymmetryOrder.Directional.Axes.rods,
    `SymmetryOrder.Directional.Axes.all_lengths,
    `SymmetryOrder.Directional.Axes.directions,
    `SymmetryOrder.Directional.Survey.closed_system,
    `SymmetryOrder.Directional.Survey.energy,
    `SymmetryOrder.Directional.Survey.isolate,
    `SymmetryOrder.Directional.Response.Network.identifies,
    `SymmetryOrder.Directional.Response.propagate,
    `SymmetryOrder.Directional.Survey.moving,
    `SymmetryOrder.Directional.Survey.stationary,
    `SymmetryOrder.Directional.Survey.gravity,
    `SymmetryOrder.Directional.Survey.surface,
    `SymmetryOrder.Directional.Survey.earlier,
    `SymmetryOrder.Directional.Axes.seven,
    `SymmetryOrder.Rate.Directions.Tests.resolve]
  checkLinks c details `SymmetryOrder.Directional.Hopf.whole #[
    `SymmetryOrder.Directional.Hopf.mass,
    `SymmetryOrder.Directional.Hopf.tile,
    `SymmetryOrder.Directional.Hopf.energy_eq,
    `SymmetryOrder.Directional.Hopf.absolute,
    `SymmetryOrder.Directional.Hopf.positive,
    `SymmetryOrder.Directional.Hopf.ends,
    `SymmetryOrder.Rate.two_sides]
  checkLinks c details `SymmetryOrder.Directional.Hopf.two_totals #[
    `SymmetryOrder.Directional.Hopf.energy_eq,
    `SymmetryOrder.Directional.Hopf.factorization,
    `SymmetryOrder.Directional.Hopf.factor_gt,
    `SymmetryOrder.Rate.round_profile,
    `SymmetryOrder.Radial.ProperRound.profile]
  checkLinks c details `SymmetryOrder.Directional.Berger.At.full #[
    `SymmetryOrder.Directional.Berger.tensor,
    `SymmetryOrder.Directional.Berger.einstein]
  checkLinks c details `SymmetryOrder.Directional.Berger.forecast #[
    `SymmetryOrder.Directional.Berger.integrate,
    `SymmetryOrder.Directional.Berger.flux,
    `SymmetryOrder.Directional.Berger.rate,
    `SymmetryOrder.Directional.Berger.At.dy,
    `SymmetryOrder.Directional.Berger.off_shell]
  checkLinks c details `SymmetryOrder.Directional.Berger.Orbit.predict #[
    `SymmetryOrder.Directional.Berger.Orbit.unique,
    `SymmetryOrder.Directional.Berger.Orbit.system,
    `SymmetryOrder.Directional.Berger.Orbit.equation,
    `SymmetryOrder.Directional.Berger.At.dx,
    `SymmetryOrder.Directional.Berger.At.dy,
    `SymmetryOrder.Directional.Field.moves,
    `SymmetryOrder.Directional.Field.row,
    `SymmetryOrder.Directional.Field.bound,
    `SymmetryOrder.Directional.Response.propagate,
    `SymmetryOrder.Directional.Response.product]
  checkLinks c details `SymmetryOrder.Directional.Berger.Ensemble.chain #[
    `SymmetryOrder.Directional.Berger.Ensemble.inject,
    `SymmetryOrder.Directional.Berger.Orbit.predict,
    `SymmetryOrder.Directional.View.determines,
    `SymmetryOrder.Directional.View.history,
    `SymmetryOrder.Directional.View.embeds,
    `SymmetryOrder.Directional.View.positive,
    `SymmetryOrder.Directional.different,
    `SymmetryOrder.Directional.event,
    `SymmetryOrder.Directional.Hopf.two_methods,
    `SymmetryOrder.Directional.Hopf.measured,
    `SymmetryOrder.Directional.Hopf.horizontal_rod,
    `SymmetryOrder.Directional.Hopf.whole,
    `SymmetryOrder.Directional.Hopf.mass,
    `SymmetryOrder.Directional.Hopf.reconstruct_all,
    `SymmetryOrder.Directional.Survey.earlier,
    `SymmetryOrder.Directional.Axes.seven,
    `SymmetryOrder.Directional.Berger.forecast,
    `SymmetryOrder.Directional.Berger.flux]
  checkLinks c details `SymmetryOrder.Directional.Taub.vacuum #[
    `SymmetryOrder.Directional.Taub.temporal,
    `SymmetryOrder.Directional.Taub.du,
    `SymmetryOrder.Directional.Taub.dv,
    `SymmetryOrder.Directional.Taub.dq,
    `SymmetryOrder.Directional.Taub.first,
    `SymmetryOrder.Directional.Taub.next,
    `SymmetryOrder.Directional.Taub.horizontal,
    `SymmetryOrder.Directional.Taub.vertical,
    `SymmetryOrder.Directional.Taub.constraint]

def checkDirectional3 (c : Corpus) (details : Bool) : IO Unit := do
  checkLinks c details `SymmetryOrder.Directional.Taub.anchor_pair #[
    `SymmetryOrder.Directional.Taub.alpha,
    `SymmetryOrder.Directional.Taub.beta,
    `SymmetryOrder.Directional.Taub.initial,
    `SymmetryOrder.Directional.Taub.vacuum,
    `SymmetryOrder.Directional.Taub.readout,
    `SymmetryOrder.Directional.Hopf.regular]
  checkLinks c details `SymmetryOrder.Directional.Taub.equal #[
    `SymmetryOrder.Directional.Taub.pair,
    `SymmetryOrder.Directional.Taub.readout,
    `SymmetryOrder.Directional.Axes.formula]
  checkLinks c details `SymmetryOrder.Directional.Taub.no_factor #[
    `SymmetryOrder.Directional.Taub.collapse,
    `SymmetryOrder.Directional.Taub.unbounded,
    `SymmetryOrder.Directional.Taub.event,
    `SymmetryOrder.Directional.Taub.vacuum,
    `SymmetryOrder.Directional.Taub.ratio,
    `SymmetryOrder.Directional.Taub.energy_pos,
    `SymmetryOrder.Directional.Taub.form,
    `SymmetryOrder.Directional.Hopf.regular]
  checkLinks c details `SymmetryOrder.Directional.Taub.axis #[
    `SymmetryOrder.Directional.Taub.initial,
    `SymmetryOrder.Directional.Taub.event,
    `SymmetryOrder.Directional.Hopf.round,
    `SymmetryOrder.Directional.Hopf.horizontal_rod,
    `SymmetryOrder.Directional.Hopf.regular]
  checkLinks c details `SymmetryOrder.Directional.Berger.Matter.Path.reduce #[
    `SymmetryOrder.Directional.Berger.Matter.field_equations,
    `SymmetryOrder.Directional.Berger.tensor,
    `SymmetryOrder.Directional.Berger.Matter.components,
    `SymmetryOrder.Directional.Berger.Matter.contraction,
    `SymmetryOrder.Directional.Berger.Matter.source_free,
    `SymmetryOrder.Directional.Berger.Matter.exterior,
    `SymmetryOrder.Directional.Berger.Matter.Path.einstein,
    `SymmetryOrder.Directional.Berger.Matter.Path.maxwell,
    `SymmetryOrder.Directional.Berger.Matter.Path.proper]
  checkLinks c details `SymmetryOrder.Directional.Berger.Matter.Path.comoving #[
    `SymmetryOrder.Directional.Berger.Matter.Path.dust_rate,
    `SymmetryOrder.Directional.Berger.Matter.Path.photon,
    `SymmetryOrder.Directional.Berger.Matter.Path.constraint,
    `SymmetryOrder.Directional.Berger.Matter.divergence,
    `SymmetryOrder.Directional.Berger.Matter.work,
    `SymmetryOrder.Directional.Berger.Matter.Path.dy,
    `SymmetryOrder.Directional.Berger.Matter.Path.dx]
  checkLinks c details `SymmetryOrder.Directional.Berger.Matter.same #[
    `SymmetryOrder.Directional.Berger.Matter.Path.jet,
    `SymmetryOrder.Directional.Berger.Matter.smooth,
    `SymmetryOrder.Directional.Response.cauchy,
    `SymmetryOrder.Directional.Response.tube,
    `SymmetryOrder.Directional.Response.silent_curve,
    `SymmetryOrder.Directional.Response.propagate]
  checkLinks c details `SymmetryOrder.Directional.Berger.Matter.Path.forecast #[
    `SymmetryOrder.Directional.Berger.Matter.Path.integrate,
    `SymmetryOrder.Directional.Berger.Matter.Path.transport,
    `SymmetryOrder.Directional.Berger.Matter.Path.rate,
    `SymmetryOrder.Directional.Berger.Matter.difference,
    `SymmetryOrder.Directional.Berger.Matter.Path.photon,
    `SymmetryOrder.Directional.Berger.Matter.Path.dust_rate]
  checkLinks c details `SymmetryOrder.Directional.Berger.Matter.Laboratory.forced #[
    `SymmetryOrder.Directional.Berger.Matter.static_sources,
    `SymmetryOrder.Directional.Berger.Matter.field_equations,
    `SymmetryOrder.Directional.Berger.Matter.Laboratory.rest,
    `SymmetryOrder.Directional.Berger.tensor,
    `SymmetryOrder.Directional.Berger.Matter.components]
  checkLinks c details `SymmetryOrder.Directional.Berger.Matter.Laboratory.full #[
    `SymmetryOrder.Directional.Berger.Matter.Path.reduce,
    `SymmetryOrder.Directional.Berger.Matter.exterior,
    `SymmetryOrder.Directional.Berger.Matter.source_free,
    `SymmetryOrder.Directional.Berger.Matter.field_equations,
    `SymmetryOrder.Directional.Berger.tensor,
    `SymmetryOrder.Directional.Berger.Matter.Laboratory.balance,
    `SymmetryOrder.Directional.Berger.Matter.Laboratory.rest,
    `SymmetryOrder.Directional.Berger.Matter.Path.dust_rate,
    `SymmetryOrder.Directional.Berger.Matter.Sample.chain,
    `SymmetryOrder.Directional.Berger.Matter.same,
    `SymmetryOrder.Directional.Response.cauchy,
    `SymmetryOrder.Directional.Response.propagate,
    `SymmetryOrder.Directional.View.determines,
    `SymmetryOrder.Directional.View.history,
    `SymmetryOrder.Directional.View.positive,
    `SymmetryOrder.Directional.event,
    `SymmetryOrder.Directional.Hopf.reconstruct_all,
    `SymmetryOrder.Directional.Axes.seven,
    `SymmetryOrder.Directional.Hopf.whole,
    `SymmetryOrder.Directional.Berger.Matter.Path.instantaneous,
    `SymmetryOrder.Directional.Berger.Matter.Path.forecast]
  checkLinks c details `SymmetryOrder.Directional.Berger.Matter.Standing.stress_same #[
    `SymmetryOrder.Directional.Berger.Matter.Standing.same_metric,
    `SymmetryOrder.Directional.Berger.Matter.Standing.apart,
    `SymmetryOrder.Directional.Berger.Matter.Standing.energy,
    `SymmetryOrder.Directional.Berger.Matter.components,
    `SymmetryOrder.Directional.Berger.Matter.same]
  checkLinks c details `SymmetryOrder.Directional.Berger.Matter.Standing.observe_all #[
    `SymmetryOrder.Directional.Berger.Matter.Standing.control,
    `SymmetryOrder.Directional.Berger.Matter.Standing.distinct,
    `SymmetryOrder.Directional.Berger.Matter.Standing.positive,
    `SymmetryOrder.Directional.Berger.Matter.Sample.chain,
    `SymmetryOrder.Directional.View.history,
    `SymmetryOrder.Directional.event]
  checkLinks c details `SymmetryOrder.Directional.Berger.Matter.Standing.realized #[
    `SymmetryOrder.Directional.Berger.Matter.Standing.moving,
    `SymmetryOrder.Directional.Berger.Matter.Standing.rotation,
    `SymmetryOrder.Directional.Berger.Matter.Standing.solves,
    `SymmetryOrder.Directional.Berger.Matter.Standing.density,
    `SymmetryOrder.Directional.Berger.Matter.Standing.apart,
    `SymmetryOrder.Directional.Berger.Matter.positive_energy,
    `SymmetryOrder.Directional.Berger.Matter.Laboratory.full,
    `SymmetryOrder.Directional.Berger.Matter.source_free,
    `SymmetryOrder.Directional.Berger.Matter.field_equations,
    `SymmetryOrder.Directional.Berger.Matter.same,
    `SymmetryOrder.Directional.Response.tube,
    `SymmetryOrder.Directional.View.determines,
    `SymmetryOrder.Directional.View.history,
    `SymmetryOrder.Directional.event,
    `SymmetryOrder.Directional.Hopf.whole,
    `SymmetryOrder.Directional.Berger.Matter.Path.forecast]
  checkLinks c details `SymmetryOrder.Directional.Taub.crossing #[
    `SymmetryOrder.Directional.Taub.along,
    `SymmetryOrder.Directional.Taub.magnetic,
    `SymmetryOrder.Directional.Taub.values,
    `SymmetryOrder.Directional.Taub.vacuum,
    `SymmetryOrder.Directional.Taub.window,
    `SymmetryOrder.Directional.Berger.transverse,
    `SymmetryOrder.Directional.Berger.turning,
    `SymmetryOrder.Directional.Berger.cusp,
    `SymmetryOrder.Directional.Berger.rate,
    `SymmetryOrder.Directional.Berger.At.proper]
  checkLinks c details `SymmetryOrder.Directional.Outer.separates #[
    `SymmetryOrder.Directional.Outer.gap,
    `SymmetryOrder.Directional.Outer.plummer,
    `SymmetryOrder.Directional.Outer.logarithmic,
    `SymmetryOrder.Radial.radius_of_cube]
  checkLinks c details `SymmetryOrder.Directional.Outer.radial #[
    `SymmetryOrder.Directional.Outer.local_meter,
    `SymmetryOrder.Directional.Survey.earlier,
    `SymmetryOrder.Directional.Axes.seven,
    `SymmetryOrder.Rate.monotone_end,
    `SymmetryOrder.Radial.Slice.energy_identity,
    `SymmetryOrder.Radial.Data.massEnergy_eq,
    `SymmetryOrder.Radial.EinsteinInput.energy_eq]

def checkDirectional4 (c : Corpus) (details : Bool) : IO Unit := do
  checkLinks c details `SymmetryOrder.Directional.Outer.compare #[
    `SymmetryOrder.Directional.Outer.separates,
    `SymmetryOrder.Directional.Outer.quiet,
    `SymmetryOrder.Directional.View.determines,
    `SymmetryOrder.Directional.View.equal,
    `SymmetryOrder.Directional.View.positive,
    `SymmetryOrder.Directional.event,
    `SymmetryOrder.Directional.Outer.temporal,
    `SymmetryOrder.Directional.Outer.radial,
    `SymmetryOrder.Directional.Outer.finite,
    `SymmetryOrder.Directional.Outer.infinite,
    `SymmetryOrder.Radial.Plummer.finite_metric,
    `SymmetryOrder.Radial.LogStar.infinite_metric]
  checkLinks c details `SymmetryOrder.Directional.Berger.Output.coupled #[
    `SymmetryOrder.Directional.Berger.Output.general,
    `SymmetryOrder.Directional.Berger.Output.identity,
    `SymmetryOrder.Directional.Berger.Output.area,
    `SymmetryOrder.Directional.Berger.Matter.Path.rate,
    `SymmetryOrder.Directional.Berger.Matter.Path.constraint,
    `SymmetryOrder.Directional.Berger.Matter.difference]
  checkLinks c details `SymmetryOrder.Directional.Berger.Output.test #[
    `SymmetryOrder.Directional.Berger.Output.criterion,
    `SymmetryOrder.Directional.Berger.Output.coupled,
    `SymmetryOrder.Directional.Berger.Output.flat,
    `SymmetryOrder.Directional.Berger.Output.absolute,
    `SymmetryOrder.Directional.Berger.Output.off_zero,
    `SymmetryOrder.Directional.Berger.cusp]
  checkLinks c details `SymmetryOrder.Directional.Berger.Matter.Laboratory.power_test #[
    `SymmetryOrder.Directional.Berger.Matter.Laboratory.read_eq,
    `SymmetryOrder.Directional.Berger.Matter.Laboratory.infer_dust,
    `SymmetryOrder.Directional.Berger.Matter.Laboratory.full,
    `SymmetryOrder.Directional.Berger.Output.test,
    `SymmetryOrder.Directional.Berger.Output.coupled,
    `SymmetryOrder.Directional.Berger.Output.flat,
    `SymmetryOrder.Directional.Berger.Output.area,
    `SymmetryOrder.Directional.Berger.Matter.Path.reduce,
    `SymmetryOrder.Directional.Berger.Matter.same,
    `SymmetryOrder.Directional.View.history,
    `SymmetryOrder.Directional.View.positive,
    `SymmetryOrder.Directional.Hopf.reconstruct_all,
    `SymmetryOrder.Directional.Hopf.whole]
  checkLinks c details `SymmetryOrder.Directional.Berger.Output.descends #[
    `SymmetryOrder.Directional.Berger.Output.level_rate,
    `SymmetryOrder.Directional.Berger.Output.opposite,
    `SymmetryOrder.Directional.Berger.Output.same_rate,
    `SymmetryOrder.Directional.Berger.At.dy,
    `SymmetryOrder.Directional.Berger.rate,
    `SymmetryOrder.Directional.Berger.off_shell]
  checkLinks c details `SymmetryOrder.Directional.Berger.Output.zero_crossing #[
    `SymmetryOrder.Directional.Berger.Output.factors,
    `SymmetryOrder.Directional.Berger.Output.descends,
    `SymmetryOrder.Directional.Berger.Output.vacuum,
    `SymmetryOrder.Directional.Berger.cusp,
    `SymmetryOrder.Directional.Berger.Output.absolute]
  checkLinks c details `SymmetryOrder.Directional.Berger.Output.maximum #[
    `SymmetryOrder.Directional.Berger.Output.ledger,
    `SymmetryOrder.Directional.Berger.Output.stationary,
    `SymmetryOrder.Directional.Berger.Output.descends,
    `SymmetryOrder.Directional.Berger.Output.zero_crossing,
    `SymmetryOrder.Directional.Berger.Output.peak_test,
    `SymmetryOrder.Directional.Berger.Output.off_zero,
    `SymmetryOrder.Directional.Berger.Output.vacuum,
    `SymmetryOrder.Directional.Berger.Output.product]
  checkLinks c details `SymmetryOrder.Directional.Berger.Ensemble.drift #[
    `SymmetryOrder.Directional.Berger.Ensemble.decodes,
    `SymmetryOrder.Directional.Berger.Ensemble.chain,
    `SymmetryOrder.Directional.Berger.Output.no_plateau,
    `SymmetryOrder.Directional.Berger.Output.maximum,
    `SymmetryOrder.Directional.Berger.Output.zero_crossing,
    `SymmetryOrder.Directional.Berger.Output.peak_test,
    `SymmetryOrder.Directional.View.equal,
    `SymmetryOrder.Directional.View.positive,
    `SymmetryOrder.Directional.Hopf.two_methods,
    `SymmetryOrder.Directional.Hopf.whole]
  checkLinks c details `SymmetryOrder.Directional.Taub.synchronized #[
    `SymmetryOrder.Directional.Taub.apart,
    `SymmetryOrder.Directional.Taub.calibrated,
    `SymmetryOrder.Directional.Taub.event,
    `SymmetryOrder.Directional.Taub.vacuum,
    `SymmetryOrder.Directional.Berger.Orbit.synchronize,
    `SymmetryOrder.Directional.Berger.Orbit.change]
  checkLinks c details `SymmetryOrder.Directional.Taub.two_histories #[
    `SymmetryOrder.Directional.Taub.synchronized,
    `SymmetryOrder.Directional.Taub.at_origin,
    `SymmetryOrder.Directional.Taub.ratio,
    `SymmetryOrder.Directional.Taub.equal,
    `SymmetryOrder.Directional.Berger.Ensemble.drift,
    `SymmetryOrder.Directional.Berger.Ensemble.inject,
    `SymmetryOrder.Directional.Berger.Orbit.predict,
    `SymmetryOrder.Directional.Berger.Output.maximum,
    `SymmetryOrder.Directional.Berger.Matter.Standing.control,
    `SymmetryOrder.Directional.Hopf.whole,
    `SymmetryOrder.Directional.View.history]
  checkLinks c details `SymmetryOrder.Directional.Berger.Trace.reads #[
    `SymmetryOrder.Directional.Berger.Trace.dq,
    `SymmetryOrder.Directional.Berger.Trace.dq₁,
    `SymmetryOrder.Directional.Berger.Trace.dq₂,
    `SymmetryOrder.Directional.Berger.Trace.dm₁,
    `SymmetryOrder.Directional.Berger.Trace.dw₂,
    `SymmetryOrder.Directional.Berger.Trace.mean_rate,
    `SymmetryOrder.Directional.Berger.Trace.shear_rate,
    `SymmetryOrder.Directional.Berger.Trace.derivativeB]
  checkLinks c details `SymmetryOrder.Directional.Berger.Trace.invert #[
    `SymmetryOrder.Directional.Berger.Trace.round,
    `SymmetryOrder.Directional.Berger.Trace.algebra,
    `SymmetryOrder.Directional.Berger.Trace.coefficients,
    `SymmetryOrder.Directional.Berger.Trace.at_round,
    `SymmetryOrder.Directional.Berger.Trace.reads,
    `SymmetryOrder.Directional.Berger.Trace.dm₁]
  checkLinks c details `SymmetryOrder.Directional.Berger.Trace.found #[
    `SymmetryOrder.Directional.Berger.Trace.polynomial,
    `SymmetryOrder.Directional.Berger.Trace.selects,
    `SymmetryOrder.Directional.Berger.Trace.either_root,
    `SymmetryOrder.Directional.Berger.Trace.unique_root,
    `SymmetryOrder.Directional.Berger.Trace.round,
    `SymmetryOrder.Directional.Berger.Trace.coefficients,
    `SymmetryOrder.Directional.Berger.Trace.reads]
  checkLinks c details `SymmetryOrder.Directional.Berger.Trace.timed #[
    `SymmetryOrder.Directional.Berger.Trace.complete,
    `SymmetryOrder.Directional.Berger.Trace.on_window,
    `SymmetryOrder.Directional.Berger.Trace.evaluates,
    `SymmetryOrder.Directional.Berger.Trace.measured,
    `SymmetryOrder.Directional.Berger.Trace.invert,
    `SymmetryOrder.Directional.Berger.Trace.found,
    `SymmetryOrder.Directional.Berger.Trace.unique_root,
    `SymmetryOrder.Directional.Berger.Trace.reads,
    `SymmetryOrder.Directional.Berger.Ensemble.decodes,
    `SymmetryOrder.Directional.Berger.Ensemble.chain,
    `SymmetryOrder.Directional.View.equal,
    `SymmetryOrder.Directional.View.positive,
    `SymmetryOrder.Directional.Axes.calibrated,
    `SymmetryOrder.Directional.Hopf.two_methods]
  checkLinks c details `SymmetryOrder.Directional.Berger.Trace.identifies #[
    `SymmetryOrder.Directional.Berger.Trace.timed,
    `SymmetryOrder.Directional.Berger.Trace.from_data,
    `SymmetryOrder.Directional.Berger.Ensemble.inject,
    `SymmetryOrder.Directional.Berger.Orbit.predict,
    `SymmetryOrder.Directional.Berger.Trace.complete,
    `SymmetryOrder.Directional.Berger.Trace.invert,
    `SymmetryOrder.Directional.Berger.Trace.found]
  checkLinks c details `SymmetryOrder.Directional.Taub.third_gap #[
    `SymmetryOrder.Directional.Taub.profiles,
    `SymmetryOrder.Directional.Taub.pair,
    `SymmetryOrder.Directional.Berger.Trace.coefficients,
    `SymmetryOrder.Directional.Berger.Trace.on_window,
    `SymmetryOrder.Directional.Berger.Trace.measured,
    `SymmetryOrder.Directional.Berger.Trace.reads,
    `SymmetryOrder.Directional.Berger.Trace.at_round]

def checkDirectional5 (c : Corpus) (details : Bool) : IO Unit := do
  checkLinks c details `SymmetryOrder.Directional.Taub.optimal #[
    `SymmetryOrder.Directional.Taub.two_histories,
    `SymmetryOrder.Directional.Taub.third_gap,
    `SymmetryOrder.Directional.Taub.synchronized,
    `SymmetryOrder.Directional.Taub.ratio,
    `SymmetryOrder.Directional.Berger.Ensemble.drift,
    `SymmetryOrder.Directional.Berger.Trace.timed,
    `SymmetryOrder.Directional.Berger.Trace.invert,
    `SymmetryOrder.Directional.Berger.Trace.found,
    `SymmetryOrder.Directional.Berger.Trace.reads,
    `SymmetryOrder.Directional.Berger.Trace.unique_root,
    `SymmetryOrder.Directional.Berger.Trace.algebra,
    `SymmetryOrder.Directional.Berger.Trace.at_round,
    `SymmetryOrder.Directional.Berger.Trace.measured,
    `SymmetryOrder.Directional.Berger.Output.maximum,
    `SymmetryOrder.Directional.Berger.Orbit.synchronize,
    `SymmetryOrder.Directional.Berger.Orbit.predict,
    `SymmetryOrder.Directional.Hopf.reconstruct_all,
    `SymmetryOrder.Directional.Hopf.whole]

def checkKasner0 (c : Corpus) (details : Bool) : IO Unit := do
  checkLinks c details `SymmetryOrder.Kasner.Spectrum.characteristic #[
    `SymmetryOrder.Kasner.Spectrum.read_three,
    `SymmetryOrder.Kasner.Spectrum.unpack,
    `SymmetryOrder.Kasner.Spectrum.shift,
    `SymmetryOrder.Kasner.Spectrum.response,
    `SymmetryOrder.Kasner.Spectrum.polynomial,
    `SymmetryOrder.Kasner.Spectrum.centered_det,
    `SymmetryOrder.Directional.Axes.trace_free,
    `SymmetryOrder.Directional.Axes.calibrated,
    `SymmetryOrder.Directional.Axes.six]
  checkLinks c details `SymmetryOrder.Kasner.Spectrum.invariant #[
    `SymmetryOrder.Kasner.Spectrum.shear_rotate,
    `SymmetryOrder.Kasner.Spectrum.bend_rotate,
    `SymmetryOrder.Kasner.Spectrum.compressed,
    `SymmetryOrder.Directional.Axes.rotate]
  checkLinks c details `SymmetryOrder.Kasner.Spectrum.orientation #[
    `SymmetryOrder.Kasner.Spectrum.invariant,
    `SymmetryOrder.Kasner.Spectrum.bend_rotate,
    `SymmetryOrder.Directional.Axes.rotate,
    `SymmetryOrder.Directional.Axes.shear_section,
    `SymmetryOrder.Directional.Axes.tangent]
  checkLinks c details `SymmetryOrder.Kasner.Powers.vacuum #[
    `SymmetryOrder.Kasner.Frame.contract,
    `SymmetryOrder.Kasner.drate,
    `SymmetryOrder.Kasner.Powers.squares,
    `SymmetryOrder.Kasner.Powers.trace]
  checkLinks c details `SymmetryOrder.Kasner.Powers.curved #[
    `SymmetryOrder.Kasner.Frame.sections,
    `SymmetryOrder.Kasner.Powers.neg,
    `SymmetryOrder.Kasner.Powers.pos]
  checkLinks c details `SymmetryOrder.Kasner.transfer #[
    `SymmetryOrder.Kasner.detects,
    `SymmetryOrder.Kasner.regular,
    `SymmetryOrder.Kasner.separate,
    `SymmetryOrder.Kasner.Powers.det_injective,
    `SymmetryOrder.Kasner.Powers.cubic,
    `SymmetryOrder.Kasner.Powers.roots,
    `SymmetryOrder.Directional.View.determines,
    `SymmetryOrder.Directional.View.positive,
    `SymmetryOrder.Directional.View.equal,
    `SymmetryOrder.Directional.Axes.formula]
  checkLinks c details `SymmetryOrder.Kasner.Powers.moment #[
    `SymmetryOrder.Kasner.Powers.first,
    `SymmetryOrder.Kasner.Powers.second,
    `SymmetryOrder.Kasner.Powers.cost3,
    `SymmetryOrder.Kasner.Powers.cubes,
    `SymmetryOrder.Kasner.Powers.fourth,
    `SymmetryOrder.Kasner.Powers.pair,
    `SymmetryOrder.Directional.Axes.split]
  checkLinks c details `SymmetryOrder.Kasner.coincide #[
    `SymmetryOrder.Kasner.Powers.unit,
    `SymmetryOrder.Kasner.Powers.volume,
    `SymmetryOrder.Kasner.Powers.ordinary,
    `SymmetryOrder.Kasner.blind,
    `SymmetryOrder.Kasner.record,
    `SymmetryOrder.Kasner.transfer,
    `SymmetryOrder.Kasner.Powers.moment]
  checkLinks c details `SymmetryOrder.Kasner.single #[
    `SymmetryOrder.Kasner.decoded,
    `SymmetryOrder.Kasner.separate,
    `SymmetryOrder.Kasner.Powers.det_injective,
    `SymmetryOrder.Kasner.Powers.value,
    `SymmetryOrder.Kasner.Powers.difference,
    `SymmetryOrder.Kasner.Powers.moment,
    `SymmetryOrder.Kasner.transfer,
    `SymmetryOrder.Directional.Axes.calibrated]
  checkLinks c details `SymmetryOrder.Kasner.calibrated_forecast #[
    `SymmetryOrder.Kasner.forecast,
    `SymmetryOrder.Kasner.exact_reading,
    `SymmetryOrder.Kasner.decoded,
    `SymmetryOrder.Kasner.inverse,
    `SymmetryOrder.Kasner.transfer,
    `SymmetryOrder.Kasner.Powers.measurement,
    `SymmetryOrder.Kasner.reading,
    `SymmetryOrder.Kasner.entire,
    `SymmetryOrder.Kasner.variation,
    `SymmetryOrder.Kasner.Surface.calibrated,
    `SymmetryOrder.Rate.Directions.Tests.resolve]
  checkLinks c details `SymmetryOrder.Kasner.Graph.covers #[
    `SymmetryOrder.Kasner.Graph.dv,
    `SymmetryOrder.Kasner.Graph.start,
    `SymmetryOrder.Kasner.Graph.last]
  checkLinks c details `SymmetryOrder.Kasner.Surface.metric #[
    `SymmetryOrder.Kasner.Surface.tilt_sq,
    `SymmetryOrder.Kasner.Leaf.square,
    `SymmetryOrder.Kasner.Surface.ynn]
  checkLinks c details `SymmetryOrder.Kasner.Surface.spatial #[
    `SymmetryOrder.Kasner.Frame.sections]
  checkLinks c details `SymmetryOrder.Kasner.Surface.calibrated #[
    `SymmetryOrder.Rate.Directions.Tests.resolve,
    `SymmetryOrder.Rate.Directions.Tests.polar,
    `SymmetryOrder.Rate.Directions.Tests.flat,
    `SymmetryOrder.Rate.Directions.determinant]
  checkLinks c details `SymmetryOrder.Kasner.entire #[
    `SymmetryOrder.Kasner.Surface.calibrated,
    `SymmetryOrder.Kasner.Surface.local_weight,
    `SymmetryOrder.Kasner.Surface.tilt_sq,
    `SymmetryOrder.Kasner.normalize,
    `SymmetryOrder.Kasner.Leaf.combine,
    `SymmetryOrder.Kasner.Leaf.mult,
    `SymmetryOrder.Kasner.Leaf.dc]
  checkLinks c details `SymmetryOrder.Kasner.variation #[
    `SymmetryOrder.Kasner.endpoint,
    `SymmetryOrder.Kasner.descends,
    `SymmetryOrder.Kasner.returns,
    `SymmetryOrder.Kasner.ordered,
    `SymmetryOrder.Kasner.growth,
    `SymmetryOrder.Kasner.Leaf.ym,
    `SymmetryOrder.Kasner.Graph.rise,
    `SymmetryOrder.Kasner.Graph.fall,
    `SymmetryOrder.Rate.rising,
    `SymmetryOrder.Rate.falling,
    `SymmetryOrder.Rate.glue]

def checkKasner1 (c : Corpus) (details : Bool) : IO Unit := do
  checkLinks c details `SymmetryOrder.Kasner.reading #[
    `SymmetryOrder.Kasner.entire,
    `SymmetryOrder.Kasner.Surface.calibrated,
    `SymmetryOrder.Kasner.variation,
    `SymmetryOrder.Kasner.gain_pos,
    `SymmetryOrder.Kasner.Leaf.bp,
    `SymmetryOrder.Kasner.Leaf.jpos]
  checkLinks c details `SymmetryOrder.Kasner.Leaf.tangent #[
    `SymmetryOrder.Kasner.Leaf.power,
    `SymmetryOrder.Kasner.Leaf.support,
    `SymmetryOrder.Kasner.Leaf.estimate,
    `SymmetryOrder.Kasner.Leaf.lam,
    `SymmetryOrder.Kasner.Leaf.compare,
    `SymmetryOrder.Kasner.Leaf.square]
  checkLinks c details `SymmetryOrder.Kasner.Powers.bound #[
    `SymmetryOrder.Kasner.Powers.lower,
    `SymmetryOrder.Kasner.Powers.upper,
    `SymmetryOrder.Kasner.Powers.formula,
    `SymmetryOrder.Kasner.Powers.normalized,
    `SymmetryOrder.Kasner.Powers.scale_factor,
    `SymmetryOrder.Kasner.Powers.positive_energy,
    `SymmetryOrder.Kasner.ratio_bound,
    `SymmetryOrder.Kasner.Leaf.aratio,
    `SymmetryOrder.Kasner.Leaf.bratio,
    `SymmetryOrder.Kasner.Leaf.tangent]
  checkLinks c details `SymmetryOrder.Kasner.Powers.decreasing #[
    `SymmetryOrder.Kasner.Powers.decay_pos,
    `SymmetryOrder.Kasner.Powers.positive_energy,
    `SymmetryOrder.Kasner.Powers.upper,
    `SymmetryOrder.Kasner.ratio_bound,
    `SymmetryOrder.Kasner.Leaf.slope_drop,
    `SymmetryOrder.Kasner.Leaf.tangent]
  checkLinks c details `SymmetryOrder.Kasner.Powers.early_limit #[
    `SymmetryOrder.Kasner.Powers.near,
    `SymmetryOrder.Kasner.Powers.small_angle,
    `SymmetryOrder.Kasner.Powers.times,
    `SymmetryOrder.Kasner.Powers.formula,
    `SymmetryOrder.Kasner.Leaf.small_a,
    `SymmetryOrder.Kasner.Leaf.small_b,
    `SymmetryOrder.Kasner.Leaf.jzero,
    `SymmetryOrder.Kasner.Leaf.tangent]
  checkLinks c details `SymmetryOrder.Kasner.Powers.late_limit #[
    `SymmetryOrder.Kasner.Powers.far,
    `SymmetryOrder.Kasner.Powers.law_factor,
    `SymmetryOrder.Kasner.Powers.formula,
    `SymmetryOrder.Kasner.Powers.aspect_limit,
    `SymmetryOrder.Kasner.Leaf.large_a,
    `SymmetryOrder.Kasner.Leaf.large_b,
    `SymmetryOrder.Kasner.Leaf.mean_abs]
  checkLinks c details `SymmetryOrder.Kasner.all_times #[
    `SymmetryOrder.Kasner.Powers.vacuum,
    `SymmetryOrder.Kasner.Powers.positive_energy,
    `SymmetryOrder.Kasner.transfer,
    `SymmetryOrder.Kasner.coincide,
    `SymmetryOrder.Kasner.blind,
    `SymmetryOrder.Kasner.record,
    `SymmetryOrder.Kasner.unbounded,
    `SymmetryOrder.Kasner.gap,
    `SymmetryOrder.Kasner.shrink,
    `SymmetryOrder.Kasner.reference]
  checkLinks c details `SymmetryOrder.Kasner.no_factor #[
    `SymmetryOrder.Kasner.coincide,
    `SymmetryOrder.Kasner.blind,
    `SymmetryOrder.Kasner.unbounded,
    `SymmetryOrder.Kasner.gap,
    `SymmetryOrder.Kasner.shrink,
    `SymmetryOrder.Kasner.reference,
    `SymmetryOrder.Kasner.coefficient]
  checkLinks c details `SymmetryOrder.Kasner.Noise.uniform #[
    `SymmetryOrder.Kasner.Noise.determinant_bound,
    `SymmetryOrder.Kasner.Noise.loss,
    `SymmetryOrder.Kasner.Noise.bound,
    `SymmetryOrder.Kasner.Powers.moment,
    `SymmetryOrder.Directional.Axes.nn]
  checkLinks c details `SymmetryOrder.Kasner.Noise.indistinguishable #[
    `SymmetryOrder.Kasner.Noise.close,
    `SymmetryOrder.Kasner.Noise.fit_test,
    `SymmetryOrder.Kasner.Noise.uniform,
    `SymmetryOrder.Kasner.Noise.determinant_bound,
    `SymmetryOrder.Kasner.transfer,
    `SymmetryOrder.Kasner.record,
    `SymmetryOrder.Kasner.shrink,
    `SymmetryOrder.Kasner.Powers.positive_energy]
  checkLinks c details `SymmetryOrder.Kasner.Noise.controls #[
    `SymmetryOrder.Kasner.Noise.unsquare,
    `SymmetryOrder.Kasner.Noise.envelope,
    `SymmetryOrder.Kasner.Noise.increments,
    `SymmetryOrder.Kasner.Noise.coordinates,
    `SymmetryOrder.Kasner.Noise.below,
    `SymmetryOrder.Kasner.Noise.base]
  checkLinks c details `SymmetryOrder.Kasner.Noise.upper #[
    `SymmetryOrder.Kasner.Noise.diameter,
    `SymmetryOrder.Kasner.Noise.unit_gain,
    `SymmetryOrder.Kasner.Noise.from_gain,
    `SymmetryOrder.Kasner.Noise.modulus,
    `SymmetryOrder.Kasner.Noise.express,
    `SymmetryOrder.Kasner.Noise.controls,
    `SymmetryOrder.Kasner.Noise.range,
    `SymmetryOrder.Kasner.transfer,
    `SymmetryOrder.Kasner.record]
  checkLinks c details `SymmetryOrder.Kasner.Noise.unavoidable #[
    `SymmetryOrder.Kasner.Noise.separation,
    `SymmetryOrder.Kasner.Noise.lower,
    `SymmetryOrder.Kasner.Noise.fit_test,
    `SymmetryOrder.Kasner.Noise.uniform,
    `SymmetryOrder.Kasner.transfer,
    `SymmetryOrder.Kasner.shrink,
    `SymmetryOrder.Kasner.coefficient]
  checkLinks c details `SymmetryOrder.Kasner.full #[
    `SymmetryOrder.Kasner.Powers.vacuum,
    `SymmetryOrder.Kasner.Frame.contract,
    `SymmetryOrder.Kasner.transfer,
    `SymmetryOrder.Kasner.detects,
    `SymmetryOrder.Kasner.Powers.det_injective,
    `SymmetryOrder.Directional.View.determines,
    `SymmetryOrder.Directional.View.equal,
    `SymmetryOrder.Kasner.Powers.moment,
    `SymmetryOrder.Kasner.exact_reading,
    `SymmetryOrder.Kasner.decoded,
    `SymmetryOrder.Kasner.calibrated_forecast,
    `SymmetryOrder.Kasner.Powers.measurement,
    `SymmetryOrder.Kasner.reading,
    `SymmetryOrder.Kasner.entire,
    `SymmetryOrder.Kasner.Surface.calibrated,
    `SymmetryOrder.Rate.Directions.Tests.resolve,
    `SymmetryOrder.Kasner.variation,
    `SymmetryOrder.Kasner.Powers.decreasing,
    `SymmetryOrder.Kasner.Powers.early_limit,
    `SymmetryOrder.Kasner.Powers.late_limit]
  checkLinks c details `SymmetryOrder.Kasner.FlatSweep.distinct #[
    `SymmetryOrder.Kasner.FlatSweep.profile,
    `SymmetryOrder.Kasner.FlatSweep.zero,
    `SymmetryOrder.Kasner.Surface.calibrated,
    `SymmetryOrder.Kasner.Powers.measurement,
    `SymmetryOrder.Kasner.variation,
    `SymmetryOrder.Kasner.endpoint,
    `SymmetryOrder.Kasner.entire,
    `SymmetryOrder.Rate.rising]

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
      `SymmetryOrder.Radial.FlatRadiation.counterexample]),
    (`SymmetryOrder.Rate.Experiment.S, #[
      `SymmetryOrder.Rate.Standard.unique,
      `SymmetryOrder.Rate.Directions.Tests.resolve,
      `SymmetryOrder.Rate.Survey.static,
      `SymmetryOrder.Rate.Cut.measure,
      `SymmetryOrder.Rate.QShape.ordered,
      `SymmetryOrder.Radial.EinsteinInput.energy,
      `SymmetryOrder.Radial.Surface.mass,
      `SymmetryOrder.Radial.Kinetic.Gas.source]),
    (`SymmetryOrder.Rate.Experiment.O, #[
      `SymmetryOrder.Rate.Standard.unique,
      `SymmetryOrder.Rate.Directions.Tests.resolve,
      `SymmetryOrder.Rate.Survey.static,
      `SymmetryOrder.Rate.Cut.measure,
      `SymmetryOrder.Rate.QShape.ordered,
      `SymmetryOrder.Radial.EinsteinInput.energy,
      `SymmetryOrder.Radial.Surface.mass,
      `SymmetryOrder.Radial.Kinetic.Gas.source]),
    (`SymmetryOrder.Rate.Experiment.I, #[
      `SymmetryOrder.Rate.Standard.unique,
      `SymmetryOrder.Rate.Directions.Tests.resolve,
      `SymmetryOrder.Rate.Survey.static,
      `SymmetryOrder.Rate.Cut.measure,
      `SymmetryOrder.Rate.QShape.ordered,
      `SymmetryOrder.Radial.EinsteinInput.energy,
      `SymmetryOrder.Radial.Surface.mass,
      `SymmetryOrder.Radial.Kinetic.Gas.source]),
    (`SymmetryOrder.Rate.Slice.full, #[
      `SymmetryOrder.Rate.Standard.unique,
      `SymmetryOrder.Rate.Directions.Tests.resolve,
      `SymmetryOrder.Rate.Survey.static,
      `SymmetryOrder.Rate.Cut.measure,
      `SymmetryOrder.Rate.QShape.ordered,
      `SymmetryOrder.Radial.EinsteinInput.energy,
      `SymmetryOrder.Radial.Surface.mass,
      `SymmetryOrder.Radial.Kinetic.Gas.source]),
    (`SymmetryOrder.Rate.Test.iff_all, #[
      `SymmetryOrder.Rate.Standard.unique,
      `SymmetryOrder.Rate.Directions.Tests.resolve,
      `SymmetryOrder.Rate.Survey.static,
      `SymmetryOrder.Rate.Cut.measure,
      `SymmetryOrder.Rate.QShape.ordered,
      `SymmetryOrder.Radial.EinsteinInput.energy,
      `SymmetryOrder.Radial.Surface.mass,
      `SymmetryOrder.Radial.Kinetic.Gas.source]),
    (`SymmetryOrder.Rate.Slice.dense, #[
      `SymmetryOrder.Rate.Experiment.S,
      `SymmetryOrder.Rate.Experiment.O,
      `SymmetryOrder.Rate.Experiment.I,
      `SymmetryOrder.Rate.Experiment.sum,
      `SymmetryOrder.Rate.Slice.full,
      `SymmetryOrder.Rate.Test.law,
      `SymmetryOrder.Rate.QShape.ordered,
      `SymmetryOrder.Radial.EinsteinInput.energy,
      `SymmetryOrder.Radial.Surface.mass]),
    (`SymmetryOrder.Rate.Test.complete, #[
      `SymmetryOrder.Rate.Experiment.S,
      `SymmetryOrder.Rate.Experiment.O,
      `SymmetryOrder.Rate.Experiment.I,
      `SymmetryOrder.Rate.Experiment.sum,
      `SymmetryOrder.Rate.Slice.full,
      `SymmetryOrder.Rate.Test.law,
      `SymmetryOrder.Rate.QShape.ordered,
      `SymmetryOrder.Radial.EinsteinInput.energy,
      `SymmetryOrder.Radial.Surface.mass]),
    (`SymmetryOrder.Rate.Standard.unique, #[
      `SymmetryOrder.Rate.Experiment.I,
      `SymmetryOrder.Rate.Test.law,
      `SymmetryOrder.Rate.Link.transport,
      `SymmetryOrder.Rate.Cut.measure,
      `SymmetryOrder.Radial.Surface.mass,
      `SymmetryOrder.Radial.EinsteinInput.energy]),
    (`SymmetryOrder.Rate.Directions.Tests.resolve, #[
      `SymmetryOrder.Rate.Directions.answer,
      `SymmetryOrder.Rate.Directions.gauss,
      `SymmetryOrder.Rate.Directions.Screen.calibrated,
      `SymmetryOrder.Rate.Experiment.I,
      `SymmetryOrder.Rate.Survey.static,
      `SymmetryOrder.Rate.Directions.constant,
      `SymmetryOrder.Radial.EinsteinInput.energy,
      `SymmetryOrder.Radial.Surface.mass]),
    (`SymmetryOrder.Rate.Survey.static, #[
      `SymmetryOrder.Rate.Standard.unique,
      `SymmetryOrder.Rate.Cut.identify,
      `SymmetryOrder.Rate.Cut.both,
      `SymmetryOrder.Rate.Cut.surface,
      `SymmetryOrder.Radial.Surface.mass,
      `SymmetryOrder.Radial.Surface.static_mass,
      `SymmetryOrder.Radial.Surface.hawking,
      `SymmetryOrder.Rate.from_information]),
    (`SymmetryOrder.Rate.Directions.Rods.readings, #[
      `SymmetryOrder.Rate.Standard.unique,
      `SymmetryOrder.Rate.Directions.Tests.resolve,
      `SymmetryOrder.Rate.Directions.Screen.calibrated,
      `SymmetryOrder.Rate.Directions.constant,
      `SymmetryOrder.Radial.EinsteinInput.energy,
      `SymmetryOrder.Radial.Surface.mass,
      `SymmetryOrder.Radial.Surface.static_mass]),
    (`SymmetryOrder.Rate.Directions.Rods.same, #[
      `SymmetryOrder.Rate.Directions.Tests.resolve,
      `SymmetryOrder.Rate.Directions.constant,
      `SymmetryOrder.Rate.Directions.Screen.calibrated,
      `SymmetryOrder.Rate.Survey.gains,
      `SymmetryOrder.Rate.Experiment.I,
      `SymmetryOrder.Rate.Directions.Rods.conservation]),
    (`SymmetryOrder.Rate.whole, #[
      `SymmetryOrder.Rate.from_information,
      `SymmetryOrder.Rate.Survey.static,
      `SymmetryOrder.Rate.Survey.frozen_response,
      `SymmetryOrder.Radial.Surface.static_mass,
      `SymmetryOrder.Radial.EinsteinInput.static_law,
      `SymmetryOrder.Radial.EinsteinInput.gravitational_energy]),
    (`SymmetryOrder.Rate.QShape.same_data, #[
      `SymmetryOrder.Rate.QShape.ordered,
      `SymmetryOrder.Rate.QShape.calibrated,
      `SymmetryOrder.Rate.QShape.reconstruction,
      `SymmetryOrder.Radial.Surface.mass,
      `SymmetryOrder.Rate.QShape.conservation]),
    (`SymmetryOrder.Rate.Shape.material_equation, #[
      `SymmetryOrder.Rate.Shape.gap,
      `SymmetryOrder.Rate.Shape.no_rule,
      `SymmetryOrder.Rate.Directions.Screen.calibrated,
      `SymmetryOrder.Rate.Shape.repair,
      `SymmetryOrder.Rate.Shape.readings,
      `SymmetryOrder.Rate.Shape.counterexample]),
    (`SymmetryOrder.Rate.Shape.counterexample, #[
      `SymmetryOrder.Rate.Directions.constant,
      `SymmetryOrder.Rate.Directions.Tests.resolve,
      `SymmetryOrder.Rate.Shape.repair,
      `SymmetryOrder.Rate.Shape.material_equation,
      `SymmetryOrder.Rate.Shape.equations,
      `SymmetryOrder.Rate.Experiment.I]),
    (`SymmetryOrder.Rate.Ripple.lower, #[
      `SymmetryOrder.Rate.Ripple.budget,
      `SymmetryOrder.Rate.Ripple.mass,
      `SymmetryOrder.Rate.Ripple.large,
      `SymmetryOrder.Rate.Ripple.select,
      `SymmetryOrder.Rate.Ripple.result,
      `SymmetryOrder.Rate.Experiment.I]),
    (`SymmetryOrder.Rate.Test.criterion, #[
      `SymmetryOrder.Rate.Test.law,
      `SymmetryOrder.Rate.Test.iff_all,
      `SymmetryOrder.Rate.Slice.full,
      `SymmetryOrder.Rate.complete_equiv]),
    (`SymmetryOrder.Rate.QShape.Geometry.frozen, #[
      `SymmetryOrder.Rate.QShape.ordered,
      `SymmetryOrder.Rate.QShape.calibrated,
      `SymmetryOrder.Rate.QShape.reconstruction,
      `SymmetryOrder.Rate.Experiment.I,
      `SymmetryOrder.Rate.QShape.conservation]),
    (`SymmetryOrder.Rate.Tomography.determines, #[
      `SymmetryOrder.Rate.Test.law,
      `SymmetryOrder.Rate.Test.complete,
      `SymmetryOrder.Rate.Experiment.I,
      `SymmetryOrder.Rate.Directions.Screen.measured,
      `SymmetryOrder.Rate.Directions.Screen.calibrated,
      `SymmetryOrder.Rate.QShape.ordered,
      `SymmetryOrder.Rate.total]),
    (`SymmetryOrder.Rate.Tomography.Propagation.rule, #[
      `SymmetryOrder.Rate.Test.law,
      `SymmetryOrder.Rate.Test.complete,
      `SymmetryOrder.Rate.Experiment.I,
      `SymmetryOrder.Rate.Directions.Screen.measured,
      `SymmetryOrder.Rate.Directions.Screen.calibrated,
      `SymmetryOrder.Rate.QShape.ordered,
      `SymmetryOrder.Rate.total]),
    (`SymmetryOrder.Rate.Margin.dual, #[
      `SymmetryOrder.Rate.Test.law,
      `SymmetryOrder.Rate.Test.complete,
      `SymmetryOrder.Rate.Tomography.determines,
      `SymmetryOrder.Rate.Experiment.I,
      `SymmetryOrder.Rate.Test.iff_all,
      `SymmetryOrder.Rate.Directions.Screen.calibrated,
      `SymmetryOrder.Rate.total]),
    (`SymmetryOrder.Rate.Tomography.minimax, #[
      `SymmetryOrder.Rate.Test.law,
      `SymmetryOrder.Rate.Test.complete,
      `SymmetryOrder.Rate.Tomography.determines,
      `SymmetryOrder.Rate.Experiment.I,
      `SymmetryOrder.Rate.Test.iff_all,
      `SymmetryOrder.Rate.Directions.Screen.calibrated,
      `SymmetryOrder.Rate.total]),
    (`SymmetryOrder.Rate.Tomography.cstar, #[
      `SymmetryOrder.Rate.Tomography.determines,
      `SymmetryOrder.Rate.Test.law,
      `SymmetryOrder.Rate.Tomography.necessary,
      `SymmetryOrder.Rate.Tomography.equivalent,
      `SymmetryOrder.Rate.Experiment.I,
      `SymmetryOrder.Rate.total]),
    (`SymmetryOrder.Rate.Tomography.uniform, #[
      `SymmetryOrder.Rate.Test.law,
      `SymmetryOrder.Rate.Test.iff_all,
      `SymmetryOrder.Rate.Tomography.necessary,
      `SymmetryOrder.Rate.Tomography.equivalent,
      `SymmetryOrder.Rate.Test.complete,
      `SymmetryOrder.Rate.Tomography.signal,
      `SymmetryOrder.Rate.Experiment.I,
      `SymmetryOrder.Rate.total]),
    (`SymmetryOrder.Rate.Tomography.necessary, #[
      `SymmetryOrder.Rate.Tomography.cstar,
      `SymmetryOrder.Rate.Tomography.uniform,
      `SymmetryOrder.Rate.Tomography.minimax,
      `SymmetryOrder.Rate.Margin.dual,
      `SymmetryOrder.Rate.Tomography.hidden,
      `SymmetryOrder.Rate.Tomography.stationary]),
    (`SymmetryOrder.Rate.Tomography.signal, #[
      `SymmetryOrder.Rate.Test.law,
      `SymmetryOrder.Rate.Tomography.determines,
      `SymmetryOrder.Rate.Tomography.stationary,
      `SymmetryOrder.Rate.Directions.Screen.calibrated,
      `SymmetryOrder.Rate.QShape.ordered,
      `SymmetryOrder.Rate.total]),
    (`SymmetryOrder.Rate.Stretch.Template.shape, #[
      `SymmetryOrder.Rate.Tomography.determines,
      `SymmetryOrder.Rate.Test.law,
      `SymmetryOrder.Rate.Stretch.combine,
      `SymmetryOrder.Rate.Stretch.split,
      `SymmetryOrder.Rate.Stretch.third]),
    (`SymmetryOrder.Rate.Stretch.Quantum.shape, #[
      `SymmetryOrder.Rate.Tomography.determines,
      `SymmetryOrder.Rate.Test.law,
      `SymmetryOrder.Rate.Stretch.combine,
      `SymmetryOrder.Rate.Stretch.split,
      `SymmetryOrder.Rate.Stretch.third]),
    (`SymmetryOrder.Rate.Stretch.exceptional, #[
      `SymmetryOrder.Rate.Tomography.determines,
      `SymmetryOrder.Rate.Test.law,
      `SymmetryOrder.Rate.Experiment.I,
      `SymmetryOrder.Rate.Stretch.combine,
      `SymmetryOrder.Rate.Stretch.third]),
    (`SymmetryOrder.Rate.Ripple.area_bound, #[
      `SymmetryOrder.Rate.Ripple.optimal,
      `SymmetryOrder.Rate.Ripple.select,
      `SymmetryOrder.Rate.Ripple.unbounded,
      `SymmetryOrder.Rate.total,
      `SymmetryOrder.Rate.Experiment.I]),
    (`SymmetryOrder.Rate.Ripple.Pair.endpoint, #[
      `SymmetryOrder.Rate.Shape.Lens.Scans.bounds,
      `SymmetryOrder.Rate.Shape.Lens.Scans.separated,
      `SymmetryOrder.Rate.Shape.mass,
      `SymmetryOrder.Rate.Shape.energy,
      `SymmetryOrder.Rate.Shape.Lens.Leaf.read,
      `SymmetryOrder.Rate.total,
      `SymmetryOrder.Rate.Experiment.I,
      `SymmetryOrder.Rate.Tomography.determines]),
    (`SymmetryOrder.Rate.Ripple.Tube.limit, #[
      `SymmetryOrder.Rate.Shape.Lens.Scans.bounds,
      `SymmetryOrder.Rate.Shape.Lens.Scans.separated,
      `SymmetryOrder.Rate.Shape.mass,
      `SymmetryOrder.Rate.Shape.energy,
      `SymmetryOrder.Rate.Shape.Lens.Leaf.read,
      `SymmetryOrder.Rate.total,
      `SymmetryOrder.Rate.Experiment.I,
      `SymmetryOrder.Rate.Tomography.determines]),
    (`SymmetryOrder.Rate.Ripple.Arc.estimate, #[
      `SymmetryOrder.Rate.Shape.Lens.Scans.bounds,
      `SymmetryOrder.Rate.Shape.Lens.Scans.separated,
      `SymmetryOrder.Rate.Shape.mass,
      `SymmetryOrder.Rate.Shape.energy,
      `SymmetryOrder.Rate.Shape.Lens.Leaf.read,
      `SymmetryOrder.Rate.total,
      `SymmetryOrder.Rate.Experiment.I,
      `SymmetryOrder.Rate.Tomography.determines]),
    (`SymmetryOrder.Rate.Ripple.sampled_bound, #[
      `SymmetryOrder.Rate.Shape.Lens.Scans.bounds,
      `SymmetryOrder.Rate.Shape.Lens.Scans.separated,
      `SymmetryOrder.Rate.Shape.mass,
      `SymmetryOrder.Rate.Shape.energy,
      `SymmetryOrder.Rate.Shape.Lens.Leaf.read,
      `SymmetryOrder.Rate.total,
      `SymmetryOrder.Rate.Experiment.I,
      `SymmetryOrder.Rate.Tomography.determines]),
    (`SymmetryOrder.Rate.Shape.Lens.area_change, #[
      `SymmetryOrder.Rate.Shape.Lens.Scans.bounds,
      `SymmetryOrder.Rate.Shape.Lens.Scans.separated,
      `SymmetryOrder.Rate.Shape.mass,
      `SymmetryOrder.Rate.Shape.energy,
      `SymmetryOrder.Rate.Ripple.area_bound,
      `SymmetryOrder.Rate.Shape.Lens.Leaf.read,
      `SymmetryOrder.Rate.total,
      `SymmetryOrder.Rate.Tomography.determines]),
    (`SymmetryOrder.Rate.Shape.Lens.comparison, #[
      `SymmetryOrder.Rate.Shape.Lens.Scans.bounds,
      `SymmetryOrder.Rate.Shape.Lens.Scans.separated,
      `SymmetryOrder.Rate.Shape.mass,
      `SymmetryOrder.Rate.Shape.energy,
      `SymmetryOrder.Rate.Ripple.area_bound,
      `SymmetryOrder.Rate.Shape.Lens.Leaf.read,
      `SymmetryOrder.Rate.total,
      `SymmetryOrder.Rate.Tomography.determines]),
    (`SymmetryOrder.Rate.Shape.Lens.density, #[
      `SymmetryOrder.Rate.Shape.Lens.Scans.bounds,
      `SymmetryOrder.Rate.Shape.Lens.Scans.separated,
      `SymmetryOrder.Rate.Shape.mass,
      `SymmetryOrder.Rate.Shape.energy,
      `SymmetryOrder.Rate.Ripple.area_bound,
      `SymmetryOrder.Rate.Shape.Lens.Leaf.read,
      `SymmetryOrder.Rate.total,
      `SymmetryOrder.Rate.Tomography.determines]),
    (`SymmetryOrder.Rate.Shape.Lens.Leaf.integrated, #[
      `SymmetryOrder.Rate.Shape.Lens.Scans.bounds,
      `SymmetryOrder.Rate.Shape.Lens.Scans.separated,
      `SymmetryOrder.Rate.Shape.mass,
      `SymmetryOrder.Rate.Shape.energy,
      `SymmetryOrder.Rate.Shape.Lens.Leaf.read,
      `SymmetryOrder.Rate.total,
      `SymmetryOrder.Rate.Tomography.determines]),
    (`SymmetryOrder.Rate.Shape.Lens.Scans.bounds, #[
      `SymmetryOrder.Rate.Shape.Lens.Scans.separated,
      `SymmetryOrder.Rate.Shape.Lens.Scans.no_rule,
      `SymmetryOrder.Rate.Shape.Lens.Scans.prediction_error,
      `SymmetryOrder.Rate.Shape.Lens.Scans.gap_from_gains,
      `SymmetryOrder.Rate.Shape.Lens.decoded,
      `SymmetryOrder.Rate.Tomography.determines,
      `SymmetryOrder.Rate.Test.law,
      `SymmetryOrder.Rate.Experiment.I]),
    (`SymmetryOrder.Rate.Shape.Lens.decoded, #[
      `SymmetryOrder.Rate.Shape.Lens.Scans.separated,
      `SymmetryOrder.Rate.Shape.Lens.Scans.bounds,
      `SymmetryOrder.Rate.Shape.Lens.Scans.sweep,
      `SymmetryOrder.Rate.Shape.Lens.Scans.gap_from_gains,
      `SymmetryOrder.Rate.Ripple.sampled_bound,
      `SymmetryOrder.Rate.Shape.energy,
      `SymmetryOrder.Rate.total]),
    (`SymmetryOrder.Rate.Shape.Sharp.Sampling, #[
      `SymmetryOrder.Rate.Shape.Sharp.Sampling.even,
      `SymmetryOrder.Rate.Shape.Sharp.Sampling.bias_bound,
      `SymmetryOrder.Rate.Shape.Sharp.separator,
      `SymmetryOrder.Rate.Shape.Sharp.Family.sweep,
      `SymmetryOrder.Rate.Shape.Sharp.Family.lower,
      `SymmetryOrder.Rate.Shape.Sharp.Family.two_speed]),
    (`SymmetryOrder.Rate.Shape.Sharp.EvenWeight, #[
      `SymmetryOrder.Rate.Shape.Sharp.EvenWeight.endpoint,
      `SymmetryOrder.Rate.Shape.Sharp.Sampling.even,
      `SymmetryOrder.Rate.Shape.Sharp.Sampling.bias_bound,
      `SymmetryOrder.Rate.Shape.Sharp.separator]),
    (`SymmetryOrder.Rate.Shape.Sharp.Mixed, #[
      `SymmetryOrder.Rate.Shape.Sharp.Mixed.shift,
      `SymmetryOrder.Rate.Shape.Sharp.Mixed.control,
      `SymmetryOrder.Rate.Shape.Sharp.Sampling.bias_bound]),
    (`SymmetryOrder.Rate.Shape.Sharp.Rates.a, #[
      `SymmetryOrder.Rate.Shape.Sharp.Rates.compare,
      `SymmetryOrder.Rate.Shape.Sharp.Rates.gram,
      `SymmetryOrder.Rate.Shape.Sharp.Rates.meridian_value,
      `SymmetryOrder.Rate.Shape.Sharp.Family.two_speed]),
    (`SymmetryOrder.Rate.Shape.Sharp.Rates.faceJac, #[
      `SymmetryOrder.Rate.Shape.Sharp.Rates.compare,
      `SymmetryOrder.Rate.Shape.Sharp.separator,
      `SymmetryOrder.Rate.Shape.Sharp.Family.two_speed]),
    (`SymmetryOrder.Rate.Shape.Sharp.Chart, #[
      `SymmetryOrder.Rate.Shape.Sharp.separator,
      `SymmetryOrder.Rate.Shape.Sharp.Family.sweep,
      `SymmetryOrder.Rate.Shape.Sharp.Family.lower,
      `SymmetryOrder.Rate.Shape.Sharp.Family.exact_pair,
      `SymmetryOrder.Rate.Shape.Sharp.Family.two_speed]),
    (`SymmetryOrder.Rate.Shape.Sharp.Uniform, #[
      `SymmetryOrder.Rate.Shape.Sharp.Uniform.average,
      `SymmetryOrder.Rate.Shape.Sharp.Rates.mean_value,
      `SymmetryOrder.Rate.Shape.Sharp.Family.Axes.costs,
      `SymmetryOrder.Rate.Shape.Sharp.Family.two_speed]),
    (`SymmetryOrder.Rate.Shape.Sharp.Family.Axes, #[
      `SymmetryOrder.Rate.Shape.Sharp.Family.Axes.costs,
      `SymmetryOrder.Rate.Shape.Sharp.Family.lower,
      `SymmetryOrder.Rate.Shape.Sharp.Family.two_speed,
      `SymmetryOrder.Rate.Shape.Sharp.Rod.obstruction,
      `SymmetryOrder.Rate.Shape.Sharp.physical]),
    (`SymmetryOrder.Rate.Shape.Sharp.Family.lower, #[
      `SymmetryOrder.Rate.Shape.Sharp.Family.Axes,
      `SymmetryOrder.Rate.Shape.Sharp.Family.Axes.costs,
      `SymmetryOrder.Rate.Shape.Sharp.Family.exact_pair,
      `SymmetryOrder.Rate.Shape.Sharp.Family.two_speed,
      `SymmetryOrder.Rate.Shape.Sharp.optimized_gap]),
    (`SymmetryOrder.Rate.Shape.Sharp.Family.Axes.costs, #[
      `SymmetryOrder.Rate.Shape.Sharp.Family.lower,
      `SymmetryOrder.Rate.Shape.Sharp.separator,
      `SymmetryOrder.Rate.Shape.Sharp.Family.exact_pair,
      `SymmetryOrder.Rate.Shape.Sharp.optimized_gap]),
    (`SymmetryOrder.Rate.Shape.Sharp.inferred, #[
      `SymmetryOrder.Rate.Shape.Sharp.Family.E,
      `SymmetryOrder.Rate.Shape.Sharp.Family.lower,
      `SymmetryOrder.Rate.Shape.Sharp.Family.two_speed,
      `SymmetryOrder.Rate.Shape.Sharp.Rod.fields,
      `SymmetryOrder.Rate.Shape.Sharp.Rod.table,
      `SymmetryOrder.Rate.total]),
    (`SymmetryOrder.Rate.Shape.Sharp.report, #[
      `SymmetryOrder.Rate.Shape.Sharp.Family.E,
      `SymmetryOrder.Rate.Shape.Sharp.Family.two_speed,
      `SymmetryOrder.Rate.total,
      `SymmetryOrder.Rate.Tomography.determines,
      `SymmetryOrder.Rate.Test.law,
      `SymmetryOrder.Rate.Experiment.characterize]),
    (`SymmetryOrder.Rate.Shape.Sharp.probe, #[
      `SymmetryOrder.Rate.Shape.Sharp.Family.E,
      `SymmetryOrder.Rate.Shape.Sharp.Rod.threshold,
      `SymmetryOrder.Rate.Shape.Sharp.Rod.fields,
      `SymmetryOrder.Rate.Shape.Sharp.Rod.obstruction,
      `SymmetryOrder.Rate.total]),
    (`SymmetryOrder.Rate.Shape.Sharp.Rod.fields, #[
      `SymmetryOrder.Rate.Shape.Sharp.Family.E,
      `SymmetryOrder.Rate.Shape.Sharp.Family.two_speed,
      `SymmetryOrder.Rate.Shape.Sharp.Rod.visits,
      `SymmetryOrder.Rate.Shape.Sharp.Rod.table,
      `SymmetryOrder.Rate.Shape.Sharp.Rod.paired,
      `SymmetryOrder.Rate.Shape.Sharp.Rod.floor,
      `SymmetryOrder.Rate.Tomography.determines]),
    (`SymmetryOrder.Rate.Shape.Sharp.Rod.paired, #[
      `SymmetryOrder.Rate.Shape.Sharp.Family.E,
      `SymmetryOrder.Rate.Shape.Sharp.Rod.table,
      `SymmetryOrder.Rate.Shape.Sharp.Rod.obstruction,
      `SymmetryOrder.Rate.Shape.Sharp.Rod.floor]),
    (`SymmetryOrder.Rate.Shape.Sharp.Rod.guess, #[
      `SymmetryOrder.Rate.Shape.Sharp.event,
      `SymmetryOrder.Rate.Shape.Sharp.Rod.threshold,
      `SymmetryOrder.Rate.Shape.Sharp.Rod.obstruction,
      `SymmetryOrder.Rate.Shape.Sharp.Rod.table]),
    (`SymmetryOrder.Rate.Shape.Sharp.Rod.attains, #[
      `SymmetryOrder.Rate.Shape.Sharp.Rod.obstruction,
      `SymmetryOrder.Rate.Shape.Sharp.Rod.one_probe,
      `SymmetryOrder.Rate.Shape.Sharp.Rod.floor]),
    (`SymmetryOrder.Rate.Shape.Sharp.Stability.error, #[
      `SymmetryOrder.Rate.Shape.Sharp.Stability.stable,
      `SymmetryOrder.Rate.Shape.Sharp.Stability.optimal,
      `SymmetryOrder.Rate.Shape.Sharp.Stability.normalized,
      `SymmetryOrder.Rate.Shape.Sharp.inferred]),
    (`SymmetryOrder.Rate.Shape.Sharp.Stability.mixed, #[
      `SymmetryOrder.Rate.Shape.Sharp.Stability.optimal,
      `SymmetryOrder.Rate.Shape.Sharp.Stability.normalized,
      `SymmetryOrder.Rate.Shape.Sharp.Stability.displacement]),
    (`SymmetryOrder.Rate.Tomography.determines, #[
      `SymmetryOrder.Rate.Shape.Sharp.Family.E,
      `SymmetryOrder.Rate.Shape.Sharp.Family.two_speed,
      `SymmetryOrder.Rate.Shape.Sharp.inferred,
      `SymmetryOrder.Rate.Shape.Sharp.physical,
      `SymmetryOrder.Rate.Shape.Sharp.Rod.obstruction]),
    (`SymmetryOrder.Rate.Shape.Motion, #[
      `SymmetryOrder.Rate.Shape.Sharp.Family.E,
      `SymmetryOrder.Rate.Shape.Sharp.Family.two_speed,
      `SymmetryOrder.Rate.Shape.Sharp.Rod.table,
      `SymmetryOrder.Rate.Shape.Sharp.Rod.obstruction,
      `SymmetryOrder.Rate.Test.law]),
    (`SymmetryOrder.Directional.Axes.S, #[
      `SymmetryOrder.Directional.Axes.O,
      `SymmetryOrder.Directional.Survey.Universal,
      `SymmetryOrder.Directional.Survey.Result,
      `SymmetryOrder.Directional.Survey.gravity,
      `SymmetryOrder.Rate.Directions.Tests,
      `SymmetryOrder.Rate.Directions.low]),
    (`SymmetryOrder.Directional.Axes.O, #[
      `SymmetryOrder.Directional.Axes.S,
      `SymmetryOrder.Directional.Survey.Universal,
      `SymmetryOrder.Directional.Survey.Result,
      `SymmetryOrder.Directional.Survey.gravity,
      `SymmetryOrder.Rate.Directions.Tests,
      `SymmetryOrder.Rate.Directions.low]),
    (`SymmetryOrder.Directional.Filtered.S, #[
      `SymmetryOrder.Directional.Filtered.O,
      `SymmetryOrder.Directional.Filtered.Result,
      `SymmetryOrder.Directional.Filtered.plane,
      `SymmetryOrder.Rate.QShape.diagonal,
      `SymmetryOrder.Directional.Survey.Universal]),
    (`SymmetryOrder.Directional.Filtered.O, #[
      `SymmetryOrder.Directional.Filtered.S,
      `SymmetryOrder.Directional.Filtered.Result,
      `SymmetryOrder.Directional.Filtered.plane,
      `SymmetryOrder.Rate.QShape.diagonal,
      `SymmetryOrder.Directional.Survey.Universal]),
    (`SymmetryOrder.Directional.Response.Equation, #[
      `SymmetryOrder.Directional.Response.Network.full,
      `SymmetryOrder.Rate.Tomography.determines,
      `SymmetryOrder.Rate.Test.law,
      `SymmetryOrder.Directional.Survey.Universal,
      `SymmetryOrder.Directional.Survey.Result,
      `SymmetryOrder.Directional.Axes.S]),
    (`SymmetryOrder.Directional.Response.Network, #[
      `SymmetryOrder.Rate.Tomography.determines,
      `SymmetryOrder.Rate.Test.law,
      `SymmetryOrder.Directional.Survey.Universal,
      `SymmetryOrder.Directional.Survey.Result,
      `SymmetryOrder.Directional.Axes.S,
      `SymmetryOrder.Directional.Response.Network.full]),
    (`SymmetryOrder.Directional.Response.Network.full, #[
      `SymmetryOrder.Rate.Tomography.determines,
      `SymmetryOrder.Rate.Test.law,
      `SymmetryOrder.Directional.Survey.Universal,
      `SymmetryOrder.Directional.Survey.Result,
      `SymmetryOrder.Rate.Directions.Tests]),
    (`SymmetryOrder.Directional.Response.Quadratic, #[
      `SymmetryOrder.Directional.Response.Quadratic.full,
      `SymmetryOrder.Directional.Response.Network.identifies,
      `SymmetryOrder.Rate.Test.law,
      `SymmetryOrder.Directional.Survey.Universal,
      `SymmetryOrder.Rate.Directions.low]),
    (`SymmetryOrder.Directional.Response.Spin, #[
      `SymmetryOrder.Directional.Response.Network.full,
      `SymmetryOrder.Directional.Response.Spin.tomography,
      `SymmetryOrder.Rate.Tomography.determines,
      `SymmetryOrder.Rate.Test.law,
      `SymmetryOrder.Directional.Survey.Result]),
    (`SymmetryOrder.Directional.Response.Recovers, #[
      `SymmetryOrder.Directional.Response.Resolves,
      `SymmetryOrder.Directional.Response.Binary.light,
      `SymmetryOrder.Directional.Survey.Universal,
      `SymmetryOrder.Rate.Test.law]),
    (`SymmetryOrder.Directional.Response.cauchy, #[
      `SymmetryOrder.Rate.Tomography.determines,
      `SymmetryOrder.Rate.Test.law,
      `SymmetryOrder.Directional.Survey.Universal,
      `SymmetryOrder.Directional.Survey.energy,
      `SymmetryOrder.Directional.Berger.At]),
    (`SymmetryOrder.Directional.Survey.fromGains, #[
      `SymmetryOrder.Rate.Directions.Tests,
      `SymmetryOrder.Rate.Directions.Screen.calibrated,
      `SymmetryOrder.Directional.Survey.gravity,
      `SymmetryOrder.Directional.Survey.Universal]),
    (`SymmetryOrder.Directional.Survey.geometry, #[
      `SymmetryOrder.Directional.Survey.meter,
      `SymmetryOrder.Directional.Survey.direct,
      `SymmetryOrder.Directional.Survey.Universal,
      `SymmetryOrder.Rate.Directions.Tests,
      `SymmetryOrder.Directional.Axes.S]),
    (`SymmetryOrder.Directional.Survey.direct, #[
      `SymmetryOrder.Directional.Survey.meter,
      `SymmetryOrder.Directional.Axes.atRod,
      `SymmetryOrder.Rate.Directions.Tests,
      `SymmetryOrder.Directional.Survey.gravity,
      `SymmetryOrder.Directional.Survey.energy]),
    (`SymmetryOrder.Directional.Survey.Universal, #[
      `SymmetryOrder.Rate.Tomography.determines,
      `SymmetryOrder.Directional.Response.Network,
      `SymmetryOrder.Directional.Response.Quadratic,
      `SymmetryOrder.Rate.Directions.low,
      `SymmetryOrder.Directional.Survey.Result]),
    (`SymmetryOrder.Directional.Axes.reconstruct, #[
      `SymmetryOrder.Directional.Axes.S,
      `SymmetryOrder.Directional.Axes.O,
      `SymmetryOrder.Directional.Survey.Universal,
      `SymmetryOrder.Directional.Survey.energy,
      `SymmetryOrder.Rate.Directions.Tests]),
    (`SymmetryOrder.Directional.Axes.Ready, #[
      `SymmetryOrder.Directional.Axes.read,
      `SymmetryOrder.Directional.Axes.reconstruct,
      `SymmetryOrder.Directional.Survey.gravity,
      `SymmetryOrder.Rate.Directions.Tests]),
    (`SymmetryOrder.Directional.Filtered.Instrument, #[
      `SymmetryOrder.Directional.Filtered.Result,
      `SymmetryOrder.Directional.Filtered.chain,
      `SymmetryOrder.Directional.Response.Network,
      `SymmetryOrder.Directional.Survey.Universal]),
    (`SymmetryOrder.Directional.Branch.V, #[
      `SymmetryOrder.Directional.Branch.φ,
      `SymmetryOrder.Directional.Branch.rate,
      `SymmetryOrder.Directional.Branch.speed,
      `SymmetryOrder.Directional.Branch.waiting,
      `SymmetryOrder.Directional.Branch.obstruction,
      `SymmetryOrder.Directional.Survey.Universal]),
    (`SymmetryOrder.Directional.Branch.EinsteinScalar, #[
      `SymmetryOrder.Directional.Branch.solves,
      `SymmetryOrder.Directional.Branch.separate,
      `SymmetryOrder.Directional.Branch.waiting,
      `SymmetryOrder.Directional.Branch.obstruction,
      `SymmetryOrder.Rate.Test.law]),
    (`SymmetryOrder.Directional.Berger.At, #[
      `SymmetryOrder.Directional.Hopf.energy,
      `SymmetryOrder.Directional.Hopf.psi,
      `SymmetryOrder.Directional.Berger.forecast,
      `SymmetryOrder.Directional.Survey.Universal,
      `SymmetryOrder.Directional.Response.Network.full]),
    (`SymmetryOrder.Directional.Berger.forecast, #[
      `SymmetryOrder.Directional.Survey.Universal,
      `SymmetryOrder.Directional.Hopf.two_methods,
      `SymmetryOrder.Directional.Survey.fromGains,
      `SymmetryOrder.Directional.Axes.S,
      `SymmetryOrder.Rate.Directions.low]),
    (`SymmetryOrder.Directional.Berger.Ensemble, #[
      `SymmetryOrder.Directional.Berger.Ensemble.inject,
      `SymmetryOrder.Directional.View.current,
      `SymmetryOrder.Directional.View.determines,
      `SymmetryOrder.Directional.Survey.Universal,
      `SymmetryOrder.Directional.Hopf.energy]),
    (`SymmetryOrder.Directional.Field.Model, #[
      `SymmetryOrder.Directional.Field.Model.isolate,
      `SymmetryOrder.Directional.Response.Network.full,
      `SymmetryOrder.Directional.Hopf.energy,
      `SymmetryOrder.Directional.View.determines,
      `SymmetryOrder.Directional.Survey.Universal]),
    (`SymmetryOrder.Directional.Berger.Matter.Path.Physical, #[
      `SymmetryOrder.Directional.Berger.Matter.Path.On,
      `SymmetryOrder.Directional.Berger.Matter.Path.dust,
      `SymmetryOrder.Directional.Berger.Matter.Path.dust_rate,
      `SymmetryOrder.Directional.Hopf.energy,
      `SymmetryOrder.Directional.Survey.Universal,
      `SymmetryOrder.Directional.View.determines]),
    (`SymmetryOrder.Directional.Berger.Matter.Laboratory, #[
      `SymmetryOrder.Directional.Berger.Matter.Sample,
      `SymmetryOrder.Directional.Berger.Matter.Path.On,
      `SymmetryOrder.Directional.Berger.Matter.Laboratory.balance,
      `SymmetryOrder.Directional.Berger.Matter.Path.dust_rate,
      `SymmetryOrder.Directional.Berger.Matter.Path.forecast,
      `SymmetryOrder.Directional.View.determines,
      `SymmetryOrder.Directional.View.history,
      `SymmetryOrder.Directional.Hopf.energy]),
    (`SymmetryOrder.Directional.Berger.Matter.Sample, #[
      `SymmetryOrder.Directional.Berger.Matter.Sample.view,
      `SymmetryOrder.Directional.Berger.Matter.Sample.Outcome,
      `SymmetryOrder.Directional.Berger.Matter.Path.dust_rate,
      `SymmetryOrder.Directional.View.determines,
      `SymmetryOrder.Directional.View.history,
      `SymmetryOrder.Directional.Hopf.energy]),
    (`SymmetryOrder.Directional.Berger.Matter.Path.reduce, #[
      `SymmetryOrder.Directional.View.history,
      `SymmetryOrder.Directional.View.determines,
      `SymmetryOrder.Directional.Berger.Matter.Path.dust_rate,
      `SymmetryOrder.Directional.Berger.Matter.Path.forecast,
      `SymmetryOrder.Directional.Hopf.energy]),
    (`SymmetryOrder.Directional.Berger.Matter.Path.forecast, #[
      `SymmetryOrder.Directional.View.history,
      `SymmetryOrder.Directional.View.determines,
      `SymmetryOrder.Directional.Survey.Universal,
      `SymmetryOrder.Directional.Survey.fromGains,
      `SymmetryOrder.Directional.Axes.S,
      `SymmetryOrder.Rate.Directions.low]),
    (`SymmetryOrder.Directional.Berger.Matter.Laboratory.rest, #[
      `SymmetryOrder.Directional.Hopf.energy,
      `SymmetryOrder.Directional.Berger.Matter.Path.dust_rate,
      `SymmetryOrder.Directional.Berger.Matter.Path.forecast,
      `SymmetryOrder.Directional.View.determines,
      `SymmetryOrder.Directional.View.history]),
    (`SymmetryOrder.Directional.Berger.Matter.Sample.seen, #[
      `SymmetryOrder.Directional.Berger.Matter.Path.forecast,
      `SymmetryOrder.Directional.Berger.Matter.Path.dust_rate,
      `SymmetryOrder.Directional.Berger.Matter.Sample.totalRead,
      `SymmetryOrder.Directional.Hopf.energy,
      `SymmetryOrder.Directional.Hopf.gravity]),
    (`SymmetryOrder.Directional.Berger.Matter.Standing.path, #[
      `SymmetryOrder.Directional.Berger.Matter.Standing.solves,
      `SymmetryOrder.Directional.Berger.Matter.Laboratory.full,
      `SymmetryOrder.Directional.Berger.Matter.Path.dust,
      `SymmetryOrder.Directional.Hopf.energy]),
    (`SymmetryOrder.Directional.Hopf.energy, #[
      `SymmetryOrder.Directional.Hopf.survey,
      `SymmetryOrder.Directional.Hopf.gravity,
      `SymmetryOrder.Directional.Survey.Universal,
      `SymmetryOrder.Rate.Directions.low,
      `SymmetryOrder.Directional.View.history]),
    (`SymmetryOrder.Directional.Hopf.survey, #[
      `SymmetryOrder.Directional.Hopf.energy,
      `SymmetryOrder.Directional.Hopf.profile,
      `SymmetryOrder.Directional.Hopf.gravity,
      `SymmetryOrder.Directional.Hopf.whole,
      `SymmetryOrder.Rate.Directions.Tests]),
    (`SymmetryOrder.Directional.Taub.Event, #[
      `SymmetryOrder.Directional.Taub.E,
      `SymmetryOrder.Directional.Taub.no_factor,
      `SymmetryOrder.Directional.Hopf.energy,
      `SymmetryOrder.Directional.Hopf.survey]),
    (`SymmetryOrder.Directional.Taub.input, #[
      `SymmetryOrder.Directional.Taub.E,
      `SymmetryOrder.Directional.Hopf.energy,
      `SymmetryOrder.Directional.Hopf.survey,
      `SymmetryOrder.Directional.Taub.no_factor]),
    (`SymmetryOrder.Directional.Filtered.Twin.compatible, #[
      `SymmetryOrder.Directional.Filtered.Twin.reach,
      `SymmetryOrder.Directional.Filtered.Twin.minimax,
      `SymmetryOrder.Rate.QShape.diagonal,
      `SymmetryOrder.Directional.Filtered.plane]),
    (`SymmetryOrder.Directional.Berger.transverse, #[
      `SymmetryOrder.Directional.Hopf.energy,
      `SymmetryOrder.Directional.Hopf.psi,
      `SymmetryOrder.Directional.Hopf.survey,
      `SymmetryOrder.Directional.Survey.Universal,
      `SymmetryOrder.Directional.Taub.crossing]),
    (`SymmetryOrder.Directional.Taub.magnetic, #[
      `SymmetryOrder.Directional.Hopf.energy,
      `SymmetryOrder.Directional.Hopf.survey,
      `SymmetryOrder.Directional.Survey.Universal,
      `SymmetryOrder.Directional.Taub.crossing]),
    (`SymmetryOrder.Directional.Axes.sixRates, #[
      `SymmetryOrder.Directional.Axes.atRod,
      `SymmetryOrder.Directional.Axes.reconstruct,
      `SymmetryOrder.Directional.Axes.S,
      `SymmetryOrder.Directional.Axes.O,
      `SymmetryOrder.Directional.Survey.gravity]),
    (`SymmetryOrder.Directional.Survey.Readout, #[
      `SymmetryOrder.Directional.Survey.from_rods,
      `SymmetryOrder.Directional.Response.Network.full]),
    (`SymmetryOrder.Directional.Outer.separates, #[
      `SymmetryOrder.Directional.Outer.finite,
      `SymmetryOrder.Directional.Outer.infinite,
      `SymmetryOrder.Directional.Outer.compare,
      `SymmetryOrder.Directional.Outer.meter,
      `SymmetryOrder.Radial.EinsteinInput.energy,
      `SymmetryOrder.Radial.Plummer.finite_metric,
      `SymmetryOrder.Radial.LogStar.infinite_metric]),
    (`SymmetryOrder.Directional.Outer.meter, #[
      `SymmetryOrder.Radial.EinsteinInput.energy,
      `SymmetryOrder.Radial.Data.energy,
      `SymmetryOrder.Radial.Slice.cluster,
      `SymmetryOrder.Rate.monotone_end,
      `SymmetryOrder.Directional.Outer.compare]),
    (`SymmetryOrder.Directional.Outer.radial, #[
      `SymmetryOrder.Directional.Outer.finite,
      `SymmetryOrder.Directional.Outer.infinite,
      `SymmetryOrder.Directional.Outer.compare,
      `SymmetryOrder.Radial.Plummer.finite_metric,
      `SymmetryOrder.Radial.LogStar.infinite_metric]),
    (`SymmetryOrder.Directional.Berger.Output.power, #[
      `SymmetryOrder.Directional.Hopf.energy,
      `SymmetryOrder.Directional.Hopf.survey,
      `SymmetryOrder.Directional.Berger.Output.signed,
      `SymmetryOrder.Directional.Berger.Output.test,
      `SymmetryOrder.Directional.Berger.Matter.Laboratory.power_test]),
    (`SymmetryOrder.Directional.Berger.Output.testField, #[
      `SymmetryOrder.Directional.Hopf.energy,
      `SymmetryOrder.Directional.Hopf.survey,
      `SymmetryOrder.Directional.Berger.Output.signed,
      `SymmetryOrder.Directional.Berger.Output.reading,
      `SymmetryOrder.Directional.Berger.Output.peak_test]),
    (`SymmetryOrder.Directional.Berger.Matter.Laboratory.full, #[
      `SymmetryOrder.Directional.Berger.Output.power,
      `SymmetryOrder.Directional.Berger.Output.test,
      `SymmetryOrder.Directional.Berger.Matter.Laboratory.power_test]),
    (`SymmetryOrder.Directional.Berger.Ensemble.totalRead, #[
      `SymmetryOrder.Directional.Berger.Output.power,
      `SymmetryOrder.Directional.Hopf.energy,
      `SymmetryOrder.Directional.Hopf.whole,
      `SymmetryOrder.Directional.Berger.Ensemble.drift,
      `SymmetryOrder.Directional.Berger.Trace.infer]),
    (`SymmetryOrder.Directional.Berger.Orbit.synchronize, #[
      `SymmetryOrder.Directional.Berger.Ensemble.inject,
      `SymmetryOrder.Directional.Berger.Output.power,
      `SymmetryOrder.Directional.Hopf.energy,
      `SymmetryOrder.Directional.View.history,
      `SymmetryOrder.Directional.Taub.optimal]),
    (`SymmetryOrder.Directional.Taub.matched, #[
      `SymmetryOrder.Directional.Taub.trial,
      `SymmetryOrder.Directional.Taub.comparison,
      `SymmetryOrder.Directional.Taub.E,
      `SymmetryOrder.Directional.Hopf.energy,
      `SymmetryOrder.Directional.Berger.Trace.record,
      `SymmetryOrder.Directional.Berger.Trace.infer]),
    (`SymmetryOrder.Directional.Berger.Trace.Q, #[
      `SymmetryOrder.Directional.Berger.Trace.Q₁,
      `SymmetryOrder.Directional.Berger.Trace.h₁,
      `SymmetryOrder.Directional.Hopf.energy,
      `SymmetryOrder.Directional.Berger.Trace.infer,
      `SymmetryOrder.Directional.View.history]),
    (`SymmetryOrder.Directional.Berger.Trace.record, #[
      `SymmetryOrder.Directional.Berger.Trace.Q,
      `SymmetryOrder.Directional.Berger.Trace.infer,
      `SymmetryOrder.Directional.Berger.Trace.radius,
      `SymmetryOrder.Directional.Hopf.energy,
      `SymmetryOrder.Directional.Berger.Ensemble.totalRead,
      `SymmetryOrder.Directional.Berger.Trace.timed]),
    (`SymmetryOrder.Directional.Berger.Trace.infer, #[
      `SymmetryOrder.Directional.Berger.Orbit.snapshot,
      `SymmetryOrder.Directional.Berger.Trace.record,
      `SymmetryOrder.Directional.Berger.Trace.Q,
      `SymmetryOrder.Directional.Berger.Trace.reads,
      `SymmetryOrder.Directional.Berger.Trace.total,
      `SymmetryOrder.Directional.Hopf.energy]),
    (`SymmetryOrder.Directional.Berger.Trace.reads, #[
      `SymmetryOrder.Directional.Berger.Trace.infer,
      `SymmetryOrder.Directional.Berger.Trace.radius,
      `SymmetryOrder.Directional.Hopf.energy,
      `SymmetryOrder.Directional.Berger.Trace.at_round,
      `SymmetryOrder.Directional.Taub.matched]),
    (`SymmetryOrder.Directional.Berger.Trace.found, #[
      `SymmetryOrder.Directional.Berger.Trace.infer,
      `SymmetryOrder.Directional.Berger.Trace.invert,
      `SymmetryOrder.Directional.Berger.Trace.total,
      `SymmetryOrder.Directional.Hopf.energy,
      `SymmetryOrder.Directional.Berger.Trace.third]),
    (`SymmetryOrder.Directional.Taub.third_gap, #[
      `SymmetryOrder.Directional.Berger.Trace.timed,
      `SymmetryOrder.Directional.Berger.Trace.total,
      `SymmetryOrder.Directional.Berger.Trace.invert,
      `SymmetryOrder.Directional.Hopf.energy,
      `SymmetryOrder.Directional.Taub.at_origin]),
    (`SymmetryOrder.Kasner.Spectrum.report, #[
      `SymmetryOrder.Kasner.Spectrum.recover,
      `SymmetryOrder.Kasner.Spectrum.mean,
      `SymmetryOrder.Kasner.Spectrum.cubic,
      `SymmetryOrder.Kasner.Powers.energy,
      `SymmetryOrder.Kasner.Surface.curv]),
    (`SymmetryOrder.Kasner.Spectrum.recover, #[
      `SymmetryOrder.Kasner.Spectrum.report,
      `SymmetryOrder.Kasner.Powers.energy,
      `SymmetryOrder.Kasner.Surface.curv,
      `SymmetryOrder.Kasner.measured]),
    (`SymmetryOrder.Kasner.Spectrum.characteristic, #[
      `SymmetryOrder.Kasner.Spectrum.orientation,
      `SymmetryOrder.Kasner.Powers.energy,
      `SymmetryOrder.Kasner.reading,
      `SymmetryOrder.Rate.Directions.Tests.resolve]),
    (`SymmetryOrder.Kasner.ruler, #[
      `SymmetryOrder.Kasner.signal,
      `SymmetryOrder.Kasner.decode,
      `SymmetryOrder.Kasner.Powers.energy,
      `SymmetryOrder.Kasner.measured,
      `SymmetryOrder.Rate.Directions.Tests.resolve]),
    (`SymmetryOrder.Kasner.Powers.ric, #[
      `SymmetryOrder.Kasner.Powers.energy,
      `SymmetryOrder.Kasner.signal,
      `SymmetryOrder.Kasner.measured,
      `SymmetryOrder.Kasner.reading,
      `SymmetryOrder.Directional.View.history]),
    (`SymmetryOrder.Kasner.apparatus, #[
      `SymmetryOrder.Kasner.Powers.energy,
      `SymmetryOrder.Kasner.signal,
      `SymmetryOrder.Kasner.saved,
      `SymmetryOrder.Kasner.measured,
      `SymmetryOrder.Kasner.decode,
      `SymmetryOrder.Kasner.forecast]),
    (`SymmetryOrder.Kasner.saved, #[
      `SymmetryOrder.Kasner.Powers.energy,
      `SymmetryOrder.Kasner.signal,
      `SymmetryOrder.Kasner.measured,
      `SymmetryOrder.Kasner.Noise.estimate,
      `SymmetryOrder.Kasner.decode]),
    (`SymmetryOrder.Kasner.transfer, #[
      `SymmetryOrder.Kasner.Powers.energy,
      `SymmetryOrder.Kasner.signal,
      `SymmetryOrder.Kasner.measured,
      `SymmetryOrder.Kasner.Noise.estimate,
      `SymmetryOrder.Kasner.inverse,
      `SymmetryOrder.Kasner.forecast]),
    (`SymmetryOrder.Kasner.Powers.probe, #[
      `SymmetryOrder.Kasner.Powers.energy,
      `SymmetryOrder.Kasner.measured,
      `SymmetryOrder.Kasner.decode,
      `SymmetryOrder.Kasner.Surface.curv,
      `SymmetryOrder.Kasner.Powers.det,
      `SymmetryOrder.Kasner.Powers.moment]),
    (`SymmetryOrder.Kasner.signal, #[
      `SymmetryOrder.Kasner.Powers.energy,
      `SymmetryOrder.Kasner.measured,
      `SymmetryOrder.Kasner.saved,
      `SymmetryOrder.Kasner.decode,
      `SymmetryOrder.Kasner.forecast,
      `SymmetryOrder.Kasner.Surface.curv]),
    (`SymmetryOrder.Kasner.data, #[
      `SymmetryOrder.Kasner.Powers.energy,
      `SymmetryOrder.Kasner.measured,
      `SymmetryOrder.Kasner.calibrated_forecast,
      `SymmetryOrder.Kasner.recover,
      `SymmetryOrder.Kasner.Noise.estimate]),
    (`SymmetryOrder.Kasner.decode, #[
      `SymmetryOrder.Kasner.Powers.energy,
      `SymmetryOrder.Kasner.signal,
      `SymmetryOrder.Kasner.measured,
      `SymmetryOrder.Kasner.recover,
      `SymmetryOrder.Kasner.saved]),
    (`SymmetryOrder.Kasner.recover, #[
      `SymmetryOrder.Kasner.Powers.energy,
      `SymmetryOrder.Kasner.signal,
      `SymmetryOrder.Kasner.measured,
      `SymmetryOrder.Kasner.saved,
      `SymmetryOrder.Kasner.Powers.measurement]),
    (`SymmetryOrder.Kasner.single, #[
      `SymmetryOrder.Kasner.Powers.energy,
      `SymmetryOrder.Kasner.measured,
      `SymmetryOrder.Kasner.predict,
      `SymmetryOrder.Kasner.inverse,
      `SymmetryOrder.Rate.Directions.Tests.resolve]),
    (`SymmetryOrder.Kasner.Graph.lift, #[
      `SymmetryOrder.Kasner.Powers.energy,
      `SymmetryOrder.Kasner.profile,
      `SymmetryOrder.Kasner.change,
      `SymmetryOrder.Kasner.signal,
      `SymmetryOrder.Kasner.recover]),
    (`SymmetryOrder.Kasner.Surface.radius, #[
      `SymmetryOrder.Kasner.signal,
      `SymmetryOrder.Kasner.Powers.energy,
      `SymmetryOrder.Kasner.Surface.curv,
      `SymmetryOrder.Kasner.measured,
      `SymmetryOrder.Kasner.variation]),
    (`SymmetryOrder.Kasner.Surface.evaluate, #[
      `SymmetryOrder.Kasner.Surface.curv,
      `SymmetryOrder.Kasner.profile,
      `SymmetryOrder.Kasner.law,
      `SymmetryOrder.Kasner.Powers.energy,
      `SymmetryOrder.Kasner.signal,
      `SymmetryOrder.Kasner.recover]),
    (`SymmetryOrder.Kasner.measured, #[
      `SymmetryOrder.Kasner.Powers.energy,
      `SymmetryOrder.Kasner.profile,
      `SymmetryOrder.Kasner.law,
      `SymmetryOrder.Kasner.change,
      `SymmetryOrder.Kasner.signal,
      `SymmetryOrder.Kasner.recover]),
    (`SymmetryOrder.Kasner.variation, #[
      `SymmetryOrder.Kasner.signal,
      `SymmetryOrder.Kasner.Powers.energy,
      `SymmetryOrder.Kasner.measured,
      `SymmetryOrder.Kasner.recover,
      `SymmetryOrder.Kasner.inverse]),
    (`SymmetryOrder.Kasner.Leaf.tangent, #[
      `SymmetryOrder.Kasner.Powers.energy,
      `SymmetryOrder.Kasner.measured,
      `SymmetryOrder.Kasner.profile,
      `SymmetryOrder.Kasner.variation,
      `SymmetryOrder.Kasner.Powers.bound]),
    (`SymmetryOrder.Kasner.Powers.energy, #[
      `SymmetryOrder.Kasner.signal,
      `SymmetryOrder.Kasner.saved,
      `SymmetryOrder.Kasner.transfer,
      `SymmetryOrder.Kasner.recover,
      `SymmetryOrder.Kasner.predict,
      `SymmetryOrder.Kasner.Noise.estimate]),
    (`SymmetryOrder.Kasner.coincide, #[
      `SymmetryOrder.Kasner.Powers.energy,
      `SymmetryOrder.Kasner.measured,
      `SymmetryOrder.Kasner.recover,
      `SymmetryOrder.Kasner.no_factor,
      `SymmetryOrder.Kasner.shrink]),
    (`SymmetryOrder.Kasner.Noise.baseline, #[
      `SymmetryOrder.Kasner.Powers.energy,
      `SymmetryOrder.Kasner.powers,
      `SymmetryOrder.Kasner.signal,
      `SymmetryOrder.Kasner.measured,
      `SymmetryOrder.Kasner.Noise.estimate]),
    (`SymmetryOrder.Kasner.Noise.uniform, #[
      `SymmetryOrder.Kasner.Powers.energy,
      `SymmetryOrder.Kasner.measured,
      `SymmetryOrder.Kasner.recover,
      `SymmetryOrder.Kasner.signal,
      `SymmetryOrder.Kasner.Noise.estimate]),
    (`SymmetryOrder.Kasner.Noise.controls, #[
      `SymmetryOrder.Kasner.Powers.energy,
      `SymmetryOrder.Kasner.measured,
      `SymmetryOrder.Kasner.signal,
      `SymmetryOrder.Kasner.Noise.estimate]),
    (`SymmetryOrder.Kasner.Noise.estimate, #[
      `SymmetryOrder.Kasner.Noise.separation,
      `SymmetryOrder.Kasner.Noise.upper,
      `SymmetryOrder.Kasner.Noise.unavoidable,
      `SymmetryOrder.Kasner.Noise.fit_test,
      `SymmetryOrder.Kasner.Noise.lower]),
    (`SymmetryOrder.Kasner.Noise.unavoidable, #[
      `SymmetryOrder.Kasner.Noise.estimate,
      `SymmetryOrder.Kasner.Noise.chooseAt,
      `SymmetryOrder.Kasner.Noise.upper,
      `SymmetryOrder.Kasner.Noise.controls]),
    (`SymmetryOrder.Kasner.FlatSweep.mass, #[
      `SymmetryOrder.Kasner.Powers.energy,
      `SymmetryOrder.Kasner.law,
      `SymmetryOrder.Kasner.measured,
      `SymmetryOrder.Kasner.recover,
      `SymmetryOrder.Kasner.signal]),
    (`SymmetryOrder.Kasner.FlatSweep.zero, #[
      `SymmetryOrder.Kasner.Powers.energy,
      `SymmetryOrder.Kasner.law,
      `SymmetryOrder.Kasner.measured,
      `SymmetryOrder.Kasner.variation,
      `SymmetryOrder.Kasner.FlatSweep.distinct])]
  for (root, blocked) in blocks do
    let seen ← closure c root
    for n in blocked do
      unless c.decls.contains n do throw <| IO.userError s!"Unknown declaration: {n}"
      if seen.contains n then throw <| IO.userError s!"Unwanted proof dependency: {root} -> {n}"
  IO.println s!"Separation checks passed: {blocks.size} dependency sets"

/-- Lean's replay environment indexes private declarations by their
public spelling too. Diagnose conflicting local auxiliaries explicitly
before attempting replay. Never erase or merge the corresponding proofs. -/
def checkNormalized (c : Corpus) : IO Unit := do
  let mut seen : Std.HashMap Name Name := {}
  for (n, _) in c.decls do
    let k := privateToUserName n
    if let some previous := seen[k]? then
      throw <| IO.userError s!"Normalized name collision: {k} ({previous}, {n})"
    seen := seen.insert k n

def run (details : Bool) : IO Unit := do
  initSearchPath (← findSysroot)
  let c ← readCorpus
  checkNormalized c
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
  checkSharp c details
  checkDirectional0 c details
  checkDirectional1 c details
  checkDirectional2 c details
  checkDirectional3 c details
  checkDirectional4 c details
  checkDirectional5 c details
  checkKasner0 c details
  checkKasner1 c details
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
