import Unified.Arc
import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog

/-! The arc bends below its boundary entropy deficit before returning
above it. Two interior points give different positive spectra. -/
noncomputable section
namespace Unified.Doublet
open Finset

def small : ℝ := 1/2^21
def E (x : ℝ) := bits (law x)

theorem middle : small ∈ Set.Ioo (0:ℝ) (1/9) := by norm_num [small]

theorem log_small : Real.log (2*small) ≤ -10 := by
  have h := Real.log_le_sub_one_of_pos (by norm_num : (0:ℝ) < 2⁻¹)
  rw [Real.log_inv] at h
  rw [show 2*small = ((2:ℝ)^20)⁻¹ by norm_num [small],Real.log_inv,Real.log_pow]
  norm_num at h ⊢
  linarith

theorem scaled {x : ℝ} (hx : 0 < x) :
    x*Real.log x + x*Real.log 2 ≤ 2*x^2-x := by
  have h := Real.log_le_sub_one_of_pos (show 0 < 2*x by positivity)
  rw [Real.log_mul (by norm_num) hx.ne'] at h
  linarith [mul_le_mul_of_nonneg_left h hx.le]

theorem falls : E small < E 0 := by
  have s : small ∈ Set.Icc (0:ℝ) (1/9) := ⟨middle.1.le,middle.2.le⟩
  have a : 0 < lo small := lt_of_lt_of_le middle.1 (least s 1)
  have b : 0 < hi small := lt_of_lt_of_le middle.1 (least s 2)
  have c := middle.1
  have z := log_small
  rw [Real.log_mul (by norm_num) c.ne'] at z
  have q : 2*(lo small)^2-lo small + (2*(hi small)^2-hi small) =
      small^2-small+disc small := by
    unfold lo hi
    linear_combination Real.sq_sqrt (bounds s).1
  have u := (bounds s).2.1
  have l : small^2-small ≤ 0 := by nlinarith [middle.2]
  have e := congrArg (fun v => v * Real.log 2) (symmetric s).1
  dsimp only at e
  unfold E bits
  rw [left]
  apply (div_lt_div_iff_of_pos_right (Real.log_pos (by norm_num : (1:ℝ) < 2))).mpr
  have log : Real.log (1/2) = -Real.log 2 := by rw [one_div,Real.log_inv]
  simp only [Fin.sum_univ_succ,Fin.sum_univ_zero,Matrix.cons_val_zero,Matrix.cons_val_succ,
    law,Examples.d,log,zero_mul,add_zero,zero_add]
  linarith [scaled a,scaled b,mul_le_mul_of_nonneg_left z c.le]

theorem entropy_continuous : ContinuousOn E (Set.Icc (0:ℝ) (1/9)) := by
  have u (i : Fin 3) : ContinuousOn (fun x => law x i) (Set.Icc (0:ℝ) (1/9)) := by
    have nz : ∀ x ∈ Set.Icc (0:ℝ) 9⁻¹, 27*x+4 ≠ 0 := fun x h => by linarith [h.1]
    fin_cases i <;> simp [law,lo,hi,disc] <;> fun_prop (disch := first | exact nz | norm_num)
  unfold E bits
  exact (continuousOn_const.add (continuousOn_finset_sum _ (fun i _ =>
    Real.continuous_mul_log.comp_continuousOn (u i)))).div_const _

theorem two_hits :
    ∃ x y : ℝ, x ∈ Set.Ioo 0 small ∧ y ∈ Set.Ioo small (1/9) ∧ E x = E y := by
  have endval : E 0 < E (1/9) := by
    rw [E,E,left,right]
    exact Examples.same_gain_different_bits.2.2
  obtain ⟨m,l,u⟩ := exists_between falls
  have v := u.trans endval
  obtain ⟨x,hx,h⟩ := intermediate_value_Icc' middle.1.le
    (entropy_continuous.mono (Set.Icc_subset_Icc_right middle.2.le)) ⟨l.le,u.le⟩
  obtain ⟨y,hy,k⟩ := intermediate_value_Icc middle.2.le
    (entropy_continuous.mono (Set.Icc_subset_Icc_left middle.1.le)) ⟨l.le,v.le⟩
  refine ⟨x,y,⟨hx.1.lt_of_ne ?_,hx.2.lt_of_ne ?_⟩,
    ⟨hy.1.lt_of_ne ?_,hy.2.lt_of_ne ?_⟩,h.trans k.symm⟩
  · rintro rfl; exact u.ne' h
  · intro e; rw [e] at h; exact l.ne h
  · intro e; rw [← e] at k; exact l.ne k
  · intro e; rw [e] at k; exact v.ne' k

end Unified.Doublet
