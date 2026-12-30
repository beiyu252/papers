import SymmetryOrder.Prediction.States
import SymmetryOrder.Core

noncomputable section

open Matrix
open scoped ComplexOrder

namespace SymmetryOrder.Prediction.MatrixStates

open Kraus

/-!
# Density matrices and a canonical reference in finite dimension

A single preparation can be compared with the normalized trace.
This reference is stationary under every unitary by cyclicity of
the trace. No analogue is assumed on an infinite spatial manifold.
-/

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

def expect (ρ : Mat ι) : Mat ι →+ ℝ where
  toFun x := (trace (ρ*x)).re
  map_zero' := by simp
  map_add' x y := by simp [Matrix.mul_add]

def state (ρ : Mat ι) (hp : ρ.PosSemidef) (ht : trace ρ = 1) : State (Mat ι) where
  ev := expect ρ
  unit := by simp [expect,ht]
  positive x := by
    change 0 ≤ (trace (ρ*(xᴴ*x))).re
    rw [← Matrix.mul_assoc,trace_mul_cycle]
    exact (Complex.nonneg_iff.mp (hp.mul_mul_conjTranspose_same x).trace_nonneg).1

theorem ext {p q : State (Mat ι)} (he : ∀ x, p.ev x = q.ev x) : p = q := by
  have h : p.ev = q.ev := AddMonoidHom.ext he
  cases p
  cases q
  simp only [State.mk.injEq]
  exact h

theorem evolve (ρ : Mat ι) (u : unitary (Mat ι))
    (hp : ρ.PosSemidef) (ht : trace ρ = 1) (x : Mat ι) :
    ((state ρ hp ht).along (State.conjugate u)).ev x =
    (trace ((u.val * ρ * u.valᴴ)*x)).re := by
  change (trace (ρ*(u.valᴴ*x*u.val))).re = _
  rw [← Matrix.mul_assoc,trace_mul_cycle]
  simp only [Matrix.mul_assoc]

variable [Nonempty ι]

def white (ι : Type*) [Fintype ι] [DecidableEq ι] [Nonempty ι] : State (Mat ι) where
  ev := {
    toFun := fun x => (trace x).re / Fintype.card ι
    map_zero' := by simp
    map_add' := by intros; simp [add_div]
  }
  unit := by simp
  positive x := by
    change 0 ≤ (trace (xᴴ * x)).re / Fintype.card ι
    exact div_nonneg
      (Complex.nonneg_iff.mp (Matrix.posSemidef_conjTranspose_mul_self x).trace_nonneg).1
      (by positivity)

theorem white_fixed (u : unitary (Mat ι)) :
    (white ι).along (State.conjugate u) = white ι := by
  apply ext
  intro x
  change (trace (star u.val * x * u.val)).re / _ = (trace x).re / _
  rw [trace_mul_cycle,unitary.mul_star_self_of_mem u.property,Matrix.one_mul]

def single (p : State (Mat ι)) := State.trial p (white ι)
def amount (p : State (Mat ι)) (V : AddSubgroup (selfAdjoint (Mat ι))) :=
  (single p).sym V + (single p).ord V

theorem one_preparation (p : State (Mat ι)) (u : unitary (Mat ι))
    (V W : AddSubgroup (selfAdjoint (Mat ι))) :
    amount p V = amount (p.along (State.conjugate u)) W := by
  have h := State.quantum p (white ι) u V W
  dsimp only at h
  rw [white_fixed] at h
  exact h

end SymmetryOrder.Prediction.MatrixStates
