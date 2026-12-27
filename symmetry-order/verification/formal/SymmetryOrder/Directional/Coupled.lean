import SymmetryOrder.Directional.Maxwell
import SymmetryOrder.Directional.Einstein

noncomputable section

open Real Set
open scoped Interval

namespace SymmetryOrder.Directional.Berger.Matter

/-!
# Trace-reversed Einstein equations with comoving dust and Maxwell field

L = 8πG times the dust density. Neither a dust conservation law nor
a total energy balance is used to obtain the two accelerations.
-/

def sourceRicci (Λ L E B : ℝ) (i j : Index) :=
  diagonal (L/2-Λ) (L/2+Λ) (L/2+Λ) i j + stress E B i j

def accelU (x y U V Λ L E B : ℝ) := dU x y U V Λ + L/2 + rho E B
def accelV (y U V Λ L E B : ℝ) := dV y U V Λ + L/2 - rho E B
def error (x y U V Λ L E B : ℝ) := residual x y U V Λ - L - rho E B

variable (x y h U V Λ L E B u v k j : ℝ)

theorem principal : sourceRicci Λ L E B =
    diagonal (L/2-Λ+rho E B) (L/2+Λ+rho E B) (L/2+Λ-rho E B) := by
  funext i a
  cases i <;> cases a <;> simp [sourceRicci,components,diagonal,sub_eq_add_neg]

theorem field_equations (rel : h*y = 2*x^2) :
    ric U V y h u v k j = sourceRicci Λ L E B ↔
    error x y U V Λ L E B = 0 ∧ u = accelU x y U V Λ L E B ∧ v = accelV y U V Λ L E B := by
  rw [tensor,principal]
  unfold error residual accelU accelV dU dV
  constructor
  · intro he
    have a := congrFun (congrFun he .T) .T
    have c := congrFun (congrFun he .X) .X
    have f := congrFun (congrFun he .Z) .Z
    simp only [diagonal] at a c f
    exact ⟨by linarith,by linarith,by linarith⟩
  · rintro ⟨ha,hb,hc⟩
    congr 1 <;> linarith

theorem positive_energy (hl : 0 ≤ L) :
    0 ≤ L+rho E B ∧ |rho E B| ≤ L+rho E B ∧ |-rho E B| ≤ L+rho E B := by
  have hr : 0 ≤ rho E B := by unfold rho; positivity
  rw [abs_neg,abs_of_nonneg hr]
  exact ⟨add_nonneg hl hr,le_add_of_nonneg_left hl,le_add_of_nonneg_left hl⟩

theorem divergence :
    8*x*(-U*x) - 2*y*((V-2*U)*y) + 2*U*accelU x y U V Λ L E B +
      2*(accelU x y U V Λ L E B * V+U*accelV y U V Λ L E B) -
        (E*de U y E B+B*db U y E B) =
    -(2*U+V)*L - 2*(2*U+V)*error x y U V Λ L E B := by
  rw [work]
  unfold accelU accelV dU dV error residual
  ring

end SymmetryOrder.Directional.Berger.Matter
