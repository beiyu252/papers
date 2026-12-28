import SymmetryOrder.Intrinsic.LogMoments

noncomputable section

open Real Set

namespace SymmetryOrder.Intrinsic.Delay

/-!
# A single scalar-field theory

Units are 8πG = 1. No branch label or release time occurs in this
potential. V is C¹ on the whole real line, including the release
point. H is a field function used to produce solutions.
-/

def H (x : ℝ) := -6-(2*(x*L 2 x)+2*(x*L 1 x)+x^2)/8
def V (x : ℝ) := 3*H x^2 - x*L 4 x/2
def force (x : ℝ) := -3*H x*L 2 x - L 4 x + 2*L 3 x

theorem dH (x : ℝ) : HasDerivAt H (-L 2 x/2) x := by
  have h := ((((derivative 2 x).const_mul 2).add
    ((derivative 1 x).const_mul 2)).add ((hasDerivAt_id' x).pow 2)).div_const 8
  convert h.const_sub (-6) using 1
  norm_num [L]
  ring

theorem dV (x : ℝ) : HasDerivAt V (force x) x := by
  convert (((dH x).pow 2).const_mul 3).sub ((derivative 4 x).div_const 2) using 1
  norm_num [force]
  ring

theorem regular : ContDiff ℝ 1 V := by
  rw [contDiff_one_iff_deriv,show deriv V = force from funext fun x => (dV x).deriv]
  have a : Continuous H := continuous_iff_continuousAt.mpr fun x => (dH x).continuousAt
  have b := continuous 2
  have c := continuous 4
  have d := continuous 3
  exact ⟨fun x => (dV x).differentiableAt,by unfold force; fun_prop⟩

theorem V_eq (x : ℝ) : V x = 3*H x^2 - (L 2 x)^2/2 := by
  simp only [V,L]
  ring

theorem polynomial (x : ℝ) :
    H x = -6-x^2*(2*(log x)^2-2*log x+1)/8 := by
  simp only [H,L]
  ring

theorem amplitude (x : ℝ) : H x ≤ -6 ∧ |L 2 x| ≤ -2*H x := by
  rw [polynomial,L]
  have sq : (log x)^2 ≤ 2*(log x)^2-2*log x+1 := by nlinarith [sq_nonneg (log x-1)]
  have h := mul_le_mul_of_nonneg_left sq (sq_nonneg x)
  have a : 0 ≤ x^2 * log x^2 := by positivity
  constructor
  · linarith
  rw [abs_mul,neg_sq,abs_of_nonneg (sq_nonneg (log x))]
  rcases le_or_gt |x| 1 with u|u
  · by_cases b : x = 0
    · simp [b]
    have w : log x ≤ 0 := by
      rw [← Real.log_abs]
      exact log_nonpos (abs_nonneg _) u
    have e := Real.quadratic_le_exp_of_nonneg (neg_nonneg.mpr w)
    rw [exp_neg,exp_log_eq_abs b] at e
    rw [inv_eq_one_div] at e
    have p := (le_div_iff₀ (abs_pos.mpr b)).mp e
    nlinarith only [p,mul_nonneg (abs_nonneg x) (neg_nonneg.mpr w),abs_nonneg x,h,a]
  have d : 0 ≤ log x := by
    rw [← Real.log_abs]
    exact log_nonneg u.le
  have l := log_le_sub_one_of_pos (zero_lt_one.trans u)
  rw [log_abs] at l
  by_cases p : |x| ≤ 4
  · have v : log x^2 ≤ 9 := by nlinarith
    have q := mul_nonneg (sq_nonneg (|x|-2)) (sq_nonneg (log x))
    rw [sub_sq,sq_abs] at q
    linarith
  have q := mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_right (le_of_not_ge p) (abs_nonneg x)) (sq_nonneg (log x))
  rw [← pow_two, sq_abs] at q
  linarith

theorem potential (x : ℝ) : H x^2 ≤ V x := by
  obtain ⟨a,b⟩ := amplitude x
  have p := pow_le_pow_left₀ (abs_nonneg _) b 2
  rw [sq_abs] at p
  rw [V_eq]
  linarith

theorem dominant (x y : ℝ) : |y^2/2 - V x| ≤ y^2/2 + V x := by
  rw [abs_le]
  constructor <;> nlinarith [potential x,sq_nonneg (H x)]

end SymmetryOrder.Intrinsic.Delay
