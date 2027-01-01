import Unified.TraceCriterion
import Unified.ProductParameter

/-! With a cluster of joint readings, the trace test plus Hermiticity
is necessary and sufficient. Any extension of A off the open interval
gives the same criterion. -/
noncomputable section
namespace Unified.SpectralTest

open Set Filter Topology SymmetryOrderLaw Contact Germs
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] {a c : ℝ} {J : Set ℝ}
  {p : ℝ → I → ℝ} {f : I → ℝ → ℝ}

open IntermediateField

variable {B : IntermediateField ℂ (G a)}
open Window Matrix

variable [DecidableEq I] {A : ℝ → Mat I}

theorem rigid_of_test (oj : IsOpen J) (hc : IsPreconnected J) (ha : a ∈ J)
    (ok : SpectralChart.PositiveCriterion I B)
    (h : ∃ᶠ t in 𝓝[≠] a, Reading (A t) c) (hh : ∀ t ∈ J, (A t).IsHermitian)
    (test : TraceTest A J a B) :
    (∀ t ∈ J, Reading (A t) c) ∧ ∃ v, IsoOn A J v := by
  classical
  let p (t : ℝ) := if ht : t ∈ J then (hh t ht).eigenvalues else 0
  have w (t) (ht : t ∈ J) : p t = (hh t ht).eigenvalues := by simp [p,ht]
  have rel (t) (ht : t ∈ J) (k) : moment p k t = tracePower A k t := by
    rw [moment,w t ht,tracePower,trace_moment (hh t ht)]
  obtain ⟨m,alg⟩ := data oj ha test rel
  have r : ∃ᶠ t in 𝓝[≠] a, Hit p (natural I c) t :=
    (h.and_eventually (eventually_mem_set.mpr (mem_nhdsWithin_of_mem_nhds (oj.mem_nhds ha)))).mono
      fun t ht => hit_of_reading (hh t ht.2) (w t ht.2) ht.1
  have fixed := (exact_test hc (oj.mem_nhds ha) ok m r).mpr alg
  obtain ⟨u,⟨nn,tr,sum⟩,hu⟩ := (r.and_eventually
    (show ∀ᶠ t in 𝓝[≠] a, t ∈ J from mem_nhdsWithin_of_mem_nhds (oj.mem_nhds ha))).exists
  have all (t) (ht : t ∈ J) : Reading (A t) c := by
    have one : (A t).trace.re = 1 := by
      have eq := (rel t ht 1).symm.trans ((fixed t ht u hu 1).trans tr)
      simpa only [tracePower,pow_one] using eq
    apply (fit_iff (f := fun i _ => p u i) (c := fun _ => c) (hh t ht) one ?_).mp
    · exact ⟨nn,sum⟩
    intro k
    rw [← w t ht]
    exact fixed u hu t ht k
  refine ⟨all,fun t ht => (all t ht).choose,fun s hs t ht => ?_⟩
  apply same_multiplicity
  intro k
  change ∑ i, (hh s hs).eigenvalues i ^ k = ∑ i, (hh t ht).eigenvalues i ^ k
  rw [← w s hs,← w t ht]
  exact fixed s hs t ht k

theorem exact_trace (oj : IsOpen J) (hc : IsPreconnected J) (ha : a ∈ J)
    (ok : SpectralChart.PositiveCriterion I B)
    (h : ∃ᶠ t in 𝓝[≠] a, Reading (A t) c) :
    (∃ v, IsoOn A J v) ↔ (∀ t ∈ J, (A t).IsHermitian) ∧ TraceTest A J a B :=
  ⟨fun ⟨v,s⟩ => ⟨fun t ht => (v t ht).1.1,test_of_iso oj ha v s⟩,
    fun e => (rigid_of_test oj hc ha ok h e.1 e.2).2⟩

theorem one_parameter (z : G a) (I : Type) [Fintype I] :
    SpectralChart.PositiveCriterion I ℂ⟮z⟯ :=
  fun _ h p u _ e => ProductParameter.rigidity h p u e

theorem many_modes (s : Finset (G a)) (ms : ∀ z ∈ s, Directions.Mode ℂ (time a) z)
    (I : Type) [Fintype I] :
    SpectralChart.PositiveCriterion I (adjoin ℂ (s : Set (G a))) :=
  fun _ h p u _ e => Germs.rigidity h p s ms u e

end Unified.SpectralTest
