import Unified.HarmonicPolynomial
import Unified.ObservationFailure

/-! A counterexample on any prescribed finite set of times, and on
any set having finitely many clock phases. -/
noncomputable section
namespace Unified.Sampling

open Set Filter Topology Matrix SymmetryOrderLaw Contact
open scoped ComplexOrder Matrix.Norms.Operator

variable {N : Type}

open Polynomial

def roots (T : Finset ℂ) : ℂ[X] := ∏ w ∈ T, (X - C w)

theorem roots_test (T : Finset ℂ) (z : ℂ) : (roots T).eval z = 0 ↔ z ∈ T := by
  simp only [roots,eval_prod,eval_sub,eval_X,eval_C,Finset.prod_eq_zero_iff,sub_eq_zero]
  exact ⟨fun ⟨w,hw,e⟩ => e.symm ▸ hw,fun h => ⟨z,h,rfl⟩⟩

theorem degree_count (T : Finset ℂ) : ((roots T)^2).natDegree = 2*T.card := by
  rw [natDegree_pow,roots,natDegree_prod_of_monic T _ (fun w _ => monic_X_sub_C _)]
  simp only [natDegree_X_sub_C,Finset.sum_const,smul_eq_mul,mul_one]

abbrev Example (m : ℕ) := Space (Fin (2*m+1))

theorem dimension_count (m : ℕ) : Fintype.card (Example m) = 4*m+4 := by
  simp only [Example,Space,Fintype.card_sum,Fintype.card_option,Fintype.card_fin]
  omega

theorem phases_counter {S : Set ℝ} {T : Finset ℂ}
    (inc : ∀ s ∈ S, unit s ∈ T) {b : ℝ} (hb : unit b ∈ T) :
    Witness (Example T.card) S := by
  obtain ⟨_,⟨t,rfl⟩,ht⟩ := unit_infinite.exists_notMem_finite T.finite_toSet
  let p := roots T
  have hz := zero_jet ((roots_test T _).mpr hb)
  have hn : observe (p^2) (clock _ t) ≠ 0 := by
    rw [observe_eq,eval_pow]
    exact div_ne_zero (pow_ne_zero 2 (mt (roots_test T _).mp ht))
      (Complex.ofReal_ne_zero.mpr (normalizer_pos _).ne')
  have h := witness (S := S) (clock_deriv _) (clock_norm _) (observe_bound (p^2))
    (fun s hs => zero_jet ((roots_test T _).mpr (inc s hs))) hz.1 hn
  change Witness (Space (Fin (((roots T)^2).natDegree+1))) S at h
  rw [degree_count] at h
  exact h

theorem finite_counter {S : Set ℝ} (hs : S.Finite) (hne : S.Nonempty) :
    ∃ m : ℕ, m ≤ S.ncard ∧ Witness (Example m) S := by
  obtain ⟨s,h⟩ := hne
  let T := (hs.image unit).toFinset
  have inc : ∀ u ∈ S, unit u ∈ T :=
    fun u hu => (hs.image unit).mem_toFinset.mpr ⟨u,hu,rfl⟩
  refine ⟨T.card,?_,phases_counter inc (inc s h)⟩
  rw [← Set.ncard_coe_finset,show (↑T : Set ℂ) = unit '' S from (hs.image unit).coe_toFinset]
  exact Set.ncard_image_le (hs := hs)

theorem empty_counter : Witness (Example 1) ∅ := by
  have h := phases_counter (S := ∅) (T := {unit 0}) (fun _ ht => ht.elim)
    (b := 0) (Finset.mem_singleton_self _)
  simpa using h

end Unified.Sampling
