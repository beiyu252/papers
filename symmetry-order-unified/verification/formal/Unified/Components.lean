import Unified.Continuity
import Mathlib.Topology.Connected.PathConnected

/-! The weakest condition for continuous histories. For a fixed relation,
test path components of its cliques inside one source level at a time. -/
noncomputable section
namespace Unified.Arcs
open Cuts SymmetryOrderLaw
open scoped ComplexOrder Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I] [Nonempty I]
variable {R : Snapshot I → Snapshot I → Prop}

def protects (b : Bool) (R : Snapshot I → Snapshot I → Prop) : Prop :=
  ∀ Γ : Paths I, admissible Γ → (∀ ρ ∈ Γ, Continuous ρ) →
    (∀ X Y, onPath Γ X Y → R X Y) → implication b Γ

def components (b : Bool) (R : Snapshot I → Snapshot I → Prop) : Prop :=
  ∀ S : Set (Snapshot I), (∀ X ∈ S, ∀ Y ∈ S, R X Y) →
    ∀ c : ℝ, ∀ X Y, JoinedIn {Z | Z ∈ S ∧ level b Z = c} X Y →
      level (!b) X = level (!b) Y

theorem curves_iff (b : Bool) :
    protects b R ↔
      ∀ γ : ℝ → Snapshot I, Continuous γ → (∀ s t, R (γ s) (γ t)) →
        (∀ s t, level b (γ s) = level b (γ t)) →
        ∀ s t, level (!b) (γ s) = level (!b) (γ t) := by
  constructor
  · intro h γ c rel f s t
    let ρ := fun t => (γ t).1
    have v : admissible {ρ} := by
      intro δ m
      rw [Set.mem_singleton_iff.mp m]
      exact fun t => (γ t).2
    have k : ∀ δ ∈ ({ρ} : Paths I), Continuous δ := by
      intro δ m
      rw [Set.mem_singleton_iff.mp m]
      exact continuous_subtype_val.comp c
    have pair : ∀ X Y, onPath {ρ} X Y → R X Y := by
      rintro X Y ⟨δ,m,u,w,p,q⟩
      rw [Set.mem_singleton_iff.mp m] at p q
      rw [← show γ u = X from Subtype.ext p, ← show γ w = Y from Subtype.ext q]
      exact rel u w
    have fixed := (singleton_conserved (source b) (ρ:=ρ) (fun t => (γ t).2)).mpr f
    exact (direction b _).mp (h _ v k pair) fixed ρ (Set.mem_singleton _) s t
      (γ s).2 (γ t).2
  · intro h Γ v k rel
    rw [direction]
    intro f ρ m s t _ _
    let γ : ℝ → Snapshot I := fun s => ⟨_,v ρ m s⟩
    have c : Continuous γ := (k ρ m).subtype_mk _
    exact h γ c (fun i j => rel _ _ ⟨ρ,m,i,j,rfl,rfl⟩)
      (fun i j => f ρ m i j (v ρ m i) (v ρ m j)) s t

theorem components_iff (b : Bool) : protects b R ↔ components b R := by
  rw [curves_iff]
  constructor
  · rintro h S rel c X Y ⟨p,hp⟩
    have mem (s : ℝ) : p.extend s ∈ S ∧ level b (p.extend s) = c := by
      have a : p.extend s ∈ Set.range p := by rw [← p.extend_range]; exact ⟨_,rfl⟩
      obtain ⟨u,hu⟩ := a
      rw [← hu]
      exact hp u
    have e := h p.extend p.continuous_extend
      (fun s t => rel _ (mem s).1 _ (mem t).1)
      (fun s t => (mem s).2.trans (mem t).2.symm) 0 1
    rwa [p.extend_zero,p.extend_one] at e
  · intro h γ k rel same s t
    have all : ∀ X ∈ Set.range γ, ∀ Y ∈ Set.range γ, R X Y := by
      rintro _ ⟨i,rfl⟩ _ ⟨j,rfl⟩
      exact rel i j
    apply h _ all (level b (γ s))
    apply ((isPathConnected_range k).joinedIn _ ⟨s,rfl⟩ _ ⟨t,rfl⟩).mono
    rintro _ ⟨i,rfl⟩
    exact ⟨⟨i,rfl⟩,same i s⟩

end Unified.Arcs
