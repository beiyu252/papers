import Unified.PaperSampling

/-! Lower bounds, the remaining sample-count gap, and what
happens without boundedness of the time set. -/
noncomputable section
namespace Unified.Paper

open Set Filter Topology Module Matrix SymmetryOrderLaw Contact Window
open scoped ComplexOrder ENNReal Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I] {L : End ℝ (Mat I)}
  {A : ℝ → Mat I} {J S : Set ℝ} {a b c : ℝ}

open Sampling FiniteTests Incidence MeasureTheory Metric

theorem T57 (I : Type) [Fintype I] [DecidableEq I] [Nonempty I]
    (hd : 2 ≤ Fintype.card I) :
    ∃ L : End ℝ (Mat I), ∀ m : ℕ, 0 < m → m ≤ Fintype.card I * (Fintype.card I - 1) →
      BadFor L (Fin m) = univ :=
  Lower.lower I hd

theorem T58 [Nonempty I] (hd : 2 ≤ Fintype.card I) (K : Type)
    [Fintype K] [Nonempty K] (t : K → ℝ)
    (few : 2 * Fintype.card K ≤ Fintype.card I * (Fintype.card I - 1)) :
    Witness I (range t) := by
  obtain ⟨x,y,ne⟩ := Fintype.exists_pair_of_one_lt_card hd
  apply Lower.joint_fail ne
  rw [sq]
  rw [Nat.mul_sub,mul_one] at few
  have h : Fintype.card I ≤ Fintype.card I * Fintype.card I :=
    Nat.le_mul_of_pos_right _ (by omega)
  omega

theorem T59 [Nonempty I] (hd : 2 ≤ Fintype.card I) :
    ∃ m, Adequate I m ∧ Fintype.card I * (Fintype.card I - 1) + 1 ≤ m ∧
      m ≤ Fintype.card I ^ 2 + 1 ∧ ∀ k, Adequate I k → m ≤ k :=
  bracket hd

theorem T60 {U : ℕ → Set ℝ} (op : ∀ j, IsOpen (U j)) (ne : ∀ j, (U j).Nonempty) :
    (∃ x : ℕ → ℝ, (∀ j, x j ∈ U j) ∧ DecidesEntropy (range x)) ∧
      ∃ S : Set ℝ, DecidesEntropy S ∧ ¬ Accumulates S ∧ ¬ Bornology.IsBounded S := by
  obtain ⟨S,h,no⟩ := sparse
  exact ⟨select_in op ne,S,h,no,fun b => no (bounded_samples b ((exact_bounded b).1.mp h))⟩

end Unified.Paper
