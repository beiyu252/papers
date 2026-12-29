import Carriers

/-!
# Causal and quantum signals on both ends of a moving tube

Stations may have either sign. The only spatial discreteness condition
on stations is local finiteness. We derive a proper causal gauge,
local generator estimates and history recovery for each field.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false
variable {A : Type*} [CStarAlgebra A]

namespace Moving
open Real Intrinsic Intrinsic.Spherical
open Cylinder (N)


open Network

structure Rods where
  loc : ℕ → ℝ
  few : ∀ a b, {v | loc v ∈ Icc a b}.Finite
  foot : ℕ → Set ℕ
  small : ∀ e, (foot e).Finite
  localLinks : ∀ v, {e | v ∈ foot e}.Finite
  left : ℕ → ℝ
  right : ℕ → ℝ
  width : ∀ e, left e < right e
  sits : ∀ e v, v ∈ foot e → loc v ∈ Icc (left e) (right e)

namespace Rods
variable (W : Rods) (R : Path) (T : Ticks)

def scale := (R.segment (T.stamp 0) T.stop).choose

theorem scale_pos : 0 < scale R T := (R.segment (T.stamp 0) T.stop).choose_spec.1

theorem monotone : StrictMono Cylinder.arc :=
  strictMono_of_deriv_pos (fun x => by rw [(Cylinder.slope x).deriv];exact one_div_pos.mpr (Cylinder.pos x))

def G : Layout where
  foot := W.foot
  small := W.small
  localLinks := W.localLinks
  delay e := (Cylinder.arc (W.right e) - Cylinder.arc (W.left e))/scale R T
  pos e := div_pos (sub_pos.mpr (monotone (W.width e))) (scale_pos R T)

theorem delay (i e : ℕ)
    (b : R.signal (T.stamp i) (T.stamp (i+1)) (W.left e) (W.right e) ∨
      R.signal (T.stamp i) (T.stamp (i+1)) (W.right e) (W.left e)) :
    (W.G R T).delay e ≤ T.step i := by
  have h := (R.segment (T.stamp 0) T.stop).choose_spec.2
  have p := h _ _ (T.mono (Nat.zero_le i)) (T.mono (Nat.le_succ i)) (T.before _)
  have m : dist (Cylinder.arc (W.right e)) (Cylinder.arc (W.left e)) ≤
      scale R T * T.step i := by
    rcases b with k|k
    · rw [dist_comm]
      exact p _ _ k
    · exact p _ _ k
  change (_-_)/scale R T ≤ _
  rw [div_le_iff₀ (scale_pos R T),mul_comm]
  rw [Real.dist_eq] at m
  exact (le_abs_self _).trans m

theorem proper : (W.G R T).witness (fun v => |Cylinder.arc (W.loc v)|/scale R T) := by
  have a := scale_pos R T
  constructor
  · intro z
    obtain ⟨hi,d⟩ := eventually_atTop.1 (Cylinder.both.1.eventually
      (eventually_gt_atTop (z*scale R T)))
    obtain ⟨lo,b⟩ := eventually_atBot.1 (Cylinder.both.2.eventually
      (eventually_lt_atBot (-(z*scale R T))))
    refine (W.few lo hi).subset ?_
    intro v hv
    have p := abs_le.mp ((div_le_iff₀ a).mp hv)
    exact ⟨le_of_not_gt (fun e => (b _ e.le).not_ge p.1),
      le_of_not_gt (fun e => (d _ e.le).not_ge p.2)⟩
  · intro e v hv w hw
    have b := W.sits e v hv
    have h := W.sits e w hw
    change _ ≤ _ + (_-_)/scale R T
    rw [← add_div,div_le_div_iff_of_pos_right a]
    have d := abs_sub_abs_le_abs_sub (Cylinder.arc (W.loc w)) (Cylinder.arc (W.loc v))
    have u : |Cylinder.arc (W.loc w) - Cylinder.arc (W.loc v)| ≤
        Cylinder.arc (W.right e) - Cylinder.arc (W.left e) := by
      rw [abs_le]
      constructor <;> linarith only [monotone.monotone b.1,monotone.monotone b.2,
        monotone.monotone h.1,monotone.monotone h.2]
    linarith

theorem secure : (W.G R T).covered := (W.G R T).test (W.proper R T)

end Rods

variable [Nontrivial A] [PartialOrder A] [StarOrderedRing A]

structure Rig (A : Type*) [CStarAlgebra A] [Nontrivial A] [PartialOrder A]
    [StarOrderedRing A] (u : ℝ) where
  L : LineField A
  K : Carriers L
  W : Rods
  T : Ticks
  D : Local A
  port : ℕ → ℕ → Contact A u
  material : ∀ n e, L.load (T.stamp n) (W.left e) = Material.sample (port n e)
  rods : ∀ n e, (port n e).cell.volume = (port 0 e).cell.volume
  rate : ℕ → ℕ → ℝ
  clock : ∀ n e, ∃ t ∈ Icc (T.stamp n) (T.stamp (n+1)),
    ∃ x ∈ Icc (W.left e) (W.right e), rate n e = L.r t x
  tick : ∀ i e, (port i e).h = rate i e * T.step i
  area : ℕ → ℕ → Set ℕ
  sits : ∀ i e, area i e ⊆ W.foot e
  matching : ∀ i e j, e ≠ j → Disjoint (area i e) (area i j)
  support : ∀ i e, (port i e).source.B ∈ D.atSites (area i e)
  crosses : ∀ i e U x, x ∈ D.atSites U →
    star (port i e).pulse * x * (port i e).pulse ∉ D.atSites U →
    K.path.signal (T.stamp i) (T.stamp (i+1)) (W.left e) (W.right e) ∨
    K.path.signal (T.stamp i) (T.stamp (i+1)) (W.right e) (W.left e)

namespace Rig
variable {u : ℝ} (Y : Rig A u)

def closed := ∀ n e, (Y.port n e).port = 0

theorem mass (n e : ℕ) :
    (Y.port n e).cell.mass = (Y.port 0 e).cell.volume := by
  have a := (Y.L.read (Y.T.stamp n) (Y.W.left e)).1
  rw [Y.material] at a
  change (Y.port n e).source.actual (Y.port n e).state u / (Y.port n e).cell.volume = 1 at a
  rw [(Y.port n e).normal,div_eq_iff (Y.port n e).cell.size.ne',one_mul] at a
  exact a.trans (Y.rods n e)

theorem act (a : 0 ≤ u) (h : Y.closed) (n e : ℕ) :
    ave (Y.port n e).state (sq (Y.port n e).source.d)/2 +
      (1+u)*|(Y.port n e).frequency| ≤ (Y.port 0 e).cell.volume := by
  have b : 0 ≤ (Y.L.load (Y.T.stamp n) (Y.W.left e)).u := by rw [Y.material];exact a
  have d := Y.L.control _ _ b
  rw [Y.material] at d
  rw [(Y.port n e).zero_input (h n e),← Y.rods n e]
  exact d

theorem positive (i e : ℕ) : 0 < Y.rate i e := by
  obtain ⟨t,_,x,_,a⟩ := Y.clock i e
  rw [a]
  exact Y.L.positive _ _

def cap (e : ℕ) :=
  1 + (|Y.W.left e|+|Y.W.right e|) + Y.T.peak (fun t => |Y.L.a t|)

theorem estimate (i e : ℕ) : Y.rate i e ≤ Y.cap e := by
  obtain ⟨t,b,x,d,r⟩ := Y.clock i e
  have u := Y.T.maximum Y.L.time_deriv.continuous.abs.continuousOn
    (Material.Timeline.included _ _ b)
  have p : |x| ≤ |Y.W.left e|+|Y.W.right e| := by
    rw [abs_le]
    constructor <;> linarith [d.1,d.2,le_abs_self (Y.W.right e),neg_le_abs (Y.W.left e),
      abs_nonneg (Y.W.right e),abs_nonneg (Y.W.left e)]
  have w : N x ≤ 1 + |x| := by
    apply le_of_sq_le_sq _ (by positivity)
    rw [Cylinder.square,add_sq,sq_abs]
    linarith [abs_nonneg x]
  rw [r,Y.L.lapse]
  have a : N (x-Y.L.a t) ≤ N x + |Y.L.a t| := Y.K.path.upper t x
  unfold cap
  linarith only [p,w,u,a]

def tag (e : ℕ) : Pointer.Certificate Y.T (fun j => Y.port j e) := by
  refine .elastic (fun n => ?_)
  have h := Elastic.Response.test _ _ _ (by norm_num)
    (Y.L.lower (Y.T.stamp n) (Y.W.left e)) _ _ _ _
    (Y.L.tensor _ _) (Y.L.cone _ _)
  rw [Y.material] at h
  exact ⟨_,h⟩

def array : Network.Array A u where
  G := Y.W.G Y.K.path Y.T
  D := Y.D
  T := Y.T
  port := Y.port
  log := Y.tag
  area := Y.area
  sits := Y.sits
  matching := Y.matching
  support := Y.support
  signal i e _ _ hx ha := Y.W.delay _ _ _ _ (Y.crosses i e _ _ hx ha)
  N := Y.rate
  future := Y.positive
  tick := Y.tick
  source e _ := (Y.port 0 e).cell.volume
  lapse e _ := Y.cap e
  regular _ := ⟨continuousOn_const,continuousOn_const⟩
  reads n e := (Y.mass n e).le
  mean := Y.estimate

theorem isolated (h : Y.closed) : Y.array.isolated :=
  ⟨Y.W.secure _ _,h⟩

theorem strength (a : 0 ≤ u) (h : Y.closed)
    {S : Set ℕ} (hs : S.Finite) :
    ∃ K : Set ℕ, K.Finite ∧
      (∃ c : ℝ, 0 < c ∧ ∀ i, ∀ e ∈ K, |(Y.port i e).frequency| ≤ c ∧
        |(Y.port i e).frequency| * Y.rate i e ≤ c) ∧
      ∀ {f g}, sees K f → sees K g → ∀ x ∈ Y.D.atSites S, ∀ n,
        (Y.array).trace f n x = (Y.array).trace g n x ∧
        ((Y.array).trace f n).symm x = ((Y.array).trace g n).symm x :=
  (Y.array).strength a (Y.isolated h) hs

theorem history (a : 0 ≤ u) (h : Y.closed)
    {f : ℕ → ℕ → List ℕ} (hf : exhaustive f) {b : ℕ → ℕ} (hb : Tendsto b atTop atTop) :
    ∃ F : Approx A, (∀ n, F.model n = (Y.array).trace (f n) (b n)) ∧
      F.pull = ((Y.array).system a (Y.isolated h)).pull ∧
      Function.Bijective F.pull ∧ determines F.pull ∧ F.preserved :=
  (Y.array).conservation a (Y.isolated h) hf hb

end Rig

end Moving
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Moving.Rods.scale_pos
#print axioms SymmetryOrder.Controller.Moving.Rods.monotone
#print axioms SymmetryOrder.Controller.Moving.Rods.delay
#print axioms SymmetryOrder.Controller.Moving.Rods.proper
#print axioms SymmetryOrder.Controller.Moving.Rods.secure
#print axioms SymmetryOrder.Controller.Moving.Rig.mass
#print axioms SymmetryOrder.Controller.Moving.Rig.act
#print axioms SymmetryOrder.Controller.Moving.Rig.positive
#print axioms SymmetryOrder.Controller.Moving.Rig.estimate
#print axioms SymmetryOrder.Controller.Moving.Rig.isolated
#print axioms SymmetryOrder.Controller.Moving.Rig.strength
#print axioms SymmetryOrder.Controller.Moving.Rig.history
