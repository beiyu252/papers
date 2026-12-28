import SymmetryOrder.Reaction.Rank
import SymmetryOrder.Reaction.Twin
import SymmetryOrder.Reaction.Pauli

noncomputable section

open Real Set

namespace SymmetryOrder.Reaction.Cell.Ensemble

open Pauli

/-!
# Different preparations with the same one-copy state

All have the same initial data for the torus and unit prior volume.
The branchwise pressure drives the second derivative of a period.
-/

def init (d z : ℝ) : Phase := ((1,1,1),(0,1,3),(d,-d,z))
def tag (d z : ℝ) (i : Bool) := if i then init d z else init (-d) (-z)
def mixed (f : Bool → Phase) :=
  (1/2:ℝ) • (stateMatrix (f true).2.2 + stateMatrix (f false).2.2)

theorem half (r : Tri) : (1/2:ℝ) • (stateMatrix r + stateMatrix (-r)) = stateMatrix 0 := by
  apply Matrix.ext
  intro i j
  apply Complex.ext <;> fin_cases i <;> fin_cases j <;>
    simp [stateMatrix,op,Complex.real_smul] <;> ring

theorem indistinguishable (d z : ℝ) : mixed (tag d z) = stateMatrix 0 := by
  have h : (tag d z false).2.2 = -(tag d z true).2.2 := by simp [tag,init]
  rw [mixed,h,half]

theorem initial (d z : ℝ) :
    density Twin.D (init d z).1 (init d z).2.2 = 3 ∧
    pressure Twin.D (init d z).1 (init d z).2.2 = (1+d,1-d,1) ∧
    (field Twin.D (init d z)).2.1 = (1+d,-3-d,-11) ∧
    norm2 (init d z).2.2 = 2*d^2+z^2 := by
  simp [init,density,expansion,pressure,field,accel,Twin.D,Meter.mean,inner3,
    invVol,theta,sq_components]
  repeat' first | constructor | ring1

variable {d z : ℝ} (h : 2*d^2+z^2 = 1)
include h

theorem pure : valid Twin.D (init d z) := by
  obtain ⟨a,_,_,e⟩ := initial d z
  rw [valid,ball,e,h,a]
  norm_num [positive,pair,init]

theorem solutions :
    ∃ J : Set ℝ, ∃ F : Family Twin.D J Bool, 0 ∈ J ∧
      (∀ i, F.path i 0 = tag d z i) ∧ ∀ t ∈ J, F.visibility t := by
  have g : Function.Injective (tag d z) := by
    have n : init d z ≠ init (-d) (-z) := by
      intro e
      simp only [init,Prod.mk.injEq] at e
      have p : d = 0 := by linarith [e.2.2.1]
      have q : z = 0 := by linarith [e.2.2.2.2]
      rw [p,q] at h
      norm_num at h
    intro i j u
    cases i <;> cases j <;> first | rfl | exact False.elim (n u) | exact False.elim (n u.symm)
  have w : ∀ i, valid Twin.D (tag d z i) := by
    intro i
    cases i
    · exact pure (by simpa only [neg_sq] using h)
    exact pure h
  obtain ⟨J,F,a,e⟩ := realize (tag d z) w g
  exact ⟨J,F,a,e,fun _ ht i => Twin.visible (F.periods i _ ht)⟩

end SymmetryOrder.Reaction.Cell.Ensemble
