import SymmetryOrder.Rate.AxisSwitch

noncomputable section

open Real Set MeasureTheory Filter Topology
open scoped ENNReal

namespace SymmetryOrder.Rate.Shape.Sharp

/-!
# Optimal sensitivity in squared speeds and an explicit bound for normalized gains
-/

namespace Stability

/-- An inward displacement at the extreme allowed ratio. -/
theorem displacement {a t : ℝ} (h : 0 < a) (e : 0 < t) (k : t ≤ a/5) :
    let v := 2*a
    let p := 3*a
    let u := 2*a+3*t
    let q := 3*a-2*t
    error v p u q = 12*a*t+9*t^2 ∧
    inferred u q-inferred v p = 41/18*(12*a*t+9*t^2)-169/6*t^2 := by
  dsimp only
  have h₁ : 2*a ≤ 3*a := by linarith
  have h₂ : 2*a+3*t ≤ 3*a-2*t := by linarith
  constructor
  · rw [error,abs_of_nonpos (by nlinarith : (2*a)^2-(2*a+3*t)^2 ≤ 0),
      abs_of_nonneg (by nlinarith : 0 ≤ (3*a)^2-(3*a-2*t)^2)]
    rw [max_eq_left (by nlinarith [sq_nonneg t])]
    ring
  · rw [inferred,inferred,if_pos h₁,if_pos h₂]
    ring

theorem optimal (C : ℝ) :
    (∀ v p u q, band v p → band u q →
      |inferred v p - inferred u q| ≤ C*error v p u q) ↔ 41/18 ≤ C := by
  constructor
  · intro h
    by_contra! c
    let a : ℝ := 1/300
    have ha : 0 < a := by unfold a; norm_num
    let t := min (a/5) ((41/18-C)*a/3)
    have ht : 0 < t := lt_min (by positivity)
      (div_pos (mul_pos (sub_pos.mpr c) ha) (by norm_num))
    have et : t ≤ a/5 := min_le_left _ _
    have el : t ≤ (41/18-C)*a/3 := min_le_right _ _
    have f : band (2*a) (3*a) := by unfold band a; norm_num
    have g : band (2*a+3*t) (3*a-2*t) := by
      have m : a = 1/300 := rfl
      refine ⟨by linarith,by linarith,by linarith,by linarith⟩
    have k := h _ _ _ _ f g
    obtain ⟨p,q⟩ := displacement ha ht et
    have b := (neg_le_abs _).trans k
    rw [neg_sub,p,q] at b
    linarith only [b,mul_le_mul_of_nonneg_right el ht.le,
      mul_pos (sub_pos.mpr c) (sq_pos_of_pos ht),sq_pos_of_pos ht]
  · intro h v p u q a b
    exact (stable a b).trans (mul_le_mul_of_nonneg_right h
      ((abs_nonneg _).trans (le_max_left _ _)))

def ratio (x : ℝ) := 1/(1+x^2)

theorem invert {a b : ℝ} (ha : a^2 ≤ 9/40000) (hb : b^2 ≤ 9/40000) :
    |a^2-b^2| ≤ 1001/1000 * |ratio a-ratio b| := by
  have r : a^2-b^2 = (1+a^2)*(1+b^2)*(ratio b-ratio a) := by
    unfold ratio
    field_simp
    ring
  have l := mul_le_mul (add_le_add_right ha (1:ℝ)) (add_le_add_right hb (1:ℝ))
    (by positivity) (by norm_num)
  have u : (1+a^2)*(1+b^2) ≤ 1001/1000 := by nlinarith
  rw [r,abs_mul,abs_of_nonneg (by positivity : 0 ≤ (1+a^2)*(1+b^2)),
    abs_sub_comm (ratio b)]
  exact mul_le_mul_of_nonneg_right u (abs_nonneg _)

theorem normalized {v p u q : ℝ} (h : band v p) (k : band u q) :
    |inferred v p-inferred u q| ≤
      (41/18)*(1001/1000)*max |ratio v-ratio u| |ratio p-ratio q| := by
  have s := box h
  have t := box k
  rw [mul_assoc]
  apply (stable h k).trans
  apply mul_le_mul_of_nonneg_left _ (by norm_num)
  exact max_le ((invert (by linarith [s.2.1] : v^2 ≤ 9/40000)
    (by linarith [t.2.1] : u^2 ≤ 9/40000)).trans
    (mul_le_mul_of_nonneg_left (le_max_left _ _) (by norm_num)))
    ((invert s.2.2 t.2.2).trans (mul_le_mul_of_nonneg_left (le_max_right _ _) (by norm_num)))

end Stability

end SymmetryOrder.Rate.Shape.Sharp
