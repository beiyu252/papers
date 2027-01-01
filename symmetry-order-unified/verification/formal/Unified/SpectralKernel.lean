import Unified.SingularLoss
import Mathlib.MeasureTheory.Integral.Prod

/-! Nonnegative scalar kernels. The compensating linear term is retained
until after integration, and the singular part has its own proof. -/
noncomputable section
namespace Unified.Divergence
open Set MeasureTheory Filter Cosmos
open scoped ENNReal

def densityKernel (p q t : ℝ) := (1-t)*(p-q)^2 / (t*p+(1-t)*q)

def divergenceTerm (p q : ℝ) : ℝ≥0∞ :=
  if q = 0 ∧ 0 < p then ∞ else ENNReal.ofReal (p*Real.log p - p*Real.log q - (p-q))

def fraction (p q t : ℝ) := t*p / (t*p+(1-t)*q)

def errorAt (p q t z : ℝ) := t*((1-z)^2*p) + (1-t)*(z^2*q)

variable {p q t : ℝ}

theorem kernel_positive (hp : 0 ≤ p) (hq : 0 ≤ q) (ht : t ∈ Ioo (0:ℝ) 1) :
    0 ≤ densityKernel p q t :=
  div_nonneg (mul_nonneg (sub_nonneg.mpr ht.2.le) (sq_nonneg _))
    (add_nonneg (mul_nonneg ht.1.le hp) (mul_nonneg (sub_nonneg.mpr ht.2.le) hq))

theorem fraction_bounds (hp : 0 ≤ p) (hq : 0 ≤ q) (ht : t ∈ Ioo (0:ℝ) 1) :
    fraction p q t ∈ Icc (0:ℝ) 1 := by
  have x := mul_nonneg ht.1.le hp
  have y := mul_nonneg (sub_nonneg.mpr ht.2.le) hq
  rcases (add_nonneg x y).eq_or_lt with eq|lt
  · simp [fraction,← eq]
  exact ⟨div_nonneg x lt.le,(div_le_one lt).mpr (le_add_of_nonneg_right y)⟩

theorem scalar_gap (hp : 0 ≤ p) (hq : 0 ≤ q) (ht : t ∈ Ioo (0:ℝ) 1) (z : ℝ) :
    errorAt p q t z = t*(1-t)*((1-t)*p+t*q-t*densityKernel p q t) +
      (t*p+(1-t)*q)*(z-fraction p q t)^2 := by
  have h := add_nonneg (mul_nonneg ht.1.le hp) (mul_nonneg (sub_nonneg.mpr ht.2.le) hq)
  rcases h.eq_or_lt with e|lt
  · obtain ⟨x,y⟩ := (add_eq_zero_iff_of_nonneg (mul_nonneg ht.1.le hp)
      (mul_nonneg (sub_nonneg.mpr ht.2.le) hq)).mp e.symm
    have px := (mul_eq_zero.mp x).resolve_left ht.1.ne'
    have qy := (mul_eq_zero.mp y).resolve_left (sub_pos.mpr ht.2).ne'
    simp [errorAt,px,qy,densityKernel]
  unfold errorAt densityKernel fraction
  field_simp
  ring

theorem scalar_min (hp : 0 ≤ p) (hq : 0 ≤ q) (ht : t ∈ Ioo (0:ℝ) 1) :
    errorAt p q t (fraction p q t) = t*(1-t)*((1-t)*p+t*q-t*densityKernel p q t) ∧
    ∀ z, errorAt p q t (fraction p q t) ≤ errorAt p q t z := by
  have eq := scalar_gap hp hq ht (fraction p q t)
  rw [sub_self,zero_pow (by decide : 2 ≠ 0),mul_zero,add_zero] at eq
  exact ⟨eq,fun z => by
    rw [eq,scalar_gap hp hq ht z]
    exact le_add_of_nonneg_right (mul_nonneg
      (add_nonneg (mul_nonneg ht.1.le hp) (mul_nonneg (sub_nonneg.mpr ht.2.le) hq)) (sq_nonneg _))⟩

theorem kernel_bound (hp : 0 ≤ p) (hq : 0 ≤ q) (ht : t ∈ Ioo (0:ℝ) 1) :
    densityKernel p q t ≤ t⁻¹*((1-t)*p+t*q) := by
  have pos : 0 ≤ errorAt p q t (fraction p q t) :=
    add_nonneg (mul_nonneg ht.1.le (mul_nonneg (sq_nonneg _) hp))
      (mul_nonneg (sub_nonneg.mpr ht.2.le) (mul_nonneg (sq_nonneg _) hq))
  rw [(scalar_min hp hq ht).1] at pos
  rw [le_inv_mul_iff₀ ht.1]
  exact sub_nonneg.mp (nonneg_of_mul_nonneg_right pos (normalizer ht))

theorem singular_atom (hp : 0 < p) :
    (∫⁻ t in Ioo (0:ℝ) 1, ENNReal.ofReal (densityKernel p 0 t)) = ∞ := by
  apply top_unique
  have hc : 0 < p/2 := by positivity
  calc
    _ = ENNReal.ofReal (p/2) * (∫⁻ t in Ioo (0:ℝ) (1/2), ENNReal.ofReal t⁻¹) := by
      rw [Histories.inverse_diverges (by norm_num : (0:ℝ) < 1/2),
        ENNReal.mul_top (ENNReal.ofReal_pos.mpr hc).ne']
    _ ≤ ∫⁻ t in Ioo (0:ℝ) (1/2), ENNReal.ofReal (densityKernel p 0 t) := by
      rw [← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
      apply lintegral_mono_ae
      filter_upwards [ae_restrict_mem (μ := volume) (measurableSet_Ioo (a := (0:ℝ)) (b := 1/2))]
        with t ht
      rw [← ENNReal.ofReal_mul hc.le]
      apply ENNReal.ofReal_le_ofReal
      have ht0 := ht.1
      simp only [densityKernel,sub_zero,mul_zero,add_zero]
      field_simp
      nlinarith [ht.2]
    _ ≤ _ := lintegral_mono_set (Ioo_subset_Ioo le_rfl (by norm_num : (1:ℝ)/2 ≤ 1))

theorem integrate_kernel (hp : 0 ≤ p) (hq : 0 ≤ q) :
    (∫⁻ t in Ioo (0:ℝ) 1, ENNReal.ofReal (densityKernel p q t)) = divergenceTerm p q := by
  rcases hq.eq_or_lt with e|lt
  · subst q
    rcases hp.eq_or_lt with eq|pos
    · subst p
      simp [divergenceTerm,densityKernel]
    · rw [singular_atom pos,divergenceTerm,if_pos ⟨rfl,pos⟩]
  have same (s : ℝ) (hs : s ∈ Ioo (0:ℝ) 1) : densityKernel p q s = kernel q p s := by
    rw [kernel_eq lt hs,atom,densityKernel,mul_assoc]
    field_simp [hs.1.ne', (mix_pos lt hp hs).ne']
  have hi := (kernel_continuous lt hp).integrableOn_compact isCompact_uIcc (μ := volume)
  rw [uIcc_of_le zero_le_one] at hi
  rw [divergenceTerm,if_neg (fun e => lt.ne' e.1),← integrate_atom lt hp,
    intervalIntegral.integral_of_le zero_le_one,integral_Ioc_eq_integral_Ioo,
    ofReal_integral_eq_lintegral_ofReal (hi.mono_set Ioo_subset_Icc_self)]
  · exact setLIntegral_congr_fun measurableSet_Ioo fun s hs => congrArg ENNReal.ofReal (same s hs)
  · filter_upwards [ae_restrict_mem (μ := volume) (measurableSet_Ioo (a := (0:ℝ)) (b := 1))]
      with s hs
    exact (same s hs) ▸ kernel_positive hp hq hs

end Unified.Divergence
