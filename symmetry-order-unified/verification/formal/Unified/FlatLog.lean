import Unified.NearLog

/-! Superpolynomial contact at possibly different sample sets
for different powers forces both analytic coefficients to vanish. -/
noncomputable section
namespace Unified.Tolerance

open Set Filter Topology Matrix SymmetryOrderLaw Contact
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]
  {L : Mat I →ₗ[ℝ] Mat I} {A : ℝ → Mat I}
  {a c : ℝ} {f g ε : ℝ → ℝ} {J S : Set ℝ}


def Flat (f : ℝ → ℝ) (a : ℝ) : Prop :=
  ∀ n : ℕ, ∃ᶠ t in 𝓝[≠] a, |f t| ≤ |t-a|^n

theorem flat_log (hf : AnalyticAt ℝ f a) (hg : AnalyticAt ℝ g a)
    (e : Flat (fun t => f t - g t * Real.log (t-a)) a) :
    (∀ᶠ t in 𝓝 a, f t = 0) ∧ ∀ᶠ t in 𝓝 a, g t = 0 := by
  have gz : ∀ᶠ t in 𝓝 a, g t = 0 := by
    by_contra ne
    obtain ⟨n,h⟩ := minimum_power hg ne
    apply no_near_log (hf.meromorphicAt.fun_div hg.meromorphicAt)
    apply ((e (n+1)).and_eventually h).mono
    rintro t ⟨et,gt⟩
    have p : 0 < |g t| := lt_of_le_of_lt (pow_nonneg (abs_nonneg _) _) gt
    change |f t / g t - _| ≤ _
    rw [show f t / g t - Real.log (t-a) = (f t - g t * Real.log (t-a)) / g t by
      field_simp [abs_pos.mp p],abs_div,div_le_iff₀ p,mul_comm |t-a|]
    rw [pow_succ] at et
    exact et.trans (mul_le_mul_of_nonneg_right gt.le (abs_nonneg _))
  refine ⟨?_,gz⟩
  by_contra ne
  obtain ⟨n,h⟩ := minimum_power hf ne
  obtain ⟨t,et,ht,gt⟩ := ((e n).and_eventually (h.and
    (gz.filter_mono nhdsWithin_le_nhds))).exists
  change |f t - g t * Real.log (t-a)| ≤ _ at et
  rw [gt,zero_mul,sub_zero] at et
  exact ht.not_ge et

end Unified.Tolerance
