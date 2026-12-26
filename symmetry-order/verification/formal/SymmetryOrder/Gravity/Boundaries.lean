import SymmetryOrder.Gravity.ConservedSignal
import SymmetryOrder.Gravity.Examples

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial

/-!
# Separating conservation, finiteness and positivity with the same instruments

Each experiment uses the raw, unsplit signal, the proper integral and the
assignment of §13. The two failures persist for every positive value of G.
-/

variable {G a : ℝ} (hg : 0 < G) (ha : 0 < a)

namespace Data

variable (D : Data G)

lemma signal_tests :
    (D.energy ≠ ∞ ↔ Cluster.tailBound D.signalNorm) ∧
    (0 < D.energy ↔ ∃ s > 0, D.signalNorm s ≠ 0) := by
  rw [D.tests.2.2.1,D.tests.2.2.2]
  constructor
  · constructor <;> rintro ⟨B,hB,h⟩ <;> refine ⟨B,hB,?_⟩ <;>
      filter_upwards [h,eventually_gt_atTop (0:ℝ)] with s hs hp
    · rwa [D.norm_eq_sum hp]
    · rwa [← D.norm_eq_sum hp]
  · constructor <;> rintro ⟨s,hs,h⟩ <;> exact ⟨s,hs,by rwa [D.norm_eq_sum hs] at *⟩

end Data

namespace Vacuum

def flat := (empty.inUnits (a := 1) one_pos hg).data (empty.regular_scale one_pos hg regular)

include hg

theorem zero :
    let D := flat hg
    D.assigned 0 ∧ D.energy = 0 ∧ Cluster.tailBound D.signalNorm ∧
      (∀ s > 0, D.signalNorm s = 0) ∧ ¬ ∃ M : ℝ, 0 < M ∧ D.assigned (.ofReal M) := by
  let D := flat hg
  have e : D.energy = 0 := by
    rw [D.energy_eq]
    change (flat hg).massEnergy = _
    rw [flat,Cluster.data_energy,empty.energy_scale]
    simp [Cluster.energy,empty]
  refine ⟨(D.assigned_iff _).mpr e.symm,e,(D.signal_tests.1).mp ?_,?_,?_⟩
  · rw [e]; exact ENNReal.zero_ne_top
  · intro s hs
    by_contra h
    exact (lt_irrefl 0) (e ▸ (D.signal_tests.2.mpr ⟨s,hs,h⟩))
  · rintro ⟨M,hp,hM⟩
    exact (ENNReal.ofReal_pos.mpr hp).ne' (((D.assigned_iff _).mp hM).trans e)

end Vacuum

namespace Plummer

include ha hg

theorem finite :
    let D := sample ha hg
    D.assigned (.ofReal (a/(16*G))) ∧
    (0 < D.correction ∧ D.inertia < ∞) ∧ Cluster.tailBound D.signalNorm ∧
    (∃ s > 0, D.signalNorm s ≠ 0) ∧
    Tendsto (estimate G D.signalNorm) atTop (𝓝 (.ofReal (a/(16*G)))) := by
  let D := sample ha hg
  obtain ⟨he,hb,hf⟩ := binding_positive ha hg
  have e : D.energy = ENNReal.ofReal (a/(16*G)) := D.energy_eq.trans he
  refine ⟨(D.assigned_iff _).mpr e.symm,⟨?_,?_⟩,D.signal_tests.1.mp ?_,
    D.signal_tests.2.mp ?_,e ▸ D.signal_recovery⟩
  · rw [D.correction_eq]; exact hb
  · rw [D.inertia_eq]; exact hf
  · rw [e]; exact ENNReal.ofReal_ne_top
  · rw [e]; exact ENNReal.ofReal_pos.mpr (by positivity)

end Plummer

namespace LogStar

include ha hg

theorem divergent :
    let D := sample ha hg
    D.assigned ∞ ∧
    0 < logIntegral (D.angularRecord Spatial.symmetric) ∧
    logIntegral (D.angularRecord Spatial.symmetric) < ∞ ∧
    0 < logIntegral (D.angularRecord Spatial.ordered) ∧
    logIntegral (D.angularRecord Spatial.ordered) < ∞ ∧
    (∃ s > 0, D.signalNorm s ≠ 0) ∧ ¬ Cluster.tailBound D.signalNorm ∧
    Tendsto (estimate G D.signalNorm) atTop (𝓝 ∞) ∧
    ¬ ∃ M : ℝ, D.assigned (.ofReal M) := by
  let D := sample ha hg
  obtain ⟨_,hs,hs',ho,ho',hi,_⟩ := arbitrary_units ha hg
  have e : D.energy = ∞ := D.energy_eq.trans hi
  have s : D.angularRecord Spatial.symmetric = D.spatial.symmetry D.J :=
    funext fun x => (D.channels x).1
  have o : D.angularRecord Spatial.ordered = D.spatial.order D.J :=
    funext fun x => (D.channels x).2
  change D.assigned ∞ ∧ _
  rw [s,o]
  refine ⟨(D.assigned_iff _).mpr e.symm,hs,hs',ho,ho',D.signal_tests.2.mp ?_,
    fun h => D.signal_tests.1.mpr h e,e ▸ D.signal_recovery,?_⟩
  · rw [e]; exact ENNReal.zero_lt_top
  · rintro ⟨M,hM⟩
    exact ENNReal.ofReal_ne_top (((D.assigned_iff _).mp hM).trans e)

end LogStar

include hg in
/-- The original unrestricted inference fails even with a stationary
metric and two strictly positive, finite log-scale integrals. -/
theorem no_universal_assignment :
    ¬ ∀ D : ℝ → Data G, (∀ t, (D t).r = (D 0).r) →
      (∀ t, (D t).signalNorm = (D 0).signalNorm) →
      (∀ t, 0 < logIntegral ((D t).angularRecord Spatial.symmetric) ∧
        logIntegral ((D t).angularRecord Spatial.symmetric) < ∞ ∧
        0 < logIntegral ((D t).angularRecord Spatial.ordered) ∧
        logIntegral ((D t).angularRecord Spatial.ordered) < ∞) →
      ∃ M : ℝ, ∀ t, (D t).assigned (.ofReal M) := by
  intro h
  obtain ⟨_,a₁,a₂,b₁,b₂,_,_,_,hn⟩ := LogStar.divergent hg (a := 1) one_pos
  obtain ⟨M,hM⟩ := h (fun _ => LogStar.sample one_pos hg) (fun _ => rfl) (fun _ => rfl)
    (fun _ => ⟨a₁,a₂,b₁,b₂⟩)
  exact hn ⟨M,hM 0⟩

end Radial

end SymmetryOrder

end
