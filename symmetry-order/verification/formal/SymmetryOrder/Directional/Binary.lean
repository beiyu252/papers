import SymmetryOrder.Directional.Subspace
import SymmetryOrder.Directional.Cascade
import SymmetryOrder.Directional.ClosedRange

noncomputable section

open Set
open scoped Interval

namespace SymmetryOrder.Directional.Response.Binary

/-!
# Necessity in a commutative complex two-point algebra

A single scalar wave modulates one projection. The two evaluation
characters agree on the entire initial algebra and disagree later.
-/

abbrev Space := Bool → ℂ

def mark : Space := fun b => if b then 1 else 0

def ev (i : Bool) : Space →⋆ₐ[ℝ] ℂ where
  toAlgHom := Pi.evalAlgHom ℝ (fun _ : Bool => ℂ) i
  map_star' _ := rfl

def diagonal : StarSubalgebra ℝ Space := StarAlgHom.equalizer (ev false) (ev true)

theorem closed_diag : IsClosed (diagonal : Set Space) :=
  isClosed_eq (continuous_apply false) (continuous_apply true)

theorem gap : mark ∉ diagonal := by
  intro h
  exact zero_ne_one (α := ℂ) h

def light (w : ℕ → ℝ) (n : ℕ) (_ : Unit) (u : ℝ) := wave w n () u • mark

variable {w : ℕ → ℝ} (r : Rates w)

include r

theorem fits (J : Set ℝ) : Equation J w (light w) 0 where
  small u hu n i := by
    have hp : ‖mark‖ ≤ 1 := by
      rw [pi_norm_le_iff_of_nonneg zero_le_one]
      intro b
      cases b <;> simp [mark]
    rw [light,norm_smul,Real.norm_eq_abs]
    exact mul_le_one₀ ((admissible r J).unit u hu n ()) (norm_nonneg _) hp
  rule u _ n _ := by
    refine ⟨drive w n u • light w (n+1) () u,?_,one_term () ?_⟩
    · simpa only [light,Pi.zero_apply,add_zero,smul_smul] using (law r n u).smul_const mark
    · simpa only [abs_of_nonneg (drive_bound r n u).1] using (drive_bound r n u).2

theorem escaped (h : Summable (step w)) :
    Equation [[0,time w 0]] w (light w) 0 ∧
    (∀ n i, light w n i 0 ∈ diagonal) ∧ light w 0 () (time w 0) ∉ diagonal := by
  refine ⟨fits r _,?_,?_⟩
  · intro n i
    rw [light,off r h n (),zero_smul]
    exact diagonal.zero_mem
  · rw [light,ready r 0 le_rfl,one_smul]
    exact gap

end SymmetryOrder.Directional.Response.Binary
