import SymmetryOrder.Quantum.OperatorTrace

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Resolution

/-!
# Dependence on the operator, independent of its chosen spectral resolution

The scalar multiplier k can be any function for which the transformed
eigenvalues are nonnegative and summable, including responses at c ≥ 0.
-/

variable {H ι J : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
  {e : ι → H} (he : Orthonormal ℂ e) {a : ι → ℝ}

include he
lemma adjoint (ha : Summable a) (hn : ∀ i, 0 ≤ a i) (x y : H) :
    inner ℂ x (op e a y) = inner ℂ (op e a x) y := by
  simpa only [(positive he ha hn).isSelfAdjoint.adjoint_eq] using
    ContinuousLinearMap.adjoint_inner_right (op e a) x y

lemma zero_on_kernel (ha : Summable a) (hn : ∀ i, 0 ≤ a i)
    {x : H} (hx : op e a x = 0) (k : ℝ → ℝ)
    (hs : Summable fun i => k (a i)*a i) :
    op e (fun i => k (a i)*a i) x = 0 := by
  have hh (i : ι) : (a i : ℂ)*inner ℂ (e i) x = 0 := by
    have h := adjoint he ha hn (e i) x
    rw [hx,inner_zero_right,eigen he ha,inner_smul_left,Complex.conj_ofReal] at h
    exact h.symm
  have h := (action he hs x).tsum_eq.symm
  simpa only [Complex.ofReal_mul,smul_smul,mul_assoc,hh,mul_zero,zero_smul,tsum_zero] using h

lemma eigentransform (ha : Summable a) (hn : ∀ i, 0 ≤ a i)
    {x : H} {p : ℝ} (hx : op e a x = (p : ℂ) • x) (k : ℝ → ℝ)
    (hs : Summable fun i => k (a i)*a i) :
    op e (fun i => k (a i)*a i) x = ((k p*p : ℝ) : ℂ) • x := by
  have hr := (action he ha x).const_smul (k p : ℂ)
  rw [hx,smul_smul,← Complex.ofReal_mul] at hr
  apply (action he hs x).unique
  apply hr.congr_fun
  intro i
  by_cases hm : inner ℂ (e i) x = 0
  · simp [hm]
  have h := adjoint he ha hn (e i) x
  rw [hx,inner_smul_right,eigen he ha,inner_smul_left,Complex.conj_ofReal] at h
  have hi : p = a i := Complex.ofReal_injective (mul_right_cancel₀ hm h)
  rw [hi,Complex.ofReal_mul,MulAction.mul_smul]

theorem unique {d : J → H} (hd : Orthonormal ℂ d) {b : J → ℝ}
    (ha : Summable a) (hn : ∀ i, 0 ≤ a i) (hb : Summable b) (hm : ∀ j, 0 ≤ b j)
    (k : ℝ → ℝ) (hk : ∀ r, 0 ≤ r → 0 ≤ k r)
    (hs : Summable fun i => k (a i)*a i) (ht : Summable fun j => k (b j)*b j)
    (hop : op e a = op d b) :
    op e (fun i => k (a i)*a i) = op d (fun j => k (b j)*b j) := by
  let S := op e (fun i => k (a i)*a i)
  let T := op d (fun j => k (b j)*b j)
  have hs' := adjoint he hs (fun i => mul_nonneg (hk _ (hn i)) (hn i))
  have ht' := adjoint hd ht (fun i => mul_nonneg (hk _ (hm i)) (hm i))
  have h (i : ι) : S (e i) = T (e i) := by
    have h1 := eigen he ha i
    rw [hop] at h1
    exact (eigen he hs i).trans (eigentransform hd hb hm h1 k ht).symm
  ext x
  let z := S x - T x
  have hz : op e a z = 0 := by
    apply kernel he ha
    intro i
    change inner ℂ (e i) (S x - T x) = 0
    rw [inner_sub_right,sub_eq_zero]
    exact (hs' _ _).trans ((congrArg (fun v => inner ℂ v x) (h i)).trans (ht' _ _).symm)
  have hS : S z = 0 := zero_on_kernel he ha hn hz k hs
  rw [hop] at hz
  have hT : T z = 0 := zero_on_kernel hd hb hm hz k ht
  apply sub_eq_zero.mp
  apply (inner_self_eq_zero (𝕜 := ℂ)).mp
  change inner ℂ z (S x - T x) = 0
  rw [inner_sub_right,sub_eq_zero]
  exact (hs' _ _).trans ((congrArg (fun v => inner ℂ v x) (hS.trans hT.symm)).trans
    (ht' _ _).symm)

end Resolution

end SymmetryOrder

end
