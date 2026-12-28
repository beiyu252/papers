import SymmetryOrder.Intrinsic.Displacement
import Mathlib.LinearAlgebra.Basis.VectorSpace

noncomputable section

open Module

namespace SymmetryOrder.Intrinsic.Operator

/-!
# Finite resolutions of Jordan products

Only the span of a finite list of inputs is expanded. The ambient
algebra can be infinite-dimensional. The coordinate functionals
are algebraic proof devices, not additional measurement ports.
-/

universe u

variable {V : Type u} [AddCommGroup V] [Module ℝ V]

theorem ext {x y : V} (h : ∀ f : V →ₗ[ℝ] ℝ, f x = f y) : x = y :=
  (Basis.ofVectorSpace ℝ V).ext_elem fun i => h ((Basis.ofVectorSpace ℝ V).coord i)

theorem present (S : Finset V) :
    ∃ (J : Type u) (_ : Fintype J) (f : J → V →ₗ[ℝ] ℝ) (e : J → V),
      ∀ x ∈ S, (∑ j, f j x • e j) = x := by
  classical
  let b := Basis.ofVectorSpace ℝ V
  let s := S.biUnion fun x => (b.repr x).support
  refine ⟨s,inferInstance,fun j => b.coord j.val,fun j => b j.val,?_⟩
  intro x hx
  have h : (b.repr x).support ⊆ s := fun i hi => Finset.mem_biUnion.mpr ⟨x,hx,hi⟩
  have eq := b.linearCombination_repr x
  rw [Finsupp.linearCombination_apply,Finsupp.sum_of_support_subset _ h _ (by simp),
    Finset.sum_subtype s (p := fun i => i ∈ s) (fun _ => Iff.rfl)] at eq
  exact eq

variable {A : Type u} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]

theorem scaling (a b : ℝ) (x y : selfAdjoint A) :
    circ (a • x) (b • y) = (a*b) • circ x y := by
  apply Subtype.ext
  change (1/2:ℝ) • ((a • (x:A)) * (b • (y:A)) + (b • (y:A)) * (a • (x:A))) =
    (a*b) • ((1/2:ℝ) • ((x:A)*y+(y:A)*x))
  simp only [smul_mul_assoc,mul_smul_comm]
  module

theorem rows {J : Type*} [Fintype J] (x y : J → selfAdjoint A) :
    circ (∑ j, x j) (∑ j, y j) = ∑ i, ∑ j, circ (x i) (y j) := by
  have zero (u : selfAdjoint A) : circ 0 u = 0 := by
    apply Subtype.ext
    simp [circ]
  let m (u : selfAdjoint A) : selfAdjoint A →+ selfAdjoint A :=
    ⟨⟨fun w => circ w u,zero u⟩,fun _ _ => add_left _ _ _⟩
  change m (∑ j, y j) (∑ j, x j) = _
  rw [map_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  change circ (x i) (∑ j, y j) = _
  rw [symmetric]
  change m (x i) (∑ j, y j) = _
  rw [map_sum]
  exact Finset.sum_congr rfl fun _ _ => symmetric _ _

theorem double {J : Type*} [Fintype J] (f : J → selfAdjoint A →ₗ[ℝ] ℝ)
    (e : J → selfAdjoint A) (x y : selfAdjoint A)
    (hx : (∑ j, f j x • e j) = x) (hy : (∑ j, f j y • e j) = y) :
    (∑ i, ∑ j, (f i x*f j y) • circ (e i) (e j)) = circ x y := by
  simp_rw [← scaling]
  rw [← rows,hx,hy]

end SymmetryOrder.Intrinsic.Operator
