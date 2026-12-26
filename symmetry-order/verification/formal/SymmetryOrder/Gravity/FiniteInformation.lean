import SymmetryOrder.Gravity.Logarithmic

noncomputable section

open Filter Set MeasureTheory Real
open scoped Topology ENNReal NNReal

namespace SymmetryOrder.Radial

/-!
# Finite logarithmic information with divergent energy

The tail comparison is proved for arbitrary positive x > 1 and integrated
over the entire infinite interval. It uses neither a numerical cutoff nor an
assumption of finite information.
-/

def tailKernel (x : ℝ) := 1 / (x * log x * √(log x))

theorem tail_integrable : IntegrableOn tailKernel (Ioi 2) := by
  let A := fun x : ℝ => -2 / √(log x)
  have h : ∀ x ∈ Ici (2:ℝ), HasDerivAt A (tailKernel x) x := by
    intro x hx
    have hx' : 2 ≤ x := hx
    have hp : 0 < x := by linarith
    have hl := Real.log_pos (show 1 < x by linarith)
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
  exact integrableOn_Ioi_deriv_of_nonneg' h (fun x hx => by
    have hx' : 2 < x := hx
    have hp : 0 < x := by linarith
    have hl := Real.log_pos (show 1 < x by linarith)
    unfold tailKernel
    positivity) hi

theorem moment_vs_tail {x a : ℝ} (hx : 1 < x) (ha : 0 ≤ a)
    (hb : a * (radius x)^2 * log x ≤ 1) : a*√a ≤ tailKernel x := by
  have h := hx.trans' zero_lt_one
  have hr := radius_pos h
  have hl := Real.log_pos hx
  have he : √a * radius x * √(log x) ≤ 1 := by
    apply (sq_le_sq₀ (by positivity) zero_le_one).mp
    rw [mul_pow,mul_pow,Real.sq_sqrt ha,Real.sq_sqrt hl.le,one_pow]
    exact hb
  unfold tailKernel
  rw [le_div_iff₀ (by positivity : 0 < x * log x * √(log x))]
  calc
    _ = (a * (radius x)^2 * log x)*(√a * radius x * √(log x)) := by
      linear_combination -a*√a*log x*√(log x)*(radius_cube h.le)
    _ ≤ 1 := mul_le_one₀ hb (by positivity) he

def moment (w a : ℝ → ℝ) (x : ℝ) := w x*(a x*√(a x))

namespace Cluster
variable {G : ℝ} (C : Cluster G)

lemma moment_cont {a : ℝ → ℝ} (hc : ContinuousOn a (Ioi 0)) :
    ContinuousOn (moment C.weight a) (Ioi 0) := C.w_cont.mul (hc.mul hc.sqrt)

theorem moment_integrable {a : ℝ → ℝ} (hc : ContinuousOn a (Ioi 0))
    (hn : ∀ x > 0, 0 ≤ a x) (hs : ∀ x > 0, a x ≤ 1)
    (hbig : ∀ x > 1, a x * radius x^2 * log x ≤ 1) :
    IntegrableOn (moment C.weight a) (Ioi 0) := by
  have hm := (C.moment_cont hc).aestronglyMeasurable (μ := volume) measurableSet_Ioi
  have hsmall : IntegrableOn (moment C.weight a) (Ioc 0 2) := by
    have hi : IntegrableOn (fun _ : ℝ => (2:ℝ)) (Ioc 0 2) :=
      integrableOn_const (by rw [Real.volume_Ioc]; exact ENNReal.ofReal_ne_top)
    refine Integrable.mono' hi (hm.mono_measure (Measure.restrict_mono
      Ioc_subset_Ioi_self le_rfl)) ?_
    filter_upwards [ae_restrict_mem measurableSet_Ioc] with x hx
    have h0 := hx.1
    have he : √(a x) ≤ 1 := by simpa using Real.sqrt_le_sqrt (hs x h0)
    rw [moment,Real.norm_eq_abs, abs_of_nonneg
      (mul_nonneg (C.w_nn h0) (mul_nonneg (hn _ h0) (Real.sqrt_nonneg _)))]
    exact (mul_le_of_le_one_right (C.w_nn h0)
      (mul_le_one₀ (hs x h0) (Real.sqrt_nonneg _) he)).trans (C.w_hi h0)
  have hlarge : IntegrableOn (moment C.weight a) (Ioi 2) := by
    refine Integrable.mono' (Integrable.const_mul tail_integrable 2)
      (hm.mono_measure (Measure.restrict_mono (Ioi_subset_Ioi (by norm_num : (0:ℝ) ≤ 2)) le_rfl)) ?_
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
    have ht : 2 < x := hx
    have h0 : 0 < x := by linarith
    have h1 : 1 < x := by linarith
    have he := mul_nonneg (hn x h0) (Real.sqrt_nonneg (a x))
    rw [moment,Real.norm_eq_abs,abs_of_nonneg (mul_nonneg (C.w_nn h0) he)]
    exact mul_le_mul (C.w_hi h0) (moment_vs_tail h1 (hn _ h0) (hbig x h1)) he (by norm_num)
  simpa only [Ioc_union_Ioi_eq_Ioi (by norm_num : (0:ℝ) ≤ 2)] using hsmall.union hlarge

theorem moment_pos {a : ℝ → ℝ} (hi : IntegrableOn (moment C.weight a) (Ioi 0))
    (hp : ∀ x > 0, 0 < a x) :
    0 < integralPlus (moment C.weight a) ∧ integralPlus (moment C.weight a) ≠ ∞ := by
  have hpos : ∀ x ∈ Ioi (0:ℝ), 0 < moment C.weight a x := fun x hx =>
    mul_pos (zero_lt_one.trans_le (C.w_lo hx)) (mul_pos (hp x hx) (sqrt_pos.mpr (hp x hx)))
  have hn : ∀ x ∈ Ioi (0:ℝ), 0 ≤ moment C.weight a x := fun x hx => (hpos x hx).le
  rw [integralPlus_eq hi hn]
  refine ⟨ENNReal.ofReal_pos.mpr ?_, ENNReal.ofReal_ne_top⟩
  rw [integral_pos_iff_support_of_nonneg_ae ((ae_restrict_mem measurableSet_Ioi).mono hn) hi,
    Measure.restrict_apply' measurableSet_Ioi,
    inter_eq_self_of_subset_right (show Ioi 0 ⊆ Function.support (moment C.weight a) from
      fun x hx => (hpos x hx).ne'),Real.volume_Ioi]
  exact ENNReal.zero_lt_top

end Cluster

namespace LogStar

theorem small (x : ℝ) : 2 * mean x ≤ 1 := by
  have hl := L_pos x
  rw [mean_eq]
  field_simp
  nlinarith [L_one x,mul_nonneg (sq_nonneg (radius x)) hl.le]

theorem decay {x : ℝ} (hx : 1 < x) : 2 * mean x * radius x^2 * log x ≤ 1 := by
  have hp := zero_lt_one.trans hx
  have hr := radius_pos hp
  have hl := L_pos x
  have hc : log x ≤ 3*L x := by
    have hlog := Real.log_le_log (sq_pos_of_pos hr) (le_add_of_nonneg_left (by norm_num : (0:ℝ) ≤ 1))
    rw [Real.log_pow] at hlog
    have h1 := Real.log_pow (radius x) 3
    rw [radius_cube hp.le] at h1
    have h2 := log_nn x
    norm_num at h1 hlog
    unfold L
    linarith
  rw [mean_eq]
  field_simp
  nlinarith [mul_le_mul_of_nonneg_left hc (sq_nonneg (radius x)),
    mul_nonneg (sq_nonneg (radius x)) hl.le]

lemma A_control {x : ℝ} (hx : 0 < x) : 0 < |star.A x| ∧ |star.A x| ≤ 2*mean x := by
  change 0 < |2*1*p x| ∧ |2*1*p x| ≤ _
  rw [mul_one,abs_of_pos (mul_pos (by norm_num : (0:ℝ) < 2) (p_pos x))]
  constructor <;> linarith [p_pos x,p_lt hx]

lemma B_control {x : ℝ} (hx : 0 < x) : 0 < |star.B x| ∧ |star.B x| ≤ 2*mean x := by
  change 0 < |√2*1*(m x/x-p x)| ∧ |√2*1*(m x/x-p x)| ≤ _
  have h1 : m x / x = mean x := mul_div_cancel_left₀ _ hx.ne'
  have h2 : √2 ≤ (2:ℝ) := by nlinarith [Real.sq_sqrt (show (0:ℝ) ≤ 2 by norm_num)]
  have h3 := sub_pos.mpr (p_lt hx)
  have h4 := mul_pos (by positivity : 0 < √2) h3
  rw [mul_one,h1,abs_of_pos h4]
  exact ⟨h4, mul_le_mul h2 (sub_le_self _ (p_pos x).le) h3.le (by norm_num)⟩

theorem bounded_reading {a : ℝ → ℝ} (hc : ContinuousOn a (Ioi 0))
    (hb : ∀ x > 0, 0 < a x ∧ a x ≤ 2*mean x) :
    0 < ENNReal.ofReal (4*π/3*kappa)*integralPlus (moment star.weight a) ∧
    ENNReal.ofReal (4*π/3*kappa)*integralPlus (moment star.weight a) ≠ ∞ := by
  have hi : IntegrableOn (moment star.weight a) (Ioi 0) := by
    refine star.moment_integrable hc (fun x hx => (hb x hx).1.le)
      (fun x hx => (hb x hx).2.trans (small x)) ?_
    intro x hx
    have h := hb x (zero_lt_one.trans hx)
    exact le_trans (mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_right h.2 (sq_nonneg _)) (Real.log_pos hx).le) (decay hx)
  obtain ⟨hpos,hfin⟩ := star.moment_pos hi (fun x hx => (hb x hx).1)
  exact ⟨ENNReal.mul_pos_iff.mpr ⟨ENNReal.ofReal_pos.mpr (by unfold kappa; positivity), hpos⟩,
    ENNReal.mul_ne_top ENNReal.ofReal_ne_top hfin⟩

/-- Proposition 5: two strictly positive finite logarithmic moments and
unbounded physical mass. No signal bound was postulated. -/
theorem finite_information_infinite_energy :
    0 < logIntegral star.DS ∧ logIntegral star.DS ≠ ∞ ∧
    0 < logIntegral star.DO ∧ logIntegral star.DO ≠ ∞ ∧ star.energy = ∞ := by
  rw [star.logS,star.logO]
  have h1 := bounded_reading star.a_cont.abs (fun _ hx => A_control hx)
  have h2 := bounded_reading star.b_cont.abs (fun _ hx => B_control hx)
  exact ⟨h1.1,h1.2,h2.1,h2.2,infinite_energy⟩

end LogStar

end SymmetryOrder.Radial

end
