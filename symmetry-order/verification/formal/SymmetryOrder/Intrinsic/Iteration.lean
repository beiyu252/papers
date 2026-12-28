import Mathlib.Data.Real.Sqrt
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp

noncomputable section

open Real Topology Filter

namespace SymmetryOrder.Intrinsic.Series

/-!
# A state-independent sequence of square tests

For a positive load bounded by L squared the laboratory needs
addition, scaling and repeated squares only. The bound remains
valid at zero load.
-/

def trial (L : ℝ) : ℕ → ℝ → ℝ :=
  Nat.rec (motive := fun _ => ℝ → ℝ) (fun _ => 0)
    (fun _ f x => f x + (1/(2*L)) * (x - f x ^ 2))

theorem trial_zero (L : ℝ) : trial L 0 = fun _ => 0 := rfl

theorem trial_step (L : ℝ) (n : ℕ) :
    trial L (n+1) = fun x => trial L n x + (1/(2*L)) * (x - trial L n x ^ 2) := rfl

def margin (L : ℝ) (n : ℕ) := 2*L/((n:ℝ)+2)

variable {L x : ℝ}

theorem continuous (L : ℝ) (n : ℕ) : Continuous (trial L n) := by
  induction n with
  | zero => exact continuous_const
  | succ n ih => rw [trial_step]; fun_prop

theorem recurrence (hL : 0 < L) (n : ℕ) :
    margin L n - (1/(2*L))*margin L n ^ 2 ≤ margin L (n+1) := by
  unfold margin
  rw [Nat.cast_add,Nat.cast_one]
  field_simp
  linarith

theorem bounded (hL : 0 < L) (h : 0 ≤ x) (b : x ≤ L^2) (n : ℕ) :
    0 ≤ trial L n x ∧ trial L n x ≤ √x ∧ √x - trial L n x ≤ margin L n := by
  have u : √x ≤ L := (sqrt_le_iff).mpr ⟨hL.le,b⟩
  have w := sq_sqrt h
  induction n with
  | zero =>
    simp only [trial_zero,sub_zero,margin,Nat.cast_zero,zero_add]
    exact ⟨le_rfl,sqrt_nonneg _,by linarith⟩
  | succ n ih =>
    obtain ⟨p,q,r⟩ := ih
    have l := pow_le_pow_left₀ p q 2
    have m : margin L n ≤ L := by
      rw [margin,div_le_iff₀ (by positivity)]
      nlinarith
    rw [trial_step]
    refine ⟨add_nonneg p (mul_nonneg (by positivity) (sub_nonneg.mpr (l.trans_eq w))),?_,?_⟩
    · rw [← le_sub_iff_add_le',one_div,inv_mul_le_iff₀ (by positivity)]
      nlinarith only [w,mul_nonneg (sub_nonneg.mpr q)
        (show 0 ≤ 2*L - (√x + trial L n x) by linarith)]
    apply le_trans _ (recurrence hL n)
    have t : 0 ≤ (margin L n-(√x-trial L n x)) *
        (2*L - margin L n - (√x-trial L n x)) :=
      mul_nonneg (sub_nonneg.mpr r) (by linarith)
    field_simp
    nlinarith only [t,w,mul_nonneg (sub_nonneg.mpr q) p]

theorem vanishes (L : ℝ) : Tendsto (margin L) atTop (𝓝 0) := by
  exact tendsto_const_nhds.div_atTop
    (tendsto_atTop_mono (fun n : ℕ => le_add_of_nonneg_right (a := (n:ℝ))
      (show (0:ℝ) ≤ 2 by norm_num)) tendsto_natCast_atTop_atTop)

end SymmetryOrder.Intrinsic.Series
