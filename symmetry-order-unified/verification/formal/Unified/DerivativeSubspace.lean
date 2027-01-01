import Unified.MovingIntegral

/-! A finite factorization of A(t+h) need not be differentiable
a priori. First integrate its shift coordinates, then use closedness. -/
noncomputable section
namespace Unified.Realization

open Set Filter Topology Module MeasureTheory
open scoped Interval

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {A : ℝ → E} {U H J : Set ℝ} {a b t : ℝ}

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V] [FiniteDimensional ℝ V]
  {p : ℝ → V →ₗ[ℝ] E} {q : ℝ → V}

def good (p : ℝ → V →ₗ[ℝ] E) (U : Set ℝ) : Submodule ℝ V where
  carrier := {y | ∃ z, ∀ t ∈ U, HasDerivAt (fun s => p s y) (p t z) t}
  zero_mem' := ⟨0,fun t _ => by simp only [map_zero]; exact hasDerivAt_const _ _⟩
  add_mem' := by
    rintro x y ⟨a,ha⟩ ⟨b,hb⟩
    exact ⟨a+b,fun t ht => by simpa only [map_add] using (ha t ht).add (hb t ht)⟩
  smul_mem' := by
    rintro c x ⟨a,ha⟩
    exact ⟨c • a,fun t ht => by simpa only [map_smul] using (ha t ht).const_smul c⟩

theorem averaged (oj : IsOpen J) (ou : IsOpen U) (ca : ContinuousOn A J)
    (inc : ∀ t ∈ U, ∀ h ∈ H, t+h ∈ J)
    (eq : ∀ t ∈ U, ∀ h ∈ H, p t (q h) = A (t+h))
    (cq : ContinuousOn q H) (sub : uIcc a b ⊆ H) :
    (∫ s in a..b, q s) ∈ good p U := by
  have i : IntervalIntegrable q volume a b := (cq.mono sub).intervalIntegrable
  refine ⟨q b - q a,fun t ht => ?_⟩
  rw [map_sub,eq t ht _ (sub right_mem_uIcc),eq t ht _ (sub left_mem_uIcc)]
  apply (window_derivative oj ca (fun x hx => inc t ht x (sub hx))).congr_of_eventuallyEq
  filter_upwards [ou.mem_nhds ht] with u hu
  change (p u).toContinuousLinearMap (∫ s in a..b, q s) = _
  rw [← (p u).toContinuousLinearMap.intervalIntegral_comp_comm i]
  exact intervalIntegral.integral_congr (fun s hs => eq u hu s (sub hs))

omit [FiniteDimensional ℝ E] in
theorem good_of_average (oh : IsOpen H) (ch : H.OrdConnected)
    (cq : ContinuousOn q H) (ha : a ∈ H)
    (h : ∀ b ∈ H, (∫ s in a..b, q s) ∈ good p U) :
    q a ∈ good p U := by
  have i : IntervalIntegrable q volume a a :=
    (cq.mono (ch.uIcc_subset ha ha)).intervalIntegrable
  have d := intervalIntegral.integral_hasDerivAt_right i
    (cq.stronglyMeasurableAtFilter oh _ ha) (cq.continuousAt (oh.mem_nhds ha))
  have e := hasDerivAt_iff_tendsto_slope_zero.mp d
  apply (good p U).closed_of_finiteDimensional.mem_of_tendsto e
  have ev : ∀ᶠ x in 𝓝[≠] (0:ℝ), a+x ∈ H :=
    (show ContinuousAt (fun x => a+x) 0 from (continuous_add_left a).continuousAt)
      |>.continuousWithinAt |>.eventually (oh.mem_nhds (by simpa using ha))
  exact ev.mono fun x hx => (good p U).smul_mem _ ((good p U).sub_mem (h _ hx) (h _ ha))

end Unified.Realization
