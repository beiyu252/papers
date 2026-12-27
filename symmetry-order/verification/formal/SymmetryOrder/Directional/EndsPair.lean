import SymmetryOrder.Directional.Profiles
import SymmetryOrder.Directional.OuterMeter

noncomputable section

open Real Set MeasureTheory
open scoped ENNReal

namespace SymmetryOrder.Directional.Outer

open Radial Prediction Rate

variable {a G : ℝ} (ha : 0 < a) (hg : 0 < G)

/-!
# Two physically distinguished histories and one conserved contrast

The two possible geometries are separated at radius a, before the
energy calculation. All history laws are recovered from that reading.
The outward reading supplies independent spatial data in each world.
-/

open Axes (Six)

theorem quiet (s t : ℝ) (k : Bool) :
    (scene ha hg s k).g = (scene ha hg t k).g ∧
    (scene ha hg s k).q = (scene ha hg t k).q := by
  cases k <;> exact ⟨rfl,rfl⟩

theorem finite (t : ℝ) : (scene ha hg t false).energy = ENNReal.ofReal (a/(16*G)) := by
  have h := ((finite_prediction ha hg).2.1 t).1
  have e := (EinsteinInput.reports_iff _ _).mp h
  rw [EinsteinInput.energy_eq]
  exact ((Data.reports_iff _ _).mp e).2

theorem infinite (t : ℝ) : (scene ha hg t true).energy = ∞ :=
  ((infinite_prediction ha hg).2.2.2.2 t).1

variable (p q : Measure Bool) [IsProbabilityMeasure p] [IsProbabilityMeasure q]

theorem compare (s t : ℝ) (hp : p ≠ q) :
    let M := view ha hg
    let i := M.base p q s 0 0
    let U := M.instrument p q t
    (∀ v, ∀ μ ν : Measure Bool, μ.map (now ha hg v) = ν.map (now ha hg v) → μ = ν) ∧
    (∀ k, (scene ha hg s k).g = (scene ha hg t k).g) ∧
    0 < i ∧ (∀ K c, Axes.S U K c + Axes.O U K c = i) ∧
    (∀ c, Axes.S U 0 c = i/(1+Axes.square (-c))) ∧ Axes.O U 0 0 = 0 ∧
    result U G i (scene ha hg t false) = ENNReal.ofReal (a/(16*G)) ∧
    result U G i (scene ha hg t true) = ∞ ∧
    (∀ z > 0, 0 < (scene ha hg t true).ρ z) ∧
    (∃ B : ℝ≥0∞, B < ∞ ∧ ∀ v r, 0 < r → (scene ha hg v true).sum r ≤ B) := by
  let M := view ha hg
  have h := M.positive p q s 0 0 hp
  have e := M.equal p q s 0 0 t
  have z := temporal _ e
  obtain ⟨_,_,dens,bnd,_⟩ := LogStar.infinite_metric ha hg
  exact ⟨fun v => M.determines v,fun k => (quiet ha hg s t k).1,h,e,fun c => (z c).1,
    (z 0).2,(radial _ h e _).trans (finite ha hg t),(radial _ h e _).trans (infinite ha hg t),
    dens t,bnd⟩

end SymmetryOrder.Directional.Outer
