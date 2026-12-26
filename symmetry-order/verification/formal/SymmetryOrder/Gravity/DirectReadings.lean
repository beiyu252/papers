import SymmetryOrder.Gravity.MeasuredMetric

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial.EinsteinInput

/-!
# Three independent measurements in the original chart

The definitions use the measured curvature, local stations and proper
matter density respectively, before translating any of them to r³.
-/

open Real Frame Frame.Axis
variable {G : ℝ} (S : EinsteinInput G)

def planes (x : ℝ) :=
  Spatial.plane (fun i j k l => S.g.curvature S.t x (π/2)
    (spaceAxis i) (spaceAxis j) (spaceAxis k) (spaceAxis l))

def volumeSum (f : ℝ → ℝ) : ℝ≥0∞ :=
  ∫⁻ x in Ioi (0:ℝ), ENNReal.ofReal (4*π*(S.g.r x)^2*f x)

def measure (X : ℝ → Spatial.M → ℝ) (s : ℝ) :=
  S.volumeSum (fun x => X s (S.planes x)/s^3)

def sum (s : ℝ) := S.measure Spatial.symmetric s + S.measure Spatial.ordered s

def boost (x γ v : ℝ) :=
  let R := S.g.curvature S.t x (π/2)
  γ^2 * (R azi time time azi + v*(R azi pol time azi + R azi time pol azi) +
    v^2*R azi pol pol azi)

def station (P : Apparatus G) (x l : ℝ) : Prop :=
  let J := S.g.jet S.t x (π/2)
  let R := S.g.curvature S.t x (π/2)
  (∃ γ v, 0 < γ ∧ v ≠ 0 ∧ γ^2*(1-v^2) = 1 ∧
    (∀ k, J.connection γ v (U γ v) k = 0) ∧
    l = P.F (S.g.r x) ((J.coupling γ v/(γ*v/S.g.r x))^2)) ∨
  (∃ γ v, 0 < γ ∧ v ≠ 0 ∧ γ^2*(1-v^2) = 1 ∧
    l = S.g.r x^3 * Frame.infer (R azi time time azi) (S.boost x γ v)
      (S.boost x γ (-v)) γ v / (2*G))

def reports (M : ℝ) : Prop :=
  ∀ (P : Apparatus G) (l : ℝ → ℝ), (∀ᶠ x in atTop, S.station P x (l x)) →
    Tendsto l atTop (𝓝 M)

def energy := S.volumeSum (fun x => deriv S.g.r x * S.ρ x)
def inertia := S.volumeSum S.ρ
def binding := S.volumeSum (fun x => (1 - deriv S.g.r x)*S.ρ x)

theorem integral_eq {f d : ℝ → ℝ} (hf : ∀ x > 0, f x = d (S.data.x x)) :
    S.volumeSum f = S.data.sphereIntegral d := by
  apply lintegral_congr_ae
  filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
  rw [hf x hx,S.r_eq hx]

theorem measure_eq (X : ℝ → Spatial.M → ℝ) (s : ℝ) :
    S.measure X s = S.data.angularRecord X s := by
  apply S.integral_eq
  intro x hx
  simp only [S.local_eq hx,planes,JetPlanes,MetricChart.curvature_eq (S.regular x hx)]

theorem sum_eq : S.sum = S.data.totalRecord := by
  funext s
  rw [sum,S.measure_eq,S.measure_eq,Data.totalRecord]

theorem station_iff (P : Apparatus G) {x : ℝ} (hx : 0 < x) (l : ℝ) :
    S.station P x l ↔ S.data.station P x l := by
  simp only [station,Data.station,boost,Data.relativeTide,Data.boost,S.r_eq hx,
    S.equator_eq hx,MetricChart.curvature_eq (S.regular x hx)]

theorem reports_iff (M : ℝ) : S.reports M ↔ S.data.reports M := by
  have he (P : Apparatus G) (l : ℝ → ℝ) :
      (∀ᶠ x in atTop, S.station P x (l x)) ↔
      (∀ᶠ x in atTop, S.data.station P x (l x)) :=
    eventually_congr ((eventually_gt_atTop (0:ℝ)).mono fun x hx => S.station_iff P hx (l x))
  simp only [reports,Data.reports,he]

theorem density_eq {x : ℝ} (hx : 0 < x) : S.data.ρ (S.data.x x) = S.ρ x := by
  change S.ρ (S.ξ (S.data.x x)) = _
  rw [S.x_eq hx,S.index_left hx]

theorem derivative_eq {x : ℝ} (hx : 0 < x) : S.data.q (S.data.x x) = deriv S.g.r x := by
  rw [S.x_eq hx,(S.speed x hx).deriv]
  rfl

theorem energy_eq : S.energy = S.data.energy :=
  S.integral_eq (fun _ hx => by rw [S.derivative_eq hx,S.density_eq hx])

theorem inertia_eq : S.inertia = S.data.inertia :=
  S.integral_eq (fun _ hx => (S.density_eq hx).symm)

theorem binding_eq : S.binding = S.data.correction :=
  S.integral_eq (fun _ hx => by rw [S.derivative_eq hx,S.density_eq hx])

end Radial.EinsteinInput

end SymmetryOrder

end
