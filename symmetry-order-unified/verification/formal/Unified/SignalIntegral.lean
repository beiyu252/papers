import Unified.SignalBounds

/-! Integration of the upper and lower certificates in nats. -/
noncomputable section
namespace Unified.Cosmos
open Set MeasureTheory
open scoped ENNReal

theorem log_upper :
    (∫⁻ t in Ioo (0:ℝ) 1, ENNReal.ofReal ((3+t)⁻¹)) = ENNReal.ofReal (Real.log (4/3)) := by
  have h (x : ℝ) (hx : x ∈ uIcc (0:ℝ) 1) : 0 < 3+x := by
    rw [uIcc_of_le zero_le_one] at hx
    linarith [hx.1]
  have c : ContinuousOn (fun x : ℝ => (3+x)⁻¹) (uIcc 0 1) :=
    (continuousOn_const.add continuousOn_id).inv₀ (fun x hx => (h x hx).ne')
  have g := c.integrableOn_compact isCompact_uIcc (μ := volume)
  have e : (∫ x in (0:ℝ)..1, (3+x)⁻¹) = Real.log (3+1) - Real.log (3+0) := by
    apply intervalIntegral.integral_eq_sub_of_hasDerivAt (f := fun x : ℝ => Real.log (3+x))
      _ c.intervalIntegrable
    intro x hx
    simpa [one_div] using ((hasDerivAt_id' x).const_add 3).log (h x hx).ne'
  rw [uIcc_of_le zero_le_one] at g
  rw [intervalIntegral.integral_of_le zero_le_one,integral_Ioc_eq_integral_Ioo] at e
  rw [Real.log_div (by norm_num) (by norm_num)]
  norm_num at e
  rw [← e,ofReal_integral_eq_lintegral_ofReal (g.mono_set Ioo_subset_Icc_self)]
  filter_upwards [ae_restrict_mem (μ := volume) (measurableSet_Ioo (a := (0:ℝ)) (b := 1))] with t ht
  exact inv_nonneg.mpr (by linarith [ht.1])

theorem integral_lower (c : ℝ) (hc : 0 ≤ c) :
    (∫⁻ t in Ioo (0:ℝ) 1, ENNReal.ofReal ((1-t)*c)) = ENNReal.ofReal (c/2) := by
  have g : Continuous (fun x : ℝ => (1-x)*c) := by fun_prop
  have e : (∫ x in (0:ℝ)..1, (1-x)*c) = c/2 := by
    have der (x : ℝ) : HasDerivAt (fun z : ℝ => (z-z^2/2)*c) ((1-x)*c) x := by
      convert ((hasDerivAt_id' x).sub (((hasDerivAt_id' x).pow 2).div_const 2)).mul_const c using 1
      ring
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _ => der x) (g.intervalIntegrable _ _)]
    norm_num
    ring
  rw [intervalIntegral.integral_of_le zero_le_one,integral_Ioc_eq_integral_Ioo] at e
  rw [← e,ofReal_integral_eq_lintegral_ofReal (g.integrableOn_Icc.mono_set Ioo_subset_Icc_self)]
  filter_upwards [ae_restrict_mem (μ := volume) (measurableSet_Ioo (a := (0:ℝ)) (b := 1))] with t ht
  exact mul_nonneg (sub_nonneg.mpr ht.2.le) hc

theorem between {X : Type*} {E : Errors X} {S : Set X} (ok : Calibrated E S)
    {c : ℝ} (hc : 0 ≤ c)
    (bounds : ∀ t ∈ Ioo (0:ℝ) 1, t*(1-t)*c ≤ profile E S t ∧ profile E S t ≤ t/(3+t)) :
    ENNReal.ofReal (c/2) ≤ kosaki E S ∧ kosaki E S ≤ ENNReal.ofReal (Real.log (4/3)) := by
  rw [kosaki_identity ok,← integral_lower c hc,← log_upper,total]
  constructor
  · refine lintegral_mono_ae ?_
    filter_upwards [ae_restrict_mem (μ := volume) (measurableSet_Ioo (a := (0:ℝ)) (b := 1))] with t ht
    apply ENNReal.ofReal_le_ofReal
    rw [le_div_iff₀ ht.1,mul_comm _ t,← mul_assoc]
    exact (bounds t ht).1
  · refine lintegral_mono_ae ?_
    filter_upwards [ae_restrict_mem (μ := volume) (measurableSet_Ioo (a := (0:ℝ)) (b := 1))] with t ht
    apply ENNReal.ofReal_le_ofReal
    rw [div_le_iff₀ ht.1,mul_comm,← div_eq_mul_inv]
    exact (bounds t ht).2

end Unified.Cosmos
