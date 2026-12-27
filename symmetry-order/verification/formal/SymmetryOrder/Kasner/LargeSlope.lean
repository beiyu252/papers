import SymmetryOrder.Kasner.IntegralBounds
import SymmetryOrder.Kasner.Endpoints

noncomputable section

open Real Set Filter Topology

namespace SymmetryOrder.Kasner.Leaf

/-!
# Sharp angular coefficients at large slope

The inequalities are uniform even where cos x changes sign.
-/

def coeff := √(2/π)*(2/π)

theorem large_f : Tendsto (fun z : ℝ => F (z^2)/z) atTop (𝓝 (2/π)) := by
  have h : Tendsto (fun z : ℝ => 1/z+2/π) atTop (𝓝 (2/π)) := by
    have f : Tendsto (fun z : ℝ => 1/z) atTop (𝓝 0) :=
      tendsto_const_nhds.div_atTop tendsto_id
    simpa only [zero_add] using f.add (tendsto_const_nhds (x := (2/π)))
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds h
  · filter_upwards [eventually_gt_atTop (0:ℝ)] with z hz
    have d := (far hz.le).1
    rw [mean_abs,mul_comm] at d
    exact (le_div_iff₀ hz).mpr d
  · filter_upwards [eventually_gt_atTop (0:ℝ)] with z hz
    have d := (far hz.le).2
    rw [mean_abs] at d
    apply (div_le_iff₀ hz).mpr
    rw [add_mul,div_mul_cancel₀ _ hz.ne']
    linarith only [d]

theorem large_j : Tendsto (fun z : ℝ => z^2*J (z^2)/z) atTop (𝓝 (2/π)) := by
  have e : Tendsto (fun z : ℝ => F (z^2)/z - 1/z) atTop (𝓝 (2/π)) := by
    have f : Tendsto (fun z : ℝ => 1/z) atTop (𝓝 0) :=
      tendsto_const_nhds.div_atTop tendsto_id
    simpa only [sub_zero] using large_f.sub f
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le' e large_f
  · filter_upwards [eventually_gt_atTop (0:ℝ)] with z hz
    rw [← sub_div]
    exact div_le_div_of_nonneg_right (tail (sq_nonneg z)).1 hz.le
  · filter_upwards [eventually_gt_atTop (0:ℝ)] with z hz
    exact div_le_div_of_nonneg_right (tail (sq_nonneg z)).2 hz.le

theorem large_a :
    Tendsto (fun z : ℝ => A (z^2)/(√z*z)) atTop (𝓝 coeff) := by
  have h : Tendsto (fun z : ℝ => 1/(√z*z)) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop (by
      apply tendsto_atTop_mono' _ _ tendsto_id
      filter_upwards [eventually_ge_atTop (1:ℝ)] with x hx
      have h₁ : 1 ≤ √x := by simpa only [sqrt_one] using sqrt_le_sqrt hx
      exact le_mul_of_one_le_left (zero_le_one.trans hx) h₁)
  have e := (large_f.sqrt.mul large_f).sub h
  rw [sub_zero] at e
  apply e.congr'
  filter_upwards [eventually_gt_atTop (0:ℝ)] with z hz
  dsimp only [A]
  rw [Real.sqrt_div (fpos (sq_nonneg z)).le,div_mul_div_comm,← sub_div]

theorem large_b :
    Tendsto (fun z : ℝ => B (z^2)/(√z*z)) atTop (𝓝 coeff) := by
  apply (large_f.sqrt.mul large_j).congr'
  filter_upwards [eventually_gt_atTop (0:ℝ)] with z hz
  dsimp only [B]
  rw [Real.sqrt_div (fpos (sq_nonneg z)).le,div_mul_div_comm]

end SymmetryOrder.Kasner.Leaf
