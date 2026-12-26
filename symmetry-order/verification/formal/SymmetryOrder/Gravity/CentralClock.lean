import SymmetryOrder.Gravity.GravitationalEnergy

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial.Data

/-!
# Constructing the lapse for regular profiles

A regular central profile can be written as (1-q²)/2 = r² b(r) with
b continuous. This condition is used only for model construction. The
general implication does not require it, any asymptotic behavior of the
lapse or a previously chosen normalization of time.
-/

open Real
variable {G : ℝ} (D : Data G)

def accelRate (x : ℝ) :=
  (1 - D.q (D.x x)^2) / (2 * D.r x * D.q (D.x x))

structure Clock where
  N : ℝ → ℝ
  central : N 0 = 1
  positive : ∀ x, 0 < N x
  derivative : ∀ x > 0, HasDerivAt N (N x * D.accelRate x) x

structure Profile where
  b : ℝ → ℝ
  cont : Continuous b
  match_q : ∀ z > 0, 1 - D.q z^2 = 2*(radius z)^2*b (radius z)

theorem accel_diff {x : ℝ} (hx : 0 < x) : DifferentiableAt ℝ D.accelRate x := by
  have hq := (D.radial_second hx).differentiableAt
  have hr := (D.proper_deriv hx.le).differentiableAt
  have hp := D.increasing _ (D.x_pos hx)
  have hh := D.r_pos hx
  exact ((hq.pow 2).const_sub 1).div
    ((hr.const_mul 2).mul hq) (mul_ne_zero (mul_ne_zero two_ne_zero hh.ne') hp.ne')

namespace Profile
variable {D} (B : D.Profile)

def rate (x : ℝ) := D.r x * B.b (D.r x) * D.stretch (D.r x)

theorem continuous : Continuous B.rate := by
  have hr : Continuous D.r := D.chart.symm.continuous
  exact (hr.mul (B.cont.comp hr)).mul (D.stretch_continuous.comp hr)

theorem rate_eq {x : ℝ} (hx : 0 < x) : B.rate x = D.accelRate x := by
  have hr := D.r_pos hx
  have hp := D.increasing _ (D.x_pos hx)
  rw [rate,accelRate,B.match_q _ (D.x_pos hx),stretch,max_eq_left hr.le,
    Data.x,radius_of_cube hr.le]
  field_simp

def clock : D.Clock where
  N x := exp (∫ z in (0:ℝ)..x, B.rate z)
  central := by simp
  positive := fun _ => Real.exp_pos _
  derivative := by
    intro x hx
    have h := intervalIntegral.integral_hasDerivAt_right
      (B.continuous.intervalIntegrable (μ := volume) 0 x)
      (B.continuous.stronglyMeasurableAtFilter _ _) B.continuous.continuousAt
    rw [← B.rate_eq hx]
    exact h.exp

end Profile

end Radial.Data

end SymmetryOrder

end
