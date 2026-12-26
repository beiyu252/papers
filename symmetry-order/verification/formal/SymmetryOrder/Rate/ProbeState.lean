import SymmetryOrder.Rate.TimeSlice

noncomputable section

namespace SymmetryOrder.Rate.Test

open Prediction

/-!
# Testing a time slice with arbitrarily weak preparations

No trace, density operator, compactness or bounded inverse is
required. H is a self-adjoint score with zero expectation in p.
Sandwich p by 1±tH and normalize. Both states have the same
denominator even when H does not commute with the tested score.
-/

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
    (p : State A) (H : selfAdjoint A)

def meanZero : Prop := p.ev H = 0

def noise (X : selfAdjoint A) := p.ev ((X:A)*X)

def extra (X : selfAdjoint A) := p.ev ((H:A)*((X:A)*X)*H)

def denominator (t : ℝ) := 1+t^2*noise p H

def filter (t : ℝ) := (1:A)+t • (H:A)

omit [Algebra ℝ A] [StarModule ℝ A] in
theorem cost (X : selfAdjoint A) : 0 ≤ noise p X := p.quadratic X

omit [Algebra ℝ A] [StarModule ℝ A] in
theorem positive (X : selfAdjoint A) : 0 ≤ extra p H X := by
  have he := p.positive ((X:A)*H)
  simpa only [star_mul,show star (H:A) = H from H.property,
    show star (X:A) = X from X.property,mul_assoc,extra] using he

omit [Algebra ℝ A] [StarModule ℝ A] in
theorem pos (t : ℝ) : 0 < denominator p H t :=
  add_pos_of_pos_of_nonneg one_pos (mul_nonneg (sq_nonneg t) (cost p H))

theorem fixed (t : ℝ) : star (filter H t) = filter H t := by
  rw [filter,star_add,star_one,star_smul,star_trivial,show star (H:A) = H from H.property]

theorem formula {x : A} (hx : star x = x) (t : ℝ) :
    p.ev (filter H t*x*filter H t) =
      p.ev x + t*p.ev ((H:A)*x+x*H) + t^2*p.ev ((H:A)*x*H) := by
  have a : star ((H:A)*x+x*H) = (H:A)*x+x*H := by
    rw [star_add,star_mul,star_mul,hx,show star (H:A) = H from H.property,add_comm]
  have b : star ((H:A)*x*H) = (H:A)*x*H := by
    rw [star_mul,star_mul,hx,show star (H:A) = H from H.property,mul_assoc]
  have e : filter H t*x*filter H t = x+t • ((H:A)*x+x*H) + t^2 • ((H:A)*x*H) := by
    simp only [filter,add_mul,mul_add,one_mul,mul_one,smul_mul_assoc,mul_smul_comm,
      smul_smul,smul_add,sq]
    abel
  rw [e,map_add,map_add,scale_sa p a,scale_sa p b]

variable {H} (h : meanZero p H)

def state (h : meanZero p H) (t : ℝ) : State A where
  ev := {
    toFun x := p.ev (filter H t*x*filter H t)/denominator p H t
    map_zero' := by simp
    map_add' := by intro x y; rw [mul_add,add_mul,map_add,add_div]
  }
  unit := by
    change p.ev (filter H t*1*filter H t)/denominator p H t = _
    rw [formula p H (star_one A),p.unit,mul_one,one_mul,map_add,show p.ev H = 0 from h]
    simp only [add_zero,mul_zero]
    exact div_self (pos p H t).ne'
  positive x := by
    change 0 ≤ p.ev (filter H t*(star x*x)*filter H t)/denominator p H t
    have he := p.positive (x*filter H t)
    rw [star_mul,fixed] at he
    simp only [mul_assoc] at he ⊢
    exact div_nonneg he (pos p H t).le

def weak (h : meanZero p H) (t : ℝ) :=
  observe (state p h t) (state p h (-t))

include h
theorem score (t : ℝ) (X : selfAdjoint A) :
    denominator p H t * (weak p h t).trial.gain X =
      2*t*p.ev ((H:A)*X+(X:A)*H) - noise p X - t^2*extra p H X := by
  let f (t : ℝ) (x : A) := p.ev (filter H t*x*filter H t)/denominator p H t
  change denominator p H t * (2*((f t X - f (-t) X)/2) -
    (f t ((X:A)*X)+f (-t) ((X:A)*X))/2) = _
  have e : star ((X:A)*X) = (X:A)*X := by rw [star_mul,show star (X:A) = X from X.property]
  have a : star (X:A) = X := X.property
  have b : denominator p H (-t) = denominator p H t := by simp [denominator]
  simp only [f,formula p H a,formula p H e,b,noise,extra]
  have hp := pos p H t
  field_simp
  ring

end SymmetryOrder.Rate.Test
