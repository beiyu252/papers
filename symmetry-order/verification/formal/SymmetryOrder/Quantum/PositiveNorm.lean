import SymmetryOrder.Quantum.Density
import Mathlib.Analysis.Normed.Operator.Compact
import Mathlib.Analysis.InnerProductSpace.Rayleigh

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Density

/-! # Positive operators and the norm bound required for spectral extraction -/

variable {H ι : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    {T : H →L[ℂ] H} (hT : T.IsPositive)


lemma swap (x y : H) (h : T.IsPositive) : inner ℂ x (T y) = inner ℂ (T x) y := by
  simpa only [h.isSelfAdjoint.adjoint_eq] using ContinuousLinearMap.adjoint_inner_right T x y

omit [CompleteSpace H] in
lemma form_upper (T : H →L[ℂ] H) (x : H) :
    (inner ℂ x (T x)).re ≤ ‖T‖ * ‖x‖^2 := by
  refine (le_abs_self _).trans ((Complex.abs_re_le_norm _).trans
    ((norm_inner_le_norm _ _).trans ?_))
  nlinarith only [mul_le_mul_of_nonneg_left (T.le_opNorm x) (norm_nonneg x)]

include hT

lemma square_bound (x : H) : ‖T x‖^2 ≤ ‖T‖ * (inner ℂ x (T x)).re := by
  by_cases h : T = 0
  · simp [h]
  have hn := norm_pos_iff.mpr h
  have hp : 0 ≤ (inner ℂ ((‖T‖:ℂ) • x - T x) (T ((‖T‖:ℂ) • x - T x))).re :=
    hT.re_inner_nonneg_right _
  rw [map_sub,map_smul,inner_sub_left,inner_smul_left,inner_sub_right,
    inner_smul_right,inner_sub_right,inner_smul_right,swap x (T x) hT,
    inner_self_eq_norm_sq_to_K] at hp
  have hr : ((‖T x‖:ℂ)^2).re = ‖T x‖^2 := by rw [← Complex.ofReal_pow,Complex.ofReal_re]
  simp only [Complex.conj_ofReal,Complex.sub_re,Complex.re_ofReal_mul] at hp
  erw [hr] at hp
  apply le_of_mul_le_mul_left _ hn
  linarith only [hp,form_upper T (T x)]

lemma defect_bound {x : H} (hx : ‖x‖ = 1) :
    ‖(‖T‖:ℂ) • x - T x‖^2 ≤ ‖T‖^2 - ‖T x‖^2 := by
  rw [norm_sub_sq (𝕜 := ℂ),norm_smul,Complex.norm_real,Real.norm_eq_abs,abs_norm,
    hx,mul_one,inner_smul_left,Complex.conj_ofReal]
  change ‖T‖^2 - 2*((‖T‖:ℂ) * inner ℂ x (T x)).re + ‖T x‖^2 ≤ _
  rw [Complex.re_ofReal_mul]
  linarith only [square_bound hT x]

theorem columns_summable (b : HilbertBasis ι ℂ H)
    (tr : Summable (fun i => inner ℂ (b i) (T (b i)))) :
    Summable (fun i => ‖T (b i)‖^2) :=
  Summable.of_nonneg_of_le (fun _ => sq_nonneg _) (fun i => square_bound hT (b i))
    ((Complex.hasSum_re tr.hasSum).summable.mul_left _)

end Density

end SymmetryOrder

end
