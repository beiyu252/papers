import SymmetryOrder.Intrinsic.Triaxial

noncomputable section

open Real Set MeasureTheory

namespace SymmetryOrder.Intrinsic.Torus

open Kasner Prediction Directional Rate

/-!
# Forecasting without a tensor, exponent, or observer label at the receiver

The reference preparation need not be one of the vacuum histories
whose signal is sent. One unbiased gain at any positive clock time
recovers the entire moving curve under the chosen calibration.
-/

variable (p q : Measure Sector) [IsProbabilityMeasure p] [IsProbabilityMeasure q]

def message (t : Time) (u : Sector) :=
  Intrinsic.sym (apparatus.instrument p q t) (rates (powers u) t) (counter 0 0)

def invert (t i a : ℝ) := t^4 * squared i a

def forecast (G k t i a w : ℝ) := mass G k w (invert t i a)

variable {p q} (h : p ≠ q)
include h

theorem conserved (s t : Time) :
    0 < saved p q s ∧ ∀ H c, gain (apparatus.instrument p q t) H c = saved p q s := by
  obtain ⟨_,a,b,_⟩ := transfer p q s t h
  exact ⟨a,fun _ _ => (Intrinsic.sum _ _ _).trans b⟩

theorem recover (s t : Time) (u : Sector) :
    invert t (saved p q s) (message p q t u) = amplitude (powers u) := by
  obtain ⟨a,b⟩ := conserved h s t
  rw [invert,message,Intrinsic.recover _ a b,trace,zero_add,
    zero_pow (by decide : 2 ≠ 0),zero_add,excess]
  exact mul_div_cancel₀ _ (pow_ne_zero _ t.property.ne')

theorem predicts (s t w : Time) (u : Sector) (G k : ℝ) :
    forecast G k t (saved p q s) (message p q t u) w = energy (powers u) G k w := by
  rw [forecast,recover h,law]

theorem separates_histories (t : Time) : Function.Injective (message p q t) := by
  intro u v e
  apply Kasner.separate
  apply separates
  rw [← recover h t t u,← recover h t t v,e]

theorem record (s t : Time) (G k : ℝ) :
    (∀ μ ν : Measure Sector, μ.map (ruler t) = ν.map (ruler t) → μ = ν) ∧
    0 < saved p q s ∧ (∀ H c, gain (apparatus.instrument p q t) H c = saved p q s) ∧
    Function.Injective (message p q t) ∧
    ∀ u : Sector, ∀ w : Time,
      forecast G k t (saved p q s) (message p q t u) w =
      spatialLaw G k ((2*π)^3) 1
        (scale (powers u).p w) (scale (powers u).q w) (scale (powers u).r w)
        (deriv (scale (powers u).p) w) (deriv (scale (powers u).q) w)
        (deriv (scale (powers u).r) w) 0 := by
  have e := conserved h s t
  refine ⟨(transfer p q s t h).1,e.1,e.2,separates_histories h t,?_⟩
  intro u w
  rw [scales _ w.property,forecast,recover h]

end SymmetryOrder.Intrinsic.Torus
