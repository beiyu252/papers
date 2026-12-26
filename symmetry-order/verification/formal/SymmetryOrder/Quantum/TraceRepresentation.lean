import SymmetryOrder.Quantum.SpectralTheorem

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Density

/-!
# Recovering the probability weights from one diagonal

The trace condition is only imposed in the measurement basis b. First
expand each of its vectors in the eigenbasis e, then use nonnegative
summation and Parseval. This avoids assuming summability of eigenvalues.
-/

open Resolution Excitation

variable {H ι J : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    {T : H →L[ℂ] H} {e : HilbertBasis ι ℂ H} {w : ι → ℝ}
    (hw : ∀ i, 0 ≤ w i) (he : ∀ i, T (e i) = (w i:ℂ) • e i)

omit [CompleteSpace H] in
lemma determine {S : H →L[ℂ] H} (b : HilbertBasis J ℂ H)
    (h : ∀ i, T (b i) = S (b i)) : T = S := by
  ext x
  have ht := T.hasSum (b.hasSum_repr x)
  have hs := S.hasSum (b.hasSum_repr x)
  simp only [map_smul,h] at ht hs
  exact ht.unique hs

include he in
omit [CompleteSpace H] in
lemma diagonal_expansion (x : H) :
    HasSum (fun i => w i * ‖inner ℂ (e i) x‖^2) (inner ℂ x (T x)).re := by
  apply (Complex.hasSum_re ((innerSL ℂ x).hasSum (T.hasSum (e.hasSum_repr x)))).congr_fun
  intro i
  simp only [innerSL_apply,map_smul,he,smul_eq_mul,e.repr_apply_apply]
  rw [mul_left_comm,← inner_conj_symm x (e i),Complex.mul_conj,
    Complex.normSq_eq_norm_sq,Complex.re_ofReal_mul,Complex.ofReal_re]

variable (b : HilbertBasis J ℂ H)
    (tr : HasSum (fun j => inner ℂ (b j) (T (b j))) 1)

include he hw tr in
omit [CompleteSpace H] in
lemma sum_eigenvalues : HasSum w 1 := by
  let f := fun (j : J) (i : ι) => w i * ‖inner ℂ (e i) (b j)‖^2
  have hs (j : J) : HasSum (f j) (inner ℂ (b j) (T (b j))).re :=
    diagonal_expansion he (b j)
  have hp (i : ι) : HasSum (fun j => f j i) (w i) := by
    simpa [e.orthonormal.norm_eq_one] using (parseval (e i) b).mul_left (w i)
  have ht : Summable (Function.uncurry f) := by
    apply (summable_prod_of_nonneg (f := Function.uncurry f)
      (fun ji => mul_nonneg (hw ji.2) (sq_nonneg _))).mpr
    refine ⟨fun j => (hs j).summable,?_⟩
    change Summable fun j => ∑' i, f j i
    simp_rw [fun j => (hs j).tsum_eq]
    exact (Complex.hasSum_re tr).summable
  have ht' : HasSum (fun i => ∑' j, f j i) 1 := by
    apply ht.prod_symm.prod.hasSum_iff.mpr
    change ∑' i, ∑' j, f j i = 1
    rw [ht.tsum_comm]
    simp_rw [fun j => (hs j).tsum_eq]
    exact (Complex.hasSum_re tr).tsum_eq
  simpa only [fun i => (hp i).tsum_eq] using ht'

include tr in
theorem representation (hT : T.IsPositive) :
    ∃ (s : Set H) (d : HilbertBasis s ℂ H) (a : s → ℝ),
      (∀ i, 0 ≤ a i) ∧ HasSum a 1 ∧ T = op d a := by
  obtain ⟨s,d,a,hn,h⟩ := spectral_theorem hT (compact_of_trace T b hT tr.summable)
  have ha := sum_eigenvalues hn h b tr
  refine ⟨s,d,a,hn,ha,determine d (fun i => ?_)⟩
  rw [h,eigen d.orthonormal ha.summable]

end Density

end SymmetryOrder

end
