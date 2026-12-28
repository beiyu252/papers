import SymmetryOrder.Intrinsic.Principal

noncomputable section

open Real

namespace SymmetryOrder.Intrinsic

open Directional.Axes (Six square)

/-!
# What a change of length scale can and cannot fix

A physical homothety rescales the trace and the square root of the
spread together. A fixed positive bias introduces a curvature scale.
-/

variable {k b m v : ℝ}

theorem similarity (hb : 0 < b) (k m v : ℝ) :
    response (b*k) (b*m) (b^2*v) = b * response k m v := by
  rw [response,response,abs_mul,abs_of_pos hb,← mul_add,mul_pow,← mul_add,
    sqrt_mul (sq_nonneg _),sqrt_sq hb.le,mul_sub]

theorem scale_free (hk : 0 ≤ k) (hv : 0 < v) (m : ℝ) (hb : 1 < b) :
    response k (b*m) (b^2*v) = b * response k m v ↔ k = 0 := by
  have p : 0 < b := one_pos.trans hb
  constructor
  · intro h
    by_contra n
    have a := mul_lt_mul_of_pos_right hb (lt_of_le_of_ne hk (Ne.symm n))
    rw [one_mul] at a
    have s := drift hk a (by positivity : 0 < b^2*v) (b*m)
    rw [similarity p,h] at s
    exact lt_irrefl _ s
  rintro rfl
  simpa only [mul_zero] using similarity p 0 m v

theorem volume_scale {G L : ℝ} (hL : 0 < L) (V k m v : ℝ) :
    (L^3*V)*charge G ((1/L^2)*k) ((1/L^2)*m) ((1/L^2)^2*v) =
      L*(V*charge G k m v) := by
  rw [charge,charge,similarity (by positivity : 0 < 1/L^2)]
  have w : L^3*(1/L^2) = L := by field_simp
  generalize response k m v = r
  linear_combination V*r/(8*π*G)*w

theorem nonunique {G k j : ℝ} (hg : 0 < G) (hj : 0 ≤ j) (hk : j < k)
    (B : Six ℝ) (h : 0 < spread B) :
    instrument square G j ∧ instrument square G k ∧
    (∀ m : ℝ, charge G j m 0 = charge G k m 0) ∧ density G k B < density G j B := by
  refine ⟨realizable hg hj,realizable hg (hj.trans hk.le),?_,?_⟩
  · intro m
    rw [charge,charge,isotropic _ hj,isotropic _ (hj.trans hk.le)]
  exact div_lt_div_of_pos_right (drift hj hk h _) (by positivity)

end SymmetryOrder.Intrinsic
