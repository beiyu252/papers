import SymmetryOrder.Gravity.Tonelli

noncomputable section

open Filter Set MeasureTheory Real
open scoped Topology ENNReal NNReal

namespace SymmetryOrder.Radial

/-! # Arbitrary volume measures and detector laws (18), (19), §16.2

Measurability is explicitly required for the integrals in §16.2. No
regularity in the spatial variable beyond measurability is required.
-/

namespace Detector

def coefficient (L : ℝ → ℝ) (ν : ℝ) :=
  integralPlus (fun v => L v * v ^ (-1-ν/2))

theorem coefficient_finite {L : ℝ → ℝ} (hm : Measurable L)
    {C p ν : ℝ} (hC : 0 ≤ C) (hν : 0 < ν) (hp : ν < 2*p)
    (hb : ∀ v > 0, 0 ≤ L v ∧ L v ≤ C*min (v^p) 1) : coefficient L ν ≠ ∞ := by
  let f := fun v : ℝ => L v * v ^ (-1-ν/2)
  have hme : Measurable f := hm.mul (measurable_id.pow_const _)
  have hn : ∀ v ∈ Ioi (0:ℝ), 0 ≤ f v :=
    fun _ h => mul_nonneg (hb _ h).1 (Real.rpow_nonneg (le_of_lt h) _)
  have hh : IntegrableOn f (Ioi 0) := by
    rw [← Ioc_union_Ioi_eq_Ioi (zero_le_one : (0:ℝ) ≤ 1),integrableOn_union]
    constructor
    · have hd : IntegrableOn (fun v : ℝ => v ^ (p+(-1-ν/2))) (Ioc 0 1) :=
        (intervalIntegral.intervalIntegrable_rpow' (by linarith : -1 < p+(-1-ν/2))).1
      apply (hd.const_mul C).mono' hme.aestronglyMeasurable
      filter_upwards [ae_restrict_mem measurableSet_Ioc] with v hv
      have hv0 : 0 < v := hv.1
      rw [Real.norm_of_nonneg (hn v hv0),Real.rpow_add hv0,← mul_assoc]
      exact mul_le_mul_of_nonneg_right
        ((hb _ hv0).2.trans (mul_le_mul_of_nonneg_left (min_le_left _ _) hC))
        (Real.rpow_nonneg hv0.le _)
    · have hd := integrableOn_Ioi_rpow_of_lt (by linarith : -1-ν/2 < -1) zero_lt_one
      apply (hd.const_mul C).mono' hme.aestronglyMeasurable
      filter_upwards [ae_restrict_mem measurableSet_Ioi] with v hv
      have hv0 : 0 < v := zero_lt_one.trans hv
      rw [Real.norm_of_nonneg (hn v hv0)]
      exact mul_le_mul_of_nonneg_right ((hb _ hv0).2.trans (by
        simpa using mul_le_mul_of_nonneg_left (min_le_right (v^p) 1) hC))
        (Real.rpow_nonneg hv0.le _)
  change integralPlus f ≠ ∞
  rw [integralPlus_eq hh hn]
  exact ENNReal.ofReal_ne_top

lemma jacobian {a s : ℝ} (ha : 0 < a) (hs : 0 < s) (ν : ℝ) :
    a^(ν/2)/2*(2*s*a*(s^2*a)^(-1-ν/2)) = s^(-1-ν) := by
  have hs2 : (s^2 : ℝ) = s^(2:ℝ) := by norm_cast
  rw [Real.mul_rpow (sq_nonneg _) ha.le,hs2,← Real.rpow_mul hs.le]
  calc
    _ = (a^(ν/2) * a^(-1-ν/2))*a*(s^(2*(-1-ν/2))*s) := by ring
    _ = _ := by
      rw [← Real.rpow_add ha,show ν/2+(-1-ν/2) = -1 by ring,Real.rpow_neg_one,
        inv_mul_cancel₀ ha.ne',one_mul,← Real.rpow_add_one hs.ne',show 2*(-1-ν/2)+1 = -1-ν by ring]

theorem change_variable {L : ℝ → ℝ} (h0 : L 0 = 0)
    {a ν : ℝ} (ha : 0 ≤ a) (hν : 0 < ν) :
    integralPlus (fun s => L (s^2*a)*s^(-1-ν)) =
      ENNReal.ofReal (a^(ν/2)/2) * coefficient L ν := by
  rcases ha.eq_or_lt with h|h
  · subst a
    simp [integralPlus,h0,Real.zero_rpow (show ν/2 ≠ 0 by positivity)]
  let f := fun s : ℝ => s^2*a
  have he : f '' Ioi 0 = Ioi 0 := by
    ext v
    constructor
    · rintro ⟨s,hs,rfl⟩
      exact mul_pos (pow_pos hs 2) h
    · intro hv
      have := div_pos (show 0 < v from hv) h
      exact ⟨√(v/a),Real.sqrt_pos.mpr this,by simp [f,Real.sq_sqrt this.le,h.ne']⟩
  have hi : InjOn f (Ioi 0) := by
    intro s hs t ht heq
    exact (sq_eq_sq₀ (le_of_lt hs) (le_of_lt ht)).mp (mul_right_cancel₀ h.ne' heq)
  have hd : ∀ s ∈ Ioi (0:ℝ), HasDerivWithinAt f (2*s*a) (Ioi 0) s := by
    intro s _
    simpa [f] using (((hasDerivAt_id' s).pow 2).mul_const a).hasDerivWithinAt (s := Ioi 0)
  unfold coefficient integralPlus
  conv_rhs =>
    arg 2
    rw [← he,lintegral_image_eq_lintegral_abs_deriv_mul measurableSet_Ioi hd hi]
  rw [← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  apply lintegral_congr_ae
  filter_upwards [ae_restrict_mem measurableSet_Ioi] with s hs
  have hs' : 0 < s := hs
  have hj : 0 ≤ 2*s*a := by positivity
  rw [abs_of_nonneg hj,← ENNReal.ofReal_mul hj,← ENNReal.ofReal_mul (by positivity)]
  dsimp [f]
  congr 1
  rw [← jacobian h hs' ν]
  ring

variable {X : Type*} [MeasurableSpace X] (μ : Measure X) [SFinite μ]
def reading (L : ℝ → ℝ) (a : X → ℝ) (s : ℝ) :=
  ∫⁻ x, ENNReal.ofReal (L (s^2*a x)/s^3) ∂μ

theorem mellin {a : X → ℝ} (ha : Measurable a) (hp : ∀ x, 0 ≤ a x)
    {L : ℝ → ℝ} (hL : Measurable L) (h0 : L 0 = 0) {ν : ℝ} (hν : 0 < ν) :
    (∫⁻ s in Ioi (0:ℝ), ENNReal.ofReal (s^(3-ν)) * reading μ L a s / ENNReal.ofReal s) =
    (ENNReal.ofReal (1/2)*coefficient L ν) * ∫⁻ x, ENNReal.ofReal ((a x)^(ν/2)) ∂μ := by
  let F := fun (s : ℝ) (x : X) => ENNReal.ofReal (L (s^2*a x)*s^(-1-ν))
  have hm : Measurable (Function.uncurry F) := by
    exact ((hL.comp ((measurable_fst.pow_const (2:ℕ)).mul (ha.comp measurable_snd))).mul
      (measurable_fst.pow_const (-1-ν))).ennreal_ofReal
  calc
    _ = ∫⁻ s in Ioi (0:ℝ), ∫⁻ x, F s x ∂μ := by
      apply lintegral_congr_ae
      filter_upwards [ae_restrict_mem measurableSet_Ioi] with s hs
      have hs' : 0 < s := hs
      have hme : Measurable (fun x => ENNReal.ofReal (L (s^2*a x)/s^3)) :=
        ((hL.comp (measurable_const.mul ha)).div_const _).ennreal_ofReal
      rw [reading,div_eq_mul_inv,mul_right_comm,← lintegral_const_mul _ hme,
        ← ENNReal.ofReal_inv_of_pos hs',← ENNReal.ofReal_mul (by positivity)]
      apply lintegral_congr
      intro x
      unfold F
      rw [← ENNReal.ofReal_mul (by positivity)]
      congr 1
      rw [show 3-ν = (-1-ν)+(4:ℕ) by push_cast;ring,Real.rpow_add hs',Real.rpow_natCast]
      field_simp
    _ = ∫⁻ x, integralPlus (fun s => L (s^2*a x)*s^(-1-ν)) ∂μ :=
      lintegral_lintegral_swap hm.aemeasurable
    _ = _ := by
      rw [← lintegral_const_mul _ (ha.pow_const _).ennreal_ofReal]
      apply lintegral_congr
      intro x
      rw [change_variable h0 (hp x) hν,
        show (a x)^(ν/2)/2 = 1/2*((a x)^(ν/2)) by ring,
        ENNReal.ofReal_mul (by norm_num : (0:ℝ) ≤ 1/2)]
      ring

end Detector

end SymmetryOrder.Radial

end
