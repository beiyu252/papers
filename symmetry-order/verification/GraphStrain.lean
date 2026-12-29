import ProductGravity

/-!
# Normal expansion and angular work of a tilted leaf

Differentiate the future unit normal in the unit radial direction.
The only nonzero principal rate drops out of its second compound.
The resulting report per coordinate interval still contains the
induced volume factor.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false

namespace Calibration
open Real Moving

open Force Directional.Axes
namespace Tilt

def speedNormal (s x : ℝ) : Vector :=
  ⟨deriv (fun u => (normal s u).time) x,deriv (fun u => (normal s u).axis) x,0,0⟩

def radialRate (s x : ℝ) :=
  metric (speedNormal s x) (radial s x) / rod s x

theorem bending (s x : ℝ) :
    radialRate s x = (sin s * -sin x/2)/rod s x^3 := by
  have p := length s x
  have k := slope_change s x
  have d : DifferentiableAt ℝ (rod s) x :=
    ((differentiableAt_const _).sub (k.differentiableAt.pow 2)).sqrt (spacelike s x).ne'
  have q := d.hasDerivAt
  have a := (hasDerivAt_const x (1:ℝ)).div q p.ne'
  have b := k.div q p.ne'
  have da : deriv (fun u => 1/rod s u) x = _ := a.deriv
  have db : deriv (fun u => slope s u/rod s u) x = _ := b.deriv
  simp only [radialRate,metric,speedNormal,normal,radial,da,db]
  field_simp
  ring

theorem differs :
    radialRate 0 (π/2) = 0 ∧ radialRate (π/2) (π/2) = -1/2 := by
  norm_num [bending,rod,slope,sin_pi_div_two,cos_pi_div_two]

theorem flat_compound (c : ℝ) : cof (Intrinsic.diagonal c 0 0) = 0 := by
  funext i
  fin_cases i <;> simp [cof,Intrinsic.diagonal]

def patch (s x : ℝ) : Patch :=
  ⟨4*π*rod s x,mul_pos (by positivity) (length s x),
    spatialOperator,Intrinsic.diagonal (radialRate s x) 0 0⟩

theorem gauss (s x : ℝ) : (patch s x).J = sections s x := by
  simp only [Patch.J,patch,Intrinsic.gauss,flat_compound,add_zero,fixed]

def localWork := √((1:ℝ)^2+4/5)

theorem positive : 0 < localWork := by unfold localWork; positivity

theorem unit (s x : ℝ) : (patch s x).amount = 4*π*rod s x*localWork := by
  rw [Patch.amount,← Patch.scaling,Patch.m,Patch.v,gauss,fixed]
  have e : Intrinsic.trace3 spatialOperator = 1 := by
    norm_num [Intrinsic.trace3,spatialOperator,Intrinsic.diagonal]
  rw [e,show Intrinsic.spread spatialOperator = 4/5 from Reading.spread_value]
  rfl

theorem work {F : Needle} (p : F.Test) (q : Scale.doubles F) (s x W : ℝ) :
    (patch s x).reads F W ↔ W = 4*π*rod s x*localWork := by
  rw [← unit]
  exact (patch s x).value p q

end Tilt

end Calibration
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Calibration.Tilt.bending
#print axioms SymmetryOrder.Controller.Calibration.Tilt.differs
#print axioms SymmetryOrder.Controller.Calibration.Tilt.flat_compound
#print axioms SymmetryOrder.Controller.Calibration.Tilt.gauss
#print axioms SymmetryOrder.Controller.Calibration.Tilt.positive
#print axioms SymmetryOrder.Controller.Calibration.Tilt.unit
#print axioms SymmetryOrder.Controller.Calibration.Tilt.work
