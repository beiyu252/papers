import SymmetryOrder.Rate.OptimalPair
import SymmetryOrder.Rate.RodSignal

noncomputable section

open Real Set MeasureTheory Filter Topology
open scoped ENNReal

namespace SymmetryOrder.Rate.Shape.Sharp

/-!
# From round-slice rates to the scalar in the optimization problem

At a round visit only radius, volume speed and the signed
trace-free coefficient are passed to the cut measurements.
-/

open Lens

variable {Y L : Type*} [MeasurableSpace L] (S : Family Y L)
    {P : Type} [Motion P] (p : P) {t G : ℝ}

def event (G t : ℝ) :=
  Directions.low (fun y u => let b := S.leaf y u
    scale p t / (2*G) * √b.area * (∫ x, cutSignal p t (b.frame x) ∂b.face)) (Icc 0 π)

def value (G t : ℝ) := (event S p G t).toReal

theorem exact_event (d : S.Axes) (w : Rates) (c : S.smooth w)
    (hg : 0 < G) (ha : 0 < scale p t) (hf : f p t = 0)
    (hv : speed p t = w.v) {k : ℝ} (hk : k = 1 ∨ k = -1)
    (hs : anisotropy p t = k*w.s) :
    let E := if k = 1 then w.target else w.reverse
    X p t = (fun _ => scale p t) ∧ R p t = (fun x => scale p t*sin x) ∧
    event S p G t = ENNReal.ofReal (scale p t/G*E) ∧
    value S p G t = scale p t/G*E := by
  have he : event S p G t = S.E w (scale p t/(2*G)) k := by
    unfold event
    rw [identified p w hv hs]
    rfl
  have pos : 0 < w.target := by linarith [w.sizes.1]
  have rev : 0 < w.reverse := by unfold Rates.reverse; positivity
  have eq := Family.exact_pair d w (by positivity : 0 < scale p t/(2*G)) c
  refine ⟨funext fun x => by simp [X,W,hf],funext fun x => by simp [R,W,hf],?_⟩
  have aux : event S p G t = ENNReal.ofReal
      (scale p t/G*(if k = 1 then w.target else w.reverse)) := by
    rcases hk with rfl|rfl
    · rw [he,eq.1,if_pos rfl]
      congr 1
      ring
    · rw [he,eq.2,if_neg (by norm_num : (-1:ℝ) ≠ 1)]
      congr 1
      ring
  refine ⟨aux,?_⟩
  rw [value,aux,ENNReal.toReal_ofReal]
  split <;> positivity

end SymmetryOrder.Rate.Shape.Sharp
