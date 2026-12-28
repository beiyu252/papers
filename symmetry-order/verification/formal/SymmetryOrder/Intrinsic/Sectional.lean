import SymmetryOrder.Intrinsic.Balance
import Mathlib.LinearAlgebra.Matrix.Adjugate

noncomputable section

open Real Matrix

namespace SymmetryOrder.Intrinsic

open Directional.Axes

/-!
# Spatial curvature and the second compound of the rate tensor

C is the spatial sectional curvature operator in the Hodge-dual
frame. H is the symmetric normal rate, in fixed reference units.
The detector takes no mass or sweep as input.
-/

def gauss (C H : Six ℝ) : Six ℝ := C + cof H

theorem sectional_value (C H : Six ℝ) (x y z u v w : ℝ) :
    ray (gauss C H) (y*w-z*v) (z*u-x*w) (x*v-y*u) =
    ray C (y*w-z*v) (z*u-x*w) (x*v-y*u) +
      (ray H x y z * ray H u v w - pair H x y z u v w ^ 2) := by
  rw [general]
  simp [gauss,ray]
  ring

def trace3 (B : Six ℝ) := B 0 + B 1 + B 2

def spread (B : Six ℝ) := (6/5) * Directional.Axes.frobenius (shear B)

theorem spread_nn (B : Six ℝ) : 0 ≤ spread B := by
  unfold spread Directional.Axes.frobenius
  positivity

def rays (B : Six ℝ) : Six ℝ := fun j => 3 * read B j

def biased (B : Six ℝ) (a : ℝ) : Six ℝ := fun j => rays B j + a

theorem scalar (B : Six ℝ) (a : ℝ) :
    square (biased B a) = (trace3 B + a)^2 + spread B := by
  have mix : square (biased B a) = 9*square (read B) + 6*a*((∑ j, read B j)/6) + a^2 := by
    simp only [square,biased,rays,six]
    ring
  rw [mix,Directional.Axes.split,average,spread,trace3,theta]
  ring

theorem read_sum (C H : Six ℝ) (i : Fin 6) :
    read (gauss C H) i = read C i + read (cof H) i := by
  fin_cases i <;> simp [gauss,Directional.Axes.read] <;> ring

theorem read_three (H : Six ℝ) (i : Fin 6) :
    read ((3:ℝ) • H) i = 3*read H i := by
  fin_cases i <;> simp [Directional.Axes.read] <;> ring

theorem zero_test (B : Six ℝ) : trace3 B = 0 ∧ spread B = 0 ↔ B = 0 := by
  have e : spread B = 0 ↔ Directional.Axes.frobenius (shear B) = 0 := by
    simp [spread]
  rw [e,← Directional.Axes.zero B,Directional.Axes.split,theta,trace3]
  constructor
  · rintro ⟨a,b⟩
    rw [a,b]
    norm_num
  intro h
  have n : 0 ≤ Directional.Axes.frobenius (shear B) := by
    unfold Directional.Axes.frobenius; positivity
  constructor <;> nlinarith [sq_nonneg (B 0+B 1+B 2)]

theorem cof_matrix (H : Six ℝ) : mat (cof H) = (mat H).adjugate := by
  rw [Matrix.adjugate_fin_three]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [mat,cof] <;> ring

theorem mat_gauss (C H : Six ℝ) :
    mat (gauss C H) = mat C + (mat H).adjugate := by
  rw [← cof_matrix]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [mat,gauss]

theorem equivariant {R : Mat} {C C' H H' : Six ℝ} (orth : R*Rᵀ = 1)
    (hc : mat C' = Rᵀ * mat C * R) (hh : mat H' = Rᵀ * mat H * R) :
    mat (gauss C' H') = Rᵀ * mat (gauss C H) * R := by
  have hr : R.adjugate = R.det • Rᵀ := by
    calc
      R.adjugate = R.adjugate * (R*Rᵀ) := by rw [orth,Matrix.mul_one]
      _ = _ := by rw [← Matrix.mul_assoc,Matrix.adjugate_mul,Matrix.smul_mul,Matrix.one_mul]
  have hd : R.det*R.det = 1 := by
    simpa [Matrix.det_mul] using congrArg Matrix.det orth
  rw [mat_gauss,mat_gauss,hc,hh,Matrix.adjugate_mul_distrib,Matrix.adjugate_mul_distrib,
    ← Matrix.adjugate_transpose,hr,Matrix.transpose_smul,Matrix.transpose_transpose,
    Matrix.smul_mul,Matrix.mul_smul,Matrix.mul_smul,smul_smul,hd,one_smul,Matrix.mul_add,
    Matrix.add_mul,Matrix.mul_assoc Rᵀ (mat H).adjugate R]

theorem rotate {R : Mat} {C C' H H' : Six ℝ} (orth : R*Rᵀ = 1)
    (hc : mat C' = Rᵀ * mat C * R) (hh : mat H' = Rᵀ * mat H * R) :
    trace3 (gauss C' H') = trace3 (gauss C H) ∧ spread (gauss C' H') = spread (gauss C H) := by
  obtain ⟨h,f,_⟩ := Directional.Axes.rotate orth (equivariant orth hc hh)
  rw [spread,spread,f]
  unfold trace3
  unfold theta at h
  exact ⟨by linarith only [h], rfl⟩

end SymmetryOrder.Intrinsic
