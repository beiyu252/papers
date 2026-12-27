import SymmetryOrder.Directional.MatterPath
import Mathlib.Tactic.DeriveFintype
import Mathlib.Analysis.Calculus.ContDiff.Operations

noncomputable section

open Real Set
open scoped Interval

namespace SymmetryOrder.Directional.Berger.Matter

/-!
# A global polynomial expression after eliminating the dust

Only the variables x=1/a and y=b/a² require positive lengths. The
polynomial right side extends to the whole six-dimensional space.
-/

inductive Channel
  | X | Y | U | V | E | B
  deriving DecidableEq, Fintype

def rhs (Λ : ℝ) (z : Channel → ℝ) : Channel → ℝ :=
  let L := residual (z .X) (z .Y) (z .U) (z .V) Λ - rho (z .E) (z .B)
  fun i => match i with
    | .X => -z .U * z .X
    | .Y => (z .V-2*z .U)*z .Y
    | .U => accelU (z .X) (z .Y) (z .U) (z .V) Λ L (z .E) (z .B)
    | .V => accelV (z .Y) (z .U) (z .V) Λ L (z .E) (z .B)
    | .E => de (z .U) (z .Y) (z .E) (z .B)
    | .B => db (z .U) (z .Y) (z .E) (z .B)

set_option maxHeartbeats 800000 in
theorem smooth (Λ : ℝ) : ContDiff ℝ 1 (rhs Λ) := by
  apply contDiff_pi.mpr
  intro i
  cases i <;> simp only [rhs,accelU,accelV,dU,dV,de,db,rho,residual] <;> fun_prop

namespace Path

def read (p : Path) (s : ℝ) : Channel → ℝ
  | .X => p.x s
  | .Y => p.y s
  | .U => p.U s
  | .V => p.V s
  | .E => p.E s
  | .B => p.B s

theorem jet {p : Path} {N Λ s : ℝ} (h : p.On N Λ s) :
    HasDerivAt p.read (N • rhs Λ (p.read s) + 0) s := by
  rw [add_zero]
  apply hasDerivAt_pi.mpr
  intro i
  rw [Pi.smul_apply,smul_eq_mul]
  cases i with
  | X =>
    have e := dx h
    rw [mul_assoc] at e
    exact e
  | Y =>
    have e := dy h
    rw [mul_assoc] at e
    exact e
  | U => exact h.hu
  | V => exact h.hv
  | E => exact h.he
  | B => exact h.hm

end Path

end SymmetryOrder.Directional.Berger.Matter
