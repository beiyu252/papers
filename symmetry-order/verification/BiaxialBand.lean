import BiaxialMetric

/-!
# A material mark and its independent anisotropic pressure test

The frozen gap depends on the fourth root of the transverse area.
A stretch of the axial ruler leaves it unchanged. A virtual
change du stretches both transverse rulers by 2du/u each. The
factor 4 in the transverse stress accounts for both directions.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false

namespace Calibration
open Real Moving

namespace Biaxial.Mix
variable (K : Mix) {d : Drive} (A : Trial d)

def mass (u : ℝ) := (1-K.l)*8/(9*u) + K.l/(3*u^2) + 5*K.l*u^2/9
def gradient (u : ℝ) := -(1-K.l)*8/(9*u^2) - 2*K.l/(3*u^3) + 10*K.l*u/9

theorem tuned : K.mass 1 = 8/9 := by rw [mass]; ring

theorem variation : K.gradient 1 = 4*(3*K.l-2)/9 := by rw [gradient]; ring

variable {u : ℝ} (h : 0 < u)
include h

theorem present : 0 < K.mass u := by
  unfold mass
  have b := K.low
  rcases K.high.eq_or_lt with a|a
  · rw [a]
    positivity
  have z := sub_pos.mpr a
  positivity

theorem derivative : HasDerivAt K.mass (K.gradient u) u := by
  have x := (hasDerivAt_const u ((1-K.l)*8)).div ((hasDerivAt_id' u).const_mul 9)
    (by positivity)
  have y := (hasDerivAt_const u K.l).div ((transverse u).const_mul 3)
    (by unfold width; positivity)
  have z := ((transverse u).const_mul (5*K.l)).div_const 9
  convert (x.add y).add z using 1
  simp only [width,gradient]
  field_simp
  ring

def line (t r : ℝ) := A.line t * (K.mass r/A.line 0)

omit h in
theorem current (t r : ℝ) : K.line A t r = K.mass r := by
  rw [line,A.standardizes t,mul_div_cancel₀ _ (A.line_pos 0).ne']

def band : Band := ⟨0,K.mass u/A.line 0,le_rfl,div_pos (K.present h) (A.line_pos 0)⟩

theorem loaded (t : ℝ) :
    A.source t (K.band A h) = K.mass u := by
  rw [A.spectroscopy,← K.current A t u]
  exact zero_add _

def rho (u : ℝ) := K.line A u u/K.V u
def P (u : ℝ) := -u*deriv (K.line A u) u/(4*K.V u)

theorem measured :
    K.rho A u = K.mass u/K.V u ∧
    K.P A u = -u*K.gradient u/(4*K.V u) := by
  rw [rho,P,funext (K.current A u),(K.derivative h).deriv]
  exact ⟨rfl,rfl⟩

theorem elastic : |u*K.gradient u| ≤ 2*K.mass u := by
  have b := K.low
  have a := sub_nonneg.mpr K.high
  have p : 0 ≤ (1-K.l)*8/(9*u) := by positivity
  have q : 0 ≤ K.l/(3*u^2) := by positivity
  have r : 0 ≤ 5*K.l*u^2/9 := by positivity
  have e : u*K.gradient u = -((1-K.l)*8/(9*u)) - 2*(K.l/(3*u^2)) + 2*(5*K.l*u^2/9) := by
    rw [gradient]; field_simp; ring
  rw [e,mass,abs_le]
  constructor <;> linarith

theorem dominant : 0 < K.rho A u ∧ 2*|K.P A u| ≤ K.rho A u := by
  have b := K.vol h
  rw [(K.measured A h).1,(K.measured A h).2]
  refine ⟨div_pos (K.present h) b,?_⟩
  rw [abs_div,abs_of_pos (show 0 < 4*K.V u by positivity),neg_mul,abs_neg]
  field_simp
  linarith [K.elastic h]

end Biaxial.Mix

end Calibration
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Calibration.Biaxial.Mix.tuned
#print axioms SymmetryOrder.Controller.Calibration.Biaxial.Mix.variation
#print axioms SymmetryOrder.Controller.Calibration.Biaxial.Mix.present
#print axioms SymmetryOrder.Controller.Calibration.Biaxial.Mix.derivative
#print axioms SymmetryOrder.Controller.Calibration.Biaxial.Mix.current
#print axioms SymmetryOrder.Controller.Calibration.Biaxial.Mix.loaded
#print axioms SymmetryOrder.Controller.Calibration.Biaxial.Mix.measured
#print axioms SymmetryOrder.Controller.Calibration.Biaxial.Mix.elastic
#print axioms SymmetryOrder.Controller.Calibration.Biaxial.Mix.dominant
