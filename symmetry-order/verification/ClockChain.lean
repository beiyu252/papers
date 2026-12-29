import Reach

/-!
# Exact converse for finite proper time on a serial line

The effective source of each exchange includes apparatus, controller,
clock, and interference. Each contact satisfies the normal constraint.
The round comparison cells are not postulated to glue to a global solution.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false
variable {A : Type*} [CStarAlgebra A]

namespace CellData
open Directional.Axes

def sphere {a : ℝ} (ha : 0 < a) (v : ℝ) : CellData where
  C := Intrinsic.diagonal (a^2)⁻¹ (a^2)⁻¹ (a^2)⁻¹
  H := Intrinsic.diagonal (v/a) (v/a) (v/a)
  volume := 2*Real.pi^2*a^3
  size := by positivity
  gamma := 1
  gravity := by norm_num
  vacuum := 0

theorem sphere_mass {a : ℝ} (ha : 0 < a) (v : ℝ) :
    (sphere ha v).mass = 6*Real.pi^2*a*(1+v^2) := by
  simp [mass,sphere,Intrinsic.trace3,Intrinsic.gauss,Intrinsic.diagonal,cof,pack]
  field_simp
  ring

def radius {w : ℝ} (_h : 0 < w) := w/(6*Real.pi^2)
theorem radius_pos {w : ℝ} (h : 0 < w) : 0 < radius h := by unfold radius; positivity
def atRest {w : ℝ} (h : 0 < w) := sphere (radius_pos h) 0

theorem atRest_mass {w : ℝ} (h : 0 < w) : (atRest h).mass = w := by
  rw [atRest,sphere_mass,radius]
  have p := Real.pi_pos
  field_simp
  ring

end CellData

namespace Ticks

def series (h : ℕ → ℝ) (p : ∀ i, 0 < h i) (s : Summable h) : Ticks where
  stamp i := (Finset.range i).sum h
  mono := monotone_nat_of_le_succ (fun n => by
    rw [Finset.sum_range_succ]
    exact le_add_of_nonneg_right (p _).le)
  stop := ∑' i, h i
  before i := s.sum_le_tsum _ (fun n _ => (p n).le)

theorem increment {h : ℕ → ℝ} (p : ∀ i, 0 < h i) (s : Summable h) (i : ℕ) :
    h i = (series h p s).stamp (i+1) - (series h p s).stamp i := by
  simp [series,Finset.sum_range_succ]

end Ticks

namespace Rail
open SpatialLimit.Shift
open scoped InnerProductSpace ComplexConjugate
local instance (priority := high) : StarModule ℝ M := Shift.starScalar M
local instance (priority := high) : NormOneClass M := Shift.normUnit M
local instance (priority := high) : Module ℝ (selfAdjoint M) := Shift.realAction M


theorem interval (i : ℕ) (p : State M) : |p.ev (S i)| ≤ 1 := by
  have n : ‖S i‖ = 1 := Turn.length (by rw [S_adj,S_unit])
  have a : IsSelfAdjoint (S i) := S_adj _
  have b := Approx.mean_upper a.neg p
  rw [map_neg,norm_neg,n] at b
  exact abs_le.mpr ⟨neg_le.mp b,(Approx.mean_upper a p).trans_eq n⟩

/-- Proper time for one full exchange, obtained by solving the
normal constraint for the three amplitudes at fixed population. -/
def factor (i : ℕ) (p : State M) := 9-4*p.ev (S i)

theorem range (i : ℕ) (p : State M) : 5 ≤ factor i p ∧ factor i p ≤ 13 := by
  obtain ⟨a,b⟩ := abs_le.mp (interval i p)
  unfold factor
  constructor <;> linarith

theorem positive (i : ℕ) (p : State M) : 0 < factor i p := by linarith [(range i p).1]

def root (P : Profile) (i : ℕ) (p : State M) := Real.sqrt (P.W i / factor i p)

theorem square (P : Profile) (i : ℕ) (p : State M) :
    (root P i p)^2 = P.W i / factor i p :=
  Real.sq_sqrt (div_pos (P.pos _) (positive i p)).le

def span (P : Profile) (i : ℕ) (p : State M) :=
  Real.pi/8 * factor i p * P.delay i

theorem duration (P : Profile) (i : ℕ) (p : State M) : 0 < span P i p :=
  mul_pos (mul_pos (by positivity) (positive i p)) (P.positive _)

def board (P : Profile) (i : ℕ) (p : State M) : Contact M 1 where
  source := Source.basic (S i) (S_adj _) (S_unit _) (root P i p)
    (-2*root P i p) (root P i p)
  state := p
  cell := CellData.atRest (P.pos i)
  normal := by
    rw [(Source.eval_basic p _ _ _ _ _ _).1,CellData.atRest_mass]
    have t : (root P i p)^2*factor i p = P.W i := by
      rw [square,div_mul_cancel₀ _ (positive i p).ne']
    rw [← t]
    unfold factor
    ring
  port := 0
  h := span P i p
  duration := (duration _ _ _).le

theorem frequency (P : Profile) (i : ℕ) (p : State M) :
    (board P i p).frequency = 4*P.W i / factor i p := by
  rw [Contact.zero_input _ rfl]
  change (Source.basic (S i) _ _ _ _ _).split p 1 = _
  rw [(Source.eval_basic p _ _ _ _ _ _).2,show
    -(2 * (-2*root P i p)*root P i p) = 4*(root P i p)^2 by ring,square,mul_div_assoc]

theorem angle (P : Profile) (i : ℕ) (p : State M) :
    (board P i p).frequency * (board P i p).h = Real.pi/2 := by
  rw [frequency]
  change _ * span P i p = _
  unfold span Profile.delay
  have g := positive i p
  have h := P.pos i
  field_simp
  norm_num

end Rail

namespace Rail
open SpatialLimit.Shift
open scoped InnerProductSpace ComplexConjugate
local instance (priority := high) : StarModule ℝ M := Shift.starScalar M
local instance (priority := high) : NormOneClass M := Shift.normUnit M
local instance (priority := high) : Module ℝ (selfAdjoint M) := Shift.realAction M


/-- Actual finite exchanges. The global phase comes from the
joint levels. It cancels from the observable but not from the source. -/
structure Exchanges (b : ℝ) where
  site : ℕ → Contact M b
  silent : ∀ i, (site i).port = 0
  mirror : ∀ i, (site i).source.B = S i
  area : ∀ i, (site i).frequency * (site i).h = Real.pi/2
  pos : ∀ i, 0 < (site i).h
  finite : Summable (fun i => (site i).h)

namespace Exchanges
variable {b : ℝ} (E : Exchanges b)

def line : Line M b where
  inlet := E.site
  address := id
  time := Ticks.series _ E.pos E.finite
  tick := Ticks.increment E.pos E.finite
  far i j h := by rw [E.mirror,E.mirror];exact Chain.edge_disjoint h
  access := Shift.dense.mono (by
    intro x h
    obtain ⟨j,g⟩ := Chain.support x h
    exact ⟨j,fun i hi => by rw [E.mirror];exact g i hi⟩)

theorem closed : E.line.closed := E.silent

theorem gate (i : ℕ) (x : M) : E.line.wire.gate i x = Shift.step i x := by
  change (E.site i).turn.act x = _
  rw [Turn.compute,Turn.read,Contact.signed,E.area,E.mirror,implement]
  simp [ClosedChannel.Pulse.gate,S_adj,star_smul,smul_smul]

theorem order (n : ℕ) : Route.run E.line.wire.gate (steps n) = stages n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    ext x : 1
    rw [Route.next,ih,E.gate]
    rfl

theorem terminal (F : Approx M)
    (h : ∀ n, F.model n = Route.run E.line.wire.gate (steps n)) :
    F = Shift.system := by
  have e : F.model = Shift.system.model := funext (fun n => (h n).trans (E.order n))
  cases F
  cases eq : Shift.system
  rw [eq] at e
  simp only [Approx.mk.injEq]
  exact e

end Exchanges
end Rail

namespace Rail
open SpatialLimit.Shift
open scoped InnerProductSpace ComplexConjugate
local instance (priority := high) : StarModule ℝ M := Shift.starScalar M
local instance (priority := high) : NormOneClass M := Shift.normUnit M
local instance (priority := high) : Module ℝ (selfAdjoint M) := Shift.realAction M

variable (P : Profile) (s : Summable P.delay) (ω : ℕ → State M)

theorem horizon (h : Summable P.delay) : Summable (fun i => span P i (ω i)) := by
  refine Summable.of_nonneg_of_le (fun i => (duration _ _ _).le) ?_
    (h.mul_left (Real.pi/8*13))
  intro i
  exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left
    (range i (ω i)).2 (by positivity)) (P.positive _).le

def fast : Exchanges 1 where
  site i := board P i (ω i)
  silent _ := rfl
  mirror _ := rfl
  area i := angle P i (ω i)
  pos i := duration P i (ω i)
  finite := horizon P ω s

theorem exact_mass (i : ℕ) :
    ((fast P s ω).site i).cell.mass = P.W i := CellData.atRest_mass _

theorem metered : (fast P s ω).line.reads P := fun i => (exact_mass P s ω i).le

/-- Guarantee for every serial line on this algebra, with unit reserve. -/
def safe (P : Profile) :=
  ∀ D : Line M 1, D.closed → D.reads P → ∃ F : Approx M,
    (∀ n, F.model n = Route.run D.wire.gate (steps n)) ∧ determines F.pull ∧ F.preserved

theorem criterion : safe P ↔ ¬Summable P.delay := by
  constructor
  · intro h a
    let ω := fun _ : ℕ => Shift.read u
    obtain ⟨F,link,e,_⟩ := h (fast P a ω).line (fast P a ω).closed (metered P a ω)
    rw [(fast P a ω).terminal F link] at e
    exact separation_fails e
  · intro slow D c r
    let W := D.windows (by norm_num) c r slow
    exact ⟨W.system,fun _ => rfl,W.history⟩

end Rail

namespace Rail
open SpatialLimit.Shift
open scoped InnerProductSpace ComplexConjugate
local instance (priority := high) : StarModule ℝ M := Shift.starScalar M
local instance (priority := high) : NormOneClass M := Shift.normUnit M
local instance (priority := high) : Module ℝ (selfAdjoint M) := Shift.realAction M

def quarter : Turn M := ⟨Z,Z_adj,Z_unit,Real.pi/4,by positivity⟩

def prep : M →⋆ₐ[ℝ] M := (quarter.act : M →⋆ₐ[ℂ] M).restrictScalars ℝ

def left := restrictState (Shift.read u) prep
def right := restrictState (Shift.read w) prep

theorem fixes (x : M) : prep (Shift.system.pull x) = Shift.system.pull x := by
  change quarter.act _ = _
  rw [Turn.compute]
  apply Turn.fixes
  change Shift.system.result x * Z = Z * Shift.system.result x
  apply Subtype.ext
  change (Shift.system.result x:Op)*phase = phase*(Shift.system.result x:Op)
  rw [phase,mul_sub,sub_mul,add_mul,mul_add,(misses x).eq,mul_one,one_mul]

theorem erased : agree Shift.system.pull left right := by
  intro x
  change (Shift.read u).ev (prep (Shift.system.pull x)) =
    (Shift.read w).ev (prep (Shift.system.pull x))
  rw [fixes,same]

theorem record (n : ℕ) (p : State M) (C : Joint.Channel M) (x l : ℝ) :
    ClosedChannel.gains (finiteReading n) left right p C x l = 1/2 ∧
    ClosedChannel.gains Shift.system.pull left right p C x l = 0 := by
  have a : Function.Bijective prep := quarter.act.bijective
  have g : (observe left right).I = 1/2 :=
    ((Joint.formulas _ _ (experiment prep (Shift.read u) (Shift.read w)) x l).2.2.symm.trans
      (ClosedChannel.value prep a (Shift.read u) (Shift.read w) p C x l)).trans initial
  exact ⟨(ClosedChannel.value _ (equality n) left right p C x l).trans g,
    (Joint.formulas _ _ _ _ _).2.2.trans (Tomography.invisible erased)⟩

def diagonal (i : ℕ) := e 0 - e (i+1)

theorem mirror (i : ℕ) :
    (stages i (S i):Op) = 1 - ket (diagonal i) (diagonal i) := by
  rw [representation]
  change path i * (1-ket (edge i) (edge i)) * star (path i) = _
  rw [mul_sub,mul_one,sub_mul,(unitary i).1,Shift.product,edge,map_sub,last_site,
    outside (by omega)]
  rfl

end Rail

namespace Rail
open SpatialLimit.Shift
open scoped InnerProductSpace ComplexConjugate
local instance (priority := high) : StarModule ℝ M := Shift.starScalar M
local instance (priority := high) : NormOneClass M := Shift.normUnit M
local instance (priority := high) : Module ℝ (selfAdjoint M) := Shift.realAction M

open Intrinsic.Exchange (Ray)

def r := (Real.sqrt 2)⁻¹

theorem r2 : r^2 = 1/2 := by
  rw [r,inv_pow,Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 2),one_div]

theorem d0 (i : ℕ) :
    ⟪diagonal i,(u:H)⟫_ℂ = (if i = 0 then 0 else (r:ℂ)) := by
  by_cases h : i = 0 <;>
    simp [diagonal,u,inner_smul_right,inner_sub_left,inner_add_right,orth,r,h]

theorem d1 (i : ℕ) :
    ⟪diagonal i,(w:H)⟫_ℂ = (if i = 0 then ((-2*r:ℝ):ℂ) else -(r:ℂ)) := by
  simp only [w,u,map_smul,phase_effect]
  by_cases h : i = 0 <;>
    simp [diagonal,inner_smul_right,inner_sub_left,
      inner_sub_right,orth,r,h]
  ring

theorem intensity (i : ℕ) (q : Ray H) (a b : ℝ)
    (h : ⟪diagonal i,(q:H)⟫_ℂ = (a:ℂ))
    (k : ⟪diagonal i,phase q⟫_ℂ = (b:ℂ)) :
    (restrictState (Shift.read q) prep).ev (stages i (S i)) =
      1 - (a^2 + b^2)/2 := by
  let R := (quarter.rotor:Op)
  have f : star R * R = 1 := congrArg (fun z : M => (z:Op)) quarter.star_left
  have z : ⟪diagonal i,R q⟫_ℂ =
      ((Real.sqrt 2/2:ℝ):ℂ) * a + Complex.I * ((Real.sqrt 2/2:ℝ):ℂ) * b := by
    change ⟪_,((Real.cos (Real.pi/4):ℂ) • (1:Op) +
      (Complex.I * (Real.sin (Real.pi/4):ℂ)) • phase) (q:H)⟫_ℂ = _
    simp only [ContinuousLinearMap.add_apply,ContinuousLinearMap.smul_apply,
      ContinuousLinearMap.one_apply,inner_add_right,inner_smul_right,h,k,
      Real.sin_pi_div_four,Real.cos_pi_div_four,Complex.ofReal_div,Complex.ofReal_ofNat]
  change (Shift.read q).ev (quarter.act (stages i (S i))) = _
  rw [Turn.compute]
  change (⟪(q:H),(star R * (stages i (S i):Op) * R) q⟫_ℂ).re = _
  rw [mirror,mul_sub,sub_mul,mul_one,f,ContinuousLinearMap.sub_apply,
    ContinuousLinearMap.one_apply,inner_sub_right,Intrinsic.Exchange.value,
    ContinuousLinearMap.mul_apply,ContinuousLinearMap.mul_apply,Intrinsic.Exchange.move,
    ket_apply,inner_smul_right,z,← inner_conj_symm,z]
  simp only [Complex.sub_re,Complex.one_re,Complex.mul_re,Complex.mul_im,Complex.add_re,
    Complex.add_im,Complex.conj_re,Complex.conj_im,Complex.ofReal_re,Complex.ofReal_im,
    Complex.I_re,Complex.I_im]
  ring_nf
  norm_num [Real.sq_sqrt]
  ring

end Rail

namespace Rail
open SpatialLimit.Shift
open scoped InnerProductSpace ComplexConjugate
local instance (priority := high) : StarModule ℝ M := Shift.starScalar M
local instance (priority := high) : NormOneClass M := Shift.normUnit M
local instance (priority := high) : Module ℝ (selfAdjoint M) := Shift.realAction M


def expectedAt (i : ℕ) := if i = 0 then (0:ℝ) else 1/2

def current (p : State M) (i : ℕ) := restrictState p (finiteReading i)

theorem populations (i : ℕ) :
    (current left i).ev (S i) = expectedAt i ∧
    (current right i).ev (S i) = expectedAt i := by
  let x := if i = 0 then (0:ℝ) else r
  let y := if i = 0 then (-2*r:ℝ) else -r
  have a : ⟪diagonal i,(u:H)⟫_ℂ = (x:ℂ) := by rw [d0];unfold x;split <;> simp
  have b : ⟪diagonal i,(w:H)⟫_ℂ = (y:ℂ) := by rw [d1];unfold y;split <;> simp
  have c : phase w = (u:H) := by
    change phase (phase u) = _
    rw [← ContinuousLinearMap.mul_apply,phase_twice,ContinuousLinearMap.one_apply]
  have e : 1 - (x^2+y^2)/2 = expectedAt i := by
    unfold x y expectedAt
    split <;> nlinarith [r2]
  exact ⟨(intensity i u x y a b).trans e,(intensity i w y x b (by rwa [c])).trans
    ((by rw [add_comm] : 1 - (y^2+x^2)/2 = 1 - (x^2+y^2)/2).trans e)⟩

theorem constant (i : ℕ) (θ : ℝ) :
    (current left i).ev (star (ClosedChannel.Pulse.gate (S i) θ) * S i *
      ClosedChannel.Pulse.gate (S i) θ) = expectedAt i ∧
    (current right i).ev (star (ClosedChannel.Pulse.gate (S i) θ) * S i *
      ClosedChannel.Pulse.gate (S i) θ) = expectedAt i := by
  rw [ClosedChannel.Pulse.reverse (S_adj _)]
  have k : Commute (ClosedChannel.Pulse.gate (S i) (-θ)) (S i) :=
    ((Commute.one_left _).smul_left _).add_left ((Commute.refl _).smul_left _)
  rw [k.eq,mul_assoc,ClosedChannel.Pulse.add (S_unit _),neg_add_cancel]
  simpa [ClosedChannel.Pulse.gate] using populations i

end Rail

namespace Rail
open SpatialLimit.Shift
open scoped InnerProductSpace ComplexConjugate
local instance (priority := high) : StarModule ℝ M := Shift.starScalar M
local instance (priority := high) : NormOneClass M := Shift.normUnit M
local instance (priority := high) : Module ℝ (selfAdjoint M) := Shift.realAction M


/-- The same amplitudes and proper times work on both preparations.
Their two normal sources are exactly W, by the definition of board. -/
theorem paired (P : Profile) (i : ℕ) :
    factor i (current left i) = (if i = 0 then 9 else 7) ∧
    factor i (current right i) = (if i = 0 then 9 else 7) ∧
    root P i (current left i) = root P i (current right i) ∧
    span P i (current left i) = span P i (current right i) := by
  have a : factor i (current left i) = (if i = 0 then 9 else 7) := by
    rw [factor,(populations i).1,expectedAt]
    split <;> norm_num
  have b : factor i (current right i) = (if i = 0 then 9 else 7) := by
    rw [factor,(populations i).2,expectedAt]
    split <;> norm_num
  exact ⟨a,b,congrArg (fun z : ℝ => Real.sqrt (P.W i/z)) (a.trans b.symm),
    congrArg (fun z : ℝ => Real.pi/8*z*P.delay i) (a.trans b.symm)⟩

def rapid : Profile where
  W n := 2^n
  pos _ := by positivity

theorem short : Summable rapid.delay := by
  have e : rapid.delay = fun n : ℕ => (1/2:ℝ)^n := by
    ext n
    simp [Profile.delay,rapid]
  rw [e]
  exact summable_geometric_of_lt_one (by norm_num) (by norm_num)

end Rail

namespace Rail
open SpatialLimit.Shift
open scoped InnerProductSpace ComplexConjugate
local instance (priority := high) : StarModule ℝ M := Shift.starScalar M
local instance (priority := high) : NormOneClass M := Shift.normUnit M
local instance (priority := high) : Module ℝ (selfAdjoint M) := Shift.realAction M


/-- With no separate clock response, a nontrivial full swap
can be arbitrarily fast at the same normal source and proper volume. -/
def hidden {q : ℝ} (h : 0 < q) : Contact M 0 where
  source := Source.basic (S 0) (S_adj _) (S_unit _) 1 (-q) q
  state := Shift.read u
  cell := CellData.atRest zero_lt_one
  normal := by
    have eq : (Shift.read u).ev (S 0) = 1 := by
      change (⟪(u:H),swap 0 u⟫_ℂ).re = _
      rw [good,Intrinsic.Exchange.value,Complex.one_re]
    rw [(Source.eval_basic _ _ _ _ _ _ _).1,eq,CellData.atRest_mass]
    ring
  port := 0
  h := Real.pi/(4*q^2)
  duration := by positivity

theorem high {q : ℝ} (h : 0 < q) :
    (hidden h).frequency = 2*q^2 := by
  rw [Contact.zero_input _ rfl]
  simp only [hidden,(Source.eval_basic _ _ _ _ _ _ _).2]
  ring

theorem full {q : ℝ} (h : 0 < q) (x : M) :
    (hidden h).turn.act x = Shift.step 0 x := by
  have a : (hidden h).frequency * (hidden h).h = Real.pi/2 := by
    rw [high]
    change _ * (Real.pi/(4*q^2)) = _
    field_simp
    norm_num
  rw [Turn.compute,Turn.read,Contact.signed,a,implement]
  change star (ClosedChannel.Pulse.gate (S 0) _) * _ * ClosedChannel.Pulse.gate (S 0) _ = _
  simp [ClosedChannel.Pulse.gate,S_adj,star_smul,smul_smul]

theorem unbounded (K : ℝ) :
    ∃ L : Contact M 0, L.port = 0 ∧ L.cell = CellData.atRest zero_lt_one ∧
      L.cell.mass = 1 ∧ K < L.frequency ∧ dist (L.turn.act (far 1)) (far 1) = 2 := by
  let q := |K|+1
  have h : 0 < q := by unfold q;positivity
  refine ⟨hidden h,rfl,rfl,CellData.atRest_mass _,?_,?_⟩
  · rw [high]
    unfold q
    nlinarith [le_abs_self K, abs_nonneg K]
  · rw [full]
    change dist (stages 1 (far 1)) _ = _
    rw [returns,Chain.distance 0 1 (by decide)]

end Rail

end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.CellData.sphere_mass
#print axioms SymmetryOrder.Controller.CellData.radius_pos
#print axioms SymmetryOrder.Controller.CellData.atRest_mass
#print axioms SymmetryOrder.Controller.Ticks.increment
#print axioms SymmetryOrder.Controller.Rail.interval
#print axioms SymmetryOrder.Controller.Rail.range
#print axioms SymmetryOrder.Controller.Rail.positive
#print axioms SymmetryOrder.Controller.Rail.square
#print axioms SymmetryOrder.Controller.Rail.duration
#print axioms SymmetryOrder.Controller.Rail.frequency
#print axioms SymmetryOrder.Controller.Rail.angle
#print axioms SymmetryOrder.Controller.Rail.Exchanges.closed
#print axioms SymmetryOrder.Controller.Rail.Exchanges.gate
#print axioms SymmetryOrder.Controller.Rail.Exchanges.order
#print axioms SymmetryOrder.Controller.Rail.Exchanges.terminal
#print axioms SymmetryOrder.Controller.Rail.horizon
#print axioms SymmetryOrder.Controller.Rail.exact_mass
#print axioms SymmetryOrder.Controller.Rail.metered
#print axioms SymmetryOrder.Controller.Rail.criterion
#print axioms SymmetryOrder.Controller.Rail.fixes
#print axioms SymmetryOrder.Controller.Rail.erased
#print axioms SymmetryOrder.Controller.Rail.record
#print axioms SymmetryOrder.Controller.Rail.mirror
#print axioms SymmetryOrder.Controller.Rail.r2
#print axioms SymmetryOrder.Controller.Rail.d0
#print axioms SymmetryOrder.Controller.Rail.d1
#print axioms SymmetryOrder.Controller.Rail.intensity
#print axioms SymmetryOrder.Controller.Rail.populations
#print axioms SymmetryOrder.Controller.Rail.constant
#print axioms SymmetryOrder.Controller.Rail.paired
#print axioms SymmetryOrder.Controller.Rail.short
#print axioms SymmetryOrder.Controller.Rail.high
#print axioms SymmetryOrder.Controller.Rail.full
#print axioms SymmetryOrder.Controller.Rail.unbounded
