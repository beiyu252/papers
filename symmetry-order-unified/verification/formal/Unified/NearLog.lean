import Unified.PartialOrbit

/-! A nonzero analytic germ is bounded below by a power.
A meromorphic germ cannot approach log |t-a| with vanishing error
even on a punctured sequence. -/
noncomputable section
namespace Unified.Tolerance

open Set Filter Topology Matrix SymmetryOrderLaw Contact
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]
  {L : Mat I →ₗ[ℝ] Mat I} {A : ℝ → Mat I}
  {a c : ℝ} {f g ε : ℝ → ℝ} {J S : Set ℝ}


open Splitting

theorem minimum_power (hf : AnalyticAt ℝ f a)
    (ne : ¬ ∀ᶠ t in 𝓝 a, f t = 0) :
    ∃ n : ℕ, ∀ᶠ t in 𝓝[≠] a, |t-a| ^ n < |f t| := by
  obtain ⟨n,u,hu,ha,e⟩ := hf.exists_eventuallyEq_pow_smul_nonzero_iff.mpr ne
  have w : ∀ᶠ t in 𝓝 a, |t-a| < |u t| :=
    ((continuousAt_id.sub continuousAt_const).abs.eventually_lt hu.continuousAt.abs)
      (by simp [ha])
  refine ⟨n+1,?_⟩
  filter_upwards [w.filter_mono nhdsWithin_le_nhds,e.filter_mono nhdsWithin_le_nhds,
    self_mem_nhdsWithin] with t ht et nt
  rw [pow_succ,et,smul_eq_mul,abs_mul,abs_pow]
  exact mul_lt_mul_of_pos_left ht (pow_pos (abs_pos.mpr (sub_ne_zero.mpr nt)) _)

theorem no_near_log (h : MeromorphicAt f a)
    (e : ∃ᶠ t in 𝓝[≠] a, |f t - Real.log (t-a)| ≤ |t-a|) : False := by
  obtain ⟨u,hu,he⟩ := refine_samples e
  have ht : Tendsto (fun t => t-a) (u : Filter ℝ) (𝓝[≠] 0) := by
    refine tendsto_nhdsWithin_iff.mpr ⟨?_,?_⟩
    · simpa only [sub_self] using
        (tendsto_id.mono_left (hu.trans nhdsWithin_le_nhds)).sub_const a
    · filter_upwards [hu self_mem_nhdsWithin] with t nt
      exact sub_ne_zero.mpr nt
  have diff : Tendsto (fun t => f t - Real.log (t-a)) (u : Filter ℝ) (𝓝 0) := by
    apply tendsto_zero_iff_norm_tendsto_zero.mpr
    simp only [Real.norm_eq_abs]
    exact squeeze_zero' (Eventually.of_forall fun _ => abs_nonneg _) he
      (by simpa only [abs_zero] using (tendsto_nhds_of_tendsto_nhdsWithin ht).abs)
  let w (t : ℝ) := (t-a) * f t
  have wm : MeromorphicAt w a := (analyticAt_id.fun_sub analyticAt_const).meromorphicAt.fun_mul h
  have wt : Tendsto w (u : Filter ℝ) (𝓝 0) := by
    have tt : Tendsto (fun t => (t-a) * Real.log (t-a)) (u : Filter ℝ) (𝓝 0) := by
      simpa only [Function.comp_def,zero_mul] using
        (Real.continuous_mul_log.tendsto 0).comp (tendsto_nhds_of_tendsto_nhdsWithin ht)
    have wh := ((tendsto_nhds_of_tendsto_nhdsWithin ht).mul diff).add tt
    rw [mul_zero,zero_add] at wh
    apply wh.congr'
    filter_upwards with t
    unfold w
    ring
  obtain ⟨g,ag,eg⟩ := remove_pole hu wm wt
  have ga := tendsto_nhds_unique (ag.continuousAt.tendsto.mono_left
    (hu.trans nhdsWithin_le_nhds)) (wt.congr' (EventuallyEq.symm (f := g) (g := w) eg))
  have sl := (hasDerivAt_iff_tendsto_slope.mp ag.differentiableAt.hasDerivAt).mono_left hu
  apply not_tendsto_atBot_of_tendsto_nhds sl
  have d := diff.add_atBot (Real.tendsto_log_nhdsNE_zero.comp ht)
  apply d.congr'
  filter_upwards [eg,hu self_mem_nhdsWithin] with t et nt
  change f t - Real.log (t-a) + Real.log (t-a) = _root_.slope g a t
  rw [sub_add_cancel,slope_def_field,ga,sub_zero,et]
  unfold w
  rw [mul_div_cancel_left₀ _ (sub_ne_zero.mpr nt)]

end Unified.Tolerance
