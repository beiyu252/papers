import SymmetryOrder.Gravity.WeakVolume
import SymmetryOrder.Gravity.Tonelli

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial.Cluster

/-! # Superlevel criterion for the actual proper volume on a spherical slice -/

open Detector Real
variable {G : ℝ} (C : Cluster G)

def dvol (x : ℝ) := (Ioi (0:ℝ)).piecewise (fun t => 4*π/3*C.weight t) (fun _ => 0) x
def intensity (x : ℝ) := (Ioi (0:ℝ)).piecewise (fun t => |C.B t|) (fun _ => 0) x

def properVolume : Measure ℝ :=
  (volume.restrict (Ioi (0:ℝ))).withDensity (fun x => ENNReal.ofReal (C.dvol x))

instance : SFinite C.properVolume := by unfold properVolume; infer_instance

lemma dvol_meas : Measurable C.dvol :=
  (continuousOn_const.mul C.w_cont).measurable_piecewise continuousOn_const measurableSet_Ioi

lemma intensity_meas : Measurable C.intensity :=
  C.b_cont.abs.measurable_piecewise continuousOn_const measurableSet_Ioi

lemma intensity_nn (x : ℝ) : 0 ≤ C.intensity x := by
  unfold intensity
  by_cases hx : 0 < x
  · rw [piecewise_eq_of_mem _ _ _ (show x ∈ Ioi (0:ℝ) from hx)]
    exact abs_nonneg _
  · simp [Set.piecewise, hx]

theorem reading_order : reading C.properVolume phi C.intensity = C.DO := by
  funext s
  rw [reading,properVolume,lintegral_withDensity_eq_lintegral_mul_non_measurable _
    C.dvol_meas.ennreal_ofReal (Eventually.of_forall fun _ => ENNReal.ofReal_lt_top)]
  apply lintegral_congr_ae
  filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
  simp only [Pi.mul_apply,dvol,intensity,piecewise_eq_of_mem _ _ _ hx]
  rw [← ENNReal.ofReal_mul (by have := C.w_nn hx; positivity)]
  congr 1
  ring

theorem superlevel_iff (h : logIntegral C.DO ≠ ∞) :
    C.energy ≠ ∞ ↔
      limsup (fun b => ENNReal.ofReal b * C.properVolume {x | b < C.intensity x})
        (𝓝[>] (0:ℝ)) < ∞ := by
  rw [C.order_criterion,← C.reading_order]
  rw [← C.reading_order] at h
  exact volume_test_iff _ C.intensity_meas C.intensity_nn h

end Radial.Cluster

end SymmetryOrder

end
