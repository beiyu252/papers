import SymmetryOrder.Gravity.Connection

noncomputable section

namespace SymmetryOrder.Radial.Frame

open Axis

/-!
# Moving radial and angular scales in a spherical orthonormal frame

This is an algebraic connection and curvature calculation. Separated.lean
derives every coefficient and directional derivative from the functions
in the metric. In particular, a and b need not be equal or zero.
-/

structure Evolving where
  a : ℝ    -- longitudinal expansion
  b : ℝ    -- angular expansion
  h : ℝ    -- radial logarithmic derivative of area radius
  c : ℝ    -- cot θ divided by area radius
  u : ℝ    -- longitudinal proper acceleration divided by length
  v : ℝ    -- angular proper acceleration divided by length
  rxx : ℝ  -- second proper radial derivative divided by radius
  invArea : ℝ

namespace Evolving

variable (J : Evolving)

def dlog (nt : ℝ) : Axis → Axis → ℝ
  | time, time => nt
  | time, ray => -J.a
  | time, pol | time, azi => -J.b
  | ray, pol | ray, azi => -J.h
  | pol, azi => -J.c
  | _, _ => 0

def bracket (nt : ℝ) (i j k : Axis) :=
  (if j = k then J.dlog nt i j else 0) - (if i = k then J.dlog nt j i else 0)

def gamma : Axis → Axis → Axis → ℝ
  | ray, time, ray | ray, ray, time => J.a
  | pol, time, pol | pol, pol, time | azi, time, azi | azi, azi, time => J.b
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

variable (nt : ℝ)

theorem koszul (L : Axis → Axis → Axis → ℝ)
    (torsion : ∀ i j k, L i j k - L j i k = J.bracket nt i j k)
    (metric : ∀ i j k, sign k * L i j k + sign j * L i k j = 0)
    (i j k : Axis) :
    2*sign k * L i j k =
      sign k*J.bracket nt i j k - sign i*J.bracket nt j k i + sign j*J.bracket nt k i j := by
  rw [← torsion,← torsion,← torsion]
  linarith only [metric i j k,metric j k i,metric k i j]

theorem connection_unique (L : Axis → Axis → Axis → ℝ)
    (torsion : ∀ i j k, L i j k - L j i k = J.bracket nt i j k)
    (metric : ∀ i j k, sign k * L i j k + sign j * L i k j = 0) :
    L = J.gamma := by
  funext i j k
  have hs : 2*sign k ≠ 0 := by cases k <;> norm_num [sign]
  apply mul_left_cancel₀ hs
  rw [J.koszul nt L torsion metric,J.koszul nt _ (J.torsion_free nt) J.metric_compatible]

def direction : Axis → Evolving
  | time => ⟨J.u-J.a^2,J.v-J.b^2,-J.a*J.h,-J.b*J.c,0,0,0,0⟩
  | ray => ⟨0,0,J.rxx-J.h^2,-J.h*J.c,0,0,0,0⟩
  | pol => ⟨0,0,0,-J.invArea-J.c^2,0,0,0,0⟩
  | azi => ⟨0,0,0,0,0,0,0,0⟩

def R (i j k l : Axis) :=
  (J.direction i).gamma j k l - (J.direction j).gamma i k l +
    sum4 (fun d => J.gamma j k d * J.gamma i d l - J.gamma i k d * J.gamma j d l -
      J.bracket 0 i j d * J.gamma d k l)

def ric (j k : Axis) := sum4 (fun i => J.R i j k i)
def scalar := sum4 (fun i => sign i * J.ric i i)
def ein (i j : Axis) := J.ric i j - if i = j then sign i * J.scalar / 2 else 0

/-- The fixed-time spatial connection is the spatial part of the full
connection with the normal direction removed. -/
def slice : Jet := ⟨0,J.h,J.c,0,0,J.rxx,J.invArea⟩

theorem intrinsic (i j k : Axis) (hi : i ≠ time) (hj : j ≠ time) (hk : k ≠ time) :
    J.gamma i j k = J.slice.gamma i j k := by
  cases i <;> cases j <;> cases k <;> simp_all [gamma,slice,Jet.gamma]

theorem sectional :
    J.R pol azi azi pol = J.slice.kt + J.b^2 ∧
    J.R ray pol pol ray = J.slice.kr + J.a*J.b ∧
    J.R ray azi azi ray = J.slice.kr + J.a*J.b ∧
    J.R ray time time ray = -J.u ∧ J.R pol time time pol = -J.v ∧
    J.R azi time time azi = -J.v := by
  refine ⟨?_,?_,?_,?_,?_,?_⟩ <;>
    simp [R,direction,gamma,sum4,bracket,dlog,slice,Jet.kt,Jet.kr] <;> ring

theorem ricci (i j : Axis) :
    J.ric i j = match i, j with
      | time, time => -J.u-2*J.v
      | time, ray | ray, time => 2*(J.a-J.b)*J.h
      | ray, ray => J.u+2*J.a*J.b+2*J.slice.kr
      | pol, pol | azi, azi => J.v+J.a*J.b+J.b^2+J.slice.kr+J.slice.kt
      | _, _ => 0 := by
  cases i <;> cases j <;>
    simp [ric,R,direction,gamma,sum4,bracket,dlog,slice,Jet.kt,Jet.kr] <;> ring

theorem scalar_formula :
    J.scalar = 2*J.u+4*J.v+4*J.a*J.b+2*J.b^2+2*J.slice.kt+4*J.slice.kr := by
  simp [scalar,sum4,ricci,sign]
  ring

theorem einstein (i j : Axis) :
    J.ein i j = match i, j with
      | time, time => J.slice.kt+2*J.slice.kr+2*J.a*J.b+J.b^2
      | time, ray | ray, time => 2*(J.a-J.b)*J.h
      | ray, ray => -J.slice.kt-J.b^2-2*J.v
      | pol, pol | azi, azi => -J.slice.kr-J.a*J.b-J.u-J.v
      | _, _ => 0 := by
  cases i <;> cases j <;> simp [ein,ricci,sign,scalar_formula] <;> ring

end Evolving

end SymmetryOrder.Radial.Frame

end
