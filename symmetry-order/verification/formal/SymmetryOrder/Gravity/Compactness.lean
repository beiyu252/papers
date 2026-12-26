import SymmetryOrder.Gravity.Tail

noncomputable section

open Filter Set MeasureTheory Real
open scoped Topology ENNReal NNReal

namespace SymmetryOrder.Radial

/-! # From the tail integral to asymptotic compactness -/

def sharpConstant := 8*π^2/(3*holder)
theorem sharp_pos : 0 < sharpConstant := by have := holder_pos; unfold sharpConstant; positivity

namespace Cluster

variable {G : ℝ} (C : Cluster G)

theorem pointwise_lower {x y : ℝ} (hy : 0 < y) (hx : y < x) :
    power32 (2*G*C.m y) / holder * decayKernel x ≤ C.tailDensity x := by
  have hp := hy.trans hx
  have h1 : 0 ≤ 2*G*C.m y := by have := C.grav; have := C.mass_nn hy.le; positivity
  have h2 : 2*G*C.m y/x ≤ |C.A x|+√2*|C.B x| := by
    have hu := C.mono hy.le hp.le hx.le
    have h3 : 2*G*C.m y/x ≤ C.curvature x :=
      div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left hu (by have := C.grav; positivity)) hp.le
    exact h3.trans (by
      linarith [(C.curvature_split hp).2.1,le_abs_self (C.A x),
        mul_le_mul_of_nonneg_left (le_abs_self (C.B x)) (Real.sqrt_nonneg 2)])
  calc
    _ = power32 (2*G*C.m y/x) / holder := by
      rw [power32_div h1,decayKernel,show power32 x = x*√x from rfl]
      ring
    _ ≤ power32 |C.A x| + power32 |C.B x| :=
      (div_le_iff₀' holder_pos).mpr
        ((power32_mono (div_nonneg h1 hp.le) h2).trans
          (sharp_holder (abs_nonneg _) (abs_nonneg _)))
    _ ≤ _ := le_mul_of_one_le_left (add_nonneg (power32_nn (abs_nonneg _))
             (power32_nn (abs_nonneg _))) (C.w_lo hp)

lemma constant_agrees {y : ℝ} (hy : 0 < y) :
    sharpConstant*power32 (C.u y) =
      4*π/3*kappa * (power32 (2*G*C.m y)/holder * (2/√y)) := by
  have hr := radius_pos hy
  have hg := C.grav
  have hm := C.mass_nn hy.le
  have ht := holder_pos
  have he : √y = power32 (radius y) := by
    apply (sq_eq_sq₀ (Real.sqrt_nonneg _) (power32_nn hr.le)).mp
    rw [Real.sq_sqrt hy.le,power32_sq hr.le,radius_cube hy.le]
  rw [he,u,power32_div (by positivity),mul_assoc 2 G,power32_mul (by norm_num : (0:ℝ) ≤ 2)]
  unfold sharpConstant kappa
  rw [show power32 2 = 2*√2 from rfl]
  have hh : 0 < power32 (radius y) := by unfold power32; positivity
  field_simp
  ring

/-- Equation (27), in the x = R³ coordinate and without a finiteness premise. -/
theorem tail_lower {y : ℝ} (hy : 0 < y) :
    ENNReal.ofReal (sharpConstant*power32 (C.u y)) ≤ C.T y := by
  have h0 : 0 ≤ power32 (2*G*C.m y)/holder := by
    have := C.grav
    have := C.mass_nn hy.le
    exact div_nonneg (power32_nn (by positivity)) holder_pos.le
  have h := tail_le (y := y)
    (f := fun x => power32 (2*G*C.m y)/holder*decayKernel x)
    (g := C.tailDensity) (fun _ hx => C.pointwise_lower hy hx)
  rw [tail_const _ h0,decay_integral hy] at h
  rw [C.constant_agrees hy,ENNReal.ofReal_mul (by unfold kappa; positivity),
    ENNReal.ofReal_mul h0]
  exact mul_le_mul_of_nonneg_left h (zero_le _)

theorem compactness_decay (hf : logIntegral C.DS + logIntegral C.DO ≠ ∞) :
    Tendsto C.u atTop (𝓝 0) := by
  have hh : Tendsto (fun y => ENNReal.ofReal (sharpConstant*power32 (C.u y))) atTop (𝓝 0) :=
    tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds (C.decay_of_finite hf)
      (Eventually.of_forall (fun _ => zero_le _))
      ((eventually_gt_atTop (0:ℝ)).mono (fun _ h => C.tail_lower h))
  have hr : Tendsto (fun y => power32 (C.u y)) atTop (𝓝 0) := by
    have h1 := ((ENNReal.tendsto_toReal ENNReal.zero_ne_top).comp hh).div_const sharpConstant
    rw [ENNReal.toReal_zero,zero_div] at h1
    apply h1.congr'
    filter_upwards [eventually_gt_atTop (0:ℝ)] with y hy
    simp only [Function.comp_apply]
    rw [ENNReal.toReal_ofReal (mul_nonneg sharp_pos.le (power32_nn (C.u_nn hy)))]
    exact mul_div_cancel_left₀ _ sharp_pos.ne'
  have he := radius_cont.continuousAt.tendsto.comp (hr.pow 2)
  rw [show (0:ℝ)^2 = 0 by norm_num,show radius 0 = 0 by simp [radius]] at he
  apply he.congr'
  filter_upwards [eventually_gt_atTop (0:ℝ)] with y hy
  simp only [Function.comp_apply,power32_sq (C.u_nn hy),radius_of_cube (C.u_nn hy)]

theorem weak_orbits (hf : logIntegral C.DS + logIntegral C.DO ≠ ∞) :
    Tendsto (fun x => C.m x / radius x) atTop (𝓝 0) ∧
    Tendsto C.speedSq atTop (𝓝 0) ∧ Tendsto C.spinSq atTop (𝓝 1) := by
  have h := C.compactness_decay hf
  have hg := C.grav
  refine ⟨?_,?_,?_⟩
  · simpa only [zero_div] using (h.div_const G).congr (f₂ := fun x => C.m x/radius x)
      (fun x => by unfold u; field_simp)
  · simpa [speedSq] using h.div (tendsto_const_nhds.sub (h.const_mul 2))
      (by norm_num : (1:ℝ)-2*0 ≠ 0)
  · have hh : Tendsto (fun y => 1-3*C.u y) atTop (𝓝 1) := by
      simpa using (tendsto_const_nhds (x := (1:ℝ))).sub (h.const_mul 3)
    exact hh.congr' ((eventually_gt_atTop (0:ℝ)).mono
      (fun _ hx => (C.spin_law hx).symm))

end Cluster

end SymmetryOrder.Radial

end
