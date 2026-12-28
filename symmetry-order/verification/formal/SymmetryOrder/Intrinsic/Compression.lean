import SymmetryOrder.Intrinsic.Dilation

noncomputable section

open scoped InnerProductSpace

namespace SymmetryOrder.Intrinsic.Exchange.Dilation

open Prediction Rate

/-!
# Compression through the joint space

The cost defect is the expectation of a positive operator. The
reverse inequality will use an estimator that intertwines every
output arm. No sum over a basis is involved.
-/

variable {I E Z : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    [CompleteSpace E] [NormedAddCommGroup Z] [InnerProductSpace ℂ Z] [CompleteSpace Z]
    (P : Dilation I E Z)

def residual (T : Op E) :=
  (P.system T).comp P.V - P.V.comp (P.view T)

theorem defect (T : Op E) :
    (P.residual T).adjoint.comp (P.residual T) =
    P.view (star T*T)-star (P.view T)*P.view T := by
  apply ContinuousLinearMap.ext
  intro x
  apply ext_inner_left ℂ
  intro y
  rw [ContinuousLinearMap.comp_apply,ContinuousLinearMap.adjoint_inner_right,
    ContinuousLinearMap.sub_apply,inner_sub_right,P.dual,map_mul,map_star,product,product]
  simp only [residual,ContinuousLinearMap.sub_apply,ContinuousLinearMap.comp_apply,
    inner_sub_left,inner_sub_right,P.norm]
  rw [← P.dual T (P.view T y),← inner_conj_symm (P.system T (P.V y)) (P.V (P.view T x)),
    ← P.dual,inner_conj_symm]
  abel

def pull (T : selfAdjoint (Op E)) : selfAdjoint (Op E) :=
  ⟨P.view T,(P.reflect _).trans (congrArg P.view T.property)⟩

theorem variance (p : State (Op E)) (T : selfAdjoint (Op E)) :
    p.ev (P.view T*P.view T) ≤ (P.output p).ev ((T:Op E)*T) := by
  have a := positive p (P.residual T)
  rw [P.defect,P.reflect,show star (T:Op E) = T from T.property,map_sub] at a
  exact sub_nonneg.mp a

theorem contracts (p q : State (Op E)) :
    (State.trial (P.output p) (P.output q)).total ≤ (State.trial p q).total := by
  apply Trial.processing _ _ P.pull (fun _ => rfl)
  exact fun y => div_le_div_of_nonneg_right (add_le_add (P.variance p y) (P.variance q y))
    (by norm_num : (0:ℝ) ≤ 2)

theorem inverse {x y : Op E} (h : ∀ i u, y (P.K i u) = P.K i (x u)) :
    P.view y = x := by
  apply ContinuousLinearMap.ext
  intro v
  have e : P.system y (P.V v) = P.V (x v) := by
    apply P.resolve
    intro i
    rw [P.acts]
    exact h i v
  apply ext_inner_left ℂ
  intro w
  rw [P.dual,e,P.norm]

end SymmetryOrder.Intrinsic.Exchange.Dilation
