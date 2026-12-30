import Unified.Operational
import Unified.ScaleIntegral

/-! A single measure-indexed pair of observable optima. Atomic and
Lebesgue measures recover the two papers separately, component by component. -/
noncomputable section
namespace Unified
open Matrix SymmetryOrderLaw MeasureTheory
open SymmetryOrder.Prediction.MatrixStates (single prepare)
open scoped ComplexOrder NNReal

def readPrior (ν : Measure ℝ) (f : ℝ → ℝ) :=
  ∫ t in Set.Ioo (0:ℝ) 1, f t / t ∂ν

abbrev pointPrior (t : ℝ) : Measure ℝ := t.toNNReal • Measure.dirac t
abbrev entropyPrior : Measure ℝ := ((Real.log 2)⁻¹).toNNReal • (volume : Measure ℝ)

theorem read_point {t : ℝ} (ht : t ∈ Set.Ioo (0:ℝ) 1) (f : ℝ → ℝ) :
    readPrior (pointPrior t) f = f t := by
  rw [readPrior, pointPrior, Measure.restrict_smul, integral_smul_nnreal_measure,
    setIntegral_dirac, if_pos ht, NNReal.smul_def, Real.coe_toNNReal _ ht.1.le, smul_eq_mul]
  exact mul_div_cancel₀ _ ht.1.ne'

theorem read_entropy (f : ℝ → ℝ) :
    readPrior entropyPrior f = (∫ t in (0:ℝ)..1, f t / t) / Real.log 2 := by
  have h : 0 < Real.log 2 := Real.log_pos (by norm_num)
  rw [readPrior,entropyPrior,Measure.restrict_smul, integral_smul_nnreal_measure,
    NNReal.smul_def, Real.coe_toNNReal _ (inv_pos.mpr h).le, smul_eq_mul,
    intervalIntegral.integral_of_le zero_le_one, integral_Ioc_eq_integral_Ioo,
    div_eq_inv_mul]

variable {ι : Type} [Fintype ι] [DecidableEq ι] [Nonempty ι] {A B : Mat ι}

def information (ha : State A) (V : AddSubgroup (selfAdjoint (Mat ι))) (ν : Measure ℝ) :
    ℝ × ℝ :=
  (readPrior ν (fun t => (priorTrial ha t).sym V),
   readPrior ν (fun t => (priorTrial ha t).ord V))

def totalInfo (ha : State A) (V : AddSubgroup (selfAdjoint (Mat ι))) (ν : Measure ℝ) :=
  (information ha V ν).1 + (information ha V ν).2

theorem prediction_case (ha : State A) (V : AddSubgroup (selfAdjoint (Mat ι))) :
    let P := single (prepare (spectral_witness ha).state)
    information ha V (pointPrior (1/2)) = (P.sym V, P.ord V) := by
  have ht : (1/2 : ℝ) ∈ Set.Ioo (0:ℝ) 1 := by constructor <;> norm_num
  dsimp only [information]
  rw [read_point ht, read_point ht, (trial_half ha V).1, (trial_half ha V).2]

theorem information_nonnegative (ha : State A) (V : AddSubgroup (selfAdjoint (Mat ι)))
    (ν : Measure ℝ) :
    0 ≤ (information ha V ν).1 ∧ 0 ≤ (information ha V ν).2 := by
  constructor
  · exact setIntegral_nonneg measurableSet_Ioo (fun t ht =>
      div_nonneg ((priorTrial ha t).unit V).1 ht.1.le)
  · exact setIntegral_nonneg measurableSet_Ioo (fun t ht =>
      div_nonneg ((priorTrial ha t).unit V).2.1 ht.1.le)

variable {G : Type} [Group G] [MeasurableSpace G] [MeasurableMul G]
    {μ : Measure G} [IsProbabilityMeasure μ] [Measure.IsMulLeftInvariant μ] {U : G → Mat ι}

theorem entropy_case (ha : State A) (hb : State B) (avg : WeakAverage A B U μ) :
    information ha (invariantScores U) entropyPrior =
      (symmetricInfo hb.1.isHermitian, orderedInfo ha.1.isHermitian hb.1.isHermitian) := by
  dsimp only [information]
  rw [read_entropy, read_entropy, (operational_integrals ha hb avg).1,
    (operational_integrals ha hb avg).2]

variable (ν : Measure ℝ) [IsFiniteMeasureOnCompacts ν]

omit [DecidableEq ι] in
theorem density_integrable {p : ι → ℝ} (hp : ∀ i, 0 ≤ p i) :
    IntegrableOn (fun t => gain p t / t) (Set.Ioo (0:ℝ) 1) ν := by
  have hc : ContinuousOn (density p) (Set.uIcc 0 1) :=
    continuousOn_finset_sum _ (fun i _ => kernel_continuous (weight_pos ι) (hp i))
  rw [Set.uIcc_of_le zero_le_one] at hc
  exact ((hc.integrableOn_compact isCompact_Icc).mono_set Set.Ioo_subset_Icc_self).congr_fun
    (fun _ ht => density_eq p ht) measurableSet_Ioo

theorem information_integrable (ha : State A) (hb : State B) (avg : WeakAverage A B U μ) :
    IntegrableOn (fun t => (priorTrial ha t).sym (invariantScores U) / t)
      (Set.Ioo (0:ℝ) 1) ν ∧
    IntegrableOn (fun t => (priorTrial ha t).ord (invariantScores U) / t)
      (Set.Ioo (0:ℝ) 1) ν := by
  have hp := density_integrable ν (spectral_witness ha).1.1
  have hq := density_integrable ν (spectral_witness hb).1.1
  refine ⟨hq.congr_fun ?_ measurableSet_Ioo,
    IntegrableOn.congr_fun (hp.sub hq) ?_ measurableSet_Ioo⟩
  · intro t ht
    dsimp only
    rw [(trial_parts ha hb avg ht).1]
  · intro t ht
    dsimp only [Pi.sub_apply]
    rw [(trial_parts ha hb avg ht).2, sub_div]

theorem information_total (ha : State A) (hb : State B) (avg : WeakAverage A B U μ) :
    totalInfo ha (invariantScores U) ν = readPrior ν (gain ha.1.isHermitian.eigenvalues) := by
  obtain ⟨hs,ho⟩ := information_integrable ν ha hb avg
  dsimp only [totalInfo,information,readPrior]
  rw [← integral_add hs ho]
  apply setIntegral_congr_fun measurableSet_Ioo
  intro t ht
  dsimp only
  rw [← add_div, SymmetryOrder.Prediction.Trial.decompose, trial_total ha ht]

theorem all_formulas (ha : State A) (hb : State B) (avg : WeakAverage A B U μ) :
    let p := ha.1.isHermitian.eigenvalues
    let E := totalInfo ha (invariantScores U) entropyPrior
    E = deficit p ∧ E = (∫ t in (0:ℝ)..1, gain p t / t) / Real.log 2 ∧
      E = -(∫ c in Set.Ioi (0:ℝ), scaleKernel p c) / (2 * Real.pi * Real.log 2) := by
  dsimp only
  rw [information_total entropyPrior ha hb avg, read_entropy,
    (scale_transform (spectral_witness ha).1.1).2,
    prior_integral (spectral_witness ha).1.1 (spectral_witness ha).1.2]
  exact ⟨rfl,rfl,rfl⟩

end Unified
