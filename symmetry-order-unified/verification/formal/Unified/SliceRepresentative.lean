import Unified.SliceCodimension

/-! Representatives for affine trajectories, obtained by two
unitary changes and one restriction of the ambient generator. -/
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

variable [Nonempty I]

theorem represent (d : Follows L A) (h : AffineState A) :
    ∃ M : End ℝ (Mat I), Follows M A ∧ (M 1).IsHermitian := by
  let M := extendOp I (reduceOp L)
  refine ⟨M.toLinearMap,fun t => ?_,?_⟩
  · have e : M (A t) = L (A t) :=
      (recover_velocity L (h t).1).trans (tangent_velocity d h t)
    change HasDerivAt A (M (A t)) t
    rw [e]
    exact d t
  change (extendOp I (reduceOp L) 1).IsHermitian
  rw [recover_velocity L Matrix.isHermitian_one]
  exact (center I (L 1)).val.property

omit [Nonempty I] in
theorem rotate_affine (u : unitaryGroup I ℂ) (h : AffineState A) :
    AffineState (rotate u ∘ A) := by
  intro t
  have tr := rotate_trace u (A t) 1
  rw [pow_one,pow_one] at tr
  exact ⟨Matrix.isHermitian_conjTranspose_mul_mul (u : Mat I) (h t).1,
    (congrArg Complex.re tr).trans (h t).2⟩

omit [Nonempty I] in
theorem rotate_generator (u : unitaryGroup I ℂ) (M : End ℝ (Mat I)) :
    (rotate u).conj M 1 = rotate u (M 1) := by
  have e : (rotate u).symm 1 = 1 :=
    (rotate u).symm_apply_eq.mpr (rotate_one u).symm
  change rotate u (M ((rotate u).symm 1)) = _
  rw [e]


omit [Nonempty I] in
theorem off_diag (x : I → ℂ) : off I (Matrix.diagonal x) = 0 := by
  simp [off]

omit [Fintype I] [Nonempty I] in
theorem row_real (a : I) {X : Mat I} (h : ∀ j, (X a j).im = 0) : rowIm a X = 0 := by
  simp [rowIm,h,← Pi.zero_def]
  exact Matrix.diagonal_zero

theorem fit_slice (a : I) (v : AffineState A) (diag : ∃ x, A 0 = Matrix.diagonal x)
    (h : (L 1).IsHermitian) (row : ∀ j, (L 1 a j).im = 0) (c : ℝ) :
    (reduceOp L,encode (A 0),c) ∈ Slice a := by
  have em : off I (mixed I) = 0 := by
    rw [mixed,← diagonal_one,← diagonal_smul,off_diag]
  have rm : rowIm a (mixed I) = 0 := by
    apply row_real
    intro j
    by_cases e : a = j <;> simp [mixed,e]
  obtain ⟨x,hx⟩ := diag
  rw [LinearMap.mem_ker,gauge_val,recover,centered (v 0).1 (v 0).2,value_at_one,center_formula h,
    hx,map_sub,off_diag,em,map_sub,map_smul,row_real _ row,rm,smul_zero,sub_zero,
    add_zero,map_zero]

end Unified.Incidence
