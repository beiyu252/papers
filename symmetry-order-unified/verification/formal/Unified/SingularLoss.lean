import Unified.RelationalGravity
import Unified.PriorLaws
import Mathlib.Analysis.SpecialFunctions.Integrability.Basic

/-! A coarse graining can strictly lower every proper-prior profile while
both relative entropy integrals are infinite. All states are countably
additive point mixtures on three outcomes. -/
noncomputable section
namespace Unified.Histories
open Set Filter MeasureTheory Cosmos
open scoped ENNReal

theorem inverse_diverges {a : ℝ} (ha : 0 < a) :
    (∫⁻ t in Ioo 0 a, ENNReal.ofReal (t⁻¹)) = ∞ := by
  by_contra ne
  have non : 0 ≤ᶠ[ae (volume.restrict (Ioo 0 a))] fun t => t⁻¹ := by
    filter_upwards [ae_restrict_mem (μ := volume) (measurableSet_Ioo (a := 0) (b := a))]
      with t ht
    exact (inv_pos.mpr ht.1).le
  have finite := (hasFiniteIntegral_iff_ofReal non).mpr (lt_top_iff_ne_top.mpr ne)
  have bad : IntegrableOn (fun t => t ^ (-1 : ℝ)) (Ioo 0 a) := by
    simp only [Real.rpow_neg_one]
    exact ⟨(measurable_id.inv).aestronglyMeasurable,finite⟩
  exact (lt_irrefl _) ((intervalIntegral.integrableOn_Ioo_rpow_iff ha).mp bad)

theorem lower_diverges {X : Type*} {E : Errors X} {S : Set X}
    {a c : ℝ} (ha : 0 < a) (le : a ≤ 1) (hc : 0 < c)
    (below : ∀ t ∈ Ioo 0 a, c ≤ profile E S t) : total E S volume = ∞ := by
  apply top_unique
  calc
    _ = ENNReal.ofReal c * (∫⁻ t in Ioo 0 a, ENNReal.ofReal (t⁻¹)) := by
        rw [inverse_diverges ha,ENNReal.mul_top (ENNReal.ofReal_pos.mpr hc).ne']
    _ ≤ ∫⁻ t in Ioo 0 a, ENNReal.ofReal (profile E S t / t) := by
        rw [← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
        apply lintegral_mono_ae
        filter_upwards [ae_restrict_mem (μ := volume) (measurableSet_Ioo (a := 0) (b := a))]
          with t ht
        rw [← ENNReal.ofReal_mul hc.le,← div_eq_mul_inv]
        exact ENNReal.ofReal_le_ofReal (div_le_div_of_nonneg_right (below t ht) ht.1.le)
    _ ≤ _ := lintegral_mono_set (Ioo_subset_Ioo le_rfl le)

def halfMix : Input (Fin 3 → ℝ) where
  read := {
    toFun z := (1/2 : ℝ)*(z 0 + z 1)
    map_add' z w := by simp only [Pi.add_apply]; ring
    map_smul' r z := by simp only [Pi.smul_apply,RingHom.id_apply,smul_eq_mul]; ring }
  unit := by
    change (1/2:ℝ)*(1+1) = 1
    norm_num
  realStar _ := rfl
  positive z := by
    change 0 ≤ (1/2:ℝ)*(z 0 * z 0 + z 1 * z 1)
    exact mul_nonneg (by norm_num) (add_nonneg (mul_self_nonneg _) (mul_self_nonneg _))

def triple : Errors (Fin 3 → ℝ) := quantum halfMix (point 2)

def merged : Set (Fin 3 → ℝ) := {z | z 1 = z 2}

theorem triple_cost (t : ℝ) (z : Fin 3 → ℝ) :
    risk triple t z =
      t*((1/2)*((1-z 0)^2+(1-z 1)^2))+(1-t)*(z 2)^2 := by
  simp only [pow_two]
  rfl

theorem merged_ok : Calibrated triple merged :=
  normalized halfMix (point 2) (fun _ => rfl)

theorem full_ok : Calibrated triple univ := normalized halfMix (point 2) all_scalars

theorem full_profile {t : ℝ} (ht : t ∈ Ioo (0:ℝ) 1) : profile triple univ t = 1 := by
  have up := bayes_le triple ht (mem_univ ![(1:ℝ),1,0])
  rw [triple_cost] at up
  rw [show ![(1:ℝ),1,0] (2:Fin 3) = 0 from rfl] at up
  norm_num at up
  rw [profile,le_antisymm up (bayes_bounds full_ok ht).1,zero_div,sub_zero]

theorem merged_profile {t : ℝ} (ht : t ∈ Ioo (0:ℝ) 1) :
    profile triple merged t = (1-t)/(2-t) := by
  have h := normalizer ht
  have pos : 0 < 2-t := by linarith [ht.2]
  have opt : bayes triple merged t = t*(1-t)/(2-t) := by
    apply le_antisymm
    · have hm : ![(1:ℝ),t/(2-t),t/(2-t)] ∈ merged := rfl
      apply (bayes_le triple ht hm).trans_eq
      rw [triple_cost,show ![(1:ℝ),t/(2-t),t/(2-t)] (2:Fin 3) = t/(2-t) from rfl]
      norm_num
      field_simp
      ring
    · apply le_bayes merged_ok
      intro z hz
      rw [triple_cost,show z 1 = z 2 from hz]
      rw [div_le_iff₀ pos]
      nlinarith [sq_nonneg ((2-t)*z 2-t),mul_nonneg (mul_pos ht.1 pos).le
        (sq_nonneg (1 - z 0))]
  rw [profile,opt,div_right_comm,div_self h.ne']
  field_simp
  ring

theorem infinite_warning :
    total triple merged volume = ∞ ∧ total triple univ volume = ∞ ∧
      ∀ t ∈ Ioo (0:ℝ) 1, profile triple merged t < profile triple univ t := by
  have lower : total triple merged volume = ∞ := by
    refine lower_diverges (a := 1/2) (c := 1/3) (by norm_num) (by norm_num)
      (by norm_num) fun t ht => ?_
    rw [merged_profile ⟨ht.1,by linarith [ht.2]⟩,le_div_iff₀ (by linarith [ht.2])]
    linarith [ht.2]
  refine ⟨lower,top_unique (lower ▸ integrated_processing merged_ok
    (subset_simulation triple (subset_univ _)) volume),?_⟩
  intro t ht
  rw [merged_profile ht,full_profile ht,div_lt_one (by linarith [ht.2])]
  linarith

end Unified.Histories
