import SymmetryOrder.Rate.ArcTest

noncomputable section

open Real Set MeasureTheory Filter Topology
open scoped ENNReal

namespace SymmetryOrder.Rate.Shape.Sharp

/-!
# Rotationally invariant reweighting of pairs of endpoints

The angular kernel is symmetric under reversing one endpoint. Hence
its length moment is π/2 times its mean. The directional first moment
is unchanged. The integrated estimate is derived by Fubini and DCT.
-/

open Ripple

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} [IsProbabilityMeasure μ]
    {z b : ℝ}

structure EvenWeight (a : Arc μ z b) (w : Ω → ℝ) : Prop where
  meas : Measurable w
  range : ∀ u, w u ∈ Icc (0:ℝ) 1
  isotropic : ∀ n, ∀ t ∈ Icc (0:ℝ) 1, (∫ u, w u * |a.df n t u| ∂μ) =
    (∫ u, w u ∂μ) * angle * cosine * (2/π*a.tube.g n)

namespace EvenWeight

variable {a : Arc μ z b} {w : Ω → ℝ} (h : EvenWeight a w)
include h

omit [IsProbabilityMeasure μ] in
theorem step (n : ℕ) :
    Integrable (fun u => w u * |a.f n 1 u - a.f n 0 u|) μ :=
  (a.measurable n).bdd_mul h.meas.aestronglyMeasurable
    ⟨1,fun u => by rw [norm_eq_abs,abs_of_nonneg (h.range u).1]; exact (h.range u).2⟩

theorem estimate (n : ℕ) :
    (∫ u, w u * |a.f n 1 u - a.f n 0 u| ∂μ) ≤ (∫ u, w u ∂μ) * a.tube.g n / 2 := by
  have joint : Integrable (fun p : ℝ × Ω => w p.2 * |a.df n p.1 p.2|)
      ((MeasureTheory.volume.restrict (Ioc (0:ℝ) 1)).prod μ) :=
    (a.joint n).bdd_mul (h.meas.comp measurable_snd).aestronglyMeasurable
      ⟨1,fun p => by rw [norm_eq_abs,abs_of_nonneg (h.range _).1]; exact (h.range _).2⟩
  have hi : Integrable (fun u => ∫ t in (0:ℝ)..1, w u * |a.df n t u|) μ := by
    simp_rw [intervalIntegral.integral_of_le zero_le_one]
    exact joint.integral_prod_right
  have le : ∀ᵐ u ∂μ,
      w u * |a.f n 1 u - a.f n 0 u| ≤ ∫ t in (0:ℝ)..1, w u * |a.df n t u| := by
    filter_upwards [a.segment n] with u hu
    rw [intervalIntegral.integral_const_mul]
    exact mul_le_mul_of_nonneg_left hu (h.range u).1
  apply (integral_mono_ae (h.step n) hi le).trans_eq
  have k := intervalIntegral_integral_swap (μ := μ) (a := (0:ℝ)) (b := 1)
    (f := fun t u => w u * |a.df n t u|) (by
      simpa only [uIoc_of_le zero_le_one,Function.uncurry] using joint)
  rw [← k]
  calc
    _ = ∫ _ in (0:ℝ)..1, (∫ u, w u ∂μ) * angle * cosine * (2/π*a.tube.g n) := by
      apply intervalIntegral.integral_congr
      simpa only [uIcc_of_le zero_le_one] using h.isotropic n
    _ = _ := by
      rw [intervalIntegral.integral_const,smul_eq_mul,angle_mean,cosine_mean]
      field_simp
      ring

theorem endpoint :
    (∫ u, w u * |a.ends.q u - a.ends.p u| ∂μ) ≤ (∫ u, w u ∂μ) * b / 2 := by
  have hd : Tendsto (fun n => ∫ u, w u * |a.f n 1 u - a.f n 0 u| ∂μ) atTop
      (𝓝 (∫ u, w u * |a.ends.q u - a.ends.p u| ∂μ)) := by
    refine tendsto_integral_of_dominated_convergence (fun _ => (1:ℝ))
      (fun n => (h.step n).aestronglyMeasurable) (integrable_const _) ?_ ?_
    · intro n
      filter_upwards [a.bounded n] with u hu
      rw [norm_eq_abs,abs_mul,abs_abs,abs_of_nonneg (h.range u).1]
      exact (mul_le_of_le_one_right (h.range u).1 hu).trans (h.range u).2
    · filter_upwards [a.limit] with u hu
      exact ((hu.2.sub hu.1).abs).const_mul _
  exact le_of_tendsto_of_tendsto hd ((a.tube.limit.const_mul _).div_const _)
    (Eventually.of_forall h.estimate)

end EvenWeight

end SymmetryOrder.Rate.Shape.Sharp
