import Unified.ToleranceWitness
import Unified.RankRigidity

/-! Exact quantifiers for the error envelope. Necessity holds even
if only globally positive definite orbits are tested, and sufficiency
extends to arbitrary finite hidden realizations. -/
noncomputable section
namespace Unified.Tolerance

open Set Filter Topology Matrix SymmetryOrderLaw Contact
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]
  {L : Mat I →ₗ[ℝ] Mat I} {A : ℝ → Mat I}
  {a c : ℝ} {f g ε : ℝ → ℝ} {J S : Set ℝ}


open Window Realization
open scoped ComplexOrder

def DecidesOn (J S : Set ℝ) (ε : ℝ → ℝ) : Prop :=
  ∀ (I : Type) [Fintype I] [DecidableEq I] [Nonempty I]
    (L : Mat I →ₗ[ℝ] Mat I) (A : ℝ → Mat I) (c : ℝ),
    Solves L A J → (∀ t ∈ S, Close (A t) c (ε t)) → ∃ v, IsoOn A J v

def DecidesPositive (J S : Set ℝ) (ε : ℝ → ℝ) : Prop :=
  ∀ (I : Type) [Fintype I] [DecidableEq I] [Nonempty I]
    (L : Mat I →ₗ[ℝ] Mat I) (A : ℝ → Mat I) (c : ℝ),
    Follows L A → (∀ t, State (A t) ∧ (A t).PosDef) →
    (∀ t ∈ S, Close (A t) c (ε t)) → ∃ v, EOn A J v

def DecidesRank (J S : Set ℝ) (ε : ℝ → ℝ) : Prop :=
  ∀ (I : Type) [Fintype I] [DecidableEq I] [Nonempty I]
    (A : ℝ → Mat I) (c : ℝ),
    LocalRank A J → (∀ t ∈ S, Close (A t) c (ε t)) → ∃ v, IsoOn A J v

theorem hidden_window (hj : J.OrdConnected) (ne : J.Nontrivial) (h : LocalRank A J)
    (inc : S ⊆ J) (s : SmallAt S ε a) (r : ∀ t ∈ S, Close (A t) c (ε t)) :
    ∃! B, Model B ∧ EqOn A B J ∧ (∀ t, Reading (B t) c) ∧ Rigid B := by
  obtain ⟨B,⟨m,e⟩,u⟩ := (criterion hj ne).mp h
  have z : ∃ᶠ t in 𝓝[≠] a, Reading (B t) c := by
    apply exact_hits (f := fun _ => c) m.regular analyticAt_const s
    intro t ht
    rw [← e (inc ht)]
    exact r t ht
  refine ⟨B,⟨m,e,m.rigid (S := Fiber B c) ⟨a,z⟩ (fun _ ht => ht)⟩,?_⟩
  exact fun C k => u C ⟨k.1,k.2.1⟩

theorem sufficient (hj : J.OrdConnected) (ne : J.Nontrivial) (inc : S ⊆ J)
    (s : ∃ a, SmallAt S ε a) : DecidesRank J S ε := by
  obtain ⟨a,ha⟩ := s
  intro I _ _ _ A c h r
  obtain ⟨B,⟨_,e,_,v⟩,_⟩ := hidden_window hj ne h inc ha r
  have val : ∀ t ∈ J, State (A t) := fun t ht => by rw [e ht]; exact v.choose t
  exact ⟨val,iso_of_extension val e v⟩

theorem necessary (hj : J.OrdConnected) (ne : J.Nontrivial)
    (bd : Bornology.IsBounded S) (pos : ∀ t ∈ S, 0 ≤ ε t) (d : DecidesPositive J S ε) :
    ∃ a, SmallAt S ε a := by
  by_contra n
  obtain ⟨m,L,A,c,o,v,k,e⟩ := counter bd pos n
  obtain ⟨p,r⟩ := d _ L A c o v e
  obtain ⟨B,⟨f,q,rig⟩,_⟩ := extended (Solves.of_global o hj) ne p r
  obtain ⟨t,ht⟩ := ne.nonempty
  exact k ((unique_at o f (q ht)).symm ▸ rig)

theorem criterion_on (hj : J.OrdConnected) (ne : J.Nontrivial) (inc : S ⊆ J)
    (bd : Bornology.IsBounded S) (pos : ∀ t ∈ S, 0 ≤ ε t) :
    (DecidesOn J S ε ↔ ∃ a, SmallAt S ε a) ∧
    (DecidesPositive J S ε ↔ ∃ a, SmallAt S ε a) ∧
    (DecidesRank J S ε ↔ ∃ a, SmallAt S ε a) := by
  have h : DecidesRank J S ε → DecidesOn J S ε :=
    fun d I _ _ _ _ A c o => d I A c (of_solves o)
  have e : DecidesOn J S ε → DecidesPositive J S ε := by
    intro d I _ _ _ L A c o _ r
    obtain ⟨v,k⟩ := d I L A c (Solves.of_global o hj) r
    exact ⟨v,(readings v k).1⟩
  have u := necessary hj ne bd pos
  have w := sufficient (ε := ε) hj ne inc
  exact ⟨⟨u ∘ e,h ∘ w⟩,⟨u,e ∘ h ∘ w⟩,⟨u ∘ e ∘ h,w⟩⟩

end Unified.Tolerance
