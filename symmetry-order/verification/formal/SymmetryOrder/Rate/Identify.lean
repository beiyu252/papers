import SymmetryOrder.Rate.Minimax

noncomputable section

namespace SymmetryOrder.Rate.Tomography

open Prediction Margin

/-!
# Universal conservation from uniqueness of histories in distribution

The physical input tests only equality of expectations. It mentions
neither prediction losses nor spatial rates, energy, or generators
of time evolution. The converse does not need bounded observations.
-/

variable {A B : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
    [Ring B] [StarRing B] [Algebra ℝ B] [StarModule ℝ B]
    (j : B →⋆ₐ[ℝ] A)

theorem necessary (law : Test.law j) : determines j := by
  intro p q ha x
  let r := (p.ev x - q.ev x)/2
  have gap : p.ev x - q.ev x = 2*r := by dsimp [r]; ring
  by_contra h
  have hr : 0 < r^2 := sq_pos_of_ne_zero (div_ne_zero (sub_ne_zero.mpr h) two_ne_zero)
  obtain ⟨b,hb⟩ := (Test.iff_all j).mp law (Test.pool p q) x (r^2) hr
  exact hb.not_ge (pooled j x r p q ha gap b)

theorem uniform (h : bounded A) (unique : determines j) (x : selfAdjoint A)
    {δ : ℝ} (hδ : 0 < δ) :
    ∃ b : selfAdjoint B, ∀ p : State A, Test.noise p (Test.lift j b - x) < δ := by
  by_contra! hn
  have hp := Real.sqrt_pos.2 hδ
  have ho : obstruction j x (Real.sqrt δ) := by
    simpa only [obstruction,Real.sq_sqrt hδ.le] using hn
  obtain ⟨p,q,agree,gap⟩ := (minimax j x _ h hp).1.mp ho
  linarith [unique p q agree x]

theorem complete (h : bounded A) (unique : determines j) (p : State A) :
    Test.complete p j := by
  intro x δ hδ
  obtain ⟨b,hb⟩ := uniform j h unique x hδ
  exact ⟨b,hb p⟩

theorem equivalent (h : bounded A) : Test.law j ↔ determines j :=
  ⟨necessary j,fun u => (Test.iff_all j).mpr (complete j h u)⟩

theorem conserve {D : Type*} [Ring D] [StarRing D] [Algebra ℝ D] [StarModule ℝ D]
    (k : D →⋆ₐ[ℝ] A) (h : bounded A) (u : determines j) (v : determines k)
    (p q : State A) (x y : ℝ) :
    let P := observe (restrictState p j) (restrictState q j)
    let Q := observe (restrictState p k) (restrictState q k)
    P.even x + P.odd x = Q.even y + Q.odd y :=
  (((equivalent j h).2 u) p q 0 x).symm.trans (((equivalent k h).2 v) p q 0 y)

end SymmetryOrder.Rate.Tomography
