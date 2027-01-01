import Unified.HiddenFlow
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

/-! Averaging over shifts produces a differentiable vector.
Only continuity on the observed open interval is used. -/
noncomputable section
namespace Unified.Realization

open Set Filter Topology Module MeasureTheory
open scoped Interval

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {A : ℝ → E} {U H J : Set ℝ} {a b t : ℝ}

theorem window_derivative (oj : IsOpen J) (ca : ContinuousOn A J)
    (sub : ∀ x ∈ uIcc a b, t+x ∈ J) :
    HasDerivAt (fun u => ∫ s in a..b, A (u+s)) (A (t+b) - A (t+a)) t := by
  have sa : t+a ∈ J := sub a left_mem_uIcc
  have sb : t+b ∈ J := sub b right_mem_uIcc
  have inc : uIcc (t+a) (t+b) ⊆ J := by
    intro x hx
    rw [mem_uIcc] at hx
    have h := sub (x-t) (by rw [mem_uIcc]; rcases hx with ⟨h,k⟩ | ⟨h,k⟩ <;>
      [left;right] <;> constructor <;> linarith)
    rwa [add_sub_cancel] at h
  have d := intervalIntegral.integral_hasFDerivAt
    ((ca.mono inc).intervalIntegrable (μ := volume))
    (ca.stronglyMeasurableAtFilter oj _ sa) (ca.stronglyMeasurableAtFilter oj _ sb)
    (ca.continuousAt (oj.mem_nhds sa)) (ca.continuousAt (oj.mem_nhds sb))
  have k := d.comp_hasDerivAt t (((hasDerivAt_id' t).add_const a).prodMk
    ((hasDerivAt_id' t).add_const b))
  simp only [intervalIntegral.integral_comp_add_left]
  simpa only [Function.comp_def,ContinuousLinearMap.sub_apply,
    ContinuousLinearMap.smulRight_apply,show (ContinuousLinearMap.snd ℝ ℝ ℝ) (1,1) = 1 from rfl,
    show (ContinuousLinearMap.fst ℝ ℝ ℝ) (1,1) = 1 from rfl,one_smul] using k

end Unified.Realization
