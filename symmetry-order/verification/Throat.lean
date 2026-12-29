import MatchedDrive

/-!
# A static end with finite optical travel time

ds² = -exp(2x)dt² + dx² + dΩ². The calibrated lab fits the
complete tensor equation with zero energy flux. Spatial rods have
constant spacing while optical distances shrink. A past null ray
can enter from the missing end, preventing Cauchy capture.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false
variable {A : Type*} [CStarAlgebra A]

namespace Throat
open Real Intrinsic Intrinsic.Spherical

def endMetric : Cone.EndChart where
  lapse _ x := exp x
  ruler _ _ := 1
  optical x := 1 - exp (-x)
  future _ _ := exp_pos _
  oriented _ _ := zero_lt_one
  slope t x := by
    simpa [Real.exp_neg] using (((hasDerivAt_id' x).neg.exp).const_sub 1)

theorem open_end : ¬endMetric.capture := by
  intro e
  obtain ⟨x,_,h⟩ := endMetric.farther e 1 0
  change 1 ≤ 1-exp (-x) at h
  linarith [exp_pos (-x)]

theorem escapes : (∀ x : ℝ, 0 < exp (-x)) ∧ (∀ x, endMetric.inward (fun z => exp (-z)) x) ∧
    Tendsto (fun z => exp (-z)) atTop (𝓝 0) := by
  refine ⟨fun _ => exp_pos _,fun x => ?_,Real.tendsto_exp_atBot.comp tendsto_neg_atTop_atBot⟩
  have e : (fun z => exp (-z)) = (fun z => 1-endMetric.optical z) := by
    funext z
    change _ = 1-(1-exp (-z))
    ring
  rw [e]
  exact endMetric.incoming 1 x

def jet (c : ℝ) : Jet := ⟨⟨1,0,0,0,c⟩,1,0,0,0,0,0,0,0,0⟩

theorem lapse (t x : ℝ) :
    HasDerivAt (endMetric.lapse t) (endMetric.lapse t x) x ∧
    deriv (fun y => log (endMetric.lapse t y)) x = 1 ∧
    deriv (fun y => deriv (fun z => log (endMetric.lapse t z)) y) x = 0 := by
  have f : (fun y => log (endMetric.lapse t y)) = fun y => y := by
    ext;exact log_exp _
  rw [f]
  simp only [(hasDerivAt_id' _).deriv,deriv_const]
  refine ⟨Real.hasDerivAt_exp _,?_,?_⟩ <;> trivial

theorem tensor (c : ℝ) :
    (jet c).einstein = Jet.block 1 0 0 (-1) 1 ∧
    (jet c).speeds = 0 ∧
    gauss (jet c).spatial (jet c).speeds = diagonal 1 0 0 := by
  rw [Jet.tensor,Jet.gauss_eq]
  simp [jet,Jet.speeds,Jet.timeSphere,Jet.round,Jet.radial,Jet.cross,
    Jet.momentum,Jet.transport]
  funext i
  fin_cases i <;> simp [Intrinsic.diagonal]

end Throat

namespace Throat
open Real Intrinsic Intrinsic.Spherical

def spacing := log 2
def volume := 4*π*spacing
def site (i : ℕ) := (i:ℝ)*spacing
def edge (i : ℕ) := site i + log spacing
def optical (i : ℕ) := endMetric.optical (site i)

theorem bounds : 1/2 ≤ spacing ∧ spacing ≤ 1 := by
  have a := log_le_sub_one_of_pos (show (0:ℝ) < 2⁻¹ by norm_num)
  rw [log_inv] at a
  unfold spacing
  constructor <;> linarith [log_le_sub_one_of_pos (show (0:ℝ) < 2 by norm_num)]

theorem positive : 0 < spacing := lt_of_lt_of_le (by norm_num) bounds.1
theorem size : 2*π ≤ volume := by
  unfold volume
  nlinarith [bounds.1,Real.pi_pos]

theorem apart (i : ℕ) : site (i+1) - site i = spacing := by
  simp [site,add_mul]

theorem unbounded : Tendsto site atTop atTop :=
  tendsto_natCast_atTop_atTop.atTop_mul_const positive

theorem time (i : ℕ) : exp (site i) = 2^i := by rw [site,spacing,exp_nat_mul,exp_log (by norm_num)]

theorem position (i : ℕ) : optical i = 1-(2^i:ℝ)⁻¹ := by
  change 1-exp (-(site i)) = _
  rw [exp_neg,time]

theorem exact_gap (i : ℕ) : dist (optical i) (optical (i+1)) = (2^(i+1):ℝ)⁻¹ := by
  rw [Real.dist_eq,position,position,pow_succ]
  have u : (1-(2^i:ℝ)⁻¹)-(1-(2^i*2:ℝ)⁻¹) = -((2^i*2:ℝ)⁻¹) := by
    field_simp;ring
  rw [u,abs_neg,abs_of_pos (by positivity)]

theorem enclosed (i : ℕ) : site i ∈ Icc (edge i) (edge (i+1)) := by
  have low : -spacing ≤ log spacing := by
    rw [spacing,← log_inv]
    exact log_le_log (by norm_num) (by change (2:ℝ)⁻¹ ≤ spacing;linarith [bounds.1])
  have high := log_nonpos positive.le bounds.2
  unfold edge
  exact ⟨by linarith,by linarith [apart i]⟩

theorem cell_average (i : ℕ) :
    4*π*(edge (i+1)-edge i) = volume ∧
    4*π*(∫ x in edge i..edge (i+1), exp x) = volume * exp (site i) := by
  constructor
  · unfold edge volume
    rw [add_sub_add_right_eq_sub,apart]
  · rw [integral_exp,edge,edge,exp_add,exp_add,exp_log positive,time,time,pow_succ]
    unfold volume
    ring

end Throat

namespace Throat
open Real Intrinsic Intrinsic.Spherical

def cell : CellData where
  C := Intrinsic.diagonal 1 0 0
  H := 0
  volume := volume
  size := (by positivity : 0 < 2*π).trans_le size
  gamma := 1
  gravity := zero_lt_one
  vacuum := 0

theorem mass : cell.mass = volume := by
  simp [cell,CellData.mass,trace3,gauss,Directional.Axes.cof,Directional.Axes.pack,
    Intrinsic.diagonal]

def V (B : Matched.Binary A) (p t : ℝ) :=
  Matched.circuit B volume p (Matched.rate t)

theorem mean {B : Matched.Binary A} {p : ℝ} (h : 0 ≤ p)
    {ω : State A} (e : ω.ev B.z = p) (t : ℝ) :
    (V B p t).actual ω 1 = volume := by
  rw [V,Matched.actual _ (Matched.allowed size h t),e,sub_self,mul_zero,add_zero]

/-- The virtual responses are integrated stresses over the whole cell. -/
theorem stress {B : Matched.Binary A} {p : ℝ} (h : 0 ≤ p)
    {ω : State A} (e : ω.ev B.z = p) (t c : ℝ) :
    let S := V B p t
    let ρ := S.actual ω 1 / volume
    let P := fun a b d => S.virtual ω 1 a b d
    let x := -deriv (fun r => P r 1 1) 1/volume
    let y := -deriv (fun r => P 1 r 1) 1/volume
    let z := -deriv (fun r => P 1 1 r) 1/volume
    ρ = 1 ∧ x = -1 ∧ y = 1 ∧ z = 1 ∧
      (jet c).einstein = Jet.block ρ 0 0 x y ∧ (jet c).speeds = 0 := by
  have a := (V B p t).principal ω 1
  have k : 0 < volume := cell.size
  dsimp only
  rw [a.1.deriv,a.2.1.deriv,a.2.2.deriv,mean h e,neg_neg,neg_div,div_self k.ne']
  exact ⟨rfl,rfl,rfl,rfl,(tensor _).1,(tensor _).2.1⟩

theorem line {G k : ℝ} (hg : 0 < G) (hk : 0 ≤ k)
    {d : Register ℝ} (h : Cells MeasureTheory.volume d) (c : ℝ) :
    let q := 4*π*density G k (gauss (jet c).spatial (jet c).speeds)
    0 < q ∧ d (fun _ => ENNReal.ofReal q) = ⊤ := by
  dsimp only
  rw [(tensor c).2.2]
  have x : 4*π*density G k (Intrinsic.diagonal 1 0 0) = lineCost G k 1 := by
    simp [lineCost]
  rw [x]
  exact ⟨cost zero_lt_one hg hk,divergent zero_lt_one hg hk h⟩

end Throat

namespace Throat
open Real Intrinsic Intrinsic.Spherical

def delay (i : ℕ) := (2^i:ℝ)⁻¹

theorem delay_pos (i : ℕ) : 0 < delay i := by unfold delay;positivity

theorem half (i : ℕ) : delay (i+1) = delay i / 2 := by
  simp [delay,pow_succ,div_eq_mul_inv,mul_comm]

theorem point (i : ℕ) : -(log (delay i)) = site i := by
  rw [delay,← time,log_inv,log_exp,neg_neg]

def stamps (i : ℕ) := 4-4*delay i

theorem progress (i : ℕ) : stamps (i+1)-stamps i = 2*delay i := by
  rw [stamps,stamps,half]
  ring

def T : Ticks where
  stamp := stamps
  stop := 4
  mono := monotone_nat_of_le_succ (fun n => sub_nonneg.mp
    (by rw [progress];exact mul_nonneg (by norm_num) (delay_pos n).le))
  before i := sub_le_self _ (mul_nonneg (by norm_num) (delay_pos _).le)

theorem limit : T.length = 4 ∧ Tendsto T.stamp atTop (𝓝 4) := by
  constructor
  · norm_num [T,Ticks.length,stamps,delay]
  · have a := (tendsto_pow_atTop_atTop_of_one_lt (show (1:ℝ)<2 by norm_num)).inv_tendsto_atTop
    simpa [T,stamps,delay] using (tendsto_const_nhds (x := (4:ℝ))).sub (a.const_mul 4)

def lapsePath (i : ℕ) (w t : ℝ) := delay i - w*(t-stamps i)

theorem road (i : ℕ) (w : ℝ) (hw : 0 < w) (b : w ≤ 1) (s : ℝ)
    (a : w*(s-stamps i) = delay i / 2) :
    let f := fun t => -log (lapsePath i w t)
    let v := fun t => w/(lapsePath i w t)
    f (stamps i) = site i ∧ f s = site (i+1) ∧
    ∀ t ∈ Icc (stamps i) s, HasDerivAt f (v t) t ∧
      -(endMetric.lapse t (f t))^2 + (endMetric.ruler t (f t))^2*v t^2 ≤ 0 := by
  intro f v
  refine ⟨by simp [f,lapsePath,point],?_,?_⟩
  · change -log (delay i-w*(s-stamps i)) = _
    rw [a,show delay i - delay i/2 = delay (i+1) by rw [half];ring,point]
  · intro t ht
    have u := mul_le_mul_of_nonneg_left (sub_le_sub_right ht.2 (stamps i)) hw.le
    have p : 0 < lapsePath i w t := by unfold lapsePath;linarith [delay_pos i]
    constructor
    · have d := (((hasDerivAt_id' t).sub_const (stamps i)).const_mul w).const_sub (delay i)
      convert (d.log p.ne').neg using 1
      simp [v,lapsePath,neg_div]
    · change -(exp (-log (lapsePath i w t)))^2+1^2*(w/lapsePath i w t)^2 ≤ 0
      rw [exp_neg,exp_log p]
      field_simp
      nlinarith

end Throat

namespace Throat
open Real Intrinsic Intrinsic.Spherical

theorem flight (i : ℕ) : endMetric.flight T i (site i) (site (i+1)) := by
  have r := road i (1/4) (by norm_num) (by norm_num) (stamps (i+1)) (by
    rw [progress]
    ring)
  exact ⟨_,_,r.1,r.2.1,fun t ht => ⟨(r.2.2 t ht).1.hasDerivWithinAt,(r.2.2 t ht).2⟩⟩

def proper (i : ℕ) (t : ℝ) := exp (site i) * (t-stamps i)

theorem watch (i : ℕ) (t : ℝ) :
    HasDerivAt (proper i) (endMetric.lapse t (site i)) t := by
  simpa [endMetric] using ((hasDerivAt_id' t).sub_const (stamps i)).const_mul (exp (site i))

theorem lasts (i : ℕ) : proper i (stamps i) = 0 ∧ proper i (stamps (i+1)) = 2 := by
  simp only [proper,time,sub_self,mul_zero,progress,delay]
  exact ⟨trivial,by field_simp⟩

/-- Before any change in a partial readout there has been time for
a causal path from the starting event to the next station. -/
theorem warning (i : ℕ) (s : ℝ) (B : Matched.Binary A) (p : ℝ) (x : A)
    (h : let W := Matched.wave B volume p (proper i s)
         star W * x * W ≠ x) :
    ∃ (f v : ℝ → ℝ), f (stamps i) = site i ∧ f s = site (i+1) ∧
      ∀ t ∈ Icc (stamps i) s, HasDerivAt f (v t) t ∧
        -(endMetric.lapse t (f t))^2 + (endMetric.ruler t (f t))^2*v t^2 ≤ 0 := by
  have k : 1 < proper i s := lt_of_not_ge (fun e => h (Matched.early B volume p e x))
  rw [proper,time] at k
  have r : delay i < s-stamps i := by
    rw [delay,inv_lt_iff_one_lt_mul₀ (by positivity),mul_comm];exact k
  have a := delay_pos i
  have m := a.trans r
  have g := road i (delay i/2/(s-stamps i)) (by positivity)
    ((div_le_iff₀ m).mpr (by linarith)) s (div_mul_cancel₀ _ m.ne')
  exact ⟨_,_,g.1,g.2.1,g.2.2⟩

end Throat

namespace Throat
open Real SpatialLimit.Shift Rail
open scoped InnerProductSpace ComplexConjugate
local instance (priority := high) : StarModule ℝ M := Shift.starScalar M
local instance (priority := high) : NormOneClass M := Shift.normUnit M
local instance (priority := high) : Module ℝ (selfAdjoint M) := Shift.realAction M


def binary (i : ℕ) : Matched.Binary M := ⟨S i,S_adj i,S_unit i⟩

theorem population (i : ℕ) : 0 ≤ expectedAt i ∧ |expectedAt i| < 1 := by
  unfold expectedAt
  split <;> norm_num

theorem available (i : ℕ) : Matched.Ready volume (expectedAt i) (π/4) := by
  have g := mul_nonneg (population i).1 (show 0 ≤ π/4 by positivity)
  exact ⟨by positivity,by linarith [Real.pi_pos,size]⟩

def connection (i : ℕ) := Matched.circuit (binary i) volume (expectedAt i) (π/4)

theorem dual (i : ℕ) :
    (connection i).actual (current left i) 1 = cell.mass ∧
    (connection i).actual (current right i) 1 = cell.mass := by
  have e (ω : State M) (x : ω.ev (S i) = expectedAt i) :
      (connection i).actual ω 1 = cell.mass := by
    rw [connection,Matched.actual _ (available i),mass]
    change volume+_*(expectedAt i-ω.ev (S i)) = _
    rw [x,sub_self,mul_zero,add_zero]
  exact ⟨e _ (populations i).1,e _ (populations i).2⟩

def link (i : ℕ) : Contact M 1 :=
  ⟨connection i,current left i,cell,(dual i).1,0,2,by norm_num⟩

theorem frequency (i : ℕ) : (link i).frequency = π/4 := by
  rw [Contact.zero_input _ rfl]
  exact Matched.split _ (available i) _

theorem effective (i : ℕ) :
    (link i).pulse = Matched.wave (binary i) volume (expectedAt i) 2 :=
  Matched.finish _ size (population i).1 rfl rfl rfl

theorem active (i : ℕ) : (link i).turn.z = S i := by
  have h : 0 ≤ (link i).frequency := by rw [frequency];positivity
  rw [Contact.turn]
  simp only [if_pos h];rfl

theorem gate (i : ℕ) (x : M) : (link i).turn.act x = Shift.step i x := by
  rw [Turn.compute,← Contact.read_pulse,effective,Matched.read,(Matched.end_phase le_rfl).1]
  change star (ClosedChannel.Pulse.gate (S i) _) * x * _ = _
  rw [implement]
  simp [binary,ClosedChannel.Pulse.gate,S_adj,star_smul,smul_smul]

end Throat

namespace Throat
open Real SpatialLimit.Shift Rail
open scoped InnerProductSpace ComplexConjugate
local instance (priority := high) : StarModule ℝ M := Shift.starScalar M
local instance (priority := high) : NormOneClass M := Shift.normUnit M
local instance (priority := high) : Module ℝ (selfAdjoint M) := Shift.realAction M


def lineLab : Cone.Experiment M 1 where
  D := endMetric
  location := site
  reaches := unbounded
  inlet := link
  addr := id
  T := T
  fields _ _ := cell
  at_event _ := rfl
  regular _ := continuousOn_const
  lapse _ := continuousOn_const
  watch := proper
  advance i t _ := watch i t
  duration i := by
    change 2 = proper i (stamps (i+1)) - proper i (stamps i)
    rw [(lasts i).2,(lasts i).1,sub_zero]
  far i j h := Chain.edge_disjoint h
  access := Shift.dense.mono (by
    intro x h
    obtain ⟨j,g⟩ := Chain.support x h
    exact ⟨j,fun i hi => g i hi⟩)

def causal : Cone.Signals lineLab where
  outside := Optical.tails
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
    change Commute (link i).turn.z (S j)
    rw [active]
    exact (Chain.edge_disjoint (show i+1 < j by omega)).symm
  right i n h := ⟨i,h,active i⟩
  communicates i _ _ _ := flight i

theorem chronological (n : ℕ) :
    Cone.Signals.play (L := lineLab) (steps n) = stages n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    ext x : 1
    unfold Cone.Signals.play at ih ⊢
    rw [Route.next,ih]
    change stages n ((link n).turn.act x) = _
    rw [gate];rfl

theorem position_rate (n : ℕ) :
    lineLab.chart.N n = 2^n ∧ lineLab.chart.profile.W n = volume*2^n := by
  have b : 1 ≤ (2:ℝ)^n := one_le_pow₀ (by norm_num)
  have p : 1 ≤ volume := by linarith [size,Real.pi_gt_three]
  have t : 1 ≤ exp (site n) := by rwa [time]
  refine ⟨time n,?_⟩
  change T.peak (fun _ => cell.mass) * T.peak (fun _ => T.peak (fun _ => exp (site n))) = _
  rw [mass,Ticks.fixed _ p,Ticks.fixed _ t,Ticks.fixed _ t,time]

theorem opposite : lineLab.chart.silent ∧ ¬lineLab.isolated :=
  ⟨fun _ => rfl,fun a => open_end a.1⟩

end Throat

namespace Throat
open Real SpatialLimit.Shift Rail
open scoped InnerProductSpace ComplexConjugate
local instance (priority := high) : StarModule ℝ M := Shift.starScalar M
local instance (priority := high) : NormOneClass M := Shift.normUnit M
local instance (priority := high) : Module ℝ (selfAdjoint M) := Shift.realAction M


theorem positive_area (t : ℝ) : 0 ≤ Matched.area t := by
  have a := monotone_of_deriv_nonneg (fun x => (Matched.derivative x).differentiableAt)
    (fun x => by rw [(Matched.derivative x).deriv];exact (Matched.shape x).1)
  rcases le_total t 1 with h|h
  · exact (Matched.delay h).1.ge
  · exact (Matched.delay le_rfl).1.ge.trans (a h)

def motion (i : ℕ) (s : ℝ) : Turn M :=
  ⟨S i,S_adj _,S_unit _,Matched.area s,positive_area s⟩

def now (ω : State M) (i : ℕ) (s : ℝ) :=
  restrictState (current ω i) (((motion i s).act : M →⋆ₐ[ℂ] M).restrictScalars ℝ)

theorem complete (ω : State M) (i : ℕ) (s : ℝ) (x : M) :
    let W := Matched.wave (binary i) volume (expectedAt i) s
    (now ω i s).ev x = (current ω i).ev (star W*x*W) := by
  intro W
  unfold W
  rw [Matched.read]
  change (current ω i).ev ((motion i s).act x) = _
  rw [Turn.compute]
  rfl

theorem occupation {ω : State M} (o : ω = left ∨ ω = right) (i : ℕ) (s : ℝ) :
    (now ω i s).ev (binary i).z = expectedAt i := by
  have a := complete ω i s (binary i).z
  dsimp only at a
  rw [a,Matched.stable]
  rcases o with rfl|rfl
  · exact (populations i).1
  · exact (populations i).2

end Throat

namespace Throat
open Real Intrinsic Intrinsic.Spherical

def dynamics (B : Matched.Binary A) (p s : ℝ) (state : State A) :=
  let source := V B p s
  let H := (source.arms 1).all
  let W := Matched.wave B volume p
  source.actual state 1 = volume ∧
    H = Matched.test B (ave state (source.wired 1 1)) (ave state (source.wired 1 (-1))) ∧
    HasDerivAt W ((-Complex.I) • ((H:A)*W s)) s

theorem driven (B : Matched.Binary A) {p : ℝ} (h : 0 ≤ p) (s : ℝ) (ω : State A)
    (e : ω.ev B.z = p) : dynamics B p s ω :=
  ⟨mean h e _,Matched.match_driver _ (Matched.allowed size h s) ω,
    Matched.matched B size h s⟩

end Throat

namespace Throat
open Real SpatialLimit.Shift Rail
open scoped InnerProductSpace ComplexConjugate
local instance (priority := high) : StarModule ℝ M := Shift.starScalar M
local instance (priority := high) : NormOneClass M := Shift.normUnit M
local instance (priority := high) : Module ℝ (selfAdjoint M) := Shift.realAction M


theorem real_time {ω : State M} (o : ω = left ∨ ω = right) (i : ℕ) (s : ℝ) :
    dynamics (binary i) (expectedAt i) s (now ω i s) :=
  driven _ (population i).1 s _ (occupation o i s)

end Throat

namespace Throat
open Real Intrinsic Intrinsic.Spherical

def between (i : ℕ) (t : ℝ) := t ∈ Icc (stamps i) (stamps (i+1))

theorem covering {t : ℝ} (ht : t ∈ Ico 0 4) : ∃ i, between i t := by
  have a : ∃ k, t < stamps k := (limit.2.eventually (lt_mem_nhds ht.2)).exists
  let k := Nat.find a
  have e : t < stamps k := Nat.find_spec a
  have g : 0 < k := by
    by_contra! h
    have b := Nat.eq_zero_of_le_zero h
    rw [b,show stamps 0 = 0 by norm_num [stamps,delay]] at e
    exact e.not_ge ht.1
  refine ⟨k-1,le_of_not_gt (Nat.find_min a (show k-1 < k by omega)),?_⟩
  rw [Nat.sub_add_cancel g];exact e.le

theorem duration {i : ℕ} {t : ℝ} (a : between i t) :
    proper i t ∈ Icc 0 2 := by
  have g : Monotone (proper i) := fun _ _ h =>
    mul_le_mul_of_nonneg_left (sub_le_sub_right h _) (exp_pos _).le
  exact ⟨(lasts i).1.ge.trans (g a.1),(g a.2).trans (lasts i).2.le⟩

theorem quiet {t : ℝ} {j : ℕ} (k : t ≤ stamps j ∨ stamps (j+1) ≤ t) :
    Matched.rate (proper j t) = 0 := by
  have g : Monotone (proper j) := fun _ _ h =>
    mul_le_mul_of_nonneg_left (sub_le_sub_right h _) (exp_pos _).le
  rcases k with h|h
  · exact (Matched.delay ((g h).trans ((lasts j).1.le.trans zero_le_one))).2
  · exact (Matched.end_phase ((lasts j).2.ge.trans (g h))).2

theorem dormant {i : ℕ} {t : ℝ} (a : between i t) (j : ℕ) (z : j ≠ i) :
    Matched.rate (proper j t) = 0 := by
  apply quiet
  have h : Monotone stamps := T.mono
  rcases lt_or_gt_of_ne z with u|u
  · exact Or.inr ((h u).trans a.1)
  · exact Or.inl (a.2.trans (h u))

end Throat

namespace Throat
open Real Intrinsic Intrinsic.Spherical

def gravitating (S : Source A) (ω : State A) (c : ℝ) :=
  let ρ := S.actual ω 1 / volume
  let P := S.virtual ω 1
  let x := -deriv (fun r => P r 1 1) 1/volume
  let y := -deriv (fun r => P 1 r 1) 1/volume
  let z := -deriv (fun r => P 1 1 r) 1/volume
  ρ = 1 ∧ x = -1 ∧ y = 1 ∧ z = 1 ∧
    (jet c).einstein = Jet.block ρ 0 0 x y ∧ (jet c).speeds = 0

theorem standby (B : Matched.Binary A) {p s : ℝ} (h : 0 ≤ p)
    (a : Matched.rate s = 0) (ω : State A) (c : ℝ) :
    gravitating (V B p s) ω c := by
  have e : (V B p s).actual ω 1 = volume := by
    rw [V,Matched.actual _ (Matched.allowed size h s),a,zero_mul,add_zero]
  have r := (V B p s).principal ω 1
  have k : 0 < volume := cell.size
  unfold gravitating
  dsimp only
  rw [r.1.deriv,r.2.1.deriv,r.2.2.deriv,e,neg_neg,neg_div,div_self k.ne']
  exact ⟨rfl,rfl,rfl,rfl,(tensor _).1,(tensor _).2.1⟩

def fluctuates (S : Source A) (ω : State A) :=
  let H := S.arms 1
  0 < Matched.noise ω H.device ∧ 0 < Matched.noise ω H.control ∧
    0 < Matched.noise ω H.clock ∧ 0 < Matched.noise ω H.interaction ∧
    0 < Matched.noise ω H.all

theorem active_at_peak {B : Matched.Binary A} {p : ℝ} (h : 0 ≤ p) (a : |p| < 1)
    {ω : State A} (e : ω.ev B.z = p) : fluctuates (V B p (3/2)) ω :=
  Matched.live B (Matched.allowed size h _) ω
    (by rw [Matched.midpoint];positivity) (by rwa [e])

end Throat

namespace Throat
open Real SpatialLimit.Shift Rail
open scoped InnerProductSpace ComplexConjugate
local instance (priority := high) : StarModule ℝ M := Shift.starScalar M
local instance (priority := high) : NormOneClass M := Shift.normUnit M
local instance (priority := high) : Module ℝ (selfAdjoint M) := Shift.realAction M


def source (j : ℕ) (t : ℝ) := V (binary j) (expectedAt j) (proper j t)

theorem all_cells {ω : State M} (o : ω = left ∨ ω = right) {i : ℕ} {t : ℝ}
    (a : between i t) (j : ℕ) (c : ℝ) :
    gravitating (source j t) (now ω i (proper i t)) c := by
  by_cases e : j = i
  · subst j
    exact stress (population i).1 (occupation o _ _) _ _
  · exact standby _ (population j).1 (dormant a j e) _ _

theorem peak {ω : State M} (o : ω = left ∨ ω = right) (i : ℕ) :
    fluctuates (V (binary i) (expectedAt i) (3/2)) (now ω i (3/2)) :=
  active_at_peak (population _).1 (population _).2 (occupation o _ _)

theorem outside {t : ℝ} (h : t < 0 ∨ 4 ≤ t) (j : ℕ) (ω : State M) (c : ℝ) :
    gravitating (source j t) ω c := by
  refine standby _ (population j).1 (quiet ?_) _ _
  rcases h with u|u
  · have z : 0 ≤ stamps j := by
      simpa [T,stamps,delay] using T.mono (Nat.zero_le j)
    exact Or.inl (u.le.trans z)
  · exact Or.inr ((T.before (j+1)).trans u)

end Throat

namespace Throat
open Real SpatialLimit.Shift Rail
open scoped InnerProductSpace ComplexConjugate
local instance (priority := high) : StarModule ℝ M := Shift.starScalar M
local instance (priority := high) : NormOneClass M := Shift.normUnit M
local instance (priority := high) : Module ℝ (selfAdjoint M) := Shift.realAction M


def partialRun (i : ℕ) (s : ℝ) : Auto M := (motion i s).act.trans (stages i)

def partialReading (i : ℕ) (s : ℝ) := ((partialRun i s : M →⋆ₐ[ℂ] M).restrictScalars ℝ)

theorem evolution (ω : State M) (i : ℕ) (s : ℝ) (x : M) :
    (now ω i s).ev x = ω.ev (partialReading i s x) := rfl

theorem opening (i : ℕ) (x : M) : partialRun i 0 x = stages i x := by
  change stages i ((motion i 0).act x) = _
  rw [Turn.compute]
  change stages i (star (ClosedChannel.Pulse.gate (S i) (Matched.area 0))*x*
    ClosedChannel.Pulse.gate (S i) (Matched.area 0)) = _
  simp [(Matched.delay zero_le_one).1,ClosedChannel.Pulse.gate]

theorem closing (i : ℕ) (x : M) : partialRun i 2 x = stages (i+1) x := by
  change stages i ((motion i 2).act x) = stages i (Shift.step i x)
  apply congrArg (stages i)
  rw [Turn.compute,Turn.read,Turn.rotor]
  change star (ClosedChannel.Pulse.gate (S i) (Matched.area 2)) * x *
    ClosedChannel.Pulse.gate (S i) (Matched.area 2) = _
  rw [(Matched.end_phase le_rfl).1,implement]
  simp [ClosedChannel.Pulse.gate,S_adj,star_smul,smul_smul]

theorem join (i : ℕ) (ω : State M) (x : M) :
    (now ω i 2).ev x = (now ω (i+1) 0).ev x := by
  change ω.ev (partialRun i 2 x) = ω.ev (partialRun (i+1) 0 x)
  rw [opening,closing]

theorem all_times (i : ℕ) (s : ℝ) (p : State M) (C : Joint.Channel M) (x l : ℝ) :
    ClosedChannel.gains (partialReading i s) left right p C x l = 1/2 ∧
    ClosedChannel.gains Shift.system.pull left right p C x l = 0 := by
  have e : Function.Bijective (partialReading i s) := (partialRun i s).bijective
  have h := record i p C x l
  rw [ClosedChannel.value _ e,← ClosedChannel.value _ (equality i) left right p C x l]
  exact h

end Throat

namespace Throat

theorem stable_limit (F : Approx A) (f : ℕ → ℝ → Auto A)
    (h : Dense {y | ∃ j, ∀ i ≥ j, ∀ s, f i s y = F.model i y})
    (x : A) {ε : ℝ} (p : 0 < ε) :
    ∃ n, ∀ i ≥ n, ∀ s : ℝ, dist (f i s x) (F.result x) < ε := by
  obtain ⟨y,⟨j,g⟩,e⟩ := h.exists_dist_lt x (show 0 < ε/3 by positivity)
  obtain ⟨k,d⟩ := eventually_atTop.1 (Metric.tendsto_nhds.mp
    (F.point x) (ε/3) (by positivity))
  refine ⟨max k j,fun i b s => ?_⟩
  have t := d i ((le_max_left k j).trans b)
  have u := dist_triangle (f i s x) (f i s y) (F.model i x)
  rw [(StarAlgEquiv.isometry _).dist_eq,g i ((le_max_right _ _).trans b),
    (StarAlgEquiv.isometry _).dist_eq,dist_comm y x] at u
  exact (dist_triangle _ (F.model i x) _).trans_lt (by linarith)

end Throat

namespace Throat
open Real SpatialLimit.Shift Rail
open scoped InnerProductSpace ComplexConjugate
local instance (priority := high) : StarModule ℝ M := Shift.starScalar M
local instance (priority := high) : NormOneClass M := Shift.normUnit M
local instance (priority := high) : Module ℝ (selfAdjoint M) := Shift.realAction M


/-- Uniform in the proper-time location of the readout, including
observations strictly inside a pulse. -/
theorem approaches (x : M) {ε : ℝ} (p : 0 < ε) :
    ∃ n, ∀ i ≥ n, ∀ s : ℝ, dist (partialRun i s x) (Shift.system.result x) < ε := by
  apply stable_limit Shift.system partialRun _ x p
  refine Shift.dense.mono ?_
  intro y hy
  obtain ⟨j,g⟩ := Chain.support y hy
  refine ⟨j,fun i b s => ?_⟩
  have v : (motion i s).act y = y :=
    (Turn.compute _ _).trans (Turn.fixes (motion i s) (g i b))
  exact congrArg (stages i) v

end Throat

namespace Throat
open Real SpatialLimit.Shift Rail
open scoped InnerProductSpace ComplexConjugate
local instance (priority := high) : StarModule ℝ M := Shift.starScalar M
local instance (priority := high) : NormOneClass M := Shift.normUnit M
local instance (priority := high) : Module ℝ (selfAdjoint M) := Shift.realAction M


def index (t : ℝ) := if h : 0 ≤ t ∧ t < 4 then (covering (t := t) h).choose else 0

theorem valid {t : ℝ} (e : t ∈ Ico 0 4) : between (index t) t := by
  rw [index,dif_pos (show 0 ≤ t ∧ t < 4 from e)]
  exact (covering e).choose_spec

def path (t : ℝ) := partialRun (index t) (proper (index t) t)

theorem terminal (x : M) :
    Tendsto (fun t => path t x) (𝓝[<] (4:ℝ)) (𝓝 (Shift.system.result x)) := by
  apply Metric.tendsto_nhds.mpr
  intro ε h
  obtain ⟨n,p⟩ := approaches x h
  have u : stamps n < 4 := sub_lt_self _ (mul_pos (by norm_num) (delay_pos n))
  filter_upwards [self_mem_nhdsWithin,
    mem_nhdsWithin_of_mem_nhds (lt_mem_nhds u),
    mem_nhdsWithin_of_mem_nhds (lt_mem_nhds (show (0:ℝ) < 4 by norm_num))] with t a b c
  have r := valid (show t ∈ Ico 0 4 from ⟨le_of_lt c,a⟩)
  have k : n ≤ index t := by
    by_contra! d
    have w : stamps (index t+1) ≤ stamps n := T.mono d
    exact (not_lt_of_ge (r.2.trans w)) b
  exact p _ k _

end Throat

namespace Throat
open Real SpatialLimit.Shift Rail
open scoped InnerProductSpace ComplexConjugate
local instance (priority := high) : StarModule ℝ M := Shift.starScalar M
local instance (priority := high) : NormOneClass M := Shift.normUnit M
local instance (priority := high) : Module ℝ (selfAdjoint M) := Shift.realAction M


theorem actual_schedule {t : ℝ} (h : t ∈ Ico 0 4)
    {ω : State M} (o : ω = left ∨ ω = right) :
    let i := index t
    let s := proper i t
    let state := now ω i s
    s ∈ Icc 0 2 ∧ dynamics (binary i) (expectedAt i) s state ∧
    (∀ j c, gravitating (source j t) state c) ∧
    ∀ x, state.ev x = ω.ev (path t x) :=
  ⟨duration (valid h),real_time o _ _,all_cells o (valid h),fun _ => rfl⟩

theorem finite_clock (n : ℕ) :
    |(lineLab.inlet n).frequency| = π/4 ∧
      |(lineLab.inlet n).frequency| * lineLab.chart.N n = π/4*2^n := by
  change |(link n).frequency| = _ ∧ |(link n).frequency| * _ = _
  rw [frequency,abs_of_pos (by positivity),(position_rate n).1]
  trivial

theorem optical_escape :
    Summable causal.relay.gap ∧ CauchySeq causal.relay.site ∧
    Summable lineLab.chart.profile.delay ∧
      ∀ c : ℝ, 0 < c → ∀ᶠ n : ℕ in atTop,
        c*(n:ℝ)^2 < (Finset.range n).sum lineLab.chart.profile.W :=
  causal.relay.loss zero_lt_one opposite.1 Shift.system
    (fun n => (chronological n).symm) separation_fails

/-- Actual partial readouts converge. The last pointwise channel loses
one label even though all finite readings distinguish it perfectly. -/
theorem obstruction (p : State M) (D : Joint.Channel M) (a l : ℝ) :
    lineLab.chart.silent ∧ ¬ lineLab.isolated ∧ T.length = 4 ∧
    (∀ x : M, Tendsto (fun t => path t x) (𝓝[<] (4:ℝ)) (𝓝 (Shift.system.result x))) ∧
    (∀ t ∈ Ico (0:ℝ) 4, ClosedChannel.gains (partialReading (index t) (proper (index t) t))
      left right p D a l = 1/2) ∧
    agree Shift.system.pull left right ∧
    ClosedChannel.gains Shift.system.pull left right p D a l = 0 ∧
    ¬determines Shift.system.pull :=
  ⟨opposite.1,opposite.2,limit.1,terminal,fun _ _ => (all_times _ _ _ _ _ _).1,
    erased,(record 0 p D a l).2,separation_fails⟩

end Throat

end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Throat.open_end
#print axioms SymmetryOrder.Controller.Throat.escapes
#print axioms SymmetryOrder.Controller.Throat.lapse
#print axioms SymmetryOrder.Controller.Throat.tensor
#print axioms SymmetryOrder.Controller.Throat.bounds
#print axioms SymmetryOrder.Controller.Throat.positive
#print axioms SymmetryOrder.Controller.Throat.size
#print axioms SymmetryOrder.Controller.Throat.apart
#print axioms SymmetryOrder.Controller.Throat.unbounded
#print axioms SymmetryOrder.Controller.Throat.time
#print axioms SymmetryOrder.Controller.Throat.position
#print axioms SymmetryOrder.Controller.Throat.exact_gap
#print axioms SymmetryOrder.Controller.Throat.enclosed
#print axioms SymmetryOrder.Controller.Throat.cell_average
#print axioms SymmetryOrder.Controller.Throat.mass
#print axioms SymmetryOrder.Controller.Throat.mean
#print axioms SymmetryOrder.Controller.Throat.stress
#print axioms SymmetryOrder.Controller.Throat.line
#print axioms SymmetryOrder.Controller.Throat.delay_pos
#print axioms SymmetryOrder.Controller.Throat.half
#print axioms SymmetryOrder.Controller.Throat.point
#print axioms SymmetryOrder.Controller.Throat.progress
#print axioms SymmetryOrder.Controller.Throat.limit
#print axioms SymmetryOrder.Controller.Throat.road
#print axioms SymmetryOrder.Controller.Throat.flight
#print axioms SymmetryOrder.Controller.Throat.watch
#print axioms SymmetryOrder.Controller.Throat.lasts
#print axioms SymmetryOrder.Controller.Throat.warning
#print axioms SymmetryOrder.Controller.Throat.population
#print axioms SymmetryOrder.Controller.Throat.available
#print axioms SymmetryOrder.Controller.Throat.dual
#print axioms SymmetryOrder.Controller.Throat.frequency
#print axioms SymmetryOrder.Controller.Throat.effective
#print axioms SymmetryOrder.Controller.Throat.active
#print axioms SymmetryOrder.Controller.Throat.gate
#print axioms SymmetryOrder.Controller.Throat.chronological
#print axioms SymmetryOrder.Controller.Throat.position_rate
#print axioms SymmetryOrder.Controller.Throat.opposite
#print axioms SymmetryOrder.Controller.Throat.positive_area
#print axioms SymmetryOrder.Controller.Throat.complete
#print axioms SymmetryOrder.Controller.Throat.occupation
#print axioms SymmetryOrder.Controller.Throat.driven
#print axioms SymmetryOrder.Controller.Throat.real_time
#print axioms SymmetryOrder.Controller.Throat.covering
#print axioms SymmetryOrder.Controller.Throat.duration
#print axioms SymmetryOrder.Controller.Throat.quiet
#print axioms SymmetryOrder.Controller.Throat.dormant
#print axioms SymmetryOrder.Controller.Throat.standby
#print axioms SymmetryOrder.Controller.Throat.active_at_peak
#print axioms SymmetryOrder.Controller.Throat.all_cells
#print axioms SymmetryOrder.Controller.Throat.peak
#print axioms SymmetryOrder.Controller.Throat.outside
#print axioms SymmetryOrder.Controller.Throat.evolution
#print axioms SymmetryOrder.Controller.Throat.opening
#print axioms SymmetryOrder.Controller.Throat.closing
#print axioms SymmetryOrder.Controller.Throat.join
#print axioms SymmetryOrder.Controller.Throat.all_times
#print axioms SymmetryOrder.Controller.Throat.stable_limit
#print axioms SymmetryOrder.Controller.Throat.approaches
#print axioms SymmetryOrder.Controller.Throat.valid
#print axioms SymmetryOrder.Controller.Throat.terminal
#print axioms SymmetryOrder.Controller.Throat.actual_schedule
#print axioms SymmetryOrder.Controller.Throat.finite_clock
#print axioms SymmetryOrder.Controller.Throat.optical_escape
#print axioms SymmetryOrder.Controller.Throat.obstruction
