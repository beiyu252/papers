import SymmetryOrder.Reaction.EqualJets

noncomputable section

open Real Set

namespace SymmetryOrder.Reaction.Spectrum

open Pauli Prediction Rate

/-!
# A single apparatus algebra with two sectors

The direct sum has a central sign meter. Spin, stress and
level observables are represented in this same algebra. The
energy operator is specified on both sectors before preparation.
-/

abbrev Lab := Bool → Q

def select (j : Bool) := Pi.evalStarAlgHom ℝ (fun _ : Bool => Q) j

def state (j : Bool) (r : Tri) (q : ball r) : State Lab :=
  restrictState (prepare r q) (select j)

def instrument (M : Bool → Meter) : Lab := fun j => op (M j).a (M j).v

def H (a : ℝ) := instrument (fun j => generator (curve j) a)
def T (a : ℝ) := instrument (fun j => density (curve j) a)
def W (a : ℝ) := instrument (fun j => stress (curve j) a)

theorem hermitian_meter (M : Bool → Meter) : IsSelfAdjoint (instrument M) := by
  funext j
  exact hermitian _ _

theorem block (j : Bool) {r : Tri} (q : ball r) (M : Bool → Meter) :
    (state j r q).ev (instrument M) = (M j).mean r ∧
    (state j r q).ev (instrument M * instrument M) = (M j).raw r 0 := by
  refine ⟨expectation _ q _,?_⟩
  simpa only [sub_zero] using (second r q (M j) 0)

def flag : Lab := fun j => if j then -1 else 1

theorem central (X : Lab) : flag*X = X*flag := by
  funext j
  cases j <;> simp [flag]

theorem signed : IsSelfAdjoint flag ∧ flag*flag = 1 := by
  constructor
  · funext j
    change star (flag j) = flag j
    cases j <;> simp [flag]
  · funext j
    cases j <;> simp [flag]

theorem full {r s : Tri} (q : ball r) (p : ball s) :
    (observe (state false r q) (state true s p)).I = 1/2 := by
  let P := observe (state false r q) (state true s p)
  let Y : selfAdjoint Lab := ⟨flag,signed.1⟩
  have a : (state false r q).ev flag = 1 := (prepare _ q).unit
  have b : (state true s p).ev flag = -1 := by
    change (prepare s p).ev (-1) = -1
    rw [map_neg,(prepare _ _).unit]
  have k : P.trial.gain Y = 1 := by
    change 2*(((state false r q).ev flag-(state true s p).ev flag)/2) -
      ((state false r q).ev (flag*flag)+(state true s p).ev (flag*flag))/2 = _
    rw [a,b,signed.2,(state _ _ _).unit,(state _ _ _).unit]
    norm_num
  have m := P.trial.universal Y
  exact le_antisymm P.bounds.2 (div_le_div_of_nonneg_right (k ▸ m) (by norm_num : (0:ℝ) ≤ 2))

end SymmetryOrder.Reaction.Spectrum
