import SymmetryOrder.Kasner.Absolute
import SymmetryOrder.Kasner.SharpError

noncomputable section

open Real Set MeasureTheory

namespace SymmetryOrder.Kasner.Noise

/-!
# Matching upper and lower rates for a deterministic observer

The observer receives both reported gains at every allowed setting,
with a componentwise absolute error. A selector uses just one entry.
No measurability, probability law for errors or bit budget is imposed.
-/

abbrev Readings := Time → ℝ → ℝ → ℝ × ℝ

variable (p q : Measure Sector) [IsProbabilityMeasure p] [IsProbabilityMeasure q]

def consistent (ε : ℝ) (u : Sector) (Y : Readings) : Prop :=
  ∀ t : Time, ∀ l ≥ 0, ∀ R ≥ 0,
    let a := signal p q l u t R
    let b := Y t l R
    |a.1-b.1| ≤ ε ∧ |a.2-b.2| ≤ ε

def chooseAt (ε G z : ℝ) : ℝ :=
  open Classical in
  if e : ∃ v, |sample p q v-z| ≤ ε then (powers e.choose).energy G 1 else 0

def estimate (ε G : ℝ) (Y : Readings) := chooseAt p q ε G (Y ⟨1,by norm_num⟩ 1 1).1

variable (s : Time) (h : p ≠ q)
include h

theorem upper {G ε : ℝ} (hg : 0 < G) (u : Sector) (Y : Readings)
    (ok : consistent p q ε u Y) :
    |(powers u).energy G 1-estimate p q ε G Y| ≤ 2*common G*√(5*ε/saved p q s) := by
  let z := (Y ⟨1,by norm_num⟩ 1 1).1
  have hu : |sample p q u-z| ≤ ε := (ok ⟨1,by norm_num⟩ 1 one_pos.le 1 one_pos.le).1
  have ex : ∃ v, |sample p q v-z| ≤ ε := ⟨u,hu⟩
  change |(powers u).energy G 1-chooseAt p q ε G z| ≤ _
  rw [chooseAt,dif_pos ex]
  exact diameter p q s h hg u _ z hu ex.choose_spec

theorem unavoidable {G ε : ℝ} (hg : 0 < G) (he : 0 < ε)
    (small : 4*ε ≤ 3*saved p q s) (a : Readings → ℝ) :
    ∃ u Y, consistent p q ε u Y ∧
      floorFactor G / 4 * √(ε/(3*saved p q s)) < |(powers u).energy G 1-a Y| := by
  obtain ⟨u,v,hu,hv,gap⟩ := separation p q s h he hg small
  let Y : Readings := fun t l R => baseline (saved p q s) l (R/(t:ℝ))
  have swap (z : Sector) (e : fits p q s ε z) : consistent p q ε z Y := by
    intro t l hl R hr
    exact ⟨(e t l hl R hr).1.le,(e t l hl R hr).2.le⟩
  by_contra! bad
  have a₁ := (abs_le.mp (bad u Y (swap u hu))).2
  have a₂ := (abs_le.mp (bad v Y (swap v hv))).1
  linarith only [gap,a₁,a₂]

end SymmetryOrder.Kasner.Noise
