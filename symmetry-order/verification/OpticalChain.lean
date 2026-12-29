import CausalClock
import ClockChain

/-!
# The two independent costs of a causal exchange

This converse matches a prescribed sequence of optical positions as
well as the entire normal profile. It is a theorem about comparison
cells and nearest-neighbor contacts. There is no global spacetime
gluing premise. The finite-volume dynamical solutions are in
ClockBranch and ClockAxes.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false
variable {A : Type*} [CStarAlgebra A]

namespace Rail.Optical
open SpatialLimit.Shift
open scoped InnerProductSpace ComplexConjugate
local instance (priority := high) : StarModule ℝ M := Shift.starScalar M
local instance (priority := high) : NormOneClass M := Shift.normUnit M
local instance (priority := high) : Module ℝ (selfAdjoint M) := Shift.realAction M

variable (P : Profile) (a : ℕ → ℝ)

def length (i : ℕ) := dist (a i) (a (i+1))

def tick (i : ℕ) := max (span P i (current left i)) (length a i)
def width (i : ℕ) := Real.pi / (8*tick P a i)
def meter (i : ℕ) := P.W i - (factor i (current left i) - 1)*width P a i

theorem runs (i : ℕ) : 0 < tick P a i :=
  (duration _ _ _).trans_le (le_max_left ..)

theorem short (s : Summable P.delay) (l : Summable (length a)) : Summable (tick P a) := by
  refine Summable.of_nonneg_of_le (fun i => (runs P a i).le) (fun i => ?_)
    ((horizon P (current left) s).add l)
  exact max_le (le_add_of_nonneg_right dist_nonneg)
    (le_add_of_nonneg_left (duration _ _ _).le)

theorem price (i : ℕ) : 0 < width P a i ∧ width P a i ≤ meter P a i := by
  have t := runs P a i
  have w := P.pos i
  have e : span P i (current left i) ≤ tick P a i := le_max_left ..
  rw [span,Profile.delay,← div_eq_mul_inv,div_le_iff₀ w] at e
  have u : factor i (current left i) * width P a i ≤ P.W i := by
    rw [width,← mul_div_assoc,div_le_iff₀ (by positivity)]
    linarith
  exact ⟨by unfold width; positivity,by unfold meter;linarith⟩

def probe (i : ℕ) := Source.basic (S i) (S_adj _) (S_unit _)
  (Real.sqrt (meter P a i)) (-2*Real.sqrt (width P a i)) (Real.sqrt (width P a i))

theorem load (i : ℕ) (ω : State M) (e : ω.ev (S i) = expectedAt i) :
    (probe P a i).actual ω 1 = P.W i := by
  obtain ⟨p,q⟩ := price P a i
  rw [probe,(Source.eval_basic _ _ _ _ _ _ _).1,Real.sq_sqrt (p.le.trans q)]
  rw [meter,factor,e,(populations i).1]
  linear_combination (8 - 4 * expectedAt i) * Real.sq_sqrt p.le

theorem equal_source (i : ℕ) : (probe P a i).actual (current left i) 1 = P.W i ∧
    (probe P a i).actual (current right i) 1 = P.W i :=
  ⟨load P a i _ (populations i).1,load P a i _ (populations i).2⟩

end Rail.Optical

namespace Rail.Optical
open SpatialLimit.Shift
open scoped InnerProductSpace ComplexConjugate
local instance (priority := high) : StarModule ℝ M := Shift.starScalar M
local instance (priority := high) : NormOneClass M := Shift.normUnit M
local instance (priority := high) : Module ℝ (selfAdjoint M) := Shift.realAction M

variable (P : Profile) (a : ℕ → ℝ)

theorem same_split (i : ℕ) (ω : State M) :
    (probe P a i).split ω 1 = 4 * width P a i := by
  rw [probe,(Source.eval_basic _ _ _ _ _ _ _).2]
  linear_combination 4 * Real.sq_sqrt (price P a i).1.le

def link (i : ℕ) : Contact M 1 where
  source := probe P a i
  state := current left i
  cell := CellData.atRest (P.pos i)
  normal := (equal_source _ _ _).1.trans (CellData.atRest_mass _).symm
  port := 0
  h := tick P a i
  duration := (runs P a i).le

theorem frequency (i : ℕ) : (link P a i).frequency = 4 * width P a i := by
  rw [Contact.zero_input _ rfl]
  exact same_split _ _ _ _

theorem act (i : ℕ) : (link P a i).turn.z = S i := by
  have p : 0 ≤ (link P a i).frequency := by
    rw [frequency]
    exact mul_nonneg (by norm_num) (price P a i).1.le
  rw [Contact.turn]
  simp only [if_pos p]
  rfl

theorem area (i : ℕ) : (link P a i).frequency * (link P a i).h = Real.pi/2 := by
  rw [frequency,width]
  have e := runs P a i
  change _ * tick P a i = _
  field_simp
  norm_num

variable (s : Summable P.delay) (l : Summable (length a))

def exchanges : Exchanges 1 where
  site := link P a
  silent _ := rfl
  mirror _ := rfl
  area := area P a
  pos := runs P a
  finite := short P a s l

def chart : Chart M 1 where
  inlet := link P a
  address := id
  T := (exchanges P a s l).line.time
  N _ := 1
  future _ := zero_lt_one
  tick i := by rw [one_mul];exact (exchanges P a s l).line.tick i
  far := (exchanges P a s l).line.far
  lab n _ := P.W n
  lapse _ _ := 1
  regular _ := ⟨continuousOn_const,continuousOn_const⟩
  meter i := (CellData.atRest_mass (P.pos i)).le
  reader _ := le_rfl
  access := (exchanges P a s l).line.access

theorem silent : (chart P a s l).silent := fun _ => rfl

theorem stamp (i : ℕ) : (chart P a s l).T.step i = tick P a i :=
  ((exchanges P a s l).line.tick i).symm

end Rail.Optical

namespace Ticks

theorem fixed (T : Ticks) {x : ℝ} (h : 1 ≤ x) : T.peak (fun _ => x) = x := by
  apply le_antisymm _ (T.maximum continuousOn_const (T.stamp_mem 0))
  refine max_le h (csSup_le ⟨_,T.stamp 0,T.stamp_mem 0,rfl⟩ ?_)
  rintro z ⟨_,_,rfl⟩
  exact le_rfl

end Ticks

namespace Rail.Optical
open SpatialLimit.Shift
open scoped InnerProductSpace ComplexConjugate
local instance (priority := high) : StarModule ℝ M := Shift.starScalar M
local instance (priority := high) : NormOneClass M := Shift.normUnit M
local instance (priority := high) : Module ℝ (selfAdjoint M) := Shift.realAction M

variable (P : Profile) (a : ℕ → ℝ)

variable (s : Summable P.delay) (l : Summable (length a))

theorem exact_profile (e : ∀ i, 1 ≤ P.W i) : (chart P a s l).profile = P := by
  have g : (chart P a s l).profile.W = P.W := by
    funext i
    let T := (chart P a s l).T
    change T.peak (fun _ => P.W i) * T.peak (fun _ => 1) = _
    rw [T.fixed (e i),T.fixed le_rfl,mul_one]
  have ext {R Q : Profile} (k : R.W = Q.W) : R = Q := by
    cases R; cases Q
    simpa using k
  exact ext g

def tails (n : ℕ) := {x : M | ∃ i, n < i ∧ x = S i}

def network : Cone.Relay (chart P a s l) ℝ where
  site := a
  outside := tails
  menu := Shift.dense.mono (by
    intro x h
    obtain ⟨j,g⟩ := Chain.support x h
    refine ⟨j,fun n hn y hy => ?_⟩
    obtain ⟨i,u,rfl⟩ := hy
    exact g i (hn.trans u.le))
  left i n h := by
    intro y hy
    obtain ⟨j,u,rfl⟩ := hy
    change i < n at h
    change Commute (link P a i).turn.z (S j)
    rw [act]
    exact (Chain.edge_disjoint (show i+1 < j by omega)).symm
  right i n h := ⟨i,h,act P a i⟩
  physical i _ _ _ := by
    apply Cone.straight
    rw [stamp]
    exact le_max_right _ _

theorem gates (n : ℕ) :
    Shift.system.model n = Route.run (chart P a s l).wire.gate (steps n) :=
  ((exchanges P a s l).order n).symm

end Rail.Optical

namespace Rail.Optical
open SpatialLimit.Shift
open scoped InnerProductSpace ComplexConjugate
local instance (priority := high) : StarModule ℝ M := Shift.starScalar M
local instance (priority := high) : NormOneClass M := Shift.normUnit M
local instance (priority := high) : Module ℝ (selfAdjoint M) := Shift.realAction M

variable (P : Profile) (a : ℕ → ℝ)

def safe := ∀ (C : Chart M 1) (N : Cone.Relay C ℝ),
  C.silent → C.profile = P → N.site = a →
    ∃ F : Approx M, (∀ n, F.model n = Route.run C.wire.gate (steps n)) ∧
      determines F.pull ∧ F.preserved

/-- An exact profile and an exact ordered set of optical positions.
The assertion is uniform over all compatible serial protocols. -/
theorem criterion (e : ∀ i, 1 ≤ P.W i) :
    safe P a ↔ ¬Summable P.delay ∨ ¬Summable (length a) := by
  constructor
  · intro h
    by_contra! b
    obtain ⟨s,l⟩ := b
    obtain ⟨F,link',m,_⟩ := h (chart P a s l) (network P a s l) (silent P a s l)
      (exact_profile P a s l e) rfl
    rw [(exchanges P a s l).terminal F link'] at m
    exact separation_fails m
  · rintro (h|h) C N c b t
    · have large : ¬Summable C.profile.delay := by rwa [b]
      let W := C.windows zero_lt_one c large
      exact ⟨W.system,fun _ => rfl,W.history⟩
    · have large : ¬Summable N.gap := by
        unfold Cone.Relay.gap
        rw [t];exact h
      let bound := N.long large
      exact ⟨N.experiment bound zero_lt_one c,fun _ => rfl,
        (N.history bound zero_lt_one c).2⟩

theorem example_run (s : Summable P.delay) (l : Summable (length a)) (e : ∀ i, 1 ≤ P.W i)
    (n : ℕ) (p : State M) (D : Joint.Channel M) (x r : ℝ) :
    let C := chart P a s l
    let N := network P a s l
    C.silent ∧ C.profile = P ∧ N.site = a ∧
    (C.inlet n).cell.mass = P.W n ∧
    (C.inlet n).source.actual (current left n) 1 = P.W n ∧
    (C.inlet n).source.actual (current right n) 1 = P.W n ∧
    Shift.system.model n = Route.run C.wire.gate (steps n) ∧
    agree Shift.system.pull left right ∧
    ClosedChannel.gains (finiteReading n) left right p D x r = 1/2 ∧
    ClosedChannel.gains Shift.system.pull left right p D x r = 0 :=
  ⟨silent P a s l,exact_profile P a s l e,rfl,CellData.atRest_mass (P.pos n),
    (equal_source P a n).1,(equal_source P a n).2,gates P a s l n,erased,record n p D x r⟩

end Rail.Optical

end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Rail.Optical.runs
#print axioms SymmetryOrder.Controller.Rail.Optical.short
#print axioms SymmetryOrder.Controller.Rail.Optical.price
#print axioms SymmetryOrder.Controller.Rail.Optical.load
#print axioms SymmetryOrder.Controller.Rail.Optical.equal_source
#print axioms SymmetryOrder.Controller.Rail.Optical.same_split
#print axioms SymmetryOrder.Controller.Rail.Optical.frequency
#print axioms SymmetryOrder.Controller.Rail.Optical.act
#print axioms SymmetryOrder.Controller.Rail.Optical.area
#print axioms SymmetryOrder.Controller.Rail.Optical.silent
#print axioms SymmetryOrder.Controller.Rail.Optical.stamp
#print axioms SymmetryOrder.Controller.Ticks.fixed
#print axioms SymmetryOrder.Controller.Rail.Optical.exact_profile
#print axioms SymmetryOrder.Controller.Rail.Optical.gates
#print axioms SymmetryOrder.Controller.Rail.Optical.criterion
#print axioms SymmetryOrder.Controller.Rail.Optical.example_run
