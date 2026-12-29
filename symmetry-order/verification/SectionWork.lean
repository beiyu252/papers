import ClockTerminal

/-!
# Operational work for one curved cell

C and H may have off-diagonal entries. V is measured independently.
The work meter receives only curvature and normal strain. No source,
spectral or clock data enter its definition. Units are 8πG = 1.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false

namespace Calibration
open Real Moving

open Force Directional.Axes
open Intrinsic (gauss trace3 spread spread_nn)

structure Patch where
  V : ℝ
  valid : 0 < V
  C : Six ℝ
  H : Six ℝ

namespace Patch
variable (P : Patch)

def J := gauss P.C P.H
def m := trace3 P.J
def v := spread P.J
def load := P.V*P.m
def shearTerm := P.V^2*P.v

theorem positive : 0 ≤ P.shearTerm :=
  mul_nonneg (sq_nonneg _) (spread_nn _)

def reads (D : Needle) (W : ℝ) :=
  ∃ w, D.identifiesWork P.m P.v w ∧ W = P.V*w

variable {D : Needle} (p : D.Test) (q : Scale.doubles D) {W : ℝ}

theorem scaling :
    P.V*√(P.m^2+P.v) = √(P.load^2+P.shearTerm) := by
  have a : P.load^2+P.shearTerm = P.V^2*(P.m^2+P.v) := by
    rw [load,shearTerm]
    ring
  rw [a,sqrt_mul (sq_nonneg _),sqrt_sq P.valid.le]

include p q

theorem value : P.reads D W ↔ W = √(P.load^2+P.shearTerm) := by
  rw [← P.scaling]
  constructor
  · rintro ⟨w,e,rfl⟩
    exact congrArg (P.V * ·) ((Scale.absolute p q _ (spread_nn _)).mp e)
  · rintro rfl
    exact ⟨_,(Scale.absolute p q _ (spread_nn _)).mpr rfl,rfl⟩

theorem unique : ∃! W, P.reads D W :=
  ⟨_,(P.value p q).mpr rfl,fun _ h => (P.value p q).mp h⟩

theorem dominates (r : P.reads D W) : |P.load| ≤ W := by
  rw [(P.value p q).mp r,← sqrt_sq_eq_abs]
  exact sqrt_le_sqrt (le_add_of_nonneg_right P.positive)

theorem square (r : P.reads D W) : W^2 = P.load^2+P.shearTerm := by
  rw [(P.value p q).mp r,sq_sqrt (add_nonneg (sq_nonneg _) P.positive)]

theorem silent (r : P.reads D W) : W = 0 ↔ P.J = 0 := by
  have a := P.square p q r
  have z := P.valid.ne'
  rw [← Intrinsic.zero_test]
  change W = 0 ↔ P.m = 0 ∧ P.v = 0
  constructor
  · intro e
    have b : P.load = 0 := abs_nonpos_iff.mp ((P.dominates p q r).trans_eq e)
    have c : P.shearTerm = 0 := by rw [e,b] at a; linarith
    exact ⟨(mul_eq_zero.mp b).resolve_left z,(mul_eq_zero.mp c).resolve_left (pow_ne_zero 2 z)⟩
  · rintro ⟨f,g⟩
    simp only [load,shearTerm,f,g,mul_zero,ne_eq,OfNat.ofNat_ne_zero,not_false_eq_true,
      zero_pow,zero_add] at a
    exact sq_eq_zero_iff.mp a

omit q in
theorem drift (r : P.reads D W) :
    0 ≤ √(P.load^2+P.shearTerm)-W ∧
    √(P.load^2+P.shearTerm)-W ≤ P.V*Scale.difference D := by
  obtain ⟨w,b,rfl⟩ := r
  rw [← P.scaling,← mul_sub]
  have e := Scale.uniform p (spread_nn _) b
  exact ⟨mul_nonneg P.valid.le e.1,mul_le_mul_of_nonneg_left e.2 P.valid.le⟩

end Patch

end Calibration
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Calibration.Patch.positive
#print axioms SymmetryOrder.Controller.Calibration.Patch.scaling
#print axioms SymmetryOrder.Controller.Calibration.Patch.value
#print axioms SymmetryOrder.Controller.Calibration.Patch.unique
#print axioms SymmetryOrder.Controller.Calibration.Patch.dominates
#print axioms SymmetryOrder.Controller.Calibration.Patch.square
#print axioms SymmetryOrder.Controller.Calibration.Patch.silent
#print axioms SymmetryOrder.Controller.Calibration.Patch.drift
