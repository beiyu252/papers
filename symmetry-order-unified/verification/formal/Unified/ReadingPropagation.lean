import Unified.AnalyticStates

/-!
Analytic continuation of state validity and of an entropy profile together.
The splitting concerns an analytic Hermitian curve, not a curve already
known to be positive on the entire line.
-/
noncomputable section
namespace Unified.Contact

open Set Filter Topology Matrix SymmetryOrderLaw Splitting
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I] {A : ℝ → Mat I}
  {a : ℝ} {c : ℝ → ℝ} {f : I → ℝ → ℝ}

theorem fit_iff {t : ℝ} (h : (A t).IsHermitian) (ht : (A t).trace.re = 1)
    (p : ∀ n : ℕ, ∑ i, f i t ^ n = ∑ i, h.eigenvalues i ^ n) :
    Fit f (fun u => natural I (c u)) t ↔ Reading (A t) (c t) := by
  have e := all_statistics p (fun z => z * Real.log z)
  constructor
  · rintro ⟨nn,ent⟩
    have hs : State (A t) := by
      refine ⟨h.posSemidef_iff_eigenvalues_nonneg.mpr ?_,ht⟩
      intro i
      obtain ⟨j,hj⟩ := locate (fun n => (p n).symm) i
      change 0 ≤ h.eigenvalues i
      rw [hj]
      exact nn j
    exact (read_iff hs (c t)).mpr (e.symm.trans ent)
  · intro hr
    have hs := hr.choose
    refine ⟨fun i => ?_,e.trans ((read_iff hs _).mp hr)⟩
    obtain ⟨j,hj⟩ := locate p i
    rw [hj]
    exact hs.1.eigenvalues_nonneg j

theorem open_profile (ha : ∀ t, AnalyticAt ℝ A t) (hc : AnalyticAt ℝ c a)
    (he : ∃ᶠ t in 𝓝[≠] a, Reading (A t) (c t)) :
    ∀ᶠ t in 𝓝 a, Reading (A t) (c t) := by
  have hh := hermitian_global ha (he.mono fun _ h => h.choose.1.1)
  have ht := trace_global ha (he.mono fun _ h => h.choose.2)
  obtain ⟨g,hg,p⟩ := analytic_splitting (TimeContinuation.moments hh ha) a
  have link : ∀ᶠ t in 𝓝 a, Fit g (fun u => natural I (c u)) t ↔ Reading (A t) (c t) :=
    p.mono (fun t hp => fit_iff (hh t) (ht t) hp)
  have sample : ∃ᶠ t in 𝓝[≠] a, Fit g (fun u => natural I (c u)) t :=
    (he.and_eventually (link.filter_mono nhdsWithin_le_nhds)).mono fun _ h => h.2.mpr h.1
  exact (link.and (neighborhood hg (natural_analytic hc) sample)).mono fun _ h => h.1.mp h.2

theorem profile (ha : ∀ t, AnalyticAt ℝ A t) (hc : ∀ t, AnalyticAt ℝ c t)
    (he : ∃ᶠ t in 𝓝[≠] a, Reading (A t) (c t)) :
    ∀ t, Reading (A t) (c t) :=
  propagates (fun b => open_profile ha (hc b)) he

theorem level (ha : ∀ t, AnalyticAt ℝ A t) {r : ℝ}
    (he : ∃ᶠ t in 𝓝[≠] a, Reading (A t) r) :
    ∀ t, Reading (A t) r :=
  profile (c := fun _ => r) ha (fun _ => analyticAt_const) he

end Unified.Contact
