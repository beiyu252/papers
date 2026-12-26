import SymmetryOrder.Gravity.Lapse

noncomputable section

open Filter Set MeasureTheory Real
open scoped Topology ENNReal NNReal

namespace SymmetryOrder.Radial

/-!
# Uniform tails and the sharp two-component constant in (26)–(27)

We use y = R³ to describe the tail; deleting the single inner sphere
does not change a Lebesgue integral. All integral inequalities below
are inequalities of extended nonnegative reals.
-/

def power32 (a : ℝ) := a*√a

lemma power32_nn {a : ℝ} (ha : 0 ≤ a) : 0 ≤ power32 a := by unfold power32; positivity
lemma power32_mono {a b : ℝ} (ha : 0 ≤ a) (h : a ≤ b) : power32 a ≤ power32 b :=
  mul_le_mul h (Real.sqrt_le_sqrt h) (Real.sqrt_nonneg _) (ha.trans h)
lemma power32_sq {a : ℝ} (ha : 0 ≤ a) : (power32 a)^2 = a^3 := by
  rw [power32,mul_pow,Real.sq_sqrt ha]
  ring
lemma power32_mul {a : ℝ} (ha : 0 ≤ a) (b : ℝ) :
    power32 (a*b) = power32 a*power32 b := by
  unfold power32
  rw [Real.sqrt_mul ha]
  ring

lemma power32_div {a b : ℝ} (ha : 0 ≤ a) :
    power32 (a/b) = power32 a / power32 b := by
  unfold power32
  rw [Real.sqrt_div ha]
  ring

lemma phi_three_halves {s a : ℝ} (hs : 0 < s) (ha : 0 ≤ a) :
    phi (s^2*a) ≤ s^3 * power32 a := by
  have h : phi (s^2*a) ≤ power32 (s^2*a) := by
    let b := √(s^2*a)
    have hb : 0 ≤ b := Real.sqrt_nonneg _
    have he : b^2 = s^2*a := Real.sq_sqrt (by positivity)
    change (s^2*a)^2/(1+(s^2*a)^2) ≤ (s^2*a)*b
    rw [← he,div_le_iff₀ (by positivity : 0 < 1+(b^2)^2)]
    have h1 : b ≤ 1+b^4 := by
      by_cases h2 : b ≤ 1
      · exact h2.trans (le_add_of_nonneg_right (by positivity))
      · exact le_add_of_nonneg_of_le zero_le_one
          (le_self_pow₀ (le_of_not_ge h2) (by decide : 4 ≠ 0))
    nlinarith [mul_le_mul_of_nonneg_left h1 (pow_nonneg hb 3)]
  rwa [power32_mul (sq_nonneg _),power32,Real.sqrt_sq hs.le,
    show s^2*s = s^3 by ring] at h

def holder := √(1+2*√2)
lemma holder_pos : 0 < holder := by unfold holder; positivity

/-- Two-term Hölder inequality by an exact certificate of nonnegativity. -/
theorem sharp_holder {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) :
    power32 (a+√2*b) ≤ holder*(power32 a + power32 b) := by
  have t : (√2)^3 = 2*√2 := by
    rw [pow_succ,Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 2)]
  apply (sq_le_sq₀ (power32_nn (by positivity))
    (mul_nonneg holder_pos.le (add_nonneg (power32_nn ha) (power32_nn hb)))).mp
  rw [power32_sq (by positivity),mul_pow,holder,Real.sq_sqrt (by positivity),← t]
  have h (x y c : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) (hc : 0 ≤ c) :
      (x^2+c*y^2)^3 ≤ (1+c^3)*(x^2*x + y^2*y)^2 := by
    have hp : 0 ≤ (c*x-y)^2*(c*x^4+2*c*x*y^3+2*x^3*y+y^4) := by positivity
    linarith only [hp]
  simpa only [Real.sq_sqrt ha,Real.sq_sqrt hb,power32] using
    h (√a) (√b) (√2) (by positivity) (by positivity) (by positivity)

def tail (f : ℝ → ℝ) (y : ℝ) := ∫⁻ x in Ioi y, ENNReal.ofReal (f x)

theorem tail_zero {f : ℝ → ℝ} (h : integralPlus f ≠ ∞) :
    Tendsto (tail f) atTop (𝓝 0) := by
  let μ : Measure ℝ := volume.withDensity (fun x => ENNReal.ofReal (f x))
  have h0 : μ (Ioi 0) ≠ ∞ := by rw [show μ _ = _ from withDensity_apply _ measurableSet_Ioi];exact h
  have hi := tendsto_measure_iInter_atTop (μ := μ) (s := Ioi)
    (fun _ => measurableSet_Ioi.nullMeasurableSet) (fun _ _ h => Ioi_subset_Ioi h) ⟨0,h0⟩
  have he : (⋂ y : ℝ, Ioi y) = ∅ := by
    apply eq_empty_iff_forall_notMem.mpr
    exact fun x hx => lt_irrefl x (mem_iInter.mp hx x)
  rw [he, measure_empty] at hi
  exact hi.congr (fun _ => withDensity_apply _ measurableSet_Ioi)

lemma tail_le {f g : ℝ → ℝ} {y : ℝ} (h : ∀ x > y, f x ≤ g x) : tail f y ≤ tail g y := by
  apply lintegral_mono_ae
  filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx using ENNReal.ofReal_le_ofReal (h x hx)

lemma tail_const {f : ℝ → ℝ} (y : ℝ) {c : ℝ} (hc : 0 ≤ c) :
    tail (fun x => c*f x) y = ENNReal.ofReal c * tail f y := by
  unfold tail
  simp_rw [ENNReal.ofReal_mul hc]
  rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]

def decayKernel (x : ℝ) := 1 / (x*√x)

theorem decay_integral {y : ℝ} (hy : 0 < y) :
    tail decayKernel y = ENNReal.ofReal (2 / √y) := by
  let F := fun x : ℝ => -2/√x
  have d : ∀ x ∈ Ici y, HasDerivAt F (decayKernel x) x := by
    intro x hx
    have hp := hy.trans_le (show y ≤ x from hx)
    have hs := Real.sqrt_pos.mpr hp
    convert (hasDerivAt_const x (-2:ℝ)).div ((hasDerivAt_id' x).sqrt hp.ne') hs.ne' using 1
    unfold decayKernel
    field_simp
    simp [Real.sq_sqrt hp.le]
  have lim : Tendsto F atTop (𝓝 0) := by
    apply tendsto_const_nhds.div_atTop
    exact (tendsto_rpow_atTop (by norm_num : (0:ℝ) < 1/2)).congr
      (fun x => (Real.sqrt_eq_rpow x).symm)
  have pos : ∀ x ∈ Ioi y, 0 ≤ decayKernel x :=
    fun x hx => by have := hy.trans hx; unfold decayKernel; positivity
  have hi := integrableOn_Ioi_deriv_of_nonneg' d pos lim
  unfold tail
  rw [← ofReal_integral_eq_lintegral_ofReal hi ((ae_restrict_mem measurableSet_Ioi).mono pos),
    integral_Ioi_of_hasDerivAt_of_tendsto' d hi lim]
  simp [F,neg_div]

namespace Cluster

variable {G : ℝ} (C : Cluster G)

def tailDensity (x : ℝ) := C.weight x * (power32 |C.A x| + power32 |C.B x|)
def T (y : ℝ) := ENNReal.ofReal (4*π/3*kappa) * tail C.tailDensity y
def truncated (s y : ℝ) := tail (fun x =>
  4*π/(3*s^3)*C.weight x*(phi (s^2*|C.A x|) + phi (s^2*|C.B x|))) y
def worst (y : ℝ) := ⨆ s : Set.Ioi (0:ℝ), C.truncated s.val y

theorem full_tail : C.T 0 = logIntegral C.DS + logIntegral C.DO := by
  rw [C.logS,C.logO,← mul_add,T,tail]
  congr 1
  have ha : AEMeasurable (fun x => ENNReal.ofReal (C.weight x*(|C.A x| * √|C.A x|)))
      (volume.restrict (Ioi 0)) :=
    (ENNReal.continuous_ofReal.comp_continuousOn (C.moment_cont C.a_cont.abs)).aemeasurable
      measurableSet_Ioi
  unfold integralPlus
  dsimp only
  rw [← lintegral_add_left' ha]
  apply lintegral_congr_ae
  filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
  have := C.w_nn hx
  rw [tailDensity,mul_add,ENNReal.ofReal_add (by unfold power32; positivity)
    (by unfold power32; positivity)]
  rfl

theorem decay_of_finite (hf : logIntegral C.DS + logIntegral C.DO ≠ ∞) :
    Tendsto C.T atTop (𝓝 0) := by
  have hc : 0 < ENNReal.ofReal (4*π/3*kappa) :=
    ENNReal.ofReal_pos.mpr (by unfold kappa; positivity)
  have h : integralPlus C.tailDensity ≠ ∞ := by
    intro h
    apply hf
    rw [← C.full_tail,T,show tail C.tailDensity 0 = ∞ from h,ENNReal.mul_top hc.ne']
  simpa [T] using ENNReal.Tendsto.const_mul (a := ENNReal.ofReal (4*π/3*kappa))
    (tail_zero h) (.inr ENNReal.ofReal_ne_top)

theorem uniform_bound {y : ℝ} (hy : 0 ≤ y) :
    C.worst y ≤ C.T y / ENNReal.ofReal kappa := by
  have hk : 0 < kappa := by unfold kappa; positivity
  rw [T,ENNReal.ofReal_mul (by positivity),mul_right_comm,
      ENNReal.mul_div_cancel_right (ENNReal.ofReal_pos.mpr hk).ne' ENNReal.ofReal_ne_top,
      ← tail_const _ (by positivity)]
  apply iSup_le
  rintro ⟨s,hs⟩
  have hp : 0 < s := hs
  apply tail_le
  intro x hx
  have := C.w_nn (hy.trans_lt hx)
  have h := add_le_add (phi_three_halves hp (abs_nonneg (C.A x)))
    (phi_three_halves hp (abs_nonneg (C.B x)))
  simp only [tailDensity]
  field_simp
  nlinarith [mul_le_mul_of_nonneg_left h this]

theorem uniform_decay (hf : logIntegral C.DS + logIntegral C.DO ≠ ∞) :
    Tendsto C.worst atTop (𝓝 0) := by
  have h : Tendsto (fun y => C.T y / ENNReal.ofReal kappa) atTop (𝓝 0) := by
    have hk : 0 < kappa := by unfold kappa; positivity
    simpa using ENNReal.Tendsto.div_const (C.decay_of_finite hf)
      (.inr (ENNReal.ofReal_pos.mpr hk).ne')
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds h
    (Eventually.of_forall (fun _ => zero_le _))
    ((eventually_ge_atTop (0:ℝ)).mono (fun _ hy => C.uniform_bound hy))

end Cluster

end SymmetryOrder.Radial

end
