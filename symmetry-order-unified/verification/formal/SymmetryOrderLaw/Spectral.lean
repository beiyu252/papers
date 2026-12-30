import Mathlib.Analysis.Matrix
import Mathlib.LinearAlgebra.Matrix.Spectrum
import Mathlib.Tactic.Ring

/-!
Block projectors in arbitrary finite dimension. The parameter a is an
eigenvalue, not the label of an eigenvector. The sum over the image of the
eigenvalue function therefore treats a repeated root as a single block.
-/

namespace SymmetryOrderLaw

open Matrix Finset

noncomputable section

variable {d : Type} [Fintype d] [DecidableEq d]

abbrev Mat (d : Type) := Matrix d d ℂ

def mask (v : d → ℝ) (a : ℝ) : Mat d :=
  diagonal (fun i => if v i = a then (1 : ℂ) else 0)

def block {A : Mat d} (h : A.IsHermitian) (a : ℝ) : Mat d :=
  let U : Mat d := h.eigenvectorUnitary
  U * mask h.eigenvalues a * star U

theorem mask_sq (v : d → ℝ) (a : ℝ) : mask v a * mask v a = mask v a := by
  unfold mask
  rw [diagonal_mul_diagonal]
  congr 1
  funext i
  by_cases h : v i = a <;> simp [h]

omit [Fintype d] in
theorem mask_star (v : d → ℝ) (a : ℝ) : star (mask v a) = mask v a := by
  ext i j
  by_cases hij : i = j
  · subst j
    by_cases hi : v i = a <;> simp [mask, hi]
  · simp [mask, hij, Ne.symm hij]

theorem block_sq {A : Mat d} (h : A.IsHermitian) (a : ℝ) :
    block h a * block h a = block h a := by
  let U : Mat d := h.eigenvectorUnitary
  have e : star U * U = 1 := mem_unitaryGroup_iff'.mp h.eigenvectorUnitary.property
  let P := mask h.eigenvalues a
  change U * P * star U * (U * P * star U) = U * P * star U
  rw [← mul_assoc, ← mul_assoc, mul_assoc (U * P) (star U), e, mul_one,
    mul_assoc U P P, show P * P = P from mask_sq _ _]

theorem block_star {A : Mat d} (h : A.IsHermitian) (a : ℝ) :
    star (block h a) = block h a := by
  simp only [block, Matrix.star_mul, star_star, mask_star, mul_assoc]

theorem spectral_pow {A : Mat d} (h : A.IsHermitian) (n : ℕ) :
    A ^ n = (h.eigenvectorUnitary : Mat d) *
      diagonal (fun i => (h.eigenvalues i : ℂ)^n) * star (h.eigenvectorUnitary : Mat d) := by
  let U : Mat d := h.eigenvectorUnitary
  let D : Mat d := diagonal (fun i => (h.eigenvalues i : ℂ))
  have ua : U * star U = 1 := mem_unitaryGroup_iff.mp h.eigenvectorUnitary.property
  have ub : star U * U = 1 := mem_unitaryGroup_iff'.mp h.eigenvectorUnitary.property
  have ha : A = U * D * star U := h.spectral_theorem
  have hp : A^n = U * D^n * star U := by
    induction n with
    | zero => simp [ua]
    | succ n ih =>
      rw [pow_succ, ih, ha, ← mul_assoc, ← mul_assoc, mul_assoc (U * D^n) (star U),
        ub, mul_one, mul_assoc U (D^n) D, ← pow_succ]
  rw [hp]
  unfold D
  rw [diagonal_pow]
  rfl

theorem mask_sum (v : d → ℝ) (n : ℕ) :
    diagonal (fun i => (v i : ℂ)^n) =
      ∑ a ∈ univ.image v, ((a : ℂ)^n) • mask v a := by
  ext i j
  by_cases hij : i = j
  · subst j
    simp [Matrix.sum_apply, mask, mul_ite, mem_image_of_mem v (mem_univ i)]
  · simp [Matrix.sum_apply, mask, hij]

theorem block_expansion {A : Mat d} (h : A.IsHermitian) (n : ℕ) :
    A^n = ∑ a ∈ univ.image h.eigenvalues, ((a : ℂ)^n) • block h a := by
  rw [spectral_pow h, mask_sum h.eigenvalues]
  simp only [Finset.mul_sum, Finset.sum_mul, mul_smul_comm, smul_mul_assoc, block]

theorem trace_moment {A : Mat d} (h : A.IsHermitian) (n : ℕ) :
    (A^n).trace.re = ∑ i, (h.eigenvalues i)^n := by
  rw [spectral_pow h, trace_mul_cycle, mem_unitaryGroup_iff'.mp h.eigenvectorUnitary.property,
    one_mul, trace_diagonal]
  simp [Complex.re_sum, ← Complex.ofReal_pow]

end

end SymmetryOrderLaw
