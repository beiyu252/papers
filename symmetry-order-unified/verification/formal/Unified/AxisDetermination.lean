import Unified.ResolventTests
import Mathlib.Topology.ContinuousMap.StoneWeierstrass
import Mathlib.MeasureTheory.Measure.HasOuterApproxClosed

/-! Determination of a finite measure by powers of any continuous
injective real coordinate on the compact axis. -/
noncomputable section
namespace Unified.Pencil
open MeasureTheory Set

def average (μ : Measure Axis) [IsFiniteMeasure μ] : C(Axis,ℝ) →L[ℝ] ℝ :=
  let L : C(Axis,ℝ) →ₗ[ℝ] ℝ := {
    toFun := fun f => ∫ s, f s ∂μ
    map_add' := fun f g => integral_add (finite_axis f.continuous) (finite_axis g.continuous)
    map_smul' := fun r f => integral_const_mul r (fun s => f s)
  }
  L.mkContinuous (μ.real univ) (fun f => by
    rw [mul_comm]
    exact norm_integral_le_of_norm_le_const (ae_of_all μ (fun s => f.norm_coe_le_norm s)))

variable {μ ν : Measure Axis} [IsFiniteMeasure μ] [IsFiniteMeasure ν]

theorem polynomial_equal (y : C(Axis,ℝ))
    (h : ∀ n : ℕ, (∫ s, (y s)^n ∂μ) = ∫ s, (y s)^n ∂ν)
    (g : C(Axis,ℝ)) (hg : g ∈ Algebra.adjoin ℝ ({y} : Set C(Axis,ℝ))) :
    average μ g = average ν g := by
  rw [Algebra.adjoin_singleton_eq_range_aeval] at hg
  obtain ⟨p,rfl⟩ := hg
  change average μ (Polynomial.aeval y p) = average ν (Polynomial.aeval y p)
  induction p using Polynomial.induction_on' with
  | add p q a b => rw [map_add,map_add,map_add,a,b]
  | monomial n a =>
    rw [Polynomial.aeval_monomial,← Algebra.smul_def,map_smul,map_smul]
    congr 1
    change (∫ s, (y^n) s ∂μ) = ∫ s, (y^n) s ∂ν
    simp only [ContinuousMap.pow_apply,h]

theorem determined (y : C(Axis,ℝ)) (inj : Function.Injective y)
    (h : ∀ n : ℕ, (∫ s, (y s)^n ∂μ) = ∫ s, (y s)^n ∂ν) : μ = ν := by
  let B := Algebra.adjoin ℝ ({y} : Set C(Axis,ℝ))
  have sep : B.SeparatesPoints := by
    intro a b hab
    exact ⟨y,⟨y,Algebra.subset_adjoin (mem_singleton _),rfl⟩,fun he => hab (inj he)⟩
  have sub : closure (B : Set C(Axis,ℝ)) ⊆ {f | average μ f = average ν f} :=
    closure_minimal (fun f hf => polynomial_equal y h f hf)
      (isClosed_eq (average μ).continuous (average ν).continuous)
  apply ext_of_forall_integral_eq_of_IsFiniteMeasure
  intro f
  exact sub (ContinuousMap.continuousMap_mem_subalgebra_closure_of_separatesPoints B sep
    f.toContinuousMap)

end Unified.Pencil
