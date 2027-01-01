import Unified.DerivativeSubspace

/-! The finite-rank condition uses values of A only on U+H.
Product topology gives continuous coordinates on this finite span. -/
noncomputable section
namespace Unified.Realization

open Set Filter Topology Module MeasureTheory
open scoped Interval

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {A : ℝ → E} {U H J : Set ℝ} {a b t : ℝ}

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V] [FiniteDimensional ℝ V]
  {p : ℝ → V →ₗ[ℝ] E} {q : ℝ → V}

def sectionAt (A : ℝ → E) (U : Set ℝ) (h : ℝ) (t : U) := A (t.val+h)

def translates (A : ℝ → E) (U H : Set ℝ) :=
  Submodule.span ℝ (sectionAt A U '' H)

omit [FiniteDimensional ℝ E] [FiniteDimensional ℝ V] in
theorem factor (ca : ContinuousOn A J) (inc : ∀ t ∈ U, ∀ h ∈ H, t+h ∈ J)
    (e : V ≃L[ℝ] translates A U H) :
    ∃ (p : ℝ → V →ₗ[ℝ] E) (q : ℝ → V), ContinuousOn q H ∧
      (∀ t ∈ U, ∀ h ∈ H, p t (q h) = A (t+h)) ∧
      ∀ Z : Submodule ℝ V, (∀ h ∈ H, q h ∈ Z) → ∀ y, y ∈ Z := by
  classical
  let S := translates A U H
  have mem (h : ℝ) (hh : h ∈ H) : sectionAt A U h ∈ S :=
    Submodule.subset_span ⟨h,hh,rfl⟩
  let s (h : ℝ) : S := if hh : h ∈ H then ⟨sectionAt A U h,mem h hh⟩ else 0
  have eq (h) (hh : h ∈ H) : (s h).val = sectionAt A U h := by simp [s,hh]
  have c : ContinuousOn s H := by
    rw [Topology.IsInducing.subtypeVal.continuousOn_iff]
    apply ContinuousOn.congr (f := sectionAt A U) _ (fun h hh => eq h hh)
    apply continuousOn_pi.mpr
    exact fun t => ca.comp (continuous_add_left t.val).continuousOn (inc t t.2)
  let w := S.subtype.comp e.toLinearEquiv.toLinearMap
  let p (t : ℝ) : V →ₗ[ℝ] E :=
    if ht : t ∈ U then (LinearMap.proj (⟨t,ht⟩ : U)).comp w else 0
  let q := e.symm ∘ s
  have rel (h) (hh : h ∈ H) : w (q h) = sectionAt A U h := by
    change (e (e.symm (s h))).val = _
    rw [e.apply_symm_apply,eq h hh]
  refine ⟨p,q,e.symm.continuous.comp_continuousOn c,?_,?_⟩
  · intro t ht h hh
    simpa only [p,dif_pos ht,LinearMap.comp_apply,LinearMap.proj_apply]
      using congrFun (rel h hh) ⟨t,ht⟩
  · intro Z hz y
    have sub : S ≤ Z.map w := by
      apply Submodule.span_le.mpr
      rintro _ ⟨h,hh,rfl⟩
      exact ⟨_,hz h hh,rel h hh⟩
    obtain ⟨x,hx,he⟩ := sub (e y).property
    have e1 : x = y := e.injective (Subtype.ext he)
    exact e1 ▸ hx

end Unified.Realization
