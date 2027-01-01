import Unified.PaperTolerance

/-! Exact tests for two independent error functions. -/
noncomputable section
namespace Unified.Paper

open Set Filter Topology Module Matrix SymmetryOrderLaw Contact Window
open scoped ComplexOrder Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I] {L : End ℝ (Mat I)}
  {A : ℝ → Mat I} {J S : Set ℝ} {a b c : ℝ} {η ε : ℝ → ℝ}

open Tolerance Nearby

theorem T65 (hj : J.OrdConnected) (ne : J.Nontrivial) (inc : S ⊆ J)
    (bd : Bornology.IsBounded S) (p : ∀ t ∈ S, 0 ≤ η t) (q : ∀ t ∈ S, 0 ≤ ε t) :
    (Decides J S η ε ↔ ∃ a, SmallAt S (joint η ε) a) ∧
    (Hidden J S η ε ↔ ∃ a, SmallAt S (joint η ε) a) :=
  Nearby.sharp hj ne inc bd p q

theorem T65_pair (bd : Bornology.IsBounded S) (p : ∀ t ∈ S, 0 ≤ η t) (q : ∀ t ∈ S, 0 ≤ ε t)
    (n : ¬ ∃ a, SmallAt S (joint η ε) a) :
    ∃ m : ℕ, Nearby.Pair (Sampling.Space (Fin m)) S η ε :=
  obstruction bd p q n

theorem T66 (hj : J.OrdConnected) (ne : J.Nontrivial) (inc : S ⊆ J)
    (bd : Bornology.IsBounded S) (p : ∀ t ∈ S, 0 ≤ η t) (q : ∀ t ∈ S, 0 ≤ ε t) :
    (Decides J S η ε ↔ Determines S (joint η ε)) ∧
    (Determines S (joint η ε) ↔ ∀ f : ℝ → ℝ, (∀ t, AnalyticAt ℝ f t) →
      (∀ t ∈ S, |f t| ≤ joint η ε t) → ∀ t, f t = 0) := by
  have r : ∀ t ∈ S, 0 ≤ joint η ε t := fun t h => (p t h).trans (le_max_left _ _)
  exact ⟨(T65 hj ne inc bd p q).1.trans (polynomial_test bd r).symm,analytic_test bd r⟩

theorem T67 (hj : J.OrdConnected) (ne : J.Nontrivial) (inc : S ⊆ J)
    (bd : Bornology.IsBounded S) (p : ∀ t ∈ S, 0 ≤ η t) (q : ∀ t ∈ S, 0 ≤ ε t)
    (an : ∀ a ∈ closure S, AnalyticAt ℝ η a) (bn : ∀ a ∈ closure S, AnalyticAt ℝ ε a) :
    Decides J S η ε ↔ {t | t ∈ S ∧ η t = 0 ∧ ε t = 0}.Infinite :=
  (T65 hj ne inc bd p q).1.trans (analytic_zeros bd p q an bn)

theorem T67_positive (hj : J.OrdConnected) (ne : J.Nontrivial) (inc : S ⊆ J)
    (bd : Bornology.IsBounded S) (h : S.Infinite) :
    ∃ ε : ℝ → ℝ, (∀ t, 0 < ε t) ∧ Decides J S ε ε := by
  obtain ⟨u,p,s⟩ := positive_choice bd h
  have q : ∀ t ∈ S, 0 ≤ u t := fun t _ => (p t).le
  exact ⟨u,p,(T65 hj ne inc bd q q).1.mpr s⟩

theorem T67_power (hj : J.OrdConnected) (ne : J.Nontrivial) (inc : S ⊆ J)
    (bd : Bornology.IsBounded S) (p : ∀ t ∈ S, 0 ≤ η t) (q : ∀ t ∈ S, 0 ≤ ε t)
    {K : ℝ} (pos : 0 < K) (m : ℕ) (le : ∀ t ∈ S, K * |t-b|^m ≤ joint η ε t) :
    ¬ Decides J S η ε :=
  mt (T65 hj ne inc bd p q).1.mp (power_fails pos m le)

end Unified.Paper
