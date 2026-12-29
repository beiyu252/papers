import SymmetryOrderLaw.Mechanism
import SymmetryOrderLaw.Minimum
import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.Analysis.InnerProductSpace.PiL2

/-! Density matrices, the real Hilbert–Schmidt embedding, and spectral weights. -/

namespace SymmetryOrderLaw

open Matrix Finset
open scoped Matrix.Norms.Operator ComplexOrder InnerProductSpace

noncomputable section

variable {d : Type} [Fintype d] [DecidableEq d]
variable {A B : Mat d}

def State (A : Mat d) : Prop := A.PosSemidef ∧ A.trace.re = 1

def levels (ha : A.IsHermitian) := univ.image ha.eigenvalues

def sizeOfBlock (ha : A.IsHermitian) (a : ℝ) := (block ha a).trace.re

def normalized (ha : A.IsHermitian) (a : ℝ) : Mat d :=
  (sizeOfBlock ha a)⁻¹ • block ha a

omit [DecidableEq d] in
def toHS (d : Type) [Fintype d] : Mat d →ₗ[ℝ] EuclideanSpace ℂ (d × d) where
  toFun X := WithLp.toLp 2 (fun i : d × d => X i.2 i.1)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

omit [DecidableEq d] in
theorem toHS_injective : Function.Injective (toHS d) := by
  intro X Y eq
  ext i j
  exact congrArg (fun v : EuclideanSpace ℂ (d × d) => v (j,i)) eq

omit [DecidableEq d] in
theorem toHS_reading (ha : A.IsHermitian) (B : Mat d) :
    ⟪toHS d A, toHS d B⟫_ℝ = reading A B := by
  rw [PiLp.inner_apply, Fintype.sum_prod_type]
  unfold reading
  simp only [trace, diag_apply, Matrix.mul_apply, Complex.re_sum]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  change ⟪A j i, B j i⟫_ℝ = (A i j * B j i).re
  rw [← ha.apply i j, mul_comm]
  rfl

omit [DecidableEq d] in
theorem read_left (X Y : Mat d) (r : ℝ) :
    reading (r • X) Y = r * reading X Y := by
  simp only [reading, smul_mul_assoc, trace_smul, Complex.smul_re, smul_eq_mul]

omit [DecidableEq d] in
theorem read_right (X Y : Mat d) (r : ℝ) :
    reading X (r • Y) = r * reading X Y := by
  simp only [reading, mul_smul_comm, trace_smul, Complex.smul_re, smul_eq_mul]

omit [DecidableEq d] in
theorem read_sum_left {ι : Type} (f : ι → Mat d) (s : Finset ι) (Y : Mat d) :
    reading (∑ i ∈ s, f i) Y = ∑ i ∈ s, reading (f i) Y := by
  simp only [reading, Finset.sum_mul, trace_sum, Complex.re_sum]

theorem block_pos (ha : A.IsHermitian) (a : ℝ) : (block ha a).PosSemidef := by
  have e := posSemidef_conjTranspose_mul_self (block ha a)
  rw [← star_eq_conjTranspose, block_star, block_sq] at e
  exact e

theorem size_positive (ha : A.IsHermitian) {a : ℝ} (ha' : a ∈ levels ha) :
    0 < sizeOfBlock ha a := by
  unfold sizeOfBlock block
  rw [trace_mul_cycle, mem_unitaryGroup_iff'.mp ha.eigenvectorUnitary.property, one_mul]
  unfold mask
  rw [trace_diagonal, Complex.re_sum]
  obtain ⟨i,hi,e⟩ := mem_image.mp ha'
  apply Finset.sum_pos' _ ⟨i,hi,by simp [e]⟩
  intro j _
  by_cases h : ha.eigenvalues j = a <;> simp [h]

theorem normal_state (ha : A.IsHermitian) {a : ℝ} (ha' : a ∈ levels ha) :
    State (normalized ha a) := by
  have hs := size_positive ha ha'
  refine ⟨(block_pos ha a).smul (inv_nonneg.mpr hs.le), ?_⟩
  rw [normalized, trace_smul, Complex.smul_re, smul_eq_mul]
  exact inv_mul_cancel₀ hs.ne'

theorem block_nonneg (ha : A.IsHermitian) (a : ℝ) (hb : State B) :
    0 ≤ reading (block ha a) B := by
  have e := (hb.1.conjTranspose_mul_mul_same (block ha a)).trace_nonneg
  rw [← star_eq_conjTranspose, block_star, trace_mul_cycle, block_sq] at e
  exact (Complex.nonneg_iff.mp e).1

theorem block_orthogonal (ha : A.IsHermitian) {a b : ℝ} (hne : a ≠ b) :
    block ha a * block ha b = 0 := by
  have hz : mask ha.eigenvalues a * mask ha.eigenvalues b = 0 := by
    unfold mask
    rw [diagonal_mul_diagonal]
    ext i j
    by_cases e : i = j
    · subst j
      by_cases f : ha.eigenvalues i = a
      · simp [f, hne]
      · simp [f]
    · simp [e]
  let U : Mat d := ha.eigenvectorUnitary
  have e : star U * U = 1 := mem_unitaryGroup_iff'.mp ha.eigenvectorUnitary.property
  change U * mask ha.eigenvalues a * star U * (U * mask ha.eigenvalues b * star U) = 0
  rw [← mul_assoc, ← mul_assoc, mul_assoc (U * mask ha.eigenvalues a) (star U), e,
    mul_one, mul_assoc U, hz, mul_zero, zero_mul]

theorem block_read (ha : A.IsHermitian) {a : ℝ} (ha' : a ∈ levels ha) (b : ℝ) :
    reading (block ha b) (normalized ha a) = if b = a then 1 else 0 := by
  rw [normalized, read_right]
  by_cases e : b = a
  · subst b
    rw [if_pos rfl, reading, block_sq]
    exact inv_mul_cancel₀ (size_positive ha ha').ne'
  · simp [e, reading, block_orthogonal ha e]

theorem level_sum (ha : A.IsHermitian) (hb : State B) :
    ∑ a ∈ levels ha, reading (block ha a) B = 1 := by
  have e := against_power B ha 0
  simp only [against, pow_zero, one_mul, reading, hb.2] at e
  exact e

theorem level_bound (ha : A.IsHermitian) {a : ℝ} (ha' : a ∈ levels ha) (hb : State B) :
    reading (block ha a) B ∈ Set.Icc (0:ℝ) 1 := by
  refine ⟨block_nonneg ha a hb, ?_⟩
  rw [← level_sum ha hb]
  exact Finset.single_le_sum (fun b _ => block_nonneg ha b hb) ha'

theorem level_mean (ha : A.IsHermitian) (B : Mat d) :
    ∑ a ∈ levels ha, a * reading (block ha a) B = reading A B := by
  simpa only [against, levels, pow_one] using against_power B ha 1

/-- Operational form of the minimum-overlap condition. For a test U,
a preparation can match or beat any mathematical state's overlap with it. -/
def LowTrials (K D : Set (Mat d)) : Prop :=
  ∀ U ∈ D, ∀ Y, State Y → ∃ W ∈ K, reading U W ≤ reading U Y

omit [DecidableEq d] in
/-- Apply the compact face lemma directly to complex density matrices. -/
theorem recover_face {K D : Set (Mat d)} {U Y : Mat d}
    (hk : IsCompact K) (hv : Convex ℝ K) (states : ∀ X ∈ K, State X)
    (sub : D ⊆ K) (dense : K ⊆ closure D) (low : LowTrials K D)
    (hu : U ∈ K) (hy : State Y)
    (floor : ∀ X ∈ K, reading U Y ≤ reading U X)
    (flat : ∀ X ∈ K, reading U X = reading U Y → reading Y X = reading Y Y) :
    Y ∈ K := by
  have ct := (toHS d).continuous_of_finiteDimensional
  have cmp := hk.image ct
  have cv := hv.linear_image (toHS d)
  have beats : Beats (toHS d '' K) (toHS d Y) := by
    apply beats_of_dense cmp (toHS d '' D) (Set.image_mono sub)
      ((Set.image_mono dense).trans (image_closure_subset_closure_image ct))
    rintro _ ⟨V,hvD,rfl⟩
    obtain ⟨W,hw,e⟩ := low V hvD Y hy
    refine ⟨toHS d W, Set.mem_image_of_mem _ hw, ?_⟩
    have hh := (states V (sub hvD)).1.isHermitian
    rwa [inner_sub_right, toHS_reading hh, toHS_reading hh, sub_nonpos]
  have hh := (states U hu).1.isHermitian
  have hf : ∀ x ∈ toHS d '' K, 0 ≤ ⟪toHS d U, x - toHS d Y⟫_ℝ := by
    rintro _ ⟨X,hx,rfl⟩
    rw [inner_sub_right, toHS_reading hh, toHS_reading hh, sub_nonneg]
    exact floor X hx
  obtain ⟨Z,hz,e⟩ := minimum_layer cmp cv (Set.mem_image_of_mem _ hu) hf beats (by
    rintro _ ⟨⟨X,hx,rfl⟩,he⟩
    rw [inner_sub_right, toHS_reading hh, toHS_reading hh, sub_eq_zero] at he
    rw [inner_sub_right, toHS_reading hy.1.isHermitian, toHS_reading hy.1.isHermitian,
      flat X hx he, sub_self])
  exact toHS_injective e ▸ hz

end

end SymmetryOrderLaw
