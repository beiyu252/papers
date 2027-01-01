import Unified.ExceptionalTimes

/-! The parameter dimension controls the exceptional set for every
analytic subfamily. Only the horizontal parameter is changed. -/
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

def restricted (q : P → Model I) (J : Type) : Set (J → ℝ) :=
  {t | ∃ p, ¬ Rigid (curve (q p)) ∧ ∀ j, Reading (curve (q p) (t j)) (q p).2.2}

def substitute (q : P → Model I) (z : P × Data I J) : Joint I J := (q z.1,z.2)

variable [Nonempty I] {q : P → Model I}

theorem substitute_isolated (ha : ∀ p, AnalyticAt ℝ q p) :
    Isolated ((equation (J := J)) ∘ substitute q) (substitute q ⁻¹' incidence I J) := by
  have an (x : P × Data I J) : AnalyticAt ℝ (substitute q) x := by
    have id' : AnalyticAt ℝ (fun z => z) x := analyticAt_id
    exact ((ha x.1).comp (first id')).prod (second id')
  have h := isolated_incidence (I := I) (J := J)
  refine ⟨fun x hx => (h.analytic _ hx).comp (an x),fun _ hx => h.zero _ hx,?_⟩
  intro x hx
  filter_upwards [(an x).continuousAt.eventually (h.single _ hx)] with y hy e hz
  exact Prod.ext e (congrArg (fun v : Joint I J => v.2) (hy (congrArg q e) hz))

theorem restricted_bound [FiniteDimensional ℝ P] (ha : ∀ p, AnalyticAt ℝ q p) :
    dimH (restricted q J) ≤ finrank ℝ P := by
  let π : P × Data I J → J → ℝ := fun z j => (z.2 j).1
  have lip : LipschitzWith 1 π := by
    apply LipschitzWith.of_dist_le_mul
    intro x y
    rw [NNReal.coe_one,one_mul]
    exact (dist_pi_le_iff (dist_nonneg (x := x) (y := y))).mpr fun j =>
      (le_max_left _ _).trans ((dist_le_pi_dist x.2 y.2 j).trans (le_max_right _ _))
  have sub : restricted q J ⊆ π '' (substitute q ⁻¹' incidence I J) := by
    rintro t ⟨p,n,h⟩
    let x := fun j => (h j).choose.1.1.eigenvalues
    exact ⟨(p,fun j => (t j,x j,fun i => Real.log (x j i))),
      ⟨n,fits_iff.mpr fun j => complete (h j)⟩,rfl⟩
  exact (dimH_mono sub).trans ((lip.dimH_image_le _).trans (substitute_isolated ha).dimension)

end Unified.Incidence
