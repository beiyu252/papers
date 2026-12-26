import SymmetryOrder.Gravity.Distance
import Mathlib.Analysis.InnerProductSpace.Calculus

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial.Data

/-!
# The spatial metric in Cartesian coordinates, including the centre

In dimension three the radial and orthogonal directions have the line
element dr²/q² + r² dΩ². Using an arbitrary real Hilbert space makes
the estimates independent of angular coordinates. Division by zero is
immaterial at the centre, where the multiplier is exactly one.
-/

open Real
variable {G : ℝ} (D : Data G)
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]

def radialComponent (x v : H) := inner ℝ x v / ‖x‖

def speed (x v : H) :=
  √(‖v‖^2 + (D.stretch ‖x‖ ^ 2 - 1) * radialComponent x v ^ 2)

lemma radial_bound (x v : H) : |radialComponent x v| ≤ ‖v‖ := by
  by_cases h : x = 0
  · simp [h,radialComponent]
  rw [radialComponent,abs_div,abs_norm,div_le_iff₀ (norm_pos_iff.mpr h),mul_comm]
  simpa only [Real.norm_eq_abs] using norm_inner_le_norm (𝕜 := ℝ) x v

lemma stretch_zero : D.stretch 0 = 1 := by simp [stretch,D.center]

theorem speed_center (v : H) : D.speed 0 v = ‖v‖ := by
  simp [speed,D.stretch_zero]

theorem speed_tangent (x v : H) (hv : inner ℝ x v = 0) : D.speed x v = ‖v‖ := by
  simp [speed,radialComponent,hv]

theorem speed_radial (x : H) (r : ℝ) :
    D.speed x (r • x) = D.stretch ‖x‖ * ‖r • x‖ := by
  by_cases h : x = 0
  · simp [h,D.speed_center]
  have hx := norm_pos_iff.mpr h
  have e : radialComponent x (r • x) ^ 2 = ‖r • x‖^2 := by
    rw [radialComponent,real_inner_smul_right,real_inner_self_eq_norm_sq,
      norm_smul,Real.norm_eq_abs,mul_pow,sq_abs]
    field_simp
  have hp := (D.stretch_bounds ‖x‖).1
  rw [speed,e,show ∀ a b : ℝ, b^2+(a^2-1)*b^2=(a*b)^2 by intros;ring,
    Real.sqrt_sq (by positivity)]

theorem speed_bounds (x v : H) :
    ‖v‖ ≤ D.speed x v ∧ D.speed x v ≤ D.stretch ‖x‖ * ‖v‖ := by
  have hp := (D.stretch_bounds ‖x‖).1
  have hw : 0 ≤ D.stretch ‖x‖ ^ 2 - 1 := by nlinarith
  have hb : radialComponent x v ^ 2 ≤ ‖v‖ ^ 2 := by
    simpa only [sq_abs] using pow_le_pow_left₀ (abs_nonneg _) (radial_bound x v) 2
  constructor
  · rw [speed,← Real.sqrt_sq (norm_nonneg v)] -- compare radicands
    simp only [Real.sq_sqrt (sq_nonneg _)]
    exact Real.sqrt_le_sqrt (le_add_of_nonneg_right (by positivity))
  · rw [speed,Real.sqrt_le_iff]
    exact ⟨by positivity,by nlinarith [mul_le_mul_of_nonneg_left hb hw]⟩

theorem speed_continuous : Continuous (fun p : H × H => D.speed p.1 p.2) := by
  rw [continuous_iff_continuousAt]
  rintro ⟨x,v⟩
  by_cases hx : x = 0
  · subst x
    change Tendsto (fun p : H × H => D.speed p.1 p.2) (𝓝 (0,v)) (𝓝 (D.speed 0 v))
    have lo : Continuous (fun p : H × H => ‖p.2‖) := continuous_snd.norm
    have hi : Continuous (fun p : H × H => D.stretch ‖p.1‖ * ‖p.2‖) :=
      (D.stretch_continuous.comp continuous_fst.norm).mul lo
    have h := hi.tendsto ((0:H),v)
    simp only [norm_zero,D.stretch_zero,one_mul] at h
    rw [D.speed_center]
    exact tendsto_of_tendsto_of_tendsto_of_le_of_le (lo.tendsto _) h
      (fun p => (D.speed_bounds p.1 p.2).1) (fun p => (D.speed_bounds p.1 p.2).2)
  have hc := D.stretch_continuous
  have hp : ‖x‖ ≠ 0 := (norm_pos_iff.mpr hx).ne'
  unfold speed radialComponent
  fun_prop (disch := assumption)

end Radial.Data

end SymmetryOrder

end
