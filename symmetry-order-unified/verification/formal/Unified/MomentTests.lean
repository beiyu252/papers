import Unified.MatrixTests

/-! Polynomial tests use full complex traces. No assumption about
how the generator acts on other Hermitian matrices is needed. -/
noncomputable section
namespace Unified.FiniteTests

open Set SymmetryOrderLaw Matrix Contact Module
open scoped Matrix.Norms.Operator

variable {D : Type} [AddCommGroup D] [Module ℝ D] [FiniteDimensional ℝ D]
  {F : Type} [AddCommGroup F] [Module ℝ F] [FiniteDimensional ℝ F]

variable {I : Type} [Fintype I] [DecidableEq I]

variable {X Y : Mat I} {L : Mat I →ₗ[ℝ] Mat I}

theorem drift_iff : Stationary L X ↔
    X.IsHermitian ∧ ∀ n : ℕ, (X ^ n * L X).trace = 0 := by
  constructor
  · rintro ⟨h,v⟩
    refine ⟨h,fun n => ?_⟩
    rw [block_expansion h,Matrix.sum_mul,Matrix.trace_sum]
    exact Finset.sum_eq_zero fun r hr => by
      rw [Matrix.smul_mul,Matrix.trace_smul,v r hr,smul_zero]
  · rintro ⟨h,z⟩
    refine ⟨h,fun r hr => ?_⟩
    have v (a : ℂ) : reading (block h r) (a • L X) = 0 := by
      apply interpolate_zero h _ _ hr
      intro n
      rw [reading,Matrix.mul_smul,Matrix.trace_smul,z n,smul_zero,Complex.zero_re]
    have re := v 1
    rw [one_smul] at re
    have im := v Complex.I
    rw [reading,Matrix.mul_smul,Matrix.trace_smul,smul_eq_mul,
      Complex.I_mul_re,neg_eq_zero] at im
    exact Complex.ext re im

def Matches (X Y : Mat I) : Prop :=
  X.IsHermitian ∧ ∀ n : ℕ, (X ^ n).trace = (Y ^ n).trace

omit [DecidableEq I] in
theorem real_part (h : X.IsHermitian) : X.trace.im = 0 :=
  Complex.conj_eq_iff_im.mp ((Matrix.trace_conjTranspose X).symm.trans
    (congrArg Matrix.trace h))

theorem matches_iff (v : State X) (w : State Y) :
    Matches X Y ↔ sameSpectrum (⟨_,v⟩ : Snapshot I) ⟨_,w⟩ := by
  constructor
  · rintro ⟨_,h⟩
    apply same_multiplicity
    intro n
    change ∑ i, v.1.1.eigenvalues i ^ n = ∑ i, w.1.1.eigenvalues i ^ n
    rw [← trace_moment v.1.1,← trace_moment w.1.1,h]
  · intro e
    refine ⟨v.1.1,fun n => Complex.ext ?_ ?_⟩
    · rw [trace_moment v.1.1,trace_moment w.1.1]
      exact powers_of_multiplicity _ _ e n
    · rw [real_part (v.1.1.pow n),real_part (w.1.1.pow n)]

variable {K : Type} {A : K → D → Mat I}

theorem select_drift (ha : ∀ t, Vector (A t))
    (g : D →ₗ[ℝ] End ℝ (Mat I)) :
    ∃ T : Set K, T.Finite ∧ ∀ x : D,
      (∀ t ∈ T, Stationary (g x) (A t x)) → ∀ t, Stationary (g x) (A t x) := by
  simp only [drift_iff]
  exact select_tests ha (r := fun t x n => ((A t x)^n * g x (A t x)).trace)
    fun t n => (((ha t).entries.pow n).mul (step (ha t) g).entries).trace

theorem select_spectrum (ha : ∀ t, Vector (A t)) (b : K) :
    ∃ T : Set K, T.Finite ∧ ∀ x : D,
      (∀ t ∈ T, Matches (A t x) (A b x)) → ∀ t, Matches (A t x) (A b x) := by
  have p := select_tests ha
    (r := fun t x (n : ℕ) => ((A t x)^n).trace - ((A b x)^n).trace)
    (fun t n => ((ha t).entries.pow n).trace.sub ((ha b).entries.pow n).trace)
  simpa only [Matches,sub_eq_zero] using p

end Unified.FiniteTests
