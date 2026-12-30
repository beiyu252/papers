import Unified.Cost
import Unified.Adaptive

/-! Nonvacuous simultaneous conservation need not give isospectrality
or the comparison hypothesis, even on an analytic commuting path. -/
noncomputable section
namespace Unified.Settings
open Finset SymmetryOrderLaw

variable {I : Type} [Fintype I] [DecidableEq I] [Nonempty I]

theorem both_without_iso (hd : 4 ≤ Fintype.card I) :
    ∃ ρ : ℝ → Mat I, regularPath ρ ∧ isDiagonal ρ ∧
      Conserved {ρ} predictionRead ∧ Conserved {ρ} entropyRead ∧
      ¬fixed ρ (true,1/2) ∧ ¬familyIso {ρ} ∧ ¬completeTests {ρ} ∧ ¬visits {ρ} := by
  let T : Finset Label := {(false,1),(true,1),(true,1/2)}
  have size : T.card + 1 ≤ Fintype.card I := by
    have h : T.card = 3 := by norm_num [T]
    omega
  have ok : ∀ l ∈ T, valid l := by
    intro l hl
    simp only [T,mem_insert,mem_singleton] at hl
    rcases hl with rfl|rfl|rfl <;> norm_num [valid]
  have he : (false,1) ∈ T := by simp [T]
  have hg : (true,1) ∈ T := by simp [T]
  have hk : (true,1/2) ∈ T := by simp [T]
  obtain ⟨ρ,h,d,e⟩ := selective_matrix (I:=I) size ok ⟨_,he,rfl⟩ hk
  have c : Conserved {ρ} predictionRead :=
    (fixed_one _ true).mp ((e _ hg).mpr (by norm_num))
  have f : Conserved {ρ} entropyRead :=
    (fixed_one _ false).mp ((e _ he).mpr (by norm_num))
  have n : ¬fixed ρ (true,1/2) := fun a => (e _ hk).mp a rfl
  have v : admissible {ρ} := by
    intro γ m
    rw [Set.mem_singleton_iff.mp m]
    exact h.1
  have no : ¬familyIso {ρ} := by
    intro iso
    have a := iso_batch (R:={1/2}) true (by norm_num) v iso
    exact n ((batch_iff _).mp a _ (Set.mem_singleton _) _ (mem_singleton_self _))
  exact ⟨ρ,h,d,c,f,n,no,fun a => no ((connected_tests a).1.mp c),
    fun a => no ((stationary_iff v (original_implies (convex_singleton _) a)).1.mp c)⟩

end Unified.Settings
