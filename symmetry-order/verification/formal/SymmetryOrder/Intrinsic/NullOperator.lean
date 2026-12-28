import SymmetryOrder.Intrinsic.Weighting
import Mathlib.Analysis.SpecialFunctions.ContinuousFunctionalCalculus.Rpow.Basic

noncomputable section

open Real

namespace SymmetryOrder.Intrinsic.Operator

open Prediction Rate Directional
open Directional.Axes (Six)
open Directional.Filtered (trace)
open Series (root)

/-!
# Two positive operator null tests

The standards are positive load amplitudes. They are matched before
choosing a state, rather than by matching one mean-square value.
-/

variable {A : Type*} [CStarAlgebra A] [po : PartialOrder A] [so : StarOrderedRing A]
    {k : ℝ} (B : Six (selfAdjoint A))

def balances (k : ℝ) (B : Six (selfAdjoint A)) (U X : A) :=
  0 ≤ U ∧ U^2 = (trace B:A)^2 ∧ 0 ≤ X ∧
    (X+k • (1:A))^2 = k^2 • (1:A) + (power B + (2*k) • U)

theorem root_sq {a : A} (h : 0 ≤ a) : root a ^ 2 = a := by
  have s := IsSelfAdjoint.of_nonneg h
  have p : 0 ≤ cfc (id : ℝ → ℝ) a := by rw [cfc_id ℝ a s]; exact h
  rw [root,← cfc_pow Real.sqrt 2 a (by fun_prop) s]
  apply Eq.trans _ (cfc_id ℝ a s)
  apply cfc_congr
  exact fun x hx => sq_sqrt ((cfc_nonneg_iff _ _).mp p x hx)

theorem unique_root {a x : A} (hx : 0 ≤ x) (ha : x^2 = a) : x = root a := by
  have pos : 0 ≤ a := ha ▸ (IsSelfAdjoint.of_nonneg hx).sq_nonneg
  have h : 0 ≤ root a := cfc_nonneg fun _ _ => sqrt_nonneg _
  calc
    x = CFC.sqrt (x^2) := (CFC.sqrt_sq x hx).symm
    _ = CFC.sqrt (root a ^ 2) := by rw [ha,root_sq pos]
    _ = _ := CFC.sqrt_sq _ h

def standard (k : ℝ) (B : Six (selfAdjoint A)) := root (load k B) - k • (1:A)

theorem unique (hk : 0 ≤ k) (U X : A) :
    balances k B U X ↔ U = root ((trace B:A)^2) ∧ X = standard k B := by
  have h := baseline hk B
  have p : 0 ≤ load k B := (smul_nonneg (sq_nonneg k) zero_le_one).trans h
  constructor
  · rintro ⟨a,b,c,d⟩
    have e := unique_root a b
    rw [e] at d
    have f : X + k • (1:A) = root (load k B) :=
      unique_root (add_nonneg c (smul_nonneg hk zero_le_one)) d
    exact ⟨e,eq_sub_of_add_eq f⟩
  rintro ⟨rfl,rfl⟩
  obtain ⟨_,l,b⟩ := range_exists (load k B)
  have a := (Series.bounds h (symmetric_load hk B) l b 0).1
  have f : IsSelfAdjoint (trace B:A) := (trace B).property
  refine ⟨cfc_nonneg fun _ _ => sqrt_nonneg _,root_sq f.sq_nonneg,sub_nonneg.mpr a,?_⟩
  rw [standard,sub_add_cancel,root_sq p]
  rfl

theorem linked (hk : 0 ≤ k) (ω : State A) (D U X : A)
    (b : balances k B U X) (G : ℝ) :
    localMass ω D G k B = weighted ω D X / (8*π*G) := by
  rw [((unique B hk U X).mp b).2,standard,localMass,weighted,weighted,mul_sub,sub_mul,
    map_sub,← weighted,← weighted,scalar_weight]

end SymmetryOrder.Intrinsic.Operator
