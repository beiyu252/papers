import Unified.IntegralCoordinates
import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Algebra.Rat
import Mathlib.Tactic.Ring
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.LinearAlgebra.Dimension.Finite

/-!
If W is the real span of integer vectors, its Euclidean orthogonal
complement has a real basis with integer entries. This concerns a real
basis, without any assertion about a saturated generating set for a
lattice. The proof decomposes the coordinates of each real vector in
their finitely generated additive subgroup.
-/
noncomputable section
namespace Unified.IntegralSpace

open Finset

variable {I : Type} [Fintype I]

def vector (k : I → ℤ) (i : I) : ℝ := k i

def space (S : Set (I → ℤ)) := Submodule.span ℝ (vector '' S)

def perp (W : Submodule ℝ (I → ℝ)) : Submodule ℝ (I → ℝ) where
  carrier := {x | ∀ y ∈ W, ∑ i, x i * y i = 0}
  zero_mem' := by simp
  add_mem' := by
    intro x y hx hy z hz
    simp only [Pi.add_apply,add_mul,sum_add_distrib,hx z hz,hy z hz,zero_add]
  smul_mem' := by
    intro c x hx y hy
    simp only [Pi.smul_apply,smul_eq_mul,mul_assoc,← mul_sum,hx y hy,mul_zero]

def orthogonal (S : Set (I → ℤ)) : Set (I → ℤ) :=
  {k | ∀ n ∈ S, ∑ i, k i * n i = 0}

theorem orthogonality {S : Set (I → ℤ)} {x : I → ℝ} :
    x ∈ perp (space S) ↔ ∀ n ∈ S, ∑ i, x i * (n i : ℝ) = 0 := by
  constructor
  · exact fun h n hn => h (vector n) (Submodule.subset_span (Set.mem_image_of_mem vector hn))
  intro h y hy
  unfold space at hy
  induction hy using Submodule.span_induction with
  | mem v hv =>
    obtain ⟨n,hn,rfl⟩ := hv
    exact h _ hn
  | zero => simp
  | add u v _ _ hu hv =>
    simp only [Pi.add_apply,mul_add,sum_add_distrib,hu,hv,add_zero]
  | smul c v _ hv =>
    simp only [Pi.smul_apply,smul_eq_mul]
    calc
      _ = c * ∑ i, x i * v i := by rw [mul_sum]; exact sum_congr rfl fun _ _ => by ring
      _ = 0 := by rw [hv,mul_zero]

theorem lattice {S : Set (I → ℤ)} {k : I → ℤ} :
    vector k ∈ perp (space S) ↔ k ∈ orthogonal S := by
  rw [orthogonality]
  unfold vector
  constructor
  · intro h n hn
    exact_mod_cast h n hn
  · intro h n hn
    exact_mod_cast h n hn

theorem integral_span (S : Set (I → ℤ)) : perp (space S) = space (orthogonal S) := by
  apply le_antisymm
  · intro x hx
    obtain ⟨d,r,k,hl,hk⟩ := ProductParameter.decompose x
    have belongs (j) : k j ∈ orthogonal S := by
      intro n hn
      apply hk j n
      simpa only [zsmul_eq_mul,mul_comm] using orthogonality.mp hx n hn
    have e : x = ∑ j, r j • vector (k j) := by
      ext i
      simpa only [sum_apply,Pi.smul_apply,smul_eq_mul,vector,zsmul_eq_mul,mul_comm] using hl i
    rw [e]
    exact Submodule.sum_mem _ fun j _ => Submodule.smul_mem _ _
      (Submodule.subset_span (Set.mem_image_of_mem vector (belongs j)))
  · apply Submodule.span_le.mpr
    rintro _ ⟨k,hk,rfl⟩
    exact lattice.mpr hk

theorem finite_basis (S : Set (I → ℤ)) :
    ∃ B : Set (I → ℝ), B.Finite ∧ B ⊆ vector '' S ∧
      LinearIndependent ℝ (Subtype.val : B → I → ℝ) ∧ Submodule.span ℝ B = space S := by
  obtain ⟨B,sub,eq,lin⟩ := exists_linearIndependent ℝ (vector '' S)
  exact ⟨B,Set.finite_coe_iff.mp lin.finite,sub,lin,eq⟩

end Unified.IntegralSpace
