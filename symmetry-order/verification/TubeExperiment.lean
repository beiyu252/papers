import RadialFlow

/-!
# A powered installation satisfying the full reduced tensor equation

A half-cylinder is instrumented at unit spacings. At any tick and for
either preparation we use the clock and pointer load of that very link.
The material responds to transverse strain with exponent four. Both
normal and spatial stresses are measured, and the same calibration
is used outside active intervals.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false
variable {A : Type*} [CStarAlgebra A]

namespace Lattice
open SpatialLimit.Shift
open scoped InnerProductSpace ComplexConjugate
local instance (priority := high) : StarModule ℝ M := Shift.starScalar M
local instance (priority := high) : NormOneClass M := Shift.normUnit M
local instance (priority := high) : Module ℝ (selfAdjoint M) := Shift.realAction M


open Real Pointer
open Cylinder (T rate openAt)
open scoped Classical

open Material
namespace Tube

theorem slope (x : ℝ) :
    HasDerivAt (fun y => y/Cylinder.N y) (1/Cylinder.N x^3) x := by
  have a := Cylinder.pos x
  convert (hasDerivAt_id' x).div (Cylinder.derivative x) a.ne' using 1
  field_simp
  nlinarith [Cylinder.square x]

def radial : Material.Profile where
  N := Cylinder.N
  v x := x/Cylinder.N x
  z x := 1/Cylinder.N x^3
  future _ _ := Cylinder.pos _
  value := by simp [Cylinder.N]
  outward := by simp
  first _ _ := Cylinder.derivative _
  second _ _ := slope _

theorem law (x : ℝ) : Material.transverse 4 (Cylinder.N x) = (Cylinder.N x^4)⁻¹ := by
  rw [Material.transverse,neg_mul,exp_neg,show (4:ℝ) = ↑(4:ℕ) by norm_num,exp_nat_mul,
    exp_log (Cylinder.pos x)]

theorem dynamics : radial.field 4 := by
  intro x _
  change 1/(Cylinder.N x)^3 = Material.transverse 4 (Cylinder.N x) * Cylinder.N x
  rw [law]
  have a := Cylinder.pos x
  field_simp

def metric : Timeline := ⟨fun _ => radial,continuous_const⟩

def cables : Wiring where
  place i := i
  far := tendsto_natCast_atTop_atTop
  foot := Cylinder.ends
  small := Cylinder.layout.small
  localLinks := Cylinder.layout.localLinks
  left i := i
  right i := i+1
  nn i := Nat.cast_nonneg _
  width i := by linarith
  sits i v hv := by
    rcases (Cylinder.belongs _ _).mp hv with h|h <;> simp [h]

theorem mean_lapse (j : ℕ) : ∃ x ∈ Icc (j:ℝ) (j+1), rate j = Cylinder.N x := by
  have a : Continuous Cylinder.N := by unfold Cylinder.N;fun_prop
  obtain ⟨x,h,d⟩ := average a (show (j:ℝ) ≤ j+1 by linarith)
  rw [add_sub_cancel_left,mul_one] at d
  exact ⟨x,h,d⟩

theorem passage {n j : ℕ} (h : openAt n j) :
    metric.flight T n (j:ℝ) (j+1) := by
  refine ⟨Cylinder.path n j,fun _ => (T.step n)⁻¹,?_,?_,?_⟩
  · simp [Cylinder.path]
  · rw [Cylinder.path,show T.stamp (n+1)-T.stamp n = T.step n from rfl,
      div_self (Cylinder.step_pos n).ne']
  · intro t ht
    refine ⟨add_nonneg (Nat.cast_nonneg _) (div_nonneg (sub_nonneg.mpr ht.1) (T.step_nn _)),?_,?_⟩
    · simpa only [one_div] using ((((hasDerivAt_id' t).sub_const (T.stamp n)).div_const
        (T.step n)).const_add (j:ℝ)).hasDerivWithinAt (s := Icc _ _)
    · change -(Cylinder.N (Cylinder.path n j t))^2 + (T.step n)⁻¹^2 ≤ 0
      rw [add_comm,← sub_eq_add_neg]
      exact sub_nonpos.mpr (pow_le_pow_left₀ (inv_nonneg.mpr (T.step_nn _))
        (Cylinder.speed h ht.1).le _)

def during (t : ℝ) (n : ℕ) := T.stamp n ≤ t ∧ t < T.stamp (n+1)
def indexAt (t : ℝ) (j : ℕ) :=
  if h : ∃ n, during t n then h.choose else j+1

theorem current {t : ℝ} {n : ℕ} (h : during t n) (j : ℕ) : indexAt t j = n := by
  have p (i : ℕ) (a : during t i) (k : ℕ) (b : during t k) : i ≤ k := by
    by_contra! e
    exact lt_irrefl _ (lt_of_lt_of_le b.2 ((T.mono (Nat.succ_le_of_lt e)).trans a.1))
  have v : ∃ n, during t n := ⟨n,h⟩
  rw [indexAt,dif_pos v]
  exact le_antisymm (p _ v.choose_spec _ h) (p _ h _ v.choose_spec)

theorem epoch (n j : ℕ) : indexAt (T.stamp n) j = n :=
  current ⟨le_rfl,sub_pos.mp (Cylinder.step_pos n)⟩ j

theorem terminal {t : ℝ} (h : T.stop ≤ t) (j : ℕ) : power (indexAt t j) j = dark := by
  have a : ¬∃ n, during t n := by
    rintro ⟨n,b⟩
    exact b.2.not_ge ((T.before _).trans h)
  rw [indexAt,dif_neg a]
  exact if_neg fun u => (Nat.lt_two_pow_self (n := j+1)).not_ge
    (u.2.2.trans (Nat.le_succ _))

def piece (i : Fin 2) (t x : ℝ) : Material.Sample M :=
  Material.sample (pulse i (indexAt t ⌊x⌋₊) ⌊x⌋₊)

theorem distributed (i : Fin 2) (t x : ℝ) : (piece i t x).density = 1 := by
  change (power (indexAt t ⌊x⌋₊) ⌊x⌋₊).actual (read (prep i)) 0 / (4*π) = 1
  rw [(normal i _ _).1,div_self (by positivity)]

theorem coupled (i : Fin 2) (c : ℝ → ℝ → ℝ) :
    metric.coupled 4 (piece i) (fun _ _ => 0) c := by
  intro t
  apply (radial.equivalent _ _ _ _).mpr
  exact ⟨fun x _ => distributed i t x,dynamics⟩

def powered (i : Fin 2) (c : ℝ → ℝ → ℝ) : Installation M 0 4 where
  R := metric
  W := cables
  T := T
  D := net
  S := piece i
  timeGradient _ _ := 0
  frame := c
  tensor := coupled i c
  port := pulse i
  pointer j := .pointer (Lattice.log i j)
  material n e := by
    change piece i (T.stamp n) (e:ℝ) = _
    rw [piece,Nat.floor_natCast,epoch]
  rods _ _ := rfl
  rate _ j := rate j
  clock n j := by
    obtain ⟨x,h,a⟩ := mean_lapse j
    exact ⟨_,left_mem_Icc.mpr (T.mono (Nat.le_succ n)),x,h,a⟩
  tick _ _ := rfl
  area := Lattice.area
  sits := (system i).sits
  matching := (system i).matching
  support := (system i).support
  crosses n j U x hx ha := by
    by_cases h : openAt n j
    · exact Or.inl (passage h)
    · rw [idle i h] at ha
      exact (ha hx).elim

theorem threshold (i : Fin 2) (c : ℝ → ℝ → ℝ) :
    (powered i c).R.capture :=
  (metric.gravitational (coupled i c)).mpr (by norm_num)

theorem closed (i : Fin 2) (c : ℝ → ℝ → ℝ) : (powered i c).closed :=
  fun _ _ => rfl

theorem same_scan (i : Fin 2) (c : ℝ → ℝ → ℝ) (a : ℕ → List ℕ) (n : ℕ) :
    ((powered i c).network (by norm_num)).trace a n = (system i).trace a n := rfl

theorem recovery (i : Fin 2) (c : ℝ → ℝ → ℝ)
    {a : ℕ → ℕ → List ℕ} (ha : Network.exhaustive a)
    {b : ℕ → ℕ} (hb : Tendsto b atTop atTop) :
    ∃ F : Approx M, (∀ n, F.model n = (system i).trace (a n) (b n)) ∧
      F.pull = (limit i).pull ∧ Function.Bijective F.pull ∧ determines F.pull ∧ F.preserved := by
  obtain ⟨F,j,_,u,v,w⟩ :=
    (powered i c).history le_rfl (by norm_num) (closed i c) ha hb
  have m (n : ℕ) : F.model n = (system i).trace (a n) (b n) :=
    (j n).trans (same_scan _ _ _ _)
  refine ⟨F,m,?_,u,v,w⟩
  apply DFunLike.ext
  intro x
  have y := F.point x
  simp_rw [m] at y
  exact tendsto_nhds_unique y ((system i).together le_rfl (isolated i) ha hb x)

theorem combined (i : Fin 2) (c : ℝ → ℝ → ℝ) :
    (powered i c).closed ∧ (powered i c).R.capture ∧
      (∀ t x : ℝ, 0 ≤ x → (piece i t x).density = 1) ∧
      (∀ n j, sym i n j + ord i n j = 3/8) ∧
      (∀ j, ∀ᶠ n in atTop, sym i n j = 3/8 ∧ ord i n j = 0) ∧
      Tendsto (fun m => noise i (stage m) (site m)) atTop atTop ∧
      Tendsto (fun m => sym i (stage m) (site m)) atTop (𝓝 0) ∧
      Tendsto (fun m => ord i (stage m) (site m)) atTop (𝓝 (3/8)) :=
  ⟨closed i c,threshold i c,(metric.solve (coupled i c)).2,Lattice.split i,
    each_cell i,explosion i,flash_limit i⟩

end Tube
end Lattice

namespace Material
open Real Intrinsic Intrinsic.Spherical MeasureTheory
open scoped ENNReal

namespace Timeline
variable (R : Timeline)

/-- The actual geometric calibration in unit transverse radius.
The extra parameters are the time derivative of the frame gradient
and a transverse connection component. Both drop out. -/
def amount (G k t : ℝ) (u c : ℝ → ℝ) (x : ℝ) :=
  let j := jet ((R.slice t).N x) ((R.slice t).v x) ((R.slice t).z x) (u x) (c x)
  let J := gauss j.spatial j.speeds
  4*π * charge G k (trace3 J) (spread J)

theorem constant (G k t : ℝ) (u c : ℝ → ℝ) (x : ℝ) :
    R.amount G k t u c x = 4*π*charge G k 1 (spread (Intrinsic.diagonal 1 0 0)) := by
  simp only [amount,(curvature _ _ _ _ _).2.2]
  simp [trace3,Intrinsic.diagonal]

theorem actual {q : ℝ} {S : ℝ → ℝ → Sample A} {u c : ℝ → ℝ → ℝ}
    (h : R.coupled q S u c) (G k t : ℝ) {x : ℝ} (hx : 0 ≤ x) :
    R.amount G k t (u t) (c t) x =
      4*π*charge G k (S t x).density (spread (Intrinsic.diagonal 1 0 0)) := by
  rw [(R.solve h).2 t x hx,R.constant]

def integral (G k t : ℝ) (u c : ℝ → ℝ) (B : Set ℝ) :=
  bulk ((volume : Measure ℝ).restrict B) (fun x => ENNReal.ofReal (R.amount G k t u c x))

theorem count (G k t : ℝ) (u c : ℝ → ℝ) (B : Set ℝ) :
    R.integral G k t u c B =
    ENNReal.ofReal (4*π*charge G k 1 (spread (Intrinsic.diagonal 1 0 0))) * volume B := by
  simp only [integral,R.constant,total_const,Measure.restrict_apply_univ]

theorem finite {G x : ℝ} (p : 0 < G) (k t : ℝ) (u c : ℝ → ℝ) (hx : 0 < x) :
    0 < R.integral G k t u c (Icc 0 x) ∧ R.integral G k t u c (Icc 0 x) < ⊤ := by
  rw [R.count,Real.volume_Icc,sub_zero]
  exact ⟨ENNReal.mul_pos (ENNReal.ofReal_pos.mpr
    (mul_pos (by positivity) (Cylinder.line p))).ne' (ENNReal.ofReal_pos.mpr hx).ne',
    ENNReal.mul_lt_top ENNReal.ofReal_lt_top ENNReal.ofReal_lt_top⟩

theorem distant {G : ℝ} (p : 0 < G) (k t : ℝ) (u c : ℝ → ℝ) :
    R.integral G k t u c (Ici 0) = ⊤ := by
  rw [R.count,Real.volume_Ici,ENNReal.mul_top]
  exact ENNReal.ofReal_ne_zero_iff.mpr (mul_pos (by positivity) (Cylinder.line p))

theorem any_scan {G : ℝ} (p : 0 < G) (k t : ℝ) (u c : ℝ → ℝ)
    {Y : Type*} [MeasurableSpace Y] {ν : Measure Y} {s : Y → ℝ} (hs : Measurable s)
    (hv : covers ν s ((volume : Measure ℝ).restrict (Ici 0))) {d : Register Y}
    (hd : Cells ν d) :
    d (fun y => ENNReal.ofReal (R.amount G k t u c (s y))) = ⊤ := by
  have a : Measurable (fun x => ENNReal.ofReal (R.amount G k t u c x)) := by
    simp only [R.constant]
    exact measurable_const
  exact (Intrinsic.scan hs hv hd a).trans (R.distant p k t u c)

end Timeline
end Material
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Lattice.Tube.slope
#print axioms SymmetryOrder.Controller.Lattice.Tube.law
#print axioms SymmetryOrder.Controller.Lattice.Tube.dynamics
#print axioms SymmetryOrder.Controller.Lattice.Tube.mean_lapse
#print axioms SymmetryOrder.Controller.Lattice.Tube.passage
#print axioms SymmetryOrder.Controller.Lattice.Tube.current
#print axioms SymmetryOrder.Controller.Lattice.Tube.epoch
#print axioms SymmetryOrder.Controller.Lattice.Tube.terminal
#print axioms SymmetryOrder.Controller.Lattice.Tube.distributed
#print axioms SymmetryOrder.Controller.Lattice.Tube.coupled
#print axioms SymmetryOrder.Controller.Lattice.Tube.threshold
#print axioms SymmetryOrder.Controller.Lattice.Tube.closed
#print axioms SymmetryOrder.Controller.Lattice.Tube.same_scan
#print axioms SymmetryOrder.Controller.Lattice.Tube.recovery
#print axioms SymmetryOrder.Controller.Lattice.Tube.combined
#print axioms SymmetryOrder.Controller.Material.Timeline.constant
#print axioms SymmetryOrder.Controller.Material.Timeline.actual
#print axioms SymmetryOrder.Controller.Material.Timeline.count
#print axioms SymmetryOrder.Controller.Material.Timeline.finite
#print axioms SymmetryOrder.Controller.Material.Timeline.distant
#print axioms SymmetryOrder.Controller.Material.Timeline.any_scan
