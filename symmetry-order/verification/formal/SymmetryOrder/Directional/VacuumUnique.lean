import SymmetryOrder.Directional.VacuumFlow
import SymmetryOrder.Directional.Window

noncomputable section

open Set
open scoped Interval

namespace SymmetryOrder.Directional.Berger

open Field

namespace Orbit

/-!
# Diagonal propagation for the actual vacuum equations

The two-point algebra is just a device to put both solutions in
one system. A shared clock and Λ give a single local expansion.
-/

def ev (i : Bool) : (Bool → ℂ) →⋆ₐ[ℝ] ℂ where
  toAlgHom := Pi.evalAlgHom ℝ (fun _ : Bool => ℂ) i
  map_star' _ := rfl

def paired (p q : Orbit) (i : Bool) : Orbit := if i then q else p

variable {N : ℝ → ℝ} {Λ s t : ℝ} {p q : Orbit}

theorem unique (hp : p.Solves N Λ [[s,t]]) (hq : q.Solves N Λ [[s,t]])
    (hn : ContinuousOn N [[s,t]]) (start : p.now s = q.now s) :
    p.now t = q.now t := by
  let U : StarSubalgebra ℝ (Bool → ℂ) := StarAlgHom.equalizer (ev false) (ev true)
  have cl : IsClosed (U : Set (Bool → ℂ)) :=
    isClosed_eq (continuous_apply false) (continuous_apply true)
  have sol (l : Bool) : (paired p q l).Solves N Λ [[s,t]] := by
    cases l
    · exact hp
    · exact hq
  have init (i : Coord) : batch (paired p q) i s ∈ U :=
    congrArg Complex.ofReal (congrFun start i)
  have e := moves (z := batch (paired p q)) (drive := 0) (system sol)
    hn (fun _ _ _ => rfl) U cl init
  funext i
  exact Complex.ofReal_injective (e i)

def snapshot (p : Orbit) (s : ℝ) := (p.a s,p.b s,p.U s,p.V s)

theorem read_eq (h : p.snapshot s = q.snapshot s) : p.now s = q.now s := by
  simp only [snapshot,Prod.mk.injEq] at h
  funext i
  cases i <;> simp [now,read,Y,h.1,h.2.1,h.2.2.1,h.2.2.2]

theorem predict (hp : p.Solves N Λ [[s,t]]) (hq : q.Solves N Λ [[s,t]])
    (hn : ContinuousOn N [[s,t]]) (start : p.snapshot s = q.snapshot s) :
    p.snapshot t = q.snapshot t := by
  obtain ⟨ha,hb,hU,hV⟩ := data (hp t right_mem_uIcc) (unique hp hq hn (read_eq start))
  rw [snapshot,snapshot,ha,hb,hU,hV]

end Orbit

end SymmetryOrder.Directional.Berger
