import SymmetryOrder.Directional.ScalarRates

noncomputable section

open Real Set Filter Topology

namespace SymmetryOrder.Directional.Berger.Trace

open Hopf

/-!
# Differentiating the measured scalar before imposing roundness

Only m couples the sign of shear to the derivative of its square.
The derivative of B supplies the surviving odd term.
-/

def A₁ (v : Orbit) (s : ℝ) := -2*h v s*A v s-2*z v s*B v s
def B₁ (v : Orbit) (s : ℝ) := -2*h v s*B v s-2*z v s*(16*Y₂ v s-X v s)
def w₁ (v : Orbit) (s : ℝ) := 8/3*m v s-6*h v s*w v s
def m₁ (v : Orbit) (s : ℝ) := 4/3*A v s^2-5*h v s*m v s-2*w v s*B v s
def h₂ (v : Orbit) (s : ℝ) := -2*h v s*h₁ v s-2*w₁ v s
def w₂ (v : Orbit) (s : ℝ) := 8/3*m₁ v s-6*(h₁ v s*w v s+h v s*w₁ v s)
def m₂ (v : Orbit) (s : ℝ) := 8/3*A v s*A₁ v s-5*(h₁ v s*m v s+h v s*m₁ v s)-
    2*(w₁ v s*B v s+w v s*B₁ v s)
def h₃ (v : Orbit) (s : ℝ) := -2*(h₁ v s^2+h v s*h₂ v s)-2*w₂ v s
def w₃ (v : Orbit) (s : ℝ) := 8/3*m₂ v s-6*(h₂ v s*w v s+2*h₁ v s*w₁ v s+h v s*w₂ v s)

variable {v : Orbit} {s : ℝ} (e : Solution v s)
include e

theorem derivativeA : HasDerivAt (A v) (A₁ v s) s := by
  convert (y_rate e).fun_sub (x_rate e) using 1
  unfold A₁ Y₁ X₁ A B
  ring

theorem derivativeB : HasDerivAt (B v) (B₁ v s) s := by
  convert ((y_rate e).const_mul 4).fun_sub (x_rate e) using 1
  unfold B₁ Y₁ X₁ B
  ring

theorem dw : HasDerivAt (w v) (w₁ v s) s := by
  convert (shear_rate e).fun_pow 2 using 1
  norm_num [w₁,z₁,w,m]
  ring

theorem dm : HasDerivAt (m v) (m₁ v s) s := by
  convert (shear_rate e).fun_mul (derivativeA e) using 1
  unfold m₁ z₁ A₁ m w
  ring

theorem dh₁ : HasDerivAt (h₁ v) (h₂ v s) s := by
  convert ((mean_rate e).fun_pow 2).fun_neg.fun_sub ((dw e).const_mul 2) using 1
  norm_num [h₂]

theorem dw₁ : HasDerivAt (w₁ v) (w₂ v s) s := by
  convert ((dm e).const_mul (8/3)).fun_sub
    (((mean_rate e).const_mul 6).fun_mul (dw e)) using 1
  unfold w₂
  ring

theorem dm₁ : HasDerivAt (m₁ v) (m₂ v s) s := by
  convert ((((derivativeA e).fun_pow 2).const_mul (4/3)).fun_sub
    (((mean_rate e).const_mul 5).fun_mul (dm e))).fun_sub
    (((dw e).const_mul 2).fun_mul (derivativeB e)) using 1
  norm_num [m₂]
  ring

theorem dh₂ : HasDerivAt (h₂ v) (h₃ v s) s := by
  convert (((mean_rate e).const_mul (-2)).fun_mul (dh₁ e)).fun_sub
    ((dw₁ e).const_mul 2) using 1
  unfold h₃
  ring

theorem dw₂ : HasDerivAt (w₂ v) (w₃ v s) s := by
  convert ((dm₁ e).const_mul (8/3)).fun_sub
    ((((dh₁ e).fun_mul (dw e)).fun_add ((mean_rate e).fun_mul (dw₁ e))).const_mul 6) using 1
  unfold w₃
  ring

end SymmetryOrder.Directional.Berger.Trace
