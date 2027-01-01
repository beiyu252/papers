import Unified.NormalCosts
import Unified.HalfBit
import Unified.WeylRelations

/-! The vector-family hypothesis is a sum of squares. Pure vector inputs
and the mixed reference of the torus experiment satisfy it explicitly. -/
noncomputable section
namespace Unified.Amplify
open Set Cosmos Coherent
open scoped ComplexInnerProductSpace ENNReal

variable {I H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]

omit [CompleteSpace H] in
theorem square_sum (L : H →L[ℂ] H) (x : Pile I H) :
    ‖liftOp L x‖ ^ 2 = ∑' i, ‖L (x i)‖ ^ 2 := by
  have h := lp.norm_rpow_eq_tsum two_pos (liftOp L x)
  norm_num [lift_at] at h
  exact h

theorem implements_iff (ω : Input (H →L[ℂ] H)) (x : Pile I H) :
    Implements ω x ↔ ∀ L : H →L[ℂ] H, ω.read (star L * L) = ∑' i, ‖L (x i)‖ ^ 2 := by
  simp only [Implements,square,square_sum]

def atom (x : H) : Pile Unit H :=
  ⟨fun _ => x,memℓp_gen ((hasSum_fintype _).summable)⟩

def mixture (x y : H) : Pile (Fin 2) H :=
  ⟨![Real.sqrt (3/4) • x,(1/2 : ℝ) • y],memℓp_gen ((hasSum_fintype _).summable)⟩

theorem vector_square (x : H) (hx : ‖x‖ = 1) (L : H →L[ℂ] H) :
    (vector x hx).read (star L * L) = ‖L x‖^2 := by
  change (⟪x,star L (L x)⟫).re = _
  rw [ContinuousLinearMap.star_eq_adjoint,ContinuousLinearMap.adjoint_inner_right,
    inner_self_eq_norm_sq_to_K]
  simp [← Complex.ofReal_pow]

theorem pure_test (x : H) (hx : ‖x‖ = 1) : Implements (vector x hx) (atom x) := by
  rw [implements_iff]
  intro L
  rw [vector_square,tsum_fintype]
  simp [atom]

theorem mixed_test (x y : H) (hx : ‖x‖ = 1) (hy : ‖y‖ = 1) :
    Implements (three_quarters (vector x hx) (vector y hy)) (mixture x y) := by
  rw [implements_iff]
  intro L
  change (1/2 : ℝ)*((vector x hx).read (star L * L) + (1/2 : ℝ)*
    ((vector x hx).read (star L * L) + (vector y hy).read (star L * L))) = _
  rw [vector_square,vector_square,tsum_fintype,Fin.sum_univ_two]
  change _ = ‖L (Real.sqrt (3/4) • x)‖^2 + ‖L ((1/2 : ℝ) • y)‖^2
  rw [L.map_smul_of_tower,L.map_smul_of_tower,norm_smul,norm_smul,
    Real.norm_of_nonneg (Real.sqrt_nonneg _),Real.norm_of_nonneg (by norm_num : (0:ℝ) ≤ 1/2),
    mul_pow,Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 3/4)]
  ring

end Unified.Amplify
