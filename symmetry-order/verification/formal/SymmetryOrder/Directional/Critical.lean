import SymmetryOrder.Directional.Power

noncomputable section

open Real Set Filter Topology
open scoped Interval ENNReal

namespace SymmetryOrder.Directional.Berger.Output

open Hopf

/-!
# The two types of stationary vacuum events

At zero cosmological constant the signed power has two factors.
Only the product with the signed curvature decides the type of
extremum of its magnitude. Its slope at either root is negative.
-/

def level (a b U V : ℝ → ℝ) (t : ℝ) :=
  mixed a b U V t + 2*(Y a b t)^2

def testField (a b U V : ℝ → ℝ) (t : ℝ) :=
  mixed a b U V t * (V t-U t) * level a b U V t

theorem product (y U V : ℝ) :
    power y U V 0 0 0 = 3/2*(V-U)*(psi y U V+2*y^2) := by
  unfold power
  ring

variable {a b U V : ℝ → ℝ} {n s G : ℝ}

theorem ledger (G : ℝ) (h : At a b U V n 0 s) :
    HasDerivAt (fun t => signed G a b U V t ^ 2)
      ((3*n*(factor G a b s)^2)*testField a b U V s) s := by
  convert (vacuum G h).fun_pow 2 using 1
  norm_num [product,testField,signed,level,mixed]
  ring

theorem level_rate (h : At a b U V n 0 s) :
    HasDerivAt (level a b U V)
      (n*(-3*U s*level a b U V s+(7*V s-5*U s)*(Y a b s)^2)) s := by
  convert (Berger.rate (N := fun _ => n) h).fun_add ((h.dy.fun_pow 2).const_mul 2) using 1
  norm_num [level]
  ring

theorem same_rate {x y u v : ℝ} (hy : 0 < y)
    (c : residual x y u v 0 = 0) (e : v-u = 0) :
    0 < psi y u v ∧ dV y u v 0 - dU x y u v 0 < 0 := by
  obtain rfl := sub_eq_zero.mp e
  unfold residual at c
  unfold psi dV dU
  constructor
  · nlinarith [sq_pos_of_pos hy]
  nlinarith [sq_pos_of_pos hy]

theorem opposite {y u v : ℝ} (hy : 0 < y) (e : psi y u v+2*y^2 = 0) :
    psi y u v < 0 ∧ 0 < (v-u)*(7*v-5*u) := by
  constructor
  · nlinarith [sq_pos_of_pos hy]
  unfold psi at e
  nlinarith [sq_nonneg u,sq_nonneg v,sq_pos_of_pos hy]

theorem factors (a b U V : ℝ → ℝ) (s : ℝ) :
    power (Y a b s) (U s) (V s) 0 0 0 = 0 ↔ V s-U s = 0 ∨ level a b U V s = 0 := by
  rw [product,level,mixed,mul_eq_zero,mul_eq_zero]
  norm_num

theorem descends (h : At a b U V n 0 s)
    (z : V s-U s = 0 ∨ level a b U V s = 0) :
    mixed a b U V s ≠ 0 ∧ testField a b U V s = 0 ∧
    ∃ r, r < 0 ∧ HasDerivAt (testField a b U V) r s := by
  have hn := h.lapse
  have hy : 0 < Y a b s := by
    have ha := h.horizontal
    have hb := h.vertical
    unfold Y twist
    positivity
  have d := ((Berger.rate (N := fun _ => n) h).fun_mul
    (h.hv.fun_sub h.hu)).fun_mul (level_rate h)
  rcases z with e|e
  · obtain ⟨pos,lt⟩ := same_rate hy h.constraint e
    change 0 < mixed a b U V s at pos
    have hl : 0 < level a b U V s := by unfold level; positivity
    refine ⟨pos.ne',by simp only [testField,e,mul_zero,zero_mul],_,?_,d⟩
    rw [e,mul_zero,zero_add,mul_zero,zero_mul,add_zero,← mul_sub]
    exact mul_neg_of_neg_of_pos (mul_neg_of_pos_of_neg pos (mul_neg_of_pos_of_neg hn lt)) hl
  · have neg := opposite hy (show psi (Y a b s) (U s) (V s)+2*(Y a b s)^2 = 0 from e)
    change mixed a b U V s < 0 ∧ _ at neg
    refine ⟨neg.1.ne,by simp only [testField,e,mul_zero],_,?_,d⟩
    rw [e,mul_zero,zero_add,mul_zero,zero_add]
    convert mul_neg_of_neg_of_pos neg.1
      (mul_pos hn (mul_pos neg.2 (sq_pos_of_pos hy))) using 1
    ring

end SymmetryOrder.Directional.Berger.Output
