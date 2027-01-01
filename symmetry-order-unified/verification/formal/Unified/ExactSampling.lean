import Unified.FiniteSchedule
import Unified.WindowEquivalence

/-!
The quantifiers in the sampling criterion are uniform over finite
dimensions and over generators. This does not assert necessity for a
particular system or a particular dimension.
-/
noncomputable section
namespace Unified.Sampling

open Set Filter Topology Matrix SymmetryOrderLaw Contact
open scoped ComplexOrder Matrix.Norms.Operator

variable {N : Type}

open Window

def DecidesEntropy (S : Set ℝ) : Prop :=
  ∀ (I : Type) [Fintype I] [DecidableEq I] [Nonempty I]
    (L : Mat I →ₗ[ℝ] Mat I) (A : ℝ → Mat I) (c : ℝ),
    Follows L A → (∀ t ∈ S, Reading (A t) c) → Rigid A

def DecidesDrift (S : Set ℝ) : Prop :=
  ∀ (I : Type) [Fintype I] [DecidableEq I] [Nonempty I]
    (L : Mat I →ₗ[ℝ] Mat I) (A : ℝ → Mat I),
    Follows L A → (∃ b, State (A b)) → (∀ t ∈ S, Stationary L (A t)) → Rigid A

def DecidesTogether (S : Set ℝ) : Prop :=
  ∀ (I : Type) [Fintype I] [DecidableEq I] [Nonempty I]
    (L : Mat I →ₗ[ℝ] Mat I) (A : ℝ → Mat I) (c : ℝ),
    Follows L A → (∀ t, State (A t) ∧ (A t).PosDef) →
    (∀ t ∈ S, Reading (A t) c ∧ Stationary L (A t)) → Rigid A

variable {S J : Set ℝ}

theorem entropy_decides (hs : Accumulates S) : DecidesEntropy S := by
  intro I _ _ _ L A c d h
  exact (rigid_iff d).mpr ⟨c,accumulation_mono hs (fun t ht => h t ht)⟩

theorem drift_decides (hs : Accumulates S) : DecidesDrift S := by
  intro I _ _ _ L A d b h
  exact (Contact.stationary_iff d).mpr ⟨b,accumulation_mono hs (fun t ht => h t ht)⟩

theorem of_witness {I : Type} [Fintype I] [DecidableEq I] [Nonempty I] (w : Witness I S) :
    ¬ DecidesTogether S := by
  obtain ⟨L,_,A,_,c,d,_,v,_,n,h⟩ := w
  exact fun test => n (test I L A c d v (fun t ht => (h t ht).2.2))

theorem together_infinite (h : DecidesTogether S) : S.Infinite := by
  intro hf
  rcases S.eq_empty_or_nonempty with rfl|ne
  · exact of_witness empty_counter h
  obtain ⟨m,_,w⟩ := finite_counter hf ne
  exact of_witness w h

theorem exact_bounded (hb : Bornology.IsBounded S) :
    (DecidesEntropy S ↔ S.Infinite) ∧ (DecidesDrift S ↔ S.Infinite) ∧
    (DecidesTogether S ↔ S.Infinite) := by
  have e : DecidesEntropy S → DecidesTogether S :=
    fun h I _ _ _ L A c d _ u => h I L A c d (fun t ht => (u t ht).1)
  have q : DecidesDrift S → DecidesTogether S :=
    fun h I _ _ _ L A _ d v u => h I L A d ⟨0,(v 0).1⟩ (fun t ht => (u t ht).2)
  exact ⟨⟨fun h => together_infinite (e h),fun hi => entropy_decides (bounded_samples hb hi)⟩,
    ⟨fun h => together_infinite (q h),fun hi => drift_decides (bounded_samples hb hi)⟩,
    ⟨together_infinite,fun hi => e (entropy_decides (bounded_samples hb hi))⟩⟩

theorem failure_on_interval {I : Type} [Fintype I] [DecidableEq I] [Nonempty I]
    (w : Witness I S) (hc : J.OrdConnected) (hj : J.Nontrivial) :
    ∃ (L : Mat I →ₗ[ℝ] Mat I) (A : ℝ → Mat I) (v : ∀ t ∈ J, State (A t)) (c : ℝ),
      Solves L A J ∧ (∀ t, (A t).PosDef) ∧
      (∀ t ∈ S, Reading (A t) c ∧ Stationary L (A t)) ∧
      ¬ EOn A J v ∧ ¬ IsoOn A J v ∧ ¬ Quiet A J v := by
  obtain ⟨L,_,A,_,c,d,_,v,_,n,h⟩ := w
  have sol := Solves.of_global d hc
  let val := fun (t : ℝ) (_ : t ∈ J) => (v t).1
  have ne : ¬ EOn A J val := by
    intro e
    obtain ⟨B,⟨f,g,r⟩,_⟩ := extended sol hj val e
    obtain ⟨u,hu⟩ := hj.nonempty
    exact n ((unique_at d f (g hu)).symm ▸ r)
  have eq := equivalences sol hj val
  have ni := mt eq.1.mpr ne
  exact ⟨L,A,val,c,sol,fun t => (v t).2,fun t ht => (h t ht).2.2,ne,ni,mt eq.2.1.mpr ni⟩

end Unified.Sampling
