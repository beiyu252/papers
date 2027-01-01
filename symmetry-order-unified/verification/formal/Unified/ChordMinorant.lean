import Unified.ToleranceCover
import Unified.FiniteSchedule

/-! A finite trigonometric polynomial whose absolute value lies
below the prescribed tolerance at every observation. -/
noncomputable section
namespace Unified.Tolerance

open Set Filter Topology Matrix SymmetryOrderLaw Contact
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]
  {L : Mat I →ₗ[ℝ] Mat I} {A : ℝ → Mat I}
  {a c : ℝ} {f g ε : ℝ → ℝ} {J S : Set ℝ}


open Sampling Polynomial

def halfChord (T : Finset ℝ) : ℂ[X] :=
  ∏ a ∈ T, C (2:ℂ)⁻¹ * (X - C (unit a))

theorem chord_eval (T : Finset ℝ) (t : ℝ) :
    (halfChord T).eval (unit t) = ∏ a ∈ T, (2:ℂ)⁻¹ * (unit t - unit a) := by
  simp only [halfChord,eval_prod,eval_mul,eval_sub,eval_X,eval_C]

theorem chord_zeros (T : Finset ℝ) (t : ℝ) :
    (halfChord T).eval (unit t) = 0 ↔ unit t ∈ T.image unit := by
  rw [chord_eval,Finset.prod_eq_zero_iff,Finset.mem_image]
  simp only [mul_eq_zero,inv_eq_zero,OfNat.ofNat_ne_zero,false_or,sub_eq_zero]
  exact ⟨fun ⟨x,h,e⟩ => ⟨x,h,e.symm⟩,fun ⟨x,h,e⟩ => ⟨x,h,e.symm⟩⟩

theorem chord_norm (a t : ℝ) : ‖(2:ℂ)⁻¹ * (unit t - unit a)‖ ≤ 1 := by
  rw [norm_mul,norm_inv,Complex.norm_ofNat]
  have h := norm_sub_le (unit t) (unit a)
  rw [unit_norm,unit_norm] at h
  linarith

theorem chord_time (a t : ℝ) : ‖(2:ℂ)⁻¹ * (unit t - unit a)‖ ≤ |t-a| := by
  have h : ‖unit t - unit a‖ ≤ 1 * ‖t-a‖ :=
    (convex_univ : Convex ℝ (univ : Set ℝ)).norm_image_sub_le_of_norm_deriv_le
      (fun x _ => (unit_deriv x).differentiableAt)
      (fun x _ => by rw [(unit_deriv x).deriv,norm_mul,unit_norm,Complex.norm_I,one_mul])
      (mem_univ _) (mem_univ _)
  rw [norm_mul,norm_inv,Complex.norm_ofNat]
  rw [one_mul,Real.norm_eq_abs] at h
  linarith [abs_nonneg (t-a)]

theorem chord_factor {T : Finset ℝ} (mem : a ∈ T) (t : ℝ) :
    ‖(halfChord T).eval (unit t)‖ ≤ ‖(2:ℂ)⁻¹ * (unit t - unit a)‖ := by
  rw [chord_eval,norm_prod,← Finset.mul_prod_erase _ _ mem]
  exact mul_le_of_le_one_right (norm_nonneg _) (Finset.prod_le_one
    (fun _ _ => norm_nonneg _) (fun b _ => chord_norm b t))

end Unified.Tolerance
