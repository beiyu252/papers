import SymmetryOrder.Directional.Extrema
import SymmetryOrder.Directional.VacuumMeter
import SymmetryOrder.Rate.Planar

noncomputable section

open Real Set Filter Topology MeasureTheory
open scoped Interval ENNReal

namespace SymmetryOrder.Directional.Berger.Ensemble

open Rate Rate.Directions Hopf Output
open Axes (Six)

/-!
# A common conserved reference and no time interval of constant total

This conclusion is about the seven-setting experiment itself.
The comparison time can be taken arbitrarily near the chosen event.
-/

variable {Ω : Type*} [MeasurableSpace Ω] [StandardBorelSpace Ω] {J : Set ℝ}
    (M : Ensemble Ω J) (p q : Measure Ω) [IsProbabilityMeasure p] [IsProbabilityMeasure q]
    (s : J) (H c : Six ℝ) (G : ℝ) (x : Ω)

def totalRead (t : J) :=
  let v := M.orbit x
  let P := M.view.instrument p q t
  let i := M.view.base p q s H c
  let d := fun (_ : Unit) (z : ℝ) => tilt (z/2)/v.a t
  low (survey P G i (v.a t) (v.b t) (v.U t) (v.V t) d) (Icc 0 π)

variable (sep : p ≠ q) (hg : 0 < G)
include sep hg

theorem decodes (t : J) :
    let v := M.orbit x
    let E := M.totalRead p q s H c G x t
    E < ⊤ ∧ E.toReal = reading G v.a v.b v.U v.V t := by
  let v := M.orbit x
  let d := fun (_ : Unit) (z : ℝ) => tilt (z/2)/v.a t
  let F := fun (_ : Unit) (z : ℝ) => answer G (R (v.a t) (v.b t) z)
  have e : M.totalRead p q s H c G x t =
      ENNReal.ofReal (energy G (v.a t) (v.b t) (v.U t) (v.V t)) :=
    (M.chain p q s t H c sep hg x F d (fun _ _ => tests _ _)).2.2.2.2.1
  dsimp only
  rw [e]
  refine ⟨ENNReal.ofReal_lt_top,ENNReal.toReal_ofReal ?_⟩
  unfold energy peak
  positivity

theorem drift (vac : M.Λ = 0) (op : IsOpen J) (t : J) {ε : ℝ} (he : 0 < ε) :
    let E := M.totalRead p q s H c G x
    let i := M.view.base p q s H c
    0 < i ∧
    (∀ u : J, ∀ K b, Axes.S (M.view.instrument p q u) K b +
      Axes.O (M.view.instrument p q u) K b = i) ∧
    ∃ u : J, |(u:ℝ)-t| < ε ∧ (E u).toReal ≠ (E t).toReal := by
  refine ⟨M.view.positive p q s H c sep,M.view.equal p q s H c,?_⟩
  let v := M.orbit x
  have inside := op.mem_nhds t.property
  have f : ∀ᶠ u in 𝓝 (t:ℝ), At v.a v.b v.U v.V (M.N u) 0 u := by
    filter_upwards [inside] with u hu
    rw [← vac]
    exact M.vacuum x u hu
  by_contra no
  apply no_plateau hg f
  filter_upwards [inside,Metric.ball_mem_nhds (t:ℝ) he] with u hu hb
  rw [← (M.decodes p q s H c G x sep hg ⟨u,hu⟩).2,← (M.decodes p q s H c G x sep hg t).2]
  exact Classical.byContradiction fun ne =>
    no ⟨⟨u,hu⟩,show |u-t| < ε by rwa [← Real.dist_eq],ne⟩

end SymmetryOrder.Directional.Berger.Ensemble
