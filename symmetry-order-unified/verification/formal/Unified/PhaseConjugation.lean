import Unified.DiagonalFlow

/-! Unitary conjugacy supplies positivity and equality of every
power trace at the requested times. -/
noncomputable section
namespace Unified.Lower

open Set Filter Topology Matrix SymmetryOrderLaw Contact Module Incidence
open scoped Matrix.Norms.Operator ComplexOrder

variable {I : Type} [Fintype I] [DecidableEq I]

def phases (I : Type) [Fintype I] [DecidableEq I] (t : ℝ) : Mat I :=
  diagonal (fun i => wave (pitch i) t)

theorem phase_right (t : ℝ) : phases I t * (phases I t)ᴴ = 1 := by
  rw [phases,diagonal_conjTranspose,diagonal_mul_diagonal,← diagonal_one]
  apply congrArg diagonal
  funext i
  rw [Pi.star_apply,← wave_neg,← wave_add,add_neg_cancel,wave_zero]

theorem phase_left (t : ℝ) : (phases I t)ᴴ * phases I t = 1 := by
  rw [phases,diagonal_conjTranspose,diagonal_mul_diagonal,← diagonal_one]
  apply congrArg diagonal
  funext i
  rw [Pi.star_apply,← wave_neg,← wave_add,neg_add_cancel,wave_zero]

def rotating (I : Type) [Fintype I] [DecidableEq I] (t : ℝ) : (Mat I)ˣ :=
  ⟨phases I t,(phases I t)ᴴ,phase_right _,phase_left _⟩

theorem conjugate (X : Mat I) (t : ℝ) :
    spin t X = phases I t * X * (phases I t)ᴴ := by
  apply Matrix.ext
  intro i j
  rw [spin_entry,phases,diagonal_conjTranspose,mul_diagonal,diagonal_mul,
    Pi.star_apply,← wave_neg,gap,sub_eq_add_neg,wave_add]
  ring

theorem spin_one (t : ℝ) : spin t (1 : Mat I) = 1 := by
  rw [conjugate,Matrix.mul_one,phase_right]

theorem spin_trace (X : Mat I) (n : ℕ) (t : ℝ) :
    ((spin t X)^n).trace = (X^n).trace := by
  rw [conjugate]
  change ((↑(rotating I t) * X * ↑(rotating I t)⁻¹)^n).trace = _
  rw [Units.conj_pow,Matrix.trace_units_conj]

theorem spin_positive {X : Mat I} (h : X.PosSemidef) (t : ℝ) : (spin t X).PosSemidef := by
  rw [conjugate]
  exact h.mul_mul_conjTranspose_same _

theorem rigid_spin {X : Mat I} (h : ∀ t, State (spin t X)) :
    Rigid (fun t => spin t X) := by
  refine ⟨h,fun s t => ?_⟩
  apply same_multiplicity
  intro n
  rw [← trace_moment (h s).1.1,← trace_moment (h t).1.1,spin_trace,spin_trace]

end Unified.Lower
