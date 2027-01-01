import Unified.ObservationBlock

/-! Finite harmonic modes and their constant diagonal generator. -/
noncomputable section
namespace Unified.Sampling

open Set Filter Topology Matrix SymmetryOrderLaw Contact
open scoped ComplexOrder Matrix.Norms.Operator

variable {N : Type}

open Polynomial

def unit (t : ℝ) : ℂ := Complex.exp (t * Complex.I)

theorem unit_norm (t : ℝ) : ‖unit t‖ = 1 := Complex.norm_exp_ofReal_mul_I t

theorem unit_deriv (t : ℝ) : HasDerivAt unit (unit t * Complex.I) t := by
  have h := (((hasDerivAt_id' t).ofReal_comp).mul_const Complex.I).cexp
  simp only [Complex.ofReal_one,one_mul] at h
  exact h

def clock (m : ℕ) (t : ℝ) (j : Fin m) : ℂ := unit t ^ (j : ℕ)

theorem clock_norm (m : ℕ) (t : ℝ) (j : Fin m) : ‖clock m t j‖ = 1 := by
  rw [clock,norm_pow,unit_norm,one_pow]

def rotation (m : ℕ) : (Fin m → ℂ) →ₗ[ℝ] (Fin m → ℂ) where
  toFun x j := (j : ℕ) * Complex.I * x j
  map_add' x y := by funext i; exact mul_add _ _ _
  map_smul' r z := by
    funext i
    simp only [RingHom.id_apply,Pi.smul_apply,Complex.real_smul]
    ring

theorem clock_deriv (m : ℕ) (t : ℝ) :
    HasDerivAt (clock m) (rotation m (clock m t)) t := by
  apply hasDerivAt_pi.mpr
  intro j
  have e (n : ℕ) : (n : ℂ) * unit t ^ (n-1) * (unit t * Complex.I) =
      (n : ℂ) * Complex.I * unit t ^ n := by
    cases n with
    | zero => simp
    | succ n => rw [Nat.add_sub_cancel,pow_succ]; ring
  have h := (unit_deriv t).pow (j : ℕ)
  rw [e] at h
  exact h

theorem unit_infinite : (range unit).Infinite := by
  have inj : InjOn unit (Ioo 0 Real.pi) := by
    intro t ht s hs e
    have q : (t : ℂ) * Complex.I = s * Complex.I := by
      apply Complex.exp_inj_of_neg_pi_lt_of_le_pi _ _ _ _ e
      all_goals simp only [Complex.mul_I_im,Complex.ofReal_re]
      · exact (neg_lt_zero.mpr Real.pi_pos).trans ht.1
      · exact ht.2.le
      · exact (neg_lt_zero.mpr Real.pi_pos).trans hs.1
      · exact hs.2.le
    exact Complex.ofReal_injective (mul_right_cancel₀ Complex.I_ne_zero q)
  exact ((Ioo_infinite Real.pi_pos).image inj).mono (image_subset_range _ _)

end Unified.Sampling
