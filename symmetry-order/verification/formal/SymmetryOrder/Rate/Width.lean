import SymmetryOrder.Rate.Corrugation

noncomputable section

open Real Set MeasureTheory
open scoped ENNReal

namespace SymmetryOrder.Rate.Ripple

/-!
# An unbounded cost of corrugating the same family

All cuts have the topology of a two-sphere. On a round slice
with ambient spatial sectional curvature K, the directional
profile is m = R³ K/(2G). Write M = a³ K/(2G).
-/

def primitive (w u : ℝ) := u/2+sin (2*(w*u))/(4*w)-u^3/3

theorem antiderivative {w : ℝ} (h : 0 < w) (u : ℝ) :
    HasDerivAt (primitive w) (cos (w*u)^2-u^2) u := by
  have a := hasDerivAt_id' u
  apply (((a.div_const 2).add ((((a.const_mul w).const_mul 2).sin).div_const (4*w))).sub
    ((a.pow 3).div_const 3)).congr_deriv
  rw [Real.cos_two_mul]
  norm_num
  field_simp
  ring

theorem lower {w : ℝ} (hw : 64 ≤ w) : w/32 ≤ areaRatio w (π/2) := by
  have h : 0 < w := by linarith
  have f : Continuous (fun u => w/4*(cos (w*u)^2-u^2)) := by fun_prop
  have g : Continuous (areaElement w (π/2)) := by
    unfold areaElement latitude gradient
    fun_prop
  have m := intervalIntegral.integral_mono_on (by norm_num : (-1:ℝ) ≤ 1)
    (f.intervalIntegrable (μ := volume) _ _) (g.intervalIntegrable _ _) (fun _ hu => strip w h hu)
  rw [intervalIntegral.integral_const_mul,intervalIntegral.integral_eq_sub_of_hasDerivAt
    (fun u _ => antiderivative h u)
    ((by fun_prop : Continuous (fun u => cos (w*u)^2-u^2)).intervalIntegrable _ _)] at m
  have b : 1/4 ≤ primitive w 1 - primitive w (-1) := by
    unfold primitive
    simp only [mul_one ,mul_neg,sin_neg]
    field_simp
    linarith [neg_one_le_sin (2*w)]
  have a := mul_le_mul_of_nonneg_left b (show 0 ≤ w/4 by positivity)
  unfold areaRatio
  linarith

def mass (M w r : ℝ) := M*(√(areaRatio w r))^3
def budget (M w : ℝ) := total (mass M w) (Icc 0 π)

theorem trip {m : ℝ → ℝ} {x : ℝ} (hx : x ∈ Icc (0:ℝ) π) (a : m 0 = 0) (b : m π = 0) :
    ENNReal.ofReal (2*m x) ≤ total m (Icc 0 π) := by
  rw [← glue _ hx.1 hx.2]
  have e := add_le_add (endpoint m hx.1) (endpoint m hx.2)
  rw [a,b,sub_zero,zero_sub,abs_neg,← ENNReal.ofReal_add (abs_nonneg _) (abs_nonneg _)] at e
  exact le_trans (ENNReal.ofReal_le_ofReal (by linarith [le_abs_self (m x)])) e

theorem exact_total {M : ℝ} (h : 0 ≤ M) : budget M 0 = ENNReal.ofReal (2*M) := by
  refine Eq.trans ?_ (round_profile h)
  apply eVariationOn.eq_of_eqOn
  intro r hr
  rw [mass,round _ hr,Real.sqrt_sq (sin_nonneg_of_mem_Icc hr)]

theorem large {M w : ℝ} (h : 0 < M) (hw : 64 ≤ w) :
    ENNReal.ofReal (2*M*(w/32)) ≤ budget M w := by
  have e := lower hw
  have ha : 1 ≤ areaRatio w (π/2) := by linarith
  have hb : 1 ≤ √(areaRatio w (π/2)) := by
    simpa using Real.sqrt_le_sqrt ha
  have hc : w/32 ≤ (√(areaRatio w (π/2)))^3 := by
    have he := mul_le_mul_of_nonneg_left hb (sq_nonneg (√(areaRatio w (π/2))))
    rw [mul_one] at he
    rw [← pow_succ,sq_sqrt (by linarith : 0 ≤ areaRatio w (π/2))] at he
    exact e.trans he
  refine le_trans ?_ (trip (m := mass M w) (x := π/2)
    ⟨by positivity,by linarith [pi_pos]⟩ (by simp [mass,(endpoints w).1])
      (by simp [mass,(endpoints w).2]))
  rw [mass,mul_assoc]
  exact ENNReal.ofReal_le_ofReal (by gcongr)

theorem distinct {M w : ℝ} (h : 0 < M) (hw : 64 ≤ w) : budget M 0 < budget M w := by
  rw [exact_total h.le]
  have a : 2*M < 2*M*(w/32) := lt_mul_of_one_lt_right (by positivity) (by linarith)
  exact lt_of_lt_of_le ((ENNReal.ofReal_lt_ofReal_iff (by linarith)).mpr a) (large h hw)

end SymmetryOrder.Rate.Ripple
