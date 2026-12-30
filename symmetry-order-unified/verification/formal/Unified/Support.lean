import Unified.Information
import Mathlib.Analysis.Matrix.Order

/-! Support matters for singular states. Real.log 0 = 0 in Lean is
used only to define a matrix function that is zero on the kernel.
An explicit kernel condition chooses the finite branch of relative entropy. -/
noncomputable section
namespace Unified
open SymmetryOrderLaw Matrix Finset MeasureTheory
open SymmetryOrder.Kraus (mixed)
open scoped ComplexOrder MatrixOrder

variable {ι : Type} [Fintype ι] [DecidableEq ι] {A B : Mat ι}

/-- In finite dimension for Hermitian matrices, support inclusion is
exactly the reverse inclusion of kernels. -/
def SupportedIn (A B : Mat ι) : Prop :=
  ∀ x : ι → ℂ, B *ᵥ x = 0 → A *ᵥ x = 0

/-- Functional calculus in the basis of the distinct spectral blocks. -/
def spectralOperator (b : B.IsHermitian) (f : ℝ → ℝ) : Mat ι :=
  ∑ z ∈ levels b, (f z : ℂ) • block b z

theorem spectral_reading (A : Mat ι) (b : B.IsHermitian) (f : ℝ → ℝ) :
    reading A (spectralOperator b f) = against A b f := by
  rw [reading, trace_mul_comm, spectralOperator, Finset.sum_mul, trace_sum, Complex.re_sum]
  refine sum_congr rfl fun z _ => ?_
  rw [smul_mul_assoc, trace_smul, smul_eq_mul, Complex.re_ofReal_mul]
  rfl

theorem spectral_diagonal (b : B.IsHermitian) (f : ℝ → ℝ) :
    let V : Mat ι := b.eigenvectorUnitary
    spectralOperator b f =
      V * diagonal (fun i => (f (b.eigenvalues i) : ℂ)) * star V := by
  have hm : diagonal (fun i => (f (b.eigenvalues i) : ℂ)) =
      ∑ z ∈ levels b, (f z : ℂ) • mask b.eigenvalues z := by
    ext i j
    by_cases h : i = j
    · subst j
      simp [Matrix.sum_apply, mask, levels, mem_image_of_mem _ (mem_univ i)]
    · simp [Matrix.sum_apply, mask, h]
  dsimp only
  rw [hm]
  simp only [spectralOperator, Finset.mul_sum, Finset.sum_mul, mul_smul_comm,
    smul_mul_assoc, block]

theorem zero_block_weight (b : B.IsHermitian) (m : MomentMatch A B) :
    reading A (block b 0) = 0 := by
  have hz := kernel_weight_zero b m
  rw [← spectral_reading, spectral_diagonal] at hz
  simpa [block, mask, apply_ite Complex.ofReal] using hz

theorem zero_block_fixes_kernel (b : B.IsHermitian) (x : ι → ℂ) (hx : B *ᵥ x = 0) :
    block b 0 *ᵥ x = x := by
  let V : Mat ι := b.eigenvectorUnitary
  have l : star V * V = 1 := mem_unitaryGroup_iff'.mp b.eigenvectorUnitary.property
  have r : V * star V = 1 := mem_unitaryGroup_iff.mp b.eigenvectorUnitary.property
  let y := star V *ᵥ x
  have dy : diagonal (fun i => (b.eigenvalues i : ℂ)) *ᵥ y = 0 := by
    have h := congrArg (fun z => star V *ᵥ z) hx
    have eb : B = V * diagonal (fun i => (b.eigenvalues i : ℂ)) * star V :=
      b.spectral_theorem
    dsimp only at h
    rw [eb, mulVec_mulVec, ← mul_assoc, ← mul_assoc, l, one_mul,
        ← mulVec_mulVec, mulVec_zero] at h
    exact h
  have my : mask b.eigenvalues 0 *ᵥ y = y := by
    funext i
    rw [mask, mulVec_diagonal]
    by_cases h : b.eigenvalues i = 0
    · rw [if_pos h,one_mul]
    · have he := congrFun dy i
      rw [mulVec_diagonal, Pi.zero_apply] at he
      rw [if_neg h, zero_mul]
      exact ((mul_eq_zero.mp he).resolve_left (Complex.ofReal_ne_zero.mpr h)).symm
  change (V * mask b.eigenvalues 0 * star V) *ᵥ x = x
  rw [← mulVec_mulVec, ← mulVec_mulVec]
  change V *ᵥ (mask b.eigenvalues 0 *ᵥ y) = x
  rw [my, show y = star V *ᵥ x from rfl, mulVec_mulVec, r, one_mulVec]


theorem zero_block_sqrt (ha : State A) (b : B.IsHermitian) (m : MomentMatch A B) :
    block b 0 * CFC.sqrt A = 0 := by
  let P := block b 0
  let R := CFC.sqrt A
  have hp : Pᴴ = P := block_star b 0
  have hr : Rᴴ = R := (CFC.sqrt_nonneg A).posSemidef.isHermitian
  have hrr : R * R = A := CFC.sqrt_mul_sqrt_self A ha.1.nonneg
  have e : ((P*R)ᴴ * (P*R)).trace = (A*P).trace := by
    rw [conjTranspose_mul,hr,hp,← mul_assoc,mul_assoc R P P,
      show P*P=P from block_sq b 0,trace_mul_cycle,hrr]
  apply trace_conjTranspose_mul_self_eq_zero_iff.mp
  apply Complex.ext
  · rw [e]; exact zero_block_weight b m
  · exact (Complex.nonneg_iff.mp (posSemidef_conjTranspose_mul_self (P*R)).trace_nonneg).2.symm

theorem supported_of_moments (ha : State A) (b : B.IsHermitian) (m : MomentMatch A B) :
    SupportedIn A B := by
  have h := congrArg Matrix.conjTranspose (zero_block_sqrt ha b m)
  have hr : (CFC.sqrt A)ᴴ = CFC.sqrt A := (CFC.sqrt_nonneg A).posSemidef.isHermitian
  rw [conjTranspose_mul,hr,show (block b 0)ᴴ = block b 0 from block_star b 0,
    conjTranspose_zero] at h
  have hmul : A * block b 0 = 0 := by
    conv_lhs => lhs; rw [← CFC.sqrt_mul_sqrt_self A ha.1.nonneg]
    rw [mul_assoc,h,mul_zero]
  intro x hx
  rw [← zero_block_fixes_kernel b x hx, mulVec_mulVec, hmul, zero_mulVec]

end Unified
