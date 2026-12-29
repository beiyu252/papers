import BulkLaw

/-!
# Static spectroscopy under a virtual change of scale

A marker is tested at fixed clock reading while its positive
ruler setting varies. Only the initial line is tuned to the initial
normal load. The pressure is a derivative of the marker expectation
at fixed preparation, not the time derivative of the work reading.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false

namespace Calibration
open Real Moving

namespace Trial
variable {D : Drive} (A : Trial D)

def line (t : ℝ) := 29+12*A.r t

theorem line_pos (t : ℝ) : 0 < A.line t := by
  unfold line
  linarith [(A.range t).1]

theorem standardizes (t : ℝ) : A.line t = A.line 0 := by
  let B : Band := ⟨0,1,le_rfl,one_pos⟩
  have e := (A.transports 0 t B B 0 0 0).trans (A.transports 0 0 B B 0 0 0).symm
  simpa only [A.spectroscopy,B,mul_one,zero_add,line] using e

def gain (μ k a : ℝ) := μ / A.line 0 * a^k

def marker {μ a : ℝ} (m : 0 < μ) (k : ℝ) (h : 0 < a) : Band :=
  ⟨0,A.gain μ k a,le_rfl,mul_pos (div_pos m (A.line_pos 0)) (rpow_pos_of_pos h k)⟩

def balance (t μ k a : ℝ) := A.line t * A.gain μ k a

theorem attained (t : ℝ) {μ a : ℝ} (m : 0 < μ) (k : ℝ) (h : 0 < a) :
    A.source t (A.marker m k h) = A.balance t μ k a := by
  rw [A.spectroscopy]
  exact zero_add _

theorem calibrated (t μ k a : ℝ) : A.balance t μ k a = μ * a^k := by
  rw [balance,A.standardizes t,gain,← mul_assoc,mul_div_cancel₀ _ (A.line_pos 0).ne']

theorem line_response (t μ k : ℝ) {a : ℝ} (h : 0 < a) :
    HasDerivAt (A.balance t μ k) (k * A.balance t μ k a / a) a := by
  have z := ((hasDerivAt_id' a).rpow_const (p := k) (Or.inl h.ne')).const_mul (μ / A.line 0)
  unfold balance gain
  convert z.const_mul (A.line t) using 1
  rw [rpow_sub_one h.ne']
  ring

def pressure (t μ k V a : ℝ) := -deriv (A.balance t μ k) a / (3*V*a^2)

theorem pressure_value (t μ k V : ℝ) {a : ℝ} (h : 0 < a) :
    A.pressure t μ k V a = -k * (μ * a^k / (V*a^3)) / 3 := by
  rw [pressure,(A.line_response t μ k h).deriv,A.calibrated]
  ring

theorem trial_work (t μ k : ℝ) {V a : ℝ} (z : 0 < V) (h : 0 < a) :
    HasDerivAt (fun y => A.balance t μ k y)
      (-A.pressure t μ k V a * (3*V*a^2)) a := by
  rw [pressure,neg_div,neg_neg,div_mul_cancel₀ _ (by positivity)]
  rw [(A.line_response t μ k h).deriv]
  exact A.line_response t μ k h

end Trial

end Calibration
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Calibration.Trial.line_pos
#print axioms SymmetryOrder.Controller.Calibration.Trial.standardizes
#print axioms SymmetryOrder.Controller.Calibration.Trial.attained
#print axioms SymmetryOrder.Controller.Calibration.Trial.calibrated
#print axioms SymmetryOrder.Controller.Calibration.Trial.line_response
#print axioms SymmetryOrder.Controller.Calibration.Trial.pressure_value
#print axioms SymmetryOrder.Controller.Calibration.Trial.trial_work
