import Unified.MomentPolynomials

/-!
The two-sided real domain matters. A nonzero meromorphic sum of real
squares has even order, also for a pole. A single integral power of time
therefore normalizes a vector to have a strictly positive limiting norm.
-/
noncomputable section
namespace Unified.Splitting

open Filter Topology SpectralChart Finset

variable {a : ℝ}

theorem even_order {f : ℝ → ℝ} (m : MeromorphicAt f a) (nn : ∀ t, 0 ≤ f t)
    (nz : ¬ ∀ᶠ t in 𝓝[≠] a, f t = 0) :
    ∃ (n : ℤ) (g : ℝ → ℝ), AnalyticAt ℝ g a ∧ 0 < g a ∧
      ∀ᶠ t in 𝓝[≠] a, f t = (t-a)^(n+n) * g t := by
  have ho := mt meromorphicOrderAt_eq_top_iff.mp nz
  obtain ⟨g,hg,ga,e⟩ := (meromorphicOrderAt_ne_top_iff m).mp ho
  let k := (meromorphicOrderAt f a).untop₀
  change ∀ᶠ t in 𝓝[≠] a, f t = (t-a)^k * g t at e
  have h : 0 < g a := by
    by_contra! h
    have neg := hg.continuousAt.tendsto.eventually_lt_const (lt_of_le_of_ne h ga)
    have rt : ∀ᶠ t in 𝓝[>] a, a < t := self_mem_nhdsWithin
    obtain ⟨t,ht,hn,he⟩ := (rt.and ((neg.filter_mono nhdsWithin_le_nhds).and
      (e.filter_mono (nhdsGT_le_nhdsNE a)))).exists
    exact (nn t).not_gt (he.symm ▸ mul_neg_of_pos_of_neg (zpow_pos (sub_pos.mpr ht) k) hn)
  rcases Int.even_or_odd k with ⟨n,hn⟩|odd
  · exact ⟨n,g,hg,h,hn ▸ e⟩
  · have pos := hg.continuousAt.tendsto.eventually_const_lt h
    have lt : ∀ᶠ t in 𝓝[<] a, t < a := self_mem_nhdsWithin
    obtain ⟨t,ht,hp,he⟩ := (lt.and ((pos.filter_mono nhdsWithin_le_nhds).and
      (e.filter_mono (nhdsLT_le_nhdsNE a)))).exists
    exact False.elim ((nn t).not_gt (he.symm ▸
      mul_neg_of_neg_of_pos (odd.zpow_neg (sub_neg.mpr ht)) hp))

variable {I : Type} [Fintype I] {p q : Tuple I}

def Normal (q : Tuple I) (a : ℝ) : Prop :=
  ∃ L : ℝ, 0 < L ∧ Tendsto (pair q q) (𝓝[≠] a) (𝓝 L)

theorem Normal.ne (h : Normal q a) : ∀ᶠ t in 𝓝[≠] a, pair q q t ≠ 0 := by
  obtain ⟨_,hl,l⟩ := h
  exact l.eventually_ne hl.ne'

theorem normalize (h : Expr p a q) (m : MomentAnalytic p) (z : ¬ ∀ᶠ t in 𝓝[≠] a, q t = 0) :
    ∃ c : ℝ → ℝ, MeromorphicAt c a ∧ Normal (fun t i => c t * q t i) a := by
  have nz : ¬ ∀ᶠ t in 𝓝[≠] a, pair q q t = 0 := fun he =>
    z (he.mono (fun t ht => self_zero q t ht))
  obtain ⟨n,g,hg,ga,e⟩ := even_order (h.pairing h m) (self_nonneg q) nz
  refine ⟨fun t => (t-a)^(-n),
    (analyticAt_id.fun_sub analyticAt_const).meromorphicAt.fun_zpow _,g a,ga,?_⟩
  apply (hg.continuousAt.tendsto.mono_left nhdsWithin_le_nhds).congr'
  filter_upwards [e,self_mem_nhdsWithin] with t he ht
  have d : t - a ≠ 0 := sub_ne_zero.mpr ht
  calc
    g t = (t-a)^(-n) * (t-a)^(-n) * pair q q t := by
      rw [he,zpow_add₀ d,zpow_neg]
      have z' := zpow_ne_zero n d
      field_simp
    _ = _ := by
      unfold pair
      rw [mul_sum]
      exact sum_congr rfl fun i _ => by ring

end Unified.Splitting
