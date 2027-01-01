import Unified.HarmonicClock

/-! Polynomial evaluation on the circle, represented as a bounded
real-linear observation of a finite system of rotations. -/
noncomputable section
namespace Unified.Sampling

open Set Filter Topology Matrix SymmetryOrderLaw Contact
open scoped ComplexOrder Matrix.Norms.Operator

variable {N : Type}

open Polynomial

def normalizer (p : ℂ[X]) : ℝ :=
  1 + ∑ j : Fin (p.natDegree + 1), ‖p.coeff j‖

theorem normalizer_pos (p : ℂ[X]) : 0 < normalizer p := by
  unfold normalizer
  positivity

def observe (p : ℂ[X]) : (Fin (p.natDegree + 1) → ℂ) →ₗ[ℝ] ℂ where
  toFun x := (∑ j : Fin (p.natDegree + 1), p.coeff j * x j) / normalizer p
  map_add' x y := by
    simp only [Pi.add_apply,mul_add,Finset.sum_add_distrib,add_div]
  map_smul' r x := by
    simp only [Pi.smul_apply,RingHom.id_apply,Complex.real_smul]
    rw [← mul_div_assoc,Finset.mul_sum]
    simp only [mul_left_comm]

theorem observe_eq (p : ℂ[X]) (t : ℝ) :
    observe p (clock _ t) = p.eval (unit t) / normalizer p := by
  rw [eval_eq_sum_range,← Fin.sum_univ_eq_sum_range
    (fun j => p.coeff j * unit t ^ j) (p.natDegree + 1)]
  rfl

theorem observe_bound (p : ℂ[X]) (t : ℝ) : ‖observe p (clock _ t)‖ ≤ 1 := by
  have hn := normalizer_pos p
  change ‖(∑ j : Fin (p.natDegree + 1), p.coeff j * clock _ t j) / (normalizer p : ℂ)‖ ≤ 1
  rw [norm_div,Complex.norm_real,Real.norm_eq_abs,abs_of_pos hn,div_le_iff₀ hn,one_mul]
  refine (norm_sum_le _ _).trans ?_
  simp only [norm_mul,clock_norm,mul_one]
  exact le_add_of_nonneg_left zero_le_one

theorem polynomial_deriv (p : ℂ[X]) (t : ℝ) :
    DifferentiableAt ℝ (fun s => p.eval (unit s)) t := by
  simp only [eval_eq_sum_range]
  exact DifferentiableAt.fun_sum fun j _ =>
    ((unit_deriv t).differentiableAt.pow _).const_mul _

theorem zero_jet {p : ℂ[X]} {t : ℝ} (hz : p.eval (unit t) = 0) :
    observe (p^2) (clock _ t) = 0 ∧
      HasDerivAt (fun s => observe (p^2) (clock _ s)) 0 t := by
  simp only [observe_eq,eval_pow,hz,zero_pow (by decide : (2:ℕ) ≠ 0),zero_div,true_and]
  have h := ((polynomial_deriv p t).hasDerivAt.pow 2).div_const (normalizer (p^2) : ℂ)
  simp only [hz,show (2:ℕ)-1=1 by decide,pow_one,mul_zero,zero_mul,zero_div] at h
  exact h

end Unified.Sampling
