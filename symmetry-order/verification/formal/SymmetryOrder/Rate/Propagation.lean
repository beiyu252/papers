import SymmetryOrder.Rate.CStarScope

noncomputable section

namespace SymmetryOrder.Rate.Tomography

open Prediction Margin

open Filter Topology

/-!
# A sufficient dynamical certificate independent of prediction

The labels may include arbitrary correlations. Each finite stage uses
finitely many inputs per reading. Nothing requires repetition of the
same update, energy data, or a uniform bound on the number of stages.
-/

variable {A B : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
    [Ring B] [StarRing B] [Algebra ℝ B] [StarModule ℝ B]

structure Propagation (j : B →⋆ₐ[ℝ] A) (I : Type*) where
  obs : ℕ → I → selfAdjoint A
  start : ∀ i, ∃ b, obs 0 i = Test.lift j b
  width : ℕ → I → ℕ
  inputs : ∀ n i, Fin (width n i) → I
  update : ∀ n i, (Fin (width n i) → ℝ) → ℝ
  rule : ∀ n i, ∀ p : State A, p.ev (obs (n+1) i) =
    update n i (fun k => p.ev (obs n (inputs n i k)))
  exhaust : ∀ x : selfAdjoint A, ∃ s : ℕ → ℕ × I, ∀ p : State A,
    Tendsto (fun k => p.ev (obs (s k).1 (s k).2)) atTop (𝓝 (p.ev x))

namespace Propagation

variable {I : Type*} {j : B →⋆ₐ[ℝ] A} (d : Propagation j I)

omit [StarModule ℝ A] [StarModule ℝ B] in
theorem forward {p q : State A} (h : agree j p q) (n : ℕ) (i : I) :
    p.ev (d.obs n i) = q.ev (d.obs n i) := by
  induction n generalizing i with
  | zero =>
    obtain ⟨b,hb⟩ := d.start i
    rw [hb]
    exact h b
  | succ n ih =>
    rw [d.rule n i p,d.rule n i q]
    exact congrArg (d.update n i) (funext fun k => ih _)

include d

omit [StarModule ℝ A] [StarModule ℝ B] in
theorem unique : determines j := by
  intro p q h x
  obtain ⟨s,hs⟩ := d.exhaust x
  have e : (fun k => p.ev (d.obs (s k).1 (s k).2)) =
      fun k => q.ev (d.obs (s k).1 (s k).2) := funext fun _ => d.forward h _ _
  exact tendsto_nhds_unique (hs p) (e.symm ▸ hs q)

theorem conserve (h : bounded A) : Test.law j :=
  (equivalent j h).2 d.unique

omit d [StarModule ℝ A] [StarModule ℝ B] in
theorem resolved (he : ∀ x : selfAdjoint A, ∃ b, x = Test.lift j b) :
    determines j := by
  intro p q hp x
  obtain ⟨b,rfl⟩ := he x
  exact hp b

end Propagation

end SymmetryOrder.Rate.Tomography
