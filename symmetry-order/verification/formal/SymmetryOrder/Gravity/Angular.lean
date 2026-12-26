import SymmetryOrder.Gravity.Conservation
import SymmetryOrder.Gravity.Intensity

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial

/-!
# From the four-dimensional connection to angular data

The lapse jet and its derivatives, and the latitude of the frame, are
arbitrary. The spatial components are calculated before taking their
normalized SO(3) averages. The two outputs are integrated separately.
-/

open Real Frame Frame.Axis

def spaceAxis : Spatial.I → Axis := ![ray,pol,azi]

def JetPlanes (J : Jet) := Spatial.plane
  (fun i j k l => J.R (spaceAxis i) (spaceAxis j) (spaceAxis k) (spaceAxis l))

theorem planes_eq (J : Jet) : JetPlanes J = Spatial.principal J.kt J.kr := by
  ext i j
  fin_cases i <;> fin_cases j
  · change J.R pol azi azi pol = J.kt
    exact J.sectional.1
  · change J.R pol azi ray azi = 0
    simp [Jet.R,Jet.direction,Jet.gamma,sum4,Jet.bracket,Jet.dlog]
    ring
  · change J.R pol azi pol ray = 0
    simp [Jet.R,Jet.direction,Jet.gamma,sum4,Jet.bracket,Jet.dlog]
  · change J.R azi ray azi pol = 0
    simp [Jet.R,Jet.direction,Jet.gamma,sum4,Jet.bracket,Jet.dlog]
  · change J.R azi ray ray azi = J.kr
    simp [Jet.R,Jet.direction,Jet.gamma,sum4,Jet.bracket,Jet.dlog,Jet.kr]
    ring
  · change J.R azi ray pol ray = 0
    simp [Jet.R,Jet.gamma,sum4,Jet.bracket,Jet.dlog]
  · change J.R ray pol azi pol = 0
    simp [Jet.R,Jet.gamma,sum4,Jet.bracket,Jet.dlog]
  · change J.R ray pol ray azi = 0
    simp [Jet.R,Jet.gamma,sum4,Jet.bracket,Jet.dlog]
  · change J.R ray pol pol ray = J.kr
    exact J.sectional.2.1

namespace Slice
variable {G : ℝ} (S : Slice G)

/-- The connection data not fixed by the spatial metric may vary freely.
The radial coordinate used here is x = r³. -/
def frameAt (J : ℝ → Jet) (x : ℝ) : Jet :=
  { J x with
    h := S.q x / radius x
    rxx := 3*radius x*S.q x*S.dq x
    invArea := 1/radius x^2 }

lemma frame_kt (J : ℝ → Jet) (x : ℝ) : (S.frameAt J x).kt = S.kt x := by
  rw [Jet.kt,frameAt,kt,tangent]
  dsimp
  rw [div_pow,sub_div]

lemma frame_kr (J : ℝ → Jet) (x : ℝ) : (S.frameAt J x).kr = S.kr x := by
  simp only [Jet.kr,frameAt,kr,radial]
  ring

theorem angular (J : ℝ → Jet) (s x : ℝ) :
    Spatial.symmetric s (JetPlanes (S.frameAt J x)) = phi (s^2*|S.isotropic x|) ∧
    Spatial.ordered s (JetPlanes (S.frameAt J x)) = phi (s^2*S.anisotropic x) := by
  rw [planes_eq,S.frame_kt,S.frame_kr]
  have h := Spatial.eq18 s (Spatial.principal (S.kt x) (S.kr x))
  rw [Spatial.principal_A,Spatial.principal_B] at h
  exact h

def symmetry (J : ℝ → Jet) (s : ℝ) :=
  integralPlus fun x => 4*π/(3*s^3)*(S.q x)⁻¹*Spatial.symmetric s (JetPlanes (S.frameAt J x))

def order (J : ℝ → Jet) (s : ℝ) :=
  integralPlus fun x => 4*π/(3*s^3)*(S.q x)⁻¹*Spatial.ordered s (JetPlanes (S.frameAt J x))

def information (J : ℝ → Jet) (s : ℝ) := S.symmetry J s + S.order J s

lemma symmetry_eq (J : ℝ → Jet) (s : ℝ) :
    S.symmetry J s = spectrum (fun x => (S.q x)⁻¹) (fun x => |S.isotropic x|) s := by
  exact integralPlus_congr fun x _ => congrArg (fun z => 4*π/(3*s^3)*(S.q x)⁻¹*z)
    (S.angular J s x).1

lemma order_eq (J : ℝ → Jet) (s : ℝ) :
    S.order J s = spectrum (fun x => (S.q x)⁻¹) S.anisotropic s := by
  exact integralPlus_congr fun x _ => congrArg (fun z => 4*π/(3*s^3)*(S.q x)⁻¹*z)
    (S.angular J s x).2

theorem information_eq (J : ℝ → Jet) : S.information J = S.measured := by
  funext s
  rw [information,symmetry_eq,order_eq,measured]

end Slice

end Radial

end SymmetryOrder

end
