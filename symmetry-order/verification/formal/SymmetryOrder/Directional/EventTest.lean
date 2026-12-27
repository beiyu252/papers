import SymmetryOrder.Directional.Gains
import SymmetryOrder.Rate.TimeSlice
import Mathlib.MeasureTheory.Integral.Bochner.Set

noncomputable section

open MeasureTheory Set
open scoped ENNReal

namespace SymmetryOrder.Directional

open Prediction Prediction.Classical Rate

/-!
# A sharp lower bound from one event

No reference distribution or positive minimum distinguishability
is required. The score takes opposite signs inside and outside B.
-/

variable {Ω : Type*} [MeasurableSpace Ω] {B : Set Ω}

def mark (h : MeasurableSet B) : obs Ω :=
  ⟨B.indicator 1,measurable_const.indicator h,1,by
    intro x
    by_cases hx : x ∈ B <;> simp [hx]⟩

def flag (h : MeasurableSet B) : selfAdjoint (obs Ω) :=
  ⟨mark h + mark h - 1,by
    apply Subtype.ext
    exact star_trivial _⟩

theorem binary (h : MeasurableSet B) :
    (flag h : obs Ω) * flag h = 1 := by
  apply Subtype.ext
  funext x
  change (B.indicator (1 : Ω → ℝ) x + B.indicator 1 x - 1) *
    (B.indicator 1 x + B.indicator 1 x - 1) = 1
  by_cases hx : x ∈ B <;> simp [hx]

variable (p q : Measure Ω) [IsProbabilityMeasure p] [IsProbabilityMeasure q]

theorem average (h : MeasurableSet B) :
    (state p).ev (flag h) = 2*p.real B - 1 := by
  change (state p).ev (mark h + mark h - 1) = _
  rw [map_sub,map_add,(state p).unit,two_mul]
  have e : (state p).ev (mark h) = p.real B := integral_indicator_one h
  rw [e]

theorem event (h : MeasurableSet B) :
    (p.real B-q.real B)^2/2 ≤ (observe (state p) (state q)).I := by
  let P := observe (state p) (state q)
  let r := p.real B-q.real B
  have ht : P.trial.signal (flag h) = r := by
    change ((state p).ev (flag h) - (state q).ev (flag h))/2 = _
    rw [average,average]
    unfold r
    ring
  have hx : P.trial.cost (flag h) = 1 := by
    change ((state p).ev ((flag h : obs Ω) * flag h) +
      (state q).ev ((flag h : obs Ω) * flag h))/2 = _
    rw [binary,(state p).unit,(state q).unit]
    norm_num
  have H := P.trial.universal (r • flag h)
  rw [Trial.gain,P.linear,P.quadratic,hx,ht] at H
  change r^2/2 ≤ P.trial.total/2
  linarith only [H]

theorem different (h : p ≠ q) : 0 < (observe (state p) (state q)).I := by
  by_contra! e
  apply h
  ext B hB
  have ht := (event p q hB).trans e
  have he : p.real B = q.real B := by nlinarith [sq_nonneg (p.real B-q.real B)]
  exact (ENNReal.toReal_eq_toReal_iff' (measure_ne_top _ _) (measure_ne_top _ _)).mp he

end SymmetryOrder.Directional
