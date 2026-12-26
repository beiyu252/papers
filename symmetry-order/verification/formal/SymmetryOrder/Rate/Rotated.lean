import SymmetryOrder.Rate.MassCurve
import SymmetryOrder.Rate.FaceBound
import SymmetryOrder.Rate.HalfLeaf

noncomputable section

open Real Set MeasureTheory Filter Topology
open scoped ENNReal

namespace SymmetryOrder.Rate.Shape.Sharp

/-!
# Rotating the axis of a latitude sweep by a right angle

A point on a radius-r leaf is (cos θ, rP) in the splitting along the
new axis. The old polar component of P is uniform on [−1,1].
-/

open Lens

namespace Rates

variable (w : Rates)

def second (r : ℝ) := w.s*(3*w.v+3*w.s-(2*w.v-w.s)*r^2)
def fourth (r : ℝ) := -w.s^2*r^2*(3-r^2)

theorem meridian_value (b : Frame) {r y : ℝ}
    (p : b.x = r*y) (q : b.n^2 = (1-r^2)*y^2) :
    w.curvature 1 b = w.base + w.second r*y^2 + w.fourth r*y^4 := by
  rw [w.response,w.normal,p,q]
  unfold base linear quartic gain angular second fourth
  ring

theorem mean_value (r : ℝ) :
    w.base + w.second r/3 + w.fourth r/5 = w.meridian.coeff (r^2) := by
  unfold Curve.coeff meridian base second fourth
  ring

theorem latitude_value (b : Frame) {r : ℝ}
    (hx : b.x^2 = 1-r^2) (hu : b.u = 0) (hv : b.v = 0) :
    w.curvature (-1) b = w.latitude.coeff (r^2) := by
  unfold curvature angular Curve.coeff latitude
  rw [hx,hu,hv]
  ring

end Rates

variable {X : Type*} [MeasurableSpace X] {s : Leaf X} {r : ℝ}

structure Uniform (s : Leaf X) (r : ℝ) where
  y : X → ℝ
  finite : Integrable (fun _ => (1:ℝ)) s.face
  latitude : ∀ᵐ t ∂s.face, (s.frame t).x = r*y t ∧
    (s.frame t).n^2 = (1-r^2)*y t^2
  power : ∀ k : ℕ, Integrable (fun t => y t^k) s.face ∧
    (∫ t, y t^k ∂s.face) = s.area/2 * ∫ z in (-1:ℝ)..1, z^k

theorem Uniform.average (u : Uniform s r) (w : Rates) :
    (∫ t, w.curvature 1 (s.frame t) ∂s.face) = w.meridian.coeff (r^2)*s.area := by
  have h₀ : Integrable (fun _ => w.base) s.face := by simpa using u.finite.const_mul w.base
  have h₂ := ((u.power 2).1).const_mul (w.second r)
  have h₄ := ((u.power 4).1).const_mul (w.fourth r)
  have a : (∫ t, u.y t ^ 2 ∂s.face) = s.area/3 := by
    rw [(u.power 2).2,integral_pow]
    norm_num
    ring
  have b : (∫ t, u.y t ^ 4 ∂s.face) = s.area/5 := by
    rw [(u.power 4).2,integral_pow]
    norm_num
    ring
  calc
    _ = ∫ t, w.base + w.second r*u.y t^2 + w.fourth r*u.y t^4 ∂s.face := by
      apply integral_congr_ae
      filter_upwards [u.latitude] with t ht
      exact w.meridian_value _ ht.1 ht.2
    _ = _ := by
      have hi : Integrable (fun t => w.base + w.second r*u.y t^2) s.face := h₀.add h₂
      rw [integral_add hi h₄,integral_add h₀ h₂,
        integral_const_mul,integral_const_mul,a,b,Leaf.zeroth,← w.mean_value]
      unfold Leaf.area
      ring

end SymmetryOrder.Rate.Shape.Sharp
