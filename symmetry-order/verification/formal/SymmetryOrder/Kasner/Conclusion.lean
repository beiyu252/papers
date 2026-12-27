import SymmetryOrder.Kasner.Indistinguishable
import SymmetryOrder.Kasner.Recovery
import SymmetryOrder.Kasner.FirstPower
import SymmetryOrder.Kasner.LastPower

noncomputable section

open Real Set Filter Topology MeasureTheory
open scoped ENNReal

namespace SymmetryOrder.Kasner

/-!
# A single implication from time slices to calibrated variation

The explicit vacuum geometry fixes the observable ruler. Injectivity,
time transfer, decoding and calibrated variation appear as conclusions.
The last assertions concern proper time in the open region t > 0.
-/

open Rate Rate.Directions Directional

variable (p q : Measure Sector) [IsProbabilityMeasure p] [IsProbabilityMeasure q]

set_option maxHeartbeats 650000 in
theorem full (s t : Time) (h : p ≠ q) {l R G : ℝ} (hl : 0 < l) (hr : 0 < R) (hg : 0 < G)
    (u : Sector) :
    let P := powers u
    let i := saved p q s
    let a := (signal p q l u t R).1
    (∀ z : Time, P.ric z = 0 ∧ (∀ μ ν : Measure Sector,
      μ.map (ruler z) = ν.map (ruler z) → μ = ν) ∧
      ∀ K c, Axes.S (apparatus.instrument p q z) K c +
        Axes.O (apparatus.instrument p q z) K c = i) ∧
    0 < i ∧ recover t l R i a = some u ∧
    (∀ z : Time, ∀ d L, P.check G z L →
      (predict t l R i a G z).map ENNReal.ofReal =
        some (total (P.sweep z d L) (Icc 0 (2*π)))) ∧
    StrictAntiOn (P.energy G) (Ioi 0) ∧
    Tendsto (fun z : ℝ => P.energy G z * z^P.decay) (𝓝[>] 0)
      (𝓝 (P.factor G*((4*P.r-P.p)/8))) ∧
    Tendsto (fun z : ℝ => P.energy G z * z^P.finalExponent) atTop
      (𝓝 ((√2)^3/G * (-P.q) * P.r)) :=
  ⟨fun z => ⟨(powers u).vacuum z.property,(transfer p q s z h).1,
    (transfer p q s z h).2.2.2⟩,(transfer p q s s h).2.1,
    exact_reading p q s t h hl hr u,
    fun z d _ test => calibrated_forecast p q s t h hl hr u hg z.property d test,
    (powers u).decreasing hg,(powers u).early_limit G,(powers u).late_limit G⟩

end SymmetryOrder.Kasner
