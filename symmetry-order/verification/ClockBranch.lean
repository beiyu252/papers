import QuantumRecord

/-!
# A closed universe with a working apparatus and a branching geometry

The same autonomous response produces a stationary radius, a receding
solution, and its incoming analogue. All satisfy the temporal and spatial
equations, including the point of rest. Both record states and the clock
are part of the comparison.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false
variable {A : Type*} [CStarAlgebra A]

namespace Fork
open Real Closed


def gain (a : ℝ) := V*a/20

def base (a : ℝ) :=
  V*a*(19/20+3*((a-1)*√(a-1)))

theorem gainD (a : ℝ) : HasDerivAt gain (V/20) a := by
  simpa [gain] using ((hasDerivAt_id' a).const_mul V).div_const 20

theorem onset (s : ℝ) :
    HasDerivAt (fun a : ℝ => a*√a) (3*s^2/2) (s^4) := by
  by_cases e : s = 0
  · subst s
    norm_num
    rw [hasDerivAt_iff_tendsto_slope_zero]
    have w : Tendsto Real.sqrt (𝓝[≠] 0) (𝓝 0) :=
      by simpa using ((Real.continuous_sqrt.continuousAt (x := 0)).continuousWithinAt
        (s := ({0}ᶜ : Set ℝ))).tendsto
    apply w.congr'
    filter_upwards [self_mem_nhdsWithin] with a ha
    have v : a ≠ 0 := ha
    simp [inv_mul_cancel_left₀ v]
  have y : √(s^4) = s^2 := by
    rw [show s^4=(s^2)^2 by ring,Real.sqrt_sq (sq_nonneg _)]
  have d := hasDerivAt_id' (s^4)
  convert d.mul (d.sqrt (pow_ne_zero 4 e)) using 1
  rw [y]
  field_simp
  ring

theorem baseD (s : ℝ) :
    HasDerivAt base (V*(19/20+3*s^6)+V*(1+s^4)*(9*s^2/2)) (1+s^4) := by
  have e : √(s^4) = s^2 := by
    rw [show s^4=(s^2)^2 by ring,Real.sqrt_sq (sq_nonneg _)]
  have d := hasDerivAt_id' (1+s^4)
  have f := d.sub_const 1
  have k : HasDerivAt (fun a : ℝ => a*√a) (3*s^2/2) ((1+s^4)-1) := by
    rw [add_sub_cancel_left]
    exact onset s
  convert (d.const_mul V).mul (((k.comp (1+s^4) (h := fun a : ℝ => a-1) f).const_mul 3).const_add (19/20)) using 1
  simp only [Function.comp_apply,add_sub_cancel_left,e]
  ring

end Fork

namespace Fork
open Real Closed


theorem smooth_join (n : ℕ) (x : ℝ) :
    HasDerivAt (fun t : ℝ => (max t 0)^(n+2)) (((n:ℝ)+2)*(max x 0)^(n+1)) x := by
  rcases lt_trichotomy x 0 with h|h|h
  · rw [max_eq_right h.le,zero_pow (by omega),mul_zero]
    apply (hasDerivAt_const _ (0:ℝ)).congr_of_eventuallyEq
    filter_upwards [gt_mem_nhds h] with v hv
    rw [max_eq_right hv.le,zero_pow (by omega)]
  · subst x
    rw [max_self,zero_pow (by omega),mul_zero,hasDerivAt_iff_tendsto_slope_zero]
    have u : ContinuousAt (fun t : ℝ => (max t 0)^(n+1)) 0 := by fun_prop
    have v : Tendsto (fun t : ℝ => (max t 0)^(n+1)) (𝓝[≠] 0) (𝓝 0) := by
      simpa using (u.continuousWithinAt (s := ({0}ᶜ : Set ℝ))).tendsto
    apply v.congr'
    filter_upwards [self_mem_nhdsWithin] with y hy
    have z : y ≠ 0 := hy
    simp only [zero_add,max_self,zero_pow (by omega : n+2 ≠ 0),sub_zero,smul_eq_mul]
    rcases lt_or_gt_of_ne z with l|l
    · simp [max_eq_right l.le]
    rw [max_eq_left l.le,pow_succ _ (n+1)]
    field_simp
  · rw [max_eq_left h.le]
    have t : HasDerivAt (fun t : ℝ => t^(n+2)) (((n:ℝ)+2)*x^(n+1)) x := by
      simpa using (hasDerivAt_id' x).pow (n+2)
    apply t.congr_of_eventuallyEq
    filter_upwards [lt_mem_nhds h] with v hv
    rw [max_eq_left hv.le]

structure Direction where
  d : ℝ
  allowed : d = 0 ∨ d^2 = 1

def still : Direction := ⟨0,Or.inl rfl⟩
def out : Direction := ⟨1,Or.inr (by norm_num)⟩
def back : Direction := ⟨-1,Or.inr (by norm_num)⟩

namespace Direction
variable (D : Direction)
def q (t : ℝ) := max (D.d*t/4) 0
def a (t : ℝ) := 1+(D.q t)^4
def v (t : ℝ) := D.d*(D.q t)^3
def acc (t : ℝ) := 3*(D.q t)^2/4

theorem sign (t : ℝ) : 0 ≤ D.q t := le_max_right _ _

theorem size (t : ℝ) : 0 < D.a t := by unfold a; positivity

theorem square (t : ℝ) (m : ℕ) (p : m ≠ 0) :
    D.d^2*(D.q t)^m = (D.q t)^m := by
  rcases D.allowed with e|e
  · simp [q,e,zero_pow p]
  rw [e,one_mul]

theorem jet (t : ℝ) (n : ℕ) :
    HasDerivAt (fun w => (D.q w)^(n+2))
      (((n:ℝ)+2)*(D.q t)^(n+1)*(D.d/4)) t := by
  have f : HasDerivAt (fun w => D.d*w/4) (D.d/4) t := by
    simpa using ((hasDerivAt_id' t).const_mul D.d).div_const 4
  exact (smooth_join n _).comp t f

end Direction
end Fork

namespace Fork
open Real Closed

namespace Direction
variable (D : Direction)

theorem motion (t : ℝ) : HasDerivAt D.a (D.v t) t := by
  convert (D.jet t 2).const_add 1 using 1
  norm_num [v]
  ring

theorem acceleration (t : ℝ) : HasDerivAt D.v (D.acc t) t := by
  convert (D.jet t 1).const_mul D.d using 1
  norm_num [acc]
  linear_combination -(3/4)*D.square t 2 (by decide)

theorem speed (t : ℝ) : D.v t^2 = D.q t^6 := by
  rw [v,mul_pow,← pow_mul,D.square _ _ (by decide)]

theorem onset (t : ℝ) : √(D.a t-1) = D.q t^2 := by
  rw [a,add_sub_cancel_left,show D.q t^4=(D.q t^2)^2 by ring,Real.sqrt_sq (sq_nonneg _)]

theorem calibrated (t : ℝ) : 0 < base (D.a t) ∧ 0 < gain (D.a t) := by
  have w := vol
  have g := D.size t
  rw [base,gain,onset]
  have x : 0 ≤ D.a t-1 := sub_nonneg.mpr (le_add_of_nonneg_right (by positivity))
  constructor <;> positivity

theorem energy (t : ℝ) :
    Circuit.load base gain (D.a t) 0 = 3*V*D.a t*(1+D.v t^2) := by
  rw [Circuit.load,base,gain,onset,D.speed,a]
  ring

theorem pressure (t : ℝ) :
    Circuit.pressure base gain (D.a t) 0 =
      -(1+D.v t^2+2*D.a t*D.acc t)/(D.a t)^2 := by
  have w := vol
  have n := D.size t
  rw [Circuit.pressure,(gainD _).deriv,D.speed]
  have b : deriv base (D.a t) = _ := (baseD (D.q t)).deriv
  rw [b]
  field_simp
  rw [acc,a]
  ring

end Direction
end Fork

namespace Fork
open Real Closed

namespace Direction
variable (D : Direction)

def rho (t : ℝ) := Circuit.load base gain (D.a t) 0 / (V*D.a t^3)
def stress (t : ℝ) := Circuit.pressure base gain (D.a t) 0

theorem normal (t : ℝ) : D.rho t = 3*(1+D.v t^2)/(D.a t)^2 := by
  have w := vol
  have n := D.size t
  rw [rho,energy]
  field_simp

/-- Includes the stationary branch and the point where both derivatives vanish. -/
theorem tensor (t : ℝ) :
    Closed.atJet (D.a t) (D.v t) (D.acc t) =
      Directional.Berger.diagonal (D.rho t) (D.stress t) (D.stress t) := by
  rw [stress,D.normal,D.pressure,Spectrum.tensor_value (D.size t)]

theorem margin (t : ℝ) :
    D.a t^2*(D.rho t+D.stress t) =
      1+(D.q t^2-1)^2*(D.q t^2+2)/2 := by
  have w := D.size t
  rw [D.normal,stress,D.pressure,D.speed]
  field_simp
  rw [acc,a]
  ring

theorem dominant (t : ℝ) : D.stress t < 0 ∧ |D.stress t| < D.rho t := by
  have w := D.size t
  have n : 0 ≤ D.acc t := by rw [acc];positivity
  have u : D.stress t < 0 := by
    rw [stress,D.pressure]
    exact div_neg_of_neg_of_pos (neg_lt_zero.mpr (by positivity)) (by positivity)
  have p : 0 < D.a t^2*(D.rho t+D.stress t) := by rw [D.margin]; positivity
  have r := pos_of_mul_pos_right p (sq_nonneg _)
  exact ⟨u,by rw [abs_of_neg u];linarith⟩

end Direction
end Fork

namespace Fork
open Real Closed

namespace Direction
variable (D : Direction)

def integral (n : ℕ) (t : ℝ) := 4*D.d*(D.q t)^(n+2)/((n:ℝ)+2)

theorem integrate (n : ℕ) (t : ℝ) :
    HasDerivAt (D.integral n) ((D.q t)^(n+1)) t := by
  convert ((D.jet t n).const_mul (4*D.d)).div_const ((n:ℝ)+2) using 1
  field_simp
  rw [mul_comm]
  exact (D.square t (n+1) (by omega)).symm

def action (c t : ℝ) :=
  V*((19+c)/20*(t+D.integral 3 t) + 3*(D.integral 5 t + D.integral 9 t))

theorem response (c t : ℝ) :
    HasDerivAt (D.action c) (base (D.a t)+c*gain (D.a t)) t := by
  convert ((((hasDerivAt_id' t).add (D.integrate 3 t)).const_mul ((19+c)/20)).add
    (((D.integrate 5 t).add (D.integrate 9 t)).const_mul 3)).const_mul V using 1
  rw [base,gain,D.onset,a]
  norm_num
  ring

/-- The clock reads an accumulated internal relative phase. -/
def clock (t : ℝ) := D.action 53 t - D.action 29 t

theorem pace (t : ℝ) :
    HasDerivAt D.clock (24 * gain (D.a t)) t := by
  convert (D.response 53 t).sub (D.response 29 t) using 1
  ring

theorem advances : StrictMono D.clock := by
  apply strictMono_of_deriv_pos
  intro t
  rw [(D.pace t).deriv]
  exact mul_pos (by norm_num) (D.calibrated t).2

def rot (c t : ℝ) := Complex.exp ((-(D.action c t):ℝ) * Complex.I)

theorem modulus (c t : ℝ) : ‖D.rot c t‖ = 1 :=
  Complex.norm_exp_ofReal_mul_I _

theorem phase (c t : ℝ) : HasDerivAt (D.rot c)
    ((-Complex.I) * (base (D.a t)+c*gain (D.a t):ℝ) * D.rot c t) t := by
  convert (((D.response c t).neg.ofReal_comp).mul_const Complex.I).cexp using 1
  unfold rot
  simp only [Pi.neg_apply]
  push_cast
  ring

end Direction
end Fork

namespace Fork
open Real Closed

open Intrinsic.Exchange Tag
open scoped InnerProductSpace ComplexConjugate

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]

namespace Direction

variable (D : Direction) (L : Plate E) (u : Ray E)

def packet (t : ℝ) :=
  (D.rot 29 t) • (L.P u) + (D.rot 53 t) • ((u:E)-L.P u)

theorem component (t : ℝ) :
    L.P (D.packet L u t) = (D.rot 29 t) • L.P u := by
  rw [packet,map_add,map_smul,map_smul,map_sub,L.twice,sub_self,smul_zero,add_zero]

theorem normalization (t : ℝ) :
    ‖D.packet L u t‖ = 1 := by
  have e := norm_add_sq_eq_norm_sq_add_norm_sq_of_inner_eq_zero
    (L.P u) ((u:E)-L.P u) (𝕜 := ℂ) (L.orthogonal _ _)
  rw [add_sub_cancel,u.property] at e
  have h : ⟪D.rot 29 t • L.P u,D.rot 53 t • ((u:E)-L.P u)⟫_ℂ = 0 := by
    rw [inner_smul_left,inner_smul_right,L.orthogonal,mul_zero,mul_zero]
  have a := norm_add_sq_eq_norm_sq_add_norm_sq_of_inner_eq_zero _ _ h
  rw [norm_smul,norm_smul,D.modulus,D.modulus,one_mul,one_mul,← e,← pow_two] at a
  change ‖D.packet L u t‖^2 = _ at a
  nlinarith [norm_nonneg (D.packet L u t)]

def state (t : ℝ) : Ray E := ⟨D.packet L u t,D.normalization L u t⟩

theorem live (t : ℝ) : L.weight (D.state L u t) = L.weight u := by
  change ‖L.P (D.packet L u t)‖^2 = _
  rw [component,norm_smul,modulus,one_mul]
  rfl

theorem flagged {v : Ray E} (h : L.marked u v) (t : ℝ) :
    L.marked (D.state L u t) (D.state L v t) := by
  simp only [Plate.marked,state,component]
  constructor
  · rw [h.1]
  rw [packet,packet,add_sub_cancel_left,add_sub_cancel_left,inner_smul_left,inner_smul_right,
    h.2,mul_zero,mul_zero]

end Direction
end Fork

namespace Fork
open Real Closed

open Intrinsic.Exchange Tag
open scoped InnerProductSpace ComplexConjugate

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]

structure Preparation (E : Type*) [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    [CompleteSpace E] where
  L : Plate E
  u : Ray E
  v : Ray E
  tag : L.marked u v
  equal : L.weight u = 1/2

namespace Direction
variable (D : Direction) (L : Plate E) (u : Ray E)

theorem step (t : ℝ) :
    HasDerivAt (D.packet L u)
      ((-Complex.I) • L.level (base (D.a t)+29*gain (D.a t))
        (base (D.a t)+53*gain (D.a t)) (D.packet L u t)) t := by
  convert ((D.phase 29 t).smul_const (L.P u)).add
    ((D.phase 53 t).smul_const ((u:E)-L.P u)) using 1
  rw [L.acts,D.component,packet]
  push_cast
  module

def run : Run (L.generator (fun t => base (D.a t)+29*gain (D.a t))
    (fun t => base (D.a t)+53*gain (D.a t))) univ where
  path := D.state L u
  port _ := 0
  member _ _ := trivial
  step t _ := by rw [add_zero];exact D.step L u t

variable (P : Preparation E)

def lab : Lab E univ where
  L := P.L
  b t := base (D.a t)
  g t := gain (D.a t)
  base t _ := (D.calibrated t).1.le
  scale t _ := (D.calibrated t).2
  op := isOpen_univ
  interval := isPreconnected_univ
  X := D.run P.L P.u
  Y := D.run P.L P.v
  first _ _ := rfl
  second _ _ := rfl
  init := ⟨0,trivial,D.flagged P.L P.u P.tag 0⟩

theorem population (t : ℝ) :
    (D.lab P).L.weight ((D.lab P).X.path t) = 1/2 :=
  (D.live P.L P.u t).trans P.equal

theorem signal (t : ℝ) :
    ((D.lab P).read t trivial).lab.I = 3/8 := by
  let R := D.lab P
  change (observe (ray (R.X.path t)) (ray (R.Y.path t))).I = _
  rw [R.L.read _ _ (R.marked (t := t) trivial),D.population]
  norm_num

theorem load (t : ℝ) :
    ((D.lab P).read t trivial).source = Circuit.load base gain (D.a t) 0 := by
  rw [Reading.prediction,D.signal]
  have g : √(1-2*(3/8)) = 1/2 := by
    convert Real.sqrt_sq (by norm_num : (0:ℝ) ≤ 1/2) using 2
    norm_num
  rw [g]
  change base (D.a t) + _ * gain (D.a t) = _
  rw [Circuit.load]
  ring

def world : Sphere E univ where
  lab := D.lab P
  a := D.a
  v := D.v
  b := base
  g := gain
  size _ _ := D.size _
  speed _ _ := D.motion _
  levels _ _ := ⟨rfl,rfl⟩
  normal t _ := by rw [D.load];exact (D.normal t).symm

end Direction
end Fork

namespace Fork
open Real Closed

open Intrinsic.Exchange Tag
open scoped InnerProductSpace ComplexConjugate

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]

namespace Three

abbrev H := EuclideanSpace ℂ (Fin 3)
def e (i : Fin 3) : H := EuclideanSpace.single i 1
theorem size (i : Fin 3) : ‖e i‖ = 1 := by simp [e]
theorem orth {i j : Fin 3} (h : i ≠ j) : ⟪e i,e j⟫_ℂ = 0 := by
  simp [e,EuclideanSpace.inner_single_left,EuclideanSpace.single_apply,h]

def head : Ray H := ⟨e 0,size 0⟩

def plate : Plate H where
  P := rank head
  adj := Intrinsic.Exchange.hermitian _
  proj := by
    apply ContinuousLinearMap.ext
    intro z
    rw [ContinuousLinearMap.mul_apply,Intrinsic.Exchange.image,Intrinsic.Exchange.image,
      inner_smul_right,Intrinsic.Exchange.value,mul_one]

def vector {p : ℝ} (a : 0 ≤ p) (b : p ≤ 1) {i : Fin 3} (h : 0 ≠ i) : Ray H :=
  ⟨(√p:ℂ) • e 0 + (√(1-p):ℂ) • e i, by
    have t : ⟪(√p:ℂ) • e 0, (√(1-p):ℂ) • e i⟫_ℂ = 0 := by
      rw [inner_smul_left,inner_smul_right,orth h,mul_zero,mul_zero]
    have q := norm_add_sq_eq_norm_sq_add_norm_sq_of_inner_eq_zero _ _ t
    rw [norm_smul,norm_smul,Complex.norm_real,Complex.norm_real,size,size,mul_one,mul_one,
      Real.norm_eq_abs,Real.norm_eq_abs,abs_of_nonneg (sqrt_nonneg _),
      abs_of_nonneg (sqrt_nonneg _),← pow_two (√p),← pow_two (√(1-p)),
      Real.sq_sqrt a,Real.sq_sqrt (sub_nonneg.mpr b)] at q
    nlinarith [norm_nonneg ((√p:ℂ) • e 0 + (√(1-p):ℂ) • e i)]⟩

variable {p : ℝ} (a : 0 ≤ p) (b : p ≤ 1)

theorem project {i : Fin 3} (h : 0 ≠ i) :
    plate.P (vector a b h) = (√p:ℂ) • e 0 := by
  have t : ⟪e 0,e 0⟫_ℂ = 1 := Intrinsic.Exchange.value head
  change rank head _ = _
  rw [Intrinsic.Exchange.image]
  simp only [head,vector,inner_add_right,inner_smul_right,t,orth h,mul_one,mul_zero,add_zero]

theorem weight {i : Fin 3} (h : 0 ≠ i) :
    plate.weight (vector a b h) = p := by
  rw [Plate.weight,project,norm_smul,Complex.norm_real,size,mul_one,Real.norm_eq_abs,
    sq_abs,Real.sq_sqrt a]

theorem mark : plate.marked (vector a b (show 0 ≠ (1:Fin 3) by decide))
    (vector a b (show 0 ≠ (2:Fin 3) by decide)) := by
  rw [Plate.marked,project,project]
  refine ⟨rfl,?_⟩
  simp only [vector,add_sub_cancel_left,inner_smul_left,inner_smul_right,
    orth (show (1:Fin 3) ≠ 2 by decide),mul_zero]

def initial : Preparation H :=
  ⟨plate,_,_,mark (p := 1/2) (by norm_num) (by norm_num),weight _ _ _⟩

end Three
end Fork

namespace Fork
open Real Closed

open Intrinsic.Exchange Tag
open scoped InnerProductSpace ComplexConjugate

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]

/-- State comparison includes the metric jet, controller, source and
pressure, both preparations, and even the two unwrapped phases. -/
structure Snapshot (E : Type*) [NormedAddCommGroup E]
    [InnerProductSpace ℂ E] [CompleteSpace E] where
  radius : ℝ
  speed : ℝ
  acceleration : ℝ
  density : ℝ
  stress : ℝ
  apparatus : Source (Op E)
  x : Ray E
  y : Ray E
  action₁ : ℝ
  action₂ : ℝ
  clock : ℝ

namespace Direction
variable (D : Direction) (P : Preparation E)

def now (t : ℝ) : Snapshot E :=
  ⟨D.a t,D.v t,D.acc t,D.rho t,D.stress t,
    P.L.circuit (base (D.a t)) (gain (D.a t)),
    D.state P.L P.u t,D.state P.L P.v t,D.action 29 t,D.action 53 t,D.clock t⟩

theorem dwell {t : ℝ} (h : D.d*t ≤ 0) : D.now P t = still.now P t := by
  have q : D.q t = 0 := max_eq_right (div_nonpos_of_nonpos_of_nonneg h (by norm_num))
  have r : still.q t = 0 := by simp [Direction.q,still]
  have a : D.a t = still.a t := by rw [Direction.a,Direction.a,q,r]
  have f (c : ℝ) : D.action c t = still.action c t := by
    simp [action,integral,q,r]
  have e (x : Ray E) : D.state P.L x t = still.state P.L x t := by
    apply Subtype.ext
    change D.packet P.L x t = still.packet P.L x t
    simp only [packet,rot,f]
  have s : D.v t = still.v t := by simp [v,q,r]
  have d : D.acc t = still.acc t := by rw [acc,acc,q,r]
  simp only [now,rho,stress,clock,a,s,d,f,e]

theorem departed {t : ℝ} (h : 0 < D.d*t) :
    1 < D.a t ∧ D.now P t ≠ still.now P t := by
  have p : 0 < D.q t := lt_of_lt_of_le (div_pos h (by norm_num)) (le_max_left ..)
  have u : 1 < D.a t := lt_add_of_pos_right 1 (pow_pos p 4)
  refine ⟨u,fun e => ?_⟩
  have f : D.a t = still.a t := congrArg Snapshot.radius e
  rw [f] at u
  simp [a,q,still] at u

end Direction
end Fork

namespace Fork
open Real Closed

open Intrinsic.Exchange Tag
open scoped InnerProductSpace ComplexConjugate

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]

theorem split (P : Preparation E) :
    EqOn (out.now P) (still.now P) (Iic 0) ∧
    ∀ t > 0, out.now P t ≠ still.now P t := by
  constructor
  · intro t h
    exact out.dwell P (by simpa only [out,one_mul] using (show t ≤ 0 from h))
  · intro t h
    exact (out.departed P (by simpa only [out,one_mul] using h)).2

theorem merge (P : Preparation E) :
    EqOn (back.now P) (still.now P) (Ici 0) ∧
    ∀ t < 0, back.now P t ≠ still.now P t := by
  constructor
  · intro t h
    exact back.dwell P (by simp only [back,neg_one_mul];exact neg_nonpos.mpr h)
  · intro t h
    exact (back.departed P (by simp only [back,neg_one_mul];exact neg_pos.mpr h)).2

/-- Even all future observations of the state need not identify a past. -/
theorem no_history (P : Preparation E) :
    ¬ ∀ A B : Direction, EqOn (A.now P) (B.now P) (Ici 0) →
      EqOn (A.now P) (B.now P) (Iic 0) := by
  intro e
  exact (merge P).2 (-1) (by norm_num) (e back still (merge P).1 (by norm_num : (-1:ℝ) ∈ Iic 0))

/-- A score may depend on the entire past, in any manner. Zero
on identical pasts and a positive response to different present states
are incompatible with conservation for this family. -/
theorem obstruction (P : Preparation E) (I : Direction → Direction → ℝ → ℝ)
    (causal : ∀ A B t, EqOn (A.now P) (B.now P) (Iic t) → I A B t = 0)
    (faithful : ∀ A B t, A.now P t ≠ B.now P t → 0 < I A B t) :
    ¬ ∀ A B s t, I A B s = I A B t := by
  intro h
  have e := faithful out still 4 ((split P).2 4 (by norm_num))
  rw [← h out still 0 4,causal out still _ (split P).1] at e
  exact lt_irrefl _ e

theorem concrete :
    ¬ ∀ A B : Direction, EqOn (A.now Three.initial) (B.now Three.initial) (Ici 0) →
      EqOn (A.now Three.initial) (B.now Three.initial) (Iic 0) :=
  no_history Three.initial

end Fork

namespace Fork
open Real Closed

open Intrinsic.Exchange Tag
open scoped InnerProductSpace ComplexConjugate

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]

namespace Direction
variable (D : Direction) (P : Preparation E)

theorem arm_variance (t x y : ℝ) :
    let ω := ray ((D.lab P).X.path t)
    let X := P.L.level x y
    ω.ev (X*X) - ω.ev X ^ 2 = ((x-y)/2)^2 := by
  dsimp only
  have k : P.L.weight ((D.lab P).X.path t) = 1/2 := D.population P t
  rw [P.L.product,P.L.mean,P.L.mean,k]
  ring

def moving (t : ℝ) (x : selfAdjoint (Op E)) :=
  let ω := ray ((D.lab P).X.path t)
  0 < ω.ev ((x:Op E) * x) - ω.ev x ^ 2

theorem active (t : ℝ) :
    let r := ((D.lab P).read t trivial).rig.arms 1
    D.moving P t r.device ∧ D.moving P t r.control ∧
      D.moving P t r.clock ∧ D.moving P t r.interaction := by
  intro r
  have a := D.calibrated t
  have z (x y : ℝ) (p : x ≠ y) : D.moving P t (P.L.meter x y) := by
    have v := D.arm_variance P t x y
    exact (sq_pos_of_ne_zero (div_ne_zero (sub_ne_zero.mpr p) (by norm_num))).trans_eq v.symm
  change let k := (P.L.circuit (base (D.a t)) (gain (D.a t))).arms 1
         D.moving P t k.device ∧ D.moving P t k.control ∧
           D.moving P t k.clock ∧ D.moving P t k.interaction
  rw [P.L.parts a.1.le a.2]
  exact ⟨z _ _ (by linarith [a.2]),z _ _ (by linarith [a.2]),
    z _ _ (by linarith [a.2]),z _ _ (by linarith [a.2])⟩

theorem signed (t : ℝ) : (D.world P).signed t trivial = 0 := by
  rw [Sphere.polarization]
  change 2*(D.lab P).L.weight ((D.lab P).X.path t)-1 = 0
  rw [D.population]
  norm_num

theorem match_field (t : ℝ) :
    let U := D.world P
    let R := U.lab.read t trivial
    Closed.atJet (U.a t) (U.v t) (D.acc t) = Directional.Berger.diagonal
      (R.source/(V*U.a t^3))
      (Circuit.pressure U.b U.g (U.a t) (U.signed t trivial))
      (Circuit.pressure U.b U.g (U.a t) (U.signed t trivial)) := by
  dsimp only
  rw [D.signed]
  change Closed.atJet (D.a t) (D.v t) (D.acc t) = Directional.Berger.diagonal
    (((D.lab P).read t trivial).source/(V*D.a t^3)) (D.stress t) (D.stress t)
  rw [D.load]
  exact D.tensor t

end Direction
end Fork

namespace Fork
open Real Closed

open Intrinsic.Exchange Tag
open scoped InnerProductSpace ComplexConjugate

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]

namespace Direction
variable (D : Direction) (P : Preparation E)

variable {G k : ℝ} (unit : 8*π*G = 1) (hk : 0 ≤ k)
include unit hk

theorem mass (t : ℝ) :
    (D.world P).energy G k t = 3*V*D.a t*(1+D.v t^2) := by
  rw [(D.world P).calibrate (t := t) unit hk trivial]
  exact (D.load P t).trans (D.energy t)

theorem rate (t : ℝ) :
    HasDerivAt ((D.world P).energy G k)
      (-D.stress t * (3*V*D.a t^2*D.v t)) t := by
  have e := (D.world P).work (s := t) (t := t) unit hk trivial trivial
    (baseD (D.q t)).differentiableAt (gainD _).differentiableAt
  rw [D.signed] at e
  exact e

theorem run_cost (t : ℝ) :
    let U := D.world P
    let L := U.lab
    ((L.read t trivial).source = U.energy G k t) ∧
    0 < U.energy G k t ∧
    0 < deriv D.clock t ∧ deriv D.clock t ≤ 2 * U.energy G k t ∧
    ((L.read t trivial).lab.I = 3/8) ∧
    |D.stress t| < D.rho t := by
  intro U L
  have r := U.calibrate (t := t) unit hk trivial
  rw [(D.pace t).deriv]
  refine ⟨r.symm,U.positive unit hk trivial,mul_pos (by norm_num) (D.calibrated t).2,
    ?_,D.signal P t,(D.dominant _).2⟩
  have h : 12*gain (D.a t) ≤ U.energy G k t :=
    (L.read t trivial).intensity.trans_eq r.symm
  linarith

theorem changes :
    (out.world P).energy G k 4 = 4 * (still.world P).energy G k 4 ∧
    (back.world P).energy G k (-4) = 4 * (still.world P).energy G k (-4) := by
  rw [out.mass P unit hk,still.mass P unit hk,back.mass P unit hk,still.mass P unit hk]
  norm_num [a,v,q,still,out,back]
  ring

end Direction
end Fork

namespace Fork
open Real Closed


/-- The missing regularity is localized. The full virtual force
fails every finite Lipschitz test at radius one. -/
def force (a : ℝ) := -Circuit.pressure base gain a 0 * (3*V*a^2)

theorem virtual_force (s : ℝ) :
    force (1+s^4) = 3*V*(1+s^6) + (9/2)*V*(1+s^4)*s^2 := by
  have w := vol
  rw [force,Circuit.pressure,(baseD s).deriv,(gainD _).deriv,
    neg_div,neg_neg,div_mul_cancel₀ _ (by positivity)]
  ring

theorem rough (K : ℝ) {δ : ℝ} (p : 0 < δ) :
    ∃ a, 1 < a ∧ a < 1+δ ∧ K*(a-1) < force a - force 1 := by
  have w := vol
  have e : ∀ᶠ s : ℝ in 𝓝[>] 0, s^4 < δ := by
    have h : ContinuousAt (fun s : ℝ => s^4) 0 := by fun_prop
    exact (h.continuousWithinAt.tendsto.eventually
      (gt_mem_nhds (show (0:ℝ)^4 < δ by simpa)))
  have d : ∀ᶠ s : ℝ in 𝓝[>] 0, K*s^2 < V := by
    have h : ContinuousAt (fun s : ℝ => K*s^2) 0 := by fun_prop
    exact (h.continuousWithinAt.tendsto.eventually
      (gt_mem_nhds (show K*(0:ℝ)^2 < V by simpa)))
  have z : ∀ᶠ s : ℝ in 𝓝[>] 0, 0 < s := self_mem_nhdsWithin
  obtain ⟨s,t,b,c⟩ := (z.and (e.and d)).exists
  refine ⟨1+s^4,lt_add_of_pos_right _ (by positivity),by linarith,?_⟩
  have k := virtual_force 0
  norm_num at k
  rw [virtual_force,k]
  have j := mul_lt_mul_of_pos_right c (sq_pos_of_pos t)
  have f : 0 < V*s^6 := by positivity
  nlinarith [show 0 < V*s^2 by positivity]

end Fork

namespace Tag.Sphere
open Intrinsic.Exchange
open scoped InnerProductSpace ComplexConjugate

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]
  {J : Set ℝ} (U W : Sphere E J) {s t : ℝ}

def phase (t : ℝ) := (U.a t,U.v t)

def response (z a : ℝ) := Circuit.pressure U.b U.g a z

/-- The remaining spatial Einstein equation in proper time. -/
def spatial := ∀ t, ∀ ht : t ∈ J, ∃ d, HasDerivAt U.v d t ∧
  -(1+U.v t^2+2*U.a t*d)/(U.a t)^2 = U.response (U.signed t ht) (U.a t)

def drift (z : ℝ) (x : ℝ × ℝ) :=
  (x.2,-(1+x.2^2+x.1^2*U.response z x.1)/(2*x.1))

theorem regular {z : ℝ} {x : ℝ × ℝ} (p : 0 < x.1)
    (h : ContDiffAt ℝ 1 (U.response z) x.1) :
    ContDiffAt ℝ 1 (U.drift z) x := by
  have e : ContDiffAt ℝ 1 (fun r : ℝ × ℝ => U.response z r.1) x :=
    h.comp x contDiffAt_fst
  unfold drift
  exact contDiffAt_snd.prodMk (((contDiffAt_const.add (contDiffAt_snd.pow 2)).add
    ((contDiffAt_fst.pow 2).mul e)).neg.div (contDiffAt_const.mul contDiffAt_fst)
    (mul_ne_zero (by norm_num) p.ne'))

theorem reduce (g : U.spatial) (hs : s ∈ J) :
    Flow.motion J (U.drift (U.signed s hs)) U.phase 0 := by
  intro t ht
  obtain ⟨d,k,e⟩ := g t ht
  have a := U.size _ ht
  have f : U.signed s hs = U.signed t ht := by
    rw [signed,signed,U.lab.gain hs ht]
  have l : -(1+U.v t^2+U.a t^2*U.response (U.signed t ht) (U.a t))/(2*U.a t) = d := by
    rw [← e]
    field_simp
    ring
  rw [f,Pi.zero_apply,add_zero]
  change HasDerivAt U.phase (U.v t, -(1+U.v t^2+U.a t^2*
    U.response (U.signed t ht) (U.a t))/(2*U.a t)) t
  rw [l]
  exact (U.speed _ ht).prodMk k

theorem geometry (m : U.spatial) (n : W.spatial) (hs : s ∈ J)
    (p : U.phase s = W.phase s) (e : U.signed s hs = W.signed s hs)
    (r : U.b = W.b) (l : U.g = W.g)
    (h : ∀ t ∈ J, ContDiffAt ℝ 1 (U.response (U.signed s hs)) (U.a t)) :
    EqOn U.phase W.phase J := by
  have b := W.reduce n hs
  have a : W.drift (W.signed s hs) = U.drift (U.signed s hs) := by
    funext x
    simp only [drift,response,r,l,e]
  rw [a] at b
  exact Flow.isolated (fun t ht => U.regular (U.size _ ht) (h _ ht))
    U.lab.op U.lab.interval (U.reduce m hs) b (fun _ _ => rfl) (fun _ _ => rfl) hs p

end Tag.Sphere

namespace Tag.Sphere
open Intrinsic.Exchange
open scoped InnerProductSpace ComplexConjugate

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]
  {J : Set ℝ} (U W : Sphere E J) {s t : ℝ}

def engine (t : ℝ) : Op E := U.lab.L.level
  (U.lab.b t + 29 * U.lab.g t) (U.lab.b t + 53 * U.lab.g t)

/-- Common trajectories of spacetime imply common internal generators.
They are not assumed identical before the gravitational uniqueness step. -/
theorem drive (m : EqOn U.phase W.phase J)
    (r : U.b = W.b) (l : U.g = W.g) (z : U.lab.L = W.lab.L) :
    EqOn U.engine W.engine J := by
  intro t ht
  have e : U.a t = W.a t := congrArg Prod.fst (m ht)
  rw [engine,engine,(U.levels _ ht).1,(W.levels _ ht).1,(U.levels _ ht).2,
    (W.levels _ ht).2,z,r,l,e]

def force : Driver E := U.lab.L.generator
  (fun t => U.lab.b t+29*U.lab.g t) (fun t => U.lab.b t+53*U.lab.g t)

def align (h : EqOn U.engine W.engine J) (Y : Run W.force J) : Run U.force J where
  path := Y.path
  port := Y.port
  member _ _ := trivial
  step t ht := by
    change HasDerivAt (fun s => (Y.path s:E))
      ((-Complex.I) • U.engine t (Y.path t) + Y.port t) t
    rw [h ht]
    exact Y.step t ht

theorem records {X : Run U.force J} {Y : Run W.force J}
    (h : EqOn U.engine W.engine J) (p : Flow.closed J X.port) (q : Flow.closed J Y.port)
    (hs : s ∈ J) (k : X.path s = Y.path s) :
    EqOn X.path Y.path J :=
  X.history (U.align W h Y) U.lab.op U.lab.interval p q hs k

theorem history (m : U.spatial) (n : W.spatial) (hs : s ∈ J)
    (p : U.phase s = W.phase s)
    (x : U.lab.X.path s = W.lab.X.path s) (y : U.lab.Y.path s = W.lab.Y.path s)
    (r : U.b = W.b) (l : U.g = W.g) (z : U.lab.L = W.lab.L)
    (h : ∀ t ∈ J, ContDiffAt ℝ 1 (U.response (U.signed s hs)) (U.a t)) :
    EqOn U.phase W.phase J ∧ EqOn U.engine W.engine J ∧
      EqOn U.lab.X.path W.lab.X.path J ∧ EqOn U.lab.Y.path W.lab.Y.path J := by
  have e : U.signed s hs = W.signed s hs := by
    simp only [signed,Lab.read,Reading.lab,x,y]
  have k := U.geometry W m n hs p e r l h
  have a := U.drive W k r l z
  exact ⟨k,a,U.records W (X := U.lab.X) (Y := W.lab.X) a U.lab.first W.lab.first hs x,
    U.records W (X := U.lab.Y) (Y := W.lab.Y) a U.lab.second W.lab.second hs y⟩

end Tag.Sphere

namespace Tag.Sphere
open Intrinsic.Exchange
open scoped InnerProductSpace ComplexConjugate

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]
  {J : Set ℝ} (U W : Sphere E J) {s t : ℝ}

theorem same_time (e : EqOn U.phase W.phase J)
    (r : U.b = W.b) (l : U.g = W.g) (a c : ℝ) {f h : ℝ → ℝ}
    (x : ∀ t ∈ J, HasDerivAt f (a*U.lab.b t+c*U.lab.g t) t)
    (y : ∀ t ∈ J, HasDerivAt h (a*W.lab.b t+c*W.lab.g t) t)
    (hs : s ∈ J) (p : f s = h s) :
    EqOn f h J := by
  have d : ∀ t ∈ J, HasDerivAt (fun u => f u - h u) 0 t := by
    intro u hu
    have n := (x _ hu).sub (y _ hu)
    have k : U.a u = W.a u := congrArg Prod.fst (e hu)
    rwa [(U.levels _ hu).1,(U.levels _ hu).2,(W.levels _ hu).1,(W.levels _ hu).2,
      r,l,k,sub_self] at n
  intro t ht
  have m := Flow.steady U.lab.op U.lab.interval d ht hs
  rw [p,sub_self] at m
  exact sub_eq_zero.mp m

theorem operator_cap (L : Plate E) {a b : ℝ} (p : 0 ≤ a) (q : a ≤ b) :
    ‖L.level a b‖ ≤ b := by
  apply ContinuousLinearMap.opNorm_le_bound _ (p.trans q)
  intro x
  have f : L.level a b x = (a:ℂ) • L.P x + (b:ℂ) • (x-L.P x) := by
    rw [L.acts,Complex.ofReal_sub]
    module
  have u : ⟪(a:ℂ) • L.P x,(b:ℂ) • (x-L.P x)⟫_ℂ = 0 := by
    rw [inner_smul_left,inner_smul_right,L.orthogonal,mul_zero,mul_zero]
  have e := norm_add_sq_eq_norm_sq_add_norm_sq_of_inner_eq_zero _ _ u
  have t := norm_add_sq_eq_norm_sq_add_norm_sq_of_inner_eq_zero _ _ (L.orthogonal x x)
  rw [add_sub_cancel] at t
  rw [norm_smul,norm_smul,Complex.norm_real,Complex.norm_real,Real.norm_eq_abs,Real.norm_eq_abs,
    abs_of_nonneg p,abs_of_nonneg (p.trans q),← f] at e
  have i : a * ‖L.P x‖ ≤ b * ‖L.P x‖ := mul_le_mul_of_nonneg_right q (norm_nonneg _)
  have h := mul_self_le_mul_self (by positivity) i
  have v : ‖L.level a b x‖*‖L.level a b x‖ ≤ b*‖x‖*(b*‖x‖) := by
    rw [e]
    apply (add_le_add h le_rfl).trans_eq
    linear_combination -(b^2)*t
  have z := p.trans q
  nlinarith [mul_nonneg z (norm_nonneg x)]

end Tag.Sphere

namespace Tag.Sphere
open Intrinsic.Exchange
open scoped InnerProductSpace ComplexConjugate

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]
  {J : Set ℝ} (U W : Sphere E J) {s t : ℝ}

open Closed

theorem lower (ht : t ∈ J) :
    U.lab.b t + 29 * U.lab.g t ≤ (U.lab.read t ht).source := by
  let R := U.lab.read t ht
  have u := (R.L.bounds R.x).2
  change R.b + 29 * R.g ≤ R.source
  rw [Reading.source,Reading.rig,R.L.source R.base R.scale,R.L.mean]
  nlinarith [mul_le_mul_of_nonneg_right u R.scale.le]

/-- A bound on the full generator, not just on a state-dependent
expectation. It follows from the measured gap, the spectral multiplicity
rule for the record and the normal Einstein equation. -/
theorem strength (ht : t ∈ J) :
    ‖U.engine t‖ ≤ 53/29 * (3*V*U.a t*(1+U.v t^2)) := by
  have a := U.size _ ht
  have w := vol
  have n := U.normal t ht
  have v := U.lab.base t ht
  have z := U.lab.scale t ht
  have r : (U.lab.read t ht).source = 3*V*U.a t*(1+U.v t^2) := by
    field_simp at n
    linarith
  rw [← r]
  apply (operator_cap U.lab.L (show 0 ≤ U.lab.b t+29*U.lab.g t by positivity)
    (show U.lab.b t+29*U.lab.g t ≤ U.lab.b t+53*U.lab.g t by linarith)).trans
  linarith [U.lower ht]

theorem compact (p : U.spatial) {K : Set ℝ} (k : IsCompact K) (sub : K ⊆ J) :
    ∃ c : ℝ, ∀ t ∈ K, ‖U.engine t‖ ≤ c := by
  have a : ContinuousOn U.a K := fun t ht =>
    (U.speed t (sub ht)).continuousAt.continuousWithinAt
  have v : ContinuousOn U.v K := by
    intro t ht
    obtain ⟨_,d,_⟩ := p t (sub ht)
    exact d.continuousAt.continuousWithinAt
  have h : ContinuousOn (fun t => 53/29 * (3*V*U.a t*(1+U.v t^2))) K := by fun_prop
  obtain ⟨c,hc⟩ := (k.image_of_continuousOn h).bddAbove
  exact ⟨c,fun t ht => (U.strength (sub ht)).trans (hc ⟨t,ht,rfl⟩)⟩

end Tag.Sphere

namespace Fork
open Real Closed

open Intrinsic.Exchange Tag
open scoped InnerProductSpace ComplexConjugate

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]

namespace Direction
variable (D : Direction) (P : Preparation E)

theorem spatial : (D.world P).spatial := by
  intro t h
  refine ⟨D.acc t,D.acceleration t,?_⟩
  rw [D.signed]
  exact (D.pressure t).symm

theorem bounded {K : Set ℝ} (h : IsCompact K) :
    ∃ c : ℝ, ∀ t ∈ K, ‖(D.world P).engine t‖ ≤ c :=
  (D.world P).compact (D.spatial P) h (subset_univ _)

end Direction

theorem obstruction_at_rest :
    ¬ ContDiffAt ℝ 1 (fun a => Circuit.pressure base gain a 0) 1 := by
  intro h
  let P := Three.initial
  let A := still.world P
  let B := back.world P
  have z : A.phase 0 = B.phase 0 := by
    change (still.a 0,still.v 0) = (back.a 0,back.v 0)
    simp [Direction.a,Direction.v,Direction.q]
  have g : ∀ t ∈ (univ : Set ℝ), ContDiffAt ℝ 1 (A.response (A.signed 0 trivial)) (A.a t) := by
    intro t _
    unfold A
    rw [still.signed]
    change ContDiffAt ℝ 1 (fun a => Circuit.pressure base gain a 0) (still.a t)
    simpa [Direction.a,Direction.q,still] using h
  have e : A.signed 0 trivial = B.signed 0 trivial :=
    (still.signed P _).trans (back.signed _ _).symm
  have k := A.geometry B (still.spatial P) (back.spatial P) trivial z e rfl rfl g
  have a : still.a (-4) = back.a (-4) :=
    congrArg Prod.fst (k (show (-4:ℝ) ∈ univ from trivial))
  norm_num [still,back,Direction.a,Direction.q] at a

end Fork

namespace Fork
open Real Closed

open Intrinsic.Exchange Tag
open scoped InnerProductSpace ComplexConjugate

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]

/-- A smooth response agrees on the stationary solution, but makes
different predictions off it. No stiffness is fitted to the history proof. -/
def linear (a : ℝ) := V*a*(19/20)

theorem stationary (t : ℝ) : still.a t = 1 ∧ still.v t = 0 ∧ still.acc t = 0 := by
  simp [Direction.a,Direction.v,Direction.acc,Direction.q,still]

theorem linearD (a : ℝ) : HasDerivAt linear (V*(19/20)) a := by
  simpa [linear] using ((hasDerivAt_id' a).const_mul V).mul_const (19/20)

def fixed (P : Preparation E) : Sphere E univ where
  lab := still.lab P
  a := still.a
  v := still.v
  b := linear
  g := gain
  size _ _ := still.size _
  speed _ _ := still.motion _
  levels t _ := by
    change base (still.a t) = linear (still.a t) ∧ gain (still.a t) = gain (still.a t)
    rw [(stationary t).1]
    simp [base,linear]
  normal := (still.world P).normal

theorem smooth {x z : ℝ} (p : 0 < x) :
    ContDiffAt ℝ 1 (fun a => Circuit.pressure linear gain a z) x := by
  simp only [Circuit.pressure,fun t => (linearD t).deriv,fun t => (gainD t).deriv]
  have w := vol
  exact contDiffAt_const.div (contDiffAt_const.mul (contDiffAt_id.pow 2))
    (by change 3*V*x^2 ≠ 0; positivity)

theorem fixed_spatial (P : Preparation E) : (fixed P).spatial := by
  intro t ht
  refine ⟨still.acc t,still.acceleration t,?_⟩
  have e : (fixed P).signed t ht = 0 := still.signed P t
  rw [e]
  change -(1+(still.v t)^2+2*still.a t*still.acc t)/(still.a t)^2 =
    Circuit.pressure linear gain (still.a t) 0
  obtain ⟨a,v,k⟩ := stationary t
  rw [a,v,k,Circuit.pressure,(linearD _).deriv,(gainD _).deriv]
  have w := vol
  field_simp
  ring

end Fork

namespace Fork
open Real Closed

open Intrinsic.Exchange Tag
open scoped InnerProductSpace ComplexConjugate

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]

/-- Non-vacuous positive comparison with the branching model. -/
theorem rigid (P : Preparation E) (W : Sphere E univ) (w : W.spatial)
    (r : W.b = linear) (l : W.g = gain) (z : W.lab.L = P.L)
    (s : ℝ) (p : W.phase s = (fixed P).phase s)
    (x : W.lab.X.path s = (fixed P).lab.X.path s) (y : W.lab.Y.path s = (fixed P).lab.Y.path s)
    {G k : ℝ} (unit : 8*π*G = 1) (hk : 0 ≤ k) :
    EqOn (fixed P).phase W.phase univ ∧ EqOn (fixed P).engine W.engine univ ∧
    EqOn (fixed P).lab.X.path W.lab.X.path univ ∧ EqOn (fixed P).lab.Y.path W.lab.Y.path univ ∧
    ∀ t, W.energy G k t = 3*V ∧ W.energy G k s = W.energy G k t := by
  have f := (fixed P).history W (fixed_spatial P) w (s := s) trivial p.symm x.symm y.symm
    r.symm l.symm z.symm (fun _ _ => smooth (still.size _))
  obtain ⟨a,b,c,d⟩ := f
  refine ⟨a,b,c,d,fun t => ?_⟩
  have e (t : ℝ) : W.a t = 1 ∧ W.v t = 0 := by
    have u : (still.a t,still.v t) = (W.a t,W.v t) := a trivial
    rw [(stationary t).1,(stationary t).2.1,Prod.mk.injEq] at u
    exact ⟨u.1.symm,u.2.symm⟩
  refine ⟨?_, W.rigid unit hk trivial trivial ((e s).1.trans (e t).1.symm)⟩
  rw [Sphere.energy,Intrinsic.Homogeneous.identity hk (W.size t trivial),unit,(e t).1,(e t).2]
  norm_num

end Fork

end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Fork.gainD
#print axioms SymmetryOrder.Controller.Fork.onset
#print axioms SymmetryOrder.Controller.Fork.baseD
#print axioms SymmetryOrder.Controller.Fork.smooth_join
#print axioms SymmetryOrder.Controller.Fork.Direction.sign
#print axioms SymmetryOrder.Controller.Fork.Direction.size
#print axioms SymmetryOrder.Controller.Fork.Direction.square
#print axioms SymmetryOrder.Controller.Fork.Direction.jet
#print axioms SymmetryOrder.Controller.Fork.Direction.motion
#print axioms SymmetryOrder.Controller.Fork.Direction.acceleration
#print axioms SymmetryOrder.Controller.Fork.Direction.speed
#print axioms SymmetryOrder.Controller.Fork.Direction.onset
#print axioms SymmetryOrder.Controller.Fork.Direction.calibrated
#print axioms SymmetryOrder.Controller.Fork.Direction.energy
#print axioms SymmetryOrder.Controller.Fork.Direction.pressure
#print axioms SymmetryOrder.Controller.Fork.Direction.normal
#print axioms SymmetryOrder.Controller.Fork.Direction.tensor
#print axioms SymmetryOrder.Controller.Fork.Direction.margin
#print axioms SymmetryOrder.Controller.Fork.Direction.dominant
#print axioms SymmetryOrder.Controller.Fork.Direction.integrate
#print axioms SymmetryOrder.Controller.Fork.Direction.response
#print axioms SymmetryOrder.Controller.Fork.Direction.pace
#print axioms SymmetryOrder.Controller.Fork.Direction.advances
#print axioms SymmetryOrder.Controller.Fork.Direction.modulus
#print axioms SymmetryOrder.Controller.Fork.Direction.phase
#print axioms SymmetryOrder.Controller.Fork.Direction.component
#print axioms SymmetryOrder.Controller.Fork.Direction.normalization
#print axioms SymmetryOrder.Controller.Fork.Direction.live
#print axioms SymmetryOrder.Controller.Fork.Direction.flagged
#print axioms SymmetryOrder.Controller.Fork.Direction.step
#print axioms SymmetryOrder.Controller.Fork.Direction.population
#print axioms SymmetryOrder.Controller.Fork.Direction.signal
#print axioms SymmetryOrder.Controller.Fork.Direction.load
#print axioms SymmetryOrder.Controller.Fork.Three.size
#print axioms SymmetryOrder.Controller.Fork.Three.orth
#print axioms SymmetryOrder.Controller.Fork.Three.project
#print axioms SymmetryOrder.Controller.Fork.Three.weight
#print axioms SymmetryOrder.Controller.Fork.Three.mark
#print axioms SymmetryOrder.Controller.Fork.Direction.dwell
#print axioms SymmetryOrder.Controller.Fork.Direction.departed
#print axioms SymmetryOrder.Controller.Fork.split
#print axioms SymmetryOrder.Controller.Fork.merge
#print axioms SymmetryOrder.Controller.Fork.no_history
#print axioms SymmetryOrder.Controller.Fork.obstruction
#print axioms SymmetryOrder.Controller.Fork.concrete
#print axioms SymmetryOrder.Controller.Fork.Direction.arm_variance
#print axioms SymmetryOrder.Controller.Fork.Direction.active
#print axioms SymmetryOrder.Controller.Fork.Direction.signed
#print axioms SymmetryOrder.Controller.Fork.Direction.match_field
#print axioms SymmetryOrder.Controller.Fork.Direction.mass
#print axioms SymmetryOrder.Controller.Fork.Direction.rate
#print axioms SymmetryOrder.Controller.Fork.Direction.run_cost
#print axioms SymmetryOrder.Controller.Fork.Direction.changes
#print axioms SymmetryOrder.Controller.Fork.virtual_force
#print axioms SymmetryOrder.Controller.Fork.rough
#print axioms SymmetryOrder.Controller.Tag.Sphere.regular
#print axioms SymmetryOrder.Controller.Tag.Sphere.reduce
#print axioms SymmetryOrder.Controller.Tag.Sphere.geometry
#print axioms SymmetryOrder.Controller.Tag.Sphere.drive
#print axioms SymmetryOrder.Controller.Tag.Sphere.records
#print axioms SymmetryOrder.Controller.Tag.Sphere.history
#print axioms SymmetryOrder.Controller.Tag.Sphere.same_time
#print axioms SymmetryOrder.Controller.Tag.Sphere.operator_cap
#print axioms SymmetryOrder.Controller.Tag.Sphere.lower
#print axioms SymmetryOrder.Controller.Tag.Sphere.strength
#print axioms SymmetryOrder.Controller.Tag.Sphere.compact
#print axioms SymmetryOrder.Controller.Fork.Direction.spatial
#print axioms SymmetryOrder.Controller.Fork.Direction.bounded
#print axioms SymmetryOrder.Controller.Fork.obstruction_at_rest
#print axioms SymmetryOrder.Controller.Fork.stationary
#print axioms SymmetryOrder.Controller.Fork.linearD
#print axioms SymmetryOrder.Controller.Fork.smooth
#print axioms SymmetryOrder.Controller.Fork.fixed_spatial
#print axioms SymmetryOrder.Controller.Fork.rigid
