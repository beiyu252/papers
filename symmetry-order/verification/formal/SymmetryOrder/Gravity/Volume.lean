import SymmetryOrder.Gravity.Detectors
import SymmetryOrder.Gravity.Compactness

noncomputable section

open Filter Set MeasureTheory Real
open scoped Topology ENNReal NNReal

namespace SymmetryOrder.Radial

/-! # Absolute moments on a general space and the support volume of §19.1 -/

namespace Detector

lemma saturation {b : ℝ} (hb : 0 < b) :
    Tendsto (fun s : ℝ => phi (s^2*b)) atTop (𝓝 1) := by
  have ht := (tendsto_pow_atTop (by decide : 2 ≠ 0)).atTop_mul_const hb
  have ht2 := tendsto_atTop_add_const_left atTop 1
    ((tendsto_pow_atTop (by decide : 2 ≠ 0)).comp ht)
  have h : Tendsto (fun s : ℝ => 1/(1+(s^2*b)^2)) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop ht2
  have h1 := (tendsto_const_nhds (x := (1:ℝ))).sub h
  rw [sub_zero] at h1
  exact h1.congr (fun s => by unfold phi; field_simp;ring)

variable {X : Type*} [MeasurableSpace X] (μ : Measure X) [SFinite μ]
    {a : X → ℝ}

def scaled (D : ℝ → ℝ≥0∞) (s : ℝ) := ENNReal.ofReal (s^3) * D s

theorem moments (hm : Measurable a) (ha : ∀ x, 0 ≤ a x) :
    logIntegral (reading μ phi a) =
      ENNReal.ofReal kappa * ∫⁻ x, ENNReal.ofReal (power32 (a x)) ∂μ ∧
    linearIntegral (reading μ phi a) =
      ENNReal.ofReal (π/4) * ∫⁻ x, ENNReal.ofReal (a x) ∂μ := by
  have h (n : ℕ) :
      (∫⁻ s in Ioi (0:ℝ), ∫⁻ x, ENNReal.ofReal (phi (s^2*a x)/s^n) ∂μ) =
      ∫⁻ x, integralPlus (fun s => phi (s^2*a x)/s^n) ∂μ := by
    apply lintegral_lintegral_swap
    exact ((phi_cont.measurable.comp ((measurable_fst.pow_const (2:ℕ)).mul
      (hm.comp measurable_snd))).div (measurable_fst.pow_const n)).ennreal_ofReal.aemeasurable
  constructor
  · have he (s : ℝ) (hs : 0 < s) : reading μ phi a s / ENNReal.ofReal s =
        ∫⁻ x, ENNReal.ofReal (phi (s^2*a x)/s^4) ∂μ := by
      rw [reading,ENNReal.div_eq_inv_mul,← ENNReal.ofReal_inv_of_pos hs,
        ← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
      apply lintegral_congr
      intro x
      rw [← ENNReal.ofReal_mul (by positivity)]
      congr 1
      ring
    unfold logIntegral
    rw [lintegral_congr_ae ((ae_restrict_mem measurableSet_Ioi).mono he),h 4,
      ← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
    exact lintegral_congr (fun x => (scale_log (ha x)).trans
      (ENNReal.ofReal_mul (by unfold kappa; positivity)))
  · unfold linearIntegral reading
    rw [h 3,← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
    exact lintegral_congr (fun x => (scale_linear (ha x)).trans
      (ENNReal.ofReal_mul (by positivity)))

omit [SFinite μ] in
theorem volume_limit (hm : Measurable a) (ha : ∀ x, 0 ≤ a x) :
    Tendsto (scaled (reading μ phi a)) atTop (𝓝 (μ {x | 0 < a x})) := by
  let F := fun (s : ℝ) (x : X) => ENNReal.ofReal (phi ((max s 0)^2*a x))
  let W := fun s : ℝ => ∫⁻ x, F s x ∂μ
  have hf (s : ℝ) : Measurable (F s) :=
    (phi_cont.measurable.comp (measurable_const.mul hm)).ennreal_ofReal
  have mono : Monotone F := by
    intro s t h x
    exact ENNReal.ofReal_le_ofReal (phi_mono (mul_nonneg (sq_nonneg _) (ha x))
      (mul_le_mul_of_nonneg_right
        (pow_le_pow_left₀ (le_max_right s 0) (max_le_max h le_rfl) _) (ha x)))
  have hw : Monotone W := fun _ _ h => lintegral_mono (mono h)
  have ht : Tendsto W atTop (𝓝 (⨆ i, W i)) := tendsto_atTop_iSup hw
  have hn : Monotone (fun n : ℕ => F n) := mono.comp Nat.mono_cast
  have hl (x : X) : (⨆ n : ℕ, F n x) = ({x | 0 < a x} : Set X).indicator 1 x := by
    apply tendsto_nhds_unique (tendsto_atTop_iSup (fun i j h => hn h x))
    rcases (ha x).eq_or_lt with h|h
    · simp [F,← h,phi]
    · rw [indicator_of_mem (show x ∈ {x | 0 < a x} from h),Pi.one_apply]
      simpa [F] using (ENNReal.tendsto_ofReal (saturation h)).comp
        (tendsto_natCast_atTop_atTop (R := ℝ))
  have hm1 : (⨆ n : ℕ, W n) = μ {x | 0 < a x} := by
    unfold W
    rw [← lintegral_iSup (fun n : ℕ => hf n) hn]
    simp_rw [hl]
    exact lintegral_indicator_one (measurableSet_lt measurable_const hm)
  have hlim := tendsto_atTop_iSup (show Monotone (fun n : ℕ => W n) from hw.comp Nat.mono_cast)
  rw [hm1] at hlim
  have hh := tendsto_nhds_unique (ht.comp (tendsto_natCast_atTop_atTop (R := ℝ))) hlim
  rw [hh] at ht
  apply ht.congr'
  filter_upwards [eventually_gt_atTop (0:ℝ)] with s hs
  unfold scaled reading W
  rw [← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  apply lintegral_congr
  intro x
  rw [← ENNReal.ofReal_mul (pow_nonneg hs.le _),mul_div_cancel₀ _ (pow_ne_zero 3 hs.ne')]
  simp [F,max_eq_left hs.le]

/-- Every nonempty member of the cluster class has divergent support volume.
Compact support of matter and finiteness of energy are unnecessary. -/
theorem standard_volume {G : ℝ} (C : Cluster G) (hp : 0 < C.energy) :
    Tendsto (scaled C.total) atTop (𝓝 ∞) := by
  have hs := ENNReal.tendsto_ofReal_atTop.comp
    ((tendsto_pow_atTop (by decide : 2 ≠ 0)).atTop_div_const (calibration_pos C.grav))
  have ht := ENNReal.Tendsto.mul hs (.inl ENNReal.top_ne_zero) C.recover (.inl hp.ne')
  rw [ENNReal.top_mul hp.ne'] at ht
  apply ht.congr'
  filter_upwards [eventually_gt_atTop (0:ℝ)] with s h
  have hc := calibration_pos C.grav
  simp only [estimate,scaled,Function.comp_apply]
  rw [← mul_assoc,← mul_assoc,← ENNReal.ofReal_mul (by positivity),
    ← ENNReal.ofReal_mul (by positivity),show s^2/calibration G * calibration G * s = s^3
      by field_simp]

end Detector

end SymmetryOrder.Radial

end
