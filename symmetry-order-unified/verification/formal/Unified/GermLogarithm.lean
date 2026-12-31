import Unified.GermDerivative
import Unified.FisherIdentity
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

/-!
The constants of the time derivation and the actual logarithms used by
entropy. Positivity at the center suffices for a real branch on a small
interval. No logarithm is evaluated at a moving zero.
-/
noncomputable section
namespace Unified.Germs

open Filter Topology Set

variable {a : ℝ} {f : ℝ → ℝ}

theorem interval_constant {g : ℝ → ℂ} (hg : ∀ᶠ t in 𝓝[>] a, HasDerivAt g 0 t) :
    ∃ c : ℂ, g =ᶠ[𝓝[>] a] (fun _ => c) := by
  obtain ⟨b,hb,hd⟩ := (nhdsGT_basis a).eventually_iff.mp hg
  obtain ⟨u,hu⟩ := exists_between hb
  refine ⟨g u, ?_⟩
  filter_upwards [Ioo_mem_nhdsGT hb] with t ht
  refine (convex_Ioo a b).is_const_of_fderivWithin_eq_zero (𝕜 := ℝ) (f := g)
    (fun _ h => (hd h).differentiableAt.differentiableWithinAt) ?_ ht hu
  intro s hs
  rw [fderivWithin_of_isOpen isOpen_Ioo hs, (hd hs).hasFDerivAt.fderiv]
  apply ContinuousLinearMap.ext
  intro z
  simp

theorem constants (a : ℝ) : Directions.Constants ℂ (time a) := by
  refine ⟨fun c => rate_unique (time_rate _) (rate_const a c), ?_⟩
  intro x hx
  have H := time_rate x
  rw [hx] at H
  obtain ⟨p,q,hp,hq,hd⟩ := H
  have eq := (rep_iff hq (zero_rep a)).mp rfl
  obtain ⟨c,hc⟩ := interval_constant (g := p) (a := a)
    ((hd.and eq).mono (fun t h => (show q t = 0 from h.2) ▸ h.1))
  exact ⟨c,(rep_iff (const_rep a c) hp).mpr hc.symm⟩

theorem complex_analytic (hf : AnalyticAt ℝ f a) :
    AnalyticAt ℝ (fun t => (f t : ℂ)) a :=
  (Complex.ofRealCLM.analyticAt _).comp hf

theorem log_analytic (hf : AnalyticAt ℝ f a) (hn : f a ≠ 0) :
    AnalyticAt ℝ (fun t => Real.log (f t)) a := (hf.contDiffAt.log hn).analyticAt

def realGerm (hf : AnalyticAt ℝ f a) : G a := analytic (complex_analytic hf)

theorem value (hf : AnalyticAt ℝ f a) :
    Rep (realGerm hf) (fun t => (f t : ℂ)) := rfl

theorem velocity (hf : AnalyticAt ℝ f a) :
    Rep (time a (realGerm hf)) (fun t => ((deriv f t : ℝ) : ℂ)) := by
  have h : time a (realGerm hf) = realGerm hf.deriv := by
    refine time_eq (value hf) (value hf.deriv) ?_
    filter_upwards [hf.eventually_analyticAt.filter_mono nhdsWithin_le_nhds] with t ht
    exact ht.differentiableAt.hasDerivAt.ofReal_comp
  rw [h]
  exact value _

theorem log_rate (hf : AnalyticAt ℝ f a) (hn : f a ≠ 0) :
    time a (realGerm (log_analytic hf hn)) = time a (realGerm hf) / realGerm hf := by
  refine time_eq (value _) (div_rep (velocity hf) (value hf)) ?_
  filter_upwards [hf.eventually_analyticAt.filter_mono nhdsWithin_le_nhds,
    (hf.continuousAt.eventually_ne hn).filter_mono nhdsWithin_le_nhds] with t ht h
  rw [← Complex.ofReal_div]
  exact (ht.differentiableAt.hasDerivAt.log h).ofReal_comp

theorem constant_germ (hf : AnalyticAt ℝ f a) (hz : time a (realGerm hf) = 0) :
    f =ᶠ[𝓝 a] (fun _ => f a) := by
  obtain ⟨c,hc⟩ := (constants a).2 _ hz
  have he := local_identity (complex_analytic hf) (analyticAt_const (v := c)) hc.symm
  filter_upwards [he] with t ht
  exact Complex.ofReal_injective (ht.trans he.eq_of_nhds.symm)

end Unified.Germs
