import Unified.RowPhases

/-! A linear constraint on the d^4-dimensional affine parameter
space. Removing a scalar part identifies its target with traceless
Hermitian matrices. -/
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

theorem center_formula {X : Mat I} (h : X.IsHermitian) :
    embed I (center I X) = X - X.trace.re • mixed I := by
  change (hermPart I X).val - (hermPart I X).val.trace.re • mixed I = _
  rw [hermPart_eq h]

omit [Nonempty I] in
theorem embed_inj : Function.Injective (embed I) :=
  fun _ _ e => Subtype.ext (Subtype.ext e)

theorem center_embed (x : Tangent I) : center I (embed I x) = x := by
  apply embed_inj
  rw [center_formula (show (embed I x).IsHermitian from x.val.property),
    show (embed I x).trace.re = 0 from x.property,zero_smul,sub_zero]

theorem center_identity : center I (1 : Mat I) = 0 := by
  apply embed_inj
  rw [center_formula Matrix.isHermitian_one,map_zero,trace_one,Complex.natCast_re]
  have nz : (Fintype.card I : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr Fintype.card_ne_zero
  rw [mixed,← Complex.coe_smul,Complex.ofReal_natCast,smul_smul,
    mul_inv_cancel₀ nz,one_smul,sub_self]

def off (I : Type) [Fintype I] [DecidableEq I] : End ℝ (Mat I) where
  toFun X := X - diagonal (fun i => X i i)
  map_add' X Y := by
    rw [← add_sub_add_comm,diagonal_add]
    rfl
  map_smul' r X := by simp only [RingHom.id_apply,Matrix.smul_apply,smul_sub,← diagonal_smul]; rfl

def rowIm (a : I) : End ℝ (Mat I) where
  toFun Y := diagonal (fun i => ((Y a i).im : ℂ))
  map_add' X Y := by
    rw [diagonal_add]
    apply congrArg diagonal
    funext i
    rw [Matrix.add_apply,Complex.add_im,Complex.ofReal_add]
  map_smul' r X := by
    rw [RingHom.id_apply,← diagonal_smul]
    apply congrArg diagonal
    funext i
    simp [Complex.real_smul,Complex.mul_im]

def takeOne (I : Type) [Fintype I] [DecidableEq I] : Operator I →ₗ[ℝ] Outputs I :=
  (ContinuousLinearMap.apply ℝ (Outputs I) (inputMap I 1)).toLinearMap

def gauge (a : I) : Reduced I →ₗ[ℝ] Tangent I :=
  (center I).comp (
    ((off I).comp (outputMap I)).comp ((LinearMap.fst ℝ _ _).comp (LinearMap.snd ℝ _ _)) +
    ((rowIm a).comp (outputMap I)).comp ((takeOne I).comp (LinearMap.fst ℝ _ _)))

theorem gauge_val (a : I) (g : Operator I) (x : Outputs I) (c : ℝ) :
    gauge a (g,x,c) = center I
      (off I (outputMap I x) + rowIm a (outputMap I (g (inputMap I 1)))) := rfl

end Unified.Incidence
