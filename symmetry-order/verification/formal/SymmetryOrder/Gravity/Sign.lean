import SymmetryOrder.Gravity.SignedField
import SymmetryOrder.Gravity.MomentBounds

noncomputable section

open Filter Set MeasureTheory Real
open scoped Topology ENNReal NNReal

namespace SymmetryOrder.Radial

/-! # Flat and negative calibrated examples (§20.1) -/

namespace SignedExample

open Shell Field Frame Frame.Axis

structure Body where
  μ : ℝ
  sign : 0 ≤ μ

namespace Body
variable (D : Body)

def m (x : ℝ) := -D.μ*step 1 1 x
def p (x : ℝ) := -D.μ*deriv (step 1 1) x
def w (x : ℝ) := (√(1-2*(D.m x/radius x)))⁻¹
def A (x : ℝ) := 2*D.p x
def B (x : ℝ) := √2*(D.m x/x - D.p x)
def DS := spectrum D.w (fun x => |D.A x|)
def DO := spectrum D.w (fun x => |D.B x|)

lemma smooth_m : ContDiff ℝ smooth D.m := contDiff_const.mul (step_cd _ _)

lemma nonpos (x : ℝ) : D.m x ≤ 0 :=
  mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr D.sign) (step_between _ _ _).1

lemma empty_core {x : ℝ} (h : x ≤ 1) : D.m x = 0 := by rw [m,step_from one_pos h,mul_zero]
lemma exterior {x : ℝ} (h : 2 ≤ x) : D.m x = -D.μ := by
  rw [m,step_to one_pos (by linarith),mul_one]

lemma safe {x : ℝ} (h : 0 < x) : 1 ≤ 1-2*(D.m x/radius x) :=
  by linarith [div_nonpos_of_nonpos_of_nonneg (D.nonpos x) (radius_pos h).le]

def source : Source where
  G := 1
  grav := one_pos
  m := D.m
  p := D.p
  derivative := fun x _ => (((step_cd _ _).differentiable smooth_one x).hasDerivAt.const_mul _)
  safe := fun _ h => by rw [one_mul];exact zero_lt_one.trans_le (D.safe h)

lemma outside_core {r : ℝ} (h : r < 1) : D.source.rate r = 0 := by
  have h1 : r^3 ≤ 1 := by simpa using (show Odd 3 by decide).strictMono_pow.monotone h.le
  have hu : D.source.u r = 0 := by simp [Source.u,source,D.empty_core h1]
  simp [Source.rate,hu]

theorem rate_cont : ContinuousOn D.source.rate (Ici 0) := by
  intro r hr
  rcases (show (0:ℝ) ≤ r from hr).eq_or_lt with h|h
  · subst r
    have he : D.source.rate =ᶠ[𝓝 0] (fun _ => 0) :=
      (gt_mem_nhds zero_lt_one).mono (fun _ h => D.outside_core h)
    exact (continuousAt_const.congr he.symm).continuousWithinAt
  exact ((D.source.u_d h).continuousAt.div
    (continuousAt_id.mul ((D.source.q_d h).continuousAt.pow 2))
    (mul_ne_zero h.ne' (pow_ne_zero 2 (D.source.q_pos h).ne'))).continuousWithinAt

theorem log_clock {r : ℝ} (h : 0 < r) :
    HasDerivAt (fun y => log (D.source.lapse y)) (D.source.accel r/D.source.q r) r :=
  D.source.radial_clock D.rate_cont h

theorem negative_density (h : 0 < D.μ) :
    D.source.density (radius (3/2)) < 0 := by
  have he : deriv (step 1 1) (3/2) = 2 := by
    rw [(step_d _ _ _).deriv,show ((3:ℝ)/2-1)/1 = 1/2 by norm_num,half.deriv,div_one]
  rw [Source.density,radius_cube (by norm_num : (0:ℝ) ≤ 3/2)]
  change 3*D.p (3/2)/(4*π) < 0
  rw [p,he]
  exact div_neg_of_neg_of_pos (by linarith) (by positivity)

theorem tidal {r γ v : ℝ} (hr : 0 < r) (hx : 2 ≤ r^3) (b m c : ℝ)
    (hγ : γ ≠ 0) (hv : v ≠ 0) :
    let k := (D.source.jet r c).kt
    r^3 * infer b (tide b m k γ v) (tide b m k γ (-v)) γ v / (2*D.source.G) = -D.μ := by
  dsimp only
  rw [two_boosts _ _ _ hγ hv,(D.source.controls hr c).1,(D.source.signals hr).2.2]
  exact D.exterior hx

lemma weight_bounds {x : ℝ} (h : 0 < x) : 0 < D.w x ∧ D.w x ≤ 1 := by
  have he := Real.sqrt_le_sqrt (D.safe h)
  rw [Real.sqrt_one] at he
  exact ⟨inv_pos.mpr (zero_lt_one.trans_le he),inv_le_one_of_one_le₀ he⟩

lemma weight_cont : ContinuousOn D.w (Ioi 0) := by
  have hm := D.smooth_m.continuous.continuousOn (s := Ioi 0)
  have ht := (continuousOn_const (c := (1:ℝ))).sub ((continuousOn_const (c := (2:ℝ))).mul
    (hm.div radius_cont.continuousOn (fun _ h => (radius_pos h).ne')))
  exact ht.sqrt.inv₀ (fun _ h => (Real.sqrt_pos.mpr (zero_lt_one.trans_le (D.safe h))).ne')

lemma mean_moment : FiniteMoment (fun x => D.m x / x) := by
  refine FiniteMoment.decay (D.smooth_m.continuous.continuousOn.div continuousOn_id
    (fun _ h => ne_of_gt h)) (fun _ h => by simp [D.empty_core h.2]) D.sign ?_
  intro x hx
  have hp := zero_lt_one.trans hx
  rw [abs_div,abs_of_pos hp,← mul_div_assoc,div_le_div_iff_of_pos_right hp]
  have he := Real.sqrt_le_sqrt (Tower.large_radius hx).le
  rw [Real.sqrt_one] at he
  rw [m,abs_mul,abs_neg,abs_of_nonneg D.sign,abs_of_nonneg (step_between _ _ _).1]
  exact mul_le_mul_of_nonneg_left ((step_between _ _ _).2.trans he) D.sign

lemma p_moment : FiniteMoment D.p := by
  have hc : Continuous D.p :=
    continuous_const.mul ((step_cd 1 1).continuous_deriv smooth_one)
  obtain ⟨K,hK⟩ := isCompact_Icc.exists_bound_of_continuousOn
    (s := Icc (0:ℝ) 2) hc.continuousOn
  have hz : ∀ x > 2, D.p x = 0 := by
    intro x hx
    rw [p,step_d0 one_pos (.inr (by linarith)),mul_zero]
  apply FiniteMoment.bounded hc.continuousOn _ (K := max K 0)
  · intro x hx
    rcases le_or_gt x 2 with h|h
    · exact (hK x ⟨hx.le,h⟩).trans (le_max_left _ _)
    · rw [hz x h,abs_zero];exact le_max_right _ _
  · rw [← Ioc_union_Ioi_eq_Ioi (by norm_num : (0:ℝ) ≤ 2),integrableOn_union]
    exact ⟨hc.integrableOn_Icc.mono_set Ioc_subset_Icc_self,
      integrableOn_zero.congr_fun (fun x hx => (hz x hx).symm) measurableSet_Ioi⟩

theorem finite_logs : logIntegral D.DS ≠ ∞ ∧ logIntegral D.DO ≠ ∞ := by
  have ha : FiniteMoment D.A := D.p_moment.const_mul _
  have hb : FiniteMoment D.B := (D.mean_moment.sub D.p_moment).const_mul _
  have h (x : ℝ) (hx : 0 < x) : 0 ≤ D.w x := (D.weight_bounds hx).1.le
  have h' (x : ℝ) (hx : 0 < x) : D.w x ≤ 2 := by linarith [(D.weight_bounds hx).2]
  exact ⟨ha.log_finite D.weight_cont h h',hb.log_finite D.weight_cont h h'⟩

theorem negative_example (h : 0 < D.μ) :
    logIntegral D.DS ≠ ∞ ∧ logIntegral D.DO ≠ ∞ ∧
    D.source.density (radius (3/2)) < 0 ∧
    (∀ r > 0, (D.source.jet r 0).ein ray ray = 0 ∧
      (D.source.jet r 0).ein time ray = 0 ∧
      (D.source.jet r 0).ein pol pol = 8*π*D.source.G*D.source.pt r) ∧
    ∀ r > 0, 2 ≤ r^3 → (r^3*(D.source.jet r 0).kt/(2*D.source.G)) < 0 := by
  refine ⟨D.finite_logs.1,D.finite_logs.2,D.negative_density h,?_,?_⟩
  · intro r hr
    obtain ⟨_,h1,h2,h3,_⟩ := D.source.components hr 0
    exact ⟨h2,h1,h3⟩
  · intro r hr hx
    rw [(D.source.controls hr 0).1,(D.source.signals hr).2.2]
    exact (D.exterior hx).trans_lt (neg_neg_of_pos h)

end Body

def flat : Body := ⟨0,le_rfl⟩

theorem flat_vacuum : (∀ x, flat.m x = 0 ∧ flat.A x = 0 ∧ flat.B x = 0) ∧
    (∀ s, flat.DS s = 0 ∧ flat.DO s = 0) := by
  simp [Body.DS,Body.DO,Body.A,Body.B,Body.m,Body.p,flat,spectrum,integralPlus,phi]

end SignedExample

end SymmetryOrder.Radial

end
