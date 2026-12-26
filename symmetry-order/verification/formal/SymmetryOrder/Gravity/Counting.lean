import SymmetryOrder.Gravity.Closed
import SymmetryOrder.Gravity.Volume

noncomputable section

open Filter Set MeasureTheory Real
open scoped Topology ENNReal NNReal

namespace SymmetryOrder.Radial

/-! # Full-curve and geometric nonuniqueness, §19 -/

/-- A rule defined on measured curves alone once G and the real coefficient
are chosen. The values at nonconvergent curves are immaterial. -/
def curveRule (G α : ℝ) (S O : ℝ → ℝ≥0∞) :=
  let V := limUnder atTop (Detector.scaled (fun s => S s + O s))
  limUnder atTop (estimate G O) +
    if V = ∞ then 0 else ENNReal.ofReal (α*radius V.toReal/G)

def geometricRule (α : ℝ) (peak variation : ℝ≥0∞) :=
  ENNReal.ofReal (1-α)*peak + ENNReal.ofReal α*variation

theorem standard_curves {G : ℝ} (C : Cluster G) (hp : 0 < C.energy) (α : ℝ) :
    curveRule G α C.DS C.DO = C.energy := by
  have hv := (Detector.standard_volume C hp).limUnder_eq
  unfold Cluster.total at hv
  simp [curveRule,hv,C.recover_order.limUnder_eq]

theorem standard_geometry {G : ℝ} (C : Cluster G) {α : ℝ} (hα : α ∈ Icc (0:ℝ) 1) :
    geometricRule α C.energy (integralPlus (fun x => |C.p x|)) = C.energy := by
  have he : integralPlus (fun x => |C.p x|) = C.energy :=
    (integralPlus_congr (fun x hx => abs_of_nonneg (C.density x hx))).trans C.mass_integral
  rw [he, geometricRule,← add_mul,← ENNReal.ofReal_add (sub_nonneg.mpr hα.2) hα.1,
    sub_add_cancel,ENNReal.ofReal_one,one_mul]

namespace Closed.World
variable (W : World)

def vol := ∫ χ in (0:ℝ)..π, (4*π*W.a^3) * sin χ^2
def mass (χ : ℝ) := W.a/(2*W.G)*sin χ^3
def dm (χ : ℝ) := W.a/(2*W.G)*(3*sin χ^2*cos χ)
def peak := sSup (W.mass '' Icc 0 π)
def variation := ∫ χ in (0:ℝ)..π, |W.dm χ|
def S (s : ℝ) := ENNReal.ofReal (W.vol * (phi (s^2*(1/W.a^2))/s^3))
def O (s : ℝ) := ENNReal.ofReal (W.vol * (phi (s^2*0)/s^3))
def total (s : ℝ) := W.S s + W.O s

theorem volume_value : W.vol = 2*π^2*W.a^3 := by
  rw [vol,intervalIntegral.integral_const_mul,integral_sin_sq]
  simp
  ring

theorem vol_pos : 0 < W.vol := by rw [W.volume_value];have := W.size;positivity

theorem proper_energy : W.vol*W.density = 3*π*W.a/(4*W.G) := by
  have := W.size
  have := W.grav
  rw [W.volume_value,density,C]
  field_simp
  norm_num

theorem spinless (s : ℝ) : W.O s = 0 := by simp [O,phi]

theorem channels (t χ c a' : ℝ) (hs : sin χ ≠ 0) :
    let J := W.jet t χ c a'
    let A := (J.kt+2*J.kr)/3
    A = 1/W.a^2 ∧ √(((J.kt-A)^2+2*(J.kr-A)^2)/3) = 0 := by
  obtain ⟨h1,h2,_,_⟩ := W.form t χ c a' hs
  simp only [h1,h2,show (1/W.a^2+2*(1/W.a^2))/3 = 1/W.a^2 by ring]
  simp

theorem logs : logIntegral W.S = ENNReal.ofReal (π^3/√2) ∧ logIntegral W.O = 0 := by
  have ha := W.size
  refine ⟨?_,by simp [logIntegral,W.spinless]⟩
  have he : logIntegral W.S =
      ENNReal.ofReal W.vol*integralPlus (fun s => phi (s^2*(1/W.a^2))/s^4) := by
    rw [logIntegral,integralPlus,← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
    apply lintegral_congr_ae
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with s hs
    have hp : 0 < s := hs
    rw [S,← ENNReal.ofReal_div_of_pos hp,← ENNReal.ofReal_mul W.vol_pos.le]
    congr 1
    ring
  rw [he,scale_log (by positivity),← ENNReal.ofReal_mul W.vol_pos.le,W.volume_value,
    kappa,Real.sqrt_div zero_le_one,Real.sqrt_one,Real.sqrt_sq ha.le]
  congr 1
  field_simp

theorem tidal (χ : ℝ) : W.r χ^3*(1/W.a^2)/(2*W.G) = W.mass χ := by
  have := W.size
  have := W.grav
  unfold r mass
  field_simp

theorem mass_deriv (χ : ℝ) : HasDerivAt W.mass (W.dm χ) χ := by
  exact (((hasDerivAt_sin χ).pow 3).const_mul _).congr_deriv (by norm_num [dm])

theorem ends : W.mass 0 = 0 ∧ W.mass π = 0 ∧ W.mass (π/2) = W.a/(2*W.G) := by
  simp [mass]

theorem peak_value : W.peak = W.a/(2*W.G) := by
  apply IsGreatest.csSup_eq
  refine ⟨⟨π/2,⟨by positivity,by linarith [pi_pos]⟩,W.ends.2.2⟩,?_⟩
  rintro _ ⟨χ,hχ,rfl⟩
  have := W.size
  have := W.grav
  exact mul_le_of_le_one_right (by positivity)
    (pow_le_one₀ (sin_nonneg_of_mem_Icc hχ) (sin_le_one _))

theorem variation_value : W.variation = W.a/W.G := by
  have ha := W.size
  have hg := W.grav
  have hc : Continuous W.dm :=
    continuous_const.mul ((continuous_const.mul (Real.continuous_sin.pow 2)).mul Real.continuous_cos)
  have h1 (s t : ℝ) : ∫ χ in s..t, W.dm χ = W.mass t - W.mass s :=
    intervalIntegral.integral_eq_sub_of_hasDerivAt (fun _ _ => W.mass_deriv _)
      (hc.intervalIntegrable s t)
  have hl : EqOn (fun x => |W.dm x|) W.dm (uIcc 0 (π/2)) := by
    rw [uIcc_of_le (by positivity : (0:ℝ) ≤ π/2)]
    intro x hx
    have h := cos_nonneg_of_mem_Icc ⟨(neg_nonpos.mpr (by positivity)).trans hx.1,hx.2⟩
    exact abs_of_nonneg (by unfold dm; positivity)
  have hr : EqOn (fun x => |W.dm x|) (fun x => -W.dm x) (uIcc (π/2) π) := by
    rw [uIcc_of_le (by linarith [pi_pos] : π/2 ≤ π)]
    intro x hx
    have h := cos_nonpos_of_pi_div_two_le_of_le hx.1
      (hx.2.trans (le_add_of_nonneg_right (by positivity)))
    exact abs_of_nonpos (mul_nonpos_of_nonneg_of_nonpos (by positivity)
      (mul_nonpos_of_nonneg_of_nonpos (by positivity) h))
  rw [variation,← intervalIntegral.integral_add_adjacent_intervals
    (hc.abs.intervalIntegrable 0 (π/2)) (hc.abs.intervalIntegrable (π/2) π),
    intervalIntegral.integral_congr hl,intervalIntegral.integral_congr hr,
    intervalIntegral.integral_neg,h1,h1,W.ends.1,W.ends.2.1,W.ends.2.2]
  ring

theorem volume_recovery :
    Tendsto (Detector.scaled W.total) atTop (𝓝 (ENNReal.ofReal W.vol)) := by
  have hh := ENNReal.tendsto_ofReal ((Detector.saturation
    (by have := W.size; positivity : 0 < 1/W.a^2)).const_mul W.vol)
  rw [mul_one] at hh
  apply hh.congr'
  filter_upwards [eventually_gt_atTop (0:ℝ)] with s hs
  rw [Detector.scaled,total,W.spinless,add_zero,S,← ENNReal.ofReal_mul (by positivity)]
  congr 1
  field_simp

theorem order_limit : Tendsto (estimate W.G W.O) atTop (𝓝 0) := by
  exact tendsto_const_nhds.congr (fun s => by simp [estimate,W.spinless])

theorem curve_value (α : ℝ) :
    curveRule W.G α W.S W.O = ENNReal.ofReal (α*radius W.vol/W.G) := by
  have h := W.volume_recovery.limUnder_eq
  unfold total at h
  simp [curveRule,h,W.order_limit.limUnder_eq,ENNReal.toReal_ofReal W.vol_pos.le]

theorem curve_separation {α β : ℝ} (hα : 0 < α) (h : α < β) :
    0 < curveRule W.G α W.S W.O ∧ curveRule W.G α W.S W.O < curveRule W.G β W.S W.O ∧
    curveRule W.G β W.S W.O < ∞ := by
  have := W.grav
  have := radius_pos W.vol_pos
  have := hα.trans h
  rw [W.curve_value,W.curve_value]
  exact ⟨ENNReal.ofReal_pos.mpr (by positivity),
    (ENNReal.ofReal_lt_ofReal_iff (by positivity)).mpr (by gcongr), ENNReal.ofReal_lt_top⟩

theorem geometric_value {α : ℝ} (hα : α ∈ Icc (0:ℝ) 1) :
    geometricRule α (ENNReal.ofReal W.peak) (ENNReal.ofReal W.variation) =
      ENNReal.ofReal ((1+α)*W.a/(2*W.G)) := by
  have := W.size
  have := W.grav
  have ha := sub_nonneg.mpr hα.2
  have hb := hα.1
  rw [geometricRule,W.peak_value,W.variation_value,← ENNReal.ofReal_mul ha,
    ← ENNReal.ofReal_mul hb,← ENNReal.ofReal_add (by positivity) (by positivity)]
  congr 1
  ring

end Closed.World

end SymmetryOrder.Radial

end
