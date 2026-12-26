import SymmetryOrder.Rate.Warp

noncomputable section

namespace SymmetryOrder.Rate.Warp

open Radial.Frame

/-!
# Differential consistency in a synchronous frame

Write D=X⁻¹∂χ. Its commutator with time is -a D. The identities
below are polynomial at a third jet. Neither pressure nor local
energy balance is used in the mass calibration.
-/

variable (J : Evolving) (d s : ℝ)

def Kt := -2*J.b*(K J+J.h^2)-2*J.h*(s-J.a*J.h)
def Kx := -2*J.h*(K J-L J)
def Lt (Ds : ℝ) := -Ds+d*J.h-2*J.a*L J-2*J.h*s
def st (Dv : ℝ) := Dv-(J.a+2*J.b)*s

def densityT (Ds : ℝ) := Kt J s + 2*Lt J d s Ds +
  2*((J.u-J.a^2)*J.b+J.a*(J.v-J.b^2))+2*J.b*(J.v-J.b^2)
def fluxX (Ds : ℝ) :=
  2*((d-s)*J.h+(J.a-J.b)*(-L J-J.h^2)-Ds)
def fluxT (Dv : ℝ) :=
  2*((J.u-J.a^2-J.v+J.b^2)*J.h+(J.a-J.b)*(s-J.a*J.h)-st J s Dv)
def pressureX (Dv : ℝ) := -Kx J - 2*J.b*s - 2*Dv

theorem commutator (a X xt Fxt Fx : ℝ) (hx : X ≠ 0) (ha : xt = a*X) :
    (Fxt*X-Fx*xt)/X^2 - Fxt/X = -a*(Fx/X) := by
  rw [ha]
  field_simp
  ring

theorem derivatives (Ds Dv : ℝ) :
    -((Ds-d*J.h-J.a*(-L J-J.h^2))-J.a*(-L J-J.h^2))
      - 2*J.h*(s-J.a*J.h) = Lt J d s Ds ∧
    (Dv-2*J.b*s) - J.a*s = st J s Dv := by
  unfold Lt st
  constructor <;> ring

theorem bianchi (Ds Dv : ℝ) :
    -densityT J d s Ds + fluxX J d s Ds + 2*J.h*j J s -
      J.a*(ρ J+radial J) - 2*J.b*(ρ J+lateral J) = 0 ∧
    -fluxT J s Dv + pressureX J s Dv - 2*(J.a+J.b)*j J s +
      2*J.h*(radial J-lateral J) = 0 := by
  unfold densityT fluxX fluxT pressureX Kt Lt Kx st j ρ radial lateral
  constructor <;> ring

/-- The state of four material fields is the identity map to an
internal copy. The coefficients on the target are fixed functions
of its field coordinates, not functions of an external clock. -/
def potential (ρ p q : ℝ) := (ρ-p-2*q)/2-2

theorem matter (r m p q : ℝ) :
    let h₀ := r-2
    let h₁ := p+2
    let h₂ := q+2
    let trace := -h₀+h₁+2*h₂
    let c := trace/2+potential r p q
    field (h₀+c) m (h₁-c) (h₂-c) = field r m p q := by
  dsimp only
  unfold potential
  congr 1 <;> ring

/-- In local field coordinates the coefficient of the field
variation is recovered from the stress divergence by unit Jacobian. -/
theorem invert_identity {ι : Type*} [Fintype ι] [DecidableEq ι] (E : ι → ℝ)
    (h : ∀ b, ∑ i, E i * (if i = b then (1:ℝ) else 0) = 0) :
    ∀ i, E i = 0 := by
  intro i
  simpa using h i

end SymmetryOrder.Rate.Warp
