import Throat

/-!
# A second infinite cylinder with complete capture

The same cells, the same proper spacings, the same wave and
four active contributions, now in a unit lapse geometry. A finite
clock reaches only finitely many exchanges. Loss at the infinite-time
limit is compatible with exact preservation on every finite interval.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false
variable {A : Type*} [CStarAlgebra A]

namespace Throat.Plain
open Real Intrinsic Intrinsic.Spherical

def metric : Cone.EndChart where
  lapse _ _ := 1
  ruler _ _ := 1
  optical x := x
  future _ _ := zero_lt_one
  oriented _ _ := zero_lt_one
  slope _ x := by rw [div_one];exact hasDerivAt_id' x

theorem captured : metric.capture := metric.cauchy tendsto_id

def stamp (k i : ℕ) : ℝ := 2*(min i k:ℕ)

theorem early {k i : ℕ} (e : i < k) : stamp k (i+1)-stamp k i = 2 := by
  simp [stamp,min_eq_left (show i+1 ≤ k from e),min_eq_left e.le]
  ring

theorem late {k i : ℕ} (e : k ≤ i) : stamp k (i+1)-stamp k i = 0 := by
  simp [stamp,min_eq_right (e.trans (Nat.le_succ i)),min_eq_right e]

def clock (k : ℕ) : Ticks where
  stamp := stamp k
  stop := 2*k
  mono := monotone_nat_of_le_succ (fun n => sub_nonneg.mp (by
    rcases lt_or_ge n k with h|h
    · rw [early h];norm_num
    · rw [late h]))
  before i := mul_le_mul_of_nonneg_left (Nat.cast_le.mpr (min_le_right _ _)) (by norm_num)

theorem length (k : ℕ) : (clock k).length = 2*k := by simp [Ticks.length,clock,stamp]

theorem flight {k i : ℕ} (e : i < k) : metric.flight (clock k) i (site i) (site (i+1)) := by
  refine ⟨fun t => site i+spacing/2*(t-stamp k i),fun _ => spacing/2,?_,?_,?_⟩
  · simp [clock]
  · simp only [clock,early e]
    linarith [apart i]
  · intro t _
    constructor
    · simpa using ((((hasDerivAt_id' t).sub_const (stamp k i)).const_mul (spacing/2)).const_add
        (site i)).hasDerivWithinAt (s := Icc (stamp k i) (stamp k (i+1)))
    · change - (1:ℝ)^2 + 1^2 * (spacing/2)^2 ≤ 0
      nlinarith [bounds.2,positive]

end Throat.Plain

namespace Throat.Plain
open Real SpatialLimit.Shift Rail
open scoped InnerProductSpace ComplexConjugate
local instance (priority := high) : StarModule ℝ M := Shift.starScalar M
local instance (priority := high) : NormOneClass M := Shift.normUnit M
local instance (priority := high) : Module ℝ (selfAdjoint M) := Shift.realAction M


def idle (k i : ℕ) : Contact M 1 where
  source := V (binary i) (expectedAt i) 0
  state := current left k
  cell := cell
  normal := by
    rw [V,Matched.actual _ (Matched.allowed size (population i).1 _),
      (Matched.delay zero_le_one).2,zero_mul,add_zero,mass]
  port := 0
  h := 0
  duration := le_rfl

def inlet (k i : ℕ) := if i < k then link i else idle k i

theorem reflection (k i : ℕ) : (inlet k i).source.B = S i := by
  unfold inlet
  split <;> rfl

theorem turn (k i : ℕ) : (inlet k i).turn.z = S i := by
  unfold inlet
  split
  · exact active i
  · have h : (idle k i).frequency = 0 := by
      rw [Contact.zero_input _ rfl]
      exact (Matched.split _ (Matched.allowed size (population i).1 0) _).trans
        (Matched.delay zero_le_one).2
    rw [Contact.turn]
    simp only [if_pos h.ge]
    rfl

theorem silent {k i : ℕ} (e : k ≤ i) (x : M) : (inlet k i).turn.act x = x := by
  rw [inlet,if_neg (not_lt.mpr e),Turn.compute,Turn.read]
  have h : (idle k i).turn.angle = 0 := mul_zero _
  simp [Turn.rotor,h,ClosedChannel.Pulse.gate]

def test (k : ℕ) : Cone.Experiment M 1 where
  D := metric
  location := site
  reaches := unbounded
  inlet := inlet k
  addr := id
  T := clock k
  fields _ _ := cell
  at_event i := by unfold inlet;split <;> rfl
  regular _ := continuousOn_const
  lapse _ := continuousOn_const
  watch _ t := t
  advance _ t _ := hasDerivAt_id' t
  duration i := by
    change _ = stamp k (i+1)-stamp k i
    rw [inlet]
    split
    · rename_i e;exact (early e).symm
    · rename_i e;exact (late (le_of_not_gt e)).symm
  far i j h := by rw [reflection,reflection];exact Chain.edge_disjoint h
  access := Shift.dense.mono (by
    intro x h
    obtain ⟨j,g⟩ := Chain.support x h
    exact ⟨j,fun i hi => by rw [reflection];exact g i hi⟩)

theorem isolated (k : ℕ) : (test k).isolated := by
  refine ⟨captured,fun i => ?_⟩
  change (inlet k i).port = _
  unfold inlet
  split <;> rfl

end Throat.Plain

namespace Throat.Plain
open Real SpatialLimit.Shift Rail
open scoped InnerProductSpace ComplexConjugate
local instance (priority := high) : StarModule ℝ M := Shift.starScalar M
local instance (priority := high) : NormOneClass M := Shift.normUnit M
local instance (priority := high) : Module ℝ (selfAdjoint M) := Shift.realAction M


def net (k : ℕ) : Cone.Signals (test k) where
  outside := Optical.tails
  menu := causal.menu
  left i n h := by
    intro y hy
    obtain ⟨j,u,rfl⟩ := hy
    change i < n at h
    change Commute (inlet k i).turn.z (S j)
    rw [turn]
    exact (Chain.edge_disjoint (show i+1 < j by omega)).symm
  right i n h := ⟨i,h,turn k i⟩
  communicates i x g n := by
    rcases lt_or_ge i k with p|p
    · exact flight p
    · exact False.elim (n (show Cone.inside (Optical.tails i) ((inlet k i).turn.act x)
        by rw [silent p];exact g))

set_option maxHeartbeats 720000 in
theorem pilots (k n : ℕ) :
    Cone.Signals.play (L := test k) (steps n) = stages (min n k) := by
  induction n with
  | zero => rw [Nat.zero_min];rfl
  | succ n ih =>
    ext x : 1
    unfold Cone.Signals.play at ih ⊢
    rw [Route.next,ih]
    change stages _ ((inlet k n).turn.act x) = _
    rcases lt_or_ge n k with a|a
    · have p : inlet k n = link n := if_pos a
      have e := (congrArg (fun D : Contact M 1 => D.turn.act x) p).trans (gate n x)
      simpa only [min_eq_left a.le,min_eq_left (show n+1 ≤ k from a)]
        using (show stages n ((inlet k n).turn.act x) = stages (n+1) x from congrArg (stages n) e)
    · simpa only [min_eq_right a,min_eq_right (a.trans (Nat.le_succ n))]
        using congrArg (stages k) (silent a x)

theorem finite_end (k : ℕ) :
    ∃ F : Approx M, (∀ n, F.model n = Cone.Signals.play (L := test k) (steps n)) ∧
      F.pull = finiteReading k ∧ Function.Bijective F.pull ∧
      determines F.pull ∧ F.preserved := by
  obtain ⟨F,l,u⟩ := (net k).conservation zero_lt_one (isolated k)
  refine ⟨F,l,?_,u⟩
  ext x : 1
  change F.result x = stages k x
  apply tendsto_nhds_unique (F.point x)
  apply tendsto_const_nhds.congr'
  filter_upwards [eventually_ge_atTop k] with n hn
  rw [l,pilots,min_eq_right hn]

end Throat.Plain

namespace Throat.Plain
open Real Intrinsic Intrinsic.Spherical

def response (S : Source A) (ω : State A) (a _b _c : ℝ) := S.virtual ω 1 a 1 1

def field (S : Source A) (ω : State A) (c : ℝ) :=
  let ρ := S.actual ω 1 / volume
  let P := response S ω
  let x := -deriv (fun r => P r 1 1) 1/volume
  let y := -deriv (fun r => P 1 r 1) 1/volume
  let z := -deriv (fun r => P 1 1 r) 1/volume
  ρ = 1 ∧ x = -1 ∧ y = 0 ∧ z = 0 ∧
    (cylinder 1 c).einstein = Jet.block ρ 0 0 x y ∧ (cylinder 1 c).speeds = 0

theorem pressure {S : Source A} {ω : State A} (a : S.actual ω 1 = volume) (c : ℝ) :
    field S ω c := by
  have v := (S.principal ω 1).1.deriv
  have p : 0 < volume := cell.size
  have r := Intrinsic.Spherical.field 1 c
  norm_num at r
  unfold field response
  dsimp only
  rw [v,deriv_const,a,neg_zero,zero_div,neg_div,div_self p.ne']
  exact ⟨rfl,rfl,rfl,rfl,r.1,r.2.1⟩

end Throat.Plain

namespace Throat.Plain
open Real SpatialLimit.Shift Rail
open scoped InnerProductSpace ComplexConjugate
local instance (priority := high) : StarModule ℝ M := Shift.starScalar M
local instance (priority := high) : NormOneClass M := Shift.normUnit M
local instance (priority := high) : Module ℝ (selfAdjoint M) := Shift.realAction M


def number (t : ℝ) := ⌊t/2⌋₊
def atSite (i : ℕ) (t : ℝ) := t-2*i
def traverse (t : ℝ) := partialRun (number t) (atSite (number t) t)

theorem forever : Tendsto number atTop atTop :=
  tendsto_nat_floor_atTop.comp (tendsto_id.atTop_div_const (by norm_num : (0:ℝ)<2))

theorem run {t : ℝ} (h : 0 ≤ t) : atSite (number t) t ∈ Ico (0:ℝ) 2 := by
  unfold atSite number
  constructor
  · linarith [Nat.floor_le (show 0 ≤ t/2 by positivity)]
  · linarith [Nat.lt_floor_add_one (t/2)]

theorem continuous_limit (x : M) :
    Tendsto (fun t => traverse t x) atTop (𝓝 (Shift.system.result x)) := by
  apply Metric.tendsto_nhds.mpr
  intro ε p
  obtain ⟨n,f⟩ := approaches x p
  filter_upwards [tendsto_atTop.mp forever n] with t ht
  exact f (number t) ht _

theorem resting {i j : ℕ} {t : ℝ} (h : atSite i t ∈ Ico (0:ℝ) 2)
    (q : j ≠ i) : Matched.rate (atSite j t) = 0 := by
  rcases lt_or_gt_of_ne q with h'|h'
  · have e : (j:ℝ)+1 ≤ i := by exact_mod_cast h'
    apply (Matched.end_phase _).2
    unfold atSite at *
    linarith [h.1]
  · have e : (i:ℝ)+1 ≤ j := by exact_mod_cast h'
    apply (Matched.delay _).2
    unfold atSite at *
    linarith [h.2]

end Throat.Plain

namespace Throat.Plain
open Real SpatialLimit.Shift Rail
open scoped InnerProductSpace ComplexConjugate
local instance (priority := high) : StarModule ℝ M := Shift.starScalar M
local instance (priority := high) : NormOneClass M := Shift.normUnit M
local instance (priority := high) : Module ℝ (selfAdjoint M) := Shift.realAction M


theorem all_units {ω : State M} (o : ω = left ∨ ω = right)
    {t : ℝ} (h : 0 ≤ t) (j : ℕ) (c : ℝ) :
    let B := V (binary j) (expectedAt j) (atSite j t)
    field B (now ω (number t) (atSite (number t) t)) c := by
  intro B
  apply pressure
  by_cases e : j = number t
  · subst j
    exact mean (population _).1 (occupation o _ _) _
  · unfold B
    rw [V,Matched.actual _ (Matched.allowed size (population j).1 _),
      resting (run h) e,zero_mul,add_zero]

theorem comparison (p : State M) (D : Joint.Channel M) (a l : ℝ) :
    (∀ k, (test k).isolated ∧ (test k).T.length = 2*k ∧
      determines (finiteReading k) ∧
      ClosedChannel.gains (finiteReading k) left right p D a l = 1/2) ∧
    (∀ t ≥ (0:ℝ), ClosedChannel.gains (partialReading (number t) (atSite (number t) t))
      left right p D a l = 1/2) ∧
    (∀ x : M, Tendsto (fun t => traverse t x) atTop (𝓝 (Shift.system.result x))) ∧
    ClosedChannel.gains Shift.system.pull left right p D a l = 0 := by
  refine ⟨fun k => ?_,fun t _ => (all_times _ _ p D a l).1,continuous_limit,(record 0 p D a l).2⟩
  obtain ⟨_,_,e,_,m,_⟩ := finite_end k
  exact ⟨isolated k,length k,e ▸ m,(record k p D a l).1⟩

end Throat.Plain

end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Throat.Plain.captured
#print axioms SymmetryOrder.Controller.Throat.Plain.early
#print axioms SymmetryOrder.Controller.Throat.Plain.late
#print axioms SymmetryOrder.Controller.Throat.Plain.length
#print axioms SymmetryOrder.Controller.Throat.Plain.flight
#print axioms SymmetryOrder.Controller.Throat.Plain.reflection
#print axioms SymmetryOrder.Controller.Throat.Plain.turn
#print axioms SymmetryOrder.Controller.Throat.Plain.silent
#print axioms SymmetryOrder.Controller.Throat.Plain.isolated
#print axioms SymmetryOrder.Controller.Throat.Plain.pilots
#print axioms SymmetryOrder.Controller.Throat.Plain.finite_end
#print axioms SymmetryOrder.Controller.Throat.Plain.pressure
#print axioms SymmetryOrder.Controller.Throat.Plain.forever
#print axioms SymmetryOrder.Controller.Throat.Plain.run
#print axioms SymmetryOrder.Controller.Throat.Plain.continuous_limit
#print axioms SymmetryOrder.Controller.Throat.Plain.resting
#print axioms SymmetryOrder.Controller.Throat.Plain.all_units
#print axioms SymmetryOrder.Controller.Throat.Plain.comparison
