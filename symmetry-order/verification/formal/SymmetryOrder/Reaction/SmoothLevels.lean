import SymmetryOrder.Intrinsic.FlatGate
import SymmetryOrder.Reaction.SpectrumField

noncomputable section

open Real Set
open scoped ContDiff

namespace SymmetryOrder.Reaction.Spectrum

open Intrinsic.Delay

/-!
# Smooth two-sector level splitting

The switch depends on the actual areal scale and a conserved
two-valued sector. The sign of the pressure and the dominant
bound both follow from elementary exponential inequalities.
-/

def cut (j : Bool) (a : ℝ) := if j then expNegInvGlue (a-1) else 0
def curve (j : Bool) (a : ℝ) := a*(1-cut j a/5)
def speed (j : Bool) (a : ℝ) := √(1-cut j a)/2

theorem smooth_cut (j : Bool) : ContDiff ℝ ∞ (cut j) := by
  cases j
  · exact contDiff_const
  · exact expNegInvGlue.contDiff.comp (contDiff_id.sub contDiff_const)

theorem smooth_curve (j : Bool) : ContDiff ℝ ∞ (curve j) :=
  contDiff_id.mul (contDiff_const.sub ((smooth_cut _).div_const 5))

theorem small (j : Bool) (a : ℝ) : 0 ≤ cut j a ∧ cut j a < 1 := by
  cases j
  · simp [cut]
  · by_cases h : a ≤ 1
    · simp [cut, expNegInvGlue.zero_of_nonpos (sub_nonpos.mpr h)]
    · have v := sub_pos.mpr (lt_of_not_ge h)
      simp only [cut,if_true,expNegInvGlue,if_neg v.not_ge]
      exact ⟨(exp_pos _).le,exp_lt_one_iff.mpr (by exact neg_neg_of_pos (by positivity))⟩

theorem running (j : Bool) (a : ℝ) : 0 < speed j a := by
  exact div_pos (sqrt_pos.mpr (sub_pos.mpr (small j a).2)) (by norm_num)

theorem smooth_speed (j : Bool) : ContDiff ℝ ∞ (speed j) :=
  ((contDiff_const.sub (smooth_cut j)).sqrt
    (fun a => (sub_pos.mpr (small j a).2).ne')).div_const 2

theorem level (j : Bool) {a : ℝ} (h : 0 < a) :
    0 < curve j a ∧ curve j a ≤ a := by
  obtain ⟨p,q⟩ := small j a
  rw [curve]
  exact ⟨mul_pos h (by linarith),mul_le_of_le_one_right h.le (by linarith)⟩

theorem off (a : ℝ) : deriv (cut false) a = 0 := (hasDerivAt_const a (0 : ℝ)).deriv

theorem prior (j : Bool) {a : ℝ} (h : a ≤ 1) :
    cut j a = 0 ∧ speed j a = 1/2 ∧ curve j a = a ∧ deriv (cut j) a = 0 := by
  cases j
  · simp [speed,curve,cut,off]
  · have s := expNegInvGlue.zero_of_nonpos (sub_nonpos.mpr h)
    have d := (d_gate (a-1)).comp a ((hasDerivAt_id' a).sub_const 1)
    rw [s] at d
    have z : deriv (cut true) a = 0 := by
      change deriv (expNegInvGlue ∘ fun t => t-1) a = 0
      rw [d.deriv]
      simp [L]
    simp [speed,curve,cut,s] at z ⊢
    exact z

theorem strict {a : ℝ} (h : 1 < a) :
    speed true a < 1/2 ∧ curve true a < a := by
  have b : 0 < cut true a := by
    simp only [cut,if_true,expNegInvGlue,if_neg (sub_pos.mpr h).not_ge]
    exact exp_pos _
  have v : √(1-cut true a) < 1 :=
    (sqrt_lt' one_pos).mpr (by linarith)
  exact ⟨by unfold speed; linarith,
    mul_lt_of_lt_one_right (by linarith) (by linarith)⟩

theorem square (j : Bool) (a : ℝ) :
    3*a*(1+(speed j a)^2) = curve j a*(3+3/4) := by
  rw [curve,speed,div_pow,sq_sqrt (sub_nonneg.mpr (small j a).2.le)]
  ring

end SymmetryOrder.Reaction.Spectrum
