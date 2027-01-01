import Unified.SpectralRisk
import Unified.KosakiRisk

/-! Tonelli's theorem is used on a nonnegative kernel, including singular
mass. The conclusion makes no absolute continuity or finiteness assumption. -/
noncomputable section
namespace Unified.Divergence
open Set MeasureTheory Cosmos
open scoped ENNReal

variable {X : Type*} [MeasurableSpace X] {μ : Measure X} {t : ℝ}

theorem integrable_kernel (P : Pair μ) (ht : t ∈ Ioo (0:ℝ) 1) :
    Integrable (fun x => densityKernel (P.p x) (P.q x) t) μ := by
  have mp := P.mp
  have mq := P.mq
  refine (((P.ip.const_mul (1-t)).add (P.iq.const_mul t)).const_mul t⁻¹).mono' ?_ ?_
  · apply Measurable.aestronglyMeasurable
    unfold densityKernel
    fun_prop
  · filter_upwards with x
    rw [Real.norm_eq_abs,abs_of_nonneg (kernel_positive (P.np x) (P.nq x) ht)]
    exact kernel_bound (P.np x) (P.nq x) ht

theorem kernel_profile (P : Pair μ) (ht : t ∈ Ioo (0:ℝ) 1) :
    profile (costs P) (rules X) t / t = ∫ x, densityKernel (P.p x) (P.q x) t ∂μ := by
  have eq (x : X) := (scalar_min (P.np x) (P.nq x) ht).1
  have hi : Integrable (fun x => (1-t) * P.p x + t * P.q x) μ := (P.ip.const_mul (1-t)).add (P.iq.const_mul t)
  have hj := (integrable_kernel P ht).const_mul t
  rw [profile,bayes_formula P ht,integral_congr_ae (ae_of_all μ eq),integral_const_mul,
    integral_sub hi hj,integral_add (P.ip.const_mul (1-t)) (P.iq.const_mul t)]
  simp only [integral_const_mul,P.onep,P.oneq]
  field_simp [(normalizer ht).ne',ht.1.ne',(sub_pos.mpr ht.2).ne']
  ring

theorem kernel_tonelli (P : Pair μ) [SFinite μ] :
    (∫⁻ t in Ioo (0:ℝ) 1, ∫⁻ x, ENNReal.ofReal (densityKernel (P.p x) (P.q x) t) ∂μ) =
      ∫⁻ x, divergenceTerm (P.p x) (P.q x) ∂μ := by
  have mp := P.mp
  have mq := P.mq
  rw [lintegral_lintegral_swap]
  · exact lintegral_congr fun x => integrate_kernel (P.np x) (P.nq x)
  · apply Measurable.aemeasurable
    simp only [densityKernel]
    fun_prop

theorem spectral_entropy (P : Pair μ) [SFinite μ] :
    kosaki (costs P) (rules X) = ∫⁻ x, divergenceTerm (P.p x) (P.q x) ∂μ := by
  rw [kosaki_identity (constants P), ← kernel_tonelli P]
  apply setLIntegral_congr_fun measurableSet_Ioo
  intro t ht
  dsimp only
  rw [kernel_profile P ht]
  exact ofReal_integral_eq_lintegral_ofReal (integrable_kernel P ht)
    (ae_of_all μ fun x => kernel_positive (P.np x) (P.nq x) ht)

end Unified.Divergence
