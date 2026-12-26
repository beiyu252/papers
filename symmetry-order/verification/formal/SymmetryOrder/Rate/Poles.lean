import SymmetryOrder.Rate.Source

noncomputable section

open Real

namespace SymmetryOrder.Rate.Shape

variable {P : Type} [Motion P]

/-!
# Removing polar-coordinate denominators

Put Z=cos χ on S³. The metric is a round part plus a multiple of
dZ², the flux is a multiple of dZ, and the anisotropic pressure is a
multiple of dZ². The expressions on the right are rational functions
of smooth global coefficients with only a and W in denominators.
-/

def band (w : ℝ) := 1+w+w^2+w^3+w^4+w^5

theorem metric_factor {w f z : ℝ} (hw : w ≠ 0) (h : w = 1+f*z) :
    1/w^4-w^2 = z*(-f*band w/w^4) := by
  field_simp
  rw [h]
  unfold band
  ring

def polynomialK (f z : ℝ) :=
  8*f-19*f^2+(44*f^2-56*f^3)*z+(96*f^3-69*f^4)*z^2+
  (104*f^4-40*f^5)*z^3+(56*f^5-9*f^6)*z^4+12*f^6*z^5

theorem polar_polynomial (f z : ℝ) :
    (1+f*z)^3*(B (f*z)-2*f*(1-z)*Bp (f*z))-
      (B (f*z)^2-f*Bq (f*z)*(B (f*z)+1)) = z*polynomialK f z := by
  unfold B Bq Bp polynomialK
  ring

def pressureFactor (ε : P) (t x : ℝ) :=
  polynomialK (f ε t) (sin x^2)/(scale ε t^2*W ε t x^2) -
    9*D ε t*(fp ε t/W ε t x)+3*sin x^2*(fp ε t/W ε t x)^2-3*fpp ε t/W ε t x

theorem axes {ε : P} (h : small ε) (t x : ℝ) :
    X ε t x^2 - (scale ε t*W ε t x)^2 =
      sin x^2*(scale ε t^2 * (-f ε t*band (W ε t x)/W ε t x^4)) ∧
    j ε t x = sin x * (-2*fp ε t*cos x*(5+9*y ε t x)/scale ε t) ∧
    firstP ε t x - secondP ε t x = sin x^2 * pressureFactor ε t x := by
  have ha := (points h t x).2.1
  have hw := (points h t x).2.2.1
  have eq := metric_factor (w := W ε t x) (f := f ε t) (z := sin x^2) hw.ne' rfl
  have e : kr ε t x-kt ε t x =
      sin x^2*polynomialK (f ε t) (sin x^2)/(scale ε t^2*W ε t x^2) := by
    unfold kr kt
    rw [Real.cos_sq']
    field_simp
    have e₁ := polar_polynomial (f ε t) (sin x^2)
    unfold W y
    linarith only [e₁]
  refine ⟨?_,?_,?_⟩
  · unfold X
    rw [div_pow,mul_pow,← pow_mul]
    norm_num
    linear_combination (scale ε t)^2 * eq
  · unfold j
    ring
  · rw [firstP,secondP,show kr ε t x = kt ε t x+
      sin x^2*polynomialK (f ε t) (sin x^2)/(scale ε t^2*W ε t x^2) by linarith only [e]]
    unfold pressureFactor α β v u c g
    ring

end SymmetryOrder.Rate.Shape
