import Unified.PaperSlice
import Unified.PolynomialTolerance

/-! Approximate readings and the entropy modulus. -/
noncomputable section
namespace Unified.Paper

open Set Filter Topology Module Matrix SymmetryOrderLaw Contact Window
open scoped ComplexOrder Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I] {L : End ℝ (Mat I)}
  {A : ℝ → Mat I} {J S : Set ℝ} {a b c : ℝ} {η ε : ℝ → ℝ}

open Tolerance Nearby

theorem T61 [Nonempty I] (d : Solves L A J) (inc : S ⊆ J) (s : SmallAt S ε a)
    (r : ∀ t ∈ S, Close (A t) c (ε t)) :
    ∃! B, Follows L B ∧ EqOn A B J ∧ (∀ t, Reading (B t) c) ∧ Rigid B :=
  exact_window d inc s r

theorem T61_sequence : SmallAt S ε a ↔ Diagonal S ε a :=
  sequence_iff

theorem T62 (hj : J.OrdConnected) (ne : J.Nontrivial) (inc : S ⊆ J)
    (bd : Bornology.IsBounded S) (pos : ∀ t ∈ S, 0 ≤ ε t) :
    (DecidesOn J S ε ↔ ∃ a, SmallAt S ε a) ∧
    (DecidesPositive J S ε ↔ ∃ a, SmallAt S ε a) ∧
    (DecidesRank J S ε ↔ ∃ a, SmallAt S ε a) :=
  criterion_on hj ne inc bd pos

theorem T63 {X Y : Mat I} (h : State X) (k : State Y) {δ : ℝ} (p : 0 ≤ δ)
    (b : energy (X-Y) ≤ δ^2) :
    |entropyRead X h - entropyRead Y k| ≤ factor (Fintype.card I) * Real.sqrt δ :=
  comparison h k p b

theorem T64 [Nonempty I] (d : Solves L A J) (inc : S ⊆ J)
    (p : ∀ t ∈ S, 0 ≤ η t) (s : SmallAt S (joint η ε) a)
    (r : ∀ t ∈ S, Both (A t) c (η t) (ε t)) :
    ∃! B, Follows L B ∧ EqOn A B J ∧ (∀ t, Reading (B t) c) ∧ Rigid B :=
  observed_window d inc p s r

open Realization

theorem T64_hidden (hj : J.OrdConnected) (ne : J.Nontrivial) (h : LocalRank A J)
    (inc : S ⊆ J) (p : ∀ t ∈ S, 0 ≤ η t) (s : SmallAt S (joint η ε) a)
    (r : ∀ t ∈ S, Both (A t) c (η t) (ε t)) :
    ∃! B, Model B ∧ EqOn A B J ∧ (∀ t, Reading (B t) c) ∧ Rigid B :=
  model_window hj ne h inc p s r

theorem T64_profile {f : ℝ → ℝ} (ha : ∀ t, AnalyticAt ℝ A t) (hf : ∀ t, AnalyticAt ℝ f t)
    (s : SmallAt S ε a) (r : ∀ t ∈ S, Sample (A t) (f t) (ε t)) :
    (∀ t, Reading (A t) (f t)) ∧ ∀ u w, (A u).rank = (A w).rank :=
  T40 ha hf (near_hits ha (hf a) s r)

end Unified.Paper
