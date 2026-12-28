import SymmetryOrder.Intrinsic.BallWork
import SymmetryOrder.Intrinsic.BallScale
import SymmetryOrder.Intrinsic.Complete

noncomputable section

open Real Set
namespace SymmetryOrder.Intrinsic.Spherical

open Prediction Rate Rate.Tomography Directional
open Directional.Axes (Six)
open Directional.Berger.Index

/-!
# What a marked spherical receiver reads

The seven-offset reconstruction supplies the angular minor, using
the trace-free channel as well as the trace. An independent pair
of opposite biases gives the signed volume source.
-/

variable {V : Type*} [AddCommGroup V] [Module ℝ V] (P : Experiment V)

def message (i : ℝ) (p : Jet) :=
  p.spatial 0 + Shift.unpack i (sym P p.speeds) 0

def signed (i : ℝ) (p : Jet) :=
  (squared i (sym P p.speeds (counter p.spatial 1)) -
    squared i (sym P p.speeds (counter p.spatial (-1))))/4

variable {G R i : ℝ} (hi : 0 < i) (law : ∀ H c, gain P H c = i)
include hi law

theorem angular (p : Jet) : message P i p = p.round := by
  rw [message,Shift.get P hi law]
  have e := congrFun p.gauss_eq 0
  exact e

theorem volume (p : Jet) : signed P i p = p.einstein T T := by
  rw [signed,Intrinsic.recover P hi law,Intrinsic.recover P hi law,p.signals.1]
  ring

theorem sphere {f : ℝ → ℝ} (hg : 0 < G) (hr : 0 < R) (p : Jet)
    (l : p.l = 1/R^2) (test : Tests G R f) :
    f (message P i p) = Jet.mass G R (R*p.u) (R*p.b) := by
  rw [(standard_rule hg f).mp test,angular P hi law,p.form hr l]
  rfl

theorem shell_signal (p : Jet) (z : p.momentum = 0) :
    3*p.b*p.round+p.dX = p.b*signed P i p := by
  rw [p.radial_eq,volume P hi law,p.tensor]
  simp [Jet.block,z]

omit hi law
section

variable {A B I W : Type*} [CStarAlgebra A] [po : PartialOrder A] [so : StarOrderedRing A]
    [Ring B] [StarRing B] [Algebra ℝ B] [StarModule ℝ B]
    [NormedAddCommGroup W] [NormedSpace ℝ W] {j : ℝ → B →⋆ₐ[ℝ] A}

include po so in
theorem measured (M : Precision.Device j W I) (noport : ∀ t, M.port t = 0)
    (p q : State A) (sep : distinguish p q) (r : ℝ) (H c : Six ℝ)
    (hg : 0 < G) :
    let i := Intrinsic.reference p q j r H c
    (∀ t, determines (j t)) ∧ 0 < i ∧ (∀ t K d, gain (detector p q j t) K d = i) ∧
    ∀ t, ∀ U : Jet, ∀ R > 0, U.l = 1/R^2 →
      ∀ f, Tests G R f →
        f (message (detector p q j t) i U) = Jet.mass G R (R*U.u) (R*U.b) ∧
        signed (detector p q j t) i U = U.einstein T T := by
  obtain ⟨a,b⟩ := kept p q M noport sep r H c
  exact ⟨fun t => M.identifies noport t,a,b,fun t U _ hr l f test =>
    ⟨sphere _ a (b t) hg hr U l test,volume _ a (b t) U⟩⟩

end
end SymmetryOrder.Intrinsic.Spherical
