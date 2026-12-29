import SymmetryOrderLaw.Plane
import Mathlib.LinearAlgebra.Matrix.Kronecker

/-!
A signal with an arbitrary finite device. The physical split can differ
from the logical one by any fixed unitary, including a controlled gate.
Moments determine all multiplicities. In particular the entropy formula
does not need a full-rank assumption or a choice of eigenvalue order.
-/

namespace SymmetryOrderLaw.Device

open Matrix Finset
open scoped Kronecker ComplexOrder Matrix.Norms.Operator

noncomputable section

variable {d e : Type} [Fintype d] [DecidableEq d] [Fintype e] [DecidableEq e]
variable {A C : Mat d} {B D : Mat e}

abbrev Wiring (d e : Type) [Fintype d] [DecidableEq d] [Fintype e] [DecidableEq e] :=
  Matrix.unitaryGroup (d × e) ℂ

def wired (W : Wiring d e) (A : Mat d) (B : Mat e) : Mat (d × e) :=
  (W : Mat (d × e)) * (A ⊗ₖ B) * star (W : Mat (d × e))

variable (W : Wiring d e)

theorem wired_mul (A C : Mat d) (B D : Mat e) :
    wired W A B * wired W C D = wired W (A*C) (B*D) := by
  let U : Mat (d × e) := W
  have hu : star U * U = 1 := mem_unitaryGroup_iff'.mp W.property
  change U * (A ⊗ₖ B) * star U * (U * (C ⊗ₖ D) * star U) =
    U * ((A*C) ⊗ₖ (B*D)) * star U
  rw [← mul_assoc, ← mul_assoc, mul_assoc (U * _) (star U), hu, mul_one,
    mul_assoc U, mul_kronecker_mul]

theorem wired_one : wired W 1 1 = 1 := by
  unfold wired
  rw [one_kronecker_one, mul_one]
  exact mem_unitaryGroup_iff.mp W.property

theorem wired_pow (A : Mat d) (B : Mat e) (k : ℕ) :
    (wired W A B)^k = wired W (A^k) (B^k) := by
  induction k with
  | zero => simp only [pow_zero, wired_one]
  | succ k ih => rw [pow_succ, ih, wired_mul, ← pow_succ, ← pow_succ]

theorem wired_trace (A : Mat d) (B : Mat e) :
    (wired W A B).trace = A.trace * B.trace := by
  unfold wired
  rw [trace_mul_cycle, mem_unitaryGroup_iff'.mp W.property, one_mul, trace_kronecker]

theorem wired_hermitian (a : A.IsHermitian) (b : B.IsHermitian) :
    (wired W A B).IsHermitian := by
  change (wired W A B)ᴴ = wired W A B
  simp only [wired, star_eq_conjTranspose, conjTranspose_mul, conjTranspose_conjTranspose,
    conjTranspose_kronecker, a.eq, b.eq, mul_assoc]

theorem ctrace_moment (a : A.IsHermitian) (k : ℕ) :
    (A ^ k).trace = ((∑ i, (a.eigenvalues i) ^ k : ℝ) : ℂ) := by
  rw [spectral_pow a, trace_mul_cycle, mem_unitaryGroup_iff'.mp a.eigenvectorUnitary.property,
    one_mul, trace_diagonal]
  simp only [Complex.ofReal_sum, Complex.ofReal_pow]

theorem state_trace (ha : State A) : A.trace = 1 := by
  have a := ha.1.isHermitian
  have c := ctrace_moment a 1
  rw [← trace_moment a, pow_one, ha.2, Complex.ofReal_one] at c
  exact c

theorem weights_sum (ha : State A) : ∑ i, ha.1.isHermitian.eigenvalues i = 1 := by
  simpa only [pow_one] using (trace_moment ha.1.isHermitian 1).symm.trans
    (show (A ^ 1).trace.re = 1 by rw [pow_one, ha.2])

theorem wired_moments (a : A.IsHermitian) (b : B.IsHermitian) (k : ℕ) :
    ∑ i, (wired_hermitian W a b).eigenvalues i ^ k =
      ∑ i : d × e, (a.eigenvalues i.1 * b.eigenvalues i.2) ^ k := by
  rw [← trace_moment, wired_pow, wired_trace, ctrace_moment a, ctrace_moment b,
    Complex.re_ofReal_mul, Complex.ofReal_re, Fintype.sum_prod_type, sum_mul_sum]
  simp only [mul_pow]

theorem eigenvalue_product (a : A.IsHermitian) (b : B.IsHermitian) (i : d × e) :
    ∃ j : d × e, (wired_hermitian W a b).eigenvalues i =
      a.eigenvalues j.1 * b.eigenvalues j.2 := by
  let z := (wired_hermitian W a b).eigenvalues i
  have e := same_multiplicity (wired_moments W a b) z
  have h : 0 < (univ.filter fun j => (wired_hermitian W a b).eigenvalues j = z).card :=
    card_pos.mpr ⟨i,mem_filter.mpr ⟨mem_univ _,rfl⟩⟩
  rw [e] at h
  obtain ⟨j,hj⟩ := card_pos.mp h
  exact ⟨j,(mem_filter.mp hj).2.symm⟩

theorem wired_state (ha : State A) (hb : State B) : State (wired W A B) := by
  refine ⟨?_, by rw [wired_trace, state_trace ha, state_trace hb, one_mul, Complex.one_re]⟩
  rw [(wired_hermitian W ha.1.isHermitian hb.1.isHermitian).posSemidef_iff_eigenvalues_nonneg]
  intro i
  obtain ⟨j,hj⟩ := eigenvalue_product W ha.1.isHermitian hb.1.isHermitian i
  rw [hj]
  exact mul_nonneg (ha.1.eigenvalues_nonneg _) (hb.1.eigenvalues_nonneg _)

theorem wired_full (ha : A.PosDef) (hb : B.PosDef) : (wired W A B).PosDef := by
  rw [(wired_hermitian W ha.isHermitian hb.isHermitian).posDef_iff_eigenvalues_pos]
  intro i
  obtain ⟨j,hj⟩ := eigenvalue_product W ha.isHermitian hb.isHermitian i
  rw [hj]
  exact mul_pos (ha.eigenvalues_pos _) (hb.eigenvalues_pos _)

theorem wired_read (P A : Mat d) (hb : State B) :
    reading (wired W P 1) (wired W A B) = reading P A := by
  unfold reading
  rw [wired_mul, one_mul, wired_trace, state_trace hb, mul_one]

theorem wired_match (h : MomentMatch A C) (B : Mat e) (b : B.IsHermitian) :
    MomentMatch (wired W A B) (wired W C B) := by
  intro k
  unfold reading
  rw [wired_pow, wired_mul, wired_mul, wired_trace, wired_trace,
    ← pow_succ B, ctrace_moment b]
  simpa only [Complex.mul_re, Complex.ofReal_im, mul_zero, sub_zero, Complex.ofReal_re] using
    congrArg (fun r => r * ∑ i, b.eigenvalues i ^ (k+1)) (h k)

def term (x : ℝ) : ℝ := -(x * Real.log x) / Real.log 2

theorem term_product (x y : ℝ) :
    term (x * y) = term x * y + x * term y := by
  by_cases hx : x = 0
  · simp [hx,term]
  by_cases hy : y = 0
  · simp [hy,term]
  unfold term
  rw [Real.log_mul hx hy]
  ring

/-- Additivity, including singular factors and arbitrary fixed global wiring. -/
theorem wired_entropy (ha : State A) (hb : State B) :
    entropyBits (wired_hermitian W ha.1.isHermitian hb.1.isHermitian).eigenvalues =
      entropyBits ha.1.isHermitian.eigenvalues + entropyBits hb.1.isHermitian.eigenvalues := by
  have h := all_statistics (wired_moments W ha.1.isHermitian hb.1.isHermitian) term
  rw [Fintype.sum_prod_type (fun i : d × e =>
    term (ha.1.isHermitian.eigenvalues i.1 * hb.1.isHermitian.eigenvalues i.2))] at h
  simp only [term_product, Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.sum_mul,
    weights_sum ha, weights_sum hb, mul_one, one_mul] at h
  exact h

theorem wired_deficit [Nonempty d] [Nonempty e] (ha : State A) (hb : State B) :
    deficit (wired_hermitian W ha.1.isHermitian hb.1.isHermitian).eigenvalues =
      deficit ha.1.isHermitian.eigenvalues + deficit hb.1.isHermitian.eigenvalues := by
  unfold deficit
  rw [wired_entropy W ha hb, Fintype.card_prod, Nat.cast_mul, Real.log_mul (by positivity) (by positivity)]
  ring

theorem total_of_wired [Nonempty d] [Nonempty e] (ha : State A) (hb : State B)
    {F : Mat (d × e)} (c : F.IsHermitian) (hat : MomentMatch (wired W A B) F) :
    symmetricInfo c +
      orderedInfo (wired_hermitian W ha.1.isHermitian hb.1.isHermitian) c =
        deficit ha.1.isHermitian.eigenvalues + deficit hb.1.isHermitian.eigenvalues := by
  rw [twirl_sum _ _ hat, wired_deficit W ha hb]

end

end SymmetryOrderLaw.Device
