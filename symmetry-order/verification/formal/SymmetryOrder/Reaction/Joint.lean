import SymmetryOrder.Reaction.Five
import SymmetryOrder.Intrinsic.QuantumSignals

noncomputable section

namespace SymmetryOrder.Reaction.Joint

open Directional Prediction Rate Intrinsic

/-!
# A geometry observable and a stress observable in the same algebra

The load uses a single self-adjoint score per setting. Its cross term
is measurable even if the components have no joint classical law.
-/

variable {A E : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
  [AddCommGroup E] [Module ℝ E]

structure Channel (A : Type*) [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A] where
  X : selfAdjoint A
  T : selfAdjoint A
  residual : ℝ
  valid : 0 ≤ residual

variable (ω : State A) (C : Channel A)

def mean := ω.ev (C.X : A)
def force := ω.ev (C.T : A)
def baseline := moment ω 1 C.X + C.residual
def noise := moment ω 1 C.T
def jordan := (moment ω 1 (C.X+C.T)-moment ω 1 C.X-moment ω 1 C.T)/2
def covariance := jordan ω C - mean ω C * force ω C

def price (a l : ℝ) :=
  moment ω 1 (C.X+l • C.T+a • Filtered.idOp A) + C.residual

theorem nn (a l : ℝ) : 0 ≤ price ω C a l :=
  add_nonneg (second_positive _ _ _) C.valid

theorem polynomial (a l : ℝ) :
    price ω C a l = baseline ω C + a^2 + 2*a*mean ω C +
      l^2*noise ω C + 2*l*jordan ω C + 2*a*l*force ω C := by
  have f : ω.ev ((l • C.T : selfAdjoint A):A) = l*ω.ev (C.T:A) :=
    scale_sa ω C.T.property l
  have q := Filtered.avg ω 1 1 l C.X C.T
  rw [one_smul] at q
  rw [price,Operator.bias,q,AddSubgroup.coe_add,map_add,f]
  unfold mean force noise jordan baseline
  ring

theorem symmetrized :
    jordan ω C = (ω.ev ((C.X:A)*C.T)+ω.ev ((C.T:A)*C.X))/2 := by
  have hx : star (C.X:A) = C.X := C.X.property
  have ht : star (C.T:A) = C.T := C.T.property
  simp only [jordan,moment,weight,star_one,ω.unit,mul_one,AddSubgroup.coe_add,
    star_add,hx,ht,add_mul,mul_add,map_add]
  ring

variable (P : Experiment E)

def S (a l : ℝ) := evenMean P (nn ω C a l) 1
def O (a l : ℝ) := oddMean P (nn ω C a l) 1

theorem formulas (a l : ℝ) :
    S ω C P a l = P.I/(1+price ω C a l) ∧
    O ω C P a l = price ω C a l * P.I/(1+price ω C a l) ∧
    S ω C P a l + O ω C P a l = P.I := by
  simpa only [S,O,one_pow,one_mul] using pair_mean P (nn ω C a l) 1

theorem reciprocal (a l : ℝ) : 1/S ω C P a l = (1+price ω C a l)/P.I := by
  rw [(formulas ω C P a l).1,one_div,inv_div]

theorem solve {i : ℝ} (p : 0 < i) (h : i = P.I) (a l : ℝ) :
    squared i (S ω C P a l) = price ω C a l := by
  rw [(formulas ω C P a l).1,← h]
  have d := add_pos_of_pos_of_nonneg one_pos (nn ω C a l)
  unfold squared
  field_simp
  ring

end SymmetryOrder.Reaction.Joint
