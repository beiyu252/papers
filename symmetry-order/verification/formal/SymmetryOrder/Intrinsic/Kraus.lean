import SymmetryOrder.Intrinsic.Nonlinear
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Tactic.NoncommRing

noncomputable section

open Finset

namespace SymmetryOrder.Intrinsic.Exchange

open Prediction Rate

/-!
# Finite outgoing quantum registers

The physical system need not be finite dimensional. K is the family
of amplitudes into a finite auxiliary register, and the apparatus
keeps the system only. Normalization is probability normalization.
-/

variable {A I : Type*} [CStarAlgebra A] [Fintype I]

structure Packet (I A : Type*) [Fintype I] [CStarAlgebra A] where
  K : I → A
  norm : ∑ i, star (K i)*K i = 1

namespace Packet

variable (P : Packet I A)

def view : A →+ A where
  toFun y := ∑ i, star (P.K i) * y * P.K i
  map_zero' := by simp
  map_add' x y := by simp [mul_add,add_mul,sum_add_distrib]

theorem read (y : A) : P.view y = ∑ i, star (P.K i)*y*P.K i := rfl

theorem unit : P.view 1 = 1 := by simpa [read] using P.norm

theorem reflect (y : A) : star (P.view y) = P.view (star y) := by
  simp [read,star_sum,star_mul,mul_assoc]

def pull (y : selfAdjoint A) : selfAdjoint A :=
  ⟨P.view y,(P.reflect _).trans (congrArg P.view y.property)⟩

def output (p : State A) : State A where
  ev := p.ev.comp P.view
  unit := by change p.ev (P.view 1) = 1; rw [P.unit,p.unit]
  positive x := by
    change 0 ≤ p.ev (P.view (star x*x))
    rw [P.read,map_sum]
    apply sum_nonneg
    intro i _
    simpa only [star_mul,mul_assoc] using p.positive (x * P.K i)

def residual (y : A) (i : I) := y*P.K i-P.K i*P.view y

theorem loss (y : A) :
    ∑ i, star (P.residual y i)*P.residual y i =
      P.view (star y * y) - star (P.view y)*P.view y := by
  have e (i : I) :
      star (P.residual y i)*P.residual y i =
      star (P.K i)*(star y*y)*P.K i -
        (star (P.K i)*star y*P.K i)*P.view y -
        star (P.view y)*(star (P.K i)*y*P.K i) +
        star (P.view y)*(star (P.K i)*P.K i)*P.view y := by
    unfold residual
    simp only [star_sub,star_mul]
    noncomm_ring
  simp_rw [e]
  rw [sum_add_distrib,sum_sub_distrib,sum_sub_distrib,
    ← sum_mul,← mul_sum,← sum_mul,← mul_sum,P.norm,mul_one,
    ← P.read,← P.read,← P.read,← P.reflect]
  abel

theorem variance (p : State A) (y : selfAdjoint A) :
    p.ev (P.view y*P.view y) ≤ (P.output p).ev ((y:A)*y) := by
  have a : 0 ≤ p.ev (∑ i, star (P.residual y i)*P.residual y i) := by
    rw [map_sum]
    exact sum_nonneg (fun i _ => p.positive _)
  rw [P.loss,P.reflect,show star (y:A) = y from y.property,map_sub] at a
  exact sub_nonneg.mp a

theorem contracts (p q : State A) :
    (State.trial (P.output p) (P.output q)).total ≤ (State.trial p q).total := by
  apply Trial.processing _ _ P.pull (fun _ => rfl)
  exact fun y => div_le_div_of_nonneg_right (add_le_add (P.variance p y) (P.variance q y))
    (by norm_num : (0:ℝ) ≤ 2)

end Packet
end SymmetryOrder.Intrinsic.Exchange
