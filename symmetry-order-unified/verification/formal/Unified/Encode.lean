import Unified.Labels

/-! Encoding a finite list of distinct measurements. The entropy
reading at the largest entropy fraction supplies the first log. -/
noncomputable section
namespace Unified.Settings
open Finset
open scoped ContDiff

variable {T : Finset Label} {m : Label}

def firstLog (T : Finset Label) (m : Label) : Prop :=
  m ∈ T ∧ m.1 = false ∧ ∀ l ∈ T, l.1 = false → l.2 ≤ m.2

theorem first_exists (h : ∃ l ∈ T, l.1 = false) : ∃ m, firstLog T m := by
  obtain ⟨l,hl,v⟩ := h
  obtain ⟨m,hm,e⟩ := exists_max_image (T.filter fun k => k.1 = false) Prod.snd
    ⟨l,mem_filter.mpr ⟨hl,v⟩⟩
  exact ⟨m,(mem_filter.mp hm).1,(mem_filter.mp hm).2,fun k hk a =>
    e k (mem_filter.mpr ⟨hk,a⟩)⟩

def axis (T : Finset Label) (m l : Label) : Axes ↥(T.erase m) :=
  if h : l ∈ T.erase m then index ⟨l,h⟩ else none

theorem axis_ne (T : Finset Label) (m l : Label) : axis T m l ≠ some none := by
  unfold axis
  split <;> simp [index]

theorem axis_inj {k l : Label} (hk : k ∈ T) (hl : l ∈ T)
    (e : axis T m k = axis T m l) : k = l := by
  unfold axis at e
  split at e <;> split at e
  · simpa [index,Subtype.ext_iff] using e
  · simp [index] at e
  · simp [index] at e
  · rename_i u v
    simp [hk,hl] at u v
    exact u.trans v.symm

theorem make_plan {a : ℝ} (ha : 0 < a) (inside : ∀ l ∈ T, valid l) (hm : firstLog T m) :
    ∃ S : Plan ↥(T.erase m), ∀ l ∈ T, ∀ x, scalar S x (axis T m l) = term a l x := by
  have hi (j : ↥(T.erase m)) : (j : Label) ∈ T := (mem_erase.mp j.2).2
  have ok (j : ↥(T.erase m)) := inside _ (hi j)
  have hm' := inside _ hm.1
  have hn : 0 ≤ offset a m := by
    simpa [offset,hm.2.1] using shift_nonneg ha hm'
  have first (j : ↥(T.erase m)) (e : j.val.1 = false) : offset a m < offset a j := by
    have lt : j.val.2 < m.2 := (hm.2.2 _ (hi j) e).lt_of_ne fun eq =>
      (mem_erase.mp j.2).1 (Prod.ext (e.trans hm.2.1.symm) eq)
    simpa [offset,e,hm.2.1] using shift_decreases ha (ok j).1 hm'.1 lt
  have pos (j : ↥(T.erase m)) : 0 < offset a j := by
    cases e : j.val.1
    · exact hn.trans_lt (first j e)
    · simpa [offset,e] using shift_pos ha (half (ok j))
  let S : Plan ↥(T.erase m) := {
    b := offset a m, nonneg := hn
    a := fun j => offset a j, inv := fun j => j.val.1
    pos := pos, first := first
    unique := fun i j e h => Subtype.ext (offset_inj ha (ok i) (ok j) e h) }
  refine ⟨S,fun l hl x => ?_⟩
  by_cases h : l = m
  · subst l
    simp [axis,scalar,S,term,hm.2.1]
  · rw [axis,dif_pos (mem_erase.mpr ⟨h,hl⟩)]
    rfl

end Unified.Settings
