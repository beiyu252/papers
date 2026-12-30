import Unified.LowerBound

/-! The cost of a nonadaptive test of a given family, as distinct
from iterated closure of that family under a single operation. -/
noncomputable section
namespace Unified.Settings
open Finset SymmetryOrderLaw

variable {I : Type} [Fintype I] [DecidableEq I] [Nonempty I]
variable {R : Finset ℝ} {Γ : Paths I}

def batch (Γ : Paths I) (R : Finset ℝ) : Paths I :=
  {η | ∃ ρ ∈ Γ, ∃ r ∈ R, testPath ρ r = η}

theorem batch_iff (b : Bool) :
    Conserved (batch Γ R) (Cuts.source b) ↔ ∀ ρ ∈ Γ, ∀ r ∈ R, fixed ρ (b,r) := by
  constructor
  · rintro c ρ m r h η e
    obtain rfl := Set.mem_singleton_iff.mp e
    exact c _ ⟨ρ,m,r,h,rfl⟩
  · rintro c η ⟨ρ,m,r,h,rfl⟩
    exact c ρ m r h _ (Set.mem_singleton _)

theorem iso_batch (b : Bool) (inside : ∀ r ∈ R, r ∈ Set.Ioc (0:ℝ) 1)
    (valid : admissible Γ) (iso : familyIso Γ) :
    Conserved (batch Γ R) (Cuts.source b) := by
  rintro η ⟨ρ,m,r,h,rfl⟩ s t _ _
  let X : Snapshot I := ⟨_,valid ρ m s⟩
  let Y : Snapshot I := ⟨_,valid ρ m t⟩
  have e := powers_of_multiplicity (levelsOf X) (levelsOf Y) (iso X Y ⟨ρ,m,s,t,rfl,rfl⟩)
  have a := mixed_readouts X.2 (inside _ h)
  have d := mixed_readouts Y.2 (inside _ h)
  cases b
  · apply a.2.trans
    apply Eq.trans _ d.2.symm
    have z := all_statistics e
      (fun x => (r*x+(1-r)*weight I) * Real.log (r*x+(1-r)*weight I))
    change SymmetryOrderLaw.deficit (dilute (levelsOf X) r) =
      SymmetryOrderLaw.deficit (dilute (levelsOf Y) r)
    rw [← bits_deficit,← bits_deficit]
    unfold bits dilute
    rw [z]
  · exact a.1.trans ((all_statistics e
      (fun x => atom (weight I) (1/2) (r*x+(1-r)*weight I))).trans d.1.symm)

theorem enough (b : Bool) (inside : ∀ r ∈ R, r ∈ Set.Ioc (0:ℝ) 1)
    (size : Fintype.card I ≤ R.card + 1) (valid : admissible Γ) :
    Conserved (batch Γ R) (Cuts.source b) ↔ familyIso Γ := by
  refine ⟨fun c => ?_,iso_batch b inside valid⟩
  obtain ⟨U,sub,card⟩ := exists_subset_card_eq (s:=R)
    (show Fintype.card I - 1 ≤ R.card by omega)
  have sz : U.card + 1 = Fintype.card I := by rw [card,Nat.sub_add_cancel Fintype.card_pos]
  rintro X Y ⟨ρ,m,s,t,e,f⟩
  have ok (r : ℝ) (h : r ∈ U) := inside r (sub h)
  have read (r : ℝ) (h : r ∈ U) :
      Cuts.source b _ (blend_state X.2 (ok r h)) =
      Cuts.source b _ (blend_state Y.2 (ok r h)) := by
    apply conserved_iff_pairs.mp c (depolarize X r (ok r h)) (depolarize Y r (ok r h))
    exact ⟨_,⟨ρ,m,r,sub h,rfl⟩,s,t,congrArg (fun A => blend A r) e,congrArg (fun A => blend A r) f⟩
  obtain ⟨p,q⟩ := mixed_tests X.2 Y.2 U sz ok
  cases b
  · exact q.mp read
  · exact p.mp read

theorem fixed_cost (I : Type) [Fintype I] [DecidableEq I] [Nonempty I]
    (b : Bool) (inside : ∀ r ∈ R, r ∈ Set.Ioc (0:ℝ) 1) :
    (∀ Γ : Paths I, admissible Γ → Conserved (batch Γ R) (Cuts.source b) →
      Conserved Γ (Cuts.source (!b))) ↔ Fintype.card I ≤ R.card + 1 := by
  constructor
  · intro h
    by_contra! few
    obtain ⟨ρ,v,_,f,n⟩ := few_settings b inside few
    apply n
    apply h {ρ}
    · rintro η m
      obtain rfl := Set.mem_singleton_iff.mp m
      exact v.1
    · apply (batch_iff b).mpr
      intro η m
      obtain rfl := Set.mem_singleton_iff.mp m
      exact f
  · intro size Γ v c
    have h := iso_conserves ((enough b inside size v).mp c)
    cases b
    · exact h.1
    · exact h.2

end Unified.Settings
