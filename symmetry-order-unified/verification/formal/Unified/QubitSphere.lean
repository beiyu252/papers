import Unified.FiniteLifetime

/-! A unit vector on the Bloch sphere gives a rank-one projection.
The proof uses the square and trace, including the zero eigenvalue. -/
noncomputable section
namespace Unified.ShortExamples

open Set Filter Topology Matrix SymmetryOrderLaw Contact Window Realization
open scoped Matrix.Norms.Operator ComplexOrder

def qubit (x y z : ℝ) : Two :=
  !![((1 + x : ℂ)/2), ((y : ℂ) + z*Complex.I)/2;
     ((y : ℂ) - z*Complex.I)/2, (1 - x : ℂ)/2]

theorem hermitian (x y z : ℝ) : (qubit x y z).IsHermitian := by
  apply Matrix.ext
  intro i j
  fin_cases i <;> fin_cases j <;>
    simp [qubit,Matrix.conjTranspose_apply,sub_eq_add_neg]

theorem qubit_trace (x y z : ℝ) : (qubit x y z).trace = 1 := by
  rw [trace_fin_two]
  simp [qubit]
  ring

variable {x y z : ℝ}

theorem idempotent (h : x^2 + y^2 + z^2 = 1) :
    qubit x y z * qubit x y z = qubit x y z := by
  have e : (x : ℂ)^2 + (y : ℂ)^2 + (z : ℂ)^2 = 1 := by exact_mod_cast h
  rw [qubit,Matrix.mul_fin_two]
  apply Matrix.ext
  intro i j
  fin_cases i <;> fin_cases j <;> simp
  · linear_combination (norm := ring) e / 4 - (z : ℂ)^2/4 * Complex.I_sq
  · ring
  · ring
  · linear_combination (norm := ring) e / 4 - (z : ℂ)^2/4 * Complex.I_sq

theorem pure_state (h : x^2 + y^2 + z^2 = 1) : State (qubit x y z) := by
  have v := posSemidef_conjTranspose_mul_self (qubit x y z)
  rw [show (qubit x y z)ᴴ = _ from hermitian x y z,idempotent h] at v
  exact ⟨v,by rw [qubit_trace,Complex.one_re]⟩

theorem pure_moment (h : x^2 + y^2 + z^2 = 1) (n : ℕ) :
    ((qubit x y z)^(n+1)).trace = 1 := by
  have e : qubit x y z ^ (n+1) = qubit x y z := by
    induction n with
    | zero => exact pow_one _
    | succ n ih => rw [pow_succ,ih,idempotent h]
  rw [e,qubit_trace]

end Unified.ShortExamples
