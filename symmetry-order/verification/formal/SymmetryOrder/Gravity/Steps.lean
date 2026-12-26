import SymmetryOrder.Gravity.Realization
import Mathlib.Analysis.SpecialFunctions.SmoothTransition

noncomputable section

open Filter Set MeasureTheory Real
open scoped Topology ENNReal NNReal

namespace SymmetryOrder.Radial

/-! # The smooth step used in §§13, 17 and 20 -/

namespace Shell

abbrev smooth : WithTop ℕ∞ := ↑(⊤ : ℕ∞)

lemma smooth_one : 1 ≤ smooth := by
  change (↑(1 : ℕ∞) : WithTop ℕ∞) ≤ ↑(⊤ : ℕ∞)
  exact WithTop.coe_le_coe.mpr le_top

lemma step_smooth : ContDiff ℝ smooth smoothTransition := smoothTransition.contDiff

lemma glue_d (x : ℝ) : HasDerivAt expNegInvGlue (x⁻¹ ^ 2 * expNegInvGlue x) x := by
  simpa using expNegInvGlue.hasDerivAt_polynomial_eval_inv_mul 1 x

/-- The library step is precisely the logistic step of §20.3. -/
theorem logistic {u : ℝ} (h : u ∈ Ioo (0:ℝ) 1) :
    smoothTransition u = (1 + exp (1/u-1/(1-u)))⁻¹ := by
  have hu := h.1
  have hv := sub_pos.mpr h.2
  simp only [smoothTransition,expNegInvGlue,if_neg hu.not_ge,if_neg hv.not_ge]
  rw [exp_sub]
  simp only [one_div,Real.exp_neg]
  field_simp

theorem half : HasDerivAt smoothTransition 2 (1/2) := by
  have d := (glue_d (1/2)).div ((glue_d (1/2)).add
    ((glue_d (1-1/2)).comp (1/2) ((hasDerivAt_id' (1/2:ℝ)).const_sub 1)))
    (smoothTransition.pos_denom _).ne'
  apply d.congr_deriv
  norm_num [Function.comp_apply]
  have h : 0 < expNegInvGlue (1/2) := expNegInvGlue.pos_of_pos (by norm_num)
  field_simp
  ring

lemma step_bound : ∃ K : ℝ, 0 < K ∧ ∀ t, 0 ≤ deriv smoothTransition t ∧
    deriv smoothTransition t ≤ K := by
  obtain ⟨K,hK⟩ := isCompact_Icc.exists_bound_of_continuousOn
    (s := Icc (0:ℝ) 1) (step_smooth.continuous_deriv smooth_one).continuousOn
  refine ⟨max K 1,lt_of_lt_of_le zero_lt_one (le_max_right _ _),fun t =>
    ⟨smoothTransition.monotone.deriv_nonneg,?_⟩⟩
  by_cases ht : t ∈ Icc (0:ℝ) 1
  · exact (le_abs_self _).trans ((hK t ht).trans (le_max_left _ _))
  have hz : deriv smoothTransition t = 0 := by
    simp only [mem_Icc,not_and_or,not_le] at ht
    rcases ht with h|h
    · apply ((hasDerivAt_const t (0:ℝ)).congr_of_eventuallyEq _).deriv
      filter_upwards [gt_mem_nhds h] with x hx using smoothTransition.zero_of_nonpos hx.le
    · apply ((hasDerivAt_const t (1:ℝ)).congr_of_eventuallyEq _).deriv
      filter_upwards [lt_mem_nhds h] with x hx using smoothTransition.one_of_one_le hx.le
  exact hz ▸ zero_le_one.trans (le_max_right _ _)

def step (A w x : ℝ) := smoothTransition ((x-A)/w)

theorem step_cd (A w : ℝ) : ContDiff ℝ smooth (step A w) :=
  step_smooth.comp ((contDiff_id.sub contDiff_const).div_const w)
theorem step_d (A w x : ℝ) :
    HasDerivAt (step A w) (deriv smoothTransition ((x-A)/w)/w) x := by
  have h := (step_smooth.differentiable smooth_one ((x-A)/w)).hasDerivAt.comp x
    (((hasDerivAt_id' x).sub_const A).div_const w)
  exact h.congr_deriv (by ring)
theorem step_from {A w x : ℝ} (hw : 0 < w) (hx : x ≤ A) : step A w x = 0 :=
  smoothTransition.zero_of_nonpos (div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr hx) hw.le)
theorem step_to {A w x : ℝ} (hw : 0 < w) (hx : A+w ≤ x) : step A w x = 1 :=
  smoothTransition.one_of_one_le ((le_div_iff₀ hw).mpr (by linarith))
theorem step_between (A w x : ℝ) : step A w x ∈ Icc (0:ℝ) 1 :=
  ⟨smoothTransition.nonneg _,smoothTransition.le_one _⟩
theorem step_mono (A : ℝ) {w : ℝ} (hw : 0 < w) : Monotone (step A w) :=
  fun _ _ h => smoothTransition.monotone
    (div_le_div_of_nonneg_right (sub_le_sub_right h _) hw.le)

theorem step_d0 {A w x : ℝ} (hw : 0 < w) (hx : x < A ∨ A+w < x) :
    deriv (step A w) x = 0 := by
  rcases hx with h|h
  · apply ((hasDerivAt_const x (0:ℝ)).congr_of_eventuallyEq _).deriv
    filter_upwards [gt_mem_nhds h] with y hy using step_from hw hy.le
  · apply ((hasDerivAt_const x (1:ℝ)).congr_of_eventuallyEq _).deriv
    filter_upwards [lt_mem_nhds h] with y hy using step_to hw hy.le

end Shell

end SymmetryOrder.Radial

end
