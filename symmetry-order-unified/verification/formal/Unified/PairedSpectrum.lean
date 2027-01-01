import Unified.PairedDynamics

/-! Diagonal phase changes do not alter the spectrum. -/
noncomputable section
namespace Unified.Sampling

open Set Filter Topology Matrix SymmetryOrderLaw Contact
open scoped ComplexOrder Matrix.Norms.Operator

variable {N : Type} [Fintype N] [DecidableEq N]

def turn (u : N → ℂ) : Mat (N ⊕ N) := fromBlocks (diagonal u) 0 0 1

omit [DecidableEq N] [Fintype N] in
theorem inv_phase {u : N → ℂ} (hu : ∀ i, ‖u i‖ = 1) (i : N) :
    star u i * u i = 1 := by
  rw [Pi.star_apply,modulus,hu,one_pow,Complex.ofReal_one]

theorem turn_left {u : N → ℂ} (hu : ∀ i, ‖u i‖ = 1) :
    turn (star u) * turn u = 1 := by
  simp only [turn,fromBlocks_multiply,Matrix.zero_mul,Matrix.mul_zero,add_zero,zero_add,
    Matrix.mul_one,diagonal_mul_diagonal,inv_phase hu,diagonal_one,fromBlocks_one]

theorem turn_right {u : N → ℂ} (hu : ∀ i, ‖u i‖ = 1) :
    turn u * turn (star u) = 1 := by
  have e (i : N) : u i * star u i = 1 := (mul_comm _ _).trans (inv_phase hu i)
  simp only [turn,fromBlocks_multiply,Matrix.zero_mul,Matrix.mul_zero,add_zero,zero_add,
    Matrix.mul_one,diagonal_mul_diagonal,e,diagonal_one,fromBlocks_one]

def phaseUnit {u : N → ℂ} (hu : ∀ i, ‖u i‖ = 1) : (Mat (N ⊕ N))ˣ :=
  ⟨turn u,turn (star u),turn_right hu,turn_left hu⟩

theorem turn_side (u z : N → ℂ) :
    turn u * side z * turn (star u) = side (u * z) := by
  change turn u * fromBlocks 0 (diagonal z) (diagonal z)ᴴ 0 * turn (star u) =
    fromBlocks 0 (diagonal (u*z)) (diagonal (u*z))ᴴ 0
  simp only [turn,fromBlocks_multiply,Matrix.zero_mul,Matrix.mul_zero,add_zero,zero_add,
    Matrix.mul_one,Matrix.one_mul,diagonal_conjTranspose,diagonal_mul_diagonal,
    Pi.star_apply,StarMul.star_mul]
  rfl

theorem transform {u : N → ℂ} (hu : ∀ i, ‖u i‖ = 1) (z : N → ℂ) :
    pack (u*z) = ↑(phaseUnit hu) * pack z * ↑(phaseUnit hu)⁻¹ := by
  change pack (u*z) = turn u * pack z * turn (star u)
  rw [affine,affine,Matrix.mul_smul,Matrix.smul_mul]
  simp only [mul_add,add_mul,Matrix.mul_one,turn_right hu,turn_side]

theorem phases {u z : N → ℂ} (hu : ∀ i, ‖u i‖ = 1)
    (v : State (pack (u*z))) (w : State (pack z)) :
    sameSpectrum (⟨_,v⟩ : Snapshot (N ⊕ N)) ⟨_,w⟩ := by
  apply same_multiplicity
  intro n
  change ∑ i, v.1.1.eigenvalues i ^ n = ∑ i, w.1.1.eigenvalues i ^ n
  rw [← trace_moment v.1.1,← trace_moment w.1.1,transform hu,
    Units.conj_pow,Matrix.trace_units_conj]

end Unified.Sampling
