import Unified.FiniteSignal

/-! Dilution of the reference contracts the whole curve. This yields
examples with uniformly finite, strictly positive information. -/
noncomputable section
namespace Unified.Cosmos
open Set MeasureTheory
open scoped ENNReal

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
  (ω η : Input A) (S : Submodule ℝ A) {t : ℝ}

theorem self_lower (ht : t ∈ Ioo (0:ℝ) 1) (z : A) :
    t*(1-t) ≤ risk (quantum ω ω) t z := by
  have m := variance ω (1-z)
  have b := variance ω (star z)
  rw [map_sub,ω.unit] at m
  rw [ω.realStar] at b
  exact le_trans (by nlinarith [sq_nonneg (ω.read z-t)])
    (add_le_add (mul_le_mul_of_nonneg_left m ht.1.le)
      (mul_le_mul_of_nonneg_left b (sub_nonneg.mpr ht.2.le)))

theorem dilution (one : (1:A) ∈ S) (ht : t ∈ Ioo (0:ℝ) 1) :
    profile (quantum ω (blend ω η)) S t ≤ 1/2*profile (quantum ω η) S t := by
  let E := quantum ω η
  have lo : 1/2*(t*(1-t)+bayes E S t) ≤ bayes (quantum ω (blend ω η)) S t := by
    apply le_bayes (normalized ω (blend ω η) (fun r => S.smul_mem r one))
    intro z hz
    have h := add_le_add (self_lower ω ht z) (bayes_le E ht hz)
    apply (mul_le_mul_of_nonneg_left h (by norm_num : (0:ℝ) ≤ 1/2)).trans_eq
    simp only [E,risk,quantum,square,blend,LinearMap.smul_apply,smul_eq_mul,LinearMap.add_apply]
    ring
  apply (sub_le_sub_left (div_le_div_of_nonneg_right lo (normalizer ht).le) 1).trans_eq
  change _ = 1/2 * (1 - bayes E S t/(t*(1-t)))
  have ht0 := ht.1
  have p := sub_pos.mpr ht.2
  field_simp
  ring

theorem dilute_total (one : (1:A) ∈ S) (ν : Measure ℝ) :
    total (quantum ω (blend ω η)) S ν ≤ ENNReal.ofReal (1/2) * total (quantum ω η) S ν := by
  unfold total
  rw [← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  refine lintegral_mono_ae ?_
  filter_upwards [ae_restrict_mem (μ := ν) (measurableSet_Ioo (a := (0:ℝ)) (b := 1))] with t ht
  rw [← ENNReal.ofReal_mul (by norm_num : (0:ℝ) ≤ 1/2),← mul_div_assoc]
  exact ENNReal.ofReal_le_ofReal (div_le_div_of_nonneg_right (dilution ω η S one ht) ht.1.le)

def three_quarters (ω η : Input A) := blend ω (blend ω η)

theorem half_bit (one : (1:A) ∈ S) {y : A} (hy : y ∈ S) (diff : ω.read y ≠ η.read y) :
    let E := quantum ω (three_quarters ω η)
    (∀ t ∈ Ioo (0:ℝ) 1, 0 < profile E S t ∧ profile E S t ≤ t/(2*(1+t))) ∧
      0 < kosaki E S ∧ kosaki E S ≤ ENNReal.ofReal (Real.log 2/2) := by
  have ne : ω.read y ≠ (blend ω η).read y := by
    change ω.read y ≠ 1/2*(ω.read y+η.read y)
    exact fun h => diff (by linarith)
  have f := finite_signal ω η S one hy diff
  have g := finite_signal ω (blend ω η) S one hy ne
  refine ⟨fun t ht => ⟨(g.1 _ ht).1,?_⟩,g.2.1,?_⟩
  · exact (dilution ω (blend ω η) S one ht).trans
      ((mul_le_mul_of_nonneg_left (f.1 _ ht).2 (by norm_num : (0:ℝ) ≤ 1/2)).trans_eq
        (by have ht0 := ht.1; field_simp))
  · have ok (ρ : Input A) := normalized ω ρ (S := (S : Set A)) (fun r => S.smul_mem r one)
    have up := f.2.2
    rw [kosaki_identity (ok _)] at up ⊢
    exact (dilute_total ω (blend ω η) S one volume).trans
      ((mul_le_mul_of_nonneg_left up (zero_le _)).trans_eq (by
        rw [← ENNReal.ofReal_mul (by norm_num : (0:ℝ) ≤ 1/2)]
        congr 1
        ring))

end Unified.Cosmos
