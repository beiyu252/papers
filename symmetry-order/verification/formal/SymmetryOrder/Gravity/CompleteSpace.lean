import SymmetryOrder.Gravity.PathLength
import SymmetryOrder.Gravity.PhysicalEnergy
import Mathlib.Analysis.InnerProductSpace.PiL2

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial

/-!
# Completeness for all spatial paths, and Proposition 5

The path metric is defined by integration on the original chart. Its
Cauchy sequences converge in the *new* metric by comparison with the
standard metric. No completeness of the physical space is assumed.
-/

namespace Data
variable {G : ℝ} (D : Data G)

def lengthMetric (D : Data G) (H : Type*) [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    [CompleteSpace H] : MetricSpace H where
  dist := D.pathDist
  dist_self := by
    intro x
    obtain ⟨hl,hu⟩ := D.metric_bounds x x
    rw [dist_self] at hl hu
    exact le_antisymm (by simpa using hu) hl
  dist_comm := D.path_symm
  dist_triangle := D.path_triangle
  eq_of_dist_eq_zero := by
    intro x y h
    exact dist_le_zero.mp ((D.metric_bounds x y).1.trans h.le)

theorem path_complete (H : Type*) [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    [CompleteSpace H] :
    @CompleteSpace H (D.lengthMetric H).toPseudoMetricSpace.toUniformSpace := by
  apply @Metric.complete_of_cauchySeq_tendsto H (D.lengthMetric H).toPseudoMetricSpace
  intro u hu
  have h := (@Metric.cauchySeq_iff H ℕ (D.lengthMetric H).toPseudoMetricSpace _ _ u).mp hu
  have hc : CauchySeq u := by
    apply Metric.cauchySeq_iff.mpr
    intro ε hε
    obtain ⟨n,hn⟩ := h ε hε
    exact ⟨n,fun i hi j hj => (D.metric_bounds _ _).1.trans_lt (hn i hi j hj)⟩
  obtain ⟨x,hx⟩ := cauchySeq_tendsto_of_complete hc
  refine ⟨x,(@Metric.tendsto_nhds H ℕ (D.lengthMetric H).toPseudoMetricSpace atTop u x).mpr ?_⟩
  intro ε hε
  filter_upwards [Metric.tendsto_nhds.mp hx (ε/2) (by positivity)] with n hn
  exact (D.metric_bounds (u n) x).2.trans_lt (by linarith)

end Data

abbrev Space3 := EuclideanSpace ℝ (Fin 3)

namespace LogStar
variable {G a : ℝ} (hg : 0 < G) (ha : 0 < a)

include hg ha in
theorem proposition5 :
    let D := sample ha hg
    @CompleteSpace Space3 (D.lengthMetric Space3).toPseudoMetricSpace.toUniformSpace ∧
    (∀ s > 0, 0 < D.ρ (D.x s)) ∧
    0 < logIntegral (D.angularRecord Spatial.symmetric) ∧
    logIntegral (D.angularRecord Spatial.symmetric) < ∞ ∧
    0 < logIntegral (D.angularRecord Spatial.ordered) ∧
    logIntegral (D.angularRecord Spatial.ordered) < ∞ ∧
    D.assigned ∞ ∧ Tendsto (estimate G D.signalNorm) atTop (𝓝 ∞) ∧
    ¬ ∃ M : ℝ, D.reports M := by
  let D := sample ha hg
  obtain ⟨hi,hs,hf,ho,hg',_,_,hl,hn⟩ := divergent hg ha
  refine ⟨D.path_complete Space3,?_,hs,hf,ho,hg',hi,hl,?_⟩
  · intro s _
    change 0 < 3*(p (D.x s/a^3)/(G*a^2))/(4*Real.pi)
    have := p_pos (D.x s/a^3)
    positivity
  · rintro ⟨M,hM⟩
    exact hn ⟨M,(D.assigned_iff _).mpr (((D.reports_iff _).mp hM).2.symm)⟩

end LogStar

end Radial

end SymmetryOrder

end
