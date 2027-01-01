import Unified.PairedSpectrum

/-! The second power sum detects a change in one modulus when all
other moduli remain fixed. -/
noncomputable section
namespace Unified.Sampling

open Set Filter Topology Matrix SymmetryOrderLaw Contact
open scoped ComplexOrder Matrix.Norms.Operator

variable {N : Type} [Fintype N] [DecidableEq N]

theorem side_square (z : N → ℂ) :
    ((side z ^ 2).trace).re = 2 * ∑ i, ‖z i‖ ^ 2 := by
  have e (i : N) : z i * star (z i) = ((‖z i‖ ^ 2 : ℝ) : ℂ) :=
    (mul_comm _ _).trans (modulus _)
  change ((fromBlocks (0 : Mat N) (diagonal z) (diagonal z)ᴴ 0 ^ 2).trace).re = _
  simp only [sq (fromBlocks _ _ _ _),fromBlocks_multiply,block_trace,Matrix.zero_mul,zero_add,
    add_zero,diagonal_conjTranspose,diagonal_mul_diagonal,trace_diagonal,
    Pi.star_apply,e,modulus,Complex.add_re,Complex.re_sum,Complex.ofReal_re,two_mul]

theorem purity (z : N → ℂ) :
    ((pack z ^ 2).trace).re = scale N ^ 2 *
      (4 * (Fintype.card (N ⊕ N) : ℝ) + 2 * ∑ i, ‖z i‖ ^ 2) := by
  have e : (side z).trace = 0 := by
    change (fromBlocks (0 : Mat N) (diagonal z) (diagonal z)ᴴ 0).trace = 0
    rw [block_trace,trace_zero,add_zero]
  rw [affine,smul_pow,Matrix.trace_smul,Complex.smul_re,smul_eq_mul,
    sq ((1 + 1) + side z)]
  simp only [mul_add,add_mul,Matrix.mul_one,Matrix.one_mul,← sq (side z),Matrix.trace_add,
    Matrix.trace_one,e,Complex.add_re,Complex.zero_re,Complex.natCast_re,side_square]
  ring

variable [Nonempty N]

theorem necessary {z w : N → ℂ} {v : State (pack z)} {u : State (pack w)}
    (sp : sameSpectrum (⟨_,v⟩ : Snapshot (N ⊕ N)) ⟨_,u⟩) :
    ∑ i, ‖z i‖ ^ 2 = ∑ i, ‖w i‖ ^ 2 := by
  have e : ∑ i, v.1.1.eigenvalues i ^ 2 = ∑ i, u.1.1.eigenvalues i ^ 2 :=
    powers_of_multiplicity _ _ sp 2
  rw [← trace_moment v.1.1,← trace_moment u.1.1,purity,purity] at e
  exact mul_left_cancel₀ (by norm_num : (2:ℝ) ≠ 0) (add_left_cancel
    (mul_left_cancel₀ (pow_ne_zero 2 (scale_pos (N := N)).ne') e))

end Unified.Sampling
