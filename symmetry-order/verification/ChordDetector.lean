import PhaseChord

/-!
# A continuous two-arm comparison on the unwrapped line

Three reference phases define two real amplitudes. A coherent dark
port compares the normalized amplitudes. Lags of a full turn or more
saturate the detector. Continuity at the switching surface and exact
separation use the signed, not the squared, half-angle chords.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false

namespace Calibration
open Real Moving

theorem antisymmetry (x y : ℝ) : chord y x = -chord x y := by
  rw [chord,chord,show (y-x)/2 = -((x-y)/2) by ring,sin_neg]

theorem square (x y a b : ℝ) :
    chord x a * chord y b - chord y a * chord x b =
      chord x y * chord a b := by
  have f (r s : ℝ) : chord r s =
      sin (r/2)*cos (s/2)-cos (r/2)*sin (s/2) := by
    rw [chord,sub_div,sin_sub]
  simp only [f]
  ring

structure Reference where
  a : ℝ
  b : ℝ
  c : ℝ
  ab : chord a b ≠ 0
  ac : chord a c ≠ 0
  bc : chord b c ≠ 0

namespace Reference
variable (B : Reference) (x y : ℝ)

def X := chord x B.a * chord B.b B.c
def Y := chord x B.b * chord B.a B.c
def total := B.X x^2 + B.Y x^2
def radius := √(B.total x)
def first := B.X x / B.radius x
def second := B.Y x / B.radius x

theorem area :
    B.X x * B.Y y - B.X y * B.Y x =
    chord x y * chord B.a B.b * chord B.b B.c * chord B.a B.c := by
  rw [← square,X,X,Y,Y]
  ring

theorem positive : 0 < B.total x := by
  have a := B.area x (x+π)
  rw [show chord x (x+π) = -1 by
    rw [chord,show (x-(x+π))/2 = -(π/2) by ring,sin_neg,sin_pi_div_two]] at a
  have h := mul_ne_zero (mul_ne_zero
    (mul_ne_zero (neg_ne_zero.mpr one_ne_zero) B.ab) B.bc) B.ac
  unfold total
  by_contra! b
  have r : B.X x = 0 := by nlinarith [sq_nonneg (B.Y x)]
  have s : B.Y x = 0 := by nlinarith [sq_nonneg (B.X x)]
  rw [r,s,zero_mul,mul_zero,sub_zero] at a
  exact h a.symm

theorem live : 0 < B.radius x := sqrt_pos.mpr (B.positive x)

theorem unit : B.first x ^ 2 + B.second x ^ 2 = 1 := by
  rw [first,second,div_pow,div_pow,← add_div,radius,sq_sqrt (B.positive x).le]
  exact div_self (B.positive x).ne'

def dark := ((B.first x - B.first y)^2+(B.second x-B.second y)^2)/4
def light := ((B.first x + B.first y)^2+(B.second x+B.second y)^2)/4

theorem counts : 0 ≤ B.dark x y ∧ 0 ≤ B.light x y ∧ B.dark x y + B.light x y = 1 := by
  unfold dark light
  refine ⟨by positivity,by positivity,?_⟩
  linarith [B.unit x,B.unit y]

theorem zero (p : B.dark x y = 0) : chord x y = 0 := by
  unfold dark at p
  have a : B.first x = B.first y := by nlinarith [sq_nonneg (B.second x-B.second y)]
  have b : B.second x = B.second y := by nlinarith [sq_nonneg (B.first x-B.first y)]
  have c : B.first x * B.second y-B.first y*B.second x = 0 := by rw [a,b,sub_self]
  have h := (B.live x).ne'
  have k := (B.live y).ne'
  unfold first second at c
  field_simp at c
  have d : chord x y * chord B.a B.b * chord B.b B.c * chord B.a B.c = 0 := by
    rw [← B.area]
    linarith
  exact (mul_eq_zero.mp ((mul_eq_zero.mp ((mul_eq_zero.mp d).resolve_right B.ac)).resolve_right
    B.bc)).resolve_right B.ab

theorem spin (h : |x-y| = 2*π) : B.dark x y = 1 := by
  have e (z : ℝ) : chord x z = -chord y z := by
    unfold chord
    rcases eq_or_eq_neg_of_abs_eq h with q|q
    · rw [show (x-z)/2=(y-z)/2+π by linarith,sin_add_pi]
    · rw [show (x-z)/2=(y-z)/2-π by linarith,sin_sub_pi]
  have a : B.X x = -B.X y := by rw [X,X,e,neg_mul]
  have b : B.Y x = -B.Y y := by rw [Y,Y,e,neg_mul]
  have r : B.radius x = B.radius y := by simp only [radius,total,a,b,neg_sq]
  have c : B.first x = -B.first y := by rw [first,first,a,r,neg_div]
  have d : B.second x = -B.second y := by rw [second,second,b,r,neg_div]
  rw [dark,c,d]
  linarith [B.unit y]

/-- A separate one-turn comparator clips the result on the
unwrapped line. At equality the dark fraction already equals one. -/
def read := if 2*π ≤ |x-y| then 1 else B.dark x y

theorem range : 0 ≤ B.read x y ∧ B.read x y ≤ 1 := by
  rw [read]
  split
  · exact ⟨zero_le_one,le_rfl⟩
  · obtain ⟨a,b,c⟩ := B.counts x y
    exact ⟨a,by linarith⟩

theorem symmetry : B.read x y = B.read y x := by
  rw [read,read,abs_sub_comm x y]
  split
  · rfl
  · rw [dark,dark]; ring

theorem separates : B.read x y = 0 ↔ x = y := by
  constructor
  · intro h
    rw [read] at h
    split at h
    · exact (one_ne_zero h).elim
    · rename_i e
      have k := abs_lt.mp (lt_of_not_ge e)
      have c : sin ((x-y)/2) = 0 := B.zero x y h
      have v := (sin_eq_zero_iff_of_lt_of_lt (by linarith : -π < (x-y)/2)
        (by linarith)).mp c
      linarith
  · rintro rfl
    simp [read,show ¬ 2*π ≤ (0:ℝ) by linarith [pi_pos],dark]

theorem detects : 0 < B.read x y ↔ x ≠ y := by
  rw [lt_iff_le_and_ne,ne_comm,ne_eq,ne_eq,B.separates]
  exact and_iff_right (B.range x y).1

theorem stable : Continuous (fun z : ℝ × ℝ => B.read z.1 z.2) := by
  have a : Continuous B.X := by unfold X chord; fun_prop
  have b : Continuous B.Y := by unfold Y chord; fun_prop
  have c : Continuous B.radius := by unfold radius total; fun_prop
  have d : Continuous B.first := a.div c fun x => (B.live x).ne'
  have e : Continuous B.second := b.div c fun x => (B.live x).ne'
  have f : Continuous (fun z : ℝ × ℝ => B.dark z.1 z.2) := by
    unfold dark
    fun_prop
  apply continuous_if_le continuous_const (by fun_prop) continuousOn_const f.continuousOn
  intro z h
  exact (B.spin _ _ h.symm).symm

end Reference

end Calibration
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Calibration.antisymmetry
#print axioms SymmetryOrder.Controller.Calibration.square
#print axioms SymmetryOrder.Controller.Calibration.Reference.area
#print axioms SymmetryOrder.Controller.Calibration.Reference.positive
#print axioms SymmetryOrder.Controller.Calibration.Reference.live
#print axioms SymmetryOrder.Controller.Calibration.Reference.unit
#print axioms SymmetryOrder.Controller.Calibration.Reference.counts
#print axioms SymmetryOrder.Controller.Calibration.Reference.zero
#print axioms SymmetryOrder.Controller.Calibration.Reference.spin
#print axioms SymmetryOrder.Controller.Calibration.Reference.range
#print axioms SymmetryOrder.Controller.Calibration.Reference.symmetry
#print axioms SymmetryOrder.Controller.Calibration.Reference.separates
#print axioms SymmetryOrder.Controller.Calibration.Reference.detects
#print axioms SymmetryOrder.Controller.Calibration.Reference.stable
