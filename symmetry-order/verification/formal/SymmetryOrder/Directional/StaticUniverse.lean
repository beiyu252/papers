import SymmetryOrder.Directional.ClockStates
import SymmetryOrder.Directional.MatterMeter

noncomputable section

open Real Set
open scoped Interval

namespace SymmetryOrder.Directional.Berger.Matter.Standing

open Hopf
open MeasureTheory Prediction.Classical
open scoped ENNReal

/-!
# A closed example with fixed lengths and nonstationary fields

The whole result uses actual preparations, a measured reference,
one fixed scan, and no energy datum.
-/

def left := Measure.dirac false
def right := Measure.dirac true
instance : IsProbabilityMeasure left := by unfold left; infer_instance
instance : IsProbabilityMeasure right := by unfold right; infer_instance

theorem event_pair : left.real {false} = 1 ∧ right.real {false} = 0 := by
  simp [Measure.real,left,right]

theorem distinct : left ≠ right := by
  intro h
  have he := event_pair.1
  rw [h,event_pair.2] at he
  exact zero_ne_one he

theorem control : (Rate.observe (state left) (state right)).I = 1/2 := by
  apply le_antisymm (Rate.Experiment.bounds _).2
  have h := event left right (measurableSet_singleton false)
  rwa [event_pair.1,event_pair.2,sub_zero,one_pow] at h

def fixed (G a b : ℝ) := peak a b^3/G * (twist a b)^2

variable {a b G : ℝ} (ha : 0 < a) (hb : 0 < b) (lt : b < a) (hg : 0 < G)

include ha hb lt hg

theorem positive : 0 < fixed G a b := by
  have hp := (order ha hb lt.le).1
  unfold fixed peak
  positivity

theorem observe_all (s t : (univ : Set ℝ)) (x : Bool) (H c : Axes.Six ℝ) :
    let M := sample ha hb lt
    let T := M.totalRead left right s H c G x
    let u := M.view.instrument left right t
    M.view.base left right s H c = 1/2 ∧
    Axes.S u 0 0 + Axes.O u 0 0 = 1/2 ∧
    T t = ENNReal.ofReal (fixed G a b) ∧
    0 < T t ∧ T t < ⊤ ∧ T t = T s := by
  let M := sample ha hb lt
  have eq (r : (univ : Set ℝ)) : M.totalRead left right s H c G x r =
      ENNReal.ofReal (fixed G a b) := by
    have e := (M.chain left right s r H c G x distinct hg).2.2.2.2.1
    have v : Hopf.energy G a b 0 0 = fixed G a b := by
      rw [Hopf.energy,psi,zero_mul,add_zero,abs_of_nonneg (sq_nonneg _)]
      rfl
    exact e.trans (congrArg ENNReal.ofReal v)
  refine ⟨(M.view.history left right s H c).trans control,
    (M.view.history left right t 0 0).trans control,eq t,?_,?_,(eq t).trans (eq s).symm⟩
  · exact (ENNReal.ofReal_pos.mpr (positive ha hb lt hg)).trans_eq (eq t).symm
  · exact (eq t).trans_lt ENNReal.ofReal_lt_top

end SymmetryOrder.Directional.Berger.Matter.Standing
