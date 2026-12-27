import SymmetryOrder.Kasner.Area

noncomputable section

open Real Set

namespace SymmetryOrder.Kasner.Leaf

/-!
# Uniform bounds independent of the angular variable
-/

variable {y z : ℝ}

theorem wlower (hy : 0 ≤ y) (x : ℝ) : 1 ≤ W y x := by
  simpa [W] using wm hy x

theorem wupper (hy : 0 ≤ y) (x : ℝ) : W y x ≤ 1+y := by
  have h : cos x^2 ≤ 1 := by nlinarith only [neg_one_le_cos x,cos_le_one x]
  nlinarith only [square hy x,hy,mul_le_mul_of_nonneg_left h hy,sq_nonneg y]

theorem near (hy : 0 ≤ y) :
    F y ≤ 1+y ∧ J 0/(1+y) ≤ J y ∧ J y ≤ J 0 := by
  have e (x : ℝ) : D 0 x = cos x^2 := by simp [D,W]
  constructor
  · have h := compare (wc y) (continuous_const.mul (wc 0))
      (show ∀ x, W y x ≤ (1+y)*W 0 x by intro x; simpa [W] using wupper hy x)
    rw [mult,show avg (W 0) = 1 from zero,mul_one] at h
    exact h
  constructor
  · rw [div_le_iff₀ (by positivity : 0 < 1+y),mul_comm,J,J,← mult]
    apply compare (dc le_rfl) (continuous_const.mul (dc hy))
    intro x
    rw [e,D,← mul_div_assoc,le_div_iff₀ (wpos hy x)]
    exact (mul_le_mul_of_nonneg_left (wupper hy x) (sq_nonneg _)).trans_eq (mul_comm _ _)
  · apply compare (dc hy) (dc le_rfl)
    intro x
    rw [e,D]
    exact div_le_self (sq_nonneg _) (wlower hy x)

theorem far (hz : 0 ≤ z) :
    z*avg (fun x => |cos x|) ≤ F (z^2) ∧
    F (z^2) ≤ 1+z*avg (fun x => |cos x|) := by
  have hy := sq_nonneg z
  constructor
  · rw [← mult]
    apply compare (continuous_const.mul continuous_cos.abs) (wc _)
    intro x
    have e : (z*|cos x|)^2 = z^2*cos x^2 := by rw [mul_pow,sq_abs]
    nlinarith only [e,square hy x,wpos hy x]
  · nth_rw 1 [← one]
    rw [← one_mul (avg (fun _ => 1)),← combine continuous_const continuous_cos.abs 1 z]
    apply compare (wc _) (continuous_const.add (continuous_const.mul continuous_cos.abs))
    intro x
    have e : (z*|cos x|)^2 = z^2*cos x^2 := by rw [mul_pow,sq_abs]
    nlinarith only [e,square hy x,mul_nonneg hz (abs_nonneg (cos x))]

theorem tail (hy : 0 ≤ y) : F y-1 ≤ y*J y ∧ y*J y ≤ F y := by
  have e := fun x => proj hy x
  constructor
  · rw [sub_le_iff_le_add',← one,J,← one_mul (avg (fun _ => 1)),
      ← combine continuous_const (dc hy) 1 y]
    apply compare (wc _) (continuous_const.add (continuous_const.mul (dc hy)))
    intro x
    rw [e]
    linarith only [one_div_le_one_div_of_le zero_lt_one (wlower hy x),
      show (1:ℝ)/1=1 by norm_num]
  · rw [J,← mult]
    apply compare (continuous_const.mul (dc hy)) (wc _)
    intro x
    rw [e]
    exact sub_le_self _ (one_div_nonneg.mpr (wpos hy x).le)

end SymmetryOrder.Kasner.Leaf
