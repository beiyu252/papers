import SymmetryOrder.Directional.QuantumGain

noncomputable section

open Real

namespace SymmetryOrder.Directional.Filtered

open Prediction Rate
open Axes (Six)

/-!
# An interval for the marked contribution using one aggregate

The six entries may fail to commute. All squares are measured
after filtering, with the same normalization in every term.
-/

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
    (ω : State A) (B : A)

def residue (K : Six (selfAdjoint A)) :=
  (1/3:ℝ) • (K 0 + K 1) + (1:ℝ) • K 2

theorem boxes (K : Six (selfAdjoint A)) :
    15*second ω B (Axes.read K) =
      5/3*moment ω B (K 0+K 1) + 3*moment ω B (residue K) +
      moment ω B (K 0-K 1) +
      4*(moment ω B (K 3)+moment ω B (K 4)+moment ω B (K 5)) := by
  have e := opposite ω B (K 0) (K 1) 1
  rw [one_smul,one_pow,mul_one] at e
  rw [split6,trace,size,residue,avg]
  linarith only [e]

theorem interval (K : Six (selfAdjoint A)) :
    let q := second ω B (Axes.read K)
    let d := QShape.diagonal ω B (plane K)
    (-15*q/4) ≤ d ∧ d ≤ 9*q/4 := by
  dsimp only [QShape.diagonal,plane]
  rw [homogeneous,homogeneous]
  constructor <;> linarith only [boxes ω B K,second_positive ω B (residue K),
    second_positive ω B (K 0+K 1),second_positive ω B (K 0-K 1),
    second_positive ω B (K 3),second_positive ω B (K 4),second_positive ω B (K 5)]

theorem radius (K : Six (selfAdjoint A)) :
    |QShape.diagonal ω B (plane K) - (-3/4)*second ω B (Axes.read K)| ≤
      3*second ω B (Axes.read K) := by
  obtain ⟨a,b⟩ := interval ω B K
  exact abs_le.mpr ⟨by linarith,by linarith⟩

end SymmetryOrder.Directional.Filtered
