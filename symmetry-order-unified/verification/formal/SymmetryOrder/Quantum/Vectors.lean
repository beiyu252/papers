import SymmetryOrder.Quantum.Gram

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Kraus

/-! # Euclidean vectors, operator estimates and the trace-preserving identity -/

open Probe
variable {ι α : Type*} [Fintype ι] [Fintype α]

def lengthSq (x : ι → ℂ) := ∑ i, Complex.normSq (x i)
def len (x : ι → ℂ) := Real.sqrt (lengthSq x)
def bounds (A : Mat ι) (b : ℝ) := ∀ x, len (A *ᵥ x) ≤ b * len x
def test (Y : Mat ι) := ∀ x y, ‖star x ⬝ᵥ Y *ᵥ y‖ ≤ len x * len y

lemma length_nonneg (x : ι → ℂ) : 0 ≤ lengthSq x :=
  Finset.sum_nonneg (fun _ _ => Complex.normSq_nonneg _)

lemma len_nonneg (x : ι → ℂ) : 0 ≤ len x := Real.sqrt_nonneg _
lemma len_sq (x : ι → ℂ) : len x ^ 2 = lengthSq x := Real.sq_sqrt (length_nonneg _)

lemma dot_self (x : ι → ℂ) : star x ⬝ᵥ x = (lengthSq x : ℂ) := by
  simp only [dotProduct,Pi.star_apply,Complex.star_def,mul_comm (conj _) _,Complex.mul_conj,lengthSq,
    Complex.ofReal_sum]

lemma dual_cs (x y : ι → ℂ) : ‖star x ⬝ᵥ y‖ ≤ len x * len y := by
  unfold dotProduct
  refine (norm_sum_le _ _).trans ?_
  simp only [norm_mul,Pi.star_apply,Complex.star_def,Complex.norm_conj]
  simpa only [len,lengthSq,Complex.normSq_eq_norm_sq] using
    Real.sum_mul_le_sqrt_mul_sqrt Finset.univ (fun i => ‖x i‖) (fun i => ‖y i‖)

theorem test_iff (Y : Mat ι) : test Y ↔ bounds Y 1 := by
  constructor
  · intro h x
    rw [one_mul]
    have hh := h (Y *ᵥ x) x
    rw [dot_self,Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg (length_nonneg _),
      ← len_sq] at hh
    nlinarith [len_nonneg x]
  · intro h x y
    exact (dual_cs _ _).trans (mul_le_mul_of_nonneg_left
      ((h y).trans_eq (one_mul _)) (len_nonneg x))

lemma adjoint_vec (A : Mat ι) (x y : ι → ℂ) :
    star x ⬝ᵥ Aᴴ *ᵥ y = star (A *ᵥ x) ⬝ᵥ y := by
  rw [star_mulVec,dotProduct_mulVec]

lemma length_gram (A : Mat ι) (x : ι → ℂ) :
    (lengthSq (A *ᵥ x) : ℂ) = star x ⬝ᵥ (Aᴴ * A) *ᵥ x := by
  rw [← mulVec_mulVec,adjoint_vec,dot_self]

lemma bound_of_sq {A : Mat ι} {b : ℝ} (hb : 0 ≤ b)
    (hh : ∀ x, lengthSq (A *ᵥ x) ≤ b^2 * lengthSq x) : bounds A b := by
  intro x
  apply (sq_le_sq₀ (len_nonneg _) (mul_nonneg hb (len_nonneg _))).mp
  rw [mul_pow,len_sq,len_sq]
  exact hh x

lemma hs_bound (A : Mat ι) : bounds A (Real.sqrt (size A)) := by
  apply bound_of_sq (Real.sqrt_nonneg _)
  intro x
  rw [Real.sq_sqrt (size_nonneg _),entries,lengthSq,Finset.sum_mul]
  refine Finset.sum_le_sum fun i _ => ?_
  have h := dual_cs (star (fun j => A i j)) x
  rw [star_star] at h
  have hh := pow_le_pow_left₀ (norm_nonneg _) h 2
  rw [mul_pow,len_sq,len_sq,← Complex.normSq_eq_norm_sq] at hh
  simpa only [lengthSq,Pi.star_apply,Complex.star_def,Complex.normSq_conj] using hh

variable [DecidableEq ι]

lemma len_unit {A : Mat ι} (ha : Aᴴ*A = 1) (x : ι → ℂ) : len (A *ᵥ x) = len x := by
  have he := length_gram A x
  rw [ha,one_mulVec,dot_self] at he
  exact congrArg Real.sqrt (Complex.ofReal_injective he)

lemma bound_unit {A : Mat ι} (ha : Aᴴ*A = 1) : bounds A 1 := by
  intro x
  rw [len_unit ha,one_mul]

lemma bound_diag {d : ι → ℝ} {b : ℝ} (hb : 0 ≤ b) (hd : ∀ i, |d i| ≤ b) :
    bounds (diag d) b := by
  apply bound_of_sq hb
  intro x
  rw [lengthSq,lengthSq,Finset.mul_sum]
  refine Finset.sum_le_sum fun i _ => ?_
  rw [diag,mulVec_diagonal,Complex.normSq_mul,Complex.normSq_ofReal,← sq]
  have ht := pow_le_pow_left₀ (abs_nonneg _) (hd i) 2
  rw [sq_abs] at ht
  exact mul_le_mul_of_nonneg_right ht (Complex.normSq_nonneg _)

theorem tp_length {K : α → Mat ι} (tp : TP K) (x : ι → ℂ) :
    ∑ a, lengthSq (K a *ᵥ x) = lengthSq x := by
  apply Complex.ofReal_injective
  unfold TP at tp
  simp only [Complex.ofReal_sum,length_gram,← dotProduct_sum,← Matrix.sum_mulVec,tp,
    one_mulVec,dot_self]

lemma tp_bound {K : α → Mat ι} (tp : TP K) (a : α) : bounds (K a) 1 := by
  apply bound_of_sq zero_le_one
  intro x
  rw [one_pow,one_mul,← tp_length tp x]
  exact Finset.single_le_sum (f := fun i => lengthSq (K i *ᵥ x))
    (fun _ _ => length_nonneg _) (Finset.mem_univ a)

end Kraus

end SymmetryOrder

end
