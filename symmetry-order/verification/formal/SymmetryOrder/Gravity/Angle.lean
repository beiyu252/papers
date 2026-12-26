import SymmetryOrder.Gravity.FiniteProfile
import Mathlib.Analysis.SpecialFunctions.Trigonometric.ArctanDeriv

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial.Plummer

/-! # Exact integral for the proper matter excess in Appendix A.1 -/

open Real
def qTheta (t : ℝ) := √(1-sin t^2*cos t/8)
def dTheta (t : ℝ) := 3*sin t^2*cos t
def profile (t : ℝ) := dTheta t/qTheta t
def ratio := ∫ t in (0:ℝ)..π/2, profile t

lemma cos_nn {t : ℝ} (ht : t ∈ Icc (0:ℝ) (π/2)) : 0 ≤ cos t :=
  Real.cos_nonneg_of_mem_Icc ⟨(neg_nonpos.mpr (by positivity)).trans ht.1,ht.2⟩

lemma q_positive (t : ℝ) : 0 < 1-sin t^2*cos t/8 := by
  have h := (mul_le_of_le_one_right (sq_nonneg (sin t)) (cos_le_one t)).trans (sin_sq_le_one t)
  linarith

lemma q_pos (t : ℝ) : 0 < qTheta t := sqrt_pos.mpr (q_positive t)
lemma d_cont : Continuous dTheta := by unfold dTheta; fun_prop
lemma profile_cont : Continuous profile := by
  have h : Continuous qTheta := by unfold qTheta; fun_prop
  exact d_cont.div h (fun t => (q_pos t).ne')

lemma profile_nn {t : ℝ} (ht : t ∈ Icc (0:ℝ) (π/2)) : 0 ≤ dTheta t := by
  have := cos_nn ht
  unfold dTheta
  positivity

theorem excess : 1 < ratio := by
  have he : (∫ t in (0:ℝ)..π/2, dTheta t) = 1 := by
    have h (x : ℝ) : HasDerivAt (fun t => sin t^3) (dTheta x) x := by
      exact ((hasDerivAt_sin x).pow 3).congr_deriv (by norm_num [dTheta])
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _ => h x)
      (d_cont.intervalIntegrable _ _)]
    simp
  rw [← he,ratio]
  apply intervalIntegral.integral_lt_integral_of_continuousOn_of_le_of_exists_lt
    (by positivity) d_cont.continuousOn profile_cont.continuousOn
  · intro t ht
    have hh := Ioc_subset_Icc_self ht
    have hc := cos_nn hh
    have hl : qTheta t ≤ 1 := by
      rw [qTheta,Real.sqrt_le_iff]
      exact ⟨zero_le_one,by nlinarith [mul_nonneg (sq_nonneg (sin t)) hc]⟩
    exact (le_div_iff₀ (q_pos t)).mpr (mul_le_of_le_one_right (profile_nn hh) hl)
  · have h : π/4 ∈ Icc (0:ℝ) (π/2) := ⟨by positivity, by linarith [pi_pos]⟩
    have hs : 0 < sin (π/4) := by rw [sin_pi_div_four]; positivity
    have hc : 0 < cos (π/4) := by rw [cos_pi_div_four]; positivity
    have hl : qTheta (π/4) < 1 := by
      rw [qTheta,Real.sqrt_lt (q_positive _).le zero_le_one]
      nlinarith [mul_pos (pow_pos hs 2) hc]
    refine ⟨π/4,h,(lt_div_iff₀ (q_pos _)).mpr ?_⟩
    exact mul_lt_of_lt_one_right (by unfold dTheta; positivity) hl

def T (t : ℝ) := tan t^3
def J (t : ℝ) := 3*tan t^2*(1/cos t^2)
def arc := Ioo (0:ℝ) (π/2)

lemma interior {t : ℝ} (ht : t ∈ arc) : t ∈ Ioo (-(π/2)) (π/2) :=
  ⟨lt_trans (by linarith [pi_pos]) ht.1,ht.2⟩

lemma bijection : T '' arc = Ioi 0 ∧ InjOn T arc := by
  constructor
  · ext x
    constructor
    · rintro ⟨t,ht,rfl⟩
      exact pow_pos (tan_pos_of_pos_of_lt_pi_div_two ht.1 ht.2) 3
    · intro hx
      exact ⟨arctan (radius x),⟨arctan_pos.mpr (radius_pos hx),arctan_lt_pi_div_two _⟩,
        by rw [T,tan_arctan,radius_cube (show 0 < x from hx).le]⟩
  · intro s hs t ht h
    exact strictMonoOn_tan.injOn (interior hs) (interior ht)
      ((show Odd 3 from by decide).pow_injective h)

lemma change {t : ℝ} (ht : t ∈ arc) : HasDerivAt T (J t) t :=
  ((Real.hasDerivAt_tan (cos_pos_of_mem_Ioo (interior ht)).ne').pow 3).congr_deriv
    (by norm_num [J])

lemma trig {t : ℝ} (ht : t ∈ arc) :
    v (T t) = 1 / cos t^2 ∧ √(v (T t)) = 1 / cos t ∧
    star.q (T t) = qTheta t := by
  have hc := cos_pos_of_mem_Ioo (interior ht)
  have hp := tan_pos_of_pos_of_lt_pi_div_two ht.1 ht.2
  have hr : radius (T t) = tan t := radius_of_cube hp.le
  have hv : v (T t) = 1 / cos t^2 := by
    rw [v,hr,tan_eq_sin_div_cos]
    field_simp
    linarith [sin_sq_add_cos_sq t]
  have hs : √(v (T t)) = 1/cos t := by
    rw [hv,Real.sqrt_div zero_le_one,Real.sqrt_sq hc.le,sqrt_one]
  refine ⟨hv,hs,?_⟩
  change √(1-2*(1*m (T t)/radius (T t))) = _
  rw [u_expression (x := T t) (pow_pos hp 3).le,hr,hs,hv,tan_eq_sin_div_cos,qTheta]
  congr 1
  field_simp
  ring

lemma jacobian_identity {t : ℝ} (ht : t ∈ arc) :
    |J t| * (star.weight (T t)*p (T t)) = (1/16)*profile t := by
  have hc := cos_pos_of_mem_Ioo (interior ht)
  have hq := q_pos t
  obtain ⟨hv,hs,he⟩ := trig ht
  rw [abs_of_nonneg (by unfold J; positivity),Cluster.weight,he,p,hs,hv,J,
    tan_eq_sin_div_cos,profile,dTheta]
  field_simp

lemma normalized_integral :
    integralPlus (fun x => star.weight x*p x) = ENNReal.ofReal (1/16*ratio) := by
  have h := lintegral_image_eq_lintegral_abs_deriv_mul (f := T) (f' := J)
    (s := arc) measurableSet_Ioo (fun _ hx => (change hx).hasDerivWithinAt)
    bijection.2 (fun x => ENNReal.ofReal (star.weight x*p x))
  have hs : IntegrableOn profile arc volume := profile_cont.integrableOn_Icc.mono_set
    Ioo_subset_Icc_self
  have hn : ∀ᵐ t ∂volume.restrict arc, 0 ≤ profile t := by
    filter_upwards [ae_restrict_mem (show MeasurableSet arc from measurableSet_Ioo)] with t ht
    exact div_nonneg (profile_nn (Ioo_subset_Icc_self ht)) (q_pos t).le
  rw [bijection.1] at h
  rw [integralPlus,h,ratio,intervalIntegral.integral_of_le (by positivity),
    integral_Ioc_eq_integral_Ioo,← show arc = Ioo 0 (π/2) from rfl,ENNReal.ofReal_mul (by norm_num),
    ofReal_integral_eq_lintegral_ofReal hs hn,← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  apply lintegral_congr_ae
  filter_upwards [ae_restrict_mem (show MeasurableSet arc from measurableSet_Ioo)] with t ht
  rw [← ENNReal.ofReal_mul (abs_nonneg _),jacobian_identity ht,ENNReal.ofReal_mul (by norm_num)]

end Radial.Plummer

end SymmetryOrder

end
