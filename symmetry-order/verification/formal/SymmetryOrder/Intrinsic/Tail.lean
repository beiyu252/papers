import SymmetryOrder.Intrinsic.Principal

noncomputable section

open Real

namespace SymmetryOrder.Intrinsic.Tails

/-!
# The exact spatial convergence test

The trace is always linear at large distances. A positive bias
changes the small-signal cost of the trace-free part to quadratic.
The comparison constants do not depend on the field or on k.
-/

def excess (k v : ℝ) := v / (k + √v)

variable {k v : ℝ} (hk : 0 ≤ k) (hv : 0 ≤ v)
include hk hv

theorem size :
    0 ≤ excess k v ∧ excess k v ≤ √v ∧ (k+√v)*excess k v = v := by
  by_cases h : v = 0
  · simp [excess,h]
  have p := lt_of_le_of_ne hv (Ne.symm h)
  have a : 0 < k+√v := by positivity
  refine ⟨div_nonneg hv a.le,?_,mul_div_cancel₀ _ a.ne'⟩
  rw [excess,div_le_iff₀ a]
  nlinarith only [sq_sqrt hv,mul_nonneg hk (sqrt_nonneg v)]

theorem estimate (m : ℝ) :
    |m|+excess k v ≤ 2*response k m v ∧ response k m v ≤ |m|+excess k v := by
  obtain ⟨l,h,e⟩ := size hk hv
  have g : 0 ≤ (k+|m|)^2+v := by positivity
  have a := abs_nonneg m
  constructor
  · have p : (2*k+|m|+excess k v)^2 ≤ (2*√((k+|m|)^2+v))^2 := by
      nlinarith only [e,sq_sqrt g,mul_nonneg hk a,mul_nonneg l (sub_nonneg.mpr h),
        sq_nonneg (|m|-excess k v),sq_nonneg (excess k v),sq_nonneg |m|]
    unfold response
    linarith only [le_of_sq_le_sq p (by positivity)]
  have r : √v ≤ √((k+|m|)^2+v) := sqrt_le_sqrt (le_add_of_nonneg_left (sq_nonneg _))
  have b := mul_le_mul_of_nonneg_right
    (show k+√v ≤ response k m v + |m| + 2*k by unfold response; linarith only [r,a]) l
  rw [e] at b
  have c := invariant k m hv
  by_cases n : response k m v + |m| + 2*k = 0
  · linarith [response_nn k m hv]
  have p : 0 < response k m v + |m| + 2*k :=
    lt_of_le_of_ne (by have := response_nn k m hv; positivity) (Ne.symm n)
  have y : response k m v - |m| ≤ excess k v := by
    apply le_of_mul_le_mul_right _ p
    rw [c,mul_comm (excess _ _)]
    exact b
  linarith

omit hk in
theorem zero_bias (m : ℝ) (h : k = 0) :
    (|m|+√v)^2 ≤ 2 * response k m v ^ 2 := by
  subst k
  rw [response,zero_add,sub_zero,sq_sqrt (by positivity)]
  nlinarith only [sq_nonneg (|m|-√v),sq_sqrt hv]

end SymmetryOrder.Intrinsic.Tails
