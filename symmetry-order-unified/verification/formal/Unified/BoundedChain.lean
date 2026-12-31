import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic.Linarith

/-!
An elementary obstruction to a length-two Jordan chain on a bounded
complete orbit. Reflection in an arbitrary time s avoids choosing any
eigenbasis of the ambient real operator.
-/
noncomputable section
namespace Unified.BoundedChain

def Bounded (f : ℝ → ℂ) : Prop := ∃ B : ℝ, ∀ t, ‖f t‖ ≤ B

theorem zero_slope {f : ℝ → ℂ} {v : ℂ} (hf : Bounded f)
    (hd : ∀ t, HasDerivAt f v t) : v = 0 := by
  obtain ⟨B,hB⟩ := hf
  have d (t : ℝ) : HasDerivAt (fun r => f r - r • v) 0 t := by
    simpa only [one_smul,sub_self] using (hd t).sub ((hasDerivAt_id' t).smul_const v)
  have le (t : ℝ) : t * ‖v‖ ≤ B + B := by
    have e := is_const_of_deriv_eq_zero (f := fun r => f r - r • v)
      (fun r => (d r).differentiableAt) (fun r => (d r).deriv) t 0
    rw [zero_smul,sub_zero] at e
    have he : t • v = f t - f 0 := by rw [← e,sub_sub_cancel]
    calc
      t * ‖v‖ ≤ ‖t‖ * ‖v‖ := mul_le_mul_of_nonneg_right (le_abs_self t) (norm_nonneg _)
      _ = ‖f t - f 0‖ := by rw [← norm_smul,he]
      _ ≤ B + B := (norm_sub_le _ _).trans (add_le_add (hB t) (hB 0))
  by_contra h
  have z := le ((B+B+1) / ‖v‖)
  rw [div_mul_cancel₀ _ (norm_ne_zero_iff.mpr h)] at z
  linarith

theorem reflection {f g : ℝ → ℂ} {w : ℂ}
    (hf : Bounded f) (hg : Bounded g)
    (df : ∀ t, HasDerivAt f (w * f t + g t) t)
    (dg : ∀ t, HasDerivAt g (w * g t) t) : g = 0 := by
  funext s
  let r (t : ℝ) := 2*s - t
  have dr (t) : HasDerivAt r (-1) t := (hasDerivAt_id' t).const_sub _
  have du (t) : HasDerivAt (g ∘ r) (-(w * g (r t))) t := by
    simpa only [neg_one_smul] using (dg (r t)).scomp t (dr t)
  have dp (t) : HasDerivAt (g * (g ∘ r)) 0 t := by
    convert (dg t).mul (du t) using 1
    simp only [Function.comp_apply]
    ring
  have constant (t) : g t * g (r t) = g s * g s := by
    have e := is_const_of_deriv_eq_zero (f := g * (g ∘ r))
      (fun z => (dp z).differentiableAt) (fun z => (dp z).deriv) t s
    simpa only [Pi.mul_apply,Function.comp_apply,show r s = s by unfold r; ring] using e
  have dq (t) : HasDerivAt (f * (g ∘ r)) (g s * g s) t := by
    convert (df t).mul (du t) using 1
    simp only [Function.comp_apply]
    rw [← constant t]
    ring
  have bq : Bounded (f * (g ∘ r)) := by
    obtain ⟨A,ha⟩ := hf
    obtain ⟨B,hb⟩ := hg
    refine ⟨A*B, fun t => ?_⟩
    simp only [Pi.mul_apply, Function.comp_apply, norm_mul]
    exact mul_le_mul (ha t) (hb _) (norm_nonneg _) ((norm_nonneg _).trans (ha t))
  exact mul_self_eq_zero.mp (zero_slope bq dq)

end Unified.BoundedChain
