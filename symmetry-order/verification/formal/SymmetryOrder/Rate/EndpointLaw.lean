import SymmetryOrder.Rate.CapArea
import Mathlib.MeasureTheory.Integral.DominatedConvergence

noncomputable section

open Set Real Filter Topology MeasureTheory

namespace SymmetryOrder.Rate.Ripple

/-!
# Smooth tests of a region on a probability space of arcs

The endpoint marginals and their product encode independent sampling.
The integral giving the endpoint discrepancy is computed, not assumed.
For the gradient integral only continuity of parallel areas at zero
and a bound on the chosen tube enter the limiting argument.
-/

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} [IsProbabilityMeasure μ]

structure Pair (μ : Measure Ω) (z : ℝ) where
  p : Ω → ℝ
  q : Ω → ℝ
  ip : Integrable p μ
  iq : Integrable q μ
  ipq : Integrable (fun w => p w * q w) μ
  bit : ∀ᵐ w ∂μ, (p w = 0 ∨ p w = 1) ∧ (q w = 0 ∨ q w = 1)
  first : ∫ w, p w ∂μ = z
  second : ∫ w, q w ∂μ = z
  pair : ∫ w, p w * q w ∂μ = z^2

variable {z b : ℝ}

omit [IsProbabilityMeasure μ] in
theorem Pair.difference (s : Pair μ z) :
    (∫ w, |s.q w - s.p w| ∂μ) = 2*z*(1-z) := by
  calc
    _ = ∫ w, s.p w + s.q w - 2*(s.p w*s.q w) ∂μ := by
      apply integral_congr_ae
      filter_upwards [s.bit] with w hw
      rcases hw with ⟨ha|ha,hb|hb⟩ <;> norm_num [ha,hb]
    _ = _ := by
      have h : Integrable (fun w => s.p w + s.q w) μ := s.ip.add s.iq
      rw [integral_sub h (s.ipq.const_mul (2:ℝ)),integral_add s.ip s.iq,
        integral_const_mul,s.first,s.second,s.pair]
      ring

theorem Pair.endpoint (s : Pair μ z) (f g : ℕ → Ω → ℝ)
    (hi : ∀ n, Integrable (fun w => |g n w - f n w|) μ)
    (hf : ∀ n, ∀ᵐ w ∂μ, |g n w - f n w| ≤ 1)
    (h : ∀ᵐ w ∂μ, Tendsto (fun n => f n w) atTop (𝓝 (s.p w)) ∧
      Tendsto (fun n => g n w) atTop (𝓝 (s.q w))) :
    Tendsto (fun n => ∫ w, |g n w - f n w| ∂μ) atTop (𝓝 (2*z*(1-z))) := by
  rw [← s.difference]
  refine tendsto_integral_of_dominated_convergence (fun _ => (1:ℝ))
    (fun n => (hi n).aestronglyMeasurable) (integrable_const _) ?_ ?_
  · intro n
    simpa only [Real.norm_eq_abs,abs_abs] using hf n
  · filter_upwards [h] with w hw
    exact (hw.2.sub hw.1).abs

/-- The probability measure is the normalized derivative of a cutoff.
The sequence of widths tends to zero within a smooth tubular neighborhood. -/
structure Tube (b : ℝ) where
  ν : Measure ℝ
  prob : IsProbabilityMeasure ν
  A : ℝ → ℝ
  radius : ℕ → ℝ
  shrink : Tendsto radius atTop (𝓝 0)
  atZero : ContinuousAt A 0
  base : A 0 = b
  measurable : ∀ n, AEStronglyMeasurable (fun u => A (radius n*u)) ν
  M : ℝ
  uniform : ∀ n, ∀ᵐ u ∂ν, |A (radius n*u)| ≤ M

def Tube.g (T : Tube b) (n : ℕ) := ∫ u, T.A (T.radius n*u) ∂T.ν

theorem Tube.limit (T : Tube b) : Tendsto T.g atTop (𝓝 b) := by
  letI := T.prob
  have e : (∫ _ : ℝ, T.A 0 ∂T.ν) = b := by simp [T.base]
  have eq := congrArg (fun y => 𝓝 y) e
  rw [← show 𝓝 (∫ _ : ℝ, T.A 0 ∂T.ν) = 𝓝 b from eq]
  refine tendsto_integral_of_dominated_convergence (fun _ => T.M)
    T.measurable (integrable_const T.M) ?_ ?_
  · intro n
    simpa [Real.norm_eq_abs] using T.uniform n
  · apply Eventually.of_forall
    intro x
    have k : Tendsto (fun n => T.radius n*x) atTop (𝓝 0) := by
      simpa only [zero_mul] using T.shrink.mul_const x
    exact T.atZero.tendsto.comp k

end SymmetryOrder.Rate.Ripple
