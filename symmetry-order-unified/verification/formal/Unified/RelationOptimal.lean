import Unified.ShortRelations
import Unified.FlatCurve
import Unified.TraceEmbedding
import Mathlib.LinearAlgebra.Vandermonde

/-! On the moment curve any r distinct values are independent
in dimension r. Thus even exact tests with fewer points cannot
determine whether there is a common linear generator. -/
noncomputable section
namespace Unified.Relations

open Set Module SymmetryOrderLaw Window Matrix Incidence
open scoped Matrix.Norms.Operator ComplexOrder

variable {I : Type} [Fintype I] [DecidableEq I] {n : ℕ}

theorem moment_independent {T : Type} {u : T → ℝ} (hu : Function.Injective u) (n : ℕ) :
    IndependentUpTo (n+1) (curve n ∘ u) := by
  classical
  intro K _ le s hs
  rw [Fintype.linearIndependent_iff]
  intro g h i
  let e := (Fintype.equivFin K).symm
  let z (i : Fin (Fintype.card K)) := clock (u (s (e i)))
  have inj : Function.Injective z := clock_inj.comp (hu.comp (hs.comp e.injective))
  have zero : (fun i => g (e i)) = 0 := by
    apply Matrix.eq_zero_of_forall_pow_sum_mul_pow_eq_zero inj
    intro j
    let k : Fin (n+1) := ⟨j.val,lt_of_lt_of_le j.isLt le⟩
    have hk := congrFun h k
    simp only [Finset.sum_apply,Pi.smul_apply,Pi.zero_apply,Function.comp_apply,
      curve,smul_eq_mul,k] at hk
    exact (e.sum_comp (fun a => g a * clock (u (s a)) ^ j.val)).trans hk
  simpa using congrFun zero (e.symm i)

theorem sharp (I : Type) [Fintype I] [DecidableEq I] [Nonempty I] (d : 2 ≤ Fintype.card I) :
    ∃ A : ℝ → Mat I, (∀ t, AnalyticAt ℝ A t) ∧ (∀ t ∈ segment, State (A t) ∧ (A t).PosDef) ∧
      Check A segment (Fintype.card I ^ 2 - 1) ∧ ¬ ∃ L, Solves L A segment := by
  obtain ⟨D,h,p⟩ := cube_image I
  have dim : lengthN I + 1 = Fintype.card I ^ 2 := tangent_dimension
  have q : 0 < lengthN I := by nlinarith
  refine ⟨_,fun t => (D.toContinuousLinearMap.analyticAt _).comp (curve_analytic _ t),
    fun t ht => p _ ?_ ?_,?_,impossible h q⟩
  · simp [curve]
  · intro i
    exact ⟨pow_nonneg (clock_mem ht).1 _,pow_le_one₀ (clock_mem ht).1 (clock_mem ht).2⟩
  · rw [← dim,Nat.add_sub_cancel]
    have e := moment_independent (T := interior segment) Subtype.val_injective (lengthN I)
    exact automatic (under_linear e h) _

theorem sharp_general (I : Type) [Fintype I] [DecidableEq I] [Nonempty I] :
    ∃ A : ℝ → Mat I, (∀ t, AnalyticAt ℝ A t) ∧
      Check A segment (2 * Fintype.card I ^ 2 - 1) ∧ ¬ ∃ L, Solves L A segment := by
  let n := 2 * Fintype.card I ^ 2 - 1
  have h : 0 < Fintype.card I := Fintype.card_pos
  have w : 1 < 2 * Fintype.card I ^ 2 := by nlinarith
  have d : n+1 = finrank ℝ (Mat I) := by
    unfold Mat
    rw [finrank_matrix,Complex.finrank_real_complex]
    have hn : n + 1 = 2 * Fintype.card I ^ 2 := by unfold n;omega
    rw [hn]
    ring
  let b : Coeff (n+1) ≃ₗ[ℝ] Mat I :=
    LinearEquiv.ofFinrankEq _ _ ((finrank_fin_fun ℝ).trans d)
  let D := b.toLinearMap
  have hi : Function.Injective D := b.injective
  have e := moment_independent (T := interior segment) Subtype.val_injective n
  exact ⟨D ∘ curve n,fun t => (D.toContinuousLinearMap.analyticAt _).comp (curve_analytic n t),
    automatic (under_linear e hi) _,impossible hi (by unfold n;omega)⟩

end Unified.Relations
