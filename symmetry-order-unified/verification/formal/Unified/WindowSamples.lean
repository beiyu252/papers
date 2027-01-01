import Unified.DriftSamples
import Unified.WindowFlow

/-!
Only the equation and continuity are required between observations. The
observed level can be attained at times converging to a missing endpoint.
-/
noncomputable section
namespace Unified.Window

open Set Filter Topology Matrix SymmetryOrderLaw Contact
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I] {A B : ℝ → Mat I}
  {L M : Mat I →ₗ[ℝ] Mat I} {J S : Set ℝ} {s b c : ℝ}

theorem interior_samples (hc : J.OrdConnected) (hne : J.Nontrivial) :
    Accumulates (interior J) := by
  obtain ⟨u,hu,v,hv,lt⟩ := hne.exists_lt
  refine accumulation_mono
    (bounded_samples (isCompact_Icc.isBounded.subset Ioo_subset_Icc_self) (Ioo_infinite lt)) ?_
  exact (interior_Icc.symm.subset).trans (interior_mono (hc.out hu hv))

theorem interval_samples (hc : J.OrdConnected) (hne : J.Nontrivial) :
    Accumulates J := accumulation_mono (interior_samples hc hne) interior_subset

omit [DecidableEq I] in
theorem Solves.of_global (ode : Follows L A) (hc : J.OrdConnected) : Solves L A J :=
  ⟨hc,fun t _ => (ode t).continuousAt.continuousWithinAt,fun t _ => ode t⟩

theorem independent (ha : Follows L A) (hb : Follows M B)
    (e : EqOn A B S) (hs : Accumulates S) : A = B := by
  obtain ⟨a,h⟩ := hs
  have an : AnalyticOnNhd ℝ A univ := fun t _ => Observations.orbit_analytic ha t
  have bn : AnalyticOnNhd ℝ B univ := fun t _ => Observations.orbit_analytic hb t
  exact funext fun t => an.eqOn_of_preconnected_of_frequently_eq bn isPreconnected_univ
    (mem_univ a) (h.mono fun _ ht => e ht) (mem_univ t)

theorem Solves.drift (h : Solves L A J) (hj : b ∈ J) (hb : State (A b))
    (inc : S ⊆ J) (hs : Accumulates S) (hd : ∀ t ∈ S, Stationary L (A t)) :
    ∃! B, Follows L B ∧ EqOn A B J ∧ Rigid B := by
  obtain ⟨B,⟨d,e⟩,un⟩ := h.unique ⟨b,hj⟩
  obtain ⟨a,q⟩ := hs
  refine ⟨B,⟨d,e,drift_limit d (b := b) (a := a) ?_ ?_⟩,fun C z => un C ⟨z.1,z.2.1⟩⟩
  · rw [← e hj]
    exact hb
  · exact q.mono fun t ht => by rw [← e (inc ht)]; exact hd t ht

variable [Nonempty I]

theorem Solves.from_samples (h : Solves L A J) (inc : S ⊆ J)
    (hs : Accumulates S) (he : ∀ t ∈ S, Reading (A t) c) :
    ∃! B, Follows L B ∧ EqOn A B J ∧ (∀ t, Reading (B t) c) ∧ Rigid B := by
  obtain ⟨a,q⟩ := hs
  obtain ⟨t,ht⟩ := q.exists
  obtain ⟨B,⟨d,e⟩,un⟩ := h.unique ⟨t,inc ht⟩
  refine ⟨B,⟨d,e,at_limit d (a := a) ?_⟩,fun C z => un C ⟨z.1,z.2.1⟩⟩
  exact q.mono fun u hu => by rw [← e (inc hu)]; exact he u hu

theorem Solves.bounded (h : Solves L A J) (inc : S ⊆ J)
    (hs : Bornology.IsBounded S) (hi : S.Infinite) (he : ∀ t ∈ S, Reading (A t) c) :
    ∃! B, Follows L B ∧ EqOn A B J ∧ (∀ t, Reading (B t) c) ∧ Rigid B :=
  h.from_samples inc (bounded_samples hs hi) he

theorem Solves.constant (h : Solves L A J) (hne : J.Nontrivial)
    (he : ∀ t ∈ interior J, Reading (A t) c) :
    ∃! B, Follows L B ∧ EqOn A B J ∧ (∀ t, Reading (B t) c) ∧ Rigid B :=
  h.from_samples interior_subset (interior_samples h.interval hne) he

end Unified.Window
