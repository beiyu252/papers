import SymmetryOrder.Intrinsic.Kraus
import SymmetryOrder.Intrinsic.Multiplex

noncomputable section

open Finset

namespace SymmetryOrder.Intrinsic.Exchange.Packet

open Prediction Rate Directional.Axes
variable {A I : Type*} [CStarAlgebra A] [Fintype I] (P : Packet I A)

/-!
# Reconstruction and equality of optimization problems

No normalization of the Gram matrix beyond trace one is needed.
The proof recovers both moments and also shows that discarding a
register can never improve the best quadratic score.
-/

theorem inverse {x y : A} (e : ∀ i, y*P.K i = P.K i*x) : P.view y = x := by
  rw [P.read]
  have h (i) : star (P.K i)*y*P.K i = star (P.K i)*P.K i*x := by
    rw [mul_assoc,e,mul_assoc]
  simp_rw [h]
  rw [← sum_mul,P.norm,one_mul]

variable (g : Gram univ P.K)
include g

theorem moments (x : selfAdjoint A) :
    ∃ y : selfAdjoint A, P.view y = x ∧ P.view ((y:A)*y) = (x:A)*x := by
  obtain ⟨y,h⟩ := multiplex univ P.K g x
  have a := fun i => h i (mem_univ _)
  refine ⟨y,P.inverse a,P.inverse fun i => ?_⟩
  rw [mul_assoc,a,← mul_assoc,a,mul_assoc]

theorem identifies (p q : State A)
    (eq : ∀ y : selfAdjoint A, (P.output p).ev y = (P.output q).ev y)
    (x : selfAdjoint A) : p.ev x = q.ev x := by
  obtain ⟨y,h,_⟩ := P.moments g x
  rw [← h]
  exact eq y

theorem conservation (p q : State A) :
    (observe (P.output p) (P.output q)).I = (observe p q).I := by
  choose f hf using P.moments g
  have e : (State.trial p q).total ≤ (State.trial (P.output p) (P.output q)).total := by
    apply Trial.processing _ _ f
    · intro x
      change (p.ev (P.view (f x))-q.ev (P.view (f x)))/2 = (p.ev x-q.ev x)/2
      rw [(hf x).1]
    intro x
    change (p.ev (P.view ((f x:A)*f x)) + q.ev (P.view ((f x:A)*f x)))/2 ≤
      (p.ev ((x:A)*x) + q.ev ((x:A)*x))/2
    rw [(hf x).2]
  exact congrArg (fun r : ℝ => r/2) (le_antisymm (P.contracts p q) e)

theorem kept (p q : State A) (H c : Six ℝ) :
    gain (observe (P.output p) (P.output q)) H c = (observe p q).I :=
  (Intrinsic.sum _ _ _).trans (P.conservation g p q)

end SymmetryOrder.Intrinsic.Exchange.Packet
