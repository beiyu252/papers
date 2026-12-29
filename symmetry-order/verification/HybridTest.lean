import HybridEnergy

/-!
# Physical discrimination between the source trial and a geometry trial

The material is the same in the two cases. The joint score for
different geometries cannot be substituted in the source calibration
for two rays on the same geometry. The wrong answer is measured
exactly. The two spatial limits are also checked on the moving array.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false
variable {A : Type*} [CStarAlgebra A]

namespace Moving
open Real Intrinsic Intrinsic.Spherical
open Cylinder (N)


namespace Instrument
open SpatialLimit.Shift
open scoped InnerProductSpace ComplexConjugate
local instance (priority := high) : StarModule ℝ M := Shift.starScalar M
local instance (priority := high) : NormOneClass M := Shift.normUnit M
local instance (priority := high) : Module ℝ (selfAdjoint M) := Shift.realAction M

open Lattice
open Cylinder (T openAt)
open scoped Classical

open Hybrid
variable (i : Fin 2) {D : Drive} (R : Path) (h : D.operates R)

def contact (n j : ℕ) : Hybrid.Meter M H where
  u := 0
  a := le_rfl
  D := D
  Y := family i D
  r := ⟨R,h⟩
  j := interface
  B := ⟨0,0,le_rfl⟩
  n := n
  e := j
  x := -(4*π)
  l := 1

variable {b g : ℝ} (x : 0 ≤ b) (y : 0 < g)

theorem ready (n j : ℕ) : (contact i R h n j).total (standard x y) = 3/8 :=
  ((contact i R h n j).counts _).trans index

theorem setting (n j : ℕ) :
    let Q := contact i R h n j
    Q.Y.price Q.r Q.n Q.e Q.B Q.x Q.l = noise i n j := by
  change Joint.price (read (prep i)) (⟨0,((power n j).arms 0).all,0,le_rfl⟩ :
    Joint.Channel M) (-(4*π)) 1 = noise i n j
  rw [Joint.price]
  simp only [one_smul,zero_add,add_zero]
  rfl

theorem same_label (Q : Hybrid.Meter M H) (Z : Tag.Reading H) :
    Hybrid.S (Q.result Z.x) (Q.result Z.y) = Q.total Z := by
  rw [Hybrid.Meter.total,Hybrid.Meter.sym,Hybrid.Meter.ord]
  simp only [Hybrid.Meter.result, Hybrid.Meter.state, Q.Y.at_output]
  rw [Hybrid.fibre,linked _ _ _ _ rfl]
  rfl

theorem signal (n j : ℕ) :
    let Q := contact i R h n j
    Q.sym (standard x y) = (3/8)/(1+noise i n j) ∧
      Q.ord (standard x y) = noise i n j*(3/8)/(1+noise i n j) := by
  let Q := contact i R h n j
  let Z := standard x y
  have s : Q.total Z = 3/8 := ready i R h x y _ _
  have j1 := (same_label Q Z).trans s
  have j2 : Q.sym Z = (3/8)/(1+noise i n j) :=
    (contraction _ _ Q.charge).trans (by
      rw [j1]
      exact congrArg (fun k => (3/8:ℝ)/(1+k)) (setting i R h n j))
  rw [Hybrid.Meter.total,j2] at s
  refine ⟨j2,?_⟩
  have e := Q.charge
  change 0 ≤ Q.Y.price Q.r Q.n Q.e Q.B Q.x Q.l at e
  have d : 0 ≤ noise i n j := e.trans_eq (setting i R h n j)
  have f : (3/8:ℝ)/(1+noise i n j)+noise i n j*(3/8)/(1+noise i n j) = 3/8 := by
    have : 0 < 1+noise i n j := by positivity
    field_simp
  exact add_left_cancel (s.trans f.symm)

theorem compare (n j : ℕ) :
    (contact i R h n j).sym (standard x y) = Lattice.sym i n j ∧
    (contact i R h n j).ord (standard x y) = Lattice.ord i n j := by
  have a := (signal i R h x y n j).1.trans (readout i n j).symm
  have b := ready i R h x y n j
  rw [Hybrid.Meter.total,a] at b
  exact ⟨a,add_left_cancel (b.trans (Lattice.split i n j).symm)⟩

theorem limits :
    let S := fun n j => (contact i R h n j).sym (standard x y)
    let O := fun n j => (contact i R h n j).ord (standard x y)
    (∀ j, ∀ᶠ n in atTop, S n j = 3/8 ∧ O n j = 0) ∧
      Tendsto (fun m => S (stage m) (site m)) atTop (𝓝 0) ∧
      Tendsto (fun m => O (stage m) (site m)) atTop (𝓝 (3/8)) := by
  intro S O
  have e : S = Lattice.sym i := funext fun n => funext fun j => (compare i R h x y n j).1
  have d : O = Lattice.ord i := funext fun n => funext fun j => (compare i R h x y n j).2
  rw [e,d]
  exact ⟨each_cell i,flash_limit i⟩

theorem response (n j : ℕ) :
    Network.estimate b g ((contact i R h n j).total (standard x y)) =
      (power n j).actual (read (prep i)) 0 ↔ b+41*g = 4*π := by
  rw [← Lattice.agreement x y i i n j 0 0,ready,(resolved x y i n j 0 0).1]

include y in
theorem excess (n j : ℕ) (m : b+41*g = 4*π) {X : Set ℝ} {a d : X}
    (e : a ≠ d) (p q : State M) {z : ℝ} (hz : 0 ≤ z) :
    let k := symmetry (atPhase a p) (atPhase d q) hz + order (atPhase a p) (atPhase d q) hz
    Network.estimate b g k = (power n j).actual (read (prep i)) 0 + 12*g ∧
      (power n j).actual (read (prep i)) 0 < Network.estimate b g k := by
  intro k
  have u : k = 1/2 := Hybrid.distinct hz e _ _
  rw [u,Network.estimate,(normal i _ _).1]
  norm_num
  constructor <;> linarith

end Instrument

end Moving
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Moving.Instrument.ready
#print axioms SymmetryOrder.Controller.Moving.Instrument.setting
#print axioms SymmetryOrder.Controller.Moving.Instrument.same_label
#print axioms SymmetryOrder.Controller.Moving.Instrument.signal
#print axioms SymmetryOrder.Controller.Moving.Instrument.compare
#print axioms SymmetryOrder.Controller.Moving.Instrument.limits
#print axioms SymmetryOrder.Controller.Moving.Instrument.response
#print axioms SymmetryOrder.Controller.Moving.Instrument.excess
