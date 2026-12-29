import FrameTensor

/-!
# Cross-check of the compact product using the spherical connection

We specialize the archived spherical jet to a flat time-circle
factor and a unit round sphere, in an arbitrary angular chart.
The Einstein tensor and spatial sectional operator computed by
the connection agree with the projections used on the graphs.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false

namespace Calibration
open Real Moving

namespace Tensor
open Intrinsic.Spherical Directional.Berger Index

def product (c : ℝ) : Jet := ⟨⟨0,0,0,0,c⟩,1,0,0,0,0,0,0,0,0⟩

def basis : Index → Tilt.Vector
  | T => Tilt.T
  | X => Tilt.X
  | Index.Y => Tilt.Y
  | Z => Tilt.Z

theorem archived (c : ℝ) (i j : Index) :
    (product c).einstein i j = Tilt.ein (basis i) (basis j) := by
  rw [Jet.tensor,Tilt.stress]
  cases i <;> cases j <;>
    norm_num [basis,product,Jet.radial,Jet.round,Jet.cross,Jet.timeSphere,
      Jet.transport,Jet.momentum,Jet.block,Tilt.T,Tilt.X,Tilt.Y,Tilt.Z]

theorem angular (c : ℝ) :
    let R := (product c).curvature
    Directional.Axes.pack (R Y Z Z Y) (R Z X X Z) (R X Y Y X)
      (R Y Z X Z) (R Y Z Y X) (R Z X Y X) = Tilt.spatialOperator := by
  intro R
  obtain ⟨a,b,d,e,f,g⟩ := (product c).sectional
  simp only [R,a,b,d,e,f,g]
  funext i
  fin_cases i <;> norm_num [Tilt.spatialOperator,Intrinsic.diagonal,
    product,Jet.round,Jet.cross]

theorem projection (c s x : ℝ) :
    let n := Tilt.normal s x
    let e := (product c).einstein
    n.time^2*e T T + n.time*n.axis*(e T X+e X T) + n.axis^2*e X X =
      Intrinsic.trace3 (Tilt.patch s x).J := by
  intro n e
  rw [Tilt.gauss,← Tilt.density]
  simp only [e,archived,Tilt.stress,basis,n,Tilt.T,Tilt.X]
  ring

theorem separated (c : ℝ) (W : Directional.Axes.Six ℝ → ℝ)
    (p : 0 < W (let R := (product c).curvature
      Directional.Axes.pack (R Y Z Z Y) (R Z X X Z) (R X Y Y X)
        (R Y Z X Z) (R Y Z Y X) (R Z X Y X))) :
    Tilt.integral 0 W ≠ Tilt.integral (π/2) W := by
  intro h
  have a := angular c
  dsimp only at a p
  rw [a,(Tilt.obstruction W).mp h] at p
  exact lt_irrefl _ p

end Tensor

end Calibration
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Calibration.Tensor.archived
#print axioms SymmetryOrder.Controller.Calibration.Tensor.angular
#print axioms SymmetryOrder.Controller.Calibration.Tensor.projection
#print axioms SymmetryOrder.Controller.Calibration.Tensor.separated
