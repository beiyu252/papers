import SymmetryOrder.Rate.Graph
import SymmetryOrder.Rate.TimeSlice

noncomputable section

open scoped RealInnerProductSpace

namespace SymmetryOrder.Rate

/-!
# Rate operator on quantum scores

The symmetrized product of the rate with a test score is self-adjoint,
including when the two do not commute. It is linear over the reals.
-/

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]

def jordan (V : selfAdjoint A) : selfAdjoint A →ₗ[ℝ] selfAdjoint A where
  toFun a := ⟨(1/2 : ℝ) • ((V:A)*a+(a:A)*V),by
    change star ((1/2 : ℝ) • ((V:A)*a+(a:A)*V)) = _
    rw [star_smul,star_trivial,star_add,star_mul,star_mul,
      show star (V:A) = V from V.property,show star (a:A) = a from a.property,add_comm]⟩
  map_add' a b := by
    apply Subtype.ext
    simp only [AddSubgroup.coe_add,add_mul,mul_add,smul_add]
    abel
  map_smul' r a := by
    apply Subtype.ext
    change (1/2:ℝ) • ((V:A)*(r • (a:A))+(r • (a:A))*(V:A)) =
      r • ((1/2 : ℝ) • ((V:A)*a+(a:A)*V))
    rw [smul_mul_assoc,mul_smul_comm,← smul_add,smul_comm]

theorem jordan_rate (V : selfAdjoint A) :
    jordan V ⟨1,by change star (1:A) = 1; rw [star_one]⟩ = V := by
  apply Subtype.ext
  change (1/2:ℝ) • ((V:A)*1+1*V) = (V:A)
  rw [mul_one,one_mul]
  module

theorem quantum_graph (p q : Prediction.State A) (a b : unitary A)
    (V W : selfAdjoint A) (l k : ℝ) :
    let P (u : unitary A) :=
      observe (p.along (Prediction.State.conjugate u)) (q.along (Prediction.State.conjugate u))
    coherent (P a) (jordan V) l + remainder (P a) (jordan V) l =
      coherent (P b) (jordan W) k + remainder (P b) (jordan W) k := by
  dsimp only
  exact transported _ _ (quadratic p q)
    (complete_equiv p q (Prediction.State.conjugate a))
    (complete_equiv p q (Prediction.State.conjugate b)) _ _ _ _

end SymmetryOrder.Rate
