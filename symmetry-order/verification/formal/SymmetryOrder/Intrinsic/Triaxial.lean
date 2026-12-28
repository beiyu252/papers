import SymmetryOrder.Intrinsic.Principal
import SymmetryOrder.Kasner.Snapshots
import SymmetryOrder.Kasner.Metric

noncomputable section

open Real

namespace SymmetryOrder.Intrinsic.Torus

open Kasner Directional.Axes

/-!
# The same Kasner family under a local volume calibration

The old plane-dependent surface cost is not used to set the new
density. The torus has periods 2π. Time is positive proper time.
-/

variable (P : Powers) {t : ℝ}

def rates (t : ℝ) := diagonal (rate P.p t) (rate P.q t) (rate P.r t)
def amplitude := -12*P.det/5

theorem pos : 0 < amplitude P := by
  have a := P.pos
  have b := P.neg
  have c := P.positive
  unfold amplitude Powers.det
  exact div_pos (mul_pos_of_neg_of_neg (by norm_num)
    (mul_neg_of_neg_of_pos (mul_neg_of_pos_of_neg a b) c)) (by norm_num)

theorem separates : Function.Injective amplitude := by
  intro K L h
  apply Powers.det_injective
  unfold amplitude at h
  linarith

theorem field (t : ℝ) :
    gauss 0 (rates P t) =
      diagonal (P.q*P.r/t^2) (P.r*P.p/t^2) (P.p*P.q/t^2) := by
  rw [rates,principal]
  simp only [rate,Pi.zero_apply,zero_add,div_mul_div_comm,← pow_two]
  rfl

theorem trace (t : ℝ) : trace3 (gauss 0 (rates P t)) = 0 := by
  rw [field]
  change P.q*P.r/t^2 + P.r*P.p/t^2 + P.p*P.q/t^2 = 0
  rw [← add_div,← add_div,show P.q*P.r+P.r*P.p+P.p*P.q = 0 by linarith only [P.pair],zero_div]

theorem excess (t : ℝ) : spread (gauss 0 (rates P t)) = amplitude P / t^4 := by
  have e : (P.p*P.q)^2+(P.q*P.r)^2+(P.r*P.p)^2 = -2*P.det := by
    unfold Powers.det
    linear_combination (P.p*P.q+P.q*P.r+P.r*P.p)*P.pair - 2*P.p*P.q*P.r*P.trace
  rw [field,diagonal,pairwise]
  have q : (P.q*P.r-P.r*P.p)^2+(P.r*P.p-P.p*P.q)^2+(P.p*P.q-P.q*P.r)^2 =
      -6*P.det := by
    linear_combination 3*e - (P.p*P.q+P.q*P.r+P.r*P.p)*P.pair
  simp only [← sub_div,div_pow,← add_div,zero_pow (by decide : 2 ≠ 0),add_zero,mul_zero,q]
  unfold amplitude
  ring

def mass (G k t D : ℝ) := π^2*t/G * (√(k^2+D/t^4)-k)
def energy (G k t : ℝ) := amount G k ((2*π)^3*t) 0 (rates P t)

theorem law (G k t : ℝ) : energy P G k t = mass G k t (amplitude P) := by
  rw [energy,amount,density,charge,response,trace,abs_zero,add_zero,excess,mass]
  by_cases h : G = 0
  · simp [h]
  field_simp
  ring

theorem scales (ht : 0 < t) (G k : ℝ) :
    spatialLaw G k ((2*π)^3) 1 (scale P.p t) (scale P.q t) (scale P.r t)
      (deriv (scale P.p) t) (deriv (scale P.q) t) (deriv (scale P.r) t) 0 =
      mass G k t (amplitude P) := by
  have d (x : ℝ) : deriv (scale x) t / (1*scale x t) = rate x t := by
    obtain ⟨a,b⟩ := dscale x ht
    rw [b.deriv,one_mul,mul_div_cancel_right₀ _ a.ne']
  rw [spatialLaw,d,d,d,show (2*π)^3 * scale P.p t * scale P.q t * scale P.r t =
      (2*π)^3*t by
        rw [mul_assoc ((2*π)^3) _ (scale P.q t),mul_assoc ((2*π)^3),P.volume ht]]
  exact law P G k t

end SymmetryOrder.Intrinsic.Torus
