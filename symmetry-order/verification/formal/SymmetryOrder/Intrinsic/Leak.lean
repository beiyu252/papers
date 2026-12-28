import SymmetryOrder.Intrinsic.Separating

noncomputable section

open scoped InnerProductSpace ComplexConjugate
open Finset

namespace SymmetryOrder.Intrinsic.Exchange

open Prediction Rate

/-!
# A quantitative certificate of information loss

An auxiliary overlap between two orthogonal preparations gives an
upper bound on the optimized gain at the system output alone.
-/

variable {E I : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    [CompleteSpace E] [Fintype I]

theorem bound (x y : E) (a : ‖x‖ ≤ 1) (b : ‖y‖ ≤ 1) (T : selfAdjoint (Op E)) :
    2*‖⟪x,y⟫_ℂ‖^2 ≤ ‖(1-(T:Op E)) x‖^2 + ‖(1+(T:Op E)) y‖^2 := by
  have m : ⟪x,(T:Op E) y⟫_ℂ = ⟪(T:Op E) x,y⟫_ℂ := by
    simpa only [show star (T:Op E) = T from T.property] using move (T:Op E) x y
  have e : ⟪x,y⟫_ℂ+⟪x,y⟫_ℂ =
      ⟪(1-(T:Op E)) x,y⟫_ℂ+⟪x,(1+(T:Op E)) y⟫_ℂ := by
    simp only [ContinuousLinearMap.sub_apply,ContinuousLinearMap.add_apply,
      ContinuousLinearMap.one_apply,inner_sub_left,inner_add_right,m]
    abel
  have u := (norm_inner_le_norm (𝕜 := ℂ) ((1-(T:Op E)) x) y).trans
    (mul_le_of_le_one_right (norm_nonneg _) b)
  have v := (norm_inner_le_norm (𝕜 := ℂ) x ((1+(T:Op E)) y)).trans
    (mul_le_of_le_one_left (norm_nonneg _) a)
  have w := (norm_add_le _ _).trans (add_le_add u v)
  rw [← e,← two_smul ℝ,norm_smul,Real.norm_of_nonneg (by norm_num : (0:ℝ) ≤ 2)] at w
  nlinarith [sq_nonneg (‖(1-(T:Op E)) x‖-‖(1+(T:Op E)) y‖),
    pow_le_pow_left₀ (by positivity) w 2]

namespace Packet

variable (P : Packet I (Op E))

theorem squares (u : Ray E) (T : Op E) :
    (P.output (ray u)).ev (star T*T) = ∑ i, ‖T (P.K i u)‖^2 := by
  change (ray u).ev (P.view (star T*T)) = _
  rw [P.read,map_sum]
  apply sum_congr rfl
  intro i _
  have h := ray_sq u (T*P.K i)
  rw [star_mul] at h
  simpa only [mul_assoc] using h

theorem branch (u : Ray E) (T : Op E) (i : I) :
    ‖T (P.K i u)‖^2 ≤ (P.output (ray u)).ev (star T*T) := by
  rw [P.squares]
  exact single_le_sum (f := fun j => ‖T (P.K j u)‖^2) (fun _ _ => sq_nonneg _) (mem_univ i)

theorem small (u : Ray E) (i : I) : ‖P.K i u‖ ≤ 1 := by
  have h := P.branch u 1 i
  rw [star_one,mul_one,State.unit,ContinuousLinearMap.one_apply] at h
  nlinarith

theorem penalty (u v : Ray E) (i j : I) :
    (observe (P.output (ray u)) (P.output (ray v))).I ≤
      (1-‖⟪P.K i u,P.K j v⟫_ℂ‖^2)/2 := by
  change (State.trial (P.output (ray u)) (P.output (ray v))).total / 2 ≤ _
  apply div_le_div_of_nonneg_right _ (by norm_num : (0:ℝ) ≤ 2)
  apply Trial.sym_le
  intro T _
  have h := (bound _ _ (P.small u i) (P.small v j) T).trans
    (add_le_add (P.branch u _ i) (P.branch v _ j))
  linarith only [h,risk (P.output (ray u)) (P.output (ray v)) T]

end Packet
end SymmetryOrder.Intrinsic.Exchange
