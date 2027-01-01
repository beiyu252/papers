import Unified.MixedReference
import Unified.FiniteExcitation
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

/-! A displaced coherent vector and the equal mixture of two vector states
give nonzero finite information on every sector seeing the probe. -/
noncomputable section
namespace Unified.Cosmos
open Set MeasureTheory
open scoped ENNReal

theorem log_cap :
    (∫⁻ t in Ioo (0:ℝ) 1, ENNReal.ofReal ((1+t)⁻¹)) = ENNReal.ofReal (Real.log 2) := by
  have h (x : ℝ) (hx : x ∈ uIcc (0:ℝ) 1) : 0 < 1+x := by
    rw [uIcc_of_le zero_le_one] at hx
    linarith [hx.1]
  have c : ContinuousOn (fun x : ℝ => (1+x)⁻¹) (uIcc 0 1) :=
    (continuousOn_const.add continuousOn_id).inv₀ (fun x hx => (h x hx).ne')
  have g := c.integrableOn_compact isCompact_uIcc (μ := volume)
  have e : (∫ x in (0:ℝ)..1, (1+x)⁻¹) = Real.log (1+1) - Real.log (1+0) := by
    apply intervalIntegral.integral_eq_sub_of_hasDerivAt (f := fun x : ℝ => Real.log (1+x))
      _ c.intervalIntegrable
    intro x hx
    simpa [one_div] using ((hasDerivAt_id' x).const_add 1).log (h x hx).ne'
  rw [uIcc_of_le zero_le_one] at g
  rw [intervalIntegral.integral_of_le zero_le_one,integral_Ioc_eq_integral_Ioo] at e
  norm_num at e
  rw [← e,ofReal_integral_eq_lintegral_ofReal (g.mono_set Ioo_subset_Icc_self)]
  filter_upwards [ae_restrict_mem (μ := volume) (measurableSet_Ioo (a := (0:ℝ)) (b := 1))]
    with t ht
  exact inv_nonneg.mpr (add_nonneg zero_le_one ht.1.le)

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]

theorem finite_signal (ω η : Input A) (S : Submodule ℝ A) (one : (1:A) ∈ S)
    {y : A} (hy : y ∈ S) (diff : ω.read y ≠ η.read y) :
    let E := quantum ω (blend ω η)
    (∀ t ∈ Ioo (0:ℝ) 1, 0 < profile E S t ∧ profile E S t ≤ t/(1+t)) ∧
      0 < kosaki E S ∧ kosaki E S ≤ ENNReal.ofReal (Real.log 2) := by
  have ok := normalized ω (blend ω η) (S := (S : Set A)) (fun r => S.smul_mem r one)
  have ne : ω.read y ≠ (blend ω η).read y := by
    change ω.read y ≠ 1/2*(ω.read y+η.read y)
    exact fun h => diff (by linarith)
  have pos (t : ℝ) (ht : t ∈ Ioo (0:ℝ) 1) :=
    prior_positive ω (blend ω η) S one ht hy ne
  dsimp only
  rw [kosaki_identity ok]
  refine ⟨fun t ht => ⟨pos t ht,?_⟩,pos_of_ne_zero ?_,?_⟩
  · have le := (div_le_iff₀ ht.1).mp (blend_bound ω η S one ht)
    simpa only [div_eq_inv_mul] using le
  · intro e
    have ae := (lintegral_eq_zero_iff' (measurable_curve ok volume)).mp e
    have zp : EqOn (profile (quantum ω (blend ω η)) S) (fun _ => 0) (Ioo 0 1) := by
      refine Measure.eqOn_open_of_ae_eq (μ := volume) ?_ isOpen_Ioo (continuous_profile ok)
        continuousOn_const
      filter_upwards [ae,ae_restrict_mem (μ := volume)
        (measurableSet_Ioo (a := (0:ℝ)) (b := 1))] with t he ht
      exact False.elim ((ENNReal.ofReal_pos.mpr (div_pos (pos _ ht) ht.1)).ne' he)
    have ht : (1:ℝ)/2 ∈ Ioo 0 1 := by constructor <;> norm_num
    exact (pos _ ht).ne' (zp ht)
  · rw [← log_cap]
    refine lintegral_mono_ae ?_
    filter_upwards [ae_restrict_mem (μ := volume) (measurableSet_Ioo (a := (0:ℝ)) (b := 1))]
      with t ht
    exact ENNReal.ofReal_le_ofReal (blend_bound ω η S one ht)

end Unified.Cosmos
