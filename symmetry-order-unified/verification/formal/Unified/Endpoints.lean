import Unified.Information

/-! Endpoint conventions for the two plots, the chi-square relation and
the purity normalization of the scale curve. -/
noncomputable section
namespace Unified
open Finset Matrix SymmetryOrderLaw

variable {ι : Type} [Fintype ι] [Nonempty ι] {p : ι → ℝ}

theorem density_continuous (hp : ∀ i, 0 ≤ p i) :
    ContinuousOn (density p) (Set.Icc 0 1) := by
  rw [← Set.uIcc_of_le (zero_le_one : (0:ℝ) ≤ 1)]
  exact continuousOn_finset_sum _ fun i _ => kernel_continuous (weight_pos ι) (hp i)

theorem density_at_zero (hn : ∑ i, p i = 1) :
    density p 0 = Fintype.card ι * (∑ i, p i ^ 2) - 1 := by
  have hc : (Fintype.card ι : ℝ) ≠ 0 := by positivity
  have e (x : ℝ) : kernel (weight ι) x 0 =
      Fintype.card ι * x^2 - 2*x + weight ι := by
    by_cases hx : x = 0
    · simp [hx,kernel]
    · rw [kernel,if_neg hx,weight]
      field_simp
      ring
  unfold density
  simp_rw [e]
  rw [sum_add_distrib,sum_sub_distrib,← Finset.mul_sum,← Finset.mul_sum,
    sum_const,card_univ,nsmul_eq_mul,hn,weight,mul_inv_cancel₀ hc]
  ring

omit [Nonempty ι] in
theorem density_at_one (p : ι → ℝ) :
    density p 1 = (univ.filter (fun i => p i = 0)).card * weight ι := by
  have e (x : ℝ) : kernel (weight ι) x 1 = if x = 0 then weight ι else 0 := by
    by_cases hx : x = 0 <;> simp [kernel,hx]
  simp_rw [density,e,← Finset.sum_filter,sum_const,nsmul_eq_mul]

theorem chi_square_identity (hp : ∀ i, 0 ≤ p i) {t : ℝ} (ht : t ∈ Set.Ioo (0:ℝ) 1) :
    (∑ i, (p i - dilute p t i)^2 / dilute p t i) = (1-t) * (gain p t / t) := by
  unfold gain
  rw [sum_div,mul_sum]
  refine sum_congr rfl fun i _ => ?_
  have hd := mix_pos (weight_pos ι) (hp i) ht
  have ht₀ := ht.1
  unfold dilute atom
  field_simp
  ring

omit [Nonempty ι] in
theorem purity_zero_scale [DecidableEq ι] {A : Mat ι} (a : A.IsHermitian) :
    SymmetryOrder.Probe.score 0 a.eigenvalues = (A^2).trace.re := by
  rw [trace_moment a]
  simp [SymmetryOrder.Probe.score,SymmetryOrder.Probe.f]

omit [Nonempty ι] in
theorem uniform_scale (c : ℝ) :
    SymmetryOrder.Probe.score c (fun _ : ι => weight ι) =
    Fintype.card ι * (weight ι)^2 / (1+c*(weight ι)^2) := by
  simp only [SymmetryOrder.Probe.score, SymmetryOrder.Probe.f, sum_const,card_univ,nsmul_eq_mul]
  ring

end Unified
