import SymmetryOrder.Directional.Objectivity
import SymmetryOrder.Directional.Cofactor
import SymmetryOrder.Directional.Gains
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

noncomputable section

open Real

namespace SymmetryOrder.Kasner.Spectrum

/-!
# Nonlinear direction experiment for every real symmetric 3 by 3 tensor

The tensor is assembled from marked rulers. All subsequent operations are
on the apparatus side, before selecting a common prediction template.
-/

open Directional Directional.Axes Matrix

def bend (a : ℝ) (K : Six ℝ) : Six ℝ :=
  pack (K 0+a*(K 0^2+K 3^2+K 5^2)) (K 1+a*(K 1^2+K 3^2+K 4^2))
    (K 2+a*(K 2^2+K 4^2+K 5^2)) (K 3+a*((K 0+K 1)*K 3+K 4*K 5))
    (K 4+a*((K 1+K 2)*K 4+K 3*K 5)) (K 5+a*((K 0+K 2)*K 5+K 3*K 4))

set_option maxHeartbeats 700000 in
theorem matrix (a : ℝ) (K : Six ℝ) :
    mat (bend a K) = mat K + a • (mat K * mat K) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [mat,bend] <;> ring_nf <;> simp

theorem centered (K : Six ℝ) :
    mat (shear K) = mat K - theta K • (1 : Mat) := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [mat,shear]

theorem traceless {H : Six ℝ} (h : theta H = 0) : H 2 = -H 0-H 1 := by
  unfold theta at h
  linarith only [h]

set_option maxHeartbeats 1600000 in
theorem response {H : Six ℝ} (h : theta H = 0) (a : ℝ) :
    15 * square (read (bend a H)) =
      2 * Axes.frobenius H + 12*a*(mat H).det + 2*a^2*(Axes.frobenius H)^2 := by
  rw [Axes.energy,Matrix.det_fin_three]
  simp [theta,bend,Axes.frobenius,mat,traceless h]
  ring

def poly (m v d z : ℝ) := (z-m)^3 - v*(z-m)/2 - d

theorem centered_det {H : Six ℝ} (h : theta H = 0) (x : ℝ) :
    (x • (1 : Mat) - mat H).det =
      x^3 - Axes.frobenius H*x/2 - (mat H).det := by
  simp [Matrix.det_fin_three,mat,Axes.frobenius,traceless h]
  ring

theorem polynomial (K : Six ℝ) (z : ℝ) :
    (z • (1 : Mat) - mat K).det =
      poly (theta K) (Axes.frobenius (shear K)) (mat (shear K)).det z := by
  have e : z • (1 : Mat) - mat K = (z-theta K) • (1 : Mat) - mat (shear K) := by
    rw [centered,sub_smul]
    abel
  rw [e,centered_det (trace_free K),poly]

def shifted (K : Six ℝ) :=
  pack (K 0-1) (K 1-1) (K 2-1) (K 3) (K 4) (K 5)

theorem shift (K : Six ℝ) :
    square (read (shifted K)) = 1 + square (read K) - 2*theta K := by
  rw [Axes.energy,Axes.energy]
  simp [shifted,theta,Axes.frobenius]
  ring

end SymmetryOrder.Kasner.Spectrum
