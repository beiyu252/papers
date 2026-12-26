import SymmetryOrder.Prediction.States
import Mathlib.Algebra.Star.Pi

noncomputable section

namespace SymmetryOrder.Prediction.Joint

/-!
# A joint classical and quantum test

The classical index may be a complete gravitational record. At each
index the score can be a different observable of a quantum system.
Neither preparation needs to factor. A base bijection and fibrewise
unitaries are one explicit class of reversible transports. This is
not a proposed law for quantum gravitational backreaction.
-/

variable {X Y : Type*} {A : Type*} [Ring A] [StarRing A]

def bundle (e : X ≃ Y) (U : X → A ≃⋆+* A) : (Y → A) ≃⋆+* (X → A) where
  toFun f := fun x => U x (f (e x))
  invFun f := fun y => (U (e.symm y)).symm (f (e.symm y))
  left_inv f := by
    funext y
    simp
  right_inv f := by
    funext x
    simp
  map_add' f g := by funext x; simp
  map_mul' f g := by funext x; simp
  map_star' f := by funext x; exact map_star (U x) (f (e x))

theorem conservation (p q : State (X → A)) (e : X ≃ Y) (u : X → unitary A)
    (V : AddSubgroup (selfAdjoint (X → A))) (W : AddSubgroup (selfAdjoint (Y → A))) :
    let L := bundle e (fun x => State.conjugate (u x))
    let P := State.trial p q
    let Q := State.trial (p.along L) (q.along L)
    P.sym V + P.ord V = Q.sym W + Q.ord W :=
  State.transport p q (bundle e (fun x => State.conjugate (u x))) V W

end SymmetryOrder.Prediction.Joint
