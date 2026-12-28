import SymmetryOrder.Reaction.Pipeline
import SymmetryOrder.Reaction.Branches

noncomputable section

open Real Set MeasureTheory

namespace SymmetryOrder.Reaction.Cell.Twin

/-!
# A noncommuting source. The time derivative of the force is needed

The initial geometry, acceleration, mean stress and all three
directional pressure variances coincide. The next response separates
the two solutions.
-/

def D : Coupling :=
  ⟨⟨0,0⟩,⟨1,(1,0,0)⟩,⟨1,(0,1,0)⟩,⟨1,0⟩⟩

def seed (i : Bool) : Phase := ((1,1,1),(0,1,3),(0,0,if i then 1 else -1))

theorem visible {y : Tri} (h : positive y) : responsive D y := by
  refine ⟨(1,0,0),?_⟩
  intro v
  have k := congrArg (fun a : Tri => a.2.2) v
  simp [wedge,arm,K,D] at k
  exact h.2.1.ne' k

theorem good (i : Bool) : valid D (seed i) := by
  cases i <;> norm_num [valid,seed,positive,ball,pair,density,invVol,expansion,
    D,Meter.mean,inner3,sq_components]

theorem radiation {y r : Tri} (h : positive y) (s : ball r) :
    let p := pressure D y r
    0 ≤ p.1 ∧ 0 ≤ p.2.1 ∧ 0 < p.2.2 ∧ density D y r = theta p := by
  have a := (abs_le.mp (bounds s).1).1
  have b := (abs_le.mp (bounds s).2.1).1
  have n := npos h
  simp [density,expansion,pressure,D,Meter.mean,inner3,theta]
  exact ⟨mul_nonneg (mul_pos n h.1).le (by linarith),
    mul_nonneg (mul_pos n h.2.1).le (by linarith),mul_pos n h.2.2,by ring⟩

theorem coincidence (i : Bool) :
    pressure D (seed i).1 (seed i).2.2 = (1,1,1) ∧
    (field D (seed i)).2.1 = (1,-3,-11) ∧
    (test D (seed i) (good i)).arm.dispersion (seed i).2.2 = 1 ∧
    excess (seed i).2.1 = 36/5 ∧
    inner3 (seed i).2.1 (pressure D (seed i).1 (seed i).2.2) = 4 := by
  cases i <;> norm_num [pressure,seed,D,invVol,field,accel,theta,density,expansion,
    Meter.mean,inner3,test,force,scaled,Meter.dispersion,sq_components,unequal]

def flip (i : Bool) : Tri := if i then (2,-2,0) else (-2,2,0)

theorem observe (i : Bool) :
    slopes D (field D (seed i)).2.2 = flip i := by
  cases i <;> norm_num [seed,D,field,turn,wedge,K,slopes,inner3,flip]

theorem witnesses :
    ∃ J : Set ℝ, ∃ F : Family D J Bool, 0 ∈ J ∧
      (∀ a, F.path a 0 = seed a) ∧ ∀ t ∈ J, F.visibility t := by
  have g : Function.Injective seed := by
    intro a b hab
    cases a <;> cases b <;> first | rfl | norm_num [seed] at hab
  obtain ⟨J,F,h,e⟩ := realize seed good g
  exact ⟨J,F,h,e,fun _ ht i => visible (F.periods i _ ht)⟩

end SymmetryOrder.Reaction.Cell.Twin
