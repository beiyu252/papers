import RoundCell

/-!
# Two closed cases in the reduced model

The round three-sphere has reference volume 2π². The marker
gives the pressure at a static radius through a virtual derivative.
The flat vacuum three-torus uses the same geometric force standard
but has no positive source mark.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false

namespace Calibration
open Real Moving

open Force
namespace Closed

def size := 2*π^2

theorem volume_pos : 0 < size := by unfold size; positivity

variable {D : Drive} (A : Trial D) {r : ℝ} (h : 0 < r)

def sphere : Round univ where
  a _ := r
  H _ := 0
  V := size
  K := 1
  μ := 3*size
  k := 1
  size := volume_pos
  tuned := mul_pos (by norm_num) volume_pos
  positive _ _ := h
  proper t _ := by simpa using hasDerivAt_const t r

theorem field : (sphere h).Einstein A := by
  intro t _
  have p := volume_pos
  have d := hasDerivAt_const t (0:ℝ)
  refine ⟨d.differentiableAt,?_,?_⟩
  · simp only [Round.density,Round.sectional,sphere,A.calibrated,rpow_one]
    field_simp
    ring
  · simp only [Round.stress,sphere,A.pressure_value _ _ _ _ h,rpow_one,d.deriv]
    field_simp
    ring

theorem still : ((sphere h).rulers A).still := fun _ _ _ => rfl

variable {F G : Needle} (p : F.Test) (q : Scale.doubles F)

include p q in
theorem energy (t : ℝ) {W : ℝ} :
    ((sphere h).sector A t (mem_univ _)).reads F W ↔ W = 6*π^2*r := by
  rw [(sphere h).energy A p q (field A h) (mem_univ _)]
  simp only [sphere,size,rpow_one]
  ring_nf

include p q in
theorem conserved (d : G.Test) (f : Scale.doubles G) (s t : ℝ) {Y W : ℝ}
    (a : ((sphere h).sector A s (mem_univ _)).reads F Y)
    (b : ((sphere h).sector A t (mem_univ _)).reads G W) :
    0 < Y ∧ Y = W := by
  constructor
  · rw [(energy A h p q s).mp a]
    positivity
  exact ((sphere h).rulers A).static A d f ((sphere h).match_field A (field A h))
    convex_univ (still A h) (mem_univ _) (mem_univ _) p q a b

def torus : Patch := ⟨1,one_pos,iso 0,iso 0⟩

theorem flat : torus.J = 0 := by
  change Intrinsic.gauss (iso 0) (iso 0) = _
  rw [curvature]
  funext i
  fin_cases i <;> simp [iso,Intrinsic.diagonal]

include p q in
theorem vacuum {W : ℝ} : torus.reads F W ↔ W = 0 := by
  obtain ⟨w,a,l⟩ := torus.unique p q
  have b := (torus.silent p q a).mpr flat
  exact ⟨fun e => (l _ e).trans b,fun v => (b.trans v.symm) ▸ a⟩

theorem unmarked (t : ℝ) (B : Band) : ¬ A.normal t B torus := by
  intro e
  have a := A.strict t B
  rw [← show torus.load = _ from e,Patch.load,Patch.m,flat] at a
  simp [Intrinsic.trace3] at a

end Closed

end Calibration
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Calibration.Closed.volume_pos
#print axioms SymmetryOrder.Controller.Calibration.Closed.field
#print axioms SymmetryOrder.Controller.Calibration.Closed.still
#print axioms SymmetryOrder.Controller.Calibration.Closed.energy
#print axioms SymmetryOrder.Controller.Calibration.Closed.conserved
#print axioms SymmetryOrder.Controller.Calibration.Closed.flat
#print axioms SymmetryOrder.Controller.Calibration.Closed.vacuum
#print axioms SymmetryOrder.Controller.Calibration.Closed.unmarked
