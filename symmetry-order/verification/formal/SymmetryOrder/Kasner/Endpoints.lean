import SymmetryOrder.Kasner.Average
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic

noncomputable section

open Real Set MeasureTheory
open scoped Interval

namespace SymmetryOrder.Kasner.Leaf

/-!
# Exact angular constants at the two ends of the motion
-/

open intervalIntegral

theorem jzero : J 0 = 1/2 := by
  have e : D 0 = fun x => cos x ^ 2 := by funext x; simp [D,W]
  rw [J,avg,e,integral_cos_sq]
  simp only [cos_two_pi,sin_two_pi,sin_zero,mul_zero,sub_zero,zero_add]
  field_simp

theorem mean_abs : avg (fun x => |cos x|) = 2/π := by
  have hi (a b : ℝ) : IntervalIntegrable (fun x => |cos x|) volume a b :=
    continuous_cos.abs.intervalIntegrable _ _
  have h₁ : (∫ x in (0:ℝ)..π/2, |cos x|) = 1 := by
    have e : (∫ x in (0:ℝ)..π/2, |cos x|) = ∫ x in (0:ℝ)..π/2, cos x := by
      apply integral_congr
      rw [uIcc_of_le (by positivity)]
      intro x hx
      exact abs_of_nonneg (cos_nonneg_of_neg_pi_div_two_le_of_le
        (by linarith only [hx.1,pi_pos]) hx.2)
    rw [e,integral_cos,sin_pi_div_two,sin_zero,sub_zero]
  have h₂ : (∫ x in π/2..π+π/2, |cos x|) = 2 := by
    have e : (∫ x in π/2..π+π/2, |cos x|) = ∫ x in π/2..π+π/2, -cos x := by
      apply integral_congr
      rw [uIcc_of_le (by linarith only [pi_pos])]
      intro x hx
      exact abs_of_nonpos (cos_nonpos_of_pi_div_two_le_of_le hx.1 hx.2)
    rw [e,intervalIntegral.integral_neg,integral_cos,Real.sin_add,sin_pi,cos_pi,sin_pi_div_two]
    ring
  have h₃ : (∫ x in π+π/2..2*π, |cos x|) = 1 := by
    have e : (∫ x in π+π/2..2*π, |cos x|) = ∫ x in π+π/2..2*π, cos x := by
      apply integral_congr
      rw [uIcc_of_le (by linarith only [pi_pos])]
      intro x hx
      apply abs_of_nonneg
      rw [← Real.cos_two_pi_sub x]
      exact cos_nonneg_of_neg_pi_div_two_le_of_le (by linarith only [hx.2,pi_pos])
        (by linarith only [hx.1])
    rw [e,integral_cos,Real.sin_add,sin_two_pi,sin_pi,cos_pi,sin_pi_div_two]
    ring
  rw [avg,← integral_add_adjacent_intervals (hi 0 (π/2)) (hi (π/2) (2*π)),
    ← integral_add_adjacent_intervals (hi (π/2) (π+π/2)) (hi (π+π/2) (2*π)),h₁,h₂,h₃]
  field_simp
  ring

end SymmetryOrder.Kasner.Leaf
