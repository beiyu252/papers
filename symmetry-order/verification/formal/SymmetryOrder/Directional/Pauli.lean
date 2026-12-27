import SymmetryOrder.Directional.Offsets
import SymmetryOrder.Directional.QuantumGain
import SymmetryOrder.Rate.Contrast

noncomputable section

namespace SymmetryOrder.Directional.Filtered

open Prediction Rate
open Axes (Six)

namespace Pauli
open Rate.Spin

/-!
# Noncommuting fields whose scalar-offset experiments all agree

The filter is one. Two physical directions are interchanged while
the marked surface normal stays fixed. A polarized tap separates them.
-/

def state : State M := Test.pool (basisState 0) (basisState 1)
def K : Six (selfAdjoint M) := Axes.pack x x z 0 0 0
def H : Six (selfAdjoint M) := Axes.pack x z x 0 0 0

theorem means : state.ev (x:M) = 0 ∧ state.ev (z:M) = 0 := by
  norm_num [state,Test.pool,basisState,x,z]

theorem algebra : (x:M)*x = 1 ∧ (z:M)*z = 1 ∧ (x:M)*z+(z:M)*x = 0 ∧ (x:M)*z ≠ (z:M)*x := by
  refine ⟨?_,?_,?_,?_⟩
  · ext i j
    fin_cases i <;> fin_cases j <;> simp [x,Matrix.mul_apply,Fin.sum_univ_two]
  · ext i j
    fin_cases i <;> fin_cases j <;> simp [z,Matrix.mul_apply,Fin.sum_univ_two]
  · ext i j
    fin_cases i <;> fin_cases j <;> simp [x,z]
  · intro h
    have e := congrArg (fun m : M => (m 0 1).re) h
    norm_num [x,z,Matrix.mul_apply,Fin.sum_univ_two] at e

theorem same : second state 1 (Axes.read K) = second state 1 (Axes.read H) := by
  rw [split6,split6]
  simp only [trace,size,K,H,Axes.p0,Axes.p1,Axes.p2,Axes.p3,Axes.p4,Axes.p5,
    show x+z+x = x+x+z by abel]
  ring

theorem zero {a b c : selfAdjoint M} (ha : state.ev (a:M) = 0) (hb : state.ev (b:M) = 0)
    (hc : state.ev (c:M) = 0) (i : Fin 6) :
    state.ev (Axes.read (Axes.pack a b c 0 0 0) i) = 0 := by
  fin_cases i <;> simp only [Axes.read,Axes.p0,Axes.p1,Axes.p2,Axes.p3,Axes.p4,Axes.p5,smul_zero,add_zero,sub_zero] <;> apply centered <;> assumption

theorem indistinguishable (c : Six ℝ) :
    second state 1 (shift (Axes.read K) c) = second state 1 (shift (Axes.read H) c) := by
  rw [offsets state (Axes.read K) (zero means.1 means.1 means.2),
    offsets state (Axes.read H) (zero means.1 means.2 means.1),same]

theorem distinguish :
    QShape.diagonal state 1 (plane K) = 1 ∧ QShape.diagonal state 1 (plane H) = 0 := by
  have sq : moment state 1 x = 1 := by
    simp [moment,weight,show star (x:M) = x from x.property,algebra.1,state.unit]
  have eq : moment state 1 (x+z) = moment state 1 (x-z) := by
    have h : ((x:M)+z)*((x:M)+z) = ((x:M)-z)*((x:M)-z) := by
      rw [add_mul,mul_add,mul_add,sub_mul,mul_sub,mul_sub]
      have e := eq_neg_of_add_eq_zero_left algebra.2.2.1
      rw [e]
      abel
    simp only [moment,mul_one,AddSubgroup.coe_add,AddSubgroup.coe_sub,star_add,
      star_sub,show star (x:M) = x from x.property,show star (z:M) = z from z.property,h]
  have z₀ : moment state 1 0 = 0 := by simp [moment]
  have h₁ : (1/2:ℝ) • (x+x) = x := by module
  simp only [QShape.diagonal,plane,K,H,Axes.p0,Axes.p1,Axes.p3,h₁,sq,
    sub_self,smul_zero,z₀,sub_zero,homogeneous,eq]
  norm_num

theorem blind {E : Type*} [AddCommGroup E] [Module ℝ E] (P : Experiment E)
    (c : Six ℝ) (h : 0 < P.I) :
    let X := shift (Axes.read K) c
    let Y := shift (Axes.read H) c
    S state 1 P X = S state 1 P Y ∧ O state 1 P X = O state 1 P Y ∧
    Directions.reduce P.I (taps state 1 P (Axes.read K)) = 1 ∧
    Directions.reduce P.I (taps state 1 P (Axes.read H)) = 0 := by
  dsimp only
  rw [(settings _ _ _ _).1,(settings _ _ _ _).1,
    (settings _ _ _ _).2.1,(settings _ _ _ _).2.1,indistinguishable,
    decode _ _ _ h rfl,decode _ _ _ h rfl]
  exact ⟨rfl,rfl,distinguish⟩

end Pauli

end SymmetryOrder.Directional.Filtered
