import Unified.SampleChart
import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog
import Mathlib.Analysis.Calculus.Deriv.Slope

/-!
A meromorphic function cannot agree with log |t-a| on a set accumulating
at a. Multiplication by t-a would yield a removable zero with unbounded
difference quotients. The real log in Lean equals the log of the absolute
value at every nonzero argument.
-/
noncomputable section
namespace Unified.Splitting

open Filter Topology

variable {a : ℝ}

theorem log_obstruction {f : ℝ → ℝ} (h : MeromorphicAt f a)
    (e : ∃ᶠ t in 𝓝[≠] a, f t = Real.log (t-a)) : False := by
  obtain ⟨u,hu,he⟩ := refine_samples e
  have ht : Tendsto (fun t => t-a) (u : Filter ℝ) (𝓝[≠] 0) := by
    refine tendsto_nhdsWithin_iff.mpr ⟨?_,?_⟩
    · simpa only [sub_self] using
        (tendsto_id.mono_left (hu.trans nhdsWithin_le_nhds)).sub_const a
    · filter_upwards [hu self_mem_nhdsWithin] with t nt
      exact sub_ne_zero.mpr nt
  let w (t : ℝ) := (t-a) * f t
  have wm : MeromorphicAt w a := (analyticAt_id.fun_sub analyticAt_const).meromorphicAt.fun_mul h
  have wt : Tendsto w (u : Filter ℝ) (𝓝 0) := by
    have tt : Tendsto (fun t => (t-a) * Real.log (t-a)) (u : Filter ℝ) (𝓝 0) := by
      simpa only [Function.comp_def,zero_mul] using
        (Real.continuous_mul_log.tendsto 0).comp (tendsto_nhds_of_tendsto_nhdsWithin ht)
    exact tt.congr' (he.mono fun _ eq => congrArg (_ * ·) eq.symm)
  obtain ⟨g,ag,eg⟩ := remove_pole hu wm wt
  have ga := tendsto_nhds_unique (ag.continuousAt.tendsto.mono_left
    (hu.trans nhdsWithin_le_nhds)) (wt.congr' (EventuallyEq.symm (f := g) (g := w) eg))
  have sl := (hasDerivAt_iff_tendsto_slope.mp ag.differentiableAt.hasDerivAt).mono_left hu
  apply not_tendsto_atBot_of_tendsto_nhds sl
  apply (Real.tendsto_log_nhdsNE_zero.comp ht).congr'
  filter_upwards [eg,he,hu self_mem_nhdsWithin] with t et ef nt
  change Real.log (t-a) = _root_.slope g a t
  rw [slope_def_field,ga,sub_zero,et]
  unfold w
  rw [ef,mul_div_cancel_left₀ _ (sub_ne_zero.mpr nt)]

theorem log_coefficients {f g : ℝ → ℝ} (hf : AnalyticAt ℝ f a) (hg : AnalyticAt ℝ g a)
    (e : ∃ᶠ t in 𝓝[≠] a, f t = g t * Real.log (t-a)) :
    (∀ᶠ t in 𝓝 a, f t = 0) ∧ ∀ᶠ t in 𝓝 a, g t = 0 := by
  rcases hg.eventually_eq_zero_or_eventually_ne_zero with z|nz
  · refine ⟨(hf.frequently_eq_iff_eventually_eq analyticAt_const).mp ?_,z⟩
    exact (e.and_eventually (z.filter_mono nhdsWithin_le_nhds)).mono fun _ h =>
      h.1.trans (by rw [h.2,zero_mul])
  · exfalso
    apply log_obstruction (hf.meromorphicAt.fun_div hg.meromorphicAt)
    exact (e.and_eventually nz).mono fun _ h => (div_eq_iff h.2).mpr (h.1.trans (mul_comm _ _))

end Unified.Splitting
