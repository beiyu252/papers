import ClockGravity

/-!
# An internal quantum label which leaves the normal source unchanged

The prediction problem is solved on the full Hilbert space. A
degenerate record register marks one of two sectors, without changing
their gravitational weights. The signed sector population follows
from the sum alone, including the zero-gain endpoint.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false
variable {A : Type*} [CStarAlgebra A]

namespace Tag
open Intrinsic.Exchange
open scoped InnerProductSpace ComplexConjugate

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]

/-- Every Hermitian score obeys the overlap bound. -/
theorem upper (u v : Ray E) (X : selfAdjoint (Op E)) :
    ((ray u).trial (ray v)).gain X ≤ 1 - ‖⟪(u:E),(v:E)⟫_ℂ‖^2 := by
  let a := ((1:Op E)-X) (u:E)
  let b := ((1:Op E)+X) (v:E)
  have f : ⟪a,(v:E)⟫_ℂ + ⟪(u:E),b⟫_ℂ = 2*⟪(u:E),(v:E)⟫_ℂ := by
    have e := move (X:Op E) u v
    rw [X.property] at e
    simp only [a,b,ContinuousLinearMap.add_apply,ContinuousLinearMap.sub_apply,
      ContinuousLinearMap.one_apply,inner_sub_left,inner_add_right,e]
    ring
  have l := (norm_add_le ⟪a,(v:E)⟫_ℂ ⟪(u:E),b⟫_ℂ).trans (add_le_add
    (norm_inner_le_norm _ _) (norm_inner_le_norm _ _))
  rw [f,norm_mul,Complex.norm_ofNat,v.property,u.property,one_mul,mul_one] at l
  have p : (2*‖⟪(u:E),(v:E)⟫_ℂ‖)^2 ≤ (‖a‖+‖b‖)^2 :=
    pow_le_pow_left₀ (by positivity) l 2
  have e := risk (ray u) (ray v) X
  rw [ray_sq,ray_sq] at e
  change _ = (‖a‖^2+‖b‖^2)/2 at e
  nlinarith [sq_nonneg (‖a‖-‖b‖)]

def score (u v : Ray E) : selfAdjoint (Op E) :=
  ⟨rank u-rank v,by change star (rank u-rank v) = _;rw [star_sub,hermitian,hermitian]⟩

theorem exact_gain (u v : Ray E) :
    ((ray u).trial (ray v)).gain (score u v) = 1 - ‖⟪(u:E),(v:E)⟫_ℂ‖^2 := by
  have e := risk (ray u) (ray v) (score u v)
  rw [ray_sq,ray_sq] at e
  simp only [score,ContinuousLinearMap.add_apply,ContinuousLinearMap.sub_apply,
    ContinuousLinearMap.one_apply,Intrinsic.Exchange.image,Intrinsic.Exchange.value,one_smul,sub_sub_cancel,show ∀ a b : E, a + (b-a) = b from by intros;abel,
    norm_smul,u.property,v.property,mul_one] at e
  rw [← inner_conj_symm (𝕜 := ℂ) (v:E) (u:E),Complex.norm_conj] at e
  unfold score
  linarith

theorem value (u v : Ray E) :
    (observe (ray u) (ray v)).I = (1-‖⟪(u:E),(v:E)⟫_ℂ‖^2)/2 := by
  apply congrArg (fun a : ℝ => a/2)
  change ((ray u).trial (ray v)).total = _
  apply le_antisymm (Trial.sym_le _ _ (fun X _ => upper u v X))
  exact (exact_gain u v).symm.trans_le (((ray u).trial (ray v)).universal _)

end Tag

namespace Tag
open Intrinsic.Exchange
open scoped InnerProductSpace ComplexConjugate

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]

/-- A symmetric internal generator on its admitted vectors. No
boundedness, time independence or existence theorem is needed here. -/
structure Driver (E : Type*) [NormedAddCommGroup E] [InnerProductSpace ℂ E] where
  domain : ℝ → Set E
  act : ℝ → E → E
  symmetric : ∀ t x y, x ∈ domain t → y ∈ domain t →
    ⟪x,act t y⟫_ℂ = ⟪act t x,y⟫_ℂ

structure Run (D : Driver E) (J : Set ℝ) where
  path : ℝ → Ray E
  port : ℝ → E
  member : ∀ t ∈ J, (path t:E) ∈ D.domain t
  step : ∀ t ∈ J, HasDerivAt (fun s => (path s:E))
    ((-Complex.I) • D.act t (path t) + port t) t

namespace Run
variable {D : Driver E} {J : Set ℝ} (X Y : Run D J) (o : IsOpen J)
  (j : IsPreconnected J) (p : Flow.closed J X.port) (q : Flow.closed J Y.port)
  {s t : ℝ}

include o j p q
omit [CompleteSpace E] in
theorem overlap (hs : s ∈ J) (ht : t ∈ J) :
    ⟪(X.path s:E),(Y.path s:E)⟫_ℂ = ⟪(X.path t:E),(Y.path t:E)⟫_ℂ := by
  apply Flow.steady (x := fun i => ⟪(X.path i:E),(Y.path i:E)⟫_ℂ) o j _ hs ht
  intro i hi
  have a := HasDerivAt.inner ℂ (X.step _ hi) (Y.step _ hi)
  simpa only [p _ hi,q _ hi,add_zero,inner_smul_left,inner_smul_right,
    D.symmetric _ _ _ (X.member _ hi) (Y.member _ hi),map_neg,Complex.conj_I,
    neg_neg,neg_mul,neg_add_cancel] using a

theorem gain (hs : s ∈ J) (ht : t ∈ J) :
    (observe (ray (X.path s)) (ray (Y.path s))).I =
      (observe (ray (X.path t)) (ray (Y.path t))).I := by
  rw [value,value,X.overlap Y o j p q hs ht]

omit [CompleteSpace E] in
theorem history (hs : s ∈ J) (h : X.path s = Y.path s) : EqOn X.path Y.path J := by
  intro t ht
  have a := X.overlap Y o j p q hs ht
  rw [h,Intrinsic.Exchange.value] at a
  apply Subtype.ext
  apply sub_eq_zero.mp
  apply norm_eq_zero.mp
  have e := Intrinsic.Exchange.square ((X.path t:E)-(Y.path t:E))
  have b : ⟪(Y.path t:E),(X.path t:E)⟫_ℂ = 1 := by
    rw [← inner_conj_symm,← a,map_one]
  rw [inner_sub_right,inner_sub_left,inner_sub_left,Intrinsic.Exchange.value,
    Intrinsic.Exchange.value,b,← a,sub_self,Complex.zero_re] at e
  nlinarith

end Run
end Tag

namespace Tag
open Intrinsic.Exchange
open scoped InnerProductSpace ComplexConjugate

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]

/-- A sector projector. The orthogonal complement admits a
record degeneracy which has identical stress in its two copies. -/
structure Plate (E : Type*) [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    [CompleteSpace E] where
  P : Op E
  adj : star P = P
  proj : P * P = P

namespace Plate

variable (L : Plate E) (u v : Ray E)

def weight := ‖L.P u‖^2

def marked : Prop := L.P u = L.P v ∧
  ⟪(u:E)-L.P u,(v:E)-L.P v⟫_ℂ = 0

theorem twice (x : E) : L.P (L.P x) = L.P x :=
  congrArg (fun T : Op E => T x) L.proj

theorem symmetric (x y : E) : ⟪x,L.P y⟫_ℂ = ⟪L.P x,y⟫_ℂ := by
  rw [← move,L.adj]

theorem orthogonal (x y : E) : ⟪L.P x,y-L.P y⟫_ℂ = 0 := by
  rw [← L.symmetric,map_sub,L.twice,sub_self,inner_zero_right]

theorem scalar (x : E) : ⟪x,L.P x⟫_ℂ = (‖L.P x‖^2:ℝ) := by
  calc
    _ = ⟪L.P x,L.P x⟫_ℂ := by rw [← L.symmetric x (L.P x),L.twice]
    _ = _ := by rw [inner_self_eq_norm_sq_to_K]; norm_cast

theorem bounds : 0 ≤ L.weight u ∧ L.weight u ≤ 1 := by
  refine ⟨sq_nonneg _,?_⟩
  have h := norm_inner_le_norm (𝕜 := ℂ) (u:E) (L.P u)
  rw [L.scalar,u.property,one_mul,Complex.norm_real,Real.norm_eq_abs,
    abs_of_nonneg (sq_nonneg _)] at h
  unfold weight
  nlinarith

theorem equal (p : L.marked u v) : L.weight u = L.weight v := by
  rw [weight,weight,p.1]

theorem amplitude (p : L.marked u v) :
    ⟪(u:E),(v:E)⟫_ℂ = (L.weight u:ℂ) := by
  have e := p.2
  rw [inner_sub_left,L.orthogonal,sub_zero,inner_sub_right,← p.1,L.scalar] at e
  exact sub_eq_zero.mp e

theorem read (p : L.marked u v) :
    (observe (ray u) (ray v)).I = (1-L.weight u ^ 2)/2 := by
  rw [Tag.value,L.amplitude u v p,Complex.norm_real,Real.norm_eq_abs,sq_abs]

theorem recover (p : L.marked u v) :
    Real.sqrt (1-2*(observe (ray u) (ray v)).I) = L.weight u := by
  rw [L.read u v p]
  convert Real.sqrt_sq (L.bounds u).1 using 2
  ring

end Plate
end Tag

namespace Tag
open Intrinsic.Exchange
open scoped InnerProductSpace ComplexConjugate

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]

namespace Plate
variable (L : Plate E) {D : Driver E} {J : Set ℝ}

/-- A local, instantaneous commutator test on the generator's domain. -/
def block (D : Driver E) (J : Set ℝ) :=
  ∀ t ∈ J, ∀ x ∈ D.domain t, L.P x ∈ D.domain t ∧
    L.P (D.act t x) = D.act t (L.P x)

variable (h : L.block D J) (X Y : Run D J)
  (o : IsOpen J) (j : IsPreconnected J)
  (p : Flow.closed J X.port) (q : Flow.closed J Y.port) {s t : ℝ}

include h o j p q

theorem mixed (hs : s ∈ J) (ht : t ∈ J) :
    ⟪(X.path s:E),L.P (Y.path s)⟫_ℂ = ⟪(X.path t:E),L.P (Y.path t)⟫_ℂ := by
  apply Flow.steady (x := fun i => ⟪(X.path i:E),L.P (Y.path i)⟫_ℂ) o j _ hs ht
  intro i hi
  have d := (L.P.restrictScalars ℝ).hasFDerivAt.comp_hasDerivAt i (Y.step _ hi)
  change HasDerivAt (fun z => L.P (Y.path z))
    (L.P ((-Complex.I) • D.act i (Y.path i) + Y.port i)) i at d
  have r := HasDerivAt.inner ℂ (X.step _ hi) d
  obtain ⟨a,b⟩ := h _ hi _ (Y.member _ hi)
  have z := D.symmetric _ _ _ (X.member _ hi) a
  simpa only [p _ hi,q _ hi,add_zero,map_smul,b,inner_smul_right,inner_smul_left,
    z,map_neg,Complex.conj_I,neg_neg,neg_mul,neg_add_cancel] using r

theorem persistent (hs : s ∈ J) (ht : t ∈ J) (m : L.marked (X.path s) (Y.path s)) :
    L.marked (X.path t) (Y.path t) := by
  have a := L.mixed h X X o j p p hs ht
  have b := L.mixed h Y Y o j q q hs ht
  have c := L.mixed h X Y o j p q hs ht
  have d := L.mixed h Y X o j q p hs ht
  constructor
  · apply sub_eq_zero.mp
    apply norm_eq_zero.mp
    have e := Intrinsic.Exchange.square (L.P (X.path t)-L.P (Y.path t))
    simp only [inner_sub_left,inner_sub_right,← L.symmetric _ (L.P _),L.twice,
      ← a,← b,← c,← d,m.1,sub_self,Complex.zero_re] at e
    nlinarith
  · rw [inner_sub_left,L.orthogonal,sub_zero,inner_sub_right,
      ← X.overlap Y o j p q hs ht,← c]
    have v := m.2
    rwa [inner_sub_left,L.orthogonal,sub_zero,inner_sub_right] at v

end Plate
end Tag

namespace Tag
open Intrinsic.Exchange
open scoped InnerProductSpace ComplexConjugate

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]

namespace Plate
variable (L : Plate E) (a b : ℝ)

/-- A degenerate pair of independently measured levels.
The same expression is used on the record copies. -/
def level : Op E := (b:ℂ) • (1:Op E) + ((a-b:ℝ):ℂ) • L.P

theorem acts (x : E) : L.level a b x = (b:ℂ) • x + ((a-b:ℝ):ℂ) • L.P x := by
  simp only [level,ContinuousLinearMap.add_apply,ContinuousLinearMap.smul_apply,
    ContinuousLinearMap.one_apply]

theorem self : star (L.level a b) = L.level a b := by
  rw [level,star_add,star_smul,star_smul,star_one,L.adj]
  simp

theorem mean (x : Ray E) :
    (ray x).ev (L.level a b) = b+(a-b)*L.weight x := by
  change (⟪(x:E),L.level a b x⟫_ℂ).re = _
  rw [L.acts,inner_add_right,inner_smul_right,inner_smul_right,Intrinsic.Exchange.value,L.scalar]
  rw [mul_one,← Complex.ofReal_mul,← Complex.ofReal_add,Complex.ofReal_re]
  rfl

theorem reduce (x : E) :
    L.P (L.level a b x) = L.level a b (L.P x) := by
  rw [acts,map_add,map_smul,map_smul,acts]

def generator (u v : ℝ → ℝ) : Driver E where
  domain _ := univ
  act t := L.level (u t) (v t)
  symmetric t x y _ _ := by rw [← move,L.self]

theorem diagonal (u v : ℝ → ℝ) (J : Set ℝ) :
    L.block (L.generator u v) J :=
  fun _ _ _ _ => ⟨trivial,L.reduce _ _ _⟩

/-- Local decoding from the two optimized scores alone. -/
def inferLevel (s t i : ℝ) := t + (s-t)*Real.sqrt (1-2*i)

theorem infer_mean {x y : Ray E} (h : L.marked x y) :
    (ray x).ev (L.level a b) =
      inferLevel a b (observe (ray x) (ray y)).I := by
  rw [L.mean,inferLevel,L.recover x y h]

theorem no_split {x y : Ray E} (h : L.marked x y) :
    (ray x).ev (L.level a b) = (ray y).ev (L.level a b) := by
  rw [L.mean,L.mean,L.equal x y h]

end Plate
end Tag

namespace Tag
open Intrinsic.Exchange
open scoped InnerProductSpace ComplexConjugate

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]

namespace Plate
variable (L : Plate E)

/-- Lifting diagonal operators to the carrier includes the degenerate
record space. Products, including all stress moments, are preserved. -/
theorem product (a b x y : ℝ) :
    L.level a b * L.level x y = L.level (a*x) (b*y) := by
  apply ContinuousLinearMap.ext
  intro z
  rw [ContinuousLinearMap.mul_apply,L.acts,L.acts,L.acts,map_add,map_smul,map_smul,L.twice]
  simp only [Complex.ofReal_mul,Complex.ofReal_sub]
  module

theorem plus (a b x y : ℝ) :
    L.level a b + L.level x y = L.level (a+x) (b+y) := by
  apply ContinuousLinearMap.ext
  intro z
  rw [ContinuousLinearMap.add_apply,L.acts,L.acts,L.acts]
  simp only [Complex.ofReal_add,Complex.ofReal_sub]
  module

theorem identity : L.level 1 1 = 1 := by simp [level]

theorem rescale (a b x : ℝ) :
    x • L.level a b = L.level (x*a) (x*b) := by
  apply ContinuousLinearMap.ext
  intro z
  rw [ContinuousLinearMap.smul_apply,L.acts,L.acts,← Complex.coe_smul]
  simp only [Complex.ofReal_mul,Complex.ofReal_sub]
  module

def meter (a b : ℝ) : selfAdjoint (Op E) := ⟨_,L.self a b⟩

theorem sum (x y a b : ℝ) :
    L.meter x y + L.meter a b = L.meter (x+a) (y+b) :=
  Subtype.ext (L.plus x y a b)

theorem squares (a b : ℝ) : sq (L.level a b) = L.meter (a^2) (b^2) := by
  apply Subtype.ext
  change star (L.level a b) * L.level a b = _
  rw [L.self,L.product,← pow_two,← pow_two]
  rfl

theorem scaled (x a b : ℝ) : x • L.meter a b = L.meter (x*a) (x*b) :=
  Subtype.ext (L.rescale a b x)

theorem shared (x y a b : ℝ) :
    mix (L.level x y) (L.level a b) = L.meter (2*x*a) (2*y*b) := by
  apply Subtype.ext
  change star (L.level x y)*L.level a b+star (L.level a b)*L.level x y = L.level _ _
  rw [L.self,L.self,L.product,L.product,L.plus]
  congr 1 <;> ring

end Plate
end Tag

namespace Tag
open Intrinsic.Exchange
open scoped InnerProductSpace ComplexConjugate

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]
open Real
namespace Plate
variable (L : Plate E)

def circuit (b g : ℝ) : Source (Op E) where
  d := L.level (√(b+16*g)) (√(b+g))
  c := L.level (-3*√g) (-6*√g)
  k := L.level (2*√g) (√g)
  B := L.level 1 (-1)
  self := L.self _ _
  invol := by rw [L.product]; norm_num [L.identity]

variable {b g : ℝ} (hb : 0 ≤ b) (hg : 0 < g)
include hb hg

theorem parts :
    (L.circuit b g).arms 1 =
    ⟨L.meter (b+16*g) (b+g),L.meter (9*g) (36*g),
      L.meter (16*g) (4*g),L.meter (-12*g) (12*g)⟩ := by
  have w := Real.sq_sqrt hg.le
  simp only [Source.arms,circuit,L.product,L.squares,L.scaled,L.shared,Real.sq_sqrt
    (show 0 ≤ b+16*g by positivity),Real.sq_sqrt (show 0 ≤ b+g by positivity)]
  congr 2 <;> ring_nf <;> rw [w]

theorem measured :
    ((L.circuit b g).arms 1).all = L.meter (b+29*g) (b+53*g) := by
  rw [L.parts hb hg]
  simp only [Arms.all,Arms.load,L.scaled,L.sum]
  congr 1 <;> ring

theorem source (x : Ray E) :
    (L.circuit b g).actual (ray x) 1 = (ray x).ev (L.level (b+29*g) (b+53*g)) := by
  rw [Source.actual,L.measured hb hg]
  rfl

omit hb in
theorem split (x : Ray E) :
    (L.circuit b g).split (ray x) 1 = 12*g := by
  rw [Source.measured]
  have e : mix (L.circuit b g).c (L.circuit b g).k = L.meter (-12*g) (-12*g) := by
    simp only [circuit,L.shared]
    have w := Real.sq_sqrt hg.le
    congr 1 <;> ring_nf <;> rw [w]
  rw [e]
  change -(ray x).ev (L.level _ _) = _
  rw [L.mean]
  ring

theorem coincidence {x y : Ray E} (h : L.marked x y) :
    (L.circuit b g).actual (ray x) 1 = (L.circuit b g).actual (ray y) 1 := by
  rw [L.source hb hg,L.source hb hg,L.no_split _ _ h]

theorem size (x : Ray E) :
    12*g ≤ (ray x).ev (L.level (b+29*g) (b+53*g)) := by
  let c := L.circuit b g
  have a : c.actual (ray x) 1 = _ := L.source hb hg x
  have e := (le_add_of_nonneg_left ((ray x).positive c.d)).trans
    (c.reserve (ray x) 1 (by norm_num))
  have h : c.split (ray x) 1 = 12*g := L.split hg x
  rw [h,one_mul,abs_of_pos (by positivity),a] at e
  exact e

end Plate
end Tag

namespace Tag
open Intrinsic.Exchange
open scoped InnerProductSpace ComplexConjugate

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]

/-- Instantaneous laboratory data, without a dynamics or a total energy input. -/
structure Reading (E : Type*) [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    [CompleteSpace E] where
  L : Plate E
  x : Ray E
  y : Ray E
  flag : L.marked x y
  b : ℝ
  g : ℝ
  base : 0 ≤ b
  scale : 0 < g

namespace Reading
variable (D : Reading E)
def rig := D.L.circuit D.b D.g
def lab := observe (ray D.x) (ray D.y)
def source := D.rig.actual (ray D.x) 1

def value (B : Bench (Op E)) (d c l z α β : ℝ) :=
  let C := B.channel ((D.rig.arms 1).load d c l z)
  Joint.S (ray D.x) C D.lab α β + Joint.O (ray D.x) C D.lab α β

theorem equal : D.source = D.rig.actual (ray D.y) 1 :=
  D.L.coincidence D.base D.scale D.flag

theorem intensity : 12*D.g ≤ D.source := by
  rw [source,rig,D.L.source D.base D.scale]
  exact D.L.size D.base D.scale D.x

theorem sum (B : Bench (Op E)) (d c l z α β : ℝ) :
    D.value B d c l z α β = D.lab.I :=
  (Joint.formulas _ _ _ _ _).2.2

theorem fraction :
    (D.source-D.b)/D.g = 53-24*Real.sqrt (1-2*D.lab.I) := by
  rw [source,rig,D.L.source D.base D.scale,D.L.infer_mean _ _ D.flag,Plate.inferLevel,lab]
  have a := D.scale
  field_simp
  ring

theorem prediction :
    D.source = D.b+(53-24*Real.sqrt (1-2*D.lab.I))*D.g := by
  exact sub_eq_iff_eq_add'.mp ((div_eq_iff D.scale.ne').mp D.fraction)

theorem interval : 0 ≤ 1-2*D.lab.I := by linarith [(Experiment.bounds D.lab).2]

/-- A reversible test of the calibration. This equivalence uses no
equations of motion and can be applied to two different Hilbert spaces. -/
theorem iff_transfer {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℂ F]
    [CompleteSpace F] (H : Reading F) :
    D.lab.I = H.lab.I ↔ (D.source-D.b)/D.g = (H.source-H.b)/H.g := by
  rw [D.fraction,H.fraction]
  constructor
  · intro h
    rw [h]
  · intro h
    have a : Real.sqrt (1-2*D.lab.I) = Real.sqrt (1-2*H.lab.I) := by linarith
    have b := congrArg (fun x : ℝ => x^2) a
    dsimp only at b
    rw [Real.sq_sqrt D.interval,Real.sq_sqrt H.interval] at b
    linarith

theorem iff_rigid (H : Reading E) (b : D.b = H.b) (g : D.g = H.g) :
    D.lab.I = H.lab.I ↔ D.source = H.source := by
  rw [D.iff_transfer H,b,g,div_left_inj' H.scale.ne',sub_left_inj]

end Reading
end Tag

namespace Tag
open Intrinsic.Exchange
open scoped InnerProductSpace ComplexConjugate

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]

/-- All input functions can vary in proper time. Only one instant
has a specified initial encoding. The rates are level splittings. -/
structure Lab (E : Type*) [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    [CompleteSpace E] (J : Set ℝ) where
  L : Plate E
  b : ℝ → ℝ
  g : ℝ → ℝ
  base : ∀ t ∈ J, 0 ≤ b t
  scale : ∀ t ∈ J, 0 < g t
  op : IsOpen J
  interval : IsPreconnected J
  X : Run (L.generator (fun t => b t+29*g t) (fun t => b t+53*g t)) J
  Y : Run (L.generator (fun t => b t+29*g t) (fun t => b t+53*g t)) J
  first : Flow.closed J X.port
  second : Flow.closed J Y.port
  init : ∃ t ∈ J, L.marked (X.path t) (Y.path t)

namespace Lab
variable {J : Set ℝ} (R : Lab E J) {s t : ℝ}

theorem marked (ht : t ∈ J) : R.L.marked (R.X.path t) (R.Y.path t) := by
  obtain ⟨t₀,h₀,m⟩ := R.init
  exact R.L.persistent (R.L.diagonal _ _ J)
    R.X R.Y R.op R.interval R.first R.second h₀ ht m

def read (t : ℝ) (ht : t ∈ J) : Reading E :=
  ⟨R.L,R.X.path t,R.Y.path t,R.marked ht,R.b t,R.g t,R.base _ ht,R.scale _ ht⟩

theorem gain (hs : s ∈ J) (ht : t ∈ J) :
    (R.read s hs).lab.I = (R.read t ht).lab.I :=
  R.X.gain R.Y R.op R.interval R.first R.second hs ht

theorem law (hs : s ∈ J) (ht : t ∈ J) (B H : Bench (Op E))
    (d c l z x w d' c' l' z' x' w' : ℝ) :
    (R.read s hs).value B d c l z x w =
      (R.read t ht).value H d' c' l' z' x' w' := by
  rw [Reading.sum,Reading.sum,R.gain hs ht]

theorem ratio (hs : s ∈ J) (ht : t ∈ J) :
    ((R.read s hs).source-R.b s)/R.g s = ((R.read t ht).source-R.b t)/R.g t :=
  ((R.read s hs).iff_transfer (R.read t ht)).mp (R.gain hs ht)

theorem fixed (hs : s ∈ J) (ht : t ∈ J) (a : R.b s = R.b t) (d : R.g s = R.g t) :
    (R.read s hs).source = (R.read t ht).source :=
  ((R.read s hs).iff_rigid (R.read t ht) a d).mp (R.gain hs ht)

end Lab
end Tag

namespace Tag
open Intrinsic.Exchange
open scoped InnerProductSpace ComplexConjugate

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]

open Closed Intrinsic Real

/-- The normal field equation is imposed on the measured density.
The volume integral of curvature is computed independently. -/
structure Sphere (E : Type*) [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    [CompleteSpace E] (J : Set ℝ) where
  lab : Lab E J
  a : ℝ → ℝ
  v : ℝ → ℝ
  b : ℝ → ℝ
  g : ℝ → ℝ
  size : ∀ t ∈ J, 0 < a t
  speed : ∀ t ∈ J, HasDerivAt a (v t) t
  levels : ∀ t ∈ J, lab.b t = b (a t) ∧ lab.g t = g (a t)
  normal : ∀ t, ∀ h : t ∈ J,
    3*(1+(v t)^2)/(a t)^2 = (lab.read t h).source/(V*(a t)^3)

namespace Sphere
variable {J : Set ℝ} (U : Sphere E J) {s t G k : ℝ}

def energy (G k : ℝ) := Homogeneous.total G k V 1 U.a U.v

theorem bound (ht : t ∈ J) :
    12*U.g (U.a t) ≤ 3*V*U.a t*(1+(U.v t)^2) := by
  have a := U.size _ ht
  have w := vol
  have n := U.normal t ht
  field_simp at n
  rw [← (U.levels t ht).2]
  refine (U.lab.read t ht).intensity.trans_eq ?_
  linarith

variable (unit : 8*π*G = 1) (hk : 0 ≤ k)
include unit hk

theorem calibrate (ht : t ∈ J) :
    U.energy G k t = (U.lab.read t ht).source := by
  have a := U.size _ ht
  have w := vol
  have n := U.normal t ht
  rw [energy,Homogeneous.identity hk a,unit,div_one,abs_of_pos (by positivity)]
  field_simp at n
  linarith

theorem positive (ht : t ∈ J) : 0 < U.energy G k t := by
  rw [U.calibrate unit hk ht]
  exact (mul_pos (by norm_num) (U.lab.read t ht).scale).trans_le
    (U.lab.read t ht).intensity

/-- The device is addressed only at s, including a possible zero gain. -/
theorem forecast (hs : s ∈ J) (ht : t ∈ J) (B : Bench (Op E))
    (d c l z x w : ℝ) :
    U.energy G k t = U.b (U.a t) +
      (53-24*√(1-2*(U.lab.read s hs).value B d c l z x w))*U.g (U.a t) := by
  rw [U.calibrate unit hk ht,Reading.prediction,Reading.sum,U.lab.gain hs ht]
  rw [← (U.levels t ht).1,← (U.levels t ht).2]
  rfl

theorem transfer (hs : s ∈ J) (ht : t ∈ J) :
    (U.energy G k t-U.b (U.a t))/U.g (U.a t) =
      (U.energy G k s-U.b (U.a s))/U.g (U.a s) := by
  rw [U.calibrate unit hk ht,U.calibrate unit hk hs,← (U.levels t ht).1,
    ← (U.levels t ht).2,← (U.levels s hs).1,← (U.levels s hs).2]
  exact U.lab.ratio ht hs

theorem rigid (hs : s ∈ J) (ht : t ∈ J) (r : U.a s = U.a t) :
    U.energy G k s = U.energy G k t := by
  rw [U.calibrate unit hk hs,U.calibrate unit hk ht]
  apply U.lab.fixed hs ht
  · rw [(U.levels s hs).1,(U.levels t ht).1,r]
  · rw [(U.levels s hs).2,(U.levels t ht).2,r]

end Sphere
end Tag

namespace Tag
open Intrinsic.Exchange
open scoped InnerProductSpace ComplexConjugate

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]

open Closed Intrinsic Real

namespace Sphere
variable {J : Set ℝ} (U : Sphere E J) {s t G k : ℝ}

def signed (t : ℝ) (h : t ∈ J) :=
  2*Real.sqrt (1-2*(U.lab.read t h).lab.I)-1

theorem polarization (ht : t ∈ J) :
    U.signed t ht = 2*U.lab.L.weight (U.lab.X.path t)-1 := by
  unfold signed
  rw [show (U.lab.read t ht).lab =
    observe (ray (U.lab.X.path t)) (ray (U.lab.Y.path t)) from rfl,
    U.lab.L.recover _ _ (U.lab.marked ht)]

variable (unit : 8*π*G = 1) (hk : 0 ≤ k)
include unit hk

theorem load (hs : s ∈ J) (ht : t ∈ J) :
    U.energy G k t = Circuit.load U.b U.g (U.a t) (U.signed s hs) := by
  have v : (U.lab.read t ht).b = _ := (U.levels t ht).1
  have w : (U.lab.read t ht).g = _ := (U.levels t ht).2
  rw [U.calibrate unit hk ht,Reading.prediction,v,w,Circuit.load,signed,U.lab.gain hs ht]
  ring

theorem work (hs : s ∈ J) (ht : t ∈ J) (u : DifferentiableAt ℝ U.b (U.a t))
    (v : DifferentiableAt ℝ U.g (U.a t)) :
    HasDerivAt (U.energy G k)
      (-Circuit.pressure U.b U.g (U.a t) (U.signed s hs) * (3*V*(U.a t)^2*U.v t)) t := by
  have e := (Circuit.virtual (U.size _ ht) u v (U.signed s hs)).comp t (U.speed _ ht)
  rw [mul_assoc] at e
  apply e.congr_of_eventuallyEq
  filter_upwards [U.lab.op.mem_nhds ht] with y hy
  exact U.load unit hk hs hy

end Sphere
end Tag

end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Tag.upper
#print axioms SymmetryOrder.Controller.Tag.exact_gain
#print axioms SymmetryOrder.Controller.Tag.value
#print axioms SymmetryOrder.Controller.Tag.Run.overlap
#print axioms SymmetryOrder.Controller.Tag.Run.gain
#print axioms SymmetryOrder.Controller.Tag.Run.history
#print axioms SymmetryOrder.Controller.Tag.Plate.twice
#print axioms SymmetryOrder.Controller.Tag.Plate.symmetric
#print axioms SymmetryOrder.Controller.Tag.Plate.orthogonal
#print axioms SymmetryOrder.Controller.Tag.Plate.scalar
#print axioms SymmetryOrder.Controller.Tag.Plate.bounds
#print axioms SymmetryOrder.Controller.Tag.Plate.equal
#print axioms SymmetryOrder.Controller.Tag.Plate.amplitude
#print axioms SymmetryOrder.Controller.Tag.Plate.read
#print axioms SymmetryOrder.Controller.Tag.Plate.recover
#print axioms SymmetryOrder.Controller.Tag.Plate.mixed
#print axioms SymmetryOrder.Controller.Tag.Plate.persistent
#print axioms SymmetryOrder.Controller.Tag.Plate.acts
#print axioms SymmetryOrder.Controller.Tag.Plate.self
#print axioms SymmetryOrder.Controller.Tag.Plate.mean
#print axioms SymmetryOrder.Controller.Tag.Plate.reduce
#print axioms SymmetryOrder.Controller.Tag.Plate.diagonal
#print axioms SymmetryOrder.Controller.Tag.Plate.infer_mean
#print axioms SymmetryOrder.Controller.Tag.Plate.no_split
#print axioms SymmetryOrder.Controller.Tag.Plate.product
#print axioms SymmetryOrder.Controller.Tag.Plate.plus
#print axioms SymmetryOrder.Controller.Tag.Plate.identity
#print axioms SymmetryOrder.Controller.Tag.Plate.rescale
#print axioms SymmetryOrder.Controller.Tag.Plate.sum
#print axioms SymmetryOrder.Controller.Tag.Plate.squares
#print axioms SymmetryOrder.Controller.Tag.Plate.scaled
#print axioms SymmetryOrder.Controller.Tag.Plate.shared
#print axioms SymmetryOrder.Controller.Tag.Plate.parts
#print axioms SymmetryOrder.Controller.Tag.Plate.measured
#print axioms SymmetryOrder.Controller.Tag.Plate.source
#print axioms SymmetryOrder.Controller.Tag.Plate.split
#print axioms SymmetryOrder.Controller.Tag.Plate.coincidence
#print axioms SymmetryOrder.Controller.Tag.Plate.size
#print axioms SymmetryOrder.Controller.Tag.Reading.equal
#print axioms SymmetryOrder.Controller.Tag.Reading.intensity
#print axioms SymmetryOrder.Controller.Tag.Reading.sum
#print axioms SymmetryOrder.Controller.Tag.Reading.fraction
#print axioms SymmetryOrder.Controller.Tag.Reading.prediction
#print axioms SymmetryOrder.Controller.Tag.Reading.interval
#print axioms SymmetryOrder.Controller.Tag.Reading.iff_transfer
#print axioms SymmetryOrder.Controller.Tag.Reading.iff_rigid
#print axioms SymmetryOrder.Controller.Tag.Lab.marked
#print axioms SymmetryOrder.Controller.Tag.Lab.gain
#print axioms SymmetryOrder.Controller.Tag.Lab.law
#print axioms SymmetryOrder.Controller.Tag.Lab.ratio
#print axioms SymmetryOrder.Controller.Tag.Lab.fixed
#print axioms SymmetryOrder.Controller.Tag.Sphere.bound
#print axioms SymmetryOrder.Controller.Tag.Sphere.calibrate
#print axioms SymmetryOrder.Controller.Tag.Sphere.positive
#print axioms SymmetryOrder.Controller.Tag.Sphere.forecast
#print axioms SymmetryOrder.Controller.Tag.Sphere.transfer
#print axioms SymmetryOrder.Controller.Tag.Sphere.rigid
#print axioms SymmetryOrder.Controller.Tag.Sphere.polarization
#print axioms SymmetryOrder.Controller.Tag.Sphere.load
#print axioms SymmetryOrder.Controller.Tag.Sphere.work
