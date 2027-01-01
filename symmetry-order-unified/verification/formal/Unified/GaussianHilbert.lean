import Unified.KetSpace

/-! A concrete Hilbert realization of the Gaussian kernel, by a seminorm
completion. Labels are not postulated to be a linearly independent set. -/
noncomputable section
namespace Unified.Coherent
open Slab UniformSpace Set Finsupp
open scoped ComplexInnerProductSpace

universe u v

structure Family {I : Type u} (d : I → ℝ) (H : Type v)
    [NormedAddCommGroup H] [InnerProductSpace ℂ H] where
  ket : Phase I → H
  W : Phase I → H →L[ℂ] H
  overlap : ∀ x y, ⟪ket x,ket y⟫ = kernel d x y
  action : ∀ u x, W u (ket x) = twist u x • ket (u+x)
  metric : ∀ u x y, ⟪W u x,W u y⟫ = ⟪x,y⟫
  total : Dense (↑(Submodule.span ℂ (range ket)) : Set H)

section Extension
variable {V : Type*} [SeminormedAddCommGroup V] [InnerProductSpace ℂ V]

def liftOp (T : V →L[ℂ] V) : Completion V →L[ℂ] Completion V :=
  (Completion.toComplL.comp T).extend Completion.toComplL
    Completion.denseRange_coe (Completion.isUniformInducing_coe V)

theorem lift_coe (T : V →L[ℂ] V) (x : V) :
    liftOp T (x : Completion V) = (T x : Completion V) :=
  ContinuousLinearMap.extend_eq _ _ _ _ x

theorem lift_inner (T : V →L[ℂ] V) (h : ∀ x y, ⟪T x,T y⟫ = ⟪x,y⟫)
    (x y : Completion V) : ⟪liftOp T x,liftOp T y⟫ = ⟪x,y⟫ := by
  refine Completion.induction_on₂ x y (isClosed_eq (by fun_prop) (by fun_prop)) ?_
  intro p q
  rw [lift_coe,lift_coe,Completion.inner_coe,Completion.inner_coe,h]

end Extension

theorem construct {I : Type u} (d : I → ℝ) (hd : ∀ i, 0 < d i) :
    ∃ (H : Type u) (_ : NormedAddCommGroup H) (_ : InnerProductSpace ℂ H),
      CompleteSpace H ∧ Nonempty (Family d H) := by
  letI h : PreInnerProductSpace.Core ℂ (Formal I) := core d hd
  letI : SeminormedAddCommGroup (Formal I) :=
    InnerProductSpace.Core.toSeminormedAddCommGroup (𝕜 := ℂ)
  letI : NormedSpace ℂ (Formal I) := InnerProductSpace.Core.toNormedSpace
  letI : InnerProductSpace ℂ (Formal I) := {
    h with
    norm_sq_eq_re_inner := fun x => Real.sq_sqrt (h.re_inner_nonneg x)
  }
  let H := Completion (Formal I)
  let ket := fun x : Phase I => (↑(single x (1:ℂ)) : H)
  have norm (u : Phase I) (p : Formal I) : ‖shift u p‖ = ‖p‖ := by
    change Real.sqrt (pair d (shift u p) (shift u p)).re = Real.sqrt (pair d p p).re
    rw [isometry]
  let T : Phase I → Formal I →L[ℂ] Formal I :=
    fun u => (shift u).mkContinuous 1 (fun p => by rw [norm,one_mul])
  refine ⟨H,inferInstance,inferInstance,inferInstance,⟨ket,fun u => liftOp (T u),?_,?_,?_,?_⟩⟩
  · intro x y
    rw [show ⟪ket x,ket y⟫ = pair d (single x 1) (single y 1) from
      Completion.inner_coe _ _,ket_pair]
    simp
  · intro u x
    rw [show liftOp (T u) (ket x) = ((shift u (single x 1)) : H) from lift_coe (T u) _,
      shift_single,one_mul]
    change _ = twist u x • (↑(single (u+x) (1:ℂ)) : H)
    rw [← Completion.coe_smul,smul_single,smul_eq_mul,mul_one]
  · exact fun u => lift_inner (T u) (isometry d u)
  · let B := Submodule.span ℂ (range ket)
    have sub : range ((↑) : Formal I → H) ⊆ (B : Set H) := by
      rintro _ ⟨p,rfl⟩
      induction p using Finsupp.induction_linear with
      | zero =>
        rw [Completion.coe_zero]
        exact B.zero_mem
      | add p q a b =>
        rw [Completion.coe_add]
        exact B.add_mem a b
      | single x c =>
        have m : ket x ∈ B := Submodule.subset_span (mem_range_self _)
        have mc := B.smul_mem c m
        change c • (↑(single x (1:ℂ)) : H) ∈ B at mc
        rw [← Completion.coe_smul,smul_single,smul_eq_mul,mul_one] at mc
        exact mc
    exact Completion.denseRange_coe.mono sub

end Unified.Coherent
