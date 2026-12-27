import SymmetryOrder.Kasner.ThreeGains
import SymmetryOrder.Kasner.Moments

noncomputable section

open Real

namespace SymmetryOrder.Kasner.Spectrum

/-!
# What remains invisible to three invariant gains

The determinant of the deformation on a *specified* plane is not
itself invariant under rotating the tensor alone.
-/

open Directional Directional.Axes Matrix Rate

variable {K H : Six ℝ} {R : Mat} (h : R * Rᵀ = 1) (e : mat H = Rᵀ * mat K * R)

include h in
theorem unit_mul : Rᵀ * R = 1 := mul_eq_one_comm.mp h

include h e

theorem bend_rotate (a : ℝ) :
    mat (bend a H) = Rᵀ * mat (bend a K) * R := by
  rw [matrix,matrix,e,Matrix.mul_add,Matrix.add_mul,mul_smul_comm,smul_mul_assoc]
  simp only [Matrix.mul_assoc]
  rw [← Matrix.mul_assoc R Rᵀ,h,one_mul]

theorem shear_rotate : mat (shear H) = Rᵀ * mat (shear K) * R := by
  rw [centered,centered,(Axes.rotate h e).1,e,Matrix.mul_sub,Matrix.sub_mul,
    mul_smul_comm,smul_mul_assoc,mul_one,unit_mul h]

variable {V : Type*} [AddCommGroup V] [Module ℝ V] (P : Experiment V)

omit h e in
theorem compressed (A B : Six ℝ) (h₁ : theta A = theta B)
    (h₂ : square (read A) = square (read B))
    (h₃ : square (read (bend 1 (shear A))) = square (read (bend 1 (shear B)))) :
    report P A = report P B := by
  have hs (L : Six ℝ) : S P L 0 = P.I/(1+square (read L)) := by
    rw [(formula _ _ _).1,Axes.signal,Axes.dist,sub_zero]
  rw [report,report,hs,hs,hs,hs,hs,hs,shift,shift,h₁,h₂,h₃]

theorem invariant : report P H = report P K :=
  compressed P _ _ (Axes.rotate h e).1 (Axes.rotate h e).2.2
    (Axes.rotate h (bend_rotate h (shear_rotate h e) 1)).2.2

def xFirst (s : ℝ) : Six ℝ := pack s s 0 0 0 0
def zFirst (s : ℝ) : Six ℝ := pack 0 s s 0 0 0

omit h e in
theorem orientation (s : ℝ) :
    report P (xFirst s) = report P (zFirst s) ∧
    sectional (xFirst s) = s^2 ∧ sectional (zFirst s) = 0 := by
  constructor
  · let U : Mat := Matrix.of ![![0,0,1],![0,1,0],![1,0,0]]
    have hu : U * Uᵀ = 1 := by
      ext i j
      simp only [Matrix.mul_apply,Matrix.transpose_apply,Fin.sum_univ_three]
      fin_cases i <;> fin_cases j <;> simp [U]
    apply invariant hu _ P
    ext i j
    simp only [Matrix.mul_apply,Matrix.transpose_apply,Fin.sum_univ_three]
    fin_cases i <;> fin_cases j <;> simp [mat,xFirst,zFirst,U]
  rw [← shear_section,← shear_section,tangent,tangent]
  simp [xFirst,zFirst,pow_two]


omit h e in
theorem powers (U : Powers) (l x : ℝ) :
    U.probe l x = bend l (U.probe 0 x) := by
  funext i
  fin_cases i <;> simp [Powers.probe,Powers.transform,bend,pack]

end SymmetryOrder.Kasner.Spectrum
