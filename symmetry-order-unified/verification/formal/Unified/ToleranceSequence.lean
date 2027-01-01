import Unified.ToleranceCriterion

/-! The power tests at one point are equivalent to a single
diagonal sequence. An analytic tolerance can pass them only through
genuine zeros. -/
noncomputable section
namespace Unified.Tolerance

open Set Filter Topology Matrix SymmetryOrderLaw Contact
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]
  {L : Mat I →ₗ[ℝ] Mat I} {A : ℝ → Mat I}
  {a c : ℝ} {f g ε : ℝ → ℝ} {J S : Set ℝ}


def Diagonal (S : Set ℝ) (ε : ℝ → ℝ) (a : ℝ) : Prop :=
  ∃ x : ℕ → ℝ, ∀ n, x n ∈ S ∧ 0 < |x n-a| ∧ |x n-a| < 1/((n:ℝ)+1) ∧
    ε (x n) ≤ |x n-a| ^ n

theorem sequence_iff : SmallAt S ε a ↔ Diagonal S ε a := by
  constructor
  · intro s
    refine Classical.axiomOfChoice (β := fun _ : ℕ => ℝ)
      (r := fun n t => t ∈ S ∧ 0 < |t-a| ∧ |t-a| < 1/((n:ℝ)+1) ∧ ε t ≤ |t-a|^n) ?_
    intro n
    have r : 0 < 1 / ((n:ℝ)+1) := by positivity
    obtain ⟨t,⟨ht,et⟩,nt,lt⟩ := ((s n).and_eventually
      (show ∀ᶠ t in 𝓝[≠] a, t ≠ a ∧ dist t a < 1/((n:ℝ)+1) from
        (show ∀ᶠ t in 𝓝[≠] a, t ≠ a from self_mem_nhdsWithin).and (mem_nhdsWithin_of_mem_nhds (Metric.ball_mem_nhds _ r)))).exists
    exact ⟨t,ht,abs_pos.mpr (sub_ne_zero.mpr nt),Real.dist_eq t a ▸ lt,et⟩
  rintro ⟨x,h⟩ n
  have t : Tendsto x atTop (𝓝[≠] a) := by
    apply tendsto_nhdsWithin_iff.mpr
    refine ⟨Metric.tendsto_nhds.mpr (fun r hr => ?_),?_⟩
    · filter_upwards [tendsto_one_div_add_atTop_nhds_zero_nat.eventually
        (gt_mem_nhds hr)] with k hk
      rw [Real.dist_eq]
      exact (h k).2.2.1.trans hk
    · exact Eventually.of_forall fun k => sub_ne_zero.mp (abs_pos.mp (h k).2.1)
  apply t.frequently
  apply Eventually.frequently
  filter_upwards [eventually_ge_atTop n] with k hk
  have e : |x k-a| ≤ 1 := (h k).2.2.1.le.trans
    (div_le_self zero_le_one (le_add_of_nonneg_left (Nat.cast_nonneg _)))
  exact ⟨(h k).1,(h k).2.2.2.trans (pow_le_pow_of_le_one (abs_nonneg _) e hk)⟩

theorem analytic_tolerance (an : AnalyticAt ℝ ε a) (pos : ∀ t ∈ S, 0 ≤ ε t) :
    SmallAt S ε a ↔ ∃ᶠ t in 𝓝[≠] a, t ∈ S ∧ ε t = 0 := by
  constructor
  · intro s
    have z : ∀ᶠ t in 𝓝 a, ε t = 0 := by
      by_contra ne
      obtain ⟨n,h⟩ := minimum_power an ne
      obtain ⟨t,⟨ht,et⟩,lt⟩ := ((s n).and_eventually h).exists
      rw [abs_of_nonneg (pos t ht)] at lt
      exact lt.not_ge et
    exact s.accumulates.and_eventually (z.filter_mono nhdsWithin_le_nhds)
  intro e n
  exact e.mono fun t h => ⟨h.1,h.2.trans_le (pow_nonneg (abs_nonneg _) _)⟩

end Unified.Tolerance
