import Unified.GaussianHilbert
import Unified.FieldStates
import Mathlib.Analysis.InnerProductSpace.Adjoint

/-! Derivation of the Weyl relations, cyclic Gaussian expectation and
positive normalized algebraic inputs from the constructed Hilbert space. -/
noncomputable section
namespace Unified.Coherent
open Slab Cosmos ComplexConjugate
open scoped ComplexInnerProductSpace

variable {I H : Type*} {d : I → ℝ} [NormedAddCommGroup H] [InnerProductSpace ℂ H]

structure CCR [CompleteSpace H] (W : Phase I → H →L[ℂ] H) : Prop where
  zero : W 0 = 1
  product : ∀ x y, W x * W y = twist x y • W (x+y)
  involution : ∀ x, star (W x) = W (-x)

variable (G : Family d H)

theorem Weyl_zero : G.W 0 = 1 := by
  apply ContinuousLinearMap.ext_on G.total
  rintro _ ⟨x,rfl⟩
  rw [G.action,twist,zero_left,neg_zero,phase_zero,one_smul,zero_add]
  rfl

theorem Weyl_product (u v : Phase I) : G.W u * G.W v = twist u v • G.W (u+v) := by
  apply ContinuousLinearMap.ext_on G.total
  rintro _ ⟨x,rfl⟩
  rw [ContinuousLinearMap.mul_apply,G.action,map_smul,G.action,ContinuousLinearMap.smul_apply,
    G.action,smul_smul,smul_smul,cocycle,add_assoc]

theorem Weyl_inverse (u : Phase I) (x : H) : G.W u (G.W (-u) x) = x := by
  have e : symp u (-u) = 0 := by rw [anti,neg_left,self,neg_zero,neg_zero]
  rw [← ContinuousLinearMap.mul_apply,Weyl_product,twist,e,neg_zero,phase_zero,one_smul,
    add_neg_cancel,Weyl_zero]
  rfl

theorem canonical_relations [CompleteSpace H] : CCR G.W := by
  refine ⟨Weyl_zero G,Weyl_product G,fun u => ?_⟩
  apply ContinuousLinearMap.ext
  intro x
  apply ext_inner_right ℂ
  intro y
  rw [ContinuousLinearMap.star_eq_adjoint,ContinuousLinearMap.adjoint_inner_left,
    ← G.metric u (G.W (-u) x) y,Weyl_inverse]

theorem ket_norm (x : Phase I) : ‖G.ket x‖ = 1 := by
  rw [norm_eq_sqrt_re_inner (𝕜 := ℂ),G.overlap,diagonal]
  simp

theorem Weyl_norm (u : Phase I) (x : H) : ‖G.W u x‖ = ‖x‖ := by
  rw [norm_eq_sqrt_re_inner (𝕜 := ℂ),G.metric,← norm_eq_sqrt_re_inner]

theorem vacuum (u : Phase I) : ⟪G.ket 0,G.W u (G.ket 0)⟫ = amplitude d u := by
  have e : symp u 0 = 0 := by rw [anti,zero_left,neg_zero]
  rw [G.action,twist,e,neg_zero,phase_zero,one_smul,add_zero,G.overlap,kernel,
    sub_zero,zero_left,phase_zero,mul_one]

def vector [CompleteSpace H] (x : H) (hx : ‖x‖ = 1) : Input (H →L[ℂ] H) where
  read := {
    toFun := fun L => (⟪x,L x⟫).re
    map_add' := fun L M => by simp [inner_add_right]
    map_smul' := fun r L => by
      change (⟪x,r • L x⟫).re = r * (⟪x,L x⟫).re
      rw [← Complex.coe_smul,inner_smul_right,Complex.re_ofReal_mul]
  }
  unit := by
    change (⟪x,x⟫).re = 1
    rw [inner_self_eq_norm_sq_to_K,hx]
    simp
  realStar L := by
    change (⟪x,star L x⟫).re = (⟪x,L x⟫).re
    rw [ContinuousLinearMap.star_eq_adjoint,ContinuousLinearMap.adjoint_inner_right,
      ← inner_conj_symm,Complex.conj_re]
  positive L := by
    change 0 ≤ (⟪x,star L (L x)⟫).re
    rw [ContinuousLinearMap.star_eq_adjoint,ContinuousLinearMap.adjoint_inner_right]
    exact inner_self_nonneg (𝕜 := ℂ) (x := L x)

end Unified.Coherent
