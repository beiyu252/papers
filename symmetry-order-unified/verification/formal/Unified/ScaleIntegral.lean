import Unified.Scales
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

/-! Direct transform of the original scale readouts to entropy.
The inversion r ↦ r⁻¹ makes the logarithmic moment vanish. -/
noncomputable section
namespace Unified
open MeasureTheory Real Set SymmetryOrder SymmetryOrderLaw

def logMoment (r : ℝ) := log r * (1+r^2)⁻¹

theorem inverse_moment {r : ℝ} (hr : 0 < r) :
    (|(-1 : ℝ)| * r ^ ((-1:ℝ) - 1)) • logMoment (r ^ (-1:ℝ)) = -logMoment r := by
  rw [show (-1:ℝ)-1 = -2 by norm_num, Real.rpow_neg hr.le, Real.rpow_two,
    Real.rpow_neg_one, abs_neg, abs_one, one_mul, smul_eq_mul]
  unfold logMoment
  rw [log_inv]
  have h : 0 < 1+r^2 := by positivity
  field_simp
  ring

theorem logMoment_integrable : IntegrableOn logMoment (Ioi 0) := by
  have hlo : IntegrableOn logMoment (Ioc 0 1) := by
    have hc : Continuous (fun r : ℝ => (1+r^2)⁻¹) :=
      (continuous_const.add (continuous_id.pow 2)).inv₀ fun r => by
        change 1+r^2 ≠ 0
        positivity
    exact (intervalIntegral.intervalIntegrable_log'.mul_continuousOn hc.continuousOn).1
  let f := (Ioc (0:ℝ) 1).indicator logMoment
  have hi : IntegrableOn f (Ioi 0) :=
    (hlo.integrable_indicator measurableSet_Ioc).integrableOn
  have sub : Ioi (1:ℝ) ⊆ Ioi 0 := Ioi_subset_Ioi zero_le_one
  have h := ((integrableOn_Ioi_comp_rpow_iff f
    (by norm_num : (-1:ℝ) ≠ 0)).mpr hi).mono_set sub
  have hup : IntegrableOn logMoment (Ioi 1) := by
    refine IntegrableOn.congr_fun h.neg ?_ measurableSet_Ioi
    intro r hr
    have hp : 0 < r := lt_trans zero_lt_one hr
    have hx : r ^ (-1:ℝ) ∈ Ioc (0:ℝ) 1 := by
      rw [Real.rpow_neg_one]
      exact ⟨inv_pos.mpr hp, inv_le_one_of_one_le₀ (le_of_lt hr)⟩
    simp only [Pi.neg_apply, f, indicator_of_mem hx, inverse_moment hp, neg_neg]
  rw [← Ioc_union_Ioi_eq_Ioi zero_le_one]
  exact hlo.union hup

theorem logMoment_zero : (∫ r in Ioi (0:ℝ), logMoment r) = 0 := by
  have e := integral_comp_rpow_Ioi logMoment (by norm_num : (-1:ℝ) ≠ 0)
  have eq : (∫ r in Ioi (0:ℝ), -logMoment r) = ∫ r in Ioi (0:ℝ), logMoment r := by
    refine Eq.trans (setIntegral_congr_fun measurableSet_Ioi ?_) e
    intro r hr
    exact (inverse_moment hr).symm
  rw [integral_neg] at eq
  linarith

theorem scale_atom_integral {x : ℝ} (hx : 0 ≤ x) :
    IntegrableOn (fun r : ℝ => log r * Probe.f (r^2) x) (Ioi 0) ∧
    (∫ r in Ioi (0:ℝ), log r * Probe.f (r^2) x) = -(π/2) * (x * log x) := by
  rcases hx.eq_or_lt with e|hp
  · subst x; simp [Probe.f]
  let g := fun y => logMoment y - log x * (1+y^2)⁻¹
  have hg : IntegrableOn g (Ioi 0) :=
    logMoment_integrable.sub (integrable_inv_one_add_sq.integrableOn.const_mul (log x))
  have eg : (∫ y in Ioi (0:ℝ), g y) = -log x * (π/2) := by
    unfold g
    rw [integral_sub logMoment_integrable
      (integrable_inv_one_add_sq.integrableOn.const_mul (log x)),
      logMoment_zero, integral_const_mul, integral_Ioi_inv_one_add_sq, arctan_zero]
    ring
  have eq : EqOn (fun r => x^2 * g (x*r))
      (fun r => log r * Probe.f (r^2) x) (Ioi 0) := by
    intro r hr
    dsimp only [g,logMoment,Probe.f]
    rw [log_mul hp.ne' (ne_of_gt hr), mul_pow, mul_comm (x^2) (r^2)]
    ring
  have h0 : IntegrableOn (fun r => g (x*r)) (Ioi 0) :=
    (integrableOn_Ioi_comp_mul_left_iff g 0 hp).mpr (by rwa [mul_zero])
  refine ⟨IntegrableOn.congr_fun (h0.const_mul (x^2)) eq measurableSet_Ioi, ?_⟩
  rw [← setIntegral_congr_fun measurableSet_Ioi eq, integral_const_mul,
    integral_comp_mul_left_Ioi g 0 hp, mul_zero, eg, smul_eq_mul]
  field_simp

variable {ι : Type} [Fintype ι]

theorem scale_log_sum {p : ι → ℝ} (hp : ∀ i, 0 ≤ p i) :
    IntegrableOn (fun r : ℝ => log r * Probe.score (r^2) p) (Ioi 0) ∧
    (∫ r in Ioi (0:ℝ), log r * Probe.score (r^2) p) =
      -(π/2) * ∑ i, p i * log (p i) := by
  simp only [Probe.score, Finset.mul_sum]
  have h (i : ι) (_ : i ∈ Finset.univ) := (scale_atom_integral (hp i)).1
  refine ⟨integrable_finset_sum _ h, ?_⟩
  rw [integral_finset_sum _ h]
  exact Finset.sum_congr rfl fun i _ => (scale_atom_integral (hp i)).2

variable [Nonempty ι]

theorem scale_entropy {p : ι → ℝ} (hp : ∀ i, 0 ≤ p i) :
    (-2 / (π * log 2)) * (∫ r in Ioi (0:ℝ), log r *
        (Probe.score (r^2) p - Probe.score (r^2) (fun _ : ι => weight ι))) = deficit p := by
  have q := scale_log_sum (fun _ : ι => (weight_pos ι).le)
  have hn : (Fintype.card ι : ℝ) * weight ι = 1 := by
    unfold weight; exact mul_inv_cancel₀ (by positivity)
  have s : (∑ _i : ι, weight ι * log (weight ι)) = -log (Fintype.card ι) := by
    rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, ← mul_assoc, hn, one_mul,
      weight, Real.log_inv]
  simp_rw [mul_sub (log _)]
  rw [integral_sub (scale_log_sum hp).1 q.1, (scale_log_sum hp).2, q.2, s,
    ← bits_deficit, bits]
  have hpi := Real.pi_pos
  have hl : 0 < log 2 := Real.log_pos (by norm_num)
  field_simp
  ring

/-- Convert r² to the original setting c. Both the integrability statement
and the equality are with respect to dc on (0,∞). -/
def scaleKernel (p : ι → ℝ) (c : ℝ) :=
  log c / Real.sqrt c * (Probe.score c p - Probe.score c (fun _ : ι => weight ι))

theorem scale_transform {p : ι → ℝ} (hp : ∀ i, 0 ≤ p i) :
    IntegrableOn (scaleKernel p) (Ioi 0) ∧
    -(∫ c in Ioi (0:ℝ), scaleKernel p c) / (2 * π * log 2) = deficit p := by
  let f := fun r => log r * (Probe.score (r^2) p -
    Probe.score (r^2) (fun _ : ι => weight ι))
  have hf : IntegrableOn f (Ioi 0) := by
    simp only [f, mul_sub]
    exact (scale_log_sum hp).1.sub (scale_log_sum (fun _ : ι => (weight_pos ι).le)).1
  have eq : EqOn (fun r : ℝ => (|(2:ℝ)| * r ^ ((2:ℝ)-1)) •
      scaleKernel p (r ^ (2:ℝ))) (fun r => 4 * f r) (Ioi 0) := by
    intro r hr
    have hr' : 0 < r := hr
    dsimp only [scaleKernel, f]
    rw [abs_of_pos (by norm_num : (0:ℝ) < 2), show (2:ℝ)-1 = 1 by norm_num, rpow_one,
      rpow_two, Real.sqrt_sq hr'.le, Real.log_pow, smul_eq_mul]
    norm_num
    field_simp
    ring
  have h2 : (2:ℝ) ≠ 0 := by norm_num
  refine ⟨(integrableOn_Ioi_comp_rpow_iff (scaleKernel p) h2).mp
    (IntegrableOn.congr_fun (hf.const_mul 4) eq.symm measurableSet_Ioi), ?_⟩
  rw [← integral_comp_rpow_Ioi (scaleKernel p) h2, setIntegral_congr_fun measurableSet_Ioi eq,
    integral_const_mul, ← scale_entropy hp]
  change -(4 * ∫ r in Ioi (0:ℝ), f r) / _ = _ * ∫ r in Ioi (0:ℝ), f r
  ring

/-- The two integral representations use the original rational scale
score on one side and the optimal binary prediction gain on the other. -/
theorem scale_prior_identity {p : ι → ℝ} (hp : ∀ i, 0 ≤ p i) (hn : ∑ i, p i = 1) :
    -(∫ c in Ioi (0:ℝ), scaleKernel p c) / (2 * π * log 2) =
      (∫ t in (0:ℝ)..1, gain p t / t) / log 2 :=
  (scale_transform hp).2.trans (prior_integral hp hn).symm

end Unified
