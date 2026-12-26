import SymmetryOrder.Gravity.Orbit

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial.Frame

/-!
# A freely orbiting frame and an explicit parallel spin (§13)

Everything is computed in the orthonormal frame, with proper time τ.
The polar coordinate is on the equator, so the cotangent coefficient
vanishes. The angular speed about the center is γv/r.
-/

open Real Axis

abbrev Vec := Axis → ℝ
def lorentz (X Y : Vec) := sum4 fun i => sign i * X i * Y i

def U (γ v : ℝ) : Vec
  | time => γ
  | azi => γ*v
  | _ => 0

def Z (γ v : ℝ) : Vec
  | time => γ*v
  | azi => γ
  | _ => 0

def radialUnit : Vec
  | ray => 1
  | _ => 0

theorem orthonormal {γ v : ℝ} (hn : γ^2*(1-v^2) = 1) :
    lorentz (U γ v) (U γ v) = -1 ∧ lorentz (Z γ v) (Z γ v) = 1 ∧
    lorentz (U γ v) (Z γ v) = 0 ∧ lorentz radialUnit radialUnit = 1 ∧
    lorentz (U γ v) radialUnit = 0 ∧ lorentz (Z γ v) radialUnit = 0 := by
  simp [lorentz,sum4,sign,U,Z,radialUnit]
  constructor
  · linarith
  · constructor
    · linarith
    · ring

namespace Jet
variable (J : Jet)

def connection (γ v : ℝ) (Y : Vec) (k : Axis) :=
  sum4 fun j => γ*(J.gamma time j k + v*J.gamma azi j k)*Y j

def spin (γ v τ : ℝ) (i : Axis) :=
  cos (J.coupling γ v*τ) * radialUnit i - sin (J.coupling γ v*τ) * Z γ v i

variable {γ v : ℝ}

theorem free_vector (hc : J.c = 0) (hf : J.acceleration γ v = 0) :
    ∀ k, J.connection γ v (U γ v) k = 0 := by
  rw [J.geodesic] at hf
  intro k
  cases k <;> simp [connection,sum4,gamma,U,hc]
  linarith

theorem free_frequency (hg : 0 < γ) (hn : γ^2*(1-v^2) = 1)
    (hf : J.acceleration γ v = 0) :
    J.a = v^2*J.h ∧ J.coupling γ v = v*J.h := by
  rw [J.geodesic] at hf
  have ha := sub_eq_zero.mp ((mul_eq_zero.mp hf).resolve_left (pow_pos hg _).ne')
  refine ⟨ha,?_⟩
  simp [coupling,gamma,sign,ha]
  linear_combination v*J.h*hn

theorem rest_frame (hc : J.c = 0) (hg : 0 < γ) (hn : γ^2*(1-v^2) = 1)
    (hf : J.acceleration γ v = 0) (k : Axis) :
    J.connection γ v radialUnit k = J.coupling γ v*Z γ v k ∧
    J.connection γ v (Z γ v) k = -J.coupling γ v*radialUnit k := by
  obtain ⟨ha,hfq⟩ := J.free_frequency hg hn hf
  cases k <;> simp [connection,sum4,gamma,radialUnit,Z,hc,ha,hfq]
  · ring
  · linear_combination -v*J.h*hn
  · ring

theorem spin_parallel (hc : J.c = 0) (hg : 0 < γ) (hn : γ^2*(1-v^2) = 1)
    (hf : J.acceleration γ v = 0) (τ : ℝ) (k : Axis) :
    HasDerivAt (fun t => J.spin γ v t k) (-J.connection γ v (J.spin γ v τ) k) τ := by
  have h := (hasDerivAt_id' τ).const_mul (J.coupling γ v)
  apply ((h.cos.mul_const (radialUnit k)).sub (h.sin.mul_const (Z γ v k))).congr_deriv
  have he : J.connection γ v (J.spin γ v τ) k =
      cos (J.coupling γ v*τ) * J.connection γ v radialUnit k -
      sin (J.coupling γ v*τ) * J.connection γ v (Z γ v) k := by
    unfold connection sum4 spin
    ring
  rw [he,(J.rest_frame hc hg hn hf k).1,(J.rest_frame hc hg hn hf k).2]
  ring

theorem spin_norm (hn : γ^2*(1-v^2) = 1) (τ : ℝ) :
    lorentz (J.spin γ v τ) (U γ v) = 0 ∧
    lorentz (J.spin γ v τ) (J.spin γ v τ) = 1 ∧ J.spin γ v 0 = radialUnit := by
  refine ⟨?_,?_,?_⟩
  · simp [lorentz,sum4,sign,spin,radialUnit,Z,U]
    ring
  · simp [lorentz,sum4,sign,spin,radialUnit,Z]
    linear_combination sin (J.coupling γ v*τ)^2*hn + Real.sin_sq_add_cos_sq (J.coupling γ v*τ)
  · ext k
    simp [spin]

end Jet

end Radial.Frame

end SymmetryOrder

end
