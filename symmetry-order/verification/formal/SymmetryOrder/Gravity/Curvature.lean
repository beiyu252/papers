import SymmetryOrder.Gravity.Rotations

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Spatial

/-!
# Spatial Ricci contraction and the operator on oriented planes

In the convention used here R i j k l is the l-component of R(eᵢ,eⱼ)eₖ.
The algebraic curvature symmetries suffice for (17).
-/

def next (i : I) : I := i+1

lemma cyclic (i : I) : next (next (next i)) = i := by fin_cases i <;> rfl

lemma enumerate (f : I → ℝ) (i : I) :
    ∑ j, f j = f i + f (next i) + f (next (next i)) := by
  rw [Fin.sum_univ_three]
  fin_cases i
  · rfl
  · change f 0+f 1+f 2 = f 1+f 2+f 0
    ring
  · change f 0+f 1+f 2 = f 2+f 0+f 1
    ring

def plane (R : I → I → I → I → ℝ) : M :=
  Matrix.of fun i j => R (next i) (next (next i)) (next (next j)) (next j)

structure Curvature where
  R : I → I → I → I → ℝ
  skew : ∀ i j k l, R i j k l = -R j i k l
  exchange : ∀ i j k l, R i j k l = R k l i j

namespace Curvature

variable (C : Curvature)

def K := plane C.R
def ric : M := Matrix.of fun i j => ∑ k, C.R k i j k
def scalar := trace C.ric

lemma last (i j k l : I) : C.R i j k l = -C.R i j l k := by
  rw [C.exchange,C.skew,C.exchange l k]

lemma reverse (i j k l : I) : C.R i j k l = C.R j i l k := by
  rw [C.skew,C.last j i,neg_neg]

lemma zero (i j k : I) : C.R i i j k = 0 := by linarith only [C.skew i i j k]
lemma zero' (i j k : I) : C.R i j k k = 0 := by linarith only [C.last i j k k]

lemma symmetric (i j : I) : C.K i j = C.K j i := by
  simp only [K,plane,Matrix.of_apply]
  exact (C.exchange _ _ _ _).trans (C.reverse _ _ _ _)

lemma ric_symm (i j : I) : C.ric i j = C.ric j i := by
  simp only [ric,Matrix.of_apply]
  exact Finset.sum_congr rfl fun k _ => (C.exchange _ _ _ _).trans (C.reverse _ _ _ _)

lemma ric_d (i : I) : C.ric i i = trace C.K - C.K i i := by
  rw [ric,Matrix.of_apply,enumerate _ i,Matrix.trace,enumerate _ i]
  simp only [C.zero,K,plane,Matrix.diag_apply,Matrix.of_apply,cyclic]
  rw [C.reverse (next i) i i (next i)]
  ring

lemma ric_n (i : I) : C.ric i (next i) = -C.K i (next i) := by
  rw [ric,Matrix.of_apply,enumerate _ i,C.zero,C.zero',zero_add,zero_add]
  simp only [K,plane,Matrix.of_apply,cyclic]
  rw [C.exchange (next (next i)) i]
  exact C.last _ _ _ _

lemma ric_off {i j : I} (h : i ≠ j) : C.ric i j = -C.K i j := by
  have alt : ∀ i j : I, i ≠ j → j = next i ∨ i = next j := by decide
  rcases alt i j h with rfl|rfl
  · exact C.ric_n i
  · rw [C.ric_symm,C.symmetric,C.ric_n]

theorem scalar_formula : C.scalar = 2*trace C.K := by
  have e : trace C.ric = ∑ i, (trace C.K - C.K i i) := by
    rw [Matrix.trace]
    exact Finset.sum_congr rfl fun i _ => C.ric_d i
  rw [scalar,e,Finset.sum_sub_distrib,Finset.sum_const,Finset.card_univ,nsmul_eq_mul]
  change (Fintype.card (Fin 3) : ℝ) * trace C.K - trace C.K = _
  norm_num
  ring

theorem eq17 : C.K = (C.scalar/2) • (1:M) - C.ric ∧ trace C.K/3 = C.scalar/6 := by
  rw [C.scalar_formula]
  constructor
  · ext i j
    rw [Matrix.sub_apply,Matrix.smul_apply,smul_eq_mul]
    by_cases he : i = j
    · subst j
      rw [Matrix.one_apply_eq,C.ric_d]
      ring
    rw [Matrix.one_apply_ne he,C.ric_off he]
    ring
  · ring

end Curvature

end Spatial

end SymmetryOrder

end
