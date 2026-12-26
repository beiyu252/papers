import SymmetryOrder.Gravity.Signals

noncomputable section

open Filter Set MeasureTheory Real
open scoped Topology ENNReal NNReal

namespace SymmetryOrder.Radial

/-!
# Finite branch of (24)

The main term is evaluated in the dilated volume coordinate x = k t.
The error from the density is evaluated in the undilated coordinate.
The two domination arguments are independent.
-/

def kernel (M x : ℝ) := phi (M/x)

lemma kernel_repr {M x : ℝ} (hM : 0 < M) (hx : 0 < x) :
    kernel M x = (1+(M⁻¹*x)^2)⁻¹ := by
  unfold kernel phi
  have ha : 0 < 1+(M/x)^2 := by positivity
  have hb : 0 < 1+(M⁻¹*x)^2 := by positivity
  field_simp
  ring

theorem kernel_int {M : ℝ} (hM : 0 ≤ M) : IntegrableOn (kernel M) (Ioi 0) := by
  rcases hM.eq_or_lt with h|h
  · subst M
    have e : kernel 0 = (0 : ℝ → ℝ) := by funext x; simp [kernel, phi]
    rw [e]; exact integrable_zero _ _ _
  · have hi := (integrableOn_Ioi_comp_mul_left_iff
      (fun t : ℝ => (1+t^2)⁻¹) 0 (inv_pos.mpr h)).mpr
        integrable_inv_one_add_sq.integrableOn
    apply Integrable.congr hi
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx using (kernel_repr h hx).symm

theorem kernel_value {M : ℝ} (hM : 0 ≤ M) :
    ∫ x in Ioi (0:ℝ), kernel M x = M*(π/2) := by
  rcases hM.eq_or_lt with h|h
  · subst M
    simp [kernel,phi]
  · calc
      _ = ∫ x in Ioi (0:ℝ), (1+(M⁻¹*x)^2)⁻¹ :=
        setIntegral_congr_fun measurableSet_Ioi (fun x hx => kernel_repr h hx)
      _ = _ := by
        rw [integral_comp_mul_left_Ioi (fun t : ℝ => (1+t^2)⁻¹) 0 (inv_pos.mpr h)]
        simp

lemma tends_zero_by_const {f : ℝ → ℝ} {b : ℝ} (hh : ∀ k : ℝ, 0 < k → |f k| ≤ b/k) :
    Tendsto f atTop (𝓝 0) := by
  have he : Tendsto (fun k : ℝ => b/k) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop tendsto_id
  apply squeeze_zero_norm' _ he
  filter_upwards [eventually_gt_atTop (0:ℝ)] with k hk using by
    simpa only [Real.norm_eq_abs] using hh k hk

namespace Cluster
variable {G : ℝ} (C : Cluster G) {M : ℝ}

theorem p_integrable (h : Tendsto C.m atTop (𝓝 M)) : IntegrableOn C.p (Ioi 0) :=
  integrableOn_Ioi_deriv_of_nonneg (C.cm 0 (by simp)) C.deriv C.density h

theorem p_integral (h : Tendsto C.m atTop (𝓝 M)) :
    ∫ x in Ioi (0:ℝ), C.p x = M := by
  rw [integral_Ioi_of_hasDerivAt_of_nonneg (C.cm 0 (by simp)) C.deriv C.density h,
    C.center,sub_zero]

theorem limit_nn (h : Tendsto C.m atTop (𝓝 M)) : 0 ≤ M := by
  simpa [C.center] using C.upper h (le_refl 0)

def dilate (k t : ℝ) := C.weight (k*t) * phi (C.m (k*t)/t)

theorem dilate_cont {k : ℝ} (hk : 0 < k) : ContinuousOn (C.dilate k) (Ioi 0) := by
  have himg : MapsTo (fun x => k*x) (Ioi (0:ℝ)) (Ioi (0:ℝ)) :=
    fun _ hx => mul_pos hk hx
  have hh : ContinuousOn (fun t => k*t) (Ioi (0:ℝ)) := continuousOn_const.mul continuousOn_id
  exact (C.w_cont.comp hh himg).mul (phi_cont.comp_continuousOn
    (((C.cm.mono Ioi_subset_Ici_self).comp hh himg).div continuousOn_id
      (fun t ht => (show 0 < t from ht).ne')))

theorem dilate_bound (h : Tendsto C.m atTop (𝓝 M)) {k t : ℝ} (hk : 0 < k) (ht : 0 < t) :
    ‖C.dilate k t‖ ≤ 2 * kernel M t := by
  have hp := mul_pos hk ht
  have hn := C.mass_nn hp.le
  rw [dilate, Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (C.w_nn hp) (phi_nonneg _))]
  exact mul_le_mul (C.w_hi hp)
    (phi_mono (div_nonneg hn ht.le) (div_le_div_of_nonneg_right (C.upper h hp.le) ht.le))
    (phi_nonneg _) (by norm_num)

theorem dilate_limit (h : Tendsto C.m atTop (𝓝 M)) {t : ℝ} (ht : 0 < t) :
    Tendsto (fun k => C.dilate k t) atTop (𝓝 (kernel M t)) := by
  have hh : Tendsto (fun k : ℝ => k*t) atTop atTop := tendsto_id.atTop_mul_const ht
  have hp := (phi_cont.tendsto (M/t)).comp ((h.comp hh).div_const t)
  simpa [Function.comp_def, dilate, kernel] using ((C.w_infty h).comp hh).mul hp

theorem ref_scaled {k : ℝ} (hk : 0 < k) :
    ∀ t ∈ Ioi (0:ℝ), C.dilate k t = k * C.ref k (k*t) := by
  intro t ht
  have he : k * (C.m (k*t)/(k*t)) = C.m (k*t)/t := by
    have h : 0 < t := ht
    field_simp
  rw [ref,he,mul_div_cancel₀ _ hk.ne']
  rfl

theorem ref_integrable (h : Tendsto C.m atTop (𝓝 M)) {k : ℝ} (hk : 0 < k) :
    IntegrableOn (C.ref k) (Ioi 0) := by
  have hi : IntegrableOn (C.dilate k) (Ioi 0) := by
    apply Integrable.mono' (Integrable.const_mul (kernel_int (C.limit_nn h)) 2)
      ((C.dilate_cont hk).aestronglyMeasurable measurableSet_Ioi)
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with t ht using C.dilate_bound h hk ht
  have he : IntegrableOn (fun x => C.ref k (k*x)) (Ioi 0) := by
    apply Integrable.congr (Integrable.div_const hi k)
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
    rw [C.ref_scaled hk x hx, mul_div_cancel_left₀ _ hk.ne']
  simpa using (integrableOn_Ioi_comp_mul_left_iff (C.ref k) 0 hk).mp he

theorem ref_limit (h : Tendsto C.m atTop (𝓝 M)) :
    Tendsto (fun k => ∫ x in Ioi (0:ℝ), C.ref k x) atTop (𝓝 (M*(π/2))) := by
  rw [← kernel_value (C.limit_nn h)]
  have hd : Tendsto (fun k => ∫ t in Ioi (0:ℝ), C.dilate k t)
      atTop (𝓝 (∫ t in Ioi (0:ℝ), kernel M t)) := by
    apply tendsto_integral_filter_of_dominated_convergence (fun t => 2 * kernel M t)
    · filter_upwards [eventually_gt_atTop (0:ℝ)] with k hk
      exact (C.dilate_cont hk).aestronglyMeasurable measurableSet_Ioi
    · filter_upwards [eventually_gt_atTop (0:ℝ)] with k hk
      filter_upwards [ae_restrict_mem measurableSet_Ioi] with t ht using C.dilate_bound h hk ht
    · exact Integrable.const_mul (kernel_int (C.limit_nn h)) 2
    · filter_upwards [ae_restrict_mem measurableSet_Ioi] with t ht using C.dilate_limit h ht
  refine hd.congr' ?_
  filter_upwards [eventually_gt_atTop (0:ℝ)] with k hk
  calc
    _ = ∫ t in Ioi (0:ℝ), k * C.ref k (k*t) :=
      setIntegral_congr_fun measurableSet_Ioi (C.ref_scaled hk)
    _ = _ := by
      rw [integral_const_mul, integral_comp_mul_left_Ioi (C.ref k) 0 hk, mul_zero,
        smul_eq_mul, ← mul_assoc, mul_inv_cancel₀ hk.ne', one_mul]

/-- Two different controls: the mass derivative controls the tail,
while O(1/k) handles each fixed point. -/
theorem vanish (h : Tendsto C.m atTop (𝓝 M)) (F : ℝ → ℝ → ℝ)
    (hc : ∀ k, ContinuousOn (F k) (Ioi 0))
    (hb : ∀ k x, 0 < k → 0 < x → |F k x| ≤ 2*C.p x)
    (ht : ∀ k x, 0 < k → 0 < x → |F k x| ≤ 2/k) :
    (∀ k, 0 < k → IntegrableOn (F k) (Ioi 0)) ∧
    Tendsto (fun k => ∫ x in Ioi (0:ℝ), F k x) atTop (𝓝 0) := by
  have hi : IntegrableOn (fun x => 2*C.p x) (Ioi 0) :=
    Integrable.const_mul (C.p_integrable h) 2
  have hf (k : ℝ) (hk : 0 < k) :
      ∀ᵐ x ∂volume.restrict (Ioi (0:ℝ)), ‖F k x‖ ≤ 2*C.p x := by
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx using by
      rw [Real.norm_eq_abs]; exact hb k x hk hx
  refine ⟨fun k hk => Integrable.mono' hi ((hc k).aestronglyMeasurable measurableSet_Ioi)
    (hf k hk), ?_⟩
  conv in 𝓝 (0:ℝ) => rw [← integral_zero (μ := volume.restrict (Ioi (0:ℝ))) (G := ℝ)]
  apply tendsto_integral_filter_of_dominated_convergence (fun x => 2*C.p x)
  · exact Eventually.of_forall fun k => (hc k).aestronglyMeasurable measurableSet_Ioi
  · filter_upwards [eventually_gt_atTop (0:ℝ)] with k hk using hf k hk
  · exact hi
  · filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
    exact tends_zero_by_const (b := 2) fun k hk => ht k x hk hx

theorem sym_vanish (h : Tendsto C.m atTop (𝓝 M)) :
    (∀ k, 0 < k → IntegrableOn (C.sym k) (Ioi 0)) ∧
    Tendsto (fun k => ∫ x in Ioi (0:ℝ), C.sym k x) atTop (𝓝 0) := by
  apply C.vanish h C.sym C.sym_cont
  · intro k x hk hx
    rw [abs_of_nonneg (C.sym_nn hk hx), sym, div_le_iff₀ hk]
    have hp := C.density x hx
    have he : √2 ≤ (2:ℝ) := by nlinarith [Real.sq_sqrt (show (0:ℝ) ≤ 2 by norm_num)]
    calc
      _ ≤ 2 * (√2*k*C.p x/2) :=
        mul_le_mul (C.w_hi hx) (phi_le_half (by positivity)) (phi_nonneg _) (by norm_num)
      _ = √2*(C.p x*k) := by ring
      _ ≤ _ := by rw [mul_assoc 2]; gcongr
  · intro k x hk hx
    rw [abs_of_nonneg (C.sym_nn hk hx),sym]
    apply div_le_div_of_nonneg_right _ hk.le
    simpa only [mul_one] using mul_le_mul (C.w_hi hx)
      (phi_le_one (√2*k*C.p x)) (phi_nonneg _) (by norm_num : (0:ℝ) ≤ 2)

def correction (k x : ℝ) := C.ord k x - C.ref k x

theorem corr_abs (k : ℝ) {x : ℝ} (hk : 0 < k) (hx : 0 < x) :
    |C.correction k x| =
    C.weight x * |phi (k*(C.m x/x-C.p x)) - phi (k*(C.m x/x))| / k := by
  rw [correction, ord, ref, ← sub_div, ← mul_sub, abs_div, abs_mul,
    abs_of_pos hk, abs_of_nonneg (C.w_nn hx)]

theorem corr_vanish (h : Tendsto C.m atTop (𝓝 M)) :
    (∀ k, 0 < k → IntegrableOn (C.correction k) (Ioi 0)) ∧
    Tendsto (fun k => ∫ x in Ioi (0:ℝ), C.correction k x) atTop (𝓝 0) := by
  apply C.vanish h C.correction (fun k => (C.ord_cont k).sub (C.ref_cont k))
  · intro k x hk hx
    rw [C.corr_abs k hk hx,div_le_iff₀ hk]
    have hp := C.density x hx
    have he : |k*(C.m x/x-C.p x)-k*(C.m x/x)| = k*C.p x := by
      rw [show k*(C.m x/x-C.p x)-k*(C.m x/x) = -(k*C.p x) by ring,
        abs_neg, abs_of_nonneg (mul_nonneg hk.le hp)]
    calc
      _ ≤ 2 * |k*(C.m x/x-C.p x)-k*(C.m x/x)| :=
        mul_le_mul (C.w_hi hx) (phi_lip _ _) (abs_nonneg _) (by norm_num)
      _ = _ := by rw [he]; ring
  · intro k x hk hx
    rw [C.corr_abs k hk hx]
    have h1 (a b : ℝ) : |phi a - phi b| ≤ 1 := by
      apply abs_le.mpr
      constructor <;> linarith [phi_nonneg a, phi_nonneg b, phi_le_one a, phi_le_one b]
    apply div_le_div_of_nonneg_right _ hk.le
    exact (mul_le_of_le_one_right (C.w_nn hx) (h1 _ _)).trans (C.w_hi hx)

theorem ord_integrable (h : Tendsto C.m atTop (𝓝 M)) {k : ℝ} (hk : 0 < k) :
    IntegrableOn (C.ord k) (Ioi 0) := by
  have hi := Integrable.add ((C.corr_vanish h).1 k hk) (C.ref_integrable h hk)
  apply Integrable.congr hi
  exact Eventually.of_forall fun x => by simp [correction]

theorem ord_limit (h : Tendsto C.m atTop (𝓝 M)) :
    Tendsto (fun k => ∫ x in Ioi (0:ℝ), C.ord k x) atTop (𝓝 (M*(π/2))) := by
  have hi := (C.corr_vanish h).2.add (C.ref_limit h)
  rw [zero_add] at hi
  refine hi.congr' ?_
  filter_upwards [eventually_gt_atTop (0:ℝ)] with k hk
  simp only [correction]
  rw [integral_sub (C.ord_integrable h hk) (C.ref_integrable h hk),sub_add_cancel]

theorem finite_coefficients (h : Tendsto C.m atTop (𝓝 M)) :
    Tendsto (fun k => integralPlus (C.sym k)) atTop (𝓝 0) ∧
    Tendsto (fun k => integralPlus (C.ord k)) atTop
      (𝓝 (ENNReal.ofReal (M*(π/2)))) := by
  constructor
  · have h0 := ENNReal.tendsto_ofReal (C.sym_vanish h).2
    rw [ENNReal.ofReal_zero] at h0
    refine h0.congr' ?_
    filter_upwards [eventually_gt_atTop (0:ℝ)] with k hk
    exact (integralPlus_eq ((C.sym_vanish h).1 k hk) (fun _ hx => C.sym_nn hk hx)).symm
  · refine (ENNReal.tendsto_ofReal (C.ord_limit h)).congr' ?_
    filter_upwards [eventually_gt_atTop (0:ℝ)] with k hk
    exact (integralPlus_eq (C.ord_integrable h hk) (fun _ hx => C.ord_nn hk hx)).symm

end Cluster

end SymmetryOrder.Radial

end
