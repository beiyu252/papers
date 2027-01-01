import Lean

/-!
Show a shortest chain for every required inclusion in Audit.lean.
An absent chain causes an error. Exclusions are checked separately by
the exhaustive traversal in Audit.lean after kernel replay.
-/

open Lean

private def localModule (m : Name) : Bool :=
  (`Unified).isPrefixOf m || (`SymmetryOrderLaw).isPrefixOf m || (`SymmetryOrder).isPrefixOf m

private def pairs : Array (Name × Array Name) := #[
  (`Unified.Paper.T28, #[`Unified.Phases.monodromy_rigidity, `Unified.Phases.expansion, `Unified.BoundedChain.reflection, `Unified.Phases.reaches, `Unified.Phases.impossible, `Unified.Phases.transfer, `Unified.SpectralChart.select, `Unified.DeterminantGerm.algebraic, `Unified.TimeContinuation.continue_spectrum, `Unified.Monodromy.rigidity, `Unified.Monodromy.positive_arc, `Unified.Monodromy.positive_points, `Unified.Monodromy.simultaneous_relations, `Unified.Monodromy.period_relation, `Unified.BranchModel.log_chart, `Unified.Monodromy.branchPoly_constant, `Unified.Monodromy.lift_convex, `Unified.Monodromy.first_return, `Unified.Monodromy.Repeats.holomorphic, `Unified.Monodromy.algebraic_pole, `Unified.Monodromy.order_zero, `Unified.Monodromy.puncture_limit, `Unified.Monodromy.infinite_center, `Unified.Monodromy.sphere, `Unified.IntegralSpace.integral_span, `Unified.IntegralSpace.twice, `Unified.IntegralSpace.log_difference, `Unified.Monodromy.strict_pairing]),
  (`Unified.Paper.T29, #[`Unified.EntropyOrbit.family, `Unified.EntropyOrbit.uncountable]),
  (`Unified.Paper.T30, #[`Unified.Monodromy.unique_path, `Unified.Monodromy.FollowsLog.germs, `Unified.Monodromy.FollowsLog.unique, `Unified.Monodromy.path_lift, `Unified.BranchModel.neighborhood]),
  (`Unified.Paper.T31, #[`Unified.Monodromy.period_relation, `Unified.Monodromy.on_chain, `Unified.Monodromy.order_zero, `Unified.Monodromy.branchPoly_constant]),
  (`Unified.Paper.T32, #[`Unified.ProductParameter.rigidity, `Unified.ProductParameter.constant_product, `Unified.ProductParameter.obstruction, `Unified.LogPeriods.loop, `Unified.LogPeriods.finite_heights, `Unified.ProductParameter.fisher]),
  (`Unified.Phases.loop_rigidity, #[`Unified.Phases.expansion, `Unified.Phases.reaches, `Unified.ProductParameter.rigidity, `Unified.LogPeriods.loop, `Unified.TimeContinuation.via_criterion]),
  (`Unified.Paper.T33, #[`Unified.EntropyOrbit.uncountable, `Unified.SpectralChart.select, `Unified.Germs.rigidity, `Unified.Germs.real_fisher, `Unified.AlgebraicModes.fisher, `Unified.LogRows.eliminate, `Unified.Directions.primitive, `Unified.Directions.commutes, `Unified.LogObstruction.no_primitive, `Unified.BranchNorm.descent, `Unified.AtInfinity.rat_log]),
  (`Unified.Paper.T34, #[`Unified.Splitting.analytic_splitting, `Unified.Splitting.split_samples, `Unified.Splitting.remove_pole, `Unified.Splitting.Frame.blocks, `Unified.Splitting.Frame.commutes, `Unified.Splitting.maximal, `Unified.Splitting.even_order, `Unified.SpectralChart.chart_inverse]),
  (`Unified.Paper.T35, #[`Unified.EntropyOrbit.accumulating, `Unified.EntropyOrbit.finite_on_compact, `Unified.Splitting.analytic_splitting, `Unified.Splitting.fixed_zeros, `Unified.Splitting.log_obstruction, `Unified.Splitting.log_term, `Unified.Germs.rigidity, `Unified.LogObstruction.no_primitive]),
  (`Unified.Paper.T36, #[`Unified.Paper.T18, `Unified.Orbit.periodic]),
  (`Unified.Paper.T37, #[`Unified.Monodromy.returns_iff, `Unified.Monodromy.constant_iff, `Unified.Monodromy.annihilates_of_constant, `Unified.Monodromy.local_product, `Unified.Monodromy.spaces_exact, `Unified.IntegralSpace.finite_basis]),
  (`Unified.Paper.T38, #[`Unified.Monodromy.positive_connected, `Unified.Monodromy.endpoint_perp, `Unified.Monodromy.Chain.relation, `Unified.Monodromy.chain_of_joined, `Unified.IntegralSpace.log_difference, `Unified.Monodromy.on_chain, `Unified.Monodromy.period_relation]),
  (`Unified.Paper.T28_source, #[`Unified.Paper.T28, `Unified.Paper.full_trace_iff, `Unified.Paper.drift_trace, `Unified.hermitian_pair_real, `Unified.Paper.velocity_hermitian, `SymmetryOrderLaw.twirl_sum, `Unified.Phases.monodromy_rigidity]),
  (`Unified.Paper.T28_compact, #[`Unified.Paper.T28, `Unified.Paper.full_trace_iff, `Unified.Paper.velocity_hermitian, `Unified.compact_average, `Unified.WeakAverage.matching, `Unified.supported_of_moments, `Unified.relative_uniform, `Unified.relative_finite, `SymmetryOrderLaw.twirl_sum, `Unified.Phases.monodromy_rigidity]),
  (`Unified.Paper.T39, #[`Unified.Window.closed_interval, `Unified.Window.Solves.constant, `Unified.Window.Solves.from_samples, `Unified.Window.Solves.unique, `Unified.Window.Solves.pair, `Unified.Contact.at_limit, `Unified.Contact.level, `Unified.Contact.profile, `Unified.Contact.open_profile, `Unified.Contact.vanished, `Unified.Splitting.log_coefficients, `Unified.Paper.T28, `Unified.Phases.monodromy_rigidity]),
  (`Unified.Paper.T39_samples, #[`Unified.Window.Solves.from_samples, `Unified.Window.Solves.extend, `Unified.Window.Solves.agree, `Unified.Contact.hermitian_global, `Unified.Contact.trace_global, `Unified.Contact.fit_iff, `Unified.Contact.pattern, `Unified.Contact.propagates, `Unified.Splitting.analytic_splitting, `Unified.Splitting.log_term, `Unified.Splitting.log_obstruction, `Unified.Contact.at_limit, `Unified.Paper.T28]),
  (`Unified.Paper.T39_bounded, #[`Unified.Window.Solves.bounded, `Unified.Contact.bounded_samples, `Unified.Window.Solves.from_samples, `Unified.Contact.level, `Unified.Paper.T28]),
  (`Unified.Paper.T40, #[`Unified.Contact.profile, `Unified.Contact.profile_iff_rank, `Unified.Contact.analytic_of_rank, `Unified.Contact.rank_near, `Unified.Contact.active_count, `Unified.Contact.pattern, `Unified.Contact.vanished, `Unified.Contact.propagates]),
  (`Unified.Paper.T40_local, #[`Unified.Contact.analytic_iff_rank, `Unified.Contact.fixed_slots, `Unified.Contact.rank_slots, `Unified.Contact.vanished]),
  (`Unified.Paper.T41, #[`Unified.Contact.rigid_iff, `Unified.Contact.accumulation_iff, `Unified.Contact.finite_hits, `Unified.Contact.locally_finite, `Unified.Contact.at_limit, `Unified.Paper.T28]),
  (`Unified.Paper.T42, #[`Unified.Window.Solves.drift, `Unified.Contact.drift_limit, `Unified.Contact.constant_moments, `Unified.Contact.rigid_of_spectrum]),
  (`Unified.Paper.T43, #[`Unified.Window.differential_iff, `Unified.Window.zero_interior, `Unified.Window.hermitian_deriv]),
  (`Unified.Paper.T43_linear, #[`Unified.Window.equivalences, `Unified.Window.extended, `Unified.Window.quiet_extension, `Unified.Contact.at_limit]),
  (`Unified.Paper.T44, #[`Unified.Window.bits_samples, `Unified.Window.matching_bits, `Unified.Window.Solves.from_samples, `Unified.Contact.at_limit]),
  (`Unified.Paper.T45, #[`Unified.Relations.hermitian, `Unified.Relations.sufficient, `Unified.Relations.extend_independent, `Unified.Relations.necessary]),
  (`Unified.Paper.T46, #[`Unified.Relations.sharp, `Unified.Relations.moment_independent, `Unified.Relations.impossible, `Unified.Relations.automatic, `Unified.Relations.cube, `Unified.Relations.flat]),
  (`Unified.Paper.T47, #[`Unified.Realization.criterion, `Unified.Realization.glue, `Unified.Realization.local_model, `Unified.Realization.local_system, `Unified.Realization.factor, `Unified.Realization.good_of_average, `Unified.Realization.window_derivative, `Unified.Realization.at_boundary, `Unified.Realization.finite_at]),
  (`Unified.Paper.T48, #[`Unified.Realization.from_samples, `Unified.Realization.criterion, `Unified.Realization.Model.rigid, `Unified.Realization.fields, `Unified.Realization.derivative, `Unified.Contact.level, `Unified.Germs.rigidity]),
  (`Unified.Paper.T48_family, #[`Unified.Realization.equivalence, `Unified.Realization.from_samples, `Unified.Realization.fields, `Unified.Germs.rigidity]),
  (`Unified.Paper.T49, #[`Unified.SpectralTest.exact_trace, `Unified.SpectralTest.rigid_of_test, `Unified.SpectralTest.exact_test, `Unified.SpectralTest.fixed_near, `Unified.SpectralTest.local_split, `Unified.SpectralTest.time_chart, `Unified.SpectralTest.Moments.all, `Unified.SpectralTest.newton_root, `Unified.SpectralTest.algebraic_slots, `Unified.Contact.vanished]),
  (`Unified.Paper.T50, #[`Unified.Paper.T49, `Unified.SpectralTest.one_parameter, `Unified.SpectralTest.many_modes, `Unified.ProductParameter.rigidity, `Unified.Germs.rigidity]),
  (`Unified.Paper.T51, #[`Unified.Sampling.exact_bounded, `Unified.Sampling.entropy_decides, `Unified.Sampling.drift_decides, `Unified.Sampling.together_infinite, `Unified.Sampling.finite_counter, `Unified.Sampling.empty_counter, `Unified.Sampling.witness, `Unified.Sampling.phases_counter, `Unified.Sampling.zero_jet, `Unified.Sampling.distinct, `Unified.Contact.at_limit, `Unified.Contact.drift_limit]),
  (`Unified.Paper.T52, #[`Unified.Sampling.finite_counter, `Unified.Sampling.witness, `Unified.Sampling.equal_velocity, `Unified.Sampling.definite, `Unified.Sampling.purity, `Unified.Sampling.reference, `Unified.Sampling.dimension_count]),
  (`Unified.Paper.T53, #[`Unified.FiniteTests.known, `Unified.FiniteTests.finite_selection, `Unified.FiniteTests.select_drift, `Unified.FiniteTests.select_spectrum, `Unified.FiniteTests.compress, `Unified.FiniteTests.select, `Unified.FiniteTests.prefix_bound, `Unified.FiniteTests.two_steps, `Unified.FiniteTests.schedule_inj, `Unified.FiniteTests.rescale]),
  (`Unified.Paper.T54, #[`Unified.Incidence.Isolated.dimension, `Unified.Incidence.isolated_bound, `Unified.Incidence.reduction, `Unified.Incidence.pullback, `Unified.Incidence.change_inverse, `Unified.Incidence.regular, `Unified.Incidence.flat_line]),
  (`Unified.Paper.T55, #[`Unified.Incidence.succeeds_on, `Unified.Incidence.uniform_generic, `Unified.Incidence.restricted_bound, `Unified.Incidence.affine_of_samples, `Unified.Incidence.scalar_representation, `Unified.Incidence.recurrence, `Unified.Incidence.isolated_incidence, `Unified.Incidence.sound, `Unified.Incidence.finite_powers, `Unified.Incidence.log_zero, `Unified.Incidence.reduced_dimension]),
  (`Unified.Paper.T55_refined, #[`Unified.Incidence.succeeds_on, `Unified.Incidence.slice_generic, `Unified.Incidence.slice_bound, `Unified.Incidence.slice_dimension, `Unified.Incidence.gauge_onto, `Unified.Incidence.in_slice, `Unified.Incidence.represent, `Unified.Incidence.set_row, `Unified.Incidence.rotate_diag, `Unified.Incidence.reduced_solution, `Unified.Incidence.restricted_bound, `Unified.Incidence.detect_constant, `Unified.Incidence.Isolated.dimension, `Unified.Contact.finite_hits]),
  (`Unified.Paper.T56, #[`Unified.Incidence.fixed_window, `Unified.Incidence.fixed_generic, `Unified.Incidence.fixed_dimension, `Unified.Incidence.affine_from_anchor, `Unified.Incidence.family_bound, `Unified.Incidence.restricted_bound, `Unified.Contact.finite_hits]),
  (`Unified.Paper.T57, #[`Unified.Lower.lower, `Unified.Lower.all_fail, `Unified.Lower.invisible, `Unified.Lower.amplitude_zero, `Unified.Lower.unique_gap, `Unified.Lower.orbit_ode, `Unified.Lower.not_rigid, `Unified.Lower.excess]),
  (`Unified.Paper.T58, #[`Unified.Lower.joint_fail, `Unified.Lower.counter, `Unified.Lower.drift_sample, `Unified.Lower.reference_rigid, `Unified.Lower.excess]),
  (`Unified.Paper.T59, #[`Unified.Incidence.bracket, `Unified.Incidence.adequate, `Unified.Incidence.fixed_generic, `Unified.Incidence.necessary, `Unified.Lower.lower]),
  (`Unified.Paper.T60, #[`Unified.Incidence.select_in, `Unified.Incidence.sparse, `Unified.Incidence.escape, `Unified.Incidence.bad_transfer, `Unified.Incidence.box, `Unified.Incidence.uniform_generic, `Unified.Sampling.exact_bounded]),
  (`Unified.Window.analytic_only, #[`Unified.Chart.analytic_paths, `Unified.Window.equivalences]),
  (`Unified.ShortExamples.finite_lifetime, #[`Unified.ShortExamples.legal]),
  (`Unified.ShortExamples.strict, #[`Unified.ShortExamples.returns, `Unified.ShortExamples.diverges, `Unified.ShortExamples.loop_rigid, `Unified.ShortExamples.loop_small]),
  (`Unified.Paper.T61, #[`Unified.Tolerance.exact_window, `Unified.Tolerance.exact_orbit, `Unified.Tolerance.exact_hits, `Unified.Tolerance.flat_sum, `Unified.Tolerance.flat_log, `Unified.Tolerance.minimum_power, `Unified.Tolerance.no_near_log, `Unified.Contact.at_limit, `Unified.Paper.T28]),
  (`Unified.Paper.T61_sequence, #[`Unified.Tolerance.sequence_iff]),
  (`Unified.Paper.T62, #[`Unified.Tolerance.criterion_on, `Unified.Tolerance.necessary, `Unified.Tolerance.sufficient, `Unified.Tolerance.hidden_window, `Unified.Tolerance.counter, `Unified.Tolerance.small_clock, `Unified.Tolerance.power_cover, `Unified.Tolerance.minorant, `Unified.Tolerance.attenuated_orbit, `Unified.Tolerance.gain_control, `Unified.Tolerance.proxy, `Unified.Sampling.distinct, `Unified.Tolerance.flat_log, `Unified.Realization.fields]),
  (`Unified.Paper.T63, #[`Unified.Nearby.comparison, `Unified.Nearby.distance_formula, `Unified.Nearby.cross_entry, `Unified.Nearby.weight_row, `Unified.Nearby.weight_column, `Unified.Nearby.square_root_average, `Unified.Nearby.scalar, `Unified.Nearby.log_small, `Unified.Nearby.log_ratio]),
  (`Unified.Paper.T64, #[`Unified.Nearby.observed_window, `Unified.Nearby.near_hits, `Unified.Nearby.realized, `Unified.Nearby.negative, `Unified.Nearby.power_gap, `Unified.Nearby.affine, `Unified.Nearby.linear_value, `Unified.Nearby.comparison, `Unified.Nearby.enlarged, `Unified.Tolerance.exact_hits, `Unified.Contact.at_limit, `Unified.Paper.T28]),
  (`Unified.Paper.T64_hidden, #[`Unified.Nearby.model_window, `Unified.Nearby.near_hits, `Unified.Nearby.transfer, `Unified.Nearby.comparison, `Unified.Tolerance.flat_log, `Unified.Realization.Model.rigid, `Unified.Germs.rigidity]),
  (`Unified.Paper.T64_profile, #[`Unified.Paper.T40, `Unified.Nearby.near_hits, `Unified.Nearby.realized, `Unified.Nearby.transfer, `Unified.Tolerance.flat_log]),
  (`Unified.Paper.T65, #[`Unified.Nearby.sharp, `Unified.Nearby.model_window, `Unified.Nearby.required, `Unified.Nearby.obstruction, `Unified.Nearby.choose_witness, `Unified.Nearby.pair_control, `Unified.Nearby.amplitude_cost, `Unified.Tolerance.small_clock, `Unified.Nearby.negative, `Unified.Nearby.comparison, `Unified.Realization.Model.rigid, `Unified.Paper.T28]),
  (`Unified.Paper.T65_pair, #[`Unified.Nearby.obstruction, `Unified.Nearby.pair_control, `Unified.Nearby.choose_witness, `Unified.Nearby.pack_difference, `Unified.Tolerance.chord_time, `Unified.Tolerance.gain_control, `Unified.Sampling.distinct]),
  (`Unified.Paper.T66, #[`Unified.Paper.T65, `Unified.Nearby.polynomial_test, `Unified.Nearby.analytic_test, `Unified.Nearby.dominated, `Unified.Nearby.poly_bound, `Unified.Tolerance.power_cover]),
  (`Unified.Paper.T67, #[`Unified.Paper.T65, `Unified.Nearby.analytic_zeros, `Unified.Tolerance.analytic_tolerance]),
  (`Unified.Paper.T67_positive, #[`Unified.Paper.T65, `Unified.Nearby.positive_choice, `Unified.Nearby.rapid_small]),
  (`Unified.Paper.T67_power, #[`Unified.Paper.T65, `Unified.Nearby.power_fails, `Unified.Nearby.dominated]),
  (`Unified.Contact.profile, #[`Unified.Contact.propagates, `Unified.Contact.open_profile, `Unified.Contact.hermitian_global, `Unified.Contact.trace_global, `Unified.Contact.vanished, `Unified.Splitting.log_obstruction, `Unified.Splitting.analytic_splitting]),
  (`Unified.Window.compact_samples, #[`Unified.Window.bits_samples, `Unified.Window.matching_bits, `Unified.compact_average, `Unified.WeakAverage.matching, `Unified.Contact.at_limit, `Unified.Paper.T28]),
  (`Unified.Paper.T68, #[`Unified.SharpSamples.critical_windows, `Unified.SharpSamples.failure_box, `Unified.SharpSamples.fit_window, `Unified.SharpSamples.retime, `Unified.SharpSamples.bad_open, `Unified.SharpSamples.full_system, `Unified.SharpSamples.full_frame, `Unified.SharpSamples.all_phases, `Unified.SharpSamples.full_rank, `Unified.SharpSamples.chart, `Unified.SharpSamples.local_log, `Unified.SharpSamples.normalized, `Unified.SharpSamples.polar, `Unified.SharpSamples.radius, `Unified.SharpSamples.tilted, `Unified.SharpSamples.complement, `Unified.SharpSamples.realize, `Unified.SharpSamples.march_ode, `Unified.SharpSamples.separate, `Unified.SharpSamples.local_failure, `Unified.SharpSamples.vary, `Unified.SharpSamples.line_test, `Unified.SharpSamples.nonsingular, `Unified.SharpSamples.direction, `Unified.SharpSamples.rows_separate, `Unified.SharpSamples.open_failure, `Unified.SharpSamples.cross_reading, `Unified.SharpSamples.Failure.window, `Unified.Contact.finite_hits]),
  (`Unified.Paper.T69, #[`Unified.SharpSamples.sharp_all, `Unified.SharpSamples.volume_all, `Unified.SharpSamples.sharp_volume, `Unified.SharpSamples.sharp, `Unified.SharpSamples.scalar_failure, `Unified.SharpSamples.critical_windows, `Unified.Incidence.fixed_generic, `Unified.Incidence.fixed_dimension, `Unified.Incidence.prescribed]),
  (`Unified.Paper.T69_minimum, #[`Unified.SharpSamples.sharp_all, `Unified.SharpSamples.sharp, `Unified.SharpSamples.critical_windows, `Unified.Incidence.adequate, `Unified.Incidence.fixed_generic]),
  (`Unified.Paper.T70, #[`Unified.SharpSamples.sharp_window, `Unified.SharpSamples.critical_windows, `Unified.SharpSamples.Failure.window, `Unified.Incidence.fixed_window, `Unified.Incidence.fixed_generic]),
  (`Unified.Paper.T70_one, #[`Unified.SharpSamples.one_window, `Unified.SharpSamples.one_state, `Unified.uniform_state]),
  (`Unified.Paper.T70_extension, #[`Unified.Paper.T70, `Unified.Paper.T69, `Unified.Incidence.fixed_window, `Unified.SharpSamples.critical_windows, `Unified.Incidence.fixed_generic]),
  (`Unified.Paper.T70_states, #[`Unified.Paper.T70_extension, `Unified.Paper.T70, `Unified.Paper.T69, `Unified.Incidence.fixed_window, `Unified.SharpSamples.Failure.window]),
  (`Unified.Paper.T70_state_one, #[`Unified.SharpSamples.one_state, `Unified.Window.Solves.constant, `Unified.uniform_state]),
  (`Unified.SharpSamples.bad_open, #[`Unified.SharpSamples.full_system, `Unified.SharpSamples.full_frame, `Unified.SharpSamples.scaled_hit, `Unified.SharpSamples.phase, `Unified.SharpSamples.turn, `Unified.SharpSamples.away, `Unified.SharpSamples.normalized_sum, `Unified.SharpSamples.tilted, `Unified.SharpSamples.full_rank, `Unified.SharpSamples.local_failure, `Unified.SharpSamples.zero_error, `Unified.SharpSamples.usable, `Unified.SharpSamples.rows_separate, `Unified.SharpSamples.row_return, `Unified.SharpSamples.repeated, `Unified.SharpSamples.growth_step, `Unified.SharpSamples.open_failure, `Unified.SharpSamples.another_reading]),
  (`Unified.SharpSamples.sharp_volume, #[`Unified.SharpSamples.Failure.bad, `Unified.SharpSamples.critical_windows, `Unified.Incidence.fixed_generic])]

private abbrev Paths := Std.HashMap Name (List Name)

/-- Breadth-first traversal of references in both type and body.
    Each reversed path starts at its target in the map. Sorting the
    successors breaks ties independently of the hash map's iteration order. -/
private def traceFrom (cs : Std.HashMap Name ConstantInfo) (root : Name) : IO Paths := do
  let mut q := #[root]
  let mut found : Paths := ({} : Paths).insert root [root]
  for i in [:cs.size] do
    let some n := q[i]? | break
    let some info := cs[n]? | throw <| IO.userError s!"Unknown declaration: {n}"
    let some trail := found[n]? | throw <| IO.userError s!"Unreached entry: {n}"
    let deps := info.getUsedConstantsAsSet.toList.filter (fun d => cs.contains d)
    for d in deps.mergeSort (fun a b => toString a < toString b) do
      unless found.contains d do
        q := q.push d
        found := found.insert d (d :: trail)
  return found

def main : IO Unit := do
  initSearchPath (← findSysroot)
  let project ← importModules #[{module := `Unified}] {}
  let mut cs : Std.HashMap Name ConstantInfo := {}
  for name in project.header.moduleNames, md in project.header.moduleData do
    if localModule name then
      for ci in md.constants do
        cs := cs.insert ci.name ci
  for (root, targets) in pairs do
    let reached ← traceFrom cs root
    for t in targets do
      let some path := reached[t]? | throw <| IO.userError s!"No path from {root} to {t}"
      IO.println (String.intercalate " -> " (path.reverse.map toString))
