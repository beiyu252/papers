import Unified.RankContact

/-! Characterization on an analytic matrix curve, without assuming
a linear differential equation or a spectral gap uniform in time. -/
noncomputable section
namespace Unified.Contact

open Set Filter Topology Matrix SymmetryOrderLaw Splitting
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I] {A : ℝ → Mat I}
  {a : ℝ} {c : ℝ → ℝ} {f : I → ℝ → ℝ}

theorem analytic_of_rank (ha : ∀ t, AnalyticAt ℝ A t) (v : ∀ t, State (A t))
    (hr : ∀ᶠ t in 𝓝 a, (A t).rank = (A a).rank) :
    AnalyticAt ℝ (fun t => entropyRead _ (v t)) a := by
  let hh := fun t => (v t).1.1
  obtain ⟨g,hg,p⟩ := analytic_splitting (TimeContinuation.moments hh ha) a
  have slots := fixed_slots hg (show ∀ᶠ t in 𝓝 a, _ from by
    filter_upwards [p,hr] with t pt ht
    rw [← rank_slots (hh t) pt,← rank_slots (hh a) p.self_of_nhds,ht])
  have sum : AnalyticAt ℝ (fun t => ∑ i, g i t * Real.log (g i t)) a := by
    apply Finset.univ.analyticAt_fun_sum
    intro i _
    by_cases e : g i a = 0
    · apply (analyticAt_const (v := (0:ℝ))).congr
      filter_upwards [slots] with t st
      simp [st i e]
    exact (hg i).fun_mul (Germs.log_analytic (hg i) e)
  have u : AnalyticAt ℝ (fun t => bits (fun i => g i t)) a :=
    (analyticAt_const.fun_add sum).fun_div analyticAt_const
      (Real.log_pos (by norm_num : (1:ℝ) < 2)).ne'
  apply u.congr
  filter_upwards [p] with t ht
  change bits (fun i => g i t) = deficit (hh t).eigenvalues
  rw [← bits_deficit]
  unfold bits
  rw [show ∑ i, g i t * Real.log (g i t) =
    ∑ i, (hh t).eigenvalues i * Real.log ((hh t).eigenvalues i) from
    all_statistics ht (fun z => z * Real.log z)]

theorem analytic_iff_rank (ha : ∀ t, AnalyticAt ℝ A t) (v : ∀ t, State (A t)) :
    AnalyticAt ℝ (fun t => entropyRead _ (v t)) a ↔
      ∀ᶠ t in 𝓝 a, (A t).rank = (A a).rank :=
  ⟨fun hc => rank_near ha hc (Eventually.of_forall fun t => ⟨v t,rfl⟩).frequently,
    analytic_of_rank ha v⟩

theorem profile_iff_rank (ha : ∀ t, AnalyticAt ℝ A t) :
    (∃ c : ℝ → ℝ, (∀ t, AnalyticAt ℝ c t) ∧ Accumulates {t | Reading (A t) (c t)}) ↔
      (∀ t, State (A t)) ∧ ∀ u v, (A u).rank = (A v).rank := by
  constructor
  · rintro ⟨c,hc,a,ha'⟩
    have all := profile ha hc (a := a) ha'
    have h : IsLocallyConstant (fun t => (A t).rank) :=
      (IsLocallyConstant.iff_eventually_eq _).mpr fun t =>
        rank_near ha (hc t) (Eventually.of_forall all).frequently
    exact ⟨fun t => (all t).choose, h.apply_eq_of_preconnectedSpace⟩
  · rintro ⟨v,hr⟩
    exact ⟨fun t => entropyRead _ (v t),
      fun a => analytic_of_rank ha v (Eventually.of_forall fun t => hr t a),
      0,(Eventually.of_forall fun t => ⟨v t,rfl⟩).frequently⟩

end Unified.Contact
