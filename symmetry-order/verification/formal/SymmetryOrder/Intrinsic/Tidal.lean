import SymmetryOrder.Intrinsic.Boost
import Mathlib.Analysis.SpecialFunctions.Sqrt

noncomputable section

open Real

namespace SymmetryOrder.Intrinsic.Spherical.Tidal

open Directional.Berger Index

/-!
# An areal ruler made from a signed section and two of its derivatives

No radial coordinate, total mass or boundary normalization occurs
in the three inputs. Vanishing orbit components of the Einstein
tensor make the calibration exact. Flat points need a separate rule.
-/

def emptyOrbit (p : Jet) :=
  p.einstein T T = 0 ∧ p.einstein T X = 0 ∧
    p.einstein X T = 0 ∧ p.einstein X X = 0

def inverseArea (P t x : ℝ) := P + (x^2-t^2)/(9*P^2)
def radius (P t x : ℝ) := (√(inverseArea P t x))⁻¹
def weigh (G P t x : ℝ) := (radius P t x)^3*P/(2*G)

theorem vacuum (p : Jet) (h : p.ricci = 0) : emptyOrbit p := by
  simp [emptyOrbit,Jet.einstein,Jet.scalar,Directional.Berger.sum,h]

theorem boost (L : Frame) (P t x G : ℝ) :
    inverseArea P (L.time t x) (L.outer t x) = inverseArea P t x ∧
    weigh G P (L.time t x) (L.outer t x) = weigh G P t x := by
  have a : L.outer t x ^ 2 - L.time t x ^ 2 = x^2-t^2 := by linarith only [L.lorentz t x]
  simp only [weigh,radius,inverseArea,a,and_self]

theorem weights {P t x b : ℝ} (h : 0 < b) :
    inverseArea (b^2*P) (b^3*t) (b^3*x) = b^2 * inverseArea P t x := by
  by_cases z : P = 0
  · simp [inverseArea,z]
  unfold inverseArea
  field_simp

variable {p : Jet} (h : emptyOrbit p)
include h

theorem propagation : p.dT = -3*p.u*p.round ∧ p.dX = -3*p.b*p.round := by
  obtain ⟨a,b,c,d⟩ := h
  have e := p.time
  have f := p.radial_eq
  rw [b,d] at e
  rw [a,c] at f
  constructor <;> linarith

theorem spread_eq :
    trace3 (gauss p.spatial p.speeds) = 0 ∧
    spread (gauss p.spatial p.speeds) = 9/5 * p.round^2 := by
  have a := p.actual_values.1
  have e : p.cross = -(p.round/2) := by linarith only [a,h.1]
  rw [p.signals.1,h.1,p.signals.2,e]
  exact ⟨rfl,by ring⟩

theorem recovers (n : p.round ≠ 0) : inverseArea p.round p.dT p.dX = p.l := by
  obtain ⟨a,b⟩ := propagation h
  rw [inverseArea,a,b]
  have g : ( (-3*p.b*p.round)^2-(-3*p.u*p.round)^2)/(9*p.round^2)
      = p.b^2-p.u^2 := by field_simp; ring
  rw [g,Jet.round]
  ring

variable {R : ℝ} (hr : 0 < R) (l : p.l = 1/R^2)
include hr l

theorem ruler (n : p.round ≠ 0) : radius p.round p.dT p.dX = R := by
  rw [radius,recovers h n,l,one_div,sqrt_inv,sqrt_sq hr.le,inv_inv]

theorem exact_mass (G : ℝ) :
    weigh G p.round p.dT p.dX = Jet.mass G R (R*p.u) (R*p.b) := by
  rw [p.form hr l,weigh]
  by_cases n : p.round = 0
  · simp [n]
  rw [ruler h hr l n]

end SymmetryOrder.Intrinsic.Spherical.Tidal
