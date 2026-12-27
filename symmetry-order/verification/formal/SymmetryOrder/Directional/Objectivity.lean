import SymmetryOrder.Directional.TightFrame
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Data.Fin.VecNotation

noncomputable section

open Real

namespace SymmetryOrder.Directional.Axes

open Matrix

/-!
# Frame independence without integrating over a continuum of rods
-/

abbrev Mat := Matrix (Fin 3) (Fin 3) ℝ

def mat (K : Six ℝ) : Mat :=
  Matrix.of ![![K 0,K 3,K 5],![K 3,K 1,K 4],![K 5,K 4,K 2]]

theorem traces (K : Six ℝ) :
    (mat K).trace = 3*theta K ∧ (mat K * mat K).trace = frobenius K := by
  simp [trace,mat,Fin.sum_univ_three,theta,frobenius]
  constructor <;> ring

theorem matrix_rule (K : Six ℝ) :
    square (read K) = ((mat K).trace^2+2*(mat K * mat K).trace)/15 := by
  rw [energy,(traces K).1,(traces K).2]
  ring

theorem rotate {K H : Six ℝ} {R : Mat} (h : R * Rᵀ = 1)
    (e : mat H = Rᵀ * mat K * R) :
    theta H = theta K ∧ frobenius (shear H) = frobenius (shear K) ∧
      square (read H) = square (read K) := by
  have inv (T : Mat) : (Rᵀ * T * R).trace = T.trace := by
    rw [Matrix.trace_mul_comm (Rᵀ * T) R,← Matrix.mul_assoc,h,one_mul]
  have eq : (Rᵀ * mat K * R) * (Rᵀ * mat K * R) = Rᵀ * (mat K * mat K) * R := by
    simp only [Matrix.mul_assoc]
    rw [← Matrix.mul_assoc R Rᵀ,h,one_mul]
  have he : theta H = theta K := by
    have a := (traces H).1
    rw [e,inv,(traces K).1] at a
    linarith
  have ha : square (read H) = square (read K) := by
    rw [matrix_rule,matrix_rule,e,eq,inv,inv]
  refine ⟨he,?_,ha⟩
  rw [split,split,he] at ha
  linarith

end SymmetryOrder.Directional.Axes
