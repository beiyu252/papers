import Unified.AnalyticFamily
import Unified.UniformEntropy

/-! For a specified generator, initial physical data at an unknown
sample time suffice to test for failures of the affine constraints.
The time parameter can then be traded for the common reading. -/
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

open SymmetryOrder.Kraus (mixed)

def fixedModel (L : End ℝ (Mat I)) (p : Outputs I × ℝ) : Model I :=
  (LinearMap.toContinuousLinearMap L,outputMap I p.1 + mixed I,p.2)

def affineFault (L : End ℝ (Mat I)) (z : (Outputs I × ℝ) × ℝ) :=
  let X := curve (fixedModel L z.1) (z.2 - z.1.2)
  both (selfAdjoint X) (X.trace.re - 1)

theorem fixed_analytic (L : End ℝ (Mat I)) (p : Outputs I × ℝ) :
    AnalyticAt ℝ (fixedModel L) p := by
  have h : AnalyticAt ℝ (fun z => z) p := analyticAt_id
  have x := ((outputMap I).toContinuousLinearMap.analyticAt _).comp (first h)
  exact analyticAt_const.prod ((x.fun_add analyticAt_const).prod (second h))

theorem fault_analytic (L : End ℝ (Mat I)) (z : (Outputs I × ℝ) × ℝ) :
    AnalyticAt ℝ (affineFault L) z := by
  have a : AnalyticAt ℝ (fun y => y) z := analyticAt_id
  have c := analytic_curve ((fixed_analytic L _).comp (first a))
    ((second a).fun_sub (second (first a)))
  exact both_analytic (analytic_adjoint c)
    ((((realTrace I).analyticAt _).comp c).fun_sub analyticAt_const)

variable {L : End ℝ (Mat I)} {A : ℝ → Mat I} [Nonempty I]

theorem from_anchor (d : Follows L A) {b : ℝ} (a : (A b).IsHermitian)
    (r : (A b).trace.re = 1) (s t : ℝ) :
    curve (fixedModel L (encode (A b),s)) (t-b) = A t := by
  have h := Window.unique_at (Window.through_follows L b (A b)) d
    (Window.through_initial L b (A b))
  rw [determined]
  change linearFlow L (t-b) (outputMap I (encode (A b)) + mixed I) = A t
  rw [recover,centered a r,sub_add_cancel]
  exact congrFun h t

omit [Fintype J] in
theorem affine_from_anchor [Nonempty J] {t : J → ℝ}
    (d : Follows L A) (v : ∀ j, State (A (t j))) (ok : t ∉ exceptions (affineFault L) J) :
    AffineState A := by
  obtain ⟨i⟩ := ‹Nonempty J›
  let p := (encode (A (t i)),t i)
  have f (s : ℝ) : affineFault L (p,s) = 0 ↔
      (A s).IsHermitian ∧ (A s).trace.re = 1 := by
    simp only [affineFault,p,from_anchor d (v i).1.1 (v i).2,both_zero,adjoint_zero,sub_eq_zero]
  by_contra hn
  exact ok ⟨p,fun e => hn (fun s => (f s).mp (e s)),
    fun j => (f _).mpr ⟨(v j).1.1,(v j).2⟩⟩

end Unified.Incidence
