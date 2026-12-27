import SymmetryOrder.Directional.MatterPath

noncomputable section

open Real Set
open scoped Interval

namespace SymmetryOrder.Directional.Berger.Matter

namespace Path

/-!
# Consequences for the sources

The separate density equations follow from differentiating the
constraint and from the two source-free Maxwell equations.
-/

variable {p : Path} {N Λ s : ℝ} (h : p.On N Λ s)

include h

theorem photon : HasDerivAt p.light (N*(-4*p.U s*p.light s)) s := by
  convert ((h.he.fun_pow 2).fun_add (h.hm.fun_pow 2)).div_const 2 using 1
  norm_num [light,de,db,rho]
  ring

theorem dust_rate :
    HasDerivAt (p.dust Λ) (N*(-(2*p.U s+p.V s)*p.dust Λ s)) s := by
  have he := divergence (p.x s) (p.y s) (p.U s) (p.V s) Λ (p.dust Λ s) (p.E s) (p.B s)
  rw [constraint,work,mul_zero,sub_zero] at he
  have hi := (((( (dx h).fun_pow 2).const_mul 4).fun_sub ((dy h).fun_pow 2)).fun_add
    (h.hu.fun_pow 2)).fun_add ((h.hu.const_mul 2).fun_mul h.hv)
  convert (hi.sub_const Λ).fun_sub (photon h) using 1
  norm_num [acc,vert,light]
  linear_combination -N * he

theorem comoving :
    HasDerivAt (fun t => p.a t^2 * p.b t * p.dust Λ t) 0 s ∧
    HasDerivAt (fun t => p.a t^4 * p.light t) 0 s := by
  constructor
  · convert ((h.ha.fun_pow 2).fun_mul h.hb).fun_mul (dust_rate h) using 1
    norm_num
    ring
  · convert (h.ha.fun_pow 4).fun_mul (photon h) using 1
    norm_num
    ring

end Path

end SymmetryOrder.Directional.Berger.Matter
