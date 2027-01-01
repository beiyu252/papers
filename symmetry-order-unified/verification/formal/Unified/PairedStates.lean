import Unified.PartialOrbit

/-!
A family of positive definite states with a readable array of complex
coordinates. Throughout, the coordinates have modulus at most one.
-/
noncomputable section
namespace Unified.Sampling

open Set Filter Topology Matrix SymmetryOrderLaw Contact
open scoped ComplexOrder Matrix.Norms.Operator

variable {N : Type} [Fintype N] [DecidableEq N]

def pair (z : N → ℂ) : Mat (N ⊕ N) :=
  fromBlocks 1 (diagonal z) (diagonal z)ᴴ 1

def scale (N : Type) [Fintype N] : ℝ := (4 * Fintype.card N : ℝ)⁻¹

def pack (z : N → ℂ) : Mat (N ⊕ N) := scale N • (1 + pair z)

omit [DecidableEq N] [Fintype N] in
theorem modulus (z : ℂ) :
    star z * z = ((‖z‖ ^ 2 : ℝ) : ℂ) := by
  rw [mul_comm,Complex.star_def,Complex.mul_conj,Complex.normSq_eq_norm_sq]

theorem semipositive {z : N → ℂ} (hz : ∀ i, ‖z i‖ ≤ 1) : (pair z).PosSemidef := by
  letI : Invertible (1 : Mat N) := ⟨1,mul_one _,one_mul _⟩
  apply (PosDef.fromBlocks₁₁ _ _ (PosDef.one (n := N) (R := ℂ))).mpr
  rw [← invOf_eq_nonsing_inv,invOf_one,Matrix.mul_one,diagonal_conjTranspose,
    diagonal_mul_diagonal,← diagonal_one,diagonal_sub,posSemidef_diagonal_iff]
  intro i
  rw [Pi.star_apply,modulus,Complex.nonneg_iff]
  simp only [Complex.sub_re,Complex.one_re,Complex.ofReal_re,Complex.sub_im,
    Complex.one_im,Complex.ofReal_im,sub_zero,and_true,sub_nonneg]
  simpa using pow_le_pow_left₀ (norm_nonneg _) (hz i) 2

omit [DecidableEq N] in
theorem block_trace (A B C D : Mat N) : (fromBlocks A B C D).trace = A.trace + D.trace := by
  simp [Matrix.trace,Fintype.sum_sum_type]

theorem coordinate (z : N → ℂ) (i : N) :
    pack z (.inl i) (.inr i) = scale N • z i := by
  simp [pack,pair]

variable [Nonempty N]

omit [DecidableEq N] in
theorem scale_pos : 0 < scale N := by
  have : 0 < Fintype.card N := Fintype.card_pos
  unfold scale
  positivity

theorem positive {z : N → ℂ} (hz : ∀ i, ‖z i‖ ≤ 1) : (pack z).PosDef :=
  (PosDef.one.add_posSemidef (semipositive hz)).smul scale_pos

theorem valid {z : N → ℂ} (hz : ∀ i, ‖z i‖ ≤ 1) : State (pack z) := by
  refine ⟨(positive hz).posSemidef,?_⟩
  have n : (Fintype.card N : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  simp only [pack,pair,Matrix.trace_smul,Matrix.trace_add,block_trace,Matrix.trace_one,
    Fintype.card_sum,Complex.smul_re,Complex.add_re,Complex.natCast_re,Nat.cast_add,
    smul_eq_mul,scale]
  field_simp
  ring

end Unified.Sampling
