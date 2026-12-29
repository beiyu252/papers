import BiaxialSigns

/-!
# Two quantum pointer trials using the transmitted sum

The normalizers are the actual positive totals of a marker
experiment. The two measurements are independent of the later
work stroke. Signal zero is handled by a separate pilot experiment.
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

open Force
open scoped Matrix.Norms.L2Operator MatrixOrder Circuit

structure Pilot where
  drive : Drive
  A : Calibration.Trial drive
  s : ℝ
  line : Band
  i : Fin 2
  n : ℕ
  j : ℕ
  differs : A.R ≠ A.S

namespace Pilot
variable (U : Pilot)

def amount := U.A.measure U.s U.line U.i U.n U.j
def problem :=
  let Z := U.A.sample U.s U.line.base U.line.gap
  Network.Port.problem (U.A.terminal U.i U.n U.j).j Z.x Z.y

theorem actual : U.amount = U.problem.I :=
  (U.A.terminal U.i U.n U.j).counts (U.A.sample U.s U.line.base U.line.gap)

theorem live : 0 < U.amount := by
  have r : 0 < U.A.r U.s := (U.A.H.detectable U.A.left U.A.right U.s).mpr U.differs
  rw [amount,Trial.signal]
  exact lt_of_lt_of_le (div_pos r (by norm_num)) (nonnegative (U.A.range _)).1

def standard : Pilot where
  drive := Closing.drive
  A := Expansion.counter
  s := 0
  line := Expansion.unit
  i := 0
  n := 0
  j := 0
  differs := Closing.separate (by norm_num : (1:ℝ) ≠ 2)

variable {F : Needle} (p : F.Test) (B : Bench Pauli.Q)

def ratio {r : ℝ} (h : 0 < r) :=
  let state := Qubit.probe p h.le h.le
  B.mean state U.problem U.amount Qubit.z / B.mean state U.problem U.amount Qubit.x

theorem read {r : ℝ} (h : 0 < r) :
    U.ratio p B h = Scale.ratio F r := by
  have a := Qubit.observed p h.le h.le B U.problem U.live U.actual
  simp only [ratio,a.1,a.2,Scale.ratio]

def passes (C : Bench Pauli.Q) :=
  U.ratio p B one_pos = U.ratio p C (by norm_num : (0:ℝ) < 2)

theorem test (C : Bench Pauli.Q) : U.passes p B C ↔ Scale.doubles F := by
  rw [passes,U.read,U.read,Scale.doubles]

theorem bias (C : Bench Pauli.Q) :
    F.bias = 2*(U.ratio p B one_pos-U.ratio p C (by norm_num : (0:ℝ)<2)) := by
  rw [U.read,U.read]
  exact (Scale.offset p).symm

theorem possible (C : Bench Pauli.Q) : U.passes Scale.possible.1 B C :=
  (U.test _ _ _).mpr Scale.possible.2

theorem rejects (C : Bench Pauli.Q) : ¬U.passes Scale.independent.1 B C :=
  fun a => Scale.independent.2 ((U.test _ _ _).mp a)

end Pilot

end Calibration
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Calibration.Pilot.actual
#print axioms SymmetryOrder.Controller.Calibration.Pilot.live
#print axioms SymmetryOrder.Controller.Calibration.Pilot.read
#print axioms SymmetryOrder.Controller.Calibration.Pilot.test
#print axioms SymmetryOrder.Controller.Calibration.Pilot.bias
#print axioms SymmetryOrder.Controller.Calibration.Pilot.possible
#print axioms SymmetryOrder.Controller.Calibration.Pilot.rejects
