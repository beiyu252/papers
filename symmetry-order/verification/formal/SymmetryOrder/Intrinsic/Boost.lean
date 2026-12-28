import SymmetryOrder.Intrinsic.BallWork
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse

noncomputable section

open Real

namespace SymmetryOrder.Intrinsic.Spherical

/-!
# Radial frame changes at a fixed sphere

The normal plane has Lorentzian signature. A change of the time
normal acts on both derivatives of the areal radius. The signed
orientation of the spatial normal can be reversed independently.
-/

structure Frame where
  a : ℝ
  b : ℝ
  s : ℝ
  condition : a^2-b^2 = 1
  orientation : s^2 = 1

namespace Frame

variable (L : Frame)

def time (U q : ℝ) := L.a*U + L.b*q
def outer (U q : ℝ) := L.s*(L.b*U+L.a*q)

theorem lorentz (U q : ℝ) : L.time U q ^ 2 - L.outer U q ^ 2 = U^2-q^2 := by
  rw [time,outer,mul_pow L.s,L.orientation]
  linear_combination (U^2-q^2)*L.condition

theorem invariant (G R U q : ℝ) : Jet.mass G R (L.time U q) (L.outer U q) = Jet.mass G R U q := by
  rw [Jet.mass,Jet.mass,add_sub_assoc,L.lorentz,add_sub_assoc]

end Frame

namespace Jet

open Directional.Berger.Index

variable (p : Jet) {G R : ℝ}

theorem radial_pressure (rest : p.transport = 0) :
    3*p.u*p.round + p.dT = -p.u*p.einstein X X := by
  rw [p.time,p.actual_values.2.1,rest]
  ring

theorem static (h : p.u = 0) (fixed : p.Tb = 0) :
    p.transport = 0 ∧ 3*p.u*p.round + p.dT = 0 := by
  simp [transport,dT,h,fixed]

theorem stationary (r : ℝ) (h : p.u = 0) :
    mass G r (r*p.u) (r*p.b) = r*(1-(r*p.b)^2)/(2*G) := by
  simp [mass,h]

theorem positive (hg : 0 < G) (hr : 0 < R) (U q : ℝ) :
    0 < mass G R U q ↔ q^2 < 1+U^2 := by
  rw [mass,div_pos_iff_of_pos_right (by positivity),mul_pos_iff_of_pos_left hr,sub_pos]

theorem flat (G R : ℝ) : mass G R 0 1 = 0 := by simp [mass]

end Jet
end SymmetryOrder.Intrinsic.Spherical
