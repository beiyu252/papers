import Mathlib.Analysis.InnerProductSpace.l2Space
import Mathlib.Analysis.VonNeumannAlgebra.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FunProp

/-! Diagonal action on arbitrary Hilbert sums. The index set need not
be finite or countable. Matrix coefficients determine bounded maps. -/
noncomputable section
namespace Unified.Amplify
open Set ContinuousLinearMap
open scoped ComplexInnerProductSpace ENNReal

abbrev Pile (I H : Type*) [NormedAddCommGroup H] := lp (fun _ : I => H) 2

variable {I H : Type*} [NormedAddCommGroup H]

theorem two_pos : 0 < (2:ℝ≥0∞).toReal := by norm_num

theorem dominated {f : I → H} (x : Pile I H) (h : ∀ i, ‖f i‖ ≤ ‖x i‖) :
    Memℓp f 2 := by
  apply memℓp_gen
  exact Summable.of_nonneg_of_le (fun _ => Real.rpow_nonneg (norm_nonneg _) _)
    (fun i => Real.rpow_le_rpow (norm_nonneg _) (h i) two_pos.le)
    ((lp.memℓp x).summable two_pos)

theorem domination {x y : Pile I H} (h : ∀ i, ‖x i‖ ≤ ‖y i‖) : ‖x‖ ≤ ‖y‖ := by
  apply lp.norm_le_of_tsum_le two_pos (norm_nonneg _)
  rw [lp.norm_rpow_eq_tsum two_pos y]
  exact ((lp.memℓp x).summable two_pos).tsum_le_tsum
    (fun i => Real.rpow_le_rpow (norm_nonneg _) (h i) two_pos.le)
    ((lp.memℓp y).summable two_pos)

variable [InnerProductSpace ℂ H] (L : H →L[ℂ] H)

theorem bound (x : Pile I H) (i : I) : ‖L (x i)‖ ≤ ‖(‖L‖ • x : Pile I H) i‖ := by
  change ‖L (x i)‖ ≤ ‖‖L‖ • x i‖
  rw [norm_smul,Real.norm_of_nonneg (norm_nonneg _)]
  exact L.le_opNorm _

def liftAux : Pile I H →ₗ[ℂ] Pile I H where
  toFun x := ⟨fun i => L (x i),dominated (‖L‖ • x) (bound L x)⟩
  map_add' x y := by
    apply lp.ext
    funext i
    exact map_add L (x i) (y i)
  map_smul' a x := by
    apply lp.ext
    funext i
    exact map_smul L a (x i)

def liftOp : Pile I H →L[ℂ] Pile I H :=
  (liftAux L).mkContinuous ‖L‖ fun x => by
    have h : ‖liftAux L x‖ ≤ ‖‖L‖ • x‖ := domination (bound L x)
    rwa [norm_smul,Real.norm_of_nonneg (norm_nonneg _)] at h

theorem lift_at (x : Pile I H) (i : I) : liftOp L x i = L (x i) := rfl

variable [CompleteSpace H]

theorem adjoint_lift (x y : Pile I H) :
    ⟪x,liftOp L y⟫ = ⟪liftOp (star L) x,y⟫ := by
  rw [lp.inner_eq_tsum,lp.inner_eq_tsum]
  refine tsum_congr fun i => ?_
  rw [lift_at,lift_at,star_eq_adjoint,adjoint_inner_left]

end Unified.Amplify
