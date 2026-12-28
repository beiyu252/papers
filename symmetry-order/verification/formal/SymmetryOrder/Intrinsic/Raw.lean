import SymmetryOrder.Intrinsic.Amplification
import SymmetryOrder.Intrinsic.NullOperator

noncomputable section

open Real

namespace SymmetryOrder.Intrinsic.Operator

open Directional.Axes (Six)
open Directional.Filtered (trace)
open Series (poly root margin)

/-!
# Forming the load without a spectral absolute-value instrument

The power and squared trace are computed directly from the measured
entries. All range tests below can be specified before taking roots.
-/

variable {A : Type*} [CStarAlgebra A] [po : PartialOrder A] [so : StarOrderedRing A]
    {k L M : ℝ} (B : Six (selfAdjoint A))

def raw (k M : ℝ) (B : Six (selfAdjoint A)) (n : ℕ) :=
  k^2 • (1:A) + (power B + (2*k) • poly M ((trace B:A)^2) n)

def controlled (k M L : ℝ) (B : Six (selfAdjoint A)) : Prop :=
  0 < M ∧ 0 < L ∧ ‖(trace B:A)^2‖ ≤ M^2 ∧ k^2 + (‖power B‖ + 2*k*M) ≤ L^2

omit po so in
theorem control (k : ℝ) : ∃ M L, controlled k M L B := by
  obtain ⟨M,m,b⟩ := range_exists ((trace B:A)^2)
  let u := k^2 + (‖power B‖ + 2*k*M)
  exact ⟨M, |u|+1,m,by positivity,b,
    (le_abs_self u).trans (by nlinarith [abs_nonneg u])⟩

theorem ray_power : 0 ≤ power B := by
  unfold power
  apply smul_nonneg (by norm_num : (0:ℝ) ≤ 1/6)
  exact Finset.sum_nonneg fun j _ =>
    (show IsSelfAdjoint (wires B 0 j:A) from (wires B 0 j).property).sq_nonneg

theorem trace_sq : 0 ≤ (trace B:A)^2 := (trace B).property.sq_nonneg

theorem absolute (m : 0 < M) (b : ‖(trace B:A)^2‖ ≤ M^2) :
    root ((trace B:A)^2) ≤ M • (1:A) := by
  have a := trace_sq B
  have h := IsSelfAdjoint.of_nonneg a
  have q : (0:ℝ)^2 • (1:A) ≤ (trace B:A)^2 := by simpa using a
  rw [root,← Algebra.algebraMap_eq_smul_one,← cfc_const _ _ h]
  apply (cfc_le_iff _ _ _).mpr
  intro t ht
  exact Real.sqrt_le_iff.mpr ⟨m.le,(Series.limits q h b t ht).2⟩

variable (hk : 0 ≤ k) (bound : controlled k M L B)
include hk bound

theorem ceiling : ‖load k B‖ ≤ L^2 := by
  have p := (smul_nonneg (sq_nonneg k) zero_le_one).trans (baseline hk B)
  apply Series.numerical p _ (sq_nonneg _)
  have a := (IsSelfAdjoint.of_nonneg (ray_power B)).le_algebraMap_norm_self
  rw [Algebra.algebraMap_eq_smul_one] at a
  have e := smul_le_smul_of_nonneg_left (absolute B bound.1 bound.2.2.1)
    (show 0 ≤ 2*k by positivity)
  have r := (smul_le_smul_of_nonneg_right bound.2.2.2 (zero_le_one : (0:A) ≤ 1))
  rw [smul_smul] at e
  rw [add_smul,add_smul] at r
  exact (add_le_add le_rfl (add_le_add a e)).trans r

theorem bracket (n : ℕ) : 0 ≤ raw k M B n ∧ raw k M B n ≤ load k B := by
  have a := trace_sq B
  have q : (0:ℝ)^2 • (1:A) ≤ (trace B:A)^2 := by simpa using a
  have c := Series.bounds q (IsSelfAdjoint.of_nonneg a) bound.1 bound.2.2.1 n
  have y := (Series.nonnegative a bound.1 bound.2.2.1 n).1
  have t : 0 ≤ 2*k := by positivity
  exact ⟨add_nonneg (smul_nonneg (sq_nonneg _) zero_le_one)
    (add_nonneg (ray_power B) (smul_nonneg t y)),
    add_le_add le_rfl (add_le_add le_rfl
      (smul_le_smul_of_nonneg_left (sub_nonneg.mp c.2.1) t))⟩

theorem raw_error (n : ℕ) :
    ‖load k B - raw k M B n‖ ≤ 2*k*margin M n := by
  have e := Series.residual (trace_sq B) bound.1 bound.2.2.1 n
  rw [load,raw,add_sub_add_left_eq_sub,add_sub_add_left_eq_sub,← smul_sub,norm_smul,
    Real.norm_eq_abs,abs_of_nonneg (by positivity : 0 ≤ 2*k)]
  exact mul_le_mul_of_nonneg_left e (by positivity)

end SymmetryOrder.Intrinsic.Operator
