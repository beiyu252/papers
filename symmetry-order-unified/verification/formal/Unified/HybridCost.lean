import Unified.HybridLaw

/-! Optimal size of the continuous-history protocol with one entropy
reading and any number of distinct fixed prediction fractions. -/
noncomputable section
namespace Unified.Hybrid
open Finset Matrix SymmetryOrderLaw Settings
open scoped ComplexOrder Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I] [Nonempty I]
variable {R : Finset ℝ} {v : ℝ}

theorem hybrid_lower (few : R.card+2 < Fintype.card I)
    (inside : ∀ r ∈ R, r ∈ Set.Ioc (0:ℝ) 1) (hv : v ∈ Set.Ioc (0:ℝ) 1) :
    ∃ ρ : ℝ → Mat I, regularPath ρ ∧ isDiagonal ρ ∧
      (∀ r ∈ R, fixed ρ (true,r)) ∧ fixed ρ (false,v) ∧ ¬familyIso {ρ} := by
  obtain ⟨x,hx,no⟩ := (Set.Ioo_infinite (show (0:ℝ)<1 by norm_num)).exists_notMem_finset R
  let U : Finset Label := R.image fun r => (true,r)
  let T := insert (true,x) (insert (false,v) U)
  have size : T.card + 1 ≤ Fintype.card I := by
    have h : U.card ≤ R.card := card_image_le
    have g : T.card ≤ (insert (false,v) U).card+1 := card_insert_le _ _
    have a := card_insert_le (false,v) U
    omega
  have valid (l) (hl : l ∈ T) : Settings.valid l := by
    rcases mem_insert.mp hl with rfl|m
    · exact ⟨hx.1,hx.2.le⟩
    rcases mem_insert.mp m with rfl|m
    · exact hv
    obtain ⟨r,hr,rfl⟩ := mem_image.mp m
    exact inside _ hr
  have he : (false,v) ∈ T := by simp [T]
  have hk : (true,x) ∈ T := by simp [T]
  obtain ⟨ρ,h,d,f⟩ := selective_matrix (I:=I) size valid ⟨_,he,rfl⟩ hk
  refine ⟨ρ,h,d,?_,(f _ he).mpr (by simp),fun iso => ?_⟩
  · intro r hr
    have m : (true,r) ∈ T :=
      mem_insert_of_mem (mem_insert_of_mem (mem_image_of_mem (fun z => (true,z)) hr))
    exact (f _ m).mpr fun e => no ((show r = x from congrArg Prod.snd e) ▸ hr)
  · have a : admissible {ρ} := by
      intro γ m
      rw [Set.mem_singleton_iff.mp m]
      exact h.1
    have c := iso_batch (R:={x}) true (by simpa using (show x ∈ Set.Ioc (0:ℝ) 1 from
      ⟨hx.1,hx.2.le⟩)) a iso
    exact (f _ hk).mp ((batch_iff _).mp c _ (Set.mem_singleton _) _ (mem_singleton_self x)) rfl

theorem hybrid_cost (I : Type) [Fintype I] [DecidableEq I] [Nonempty I]
    (hd : 2 ≤ Fintype.card I) (inside : ∀ r ∈ R, r ∈ Set.Ioc (0:ℝ) 1)
    (hv : v ∈ Set.Ioc (0:ℝ) 1) :
    (∀ ρ : ℝ → Mat I, (∀ s, State (ρ s)) → Continuous ρ →
      (∀ r ∈ R, fixed ρ (true,r)) → fixed ρ (false,v) → familyIso {ρ}) ↔
      Fintype.card I ≤ R.card + 2 := by
  constructor
  · intro a
    by_contra! few
    obtain ⟨ρ,h,_,p,e,no⟩ := hybrid_lower few inside hv
    exact no (a ρ h.1 h.2.2.1.continuous p e)
  · intro n ρ h c p e
    obtain ⟨S,sub,card⟩ := exists_subset_card_eq (s:=R)
      (show Fintype.card I - 2 ≤ R.card by omega)
    exact hybrid_suffices h c (R:=S) (by omega) (fun r hr => inside r (sub hr))
      hv (fun r hr => p r (sub hr)) e

end Unified.Hybrid
