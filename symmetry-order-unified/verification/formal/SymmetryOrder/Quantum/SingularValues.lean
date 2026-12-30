import SymmetryOrder.Quantum.Diamond

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Kraus

/-!
# Verification of the trace-norm convention

For any spectral resolution of X† X, including zero modes, prove that the
dual ball used in the diamond distance is exactly the ball defined by the
sum of singular values. The lower test is constructed explicitly.
-/
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

lemma col_len {A : Mat ι} {d : ι → ℝ} (h : Aᴴ*A = diag d) (j : ι) :
    len (A.col j) = Real.sqrt (d j) := by
  rw [len,col_length,h,diag,Matrix.diagonal_apply_eq,Complex.ofReal_re]

lemma testTrace_bound {A V : Mat ι} {y : ι → ℝ} (hv : Vᴴ*V = 1)
    (he : Aᴴ*A = rotate V (diag y)) {Y : Mat ι} (hy : test Y) :
    ‖trace (Y*A)‖ ≤ ∑ i, Real.sqrt (y i) := by
  have h (i : ι) : len (V.col i) = 1 := by
    simpa using (col_len (d := fun _ => 1) (hv.trans diag_one.symm) i)
  have hh : trace (Y*A) = ∑ i, star (V.col i) ⬝ᵥ Y *ᵥ ((A*V).col i) := by
    have hv' := Matrix.mul_eq_one_comm.mp hv
    rw [← trace_rotate Vᴴ (by rw [conjTranspose_conjTranspose,hv']),
      conjTranspose_conjTranspose,Matrix.mul_assoc,Matrix.mul_assoc]
    simp only [Matrix.trace,Matrix.diag_apply,Matrix.mul_apply,conjTranspose_apply,dotProduct,
      Matrix.col_apply,Pi.star_apply,Matrix.mulVec]
  rw [hh]
  refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun i _ => ?_)
  exact (hy _ _).trans_eq (by rw [h,one_mul,col_len (rotate_right hv he)])

lemma diagonal_contraction {B : Mat ι} {d : ι → ℝ} (h : Bᴴ*B = diag d)
    (hd : ∀ i, d i ≤ 1) : bounds B 1 := by
  apply bound_of_sq zero_le_one
  intro x
  have he := congrArg Complex.re (length_gram B x)
  simp only [h,diag,dotProduct,mulVec_diagonal,Complex.ofReal_re,Pi.star_apply,Complex.star_def,
    Complex.re_sum] at he
  rw [he,one_pow,one_mul,lengthSq]
  refine Finset.sum_le_sum fun i _ => ?_
  rw [mul_left_comm, mul_comm (conj _) _,Complex.mul_conj,← Complex.ofReal_mul,Complex.ofReal_re]
  exact mul_le_of_le_one_left (Complex.normSq_nonneg _) (hd i)

lemma attaining_test {A V : Mat ι} {y : ι → ℝ} (hv : Vᴴ*V = 1)
    (he : Aᴴ*A = rotate V (diag y)) (hy : ∀ i, 0 ≤ y i) :
    ∃ Y : Mat ι, test Y ∧ ‖trace (Y*A)‖ = ∑ i, Real.sqrt (y i) := by
  let s := fun i => Real.sqrt (y i)
  let D := diag (fun i => (s i)⁻¹)
  let B := A*V*D
  have h (i : ι) : (s i)⁻¹*y i = s i := by
    have h1 : s i*s i = y i := Real.mul_self_sqrt (hy i)
    by_cases hz : s i = 0
    · simp [hz]
    rw [← h1,inv_mul_cancel_left₀ hz]
  have hd : Dᴴ = D := diag_adj _
  have hb : Bᴴ*(A*V) = diag s := by
    unfold B
    rw [conjTranspose_mul,hd,Matrix.mul_assoc,rotate_right hv he]
    unfold D
    rw [diag_mul]
    exact congrArg diag (funext h)
  have hb' : bounds B 1 := by
    have h' : Bᴴ*B = diag (fun i => s i * (s i)⁻¹) := by
      change Bᴴ*(A*V*D) = _
      rw [← Matrix.mul_assoc,hb]
      exact diag_mul _ _
    apply diagonal_contraction h'
    intro i
    by_cases hz : s i = 0
    · simp [hz]
    exact (mul_inv_cancel₀ hz).le
  have hv' : Vᴴᴴ * Vᴴ = 1 := by
    rw [conjTranspose_conjTranspose,Matrix.mul_eq_one_comm.mp hv]
  refine ⟨V * Bᴴ,?_,?_⟩
  · intro x z
    rw [← mulVec_mulVec,← conjTranspose_conjTranspose V,adjoint_vec,adjoint_vec]
    refine (dual_cs _ _).trans (mul_le_mul_of_nonneg_right ?_ (len_nonneg _))
    simpa only [one_mul,len_unit hv'] using hb' (Vᴴ *ᵥ x)
  · rw [Matrix.mul_assoc,trace_mul_comm,Matrix.mul_assoc,hb,trace_diag,Complex.norm_real,
      Real.norm_eq_abs,abs_of_nonneg (Finset.sum_nonneg fun _ _ => Real.sqrt_nonneg _)]

theorem traceUnit_iff_singular {A V : Mat ι} {y : ι → ℝ} (hv : Vᴴ*V = 1)
    (he : Aᴴ*A = rotate V (diag y)) (hy : ∀ i, 0 ≤ y i) :
    traceUnit A ↔ ∑ i, Real.sqrt (y i) ≤ 1 := by
  obtain ⟨Y,hY,ht⟩ := attaining_test hv he hy
  exact ⟨fun h => ht.ge.trans (h _ hY),fun h _ h' => (testTrace_bound hv he h').trans h⟩

end Kraus

end SymmetryOrder

end
