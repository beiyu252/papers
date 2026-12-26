import SymmetryOrder.Gravity.PhysicalEnergy

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial

/-!
# From the sum of the two measured curves to gravitational energy

Here the independent variable for time is an arbitrary type, with no
time shift, differentiability, group structure, or preferred clock.
The input uses only the sum of the two channels. The first conclusion
includes the infinite case. A finite real reading, its strict positivity,
and the measured binding correction are separate conclusions.
-/

open Real

variable {G : ℝ} {T : Type*}

namespace Data
variable (D : Data G)

theorem total_visible {s : ℝ} (hs : 0 < s) :
    0 < D.energy ↔ D.totalRecord s ≠ 0 := by
  rw [D.visible_at_every_scale hs,D.norm_eq_sum hs]

theorem measured_balance {M : ℝ} (h : D.reports M) :
    0 ≤ M ∧ D.energy = ENNReal.ofReal M ∧
    (∀ s > 0, D.totalRecord s ≠ ∞) ∧ D.inertia ≠ ∞ ∧ D.correction ≠ ∞ ∧
    M = D.inertia.toReal - D.correction.toReal ∧
    Tendsto (fun s => (3/(2*√2*π^2*G))*(s*(D.totalRecord s).toReal)) atTop (𝓝 M) := by
  obtain ⟨hn,he⟩ := (D.reports_iff M).mp h
  obtain ⟨ha,hi,hb,hm,hl⟩ := D.consequences h
  refine ⟨hn,he,fun s hs => ?_,hi,hb,hm,hl.congr' ?_⟩
  · rw [← D.norm_eq_sum hs]
    exact ha _ hs
  filter_upwards [eventually_gt_atTop (0:ℝ)] with s hs
  rw [D.norm_eq_sum hs,calibration]

theorem all_readings {M : ℝ≥0∞} (h : D.assigned M) :
    D.energy = M ∧ M + D.correction = D.inertia ∧
    ENNReal.ofReal (3/(2*π^2*G))*linearIntegral D.weightedRecord = M ∧
    Tendsto (estimate G (D.angularRecord Spatial.ordered)) atTop (𝓝 M) ∧
    Tendsto (estimate G D.totalRecord) atTop (𝓝 M) := by
  rw [(D.assigned_iff _).mp h]
  obtain ⟨_,hs,ho,ht,hb⟩ := D.theorem4
  exact ⟨rfl,hb,hs,ho,ht⟩

end Data

namespace Operational
variable (D : T → Data G) (t₀ : T)

theorem raw_invariance (h : conservationLaw D t₀) :
    ∀ t, (D t).signalNorm =ᶠ[atTop] (D t₀).signalNorm := by
  intro t
  filter_upwards [eventually_gt_atTop (0:ℝ)] with s hs
  rw [(D t).norm_eq_sum hs,(D t₀).norm_eq_sum hs,h t s hs]

theorem real_exists (h : conservationLaw D t₀) :
    (∃! M : ℝ, ∀ t, (D t).reports M) ↔ Cluster.tailBound (D t₀).totalRecord := by
  rw [← (D t₀).tests.2.2.1]
  constructor
  · rintro ⟨M,hM,_⟩
    rw [(((D t₀).reports_iff _).mp (hM t₀)).2]
    exact ENNReal.ofReal_ne_top
  intro hf
  have he := (from_signal D t₀ (raw_invariance D t₀ h)).1
  refine ⟨(D t₀).energy.toReal,fun t => ?_,fun M hM => ?_⟩
  · exact ((D t).reports_iff _).mpr
      ⟨ENNReal.toReal_nonneg,(he t).1.trans (ENNReal.ofReal_toReal hf).symm⟩
  obtain ⟨hn,hm⟩ := ((D t₀).reports_iff _).mp (hM t₀)
  rw [hm,ENNReal.toReal_ofReal hn]

theorem positive_exists (h : conservationLaw D t₀) {s : ℝ} (hs : 0 < s) :
    (∃! M : ℝ, 0 < M ∧ ∀ t, (D t).reports M) ↔
      Cluster.tailBound (D t₀).totalRecord ∧ (D t₀).totalRecord s ≠ 0 := by
  rw [real_criterion D t₀ (raw_invariance D t₀ h) hs,← (D t₀).signal_tests.1,
    ← (D t₀).tests.2.2.1,(D t₀).norm_eq_sum hs]

/-- Combine the extended mass and all its physical readings, the finite and
strictly positive alternatives, and the binding correction. No estimate,
instrumental agreement, or energy equality is an additional premise. -/
theorem conservation_theorem (h : conservationLaw D t₀) :
    (∀ t, (D t).energy = (D t₀).energy) ∧
    (∃! M : ℝ≥0∞, ∀ t, (D t).assigned M ∧ (D t).energy = M ∧
      M + (D t).correction = (D t).inertia ∧
      ENNReal.ofReal (3/(2*π^2*G))*linearIntegral (D t).weightedRecord = M ∧
      Tendsto (estimate G ((D t).angularRecord Spatial.ordered)) atTop (𝓝 M) ∧
      Tendsto (estimate G (D t).totalRecord) atTop (𝓝 M)) ∧
    ((∃! M : ℝ, ∀ t, (D t).reports M) ↔ Cluster.tailBound (D t₀).totalRecord) ∧
    (∀ s > 0, (∃! M : ℝ, 0 < M ∧ ∀ t, (D t).reports M) ↔
      Cluster.tailBound (D t₀).totalRecord ∧ (D t₀).totalRecord s ≠ 0) ∧
    (∀ s > 0, (D t₀).totalRecord s ≠ 0 ↔ ∃ ξ > 0, 0 < (D t₀).ρ ((D t₀).x ξ)) ∧
    ∀ (t : T) (M : ℝ), (D t).reports M →
      0 ≤ M ∧ (D t).energy = ENNReal.ofReal M ∧
      (∀ s > 0, (D t).totalRecord s ≠ ∞) ∧ (D t).inertia ≠ ∞ ∧ (D t).correction ≠ ∞ ∧
      M = (D t).inertia.toReal - (D t).correction.toReal ∧
      Tendsto (fun s => (3/(2*√2*π^2*G))*(s*((D t).totalRecord s).toReal)) atTop (𝓝 M) := by
  obtain ⟨he,M,hM,unique⟩ := from_signal D t₀ (raw_invariance D t₀ h)
  refine ⟨fun t => (he t).1,⟨M,fun t => ⟨hM t,(D t).all_readings (hM t)⟩,
    fun _ hm => unique _ (fun t => (hm t).1)⟩,real_exists D t₀ h,
    fun _ hs => positive_exists D t₀ h hs,?_,fun t _ hm => (D t).measured_balance hm⟩
  intro s hs
  rw [← (D t₀).total_visible hs,(D t₀).nonempty_iff]

/-- Substituting this proof as the sole premise above gives the result
for fixed spatial geometry. Clock stationarity is not used. -/
theorem law_of_fixed (fixed : fixedSpace D t₀) : conservationLaw D t₀ :=
  static D t₀ (fun t => (D t).fixed_q (fixed t))

end Operational

end Radial

end SymmetryOrder

end
