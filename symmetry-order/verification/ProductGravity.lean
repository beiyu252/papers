import GraphClock

/-!
# Lorentz frame and field components of the product geometry

Starting with the constant-curvature sphere factor and the flat
two-plane, contract the algebraic curvature tensor to obtain
the four-dimensional Einstein tensor. The frame on every graph
has the same normal density, radial tension and spatial sectionals.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false

namespace Calibration
open Real Moving

namespace Tilt

structure Vector where
  time : ℝ
  axis : ℝ
  y : ℝ
  z : ℝ

def T : Vector := ⟨1,0,0,0⟩
def X : Vector := ⟨0,1,0,0⟩
def Y : Vector := ⟨0,0,1,0⟩
def Z : Vector := ⟨0,0,0,1⟩

def metric (a b : Vector) :=
  -a.time*b.time+a.axis*b.axis+a.y*b.y+a.z*b.z

/-- Product curvature in an orthonormal frame. -/
def R (u v w z : Vector) := (u.y*v.z-u.z*v.y)*(w.y*z.z-w.z*z.y)

def ric (a b : Vector) := -R T a T b + R X a X b + R Y a Y b + R Z a Z b
def scalar := -ric T T + ric X X + ric Y Y + ric Z Z
def ein (a b : Vector) := ric a b - scalar/2 * metric a b

theorem trace : scalar = 2 := by norm_num [scalar,ric,R,T,X,Y,Z]

theorem stress (a b : Vector) :
    ein a b = a.time*b.time-a.axis*b.axis := by
  rw [ein,trace]
  simp [ric,R,metric,T,X,Y,Z]
  ring

def normal (s x : ℝ) : Vector := ⟨1/rod s x,slope s x/rod s x,0,0⟩
def radial (s x : ℝ) : Vector := ⟨slope s x/rod s x,1/rod s x,0,0⟩

theorem ortho (s x : ℝ) :
    let n := normal s x
    let e := radial s x
    0 < n.time ∧ metric n n = -1 ∧ metric n e = 0 ∧ metric e e = 1 := by
  intro n e
  have h := length s x
  have b := induced s x
  simp only [n,e,metric,normal,radial]
  refine ⟨by positivity,?_,?_,?_⟩ <;> field_simp <;> linarith

theorem projection (s x : ℝ) :
    let n := normal s x
    let e := radial s x
    ein n n = 1 ∧ ein n e = 0 ∧ ein e e = -1 ∧ ein Y Y = 0 ∧ ein Z Z = 0 := by
  intro n e
  obtain ⟨_,a,b,c⟩ := ortho s x
  change metric n n = -1 at a
  change metric n e = 0 at b
  change metric e e = 1 at c
  have ny : n.y = 0 := rfl
  have nz : n.z = 0 := rfl
  have ey : e.y = 0 := rfl
  have ez : e.z = 0 := rfl
  simp only [metric,ny,nz,ey,ez,mul_zero,add_zero] at a b c
  simp only [stress,Y,Z]
  exact ⟨by linarith,by linarith,by linarith,by ring,by ring⟩

def sections (s x : ℝ) : Directional.Axes.Six ℝ :=
  let e := radial s x
  Directional.Axes.pack (R Y Z Y Z) (R Z e Z e) (R e Y e Y)
    (R Y Z Z e) (R Z e e Y) (R e Y Y Z)

def spatialOperator := Intrinsic.diagonal 1 0 0

theorem fixed (s x : ℝ) : sections s x = spatialOperator := by
  funext i
  fin_cases i <;> simp [sections,spatialOperator,Intrinsic.diagonal,R,Y,Z,radial]

theorem density (s x : ℝ) :
    ein (normal s x) (normal s x) = Intrinsic.trace3 (sections s x) := by
  rw [(projection s x).1,fixed]
  norm_num [Intrinsic.trace3,spatialOperator,Intrinsic.diagonal]

end Tilt

end Calibration
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Calibration.Tilt.trace
#print axioms SymmetryOrder.Controller.Calibration.Tilt.stress
#print axioms SymmetryOrder.Controller.Calibration.Tilt.ortho
#print axioms SymmetryOrder.Controller.Calibration.Tilt.projection
#print axioms SymmetryOrder.Controller.Calibration.Tilt.fixed
#print axioms SymmetryOrder.Controller.Calibration.Tilt.density
