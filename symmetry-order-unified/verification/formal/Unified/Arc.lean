import Unified.ExactExamples
import Unified.Sampling

/-! An explicit three-point arc with gain 1/5. The first probability
is the least one and strictly separates its spectra. -/
noncomputable section
namespace Unified.Doublet
open Finset

def disc (x : ℝ) := x*(27*x^2-66*x+35)/(27*x+4)
def lo (x : ℝ) := (1-x-Real.sqrt (disc x))/2
def hi (x : ℝ) := (1-x+Real.sqrt (disc x))/2
def law (x : ℝ) : Fin 3 → ℝ := ![x,lo x,hi x]

variable {x : ℝ}

theorem bounds (h : x ∈ Set.Icc (0:ℝ) (1/9)) :
    0 ≤ disc x ∧ disc x ≤ 9*x ∧ disc x ≤ (1-3*x)^2 := by
  have a := h.1
  have b := h.2
  have d : 0 < 27*x+4 := by positivity
  have u : 0 ≤ 27*x^2-66*x+35 := by nlinarith
  have v : 27*x^2-66*x+35 ≤ 9*(27*x+4) := by nlinarith
  refine ⟨div_nonneg (mul_nonneg a u) d.le,(div_le_iff₀ d).mpr ?_,(div_le_iff₀ d).mpr ?_⟩
  · linarith [mul_le_mul_of_nonneg_left v a]
  · have z : 0 ≤ (1-9*x)*(1+x-6*x^2) := mul_nonneg (by linarith) (by nlinarith)
    linarith

theorem least (h : x ∈ Set.Icc (0:ℝ) (1/9)) (i : Fin 3) : x ≤ law x i := by
  have a : Real.sqrt (disc x) ≤ 1-3*x :=
    (Real.sqrt_le_iff).mpr ⟨by linarith [h.2],(bounds h).2.2⟩
  have b := Real.sqrt_nonneg (disc x)
  fin_cases i <;> simp [law,lo,hi] <;> linarith

theorem valid (h : x ∈ Set.Icc (0:ℝ) (1/9)) : Examples.Valid (law x) := by
  refine ⟨fun i => h.1.trans (least h i),?_⟩
  simp [law,lo,hi,Fin.sum_univ_succ]
  ring

theorem symmetric (h : x ∈ Set.Icc (0:ℝ) (1/9)) :
    lo x + hi x = 1-x ∧ lo x * hi x * (27*x+4) = (2*x-1)^2 := by
  refine ⟨by unfold lo hi; ring,?_⟩
  have e : (Real.sqrt (disc x))^2 * (27*x+4) = x*(27*x^2-66*x+35) := by
    rw [Real.sq_sqrt (bounds h).1,disc,div_mul_cancel₀ _ (by linarith [h.1])]
  unfold lo hi
  linear_combination -e / 4

theorem inverse_sum (h : x ∈ Set.Icc (0:ℝ) (1/9)) :
    1/(x+1/3)+1/(lo x+1/3)+1/(hi x+1/3) = 27/5 := by
  have hx := h.1
  have u : 0 ≤ lo x := (valid h).1 1
  have v : 0 ≤ hi x := (valid h).1 2
  obtain ⟨a,b⟩ := symmetric h
  have w : hi x = 1-x-lo x := by linarith
  field_simp
  rw [w] at b ⊢
  linear_combination -27*b

theorem constant_gain (h : x ∈ Set.Icc (0:ℝ) (1/9)) :
    gain (law x) (1/2) = 1/5 := by
  obtain ⟨u,v⟩ := valid h
  rw [gain_shift u v (show (1/2:ℝ) ∈ Set.Ioo 0 1 by constructor <;> norm_num)]
  have e := inverse_sum h
  norm_num [weight,shift,law,Fin.sum_univ_succ] at e ⊢
  linarith

theorem left : law 0 = Examples.d := by
  funext i
  fin_cases i <;> norm_num [law,Examples.d,disc,lo,hi]

theorem right : law (1/9) = Examples.c := by
  have e : Real.sqrt (disc (1/9)) = 2/3 := by
    apply (Real.sqrt_eq_iff_mul_self_eq_of_pos (by norm_num : (0:ℝ) < 2/3)).mpr
    norm_num [disc]
  funext i
  fin_cases i <;> norm_num [law,Examples.c,lo,hi,e]

end Unified.Doublet
