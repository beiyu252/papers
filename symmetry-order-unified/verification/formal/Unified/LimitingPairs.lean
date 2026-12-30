import Unified.NearWhite
import Unified.Adaptive

/-! The admissible fraction may depend on a limiting pair. Jumps
are only an auxiliary set encoding pairs, not assumed physical histories. -/
noncomputable section
namespace Unified.Limits
open Matrix SymmetryOrderLaw
open scoped ComplexOrder Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I] [Nonempty I] {Γ : Paths I}

def shrinks (A : Set (Pair I)) : Prop :=
  ∀ P ∈ A, ∃ r : ℝ, ∃ h : r ∈ Set.Ioc (0:ℝ) 1, r < 1 ∧
    (depolarize P.1 r h,depolarize P.2 r h) ∈ A

def jumps (A : Set (Pair I)) : Paths I :=
  {γ | ∃ P ∈ A, γ = Cuts.jump P.1 P.2}

theorem jumps_adaptive {A : Set (Pair I)} (a : shrinks A) : adaptive (jumps A) := by
  refine ⟨onPath (jumps A),fun _ _ p => p,fun X Y p => .rel X Y (.inl p),?_⟩
  rintro X Y ⟨γ,m,s,t,h,k⟩ _ _
  obtain ⟨P,p,e⟩ := m
  obtain ⟨r,u,l,q⟩ := a P p
  let Q : Pair I := (depolarize P.1 r u,depolarize P.2 r u)
  have eq (w : ℝ) : Cuts.jump Q.1 Q.2 w = blend (γ w) r := by
    rw [e]
    by_cases z : w = 0 <;> simp [Cuts.jump,Q,z,depolarize]
  refine ⟨r,u,l,_,⟨Q,q,rfl⟩,s,t,?_,?_⟩
  · rw [eq,h]; rfl
  · rw [eq,k]; rfl

theorem jumps_iso {A : Set (Pair I)} (a : shrinks A) {b : Bool}
    (equal : ∀ P ∈ A, Cuts.level b P.1 = Cuts.level b P.2) :
    ∀ P ∈ A, sameSpectrum P.1 P.2 := by
  have c : Conserved (jumps A) (Cuts.source b) := by
    rw [Cuts.by_members]
    rintro γ ⟨P,p,rfl⟩
    exact (Cuts.jump_read _ _ b).mpr (equal _ p)
  have both := connected_tests (adaptive_complete (jumps_adaptive a))
  have iso : familyIso (jumps A) := by
    cases b
    · exact both.2.mp c
    · exact both.1.mp c
  intro P p
  exact iso _ _ ⟨_,⟨P,p,rfl⟩,0,1,by simp [Cuts.jump],by simp [Cuts.jump]⟩

def localContraction (Γ : Paths I) : Prop :=
  ∀ s t, shrinks (closure (pairs Γ s t))

theorem closure_equivalence (a : localContraction Γ) :
    (Conserved Γ predictionRead ↔ familyIso Γ) ∧
    (Conserved Γ entropyRead ↔ familyIso Γ) := by
  have dir (b : Bool) (c : Conserved Γ (Cuts.source b)) : familyIso Γ := by
    rintro X Y ⟨γ,m,s,t,e,f⟩
    exact jumps_iso (a s t) (b:=b) (fun _ p => pair_equal c p) (X,Y)
      (subset_closure ⟨γ,m,e,f⟩)
  exact ⟨⟨dir true,fun h => (iso_conserves h).1⟩,
    ⟨dir false,fun h => (iso_conserves h).2⟩⟩

def ifWhite (Γ : Paths I) : Prop :=
  ∀ s t, (white I,white I) ∈ closure (pairs Γ s t) → shrinks (closure (pairs Γ s t))

theorem near_equivalence (v : admissible Γ) (near : nearWhite Γ) (a : ifWhite Γ) :
    (Conserved Γ predictionRead ↔ familyIso Γ) ∧
    (Conserved Γ entropyRead ↔ familyIso Γ) := by
  have dir (b : Bool) (c : Conserved Γ (Cuts.source b)) : familyIso Γ := by
    have both := closure_equivalence (Γ:=Γ) (fun s t => a s t (simultaneous v near c s t))
    cases b
    · exact both.2.mp c
    · exact both.1.mp c
  exact ⟨⟨dir true,fun h => (iso_conserves h).1⟩,
    ⟨dir false,fun h => (iso_conserves h).2⟩⟩

end Unified.Limits
