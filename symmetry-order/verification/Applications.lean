import SymmetryOrder

open Filter Real SymmetryOrder SymmetryOrder.Radial
open scoped Topology ENNReal

set_option autoImplicit false

/-!
# Applying the public results

Run from the formal directory with
  lake env lean -DwarningAsError=true ../Applications.lean
This file imports the completed library as a reader would. These application
tests are separate from the library module and declaration counts.
-/

namespace ApplicationCheck

variable {G : ℝ} {T : Type*} (S : T → EinsteinInput G) (t₀ : T)
open EinsteinInput

/-- Instantiate the hypotheses using only fixed spatial lengths,
a bounded scaled tail and one nonzero observation. -/
theorem fixed_report (s₀ : ℝ) (hs : 0 < s₀)
    (fixed : ∀ t x, 0 < x → (S t).g.r x ^ 2 = (S t₀).g.r x ^ 2)
    (bounded : Cluster.tailBound (S t₀).sum)
    (visible : (S t₀).sum s₀ ≠ 0) :
    ∃! M : ℝ, 0 < M ∧ ∀ t,
        (S t).reports M ∧ (S t).energy = ENNReal.ofReal M ∧
        (S t).inertia ≠ ∞ ∧ (S t).binding ≠ ∞ ∧
        M = (S t).inertia.toReal - (S t).binding.toReal ∧
        Tendsto (fun s => (3/(2*√2*π^2*G))*(s*((S t).sum s).toReal)) atTop (𝓝 M) := by
  have law := static_law S t₀ fixed
  obtain ⟨_,_,_,pos,_,account⟩ := gravitational_energy S t₀ law
  obtain ⟨M,⟨hpos,reported⟩,single⟩ := (pos s₀ hs).mpr ⟨bounded,visible⟩
  refine ⟨M,⟨hpos,?_⟩,?_⟩
  · intro t
    obtain ⟨_,he,_,hi,hb,hm,hl⟩ := account t M (reported t)
    exact ⟨reported t,he,hi,hb,hm,hl⟩
  · rintro x ⟨hx,rx⟩
    exact single x ⟨hx,fun t => (rx t).1⟩

/-- Independently test both directions of the sparse criterion. -/
theorem equal_iff_gap (A B : EinsteinInput G) (a b : ℝ) (ha : A.reports a) (hb : B.reports b)
    {s : ℕ → ℝ} (hs : Tendsto s atTop atTop) :
    a = b ↔ Tendsto (A.gap B s) atTop (𝓝 0) := by
  obtain ⟨hh,hl⟩ := A.exact_gap B ha hb hs
  constructor
  · intro h
    simpa only [h,sub_self,abs_zero,zero_div,ENNReal.ofReal_zero] using hl
  · intro h
    have he := A.sample_agreement B hs h hh
    obtain ⟨ha0,ea⟩ := (A.station_value _).mp ha
    obtain ⟨hb0,eb⟩ := (B.station_value _).mp hb
    exact (ENNReal.ofReal_eq_ofReal_iff ha0 hb0).mp (ea.symm.trans (he.trans eb))

/-- A uniform bound on the unscaled signal cannot replace the tail bound
in the first test, even with positive density and fixed spatial geometry.
This uses the same type of metric input and the same reporting predicate. -/
theorem no_uniform_rule (hg : 0 < G) :
    ¬ (∀ F : ℝ → EinsteinInput G,
        (∀ t x, 0 < x → (F t).g.r x ^ 2 = (F 0).g.r x ^ 2) →
        conserved F 0 →
        (∀ t x, 0 < x → 0 < (F t).ρ x) →
        (∃ B : ℝ≥0∞, B < ∞ ∧ ∀ t s, 0 < s → (F t).sum s ≤ B) →
        ∃ M : ℝ, ∀ t, (F t).reports M) := by
  intro every
  have hu : (0 : ℝ) < 1 := by norm_num
  let A := (LogStar.centralProfile hu hg).clock
  obtain ⟨_,hc,hp,hb,_,hn⟩ := LogStar.infinite_metric hu hg
  obtain ⟨M,hM⟩ := every A.sample (fun _ _ _ => rfl) hc hp hb
  exact (hn 0).2.2 ⟨M,hM 0⟩

#print axioms fixed_report
#print axioms equal_iff_gap
#print axioms no_uniform_rule
end ApplicationCheck
