import SymmetryOrder.Directional.Ensemble
import SymmetryOrder.Directional.HopfDetector
import SymmetryOrder.Directional.EventTest

noncomputable section

open Real Set MeasureTheory
open scoped Interval ENNReal

namespace SymmetryOrder.Directional.Berger.Ensemble

open Prediction Prediction.Classical Rate Rate.Directions Hopf
open Axes (Six)

/-!
# The experiment and the vacuum solution in a single statement

The preparation laws calibrate the instrument. Its geometric input
belongs to the indicated actual history x. Expectation over x would
describe a different measurement.
-/

variable {Ω : Type*} [MeasurableSpace Ω] [StandardBorelSpace Ω] {J : Set ℝ}
    (M : Ensemble Ω J) (p q : Measure Ω) [IsProbabilityMeasure p] [IsProbabilityMeasure q]
    (s t : J) (H c : Six ℝ)

theorem chain {W : Type*} [Nonempty W] (h : p ≠ q) {G : ℝ} (hg : 0 < G)
    (x : Ω) (F : W → ℝ → Rule) (d : W → ℝ → ℝ)
    (f : ∀ w u, Tests G (R ((M.orbit x).a t) ((M.orbit x).b t) u) (F w u)) :
    let v := M.orbit x
    let i := M.view.base p q s H c
    let P := M.view.instrument p q t
    let m := survey P G i (v.a t) (v.b t) (v.U t) (v.V t) d
    let E := low m (Icc 0 π)
    (∀ u : J, ∀ μ ν : Measure Ω, μ.map (M.snap u) = ν.map (M.snap u) → μ = ν) ∧
    (∀ u : J, ∀ K b, Axes.S (M.view.instrument p q u) K b + Axes.O (M.view.instrument p q u) K b = i) ∧
    0 < i ∧ m = Hopf.profile F d (v.a t) (v.b t) (v.U t) (v.V t) ∧
    E = ENNReal.ofReal (energy G (v.a t) (v.b t) (v.U t) (v.V t)) ∧
    E = ENNReal.ofReal (gravity G M.Λ (v.a t) (v.b t)
      (squared i (tap P (v.a t) (v.U t) (v.V t))/(v.a t)^2)) ∧
    E = ENNReal.ofReal (peak (v.a t) (v.b t)^3 / G *
      |M.Λ/3 + (contrast v.a v.b v.U v.V M.Λ s +
        ∫ z in (s:ℝ)..(t:ℝ), source v.a v.b v.U v.V M.N z)/v.a t^3|) := by
  have hp := M.view.positive p q s H c h
  have e := M.view.equal p q s H c
  have out := two_methods (M.view.instrument p q t) hp (e t) hg (M.vacuum x t t.property) F d f
  have sub := M.region.uIcc_subset s.property t.property
  have flow := forecast G (fun z hz => M.vacuum x z (sub hz)) (M.clock.mono sub)
  exact ⟨M.view.determines,e,hp,out.1,out.2.1,out.2.2,out.2.1.trans (congrArg ENNReal.ofReal flow)⟩

end SymmetryOrder.Directional.Berger.Ensemble
