import SymmetryOrder.Gravity.LocalStation

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial

/-!
# Theorem 4 and conservation in the measured variables

The value defined by all calibrated finite stations is related to the
large-scale curve by a theorem, not by its definition. The time set is
arbitrary. There is no evolution generator, boundary reference, clock
symmetry or integrability premise in the conservation theorem.
-/

open Real Frame

variable {G : ℝ}

namespace Data
variable (D : Data G)

def weightedRecord (s : ℝ) :=
  D.sphereIntegral (fun z => D.q z *
    (Spatial.symmetric s (JetPlanes (localFrame D.q D.dq D.J z))/s^3))

theorem weighted_eq : D.weightedRecord = D.spatial.weightedSymmetry D.J := by
  funext s
  rw [weightedRecord,change_variables,Slice.weightedSymmetry]
  apply integralPlus_congr
  intro x _
  simp only [Slice.properVolume,Slice.frameAt,spatial,localFrame]
  ring

/-- An operational assignment, with no reference to a mass formula,
a limit of an information curve, or an arbitrary choice of instrument. -/
def assigned (M : ℝ≥0∞) :=
  ∀ (P : Apparatus G) (l : ℝ → ℝ), (∀ᶠ ξ in atTop, D.station P ξ (l ξ)) →
    Tendsto (fun ξ => ENNReal.ofReal (l ξ)) atTop (𝓝 M)

theorem assigned_iff (M : ℝ≥0∞) : D.assigned M ↔ M = D.energy := by
  constructor
  · intro h
    obtain ⟨P⟩ := Apparatus.existence D.grav
    have hl := Eventually.of_forall (f := atTop) (D.station_exists P)
    exact tendsto_nhds_unique (h P D.tidalReadout hl) (D.station_limit P hl)
  · rintro rfl
    exact fun P _ h => D.station_limit P h

theorem theorem4 :
    D.assigned D.energy ∧
    ENNReal.ofReal (3/(2*π^2*G))*linearIntegral D.weightedRecord = D.energy ∧
    Tendsto (estimate G (D.angularRecord Spatial.ordered)) atTop (𝓝 D.energy) ∧
    Tendsto (estimate G D.totalRecord) atTop (𝓝 D.energy) ∧
    D.energy + D.correction = D.inertia := by
  obtain ⟨_,hS,hO,_,_⟩ := D.spatial.eq24 (Gauge.standard D.grav) D.J
  refine ⟨(D.assigned_iff _).mpr rfl,?_,?_,?_,D.balance⟩
  · rw [D.weighted_eq,D.energy_eq,D.massEnergy_eq,hS]
  · have he : D.angularRecord Spatial.ordered = D.spatial.order D.J :=
      funext fun s => (D.channels s).2
    rwa [he,D.energy_eq,D.massEnergy_eq]
  · rw [D.record_eq,D.energy_eq]
    exact D.recovery

theorem tests :
    (D.energy ≠ ∞ ↔ linearIntegral (D.angularRecord Spatial.symmetric) ≠ ∞) ∧
    (D.energy ≠ ∞ ↔ Cluster.tailBound (D.angularRecord Spatial.ordered)) ∧
    (D.energy ≠ ∞ ↔ Cluster.tailBound D.totalRecord) ∧
    (0 < D.energy ↔ ∃ s > 0, D.totalRecord s ≠ 0) := by
  obtain ⟨h₁,h₂,h₃⟩ := D.spatial.eq25 D.J
  have hs : D.angularRecord Spatial.symmetric = D.spatial.symmetry D.J :=
    funext fun s => (D.channels s).1
  have ho : D.angularRecord Spatial.ordered = D.spatial.order D.J :=
    funext fun s => (D.channels s).2
  rw [hs,ho,D.record_eq,D.energy_eq,D.massEnergy_eq]
  exact ⟨h₁,h₂,h₃,D.spatial.positive_iff D.J⟩

end Data

namespace Operational

variable {T : Type*} (D : T → Data G) (t₀ : T)

/-- The instrument sees only one sum at each scale. -/
def conservationLaw :=
  ∀ t s, 0 < s → (D t).totalRecord s = (D t₀).totalRecord s

theorem static (fixed : ∀ t x, 0 < x → (D t).q x = (D t₀).q x) :
    conservationLaw D t₀ := by
  intro t s _
  rw [(D t).record_eq,(D t₀).record_eq,(D t).static_reading (fixed t)]

theorem conserve (h : conservationLaw D t₀) (t : T) :
    (D t).energy = (D t₀).energy ∧
    (D t₀).energy + (D t).correction = (D t).inertia := by
  have h₁ := (D t).theorem4.2.2.2.1
  have h₂ := (D t₀).theorem4.2.2.2.1
  have he : (D t).energy = (D t₀).energy := by
    apply tendsto_nhds_unique_of_eventuallyEq h₁ h₂
    filter_upwards [eventually_gt_atTop (0:ℝ)] with s hs
    rw [estimate,estimate,h t s hs]
  exact ⟨he,he ▸ (D t).balance⟩

theorem unique_extended (h : conservationLaw D t₀) :
    ∃! M : ℝ≥0∞, ∀ t, (D t).assigned M := by
  refine ⟨(D t₀).energy,fun t => ((D t).assigned_iff _).mpr (conserve D t₀ h t).1.symm,?_⟩
  exact fun _ h' => ((D t₀).assigned_iff _).mp (h' t₀)

/-- Exact criterion for a single strictly positive finite energy, defined
independently of the information readings by local physical observations. -/
theorem finite_positive (h : conservationLaw D t₀) :
    (∃! M : ℝ, 0 < M ∧ ∀ t, (D t).assigned (ENNReal.ofReal M)) ↔
      Cluster.tailBound (D t₀).totalRecord ∧ ∃ s > 0, (D t₀).totalRecord s ≠ 0 := by
  rw [← (D t₀).tests.2.2.1,← (D t₀).tests.2.2.2]
  constructor
  · rintro ⟨M,⟨hp,ha⟩,_⟩
    rw [← ((D t₀).assigned_iff _).mp (ha t₀)]
    exact ⟨ENNReal.ofReal_ne_top,ENNReal.ofReal_pos.mpr hp⟩
  · rintro ⟨hf,hp⟩
    refine ⟨(D t₀).energy.toReal,⟨ENNReal.toReal_pos hp.ne' hf,fun t => ?_⟩,?_⟩
    · rw [(D t).assigned_iff,ENNReal.ofReal_toReal hf,(conserve D t₀ h t).1]
    · rintro M ⟨hM,h'⟩
      have e := ((D t₀).assigned_iff _).mp (h' t₀)
      simpa only [ENNReal.toReal_ofReal hM.le] using congrArg ENNReal.toReal e

end Operational

end Radial

end SymmetryOrder

end
