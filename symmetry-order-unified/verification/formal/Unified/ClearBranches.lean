import Unified.DirectionBasis
import Mathlib.RingTheory.Localization.Integral

/-!
Clear denominators in both a minimal polynomial and its separability
certificate. Outside the zeros of a nonzero coefficient the specialization
cannot acquire a common root with its derivative.
-/
noncomputable section
namespace Unified.ClearBranches

open Polynomial

variable {A B F : Type} [CommRing A] [IsDomain A] [Field B] [Algebra A B]
  [IsFractionRing A B] [Field F] [Algebra B F]

def Certificate (p : A[X]) : Prop :=
  p.coeff 0 ≠ 0 ∧ ∃ (r s : A[X]) (d : A), d ≠ 0 ∧ r*p + s*derivative p = C d

theorem clear_coefficients (A : Type) [CommRing A] [IsDomain A] [Algebra A B]
    [IsFractionRing A B] (p : B[X]) :
    ∃ (q : A[X]) (b : A), b ≠ 0 ∧ q.map (algebraMap A B) = C (algebraMap A B b) * p := by
  obtain ⟨b,hb⟩ := IsLocalization.integerNormalization_map_to_map (nonZeroDivisors A) p
  exact ⟨_,b.val,mem_nonZeroDivisors_iff_ne_zero.mp b.2,
    hb.trans (by rw [Algebra.smul_def,Polynomial.algebraMap_apply])⟩

theorem bezout {p : A[X]} {m : B[X]} {b : A} (nb : b ≠ 0)
    (hm : m.Separable) (hz : m.coeff 0 ≠ 0)
    (eq : p.map (algebraMap A B) = C (algebraMap A B b) * m) : Certificate p := by
  let j := algebraMap A B
  have inj := IsFractionRing.injective A B
  constructor
  · intro h
    have e := congrArg (fun t : B[X] => t.coeff 0) eq
    simp only [coeff_map,h,map_zero,coeff_C_mul] at e
    exact mul_ne_zero (show algebraMap A B b ≠ 0 from fun a => nb (inj (a.trans (map_zero _).symm)))
      hz e.symm
  obtain ⟨u,v,h⟩ := (separable_def m).mp hm
  obtain ⟨r,c,nc,hr⟩ := clear_coefficients A u
  obtain ⟨s,d,nd,hs⟩ := clear_coefficients A v
  refine ⟨C d * r,C c * s,b*c*d,mul_ne_zero (mul_ne_zero nb nc) nd,?_⟩
  apply Polynomial.map_injective j inj
  rw [Polynomial.map_add, Polynomial.map_mul, Polynomial.map_mul, Polynomial.map_mul,
    Polynomial.map_mul, Polynomial.map_C, Polynomial.map_C, Polynomial.map_C,
    ← derivative_map]
  change p.map j = C (j b) * m at eq
  rw [eq,hr,hs,derivative_C_mul]
  simp only [j,map_mul]
  linear_combination (C (algebraMap A B b) * C (algebraMap A B c) * C (algebraMap A B d)) * h

theorem model (A : Type) [CommRing A] [IsDomain A] [Algebra A B] [IsFractionRing A B]
    [CharZero B] {x : F} (ha : IsAlgebraic B x) (hx : x ≠ 0) :
    ∃ p : A[X], Certificate p ∧ aeval x (p.map (algebraMap A B)) = 0 := by
  obtain ⟨p,b,nb,e⟩ := clear_coefficients A (minpoly B x)
  have hs := PerfectField.separable_of_irreducible (minpoly.irreducible ha.isIntegral)
  exact ⟨p,bezout nb hs (minpoly.coeff_zero_ne_zero ha.isIntegral hx) e,
    by rw [e,map_mul,minpoly.aeval,mul_zero]⟩

end Unified.ClearBranches
