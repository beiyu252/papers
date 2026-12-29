import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith

/-!
The final real-variable step in entropy rigidity. The hypotheses below
separate orthogonality to the periods from representation of the logarithmic
increments by these periods. The analytic continuation producing them is
a mathematical argument in the paper.
-/

namespace SymmetryOrderLaw

open Finset

theorem log_pair_pos {x y : ℝ} (hx : 0 < x) (hy : 0 < y) (hne : x ≠ y) :
    0 < (x - y) * (Real.log x - Real.log y) := by
  rcases lt_or_gt_of_ne hne with h | h
  · exact mul_pos_of_neg_of_neg (sub_neg.mpr h) (sub_neg.mpr (Real.log_lt_log hx h))
  · exact mul_pos (sub_pos.mpr h) (sub_pos.mpr (Real.log_lt_log hy h))

variable {ι : Type} [Fintype ι]

/-- On positive eigenvalue lists, vanishing of the symmetric logarithmic
pairing implies equality coordinate by coordinate. -/
theorem log_rigidity {x y : ι → ℝ} (hx : ∀ i, 0 < x i) (hy : ∀ i, 0 < y i)
    (hz : ∑ i, (x i-y i) * (Real.log (x i)-Real.log (y i)) = 0) : x = y := by
  have hh (i : ι) (_ : i ∈ univ) :
      0 ≤ (x i-y i) * (Real.log (x i)-Real.log (y i)) := by
    by_cases h : x i = y i
    · simp [h]
    · exact (log_pair_pos (hx i) (hy i) h).le
  funext i
  by_contra h
  exact (log_pair_pos (hx i) (hy i) h).ne'
    ((sum_eq_zero_iff_of_nonneg hh).mp hz i (mem_univ i))

theorem spectra_of_periods {κ : Type} [Fintype κ]
    {x y : ι → ℝ} (hx : ∀ i, 0 < x i) (hy : ∀ i, 0 < y i)
    (w : κ → ι → ℝ) (a : κ → ℝ)
    (period : ∀ k, ∑ i, x i * w k i = ∑ i, y i * w k i)
    (span : ∀ i, Real.log (x i) - Real.log (y i) = ∑ k, a k * w k i) :
    x = y := by
  apply log_rigidity hx hy
  calc
    _ = ∑ i, ∑ k, a k * ((x i - y i) * w k i) := by
      apply Finset.sum_congr rfl
      intro i _
      rw [span i, Finset.mul_sum]
      exact Finset.sum_congr rfl (fun _ _ => mul_left_comm _ _ _)
    _ = 0 := by
      rw [Finset.sum_comm]
      apply Finset.sum_eq_zero
      intro k _
      rw [← Finset.mul_sum]
      simp only [sub_mul, Finset.sum_sub_distrib, period k, sub_self, mul_zero]

end SymmetryOrderLaw
