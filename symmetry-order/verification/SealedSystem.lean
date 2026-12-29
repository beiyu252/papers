import Unmarked

/-!
# A noncompact installation with a luminal test but no required log

At the same material samples the shear experiment substitutes for
the pointer experiment. The limiting prediction sum, divergent
fluctuations and infinite integrated response survive the change.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false
variable {A : Type*} [CStarAlgebra A]

namespace Lattice
open SpatialLimit.Shift
open scoped InnerProductSpace ComplexConjugate
local instance (priority := high) : StarModule ℝ M := Shift.starScalar M
local instance (priority := high) : NormOneClass M := Shift.normUnit M
local instance (priority := high) : Module ℝ (selfAdjoint M) := Shift.realAction M


open Real Pointer
open Cylinder (T rate openAt)
open scoped Classical

open Material
namespace Tube

open Elastic

def cloth (i : Fin 2) (c : ℝ → ℝ → ℝ) : Medium M 4 where
  R := metric
  S := piece i
  g _ _ := 0
  c := c
  tensor t x hx := (Response.equivalence _ _ _ _ _ _ _).mpr
    ⟨coupled i c t x hx,(Lattice.full i t x).1⟩
  cone t x _ := by
    have d := Lattice.full i t x
    simpa only [Response.physical,Response.general,d.1,zero_div,mul_zero,sub_zero,
      Elastic.transverse] using d.2.2.2

def machine (i : Fin 2) (c : ℝ → ℝ → ℝ) : Machine M 0 4 where
  B := cloth i c
  W := cables
  T := T
  D := net
  port := pulse i
  material n e := by
    change piece i (T.stamp n) (e:ℝ) = _
    rw [piece,Nat.floor_natCast,epoch]
  rods _ _ := rfl
  rate _ j := rate j
  clock n j := by
    obtain ⟨x,h,a⟩ := mean_lapse j
    exact ⟨_,left_mem_Icc.mpr (T.mono (Nat.le_succ n)),x,h,a⟩
  tick _ _ := rfl
  area := Lattice.area
  sits := (system i).sits
  matching := (system i).matching
  support := (system i).support
  crosses n j U x hx ha := by
    by_cases h : openAt n j
    · exact Or.inl (passage h)
    · rw [idle i h] at ha
      exact (ha hx).elim

theorem secure (i : Fin 2) (c : ℝ → ℝ → ℝ) : (machine i c).sealed :=
  ⟨(cloth i c).threshold.mpr (by norm_num),fun _ _ => rfl⟩

theorem agreement (i : Fin 2) (c : ℝ → ℝ → ℝ) (a : ℕ → List ℕ) (n : ℕ) :
    ((machine i c).net (secure i c)).trace a n = (system i).trace a n := rfl

theorem restoration (i : Fin 2) (c : ℝ → ℝ → ℝ)
    {a : ℕ → ℕ → List ℕ} (ha : Network.exhaustive a)
    {b : ℕ → ℕ} (hb : Tendsto b atTop atTop) :
    ∃ F : Approx M, (∀ n, F.model n = (system i).trace (a n) (b n)) ∧
      F.pull = (limit i).pull ∧ Function.Bijective F.pull ∧ determines F.pull ∧ F.preserved := by
  obtain ⟨F,j,_,u,v,w⟩ :=
    (machine i c).history le_rfl (secure i c) ha hb
  have m (n : ℕ) : F.model n = (system i).trace (a n) (b n) :=
    (j n).trans (agreement _ _ _ _)
  refine ⟨F,m,?_,u,v,w⟩
  apply DFunLike.ext
  intro x
  have y := F.point x
  simp_rw [m] at y
  exact tendsto_nhds_unique y ((system i).together le_rfl (isolated i) ha hb x)

def detectorAt (i : Fin 2) (c : ℝ → ℝ → ℝ) (n j : ℕ) :=
  (machine i c).reader le_rfl (secure i c) interface ⟨0,0,le_rfl⟩ n j (-(4*π)) 1

open Intrinsic
open scoped ENNReal

variable {b g : ℝ} (x : 0 ≤ b) (y : 0 < g)

theorem signal (i : Fin 2) (c : ℝ → ℝ → ℝ) (n j : ℕ) :
    (detectorAt i c n j).signal (standard x y) = 3/8 :=
  ((machine i c).read le_rfl (secure i c) interface ⟨0,0,le_rfl⟩ n j
    (-(4*π)) 1 (standard x y)).trans index

theorem calibration (i : Fin 2) (c : ℝ → ℝ → ℝ) (n j : ℕ) :
    Network.estimate b g ((detectorAt i c n j).signal (standard x y)) =
      (power n j).actual (read (prep i)) 0 ↔ b+41*g = 4*π := by
  rw [← Lattice.agreement x y i i n j 0 0,signal,(resolved x y i n j 0 0).1]

/-- The mass, both force trials, the radial integration and the
history all refer to this installation. The `b,g` calibration is
independent of which link or epoch is read out. -/
theorem instrument {F : Force.Needle} (p : F.Test)
    (h : b+41*g = 4*π) (i : Fin 2) (c : ℝ → ℝ → ℝ) (n j : ℕ)
    {G : ℝ} (z : 0 < G) (t : ℝ) :
    let I := (detectorAt i c n j).signal (standard x y)
    let m := Network.estimate b g I / (4*π)
    let v := spread (Intrinsic.diagonal 1 0 0)
    let R := (machine i c).B.R
    I = 3/8 ∧ m = 1 ∧
      (∃! w, F.identifiesWork m v w ∧
        ∀ a, R.amount G F.bias t (fun _ => 0) (c t) a = 4*π*(w/(8*π*G))) ∧
      R.integral G F.bias t (fun _ => 0) (c t) (Ici 0) = ⊤ := by
  intro I m v R
  have a : m = 1 := by
    unfold m I
    rw [(calibration x y i c n j).mpr h,(normal i n j).1,div_self (by positivity)]
  refine ⟨signal x y i c n j,a,?_,R.distant z _ _ _ _⟩
  have d : 0 ≤ v := spread_nn _
  rw [a]
  refine ⟨_,⟨(Force.Needle.absolute p 1 d).mpr rfl,?_⟩,
    fun _ w => (Force.Needle.absolute p 1 d).mp w.1⟩
  intro r
  exact R.constant _ _ _ _ _ _

end Tube
end Lattice
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Lattice.Tube.secure
#print axioms SymmetryOrder.Controller.Lattice.Tube.agreement
#print axioms SymmetryOrder.Controller.Lattice.Tube.restoration
#print axioms SymmetryOrder.Controller.Lattice.Tube.signal
#print axioms SymmetryOrder.Controller.Lattice.Tube.calibration
#print axioms SymmetryOrder.Controller.Lattice.Tube.instrument
