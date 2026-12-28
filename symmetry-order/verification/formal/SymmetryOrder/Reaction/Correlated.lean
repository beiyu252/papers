import SymmetryOrder.Reaction.Six
import SymmetryOrder.Intrinsic.Doubles

noncomputable section

namespace SymmetryOrder.Reaction.Joint

open Directional Prediction Rate Intrinsic
open Axes (Six)
open Filtered (trace size)

/-!
# The nonlinear Gauss channel and an apparatus in a joint state

The trace channel remains coherent with the stress operator. All
shear contributions are squared before taking expectations.
-/

variable {A E : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
  [AddCommGroup E] [Module ℝ E]
  (ω : State A) (B : Six (selfAdjoint A)) (T : selfAdjoint A)

def residual := (6/5:ℝ)*size ω 1 (Filtered.shear B)

theorem residual_nn : 0 ≤ residual ω B := by
  apply mul_nonneg (by norm_num)
  have q := second_positive ω 1
  unfold size
  exact add_nonneg (add_nonneg (add_nonneg (q _) (q _)) (q _))
    (mul_nonneg (by norm_num) (add_nonneg (add_nonneg (q _) (q _)) (q _)))

def geometric : Channel A := ⟨trace B,T,residual ω B,residual_nn ω B⟩

theorem full (a l : ℝ) :
    let C := geometric ω B T
    price ω C a l =
      (Operator.center ω B + a + l*ω.ev (T:A))^2 + Operator.scatter ω B +
        l^2*Operator.variance ω T + 2*l*covariance ω C := by
  dsimp only
  rw [polynomial]
  unfold covariance baseline mean noise force geometric Operator.center
    Operator.scatter Operator.variance residual
  dsimp only
  ring

theorem decoupled (a : ℝ) :
    price ω (geometric ω B T) a 0 = Filtered.second ω 1 (Operator.wires B a) := by
  rw [full,Operator.signal]
  ring

def curvature (C H : Six (selfAdjoint A)) :=
  geometric ω (Operator.curvature C H) T

variable (P : Experiment E)

theorem measured (h : 0 < P.I) (C H : Six (selfAdjoint A)) :
    let D := emit ω (curvature ω T C H) P
    let U := Operator.curvature C H
    D.mean = Operator.center ω U ∧ D.fluctuation = Operator.scatter ω U ∧
    D.force = ω.ev (T:A) ∧ D.variance = Operator.variance ω T ∧
    D.covariance = covariance ω (curvature ω T C H) := by
  obtain ⟨_,_,_,a,b⟩ := values ω (curvature ω T C H) P h
  obtain ⟨x,y,z⟩ := extracted ω (curvature ω T C H) P h
  exact ⟨a,y,b,z,x⟩

end SymmetryOrder.Reaction.Joint
