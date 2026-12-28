import SymmetryOrder.Intrinsic.LocalChange

noncomputable section

open Set
open scoped Interval

namespace SymmetryOrder.Intrinsic.Precision

open Directional.Response

/-!
# Constrained classical tests

Only pairs of admissible phase points are perturbed. The admissible
sets may include constraints and may depend on the clock. No
extension of a force away from the constraint surface is needed.
-/

variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
    {w : ℕ → ℝ} {x y p q : ℝ → X} {F : ℝ → X → X}
    {J : Set ℝ} {s t : ℝ} {D : ℝ → Set X}

def Restricted (w : ℕ → ℝ) (J : Set ℝ) (D : ℝ → Set X) (F : ℝ → X → X) : Prop :=
  ∀ u ∈ J, ∀ n, ∀ a ∈ D u, ∀ b ∈ D u,
    ‖a-b‖ < level n → ‖F u a-F u b‖ ≤ w n * level n

theorem constrained (r : Rates w) (long : ¬ Summable (step w))
    (test : Restricted w J D F) (hx : Motion J F x p) (hy : Motion J F y q)
    (ad : ∀ u ∈ J, x u ∈ D u ∧ y u ∈ D u)
    (eq : ∀ u ∈ J, p u = q u)
    (sub : [[s,t]] ⊆ J) (start : x s = y s) : x t = y t := by
  have c : Control w J (fun u => x u-y u) := by
    intro u hu
    refine ⟨_,(hx u hu).fun_sub (hy u hu),?_⟩
    rw [eq u hu,add_sub_add_right_eq_sub]
    exact fun n => test u hu n _ (ad u hu).1 _ (ad u hu).2
  exact sub_eq_zero.mp (no_escape r c sub long (sub_eq_zero.mpr start))

end SymmetryOrder.Intrinsic.Precision
