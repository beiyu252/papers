import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Unified.BoundedChain

/-!
Only a weak form of averaging is needed. A uniformly positive real part
is incompatible with a bounded primitive on the whole real line.
-/
noncomputable section
namespace Unified.Phases

open BoundedChain Finset

def Primitive (f : ℝ → ℂ) : Prop :=
  ∃ g, Bounded g ∧ ∀ t, HasDerivAt g (f t) t

namespace Primitive

variable {f g : ℝ → ℂ}

theorem zero : Primitive (fun _ => 0) :=
  ⟨fun _ => 0,⟨0,fun _ => le_of_eq (norm_zero)⟩,fun _ => hasDerivAt_const _ _⟩

theorem add (hf : Primitive f) (hg : Primitive g) :
    Primitive (fun t => f t + g t) := by
  obtain ⟨u,⟨A,hA⟩,du⟩ := hf
  obtain ⟨v,⟨B,hB⟩,dv⟩ := hg
  exact ⟨fun t => u t + v t,⟨A+B,fun t =>
    (norm_add_le _ _).trans (add_le_add (hA t) (hB t))⟩,fun t => (du t).add (dv t)⟩

theorem scale (hf : Primitive f) (c : ℂ) :
    Primitive (fun t => c * f t) := by
  obtain ⟨u,⟨A,hA⟩,du⟩ := hf
  refine ⟨fun t => c * u t,⟨‖c‖ * A,?_⟩,fun t => (du t).const_mul c⟩
  intro t
  rw [norm_mul]
  exact mul_le_mul_of_nonneg_left (hA t) (norm_nonneg _)

theorem sum_over {J : Type} (s : Finset J) (f : J → ℝ → ℂ)
    (h : ∀ j, Primitive (f j)) : Primitive (fun t => ∑ j ∈ s, f j t) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp only [sum_empty]; exact zero
  | @insert j s hj ih => simp only [sum_insert hj]; exact (h j).add ih

theorem eigen {c : ℂ} (hc : c ≠ 0) (hf : Bounded f)
    (hd : ∀ t, HasDerivAt f (f t * c) t) : Primitive f := by
  obtain ⟨A,hA⟩ := hf
  refine ⟨fun t => f t / c,⟨A / ‖c‖,?_⟩,?_⟩
  · intro t
    rw [norm_div]
    exact div_le_div_of_nonneg_right (hA t) (norm_nonneg _)
  intro t
  simpa only [mul_div_cancel_right₀ _ hc] using (hd t).div_const c

theorem obstruction (hf : Primitive f) {c : ℝ} (hc : 0 < c)
    (h : ∀ t, c ≤ (f t).re) : False := by
  obtain ⟨u,⟨A,hA⟩,du⟩ := hf
  have ha : 0 ≤ A := (norm_nonneg _).trans (hA 0)
  let v (t : ℝ) := (u t).re
  have dv (t) : HasDerivAt v (f t).re t :=
    Complex.reCLM.hasFDerivAt.comp_hasDerivAt t (du t)
  have d : Differentiable ℝ v := fun t => (dv t).differentiableAt
  have le (t) : c ≤ deriv v t := by rw [(dv t).deriv]; exact h t
  let t := (A+A+1)/c
  have ht : 0 ≤ t := div_nonneg (by linarith) hc.le
  have e := mul_sub_le_image_sub_of_le_deriv d le ht
  rw [sub_zero,show c * t = A+A+1 from mul_div_cancel₀ _ hc.ne'] at e
  have h₁ : v t ≤ A := (Complex.re_le_norm _).trans (hA _)
  have h₂ : -A ≤ v 0 := neg_le.mp ((neg_le_abs _).trans ((Complex.abs_re_le_norm _).trans (hA 0)))
  linarith

end Primitive
end Unified.Phases
