import SymmetryOrder.Intrinsic.Shift
import Mathlib.Analysis.Calculus.MeanValue

noncomputable section

open Real

namespace SymmetryOrder.Intrinsic.Spherical

/-!
# Independent calibration at a marked sphere

One differential test uses a weak homogeneous source density. The
second test stacks signed signals at the comparator. No superposition
of spacetimes, flux at infinity, or energy conservation is postulated.
-/

def standard (G : ℝ) := 8*π*G/3
def capacity (R : ℝ) := 4*π*R^3/3

structure Tests (G R : ℝ) (f : ℝ → ℝ) : Prop where
  stack : ∀ x y, f (x+y) = f x + f y
  weak : HasDerivAt (fun d => f (standard G*d)) (capacity R) 0

def calibrated (G R b : ℝ) := R^3*b/(2*G)

theorem linear {f : ℝ → ℝ} {c : ℝ} (a : ∀ x y, f (x+y) = f x+f y)
    (h : HasDerivAt f c 0) (x : ℝ) : f x = c*x := by
  have z : f 0 = 0 := by have g := a 0 0; rw [add_zero] at g; linarith
  have d (t : ℝ) : HasDerivAt (fun s => f s-c*s) 0 t := by
    have l : HasDerivAt f c ((fun s => s-t) t) := by simpa using h
    have p := (l.comp (h := fun y : ℝ => y-t) t ((hasDerivAt_id' t).sub_const t)).add_const (f t)
    have e : (fun y => (f ∘ fun s => s-t) y + f t) = f := by
      funext y
      rw [Function.comp_apply,← a,sub_add_cancel]
    rw [e,mul_one] at p
    simpa only [mul_one,sub_self] using p.sub ((hasDerivAt_id' t).const_mul c)
  have k := is_const_of_deriv_eq_zero (fun t => (d t).differentiableAt) (fun t => (d t).deriv) x 0
  simpa only [z,mul_zero,sub_zero,sub_eq_zero] using k

theorem standard_rule {G R : ℝ} (hg : 0 < G) (f : ℝ → ℝ) :
    Tests G R f ↔ f = calibrated G R := by
  have p : 0 < standard G := by unfold standard; positivity
  constructor
  · intro h
    have a (x y : ℝ) : f (standard G*(x+y)) = f (standard G*x)+f (standard G*y) := by
      rw [mul_add,h.stack]
    funext x
    have e := linear (f := fun d => f (standard G*d)) a h.weak (x/standard G)
    rw [mul_div_cancel₀ x p.ne'] at e
    rw [e,calibrated,standard,capacity]
    field_simp
    ring
  rintro rfl
  constructor
  · intros; unfold calibrated; ring
  have a : (fun d => calibrated G R (standard G*d)) = fun d => capacity R*d := by
    funext d
    unfold calibrated standard capacity
    field_simp
    ring
  rw [a]
  simpa only [mul_one] using (hasDerivAt_id' (0:ℝ)).const_mul (capacity R)

theorem weak_source (G R d : ℝ) (hg : 0 < G) :
    calibrated G R (standard G*d) = capacity R*d := by
  unfold calibrated standard capacity
  field_simp
  ring

end SymmetryOrder.Intrinsic.Spherical
