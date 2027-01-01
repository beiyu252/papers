import Unified.ReadingPropagation

/-! At a crossing the labels of ordered eigenvalues can change.
Count the nonzero analytic slots in a local splitting instead. -/
noncomputable section
namespace Unified.Contact

open Set Filter Topology Matrix SymmetryOrderLaw Splitting
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I] {A : ℝ → Mat I}
  {a : ℝ} {c : ℝ → ℝ} {f : I → ℝ → ℝ}

omit [DecidableEq I] in
theorem active_count {x y : I → ℝ} (p : ∀ n : ℕ, ∑ i, x i ^ n = ∑ i, y i ^ n) :
    (Finset.univ.filter fun i => x i ≠ 0).card =
    (Finset.univ.filter fun i => y i ≠ 0).card := by
  rw [← Fintype.card_subtype (fun i => x i ≠ 0),← Fintype.card_subtype (fun i => y i ≠ 0)]
  simp only [Ne,Fintype.card_subtype_compl,Fintype.card_subtype (fun i => x i = 0),
    Fintype.card_subtype (fun i => y i = 0),same_multiplicity p 0]

theorem rank_slots {X : Mat I} (h : X.IsHermitian) {x : I → ℝ}
    (p : ∀ n : ℕ, ∑ i, x i ^ n = ∑ i, h.eigenvalues i ^ n) :
    X.rank = (Finset.univ.filter fun i => x i ≠ 0).card := by
  rw [h.rank_eq_card_non_zero_eigs,Fintype.card_subtype,active_count p]

theorem rank_near (ha : ∀ t, AnalyticAt ℝ A t) (hc : AnalyticAt ℝ c a)
    (he : ∃ᶠ t in 𝓝[≠] a, Reading (A t) (c t)) :
    ∀ᶠ t in 𝓝 a, (A t).rank = (A a).rank := by
  have hh := hermitian_global ha (he.mono fun _ h => h.choose.1.1)
  have ht := trace_global ha (he.mono fun _ h => h.choose.2)
  obtain ⟨g,hg,p⟩ := analytic_splitting (TimeContinuation.moments hh ha) a
  have sample : ∃ᶠ t in 𝓝[≠] a, Fit g (fun u => natural I (c u)) t :=
    (he.and_eventually (p.filter_mono nhdsWithin_le_nhds)).mono
      fun t h => (fit_iff (hh t) (ht t) h.2).mpr h.1
  filter_upwards [p,pattern hg (natural_analytic hc) sample] with t pt h
  rw [rank_slots (hh t) pt,rank_slots (hh a) p.self_of_nhds]
  refine congrArg Finset.card (Finset.filter_congr ?_)
  intro i _
  rcases h i with ⟨za,zt⟩|⟨pa,pt'⟩
  · rw [za,zt]
  · exact iff_of_true pt'.ne' pa.ne'

omit [DecidableEq I] in
theorem fixed_slots (hf : ∀ i, AnalyticAt ℝ (f i) a)
    (hr : ∀ᶠ t in 𝓝 a, (Finset.univ.filter fun i => f i t ≠ 0).card =
       (Finset.univ.filter fun i => f i a ≠ 0).card) :
    ∀ᶠ t in 𝓝 a, ∀ i, f i a = 0 → f i t = 0 := by
  have sub : ∀ᶠ t in 𝓝 a, ∀ i, f i a ≠ 0 → f i t ≠ 0 := by
    apply Filter.eventually_all.mpr
    intro i
    by_cases e : f i a = 0
    · exact Eventually.of_forall fun _ hn => (hn e).elim
    exact ((hf i).continuousAt.eventually_ne e).mono fun _ h _ => h
  filter_upwards [hr,sub] with t e st i hi
  apply of_not_not
  intro ht
  have eq := Finset.eq_of_subset_of_card_le (Finset.monotone_filter_right _ st) e.le
  have m : i ∈ Finset.univ.filter (fun j => f j t ≠ 0) :=
    Finset.mem_filter.mpr ⟨Finset.mem_univ _,ht⟩
  rw [← eq] at m
  exact (Finset.mem_filter.mp m).2 hi

end Unified.Contact
