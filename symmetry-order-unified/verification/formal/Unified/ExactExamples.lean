import Unified.Family
import Unified.Examples

/-! The exact common bit value in (37) and the realization of both
counterexamples by diagonal density matrices, with the original readouts. -/
noncomputable section
namespace Unified.Examples
open Finset Matrix SymmetryOrderLaw SymmetryOrder.Kraus
open scoped ComplexOrder

theorem common_third : bits a = 1/3 ∧ bits b = 1/3 := by
  have h₆ : Real.log 6 = Real.log 2 + Real.log 3 := by
    rw [← Real.log_mul (by norm_num : (2:ℝ) ≠ 0) (by norm_num : (3:ℝ) ≠ 0)]
    norm_num
  have h : bits a = 1/3 := by
    unfold bits
    simp only [a,Fin.sum_univ_succ,Matrix.cons_val_zero, Matrix.cons_val_succ,
      Fin.sum_univ_zero, add_zero,Fintype.card_fin,Nat.cast_ofNat]
    simp_rw [Real.log_div (by norm_num : (1:ℝ) ≠ 0) (by norm_num : (6:ℝ) ≠ 0),
      Real.log_div (by norm_num : (2:ℝ) ≠ 0) (by norm_num : (3:ℝ) ≠ 0),
      Real.log_one,h₆]
    rw [div_eq_iff (Real.log_pos (by norm_num : (1:ℝ) < 2)).ne']
    ring
  exact ⟨h, same_bits_different_gain.1.symm.trans h⟩

theorem integer_checks :
    (3:ℕ)^6 * 12^12 = 8^8 * 9^9 ∧ (9:ℕ)^9 < 2^9 * 7^7 := by norm_num

theorem diagonal_state {p : Fin 3 → ℝ} (hp : Valid p) :
    SymmetryOrderLaw.State (SymmetryOrder.Kraus.diag p) := by
  have h := (spectrum_diagonal hp).state
  exact ⟨h.1,by rw [h.2, Complex.one_re]⟩

theorem diagonal_readouts {p : Fin 3 → ℝ} (hp : Valid p) :
    predictionRead _ (diagonal_state hp) = gain p (1/2) ∧
    entropyRead _ (diagonal_state hp) = bits p := by
  have h := spectrum_diagonal hp
  exact ⟨(gain_stat h).symm,(spectrum_deficit (diagonal_state hp) h).trans (bits_deficit _).symm⟩

theorem matrix_separations :
    let ha := diagonal_state valid.1
    let hb := diagonal_state valid.2.1
    let hc := diagonal_state valid.2.2.1
    let hd := diagonal_state valid.2.2.2
    entropyRead _ ha = 1/3 ∧ entropyRead _ hb = 1/3 ∧
    predictionRead _ ha = 1/9 ∧ predictionRead _ hb = 13/105 ∧
    predictionRead _ hc = 1/5 ∧ predictionRead _ hd = 1/5 ∧
    entropyRead _ hd < entropyRead _ hc := by
  obtain ⟨pa,ea⟩ := diagonal_readouts valid.1
  obtain ⟨pb,eb⟩ := diagonal_readouts valid.2.1
  obtain ⟨pc,ec⟩ := diagonal_readouts valid.2.2.1
  obtain ⟨pd,ed⟩ := diagonal_readouts valid.2.2.2
  obtain ⟨_,aa,bb⟩ := same_bits_different_gain
  obtain ⟨cc,dd,lt⟩ := same_gain_different_bits
  dsimp only
  rw [pa,pb,pc,pd,ea,eb,ec,ed]
  exact ⟨common_third.1,common_third.2,aa,bb,cc,dd,lt⟩

end Unified.Examples
