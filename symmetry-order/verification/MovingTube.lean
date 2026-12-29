import SealedSystem

/-!
# A translating pressure profile on a complete spatial line

The spatial metric is fixed. A peak moves under the same local law
for the material, with no radial Einstein flux. Even a conserved,
timelike population current for the clock carriers is allowed.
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


/-- The velocity field of the clock carriers in the rod coordinates. -/
structure Path where
  a : ℝ → ℝ
  u : ℝ → ℝ
  motion : ∀ t, HasDerivAt a (u t) t
  slow : ∀ t, |u t| < 1

def peak (x : ℝ) := 1/(1+x^2)^2
def slope (x : ℝ) := -4*x/(1+x^2)^3

theorem mark (x : ℝ) : HasDerivAt peak (slope x) x := by
  convert (hasDerivAt_const x (1:ℝ)).div
    ((((hasDerivAt_id' x).pow 2).const_add 1).pow 2) (by dsimp;positivity) using 1
  simp only [Pi.pow_apply,slope,Nat.cast_ofNat,Nat.reduceSub,pow_one,mul_one]
  have r : 0 < 1+x^2 := by positivity
  field_simp
  ring

theorem mark_pos (x : ℝ) : 0 < peak x := by unfold peak;positivity

theorem id_peak (x : ℝ) : peak x = Material.transverse 4 (N x) := by
  rw [Lattice.Tube.law,show N x ^ 4 = (1+x^2)^2 by rw [← Cylinder.square];ring]
  exact one_div _

namespace Path
variable (R : Path)

def lapse (t x : ℝ) := N (x-R.a t)
def density (t x : ℝ) := peak (x-R.a t)
def current (t x : ℝ) := R.u t * R.density t x

def geom (t x c : ℝ) :=
  let y := x - R.a t
  Material.jet (N y) (y/N y) (1/N y^3) (-R.u t * Cylinder.bend y/N y) c

theorem derivs (t x : ℝ) :
    HasDerivAt (R.lapse t) ((x-R.a t)/R.lapse t x) x ∧
    HasDerivAt (fun y => (y-R.a t)/R.lapse t y) (1/(R.lapse t x)^3) x ∧
    HasDerivAt (fun s => Cylinder.slopeN (x-R.a s))
      (-R.u t * Cylinder.bend (x-R.a t)) t := by
  have j := (hasDerivAt_id' x).sub_const (R.a t)
  refine ⟨?_,?_,?_⟩
  · simpa only [Function.comp_def,lapse,mul_one] using
      (Cylinder.derivative (x-R.a t)).comp x j
  · simpa only [Function.comp_def,lapse,mul_one] using
      (Lattice.Tube.slope (x-R.a t)).comp x j
  · simpa only [Function.comp_def,mul_comm] using
      (Cylinder.gradients (x-R.a t)).2.comp t ((R.motion t).const_sub x)

theorem metric (t x c : ℝ) :
    (R.geom t x c).einstein = Jet.block 1 0 0 (-1) (R.density t x) ∧
    (R.geom t x c).speeds = 0 ∧
    gauss (R.geom t x c).spatial (R.geom t x c).speeds = Intrinsic.diagonal 1 0 0 := by
  unfold geom
  rw [(Material.curvature _ _ _ _ _).1]
  refine ⟨?_,(Material.curvature _ _ _ _ _).2⟩
  simp only [density,peak,div_div,show ∀ z : ℝ, N z ^ 3 * N z = (1+z^2)^2 from
    fun z => by rw [← Cylinder.square];ring]

theorem causal (t x : ℝ) :
    0 < R.density t x ∧ R.density t x ≤ 1 ∧
      |R.current t x| < R.lapse t x * R.density t x := by
  have a : 0 < R.density t x := mark_pos _
  have b : 1 ≤ R.lapse t x := Cylinder.minimum _
  refine ⟨a,?_,?_⟩
  · rw [density,id_peak]
    exact Material.dominant (by norm_num) b
  · rw [current,abs_mul,abs_of_pos a]
    exact (mul_lt_mul_of_pos_right ((R.slow t).trans_le b) a)

theorem clock (t x : ℝ) :
    deriv (fun s => R.density s x) t + deriv (R.current t) x = 0 := by
  have a : HasDerivAt (fun s => R.density s x) (slope (x-R.a t) * -R.u t) t :=
    (mark _).comp _ ((R.motion t).const_sub x)
  have b : HasDerivAt (R.density t) (slope (x-R.a t)) x := by
    simpa only [Function.comp_def,density,mul_one] using
      (mark (x-R.a t)).comp x ((hasDerivAt_id' x).sub_const (R.a t))
  have d : HasDerivAt (R.current t) (R.u t * slope (x-R.a t)) x := b.const_mul _
  rw [a.deriv,d.deriv]
  ring

theorem diminishes (t : ℝ) :
    Tendsto (R.current t) atTop (𝓝 0) ∧ Tendsto (R.current t) atBot (𝓝 0) := by
  have g {F : Filter ℝ} (h : Tendsto (fun x => |x-R.a t|) F atTop) :
      Tendsto (R.current t) F (𝓝 0) := by
    have k := (tendsto_pow_atTop (by decide : (2:ℕ) ≠ 0)).comp h
    simp only [Function.comp_def,sq_abs] at k
    have w : Tendsto (fun x => 1+(x-R.a t)^2) F atTop :=
      tendsto_atTop_mono (fun _ => le_add_of_nonneg_left zero_le_one) k
    unfold current density peak
    simpa only [Function.comp_def,one_div,mul_zero] using
      (tendsto_inv_atTop_zero.comp ((tendsto_pow_atTop (by decide : (2:ℕ) ≠ 0)).comp w)).const_mul (R.u t)
  simp only [sub_eq_add_neg] at g
  constructor
  · exact g (tendsto_atTop_mono (fun _ => le_abs_self _)
      (tendsto_atTop_add_const_right _ (-R.a t) tendsto_id))
  · exact g (tendsto_atTop_mono (fun _ => neg_le_abs _)
      (tendsto_neg_atBot_atTop.comp (tendsto_atBot_add_const_right _ (-R.a t) tendsto_id)))

theorem upper (t x : ℝ) : R.lapse t x ≤ N x + |R.a t| := by
  have p := Cylinder.pos x
  have q : -x*R.a t ≤ N x * |R.a t| := by
    refine (le_abs_self _).trans ?_
    rw [abs_mul,abs_neg]
    exact mul_le_mul_of_nonneg_right
      (le_of_sq_le_sq (by rw [sq_abs,Cylinder.square];linarith) p.le) (abs_nonneg _)
  apply le_of_sq_le_sq _ (by positivity)
  rw [lapse,Cylinder.square,add_sq,Cylinder.square,sq_abs]
  linarith

def signal (a b x y : ℝ) :=
  ∃ f d : ℝ → ℝ, f a = x ∧ f b = y ∧ ∀ t ∈ Icc a b,
    HasDerivWithinAt f (d t) (Icc a b) t ∧ (d t)^2 ≤ R.lapse t (f t)^2

theorem segment (a b : ℝ) :
    ∃ K : ℝ, 0 < K ∧ ∀ s t, a ≤ s → s ≤ t → t ≤ b →
      ∀ x y, R.signal s t x y → dist (Cylinder.arc x) (Cylinder.arc y) ≤ K*(t-s) := by
  have h : Continuous (fun t => |R.a t|) :=
    (continuous_iff_continuousAt.mpr (fun t => (R.motion t).continuousAt)).abs
  obtain ⟨z,hz⟩ := (isCompact_Icc (a := a) (b := b)).bddAbove_image h.continuousOn
  let K := 1+max 0 z
  have kp : 0 < K := add_pos_of_pos_of_nonneg one_pos (le_max_left ..)
  refine ⟨K,kp,?_⟩
  rintro s t ha hs ht _ _ ⟨f,d,rfl,rfl,k⟩
  have g (r : ℝ) (hr : r ∈ Icc s t) :=
    (Cylinder.slope (f r)).comp_hasDerivWithinAt r (k r hr).1
  have l (r : ℝ) (hr : r ∈ Ico s t) : ‖1/N (f r) * d r‖ ≤ K := by
    have m : |R.a r| ≤ max 0 z :=
      (hz (mem_image_of_mem _ ⟨ha.trans hr.1,hr.2.le.trans ht⟩)).trans (le_max_right ..)
    have n : |d r| ≤ R.lapse r (f r) := by
      apply le_of_sq_le_sq _ (Cylinder.pos _).le
      rw [sq_abs]
      exact (k r (Ico_subset_Icc_self hr)).2
    have j := mul_le_mul_of_nonneg_right (Cylinder.minimum (f r)) (le_max_left (0:ℝ) z)
    rw [norm_eq_abs,abs_mul,abs_of_pos (one_div_pos.mpr (Cylinder.pos _)),one_div,
      inv_mul_le_iff₀ (Cylinder.pos _)]
    unfold K
    linarith only [n,m,j,R.upper r (f r)]
  have p := norm_image_sub_le_of_norm_deriv_le_segment' g l _ (right_mem_Icc.mpr hs)
  rw [← dist_eq_norm,dist_comm] at p
  exact p

theorem confined (a b : ℝ) :
    ∃ K : ℝ, 0 < K ∧ ∀ s t, a ≤ s → s ≤ t → t ≤ b →
      ∀ x y, R.signal s t x y → dist (Cylinder.arc x) (Cylinder.arc y) ≤ K*(b-a) := by
  obtain ⟨K,h,p⟩ := R.segment a b
  exact ⟨K,h,fun s t u q v x y e => (p s t u q v x y e).trans
    (mul_le_mul_of_nonneg_left (by linarith) h.le)⟩

theorem closed (a b x : ℝ) :
    ∃ lo hi : ℝ, ∀ s t, a ≤ s → s ≤ t → t ≤ b →
      ∀ y, R.signal s t x y ∨ R.signal s t y x → y ∈ Icc lo hi := by
  obtain ⟨K,_,q⟩ := R.confined a b
  obtain ⟨hi,d⟩ := eventually_atTop.1 (Cylinder.both.1.eventually
    (eventually_gt_atTop (Cylinder.arc x + K*(b-a))))
  obtain ⟨lo,e⟩ := eventually_atBot.1 (Cylinder.both.2.eventually
    (eventually_lt_atBot (Cylinder.arc x - K*(b-a))))
  refine ⟨lo,hi,?_⟩
  intro s t ha hs hb y v
  have p : dist (Cylinder.arc x) (Cylinder.arc y) ≤ K*(b-a) := by
    rcases v with l|l
    · exact q _ _ ha hs hb _ _ l
    · rw [dist_comm]
      exact q _ _ ha hs hb _ _ l
  rw [Real.dist_eq,abs_le] at p
  constructor
  · by_contra! u
    linarith [e y u.le]
  · by_contra! u
    linarith [d y u.le]

end Path

namespace Matter
open SpatialLimit.Shift
open scoped InnerProductSpace ComplexConjugate
local instance (priority := high) : StarModule ℝ M := Shift.starScalar M
local instance (priority := high) : NormOneClass M := Shift.normUnit M
local instance (priority := high) : Module ℝ (selfAdjoint M) := Shift.realAction M

open Lattice Elastic

def device (i : Fin 2) := Material.sample (pulse i 0 2)

theorem input (i : Fin 2) :
    let D := device i
    0 < D.s.split D.ω D.u ∧ D.s.split D.ω D.u ≤ 1/2 ∧ D.density = 1 := by
  change 0 < (power 0 2).split (read (prep i)) 0 ∧
    (power 0 2).split (read (prep i)) 0 ≤ 1/2 ∧
    (power 0 2).actual (read (prep i)) 0 / (4*π) = 1
  rw [(normal i _ _).1,(normal i _ _).2,div_self (by positivity)]
  exact ⟨by rw [freq,if_pos (by decide)];exact drive_pos ..,small _ _,rfl⟩

theorem test (R : Path) (i : Fin 2) (t x : ℝ) :
    let D := device i
    assay D.s D.ω D.u (Elastic.transverse D 4 (R.lapse t x)) := by
  intro D
  rw [Elastic.pressure]
  change assay (power 0 2) (read (prep i)) 0
    (Material.transverse 4 _*((power 0 2).actual (read (prep i)) 0))
  rw [(normal i _ _).1]
  exact sonic _ _ _ _

theorem coupled (R : Path) (i : Fin 2) (t x c : ℝ) :
    let D := device i
    (R.geom t x c).einstein = Response.tensor D 4 (R.lapse t x) ∧
      Response.physical D 4 (R.lapse t x) := by
  intro D
  have a := test R i t x
  have b : linear D.s D.ω D.u = 0 := a.1
  refine ⟨?_,?_⟩
  · rw [(R.metric _ _ _).1,Response.equal _ _ _ b,D.tensor]
    simp only [D,(input i).2.2,Path.density,Path.lapse,id_peak]
    simp
  · simpa only [Response.physical,Response.general,b,zero_div,mul_zero,sub_zero,
      Elastic.transverse] using a.2.2.2

end Matter

end Moving
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Moving.mark
#print axioms SymmetryOrder.Controller.Moving.mark_pos
#print axioms SymmetryOrder.Controller.Moving.id_peak
#print axioms SymmetryOrder.Controller.Moving.Path.derivs
#print axioms SymmetryOrder.Controller.Moving.Path.metric
#print axioms SymmetryOrder.Controller.Moving.Path.causal
#print axioms SymmetryOrder.Controller.Moving.Path.clock
#print axioms SymmetryOrder.Controller.Moving.Path.diminishes
#print axioms SymmetryOrder.Controller.Moving.Path.upper
#print axioms SymmetryOrder.Controller.Moving.Path.segment
#print axioms SymmetryOrder.Controller.Moving.Path.confined
#print axioms SymmetryOrder.Controller.Moving.Path.closed
#print axioms SymmetryOrder.Controller.Moving.Matter.input
#print axioms SymmetryOrder.Controller.Moving.Matter.test
#print axioms SymmetryOrder.Controller.Moving.Matter.coupled
