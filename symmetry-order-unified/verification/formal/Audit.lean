import Lean
import Lean.Replay
import Lean.Util.CollectAxioms

/-!
Adapted from the repository’s SymmetryOrderLaw audit. A separate executable check. Read the compiled project, collect project
constants by module, import only its external dependencies into a fresh
environment and ask Lean's kernel to replay the project declarations.
Audit transitive axioms on the replayed environment.
-/

open Lean

private def localModule (m : Name) : Bool :=
  (`Unified).isPrefixOf m || (`SymmetryOrderLaw).isPrefixOf m || (`SymmetryOrder).isPrefixOf m

private def roots : Array Name := #[
  `SymmetryOrder.Prediction.MatrixStates.physical_readings,
  `SymmetryOrder.Prediction.MatrixStates.criterion,
  `SymmetryOrderLaw.law_from_full_rank,
  `SymmetryOrderLaw.twirl_sum,
  `SymmetryOrderLaw.drift_iff_spectrum,
  `SymmetryOrder.Prediction.Trial.decompose,
  `SymmetryOrder.Prediction.Trial.unit,
  `SymmetryOrder.Prediction.State.quantum,
  `SymmetryOrder.Kraus.three_iff,
  `SymmetryOrderLaw.HistoryData.generator,
  `SymmetryOrderLaw.all_statistics,
  `SymmetryOrderLaw.averaging_identity,
  `SymmetryOrderLaw.kernel_weight_zero,
  `SymmetryOrderLaw.isospectral,
  `SymmetryOrderLaw.minimum_layer,
  `SymmetryOrderLaw.all_layers,
  `SymmetryOrderLaw.pairs_from_minimum,
  `SymmetryOrderLaw.law_from_histories,
  `Unified.standardized,
  `Unified.loss_expand,
  `Unified.loss_nonnegative,
  `Unified.pair_risk,
  `Unified.binary_gain,
  `Unified.pair_rotate,
  `Unified.pair_conservation,
  `Unified.bits_deficit,
  `Unified.split_sum,
  `Unified.split_transport,
  `Unified.half_atom,
  `Unified.spectral_witness,
  `Unified.first_paper,
  `Unified.second_paper,
  `Unified.components,
  `Unified.unified_law,
  `Unified.perm_bits,
  `Unified.perm_gain,
  `Unified.gain_stat,
  `Unified.bits_zero_uniform,
  `Unified.uniform_bits,
  `Unified.unital_equivalence,
  `Unified.entropy_white,
  `Unified.states_convex,
  `Unified.compact_average,
  `Unified.compact_conservation,
  `Unified.rolle_anchored,
  `Unified.along_continuous,
  `Unified.dilute_positive,
  `Unified.dilute_deriv,
  `Unified.slope_entropy,
  `Unified.curvature_entropy,
  `Unified.gain_curvature,
  `Unified.slope_zero,
  `Unified.entropy_samples,
  `Unified.equal_prior_samples,
  `Unified.diluted_equivalence,
  `Unified.Examples.valid,
  `Unified.Examples.same_bits_different_gain,
  `Unified.Examples.same_gain_different_bits,
  `Unified.sampling_grid,
  `Unified.uniform_state,
  `Unified.white_prediction,
  `Unified.white_entropy,
  `Unified.white_path,
  `Unified.convex_family_equivalence,
  `Unified.trace_rotation,
  `Unified.WeakAverage.invariant,
  `Unified.WeakAverage.pair,
  `Unified.WeakAverage.same_value,
  `Unified.WeakAverage.matching,
  `Unified.haar_optimum,
  `Unified.haar_minimax,
  `Unified.haar_components,
  `Unified.haar_nonnegative,
  `Unified.haar_conservation,
  `Unified.read_point,
  `Unified.read_entropy,
  `Unified.prediction_case,
  `Unified.information_nonnegative,
  `Unified.entropy_case,
  `Unified.density_integrable,
  `Unified.information_integrable,
  `Unified.information_total,
  `Unified.all_formulas,
  `Unified.mix_pos,
  `Unified.kernel_eq,
  `Unified.denom_pos,
  `Unified.kernel_continuous,
  `Unified.integrate_atom,
  `Unified.weight_pos,
  `Unified.density_eq,
  `Unified.integrable_density,
  `Unified.integrate_gain,
  `Unified.integral_open,
  `Unified.prior_integral,
  `Unified.dilution,
  `Unified.integrated_components,
  `Unified.snapshot_iff,
  `Unified.drift_iff_samples,
  `Unified.transfer_all,
  `Unified.universal_iff,
  `Unified.master_conservation,
  `Unified.three_tests,
  `Unified.complete_square,
  `Unified.diagonal_bound,
  `Unified.experiment_le,
  `Unified.measurement_optimum,
  `Unified.blend_state,
  `Unified.blend_spectrum,
  `Unified.spectrum_deficit,
  `Unified.mixed_readouts,
  `Unified.mixed_tests,
  `Unified.white_state,
  `Unified.white_reading,
  `Unified.trial_value,
  `Unified.trial_total,
  `Unified.trial_half,
  `Unified.trial_parts,
  `Unified.operational_integrals,
  `Unified.Sampling.poly_insert,
  `Unified.Sampling.coeffs,
  `Unified.Sampling.coeff_nonneg,
  `Unified.Sampling.log_deriv,
  `Unified.Sampling.poly_roots,
  `Unified.Sampling.roots_card,
  `Unified.Sampling.enough_shifts,
  `Unified.unchanged_iff_entropy,
  `Unified.entropy_criterion,
  `Unified.best_increment,
  `Unified.minimax_order,
  `Unified.gain_nonneg,
  `Unified.integral_nonnegative,
  `Unified.components_nonnegative,
  `Unified.Sampling.between,
  `Unified.Sampling.positive_eval,
  `Unified.Sampling.step_deriv,
  `Unified.Sampling.wr_zero,
  `Unified.shift_pos,
  `Unified.shift_inj,
  `Unified.atom_shift,
  `Unified.gain_shift,
  `Unified.recover_shift,
  `Unified.finite_test,
  `Unified.finite_test_bits,
  `Unified.inverse_moment,
  `Unified.logMoment_integrable,
  `Unified.logMoment_zero,
  `Unified.scale_atom_integral,
  `Unified.scale_log_sum,
  `Unified.scale_entropy,
  `Unified.scale_transform,
  `Unified.scale_prior_identity,
  `Unified.scale_resolvent,
  `Unified.scale_test,
  `Unified.scales_iff_priors,
  `Unified.slope_le,
  `Unified.remainder,
  `Unified.strict_gain,
  `Unified.strict_bits,
  `Unified.majorization_iff,
  `Unified.diagonal_read,
  `Unified.diagonal_value,
  `Unified.rot_prod,
  `Unified.rot_back,
  `Unified.rot_hermitian,
  `Unified.value_rot,
  `Unified.diag_comm,
  `Unified.spectral_comm,
  `Unified.value_bound,
  `Unified.value_witness,
  `Unified.Average.matching,
  `Unified.Average.read,
  `Unified.Average.same_value,
  `Unified.restricted_optimum]

def main : IO Unit := do
  initSearchPath (← findSysroot)
  let src ← importModules #[{module := `Unified}] {}
  let mut constants : Std.HashMap Name ConstantInfo := {}
  let mut deps : Array Import := #[]
  let mut seen : NameSet := {}
  let mut modules := 0
  for name in src.header.moduleNames, md in src.header.moduleData do
    if localModule name then
      modules := modules + 1
      for imp in md.imports do
        unless localModule imp.module || seen.contains imp.module do
          deps := deps.push imp
          seen := seen.insert imp.module
      for ci in md.constants do
        if ci.isUnsafe || ci.isPartial then
          throw <| IO.userError s!"Cannot replay {ci.name}"
        if let .axiomInfo _ := ci then
          throw <| IO.userError s!"Project axiom: {ci.name}"
        -- Lean can generate the same equation lemma on demand in two
        -- modules. Check both payloads before counting the name once.
        if let some previous := constants[ci.name]? then
          match previous, ci with
          | .thmInfo left, .thmInfo right =>
            unless left.levelParams == right.levelParams &&
                left.type == right.type && left.value == right.value do
              throw <| IO.userError s!"Conflicting theorem: {ci.name}"
            IO.println s!"shared {ci.name}   same statement and proof"
          | _, _ => throw <| IO.userError s!"Repeated declaration: {ci.name}"
        constants := constants.insert ci.name ci
      IO.println s!"module {name}   declarations {md.constants.size}"
  if constants.isEmpty then throw <| IO.userError "Empty project"
  let base ← importModules deps {}
  for name in base.header.moduleNames do
    if localModule name then throw <| IO.userError s!"Project imported in base: {name}"
  let result ← Lean.Environment.replay constants base
  let mut state : CollectAxioms.State := {}
  for (name, _) in constants.toList do
    unless (result.find? name).isSome do throw <| IO.userError s!"Missing replay: {name}"
    let (_, s) := ((CollectAxioms.collect name).run result).run state
    state := s
  for ax in state.axioms do
    unless #[`propext, `Classical.choice, `Quot.sound].contains ax do
      throw <| IO.userError s!"Unexpected axiom: {ax}"
  for name in roots do
    unless constants.contains name do throw <| IO.userError s!"Missing conclusion: {name}"
    IO.println s!"checked {name}"
  IO.println s!"axioms {state.axioms.map toString |>.qsort (· < ·)}"
  IO.println s!"PASS   modules {modules}   kernel declarations {constants.size}   roots {roots.size}"
