import Unified.PartialOrbit

/-! A matrix-valued observation of a finite real linear system.
The internal trajectory can be unbounded. -/
noncomputable section
namespace Unified.Realization

open Set Filter Topology Module SymmetryOrderLaw Contact
open scoped Matrix.Norms.Operator

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V] [FiniteDimensional ℝ V]

def run (M : V →ₗ[ℝ] V) (t : ℝ) : V →L[ℝ] V :=
  NormedSpace.exp ℝ (t • M.toContinuousLinearMap)

theorem start (M : V →ₗ[ℝ] V) (v : V) : run M 0 v = v := by
  simp [run]

theorem differential (M : V →ₗ[ℝ] V) (v : V) (t : ℝ) :
    HasDerivAt (fun s => run M s v) (M (run M t v)) t := by
  have h := (hasDerivAt_exp_smul_const' M.toContinuousLinearMap t).clm_apply
    (hasDerivAt_const t v)
  rw [map_zero,add_zero] at h
  exact h

theorem compose (M : V →ₗ[ℝ] V) (s t : ℝ) (v : V) :
    run M (s+t) v = run M s (run M t v) := by
  let g := fun u => run M (u+t) v
  refine congrFun (f := g) (g := fun u => run M u (run M t v)) ?_ s
  apply ODE_solution_unique_univ (v := fun _ => (M : V → V)) (s := fun _ => univ)
    (t₀ := 0) (fun _ => M.toContinuousLinearMap.lipschitz.lipschitzOnWith)
  · exact fun u => ⟨(differential M v (u+t)).comp_add_const u t,mem_univ _⟩
  · exact fun u => ⟨differential M (run M t v) u,mem_univ _⟩
  · simp [g,start]

theorem regular (M : V →ₗ[ℝ] V) (v : V) (t : ℝ) :
    AnalyticAt ℝ (fun s => run M s v) t := by
  have a : AnalyticAt ℝ (fun s : ℝ => s • M.toContinuousLinearMap) t :=
    analyticAt_id.fun_smul analyticAt_const
  exact ((ContinuousLinearMap.apply ℝ V v).analyticAt _).comp
    ((NormedSpace.exp_analytic (𝕂 := ℝ) _).comp a)

variable {I : Type} [Fintype I]

def output (M : V →ₗ[ℝ] V) (v : V) (b : V →ₗ[ℝ] Mat I) (t : ℝ) : Mat I :=
  b (run M t v)

theorem analytic (M : V →ₗ[ℝ] V) (v : V) (b : V →ₗ[ℝ] Mat I) (t : ℝ) :
    AnalyticAt ℝ (output M v b) t :=
  (b.toContinuousLinearMap.analyticAt _).comp (regular M v t)

end Unified.Realization
