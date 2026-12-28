import SymmetryOrder.Directional.Connection
import SymmetryOrder.Intrinsic.Principal

noncomputable section

namespace SymmetryOrder.Intrinsic.Spherical

open Directional.Berger Index

/-!
# Spherical geometry in an orthonormal frame

For the diagonal metric with positive lapse N, radial length A and
areal radius R, write T=N⁻¹∂t, X=A⁻¹∂r, Y=R⁻¹∂θ and Z=(R sin θ)⁻¹∂φ.
The frame coefficients are a=X log N, h=T log A, u=T log R,
b=X log R, c=cot θ/R. The quantity l denotes R⁻².
-/

structure Coeff where
  a : ℝ
  h : ℝ
  u : ℝ
  b : ℝ
  c : ℝ

namespace Coeff

variable (p : Coeff)

def bracket : Index → Index → Index → ℝ
  | T, X, T => p.a
  | T, X, X => -p.h
  | X, T, T => -p.a
  | X, T, X => p.h
  | T, Y, Y | T, Z, Z => -p.u
  | Y, T, Y | Z, T, Z => p.u
  | X, Y, Y | X, Z, Z => -p.b
  | Y, X, Y | Z, X, Z => p.b
  | Y, Z, Z => -p.c
  | Z, Y, Z => p.c
  | _, _, _ => 0

def gamma : Index → Index → Index → ℝ
  | T, T, X | T, X, T => p.a
  | X, X, T | X, T, X => p.h
  | Y, T, Y | Y, Y, T | Z, T, Z | Z, Z, T => p.u
  | Y, X, Y | Z, X, Z => p.b
  | Y, Y, X | Z, Z, X => -p.b
  | Z, Y, Z => p.c
  | Z, Z, Y => -p.c
  | _, _, _ => 0

theorem torsion (i j k : Index) :
    p.gamma i j k - p.gamma j i k = p.bracket i j k := by
  cases i <;> cases j <;> cases k <;> simp [gamma,bracket]

theorem metric (i j k : Index) :
    signature k * p.gamma i j k + signature j * p.gamma i k j = 0 := by
  cases i <;> cases j <;> cases k <;> simp [gamma,signature]

end Coeff

structure Jet extends Coeff where
  l : ℝ
  Ta : ℝ
  Th : ℝ
  Tu : ℝ
  Tb : ℝ
  Xa : ℝ
  Xh : ℝ
  Xu : ℝ
  Xb : ℝ

namespace Jet

variable (p : Jet)

def diff : Index → Coeff
  | T => ⟨p.Ta,p.Th,p.Tu,p.Tb,-p.u*p.c⟩
  | X => ⟨p.Xa,p.Xh,p.Xu,p.Xb,-p.b*p.c⟩
  | Y => ⟨0,0,0,0,-p.l-p.c^2⟩
  | Z => ⟨0,0,0,0,0⟩

def curvature (i j k m : Index) :=
  let g := p.gamma
  (p.diff i).gamma j k m - (p.diff j).gamma i k m +
    Directional.Berger.sum (fun s =>
      g j k s * g i s m - g i k s * g j s m - p.bracket i j s * g s k m)

def ricci (j k : Index) := Directional.Berger.sum (fun i => p.curvature i j k i)
def scalar := Directional.Berger.sum (fun i => signature i * p.ricci i i)
def einstein (i j : Index) := p.ricci i j -
  (if i = j then signature i * p.scalar/2 else 0)

def radial := p.Th + p.h^2 - p.Xa - p.a^2
def timeSphere := p.Tu + p.u^2 - p.a*p.b
def cross := p.h*p.u - p.Xb - p.b^2
def round := p.l + p.u^2 - p.b^2
def momentum := p.Xu + p.b*p.u - p.h*p.b
def transport := p.Tb + p.u*p.b - p.a*p.u

def block (tt tx xt xx yy : ℝ) : Index → Index → ℝ
  | T,T => tt
  | T,X => tx
  | X,T => xt
  | X,X => xx
  | Y,Y | Z,Z => yy
  | _,_ => 0

set_option maxHeartbeats 2200000 in
theorem contraction :
    p.ricci = block (-p.radial-2*p.timeSphere) (-2*p.transport) (-2*p.momentum)
      (p.radial+2*p.cross) (p.timeSphere+p.cross+p.round) := by
  funext i j
  cases i <;> cases j <;>
    simp [ricci,block,curvature,diff,Directional.Berger.sum,Coeff.gamma,Coeff.bracket,
      radial,timeSphere,cross,round,momentum,transport] <;> ring

end Jet
end SymmetryOrder.Intrinsic.Spherical
