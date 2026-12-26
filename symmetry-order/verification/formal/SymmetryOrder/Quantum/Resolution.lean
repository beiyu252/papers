import SymmetryOrder.Quantum.Pure

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Resolution

/-!
# Operators in a spectral resolution (§3)

The family need not be a basis. It need only contain the nonzero spectrum
with multiplicities. The missing orthogonal complement is in the kernel.
-/

open Excitation
variable {H ι : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
  {e : ι → H} (he : Orthonormal ℂ e) {a b : ι → ℝ}

def op (e : ι → H) (a : ι → ℝ) : H →L[ℂ] H :=
  ∑' i, (a i : ℂ) • projector (e i)

include he

omit [CompleteSpace H] in
lemma norm_le (i : ι) : ‖projector (e i)‖ ≤ 1 := by
  apply ContinuousLinearMap.opNorm_le_bound _ zero_le_one
  intro x
  rw [apply_projector,norm_smul,he.norm_eq_one,mul_one]
  simpa [he.norm_eq_one] using norm_inner_le_norm (𝕜 := ℂ) (e i) x

lemma converges (ha : Summable a) :
    HasSum (fun i => (a i : ℂ) • projector (e i)) (op e a) := by
  apply Summable.hasSum
  refine Summable.of_norm_bounded ha.norm (fun i => ?_)
  rw [norm_smul,Complex.norm_real]
  exact mul_le_of_le_one_right (norm_nonneg _) (norm_le he _)

lemma action (ha : Summable a) (x : H) :
    HasSum (fun i => (a i : ℂ) • (inner ℂ (e i) x • e i)) (op e a x) := by
  simpa only [ContinuousLinearMap.apply_apply,ContinuousLinearMap.smul_apply,apply_projector]
    using (ContinuousLinearMap.apply ℂ H x).hasSum (converges he ha)

lemma eigen (ha : Summable a) (i : ι) : op e a (e i) = (a i : ℂ) • e i := by
  have h := (action he ha (e i)).unique (hasSum_single i
    (fun j hj => by simp [he.inner_eq_zero hj]))
  simpa [inner_self_eq_norm_sq_to_K,he.norm_eq_one] using h

lemma kernel (ha : Summable a) {x : H} (hx : ∀ i, inner ℂ (e i) x = 0) : op e a x = 0 := by
  simpa [hx] using (action he ha x).tsum_eq.symm

lemma multiply (ha : Summable a) (hb : Summable b)
    (hp : Summable fun i => a i*b i) :
    op e a * op e b = op e (fun i => a i*b i) := by
  ext x
  have h := (op e a).hasSum (action he hb x)
  simp only [map_smul,eigen he ha] at h
  apply h.unique
  convert action he hp x using 1
  funext i
  simp only [Complex.ofReal_mul,smul_smul]
  rw [show ∀ a b c : ℂ, a*(b*c)=c*a*b by intros; ring]

lemma diagonal (ha : Summable a) (x : H) :
    HasSum (fun i => ((a i*‖inner ℂ (e i) x‖^2 : ℝ) : ℂ)) (inner ℂ x (op e a x)) := by
  have h := (innerSL ℂ x).hasSum (action he ha x)
  convert h using 1
  funext i
  simp only [innerSL_apply,inner_smul_right,Complex.ofReal_mul]
  rw [← inner_conj_symm x (e i),Complex.mul_conj,Complex.normSq_eq_norm_sq]

lemma positive (ha : Summable a) (hn : ∀ i, 0 ≤ a i) : (op e a).IsPositive := by
  rw [ContinuousLinearMap.isPositive_iff_complex]
  intro x
  rw [← inner_conj_symm (op e a x) x,← (diagonal he ha x).tsum_eq,← Complex.ofReal_tsum]
  simpa only [Complex.conj_ofReal,RCLike.re_to_complex,Complex.ofReal_re,eq_self_iff_true,
    true_and] using tsum_nonneg (fun i => mul_nonneg (hn i) (sq_nonneg ‖inner ℂ (e i) x‖))

end Resolution

end SymmetryOrder

end
