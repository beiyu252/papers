import SymmetryOrder.Gravity.ConservedSignal
import SymmetryOrder.Gravity.Compactness

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial

/-!
# What a finite logarithmic integral of the *sum* controls

In §16 the observer need not have access to the individual channels.
All statements about attenuation concern one slice at a time. We do
not interchange the time quantifier and the limit in radius.
-/

open Real
variable {G : ℝ}

namespace Cluster
variable (C : Cluster G)

lemma DS_measurable :
    AEMeasurable C.DS (volume.restrict (Ioi (0:ℝ))) := by
  let f := fun s x => 4*π/(3*s^3)*C.weight x*phi (s^2*|C.A x|)
  have hc : ContinuousOn (Function.uncurry f) (Ioi (0:ℝ) ×ˢ Ioi (0:ℝ)) := by
    have hs : ContinuousOn (@Prod.fst ℝ ℝ) (Ioi (0:ℝ) ×ˢ Ioi (0:ℝ)) := continuous_fst.continuousOn
    have hx : MapsTo (@Prod.snd ℝ ℝ) (Ioi (0:ℝ) ×ˢ Ioi (0:ℝ)) (Ioi (0:ℝ)) := fun _ h => h.2
    exact ((continuousOn_const.div (continuousOn_const.mul (hs.pow 3))
      (fun p hp => mul_ne_zero (by norm_num) (pow_ne_zero _ (show 0 < p.1 from hp.1).ne'))).mul
      (C.w_cont.comp continuous_snd.continuousOn hx)).mul
      (phi_cont.comp_continuousOn ((hs.pow 2).mul
        (C.a_cont.abs.comp continuous_snd.continuousOn hx)))
  apply AEMeasurable.lintegral_prod_right (f := fun s x => ENNReal.ofReal (f s x))
    (ν := volume.restrict (Ioi (0:ℝ)))
  rw [Measure.prod_restrict]
  exact (ENNReal.continuous_ofReal.comp_continuousOn hc).aemeasurable
    (measurableSet_Ioi.prod measurableSet_Ioi)

theorem log_total :
    logIntegral C.total = logIntegral C.DS + logIntegral C.DO := by
  simp only [logIntegral,total,ENNReal.add_div]
  apply lintegral_add_left'
  exact C.DS_measurable.div ENNReal.measurable_ofReal.aemeasurable

end Cluster

lemma log_congr {A B : ℝ → ℝ≥0∞} (h : ∀ s > 0, A s = B s) :
    logIntegral A = logIntegral B := by
  apply lintegral_congr_ae
  filter_upwards [ae_restrict_mem measurableSet_Ioi] with s hs
  rw [h _ hs]

namespace Data
variable (D : Data G)

theorem log_signal :
    logIntegral D.signalNorm = D.spatial.cluster.T 0 := by
  rw [Cluster.full_tail,← Cluster.log_total]
  apply log_congr
  intro s hs
  rw [D.norm_eq_sum hs,D.record_eq,reading,Pi.add_apply,Slice.symmetry_cluster,
    Slice.order_cluster,Cluster.total]

end Data

namespace Operational

variable {T : Type*} (D : T → Data G) (t₀ : T)

theorem finite_log_consequences
    (conserved : ∀ t s, 0 < s → (D t).signalNorm s = (D t₀).signalNorm s)
    (finite : logIntegral (D t₀).signalNorm ≠ ∞) (t : T) :
    let C := (D t).spatial.cluster
    C.T 0 = logIntegral (D t₀).signalNorm ∧
    Tendsto C.T atTop (𝓝 0) ∧ Tendsto C.worst atTop (𝓝 0) ∧
    Tendsto (fun x => C.m x / radius x) atTop (𝓝 0) ∧
    Tendsto C.speedSq atTop (𝓝 0) ∧ Tendsto C.spinSq atTop (𝓝 1) := by
  let C := (D t).spatial.cluster
  have h : C.T 0 = logIntegral (D t₀).signalNorm :=
    (D t).log_signal.symm.trans (log_congr (conserved t))
  have hf : logIntegral C.DS + logIntegral C.DO ≠ ∞ := by
    rwa [← C.full_tail,h]
  exact ⟨h,C.decay_of_finite hf,C.uniform_decay hf,C.weak_orbits hf⟩

end Operational

end Radial

end SymmetryOrder

end
