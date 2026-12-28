import SymmetryOrder.Intrinsic.Polarize

noncomputable section

open Matrix

namespace SymmetryOrder.Intrinsic.Operator

open Directional.Axes (Six Mat mat cof)

/-!
# Orthogonal covariance of the polarized second compound

A tensor transforms covariantly if all its real linear images do.
Coordinates are taken in a fixed algebra and the frame acts only
on spatial indices.
-/

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]

def project (f : selfAdjoint A →ₗ[ℝ] ℝ) (X : Six (selfAdjoint A)) : Six ℝ := fun j => f (X j)

def Rot (R : Mat) (X X' : Six (selfAdjoint A)) :=
  ∀ f : selfAdjoint A →ₗ[ℝ] ℝ, mat (project f X') = Rᵀ * mat (project f X) * R

theorem project_add (X Y : Six (selfAdjoint A)) (f : selfAdjoint A →ₗ[ℝ] ℝ) :
    mat (project f (X+Y)) = mat (project f X) + mat (project f Y) := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [project,mat]

theorem entries {J : Type*} [Fintype J] {S : Finset (selfAdjoint A)}
    (v : J → selfAdjoint A →ₗ[ℝ] ℝ) (e : J → selfAdjoint A)
    (p : ∀ x ∈ S, ∀ y ∈ S, (∑ j, (v j x * v j y) • e j) = circ x y)
    (X : Six (selfAdjoint A)) (h : ∀ i, X i ∈ S) (i : Fin 6) :
    minor X i = ∑ j, cof (project (v j) X) i • e j := by
  have q (m n : Fin 6) := (p _ (h m) _ (h n)).symm
  fin_cases i <;> simp [minor,cof,project,sub_smul,pow_two,q,Finset.sum_sub_distrib]

theorem matrix_minor {J : Type*} [Fintype J] {S : Finset (selfAdjoint A)}
    (v : J → selfAdjoint A →ₗ[ℝ] ℝ) (e : J → selfAdjoint A)
    (p : ∀ x ∈ S, ∀ y ∈ S, (∑ j, (v j x * v j y) • e j) = circ x y)
    (X : Six (selfAdjoint A)) (h : ∀ i, X i ∈ S) (f : selfAdjoint A →ₗ[ℝ] ℝ) :
    mat (project f (minor X)) = ∑ j, (f (e j)) • mat (cof (project (v j) X)) := by
  have w := entries v e p X h
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [mat,project,w,Matrix.sum_apply,mul_comm]

variable {R : Mat} {C C' H H' : Six (selfAdjoint A)}

theorem minor_rot (o : R * Rᵀ = 1) (r : Rot R H H') : Rot R (minor H) (minor H') := by
  classical
  let S := Finset.univ.image H ∪ Finset.univ.image H'
  obtain ⟨J,h,v,e,p⟩ := resolve S
  intro f
  have l (i) : H i ∈ S := Finset.mem_union_left _ (Finset.mem_image_of_mem _ (Finset.mem_univ i))
  have u (i) : H' i ∈ S := Finset.mem_union_right _ (Finset.mem_image_of_mem _ (Finset.mem_univ i))
  rw [matrix_minor v e p H l,matrix_minor v e p H' u,Matrix.mul_sum,Matrix.sum_mul]
  apply Finset.sum_congr rfl
  intro j _
  have b : mat 0 = Rᵀ * mat 0 * R := by
    have z : mat 0 = 0 := by ext a b; fin_cases a <;> fin_cases b <;> simp [mat]
    rw [z,Matrix.mul_zero,Matrix.zero_mul]
  have g := equivariant o b (r (v j))
  simp only [gauss,zero_add] at g
  rw [g,Matrix.mul_smul,Matrix.smul_mul]

theorem curvature_rot (o : R * Rᵀ = 1) (c : Rot R C C') (r : Rot R H H') :
    Rot R (curvature C H) (curvature C' H') := by
  intro f
  rw [curvature,curvature,project_add,project_add,c f,minor_rot o r f,Matrix.mul_add,Matrix.add_mul]

end SymmetryOrder.Intrinsic.Operator
