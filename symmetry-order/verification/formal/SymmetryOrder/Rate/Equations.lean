import SymmetryOrder.Rate.SourceDerivative

noncomputable section

open Real

namespace SymmetryOrder.Rate.Shape

variable {P : Type} [Motion P]

/-!
# Independent tests of the matter equations

The following two expressions are the time and radial components
of the stress divergence in the frame. All four derivatives are
evaluated on the displayed fields, never imposed as balance laws.
-/

def eqTime (ε : P) (t x : ℝ) :=
  -deriv (fun z => density ε z x) t + deriv (j ε t) x/X ε t x +
    2*H ε t x*j ε t x - α ε t x*(density ε t x+firstP ε t x) -
    2*β ε t x*(density ε t x+secondP ε t x)
def eqRadial (ε : P) (t x : ℝ) :=
  -deriv (fun z => j ε z x) t + deriv (firstP ε t) x/X ε t x -
    2*(α ε t x+β ε t x)*j ε t x + 2*H ε t x*(firstP ε t x-secondP ε t x)

theorem equations {ε : P} {x : ℝ} (h : small ε) (hx : 0 < sin x) (t : ℝ) :
    eqTime ε t x = 0 ∧ eqRadial ε t x = 0 := by
  obtain ⟨_,ha,hw,_⟩ := points h t x
  have hp := (regular ha hw hx).1
  let J := jet ε t x 1
  have ha₁ : Warp.ρ J = density ε t x := by
    rw [Warp.ρ,tangential ha hw hx]
    simp only [Warp.L,J,jet,neg_neg,density]
  have ha₂ : Warp.radial J = firstP ε t x := by rw [Warp.radial,tangential ha hw hx]; rfl
  have ha₃ : Warp.lateral J = secondP ε t x := by
    simp only [Warp.lateral,Warp.L,J,jet,neg_neg,secondP]
  have ha₄ : Warp.j J (s ε t x) = j ε t x := momentum ha hw hx 1
  have e := Warp.bianchi J (-2*s ε t x) (s ε t x) (Ds ε t x) (Dv ε t x)
  rw [ha₁,ha₂,ha₃,ha₄] at e
  rw [eqTime,eqRadial,(time_density h hx t).deriv,(space_flux h hx t).deriv,
    (time_flux h hx t).deriv,(space_pressure h hx t).deriv,mul_div_cancel_right₀ _ hp.ne',
    mul_div_cancel_right₀ _ hp.ne']
  exact e

end SymmetryOrder.Rate.Shape
