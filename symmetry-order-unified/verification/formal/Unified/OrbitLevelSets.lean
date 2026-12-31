import Unified.EntropyOrbit
import Unified.AnalyticSplitting
import Unified.RankEntropy

/-!
Rigidity from just one finite accumulation point of a level set.
No matching rank, multiplicity, or positivity pattern at the limit is
assumed. Analytic trace moments propagate equality to the entire orbit.
-/
noncomputable section
namespace Unified.EntropyOrbit

open Filter Topology Finset Matrix SymmetryOrderLaw SpectralChart Observations Splitting
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I] {M : Mat I →ₗ[ℝ] Mat I} {A : ℝ → Mat I}

theorem accumulating_natural (hv : ∀ t, State (A t)) (ode : Follows M A)
    {a c : ℝ} (he : ∃ᶠ t in 𝓝[≠] a,
      ∑ i, (hv t).1.1.eigenvalues i * Real.log ((hv t).1.1.eigenvalues i) = c) :
    SpectrallyConstant A (fun t => (hv t).1.1) := by
  let p (t : ℝ) := (hv t).1.1.eigenvalues
  have ha := orbit_analytic ode
  have hp : MomentAnalytic p := TimeContinuation.moments (fun t => (hv t).1.1) ha
  obtain ⟨f,hf,near⟩ := analytic_splitting hp a
  have pos : ∀ᶠ t in 𝓝 a, ∀ i, 0 ≤ f i t := by
    filter_upwards [near] with t ht i
    obtain ⟨j,hj⟩ := locate ht i
    rw [hj]
    exact (hv t).1.eigenvalues_nonneg j
  have roots (i) : ∃ᶠ t in 𝓝[≠] a, (Matrix.scalar I (f i t : ℂ) - A t).det = 0 := by
    apply (near.filter_mono nhdsWithin_le_nhds).frequently.mono
    intro t ht
    obtain ⟨j,hj⟩ := locate ht i
    rw [hj]
    exact DeterminantGerm.root_det (hv t).1.1 j
  have ent : ∃ᶠ t in 𝓝[≠] a, (∀ i, 0 ≤ f i t) ∧ ∑ i, f i t * Real.log (f i t) = c := by
    apply (he.and_eventually ((pos.and near).filter_mono nhdsWithin_le_nhds)).mono
    rintro t ⟨ec,nn,ht⟩
    exact ⟨nn,(all_statistics ht (fun z => z * Real.log z)).trans ec⟩
  obtain ⟨s,ms,hm⟩ := matrix_modes hv ode a
  have fixed := nonnegative_rigidity hf pos.self_of_nhds s ms
    (fun i => DeterminantGerm.algebraic (ha a) (hf i) _ hm (roots i)) (fixed_zeros hf ent)
  intro u v
  apply same_multiplicity
  intro n
  let S (t : ℝ) := ∑ i, p t i ^ n
  have an : AnalyticOnNhd ℝ S Set.univ := fun t _ => hp t n
  have eq : ∃ᶠ t in 𝓝[≠] a, S t = S a := by
    apply ((near.and fixed).filter_mono nhdsWithin_le_nhds).frequently.mono
    rintro t ⟨ht,ef⟩
    exact (ht n).symm.trans ((sum_congr rfl (fun i _ => congrArg (· ^ n) (ef i))).trans
      (near.self_of_nhds n))
  have all := an.eqOn_of_preconnected_of_frequently_eq (analyticOnNhd_const (v := S a))
    isPreconnected_univ (Set.mem_univ a) eq
  exact (all (Set.mem_univ u)).trans (all (Set.mem_univ v)).symm

theorem accumulating (hv : ∀ t, State (A t)) (ode : Follows M A) {a c : ℝ}
    (he : ∃ᶠ t in 𝓝[≠] a, entropyRead _ (hv t) = c) :
    SpectrallyConstant A (fun t => (hv t).1.1) := by
  apply accumulating_natural hv ode (a := a) (c := c * Real.log 2 - Real.log (Fintype.card I))
  apply he.mono
  intro t ht
  have h := (bits_deficit (hv t).1.1.eigenvalues).trans ht
  unfold bits at h
  have e := (div_eq_iff (Real.log_pos (by norm_num : (1:ℝ) < 2)).ne').mp h
  exact eq_sub_of_add_eq (by rw [add_comm]; exact e)

theorem finite_on_compact (hv : ∀ t, State (A t)) (ode : Follows M A)
    (hn : ¬ SpectrallyConstant A (fun t => (hv t).1.1)) (c : ℝ) {K : Set ℝ} (hk : IsCompact K) :
    {t ∈ K | entropyRead _ (hv t) = c}.Finite := by
  by_contra h
  obtain ⟨a,_,ha⟩ := Set.Infinite.exists_accPt_of_subset_isCompact h hk (fun _ ht => ht.1)
  apply hn
  apply accumulating hv ode (a := a) (c := c)
  exact (Filter.frequently_iff_neBot.mpr ha).mono fun _ ht => ht.2

end Unified.EntropyOrbit
