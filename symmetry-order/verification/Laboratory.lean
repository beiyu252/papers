import SymmetryOrder.Intrinsic.DustSignal
import SymmetryOrder.Intrinsic.Twins
import SymmetryOrder.Rate.Contrast
import Mathlib.Analysis.CStarAlgebra.Matrix
import Mathlib.Analysis.Matrix.Order

/-!
# A completely specified two-level reference and a gravitating dust signal

The reference is a laboratory model. It supplies two distinguishable
preparations. The background solution supplies the geometric controls.
No claim of a backreacting quantum source for the metric is made.
-/

noncomputable section

open Set Real MeasureTheory
open scoped Matrix.Norms.L2Operator MatrixOrder ENNReal

namespace SymmetryOrder.Laboratory

open Prediction Rate Rate.Tomography Intrinsic Intrinsic.Precision Intrinsic.Spherical
open Directional.Axes (Six)

abbrev Q := Rate.Spin.M
local instance : CStarAlgebra Q where
  toCompleteSpace := FiniteDimensional.complete ℂ Q

abbrev Program := ℝ → Q

/-- Restrict a time-labelled program to the instant being measured. -/
def atTime (t : ℝ) : Program →⋆ₐ[ℝ] Q where
  toFun f := f t
  map_one' := rfl
  map_zero' := rfl
  map_mul' _ _ := rfl
  map_add' _ _ := rfl
  commutes' _ := rfl
  map_star' _ := rfl

theorem different_programs (t : ℝ) : ¬ Function.Injective (atTime t) := by
  classical
  let f : Program := fun u => if u = t then 0 else 1
  intro h
  have e : f = 0 := h (show f t = (0:Q) by simp [f])
  have w : t+1 ≠ t := by linarith
  have z := congrFun e (t+1)
  simp [f,w] at z

def knob (t : ℝ) := 1 + t^2
def coefficient (t : ℝ) := (2*t) / (1+t^2)
def law (t y : ℝ) := coefficient t * y

theorem speed (t : ℝ) : |coefficient t| ≤ 1 := by
  have h : 0 < 1+t^2 := by positivity
  rw [coefficient,abs_div,abs_of_pos h,div_le_iff₀ h,abs_le]
  constructor <;> nlinarith [sq_nonneg (t-1),sq_nonneg (t+1)]

theorem response : Modulus univ law := by
  constructor
  intro s _ t _
  refine ⟨fun _ => 1,lipschitz one_pos ?_⟩
  intro u _ a b
  rw [law,law,← mul_sub,norm_mul,Real.norm_eq_abs]
  exact mul_le_mul_of_nonneg_right (speed u) (norm_nonneg _)

theorem curve : Motion univ law knob (fun _ => 0) := by
  intro t _
  have h : 0 < 1+t^2 := by positivity
  have m : law t (knob t) + 0 = 2*t := by
    rw [law,coefficient,knob,div_mul_cancel₀ _ h.ne',add_zero]
  rw [m]
  unfold knob
  simpa only [Nat.cast_ofNat,Nat.reduceSub,pow_one,mul_one,Pi.pow_apply] using ((hasDerivAt_id' t).pow 2).const_add (1:ℝ)

/-- A continuously adjustable current matrix field. -/
def channel (A : Q) : ℝ →L[ℝ] Q := (ContinuousLinearMap.id ℝ ℝ).smulRight A

theorem value (A : Q) (x : ℝ) : channel A x = x • A := rfl

set_option maxHeartbeats 800000 in
def apparatus : Device (A := Q) (B := Program) atTime ℝ Q where
  fields := channel
  phase := knob
  law := law
  port := fun _ => 0
  response := response
  motion := curve
  operations U _ t y h A := by
    rw [value,law,mul_smul]
    exact U.smul_mem (h A) (coefficient t)
  access t A := by
    apply (atTime t).range.le_topologicalClosure
    exact ⟨fun u => channel A (knob u),rfl⟩
  generates U _ h := by
    apply top_unique
    intro A _
    simpa [value,knob] using h 0 A

theorem sealed (s : ℝ) : apparatus.port s = 0 := rfl

theorem distinguishable :
    distinguish (Rate.Spin.basisState 0) (Rate.Spin.basisState 1) := by
  refine ⟨Rate.Spin.z,?_⟩
  norm_num [Rate.Spin.basisState,Rate.Spin.z]

set_option maxHeartbeats 800000 in
theorem slice (t : ℝ) : determines (atTime t) ∧ universal (atTime t) :=
  identification apparatus sealed t

def pair := detector (A := Q) (B := Program) (Rate.Spin.basisState 0) (Rate.Spin.basisState 1) atTime

theorem score (t : ℝ) (K c : Six ℝ) : gain (pair t) K c = 1/2 := by
  have e := (slice t).2 (Rate.Spin.basisState 0) (Rate.Spin.basisState 1) 0 K 0 c
  exact e.symm.trans ((Intrinsic.sum _ _ _).trans (Rate.Spin.example_spin 0).1)

set_option maxHeartbeats 800000 in
theorem stored (t : ℝ) (K c : Six ℝ) :
    Intrinsic.reference (A := Q) (B := Program) (Rate.Spin.basisState 0) (Rate.Spin.basisState 1)
      atTime t K c = 1/2 := score t K c

theorem contrast (t : ℝ) : (pair t).I = 1/2 :=
  (Intrinsic.sum (pair t) 0 0).symm.trans (score t 0 0)


def report (G t : ℝ) :=
  Dust.system.registered pair G (1/2) t id (bulk Body.Line.labels)

def readMass (G t x : ℝ) :=
  Radio.meter G (Dust.R t x) (1/2) (Dust.symmetry (pair t) t x)

theorem coverage : covers Body.Line.labels id Body.Line.labels := fun _ _ => rfl

set_option maxHeartbeats 800000 in
/-- Direct specialization of the volume survey theorem to a fully
specified apparatus, two basis states, a register and an actual solution. -/
theorem integral {G t : ℝ} (g : 0 < G) (h : 0 < t) :
    report G t ≠ ⊤ ∧ (report G t).toReal = 1024/(30375*G) ∧
      0 < (report G t).toReal := by
  have k := (Dust.observed apparatus sealed _ _ distinguishable 1 0 0 g
    measurable_id coverage (Intrinsic.valid Body.Line.labels)).2.2.2 t h
  dsimp only at k
  rw [stored] at k
  exact ⟨k.1,k.2.1.trans (by ring),k.2.2⟩

set_option maxHeartbeats 800000 in
/-- Compare the exterior signal with the independently defined
integral of the source at any other positive time. -/
theorem exterior {G t x s : ℝ} (g : 0 < G) (u : 0 < t) (v : 0 < s) (w : 1 < x) :
    readMass G t x = Dust.system.energy G s := by
  have c := (Radio.one_gain Dust.system apparatus sealed _ _ distinguishable 1 0 0 g
    isOpen_Ioi (convex_Ioi (0:ℝ)).isPreconnected (fun _ h => Dust.active h)
    (fun _ h => Dust.isolated h)).2.2.2 t u s v 1 (Dust.outer u) x w
  rw [stored] at c
  exact c

theorem agreement {G t x s : ℝ} (g : 0 < G) (u : 0 < t) (v : 0 < s) (w : 1 < x) :
    readMass G t x = (report G s).toReal ∧
    readMass G t x = (report G t).toReal ∧ 0 < readMass G t x := by
  have k := (exterior g u v w).trans (Dust.net v g).1
  obtain ⟨_,m,p⟩ := integral g u
  have e : readMass G t x = (report G t).toReal :=
    k.trans ((by ring : 2*(8/15)^3/(9*G) = 1024/(30375*G)).trans m.symm)
  exact ⟨e.trans (m.trans (integral g v).2.1.symm),e,e.symm ▸ p⟩

theorem changing {s t x : ℝ} (p : 0 < s) (q : s < t) (h : 1 < x) :
    Dust.symmetry (pair s) s x < Dust.symmetry (pair t) t x ∧
    Dust.order (pair t) t x < Dust.order (pair s) s x :=
  Dust.trade (pair s) (by norm_num : (0:ℝ)<1/2) (score s) (pair t) (score t) p q h

/-- A static family. The source has pressure and the reference device
changes with time. The receiver needs only the exterior area radius. -/
theorem stellar (B : Star.Body) {r G : ℝ} (p : B.R ≤ r) (g : 0 < G) (t : ℝ) :
    Radio.meter G r (1/2) (Radio.send (pair t) (B.outsideJet r 0)) = B.mass G := by
  have k := B.radius.trans_le p
  rw [Radio.absolute (pair t) (by norm_num : (0:ℝ) < 1/2) (score t) g _
    (Tidal.vacuum _ (B.exterior p 0).1) k (by rfl)]
  change |Jet.mass G r (r*0) (r*(B.outer r/r))| = _
  rw [mul_zero,mul_div_cancel₀ _ k.ne',B.sphere_mass p,Star.Body.mass,abs_of_pos (div_pos B.mpos g)]

theorem static_example (t : ℝ) :
    Radio.meter 1 2 (1/2)
      (Radio.send (pair t) (Star.Twins.small.outsideJet 2 0)) = 1/16 := by
  rw [stellar _ (by norm_num [Star.Twins.small]) one_pos]
  norm_num [Star.Body.mass,Star.Body.m,Star.Twins.small]


theorem first_pair :
    Dust.symmetry (pair 4) 4 2 = 5760/11521 ∧
    Dust.order (pair 4) 4 2 = 1/23042 := by
  obtain ⟨l,r⟩ := Dust.signals (pair 4) (score 4) (by norm_num : (0:ℝ)<4)
    (by norm_num : (1:ℝ)<2)
  rw [l,r]
  norm_num [Dust.load,Dust.U]

theorem last_pair :
    Dust.symmetry (pair 60) 60 2 = 23592960/47185921 ∧
    Dust.order (pair 60) 60 2 = 1/94371842 := by
  obtain ⟨l,r⟩ := Dust.signals (pair 60) (score 60) (by norm_num : (0:ℝ)<60)
    (by norm_num : (1:ℝ)<2)
  rw [l,r]
  norm_num [Dust.load,Dust.U]

theorem length_values : Dust.R 4 2 = 32/15 ∧ Dust.R 60 2 = 128/15 := by
  have h (t u : ℝ) (a : 0 < t) (b : 0 < u) (e : t+2^2 = u^3) :
      Dust.root t 2 = u := by
    have s := (Dust.cube a 2).trans e
    rcases lt_trichotomy (Dust.root t 2) u with m|m|m
    · exact False.elim ((pow_lt_pow_left₀ m (Dust.positive a 2).1.le (by decide : 3 ≠ 0)).ne s)
    · exact m
    · exact False.elim ((pow_lt_pow_left₀ m b.le (by decide : 3 ≠ 0)).ne s.symm)
  have r := h 4 2 (by norm_num) (by norm_num) (by norm_num)
  have v := h 60 4 (by norm_num) (by norm_num) (by norm_num)
  norm_num [Dust.R,Dust.shape,r,v]

theorem six_powers :
    Dust.R 60 2 = 4 * Dust.R 4 2 ∧
    4096 * (Dust.order (pair 60) 60 2 / Dust.symmetry (pair 60) 60 2) =
      Dust.order (pair 4) 4 2 / Dust.symmetry (pair 4) 4 2 := by
  rw [length_values.1,length_values.2,first_pair.1,first_pair.2,last_pair.1,last_pair.2]
  norm_num

/-- Evaluation from the transmitted symmetry gains only. No source term
or integral is used in verifying these two radical expressions. -/
theorem raw_meter :
    Radio.meter 1 (32/15) (1/2) (5760/11521) = 1024/30375 ∧
    Radio.meter 1 (128/15) (1/2) (23592960/47185921) = 1024/30375 := by
  have r : √((5/9)*Rate.squared (1/2) (5760/11521)) = 1/144 := by
    rw [show (5/9)*Rate.squared (1/2) (5760/11521) = (1/144)^2 by norm_num [Rate.squared],
      sqrt_sq (by norm_num)]
  have v : √((5/9)*Rate.squared (1/2) (23592960/47185921)) = 1/9216 := by
    rw [show (5/9)*Rate.squared (1/2) (23592960/47185921) = (1/9216)^2 by norm_num [Rate.squared],
      sqrt_sq (by norm_num)]
  rw [Radio.meter,Radio.meter,r,v]
  norm_num

theorem joint :
    knob 4 ≠ knob 60 ∧ (pair 4).I = 1/2 ∧ (pair 60).I = 1/2 ∧
    readMass 1 4 2 = (report 1 60).toReal ∧ readMass 1 60 2 = (report 1 4).toReal ∧
    (report 1 60).toReal = 1024/30375 ∧ (report 1 4).toReal = 1024/30375 := by
  have a : (0:ℝ) < 4 := by norm_num
  have b : (0:ℝ) < 60 := by norm_num
  have c : (1:ℝ) < 2 := by norm_num
  refine ⟨by norm_num [knob],contrast 4,contrast 60,(agreement one_pos a b c).1,
    (agreement one_pos b a c).1,?_,?_⟩
  · simpa using (integral one_pos b).2.1
  · simpa using (integral one_pos a).2.1

#print axioms different_programs
#print axioms speed
#print axioms response
#print axioms curve
#print axioms value
#print axioms sealed
#print axioms distinguishable
#print axioms slice
#print axioms score
#print axioms stored
#print axioms contrast
#print axioms coverage
#print axioms integral
#print axioms exterior
#print axioms agreement
#print axioms changing
#print axioms stellar
#print axioms static_example
#print axioms first_pair
#print axioms last_pair
#print axioms length_values
#print axioms six_powers
#print axioms raw_meter
#print axioms joint

end SymmetryOrder.Laboratory
