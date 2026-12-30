import SymmetryOrder.Gravity.Moments

noncomputable section

open Filter Set MeasureTheory Real
open scoped Topology ENNReal NNReal

namespace SymmetryOrder.Radial

/-!
# Detector moments without a finiteness hypothesis

Only continuity on the open positive half-line is used. In particular the
value assigned to a center or to a detector at zero scale is irrelevant.
-/

def spectrum (w a : ℝ → ℝ) (s : ℝ) : ℝ≥0∞ :=
  integralPlus (fun x => 4*π/(3*s^3)*w x*phi (s^2*a x))

def logIntegral (D : ℝ → ℝ≥0∞) := ∫⁻ s in Ioi (0:ℝ), D s / ENNReal.ofReal s
def linearIntegral (D : ℝ → ℝ≥0∞) := ∫⁻ s in Ioi (0:ℝ), D s

lemma radial_swap {f : ℝ → ℝ → ℝ}
    (hc : ContinuousOn (Function.uncurry f) (Ioi (0:ℝ) ×ˢ Ioi (0:ℝ))) :
    (∫⁻ s in Ioi (0:ℝ), integralPlus (f s)) =
      ∫⁻ x in Ioi (0:ℝ), integralPlus (fun s => f s x) := by
  unfold integralPlus
  apply lintegral_lintegral_swap
  rw [Measure.prod_restrict]
  exact (ENNReal.continuous_ofReal.comp_continuousOn hc).aemeasurable
    (measurableSet_Ioi.prod measurableSet_Ioi)

lemma integralPlus_congr {f g : ℝ → ℝ} (h : ∀ x ∈ Ioi (0:ℝ), f x = g x) :
    integralPlus f = integralPlus g := by
  apply lintegral_congr_ae
  filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx using congrArg ENNReal.ofReal (h x hx)

def spectralDensity (n : ℕ) (w a : ℝ → ℝ) (s x : ℝ) :=
  (4*π/3*w x) * (phi (s^2*a x)/s^n)

theorem spectral_swap {a w : ℝ → ℝ} (hw : ContinuousOn w (Ioi 0))
    (ha : ContinuousOn a (Ioi 0)) (hn : ∀ x ∈ Ioi (0:ℝ), 0 ≤ w x) (n : ℕ)
    (L : ℝ → ℝ)
    (hL : ∀ x ∈ Ioi (0:ℝ), integralPlus (fun s => phi (s^2*a x)/s^n) =
      ENNReal.ofReal (L x)) :
    (∫⁻ s in Ioi (0:ℝ), integralPlus (spectralDensity n w a s)) =
    integralPlus (fun x => 4*π/3*w x*L x) := by
  have hc : ContinuousOn (Function.uncurry (spectralDensity n w a))
      (Ioi (0:ℝ) ×ˢ Ioi (0:ℝ)) := by
    have hs : ContinuousOn (@Prod.fst ℝ ℝ) (Ioi (0:ℝ) ×ˢ Ioi (0:ℝ)) := continuous_fst.continuousOn
    have h2 : MapsTo (@Prod.snd ℝ ℝ) (Ioi (0:ℝ) ×ˢ Ioi (0:ℝ)) (Ioi (0:ℝ)) := fun _ h => h.2
    exact (continuousOn_const.mul (hw.comp continuous_snd.continuousOn h2)).mul
      ((phi_cont.comp_continuousOn ((hs.pow 2).mul (ha.comp continuous_snd.continuousOn h2))).div
        (hs.pow n) (fun p hp => pow_ne_zero _ (show 0 < p.1 from hp.1).ne'))
  rw [radial_swap hc]
  apply lintegral_congr_ae
  filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
  have hp : 0 ≤ 4*π/3*w x := mul_nonneg (by positivity) (hn x hx)
  change integralPlus (fun s => 4*π/3*w x*(phi (s^2*a x)/s^n)) =
    ENNReal.ofReal (4*π/3*w x*L x)
  rw [integralPlus_const (g := fun s => phi (s^2*a x)/s^n) hp (fun _ _ => rfl),
    hL _ hx, ENNReal.ofReal_mul hp]

theorem linear_formula {a w : ℝ → ℝ} (hw : ContinuousOn w (Ioi 0))
    (ha : ContinuousOn a (Ioi 0)) (hn : ∀ x ∈ Ioi (0:ℝ), 0 ≤ w x)
    (hp : ∀ x ∈ Ioi (0:ℝ), 0 ≤ a x) :
    linearIntegral (spectrum w a) =
      ENNReal.ofReal (π^2/3) * integralPlus (fun x => w x*a x) := by
  have h1 : ∀ s ∈ Ioi (0:ℝ), spectrum w a s =
      integralPlus (spectralDensity 3 w a s) := by
    intro s _
    apply integralPlus_congr
    intro x _
    unfold spectralDensity
    ring
  unfold linearIntegral
  rw [lintegral_congr_ae ((ae_restrict_mem measurableSet_Ioi).mono h1)]
  rw [spectral_swap hw ha hn 3 (fun x => π/4*a x) (fun x hx => scale_linear (hp x hx))]
  apply integralPlus_const (by positivity)
  intro x _
  ring

theorem log_formula {a w : ℝ → ℝ} (hw : ContinuousOn w (Ioi 0))
    (ha : ContinuousOn a (Ioi 0)) (hn : ∀ x ∈ Ioi (0:ℝ), 0 ≤ w x)
    (hp : ∀ x ∈ Ioi (0:ℝ), 0 ≤ a x) :
    logIntegral (spectrum w a) =
      ENNReal.ofReal (4*π/3*kappa) * integralPlus (fun x => w x*(a x*√(a x))) := by
  have h1 : ∀ s ∈ Ioi (0:ℝ), spectrum w a s / ENNReal.ofReal s =
      integralPlus (spectralDensity 4 w a s) := by
    intro s hs
    have hh : 0 < s := hs
    rw [ENNReal.div_eq_inv_mul,← ENNReal.ofReal_inv_of_pos hh]
    symm
    apply integralPlus_const (by positivity)
    intro x _
    unfold spectralDensity
    field_simp
  unfold logIntegral
  rw [lintegral_congr_ae ((ae_restrict_mem measurableSet_Ioi).mono h1)]
  rw [spectral_swap hw ha hn 4 (fun x => kappa*(a x*√(a x))) (fun x hx => scale_log (hp x hx))]
  apply integralPlus_const (by unfold kappa; positivity)
  intro x _
  ring

namespace Cluster
variable {G : ℝ} (C : Cluster G)

/-- The physical q-weighted detector. Multiplication of the proper volume
by q cancels exactly q⁻¹ (never a zero times infinity). -/
def weighted (s : ℝ) := spectrum (fun x => C.q x*C.weight x) (fun x => |C.A x|) s

theorem a_nn {x : ℝ} (hx : 0 < x) : 0 ≤ C.A x :=
  mul_nonneg (mul_nonneg (by norm_num) C.grav.le) (C.density x hx)

theorem a_cont : ContinuousOn C.A (Ioi 0) := continuousOn_const.mul C.cp

theorem b_cont : ContinuousOn C.B (Ioi 0) :=
  continuousOn_const.mul (((C.cm.mono Ioi_subset_Ici_self).div continuousOn_id
    (fun x hx => (show 0 < x from hx).ne')).sub C.cp)

theorem q_cancel {x : ℝ} (hx : 0 < x) : C.q x*C.weight x = 1 :=
  mul_inv_cancel₀ (C.q_pos hx).ne'

theorem mass_integral : integralPlus C.p = C.energy := by
  rcases C.mass_dichotomy with ⟨M,hm⟩|hu
  · rw [integralPlus_eq (C.p_integrable hm) C.density, C.p_integral hm, C.energy_of_limit hm]
  · rw [C.energy_of_unbounded hu]
    have hh : Tendsto (fun x => C.m x - C.m 1) atTop atTop :=
      tendsto_atTop_add_const_right _ _ hu |>.congr'
        (Eventually.of_forall fun x => (sub_eq_add_neg (C.m x) (C.m 1)).symm)
    apply top_unique
    apply le_of_tendsto (ENNReal.tendsto_ofReal_atTop.comp hh)
    filter_upwards [eventually_ge_atTop (1:ℝ)] with x hx
    exact lower_of_interval one_pos hx C.cp C.density C.cp C.deriv (fun _ _ => le_rfl)

theorem weighted_formula :
    linearIntegral C.weighted = ENNReal.ofReal (2*π^2*G/3)*C.energy := by
  have hg := C.grav
  have hw : ContinuousOn (fun x => C.q x*C.weight x) (Ioi 0) :=
    continuousOn_const.congr (fun _ hx => C.q_cancel hx)
  have hn : ∀ x ∈ Ioi (0:ℝ), 0 ≤ C.q x*C.weight x :=
    fun _ hx => by rw [C.q_cancel hx]; exact zero_le_one
  unfold weighted
  rw [linear_formula hw C.a_cont.abs hn (fun _ _ => abs_nonneg _)]
  have h : integralPlus (fun x => C.q x*C.weight x*|C.A x|) =
      ENNReal.ofReal (2*G)*integralPlus C.p := by
    apply integralPlus_const (by positivity)
    intro x hx
    rw [C.q_cancel hx,one_mul,abs_of_nonneg (C.a_nn hx)]
    rfl
  rw [h,C.mass_integral,← mul_assoc,← ENNReal.ofReal_mul (by positivity : 0 ≤ π^2/3)]
  congr 2
  ring

theorem weighted_recovery :
    ENNReal.ofReal (3/(2*π^2*G))*linearIntegral C.weighted = C.energy := by
  have hG := C.grav
  rw [C.weighted_formula, ← mul_assoc, ← ENNReal.ofReal_mul (by positivity : 0 ≤ 3/(2*π^2*G)),
    show 3/(2*π^2*G)*(2*π^2*G/3) = 1 by field_simp, ENNReal.ofReal_one, one_mul]

theorem ds_linear :
    linearIntegral C.DS = ENNReal.ofReal (2*π^2*G/3) *
      integralPlus (fun x => C.weight x*C.p x) := by
  have hg := C.grav
  change linearIntegral (spectrum C.weight (fun x => |C.A x|)) = _
  rw [linear_formula C.w_cont C.a_cont.abs (fun _ h => C.w_nn h) (fun _ _ => abs_nonneg _)]
  have he : integralPlus (fun x => C.weight x*|C.A x|) =
      ENNReal.ofReal (2*G)*integralPlus (fun x => C.weight x*C.p x) := by
    apply integralPlus_const (by positivity)
    intro x hx
    rw [abs_of_nonneg (C.a_nn hx),A]
    ring
  rw [he, ← mul_assoc, ← ENNReal.ofReal_mul (by positivity : 0 ≤ π^2/3)]
  congr 2
  ring

theorem linear_criterion : C.energy ≠ ∞ ↔ linearIntegral C.DS ≠ ∞ := by
  rw [C.ds_linear]
  constructor
  · intro hf
    apply ENNReal.mul_ne_top ENNReal.ofReal_ne_top
    have h : integralPlus (fun x => C.weight x*C.p x) ≤
        ENNReal.ofReal 2 * integralPlus C.p := by
      rw [← integralPlus_const (f := fun x => 2*C.p x)
        (by norm_num : (0:ℝ) ≤ 2) (fun _ _ => rfl)]
      exact integralPlus_mono fun _ hx => mul_le_mul_of_nonneg_right (C.w_hi hx) (C.density _ hx)
    rw [C.mass_integral] at h
    exact (lt_of_le_of_lt h (lt_top_iff_ne_top.mpr (ENNReal.mul_ne_top ENNReal.ofReal_ne_top hf))).ne
  · intro hn htop
    have hl : C.energy ≤ integralPlus (fun x => C.weight x*C.p x) := by
      rw [← C.mass_integral]
      exact integralPlus_mono fun _ hx => le_mul_of_one_le_left (C.density _ hx) (C.w_lo hx)
    rw [htop] at hl
    have hg := C.grav
    exact hn ((congrArg (fun b => ENNReal.ofReal (2*π^2*G/3)*b) (top_unique hl)).trans
      (ENNReal.mul_top (ENNReal.ofReal_ne_zero_iff.mpr (by positivity))))

theorem logS : logIntegral C.DS =
    ENNReal.ofReal (4*π/3*kappa) * integralPlus (fun x => C.weight x*(|C.A x| * √|C.A x|)) :=
  log_formula C.w_cont C.a_cont.abs (fun _ h => C.w_nn h) (fun _ _ => abs_nonneg _)

theorem logO : logIntegral C.DO =
    ENNReal.ofReal (4*π/3*kappa) * integralPlus (fun x => C.weight x*(|C.B x| * √|C.B x|)) :=
  log_formula C.w_cont C.b_cont.abs (fun _ h => C.w_nn h) (fun _ _ => abs_nonneg _)

/-- Theorem 4: all three measurements and the unresolved total have one value,
in the extended nonnegative reals. No extra premise on integrability or limits. -/
theorem mass_identity :
    Tendsto (fun x => ENNReal.ofReal (C.spinMass x)) atTop (𝓝 C.energy) ∧
    ENNReal.ofReal (3/(2*π^2*G))*linearIntegral C.weighted = C.energy ∧
    Tendsto (estimate G C.DO) atTop (𝓝 C.energy) ∧
    Tendsto (estimate G C.total) atTop (𝓝 C.energy) :=
  ⟨C.spin_limit,C.weighted_recovery,C.recover_order,C.recover⟩

theorem finiteness_tests :
    (C.energy ≠ ∞ ↔ linearIntegral C.DS ≠ ∞) ∧
    (C.energy ≠ ∞ ↔ tailBound C.DO) ∧ (C.energy ≠ ∞ ↔ tailBound C.total) :=
  ⟨C.linear_criterion,C.order_criterion,C.total_criterion⟩

end Cluster

end SymmetryOrder.Radial

end
