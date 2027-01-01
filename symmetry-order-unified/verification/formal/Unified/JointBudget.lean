import Unified.ReferenceDistance

/-! Separate matrix and scalar errors need only be small together.
The common witness in the converse is close to a rigid reference
both in matrix distance and in the entropy deficit. -/
noncomputable section
namespace Unified.Nearby

open Set Filter Topology Matrix SymmetryOrderLaw Contact Tolerance
open scoped ComplexOrder Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]
  {L : Mat I →ₗ[ℝ] Mat I} {A : ℝ → Mat I} {X Y : Mat I}
  {a c δ : ℝ} {f g ε : ℝ → ℝ} {J S : Set ℝ}

open Sampling Window Realization

variable {η : ℝ → ℝ}

def Both (X : Mat I) (c r e : ℝ) : Prop :=
  ∃ Y : Mat I, energy (X-Y) ≤ r^2 ∧ Close Y c e

def joint (η ε : ℝ → ℝ) (t : ℝ) := max (η t) (ε t)

theorem combine (p : 0 ≤ a) (h : Both X c a δ) : Sample X c (max a δ) := by
  obtain ⟨Y,d,v,b⟩ := h
  exact ⟨Y,d.trans (pow_le_pow_left₀ p (le_max_left _ _) _),v,b.trans (le_max_right _ _)⟩

theorem choose_witness (p : 0 ≤ δ) (h : Close X c (max a δ)) (z : Reading Y c)
    (r : energy (X-Y) ≤ (max a δ)^2) : Both X c a δ := by
  rcases le_total a δ with w|w
  · rw [max_eq_right w] at h
    exact ⟨X,by simp [energy,sq_nonneg],h⟩
  rw [max_eq_left w] at r
  obtain ⟨v,e⟩ := z
  exact ⟨Y,r,v,by simpa only [e,sub_self,abs_zero] using p⟩

variable {N : Type} [Fintype N] [DecidableEq N]

theorem pair_control {x : ℝ → N → ℂ} {h : (N → ℂ) →ₗ[ℝ] ℂ}
    (hx : ∀ t i, ‖x t i‖ = 1) (hh : ∀ t, ‖h (x t)‖ ≤ 1)
    {a b : ℝ} (hz : h (x a) = 0) (hn : h (x b) ≠ 0)
    (hit : ∀ t ∈ S, ‖h (x t)‖ ≤ ε t) :
    ∃ g : (N → ℂ) →ₗ[ℝ] ℂ, ∃ c : ℝ, (∀ t, State (path x g t) ∧ (path x g t).PosDef) ∧
      ¬ Rigid (path x g) ∧ (∀ t, Reading (path x 0 t) c) ∧
      ∀ t ∈ S, Close (path x g t) c (ε t) ∧ energy (path x g t - path x 0 t) ≤ ε t ^ 2 := by
  obtain ⟨c,δ,pδ,d,ok⟩ := gain_control N
  let g := δ • h
  have ne : g (x b) ≠ 0 := smul_ne_zero pδ.ne' hn
  have norm (t) : ‖g (x t)‖ = δ * ‖h (x t)‖ := by
    rw [show g (x t) = δ • h (x t) from rfl,norm_smul,Real.norm_eq_abs,abs_of_pos pδ]
  have red (t) : ‖g (x t)‖ ≤ ‖h (x t)‖ := by
    rw [norm]
    exact mul_le_of_le_one_left (norm_nonneg _) d
  have lim (t) : ‖g (x t)‖ ≤ 1 := by
    rw [norm]
    exact (mul_le_of_le_one_left (norm_nonneg _) d).trans (hh t)
  have z : g (x a) = 0 := by change δ • h (x a) = 0; rw [hz,smul_zero]
  refine ⟨g,c,definite hx lim,distinct hx z ne,?_,fun t ht => ⟨?_,?_⟩⟩
  · intro t
    have q : Close (path x 0 t) c 0 := by
      apply phase_control (hx t) (h := 0) (by simp)
      simpa using (ok 0 le_rfl zero_le_one)
    obtain ⟨v,l⟩ := q
    exact ⟨v,sub_eq_zero.mp (abs_nonpos_iff.mp l)⟩
  · apply phase_control (hx t) (lim t)
    rw [norm]
    obtain ⟨w,l⟩ := ok _ (norm_nonneg _) (hh t)
    exact ⟨w,l.trans (hit t ht)⟩
  exact (amplitude_cost (x t) g).trans (pow_le_pow_left₀ (norm_nonneg _)
    ((red t).trans (hit t ht)) 2)

end Unified.Nearby
