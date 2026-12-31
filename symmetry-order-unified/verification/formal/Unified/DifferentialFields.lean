import Mathlib.Algebra.CharP.IntermediateField
import Unified.ProperFraction
import Mathlib.RingTheory.Derivation.Lie

/-!
Differential subfields, restriction, and uniqueness on algebraic elements.
D is always an actual derivation, including when a second derivation on
the same field is used. All fields here have characteristic zero where
separability is invoked.
-/
noncomputable section
namespace Unified.DiffField

open Polynomial IntermediateField

variable {E K : Type} [Field E] [Field K] [Algebra E K]

def Stable (D : Derivation ℤ K K) (A : IntermediateField E K) : Prop :=
  ∀ x ∈ A, D x ∈ A

theorem stable_generated (D : Derivation ℤ K K) {S : Set K}
    (hc : ∀ c : E, D (algebraMap E K c) = 0) (h : ∀ x ∈ S, D x ∈ adjoin E S) :
    Stable D (adjoin E S) := by
  intro x hx
  induction hx using IntermediateField.adjoin_induction with
  | mem a ha => exact h a ha
  | algebraMap c => rw [hc]; exact zero_mem _
  | add a b _ _ da db => rw [map_add]; exact add_mem da db
  | inv a ha da =>
    rw [D.leibniz_inv, smul_eq_mul]
    exact mul_mem (neg_mem (pow_mem (inv_mem ha) _)) da
  | mul a b ha hb da db =>
    rw [D.leibniz, smul_eq_mul, smul_eq_mul]
    exact add_mem (mul_mem ha db) (mul_mem hb da)

theorem kills_generated (D : Derivation ℤ K K) {S : Set K}
    (hc : ∀ c : E, D (algebraMap E K c) = 0) (h : ∀ x ∈ S, D x = 0) :
    ∀ x ∈ adjoin E S, D x = 0 := by
  intro x hx
  induction hx using IntermediateField.adjoin_induction with
  | mem a ha => exact h a ha
  | algebraMap c => exact hc c
  | add a b _ _ da db => simp [da,db]
  | inv a _ da => simp [D.leibniz_inv,da]
  | mul a b _ _ da db => simp [da,db]

def restrictD (D : Derivation ℤ K K) (A : IntermediateField E K) (hs : Stable D A) :
    Derivation ℤ A A :=
  let d : A →+ A :=
    { toFun := fun a => ⟨D a, hs _ a.2⟩
      map_zero' := Subtype.ext (map_zero D)
      map_add' := fun a b => Subtype.ext (map_add D a.val b.val) }
  Derivation.mk' d.toIntLinearMap (fun a b => Subtype.ext (D.leibniz a.val b.val))

theorem restrict_apply (D : Derivation ℤ K K) (A : IntermediateField E K)
    (hs : Stable D A) (x : A) : ↑(restrictD D A hs x) = D x := rfl

theorem simple_root [CharZero E] {x : K} (ha : IsAlgebraic E x) :
    aeval x (derivative (minpoly E x)) ≠ 0 :=
  (PerfectField.separable_of_irreducible (minpoly.irreducible ha.isIntegral)).aeval_derivative_ne_zero
    (minpoly.aeval E x)

theorem kills_algebraic [CharZero E] (D : Derivation ℤ K K)
    (hc : ∀ c : E, D (algebraMap E K c) = 0) {x : K} (ha : IsAlgebraic E x) :
    D x = 0 := by
  have h := AtInfinity.eval_chain D hc x (minpoly E x)
  rw [minpoly.aeval, map_zero] at h
  exact (mul_eq_zero.mp h.symm).resolve_left (simple_root ha)

theorem algebraic_rate [CharZero E] (D : Derivation ℤ K K)
    (A : IntermediateField E K) (hs : Stable D A)
    {x : K} (ha : IsAlgebraic A x) : D x ∈ A⟮x⟯ := by
  letI : Differential K := ⟨D⟩
  letI : Differential A := ⟨restrictD D A hs⟩
  letI : DifferentialAlgebra A K := ⟨fun _ => rfl⟩
  let p := minpoly A x
  have h := Differential.deriv_aeval_eq x p
  rw [show aeval x p = 0 from minpoly.aeval _ _, map_zero] at h
  have eq : D x = -(aeval x (Differential.mapCoeffs p)) / aeval x (derivative p) := by
    apply (eq_div_iff (simple_root ha)).mpr
    rw [mul_comm]
    exact eq_neg_of_add_eq_zero_left (by rw [add_comm]; exact h.symm)
  rw [eq]
  have ev (q : A[X]) : aeval x q ∈ A⟮x⟯ :=
    (mem_adjoin_simple_iff A _).mpr ⟨q, 1, by simp⟩
  exact div_mem (neg_mem (ev _)) (ev _)

end Unified.DiffField
