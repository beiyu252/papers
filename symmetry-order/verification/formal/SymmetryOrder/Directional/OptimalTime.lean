import SymmetryOrder.Directional.Binary

noncomputable section

open Set
open scoped Interval

namespace SymmetryOrder.Directional.Response

/-!
# An exact threshold for universal generation by a slice

One fixed sequence of response budgets, arbitrary generator
sets, arbitrary complex C*-algebras. The converse already holds
in the two-point test. All fields here are after isolation.
-/

def Recovers (w : ℕ → ℝ) : Prop :=
  ∀ {A I : Type} [CStarAlgebra A] {s t : ℝ} {x : ℕ → I → ℝ → A},
    Equation [[s,t]] w x 0 →
    ∀ U : StarSubalgebra ℝ A, IsClosed (U : Set A) →
      (∀ n i, x n i s ∈ U) → ∀ n i, x n i t ∈ U

theorem all_orders {w : ℕ → ℝ} (r : Rates w) : Recovers w ↔ ¬ Summable (step w) := by
  constructor
  · intro h a
    obtain ⟨eq,inside,out⟩ := Binary.escaped r a
    exact out (h eq Binary.diagonal Binary.closed_diag inside 0 ())
  · intro time A I inst s t x eq U cl init
    exact closed r time eq (fun _ _ _ _ => rfl) U.toSubalgebra.toSubmodule cl init

theorem real_test {w : ℕ → ℝ} (r : Rates w) : Recovers w ↔ Resolves w :=
  (all_orders r).trans (sharp r).symm

end SymmetryOrder.Directional.Response
