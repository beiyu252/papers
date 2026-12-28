import SymmetryOrder.Intrinsic.Displacement
import SymmetryOrder.Directional.Pauli

noncomputable section

open Real
namespace SymmetryOrder.Intrinsic.Operator.Spin

open Directional Prediction Rate Rate.Spin
open Directional.Filtered (idOp)
open Directional.Filtered.Pauli (K H algebra means state)
open Directional.Axes (pack Six)

/-!
# What remains when all first moments vanish

K and H are the earlier Pauli pair. A nonzero area survives,
and it is on a different marked axis in the two preparations.
-/

theorem pauli :
    circ x x = idOp M ∧ circ z z = idOp M ∧ circ x z = 0 ∧ circ z x = 0 := by
  obtain ⟨a,b,c,_⟩ := algebra
  have e : circ x z = 0 := by
    apply Subtype.ext
    change (1/2:ℝ) • ((x:M)*z+(z:M)*x) = 0
    rw [c,smul_zero]
  refine ⟨?_,?_,e,(symmetric z x).trans e⟩
  · apply Subtype.ext
    rw [square,pow_two,a]
    rfl
  apply Subtype.ext
  rw [square,pow_two,b]
  rfl

theorem vanish (u : selfAdjoint M) : circ 0 u = 0 ∧ circ u 0 = 0 := by
  have e : circ 0 u = 0 := by
    apply Subtype.ext
    simp [circ]
  exact ⟨e,(symmetric u 0).trans e⟩

theorem example_pair :
    (∀ j, state.ev (K j) = 0 ∧ state.ev (H j) = 0) ∧
    ((x:M)*z ≠ (z:M)*x) ∧ minor K = sharp (pack 0 0 1 0 0 0) ∧
    minor H = sharp (pack 0 1 0 0 0 0) ∧ minor K ≠ minor H := by
  obtain ⟨a,_,c,d⟩ := pauli
  have e : minor K = sharp (pack 0 0 1 0 0 0) := by
    funext j
    fin_cases j <;> simp [minor,K,sharp,c,d,a,(vanish _).1]
  have f : minor H = sharp (pack 0 1 0 0 0 0) := by
    funext j
    fin_cases j <;> simp [minor,H,sharp,c,d,a,(vanish _).1]
  refine ⟨?_,algebra.2.2.2,e,f,?_⟩
  · intro j
    fin_cases j <;> simp [K,H,means]
  rw [e,f]
  intro h
  have q := congrArg (fun T : Six (selfAdjoint M) => state.ev (T 2)) h
  norm_num [sharp,idOp,state.unit] at q

theorem intensity :
    Filtered.second state 1 (wires (minor K) 0) = 9/5 ∧
    Filtered.second state 1 (wires (minor H) 0) = 9/5 := by
  rw [example_pair.2.2.1,example_pair.2.2.2.1,sharp_signal,sharp_signal]
  norm_num [trace3,spread,Axes.frobenius,Axes.shear,Axes.theta]

end SymmetryOrder.Intrinsic.Operator.Spin
