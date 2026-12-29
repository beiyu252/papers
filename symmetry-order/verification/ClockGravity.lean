import Reach

/-!
# A quantum device, controller, and clock in a closed Friedmann geometry

The four gravitational channels are actual two-by-two matrices. Virtual
work is set at fixed preparation. No conservation or sign of the
longitudinal spin is put into the source law.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false
variable {A : Type*} [CStarAlgebra A]

namespace Circuit
open Real Pauli Matrix
open scoped Matrix.Norms.L2Operator MatrixOrder

scoped instance two : CStarAlgebra Q where
  toCompleteSpace := FiniteDimensional.complete ℂ Q

/-- The two entries specify the coherent code sectors. -/
def plates (x y : ℝ) : Q := !![(x:ℂ),0;0,(y:ℂ)]

theorem herm (x y : ℝ) : star (plates x y) = plates x y := by
  change (plates x y)ᴴ = _
  ext i j
  fin_cases i <;> fin_cases j <;> simp [plates]

theorem product (x y a b : ℝ) :
    plates x y * plates a b = plates (x*a) (y*b) := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [plates,Matrix.mul_apply,Fin.sum_univ_two]

theorem plus (x y a b : ℝ) :
    plates x y + plates a b = plates (x+a) (y+b) := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [plates]

theorem real (t x y : ℝ) : t • plates x y = plates (t*x) (t*y) := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [plates,Complex.real_smul]

theorem one : plates 1 1 = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [plates]

theorem operator (x y : ℝ) :
    plates x y = op ((x+y)/2) (0,0,(x-y)/2) := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [plates,op] <;> ring

def meter (x y : ℝ) : selfAdjoint Q := ⟨_,herm x y⟩

theorem average (x y : ℝ) {r : Tri} (h : ball r) :
    ave (prepare r h) (meter x y) = (x+y)/2 + (x-y)/2*r.2.2 := by
  change (prepare r h).ev (plates x y) = _
  rw [operator,expectation _ _ ⟨_,_⟩]
  simp [Meter.mean,inner3]

end Circuit

namespace Circuit
open Real Pauli Matrix
open scoped Matrix.Norms.L2Operator MatrixOrder

def pieces (b g : ℝ) : Source Q where
  d := plates (√(b+16*g)) (√(b+g))
  c := plates (-3*√g) (-6*√g)
  k := plates (2*√g) (√g)
  B := plates 1 (-1)
  self := herm _ _
  invol := by rw [product]; norm_num [one]

variable {b g : ℝ} (hb : 0 ≤ b) (hg : 0 < g)

theorem squares (x y : ℝ) :
    sq (plates x y) = meter (x^2) (y^2) := by
  apply Subtype.ext
  change star (plates x y) * plates x y = _
  rw [herm,product,← pow_two,← pow_two]
  rfl

theorem scaled (s x y : ℝ) :
    s • meter x y = meter (s*x) (s*y) := by
  apply Subtype.ext
  exact real _ _ _

theorem sum (x y a b : ℝ) :
    meter x y + meter a b = meter (x+a) (y+b) := by
  apply Subtype.ext
  exact plus _ _ _ _

theorem shared (x y a b : ℝ) :
    mix (plates x y) (plates a b) = meter (2*x*a) (2*y*b) := by
  apply Subtype.ext
  change star (plates x y)*plates a b+star (plates a b)*plates x y = plates _ _
  rw [herm,herm,product,product,plus]
  congr 1 <;> ring

include hb hg

theorem parts :
    (pieces b g).arms 1 =
    (⟨meter (b+16*g) (b+g),meter (9*g) (36*g),
      meter (16*g) (4*g),meter (-12*g) (12*g)⟩ : Arms Q) := by
  have w := Real.sq_sqrt hg.le
  simp only [Source.arms,pieces,product,squares,scaled,shared,Real.sq_sqrt
    (show 0 ≤ b+16*g by positivity),Real.sq_sqrt (show 0 ≤ b+g by positivity)]
  congr 2 <;> ring_nf <;> rw [w]

end Circuit

namespace Circuit
open Real Pauli Matrix
open scoped Matrix.Norms.L2Operator MatrixOrder

variable {b g : ℝ} (hb : 0 ≤ b) (hg : 0 < g)
include hb hg

theorem together :
    ((pieces b g).arms 1).all = meter (b+29*g) (b+53*g) := by
  rw [parts hb hg]
  simp only [Arms.all,Arms.load,one_smul,sum]
  congr 1 <;> ring

omit hb in
theorem same_levels :
    mix (pieces b g).c (pieces b g).k = meter (-12*g) (-12*g) := by
  simp only [pieces,shared]
  have w := Real.sq_sqrt hg.le
  congr 1 <;> ring_nf <;> rw [w]

theorem readings {r : Tri} (h : ball r) :
    (pieces b g).actual (prepare r h) 1 = b+(41-12*r.2.2)*g ∧
    (pieces b g).split (prepare r h) 1 = 12*g := by
  rw [Source.actual,together hb hg,average,Source.measured,same_levels hg,average]
  constructor <;> ring

end Circuit

namespace Circuit
open Real Pauli Matrix
open scoped Matrix.Norms.L2Operator MatrixOrder

variable {r : Tri} (h : ball r) (B : Bench Q)
  {N : Type*} [AddCommGroup N] [Module ℝ N]
  (E : Experiment N) {i : ℝ} (p : 0 < i) (e : i = E.I)
include p e

theorem fluctuations (x y m n : ℝ) :
    B.corr (prepare r h) E i (meter x y) (meter m n) =
      (x-y)/2*((m-n)/2)*(1-r.2.2^2) := by
  rw [B.covariance _ _ p e]
  have z : mix (meter x y : Q) (meter m n : Q) = meter (2*x*m) (2*y*n) :=
    shared x y m n
  rw [z,average,average,average]
  ring

theorem noise {b g : ℝ} (hb : 0 ≤ b) (hg : 0 < g) :
    let D := (pieces b g).arms 1
    let c := B.corr (prepare r h) E i
    let w := g^2*(1-r.2.2^2)
    c D.device D.device = (225/4)*w ∧
    c D.control D.control = (729/4)*w ∧
    c D.clock D.clock = 36*w ∧
    c D.interaction D.interaction = 144*w ∧
    c D.control D.clock = -81*w ∧
    c D.all D.all = 144*w := by
  dsimp only
  rw [together hb hg,parts hb hg]
  simp only [fluctuations h B E p e]
  refine ⟨?_,?_,?_,?_,?_,?_⟩ <;> ring

end Circuit

namespace Circuit
open Real Pauli Matrix
open scoped Matrix.Norms.L2Operator MatrixOrder

open Closed

/-- Both level curves can be determined in static spectroscopy.
The pressure is measured at fixed state, not along a solution. -/
def load (b g : ℝ → ℝ) (a z : ℝ) := b a + (41-12*z)*g a

def pressure (b g : ℝ → ℝ) (a z : ℝ) :=
  -(deriv b a + (41-12*z)*deriv g a)/(3*V*a^2)

theorem virtual {b g : ℝ → ℝ} {a : ℝ} (ha : 0 < a) (u : DifferentiableAt ℝ b a)
    (v : DifferentiableAt ℝ g a) (z : ℝ) :
    HasDerivAt (fun t => load b g t z) (-pressure b g a z * (3*V*a^2)) a := by
  have w := vol
  convert u.hasDerivAt.add (v.hasDerivAt.const_mul (41-12*z)) using 1
  rw [pressure,neg_div,neg_neg,div_mul_cancel₀ _ (by positivity)]

def field (g : ℝ → ℝ) (a : ℝ) : Tri := (0,0,-12*g a)

structure Cosmos (b g : ℝ → ℝ) (J : Set ℝ) where
  a : ℝ → ℝ
  v : ℝ → ℝ
  r : ℝ → Tri
  port : ℝ → Tri
  op : IsOpen J
  interval : IsPreconnected J
  size : ∀ t ∈ J, 0 < a t
  levels : ∀ t ∈ J, 0 ≤ b (a t) ∧ 0 < g (a t)
  kin : ∀ t ∈ J, HasDerivAt a (v t) t
  spin : ∀ t ∈ J, HasDerivAt r (turn (field g (a t)) (r t) + port t) t
  isolated : Flow.closed J port
  entry : ∃ s ∈ J, ball (r s)
  normal : ∀ t ∈ J,
    3*(1+(v t)^2)/(a t)^2 = load b g (a t) (r t).2.2/(V*(a t)^3)

namespace Cosmos
variable {J : Set ℝ} {b g : ℝ → ℝ} (P : Cosmos b g J) {s t : ℝ}

theorem torque (ht : t ∈ J) :
    HasDerivAt P.r (turn (field g (P.a t)) (P.r t)) t := by
  simpa only [P.isolated _ ht,add_zero] using P.spin t ht

theorem norm (hs : s ∈ J) (ht : t ∈ J) : norm2 (P.r s) = norm2 (P.r t) :=
  Flow.steady P.op P.interval (fun _ h => isometric (P.torque h)) hs ht

theorem legal (ht : t ∈ J) : ball (P.r t) := by
  obtain ⟨i,hi,p⟩ := P.entry
  rw [ball,← P.norm hi ht]
  exact p

theorem latitude (hs : s ∈ J) (ht : t ∈ J) : (P.r s).2.2 = (P.r t).2.2 := by
  apply Flow.steady (x := fun m => (P.r m).2.2) P.op P.interval _ hs ht
  intro n hn
  simpa [turn,wedge,field] using sndD (sndD (P.torque hn))

end Cosmos
end Circuit

namespace Circuit
open Real Pauli Matrix
open scoped Matrix.Norms.L2Operator MatrixOrder
open Closed Intrinsic
namespace Cosmos
variable {J : Set ℝ} {b g : ℝ → ℝ} (P : Cosmos b g J) {s t G k : ℝ}

def pair (t : ℝ) (ht : t ∈ J) := Reaction.contrast (P.r t) (P.legal ht)

def measured (t : ℝ) (ht : t ∈ J) (B : Bench Q) (d c l z x w : ℝ) :=
  let T := ((pieces (b (P.a t)) (g (P.a t))).arms 1).load d c l z
  let p := prepare (P.r t) (P.legal ht)
  Joint.S p (B.channel T) (P.pair t ht) x w + Joint.O p (B.channel T) (P.pair t ht) x w

theorem reading (ht : t ∈ J) (B : Bench Q) (d c l z x w : ℝ) :
    P.measured t ht B d c l z x w = (P.pair t ht).I :=
  (Joint.formulas _ _ _ _ _).2.2

theorem invariant (hs : s ∈ J) (ht : t ∈ J) :
    (P.pair s hs).I = (P.pair t ht).I := by
  rw [pair,pair,mixed,mixed]
  have a := P.norm hs ht
  rw [sq_components,sq_components,P.latitude hs ht] at a
  linarith

theorem law (hs : s ∈ J) (ht : t ∈ J) (B H : Bench Q)
    (d c l z x w d' c' l' z' x' w' : ℝ) :
    P.measured s hs B d c l z x w = P.measured t ht H d' c' l' z' x' w' := by
  rw [P.reading,P.reading,P.invariant hs ht]

/-- A signed material readout from the device arm alone. -/
def estimate (B : Bench Q) (i : ℝ) (t : ℝ) (ht : t ∈ J) : ℝ :=
  let b₀ := b (P.a t)
  let l := g (P.a t)
  let p := prepare (P.r t) (P.legal ht)
  let D := ((pieces b₀ l).arms 1).device
  (2*(B.mean p (P.pair t ht) i D - b₀) - 17*l)/(15*l)

theorem signed (hs : s ∈ J) (ht : t ∈ J) (B : Bench Q)
    {i : ℝ} (hi : 0 < i) (e : i = (P.pair s hs).I) :
    P.estimate B i t ht = (P.r t).2.2 := by
  obtain ⟨u,v⟩ := P.levels t ht
  rw [estimate]
  rw [B.first _ _ hi (e.trans (P.invariant hs ht)),parts u v]
  dsimp only
  rw [average]
  field_simp
  ring

end Cosmos
end Circuit

namespace Circuit
open Real Pauli Matrix
open scoped Matrix.Norms.L2Operator MatrixOrder
open Closed Intrinsic
namespace Cosmos
variable {J : Set ℝ} {b g : ℝ → ℝ} (P : Cosmos b g J) {s t G k : ℝ}

def readingTotal (G k : ℝ) := Homogeneous.total G k V 1 P.a P.v

theorem balance (ht : t ∈ J) :
    3*V*P.a t*(1+(P.v t)^2) = load b g (P.a t) (P.r t).2.2 := by
  have a := P.size _ ht
  have e := P.normal _ ht
  have w := vol
  field_simp at e
  linarith

theorem match_source (ht : t ∈ J) :
    (pieces (b (P.a t)) (g (P.a t))).actual (prepare (P.r t) (P.legal ht)) 1 =
      3*V*P.a t*(1+(P.v t)^2) ∧
    (pieces (b (P.a t)) (g (P.a t))).split (prepare (P.r t) (P.legal ht)) 1 =
      12*g (P.a t) := by
  rw [P.balance ht]
  exact readings (P.levels _ ht).1 (P.levels _ ht).2 (P.legal ht)

variable (unit : 8*π*G = 1) (hk : 0 ≤ k)
include unit hk

theorem region (ht : t ∈ J) :
    P.readingTotal G k t = 3*V*P.a t*(1+(P.v t)^2) := by
  rw [readingTotal,Homogeneous.identity hk (P.size _ ht),
    unit,div_one,abs_of_pos (by positivity)]

theorem forecast (hs : s ∈ J) (ht : t ∈ J) (B : Bench Q)
    {i : ℝ} (hi : 0 < i) (e : i = (P.pair s hs).I) :
    P.readingTotal G k t = load b g (P.a t) (P.estimate B i s hs) := by
  rw [P.region unit hk ht,P.balance ht,P.signed hs hs B hi e,P.latitude hs ht]

theorem transfer (hs : s ∈ J) (ht : t ∈ J) :
    P.readingTotal G k t =
      b (P.a t) + (P.readingTotal G k s-b (P.a s)) * g (P.a t)/g (P.a s) := by
  have a := (P.levels _ hs).2
  rw [P.region unit hk ht,P.region unit hk hs,P.balance ht,P.balance hs,
    P.latitude hs ht,load,load]
  field_simp
  ring

theorem rigid (hs : s ∈ J) (ht : t ∈ J) (e : P.a s = P.a t) :
    P.readingTotal G k s = P.readingTotal G k t := by
  rw [P.region unit hk ht,P.region unit hk hs,P.balance ht,P.balance hs,P.latitude hs ht,e]

theorem work (ht : t ∈ J) (u : DifferentiableAt ℝ b (P.a t))
    (v : DifferentiableAt ℝ g (P.a t)) :
    HasDerivAt (P.readingTotal G k)
      (-pressure b g (P.a t) (P.r t).2.2 * (3*V*(P.a t)^2*P.v t)) t := by
  have e := (virtual (P.size _ ht) u v (P.r t).2.2).comp t (P.kin _ ht)
  rw [mul_assoc] at e
  apply e.congr_of_eventuallyEq
  filter_upwards [P.op.mem_nhds ht] with y hy
  rw [Function.comp_apply,P.region unit hk hy,P.balance hy,P.latitude ht hy]

end Cosmos
end Circuit

namespace Circuit
open Real Pauli Matrix
open scoped Matrix.Norms.L2Operator MatrixOrder

/-- The separately wired levels coincide with the two active eigenvalues.
Here that fact follows from the three matrices, without fitting the splitting. -/
theorem trial {b g : ℝ} (hb : 0 ≤ b) (hg : 0 < g) (m : ℝ) :
    (pieces b g).wired 1 m =
      meter (b+(37-12*m+4*m^2)*g) (b+(40-12*m+m^2)*g) := by
  have w := Real.sq_sqrt hg.le
  simp only [Source.wired,pieces,real,plus,squares,scaled,sum,
    Real.sq_sqrt (show 0 ≤ b+16*g by positivity),Real.sq_sqrt (show 0 ≤ b+g by positivity)]
  congr 1 <;> ring_nf <;> rw [w] <;> ring

theorem calibration {b g : ℝ} (hb : 0 ≤ b) (hg : 0 < g) :
    (pieces b g).wired 1 1 = meter (b+29*g) (b+29*g) ∧
    (pieces b g).wired 1 (-1) = meter (b+53*g) (b+53*g) := by
  rw [trial hb hg,trial hb hg]
  norm_num

end Circuit

namespace Circuit
open Real Pauli Matrix
open scoped Matrix.Norms.L2Operator MatrixOrder
open Closed Intrinsic
namespace Cosmos
variable {J : Set ℝ} {b g : ℝ → ℝ} (P : Cosmos b g J) {s t G k : ℝ}

/-- Frequencies are bounded by local geometry, with the clock included. -/
theorem speed (ht : t ∈ J) :
    12*g (P.a t) ≤ 3*V*P.a t*(1+(P.v t)^2) := by
  let s := pieces (b (P.a t)) (g (P.a t))
  let ω := prepare (P.r t) (P.legal ht)
  have h := s.reserve ω 1 (by norm_num)
  have e := (le_add_of_nonneg_left (ω.positive s.d)).trans h
  have a : 0 < g (P.a t) := (P.levels t ht).2
  change (1:ℝ) * |(pieces _ _).split (prepare _ _) 1| ≤
    (pieces _ _).actual (prepare _ _) 1 at e
  rw [(P.match_source ht).2,(P.match_source ht).1,one_mul,abs_of_pos (by positivity)] at e
  exact e

/-- Use the stored sum at s to decode a signed polarization at t,
and then the total at y. No equality of radii, pressure condition,
choice of time origin or energy conservation is required. -/
theorem experiment {y : ℝ} (hs : s ∈ J) (ht : t ∈ J) (hy : y ∈ J)
    (B L : Bench Q) (d c l z x w : ℝ) (signal : 0 < (P.pair s hs).I)
    (unit : 8*π*G = 1) (hk : 0 ≤ k) :
    let i := P.measured s hs B d c l z x w
    let q := P.estimate L i t ht
    let Z := load b g (P.a y) q
    0 < i ∧ q = (P.r t).2.2 ∧ Z = P.readingTotal G k y ∧
    Z = (pieces (b (P.a y)) (g (P.a y))).actual (prepare (P.r y) (P.legal hy)) 1 ∧
    0 < Z ∧ (P.a t = P.a y → Z = P.readingTotal G k t) := by
  intro i q Z
  have e : i = (P.pair s hs).I := P.reading hs B _ _ _ _ _ _
  have a : 0 < i := e.symm ▸ signal
  have t' := e.trans (P.invariant hs ht)
  have h : Z = P.readingTotal G k y := (P.forecast unit hk ht hy L a t').symm
  have p : 12*g (P.a y) ≤ Z := (P.speed hy).trans_eq ((P.region unit hk hy).symm.trans h.symm)
  exact ⟨a,P.signed hs ht L a e,h,
    ((h.trans (P.region unit hk hy)).trans (P.match_source hy).1.symm),
    (mul_pos (by norm_num) (P.levels y hy).2).trans_le p,
    fun m => h.trans (P.rigid unit hk ht hy m).symm⟩

end Cosmos
end Circuit

end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Circuit.herm
#print axioms SymmetryOrder.Controller.Circuit.product
#print axioms SymmetryOrder.Controller.Circuit.plus
#print axioms SymmetryOrder.Controller.Circuit.real
#print axioms SymmetryOrder.Controller.Circuit.one
#print axioms SymmetryOrder.Controller.Circuit.operator
#print axioms SymmetryOrder.Controller.Circuit.average
#print axioms SymmetryOrder.Controller.Circuit.squares
#print axioms SymmetryOrder.Controller.Circuit.scaled
#print axioms SymmetryOrder.Controller.Circuit.sum
#print axioms SymmetryOrder.Controller.Circuit.shared
#print axioms SymmetryOrder.Controller.Circuit.parts
#print axioms SymmetryOrder.Controller.Circuit.together
#print axioms SymmetryOrder.Controller.Circuit.same_levels
#print axioms SymmetryOrder.Controller.Circuit.readings
#print axioms SymmetryOrder.Controller.Circuit.fluctuations
#print axioms SymmetryOrder.Controller.Circuit.noise
#print axioms SymmetryOrder.Controller.Circuit.virtual
#print axioms SymmetryOrder.Controller.Circuit.Cosmos.torque
#print axioms SymmetryOrder.Controller.Circuit.Cosmos.norm
#print axioms SymmetryOrder.Controller.Circuit.Cosmos.legal
#print axioms SymmetryOrder.Controller.Circuit.Cosmos.latitude
#print axioms SymmetryOrder.Controller.Circuit.Cosmos.reading
#print axioms SymmetryOrder.Controller.Circuit.Cosmos.invariant
#print axioms SymmetryOrder.Controller.Circuit.Cosmos.law
#print axioms SymmetryOrder.Controller.Circuit.Cosmos.signed
#print axioms SymmetryOrder.Controller.Circuit.Cosmos.balance
#print axioms SymmetryOrder.Controller.Circuit.Cosmos.match_source
#print axioms SymmetryOrder.Controller.Circuit.Cosmos.region
#print axioms SymmetryOrder.Controller.Circuit.Cosmos.forecast
#print axioms SymmetryOrder.Controller.Circuit.Cosmos.transfer
#print axioms SymmetryOrder.Controller.Circuit.Cosmos.rigid
#print axioms SymmetryOrder.Controller.Circuit.Cosmos.work
#print axioms SymmetryOrder.Controller.Circuit.trial
#print axioms SymmetryOrder.Controller.Circuit.calibration
#print axioms SymmetryOrder.Controller.Circuit.Cosmos.speed
#print axioms SymmetryOrder.Controller.Circuit.Cosmos.experiment
