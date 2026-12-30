import SymmetryOrder.Gravity.Recovery

noncomputable section

open Filter Set MeasureTheory Real
open scoped Topology ENNReal NNReal

namespace SymmetryOrder.Radial

/-!
# The two scale moments, including their constants

We evaluate the quartic kernel using a pair of arctangents and inversion.
All exchanges of positive integrals below are Tonelli exchanges on (0,∞)².
-/

def kappa := π / (2*√2)
def quartic (x : ℝ) := (1+x^4)⁻¹
def both (x : ℝ) := (1+x^2)/(1+x^4)
def anti (x : ℝ) := (arctan (√2*x+1) + arctan (√2*x-1))/√2

theorem anti_deriv (x : ℝ) : HasDerivAt anti (both x) x := by
  have hd := (hasDerivAt_id' x).const_mul (√2)
  have hh := (((hd.add_const 1).arctan).add ((hd.sub_const 1).arctan)).div_const (√2)
  convert hh using 1
  have h2 : (√2)^2 = 2 := Real.sq_sqrt (by norm_num)
  unfold both
  have ha : 0 < 1 + (√2*x+1)^2 := by positivity
  have hb : 0 < 1 + (√2*x-1)^2 := by positivity
  have hc : 0 < 1 + x^4 := by positivity
  field_simp
  ring_nf
  simp [h2,show (√2)^4 = 4 by nlinarith [congrArg (fun a : ℝ => a^2) h2]]
  ring

theorem anti_zero : anti 0 = 0 := by simp [anti]

theorem anti_infty : Tendsto anti atTop (𝓝 (π/√2)) := by
  have h : Tendsto (fun x : ℝ => √2*x) atTop atTop :=
    tendsto_id.const_mul_atTop (by positivity)
  have ht := tendsto_nhds_of_tendsto_nhdsWithin Real.tendsto_arctan_atTop
  have h1 := ht.comp (tendsto_atTop_add_const_right _ 1 h)
  have h2 := ht.comp (tendsto_atTop_add_const_right _ (-1) h)
  unfold anti
  simpa only [Function.comp_def, ← sub_eq_add_neg, add_halves] using
    (h1.add h2).div_const (√2)

theorem both_nn (x : ℝ) : 0 ≤ both x := by unfold both; positivity

theorem both_integrable : IntegrableOn both (Ioi 0) :=
  integrableOn_Ioi_deriv_of_nonneg' (fun x _ => anti_deriv x) (fun x _ => both_nn x) anti_infty

theorem both_value : ∫ x in Ioi (0:ℝ), both x = π/√2 := by
  rw [integral_Ioi_of_hasDerivAt_of_nonneg' (fun x _ => anti_deriv x)
    (fun x _ => both_nn x) anti_infty,anti_zero,sub_zero]

theorem quartic_integrable : IntegrableOn quartic (Ioi 0) := by
  have hc : Continuous quartic :=
    (continuous_const.add (continuous_id.pow 4)).inv₀
      (fun x => by change (1:ℝ)+x^4 ≠ 0; positivity)
  apply Integrable.mono' both_integrable hc.aestronglyMeasurable
  filter_upwards with x
  rw [Real.norm_eq_abs,quartic,abs_of_pos (by positivity : 0 < (1+x^4)⁻¹),
    inv_eq_one_div,both]
  exact div_le_div_of_nonneg_right (by nlinarith) (by positivity)

theorem quartic_value : ∫ x in Ioi (0:ℝ), quartic x = kappa := by
  have he : ∫ x in Ioi (0:ℝ), (both x - quartic x) =
      ∫ x in Ioi (0:ℝ), quartic x := by
    rw [← integral_comp_rpow_Ioi quartic (show (-1:ℝ) ≠ 0 by norm_num)]
    apply setIntegral_congr_fun measurableSet_Ioi
    intro x hx
    have hp : 0 < x := hx
    have h1 : 0 < 1 + x^4 := by positivity
    dsimp only
    rw [show (-1:ℝ)-1 = -((2:ℕ):ℝ) by norm_num,Real.rpow_neg hp.le,Real.rpow_natCast,
      Real.rpow_neg_one,smul_eq_mul]
    norm_num [quartic,both]
    field_simp
    ring
  rw [integral_sub both_integrable quartic_integrable, both_value] at he
  unfold kappa
  rw [show π / (2*√2) = π/√2/2 by ring]
  linarith

/-- Mellin moment at ν=2. -/
theorem scale_linear {a : ℝ} (ha : 0 ≤ a) :
    integralPlus (fun s => phi (s^2*a)/s^3) = ENNReal.ofReal (π/4*a) := by
  rcases ha.eq_or_lt with he|hp
  · subst a; simp [integralPlus,phi]
  let F (s : ℝ) := (a/2)*arctan (s^2*a)
  have hd : ∀ s ∈ Ioi (0:ℝ), HasDerivAt F (phi (s^2*a)/s^3) s := by
    intro s hs
    have ht : 0 < s := hs
    have hh := (((hasDerivAt_id' s).pow 2).mul_const a).arctan.const_mul (a/2)
    convert hh using 1
    have h1 : 0 < 1+(s^2*a)^2 := by positivity
    unfold phi
    simp only [Pi.pow_apply]
    field_simp
    ring
  have hc : ContinuousWithinAt F (Ici 0) 0 := by
    exact (continuous_const.mul (Real.continuous_arctan.comp
      ((continuous_id.pow 2).mul continuous_const))).continuousWithinAt
  have hi : Tendsto F atTop (𝓝 (a/2*(π/2))) :=
    ((tendsto_nhds_of_tendsto_nhdsWithin Real.tendsto_arctan_atTop).comp
      ((tendsto_pow_atTop (by decide : (2:ℕ) ≠ 0)).atTop_mul_const hp)).const_mul _
  have hn : ∀ s ∈ Ioi (0:ℝ), 0 ≤ phi (s^2*a)/s^3 :=
    fun s hs => div_nonneg (phi_nonneg _) (pow_nonneg (le_of_lt hs) _)
  rw [integralPlus_eq (integrableOn_Ioi_deriv_of_nonneg hc hd hn hi) hn,
    integral_Ioi_of_hasDerivAt_of_nonneg hc hd hn hi,show F 0 = 0 by simp [F]]
  congr 1
  ring

/-- Mellin moment at ν=3 (equations 4 and 19). -/
theorem scale_log {a : ℝ} (ha : 0 ≤ a) :
    integralPlus (fun s => phi (s^2*a)/s^4) =
    ENNReal.ofReal (kappa*(a*√a)) := by
  rcases ha.eq_or_lt with he|hp
  · subst a; simp [integralPlus,phi]
  have hs := sqrt_pos.mpr hp
  have h1 : IntegrableOn (fun s => quartic (√a*s)) (Ioi (0:ℝ)) :=
    (integrableOn_Ioi_comp_mul_left_iff quartic 0 hs).mpr (by simpa using quartic_integrable)
  have he : ∀ s ∈ Ioi (0:ℝ), phi (s^2*a)/s^4 = a^2 * quartic (√a*s) := by
    intro s ht
    have h : 0 < s := ht
    rw [quartic,phi,show (√a*s)^4 = (s^2*a)^2 by
      rw [show (√a*s)^4 = ((√a*s)^2)^2 by ring, mul_pow, Real.sq_sqrt hp.le, mul_comm a]]
    have h2 : 0 < 1+(s^2*a)^2 := by positivity
    field_simp
  rw [integralPlus_const (g := fun s => quartic (√a*s)) (sq_nonneg a) he,
    integralPlus_eq h1 (fun s _ => by unfold quartic; positivity),
    integral_comp_mul_left_Ioi quartic 0 hs,mul_zero,quartic_value,smul_eq_mul,
    ← ENNReal.ofReal_mul (sq_nonneg a)]
  congr 1
  field_simp
  rw [Real.sq_sqrt hp.le,mul_comm]

end SymmetryOrder.Radial

end
