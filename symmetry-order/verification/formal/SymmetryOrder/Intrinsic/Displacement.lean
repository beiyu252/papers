import SymmetryOrder.Intrinsic.Doubles

noncomputable section

namespace SymmetryOrder.Intrinsic.Operator

open Directional Prediction Rate
open Directional.Axes (Six pack)
open Directional.Filtered (idOp trace)

/-!
# Recovering a noncommutative rate from shifted area settings

The additive intrinsic-curvature offset cancels. Each preparation
gives the six expectations of H. No square root, spectral gap or
generic-rank restriction is required for this inversion.
-/

variable {A E : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
    [AddCommGroup E] [Module ℝ E]

def iso (x : selfAdjoint A) := pack x x x 0 0 0

theorem add_left (x y z : selfAdjoint A) :
    circ (x+y) z = circ x z + circ y z := by
  apply Subtype.ext
  simp only [circ,AddSubgroup.coe_add,mul_add,add_mul,smul_add]
  abel

theorem add_right (x y z : selfAdjoint A) :
    circ x (y+z) = circ x y + circ x z := by
  rw [symmetric,add_left,symmetric y,symmetric z]

theorem unit_left (x : selfAdjoint A) : circ (idOp A) x = x := by
  apply Subtype.ext
  change (1/2:ℝ) • ((1:A)*x + (x:A)*1) = _
  rw [one_mul,mul_one]
  module

theorem unit_right (x : selfAdjoint A) : circ x (idOp A) = x := by
  rw [symmetric,unit_left]

theorem difference (C H : Six (selfAdjoint A)) :
    curvature C (H+iso (idOp A)) - curvature C H - iso (idOp A) =
    iso (trace H) - H := by
  funext j
  fin_cases j <;> simp [curvature,minor,iso,trace,add_left,add_right,unit_left,unit_right] <;> abel

def invert (D : Six (selfAdjoint A)) := iso ((1/2:ℝ) • trace D) - D

theorem inverse (C H : Six (selfAdjoint A)) :
    invert (curvature C (H+iso (idOp A)) - curvature C H - iso (idOp A)) = H := by
  rw [difference]
  have e : (1/2:ℝ) • trace (iso (trace H) - H) = trace H := by
    simp only [iso,trace,Pi.sub_apply,Axes.p0,Axes.p1,Axes.p2]
    module
  rw [invert,e,sub_sub_cancel]

def line (C H : Six (selfAdjoint A)) (j : Fin 6) :=
  fun s : Bool => if s then curvature C (H+iso (idOp A)) j else curvature C H j

def invertData (U : Fin 6 → Bool → ℝ) : Six ℝ :=
  let D := fun j => U j true - U j false - Axes.pack 1 1 1 0 0 0 j
  let t := (D 0 + D 1 + D 2)/2
  fun j => Axes.pack t t t 0 0 0 j - D j

variable (ω : State A) (P : Experiment E)

theorem expectations (C H : Six (selfAdjoint A)) :
    invertData (fun j s => ω.ev (line C H j s)) = fun j => ω.ev (H j) := by
  let D := curvature C (H+iso (idOp A)) - curvature C H - iso (idOp A)
  have e : invert D = H := inverse C H
  have t : ω.ev ((((1/2:ℝ) • trace D) : selfAdjoint A):A) =
      (ω.ev (D 0)+ω.ev (D 1)+ω.ev (D 2))/2 := by
    rw [show ω.ev ((((1/2:ℝ) • trace D) : selfAdjoint A):A) =
      1/2*ω.ev (trace D) from scale_sa ω (trace D).property _]
    simp only [trace,AddSubgroup.coe_add,map_add]
    ring
  simp [D,iso,idOp,ω.unit] at t
  funext j
  conv_rhs => rw [← e]
  fin_cases j <;> simp [invertData,line,invert,iso,map_sub,D,idOp,ω.unit] <;> exact t.symm

theorem twelve {i : ℝ} (hi : 0 < i) (law : ∀ H c, gain P H c = i) (C H : Six (selfAdjoint A)) :
    invertData (fun j s => averagePort ω P i (line C H j s)) = fun j => ω.ev (H j) := by
  simp_rw [transfer ω P hi law]
  exact expectations ω C H

end SymmetryOrder.Intrinsic.Operator
