import Mathlib.Topology.MetricSpace.HausdorffDimension
import Mathlib.Analysis.Calculus.FDeriv.Analytic

/-! The Taylor series along a fixed line. At an isolated zero of
the restriction some directional derivative is a regular equation.
No uniform bound on its order is required. -/
noncomputable section
namespace Unified.Incidence

open Set Filter Topology Metric MeasureTheory Module
open scoped ENNReal ContDiff

variable {P E : Type} [NormedAddCommGroup P] [NormedSpace ℝ P]
  [NormedAddCommGroup E] [NormedSpace ℝ E]

variable {f : E → ℝ} {x : E}

def along (f : E → ℝ) (u : E) (n : ℕ) (x : E) : ℝ :=
  iteratedFDeriv ℝ n f x (fun _ => u)

theorem jet (ha : AnalyticAt ℝ f x) (n : ℕ) :
    AnalyticAt ℝ (iteratedFDeriv ℝ n f) x :=
  (show AnalyticOnNhd ℝ f {x} from fun _ h => (mem_singleton_iff.mp h).symm ▸ ha).iteratedFDeriv
    n x (mem_singleton _)

theorem along_analytic (ha : AnalyticAt ℝ f x) (u : E) (n : ℕ) :
    AnalyticAt ℝ (along f u n) x :=
  ((ContinuousMultilinearMap.apply ℝ (fun _ : Fin n => E) ℝ
    (fun _ => u)).analyticAt _).comp (jet ha n)

theorem along_succ (ha : AnalyticAt ℝ f x) (u : E) (n : ℕ) :
    fderiv ℝ (along f u n) x u = along f u (n+1) x := by
  let e := ContinuousMultilinearMap.apply ℝ (fun _ : Fin n => E) ℝ (fun _ => u)
  have d := (e.hasFDerivAt.comp x (jet ha n).differentiableAt.hasFDerivAt).fderiv
  exact congrArg (fun b : E →L[ℝ] ℝ => b u) d

theorem flat_line (ha : AnalyticAt ℝ f x) (u : E) (h : ∀ n, along f u n x = 0) :
    ∀ᶠ t : ℝ in 𝓝 0, f (x + t • u) = 0 := by
  obtain ⟨p,r,hp⟩ := ha
  have ct : Tendsto (fun t : ℝ => t • u) (𝓝 0) (𝓝 0) := by
    simpa using ((continuous_id.smul continuous_const : Continuous (fun t : ℝ => t • u)).tendsto 0)
  filter_upwards [ct (EMetric.ball_mem_nhds _ hp.r_pos)] with t ht
  have z (n : ℕ) : iteratedFDeriv ℝ n f x (fun _ => t • u) = 0 := by
    rw [(iteratedFDeriv ℝ n f x).map_smul_univ (fun _ => t) (fun _ => u)]
    exact (congrArg (fun b : ℝ => (∏ _ : Fin n, t) • b) (h n)).trans (smul_zero _)
  have s := hp.hasSum_iteratedFDeriv (y := t • u) ht
  simp only [z,smul_zero] at s
  exact s.unique hasSum_zero

theorem regular (ha : AnalyticAt ℝ f x) (hz : f x = 0) {u : E}
    (hi : ∀ᶠ t : ℝ in 𝓝 0, f (x + t • u) = 0 → t = 0) :
    ∃ n, along f u n x = 0 ∧ fderiv ℝ (along f u n) x u ≠ 0 := by
  classical
  have ex : ∃ n, along f u n x ≠ 0 := by
    by_contra! all
    have h := (hi.and (flat_line ha u all)).filter_mono (nhdsWithin_le_nhds (s := ({0} : Set ℝ)ᶜ))
    obtain ⟨t,⟨ht,zt⟩,nt⟩ := (h.and (self_mem_nhdsWithin (s := {0}ᶜ))).exists
    exact nt (ht zt)
  have first := Nat.find_spec ex
  cases e : Nat.find ex with
  | zero =>
    rw [e,along,iteratedFDeriv_zero_apply] at first
    exact (first hz).elim
  | succ k =>
    refine ⟨k,of_not_not (Nat.find_min ex (by omega)),?_⟩
    rw [along_succ ha,← e]
    exact first

end Unified.Incidence
