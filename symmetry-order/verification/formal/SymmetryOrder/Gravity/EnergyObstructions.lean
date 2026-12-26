import SymmetryOrder.Gravity.ConservationTheorem
import SymmetryOrder.Gravity.CompleteSpace
import SymmetryOrder.Gravity.ClosedCounterexample

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial

/-!
# Three obstructions to an unconditional conclusion

The noncompact example even has a uniformly bounded signal over
all positive scales. The missing factor is the growing scale s. The
same independent calibration admits zero in vacuum and two strictly
positive extensions on the closed model.
-/

open Real
variable {G : ℝ}

namespace Data
variable (D : Data G)

theorem noncompact (H : Type*) [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    [CompleteSpace H] [Nontrivial H] :
    ¬ @CompactSpace H (D.lengthMetric H).toPseudoMetricSpace.toUniformSpace.toTopologicalSpace := by
  intro h
  have hb := @IsCompact.isBounded H (D.lengthMetric H).toPseudoMetricSpace univ
    (@isCompact_univ H (D.lengthMetric H).toPseudoMetricSpace.toUniformSpace.toTopologicalSpace h)
  obtain ⟨C,hC⟩ := (@Metric.isBounded_iff H (D.lengthMetric H).toPseudoMetricSpace univ).mp hb
  obtain ⟨x,hx⟩ := exists_ne (0:H)
  let y := ((|C|+1)/‖x‖) • x
  have hu : dist y 0 ≤ C := (D.metric_bounds y 0).1.trans (hC (mem_univ _) (mem_univ _))
  have hn := norm_pos_iff.mpr hx
  unfold y at hu
  rw [dist_zero_right,norm_smul,Real.norm_eq_abs,abs_of_pos (by positivity),
    div_mul_cancel₀ _ hn.ne'] at hu
  linarith [le_abs_self C]

theorem log_record : logIntegral D.totalRecord =
    logIntegral (D.angularRecord Spatial.symmetric) +
    logIntegral (D.angularRecord Spatial.ordered) := by
  have hs : D.angularRecord Spatial.symmetric = D.spatial.cluster.DS :=
    funext fun s => (D.channels s).1.trans (congrFun (D.spatial.symmetry_cluster D.J) s)
  have ho : D.angularRecord Spatial.ordered = D.spatial.cluster.DO :=
    funext fun s => (D.channels s).2.trans (congrFun (D.spatial.order_cluster D.J) s)
  unfold totalRecord
  rw [hs,ho]
  exact D.spatial.cluster.log_total

theorem signal_bound {s : ℝ} (hs : 0 < s) :
    D.totalRecord s ≤ logIntegral D.totalRecord / ENNReal.ofReal kappa := by
  let C := D.spatial.cluster
  have h : logIntegral D.totalRecord = C.T 0 :=
    (log_congr (fun _ hr => (D.norm_eq_sum hr).symm)).trans D.log_signal
  rw [h]
  apply le_trans _ (C.uniform_bound le_rfl)
  apply le_trans _ (le_iSup (fun t : Ioi (0:ℝ) => C.truncated t.val 0) ⟨s,hs⟩)
  rw [totalRecord,(D.channels s).1,(D.channels s).2,Slice.symmetry_cluster,Slice.order_cluster]
  have hm : AEMeasurable
      (fun x => ENNReal.ofReal (4*π/(3*s^3)*C.weight x*phi (s^2*|C.A x|)))
      (volume.restrict (Ioi 0)) := by
    have hcont : ContinuousOn (fun x => 4*π/(3*s^3)*C.weight x*phi (s^2*|C.A x|)) (Ioi 0) :=
      (continuousOn_const.mul C.w_cont).mul
        (phi_cont.comp_continuousOn (continuousOn_const.mul C.a_cont.abs))
    exact (ENNReal.continuous_ofReal.comp_continuousOn hcont).aemeasurable measurableSet_Ioi
  change C.DS s + C.DO s ≤ C.truncated s 0
  rw [Cluster.DS,Cluster.DO,integralPlus,integralPlus,Cluster.truncated,tail,
    ← lintegral_add_left' hm]
  apply lintegral_mono_ae
  filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
  have := C.w_nn hx
  rw [mul_add,ENNReal.ofReal_add (mul_nonneg (by positivity) (phi_nonneg _))
    (mul_nonneg (by positivity) (phi_nonneg _))]

end Data

open Operational

theorem energy_obstructions {a : ℝ} (hg : 0 < G) (ha : 0 < a) :
    (∃ D : ℝ → Data G, fixedSpace D 0 ∧ conservationLaw D 0 ∧
      ∀ t, @CompleteSpace Space3 ((D t).lengthMetric Space3).toPseudoMetricSpace.toUniformSpace ∧
        (¬ @CompactSpace Space3
          ((D t).lengthMetric Space3).toPseudoMetricSpace.toUniformSpace.toTopologicalSpace) ∧
        (∀ ξ > 0, 0 < (D t).ρ ((D t).x ξ)) ∧
        0 < logIntegral ((D t).angularRecord Spatial.symmetric) ∧
        logIntegral ((D t).angularRecord Spatial.symmetric) < ∞ ∧
        0 < logIntegral ((D t).angularRecord Spatial.ordered) ∧
        logIntegral ((D t).angularRecord Spatial.ordered) < ∞ ∧
        (∃ B : ℝ≥0∞, B < ∞ ∧ ∀ s > 0, (D t).totalRecord s ≤ B) ∧
        ¬ Cluster.tailBound (D t).totalRecord ∧
        (D t).assigned ∞ ∧ (¬ ∃ M : ℝ, (D t).reports M)) ∧
    (∃ V : ℝ → Data G, fixedSpace V 0 ∧ conservationLaw V 0 ∧
      ∀ t, (∀ s > 0, (V t).totalRecord s = 0) ∧
        ∀ M : ℝ, (V t).reports M ↔ M = 0) ∧
    (∃ W : Closed.World, W.a = a ∧ W.G = G ∧ W.model ∧
      ∃ m n : ℝ, 0 < m ∧ m < n ∧ W.extendsTo m ∧ W.extendsTo n) := by
  refine ⟨?_,?_,?_⟩
  · let D := LogStar.sample ha hg
    obtain ⟨hc,hn,hs,hf,ho,hb,hi,_,hr⟩ := LogStar.proposition5 hg ha
    have H : logIntegral D.totalRecord < ∞ := by
      rw [D.log_record,ENNReal.add_lt_top]
      exact ⟨hf,hb⟩
    have hK : 0 < kappa := by unfold kappa; positivity
    have hne : ¬ Cluster.tailBound D.totalRecord := by
      intro ht
      exact ((D.tests.2.2.1).mpr ht) (((D.assigned_iff _).mp hi).symm)
    have fixed : fixedSpace (fun _ : ℝ => D) 0 := fun _ _ _ => rfl
    exact ⟨fun _ => D,fixed,law_of_fixed _ _ fixed,fun _ =>
      ⟨hc,D.noncompact Space3,hn,hs,hf,ho,hb,
        ⟨_,ENNReal.div_lt_top H.ne (ENNReal.ofReal_pos.mpr hK).ne',
          fun _ h => D.signal_bound h⟩,hne,hi,hr⟩⟩
  · let V := Vacuum.flat hg
    have fixed : fixedSpace (fun _ : ℝ => V) 0 := fun _ _ _ => rfl
    obtain ⟨_,he,_,hz,_⟩ := Vacuum.zero hg
    refine ⟨fun _ => V,fixed,law_of_fixed _ _ fixed,fun _ => ⟨fun s hs =>
      (V.norm_eq_sum hs).symm.trans (hz s hs),fun M => ?_⟩⟩
    change V.reports M ↔ _
    rw [V.reports_iff,show V.energy = 0 from he]
    constructor
    · rintro ⟨h,h'⟩
      exact le_antisymm (ENNReal.ofReal_eq_zero.mp h'.symm) h
    rintro rfl
    exact ⟨le_rfl,ENNReal.ofReal_zero.symm⟩
  obtain ⟨W,h₁,h₂,hm⟩ := Closed.counterexample ha hg
  exact ⟨W,h₁,h₂,hm,W.separated⟩

end Radial

end SymmetryOrder

end
