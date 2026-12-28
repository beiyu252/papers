import Mathlib.Analysis.SpecialFunctions.SmoothTransition
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

noncomputable section

open Real Set Topology Filter

namespace SymmetryOrder.Intrinsic.Delay

/-!
# A differentiable potential with a continuous, non-Lipschitz force

Real.log is log of absolute value off zero. The products L n
extend continuously by zero, and x times L n is differentiable
even at zero.
-/

def L (n : ℕ) (x : ℝ) := x*(-log x)^n

theorem limit (n : ℕ) : Tendsto (L n) (𝓝[≠] 0) (𝓝 0) := by
  have l : Tendsto (fun x => -log x) (𝓝[≠] 0) atTop := by
    simpa only [neg_one_mul] using tendsto_log_nhdsNE_zero.const_mul_atBot_of_neg
      (by norm_num : (-1:ℝ) < 0)
  have w := (tendsto_pow_mul_exp_neg_atTop_nhds_zero n).comp l
  rw [tendsto_zero_iff_norm_tendsto_zero]
  apply w.congr'
  filter_upwards [self_mem_nhdsWithin, l.eventually (eventually_ge_atTop 0)] with x hx h
  have p : x ≠ 0 := hx
  change (-log x)^n * exp (- -log x) = ‖L n x‖
  rw [L,Real.norm_eq_abs,abs_mul,abs_pow,abs_of_nonneg h,neg_neg,exp_log_eq_abs p,mul_comm]

theorem continuous (n : ℕ) : Continuous (L n) := by
  apply continuous_iff_continuousAt.mpr
  intro x
  by_cases p : x = 0
  · subst x
    rw [continuousAt_iff_punctured_nhds]
    simpa [L] using limit n
  unfold L
  fun_prop (disch := exact p)

theorem derivative (n : ℕ) (x : ℝ) :
    HasDerivAt (fun z => z * L n z) (2*L n x-n*L (n-1) x) x := by
  by_cases h : x = 0
  · subst x
    rw [hasDerivAt_iff_tendsto_slope]
    have e : 2*L n 0-n*L (n-1) 0 = 0 := by simp [L]
    rw [e]
    apply (limit n).congr'
    filter_upwards [self_mem_nhdsWithin] with y hy
    rw [slope_def_field,zero_mul,sub_zero,sub_zero,mul_div_cancel_left₀ _ (show y ≠ 0 from hy)]
  have p := hasDerivAt_id' x
  have q := ((hasDerivAt_log h).neg).pow n
  convert p.mul (p.mul q) using 1
  simp only [L,Pi.pow_apply,Pi.neg_apply,Pi.mul_apply]
  field_simp
  ring

end SymmetryOrder.Intrinsic.Delay
