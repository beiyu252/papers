import SymmetryOrder.Rate.Cut

noncomputable section

open Real MeasureTheory

namespace SymmetryOrder.Rate.Cut

/-!
# The trace-only response on a flat spatial slice

The geometric inputs include the Gauss-Bonnet integral on a
two-sphere. This file proves the weighted integral identity and
its strict sign when the integrated squared shear is positive.
-/

variable {X : Type*} [MeasurableSpace X] (s : Cut X)
    (f g : X → ℝ) (ht : ∀ x, s.T x = 0) (hh : ∀ x, s.H x = f x + g x)
    (gb : (∫ x, f x*g x*s.J x ∂s.μ) = 4*π)

def gap := ∫ x, (f x-g x)^2*s.J x ∂s.μ

include ht hh gb

theorem trace : s.moment + 16*π = -s.gap f g := by
  have hi : Integrable (fun x => f x*g x*s.J x) s.μ := by
    by_contra hn
    have hz := integral_undef hn
    rw [gb] at hz
    exact (by positivity : 0 < 4*π).ne hz.symm
  have e (x : X) :
      (s.T x^2-s.H x^2)*s.J x + 4*(f x*g x*s.J x) = -((f x-g x)^2*s.J x) := by
    rw [ht,hh]
    ring
  have l := integral_add s.regular (hi.const_mul (4:ℝ))
  simp only [e,integral_neg,integral_const_mul,gb] at l
  unfold moment gap
  linarith

variable {G : ℝ} {F : ℝ → ℝ → ℝ} (cal : Standard G s.R F)
include cal

theorem shear_penalty :
    s.physical F = -(s.R/(32*π*G))*s.gap f g := by
  rw [s.identify cal,Radial.Surface.hawking,← R]
  have eq := s.trace f g ht hh gb
  rw [show s.moment = -s.gap f g - 16*π by linarith]
  by_cases hg : G = 0
  · simp [hg]
  field_simp
  ring

theorem negative (hg : 0 < G) (hs : 0 < s.gap f g) : s.physical F < 0 := by
  rw [s.shear_penalty f g ht hh gb cal,neg_mul]
  have hp := s.radius_pos
  exact neg_neg_of_pos (by positivity)

end SymmetryOrder.Rate.Cut
