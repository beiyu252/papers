import SymmetryOrder.Gravity.EinsteinInput

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial.EinsteinInput

/-!
# From a metric chart to observer data

The actual proper-distance coordinate is recovered by integrating the
inverse slope from the center. Thus both the information integrals and
the physical calibration evaluate the supplied metric at the same point.
-/

open Real Frame Frame.Axis
variable {G : ℝ} (S : EinsteinInput G)

def frames (z : ℝ) := S.g.jet S.t (S.ξ z) (π/2)

theorem frame_eq {z : ℝ} (hz : 0 < z) :
    localFrame S.q (deriv S.q) S.frames z = S.g.jet S.t (S.ξ z) (π/2) := by
  obtain ⟨hx,he⟩ := S.index_spec hz
  have hr := radius_pos hz
  have hq := S.q_eq hx
  have hd := S.q_rate hx
  rw [he] at hq hd
  have ht : deriv S.g.q (S.ξ z) / S.g.L / S.g.r (S.ξ z) = 3*radius z*S.q z*deriv S.q z := by
    rw [hd,S.proper,S.position hz]
    field_simp
  rw [S.position hz] at ht
  simp only [localFrame,frames,MetricChart.jet,hq,ht,S.position hz]

def data : Data G where
  grav := S.grav
  q := S.q
  dq := deriv S.q
  J := S.frames
  ρ := S.ρ ∘ S.ξ
  center := S.flat
  metric := S.qcont
  change := S.dqcont
  smooth := fun _ hz => (S.qdiff _ hz).hasDerivAt
  increasing := S.increasing
  weak := S.weak
  matter := fun _ hz => S.matter _ (S.index_spec hz).1
  normal := by
    intro z hz
    have h := (S.index_spec hz).1
    rw [S.frame_eq hz,← MetricChart.einstein_eq (S.regular _ h)]
    exact S.normal _ h
  radial := by
    intro z hz
    have h := (S.index_spec hz).1
    rw [S.frame_eq hz,← MetricChart.einstein_eq (S.regular _ h)]
    exact S.radial _ h

theorem distance_eq {x : ℝ} (hx : 0 < x) : S.data.distance (S.g.r x) = x := by
  let f := S.data.distance ∘ S.g.r
  have hc : ContinuousOn f (Icc 0 x) :=
    S.data.distance_cont.comp_continuousOn (S.continuous.mono Icc_subset_Ici_self)
  have hd (u : ℝ) (hu : u ∈ Ioo 0 x) : HasDerivAt f 1 u := by
    apply ((S.data.distance_deriv _).comp _ (S.speed u hu.1)).congr_deriv
    rw [Data.stretch,max_eq_left (S.regular u hu.1).radius.le]
    exact inv_mul_cancel₀ (S.increasing _ (S.xpos hu.1)).ne'
  obtain ⟨u,_,hu⟩ := exists_hasDerivAt_eq_slope f (fun _ => 1) hx hc hd
  rw [sub_zero,eq_div_iff hx.ne',one_mul] at hu
  simpa only [f,Function.comp_apply,S.center,S.data.distance_zero,sub_zero] using hu.symm

theorem r_eq {x : ℝ} (hx : 0 < x) : S.data.r x = S.g.r x :=
  (congrArg S.data.chart.symm (S.distance_eq hx).symm).trans (S.data.chart.symm_apply_apply _)

theorem x_eq {x : ℝ} (hx : 0 < x) : S.data.x x = S.X x := by rw [Data.x,S.r_eq hx,X]

theorem local_eq {x : ℝ} (hx : 0 < x) :
    localFrame S.data.q S.data.dq S.data.J (S.data.x x) = S.g.jet S.t x (π/2) := by
  rw [S.x_eq hx]
  change localFrame S.q (deriv S.q) S.frames _ = _
  rw [S.frame_eq (S.xpos hx),S.index_left hx]

theorem equator_eq {x : ℝ} (hx : 0 < x) :
    S.data.equator x = S.g.jet S.t x (π/2) := by
  rw [Data.equator,S.local_eq hx]
  simp [MetricChart.jet,cos_pi_div_two]

end Radial.EinsteinInput

end SymmetryOrder

end
