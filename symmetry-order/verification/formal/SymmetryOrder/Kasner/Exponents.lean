import SymmetryOrder.Directional.Gains

noncomputable section

open Real Set

namespace SymmetryOrder.Kasner

/-!
# A marked triaxial vacuum sector

On a unit rectangular three-torus, p and r are the increasing powers,
in that order. The contracting y direction has power q. These marks
are fixed for the entire experiment. Time is positive proper time.
-/

@[ext] structure Powers where
  p : ℝ
  q : ℝ
  r : ℝ
  pos : 0 < p
  neg : q < 0
  order : p < r
  trace : p+q+r = 1
  squares : p^2+q^2+r^2 = 1

def den (u : ℝ) := u^2+u+1

theorem den_pos (u : ℝ) : 0 < den u := by
  unfold den
  nlinarith [sq_nonneg (2*u+1)]

def family (u : ℝ) (h : 1 < u) : Powers where
  p := (u+1)/den u
  q := -u/den u
  r := u*(u+1)/den u
  pos := div_pos (by linarith) (den_pos u)
  neg := div_neg_of_neg_of_pos (by linarith) (den_pos u)
  order := (div_lt_div_iff_of_pos_right (den_pos u)).2 (by nlinarith)
  trace := by have := den_pos u; field_simp; unfold den; ring
  squares := by have := den_pos u; field_simp; unfold den; ring

namespace Powers

variable (P : Powers)

theorem pair : P.p*P.q + P.q*P.r + P.r*P.p = 0 := by
  nlinarith only [congrArg (fun z : ℝ => z^2) P.trace,P.squares]

theorem positive : 0 < P.r := P.pos.trans P.order

theorem small : P.r < 1 := by
  nlinarith only [P.squares,sq_pos_of_pos P.pos,sq_nonneg P.q]

theorem sum : P.p+P.r = 1-P.q := by linarith only [P.trace]

theorem product : P.p*P.r = P.q^2-P.q := by
  linear_combination P.pair - P.q * P.trace

theorem difference : P.r-P.p = √((1-P.q)*(1+3*P.q)) := by
  have h : (1-P.q)*(1+3*P.q) = (P.r-P.p)^2 := by
    nlinarith only [congrArg (fun z : ℝ => z^2) P.sum,P.product]
  rw [h,sqrt_sq (sub_nonneg.mpr P.order.le)]

theorem roots :
    P.p = (1-P.q-√((1-P.q)*(1+3*P.q)))/2 ∧
    P.r = (1-P.q+√((1-P.q)*(1+3*P.q)))/2 := by
  rw [← P.difference]
  constructor <;> linarith only [P.sum]

def det := P.p*P.q*P.r

theorem value : P.det = P.q^3-P.q^2 := by
  unfold det
  linear_combination P.q * P.product

theorem cubic {x y : ℝ} (hx : x < 0) (hy : y < 0)
    (h : x^3-x^2 = y^3-y^2) : x = y := by
  have pos : 0 < x^2 + x*y + y^2 - x - y := by
    linarith only [hx,hy,sq_nonneg x,sq_nonneg y,mul_pos_of_neg_of_neg hx hy]
  have e : (x-y)*(x^2+x*y+y^2-x-y) = 0 := by linear_combination h
  exact sub_eq_zero.mp ((mul_eq_zero.mp e).resolve_right pos.ne')

theorem det_injective : Function.Injective det := by
  intro A B h
  have he : A.q = B.q := cubic A.neg B.neg (A.value.symm.trans (h.trans B.value))
  apply Powers.ext
  · rw [A.roots.1,B.roots.1,he]
  · exact he
  · rw [A.roots.2,B.roots.2,he]

end Powers

theorem parameter {u : ℝ} (h : 1 < u) :
    (family u h).r / (family u h).p = u := by
  have := den_pos u
  have e : 0 < u+1 := by linarith
  simp only [family]
  field_simp

end SymmetryOrder.Kasner
