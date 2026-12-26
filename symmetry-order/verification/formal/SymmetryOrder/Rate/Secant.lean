import SymmetryOrder.Rate.PairDecoder

noncomputable section

open Real Set MeasureTheory Filter Topology
open scoped ENNReal

namespace SymmetryOrder.Rate.Shape.Sharp

/-!
# A secant estimate for the two-rod inverse on the positive shear branch
-/

namespace Stability

def band (v p : ℝ) := 0 ≤ v ∧ v ≤ 1/100 ∧ v/2 ≤ p ∧ p ≤ 3/2*v

def error (v p u q : ℝ) := max |v^2-u^2| |p^2-q^2|

theorem line {v p u q X Y : ℝ} (a : v ≤ p) (b : u ≤ q)
    (x : X = v+u) (y : Y = p+q) (hx : 0 < X) (hy : 0 < Y) :
    inferred v p - inferred u q =
      (9+11*(Y/X))/15*(v^2-u^2) + (11*(X/Y)-16)/15*(p^2-q^2) := by
  subst X Y
  rw [inferred,inferred,if_pos a,if_pos b]
  field_simp
  ring

theorem slope {v p u q : ℝ} (h : band v p) (k : band u q) (a : v ≤ p) (b : u ≤ q) :
    |inferred v p - inferred u q| ≤ 41/18*error v p u q := by
  by_cases e : v+u = 0
  · have r : v = u := by linarith [h.1,k.1]
    have s : p = q := by linarith [h.1,k.1,h.2.2.2,k.2.2.2]
    rw [r,s]
    simp [error]
  have hx : 0 < v+u := lt_of_le_of_ne (add_nonneg h.1 k.1) (Ne.symm e)
  have hy : 0 < p+q := by linarith
  have t := line a b rfl rfl hx hy
  have c : |(9+11*((p+q)/(v+u)))/15| ≤ 17/10 := by
    have l : 0 ≤ (p+q)/(v+u) := by positivity
    have m : (p+q)/(v+u) ≤ 3/2 := (div_le_iff₀ hx).2 (by linarith [h.2.2.2,k.2.2.2])
    rw [abs_le]
    constructor <;> linarith
  have d : |(11*((v+u)/(p+q))-16)/15| ≤ 26/45 := by
    have l : 2/3 ≤ (v+u)/(p+q) := (le_div_iff₀ hy).2 (by linarith [h.2.2.2,k.2.2.2])
    have m : (v+u)/(p+q) ≤ 1 := (div_le_iff₀ hy).2 (by linarith)
    rw [abs_le]
    constructor <;> linarith
  rw [t]
  have f : |v^2-u^2| ≤ error v p u q := le_max_left _ _
  have g : |p^2-q^2| ≤ error v p u q := le_max_right _ _
  refine (abs_add_le _ _).trans ((add_le_add (Shape.prod c f) (Shape.prod d g)).trans ?_)
  exact le_of_eq (by ring)

theorem other {v p u q : ℝ} (a : p ≤ v) (b : q ≤ u) :
    |inferred v p - inferred u q| ≤ 41/18*error v p u q := by
  have e (x y : ℝ) (h : y ≤ x) : inferred x y = 1+y^2 := by
    unfold inferred
    split
    · have eq : y = x := by linarith
      rw [eq]
      ring
    · rfl
  rw [e _ _ a,e _ _ b,add_sub_add_left_eq_sub]
  exact le_trans (le_max_right _ _) (le_mul_of_one_le_left
    ((abs_nonneg _).trans (le_max_right _ _)) (by norm_num : (1:ℝ) ≤ 41/18))

end Stability

end SymmetryOrder.Rate.Shape.Sharp
