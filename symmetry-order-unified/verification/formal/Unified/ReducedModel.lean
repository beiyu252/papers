import Unified.AffineCoordinates

/-! An analytic family with d^4 real parameters represents every
Hermitian trace-one orbit. The new generator agrees along the orbit. -/
noncomputable section
namespace Unified.Incidence

open Set Filter Topology Metric MeasureTheory Module
open scoped ENNReal ContDiff

variable {P E : Type} [NormedAddCommGroup P] [NormedSpace ℝ P]
  [NormedAddCommGroup E] [NormedSpace ℝ E]

open Matrix SymmetryOrderLaw Contact
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]

open SymmetryOrder.Kraus (mixed)

variable [Nonempty I]

def includeModel (p : Reduced I) : Model I :=
  (extendOp I p.1, outputMap I p.2.1 + mixed I, p.2.2)

theorem reduced_solution {L : End ℝ (Mat I)} {A : ℝ → Mat I}
    (d : Follows L A) (h : AffineState A) (c : ℝ) :
    curve (includeModel (reduceOp L,encode (A 0),c)) = A := by
  let g := extendOp I (reduceOp L)
  have eq (t : ℝ) : g (A t) = L (A t) := by
    exact (recover_velocity L (h t).1).trans (tangent_velocity d h t)
  have dg : Follows g.toLinearMap A := by
    intro t
    change HasDerivAt A (g (A t)) t
    rw [eq]
    exact d t
  change curve (g,outputMap I (encode (A 0)) + mixed I,c) = A
  rw [recover,centered (h 0).1 (h 0).2,sub_add_cancel,determined]
  exact (solution_eq_linearFlow dg).symm

omit [Nonempty I] in
theorem include_analytic (p : Reduced I) : AnalyticAt ℝ includeModel p := by
  have h : AnalyticAt ℝ (fun z => z) p := analyticAt_id
  have g := ((extendOp I).toContinuousLinearMap.analyticAt _).comp (first h)
  have x := ((outputMap I).toContinuousLinearMap.analyticAt _).comp (first (second h))
  exact g.prod ((x.fun_add analyticAt_const).prod (second (second h)))

theorem reduced_dimension : finrank ℝ (Reduced I) = Fintype.card I ^ 4 := by
  have e : finrank ℝ (Operator I) =
      finrank ℝ (Inputs I) * finrank ℝ (Outputs I) := by
    rw [← (LinearMap.toContinuousLinearMap (𝕜 := ℝ) (E := Inputs I)
      (F' := Outputs I)).finrank_eq]
    exact Module.finrank_linearMap ℝ ℝ _ _
  have a : finrank ℝ (Inputs I) = Fintype.card I ^ 2 :=
    (hBasis I).finrank_eq.symm.trans herm_dimension
  have b : finrank ℝ (Outputs I) + 1 = Fintype.card I ^ 2 := by
    rw [← (zBasis I).finrank_eq,tangent_dimension]
  unfold Reduced
  rw [finrank_prod,finrank_prod,e,finrank_self,a,b,← mul_add_one,b]
  ring

end Unified.Incidence
