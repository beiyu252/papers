import SymmetryOrder.Rate.Visits

noncomputable section

open Real Set
open scoped ENNReal

namespace SymmetryOrder.Rate.Shape.Sharp

/-!
# A uniform error floor for one fixed rod

For every orientation the chosen history has two indistinguishable
pairs. At least one of the errors in those pairs must be large. The
constant is attained in this particular four-event experiment.
-/

namespace Rod

variable (w : Rod)

def plus := (2+w.L)*w.ε
def minus := (2-w.L)*w.ε
def high := 1+8/5*w.ε^2
def low := 1+w.ε^2
def right := 1+w.plus^2
def left := 1+w.minus^2
def threshold (G : ℝ) := 4329/3200*w.ε^2/G

def score (A B C D x y : ℝ) :=
  max (max |A-x| |C-x|) (max |B-y| |D-y|)

theorem range_plus : 0 ≤ w.plus ∧ w.plus ≤ 1/100 := by
  unfold plus
  constructor
  · exact mul_nonneg (by linarith [w.orientation.1]) w.positive.le
  · nlinarith [mul_le_mul_of_nonneg_right w.orientation.2 w.positive.le,w.small]

theorem range_minus : 0 ≤ w.minus ∧ w.minus ≤ 1/100 := by
  unfold minus
  constructor
  · exact mul_nonneg (by linarith [w.orientation.2]) w.positive.le
  · nlinarith [mul_le_mul_of_nonneg_right w.orientation.1 w.positive.le,w.small]

theorem spread :
    4329/1600*w.ε^2 ≤ w.right-w.high ∨ 4329/1600*w.ε^2 ≤ w.left-w.low := by
  rcases le_total (3/40:ℝ) w.L with h|h
  · left
    have hl : 83/40*w.ε ≤ w.plus := by
      unfold plus
      nlinarith [mul_le_mul_of_nonneg_right h w.positive.le]
    have e := pow_le_pow_left₀ (mul_nonneg (by norm_num) w.positive.le) hl 2
    unfold right high
    linarith
  · right
    have hl : 77/40*w.ε ≤ w.minus := by
      unfold minus
      nlinarith [mul_le_mul_of_nonneg_right h w.positive.le]
    have e := pow_le_pow_left₀ (mul_nonneg (by norm_num) w.positive.le) hl 2
    unfold left low
    linarith

theorem floor {G : ℝ} (hg : 0 < G) (x y : ℝ) :
    w.threshold G ≤ score (w.high/G) (w.low/G) (w.right/G) (w.left/G) x y := by
  have aux (A C z : ℝ) (h : 4329/1600*w.ε^2 ≤ C-A) :
      w.threshold G ≤ max |A/G-z| |C/G-z| := by
    have hv : 2*w.threshold G ≤ C/G-A/G := by
      rw [threshold,← mul_div_assoc,← sub_div]
      exact div_le_div_of_nonneg_right (by linarith) hg.le
    rcases le_total (w.threshold G) |A/G-z| with e|e
    · exact e.trans (le_max_left _ _)
    · exact le_trans (by linarith [neg_le_abs (A/G-z),le_abs_self (C/G-z)]) (le_max_right _ _)
  rcases w.spread with h|h
  · exact (aux _ _ x h).trans (le_max_left _ _)
  · exact (aux _ _ y h).trans (le_max_right _ _)

theorem sharp {G : ℝ} (hg : 0 < G) (h : w.L = 3/40) :
    score (w.high/G) (w.low/G) (w.right/G) (w.left/G)
      ((w.high+w.right)/(2*G)) ((w.low+w.left)/(2*G)) = w.threshold G := by
  have e (A C : ℝ) (hc : C-A = 4329/1600*w.ε^2) :
      max |A/G-(A+C)/(2*G)| |C/G-(A+C)/(2*G)| = w.threshold G := by
    have a : A/G-(A+C)/(2*G) = -w.threshold G := by
      unfold threshold
      field_simp
      linarith
    have c : C/G-(A+C)/(2*G) = w.threshold G := by
      unfold threshold
      field_simp
      linarith
    have t : 0 ≤ w.threshold G := by unfold threshold; positivity
    rw [a,c,abs_neg,abs_of_nonneg t,max_self]
  rw [score,e w.high w.right,e w.low w.left,max_self]
  · unfold left minus low; rw [h]; ring
  · unfold right plus high; rw [h]; ring

end Rod

end SymmetryOrder.Rate.Shape.Sharp
