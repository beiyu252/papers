import Unified.AnalyticResidual
import Unified.IsolatedDimension
import Unified.PartialOrbit

/-! One real-linear generator, one initial matrix and one common
level. The times and the spectral witnesses are vertical variables. -/
noncomputable section
namespace Unified.Incidence

open Set Filter Topology Metric MeasureTheory Module
open scoped ENNReal ContDiff

variable {P E : Type} [NormedAddCommGroup P] [NormedSpace ℝ P]
  [NormedAddCommGroup E] [NormedSpace ℝ E]

open Matrix SymmetryOrderLaw Contact
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]

variable {J : Type} [Fintype J]

theorem first {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]
    {q : P → E × F} {z : P} (h : AnalyticAt ℝ q z) :
    AnalyticAt ℝ (fun y => (q y).1) z :=
  ((ContinuousLinearMap.fst ℝ E F).analyticAt _).comp h

theorem second {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]
    {q : P → E × F} {z : P} (h : AnalyticAt ℝ q z) :
    AnalyticAt ℝ (fun y => (q y).2) z :=
  ((ContinuousLinearMap.snd ℝ E F).analyticAt _).comp h

theorem at_index {q : P → J → E} {z : P} (h : AnalyticAt ℝ q z) (j : J) :
    AnalyticAt ℝ (fun y => q y j) z :=
  ((ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : J => E) j).analyticAt _).comp h

abbrev Model (I : Type) [Fintype I] :=
  (Mat I →L[ℝ] Mat I) × Mat I × ℝ

abbrev Observation (I : Type) := ℝ × (I → ℝ) × (I → ℝ)

abbrev Data (I J : Type) := J → Observation I

abbrev Joint (I J : Type) [Fintype I] := Model I × Data I J

def curve (p : Model I) (t : ℝ) := NormedSpace.exp ℝ (t • p.1) p.2.1

omit [DecidableEq I] in
theorem determined (p : Model I) :
    curve p = fun t => linearFlow p.1.toLinearMap t p.2.1 := by
  have e : LinearMap.toContinuousLinearMap p.1.toLinearMap = p.1 := by ext; rfl
  unfold curve linearFlow
  rw [e]

theorem ode (p : Model I) : Follows p.1.toLinearMap (curve p) := by
  rw [determined]
  exact linearFlow_follows _

omit [DecidableEq I] in
theorem analytic_curve {q : P → Model I} {u : P → ℝ} {z : P}
    (hq : AnalyticAt ℝ q z) (hu : AnalyticAt ℝ u z) :
    AnalyticAt ℝ (fun a => curve (q a) (u a)) z := by
  have hl := first hq
  have hx := first (second hq)
  have he := (NormedSpace.exp_analytic (𝕂 := ℝ) _).comp (hu.fun_smul hl)
  exact (he.contDiffAt.clm_apply hx.contDiffAt).analyticAt

def equation (z : Joint I J) := combine fun j : J =>
  residual (curve z.1 (z.2 j).1) z.1.2.2 (z.2 j).2.1 (z.2 j).2.2

theorem analytic_equation (z : Joint I J) : AnalyticAt ℝ equation z := by
  have idz : AnalyticAt ℝ (fun y : Joint I J => y) z := analyticAt_id
  have hp := first idz
  have hc := second (second hp)
  unfold equation
  apply combine_analytic
  intro j
  have hr := at_index (second idz) j
  have hb := second hr
  exact analytic_residual (analytic_curve hp (first hr)) hc
    (at_index (first hb)) (at_index (second hb))

end Unified.Incidence
