import SymmetryOrder.Directional.Cofactor
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv

noncomputable section

open Real Filter Set Topology
open scoped ENNReal

namespace SymmetryOrder.Directional.Hopf

open Rate Rate.Directions

/-!
# The torus leaves of a Berger three-sphere

In C² write z₁ = cos χ exp(i φ), z₂ = sin χ exp(i ψ).
The two angular coforms are α = sin χ cos χ (dφ − dψ)
and β = cos²χ dφ + sin²χ dψ. The metric is
a²(dχ² + α²) + b² β². Derivatives hold the marked vector fixed.
-/

def hor (x u v : ℝ) := sin x * cos x * (u-v)
def ver (x u v : ℝ) := cos x ^ 2 * u + sin x ^ 2 * v
def metric (a b x u v : ℝ) := (a * hor x u v)^2 + (b * ver x u v)^2
def tilt (x : ℝ) := (cos x^2 - sin x^2)/(sin x * cos x)
def twist (a b : ℝ) := b/a^2

theorem jacobian (a b x : ℝ) :
    (a*hor x 1 0)*(b*ver x 0 1) - (a*hor x 0 1)*(b*ver x 1 0) =
      a*b*sin x*cos x := by
  unfold hor ver
  linear_combination a*b*sin x*cos x * sin_sq_add_cos_sq x

theorem density (a b x : ℝ) :
    (2*π)^2 * (a*b*sin x*cos x) = 4*π * (π*a*b*sin x*cos x) := by ring

theorem horizontal (u v x : ℝ) :
    HasDerivAt (fun z => hor z u v) ((cos x^2 - sin x^2)*(u-v)) x := by
  convert ((hasDerivAt_sin x).mul (hasDerivAt_cos x)).mul_const (u-v) using 1
  ring

theorem vertical (u v x : ℝ) :
    HasDerivAt (fun z => ver z u v) (-2*hor x u v) x := by
  convert (((hasDerivAt_cos x).pow 2).mul_const u).add
    (((hasDerivAt_sin x).pow 2).mul_const v) using 1
  norm_num [hor]
  ring

theorem outward {a b x : ℝ} (ha : 0 < a) (hx : sin x * cos x ≠ 0) (u v : ℝ) :
    let m := a*hor x u v
    let n := b*ver x u v
    deriv (fun z => metric a b z u v) x / (2*a) =
      tilt x/a * m^2 - 2*twist a b*m*n := by
  have h := (((horizontal u v x).const_mul a).fun_pow 2).fun_add
    (((vertical u v x).const_mul b).fun_pow 2)
  dsimp only
  unfold metric
  rw [h.deriv]
  obtain ⟨hs,hc⟩ := mul_ne_zero_iff.mp hx
  norm_num [tilt,twist,hor,ver]
  field_simp
  ring

theorem temporal {a b : ℝ → ℝ} {t U V N : ℝ} (hn : 0 < N)
    (hu : HasDerivAt a (N*U*a t) t) (hv : HasDerivAt b (N*V*b t) t)
    (x u v : ℝ) :
    deriv (fun z => metric (a z) (b z) x u v) t / (2*N) =
      U*(a t * hor x u v)^2 + V*(b t * ver x u v)^2 := by
  have h := ((hu.mul_const (hor x u v)).fun_pow 2).fun_add
    ((hv.mul_const (ver x u v)).fun_pow 2)
  unfold metric
  rw [h.deriv]
  norm_num
  field_simp

def time (R U V : ℝ) := R • form U V 0
def space (R y d : ℝ) := R • form d 0 (-y)
def psi (y U V : ℝ) := y^2 + U*V

theorem tile (R y d U V : ℝ) :
    det (time R U V) - det (space R y d) = R^2 * psi y U V := by
  rw [time,space,determinant,determinant,psi]
  ring

theorem mass {G R : ℝ} {F : Rule} (h : Tests G R F) (y d U V : ℝ) :
    F 0 (time R U V + space R y d) (time R U V - space R y d) =
      R^3/(2*G) * psi y U V := by
  rw [h.resolve,zero_add,tile]
  ring

end SymmetryOrder.Directional.Hopf
