import SymmetryOrder.Rate.Identify
import SymmetryOrder.Rate.Visible
import SymmetryOrder.Rate.Bridge

noncomputable section

namespace SymmetryOrder.Rate.Tomography

open Prediction Margin

/-!
# A positive calibration reference from distinguishable preparations

Only inequality of a pair of expectation values is needed.
Positivity of a gain is distinct from positivity of a mass.
-/

variable {A B : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
    [Ring B] [StarRing B] [Algebra ℝ B] [StarModule ℝ B]

def distinguish (p q : State A) := ∃ x : selfAdjoint A, p.ev x ≠ q.ev x

theorem signal (p q : State A) (h : bounded A) (sep : distinguish p q) :
    0 < (observe p q).I := by
  obtain ⟨x,hx⟩ := sep
  obtain ⟨s,_,hs⟩ := h x
  let r := (p.ev x-q.ev x)/2
  have hr : r ≠ 0 := div_ne_zero (sub_ne_zero.mpr hx) two_ne_zero
  have hl : 0 < max s 1 := zero_lt_one.trans_le (le_max_right _ _)
  have gap : p.ev x - q.ev x = 2*r := by dsimp [r]; ring
  have hd := visible p q x gap hl (widen hs (le_max_left _ _))
  exact lt_of_lt_of_le (by positivity) hd

theorem reference_pos (p q : State A) (j : B →⋆ₐ[ℝ] A) (h : bounded A)
    (sep : distinguish p q) (u : determines j) (z : ℝ) :
    0 < reference (observe (restrictState p j) (restrictState q j)) z := by
  have e := (equivalent j h).mpr u p q 0 z
  unfold reference
  rw [← e,Experiment.panel]
  exact signal p q h sep

theorem reference_iff (p q : State A) (j : B →⋆ₐ[ℝ] A) (h : bounded A)
    (u : determines j) (z : ℝ) :
    0 < reference (observe (restrictState p j) (restrictState q j)) z ↔ distinguish p q := by
  refine ⟨fun hp => ?_,fun d => reference_pos p q j h d u z⟩
  by_contra hn
  have eq : agree j p q := by
    intro b
    exact Classical.byContradiction fun ne => hn ⟨Test.lift j b,ne⟩
  unfold reference at hp
  rw [Experiment.panel,invisible eq] at hp
  exact lt_irrefl _ hp

end SymmetryOrder.Rate.Tomography
