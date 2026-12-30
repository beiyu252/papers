import SymmetryOrder.Quantum.Polar
import Mathlib.LinearAlgebra.Matrix.Kronecker

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Kraus

/-! # Amplification by an arbitrary finite auxiliary system -/

variable {ι α β : Type*}

def block (X : Mat (ι × β)) (a b : β) : Mat ι :=
  Matrix.of fun i j => X (i,a) (j,b)

def amplify (E : Mat ι → Mat ι) (X : Mat (ι × β)) : Mat (ι × β) :=
  Matrix.of fun ia jb => E (block X ia.2 jb.2) ia.1 jb.1

def fiber (x : ι × β → ℂ) (b : β) (i : ι) := x (i,b)

variable (β) [DecidableEq β]

def extend (A : Mat ι) : Mat (ι × β) := Matrix.kronecker A (1 : Mat β)

lemma extend_apply (A : Mat ι) (i j : ι) (a b : β) :
    extend β A (i,a) (j,b) = if a = b then A i j else 0 := by
  simp [extend,Matrix.kronecker,Matrix.one_apply]

lemma extend_sub (A B : Mat ι) : extend β (A-B) = extend β A - extend β B := by
  ext ⟨i,a⟩ ⟨j,b⟩
  by_cases h : a = b <;> simp [extend_apply,h]

lemma extend_adj (A : Mat ι) : (extend β A)ᴴ = extend β Aᴴ := by
  simp only [extend,Matrix.kronecker,conjTranspose_kronecker,conjTranspose_one]

variable [Fintype ι] [Fintype β] [Fintype α]

lemma extend_mul (A B : Mat ι) : extend β A * extend β B = extend β (A*B) := by
  simp only [extend,Matrix.kronecker,← mul_kronecker_mul,Matrix.one_mul]

lemma extend_act (A : Mat ι) (x : ι × β → ℂ) (a : β) :
    fiber (extend β A *ᵥ x) a = A *ᵥ fiber x a := by
  funext i
  simp [fiber,Matrix.mulVec,dotProduct,Fintype.sum_prod_type,extend_apply,ite_mul]

omit [DecidableEq β] in
lemma length_fibers (x : ι × β → ℂ) :
    lengthSq x = ∑ b, lengthSq (fiber x b) := by
  unfold lengthSq fiber
  rw [Fintype.sum_prod_type,Finset.sum_comm]

lemma extend_bound {A : Mat ι} {r : ℝ} (hr : 0 ≤ r) (ha : bounds A r) :
    bounds (extend β A) r := by
  apply bound_of_sq hr
  intro x
  rw [length_fibers,length_fibers β x,Finset.mul_sum]
  refine Finset.sum_le_sum fun b _ => ?_
  rw [extend_act]
  have h := pow_le_pow_left₀ (len_nonneg _) (ha (fiber x b)) 2
  rwa [mul_pow,len_sq,len_sq] at h

lemma block_mul_left (A : Mat ι) (X : Mat (ι × β)) (a b : β) :
    block (extend β A * X) a b = A * block X a b := by
  ext i j
  simp [block,Matrix.mul_apply,Fintype.sum_prod_type,extend_apply,ite_mul]

lemma block_mul_right (A : Mat ι) (X : Mat (ι × β)) (a b : β) :
    block (X * extend β A) a b = block X a b * A := by
  ext i j
  simp [block,Matrix.mul_apply,Fintype.sum_prod_type,extend_apply,mul_ite]

lemma amplify_rotate (U : Mat ι) (X : Mat (ι × β)) :
    amplify (rotate U) X = rotate (extend β U) X := by
  ext ⟨i,a⟩ ⟨j,b⟩
  change (U*block X a b*Uᴴ) i j = block (extend β U * X * (extend β U)ᴴ) a b i j
  rw [extend_adj,block_mul_right,block_mul_left]

theorem amplify_channel (K : α → Mat ι) (X : Mat (ι × β)) :
    amplify (channel K) X = channel (fun a => extend β (K a)) X := by
  ext ⟨i,a⟩ ⟨j,b⟩
  simp only [amplify,Matrix.of_apply,channel,Matrix.sum_apply]
  refine Finset.sum_congr rfl fun k _ => ?_
  change _ = block (extend β (K k)*X*(extend β (K k))ᴴ) a b i j
  rw [extend_adj,block_mul_right,block_mul_left]

variable [DecidableEq ι]

omit [Fintype ι] [Fintype β] in
lemma extend_one : extend β (1 : Mat ι) = 1 := one_kronecker_one

lemma extend_unit {U : Mat ι} (hu : Uᴴ*U = 1) : (extend β U)ᴴ*extend β U = 1 := by
  rw [extend_adj,extend_mul,hu,extend_one]

lemma extend_tp {K : α → Mat ι} (tp : TP K) : TP (fun a => extend β (K a)) := by
  unfold TP at *
  simp only [extend_adj,extend_mul]
  rw [← extend_one β (ι := ι),← tp]
  ext ⟨i,a⟩ ⟨j,b⟩
  by_cases h : a = b <;> simp [Matrix.sum_apply,extend_apply,h]

end Kraus

end SymmetryOrder

end
