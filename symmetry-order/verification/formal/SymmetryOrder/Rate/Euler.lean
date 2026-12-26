import SymmetryOrder.Rate.Equations
import SymmetryOrder.Rate.Chart

noncomputable section

open Real

namespace SymmetryOrder.Rate.Warp
open Radial.Frame Radial.Frame.Axis

/-!
# The identity map into a prescribed material target

At the identity the field equation with its target index lowered is
the g-trace of the difference of the target and domain connections,
minus dV. In the same frame for both metrics use the Koszul difference
formula, with g-covariant derivatives of H. The inputs below are the
frame derivatives of the four scalar component functions.
-/

variable (J : Evolving) (r m p q : ℝ) (dr dm dp dq : Axis → ℝ)

def kinetic := field (r-2) m (p+2) (q+2)
def cov (a b c : Axis) :=
  field (dr a) (dm a) (dp a) (dq a) b c -
    sum4 fun i => J.gamma a b i * kinetic r m p q i c +
      J.gamma a c i * kinetic r m p q b i

def force (a : Axis) :=
  (sum4 fun b => sign b * (cov J r m p q dr dm dp dq b b a +
    cov J r m p q dr dm dp dq b a b - cov J r m p q dr dm dp dq a b b)/2) -
    (dr a - dp a - 2*dq a)/2

theorem reduced :
    force J r m p q dr dm dp dq = fun a =>
      match a with
      | time => -dr time+dm ray+2*J.h*m-J.a*(r+p)-2*J.b*(r+q)
      | ray => -dm time+dp ray-2*(J.a+J.b)*m+2*J.h*(p-q)
      | pol => dq pol
      | azi => dq azi := by
  funext a
  cases a <;> simp only [force,cov,kinetic,field,sum4,sign,Evolving.gamma] <;> ring

end SymmetryOrder.Rate.Warp

namespace SymmetryOrder.Rate.Shape

variable {P : Type} [Motion P]

open Radial.Frame Radial.Frame.Axis

def gradient (ε : P) (t x θ : ℝ) (F : P → ℝ → ℝ → ℝ) :=
  diff ε t x θ (fun u z _ => F ε u z)

def euler (ε : P) (t x θ : ℝ) :=
  Warp.force (jet ε t x θ) (density ε t x) (j ε t x) (firstP ε t x) (secondP ε t x)
    (gradient ε t x θ density) (gradient ε t x θ j)
    (gradient ε t x θ firstP) (gradient ε t x θ secondP)

theorem material_equation {ε : P} {x : ℝ} (h : small ε) (hx : 0 < sin x) (t θ : ℝ) :
    euler ε t x θ = 0 := by
  obtain ⟨a,b⟩ := equations h hx t
  rw [euler,Warp.reduced]
  funext i
  cases i
  · exact a
  · exact b
  · simp [gradient,diff]
  · rfl

end SymmetryOrder.Rate.Shape
