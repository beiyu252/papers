import SymmetryOrder.Intrinsic.CoupledClock

noncomputable section

open Real Set MeasureTheory
open scoped ENNReal

namespace SymmetryOrder.Intrinsic.Squashed

open Directional Directional.Berger.Matter Directional.Berger.Matter.Standing
open Directional.Axes (Six)
open Directional.Hopf (twist)

/-!
# Fixed spatial lengths, a moving field and strictly positive output

All the instruments and preparations in this example are specified.
The two phases have the same geometry throughout. The full slice
includes the electric and magnetic fields.
-/

variable {a b G k : ℝ} (ha : 0 < a) (hb : 0 < b) (lt : b < a)

include ha hb

theorem positive (hg : 0 < G) (hk : 0 ≤ k) : 0 < value G k a b 0 0 := by
  rw [← amount_eq,amount]
  apply mul_pos
  · unfold size
    positivity
  apply Intrinsic.positive hg hk
  rw [block]
  intro e
  have p : 0 < twist a b := by unfold twist; positivity
  have h := congrFun e 0
  change first a b 0 0 = 0 at h
  unfold first at h
  linarith [pow_pos p 2]

include lt

theorem example_closed (hg : 0 < G) (hk : 0 ≤ k)
    (s t : (univ : Set ℝ)) (H c : Six ℝ) :
    let M := lab ha hb lt
    let r := fun u x => displayed M left right s u H c G k x
    0 < deriv (M.path false).E 0 ∧
    (∀ x u, (M.path x).Physical 1 M.Λ (M.L x u) u) ∧
    (M.path false).read 0 ≠ (M.path true).read 0 ∧
    (∀ u K d, ref M left right u K d = 1/2) ∧
    (∀ x, r t x = value G k a b 0 0) ∧
    r t false = r s true ∧ 0 < ENNReal.ofReal (r t false) ∧
    ENNReal.ofReal (r t false) < ⊤ := by
  let M := lab ha hb lt
  have e (u : (univ : Set ℝ)) (x : Bool) :
      displayed M left right s u H c G k x = value G k a b 0 0 :=
    unchanged M left right s u H c distinct G hk x (fun _ _ => ⟨rfl,rfl⟩)
  exact ⟨(moving ha hb lt.le 0 lt).1,fun x u => M.field x u (mem_univ _),
    apart ha hb lt,fun u K d => (constant M left right u K d).trans control,
    e t,(e t false).trans (e s true).symm,
    ENNReal.ofReal_pos.mpr ((positive ha hb hg hk).trans_eq (e t false).symm),
    ENNReal.ofReal_lt_top⟩

end SymmetryOrder.Intrinsic.Squashed
