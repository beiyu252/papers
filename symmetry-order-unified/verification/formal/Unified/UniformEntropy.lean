import Unified.AffineDetection
import Unified.AnalyticSubfamily
import Unified.GenericEntropy

/-! Reduced uniform bound, still requiring legality only at the
sample times. The two scalar checks control non-Hermitian or
non-normalized trajectories. -/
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

def threshold (d : ℕ) := max (4*d^2) (d^4)

theorem threshold_eq {d : ℕ} (hd : 2 ≤ d) : threshold d = d^4 := by
  apply max_eq_right
  have h : 4 ≤ d^2 := by nlinarith
  nlinarith [Nat.mul_le_mul_right (d^2) h]

variable [Nonempty I]

omit [Fintype J] in
theorem bad_subset : Bad I J ⊆
    (scalarBad (firstSlot I) 0 J ∪ scalarBad (firstSlot I) 1 J) ∪
      restricted (includeModel (I := I)) J := by
  rintro t ⟨L,A,c,d,n,h⟩
  by_cases b : t ∈ scalarBad (firstSlot I) 0 J ∪ scalarBad (firstSlot I) 1 J
  · exact Or.inl b
  have a := affine_of_samples (fun e => b (Or.inl e)) (fun e => b (Or.inr e))
    d (fun j => (h j).choose)
  let p : Reduced I := (reduceOp L,encode (A 0),c)
  have eq : curve (includeModel p) = A := reduced_solution d a c
  refine Or.inr ⟨p,?_,?_⟩
  · rwa [eq]
  · rw [eq]
    exact h

theorem uniform_dimension :
    dimH (Bad I J) ≤ threshold (Fintype.card I) := by
  refine (dimH_mono bad_subset).trans ?_
  rw [dimH_union,dimH_union]
  have e : 2 * size I = 4 * Fintype.card I ^ 2 := by unfold size; ring
  have s (r : ℝ) : dimH (scalarBad (firstSlot I) r J) ≤ threshold (Fintype.card I) := by
    refine scalar_bound.trans ?_
    rw [e]
    exact Nat.cast_le.mpr (le_max_left _ _)
  apply max_le (max_le (s 0) (s 1))
  letI o : FiniteDimensional ℝ (Operator I) := inferInstance
  letI y : FiniteDimensional ℝ (Outputs I × ℝ) := inferInstance
  letI z : FiniteDimensional ℝ (Reduced I) := by unfold Reduced; infer_instance
  refine (restricted_bound (I := I) (P := Reduced I) (J := J)
    (include_analytic (I := I))).trans ?_
  rw [reduced_dimension]
  exact Nat.cast_le.mpr (le_max_right _ _)

theorem null_dense {S : Set (J → ℝ)} {N : ℕ} (h : dimH S ≤ N)
    (size : N < Fintype.card J) : volume S = 0 ∧ Dense Sᶜ := by
  have lt : dimH S < Fintype.card J := lt_of_le_of_lt h (by exact_mod_cast size)
  constructor
  · rw [← hausdorffMeasure_pi_real]
    have t : dimH S < ((Fintype.card J : NNReal) : ℝ≥0∞) := by simpa using lt
    simpa using hausdorffMeasure_of_dimH_lt t
  · apply dense_compl_of_dimH_lt_finrank
    rwa [finrank_pi]

theorem uniform_generic (h : threshold (Fintype.card I) < Fintype.card J) :
    volume (Bad I J) = 0 ∧ Dense (Bad I J)ᶜ :=
  null_dense uniform_dimension h

end Unified.Incidence
