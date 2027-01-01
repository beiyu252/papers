import Unified.SparseSpectrum
import Unified.QuantumComparison
import Mathlib.MeasureTheory.Measure.WithDensity

/-! A single finite prior-weighted gain can detect loss even when both
unweighted relative entropies diverge. Full support is unnecessary. -/
noncomputable section
namespace Unified.Pencil
open Set Filter Topology Cosmos MeasureTheory
open scoped ENNReal

def Accumulates (π : Measure ℝ) (c : ℝ) : Prop :=
  ∀ U ∈ 𝓝 c, π (U ∩ {c}ᶜ) ≠ 0

theorem accumulation_filter (π : Measure ℝ) (c : ℝ) :
    Accumulates π c ↔ NeBot (𝓝[≠] c ⊓ ae π) := by
  rw [inf_neBot_iff_frequently_left]
  constructor
  · intro h p hp
    obtain ⟨U,hU,sub⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp hp
    exact frequently_ae_iff.mpr (ne_of_gt ((pos_of_ne_zero (h U hU)).trans_le (measure_mono sub)))
  · intro h U hU
    exact frequently_ae_iff.mp (h (p := fun t => t ∈ U ∩ {c}ᶜ)
      (mem_nhdsWithin_iff_exists_mem_nhds_inter.mpr ⟨U,hU,Subset.rfl⟩))

variable {X Y : Type*} {E : Errors X} {S : Set X} {F : Errors Y} {T : Set Y}
  {π : Measure ℝ}

def meanGain (E : Errors X) (S : Set X) (π : Measure ℝ) :=
  ∫⁻ t in Ioo (0:ℝ) 1, ENNReal.ofReal (profile E S t) ∂π

theorem mean_total (ok : Calibrated E S) (π : Measure ℝ) :
    meanGain E S π = total E S (π.withDensity ENNReal.ofReal) := by
  unfold total
  rw [restrict_withDensity measurableSet_Ioo,lintegral_withDensity_eq_lintegral_mul₀
    ENNReal.continuous_ofReal.measurable.aemeasurable (measurable_curve ok π)]
  apply setLIntegral_congr_fun measurableSet_Ioo
  intro t ht
  simp only [Pi.mul_apply,← ENNReal.ofReal_mul ht.1.le,mul_div_cancel₀ _ ht.1.ne']

theorem mean_finite (ok : Calibrated E S) (π : Measure ℝ) [IsFiniteMeasure π] :
    meanGain E S π ≠ ∞ := by
  have bound : meanGain E S π ≤ ∫⁻ _t in Ioo (0:ℝ) 1, (1:ℝ≥0∞) ∂π := by
    refine lintegral_mono_ae ?_
    filter_upwards [ae_restrict_mem (μ := π) (measurableSet_Ioo (a := (0:ℝ)) (b := 1))]
      with t ht
    exact ENNReal.ofReal_le_one.mpr (unit_profile ok ht).2
  rw [lintegral_const,one_mul] at bound
  exact (bound.trans_lt (measure_lt_top _ _)).ne

theorem mean_ae (ok : Calibrated E S) (ou : Calibrated F T) (sim : Emulates E S F T)
    [IsFiniteMeasure π] (e : meanGain E S π = meanGain F T π) :
    ∀ᵐ t ∂π, t ∈ Ioo (0:ℝ) 1 → profile E S t = profile F T t := by
  have mg := (ENNReal.continuous_ofReal.comp_continuousOn (continuous_profile ou)).aemeasurable
    (μ := π) measurableSet_Ioo
  have le : (fun t => ENNReal.ofReal (profile E S t)) ≤ᵐ[π.restrict (Ioo 0 1)]
      (fun t => ENNReal.ofReal (profile F T t)) := by
    filter_upwards [ae_restrict_mem (μ := π) (measurableSet_Ioo (a := (0:ℝ)) (b := 1))]
      with t ht
    exact ENNReal.ofReal_le_ofReal (processing ok sim ht)
  have a := ae_eq_of_ae_le_of_lintegral_le le (mean_finite ok π) mg e.ge
  rw [← ae_restrict_iff' measurableSet_Ioo]
  filter_upwards [a,ae_restrict_mem (μ := π) (measurableSet_Ioo (a := (0:ℝ)) (b := 1))]
    with t h ht
  exact (ENNReal.ofReal_eq_ofReal_iff (unit_profile ok ht).1 (unit_profile ou ht).1).mp h

variable {A B : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
  [Ring B] [StarRing B] [Algebra ℝ B] [StarModule ℝ B]
  (ω η : Input A) (ρ σ : Input B) (U : Submodule ℝ A) (V : Submodule ℝ B)

theorem one_average (sa : (1:A) ∈ U) (sb : (1:B) ∈ V)
    (sim : Emulates (quantum ω η) U (quantum ρ σ) V)
    {c : ℝ} (hc : c ∈ Ioo (0:ℝ) 1) [IsFiniteMeasure π] (ha : Accumulates π c) :
    meanGain (quantum ω η) U π = meanGain (quantum ρ σ) V π ↔
      Emulates (quantum ρ σ) V (quantum ω η) U := by
  have ok := normalized ω η (scalar_mem U sa)
  have ou := normalized ρ σ (scalar_mem V sb)
  constructor
  · intro h
    have ne := (accumulation_filter π c).mp ha
    have eq := mean_ae ok ou sim h
    have e : EqOn (profile (quantum ω η) U) (profile (quantum ρ σ) V) (Ioo 0 1) := by
      refine sparse_curve ω η ρ σ U V sa sb hc (l := 𝓝[≠] c ⊓ ae π) inf_le_left ?_
      filter_upwards [mem_inf_of_right eq,
        mem_inf_of_left (nhdsWithin_le_nhds (s := {c}ᶜ) (isOpen_Ioo.mem_nhds hc))]
        with t ht hmem
      exact ht hmem
    exact (comparison ou ok (quantum_convex ω η U.convex)).mpr fun _ ht => (e ht).ge
  · intro rev
    rw [mean_total ok,mean_total ou]
    exact (two_way ok ou sim rev).2 _

end Unified.Pencil
