import SymmetryOrder.Directional.Connection

noncomputable section

namespace SymmetryOrder.Directional.Berger

/-!
# Lorentzian curvature, Ricci tensor, and vacuum constraint

u,v,k,j denote the four proper-time derivatives. The latter two cancel
from the Ricci contraction but are unrestricted in the computation.
-/

open Index

variable (U V y h u v k j : ℝ)

set_option maxHeartbeats 2000000 in
theorem tensor :
    ric U V y h u v k j =
      diagonal (-(2*(u+U^2)+(v+V^2))) (u+(2*U+V)*U+2*h*y-2*y^2)
        (v+(2*U+V)*V+2*y^2) := by
  funext b c
  cases b <;> cases c <;>
    simp [ric,curvature,directional,sum,gamma,bracket,diagonal] <;> ring

theorem sectionals :
    curvature U V y h u v k j X Z Z X = y^2+U*V ∧
    curvature U V y h u v k j X Y Y X = 2*h*y-3*y^2+U^2 := by
  simp [curvature,directional,sum,gamma,bracket]
  constructor <;> ring

def residual (x y U V Λ : ℝ) := 4*x^2-y^2+U^2+2*U*V-Λ
def dU (x y U V Λ : ℝ) := Λ-4*x^2+2*y^2-(2*U+V)*U
def dV (y U V Λ : ℝ) := Λ-2*y^2-(2*U+V)*V

theorem einstein {x Λ : ℝ} (rel : h*y = 2*x^2) :
    ric U V y h u v k j = diagonal (-Λ) Λ Λ ↔
    residual x y U V Λ = 0 ∧ u = dU x y U V Λ ∧ v = dV y U V Λ := by
  rw [tensor]
  unfold residual dU dV
  constructor
  · intro he
    have a := congrFun (congrFun he T) T
    have b := congrFun (congrFun he X) X
    have c := congrFun (congrFun he Z) Z
    simp only [diagonal] at a b c
    exact ⟨by linarith,by linarith,by linarith⟩
  · rintro ⟨ha,hb,hc⟩
    congr 1 <;> linarith

theorem propagate (x Λ : ℝ) :
    8*x*(-U*x)-2*y*((V-2*U)*y)+2*U*dU x y U V Λ+
      2*(dU x y U V Λ * V+U*dV y U V Λ) = -2*(2*U+V)*residual x y U V Λ := by
  unfold residual dU dV
  ring

end SymmetryOrder.Directional.Berger
