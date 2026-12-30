import Unified.Cost

/-! A lower bound with arbitrary allocations of the two kinds of readings.
An omitted entropy label can always witness failure for a short list. -/
noncomputable section
namespace Unified.Settings
open Finset SymmetryOrderLaw
open scoped ComplexOrder Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I] [Nonempty I]
variable {T : Finset Label} {k : Label}

theorem omitted_label (few : T.card+2 ≤ Fintype.card I)
    (ok : ∀ l ∈ T, valid l) (vk : valid k) (out : k ∉ T)
    (log : k.1 = false ∨ ∃ l ∈ T, l.1 = false) :
    ∃ ρ : ℝ → Mat I, regularPath ρ ∧ isDiagonal ρ ∧
      (∀ l ∈ T, fixed ρ l) ∧ ¬fixed ρ k ∧ ¬familyIso {ρ} := by
  have sz : (insert k T).card+1 ≤ Fintype.card I := by
    rw [card_insert_of_notMem out]
    omega
  have all (l) (m : l ∈ insert k T) : valid l := by
    rcases mem_insert.mp m with rfl|m
    · exact vk
    · exact ok l m
  have m := mem_insert_self k T
  have entropy : ∃ l ∈ insert k T, l.1 = false := by
    rcases log with h|⟨l,h,u⟩
    · exact ⟨k,m,h⟩
    · exact ⟨l,mem_insert_of_mem h,u⟩
  obtain ⟨ρ,g,d,c⟩ := selective_matrix (I:=I) sz all entropy m
  have n : ¬fixed ρ k := fun v => (c _ m).mp v rfl
  refine ⟨ρ,g,d,fun l h => (c _ (mem_insert_of_mem h)).mpr (fun e => out (e ▸ h)),n,fun iso => n ?_⟩
  · have a : admissible {ρ} := by
      intro γ v
      rw [Set.mem_singleton_iff.mp v]
      exact g.1
    have h : ∀ x ∈ ({k.2} : Finset ℝ), x ∈ Set.Ioc (0:ℝ) 1 := by
      simpa only [mem_singleton,forall_eq] using vk
    exact (batch_iff k.1).mp (iso_batch k.1 h a iso) _ (Set.mem_singleton _)
      k.2 (mem_singleton_self _)

theorem short_list (few : T.card+2 ≤ Fintype.card I) (ok : ∀ l ∈ T, valid l) :
    ∃ ρ : ℝ → Mat I, regularPath ρ ∧ isDiagonal ρ ∧
      (∀ l ∈ T, fixed ρ l) ∧ ¬familyIso {ρ} := by
  obtain ⟨x,hx,no⟩ := (Set.Ioo_infinite (show (0:ℝ)<1 by norm_num)).exists_notMem_finset
    (T.image Prod.snd)
  have out : (false,x) ∉ T := fun h => no (mem_image_of_mem Prod.snd h)
  obtain ⟨ρ,g,d,c,_,n⟩ := omitted_label (k:=(false,x)) few ok ⟨hx.1,hx.2.le⟩ out (Or.inl rfl)
  exact ⟨ρ,g,d,c,n⟩

def detects (I : Type) [Fintype I] [DecidableEq I] [Nonempty I] (T : Finset Label) : Prop :=
  ∀ ρ : ℝ → Mat I, (∀ s, State (ρ s)) → Continuous ρ →
    (∀ l ∈ T, fixed ρ l) → familyIso {ρ}

theorem optimal_list (I : Type) [Fintype I] [DecidableEq I] [Nonempty I] (n : ℕ) :
    (∃ T : Finset Label, T.card ≤ n ∧ (∀ l ∈ T, valid l) ∧ detects I T) ↔
    Fintype.card I ≤ n+1 := by
  constructor
  · rintro ⟨T,h,ok,det⟩
    by_contra! small
    obtain ⟨ρ,g,_,c,bad⟩ := short_list (I:=I) (T:=T) (by omega) ok
    exact bad (det ρ g.1 g.2.2.1.continuous c)
  · intro big
    obtain ⟨R,size,inside⟩ := sampling_grid I
    let T : Finset Label := R.image (fun r => (true,r))
    have sz : T.card ≤ R.card := card_image_le
    refine ⟨T,by omega,?_,?_⟩
    · intro l m
      obtain ⟨r,h,rfl⟩ := mem_image.mp m
      exact inside r h
    · intro ρ v _ c
      have a : admissible {ρ} := by
        intro γ m
        rw [Set.mem_singleton_iff.mp m]
        exact v
      apply (enough true inside size.ge a).mp
      rw [batch_iff]
      intro γ m r hr
      rw [Set.mem_singleton_iff.mp m]
      exact c _ (mem_image_of_mem (fun r => (true,r)) hr)

end Unified.Settings
