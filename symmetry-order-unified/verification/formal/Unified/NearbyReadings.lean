import Unified.NegativeCost

/-! Exact legality on a refined sampling set, followed by exact
entropy on a set with the same accumulation point. -/
noncomputable section
namespace Unified.Nearby

open Set Filter Topology Matrix SymmetryOrderLaw Contact Tolerance
open scoped ComplexOrder Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]
  {L : Mat I →ₗ[ℝ] Mat I} {A : ℝ → Mat I} {X Y : Mat I}
  {a c δ : ℝ} {f g ε : ℝ → ℝ} {J S : Set ℝ}

open Splitting

theorem realized (ha : ∀ t, AnalyticAt ℝ A t) (s : SmallAt S ε a)
    (r : ∀ t ∈ S, Sample (A t) (f t) (ε t)) :
    SmallAt {t | t ∈ S ∧ State (A t)} ε a := by
  have h := affine ha s r
  let hh := fun t => (h t).1
  obtain ⟨u,an,q⟩ := analytic_splitting (TimeContinuation.moments hh ha) a
  obtain ⟨k,g⟩ := power_gap an
  apply shrink s k
  filter_upwards [q.filter_mono nhdsWithin_le_nhds,g] with t qt gt m e
  refine ⟨(hh t).posSemidef_iff_eigenvalues_nonneg.mpr ?_,(h t).2⟩
  intro i
  change 0 ≤ (hh t).eigenvalues i
  by_contra! lt
  obtain ⟨j,w⟩ := locate (fun n => (qt n).symm) i
  have b := negative (hh t) (r t m) lt
  rw [w] at lt b
  exact (gt j lt.ne).not_ge (b.trans e)

theorem transfer (v : State X) (s : Sample X c δ) :
    Close X c (factor (Fintype.card I) * Real.sqrt δ + δ) := by
  have p := s.nonneg
  obtain ⟨Y,d,w,h⟩ := s
  exact ⟨v,(abs_sub_le _ (entropyRead _ w) _).trans
    (add_le_add (comparison v w p d) h)⟩

theorem near_hits (ha : ∀ t, AnalyticAt ℝ A t) (hf : AnalyticAt ℝ f a)
    (s : SmallAt S ε a) (r : ∀ t ∈ S, Sample (A t) (f t) (ε t)) :
    ∃ᶠ t in 𝓝[≠] a, Reading (A t) (f t) := by
  have w := enlarged (realized ha s r) (fun t ht => (r t ht.1).nonneg)
    (factor (Fintype.card I))
  exact exact_hits ha hf w (fun t ht => transfer ht.2 (r t ht.1))

theorem near_profile (ha : ∀ t, AnalyticAt ℝ A t) (hf : ∀ t, AnalyticAt ℝ f t)
    (s : SmallAt S ε a) (r : ∀ t ∈ S, Sample (A t) (f t) (ε t)) :
    ∀ t, Reading (A t) (f t) :=
  Contact.profile ha hf (near_hits ha (hf a) s r)

end Unified.Nearby
