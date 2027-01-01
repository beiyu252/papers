import Unified.FlatSamples
import Unified.WindowSamples

/-! Recover exact readings from a varying error tolerance, including
at singular accumulation points. The reference can be analytic. -/
noncomputable section
namespace Unified.Tolerance

open Set Filter Topology Matrix SymmetryOrderLaw Contact
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]
  {L : Mat I →ₗ[ℝ] Mat I} {A : ℝ → Mat I}
  {a c : ℝ} {f g ε : ℝ → ℝ} {J S : Set ℝ}


open Splitting Window

theorem exact_hits (ha : ∀ t, AnalyticAt ℝ A t) (hf : AnalyticAt ℝ f a)
    (s : SmallAt S ε a) (r : ∀ t ∈ S, Close (A t) (f t) (ε t)) :
    ∃ᶠ t in 𝓝[≠] a, Reading (A t) (f t) := by
  have hh := hermitian_global ha (s.accumulates.mono (fun t ht => (r t ht).choose.1.1))
  obtain ⟨u,hu,p⟩ := analytic_splitting (TimeContinuation.moments hh ha) a
  have ps := p.filter_mono (nhdsWithin_le_nhds (s := {a}ᶜ))
  have e : ∀ᶠ t in 𝓝[≠] a, ∑ i, u i t * Real.log (u i t) =
      ∑ i, (hh t).eigenvalues i * Real.log ((hh t).eigenvalues i) :=
    ps.mono fun _ ht => all_statistics ht (fun z => z * Real.log z)
  have w := flat_sum hu (natural_analytic (I := I) hf) (by
    intro n
    apply ((s n).and_eventually e).mono
    rintro t ⟨⟨ht,et⟩,pt⟩
    change |natural I (f t) - ∑ i, u i t * Real.log (u i t)| ≤ _
    rw [pt]
    exact (close_natural (r t ht) (r t ht).choose).trans et)
  apply (s.accumulates.and_eventually (w.and e)).mono
  rintro t ⟨ht,wt,et⟩
  exact (read_iff (r t ht).choose _).mpr (et.symm.trans wt)

theorem exact_profile (ha : ∀ t, AnalyticAt ℝ A t) (hf : ∀ t, AnalyticAt ℝ f t)
    (s : SmallAt S ε a) (r : ∀ t ∈ S, Close (A t) (f t) (ε t)) :
    ∀ t, Reading (A t) (f t) :=
  Contact.profile ha hf (exact_hits ha (hf a) s r)

variable [Nonempty I]

theorem exact_orbit (d : Follows L A) (s : SmallAt S ε a)
    (r : ∀ t ∈ S, Close (A t) c (ε t)) : (∀ t, Reading (A t) c) ∧ Rigid A :=
  at_limit d (a := a) (exact_hits (f := fun _ => c)
    (Observations.orbit_analytic d) analyticAt_const s r)

theorem exact_window (d : Solves L A J) (inc : S ⊆ J) (s : SmallAt S ε a)
    (r : ∀ t ∈ S, Close (A t) c (ε t)) :
    ∃! B, Follows L B ∧ EqOn A B J ∧ (∀ t, Reading (B t) c) ∧ Rigid B := by
  obtain ⟨b,hb⟩ := s.accumulates.exists
  obtain ⟨B,⟨o,e⟩,un⟩ := d.unique ⟨b,inc hb⟩
  refine ⟨B,⟨o,e,exact_orbit o s ?_⟩,fun C h => un C ⟨h.1,h.2.1⟩⟩
  intro t ht
  rw [← e (inc ht)]
  exact r t ht

end Unified.Tolerance
