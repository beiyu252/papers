import SymmetryOrder.Intrinsic.Potential
import SymmetryOrder.Intrinsic.FlatGate
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

noncomputable section

open Real Set Topology Filter
open scoped ContDiff

namespace SymmetryOrder.Intrinsic.Delay

/-!
# Smooth FLRW histories on an isolated three-torus

Each release time b determines a global solution in proper time.
The additive constant in log scale is fixed at t=0. Release times
compared using the same past are nonnegative.
-/

def field (b t : ℝ) := expNegInvGlue (t-b)
def speed (b t : ℝ) := L 2 (field b t)
def rate (b t : ℝ) := H (field b t)
def logs (b t : ℝ) := ∫ x in (0:ℝ)..t, rate b x
def scale (b t : ℝ) := exp (logs b t)

theorem regular_field (b : ℝ) : ContDiff ℝ ∞ (field b) :=
  expNegInvGlue.contDiff.comp (contDiff_id.sub contDiff_const)

theorem regular_L (b : ℝ) (n : ℕ) : ContDiff ℝ ∞ (fun t => L n (field b t)) :=
  (gate_smooth n).comp (contDiff_id.sub contDiff_const)

theorem regular_rate (b : ℝ) : ContDiff ℝ ∞ (rate b) := by
  have a := regular_field b
  have u := regular_L b 1
  have v := regular_L b 2
  unfold rate H
  fun_prop

theorem d_logs (b t : ℝ) : HasDerivAt (logs b) (rate b t) t := by
  have c := (regular_rate b).continuous
  exact intervalIntegral.integral_hasDerivAt_right (c.intervalIntegrable 0 t)
    (c.stronglyMeasurableAtFilter _ _) c.continuousAt

theorem regular_scale (b : ℝ) : ContDiff ℝ ∞ (scale b) := by
  have h : ContDiff ℝ ∞ (logs b) := by
    rw [contDiff_infty_iff_deriv,show deriv (logs b) = rate b from funext fun t =>
      (d_logs b t).deriv]
    exact ⟨fun t => (d_logs b t).differentiableAt,regular_rate b⟩
  exact h.exp

theorem d_field (b t : ℝ) : HasDerivAt (field b) (speed b t) t := by
  simpa only [Function.comp_def,mul_one,field,speed] using
    (d_gate (t-b)).comp (h := fun x => x-b) t ((hasDerivAt_id' t).sub_const b)

theorem d_speed (b t : ℝ) :
    HasDerivAt (speed b) (L 4 (field b t) - 2*L 3 (field b t)) t := by
  simpa only [Function.comp_def,mul_one,field,speed] using
    (dd_gate (t-b)).comp (h := fun x => x-b) t ((hasDerivAt_id' t).sub_const b)

theorem d_scale (b t : ℝ) : HasDerivAt (scale b) (rate b t * scale b t) t := by
  simpa only [scale,mul_comm] using (d_logs b t).exp

theorem d_rate (b t : ℝ) : HasDerivAt (rate b) (-(speed b t)^2/2) t := by
  convert (dH (field b t)).comp t (d_field b t) using 1
  unfold speed
  ring

def density (x y : ℝ) := y^2/2+V x
def pressure (x y : ℝ) := y^2/2-V x

structure EinsteinScalar (a h x y : ℝ → ℝ) : Prop where
  positive : ∀ t, 0 < a t
  geometry : ∀ t, HasDerivAt a (h t * a t) t
  field : ∀ t, HasDerivAt x (y t) t
  constraint : ∀ t, 3*h t^2 = density (x t) (y t)
  spatial : ∀ t, HasDerivAt h (-(3*h t^2+pressure (x t) (y t))/2) t
  scalar : ∀ t, HasDerivAt y (-3*h t*y t - deriv V (x t)) t

theorem solves (b : ℝ) : EinsteinScalar (scale b) (rate b) (field b) (speed b) where
  positive _ := exp_pos _
  geometry := d_scale b
  field := d_field b
  constraint t := by rw [density,V_eq,speed,rate]; ring
  spatial t := by
    convert d_rate b t using 1
    rw [pressure,V_eq,speed,rate]
    ring
  scalar t := by
    convert d_speed b t using 1
    rw [(dV _).deriv,force,rate,speed]
    ring

end SymmetryOrder.Intrinsic.Delay
