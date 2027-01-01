import Unified.LocalRealization

/-! One finite-rank patch suffices on an analytic interval.
With only continuity, finite rank can be assumed locally at each
interior point. The sizes and representations need not be uniform. -/
noncomputable section
namespace Unified.Realization

open Set Filter Topology Module MeasureTheory
open scoped Interval

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {A : ℝ → E} {U H J : Set ℝ} {a b t : ℝ}

open SymmetryOrderLaw Contact
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] {B C : ℝ → Mat I} {l r c d : ℝ}

theorem dense_in (hj : J.OrdConnected) (ne : J.Nontrivial) :
    J ⊆ closure (interior J) := by
  intro x hx
  obtain ⟨y,hy,n⟩ := ne.exists_ne x
  rcases lt_or_gt_of_ne n with e|e
  · apply closure_mono (interior_mono (hj.out hy hx))
    rw [closure_interior_Icc e.ne]
    exact right_mem_Icc.mpr e.le
  · apply closure_mono (interior_mono (hj.out hx hy))
    rw [closure_interior_Icc e.ne]
    exact left_mem_Icc.mpr e.le

omit [Fintype I] in
theorem at_boundary (hj : J.OrdConnected) (ne : J.Nontrivial)
    (cb : ContinuousOn B J) (cc : ContinuousOn C J) (eq : EqOn B C (interior J)) :
    EqOn B C J := by
  intro t ht
  haveI := mem_closure_iff_nhdsWithin_neBot.mp (dense_in hj ne ht)
  have v : B =ᶠ[𝓝[interior J] t] C :=
    Filter.eventuallyEq_of_mem self_mem_nhdsWithin fun _ hx => eq hx
  exact tendsto_nhds_unique ((cb t ht).mono interior_subset)
    (((cc t ht).mono interior_subset).tendsto.congr' v.symm)

theorem same_model (m : Model B) (n : Model C) (eq : EqOn B C J) (acc : Accumulates J) :
    B = C := by
  obtain ⟨z,hz⟩ := acc
  have an : AnalyticOnNhd ℝ B univ := fun t _ => m.regular t
  exact funext fun t => an.eqOn_of_preconnected_of_frequently_eq (fun t _ => n.regular t)
    isPreconnected_univ (mem_univ z) (hz.mono fun _ h => eq h) (mem_univ t)

theorem one_patch (hj : J.OrdConnected) (ne : J.Nontrivial) (cb : ContinuousOn B J)
    (an : AnalyticOnNhd ℝ B (interior J)) (ha : a ∈ interior J)
    (f : FiniteAt B (interior J) a) :
    ∃! C, Model C ∧ EqOn B C J := by
  obtain ⟨C,m,e⟩ := local_model isOpen_interior (cb.mono interior_subset) f
  have g := an.eqOn_of_preconnected_of_eventuallyEq (fun t _ => m.regular t)
    (hj.convex.interior.isPreconnected) ha e
  have k := at_boundary hj ne cb (fun t _ => (m.regular t).continuousAt.continuousWithinAt) g
  exact ⟨C,⟨m,k⟩,fun D u => same_model u.1 m (u.2.symm.trans k) (Window.interval_samples hj ne)⟩

theorem glue (hj : J.OrdConnected) (ne : J.Nontrivial) (cb : ContinuousOn B J)
    (f : ∀ t ∈ interior J, FiniteAt B (interior J) t) :
    ∃! C, Model C ∧ EqOn B C J := by
  obtain ⟨_,hs⟩ := Window.interior_samples hj ne
  obtain ⟨t,ht⟩ := hs.exists
  refine one_patch hj ne cb ?_ ht (f t ht)
  intro u hu
  obtain ⟨C,m,e⟩ := local_model isOpen_interior (cb.mono interior_subset) (f u hu)
  exact (m.regular u).congr e.symm

end Unified.Realization
