import Unified.SliceWitness

/-! A common set of good schedules, with the same parameters
removed even when the two chosen matrices have symmetries. -/
noncomputable section
namespace Unified.Incidence

open Set Filter Topology Metric MeasureTheory Module
open scoped ENNReal ContDiff

open Matrix SymmetryOrderLaw Contact
open scoped ComplexOrder Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]

variable {J : Type} [Fintype J]


open SymmetryOrder.Kraus (mixed)
variable {L : End ℝ (Mat I)} {A : ℝ → Mat I} {t : J → ℝ}

def sliceThreshold (d : ℕ) := max (4*d^2) (d^4+1-d^2)

variable [Nonempty I]

omit [Fintype J] in
theorem slice_cover (a : I) : Bad I J ⊆
    (scalarBad (firstSlot I) 0 J ∪ scalarBad (firstSlot I) 1 J) ∪
      restricted (inSlice a) J := by
  rintro t ⟨L,A,c,d,n,h⟩
  by_cases b : t ∈ scalarBad (firstSlot I) 0 J ∪ scalarBad (firstSlot I) 1 J
  · exact Or.inl b
  have v := affine_of_samples (fun e => b (Or.inl e)) (fun e => b (Or.inr e))
    d (fun j => (h j).choose)
  exact Or.inr (in_slice a d v n h)

theorem limit_parameters {P : Type} [NormedAddCommGroup P] [NormedSpace ℝ P]
    [FiniteDimensional ℝ P] {q : P → Model I} (S : Submodule ℝ P)
    (ha : ∀ p, AnalyticAt ℝ q p) :
    dimH (restricted (fun p : S => q p.val) J) ≤ finrank ℝ S :=
  restricted_bound (q := fun p : S => q p.val) (fun p =>
    (ha p.val).comp (S.subtypeL.analyticAt p))

set_option synthInstance.maxHeartbeats 80000 in
theorem slice_bound : dimH (Bad I J) ≤ sliceThreshold (Fintype.card I) := by
  obtain ⟨a⟩ := (inferInstance : Nonempty I)
  refine (dimH_mono (slice_cover a)).trans ?_
  rw [dimH_union,dimH_union]
  have e : 2 * size I = 4 * Fintype.card I ^ 2 := by unfold size; ring
  have s (r : ℝ) : dimH (scalarBad (firstSlot I) r J) ≤ sliceThreshold (Fintype.card I) := by
    refine scalar_bound.trans ?_
    rw [e]
    exact Nat.cast_le.mpr (le_max_left _ _)
  apply max_le (max_le (s 0) (s 1))
  letI o : FiniteDimensional ℝ (Operator I) := inferInstance
  letI y : FiniteDimensional ℝ (Outputs I × ℝ) := inferInstance
  letI z : FiniteDimensional ℝ (Reduced I) := by unfold Reduced; infer_instance
  refine (limit_parameters (J := J) (Slice a) (include_analytic (I := I))).trans ?_
  have k := slice_dimension a
  rw [show finrank ℝ (Slice a) = Fintype.card I ^ 4 + 1 - Fintype.card I ^ 2 by omega]
  exact Nat.cast_le.mpr (le_max_right _ _)

theorem slice_generic (h : sliceThreshold (Fintype.card I) < Fintype.card J) :
    volume (Bad I J) = 0 ∧ Dense (Bad I J)ᶜ :=
  null_dense slice_bound h

end Unified.Incidence
