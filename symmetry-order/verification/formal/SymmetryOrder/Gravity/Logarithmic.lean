import SymmetryOrder.Gravity.Tonelli

noncomputable section

open Filter Set MeasureTheory Real
open scoped Topology ENNReal NNReal

namespace SymmetryOrder.Radial

/-!
# The logarithmic Einstein cluster (28), a = G = 1

We give an actual mass function in x = r³, including its derivative.
Regularity at the center is exhibited by a smooth function of r².
-/

lemma radius_derivative {x : ℝ} (hx : 0 < x) :
    HasDerivAt radius (radius x/(3*x)) x := by
  unfold radius
  convert Real.hasDerivAt_rpow_const (p := (1:ℝ)/3) (Or.inl hx.ne') using 1
  rw [Real.rpow_sub_one hx.ne']
  ring

namespace LogStar

def L (x : ℝ) := 1 + log (1 + (radius x)^2)
def Z (x : ℝ) := radius x ^ 2 / (1 + radius x ^ 2)
def base (y : ℝ) := 1/(16*(1+y)*(1+log (1+y)))
def mean (x : ℝ) := base (radius x ^ 2)
def m (x : ℝ) := x * mean x
def part (x : ℝ) := 2/3 * Z x * (1+1/L x)
def p (x : ℝ) := mean x * (1-part x)

lemma log_nn (x : ℝ) : 0 ≤ log (1+radius x^2) :=
  Real.log_nonneg (by nlinarith)
lemma L_one (x : ℝ) : 1 ≤ L x := le_add_of_nonneg_right (log_nn x)
lemma L_pos (x : ℝ) : 0 < L x := lt_of_lt_of_le zero_lt_one (L_one x)
lemma Z_nonneg (x : ℝ) : 0 ≤ Z x := by unfold Z; positivity
lemma Z_lt (x : ℝ) : Z x < 1 :=
  (div_lt_one (by positivity : 0 < 1+radius x^2)).mpr (by linarith)
lemma L_lower (x : ℝ) : 1 + Z x ≤ L x := by
  have h : 0 < 1+radius x^2 := by positivity
  have hh := Real.log_le_sub_one_of_pos (inv_pos.mpr h)
  rw [Real.log_inv] at hh
  have he : Z x = 1-(1+radius x^2)⁻¹ := by
    unfold Z
    field_simp
    ring
  rw [he,L]
  linarith

lemma part_pos {x : ℝ} (hx : 0 < x) : 0 < part x := by
  have hr := radius_pos hx
  have hl := L_pos x
  unfold part Z
  positivity

lemma part_lt (x : ℝ) : part x < 1 := by
  have hZ := Z_nonneg x
  have hz := Z_lt x
  have hh : 0 < 1+Z x := by linarith
  have hi := one_div_le_one_div_of_le hh (L_lower x)
  calc
    _ ≤ 2/3*Z x*(1+1/(1+Z x)) :=
      mul_le_mul_of_nonneg_left (by linarith) (by positivity)
    _ < 1 := by
      field_simp
      nlinarith

lemma mean_eq (x : ℝ) : mean x = 1/(16*(1+radius x^2)*L x) := rfl
lemma mean_pos (x : ℝ) : 0 < mean x := by
  rw [mean_eq]
  have := L_pos x
  positivity
lemma p_pos (x : ℝ) : 0 < p x := mul_pos (mean_pos x) (sub_pos.mpr (part_lt x))
lemma p_lt {x : ℝ} (hx : 0 < x) : p x < mean x :=
  mul_lt_of_lt_one_right (mean_pos x) (by linarith [part_pos hx])

lemma base_smooth {z : ℝ} (hz : 0 ≤ z) : ContDiffAt ℝ ⊤ base z := by
  have h1 : 1+z ≠ 0 := by positivity
  have h2 : 0 ≤ log (1+z) := Real.log_nonneg (by linarith)
  unfold base
  exact contDiffAt_const.div ((contDiffAt_const.mul (contDiffAt_const.add contDiffAt_id)).mul
    (contDiffAt_const.add ((contDiffAt_const.add contDiffAt_id).log h1))) (by dsimp; positivity)

lemma mean_cont : Continuous mean := by
  apply continuous_iff_continuousAt.mpr
  intro x
  exact (base_smooth (sq_nonneg (radius x))).continuousAt.comp (f := fun y => radius y ^ 2)
    (radius_cont.pow 2).continuousAt

lemma m_cont : Continuous m := continuous_id.mul mean_cont

lemma p_cont : Continuous p := by
  have hz : Continuous Z :=
    (radius_cont.pow 2).div (continuous_const.add (radius_cont.pow 2))
      (fun _ => by positivity)
  have hl : Continuous L :=
    continuous_const.add ((continuous_const.add (radius_cont.pow 2)).log (fun _ => by positivity))
  exact mean_cont.mul (continuous_const.sub ((continuous_const.mul hz).mul
    (continuous_const.add (continuous_const.div hl fun x => (L_pos x).ne'))))

lemma mass_derivative {x : ℝ} (hx : 0 < x) : HasDerivAt m (p x) x := by
  have hr := radius_derivative hx
  have hy := ((hr.pow 2).const_add (1:ℝ))
  have hn : 1+radius x^2 ≠ 0 := by positivity
  have hL := (hy.log hn).const_add (1:ℝ)
  have hdp : 0 < 16*(1+radius x^2)*L x := by have := L_pos x; positivity
  have hb := (hasDerivAt_const x (1:ℝ)).div ((hy.const_mul 16).mul hL) hdp.ne'
  convert (hasDerivAt_id' x).mul hb using 1
  simp only [Pi.pow_apply,Pi.div_apply,Pi.mul_apply,Nat.cast_ofNat,Nat.reduceSub]
  have hl : 0 < 1+log (1+radius x^2) := L_pos x
  unfold p mean base part Z L
  field_simp
  ring

lemma mass_expression {x : ℝ} (hx : 0 < x) :
    m x = radius x * Z x / (16 * L x) := by
  have h := L_pos x
  rw [m,mean_eq,Z]
  field_simp
  nlinarith [radius_cube hx.le]

lemma weak {x : ℝ} (hx : 0 < x) : 1 * m x / radius x < 1/6 := by
  have hr := radius_pos hx
  have hL := L_pos x
  rw [one_mul,mass_expression hx]
  field_simp
  linarith [Z_lt x,L_one x]

def star : Cluster 1 where
  grav := one_pos
  m := m
  p := p
  center := by simp [m]
  cm := m_cont.continuousOn
  cp := p_cont.continuousOn
  deriv := fun _ hx => mass_derivative hx
  density := fun x _ => (p_pos x).le
  weak := fun _ hx => weak hx

theorem log_ratio_limit : Tendsto (fun x => L x/radius x) atTop (𝓝 0) := by
  have h0 : Tendsto (fun r : ℝ => (1+log 2+2*log r)/r) atTop (𝓝 0) := by
    have hl : Tendsto (fun r : ℝ => log r/r) atTop (𝓝 0) := by
      simpa using Real.tendsto_pow_log_div_mul_add_atTop 1 0 1 one_ne_zero
    have h1 : Tendsto (fun r : ℝ => (1+log 2)/r) atTop (𝓝 0) :=
      tendsto_const_nhds.div_atTop tendsto_id
    simpa only [add_div,mul_div_assoc,mul_zero,add_zero] using h1.add (hl.const_mul 2)
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds (h0.comp radius_infty)
  · filter_upwards [eventually_gt_atTop (0:ℝ)] with x hx
    exact (div_pos (L_pos x) (radius_pos hx)).le
  · filter_upwards [radius_infty.eventually (eventually_ge_atTop (1:ℝ))] with x hx
    have hr : 0 < radius x := by linarith
    have hl := Real.log_le_log (by positivity : 0 < 1+radius x^2)
      (show 1+radius x^2 ≤ 2*radius x^2 by nlinarith)
    rw [Real.log_mul (by norm_num) (by positivity),Real.log_pow] at hl
    norm_num at hl
    exact div_le_div_of_nonneg_right (add_le_add (le_refl 1) hl |>.trans_eq (by ring)) hr.le

theorem diverges : Tendsto m atTop atTop := by
  apply tendsto_atTop.2
  intro b
  let d := |b|+1
  have hd : 0 < d := by unfold d; positivity
  filter_upwards [eventually_gt_atTop (0:ℝ),
    radius_infty.eventually (eventually_ge_atTop (1:ℝ)),
    log_ratio_limit.eventually (gt_mem_nhds (by positivity : 0 < 1/(32*d)))] with x hx hr hl
  have hh := (div_lt_div_iff₀ (radius_pos hx) (by positivity : 0 < 32*d)).mp hl
  have hz : 1/2 ≤ Z x :=
    (le_div_iff₀ (by positivity : 0 < 1+radius x^2)).mpr (by nlinarith)
  have hb : b ≤ d := by unfold d; linarith [le_abs_self b]
  apply hb.trans
  rw [mass_expression hx,le_div_iff₀ (mul_pos (by norm_num) (L_pos x))]
  nlinarith [mul_le_mul_of_nonneg_left hz (radius_pos hx).le]

theorem infinite_energy : star.energy = ∞ := star.energy_of_unbounded diverges

end LogStar

end SymmetryOrder.Radial

end
