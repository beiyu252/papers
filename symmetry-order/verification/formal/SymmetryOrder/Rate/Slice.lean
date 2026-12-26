import SymmetryOrder.Rate.Balanced

noncomputable section

namespace SymmetryOrder.Rate

open Prediction

/-!
# Testing a complete Cauchy slice

Each readout gives a physical observable of the whole solution, with
the same first and second moments in the two preparations. Only a
mean-square approximation property of the image is required. The map
need not have an inverse. No optimal score is assumed to exist.
-/

variable {A B C : Type*} [AddCommGroup A] [AddCommGroup B] [AddCommGroup C]
    [Module ℝ A] [Module ℝ B] [Module ℝ C]

/-- The argument uses the parallelogram identity of the *cost*,
independently of labels, cut energy and the choice of rate. -/
def Quadratic (P : Experiment A) : Prop :=
  ∀ x y, P.trial.cost (x+y) + P.trial.cost (x-y) =
    2*P.trial.cost x + 2*P.trial.cost y

structure Slice (P : Experiment A) (Q : Experiment B) where
  read : B → A
  mean : ∀ b, P.trial.signal (read b) = Q.trial.signal b
  noise : ∀ b, P.trial.cost (read b) = Q.trial.cost b

namespace Slice

variable {P : Experiment A} {Q : Experiment B} {U : Experiment C}
    (s : Slice P Q)

/-- This condition refers solely to the pooled second moment of
differences of observables. No information or energy appears here. -/
def dense : Prop :=
  ∀ a, ∀ ε : ℝ, 0 < ε → ∃ b, P.trial.cost (a - s.read b) < ε

theorem exact_data (h : Function.Surjective s.read) : s.dense := by
  intro a ε he
  obtain ⟨b,rfl⟩ := h a
  exact ⟨b,by rwa [sub_self,P.trial.zero]⟩

theorem equal_gain (b : B) : P.trial.gain (s.read b) = Q.trial.gain b := by
  rw [Trial.gain,Trial.gain,s.mean,s.noise]

include s in
theorem restrict : Q.trial.total ≤ P.trial.total :=
  Trial.processing _ _ s.read s.mean (fun b => (s.noise b).le)

theorem mirror (p : Quadratic P) (a b : A) :
    P.trial.gain b + P.trial.gain (a+(a-b)) =
    2*P.trial.gain a - 2*P.trial.cost (a-b) := by
  have h := p a (a-b)
  rw [sub_sub_cancel] at h
  simp only [Trial.gain,map_add,map_sub]
  linarith

theorem deficit (p : Quadratic P) (a : A) (b : B) :
    P.trial.total - Q.trial.total ≤
    2*(P.trial.total - P.trial.gain a) + 2*P.trial.cost (a-s.read b) := by
  have h := mirror p a (s.read b)
  rw [s.equal_gain] at h
  linarith [P.trial.universal (a+(a-s.read b)),Q.trial.universal b]

theorem full (p : Quadratic P) (hs : s.dense) : Q.trial.total = P.trial.total := by
  refine le_antisymm s.restrict ?_
  have h : P.trial.total ≤ (P.trial.total+Q.trial.total)/2 := by
    apply Trial.sym_le
    intro a _
    by_contra! ha
    obtain ⟨b,hb⟩ := hs a (P.trial.gain a - (P.trial.total+Q.trial.total)/2)
      (sub_pos.mpr ha)
    linarith [s.deficit p a b]
  linarith

theorem conserved (r : Slice P U) (p : Quadratic P)
    (hs : s.dense) (hr : r.dense) (a b c d : ℝ) :
    Q.S a b + Q.O a b = U.S c d + U.O c d := by
  rw [Q.sum,U.sum,Experiment.I,Experiment.I,s.full p hs,r.full p hr]

theorem baseline (r : Slice P U) (p : Quadratic P)
    (hs : s.dense) (hr : r.dense) (a b : ℝ) :
    Q.S a b + Q.O a b = U.I := by
  rw [← U.sum 1 0]
  exact s.conserved r p hs hr a b 1 0

/-- Exact gluing of restrictions. -/
def chain (r : Slice Q U) (s : Slice P Q) : Slice P U where
  read := s.read ∘ r.read
  mean c := (s.mean _).trans (r.mean c)
  noise c := (s.noise _).trans (r.noise c)

theorem chain_exact (r : Slice Q U) (hs : Function.Surjective s.read)
    (hr : r.dense) (hl : ∀ a b, s.read (a-b) = s.read a - s.read b) :
    (chain r s).dense := by
  intro a ε he
  obtain ⟨b,rfl⟩ := hs a
  obtain ⟨c,hc⟩ := hr b ε he
  refine ⟨c,?_⟩
  change P.trial.cost (s.read b - s.read (r.read c)) < ε
  rwa [← hl,s.noise]

end Slice

end SymmetryOrder.Rate
