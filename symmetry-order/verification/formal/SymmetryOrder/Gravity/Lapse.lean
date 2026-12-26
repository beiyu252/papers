import SymmetryOrder.Gravity.Orbit

noncomputable section

open Filter Set MeasureTheory Real
open scoped Topology ENNReal NNReal

namespace SymmetryOrder.Radial

/-! # Positive clock and its exact growth rate for (28) -/

lemma radius_of_cube {r : ℝ} (h : 0 ≤ r) : radius (r^3) = r :=
  (show Odd 3 from by decide).pow_injective (radius_cube (pow_nonneg h _))

namespace LogStar

def ell (r : ℝ) := 1 + log (1+r^2)
def zeta (r : ℝ) := r^2/(1+r^2)
def compact (r : ℝ) := zeta r/(16*ell r)
def rate (r : ℝ) := r / (16*(1+r^2)*ell r*(1-2*compact r))
def clock (r : ℝ) := ∫ t in (0:ℝ)..r, rate t
def lapse (r : ℝ) := exp (clock r)
def surplus (r : ℝ) := clock r - log (ell r)/32

lemma ell_lower (r : ℝ) : 1 ≤ ell r :=
  le_add_of_nonneg_right (log_nonneg (by nlinarith : 1 ≤ 1+r^2))

lemma ell_pos (r : ℝ) : 0 < ell r := zero_lt_one.trans_le (ell_lower r)

lemma compact_eq {r : ℝ} (hr : 0 ≤ r) : star.u (r^3) = compact r := by
  rw [u_formula (pow_nonneg hr 3),Z,L,radius_of_cube hr]
  rfl

lemma compact_lo (r : ℝ) : 0 ≤ compact r := by
  have := ell_pos r
  unfold compact zeta
  positivity

lemma compact_hi (r : ℝ) : compact r*ell r ≤ 1/16 := by
  have := ell_pos r
  unfold compact zeta
  field_simp
  linarith

lemma safe (r : ℝ) : 7/8 ≤ 1-2*compact r := by
  nlinarith [compact_lo r,compact_hi r,ell_lower r]

lemma ell_d (r : ℝ) : HasDerivAt ell (2*r/(1+r^2)) r := by
  convert ((((hasDerivAt_id' r).pow 2).const_add 1).log
    (by simp; positivity)).const_add 1 using 1
  norm_num

lemma rate_cont : Continuous rate := by
  have hl : Continuous ell := continuous_iff_continuousAt.mpr fun x => (ell_d x).continuousAt
  have hz : Continuous zeta :=
    (continuous_id.pow 2).div (continuous_const.add (continuous_id.pow 2))
      (fun x => by simp; positivity)
  have hu : Continuous compact :=
    hz.div (continuous_const.mul hl) (fun x => by have := ell_pos x; positivity)
  unfold rate
  exact continuous_id.div (((continuous_const.mul
    (continuous_const.add (continuous_id.pow 2))).mul hl).mul
      (continuous_const.sub (continuous_const.mul hu))) (fun x => by
        have := ell_pos x
        have : 0 < 1-2*compact x := by linarith [safe x]
        positivity)

theorem clock_d (r : ℝ) : HasDerivAt clock (rate r) r :=
  intervalIntegral.integral_hasDerivAt_right (rate_cont.intervalIntegrable _ _)
    (rate_cont.stronglyMeasurableAtFilter _ _) rate_cont.continuousAt

theorem clock_equation {r : ℝ} (hr : 0 < r) :
    HasDerivAt (fun t => log (lapse t))
      (star.u (r^3)/(r*(1-2*star.u (r^3)))) r := by
  simp only [lapse,Real.log_exp,compact_eq hr.le]
  refine (clock_d r).congr_deriv ?_
  have := ell_pos r
  have : 0 < 1-2*compact r := by linarith [safe r]
  rw [rate,show compact r/(r*(1-2*compact r)) = zeta r/(16*ell r)/(r*(1-2*compact r)) from rfl]
  unfold zeta
  field_simp

theorem normalized : lapse 0 = 1 ∧ ∀ r, 0 < lapse r :=
  ⟨by simp [lapse,clock],fun _ => Real.exp_pos _⟩

lemma surplus_d (r : ℝ) :
    HasDerivAt surplus (2*compact r*rate r) r := by
  refine ((clock_d r).sub (((ell_d r).log (ell_pos r).ne').div_const 32)).congr_deriv ?_
  have := ell_pos r
  have : 0 < 1-2*compact r := by linarith [safe r]
  unfold rate
  field_simp
  ring

lemma surplus_le {r : ℝ} (hr : 0 ≤ r) :
    2*compact r*rate r ≤ (2*r/(1+r^2))/ell r^2 := by
  have := ell_pos r
  have : 0 < 1-2*compact r := by linarith [safe r]
  unfold rate
  field_simp
  nlinarith [mul_le_mul_of_nonneg_right (compact_hi r) hr,
    mul_le_mul_of_nonneg_right (safe r) hr]

lemma increasing : MonotoneOn surplus (Ici 0) := by
  refine monotoneOn_of_hasDerivWithinAt_nonneg (convex_Ici _) (f' := fun r =>
    2*compact r*rate r) (fun x _ => (surplus_d x).continuousAt.continuousWithinAt)
    (fun x _ => (surplus_d x).hasDerivWithinAt) ?_
  intro x hx
  have h0 : 0 ≤ x := interior_subset hx
  have := ell_pos x
  have : 0 < 1-2*compact x := by linarith [safe x]
  have := compact_lo x
  unfold rate
  positivity

lemma bounded {r : ℝ} (hr : 0 ≤ r) : surplus r ≤ 1 := by
  have d (x : ℝ) := (surplus_d x).add ((ell_d x).inv (ell_pos x).ne')
  have h : AntitoneOn (fun x => surplus x + (ell x)⁻¹) (Ici 0) := by
    refine antitoneOn_of_hasDerivWithinAt_nonpos (convex_Ici _)
      (f' := fun x => 2*compact x*rate x + -(2*x/(1+x^2))/ell x^2)
      (fun x _ => (d x).continuousAt.continuousWithinAt)
      (fun x _ => (d x).hasDerivWithinAt) ?_
    intro x hx
    simp only [neg_div]
    linarith [surplus_le (show (0:ℝ) ≤ x from interior_subset hx)]
  have hh := h (le_refl (0:ℝ)) hr hr
  have h0 : surplus 0 + (ell 0)⁻¹ = 1 := by simp [surplus,clock,ell]
  exact (le_add_of_nonneg_right (inv_nonneg.mpr (ell_pos r).le)).trans (hh.trans h0.le)

theorem growth :
    ∃ c : ℝ, 0 < c ∧ Tendsto (fun r => lapse r/(ell r)^((1:ℝ)/32)) atTop (𝓝 c) := by
  let F := fun r : ℝ => surplus (max r 0)
  have hm : Monotone F := fun x y h =>
    increasing (le_max_right x 0) (le_max_right y 0) (max_le_max h le_rfl)
  have hb : BddAbove (range F) := ⟨1, by rintro _ ⟨r,rfl⟩; exact bounded (le_max_right r 0)⟩
  refine ⟨_,exp_pos _,(Real.continuous_exp.continuousAt.tendsto.comp (tendsto_atTop_ciSup hm hb)).congr' ?_⟩
  filter_upwards [eventually_ge_atTop (0:ℝ)] with r hr
  simp [F,max_eq_left hr,surplus,lapse,exp_sub,Real.rpow_def_of_pos (ell_pos r),div_eq_mul_inv]

theorem no_outer_normalization {c : ℝ} (hc : 0 < c) :
    Tendsto (fun r => c*lapse r) atTop atTop := by
  obtain ⟨a,ha,h⟩ := growth
  have h1 : Tendsto ell atTop atTop := tendsto_atTop_add_const_left _ 1
    (Real.tendsto_log_atTop.comp (tendsto_atTop_add_const_left _ 1
      (tendsto_pow_atTop (by decide : 2 ≠ 0))))
  have h2 := (tendsto_rpow_atTop (by norm_num : (0:ℝ) < 1/32)).comp h1
  have hh := (h.pos_mul_atTop ha h2).const_mul_atTop hc
  exact hh.congr (fun r => by
    simp only [Function.comp_apply]
    rw [div_mul_cancel₀ _ (Real.rpow_pos_of_pos (ell_pos r) _).ne'])

end LogStar

end SymmetryOrder.Radial

end
