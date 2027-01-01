import Unified.FiniteExcitation
import Unified.RegularWeyl

/-! The constructed Hilbert space is genuinely infinite dimensional. -/
noncomputable section
namespace Unified.Coherent
open Slab ComplexConjugate
open scoped ComplexInnerProductSpace

variable {I H : Type*} {d : I → ℝ} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
  (G : Family d H)

def fluctuation (G : Family d H) (i : I) := G.ket (kick d 1 i) - gauss 1 • G.ket 0

theorem fluctuation_ne (i : I) : fluctuation G i ≠ 0 := by
  intro h
  have e := congrArg norm (sub_eq_zero.mp h)
  rw [ket_norm,norm_smul,ket_norm,mul_one,gauss,Complex.norm_exp,Complex.ofReal_re] at e
  exact (Real.exp_lt_one_iff.mpr (by norm_num : -(1:ℝ)^2/2 < 0)).ne e.symm

theorem mode_vac (hd : ∀ i, 0 < d i) (i : I) :
    ⟪G.ket 0,G.ket (kick d 1 i)⟫ = gauss 1 := by
  rw [G.overlap,kernel,zero_left,phase_zero,mul_one,sub_zero,amplitude,kick_size hd,gauss]

theorem separated (hd : ∀ i, 0 < d i) {i j : I} (ne : i ≠ j) :
    ⟪G.ket (kick d 1 i),G.ket (kick d 1 j)⟫ = gauss 1 * gauss 1 := by
  have h : kick d 1 i j = 0 := Finsupp.single_eq_of_ne ne.symm
  have z := (kick_disjoint (d := d) 1 j (kick d 1 i) h).1
  have g := (kick_disjoint (d := d) 1 j (-kick d 1 i) (by simp [h])).2
  rw [G.overlap,kernel,anti,z,neg_zero,phase_zero,mul_one,sub_eq_add_neg,
    amplitude,g,size_neg,kick_size hd,kick_size hd,gauss,← Complex.exp_add,
    ← Complex.ofReal_add,neg_add,add_div]

theorem independent (hd : ∀ i, 0 < d i) : LinearIndependent ℂ (fluctuation G) := by
  apply linearIndependent_of_ne_zero_of_inner_eq_zero (fluctuation_ne G)
  intro i j ne
  have real : conj (gauss 1) = gauss 1 := by rw [gauss,← Complex.exp_conj,Complex.conj_ofReal]
  have e : ⟪G.ket (kick d 1 i),G.ket 0⟫ = gauss 1 := by
    rw [← inner_conj_symm,mode_vac G hd,real]
  unfold fluctuation
  rw [inner_sub_left,inner_sub_right,inner_sub_right,inner_smul_right,inner_smul_left,
    inner_smul_right,inner_smul_left,separated G hd ne,mode_vac G hd,e,G.overlap,diagonal,real]
  ring

include G in
theorem unbounded_dimension [Infinite I] (hd : ∀ i, 0 < d i) : ¬FiniteDimensional ℂ H := by
  intro _
  exact Infinite.not_finite (independent G hd).finite

end Unified.Coherent
