import SymmetryOrder.Directional.MatterBalance
import SymmetryOrder.Directional.Transport
import SymmetryOrder.Directional.OneAxis

noncomputable section

open Real Set
open scoped Interval

namespace SymmetryOrder.Directional.Berger.Matter

open Hopf

/-!
# An exact non-vacuum transport law

The stress and shear terms can both be measured. Integration acts
on signed curvature before the absolute variation is formed.
-/

def drive (U V y L W : ℝ) := (V-U)*(3*y^2-L/2)-U*W

theorem difference (x y U V Λ L E B : ℝ) :
    2*y*(V-2*U)*y + accelU x y U V Λ L E B * V + U * accelV y U V Λ L E B =
      U*(Λ-3*psi y U V) + drive U V y L (rho E B) - V*error x y U V Λ L E B := by
  unfold accelU accelV dU dV psi drive error residual
  ring

namespace Path

def flow (p : Path) (N : ℝ → ℝ) (Λ s : ℝ) :=
  N s * p.a s^3 * drive (p.U s) (p.V s) (p.y s) (p.dust Λ s) (p.light s)

variable {p : Path} {N : ℝ → ℝ} {Λ s t : ℝ}

theorem instantaneous (p : Path) (G Λ s : ℝ) :
    energy G (p.a s) (p.b s) (p.U s) (p.V s) =
      gravity G (Λ+p.dust Λ s+p.light s) (p.a s) (p.b s) (p.U s^2) := by
  have e : residual (p.x s) (p.y s) (p.U s) (p.V s) (Λ+p.dust Λ s+p.light s) = 0 := by
    unfold dust residual
    ring
  have a := eliminate e
  unfold x y Y at a
  rw [energy,gravity,← a,abs_mul,abs_of_pos (by norm_num : (0:ℝ) < 2)]
  ring

theorem rate (h : p.On (N s) Λ s) :
    HasDerivAt (mixed p.a p.b p.U p.V)
      (N s*(p.U s*(Λ-3*mixed p.a p.b p.U p.V s) +
        drive (p.U s) (p.V s) (p.y s) (p.dust Λ s) (p.light s))) s := by
  have e := difference (p.x s) (p.y s) (p.U s) (p.V s) Λ (p.dust Λ s) (p.E s) (p.B s)
  rw [constraint,mul_zero,sub_zero] at e
  convert ((dy h).fun_pow 2).fun_add (h.hu.fun_mul h.hv) using 1
  unfold mixed
  norm_num [acc,vert,light,y] at e ⊢
  linear_combination -N s * e

theorem transport (h : p.On (N s) Λ s) :
    HasDerivAt (contrast p.a p.b p.U p.V Λ) (p.flow N Λ s) s := by
  convert (h.ha.fun_pow 3).fun_mul ((rate h).sub_const (Λ/3)) using 1
  norm_num [flow]
  ring

theorem integrate (h : ∀ r ∈ [[s,t]], p.On (N r) Λ r)
    (hn : ContinuousOn N [[s,t]]) :
    contrast p.a p.b p.U p.V Λ t = contrast p.a p.b p.U p.V Λ s +
      ∫ z in s..t, p.flow N Λ z := by
  have hc : ContinuousOn (p.flow N Λ) [[s,t]] := by
    intro r hr
    have j := h r hr
    have cu := j.hu.continuousAt.continuousWithinAt (s := [[s,t]])
    exact ((hn r hr).mul (j.ha.continuousAt.continuousWithinAt.pow 3)).mul
      (((j.hv.continuousAt.continuousWithinAt.sub cu).mul
        ((continuousWithinAt_const.mul ((dy j).continuousAt.continuousWithinAt.pow 2)).sub
          ((dust_rate j).continuousAt.continuousWithinAt.div_const 2))).sub
        (cu.mul (photon j).continuousAt.continuousWithinAt))
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt
    (fun r hr => transport (h r hr)) hc.intervalIntegrable]
  ring

theorem forecast (G : ℝ) (h : ∀ r ∈ [[s,t]], p.On (N r) Λ r)
    (hn : ContinuousOn N [[s,t]]) :
    energy G (p.a t) (p.b t) (p.U t) (p.V t) =
      peak (p.a t) (p.b t)^3 / G *
      |Λ/3 + (contrast p.a p.b p.U p.V Λ s + ∫ z in s..t, p.flow N Λ z)/p.a t^3| := by
  have e : Λ/3+(mixed p.a p.b p.U p.V t-Λ/3) = mixed p.a p.b p.U p.V t := by ring
  rw [← integrate h hn,contrast,mul_div_cancel_left₀ _ (pow_ne_zero _
    (h t right_mem_uIcc).ah.ne'),e]
  rfl

end Path

end SymmetryOrder.Directional.Berger.Matter
