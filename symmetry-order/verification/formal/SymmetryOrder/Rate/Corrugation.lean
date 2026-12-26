import SymmetryOrder.Rate.ClosedTotal
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

noncomputable section

open Real Set MeasureTheory

namespace SymmetryOrder.Rate.Ripple

/-!
# Changing the shape of an exhausting family on the same round sky

In polar coordinates use u = cos θ. At fixed (u,φ) the latitude
increases strictly from 0 to π. All regular level sets are graphs
over the same two-sphere. The area factor is normalized by 4πa².
-/

def latitude (w r u : ℝ) := r+sin r/2*sin (w*u)
def gradient (w r u : ℝ) := sin r/2*w*cos (w*u)
def areaElement (w r u : ℝ) :=
  let a := sin (latitude w r u)
  a * √(a^2+(1-u^2)*gradient w r u^2)
def areaRatio (w r : ℝ) := (∫ u in (-1:ℝ)..1, areaElement w r u)/2

theorem latitude_deriv (w r u : ℝ) :
    HasDerivAt (fun v => latitude w v u) (1+cos r/2*sin (w*u)) r ∧
    HasDerivAt (latitude w r) (gradient w r u) u := by
  refine ⟨(hasDerivAt_id' r).add (((hasDerivAt_sin r).div_const 2).mul_const _),?_⟩
  apply ((((hasDerivAt_id' u).const_mul w).sin.const_mul (sin r/2)).const_add r).congr_deriv
  simp only [gradient,mul_one]
  ring

theorem exhaust (w u : ℝ) :
    StrictMono (fun r => latitude w r u) ∧
    (fun r => latitude w r u) '' Icc 0 π = Icc 0 π := by
  have h : StrictMono (fun r => latitude w r u) := by
    apply strictMono_of_deriv_pos
    intro r
    rw [(latitude_deriv w r u).1.deriv]
    have e := mul_le_mul (abs_cos_le_one r) (abs_sin_le_one (w*u)) (abs_nonneg _) zero_le_one
    rw [← abs_mul] at e
    linarith [(abs_le.mp e).1]
  refine ⟨h,?_⟩
  have hc : Continuous (fun r => latitude w r u) := by unfold latitude; fun_prop
  simpa [latitude] using hc.continuousOn.image_Icc_of_monotoneOn pi_pos.le (h.monotone.monotoneOn _)

theorem area_formula {u r : ℝ} (hu : u ∈ Ioo (-1:ℝ) 1) (hr : r ∈ Icc 0 π) (w : ℝ) :
    let a := sin (latitude w r u)
    let g₁ := gradient w r u^2+a^2/(1-u^2)
    let g₂ := a^2*(1-u^2)
    √(g₁*g₂) = areaElement w r u := by
  have hd : 0 < 1-u^2 := by nlinarith [hu.1,hu.2]
  have hm : latitude w r u ∈ Icc 0 π := by
    exact (exhaust w u).2.subset (mem_image_of_mem _ hr)
  have ha := Real.sin_nonneg_of_mem_Icc hm
  dsimp only [areaElement]
  rw [show (gradient w r u^2+sin (latitude w r u)^2/(1-u^2))*(sin (latitude w r u)^2*(1-u^2)) =
    sin (latitude w r u)^2*(sin (latitude w r u)^2+(1-u^2)*gradient w r u^2) by
      field_simp; ring,sqrt_mul (sq_nonneg _),sqrt_sq ha]

theorem endpoints (w : ℝ) : areaRatio w 0 = 0 ∧ areaRatio w π = 0 := by
  simp [areaRatio,areaElement,latitude]

theorem round (r : ℝ) (hr : r ∈ Icc 0 π) : areaRatio 0 r = sin r^2 := by
  simp [areaRatio,areaElement,latitude,gradient,Real.sqrt_sq (sin_nonneg_of_mem_Icc hr)]
  ring

theorem strip (w : ℝ) (hw : 0 < w) {u : ℝ} (hu : u ∈ Icc (-1:ℝ) 1) :
    w/4*(cos (w*u)^2-u^2) ≤ areaElement w (π/2) u := by
  let a := sin (latitude w (π/2) u)
  have ha : 1/2 ≤ a := by
    simp only [a,latitude,sin_add,sin_pi_div_two,cos_pi_div_two,zero_mul,add_zero,one_mul]
    have h := Real.one_sub_sq_div_two_le_cos (x := 1/2*sin (w*u))
    nlinarith [sin_le_one (w*u),neg_one_le_sin (w*u)]
  have ht : 0 ≤ 1-u^2 := by nlinarith [hu.1,hu.2]
  have hv := abs_cos_le_one (w*u)
  have e : cos (w*u)^2-u^2 ≤ √(1-u^2)*|cos (w*u)| := by
    have b : 1-u^2 ≤ √(1-u^2) := by nlinarith [sq_sqrt ht,sqrt_nonneg (1-u^2)]
    have h := mul_le_mul b (show cos (w*u)^2 ≤ |cos (w*u)| by
      nlinarith [sq_abs (cos (w*u)),abs_nonneg (cos (w*u))]) (sq_nonneg _) (sqrt_nonneg _)
    nlinarith [mul_nonneg (sq_nonneg u) (show 0 ≤ 1-cos (w*u)^2 by
      nlinarith [sq_abs (cos (w*u)),abs_nonneg (cos (w*u))])]
  have b := sqrt_le_sqrt (le_add_of_nonneg_left (sq_nonneg a) :
      (1-u^2)*gradient w (π/2) u^2 ≤ _)
  rw [sqrt_mul ht,sqrt_sq_eq_abs,gradient,sin_pi_div_two,abs_mul,
    abs_of_pos (by positivity : 0 < (1:ℝ)/2*w)] at b
  refine (mul_le_mul_of_nonneg_left e (by positivity : 0 ≤ w/4)).trans ?_
  refine le_trans ?_ (mul_le_mul_of_nonneg_right ha (sqrt_nonneg _))
  unfold gradient
  rw [sin_pi_div_two]
  linarith

end SymmetryOrder.Rate.Ripple
