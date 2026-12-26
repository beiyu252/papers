import SymmetryOrder.Gravity.SampledScales
import SymmetryOrder.Gravity.Units

noncomputable section

open Filter Set MeasureTheory Real
open scoped Topology ENNReal

namespace SymmetryOrder.Radial

/-!
# Physical size versus probe length

We compare measurements in the same units with the same G. A shift of
the scale axis is a hypothesis on two measured curves. It is neither
time conservation at fixed detector length nor a field equation for
a changing spatial metric.
-/

namespace EinsteinInput

variable {G a : ℝ} (A B : EinsteinInput G)

def similarTail (a : ℝ) : Prop :=
  ∀ᶠ s in atTop, A.sum (a*s) = B.sum s

theorem fixed_limit : Tendsto (estimate G A.sum) atTop (𝓝 A.energy) := by
  rw [A.energy_eq,A.sum_eq]
  exact A.data.theorem4.2.2.2.1

theorem profile_limit (ha : 0 < a) :
    Tendsto (estimate G (fun s => A.sum (a*s))) atTop
      (𝓝 (ENNReal.ofReal (1/a) * A.energy)) := by
  have ht : Tendsto (fun x : ℝ => a*x) atTop atTop := tendsto_id.const_mul_atTop ha
  have h := ENNReal.Tendsto.const_mul (A.fixed_limit.comp ht)
    (Or.inr (ENNReal.ofReal_ne_top (r := 1/a)))
  apply h.congr'
  filter_upwards with s
  change ENNReal.ofReal (1/a) * estimate G A.sum (a*s) = _
  have hx : ENNReal.ofReal (1/a*a) = ENNReal.ofReal (1/a)*ENNReal.ofReal a :=
    ENNReal.ofReal_mul (div_pos zero_lt_one ha).le
  rw [div_mul_cancel₀ _ ha.ne',ENNReal.ofReal_one] at hx
  simp only [estimate,ENNReal.ofReal_mul ha.le]
  rw [← one_mul (ENNReal.ofReal (calibration G) * (ENNReal.ofReal s * A.sum (a*s))),
    hx]
  ac_rfl

theorem energy_scales (ha : 0 < a) (h : A.similarTail B a) :
    A.energy = ENNReal.ofReal a * B.energy := by
  have ht : Tendsto (fun x : ℝ => a*x) atTop atTop := tendsto_id.const_mul_atTop ha
  have hb := ENNReal.Tendsto.const_mul B.fixed_limit
    (Or.inr (ENNReal.ofReal_ne_top (r := a)))
  apply tendsto_nhds_unique_of_eventuallyEq (A.fixed_limit.comp ht) hb
  filter_upwards [h] with s hs
  simp only [Function.comp_apply,estimate,hs,ENNReal.ofReal_mul ha.le]
  ac_rfl

theorem report_scales (ha : 0 < a) (h : A.similarTail B a) {M : ℝ}
    (hM : B.reports M) : A.reports (a*M) := by
  obtain ⟨hm,he⟩ := (B.station_value _).mp hM
  refine (A.station_value _).mpr ⟨mul_nonneg ha.le hm,?_⟩
  rw [A.energy_scales B ha h,he,ENNReal.ofReal_mul ha.le]

theorem scale_rigid (ha : 0 < a) (h : A.similarTail B a)
    (same : ∀ᶠ s in atTop, A.sum s = B.sum s)
    {M : ℝ} (hp : 0 < M) (hm : B.reports M) : a = 1 := by
  have h₁ : A.similarTail B 1 := by simpa only [similarTail,one_mul] using same
  have h₂ := (A.station_value _).mp (A.report_scales B ha h hm)
  have h₃ := (A.station_value _).mp (A.report_scales B zero_lt_one h₁ hm)
  have eq := (ENNReal.ofReal_eq_ofReal_iff h₂.1 h₃.1).mp (h₂.2.symm.trans h₃.2)
  exact mul_right_cancel₀ hp.ne' eq

/-- Signed comparison of the measured profiles at the same relative
probe length. No assumed form of the profile enters this definition. -/
def shapeGap (a b u : ℝ) :=
  u * ((A.sum (a*u)).toReal - (B.sum (b*u)).toReal)

theorem per_length {x : ℝ} (ha : 0 < a) (hx : A.reports x) :
    Tendsto (fun u => u * (A.sum (a*u)).toReal) atTop (𝓝 ((x/a) / calibration G)) := by
  obtain ⟨_,_,_,_,_,_,hl⟩ := A.data.measured_balance ((A.reports_iff _).mp hx)
  rw [← A.sum_eq] at hl
  change Tendsto (fun r => calibration G * (r * (A.sum r).toReal)) atTop (𝓝 x) at hl
  have ht : Tendsto (fun u : ℝ => a*u) atTop atTop := tendsto_id.const_mul_atTop ha
  have hc := calibration_pos A.grav
  apply (((hl.comp ht).div_const a).div_const (calibration G)).congr'
  filter_upwards with u
  simp only [Function.comp_apply]
  field_simp

/-- A necessary and sufficient tail test even for profiles that are
not copies of one another. A diverging sparse sequence is sufficient. -/
theorem proportional_iff {b x y : ℝ} (ha : 0 < a) (hb : 0 < b)
    (hx : A.reports x) (hy : B.reports y) {u : ℕ → ℝ} (hu : Tendsto u atTop atTop) :
    Tendsto (fun n => A.shapeGap B a b (u n)) atTop (𝓝 ((x/a-y/b) / calibration G)) ∧
    (x/a = y/b ↔ Tendsto (fun n => A.shapeGap B a b (u n)) atTop (𝓝 0)) := by
  have h : Tendsto (fun n => A.shapeGap B a b (u n)) atTop (𝓝 ((x/a-y/b) / calibration G)) := by
    rw [sub_div]
    apply (((A.per_length ha hx).sub (B.per_length hb hy)).comp hu).congr'
    filter_upwards with n
    simp only [Function.comp_apply,shapeGap,mul_sub]
  refine ⟨h,?_,?_⟩
  · intro he
    simpa only [he,sub_self,zero_div] using h
  · intro hz
    have hc := (calibration_pos A.grav).ne'
    exact sub_eq_zero.mp ((div_eq_zero_iff.mp (tendsto_nhds_unique h hz)).resolve_right hc)

end EinsteinInput

namespace Cluster

/-- Two preparations with a common dimensionless profile and fixed G.
This compares their full spectra and both logarithmic integrals. -/
theorem similar_clusters {a b G : ℝ} (C : Cluster 1)
    (ha : 0 < a) (hb : 0 < b) (hg : 0 < G) :
    let A := C.inUnits ha hg
    let B := C.inUnits hb hg
    (∀ s > 0, B.DS (b/a*s) = A.DS s ∧ B.DO (b/a*s) = A.DO s) ∧
    logIntegral B.DS = logIntegral A.DS ∧ logIntegral B.DO = logIntegral A.DO ∧
    B.energy = ENNReal.ofReal (b/a) * A.energy := by
  have hA := C.log_invariant ha hg
  have hB := C.log_invariant hb hg
  refine ⟨?_,hB.1.trans hA.1.symm,hB.2.trans hA.2.symm,?_⟩
  · intro s hs
    have h₁ := C.channels_scale ha hg (div_pos hs ha)
    have h₂ := C.channels_scale hb hg (div_pos hs ha)
    rw [mul_div_cancel₀ _ ha.ne'] at h₁
    rw [show b/a*s = b*(s/a) by ring]
    exact ⟨h₂.1.trans h₁.1.symm,h₂.2.trans h₁.2.symm⟩
  · rw [C.energy_scale hb hg,C.energy_scale ha hg,← mul_assoc,
      ← ENNReal.ofReal_mul (div_pos hb ha).le,show b/a*(a/G) = b/G by field_simp]

end Cluster

end SymmetryOrder.Radial

end
