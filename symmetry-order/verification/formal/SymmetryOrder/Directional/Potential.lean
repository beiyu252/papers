import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

noncomputable section

open Real Filter Set Topology

namespace SymmetryOrder.Directional.Branch

/-!
# A differentiable self-interaction with a nonunique release

Units are 8πG = 1. The potential is constant on the negative half-line.
Its derivative extends continuously across zero. The positive floor
makes the dominant energy inequality global for homogeneous data.
-/

def root (x : ℝ) := √(√x)
def power (m : ℕ) (x : ℝ) := x * root x ^ m
def shift (x : ℝ) := -1 - 8/7 * power 3 x
def V (x : ℝ) := 3 * shift x ^ 2 - 8 * power 2 x
def force (x : ℝ) := -12 * shift x * root x ^ 3 - 12 * root x ^ 2

theorem root_nonneg (x : ℝ) : 0 ≤ root x := sqrt_nonneg _

theorem inactive {x : ℝ} (hx : x ≤ 0) : root x = 0 := by
  rw [root,sqrt_eq_zero_of_nonpos hx,sqrt_zero]

theorem fourth {x : ℝ} (hx : 0 ≤ x) : root x ^ 4 = x := by
  rw [root,show 4=2*2 by decide,pow_mul,sq_sqrt (sqrt_nonneg _),sq_sqrt hx]

theorem read_fourth {x : ℝ} (hx : 0 ≤ x) : root (x ^ 4) = x := by
  rw [root,show 4=2*2 by decide,pow_mul,sqrt_sq (sq_nonneg _),sqrt_sq hx]

theorem continuous_root : Continuous root :=
  Real.continuous_sqrt.comp Real.continuous_sqrt

theorem scaled_zero {m : ℕ} (hm : 0 < m) :
    HasDerivAt (power m) 0 0 := by
  rw [hasDerivAt_iff_tendsto_slope_zero]
  have h : Tendsto (fun x => root x ^ m) (𝓝[≠] 0) (𝓝 (root 0 ^ m)) :=
    (continuous_root.pow m).continuousWithinAt
  rw [inactive le_rfl,zero_pow hm.ne'] at h
  apply h.congr'
  filter_upwards [self_mem_nhdsWithin] with x hx
  have hn : x ≠ 0 := hx
  simp [power,smul_eq_mul,hn]

theorem d_power {m : ℕ} (hm : 0 < m) (x : ℝ) :
    HasDerivAt (power m) ((1+(m:ℝ)/4)*root x ^ m) x := by
  rcases lt_trichotomy x 0 with hx | rfl | hx
  · rw [inactive hx.le,zero_pow hm.ne',mul_zero]
    refine (hasDerivAt_const x (0:ℝ)).congr_of_eventuallyEq ?_
    filter_upwards [gt_mem_nhds hx] with y hy
    simp only [power,inactive (le_of_lt hy),zero_pow hm.ne',mul_zero]
  · rw [inactive le_rfl,zero_pow hm.ne',mul_zero]
    exact scaled_zero hm
  · have h := hasDerivAt_id' x
    have hs := Real.hasDerivAt_sqrt hx.ne'
    have hb := hs.sqrt (sqrt_pos.2 hx).ne'
    have hq : 0 < root x := sqrt_pos.2 (sqrt_pos.2 hx)
    have h2 : √x = root x ^ 2 := (sq_sqrt (sqrt_nonneg x)).symm
    have he : HasDerivAt root (1/(4 * root x ^ 3)) x := by
      convert hb using 1
      change 1/(4 * root x ^ 3) = 1/(2*√x)/(2*root x)
      rw [h2]
      field_simp
      ring
    convert (h.mul (he.pow m)) using 1
    simp only [Pi.pow_apply]
    rw [show root x ^ m = root x ^ (m-1)*root x by
      rw [← pow_succ,Nat.sub_add_cancel hm]]
    change _ = 1*_ + x*_
    conv_rhs => rhs; lhs; rw [← fourth hx.le]
    field_simp

theorem d_shift (x : ℝ) : HasDerivAt shift (-2 * root x ^ 3) x := by
  convert (hasDerivAt_const x (-1:ℝ)).sub ((d_power (by decide : 0 < 3) x).const_mul (8/7)) using 1
  push_cast
  ring

theorem dV (x : ℝ) : HasDerivAt V (force x) x := by
  convert (((d_shift x).pow 2).const_mul 3).sub
    ((d_power (by decide : 0 < 2) x).const_mul 8) using 1
  unfold force
  push_cast
  ring

theorem regular : Continuous (deriv V) := by
  rw [show deriv V = force by funext x; exact (dV x).deriv]
  have h : Continuous shift := continuous_iff_continuousAt.mpr fun x => (d_shift x).continuousAt
  exact (((continuous_const.mul h).mul (continuous_root.pow 3)).sub
    (continuous_const.mul (continuous_root.pow 2)))

theorem floor_bound (x : ℝ) : 13/7 ≤ V x := by
  by_cases hx : x ≤ 0
  · norm_num [V,shift,power,inactive hx]
  have he := fourth (le_of_not_ge hx)
  have hu := root_nonneg x
  have h1 : 0 ≤ (root x-1)^2 *
      (6*root x^5+5*root x^4+4*root x^3+3*root x^2+2*root x+1) := by positivity
  let q := root x
  change 13/7 ≤ 3 * (-1 - 8/7*(x*q^3))^2-8*(x*q^2)
  change q^4 = x at he
  rw [← he]
  change 0 ≤ (q-1)^2*(6*q^5+5*q^4+4*q^3+3*q^2+2*q+1) at h1
  linarith only [h1,sq_nonneg (q^7)]

end SymmetryOrder.Directional.Branch
