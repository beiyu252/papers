import Unified.JointCriterion

/-! An analytic minorant and an analytical criterion for exact
zeros of two nonnegative error envelopes. -/
noncomputable section
namespace Unified.Nearby

open Set Filter Topology Matrix SymmetryOrderLaw Contact Tolerance
open scoped ComplexOrder Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]
  {L : Mat I →ₗ[ℝ] Mat I} {A : ℝ → Mat I} {X Y : Mat I}
  {a c δ : ℝ} {f g ε : ℝ → ℝ} {J S : Set ℝ}

open Sampling Window Realization

variable {η : ℝ → ℝ}

theorem dominated (s : SmallAt S ε a) (an : ∀ t, AnalyticAt ℝ f t)
    (le : ∀ t ∈ S, |f t| ≤ ε t) : ∀ t, f t = 0 := by
  have z : ∀ᶠ t in 𝓝 a, f t = 0 := by
    by_contra n
    obtain ⟨m,h⟩ := minimum_power (an a) n
    obtain ⟨t,⟨ht,l⟩,u⟩ := ((s m).and_eventually h).exists
    exact u.not_ge ((le _ ht).trans l)
  have h : AnalyticOnNhd ℝ f univ := fun t _ => an t
  have e := h.eqOn_of_preconnected_of_frequently_eq (analyticOnNhd_const (v := 0))
    isPreconnected_univ (mem_univ a) (z.filter_mono nhdsWithin_le_nhds).frequently
  exact fun t => e (mem_univ t)

theorem power_fails {b K : ℝ} (p : 0 < K) (m : ℕ)
    (le : ∀ t ∈ S, K * |t-b|^m ≤ ε t) : ¬ ∃ a, SmallAt S ε a := by
  rintro ⟨_,s⟩
  have h := dominated (f := fun t => K*(t-b)^m) s
    (fun t => analyticAt_const.fun_mul ((analyticAt_id.fun_sub analyticAt_const).pow _))
    (fun t ht => by rw [abs_mul,abs_of_pos p,abs_pow]; exact le t ht)
  have k := h (1+b)
  simp [p.ne'] at k

theorem analytic_zeros (bd : Bornology.IsBounded S) (p : ∀ t ∈ S, 0 ≤ η t)
    (q : ∀ t ∈ S, 0 ≤ ε t) (an : ∀ a ∈ closure S, AnalyticAt ℝ η a)
    (bn : ∀ a ∈ closure S, AnalyticAt ℝ ε a) :
    (∃ a, SmallAt S (joint η ε) a) ↔ {t | t ∈ S ∧ η t = 0 ∧ ε t = 0}.Infinite := by
  let T := {t | t ∈ S ∧ η t = 0 ∧ ε t = 0}
  constructor
  · rintro ⟨a,s⟩ h
    have ha := mem_closure_iff_frequently.mpr
      (s.accumulates.filter_mono nhdsWithin_le_nhds)
    have both : SmallAt S (fun t => η t + ε t) a := by
      intro n
      apply ((scaled s (K := 2) (by norm_num)) n).mono
      rintro t ⟨m,e⟩
      refine ⟨m,le_trans ?_ e⟩
      change η t + ε t ≤ 2 * max (η t) (ε t)
      rw [two_mul]
      exact add_le_add (le_max_left _ _) (le_max_right _ _)
    have w := (analytic_tolerance ((an a ha).fun_add (bn a ha))
      (fun t ht => add_nonneg (p t ht) (q t ht))).mp both
    have out : (T \ {a})ᶜ ∈ 𝓝 a :=
      (h.diff.isClosed.isOpen_compl).mem_nhds (fun u => u.2 rfl)
    obtain ⟨t,⟨m,e⟩,nt,exc⟩ := (w.and_eventually
      (show ∀ᶠ t in 𝓝[≠] a, t ≠ a ∧ t ∈ (T \ {a})ᶜ from by
        filter_upwards [self_mem_nhdsWithin,mem_nhdsWithin_of_mem_nhds out] with t v l
        exact ⟨v,l⟩)).exists
    have z := (add_eq_zero_iff_of_nonneg (p t m) (q t m)).mp e
    exact exc ⟨⟨m,z⟩,nt⟩
  intro inf
  obtain ⟨a,u⟩ := bounded_samples (s := T) (bd.subset (fun _ h => h.1)) inf
  refine ⟨a,fun n => u.mono fun t h => ⟨h.1,?_⟩⟩
  rw [joint,h.2.1,h.2.2,max_self]
  exact pow_nonneg (abs_nonneg _) _

end Unified.Nearby
