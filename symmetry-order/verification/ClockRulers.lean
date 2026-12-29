import ClockEnergy

/-!
# A directional law and its static consequence

Rods are differentiated at fixed material label. At each event six
labels may be selected afresh in the current orthonormal frame.
The spectrum, spatial volume and intrinsic curvature are fixed
functions of the material metric data, including neighbours if needed.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false

namespace Calibration
open Real Moving

open Force Directional.Axes
open Intrinsic (spread gauss)

structure Frame (X : Type*) (J : Set ℝ) where
  length : ℝ → X → ℝ
  valid : ∀ t ∈ J, ∀ i, 0 < length t i
  rate : ℝ → X → ℝ
  clock : ∀ t ∈ J, ∀ i, HasDerivAt (fun s => length s i) (rate t i * length t i) t
  directions : ℝ → Fin 6 → X
  cell : (X → ℝ) → ℝ
  size : ∀ t ∈ J, 0 < cell (length t)
  spatial : (X → ℝ) → Six ℝ
  spectrum : (X → ℝ) → Band

namespace Frame
variable {X : Type*} {J : Set ℝ} (U : Frame X J)

def speeds (t : ℝ) := decode (fun i => U.rate t (U.directions t i))

theorem correct (t : ℝ) (H : Six ℝ)
    (h : ∀ i, Directional.Axes.read H i = U.rate t (U.directions t i)) :
    U.speeds t = H := (congrArg decode (funext h).symm).trans (Directional.Axes.inverse H)

def atTime (t : ℝ) (h : t ∈ J) : Patch :=
  ⟨_,U.size t h,U.spatial (U.length t),U.speeds t⟩

def band (t : ℝ) := U.spectrum (U.length t)
def still := ∀ t ∈ J, ∀ i, U.rate t i = 0

variable {s t : ℝ}

theorem fixed (j : Convex ℝ J) (h : U.still) (a : s ∈ J) (b : t ∈ J) :
    U.length s = U.length t := by
  funext i
  have e (u : ℝ) (k : u ∈ J) : HasDerivAt (fun y => U.length y i) 0 u := by
    simpa only [h u k i,zero_mul] using U.clock u k i
  have r := j.norm_image_sub_le_of_norm_deriv_le (C := (0:ℝ))
    (fun u k => (e u k).differentiableAt) (fun u k => by rw [(e u k).deriv,norm_zero]) b a
  rw [zero_mul,norm_le_zero_iff,sub_eq_zero] at r
  exact r

theorem rest (h : U.still) (b : t ∈ J) : U.speeds t = 0 := by
  apply U.correct
  intro i
  rw [h t b]
  fin_cases i <;> simp [Directional.Axes.read]

theorem intrinsic (h : U.still) (b : t ∈ J) :
    (U.atTime t b).J = U.spatial (U.length t) := by
  rw [Patch.J,gauss]
  change _ + cof (U.speeds t) = _
  rw [U.rest h b]
  funext i
  fin_cases i <;> simp [cof,atTime]

variable {D : Drive} (A : Trial D)
def coupled := ∀ t, ∀ b : t ∈ J, A.normal t (U.band t) (U.atTime t b)

variable {F G : Needle} (p : F.Test) (q : Scale.doubles F) (e : U.coupled A)
include p q e

theorem directional (a : s ∈ J) (b : t ∈ J) (i : Fin 2) (n j : ℕ) {W : ℝ} :
    let I := A.measure s (U.band s) i n j
    let B := U.band t
    let M := Network.estimate B.b B.g I
    let V := U.cell (U.length t)
    let K := gauss (U.spatial (U.length t)) (U.speeds t)
    (U.atTime t b).reads F W ↔ W = √(M^2+V^2*spread K) := by
  have _ := a
  exact A.law p q (e _ b) _ _ _ _ _

theorem static (j : Convex ℝ J) (h : U.still) (a : s ∈ J) (b : t ∈ J)
    (r : G.Test) (k : Scale.doubles G) {Y W : ℝ}
    (u : (U.atTime s a).reads G Y) (v : (U.atTime t b).reads F W) : Y = W := by
  have left := (U.directional A r k e a a 0 0 0).mp u
  have right := (U.directional A p q e a b 0 0 0).mp v
  have g : U.band s = U.band t := congrArg U.spectrum (U.fixed j h a b)
  rw [left,right,g,U.fixed j h a b,U.rest h a,U.rest h b]

end Frame

end Calibration
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Calibration.Frame.correct
#print axioms SymmetryOrder.Controller.Calibration.Frame.fixed
#print axioms SymmetryOrder.Controller.Calibration.Frame.rest
#print axioms SymmetryOrder.Controller.Calibration.Frame.intrinsic
#print axioms SymmetryOrder.Controller.Calibration.Frame.directional
#print axioms SymmetryOrder.Controller.Calibration.Frame.static
