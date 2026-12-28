import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

noncomputable section

open Real

namespace SymmetryOrder.Intrinsic

/-!
# Balancing against an isotropic reference

m is the signed trace, v the excess quadratic load, k a nonnegative
independent bias. The balanced amplitude is measured in curvature
units. The choice of bias has physical consequences.
-/

def response (k m v : ℝ) := √((k+|m|)^2 + v) - k

def charge (G k m v : ℝ) := response k m v / (8*π*G)

def balance (k m v z : ℝ) : Prop := 0 ≤ z ∧ (z+k)^2 = (k+|m|)^2 + v

variable {G k m v : ℝ}

theorem lower (k m : ℝ) (hv : 0 ≤ v) : |m| ≤ response k m v := by
  rw [response,le_sub_iff_add_le,add_comm]
  exact (le_abs_self _).trans ((Real.sqrt_sq_eq_abs _).symm.trans_le
    (Real.sqrt_le_sqrt (le_add_of_nonneg_right hv)))

theorem response_nn (k m : ℝ) (hv : 0 ≤ v) : 0 ≤ response k m v :=
  (abs_nonneg m).trans (lower k m hv)

theorem charge_nn (hg : 0 < G) (k m : ℝ) (hv : 0 ≤ v) : 0 ≤ charge G k m v :=
  div_nonneg (response_nn k m hv) (by positivity)

theorem isotropic (m : ℝ) (hk : 0 ≤ k) : response k m 0 = |m| := by
  rw [response,add_zero,Real.sqrt_sq (by positivity)]
  ring

theorem balanced (k m : ℝ) (hv : 0 ≤ v) : balance k m v (response k m v) := by
  refine ⟨response_nn k m hv,?_⟩
  rw [response,sub_add_cancel,Real.sq_sqrt (by positivity)]

theorem identifies {z : ℝ} (hk : 0 ≤ k) (hv : 0 ≤ v) :
    balance k m v z ↔ z = response k m v := by
  constructor
  · rintro ⟨hz,h⟩
    rw [response,← h,Real.sqrt_sq (by positivity),add_sub_cancel_right]
  rintro rfl
  exact balanced k m hv

theorem invariant (k m : ℝ) (hv : 0 ≤ v) :
    (response k m v - |m|) * (response k m v + |m| + 2*k) = v := by
  linarith only [(balanced k m hv).2]

theorem vanishes (hk : 0 ≤ k) (hv : 0 ≤ v) :
    response k m v = 0 ↔ m = 0 ∧ v = 0 := by
  constructor
  · intro h
    have e := abs_nonpos_iff.mp ((lower k m hv).trans_eq h)
    have a := invariant k m hv
    rw [h,e,abs_zero,sub_zero,zero_mul] at a
    exact ⟨e,a.symm⟩
  · rintro ⟨rfl,rfl⟩
    rw [isotropic _ hk,abs_zero]

theorem exact_scale (k : ℝ) (hv : 0 < v) :
    |m| < response k m v ∧
      k = (v / (response k m v - |m|) - response k m v - |m|)/2 := by
  have e := invariant k m hv.le
  have h : |m| < response k m v := by
    refine (lower k m hv.le).lt_of_ne ?_
    intro eq
    rw [← eq,sub_self,zero_mul] at e
    exact hv.ne e
  refine ⟨h,?_⟩
  rw [show v/(response k m v - |m|) = response k m v + |m| + 2*k from
    (div_eq_iff (sub_pos.mpr h).ne').2 (by rw [mul_comm,e])]
  ring

theorem drift {j : ℝ} (hj : 0 ≤ j) (hk : j < k) (hv : 0 < v) (m : ℝ) :
    response k m v < response j m v := by
  have a := (exact_scale (m := m) k hv).1
  have b := (exact_scale (m := m) j hv).1
  by_contra! hl
  have h := mul_lt_mul_of_pos_left (show response j m v + |m| + 2*j <
    response k m v + |m| + 2*k by linarith) (sub_pos.mpr b)
  have p : 0 < response k m v + |m| + 2*k := by linarith [abs_nonneg m]
  have q := h.trans_le (mul_le_mul_of_nonneg_right (show response j m v - |m| ≤ response k m v - |m| by linarith only [hl]) p.le)
  rw [invariant j m hv.le,invariant k m hv.le] at q
  exact lt_irrefl _ q

end SymmetryOrder.Intrinsic
