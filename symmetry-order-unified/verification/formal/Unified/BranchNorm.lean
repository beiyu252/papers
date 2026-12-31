import Mathlib.FieldTheory.Differential.Liouville
import Mathlib.RingTheory.Norm.Transitivity

/-!
A branch-independent identity for logarithmic derivatives. We use the finite
normal closure and the field norm. In particular we do not need to extend
a chosen logarithm to any remote branch, or assume a primitive single-valued.
-/
noncomputable section
namespace Unified.BranchNorm

open Differential IntermediateField Finset

variable {F L : Type} [Field F] [Field L] [CharZero F] [Algebra F L]
  [Differential F] [Differential L] [DifferentialAlgebra F L]
  [FiniteDimensional F L] {ι : Type} [Fintype ι]

theorem sum_branches [IsGalois F L] (y : L) :
    algebraMap F L (Differential.logDeriv (Algebra.norm F y)) =
      ∑ σ : L ≃ₐ[F] L, σ (Differential.logDeriv y) := by
  rw [← Differential.logDeriv_algebraMap, Algebra.norm_eq_prod_automorphisms]
  by_cases hy : y = 0
  · subst y
    simp
  rw [Differential.logDeriv_prod (L ≃ₐ[F] L) univ (fun σ => σ y) (by simp [hy])]
  exact sum_congr rfl fun σ _ => by simp [Differential.logDeriv, algEquiv_deriv']

theorem galois_descent [IsGalois F L] (a : F) (c : ι → F) (y : ι → L)
    (he : algebraMap F L a = ∑ i, algebraMap F L (c i) * Differential.logDeriv (y i)) :
    (Fintype.card (L ≃ₐ[F] L) : F) * a =
      ∑ i, c i * Differential.logDeriv (Algebra.norm F (y i)) := by
  apply (algebraMap F L).injective
  simp only [map_mul, map_sum, sum_branches, map_natCast, mul_sum]
  rw [sum_comm]
  calc
    _ = ∑ _σ : L ≃ₐ[F] L, algebraMap F L a := by simp
    _ = _ := by
      apply sum_congr rfl
      intro σ _
      simpa only [AlgEquiv.commutes, map_sum, map_mul] using congrArg σ he

theorem descent (a : F) (c : ι → F) (y : ι → L)
    (he : algebraMap F L a = ∑ i, algebraMap F L (c i) * Differential.logDeriv (y i)) :
    ∃ (n : ℕ) (u : ι → F), n ≠ 0 ∧ (n : F) * a = ∑ i, c i * Differential.logDeriv (u i) := by
  let N := normalClosure F L (AlgebraicClosure F)
  let φ : L →ₐ[F] N := (normalClosure.algHomEquiv F L (AlgebraicClosure F)).symm
    (IsAlgClosed.lift (M := AlgebraicClosure F) (R := F) (S := L))
  have h : algebraMap F N a = ∑ i, algebraMap F N (c i) * Differential.logDeriv (φ (y i)) := by
    simpa only [AlgHom.commutes, map_sum, map_mul, Differential.logDeriv, map_div₀,
      algHom_deriv' φ φ.injective] using congrArg φ he
  exact ⟨_, _, Fintype.card_ne_zero, galois_descent a c _ h⟩

end Unified.BranchNorm
