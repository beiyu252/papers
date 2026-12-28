import SymmetryOrder.Intrinsic.Prehistory
import SymmetryOrder.Intrinsic.Tubular
import Mathlib.Analysis.Calculus.Deriv.Prod

noncomputable section

open Real Set
open scoped Interval

namespace SymmetryOrder.Intrinsic.Delay

open Precision Directional.Response

/-!
# Failure of the perturbation condition on physical data

The two curves used to test uniqueness stay on the Friedmann
constraint surface. No claim uses growth at large field values.
-/

abbrev Phase := ℝ × ℝ × ℝ × ℝ
def state (b t : ℝ) : Phase := (scale b t,rate b t,field b t,speed b t)
def vector (_ : ℝ) (z : Phase) : Phase :=
  (z.2.1*z.1,-z.2.2.2^2/2,z.2.2.2,-3*z.2.1*z.2.2.2-deriv V z.2.2.1)
def allowed : Set Phase :=
  {z | 0 < z.1 ∧ 3*z.2.1^2 = density z.2.2.1 z.2.2.2 ∧
    |pressure z.2.2.1 z.2.2.2| ≤ density z.2.2.1 z.2.2.2}

theorem motion (b : ℝ) (J : Set ℝ) :
    Motion J vector (state b) (fun _ => 0) := by
  intro t _
  rw [add_zero]
  exact (d_scale b t).prodMk ((d_rate b t).prodMk
    ((d_field b t).prodMk ((solves b).scalar t)))

theorem admissible (b t : ℝ) : state b t ∈ allowed :=
  ⟨(solves b).positive _,(solves b).constraint _,dominant _ _⟩

theorem failure {b c : ℝ} (p : 0 ≤ b) (h : b < c)
    {w : ℕ → ℝ} (r : Rates w) (test : Restricted w [[b,c]] (fun _ => allowed) vector) :
    Summable (step w) := by
  by_contra hdiv
  have e : state b b = state c b := by
    simp only [state,prior p (le_refl b),prior (p.trans h.le) h.le,
      (stopped (le_refl b)).1,(stopped h.le).1,wait (le_refl b),wait h.le,
      (stopped (le_refl b)).2,(stopped h.le).2]
  have eq := constrained r hdiv test (motion b _) (motion c _)
    (fun t _ => ⟨admissible b t,admissible c t⟩)
    (fun _ _ => rfl) (Subset.refl _) e
  have d : field b c = field c c := congrArg (fun z : Phase => z.2.2.1) eq
  exact (start h).ne' (d.trans (wait le_rfl))

end SymmetryOrder.Intrinsic.Delay
