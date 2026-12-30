import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog

/-! An uncancelled logarithm cannot vanish in an analytic linear
combination, even when its coefficient has a high order zero. -/
noncomputable section
namespace Unified.Settings
open Filter Topology

theorem log_obstruction {a b : ℝ → ℝ} (ha : AnalyticAt ℝ a 0)
    (hb : AnalyticAt ℝ b 0) (hna : ¬∀ᶠ x in 𝓝 (0:ℝ), a x = 0) :
    ¬∀ᶠ x in 𝓝[>] (0:ℝ), a x * Real.log x = b x := by
  intro he
  obtain ⟨n,A,hA,A0,fa⟩ := ha.exists_eventuallyEq_pow_smul_nonzero_iff.mpr hna
  have small : ∀ᶠ x in 𝓝[>] (0:ℝ), x < 1 :=
    (gt_mem_nhds (by norm_num : (0:ℝ)<1)).filter_mono nhdsWithin_le_nhds
  have pos : ∀ᶠ x in 𝓝[>] (0:ℝ), 0 < x := self_mem_nhdsWithin
  have ne : ∀ᶠ x in 𝓝[>] (0:ℝ), A x ≠ 0 :=
    (hA.continuousAt.eventually_ne A0).filter_mono nhdsWithin_le_nhds
  have eq : ∀ᶠ x in 𝓝[>] (0:ℝ), x^n * A x * Real.log x = b x := by
    filter_upwards [he,fa.filter_mono nhdsWithin_le_nhds] with x h f
    simpa only [f,sub_zero,smul_eq_mul] using h
  have hn : ¬∀ᶠ x in 𝓝 (0:ℝ), b x = 0 := by
    intro z
    obtain ⟨x,hx,h1,h2,h3,h4⟩ := (pos.and (small.and (ne.and
      (eq.and (z.filter_mono nhdsWithin_le_nhds))))).exists
    exact (mul_ne_zero (mul_ne_zero (pow_ne_zero n hx.ne') h2)
      (Real.log_neg hx h1).ne) (h3.trans h4)
  obtain ⟨m,B,hB,B0,fb⟩ := hb.exists_eventuallyEq_pow_smul_nonzero_iff.mpr hn
  have e : ∀ᶠ x in 𝓝[>] (0:ℝ), x^n*A x*Real.log x = x^m*B x := by
    filter_upwards [eq,fb.filter_mono nhdsWithin_le_nhds] with x h f
    simpa only [f,sub_zero,smul_eq_mul] using h
  rcases le_or_gt n m with h|h
  · have t : ContinuousAt (fun x => x^(m-n)*B x/A x) (0:ℝ) :=
      ((continuousAt_id.pow _).mul hB.continuousAt).div hA.continuousAt A0
    apply not_tendsto_nhds_of_tendsto_atBot Real.tendsto_log_nhdsGT_zero _
    apply (t.tendsto.mono_left nhdsWithin_le_nhds).congr'
    filter_upwards [e,pos,ne] with x hx xp xa
    rw [div_eq_iff xa]
    apply mul_left_cancel₀ (pow_ne_zero n xp.ne')
    rw [← mul_assoc,← pow_add,Nat.add_sub_of_le h,← hx]
    ring
  · have t : ContinuousAt (fun x => x^(n-m-1)*A x*(x*Real.log x)) (0:ℝ) :=
      ((continuousAt_id.pow _).mul hA.continuousAt).mul Real.continuous_mul_log.continuousAt
    have same : (fun x => x^(n-m-1)*A x*(x*Real.log x)) =ᶠ[𝓝[>] (0:ℝ)] B := by
      filter_upwards [e,pos] with x hx xp
      apply mul_left_cancel₀ (pow_ne_zero m xp.ne')
      rw [← hx]
      calc
        _ = (x^m * x^(n-m-1) * x) * A x * Real.log x := by ring
        _ = _ := by rw [← pow_add,← pow_succ,show m+(n-m-1)+1=n by omega]
    have hz := tendsto_nhds_unique ((t.tendsto.mono_left nhdsWithin_le_nhds).congr' same)
      (hB.continuousAt.tendsto.mono_left nhdsWithin_le_nhds)
    exact B0 (by simpa using hz.symm)

end Unified.Settings
