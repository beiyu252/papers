import SymmetryOrder.Rate.Shape
import SymmetryOrder.Rate.Warp

noncomputable section

open Real

namespace SymmetryOrder.Rate.Shape

variable {P : Type} [Motion P]

open Radial.Frame

/-!
# Coefficients without polar singularities

The trigonometric arguments enter the curvature scalars only through
z=sin²χ, sinχ cosχ and functions of the material clock.
-/

def y (ε : P) (t x : ℝ) := f ε t * sin x^2
def B (r : ℝ) := (1+r)^2*(1+3*r)
def Bp (r : ℝ) := (1+r)*(5+9*r)
def Bq (r : ℝ) := 5+7*r+3*r^2
def D (ε : P) (t : ℝ) := drift ε t / scale ε t
def E (ε : P) (t : ℝ) := second ε t / scale ε t
def c (ε : P) (t x : ℝ) := fp ε t * sin x^2/W ε t x
def g (ε : P) (t x : ℝ) := fpp ε t * sin x^2/W ε t x
def α (ε : P) (t x : ℝ) := D ε t - 2*c ε t x
def β (ε : P) (t x : ℝ) := D ε t + c ε t x
def u (ε : P) (t x : ℝ) := E ε t - 4*D ε t*c ε t x + 6*(c ε t x)^2 - 2*g ε t x
def v (ε : P) (t x : ℝ) := E ε t + 2*D ε t*c ε t x + g ε t x
def s (ε : P) (t x : ℝ) := 2*fp ε t*sin x*cos x/scale ε t

def kt (ε : P) (t x : ℝ) :=
  (B (y ε t x)^2 - f ε t*Bq (y ε t x)*(B (y ε t x)+1))/
    (scale ε t^2*W ε t x^2)
def kr (ε : P) (t x : ℝ) :=
  W ε t x * (B (y ε t x)-2*f ε t*cos x^2*Bp (y ε t x))/scale ε t^2
def j (ε : P) (t x : ℝ) :=
  -2*fp ε t*sin x*cos x*(5+9*y ε t x)/scale ε t

def jet (ε : P) (t x θ : ℝ) : Evolving where
  a := α ε t x
  b := β ε t x
  h := Q ε t x/R ε t x
  c := cos θ/sin θ/R ε t x
  u := u ε t x
  v := v ε t x
  rxx := -kr ε t x
  invArea := 1/R ε t x^2

theorem polynomial (r : ℝ) : B r-1 = r*Bq r := by
  unfold B Bq
  ring

theorem equivalent_Q (ε : P) (t x : ℝ) : Q ε t x = B (y ε t x)*cos x := rfl

theorem Qx (ε : P) (t x : ℝ) :
    HasDerivAt (Q ε t)
      ((2*f ε t*cos x^2*Bp (y ε t x)-B (y ε t x))*sin x) x := by
  have hy := ((hasDerivAt_sin x).pow 2).const_mul (f ε t)
  apply ((((Wx ε t x).pow 2).mul ((hy.const_mul 3).const_add 1)).mul
    (hasDerivAt_cos x)).congr_deriv
  simp only [Pi.mul_apply,Pi.pow_apply,W,y,B,Bp]
  ring

variable {ε : P} {t x : ℝ} (ha : 0 < scale ε t) (hw : 0 < W ε t x)
    (hx : 0 < sin x)

include ha hw hx

theorem regular : 0 < X ε t x ∧ 0 < R ε t x := by
  unfold X R
  constructor <;> positivity

theorem tangential (θ : ℝ) : Warp.K (jet ε t x θ) = kt ε t x := by
  have e : 1-Q ε t x^2 =
      sin x^2*(B (y ε t x)^2-f ε t*Bq (y ε t x)*(B (y ε t x)+1)) := by
    rw [equivalent_Q,mul_pow,Real.cos_sq']
    have k := polynomial (y ε t x)
    rw [show y ε t x = f ε t*sin x^2 from rfl] at k ⊢
    linear_combination -(B (f ε t*sin x^2)+1)*k
  change 1/R ε t x^2-(Q ε t x/R ε t x)^2 = _
  rw [div_pow,← sub_div,e,kt,R]
  field_simp

theorem radial : -(deriv (Q ε t) x/X ε t x)/R ε t x = kr ε t x := by
  rw [(Qx ε t x).deriv,X,R,kr]
  field_simp
  ring

theorem momentum (θ : ℝ) : Warp.j (jet ε t x θ) (s ε t x) = j ε t x := by
  change 2*((α ε t x-β ε t x)*(Q ε t x/R ε t x)-s ε t x) = _
  rw [α,β,show D ε t-2*c ε t x-(D ε t+c ε t x) = -3*c ε t x by ring,c,Q,R,s,j]
  change 2*((-3*(fp ε t * sin x^2/W ε t x))*
    (W ε t x^2*(1+3*y ε t x)*cos x/(scale ε t*W ε t x*sin x))-
    2*fp ε t*sin x*cos x/scale ε t) = _
  field_simp
  ring

end SymmetryOrder.Rate.Shape
