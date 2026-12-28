import SymmetryOrder.Intrinsic.LogMoments
import Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas

noncomputable section

open Real Set Topology Filter Polynomial
open scoped ContDiff

namespace SymmetryOrder.Intrinsic.Delay

/-!
# Smooth release with an infinite common jet

Agreement on an open past gives agreement of every derivative
there. Smoothness extends each equality to the release time.
-/

theorem gates (n : ℕ) (t : ℝ) :
    L n (expNegInvGlue t) = (t⁻¹)^n*expNegInvGlue t := by
  rcases le_or_gt t 0 with h|h
  · simp [L,expNegInvGlue.zero_of_nonpos h]
  rw [L,expNegInvGlue,if_neg h.not_ge,log_exp,neg_neg,mul_comm]

theorem gate_smooth (n : ℕ) : ContDiff ℝ ∞ (fun t => L n (expNegInvGlue t)) := by
  simp_rw [gates]
  simpa using (expNegInvGlue.contDiff_polynomial_eval_inv_mul (n := ⊤) (X^n))

theorem d_gate (t : ℝ) :
    HasDerivAt expNegInvGlue (L 2 (expNegInvGlue t)) t := by
  rw [gates]
  simpa using expNegInvGlue.hasDerivAt_polynomial_eval_inv_mul (1:ℝ[X]) t

theorem dd_gate (t : ℝ) :
    HasDerivAt (fun y => L 2 (expNegInvGlue y))
      (L 4 (expNegInvGlue t) - 2*L 3 (expNegInvGlue t)) t := by
  have e := expNegInvGlue.hasDerivAt_polynomial_eval_inv_mul ((X:ℝ[X])^2) t
  simp_rw [gates]
  simp at e
  simp only [← inv_pow] at e
  convert e using 1
  ring

variable {f g : ℝ → ℝ} {s : ℝ}

theorem left_jet (h : EqOn f g (Iio s)) (n : ℕ) :
    EqOn (iteratedDeriv n f) (iteratedDeriv n g) (Iio s) := by
  induction n with
  | zero => simpa only [iteratedDeriv_zero] using h
  | succ n ih =>
    intro t ht
    rw [iteratedDeriv_succ,iteratedDeriv_succ]
    exact (ih.eventuallyEq_of_mem (isOpen_Iio.mem_nhds ht)).deriv_eq

theorem all_jets (a : ContDiff ℝ ∞ f) (b : ContDiff ℝ ∞ g)
    (h : EqOn f g (Iio s)) (n : ℕ) :
    EqOn (iteratedDeriv n f) (iteratedDeriv n g) (Iic s) := by
  have v := (left_jet h n).closure (a.continuous_iteratedDeriv n (WithTop.coe_le_coe.mpr le_top))
    (b.continuous_iteratedDeriv n (WithTop.coe_le_coe.mpr le_top))
  rwa [closure_Iio] at v

end SymmetryOrder.Intrinsic.Delay
