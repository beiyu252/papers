import GraphStrain

/-!
# Two-sided estimates for the period of each leaf

An elementary antiderivative suffices to bound the proper period.
No evaluation of an elliptic integral or floating point estimate
is used in the separation argument.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false

namespace Calibration
open Real Moving

open MeasureTheory
namespace Tilt

def period (s : ℝ) := ∫ x in (0:ℝ)..2*π, rod s x

theorem regular (s : ℝ) : Continuous (rod s) := by
  unfold rod slope
  fun_prop

theorem bounded (s : ℝ) : IntervalIntegrable (rod s) volume 0 (2*π) :=
  (regular s).intervalIntegrable _ _

def trial (s a x : ℝ) := 1-a*slope s x^2
def primitive (s a x : ℝ) := x-a*sin s^2/4 * (x/2+sin (2*x)/4)

theorem derivative (s a x : ℝ) :
    HasDerivAt (primitive s a) (trial s a x) x := by
  have v := hasDerivAt_id' x
  have k := (v.const_mul 2).sin
  convert v.sub (((v.div_const 2).add (k.div_const 4)).const_mul (a*sin s^2/4)) using 1
  rw [trial,slope,cos_two_mul]
  ring

theorem test (s a : ℝ) : IntervalIntegrable (trial s a) volume 0 (2*π) := by
  have p : Continuous (trial s a) := by unfold trial slope; fun_prop
  exact p.intervalIntegrable _ _

theorem total (s a : ℝ) :
    ∫ x in (0:ℝ)..2*π, trial s a x = 2*π-a*π*sin s^2/4 := by
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _ => derivative s a x)
    (test s a)]
  unfold primitive
  rw [sin_two_mul (2*π),sin_two_pi]
  norm_num
  ring

theorem range (s : ℝ) :
    2*π-π*sin s^2/4 ≤ period s ∧ period s ≤ 2*π-π*sin s^2/8 := by
  have a : 0 ≤ 2*π := by positivity
  have l : (∫ x in (0:ℝ)..2*π, trial s 1 x) ≤ period s :=
    intervalIntegral.integral_mono_on a (test s 1) (bounded s) fun x _ =>
      by simpa only [trial,one_mul] using (bounds s x).1
  have r : period s ≤ ∫ x in (0:ℝ)..2*π, trial s (1/2) x :=
    intervalIntegral.integral_mono_on a (bounded s) (test s (1/2)) fun x _ => by
      rw [trial]
      linarith [(bounds s x).2]
  rw [total] at l r
  exact ⟨by linarith,by linarith⟩

theorem first : period 0 = 2*π := by
  obtain ⟨a,b⟩ := range 0
  rw [sin_zero] at a b
  linarith

theorem later :
    (7/8)*period 0 ≤ period (π/2) ∧ period (π/2) ≤ (15/16)*period 0 := by
  obtain ⟨a,b⟩ := range (π/2)
  rw [sin_pi_div_two] at a b
  rw [first]
  constructor <;> linarith

theorem less : period (π/2) < period 0 := by
  linarith [later.2,first,pi_pos]

theorem physical (s : ℝ) : 0 < period s := by
  have a := mul_le_mul_of_nonneg_left (show sin s^2 ≤ 1 by
    linarith [sin_sq_add_cos_sq s,sq_nonneg (cos s)]) pi_pos.le
  linarith [(range s).1,pi_pos]

end Tilt

end Calibration
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Calibration.Tilt.regular
#print axioms SymmetryOrder.Controller.Calibration.Tilt.bounded
#print axioms SymmetryOrder.Controller.Calibration.Tilt.derivative
#print axioms SymmetryOrder.Controller.Calibration.Tilt.test
#print axioms SymmetryOrder.Controller.Calibration.Tilt.total
#print axioms SymmetryOrder.Controller.Calibration.Tilt.range
#print axioms SymmetryOrder.Controller.Calibration.Tilt.first
#print axioms SymmetryOrder.Controller.Calibration.Tilt.later
#print axioms SymmetryOrder.Controller.Calibration.Tilt.less
#print axioms SymmetryOrder.Controller.Calibration.Tilt.physical
