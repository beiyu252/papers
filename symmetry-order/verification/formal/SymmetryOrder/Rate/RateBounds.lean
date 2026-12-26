import SymmetryOrder.Rate.Bounds
import SymmetryOrder.Rate.Components

noncomputable section

open Real

namespace SymmetryOrder.Rate.Shape

variable {P : Type} [Motion P]

theorem small_rate {x m y r : ℝ} (h : |x| ≤ m) (hy : near y)
    (hr : 0 ≤ r) (e : m ≤ r*(199/200)) : |x/y| ≤ r := by
  have hp : 0 < y := by linarith [hy.1]
  rw [abs_div,abs_of_pos hp,div_le_iff₀ hp]
  exact h.trans (e.trans (mul_le_mul_of_nonneg_left hy.1 hr))

variable {ε : P} (h : small ε)
include h

theorem rates (t x : ℝ) :
    |D ε t| ≤ 11/1000 ∧ |E ε t| ≤ 21/1000 ∧
    |c ε t x| ≤ 6/1000 ∧ |g ε t x| ≤ 6/1000 := by
  have a := times h t
  have w := (points h t x).1
  exact ⟨small_rate a.2.1 a.1 (by norm_num) (by norm_num),
    small_rate a.2.2.1 a.1 (by norm_num) (by norm_num),
    small_rate (prod a.2.2.2.2.1 (sq (abs_sin_le_one x))) w (by norm_num) (by norm_num),
    small_rate (prod a.2.2.2.2.2 (sq (abs_sin_le_one x))) w (by norm_num) (by norm_num)⟩

theorem accelerations (t x : ℝ) :
    |α ε t x| ≤ 1/40 ∧ |β ε t x| ≤ 1/40 ∧
    |u ε t x| ≤ 1/25 ∧ |v ε t x| ≤ 1/25 := by
  obtain ⟨a,b,p,q⟩ := rates h t x
  have he := abs_le.mp (prod a p)
  have hs := abs_le.mp (sq p)
  rw [abs_le] at a b p q
  unfold α β u v
  simp only [abs_le]
  repeat' apply And.intro
  all_goals linarith

theorem expansion_terms (t x : ℝ) :
    |α ε t x*β ε t x| ≤ 1/1600 ∧ |β ε t x^2| ≤ 1/1600 := by
  obtain ⟨a,b,_⟩ := accelerations h t x
  exact ⟨(prod a b).trans (by norm_num),(sq b).trans (by norm_num)⟩

end SymmetryOrder.Rate.Shape
