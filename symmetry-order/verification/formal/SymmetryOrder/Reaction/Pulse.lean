import SymmetryOrder.Reaction.Matter
import SymmetryOrder.Intrinsic.Einstein

noncomputable section

open Real Set

namespace SymmetryOrder.Reaction.Pulse

open Intrinsic.Spherical

/-!
# A rigid closed slice with a varying pressure

Use 8πG = 1. The label carried along each normal is cos χ.
The phase obeys a pressure-controlled proper frequency law.
-/

def amp (t : ℝ) := sin t / 2
def lapse (t x : ℝ) := 1+amp t*cos x
def radius (a x : ℝ) := a*sin x
def clock (t x : ℝ) := t+(1-cos t)*cos x/2
def load (a t x : ℝ) := -3/a^2+2/(a^2*lapse t x)
def acc (a t x : ℝ) := -amp t*sin x/(a*lapse t x)
def bend (a x : ℝ) := cos x/radius a x

theorem range (t x : ℝ) : 1/2 ≤ lapse t x ∧ lapse t x ≤ 3/2 := by
  have h : |sin t*cos x| ≤ 1 :=
    le_trans (abs_mul _ _).le (mul_le_one₀ (abs_sin_le_one _) (abs_nonneg _) (abs_cos_le_one _))
  rw [abs_le] at h
  unfold lapse amp
  constructor <;> linarith

theorem positive (t x : ℝ) : 0 < lapse t x := by linarith [(range t x).1]

theorem ticking (t x : ℝ) :
    HasDerivAt (fun s => clock s x) (lapse t x) t := by
  convert (hasDerivAt_id' t).add
    ((((hasDerivAt_cos t).const_sub 1).mul_const (cos x)).div_const 2) using 1
  unfold lapse amp
  ring

theorem radial_metric (a t x : ℝ) (p : 0 < a) :
    HasDerivAt (lapse t) (a*lapse t x*acc a t x) x ∧
    HasDerivAt (radius a) (a*cos x) x := by
  have n := positive t x
  refine ⟨?_,(hasDerivAt_sin x).const_mul a⟩
  convert ((hasDerivAt_cos x).const_mul (amp t)).const_add 1 using 1
  unfold acc
  field_simp

theorem temporal (a t x : ℝ) (p : 0 < a) :
    DifferentiableAt ℝ (fun s => acc a s x) t := by
  have n := positive t x
  exact ((((hasDerivAt_sin t).div_const 2).neg.mul_const (sin x)).div
    ((((hasDerivAt_sin t).div_const 2).mul_const (cos x)).const_add 1 |>.const_mul a)
    (mul_pos p n).ne').differentiableAt

theorem radial_acc (a t x : ℝ) (p : 0 < a) :
    HasDerivAt (acc a t) (a*(-amp t*cos x/(a^2*lapse t x)-(acc a t x)^2)) x := by
  have n := positive t x
  convert ((hasDerivAt_sin x).const_mul (-amp t)).div
    ((((hasDerivAt_cos x).const_mul (amp t)).const_add 1).const_mul a)
    (mul_pos p n).ne' using 1
  unfold acc
  unfold lapse at n ⊢
  field_simp

theorem radial_bend (a x : ℝ) (p : 0 < a) (q : x ∈ Ioo 0 π) :
    HasDerivAt (bend a) (a*(-1/radius a x^2)) x := by
  have s := sin_pos_of_mem_Ioo q
  convert (hasDerivAt_cos x).div ((hasDerivAt_sin x).const_mul a)
    (mul_pos p s).ne' using 1
  unfold radius
  field_simp
  linear_combination sin_sq_add_cos_sq x

theorem balance {a : ℝ} (p : 0 < a) (t x : ℝ) :
    (3/a^2 + load a t x)*lapse t x = 2/a^2 ∧
    |load a t x| ≤ 3/a^2 ∧
    (3/2)*(1+load a t x/(3/a^2)) = 1/lapse t x := by
  have n := positive t x
  have r := (range t x).1
  unfold load
  rw [abs_le]
  constructor
  · field_simp; ring
  constructor
  · constructor <;> field_simp <;> linarith
  field_simp
  ring

end SymmetryOrder.Reaction.Pulse
