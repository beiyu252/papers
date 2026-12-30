import Unified.Realize

/-! Sharp lower bound for either implication. The fractions need not
include the undiluted state. Empty test lists are allowed. -/
noncomputable section
namespace Unified.Settings
open Finset SymmetryOrderLaw

variable {I : Type} [Fintype I] [DecidableEq I] [Nonempty I]
variable {R : Finset ℝ}

theorem fixed_one (ρ : ℝ → Mat I) (b : Bool) :
    fixed ρ (b,1) ↔ Conserved {ρ} (Cuts.source b) := by
  have h : testPath ρ 1 = ρ := by ext t : 1; simp [testPath,blend]
  change Conserved {testPath ρ 1} (Cuts.source b) ↔ _
  rw [h]

theorem few_nonempty (b : Bool) (inside : ∀ r ∈ R, r ∈ Set.Ioc (0:ℝ) 1)
    (few : R.card + 1 < Fintype.card I) (ne : R.Nonempty) :
    ∃ ρ : ℝ → Mat I, regularPath ρ ∧ isDiagonal ρ ∧
      (∀ r ∈ R, fixed ρ (b,r)) ∧ ¬Conserved {ρ} (Cuts.source (!b)) := by
  let k : Label := (!b,1)
  let U : Finset Label := R.image (fun r => (b,r))
  let T := insert k U
  have m : k ∈ T := mem_insert_self _ _
  have inc (r) (hr : r ∈ R) : (b,r) ∈ T :=
    mem_insert_of_mem (mem_image_of_mem (fun x => (b,x)) hr)
  have sz : T.card + 1 ≤ Fintype.card I := by
    have h : U.card ≤ R.card := card_image_le
    have g : T.card ≤ U.card+1 := card_insert_le _ _
    omega
  have all (l) (hl : l ∈ T) : valid l := by
    rcases mem_insert.mp hl with rfl|h
    · exact ⟨zero_lt_one,le_rfl⟩
    obtain ⟨r,hr,rfl⟩ := mem_image.mp h
    exact inside _ hr
  have log : ∃ l ∈ T, l.1 = false := by
    obtain ⟨r,hr⟩ := ne
    cases e : b
    · exact ⟨_,inc r hr,e⟩
    · exact ⟨k,m,by simp [k,e]⟩
  obtain ⟨ρ,h,d,fix⟩ := selective_matrix (I:=I) sz all log m
  refine ⟨ρ,h,d,fun r hr => (fix _ (inc r hr)).mpr ?_,fun c => ?_⟩
  · simp [k]
  · exact (fix k m).mp ((fixed_one _ _).mpr c) rfl

theorem few_settings (b : Bool) (inside : ∀ r ∈ R, r ∈ Set.Ioc (0:ℝ) 1)
    (few : R.card + 1 < Fintype.card I) :
    ∃ ρ : ℝ → Mat I, regularPath ρ ∧ isDiagonal ρ ∧
      (∀ r ∈ R, fixed ρ (b,r)) ∧ ¬Conserved {ρ} (Cuts.source (!b)) := by
  rcases eq_empty_or_nonempty R with rfl|h
  · rw [card_empty] at few
    by_cases low : Fintype.card I ≤ 2
    · let T : Finset Label := {(false,1)}
      have size : T.card + 1 ≤ Fintype.card I := by simp [T]; omega
      have ok : ∀ l ∈ T, valid l := by simp [T,valid]
      have mem : (false,1) ∈ T := mem_singleton_self _
      obtain ⟨ρ,h,d,fix⟩ := selective_matrix (I:=I) size ok ⟨_,mem,rfl⟩ mem
      have no : ¬Conserved {ρ} entropyRead :=
        fun c => (fix _ mem).mp ((fixed_one _ false).mpr c) rfl
      refine ⟨ρ,h,d,by simp,?_⟩
      cases b
      · exact fun c => no ((small_family (Γ:={ρ}) low).2.mpr
          ((small_family (Γ:={ρ}) low).1.mp c))
      · exact no
    · obtain ⟨ρ,h,d,_,n⟩ := few_nonempty (I:=I) (R:={1}) b (by simp)
        (by simp; omega) (singleton_nonempty _)
      exact ⟨ρ,h,d,by simp,n⟩
  · exact few_nonempty b inside few h

end Unified.Settings
