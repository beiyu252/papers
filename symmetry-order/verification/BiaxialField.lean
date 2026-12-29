import BiaxialBand

/-!
# All three Einstein tests and the nonzero shear contribution

The two transverse pressures coincide. The axial pressure vanishes.
All equalities are verified on the whole positive proper-time axis,
including the Hamiltonian constraint as a field equation, with no
energy-balance postulate.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false

namespace Calibration
open Real Moving

open Directional.Axes
namespace Biaxial.Mix
variable (K : Mix) {d : Drive} (A : Trial d) {u : ℝ} (h : 0 < u)

def X (u : ℝ) := 2*K.slope u/(9*u)
def Z (u : ℝ) := 4*K.length u/(9*u^2)
def excess (u : ℝ) := K.X u-K.Z u
def cell : Patch :=
  ⟨_,K.vol h,0,Intrinsic.diagonal (H u) (H u) (K.speed u)⟩

include h

theorem integral :
    K.X u = K.V u * (H u*K.speed u) ∧ K.Z u = K.V u * H u^2 := by
  have a := K.positive h
  rw [X,Z,V,speed,H,width,clock]
  constructor <;> field_simp <;> ring

theorem spectrum : 2*K.X u + K.Z u = K.mass u := by
  rw [X,Z,length,slope,mass]
  field_simp
  ring

theorem constraint :
    K.rho A u = H u^2 + 2*H u*K.speed u := by
  rw [(K.measured A h).1,← K.spectrum h,(K.integral h).1,(K.integral h).2,
    div_eq_iff (K.vol h).ne']
  ring

theorem transverse :
    K.P A u = -(D H u+D K.speed u+H u^2+(K.speed u)^2+H u*K.speed u) := by
  have v := K.positive h
  rw [(K.measured A h).2,Biaxial.change h,K.acceleration h,speed,H,V,width,clock]
  field_simp
  rw [length,slope,gradient]
  field_simp
  ring

theorem longitudinal_pressure : -(2*D H u+3*H u^2) = 0 := by
  rw [Biaxial.change h,H]
  field_simp
  ring

theorem einstein :
    K.rho A u = H u^2+2*H u*K.speed u ∧
    K.P A u = -(D H u+D K.speed u+H u^2+(K.speed u)^2+H u*K.speed u) ∧
    -(2*D H u+3*H u^2) = 0 :=
  ⟨K.constraint A h,K.transverse A h,longitudinal_pressure h⟩

theorem sectionals : (K.cell h).J =
    Intrinsic.diagonal (H u*K.speed u) (H u*K.speed u) (H u^2) := by
  funext i
  fin_cases i <;> simp [Patch.J,cell,Intrinsic.gauss,Intrinsic.diagonal,cof] <;> ring

theorem normal : A.normal u (K.band A h) (K.cell h) := by
  rw [Trial.normal,K.loaded A h,Patch.load,Patch.m,K.sectionals h]
  change K.V u * Intrinsic.trace3 _ = _
  have k := (K.einstein A h).1
  rw [(K.measured A h).1,div_eq_iff (K.vol h).ne'] at k
  rw [k]
  simp [Intrinsic.trace3,Intrinsic.diagonal]
  ring

theorem deviation :
    (K.cell h).shearTerm = 4/5 * (K.excess u)^2 := by
  rw [Patch.shearTerm,Patch.v,K.sectionals h,excess,(K.integral h).1,(K.integral h).2]
  simp [Intrinsic.spread,Intrinsic.diagonal,Directional.Axes.frobenius,
    Directional.Axes.shear,Directional.Axes.theta,cell]
  ring

end Biaxial.Mix

end Calibration
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Calibration.Biaxial.Mix.integral
#print axioms SymmetryOrder.Controller.Calibration.Biaxial.Mix.spectrum
#print axioms SymmetryOrder.Controller.Calibration.Biaxial.Mix.constraint
#print axioms SymmetryOrder.Controller.Calibration.Biaxial.Mix.transverse
#print axioms SymmetryOrder.Controller.Calibration.Biaxial.Mix.longitudinal_pressure
#print axioms SymmetryOrder.Controller.Calibration.Biaxial.Mix.einstein
#print axioms SymmetryOrder.Controller.Calibration.Biaxial.Mix.sectionals
#print axioms SymmetryOrder.Controller.Calibration.Biaxial.Mix.normal
#print axioms SymmetryOrder.Controller.Calibration.Biaxial.Mix.deviation
