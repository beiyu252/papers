import Unified.AmplitudeLine

/-! A single finite-dimensional linear orbit passes all the
approximate tests, yet has nonconstant spectrum. -/
noncomputable section
namespace Unified.Tolerance

open Set Filter Topology Matrix SymmetryOrderLaw Contact
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]
  {L : Mat I →ₗ[ℝ] Mat I} {A : ℝ → Mat I}
  {a c : ℝ} {f g ε : ℝ → ℝ} {J S : Set ℝ}


open Sampling
open scoped ComplexOrder

variable {N : Type} [Fintype N] [DecidableEq N]

theorem phase_control {z : N → ℂ} (hz : ∀ i, ‖z i‖ = 1)
    {h : (N → ℂ) →ₗ[ℝ] ℂ} (hb : ‖h z‖ ≤ 1) {c d : ℝ}
    (q : Close (pack (axis N ‖h z‖)) c d) :
    Close (pack (attach h z)) c d := by
  have v := valid (bounds hz hb)
  obtain ⟨r,hr,e⟩ := reduce_phase hz h
  rw [e] at v ⊢
  obtain ⟨w,l⟩ := q
  have eq := (same_values (X := ⟨_,v⟩) (Y := ⟨_,w⟩) (phases hr v w)).2
  change entropyRead _ v = entropyRead _ w at eq
  exact ⟨v,by rw [eq]; exact l⟩

theorem attenuated_orbit {x : ℝ → N → ℂ} {h : (N → ℂ) →ₗ[ℝ] ℂ}
    (hx : ∀ t i, ‖x t i‖ = 1) (hh : ∀ t, ‖h (x t)‖ ≤ 1)
    {a b : ℝ} (hz : h (x a) = 0) (hn : h (x b) ≠ 0)
    (hit : ∀ t ∈ S, ‖h (x t)‖ ≤ ε t) :
    ∃ g : (N → ℂ) →ₗ[ℝ] ℂ, ∃ c : ℝ, (∀ t, State (path x g t) ∧ (path x g t).PosDef) ∧
      ¬ Rigid (path x g) ∧ ∀ t ∈ S, Close (path x g t) c (ε t) := by
  obtain ⟨c,δ,pδ,d,ok⟩ := gain_control N
  let g := δ • h
  have ne : g (x b) ≠ 0 := smul_ne_zero pδ.ne' hn
  have norm (t) : ‖g (x t)‖ = δ * ‖h (x t)‖ := by
    rw [show g (x t) = δ • h (x t) from rfl,norm_smul,Real.norm_eq_abs,abs_of_pos pδ]
  have lim (t) : ‖g (x t)‖ ≤ 1 := by
    rw [norm]
    exact (mul_le_of_le_one_left (norm_nonneg _) d).trans (hh t)
  have z : g (x a) = 0 := by change δ • h (x a) = 0; rw [hz,smul_zero]
  refine ⟨g,c,definite hx lim,distinct hx z ne,fun t ht => ?_⟩
  apply phase_control (hx t) (lim t)
  rw [norm]
  obtain ⟨w,l⟩ := ok _ (norm_nonneg _) (hh t)
  exact ⟨w,l.trans (hit t ht)⟩

theorem counter (bd : Bornology.IsBounded S) (pos : ∀ t ∈ S, 0 ≤ ε t)
    (n : ¬ ∃ a, SmallAt S ε a) :
    ∃ (m : ℕ) (L : Mat (Space (Fin m)) →ₗ[ℝ] Mat (Space (Fin m)))
      (A : ℝ → Mat (Space (Fin m))) (c : ℝ), Follows L A ∧
      (∀ t, State (A t) ∧ (A t).PosDef) ∧ ¬ Rigid A ∧
      ∀ t ∈ S, Close (A t) c (ε t) := by
  obtain ⟨m,h,b,⟨a,ha⟩,⟨u,hu⟩,hit⟩ := small_clock bd pos n
  obtain ⟨g,c,v,k,e⟩ := attenuated_orbit (clock_norm _) b ha hu hit
  exact ⟨m,_,_,c,dynamics (clock_deriv m) g,v,k,e⟩

end Unified.Tolerance
