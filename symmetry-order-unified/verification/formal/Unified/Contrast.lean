import Unified.Qubit

/-! Why the reference state matters. Both preparations in each
two-level experiment are pure. The optimal values differ by one. -/
noncomputable section
namespace Unified.Qubit
open Matrix SymmetryOrderLaw Finset
open scoped ComplexOrder

theorem identical_total {ι : Type} [Fintype ι] [DecidableEq ι] {A : Mat ι} (ha : State A)
    {t : ℝ} (ht : t ∈ Set.Ioo (0:ℝ) 1) :
    (binaryTrial ha ha ht).total = 0 := by
  let T := binaryTrial ha ha ht
  refine le_antisymm (T.sym_le ⊤ ?_) (T.range ⊤).1
  intro Y _
  have h := loss_nonnegative ha Y 0
  rw [loss_expand ha] at h
  simp only [ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, mul_zero, zero_mul,
    sub_zero,zero_add] at h
  rw [binary_gain,pairValue,sub_self,mul_zero]
  linarith

theorem orthogonal_total :
    (binaryTrial (pure_state (x:=1) (y:=0) (by norm_num))
     (pure_state (x:=0) (y:=1) (by norm_num))
     (show (1:ℝ)/2 ∈ Set.Ioo 0 1 by norm_num)).total = 1 := by
  let T := binaryTrial (pure_state (x:=1) (y:=0) (by norm_num))
     (pure_state (x:=0) (y:=1) (by norm_num))
     (show (1:ℝ)/2 ∈ Set.Ioo 0 1 by norm_num)
  have hy : phase.IsHermitian := by
    apply Matrix.ext
    intro i j
    fin_cases i <;> fin_cases j <;> simp [phase]
  let Y : selfAdjoint Q := ⟨phase,hy⟩
  have e : T.gain Y = 1 := by
    rw [binary_gain,pairValue]
    have sq : Real.sqrt (1/2 * (1-1/2)) = 1/2 :=
      (Real.sqrt_eq_iff_mul_self_eq_of_pos (by norm_num)).mpr (by norm_num)
    rw [sq]
    change 2 * _ * (reading (pure 1 0) phase - reading (pure 0 1) phase) -
      (1/2 * reading (pure 1 0) (phase*phase) +
        (1-1/2) * reading (pure 0 1) (phase*phase)) = 1
    norm_num [phase, pure, reading, Matrix.trace, Matrix.mul_apply, Fin.sum_univ_two,Two]
  have hs : T.gain Y ≤ T.sym ⊤ := T.test ⊤ (show Y ∈ (⊤ : AddSubgroup _) from trivial)
  rw [e] at hs
  exact le_antisymm (T.range ⊤).2 hs

end Unified.Qubit
