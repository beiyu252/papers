import SymmetryOrder.Quantum.DensityTheorem

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Density.HS

/-!
# The operator represented by square-summable columns

We use the full Hilbert space of columns, even when the measurement
basis is uncountable. Every column family gives a bounded operator
with exactly those columns. No spectral assumption is needed here.
-/

open Levels.State Excitation
variable {J H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    (b : HilbertBasis J ℂ H) (X : Columns J H)

omit [CompleteSpace H] [InnerProductSpace ℂ H] in
lemma squares : HasSum (fun j => ‖X j‖^2) (‖X‖^2) := by
  simpa using lp.hasSum_norm (by norm_num : 0 < (2:ℝ≥0∞).toReal) X

def magnitudes : Columns J ℂ :=
  ⟨fun j => (‖X j‖:ℂ), by
    change Memℓp (fun j => (‖X j‖:ℂ)) 2
    rw [memℓp_gen_iff (by norm_num)]
    simpa using (squares X).summable⟩

omit [CompleteSpace H] [InnerProductSpace ℂ H] in
lemma lengths (j : J) : ‖magnitudes X j‖ = ‖X j‖ := by
  change ‖(‖X j‖:ℂ)‖ = _
  simp

omit [CompleteSpace H] [InnerProductSpace ℂ H] in
lemma same_norm : ‖magnitudes X‖ = ‖X‖ := by
  apply (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp
  have hh := squares (magnitudes X)
  simp_rw [lengths] at hh
  exact hh.unique (squares X)

omit [CompleteSpace H] in
lemma product (v : H) :
    (Summable fun i => ‖b.repr v i • X i‖) ∧
    (∑' i, ‖b.repr v i • X i‖) ≤ ‖X‖ * ‖v‖ := by
  have hh := lp.tsum_mul_le_mul_norm
    (by simpa using Real.HolderConjugate.two_two :
      (2:ℝ≥0∞).toReal.HolderConjugate (2:ℝ≥0∞).toReal) (b.repr v) (magnitudes X)
  simp_rw [norm_smul]
  rw [mul_comm ‖X‖]
  simpa only [lengths,same_norm,b.repr.norm_map] using hh

def action : H →ₗ[ℂ] H where
  toFun v := ∑' i, b.repr v i • X i
  map_add' := by
    intro v w
    simp only [map_add,lp.coeFn_add,Pi.add_apply,add_smul]
    exact ((product b X v).1.of_norm.tsum_add (product b X w).1.of_norm)
  map_smul' := by
    intro a v
    simp only [map_smul,lp.coeFn_smul,Pi.smul_apply,smul_eq_mul,RingHom.id_apply,
      MulAction.mul_smul]
    exact (product b X v).1.of_norm.tsum_const_smul a

def operator : H →L[ℂ] H :=
  (action b X).mkContinuous ‖X‖ fun v =>
    (norm_tsum_le_tsum_norm (product b X v).1).trans (product b X v).2

lemma series (v : H) : HasSum (fun i => b.repr v i • X i) (operator b X v) :=
  (product b X v).1.of_norm.hasSum

theorem column (j : J) : operator b X (b j) = X j := by
  have hh := (series b X (b j)).unique (hasSum_single j
    (fun i hi => by rw [b.repr_apply_apply,b.orthonormal.inner_eq_zero hi,zero_smul]))
  simpa [b.repr_apply_apply,inner_self_eq_norm_sq_to_K,b.orthonormal.norm_eq_one] using hh

theorem operator_add (Y : Columns J H) :
    operator b (X + Y) = operator b X + operator b Y := by
  apply determine b
  intro i
  rw [ContinuousLinearMap.add_apply,column,column,column]
  rfl

theorem operator_smul (z : ℂ) :
    operator b (z • X) = z • operator b X := by
  apply determine b
  intro i
  rw [ContinuousLinearMap.smul_apply,column,column]
  rfl

theorem signal (d : Coordinates H) {c : ℝ} (hc : 0 ≤ c) :
    operator b (d.columnSignal b hc) = d.Y c := by
  apply determine b
  intro j
  rw [column]
  rfl

end Density.HS

end SymmetryOrder

end
