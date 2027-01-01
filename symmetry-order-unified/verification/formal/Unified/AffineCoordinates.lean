import Unified.TraceSpace
import Unified.ScalarResponse

/-! Coordinate versions of the spaces of trace-one Hermitian states
and of velocities. Choosing bases imposes no regularity assumptions. -/
noncomputable section
namespace Unified.Incidence

open Set Filter Topology Metric MeasureTheory Module
open scoped ENNReal ContDiff

variable {P E : Type} [NormedAddCommGroup P] [NormedSpace ℝ P]
  [NormedAddCommGroup E] [NormedSpace ℝ E]

open Matrix SymmetryOrderLaw Contact
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]

open SymmetryOrder.Kraus (mixed)

abbrev Inputs (I : Type) [Fintype I] := Coeff (finrank ℝ (Herm I))
abbrev Outputs (I : Type) [Fintype I] [DecidableEq I] := Coeff (finrank ℝ (Tangent I))

def hBasis (I : Type) [Fintype I] : Herm I ≃ₗ[ℝ] Inputs I := (finBasis ℝ _).equivFun

def zBasis (I : Type) [Fintype I] [DecidableEq I] :
    Tangent I ≃ₗ[ℝ] Outputs I := by
  letI := Module.Free.of_divisionRing ℝ (Tangent I)
  exact (finBasis ℝ (Tangent I)).equivFun

def inputMap (I : Type) [Fintype I] : Mat I →ₗ[ℝ] Inputs I :=
  (hBasis I).toLinearMap.comp (hermPart I)

def outputMap (I : Type) [Fintype I] [DecidableEq I] : Outputs I →ₗ[ℝ] Mat I :=
  (embed I).comp (zBasis I).symm.toLinearMap

abbrev Operator (I : Type) [Fintype I] [DecidableEq I] := Inputs I →L[ℝ] Outputs I
abbrev Reduced (I : Type) [Fintype I] [DecidableEq I] := Operator I × Outputs I × ℝ

def extendOp (I : Type) [Fintype I] [DecidableEq I] :
    Operator I →ₗ[ℝ] (Mat I →L[ℝ] Mat I) where
  toFun g := (outputMap I).toContinuousLinearMap.comp (g.comp (inputMap I).toContinuousLinearMap)
  map_add' g k := by
    apply ContinuousLinearMap.ext
    intro X
    exact (outputMap I).map_add _ _
  map_smul' r g := by
    apply ContinuousLinearMap.ext
    intro X
    exact (outputMap I).map_smul _ _

variable [Nonempty I]

def encode (X : Mat I) : Outputs I := zBasis I (center I X)

def reduceOp (L : End ℝ (Mat I)) : Operator I :=
  let a := (Herm I).subtype.comp (hBasis I).symm.toLinearMap
  let b := (zBasis I).toLinearMap.comp (center I)
  (b.comp (L.comp a)).toContinuousLinearMap

theorem recover (X : Mat I) : outputMap I (encode X) = embed I (center I X) := by
  change embed I ((zBasis I).symm (zBasis I (center I X))) = _
  rw [LinearEquiv.symm_apply_apply]

theorem recover_velocity (L : End ℝ (Mat I)) {X : Mat I} (h : X.IsHermitian) :
    extendOp I (reduceOp L) X = embed I (center I (L X)) := by
  change outputMap I (encode (L ((hBasis I).symm (hBasis I (hermPart I X))).val)) = _
  rw [recover,LinearEquiv.symm_apply_apply,hermPart_eq h]

end Unified.Incidence
