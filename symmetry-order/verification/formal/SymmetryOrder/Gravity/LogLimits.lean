import SymmetryOrder.Gravity.FiniteInformation
import SymmetryOrder.Gravity.Units

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial

/-! # Exact asymptotics in (28) and the improper integral in §17 -/

open Real

theorem logarithmic_integral {X : ℝ} (hX : 1 < X) :
    IntegrableOn tailKernel (Ioi X) ∧
    (∫ x in Ioi X, tailKernel x) = 2/√(log X) := by
  let A := fun x : ℝ => -2/√(log x)
  have hd : ∀ x ∈ Ici X, HasDerivAt A (tailKernel x) x := by
    intro x hx
    have h := hX.trans_le hx
    have hp := zero_lt_one.trans h
    have hl := Real.log_pos h
    have hs := Real.sqrt_pos.mpr hl
    convert (hasDerivAt_const x (-2:ℝ)).div
      ((Real.hasDerivAt_log hp.ne').sqrt hl.ne') hs.ne' using 1
    unfold tailKernel
    field_simp
    simp [Real.sq_sqrt hl.le]
  have hi : Tendsto A atTop (𝓝 0) := by
    apply tendsto_const_nhds.div_atTop
    simpa only [Real.sqrt_eq_rpow] using
      (tendsto_rpow_atTop (by norm_num : (0:ℝ) < 1/2)).comp Real.tendsto_log_atTop
  have hs := integrableOn_Ioi_deriv_of_nonneg' hd (fun x hx => by
    have h := hX.trans hx
    have hp := zero_lt_one.trans h
    have hl := Real.log_pos h
    unfold tailKernel
    positivity) hi
  exact ⟨hs, (integral_Ioi_of_hasDerivAt_of_tendsto' hd hs hi).trans (by simp [A,neg_div])⟩

namespace LogStar

lemma L_infty : Tendsto L atTop atTop :=
  tendsto_atTop_add_const_left _ 1
    (Real.tendsto_log_atTop.comp (tendsto_atTop_add_const_left _ 1
      ((tendsto_pow_atTop (by decide : 2 ≠ 0)).comp radius_infty)))

lemma Z_limit : Tendsto Z atTop (𝓝 1) := by
  have h := (tendsto_const_nhds (x := (1:ℝ))).div_atTop
    (tendsto_atTop_add_const_left _ 1
      ((tendsto_pow_atTop (by decide : 2 ≠ 0)).comp radius_infty))
  have hh := (tendsto_const_nhds (x := (1:ℝ))).sub h
  rw [sub_zero] at hh
  refine hh.congr (fun x => ?_)
  simp only [Function.comp_apply,Z]
  field_simp
  ring

lemma part_limit : Tendsto part atTop (𝓝 (2/3)) := by
  have h := (tendsto_const_nhds (x := (1:ℝ))).div_atTop L_infty
  simpa only [add_zero,mul_one] using (Z_limit.const_mul (2/3)).mul (h.const_add 1)

lemma log_equivalent : Tendsto (fun x => 2*log (radius x) / L x) atTop (𝓝 1) := by
  have h := (tendsto_const_nhds (x := (1+log 2:ℝ))).div_atTop L_infty
  have hh := (tendsto_const_nhds (x := (1:ℝ))).sub h
  rw [sub_zero] at hh
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le' hh tendsto_const_nhds
  · filter_upwards [radius_infty.eventually (eventually_ge_atTop (1:ℝ))] with x hx
    have hr := zero_lt_one.trans_le hx
    have hu := Real.log_le_log (show 0 < 1+radius x^2 by positivity)
      (show 1+radius x^2 ≤ 2 * radius x^2 by nlinarith)
    rw [Real.log_mul (by norm_num) (by positivity),Real.log_pow] at hu
    have hl := L_pos x
    field_simp
    unfold L
    norm_num at hu
    linarith
  · filter_upwards [eventually_gt_atTop (0:ℝ)] with x hx
    have hp := radius_pos hx
    have hl := Real.log_le_log (pow_pos hp 2) (show radius x^2 ≤ 1+radius x^2 by linarith)
    rw [Real.log_pow] at hl
    norm_num at hl
    rw [div_le_iff₀ (L_pos x),one_mul,L]
    linarith

theorem mass_asymptotic :
    Tendsto (fun x => m x * (32*log (radius x))/radius x) atTop (𝓝 1) := by
  have h := Z_limit.mul log_equivalent
  rw [one_mul] at h
  apply h.congr'
  filter_upwards [eventually_gt_atTop (0:ℝ)] with x hx
  have := radius_pos hx
  have := L_pos x
  rw [mass_expression hx]
  field_simp
  ring

theorem scaling_identity {r : ℝ} (hr : 0 < r) :
    r*deriv (fun t => m (t^3)) r/m (r^3) =
      3-2*Z (r^3)*(1+1/L (r^3)) := by
  have hd := (mass_derivative (pow_pos hr 3)).comp r (h := fun t => t^3) ((hasDerivAt_id' r).pow 3)
  have hp := mean_pos (r^3)
  change r*deriv (m ∘ fun t => t^3) r/m (r^3) = _
  rw [hd.deriv]
  simp only [Nat.cast_ofNat,Nat.reduceSub,m,p,part]
  have := L_pos (r^3)
  field_simp

theorem elasticity :
    Tendsto (fun r => r*deriv (fun t => m (t^3)) r/m (r^3)) atTop (𝓝 1) := by
  have h := ((part_limit.comp (tendsto_pow_atTop (show 3 ≠ 0 by decide))).const_sub 1).const_mul 3
  norm_num at h
  apply h.congr'
  filter_upwards [eventually_gt_atTop (0:ℝ)] with x hx
  rw [scaling_identity hx,part]
  ring

theorem channels_order :
    Tendsto (fun x => radius x^2*L x*star.A x) atTop (𝓝 (1/24)) ∧
    Tendsto (fun x => radius x^2*L x*star.B x) atTop (𝓝 (√2/24)) := by
  constructor
  · have h := (Z_limit.mul (part_limit.const_sub 1)).div_const 8
    norm_num at h
    apply h.congr
    intro x
    change _ = radius x^2 * L x * (2*1*p x)
    have := L_pos x
    rw [p,mean_eq,Z]
    field_simp
    ring
  · have h := (Z_limit.mul part_limit).const_mul (√2/16)
    rw [show √2/16*(1*(2/3)) = √2/24 by ring] at h
    apply h.congr'
    filter_upwards [eventually_gt_atTop (0:ℝ)] with x hx
    change _ = radius x^2 * L x * (√2*1*(m x/x-p x))
    have := L_pos x
    rw [m,p,mean_eq,Z]
    field_simp
    ring

end LogStar

end Radial

end SymmetryOrder

end
