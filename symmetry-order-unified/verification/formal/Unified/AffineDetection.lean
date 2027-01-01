import Unified.ReducedModel
import Unified.ScalarExceptions

/-! Outside two scalar exceptional sets the sampled linear
constraints hold everywhere, without any interval of physicality. -/
noncomputable section
namespace Unified.Incidence

open Set Filter Topology Metric MeasureTheory Module
open scoped ENNReal ContDiff

variable {P E : Type} [NormedAddCommGroup P] [NormedSpace ℝ P]
  [NormedAddCommGroup E] [NormedSpace ℝ E]

open Matrix SymmetryOrderLaw Contact
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]

variable {J : Type} [Fintype J]

def size (I : Type) [Fintype I] := 2 * Fintype.card I ^ 2

omit [DecidableEq I] in
theorem size_eq : finrank ℝ (Mat I) = size I := by
  unfold size Mat
  rw [finrank_matrix,Complex.finrank_real_complex]
  ring

omit [DecidableEq I] in
theorem size_pos [Nonempty I] : 0 < size I := by
  have h : 0 < Fintype.card I := Fintype.card_pos
  unfold size
  positivity

def defect (I : Type) : Mat I →ₗ[ℝ] Mat I :=
  let starMap : Mat I →ₗ[ℝ] Mat I :=
    { toFun := star
      map_add' := star_add
      map_smul' := by intro r X; simp only [RingHom.id_apply,star_smul,star_trivial] }
  starMap - LinearMap.id

omit [Fintype I] [DecidableEq I] in
theorem defect_zero {X : Mat I} : defect I X = 0 ↔ X.IsHermitian := sub_eq_zero

abbrev firstSlot (I : Type) [Fintype I] [Nonempty I] : Fin (size I) := ⟨0,size_pos⟩

variable [Nonempty I]

omit [Fintype J] in
theorem affine_of_samples {L : End ℝ (Mat I)} {A : ℝ → Mat I}
    {t : J → ℝ} (h₀ : t ∉ scalarBad (firstSlot I) 0 J)
    (h₁ : t ∉ scalarBad (firstSlot I) 1 J)
    (d : Follows L A) (v : ∀ j, State (A (t j))) : AffineState A := by
  have tr := detect_constant size_eq size_pos h₁ d (realTrace I).toLinearMap
    (fun j => (v j).2)
  have off (u : Mat I →ₗ[ℝ] ℝ) (s : ℝ) : u (defect I (A s)) = 0 := by
    apply detect_constant size_eq size_pos h₀ d (u.comp (defect I)) _ s
    intro j
    rw [LinearMap.comp_apply,defect_zero.mpr (v j).1.1,map_zero]
  intro s
  refine ⟨defect_zero.mp ?_,tr s⟩
  by_contra hn
  obtain ⟨b,h⟩ := dual hn
  exact one_ne_zero (h.symm.trans (off b.toLinearMap s))

end Unified.Incidence
