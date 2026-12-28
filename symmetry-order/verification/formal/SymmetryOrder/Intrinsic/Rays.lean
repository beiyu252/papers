import SymmetryOrder.Intrinsic.Kraus
import Mathlib.Analysis.CStarAlgebra.ContinuousLinearMap
import Mathlib.Analysis.InnerProductSpace.LinearMap

noncomputable section

open Finset
open scoped InnerProductSpace ComplexConjugate

namespace SymmetryOrder.Intrinsic.Exchange

open Prediction Rate

/-!
# Hilbert-space preparations and the unobserved output

Silence compares auxiliary density matrices on normalized inputs.
The entries are tested on coherent superpositions of output ports.
-/

variable {E I : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    [CompleteSpace E] [Fintype I]

abbrev Op (E : Type*) [NormedAddCommGroup E] [InnerProductSpace ℂ E] := E →L[ℂ] E
abbrev Ray (E : Type*) [NormedAddCommGroup E] := {x : E // ‖x‖ = 1}

omit [CompleteSpace E] in
theorem square (x : E) : (⟪x,x⟫_ℂ).re = ‖x‖^2 := by
  rw [inner_self_eq_norm_sq_to_K]
  norm_cast

omit [CompleteSpace E] in
theorem value (u : Ray E) : ⟪(u:E),(u:E)⟫_ℂ = 1 := by
  rw [inner_self_eq_norm_sq_to_K,u.property]
  norm_num

theorem move (T : Op E) (x y : E) : ⟪x,star T y⟫_ℂ = ⟪T x,y⟫_ℂ := by
  rw [ContinuousLinearMap.star_eq_adjoint,ContinuousLinearMap.adjoint_inner_right]

theorem product (T S : Op E) (x y : E) :
    ⟪x,(star T*S) y⟫_ℂ = ⟪T x,S y⟫_ℂ :=
  move T x (S y)

def ray (u : Ray E) : State (Op E) where
  ev := {
    toFun T := (⟪(u:E),T u⟫_ℂ).re
    map_zero' := by simp
    map_add' T S := by simp [inner_add_right] }
  unit := by
    change (⟪(u:E),(u:E)⟫_ℂ).re = 1
    rw [value,Complex.one_re]
  positive T := by
    change 0 ≤ (⟪(u:E),(star T*T) u⟫_ℂ).re
    rw [product,square]
    positivity

theorem ray_sq (u : Ray E) (T : Op E) :
    (ray u).ev (star T*T) = ‖T u‖^2 := by
  change (⟪(u:E),(star T*T) u⟫_ℂ).re = _
  rw [product,square]

omit [CompleteSpace E] in
theorem rescale (x : E) (h : x ≠ 0) : ∃ (u : Ray E) (r : ℂ), x = r • (u:E) := by
  have a := norm_ne_zero_iff.mpr h
  have b : (‖x‖:ℂ) ≠ 0 := by exact_mod_cast a
  refine ⟨⟨(‖x‖:ℂ)⁻¹ • x,?_⟩,(‖x‖:ℂ),(smul_inv_smul₀ b x).symm⟩
  rw [norm_smul,norm_inv,Complex.norm_real,Real.norm_eq_abs,abs_norm,inv_mul_cancel₀ a]

theorem scalar_iff (T S : Op E) (z : ℂ) :
    star T*S = z • (1:Op E) ↔
    ∀ x : E, ⟪T x,S x⟫_ℂ = z * ⟪x,x⟫_ℂ := by
  have h : ∀ A B : Op E, (∀ x, ⟪x,A x⟫_ℂ = ⟪x,B x⟫_ℂ) ↔ A = B := by
    intro A B
    constructor
    · intro e
      have l : A.toLinearMap = B.toLinearMap := by
        apply (ext_inner_map _ _).mp
        intro x
        change ⟪A x,x⟫_ℂ = ⟪B x,x⟫_ℂ
        rw [← inner_conj_symm,e,inner_conj_symm]
      exact ContinuousLinearMap.ext fun x => DFunLike.congr_fun l x
    rintro rfl x
    rfl
  rw [← h]
  simp only [product,ContinuousLinearMap.smul_apply,ContinuousLinearMap.one_apply,inner_smul_right]

namespace Packet

variable (P : Packet I (Op E))

def Silent : Prop := ∀ i j, ∃ z : ℂ, ∀ u : Ray E, ⟪P.K i u,P.K j u⟫_ℂ = z

theorem spread (h : P.Silent) (i j : I) :
    ∃ z : ℂ, star (P.K i)*P.K j = z • (1:Op E) := by
  obtain ⟨z,hz⟩ := h i j
  refine ⟨z,(scalar_iff _ _ _).mpr ?_⟩
  intro x
  by_cases e : x = 0
  · simp [e]
  obtain ⟨u,r,rfl⟩ := rescale x e
  rw [map_smul,map_smul,inner_smul_left,inner_smul_right,inner_smul_left,inner_smul_right,
    hz,value]
  ring

end Packet
end SymmetryOrder.Intrinsic.Exchange
