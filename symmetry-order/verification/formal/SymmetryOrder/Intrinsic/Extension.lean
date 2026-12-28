import SymmetryOrder.Intrinsic.Rays
import Mathlib.Analysis.Normed.Operator.Completeness

noncomputable section

open Set Topology
open scoped InnerProductSpace

namespace SymmetryOrder.Intrinsic.Exchange.Span

/-!
# Extending an estimator from the span of output vectors

First factor through the range. Complete it and extend the estimator
by continuity, then take zero on the orthogonal complement. This
construction is independent of any countability assumption.
-/

variable {U E : Type*} [AddCommGroup U] [Module ℂ U]
    [NormedAddCommGroup E] [InnerProductSpace ℂ E]

theorem factor (F G : U →ₗ[ℂ] E) (C : ℝ) (h : ∀ u, ‖G u‖ ≤ C*‖F u‖) :
    ∃ T : (LinearMap.range F) →L[ℂ] E, ∀ u, T ((LinearMap.rangeRestrict F) u) = G u := by
  have e (u v : U) (a : F u = F v) : G u = G v := by
    have b := h (u-v)
    rw [map_sub,map_sub,a,sub_self,norm_zero,mul_zero] at b
    exact sub_eq_zero.mp (norm_le_zero_iff.mp b)
  have surj (x : (LinearMap.range F)) : ∃ u, F u = x := x.property
  choose j hj using surj
  let k : (LinearMap.range F) →ₗ[ℂ] E := {
    toFun x := G (j x)
    map_add' x y := by rw [← map_add]; apply e; rw [hj,map_add,hj,hj]; rfl
    map_smul' r x := by
      change G (j (r • x)) = r • G (j x)
      rw [← map_smul]
      apply e
      rw [hj,map_smul,hj]
      rfl }
  have b (x : (LinearMap.range F)) : ‖k x‖ ≤ C*‖x‖ := (h (j x)).trans_eq (by rw [hj]; rfl)
  exact ⟨k.mkContinuous C b,fun u => e (j _) u (hj _)⟩

variable (S : Submodule ℂ E)

def embed : S →L[ℂ] S.topologicalClosure :=
  S.subtypeL.codRestrict _ (fun v => S.le_topologicalClosure v.property)

theorem dense : DenseRange (embed S) := by
  intro x
  rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image]
  have e : Subtype.val '' range (embed S) = (S : Set E) := by
    ext y
    constructor
    · rintro ⟨_,⟨z,rfl⟩,rfl⟩
      exact z.property
    exact fun h => ⟨_,⟨⟨y,h⟩,rfl⟩,rfl⟩
  change (x:E) ∈ closure (Subtype.val '' range (embed S))
  rw [e]
  exact x.property

theorem isometry : Isometry (embed S) := by
  exact fun _ _ => rfl

variable [CompleteSpace E]

theorem extend (T : S →L[ℂ] E)
    (s : ∀ u v : S, ⟪T u,(v:E)⟫_ℂ = ⟪(u:E),T v⟫_ℂ)
    (r : ∀ u : S, T u ∈ S) :
    ∃ Y : selfAdjoint (Op E), ∀ v : S, (Y:Op E) v = T v := by
  let C := S.topologicalClosure
  haveI : IsClosed (C : Set E) := S.isClosed_topologicalClosure
  let J := embed S
  let A := T.extend J (dense S) (isometry S).isUniformInducing
  have a (v : S) : A (J v) = T v := T.extend_eq _ _ _ _
  let B : Op E := A.comp C.orthogonalProjection
  have m (v : S) : B v = T v := by
    change A (C.orthogonalProjection (J v : E)) = T v
    rw [Submodule.orthogonalProjection_mem_subspace_eq_self,a]
  have z (v : S) : star B v = T v := by
    apply ext_inner_left ℂ
    intro w
    rw [move]
    have e (x : C) : ⟪A x,(v:E)⟫_ℂ = ⟪(x:E),T v⟫_ℂ := by
      apply (dense S).induction_on (p := fun x => ⟪A x,(v:E)⟫_ℂ = ⟪(x:E),T v⟫_ℂ) x
      · exact isClosed_eq (by fun_prop) (by fun_prop)
      intro u
      change ⟪A (J u),(v:E)⟫_ℂ = _
      rw [a]
      exact s u v
    refine (e (C.orthogonalProjection w)).trans ?_
    let y : C := ⟨T v,S.le_topologicalClosure (r v)⟩
    exact C.inner_orthogonalProjection_eq_of_mem_right y w
  refine ⟨⟨(1/2:ℝ) • (B+star B),?_⟩,?_⟩
  · change star _ = _
    simp [star_add,add_comm]
  intro v
  change ((1/2:ℝ) • (B+star B)) v = _
  rw [ContinuousLinearMap.smul_apply,ContinuousLinearMap.add_apply,m,z,← two_smul ℝ,
    smul_smul,one_div,inv_mul_cancel₀ (by norm_num : (2:ℝ) ≠ 0),one_smul]

end SymmetryOrder.Intrinsic.Exchange.Span
