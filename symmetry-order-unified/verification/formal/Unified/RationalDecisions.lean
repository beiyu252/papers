import Unified.SpectralKernel
import Mathlib.Algebra.Polynomial.Roots

/-! For a prescribed finite list of prior tests, the decisions are rational
functions of the likelihood ratio with a specified common denominator. -/
noncomputable section
namespace Unified.PriorObstruction
open Set Polynomial
open scoped Polynomial

variable {I : Type*}

def line (t : ℝ) : ℝ[X] := C t * X + C (1-t)
def poleProduct (K : Finset ℝ) := ∏ t ∈ K, line t

theorem degree_line (t : ℝ) : (line t).natDegree ≤ 1 := by
  apply (natDegree_add_le _ _).trans
  exact max_le ((natDegree_C_mul_le _ _).trans_eq natDegree_X) (by simp)

theorem degree_product (K : Finset ℝ) : (poleProduct K).natDegree ≤ K.card := by
  apply (natDegree_prod_le K line).trans
  simpa using Finset.sum_le_sum (s := K) (fun t _ => degree_line t)

theorem line_at (t x : ℝ) : (line t).eval x = t*x+(1-t) := by simp [line]

def decisions (a : I → ℝ) (K : Finset ℝ) : Submodule ℝ (I → ℝ) where
  carrier := {z | ∃ P : ℝ[X], P.natDegree ≤ K.card ∧
    ∀ i, P.eval (a i) = z i * (poleProduct K).eval (a i)}
  zero_mem' := ⟨0,by simp,by simp⟩
  add_mem' := by
    rintro z w ⟨P,hP,e⟩ ⟨Q,hQ,g⟩
    exact ⟨P+Q,(natDegree_add_le _ _).trans (max_le hP hQ),fun i => by
      rw [eval_add,e,g,Pi.add_apply,add_mul]⟩
  smul_mem' := by
    rintro c z ⟨P,hP,e⟩
    exact ⟨C c * P,(natDegree_C_mul_le _ _).trans hP,fun i => by
      rw [eval_mul,eval_C,e,Pi.smul_apply,smul_eq_mul,mul_assoc]⟩

theorem unit (a : I → ℝ) (K : Finset ℝ) : 1 ∈ decisions a K :=
  ⟨poleProduct K,degree_product K,fun _ => by simp⟩

def score (a : I → ℝ) (t : ℝ) (i : I) := t*a i/(t*a i+(1-t))

theorem listed {a : I → ℝ} (pos : ∀ i, 0 < a i) {K : Finset ℝ}
    {t : ℝ} (ht : t ∈ Ioo (0:ℝ) 1) (mem : t ∈ K) : score a t ∈ decisions a K := by
  classical
  refine ⟨(C t * X)*poleProduct (K.erase t),?_,fun i => ?_⟩
  · apply natDegree_mul_le.trans
    have h := degree_product (K.erase t)
    have g := (natDegree_C_mul_le t (X : ℝ[X])).trans_eq natDegree_X
    rw [Finset.card_erase_of_mem mem] at h
    have hp := Finset.card_pos.mpr ⟨t,mem⟩
    omega
  · have d := add_pos (mul_pos ht.1 (pos i)) (sub_pos.mpr ht.2)
    have e : poleProduct K = poleProduct (K.erase t) * line t :=
      (Finset.prod_erase_mul K line mem).symm
    rw [eval_mul,eval_mul,eval_C,eval_X,e,eval_mul,line_at,score,← mul_assoc,
      mul_right_comm (t*a i / _),div_mul_cancel₀ _ d.ne']

theorem only_listed [Fintype I] {a : I → ℝ} (pos : ∀ i, 0 < a i)
    (inj : Function.Injective a) {K : Finset ℝ} (size : K.card+1 < Fintype.card I)
    {t : ℝ} (ht : t ∈ Ioo (0:ℝ) 1) (mem : score a t ∈ decisions a K) : t ∈ K := by
  obtain ⟨P,hP,e⟩ := mem
  have eq : P * line t - (C t * X)*poleProduct K = 0 := by
    apply eq_zero_of_natDegree_lt_card_of_eval_eq_zero _ inj
    · intro i
      have d := add_pos (mul_pos ht.1 (pos i)) (sub_pos.mpr ht.2)
      rw [eval_sub,eval_mul,e,line_at,eval_mul,eval_mul,eval_C,eval_X,score,
        mul_right_comm (t*a i / _),div_mul_cancel₀ _ d.ne',sub_self]
    · apply lt_of_le_of_lt _ size
      exact (natDegree_sub_le _ _).trans (max_le
        (natDegree_mul_le.trans (Nat.add_le_add hP (degree_line t)))
        (natDegree_mul_le.trans ((Nat.add_le_add
          ((natDegree_C_mul_le _ _).trans_eq natDegree_X) (degree_product K)).trans_eq
            (Nat.add_comm _ _))))
  let x := -(1-t)/t
  have root : t*x+(1-t) = 0 := by
    rw [show t*x = -(1-t) from mul_div_cancel₀ _ ht.1.ne']
    ring
  have hn : t*x ≠ 0 := by linarith [ht.2]
  have h := congrArg (Polynomial.eval x) eq
  rw [eval_sub,eval_mul,line_at,root,mul_zero,eval_mul,eval_mul,eval_C,eval_X,eval_zero,
    zero_sub,neg_eq_zero,mul_eq_zero] at h
  have r := h.resolve_left hn
  rw [poleProduct,eval_prod,Finset.prod_eq_zero_iff] at r
  obtain ⟨b,hb,hx⟩ := r
  rw [line_at] at hx
  have p : b = t := by
    have z : (b-t)*(x-1) = 0 := by linarith
    exact sub_eq_zero.mp ((mul_eq_zero.mp z).resolve_right (by
      intro g; rw [sub_eq_zero.mp g] at root; linarith))
  exact p ▸ hb

end Unified.PriorObstruction
