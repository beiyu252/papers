import SectionWork

/-!
# From an earlier spatial reading to later curvature work

The normal equation couples the spectral mark to gravity. It makes
no reference to work, force, the integrated energy, or a comparison
between different instants. The two clocks and three standards run
under their common, potentially time-dependent drive.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false

namespace Calibration
open Real Moving

open Force
structure Band where
  b : ℝ
  g : ℝ
  base : 0 ≤ b
  gap : 0 < g

open SpatialLimit.Shift
local instance (priority := high) : StarModule ℝ M := Shift.starScalar M
local instance (priority := high) : NormOneClass M := Shift.normUnit M
local instance (priority := high) : Module ℝ (selfAdjoint M) := Shift.realAction M

namespace Trial
variable {D : Drive} (A : Trial D)

/-- One experiment and two clock times. The later event need not have the same spectrum. -/
def measure (s : ℝ) (B : Band) (i : Fin 2) (n j : ℕ) :=
  (A.terminal i n j).total (A.sample s B.base B.gap)

def source (t : ℝ) (B : Band) := (A.sample t B.base B.gap).source

def normal (t : ℝ) (B : Band) (P : Patch) := P.load = A.source t B

theorem signal (s : ℝ) (B : Band) (i : Fin 2) (n j : ℕ) :
    A.measure s B i n j = response (A.r s) :=
  A.intact s B.base B.gap i n j

theorem spectroscopy (t : ℝ) (B : Band) :
    A.source t B = B.b + (29+12*A.r t)*B.g :=
  A.load t B.base B.gap

theorem strict (t : ℝ) (B : Band) :
    0 < A.source t B := by
  rw [A.spectroscopy]
  have a := B.base
  have b := B.gap
  have c := (A.range t).1
  positivity

theorem transports (s t : ℝ) (L B : Band) (i : Fin 2) (n j : ℕ) :
    A.source t B = Network.estimate B.b B.g (A.measure s L i n j) := by
  let C : Bench (Intrinsic.Exchange.Op Shift.H) := ⟨0,0,le_rfl⟩
  rw [source,A.transfer s t L.base L.gap B.base B.gap C 0 1,A.observed,A.signal]

theorem universal (s t : ℝ) (L B : Band) (i k : Fin 2) (n j u v : ℕ) :
    A.measure s L i n j = A.measure t B k u v := by
  let C : Bench (Intrinsic.Exchange.Op Shift.H) := ⟨0,0,le_rfl⟩
  rw [A.signal,A.signal,← A.observed s L.base L.gap C 0 1,
      ← A.observed t B.base B.gap C 0 1]
  exact A.conserved s t L.base L.gap B.base B.gap C C 0 1 0 1

variable {P : Patch} {F : Needle} (p : F.Test) (q : Scale.doubles F)
    {t W : ℝ} {B : Band}

include p q

theorem law (e : A.normal t B P) (s : ℝ) (L : Band) (i : Fin 2) (n j : ℕ) :
    P.reads F W ↔
      W = √((Network.estimate B.b B.g (A.measure s L i n j))^2 + P.shearTerm) := by
  rw [P.value p q,e,← A.transports s t L B i n j]

theorem recovered (e : A.normal t B P) (s : ℝ) (L : Band) (i : Fin 2) (n j : ℕ)
    (r : P.reads F W) :
    let I := A.measure s L i n j
    let M := Network.estimate B.b B.g I
    0 < M ∧ M ≤ W ∧ W^2 = M^2 + P.shearTerm ∧ W = √(M^2 + P.shearTerm) := by
  intro I M
  have a : P.load = M := e.trans (A.transports _ _ _ _ _ _ _)
  have h : 0 < M := (A.strict t B).trans_eq (A.transports s t L B i n j)
  have u := P.dominates p q r
  rw [a,abs_of_pos h] at u
  exact ⟨h,u,by rw [← a]; exact P.square p q r,(A.law p q e s L i n j).mp r⟩

theorem change_sq {R : Patch} {G : Needle} (p' : G.Test) (q' : Scale.doubles G)
    (e : A.normal t B P) {s U : ℝ} {L : Band} (f : A.normal s L R)
    (i : Fin 2) (n j : ℕ) (x : R.reads G U) (y : P.reads F W) :
    let I := A.measure s L i n j
    W^2-U^2 = (Network.estimate B.b B.g I)^2-(Network.estimate L.b L.g I)^2
      + (P.shearTerm-R.shearTerm) := by
  intro I
  have a := (A.recovered p q e s L i n j y).2.2.1
  have b := (A.recovered p' q' f s L i n j x).2.2.1
  dsimp only [I]
  rw [a,b]
  ring

end Trial

end Calibration
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Calibration.Trial.signal
#print axioms SymmetryOrder.Controller.Calibration.Trial.spectroscopy
#print axioms SymmetryOrder.Controller.Calibration.Trial.strict
#print axioms SymmetryOrder.Controller.Calibration.Trial.transports
#print axioms SymmetryOrder.Controller.Calibration.Trial.universal
#print axioms SymmetryOrder.Controller.Calibration.Trial.law
#print axioms SymmetryOrder.Controller.Calibration.Trial.recovered
#print axioms SymmetryOrder.Controller.Calibration.Trial.change_sq
