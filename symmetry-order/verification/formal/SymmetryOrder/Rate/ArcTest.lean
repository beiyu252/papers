import SymmetryOrder.Rate.EndpointLaw
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

noncomputable section

open Set Real Filter Topology MeasureTheory

namespace SymmetryOrder.Rate.Ripple

/-!
# The random geodesic estimate via calculus and integration

The input is a smooth test on every arc. Isotropy only enters through
the first absolute directional moment at each fraction of the arc.
The endpoint and tube limits and the path inequality are consequences.
-/

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} [IsProbabilityMeasure μ]

structure Arc (μ : Measure Ω) (z b : ℝ) where
  ends : Pair μ z
  tube : Tube b
  f : ℕ → ℝ → Ω → ℝ
  df : ℕ → ℝ → Ω → ℝ
  measurable : ∀ n, Integrable (fun w => |f n 1 w - f n 0 w|) μ
  bounded : ∀ n, ∀ᵐ w ∂μ, |f n 1 w - f n 0 w| ≤ 1
  limit : ∀ᵐ w ∂μ, Tendsto (fun n => f n 0 w) atTop (𝓝 (ends.p w)) ∧
    Tendsto (fun n => f n 1 w) atTop (𝓝 (ends.q w))
  deriv : ∀ n, ∀ᵐ w ∂μ, ∀ t ∈ Icc (0:ℝ) 1,
    HasDerivAt (fun s => f n s w) (df n t w) t
  along : ∀ n, ∀ᵐ w ∂μ, IntervalIntegrable (fun t => df n t w) MeasureTheory.volume 0 1
  joint : ∀ n, Integrable (fun p : ℝ × Ω => |df n p.1 p.2|)
    ((MeasureTheory.volume.restrict (Ioc (0:ℝ) 1)).prod μ)
  isotropic : ∀ n, ∀ t ∈ Icc (0:ℝ) 1,
    (∫ w, |df n t w| ∂μ) = angle * cosine * (2/π*tube.g n)

variable {z b : ℝ}

omit [IsProbabilityMeasure μ] in
theorem Arc.segment (a : Arc μ z b) (n : ℕ) :
    ∀ᵐ w ∂μ, |a.f n 1 w - a.f n 0 w| ≤ ∫ t in (0:ℝ)..1, |a.df n t w| := by
  filter_upwards [a.deriv n,a.along n] with w hd ht
  have hc : (∫ t in (0:ℝ)..1, a.df n t w) = a.f n 1 w - a.f n 0 w := by
    refine intervalIntegral.integral_eq_sub_of_hasDerivAt (f := fun t => a.f n t w) ?_ ht
    simpa only [uIcc_of_le zero_le_one] using hd
  rw [← hc]
  exact intervalIntegral.abs_integral_le_integral_abs zero_le_one

theorem Arc.estimate (a : Arc μ z b) (n : ℕ) :
    (∫ w, |a.f n 1 w - a.f n 0 w| ∂μ) ≤ (2/π)*angle*cosine*a.tube.g n := by
  have h : Integrable (fun w => ∫ t in (0:ℝ)..1, |a.df n t w|) μ := by
    simp_rw [intervalIntegral.integral_of_le zero_le_one]
    exact (a.joint n).integral_prod_right
  apply (integral_mono_ae (a.measurable n) h (a.segment n)).trans_eq
  have k := intervalIntegral_integral_swap (μ := μ) (a := (0:ℝ)) (b := 1)
    (f := fun t w => |a.df n t w|) (by
      simpa only [uIoc_of_le zero_le_one,Function.uncurry] using a.joint n)
  rw [← k]
  calc
    _ = ∫ _ in (0:ℝ)..1, angle*cosine*(2/π*a.tube.g n) := by
      apply intervalIntegral.integral_congr
      simpa only [uIcc_of_le zero_le_one] using a.isotropic n
    _ = _ := by rw [intervalIntegral.integral_const,smul_eq_mul]; ring

theorem Arc.checked (a : Arc μ z b) : pathTest z b :=
  ⟨fun n => ∫ w, |a.f n 1 w - a.f n 0 w| ∂μ, a.tube.g,
    a.ends.endpoint (fun n => a.f n 0) (fun n => a.f n 1)
      a.measurable a.bounded a.limit, a.tube.limit, a.estimate⟩

def sampled (z b : ℝ) : Prop :=
  ∃ (Ω : Type) (_ : MeasurableSpace Ω) (μ : Measure Ω),
    IsProbabilityMeasure μ ∧ Nonempty (Arc μ z b)

theorem tested (p : sampled z b) : pathTest z b := by
  obtain ⟨Ω,V,μ,h,⟨a⟩⟩ := p
  letI := h
  exact a.checked

theorem sampled_bound (p : sampled z b) : 4*z*(1-z) ≤ b := area_bound (tested p)

end SymmetryOrder.Rate.Ripple
