import Unified.PolynomialTests
import Mathlib.RingTheory.Polynomial.Basic

/-! A finite selection independent of the unknown parameters. A
single time may contribute arbitrarily many polynomial equations. -/
noncomputable section
namespace Unified.FiniteTests

open Set SymmetryOrderLaw Matrix Contact Module
open scoped Matrix.Norms.Operator

variable {D : Type} [AddCommGroup D] [Module ℝ D] [FiniteDimensional ℝ D]
  {F : Type} [AddCommGroup F] [Module ℝ F] [FiniteDimensional ℝ F]

theorem select {K U : Type} (p : K → U → RingOf D) :
    ∃ T : Set K, T.Finite ∧ ∀ x : D,
      (∀ t ∈ T, ∀ j, atPoint x (p t j) = 0) → ∀ t j, atPoint x (p t j) = 0 := by
  let R := RingOf D
  let S := range (fun z : K × U => p z.1 z.2)
  obtain ⟨Q,sub,eq⟩ := (Submodule.fg_span_iff_fg_span_finset_subset (R := R) S).mp
    (IsNoetherian.noetherian _)
  have pre (q : ↥Q) : ∃ z : K × U, p z.1 z.2 = q.val := sub q.property
  choose z hz using pre
  let T := range (fun q => (z q).1)
  refine ⟨T,finite_range _,?_⟩
  intro x h t j
  have le : Ideal.span S ≤ RingHom.ker (atPoint x) := by
    change Submodule.span R S ≤ _
    rw [eq]
    apply Ideal.span_le.mpr
    intro q hq
    let a : ↥Q := ⟨q,hq⟩
    change atPoint x a.val = 0
    rw [← hz a]
    exact h (z a).1 ⟨a,rfl⟩ _
  exact RingHom.mem_ker.mp (le (Ideal.subset_span (show p t j ∈ S from ⟨(t,j),rfl⟩)))

theorem compress {K U : Type} {f : K → U → D → ℂ}
    (hf : ∀ t j, Poly (f t j)) :
    ∃ T : Set K, T.Finite ∧ ∀ x : D, (∀ t ∈ T, ∀ j, f t j x = 0) →
      ∀ t j, f t j x = 0 := by
  unfold Poly at hf
  choose p hp using hf
  obtain ⟨T,ht,h⟩ := select p
  refine ⟨T,ht,fun x he t j => ?_⟩
  rw [← hp]
  exact h x (fun v hv i => (hp v i x).trans (he v hv i)) t j

end Unified.FiniteTests
