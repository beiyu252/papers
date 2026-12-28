import SymmetryOrder.Intrinsic.Principal
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Inv

noncomputable section

open Real Set Topology Filter

namespace SymmetryOrder.Intrinsic.Homogeneous

/-!
# FLRW work from a geometric balance and the spatial field equation

The proper expansion speed u and its proper derivative g may vary.
The lapse need not be constant. Pressure includes any cosmological
term moved to the matter side. The continuity equation is not used.
-/

def total (G k V K : ℝ) (a u : ℝ → ℝ) (t : ℝ) :=
  spatialLaw G k V 1 (a t) (a t) (a t) (u t) (u t) (u t)
    (diagonal (K/a t^2) (K/a t^2) (K/a t^2))

def volume (V : ℝ) (a : ℝ → ℝ) (t : ℝ) := V*a t^3

variable {k G V K t N g p : ℝ} {a u : ℝ → ℝ}

theorem identity (hk : 0 ≤ k) (ha : 0 < a t) :
    total G k V K a u t = 3*V*a t*|K+u t^2|/(8*π*G) := by
  simpa only [total,div_one] using
    friedmann hk ha (by norm_num : (0:ℝ)<1) G V K (u t)

theorem work (hg : 0 < G) (hk : 0 ≤ k)
    (a' : HasDerivAt a (N*u t) t) (u' : HasDerivAt u (N*g) t)
    (ha : 0 < a t) (q : ∀ᶠ s in 𝓝 t, 0 ≤ K+u s^2)
    (field : 2*a t*g+u t^2+K = -8*π*G*p*a t^2) :
    HasDerivAt (volume V a) (3*V*a t^2*N*u t) t ∧
    HasDerivAt (total G k V K a u) (-p * (3*V*a t^2*N*u t)) t := by
  have r : total G k V K a u =ᶠ[𝓝 t]
      (fun s => (3*V*a s)*(K+u s^2)/(8*π*G)) := by
    filter_upwards [q,a'.continuousAt.eventually (lt_mem_nhds ha)] with s h m
    rw [identity hk m,abs_of_nonneg h]
  constructor
  · convert (a'.pow 3).const_mul V using 1
    norm_num [volume]
    ring
  have d := ((a'.const_mul (3*V)).mul ((u'.pow 2).const_add K)).div_const (8*π*G)
  apply HasDerivAt.congr_of_eventuallyEq _ r
  convert d using 1
  norm_num
  field_simp
  linear_combination -V*N*u t*field

theorem sphere (hk : 0 ≤ k) (ha : 0 < a t) :
    total G k (2*π^2) 1 a u t = 3*π*a t*(1+u t^2)/(4*G) := by
  rw [identity hk ha,abs_of_pos (by positivity)]
  by_cases h : G = 0
  · simp [h]
  field_simp
  norm_num

end SymmetryOrder.Intrinsic.Homogeneous
