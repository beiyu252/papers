import SymmetryOrder.Quantum.Resolution

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Resolution

/-! # Basis-independent trace and Hilbert–Schmidt norm -/

open Excitation

variable {H ι J : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
  {e : ι → H} (he : Orthonormal ℂ e) {a : ι → ℝ} (b : HilbertBasis J ℂ H)

include he

theorem trace (ha : Summable a) (hn : ∀ i, 0 ≤ a i) :
    HasSum (fun j => inner ℂ (b j) (op e a (b j))) ((∑' i, a i) : ℝ) := by
  let f := fun (i : ι) (j : J) => a i*‖inner ℂ (e i) (b j)‖^2
  have hs (i : ι) : HasSum (f i) (a i) := by
    simpa [he.norm_eq_one] using (parseval (e i) b).mul_left (a i)
  have ht : Summable (Function.uncurry f) := by
    apply (summable_prod_of_nonneg (f := Function.uncurry f)
      (fun ij => mul_nonneg (hn ij.1) (sq_nonneg _))).mpr
    refine ⟨fun i => (hs i).summable,?_⟩
    change Summable fun i => ∑' j, f i j
    simp_rw [fun i => (hs i).tsum_eq]
    exact ha
  have hu : HasSum (fun j => ∑' i, f i j) (∑' i, a i) := by
    apply ht.prod_symm.prod.hasSum_iff.mpr
    change (∑' j, ∑' i, f i j) = _
    rw [ht.tsum_comm]
    simp_rw [fun i => (hs i).tsum_eq]
  apply (Complex.hasSum_ofReal.mpr hu).congr_fun
  intro j
  rw [Complex.ofReal_tsum]
  exact (diagonal he ha (b j)).tsum_eq.symm

theorem hs_squared (ha : Summable a) (hn : ∀ i, 0 ≤ a i)
    (hsq : Summable fun i => a i^2) :
    HasSum (fun j => ‖op e a (b j)‖^2) (∑' i, a i^2) := by
  have hmul : op e a * op e a = op e (fun i => a i^2) := by
    simp only [sq] at hsq ⊢
    exact multiply he ha ha hsq
  apply Complex.hasSum_ofReal.mp
  apply (trace he b hsq (fun i => sq_nonneg (a i))).congr_fun
  intro j
  rw [← hmul,ContinuousLinearMap.mul_apply,← ContinuousLinearMap.adjoint_inner_left,
    (positive he ha hn).isSelfAdjoint.adjoint_eq,inner_self_eq_norm_sq_to_K,Complex.ofReal_pow]
  rfl

theorem transport (ha : Summable a) (U : H ≃ₗᵢ[ℂ] H) (x : H) :
    op (U ∘ e) a (U x) = U (op e a x) := by
  have h := (action he ha x).map U U.continuous
  have h' := action (he.comp_linearIsometry U.toLinearIsometry) ha (U x)
  simp only [Function.comp_def, map_smul] at h
  simp only [Function.comp_def,LinearIsometryEquiv.coe_toLinearIsometry,
    U.inner_map_map] at h'
  exact h'.unique h

end Resolution

end SymmetryOrder

end
