import SymmetryOrder.Directional.MatterPath
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv

noncomputable section

open Real Set
open scoped Interval

namespace SymmetryOrder.Directional.Berger.Matter.Standing

open Hopf

/-!
# Static lengths with a time-dependent source-free electromagnetic field

Choose a ≥ b > 0, giving x=1/a and y=b/a². The Maxwell phase
rotates at angular frequency 2y. Both comoving matter sources
obey the dominant energy condition.
-/

def amplitude (a b : ℝ) := 2 * √((1/a)^2-(twist a b)^2)
def lambda (a b : ℝ) := 2*(1/a)^2 - (twist a b)^2
def angle (a b c t : ℝ) := 2*twist a b*t+c

def path (a b c : ℝ) : Path where
  a := fun _ => a
  b := fun _ => b
  U := fun _ => 0
  V := fun _ => 0
  E := fun t => amplitude a b * sin (angle a b c t)
  B := fun t => amplitude a b * cos (angle a b c t)

variable {a b : ℝ} (ha : 0 < a) (hb : 0 < b) (hab : b ≤ a) (c t : ℝ)

theorem rotation (a b c t : ℝ) :
    HasDerivAt (path a b c).E (2*twist a b * (path a b c).B t) t ∧
    HasDerivAt (path a b c).B (-2*twist a b * (path a b c).E t) t := by
  have k : HasDerivAt (angle a b c) (2*twist a b) t := by
    simpa only [angle,mul_one] using
      (((hasDerivAt_id' t).const_mul (2*twist a b)).add_const c)
  constructor
  · convert k.sin.const_mul (amplitude a b) using 1
    simp only [path]
    ring
  · convert k.cos.const_mul (amplitude a b) using 1
    simp only [path]
    ring

include ha hb hab

theorem order : 0 < twist a b ∧ twist a b ≤ 1/a := by
  unfold twist
  exact ⟨by positivity,by field_simp; exact hab⟩

theorem energy : (path a b c).light t = 2*((1/a)^2-twist a b^2) := by
  have ht := order ha hb hab
  have hp := sub_nonneg.mpr (pow_le_pow_left₀ ht.1.le ht.2 2)
  simp only [Path.light,path,rho,amplitude,mul_pow,sq_sqrt hp]
  linear_combination 2*((1/a)^2-twist a b^2)*sin_sq_add_cos_sq (angle a b c t)

theorem density : (path a b c).dust (lambda a b) t = 2*twist a b^2 := by
  rw [Path.dust,energy ha hb hab]
  simp only [path,Path.x,Path.y,Y,residual,lambda]
  ring

theorem solves : (path a b c).On 1 (lambda a b) t := by
  have f : (path a b c).acc (lambda a b) t = 0 := by
    rw [Path.acc,accelU,density ha hb hab]
    rw [← Path.light,energy ha hb hab]
    simp only [path,Path.x,Path.y,Y,dU,lambda]
    ring
  have g : (path a b c).vert (lambda a b) t = 0 := by
    rw [Path.vert,accelV,density ha hb hab]
    rw [← Path.light,energy ha hb hab]
    simp only [path,Path.y,Y,dV,lambda]
    ring
  refine ⟨one_pos,ha,hb,?_,?_,?_,?_,?_,?_⟩
  · simpa [path] using hasDerivAt_const t a
  · simpa [path] using hasDerivAt_const t b
  · rw [f,mul_zero]
    exact hasDerivAt_const t _
  · rw [g,mul_zero]
    exact hasDerivAt_const t _
  · simpa [path,Path.y,Y,de] using (rotation a b c t).1
  · simpa [path,Path.y,Y,db] using (rotation a b c t).2

theorem moving (lt : b < a) :
    0 < deriv (path a b 0).E 0 ∧ (path a b 0).U t = 0 ∧ (path a b 0).V t = 0 := by
  have hp := (order ha hb hab).1
  have ht : twist a b < 1/a := by unfold twist; field_simp; exact lt
  have hr : 0 < (1/a)^2 - twist a b^2 :=
    sub_pos.mpr (pow_lt_pow_left₀ ht hp.le (by decide : (2:ℕ) ≠ 0))
  refine ⟨?_,rfl,rfl⟩
  rw [(rotation a b 0 0).1.deriv]
  simp only [path,angle,mul_zero,add_zero,cos_zero,amplitude]
  positivity

end SymmetryOrder.Directional.Berger.Matter.Standing
