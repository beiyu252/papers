import Unified.Binary
import Unified.Compact

/-! Literal bridge to Trial.sym and Trial.ord. Both optima are the
original sup/inf constructions in the first paper's own types. -/
noncomputable section
namespace Unified
open Matrix MeasureTheory SymmetryOrderLaw
open SymmetryOrder.Prediction (Trial)
open SymmetryOrder.Prediction.MatrixStates (single prepare)
open SymmetryOrder.Kraus (mixed mixed_spectrum)
open scoped ComplexOrder

variable {ι : Type} [Fintype ι] [DecidableEq ι] [Nonempty ι] {A B : Mat ι}

theorem white_state (ι : Type) [Fintype ι] [DecidableEq ι] [Nonempty ι] :
    State (mixed ι) := by
  have h := (mixed_spectrum (ι := ι)).state
  exact ⟨h.1,by rw [h.2, Complex.one_re]⟩

omit [Nonempty ι] in
theorem white_reading (X : Mat ι) :
    reading (mixed ι) X = weight ι * X.trace.re := by
  rw [reading,mixed,smul_mul_assoc,Matrix.one_mul,trace_smul,smul_eq_mul,
    ← Complex.ofReal_natCast,← Complex.ofReal_inv, Complex.re_ofReal_mul,weight]

/-- Outside the open interval we use the original equal-prior trial.
This convention is irrelevant for the two integrals. -/
def priorTrial (ha : State A) (t : ℝ) : Trial (selfAdjoint (Mat ι)) :=
  if ht : t ∈ Set.Ioo (0:ℝ) 1 then binaryTrial ha (white_state ι) ht
  else single (prepare (spectral_witness ha).state)

theorem trial_value (ha : State A) {t : ℝ} (ht : t ∈ Set.Ioo (0:ℝ) 1)
    (X : selfAdjoint (Mat ι)) :
    (priorTrial ha t).gain X = value A t X.val := by
  rw [priorTrial, dif_pos ht, binary_gain, pairValue, white_reading, white_reading, value, ← mul_assoc (1-t)]

theorem trial_total (ha : State A) {t : ℝ} (ht : t ∈ Set.Ioo (0:ℝ) 1) :
    (priorTrial ha t).total = gain ha.1.isHermitian.eigenvalues t := by
  obtain ⟨Y,hy,_,he⟩ := value_witness ha ht
  refine le_antisymm ((priorTrial ha t).sym_le ⊤ (fun X _ => ?_)) ?_
  · rw [trial_value ha ht]
    exact value_bound ha ht X.property
  · have h := (priorTrial ha t).universal ⟨Y,hy⟩
    rw [trial_value ha ht, he] at h
    exact h

omit [Nonempty ι] in
def invariantScores {G : Type} (U : G → Mat ι) : AddSubgroup (selfAdjoint (Mat ι)) where
  carrier := {X | ∀ g, Commute X.val (U g)}
  add_mem' := by
    intro X Y hx hy g
    exact (hx g).add_left (hy g)
  zero_mem' := fun _ => Commute.zero_left _
  neg_mem' := fun {X} hx g => (hx g).neg_left

theorem trial_half (ha : State A) (V : AddSubgroup (selfAdjoint (Mat ι))) :
    let P := priorTrial ha (1/2)
    let Q := single (prepare (spectral_witness ha).state)
    P.sym V = Q.sym V ∧ P.ord V = Q.ord V := by
  let Q := single (prepare (spectral_witness ha).state)
  have ht : (1/2 : ℝ) ∈ Set.Ioo (0:ℝ) 1 := by constructor <;> norm_num
  have eq : (priorTrial ha (1/2)).gain = Q.gain := by
    funext X
    rw [trial_value ha ht, value]
    have e : Real.sqrt ((1/2:ℝ)*(1-1/2)) = 1/2 := by
      rw [show (1/2:ℝ)*(1-1/2) = (1/2)^2 by norm_num,Real.sqrt_sq (by norm_num)]
    rw [e]
    change _ = 2 * ((reading A X.val - X.val.trace.re / Fintype.card ι)/2) -
      (reading A (X.val * X.val) + (X.val * X.val).trace.re / Fintype.card ι)/2
    unfold weight
    ring
  have s (W : AddSubgroup (selfAdjoint (Mat ι))) : (priorTrial ha (1/2)).sym W = Q.sym W := by
    rw [Trial.sym, Trial.sym, eq]
  refine ⟨s V, ?_⟩
  apply add_left_cancel (a := (priorTrial ha (1/2)).sym V)
  rw [Trial.decompose, s V, Trial.decompose]
  exact s ⊤

variable {G : Type} [Group G] [MeasurableSpace G] [MeasurableMul G]
    {μ : Measure G} [IsProbabilityMeasure μ] [Measure.IsMulLeftInvariant μ] {U : G → Mat ι}

theorem trial_parts (ha : State A) (hb : State B) (avg : WeakAverage A B U μ)
    {t : ℝ} (ht : t ∈ Set.Ioo (0:ℝ) 1) :
    let T := priorTrial ha t
    let V := invariantScores U
    T.sym V = gain hb.1.isHermitian.eigenvalues t ∧
    T.ord V = gain ha.1.isHermitian.eigenvalues t - gain hb.1.isHermitian.eigenvalues t := by
  have h := (haar_optimum avg ha hb ht).1
  obtain ⟨Y,hy,hu,he⟩ := h.1
  have e : (priorTrial ha t).sym (invariantScores U) = gain hb.1.isHermitian.eigenvalues t := by
    refine le_antisymm ((priorTrial ha t).sym_le _ (fun X hx => ?_)) ?_
    · rw [trial_value ha ht]
      exact h.2 ⟨X.val,X.property,hx,rfl⟩
    · have k := (priorTrial ha t).test (invariantScores U) (x := ⟨Y,hy⟩) hu
      rw [trial_value ha ht, he] at k
      exact k
  refine ⟨e, ?_⟩
  have k := (priorTrial ha t).decompose (invariantScores U)
  rw [e,trial_total ha ht] at k
  exact eq_sub_of_add_eq (by rw [add_comm]; exact k)

theorem operational_integrals (ha : State A) (hb : State B) (avg : WeakAverage A B U μ) :
    let V := invariantScores U
    ((∫ t in (0:ℝ)..1, (priorTrial ha t).sym V / t) / Real.log 2 =
      symmetricInfo hb.1.isHermitian) ∧
    ((∫ t in (0:ℝ)..1, (priorTrial ha t).ord V / t) / Real.log 2 =
      orderedInfo ha.1.isHermitian hb.1.isHermitian) := by
  obtain ⟨e,f⟩ := haar_components avg ha hb
  dsimp only
  rw [← e, ← f]
  constructor
  · congr 1
    apply integral_open
    intro t ht
    rw [(trial_parts ha hb avg ht).1]
  · congr 1
    apply integral_open
    intro t ht
    rw [(trial_parts ha hb avg ht).2]

end Unified
