import Unified.PaperBounds
import Unified.SliceBound

/-! Improved dimension bound in the uniform (unknown operator) case. -/
noncomputable section
namespace Unified.Paper

open Set Filter Topology Module Matrix SymmetryOrderLaw Contact Window
open scoped ComplexOrder ENNReal Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I] {L : End ℝ (Mat I)}
  {A : ℝ → Mat I} {J S : Set ℝ} {a b c : ℝ}

open Sampling FiniteTests Incidence MeasureTheory Metric

theorem T55_refined (I K : Type) [Fintype I] [DecidableEq I] [Nonempty I] [Fintype K]
    (size : sliceThreshold (Fintype.card I) < Fintype.card K) :
    ∀ᵐ t : K → ℝ, ∀ (L : End ℝ (Mat I)) (A : ℝ → Mat I) (J : Set ℝ) (c : ℝ),
      Solves L A J → (∀ j, t j ∈ J) → (∀ j, Reading (A (t j)) c) →
      ∃! B, Follows L B ∧ EqOn A B J ∧ (∀ s, Reading (B s) c) ∧ Rigid B := by
  haveI : Nonempty K := Fintype.card_pos_iff.mp ((Nat.zero_le _).trans_lt size)
  have h : ∀ᵐ t : K → ℝ, t ∉ Bad I K := by
    rw [ae_iff]
    simpa using (slice_generic (I := I) (J := K) size).1
  exact h.mono fun _ ok _ _ _ _ d i e => succeeds_on ok d i e

theorem T55_box (I K : Type) [Fintype I] [DecidableEq I] [Nonempty I] [Fintype K]
    (size : sliceThreshold (Fintype.card I) < Fintype.card K)
    {U : K → Set ℝ} (op : ∀ j, IsOpen (U j)) (ne : ∀ j, (U j).Nonempty) :
    ∃ t : K → ℝ, (∀ j, t j ∈ U j) ∧ t ∉ Bad I K :=
  prescribed (slice_generic size).2 op ne

end Unified.Paper
