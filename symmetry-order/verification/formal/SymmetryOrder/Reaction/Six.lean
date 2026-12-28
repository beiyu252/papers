import SymmetryOrder.Reaction.Joint

noncomputable section

namespace SymmetryOrder.Reaction.Joint

open Prediction Rate Intrinsic

/-!
# Six settings with the device coupled throughout
-/

structure Data where
  x : ℝ
  y : ℝ
  z : ℝ
  p : ℝ
  q : ℝ
  r : ℝ

namespace Data

def ref (D : Data) := 2 / (1/D.p + 1/D.q - 2/D.x)
def a (D : Data) := squared D.ref D.x
def b (D : Data) := squared D.ref D.y
def c (D : Data) := squared D.ref D.z
def cross (D : Data) := (D.a-D.b)/4
def noise (D : Data) := (2*D.c-3*D.a+D.b)/6
def base (D : Data) := (D.a+D.b)/2 - D.noise
def pos (D : Data) := (squared D.ref D.p-squared D.ref D.q)/4
def neg (D : Data) := (squared D.ref D.r-D.b-1)/2
def mean (D : Data) := (D.pos+D.neg)/2
def force (D : Data) := (D.pos-D.neg)/2
def covariance (D : Data) := D.cross-D.mean*D.force
def fluctuation (D : Data) := D.base-D.mean^2
def variance (D : Data) := D.noise-D.force^2

end Data

variable {A E : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
  [AddCommGroup E] [Module ℝ E]
  (ω : State A) (C : Channel A) (P : Experiment E)

def emit : Data :=
  let s := S ω C P
  ⟨s 0 1,s 0 (-1),s 0 2,s 1 1,s (-1) 1,s 1 (-1)⟩

variable (h : 0 < P.I)
include h

theorem reference : (emit ω C P).ref = P.I := by
  let s := S ω C P
  change 2 / (1/s 1 1 + 1/s (-1) 1 - 2/s 0 1) = _
  rw [show 2/s 0 1 = 2*(1/s 0 1) by ring]
  unfold s
  rw [reciprocal,reciprocal,reciprocal]
  rw [show (1+price ω C 1 1)/P.I+(1+price ω C (-1) 1)/P.I-
    2*((1+price ω C 0 1)/P.I) = 2/P.I by simp only [polynomial]; ring]
  field_simp

theorem values :
    let D := emit ω C P
    D.cross = jordan ω C ∧ D.noise = noise ω C ∧ D.base = baseline ω C ∧
    D.mean = mean ω C ∧ D.force = force ω C := by
  have e := reference ω C P h
  have f := solve ω C P h (rfl : P.I = P.I)
  dsimp only
  simp only [Data.cross,Data.base,Data.noise,Data.mean,Data.force,
    Data.pos,Data.neg,Data.a,Data.b,Data.c,e]
  simp only [emit,f,polynomial]
  refine ⟨?_,?_,?_,?_,?_⟩ <;> ring

theorem extracted :
    let D := emit ω C P
    D.covariance = covariance ω C ∧ D.fluctuation =
      Operator.variance ω C.X + C.residual ∧ D.variance = Operator.variance ω C.T := by
  obtain ⟨x,y,z,m,n⟩ := values ω C P h
  simp only [Data.covariance,Data.fluctuation,Data.variance,x,y,z,m,n,
    covariance,Operator.variance,baseline,mean,force,noise]
  exact ⟨trivial,by ring,trivial⟩

end SymmetryOrder.Reaction.Joint
