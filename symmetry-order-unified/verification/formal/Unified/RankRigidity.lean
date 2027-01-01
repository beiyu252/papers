import Unified.TranslateCriterion
import Unified.WindowEquivalence

/-! Finite observations in a window with unspecified hidden
dimension. Only the output is asserted to have a unique extension. -/
noncomputable section
namespace Unified.Realization

open Set Filter Topology Module MeasureTheory
open scoped Interval

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {A : ℝ → E} {U H J : Set ℝ} {a b t : ℝ}

open SymmetryOrderLaw Contact
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] {B C : ℝ → Mat I} {l r c d : ℝ}

open Window

variable [DecidableEq I] {S : Set ℝ}

theorem from_samples (hj : J.OrdConnected) (ne : J.Nontrivial) (h : LocalRank B J)
    (inc : S ⊆ J) (hs : Accumulates S) (hit : ∀ t ∈ S, Reading (B t) c) :
    ∃! C, Model C ∧ EqOn B C J ∧ (∀ t, Reading (C t) c) ∧ Rigid C := by
  obtain ⟨C,⟨m,e⟩,u⟩ := (criterion hj ne).mp h
  refine ⟨C,⟨m,e,m.rigid hs ?_⟩,fun D d => u D ⟨d.1,d.2.1⟩⟩
  exact fun t ht => by rw [← e (inc ht)]; exact hit t ht

theorem equivalence [Nonempty I] (hj : J.OrdConnected) (ne : J.Nontrivial)
    (h : LocalRank B J) (v : ∀ t ∈ J, State (B t)) :
    (EOn B J v ↔ IsoOn B J v) ∧ (EOn B J v → POn B J v) := by
  have imp : EOn B J v → IsoOn B J v := by
    intro u
    obtain ⟨a,ha⟩ := ne.nonempty
    obtain ⟨C,⟨_,e,_,r⟩,_⟩ := from_samples hj ne h (Subset.refl _)
      (interval_samples hj ne) (c := entropyRead _ (v a ha)) (fun t ht => ⟨v t ht,u t ht a ha⟩)
    exact iso_of_extension v e r
  exact ⟨⟨imp,fun s => (readings v s).1⟩,fun u => (readings v (imp u)).2⟩

theorem finite_hits (hj : J.OrdConnected) (ne : J.Nontrivial)
    (h : LocalRank B J) (v : ∀ t ∈ J, State (B t)) (no : ¬ IsoOn B J v)
    (bd : Bornology.IsBounded J) (c : ℝ) : (J ∩ Fiber B c).Finite := by
  by_contra inf
  obtain ⟨C,⟨_,e,_,r⟩,_⟩ := from_samples hj ne h inter_subset_left
    (bounded_samples (bd.subset inter_subset_left) inf) (c := c) (fun _ ht => ht.2)
  exact no (iso_of_extension v e r)

end Unified.Realization
