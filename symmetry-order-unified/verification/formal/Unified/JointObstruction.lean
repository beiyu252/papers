import Unified.JointBudget

/-! A rigid reference and a nonrigid trajectory can be arbitrarily
close subject to the exact time-dependent obstruction. -/
noncomputable section
namespace Unified.Nearby

open Set Filter Topology Matrix SymmetryOrderLaw Contact Tolerance
open scoped ComplexOrder Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]
  {L : Mat I →ₗ[ℝ] Mat I} {A : ℝ → Mat I} {X Y : Mat I}
  {a c δ : ℝ} {f g ε : ℝ → ℝ} {J S : Set ℝ}

open Sampling Window Realization

variable {η : ℝ → ℝ}

def Pair (I : Type) [Fintype I] [DecidableEq I] (S : Set ℝ) (η ε : ℝ → ℝ) : Prop :=
  ∃ (L M : Mat I →ₗ[ℝ] Mat I) (A B : ℝ → Mat I) (c : ℝ),
    Follows L A ∧ Follows M B ∧
    (∀ t, State (A t) ∧ (A t).PosDef) ∧ (∀ t, State (B t) ∧ (B t).PosDef) ∧
    ¬ Rigid A ∧ Rigid B ∧ (∀ t, Reading (B t) c) ∧
    ∀ t ∈ S, Both (A t) c (η t) (ε t) ∧
      Close (A t) c (joint η ε t) ∧ energy (A t - B t) ≤ joint η ε t ^ 2

theorem obstruction (bd : Bornology.IsBounded S)
    (p : ∀ t ∈ S, 0 ≤ η t) (q : ∀ t ∈ S, 0 ≤ ε t)
    (n : ¬ ∃ a, SmallAt S (joint η ε) a) :
    ∃ m : ℕ, Pair (Space (Fin m)) S η ε := by
  obtain ⟨m,h,b,⟨a,ha⟩,⟨u,hu⟩,hit⟩ := small_clock bd
    (fun t ht => (p t ht).trans (le_max_left _ _)) n
  obtain ⟨g,c,v,k,z,e⟩ := pair_control (clock_norm _) b ha hu hit
  refine ⟨m,_,_,_,_,c,dynamics (clock_deriv m) g,dynamics (clock_deriv m) 0,v,
    definite (clock_norm _) (by simp),k,reference (clock_norm _),z,fun t ht => ?_⟩
  exact ⟨choose_witness (q t ht) (e t ht).1 (z t) (e t ht).2,e t ht⟩

def Decides (J S : Set ℝ) (η ε : ℝ → ℝ) : Prop :=
  ∀ (I : Type) [Fintype I] [DecidableEq I] [Nonempty I]
    (L : Mat I →ₗ[ℝ] Mat I) (A : ℝ → Mat I) (c : ℝ),
    Solves L A J → (∀ t ∈ S, Both (A t) c (η t) (ε t)) → ∃ v, IsoOn A J v

def Hidden (J S : Set ℝ) (η ε : ℝ → ℝ) : Prop :=
  ∀ (I : Type) [Fintype I] [DecidableEq I] [Nonempty I]
    (A : ℝ → Mat I) (c : ℝ),
    LocalRank A J → (∀ t ∈ S, Both (A t) c (η t) (ε t)) → ∃ v, IsoOn A J v

theorem required (hj : J.OrdConnected) (ne : J.Nontrivial)
    (bd : Bornology.IsBounded S) (p : ∀ t ∈ S, 0 ≤ η t) (q : ∀ t ∈ S, 0 ≤ ε t)
    (d : Decides J S η ε) : ∃ a, SmallAt S (joint η ε) a := by
  by_contra n
  obtain ⟨m,L,M,A,B,c,o,_,_,_,k,_,_,e⟩ := obstruction bd p q n
  have sol := Solves.of_global o hj
  obtain ⟨v,r⟩ := d _ L A c sol (fun t ht => (e t ht).1)
  obtain ⟨C,⟨f,r',rig⟩,_⟩ := extended sol ne v (readings v r).1
  obtain ⟨t,ht⟩ := ne.nonempty
  exact k ((unique_at o f (r' ht)).symm ▸ rig)

end Unified.Nearby
