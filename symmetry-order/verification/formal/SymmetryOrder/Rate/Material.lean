import SymmetryOrder.Rate.Divergence

noncomputable section

namespace SymmetryOrder.Rate.Warp

/-!
# Positivity of the matter model and a strict dominant energy test

In the orthonormal frame the future causal cone can be normalized
to (1,x,y,z) with x²+y²+z² ≤ 1. Test the stress on *two* such
vectors, including the off-diagonal flux. The normalization 8πG
is positive.
-/

structure Bounds (r m p q : ℝ) : Prop where
  energy : 5/2 ≤ r
  flux : |m| ≤ 1/10
  first : -(5/4) ≤ p ∧ p ≤ -3/4
  second : -(5/4) ≤ q ∧ q ≤ -3/4

def target (r m p q t x y z : ℝ) :=
  (r-2)*t^2+2*m*t*x+(p+2)*x^2+(q+2)*(y^2+z^2)

def strict (r m p q : ℝ) := ∀ x y z X Y Z : ℝ,
  x^2+y^2+z^2 ≤ 1 → X^2+Y^2+Z^2 ≤ 1 →
    0 < r+m*x+m*X+p*x*X+q*(y*Y+z*Z)

theorem cross {a c : ℝ} (h : |a| ≤ c) (x y : ℝ) :
    -(c*(x^2+y^2)) ≤ 2*a*x*y := by
  have e := mul_nonneg (sub_nonneg.mpr (abs_le.mp h).2) (sq_nonneg (x-y))
  have f := mul_nonneg (by linarith [(abs_le.mp h).1] : 0 ≤ c+a) (sq_nonneg (x+y))
  linarith

variable {r m p q : ℝ} (h : Bounds r m p q)
include h

theorem material :
    0 < potential r p q ∧
    ∀ t x y z, 0 < t^2+x^2+y^2+z^2 → 0 < target r m p q t x y z := by
  constructor
  · unfold potential
    linarith [h.energy,h.first.2,h.second.2]
  intro t x y z hpos
  have a := mul_le_mul_of_nonneg_right h.energy (sq_nonneg t)
  have b := mul_le_mul_of_nonneg_right h.first.1 (sq_nonneg x)
  have c := mul_le_mul_of_nonneg_right h.second.1 (add_nonneg (sq_nonneg y) (sq_nonneg z))
  unfold target
  linarith [cross h.flux t x,sq_nonneg x,sq_nonneg y,sq_nonneg z]

theorem dominant : strict r m p q := by
  intro x y z X Y Z hx hX
  have a := cross (show |p| ≤ 5/4 from abs_le.mpr ⟨h.first.1,by linarith [h.first.2]⟩) x X
  have hq : |q| ≤ 5/4 := abs_le.mpr ⟨h.second.1,by linarith [h.second.2]⟩
  have b := cross hq y Y
  have c := cross hq z Z
  have d := cross h.flux 1 x
  have e := cross h.flux 1 X
  linarith [h.energy,sq_nonneg y,sq_nonneg z,sq_nonneg Y,sq_nonneg Z]

end SymmetryOrder.Rate.Warp
