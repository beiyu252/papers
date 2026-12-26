import SymmetryOrder.Gravity.Volume
import Mathlib.MeasureTheory.Integral.Layercake

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial.Detector

/-! # Superlevel volumes, the integral identity of §15.2, and its two lower estimates -/

open Real

def slope (z t : ℝ) := 2*z*t/(1+t^2)^2

lemma slope_cont (z : ℝ) : Continuous (slope z) := by
  unfold slope
  exact (continuous_const.mul continuous_id).div
    ((continuous_const.add (continuous_id.pow 2)).pow 2) (fun t => by positivity)

lemma slope_int (z x : ℝ) : (∫ t in (0:ℝ)..x, slope z t) = z*phi x := by
  have hd (t : ℝ) : HasDerivAt (fun y => z*phi y) (slope z t) t := by
    have hp := (hasDerivAt_id' t).pow 2
    apply ((hp.div (hp.const_add 1) (by simp only [Pi.pow_apply]; positivity)).const_mul z).congr_deriv
    simp only [Nat.cast_ofNat,Nat.reduceSub,pow_one,slope,Pi.pow_apply]
    ring
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt
    (fun y _ => hd y) ((slope_cont z).intervalIntegrable _ _)]
  simp [phi]

variable {X : Type*} [MeasurableSpace X] (μ : Measure X)

def V (a : X → ℝ) (b : ℝ) := μ {x | b < a x}
def layer (a : X → ℝ) (z : ℝ) :=
  ∫⁻ x, ENNReal.ofReal (z*phi (a x/z)) ∂μ

theorem rescale (a : X → ℝ) {s : ℝ} (hs : 0 < s) :
    ENNReal.ofReal s * reading μ phi a s = layer μ a (1/s^2) := by
  rw [reading,layer,← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  apply lintegral_congr
  intro x
  rw [← ENNReal.ofReal_mul hs.le,one_div,div_inv_eq_mul,mul_comm (a x)]
  congr 1
  field_simp

variable {a : X → ℝ}

theorem layer_cake (hm : Measurable a) (ha : ∀ x, 0 ≤ a x) {z : ℝ} (hz : 0 < z) :
    layer μ a z = ∫⁻ t in Ioi (0:ℝ), ENNReal.ofReal (2*z*t/(1+t^2)^2) * V μ a (z*t) := by
  have hnn : 0 ≤ᵐ[μ] (fun x => a x / z) :=
    Eventually.of_forall fun x => div_nonneg (ha x) hz.le
  have hpos : ∀ᵐ t ∂volume.restrict (Ioi (0:ℝ)), 0 ≤ slope z t := by
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with t ht
    have h : 0 < t := ht
    unfold slope
    positivity
  have h := lintegral_comp_eq_lintegral_meas_lt_mul μ hnn (hm.div_const z).aemeasurable
    (fun t _ => (slope_cont z).intervalIntegrable 0 t) hpos
  simp only [slope_int] at h
  unfold layer
  rw [h]
  refine lintegral_congr fun t => ?_
  rw [mul_comm]
  have he : {x | t < a x/z} = {x | z*t < a x} := by
    ext x
    simp only [mem_setOf_eq,lt_div_iff₀ hz,mul_comm t z]
  rw [he]
  rfl

lemma threshold_lower (hm : Measurable a) {z : ℝ} (hz : 0 < z) :
    ENNReal.ofReal (z/2) * V μ a z ≤ layer μ a z := by
  have he : MeasurableSet {x | z < a x} := measurableSet_lt measurable_const hm
  rw [V,← lintegral_indicator_const he]
  apply lintegral_mono
  intro x
  by_cases h : z < a x
  · rw [Set.indicator_of_mem (show x ∈ {x | z < a x} from h)]
    apply ENNReal.ofReal_le_ofReal
    have h1 := phi_mono (x := (1:ℝ)) zero_le_one (one_le_div hz |>.mpr h.le)
    rw [show phi 1 = 1/2 by norm_num [phi]] at h1
    simpa [div_eq_mul_inv] using mul_le_mul_of_nonneg_left h1 hz.le
  · rw [Set.indicator_of_notMem (show x ∉ {x | z < a x} from h)]
    exact zero_le _

lemma high_values (hm : Measurable a) {b : ℝ} (hb : 0 < b) :
    ENNReal.ofReal (power32 b) * V μ a b ≤ ∫⁻ x, ENNReal.ofReal (power32 (a x)) ∂μ := by
  have he : MeasurableSet {x | b < a x} := measurableSet_lt measurable_const hm
  rw [V,← lintegral_indicator_const he]
  apply lintegral_mono
  intro x
  by_cases h : b < a x
  · rw [Set.indicator_of_mem (show x ∈ {x | b < a x} from h)]
    exact ENNReal.ofReal_le_ofReal (power32_mono hb.le h.le)
  · rw [Set.indicator_of_notMem (show x ∉ {x | b < a x} from h)]
    exact zero_le _

lemma majorant : integralPlus (fun t => 2/(1+t^2)) ≠ ∞ := by
  have h : IntegrableOn (fun t : ℝ => 2/(1+t^2)) (Ioi 0) := by
    simpa only [div_eq_mul_inv] using
      (integrable_inv_one_add_sq.const_mul 2).integrableOn (s := Ioi 0)
  rw [integralPlus_eq h (fun _ _ => by positivity)]
  exact ENNReal.ofReal_ne_top

theorem threshold_upper (hm : Measurable a) (ha : ∀ x, 0 ≤ a x) {z : ℝ} (hz : 0 < z)
    {C : ℝ≥0∞} (hC : C ≠ ∞) (h : ∀ b > 0, ENNReal.ofReal b * V μ a b ≤ C) :
    layer μ a z ≤ C * integralPlus (fun t => 2/(1+t^2)) := by
  rw [layer_cake μ hm ha hz,integralPlus,← lintegral_const_mul' _ _ hC]
  apply lintegral_mono_ae
  filter_upwards [ae_restrict_mem measurableSet_Ioi] with t ht
  have ht' : 0 < t := ht
  rw [show 2*z*t/(1+t^2)^2 = 2/(1+t^2)^2*(z*t) by ring,
    ENNReal.ofReal_mul (by positivity),mul_assoc,mul_comm C]
  refine mul_le_mul' (ENNReal.ofReal_le_ofReal ?_) (h _ (by positivity))
  exact div_le_div_of_nonneg_left (by norm_num) (by positivity) (by
    nlinarith [sq_nonneg t,sq_nonneg (t^2)])

end Radial.Detector

end SymmetryOrder

end
