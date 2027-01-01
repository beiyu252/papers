import Unified.DecisionRisk
import Mathlib.MeasureTheory.Integral.Lebesgue.Markov
import Mathlib.MeasureTheory.Measure.OpenPos

/-! Split before integration to avoid infinity minus infinity. Under
processing, equality for one finite, fully supported integral is rigid. -/
noncomputable section
namespace Unified.Cosmos
open Set MeasureTheory Filter
open scoped ENNReal

variable {X Y : Type*} {E : Errors X} {F : Errors Y} {S T : Set X} {U : Set Y}

def residual (E : Errors X) (S T : Set X) (ν : Measure ℝ) : ℝ≥0∞ :=
  ∫⁻ t in Ioo (0:ℝ) 1, ENNReal.ofReal ((profile E T t - profile E S t) / t) ∂ν

theorem measurable_curve (ok : Calibrated E S) (ν : Measure ℝ) :
    AEMeasurable (fun t => ENNReal.ofReal (profile E S t / t))
      (ν.restrict (Ioo (0:ℝ) 1)) :=
  (ENNReal.continuous_ofReal.comp_continuousOn
    ((continuous_profile ok).div continuousOn_id (fun _ ht => ht.1.ne'))).aemeasurable
    measurableSet_Ioo

theorem split_total (ok : Calibrated E S) (h : S ⊆ T) (ν : Measure ℝ) :
    total E S ν + residual E S T ν = total E T ν := by
  unfold total residual
  rw [← lintegral_add_left' (measurable_curve ok ν)]
  refine setLIntegral_congr_fun measurableSet_Ioo fun t ht => ?_
  rw [← ENNReal.ofReal_add (div_nonneg (unit_profile ok ht).1 ht.1.le)
    (div_nonneg (sub_nonneg.mpr (profile_mono ok h ht)) ht.1.le),
    ← add_div, add_sub_cancel]

theorem integrated_processing (ok : Calibrated E S) (sim : Emulates E S F U)
    (ν : Measure ℝ) : total E S ν ≤ total F U ν := by
  apply lintegral_mono_ae
  filter_upwards [ae_restrict_mem (μ := ν) (measurableSet_Ioo (a := (0:ℝ)) (b := 1))]
    with t ht
  exact ENNReal.ofReal_le_ofReal (div_le_div_of_nonneg_right (processing ok sim ht) ht.1.le)

theorem one_finite (ok : Calibrated E S) (ou : Calibrated F U)
    (sim : Emulates E S F U) {ν : Measure ℝ} [Measure.IsOpenPosMeasure ν]
    (fin : total E S ν ≠ ∞) :
    total E S ν = total F U ν ↔ EqOn (profile E S) (profile F U) (Ioo 0 1) := by
  refine ⟨fun e => ?_, fun h => total_congr h _⟩
  have hle : (fun t => ENNReal.ofReal (profile E S t / t)) ≤ᵐ[ν.restrict (Ioo 0 1)]
      (fun t => ENNReal.ofReal (profile F U t / t)) := by
    filter_upwards [ae_restrict_mem (μ := ν) (measurableSet_Ioo (a := (0:ℝ)) (b := 1))]
      with t ht
    exact ENNReal.ofReal_le_ofReal (div_le_div_of_nonneg_right (processing ok sim ht) ht.1.le)
  have ae := ae_eq_of_ae_le_of_lintegral_le hle fin (measurable_curve ou ν) e.ge
  apply Measure.eqOn_open_of_ae_eq (μ := ν) _ isOpen_Ioo (continuous_profile ok) (continuous_profile ou)
  filter_upwards [ae, ae_restrict_mem (μ := ν) (measurableSet_Ioo (a := (0:ℝ)) (b := 1))]
    with t he ht
  exact (div_left_inj' ht.1.ne').mp ((ENNReal.ofReal_eq_ofReal_iff
    (div_nonneg (unit_profile ok ht).1 ht.1.le)
    (div_nonneg (unit_profile ou ht).1 ht.1.le)).mp he)

theorem dense_recovery [TopologicalSpace X] (cm : Continuous E.miss)
    (ca : Continuous E.alarm) (h : S ⊆ closure T) : Emulates E S E T := by
  intro x hx ε he
  have hn := h hx
  rw [mem_closure_iff] at hn
  obtain ⟨y,⟨hm,ha⟩,hy⟩ := hn _
    ((isOpen_lt cm (continuous_const (y := E.miss x + ε))).inter
      (isOpen_lt ca (continuous_const (y := E.alarm x + ε))))
    ⟨lt_add_of_pos_right _ he, lt_add_of_pos_right _ he⟩
  exact ⟨y,hy,le_of_lt hm,le_of_lt ha⟩

end Unified.Cosmos
