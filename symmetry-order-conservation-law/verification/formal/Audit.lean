import Lean
import Lean.Replay
import Lean.Util.CollectAxioms

/-!
A separate executable check. Read the compiled project, collect project
constants by module, import only its external dependencies into a fresh
environment and ask Lean's kernel to replay the project declarations.
Audit transitive axioms on the replayed environment.
-/

open Lean

private def localModule (m : Name) : Bool :=
  (`SymmetryOrderLaw).isPrefixOf m

private def roots : Array Name := #[
  `SymmetryOrderLaw.branch_rate_zero, `SymmetryOrderLaw.isospectral,
  `SymmetryOrderLaw.symmetry_order_law, `SymmetryOrderLaw.law_of_internal_pairs,
  `SymmetryOrderLaw.minimum_layer, `SymmetryOrderLaw.beats_of_dense,
  `SymmetryOrderLaw.Refinement.queries, `SymmetryOrderLaw.Ellipse.actual_entropy_drop,
  `SymmetryOrderLaw.Ellipse.half_spectral, `SymmetryOrderLaw.Ellipse.actual_obstruction,
  `SymmetryOrderLaw.recover_face, `SymmetryOrderLaw.all_layers,
  `SymmetryOrderLaw.binary_pair, `SymmetryOrderLaw.pairs_from_minimum,
  `SymmetryOrderLaw.law_from_minimum, `SymmetryOrderLaw.Ellipse.minimum_unavailable,
  `SymmetryOrderLaw.Ellipse.signal_twirl, `SymmetryOrderLaw.Ellipse.strict_twirl_gain,
  `SymmetryOrderLaw.drift_iff_spectrum, `SymmetryOrderLaw.law_from_approximation,
  `SymmetryOrderLaw.spectra_of_periods,
  `SymmetryOrderLaw.HistoryData.generator, `SymmetryOrderLaw.state_compact,
  `SymmetryOrderLaw.HistoryData.flow, `SymmetryOrderLaw.law_from_histories,
  `SymmetryOrderLaw.law_from_full_rank, `SymmetryOrderLaw.actual_spectral_branches,
  `SymmetryOrderLaw.Ellipse.plane_counterexample,
  `SymmetryOrderLaw.Ellipse.minimum_not_approximable,
  `SymmetryOrderLaw.Device.wired_moments,
  `SymmetryOrderLaw.Device.wired_entropy,
  `SymmetryOrderLaw.Device.total_of_wired,
  `SymmetryOrderLaw.Device.test_marginal,
  `SymmetryOrderLaw.Device.include_device,
  `SymmetryOrderLaw.Device.upper_block,
  `SymmetryOrderLaw.Device.joint_gain,
  `SymmetryOrderLaw.Device.joint_upper,
  `SymmetryOrderLaw.Device.joint_rate,
  `SymmetryOrderLaw.Device.joint_fails,
  `SymmetryOrderLaw.Device.one_delay_bound,
  `SymmetryOrderLaw.Device.advance_coords,
  `SymmetryOrderLaw.Device.correlated_bound,
  `SymmetryOrderLaw.Device.advance_joint,
  `SymmetryOrderLaw.Device.complete_data,
  `SymmetryOrderLaw.Device.actual_bound,
  `SymmetryOrderLaw.Device.stable_bound,
  `SymmetryOrderLaw.Device.positive_margin,
  `SymmetryOrderLaw.Device.attained,
  `SymmetryOrderLaw.Device.no_minimum,
  `SymmetryOrderLaw.Device.whole_counterexample]

def main : IO Unit := do
  initSearchPath (← findSysroot)
  let src ← importModules #[{module := `SymmetryOrderLaw}] {}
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
