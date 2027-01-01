import Unified.NearbyReadings

/-! Hilbert–Schmidt distance from the reference path in the
finite harmonic construction. -/
noncomputable section
namespace Unified.Nearby

open Set Filter Topology Matrix SymmetryOrderLaw Contact Tolerance
open scoped ComplexOrder Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]
  {L : Mat I →ₗ[ℝ] Mat I} {A : ℝ → Mat I} {X Y : Mat I}
  {a c δ : ℝ} {f g ε : ℝ → ℝ} {J S : Set ℝ}

open Sampling

variable {N : Type} [Fintype N] [DecidableEq N]

omit [Fintype N] in
theorem side_star (z : N → ℂ) : (side z)ᴴ = side z := by
  change (fromBlocks (0 : Mat N) (diagonal z) (diagonal z)ᴴ 0)ᴴ =
    fromBlocks (0 : Mat N) (diagonal z) (diagonal z)ᴴ 0
  rw [fromBlocks_conjTranspose,conjTranspose_zero,conjTranspose_conjTranspose]

theorem pack_difference (z w : N → ℂ) :
    energy (pack z - pack w) = scale N ^ 2 * (2 * ∑ i, ‖z i - w i‖ ^ 2) := by
  rw [energy_eq,Sampling.affine,Sampling.affine,← smul_sub,add_sub_add_left_eq_sub,
    ← map_sub,conjTranspose_smul,star_trivial,side_star,Matrix.smul_mul,Matrix.mul_smul,
    ← sq,smul_smul,← sq,Matrix.trace_smul,Complex.smul_re,smul_eq_mul,side_square]
  rfl

theorem amplitude_cost (z : N → ℂ) (h : (N → ℂ) →ₗ[ℝ] ℂ) :
    energy (pack (attach h z) - pack (attach 0 z)) ≤ ‖h z‖^2 := by
  rw [pack_difference,Fintype.sum_option]
  have p : (1:ℝ) ≤ Fintype.card (Option N) := by
    rw [Fintype.card_option,Nat.cast_add,Nat.cast_one]
    exact le_add_of_nonneg_left (Nat.cast_nonneg _)
  have u : scale (Option N) ≤ 1/4 := by
    change (4 * (Fintype.card (Option N) : ℝ))⁻¹ ≤ _
    rw [← one_div]
    exact one_div_le_one_div_of_le (by norm_num) (by linarith)
  have e : scale (Option N)^2 * 2 ≤ 1 := by
    nlinarith [scale_pos (N := Option N)]
  change scale (Option N)^2 * (2 * (‖h z - 0‖^2 + ∑ i : N, ‖z i - z i‖^2)) ≤ _
  simp only [sub_zero,sub_self,norm_zero,ne_eq,OfNat.ofNat_ne_zero,not_false_eq_true,zero_pow,
    Finset.sum_const_zero,add_zero,← mul_assoc]
  exact mul_le_of_le_one_left (sq_nonneg _) e

end Unified.Nearby
