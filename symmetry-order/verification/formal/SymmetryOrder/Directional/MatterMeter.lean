import SymmetryOrder.Directional.MatterHistory
import SymmetryOrder.Directional.MatterTransport
import SymmetryOrder.Directional.HopfDetector
import SymmetryOrder.Rate.Planar

noncomputable section

open Real Set MeasureTheory
open scoped Interval ENNReal

namespace SymmetryOrder.Directional.Berger.Matter.Sample

open Prediction Rate Rate.Directions Hopf
open Axes (Six)

variable {Ω : Type*} [MeasurableSpace Ω] [StandardBorelSpace Ω] {J : Set ℝ}
    (M : Sample Ω J) (p q : Measure Ω) [IsProbabilityMeasure p] [IsProbabilityMeasure q]
    (s t : J) (H c : Six ℝ)

/-!
# A detector calibrated once for a whole coupled history

One comparison covers the statistical experiment, the reconstructed
curvature on each torus, total variation and stress transport.
-/

variable (G : ℝ) (x : Ω)

def seen (t : J) :=
  let v := M.path x
  let i := M.view.base p q s H c
  let d := fun (_ : Unit) (z : ℝ) => tilt (z/2)/v.a t
  survey (M.view.instrument p q t) G i (v.a t) (v.b t) (v.U t) (v.V t) d

def totalRead (t : J) := low (M.seen p q s H c G x t) (Icc 0 π)

def Outcome : Prop :=
    let v := M.path x
    let i := M.view.base p q s H c
    let P := M.view.instrument p q t
    let E := M.totalRead p q s H c G x t
    let L := v.dust M.Λ t
    let D := v.light t
    (∀ u : J, ∀ μ ν : Measure Ω, μ.map (M.view.snap u) = ν.map (M.view.snap u) → μ = ν) ∧
    (∀ u : J, ∀ K b,
      Axes.S (M.view.instrument p q u) K b + Axes.O (M.view.instrument p q u) K b = i) ∧
    0 < i ∧ M.seen p q s H c G x t () = curve (point G (v.a t) (v.b t) (v.U t) (v.V t)) ∧
    E = ENNReal.ofReal (energy G (v.a t) (v.b t) (v.U t) (v.V t)) ∧
    E = ENNReal.ofReal (gravity G (M.Λ+L+D) (v.a t) (v.b t)
      (squared i (tap P (v.a t) (v.U t) (v.V t))/(v.a t)^2)) ∧
    E = ENNReal.ofReal (peak (v.a t) (v.b t)^3 / G *
      |M.Λ/3 + (contrast v.a v.b v.U v.V M.Λ s +
        ∫ z in (s:ℝ)..(t:ℝ), v.flow M.N M.Λ z)/v.a t^3|)

theorem chain (h : p ≠ q) (hg : 0 < G) :
    M.Outcome p q s t H c G x := by
  let v := M.path x
  let i := M.view.base p q s H c
  let P := M.view.instrument p q t
  let d := fun (_ : Unit) (z : ℝ) => tilt (z/2)/v.a t
  let F := fun (_ : Unit) (z : ℝ) => answer G (R (v.a t) (v.b t) z)
  have hp := M.view.positive p q s H c h
  have e := M.view.equal p q s H c
  have f (w : Unit) (z : ℝ) : Tests G (R (v.a t) (v.b t) z) (F w z) := tests _ _
  have eq : M.seen p q s H c G x t = Hopf.profile F d (v.a t) (v.b t) (v.U t) (v.V t) :=
    funext fun w => funext fun z => reconstruct_all P hp (e t) (f w z) _ _ _ _
  have g := Hopf.whole hg F d f (v.U t) (v.V t)
  have ht : M.totalRead p q s H c G x t =
      ENNReal.ofReal (energy G (v.a t) (v.b t) (v.U t) (v.V t)) := by
    rw [totalRead,eq,g.2]
  have sub := M.region.uIcc_subset s.property t.property
  have flow := Path.forecast G (fun z hz => M.coupled x z (sub hz)) (M.clock.mono sub)
  refine ⟨M.view.determines,e,hp,(congrFun eq ()).trans (g.1 ()),ht,?_,
    ht.trans (congrArg ENNReal.ofReal flow)⟩
  have pi : P.I = i := (Axes.formula P 0 0).2.2.symm.trans (e t 0 0)
  have hh : squared i (tap P (v.a t) (v.U t) (v.V t))/(v.a t)^2 = v.U t^2 := by
    rw [tap,horizontal_rod,← pi,(P.inverse (pi.symm ▸ hp) _).2.1,mul_pow,
      mul_div_cancel_left₀ _ (pow_ne_zero _ (M.coupled x t t.property).ah.ne')]
  exact ht.trans (congrArg ENNReal.ofReal (by rw [hh,v.instantaneous G M.Λ]))

end SymmetryOrder.Directional.Berger.Matter.Sample
