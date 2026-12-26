import SymmetryOrder.Gravity.ClosedVariation
import SymmetryOrder.Gravity.Universe
import SymmetryOrder.Prediction.Histories

noncomputable section

open Real
open scoped ContDiff Manifold

namespace SymmetryOrder.Radial.ScalarCycle

open Prediction ProperRound

/-!
# A compact counterexample with both the field and the observation tests

The two scalar clock values are events in a single history.
Shifting the clock values by equal proper durations is a bijection
on event labels, not an isometry of the solution.
-/

def distances (t : ℝ) (x y : Round.Sky) := a t * Round.arc x y

theorem spatial :
    (IsManifold (𝓡 3) ω Round.Sky ∧ (𝓡 3).boundary Round.Sky = ∅) ∧
    (∀ t, @CompactSpace Round.Sky
      (Round.intrinsic 4 (pos t)).toPseudoMetricSpace.toUniformSpace.toTopologicalSpace ∧
      @CompleteSpace Round.Sky (Round.intrinsic 4 (pos t)).toPseudoMetricSpace.toUniformSpace) ∧
    distances 0 = distances π := by
  have h := Round.closed_space (pos 0)
  refine ⟨⟨h.1,h.2.1⟩,fun t => (Round.closed_space (pos t)).2.2,?_⟩
  funext x y
  rw [distances,distances,events.1,events.2.1]

theorem erasure {I S : Type*} {tag : ℝ → I} (ht : ∀ t u, tag t = tag u)
    (scale : ℝ → Prop → S) :
    (∀ u : ℝ, Point.index (0+u) (π+u) = 1) ∧
    Point.index (datum tag scale 0) (datum tag scale π) = 0 := by
  refine ⟨fun u => Point.distinct (by linarith [pi_pos]),?_⟩
  rw [same ht scale,Point.same]

def fieldModel (G : ℝ) :=
  ∀ t χ θ, 0 < sin χ → sin θ ≠ 0 →
    let d := coeff G t/2 + pot G t
    let p := coeff G t/2 - pot G t
    model.einstein t χ θ = diagonalField (8*π*G*d) (8*π*G*p) (8*π*G*p) ∧
    0 < d ∧ |p| < d ∧ 0 < coeff G t ∧ 0 < pot G t ∧
    coeff G t * (3*speed t/a t) + deriv (coeff G) t/2 + deriv (pot G) t = 0

theorem counterexample {G : ℝ} (hg : 0 < G)
    {I S : Type*} {tag : ℝ → I} (ht : ∀ t u, tag t = tag u) (scale : ℝ → Prop → S) :
    fieldModel G ∧
    (IsManifold (𝓡 3) ω Round.Sky ∧ (𝓡 3).boundary Round.Sky = ∅) ∧
    (∀ t, @CompactSpace Round.Sky
      (Round.intrinsic 4 (pos t)).toPseudoMetricSpace.toUniformSpace.toTopologicalSpace ∧
      @CompleteSpace Round.Sky (Round.intrinsic 4 (pos t)).toPseudoMetricSpace.toUniformSpace) ∧
    distances 0 = distances π ∧ 0 < deriv a 0 ∧ 0 < deriv a π ∧
    (∀ u : ℝ, Point.index (0+u) (π+u) = 1) ∧
    Point.index (datum tag scale 0) (datum tag scale π) = 0 ∧
    (∀ s > 0, ∀ t, LocalRecovery.measured model G t (π/2) s (π/2) = top G t) ∧
    top G π - top G 0 = 1/(256*G) ∧
    variation (model.mass G π) - variation (model.mass G 0) = 1/(128*G) ∧
    (¬ ∃ F : I × S → ℝ, ∀ t, top G t = F (datum tag scale t)) ∧
    (¬ ∃ F : I × S → ℝ, ∀ t, variation (model.mass G t) = F (datum tag scale t)) := by
  obtain ⟨h₁,h₂,h₃⟩ := spatial
  obtain ⟨_,_,_,_,he,hf,_⟩ := events
  obtain ⟨e,f⟩ := erasure ht scale
  exact ⟨fun t _ _ hχ hθ => solution hg t hχ hθ,h₁,h₂,h₃,he,hf,e,f,
    fun _ hs t => observed hs G t,(gap hg).2.2.1,variation_gap hg,
    impossible hg ht scale,whole_failure hg ht scale⟩

end SymmetryOrder.Radial.ScalarCycle
