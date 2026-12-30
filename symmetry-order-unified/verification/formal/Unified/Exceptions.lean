import Unified.Cost

/-! Quantifier order matters. Once the family is fixed, there are at
most d-2 exceptional fractions per modality unless the family is
isospectral. Every maximal prescribed exceptional list occurs. -/
noncomputable section
namespace Unified.Settings
open Finset SymmetryOrderLaw MeasureTheory

variable {I : Type} [Fintype I] [DecidableEq I] [Nonempty I]
variable {Γ : Paths I} {R : Finset ℝ}

def passing (Γ : Paths I) (b : Bool) : Set ℝ :=
  {r | r ∈ Set.Ioc (0:ℝ) 1 ∧ ∀ ρ ∈ Γ, fixed ρ (b,r)}

theorem exceptional (v : admissible Γ) (n : ¬familyIso Γ) (b : Bool) :
    ∃ S : Finset ℝ, (S : Set ℝ) = passing Γ b ∧ S.card + 2 ≤ Fintype.card I := by
  have bound (T : Finset ℝ) (h : (T : Set ℝ) ⊆ passing Γ b) :
      T.card + 2 ≤ Fintype.card I := by
    by_contra! bad
    have a (r : ℝ) (hr : r ∈ T) := (h hr).1
    apply n
    apply (enough b a (by omega) v).mp
    exact (batch_iff b).mpr fun ρ m _ hr => (h hr).2 ρ m
  rcases (passing Γ b).finite_or_infinite with fin|inf
  · exact ⟨fin.toFinset,fin.coe_toFinset,bound _ fin.coe_toFinset.subset⟩
  · obtain ⟨T,h,size⟩ := inf.exists_subset_card_eq (Fintype.card I)
    have a := bound T h
    omega

theorem prescribed_exceptions (b : Bool) (inside : ∀ r ∈ R, r ∈ Set.Ioc (0:ℝ) 1)
    (sz : R.card + 2 = Fintype.card I) :
    ∃ ρ : ℝ → Mat I, regularPath ρ ∧ isDiagonal ρ ∧ passing {ρ} b = R ∧
      ¬Conserved {ρ} (Cuts.source (!b)) := by
  obtain ⟨ρ,h,d,f,n⟩ := few_settings (I:=I) b inside (by omega)
  have ni : ¬familyIso {ρ} := by
    intro iso
    apply n
    cases b
    · exact (iso_conserves iso).1
    · exact (iso_conserves iso).2
  have v : admissible {ρ} := by
    intro γ m
    rw [Set.mem_singleton_iff.mp m]
    exact h.1
  obtain ⟨S,eq,u⟩ := exceptional v ni b
  have sub : R ⊆ S := by
    intro r m
    change r ∈ (S : Set ℝ)
    rw [eq]
    refine ⟨inside _ m,fun γ mem => ?_⟩
    rw [Set.mem_singleton_iff.mp mem]
    exact f r m
  have same := eq_of_subset_of_card_le sub (by omega)
  exact ⟨ρ,h,d,by rw [same,eq],n⟩

theorem almost_every (v : admissible Γ) (μ : Measure ℝ) [NoAtoms μ] :
    ∀ᵐ r ∂μ, r ∈ Set.Ioc (0:ℝ) 1 → ∀ b : Bool,
      (∀ ρ ∈ Γ, fixed ρ (b,r)) ↔ familyIso Γ := by
  have one (b : Bool) : ∀ᵐ r ∂μ, r ∈ Set.Ioc (0:ℝ) 1 →
      ((∀ ρ ∈ Γ, fixed ρ (b,r)) ↔ familyIso Γ) := by
    by_cases h : familyIso Γ
    · filter_upwards with r
      intro hr
      have c := iso_batch (R:={r}) b (by simpa using hr) v h
      exact ⟨fun _ => h,fun _ ρ m => (batch_iff _).mp c ρ m _ (mem_singleton_self _)⟩
    obtain ⟨S,e,_⟩ := exceptional v h b
    apply ae_iff.mpr
    apply measure_mono_null _ (S.measure_zero μ)
    rw [e]
    intro r bad
    by_contra no
    exact bad fun hr => ⟨fun f => (no ⟨hr,f⟩).elim,fun iso => (h iso).elim⟩
  filter_upwards [ae_all_iff.mpr one] with r a
  exact fun hr b => a b hr

theorem countable_tests {J : Type} [Countable J] (A : J → Paths I)
    (v : ∀ j, admissible (A j)) (μ : Measure ℝ) [NoAtoms μ] :
    ∀ᵐ r ∂μ, ∀ j, r ∈ Set.Ioc (0:ℝ) 1 → ∀ b : Bool,
      (∀ ρ ∈ A j, fixed ρ (b,r)) ↔ familyIso (A j) :=
  ae_all_iff.mpr fun j => almost_every (v j) μ

end Unified.Settings
