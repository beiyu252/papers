import SymmetryOrder.Intrinsic.DustProfile

noncomputable section

open Real Set Filter Topology

namespace SymmetryOrder.Intrinsic.Spherical.Dust

/-!
# Differentiating the two measured length scales

No field equation is used in the derivatives. A radial ruler has
proper length A per unit label. An angular ruler has length R per
unit angle on a great circle.
-/

variable {t x : ℝ} (h : 0 < t)
include h

theorem dt_root (x : ℝ) :
    HasDerivAt (fun t => root t x) (root t x*U t x/2) t := by
  have p : 0 < t+x^2 := by positivity
  have j := ((hasDerivAt_id' t).add_const (x^2)).rpow_const (p := (1:ℝ)/3) (Or.inl p.ne')
  rw [rpow_sub_one p.ne'] at j
  convert j using 1
  unfold root U
  simp only [div_eq_mul_inv,mul_inv_rev]
  ring

theorem dx_root (x : ℝ) :
    HasDerivAt (root t) (x*root t x*U t x) x := by
  have p : 0 < t+x^2 := by positivity
  have j := (((hasDerivAt_id' x).pow 2).const_add t).rpow_const
    (p := (1:ℝ)/3) (Or.inl p.ne')
  simp only [Pi.pow_apply,rpow_sub_one p.ne'] at j
  convert j using 1
  unfold root U
  simp only [div_eq_mul_inv,mul_inv_rev]
  ring

theorem dt_U (x : ℝ) :
    HasDerivAt (fun t => U t x) (-(3/2)*U t x^2) t := by
  have p : 0 < t+x^2 := by positivity
  have e := (hasDerivAt_const t (2:ℝ)).div
    (((hasDerivAt_id' t).add_const (x^2)).const_mul 3)
    (by change 3*(t+x^2) ≠ 0; positivity)
  convert e using 1
  unfold U
  field_simp
  ring

theorem dx_U (x : ℝ) :
    HasDerivAt (U t) (-3*x*U t x^2) x := by
  have p : 0 < t+x^2 := by positivity
  have e := (hasDerivAt_const x (2:ℝ)).div
    ((((hasDerivAt_id' x).pow 2).const_add t).const_mul 3)
    (by change 3*(t+x^2) ≠ 0; positivity)
  convert e using 1
  simp only [U,Pi.pow_apply,Nat.cast_ofNat]
  field_simp
  ring

theorem dt_R (x : ℝ) :
    HasDerivAt (fun t => R t x) (U t x*R t x) t := by
  convert ((dt_root h x).pow 2).const_mul (shape x) using 1
  unfold R
  ring

theorem dx_R (x : ℝ) : HasDerivAt (R t) (A t x) x := by
  convert (profile x).mul ((dx_root h x).pow 2) using 1
  simp only [A,R,Pi.pow_apply,Nat.cast_ofNat]
  ring

variable (k : 0 < x)
include k

theorem product : H t x * A t x = U t x * A t x - 3*x*R t x*U t x^2 := by
  have a := (geometry h k).2
  rw [H,sub_mul,div_mul_cancel₀ _ a.ne']

theorem dt_A : HasDerivAt (fun t => A t x) (H t x * A t x) t := by
  rw [product h k]
  convert (((dt_root h x).pow 2).const_mul (slope x)).add
    (((dt_R h x).const_mul (2*x)).mul (dt_U h x)) using 1
  unfold A
  ring

theorem dt_H :
    HasDerivAt (fun t => H t x) ((U t x)^2/2 - H t x*U t x - (H t x)^2) t := by
  have a := (geometry h k).2
  have d := ((((dt_R h x).const_mul (3*x)).mul ((dt_U h x).pow 2))).div
    (dt_A h k) a.ne'
  convert (dt_U h x).sub d using 1
  simp only [Pi.mul_apply,Pi.pow_apply,Nat.cast_ofNat]
  unfold H
  field_simp
  ring

theorem dt_B :
    HasDerivAt (fun t => B t x) (-U t x * B t x) t := by
  have r := (geometry h k).1
  convert (dt_R h x).inv r.ne' using 1
  unfold B
  field_simp

theorem dx_B :
    HasDerivAt (B t) (A t x * (-(B t x)^2)) x := by
  have r := (geometry h k).1
  convert (dx_R h x).inv r.ne' using 1
  unfold B
  field_simp

theorem tilt : A t x*((H t x-U t x)*B t x) = -3*x*U t x^2 := by
  obtain ⟨r,a⟩ := geometry h k
  rw [H,B]
  field_simp
  ring

end SymmetryOrder.Intrinsic.Spherical.Dust
