import Unified.PatchFlow

/-! Picard–Lindelöf with a step independent of the size of the initial
datum. Each mode is solved separately on the entire compact slab. -/
noncomputable section
namespace Unified.Slab
open Set Metric
open scoped NNReal

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  {a b : ℝ} {A : ℝ → E →L[ℝ] E}

theorem linear_steps (ca : ContinuousOn A (Icc a b))
    (K : ℝ≥0) (pos : (0:ℝ) < K) (bound : ∀ t ∈ Icc a b, ‖A t‖ ≤ K) :
    LocalSteps (fun t => A t) a b (1/(2*(K:ℝ))) := by
  intro c d ac cd db h x
  let t₀ : Icc c d := ⟨c,le_rfl,cd⟩
  let R := ‖x‖₊ + 1
  let L := K * (2*R)
  have sub := Icc_subset_Icc ac db
  have hh : IsPicardLindelof (fun t => A t) t₀ x R 0 L K := by
    constructor
    · exact fun t ht => ((A t).lipschitz.weaken (show ‖A t‖₊ ≤ K from
        bound t (sub ht))).lipschitzOnWith
    · intro y _
      exact (ca.mono sub).clm_apply continuousOn_const
    · intro t ht y hy
      have ny : ‖y‖ ≤ 2*(R:ℝ) := by
        have dx := mem_closedBall.mp hy
        rw [dist_eq_norm] at dx
        have nx : ‖x‖ ≤ (R:ℝ) := by simp [R]
        linarith [norm_le_norm_sub_add y x]
      apply ((A t).le_opNorm y).trans
      change ‖A t‖ * ‖y‖ ≤ (((K * (2*R)) : ℝ≥0) : ℝ)
      push_cast
      exact mul_le_mul (bound t (sub ht)) ny (norm_nonneg _) pos.le
    · change (L:ℝ) * max (d-c) (c-c) ≤ (R:ℝ) - ↑(0:ℝ≥0)
      rw [sub_self,max_eq_left (sub_nonneg.mpr cd),NNReal.coe_zero,sub_zero]
      apply (mul_le_mul_of_nonneg_left h L.coe_nonneg).trans_eq
      simp only [L,NNReal.coe_mul,NNReal.coe_ofNat]
      field_simp
  exact hh.exists_eq_forall_mem_Icc_hasDerivWithinAt₀

theorem linear_slab (ca : ContinuousOn A (Icc a b)) (ab : a ≤ b) (x : E) :
    ∃ u, u a = x ∧ Solves (fun t => A t) a b u := by
  obtain ⟨M,hM⟩ := isCompact_Icc.exists_bound_of_continuousOn ca
  let K := M.toNNReal + 1
  have pos : (0:ℝ) < K := by simp [K]; positivity
  have bound (t : ℝ) (ht : t ∈ Icc a b) : ‖A t‖ ≤ K := by
    apply (hM t ht).trans
    simp only [K,NNReal.coe_add,NNReal.coe_one]
    exact (Real.le_coe_toNNReal M).trans (le_add_of_nonneg_right zero_le_one)
  exact across (by positivity) (linear_steps ca K pos bound) ab x

end Unified.Slab
