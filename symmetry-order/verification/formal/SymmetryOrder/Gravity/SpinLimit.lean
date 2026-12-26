import SymmetryOrder.Gravity.OrbitReadings

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial.EinsteinInput

/-!
# Common limiting reading using complete gyroscope turns only

Recorded angles can be collected with any calibrated apparatus. The
sampling time may depend on both radial distance and proper time. Existence
of such readings at large distances is proved and included in the test.
No curvature-based fallback instrument is used to define this limit.
-/

open Real Frame Frame.Axis
variable {G : ℝ} {T : Type*} (S : T → EinsteinInput G) (t₀ : T)

def record (P : Apparatus G) (σ : ℝ → ℝ → T) (l : ℝ → ℝ) : Prop :=
  ∀ᶠ x in atTop, flight S t₀ P (σ x) x (l x)

def gyroReport (M : ℝ) : Prop :=
  (∃ (P : Apparatus G) (σ : ℝ → ℝ → T) (l : ℝ → ℝ), record S t₀ P σ l) ∧
  ∀ (P : Apparatus G) (σ : ℝ → ℝ → T) (l : ℝ → ℝ),
    record S t₀ P σ l → Tendsto l atTop (𝓝 M)

variable (fixed : ∀ t x, 0 < x → (S t).g.r x^2 = (S t₀).g.r x^2)
include fixed

theorem station_of_record {P : Apparatus G} {σ : ℝ → ℝ → T} {l : ℝ → ℝ}
    (h : record S t₀ P σ l) : ∀ᶠ x in atTop, (S t₀).station P x (l x) := by
  filter_upwards [h,eventually_gt_atTop (0:ℝ)] with x hl hx
  exact flight_station S t₀ fixed P _ hx hl

theorem record_limit {P : Apparatus G} {σ : ℝ → ℝ → T} {l : ℝ → ℝ}
    (h : record S t₀ P σ l) :
    Tendsto (fun x => ENNReal.ofReal (l x)) atTop (𝓝 (S t₀).energy) :=
  (S t₀).observation.2 P l (station_of_record S t₀ fixed h)

theorem records_exist (hp : 0 < (S t₀).energy)
    (P : Apparatus G) (σ : ℝ → ℝ → T) :
    ∃ l, record S t₀ P σ l := by
  let D := (S t₀).data
  rw [(S t₀).energy_eq] at hp
  have hl := D.station_limit P (Eventually.of_forall (D.station_exists P))
  refine ⟨fun x => D.spatial.enclosed (D.x x),?_⟩
  filter_upwards [hl.eventually (lt_mem_nhds hp),eventually_gt_atTop (0:ℝ)] with x hm hx
  apply flight_exists S t₀ fixed P _ hx
  rw [← (D.station_iff P hx).mp (D.station_exists P x)]
  exact ENNReal.ofReal_pos.mp hm

theorem gyro_iff {M : ℝ} (hp : 0 < M) :
    gyroReport S t₀ M ↔ ∀ t, (S t).reports M := by
  have h := (gravitational_energy S t₀ (static_law S t₀ fixed)).1
  constructor
  · rintro ⟨⟨P,σ,l,hl⟩,ha⟩ t
    have eq := tendsto_nhds_unique (record_limit S t₀ fixed hl)
      (ENNReal.tendsto_ofReal (ha P σ l hl))
    rw [(S t).reports_iff,Data.reports_iff,← (S t).energy_eq,(h t).1,eq]
    exact ⟨hp.le,rfl⟩
  intro hr
  obtain ⟨P⟩ := Apparatus.existence (S t₀).grav
  have he := (((S t₀).data.reports_iff _).mp (((S t₀).reports_iff M).mp (hr t₀))).2
  have hx : 0 < (S t₀).energy := by rw [energy_eq,he]; exact ENNReal.ofReal_pos.mpr hp
  obtain ⟨l,hl⟩ := records_exist S t₀ fixed hx P (fun _ _ => t₀)
  exact ⟨⟨P,_,l,hl⟩,fun Q _ L hL => hr t₀ Q L (station_of_record S t₀ fixed hL)⟩

theorem unbounded_spin (hb : ¬ Cluster.tailBound (S t₀).sum) :
    ∀ (P : Apparatus G) (σ : ℝ → ℝ → T),
      (∃ l, record S t₀ P σ l) ∧
        ∀ l, record S t₀ P σ l → Tendsto l atTop atTop := by
  have hi : (S t₀).energy = ∞ := by
    rw [(S t₀).sum_eq,← (S t₀).data.tests.2.2.1,not_not] at hb
    rw [energy_eq,hb]
  intro P σ
  refine ⟨records_exist S t₀ fixed (by rw [hi]; exact ENNReal.zero_lt_top) P σ,?_⟩
  intro l hl
  have h := record_limit S t₀ fixed hl
  rw [hi] at h
  exact ENNReal.tendsto_ofReal_nhds_top.mp h

/-- The left side of the equivalence uses only the two angles, the
equations of free motion and transport, and the standards. The right
side uses only the curvature signal at the reference time. -/
theorem gyroscope_energy :
    conserved S t₀ ∧
    (∀ s > 0, (∃! M : ℝ, 0 < M ∧ gyroReport S t₀ M) ↔
      Cluster.tailBound (S t₀).sum ∧ (S t₀).sum s ≠ 0) ∧
    (∀ s > 0, (S t₀).sum s ≠ 0 →
      ∀ P σ, ∃ l, record S t₀ P σ l) ∧
    (∀ t, (S t).energy = (S t₀).energy ∧
      (S t₀).energy + (S t).binding = (S t).inertia ∧
      Tendsto (estimate G (S t).sum) atTop (𝓝 (S t₀).energy)) ∧
    (∀ M, 0 < M → gyroReport S t₀ M →
      ∀ t, (S t).reports M ∧ (S t).energy = ENNReal.ofReal M ∧
        (S t).inertia ≠ ∞ ∧ (S t).binding ≠ ∞ ∧
        M = (S t).inertia.toReal - (S t).binding.toReal ∧
        Tendsto (fun s => (3/(2*√2*π^2*G))*(s*((S t).sum s).toReal)) atTop (𝓝 M)) ∧
    ((¬ Cluster.tailBound (S t₀).sum) →
      ∀ P σ, (∃ l, record S t₀ P σ l) ∧ ∀ l, record S t₀ P σ l → Tendsto l atTop atTop) := by
  have hc := static_law S t₀ fixed
  obtain ⟨he,_,_,hp,_,hr⟩ := gravitational_energy S t₀ hc
  refine ⟨hc,?_,?_,he,?_,unbounded_spin S t₀ fixed⟩
  · intro s hs
    rw [← hp s hs]
    apply existsUnique_congr
    intro M
    exact and_congr_right (gyro_iff S t₀ fixed)
  · intro s hs hv
    apply records_exist S t₀ fixed
    rw [energy_eq,(S t₀).data.total_visible hs,← (S t₀).sum_eq]
    exact hv
  intro M hm hy t
  have ht := (gyro_iff S t₀ fixed hm).mp hy t
  obtain ⟨_,hM,_,h⟩ := hr t M ht
  exact ⟨ht,hM,h⟩

end Radial.EinsteinInput

end SymmetryOrder

end
