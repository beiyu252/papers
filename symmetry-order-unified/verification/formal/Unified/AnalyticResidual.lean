import Unified.ReadingEquation

/-! All the equations are analytic jointly in the matrix, the
level and the auxiliary lists. No positivity assumption is imposed
on the ambient parameter space. -/
noncomputable section
namespace Unified.Incidence

open Set Filter Topology Metric MeasureTheory Module
open scoped ENNReal ContDiff

variable {P E : Type} [NormedAddCommGroup P] [NormedSpace ℝ P]
  [NormedAddCommGroup E] [NormedSpace ℝ E]

open Matrix SymmetryOrderLaw Contact
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]

variable {p : P} {A : P → Mat I} {c : P → ℝ} {x w : P → I → ℝ}

omit [DecidableEq I] in
theorem analytic_entry (ha : AnalyticAt ℝ A p) (i j : I) :
    AnalyticAt ℝ (fun z => A z i j) p :=
  ((Matrix.entryLinearMap ℝ ℂ i j).toContinuousLinearMap.analyticAt _).comp ha

omit [DecidableEq I] in
theorem analytic_adjoint (ha : AnalyticAt ℝ A p) :
    AnalyticAt ℝ (fun z => selfAdjoint (A z)) p := by
  let adj : Mat I →ₗ[ℝ] Mat I :=
    { toFun := star
      map_add' := star_add
      map_smul' := by intro r X; simp only [RingHom.id_apply,star_smul,star_trivial] }
  have h : AnalyticAt ℝ (fun z => (A z)ᴴ) p := (adj.toContinuousLinearMap.analyticAt _).comp ha
  unfold selfAdjoint
  apply combine_analytic
  intro k
  have r := (analytic_entry h k.1 k.2).fun_sub (analytic_entry ha k.1 k.2)
  exact both_analytic ((Complex.reCLM.analyticAt _).comp r)
    ((Complex.imCLM.analyticAt _).comp r)

theorem analytic_moment (ha : AnalyticAt ℝ A p)
    (hx : ∀ i, AnalyticAt ℝ (fun z => x z i) p) :
    AnalyticAt ℝ (fun z => momentsEq (A z) (x z)) p := by
  unfold momentsEq
  apply combine_analytic
  intro n
  exact (Finset.univ.analyticAt_fun_sum (fun i _ => (hx i).fun_pow n.val)).fun_sub
    (((realTrace I).analyticAt _).comp (ha.fun_pow n.val))

theorem analytic_residual (ha : AnalyticAt ℝ A p) (hc : AnalyticAt ℝ c p)
    (hx : ∀ i, AnalyticAt ℝ (fun z => x z i) p) (hw : ∀ i, AnalyticAt ℝ (fun z => w z i) p) :
    AnalyticAt ℝ (fun z => residual (A z) (c z) (x z) (w z)) p := by
  unfold residual
  refine both_analytic (analytic_adjoint ha) (both_analytic ?_
    (both_analytic (analytic_moment ha hx) (both_analytic ?_ ?_)))
  · exact (((realTrace I).analyticAt _).comp ha).fun_sub analyticAt_const
  · exact combine_analytic fun i => log_analytic (hx i) (hw i)
  · exact (Finset.univ.analyticAt_fun_sum (fun i _ => (hx i).fun_mul (hw i))).fun_sub
      ((hc.fun_mul analyticAt_const).fun_sub analyticAt_const)

end Unified.Incidence
