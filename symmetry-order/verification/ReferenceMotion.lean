import ChordDetector

/-!
# Three co-driven standards and a conserved comparison

The references are freely evolving clock channels, with a single
initial separation check. Neither the reference positions at the
final time nor a target comparison are supplied. Positive normalizers follow
from propagation of the initial chord measurements.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false

namespace Calibration
open Real Moving

/-- Equal fractional change of two amplitudes removes the change
of their common norm, without taking a logarithm of either arm. -/
theorem normalized {X Y k : ℝ → ℝ}
    (p : ∀ s, HasDerivAt X (k s*X s) s)
    (q : ∀ s, HasDerivAt Y (k s*Y s) s)
    (h : ∀ s, 0 < X s^2 + Y s^2) (s t : ℝ) :
    X s / √(X s^2+Y s^2) = X t / √(X t^2+Y t^2) := by
  let f := fun r => X r / √(X r^2+Y r^2)
  have a (r : ℝ) : HasDerivAt f 0 r := by
    have d := (((p r).pow 2).add ((q r).pow 2)).sqrt (h r).ne'
    have z := (sqrt_pos.mpr (h r)).ne'
    convert (p r).div d z using 1
    simp only [Pi.add_apply,Pi.pow_apply,Nat.cast_ofNat,Nat.reduceSub,pow_one]
    field_simp
    nlinarith only [congrArg (fun x => k r*X r*x) (sq_sqrt (h r).le)]
  exact is_const_of_deriv_eq_zero (fun r => (a r).differentiableAt)
    (fun r => (a r).deriv) s t

structure Standards (D : Drive) where
  A : Moving.Path
  B : Moving.Path
  C : Moving.Path
  left : D.operates A
  right : D.operates B
  center : D.operates C
  ab : chord (A.a 0) (B.a 0) ≠ 0
  ac : chord (A.a 0) (C.a 0) ≠ 0
  bc : chord (B.a 0) (C.a 0) ≠ 0

namespace Standards
variable {D : Drive} (H : Standards D) {R S : Moving.Path}

def frame (t : ℝ) : Reference where
  a := H.A.a t
  b := H.B.a t
  c := H.C.a t
  ab := persistent H.left H.right H.ab t
  ac := persistent H.left H.center H.ac t
  bc := persistent H.right H.center H.bc t

def factor (R : Moving.Path) (t : ℝ) :=
  rate D t (R.a t) + rate D t (H.A.a t) + rate D t (H.B.a t) + rate D t (H.C.a t)

theorem first_arm (p : D.operates R) (s : ℝ) :
    HasDerivAt (fun t => (H.frame t).X (R.a t))
      (H.factor R s*(H.frame s).X (R.a s)) s := by
  convert (change p H.left s).mul (change H.right H.center s) using 1
  simp only [factor,Reference.X,frame]
  ring

theorem second_arm (p : D.operates R) (s : ℝ) :
    HasDerivAt (fun t => (H.frame t).Y (R.a t))
      (H.factor R s*(H.frame s).Y (R.a s)) s := by
  convert (change p H.right s).mul (change H.left H.center s) using 1
  simp only [factor,Reference.Y,frame]
  ring

theorem outputs (p : D.operates R) (s t : ℝ) :
    (H.frame s).first (R.a s) = (H.frame t).first (R.a t) ∧
    (H.frame s).second (R.a s) = (H.frame t).second (R.a t) := by
  have e (r : ℝ) := (H.frame r).positive (R.a r)
  constructor
  · exact normalized (H.first_arm p) (H.second_arm p) e s t
  · have u (r : ℝ) : 0 < (H.frame r).Y (R.a r)^2+(H.frame r).X (R.a r)^2 := by
      rw [add_comm]
      exact e r
    have v := normalized (H.second_arm p) (H.first_arm p) u s t
    rwa [add_comm (_^2),add_comm ((H.frame t).Y _ ^2)] at v

def contrast (R S : Moving.Path) (t : ℝ) := (H.frame t).read (R.a t) (S.a t)

theorem conserved (p : D.operates R) (q : D.operates S) (s t : ℝ) :
    H.contrast R S s = H.contrast R S t := by
  have a : 2*π ≤ |R.a s-S.a s| ↔ 2*π ≤ |R.a t-S.a t| := by
    simpa only [not_lt] using not_congr (nearby p q s t)
  unfold contrast Reference.read
  simp only [a]
  split
  · rfl
  · obtain ⟨l,r⟩ := H.outputs p s t
    obtain ⟨h,k⟩ := H.outputs q s t
    rw [Reference.dark,l,r,h,k,Reference.dark]

theorem equal (p : D.operates R) (q : D.operates S) (s : ℝ) :
    H.contrast R S s = 0 ↔ R = S := by
  rw [contrast,Reference.separates]
  exact ⟨Drive.same p q,by intro e; rw [e]⟩

theorem detectable (p : D.operates R) (q : D.operates S) (s : ℝ) :
    0 < H.contrast R S s ↔ R ≠ S := by
  rw [contrast,Reference.detects]
  exact not_congr (show R.a s = S.a s ↔ R = S from
    ⟨Drive.same p q,by intro e; rw [e]⟩)

section Fields
variable {A : Type*} [CStarAlgebra A] {L M : LineField A}
    (U : Carriers L) (V : Carriers M) {x y : ℝ}

def reading (H : Standards D) (L M : LineField A) (t z w : ℝ) :=
  (H.frame t).read (L.phase t z) (M.phase t w)

theorem local_comparison (t z w : ℝ) :
    H.reading L M t z w = H.contrast U.path V.path t := by
  rw [reading,L.local_phase,M.local_phase]
  rfl

theorem entire (h : U.station D x) (k : V.station D y) (s t z w i j : ℝ) :
    H.reading L M s z w = H.reading L M t i j := by
  rw [H.local_comparison U V s,H.local_comparison U V t]
  exact H.conserved (U.identifies h) (V.identifies k) _ _

theorem physical (h : U.station D x) (k : V.station D y) (s z : ℝ) :
    H.reading L M s z z = 0 ↔
      L.r = M.r ∧ L.v = M.v ∧ L.z = M.z ∧ L.n = M.n ∧ U.j = V.j := by
  rw [reading,Reference.separates]
  refine ⟨fun e => U.all_times V h k e,?_⟩
  rintro ⟨_,_,_,q,_⟩
  unfold LineField.phase
  rw [q]

end Fields
end Standards

end Calibration
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Calibration.normalized
#print axioms SymmetryOrder.Controller.Calibration.Standards.first_arm
#print axioms SymmetryOrder.Controller.Calibration.Standards.second_arm
#print axioms SymmetryOrder.Controller.Calibration.Standards.outputs
#print axioms SymmetryOrder.Controller.Calibration.Standards.conserved
#print axioms SymmetryOrder.Controller.Calibration.Standards.equal
#print axioms SymmetryOrder.Controller.Calibration.Standards.detectable
#print axioms SymmetryOrder.Controller.Calibration.Standards.local_comparison
#print axioms SymmetryOrder.Controller.Calibration.Standards.entire
#print axioms SymmetryOrder.Controller.Calibration.Standards.physical
