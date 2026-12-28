import SymmetryOrder.Intrinsic.Nonlinear

noncomputable section

open Real

namespace SymmetryOrder.Intrinsic.Transfer

/-!
# A sharp geometric error from a loss of reference gain

The stored reference divided by the actual gain is the square of r.
The curvature unit is fixed. The bound is uniform over all geometric
signals and is attained for a suitable isotropic input at zero bias.
-/

def boost (r z : ℝ) := √(r^2*(1+z^2)-1)
def gap (r : ℝ) := r - 1/r

variable {r z : ℝ}

theorem gap_pos (h : 1 < r) : 0 < gap r := by
  have a : 0 < r := by linarith
  rw [gap,sub_pos,div_lt_iff₀ a]
  nlinarith

theorem square_gap (h : 1 ≤ r) (z : ℝ) :
    r^2*(1+z^2)-1 - (z+gap r)^2 = (r^2-1)*(z-1/r)^2 := by
  have p : 0 < r := by linarith
  unfold gap
  field_simp
  ring

theorem uniform (h : 1 ≤ r) (z : ℝ) : z + gap r ≤ boost r z := by
  apply Real.le_sqrt_of_sq_le
  rw [← sub_nonneg,square_gap h]
  exact mul_nonneg (by nlinarith) (sq_nonneg _)

theorem equality (h : 1 < r) (a : 0 ≤ z) :
    z + gap r = boost r z ↔ z = 1/r := by
  have non : 0 ≤ z + gap r := add_nonneg a (gap_pos h).le
  have l : 1 ≤ r^2 := by nlinarith
  have e : 0 ≤ r^2*(1+z^2)-1 :=
    sub_nonneg.mpr (one_le_mul_of_one_le_of_one_le l (by nlinarith))
  rw [← sq_eq_sq₀ non (show 0 ≤ boost r z from Real.sqrt_nonneg _),boost,Real.sq_sqrt e,
    eq_comm,← sub_eq_zero,square_gap h.le,mul_eq_zero,or_iff_right (by nlinarith : r^2-1 ≠ 0),
    sq_eq_zero_iff,sub_eq_zero]

theorem realizes (h : 1 < r) :
    let z := √((0+|1/r|)^2+0)
    z + gap r = boost r z := by
  have p : 0 < r := by linarith
  simp only [zero_add,add_zero,abs_of_pos (show 0 < 1/r by positivity),Real.sqrt_sq (show 0 ≤ 1/r by positivity)]
  exact (equality h (by positivity)).mpr rfl

theorem ratio {i j : ℝ} (hj : 0 < j) (loss : j < i) : 1 < √(i/j) := by
  have d : 1 < i/j := (one_lt_div hj).mpr loss
  have e := Real.sq_sqrt (show 0 ≤ i/j by linarith)
  nlinarith [Real.sqrt_nonneg (i/j)]

end SymmetryOrder.Intrinsic.Transfer
