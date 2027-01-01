import Unified.ReadingPropagation

/-! Finitely many power sums suffice even with repeated or zero
eigenvalues. A convenient bound is twice the list length. -/
noncomputable section
namespace Unified.Incidence

open Polynomial Finset

theorem interpolate (s : Finset ℝ) (f : ℝ → ℝ) :
    ∃ p : ℝ[X], p.natDegree ≤ s.card ∧ ∀ z ∈ s, p.eval z = f z := by
  classical
  induction s using Finset.induction_on generalizing f with
  | empty => exact ⟨0,by simp⟩
  | @insert a s ha ih =>
    obtain ⟨p,d,h⟩ := ih (fun z => (f z - f a) / (z - a))
    refine ⟨C (f a) + p * (X - C a),?_,?_⟩
    · rw [card_insert_of_notMem ha]
      apply natDegree_add_le_of_degree_le
      · simp
      · exact (natDegree_mul_le).trans
          (add_le_add d (natDegree_X_sub_C _).le)
    · intro z hz
      rcases mem_insert.mp hz with rfl|hz'
      · simp
      · have ne : z ≠ a := fun e => ha (e ▸ hz')
        rw [eval_add,eval_C,eval_mul,eval_sub,eval_X,eval_C,h z hz',
          div_mul_cancel₀ _ (sub_ne_zero.mpr ne)]
        ring

variable {I : Type} [Fintype I]

theorem bounded_polynomial {x y : I → ℝ} {D : ℕ}
    (h : ∀ n : ℕ, n ≤ D → ∑ i, x i ^ n = ∑ i, y i ^ n)
    {p : ℝ[X]} (d : p.natDegree ≤ D) :
    ∑ i, p.eval (x i) = ∑ i, p.eval (y i) := by
  simp only [eval_eq_sum_range]
  rw [sum_comm,sum_comm (s := univ) (t := range (p.natDegree + 1))]
  exact sum_congr rfl fun n hn => by
    rw [← mul_sum,← mul_sum,h n ((Nat.le_of_lt_succ (mem_range.mp hn)).trans d)]

theorem finite_powers {x y : I → ℝ}
    (h : ∀ n : ℕ, n ≤ 2 * Fintype.card I → ∑ i, x i ^ n = ∑ i, y i ^ n)
    (n : ℕ) : ∑ i, x i ^ n = ∑ i, y i ^ n := by
  classical
  obtain ⟨p,d,e⟩ := interpolate (univ.image x ∪ univ.image y) (fun t => t^n)
  have upper : p.natDegree ≤ 2 * Fintype.card I := by
    rw [two_mul,← Finset.card_univ]
    exact d.trans ((card_union_le _ _).trans (add_le_add card_image_le card_image_le))
  exact (sum_congr rfl fun i hi => (e (x i)
    (mem_union_left _ (mem_image_of_mem x hi))).symm).trans
    ((bounded_polynomial h upper).trans (sum_congr rfl fun i hi =>
      e (y i) (mem_union_right _ (mem_image_of_mem y hi))))

end Unified.Incidence
