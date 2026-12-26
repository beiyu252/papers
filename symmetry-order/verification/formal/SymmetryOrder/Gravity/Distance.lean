import SymmetryOrder.Gravity.FiniteBall

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial.Data

/-!
# Recovering the proper-distance coordinate of (20)

The extension to negative r merely makes the inverse-function argument
global. All geometric conclusions below are on the original half-line.
-/

open Real
variable {G : ℝ} (D : Data G)

def stretch (r : ℝ) := (D.q ((max r 0)^3))⁻¹
def distance (r : ℝ) := ∫ y in (0:ℝ)..r, D.stretch y

lemma q_range {x : ℝ} (hx : 0 ≤ x) : 0 < D.q x ∧ D.q x ≤ 1 := by
  rcases hx.eq_or_lt with h|h
  · rw [← h,D.center]; exact ⟨one_pos,le_rfl⟩
  exact ⟨D.increasing _ h,(D.spatial.q_eq h).symm.le.trans (D.spatial.cluster.q_le h)⟩

lemma stretch_bounds (r : ℝ) : 1 ≤ D.stretch r ∧ D.stretch r ≤ 2 := by
  have h := pow_nonneg (le_max_right r (0:ℝ)) 3
  have hh := D.q_range h
  refine ⟨(one_le_inv₀ hh.1).mpr hh.2,?_⟩
  rcases h.eq_or_lt with h|h
  · rw [stretch,← h,D.center,inv_one]
    norm_num
  exact (inv_le_iff_one_le_mul₀ hh.1).mpr (by nlinarith [D.weak _ h,hh.1])

lemma stretch_continuous : Continuous D.stretch := by
  have h := D.metric.comp_continuous
    (show Continuous (fun r : ℝ => max r 0 ^ 3) by fun_prop)
    (fun r => pow_nonneg (le_max_right r 0) 3)
  exact h.inv₀ (fun r => (D.q_range (pow_nonneg (le_max_right r 0) 3)).1.ne')

lemma distance_zero : D.distance 0 = 0 := by simp [distance]

lemma distance_deriv (r : ℝ) : HasDerivAt D.distance (D.stretch r) r :=
  intervalIntegral.integral_hasDerivAt_right
    (D.stretch_continuous.intervalIntegrable _ _)
    (D.stretch_continuous.stronglyMeasurableAtFilter _ _)
    D.stretch_continuous.continuousAt

lemma distance_cont : Continuous D.distance :=
  continuous_iff_continuousAt.mpr fun r => (D.distance_deriv r).continuousAt

lemma distance_bounds {r s : ℝ} (h : r ≤ s) :
    s-r ≤ D.distance s-D.distance r ∧ D.distance s-D.distance r ≤ 2*(s-r) := by
  rcases h.eq_or_lt with h|h
  · simp [h]
  obtain ⟨u,_,hu⟩ := exists_hasDerivAt_eq_slope _ _ h D.distance_cont.continuousOn
    (fun u _ => D.distance_deriv u)
  have hb := D.stretch_bounds u
  rw [hu] at hb
  rw [le_div_iff₀ (sub_pos.mpr h),one_mul,div_le_iff₀ (sub_pos.mpr h)] at hb
  exact hb

theorem distance_surjective : Function.Surjective D.distance := by
  intro ξ
  have hh : ξ ∈ Icc (D.distance (-|ξ|)) (D.distance |ξ|) := by
    have hl := (D.distance_bounds (neg_nonpos.mpr (abs_nonneg ξ))).1
    have hr := (D.distance_bounds (abs_nonneg ξ)).1
    rw [D.distance_zero] at hl hr
    constructor <;> linarith [le_abs_self ξ,neg_le_abs ξ]
  obtain ⟨x,_,hx⟩ := intermediate_value_Icc (neg_le_self (abs_nonneg ξ))
    D.distance_cont.continuousOn hh
  exact ⟨x,hx⟩

def chart : ℝ ≃o ℝ :=
  StrictMono.orderIsoOfSurjective D.distance (strictMono_of_deriv_pos (fun x => by
    rw [(D.distance_deriv x).deriv]
    exact zero_lt_one.trans_le (D.stretch_bounds x).1)) D.distance_surjective

def r (ξ : ℝ) := D.chart.symm ξ
def x (ξ : ℝ) := D.r ξ ^ 3

lemma radius_center : D.r 0 = 0 := by
  unfold r
  exact (congrArg D.chart.symm D.distance_zero.symm).trans (D.chart.symm_apply_apply 0)

lemma r_pos {ξ : ℝ} (h : 0 < ξ) : 0 < D.r ξ :=
  D.radius_center ▸ D.chart.symm.strictMono h

lemma x_pos {ξ : ℝ} (h : 0 < ξ) : 0 < D.x ξ := pow_pos (D.r_pos h) 3

lemma x_infty : Tendsto D.x atTop atTop :=
  (tendsto_pow_atTop (by decide : 3 ≠ 0)).comp D.chart.symm.tendsto_atTop

lemma proper_deriv {ξ : ℝ} (h : 0 ≤ ξ) :
    HasDerivAt D.r (D.q (D.x ξ)) ξ := by
  have hr : 0 ≤ D.r ξ := D.radius_center ▸ D.chart.symm.monotone h
  have hs := (D.distance_deriv (D.r ξ)).of_local_left_inverse
    (show ContinuousAt D.r ξ from D.chart.symm.continuous.continuousAt)
    (zero_lt_one.trans_le (D.stretch_bounds _).1).ne'
    (Eventually.of_forall fun y => D.chart.apply_symm_apply y)
  rwa [stretch,max_eq_left hr,inv_inv] at hs

lemma x_deriv {ξ : ℝ} (h : 0 ≤ ξ) :
    HasDerivAt D.x (3*D.r ξ^2*D.q (D.x ξ)) ξ :=
  ((D.proper_deriv h).pow 3).congr_deriv (by norm_num)

theorem radial_second {ξ : ℝ} (h : 0 < ξ) :
    HasDerivAt (D.q ∘ D.x) (D.dq (D.x ξ)*(3*D.r ξ^2*D.q (D.x ξ))) ξ :=
  (D.smooth _ (D.x_pos h)).comp ξ (D.x_deriv h.le)

theorem coordinate :
    D.x '' Ioi 0 = Ioi 0 ∧ InjOn D.x (Ioi 0) := by
  constructor
  · ext y
    constructor
    · rintro ⟨ξ,hξ,rfl⟩; exact D.x_pos hξ
    · intro hy
      refine ⟨D.chart (radius y),?_,?_⟩
      · have h0 : D.chart 0 = 0 := D.distance_zero
        exact h0 ▸ D.chart.strictMono (radius_pos hy)
      · rw [x,r,D.chart.symm_apply_apply,radius_cube (show 0 < y from hy).le]
  · exact fun _ _ _ _ e => D.chart.symm.injective ((show Odd 3 from by decide).pow_injective e)

end Radial.Data

end SymmetryOrder

end
