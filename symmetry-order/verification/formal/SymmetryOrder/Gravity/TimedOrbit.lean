import SymmetryOrder.Gravity.SpinLimit

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial.EinsteinInput

/-!
# Realizing the sampling times as the coordinate time of a massive probe

This refinement is separate from the energy inference. The origin of time
is free. Normalization uses a regular central clock, not a clock at infinity.
The field equation implies the lapse equality used to solve dt/dτ = γ/N.
-/

open Real Frame Frame.Axis
variable {G : ℝ} (S : ℝ → EinsteinInput G) (t₀ : ℝ)

def lapse (t : ℝ) := (S t).g.N (S t).t

structure Central : Prop where
  unit : ∀ t, lapse S t 0 = 1
  regular : ∀ t, ContinuousWithinAt (lapse S t) (Ici 0) 0

def timed (P : Apparatus G) (start x l : ℝ) : Prop :=
  ∃ (d : Turn) (σ : ℝ → ℝ), σ 0 = start ∧ StrictMono σ ∧
    (∀ τ, HasDerivAt σ (d.γ / lapse S (σ τ) x) τ) ∧
    d.Valid (fun τ => (S (σ τ)).atEquator x) ((S t₀).g.r x) ∧
    l = d.reading P ((S t₀).g.r x)

theorem logarithmic_rate (t : ℝ) {x : ℝ} (hx : 0 < x) :
    HasDerivAt (fun y => log (lapse S t y)) ((S t).data.J ((S t).data.x x)).a x := by
  have h := (S t).regular x hx
  apply (h.radialN.hasDerivAt.log h.clock.ne').congr_deriv
  have eq := (S t).local_eq hx
  have e := congrArg Jet.a eq
  simpa only [localFrame,MetricChart.jet,MetricChart.acc,MetricChart.p,(S t).proper,
    div_one] using e.symm

variable (hc : Central S)
variable (fixed : ∀ t x, 0 < x → (S t).g.r x^2 = (S t₀).g.r x^2)
include fixed
include hc

theorem center_time (t : ℝ) {x : ℝ} (hx : 0 ≤ x) :
    lapse S t x = lapse S t₀ x := by
  have hf : Operational.fixedSpace (fun t => (S t).data) t₀ := by
    intro t y hy
    rw [(S t).r_eq hy,(S t₀).r_eq hy]
    exact fixed t y hy
  refine Operational.lapse_fixed _ _ hf (lapse S) hc.unit ?_ ?_
    (fun u _ hu => logarithmic_rate S u hu) t hx
  · intro u y hy
    rcases hy.eq_or_lt with h|h
    · rw [← h,hc.unit];exact one_pos
    exact ((S u).regular y h).clock
  intro u y hy
  rcases (show 0 ≤ y from hy).eq_or_lt with h|h
  · rw [← h]
    exact hc.regular u
  exact ((S u).regular y h).radialN.continuousAt.continuousWithinAt

theorem timed_iff (P : Apparatus G) (start : ℝ) (u : ℝ → ℝ) {x l : ℝ} (hx : 0 < x) :
    timed S t₀ P start x l ↔ flight S t₀ P u x l := by
  have eq (t w : ℝ) : ((S t).atEquator x).connection = ((S w).atEquator x).connection :=
    (connection_fixed S t₀ fixed t hx).trans (connection_fixed S t₀ fixed w hx).symm
  constructor
  · rintro ⟨d,σ,_,_,_,h,he⟩
    exact ⟨d,d.transfer h (fun τ => eq (σ τ) (u τ)),he⟩
  rintro ⟨d,h,he⟩
  let k := d.γ / lapse S t₀ x
  have hk : 0 < k := div_pos h.future ((S t₀).regular x hx).clock
  let σ := fun τ => k*τ + start
  refine ⟨d,σ,by simp [σ],?_,?_,d.transfer h (fun τ => eq (u τ) (σ τ)),he⟩
  · intro a b hab
    exact add_lt_add_right (mul_lt_mul_of_pos_left hab hk) _
  intro τ
  rw [center_time S t₀ hc fixed (σ τ) hx.le]
  simpa only [mul_one] using ((hasDerivAt_id' τ).const_mul k).add_const start

/-- Every record can be collected by a future-directed massive probe,
starting at any specified coordinate time. -/
theorem timed_record (P : Apparatus G) (start : ℝ → ℝ) (u : ℝ → ℝ → ℝ) (l : ℝ → ℝ) :
    (∀ᶠ x in atTop, timed S t₀ P (start x) x (l x)) ↔ record S t₀ P u l :=
  eventually_congr ((eventually_gt_atTop (0:ℝ)).mono fun x hx =>
    timed_iff S t₀ hc fixed P (start x) (u x) hx)

/-- Clock realization does not change the reading criterion. -/
theorem timed_limit (start : ℝ → ℝ) (s : ℝ) (hs : 0 < s) :
    let test := fun M : ℝ =>
      (∃ (P : Apparatus G) (l : ℝ → ℝ), ∀ᶠ x in atTop, timed S t₀ P (start x) x (l x)) ∧
      ∀ (P : Apparatus G) (l : ℝ → ℝ),
        (∀ᶠ x in atTop, timed S t₀ P (start x) x (l x)) → Tendsto l atTop (𝓝 M)
    ((∃! M : ℝ, 0 < M ∧ test M) ↔
      Cluster.tailBound (S t₀).sum ∧ (S t₀).sum s ≠ 0) ∧
    (∀ M, 0 < M → test M → ∀ t, (S t).energy = ENNReal.ofReal M ∧
      M = (S t).inertia.toReal - (S t).binding.toReal) ∧
    ((¬ Cluster.tailBound (S t₀).sum) → ∀ (P : Apparatus G),
      (∃ l : ℝ → ℝ, ∀ᶠ x in atTop, timed S t₀ P (start x) x (l x)) ∧
      ∀ l : ℝ → ℝ, (∀ᶠ x in atTop, timed S t₀ P (start x) x (l x)) →
        Tendsto l atTop atTop) := by
  intro test
  let u := fun _ _ : ℝ => t₀
  have e := fun P => timed_record S t₀ hc fixed P start
  have eq (M) : test M ↔ gyroReport S t₀ M := by
    constructor
    · rintro ⟨⟨P,l,h⟩,ha⟩
      exact ⟨⟨P,u,l,(e P u l).mp h⟩,fun Q v f hf => ha Q f ((e Q v f).mpr hf)⟩
    rintro ⟨⟨P,v,l,h⟩,ha⟩
    exact ⟨⟨P,l,(e P v l).mpr h⟩,fun Q f hf => ha Q u f ((e Q u f).mp hf)⟩
  obtain ⟨_,ht,_,_,hr,hi⟩ := gyroscope_energy S t₀ fixed
  refine ⟨?_,fun M hm he t => ?_,fun hn P => ?_⟩
  · simp_rw [eq]
    exact ht s hs
  · obtain ⟨_,hE,_,_,hb,_⟩ := hr M hm ((eq M).mp he) t
    exact ⟨hE,hb⟩
  obtain ⟨⟨f,hf⟩,ha⟩ := hi hn P u
  exact ⟨⟨f,(e P u f).mpr hf⟩,fun l hl => ha l ((e P u l).mp hl)⟩

end Radial.EinsteinInput

end SymmetryOrder

end
