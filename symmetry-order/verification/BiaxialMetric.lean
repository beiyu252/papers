import LeafTotals

/-!
# A shearing family with the same first fundamental data at one instant

On a unit-period three-torus let the two transverse rulers be u²,
the longitudinal ruler C(u) and the lapse 3u². Thus proper time
is u³. Every member has C(1)=C'(1)=1. The parameter affects C''.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false

namespace Calibration
open Real Moving

namespace Biaxial

structure Mix where
  l : ℝ
  low : 0 ≤ l
  high : l ≤ 1

def clock (u : ℝ) := 3*u^2
def D (f : ℝ → ℝ) (u : ℝ) := deriv f u / clock u
def width (u : ℝ) := u^2
def H (u : ℝ) := 2/(3*u^3)

theorem proper (u : ℝ) : HasDerivAt (fun x => x^3) (clock u) u := by
  simpa [clock] using (hasDerivAt_id' u).pow 3

theorem transverse (u : ℝ) : HasDerivAt width (2*u) u := by
  simpa [width] using (hasDerivAt_id' u).pow 2

theorem velocity {u : ℝ} (h : 0 < u) : D width u/width u = H u := by
  rw [D,(transverse u).deriv,clock,H,width]
  field_simp

theorem change {u : ℝ} (h : 0 < u) : D H u = -2/(3*u^6) := by
  have a : HasDerivAt H (-2/u^4) u := by
    convert (hasDerivAt_const u (2:ℝ)).div ((proper u).const_mul 3)
      (by positivity) using 1
    rw [clock]
    field_simp
    ring
  rw [D,a.deriv,clock]
  field_simp

namespace Mix
variable (K : Mix)
def length (u : ℝ) := (1-K.l)*u + K.l*((3+u^4)/4)
def slope (u : ℝ) := (1-K.l) + K.l*u^3
def speed (u : ℝ) := K.slope u/(clock u*K.length u)
def V (u : ℝ) := width u*width u*K.length u

theorem length_rate (u : ℝ) : HasDerivAt K.length (K.slope u) u := by
  have a := hasDerivAt_id' u
  convert (a.const_mul (1-K.l)).add
    (((((a.pow 4).const_add 3).div_const 4)).const_mul K.l) using 1
  norm_num [slope]

theorem slope_rate (u : ℝ) : HasDerivAt K.slope (3*K.l*u^2) u := by
  convert ((proper u).const_mul K.l).const_add (1-K.l) using 1
  rw [clock]
  ring

theorem initial : K.length 1 = 1 ∧ K.slope 1 = 1 := by
  unfold length slope
  constructor <;> ring

theorem joint : K.V 1 = 1 ∧ H 1 = 2/3 ∧ K.speed 1 = 1/3 := by
  norm_num [V,speed,width,H,K.initial.1,K.initial.2,clock]

variable {u : ℝ} (h : 0 < u)
include h

theorem positive : 0 < K.length u := by
  unfold length
  have b := K.low
  rcases K.high.eq_or_lt with a|a
  · rw [a]
    positivity
  · have z := sub_pos.mpr a
    positivity

theorem vol : 0 < K.V u :=
  mul_pos (mul_pos (pow_pos h 2) (pow_pos h 2)) (K.positive h)

omit h in
theorem longitudinal : D K.length u/K.length u = K.speed u := by
  rw [D,(K.length_rate u).deriv,speed]
  ring

theorem acceleration :
    D K.speed u =
    (3*K.l*u^2*(clock u*K.length u) -
      K.slope u * (6*u*K.length u + clock u*K.slope u)) /
      (clock u*K.length u)^2 / clock u := by
  have a : HasDerivAt clock (6*u) u := by
    convert (transverse u).const_mul 3 using 1
    ring
  have b : 0 < clock u := by unfold clock; positivity
  exact congrArg (· / clock u)
    ((K.slope_rate u).div (a.mul (K.length_rate u)) (mul_pos b (K.positive h)).ne').deriv

end Mix
end Biaxial

end Calibration
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Calibration.Biaxial.proper
#print axioms SymmetryOrder.Controller.Calibration.Biaxial.transverse
#print axioms SymmetryOrder.Controller.Calibration.Biaxial.velocity
#print axioms SymmetryOrder.Controller.Calibration.Biaxial.change
#print axioms SymmetryOrder.Controller.Calibration.Biaxial.Mix.length_rate
#print axioms SymmetryOrder.Controller.Calibration.Biaxial.Mix.slope_rate
#print axioms SymmetryOrder.Controller.Calibration.Biaxial.Mix.initial
#print axioms SymmetryOrder.Controller.Calibration.Biaxial.Mix.joint
#print axioms SymmetryOrder.Controller.Calibration.Biaxial.Mix.positive
#print axioms SymmetryOrder.Controller.Calibration.Biaxial.Mix.vol
#print axioms SymmetryOrder.Controller.Calibration.Biaxial.Mix.longitudinal
#print axioms SymmetryOrder.Controller.Calibration.Biaxial.Mix.acceleration
