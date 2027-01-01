import Unified.MatrixPrior
import Unified.PriorLaws

/-! The invariant decision problem, both integrated components and the
original total, with the same finite measures and matrix inputs as §4. -/
noncomputable section
namespace Unified.Cosmos
open Matrix MeasureTheory SymmetryOrderLaw
open scoped ENNReal ComplexOrder

variable {I G : Type} [Fintype I] [DecidableEq I] [Nonempty I]
  {A B : Mat I} {U : G → Mat I} {t : ℝ}

def fixed (U : G → Mat I) : Set (Mat I) :=
  {Z | ∀ g, Commute Z (U g) ∧ Commute Zᴴ (U g)}

omit [Nonempty I] in
theorem fixed_scalars (U : G → Mat I) : Scalars (fixed U) := by
  intro r g
  have h := (Commute.one_left (U g)).smul_left r
  exact ⟨h,by simpa only [conjTranspose_smul,star_trivial,conjTranspose_one] using h⟩

theorem matrix_integral (h : State A) (ν : Measure ℝ) [IsFiniteMeasureOnCompacts ν] :
    total (whiteErrors h) Set.univ ν =
      ENNReal.ofReal (readPrior ν (gain h.1.isHermitian.eigenvalues)) := by
  have ok := white_calibrated h
  unfold readPrior
  have hp := density_integrable ν (spectral_witness h).1.1
  rw [ofReal_integral_eq_lintegral_ofReal hp]
  · refine setLIntegral_congr_fun measurableSet_Ioo fun t ht => ?_
    rw [matrix_profile h ht]
  · filter_upwards [ae_restrict_mem (μ := ν) (measurableSet_Ioo (a := (0:ℝ)) (b := 1))]
      with t ht
    exact div_nonneg ((matrix_profile h ht) ▸ (unit_profile ok ht).1) ht.1.le

variable [Group G] [MeasurableSpace G] {μ : Measure G} [IsProbabilityMeasure μ]

theorem fixed_risk (h : State A) (k : State B) (avg : WeakAverage A B U μ)
    {Z : Mat I} (hz : Z ∈ fixed U) (t : ℝ) :
    risk (whiteErrors h) t Z = risk (whiteErrors k) t Z := by
  have comm (g : G) : Commute ((1-Z)ᴴ * (1-Z)) (U g) := by
    rw [conjTranspose_sub,conjTranspose_one]
    exact ((Commute.one_left _).sub_left (hz g).2).mul_left
      ((Commute.one_left _).sub_left (hz g).1)
  have val : reading A ((1-Z)ᴴ * (1-Z)) = reading B ((1-Z)ᴴ * (1-Z)) := by
    rw [reading,reading,trace_mul_comm A,trace_mul_comm B,avg.pair comm]
  exact congrArg (fun m => t*m + (1-t)*(whiteErrors h).alarm Z) val

variable [MeasurableMul G] [Measure.IsMulLeftInvariant μ]

theorem fixed_profile (h : State A) (k : State B) (avg : WeakAverage A B U μ)
    (ht : t ∈ Set.Ioo (0:ℝ) 1) :
    profile (whiteErrors h) (fixed U) t = gain k.1.isHermitian.eigenvalues t := by
  obtain ⟨Z,hz,comm,att,_⟩ := matrix_minimizer k ht
  have mem : Z ∈ fixed U := by
    intro g
    rw [hz.eq]
    exact ⟨comm _ (avg.invariant _),comm _ (avg.invariant _)⟩
  have eq : bayes (whiteErrors h) (fixed U) t = bayes (whiteErrors k) Set.univ t := by
    refine le_antisymm ((bayes_le _ ht mem).trans_eq ((fixed_risk h k avg mem t).trans att)) ?_
    refine le_bayes (normalized _ _ (fixed_scalars U)) fun X hx => ?_
    exact (bayes_le _ ht (Set.mem_univ X)).trans_eq (fixed_risk h k avg hx t).symm
  rw [← matrix_profile k ht,profile,profile,eq]

theorem matrix_components (h : State A) (k : State B) (avg : WeakAverage A B U μ)
    (ν : Measure ℝ) [IsFiniteMeasureOnCompacts ν] :
    total (whiteErrors h) (fixed U) ν =
      ENNReal.ofReal (information h (invariantScores U) ν).1 ∧
    residual (whiteErrors h) (fixed U) Set.univ ν =
      ENNReal.ofReal (information h (invariantScores U) ν).2 := by
  obtain ⟨hs,ho⟩ := information_integrable ν h k avg
  simp only [information, readPrior]
  constructor
  · rw [ofReal_integral_eq_lintegral_ofReal hs]
    · refine setLIntegral_congr_fun measurableSet_Ioo fun t ht => ?_
      rw [fixed_profile h k avg ht, (trial_parts h k avg ht).1]
    · filter_upwards [ae_restrict_mem (μ := ν) (measurableSet_Ioo (a := (0:ℝ)) (b := 1))]
        with t ht
      exact div_nonneg ((priorTrial h t).unit _).1 ht.1.le
  · rw [ofReal_integral_eq_lintegral_ofReal ho]
    · refine setLIntegral_congr_fun measurableSet_Ioo fun t ht => ?_
      dsimp only
      rw [matrix_profile h ht,fixed_profile h k avg ht,(trial_parts h k avg ht).2]
    · filter_upwards [ae_restrict_mem (μ := ν) (measurableSet_Ioo (a := (0:ℝ)) (b := 1))]
        with t ht
      exact div_nonneg ((priorTrial h t).unit _).2.1 ht.1.le

theorem old_total (h : State A) (k : State B) (avg : WeakAverage A B U μ)
    (ν : Measure ℝ) [IsFiniteMeasureOnCompacts ν] :
    total (whiteErrors h) Set.univ ν = ENNReal.ofReal (totalInfo h (invariantScores U) ν) := by
  rw [information_total ν h k avg,matrix_integral]

end Unified.Cosmos
