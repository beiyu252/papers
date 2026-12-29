import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring

/-!
From moments to all spectral statistics by finite interpolation. There is no
ordering hypothesis and repeated values are retained, including zero.
-/

namespace SymmetryOrderLaw

open Polynomial Finset

theorem interpolate_on (s : Finset ℝ) (f : ℝ → ℝ) :
    ∃ p : Polynomial ℝ, ∀ z ∈ s, p.eval z = f z := by
  classical
  induction s using Finset.induction_on generalizing f with
  | empty => exact ⟨0, by simp⟩
  | @insert a s ha ih =>
    obtain ⟨q, hq⟩ := ih (fun z => (f z - f a) / (z - a))
    refine ⟨C (f a) + q * (X - C a), ?_⟩
    intro z hz'
    rcases Finset.mem_insert.mp hz' with rfl | hz
    · simp
    · have hza : z ≠ a := by
        intro he
        exact ha (he ▸ hz)
      rw [eval_add, eval_C, eval_mul, eval_sub, eval_X, eval_C, hq z hz,
        div_mul_cancel₀ _ (sub_ne_zero.mpr hza)]
      ring

variable {ι : Type} [Fintype ι]

theorem polynomial_statistic {x y : ι → ℝ}
    (h : ∀ n : ℕ, ∑ i, (x i)^n = ∑ i, (y i)^n) (p : Polynomial ℝ) :
    ∑ i, p.eval (x i) = ∑ i, p.eval (y i) := by
  induction p using Polynomial.induction_on' with
  | add p q hp hq =>
    simp only [eval_add, Finset.sum_add_distrib, hp, hq]
  | monomial n a =>
    simp only [eval_monomial, ← Finset.mul_sum, h n]

/-- Every scalar spectral statistic agrees, including discontinuous indicators. -/
theorem all_statistics {x y : ι → ℝ}
    (h : ∀ n : ℕ, ∑ i, (x i)^n = ∑ i, (y i)^n) (f : ℝ → ℝ) :
    ∑ i, f (x i) = ∑ i, f (y i) := by
  classical
  obtain ⟨p, hp⟩ := interpolate_on (univ.image x ∪ univ.image y) f
  calc
    _ = ∑ i, p.eval (x i) :=
      Finset.sum_congr rfl (fun i _ => (hp _ (mem_union_left _ (mem_image_of_mem x
        (mem_univ i)))).symm)
    _ = ∑ i, p.eval (y i) := polynomial_statistic h p
    _ = _ := Finset.sum_congr rfl (fun i _ => hp _ (mem_union_right _ (mem_image_of_mem y
        (mem_univ i))))

theorem same_multiplicity {x y : ι → ℝ}
    (h : ∀ n : ℕ, ∑ i, (x i)^n = ∑ i, (y i)^n) (a : ℝ) :
    (univ.filter (fun i => x i = a)).card =
      (univ.filter (fun i => y i = a)).card := by
  classical
  have he := all_statistics h (fun z => if z = a then (1 : ℝ) else 0)
  simp only [← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul, mul_one] at he
  exact_mod_cast he

end SymmetryOrderLaw
