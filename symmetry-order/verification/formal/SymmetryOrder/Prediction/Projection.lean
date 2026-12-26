import SymmetryOrder.Prediction.Risk
import Mathlib.Analysis.InnerProductSpace.Dual

noncomputable section

open Set InnerProductSpace
open scoped RealInnerProductSpace

namespace SymmetryOrder.Prediction.Trial

/-!
# When the two optima are orthogonal projections

The image of the scores need only be dense. In particular the result
also applies after quotienting a null space and taking the completion.
The abstract optimization and transport laws do not use this section.
-/

variable {A E : Type*} [AddCommGroup A] [NormedAddCommGroup E]
    [InnerProductSpace ℝ E]
variable (P : Trial A) (j : A → E) (d : E)
    (l : ∀ x, P.signal x = ⟪d,j x⟫_ℝ) (q : ∀ x, P.cost x = ‖j x‖ ^ 2)

include l q

theorem distance (x : A) : P.gain x = ‖d‖^2 - ‖d-j x‖^2 := by
  rw [gain,l,q,norm_sub_sq_real]
  ring

theorem dense_total (h : DenseRange j) : P.total = ‖d‖^2 := by
  apply le_antisymm
  · apply P.sym_le
    intro x _
    rw [P.distance j d l q]
    exact sub_le_self _ (sq_nonneg _)
  · have hx : closure (Set.range j) ⊆ {y | ‖d‖^2 - ‖d-y‖^2 ≤ P.total} := by
      apply closure_minimal _ (isClosed_le (by fun_prop) continuous_const)
      rintro _ ⟨x,rfl⟩
      change ‖d‖^2 - ‖d-j x‖^2 ≤ _
      rw [← P.distance j d l q]
      exact P.universal x
    simpa using (show ‖d‖^2 - ‖d-d‖^2 ≤ P.total from hx (h d))

theorem projection (h : DenseRange j) (V : AddSubgroup A)
    (K : Submodule ℝ E) [K.HasOrthogonalProjection]
    (hk : closure (j '' (V : Set A)) = (K : Set E)) :
    P.sym V = ‖K.starProjection d‖^2 ∧ P.ord V = ‖Kᗮ.starProjection d‖^2 ∧
    P.total = ‖d‖^2 ∧ ‖d‖^2 ≤ 1 := by
  have ht := P.dense_total j d l q h
  have he : ∀ x ∈ V, P.gain x = ‖K.starProjection d‖^2 - ‖K.starProjection d - j x‖^2 := by
    intro x hx
    have hx' : j x ∈ K := by
      change j x ∈ (K : Set E)
      rw [← hk]
      exact subset_closure (mem_image_of_mem j hx)
    have ho := K.starProjection_inner_eq_zero d (j x) hx'
    rw [inner_sub_left,sub_eq_zero] at ho
    rw [gain,l,q,ho,norm_sub_sq_real]
    ring
  have hv : P.sym V = ‖K.starProjection d‖^2 := by
    apply le_antisymm
    · apply P.sym_le
      intro x hx
      rw [he x hx]
      exact sub_le_self _ (sq_nonneg _)
    · have hc : closure (j '' (V : Set A)) ⊆
          {y | ‖K.starProjection d‖^2 - ‖K.starProjection d-y‖^2 ≤ P.sym V} := by
        apply closure_minimal _ (isClosed_le (by fun_prop) continuous_const)
        rintro _ ⟨x,hx,rfl⟩
        change ‖K.starProjection d‖^2 - ‖K.starProjection d-j x‖^2 ≤ _
        rw [← he x hx]
        exact P.test V hx
      rw [hk] at hc
      have hp : K.starProjection d ∈ (K : Set E) := (K.orthogonalProjection d).property
      simpa using (show ‖K.starProjection d‖^2 -
        ‖K.starProjection d - K.starProjection d‖^2 ≤ P.sym V from hc hp)
  refine ⟨hv,?_,ht,ht.ge.trans (P.range ⊤).2⟩
  linarith [P.decompose V,Submodule.norm_sq_eq_add_norm_sq_starProjection d K]

omit l q

theorem riesz [CompleteSpace E] (L : StrongDual ℝ E) (h : DenseRange j) (hl : ∀ x, P.signal x = L (j x))
    (hq : ∀ x, P.cost x = ‖j x‖^2) (V : AddSubgroup A)
    (K : Submodule ℝ E) [K.HasOrthogonalProjection]
    (hk : closure (j '' (V : Set A)) = (K : Set E)) :
    ∃ u : E, (∀ x, P.signal x = ⟪u,j x⟫_ℝ) ∧
      P.sym V = ‖K.starProjection u‖^2 ∧ P.ord V = ‖Kᗮ.starProjection u‖^2 ∧
      P.total = ‖u‖^2 ∧ ‖u‖^2 ≤ 1 := by
  let u := (InnerProductSpace.toDual ℝ E).symm L
  have hu : ∀ x, P.signal x = ⟪u,j x⟫_ℝ := by
    intro x
    unfold u
    rw [hl,InnerProductSpace.toDual_symm_apply]
  exact ⟨u,hu,P.projection j u hu hq h V K hk⟩

end SymmetryOrder.Prediction.Trial
