import Unified.IntegralCoordinates
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
The two-point argument does not differentiate the roots. Equal
products for the integral coordinate rows give orthogonality to
the log difference. Strict monotonicity then gives equality termwise.
-/
noncomputable section
namespace Unified.Monodromy

open Finset ProductParameter

theorem log_pair {x y : ℝ} (hx : 0 < x) (hy : 0 < y) (h : x ≠ y) :
    0 < (x-y) * (Real.log x - Real.log y) := by
  rcases lt_or_gt_of_ne h with e|e
  · exact mul_pos_of_neg_of_neg (sub_neg.mpr e) (sub_neg.mpr (Real.log_lt_log hx e))
  exact mul_pos (sub_pos.mpr e) (sub_pos.mpr (Real.log_lt_log hy e))

variable {I J : Type} [Fintype I] [Fintype J] {x y : I → ℝ}

theorem strict_pairing (hx : ∀ i, 0 < x i) (hy : ∀ i, 0 < y i)
    (he : ∑ i, (x i - y i) * (Real.log (x i) - Real.log (y i)) = 0) :
    ∀ i, x i = y i := by
  have nn (i) : 0 ≤ (x i - y i) * (Real.log (x i) - Real.log (y i)) := by
    by_cases h : x i = y i
    · simp [h]
    exact (log_pair (hx i) (hy i) h).le
  intro i
  have zero := (sum_eq_zero_iff_of_nonneg (fun j _ => nn j)).mp he i (mem_univ _)
  exact by_contra fun e => (log_pair (hx i) (hy i) e).ne' zero

theorem log_total (hx : ∀ i, 0 < x i) (k : I → ℤ) :
    Real.log (∏ i, x i ^ k i) = ∑ i, (k i : ℝ) * Real.log (x i) := by
  rw [Real.log_prod _ _ (fun i _ => zpow_ne_zero _ (hx i).ne')]
  exact sum_congr rfl fun i _ => Real.log_zpow _ _

theorem two_points (hx : ∀ i, 0 < x i) (hy : ∀ i, 0 < y i) (k : J → I → ℤ)
    (r : J → ℝ) (diff : ∀ i, x i - y i = ∑ j, (k j i : ℝ) * r j)
    (eq : ∀ j, ∏ i, x i ^ k j i = ∏ i, y i ^ k j i) : ∀ i, x i = y i := by
  let d (i) := Real.log (x i) - Real.log (y i)
  have dot (j) : ∑ i, (k j i : ℝ) * d i = 0 := by
    simp only [d,mul_sub,sum_sub_distrib,← log_total hx,← log_total hy,eq,sub_self]
  apply strict_pairing hx hy
  calc
    _ = ∑ i, ∑ j, r j * ((k j i : ℝ) * d i) := by
      refine sum_congr rfl fun i _ => ?_
      rw [diff i,sum_mul]
      exact sum_congr rfl fun j _ => by unfold d; ring
    _ = 0 := by
      rw [sum_comm]
      exact sum_eq_zero fun j _ => by rw [← mul_sum,dot,mul_zero]

end Unified.Monodromy
