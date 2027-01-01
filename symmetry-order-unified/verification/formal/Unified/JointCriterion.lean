import Unified.JointObstruction

/-! The larger of the two error envelopes must have superpolynomial
contact at one common accumulation point. No condition on the true
orbit's state validity remains, even at the observations. -/
noncomputable section
namespace Unified.Nearby

open Set Filter Topology Matrix SymmetryOrderLaw Contact Tolerance
open scoped ComplexOrder Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]
  {L : Mat I →ₗ[ℝ] Mat I} {A : ℝ → Mat I} {X Y : Mat I}
  {a c δ : ℝ} {f g ε : ℝ → ℝ} {J S : Set ℝ}

open Sampling Window Realization

variable {η : ℝ → ℝ}

theorem observed_window [Nonempty I] (d : Solves L A J) (inc : S ⊆ J)
    (p : ∀ t ∈ S, 0 ≤ η t) (s : SmallAt S (joint η ε) a)
    (r : ∀ t ∈ S, Both (A t) c (η t) (ε t)) :
    ∃! B, Follows L B ∧ EqOn A B J ∧ (∀ t, Reading (B t) c) ∧ Rigid B := by
  obtain ⟨b,hb⟩ := s.accumulates.exists
  obtain ⟨B,⟨o,e⟩,un⟩ := d.unique ⟨b,inc hb⟩
  have z : ∃ᶠ t in 𝓝[≠] a, Reading (B t) c := by
    apply near_hits (f := fun _ => c) (Observations.orbit_analytic o) analyticAt_const s
    intro t ht
    rw [← e (inc ht)]
    exact combine (p t ht) (r t ht)
  exact ⟨B,⟨o,e,at_limit o (a := a) z⟩,fun C h => un C ⟨h.1,h.2.1⟩⟩

theorem model_window (hj : J.OrdConnected) (ne : J.Nontrivial) (h : LocalRank A J)
    (inc : S ⊆ J) (p : ∀ t ∈ S, 0 ≤ η t) (s : SmallAt S (joint η ε) a)
    (r : ∀ t ∈ S, Both (A t) c (η t) (ε t)) :
    ∃! B, Model B ∧ EqOn A B J ∧ (∀ t, Reading (B t) c) ∧ Rigid B := by
  obtain ⟨B,⟨m,e⟩,u⟩ := (criterion hj ne).mp h
  have z : ∃ᶠ t in 𝓝[≠] a, Reading (B t) c := by
    apply near_hits (f := fun _ => c) m.regular analyticAt_const s
    intro t ht
    rw [← e (inc ht)]
    exact combine (p t ht) (r t ht)
  refine ⟨B,⟨m,e,m.rigid (S := Fiber B c) ⟨a,z⟩ (fun _ ht => ht)⟩,?_⟩
  exact fun C k => u C ⟨k.1,k.2.1⟩

theorem sharp (hj : J.OrdConnected) (ne : J.Nontrivial) (inc : S ⊆ J)
    (bd : Bornology.IsBounded S) (p : ∀ t ∈ S, 0 ≤ η t) (q : ∀ t ∈ S, 0 ≤ ε t) :
    (Decides J S η ε ↔ ∃ a, SmallAt S (joint η ε) a) ∧
    (Hidden J S η ε ↔ ∃ a, SmallAt S (joint η ε) a) := by
  have e : Hidden J S η ε → Decides J S η ε :=
    fun d I _ _ _ _ A c o => d I A c (of_solves o)
  have h : (∃ a, SmallAt S (joint η ε) a) → Hidden J S η ε := by
    rintro ⟨a,s⟩ I _ _ _ A c o r
    obtain ⟨B,⟨_,eq,_,v⟩,_⟩ := model_window hj ne o inc p s r
    have val : ∀ t ∈ J, State (A t) := fun t ht => by rw [eq ht]; exact v.choose t
    exact ⟨val,iso_of_extension val eq v⟩
  have u := required hj ne bd p q
  exact ⟨⟨u,e ∘ h⟩,⟨u ∘ e,h⟩⟩

end Unified.Nearby
