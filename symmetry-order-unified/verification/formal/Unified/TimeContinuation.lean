import Unified.DeterminantGerm
import Unified.ZeroBranches

/-!
Analytic continuation in the original time parameter. Trace moments are
entire real-analytic observables. We never continue a labelling of eigenvalues
through a collision, nor differentiate a logarithm across a rank change.
-/
noncomputable section
namespace Unified.TimeContinuation

open Filter Topology Finset Matrix SymmetryOrderLaw SpectralChart Observations
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I] {M : Mat I →ₗ[ℝ] Mat I} {A : ℝ → Mat I}

theorem moments (hh : ∀ t, (A t).IsHermitian) (ha : ∀ t, AnalyticAt ℝ A t) :
    MomentAnalytic (fun t => (hh t).eigenvalues) := by
  intro a n
  simp only [← trace_moment (hh _) n]
  exact ((realTrace I).analyticAt _).comp ((ha a).fun_pow n)

theorem continue_spectrum (hh : ∀ t, (A t).IsHermitian)
    (ha : ∀ t, AnalyticAt ℝ A t) {a : ℝ}
    (h : ∃ᶠ t in 𝓝[≠] a, ∀ i, (hh t).eigenvalues i = (hh a).eigenvalues i) :
    SpectrallyConstant A hh := by
  intro u v
  apply same_multiplicity
  intro n
  let m (t : ℝ) := ∑ i, ((hh t).eigenvalues i)^n
  have hm : AnalyticOnNhd ℝ m Set.univ := fun t _ => moments hh ha t n
  have eq : ∃ᶠ t in 𝓝[≠] a, m t = m a :=
    h.mono (fun _ ht => sum_congr rfl fun i _ => congrArg (· ^ n) (ht i))
  have all := hm.eqOn_of_preconnected_of_frequently_eq (analyticOnNhd_const (v := m a))
    isPreconnected_univ (Set.mem_univ a) eq
  exact (all (Set.mem_univ u)).trans (all (Set.mem_univ v)).symm

theorem via_criterion (hv : ∀ t, State (A t)) (ha : ∀ t, AnalyticAt ℝ A t)
    (fields : ∀ a, ∃ B : IntermediateField ℂ (Germs.G a), PositiveCriterion I B ∧
      ∀ i j, Germs.analytic (entry (ha a) i j) ∈ B)
    {s : Set ℝ} (hs : ¬ s.Countable) {c : ℝ}
    (he : ∀ t ∈ s, ∑ i, (hv t).1.1.eigenvalues i * Real.log ((hv t).1.1.eigenvalues i) = c) :
    SpectrallyConstant A (fun t => (hv t).1.1) := by
  let p (t : ℝ) := (hv t).1.1.eigenvalues
  have hp : MomentAnalytic p := moments (fun t => (hv t).1.1) ha
  obtain ⟨a,_,f,hf,fa,near⟩ := SpectralChart.select hs hp
  obtain ⟨B,criterion,hm⟩ := fields a
  have pos (i) : 0 ≤ f i a := by
    rw [fa]
    exact (hv a).1.eigenvalues_nonneg i
  have roots (i) : ∃ᶠ t in 𝓝[≠] a, (Matrix.scalar I (f i t : ℂ) - A t).det = 0 := by
    apply near.mono
    rintro t ⟨_,_,ht⟩
    rw [ht i]
    exact DeterminantGerm.root_det (hv t).1.1 i
  have ent : ∃ᶠ t in 𝓝[≠] a, (∀ i, f i a = 0 → f i t = 0) ∧
      ∑ i, f i t * Real.log (f i t) = c := by
    apply near.mono
    rintro t ⟨ts,hk,ht⟩
    constructor
    · intro i hi
      rw [fa] at hi
      rw [ht i]
      exact Recurring.same_zero hk hi
    · simp only [ht]
      exact he t ts
  have fixed := via_positive hf pos B criterion
    (fun i => DeterminantGerm.algebraic (ha a) (hf i) _ hm (roots i)) ent
  apply continue_spectrum _ ha (a := a)
  apply (near.and_eventually (fixed.filter_mono nhdsWithin_le_nhds)).mono
  rintro t ⟨⟨_,_,ht⟩,eq⟩ i
  exact (ht i).symm.trans ((eq i).trans (fa i))

theorem natural_entropy (hv : ∀ t, State (A t)) (ode : Follows M A)
    {s : Set ℝ} (hs : ¬ s.Countable) {c : ℝ}
    (he : ∀ t ∈ s, ∑ i, (hv t).1.1.eigenvalues i * Real.log ((hv t).1.1.eigenvalues i) = c) :
    SpectrallyConstant A (fun t => (hv t).1.1) := by
  apply via_criterion hv (orbit_analytic ode) _ hs he
  intro a
  obtain ⟨m,mm,hm⟩ := matrix_modes hv ode a
  exact ⟨_,fun _ hf hp alg _ e => Germs.rigidity hf hp m mm alg e,hm⟩

end Unified.TimeContinuation
