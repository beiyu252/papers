import Unified.MomentProjection
import Mathlib.Data.Real.Sqrt

/-!
Pass to a single ultrafilter only to select labels. In the limit the rows
of the orthogonal projection cannot vanish, because it fixes the tuple of
ones. Equal rows of frame coordinates thus force equal sampled entries.
-/
noncomputable section
namespace Unified.Splitting

open Filter Topology Finset SpectralChart

variable {I : Type} [Fintype I] {a : ℝ} {p q : Tuple I} {u : Ultrafilter ℝ}

theorem refine_samples {P : ℝ → Prop} (h : ∃ᶠ t in 𝓝[≠] a, P t) :
    ∃ u : Ultrafilter ℝ, (u : Filter ℝ) ≤ 𝓝[≠] a ∧ ∀ᶠ t in (u : Filter ℝ), P t := by
  let f := 𝓝[≠] a ⊓ 𝓟 {t | P t}
  haveI : NeBot f := Filter.frequently_iff_neBot.mp h
  exact ⟨Ultrafilter.of f,(Ultrafilter.of_le f).trans inf_le_left,
    le_principal_iff.mp ((Ultrafilter.of_le f).trans inf_le_right)⟩

theorem tuple_limit (hu : (u : Filter ℝ) ≤ 𝓝[≠] a) {L : ℝ}
    (h : Tendsto (pair q q) (𝓝[≠] a) (𝓝 L)) :
    ∃ x, Tendsto q (u : Filter ℝ) (𝓝 x) := by
  have one (i : I) : ∃ c : ℝ, Tendsto (fun t => q t i) (u : Filter ℝ) (𝓝 c) := by
    obtain ⟨b,hb⟩ := exists_gt L
    let g (t) := q t i
    have bound : ∀ᶠ t in (u : Filter ℝ), g t ∈ Set.Icc (-√b) (√b) := by
      filter_upwards [(h.mono_left hu).eventually_lt_const hb] with t ht
      have le : q t i * q t i ≤ pair q q t :=
        single_le_sum (f := fun j => q t j * q t j) (fun _ _ => mul_self_nonneg _) (mem_univ i)
      apply abs_le_of_sq_le_sq' _ (Real.sqrt_nonneg _)
      rw [Real.sq_sqrt ((self_nonneg q t).trans ht.le),sq]
      exact le.trans ht.le
    have hc : (Ultrafilter.map g u : Filter ℝ) ≤ 𝓟 (Set.Icc (-√b) (√b)) := by
      rw [Ultrafilter.coe_map,le_principal_iff]
      exact bound
    obtain ⟨c,_,tc⟩ := isCompact_Icc.ultrafilter_le_nhds _ hc
    rw [Ultrafilter.coe_map] at tc
    exact ⟨c,tc⟩
  choose x hx using one
  exact ⟨x,tendsto_pi_nhds.mpr hx⟩

theorem base_limit (hu : (u : Filter ℝ) ≤ 𝓝[≠] a) (m : MomentAnalytic p) :
    ∃ x, Tendsto p (u : Filter ℝ) (𝓝 x) := by
  apply tuple_limit hu (L := ∑ i, p a i ^ 2)
  simpa only [pair,sq] using ((m a 2).continuousAt.tendsto.mono_left
    (nhdsWithin_le_nhds (s := {a}ᶜ)))

variable {s : Finset (Tuple I)} {x : Tuple I → I → ℝ}

theorem Frame.limits (h : Frame p a s) (hu : (u : Filter ℝ) ≤ 𝓝[≠] a) :
    ∃ X : Tuple I → I → ℝ, ∀ v ∈ s, Tendsto v (u : Filter ℝ) (𝓝 (X v)) := by
  have ex (v : Tuple I) : ∃ y, v ∈ s → Tendsto v (u : Filter ℝ) (𝓝 y) := by
    by_cases hv : v ∈ s
    · obtain ⟨_,_,t⟩ := h.normal v hv
      obtain ⟨y,hy⟩ := tuple_limit hu t
      exact ⟨y,fun _ => hy⟩
    · exact ⟨0,fun hv' => False.elim (hv hv')⟩
  choose X hX using ex
  exact ⟨X,hX⟩

def mass (y : I → ℝ) := ∑ i, y i * y i

theorem pair_limit {y z : I → ℝ} (hy : Tendsto p (u : Filter ℝ) (𝓝 y))
    (hz : Tendsto q (u : Filter ℝ) (𝓝 z)) :
    Tendsto (pair p q) (u : Filter ℝ) (𝓝 (∑ i, y i * z i)) :=
  tendsto_finset_sum _ fun i _ =>
    (tendsto_pi_nhds.mp hy i).mul (tendsto_pi_nhds.mp hz i)

theorem Frame.mass_pos (h : Frame p a s) (hu : (u : Filter ℝ) ≤ 𝓝[≠] a)
    (hx : ∀ v ∈ s, Tendsto v (u : Filter ℝ) (𝓝 (x v))) (v) (hv : v ∈ s) :
    0 < mass (x v) := by
  obtain ⟨_,hl,t⟩ := h.normal v hv
  unfold mass
  exact (tendsto_nhds_unique (t.mono_left hu) (pair_limit (hx v hv) (hx v hv))) ▸ hl

end Unified.Splitting
