import SymmetryOrder.Prediction.Calibration
import SymmetryOrder.Gravity.GravitationalEnergy
import SymmetryOrder.Gravity.WorldReadings

noncomputable section

open Real Filter Set MeasureTheory
open scoped Topology ENNReal

namespace SymmetryOrder.Radial.EinsteinInput

open Frame Prediction Prediction.Analyzer

/-!
# A calibrated route from the two optimal prediction gains to binding energy

The four-outcome experiment is set by a local area and two dimensionless
curvature responses, not by a mass. Its noise correction must be made
before spatial integration. Equality of conserved sums suffices. A
separate theorem proves interchangeability from spatial rigidity.
-/

variable {G : ℝ} (A : EinsteinInput G)

def powerAt (X : ℝ → Spatial.M → ℝ) (s x : ℝ) :=
  4*π*(A.g.r x)^2/s^2 * X s (A.planes x)

def analyzer (s x : ℝ) :=
  meter (A.powerAt Spatial.symmetric s x) (A.powerAt Spatial.ordered s x)

def experiment (s x : ℝ) := info (A.analyzer s x)

theorem intrinsic {x : ℝ} (hx : 0 < x) :
    A.planes x = JetPlanes (A.g.jet A.t x (π/2)) := by
  simp only [planes,JetPlanes,MetricChart.curvature_eq (A.regular x hx)]

theorem powers {x : ℝ} (hx : 0 < x) (s : ℝ) :
    0 ≤ A.powerAt Spatial.symmetric s x ∧ 0 ≤ A.powerAt Spatial.ordered s x := by
  rw [powerAt,powerAt,A.intrinsic hx,(angular_pair _ _).1,(angular_pair _ _).2]
  exact ⟨mul_nonneg (by positivity) (phi_nonneg _),mul_nonneg (by positivity) (phi_nonneg _)⟩

theorem decode_local {x s : ℝ} (hx : 0 < x) (hs : 0 < s) :
    0 ≤ A.experiment s x ∧ A.experiment s x < 1/2 ∧
    decode (A.experiment s x)/s =
      4*π*(A.g.r x)^2*(Spatial.sq (Spatial.response s (A.planes x))/s^3) := by
  obtain ⟨h₁,h₂⟩ := A.powers hx s
  obtain ⟨h₃,h₄,e⟩ := Prediction.Analyzer.calibration h₁ h₂
  refine ⟨h₃,h₄,?_⟩
  rw [experiment,analyzer,e,powerAt,powerAt,← Spatial.signal_total]
  field_simp

def accumulated (s : ℝ) :=
  ∫⁻ x in Ioi (0:ℝ), ENNReal.ofReal (decode (A.experiment s x)/s)

theorem accumulate {s : ℝ} (hs : 0 < s) : A.accumulated s = A.sum s := by
  rw [A.sum_eq,← A.data.norm_eq_sum hs,Data.signalNorm,← A.measure_eq]
  apply lintegral_congr_ae
  filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
  rw [(A.decode_local hx hs).2.2]

theorem same_planes (B : EinsteinInput G)
    (h : ∀ x > 0, A.g.r x^2 = B.g.r x^2) {x : ℝ} (hx : 0 < x) :
    A.planes x = B.planes x := by
  have he : A.g.r =ᶠ[𝓝 x] B.g.r := by
    filter_upwards [lt_mem_nhds hx] with y hy
    exact (sq_eq_sq₀ (A.regular y hy).radius.le (B.regular y hy).radius.le).mp (h _ hy)
  have hq : A.g.q =ᶠ[𝓝 x] B.g.q := by
    filter_upwards [he.deriv] with y hy
    rw [MetricChart.q,MetricChart.q,hy,A.proper,B.proper]
  rw [A.intrinsic hx,B.intrinsic hx,planes_eq,planes_eq]
  simp only [Jet.kt,Jet.kr,MetricChart.jet,A.proper,B.proper,he.self_of_nhds,hq.self_of_nhds,
    hq.deriv_eq]

variable {T : Type*} (S : T → EinsteinInput G) (t₀ : T)

def sameTrials := ∀ t s x, 0 < s → 0 < x →
  ((S t).analyzer s x).comparable ((S t₀).analyzer s x)

def sameTotals := ∀ t s x, 0 < s → 0 < x →
  (S t).experiment s x = (S t₀).experiment s x

theorem fixed_trials (h : ∀ t x, 0 < x → (S t).g.r x^2 = (S t₀).g.r x^2) :
    sameTrials S t₀ := by
  intro t s x _ hx
  rw [analyzer,analyzer,powerAt,powerAt,powerAt,powerAt,h t x hx,
    (S t).same_planes (S t₀) (h t) hx]
  exact Trial.identical _

theorem predict (h : sameTrials S t₀) : sameTotals S t₀ := by
  intro t s x hs hx
  exact Trial.match_sum (h t s x hs hx) fixed fixed

theorem sum_of_information (h : sameTotals S t₀) : conserved S t₀ := by
  intro t s hs
  rw [← (S t).accumulate hs,← (S t₀).accumulate hs]
  apply lintegral_congr_ae
  filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
  rw [h t s x hs hx]

def conclusion : Prop :=
  (∀ t, (S t).energy = (S t₀).energy ∧
    (S t₀).energy + (S t).binding = (S t).inertia ∧
    Tendsto (estimate G (S t).accumulated) atTop (𝓝 (S t₀).energy)) ∧
  ((∃! M : ℝ, ∀ t, (S t).reports M) ↔ Cluster.tailBound (S t₀).sum) ∧
  (∀ s > 0, (∃! M : ℝ, 0 < M ∧ ∀ t, (S t).reports M) ↔
    Cluster.tailBound (S t₀).sum ∧ (S t₀).accumulated s ≠ 0) ∧
  ∀ t M, (S t).reports M →
    M = (S t).inertia.toReal - (S t).binding.toReal

theorem information_energy (h : sameTotals S t₀) : conclusion S t₀ := by
  obtain ⟨he,_,hf,hp,_,hb⟩ := gravitational_energy S t₀ (sum_of_information S t₀ h)
  refine ⟨?_,hf,?_,fun t M hm => (hb t M hm).2.2.2.2.2.1⟩
  · intro t
    obtain ⟨e,d,l⟩ := he t
    refine ⟨e,d,l.congr' ?_⟩
    filter_upwards [eventually_gt_atTop (0:ℝ)] with s hs
    simp only [estimate,(S t).accumulate hs]
  · intro s hs
    rw [(S t₀).accumulate hs]
    exact hp s hs

/-- The end-to-end theorem starts with the spatial metric alone in
the indicated Einstein class. The proof passes through the two optima. -/
theorem fixed_prediction (h : ∀ t x, 0 < x → (S t).g.r x^2 = (S t₀).g.r x^2) :
    sameTotals S t₀ ∧ conclusion S t₀ := by
  have hp := predict S t₀ (fixed_trials S t₀ h)
  exact ⟨hp,information_energy S t₀ hp⟩

end SymmetryOrder.Radial.EinsteinInput
