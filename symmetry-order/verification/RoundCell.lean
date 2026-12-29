import PowerFlow

/-!
# Isotropic spatial sections, including the sphere and the torus

The intrinsic curvature is K divided by a squared and the
normal strain is H times the identity. The two Einstein equations
are pointwise tests in proper time. No balance equation is part
of the definition.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false

namespace Calibration
open Real Moving

open Directional.Axes Force

def iso (x : ℝ) := Intrinsic.diagonal x x x

theorem lines (x : ℝ) (i : Fin 6) : Directional.Axes.read (iso x) i = x := by
  have a : Directional.Axes.p*x + Directional.Axes.q*x = x := by
    rw [← add_mul,weights.2.2.1,one_mul]
  fin_cases i <;> simp [Directional.Axes.read,iso,Intrinsic.diagonal,a]

theorem curvature (x y : ℝ) : Intrinsic.gauss (iso x) (iso y) = iso (x+y^2) := by
  funext i
  fin_cases i <;> simp [Intrinsic.gauss,iso,Intrinsic.diagonal,cof,pow_two]

theorem isotropic (x : ℝ) :
    Intrinsic.trace3 (iso x) = 3*x ∧ Intrinsic.spread (iso x) = 0 := by
  constructor
  · simp [iso,Intrinsic.diagonal,Intrinsic.trace3]
    ring
  · simp [Intrinsic.spread,Directional.Axes.frobenius,Directional.Axes.shear,
      Directional.Axes.theta,iso,Intrinsic.diagonal]
    ring

structure Round (J : Set ℝ) where
  a : ℝ → ℝ
  H : ℝ → ℝ
  V : ℝ
  K : ℝ
  μ : ℝ
  k : ℝ
  size : 0 < V
  tuned : 0 < μ
  positive : ∀ t ∈ J, 0 < a t
  proper : ∀ t ∈ J, HasDerivAt a (H t*a t) t

namespace Round
variable {J : Set ℝ} (R : Round J) {D : Drive} (A : Trial D)

def rulers : Frame (Fin 6) J where
  length t _ := R.a t
  valid t b _ := R.positive t b
  rate t _ := R.H t
  clock t b _ := R.proper t b
  directions _ i := i
  cell y := R.V*(y 0)^3
  size t b := mul_pos R.size (pow_pos (R.positive t b) _)
  spatial y := iso (R.K/(y 0)^2)
  spectrum y := if h : 0 < y 0 then A.marker R.tuned R.k h else ⟨0,1,le_rfl,one_pos⟩

def sector (t : ℝ) (b : t ∈ J) := (R.rulers A).atTime t b
def density (t : ℝ) := A.balance t R.μ R.k (R.a t) / (R.V*(R.a t)^3)
def stress (t : ℝ) := A.pressure t R.μ R.k R.V (R.a t)
def sectional (t : ℝ) := R.K/(R.a t)^2+(R.H t)^2

def Einstein := ∀ t ∈ J, DifferentiableAt ℝ R.H t ∧
    R.density A t = 3*R.sectional t ∧
    R.stress A t = -2*deriv R.H t-3*(R.H t)^2-R.K/(R.a t)^2

theorem bands {t : ℝ} (b : t ∈ J) :
    A.source t ((R.rulers A).band t) = A.balance t R.μ R.k (R.a t) := by
  simpa only [Frame.band,rulers,dif_pos (R.positive t b)]
    using A.attained t R.tuned R.k (R.positive t b)

theorem velocity (t : ℝ) :
    (R.rulers A).speeds t = iso (R.H t) :=
  (R.rulers A).correct t _ (lines _)

theorem shape {t : ℝ} (b : t ∈ J) :
    (R.sector A t b).J = iso (R.sectional t) := by
  change Intrinsic.gauss (iso (R.K/(R.a t)^2)) ((R.rulers A).speeds t) = _
  rw [R.velocity,curvature,sectional]

theorem match_field (e : R.Einstein A) : (R.rulers A).coupled A := by
  intro t b
  rw [Trial.normal,R.bands A b]
  change R.V*(R.a t)^3 * Intrinsic.trace3 (R.sector A t b).J = _
  rw [R.shape A b,(isotropic _).1,← (e t b).2.1,density,
      mul_div_cancel₀ _ (mul_pos R.size (pow_pos (R.positive t b) _)).ne']

variable {F : Needle} (p : F.Test) (q : Scale.doubles F) (e : R.Einstein A)
include p q e

theorem energy {t W : ℝ} (b : t ∈ J) :
    (R.sector A t b).reads F W ↔ W = R.μ*(R.a t)^R.k := by
  have f : A.normal t ((R.rulers A).band t) (R.sector A t b) := R.match_field A e t b
  have u : (R.sector A t b).shearTerm = 0 := by
    rw [Patch.shearTerm,Patch.v,R.shape A b,(isotropic _).2,mul_zero]
  rw [A.law p q f t ((R.rulers A).band t) 0 0 0,← A.transports t t _ _ 0 0 0,
    u,add_zero,sqrt_sq (A.strict _ _).le,R.bands A b,A.calibrated]

end Round

end Calibration
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Calibration.lines
#print axioms SymmetryOrder.Controller.Calibration.curvature
#print axioms SymmetryOrder.Controller.Calibration.isotropic
#print axioms SymmetryOrder.Controller.Calibration.Round.bands
#print axioms SymmetryOrder.Controller.Calibration.Round.velocity
#print axioms SymmetryOrder.Controller.Calibration.Round.shape
#print axioms SymmetryOrder.Controller.Calibration.Round.match_field
#print axioms SymmetryOrder.Controller.Calibration.Round.energy
