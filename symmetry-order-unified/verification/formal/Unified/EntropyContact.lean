import Unified.RankEntropy
import Unified.ZeroBranches

/-!
Analyticity of a prescribed reading, even at changes of rank.
Nonnegativity is required only at accumulating sample times.
-/
noncomputable section
namespace Unified.Contact

open Filter Topology Finset Splitting SpectralChart

variable {I : Type} [Fintype I] {a : ℝ} {f : I → ℝ → ℝ} {C : ℝ → ℝ}

def Fit (f : I → ℝ → ℝ) (C : ℝ → ℝ) (t : ℝ) : Prop :=
  (∀ i, 0 ≤ f i t) ∧ ∑ i, f i t * Real.log (f i t) = C t

theorem vanished (hf : ∀ i, AnalyticAt ℝ (f i) a) (hc : AnalyticAt ℝ C a)
    (he : ∃ᶠ t in 𝓝[≠] a, Fit f C t) :
    ∀ i, f i a = 0 → ∀ᶠ t in 𝓝 a, f i t = 0 := by
  choose A B ha hb e using fun i => log_term (hf i)
  have sum : ∃ᶠ t in 𝓝[≠] a, C t - ∑ i, A i t = (∑ i, B i t) * Real.log (t-a) := by
    apply (he.and_eventually (Filter.eventually_all.mpr e)).mono
    rintro t ⟨⟨_,ec⟩,et⟩
    rw [← ec,sum_mul,sub_eq_iff_eq_add']
    exact (sum_congr rfl fun i _ => (et i).1).trans sum_add_distrib
  have z := (log_coefficients (hc.fun_sub (univ.analyticAt_fun_sum (fun i _ => ha i)))
    (univ.analyticAt_fun_sum (fun i _ => hb i)) sum).2
  intro i hi
  apply ((hf i).frequently_eq_iff_eventually_eq analyticAt_const).mp
  apply ((he.and_eventually (Filter.eventually_all.mpr e)).and_eventually
    (z.filter_mono nhdsWithin_le_nhds)).mono
  rintro t ⟨⟨⟨nn,_⟩,et⟩,zt⟩
  exact (et i).2.2 hi ((sum_eq_zero_iff_of_nonneg
    (fun j _ => (et j).2.1 (nn j))).mp zt i (mem_univ _))

theorem pattern (hf : ∀ i, AnalyticAt ℝ (f i) a) (hc : AnalyticAt ℝ C a)
    (he : ∃ᶠ t in 𝓝[≠] a, Fit f C t) :
    ∀ᶠ t in 𝓝 a, ∀ i, (f i a = 0 ∧ f i t = 0) ∨ (0 < f i a ∧ 0 < f i t) := by
  apply Filter.eventually_all.mpr
  intro i
  have nn := ge_of_tendsto_of_frequently (hf i).continuousAt.tendsto
    ((he.filter_mono nhdsWithin_le_nhds).mono (fun _ h => h.1 i))
  rcases nn.eq_or_lt with e|p
  · exact (vanished hf hc he i e.symm).mono fun _ h => .inl ⟨e.symm,h⟩
  · exact ((hf i).continuousAt.eventually (lt_mem_nhds p)).mono fun _ h => .inr ⟨p,h⟩

theorem analytic_sum (hf : ∀ i, AnalyticAt ℝ (f i) a) (hc : AnalyticAt ℝ C a)
    (he : ∃ᶠ t in 𝓝[≠] a, Fit f C t) :
    AnalyticAt ℝ (fun t => ∑ i, f i t * Real.log (f i t)) a := by
  apply univ.analyticAt_fun_sum
  intro i _
  by_cases z : f i a = 0
  · apply (analyticAt_const (v := (0:ℝ))).congr
    filter_upwards [vanished hf hc he i z] with t ht
    simp [ht]
  exact (hf i).fun_mul (Germs.log_analytic (hf i) z)

theorem neighborhood (hf : ∀ i, AnalyticAt ℝ (f i) a) (hc : AnalyticAt ℝ C a)
    (he : ∃ᶠ t in 𝓝[≠] a, Fit f C t) :
    ∀ᶠ t in 𝓝 a, Fit f C t := by
  have eq := ((analytic_sum hf hc he).frequently_eq_iff_eventually_eq hc).mp
    (he.mono fun _ h => h.2)
  filter_upwards [pattern hf hc he,eq] with t ht et
  refine ⟨fun i => ?_,et⟩
  rcases ht i with h|h
  · exact h.2.ge
  · exact h.2.le

end Unified.Contact
