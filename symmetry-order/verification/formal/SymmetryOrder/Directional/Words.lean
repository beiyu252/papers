import SymmetryOrder.Directional.Expansion

noncomputable section

open Filter Set Topology
open scoped Interval

namespace SymmetryOrder.Directional.Response

/-!
# Ordered words of a quadratic field equation

A derivative inserts one polynomial of degree at most two in place
of a letter. Order is preserved. No commutativity of the fields or
factorization of their correlations is used.
-/

variable {I A : Type*} [CStarAlgebra A]

def word (x : I → ℝ → A) (l : List I) (t : ℝ) :=
  (l.map fun i => x i t).prod

def terms (x : I → ℝ → A) (t : ℝ) (n : ℕ) (l : List I) : A :=
  if l.length ≤ n then word x l t else 0

theorem short {x : I → ℝ → A} {t : ℝ} (h : ∀ i, ‖x i t‖ ≤ 1) (l : List I) :
    ‖word x l t‖ ≤ 1 := by
  induction l with
  | nil =>
    change ‖(1:A)‖ ≤ 1
    have he := CStarRing.norm_star_mul_self (x := (1:A))
    rw [star_one,one_mul] at he
    nlinarith [sq_nonneg (‖(1:A)‖-1)]
  | cons i l ih =>
    change ‖x i t * word x l t‖ ≤ 1
    exact (norm_mul_le _ _).trans (mul_le_one₀ (h _) (norm_nonneg _) ih)

theorem evaluation {x : I → ℝ → A} {t : ℝ} {U : StarSubalgebra ℝ A}
    (h : ∀ i, x i t ∈ U) (n : ℕ) (l : List I) : terms x t n l ∈ U := by
  have e : word x l t ∈ U := by
    induction l with
    | nil => exact U.one_mem
    | cons i l ih => exact U.mul_mem (h i) ih
  unfold terms
  split
  · exact e
  · exact U.zero_mem

variable {x : I → ℝ → A} {t C : ℝ}

theorem append (l : List I) (q : List I) :
    ∃ p, terms x t 2 q * word x l t = terms x t (l.length+2) p := by
  by_cases h : q.length ≤ 2
  · refine ⟨q++l,?_⟩
    have he : (q++l).length ≤ l.length+2 := by rw [List.length_append]; omega
    simp only [terms,if_pos h,if_pos he,word,List.map_append,List.prod_append]
  · refine ⟨q++l,?_⟩
    have he : ¬ (q++l).length ≤ l.length+2 := by rw [List.length_append]; omega
    rw [terms,if_neg h,zero_mul,terms,if_neg he]

theorem prepend (i : I) (n : ℕ) (q : List I) :
    ∃ p, x i t * terms x t n q = terms x t (n+1) p := by
  refine ⟨i::q,?_⟩
  by_cases h : q.length ≤ n
  · have he : (i::q).length ≤ n+1 := by simpa
    rw [terms,if_pos h,terms,if_pos he]
    rfl
  · have he : ¬ (i::q).length ≤ n+1 := by simpa using h
    rw [terms,if_neg h,mul_zero,terms,if_neg he]

theorem product (ode : ∀ i, ∃ v : A, HasDerivAt (x i) v t ∧ Expansion (terms x t 2) C v)
    (l : List I) :
    ∃ v, HasDerivAt (word x l) v t ∧ Expansion (terms x t (l.length+1)) (l.length*C) v := by
  induction l with
  | nil =>
    exact ⟨0,hasDerivAt_const t (1:A),Expansion.zero _ (by simp)⟩
  | cons i l ih =>
    obtain ⟨u,hu,eu⟩ := ode i
    obtain ⟨v,hv,ev⟩ := ih
    have g₁ : Expansion (terms x t (l.length+2)) C (u * word x l t) :=
      eu.map (LinearMap.mulRight ℝ (word x l t)) (append l)
    have g₂ : Expansion (terms x t (l.length+2)) (l.length*C) (x i t * v) :=
      ev.map (LinearMap.mulLeft ℝ (x i t)) (prepend i _)
    refine ⟨_,hu.fun_mul hv,?_⟩
    rw [List.length_cons,Nat.cast_add,Nat.cast_one,show ((l.length:ℝ)+1)*C=C+l.length*C by ring]
    exact g₁.add g₂

theorem weaken {v : A} {k n : ℕ} (e : Expansion (terms x t k) C v)
    (hn : k ≤ n) : Expansion (terms x t n) C v := by
  obtain ⟨m,j,c,hc,hv⟩ := e
  let d := fun i => if (j i).length ≤ k then c i else 0
  refine ⟨m,j,d,?_,?_⟩
  · apply le_trans _ hc
    apply Finset.sum_le_sum
    intro i _
    by_cases h : (j i).length ≤ k
    · simp only [d,if_pos h,le_refl]
    · simp only [d,if_neg h,abs_zero,abs_nonneg]
  rw [hv]
  apply Finset.sum_congr rfl
  intro i _
  by_cases h : (j i).length ≤ k
  · rw [terms,if_pos h,terms,if_pos (h.trans hn)]
    simp [d,h]
  · rw [terms,if_neg h,smul_zero]
    simp [d,h]

end SymmetryOrder.Directional.Response
