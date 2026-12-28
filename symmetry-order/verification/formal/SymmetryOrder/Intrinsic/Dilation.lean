import SymmetryOrder.Intrinsic.Leak
import Mathlib.Analysis.InnerProductSpace.StarOrder
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order

noncomputable section

open scoped InnerProductSpace

namespace SymmetryOrder.Intrinsic.Exchange

open Prediction Rate

/-!
# An arbitrary isometric dilation with resolved output arms

Z is the joint output Hilbert space. The arms resolve joint
vectors and are contractions. In a tensor product they are the
partial inner products along an orthonormal environment basis.
The amplitudes need neither a density matrix on the system nor
a countable enumeration.
-/

structure Dilation (I E Z : Type*) [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    [CompleteSpace E] [NormedAddCommGroup Z] [InnerProductSpace ℂ Z] [CompleteSpace Z] where
  V : E →L[ℂ] Z
  norm : ∀ x y, ⟪V x,V y⟫_ℂ = ⟪x,y⟫_ℂ
  system : Op E →⋆ₐ[ℂ] Op Z
  arm : I → Z →L[ℂ] E
  contract : ∀ i z, ‖arm i z‖ ≤ ‖z‖
  resolve : ∀ z w, (∀ i, arm i z = arm i w) → z = w
  acts : ∀ X z i, arm i (system X z) = X (arm i z)

namespace Dilation

variable {I E Z : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    [CompleteSpace E] [NormedAddCommGroup Z] [InnerProductSpace ℂ Z] [CompleteSpace Z]
    (P : Dilation I E Z)

def K (i : I) : Op E := (P.arm i).comp P.V

theorem length (x : E) : ‖P.V x‖ = ‖x‖ := by
  rw [← sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _),← square,← square,P.norm]

def view : Op E →+ Op E where
  toFun T := P.V.adjoint.comp ((P.system T).comp P.V)
  map_zero' := by ext; simp
  map_add' x y := by ext; simp

set_option maxHeartbeats 900000 in
theorem dual (T : Op E) (x y : E) :
    ⟪x,P.view T y⟫_ℂ = ⟪P.V x,P.system T (P.V y)⟫_ℂ :=
  ContinuousLinearMap.adjoint_inner_right P.V x (P.system T (P.V y))

theorem unit : P.view 1 = 1 := by
  apply ContinuousLinearMap.ext
  intro x
  apply ext_inner_left ℂ
  intro y
  rw [P.dual,map_one,ContinuousLinearMap.one_apply,P.norm,ContinuousLinearMap.one_apply]

theorem reflect (T : Op E) : star (P.view T) = P.view (star T) := by
  apply ContinuousLinearMap.ext
  intro x
  apply ext_inner_left ℂ
  intro y
  rw [move,P.dual,map_star,move,← inner_conj_symm (P.view T y) x,P.dual,inner_conj_symm]

theorem positive (p : State (Op E)) (D : E →L[ℂ] Z) :
    0 ≤ p.ev (D.adjoint.comp D) := by
  have m := (ContinuousLinearMap.nonneg_iff_isPositive _).mpr
    (ContinuousLinearMap.isPositive_adjoint_comp_self D)
  obtain ⟨a,h⟩ := CStarAlgebra.nonneg_iff_eq_star_mul_self.mp m
  rw [h]
  exact p.positive a

theorem product_eq (T : Op E) :
    P.view (star T*T) = ((P.system T).comp P.V).adjoint.comp ((P.system T).comp P.V) := by
  apply ContinuousLinearMap.ext
  intro x
  apply ext_inner_left ℂ
  intro y
  rw [P.dual,map_mul,map_star,product,ContinuousLinearMap.comp_apply,
    ContinuousLinearMap.adjoint_inner_right]
  rfl

def output (p : State (Op E)) : State (Op E) where
  ev := p.ev.comp P.view
  unit := by change p.ev (P.view 1) = 1; rw [P.unit,p.unit]
  positive x := by
    change 0 ≤ p.ev (P.view (star x*x))
    rw [product_eq]
    exact positive _ _

theorem squares (u : Ray E) (T : Op E) :
    (P.output (ray u)).ev (star T*T) = ‖P.system T (P.V u)‖^2 := by
  change (⟪(u:E),P.view (star T*T) u⟫_ℂ).re = _
  rw [P.dual,map_mul,map_star,product,square]

end Dilation
end SymmetryOrder.Intrinsic.Exchange
