import MovingTube

/-!
# Two smooth geometries with exactly the same late measurements

An invariant made from the transverse Einstein eigenvalue and its
gradient detects the difference. Even full late germs agree. This is
an obstruction for an incomplete constitutive law. No conclusion
about a well-posed Einstein matter model follows from this example.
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


namespace Path
variable (R : Path)

/-- Norm squared of the spacetime gradient of the angular stress. -/
def normSq (t x : ℝ) :=
  (deriv (R.density t) x)^2 -
    (deriv (fun s => R.density s x) t / R.lapse t x)^2

def check (t x : ℝ) :=
  16*(√(R.density t x))^5*(1-√(R.density t x)) - R.normSq t x

theorem spatial (t x : ℝ) :
    deriv (R.density t) x = slope (x-R.a t) := by
  have p : HasDerivAt (R.density t) (slope (x-R.a t)) x := by
    simpa only [Function.comp_def,density,mul_one] using
      (mark (x-R.a t)).comp x ((hasDerivAt_id' x).sub_const (R.a t))
  exact p.deriv

theorem inverse (t x : ℝ) :
    √(R.density t x) = 1/(1+(x-R.a t)^2) := by
  rw [density,peak,sqrt_div (by norm_num),sqrt_one,sqrt_sq (by positivity)]

theorem invariant (t x : ℝ) :
    R.check t x = (slope (x-R.a t) * R.u t / R.lapse t x)^2 := by
  have a : HasDerivAt (fun s => R.density s x) (slope (x-R.a t) * -R.u t) t :=
    (mark _).comp _ ((R.motion t).const_sub x)
  have b : 16*(√(R.density t x))^5*(1-√(R.density t x)) = (slope (x-R.a t))^2 := by
    rw [R.inverse,slope]
    have : 0 < 1+(x-R.a t)^2 := by positivity
    field_simp
    ring
  rw [check,b,normSq,R.spatial,a.deriv]
  ring

def record (t : ℝ) (x : ℝ) :=
  (R.lapse t x,R.density t x,R.current t x,deriv (R.density t) x)

def center (t x : ℝ) :=
  x + deriv (R.density t) x / (4*(√(R.density t x))^3)

theorem local_read (t x : ℝ) : R.center t x = R.a t := by
  rw [center,R.spatial,R.inverse,slope]
  have : 0 < 1+(x-R.a t)^2 := by positivity
  field_simp
  ring

theorem read {S : Path} {t x : ℝ} (h : R.record t x = S.record t x) : R.a t = S.a t := by
  have p := congrArg (fun w : ℝ × ℝ × ℝ × ℝ => x + w.2.2.2 / (4*(√w.2.1)^3)) h
  exact (R.local_read t x).symm.trans (p.trans (S.local_read _ _))

theorem witness {t : ℝ} (h : R.u t ≠ 0) :
    0 < R.check t (R.a t + 1) := by
  rw [R.invariant,add_sub_cancel_left]
  have p : 0 < R.lapse t (R.a t + 1) := Cylinder.pos _
  exact sq_pos_of_ne_zero (div_ne_zero (mul_ne_zero (by norm_num [slope]) h) p.ne')

end Path

theorem rate (z : ℝ) :
    HasDerivAt expNegInvGlue ((z⁻¹)^2 * expNegInvGlue z) z := by
  simpa using expNegInvGlue.hasDerivAt_polynomial_eval_inv_mul 1 z

theorem modest (z : ℝ) : (z⁻¹)^2 * expNegInvGlue z < 4 := by
  by_cases k : z ≤ 0
  · rw [expNegInvGlue.zero_of_nonpos k]
    norm_num
  rw [expNegInvGlue,if_neg k,exp_neg,← div_eq_mul_inv,div_lt_iff₀ (exp_pos _)]
  have a : 0 < z⁻¹ := inv_pos.mpr (lt_of_not_ge k)
  have b := Real.add_one_le_exp (z⁻¹/2)
  have h : (z⁻¹)^2 < (2*exp (z⁻¹/2))^2 :=
    pow_lt_pow_left₀ (by linarith) a.le (by decide)
  rw [mul_pow,pow_two (exp _),← exp_add,add_halves] at h
  linarith

def quiet : Path where
  a _ := 0
  u _ := 0
  motion t := hasDerivAt_const _ _
  slow _ := by norm_num

def wave : Path where
  a t := expNegInvGlue (-t-1)/4
  u t := -(((-t-1)⁻¹)^2 * expNegInvGlue (-t-1))/4
  motion t := by
    simpa only [Function.comp_def,mul_neg_one] using
      ((rate (-t-1)).comp t ((hasDerivAt_id' t).neg.sub_const 1)).div_const 4
  slow t := by
    have a : 0 ≤ ((-t-1)⁻¹)^2 * expNegInvGlue (-t-1) :=
      mul_nonneg (sq_nonneg _) (expNegInvGlue.nonneg _)
    rw [abs_div,abs_neg,abs_of_nonneg a,abs_of_pos (show (0:ℝ) < 4 by norm_num)]
    linarith only [modest (-t-1)]

open scoped ContDiff

theorem smooth : ContDiff ℝ ∞ wave.a := by
  change ContDiff ℝ ∞ (fun t : ℝ => expNegInvGlue (-t-1)/4)
  fun_prop

theorem end_match (t : ℝ) (h : -1 ≤ t) : wave.a t = quiet.a t ∧ wave.u t = quiet.u t := by
  simp [wave,quiet,expNegInvGlue.zero_of_nonpos (show -t-1 ≤ 0 by linarith)]

theorem flow : wave.u (-2) ≠ 0 := by
  have a : 0 < expNegInvGlue 1 := expNegInvGlue.pos_of_pos (by norm_num)
  norm_num [wave,a.ne']

def snapshot (R : Path) (t : ℝ) := (R.record t, fun x c => R.geom t x c)

theorem late (t : ℝ) (h : -1 ≤ t) : snapshot wave t = snapshot quiet t := by
  obtain ⟨a,b⟩ := end_match _ h
  apply Prod.ext
  · change wave.record t = quiet.record t
    funext x
    simp only [Path.record,Path.current,Path.spatial,Path.lapse,Path.density,a,b]
  · funext x c
    change wave.geom t x c = quiet.geom t x c
    simp only [Path.geom,a,b]

theorem germ : snapshot wave =ᶠ[𝓝 0] snapshot quiet := by
  filter_upwards [Ioi_mem_nhds (show (-1:ℝ) < 0 by norm_num)] with t ht
  exact late _ (le_of_lt ht)

theorem early : snapshot wave (-2) ≠ snapshot quiet (-2) := by
  intro e
  have p : wave.record (-2) 0 = quiet.record (-2) 0 :=
    congrFun (congrArg Prod.fst e) _
  have m := wave.read p
  norm_num [wave,quiet] at m

/-- A point with this pair of scalar readings cannot occur anywhere
in the resting solution. This distinguishes the histories without
using the identity of the radial coordinate. -/
theorem geometric :
    (∀ t x, quiet.check t x = 0) ∧ ∃ t x, 0 < wave.check t x := by
  refine ⟨fun t x => ?_, -2,_,wave.witness flow⟩
  rw [quiet.invariant]
  simp [quiet]

abbrev View := (ℝ → ℝ × ℝ × ℝ × ℝ) × (ℝ → ℝ → Jet)

/-- An instantaneous score that detects every distinction on the
two smooth histories cannot be conserved by all admitted evolutions. -/
theorem loss (S O : View → View → ℝ)
    (zero : ∀ v, S v v + O v v = 0)
    (sep : ∀ v w, v ≠ w → 0 < S v w + O v w) :
    S (snapshot wave (-2)) (snapshot quiet (-2)) +
      O (snapshot wave (-2)) (snapshot quiet (-2)) ≠
    S (snapshot wave 0) (snapshot quiet 0) + O (snapshot wave 0) (snapshot quiet 0) := by
  rw [late 0 (by norm_num),zero]
  exact (sep _ _ early).ne'

theorem regularity (R : Path) (p : ContDiff ℝ ∞ R.a) :
    ContDiff ℝ ∞ (fun w : ℝ × ℝ => R.lapse w.1 w.2) ∧
    ContDiff ℝ ∞ (fun w : ℝ × ℝ => R.density w.1 w.2) ∧
    ContDiff ℝ ∞ (fun w : ℝ × ℝ => R.current w.1 w.2) := by
  have u : R.u = deriv R.a := funext (fun t => (R.motion t).deriv.symm)
  have v : ContDiff ℝ ∞ R.u := by
    rw [u]
    exact (contDiff_infty_iff_deriv.mp p).2
  have d : ContDiff ℝ ∞ (fun w : ℝ × ℝ => R.density w.1 w.2) := by
    unfold Path.density peak
    fun_prop (disch := intro w; positivity)
  refine ⟨?_,d,(v.comp contDiff_fst).mul d⟩
  unfold Path.lapse N
  fun_prop (disch := intro w; positivity)

theorem smooth_pair :
    ContDiff ℝ ∞ wave.a ∧ ContDiff ℝ ∞ quiet.a ∧
    (∀ t, -1 ≤ t → snapshot wave t = snapshot quiet t) ∧
    snapshot wave (-2) ≠ snapshot quiet (-2) :=
  ⟨smooth,contDiff_const,late,early⟩

end Moving
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Moving.Path.spatial
#print axioms SymmetryOrder.Controller.Moving.Path.inverse
#print axioms SymmetryOrder.Controller.Moving.Path.invariant
#print axioms SymmetryOrder.Controller.Moving.Path.local_read
#print axioms SymmetryOrder.Controller.Moving.Path.read
#print axioms SymmetryOrder.Controller.Moving.Path.witness
#print axioms SymmetryOrder.Controller.Moving.rate
#print axioms SymmetryOrder.Controller.Moving.modest
#print axioms SymmetryOrder.Controller.Moving.smooth
#print axioms SymmetryOrder.Controller.Moving.end_match
#print axioms SymmetryOrder.Controller.Moving.flow
#print axioms SymmetryOrder.Controller.Moving.late
#print axioms SymmetryOrder.Controller.Moving.germ
#print axioms SymmetryOrder.Controller.Moving.early
#print axioms SymmetryOrder.Controller.Moving.geometric
#print axioms SymmetryOrder.Controller.Moving.loss
#print axioms SymmetryOrder.Controller.Moving.regularity
#print axioms SymmetryOrder.Controller.Moving.smooth_pair
