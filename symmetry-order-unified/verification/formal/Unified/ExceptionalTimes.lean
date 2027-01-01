import Unified.IsolatedSamples

/-! The projected analytic incidence set is exactly the set of
schedules failing the entropy test in a fixed dimension. -/
noncomputable section
namespace Unified.Incidence

open Set Filter Topology Metric MeasureTheory Module
open scoped ENNReal ContDiff

variable {P E : Type} [NormedAddCommGroup P] [NormedSpace ℝ P]
  [NormedAddCommGroup E] [NormedSpace ℝ E]

open Matrix SymmetryOrderLaw Contact
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]

variable {J : Type} [Fintype J]

def Bad (I J : Type) [Fintype I] [DecidableEq I] : Set (J → ℝ) :=
  {t | ∃ (L : Mat I →ₗ[ℝ] Mat I) (A : ℝ → Mat I) (c : ℝ),
     Follows L A ∧ ¬ Rigid A ∧ ∀ j, Reading (A (t j)) c}

def times (z : Joint I J) (j : J) := (z.2 j).1

theorem times_lip : LipschitzWith 1 (times (I := I) (J := J)) := by
  apply LipschitzWith.of_dist_le_mul
  intro z y
  rw [NNReal.coe_one,one_mul]
  exact (dist_pi_le_iff (dist_nonneg (x := z) (y := y))).mpr fun j =>
    (le_max_left _ _).trans
      ((dist_le_pi_dist z.2 y.2 j).trans (le_max_right _ _))

omit [Fintype J] in
theorem to_model {L : Mat I →ₗ[ℝ] Mat I} {A : ℝ → Mat I}
    (d : Follows L A) (c : ℝ) : curve (L.toContinuousLinearMap,A 0,c) = A := by
  rw [determined]
  exact (solution_eq_linearFlow d).symm

theorem projection : Bad I J = times '' incidence I J := by
  ext t
  constructor
  · rintro ⟨L,A,c,d,n,h⟩
    let p : Model I := (L.toContinuousLinearMap,A 0,c)
    let x := fun j => (h j).choose.1.1.eigenvalues
    let z : Joint I J := (p,fun j => (t j,x j,fun i => Real.log (x j i)))
    have e : curve p = A := to_model d c
    refine ⟨z,⟨?_,fits_iff.mpr ?_⟩,rfl⟩
    · change ¬ Rigid (curve p)
      rwa [e]
    · intro j
      change residual (curve p (t j)) c (x j) _ = 0
      rw [e]
      exact complete (h j)
  · rintro ⟨z,⟨hn,q⟩,rfl⟩
    exact ⟨_,_,_,ode z.1,hn,fun j => (sound (fits_iff.mp q j)).1⟩

def budget (d : ℕ) := 4*d^4 + 2*d^2 + 1

theorem finite_model (I : Type) [Fintype I] [DecidableEq I] :
    FiniteDimensional ℝ (Model I) := by
  letI : FiniteDimensional ℝ (Mat I →L[ℝ] Mat I) :=
    by infer_instance
  unfold Model
  infer_instance

attribute [local instance] finite_model

theorem model_dimension (I : Type) [Fintype I] [DecidableEq I] :
    finrank ℝ (Model I) = budget (Fintype.card I) := by
  have e : finrank ℝ (Mat I →L[ℝ] Mat I) =
      finrank ℝ (Mat I) * finrank ℝ (Mat I) := by
    rw [← (LinearMap.toContinuousLinearMap (𝕜 := ℝ) (E := Mat I)
      (F' := Mat I)).finrank_eq]
    exact Module.finrank_linearMap ℝ ℝ (Mat I) (Mat I)
  unfold Model
  rw [finrank_prod,finrank_prod,e,finrank_self]
  unfold Mat
  rw [finrank_matrix,
    Complex.finrank_real_complex,budget]
  ring

theorem exceptional_dimension [Nonempty I] :
    dimH (Bad I J) ≤ budget (Fintype.card I) := by
  rw [projection,← model_dimension]
  exact (times_lip.dimH_image_le _).trans isolated_incidence.dimension

end Unified.Incidence
