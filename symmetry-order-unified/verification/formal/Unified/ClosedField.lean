import Unified.NormalVectors
import Unified.PhysicalSector

/-! The generated von Neumann algebra of the Weyl sector has the
same information as the finite algebraic tests, for the given inputs. -/
noncomputable section
namespace Unified.Amplify
open Set Cosmos MeasureTheory Slab FLRW

variable {I H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]

theorem smallest (S : StarSubalgebra ℂ (H →L[ℂ] H)) (N : VonNeumannAlgebra H)
    (h : (S : Set (H →L[ℂ] H)) ⊆ (N : Set (H →L[ℂ] H))) :
    (generated S : Set (H →L[ℂ] H)) ⊆ (N : Set (H →L[ℂ] H)) := by
  rw [generated_eq,← N.centralizer_centralizer]
  intro L hL T hT
  exact hL T (fun A ha => hT A (h ha))

def complexify (D : StarSubalgebra ℝ (H →L[ℂ] H)) (h : Complex.I • (1 : H →L[ℂ] H) ∈ D) :
    StarSubalgebra ℂ (H →L[ℂ] H) where
  carrier := D
  mul_mem' := D.mul_mem
  add_mem' := D.add_mem
  star_mem' := D.star_mem'
  algebraMap_mem' z := by
    have real (t : ℝ) : algebraMap ℂ (H →L[ℂ] H) (t : ℂ) ∈ D := by
      change algebraMap ℂ (H →L[ℂ] H) (algebraMap ℝ ℂ t) ∈ D
      rw [← IsScalarTower.algebraMap_apply ℝ ℂ]
      exact D.algebraMap_mem t
    rw [← Complex.re_add_im z,map_add,map_mul]
    apply D.add_mem (real _)
    apply D.mul_mem (real _)
    rw [Algebra.algebraMap_eq_smul_one]
    exact h

def complexSector (W : ℝ → Phase I → H →L[ℂ] H) (t : ℝ) : StarSubalgebra ℂ (H →L[ℂ] H) :=
  complexify (StarAlgebra.adjoin ℝ ({Complex.I • (1 : H →L[ℂ] H)} ∪ range (W t)))
    (StarAlgebra.subset_adjoin ℝ _ (Or.inl rfl))

variable {l h t : ℝ} {a : ℝ → ℝ} {freqSq : I → ℝ} {V : I → ℝ → ℝ}
  {W : ℝ → Phase I → H →L[ℂ] H}

theorem von_neumann_field (ca : ContinuousOn a (Icc l h))
    (ha : ∀ u ∈ Icc l h, 0 < a u) (cv : ∀ i, ContinuousOn (V i) (Icc l h))
    (rel : OnSolutions (reciprocal a) (stiffness a freqSq V) l h W)
    {J K : Type*} {ω η : Input (H →L[ℂ] H)} {x : Pile J H} {y : Pile K H}
    (hx : Implements ω x) (hy : Implements η y) (ht : t ∈ Icc l h) :
    let E := quantum ω η
    let S := sector W {Complex.I • (1 : H →L[ℂ] H)} l
    let M := generated (complexSector W t)
    EqOn (profile E S) (profile E M) (Ioo 0 1) ∧
    (∀ ν, total E S ν = total E M ν) ∧ kosaki E S = kosaki E M := by
  dsimp only
  rw [← equal_sector ca ha cv rel _ ht]
  exact same_information (complexSector W t) hx hy

end Unified.Amplify
