import SymmetryOrder.Rate.Motion

noncomputable section

open Real Set
open scoped ENNReal

namespace SymmetryOrder.Rate.Shape.Sharp

/-!
# A four-visit history tailored to a fixed rod

At t = 0, π, 2π and 3π the slice is round. There are two
opposite shears and two isotropic visits. The parameter L is the
projection of the chosen rod onto the trace-free deformation.
-/

structure Rod where
  L : ℝ
  ε : ℝ
  orientation : L ∈ Icc (-2:ℝ) 1
  positive : 0 < ε
  small : ε ≤ 1/1000

namespace Rod

variable (w : Rod)

def J (t : ℝ) := (cos t-cos (t/2)+sin (t/2))/2
def J₁ (t : ℝ) := (-sin t+sin (t/2)/2+cos (t/2)/2)/2
def J₂ (t : ℝ) := (-cos t+cos (t/2)/4-sin (t/2)/4)/2
def M (t : ℝ) := (1+cos (t/2)+sin (t/2))/2
def M₁ (t : ℝ) := (-sin (t/2)+cos (t/2))/4
def M₂ (t : ℝ) := (-cos (t/2)-sin (t/2))/8

def envelope (t : ℝ) := 1+w.L/2*J t
def env₁ (t : ℝ) := w.L/2*J₁ t
def env₂ (t : ℝ) := w.L/2*J₂ t

def a (t : ℝ) := 1+w.ε*(sin (2*t)*w.envelope t)
def a₁ (t : ℝ) := w.ε*(2*cos (2*t)*w.envelope t+sin (2*t)*w.env₁ t)
def a₂ (t : ℝ) := w.ε*(-4*sin (2*t)*w.envelope t+4*cos (2*t)*w.env₁ t+sin (2*t)*w.env₂ t)
def b (t : ℝ) := w.ε*(sin t*M t)
def b₁ (t : ℝ) := w.ε*(cos t*M t+sin t*M₁ t)
def b₂ (t : ℝ) := w.ε*(-sin t*M t+2*cos t*M₁ t+sin t*M₂ t)

theorem harmonics (t : ℝ) :
    HasDerivAt J (J₁ t) t ∧ HasDerivAt J₁ (J₂ t) t ∧
    HasDerivAt M (M₁ t) t ∧ HasDerivAt M₁ (M₂ t) t := by
  have c := hasDerivAt_cos t
  have s := hasDerivAt_sin t
  have d := (hasDerivAt_id' t).div_const (2:ℝ)
  refine ⟨?_,?_,?_,?_⟩
  · apply (((c.sub d.cos).add d.sin).div_const 2).congr_deriv
    unfold J₁
    ring
  · apply (((s.neg.add (d.sin.div_const 2)).add (d.cos.div_const 2)).div_const 2).congr_deriv
    unfold J₂
    ring
  · apply ((((d.cos).const_add 1).add d.sin).div_const 2).congr_deriv
    unfold M₁
    ring
  · apply ((d.sin.neg.add d.cos).div_const 4).congr_deriv
    unfold M₂
    ring

theorem jet (t : ℝ) :
    HasDerivAt w.a (w.a₁ t) t ∧ HasDerivAt w.a₁ (w.a₂ t) t ∧
    HasDerivAt w.b (w.b₁ t) t ∧ HasDerivAt w.b₁ (w.b₂ t) t := by
  obtain ⟨p,q,r,s⟩ := harmonics t
  have f : HasDerivAt w.envelope (w.env₁ t) t := (p.const_mul _).const_add _
  have g : HasDerivAt w.env₁ (w.env₂ t) t := q.const_mul _
  have d := (hasDerivAt_id' t).const_mul (2:ℝ)
  have h := hasDerivAt_sin t
  have k := hasDerivAt_cos t
  refine ⟨?_,?_,(h.mul r).const_mul _,?_⟩
  · apply (((d.sin.mul f).const_mul w.ε).const_add 1).congr_deriv
    unfold a₁
    ring
  · apply (((((d.cos).const_mul 2).mul f).add (d.sin.mul g)).const_mul w.ε).congr_deriv
    unfold a₂
    ring
  · apply (((k.mul r).add (h.mul s)).const_mul w.ε).congr_deriv
    unfold b₂
    ring

end Rod

end SymmetryOrder.Rate.Shape.Sharp
