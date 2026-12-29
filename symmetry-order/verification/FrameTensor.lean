import CalibratedWork

/-!
# All components from the orthonormal connection

The curvature convention is that of Directional.Berger. The flat
specialization has commuting spatial frame fields. The curved
specialization takes y = 1/r and h = 2/r. Time derivatives of the
spatial bracket coefficients are left free in the contraction.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false

namespace Calibration
open Real Moving

namespace Tensor
open Directional.Berger Index

def field (U V y h u v k j : ℝ) (a b : Index) :=
  let R := ric U V y h u v k j
  R a b - (-R T T+R X X+R Y Y+R Z Z)/2 * diagonal (-1) 1 1 a b

theorem components (U V y h u v k j : ℝ) :
    field U V y h u v k j =
      diagonal (U^2+2*U*V+2*h*y-y^2)
        (-(u+v+U^2+V^2+U*V)-y^2) (-(2*u+3*U^2)-2*h*y+3*y^2) := by
  funext a b
  cases a <;> cases b <;> simp only [field,Directional.Berger.tensor,Directional.Berger.diagonal] <;> ring

theorem flat (U V u v : ℝ) :
    field U V 0 0 u v 0 0 =
      diagonal (U^2+2*U*V) (-(u+v+U^2+V^2+U*V)) (-(2*u+3*U^2)) := by
  simp [components]

theorem isotropic (H d : ℝ) :
    field H H 0 0 d d 0 0 =
      diagonal (3*H^2) (-2*d-3*H^2) (-2*d-3*H^2) := by
  rw [flat]
  congr 1 <;> ring

theorem round (r : ℝ) :
    field 0 0 (1/r) (2/r) 0 0 0 0 =
      diagonal (3/r^2) (-1/r^2) (-1/r^2) := by
  rw [components]
  congr 1 <;> ring

variable {d : Drive} (A : Trial d)

theorem static {r : ℝ} (h : 0 < r) (t : ℝ) :
    field 0 0 (1/r) (2/r) 0 0 0 0 = diagonal ((Closed.sphere h).density A t)
      ((Closed.sphere h).stress A t) ((Closed.sphere h).stress A t) := by
  obtain ⟨_,a,b⟩ := Closed.field A h t (mem_univ _)
  rw [round,a,b]
  have z := (hasDerivAt_const t (0:ℝ)).deriv
  simp only [Round.sectional,Closed.sphere,z]
  congr 1 <;> ring

theorem expanding (K : Expansion.Index) {t : ℝ} (h : t ∈ Expansion.window) :
    field (K.H t) (K.H t) 0 0 (deriv K.H t) (deriv K.H t) 0 0 =
      diagonal (K.model.density A t) (K.model.stress A t) (K.model.stress A t) := by
  obtain ⟨_,a,b⟩ := K.field A t h
  rw [isotropic,a,b]
  simp [Round.sectional,Expansion.Index.model]

theorem shearing (K : Biaxial.Mix) {u : ℝ} (h : 0 < u) :
    field (Biaxial.H u) (K.speed u) 0 0 (Biaxial.D Biaxial.H u)
      (Biaxial.D K.speed u) 0 0 = diagonal (K.rho A u) (K.P A u) 0 := by
  obtain ⟨a,b,c⟩ := K.einstein A h
  rw [flat,a,b,c]

theorem gravity (K : Biaxial.Mix) {u : ℝ} (h : 0 < u) :
    let R := Directional.Berger.curvature (Biaxial.H u) (K.speed u)
      0 0 (Biaxial.D Biaxial.H u) (Biaxial.D K.speed u) 0 0
    R X Z Z X = (K.cell h).J 1 ∧ R X Y Y X = (K.cell h).J 2 := by
  intro R
  have a := Directional.Berger.sectionals (Biaxial.H u) (K.speed u)
      0 0 (Biaxial.D Biaxial.H u) (Biaxial.D K.speed u) 0 0
  simp only [R,a.1,a.2,K.sectionals h]
  simp [Intrinsic.diagonal]

end Tensor

end Calibration
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Calibration.Tensor.components
#print axioms SymmetryOrder.Controller.Calibration.Tensor.flat
#print axioms SymmetryOrder.Controller.Calibration.Tensor.isotropic
#print axioms SymmetryOrder.Controller.Calibration.Tensor.round
#print axioms SymmetryOrder.Controller.Calibration.Tensor.static
#print axioms SymmetryOrder.Controller.Calibration.Tensor.expanding
#print axioms SymmetryOrder.Controller.Calibration.Tensor.shearing
#print axioms SymmetryOrder.Controller.Calibration.Tensor.gravity
