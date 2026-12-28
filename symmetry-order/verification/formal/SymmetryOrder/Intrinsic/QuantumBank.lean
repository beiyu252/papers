import SymmetryOrder.Directional.Offsets
import SymmetryOrder.Directional.QuantumGain
import SymmetryOrder.Intrinsic.Nonlinear

noncomputable section

namespace SymmetryOrder.Intrinsic.Operator

open Directional Directional.Axes
open Directional.Filtered (idOp second trace size)
open Prediction Rate

/-!
# Two biases on quantum sectional channels

The fluctuation of the trace is measured in the same state as
the trace-free term. They contribute separately, without any
factorization or commutation hypothesis.
-/

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
    (ω : State A)

def wires (B : Six (selfAdjoint A)) (a : ℝ) : Six (selfAdjoint A) :=
  fun j => (3:ℝ) • Axes.read B j + a • idOp A

def center (B : Six (selfAdjoint A)) := ω.ev (trace B)
def variance (T : selfAdjoint A) := moment ω 1 T - ω.ev (T:A)^2
def scatter (B : Six (selfAdjoint A)) :=
  variance ω (trace B) + (6/5) * size ω 1 (Filtered.shear B)

theorem bias (x : selfAdjoint A) (a : ℝ) :
    moment ω 1 (x+a • idOp A) = moment ω 1 x + 2*a*ω.ev (x:A) + a^2 := by
  have hx := show star (x:A) = x from x.property
  have e : moment ω 1 (x+idOp A) = moment ω 1 x + 2*ω.ev (x:A)+1 := by
    simp only [moment,weight,idOp,star_one,one_mul,mul_one,star_add,AddSubgroup.coe_add,
      hx,add_mul,mul_add,map_add,ω.unit]
    ring
  have k : moment ω 1 (idOp A) = 1 := by simp [moment,weight,idOp,ω.unit]
  have p := Filtered.avg ω 1 1 a x (idOp A)
  rw [one_smul,k,e] at p
  rw [p]
  ring

theorem variance_nn (T : selfAdjoint A) : 0 ≤ variance ω T := by
  have s := second_positive ω 1 (T+(-ω.ev (T:A)) • idOp A)
  rw [bias] at s
  unfold variance
  linarith only [s]

theorem scatter_nn (B : Six (selfAdjoint A)) : 0 ≤ scatter ω B := by
  refine add_nonneg (variance_nn ω _) (mul_nonneg (by norm_num) ?_)
  have q := second_positive ω 1
  unfold size
  exact add_nonneg (add_nonneg (add_nonneg (q _) (q _)) (q _))
    (mul_nonneg (by norm_num) (add_nonneg (add_nonneg (q _) (q _)) (q _)))

theorem average (B : Six (selfAdjoint A)) :
    (∑ j, ω.ev (Axes.read B j)) = 2 * center ω B := by
  have e : Axes.read B 0 + Axes.read B 1 + Axes.read B 2 + Axes.read B 3 +
      Axes.read B 4 + Axes.read B 5 = (2:ℝ) • trace B := by
    simp only [Axes.read,p0,p1,p2,p3,p4,p5,trace,p,q]
    module
  have t := congrArg (fun z : selfAdjoint A => ω.ev (z:A)) e
  simp only [AddSubgroup.coe_add,map_add] at t
  rw [Axes.six,t,center]
  exact scale_sa ω (trace B).property 2

theorem signal (B : Six (selfAdjoint A)) (a : ℝ) :
    second ω 1 (wires B a) = (center ω B + a)^2 + scatter ω B := by
  have step (i : Fin 6) :
      moment ω 1 (wires B a i) = 9*moment ω 1 (Axes.read B i) +
        6*a*ω.ev (Axes.read B i)+a^2 := by
    rw [wires,bias,Filtered.homogeneous]
    have l : ω.ev (((3:ℝ) • Axes.read B i : selfAdjoint A):A) =
        3 * ω.ev (Axes.read B i) := scale_sa ω (Axes.read B i).property 3
    rw [l]
    ring
  have d := Filtered.isotropic ω 1 B
  rw [second,Filtered.theta,Filtered.homogeneous] at d
  rw [second]
  simp_rw [step]
  rw [Finset.sum_add_distrib,Finset.sum_add_distrib,← Finset.mul_sum,← Finset.mul_sum,
    average,Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul,Nat.cast_ofNat,
    scatter,variance,center]
  linarith only [d]

end SymmetryOrder.Intrinsic.Operator
