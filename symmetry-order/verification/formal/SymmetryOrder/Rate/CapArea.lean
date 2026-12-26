import SymmetryOrder.Rate.Selection
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic

noncomputable section

open Set Real Filter Topology
open scoped ENNReal

namespace SymmetryOrder.Rate.Ripple

/-!
# Extending the area test using a continuous sweep of enclosed volume

Geometric input: limiting endpoint differences of smooth cutoffs
and the path estimate from isotropic averaging on a round sphere.
The angular constants, passage to the limit, half-volume crossing
and minimization are proved here. No isoperimetric conclusion is an input.
-/

def angle := (2/π) * ∫ θ in (0:ℝ)..π, θ * sin θ ^ 2
def cosine := (1/2:ℝ) * ∫ y in (-1:ℝ)..1, |y|

theorem angle_mean : angle = π/2 := by
  have h := intervalIntegral.integral_comp_sub_left (a := (0:ℝ)) (b := π)
    (fun x => x * sin x ^ 2) π
  simp only [sub_self,sub_zero,sin_pi_sub,sub_mul] at h
  rw [intervalIntegral.integral_sub (by apply Continuous.intervalIntegrable; fun_prop) (by apply Continuous.intervalIntegrable; fun_prop),
    intervalIntegral.integral_const_mul,integral_sin_sq] at h
  simp only [sin_zero,sin_pi,zero_mul,sub_zero,zero_add] at h
  unfold angle
  have hh : (∫ x in (0:ℝ)..π, x * sin x ^ 2) = π^2/4 := by linarith
  rw [hh]
  field_simp
  ring

theorem cosine_mean : cosine = 1/2 := by
  have e : (∫ y in (-1:ℝ)..0, |y|) = ∫ y in (-1:ℝ)..0, -y := by
    apply intervalIntegral.integral_congr
    intro y hy
    exact abs_of_nonpos ((uIcc_of_le (by norm_num : (-1:ℝ) ≤ 0) ▸ hy : y ∈ Icc (-1:ℝ) 0).2)
  have k : (∫ y in (0:ℝ)..1, |y|) = ∫ y in (0:ℝ)..1, y := by
    apply intervalIntegral.integral_congr
    intro y hy
    exact abs_of_nonneg ((uIcc_of_le (by norm_num : (0:ℝ) ≤ 1) ▸ hy : y ∈ Icc (0:ℝ) 1).1)
  unfold cosine
  rw [← intervalIntegral.integral_add_adjacent_intervals (b := (0:ℝ))
    (by apply Continuous.intervalIntegrable; fun_prop) (by apply Continuous.intervalIntegrable; fun_prop),e,k,intervalIntegral.integral_neg,integral_id,integral_id]
  norm_num

/-- Dimensionless volume fraction z and normalized area b. The sequences
are the mean endpoint contrast and the normalized gradient integral. -/
def pathTest (z b : ℝ) :=
  ∃ d g : ℕ → ℝ, Tendsto d atTop (𝓝 (2*z*(1-z))) ∧ Tendsto g atTop (𝓝 b) ∧
    ∀ n, d n ≤ (2/π)*angle*cosine*g n

theorem area_bound {z b : ℝ} (test : pathTest z b) : 4*z*(1-z) ≤ b := by
  obtain ⟨d,g,hd,hg,h⟩ := test
  have e := le_of_tendsto_of_tendsto hd
    (tendsto_const_nhds.mul hg) (Eventually.of_forall h)
  rw [angle_mean,cosine_mean,show 2/π*(π/2)*(1/2:ℝ) = 1/2 by field_simp] at e
  linarith

variable {W : Type*}

theorem volume (b z : W → ℝ → ℝ) (w : W)
    (endpoints : ∀ v, b v 0 = 0 ∧ b v π = 0 ∧ z v 0 = 0 ∧ z v π = 1)
    (smooth : ∀ v, ContinuousOn (z v) (Icc 0 π))
    (round : ∀ x ∈ Icc 0 π, b w x = sin x^2)
    (test : ∀ v, ∀ x ∈ Icc 0 π, pathTest (z v x) (b v x)) :
    admissible b w := by
  refine ⟨fun v => ?_,round⟩
  obtain ⟨h,k,l,m⟩ := endpoints v
  obtain ⟨x,hx,he⟩ := intermediate_value_Icc pi_pos.le (smooth v)
    (show (1/2:ℝ) ∈ Icc (z v 0) (z v π) by rw [l,m]; constructor <;> norm_num)
  have bound := area_bound (test v x hx)
  rw [he] at bound
  exact ⟨h,k,x,hx,by linarith⟩

theorem optimal {M : ℝ} (hm : 0 < M) (b z : W → ℝ → ℝ) (w : W)
    (endpoints : ∀ v, b v 0 = 0 ∧ b v π = 0 ∧ z v 0 = 0 ∧ z v π = 1)
    (smooth : ∀ v, ContinuousOn (z v) (Icc 0 π))
    (round : ∀ x ∈ Icc 0 π, b w x = sin x^2)
    (test : ∀ v, ∀ x ∈ Icc 0 π, pathTest (z v x) (b v x)) :
    Directions.low (fun v x => M*(√(b v x))^3) (Icc 0 π) = ENNReal.ofReal (2*M) :=
  select hm b w (volume b z w endpoints smooth round test)

end SymmetryOrder.Rate.Ripple
