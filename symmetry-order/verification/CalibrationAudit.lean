import Lean.Replay
import Lean.Util.CollectAxioms
import Lean.Util.Path

/-!
# Replay all six supplements, including clock comparison and energy calibration

The corpus and kernel checks follow formal/Audit.lean.
The only preloaded declarations for replay come from upstream dependencies.
Local .olean files are read as *data*. Project declarations are replayed into
that fresh environment, including private results and generated auxiliaries.
-/

open Lean

namespace CalibrationAudit

def instruments : Array Name := #[
  `Controller, `Reach, `ClockChain, `ClockGravity,
  `QuantumRecord, `ClockBranch, `ClockAxes, `CausalClock, `OpticalChain,
  `Capture, `MatchedDrive, `Throat, `UniformTube,
  `PointerMeter, `ElasticClock, `ClockNetwork, `BlindClock,
  `NetworkEnergy, `CausalCylinder, `LatticePair, `LatticePulse,
  `CylinderArray, `FarNoise, `ClockMaterial, `LapseBounds,
  `MaterialLaw, `ClockRouting, `PlaneFlow, `RadialFlow,
  `TubeExperiment, `ForceStandard, `StrokeWork, `ForceReading,
  `FieldWork, `DirectionalWork, `StrainClosure, `StressField,
  `Unmarked, `SealedSystem, `MovingTube, `SmoothLoss,
  `HarmonicServo, `LineField, `Carriers, `DriftingArray,
  `HybridHistory, `MirrorSignal, `PhaseField, `TwoHistories,
  `SelfConsistent, `JointMirror, `HybridEnergy, `HybridTest,
  `HybridWork, `FiniteClock,
  `PhaseChord, `ChordDetector, `ReferenceMotion, `ClosingClocks,
  `WeightedMarker, `ClockCode, `DoublingTest, `ClockTerminal,
  `SectionWork, `ClockEnergy, `ClockRulers, `ClockBulk,
  `BulkLaw, `VirtualPressure, `PowerFlow, `RoundCell,
  `ClosedStandards, `ExpansionWork, `ExpansionSigns, `DetectorTails,
  `DetectorTest, `CausalScan, `ClockScanner, `PhysicalReception,
  `GraphClock, `ProductGravity, `GraphStrain, `GraphLength,
  `LeafTotals, `BiaxialMetric, `BiaxialBand, `BiaxialField,
  `BiaxialWork, `BiaxialSigns, `DoubleQubit, `CalibratedWork,
  `FrameTensor, `ProductConnection, `TensorReading]

def localModule (n : Name) : Bool :=
  instruments.contains n ||
  n == `ClosedChannel || n == `SpatialLimit || n == `Propagation || (`SymmetryOrder).isPrefixOf n

structure Corpus where
  modules : NameSet := {}
  upstream : NameSet := {}
  decls : Std.HashMap Name ConstantInfo := {}
  owners : Std.HashMap Name Name := {}

/-- Follow the actual import graph, including the supplement. -/
def readCorpus : IO Corpus := do
  let mut work := #[`TensorReading]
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
  for mod in instruments ++ #[`SymmetryOrder, `ClosedChannel, `SpatialLimit, `Propagation] do
    unless c.modules.contains mod do
      throw <| IO.userError s!"Missing project module: {mod}"
  checkNormalized c
  let mut upstream := #[]
  let count := c.modules.size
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
      let mut edges : Array String := #[]
      for j in ci.getUsedConstantsAsSet do
        if c.decls.contains j then edges := edges.push j.toString
      let kind := if let .thmInfo _ := ci then "thm" else "def"
      let unit := if instruments.contains c.owners[n]! then c.owners[n]!.toString
        else if c.owners[n]! == `Propagation then "propagation"
        else if c.owners[n]! == `SpatialLimit then "spatial"
        else if c.owners[n]! == `ClosedChannel then "supplement" else "library"
      IO.println ("NODE\t" ++ String.intercalate "\t" ([unit, kind, n.toString] ++ edges.toList))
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

end CalibrationAudit

def main (args : List String) : IO Unit := do
  if args.any (fun s => s != "--list") then
    throw <| IO.userError "Expected --list"
  CalibrationAudit.run (args.contains "--list")
