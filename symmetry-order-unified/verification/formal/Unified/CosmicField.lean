import Unified.FLRWModes
import Unified.FieldConservation
import Unified.SparseRecovery

/-! The actual input and the reference are both specified on the solution
algebra. A time slice may be incomplete in a larger ambient algebra. -/
noncomputable section
namespace Unified.FLRW
open Set MeasureTheory Slab Cosmos Pencil Cauchy

variable {I A : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
  {l h t : ℝ} {a : ℝ → ℝ} {freqSq : I → ℝ} {V : I → ℝ → ℝ}
  {W : ℝ → Phase I → A}

def sector (W : ℝ → Phase I → A) (C : Set A) (t : ℝ) : Submodule ℝ A :=
  (StarAlgebra.adjoin ℝ (C ∪ range (W t))).toSubalgebra.toSubmodule

theorem sector_one (W : ℝ → Phase I → A) (C : Set A) (t : ℝ) : 1 ∈ sector W C t :=
  (StarAlgebra.adjoin ℝ (C ∪ range (W t))).one_mem

theorem equal_sector (ca : ContinuousOn a (Icc l h)) (ha : ∀ u ∈ Icc l h, 0 < a u)
    (cv : ∀ i, ContinuousOn (V i) (Icc l h))
    (rel : OnSolutions (reciprocal a) (stiffness a freqSq V) l h W) (C : Set A)
    (ht : t ∈ Icc l h) : sector W C t = sector W C l := by
  obtain ⟨cr,ck⟩ := regular_coefficients freqSq ca ha cv
  unfold sector
  rw [slice_range cr ck rel ht]

theorem cosmic_conservation (ca : ContinuousOn a (Icc l h))
    (ha : ∀ u ∈ Icc l h, 0 < a u) (cv : ∀ i, ContinuousOn (V i) (Icc l h))
    (rel : OnSolutions (reciprocal a) (stiffness a freqSq V) l h W)
    (C : Set A) (ω η : Input A) (ht : t ∈ Icc l h) :
    let E := quantum ω η
    let S := sector W C t
    let T := sector W C l
    profile E S = profile E T ∧ (∀ ν, total E S ν = total E T ν) ∧
      kosaki E S = kosaki E T ∧
      ∃! μ : Measure Pencil.Axis, Represents μ (bayes E S) ∧ Represents μ (bayes E T) := by
  dsimp only
  rw [equal_sector ca ha cv rel C ht]
  refine ⟨rfl,fun _ => rfl,rfl,?_⟩
  simpa only [and_self] using unique_spectrum ω η (sector W C l) (sector_one W C l)

theorem cosmic_complete [TopologicalSpace A]
    (ca : ContinuousOn a (Icc l h)) (ha : ∀ u ∈ Icc l h, 0 < a u)
    (cv : ∀ i, ContinuousOn (V i) (Icc l h))
    (rel : OnSolutions (reciprocal a) (stiffness a freqSq V) l h W)
    (C : Set A) (ω η : Input A) (cm : Continuous (quantum ω η).miss)
    (ce : Continuous (quantum ω η).alarm)
    (gen : Dense (sector W C l : Set A)) (ht : t ∈ Icc l h) :
    CompletePair ω η (sector W C t) := by
  rw [equal_sector ca ha cv rel C ht]
  have ok := normalized ω η (scalar_mem _ (sector_one W C l))
  have ou := normalized ω η all_scalars
  obtain ⟨e,i⟩ := two_way ok ou (subset_simulation _ (subset_univ _))
    (dense_recovery cm ce (fun x _ => gen x))
  exact ⟨e,i,(kosaki_identity ok).trans ((i volume).trans (kosaki_identity ou).symm)⟩

end Unified.FLRW
