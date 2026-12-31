import Unified.LogSingularGerm
import Unified.GermLogarithm

/-!
At a possible loss of rank, separate the analytic term and the coefficient
of log |t-a|. All contributions to that coefficient have the same sign
on nonnegative samples, so a moving zero cannot be cancelled by another.
-/
noncomputable section
namespace Unified.Splitting

open Filter Topology Finset

variable {a : ℝ}

theorem log_term {f : ℝ → ℝ} (h : AnalyticAt ℝ f a) :
    ∃ A B : ℝ → ℝ, AnalyticAt ℝ A a ∧ AnalyticAt ℝ B a ∧
      ∀ᶠ t in 𝓝[≠] a, f t * Real.log (f t) = A t + B t * Real.log (t-a) ∧
        (0 ≤ f t → 0 ≤ B t) ∧ (f a = 0 → B t = 0 → f t = 0) := by
  by_cases z : ∀ᶠ t in 𝓝 a, f t = 0
  · refine ⟨fun _ => 0,fun _ => 0,analyticAt_const,analyticAt_const,?_⟩
    filter_upwards [z.filter_mono nhdsWithin_le_nhds] with t ht
    simp [ht]
  obtain ⟨n,g,hg,ga,e⟩ := h.exists_eventuallyEq_pow_smul_nonzero_iff.mpr z
  have hn (fa : f a = 0) : (n:ℝ) ≠ 0 := by
    apply Nat.cast_ne_zero.mpr
    intro eq
    have v := e.self_of_nhds
    rw [eq,pow_zero,one_smul,fa] at v
    exact ga v.symm
  refine ⟨fun t => f t * Real.log (g t),fun t => (n:ℝ) * f t,
    h.fun_mul (Germs.log_analytic hg ga),analyticAt_const.fun_mul h,?_⟩
  filter_upwards [e.filter_mono nhdsWithin_le_nhds,
    (hg.continuousAt.eventually_ne ga).filter_mono nhdsWithin_le_nhds,self_mem_nhdsWithin]
    with t ht nt ha
  have eq : Real.log (f t) = (n:ℝ) * Real.log (t-a) + Real.log (g t) := by
    rw [ht,smul_eq_mul,Real.log_mul (pow_ne_zero _ (sub_ne_zero.mpr ha)) nt,Real.log_pow]
  refine ⟨by rw [eq]; ring,fun nn => mul_nonneg (Nat.cast_nonneg _) nn,?_⟩
  exact fun fa z' => (mul_eq_zero.mp z').resolve_left (hn fa)

variable {I : Type} [Fintype I] {f : I → ℝ → ℝ}

theorem fixed_zeros (hf : ∀ i, AnalyticAt ℝ (f i) a) {c : ℝ}
    (he : ∃ᶠ t in 𝓝[≠] a, (∀ i, 0 ≤ f i t) ∧ ∑ i, f i t * Real.log (f i t) = c) :
    ∃ᶠ t in 𝓝[≠] a, (∀ i, f i a = 0 → f i t = 0) ∧
      ∑ i, f i t * Real.log (f i t) = c := by
  choose A B ha hb e using fun i => log_term (hf i)
  have sum : ∃ᶠ t in 𝓝[≠] a, c - ∑ i, A i t = (∑ i, B i t) * Real.log (t-a) := by
    apply (he.and_eventually (Filter.eventually_all.mpr e)).mono
    rintro t ⟨⟨_,ec⟩,et⟩
    rw [← ec,sum_mul,sub_eq_iff_eq_add']
    exact (sum_congr rfl fun i _ => (et i).1).trans sum_add_distrib
  have z := (log_coefficients (analyticAt_const.fun_sub (univ.analyticAt_fun_sum (fun i _ => ha i)))
    (univ.analyticAt_fun_sum (fun i _ => hb i)) sum).2
  apply ((he.and_eventually (Filter.eventually_all.mpr e)).and_eventually
    (z.filter_mono nhdsWithin_le_nhds)).mono
  rintro t ⟨⟨⟨nn,ec⟩,et⟩,zt⟩
  refine ⟨fun i hi => (et i).2.2 hi ?_,ec⟩
  exact (sum_eq_zero_iff_of_nonneg (fun j _ => (et j).2.1 (nn j))).mp zt i (mem_univ _)

end Unified.Splitting
