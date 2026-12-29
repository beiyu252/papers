import DoublingTest

/-!
# Four physical arms at the clock comparator

The driven link supplying the price has its own preparation. The
receiver evaluates a new pair of test rays at the same output label.
This distinction keeps the active history and the terminal test apart.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false

namespace Calibration
open Real Moving

open SpatialLimit.Shift
local instance (priority := high) : StarModule ℝ M := Shift.starScalar M
local instance (priority := high) : NormOneClass M := Shift.normUnit M
local instance (priority := high) : Module ℝ (selfAdjoint M) := Shift.realAction M

namespace Trial
variable {D : Drive} (A : Trial D)

def terminal (i : Fin 2) (n j : ℕ) := Instrument.contact i A.R A.left n j

variable (t : ℝ) {b g : ℝ} (h : 0 ≤ b) (p : 0 < g)

theorem receives (Q : Hybrid.Meter M Shift.H) (e : Q.j = Lattice.interface) :
    Q.total (A.sample t h p) = response (A.r t) := by
  have a : Network.Port.sufficient Q.j (A.sample t h p).x (A.sample t h p).y := by
    rw [e]
    exact (A.preparation t).accessible
  refine (Q.counts _).trans (((Network.Port.iff_value _ _ _).mp a).trans ?_)
  change (A.sample t h p).lab.I = _
  rw [sample,PairSource.information,preparation,fraction,response]
  ring

theorem intact (i : Fin 2) (n j : ℕ) :
    (A.terminal i n j).total (A.sample t h p) = response (A.r t) :=
  A.receives t h p _ rfl

theorem factors (i : Fin 2) (n j : ℕ) :
    let Q := A.terminal i n j
    let Z := A.sample t h p
    let k := response (A.r t)/(3/8)
    Q.sym Z = k * Lattice.sym i n j ∧ Q.ord Z = k * Lattice.ord i n j := by
  intro Q Z k
  have a : Q.total Z = response (A.r t) := A.intact t h p i n j
  have c : Q.sym Z = response (A.r t)/(1+Lattice.noise i n j) :=
    (Hybrid.contraction _ _ Q.charge).trans (by
      rw [(Instrument.same_label Q Z).trans a]
      exact congrArg (fun u => response (A.r t)/(1+u))
        (Instrument.setting i A.R A.left n j))
  have f : Q.sym Z = k * Lattice.sym i n j := by
    rw [c,Lattice.readout]
    dsimp only [k]
    ring
  rw [Hybrid.Meter.total,f] at a
  refine ⟨f,add_left_cancel (a.trans ?_)⟩
  rw [← mul_add,Lattice.split]
  dsimp only [k]
  ring

theorem spatial (i : Fin 2) :
    let S := fun n j => (A.terminal i n j).sym (A.sample t h p)
    let O := fun n j => (A.terminal i n j).ord (A.sample t h p)
    let I := response (A.r t)
    (∀ j, ∀ᶠ n in atTop, S n j = I ∧ O n j = 0) ∧
      Tendsto (fun m => S (Lattice.stage m) (Lattice.site m)) atTop (𝓝 0) ∧
      Tendsto (fun m => O (Lattice.stage m) (Lattice.site m)) atTop (𝓝 I) := by
  intro S O I
  let k := I/(3/8)
  have u (n j : ℕ) : S n j = k * Lattice.sym i n j := (A.factors t h p i n j).1
  have v (n j : ℕ) : O n j = k * Lattice.ord i n j := (A.factors t h p i n j).2
  have e : k * (3/8) = I := by dsimp only [k]; ring
  refine ⟨fun j => ?_,?_,?_⟩
  · filter_upwards [Lattice.each_cell i j] with n m
    rw [u,v,m.1,m.2,e,mul_zero]
    exact ⟨rfl,rfl⟩
  · simpa only [u,mul_zero] using ((Lattice.flash_limit i).1.const_mul k)
  · simpa only [v,e] using ((Lattice.flash_limit i).2.const_mul k)

end Trial

end Calibration
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Calibration.Trial.receives
#print axioms SymmetryOrder.Controller.Calibration.Trial.intact
#print axioms SymmetryOrder.Controller.Calibration.Trial.factors
#print axioms SymmetryOrder.Controller.Calibration.Trial.spatial
