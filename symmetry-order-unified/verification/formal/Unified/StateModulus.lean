import Unified.OverlapAverage

/-! Explicit Hölder bound for the entropy deficit of two states.
The estimate is used as a sufficient bound, with no optimality claim. -/
noncomputable section
namespace Unified.Nearby

open Set Filter Topology Matrix SymmetryOrderLaw Contact Tolerance
open scoped ComplexOrder Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]
  {L : Mat I →ₗ[ℝ] Mat I} {A : ℝ → Mat I} {X Y : Mat I}
  {a c δ : ℝ} {f g ε : ℝ → ℝ} {J S : Set ℝ}

def factor (d : ℕ) : ℝ := 3 * (Real.sqrt d * Real.sqrt (Real.sqrt d)) / Real.log 2

theorem eigen_upper (h : State X) (i : I) : h.1.1.eigenvalues i ≤ 1 := by
  have e : ∑ j, h.1.1.eigenvalues j = 1 := by
    simpa only [pow_one,h.2] using (trace_moment h.1.1 1).symm
  refine le_trans ?_ e.le
  exact Finset.single_le_sum (fun j _ => h.1.eigenvalues_nonneg j) (Finset.mem_univ i)

theorem comparison (h : State X) (k : State Y) (p : 0 ≤ δ) (b : energy (X-Y) ≤ δ^2) :
    |entropyRead X h - entropyRead Y k| ≤ factor (Fintype.card I) * Real.sqrt δ := by
  let x := h.1.1.eigenvalues
  let y := k.1.1.eigenvalues
  let U := overlap h.1.1 k.1.1
  have e := (read_iff h _).mp (show Reading X (entropyRead X h) from ⟨h,rfl⟩)
  have g := (read_iff k _).mp (show Reading Y (entropyRead Y k) from ⟨k,rfl⟩)
  have lg := Real.log_pos (by norm_num : (1:ℝ) < 2)
  rw [factor,div_mul_eq_mul_div,le_div_iff₀ lg,← abs_of_pos lg,
    ← abs_mul,sub_mul]
  rw [natural] at e g
  have t := congrArg₂ (· - ·) e g
  dsimp only at t
  rw [sub_sub_sub_cancel_right] at t
  rw [← t,discrepancy U]
  rw [distance_formula h.1.1 k.1.1] at b
  have c := square_root_average U (fun i j => x i - y j) p b
  rw [mul_assoc 3]
  refine le_trans ?_ (mul_le_mul_of_nonneg_left c (by norm_num : (0:ℝ) ≤ 3))
  rw [Finset.mul_sum]
  refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum ?_)
  intro i _
  rw [Finset.mul_sum]
  refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum ?_)
  intro j _
  have w : 0 ≤ weight U i j := sq_nonneg _
  rw [abs_mul,abs_of_nonneg w,mul_left_comm 3]
  exact mul_le_mul_of_nonneg_left
    (scalar (h.1.eigenvalues_nonneg i) (eigen_upper h i)
      (k.1.eigenvalues_nonneg j) (eigen_upper k j)) w

end Unified.Nearby
