import SymmetryOrder.Intrinsic.Rays

noncomputable section

open scoped InnerProductSpace ComplexConjugate

namespace SymmetryOrder.Intrinsic.Exchange

open Prediction Rate

/-!
# Orthogonal inputs attain the full score

The reflection is an explicit two-outcome predictor. No optimizer
is assumed to exist in the converse for the output states.
-/

variable {A : Type*} [CStarAlgebra A]

theorem risk (p q : State A) (x : selfAdjoint A) :
    1 - (State.trial p q).gain x =
    (p.ev (star (1-(x:A))*(1-x)) + q.ev (star (1+(x:A))*(1+x)))/2 := by
  rw [star_sub,star_add,star_one,show star (x:A) = x from x.property]
  exact State.risk_eq p q x

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]

def rank (u : Ray E) : Op E := (innerSL ℂ (u:E)).smulRight (u:E)

omit [CompleteSpace E] in
theorem image (u : Ray E) (x : E) : rank u x = ⟪(u:E),x⟫_ℂ • (u:E) := rfl

theorem hermitian (u : Ray E) : star (rank u) = rank u := by
  apply ContinuousLinearMap.ext
  intro x
  apply ext_inner_left ℂ
  intro y
  rw [move,image,image,inner_smul_left,inner_smul_right,inner_conj_symm,mul_comm]

def mirror (u : Ray E) : selfAdjoint (Op E) :=
  ⟨rank u+rank u-1,by
    change star _ = _
    rw [star_sub,star_add,hermitian,star_one]⟩

theorem perfect (u v : Ray E) (h : ⟪(u:E),(v:E)⟫_ℂ = 0) :
    (observe (ray u) (ray v)).I = 1/2 := by
  have a : (1-(mirror u:Op E)) u = 0 := by
    simp [mirror,image,value]
  have b : (1+(mirror u:Op E)) v = 0 := by
    simp [mirror,image,h]
  have e := risk (ray u) (ray v) (mirror u)
  rw [ray_sq,ray_sq,a,b,norm_zero] at e
  apply le_antisymm (Experiment.bounds _).2
  change 1/2 ≤ (State.trial (ray u) (ray v)).total / 2
  linarith [(State.trial (ray u) (ray v)).universal (mirror u)]

end SymmetryOrder.Intrinsic.Exchange
