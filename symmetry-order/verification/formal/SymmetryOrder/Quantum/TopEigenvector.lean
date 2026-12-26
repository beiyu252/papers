import SymmetryOrder.Quantum.CompactOperator

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Density

/-!
# Attainment of the top eigenvalue

For positive compact operators take a maximizing sequence. Only its
image needs to converge along a subsequence. The quadratic defect
estimate transfers this limit to the scaled input.
-/

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    {T : H →L[ℂ] H} (hT : T.IsPositive)


omit [CompleteSpace H] in
lemma maximizing (ht : T ≠ 0) :
    ∃ x : ℕ → H, (∀ n, ‖x n‖ = 1) ∧ Tendsto (fun n => ‖T (x n)‖) atTop (𝓝 ‖T‖) := by
  have h (n : ℕ) : ∃ x : H, ‖x‖ = 1 ∧ ‖T‖ - 1 / ((n:ℝ)+1) ≤ ‖T x‖ := by
    by_contra! hn
    have hu : ‖T‖ ≤ max 0 (‖T‖ - 1 / ((n:ℝ)+1)) :=
      ContinuousLinearMap.opNorm_le_of_unit_norm (le_max_left _ _)
        (fun x hx => (hn x hx).le.trans (le_max_right _ _))
    exact (max_lt (norm_pos_iff.mpr ht) (sub_lt_self _ (by positivity))).not_ge hu
  choose x hx hlo using h
  refine ⟨x,hx,?_⟩
  have hl := (tendsto_const_nhds (x := ‖T‖)).sub tendsto_one_div_add_atTop_nhds_zero_nat
  rw [sub_zero] at hl
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le hl tendsto_const_nhds hlo
  intro n
  exact (T.le_opNorm _).trans (by simp only [hx,mul_one,le_refl])

include hT

lemma norm_eigenvector (ht : T ≠ 0) (hc : IsCompactOperator T) :
    ∃ y : H, y ≠ 0 ∧ T y = (‖T‖:ℂ) • y := by
  obtain ⟨x,hx,h⟩ := maximizing ht
  obtain ⟨K,hK,hsub⟩ := hc.image_closedBall_subset_compact 1
  have hm (n : ℕ) : T (x n) ∈ K := hsub
    ⟨x n,by simp only [Metric.mem_closedBall,dist_zero_right,hx,le_refl],rfl⟩
  obtain ⟨y,_,φ,hφ,hy⟩ := hK.tendsto_subseq hm
  have hy' := h.comp hφ.tendsto_atTop
  refine ⟨y,norm_pos_iff.mp ?_,?_⟩
  · rw [tendsto_nhds_unique hy.norm hy']
    exact norm_pos_iff.mpr ht
  let d := fun n => (‖T‖:ℂ) • x (φ n) - T (x (φ n))
  have hd : Tendsto d atTop (𝓝 0) := by
    have hu := (tendsto_const_nhds (x := ‖T‖^2)).sub (hy'.pow 2)
    rw [sub_self] at hu
    have hd2 : Tendsto (fun n => ‖d n‖^2) atTop (𝓝 0) :=
      tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hu
        (fun _ => sq_nonneg _) (fun n => defect_bound hT (hx (φ n)))
    rw [tendsto_zero_iff_norm_tendsto_zero]
    simpa only [Real.sqrt_zero,Real.sqrt_sq (norm_nonneg _)] using hd2.sqrt
  have hxy : Tendsto (fun n => (‖T‖:ℂ) • x (φ n)) atTop (𝓝 y) := by
    simpa only [d,Function.comp_apply,sub_add_cancel,zero_add] using hd.add hy
  apply tendsto_nhds_unique ((T.continuous.tendsto _).comp hxy)
  simpa only [Function.comp_def,map_smul] using hy.const_smul (‖T‖:ℂ)

theorem unit_eigenvector [Nontrivial H] (hc : IsCompactOperator T) :
    ∃ x : H, ‖x‖ = 1 ∧ T x = (‖T‖:ℂ) • x := by
  have e : ∃ y : H, y ≠ 0 ∧ T y = (‖T‖:ℂ) • y := by
    by_cases ht : T = 0
    · obtain ⟨y,hy⟩ := exists_ne (0 : H)
      exact ⟨y,hy,by simp [ht]⟩
    exact norm_eigenvector hT ht hc
  obtain ⟨y,hy,he⟩ := e
  refine ⟨(‖y‖:ℂ)⁻¹ • y,?_,?_⟩
  · rw [norm_smul,norm_inv,Complex.norm_real,Real.norm_eq_abs,abs_norm,
      inv_mul_cancel₀ (norm_ne_zero_iff.mpr hy)]
  rw [map_smul,he,smul_comm]

end Density

end SymmetryOrder

end
