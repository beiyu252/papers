import SymmetryOrder.Intrinsic.QuantumBank
import SymmetryOrder.Intrinsic.Jordan

noncomputable section

namespace SymmetryOrder.Intrinsic.Operator

open Directional Prediction Rate
open Directional.Axes (Six)
open Directional.Filtered (second)

/-!
# Decoding a quantum instrument

Every experiment below uses one state and a single chosen
self-adjoint channel per run. A positive reference is reused.
No joint distribution of the six channels is required.
-/

variable {A E : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
    [AddCommGroup E] [Module ℝ E] (ω : State A) (P : Experiment E)

def sym (C H : Six (selfAdjoint A)) (a : ℝ) :=
  Filtered.S ω 1 P (wires (curvature C H) a)
def ord (C H : Six (selfAdjoint A)) (a : ℝ) :=
  Filtered.O ω 1 P (wires (curvature C H) a)

theorem sum (C H : Six (selfAdjoint A)) (a : ℝ) :
    sym ω P C H a + ord ω P C H a = P.I :=
  (Filtered.settings ω 1 P _).2.2

def report (G k i : ℝ) (C H : Six (selfAdjoint A)) :=
  infer G k i (sym ω P C H k) (sym ω P C H (-k))

variable {i : ℝ} (hi : 0 < i) (law : ∀ H c, gain P H c = i)
include hi law

theorem recover (C H : Six (selfAdjoint A)) (a : ℝ) :
    squared i (sym ω P C H a) =
      (center ω (curvature C H)+a)^2 + scatter ω (curvature C H) := by
  have h : P.I = i := (Intrinsic.sum P 0 0).symm.trans (law 0 0)
  rw [sym,(Filtered.settings ω 1 P _).1,h]
  have p := Filtered.nonneg ω 1 (wires (curvature C H) a)
  have hp := add_pos_of_pos_of_nonneg one_pos p
  rw [← signal ω (curvature C H) a,squared]
  field_simp
  ring

theorem decode (G : ℝ) {k : ℝ} (hk : 0 ≤ k) (C H : Six (selfAdjoint A)) :
    report ω P G k i C H = charge G k (center ω (curvature C H)) (scatter ω (curvature C H)) := by
  rw [report,infer,recover ω P hi law,recover ω P hi law,max_pair hk]
  rfl

end SymmetryOrder.Intrinsic.Operator
