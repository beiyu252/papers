import SymmetryOrder.Gravity.CentralClock

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial.Data.Clock

/-!
# Realizing a radial data set as a metric chart with its own lapse

The two Einstein components used by the mass proof are checked again,
this time using actual derivatives of the chart metric. The resulting
data need not have the same auxiliary time components. Spatial
measurements, the density, and the physical energy are unchanged.
-/

open Real Frame Frame.Axis
variable {G : ℝ} {D : Data G} (A : D.Clock)

def chart : MetricChart := ⟨1,one_pos,fun _ => A.N,D.r⟩

theorem q_at {x : ℝ} (h : 0 < x) : A.chart.q x = D.q (D.x x) := by
  change deriv D.r x / 1 = _
  rw [(D.proper_deriv h.le).deriv,div_one]

theorem p_at (t : ℝ) {x : ℝ} (h : 0 < x) :
    A.chart.p t x = A.N x*D.accelRate x := by
  change deriv A.N x / 1 = _
  rw [(A.derivative x h).deriv,div_one]

theorem q_deriv {x : ℝ} (h : 0 < x) : HasDerivAt A.chart.q
    (D.dq (D.x x) * (3 * D.r x^2 * D.q (D.x x))) x :=
  (D.radial_second h).congr_of_eventuallyEq ((lt_mem_nhds h).mono fun _ hu => A.q_at hu)

theorem regular (t : ℝ) {x : ℝ} (h : 0 < x) : A.chart.Regular t x (π/2) := by
  have hn := (A.derivative x h).differentiableAt
  refine ⟨A.positive x,D.r_pos h,by norm_num,differentiableAt_const _,
    differentiableAt_const (A.chart.acc 0 x),hn,?_,(D.proper_deriv h.le).differentiableAt,
    (A.q_deriv h).differentiableAt⟩
  exact (hn.mul (D.accel_diff h)).congr_of_eventuallyEq
    ((lt_mem_nhds h).mono fun _ hu => A.p_at t hu)

theorem components (t : ℝ) {x : ℝ} (h : 0 < x) :
    let J := A.chart.jet t x (π/2)
    let K := localFrame D.q D.dq D.J (D.x x)
    J.kt = K.kt ∧ J.kr = K.kr ∧ J.a = K.a ∧ J.h = K.h := by
  have hr := D.r_pos h
  have hR : radius (D.x x) = D.r x := radius_of_cube hr.le
  have hq := A.q_at h
  have ha : A.chart.acc t x = (D.J (D.x x)).a := by
    rw [MetricChart.acc,A.p_at t h,D.acceleration_eq (D.x_pos h),hR]
    exact mul_div_cancel_left₀ _ (A.positive x).ne'
  simp only [MetricChart.jet,Jet.kt,Jet.kr,ha,hq,(A.q_deriv h).deriv,localFrame,hR]
  change _ ∧ -(D.dq (D.x x) * (3*D.r x^2*D.q (D.x x))/1/D.r x) = _ ∧ _
  exact ⟨rfl,by field_simp,trivial,rfl⟩

theorem metric_equations (t : ℝ) {x : ℝ} (h : 0 < x) :
    A.chart.einstein t x (π/2) time time = 8*π*G*D.ρ (D.x x) ∧
    A.chart.einstein t x (π/2) ray ray = 0 := by
  obtain ⟨ht,hr,ha,hq⟩ := A.components t h
  have hn := D.normal _ (D.x_pos h)
  have hp := D.radial _ (D.x_pos h)
  simp only [MetricChart.einstein_eq (A.regular t h),Jet.einstein,ht,hr,ha,hq] at hn hp ⊢
  exact ⟨hn,hp⟩

def sample (t : ℝ) : EinsteinInput G where
  grav := D.grav
  g := A.chart
  t := t
  proper := rfl
  center := D.radius_center
  continuous := D.chart.symm.continuous.continuousOn
  regular := fun _ hx => A.regular t hx
  q := D.q
  flat := D.center
  qcont := D.metric
  dqcont := D.change.congr (fun x hx => (D.smooth x hx).deriv)
  qdiff := fun _ hx => (D.smooth _ hx).differentiableAt
  speed := fun _ hx => D.proper_deriv hx.le
  increasing := D.increasing
  weak := D.weak
  ρ := D.ρ ∘ D.x
  matter := fun _ hx => D.matter _ (D.x_pos hx)
  normal := fun _ hx => (A.metric_equations t hx).1
  radial := fun _ hx => (A.metric_equations t hx).2

theorem sum_eq (t : ℝ) : (A.sample t).sum = D.totalRecord := by
  rw [EinsteinInput.sum_eq,record_eq,record_eq]
  exact static_reading _ (fun _ _ => rfl)

theorem energy_eq (t : ℝ) : (A.sample t).energy = D.energy := by
  rw [EinsteinInput.energy_eq,Data.energy_eq,Data.energy_eq]
  exact same_energy _ (Filter.EventuallyEq.of_eq (static_reading _ (fun _ _ => rfl)))

theorem reports_eq (t M : ℝ) : (A.sample t).reports M ↔ D.reports M := by
  rw [EinsteinInput.reports_iff,Data.reports_iff,Data.reports_iff,
    ← EinsteinInput.energy_eq,A.energy_eq]

theorem fixed : EinsteinInput.conserved A.sample 0 :=
  EinsteinInput.static_law _ _ (fun _ _ _ => rfl)

theorem binding_eq (t : ℝ) : (A.sample t).binding = D.correction := by
  apply lintegral_congr_ae
  filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
  change ENNReal.ofReal (4*π*(D.r x)^2*((1-deriv D.r x)*D.ρ (D.x x))) = _
  rw [(D.proper_deriv (show 0 < x from hx).le).deriv]

end Radial.Data.Clock

end SymmetryOrder

end
