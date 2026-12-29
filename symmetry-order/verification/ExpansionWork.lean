import ClosedStandards

/-!
# Pressure and the derivative of the measured work

An arbitrary function W is read by a doubled needle throughout
an open interval. Its derivative is obtained from the operational
law and the spectroscopic response. The normal and pressure equations
are then checked for an expanding compact flat model.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false

namespace Calibration
open Real Moving

open Force
namespace Round
variable {J : Set ℝ} (R : Round J) {D : Drive} (A : Trial D)
    {F : Needle} (p : F.Test) (q : Scale.doubles F) (e : R.Einstein A)
    {W : ℝ → ℝ} (w : ∀ t, ∀ b : t ∈ J, (R.sector A t b).reads F (W t))

def volume (t : ℝ) := R.V*(R.a t)^3

theorem expansion {t : ℝ} (b : t ∈ J) :
    HasDerivAt R.volume (3*R.V*(R.a t)^2 * (R.H t*R.a t)) t := by
  convert ((R.proper t b).pow 3).const_mul R.V using 1
  norm_num
  ring

include p q e w

theorem nearby {t : ℝ} (j : IsOpen J) (b : t ∈ J) :
    W =ᶠ[𝓝 t] A.balance t R.μ R.k ∘ R.a := by
  filter_upwards [j.mem_nhds b] with x y
  rw [Function.comp_apply,A.calibrated]
  exact (R.energy A p q e y).mp (w x y)

theorem mechanical {t : ℝ} (j : IsOpen J) (b : t ∈ J) :
    HasDerivAt W (-R.stress A t * deriv R.volume t) t := by
  have f := (A.trial_work t R.μ R.k R.size (R.positive t b)).comp t (R.proper t b)
  rw [stress,(R.expansion b).deriv,← mul_assoc]
  exact f.congr_of_eventuallyEq (R.nearby A p q e w j b)

theorem growth {t : ℝ} (j : IsOpen J) (b : t ∈ J) :
    HasDerivAt W (R.k*R.H t*W t) t := by
  have z := R.positive t b
  have m := (A.line_response t R.μ R.k z).comp t (R.proper t b)
  have u := R.nearby A p q e w j b
  have g : W t = A.balance t R.μ R.k (R.a t) := u.eq_of_nhds
  convert m.congr_of_eventuallyEq u using 1
  rw [g]
  field_simp

end Round

namespace Expansion.Index
variable (K : Index) {D : Drive} (A : Trial D) {t : ℝ}

def model : Round window where
  a := K.a
  H := K.H
  V := 1
  K := 0
  μ := 12
  k := K.k
  size := one_pos
  tuned := by norm_num
  positive _ b := K.scale b
  proper _ b := K.clock b

theorem material (b : t ∈ window) :
    K.model.density A t = 3*(K.H t)^2 ∧ K.model.stress A t = -K.k*(K.H t)^2 := by
  simp only [Round.density,Round.stress,model,A.calibrated,A.pressure_value _ _ _ _ (K.scale b),
    one_mul,K.normal b]
  constructor
  · trivial
  · ring

theorem field : K.model.Einstein A := by
  intro u b
  have a := K.accel b
  obtain ⟨c,d⟩ := K.material A b
  refine ⟨a.differentiableAt,?_,?_⟩
  · rw [c,Round.sectional]
    simp [model]
  · rw [d]
    change _ = -2*deriv K.H u-3*(K.H u)^2-0/(K.a u)^2
    rw [a.deriv,l]
    ring

theorem dominant (b : t ∈ window) :
    0 < K.model.density A t ∧ 3*|K.model.stress A t| ≤ K.model.density A t := by
  rw [(K.material A b).1,(K.material A b).2,abs_mul,abs_neg,abs_of_nonneg (sq_nonneg (K.H t))]
  have a : |K.k| ≤ 1 := abs_le.mpr ⟨K.low,K.high⟩
  have z := K.speed b
  exact ⟨by positivity, by nlinarith [mul_le_mul_of_nonneg_right a (sq_nonneg (K.H t))]⟩

end Expansion.Index

end Calibration
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Calibration.Round.expansion
#print axioms SymmetryOrder.Controller.Calibration.Round.nearby
#print axioms SymmetryOrder.Controller.Calibration.Round.mechanical
#print axioms SymmetryOrder.Controller.Calibration.Round.growth
#print axioms SymmetryOrder.Controller.Calibration.Expansion.Index.material
#print axioms SymmetryOrder.Controller.Calibration.Expansion.Index.field
#print axioms SymmetryOrder.Controller.Calibration.Expansion.Index.dominant
