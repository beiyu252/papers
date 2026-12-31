import Unified.GermLogarithm

/-!
Rigidity for a list of positive analytic functions that are algebraic over
finitely many time modes. An accumulating set of equal entropy sums suffices.
Multiplicity is encoded simply by repeating a function.
-/
noncomputable section
namespace Unified.Germs

open Filter Topology Finset IntermediateField

variable {a : ℝ} {ι : Type} [Fintype ι] {f : ι → ℝ → ℝ}

theorem entropy_germ (hf : ∀ i, AnalyticAt ℝ (f i) a) (hp : ∀ i, 0 < f i a)
    {c : ℝ} (he : ∃ᶠ t in 𝓝[≠] a, ∑ i, f i t * Real.log (f i t) = c) :
    algebraMap ℂ (G a) (c : ℂ) =
    ∑ i, realGerm (hf i) * realGerm (log_analytic (hf i) (hp i).ne') := by
  have ha : AnalyticAt ℝ (fun t => ∑ i, f i t * Real.log (f i t)) a :=
    univ.analyticAt_fun_sum fun i _ => (hf i).fun_mul (log_analytic (hf i) (hp i).ne')
  have h := (ha.frequently_eq_iff_eventually_eq (analyticAt_const (v := c))).mp he
  apply (rep_iff (const_rep _ _) (sum_rep univ _ _ (fun i =>
    mul_rep (value (hf i)) (value (log_analytic (hf i) (hp i).ne'))))).mpr
  filter_upwards [h.filter_mono nhdsWithin_le_nhds] with t ht
  simpa only [Complex.ofReal_sum, Complex.ofReal_mul] using congrArg Complex.ofReal ht.symm

theorem real_fisher (hf : ∀ i, AnalyticAt ℝ (f i) a)
    (hz : ∑ i, (time a (realGerm (hf i))) ^ 2 / realGerm (hf i) = 0) :
    ∀ᶠ t in 𝓝[>] a, ∑ i, (deriv (f i) t)^2 / f i t = 0 := by
  have he := (rep_iff (sum_rep univ _ _ (fun i =>
    div_rep (pow_rep (velocity (hf i)) 2) (value (hf i)))) (zero_rep _)).mp hz
  filter_upwards [he] with t ht
  apply Complex.ofReal_injective
  simpa only [Complex.ofReal_sum,Complex.ofReal_div,Complex.ofReal_pow,Complex.ofReal_zero] using ht

theorem positive_rigidity (hf : ∀ i, AnalyticAt ℝ (f i) a) (hp : ∀ i, 0 < f i a)
    (hz : ∑ i, (time a (realGerm (hf i))) ^ 2 / realGerm (hf i) = 0) :
    ∀ᶠ t in 𝓝 a, ∀ i, f i t = f i a := by
  have pos : ∀ᶠ t in 𝓝 a, ∀ i, 0 < f i t :=
    eventually_all.mpr fun i => (hf i).continuousAt.eventually (lt_mem_nhds (hp i))
  apply eventually_all.mpr
  intro i
  apply constant_germ (hf i)
  apply (rep_iff (velocity (hf i)) (zero_rep _)).mpr
  filter_upwards [real_fisher hf hz,pos.filter_mono nhdsWithin_le_nhds] with t he ht
  have hi := (sum_eq_zero_iff_of_nonneg
    (fun j _ => div_nonneg (sq_nonneg (deriv (f j) t)) (ht j).le)).mp he i (mem_univ i)
  have d := sq_eq_zero_iff.mp ((div_eq_zero_iff.mp hi).resolve_right (ht i).ne')
  exact (congrArg Complex.ofReal d).trans Complex.ofReal_zero

theorem rigidity (hf : ∀ i, AnalyticAt ℝ (f i) a) (hp : ∀ i, 0 < f i a)
    (s : Finset (G a)) (ms : ∀ z ∈ s, Directions.Mode ℂ (time a) z)
    (alg : ∀ i, IsAlgebraic (adjoin ℂ (s : Set (G a))) (realGerm (hf i)))
    {c : ℝ} (he : ∃ᶠ t in 𝓝[≠] a, ∑ i, f i t * Real.log (f i t) = c) :
    ∀ᶠ t in 𝓝 a, ∀ i, f i t = f i a :=
  positive_rigidity hf hp
    (AlgebraicModes.fisher (time a) (constants a) s ms (fun i => realGerm (hf i))
      (fun i => realGerm (log_analytic (hf i) (hp i).ne')) alg
      (fun i => log_rate (hf i) (hp i).ne') ⟨_,entropy_germ hf hp he⟩)

end Unified.Germs
