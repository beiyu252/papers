import SymmetryOrder.Intrinsic.Instant
import SymmetryOrder.Intrinsic.Rulers
import SymmetryOrder.Intrinsic.Cells

noncomputable section

open Set Real MeasureTheory
open scoped ENNReal

namespace SymmetryOrder.Intrinsic

open Prediction Directional Rate Rate.Tomography
open Directional.Axes (Six)

/-!
# A positive reference, two raw gains, and volume integration

The physical comparator and the gain receiver have different inputs.
Only the latter uses the reference transported from an earlier pair.
-/

section

variable {A B : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
    [Ring B] [StarRing B] [Algebra ℝ B] [StarModule ℝ B]

def universal (j : B →⋆ₐ[ℝ] A) :=
  ∀ p q : State A, ∀ H K c d, gain (observe p q) H c =
    gain (observe (restrictState p j) (restrictState q j)) K d

theorem criterion (j : B →⋆ₐ[ℝ] A) (h : bounded A) :
    universal j ↔ determines j := by
  rw [← Survey.criterion j h]
  constructor
  · intro e p q H K c d
    rw [Survey.value,Survey.value]
    simpa only [sum] using e p q 0 0 0 0
  · intro e p q H K c d
    rw [sum,sum]
    simpa only [Survey.value] using e p q 0 0 0 0

end

namespace Rulers

variable {X V W : Type*} [MeasurableSpace X] [AddCommGroup W] [Module ℝ W]
    (R : Rulers X V) (G k : ℝ)

def localValue (t : ℝ) (x : X) := ENNReal.ofReal (density G k (R.measured t x))

def total (t : ℝ) := bulk (R.measure t) (R.localValue G k t)

def received (P : Experiment W) (i t : ℝ) (x : X) :=
  ENNReal.ofReal (screen P G k i (R.spatial t x) (R.tensor t x))

def output (P : Experiment W) (i t : ℝ) := bulk (R.measure t) (R.received G k P i t)

theorem read {P : Experiment W} {i : ℝ} (hi : 0 < i)
    (law : ∀ H c, gain P H c = i) (hk : 0 ≤ k) (t : ℝ) :
    R.received G k P i t = R.localValue G k t ∧ R.output G k P i t = R.total G k t := by
  have e : R.received G k P i t = R.localValue G k t :=
    funext fun _ => congrArg ENNReal.ofReal (decode P hi law G hk _ _)
  exact ⟨e,by rw [output,e,total]⟩

theorem unchanged {J : Set ℝ} (o : IsOpen J) (f : R.fixed J)
    {s t : ℝ} (hs : s ∈ J) (ht : t ∈ J) : R.total G k s = R.total G k t := by
  obtain ⟨a,b⟩ := R.rigid o f hs ht
  have h : R.localValue G k s = R.localValue G k t := by unfold localValue; rw [b]
  rw [total,total,h,a]

def assigned (L : X → Bank) (z : X → ℝ) (t : ℝ) :=
  ∀ x, Tests (L x) ∧ pass (L x) G k (R.measured t x) (z x)

theorem independent {Y : Type*} [MeasurableSpace Y] {ν : Measure Y}
    {u : Y → X} {d : Register Y} {L : X → Bank} {z : X → ℝ} {t : ℝ}
    (hg : 0 < G) (hk : 0 ≤ k) (m : Measurable (R.localValue G k t))
    (test : R.assigned G k L z t) (hu : Measurable u) (cov : covers ν u (R.measure t))
    (hd : Cells ν d) :
    d (fun y => ENNReal.ofReal (z (u y))) = R.total G k t := by
  have e : (fun y => ENNReal.ofReal (z (u y))) = R.localValue G k t ∘ u := by
    funext y
    obtain ⟨b,c⟩ := test (u y)
    exact congrArg ENNReal.ofReal ((physical hg hk b _ _).mp c)
  rw [e]
  exact scan hu cov hd m

end Rulers

end SymmetryOrder.Intrinsic
