import Unified.GaussianKernel
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.LinearAlgebra.Finsupp.LinearCombination

/-! Algebraic coherent vectors and translations. The pre-inner product may
be degenerate. The completion will automatically identify null vectors. -/
noncomputable section
namespace Unified.Coherent
open Slab ComplexConjugate Finsupp

abbrev Formal (I : Type*) := Phase I →₀ ℂ

variable {I : Type*} (d : I → ℝ)

def pair (d : I → ℝ) (p q : Formal I) : ℂ :=
  p.sum fun x a => q.sum fun y b => conj a * b * kernel d x y

theorem hermitian (p q : Formal I) : conj (pair d q p) = pair d p q := by
  simp only [pair,Finsupp.sum,map_sum,map_mul,starRingEnd_apply,star_star]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun x _ => Finset.sum_congr rfl fun y _ => ?_
  change q y * conj (p x) * conj (kernel d y x) = _
  rw [conjugate,mul_comm (q y)]
  rfl

theorem left_add (p q z : Formal I) : pair d (p+q) z = pair d p z + pair d q z := by
  unfold pair
  apply Finsupp.sum_add_index'
  · simp
  · intro i a b
    simp [Finsupp.sum,add_mul,Finset.sum_add_distrib]

theorem right_add (p q z : Formal I) : pair d p (q+z) = pair d p q + pair d p z := by
  rw [← hermitian,left_add,map_add,hermitian,hermitian]

theorem left_scale (c : ℂ) (p q : Formal I) :
    pair d (c • p) q = conj c * pair d p q := by
  unfold pair
  rw [Finsupp.sum_smul_index (by simp)]
  simp only [Finsupp.sum,map_mul,mul_assoc,Finset.mul_sum]

theorem right_scale (c : ℂ) (p q : Formal I) : pair d p (c • q) = c * pair d p q := by
  rw [← hermitian,left_scale,map_mul,hermitian,starRingEnd_apply,starRingEnd_apply,star_star]

theorem ket_pair (x y : Phase I) (a b : ℂ) :
    pair d (single x a) (single y b) = conj a*b*kernel d x y := by
  rw [pair,sum_single_index (by simp),sum_single_index (by simp)]

def core (hd : ∀ i, 0 < d i) : PreInnerProductSpace.Core ℂ (Formal I) where
  inner := pair d
  conj_inner_symm := hermitian d
  re_inner_nonneg p := positive d hd p.support p
  add_left := left_add d
  smul_left p q c := left_scale d c p q

def shift (u : Phase I) : Formal I →ₗ[ℂ] Formal I :=
  linearCombination ℂ (fun x => single (u+x) (twist u x))

theorem shift_single (u x : Phase I) (c : ℂ) :
    shift u (single x c) = single (u+x) (c*twist u x) := by
  rw [shift,linearCombination_single,smul_single,smul_eq_mul]

theorem isometry (u : Phase I) (p q : Formal I) :
    pair d (shift u p) (shift u q) = pair d p q := by
  induction p using Finsupp.induction_linear with
  | zero => simp [pair]
  | add x y a b => rw [map_add,left_add,left_add,a,b]
  | single x a =>
    induction q using Finsupp.induction_linear with
    | zero => simp [pair]
    | add z w g h => rw [map_add,right_add,right_add,g,h]
    | single y b =>
      rw [shift_single,shift_single,ket_pair,ket_pair,map_mul,← covariance d u x y]
      ring

end Unified.Coherent
