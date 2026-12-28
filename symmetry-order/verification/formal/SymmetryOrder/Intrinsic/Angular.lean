import Mathlib.Analysis.SpecialFunctions.Integrals.Basic

noncomputable section

open Set Real Filter Topology

namespace SymmetryOrder.Intrinsic.Balls

/-!
# Volume and mass profiles from zero to a hemisphere

The factor that converts angular volume to local ball mass
lies between its small-angle limit and its value at a hemisphere.
-/

def range := Ioc (0:ℝ) (π/2)
def fraction (a : ℝ) := (a-sin a*cos a)/π
def target (a : ℝ) := sin a ^ 3
def optimum := (3*π-4)/(3*π+4)
def scale := 12*π/(3*π+4)

theorem hemisphere : π/2 ∈ range := ⟨by positivity,le_rfl⟩
theorem half : fraction (π/2) = 1/2 := by
  rw [fraction,cos_pi_div_two,mul_zero,sub_zero]
  field_simp
theorem equator : target (π/2) = 1 := by simp [target]

theorem integral (a : ℝ) :
    fraction a = (2/π) * ∫ x in (0:ℝ)..a, sin x ^ 2 := by
  rw [fraction,integral_sin_sq,sin_zero]
  ring

theorem polar (x y : ℝ) :
    (∫ z in x..y, (2/π) * sin z^2) = fraction y - fraction x := by
  rw [intervalIntegral.integral_const_mul,integral_sin_sq,fraction,fraction]
  ring

theorem cubic (x y : ℝ) :
    (∫ z in x..y, 3 * (sin z^2 * cos z)) = target y - target x := by
  rw [intervalIntegral.integral_const_mul,integral_sin_sq_mul_cos,target,target]
  ring

theorem zero : fraction 0 = 0 ∧ target 0 = 0 := by simp [fraction,target]

variable {a : ℝ}

theorem pos (ha : a ∈ range) : 0 < target a :=
  pow_pos (sin_pos_of_pos_of_lt_pi ha.1 (ha.2.trans_lt (by linarith [pi_pos]))) _

theorem sandwich (ha : a ∈ range) :
    cos a * fraction a ≤ (2/(3*π)) * target a ∧
    (2/(3*π)) * target a ≤ fraction a := by
  have h := ha.1.le
  have l : (∫ x in (0:ℝ)..a, sin x^2 * cos a) ≤ ∫ x in (0:ℝ)..a, sin x^2 * cos x := by
    apply intervalIntegral.integral_mono_on h <;> try (apply Continuous.intervalIntegrable; fun_prop)
    intro x hx
    exact mul_le_mul_of_nonneg_left (cos_le_cos_of_nonneg_of_le_pi hx.1
      (ha.2.trans (by linarith [pi_pos])) hx.2) (sq_nonneg _)
  have u : (∫ x in (0:ℝ)..a, sin x^2 * cos x) ≤ ∫ x in (0:ℝ)..a, sin x^2 := by
    apply intervalIntegral.integral_mono_on h <;> try (apply Continuous.intervalIntegrable; fun_prop)
    intro x _
    exact mul_le_of_le_one_right (sq_nonneg _) (cos_le_one _)
  rw [intervalIntegral.integral_mul_const,integral_sin_sq_mul_cos,sin_zero,zero_pow (by decide),
    sub_zero] at l
  rw [integral_sin_sq_mul_cos,sin_zero,zero_pow (by decide),sub_zero] at u
  rw [integral,target,show 2/(3*π) = (2/π)/3 by field_simp]
  have p : 0 < 2/π := by positivity
  constructor
  · linarith only [mul_le_mul_of_nonneg_left l p.le]
  linarith only [mul_le_mul_of_nonneg_left u p.le]

theorem upper (ha : a ∈ range) : fraction a ≤ (1/2)*target a := by
  rcases le_total ((4:ℝ)*π⁻¹) (3*cos a) with l | u
  · have h : (∫ z in (0:ℝ)..a, (2/π)*sin z ^ 2) ≤
        ∫ z in (0:ℝ)..a, (1/2:ℝ)*(3*(sin z ^ 2 * cos z)) := by
      apply intervalIntegral.integral_mono_on ha.1.le <;> try (apply Continuous.intervalIntegrable; fun_prop)
      intro z hz
      have b : (4:ℝ)*π⁻¹ ≤ 3*cos z := l.trans
        (mul_le_mul_of_nonneg_left (cos_le_cos_of_nonneg_of_le_pi hz.1
          (ha.2.trans (by linarith [pi_pos])) hz.2) (by norm_num))
      rw [div_eq_mul_inv (2:ℝ) π]
      linarith only [mul_le_mul_of_nonneg_left b (sq_nonneg (sin z))]
    rwa [polar,intervalIntegral.integral_const_mul,cubic,zero.1,zero.2,sub_zero,sub_zero] at h
  have h : (∫ z in a..(π/2), (1/2:ℝ)*(3*(sin z ^ 2 * cos z))) ≤
      ∫ z in a..(π/2), (2/π)*sin z ^ 2 := by
    apply intervalIntegral.integral_mono_on ha.2 <;> try (apply Continuous.intervalIntegrable; fun_prop)
    intro z hz
    have b : 3*cos z ≤ (4:ℝ)*π⁻¹ := le_trans
      (mul_le_mul_of_nonneg_left (cos_le_cos_of_nonneg_of_le_pi ha.1.le
        (hz.2.trans (by linarith [pi_pos])) hz.1) (by norm_num)) u
    rw [div_eq_mul_inv (2:ℝ) π]
    linarith only [mul_le_mul_of_nonneg_left b (sq_nonneg (sin z))]
  rw [intervalIntegral.integral_const_mul,cubic,polar,equator,half] at h
  linarith

end SymmetryOrder.Intrinsic.Balls
