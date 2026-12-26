import SymmetryOrder.Rate.AllSweeps
import SymmetryOrder.Rate.Solution
import SymmetryOrder.Rate.PolarMap

noncomputable section

open Real Set MeasureTheory
open scoped ENNReal

namespace SymmetryOrder.Rate.Shape
namespace Lens

/-!
# The counterexample survives the infimum

Every competing scan is tested on the same two visits. The input to
a proposed formula may contain any constant tag, both radial metric
profiles, the volume scale, its speed and the entire relative history
of the pointwise volume factor. The observable at an event does not
include its absolute time stamp or the missing shear.
-/

def past (ε t : ℝ) (s x : ℝ) := X ε (t+s) x * R ε (t+s) x^2

variable {G ε : ℝ} (hg : 0 < G) (e : small ε)

include e in
theorem same : past ε 0 = past ε π := by
  funext s x
  unfold past
  rw [zero_add, add_comm π s, (all_volumes e s x).2]

variable {Y L : Type*} [MeasurableSpace L] (S : Scans Y L ε)

namespace Scans

variable {Z : Type*} (tag : ℝ → Z) (F : Z → (ℝ → ℝ) → (ℝ → ℝ) →
  ℝ → ℝ → (ℝ → ℝ → ℝ) → ℝ)

def forecast (ε t : ℝ) := F (tag t) (X ε t) (R ε t) (scale ε t) (speed ε t) (past ε t)

include e in
theorem equal_inputs (hc : ∀ t u, tag t = tag u) :
    forecast tag F ε 0 = forecast tag F ε π := by
  obtain ⟨a,b,c,d,f,g,_⟩ := events ε
  unfold forecast
  rw [hc 0 π,a,b,c,d,f,g,same e]

include hg e

theorem prediction_error (hc : ∀ t u, tag t = tag u) :
    ε^2/(8*G) ≤ max |(S.E G 1).toReal - forecast tag F ε 0|
      |(S.E G (-1)).toReal - forecast tag F ε π| := by
  rw [equal_inputs e tag F hc,max_comm]
  have h := (Radial.ScalarCycle.pair_bound (S.E G (-1)).toReal (S.E G 1).toReal
    (forecast tag F ε π)).1
  have d := (S.separated hg e).2.2
  rw [show ε^2/(8*G) = (ε^2/(4*G))/2 by ring]
  exact le_trans (by linarith) h

theorem no_rule (hc : ∀ t u, tag t = tag u) :
    ¬ ∃ read, (S.E G 1).toReal = forecast tag read ε 0 ∧
      (S.E G (-1)).toReal = forecast tag read ε π := by
  rintro ⟨read,p,q⟩
  have g := (S.separated hg e).2.2
  rw [p,q,equal_inputs e tag read hc,sub_self] at g
  have hp := e.1
  exact (by positivity : 0 < ε^2/(4*G)).not_ge g

open Radial.Frame.Axis

theorem counterexample (hc : ∀ t u, tag t = tag u) :
    (∀ t x θ, 0 < sin x → sin θ ≠ 0 →
      ein ε t x θ = source ε t x ∧
      R ε t x^3/(2*G)*curvature ε t x θ pol azi azi pol = mass G ε t x) ∧
    (∀ t x, Warp.strict (Shape.density ε t x) (j ε t x) (firstP ε t x) (secondP ε t x)) ∧
    X ε 0 = X ε π ∧ R ε 0 = R ε π ∧ scale ε 0 = scale ε π ∧
    speed ε 0 = speed ε π ∧ 0 < speed ε π ∧ past ε 0 = past ε π ∧
    S.E G 1 ≠ ⊤ ∧ S.E G (-1) < S.E G 1 ∧
    ε^2/(4*G) ≤ (S.E G 1).toReal - (S.E G (-1)).toReal ∧
    ε^2/(8*G) ≤ max |(S.E G 1).toReal - forecast tag F ε 0|
      |(S.E G (-1)).toReal - forecast tag F ε π| := by
  obtain ⟨a,b,c,d,_,l,m,r,_⟩ := Shape.counterexample hg e hc
  obtain ⟨p,q,u⟩ := S.separated hg e
  exact ⟨a,b,c,d,l,m,r,same e,p,q,u,S.prediction_error hg e tag F hc⟩

end Scans

end Lens
end SymmetryOrder.Rate.Shape
