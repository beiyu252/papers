import Lean

/-!
Trace references for the forty selected declarations in the comparison
with section 17 of the source paper. This is a diagnostic on the compiled
project. Run Audit.lean for the kernel replay and separate exclusion tests.
-/

open Lean

private def localModule (m : Name) : Bool :=
  (`Unified).isPrefixOf m || (`SymmetryOrderLaw).isPrefixOf m || (`SymmetryOrder).isPrefixOf m

private def targets : Array Name := #[
  `Unified.Paper.T28_source,
  `Unified.Paper.T28_compact,
  `Unified.Paper.full_trace_iff,
  `Unified.BoundedChain.no_chain,
  `Unified.BoundedChain.finite_modes,
  `Unified.Phases.pure_frequency,
  `Unified.Phases.expansion,
  `Unified.Phases.product_form,
  `Unified.Phases.reaches,
  `Unified.Phases.phase_moments,
  `Unified.SpectralChart.chart_inverse,
  `Unified.SpectralChart.select,
  `Unified.DeterminantGerm.algebraic,
  `Unified.SpectralChart.via_positive,
  `Unified.ClearBranches.bezout,
  `Unified.BranchModel.regular_cofinite,
  `Unified.BranchModel.log_chart,
  `Unified.Paper.T30,
  `Unified.Monodromy.chain_iff_joined,
  `Unified.Monodromy.Chain.entropic,
  `Unified.Monodromy.period_relation,
  `Unified.Monodromy.agree_height,
  `Unified.Monodromy.simultaneous_relations,
  `Unified.Monodromy.lift_convex,
  `Unified.Monodromy.Frame.bij,
  `Unified.Monodromy.Frame.formula,
  `Unified.Monodromy.first_return,
  `Unified.Monodromy.root_after_power,
  `Unified.Monodromy.meromorphic_root,
  `Unified.Monodromy.order_zero,
  `Unified.Monodromy.unit_after_power,
  `Unified.Monodromy.puncture_limit,
  `Unified.Monodromy.infinite_center,
  `Unified.Monodromy.branchPoly_constant,
  `Unified.Monodromy.on_chain,
  `Unified.IntegralSpace.integral_span,
  `Unified.Monodromy.strict_pairing,
  `Unified.TimeContinuation.continue_spectrum,
  `Unified.Phases.monodromy_rigidity,
  `Unified.Paper.T28]

/-- The priority is deliberate. A target used by T28 is reported there,
    even if it is closer to another theorem. The two formulations of the
    original sum are followed by the auxiliary continuation results. -/
private def starts : Array Name := #[
  `Unified.Paper.T28, `Unified.Paper.T28_source, `Unified.Paper.T28_compact,
  `Unified.Paper.T30, `Unified.Paper.T31, `Unified.Paper.T37, `Unified.Paper.T38]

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
  unless targets.size == 40 && targets.toList.eraseDups.length == targets.size do
    throw <| IO.userError "Unexpected selection"
  let mut witnesses : Paths := {}
  for root in starts do
    let reached ← traceFrom cs root
    for t in targets do
      if !witnesses.contains t then
        if let some trail := reached[t]? then
          witnesses := witnesses.insert t trail.reverse
  for t in targets do
    let some trail := witnesses[t]? | throw <| IO.userError s!"No path to {t}"
    IO.println (String.intercalate " -> " (trail.map toString))
