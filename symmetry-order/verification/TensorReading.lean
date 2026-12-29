import ProductConnection

/-!
# Certified families for instantaneous underdetermination

The same object now carries the full Einstein tensor, material
responses, operational outputs and their derivatives. A putative
rate law need only fit actual members of this certified class.
The two endpoint mixtures already contradict it.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false

namespace Calibration
open Real Moving

open Force
namespace Tensor
open Directional.Berger Index

variable {d : Drive} (A : Trial d) {F : Needle}
    (p : F.Test) (q : Scale.doubles F)

def certified (K : Biaxial.Mix) (F : Needle) :=
  ∀ u, ∀ h : 0 < u, 0 < Biaxial.clock u ∧
    Biaxial.D Biaxial.width u/Biaxial.width u = Biaxial.H u ∧
    Biaxial.D K.length u/K.length u = K.speed u ∧
    field (Biaxial.H u) (K.speed u) 0 0 (Biaxial.D Biaxial.H u)
      (Biaxial.D K.speed u) 0 0 = diagonal (K.rho A u) (K.P A u) 0 ∧
    0 < K.rho A u ∧ 2*|K.P A u| ≤ K.rho A u ∧
    A.normal u (K.band A h) (K.cell h) ∧ (K.cell h).reads F (K.value u)

include p q

theorem realized (K : Biaxial.Mix) : certified A K F := by
  intro u h
  exact ⟨by unfold Biaxial.clock; positivity,Biaxial.velocity h,K.longitudinal,
    shearing A K h,(K.dominant A h).1,(K.dominant A h).2,K.normal A h,
    (K.actual A h p q).mpr rfl⟩

theorem fails (f : Biaxial.Reading → ℝ) :
    ¬ ∀ K : Biaxial.Mix, certified A K F →
      f (K.snapshot A) = Biaxial.D K.value 1 :=
  fun h => Biaxial.no_formula A f (fun K => h K (realized A p q K))

theorem calibrated (K : Biaxial.Mix) {u : ℝ} (h : 0 < u)
    (s : ℝ) (B : Band) (i : Fin 2) (n j : ℕ) :
    let I := A.measure s B i n j
    let L := K.band A h
    let M := Network.estimate L.b L.g I
    let V := K.V u
    let W := K.value u
    0 < M ∧ M ≤ W ∧ W^2 = M^2+4/5*(K.excess u)^2 ∧
    field (Biaxial.H u) (K.speed u) 0 0 (Biaxial.D Biaxial.H u)
      (Biaxial.D K.speed u) 0 0 T T * V = M := by
  intro I L M V W
  obtain ⟨_,_,_,r,_,_,a,b⟩ := realized A p q K u h
  obtain ⟨z,l,e,_⟩ := A.recovered p q a s B i n j b
  refine ⟨z,l,?_,?_⟩
  · rw [K.deviation h] at e
    exact e
  · have m : M = K.mass u :=
      (A.transports s u B L i n j).symm.trans (K.loaded A h u)
    rw [r,m,Directional.Berger.diagonal,(K.measured A h).1]
    exact div_mul_cancel₀ _ (K.vol h).ne'

theorem fixed_radius {r : ℝ} (h : 0 < r) (s t : ℝ) {U W : ℝ}
    (a : ((Closed.sphere h).sector A s (mem_univ _)).reads F U)
    (b : ((Closed.sphere h).sector A t (mem_univ _)).reads F W) :
    field 0 0 (1/r) (2/r) 0 0 0 0 = diagonal ((Closed.sphere h).density A t)
      ((Closed.sphere h).stress A t) ((Closed.sphere h).stress A t) ∧
    0 < U ∧ U = W :=
  ⟨static A h t,Closed.conserved A h p q p q s t a b⟩

end Tensor

end Calibration
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Calibration.Tensor.realized
#print axioms SymmetryOrder.Controller.Calibration.Tensor.fails
#print axioms SymmetryOrder.Controller.Calibration.Tensor.calibrated
#print axioms SymmetryOrder.Controller.Calibration.Tensor.fixed_radius
