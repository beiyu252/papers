import Unified.ToleranceSequence

/-! An elementary square-root bound for x log x on [0,1].
The convention at zero is the continuous value. -/
noncomputable section
namespace Unified.Nearby

open Set Filter Topology Matrix SymmetryOrderLaw Contact Tolerance
open scoped ComplexOrder Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]
  {L : Mat I →ₗ[ℝ] Mat I} {A : ℝ → Mat I} {X Y : Mat I}
  {a c δ : ℝ} {f g ε : ℝ → ℝ} {J S : Set ℝ}

theorem log_small {q : ℝ} (pq : 0 < q) : -q * Real.log q ≤ 2 * Real.sqrt q := by
  have p := Real.sqrt_pos_of_pos pq
  have k := Real.log_le_sub_one_of_pos (inv_pos.mpr p)
  rw [Real.log_inv,Real.log_sqrt pq.le] at k
  have t : -Real.log q / 2 ≤ (Real.sqrt q)⁻¹ := by linarith
  have z : -Real.log q / 2 * Real.sqrt q ≤ 1 :=
    (mul_le_mul_of_nonneg_right t p.le).trans_eq (inv_mul_cancel₀ p.ne')
  have e := mul_le_mul_of_nonneg_right z p.le
  rw [mul_assoc,Real.mul_self_sqrt pq.le] at e
  linarith

theorem log_ratio {x y : ℝ} (hy : 0 ≤ y) (h : y ≤ x) :
    0 ≤ y * (Real.log x - Real.log y) ∧ y * (Real.log x - Real.log y) ≤ x-y := by
  rcases hy.eq_or_lt with e|p
  · subst y
    simpa using h
  have q : 0 < x := p.trans_le h
  have k := Real.log_le_sub_one_of_pos (div_pos q p)
  rw [Real.log_div q.ne' p.ne'] at k
  refine ⟨mul_nonneg hy (sub_nonneg.mpr (Real.log_le_log p h)),?_⟩
  have w := mul_le_mul_of_nonneg_left k hy
  rwa [mul_sub y (x/y),mul_div_cancel₀ _ p.ne',mul_one] at w

theorem scalar_ordered {x y : ℝ} (hy : 0 ≤ y) (h : y ≤ x) (hx : x ≤ 1) :
    |x * Real.log x - y * Real.log y| ≤ 3 * Real.sqrt (x-y) := by
  rcases h.eq_or_lt with e|w
  · subst y
    simp
  have p := sub_pos.mpr w
  have b : x-y ≤ x := sub_le_self _ hy
  have r := log_ratio hy h
  have m := mul_le_mul_of_nonneg_left (Real.log_le_log p b) p.le
  have k := mul_nonpos_of_nonneg_of_nonpos p.le (Real.log_nonpos (hy.trans h) hx)
  have l := log_small p
  have g := (Real.le_sqrt p.le p.le).mpr (by
    nlinarith [mul_le_mul_of_nonneg_left (b.trans hx) p.le])
  rw [abs_le]
  constructor <;> linarith [Real.sqrt_nonneg (x-y)]

theorem scalar {x y : ℝ} (px : 0 ≤ x) (hx : x ≤ 1) (py : 0 ≤ y) (hy : y ≤ 1) :
    |x * Real.log x - y * Real.log y| ≤ 3 * Real.sqrt |x-y| := by
  rcases le_total y x with e|e
  · rw [abs_of_nonneg (sub_nonneg.mpr e)]
    exact scalar_ordered py e hx
  rw [abs_sub_comm,abs_sub_comm x y,abs_of_nonneg (sub_nonneg.mpr e)]
  exact scalar_ordered px e hy

end Unified.Nearby
