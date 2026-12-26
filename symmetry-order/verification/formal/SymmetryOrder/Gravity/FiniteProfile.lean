import SymmetryOrder.Gravity.LogLimits
import SymmetryOrder.Gravity.RealizedData

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial.Plummer

/-! # The finite extended profile in Appendix A.1 -/

open Real

def v (x : ℝ) := 1+radius x^2
def m (x : ℝ) := x / (16*v x*√(v x))
def p (x : ℝ) := 1 / (16*v x^2*√(v x))

lemma v_pos (x : ℝ) : 0 < v x := by unfold v; positivity
lemma v_cont : Continuous v := continuous_const.add (radius_cont.pow _)

lemma derivative {x : ℝ} (hx : 0 < x) : HasDerivAt m (p x) x := by
  have hp := v_pos x
  have hs := Real.sqrt_pos.mpr hp
  have hv : HasDerivAt v (2*radius x^2/(3*x)) x := by
    apply (((radius_derivative hx).pow 2).const_add 1).congr_deriv
    norm_num
    ring
  refine ((hasDerivAt_id' x).div ((hv.const_mul 16).mul (hv.sqrt hp.ne'))
    (by simp only [Pi.mul_apply]; positivity)).congr_deriv ?_
  simp only [Pi.mul_apply]
  unfold p
  field_simp
  rw [Real.sq_sqrt hp.le]
  unfold v
  ring

lemma u_expression {x : ℝ} (hx : 0 ≤ x) :
    1*m x/radius x = radius x^2/(16*v x*√(v x)) := by
  rcases hx.eq_or_lt with h|h
  · subst x
    simp [m,radius]
  have := v_pos x
  have := radius_pos h
  unfold m
  field_simp
  exact (radius_cube hx).symm

def star : Cluster 1 where
  grav := one_pos
  m := m
  p := p
  center := by simp [m]
  cm := (continuous_id.div ((continuous_const.mul v_cont).mul v_cont.sqrt)
    (fun x => by have := v_pos x; positivity)).continuousOn
  cp := (continuous_const.div ((continuous_const.mul (v_cont.pow 2)).mul v_cont.sqrt)
    (fun x => by have := v_pos x; positivity)).continuousOn
  deriv := fun _ hx => derivative hx
  density := fun x _ => by have := v_pos x; unfold p; positivity
  weak := by
    intro x hx
    rw [u_expression (show 0 < x from hx).le]
    have h : 1 ≤ v x := by unfold v; linarith [sq_nonneg (radius x)]
    have hs := Real.one_le_sqrt.mpr h
    have hp := v_pos x
    field_simp
    have hh := le_mul_of_one_le_right hp.le hs
    unfold v at *
    nlinarith

lemma regular : ContinuousOn star.u (Ici 0) := by
  have hc : Continuous fun x => radius x^2/(16*v x*√(v x)) :=
    (radius_cont.pow _).div ((continuous_const.mul v_cont).mul v_cont.sqrt)
      (fun x => by have := v_pos x; positivity)
  exact hc.continuousOn.congr fun _ hx => u_expression hx

theorem limit_mass : Tendsto m atTop (𝓝 (1/16)) := by
  have h := (LogStar.Z_limit.mul LogStar.Z_limit.sqrt).div_const 16
  rw [Real.sqrt_one,one_mul] at h
  apply h.congr'
  filter_upwards [eventually_gt_atTop (0:ℝ)] with x hx
  change radius x^2/v x*√(radius x^2/v x)/16 = m x
  have hp := v_pos x
  rw [Real.sqrt_div (sq_nonneg _),Real.sqrt_sq (radius_pos hx).le,m]
  field_simp
  exact radius_cube hx.le

lemma curvature {x : ℝ} (hx : 0 < x) :
    star.A x = 2/(16*v x^2*√(v x)) ∧
    star.B x = √2*radius x^2/(16*v x^2*√(v x)) := by
  have hv := v_pos x
  change 2*1*p x = _ ∧ √2*1*(m x/x-p x) = _
  unfold p m
  constructor <;> field_simp
  unfold v
  ring

variable {a G : ℝ} (ha : 0 < a) (hg : 0 < G)
include ha hg

theorem mass :
    (star.inUnits ha hg).energy = ENNReal.ofReal (a/(16*G)) := by
  rw [star.energy_scale ha hg,star.energy_of_limit limit_mass,
    ← ENNReal.ofReal_mul (div_pos ha hg).le]
  congr 1
  ring

theorem formula {r : ℝ} (hr : 0 < r) :
    let y := r/a
    let D := star.inUnits ha hg
    D.m (r^3) = (a/(16*G))*y^3/((1+y^2)*√(1+y^2)) ∧
    a^2 * D.A (r^3) = 2/(16*(1+y^2)^2*√(1+y^2)) ∧
    a^2 * D.B (r^3) = √2*y^2/(16*(1+y^2)^2*√(1+y^2)) := by
  let y := r/a
  have hy := div_pos hr ha
  have hp := pow_pos hy 3
  have h := star.rescaled ha hg hp
  rw [div_pow,mul_div_cancel₀ _ (pow_ne_zero 3 ha.ne'),← div_pow] at h
  have hv : v (y^3) = 1+y^2 := by rw [v,radius_of_cube hy.le]
  unfold y at hv
  obtain ⟨hA,hB⟩ := curvature hp
  dsimp only
  rw [h.2.1,h.2.2,hA,hB,radius_of_cube hy.le,hv]
  refine ⟨?_,by field_simp,by field_simp⟩
  change a/G*m (r^3/a^3) = _
  rw [← div_pow,m,hv]
  field_simp

end Radial.Plummer

end SymmetryOrder

end
