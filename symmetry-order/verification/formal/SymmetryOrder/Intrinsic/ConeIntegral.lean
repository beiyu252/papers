import SymmetryOrder.Intrinsic.Angular

noncomputable section

open Set Real Filter Topology
open scoped Interval

namespace SymmetryOrder.Intrinsic.Balls.Cone

/-!
# Sections of the four-ball and of a cone cut out of it

The common volume of the unit three-ball cancels in the ratio.
The measures in the comparison theorem will not need a supplied
spherical cap formula.
-/

def round (x : ℝ) := √(1-x^2) ^ 3
def linear (a x : ℝ) := (x*(sin a/cos a)) ^ 3

theorem continuous : Continuous round := by unfold round; fun_prop

theorem transform {a : ℝ} (ha : a ∈ Icc (0:ℝ) π) :
    (∫ x in cos a..1, round x) = ∫ u in (0:ℝ)..a, sin u^4 := by
  have e := intervalIntegral.integral_comp_mul_deriv (a := a) (b := 0)
    (f := cos) (f' := fun u => -sin u) (fun x _ => Real.hasDerivAt_cos x)
    (by fun_prop) continuous
  rw [cos_zero] at e
  rw [← e,intervalIntegral.integral_symm,← intervalIntegral.integral_neg]
  apply intervalIntegral.integral_congr
  intro u hu
  rw [uIcc_of_le ha.1] at hu
  have h := Real.sin_nonneg_of_nonneg_of_le_pi hu.1 (hu.2.trans ha.2)
  simp only [Function.comp_apply,round,← Real.sin_sq,Real.sqrt_sq h]
  ring

theorem fourth (a : ℝ) :
    (∫ u in (0:ℝ)..a, sin u^4) = -(sin a ^ 3*cos a)/4 +
      (3/4:ℝ)*(∫ u in (0:ℝ)..a, sin u^2) := by
  have e := integral_sin_pow (a := (0:ℝ)) (b := a) 2
  norm_num at e ⊢
  exact e

theorem segment (a : ℝ) :
    (∫ x in (0:ℝ)..cos a, linear a x) = sin a^3*cos a/4 := by
  by_cases h : cos a = 0
  · simp [h]
  have e := intervalIntegral.integral_const_mul (μ := MeasureTheory.volume) (a := (0:ℝ)) (b := cos a)
    ((sin a/cos a)^3) (fun x => x^3)
  calc
    _ = ∫ x in (0:ℝ)..cos a, (sin a/cos a)^3 * x^3 := by
      apply intervalIntegral.integral_congr
      intro x _
      rw [linear,mul_pow,mul_comm]
    _ = _ := by rw [e,integral_pow]; norm_num; field_simp

theorem disk : (∫ x in (-1:ℝ)..1, round x) = 3*π/8 := by
  have t := transform (show π ∈ Icc (0:ℝ) π from ⟨pi_pos.le,le_rfl⟩)
  rw [cos_pi,fourth,integral_sin_sq] at t
  simp only [sin_zero,sin_pi] at t
  linarith

theorem ratio {a : ℝ} (h : a ∈ Balls.range) :
    (∫ x in (0:ℝ)..cos a, linear a x) + (∫ x in cos a..1, round x) =
      fraction a * (∫ x in (-1:ℝ)..1, round x) := by
  have e : a ∈ Icc (0:ℝ) π := ⟨h.1.le,h.2.trans (by linarith [pi_pos])⟩
  rw [segment,transform e,fourth,integral,disk]
  field_simp
  ring

end SymmetryOrder.Intrinsic.Balls.Cone
