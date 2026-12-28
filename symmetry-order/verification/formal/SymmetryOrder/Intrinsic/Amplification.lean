import SymmetryOrder.Intrinsic.NormControl

noncomputable section

open Real

namespace SymmetryOrder.Intrinsic.Series

/-!
# A linear bound on perturbations through repeated square tests

Two successive inputs need not commute. Factoring a difference of
squares as one product would be invalid. Two multiplications, one
from each side, suffice.
-/

variable {A : Type*} [CStarAlgebra A] {L : ℝ}

theorem split_step (l : 0 < L) (a b x y : A) :
    (a+(1/(2*L)) • (x-a^2)) - (b+(1/(2*L)) • (y-b^2)) =
    (1/(2*L)) • (((L • (1:A)-a)*(a-b) + (a-b)*(L • (1:A)-b)) + (x-y)) := by
  have e : ((L • (1:A)-a)*(a-b) + (a-b)*(L • (1:A)-b)) + (x-y) =
      (2*L) • (a-b) + ((x-a^2)-(y-b^2)) := by
    rw [sub_mul,mul_sub (a-b) (L • (1:A)),smul_mul_assoc,one_mul,
      mul_smul_comm,mul_one,two_mul,add_smul]
    noncomm_ring
  rw [e,smul_add,smul_smul,one_div,inv_mul_cancel₀ (by positivity : 2*L ≠ 0),
    one_smul]
  simp only [smul_sub]
  abel

theorem tension (l : 0 < L) (a b x y : A)
    (p : ‖L • (1:A)-a‖ ≤ L) (q : ‖L • (1:A)-b‖ ≤ L) :
    ‖(a+(1/(2*L)) • (x-a^2)) - (b+(1/(2*L)) • (y-b^2))‖ ≤
      ‖a-b‖ + ‖x-y‖/(2*L) := by
  have h := (norm_mul_le (L • (1:A)-a) (a-b)).trans
    (mul_le_mul_of_nonneg_right p (norm_nonneg _))
  have j := (norm_mul_le (a-b) (L • (1:A)-b)).trans
    (mul_le_mul_of_nonneg_left q (norm_nonneg _))
  rw [split_step l,norm_smul,Real.norm_eq_abs,abs_of_pos (by positivity : 0 < 1/(2*L))]
  apply le_trans (mul_le_mul_of_nonneg_left
    ((norm_add_le _ _).trans (add_le_add ((norm_add_le _ _).trans (add_le_add h j))
      (le_refl ‖x-y‖))) (by positivity))
  exact le_of_eq (by field_simp; ring)

variable [po : PartialOrder A] [so : StarOrderedRing A] {x y : A}

theorem perturb (l : 0 < L) (a : 0 ≤ x) (b : ‖x‖ ≤ L^2)
    (c : 0 ≤ y) (d : ‖y‖ ≤ L^2) (n : ℕ) :
    ‖poly L x n - poly L y n‖ ≤ (n:ℝ)*(‖x-y‖/(2*L)) := by
  induction n with
  | zero =>
    change ‖(0:A) - 0‖ ≤ _
    simp
  | succ n ih =>
    obtain ⟨p,q⟩ := nonnegative a l b n
    obtain ⟨u,v⟩ := nonnegative c l d n
    rw [poly_step,poly_step,Nat.cast_add,Nat.cast_one,add_mul,one_mul]
    exact (tension l _ _ x y (remaining p l q) (remaining u l v)).trans (add_le_add ih le_rfl)

end SymmetryOrder.Intrinsic.Series
