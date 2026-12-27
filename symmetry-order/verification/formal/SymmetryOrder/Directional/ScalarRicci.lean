import SymmetryOrder.Directional.NoGo
import SymmetryOrder.Directional.Ricci

noncomputable section

open Real Filter Set Topology

namespace SymmetryOrder.Directional.Branch

open Berger

/-!
# All sixteen trace-reversed Einstein equations for the branching example

In a flat comoving orthonormal frame all spatial structure constants
vanish. The T³ identifications are translations. The two matter entries
below are the density and pressure of the canonical homogeneous scalar.
-/

def stress (b t : ℝ) :=
  let ρ := density (φ b t) (speed b t)
  let p := pressure (φ b t) (speed b t)
  diagonal ((ρ+3*p)/2) ((ρ-p)/2) ((ρ-p)/2)

def ricci (b t : ℝ) :=
  ric (rate b t) (rate b t) 0 0 (deriv (rate b) t) (deriv (rate b) t) 0 0

theorem full (b t : ℝ) : ricci b t = stress b t := by
  rw [ricci,Berger.tensor,(d_rate b t).deriv]
  have h := balance b t
  unfold density at h
  simp only [stress,density,pressure]
  congr 1 <;> linarith

open Prediction Rate
open Axes (Six)

theorem isolated_pair {s b c : ℝ} (hs : s ≤ b) (hb : b < c) (K H a d : Six ℝ) :
    let P := observe (Point.atPoint (past s b)) (Point.atPoint (past s c))
    let Q := observe (Point.atPoint (past c b)) (Point.atPoint (past c c))
    (∀ t, ricci b t = stress b t ∧ ricci c t = stress c t) ∧
    EinsteinScalar (scale b) (rate b) (φ b) (speed b) ∧
    EinsteinScalar (scale c) (rate c) (φ c) (speed c) ∧
    (∀ t ≤ s, data t b = data t c) ∧ (∀ x y, |pressure x y| ≤ density x y) ∧
    Axes.S P K a + Axes.O P K a = 0 ∧ Axes.S Q H d + Axes.O Q H d = 1/2 :=
  ⟨fun t => ⟨full _ t,full _ t⟩,obstruction hs hb K H a d⟩

end SymmetryOrder.Directional.Branch
