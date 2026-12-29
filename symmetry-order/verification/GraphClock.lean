import PhysicalReception

/-!
# A smooth change of simultaneity on a compact spatial product

In the product of the time line, a circle of period 2π and the
unit sphere, the proper-time coordinate on leaf s is
s + sin(s) sin(x)/2. We check global coverage and the induced
line element. Varying a leaf differs from scanning a fixed leaf.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false

namespace Calibration
open Real Moving

namespace Tilt

def stamp (s x : ℝ) := s + sin s * sin x / 2
def lapse (s x : ℝ) := 1 + cos s * sin x / 2
def slope (s x : ℝ) := sin s * cos x / 2
def rod (s x : ℝ) := √(1-slope s x^2)

theorem clock (s x : ℝ) : HasDerivAt (fun y => stamp y x) (lapse s x) s :=
  (hasDerivAt_id' s).add (((hasDerivAt_sin s).mul_const (sin x)).div_const 2)

theorem spatial (s x : ℝ) : HasDerivAt (stamp s) (slope s x) x :=
  (((hasDerivAt_sin x).const_mul (sin s)).div_const 2).const_add s

theorem slope_change (s x : ℝ) :
    HasDerivAt (slope s) (sin s * -sin x / 2) x :=
  ((hasDerivAt_cos x).const_mul (sin s)).div_const 2

theorem small {a b : ℝ} (u : |a| ≤ 1) (v : |b| ≤ 1) :
    -(1/2:ℝ) ≤ a*b/2 ∧ a*b/2 ≤ 1/2 := by
  have e : |a*b| ≤ 1 := by rw [abs_mul]; exact (mul_le_mul u v (abs_nonneg b) one_pos.le).trans_eq (one_mul _)
  constructor <;> linarith [(abs_le.mp e).1,(abs_le.mp e).2]

theorem future (x : ℝ) : StrictMono (fun s => stamp s x) := by
  apply strictMono_of_deriv_pos
  intro s
  rw [(clock s x).deriv,lapse]
  linarith [(small (abs_cos_le_one s) (abs_sin_le_one x)).1]

theorem global (x : ℝ) : Function.Bijective (fun s => stamp s x) := by
  refine ⟨(future x).injective,fun y => ?_⟩
  have a (s : ℝ) := small (abs_sin_le_one s) (abs_sin_le_one x)
  have b : y ∈ Icc (stamp (y-1) x) (stamp (y+1) x) := by
    constructor <;> unfold stamp <;> linarith [(a (y-1)).2,(a (y+1)).1]
  have c : Continuous (fun s => stamp s x) := by unfold stamp; fun_prop
  obtain ⟨z,_,h⟩ := intermediate_value_Icc (by linarith : y-1 ≤ y+1) c.continuousOn b
  exact ⟨z,h⟩

theorem periodic (s x : ℝ) :
    stamp s (x+2*π) = stamp s x ∧ slope s (x+2*π) = slope s x ∧
    rod s (x+2*π) = rod s x := by
  simp [stamp,slope,rod,sin_add_two_pi,cos_add_two_pi]

theorem speed (s x : ℝ) : slope s x^2 ≤ 1/4 := by
  have e := small (abs_sin_le_one s) (abs_cos_le_one x)
  unfold slope
  nlinarith [e.1,e.2]

theorem spacelike (s x : ℝ) : 0 < 1-slope s x^2 := by linarith [speed s x]

theorem length (s x : ℝ) : 0 < rod s x := sqrt_pos.mpr (spacelike s x)

theorem induced (s x : ℝ) : rod s x^2 = 1-slope s x^2 := sq_sqrt (spacelike s x).le

theorem bounds (s x : ℝ) :
    1-slope s x^2 ≤ rod s x ∧ rod s x ≤ 1-slope s x^2/2 := by
  have a := length s x
  have b := induced s x
  have c : rod s x ≤ 1 := by nlinarith [sq_nonneg (slope s x)]
  constructor
  · nlinarith
  · linarith [sq_nonneg (rod s x-1)]

end Tilt

end Calibration
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Calibration.Tilt.clock
#print axioms SymmetryOrder.Controller.Calibration.Tilt.spatial
#print axioms SymmetryOrder.Controller.Calibration.Tilt.slope_change
#print axioms SymmetryOrder.Controller.Calibration.Tilt.small
#print axioms SymmetryOrder.Controller.Calibration.Tilt.future
#print axioms SymmetryOrder.Controller.Calibration.Tilt.global
#print axioms SymmetryOrder.Controller.Calibration.Tilt.periodic
#print axioms SymmetryOrder.Controller.Calibration.Tilt.speed
#print axioms SymmetryOrder.Controller.Calibration.Tilt.spacelike
#print axioms SymmetryOrder.Controller.Calibration.Tilt.length
#print axioms SymmetryOrder.Controller.Calibration.Tilt.induced
#print axioms SymmetryOrder.Controller.Calibration.Tilt.bounds
