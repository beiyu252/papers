import SymmetryOrder.Reaction.Differentials
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv

noncomputable section

open Real

namespace SymmetryOrder.Reaction

/-!
# A coherent state with adjustable latitude

A longitudinal generator can act on a state that is not an eigenstate.
The azimuth is a record generated inside the system.
-/

def circle (u z θ : ℝ) : Tri := (u*cos θ,u*sin θ,z)
def axis (a b : ℝ) : Meter := ⟨a,(0,0,b)⟩

theorem spin_size (u z θ : ℝ) : norm2 (circle u z θ) = u^2+z^2 := by
  rw [sq_components,circle]
  dsimp
  linear_combination u^2 * Real.sin_sq_add_cos_sq θ

theorem spin_mean (u z θ a b : ℝ) :
    (axis a b).mean (circle u z θ) = a+b*z := by
  simp [Meter.mean,axis,inner3,circle]

theorem spin_noise (u z θ a b : ℝ) :
    (axis a b).dispersion (circle u z θ) = b^2*(1-z^2) := by
  simp [Meter.dispersion,axis,inner3,circle,sq_components]
  ring

theorem spin_changes {u w : ℝ} (p : u ≠ 0) (q : w ≠ 0) (z θ : ℝ) :
    turn (0,0,w) (circle u z θ) ≠ 0 := by
  have h : norm2 (turn (0,0,w) (circle u z θ)) = 4*w^2*u^2 := by
    simp [turn,wedge,circle,sq_components]
    linear_combination 4*w^2*u^2 * Real.sin_sq_add_cos_sq θ
  intro a
  rw [(zero_test _).2 a] at h
  exact (mul_ne_zero (mul_ne_zero (by norm_num) (pow_ne_zero 2 q)) (pow_ne_zero 2 p)) h.symm

theorem precess {θ : ℝ → ℝ} {t w : ℝ} (u z : ℝ)
    (d : HasDerivAt θ (2*w) t) :
    HasDerivAt (fun s => circle u z (θ s)) (turn (0,0,w) (circle u z (θ t))) t := by
  convert (d.cos.const_mul u).prodMk ((d.sin.const_mul u).prodMk
    (hasDerivAt_const t z)) using 1
  ext <;> simp [turn,wedge,circle] <;> ring

end SymmetryOrder.Reaction
