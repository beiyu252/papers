import Propagation

/-!
# Powered probes with an internal controller and a clock

The primary data are a positive state on the joint algebra, three
possibly noncommuting amplitudes and a reflection on the working
port. Two independent wiring measurements determine a splitting.
No estimate of a transition rate, inverse readout or energy
conservation law occurs in the source data.

With the formal library built, run from verification
  python check_control.py --lean
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false
variable {A : Type*} [CStarAlgebra A]

/-- Squared amplitude as a self-adjoint observable. -/
def sq (a : A) : selfAdjoint A :=
  ⟨star a*a, by change star (star a*a)=_; simp⟩

/-- Interference term. No commutation or factorization of the state. -/
def mix (a b : A) : selfAdjoint A :=
  ⟨star a*b+star b*a, by change star (star a*b+star b*a)=_; simp [add_comm]⟩

def ave (ω : State A) (a : selfAdjoint A) : ℝ := ω.ev a

theorem ave_add (ω : State A) (a b : selfAdjoint A) :
    ave ω (a+b) = ave ω a + ave ω b := by simp [ave]

theorem ave_mul (ω : State A) (r : ℝ) (a : selfAdjoint A) :
    ave ω (r • a) = r * ave ω a := scale_sa ω a.property r

theorem sq_add (a b : A) : sq (a+b) = sq a + sq b + mix a b := by
  apply Subtype.ext
  simp only [sq,mix,AddSubgroup.coe_add,star_add,add_mul,mul_add]
  abel

theorem sq_scaled (t : ℝ) (a : A) : sq (t • a) = t^2 • sq a := by
  apply Subtype.ext
  simp [sq,star_smul,smul_smul,pow_two]

theorem mix_scaled (a b : A) (t : ℝ) : mix a (t • b) = t • mix a b := by
  apply Subtype.ext
  simp [mix,star_smul,smul_add]

theorem mix_bound (ω : State A) (a b : A) (t : ℝ) :
    t * |ave ω (mix a b)| ≤ ave ω (sq a) + t^2 * ave ω (sq b) := by
  have q (s : ℝ) : 0 ≤ ave ω (sq a) + s^2 * ave ω (sq b) + s * ave ω (mix a b) := by
    have e : 0 ≤ ave ω (sq (a+s • b)) := ω.positive _
    rwa [sq_add,sq_scaled,mix_scaled,ave_add,ave_add,ave_mul,ave_mul] at e
  rcases le_total 0 (ave ω (mix a b)) with h|h
  · rw [abs_of_nonneg h]
    linarith [q (-t)]
  · rw [abs_of_nonpos h]
    linarith [q t]

/-- The four source contributions can be switched separately in the readout.
Changing readout gains does not switch off any physical source. -/
structure Arms (A : Type*) [CStarAlgebra A] where
  device : selfAdjoint A
  control : selfAdjoint A
  clock : selfAdjoint A
  interaction : selfAdjoint A

def Arms.load (a : Arms A) (d c k z : ℝ) : selfAdjoint A :=
  d • a.device + c • a.control + k • a.clock + z • a.interaction

def Arms.all (a : Arms A) := a.load 1 1 1 1

/-- Positive sources are obtained by squaring amplitudes. A clock has an
independently metered, unmodulated part, with coefficient u(u+2). -/
structure Source (A : Type*) [CStarAlgebra A] where
  d : A
  c : A
  k : A
  B : A
  self : star B = B
  invol : B*B = 1

namespace Source
variable (s : Source A) (ω : State A) (u : ℝ)

def arms : Arms A :=
  ⟨sq s.d,sq s.c,(1+u)^2 • sq s.k,mix s.c (s.B*s.k)⟩

def wired (sign : ℝ) : selfAdjoint A :=
  sq s.d + sq (s.c + sign • s.k) + (u*(u+2)) • sq s.k

def split := (ave ω (s.wired u (-1)) - ave ω (s.wired u 1))/2

def actual := ave ω (s.arms u).all

theorem norm_clock : sq (s.B*s.k) = sq s.k := by
  apply Subtype.ext
  change star (s.B*s.k)*(s.B*s.k) = star s.k*s.k
  rw [star_mul,s.self,mul_assoc,← mul_assoc s.B,s.invol,one_mul]

theorem expand :
    s.actual ω u = ave ω (sq s.d) + ave ω (sq s.c) +
      (1+u)^2 * ave ω (sq s.k) + ave ω (mix s.c (s.B*s.k)) := by
  simp only [actual,arms,Arms.all,Arms.load,one_smul,ave_add,ave_mul]

theorem measured :
    s.split ω u = -ave ω (mix s.c s.k) := by
  simp only [split,wired,sq_add,sq_scaled,mix_scaled,ave_add,ave_mul]
  ring

theorem contact :
    s.actual ω u = ave ω (sq s.d + sq (s.c+s.B*s.k) + (u*(u+2)) • sq s.k) := by
  rw [s.expand,sq_add,s.norm_clock]
  simp only [ave_add,ave_mul]
  ring

/-- Local control from two independent load trials. -/
theorem reserve (hu : 0 ≤ u) :
    ave ω (sq s.d) + u * |s.split ω u| ≤ s.actual ω u := by
  rw [s.measured,abs_neg,s.expand]
  have h := mix_bound ω s.c (s.B*s.k) (1+u)
  rw [s.norm_clock] at h
  have a := mix_bound ω s.c s.k (1+u)
  have b := neg_le_abs (ave ω (mix s.c (s.B*s.k)))
  have p : 0 < 1+u := by linarith
  apply le_of_mul_le_mul_left _ p
  linarith only [h,mul_le_mul_of_nonneg_left b p.le,mul_le_mul_of_nonneg_left a hu]

theorem positive (hu : 0 ≤ u) : 0 ≤ s.actual ω u :=
  le_trans (add_nonneg (ω.positive s.d) (mul_nonneg hu (abs_nonneg _))) (s.reserve ω u hu)

end Source

namespace Source

/-- A scalar amplitude is a convenient test source in any joint algebra. -/
def basic (B : A) (self : star B = B) (inv : B*B = 1) (d c k : ℝ) : Source A :=
  ⟨d • (1:A),c • (1:A),k • (1:A),B,self,inv⟩

theorem sq_scalar (ω : State A) (d : ℝ) : ave ω (sq (d • (1:A))) = d^2 := by
  rw [sq_scaled,ave_mul]
  simp [ave,sq,ω.unit]

theorem tested (ω : State A) {B : A} (h : star B = B) (c k : ℝ) :
    ave ω (mix (c • (1:A)) (B*(k • (1:A)))) = 2*c*k*ω.ev B := by
  have e : mix (c • (1:A)) (B*(k • (1:A))) =
      (2*c*k) • (⟨B,h⟩ : selfAdjoint A) := by
    apply Subtype.ext
    change star (c • (1:A))*(B*(k • (1:A)))+
      star (B*(k • (1:A)))*(c • (1:A)) = (2*c*k) • B
    simp [h,smul_smul,← add_smul]
    congr 1
    ring
  rw [e,ave_mul]
  rfl

theorem eval_basic (ω : State A) {B : A} (h : star B = B) (b : B*B = 1)
    (d c k u : ℝ) :
    (basic B h b d c k).actual ω u = d^2+c^2+(1+u)^2*k^2+2*c*k*ω.ev B ∧
    (basic B h b d c k).split ω u = -(2*c*k) := by
  constructor
  · rw [expand]
    simp only [basic,sq_scalar,tested ω h]
  · rw [measured]
    have f := tested ω (B := (1:A)) (star_one A) c k
    rw [one_mul,ω.unit,mul_one] at f
    exact congrArg Neg.neg f

/-- Equality is attained by opposite controller and clock phases. -/
theorem sharp (ω : State A) (d k u : ℝ) (hu : 0 ≤ u) :
    let s := basic (1:A) (star_one A) (one_mul 1) d (-(1+u)*k) k
    s.split ω u = 2*(1+u)*k^2 ∧
    s.actual ω u = d^2 + u * |s.split ω u| := by
  dsimp only
  obtain ⟨e,f⟩ := eval_basic ω (star_one A) (one_mul 1) d (-(1+u)*k) k u
  rw [f,e,ω.unit,show -(2 * (-(1+u)*k)*k) = 2*(1+u)*k^2 by ring,
    abs_of_nonneg (by positivity : 0 ≤ 2*(1+u)*k^2)]
  exact ⟨rfl,by ring⟩

theorem cancellation (ω : State A) (L : ℝ) :
    ∃ s : Source A, s.actual ω 0 = 1 ∧ L < s.split ω 0 := by
  refine ⟨basic 1 (star_one A) (one_mul 1) 1 (-(1+0)*(L+1)) (L+1),?_⟩
  have q := sharp ω 1 (L+1) 0 le_rfl
  exact ⟨by rw [q.2];ring,by rw [q.1]; nlinarith [sq_nonneg (4*L+3)]⟩

end Source

/-- An independent geometry channel. The residual may already include
the squared directional shear. -/
structure Bench (A : Type*) [CStarAlgebra A] where
  field : selfAdjoint A
  extra : ℝ
  valid : 0 ≤ extra

def Bench.channel (b : Bench A) (T : selfAdjoint A) : Joint.Channel A :=
  ⟨b.field,T,b.extra,b.valid⟩

namespace Bench

variable (b : Bench A) (ω : State A) {E : Type*} [AddCommGroup E] [Module ℝ E]
  (P : Experiment E) (i : ℝ)

/-- All settings use the same preparation pair and prediction task. -/
def data (T : selfAdjoint A) (a l : ℝ) :=
  squared i (Joint.S ω (b.channel T) P a l)

def mean (T : selfAdjoint A) :=
  (b.data ω P i T 1 1 - b.data ω P i T (-1) 1 -
    b.data ω P i T 1 (-1) + b.data ω P i T (-1) (-1))/8

def power (T : selfAdjoint A) :=
  (b.data ω P i T 0 1 + b.data ω P i T 0 (-1))/2 - b.data ω P i T 0 0

def corr (Y Z : selfAdjoint A) :=
  (b.power ω P i (Y+Z) - b.power ω P i Y - b.power ω P i Z)/2 -
    b.mean ω P i Y * b.mean ω P i Z

theorem gains (s : Source A) (u d c k z a l : ℝ) :
    let C := b.channel ((s.arms u).load d c k z)
    Joint.S ω C P a l = P.I / (1+Joint.price ω C a l) ∧
    Joint.O ω C P a l = Joint.price ω C a l * P.I / (1+Joint.price ω C a l) ∧
    Joint.S ω C P a l + Joint.O ω C P a l = P.I :=
  Joint.formulas _ _ _ _ _

variable {i} (hi : 0 < i) (q : i = P.I)
include hi q

theorem decode (T : selfAdjoint A) (a l : ℝ) :
    b.data ω P i T a l = Joint.price ω (b.channel T) a l :=
  Joint.solve _ _ _ hi q _ _

theorem first (T : selfAdjoint A) : b.mean ω P i T = ave ω T := by
  simp only [mean,b.decode ω P hi q,Joint.polynomial,Joint.force]
  change _ = ω.ev ((b.channel T).T:A)
  ring

theorem second (T : selfAdjoint A) : b.power ω P i T = moment ω 1 T := by
  simp only [power,b.decode ω P hi q,Joint.polynomial]
  change _ = Joint.noise ω (b.channel T)
  ring

theorem covariance (Y Z : selfAdjoint A) :
    b.corr ω P i Y Z = ave ω (mix (Y:A) Z)/2 - ave ω Y * ave ω Z := by
  rw [corr,b.second ω P hi q,b.second ω P hi q,b.second ω P hi q,
    b.first ω P hi q,b.first ω P hi q]
  have e := Joint.symmetrized ω (⟨Y,Z,0,le_rfl⟩ : Joint.Channel A)
  simp only [Joint.jordan,ave,mix,map_add] at e ⊢
  rw [Y.property,Z.property]
  exact congrArg (fun t => t - ω.ev Y * ω.ev Z) e

theorem read_source (s : Source A) (u : ℝ) :
    b.mean ω P i (s.arms u).all = s.actual ω u ∧
    (b.mean ω P i (s.wired u (-1)) - b.mean ω P i (s.wired u 1))/2 = s.split ω u :=
  ⟨b.first _ _ hi q _,by rw [b.first ω P hi q,b.first ω P hi q]; rfl⟩

end Bench

/-- Normal projection of the field equation. Units are ℏ = 1.
The measured amplitudes include the square root of the proper cell volume. -/
structure CellData where
  C : Directional.Axes.Six ℝ
  H : Directional.Axes.Six ℝ
  volume : ℝ
  size : 0 < volume
  gamma : ℝ
  gravity : 0 < gamma
  vacuum : ℝ

def CellData.mass (g : CellData) :=
  g.volume * (Intrinsic.trace3 (Intrinsic.gauss g.C g.H) - g.vacuum) / g.gamma

/-- A clocked contact of proper duration h. The independent control
port p is measured as an extra frequency on one branch and its
negative on the other. Isolation requires that this port vanish. -/
structure Contact (A : Type*) [CStarAlgebra A] (u : ℝ) where
  source : Source A
  state : State A
  cell : CellData
  normal : source.actual state u = cell.mass
  port : ℝ
  h : ℝ
  duration : 0 ≤ h

namespace Contact
variable {u : ℝ} (L : Contact A u)

def plusLevel := ave L.state (L.source.wired u 1) - L.port
def minusLevel := ave L.state (L.source.wired u (-1)) + L.port
def frequency := (L.minusLevel - L.plusLevel)/2
def idle := (L.plusLevel + L.minusLevel)/2

def turn : Turn A where
  z := if 0 ≤ L.frequency then L.source.B else -L.source.B
  self := by split <;> simp [L.source.self]
  twice := by split <;> simp [L.source.invol]
  angle := |L.frequency| * L.h
  positive := mul_nonneg (abs_nonneg _) L.duration

theorem zero_input (h : L.port = 0) :
    L.frequency = L.source.split L.state u := by
  simp [frequency,minusLevel,plusLevel,h,Source.split]

theorem local_bound (hu : 0 < u) (closed : L.port = 0) :
    ave L.state (sq L.source.d) + u * |L.frequency| ≤ L.cell.mass := by
  rw [L.zero_input closed,← L.normal]
  exact L.source.reserve L.state u hu.le

theorem velocity (hu : 0 < u) (closed : L.port = 0) :
    |L.frequency| ≤ L.cell.mass / u := by
  rw [le_div_iff₀ hu,mul_comm]
  exact (le_add_of_nonneg_left (L.state.positive L.source.d)).trans (L.local_bound hu closed)

theorem advance (hu : 0 < u) (closed : L.port = 0) :
    L.turn.angle ≤ L.cell.mass / u * L.h :=
  mul_le_mul_of_nonneg_right (L.velocity hu closed) L.duration

theorem signed : L.turn.rotor =
    ClosedChannel.Pulse.gate L.source.B (L.frequency * L.h) := by
  by_cases h : 0 ≤ L.frequency
  · simp [Turn.rotor,turn,h,abs_of_nonneg h]
  · simp [Turn.rotor,turn,h,abs_of_neg (lt_of_not_ge h),ClosedChannel.Pulse.gate]

end Contact

/-- Spectroscopic phase evolution in a constant proper-time segment. -/
def ph (t : ℝ) : ℂ := Complex.exp ((t:ℂ) * Complex.I)

theorem ph_mul (a b : ℝ) : ph (a+b) = ph a * ph b := by
  simp [ph,add_mul,Complex.exp_add]

theorem ph_star (a : ℝ) : star (ph a) = ph (-a) := by
  simp [ph,← Complex.exp_conj]

theorem ph_unit (a : ℝ) : star (ph a)*ph a = 1 := by
  rw [ph_star,← ph_mul,neg_add_cancel]
  simp [ph]

theorem branches (B : A) (x : ℝ) :
    (ph x/2) • (1+B) + (ph (-x)/2) • (1-B) = ClosedChannel.Pulse.gate B x := by
  have hp : ph x = (Real.cos x : ℂ) + Complex.I * (Real.sin x : ℂ) := by
    rw [ph,Complex.exp_mul_I,Complex.ofReal_cos,Complex.ofReal_sin,mul_comm _ Complex.I]
  have hn : ph (-x) = (Real.cos x : ℂ) - Complex.I * (Real.sin x : ℂ) := by
    rw [ph,Complex.exp_mul_I]
    simp [sub_eq_add_neg,mul_comm]
  simp only [hp,hn,ClosedChannel.Pulse.gate]
  module

namespace Contact
variable {u : ℝ} (L : Contact A u)

/-- The two observed levels evolve with their full common offset. -/
def pulse : A :=
  (ph (-(L.plusLevel*L.h))/2) • (1+L.source.B) +
  (ph (-(L.minusLevel*L.h))/2) • (1-L.source.B)

theorem reduction : L.pulse = ph (-(L.idle * L.h)) • L.turn.rotor := by
  have a : -(L.plusLevel*L.h) = -(L.idle*L.h)+L.frequency*L.h := by
    unfold idle frequency
    ring
  have b : -(L.minusLevel*L.h) = -(L.idle*L.h)+ -(L.frequency*L.h) := by
    unfold idle frequency
    ring
  rw [pulse,a,b,ph_mul,ph_mul,L.signed,← branches]
  module

theorem read_pulse (x : A) : star L.pulse * x * L.pulse = L.turn.read x := by
  rw [L.reduction,star_smul,smul_mul_assoc,smul_mul_assoc,mul_smul_comm,
    smul_smul,ph_unit,one_smul,Turn.read]

end Contact

/-- A proper-time record. Infinitely many contacts may accumulate
before the final reading. Only upper boundedness is required. -/
structure Ticks where
  stamp : ℕ → ℝ
  mono : Monotone stamp
  stop : ℝ
  before : ∀ i, stamp i ≤ stop

namespace Ticks

def length (T : Ticks) := T.stop - T.stamp 0

theorem nn (T : Ticks) : 0 ≤ T.length := sub_nonneg.mpr (T.before 0)

/-- The same estimate covers a single driven edge or a parallel row. -/
theorem resolution (T : Ticks) (f : ℕ → Auto A) {c : ℝ} (hc : 0 ≤ c)
    (h : ∀ n x, dist (f (n+1) x) (f n x) ≤ c * (T.stamp (n+1) - T.stamp n) * ‖x‖) :
    tuned f := by
  have drift (m n : ℕ) (hm : m ≤ n) (x : A) :
      dist (f m x) (f n x) ≤ c * (T.stamp n-T.stamp m) * ‖x‖ := by
    induction n,hm using Nat.le_induction with
    | base => simp
    | succ n _ ih =>
      refine (dist_triangle _ (f n x) _).trans ?_
      rw [dist_comm (f n x) (f (n+1) x)]
      exact (add_le_add ih (h n x)).trans_eq (by ring)
  have two (m n : ℕ) (x : A) :
      dist (f m x) (f n x) ≤ dist (c*T.stamp m) (c*T.stamp n) * ‖x‖ := by
    rcases le_total m n with p|p
    · rw [dist_comm (c*T.stamp m),Real.dist_eq,abs_of_nonneg
        (sub_nonneg.mpr (mul_le_mul_of_nonneg_left (T.mono p) hc)),← mul_sub]
      exact drift _ _ p _
    · rw [dist_comm (f m x),Real.dist_eq,abs_of_nonneg
        (sub_nonneg.mpr (mul_le_mul_of_nonneg_left (T.mono p) hc)),← mul_sub]
      exact drift _ _ p _
  have a : Tendsto T.stamp atTop (𝓝 (⨆ n, T.stamp n)) :=
    tendsto_atTop_ciSup T.mono ⟨T.stop,by rintro _ ⟨i,rfl⟩; exact T.before _⟩
  intro ε he
  obtain ⟨N,hN⟩ := Metric.cauchySeq_iff.mp ((a.const_mul c).cauchySeq) ε he
  exact ⟨N,fun m hm n hn x => (two m n x).trans
    (mul_le_mul_of_nonneg_right (hN m hm n hn).le (norm_nonneg _))⟩

end Ticks

def steps (m : ℕ) := List.range m

theorem next_step (m : ℕ) : steps (m+1) = steps m ++ [m] := List.range_succ

theorem elapsed (D : Drive ℕ A) (T : Ticks)
    (h : ∀ i, D.duration i = T.stamp (i+1) - T.stamp i) (m : ℕ) :
    D.elapsed (steps m) = T.stamp m-T.stamp 0 := by
  induction m with
  | zero => simp [steps,Drive.elapsed]
  | succ m ih =>
    rw [next_step,Drive.elapsed,List.map_append,List.sum_append]
    change D.elapsed (steps m) + (D.duration m + 0) = _
    rw [ih,h]
    ring

section
variable [Nontrivial A] [PartialOrder A] [StarOrderedRing A]

theorem row (D : Drive ℕ A) (i n : ℕ) (x : A) :
    dist (D.block i n x) x ≤ n * (2*D.rate) * D.duration i * ‖x‖ := by
  induction n with
  | zero => change dist x x ≤ _; simp
  | succ n ih =>
    refine (dist_triangle _ (D.block i n x) _).trans ?_
    rw [D.extend,(StarAlgEquiv.isometry (D.block i n)).dist_eq]
    have j : dist ((D.bond i n).act x) x ≤ 2*D.rate*D.duration i * ‖x‖ :=
      D.strip.strength _ _ _
    exact (add_le_add j ih).trans_eq (by push_cast; ring)

theorem chronological (D : Drive ℕ A) (T : Ticks)
    (h : ∀ i, D.duration i = T.stamp (i+1) - T.stamp i) : D.resolves steps := by
  intro n
  have r := T.resolution (fun m => D.strip.eval (steps m) n)
    (c := n * (2*D.rate)) (mul_nonneg (by positivity)
      (mul_nonneg (by norm_num) D.rate_ge)) (by
        intro m x
        dsimp only
        rw [next_step,Strip.append,(StarAlgEquiv.isometry (D.strip.eval (steps m) n)).dist_eq,
          Strip.head,Strip.empty,← h]
        exact row _ _ _ _)
  simp only [tuned,Drive.read_forward] at r
  exact r

end

theorem signed_commute {u : ℝ} (L R : Contact A u)
    (h : Commute L.source.B R.source.B) : Commute L.turn.z R.turn.z := by
  simp only [Contact.turn]
  split <;> split
  · exact h
  · exact h.neg_right
  · exact h.neg_left
  · exact h.neg_left.neg_right

theorem local_commute {u : ℝ} (L : Contact A u) {x : A}
    (h : Commute x L.source.B) : Commute x L.turn.z := by
  simp only [Contact.turn]
  split
  · exact h
  · exact h.neg_right

/-- Simultaneous contacts use one proper-time grid. Spatial ordering
is by interface number, not by the order of the measuring scans. -/
structure ArrayLab (A : Type*) [CStarAlgebra A] (u : ℝ) where
  frame : ℕ → ℕ → Contact A u
  time : Ticks
  tick : ∀ i n, (frame i n).h = time.stamp (i+1) - time.stamp i
  same : ∀ i n m, m < n → Commute (frame i n).source.B (frame i m).source.B
  other : ∀ i j n m, m+1 < n → Commute (frame i n).source.B (frame j m).source.B
  localProbes : Dense {x : A | ∃ j, ∀ i n, j ≤ n → Commute x (frame i n).source.B}

namespace ArrayLab

variable {u : ℝ} (D : ArrayLab A u)
def closed : Prop := ∀ i n, (D.frame i n).port = 0

/-- Regular geometry on a compact laboratory slab. This does not
assume uniformity of the controller amplitudes. -/
def regular {Y : Type*} [TopologicalSpace Y] (K : Set Y) (m : Y → ℝ) :=
  IsCompact K ∧ ContinuousOn m K ∧ ∀ i n, (D.frame i n).cell.mass ∈ m '' K

theorem finite_field {Y : Type*} [TopologicalSpace Y] {K : Set Y} {m : Y → ℝ}
    (r : D.regular K m) :
    ∃ W : ℝ, 0 < W ∧ ∀ i n, (D.frame i n).cell.mass ≤ W := by
  obtain ⟨M,h⟩ := r.1.bddAbove_image r.2.1
  exact ⟨max 1 M, zero_lt_one.trans_le (le_max_left ..),
    fun i n => (h (r.2.2 i n)).trans (le_max_right ..)⟩

variable (hu : 0 < u) (port : D.closed) {W : ℝ} (hw : 0 < W)
  (g : ∀ i n, (D.frame i n).cell.mass ≤ W)

def drive : Drive ℕ A where
  bond i n := (D.frame i n).turn
  disjoint i n m h := signed_commute _ _ (D.same i n m h)
  separated i j n m h := signed_commute _ _ (D.other i j n m h)
  dense := D.localProbes.mono (by
    rintro x ⟨j,h⟩
    exact ⟨j,fun i n p => local_commute _ (h i n p)⟩)
  rate := W / u
  rate_ge := (div_pos hw hu).le
  duration i := D.time.stamp (i+1) - D.time.stamp i
  duration_ge i := sub_nonneg.mpr (D.time.mono (Nat.le_succ i))
  amplitude i n := by
    refine ((D.frame i n).advance hu (port i n)).trans ?_
    rw [← D.tick i n]
    exact mul_le_mul_of_nonneg_right (div_le_div_of_nonneg_right (g i n) hu.le)
      (D.frame i n).duration

end ArrayLab

namespace ArrayLab
variable [Nontrivial A] [PartialOrder A] [StarOrderedRing A]
  {u : ℝ} (D : ArrayLab A u) (hu : 0 < u) (port : D.closed)
  {W : ℝ} (hw : 0 < W) (g : ∀ i n, (D.frame i n).cell.mass ≤ W)

def schedule : Schedule ℕ A where
  drive := D.drive hu port hw g
  word := steps
  duration := D.time.length
  elapsed m := by
    rw [elapsed _ D.time (fun _ => rfl)]
    exact sub_le_sub (D.time.before m) le_rfl
  refinement := chronological _ D.time (fun _ => rfl)

theorem pulse (i n : ℕ) (x : A) :
    ((D.drive hu port hw g).bond i n).act x =
      star (D.frame i n).pulse * x * (D.frame i n).pulse := by
  rw [Turn.compute,Contact.read_pulse]
  rfl

theorem outer {j : ℕ} {x : A}
    (h : ∀ i n, j ≤ n → Commute x (D.frame i n).source.B)
    {r : ℝ} (p : 0 < r) (q : r < 1) (k : ℕ) :
    let M := (D.schedule hu port hw g).mesh
    let E := 2*‖x‖ * Real.exp (2*(W/u)*D.time.length/r) * r^k/(1-r)
    dist (M.cut (k+j) x) (M.transport x) ≤ E ∧
    dist ((M.cut (k+j)).symm x) (M.transport.symm x) ≤ E := by
  let L := D.drive hu port hw g
  exact (D.schedule hu port hw g).mesh.tails
    (L.localAt (fun i n h' => local_commute _ (h i n h'))) p q k

include hu port in
theorem compact {Y : Type*} [TopologicalSpace Y] {K : Set Y} {m : Y → ℝ}
    (r : D.regular K m) :
    ∃ s : Schedule ℕ A,
      (∀ i n x, (s.drive.bond i n).act x =
        star (D.frame i n).pulse * x * (D.frame i n).pulse) ∧
      (∀ i n, |(D.frame i n).frequency| ≤ s.drive.rate) ∧
      determines s.mesh.system.pull ∧ s.mesh.system.preserved := by
  obtain ⟨W,a,b⟩ := D.finite_field r
  refine ⟨D.schedule hu port a b,D.pulse hu port a b,?_,
    (D.schedule hu port a b).mesh.history⟩
  intro i n
  exact ((D.frame i n).velocity hu (port i n)).trans (div_le_div_of_nonneg_right (b i n) hu.le)

end ArrayLab

end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.ave_add
#print axioms SymmetryOrder.Controller.ave_mul
#print axioms SymmetryOrder.Controller.sq_add
#print axioms SymmetryOrder.Controller.sq_scaled
#print axioms SymmetryOrder.Controller.mix_scaled
#print axioms SymmetryOrder.Controller.mix_bound
#print axioms SymmetryOrder.Controller.Source.norm_clock
#print axioms SymmetryOrder.Controller.Source.expand
#print axioms SymmetryOrder.Controller.Source.measured
#print axioms SymmetryOrder.Controller.Source.contact
#print axioms SymmetryOrder.Controller.Source.reserve
#print axioms SymmetryOrder.Controller.Source.positive
#print axioms SymmetryOrder.Controller.Source.sq_scalar
#print axioms SymmetryOrder.Controller.Source.tested
#print axioms SymmetryOrder.Controller.Source.eval_basic
#print axioms SymmetryOrder.Controller.Source.sharp
#print axioms SymmetryOrder.Controller.Source.cancellation
#print axioms SymmetryOrder.Controller.Bench.gains
#print axioms SymmetryOrder.Controller.Bench.decode
#print axioms SymmetryOrder.Controller.Bench.first
#print axioms SymmetryOrder.Controller.Bench.second
#print axioms SymmetryOrder.Controller.Bench.covariance
#print axioms SymmetryOrder.Controller.Bench.read_source
#print axioms SymmetryOrder.Controller.Contact.zero_input
#print axioms SymmetryOrder.Controller.Contact.local_bound
#print axioms SymmetryOrder.Controller.Contact.velocity
#print axioms SymmetryOrder.Controller.Contact.advance
#print axioms SymmetryOrder.Controller.Contact.signed
#print axioms SymmetryOrder.Controller.ph_mul
#print axioms SymmetryOrder.Controller.ph_star
#print axioms SymmetryOrder.Controller.ph_unit
#print axioms SymmetryOrder.Controller.branches
#print axioms SymmetryOrder.Controller.Contact.reduction
#print axioms SymmetryOrder.Controller.Contact.read_pulse
#print axioms SymmetryOrder.Controller.Ticks.nn
#print axioms SymmetryOrder.Controller.Ticks.resolution
#print axioms SymmetryOrder.Controller.next_step
#print axioms SymmetryOrder.Controller.elapsed
#print axioms SymmetryOrder.Controller.row
#print axioms SymmetryOrder.Controller.chronological
#print axioms SymmetryOrder.Controller.signed_commute
#print axioms SymmetryOrder.Controller.local_commute
#print axioms SymmetryOrder.Controller.ArrayLab.finite_field
#print axioms SymmetryOrder.Controller.ArrayLab.pulse
#print axioms SymmetryOrder.Controller.ArrayLab.outer
#print axioms SymmetryOrder.Controller.ArrayLab.compact
