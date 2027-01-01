import Unified.AlgebraicSlots
import Mathlib.RingTheory.MvPolynomial.Symmetric.NewtonIdentities

/-! Apply Newton's identities over a characteristic-zero field.
Only the first d power sums will be needed in the spectral test. -/
noncomputable section
namespace Unified.SpectralTest

open Finset Polynomial

variable {F K : Type} [Field F] [Field K] [Algebra F K] {I : Type} [Fintype I]
  {x y : I → K}

theorem newton (x : I → K) (k : ℕ) :
    (k : K) * elementary x k = (-1) ^ (k+1) *
      ∑ a ∈ antidiagonal k with a.1 < k, (-1)^a.1 * elementary x a.1 * ∑ i, x i ^ a.2 := by
  have h := congrArg (MvPolynomial.aeval (R := K) x) (MvPolynomial.mul_esymm_eq_sum I K k)
  simpa only [map_mul,map_natCast,map_pow,map_neg,map_one,map_sum,
    MvPolynomial.aeval_esymm_eq_multiset_esymm,MvPolynomial.psum,MvPolynomial.aeval_X,
    elementary] using h

theorem es_zero (x : I → K) : elementary x 0 = 1 := by
  have h := MvPolynomial.aeval_esymm_eq_multiset_esymm I K 0 x
  rw [MvPolynomial.esymm_zero,map_one] at h
  exact h.symm

theorem newton_root [CharZero K]
    (h : ∀ k : ℕ, 1 ≤ k → k ≤ Fintype.card I → IsAlgebraic F (∑ i, x i ^ k))
    (i : I) : IsAlgebraic F (x i) := by
  apply algebraic_slots _ i
  let B := algebraicClosure F K
  intro k
  induction k using Nat.strong_induction_on with
  | h k ih =>
    intro le
    by_cases z : k = 0
    · rw [z,es_zero]
      exact B.one_mem
    have kn : (k : K) ≠ 0 := Nat.cast_ne_zero.mpr z
    have v : (k : K) * elementary x k ∈ B := by
      rw [newton]
      apply B.mul_mem (pow_mem (B.neg_mem B.one_mem) _)
      apply B.sum_mem
      intro a ha
      obtain ⟨u,lt⟩ := mem_filter.mp ha
      have e := mem_antidiagonal.mp u
      exact B.mul_mem (B.mul_mem (pow_mem (B.neg_mem B.one_mem) _) (ih _ lt (by omega)))
        (mem_algebraicClosure_iff.mpr (h _ (by omega) (by omega)))
    have w := B.div_mem v (B.natCast_mem k)
    rwa [mul_div_cancel_left₀ _ kn] at w

end Unified.SpectralTest
