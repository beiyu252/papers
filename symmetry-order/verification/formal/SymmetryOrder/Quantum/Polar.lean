import SymmetryOrder.Quantum.Vectors

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Kraus

/-!
# Polar comparison with a unitary, in the nontrivial branch of Eq. (12)

When the trace defect is below one, the selected operator is invertible.
The universal distance bound of two covers all other cases.
-/

open Probe
variable {ι : Type*} [Fintype ι]

lemma col_length (A : Mat ι) (j : ι) :
    lengthSq (A.col j) = ((Aᴴ*A) j j).re := by
  simp only [lengthSq,Matrix.col_apply,Matrix.mul_apply,Matrix.conjTranspose_apply,
    Complex.star_def,mul_comm (conj _) _,Complex.mul_conj,Complex.re_sum,Complex.ofReal_re]

variable [DecidableEq ι]

lemma rotate_right {A V : Mat ι} {y : ι → ℝ} (hv : Vᴴ * V = 1)
    (he : Aᴴ*A = rotate V (diag y)) : (A*V)ᴴ*(A*V) = diag y := by
  rw [conjTranspose_mul,← Matrix.mul_assoc,Matrix.mul_assoc Vᴴ Aᴴ A,he,rotate,
    ← Matrix.mul_assoc,← Matrix.mul_assoc,hv,Matrix.one_mul,Matrix.mul_assoc,hv,Matrix.mul_one]

omit [DecidableEq ι] in
lemma len_col (A : Mat ι) (j : ι) : len (A.col j)^2 = ((Aᴴ*A) j j).re := by
  rw [len_sq,col_length]

lemma col_bound {A : Mat ι} (ha : bounds A 1) {V : Mat ι} (hv : Vᴴ * V = 1)
    (i : ι) : (((A*V)ᴴ*(A*V)) i i).re ≤ 1 := by
  have h := ha (V *ᵥ Pi.single i 1)
  rw [mulVec_mulVec,one_mul,mulVec_single_one,mulVec_single_one] at h
  have hh := pow_le_pow_left₀ (len_nonneg _) h 2
  rwa [len_col,len_col,hv,Matrix.one_apply_eq,Complex.one_re] at hh

lemma defect_eigen {A V : Mat ι} {y : ι → ℝ} (ha : bounds A 1) (hv : Vᴴ*V = 1)
    (he : Aᴴ*A = rotate V (diag y)) (i : ι) :
    y i ≤ 1 ∧ 1-y i ≤ dim ι - size A := by
  have h (j : ι) : y j ≤ 1 := by
    have hh := col_bound ha hv j
    rwa [rotate_right hv he,diag,Matrix.diagonal_apply_eq,Complex.ofReal_re] at hh
  have hs : ∑ j, y j = size A := by
    rw [size,HS,trace_mul_comm,he,rotate,trace_rotate _ hv,trace_diag,Complex.ofReal_re]
  refine ⟨h i,?_⟩
  have hh := Finset.single_le_sum (s := Finset.univ) (f := fun j => 1-y j)
    (fun j _ => sub_nonneg.mpr (h j)) (Finset.mem_univ i)
  simpa [Finset.sum_sub_distrib,hs,dim] using hh

theorem polar_close {A : Mat ι} (ha : bounds A 1) {r : ℝ}
    (hr : 0 ≤ r) (hs : dim ι - size A ≤ r) (hlt : r < 1) :
    ∃ U : Mat ι, Uᴴ*U = 1 ∧ bounds (A-U) r := by
  obtain ⟨y,V,hy,hv,he⟩ := psd_decompose (posSemidef_conjTranspose_mul_self A)
  let s := fun i => Real.sqrt (y i)
  let X := A * V
  let B := diag (fun i => (s i)⁻¹)
  let Y := X * B
  have bound (i : ι) := defect_eigen ha hv he i
  have sqs (i : ι) : s i * s i = y i := by
    rw [← sq]
    exact Real.sq_sqrt (hy i)
  have pos (i : ι) : 0 < s i :=
    Real.sqrt_pos.mpr (by linarith [(bound i).2])
  have hv' : V * Vᴴ = 1 := Matrix.mul_eq_one_comm.mp hv
  have hyu : Yᴴ*Y = 1 := by
    have e : Xᴴ * X = diag y := rotate_right hv he
    unfold Y
    rw [conjTranspose_mul,← Matrix.mul_assoc,Matrix.mul_assoc Bᴴ Xᴴ X,e]
    unfold B
    rw [diag_adj,diag_mul,diag_mul,← diag_one]
    congr 1
    funext i
    dsimp
    rw [← sqs,← mul_assoc,inv_mul_cancel₀ (pos i).ne',one_mul,mul_inv_cancel₀ (pos i).ne']
  have hfac : Y * diag s = X := by
    have h : B * diag s = 1 := by
      unfold B
      rw [diag_mul,← diag_one]
      congr 1
      funext i
      exact inv_mul_cancel₀ (pos i).ne'
    rw [show Y = X * B from rfl,Matrix.mul_assoc,h,Matrix.mul_one]
  have diff : A - Y * Vᴴ = Y * diag (fun i => s i-1) * Vᴴ := by
    have eqn : diag (fun i => s i-1) = diag s - 1 := by
      ext i j
      by_cases h : i = j <;> simp [diag,h]
    rw [eqn,Matrix.mul_sub,Matrix.mul_one,hfac,Matrix.sub_mul]
    unfold X
    rw [Matrix.mul_assoc A V Vᴴ,hv',Matrix.mul_one]
  refine ⟨Y * Vᴴ,?_,?_⟩
  · rw [conjTranspose_mul,conjTranspose_conjTranspose,← Matrix.mul_assoc,
      Matrix.mul_assoc V Yᴴ Y,hyu,Matrix.mul_one,hv']
  have h (i : ι) : |s i-1| ≤ r := by
    have h1 : s i ≤ 1 := Real.sqrt_le_one.mpr (bound i).1
    have h2 := mul_le_of_le_one_right (pos i).le h1
    rw [sqs] at h2
    exact abs_le.mpr ⟨by linarith [(bound i).2],by linarith⟩
  rw [diff]
  intro x
  rw [← mulVec_mulVec,← mulVec_mulVec,len_unit hyu]
  have h' : Vᴴᴴ * Vᴴ = 1 := by rw [conjTranspose_conjTranspose,hv']
  simpa only [len_unit h'] using bound_diag hr h (Vᴴ *ᵥ x)

end Kraus

end SymmetryOrder

end
