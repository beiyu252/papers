import Mathlib.Analysis.InnerProductSpace.Spectrum
import Mathlib.Analysis.InnerProductSpace.Dual
import Mathlib.LinearAlgebra.Projection

/-! Simultaneous coordinates for two nonnegative symmetric forms.
The sum supplies an inner product after removing the common kernel. -/
noncomputable section
namespace Unified.Pencil
open Set InnerProductSpace
open scoped RealInnerProductSpace

abbrev Axis := Icc (0:ℝ) 1

structure Forms (V : Type*) [AddCommGroup V] [Module ℝ V] where
  P : V →ₗ[ℝ] V →ₗ[ℝ] ℝ
  Q : V →ₗ[ℝ] V →ₗ[ℝ] ℝ
  ps : ∀ x y, P x y = P y x
  qs : ∀ x y, Q x y = Q y x
  pn : ∀ x, 0 ≤ P x x
  qn : ∀ x, 0 ≤ Q x x

variable {V : Type*} [AddCommGroup V] [Module ℝ V]

structure Diagonal (B : Forms V) where
  n : ℕ
  s : Fin n → Axis
  r : V →ₗ[ℝ] Fin n → ℝ
  onto : Function.Surjective r
  first : ∀ x, B.P x x = ∑ i, (r x i)^2 * (s i : ℝ)
  second : ∀ x, B.Q x x = ∑ i, (r x i)^2 * (1 - (s i : ℝ))

section Hilbert
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
  [FiniteDimensional ℝ H] (B : Forms H)

theorem represent : ∃ T : H →ₗ[ℝ] H, T.IsSymmetric ∧ ∀ x y, ⟪T x,y⟫ = B.P x y := by
  let f (x : H) := (toDual ℝ H).symm (LinearMap.toContinuousLinearMap (B.P x))
  have hf (x y : H) : ⟪f x,y⟫ = B.P x y := toDual_symm_apply
  let T : H →ₗ[ℝ] H := {
    toFun := f
    map_add' x y := by
      apply ext_inner_right ℝ
      intro z
      rw [inner_add_left,hf,hf,hf,map_add,LinearMap.add_apply]
    map_smul' a x := by
      apply ext_inner_right ℝ
      intro z
      simp only [hf,real_inner_smul_left,map_smul,LinearMap.smul_apply,smul_eq_mul,
        RingHom.id_apply]
  }
  refine ⟨T,fun x y => ?_,hf⟩
  change ⟪f x,y⟫ = ⟪x,f y⟫
  rw [real_inner_comm (f y),hf,hf,B.ps]

theorem normalized_model (h : ∀ x, B.P x x + B.Q x x = ⟪x,x⟫) :
    Nonempty (Diagonal B) := by
  obtain ⟨T,sym,rep⟩ := represent B
  let n := Module.finrank ℝ H
  let b := sym.eigenvectorBasis (rfl : Module.finrank ℝ H = n)
  let v := sym.eigenvalues (rfl : Module.finrank ℝ H = n)
  have ev (i : Fin n) : T (b i) = v i • b i := sym.apply_eigenvectorBasis rfl i
  have unit (i : Fin n) : ⟪b i,b i⟫ = 1 := by
    rw [real_inner_self_eq_norm_sq,b.orthonormal.1 i,one_pow]
  have bound (i : Fin n) : v i ∈ Icc (0:ℝ) 1 := by
    have e := rep (b i) (b i)
    rw [ev,real_inner_smul_left,unit,mul_one] at e
    rw [e]
    exact ⟨B.pn _,by linarith [h (b i),unit i,B.qn (b i)]⟩
  let r : H ≃ₗ[ℝ] (Fin n → ℝ) :=
    b.repr.toLinearEquiv.trans (EuclideanSpace.equiv _ _).toLinearEquiv
  have ri (x : H) (i : Fin n) : r x i = ⟪b i,x⟫ := b.repr_apply_apply x i
  have first (x : H) : B.P x x = ∑ i, (r x i)^2 * v i := by
    rw [← rep,← b.sum_inner_mul_inner]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [sym x (b i),ev,real_inner_smul_right,ri,real_inner_comm (b i) x]
    ring
  refine ⟨n,fun i => ⟨v i,bound i⟩,r.toLinearMap,r.surjective,first,fun x => ?_⟩
  change B.Q x x = ∑ i, (r x i)^2 * (1 - v i)
  simp only [mul_sub,mul_one,Finset.sum_sub_distrib,← first]
  have total : (∑ i, (r x i)^2) = ⟪x,x⟫ := by
    rw [← b.sum_inner_mul_inner]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [ri,sq,real_inner_comm x (b i)]
  rw [total,← h]
  ring

end Hilbert

end Unified.Pencil
