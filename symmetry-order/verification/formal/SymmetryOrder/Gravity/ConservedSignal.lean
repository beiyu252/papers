import SymmetryOrder.Gravity.Operational

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial

/-!
# From the squared norm of the unsplit response to the operational energy

There is a single measured scalar per sensitivity. Its definition has
no mass, matter density, volume at infinity, or assigned calibration.
-/

open Real
variable {G : ℝ}
namespace Data
variable (D : Data G)

def signalNorm (s : ℝ) :=
  D.angularRecord (fun t K => Spatial.sq (Spatial.response t K)) s

theorem norm_eq_sum {s : ℝ} (hs : 0 < s) : D.signalNorm s = D.totalRecord s := by
  let C := D.spatial.cluster
  let a := fun z => 4*π/(3*s^3)*C.weight z*phi (s^2*|C.A z|)
  let b := fun z => 4*π/(3*s^3)*C.weight z*phi (s^2*|C.B z|)
  have ha : ContinuousOn a (Ioi 0) :=
    (continuousOn_const.mul C.w_cont).mul
      (phi_cont.comp_continuousOn (continuousOn_const.mul C.a_cont.abs))
  have hm : AEMeasurable (fun z => ENNReal.ofReal (a z)) (volume.restrict (Ioi 0)) :=
    (ENNReal.continuous_ofReal.comp_continuousOn ha).aemeasurable measurableSet_Ioi
  have he : D.totalRecord s = integralPlus a + integralPlus b := by
    rw [totalRecord,(D.channels s).1,(D.channels s).2,
      Slice.symmetry_cluster,Slice.order_cluster]
    rfl
  rw [signalNorm,angularRecord,D.change_variables,he,integralPlus,integralPlus,
    integralPlus,← lintegral_add_left' hm]
  apply lintegral_congr_ae
  filter_upwards [ae_restrict_mem measurableSet_Ioi] with z hz
  have hn := C.w_nn hz
  have h1 : 0 ≤ a z := mul_nonneg (by positivity) (phi_nonneg _)
  have h2 : 0 ≤ b z := mul_nonneg (by positivity) (phi_nonneg _)
  rw [← ENNReal.ofReal_add h1 h2,← Spatial.signal_total]
  have hh : localFrame D.q D.dq D.J z = D.spatial.frameAt D.J z := rfl
  rw [hh,(D.spatial.angular D.J s z).1,(D.spatial.angular D.J s z).2,
    D.spatial.isotropic_eq,D.spatial.anisotropic_eq hz,Slice.properVolume,
    ← D.spatial.q_eq hz]
  congr 1
  unfold a b C Cluster.weight
  ring

theorem signal_recovery : Tendsto (estimate G D.signalNorm) atTop (𝓝 D.energy) := by
  apply D.theorem4.2.2.2.1.congr'
  filter_upwards [eventually_gt_atTop (0:ℝ)] with s hs
  rw [estimate,estimate,D.norm_eq_sum hs]

end Data

namespace Operational

variable {T : Type*} (D : T → Data G) (t₀ : T)

/-- It suffices to measure the norm, even on a tail of scales. -/
theorem from_signal (h : ∀ t, (D t).signalNorm =ᶠ[atTop] (D t₀).signalNorm) :
    (∀ t, (D t).energy = (D t₀).energy ∧
      (D t₀).energy + (D t).correction = (D t).inertia) ∧
    ∃! M : ℝ≥0∞, ∀ t, (D t).assigned M := by
  have he (t : T) : (D t).energy = (D t₀).energy := by
    apply tendsto_nhds_unique_of_eventuallyEq (D t).signal_recovery (D t₀).signal_recovery
    filter_upwards [h t] with s hs
    rw [estimate,estimate,hs]
  exact ⟨fun t => ⟨he t,he t ▸ (D t).balance⟩,
    (D t₀).energy,fun t => ((D t).assigned_iff _).mpr (he t).symm,
      fun _ h' => ((D t₀).assigned_iff _).mp (h' t₀)⟩

theorem signal_criterion (h : ∀ t s, 0 < s → (D t).signalNorm s = (D t₀).signalNorm s) :
    (∃! M : ℝ, 0 < M ∧ ∀ t, (D t).assigned (ENNReal.ofReal M)) ↔
      Cluster.tailBound (D t₀).signalNorm ∧ ∃ s > 0, (D t₀).signalNorm s ≠ 0 := by
  have hh : conservationLaw D t₀ := by
    intro t s hs
    rw [← (D t).norm_eq_sum hs,← (D t₀).norm_eq_sum hs,h t s hs]
  rw [finite_positive D t₀ hh]
  constructor
  · rintro ⟨⟨B,hB,hb⟩,s,hs,ho⟩
    refine ⟨⟨B,hB,?_⟩,s,hs,by rwa [(D t₀).norm_eq_sum hs]⟩
    filter_upwards [hb,eventually_gt_atTop (0:ℝ)] with x hx hp
    rwa [(D t₀).norm_eq_sum hp]
  · rintro ⟨⟨B,hB,hb⟩,s,hs,ho⟩
    refine ⟨⟨B,hB,?_⟩,s,hs,by rwa [← (D t₀).norm_eq_sum hs]⟩
    filter_upwards [hb,eventually_gt_atTop (0:ℝ)] with x hx hp
    rwa [← (D t₀).norm_eq_sum hp]

end Operational

end Radial

end SymmetryOrder

end
