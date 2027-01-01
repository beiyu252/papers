import Unified.FiniteLifetime

/-! Finite translation rank of finite sums of sine and cosine
terms with matrix coefficients. -/
noncomputable section
namespace Unified.ShortExamples

open Set Filter Topology Matrix SymmetryOrderLaw Contact Window Realization
open scoped Matrix.Norms.Operator ComplexOrder

variable {I : Type} [Fintype I] {A B : ℝ → Mat I}

def Small (A : ℝ → Mat I) : Prop :=
  Continuous A ∧ ∀ U H, FiniteDimensional ℝ (translates A U H)

theorem Small.add (a : Small A) (b : Small B) : Small (fun t => A t + B t) := by
  refine ⟨a.1.add b.1,fun U H => ?_⟩
  haveI := a.2 U H
  haveI := b.2 U H
  have sub : translates (fun t => A t + B t) U H ≤ translates A U H ⊔ translates B U H := by
    apply Submodule.span_le.mpr
    rintro _ ⟨h,hh,rfl⟩
    exact Submodule.mem_sup.mpr ⟨_,Submodule.subset_span ⟨h,hh,rfl⟩,
      _,Submodule.subset_span ⟨h,hh,rfl⟩,rfl⟩
  exact Submodule.finiteDimensional_of_le sub

theorem Small.local_rank (a : Small A) : LocalRank A univ := by
  refine ⟨a.1.continuousOn,?_⟩
  rw [interior_univ]
  exact fun t _ => ⟨t-1,t+1,-1,1,⟨by linarith,by linarith⟩,⟨by norm_num,by norm_num⟩,
    fun _ _ _ _ => mem_univ _,a.2 _ _⟩

def wave (k : ℝ) (X Y : Mat I) (t : ℝ) :=
  Real.sin (k*t) • X + Real.cos (k*t) • Y

theorem small_wave (k : ℝ) (X Y : Mat I) : Small (wave k X Y) := by
  refine ⟨by unfold wave; fun_prop,fun U H => ?_⟩
  let f : U → Mat I := fun t => wave k X Y t
  let g : U → Mat I := fun t => wave k (-Y) X t
  let S := Submodule.span ℝ ({f,g} : Set (U → Mat I))
  haveI : FiniteDimensional ℝ S := FiniteDimensional.span_of_finite ℝ
    ((Set.finite_singleton g).insert f)
  have ff : f ∈ S := Submodule.subset_span (by simp)
  have gg : g ∈ S := Submodule.subset_span (by simp)
  apply Submodule.finiteDimensional_of_le (S₂ := S)
  apply Submodule.span_le.mpr
  rintro _ ⟨h,hh,rfl⟩
  have e : sectionAt (wave k X Y) U h = Real.cos (k*h) • f + Real.sin (k*h) • g := by
    funext t
    simp only [sectionAt,wave,mul_add,Real.sin_add,Real.cos_add,Pi.add_apply,Pi.smul_apply,f,g]
    module
  rw [e]
  exact S.add_mem (S.smul_mem _ ff) (S.smul_mem _ gg)

end Unified.ShortExamples
