import SymmetryOrder.Kasner.Signals
import SymmetryOrder.Kasner.ScaleLaw

noncomputable section

open Real Set MeasureTheory
open scoped ENNReal

namespace SymmetryOrder.Kasner

/-!
# One extra nonlinear symmetry gain and the early reference

The decoder knows the proper time and reference length. It first
selects the unique ordered exponent triple from a scalar determinant.
A bad datum returns none. Neither energy nor a reference answer is used.
-/

open Rate Rate.Directions Directional

def decode (a : ℝ) : Option Sector :=
  open Classical in
  if h : ∃ u, (powers u).det = a then some h.choose else none

theorem inverse (u : Sector) : decode (powers u).det = some u := by
  have h : ∃ v, (powers v).det = (powers u).det := ⟨u,rfl⟩
  rw [decode,dif_pos h]
  exact congrArg some (separate (Powers.det_injective h.choose_spec))

def recover (t : Time) (l R i a : ℝ) := decode (invariant l (R/(t:ℝ)) i a)
def predict (t : Time) (l R i a G z : ℝ) :=
  (recover t l R i a).map fun u => (powers u).energy G z

variable (p q : Measure Sector) [IsProbabilityMeasure p] [IsProbabilityMeasure q]
    (s t : Time) (h : p ≠ q) {l R : ℝ} (hl : 0 < l) (hr : 0 < R)
include h hl hr

theorem exact_reading (u : Sector) :
    recover t l R (saved p q s) (signal p q l u t R).1 = some u := by
  rw [recover,decoded p q s t h hl hr,inverse]

theorem forecast (u : Sector) (G z : ℝ) :
    predict t l R (saved p q s) (signal p q l u t R).1 G z =
      some ((powers u).energy G z) := by
  rw [predict,exact_reading p q s t h hl hr]
  rfl

theorem calibrated_forecast (u : Sector) {G z : ℝ} (hg : 0 < G) (hz : 0 < z)
    (d : ℝ → ℝ → ℝ) {L : ℝ → ℝ → Rule} (test : (powers u).check G z L) :
    (predict t l R (saved p q s) (signal p q l u t R).1 G z).map ENNReal.ofReal =
      some (total ((powers u).sweep z d L) (Icc 0 (2*π))) := by
  rw [forecast p q s t h hl hr,((powers u).measurement hg hz d test).1]
  rfl

end SymmetryOrder.Kasner
