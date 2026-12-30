import Unified.Balance
import Unified.Threshold

/-! Three quantifiers: one prescribed family, every subfamily, and
all histories subject to an allowed-pair relation. -/
noncomputable section
namespace Unified.Cuts
open Finset SymmetryOrderLaw

variable {ι : Type} [Fintype ι] [DecidableEq ι] [Nonempty ι]
variable {Γ : Paths ι} {X Y : Snapshot ι}

def source (b : Bool) : Reader ι := if b then predictionRead else entropyRead
def level (b : Bool) (X : Snapshot ι) := source b X.1 X.2

def balance (b : Bool) (g : Grid) (X Y : Snapshot ι) : Prop :=
  balanced g (if b then gainAtom (weight ι) else logAtom) (levelsOf X) (levelsOf Y)

theorem translate {g : Grid} (m : common g X Y) (b : Bool) :
    balance b g X Y ↔ level b X = level b Y := by
  cases b
  · exact (balances m).2
  · exact (balances m).1

theorem direction (b : Bool) (Γ : Paths ι) :
    implication b Γ ↔ (Conserved Γ (source b) → Conserved Γ (source (!b))) := by
  cases b <;> rfl

/-- Failure of balance on at least one pair in the family. -/
def witness (b : Bool) (Γ : Paths ι) : Prop :=
  ∃ X Y : Snapshot ι, onPath Γ X Y ∧ ∃ g : Grid, common g X Y ∧ ¬balance b g X Y

theorem family_witness (b : Bool) (Γ : Paths ι) :
    witness b Γ ↔ ¬Conserved Γ (source b) := by
  constructor
  · rintro ⟨X,Y,h,g,m,fail⟩ c
    exact fail ((translate m b).mpr (conserved_iff_pairs.mp c X Y h))
  · intro h
    by_contra hn
    apply h
    refine conserved_iff_pairs.mpr fun X Y link => ?_
    obtain ⟨g,m⟩ := common_grid X Y
    exact (translate m b).mp (by_contra fun bad => hn ⟨X,Y,link,g,m,bad⟩)

theorem family_iff (b : Bool) (Γ : Paths ι) :
    implication b Γ ↔ (witness (!b) Γ → witness b Γ) := by
  rw [direction,family_witness,family_witness,not_imp_not]

theorem family_both (Γ : Paths ι) :
    (Conserved Γ predictionRead ↔ Conserved Γ entropyRead) ↔
    (witness true Γ ↔ witness false Γ) := by
  rw [family_witness,family_witness,not_iff_not]
  rfl

omit [Nonempty ι] [DecidableEq ι] in
theorem by_members {F : Reader ι} :
    Conserved Γ F ↔ ∀ ρ ∈ Γ, Conserved {ρ} F := by
  refine ⟨?_,fun c ρ m => c ρ m ρ (Set.mem_singleton _)⟩
  intro c ρ m γ e
  rw [Set.mem_singleton_iff.mp e]
  exact c ρ m

theorem every_subfamily (b : Bool) (Γ : Paths ι) :
    (∀ Λ ⊆ Γ, implication b Λ) ↔
    ∀ ρ ∈ Γ, witness (!b) {ρ} → witness b {ρ} := by
  constructor
  · exact fun h ρ m => (family_iff b _).mp (h _ (Set.singleton_subset_iff.mpr m))
  · intro h Λ sub
    rw [direction,by_members,by_members]
    intro c ρ m
    exact (direction b _).mp ((family_iff b _).mpr (h ρ (sub m))) (c ρ m)

/-- The most permissive rule on individual pairs for this direction. -/
def allowed (b : Bool) (X Y : Snapshot ι) : Prop :=
  ∀ g : Grid, common g X Y → balance b g X Y → balance (!b) g X Y

theorem allowed_iff (b : Bool) (X Y : Snapshot ι) :
    allowed b X Y ↔ (level b X = level b Y → level (!b) X = level (!b) Y) := by
  constructor
  · intro h e
    obtain ⟨g,m⟩ := common_grid X Y
    exact (translate m _).mp (h g m ((translate m b).mpr e))
  · intro h g m e
    exact (translate m _).mpr (h ((translate m b).mp e))

theorem allowed_refl (b : Bool) : Reflexive (allowed (ι:=ι) b) :=
  fun X => (allowed_iff b X X).mpr fun _ => rfl

theorem allowed_symm (b : Bool) : Symmetric (allowed (ι:=ι) b) :=
  fun X Y h => (allowed_iff b Y X).mpr fun e => ((allowed_iff b X Y).mp h e.symm).symm

def jump (X Y : Snapshot ι) (s : ℝ) : Mat ι := if s = 0 then X.1 else Y.1

omit [DecidableEq ι] [Nonempty ι] in
theorem jump_valid (X Y : Snapshot ι) : admissible {jump X Y} := by
  intro γ m s
  rw [Set.mem_singleton_iff.mp m,jump]
  split
  · exact X.2
  · exact Y.2

omit [DecidableEq ι] [Nonempty ι] in
theorem jump_cases (X Y : Snapshot ι) (Z : Snapshot ι) (s : ℝ)
    (e : jump X Y s = Z.1) : Z = X ∨ Z = Y := by
  unfold jump at e
  split at e
  · exact Or.inl (Subtype.ext e.symm)
  · exact Or.inr (Subtype.ext e.symm)

omit [DecidableEq ι] [Nonempty ι] in
theorem jump_rel {R : Snapshot ι → Snapshot ι → Prop}
    (r : Reflexive R) (s : Symmetric R) (xy : R X Y) :
    ∀ A B, onPath {jump X Y} A B → R A B := by
  rintro A B ⟨γ,m,u,v,a,b⟩
  rw [Set.mem_singleton_iff.mp m] at a b
  rcases jump_cases X Y A u a with rfl|rfl <;>
    rcases jump_cases _ _ B v b with rfl|rfl
  · exact r _
  · exact xy
  · exact s xy
  · exact r _

theorem jump_read (X Y : Snapshot ι) (b : Bool) :
    Conserved {jump X Y} (source b) ↔ level b X = level b Y := by
  constructor
  · intro h
    exact conserved_iff_pairs.mp h X Y ⟨_,Set.mem_singleton _,0,1,by simp [jump],by simp [jump]⟩
  · intro h
    exact conserved_iff_pairs.mpr (jump_rel (R:=fun A B => level b A = level b B)
      (fun _ => rfl) (fun _ _ e => e.symm) h)

/-- Necessary as well as sufficient for a guarantee over arbitrary
histories constrained only by a reflexive symmetric relation. -/
theorem largest (b : Bool) (R : Snapshot ι → Snapshot ι → Prop)
    (r : Reflexive R) (s : Symmetric R) :
    (∀ Γ : Paths ι, admissible Γ → (∀ X Y, onPath Γ X Y → R X Y) → implication b Γ) ↔
    (∀ X Y, R X Y → allowed b X Y) := by
  constructor
  · intro h X Y xy
    rw [allowed_iff,← jump_read,← jump_read]
    exact (direction b _).mp (h _ (jump_valid X Y) (jump_rel r s xy))
  · intro h Γ _ sub
    rw [direction,conserved_iff_pairs,conserved_iff_pairs]
    exact fun c X Y m => (allowed_iff b X Y).mp (h X Y (sub X Y m)) (c X Y m)

end Unified.Cuts
