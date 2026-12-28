import SymmetryOrder.Intrinsic.Leaves

noncomputable section

open Real Set MeasureTheory

namespace SymmetryOrder.Intrinsic.Spherical.Leaves

/-!
# A strict change of volume with no loss of spatial coverage

The mass per unit proper length is independent of the tilt.
The proper length of the graph changes, even when all its points
are measured exactly once.
-/

def length (τ : ℝ) := ∫ z in (0:ℝ)..(2*π), axis τ z
def total (G k R τ : ℝ) := lineCost G k R * length τ
def estimate (τ w z : ℝ) := 1 - (w*(sin τ/2)^2) * cos z^2

theorem integrate (τ w : ℝ) :
    (∫ z in (0:ℝ)..(2*π), estimate τ w z) =
      2*π * (1-w*(sin τ)^2/8) := by
  unfold estimate
  rw [intervalIntegral.integral_sub
    (Continuous.intervalIntegrable (by fun_prop) _ _)
    (Continuous.intervalIntegrable (by fun_prop) _ _), intervalIntegral.integral_const_mul,
    intervalIntegral.integral_const,integral_cos_sq,Real.sin_two_pi,Real.sin_zero,smul_eq_mul]
  ring

theorem bracket (τ z : ℝ) :
    estimate τ 1 z ≤ axis τ z ∧ axis τ z ≤ estimate τ (1/2) z := by
  obtain ⟨a,e,_⟩ := lorentz τ z
  have v : axis τ z ≤ 1 := by nlinarith [sq_nonneg (tilt τ z)]
  unfold estimate
  unfold tilt at e
  constructor
  · nlinarith [mul_le_of_le_one_right a.le v]
  nlinarith [sq_nonneg (axis τ z-1)]

theorem length_range (τ : ℝ) :
    2*π * (1-(sin τ)^2/8) ≤ length τ ∧ length τ ≤ 2*π * (1-(sin τ)^2/16) := by
  have p : 0 ≤ 2*π := by positivity
  have d : Continuous (axis τ) := by unfold axis tilt; fun_prop
  have f (w : ℝ) : Continuous (estimate τ w) := by unfold estimate; fun_prop
  have lo := intervalIntegral.integral_mono_on (μ := volume) p ((f 1).intervalIntegrable _ _)
    (d.intervalIntegrable _ _) (fun x _ => (bracket τ x).1)
  have hi := intervalIntegral.integral_mono_on (μ := volume) p (d.intervalIntegrable _ _)
    ((f (1/2)).intervalIntegrable _ _) (fun x _ => (bracket τ x).2)
  rw [integrate,one_mul] at lo
  rw [integrate] at hi
  refine ⟨lo,hi.trans_eq ?_⟩
  ring

theorem initial : length 0 = 2*π := by
  have h := length_range 0
  simp at h
  exact h.2.antisymm h.1

theorem distinct {R G k : ℝ} (hr : 0 < R) (hg : 0 < G) (hk : 0 ≤ k) :
    0 < total G k R (π/2) ∧ total G k R (π/2) ≤ (15/16)*total G k R 0 ∧
    total G k R (π/2) < total G k R 0 := by
  have a := cost hr hg hk
  have h := length_range (π/2)
  rw [sin_pi_div_two] at h
  have p := Real.pi_pos
  unfold total
  rw [initial]
  refine ⟨mul_pos a (by linarith [h.1]),?_,mul_lt_mul_of_pos_left (by linarith [h.2]) a⟩
  exact (mul_le_mul_of_nonneg_left h.2 a.le).trans_eq (by ring)

end SymmetryOrder.Intrinsic.Spherical.Leaves
