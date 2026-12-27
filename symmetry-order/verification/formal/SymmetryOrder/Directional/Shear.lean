import SymmetryOrder.Directional.Icosahedron

noncomputable section

open Real

namespace SymmetryOrder.Directional.Axes

/-!
# Expansion and shear from a common six-channel trial

All quantities here are dimensionless. The tensor is multiplied by
a reference length before encoding. The average is an average of
squares, not a square of an averaged directional rate.
-/

def square (x : Six ℝ) := (∑ i, x i ^ 2) / 6
def theta (K : Six ℝ) := (K 0+K 1+K 2)/3
def frobenius (K : Six ℝ) :=
  K 0^2 + K 1^2 + K 2^2 + 2*(K 3^2 + K 4^2 + K 5^2)
def shear (K : Six ℝ) : Six ℝ :=
  pack (K 0 - theta K) (K 1 - theta K) (K 2 - theta K) (K 3) (K 4) (K 5)

theorem six (f : Fin 6 → ℝ) :
    (∑ i, f i) = f 0 + f 1 + f 2 + f 3 + f 4 + f 5 :=
  Fin.sum_univ_six f

theorem nn (x : Six ℝ) : 0 ≤ square x :=
  div_nonneg (Finset.sum_nonneg fun _ _ => sq_nonneg _) (by norm_num)

theorem null (x : Six ℝ) : square x = 0 ↔ x = 0 := by
  rw [square,div_eq_zero_iff,or_iff_left (by norm_num : (6:ℝ) ≠ 0),
    Finset.sum_eq_zero_iff_of_nonneg (fun i _ => sq_nonneg (x i))]
  simp [funext_iff]

theorem average (K : Six ℝ) : (∑ i, read K i) / 6 = theta K := by
  rw [six]
  simp [read,theta,p,q]
  ring

theorem split (K : Six ℝ) :
    square (read K) = theta K^2 + 2/15 * frobenius (shear K) := by
  rw [square,six]
  simp [read,theta,frobenius,shear,p,q]
  ring_nf
  rw [g_sq]
  ring

theorem zero (K : Six ℝ) : square (read K) = 0 ↔ K = 0 := by
  rw [null]
  constructor
  · intro h
    rw [← inverse K,h]
    funext i
    fin_cases i <;> simp [decode,mean,diag,cross]
  · intro h
    rw [h]
    funext i
    fin_cases i <;> simp [read]

theorem trace_free (K : Six ℝ) : theta (shear K) = 0 := by
  simp [theta,shear]
  ring

theorem directional (K : Six ℝ) {x y z : ℝ} (h : x^2+y^2+z^2=1) :
    ray K x y z = theta K + ray (shear K) x y z := by
  simp [ray,shear]
  linarith only [congrArg (fun a => a * theta K) h]

end SymmetryOrder.Directional.Axes
