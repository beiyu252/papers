import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

noncomputable section

open Filter Set Topology
open scoped Interval

namespace SymmetryOrder.Directional.Response

/-!
# The time needed to move a discrepancy down a hierarchy

At level n a normalized reading can respond to the next level at
rate w n. The index set can be infinite and no maximum discrepancy
has to be attained. Every estimate is local to one time window J.
-/

def step (w : ℕ → ℝ) (n : ℕ) := 1 / (4*w n)
def level (n : ℕ) := (1/2:ℝ)^n

structure Rates (w : ℕ → ℝ) : Prop where
  pos : ∀ n, 0 < w n
  mono : Monotone w

variable {I : Type*} {J : Set ℝ} {w : ℕ → ℝ} {d : ℕ → I → ℝ → ℝ}

structure Estimate (J : Set ℝ) (w : ℕ → ℝ) (d : ℕ → I → ℝ → ℝ) : Prop where
  unit : ∀ t ∈ J, ∀ n i, |d n i t| ≤ 1
  localize : ∀ s ∈ J, ∀ t ∈ J, ∀ n i, ∀ M : ℝ, 0 ≤ M →
    (∀ u ∈ [[s,t]], ∀ j, |d (n+1) j u| ≤ M) →
    |d n i t - d n i s| ≤ w n * |t-s| * M

def Bound (d : ℕ → I → ℝ → ℝ) (b t : ℝ) :=
  ∀ n i, |d n i t| ≤ b * 2^n

theorem level_pos (n : ℕ) : 0 < level n := by unfold level; positivity

theorem next_level (n : ℕ) : level (n+1) = level n / 2 := by
  unfold level
  rw [pow_succ]
  ring

theorem reach {a b x : ℝ} (h : x ∈ [[a,b]]) : |x-a| ≤ |b-a| := by
  rcases le_total a b with he | he
  · rw [uIcc_of_le he] at h
    rw [abs_of_nonneg (sub_nonneg.2 h.1),abs_of_nonneg (sub_nonneg.2 he)]
    linarith [h.2]
  · rw [uIcc_of_ge he] at h
    rw [abs_of_nonpos (sub_nonpos.2 h.2),abs_of_nonpos (sub_nonpos.2 he)]
    linarith [h.1]

theorem step_pos (r : Rates w) (n : ℕ) : 0 < step w n :=
  one_div_pos.2 (mul_pos (by norm_num) (r.pos _))

theorem half {n k : ℕ} (r : Rates w) (hk : k ≤ n) {x : ℝ}
    (hx : |x| ≤ step w n) : w k * |x| ≤ 1/4 := by
  have hp := r.pos n
  calc
    _ ≤ w n * step w n := mul_le_mul (r.mono hk) hx (abs_nonneg _) hp.le
    _ = _ := by unfold step; field_simp

theorem high {k n : ℕ} (h : n ≤ k) : 1 ≤ level n * 2^k := by
  calc
    (1:ℝ) = level n * 2^n := by unfold level; rw [← mul_pow]; norm_num
    _ ≤ _ := mul_le_mul_of_nonneg_left (pow_le_pow_right₀ (by norm_num) h) (level_pos _).le

variable (r : Rates w) (e : Estimate J w d) {s t : ℝ} (hs : s ∈ J) (ht : t ∈ J)
    (inside : [[s,t]] ⊆ J) (n : ℕ) (start : Bound d (level (n+1)) s)
    (near : |t-s| ≤ step w n)

include r e hs ht start near

theorem improve (M : ℝ) (hM : 0 ≤ M)
    (prev : ∀ u ∈ [[s,t]], Bound d (level n + M) u) :
    Bound d (level n + M/2) t := by
  intro k i
  have hb := level_pos n
  by_cases hl : n ≤ k
  · apply (e.unit t ht k i).trans
    exact (high hl).trans (mul_le_mul_of_nonneg_right (by linarith) (by positivity))
  have hc := half r (le_of_not_ge hl) near
  have hp : 0 ≤ (level n+M)*2^(k+1) := by positivity
  have hd := e.localize s hs t ht k i _ hp (fun u hu j => prev u hu _ j)
  have hx := hd.trans (mul_le_mul_of_nonneg_right hc hp)
  have h₀ := start k i
  rw [next_level] at h₀
  rw [pow_succ] at hx
  linarith only [h₀,hx,abs_sub_abs_le_abs_sub (d k i t) (d k i s)]

include inside

theorem shrink (m : ℕ) : Bound d (level n + level m) t := by
  induction m generalizing t with
  | zero =>
    intro k i
    apply (e.unit t ht k i).trans
    have h : 1 ≤ level n + level 0 := by
      have := level_pos n
      rw [show level 0 = 1 by simp [level] ]
      linarith
    exact one_le_mul_of_one_le_of_one_le h (one_le_pow₀ (by norm_num))
  | succ m ih =>
    rw [next_level m]
    apply improve r e hs ht n start near _ (level_pos m).le
    intro u hu
    exact ih (inside hu) ((uIcc_subset_uIcc left_mem_uIcc hu).trans inside) ((reach hu).trans near)

theorem descend : Bound d (level n) t := by
  intro k i
  have h : Tendsto level atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
  have a := (tendsto_const_nhds (x := level n) |>.add h).mul_const ((2:ℝ)^k)
  rw [add_zero] at a
  exact ge_of_tendsto a (Eventually.of_forall fun m => shrink r e hs ht inside n start near m k i)

end SymmetryOrder.Directional.Response
