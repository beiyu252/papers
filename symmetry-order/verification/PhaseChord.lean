import FiniteClock

/-!
# Half-angle chords from a two-arm current

The infinitesimal response of a phase difference is obtained by
a symmetric population shift. No comparison invariant, preferred
origin, metric on trajectories or conserved energy is assumed.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false

namespace Calibration
open Real Moving

variable (D : Drive) (t x y : ℝ)

def slope (z : ℝ) := (D.v t (z+π/2)-D.v t (z-π/2))/2

theorem local_slope (z : ℝ) : HasDerivAt (D.v t) (slope D t z) z := D.shift t z

theorem small (z : ℝ) : |slope D t z| < 1 := by
  rw [← (local_slope D t z).deriv]
  exact D.small t z

def chord (x y : ℝ) := sin ((x-y)/2)

def rate (z : ℝ) := slope D t z/2

theorem rate_bound (z : ℝ) : |rate D t z| < 1/2 := by
  rw [rate,abs_div,abs_of_pos (show (0:ℝ) < 2 by norm_num)]
  exact div_lt_div_of_pos_right (small D t z) (by norm_num)

theorem harmonic (z : ℝ) :
    ∃ a b c : ℝ, (∀ r, D.v t r = a+b*cos r+c*sin r) ∧
      slope D t z = -b*sin z+c*cos z := by
  refine ⟨(D.left.p t+D.left.q t)/2-(D.right.p t+D.right.q t)/2,
    (D.left.p t-D.left.q t)/2-(D.right.p t-D.right.q t)/2,
    D.left.r t-D.right.r t, ?_, ?_⟩
  · intro r
    rw [Drive.v,Port.phase,Port.phase]
    ring
  · simp only [slope,Drive.v,Port.phase,cos_add_pi_div_two,cos_sub_pi_div_two,
      sin_add_pi_div_two,sin_sub_pi_div_two]
    ring

theorem identity :
    (D.v t x-D.v t y)/2*cos ((x-y)/2) =
      (rate D t x+rate D t y)*chord x y := by
  obtain ⟨a,b,c,h,_⟩ := harmonic D t 0
  have k (z : ℝ) : slope D t z = -b*sin z+c*cos z := by
    rw [slope,h,h,cos_add_pi_div_two,cos_sub_pi_div_two,sin_add_pi_div_two,
      sin_sub_pi_div_two]
    ring
  rw [h,h,rate,rate,k,k,chord]
  have m (r s : ℝ) :
      (a+b*cos (r+s)+c*sin (r+s)-(a+b*cos (r-s)+c*sin (r-s)))/2*cos s =
      ((-b*sin (r+s)+c*cos (r+s))/2+(-b*sin (r-s)+c*cos (r-s))/2)*sin s := by
    rw [cos_add,cos_sub,sin_add,sin_sub]
    ring
  simpa only [show (x+y)/2+(x-y)/2=x by ring,show (x+y)/2-(x-y)/2=y by ring]
    using m ((x+y)/2) ((x-y)/2)

variable {D} {R S : Moving.Path}

theorem change (p : D.operates R) (q : D.operates S) (s : ℝ) :
    HasDerivAt (fun u => chord (R.a u) (S.a u))
      ((rate D s (R.a s)+rate D s (S.a s))*chord (R.a s) (S.a s)) s := by
  rw [← identity]
  convert (((Drive.diff p s).sub (Drive.diff q s)).div_const 2).sin using 1
  simp only [Pi.sub_apply]
  ring

/-- Pointwise amplitude control at finite times, without smoothness
of the common drive as a function of laboratory time. -/
theorem bound (p : D.operates R) (q : D.operates S) (s t : ℝ) :
    |chord (R.a t) (S.a t)| ≤ |chord (R.a s) (S.a s)| * exp |t-s| := by
  let g := fun r => rate D r (R.a r)+rate D r (S.a r)
  let u := fun r => chord (R.a r) (S.a r)
  have a (r : ℝ) : |g r| ≤ 1 :=
    (abs_add_le _ _).trans (by
      linarith [rate_bound D r (R.a r),rate_bound D r (S.a r)])
  have k (z : ℝ) (h : |z| ≤ 1) : LipschitzWith 1 (fun x : ℝ => z*x) := by
    apply LipschitzWith.of_dist_le_mul
    intro x y
    simp only [Real.dist_eq,NNReal.coe_one,one_mul,← mul_sub,abs_mul]
    exact mul_le_of_le_one_left (abs_nonneg _) h
  have e (r : ℝ) : HasDerivAt u (g r*u r) r := change p q r
  rcases le_total s t with b|b
  · have w := Drive.compare (w := fun r x => g r*x) (fun r => k _ (a r)) b e
      (f := u) (g := fun _ => 0)
      (fun r => by simp only [mul_zero]; exact hasDerivAt_const _ _)
    rw [abs_of_nonneg (sub_nonneg.mpr b)]
    simpa only [u,Real.dist_eq,sub_zero] using w
  · have r (z : ℝ) : HasDerivAt (fun y => u (-y)) ((-g (-z))*u (-z)) z := by
      simpa only [Function.comp_def,mul_neg_one,neg_mul] using
        (e (-z)).comp z (hasDerivAt_id' z).neg
    have w := Drive.compare (w := fun r x => -g (-r)*x)
      (fun r => k _ (by rw [abs_neg]; exact a _)) (neg_le_neg b) r
      (f := fun y => u (-y)) (g := fun _ => 0)
      (fun z => by simp only [mul_zero]; exact hasDerivAt_const _ _)
    rw [abs_of_nonpos (sub_nonpos.mpr b)]
    simpa only [neg_neg,neg_sub_neg,neg_sub,u,Real.dist_eq,sub_zero] using w

theorem persistent (p : D.operates R) (q : D.operates S)
    {s : ℝ} (e : chord (R.a s) (S.a s) ≠ 0) (t : ℝ) :
    chord (R.a t) (S.a t) ≠ 0 := by
  intro h
  have a := bound p q t s
  rw [h,abs_zero,zero_mul] at a
  exact e (abs_nonpos_iff.mp a)

theorem ordered (p : D.operates R) (q : D.operates S) {s : ℝ}
    (h : R.a s < S.a s) (t : ℝ) : R.a t < S.a t := by
  by_contra! e
  have c : Continuous (fun r => R.a r-S.a r) :=
    continuous_iff_continuousAt.mpr fun r =>
      ((R.motion r).sub (S.motion r)).continuousAt
  obtain ⟨r,er⟩ := intermediate_value_univ s t c
    (show (0:ℝ) ∈ Icc (R.a s-S.a s) (R.a t-S.a t) from
      ⟨sub_nonpos.mpr h.le,sub_nonneg.mpr e⟩)
  have a : R = S := Drive.same p q (sub_eq_zero.mp er)
  exact lt_irrefl _ (a ▸ h : S.a s < S.a s)

def next (R : Moving.Path) : Moving.Path where
  a t := R.a t+2*π
  u := R.u
  motion t := (R.motion t).add_const _
  slow := R.slow

theorem turns (p : D.operates R) : D.operates (next R) := by
  apply (D.equation _).mpr
  intro t
  obtain ⟨a,b,c,h,_⟩ := harmonic D t 0
  change R.u t = D.v t (R.a t+2*π)
  rw [(D.equation _).mp p,h,h,cos_add_two_pi,sin_add_two_pi]

theorem nearby (p : D.operates R) (q : D.operates S) (s t : ℝ) :
    |R.a s-S.a s| < 2*π ↔ |R.a t-S.a t| < 2*π := by
  have a (i j : ℝ) (b : |R.a i-S.a i| < 2*π) : |R.a j-S.a j| < 2*π := by
    rw [abs_lt] at b ⊢
    have v : S.a j < R.a j+2*π :=
      ordered q (turns p) (s := i) (by change S.a i < R.a i+2*π; linarith) j
    have w : R.a j < S.a j+2*π :=
      ordered p (turns q) (s := i) (by change R.a i < S.a i+2*π; linarith) j
    constructor <;> linarith
  exact ⟨a s t,a t s⟩

end Calibration
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Calibration.local_slope
#print axioms SymmetryOrder.Controller.Calibration.small
#print axioms SymmetryOrder.Controller.Calibration.rate_bound
#print axioms SymmetryOrder.Controller.Calibration.harmonic
#print axioms SymmetryOrder.Controller.Calibration.identity
#print axioms SymmetryOrder.Controller.Calibration.change
#print axioms SymmetryOrder.Controller.Calibration.bound
#print axioms SymmetryOrder.Controller.Calibration.persistent
#print axioms SymmetryOrder.Controller.Calibration.ordered
#print axioms SymmetryOrder.Controller.Calibration.turns
#print axioms SymmetryOrder.Controller.Calibration.nearby
