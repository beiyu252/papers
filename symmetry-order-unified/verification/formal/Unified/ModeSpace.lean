import Unified.CanonicalFlow
import Mathlib.LinearAlgebra.Finsupp.Defs
import Mathlib.Algebra.BigOperators.Finprod

/-! Algebraic direct sum of any number of canonical planes. No uniform
frequency bound, infrared cut or maximum number of modes is assumed. -/
noncomputable section
namespace Unified.Slab
open Set

abbrev Phase (I : Type*) := I →₀ Plane

variable {I : Type*}

def symp (x y : Phase I) := ∑ᶠ i, bracket (x i) (y i)

theorem finite_bracket (x y : Phase I) :
    (Function.support fun i => bracket (x i) (y i)).Finite := by
  apply x.finite_support.subset
  intro i h e
  exact h (by simp [e,bracket])

theorem anti (x y : Phase I) : symp x y = -symp y x := by
  have e (i : I) : bracket (x i) (y i) = -bracket (y i) (x i) := by unfold bracket; ring
  simp only [symp,e,finsum_neg_distrib]

theorem self (x : Phase I) : symp x x = 0 := by linarith [anti x x]

theorem plus_left (x y z : Phase I) : symp (x+y) z = symp x z + symp y z := by
  have e (i : I) : bracket ((x+y) i) (z i) = bracket (x i) (z i) + bracket (y i) (z i) := by
    simp [bracket]
    ring
  simp only [symp,e,finsum_add_distrib (finite_bracket x z) (finite_bracket y z)]

theorem plus_right (x y z : Phase I) : symp x (y+z) = symp x y + symp x z := by
  rw [anti,plus_left,anti y,anti z]
  ring

theorem zero_left (x : Phase I) : symp 0 x = 0 := by simp [symp,bracket]

theorem neg_left (x y : Phase I) : symp (-x) y = -symp x y := by
  have e := plus_left x (-x) y
  rw [add_neg_cancel,zero_left] at e
  linarith

theorem scale_left (a : ℝ) (x y : Phase I) : symp (a • x) y = a*symp x y := by
  have e (i : I) : bracket ((a • x) i) (y i) = a*bracket (x i) (y i) := by
    simp [bracket]
    ring
  simp only [symp,e,mul_finsum]

theorem atom (i : I) (x : Plane) (y : Phase I) :
    symp (Finsupp.single i x) y = bracket x (y i) := by
  classical
  unfold symp
  rw [finsum_eq_single _ i]
  · rw [Finsupp.single_eq_same]
  · intro j ne
    rw [Finsupp.single_eq_of_ne ne]
    simp [bracket]

theorem nondegenerate (y : Phase I) (h : ∀ x, symp x y = 0) : y = 0 := by
  ext i
  · have e := h (Finsupp.single i (0,1))
    rw [atom] at e
    simpa [bracket] using e
  · have e := h (Finsupp.single i (1,0))
    rw [atom] at e
    simpa [bracket] using e

def block (L : I → Plane →ₗ[ℝ] Plane) : Phase I →ₗ[ℝ] Phase I where
  toFun x := Finsupp.ofSupportFinite (fun i => L i (x i))
    (x.finite_support.subset fun i h e => h (by simp [e]))
  map_add' x y := by
    apply Finsupp.ext
    intro i
    exact map_add (L i) (x i) (y i)
  map_smul' a x := by
    apply Finsupp.ext
    intro i
    exact map_smul (L i) a (x i)

theorem block_at (L : I → Plane →ₗ[ℝ] Plane) (x : Phase I) (i : I) :
    block L x i = L i (x i) := rfl

end Unified.Slab
