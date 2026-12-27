import SymmetryOrder.Directional.Potential

noncomputable section

open Real Filter Set Topology

namespace SymmetryOrder.Directional.Branch

/-!
# A delayed homogeneous solution on a spatially flat three-torus

Both the scale and the field have derivatives at the interface.
The waiting time is an integration parameter, absent from the potential.
-/

def gate (s : ℝ) := max s 0

theorem gate_zero {s : ℝ} (h : s ≤ 0) : gate s = 0 := max_eq_right h

theorem gate_pos {s : ℝ} (h : 0 < s) : gate s = s := max_eq_left h.le

theorem gate_nn (s : ℝ) : 0 ≤ gate s := le_max_right _ _

theorem d_gate (m : ℕ) (hm : 1 < m) (s : ℝ) :
    HasDerivAt (fun t => gate t ^ m) (m * gate s ^ (m-1)) s := by
  have hp : 0 < m-1 := by omega
  have hn : 0 < m := by omega
  rcases lt_trichotomy s 0 with hs | rfl | hs
  · rw [gate_zero hs.le,zero_pow hp.ne',mul_zero]
    refine (hasDerivAt_const s (0:ℝ)).congr_of_eventuallyEq ?_
    filter_upwards [gt_mem_nhds hs] with t ht
    rw [gate_zero (le_of_lt ht),zero_pow hn.ne']
  · rw [gate_zero le_rfl,zero_pow hp.ne',mul_zero,hasDerivAt_iff_tendsto_slope_zero]
    have hc : Continuous gate := continuous_id.max continuous_const
    have h : Tendsto (fun x => gate x ^ (m-1)) (𝓝[≠] 0) (𝓝 (gate 0 ^ (m-1))) :=
      (hc.pow (m-1)).continuousWithinAt
    rw [gate_zero le_rfl,zero_pow hp.ne'] at h
    apply h.congr'
    filter_upwards [self_mem_nhdsWithin] with x hx
    rw [zero_add,gate_zero le_rfl,zero_pow hn.ne',sub_zero,smul_eq_mul]
    rcases le_or_gt x 0 with he | he
    · simp [gate_zero he,zero_pow hp.ne',zero_pow hn.ne']
    rw [gate_pos he,show x^m = x*x^(m-1) by
      rw [← pow_succ',Nat.sub_add_cancel hn],inv_mul_cancel_left₀ he.ne']
  · rw [gate_pos hs]
    refine (hasDerivAt_pow m s).congr_of_eventuallyEq ?_
    filter_upwards [lt_mem_nhds hs] with t ht
    rw [gate_pos ht]

def u (b t : ℝ) := gate (t-b)
def φ (b t : ℝ) := u b t ^ 4
def speed (b t : ℝ) := 4 * u b t ^ 3
def rate (b t : ℝ) := -1 - 8/7 * u b t ^ 7
def scale (b t : ℝ) := exp (-t-u b t ^ 8 / 7)

theorem d_pow (m : ℕ) (hm : 1 < m) (b t : ℝ) :
    HasDerivAt (fun x => u b x ^ m) (m * u b t ^ (m-1)) t := by
  simpa only [Function.comp_def,mul_one,u] using
    (d_gate m hm (t-b)).comp t ((hasDerivAt_id' t).sub_const b)

theorem d_field (b t : ℝ) : HasDerivAt (φ b) (speed b t) t := by
  simpa [φ,speed] using d_pow 4 (by decide) b t

theorem d_speed (b t : ℝ) : HasDerivAt (speed b) (12*u b t^2) t := by
  convert (d_pow 3 (by decide) b t).const_mul 4 using 1
  norm_num
  ring

theorem d_rate (b t : ℝ) : HasDerivAt (rate b) (-(speed b t)^2/2) t := by
  convert (hasDerivAt_const t (-1:ℝ)).sub ((d_pow 7 (by decide) b t).const_mul (8/7)) using 1
  norm_num [speed]
  ring

theorem d_scale (b t : ℝ) : HasDerivAt (scale b) (rate b t * scale b t) t := by
  convert (((hasDerivAt_id' t).neg.sub ((d_pow 8 (by decide) b t).div_const 7)).exp) using 1
  norm_num [rate,scale]
  ring

end SymmetryOrder.Directional.Branch
