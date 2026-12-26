import SymmetryOrder.Gravity.Evolving

noncomputable section

namespace SymmetryOrder.Rate.Warp

open Radial.Frame Radial.Frame.Axis

/-!
# Spherical synchronous geometry without separation of variables

The orthonormal derivatives are time and D = X⁻¹ ∂χ. In the notation
of Frame.Evolving, a and b are the logarithmic rates of X and R,
h = D log R, u and v are the second time derivatives divided by the
lengths, and rxx = D²R/R. The new entries are d = D a, s = D b.
-/

variable (J : Evolving) (d s : ℝ)

def direction (i : Axis) : Evolving :=
  match i with
  | time => { J.direction time with h := s-J.a*J.h }
  | ray => { J.direction ray with a := d, b := s }
  | pol => J.direction pol
  | azi => J.direction azi

def curvature (i j k l : Axis) :=
  (direction J d s i).gamma j k l - (direction J d s j).gamma i k l +
    sum4 (fun a => J.gamma j k a * J.gamma i a l - J.gamma i k a * J.gamma j a l -
      J.bracket 0 i j a * J.gamma a k l)

def ricci (j k : Axis) := sum4 (fun i => curvature J d s i j k i)
def scalar := sum4 (fun i => sign i * ricci J d s i i)
def tensor (i j : Axis) := ricci J d s i j - if i = j then sign i * scalar J d s / 2 else 0

theorem contraction (i j : Axis) :
    ricci J d s i j =
      J.ric i j - match i,j with
                  | time, ray | ray,time => 2*s
                  | _,_ => 0 := by
  cases i <;> cases j <;>
    simp [ricci,curvature,direction,Evolving.ric,Evolving.R,sum4,Evolving.gamma,Evolving.direction] <;> ring

theorem traced : scalar J d s = J.scalar := by
  simp [scalar,Evolving.scalar,sum4,contraction]

def field (ρ j p w : ℝ) : Axis → Axis → ℝ
  | time, time => ρ
  | time, ray | ray, time => j
  | ray, ray => p
  | pol, pol | azi, azi => w
  | _,_ => 0

def K := J.invArea-J.h^2
def L := -J.rxx
def ρ := K J + 2*L J + 2*J.a*J.b + J.b^2
def j := 2*((J.a-J.b)*J.h-s)
def radial := -K J-J.b^2-2*J.v
def lateral := -L J-J.a*J.b-J.u-J.v

theorem einstein : tensor J d s = field (ρ J) (j J s) (radial J) (lateral J) := by
  funext i k
  rw [tensor,contraction,traced,sub_right_comm]
  change J.ein i k - _ = _
  rw [J.einstein]
  cases i <;> cases k <;>
    simp [field,ρ,j,radial,lateral,K,L,Evolving.slice,Jet.kt,Jet.kr] <;> ring

theorem angular :
    curvature J d s pol azi azi pol = K J + J.b^2 := by
  simp [curvature,direction,Evolving.gamma,Evolving.direction,Evolving.bracket,
    Evolving.dlog,sum4,K]
  ring

end SymmetryOrder.Rate.Warp
