import ClockBranch

/-!
# Three directional rulers and a live quantum record

An affine response to inverse proper lengths uses two virtual
level measurements at each of four settings. Only one
initial scalar constraint is given. The subsequent normal equation,
three spacelike equations, angular action bound and directional
work and energy predictions are conclusions.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false
variable {A : Type*} [CStarAlgebra A]

namespace Rulers
open Real Tag Intrinsic.Exchange

/-- Calibration at rest and increments under three independent deformations. -/
structure Rule where
  b₀ : ℝ
  g₀ : ℝ
  B : Tri
  G : Tri

namespace Rule

variable (F : Rule)

def b (y : Tri) := F.b₀ + inner3 y F.B
def g (y : Tri) := F.g₀ + inner3 y F.G
def value (y : Tri) (z : ℝ) := F.b y+(41-12*z)*F.g y
def slope (z : ℝ) := F.B + (41-12*z) • F.G

def push (y : Tri) (z : ℝ) : Tri :=
  let w := F.slope z
  (Cell.invVol y*y.1*w.1,Cell.invVol y*y.2.1*w.2.1,Cell.invVol y*y.2.2*w.2.2)

def series (b g : ℝ) := axis (b+41*g) (-12*g)

def device : Cell.Coupling :=
  ⟨series F.b₀ F.g₀,series F.B.1 F.G.1,series F.B.2.1 F.G.2.1,series F.B.2.2 F.G.2.2⟩

def spin (z : ℝ) : Tri := (0,0,z)

theorem recover {b d : ℝ} :
    (b+53*d)-(b+29*d) = 24*d ∧
      (53*(b+29*d)-29*(b+53*d))/24 = b := by constructor <;> ring

theorem mean (y : Tri) (z : ℝ) : Cell.cell F.device y (spin z) = F.value y z := by
  simp only [Cell.cell,Cell.K,device,series,axis,Meter.mean,spin,value,b,g,inner3,
    Prod.fst_add,Prod.snd_add,Prod.smul_fst,Prod.smul_snd,smul_eq_mul]
  ring

theorem directions (y : Tri) (z : ℝ) :
    Cell.pressure F.device y (spin z) = F.push y z := by
  ext <;> simp only [Cell.pressure,push,slope,device,series,axis,spin,Meter.mean,inner3,
    Prod.fst_add,Prod.snd_add,Prod.smul_fst,Prod.smul_snd,smul_eq_mul] <;> ring

theorem still (y : Tri) (z : ℝ) :
    turn (Cell.K F.device y).v (spin z) = 0 := by
  ext <;> simp [turn,wedge,Cell.K,series,axis,device,spin]

theorem derivative {y : ℝ → Tri} {t z : ℝ} {d : Tri} (h : HasDerivAt y d t) :
    HasDerivAt (fun s => F.value (y s) z) (inner3 d (F.slope z)) t := by
  have a := dotD h (hasDerivAt_const t F.B)
  have k := dotD h (hasDerivAt_const t F.G)
  convert (a.const_add F.b₀).add ((k.const_add F.g₀).const_mul (41-12*z)) using 1
  simp [inner3,slope]
  ring

end Rule
end Rulers

namespace Rulers
open Real Tag Intrinsic.Exchange

namespace Rule

variable (F : Rule)

/-- Vary the inverse lengths along the tangent corresponding to a
fractional change of proper length. The state is held fixed. -/
theorem virtual {y : Tri} (p : Cell.positive y) (h : Tri) (z : ℝ) :
    HasDerivAt (fun s : ℝ => F.value (y + s • Cell.strain y h) z)
      (-Cell.volume y * inner3 h (F.push y z)) 0 := by
  have d := ((hasDerivAt_id' (0:ℝ)).smul_const (Cell.strain y h)).const_add y
  have v := Cell.npos p
  convert F.derivative (z := z) d using 1
  rw [one_smul,Cell.volume]
  simp only [Cell.strain,inner3,push]
  field_simp
  ring

end Rule

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]
  {J : Set ℝ}

def spinRead (R : Lab E J) (t : ℝ) :=
  2*R.L.weight (R.X.path t)-1

def decode (i : ℝ) := 2*√(1-2*i)-1

theorem measured (R : Lab E J) {s t : ℝ} (hs : s ∈ J) (ht : t ∈ J) :
    decode (R.read s hs).lab.I = spinRead R t := by
  rw [R.gain hs ht,decode,spinRead]
  change 2*√(1-2*(observe (ray (R.X.path t)) (ray (R.Y.path t))).I)-1 = _
  rw [R.L.recover _ _ (R.marked ht)]

theorem allowed (R : Lab E J) (t : ℝ) :
    ball (Rule.spin (spinRead R t)) := by
  obtain ⟨a,b⟩ := R.L.bounds (R.X.path t)
  simp [ball,sq_components,Rule.spin,spinRead]
  exact abs_le.mpr ⟨by linarith,by linarith⟩

/-- Proper-time equations of motion. No stationary source, future
Einstein constraint or conservation law is included in the fields. -/
structure Periods (E : Type*) [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    [CompleteSpace E] (J : Set ℝ) where
  R : Lab E J
  F : Rule
  y : ℝ → Tri
  h : ℝ → Tri
  port : ℝ → Tri
  ready : ∀ t ∈ J, Cell.positive (y t)
  spectroscopy : ∀ t ∈ J, R.b t = F.b (y t) ∧ R.g t = F.g (y t)
  strain : ∀ t ∈ J, HasDerivAt y (Cell.strain (y t) (h t)) t
  law : ∀ t, ∀ ht : t ∈ J, HasDerivAt h
    (Cell.accel (h t) (F.push (y t) (spinRead R t))
      (Cell.invVol (y t)*(R.read t ht).source) + port t) t
  isolated : Flow.closed J port
  initial : ∃ t, ∃ ht : t ∈ J, Cell.pair (h t) = Cell.invVol (y t)*(R.read t ht).source

end Rulers

namespace Rulers
open Real Tag Intrinsic.Exchange

namespace Periods
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]
    {J : Set ℝ} (U : Periods E J) {s t G k : ℝ}

def ref (s : ℝ) (hs : s ∈ J) := decode (U.R.read s hs).lab.I

def state (s : ℝ) (hs : s ∈ J) (t : ℝ) : Cell.Phase :=
  (U.y t,U.h t,Rule.spin (U.ref s hs))

theorem read (hs : s ∈ J) (ht : t ∈ J) :
    U.ref s hs = spinRead U.R t := measured U.R hs ht

theorem value (ht : t ∈ J) :
    (U.R.read t ht).source = U.F.value (U.y t) (spinRead U.R t) := by
  have a : (U.R.read t ht).b = _ := (U.spectroscopy t ht).1
  have b : (U.R.read t ht).g = _ := (U.spectroscopy t ht).2
  rw [Reading.prediction,a,b,Rule.value,← U.read ht ht,ref,decode]
  ring

theorem predict (hs : s ∈ J) (ht : t ∈ J) :
    U.F.value (U.y t) (U.ref s hs) = (U.R.read t ht).source := by
  rw [U.read hs ht,U.value ht]

theorem normal_read (hs : s ∈ J) (ht : t ∈ J) :
    Cell.density U.F.device (U.y t) (Rule.spin (U.ref s hs)) =
      Cell.invVol (U.y t)*(U.R.read t ht).source := by
  rw [Cell.density,U.F.mean,U.predict hs ht]

theorem derivative (hs : s ∈ J) (ht : t ∈ J) :
    HasDerivAt (U.state s hs) (Cell.field U.F.device (U.state s hs t)) t := by
  have k := U.law t ht
  rw [U.isolated _ ht,add_zero,← U.normal_read hs ht,← U.read hs ht,← U.F.directions] at k
  have f := (U.strain t ht).prodMk (k.prodMk (hasDerivAt_const t (Rule.spin (U.ref s hs))))
  simp only [state,Cell.field,U.F.still]
  exact f

theorem physical (hs : s ∈ J) (ht : t ∈ J) : Cell.valid U.F.device (U.state s hs t) := by
  obtain ⟨u,hu,q⟩ := U.initial
  apply Cell.physical (x := U.state s hs) U.R.op U.R.interval (fun _ h => U.derivative hs h)
    (fun _ h => U.ready _ h) hu _ _ ht
  refine ⟨U.ready _ hu,?_,q.trans (U.normal_read hs hu).symm⟩
  change ball (Rule.spin (U.ref s hs))
  rw [U.read hs hu]
  exact allowed U.R u

end Periods
end Rulers

namespace Rulers
open Real Tag Intrinsic.Exchange

namespace Periods
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]
    {J : Set ℝ} (U : Periods E J) {s t G k : ℝ}

theorem pair (hs : s ∈ J) (ht : t ∈ J) :
    Cell.pair (U.h t) = Cell.invVol (U.y t)*U.F.value (U.y t) (U.ref s hs) := by
  have h : Cell.pair (U.h t) = Cell.density U.F.device (U.y t)
      (Rule.spin (U.ref s hs)) := (U.physical hs ht).2.2
  rw [h,Cell.density,U.F.mean]

theorem positive (ht : t ∈ J) : 0 < Cell.pair (U.h t) := by
  let a := U.R.read t ht
  rw [U.pair ht ht,U.predict ht ht]
  exact mul_pos (Cell.npos (U.ready _ ht))
    ((mul_pos (by norm_num : (0:ℝ) < 12) a.scale).trans_le a.intensity)

theorem einstein (hs : s ∈ J) (ht : t ∈ J) :
    let m := U.F.value (U.y t) (U.ref s hs)
    let p := U.F.push (U.y t) (U.ref s hs)
    ∃ d, HasDerivAt U.h d t ∧
      Cell.einstein (U.h t) d = Kasner.Frame.diag (Cell.invVol (U.y t)*m) p.1 p.2.1 p.2.2 := by
  intro m p
  have u := U.law _ ht
  rw [U.isolated _ ht,add_zero,← U.read hs ht,← U.predict hs ht] at u
  exact ⟨_,u,(Cell.equations _ p _ _).mpr ⟨U.pair hs ht,rfl⟩⟩

theorem periods (ht : t ∈ J) :
    HasDerivAt (fun i => (U.y i).1⁻¹) ((U.h t).1/(U.y t).1) t ∧
    HasDerivAt (fun i => (U.y i).2.1⁻¹) ((U.h t).2.1/(U.y t).2.1) t ∧
    HasDerivAt (fun i => (U.y i).2.2⁻¹) ((U.h t).2.2/(U.y t).2.2) t :=
  Cell.periods (U.derivative ht ht) (U.physical ht ht)

theorem work (hs : s ∈ J) (ht : t ∈ J) :
    HasDerivAt (fun r => U.F.value (U.y r) (U.ref s hs))
      (-Cell.volume (U.y t)*inner3 (U.h t) (U.F.push (U.y t) (U.ref s hs))) t := by
  have a := U.F.derivative (z := U.ref s hs) (U.strain t ht)
  have p := Cell.npos (U.ready _ ht)
  convert a using 1
  rw [Cell.volume]
  simp only [inner3,Rule.push,Cell.strain]
  field_simp
  ring

end Periods
end Rulers

namespace Rulers
open Real Tag Intrinsic.Exchange

namespace Periods
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]
    {J : Set ℝ} (U : Periods E J) {s t G k : ℝ}

def total (G k t : ℝ) := Cell.energy G k (U.y t) (U.h t)

def infer (G k t i : ℝ) :=
  Cell.volume (U.y t)*Intrinsic.charge G k
    (Cell.invVol (U.y t)*U.F.value (U.y t) (decode i)) (Cell.excess (U.h t))

theorem forecast (hs : s ∈ J) (ht : t ∈ J) (G k : ℝ) (B : Bench (Op E))
    (d c l z x w : ℝ) :
    let i := (U.R.read s hs).value B d c l z x w
    let y := U.y t
    let h := U.h t
    U.total G k t = U.infer G k t i ∧
    U.total G k t = Intrinsic.spatialLaw G k 1 1 (1/y.1) (1/y.2.1) (1/y.2.2)
      (h.1/y.1) (h.2.1/y.2.1) (h.2.2/y.2.2) 0 := by
  refine ⟨?_,Cell.proper G k (U.ready _ ht) _⟩
  rw [total,Cell.directional,U.pair hs ht,Reading.sum]
  rfl

theorem shear (hs : s ∈ J) (ht : t ∈ J) (unit : 8*π*G = 1) (k : ℝ) :
    let m := U.F.value (U.y t) (U.ref s hs)
    let e := U.total G k t
    let v := Cell.volume (U.y t)
    0 < m ∧ m ≤ e ∧ (e-m)*(e+m+2*k*v) = v^2 * Cell.excess (U.h t) := by
  have w := U.positive ht
  rw [U.pair hs ht] at w
  have p := pos_of_mul_pos_right w (Cell.npos (U.ready _ ht)).le
  have r := Cell.split_energy (U.physical hs ht) unit k
  simp only [state,U.F.mean,abs_of_pos p] at r
  exact ⟨p,r⟩

theorem powered (ht : t ∈ J) (unit : 8*π*G = 1) (k : ℝ) :
    12*U.R.g t ≤ U.total G k t ∧ ‖(U.R.L.level
      (U.R.b t+29*U.R.g t) (U.R.b t+53*U.R.g t))‖ ≤ 53/29*U.total G k t := by
  have u := (U.shear ht ht unit k).2.1
  rw [U.predict ht ht] at u
  let D := U.R.read t ht
  have lower : U.R.b t + 29*U.R.g t ≤ D.source := by
    have w := (D.L.bounds D.x).2
    change D.b+29*D.g ≤ _
    rw [Reading.source,Reading.rig,D.L.source D.base D.scale,D.L.mean]
    nlinarith [mul_le_mul_of_nonneg_right w D.scale.le]
  have a := U.R.base t ht
  have b := U.R.scale t ht
  refine ⟨D.intensity.trans u,?_⟩
  apply (Tag.Sphere.operator_cap U.R.L (show 0 ≤ U.R.b t+29*U.R.g t by positivity)
    (show U.R.b t+29*U.R.g t ≤ U.R.b t+53*U.R.g t by linarith)).trans
  linarith [lower.trans u]

theorem no_rest (ht : t ∈ J) : U.h t ≠ 0 := by
  intro e
  have p := U.positive ht
  simp [e,Cell.pair] at p

end Periods
end Rulers

namespace Rulers
open Real Tag Intrinsic.Exchange

namespace Periods
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]
    {J : Set ℝ} (U : Periods E J) {s t G k : ℝ}

theorem power (hs : s ∈ J) (ht : t ∈ J) (G : ℝ) (hk : 0 ≤ k) :
    let y := U.y t
    let h := U.h t
    let p := U.F.push y (U.ref s hs)
    let d := Cell.accel h p (Cell.pair h)
    HasDerivAt (U.total G k) (Cell.rate G k y h d p) t := by
  have n := Cell.energyD (U.derivative hs ht) (U.physical hs ht) (U.positive ht) hk G
  have e := (U.physical hs ht).2.2
  simp only [state] at e n
  simp only [Cell.field,← e,U.F.directions] at n
  exact n

theorem velocity_bound (ht : t ∈ J) :
    ‖U.R.L.level (U.R.b t+29*U.R.g t) (U.R.b t+53*U.R.g t)‖ ≤
      53/29 * Cell.volume (U.y t) * Cell.pair (U.h t) := by
  have a := U.R.base t ht
  have b := U.R.scale t ht
  rw [U.pair ht ht,U.predict ht ht,Cell.volume,mul_assoc,inv_mul_cancel_left₀
    (Cell.npos (U.ready _ ht)).ne']
  apply (Tag.Sphere.operator_cap U.R.L (show 0 ≤ U.R.b t+29*U.R.g t by positivity)
    (show U.R.b t+29*U.R.g t ≤ U.R.b t+53*U.R.g t by linarith)).trans
  let D := U.R.read t ht
  have l : U.R.b t + 29*U.R.g t ≤ D.source := by
    change D.b+29*D.g ≤ _
    rw [Reading.source,Reading.rig,D.L.source D.base D.scale,D.L.mean]
    nlinarith [mul_le_mul_of_nonneg_right (D.L.bounds D.x).2 D.scale.le]
  change _ ≤ _ * D.source
  linarith

end Periods
end Rulers

namespace Rulers
open Real Tag Intrinsic.Exchange

namespace Periods
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]
    {J : Set ℝ} (U : Periods E J) {s t G k : ℝ}

theorem unique (W : Periods E J) (law : W.F = U.F)
    (hs : s ∈ J) (y : U.y s = W.y s) (h : U.h s = W.h s)
    (e : (U.R.read s hs).lab.I = (W.R.read s hs).lab.I) :
    EqOn U.y W.y J ∧ EqOn U.h W.h J := by
  have a : Flow.motion J (Cell.field U.F.device) (U.state s hs) 0 := by
    intro t ht
    rw [Pi.zero_apply,add_zero]
    exact U.derivative hs ht
  have b : Flow.motion J (Cell.field W.F.device) (W.state s hs) 0 := by
    intro t ht
    rw [Pi.zero_apply,add_zero]
    exact W.derivative hs ht
  rw [law] at b
  have q : U.state s hs s = W.state s hs s := by simp only [state,y,h,ref,e]
  have m := Cell.history U.R.op U.R.interval a b (fun _ _ => rfl) (fun _ _ => rfl) hs q
  exact ⟨fun _ ht => congrArg Prod.fst (m ht),
    fun _ ht => congrArg Prod.fst (congrArg Prod.snd (m ht))⟩

def engine (t : ℝ) :=
  U.R.L.level (U.R.b t+29*U.R.g t) (U.R.b t+53*U.R.g t)
def driver := U.R.L.generator (fun t => U.R.b t+29*U.R.g t) (fun t => U.R.b t+53*U.R.g t)

theorem paths (W : Periods E J) (m : EqOn U.engine W.engine J)
    (X : Run U.driver J) (Y : Run W.driver J)
    (p : Flow.closed J X.port) (q : Flow.closed J Y.port)
    (hs : s ∈ J) (x : X.path s = Y.path s) :
    EqOn X.path Y.path J := by
  let Z : Run U.driver J := {
    path := Y.path
    port := Y.port
    member := fun _ _ => trivial
    step := by
      intro t ht
      change HasDerivAt (fun s => (Y.path s:E)) ((-Complex.I) • U.engine t (Y.path t) + Y.port t) t
      rw [m ht]
      exact Y.step t ht }
  exact X.history Z U.R.op U.R.interval p q hs x

theorem history (W : Periods E J) (law : W.F = U.F) (lab : U.R.L = W.R.L)
    (hs : s ∈ J) (y : U.y s = W.y s) (h : U.h s = W.h s)
    (a : U.R.X.path s = W.R.X.path s) (b : U.R.Y.path s = W.R.Y.path s) :
    EqOn U.y W.y J ∧ EqOn U.h W.h J ∧ EqOn U.engine W.engine J ∧
    EqOn U.R.X.path W.R.X.path J ∧ EqOn U.R.Y.path W.R.Y.path J := by
  have e : (U.R.read s hs).lab.I = (W.R.read s hs).lab.I := by
    simp only [Lab.read,Reading.lab,a,b]
  obtain ⟨r,w⟩ := U.unique W law hs y h e
  have m : EqOn U.engine W.engine J := by
    intro t ht
    rw [engine,engine,(U.spectroscopy _ ht).1,(U.spectroscopy _ ht).2,
      (W.spectroscopy _ ht).1,(W.spectroscopy _ ht).2,r ht,law,lab]
  exact ⟨r,w,m,U.paths W m U.R.X W.R.X U.R.first W.R.first hs a,
    U.paths W m U.R.Y W.R.Y U.R.second W.R.second hs b⟩

end Periods
end Rulers

namespace Rulers
open Real Tag Intrinsic.Exchange

namespace Launch
open scoped InnerProductSpace ComplexConjugate
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]

/-- A common phase and a conditional label, with arbitrary population. -/
structure Pair (E : Type*) [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E] where
  L : Plate E
  X : Ray E
  Y : Ray E
  init : L.marked X Y

def Pair.z (P : Pair E) := 2*P.L.weight P.X-1

abbrev Space := Tri × Tri × ℝ × ℝ

/-- The pressures in this polynomial system are calculated by virtual
displacements. The two last coordinates are accumulated phases. -/
def drift (F : Rule) (z : ℝ) (x : Space) : Space :=
  let y := x.1
  let h := x.2.1
  (Cell.strain y h,Cell.accel h (F.push y z) (Cell.invVol y*F.value y z),
    F.b y+29*F.g y,F.b y+53*F.g y)

theorem regular (F : Rule) (z : ℝ) : ContDiff ℝ 1 (drift F z) := by
  have a : ContDiff ℝ 1 (fun x : Space => Cell.strain x.1 x.2.1) := by
    unfold Cell.strain
    fun_prop
  have w : ContDiff ℝ 1 (fun z : Tri × Tri × ℝ => Cell.accel z.1 z.2.1 z.2.2) := by
    unfold Cell.accel Cell.theta
    fun_prop
  have b : ContDiff ℝ 1 (fun x : Space => F.b x.1) := by unfold Rule.b inner3;fun_prop
  have g : ContDiff ℝ 1 (fun x : Space => F.g x.1) := by unfold Rule.g inner3;fun_prop
  have s : ContDiff ℝ 1 (fun x : Space => x.2.1) := by fun_prop
  have k : ContDiff ℝ 1 (fun x : Space => F.push x.1 z) := by
    unfold Rule.push Cell.invVol
    fun_prop
  have m : ContDiff ℝ 1 (fun x : Space => Cell.invVol x.1*F.value x.1 z) := by
    unfold Rule.value Cell.invVol
    fun_prop
  exact a.prodMk ((w.comp (s.prodMk (k.prodMk m))).prodMk
    ((b.add (contDiff_const.mul g)).prodMk (b.add (contDiff_const.mul g))))

def region (F : Rule) := {x : Space | Cell.positive x.1 ∧ 0 < F.b x.1 ∧ 0 < F.g x.1}

theorem open_region (F : Rule) : IsOpen (region F) := by
  have b : Continuous (fun x : Space => F.b x.1) := by unfold Rule.b inner3;fun_prop
  have g : Continuous (fun x : Space => F.g x.1) := by unfold Rule.g inner3;fun_prop
  have e : IsOpen {x : Space | Cell.positive x.1} := by
    simp only [Cell.positive,Set.setOf_and]
    exact (isOpen_lt continuous_const (by fun_prop)).inter
      ((isOpen_lt continuous_const (by fun_prop)).inter (isOpen_lt continuous_const (by fun_prop)))
  exact e.inter ((isOpen_lt continuous_const b).inter (isOpen_lt continuous_const g))

end Launch
end Rulers

namespace Rulers
open Real Tag Intrinsic.Exchange

namespace Launch
open scoped InnerProductSpace ComplexConjugate
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]

structure Data (P : Pair E) (F : Rule) (s : ℝ) (J : Set ℝ) where
  x : ℝ → Space
  o : IsOpen J
  j : IsPreconnected J
  start : s ∈ J
  domain : ∀ t ∈ J, x t ∈ region F
  motion : ∀ t ∈ J, HasDerivAt x (drift F P.z (x t)) t
  reset : (x s).2.2 = (0,0)
  initial : Cell.pair (x s).2.1 = Cell.invVol (x s).1 * F.value (x s).1 P.z

theorem solve (P : Pair E) (F : Rule) (s : ℝ) (y h : Tri)
    (p : Cell.positive y) (b : 0 < F.b y) (g : 0 < F.g y)
    (a : Cell.pair h = Cell.invVol y * F.value y P.z) :
    ∃ J : Set ℝ, ∃ W : Data P F s J, (W.x s).1 = y ∧ (W.x s).2.1 = h := by
  let k : Space := (y,h,0,0)
  obtain ⟨x,hx,ε,hε,d⟩ := Flow.solve (p := k) (regular F P.z).contDiffAt s
  let I := Ioo (s-ε) (s+ε)
  have m : ∀ t ∈ I, HasDerivAt x (drift F P.z (x t)) t :=
    fun _ z => Flow.remove d (fun _ _ => rfl) z
  have l : s ∈ I := ⟨by linarith,by linarith⟩
  have v : x s ∈ region F := by rw [hx];exact ⟨p,b,g⟩
  have u : I ∩ x ⁻¹' region F ∈ 𝓝 s := inter_mem (isOpen_Ioo.mem_nhds l)
    ((m s l).continuousAt.preimage_mem_nhds ((open_region _).mem_nhds v))
  obtain ⟨α,β,j,w⟩ := mem_nhds_iff_exists_Ioo_subset.mp u
  refine ⟨_,⟨x,isOpen_Ioo,isPreconnected_Ioo,j,fun _ ht => (w ht).2,
    fun t ht => m t (w ht).1,?_,?_⟩,?_,?_⟩
  · rw [hx]
  · rw [hx];exact a
  · change (x s).1 = y
    rw [hx]
  · change (x s).2.1 = h
    rw [hx]

def rot (t : ℝ) := Complex.exp ((-t:ℝ) * Complex.I)

theorem unit (t : ℝ) : ‖rot t‖ = 1 := Complex.norm_exp_ofReal_mul_I _

theorem rate {f : ℝ → ℝ} {a v : ℝ} (h : HasDerivAt f v a) :
    HasDerivAt (fun t => rot (f t)) ((-Complex.I) * (v:ℂ) * rot (f a)) a := by
  convert (h.neg.ofReal_comp.mul_const Complex.I).cexp using 1
  unfold rot
  simp only [Pi.neg_apply]
  push_cast
  ring

end Launch
end Rulers

namespace Rulers
open Real Tag Intrinsic.Exchange

namespace Launch
open scoped InnerProductSpace ComplexConjugate
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]

namespace Data
variable {P : Pair E} {F : Rule} {s : ℝ} {J : Set ℝ}
  (W : Data P F s J) (u : Ray E) {t : ℝ}

def first (t : ℝ) := (W.x t).2.2.1
def second (t : ℝ) := (W.x t).2.2.2

def packet (t : ℝ) :=
  (rot (W.first t)) • (P.L.P u) + (rot (W.second t)) • ((u:E)-P.L.P u)

theorem component (t : ℝ) :
    P.L.P (W.packet u t) = (rot (W.first t)) • P.L.P u := by
  rw [packet,map_add,map_smul,map_smul,map_sub,P.L.twice,sub_self,smul_zero,add_zero]

theorem normalization (t : ℝ) :
    ‖W.packet u t‖ = 1 := by
  have e := norm_add_sq_eq_norm_sq_add_norm_sq_of_inner_eq_zero
    (P.L.P u) ((u:E)-P.L.P u) (𝕜 := ℂ) (P.L.orthogonal _ _)
  rw [add_sub_cancel,u.property] at e
  have h : ⟪rot (W.first t) • P.L.P u,rot (W.second t) • ((u:E)-P.L.P u)⟫_ℂ = 0 := by
    rw [inner_smul_left,inner_smul_right,P.L.orthogonal,mul_zero,mul_zero]
  have a := norm_add_sq_eq_norm_sq_add_norm_sq_of_inner_eq_zero _ _ h
  rw [norm_smul,norm_smul,unit,unit,one_mul,one_mul,← e,← pow_two] at a
  change ‖W.packet u t‖^2 = _ at a
  nlinarith [norm_nonneg (W.packet u t)]

def state (t : ℝ) : Ray E := ⟨W.packet u t,W.normalization u t⟩

theorem live (t : ℝ) : P.L.weight (W.state u t) = P.L.weight u := by
  change ‖P.L.P (W.packet u t)‖^2 = _
  rw [component,norm_smul,unit,one_mul]
  rfl


theorem begins : W.state u s = u := by
  have h : W.first s = 0 := congrArg Prod.fst W.reset
  have g : W.second s = 0 := congrArg Prod.snd W.reset
  apply Subtype.ext
  change W.packet u s = (u:E)
  simp [packet,h,g,rot]

theorem step (ht : t ∈ J) :
    let y := (W.x t).1
    HasDerivAt (W.packet u)
      ((-Complex.I) • P.L.level (F.b y+29*F.g y) (F.b y+53*F.g y) (W.packet u t)) t := by
  intro y
  have a : HasDerivAt W.first (F.b y+29*F.g y) t :=
    fstD (sndD (sndD (W.motion _ ht)))
  have b : HasDerivAt W.second (F.b y+53*F.g y) t :=
    sndD (sndD (sndD (W.motion _ ht)))
  convert ((rate a).smul_const (P.L.P u)).add
    ((rate b).smul_const ((u:E)-P.L.P u)) using 1
  rw [P.L.acts,W.component,packet]
  push_cast
  module

end Data
end Launch
end Rulers

namespace Rulers
open Real Tag Intrinsic.Exchange

namespace Launch
open scoped InnerProductSpace ComplexConjugate
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]

namespace Data
variable {P : Pair E} {F : Rule} {s : ℝ} {J : Set ℝ}
  (W : Data P F s J) (u : Ray E) {t : ℝ}

def run : Run (P.L.generator (fun t => F.b (W.x t).1+29*F.g (W.x t).1)
    (fun t => F.b (W.x t).1+53*F.g (W.x t).1)) J where
  path := W.state u
  port _ := 0
  member _ _ := trivial
  step t h := by rw [add_zero];exact W.step u h

def lab : Lab E J where
  L := P.L
  b t := F.b (W.x t).1
  g t := F.g (W.x t).1
  base t h := (W.domain t h).2.1.le
  scale t h := (W.domain t h).2.2
  op := W.o
  interval := W.j
  X := W.run P.X
  Y := W.run P.Y
  first _ _ := rfl
  second _ _ := rfl
  init := ⟨s,W.start,by
    change P.L.marked (W.state P.X s) (W.state P.Y s)
    rw [W.begins,W.begins]
    exact P.init⟩

theorem sign (t : ℝ) : spinRead W.lab t = P.z :=
  congrArg (fun d => 2*d-1) (W.live P.X t)

theorem match_probe (ht : t ∈ J) :
    (W.lab.read t ht).source = F.value (W.x t).1 P.z := by
  have d := (measured W.lab ht ht).trans (W.sign t)
  rw [Reading.prediction,Rule.value,← d]
  change F.b (W.x t).1 + _ * F.g (W.x t).1 = _
  unfold decode
  ring

theorem ticking (ht : t ∈ J) :
    HasDerivAt (fun u => W.second u - W.first u) (24*F.g (W.x t).1) t ∧
    0 < 24*F.g (W.x t).1 := by
  have h := sndD (sndD (W.motion t ht))
  refine ⟨?_,mul_pos (by norm_num) (W.domain t ht).2.2⟩
  convert (sndD h).sub (fstD h) using 1
  simp only [drift]
  ring

def labWorld : Periods E J where
  R := W.lab
  F := F
  y t := (W.x t).1
  h t := (W.x t).2.1
  port _ := 0
  ready t h := (W.domain t h).1
  spectroscopy _ _ := ⟨rfl,rfl⟩
  strain t h := fstD (W.motion t h)
  law t h := by
    rw [W.sign,W.match_probe h,add_zero]
    exact fstD (sndD (W.motion t h))
  isolated _ _ := rfl
  initial := ⟨s,W.start,by rw [W.match_probe W.start];exact W.initial⟩

end Data
end Launch
end Rulers

namespace Rulers
open Real Tag Intrinsic.Exchange

namespace Launch
open scoped InnerProductSpace ComplexConjugate
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]

def seed : Pair Fork.Three.H :=
  let q := Fork.Three.initial
  ⟨q.L,q.u,q.v,q.tag⟩

theorem balanced : seed.z = 0 := by
  change 2*Fork.Three.initial.L.weight Fork.Three.initial.u-1 = _
  rw [Fork.Three.initial.equal]
  norm_num

def aff : Rule := ⟨9/10,1/25,(1,2,3),(1/100,2/100,3/100)⟩
def y₀ : Tri := (1,1,1)
def h₀ : Tri := (1,2,3)

theorem initial :
    aff.b y₀ = 69/10 ∧ aff.g y₀ = 1/10 ∧
    aff.value y₀ seed.z = 11 ∧ aff.push y₀ seed.z = (141/100,141/50,423/100) ∧
    Cell.pair h₀ = 11 ∧ Cell.excess h₀ = 52/5 := by
  rw [balanced,Cell.unequal]
  norm_num [Rule.push,Rule.value,Rule.b,Rule.g,inner3,Rule.slope,
    Cell.pair,Cell.invVol,aff,y₀,h₀]

theorem triaxial :
    ∃ J : Set ℝ, ∃ W : Data seed aff 0 J, (W.x 0).1 = y₀ ∧ (W.x 0).2.1 = h₀ := by
  apply solve seed aff
  · norm_num [Cell.positive,y₀]
  · rw [initial.1];norm_num
  · rw [initial.2.1];norm_num
  · rw [initial.2.2.1,initial.2.2.2.2.1]
    norm_num [Cell.invVol,y₀]

theorem power {G : ℝ} (unit : 8*π*G = 1) :
    let p := aff.push y₀ seed.z
    let r := Cell.rate G 0 y₀ h₀ (Cell.accel h₀ p (Cell.pair h₀)) p
    Cell.energy G 0 y₀ h₀ = √(657/5) ∧
    r = -(61029/250)/√(657/5) := by
  dsimp only
  rw [Cell.rate,Cell.directional,Intrinsic.charge,unit,Intrinsic.response,Cell.forceRate]
  have v : Cell.volume y₀ = 1 := by norm_num [Cell.volume,Cell.invVol,y₀]
  rw [initial.2.2.2.1,v,initial.2.2.2.2.1,initial.2.2.2.2.2]
  norm_num [Cell.accel,Cell.power,Cell.change,Cell.products,Cell.theta,Cell.drift,
    Cell.pair,h₀,inner3]
  field_simp
  norm_num [Real.sq_sqrt]

end Launch
end Rulers

namespace Rulers
open Real Tag Intrinsic.Exchange

namespace Launch
open scoped InnerProductSpace ComplexConjugate
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]

/-- In an actual solution the source and the curvature integral
differ, even at the level of first derivatives. -/
theorem unequal {G : ℝ} (unit : 8*π*G = 1) :
    ∃ J : Set ℝ, ∃ U : Periods Fork.Three.H J, ∃ o : (0:ℝ) ∈ J,
      U.y 0 = y₀ ∧ U.h 0 = h₀ ∧ (U.R.read 0 o).lab.I = 3/8 ∧
      (U.R.read 0 o).source = 11 ∧ U.total G 0 0 = √(657/5) ∧
      HasDerivAt (fun t => U.F.value (U.y t) (U.ref 0 o)) (-(987/50)) 0 ∧
      HasDerivAt (U.total G 0) (-(61029/250)/√(657/5)) 0 := by
  obtain ⟨J,W,y,h⟩ := triaxial
  let U := W.labWorld
  have o : (0:ℝ) ∈ J := W.start
  have a : U.y 0 = y₀ := y
  have d : U.h 0 = h₀ := h
  have e : U.ref 0 o = seed.z := (U.read o o).trans (W.sign 0)
  have f : U.F = aff := rfl
  refine ⟨J,U,o,a,d,?_,?_,?_,?_,?_⟩
  · let R := U.R.read 0 o
    have q : R.L.weight R.x = 1/2 := by
      have u : 2*R.L.weight R.x-1 = 0 := (W.sign 0).trans balanced
      linarith
    change (observe (ray R.x) (ray R.y)).I = _
    rw [R.L.read _ _ R.flag,q]
    norm_num
  · rw [← U.predict o o,f,e,a]
    exact initial.2.2.1
  · rw [Periods.total,a,d]
    exact (power unit).1
  · rw [e,f]
    have w := U.work o o
    rw [a,d,e,f,initial.2.2.2.1] at w
    norm_num [Cell.volume,Cell.invVol,y₀,h₀,inner3] at w
    exact w
  · have w := U.power o o G (show (0:ℝ) ≤ 0 from le_rfl)
    dsimp only at w
    rw [a,d,e,f,(power unit).2] at w
    exact w

end Launch
end Rulers

namespace Rulers
open Real Tag Intrinsic.Exchange

namespace Periods
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]
    {J : Set ℝ} (U : Periods E J) {s t G k : ℝ}

/-- A strictly anisotropic reading separates the apparatus contribution
from the total. Its measured excess determines the calibration parameter. -/
theorem calibrator (hs : s ∈ J) (ht : t ∈ J) (unit : 8*π*G = 1)
    (a : 0 < Cell.excess (U.h t)) (k : ℝ) :
    let m := U.F.value (U.y t) (U.ref s hs)
    let v := Cell.volume (U.y t)
    let r := U.total G k t
    m < r ∧ k = (v^2*Cell.excess (U.h t)-(r-m)*(r+m))/(2*v*(r-m)) := by
  intro m v r
  obtain ⟨_,b,c⟩ := U.shear hs ht unit k
  have p : 0 < v := inv_pos.mpr (Cell.npos (U.ready _ ht))
  have q : m < r := b.lt_of_ne (by
    intro h
    have w : 0 < v^2*Cell.excess (U.h t) := mul_pos (sq_pos_of_pos p) a
    change (r-m)*(r+m+2*k*v) = _ at c
    change m = r at h
    rw [h,sub_self,zero_mul] at c
    exact w.ne' c.symm)
  refine ⟨q,(eq_div_iff (mul_pos (mul_pos (by norm_num) p) (sub_pos.mpr q)).ne').mpr ?_⟩
  change (r-m)*(r+m+2*k*v) = _ at c
  linear_combination c

theorem separate (ht : t ∈ J) (unit : 8*π*G = 1)
    (a : 0 < Cell.excess (U.h t)) :
    Function.Injective (fun k => U.total G k t) := by
  intro k l e
  have x := (U.calibrator ht ht unit a k).2
  have y := (U.calibrator ht ht unit a l).2
  change U.total G k t = U.total G l t at e
  rw [e] at x
  exact x.trans y.symm

end Periods
end Rulers

namespace Rulers
open Real Tag Intrinsic.Exchange

open Intrinsic MeasureTheory
open scoped ENNReal

/-- A continuum of marked material elements. The local laboratories
have no exchange between their record sectors; this is additional
structure beyond isolation of their union. A density of zero permits
vacuum. No spatial integral appears in the input. -/
structure Survey (E X V : Type*) [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    [CompleteSpace E] [MeasurableSpace X] (J : Set ℝ) where
  rods : Intrinsic.Rulers X V
  element : X → Lab E J
  base : (X → V → ℝ) → X → ℝ
  step : (X → V → ℝ) → X → ℝ
  density : (X → V → ℝ) → X → ℝ
  present : ∀ t ∈ J, ∀ x, 0 ≤ density (rods.length t) x
  G : ℝ
  newton : 0 < G
  vacuum : ℝ
  spectrum : ∀ t ∈ J, ∀ x, (element x).b t = base (rods.length t) x ∧
    (element x).g t = step (rods.length t) x
  constraint : ∀ t, ∀ h : t ∈ J, ∀ x,
    trace3 (rods.measured t x) = vacuum +
      (8*π*G)*density (rods.length t) x*((element x).read t h).source

namespace Survey
variable {E X V : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    [CompleteSpace E] [MeasurableSpace X] {J : Set ℝ} (D : Survey E X V J) {s t : ℝ}

def label (s : ℝ) (h : s ∈ J) (x : X) := ((D.element x).read s h).lab.I

def prediction (i : X → ℝ) (t : ℝ) (x : X) :=
  D.base (D.rods.length t) x + (53-24*√(1-2*i x))*D.step (D.rods.length t) x

def normal (i : X → ℝ) (t : ℝ) (x : X) :=
  D.vacuum + (8*π*D.G)*D.density (D.rods.length t) x*D.prediction i t x

def panel (i : X → ℝ) (k t : ℝ) (x : X) :=
  ENNReal.ofReal (charge D.G k (D.normal i t x) (spread (D.rods.measured t x)))

def reading (i : X → ℝ) (k t : ℝ) := bulk (D.rods.measure t) (D.panel i k t)

theorem signal (hs : s ∈ J) (ht : t ∈ J) : D.label s hs = D.label t ht :=
  funext (fun x => (D.element x).gain hs ht)

theorem source (hs : s ∈ J) (ht : t ∈ J) (x : X) :
    D.prediction (D.label s hs) t x = ((D.element x).read t ht).source := by
  rw [prediction,D.signal hs ht,Reading.prediction]
  have a := D.spectrum _ ht x
  simp only [Lab.read,a.1,a.2,label]

theorem trace (hs : s ∈ J) (ht : t ∈ J) (x : X) :
    D.normal (D.label s hs) t x = trace3 (D.rods.measured t x) := by
  rw [normal,D.source hs ht,D.constraint t ht x]

theorem local_value (hs : s ∈ J) (ht : t ∈ J) (k : ℝ) :
    D.panel (D.label s hs) k t = D.rods.localValue D.G k t := by
  funext x
  rw [panel,D.trace hs ht]
  rfl

theorem total (hs : s ∈ J) (ht : t ∈ J) (k : ℝ) :
    D.reading (D.label s hs) k t = D.rods.total D.G k t := by
  rw [reading,D.local_value hs ht]
  rfl

end Survey
end Rulers

namespace Rulers
open Real Tag Intrinsic.Exchange

open Intrinsic MeasureTheory
open scoped ENNReal

namespace Survey
variable {E X V : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    [CompleteSpace E] [MeasurableSpace X] {J : Set ℝ} (D : Survey E X V J) {s t : ℝ}

/-- Every marked direction has zero rate, throughout an interval. -/
def atRest := ∀ t ∈ J, ∀ x v, HasDerivAt (fun u => D.rods.length u x v) 0 t

theorem stationary (o : IsOpen J) (j : IsPreconnected J) (h : D.atRest) :
    D.rods.fixed J :=
  fun _ hs _ ht x v => Flow.steady o j (fun _ e => h _ e x v) hs ht

theorem static (o : IsOpen J) (j : IsPreconnected J) (h : D.atRest)
    (hs : s ∈ J) (ht : t ∈ J) (k : ℝ) :
    D.reading (D.label s hs) k s = D.reading (D.label s hs) k t ∧
      D.rods.total D.G k s = D.rods.total D.G k t := by
  have fixed := D.stationary o j h
  have a : D.rods.length s = D.rods.length t := by
    funext x v
    exact fixed s hs t ht x v
  obtain ⟨m,b⟩ := D.rods.rigid o fixed hs ht
  have q : D.reading (D.label s hs) k s = D.reading (D.label s hs) k t := by
    rw [reading,reading,m]
    apply congrArg (bulk _)
    funext x
    simp only [panel,normal,prediction,a,b]
  exact ⟨q,(D.total hs hs k).symm.trans (q.trans (D.total hs ht k))⟩

theorem scan {Y : Type*} [MeasurableSpace Y]
    (hs : s ∈ J) (ht : t ∈ J) (k : ℝ) {ν : Measure Y} {u : Y → X}
    {r : Register Y} (v : Measurable u)
    (h : covers ν u (D.rods.measure t)) (c : Cells ν r)
    (m : Measurable (D.rods.localValue D.G k t)) :
    r (D.panel (D.label s hs) k t ∘ u) = D.rods.total D.G k t := by
  rw [D.local_value hs ht]
  exact Intrinsic.scan v h c m

theorem finite (hs : s ∈ J) (ht : t ∈ J) {k : ℝ} (a : 0 ≤ k)
    (m : Measurable (Tails.first (D.rods.measured t))) :
    D.reading (D.label s hs) k t < ⊤ ↔
      Tails.finite (D.rods.measure t) (fun x => |D.normal (D.label s hs) t x|) ∧
      Tails.finite (D.rods.measure t) (Tails.second (D.rods.measured t) k) := by
  have e : D.normal (D.label s hs) t = fun x => trace3 (D.rods.measured t x) :=
    funext (D.trace hs ht)
  rw [D.total hs ht,e]
  exact Tails.iff_finite _ _ D.newton a m

end Survey
end Rulers

namespace Rulers
open Real Tag Intrinsic.Exchange

namespace Boundary

open Fork Intrinsic Intrinsic.Spherical
open MeasureTheory
open scoped ENNReal
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]
    (P : Preparation E)

/-- One powered unit has proper volume L at the reference geometry.
The spectrum is varied at a fixed preparation. -/
def L := 3*Closed.V
theorem size : 0 < L := mul_pos (by norm_num) Closed.vol

def reading (t : ℝ) := (still.lab P).read t trivial

def virtual (t r : ℝ) :=
  let b := (reading P t).b*r
  let g := (reading P t).g*r
  (P.L.circuit b g).actual (ray (reading P t).x) 1

theorem load (t : ℝ) : (reading P t).source = L := by
  change ((still.lab P).read t trivial).source = _
  rw [still.load P,still.energy,(stationary t).1,(stationary t).2.1]
  simp [L]

theorem fraction (t : ℝ) {r : ℝ} (hr : 0 < r) :
    virtual P t r = L*r := by
  let R := reading P t
  have a := R.base
  have b := R.scale
  have f : (ray R.x).ev (P.L.level (R.b+29*R.g) (R.b+53*R.g)) = L :=
    (R.L.source a b R.x).symm.trans (load P t)
  rw [P.L.mean] at f
  change (P.L.circuit (R.b*r) (R.g*r)).actual (ray R.x) 1 = _
  rw [P.L.source (by positivity) (by positivity),P.L.mean]
  linear_combination r*f

theorem axial (t : ℝ) : HasDerivAt (virtual P t) L 1 := by
  have f : HasDerivAt (fun r => L*r) L 1 := by
    simpa using (hasDerivAt_id' (1:ℝ)).const_mul L
  apply f.congr_of_eventuallyEq
  filter_upwards [lt_mem_nhds (show (0:ℝ) < 1 by norm_num)] with r hr
  exact fraction P t hr

theorem active (t : ℝ) :
    (reading P t).lab.I = 3/8 ∧ 0 < deriv still.clock t ∧
    (reading P t).rig.split (ray (reading P t).x) 1 = 12*(reading P t).g ∧
    (reading P t).source = (reading P t).rig.actual (ray (reading P t).y) 1 :=
  ⟨still.signal P t,(still.pace t).deriv.symm ▸
    mul_pos (by norm_num) (still.calibrated t).2,
    (reading P t).L.split (reading P t).scale _,(reading P t).equal⟩

end Boundary
end Rulers

namespace Rulers
open Real Tag Intrinsic.Exchange

namespace Boundary

open Fork Intrinsic Intrinsic.Spherical
open MeasureTheory
open scoped ENNReal
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]
    (P : Preparation E)

/-- Uniform cells on the connected cylinder of unit areal radius.
Only the axial length enters the level curves. -/
theorem cylinder_test (t c : ℝ) {k G : ℝ} (u : 8*π*G = 1) (hk : 0 ≤ k)
    {d : Register ℝ} (h : Cells volume d) :
    let a := L/(4*π)
    let ρ := (reading P t).source/L
    let p := -deriv (virtual P t) 1/L
    let q := -deriv (fun _ : ℝ => virtual P t 1) 1/L
    0 < a ∧ 4*π*a = L ∧ ρ = 1 ∧ p = -1 ∧ q = 0 ∧
    (cylinder 1 c).einstein = Jet.block ρ 0 0 p q ∧
    (cylinder 1 c).speeds = 0 ∧
    (reading P t).lab.I = 3/8 ∧ 0 < deriv still.clock t ∧
    d (fun _ => ENNReal.ofReal (lineCost G k 1)) = ⊤ := by
  have b := size
  have hg : 0 < G := pos_of_mul_pos_right (u.symm ▸ zero_lt_one)
    (show 0 ≤ 8*π by positivity)
  dsimp only
  rw [load,(axial P t).deriv,deriv_const,neg_zero,zero_div,div_self b.ne',
    neg_div,div_self b.ne']
  have e := (Intrinsic.Spherical.field 1 c).1
  norm_num at e
  exact ⟨by positivity,mul_div_cancel₀ _ (by positivity),rfl,rfl,rfl,e,
    (Intrinsic.Spherical.field 1 c).2.1,(active P t).1,(active P t).2.1,
    divergent (by norm_num) hg hk h⟩

/-- In a flat torus every fractional length change has the same
pressure. Here the vacuum term is Λ = -1 in the normal equation. -/
theorem torus_test (t : ℝ) {k G : ℝ} (u : 8*π*G = 1) (hk : 0 ≤ k)
    {X : Type*} [MeasurableSpace X] (μ : Measure X) {d : Register X} (h : Cells μ d) :
    let ρ := (reading P t).source/L
    let p := -deriv (virtual P t) 1/L
    let Λ := (-1:ℝ)
    ρ = 1 ∧ p = -1 ∧
    Cell.einstein 0 0 = Kasner.Frame.diag (ρ+Λ) (p-Λ) (p-Λ) (p-Λ) ∧
    (reading P t).lab.I = 3/8 ∧ 0 < deriv still.clock t ∧
    d (fun _ => ENNReal.ofReal (Intrinsic.density G k (gauss 0 0))) = 0 := by
  have b := size
  have hg : 0 < G := pos_of_mul_pos_right (u.symm ▸ zero_lt_one)
    (show 0 ≤ 8*π by positivity)
  dsimp only
  rw [load,(axial P t).deriv,div_self b.ne',neg_div,div_self b.ne']
  refine ⟨rfl,rfl,?_,(active P t).1,(active P t).2.1,flat μ h hg hk⟩
  rw [Cell.components]
  norm_num [Cell.theta,sq_components,Cell.pair]

end Boundary
end Rulers

end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Rulers.Rule.recover
#print axioms SymmetryOrder.Controller.Rulers.Rule.mean
#print axioms SymmetryOrder.Controller.Rulers.Rule.directions
#print axioms SymmetryOrder.Controller.Rulers.Rule.still
#print axioms SymmetryOrder.Controller.Rulers.Rule.derivative
#print axioms SymmetryOrder.Controller.Rulers.Rule.virtual
#print axioms SymmetryOrder.Controller.Rulers.measured
#print axioms SymmetryOrder.Controller.Rulers.allowed
#print axioms SymmetryOrder.Controller.Rulers.Periods.read
#print axioms SymmetryOrder.Controller.Rulers.Periods.value
#print axioms SymmetryOrder.Controller.Rulers.Periods.predict
#print axioms SymmetryOrder.Controller.Rulers.Periods.normal_read
#print axioms SymmetryOrder.Controller.Rulers.Periods.derivative
#print axioms SymmetryOrder.Controller.Rulers.Periods.physical
#print axioms SymmetryOrder.Controller.Rulers.Periods.pair
#print axioms SymmetryOrder.Controller.Rulers.Periods.positive
#print axioms SymmetryOrder.Controller.Rulers.Periods.einstein
#print axioms SymmetryOrder.Controller.Rulers.Periods.periods
#print axioms SymmetryOrder.Controller.Rulers.Periods.work
#print axioms SymmetryOrder.Controller.Rulers.Periods.forecast
#print axioms SymmetryOrder.Controller.Rulers.Periods.shear
#print axioms SymmetryOrder.Controller.Rulers.Periods.powered
#print axioms SymmetryOrder.Controller.Rulers.Periods.no_rest
#print axioms SymmetryOrder.Controller.Rulers.Periods.power
#print axioms SymmetryOrder.Controller.Rulers.Periods.velocity_bound
#print axioms SymmetryOrder.Controller.Rulers.Periods.unique
#print axioms SymmetryOrder.Controller.Rulers.Periods.paths
#print axioms SymmetryOrder.Controller.Rulers.Periods.history
#print axioms SymmetryOrder.Controller.Rulers.Launch.regular
#print axioms SymmetryOrder.Controller.Rulers.Launch.open_region
#print axioms SymmetryOrder.Controller.Rulers.Launch.solve
#print axioms SymmetryOrder.Controller.Rulers.Launch.unit
#print axioms SymmetryOrder.Controller.Rulers.Launch.rate
#print axioms SymmetryOrder.Controller.Rulers.Launch.Data.component
#print axioms SymmetryOrder.Controller.Rulers.Launch.Data.normalization
#print axioms SymmetryOrder.Controller.Rulers.Launch.Data.live
#print axioms SymmetryOrder.Controller.Rulers.Launch.Data.begins
#print axioms SymmetryOrder.Controller.Rulers.Launch.Data.step
#print axioms SymmetryOrder.Controller.Rulers.Launch.Data.sign
#print axioms SymmetryOrder.Controller.Rulers.Launch.Data.match_probe
#print axioms SymmetryOrder.Controller.Rulers.Launch.Data.ticking
#print axioms SymmetryOrder.Controller.Rulers.Launch.balanced
#print axioms SymmetryOrder.Controller.Rulers.Launch.initial
#print axioms SymmetryOrder.Controller.Rulers.Launch.triaxial
#print axioms SymmetryOrder.Controller.Rulers.Launch.power
#print axioms SymmetryOrder.Controller.Rulers.Launch.unequal
#print axioms SymmetryOrder.Controller.Rulers.Periods.calibrator
#print axioms SymmetryOrder.Controller.Rulers.Periods.separate
#print axioms SymmetryOrder.Controller.Rulers.Survey.signal
#print axioms SymmetryOrder.Controller.Rulers.Survey.source
#print axioms SymmetryOrder.Controller.Rulers.Survey.trace
#print axioms SymmetryOrder.Controller.Rulers.Survey.local_value
#print axioms SymmetryOrder.Controller.Rulers.Survey.total
#print axioms SymmetryOrder.Controller.Rulers.Survey.stationary
#print axioms SymmetryOrder.Controller.Rulers.Survey.static
#print axioms SymmetryOrder.Controller.Rulers.Survey.scan
#print axioms SymmetryOrder.Controller.Rulers.Survey.finite
#print axioms SymmetryOrder.Controller.Rulers.Boundary.size
#print axioms SymmetryOrder.Controller.Rulers.Boundary.load
#print axioms SymmetryOrder.Controller.Rulers.Boundary.fraction
#print axioms SymmetryOrder.Controller.Rulers.Boundary.axial
#print axioms SymmetryOrder.Controller.Rulers.Boundary.active
#print axioms SymmetryOrder.Controller.Rulers.Boundary.cylinder_test
#print axioms SymmetryOrder.Controller.Rulers.Boundary.torus_test
