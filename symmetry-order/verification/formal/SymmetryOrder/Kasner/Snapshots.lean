import SymmetryOrder.Kasner.Metric
import SymmetryOrder.Directional.View

noncomputable section

open Real Set MeasureTheory

namespace SymmetryOrder.Kasner

/-!
# A measurable observation before the choice of preparation

One marked contracting rate already separates the ordered family.
It comes from a ruler at the slice, never from a prior label,
a gravitational integral or a conserved calibration.
-/

open Directional

abbrev Sector := Ioi (1:ℝ)
abbrev Time := Ioi (0:ℝ)
scoped instance sectorBorel : StandardBorelSpace Sector := measurableSet_Ioi.standardBorel

def powers (u : Sector) := family u u.property

theorem ratio (u : Sector) : (powers u).r / (powers u).p = u := parameter u.property

theorem separate : Function.Injective powers := by
  intro u v h
  apply Subtype.ext
  exact (ratio u).symm.trans (by rw [h,ratio])

def ruler (t : Time) (u : Sector) := rate (powers u).q t

theorem regular (t : Time) : Continuous (ruler t) := by
  change Continuous (fun u : Sector => (-(u:ℝ)/den u)/(t:ℝ))
  exact (continuous_subtype_val.neg.div (by unfold den; fun_prop)
    (fun u => (den_pos _).ne')).div_const _

theorem detects (t : Time) : Function.Injective (ruler t) := by
  intro u v h
  have e : (powers u).q = (powers v).q := (div_left_inj' t.property.ne').mp h
  apply separate
  apply Powers.det_injective
  rw [Powers.value,Powers.value,e]

def apparatus : View Sector ℝ Time where
  snap := ruler
  observe t := (regular t).measurable
  inject := detects

variable (p q : Measure Sector) [IsProbabilityMeasure p] [IsProbabilityMeasure q]

def saved (s : Time) := apparatus.base p q s 0 0

set_option maxHeartbeats 600000 in
theorem transfer (s t : Time) (h : p ≠ q) :
    (∀ μ ν : Measure Sector, μ.map (ruler t) = ν.map (ruler t) → μ = ν) ∧
    0 < saved p q s ∧ (apparatus.instrument p q t).I = saved p q s ∧
    ∀ K c, Axes.S (apparatus.instrument p q t) K c +
      Axes.O (apparatus.instrument p q t) K c = saved p q s := by
  have eq := apparatus.equal p q s 0 0 t
  exact ⟨apparatus.determines t,apparatus.positive p q s 0 0 h,
    (Axes.formula _ 0 0).2.2.symm.trans (eq 0 0),eq⟩

end SymmetryOrder.Kasner
