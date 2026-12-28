import SymmetryOrder.Intrinsic.Resolution

noncomputable section

namespace SymmetryOrder.Intrinsic.Operator

/-!
# Reduction of a finite set of bilinear identities to scalars

A symmetrized cross term is the difference of three diagonal tests.
The coefficients need not be positive.
-/

universe u
variable {A : Type u} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]

def coord (f g : selfAdjoint A →ₗ[ℝ] ℝ) (l : Fin 3) :=
  match l.val with
  | 0 => f+g
  | 1 => f
  | _ => g

def value (z : selfAdjoint A) (l : Fin 3) : selfAdjoint A :=
  if l = 0 then (1/2:ℝ) • z else (-1/2:ℝ) • z

theorem cross (f g : selfAdjoint A →ₗ[ℝ] ℝ) (x y z : selfAdjoint A) :
    (∑ l, (coord f g l x * coord f g l y) • value z l) =
    (1/2:ℝ) • ((f x*g y) • z + (f y*g x) • z) := by
  simp [Fin.sum_univ_three,coord,value]
  module

theorem resolve (S : Finset (selfAdjoint A)) :
    ∃ (J : Type u) (_ : Fintype J) (f : J → selfAdjoint A →ₗ[ℝ] ℝ) (z : J → selfAdjoint A),
      ∀ x ∈ S, ∀ y ∈ S, (∑ j, (f j x * f j y) • z j) = circ x y := by
  obtain ⟨J,h,f,e,p⟩ := present S
  refine ⟨J × J × Fin 3,inferInstance,
    fun j => coord (f j.1) (f j.2.1) j.2.2,
    fun j => value (circ (e j.1) (e j.2.1)) j.2.2,?_⟩
  intro x hx y hy
  simp_rw [Fintype.sum_prod_type,cross,← Finset.smul_sum,Finset.sum_add_distrib]
  rw [double f e x y (p x hx) (p y hy),double f e y x (p y hy) (p x hx),symmetric y x]
  module

end SymmetryOrder.Intrinsic.Operator
