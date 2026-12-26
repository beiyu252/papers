import SymmetryOrder.Quantum.Projection
import Mathlib.LinearAlgebra.UnitaryGroup
import Mathlib.Tactic.FinCases

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Spatial

/-! # Compact rotations and the normalized angular measure used in (17) -/

abbrev I := Fin 3
abbrev M := Matrix I I ℝ
abbrev SO := Matrix.specialOrthogonalGroup I ℝ

def turn (R X : M) := R * X * Rᵀ

lemma orth (R : SO) : R.val * R.valᵀ = 1 :=
  (Matrix.mem_orthogonalGroup_iff _ _).mp (Matrix.mem_specialOrthogonalGroup_iff.mp R.property).1

lemma component_le (R : SO) (i j : I) : R.val i j ∈ Icc (-1:ℝ) 1 := by
  have he : ∑ k, R.val i k ^ 2 = 1 := by
    have h := congrArg (fun A : M => A i i) (orth R)
    simpa only [Matrix.mul_apply,Matrix.transpose_apply,Matrix.one_apply_eq,pow_two] using h
  have h := Finset.single_le_sum (s := Finset.univ) (f := fun k => R.val i k ^ 2)
    (fun _ _ => sq_nonneg _) (Finset.mem_univ j)
  constructor <;> nlinarith

lemma closed_rotations : IsClosed (SO : Set M) := by
  have he : (SO : Set M) = {A : M | A*Aᵀ = 1} ∩ {A : M | A.det = 1} := by
    ext A
    exact Matrix.mem_specialOrthogonalGroup_iff.trans
      (and_congr_left' (Matrix.mem_orthogonalGroup_iff _ _))
  rw [he]
  exact (isClosed_eq (continuous_id.mul continuous_id.matrix_transpose) continuous_const).inter
    (isClosed_eq continuous_id.matrix_det continuous_const)

theorem compact_rotations : IsCompact (SO : Set M) := by
  have h : IsCompact {A : M | ∀ i j, A i j ∈ Icc (-1:ℝ) 1} :=
    isCompact_pi_infinite (fun _ => isCompact_pi_infinite (fun _ => isCompact_Icc))
  exact h.of_isClosed_subset closed_rotations (fun R hR => component_le ⟨R,hR⟩)

local instance compactSO : CompactSpace SO := isCompact_iff_compactSpace.mp compact_rotations
local instance borelSO : MeasurableSpace SO := borel SO
local instance borelLaw : BorelSpace SO := ⟨rfl⟩
local instance topologySO : IsTopologicalGroup SO where
  continuous_inv := by
    apply continuous_induced_rng.mpr
    change Continuous (fun R : SO => R.valᴴ)
    exact continuous_subtype_val.matrix_conjTranspose

def whole : TopologicalSpace.PositiveCompacts SO :=
  ⟨⟨univ,isCompact_univ⟩,by simp⟩

def uniform := Measure.haarMeasure whole
local instance probability : IsProbabilityMeasure uniform :=
  ⟨Measure.haarMeasure_self (K₀ := whole)⟩
local instance invariant : uniform.IsMulLeftInvariant := by
  unfold uniform
  infer_instance

def average (X : M) : M := Matrix.of fun i j => ∫ R : SO, turn R.val X i j ∂uniform

lemma turn_cont (X : M) : Continuous (fun R : SO => turn R.val X) :=
  (continuous_subtype_val.mul continuous_const).mul continuous_subtype_val.matrix_transpose

lemma turn_ij (X : M) (i j : I) :
    Continuous (fun R : SO => turn R.val X i j) :=
  (continuous_apply j).comp ((continuous_apply i).comp (turn_cont X))

lemma turn_integrable (X : M) (i j : I) :
    Integrable (fun R : SO => turn R.val X i j) uniform :=
  (turn_ij X i j).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)

lemma trace_turn (R : SO) (X : M) : trace (turn R.val X) = trace X := by
  rw [turn,trace_mul_cycle,Matrix.mul_eq_one_comm.mp (orth R),Matrix.one_mul]

lemma avg_trace (X : M) : trace (average X) = trace X := by
  have he : trace (average X) = ∫ R : SO, trace (turn R.val X) ∂uniform := by
    simp only [Matrix.trace,Matrix.diag_apply,average,Matrix.of_apply]
    exact (integral_finset_sum _ (fun i _ => turn_integrable X i i)).symm
  rw [he]
  simp [trace_turn]

lemma avg_shift (X : M) (A : SO) (i j : I) :
    average X i j = ∫ R : SO, turn A.val (turn R.val X) i j ∂uniform := by
  have he (R : SO) : turn A.val (turn R.val X) = turn (A*R : SO).val X := by
    change _ = turn (A.val * R.val) X
    simp only [turn,Matrix.transpose_mul,Matrix.mul_assoc]
  simp_rw [he]
  exact (integral_mul_left_eq_self (fun R : SO => turn R.val X i j) A).symm

/-- A half-turn around the i-th coordinate axis. -/
def half (i : I) : SO :=
  ⟨Matrix.diagonal fun j => if i = j then 1 else -1,by
    rw [Matrix.mem_specialOrthogonalGroup_iff,Matrix.mem_orthogonalGroup_iff,
      Matrix.diagonal_transpose,Matrix.diagonal_mul_diagonal,Matrix.det_diagonal]
    constructor
    · rw [← Matrix.diagonal_one]
      congr 1
      funext k
      split <;> simp
    · fin_cases i <;> norm_num [Fin.prod_univ_three] <;> decide⟩

lemma turn_neg {i j : I} (h : i ≠ j) (Y : M) : turn (half i).val Y i j = -(Y i j) := by
  simp [turn,half,Matrix.diagonal_mul,Matrix.mul_diagonal,h]

lemma avg_off (X : M) {i j : I} (h : i ≠ j) : average X i j = 0 := by
  have he := avg_shift X (half i) i j
  simp only [turn_neg h,integral_neg] at he
  change average X i j = -(average X i j) at he
  linarith

lemma vec_last {α : Type*} (a b c : α) : ![a,b,c] (2 : I) = c := rfl

attribute [local simp] vec_last

def cycle : SO :=
  ⟨!![0,1,0;0,0,1;1,0,0],by
    rw [Matrix.mem_specialOrthogonalGroup_iff,Matrix.mem_orthogonalGroup_iff]
    constructor
    · ext i j
      fin_cases i <;> fin_cases j <;>
        norm_num [Matrix.mul_apply,Fin.sum_univ_three]
    · norm_num [Matrix.det_fin_three]
      rfl⟩

lemma cycle_zero (Y : M) : turn cycle.val Y 0 0 = Y 1 1 := by
  norm_num [cycle,turn,Matrix.mul_apply,Fin.sum_univ_three,Matrix.vecMul,dotProduct]

lemma cycle_one (Y : M) : turn cycle.val Y 1 1 = Y 2 2 := by
  norm_num [cycle,turn,Matrix.mul_apply,Fin.sum_univ_three,Matrix.vecMul,dotProduct]

/-- Normalized Haar average over SO(3), including nonsymmetric inputs. -/
theorem haar_scalar (X : M) : average X = (trace X/3) • (1 : M) := by
  have h0 : average X 0 0 = average X 1 1 := by
    rw [avg_shift X cycle 0 0]
    simp_rw [cycle_zero]
    rfl
  have h1 : average X 1 1 = average X 2 2 := by
    rw [avg_shift X cycle 1 1]
    simp_rw [cycle_one]
    rfl
  have ht := avg_trace X
  rw [Matrix.trace,Fin.sum_univ_three] at ht
  simp only [Matrix.diag_apply] at ht
  ext i j
  rw [Matrix.smul_apply,smul_eq_mul]
  by_cases h : i = j
  · subst j
    rw [Matrix.one_apply_eq,mul_one]
    fin_cases i
    · change average X 0 0 = _
      linarith
    · change average X 1 1 = _
      linarith
    · change average X 2 2 = _
      linarith
  rw [avg_off X h,Matrix.one_apply_ne h,mul_zero]

end Spatial

end SymmetryOrder

end
