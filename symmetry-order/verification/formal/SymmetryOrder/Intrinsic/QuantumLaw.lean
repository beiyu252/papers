import SymmetryOrder.Intrinsic.Reach

noncomputable section

namespace SymmetryOrder.Intrinsic.Operator

open Prediction Rate Rate.Tomography Directional
open Directional.Axes (Six)

/-!
# Nonlinear probes on both sides of a history comparison

The quantum test uses precisely the same class of state pairs as
the history identification question, including pairs that may
become indistinguishable on restriction.
-/

variable {A B : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
    [Ring B] [StarRing B] [Algebra ℝ B] [StarModule ℝ B]

def pair (p q ω : State A) (C H : Six (selfAdjoint A)) (a : ℝ) :=
  sym ω (observe p q) C H a + ord ω (observe p q) C H a

def Universal (b : B →⋆ₐ[ℝ] A) := ∀ p q ω : State A, ∀ C H a C' H' a',
  pair p q ω C H a =
    pair (restrictState p b) (restrictState q b) (restrictState ω b) C' H' a'

theorem criterion (b : B →⋆ₐ[ℝ] A) (h : bounded A) :
    Universal b ↔ determines b := by
  rw [← Intrinsic.criterion b h]
  constructor
  · intro e p q X Y c d
    simpa only [pair,sum,Intrinsic.sum] using e p q p 0 0 0 0 0 0
  intro e p q ω C H a C' H' a'
  simpa only [pair,sum,Intrinsic.sum] using e p q 0 0 0 0

def initial (p q ω : State A) (j : ℝ → B →⋆ₐ[ℝ] A)
    (r : ℝ) (C H : Six (selfAdjoint B)) (a : ℝ) :=
  pair (restrictState p (j r)) (restrictState q (j r)) (restrictState ω (j r)) C H a

theorem kept (p q ω : State A) (j : ℝ → B →⋆ₐ[ℝ] A) (sep : distinguish p q)
    (h : bounded A) (law : ∀ t, Universal (j t)) (r : ℝ)
    (C H : Six (selfAdjoint B)) (a : ℝ) :
    let i := initial p q ω j r C H a
    0 < i ∧ (∀ t C' H' a', initial p q ω j t C' H' a' = i) ∧
    (∀ t Y b, port (restrictState ω (j t)) (detector p q j t) Y b +
      other (restrictState ω (j t)) (detector p q j t) Y b = i) ∧
    (∀ t K d, gain (detector p q j t) K d = i) := by
  have e (t : ℝ) (X Y : Six (selfAdjoint B)) (s : ℝ) :
      initial p q ω j t X Y s = (observe p q).I :=
    (law t p q ω 0 0 0 X Y s).symm.trans (sum ω _ _ _ _)
  have z (t : ℝ) : (detector p q j t).I = (observe p q).I :=
    (sum (restrictState ω (j t)) (detector p q j t) 0 0 0).symm.trans (e t 0 0 0)
  dsimp only
  rw [e r]
  exact ⟨Tomography.signal _ _ h sep,e,fun t Y b => (keep _ _ Y b).trans (z t),
    fun t K d => (Intrinsic.sum _ K d).trans (z t)⟩

end SymmetryOrder.Intrinsic.Operator
