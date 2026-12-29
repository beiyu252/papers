import VirtualPressure

/-!
# An expanding family on a common time interval

Units fix the initial ruler to one and its fractional rate to two.
The expansion law will be checked against both reduced Einstein
equations with the pressure from the independent marker test.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false

namespace Calibration
open Real Moving

namespace Expansion

structure Index where
  k : ℝ
  low : -1 ≤ k
  high : k ≤ 1

def window : Set ℝ := Ioi (-(1/4))

theorem start : 0 ∈ window := by norm_num [window]

namespace Index
variable (K : Index) {t : ℝ} (h : t ∈ window)

def l := 3-K.k
def u (t : ℝ) := 1+K.l*t
def a (t : ℝ) := (K.u t)^(2/K.l)
def H (t : ℝ) := 2/K.u t

theorem bounds : 2 ≤ K.l ∧ K.l ≤ 4 := by
  unfold l
  constructor <;> linarith [K.low,K.high]

theorem length_pos : 0 < K.l := by linarith [K.bounds.1]

theorem initial : K.a 0 = 1 ∧ K.H 0 = 2 := by
  simp [a,H,u]

theorem derivative (t : ℝ) : HasDerivAt K.u K.l t := by
  simpa only [mul_one] using ((hasDerivAt_id' t).const_mul K.l).const_add 1

include h

theorem good : 0 < K.u t := by
  have e : -(1/4:ℝ) < t := h
  unfold u
  linarith [mul_lt_mul_of_pos_left e K.length_pos,K.bounds.2]

theorem scale : 0 < K.a t := rpow_pos_of_pos (K.good h) _

theorem speed : 0 < K.H t := div_pos two_pos (K.good h)

theorem clock : HasDerivAt K.a (K.H t*K.a t) t := by
  have b := K.good h
  have c := K.length_pos
  convert (K.derivative t).rpow_const (p := 2/K.l) (Or.inl b.ne') using 1
  rw [H,a,rpow_sub_one b.ne']
  field_simp

theorem accel : HasDerivAt K.H (-K.l*(K.H t)^2/2) t := by
  have p := K.good h
  convert (hasDerivAt_const t (2:ℝ)).div (K.derivative t) p.ne' using 1
  unfold H
  ring

theorem volume : (K.a t)^3 = (K.a t)^K.k * (K.u t)^2 := by
  have b := K.scale h
  have v := K.good h
  have c := K.length_pos
  have z : (K.a t)^(3:ℝ) / (K.a t)^K.k = (K.u t)^2 := by
    rw [← rpow_sub b]
    change (K.a t)^K.l = _
    rw [a,← rpow_mul v.le,div_mul_cancel₀ _ c.ne']
    norm_cast
  rw [show (K.a t)^(3:ℝ) = (K.a t)^3 by norm_cast] at z
  exact ((div_eq_iff (rpow_pos_of_pos b K.k).ne').mp z).trans (mul_comm _ _)

theorem normal : 12 * (K.a t)^K.k / (K.a t)^3 = 3*(K.H t)^2 := by
  rw [K.volume h,H]
  have u := K.good h
  have x := rpow_pos_of_pos (K.scale h) K.k
  field_simp
  ring

theorem expanding : 0 < K.H t * K.a t := mul_pos (K.speed h) (K.scale h)

end Index
end Expansion

end Calibration
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Calibration.Expansion.start
#print axioms SymmetryOrder.Controller.Calibration.Expansion.Index.bounds
#print axioms SymmetryOrder.Controller.Calibration.Expansion.Index.length_pos
#print axioms SymmetryOrder.Controller.Calibration.Expansion.Index.initial
#print axioms SymmetryOrder.Controller.Calibration.Expansion.Index.derivative
#print axioms SymmetryOrder.Controller.Calibration.Expansion.Index.good
#print axioms SymmetryOrder.Controller.Calibration.Expansion.Index.scale
#print axioms SymmetryOrder.Controller.Calibration.Expansion.Index.speed
#print axioms SymmetryOrder.Controller.Calibration.Expansion.Index.clock
#print axioms SymmetryOrder.Controller.Calibration.Expansion.Index.accel
#print axioms SymmetryOrder.Controller.Calibration.Expansion.Index.volume
#print axioms SymmetryOrder.Controller.Calibration.Expansion.Index.normal
#print axioms SymmetryOrder.Controller.Calibration.Expansion.Index.expanding
