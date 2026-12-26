import SymmetryOrder.Quantum.ColumnOperator

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Density.HS

/-!
# Conjugation is an isometry on the entire Hilbert–Schmidt space

A double sum of nonnegative scalars transfers square summability from
the columns of an operator to those of its adjoint, then to the columns
after a change of basis.
-/

open Levels.State Excitation
variable {J H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    (b : HilbertBasis J ℂ H) (X : Columns J H)

omit [CompleteSpace H] in
lemma interchange {x y : J → H} {M : ℝ}
    (h : ∀ i j, inner ℂ (x i) (b j) = inner ℂ (b i) (y j))
    (hx : HasSum (fun i => ‖x i‖^2) M) : HasSum (fun j => ‖y j‖^2) M := by
  let f := fun i j => ‖inner ℂ (x i) (b j)‖^2
  have row (i : J) : HasSum (f i) (‖x i‖^2) := parseval _ b
  have col (j : J) : HasSum (fun i => f i j) (‖y j‖^2) := by
    apply (parseval (y j) b).congr_fun
    intro i
    rw [norm_inner_symm]
    simp only [f,h]
  have ht : Summable (Function.uncurry f) := by
    apply (summable_prod_of_nonneg (f := Function.uncurry f) (fun _ => sq_nonneg _)).mpr
    refine ⟨fun i => (row i).summable,?_⟩
    change Summable fun i => ∑' j, f i j
    simp_rw [fun i => (row i).tsum_eq]
    exact hx.summable
  have hs : HasSum (fun j => ∑' i, f i j) M := by
    apply ht.prod_symm.prod.hasSum_iff.mpr
    change ∑' j, ∑' i, f i j = M
    rw [ht.tsum_comm]
    simp_rw [fun i => (row i).tsum_eq]
    exact hx.tsum_eq
  simpa only [fun j => (col j).tsum_eq] using hs

theorem adjoint_sum :
    HasSum (fun j => ‖ContinuousLinearMap.adjoint (operator b X) (b j)‖^2) (‖X‖^2) := by
  refine interchange b (x := X) ?_ (squares X)
  intro i j
  rw [ContinuousLinearMap.adjoint_inner_right,column]

variable (U : H ≃ₗᵢ[ℂ] H)

theorem basis_change :
    HasSum (fun i => ‖U (operator b X (U.symm (b i)))‖^2) (‖X‖^2) := by
  simp_rw [U.norm_map]
  apply interchange b (x := fun j => U (ContinuousLinearMap.adjoint (operator b X) (b j)))
  · intro i j
    rw [U.inner_map_eq_flip,ContinuousLinearMap.adjoint_inner_left]
  · simp_rw [U.norm_map]
    exact adjoint_sum b X

def conjugate (U : H ≃ₗᵢ[ℂ] H) (X : Columns J H) : Columns J H :=
  ⟨fun i => U (operator b X (U.symm (b i))), by
    change Memℓp (fun i => U (operator b X (U.symm (b i)))) 2
    rw [memℓp_gen_iff (by norm_num)]
    simpa using (basis_change b X U).summable⟩

def V (U : H ≃ₗᵢ[ℂ] H) : Columns J H →ₗᵢ[ℂ] Columns J H where
  toFun := conjugate b U
  map_add' := by
    intro Y Z
    apply lp.ext
    funext j
    simp only [lp.coeFn_add,Pi.add_apply,conjugate,operator_add,
      ContinuousLinearMap.add_apply,map_add]
  map_smul' := by
    intro z Y
    apply lp.ext
    funext j
    simp only [lp.coeFn_smul,Pi.smul_apply,conjugate,operator_smul,
      ContinuousLinearMap.smul_apply,map_smul,RingHom.id_apply]
  norm_map' Y := by
    apply (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp
    exact (squares (conjugate b U Y)).unique (basis_change b Y U)

theorem conjugation (v : H) : operator b (V b U X) v = U (operator b X (U.symm v)) := by
  let S := (U.toContinuousLinearEquiv.toContinuousLinearMap).comp
    ((operator b X).comp U.symm.toContinuousLinearEquiv.toContinuousLinearMap)
  have he : operator b (V b U X) = S := by
    apply determine b
    intro i
    rw [column]
    rfl
  rw [he]
  rfl

theorem rotate_Y (d : Coordinates H) {c : ℝ} (hc : 0 ≤ c) :
    V b U (d.columnSignal b hc) = (d.rotate U).columnSignal b hc := by
  apply lp.ext
  funext i
  change U (operator b (d.columnSignal b hc) (U.symm (b i))) = (d.rotate U).Y c (b i)
  rw [signal,← (d.covariance hc U (U.symm (b i))).2,U.apply_symm_apply]

end Density.HS

end SymmetryOrder

end
