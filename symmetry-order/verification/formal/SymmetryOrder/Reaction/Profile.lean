import SymmetryOrder.Reaction.Dust

noncomputable section

open Real

namespace SymmetryOrder.Reaction.Tail

open Cloud Intrinsic.Spherical Intrinsic.Spherical.Dust

/-!
# Smooth positive profiles with no vacuum cutoff

All radii are comoving. The centre is included by a limit. The
profile controls the number of constituents per radial label.
No upper bound is imposed.
-/

structure Profile where
  f : ℝ → ℝ
  d : ℝ → ℝ
  centre : f 0 = 0
  derivative : ∀ x, 0 ≤ x → HasDerivAt f (d x) x
  regular : ∀ x, 0 < x → DifferentiableAt ℝ d x
  inc : ∀ x, 0 < x → 0 < d x
  pos : ∀ x, 0 < x → 0 < f x

namespace Profile

variable (P : Profile)

def radius (s x : ℝ) := P.f x * root s x ^ 2
def length (s x : ℝ) := P.d x * root s x ^ 2 + 2*x*P.radius s x*U s x
def factor (s x : ℝ) := P.d x * root s x ^ 2 / P.length s x
def radial (s x : ℝ) := U s x - 3*x*P.radius s x*(U s x)^2/P.length s x

variable {s x : ℝ} (h : 0 < s) (p : 0 < x)

include h p

theorem positive : 0 < P.radius s x ∧ 0 < P.length s x := by
  obtain ⟨w,u⟩ := Dust.positive h x
  have b := P.pos _ p
  have d := P.inc _ p
  unfold length radius
  constructor <;> positivity

theorem between : 0 < P.factor s x ∧ P.factor s x < 1 := by
  obtain ⟨r,l⟩ := P.positive h p
  have q := mul_pos (P.inc _ p) (sq_pos_of_pos (Dust.positive h x).1)
  refine ⟨div_pos q l,(div_lt_one l).mpr ?_⟩
  exact lt_add_of_pos_right _ (mul_pos (mul_pos (mul_pos (by norm_num) p) r) (Dust.positive h x).2)

theorem relative :
    P.radial s x = U s x * (3*P.factor s x-1)/2 := by
  have a := (P.positive h p).2
  unfold radial factor
  field_simp
  unfold length
  ring

omit p in
theorem dt_radius :
    HasDerivAt (fun t => P.radius t x) (U s x*P.radius s x) s := by
  convert ((dt_root h x).pow 2).const_mul (P.f x) using 1
  unfold radius
  ring

theorem dx_radius :
    HasDerivAt (P.radius s) (P.length s x) x := by
  convert (P.derivative _ p.le).mul ((dx_root h x).pow 2) using 1
  simp only [length,radius,Pi.pow_apply,Nat.cast_ofNat]
  ring

theorem dt_length :
    HasDerivAt (fun t => P.length t x) (P.radial s x*P.length s x) s := by
  rw [radial,sub_mul,div_mul_cancel₀ _ (P.positive h p).2.ne']
  convert (((dt_root h x).pow 2).const_mul (P.d x)).add
    (((P.dt_radius h (x := x)).const_mul (2*x)).mul (dt_U h x)) using 1
  unfold length
  ring

theorem dt_radial :
    HasDerivAt (fun t => P.radial t x)
      (U s x^2/2-P.radial s x*U s x-(P.radial s x)^2) s := by
  have a := (P.positive h p).2
  have d := (((P.dt_radius h (x := x)).const_mul (3*x)).mul ((dt_U h x).pow 2)).div
    (P.dt_length h p) a.ne'
  convert (dt_U h x).sub d using 1
  simp only [Pi.mul_apply,Pi.pow_apply,Nat.cast_ofNat]
  unfold radial
  field_simp
  ring

theorem dx_radial : DifferentiableAt ℝ (P.radial s) x := by
  have a := (P.positive h p).2
  have r := (P.dx_radius h p).differentiableAt
  have u := (dx_U h x).differentiableAt
  have q : DifferentiableAt ℝ (P.length s) x :=
    ((P.regular _ p).mul ((dx_root h x).differentiableAt.pow 2)).add
      ((((differentiableAt_fun_id.const_mul (2:ℝ)).mul r)).mul u)
  exact u.sub (((((differentiableAt_fun_id.const_mul (3:ℝ)).mul r).mul (u.pow 2))).div q a.ne')

end Profile
end SymmetryOrder.Reaction.Tail
