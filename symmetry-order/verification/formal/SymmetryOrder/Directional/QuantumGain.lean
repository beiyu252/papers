import SymmetryOrder.Directional.QuantumFrame
import SymmetryOrder.Directional.Conservation

noncomputable section

namespace SymmetryOrder.Directional.Filtered

open Prediction Rate
open Axes (Six)

/-!
# One instrument, two settings

The input Y is a six-channel self-adjoint setting. Its entries can
be raw directional observables or prescribed real linear combinations.
Only one entry is measured on a given independent preparation.
-/

variable {A E : Type*} [Ring A] [StarRing A] [AddCommGroup E] [Module ℝ E]
    (ω : State A) (B : A) (P : Experiment E)

def S (Y : Six (selfAdjoint A)) := evenMean P (nonneg ω B Y) 1
def O (Y : Six (selfAdjoint A)) := oddMean P (nonneg ω B Y) 1

theorem settings (Y : Six (selfAdjoint A)) :
    S ω B P Y = P.I/(1+second ω B Y) ∧
    O ω B P Y = second ω B Y*P.I/(1+second ω B Y) ∧
    S ω B P Y + O ω B P Y = P.I := by
  simpa only [one_pow,one_mul,S,O] using pair_mean P (nonneg ω B Y) 1

theorem single (y : selfAdjoint A) : second ω B (fun _ => y) = moment ω B y := by
  rw [second,Axes.six]
  ring

theorem measure {i : ℝ} (hi : 0 < i) (h : P.I = i) (y : selfAdjoint A) :
    squared i (S ω B P (fun _ => y)) = moment ω B y := by
  rw [(settings _ _ _ _).1,h,single,squared]
  have hp : 0 < 1+moment ω B y := add_pos_of_pos_of_nonneg one_pos (second_positive _ _ _)
  field_simp
  ring

theorem right (y : selfAdjoint A) :
    (S ω B P (fun _ => y)) = reading ω B P y 1 := by
  rw [(settings _ _ _ _).1,reading,(pair_mean _ _ _).1,single,one_pow,one_mul]

variable [Algebra ℝ A] [StarModule ℝ A]

theorem shear_gain (K : Six (selfAdjoint A)) :
    let d := moment ω B (theta K) + (2/15)*size ω B (shear K)
    S ω B P (Axes.read K) = P.I/(1+d) ∧ O ω B P (Axes.read K) = d*P.I/(1+d) := by
  dsimp only
  rw [← isotropic]
  exact ⟨(settings _ _ _ _).1,(settings _ _ _ _).2.1⟩

def plane (K : Six (selfAdjoint A)) : QShape.Tensor A :=
  ((1/2:ℝ) • (K 0 + K 1),(1/2:ℝ) • (K 0 - K 1),K 3)

def mix (Y : Six (selfAdjoint A)) := plane (Axes.decode Y)

def taps (Y : Six (selfAdjoint A)) : Directions.Form :=
  (S ω B P (fun _ => (mix Y).1),
   S ω B P (fun _ => (mix Y).2.1),
   S ω B P (fun _ => (mix Y).2.2))

theorem selected (K : Six (selfAdjoint A)) :
    taps ω B P (Axes.read K) = QShape.triple ω B P 1 (plane K) := by
  simp only [taps,mix,Axes.inverse,QShape.triple,right]

theorem decode {i : ℝ} (hi : 0 < i) (h : P.I = i) (K : Six (selfAdjoint A)) :
    Directions.reduce i (taps ω B P (Axes.read K)) = QShape.diagonal ω B (plane K) := by
  simp only [taps,mix,Axes.inverse,Directions.reduce,measure ω B P hi h,QShape.diagonal]

end SymmetryOrder.Directional.Filtered
