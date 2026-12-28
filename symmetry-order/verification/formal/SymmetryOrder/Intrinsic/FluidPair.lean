import SymmetryOrder.Intrinsic.Principal
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Inv

noncomputable section

open Real Set

namespace SymmetryOrder.Intrinsic.FluidPair

open Directional.Axes (Six)

/-!
# A mixture of expanding and contracting flat tori

Densities and pressures below are in units with 8πG absorbed.
These are the reduced flat FLRW Einstein and continuity equations.
The spatial marks are comoving and proper time is used.
-/

def window := Icc (-(1/2):ℝ) (1/2)
def scale (s t : ℝ) := 1+s*(t+t^2/8)
def speed (s t : ℝ) := s*(1+t/4)
def acc (s : ℝ) := s/4
def density (s t : ℝ) := 3*speed s t^2/scale s t^2
def pressure (s t : ℝ) := -(2*scale s t*acc s+speed s t^2)/scale s t^2

variable {s t : ℝ}

theorem jets (s t : ℝ) :
    HasDerivAt (scale s) (speed s t) t ∧ HasDerivAt (speed s) (acc s) t := by
  have p := hasDerivAt_id' t
  constructor
  · convert ((p.add ((p.pow 2).div_const 8)).const_mul s).const_add 1 using 1
    simp only [speed,Nat.cast_ofNat]
    ring
  convert ((p.div_const 4).const_add 1).const_mul s using 1
  simp only [acc]
  ring

theorem interval (hs : s = 1 ∨ s = -1) (ht : t ∈ window) :
    0 < scale s t ∧ scale s t ≤ 49/32 ∧ 49/64 ≤ speed s t ^ 2 := by
  obtain ⟨h,l⟩ := ht
  have q : t^2 ≤ (1/2:ℝ)^2 := by nlinarith [mul_nonneg (sub_nonneg.mpr l) (sub_nonneg.mpr h)]
  unfold scale speed
  rcases hs with rfl|rfl <;> refine ⟨?_,?_,?_⟩ <;>
    nlinarith [sq_nonneg (1+2*t),sq_nonneg t]

theorem dominant (hs : s = 1 ∨ s = -1) (ht : t ∈ window) :
    0 < density s t ∧ |pressure s t| ≤ density s t := by
  obtain ⟨p,l,u⟩ := interval hs ht
  have v : 0 < speed s t^2 := by linarith
  have g : 0 < scale s t^2 := by positivity
  unfold pressure density
  rw [abs_div,abs_of_pos g,div_le_div_iff_of_pos_right g]
  refine ⟨by positivity,abs_le.mpr ?_⟩
  unfold acc
  rcases hs with rfl|rfl <;> constructor <;> linarith

theorem equations (hs : s = 1 ∨ s = -1) (ht : t ∈ window) :
    density s t = 3*(speed s t / scale s t)^2 ∧
    acc s / scale s t = -(density s t + 3*pressure s t)/6 ∧
    HasDerivAt (density s) (-3*speed s t / scale s t * (density s t + pressure s t)) t := by
  have p := (interval hs ht).1
  obtain ⟨a,b⟩ := jets s t
  refine ⟨by rw [density,div_pow,mul_div_assoc],?_,?_⟩
  · unfold density pressure
    field_simp
    ring
  convert ((b.pow 2).const_mul 3).div (a.pow 2) (show scale s t^2 ≠ 0 by positivity) using 1
  simp only [Pi.pow_apply,Nat.cast_ofNat]
  unfold density pressure
  field_simp
  ring

end SymmetryOrder.Intrinsic.FluidPair
