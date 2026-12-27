import SymmetryOrder.Directional.TightFrame
import SymmetryOrder.Rate.Planar

noncomputable section

open Real

namespace SymmetryOrder.Directional.Axes

open Rate.Directions

/-!
# The required quadratic contraction

The spatial frame is adapted to the marked surface, with the third axis
normal to it. For an arbitrary frame one uses the cofactor in the actual
normal direction. The identity is polynomial, including at zero rank.
-/

def plane (K : Six ℝ) : Form := form (K 0) (K 1) (K 3)

def normalSquare (K : Six ℝ) := K 2^2 + K 4^2 + K 5^2

def sectional (K : Six ℝ) :=
  theta K^2 - theta K * shear K 2 + normalSquare (shear K) - frobenius (shear K)/2

theorem tangent (K : Six ℝ) : det (plane K) = K 0 * K 1 - K 3^2 := by
  simp only [plane,form,det]
  ring

theorem shear_section (K : Six ℝ) : det (plane K) = sectional K := by
  rw [tangent]
  simp [sectional,normalSquare,frobenius,shear,theta]
  ring

def cof (K : Six ℝ) : Six ℝ :=
  pack (K 1*K 2-K 4^2) (K 2*K 0-K 5^2) (K 0*K 1-K 3^2)
    (K 5*K 4-K 3*K 2) (K 3*K 5-K 4*K 0) (K 4*K 3-K 5*K 1)

def pair (K : Six ℝ) (x y z u v w : ℝ) :=
  K 0*x*u+K 1*y*v+K 2*z*w+K 3*(x*v+y*u)+K 4*(y*w+z*v)+K 5*(z*u+x*w)

set_option maxHeartbeats 600000 in
theorem general (K : Six ℝ) (x y z u v w : ℝ) :
    ray K x y z * ray K u v w - pair K x y z u v w ^ 2 =
    ray (cof K) (y*w-z*v) (z*u-x*w) (x*v-y*u) := by
  simp only [ray,pair,cof,p0,p1,p2,p3,p4,p5,smul_eq_mul]
  ring

theorem principal (a b c x y z : ℝ) :
    ray (cof (pack a b c 0 0 0)) x y z = x^2*b*c+y^2*c*a+z^2*a*b := by
  simp [cof,ray]
  ring

set_option maxHeartbeats 800000 in
theorem oriented (K : Six ℝ) (a b c : ℝ) :
    ray (cof K) a b c =
      (a^2+b^2+c^2)*(theta K^2 - frobenius (shear K)/2) -
      theta K * ray (shear K) a b c +
      (shear K 0*a+shear K 3*b+shear K 5*c)^2 +
      (shear K 3*a+shear K 1*b+shear K 4*c)^2 +
      (shear K 5*a+shear K 4*b+shear K 2*c)^2 := by
  simp only [ray,frobenius,cof,shear,p0,p1,p2,p3,p4,p5,smul_eq_mul,theta]
  ring

end SymmetryOrder.Directional.Axes
