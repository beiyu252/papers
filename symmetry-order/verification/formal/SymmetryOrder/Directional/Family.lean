import SymmetryOrder.Directional.RoundTaub
import SymmetryOrder.Directional.OneAxis

noncomputable section

open Real Set

namespace SymmetryOrder.Directional.Taub

open Berger Hopf

/-!
# Every nonzero horizontal speed occurs at unit round size
-/

def length (r : ℝ) := 1/√(g r)
def parameter (r : ℝ) := (g r^2/4 - 1 + r^2)/(2*r)
def transverse (r : ℝ) := -(3+r^2)/(2*r)

theorem root (r : ℝ) : length r ^ 2 * g r = 1 := by
  have h := positive r
  rw [length,div_pow,sq_sqrt h.le,one_pow,div_mul_cancel₀ _ h.ne']

theorem region {r : ℝ} (h : r ≠ 0) : f (parameter r) r = g r/4 := by
  have e := positive r
  unfold f parameter
  field_simp
  ring

theorem initial {L μ r u v : ℝ} (e : Event L μ r u v) :
    Berger.residual 1 1 u v 0 = 0 := by
  have h := e.1.constraint
  obtain ⟨_,ha,hb,hu,hv⟩ := e
  rw [Y,twist,ha,hb,hu,hv] at h
  norm_num at h
  exact h

theorem event {r : ℝ} (h : r ≠ 0) :
    Event (length r) (parameter r) r r (transverse r) := by
  have hp : 0 < length r := one_div_pos.mpr (sqrt_pos.mpr (positive _))
  have e := unit hp (root r) (region h)
  have c := initial e
  have hv : transverse r = 2*df (parameter r) r := by
    unfold Berger.residual at c
    rw [transverse,div_eq_iff (mul_ne_zero two_ne_zero h)]
    linarith only [c]
  rwa [hv]

def theta (r : ℝ) := (2*r+transverse r)/3
def shear (r : ℝ) := (r-transverse r)/3

theorem normal {r : ℝ} (hr : r ≠ 0) :
    theta r = (r-1/r)/2 ∧ shear r = (r+1/r)/2 := by
  unfold theta shear transverse
  constructor <;> field_simp <;> ring

theorem pair {r : ℝ} (hr : r ≠ 0) :
    theta (-1/r) = theta r ∧ shear (-1/r) = -shear r := by
  have h : -1/r ≠ 0 := div_ne_zero (by norm_num) hr
  rw [(normal h).1,(normal h).2,(normal hr).1,(normal hr).2]
  constructor <;> field_simp <;> ring

theorem rate_parts (r : ℝ) :
    r = theta r + shear r ∧ transverse r = theta r - 2*shear r := by
  unfold theta shear
  constructor <;> ring

theorem readout (r R : ℝ) :
    let K := principal R r (transverse r)
    Axes.theta K = R * theta r ∧
    Axes.square (Axes.read K) = R^2 * (theta r^2+4/5 * shear r^2) := by
  dsimp only
  rw [Axes.split]
  simp only [Axes.shear,Axes.frobenius,Axes.theta,principal,Axes.p0,Axes.p1,
    Axes.p2,Axes.p3,Axes.p4,Axes.p5,theta,shear]
  constructor <;> ring

end SymmetryOrder.Directional.Taub
