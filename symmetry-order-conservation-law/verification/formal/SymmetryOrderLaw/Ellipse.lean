import SymmetryOrderLaw.Branches
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
Analytic signal in the x-z plane. Time is measured in clock ticks. The
elliptical domain is invariant. A frozen spectral readout at half a tick
has strictly positive derivative, contradicting the two-branch test.
-/

namespace SymmetryOrderLaw.Ellipse

open Real

noncomputable section

abbrev Point := ℝ × ℝ

def energy (u : Point) := u.1^2 + 9 * u.2^2

def radiusSq (u : Point) := u.1^2 + u.2^2

def step (t : ℝ) (u : Point) : Point :=
  let θ := π * t / 2
  (u.1 * cos θ + 3 * u.2 * sin θ, u.2 * cos θ - u.1 * sin θ / 3)

theorem step_zero (u : Point) : step 0 u = u := by
  simp [step]

theorem step_add (t s : ℝ) (u : Point) :
    step (t + s) u = step t (step s u) := by
  have he : π * (t + s) / 2 = π * t / 2 + π * s / 2 := by ring
  ext <;> simp only [step, he, sin_add, cos_add] <;> ring

theorem energy_fixed (u : Point) (t : ℝ) : energy (step t u) = energy u := by
  let θ := π * t / 2
  calc
    _ = energy u * (sin θ ^ 2 + cos θ ^ 2) := by
      simp only [energy, step, θ]
      ring
    _ = _ := by rw [sin_sq_add_cos_sq, mul_one]

theorem physical (u : Point) (t : ℝ) : radiusSq (step t u) ≤ energy u := by
  have h := energy_fixed u t
  unfold energy at h ⊢
  unfold radiusSq
  nlinarith [sq_nonneg (step t u).2]

def orbit (t : ℝ) := step t (0, 1/4)

/-- The mixed witness stays uniformly inside the Bloch ball for all time. -/
theorem interior (t : ℝ) : radiusSq (orbit t) ≤ 9/16 := by
  apply (physical _ _).trans
  norm_num [energy]

theorem full_rank (t : ℝ) : radiusSq (orbit t) < 1 :=
  (interior t).trans_lt (by norm_num)

theorem initial_radius : radiusSq (orbit 0) = 1/16 := by
  norm_num [orbit, step_zero, radiusSq]

theorem final_radius : radiusSq (orbit 1) = 9/16 := by
  norm_num [orbit, step, radiusSq, sin_pi_div_two, cos_pi_div_two]

/-- The formal input on the positive z axis is not an admissible history. -/
theorem pure_fails : radiusSq (step 1 (0, 1)) = 9 := by
  norm_num [step, radiusSq, sin_pi_div_two, cos_pi_div_two]

/-- Support function at the direction (3,1) before normalization. -/
theorem support_bound (u : Point) (h : energy u ≤ 1) :
    (3 * u.1 + u.2)^2 ≤ 82/9 := by
  unfold energy at h
  nlinarith [sq_nonneg (u.1 - 27 * u.2)]

def readPlus (u : Point) : ℝ := (1 + (3 * u.1 + u.2) / √10) / 2

theorem no_certain_outcome (u : Point) (h : energy u ≤ 1) :
    0 < readPlus u ∧ readPlus u < 1 := by
  have hb := support_bound u h
  have hs : 0 < √10 := by positivity
  have he : (√10)^2 = 10 := Real.sq_sqrt (by norm_num)
  have lo : -1 < (3*u.1 + u.2) / √10 := by
    rw [lt_div_iff₀ hs]
    nlinarith
  have hi : (3*u.1 + u.2) / √10 < 1 := by
    rw [div_lt_iff₀ hs]
    nlinarith
  unfold readPlus
  constructor <;> linarith

theorem half_direction :
    (orbit (1/2)).1 = 3 * (orbit (1/2)).2 ∧ 0 < (orbit (1/2)).2 := by
  have e : π * (1/2) / 2 = π/4 := by ring
  simp only [orbit, step, e, sin_pi_div_four, cos_pi_div_four]
  constructor
  · ring
  · simp only [zero_mul, zero_div, sub_zero]
    positivity

theorem half_rate :
    HasDerivAt (fun t => readPlus (orbit t)) (π / (4 * √5)) (1/2) := by
  have h : HasDerivAt (fun t : ℝ => π * t / 2) (π / 2) (1/2) := by
    simpa using (((hasDerivAt_id' (1/2 : ℝ)).const_mul π).div_const 2)
  have hx := (h.cos.const_mul 0).add (h.sin.const_mul (3 * (1/4)))
  have hz := (h.cos.const_mul (1/4)).sub ((h.sin.const_mul 0).div_const 3)
  have hp := (((((hx.const_mul 3).add hz).div_const (√10)).const_add 1).div_const 2)
  convert hp using 1
  have e : π * (1/2) / 2 = π/4 := by ring
  rw [e, sin_pi_div_four, cos_pi_div_four,
    show √10 = √2 * √5 by rw [← Real.sqrt_mul (by norm_num : (0:ℝ) ≤ 2)]; norm_num]
  field_simp
  ring

theorem fails_test : ¬ BranchTest (fun t => readPlus (orbit t)) (1/2) :=
  obstruction half_rate (by positivity)

def binaryBits (p : ℝ) : ℝ :=
  (-p * log p - (1 - p) * log (1 - p)) / log 2

/-- An exact integer comparison proves the sign of the entropy change. -/
theorem entropy_drop : binaryBits (1/8) < binaryBits (3/8) := by
  have hw := Real.log_lt_log (by norm_num : 0 < (3:ℝ)^3 * 5^5)
    (by norm_num : (3:ℝ)^3 * 5^5 < 7^7)
  rw [Real.log_mul (by norm_num) (by norm_num), Real.log_pow, Real.log_pow,
    Real.log_pow] at hw
  unfold binaryBits
  apply (div_lt_div_iff_of_pos_right (Real.log_pos (by norm_num : (1:ℝ) < 2))).2
  rw [show (1:ℝ) - 1/8 = 7/8 by norm_num,
    show (1:ℝ) - 3/8 = 5/8 by norm_num,
    Real.log_div (by norm_num) (by norm_num), Real.log_one,
    Real.log_div (by norm_num) (by norm_num),
    Real.log_div (by norm_num) (by norm_num),
    Real.log_div (by norm_num) (by norm_num)]
  norm_num at hw
  linarith

theorem deficit_rises (k : ℝ) : k - binaryBits (3/8) < k - binaryBits (1/8) :=
  sub_lt_sub_left entropy_drop k

end

end SymmetryOrderLaw.Ellipse
