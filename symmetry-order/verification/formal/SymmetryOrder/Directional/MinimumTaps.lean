import SymmetryOrder.Directional.TwoTaps
import SymmetryOrder.Directional.Twin

noncomputable section

open Real

namespace SymmetryOrder.Directional.Filtered

open Prediction Rate
open Axes (Six)

namespace Twin

open Pauli Rate.Spin

/-!
# Sharp cost with the entire offset family available for free

Any two fixed extra linear combinations can be equal as operators
in two systems. The three marked second-moment readings suffice.
-/

theorem obstruction (w : Fin 2 → Six ℝ) :
    ∃ K H : Six (selfAdjoint M),
      (∀ c, second state 1 (shift (Axes.read K) c) = second state 1 (shift (Axes.read H) c)) ∧
      (∀ i, lin (w i) (Axes.read K) = lin (w i) (Axes.read H)) ∧
      QShape.diagonal state 1 (plane H) < QShape.diagonal state 1 (plane K) := by
  obtain ⟨k,h,e,g,m⟩ := Axes.Two.fewer (mixTwo w)
  refine ⟨embed k,embed h,fun c => ?_,fun i => ?_,?_⟩
  · rw [every_shift,every_shift,e]
  · rw [evaluate,evaluate,g]
  · rw [marked,marked]
    exact m

theorem minimum {E : Type*} [AddCommGroup E] [Module ℝ E] (P : Experiment E)
    {i : ℝ} (hi : 0 < i) (ref : P.I = i) (w : Fin 2 → Six ℝ) :
    ∃ K H : Six (selfAdjoint M),
      (∀ c, S state 1 P (shift (Axes.read K) c) = S state 1 P (shift (Axes.read H) c) ∧
        O state 1 P (shift (Axes.read K) c) = O state 1 P (shift (Axes.read H) c)) ∧
      (∀ j, lin (w j) (Axes.read K) = lin (w j) (Axes.read H)) ∧
      Directions.reduce i (taps state 1 P (Axes.read H)) <
        Directions.reduce i (taps state 1 P (Axes.read K)) := by
  obtain ⟨K,H,same,extra,gap⟩ := obstruction w
  refine ⟨K,H,?_,extra,?_⟩
  · intro c
    rw [(settings _ _ _ _).1,(settings _ _ _ _).1,(settings _ _ _ _).2.1,
      (settings _ _ _ _).2.1,same]
    exact ⟨rfl,rfl⟩
  · rw [decode _ _ _ hi ref,decode _ _ _ hi ref]
    exact gap

end Twin

end SymmetryOrder.Directional.Filtered
