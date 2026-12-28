import SymmetryOrder.Intrinsic.Cutoff

noncomputable section

open Set
open scoped Interval

namespace SymmetryOrder.Intrinsic.Precision.Witness

open Directional.Response

/-!
# A single scalar internal law from a convergent series

Each summand acts on a programmed interval of the internal clock
and sees just the current scalar value. The zero solution and the
departing solution have identical pasts.
-/

def clip (n : ℕ) (x : ℝ) := min 1 (max 0 (x / level (n+1)))

theorem bounded (n : ℕ) (x : ℝ) : 0 ≤ clip n x ∧ clip n x ≤ 1 :=
  ⟨le_min zero_le_one (le_max_left _ _),min_le_left _ _⟩

theorem clip_lipschitz (n : ℕ) (x y : ℝ) :
    |clip n x - clip n y| ≤ |x-y|/level (n+1) := by
  rw [← abs_of_pos (level_pos (n+1))] -- use the absolute value of the denominator
  rw [← abs_div,sub_div]
  unfold clip
  generalize (x / level (n+1)) = a
  generalize (y / level (n+1)) = b
  rw [abs_le]
  have ha := le_abs_self (a-b)
  have hb := neg_le_abs (a-b)
  have hn := abs_nonneg (a-b)
  simp only [min_def,max_def]
  split_ifs <;> constructor <;> linarith

theorem width (n : ℕ) (x y : ℝ) : |clip n x - clip n y| ≤ 1 := by
  obtain ⟨a,b⟩ := bounded n x
  obtain ⟨c,d⟩ := bounded n y
  exact abs_le.mpr ⟨by linarith,by linarith⟩

def force (w : ℕ → ℝ) (t x : ℝ) := ∑' n, amp w n t * clip n x
def track (w : ℕ → ℝ) (t : ℝ) := ∑' n, level n * wave (cap w) n () t

variable {w : ℕ → ℝ}

theorem rest (w : ℕ → ℝ) (t : ℝ) : force w t 0 = 0 := by simp [force,clip]

theorem continuous_force (r : Rates w) : Continuous fun p : ℝ × ℝ => force w p.1 p.2 := by
  have hs : Summable fun n : ℕ => (3/4:ℝ)^n :=
    summable_geometric_of_lt_one (by norm_num) (by norm_num)
  refine continuous_tsum (f := fun n (p : ℝ × ℝ) => amp w n p.1 * clip n p.2) ?_ hs ?_
  · intro n
    unfold amp drive Directional.Response.slope clock Directional.Branch.gate clip
    fun_prop (disch := exact (level_pos _).ne')
  · intro n p
    rw [norm_mul]
    apply le_trans _ (major r n p.1)
    rw [Real.norm_eq_abs (clip _ _),abs_of_nonneg (bounded _ _).1]
    exact mul_le_of_le_one_right (norm_nonneg _) (bounded n _).2

theorem summed (w : ℕ → ℝ) (t : ℝ) : Summable fun n => level n * wave (cap w) n () t := by
  have h : Summable level := summable_geometric_of_lt_one (by norm_num) (by norm_num)
  refine Summable.of_nonneg_of_le ?_ ?_ h
  · exact fun i => mul_nonneg (level_pos _).le (limits _).1
  exact fun i => mul_le_of_le_one_right (level_pos _).le (limits _).2.1

theorem past (r : Rates w) (h : Summable (step w)) {t : ℝ} (ht : t ≤ 0) : track w t = 0 := by
  unfold track
  have e₀ : (∑' _ : ℕ, (0 : ℝ)) = 0 := tsum_zero
  refine Eq.trans ?_ e₀
  apply tsum_congr
  intro n
  have e : clock (cap w) n t ≤ 0 :=
    mul_nonpos_of_nonpos_of_nonneg
      (sub_nonpos.2 (ht.trans (nonneg_time (rates r) (finite r h) (n+1))))
      (half_pos ((rates r).pos n)).le
  rw [wave,(before e).1,mul_zero]

theorem reached (r : Rates w) (n : ℕ) {t : ℝ} (h : time (cap w) n ≤ t) :
    level n ≤ track w t := by
  have e := (summed w t).le_tsum n (fun i _ => mul_nonneg (level_pos _).le (limits _).1)
  rw [ready (rates r) n h,mul_one] at e
  exact e

theorem solves (r : Rates w) (t : ℝ) : HasDerivAt (track w) (force w t (track w t)) t := by
  have h : Summable fun n : ℕ => (3/4:ℝ)^n :=
    summable_geometric_of_lt_one (by norm_num) (by norm_num)
  have d (n : ℕ) (x : ℝ) :
      HasDerivAt (fun y => level n * wave (cap w) n () y) (amp w n x) x := by
    have a : HasDerivAt (clock (cap w) n) (cap w n / 2) x := by
      simpa only [one_mul,clock] using
        (((hasDerivAt_id' x).sub_const (time (cap w) (n+1))).mul_const (cap w n/2))
    exact ((smooth_pulse _).comp x a).const_mul _
  have e : force w t (track w t) = ∑' n, amp w n t := by
    apply tsum_congr
    intro n
    by_cases off : amp w n t = 0
    · rw [off,zero_mul]
    have v := reached r (n+1) (active r n off).1.le
    have up := (one_le_div (level_pos (n+1))).2 v
    rw [clip,min_eq_left (up.trans (le_max_right _ _)),mul_one]
  rw [e]
  exact hasDerivAt_tsum h d (major r) (summed w 0) t

end SymmetryOrder.Intrinsic.Precision.Witness
