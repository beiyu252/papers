import SymmetryOrder.Kasner.Exponents

noncomputable section

open Real Set

namespace SymmetryOrder.Kasner

/-!
# Traces of the principal rates

The ordinary six-direction statistic uses only the first two moments.
The nonlinear instrument retains a third invariant.
-/

open Directional.Axes

namespace Powers

variable (P : Powers)

theorem cubes : P.p^3 + P.q^3 + P.r^3 = 1+3*P.det := by
  unfold det
  linear_combination (P.p^2+P.q^2+P.r^2-P.p*P.q-P.q*P.r-P.r*P.p) * P.trace +
    P.squares - P.pair

theorem fourth : P.p^4 + P.q^4 + P.r^4 = 1+4*P.det := by
  have h : (P.p*P.q)^2+(P.q*P.r)^2+(P.r*P.p)^2 = -2*P.det := by
    unfold det
    linear_combination (P.p*P.q+P.q*P.r+P.r*P.p)*P.pair - 2*P.p*P.q*P.r*P.trace
  linear_combination (P.p^2+P.q^2+P.r^2+1)*P.squares - 2*h

def transform (l x a : ℝ) := x*a + l*(x*a)^2

def probe (l x : ℝ) : Six ℝ :=
  pack (transform l x P.p) (transform l x P.q) (transform l x P.r) 0 0 0

theorem cost3 (a b c : ℝ) :
    square (read (pack a b c 0 0 0)) = ((a+b+c)^2+2*(a^2+b^2+c^2))/15 := by
  rw [split]
  simp [theta,Directional.Axes.frobenius,shear]
  ring

theorem first (l x : ℝ) :
    transform l x P.p + transform l x P.q + transform l x P.r = x + l*x^2 := by
  unfold transform
  linear_combination x*P.trace + l*x^2*P.squares

theorem second (l x : ℝ) :
    transform l x P.p ^ 2 + transform l x P.q ^ 2 + transform l x P.r ^ 2 =
      x^2 + 2*l*x^3*(1+3*P.det) + l^2*x^4*(1+4*P.det) := by
  unfold transform
  linear_combination x^2*P.squares + 2*l*x^3*P.cubes + l^2*x^4*P.fourth

def baseTerm (l x : ℝ) := x^2*(1+l*x)^2/5
def response (l x : ℝ) := 4*l*x^3*(3+2*l*x)/15

theorem moment (l x : ℝ) :
    square (read (P.probe l x)) = baseTerm l x + response l x * P.det := by
  rw [probe,cost3,P.first,P.second,baseTerm,response]
  ring

theorem ordinary (x : ℝ) :
    theta (P.probe 0 x) = x/3 ∧
    Directional.Axes.frobenius (shear (P.probe 0 x)) = 2*x^2/3 ∧
    square (read (P.probe 0 x)) = x^2/5 := by
  have h : theta (P.probe 0 x) = x/3 := by
    simp only [probe,theta,pack]
    change (transform 0 x P.p + transform 0 x P.q + transform 0 x P.r) / 3 = _
    rw [first,zero_mul,add_zero]
  have eq : square (read (P.probe 0 x)) = x^2/5 := by
    rw [moment,baseTerm,response]
    ring
  refine ⟨h,?_,eq⟩
  rw [split,h] at eq
  linarith only [eq]

end Powers

end SymmetryOrder.Kasner
