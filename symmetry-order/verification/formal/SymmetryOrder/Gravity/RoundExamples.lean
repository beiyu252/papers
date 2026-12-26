import SymmetryOrder.Gravity.SphericalDistance
import SymmetryOrder.Gravity.WorldReadings
import Mathlib.Analysis.Normed.Lp.ProdLp

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial

/-!
# Compact sphere, complete cylinder

The cylinder uses the Euclidean product of the line and the round
two-sphere of physical radius a, not the chordal distance in R³.
-/

open Real

namespace Round

variable {a : ℝ}

theorem complete (n : ℕ) (ha : 0 < a) :
    @CompleteSpace (Unit n) (intrinsic n ha).toPseudoMetricSpace.toUniformSpace := by
  letI : MetricSpace (Unit n) := intrinsic n ha
  letI : CompactSpace (Unit n) := compact n ha
  infer_instance

end Round

namespace Cylinder

abbrev Space := WithLp 2 (ℝ × Round.Unit 3)

variable {a : ℝ} (ha : 0 < a)

def physical : MetricSpace Space :=
  @WithLp.instProdMetricSpace 2 ℝ (Round.Unit 3) inferInstance inferInstance (Round.intrinsic 3 ha)

include ha

theorem distance (x y : Space) :
    @dist _ (physical ha).toPseudoMetricSpace.toDist x y =
      √(dist x.1 y.1 ^ 2 + (a * Round.arc x.2 y.2)^2) := by
  have h := @WithLp.prod_dist_eq_add 2 ℝ (Round.Unit 3) inferInstance
    (Round.intrinsic 3 ha).toPseudoMetricSpace.toDist (by norm_num) x y
  norm_num [Real.sqrt_eq_rpow] at h ⊢
  exact h

theorem complete : @CompleteSpace Space (physical ha).toPseudoMetricSpace.toUniformSpace := by
  exact @WithLp.instProdCompleteSpace 2 ℝ (Round.Unit 3) inferInstance
    (Round.intrinsic 3 ha).toPseudoMetricSpace.toUniformSpace inferInstance (Round.complete 3 ha)

local instance : MeasurableSpace Space := borel Space

def shift (n : ℤ) (x : Space) := WithLp.toLp 2 (x.1 + n,x.2)

theorem translation (n : ℤ) (x y : Space) :
    @dist _ (physical ha).toPseudoMetricSpace.toDist (shift n x) (shift n y) =
      @dist _ (physical ha).toPseudoMetricSpace.toDist x y := by
  rw [distance,distance]
  change √(dist (x.1+n) (y.1+n) ^ 2 + (a * Round.arc x.2 y.2)^2) = _
  rw [dist_add_right]

theorem counterexample :
    @CompleteSpace Space (physical ha).toPseudoMetricSpace.toUniformSpace ∧
    (∀ s > 0, ∀ c : ℝ → ℝ, signal a s c Spatial.symmetric = ∞ ∧
      signal a s c Spatial.ordered = ∞) ∧
    (∀ μ : Measure Space, (∀ n, MeasurePreserving (shift n) μ μ) →
       μ univ = 0 ∨ μ univ = ∞) := by
  have hz : Measurable (fun x : Space => x.1) :=
    (continuous_fst.comp (WithLp.prod_continuous_ofLp 2 ℝ (Round.Unit 3))).borel_measurable
  exact ⟨complete ha,fun _ hs c => readings ha hs c,fun μ hp =>
    no_finite_nonzero μ hz shift (fun _ _ => rfl) hp⟩

end Cylinder

end Radial

end SymmetryOrder

end
