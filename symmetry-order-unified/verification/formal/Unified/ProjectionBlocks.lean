import Unified.LimitingFrame

/-!
The projection fixes 1. At coincident limiting frame coordinates its
corresponding entry has strictly positive limit. This excludes hidden
splitting, regardless of the order of contact of the original entries.
-/
noncomputable section
namespace Unified.Splitting

open Filter Topology Finset SpectralChart

variable {I : Type} [Fintype I] {a : ℝ} {p : Tuple I} {u : Ultrafilter ℝ}
  {s : Finset (Tuple I)} {x : Tuple I → I → ℝ}

theorem Frame.support (h : Frame p a s) (c : Complete a p s) (m : MomentAnalytic p)
    (hu : (u : Filter ℝ) ≤ 𝓝[≠] a)
    (hx : ∀ v ∈ s, Tendsto v (u : Filter ℝ) (𝓝 (x v))) (i : I) :
    ∃ v ∈ s, x v i ≠ 0 := by
  by_contra! hz
  let e : Tuple I := fun _ _ => 1
  have te : Tendsto e (u : Filter ℝ) (𝓝 1) := tendsto_const_nhds
  have ta : Tendsto (fun t => project s e t i) (u : Filter ℝ) (𝓝 0) := by
    have z : (∑ _v ∈ s, (0:ℝ)) = 0 := sum_const_zero
    rw [← z]
    unfold project
    refine tendsto_finset_sum s fun v hv => ?_
    have pos := h.mass_pos hu hx v hv
    have ht := ((pair_limit te (hx v hv)).div (pair_limit (hx v hv) (hx v hv))
      pos.ne').mul (tendsto_pi_nhds.mp (hx v hv) i)
    simpa only [Pi.mul_apply,Pi.div_apply,hz v hv,mul_zero] using ht
  have tb : Tendsto (fun t => project s e t i) (u : Filter ℝ) (𝓝 1) := by
    apply tendsto_const_nhds.congr'
    have expr : Expr p a e := Expr.const (MeromorphicAt.const _ _)
    filter_upwards [(h.projects c m expr).filter_mono hu] with t ht
    exact ht i
  exact zero_ne_one (tendsto_nhds_unique ta tb)

theorem Frame.blocks (h : Frame p a s) (c : Complete a p s) (m : MomentAnalytic p)
    (hu : (u : Filter ℝ) ≤ 𝓝[≠] a)
    (hx : ∀ v ∈ s, Tendsto v (u : Filter ℝ) (𝓝 (x v))) :
    ∀ᶠ t in (u : Filter ℝ), ∀ i j, (∀ v ∈ s, x v i = x v j) → p t i = p t j := by
  refine Filter.eventually_all.mpr fun i => Filter.eventually_all.mpr fun j =>
    Filter.eventually_all.mpr fun e => ?_
  let b (v) := x v i * x v j / mass (x v)
  have pos : 0 < ∑ v ∈ s, b v := by
    obtain ⟨w,hw,nw⟩ := h.support c m hu hx i
    refine sum_pos' (fun v hv => ?_) ⟨w,hw,?_⟩
    · unfold b
      rw [← e v hv]
      exact div_nonneg (mul_self_nonneg _) (h.mass_pos hu hx v hv).le
    · unfold b
      rw [← e w hw]
      exact div_pos (mul_self_pos.mpr nw) (h.mass_pos hu hx w hw)
  have lim : Tendsto (fun t => kernel s t i j) (u : Filter ℝ) (𝓝 (∑ v ∈ s, b v)) :=
    tendsto_finset_sum s fun v hv =>
      ((tendsto_pi_nhds.mp (hx v hv) i).mul (tendsto_pi_nhds.mp (hx v hv) j)).div
        (pair_limit (hx v hv) (hx v hv)) (h.mass_pos hu hx v hv).ne'
  filter_upwards [lim.eventually_ne pos.ne',(h.commutes c m).filter_mono hu] with t nz ht
  exact ht i j nz

end Unified.Splitting
