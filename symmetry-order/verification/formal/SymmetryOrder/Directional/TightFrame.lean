import SymmetryOrder.Directional.Distances

noncomputable section

open Real

namespace SymmetryOrder.Directional.Axes

/-!
# Exact frame norm and extremal conditioning

The squared frame metric controls every entry and distinguishes
the trace from trace-free deformation.
-/

theorem energy (K : Six ℝ) :
    square (read K) = (9*theta K^2+2*frobenius K)/15 := by
  rw [split]
  simp [frobenius,shear,theta]
  ring

theorem norm (K : Six ℝ) :
    frobenius K = 5/4 * (∑ i, read K i ^ 2) - (∑ i, read K i)^2/8 := by
  have e := energy K
  rw [square,← average] at e
  linarith

theorem frobenius_nn (K : Six ℝ) : 0 ≤ frobenius K := by
  unfold frobenius
  positivity

theorem conditioning (K : Six ℝ) :
    2/15*frobenius K ≤ square (read K) ∧ square (read K) ≤ frobenius K/3 := by
  have he : frobenius K = 3*theta K^2+frobenius (shear K) := by
    simp [theta,frobenius,shear]
    ring
  constructor <;>
    linarith only [he,energy K,sq_nonneg (theta K),frobenius_nn (shear K)]

theorem linear (K H : Six ℝ) : read (K-H) = read K - read H := by
  funext i
  fin_cases i <;> simp [read] <;> ring

theorem norm_decode (x y : Six ℝ) :
    frobenius (decode x-decode y) =
      5/4 * (∑ i, (x i-y i)^2) - (∑ i, (x i-y i))^2/8 := by
  rw [norm,linear,onto,onto]
  rfl

theorem axis_norm (K : Six ℝ) (i : Fin 6) :
    K i ^ 2 ≤ frobenius K := by
  fin_cases i <;> simp [frobenius] <;>
    linarith only [sq_nonneg (K 0),sq_nonneg (K 1),sq_nonneg (K 2),
      sq_nonneg (K 3),sq_nonneg (K 4),sq_nonneg (K 5)]

end SymmetryOrder.Directional.Axes
