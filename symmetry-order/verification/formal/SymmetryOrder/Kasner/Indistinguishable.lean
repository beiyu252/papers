import SymmetryOrder.Kasner.Contrast
import SymmetryOrder.Kasner.Signals

noncomputable section

open Real Set MeasureTheory

namespace SymmetryOrder.Kasner

/-!
# An entire time series is not a history state

The final geometry is supplied at the common unit slice. The other
data cover all positive times. Absolute scale R in the gain experiment
is independently variable. The changing directional sizes individually
are not included in the collapsed data.
-/

open Directional

def volume (P : Powers) (t : Time) :=
  scale P.p t * scale P.q t * scale P.r t

def expansion (P : Powers) (t : Time) (R : ℝ) :=
  Axes.theta (P.probe 0 (R/(t:ℝ)))

abbrev Observations := (ℝ × ℝ × ℝ) × (Time → ℝ) ×
    (Time → ℝ → ℝ) × (Time → ℝ → ℝ × ℝ)

variable (p q : Measure Sector) [IsProbabilityMeasure p] [IsProbabilityMeasure q]

def data (u : Sector) : Observations :=
  ((powers u).sizes 1, volume (powers u), expansion (powers u), signal p q 0 u)

theorem coincide (h : p ≠ q) (u v : Sector) : data p q u = data p q v := by
  have a (P : Powers) : volume P = fun t : Time => (t:ℝ) := by
    funext t
    exact P.volume t.property
  have b (P : Powers) : expansion P = fun (t : Time) R => R/(t:ℝ)/3 := by
    funext t R
    exact (P.ordinary _).1
  rw [data,data,Powers.unit,Powers.unit,a,a,b,b,blind p q h u v]

theorem no_factor (h : p ≠ q) {G M : ℝ} (hg : 0 < G) (hm : 0 < M)
    (f : Observations → ℝ) :
    ∃ u : Sector, (powers u).energy G 1 > M * f (data p q u) ∨
      f (data p q u) > M * (powers u).energy G 1 := by
  obtain ⟨u,he⟩ := unbounded hg (M^2)
  by_contra! hv
  have hi := (hv ref).1
  have lo := (hv u).2
  rw [coincide p q h ref u] at hi
  linarith only [he,hi,mul_le_mul_of_nonneg_left lo hm.le]

theorem all_times (s : Time) (h : p ≠ q) {G : ℝ} (hg : 0 < G) (M : ℝ) :
    ∃ u : Sector, 0 < saved p q s ∧ data p q ref = data p q u ∧
      (∀ t : Time, (powers ref).ric t = 0 ∧ (powers u).ric t = 0 ∧
        (∀ K c, Axes.S (apparatus.instrument p q t) K c +
          Axes.O (apparatus.instrument p q t) K c = saved p q s)) ∧
      0 < (powers u).energy G 1 ∧ M * (powers u).energy G 1 < (powers ref).energy G 1 := by
  obtain ⟨u,he⟩ := unbounded hg M
  exact ⟨u,(transfer p q s s h).2.1,coincide p q h ref u,
    fun t => ⟨(powers ref).vacuum t.property,(powers u).vacuum t.property,
      (transfer p q s t h).2.2.2⟩,(powers u).positive_energy hg one_pos,he⟩

end SymmetryOrder.Kasner
