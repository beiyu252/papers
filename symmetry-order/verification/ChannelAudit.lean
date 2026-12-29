import Lean.Replay
import Lean.Util.CollectAxioms
import Lean.Util.Path

/-!
# Replay the short-step supplement and optional spatial and propagation extensions

The corpus and kernel checks follow formal/Audit.lean.
The only preloaded declarations for replay come from upstream dependencies.
Local .olean files are read as *data*. Project declarations are replayed into
that fresh environment, including private results and generated auxiliaries.
-/

open Lean

namespace ChannelAudit

def localModule (n : Name) : Bool :=
  n == `ClosedChannel || n == `SpatialLimit || n == `Propagation || (`SymmetryOrder).isPrefixOf n

structure Corpus where
  modules : NameSet := {}
  upstream : NameSet := {}
  decls : Std.HashMap Name ConstantInfo := {}
  owners : Std.HashMap Name Name := {}

/-- Follow the actual import graph, including the supplement. -/
def readCorpus (limit prop : Bool) : IO Corpus := do
  let mut work := #[if prop then `Propagation else if limit then `SpatialLimit else `ClosedChannel]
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

def run (limit prop details : Bool) : IO Unit := do
  initSearchPath (← findSysroot)
  let c ← readCorpus limit prop
  unless c.modules.contains `Propagation == prop do
    throw <| IO.userError "Unexpected propagation module inventory"
  unless c.modules.contains `SpatialLimit == limit do
    throw <| IO.userError "Unexpected spatial module inventory"
  unless c.modules.contains `SymmetryOrder && c.modules.contains `ClosedChannel do
    throw <| IO.userError "Incomplete import graph"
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
      let unit := if c.owners[n]! == `Propagation then "propagation"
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

end ChannelAudit

def main (args : List String) : IO Unit := do
  if args.any (fun s => s != "--list" && s != "--limit" && s != "--propagation") then
    throw <| IO.userError "Expected --propagation, --limit or --list"
  let prop := args.contains "--propagation"
  ChannelAudit.run (args.contains "--limit" || prop) prop (args.contains "--list")
