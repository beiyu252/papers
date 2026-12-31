import Unified.RegularStart

/-!
Enter the regular locus from a real time interval. The exponential
coordinates are fixed by the *real* logarithms on this interval.
-/
noncomputable section
namespace Unified.ProductParameter

open Finset Filter Topology BranchModel LogPeriods

variable {I : Type} [Fintype I] {b : ℝ} {g : ℝ → ℂ} {p : Curve}

theorem enter {f : ℝ → ℝ} (hf : AnalyticAt ℝ f b) (hp : 0 < f b)
    (cg : ContinuousAt g b) (hr : Regular p (g b))
    (he : ∀ᶠ t in 𝓝 b, atPoint p (g t) (f t : ℂ) = 0) :
    ∃ L : ℂ → ℂ, AnalyticAt ℂ L (g b) ∧
      (∀ᶠ z in 𝓝 (g b), atPoint p z (Complex.exp (L z)) = 0) ∧
      ∀ᶠ t in 𝓝 b, L (g t) = (Real.log (f t) : ℂ) ∧ Complex.exp (L (g t)) = (f t : ℂ) := by
  let u (t : ℝ) := (Real.log (f t) : ℂ)
  have hu : ∀ᶠ t in 𝓝 b, Complex.exp (u t) = f t := by
    filter_upwards [hf.continuousAt.eventually (lt_mem_nhds hp)] with t ht
    exact (Complex.ofReal_exp _).symm.trans (congrArg Complex.ofReal (Real.exp_log ht))
  have eq : ∀ᶠ t in 𝓝 b, atPoint p (g t) (Complex.exp (u t)) = 0 := by
    filter_upwards [hu,he] with t ht e
    rwa [ht]
  obtain ⟨L,hl,el,rt,_⟩ := log_chart hr eq.self_of_nhds
  have cu := (Germs.complex_analytic (Germs.log_analytic hf hp.ne')).continuousAt
  have same := unique_log (x := g) (u := fun t => L (g t)) (v := u) hr cg
    (hl.continuousAt.comp cg) cu el (cg.eventually rt) eq
  refine ⟨L,hl,rt,?_⟩
  filter_upwards [same,hu] with t e h
  exact ⟨e,(congrArg Complex.exp e).trans h⟩

theorem from_real {P : I → Curve} {k : I → ℤ} {c : ℝ} {f : I → ℝ → ℝ}
    (hf : ∀ i, AnalyticAt ℝ (f i) b) (hp : ∀ i, 0 < f i b)
    (cg : ContinuousAt g b) (hg : Tendsto g (𝓝[≠] b) (𝓝[≠] g b))
    (hr : ∀ i, Regular (P i) (g b))
    (eq : ∀ i, ∀ᶠ t in 𝓝 b, atPoint (P i) (g t) (f i t : ℂ) = 0)
    (ec : ∀ᶠ t in 𝓝 b, ∑ i, f i t * Real.log (f i t) = c)
    (prod : ∀ t, (coord f k t : ℂ) = g t)
    (rel : ∀ n : I → ℤ, (∀ᶠ t in 𝓝 b, ∑ i, (n i : ℂ) * (f i t : ℂ) = 0) →
      ∑ i, k i * n i = 0) :
    ∃ v, Lift P k c (g b) v := by
  choose L an rt h using fun i => enter (hf i) (hp i) cg (hr i) (eq i)
  have same := eventually_all.mpr h
  refine ⟨_,L,⟨an,rt,?_,?_,?_⟩,rfl⟩
  · apply extend hg (entropy_hol an) analyticAt_const
    filter_upwards [same,ec] with t ht et
    unfold entropy
    rw [← et,Complex.ofReal_sum]
    exact sum_congr rfl fun i _ => by rw [(ht i).2,(ht i).1,Complex.ofReal_mul]
  · apply extend hg (height_hol k an).cexp analyticAt_id
    filter_upwards [same] with t ht
    change Complex.exp (height k L (g t)) = g t
    unfold height
    rw [Complex.exp_sum]
    refine Eq.trans ?_ (prod t)
    simp only [coord,Complex.ofReal_prod,Complex.ofReal_zpow]
    apply prod_congr rfl
    intro i _
    rw [Complex.exp_int_mul,(ht i).2]
  · intro n hn
    apply rel
    filter_upwards [same,cg.eventually hn] with t ht et
    refine Eq.trans (sum_congr rfl ?_) et
    intro i _
    rw [(ht i).2]

end Unified.ProductParameter
