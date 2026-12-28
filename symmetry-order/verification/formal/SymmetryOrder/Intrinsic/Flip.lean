import SymmetryOrder.Intrinsic.Partial
import SymmetryOrder.Directional.Pauli

noncomputable section

namespace SymmetryOrder.Intrinsic.Exchange.Flip

open Prediction Rate Spin
open Directional.Axes (Six)

/-!
# An injective quantum output with a strict loss

The two arms are √3/2 times the identity and 1/2 times the Pauli X.
Recording their individual probabilities gives no input information.
The coherence of the arms does.
-/

def reverse (p : State M) : State M where
  ev := {
    toFun y := p.ev ((x:M)*y*x)
    map_zero' := by simp
    map_add' u v := by rw [mul_add,add_mul,map_add] }
  unit := by
    change p.ev ((x:M)*1*x) = 1
    rw [mul_one,Directional.Filtered.Pauli.algebra.1,p.unit]
  positive y := by
    change 0 ≤ p.ev ((x:M)*(star y*y)*x)
    simpa only [star_mul,show star (x:M) = x from x.property,mul_assoc] using p.positive (y*x)

def channel (p : State M) := blend p (reverse p)

theorem undo (p : State M) (y : M) :
    (3*(channel p).ev y - (channel p).ev ((x:M)*y*x))/2 = p.ev y := by
  have a : (x:M)*((x:M)*y*x)*x = y := by
    rw [← mul_assoc,← mul_assoc,Directional.Filtered.Pauli.algebra.1,one_mul,mul_assoc,
      Directional.Filtered.Pauli.algebra.1,mul_one]
  change (3*((3*p.ev y+p.ev ((x:M)*y*x))/4) -
    (3*p.ev ((x:M)*y*x)+p.ev ((x:M)*((x:M)*y*x)*x))/4)/2 = p.ev y
  rw [a]
  ring

theorem identifies (p q : State M)
    (h : ∀ y : selfAdjoint M, (channel p).ev y = (channel q).ev y)
    (y : selfAdjoint M) : p.ev y = q.ev y := by
  let z : selfAdjoint M := ⟨(x:M)*y*x,by
    change star _ = _
    rw [star_mul,star_mul,show star (x:M) = x from x.property,
      show star (y:M) = y from y.property,mul_assoc]⟩
  rw [← undo p,← undo q,h y,h z]

theorem swapped :
    reverse (basisState 0) = basisState 1 ∧ reverse (basisState 1) = basisState 0 := by
  have eq (p q : State M) (h : ∀ y, p.ev y = q.ev y) : p = q := by
    cases p
    cases q
    congr
    exact AddMonoidHom.ext h
  constructor <;> apply eq <;> intro y
  · change (((x:M)*y*x) 0 0).re = (y 1 1).re
    simp only [Matrix.mul_apply,Fin.sum_univ_two]
    simp [x]
  · change (((x:M)*y*x) 1 1).re = (y 0 0).re
    simp only [Matrix.mul_apply,Fin.sum_univ_two]
    simp [x]

theorem reduced (H c : Six ℝ) :
    gain (observe (basisState 0) (basisState 1)) H c = 1/2 ∧
    gain (observe (channel (basisState 0)) (channel (basisState 1))) H c = 1/8 ∧
    ∀ p q : State M, (∀ y : selfAdjoint M, (channel p).ev y = (channel q).ev y) →
      ∀ y : selfAdjoint M, p.ev y = q.ev y := by
  have e := (example_spin 0).1
  rw [Intrinsic.sum,Intrinsic.sum,channel,channel,swapped.1,swapped.2,partial_score,e]
  exact ⟨rfl,by norm_num,identifies⟩

end SymmetryOrder.Intrinsic.Exchange.Flip
