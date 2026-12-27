import SymmetryOrder.Kasner.Signals

noncomputable section

open Real Set MeasureTheory

namespace SymmetryOrder.Kasner.Noise

/-!
# A uniform error envelope for every positive scale and nonnegative bend

The comparison reading is the limiting flat spectrum, used only as
a possible noisy record. It need not belong to the ordered sector.
-/

open Powers (baseTerm response)
variable (u : Sector)

theorem loss : -(powers u).det *
    den u^3 = ((u:ℝ)*((u:ℝ)+1))^2 := by
  have := den_pos u
  simp only [powers,family,Powers.det]
  field_simp

theorem determinant_bound : 0 < -(powers u).det ∧
    -(powers u).det * (u:ℝ)^2 < 1 := by
  have hu : 0 < (u:ℝ) := one_pos.trans u.property
  have h := den_pos u
  constructor
  · have e := (powers u).neg
    exact neg_pos.mpr (mul_neg_of_neg_of_pos (mul_neg_of_pos_of_neg (powers u).pos e)
      (powers u).positive)
  apply lt_of_mul_lt_mul_right _ (pow_pos h 3).le
  rw [mul_right_comm,loss,one_mul]
  apply lt_of_lt_of_le (mul_lt_mul_of_pos_right
    (pow_lt_pow_left₀ (show (u:ℝ)*((u:ℝ)+1) < den u by unfold den; linarith)
      (by positivity) (by decide : 2 ≠ 0)) (pow_pos hu 2))
  rw [pow_succ (den u) 2]
  exact mul_le_mul_of_nonneg_left (by unfold den; linarith) (sq_nonneg _)

theorem bound {l x : ℝ} (hl : 0 ≤ l) (hx : 0 ≤ x) :
    0 ≤ response l x ∧ response l x ≤ 8/3*(1+baseTerm l x) := by
  unfold response baseTerm
  constructor
  · positivity
  linarith only [show 0 ≤ 8/3+(4:ℝ)/15*x^2*(2+l*x) by positivity]

def baseline (i l x : ℝ) := (i/(1+baseTerm l x),i-i/(1+baseTerm l x))

theorem uniform {l x i : ℝ} (hl : 0 ≤ l) (hx : 0 ≤ x) (hi : 0 < i) :
    let d := baseTerm l x + response l x * (powers u).det
    0 ≤ i/(1+d) - (baseline i l x).1 ∧
    (i/(1+d) - (baseline i l x).1) * (u:ℝ)^2 ≤ 8*i/3 := by
  intro d
  have hn : 0 ≤ d := by
    rw [show d = _ from ((powers u).moment l x).symm]
    exact Directional.Axes.nn _
  have hb : 0 < 1+baseTerm l x := by unfold baseTerm; positivity
  have hd : 0 < 1+d := by positivity
  have hc := bound hl hx
  have hu := determinant_bound u
  have h₀ : 0 ≤ response l x * (-(powers u).det) := mul_nonneg hc.1 hu.1.le
  have eq : i/(1+d) - (baseline i l x).1 =
      i * (response l x * (-(powers u).det)) / ((1+d)*(1+baseTerm l x)) := by
    dsimp only [baseline]
    field_simp
    dsimp only [d]
    ring
  rw [eq]
  refine ⟨div_nonneg (mul_nonneg hi.le h₀) (mul_pos hd hb).le,?_⟩
  rw [div_mul_eq_mul_div,div_le_iff₀ (mul_pos hd hb)]
  have e := mul_le_mul_of_nonneg_left
    (mul_le_mul hc.2 hu.2.le (mul_nonneg hu.1.le (sq_nonneg _)) (by positivity)) hi.le
  linarith only [e,mul_nonneg (mul_nonneg hi.le hn) hb.le]

end SymmetryOrder.Kasner.Noise
