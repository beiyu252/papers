import SymmetryOrder.Rate.Ends
import SymmetryOrder.Directional.View

noncomputable section

open Real Set MeasureTheory
open scoped ENNReal

namespace SymmetryOrder.Directional.Outer

open Radial Prediction Rate

variable {a G : ℝ} (ha : 0 < a) (hg : 0 < G)

/-!
# A finite-radius experiment separating two noncompact, static Einstein systems

The reference is determined by the instantaneous spatial data at
one radius. Neither a total mass nor a boundary observation is used.
-/

def scene (t : ℝ) (k : Bool) : EinsteinInput G :=
  if k then (LogStar.centralProfile ha hg).clock.sample t
  else (Plummer.centralProfile ha hg).clock.sample t

def now (t : ℝ) (k : Bool) := (scene ha hg t k).q (a^3)

theorem plummer (t : ℝ) :
    1 - now ha hg t false ^ 2 = 1/(16 * √2) := by
  change 1 - (Plummer.sample ha hg).q (a^3)^2 = _
  rw [(Plummer.centralProfile ha hg).match_q _ (pow_pos ha 3),radius_of_cube ha.le]
  change 2*a^2*(1/(16*a^2*(1+(a/a)^2)*√(1+(a/a)^2))) = _
  rw [div_self ha.ne',one_pow,show (1:ℝ)+1=2 by norm_num]
  field_simp

theorem logarithmic (t : ℝ) :
    1 - now ha hg t true ^ 2 = 1/(16 * (1+log 2)) := by
  change 1 - (LogStar.sample ha hg).q (a^3)^2 = _
  rw [(LogStar.centralProfile ha hg).match_q _ (pow_pos ha 3),radius_of_cube ha.le]
  change 2*a^2*(1/(16*a^2*(1+(a/a)^2)*LogStar.ell (a/a))) = _
  rw [LogStar.ell,div_self ha.ne',one_pow,show (1:ℝ)+1=2 by norm_num]
  have hl := Real.log_pos (by norm_num : (1:ℝ)<2)
  field_simp

theorem gap (t : ℝ) : now ha hg t false ^ 2 < now ha hg t true ^ 2 := by
  have e := Real.one_sub_inv_le_log_of_pos (by norm_num : (0:ℝ)<2)
  have h : √2 < 1+log 2 := by
    have hs : √2 < 3/2 := by
      nlinarith [Real.sq_sqrt (by norm_num : (0:ℝ)≤2)]
    linarith
  have hh := one_div_lt_one_div_of_lt (show 0 < 16*√2 by positivity)
    (mul_lt_mul_of_pos_left h (by norm_num : (0:ℝ)<16))
  rw [← plummer ha hg t,← logarithmic ha hg t] at hh
  linarith

theorem separates (t : ℝ) : Function.Injective (now ha hg t) := by
  intro k l e
  cases k <;> cases l
  · rfl
  · exact False.elim ((gap ha hg t).ne (congrArg (fun z : ℝ => z^2) e))
  · exact False.elim ((gap ha hg t).ne (congrArg (fun z : ℝ => z^2) e.symm))
  · rfl

def view : View Bool ℝ ℝ :=
  ⟨now ha hg,fun _ => measurable_of_countable _,separates ha hg⟩

end SymmetryOrder.Directional.Outer
