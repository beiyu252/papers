import SymmetryOrder.Directional.Gains
import SymmetryOrder.Directional.Cofactor
import SymmetryOrder.Directional.Objectivity

noncomputable section

open Real

namespace SymmetryOrder.Intrinsic

open Directional.Axes

/-!
# A local null experiment with no surface sweep

A bank receives six sectional readings in a chosen orthonormal
frame. Its output before nulling is a scalar load. The three tests
use independent laboratory controls. No empirical time evolution
enters here.
-/

abbrev Bank := Six ℝ → ℝ

structure Tests (L : Bank) : Prop where
  bridge : ∀ x y, L (x+y) + L (x-y) = 2*L x + 2*L y
  flip : ∀ x y, (∀ i, x i*y i = 0) → L (x+y) = L (x-y)
  interchangeable : ∀ i j (u : ℝ), L (u • offset i) = L (u • offset j)
  reference : ∀ u : ℝ, L (fun _ => u) = u^2

theorem available : Tests square where
  bridge x y := by
    rw [square,square,square,square,← add_div,← Finset.sum_add_distrib]
    have eq (i : Fin 6) : (x+y) i^2+(x-y) i^2 = 2*x i^2+2*y i^2 := by
      simp only [Pi.add_apply,Pi.sub_apply]; ring
    simp_rw [eq]
    rw [Finset.sum_add_distrib,← Finset.mul_sum,← Finset.mul_sum]
    ring
  flip x y h := by
    unfold square
    congr 1
    apply Finset.sum_congr rfl
    intro i _
    simp only [Pi.add_apply,Pi.sub_apply]
    nlinarith only [h i]
  interchangeable i j u := by
    have e (a : Fin 6) : square (u • offset a) = u^2/6 := by
      unfold square
      simp [offset,ite_pow]
    rw [e,e]
  reference u := by rw [square,six]; ring

variable {L : Bank} (h : Tests L)
include h

theorem separated (x y : Six ℝ) (e : ∀ i, x i*y i = 0) : L (x+y) = L x + L y := by
  linarith only [h.bridge x y,h.flip x y e]

theorem wire_sum (x : Six ℝ) (s : Finset (Fin 6)) :
    L (∑ j ∈ s, x j • offset j) = ∑ j ∈ s, L (x j • offset j) := by
  induction s using Finset.induction_on with
  | empty =>
    simp only [Finset.sum_empty]
    exact (h.reference 0).trans (by norm_num)
  | @insert i s hi ih =>
    rw [Finset.sum_insert hi,Finset.sum_insert hi,separated h,ih]
    intro j
    by_cases e : i = j
    · subst j
      simp [Finset.sum_apply,offset,hi]
    simp [offset,e]

theorem independent_wires (x : Six ℝ) : L x = ∑ j, L (x j • offset j) := by
  have e : ∑ j, x j • offset j = x := by
    funext i
    simp [Finset.sum_apply,offset]
  exact (congrArg L e).symm.trans (wire_sum h x Finset.univ)

theorem wire (u : ℝ) (i : Fin 6) : L (u • offset i) = u^2/6 := by
  have e := independent_wires h (fun _ => u)
  rw [h.reference,Finset.sum_congr rfl (g := fun _ => L (u • offset i))
    (fun j _ => h.interchangeable j i u)] at e
  simp only [Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul] at e
  norm_num at e
  linarith only [e]

theorem unique : L = square := by
  funext x
  rw [independent_wires h x]
  simp_rw [wire h]
  rw [← Finset.sum_div,square]

end SymmetryOrder.Intrinsic
