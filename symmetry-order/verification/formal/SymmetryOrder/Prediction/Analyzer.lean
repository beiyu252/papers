import SymmetryOrder.Prediction.States
import Mathlib.Algebra.Star.Prod

noncomputable section

namespace SymmetryOrder.Prediction.Analyzer

/-!
# A four-outcome analyzer with a physical exchange symmetry

Choose one of two arms uniformly. In arm i the conditional mean of
the binary result is ±uᵢ, where the sign encodes the preparation.
The tested symmetry exchanges the two outcomes of the second arm.
-/

abbrev Quad := (ℝ × ℝ) × (ℝ × ℝ)
abbrev Score := ↥(selfAdjoint Quad)

def read (a b c d : ℝ) : Score := ⟨((a,b),(c,d)),by
  change star ((a,b),(c,d)) = ((a,b),(c,d))
  simp⟩

def fixed : AddSubgroup Score where
  carrier := {x | x.val.2.1 = x.val.2.2}
  zero_mem' := rfl
  add_mem' := by
    intro x y hx hy
    change x.val.2.1 + y.val.2.1 = x.val.2.2 + y.val.2.2
    exact congrArg₂ (·+·) hx hy
  neg_mem' := fun hx => congrArg (fun r : ℝ => -r) hx

def expectation (u v : ℝ) : Quad →+ ℝ where
  toFun x := ((1+u)*x.1.1 + (1-u)*x.1.2 + (1+v)*x.2.1 + (1-v)*x.2.2)/4
  map_zero' := by simp
  map_add' x y := by simp only [Prod.fst_add,Prod.snd_add]; ring

variable {u v : ℝ} (hu : |u| ≤ 1) (hv : |v| ≤ 1)

def prep {u v : ℝ} (hu : |u| ≤ 1) (hv : |v| ≤ 1) : State Quad where
  ev := expectation u v
  unit := by simp [expectation]; ring
  positive x := by
    have hu₁ : 0 ≤ 1+u := by linarith [(abs_le.mp hu).1]
    have hu₂ : 0 ≤ 1-u := by linarith [(abs_le.mp hu).2]
    have hv₁ : 0 ≤ 1+v := by linarith [(abs_le.mp hv).1]
    have hv₂ : 0 ≤ 1-v := by linarith [(abs_le.mp hv).2]
    simp only [expectation,AddMonoidHom.coe_mk,ZeroHom.coe_mk,Prod.fst_mul,Prod.snd_mul]
    simp [← sq]
    positivity

def setup {u v : ℝ} (hu : |u| ≤ 1) (hv : |v| ≤ 1) := State.trial (prep hu hv)
  (prep (show |-u| ≤ 1 by rwa [abs_neg]) (show |-v| ≤ 1 by rwa [abs_neg]))

theorem score (a b c d : ℝ) :
    (setup hu hv).gain (read a b c d) = (u^2+v^2)/2 -
      ((a-u)^2+(b+u)^2+(c-v)^2+(d+v)^2)/4 := by
  simp [Trial.gain,setup,State.trial,State.label,prep,expectation,read]
  ring

theorem unrestricted :
    (setup hu hv).total = (u^2+v^2)/2 := by
  have e : (setup hu hv).gain (read u (-u) v (-v)) = (u^2+v^2)/2 := by
    rw [score]
    ring
  refine le_antisymm ?_ (e ▸ (setup hu hv).universal (read u (-u) v (-v)))
  apply Trial.sym_le
  rintro ⟨⟨⟨a,b⟩,⟨c,d⟩⟩,_⟩ _
  change (setup hu hv).gain (read a b c d) ≤ _
  rw [score]
  exact sub_le_self _ (by positivity)

theorem readings :
    (setup hu hv).sym fixed = u^2/2 ∧ (setup hu hv).ord fixed = v^2/2 ∧
    (setup hu hv).sym fixed + (setup hu hv).ord fixed = (u^2+v^2)/2 := by
  have e : (setup hu hv).gain (read u (-u) 0 0) = u^2/2 := by rw [score]; ring
  have hh : (setup hu hv).sym fixed = u^2/2 := by
    apply le_antisymm
    · apply Trial.sym_le
      rintro ⟨⟨⟨a,b⟩,⟨c,d⟩⟩,_⟩ h
      change c = d at h
      change (setup hu hv).gain (read a b c d) ≤ _
      rw [score,h]
      nlinarith [sq_nonneg (a-u),sq_nonneg (b+u),sq_nonneg d]
    · rw [← e]
      exact Trial.test _ _ (show read u (-u) 0 0 ∈ fixed from rfl)
  have ht := ((setup hu hv).decompose fixed).trans (unrestricted hu hv)
  exact ⟨hh,by linarith,ht⟩

def exchange : Quad ≃⋆+* Quad where
  toFun x := (x.2,x.1)
  invFun x := (x.2,x.1)
  left_inv _ := rfl
  right_inv _ := rfl
  map_add' _ _ := rfl
  map_mul' _ _ := rfl
  map_star' _ := rfl

theorem exchange_state (x : Quad) :
    ((prep hu hv).along exchange).ev x = (prep hv hu).ev x := by
  change expectation u v (x.2,x.1) = expectation v u x
  simp [expectation]
  ring

theorem exchange_channels :
    (setup hu hv).sym fixed = (setup hv hu).ord fixed ∧
    (setup hu hv).ord fixed = (setup hv hu).sym fixed := by
  rw [(readings hu hv).1,(readings hu hv).2.1,(readings hv hu).1,(readings hv hu).2.1]
  exact ⟨rfl,rfl⟩

end SymmetryOrder.Prediction.Analyzer
