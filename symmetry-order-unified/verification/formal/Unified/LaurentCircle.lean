import Unified.MatrixPhases
import Unified.TimeContinuation
import Unified.ProductParameter

/-!
Every translated integer circle has Laurent polynomial entries. The
germs therefore lie in a single simple extension. This is the only
field of parameters used by the logarithmic continuation proof.
-/
noncomputable section
namespace Unified.Phases

open Germs Finset SymmetryOrderLaw IntermediateField Observations
open scoped Matrix.Norms.Operator

variable {I J : Type} [Fintype J]

def arc (B : J → Mat I) (z : J → ℂ) (k : J → ℤ) (s : ℝ) :=
  evaluate B (z * direction k s)

theorem arc_analytic [Fintype I] [DecidableEq I]
    (B : J → Mat I) (z : J → ℂ) (k : J → ℤ) (a : ℝ) :
    AnalyticAt ℝ (arc B z k) a := by
  apply univ.analyticAt_fun_sum
  intro j _
  have h : AnalyticAt ℝ (fun s : ℝ => direction k s j) a :=
    (angle_analytic _).comp ((analyticAt_const (v := (k j : ℝ))).fun_mul analyticAt_id)
  exact ((analyticAt_const (v := z j)).fun_mul h).fun_smul analyticAt_const

theorem arc_field [Fintype I] [DecidableEq I] (B : J → Mat I) (z : J → ℂ) (k : J → ℤ)
    {a : ℝ} (ha : AnalyticAt ℝ (arc B z k) a) (i l : I) :
    analytic (entry ha i l) ∈ ℂ⟮analytic (angle_analytic a)⟯ := by
  let u := analytic (angle_analytic a)
  let F := ℂ⟮u⟯
  have hu : u ∈ F := mem_adjoin_simple_self _ _
  let v (j : J) := algebraMap ℂ (G a) (z j) * u ^ k j * algebraMap ℂ (G a) (B j i l)
  have hv (j) : v j ∈ F :=
    mul_mem (mul_mem (F.algebraMap_mem _) (zpow_mem hu _)) (F.algebraMap_mem _)
  have rep : Rep (∑ j, v j) (fun s => ∑ j, z j * angle s ^ k j * B j i l) :=
    sum_rep univ _ _ fun j => mul_rep (mul_rep (const_rep _ _)
      (ProductParameter.zpow_rep (analytic_rep _) _)) (const_rep _ _)
  have e : analytic (entry ha i l) = ∑ j, v j := by
    apply (rep_iff (analytic_rep _) rep).mpr
    apply Filter.Eventually.of_forall
    intro s
    simp only [arc,evaluation,Pi.mul_apply,direction,orbit,angle_int]
  rw [e]
  exact sum_mem fun j _ => hv j

def CircleCriterion (I : Type) [Fintype I] : Prop :=
  ∀ a : ℝ, SpectralChart.PositiveCriterion I ℂ⟮analytic (angle_analytic a)⟯

variable [Fintype I] [DecidableEq I]

theorem circle_of (crit : CircleCriterion I) (B : J → Mat I) (z : J → ℂ) (k : J → ℤ)
    (hv : ∀ s, State (arc B z k s)) {c : ℝ}
    (he : ∀ s, natural ⟨_,hv s⟩ = c) :
    SpectrallyConstant (arc B z k) (fun s => (hv s).1.1) := by
  apply TimeContinuation.via_criterion hv (arc_analytic B z k) _ Set.not_countable_univ
    (c := c) (fun s _ => he s)
  intro a
  exact ⟨_,crit a,arc_field B z k (arc_analytic B z k a)⟩

end Unified.Phases
