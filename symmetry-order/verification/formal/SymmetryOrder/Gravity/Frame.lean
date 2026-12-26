import SymmetryOrder.Gravity.Model

noncomputable section

open Filter Set MeasureTheory Real
open scoped Topology ENNReal NNReal

namespace SymmetryOrder.Radial

/-!
# Orthonormal-frame calculation, §§12–13 and 18–20

Order of axes: N⁻¹∂t, ∂ξ, r⁻¹∂θ, (r sin θ)⁻¹∂φ. We work on
r > 0 and sin θ ≠ 0. The signature is (-+++). No vanishing time
derivative of the lapse or of its radial acceleration is required.
-/

namespace Frame

inductive Axis where
  | time | ray | pol | azi
  deriving DecidableEq

open Axis

def sum4 (f : Axis → ℝ) := f time + f ray + f pol + f azi

def sign : Axis → ℝ
  | time => -1
  | _ => 1

/-- a = Nξ/N, h = q/r, c = cot θ/r. The last four fields are
the time derivative of a, Nξξ/N, qξ/r and 1/r². -/
structure Jet where
  a : ℝ
  h : ℝ
  c : ℝ
  atime : ℝ
  nxx : ℝ
  rxx : ℝ
  invArea : ℝ

namespace Jet

variable (J : Jet)

/-- Directional derivative of the logarithm of the scale multiplying
the second coordinate vector. Its time/time entry cancels identically. -/
def dlog (nt : ℝ) : Axis → Axis → ℝ
  | time, time => nt
  | ray, time => -J.a
  | ray, pol | ray, azi => -J.h
  | pol, azi => -J.c
  | _, _ => 0

def bracket (nt : ℝ) (i j k : Axis) :=
  (if j = k then J.dlog nt i j else 0) - (if i = k then J.dlog nt j i else 0)

/-- Coefficient along k of ∇ᵢeⱼ. -/
def gamma : Axis → Axis → Axis → ℝ
  | time, time, ray | time, ray, time => J.a
  | pol, ray, pol | azi, ray, azi => J.h
  | pol, pol, ray | azi, azi, ray => -J.h
  | azi, pol, azi => J.c
  | azi, azi, pol => -J.c
  | _, _, _ => 0

theorem torsion_free (nt : ℝ) (i j k : Axis) :
    J.gamma i j k - J.gamma j i k = J.bracket nt i j k := by
  cases i <;> cases j <;> cases k <;> simp [bracket,dlog,gamma]

theorem metric_compatible (i j k : Axis) :
    sign k * J.gamma i j k + sign j * J.gamma i k j = 0 := by
  cases i <;> cases j <;> cases k <;> simp [gamma,sign]

def direction : Axis → Jet
  | time => ⟨J.atime,0,0,0,0,0,0⟩
  | ray => ⟨J.nxx-J.a^2, J.rxx-J.h^2,-J.h*J.c,0,0,0,0⟩
  | pol => ⟨0,0,-J.invArea-J.c^2,0,0,0,0⟩
  | azi => ⟨0,0,0,0,0,0,0⟩

/-- R(eᵢ,eⱼ)eₖ in the non-coordinate frame, component l. -/
def R (i j k l : Axis) :=
  (J.direction i).gamma j k l - (J.direction j).gamma i k l +
    sum4 (fun b => J.gamma j k b * J.gamma i b l - J.gamma i k b * J.gamma j b l -
      J.bracket 0 i j b * J.gamma b k l)

def ric (j k : Axis) := sum4 (fun i => J.R i j k i)
def scalar := sum4 (fun i => sign i * J.ric i i)
def ein (i j : Axis) := J.ric i j - if i = j then sign i * J.scalar / 2 else 0

def kt := J.invArea-J.h^2
def kr := -J.rxx

theorem sectional :
    J.R pol azi azi pol = J.kt ∧ J.R ray pol pol ray = J.kr ∧
    J.R ray azi azi ray = J.kr ∧ J.R ray time time ray = J.nxx ∧
    J.R azi time time azi = J.a*J.h ∧ J.R pol time time pol = J.a*J.h := by
  refine ⟨?_,?_,?_,?_,?_,?_⟩ <;> simp [R,kt,kr,direction,gamma,sum4,bracket,dlog] <;> ring

theorem boosted_tide (γ v : ℝ) :
    γ^2*(J.R azi time time azi + v*(J.R azi pol time azi + J.R azi time pol azi) +
      v^2*J.R azi pol pol azi) = γ^2*(J.a*J.h+v^2*J.kt) := by
  simp [R,kt,direction,gamma,sum4,bracket,dlog]
  left; left; ring

theorem ricci (i j : Axis) :
    J.ric i j = match i, j with
      | time, time => J.nxx + 2*J.a*J.h
      | ray, ray => -J.nxx + 2*J.kr
      | pol, pol | azi, azi => -J.a*J.h + J.kr + J.kt
      | _, _ => 0 := by
  cases i <;> cases j <;> simp [ric,R,direction,gamma,sum4,bracket,dlog,kt,kr] <;> ring

theorem scalar_formula :
    J.scalar = 2*J.kt + 4*J.kr - 2*J.nxx - 4*J.a*J.h := by
  simp [scalar,sum4,ricci,sign]
  ring

theorem einstein (i j : Axis) :
    J.ein i j = match i, j with
      | time, time => J.kt + 2*J.kr
      | ray, ray => 2*J.a*J.h - J.kt
      | pol, pol | azi, azi => J.nxx + J.a*J.h - J.kr
      | _, _ => 0 := by
  cases i <;> cases j <;> simp [ein,ricci,sign,scalar_formula] <;> ring

end Jet

end Frame

end SymmetryOrder.Radial

end
