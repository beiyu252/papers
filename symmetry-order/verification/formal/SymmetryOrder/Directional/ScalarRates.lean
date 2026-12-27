import SymmetryOrder.Directional.VacuumFlow
import SymmetryOrder.Directional.OneAxis

noncomputable section

open Real Set Filter Topology

namespace SymmetryOrder.Directional.Berger.Trace

open Hopf

/-!
# Evolution equations for the mean, shear and scalar record

Time is proper time. The two squared inverse lengths are independent
off a round section. The round condition is imposed only at the event.
-/

abbrev Solution (v : Orbit) (s : ℝ) := At v.a v.b v.U v.V 1 0 s

def h (v : Orbit) (s : ℝ) := (2*v.U s+v.V s)/3
def z (v : Orbit) (s : ℝ) := (v.U s-v.V s)/3
def X (v : Orbit) (s : ℝ) := (1/v.a s)^2
def Y₂ (v : Orbit) (s : ℝ) := (Y v.a v.b s)^2
def w (v : Orbit) (s : ℝ) := z v s^2
def A (v : Orbit) (s : ℝ) := Y₂ v s-X v s
def B (v : Orbit) (s : ℝ) := 4*Y₂ v s-X v s
def m (v : Orbit) (s : ℝ) := z v s*A v s
def Q (v : Orbit) (s : ℝ) := h v s^2+4/5*w v s

theorem measured (v : Orbit) (s : ℝ) :
    Axes.square (Axes.read (Hopf.principal 1 (v.U s) (v.V s))) = Q v s := by
  rw [Axes.split]
  simp only [Q,h,w,z,Axes.shear,Axes.frobenius,Axes.theta,Hopf.principal,Axes.p0,Axes.p1,
    Axes.p2,Axes.p3,Axes.p4,Axes.p5]
  ring

variable {v : Orbit} {s : ℝ} (e : Solution v s)

def h₁ (v : Orbit) (s : ℝ) := -h v s^2-2*w v s
def z₁ (v : Orbit) (s : ℝ) := 4/3*A v s-3*h v s*z v s
def X₁ (v : Orbit) (s : ℝ) := -2*(h v s+z v s)*X v s
def Y₁ (v : Orbit) (s : ℝ) := -2*(h v s+4*z v s)*Y₂ v s

include e

theorem mean_rate : HasDerivAt (h v) (h₁ v s) s := by
  have c := e.constraint
  unfold residual at c
  convert (((e.hu.const_mul 2).fun_add e.hv).div_const 3) using 1
  unfold h₁ h w z dU dV
  linear_combination 2/3 * c

theorem shear_rate : HasDerivAt (z v) (z₁ v s) s := by
  convert (e.hu.fun_sub e.hv).div_const 3 using 1
  unfold z₁ h z A X Y₂ dU dV
  ring

theorem x_rate : HasDerivAt (X v) (X₁ v s) s := by
  convert e.dx.fun_pow 2 using 1
  norm_num [X₁,X,h,z]
  ring

theorem y_rate : HasDerivAt (Y₂ v) (Y₁ v s) s := by
  convert e.dy.fun_pow 2 using 1
  norm_num [Y₁,Y₂,h,z]
  ring

theorem round (r : v.a s = v.b s) :
    0 < X v s ∧ Y₂ v s = X v s ∧ w v s = h v s^2+X v s := by
  have ha := e.horizontal
  have eq : Y v.a v.b s = 1/v.a s := by
    rw [Y,twist,← r]
    field_simp
  refine ⟨by unfold X; positivity,by rw [Y₂,X,eq],?_⟩
  have c := e.constraint
  rw [residual,eq] at c
  unfold w z h X
  linear_combination -1/3 * c

end SymmetryOrder.Directional.Berger.Trace
