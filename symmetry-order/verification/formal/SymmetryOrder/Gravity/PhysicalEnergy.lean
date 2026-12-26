import SymmetryOrder.Gravity.AcrossScales
import SymmetryOrder.Gravity.SignalTails
import SymmetryOrder.Gravity.InvariantVolume

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial

/-!
# The real-valued conservation theorem in measured variables

The predicate reports is defined only in terms of calibrated local
instruments. In particular the formula using matter, the asymptotic
coefficient and time independence are *conclusions*.
-/

variable {T : Type*} {G : ℝ}
namespace Data
variable (D : Data G)

/-- A real reading independently of the choice of apparatus and stations. -/
def reports (M : ℝ) : Prop :=
  ∀ (P : Apparatus G) (l : ℝ → ℝ), (∀ᶠ ξ in atTop, D.station P ξ (l ξ)) →
    Tendsto l atTop (𝓝 M)

theorem reports_iff (M : ℝ) :
    D.reports M ↔ 0 ≤ M ∧ D.energy = ENNReal.ofReal M := by
  constructor
  · intro h
    obtain ⟨P⟩ := Apparatus.existence D.grav
    have valid := Eventually.of_forall (f := atTop) (D.station_exists P)
    have hl := h P _ valid
    constructor
    · apply ge_of_tendsto hl
      filter_upwards [eventually_gt_atTop (0:ℝ)] with ξ hx
      rw [(D.station_iff P hx).mp (D.station_exists P ξ)]
      exact D.spatial.cluster.mass_nn (D.x_pos hx).le
    · exact tendsto_nhds_unique (D.station_limit P valid)
        ((ENNReal.continuous_ofReal.tendsto M).comp hl)
  · rintro ⟨hM,h⟩ P l hl
    have he : D.energy ≠ ∞ := by rw [h]; exact ENNReal.ofReal_ne_top
    simpa only [h,ENNReal.toReal_ofReal hM] using D.finite_station he P l hl

theorem consequences {M : ℝ} (h : D.reports M) :
    (∀ s > 0, D.signalNorm s ≠ ∞) ∧
    D.inertia ≠ ∞ ∧ D.correction ≠ ∞ ∧
    M = D.inertia.toReal - D.correction.toReal ∧
    Tendsto (fun s => calibration G * (s * (D.signalNorm s).toReal)) atTop (𝓝 M) := by
  obtain ⟨hM,he⟩ := (D.reports_iff _).mp h
  have hf : D.energy ≠ ∞ := by rw [he];exact ENNReal.ofReal_ne_top
  obtain ⟨hi,hb,hc⟩ := D.finite_account hf
  rw [he,ENNReal.toReal_ofReal hM] at hc
  refine ⟨fun _ hs => D.finite_scale hf hs,hi,hb,hc,?_⟩
  have lim := (ENNReal.tendsto_toReal hf).comp D.signal_recovery
  rw [he,ENNReal.toReal_ofReal hM] at lim
  apply lim.congr'
  filter_upwards [eventually_gt_atTop (0:ℝ)] with s hs
  simp only [Function.comp_apply,estimate,ENNReal.toReal_mul,ENNReal.toReal_ofReal hs.le,
    ENNReal.toReal_ofReal (calibration_pos D.grav).le]

end Data

namespace Operational
variable (D : T → Data G) (t₀ : T)

/-- Sharp test. A single nonzero reading suffices for strict positivity.
At large scales only the *sum* is compared, and only eventually. -/
theorem real_criterion (conserved : ∀ t, (D t).signalNorm =ᶠ[atTop] (D t₀).signalNorm)
    {s : ℝ} (hs : 0 < s) :
    (∃! M : ℝ, 0 < M ∧ ∀ t, (D t).reports M) ↔
      Cluster.tailBound (D t₀).signalNorm ∧ (D t₀).signalNorm s ≠ 0 := by
  rw [← (D t₀).signal_tests.1,← (D t₀).visible_at_every_scale hs]
  constructor
  · rintro ⟨M,⟨hM,h⟩,_⟩
    rw [(((D t₀).reports_iff _).mp (h t₀)).2]
    exact ⟨ENNReal.ofReal_ne_top,ENNReal.ofReal_pos.mpr hM⟩
  · rintro ⟨hf,hp⟩
    refine ⟨(D t₀).energy.toReal,⟨ENNReal.toReal_pos hp.ne' hf,fun t => ?_⟩,?_⟩
    · rw [(D t).reports_iff,ENNReal.ofReal_toReal hf]
      exact ⟨ENNReal.toReal_nonneg,((from_signal D t₀ conserved).1 t).1⟩
    · rintro M ⟨hM,h⟩
      rw [(((D t₀).reports_iff _).mp (h t₀)).2,ENNReal.toReal_ofReal hM.le]

/-- No radial mass limit, energy conservation, stationarity of the lapse,
or convergence of a matter integral occurs in the premises. -/
theorem physical_energy (conserved : ∀ t, (D t).signalNorm =ᶠ[atTop] (D t₀).signalNorm)
    (tail : Cluster.tailBound (D t₀).signalNorm)
    {s : ℝ} (hs : 0 < s) (seen : (D t₀).signalNorm s ≠ 0) :
    ∃! M : ℝ, 0 < M ∧ ∀ t, (D t).reports M ∧
      (∀ u > 0, (D t).signalNorm u ≠ ∞) ∧
      (D t).inertia ≠ ∞ ∧ (D t).correction ≠ ∞ ∧
      M = (D t).inertia.toReal - (D t).correction.toReal ∧
      Tendsto (fun u => calibration G * (u * ((D t).signalNorm u).toReal)) atTop (𝓝 M) := by
  obtain ⟨M,⟨hp,h⟩,hu⟩ := (real_criterion D t₀ conserved hs).mpr ⟨tail,seen⟩
  refine ⟨M,⟨hp,fun t => ⟨h t,(D t).consequences (h t)⟩⟩,?_⟩
  exact fun _ h' => hu _ ⟨h'.1,fun t => (h'.2 t).1⟩

theorem static_real (fixed : fixedSpace D t₀) :
    (∃! M : ℝ, 0 < M ∧ ∀ t, (D t).reports M) ↔
      Cluster.tailBound (D t₀).signalNorm ∧ ∃ ξ > 0, 0 < (D t₀).ρ ((D t₀).x ξ) := by
  have h (t : T) : (D t).signalNorm =ᶠ[atTop] (D t₀).signalNorm :=
    (eventually_gt_atTop (0:ℝ)).mono fun _ hs => fixed_signal D t₀ fixed t _ hs
  rw [real_criterion D t₀ h zero_lt_one,
    ← (D t₀).visible_at_every_scale zero_lt_one,(D t₀).nonempty_iff]

theorem bounded_signal (h : ∀ t, (fun u => Spatial.bounded ((D t).signalNorm u)) =ᶠ[atTop]
    (fun u => Spatial.bounded ((D t₀).signalNorm u))) :
    ∀ t, (D t).energy = (D t₀).energy := by
  have he (t : T) : (D t).signalNorm =ᶠ[atTop] (D t₀).signalNorm :=
    (h t).mono fun _ hu => Spatial.bounded_injective hu
  exact fun t => ((from_signal D t₀ he).1 t).1

end Operational

end Radial

end SymmetryOrder

end
