import SymmetryOrder.Directional.VacuumUnique
import SymmetryOrder.Directional.Standing
import SymmetryOrder.Directional.MatterHistory

noncomputable section

open Real Set
open scoped Interval

namespace SymmetryOrder.Directional.Berger.Matter.Standing

open Hopf
/-!
# A nontrivial pair of isolated static histories

An antipodal pair of phases yields the same geometry and stress
at all times. It gives distinct complete preparations.
-/

def phase (x : Bool) : ℝ := if x then π else 0

variable {a b : ℝ} (ha : 0 < a) (hb : 0 < b) (lt : b < a)

include ha hb lt

theorem amp : 0 < amplitude a b := by
  have hp := (order ha hb lt.le).1
  have ht : twist a b < 1/a := by unfold twist; field_simp; exact lt
  unfold amplitude
  exact mul_pos (by norm_num) (sqrt_pos.mpr
    (sub_pos.mpr (pow_lt_pow_left₀ ht hp.le (by decide : (2:ℕ) ≠ 0))))

theorem apart : (path a b 0).read 0 ≠ (path a b π).read 0 := by
  intro e
  have k := congrFun e .B
  change (path a b 0).B 0 = (path a b π).B 0 at k
  norm_num [path,angle] at k
  linarith [amp ha hb lt]

theorem distinguish (x y : Bool)
    (h : ∀ t ∈ (univ : Set ℝ), (path a b (phase x)).read t = (path a b (phase y)).read t) :
    x = y := by
  cases x <;> cases y
  · rfl
  · exact False.elim (apart ha hb lt (h 0 (mem_univ _)))
  · exact False.elim (apart ha hb lt (h 0 (mem_univ _)).symm)
  · rfl

def sample : Sample Bool univ where
  path x := path a b (phase x)
  N _ := 1
  Λ := lambda a b
  region := ordConnected_univ
  clock := continuousOn_const
  coupled x s _ := solves ha hb lt.le (phase x) s
  separate := distinguish ha hb lt
  observe _ _ := measurable_of_countable _

theorem same_metric (t : ℝ) :
    let p := (sample ha hb lt).path
    (p false).toOrbit.snapshot t = (p true).toOrbit.snapshot t ∧ (p false).read t ≠ (p true).read t ∧
    (p false).light t = (p true).light t ∧
    (p false).dust (lambda a b) t = (p true).dust (lambda a b) t := by
  refine ⟨rfl,?_,(energy ha hb lt.le _ t).trans (energy ha hb lt.le _ t).symm,
    (density ha hb lt.le _ t).trans (density ha hb lt.le _ t).symm⟩
  exact fun h => Bool.false_ne_true ((sample ha hb lt).view.inject ⟨t,mem_univ _⟩ h)

theorem stress_same (t : ℝ) :
    let p := (sample ha hb lt).path
    stress ((p false).E t) ((p false).B t) = stress ((p true).E t) ((p true).B t) := by
  have h := (same_metric ha hb lt t).2.2.1
  unfold Path.light at h
  dsimp only
  rw [components,components,h]

end SymmetryOrder.Directional.Berger.Matter.Standing
