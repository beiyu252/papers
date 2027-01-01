import Unified.ExceptionalTimes

/-! The real space of self-adjoint matrices and its trace-zero
subspace. All parameters in the reduced model are real. -/
noncomputable section
namespace Unified.Incidence

open Set Filter Topology Metric MeasureTheory Module
open scoped ENNReal ContDiff

variable {P E : Type} [NormedAddCommGroup P] [NormedSpace ℝ P]
  [NormedAddCommGroup E] [NormedSpace ℝ E]

open Matrix SymmetryOrderLaw Contact
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]

abbrev Herm (I : Type) := selfAdjoint.submodule ℝ (Mat I)

def hermPart (I : Type) : Mat I →ₗ[ℝ] Herm I where
  toFun X := ⟨(2:ℂ)⁻¹ • (X + star X),by
    change star ((2:ℂ)⁻¹ • (X + star X)) = _
    rw [star_smul,star_add,star_star,add_comm (star X)]
    simp⟩
  map_add' X Y := by
    apply Subtype.ext
    change (2:ℂ)⁻¹ • (X + Y + star (X + Y)) = _ + _
    rw [star_add,add_add_add_comm,smul_add]
  map_smul' r X := by
    apply Subtype.ext
    change (2:ℂ)⁻¹ • (r • X + star (r • X)) = r • ((2:ℂ)⁻¹ • (X + star X))
    rw [star_smul,star_trivial,← smul_add,smul_comm]

omit [Fintype I] [DecidableEq I] in
theorem hermPart_eq {X : Mat I} (h : X.IsHermitian) : (hermPart I X).val = X := by
  change (2:ℂ)⁻¹ • (X + star X) = X
  rw [show star X = X from h,← two_smul ℂ,inv_smul_smul₀ (by norm_num : (2:ℂ) ≠ 0)]

def joinHerm (I : Type) : (Herm I × Herm I) →ₗ[ℝ] Mat I where
  toFun z := z.1.val + Complex.I • z.2.val
  map_add' x y := by
    simp only [Prod.fst_add,Prod.snd_add,Submodule.coe_add,smul_add]
    abel
  map_smul' r x := by
    simp only [RingHom.id_apply,Prod.smul_fst,Prod.smul_snd,Submodule.coe_smul,smul_add]
    rw [smul_comm]

omit [Fintype I] [DecidableEq I] in
theorem join_bijective : Function.Bijective (joinHerm I) := by
  constructor
  · rw [← LinearMap.ker_eq_bot,LinearMap.ker_eq_bot']
    rintro ⟨X,Y⟩ h
    change X.val + Complex.I • Y.val = 0 at h
    have e := congrArg star h
    rw [star_add,star_smul,show star X.val = X.val from X.property,
      show star Y.val = Y.val from Y.property,Complex.star_def,Complex.conj_I,
      neg_smul,star_zero] at e
    have eq := add_left_cancel (h.trans e.symm)
    have aa : (2:ℂ) • (Complex.I • Y.val) = 0 := by
      rw [two_smul]
      exact eq_neg_iff_add_eq_zero.mp eq
    have a := (smul_eq_zero.mp aa).resolve_left (by norm_num)
    have b := (smul_eq_zero.mp a).resolve_left Complex.I_ne_zero
    rw [a,add_zero] at h
    exact Prod.ext (Subtype.ext h) (Subtype.ext b)
  · intro X
    refine ⟨(hermPart I X,hermPart I ((-Complex.I) • X)),?_⟩
    change (2:ℂ)⁻¹ • (X + star X) + Complex.I •
      ((2:ℂ)⁻¹ • ((-Complex.I) • X + star ((-Complex.I) • X))) = X
    rw [star_smul,star_neg,Complex.star_def,Complex.conj_I,neg_neg,
      smul_comm Complex.I (2:ℂ)⁻¹,← smul_add,smul_add Complex.I,
      smul_smul,smul_smul,mul_neg,Complex.I_mul_I,neg_neg,one_smul,neg_one_smul,
      add_add_add_comm,add_neg_cancel,add_zero,← two_smul ℂ,
      inv_smul_smul₀ (by norm_num : (2:ℂ) ≠ 0)]

omit [DecidableEq I] in
theorem herm_dimension : finrank ℝ (Herm I) = Fintype.card I ^ 2 := by
  have h := (LinearEquiv.ofBijective (joinHerm I) join_bijective).finrank_eq
  have d : finrank ℝ (Mat I) = Fintype.card I * Fintype.card I * 2 := by
    unfold Mat
    rw [finrank_matrix,Complex.finrank_real_complex]
  rw [finrank_prod,d] at h
  rw [sq]
  omega

end Unified.Incidence
