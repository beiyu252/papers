import BlindClock

/-!
# Predicting the gravitational reading through a clock network

The network need not act on the entire space of bounded operators.
A representation of its observable algebra suffices. We compute
the exact error of the available scores on the two prepared vectors,
then propagate this error to the marked source and the geometric
energy. No forecast or recoverability hypothesis enters the net.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false
variable {A : Type*} [CStarAlgebra A]

namespace Network

namespace Resolution
variable {V W : Type*} [AddCommGroup V] [Module ℝ V]
    [AddCommGroup W] [Module ℝ W] {P : Experiment V} {Q : Experiment W}

theorem critical {d c : ℝ} (hc : 0 ≤ c) (h : ∀ t : ℝ, t*d ≤ t^2*c) : d = 0 := by
  have p : 0 < c+1 := by linarith
  have v := h (d/(c+1))
  field_simp at v
  nlinarith [sq_nonneg d]

/-- Exact quadratic loss around an attained optimum. The restricted
problem below need not attain its supremum. -/
theorem pythagoras (a : Polar P) {x : V} (e : P.trial.gain x = P.trial.total)
    (y : V) : P.trial.total - P.trial.gain y = P.trial.cost (y-x) := by
  have test (z : V) : 2*P.trial.signal z - 2*P.trial.cross x z = 0 := by
    apply critical (P.positive z)
    intro t
    have g := a x z 1 t
    rw [one_smul,one_mul] at g
    have m := P.trial.universal (x+t • z)
    rw [← e,Trial.gain,Trial.gain,P.trial.sum,P.quadratic,g,map_add,P.linear] at m
    linarith
  have h := P.trial.residual_gain x (y-x)
  rw [add_sub_cancel,Trial.residual,e] at h
  linarith [test (y-x)]

theorem best (a : Polar P) {x : V} (e : P.trial.gain x = P.trial.total)
    (s : Slice P Q) :
    IsGLB (Set.range (fun b => P.trial.cost (s.read b-x))) (2*(P.I-Q.I)) := by
  have h (b : W) : P.trial.cost (s.read b-x) = P.trial.total - Q.trial.gain b := by
    rw [← pythagoras a e,s.equal_gain]
  rw [Experiment.I,Experiment.I,show 2 * (P.trial.total/2 - Q.trial.total/2) =
    P.trial.total - Q.trial.total by ring]
  constructor
  · rintro _ ⟨b,rfl⟩
    dsimp only
    rw [h]
    exact sub_le_sub_left (Q.trial.universal b) _
  · intro r hr
    rw [le_sub_comm]
    apply Trial.sym_le
    intro b _
    have t : r ≤ P.trial.cost (s.read b-x) := hr (Set.mem_range_self b)
    rwa [h,le_sub_comm] at t

end Resolution

open Intrinsic.Exchange Real
open scoped InnerProductSpace ComplexConjugate

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    [CompleteSpace E]

namespace Port

variable (j : A →⋆ₐ[ℝ] Op E) (x y : Ray E)

def problem := observe (restrictState (ray x) j) (restrictState (ray y) j)

def read (b : selfAdjoint A) : selfAdjoint (Op E) := (realization (ray x) (ray y) j).read b

def miss (b : selfAdjoint A) :=
  let H := (read j x y b : Op E) - (Tag.score x y : Op E)
  ‖H x‖^2 + ‖H y‖^2

def error := sInf (Set.range (miss j x y))

theorem physical (b : selfAdjoint A) :
    miss j x y b = 2 * (observe (ray x) (ray y)).trial.cost
      (read j x y b - Tag.score x y) := by
  let z := read j x y b - Tag.score x y
  have e : star (z:Op E) = z := z.property
  change ‖(z:Op E) x‖^2 + ‖(z:Op E) y‖^2 = 2 * (((ray x).ev ((z:Op E)*z) +
    (ray y).ev ((z:Op E)*z))/2)
  rw [← ray_sq,← ray_sq,e]
  ring

theorem optimal :
    ((ray x).trial (ray y)).gain (Tag.score x y) = ((ray x).trial (ray y)).total :=
  le_antisymm (((ray x).trial _).universal _) (Trial.sym_le _ _ (fun a _ =>
    (Tag.upper x y a).trans_eq (Tag.exact_gain x y).symm))

theorem exact :
    error j x y = 4*((observe (ray x) (ray y)).I - (problem j x y).I) := by
  have a := Resolution.best (polar (ray x) (ray y)) (optimal x y)
    (realization (ray x) (ray y) j)
  let d := 2*((observe (ray x) (ray y)).I - (problem j x y).I)
  have b (w : selfAdjoint A) : 2*d ≤ miss j x y w := by
    rw [physical]
    exact mul_le_mul_of_nonneg_left (a.1 (Set.mem_range_self w)) (by norm_num)
  have bd : BddBelow (Set.range (miss j x y)) :=
    ⟨2*d,by rintro _ ⟨w,rfl⟩;exact b w⟩
  change sInf _ = _
  rw [show 4*((observe (ray x) (ray y)).I - (problem j x y).I) = 2*d by unfold d;ring]
  apply le_antisymm
  · rw [mul_comm,← div_le_iff₀ (by norm_num : (0:ℝ) < 2)]
    apply a.2
    rintro _ ⟨w,rfl⟩
    rw [div_le_iff₀ (by norm_num : (0:ℝ) < 2),mul_comm]
    have e := csInf_le bd (Set.mem_range_self w)
    rwa [physical] at e
  · exact le_csInf (Set.range_nonempty _) (by rintro _ ⟨w,rfl⟩;exact b w)

theorem smaller : (problem j x y).I ≤ (observe (ray x) (ray y)).I :=
  div_le_div_of_nonneg_right (realization (ray x) (ray y) j).restrict zero_le_two

theorem nonneg : 0 ≤ error j x y := by
  rw [exact]
  exact mul_nonneg (by norm_num) (sub_nonneg.mpr (smaller j x y))

theorem test (b : selfAdjoint A) : error j x y ≤ miss j x y b := by
  have u : BddBelow (Set.range (miss j x y)) := by
    refine ⟨0,?_⟩
    rintro _ ⟨c,rfl⟩
    exact add_nonneg (sq_nonneg _) (sq_nonneg _)
  exact csInf_le u (Set.mem_range_self b)

/-- A comparison of the action of scores on only two vectors. No
other matrix entries, bound on energy, or later evolutions appear. -/
def sufficient := ∀ ε > (0:ℝ), ∃ b, miss j x y b < ε

theorem iff_zero : sufficient j x y ↔ error j x y = 0 := by
  constructor
  · intro h
    apply le_antisymm _ (nonneg j x y)
    by_contra! g
    obtain ⟨b,hb⟩ := h _ g
    exact hb.not_ge (test j x y b)
  · intro h ε he
    rw [← h] at he
    obtain ⟨_,⟨b,rfl⟩,hb⟩ := exists_lt_of_csInf_lt (Set.range_nonempty _) he
    exact ⟨b,hb⟩

theorem iff_value : sufficient j x y ↔ (problem j x y).I = (observe (ray x) (ray y)).I := by
  rw [iff_zero,exact]
  constructor <;> intro h <;> linarith

theorem implement (b : selfAdjoint A)
    (p : (j b) (x:E) = (Tag.score x y : Op E) x)
    (q : (j b) (y:E) = (Tag.score x y : Op E) y) : sufficient j x y := by
  intro ε he
  refine ⟨b,?_⟩
  change ‖(j b - (Tag.score x y : Op E)) x‖^2 +
    ‖(j b - (Tag.score x y : Op E)) y‖^2 < _
  simpa only [ContinuousLinearMap.sub_apply,p,q,sub_self,norm_zero,ne_eq,OfNat.ofNat_ne_zero,
    not_false_eq_true,zero_pow,zero_add] using he

end Port

/-- The probes used in the two-arm calibration also provide a
resolved channel for a transported score. -/
structure Decoder (A E : Type*) [CStarAlgebra A] [Nontrivial A] [PartialOrder A]
    [StarOrderedRing A] [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    [CompleteSpace E] where
  u : ℝ
  passive : 0 ≤ u
  link : Array A u
  closed : link.isolated
  interface : A →⋆ₐ[ℝ] Op E
  bench : Bench A
  step : ℕ
  edge : ℕ
  weights : Fin (link.log edge).n → ℝ
  bias : ℝ
  gain : ℝ

variable [Nontrivial A] [PartialOrder A] [StarOrderedRing A]

namespace Decoder
variable (R : Decoder A E)

def probe :=
  let log := R.link.log R.edge
  let c := R.link.port R.step R.edge
  R.bench.channel ((log.meter R.step).load c.source R.u R.weights)

def signal (D : Tag.Reading E) :=
  let p := restrictState (ray D.x) R.interface
  let q := restrictState (ray D.y) R.interface
  let ω := (R.link.port R.step R.edge).state
  ClosedChannel.gains (R.link.system R.passive R.closed).pull p q ω R.probe R.bias R.gain

def error (D : Tag.Reading E) := Port.error R.interface D.x D.y

def fits (D : Tag.Reading E) := Port.sufficient R.interface D.x D.y

theorem transmit (D : Tag.Reading E) :
    R.signal D = (Port.problem R.interface D.x D.y).I :=
  (R.link.history R.passive R.closed).2 _ _ _ _ _ _

theorem resolved (D : Tag.Reading E) :
    R.error D = 4*(D.lab.I-R.signal D) := by
  rw [R.transmit,error,Port.exact]
  rfl

theorem fair (D : Tag.Reading E) : R.fits D ↔ R.signal D = D.lab.I := by
  rw [R.transmit]
  exact Port.iff_value R.interface D.x D.y

theorem limited (D : Tag.Reading E) : 0 ≤ R.signal D ∧ R.signal D ≤ D.lab.I := by
  rw [R.transmit]
  exact ⟨(Experiment.bounds _).1,Port.smaller _ _ _⟩

end Decoder

def estimate (b g i : ℝ) := b + (53-24*√(1-2*i))*g

theorem baseline {b g i : ℝ} (hb : 0 ≤ b) (hg : 0 < g) (hi : 0 ≤ i) :
    0 < estimate b g i := by
  have l : √(1-2*i) ≤ 1 := by
    simpa only [Real.sqrt_one] using sqrt_le_sqrt (show 1-2*i ≤ 1 by linarith)
  exact add_pos_of_nonneg_of_pos hb (mul_pos (by linarith) hg)

namespace Decoder
variable (R : Decoder A E) (D : Tag.Reading E)

def discrepancy := √(1-2*R.signal D) - √(1-2*D.lab.I)

theorem nonnegative : 0 ≤ R.discrepancy D :=
  sub_nonneg.mpr (sqrt_le_sqrt (by linarith [(R.limited D).2]))

theorem identity :
    R.discrepancy D * (√(1-2*R.signal D) + √(1-2*D.lab.I)) = R.error D / 2 := by
  have t : 0 ≤ 1-2*R.signal D := by linarith [D.interval,(R.limited D).2]
  rw [discrepancy,mul_comm,← sq_sub_sq,sq_sqrt t,sq_sqrt D.interval,R.resolved]
  ring

theorem limit : R.discrepancy D ≤ √(R.error D / 2) := by
  rw [← R.identity]
  apply Real.le_sqrt_of_sq_le
  rw [pow_two]
  apply mul_le_mul_of_nonneg_left _ (R.nonnegative _)
  rw [discrepancy]
  linarith [sqrt_nonneg (1-2*D.lab.I)]

theorem any (b : selfAdjoint A) :
    R.discrepancy D ≤ √(Port.miss R.interface D.x D.y b / 2) :=
  (R.limit _).trans (sqrt_le_sqrt
    (div_le_div_of_nonneg_right (Port.test _ _ _ b) (by norm_num)))

theorem sharp : R.discrepancy D = 0 ↔ R.fits D := by
  rw [R.fair,discrepancy,sub_eq_zero]
  have a := D.interval
  rw [Real.sqrt_inj (by linarith [(R.limited D).2]) a]
  constructor <;> intro h <;> linarith

theorem cost (b g : ℝ) :
    estimate b g D.lab.I - estimate b g (R.signal D) = 24*g*R.discrepancy D := by
  rw [estimate,estimate,discrepancy]
  ring

theorem exact_source :
    estimate D.b D.g (R.signal D) = D.source ↔ R.fits D := by
  have m : 0 < 24*D.g := mul_pos (by norm_num) D.scale
  rw [D.prediction,← R.sharp]
  change estimate _ _ _ = estimate D.b D.g D.lab.I ↔ _
  rw [eq_comm,← sub_eq_zero,R.cost,mul_eq_zero]
  simp only [m.ne',false_or]

theorem source_interval :
    let d := D.source - estimate D.b D.g (R.signal D)
    0 ≤ d ∧ d ≤ 24*D.g*√(R.error D/2) := by
  change 0 ≤ D.source - _ ∧ D.source - _ ≤ _
  have a : D.source = estimate D.b D.g D.lab.I := D.prediction
  rw [a,R.cost]
  have h := mul_nonneg (by norm_num : (0:ℝ) ≤ 24) D.scale.le
  exact ⟨mul_nonneg h (R.nonnegative _),mul_le_mul_of_nonneg_left (R.limit _) h⟩

end Decoder

/-- At fixed geometry and nonnegative pedestal, the energy response
to a nonnegative normal source is strictly increasing and 1-Lipschitz. -/
theorem response {k a b v : ℝ} (hk : 0 ≤ k) (ha : 0 ≤ a) (hab : a ≤ b) (hv : 0 ≤ v) :
    let e := Intrinsic.response k b v - Intrinsic.response k a v
    0 ≤ e ∧ e ≤ b-a ∧ (e = 0 ↔ a = b) := by
  let x := (k+a)^2 + v
  let y := (k+b)^2 + v
  have p : 0 ≤ x := add_nonneg (sq_nonneg _) hv
  have z := add_nonneg hk ha
  have q : x ≤ y := add_le_add (pow_le_pow_left₀ z (add_le_add le_rfl hab) 2) le_rfl
  have f : k+a ≤ √x := by
    rw [← Real.sqrt_sq z]
    exact sqrt_le_sqrt (le_add_of_nonneg_right hv)
  have u : √y ≤ b-a+√x := by
    apply Real.sqrt_le_iff.mpr
    refine ⟨add_nonneg (sub_nonneg.mpr hab) (sqrt_nonneg _),?_⟩
    have t := mul_le_mul_of_nonneg_left f (sub_nonneg.mpr hab)
    have d := Real.sq_sqrt p
    unfold y
    unfold x at d
    linarith
  dsimp only [Intrinsic.response]
  rw [abs_of_nonneg ha,abs_of_nonneg (ha.trans hab)]
  change 0 ≤ √y-k-(√x-k) ∧ √y-k-(√x-k) ≤ b-a ∧ (√y-k-(√x-k) = 0 ↔ _)
  refine ⟨by linarith [sqrt_le_sqrt q],by linarith,?_⟩
  rw [sub_eq_zero,sub_left_inj,Real.sqrt_inj (p.trans q) p]
  change (k+b)^2+v = (k+a)^2+v ↔ _
  constructor
  · intro h
    by_contra e
    have g : k+a < k+b := by linarith [lt_of_le_of_ne hab e]
    nlinarith [pow_lt_pow_left₀ g z (by norm_num : (2:ℕ) ≠ 0)]
  · intro h
    rw [h]

theorem calibrated {G k a b v n : ℝ} (unit : 8*π*G = 1) (hk : 0 ≤ k)
    (ha : 0 ≤ a) (hab : a ≤ b) (hv : 0 ≤ v) (hn : 0 < n) :
    let f := fun t => n⁻¹ * Intrinsic.charge G k (n*t) v
    0 ≤ f b - f a ∧ f b - f a ≤ b-a ∧ (f b = f a ↔ a = b) := by
  have h := response hk (mul_nonneg hn.le ha) (mul_le_mul_of_nonneg_left hab hn.le) hv
  dsimp only [Intrinsic.charge] at *
  rw [unit,div_one,div_one,← mul_sub]
  refine ⟨mul_nonneg (inv_nonneg.mpr hn.le) h.1,?_,?_⟩
  · have a := mul_le_mul_of_nonneg_left h.2.1 (inv_nonneg.mpr hn.le)
    exact a.trans_eq (by field_simp)
  · constructor
    · intro q
      have e := mul_left_cancel₀ (inv_ne_zero hn.ne') q
      exact mul_left_cancel₀ hn.ne' (h.2.2.mp (sub_eq_zero.mpr e))
    · intro q
      rw [q]

namespace Decoder
variable (R : Decoder A E) {J : Set ℝ} {s t G k : ℝ}

theorem compare (Q : Decoder A E) (U : Tag.Lab E J) (hs : s ∈ J) (ht : t ∈ J)
    (a : R.fits (U.read s hs)) (b : Q.fits (U.read t ht)) :
    R.signal (U.read s hs) = Q.signal (U.read t ht) := by
  rw [(R.fair _).mp a,(Q.fair _).mp b,U.gain hs ht]

theorem round (U : Tag.Sphere E J) (hs : s ∈ J) (ht : t ∈ J)
    (unit : 8*π*G = 1) (hk : 0 ≤ k) :
    let D := U.lab.read s hs
    let Y := estimate (U.b (U.a t)) (U.g (U.a t)) (R.signal D)
    U.energy G k t - Y = 24*U.g (U.a t)*R.discrepancy D ∧
    (U.energy G k t = Y ↔ R.fits D) := by
  intro D Y
  have p : 0 < U.g (U.a t) := (U.lab.scale _ ht).trans_eq (U.levels _ ht).2
  have e : U.energy G k t = estimate (U.b (U.a t)) (U.g (U.a t)) D.lab.I := by
    rw [U.calibrate unit hk ht,Tag.Reading.prediction,estimate,
      ← U.lab.gain hs ht,← (U.levels _ ht).1,← (U.levels _ ht).2]
    rfl
  have v : U.energy G k t - Y = 24*U.g (U.a t)*R.discrepancy D := by
    rw [e]
    exact R.cost D _ _
  refine ⟨v,?_⟩
  rw [← sub_eq_zero,v,mul_eq_zero,R.sharp]
  simp only [(show (24:ℝ)*U.g (U.a t) ≠ 0 by positivity),false_or]

theorem rigid (U : Tag.Sphere E J) (hs : s ∈ J) (ht : t ∈ J)
    (unit : 8*π*G = 1) (hk : 0 ≤ k)
    (fit : R.fits (U.lab.read s hs)) (fixed : U.a s = U.a t) :
    U.energy G k s = U.energy G k t := by
  rw [((R.round U hs hs unit hk).2.mpr fit),((R.round U hs ht unit hk).2.mpr fit),fixed]

theorem load (U : Rulers.Periods E J) (hs : s ∈ J) (ht : t ∈ J) :
    let D := U.R.read s hs
    let a := U.F.value (U.y t) (Rulers.decode (R.signal D))
    let b := U.F.value (U.y t) (U.ref s hs)
    0 < a ∧ a ≤ b ∧ b-a = 24*U.R.g t*R.discrepancy D ∧ (a = b ↔ R.fits D) := by
  intro D a b
  have law (i : ℝ) :
      U.F.value (U.y t) (Rulers.decode i) = estimate (U.R.b t) (U.R.g t) i := by
    rw [Rulers.Rule.value,Rulers.decode,(U.spectroscopy t ht).1,(U.spectroscopy t ht).2,estimate]
    ring
  have p : 0 < a := (baseline (U.R.base _ ht) (U.R.scale _ ht) (R.limited D).1).trans_eq (law _).symm
  have q : b-a = 24*U.R.g t*R.discrepancy D := by
    unfold b a Rulers.Periods.ref
    rw [law,law]
    exact R.cost _ _ _
  have r := mul_pos (by norm_num : (0:ℝ) < 24) (U.R.scale _ ht)
  refine ⟨p,sub_nonneg.mp (q.symm ▸ mul_nonneg r.le (R.nonnegative D)),q,?_⟩
  rw [eq_comm,← sub_eq_zero,q,mul_eq_zero,R.sharp]
  simp only [r.ne',false_or]

theorem directional (U : Rulers.Periods E J) (hs : s ∈ J) (ht : t ∈ J)
    (unit : 8*π*G = 1) (hk : 0 ≤ k) :
    let D := U.R.read s hs
    let Y := U.infer G k t (R.signal D)
    let actual := U.total G k t
    0 ≤ actual-Y ∧ actual-Y ≤ 24*U.R.g t*√(R.error D/2) ∧
    (actual = Y ↔ R.fits D) ∧
    actual = Intrinsic.spatialLaw G k 1 1 (1/(U.y t).1) (1/(U.y t).2.1) (1/(U.y t).2.2)
      ((U.h t).1/(U.y t).1) ((U.h t).2.1/(U.y t).2.1) ((U.h t).2.2/(U.y t).2.2) 0 := by
  intro D Y actual
  obtain ⟨a,b,d,e⟩ := R.load U hs ht
  have v : 0 ≤ Cell.excess (U.h t) := by rw [Cell.unequal];positivity
  have w := calibrated unit hk a.le b v (Cell.npos (U.ready _ ht))
  refine ⟨?_,?_,?_,Cell.proper G k (U.ready _ ht) _⟩
  · unfold actual Rulers.Periods.total
    rw [Cell.directional,U.pair hs ht]
    exact w.1
  · unfold actual Rulers.Periods.total
    rw [Cell.directional,U.pair hs ht]
    exact w.2.1.trans (d.trans_le (mul_le_mul_of_nonneg_left (R.limit _)
      (mul_nonneg (by norm_num) (U.R.scale _ ht).le)))
  · unfold actual Rulers.Periods.total
    rw [Cell.directional,U.pair hs ht]
    exact w.2.2.trans e

end Decoder

namespace Field
open Intrinsic MeasureTheory
open scoped ENNReal

/-- A signed vacuum term can reverse the direction of the energy
error. The absolute error estimate needs no sign on that term. -/
theorem absolute {k v : ℝ} (hk : 0 ≤ k) (hv : 0 ≤ v) (x y : ℝ) :
    |Intrinsic.response k x v - Intrinsic.response k y v| ≤ |x-y| := by
  apply le_trans _ (abs_abs_sub_abs_le x y)
  have f (a b : ℝ) (h : |a| ≤ |b|) :
      |Intrinsic.response k b v - Intrinsic.response k a v| ≤ |(|b|-|a|)| := by
    have p := response hk (abs_nonneg a) h hv
    simp only [Intrinsic.response,abs_abs] at p ⊢
    rw [abs_of_nonneg p.1,abs_of_nonneg (sub_nonneg.mpr h)]
    exact p.2.1
  rcases le_total |y| |x| with p|p
  · exact f _ _ p
  · rw [abs_sub_comm,abs_sub_comm |x|]
    exact f _ _ p

theorem ratio {k v a b : ℝ} (hk : 0 ≤ k) (hv : 0 ≤ v)
    (p : 0 ≤ a) (q : a ≤ b) (w : b ≤ 53/29*a) :
    Intrinsic.response k a v ≤ Intrinsic.response k b v ∧
    Intrinsic.response k b v ≤ 53/29 * Intrinsic.response k a v := by
  obtain ⟨l,r,_⟩ := response hk p q hv
  exact ⟨sub_nonneg.mp l,by linarith [p.trans (le_abs_self a),(le_abs_self a).trans (lower k a hv)]⟩

theorem bracket {b g i : ℝ} (p : 0 < g) (q : 0 ≤ i) :
    b + 29*g ≤ estimate b g i ∧ estimate b g i ≤ b+53*g := by
  have e : √(1-2*i) ≤ 1 := by
    simpa only [Real.sqrt_one] using sqrt_le_sqrt (show 1-2*i ≤ 1 by linarith)
  rw [estimate]
  exact ⟨add_le_add le_rfl (mul_le_mul_of_nonneg_right (by linarith) p.le),
    add_le_add le_rfl (mul_le_mul_of_nonneg_right (by linarith [sqrt_nonneg (1-2*i)]) p.le)⟩

variable {X V : Type*} [MeasurableSpace X] {J : Set ℝ}
    (R : X → Decoder A E) (D : Rulers.Survey E X V J) {s t : ℝ}

def packet (s : ℝ) (hs : s ∈ J) (x : X) :=
  (R x).signal ((D.element x).read s hs)

def includes (s : ℝ) (hs : s ∈ J) :=
  ∀ x, (R x).fits ((D.element x).read s hs)

def margin (s : ℝ) (hs : s ∈ J) (t : ℝ) (x : X) :=
  24 * (D.element x).g t * √((R x).error ((D.element x).read s hs)/2)

def band (s : ℝ) (hs : s ∈ J) (t : ℝ) (x : X) :=
  ENNReal.ofReal (D.density (D.rods.length t) x * margin R D s hs t x)

theorem equality (hs : s ∈ J) :
    packet R D s hs = D.label s hs ↔ includes R D s hs := by
  rw [funext_iff]
  exact forall_congr' (fun x => ((R x).fair _).symm)

theorem amount (hs : s ∈ J) (ht : t ∈ J) (a : includes R D s hs) (k : ℝ) :
    D.reading (packet R D s hs) k t = D.rods.total D.G k t := by
  rw [(equality R D hs).mpr a,D.total hs ht]

theorem static (hs : s ∈ J) (ht : t ∈ J) (o : IsOpen J) (q : IsPreconnected J)
    (a : includes R D s hs) (h : D.atRest) (k : ℝ) :
    let read := D.reading (packet R D s hs) k
    read s = read t ∧ D.rods.total D.G k s = D.rods.total D.G k t := by
  intro read
  have e : read s = read t := Cone.Recorder.fixed_label D hs ht o q h k _
  exact ⟨e,(amount R D hs hs a k).symm.trans (e.trans (amount R D hs ht a k))⟩

theorem prediction (hs : s ∈ J) (ht : t ∈ J) (x : X) :
    let a := D.prediction (packet R D s hs) t x
    let b := D.prediction (D.label s hs) t x
    0 < a ∧ a ≤ b ∧ b ≤ 53/29 * a ∧ b-a ≤ margin R D s hs t x := by
  let Z := (D.element x).read s hs
  let g := (D.element x).g t
  let B := (D.element x).b t
  have r : 0 ≤ B := (D.element x).base _ ht
  have d : 0 < g := (D.element x).scale _ ht
  have e (i : X → ℝ) : D.prediction i t x = estimate B g (i x) := by
    rw [Rulers.Survey.prediction,← (D.spectrum _ ht x).1,← (D.spectrum _ ht x).2]
    rfl
  have l := (R x).limited Z
  have w := bracket (b := B) d l.1
  have y := bracket (b := B) d (l.1.trans l.2)
  have c := (R x).cost Z B g
  have pos : 0 ≤ 24*g := by positivity
  dsimp only
  rw [e,e]
  change 0 < estimate B g ((R x).signal Z) ∧ _ ≤ _ ∧ _ ≤ _ ∧ _ - _ ≤ _
  refine ⟨baseline r d l.1,sub_nonneg.mp (c.symm ▸ mul_nonneg pos ((R x).nonnegative Z)),
    ?_,c.trans_le (mul_le_mul_of_nonneg_left ((R x).limit Z) pos)⟩
  change estimate B g Z.lab.I ≤ 53/29 * estimate B g ((R x).signal Z)
  linarith [w.1,y.2]

theorem change (hs : s ∈ J) (ht : t ∈ J) (x : X) :
    let a := D.normal (packet R D s hs) t x
    let b := D.normal (D.label s hs) t x
    a ≤ b ∧ b-a ≤ (8*π*D.G) * (D.density (D.rods.length t) x * margin R D s hs t x) ∧
    (0 ≤ D.vacuum → 0 ≤ a ∧ b ≤ 53/29*a) := by
  obtain ⟨p,q,w,e⟩ := prediction R D hs ht x
  have d := D.newton
  have h := D.present t ht x
  have z := mul_nonneg (show 0 ≤ 8*π*D.G by positivity) h
  dsimp only [Rulers.Survey.normal]
  exact ⟨add_le_add le_rfl (mul_le_mul_of_nonneg_left q z),
    by linarith [mul_le_mul_of_nonneg_left e z],
    fun a => ⟨add_nonneg a (mul_nonneg z p.le),by linarith [mul_le_mul_of_nonneg_left w z]⟩⟩

theorem local_bound (hs : s ∈ J) (ht : t ∈ J) {k : ℝ} (hk : 0 ≤ k) (x : X) :
    let a := D.panel (packet R D s hs) k t x
    let b := D.panel (D.label s hs) k t x
    let d := band R D s hs t x
    a ≤ b+d ∧ b ≤ a+d := by
  obtain ⟨l,w,_⟩ := change R D hs ht x
  let a := D.normal (packet R D s hs) t x
  let b := D.normal (D.label s hs) t x
  let v := spread (D.rods.measured t x)
  have g := D.newton
  have n : 0 < 8*π*D.G := by positivity
  have h := absolute hk (spread_nn (D.rods.measured t x)) b a
  rw [abs_of_nonneg (sub_nonneg.mpr l)] at h
  have e : |charge D.G k b v - charge D.G k a v| ≤
      D.density (D.rods.length t) x * margin R D s hs t x := by
    rw [charge,charge,← sub_div,abs_div,abs_of_pos n,div_le_iff₀ n,mul_comm _ (8*π*D.G)]
    exact h.trans w
  obtain ⟨u,r⟩ := abs_le.mp e
  exact ⟨(ENNReal.ofReal_le_ofReal (by linarith only [u] :
      charge D.G k a v ≤ charge D.G k b v +
        D.density (D.rods.length t) x * margin R D s hs t x)).trans ENNReal.ofReal_add_le,
    (ENNReal.ofReal_le_ofReal (sub_le_iff_le_add'.mp r)).trans ENNReal.ofReal_add_le⟩

theorem integrated (hs : s ∈ J) (ht : t ∈ J) {k : ℝ} (hk : 0 ≤ k)
    (m : Measurable (band R D s hs t)) :
    let a := D.reading (packet R D s hs) k t
    let b := D.rods.total D.G k t
    let d := bulk (D.rods.measure t) (band R D s hs t)
    a ≤ b+d ∧ b ≤ a+d := by
  dsimp only
  rw [← D.total hs ht]
  unfold Rulers.Survey.reading bulk
  rw [← lintegral_add_right _ m,← lintegral_add_right _ m]
  exact ⟨lintegral_mono (fun x => (local_bound R D hs ht hk x).1),
    lintegral_mono (fun x => (local_bound R D hs ht hk x).2)⟩

theorem same_domain (hs : s ∈ J) (ht : t ∈ J) {k : ℝ} (hk : 0 ≤ k)
    (m : Measurable (band R D s hs t))
    (z : bulk (D.rods.measure t) (band R D s hs t) < ⊤) :
    D.reading (packet R D s hs) k t < ⊤ ↔ D.rods.total D.G k t < ⊤ := by
  have h := integrated R D hs ht hk m
  exact ⟨fun a => lt_of_le_of_lt h.2 (ENNReal.add_lt_top.mpr ⟨a,z⟩),
    fun a => lt_of_le_of_lt h.1 (ENNReal.add_lt_top.mpr ⟨a,z⟩)⟩

theorem relative (hs : s ∈ J) (ht : t ∈ J) {k : ℝ} (hk : 0 ≤ k)
    (p : 0 ≤ D.vacuum) (x : X) :
    let a := D.panel (packet R D s hs) k t x
    let b := D.panel (D.label s hs) k t x
    a ≤ b ∧ b ≤ ENNReal.ofReal (53/29) * a := by
  obtain ⟨l,_,u⟩ := change R D hs ht x
  have r := ratio hk (spread_nn (D.rods.measured t x)) (u p).1 l (u p).2
  have d := D.newton
  have n : 0 ≤ 8*π*D.G := by positivity
  refine ⟨ENNReal.ofReal_le_ofReal (div_le_div_of_nonneg_right r.1 n),?_⟩
  unfold Rulers.Survey.panel
  rw [← ENNReal.ofReal_mul (by norm_num : (0:ℝ) ≤ 53/29)]
  exact ENNReal.ofReal_le_ofReal ((div_le_div_of_nonneg_right r.2 n).trans_eq (by
    rw [mul_div_assoc];rfl))

/-- An incompletely accessible score cannot regularize a divergent
total on a nonnegative background. The integrals may both be infinite. -/
theorem comparison (hs : s ∈ J) (ht : t ∈ J) {k : ℝ} (hk : 0 ≤ k)
    (p : 0 ≤ D.vacuum) :
    let a := D.reading (packet R D s hs) k t
    let b := D.rods.total D.G k t
    a ≤ b ∧ b ≤ ENNReal.ofReal (53/29) * a := by
  dsimp only
  rw [← D.total hs ht]
  unfold Rulers.Survey.reading bulk
  rw [← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  exact ⟨lintegral_mono (fun x => (relative R D hs ht hk p x).1),
    lintegral_mono (fun x => (relative R D hs ht hk p x).2)⟩

theorem finiteness (hs : s ∈ J) (ht : t ∈ J) {k : ℝ} (hk : 0 ≤ k)
    (p : 0 ≤ D.vacuum) :
    D.reading (packet R D s hs) k t < ⊤ ↔ D.rods.total D.G k t < ⊤ := by
  have h := comparison R D hs ht hk p
  exact ⟨fun a => lt_of_le_of_lt h.2 (ENNReal.mul_lt_top ENNReal.ofReal_lt_top a),
    fun b => lt_of_le_of_lt h.1 b⟩

end Field

end Network
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Network.Resolution.critical
#print axioms SymmetryOrder.Controller.Network.Resolution.pythagoras
#print axioms SymmetryOrder.Controller.Network.Resolution.best
#print axioms SymmetryOrder.Controller.Network.Port.physical
#print axioms SymmetryOrder.Controller.Network.Port.optimal
#print axioms SymmetryOrder.Controller.Network.Port.exact
#print axioms SymmetryOrder.Controller.Network.Port.smaller
#print axioms SymmetryOrder.Controller.Network.Port.nonneg
#print axioms SymmetryOrder.Controller.Network.Port.test
#print axioms SymmetryOrder.Controller.Network.Port.iff_zero
#print axioms SymmetryOrder.Controller.Network.Port.iff_value
#print axioms SymmetryOrder.Controller.Network.Port.implement
#print axioms SymmetryOrder.Controller.Network.Decoder.transmit
#print axioms SymmetryOrder.Controller.Network.Decoder.resolved
#print axioms SymmetryOrder.Controller.Network.Decoder.fair
#print axioms SymmetryOrder.Controller.Network.Decoder.limited
#print axioms SymmetryOrder.Controller.Network.baseline
#print axioms SymmetryOrder.Controller.Network.Decoder.nonnegative
#print axioms SymmetryOrder.Controller.Network.Decoder.identity
#print axioms SymmetryOrder.Controller.Network.Decoder.limit
#print axioms SymmetryOrder.Controller.Network.Decoder.any
#print axioms SymmetryOrder.Controller.Network.Decoder.sharp
#print axioms SymmetryOrder.Controller.Network.Decoder.cost
#print axioms SymmetryOrder.Controller.Network.Decoder.exact_source
#print axioms SymmetryOrder.Controller.Network.Decoder.source_interval
#print axioms SymmetryOrder.Controller.Network.response
#print axioms SymmetryOrder.Controller.Network.calibrated
#print axioms SymmetryOrder.Controller.Network.Decoder.compare
#print axioms SymmetryOrder.Controller.Network.Decoder.round
#print axioms SymmetryOrder.Controller.Network.Decoder.rigid
#print axioms SymmetryOrder.Controller.Network.Decoder.load
#print axioms SymmetryOrder.Controller.Network.Decoder.directional
#print axioms SymmetryOrder.Controller.Network.Field.absolute
#print axioms SymmetryOrder.Controller.Network.Field.ratio
#print axioms SymmetryOrder.Controller.Network.Field.bracket
#print axioms SymmetryOrder.Controller.Network.Field.equality
#print axioms SymmetryOrder.Controller.Network.Field.amount
#print axioms SymmetryOrder.Controller.Network.Field.static
#print axioms SymmetryOrder.Controller.Network.Field.prediction
#print axioms SymmetryOrder.Controller.Network.Field.change
#print axioms SymmetryOrder.Controller.Network.Field.local_bound
#print axioms SymmetryOrder.Controller.Network.Field.integrated
#print axioms SymmetryOrder.Controller.Network.Field.same_domain
#print axioms SymmetryOrder.Controller.Network.Field.relative
#print axioms SymmetryOrder.Controller.Network.Field.comparison
#print axioms SymmetryOrder.Controller.Network.Field.finiteness
