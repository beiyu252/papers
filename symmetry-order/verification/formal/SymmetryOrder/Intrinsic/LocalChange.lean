import SymmetryOrder.Intrinsic.Transit

noncomputable section

open Set
open scoped Interval

namespace SymmetryOrder.Intrinsic.Precision

open Directional.Response

/-!
# Response to perturbations of the current field

The comparison is at a single time and permits prescribed test
inputs, even those which are not on trajectories. The external
port is specified separately. A clock-dependent law is allowed.
-/

variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
    {w : ℕ → ℝ} {x y p q : ℝ → X} {F : ℝ → X → X} {J : Set ℝ} {s t : ℝ}

def Test (w : ℕ → ℝ) (J : Set ℝ) (F : ℝ → X → X) : Prop :=
  ∀ u ∈ J, ∀ n, ∀ a b, ‖a-b‖ < level n → ‖F u a-F u b‖ ≤ w n * level n

def Motion (J : Set ℝ) (F : ℝ → X → X) (x p : ℝ → X) : Prop :=
  ∀ u ∈ J, HasDerivAt x (F u (x u) + p u) u

theorem comparison (test : Test w J F) (hx : Motion J F x p) (hy : Motion J F y q)
    (ports : ∀ u ∈ J, p u = q u) :
    Control w J (fun u => x u - y u) := by
  intro u hu
  refine ⟨_,(hx u hu).fun_sub (hy u hu),?_⟩
  rw [ports u hu,add_sub_add_right_eq_sub]
  exact fun n => test u hu n (x u) (y u)

theorem isolated (r : Rates w) (long : ¬ Summable (step w))
    (test : Test w J F) (hx : Motion J F x p) (hy : Motion J F y q)
    (px : ∀ u ∈ J, p u = 0) (py : ∀ u ∈ J, q u = 0)
    (sub : [[s,t]] ⊆ J) (start : x s = y s) : x t = y t :=
  sub_eq_zero.mp (no_escape r
    (comparison test hx hy fun u hu => (px u hu).trans (py u hu).symm) sub long
    (sub_eq_zero.mpr start))

omit [NormedSpace ℝ X] in
theorem lipschitz {C : ℝ} (hc : 0 < C)
    (b : ∀ u ∈ J, ∀ a b, ‖F u a-F u b‖ ≤ C*‖a-b‖) :
    Rates (fun _ => C) ∧ ¬ Summable (step (fun _ => C)) ∧ Test (fun _ => C) J F := by
  have r : Rates (fun _ => C) := ⟨fun _ => hc,monotone_const⟩
  refine ⟨r,divergent r hc (fun n => le_mul_of_one_le_right hc.le (by simp)),?_⟩
  exact fun u hu _ a d e => (b u hu a d).trans (mul_le_mul_of_nonneg_left e.le hc.le)

def Internal (J : Set ℝ) (F : ℝ → X → X) (U : Submodule ℝ X) : Prop :=
  ∀ u ∈ J, ∀ y ∈ U, F u y ∈ U

theorem quotient (U : Submodule ℝ X) [IsClosed (U : Set X)] (int : Internal J F U) (test : Test w J F)
    (hx : Motion J F x p) (px : ∀ u ∈ J, p u = 0) :
    Control w J (projection U ∘ x) := by
  intro u hu
  have e := hx u hu
  rw [px u hu,add_zero] at e
  let T := projection U
  refine ⟨_,T.hasFDerivAt.comp_hasDerivAt u e,?_⟩
  intro n hn
  change ‖T (x u)‖ < level n at hn
  obtain ⟨a,ha,he⟩ := Submodule.Quotient.norm_mk_lt (T (x u)) (sub_pos.mpr hn)
  rw [add_sub_cancel] at he
  let y := x u - a
  have inU : y ∈ U := by
    rw [← Submodule.Quotient.mk_eq_zero]
    change T (x u - a) = 0
    rw [map_sub]
    exact sub_eq_zero.mpr ha.symm
  have outU : T (F u y) = 0 := (Submodule.Quotient.mk_eq_zero U).2 (int u hu y inU)
  have small : ‖x u-y‖ < level n := by rwa [show x u - y = a by unfold y; abel]
  have e' := test u hu n _ _ small
  have d := (Submodule.Quotient.norm_mk_le U _).trans e'
  change ‖T (F u (x u) - F u y)‖ ≤ _ at d
  rwa [map_sub,outU,sub_zero] at d

theorem stays (r : Rates w) (long : ¬ Summable (step w))
    (U : Submodule ℝ X) (cl : IsClosed (U : Set X)) (int : Internal J F U)
    (test : Test w J F) (hx : Motion J F x p) (px : ∀ u ∈ J, p u = 0)
    (sub : [[s,t]] ⊆ J) (start : x s ∈ U) : x t ∈ U := by
  letI : IsClosed (U : Set X) := cl
  exact (Submodule.Quotient.mk_eq_zero U).1
    (no_escape r (quotient U int test hx px) sub long ((Submodule.Quotient.mk_eq_zero U).2 start))

end SymmetryOrder.Intrinsic.Precision
