import SymmetryOrder.Intrinsic.LocalChange
import SymmetryOrder.Directional.Cascade
import Mathlib.Analysis.Calculus.SmoothSeries

noncomputable section

open Real Set
open scoped Interval

namespace SymmetryOrder.Intrinsic.Precision.Witness

open Directional.Response

/-!
# A summable derivative bound for the counterexample

The cap makes the sum of derivative bounds finite while the
total waiting time stays finite. The pulses do not overlap.
-/

variable {w : ℕ → ℝ}

def cap (w : ℕ → ℝ) (n : ℕ) := min (w n/2) ((3/2:ℝ)^n)

theorem rates (r : Rates w) : Rates (cap w) where
  pos n := lt_min (half_pos (r.pos n)) (by positivity)
  mono _ _ h := min_le_min (div_le_div_of_nonneg_right (r.mono h) (by norm_num))
    (pow_le_pow_right₀ (by norm_num) h)

theorem finite (r : Rates w) (h : Summable (step w)) : Summable (step (cap w)) := by
  have a : Summable fun n : ℕ => (2/3:ℝ)^n :=
    summable_geometric_of_lt_one (by norm_num) (by norm_num)
  refine Summable.of_nonneg_of_le (fun i => (step_pos (rates r) i).le) ?_
    ((h.mul_left 2).add a)
  intro i
  change _ ≤ 2*step w i + (2/3:ℝ)^i
  have pos := r.pos i
  have b : (0:ℝ) ≤ (2/3:ℝ)^i := by positivity
  unfold step cap
  rcases min_choice (w i/2) ((3/2:ℝ)^i) with e | e
  · rw [e]
    refine le_add_of_le_of_nonneg ?_ b
    exact le_of_eq (by field_simp)
  rw [e]
  apply le_add_of_nonneg_of_le (by positivity)
  rw [one_div,mul_inv,← inv_pow,show (3/2:ℝ)⁻¹ = 2/3 by norm_num]
  linarith

def amp (w : ℕ → ℝ) (n : ℕ) (t : ℝ) := level n * drive (cap w) n t

theorem small (r : Rates w) (n : ℕ) (t : ℝ) :
    0 ≤ amp w n t ∧ amp w n t ≤ level n * cap w n := by
  obtain ⟨a,b⟩ := drive_bound (rates r) n t
  exact ⟨mul_nonneg (level_pos _).le a,mul_le_mul_of_nonneg_left b (level_pos _).le⟩

theorem major (r : Rates w) (n : ℕ) (t : ℝ) : ‖amp w n t‖ ≤ (3/4:ℝ)^n := by
  obtain ⟨a,b⟩ := small r n t
  rw [Real.norm_eq_abs,abs_of_nonneg a]
  apply b.trans
  refine (mul_le_mul_of_nonneg_left (min_le_right _ _) (level_pos _).le).trans ?_
  rw [level,← mul_pow,show 1/2*(3/2:ℝ) = 3/4 by norm_num]

theorem active (r : Rates w) (n : ℕ) {t : ℝ} (h : amp w n t ≠ 0) :
    time (cap w) (n+1) < t ∧ t < time (cap w) n := by
  have h₀ : slope (clock (cap w) n t) ≠ 0 := by
    intro e
    apply h
    rw [amp,drive,e,zero_mul,mul_zero]
  have hp := (rates r).pos n
  constructor
  · by_contra! he
    exact h₀ (before (mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.2 he) (half_pos hp).le)).2
  by_contra! he
  have e : 1 ≤ clock (cap w) n t := by
    apply le_trans _ (mul_le_mul_of_nonneg_right
      (show time (cap w) n - time (cap w) (n+1) ≤ t - time (cap w) (n+1) by linarith only [he]) (half_pos hp).le)
    rw [transit,step]
    field_simp
    norm_num
  exact h₀ (after e).2

theorem unique_index (r : Rates w) {i j : ℕ} {t : ℝ}
    (hi : amp w i t ≠ 0) (hj : amp w j t ≠ 0) : i = j := by
  have ant : Antitone (time (cap w)) := antitone_nat_of_succ_le fun n => by
    linarith only [transit (cap w) n,step_pos (rates r) n]
  obtain ⟨a,b⟩ := active r i hi
  obtain ⟨c,d⟩ := active r j hj
  exact le_antisymm (le_of_not_gt fun e => (not_lt_of_ge (ant e)) (c.trans b))
    (le_of_not_gt fun e => (not_lt_of_ge (ant e)) (a.trans d))

end SymmetryOrder.Intrinsic.Precision.Witness
