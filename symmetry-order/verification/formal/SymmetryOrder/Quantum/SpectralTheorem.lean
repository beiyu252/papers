import SymmetryOrder.Quantum.TopEigenvector

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Density

/-!
# Spectral resolution for compact positive operators on complex Hilbert spaces

Maximize orthonormal sets of nonnegative eigenvectors, allowing zero
eigenvalues. If the orthogonal complement were nontrivial, restriction
and the top-eigenvalue theorem would produce an additional vector.
-/

open Submodule
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    {T : H →L[ℂ] H} (hT : T.IsPositive)


def family (T : H →L[ℂ] H) (s : Set H) : Prop :=
  Orthonormal ℂ (Subtype.val : s → H) ∧
    ∀ x ∈ s, ∃ r : ℝ, 0 ≤ r ∧ T x = (r:ℂ) • x

omit [CompleteSpace H] in
lemma maximal_family (T : H →L[ℂ] H) :
    ∃ s : Set H, family T s ∧ ∀ u ⊇ s, family T u → u = s := by
  have base : family T ∅ := ⟨orthonormal_empty _ _,by simp⟩
  have chain : ∀ c ⊆ {b | family T b}, IsChain (· ⊆ ·) c → c.Nonempty →
      ∃ ub ∈ {b | family T b}, ∀ s ∈ c, s ⊆ ub := by
    intro c hc h _
    refine ⟨⋃₀ c,⟨orthonormal_sUnion_of_directed h.directedOn
      (fun _ hu => (hc hu).1),?_⟩,fun _ => subset_sUnion_of_mem⟩
    intro x hx
    obtain ⟨s,hs,hx⟩ := mem_sUnion.mp hx
    exact (hc hs).2 x hx
  obtain ⟨s,_,hs⟩ := zorn_subset_nonempty _ chain _ base
  exact ⟨s,hs.1,fun _ hsub hu => hs.eq_of_ge hu hsub⟩

omit [CompleteSpace H] in
lemma enlarge {s : Set H} (hs : family T s) {v : H} (hv : v ∈ (span ℂ s)ᗮ)
    (hn : ‖v‖ = 1) {r : ℝ} (hr : 0 ≤ r) (he : T v = (r:ℂ) • v) :
    family T (insert v s) := by
  refine ⟨⟨?_,?_⟩,?_⟩
  · rintro ⟨x,hx⟩
    rcases eq_or_mem_of_mem_insert hx with rfl | h
    · exact hn
    exact hs.1.1 ⟨x,h⟩
  · rintro ⟨x,hx⟩ ⟨y,hy⟩ hxy
    have hne : x ≠ y := fun h => hxy (Subtype.ext h)
    change inner ℂ x y = 0
    rcases eq_or_mem_of_mem_insert hx with rfl | h
    · exact inner_eq_zero_symm.mp (hv y (subset_span
        ((eq_or_mem_of_mem_insert hy).resolve_left hne.symm)))
    rcases eq_or_mem_of_mem_insert hy with rfl | k
    · exact hv x (subset_span h)
    exact hs.1.2 (show (⟨x,h⟩ : s) ≠ ⟨y,k⟩ from fun heq =>
      hne (congrArg Subtype.val heq))
  intro x hx
  rcases eq_or_mem_of_mem_insert hx with rfl | h
  · exact ⟨r,hr,he⟩
  exact hs.2 x h

include hT

lemma invariant {s : Set H} (hs : family T s) :
    ∀ x ∈ (span ℂ s)ᗮ, T x ∈ (span ℂ s)ᗮ := by
  intro x hx y hy
  rw [swap _ _ hT]
  apply hx
  induction hy using span_induction with
  | mem y hy =>
    obtain ⟨r,_,he⟩ := hs.2 y hy
    rw [he]
    exact smul_mem _ _ (subset_span hy)
  | zero => rw [map_zero]; exact zero_mem _
  | add y z _ _ iy iz => rw [map_add]; exact add_mem iy iz
  | smul a y _ iy => rw [map_smul]; exact smul_mem _ _ iy

lemma extra_vector {s : Set H} (hs : family T s) (hc : IsCompactOperator T)
    (hne : (span ℂ s)ᗮ ≠ ⊥) :
    ∃ v ∈ (span ℂ s)ᗮ, ‖v‖ = 1 ∧ family T (insert v s) := by
  let V := (span ℂ s)ᗮ
  haveI : Nontrivial V := nontrivial_iff_ne_bot.mpr hne
  let S := (T.comp V.subtypeL).codRestrict V (fun x => invariant hT hs _ x.2)
  have hS : S.IsPositive := by
    rw [ContinuousLinearMap.isPositive_iff,
      ContinuousLinearMap.isSelfAdjoint_iff_isSymmetric]
    exact ⟨fun x y => (swap x.val y.val hT).symm,
      fun x => ((ContinuousLinearMap.isPositive_iff T).mp hT).2 x.val⟩
  have hSc : IsCompactOperator S :=
    (hc.comp_clm V.subtypeL).codRestrict (fun x => invariant hT hs _ x.2)
      (span ℂ s).isClosed_orthogonal
  obtain ⟨x,hx,he⟩ := unit_eigenvector hS hSc
  exact ⟨x.val,x.2,hx,enlarge hs x.2 hx (norm_nonneg S) (congrArg Subtype.val he)⟩

theorem spectral_theorem (hc : IsCompactOperator T) :
    ∃ (s : Set H) (b : HilbertBasis s ℂ H) (w : s → ℝ),
      (∀ i, 0 ≤ w i) ∧ ∀ i, T (b i) = (w i:ℂ) • b i := by
  obtain ⟨s,hs,hmax⟩ := maximal_family T
  have he : (span ℂ s)ᗮ = ⊥ := by
    by_contra hne
    obtain ⟨v,hv,hn,hi⟩ := extra_vector hT hs hc hne
    have hvs : v ∈ s := hmax _ (subset_insert v s) hi ▸ mem_insert v s
    have h0 := hv v (subset_span hvs)
    rw [inner_self_eq_zero] at h0
    simp [h0] at hn
  have he' : (span ℂ (range (Subtype.val : s → H)))ᗮ = ⊥ := by simpa using he
  have hh (i : s) := hs.2 _ i.2
  choose w hw h using hh
  refine ⟨s,HilbertBasis.mkOfOrthogonalEqBot hs.1 he',w,hw,?_⟩
  rw [HilbertBasis.coe_mkOfOrthogonalEqBot]
  exact h

end Density

end SymmetryOrder

end
