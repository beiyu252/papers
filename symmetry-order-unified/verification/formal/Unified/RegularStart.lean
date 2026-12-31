import Unified.ProductParameter
import Unified.ClosedLoop

/-!
Choose a time where all algebraic equations hold on an ordinary open
interval and where the entire circle of the chosen radius is regular.
Nonconstancy is transported on the real interval by analytic uniqueness.
-/
noncomputable section
namespace Unified.ProductParameter

open Filter Topology Germs BranchModel LogPeriods Set

variable {a b : ℝ} {h : ℝ → ℝ} {H : G a} {U : Set ℝ}

theorem nonconstant (rep : Rep H (fun t => (h t : ℂ))) (ht : Transcendental ℂ H)
    (ha : AnalyticAt ℝ h a) (r : ℝ) : ∀ᶠ t in 𝓝[>] a, h t ≠ r := by
  rcases ha.eventually_eq_or_eventually_ne (analyticAt_const (v := r)) with e|e
  · have eq : H = algebraMap ℂ (G a) (r : ℂ) := by
      apply (rep_iff rep (const_rep a _)).mpr
      filter_upwards [e.filter_mono nhdsWithin_le_nhds] with t et
      exact congrArg Complex.ofReal et
    exact (ht (eq.symm ▸ isAlgebraic_algebraMap (r : ℂ))).elim
  exact e.filter_mono (nhdsGT_le_nhdsNE a)

theorem avoid (rep : Rep H (fun t => (h t : ℂ))) (ht : Transcendental ℂ H)
    (ha : AnalyticAt ℝ h a) {p : ℝ → Prop} (hp : ∀ᶠ r in cofinite, p r) :
    ∀ᶠ t in 𝓝[>] a, p (h t) := by
  have e : ∀ᶠ t in 𝓝[>] a, ∀ r ∈ {r | ¬ p r}, h t ≠ r :=
    (eventually_all_finite (eventually_cofinite.mp hp)).mpr fun r _ => nonconstant rep ht ha r
  exact e.mono fun t et => by_contra fun hn => et (h t) hn rfl

theorem ordinary {p : ℝ → Prop} (he : ∀ᶠ t in 𝓝[>] a, p t) :
    ∃ b, ∀ᶠ t in 𝓝 b, p t := by
  obtain ⟨d,hd,hp⟩ := (nhdsGT_basis a).eventually_iff.mp he
  obtain ⟨b,hb⟩ := exists_between hd
  exact ⟨b, mem_of_superset (isOpen_Ioo.mem_nhds hb) hp⟩

theorem travel {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] {f : ℝ → E} {c : E}
    (ho : IsOpen U) (hc : IsPreconnected U) (ha : a ∈ U) (hb : b ∈ U)
    (hf : AnalyticOnNhd ℝ f U) (he : ∀ᶠ t in 𝓝 b, f t = c) :
    ∀ᶠ t in 𝓝 a, f t = c := by
  have e := hf.eqOn_of_preconnected_of_eventuallyEq (analyticOnNhd_const (v := c)) hc hb he
  exact (eventually_mem_set.mpr (ho.mem_nhds ha)).mono fun _ ht => e ht

theorem accumulate (rep : Rep H (fun t => (h t : ℂ))) (ht : Transcendental ℂ H)
    (ho : IsOpen U) (hc : IsPreconnected U) (ha : a ∈ U) (hb : b ∈ U)
    (hh : AnalyticOnNhd ℝ h U) :
    Tendsto (fun t => (h t : ℂ)) (𝓝[≠] b) (𝓝[≠] (h b : ℂ)) := by
  apply tendsto_nhdsWithin_iff.mpr
  refine ⟨(complex_analytic (hh b hb)).continuousAt.continuousWithinAt,?_⟩
  rcases (hh b hb).eventually_eq_or_eventually_ne (analyticAt_const (v := h b)) with e|e
  · have n := nonconstant rep ht (hh a ha) (h b)
    obtain ⟨_,hn,he⟩ := (n.and ((travel ho hc ha hb hh e).filter_mono nhdsWithin_le_nhds)).exists
    exact (hn he).elim
  exact e.mono fun t et => fun h' => et (Complex.ofReal_injective h')

theorem extend {g : ℝ → ℂ} {p q : ℂ → ℂ}
    (ht : Tendsto g (𝓝[≠] b) (𝓝[≠] g b)) (hp : AnalyticAt ℂ p (g b))
    (hq : AnalyticAt ℂ q (g b)) (he : ∀ᶠ t in 𝓝 b, p (g t) = q (g t)) :
    ∀ᶠ z in 𝓝 (g b), p z = q z :=
  (hp.frequently_eq_iff_eventually_eq hq).mp
    (ht.frequently ((he.filter_mono nhdsWithin_le_nhds).frequently))

end Unified.ProductParameter
