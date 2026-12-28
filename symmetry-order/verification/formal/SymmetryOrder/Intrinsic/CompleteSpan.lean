import SymmetryOrder.Intrinsic.SpanBound
import SymmetryOrder.Intrinsic.Extension

noncomputable section

open scoped InnerProductSpace

namespace SymmetryOrder.Intrinsic.Exchange.Span

/-!
# One estimator for an arbitrary family of branches

The finite-sum norm estimate passes to the closed subspace. No
enumeration or summation rule for the output family is used.
-/

variable {I E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    [CompleteSpace E] (K : I → Op E) (h : Silent K)

omit [CompleteSpace E] in
theorem stable (X : Op E) (u : I →₀ E) :
    mix K X u ∈ LinearMap.range (mix K 1) := by
  induction u using Finsupp.induction_linear with
  | zero => rw [map_zero]; exact Submodule.zero_mem _
  | add _ _ a b => rw [map_add]; exact Submodule.add_mem _ a b
  | single i x =>
    refine ⟨Finsupp.single i (X x),?_⟩
    rw [single,single,ContinuousLinearMap.one_apply]

include h

theorem implement (x : selfAdjoint (Op E)) :
    ∃ y : selfAdjoint (Op E), ∀ i u, (y:Op E) (K i u) = K i ((x:Op E) u) := by
  let F := mix K 1
  let G := mix K (x:Op E)
  obtain ⟨T,a⟩ := factor F G ‖(x:Op E)‖ (bound K h x)
  have s (u v : (LinearMap.range F)) : ⟪T u,(v:E)⟫_ℂ = ⟪(u:E),T v⟫_ℂ := by
    obtain ⟨j,rfl⟩ : ∃ j, (LinearMap.rangeRestrict F) j = u := by
      obtain ⟨j,hj⟩ := u.property
      exact ⟨j,Subtype.ext hj⟩
    obtain ⟨k,rfl⟩ : ∃ k, (LinearMap.rangeRestrict F) k = v := by
      obtain ⟨k,hk⟩ := v.property
      exact ⟨k,Subtype.ext hk⟩
    rw [a,a]
    change ⟪mix K (x:Op E) j,mix K 1 k⟫_ℂ = _
    rw [pair K h,show star (x:Op E) = x from x.property,mul_one]
    rfl
  have r (u : (LinearMap.range F)) : T u ∈ (LinearMap.range F) := by
    obtain ⟨j,hj⟩ := u.property
    rw [show u = (LinearMap.rangeRestrict F) j from (Subtype.ext hj).symm,a]
    exact stable K x _
  obtain ⟨y,b⟩ := extend _ T s r
  refine ⟨y,fun i u => ?_⟩
  have e := (b ((LinearMap.rangeRestrict F) (Finsupp.single i u))).trans (a _)
  change (y:Op E) (mix K 1 (Finsupp.single i u)) =
    mix K (x:Op E) (Finsupp.single i u) at e
  rwa [single,single,ContinuousLinearMap.one_apply] at e

end SymmetryOrder.Intrinsic.Exchange.Span
