import SymmetryOrder.Gravity.Thresholds

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial.Detector

/-! # Equivalence of the s⁻¹ decay test and the weak volume condition -/

open Real
variable {X : Type*} [MeasurableSpace X] (μ : Measure X) {a : X → ℝ}

def volumeTest (a : X → ℝ) :=
  limsup (fun b => ENNReal.ofReal b * V μ a b) (𝓝[>] (0:ℝ)) < ∞

theorem volume_necessary (hm : Measurable a) (h : Cluster.tailBound (reading μ phi a)) :
    volumeTest μ a := by
  obtain ⟨B,hB,h⟩ := h
  have ht : Tendsto (fun b : ℝ => √(b⁻¹)) (𝓝[>] (0:ℝ)) atTop := by
    apply tendsto_atTop.2
    intro n
    filter_upwards [tendsto_inv_nhdsGT_zero.eventually (eventually_ge_atTop (n^2))]
      with b hb using Real.le_sqrt_of_sq_le hb
  have hh : ∀ᶠ b in 𝓝[>] (0:ℝ), ENNReal.ofReal b * V μ a b ≤ ENNReal.ofReal 2 * B := by
    filter_upwards [self_mem_nhdsWithin,ht.eventually h] with b hb hb'
    have hp : 0 < b := hb
    have hs : 0 < √(b⁻¹) := by positivity
    change ENNReal.ofReal (√(b⁻¹)) * reading μ phi a (√(b⁻¹)) ≤ B at hb'
    rw [rescale μ _ hs,Real.sq_sqrt (by positivity),one_div,inv_inv] at hb'
    refine le_trans ?_ (mul_le_mul_left' ((threshold_lower μ hm hp).trans hb') (ENNReal.ofReal 2))
    rw [← mul_assoc,← ENNReal.ofReal_mul (by norm_num),mul_div_cancel₀ b (by norm_num)]
  exact (limsup_le_of_le (h := hh)).trans_lt
    (lt_top_iff_ne_top.mpr (ENNReal.mul_ne_top ENNReal.ofReal_ne_top hB))

variable [SFinite μ]

theorem power_finite (hm : Measurable a) (ha : ∀ x, 0 ≤ a x)
    (h : logIntegral (reading μ phi a) ≠ ∞) :
    (∫⁻ x, ENNReal.ofReal (power32 (a x)) ∂μ) ≠ ∞ := by
  rw [(moments μ hm ha).1] at h
  intro e
  rw [e,ENNReal.mul_top (ENNReal.ofReal_ne_zero_iff.mpr
    (by unfold kappa; positivity))] at h
  exact h rfl

theorem global_volume_bound (hm : Measurable a) (ha : ∀ x, 0 ≤ a x)
    (h : logIntegral (reading μ phi a) ≠ ∞) (hv : volumeTest μ a) :
    ∃ C : ℝ≥0∞, C ≠ ∞ ∧ ∀ b > 0, ENNReal.ofReal b * V μ a b ≤ C := by
  obtain ⟨n,hn⟩ := ENNReal.exists_nat_gt hv.ne
  have hev := eventually_lt_of_limsup_lt hn
  obtain ⟨r,hr,hsmall⟩ := mem_nhdsGT_iff_exists_Ioo_subset.mp hev
  have hp : 0 < r := hr
  have h0 : ENNReal.ofReal (√r) ≠ 0 :=
    ENNReal.ofReal_ne_zero_iff.mpr (by positivity)
  let J := ∫⁻ x, ENNReal.ofReal (power32 (a x)) ∂μ
  refine ⟨(n:ℝ≥0∞) + (ENNReal.ofReal (√r))⁻¹ * J,ENNReal.add_ne_top.mpr
    ⟨ENNReal.natCast_ne_top _,ENNReal.mul_ne_top (ENNReal.inv_ne_top.mpr h0)
      (power_finite μ hm ha h)⟩,?_⟩
  intro b hb
  rcases lt_or_ge b r with hbr|hbr
  · have h' : ENNReal.ofReal b * V μ a b < n := hsmall ⟨hb,hbr⟩
    exact h'.le.trans (le_add_of_nonneg_right (zero_le _))
  refine le_trans ?_ (le_add_of_nonneg_left (zero_le _))
  rw [← ENNReal.mul_le_iff_le_inv h0 ENNReal.ofReal_ne_top,← mul_assoc,
    ← ENNReal.ofReal_mul (Real.sqrt_nonneg _)]
  refine le_trans ?_ (high_values μ hm hb)
  exact mul_le_mul' (ENNReal.ofReal_le_ofReal (by
    rw [power32,mul_comm (√r)]
    exact mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt hbr) hb.le)) le_rfl

theorem volume_test_iff (hm : Measurable a) (ha : ∀ x, 0 ≤ a x)
    (h : logIntegral (reading μ phi a) ≠ ∞) :
    Cluster.tailBound (reading μ phi a) ↔ volumeTest μ a := by
  refine ⟨volume_necessary μ hm,fun hv => ?_⟩
  obtain ⟨C,hC,hb⟩ := global_volume_bound μ hm ha h hv
  refine ⟨_,ENNReal.mul_ne_top hC majorant,?_⟩
  filter_upwards [eventually_gt_atTop (0:ℝ)] with s hs
  rw [rescale μ _ hs]
  exact threshold_upper μ hm ha (by positivity) hC hb

end Radial.Detector

end SymmetryOrder

end
