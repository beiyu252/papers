import SymmetryOrder.Rate.CStarScope
import SymmetryOrder.Intrinsic.Iteration

noncomputable section

open Real

namespace SymmetryOrder.Intrinsic.Series

/-!
# The same error bound in arbitrary unital C*-algebras

The polynomial on the left is the laboratory recipe. The continuous
calculus on the right certifies the error and self-adjointness.
-/

variable {A : Type*} [CStarAlgebra A]

def poly (L : ℝ) (z : A) : ℕ → A :=
  Nat.rec (motive := fun _ => A) (0:A)
    (fun _ x => x + (1/(2*L)) • (z - x ^ 2))

theorem poly_step (L : ℝ) (z : A) (n : ℕ) :
    poly L z (n+1) = poly L z n + (1/(2*L)) • (z - poly L z n ^ 2) := rfl

def root (z : A) : A := cfc Real.sqrt z

theorem polynomial {z : A} (h : IsSelfAdjoint z) (L : ℝ) (n : ℕ) :
    poly L z n = cfc (trial L n) z := by
  induction n with
  | zero => exact (cfc_zero ℝ z).symm
  | succ n ih =>
    have hc := continuous L n
    rw [poly_step,ih,trial_step,cfc_add z (trial L n) _ hc.continuousOn (by fun_prop),
      cfc_const_mul _ _ z (by fun_prop),cfc_sub (fun x => x) (fun x => (trial L n x)^2) z
        (by fun_prop) (by fun_prop),show cfc (fun x : ℝ => x) z = z from cfc_id ℝ z h,
      cfc_pow (trial L n) 2 z hc.continuousOn h]

theorem self {z : A} (h : IsSelfAdjoint z) (L : ℝ) (n : ℕ) :
    IsSelfAdjoint (poly L z n) := by
  rw [polynomial h]
  exact IsSelfAdjoint.cfc

theorem scalar (x : ℝ) : root (x • (1:A)) = √x • (1:A) := by
  rw [root,← Algebra.algebraMap_eq_smul_one,← Algebra.algebraMap_eq_smul_one,cfc_algebraMap]

variable [po : PartialOrder A] [so : StarOrderedRing A]
    {k L : ℝ} {z : A}

theorem limits (b : k^2 • (1:A) ≤ z) (h : IsSelfAdjoint z)
    (t : ‖z‖ ≤ L^2) (x : ℝ) (hx : x ∈ spectrum ℝ z) :
    k^2 ≤ x ∧ x ≤ L^2 := by
  have l : cfc (fun _ : ℝ => k^2) z ≤ cfc (id : ℝ → ℝ) z := by
    rw [cfc_id ℝ z h,cfc_const _ z h,Algebra.algebraMap_eq_smul_one]
    exact b
  have u : cfc (id : ℝ → ℝ) z ≤ cfc (fun _ : ℝ => ‖z‖) z := by
    rw [cfc_id ℝ z h,cfc_const _ z h]
    exact h.le_algebraMap_norm_self
  exact ⟨(cfc_le_iff _ _ _).mp l x hx,le_trans ((cfc_le_iff _ _ _).mp u x hx) t⟩

theorem bounds (b : k^2 • (1:A) ≤ z) (h : IsSelfAdjoint z) (hL : 0 < L)
    (t : ‖z‖ ≤ L^2) (n : ℕ) :
    k • (1:A) ≤ root z ∧ 0 ≤ root z - poly L z n ∧
    root z - poly L z n ≤ margin L n • (1:A) := by
  have e (x : ℝ) (hx : x ∈ spectrum ℝ z) := limits b h t x hx
  have u (x : ℝ) (hx : x ∈ spectrum ℝ z) :=
    bounded hL (le_trans (sq_nonneg k) (e x hx).1) (e x hx).2 n
  have hc := continuous L n
  unfold root
  rw [polynomial h,← cfc_sub Real.sqrt (trial L n) z (by fun_prop) hc.continuousOn]
  refine ⟨?_,cfc_nonneg fun x hx => sub_nonneg.mpr (u x hx).2.1,?_⟩
  · rw [← Algebra.algebraMap_eq_smul_one,← cfc_const _ z h]
    apply (cfc_le_iff _ _ _).mpr
    intro x hx
    exact (le_abs_self k).trans ((sqrt_sq_eq_abs k) ▸ sqrt_le_sqrt (e x hx).1)
  rw [← Algebra.algebraMap_eq_smul_one,← cfc_const _ z h]
  apply (cfc_le_iff _ _ z (by fun_prop)).mpr
  exact fun x hx => (u x hx).2.2

end SymmetryOrder.Intrinsic.Series
