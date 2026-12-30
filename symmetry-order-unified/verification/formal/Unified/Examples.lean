import Unified.Integral
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases

/-! Exact three-dimensional separations at two instants. They are not
claims about full autonomous linear trajectories. -/
noncomputable section
namespace Unified.Examples
open Finset

def a : Fin 3 → ℝ := ![1/6, 1/6, 2/3]
def b : Fin 3 → ℝ := ![1/18, 4/9, 1/2]
def c : Fin 3 → ℝ := ![1/9, 1/9, 7/9]
def d : Fin 3 → ℝ := ![0, 1/2, 1/2]

def Valid (p : Fin 3 → ℝ) : Prop := (∀ i, 0 ≤ p i) ∧ ∑ i, p i = 1

theorem valid : Valid a ∧ Valid b ∧ Valid c ∧ Valid d := by
  repeat' apply And.intro
  all_goals first | (intro i; fin_cases i <;> norm_num [a,b,c,d]) |
    norm_num [a,b,c,d,Fin.sum_univ_succ]

theorem same_bits_different_gain :
    bits a = bits b ∧ gain a (1/2) = 1/9 ∧ gain b (1/2) = 13/105 := by
  have h6 : Real.log 6 = Real.log 2 + Real.log 3 := by
    rw [← Real.log_mul (by norm_num : (2:ℝ) ≠ 0) (by norm_num : (3:ℝ) ≠ 0)]
    norm_num
  have h9 : Real.log 9 = 2 * Real.log 3 := by
    convert (Real.log_pow (3:ℝ ) 2) using 1; norm_num
  have h4 : Real.log 4 = 2 * Real.log 2 := by
    convert (Real.log_pow (2:ℝ ) 2) using 1; norm_num
  have h18 : Real.log 18 = Real.log 2 + Real.log 9 := by
    rw [← Real.log_mul (by norm_num : (2:ℝ) ≠ 0) (by norm_num : (9:ℝ) ≠ 0)]
    norm_num
  refine ⟨?_,by norm_num [gain, atom, weight, a, Fin.sum_univ_succ],
    by norm_num [gain, atom, weight, b, Fin.sum_univ_succ]⟩
  unfold bits
  simp only [a,b,Fin.sum_univ_succ,Matrix.cons_val_zero, Matrix.cons_val_succ,
    Fin.sum_univ_zero, add_zero]
  simp_rw [Real.log_div (by norm_num : (1:ℝ) ≠ 0) (by norm_num : (6:ℝ) ≠ 0),
    Real.log_div (by norm_num : (2:ℝ) ≠ 0) (by norm_num : (3:ℝ) ≠ 0),
    Real.log_div (by norm_num : (1:ℝ) ≠ 0) (by norm_num : (18:ℝ) ≠ 0),
    Real.log_div (by norm_num : (4:ℝ) ≠ 0) (by norm_num : (9:ℝ) ≠ 0),
    Real.log_div (by norm_num : (1:ℝ) ≠ 0) (by norm_num : (2:ℝ) ≠ 0),
    Real.log_one,h6,h18,h9,h4]
  ring

theorem same_gain_different_bits :
    gain c (1/2) = 1/5 ∧ gain d (1/2) = 1/5 ∧ bits d < bits c := by
  have h : Real.log ((9:ℝ)^9) < Real.log ((2:ℝ)^9 * 7^7) :=
    Real.log_lt_log (by norm_num) (by norm_num)
  rw [Real.log_mul (by norm_num) (by norm_num),Real.log_pow,Real.log_pow,Real.log_pow] at h
  norm_num only [Nat.cast_ofNat] at h
  refine ⟨by norm_num [gain, atom, weight, c, Fin.sum_univ_succ],
    by norm_num [gain, atom, weight, d, Fin.sum_univ_succ], ?_⟩
  unfold bits
  apply div_lt_div_of_pos_right _ (Real.log_pos (by norm_num))
  simp only [c,d,Fin.sum_univ_succ,Matrix.cons_val_zero, Matrix.cons_val_succ,
    Fin.sum_univ_zero, add_zero,zero_mul,zero_add]
  simp_rw [Real.log_div (by norm_num : (1:ℝ) ≠ 0) (by norm_num : (9:ℝ) ≠ 0),
    Real.log_div (by norm_num : (7:ℝ) ≠ 0) (by norm_num : (9:ℝ) ≠ 0),
    Real.log_div (by norm_num : (1:ℝ) ≠ 0) (by norm_num : (2:ℝ) ≠ 0), Real.log_one]
  linarith

end Unified.Examples
