import SmoothLoss

/-!
# An independent clock-current experiment

Two real quadratures enter each detector. The apparatus is calibrated
by two strictly positive count rates summing to one at every phase.
The sensitivity bound, hence the backwards stability estimate, is
derived from those readings rather than required of the solution map.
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


/-- A two-arm population measurement at the indicated clock phase. -/
structure Port where
  p : ℝ → ℝ
  q : ℝ → ℝ
  r : ℝ → ℝ

def Port.read (D : Port) (t z : ℝ) :=
  D.p t * (cos (z/2))^2 + D.q t * (sin (z/2))^2 +
    2 * D.r t * cos (z/2) * sin (z/2)

theorem Port.phase (D : Port) (t z : ℝ) :
    D.read t z = (D.p t+D.q t)/2 + (D.p t-D.q t)/2 * cos z + D.r t*sin z := by
  have a := cos_two_mul (z/2)
  have b := sin_two_mul (z/2)
  rw [mul_div_cancel₀ _ (two_ne_zero : (2:ℝ) ≠ 0)] at a b
  have c : (sin (z/2))^2 = 1-(cos (z/2))^2 := by linarith [sin_sq_add_cos_sq (z/2)]
  rw [read,a,b,c]
  ring

structure Drive where
  left : Port
  right : Port
  supply : ∀ t z, left.read t z + right.read t z = 1
  lit : ∀ t z, 0 < left.read t z ∧ 0 < right.read t z

namespace Drive
variable (D : Drive)

def v (t z : ℝ) := D.left.read t z - D.right.read t z

theorem light (t z : ℝ) : |D.v t z| < 1 := by
  rw [v,abs_lt]
  obtain ⟨a,b⟩ := D.lit t z
  constructor <;> linarith only [a,b,D.supply t z]

theorem shift (t z : ℝ) :
    HasDerivAt (D.v t) ((D.v t (z+π/2)-D.v t (z-π/2))/2) z := by
  have f (E : Port) :
      HasDerivAt (E.read t) ((E.read t (z+π/2)-E.read t (z-π/2))/2) z := by
    rw [show E.read t = _ from funext (E.phase t)]
    convert ((hasDerivAt_const z ((E.p t+E.q t)/2)).add
      ((hasDerivAt_id' z).cos.const_mul ((E.p t-E.q t)/2))).add
      ((hasDerivAt_id' z).sin.const_mul (E.r t)) using 1
    dsimp only
    rw [cos_add_pi_div_two,cos_sub_pi_div_two,sin_add_pi_div_two,sin_sub_pi_div_two]
    ring
  convert (f D.left).sub (f D.right) using 1
  unfold v
  ring

theorem small (t z : ℝ) : |deriv (D.v t) z| < 1 := by
  rw [(D.shift t z).deriv,abs_lt]
  obtain ⟨a,b⟩ := abs_lt.mp (D.light t (z+π/2))
  obtain ⟨c,d⟩ := abs_lt.mp (D.light t (z-π/2))
  constructor <;> linarith

theorem bound (t : ℝ) : LipschitzWith 1 (D.v t) := by
  apply lipschitzWith_of_nnnorm_deriv_le (fun z => (D.shift t z).differentiableAt)
  intro z
  change ‖deriv _ _‖ ≤ ((1:NNReal):ℝ)
  rw [NNReal.coe_one,norm_eq_abs]
  exact (D.small t z).le

def operates (R : Path) :=
  ∀ t x, R.current t x = R.density t x * D.v t (R.center t x)

theorem equation (R : Path) : D.operates R ↔ ∀ t, R.u t = D.v t (R.a t) := by
  constructor
  · intro p t
    have d := p t 0
    rw [Path.current,R.local_read,mul_comm] at d
    exact mul_left_cancel₀ (R.causal t 0).1.ne' d
  · intro p t x
    rw [Path.current,p,R.local_read,mul_comm]

theorem compare {f g : ℝ → ℝ} {s t : ℝ} {w : ℝ → ℝ → ℝ}
    (h : ∀ r, LipschitzWith 1 (w r)) (a : s ≤ t)
    (p : ∀ r, HasDerivAt f (w r (f r)) r) (q : ∀ r, HasDerivAt g (w r (g r)) r) :
    dist (f t) (g t) ≤ dist (f s) (g s) * exp (t-s) := by
  have e := dist_le_of_trajectories_ODE h
    (show ContinuousOn f (Icc s t) from fun r _ => (p r).continuousAt.continuousWithinAt)
    (fun r _ => (p r).hasDerivWithinAt)
    (show ContinuousOn g (Icc s t) from fun r _ => (q r).continuousAt.continuousWithinAt)
    (fun r _ => (q r).hasDerivWithinAt) le_rfl t ⟨a,le_rfl⟩
  simpa using e

variable {D} {R S : Path} (p : D.operates R) (q : D.operates S)

theorem diff (p : D.operates R) (t : ℝ) :
    HasDerivAt R.a (D.v t (R.a t)) t := by
  rw [← (D.equation _).mp p t]
  exact R.motion t

theorem later (p : D.operates R) (q : D.operates S) (s t : ℝ) :
    dist (R.a t) (S.a t) ≤ dist (R.a s) (S.a s) * exp |t-s| := by
  rcases le_total s t with k|k
  · rw [abs_of_nonneg (sub_nonneg.mpr k)]
    exact compare D.bound k (diff p) (diff q)
  · let w := fun r z => -D.v (-r) z
    have h (r : ℝ) : LipschitzWith 1 (w r) := by
      intro x y
      unfold w
      rw [edist_neg_neg]
      exact D.bound _ x y
    have b (T : Path) (j : D.operates T) (r : ℝ) :
        HasDerivAt (fun y => T.a (-y)) (w r (T.a (-r))) r := by
      simpa only [Function.comp_def,w,mul_neg_one] using
        (diff j (-r)).comp r (hasDerivAt_id' r).neg
    have a := compare h (neg_le_neg k) (b R p) (b S q)
    rw [abs_of_nonpos (sub_nonpos.mpr k)]
    simpa only [neg_neg,neg_sub_neg,neg_sub] using a

theorem same (p : D.operates R) (q : D.operates S)
    {s : ℝ} (e : R.a s = S.a s) : R = S := by
  have g : R.a = S.a := by
    funext t
    have a := later p q s t
    rw [e,dist_self,zero_mul] at a
    exact dist_le_zero.mp a
  have d : R.u = S.u := funext fun r =>
    ((D.equation _).mp p r).trans (by rw [g,← (D.equation _).mp q r])
  cases R
  cases S
  congr

theorem past (p : D.operates R) (q : D.operates S)
    {t x : ℝ} (e : R.record t x = S.record t x) : R = S :=
  same p q (R.read e)

end Drive

namespace Pair

def route (t : ℝ) := t/4 - π/2

def half (c r : ℝ) : Port where
  p t := c-r*sin (route t)
  q t := c+r*sin (route t)
  r t := r*cos (route t)

theorem output (c r t z : ℝ) :
    (half c r).read t z = c + r*sin (z-route t) := by
  rw [Port.phase,sin_sub]
  simp only [half]
  ring

def drive : Drive where
  left := half (5/8) (1/4)
  right := half (3/8) (-1/4)
  supply t z := by rw [output,output];ring
  lit t z := by
    rw [output,output]
    constructor <;> linarith [neg_one_le_sin (z-route t),sin_le_one (z-route t)]

theorem control (t z : ℝ) : drive.v t z = 1/4 + sin (z-route t)/2 := by
  change (half _ _).read t z - (half _ _).read t z = _
  rw [output,output]
  ring

def ray (d : ℝ) : Path where
  a t := route t + d
  u _ := 1/4
  motion t := (((hasDerivAt_id' t).div_const 4).sub_const (π/2)).add_const d
  slow _ := by norm_num

theorem follows {d : ℝ} (e : sin d = 0) : drive.operates (ray d) := by
  apply (drive.equation _).mpr
  intro t
  rw [control]
  simp [ray,e]

theorem parallel : drive.operates (ray 0) ∧ drive.operates (ray π) :=
  ⟨follows sin_zero,follows sin_pi⟩

theorem distinct (t : ℝ) : (ray 0).a t ≠ (ray π).a t := by
  simp [ray,pi_ne_zero]

theorem visible (t : ℝ) :
    |(ray 0).a t| = |(ray π).a t| ↔ t = 0 := by
  rw [abs_eq_abs]
  simp only [ray,route]
  constructor
  · rintro (p|p) <;> linarith [pi_pos]
  · intro p
    right
    linarith

end Pair

end Moving
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Moving.Port.phase
#print axioms SymmetryOrder.Controller.Moving.Drive.light
#print axioms SymmetryOrder.Controller.Moving.Drive.shift
#print axioms SymmetryOrder.Controller.Moving.Drive.small
#print axioms SymmetryOrder.Controller.Moving.Drive.bound
#print axioms SymmetryOrder.Controller.Moving.Drive.equation
#print axioms SymmetryOrder.Controller.Moving.Drive.compare
#print axioms SymmetryOrder.Controller.Moving.Drive.diff
#print axioms SymmetryOrder.Controller.Moving.Drive.later
#print axioms SymmetryOrder.Controller.Moving.Drive.same
#print axioms SymmetryOrder.Controller.Moving.Drive.past
#print axioms SymmetryOrder.Controller.Moving.Pair.output
#print axioms SymmetryOrder.Controller.Moving.Pair.control
#print axioms SymmetryOrder.Controller.Moving.Pair.follows
#print axioms SymmetryOrder.Controller.Moving.Pair.parallel
#print axioms SymmetryOrder.Controller.Moving.Pair.distinct
#print axioms SymmetryOrder.Controller.Moving.Pair.visible
