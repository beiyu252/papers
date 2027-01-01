import Unified.FlatLog

/-! The time domain, the error bound in bits, and the power-by-power
contact test. Nonnegativity of the tolerance need only hold on S. -/
noncomputable section
namespace Unified.Tolerance

open Set Filter Topology Matrix SymmetryOrderLaw Contact
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]
  {L : Mat I →ₗ[ℝ] Mat I} {A : ℝ → Mat I}
  {a c : ℝ} {f g ε : ℝ → ℝ} {J S : Set ℝ}


def SmallAt (S : Set ℝ) (ε : ℝ → ℝ) (a : ℝ) : Prop :=
  ∀ n : ℕ, ∃ᶠ t in 𝓝[≠] a, t ∈ S ∧ ε t ≤ |t-a| ^ n

def Close (X : Mat I) (c δ : ℝ) : Prop :=
  ∃ h : State X, |entropyRead X h - c| ≤ δ

theorem SmallAt.accumulates (h : SmallAt S ε a) :
    ∃ᶠ t in 𝓝[≠] a, t ∈ S := (h 0).mono fun _ w => w.1

theorem close_natural {X : Mat I} {δ : ℝ} (q : Close X c δ) (v : State X) :
    |natural I c - ∑ i, v.1.1.eigenvalues i * Real.log (v.1.1.eigenvalues i)| ≤ δ := by
  have hv : Reading X (entropyRead X v) := ⟨v,rfl⟩
  rw [(read_iff v _).mp hv,natural,natural,sub_sub_sub_cancel_right,
    ← sub_mul,abs_mul,abs_of_pos (Real.log_pos (by norm_num : (1:ℝ) < 2)),
    abs_sub_comm]
  have l : Real.log 2 ≤ 1 := by linarith [Real.log_le_sub_one_of_pos (by norm_num : (0:ℝ) < 2)]
  exact (mul_le_of_le_one_right (abs_nonneg _) l).trans q.choose_spec

open Splitting Finset

omit [DecidableEq I] in
theorem flat_sum {u : I → ℝ → ℝ} (hu : ∀ i, AnalyticAt ℝ (u i) a)
    (hc : AnalyticAt ℝ f a)
    (h : Flat (fun t => f t - ∑ i, u i t * Real.log (u i t)) a) :
    ∀ᶠ t in 𝓝[≠] a, ∑ i, u i t * Real.log (u i t) = f t := by
  choose U V an bn eq using fun i => log_term (hu i)
  have e : ∀ᶠ t in 𝓝[≠] a, ∑ i, u i t * Real.log (u i t) =
      (∑ i, U i t) + (∑ i, V i t) * Real.log (t-a) := by
    filter_upwards [Filter.eventually_all.mpr eq] with t ht
    rw [sum_mul,← sum_add_distrib]
    exact sum_congr rfl fun i _ => (ht i).1
  have z := flat_log (hc.fun_sub (Finset.univ.analyticAt_fun_sum (fun i _ => an i)))
    (Finset.univ.analyticAt_fun_sum (fun i _ => bn i)) (by
      intro n
      apply ((h n).and_eventually e).mono
      rintro t ⟨ht,et⟩
      simpa only [et,sub_add_eq_sub_sub] using ht)
  filter_upwards [e,z.1.filter_mono nhdsWithin_le_nhds,z.2.filter_mono nhdsWithin_le_nhds]
    with t et ut vt
  rw [et,vt,zero_mul,add_zero]
  exact (sub_eq_zero.mp ut).symm

end Unified.Tolerance
