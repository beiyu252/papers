import Unified.CoordinateSlice

/-! Surjectivity is verified by an explicit preimage. This
computes the codimension without a free-action assumption. -/
noncomputable section
namespace Unified.Incidence

open Set Filter Topology Metric MeasureTheory Module
open scoped ENNReal ContDiff

open Matrix SymmetryOrderLaw Contact
open scoped ComplexOrder Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]

variable {J : Type} [Fintype J]


open SymmetryOrder.Kraus (mixed)
variable {L : End ℝ (Mat I)} {A : ℝ → Mat I} {t : J → ℝ}

def skewRow (X : Mat I) : Mat I :=
  Matrix.of (fun i j => (((X j j).re : ℂ) - (X i i).re) * Complex.I)

omit [Fintype I] [DecidableEq I] in
theorem skew_hermitian (X : Mat I) : (skewRow X).IsHermitian := by
  apply Matrix.ext
  intro i j
  simp [skewRow]
  ring

omit [DecidableEq I] in
theorem skew_trace (X : Mat I) : (skewRow X).trace.re = 0 := by
  simp [skewRow,trace]

theorem extract_diagonal (a : I) {X : Mat I} (h : X.IsHermitian) :
    off I X + rowIm a (skewRow X) = X - (X a a).re • (1 : Mat I) := by
  apply Matrix.ext
  intro i j
  by_cases e : i = j
  · subst j
    have z : ((X i i).re : ℂ) = X i i := Complex.ext rfl (diagonal_real h i).symm
    simp [off,rowIm,skewRow,Complex.real_smul,Complex.mul_im,z]
  · simp [off,rowIm,e]

variable [Nonempty I]

theorem value_at_one (L : End ℝ (Mat I)) :
    outputMap I (reduceOp L (inputMap I 1)) = embed I (center I (L 1)) :=
  recover_velocity L Matrix.isHermitian_one

set_option synthInstance.maxHeartbeats 80000 in
theorem gauge_onto (a : I) : Function.Surjective (gauge a) := by
  intro y
  let X := embed I y
  let M : End ℝ (Mat I) := (realTrace I).toLinearMap.smulRight
    ((Fintype.card I : ℝ)⁻¹ • skewRow X)
  have e : M 1 = skewRow X := by
    have nz : (Fintype.card I : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr Fintype.card_ne_zero
    change (1 : Mat I).trace.re • (Fintype.card I : ℝ)⁻¹ • skewRow X = _
    rw [trace_one,Complex.natCast_re,smul_inv_smul₀ nz]
  refine ⟨(reduceOp M,encode X,0),?_⟩
  have h : X.IsHermitian := y.val.property
  have z : X.trace.re = 0 := y.property
  rw [gauge_val,recover,center_formula h,z,zero_smul,sub_zero,value_at_one,e,
    center_formula (skew_hermitian X),skew_trace,zero_smul,sub_zero,extract_diagonal a h,
    map_sub,map_smul,center_identity,smul_zero]
  exact (sub_zero (center I X)).trans (center_embed y)

abbrev Slice (a : I) := LinearMap.ker (gauge a)

theorem slice_dimension (a : I) : finrank ℝ (Slice a) + Fintype.card I ^ 2 =
    Fintype.card I ^ 4 + 1 := by
  letI go : FiniteDimensional ℝ (Operator I) := inferInstance
  letI gx : FiniteDimensional ℝ (Outputs I × ℝ) := inferInstance
  letI gr : FiniteDimensional ℝ (Reduced I) := by unfold Reduced; infer_instance
  have e := @LinearMap.finrank_range_add_finrank_ker ℝ (Reduced I) _ _ _ (Tangent I) _ _
    gr (gauge a)
  rw [LinearMap.range_eq_top.mpr (gauge_onto a),finrank_top,reduced_dimension] at e
  have k := tangent_dimension (I := I)
  unfold Slice
  omega

end Unified.Incidence
