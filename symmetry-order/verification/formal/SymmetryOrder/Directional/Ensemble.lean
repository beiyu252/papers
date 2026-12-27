import SymmetryOrder.Directional.VacuumUnique
import SymmetryOrder.Directional.View

noncomputable section

open Set
open scoped Interval

namespace SymmetryOrder.Directional.Berger

open Field

open MeasureTheory Prediction Prediction.Classical Rate

/-!
# History probabilities for an arbitrary standard Borel ensemble

Only the full time record is required to separate the labels.
Individual snapshots are merely assumed measurable.
-/

structure Ensemble (Ω : Type*) [MeasurableSpace Ω] (J : Set ℝ) where
  orbit : Ω → Orbit
  N : ℝ → ℝ
  Λ : ℝ
  region : OrdConnected J
  clock : ContinuousOn N J
  vacuum : ∀ x, (orbit x).Solves N Λ J
  separate : ∀ x y, (∀ t ∈ J, (orbit x).snapshot t = (orbit y).snapshot t) → x = y
  observe : ∀ t ∈ J, Measurable (fun x => (orbit x).snapshot t)

namespace Ensemble

variable {Ω : Type*} [MeasurableSpace Ω] {J : Set ℝ} (M : Ensemble Ω J)

def snap (s : J) := fun x => (M.orbit x).snapshot s

theorem inject (s : J) : Function.Injective (M.snap s) := by
  intro x y h
  apply M.separate
  intro t ht
  have he : [[(s:ℝ),t]] ⊆ J := M.region.uIcc_subset s.property ht
  exact Orbit.predict (fun u hu => M.vacuum x u (he hu))
    (fun u hu => M.vacuum y u (he hu)) (M.clock.mono he) h

def view : View Ω (ℝ × ℝ × ℝ × ℝ) J :=
  ⟨M.snap,fun s => M.observe _ s.property,M.inject⟩

end Ensemble

end SymmetryOrder.Directional.Berger
