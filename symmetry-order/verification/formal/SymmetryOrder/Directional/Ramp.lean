import SymmetryOrder.Directional.Release

noncomputable section

open Filter Set Topology
open scoped Interval

namespace SymmetryOrder.Directional.Response

open Branch

/-!
# A differentiable unit step, flat at both ends

Only the derivative of the positive-part powers is used.
-/

def pulse (x : ℝ) :=
  3*gate x^2 - 2*gate x^3 + 3*gate (x-1)^2 + 2*gate (x-1)^3

def slope (x : ℝ) :=
  6*gate x-6*gate x^2+6*gate (x-1)+6*gate (x-1)^2

theorem smooth_pulse (x : ℝ) : HasDerivAt pulse (slope x) x := by
  have h₂ := d_pow 2 (by decide) 1 x
  have h₃ := d_pow 3 (by decide) 1 x
  convert ((((d_gate 2 (by decide) x).const_mul 3).sub
    ((d_gate 3 (by decide) x).const_mul 2)).add (h₂.const_mul 3)).add (h₃.const_mul 2) using 1
  norm_num [slope,u]
  ring

theorem before {x : ℝ} (h : x ≤ 0) : pulse x = 0 ∧ slope x = 0 := by
  norm_num [pulse,slope,gate_zero h,gate_zero (show x-1 ≤ 0 by linarith)]

theorem after {x : ℝ} (h : 1 ≤ x) : pulse x = 1 ∧ slope x = 0 := by
  have h₁ : gate x = x := max_eq_left (by linarith)
  have h₂ : gate (x-1) = x-1 := max_eq_left (by linarith)
  rw [pulse,slope,h₁,h₂]
  constructor <;> ring

theorem limits (x : ℝ) : 0 ≤ pulse x ∧ pulse x ≤ 1 ∧ 0 ≤ slope x ∧ slope x ≤ 2 := by
  rcases le_or_gt x 0 with h | h
  · rw [(before h).1,(before h).2]
    norm_num
  rcases le_or_gt 1 x with e | e
  · rw [(after e).1,(after e).2]
    norm_num
  have f := gate_zero (sub_nonpos.2 e.le)
  simp only [pulse,slope,f,gate_pos h]
  refine ⟨?_,?_,?_,?_⟩
  · linarith [mul_nonneg (sq_nonneg x) (show 0 ≤ 3-2*x by linarith)]
  · linarith [mul_nonneg (sq_nonneg (1-x)) (show 0 ≤ 1+2*x by linarith)]
  · linarith [mul_nonneg h.le (show 0 ≤ 1-x by linarith)]
  · linarith [sq_nonneg (2*x-1)]

end SymmetryOrder.Directional.Response
