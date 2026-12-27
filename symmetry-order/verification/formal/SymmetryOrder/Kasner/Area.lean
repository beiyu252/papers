import SymmetryOrder.Kasner.Average

noncomputable section

open Real Set

namespace SymmetryOrder.Kasner.Leaf

/-!
# Shape factors for the absolute variation of a graph family

The pointwise weight is W(y,x) where y is the squared physical slope
amplitude. F and J are coordinate averages, not fitted parameters.
-/

def A (y : ℝ) := √(F y)*F y-1
def B (y : ℝ) := √(F y)*(y*J y)

variable {y z : ℝ}

theorem azero : A 0 = 0 := by simp [A,zero]
theorem bzero : B 0 = 0 := by simp [B]

theorem am (hy : 0 ≤ y) (h : y ≤ z) : A y ≤ A z := by
  have hf := mono h
  exact sub_le_sub (mul_le_mul (sqrt_le_sqrt hf) hf (fpos hy).le (sqrt_nonneg _)) le_rfl

theorem bm (hy : 0 ≤ y) (h : y ≤ z) : B y ≤ B z :=
  mul_le_mul (sqrt_le_sqrt (mono h)) (ym hy h)
    (mul_nonneg hy (jpos hy).le) (sqrt_nonneg _)

theorem ann (hy : 0 ≤ y) : 0 ≤ A y := by
  rw [← azero]
  exact am le_rfl hy

theorem bp (hy : 0 < y) : 0 < B y :=
  mul_pos (sqrt_pos_of_pos (fpos hy.le)) (mul_pos hy (jpos hy.le))

theorem lam (hy : 0 ≤ y) (hz : 0 ≤ z) (l : ℝ) (x : ℝ) :
    2*l*W y x ≤ (l^2+1)*W z x+(y-z)*D z x := by
  apply le_of_mul_le_mul_right _ (wpos hz x)
  rw [add_mul,mul_assoc (y-z),D,div_mul_cancel₀ _ (wpos hz x).ne']
  nlinarith only [sq_nonneg (W y x - l*W z x),square hy x,square hz x]

theorem estimate (hy : 0 ≤ y) (hz : 0 ≤ z) (l : ℝ) :
    2*l*F y ≤ (l^2+1)*F z + (y-z)*J z := by
  have h := compare (continuous_const.mul (wc y))
    ((continuous_const.mul (wc z)).add (continuous_const.mul (dc hz))) (lam hy hz l)
  rw [mult,combine (wc z) (dc hz)] at h
  exact h

theorem support (hy : 0 ≤ y) (hz : 0 ≤ z) :
    F y^2 ≤ F z^2 + (y-z)*F z*J z := by
  have h := estimate hy hz (F y/F z)
  have h₀ := fpos hz
  field_simp at h
  linarith only [h]

theorem power (hy : 0 ≤ y) (hz : 0 ≤ z) :
    4*√(F z)*(A y-A z) ≤ 3*(F y^2-F z^2) := by
  have e (x : ℝ) (h : 0 ≤ x) : √(F x)^2 = F x := Real.sq_sqrt (fpos h).le
  unfold A
  generalize ha : √(F y) = a
  generalize hb : √(F z) = b
  rw [← show a^2 = F y by rw [← ha,e y hy],← show b^2 = F z by rw [← hb,e z hz]]
  have g : 0 ≤ (a-b)^2*(3*a^2+2*a*b+b^2) := by
    apply mul_nonneg (sq_nonneg _)
    nlinarith only [sq_nonneg (a+b),sq_nonneg a]
  linarith only [g]

def slope (z : ℝ) := 3*√(F z)*J z/4

theorem tangent (hy : 0 ≤ y) (hz : 0 ≤ z) :
    A y-A z ≤ (y-z)*slope z := by
  apply le_of_mul_le_mul_left _ (show 0 < 4*√(F z) from
    mul_pos (by norm_num) (sqrt_pos_of_pos (fpos hz)))
  apply (power hy hz).trans
  rw [slope]
  have e := support hy hz
  convert mul_le_mul_of_nonneg_left (sub_le_iff_le_add'.mpr e) (by norm_num : (0:ℝ) ≤ 3) using 1
  nlinarith only [congrArg (fun a => (y-z)*a*J z) (Real.sq_sqrt (fpos hz).le)]


theorem slope_drop (hy : 0 ≤ y) (h : y ≤ z) : slope z ≤ slope y := by
  rcases h.eq_or_lt with e|e
  · rw [e]
  apply le_of_mul_le_mul_left _ (sub_pos.mpr e)
  linarith only [tangent hy (hy.trans h),tangent (hy.trans h) hy]

theorem aratio (hy : 0 < y) (h : y ≤ z) : A z * y ≤ A y * z := by
  have h₀ := tangent (y := 0) le_rfl hy.le
  rw [azero] at h₀
  have ha : y*slope y ≤ A y := by linarith only [h₀]
  linarith only [mul_le_mul_of_nonneg_right (tangent (hy.le.trans h) hy.le) hy.le,
    mul_le_mul_of_nonneg_left ha (sub_nonneg.mpr h)]

theorem bratio (hy : 0 < y) (h : y ≤ z) : B z * y ≤ B y * z := by
  have e := mul_le_mul_of_nonneg_left (slope_drop hy.le h)
    (mul_nonneg hy.le (hy.le.trans h))
  unfold B
  unfold slope at e
  linarith only [e]

end SymmetryOrder.Kasner.Leaf
