import Unified.PaperDynamics
import Unified.WindowCertificate
import Unified.SparseSchedule

/-! Quantifiers over dimensions, time sets, generators and
initial values in the finite sampling results. -/
noncomputable section
namespace Unified.Paper

open Set Filter Topology Module Matrix SymmetryOrderLaw Contact Window
open scoped ComplexOrder ENNReal Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I] {L : End ℝ (Mat I)}
  {A : ℝ → Mat I} {J S : Set ℝ} {a b c : ℝ}

open Sampling FiniteTests Incidence MeasureTheory Metric

theorem T51 (h : Bornology.IsBounded S) :
    (DecidesEntropy S ↔ S.Infinite) ∧ (DecidesDrift S ↔ S.Infinite) ∧
    (DecidesTogether S ↔ S.Infinite) :=
  exact_bounded h

theorem T52 (h : S.Finite) (ne : S.Nonempty) :
    ∃ m, m ≤ S.ncard ∧ Witness (Sampling.Example m) S ∧
      Fintype.card (Sampling.Example m) ≤ 4*S.ncard + 4 := by
  obtain ⟨m,l,w⟩ := finite_counter h ne
  exact ⟨m,l,w,by rw [dimension_count];omega⟩

theorem T53 (I : Type) [Fintype I] [DecidableEq I] :
    (∀ L : End ℝ (Mat I), ∀ S : Set ℝ, Accumulates S → ∀ b ∈ S,
      ∃ T : Set ℝ, T.Finite ∧ T ⊆ S ∧ b ∈ T ∧ Certificate L b T) ∧
    ∃ m : ℕ, ∀ a δ : ℝ, 0 < δ → ∀ L : End ℝ (Mat I),
      Certificate L a (prefixSet a δ m) :=
  ⟨fun L _ h _ b => known L h b,prefix_bound I⟩

theorem T54 {P V : Type} [NormedAddCommGroup P] [NormedSpace ℝ P]
    [NormedAddCommGroup V] [NormedSpace ℝ V] [FiniteDimensional ℝ P] [FiniteDimensional ℝ V]
    {f : P × V → ℝ} {s : Set (P × V)} (h : Isolated f s) :
    dimH s ≤ finrank ℝ P :=
  h.dimension

theorem T55 (I K : Type) [Fintype I] [DecidableEq I] [Nonempty I] [Fintype K]
    (hd : 2 ≤ Fintype.card I) (size : Fintype.card I ^ 4 < Fintype.card K) :
    ∀ᵐ t : K → ℝ, ∀ (L : End ℝ (Mat I)) (A : ℝ → Mat I) (J : Set ℝ) (c : ℝ),
      Solves L A J → (∀ j, t j ∈ J) → (∀ j, Reading (A (t j)) c) →
      ∃! B, Follows L B ∧ EqOn A B J ∧ (∀ s, Reading (B s) c) ∧ Rigid B := by
  haveI : Nonempty K := Fintype.card_pos_iff.mp ((Nat.zero_le _).trans_lt size)
  have h : ∀ᵐ t : K → ℝ, t ∉ Bad I K := by
    rw [ae_iff]
    simpa using (uniform_generic (I := I) (J := K) (by rwa [threshold_eq hd])).1
  exact h.mono fun _ ok _ _ _ _ d i e => succeeds_on ok d i e

theorem T56 [Nonempty I] (L : End ℝ (Mat I)) (K : Type) [Fintype K]
    (size : Fintype.card I ^ 2 < Fintype.card K) :
    ∀ᵐ t : K → ℝ, ∀ (A : ℝ → Mat I) (J : Set ℝ) (c : ℝ),
      Solves L A J → (∀ j, t j ∈ J) → (∀ j, Reading (A (t j)) c) →
      ∃! B, Follows L B ∧ EqOn A B J ∧ (∀ s, Reading (B s) c) ∧ Rigid B := by
  haveI : Nonempty K := Fintype.card_pos_iff.mp ((Nat.zero_le _).trans_lt size)
  have h : ∀ᵐ t : K → ℝ, t ∉ BadFor L K := by
    rw [ae_iff]
    simpa using (fixed_generic L size).1
  exact h.mono fun _ ok _ _ _ d i e => fixed_window ok d i e

end Unified.Paper
