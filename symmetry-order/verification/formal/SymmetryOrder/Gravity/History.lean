import SymmetryOrder.Gravity.EndToEnd

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial

/-!
# Main implication in the variables read by the instruments

A single family of total readings, with no separate conservation of the
angular pieces, determines the extended mass. Finiteness and strict
positivity are exactly characterized by tests at one reference instant.
-/

open Frame Real

namespace History
variable {G : ℝ} {T : Type*} (D : T → Data G) (t₀ : T)

/-- The only conservation hypothesis. -/
def law := ∀ t s, 0 < s → (D t).reading s = (D t₀).reading s

def physical (M : ℝ) :=
  0 < M ∧ ∀ t, (D t).massEnergy = ENNReal.ofReal M ∧
    ENNReal.ofReal M + (D t).binding = (D t).localEnergy ∧
    Tendsto (estimate G (D t).reading) atTop (𝓝 (ENNReal.ofReal M)) ∧
    (∀ A : Gauge G, Tendsto ((D t).spatial.calibrated A) atTop (𝓝 M)) ∧
    (∀ L, (∀ᶠ x in atTop, (D t).spatial.LocalReadout x (L x)) → Tendsto L atTop (𝓝 M))

theorem static_law (fixed : ∀ t x, 0 < x → (D t).q x = (D t₀).q x) : law D t₀ :=
  fun t s _ => congrFun ((D t).static_reading (fixed t)) s

/-- Binding-corrected energy is conserved in the extended sense, even
before the two finite-positive tests are made. -/
theorem conservation (h : law D t₀) (t : T) :
    (D t).massEnergy = (D t₀).massEnergy ∧
    (D t₀).massEnergy + (D t).binding = (D t).localEnergy := by
  have he := (D t).same_energy (U := D t₀) ((eventually_gt_atTop (0:ℝ)).mono (h t))
  exact ⟨he,he ▸ (D t).accounting⟩

theorem present_iff :
    0 < (D t₀).massEnergy ↔ ∃ s > 0, (D t₀).reading s ≠ 0 := by
  rw [Data.massEnergy_eq]
  exact (D t₀).spatial.positive_iff (D t₀).J

theorem finite_iff : (D t₀).massEnergy ≠ ∞ ↔ Cluster.tailBound (D t₀).reading := by
  rw [Data.massEnergy_eq]
  exact ((D t₀).spatial.eq25 (D t₀).J).2.2

theorem unique_finite_positive (h : law D t₀) (tail : Cluster.tailBound (D t₀).reading)
    (visible : ∃ s > 0, (D t₀).reading s ≠ 0) : ∃! M : ℝ, physical D M := by
  have he (t : T) : (D t).reading = (D t).spatial.measured :=
    (D t).spatial.information_eq (D t).J
  have h' (t : T) (s : ℝ) (hs : 0 < s) :
      (D t).spatial.measured s = (D t₀).spatial.measured s := by
    rw [← he,← he]
    exact h t s hs
  rw [he] at tail visible
  obtain ⟨M,⟨hp,hM⟩,_⟩ := Slice.physical (fun t => (D t).spatial) t₀ h' tail visible
  have hm (t : T) : (D t).massEnergy = ENNReal.ofReal M :=
    (D t).massEnergy_eq.trans (hM t).1
  refine ⟨M,⟨hp,fun t => ⟨hm t,?_,?_,?_,(hM t).2.2.2⟩⟩,?_⟩
  · rw [← hm,(D t).accounting]
  · rw [← hm]
    exact (D t).recovery
  · intro A
    apply (hM t).2.2.2
    filter_upwards [eventually_gt_atTop (0:ℝ)] with x hx
    obtain ⟨v,hv⟩ := (D t).spatial.instrument_exists x
    have h1 := (D t).spatial.instrument_exact hx hv
    rw [Slice.calibrated,A.calibrated _ hx]
    rw [h1] at hv
    exact hv
  · intro N hn
    have h' := (hn.2 t₀).1.symm.trans (hm t₀)
    simpa [ENNReal.toReal_ofReal hn.1.le,ENNReal.toReal_ofReal hp.le] using
      congrArg ENNReal.toReal h'

/-- Exact scope of the positive, finite conservation statement. -/
theorem characterization (h : law D t₀) :
    (∃! M : ℝ, physical D M) ↔
      Cluster.tailBound (D t₀).reading ∧ ∃ s > 0, (D t₀).reading s ≠ 0 := by
  refine ⟨?_,fun h' => unique_finite_positive D t₀ h h'.1 h'.2⟩
  rintro ⟨M,hM,_⟩
  rw [← finite_iff,← present_iff,(hM.2 t₀).1]
  exact ⟨ENNReal.ofReal_ne_top,ENNReal.ofReal_pos.mpr hM.1⟩

theorem static_characterization (fixed : ∀ t x, 0 < x → (D t).q x = (D t₀).q x) :
    (∃! M : ℝ, physical D M) ↔
      Cluster.tailBound (D t₀).reading ∧ ∃ s > 0, (D t₀).reading s ≠ 0 :=
  characterization D t₀ (static_law D t₀ fixed)

end History

end Radial

end SymmetryOrder

end
