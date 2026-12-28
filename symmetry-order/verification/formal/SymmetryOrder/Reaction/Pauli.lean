import SymmetryOrder.Reaction.Vectors
import SymmetryOrder.Prediction.MatrixStates
import Mathlib.Tactic.FinCases

noncomputable section

namespace SymmetryOrder.Reaction.Pauli

open Matrix Prediction
open scoped ComplexOrder

/-!
# The quantum source in matrix coordinates

The chosen order of the two levels fixes the sign of the y component.
The positivity proof uses ρ = ρ² + det(ρ) I, with no division by ρ.
-/

abbrev Q := Kraus.Mat (Fin 2)

def op (a : ℝ) (v : Tri) : Q :=
  !![a+v.2.2, v.1-Complex.I*v.2.1; v.1+Complex.I*v.2.1, a-v.2.2]

def stateMatrix (r : Tri) : Q := (1/2:ℝ) • op 1 r

theorem hermitian (a : ℝ) (v : Tri) : (op a v)ᴴ = op a v := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [op,sub_eq_add_neg]

theorem normalized (r : Tri) : trace (stateMatrix r) = 1 := by
  apply Complex.ext <;>
    simp [trace,Fin.sum_univ_two,stateMatrix,op,Complex.real_smul]
  ring

theorem mixture (r : Tri) :
    stateMatrix r = (stateMatrix r)ᴴ * stateMatrix r +
      ((1-norm2 r)/4:ℝ) • (1 : Q) := by
  apply Matrix.ext
  intro i j
  apply Complex.ext <;> fin_cases i <;> fin_cases j <;>
    simp [stateMatrix,op,Matrix.mul_apply,Fin.sum_univ_two,Complex.real_smul,
      sq_components,pow_two] <;> ring

theorem positive {r : Tri} (h : ball r) : (stateMatrix r).PosSemidef := by
  have p : 0 ≤ (1-norm2 r)/4 := div_nonneg (sub_nonneg.mpr h) (by norm_num)
  exact (mixture r).symm ▸
    (posSemidef_conjTranspose_mul_self (stateMatrix r)).add
      ((PosSemidef.one : (1:Q).PosSemidef).smul p)

def prepare (r : Tri) (h : ball r) := MatrixStates.state (stateMatrix r) (positive h) (normalized r)

theorem expectation (r : Tri) (h : ball r) (P : Meter) :
    (prepare r h).ev (op P.a P.v) = P.mean r := by
  change (trace (stateMatrix r * op P.a P.v)).re = _
  simp [stateMatrix,op,trace,Fin.sum_univ_two,Complex.real_smul,
    Meter.mean,inner3]
  ring

theorem square (a : ℝ) (v : Tri) :
    op a v * op a v = op (a^2+norm2 v) ((2*a:ℝ) • v) := by
  apply Matrix.ext
  intro i j
  apply Complex.ext <;> fin_cases i <;> fin_cases j <;>
    simp [op,Matrix.mul_apply,Fin.sum_univ_two,sq_components,pow_two] <;> ring

theorem second (r : Tri) (h : ball r) (P : Meter) (b : ℝ) :
    (prepare r h).ev (op (P.a-b) P.v * op (P.a-b) P.v) = P.raw r b := by
  rw [square,expectation r h ⟨_,_⟩]
  simp [Meter.mean,Meter.raw,inner3]
  ring

theorem shifted (a b : ℝ) (v : Tri) :
    op (a-b) v = op a v - b • (1:Q) := by
  apply Matrix.ext
  intro i j
  fin_cases i <;> fin_cases j <;>
    simp [op,Complex.real_smul] <;> ring

set_option maxHeartbeats 800000 in
theorem commutator (r : Tri) (a : ℝ) (v : Tri) :
    (-Complex.I) • (op a v * stateMatrix r - stateMatrix r * op a v) =
      (1/2:ℝ) • op 0 (turn v r) := by
  apply Matrix.ext
  intro i j
  apply Complex.ext <;> fin_cases i <;> fin_cases j <;>
    simp [stateMatrix,op,Complex.real_smul,
      turn,wedge] <;> ring

end SymmetryOrder.Reaction.Pauli
