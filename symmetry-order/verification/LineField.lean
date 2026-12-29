import HarmonicServo

/-!
# Classifying both spatial ends from local gravitational data

In the complete unit-radius product ansatz the spatial profile is
not prescribed. A unit minimum normalizes the clock. No condition
is imposed at infinity. The proof works in both radial directions.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false
variable {A : Type*} [CStarAlgebra A]

namespace Moving
open Real Intrinsic Intrinsic.Spherical
open Cylinder (N)


theorem transverse {r : ℝ} (p : 0 < r) :
    Material.transverse 4 r = (r^4)⁻¹ := by
  rw [Material.transverse,neg_mul,exp_neg,show (4:ℝ) = ↑(4:ℕ) by norm_num,exp_nat_mul,
    exp_log p]

theorem constant {f : ℝ → ℝ} (p : ∀ x, HasDerivAt f 0 x) (x y : ℝ) : f x = f y :=
  is_const_of_deriv_eq_zero (fun r => (p r).differentiableAt) (fun r => (p r).deriv) x y

structure Meridian where
  r : ℝ → ℝ
  v : ℝ → ℝ
  lower : ∀ x, 1 ≤ r x
  reaches : ∃ x, r x = 1
  first : ∀ x, HasDerivAt r (v x) x
  second : ∀ x, HasDerivAt v (1/(r x)^3) x

namespace Meridian
variable (D : Meridian)

theorem positive (x : ℝ) : 0 < D.r x := zero_lt_one.trans_le (D.lower _)

theorem resting {a : ℝ} (e : D.r a = 1) : D.v a = 0 := by
  apply IsLocalMin.hasDerivAt_eq_zero _ (D.first a)
  exact Filter.Eventually.of_forall fun x => e.le.trans (D.lower x)

theorem integral (x : ℝ) : (D.v x)^2 + (D.r x)⁻¹^2 = 1 := by
  have h (y : ℝ) : HasDerivAt (fun z => (D.v z)^2 + (D.r z)⁻¹^2) 0 y := by
    have a := D.positive y
    convert ((D.second y).pow 2).add (((D.first y).inv a.ne').pow 2) using 1
    simp only [Pi.inv_apply,Nat.cast_ofNat,Nat.reduceSub,pow_one]
    field_simp
    ring
  obtain ⟨a,e⟩ := D.reaches
  simpa only [e,D.resting e,inv_one,one_pow,zero_pow (by decide : 2 ≠ 0),zero_add]
    using constant h x a

theorem momentum {a : ℝ} (e : D.r a = 1) (x : ℝ) : D.r x * D.v x = x-a := by
  have h (y : ℝ) : HasDerivAt (fun z => D.r z * D.v z - z) 0 y := by
    convert ((D.first y).mul (D.second y)).sub (hasDerivAt_id' y) using 1
    have w : D.r y * (1/D.r y^3) = (D.r y)⁻¹^2 := by
      have p := D.positive y
      field_simp
    rw [w,← pow_two,D.integral,sub_self]
  have r := constant h x a
  rw [e,D.resting e] at r
  linarith

theorem explicit {a : ℝ} (e : D.r a = 1) (x : ℝ) :
    (D.r x)^2 = 1+(x-a)^2 := by
  have h (y : ℝ) : HasDerivAt (fun z => (D.r z)^2-(z-a)^2) 0 y := by
    convert ((D.first y).pow 2).sub (((hasDerivAt_id' y).sub_const a).pow 2) using 1
    simp only [Nat.cast_ofNat,Nat.reduceSub,pow_one,mul_one, mul_assoc]
    rw [D.momentum e]
    ring
  have r := constant h x a
  rw [e] at r
  nlinarith

def offset := (1+(D.r 0)^2-(D.r 1)^2)/2

theorem shape (x : ℝ) :
    D.r x = N (x-D.offset) ∧ D.v x = (x-D.offset)/D.r x := by
  obtain ⟨a,e⟩ := D.reaches
  have w : D.offset = a := by rw [offset,D.explicit e,D.explicit e];ring
  rw [w]
  exact ⟨(sqrt_sq (D.positive x).le).symm.trans
    (congrArg Real.sqrt (D.explicit e x)),
    (eq_div_iff (D.positive x).ne').mpr ((mul_comm ..).trans (D.momentum e x))⟩

end Meridian

/-- Spatially closed equations in the sense of a complete radial
line. A clock of unit minimum rate is used as time label. -/
structure LineField (A : Type*) [CStarAlgebra A] where
  r : ℝ → ℝ → ℝ
  v : ℝ → ℝ → ℝ
  z : ℝ → ℝ → ℝ
  lower : ∀ t x, 1 ≤ r t x
  reaches : ∀ t, ∃ x, r t x = 1
  first : ∀ t x, HasDerivAt (r t) (v t x) x
  second : ∀ t x, HasDerivAt (v t) (z t x) x
  time : ∀ x, Differentiable ℝ (fun t => r t x)
  g : ℝ → ℝ → ℝ
  c : ℝ → ℝ → ℝ
  load : ℝ → ℝ → Material.Sample A
  tensor : ∀ t x, (Material.jet (r t x) (v t x) (z t x) (g t x) (c t x)).einstein =
    Elastic.Response.tensor (load t x) 4 (r t x)
  cone : ∀ t x, Elastic.Response.physical (load t x) 4 (r t x)

namespace LineField
variable (L : LineField A)

theorem positive (t x : ℝ) : 0 < L.r t x := zero_lt_one.trans_le (L.lower t x)

theorem read (t x : ℝ) :
    (L.load t x).density = 1 ∧
    L.z t x = 1/(L.r t x)^3 ∧
    Elastic.linear (L.load t x).s (L.load t x).ω (L.load t x).u = 0 := by
  obtain ⟨a,b⟩ := (Elastic.Response.equivalence _ _ _ _ _ _ _).mp (L.tensor t x)
  obtain ⟨p,w⟩ := (Material.reduction _ _ _ _ _ _ _ (L.positive t x)).mp a
  have y := L.positive t x
  rw [transverse y] at w
  refine ⟨p,?_,b⟩
  rw [w]
  field_simp

theorem control (t x : ℝ) (h : 0 ≤ (L.load t x).u) :
    let D := L.load t x
    ave D.ω (sq D.s.d)/2 + (1+D.u)*|D.s.split D.ω D.u| ≤ D.vol := by
  have a := Elastic.Response.test _ _ _ (by norm_num) (L.lower t x)
    _ _ _ _ (L.tensor t x) (L.cone t x)
  have b := (L.read t x).1
  rw [Material.Sample.density,div_eq_iff (L.load t x).volume.ne',one_mul] at b
  exact (Elastic.certificate _ _ _ a h).trans_eq b

def slice (t : ℝ) : Meridian where
  r := L.r t
  v := L.v t
  lower := L.lower t
  reaches := L.reaches t
  first := L.first t
  second x := by rw [← (L.read t x).2.1];exact L.second _ _

def a (t : ℝ) := (L.slice t).offset
def n (t x : ℝ) := Elastic.Response.stress (L.load t x) 4 (L.r t x) 0 1 0

theorem time_deriv : Differentiable ℝ L.a := by
  exact (((differentiable_const (1:ℝ)).add ((L.time 0).pow 2)).sub
    ((L.time 1).pow 2)).div_const 2

theorem lapse (t x : ℝ) : L.r t x = N (x-L.a t) := ((L.slice t).shape x).1

theorem count (t x : ℝ) : L.n t x = peak (x-L.a t) := by
  rw [n,Elastic.Response.general,(L.read t x).2.2,Material.Sample.directions,
    (L.read t x).1,L.lapse,id_peak]
  ring

theorem grad (t x : ℝ) : deriv (L.n t) x = slope (x-L.a t) := by
  rw [show L.n t = fun y => peak (y-L.a t) from funext (L.count t)]
  simpa only [Function.comp_def,mul_one] using
    ((mark (x-L.a t)).comp x ((hasDerivAt_id' x).sub_const (L.a t))).deriv

def phase (t x : ℝ) := x+deriv (L.n t) x/(4*(√(L.n t x))^3)

theorem local_phase (t x : ℝ) : L.phase t x = L.a t := by
  rw [phase,L.grad,L.count,peak,sqrt_div (by norm_num),sqrt_one,
    sqrt_sq (by positivity),slope]
  have : 0 < 1+(x-L.a t)^2 := by positivity
  field_simp
  ring

end LineField

end Moving
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Moving.transverse
#print axioms SymmetryOrder.Controller.Moving.constant
#print axioms SymmetryOrder.Controller.Moving.Meridian.positive
#print axioms SymmetryOrder.Controller.Moving.Meridian.resting
#print axioms SymmetryOrder.Controller.Moving.Meridian.integral
#print axioms SymmetryOrder.Controller.Moving.Meridian.momentum
#print axioms SymmetryOrder.Controller.Moving.Meridian.explicit
#print axioms SymmetryOrder.Controller.Moving.Meridian.shape
#print axioms SymmetryOrder.Controller.Moving.LineField.positive
#print axioms SymmetryOrder.Controller.Moving.LineField.read
#print axioms SymmetryOrder.Controller.Moving.LineField.control
#print axioms SymmetryOrder.Controller.Moving.LineField.time_deriv
#print axioms SymmetryOrder.Controller.Moving.LineField.lapse
#print axioms SymmetryOrder.Controller.Moving.LineField.count
#print axioms SymmetryOrder.Controller.Moving.LineField.grad
#print axioms SymmetryOrder.Controller.Moving.LineField.local_phase
