import Unified.Components

/-! A one-edge relation is harmless for continuous paths. Consequently
there need not be a greatest relation, even for a single implication. -/
noncomputable section
namespace Unified.Arcs
open Cuts SymmetryOrderLaw
open scoped ComplexOrder Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I] [Nonempty I]

def edge (X Y A B : Snapshot I) : Prop :=
  A = B ∨ (A = X ∧ B = Y) ∨ (A = Y ∧ B = X)

omit [DecidableEq I] [Nonempty I] in
theorem edge_pair (X Y : Snapshot I) :
    Reflexive (edge X Y) ∧ Symmetric (edge X Y) ∧ edge X Y X Y := by
  refine ⟨fun _ => Or.inl rfl, ?_, Or.inr (Or.inl ⟨rfl,rfl⟩)⟩
  intro A B h
  unfold edge at *
  grind

omit [DecidableEq I] [Nonempty I] in
theorem edge_three {X Y A B C : Snapshot I} (u : edge X Y A B) (v : edge X Y A C) :
    A = B ∨ A = C ∨ B = C := by
  unfold edge at *
  grind

theorem edge_protects (X Y : Snapshot I) (b : Bool) : protects b (edge X Y) := by
  rw [curves_iff]
  intro γ c rel _ s t
  let f := level (!b) ∘ γ
  have cf : Continuous f := (Limits.level_continuous I (!b)).comp c
  have no (a d : ℝ) (lt : f a < f d) : False := by
    obtain ⟨m,l,u⟩ := exists_between lt
    obtain ⟨i,rfl⟩ := intermediate_value_univ a d cf
      (show m ∈ Set.Icc (f a) (f d) from ⟨l.le,u.le⟩)
    have e (p q : ℝ) (he : γ p = γ q) : f p = f q := congrArg (level (!b)) he
    rcases edge_three (rel a i) (rel a d) with h|h|h
    · exact l.ne (e _ _ h)
    · exact lt.ne (e _ _ h)
    · exact u.ne (e _ _ h)
  exact le_antisymm (le_of_not_gt (no t s)) (le_of_not_gt (no s t))

def safe (B : Set Bool) (R : Snapshot I → Snapshot I → Prop) : Prop :=
  Reflexive R ∧ Symmetric R ∧ ∀ b ∈ B, protects b R

def greatest (B : Set Bool) (R : Snapshot I → Snapshot I → Prop) : Prop :=
  safe B R ∧ ∀ S, safe B S → ∀ X Y, S X Y → R X Y

theorem greatest_full {B : Set Bool} {R : Snapshot I → Snapshot I → Prop}
    (g : greatest B R) (X Y : Snapshot I) : R X Y :=
  g.2 (edge X Y) ⟨(edge_pair X Y).1,(edge_pair X Y).2.1,fun b _ => edge_protects X Y b⟩
    X Y (edge_pair X Y).2.2

/-- B can consist of either direction or both. -/
theorem greatest_iff (I : Type) [Fintype I] [DecidableEq I] [Nonempty I]
    {B : Set Bool} (h : B.Nonempty) :
    (∃ R : Snapshot I → Snapshot I → Prop, greatest B R) ↔ Fintype.card I ≤ 2 := by
  constructor
  · rintro ⟨R,g⟩
    obtain ⟨b,m⟩ := h
    by_contra! lt
    obtain ⟨ρ,k,bad⟩ := analytic_counter (ι:=I) (by omega) b
    apply bad
    apply g.1.2.2 b m {ρ}
    · intro δ n
      rw [Set.mem_singleton_iff.mp n]
      exact k.1
    · intro δ n
      rw [Set.mem_singleton_iff.mp n]
      exact k.2.2.1.continuous
    · exact fun X Y _ => greatest_full g X Y
  · intro hd
    exact ⟨fun _ _ => True,
      ⟨fun _ => trivial,fun _ _ _ => trivial,fun b _ Γ _ _ _ => low_implication hd b Γ⟩,
      fun _ _ _ _ _ => trivial⟩

end Unified.Arcs
