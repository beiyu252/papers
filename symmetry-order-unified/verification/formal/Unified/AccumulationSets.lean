import Unified.EntropyContact

/-!
A propagation principle distinguishing a genuine accumulation time from
an isolated observation. A condition is tested on punctured neighborhoods.
-/
noncomputable section
namespace Unified.Contact

open Set Filter Topology

def Accumulates (s : Set ℝ) : Prop := ∃ a : ℝ, ∃ᶠ t in 𝓝[≠] a, t ∈ s

theorem bounded_samples {s : Set ℝ} (hb : Bornology.IsBounded s) (hi : s.Infinite) :
    Accumulates s := by
  obtain ⟨a,_,h⟩ := hi.exists_accPt_of_subset_isCompact hb.isCompact_closure subset_closure
  exact ⟨a,frequently_iff_neBot.mpr h⟩

theorem accumulation_mono {s u : Set ℝ} (h : Accumulates s) (i : s ⊆ u) :
    Accumulates u := by
  obtain ⟨a,ha⟩ := h
  exact ⟨a,ha.mono (fun _ ht => i ht)⟩

theorem propagates {P : ℝ → Prop}
    (step : ∀ a : ℝ, (∃ᶠ t in 𝓝[≠] a, P t) → ∀ᶠ t in 𝓝 a, P t)
    {a : ℝ} (start : ∃ᶠ t in 𝓝[≠] a, P t) : ∀ t, P t := by
  let S := interior {t | P t}
  have hi : a ∈ S := mem_interior_iff_mem_nhds.mpr (step a start)
  have hc : IsClosed S := by
    apply isClosed_of_closure_subset
    intro b hb
    by_contra hn
    apply hn
    apply mem_interior_iff_mem_nhds.mpr
    apply step b
    apply frequently_nhdsWithin_iff.mpr
    apply (mem_closure_iff_frequently.mp hb).mono
    intro t ht
    exact ⟨interior_subset ht,fun eq => hn (eq ▸ ht)⟩
  have e : S = univ := IsClopen.eq_univ ⟨hc,isOpen_interior⟩ ⟨a,hi⟩
  exact fun t => interior_subset (show t ∈ S from e.symm ▸ mem_univ t)

theorem locally_finite {s : Set ℝ} (h : ¬ Accumulates s) {K : Set ℝ} (hk : IsCompact K) :
    (K ∩ s).Finite := by
  by_contra hn
  exact h (accumulation_mono (bounded_samples (hk.isBounded.subset inter_subset_left) hn)
    inter_subset_right)

end Unified.Contact
