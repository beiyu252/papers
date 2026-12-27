import SymmetryOrder.Directional.HopfSweep
import SymmetryOrder.Rate.ClosedTotal
import Mathlib.Analysis.Real.Pi.Bounds

noncomputable section

open Real Set
open scoped ENNReal

namespace SymmetryOrder.Directional.Hopf

open Rate

/-!
# Two complete scans of the same round three-sphere

The endpoint convention and local calibration agree. The central
spheres and the Hopf tori generate different variation totals.
-/

def factor := (√(π/2))^3

theorem factor_gt : 1 < factor := by
  have hp : 1 < √(π/2) := by
    have h := sq_sqrt (show 0 ≤ π/2 by positivity)
    nlinarith [pi_gt_three,sqrt_nonneg (π/2)]
  exact one_lt_pow₀ hp (by decide : (3:ℕ) ≠ 0)

theorem factorization {a : ℝ} (ha : 0 < a) (G U : ℝ) :
    energy G a a U U = factor * (a*(1+(a*U)^2)/G) := by
  have hx : peak a a = √(π/2)*a := by
    rw [peak,show π*a*a/2 = π/2*a^2 by ring,sqrt_mul (by positivity),sqrt_sq ha.le]
  have hy : twist a a = 1/a := by unfold twist; field_simp
  rw [energy,hx,psi,hy,abs_of_nonneg (by nlinarith [sq_nonneg (1/a),sq_nonneg U]),factor]
  by_cases hg : G = 0
  · simp [hg]
  field_simp

theorem two_totals {G t : ℝ} (hg : 0 < G)
    {a : ℝ → ℝ} (ha : 0 < a t) (U : ℝ) (speed : deriv a t = a t*U) :
    let S := total ((Radial.ProperRound.metric a).mass G t) (Icc 0 π)
    let T := total (curve (point G (a t) (a t) U U)) (Icc 0 π)
    0 < S ∧ S < T ∧ T < ⊤ ∧ T = ENNReal.ofReal factor * S := by
  have e : (Radial.ProperRound.metric a).mass G t =
      fun z => Radial.ProperRound.peak G (a t) (deriv a t) * sin z^3 :=
    funext fun z => Radial.ProperRound.profile ha G z
  have h : 0 < a t*(1+(a t*U)^2)/G := by positivity
  have hm : 0 ≤ Radial.ProperRound.peak G (a t) (deriv a t) := by
    unfold Radial.ProperRound.peak
    positivity
  dsimp only
  rw [e,round_profile hm,Radial.ProperRound.peak,speed,energy_eq hg,factorization ha]
  rw [show 2*(a t*(1+(a t*U)^2)/(2*G)) = a t*(1+(a t*U)^2)/G by ring]
  have hf := factor_gt
  have hf' : 0 < factor := lt_trans zero_lt_one hf
  exact ⟨ENNReal.ofReal_pos.mpr h,
    (ENNReal.ofReal_lt_ofReal_iff (mul_pos hf' h)).mpr (lt_mul_of_one_lt_left h hf),
    ENNReal.ofReal_lt_top,ENNReal.ofReal_mul hf'.le⟩

end SymmetryOrder.Directional.Hopf
