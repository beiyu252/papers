import Unified.BoundedChain
import SymmetryOrderLaw.Histories

/-!
Complex-valued real-linear observations on the given orbit. Their image
is a finite-dimensional complex vector space of bounded analytic functions.
Differentiation preserves it without any complex-linearity hypothesis on L.
-/
noncomputable section
namespace Unified.Observations

open SymmetryOrderLaw BoundedChain
open scoped Matrix.Norms.Operator

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V] [FiniteDimensional ℝ V]

def observe (ρ : ℝ → V) : (V →ₗ[ℝ] ℂ) →ₗ[ℂ] (ℝ → ℂ) where
  toFun b t := b (ρ t)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

abbrev Space (ρ : ℝ → V) := LinearMap.range (observe ρ)

theorem finite (ρ : ℝ → V) : FiniteDimensional ℂ (Space ρ) := by
  letI : FiniteDimensional ℂ (V →ₗ[ℝ] ℂ) := FiniteDimensional.right ℝ ℂ _
  exact (observe ρ).finiteDimensional_range

variable {L : V →ₗ[ℝ] V} {ρ : ℝ → V}

theorem invariant (ode : ∀ t, HasDerivAt ρ (L (ρ t)) t) (f : Space ρ) :
    ∃ g : Space ρ, ∀ t, HasDerivAt f.val (g.val t) t := by
  obtain ⟨b,hb⟩ := f.2
  refine ⟨⟨observe ρ (b.comp L),b.comp L,rfl⟩,fun t => ?_⟩
  rw [← hb]
  exact b.toContinuousLinearMap.hasFDerivAt.comp_hasDerivAt t (ode t)

theorem time_operator (ode : ∀ t, HasDerivAt ρ (L (ρ t)) t) :
    ∃ T : Module.End ℂ (Space ρ), ∀ (f : Space ρ) t, HasDerivAt f.val ((T f).val t) t := by
  choose g hg using invariant ode
  exact ⟨{ toFun := g
           map_add' := fun f h => Subtype.ext (funext fun t =>
             (hg (f+h) t).unique ((hg f t).add (hg h t)))
           map_smul' := fun c f => Subtype.ext (funext fun t =>
             (hg (c • f) t).unique ((hg f t).const_smul c)) }, hg⟩

theorem analytic_observation (hr : ∀ t, AnalyticAt ℝ ρ t) (f : Space ρ) (t : ℝ) :
    AnalyticAt ℝ f.val t := by
  obtain ⟨b,hb⟩ := f.2
  rw [← hb]
  exact (b.toContinuousLinearMap.analyticAt _).comp (hr t)

theorem bounded {K : Set V} (hk : IsCompact K) (hv : ∀ t, ρ t ∈ K)
    (f : Space ρ) : Bounded f.val := by
  obtain ⟨b,hb⟩ := f.2
  obtain ⟨B,hB⟩ := hk.exists_bound_of_continuousOn b.toContinuousLinearMap.continuous.continuousOn
  rw [← hb]
  exact ⟨B,fun t => hB _ (hv t)⟩

variable {I : Type} [Fintype I] [DecidableEq I] {M : Mat I →ₗ[ℝ] Mat I} {A : ℝ → Mat I}

theorem orbit_analytic (ode : Follows M A) (t : ℝ) : AnalyticAt ℝ A t := by
  have a : AnalyticAt ℝ (fun r : ℝ => r • M.toContinuousLinearMap) t :=
    analyticAt_id.fun_smul analyticAt_const
  have e := (NormedSpace.exp_analytic (𝕂 := ℝ) _).comp a
  rw [solution_eq_linearFlow ode]
  exact ((ContinuousLinearMap.apply ℝ (Mat I) (A 0)).analyticAt _).comp e

end Unified.Observations
