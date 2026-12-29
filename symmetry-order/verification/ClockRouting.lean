import MaterialLaw

/-!
# From the field equation to local force and recovery

The clock comparison is obtained from the central spatial gradient on
the measured time slab. A link that carries a detectable action must
allow a causal crossing. The delays, upper source and lapse profiles,
local rate bounds and inverse dynamics are derived.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false
variable {A : Type*} [CStarAlgebra A]

namespace Material
open Real Intrinsic Intrinsic.Spherical Directional.Berger Index

namespace Timeline
variable (R : Timeline) {q : ℝ}

def central (T : Ticks) := T.peak (fun t => (R.slice t).v 0)
def C (T : Ticks) := factor (R.central T)

theorem C_pos (T : Ticks) : 0 < R.C T :=
  lt_trans (by norm_num) (factor_gt (T.positive _).le)

theorem envelope {T : Ticks} (f : R.fields q) (p : 2 ≤ q) {x t : ℝ}
    (hx : 0 ≤ x) (ht : t ∈ T.span) :
    (R.slice t).N x ≤ R.C T * ruler x :=
  (R.slice t).moderate (f t) p hx (T.maximum R.center.continuousOn ht)

def marker (T : Ticks) (x : ℝ) := distance x/R.C T

theorem rate (T : Ticks) {x : ℝ} (hx : 0 ≤ x) :
    HasDerivAt (R.marker T) (1/(R.C T*ruler x)) x := by
  simpa only [div_div,mul_comm (ruler x)] using (distance_deriv hx).div_const (R.C T)

theorem grows (T : Ticks) : Tendsto (R.marker T) atTop atTop :=
  distant.atTop_div_const (R.C_pos T)

theorem strict (T : Ticks) : StrictMonoOn (R.marker T) (Ici 0) := by
  apply strictMonoOn_of_deriv_pos (convex_Ici 0)
  · intro x hx
    exact (R.rate T hx).continuousAt.continuousWithinAt
  · intro x hx
    rw [(R.rate T (interior_subset hx)).deriv]
    exact one_div_pos.mpr (mul_pos (R.C_pos T) (ruler_pos (interior_subset hx)))

def flight (T : Ticks) (i : ℕ) (a b : ℝ) :=
  ∃ x v : ℝ → ℝ, x (T.stamp i) = a ∧ x (T.stamp (i+1)) = b ∧
    ∀ t ∈ Icc (T.stamp i) (T.stamp (i+1)), 0 ≤ x t ∧
      HasDerivWithinAt x (v t) (Icc (T.stamp i) (T.stamp (i+1))) t ∧
      -((R.slice t).N (x t))^2 + v t ^ 2 ≤ 0

theorem included (T : Ticks) (i : ℕ) : Icc (T.stamp i) (T.stamp (i+1)) ⊆ T.span :=
  fun _ h => ⟨(T.stamp_mem _).1.trans h.1,h.2.trans (T.stamp_mem _).2⟩

theorem project {T : Ticks} (f : R.fields q) (p : 2 ≤ q)
    {n : ℕ} {a b : ℝ} (h : R.flight T n a b) :
    dist (R.marker T a) (R.marker T b) ≤ T.step n := by
  obtain ⟨x,v,rfl,rfl,w⟩ := h
  apply Cone.time
  refine ⟨R.marker T ∘ x,fun t => 1/(R.C T*ruler (x t))*v t,
    fun _ => 1,fun _ => 1,rfl,rfl,?_⟩
  intro t ht
  obtain ⟨k,d,g⟩ := w t ht
  refine ⟨(R.rate T k).comp_hasDerivWithinAt _ d,one_pos,le_rfl,?_⟩
  have u : |v t| ≤ (R.slice t).N (x t) := by
    apply le_of_sq_le_sq _ ((R.slice t).future _ k).le
    rw [sq_abs]
    linarith only [g]
  have a := mul_pos (R.C_pos T) (ruler_pos k)
  rw [one_mul,Real.norm_eq_abs,abs_mul,abs_of_pos (one_div_pos.mpr a),
    one_div,inv_mul_le_iff₀ a,mul_one]
  exact u.trans (R.envelope f p k (included T n ht))

end Timeline

open Network

/-- A discrete set of stations in the radial direction. Multiple
sites can have the same radius. A link spans a nonzero interval. -/
structure Wiring where
  place : ℕ → ℝ
  far : Tendsto place atTop atTop
  foot : ℕ → Set ℕ
  small : ∀ e, (foot e).Finite
  localLinks : ∀ v, {e | v ∈ foot e}.Finite
  left : ℕ → ℝ
  right : ℕ → ℝ
  nn : ∀ e, 0 ≤ left e
  width : ∀ e, left e < right e
  sits : ∀ e v, v ∈ foot e → place v ∈ Icc (left e) (right e)

namespace Wiring
variable (W : Wiring) (R : Timeline) (T : Ticks)

def layout : Layout where
  foot := W.foot
  small := W.small
  localLinks := W.localLinks
  delay e := R.marker T (W.right e) - R.marker T (W.left e)
  pos e := sub_pos.mpr (R.strict T (W.nn _) ((W.nn _).trans (W.width e).le) (W.width e))

theorem measured : (W.layout R T).witness (R.marker T ∘ W.place) := by
  constructor
  · intro b
    obtain ⟨n,h⟩ := eventually_atTop.1
      (((R.grows T).comp W.far).eventually (eventually_gt_atTop b))
    exact (finite_lt_nat n).subset fun v e => lt_of_not_ge (fun h0 => (h v h0).not_ge e)
  · intro e v hv w hw
    have a := W.sits e v hv
    have b := W.sits e w hw
    have d := (R.strict T).monotoneOn (W.nn e) ((W.nn e).trans a.1) a.1
    have l := (R.strict T).monotoneOn ((W.nn e).trans b.1) ((W.nn e).trans (W.width e).le) b.2
    change R.marker T (W.place w) ≤ R.marker T (W.place v)+
      (R.marker T (W.right e) - R.marker T (W.left e))
    linarith only [d,l]

theorem cover : (W.layout R T).covered := (W.layout R T).test (W.measured R T)

theorem use {n e : ℕ} {q : ℝ} (h : R.fields q) (p : 2 ≤ q)
    (a : R.flight T n (W.left e) (W.right e) ∨ R.flight T n (W.right e) (W.left e)) :
    (W.layout R T).delay e ≤ T.step n := by
  have b : dist (R.marker T (W.right e)) (R.marker T (W.left e)) ≤ T.step n := by
    rcases a with k|k
    · rw [dist_comm]
      exact R.project h p k
    · exact R.project h p k
  rw [Real.dist_eq] at b
  exact (le_abs_self _).trans b

end Wiring

open Network
variable [Nontrivial A] [PartialOrder A] [StarOrderedRing A]

def sample {u : ℝ} (p : Contact A u) : Sample A :=
  ⟨p.source,p.state,u,p.cell.volume,p.cell.size⟩

/-- All times are recorded relative to the central clock. At each
contact a proper-time factor is sampled on the spacetime cell. The
source at the left station is the very same powered apparatus. -/
structure Installation (A : Type*) [CStarAlgebra A] [Nontrivial A] [PartialOrder A]
    [StarOrderedRing A] (u q : ℝ) where
  R : Timeline
  W : Wiring
  T : Ticks
  D : Local A
  S : ℝ → ℝ → Sample A
  timeGradient : ℝ → ℝ → ℝ
  frame : ℝ → ℝ → ℝ
  tensor : R.coupled q S timeGradient frame
  port : ℕ → ℕ → Contact A u
  pointer : ∀ e, Pointer.Certificate T (fun i => port i e)
  material : ∀ n e, S (T.stamp n) (W.left e) = sample (port n e)
  rods : ∀ n e, (port n e).cell.volume = (port 0 e).cell.volume
  rate : ℕ → ℕ → ℝ
  clock : ∀ n e, ∃ t ∈ Icc (T.stamp n) (T.stamp (n+1)),
    ∃ x ∈ Icc (W.left e) (W.right e), rate n e = (R.slice t).N x
  tick : ∀ i e, (port i e).h = rate i e * T.step i
  area : ℕ → ℕ → Set ℕ
  sits : ∀ i e, area i e ⊆ W.foot e
  matching : ∀ i e j, e ≠ j → Disjoint (area i e) (area i j)
  support : ∀ i e, (port i e).source.B ∈ D.atSites (area i e)
  crosses : ∀ i e U x, x ∈ D.atSites U →
    star (port i e).pulse * x * (port i e).pulse ∉ D.atSites U →
    R.flight T i (W.left e) (W.right e) ∨ R.flight T i (W.right e) (W.left e)

theorem ordered {x y : ℝ} (p : 0 ≤ x) (h : x ≤ y) : ruler x ≤ ruler y := by
  have v : 0 ≤ 1+log (1+x) := by linarith [log_nonneg (show 1 ≤ 1+x by linarith)]
  unfold ruler
  gcongr
  linarith

namespace Installation
variable {u q : ℝ} (L : Installation A u q)

theorem field : L.R.fields q := (L.R.solve L.tensor).1

theorem mass (n e : ℕ) :
    (L.port n e).cell.mass = (L.port 0 e).cell.volume := by
  have a := (L.R.solve L.tensor).2 (L.T.stamp n) _ (L.W.nn e)
  rw [L.material] at a
  change (L.port n e).source.actual (L.port n e).state u / (L.port n e).cell.volume = 1 at a
  rw [(L.port n e).normal,div_eq_iff (L.port n e).cell.size.ne',one_mul] at a
  exact a.trans (L.rods n e)

theorem positive (n e : ℕ) : 0 < L.rate n e := by
  obtain ⟨t,_,x,w,b⟩ := L.clock n e
  rw [b]
  exact (L.R.slice t).future _ ((L.W.nn e).trans w.1)

theorem estimate (p : 2 ≤ q) (n e : ℕ) :
    L.rate n e ≤ L.R.C L.T * ruler (L.W.right e) := by
  obtain ⟨t,h,x,w,b⟩ := L.clock n e
  have d := (L.W.nn e).trans w.1
  rw [b]
  exact (L.R.envelope L.field p d (Timeline.included _ _ h)).trans
    (mul_le_mul_of_nonneg_left (ordered d w.2) (L.R.C_pos _).le)

def network (p : 2 ≤ q) : Network.Array A u where
  G := L.W.layout L.R L.T
  D := L.D
  T := L.T
  port := L.port
  log := L.pointer
  area := L.area
  sits := L.sits
  matching := L.matching
  support := L.support
  signal i e _ _ hx ha := L.W.use _ _ L.field p (L.crosses i e _ _ hx ha)
  N := L.rate
  future := L.positive
  tick := L.tick
  source e _ := (L.port 0 e).cell.volume
  lapse e _ := L.R.C L.T * ruler (L.W.right e)
  regular _ := ⟨continuousOn_const,continuousOn_const⟩
  reads n e := (L.mass n e).le
  mean := L.estimate p

def closed := ∀ n e, (L.port n e).port = 0

theorem isolated (p : 2 ≤ q) (h : L.closed) : (L.network p).isolated :=
  ⟨L.W.cover _ _,h⟩

theorem strength (a : 0 ≤ u) (p : 2 ≤ q) (h : L.closed)
    {S : Set ℕ} (hs : S.Finite) :
    ∃ K : Set ℕ, K.Finite ∧
      (∃ c : ℝ, 0 < c ∧ ∀ i, ∀ e ∈ K, |(L.port i e).frequency| ≤ c ∧
        |(L.port i e).frequency| * L.rate i e ≤ c) ∧
      ∀ {f g}, sees K f → sees K g → ∀ x ∈ L.D.atSites S, ∀ n,
        (L.network p).trace f n x = (L.network p).trace g n x ∧
        ((L.network p).trace f n).symm x = ((L.network p).trace g n).symm x :=
  (L.network p).strength a (L.isolated p h) hs

theorem history (a : 0 ≤ u) (p : 2 ≤ q) (h : L.closed)
    {f : ℕ → ℕ → List ℕ} (hf : exhaustive f) {b : ℕ → ℕ} (hb : Tendsto b atTop atTop) :
    ∃ F : Approx A, (∀ n, F.model n = (L.network p).trace (f n) (b n)) ∧
      F.pull = ((L.network p).system a (L.isolated p h)).pull ∧
      Function.Bijective F.pull ∧ determines F.pull ∧ F.preserved :=
  (L.network p).conservation a (L.isolated p h) hf hb

end Installation

end Material
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Material.Timeline.C_pos
#print axioms SymmetryOrder.Controller.Material.Timeline.envelope
#print axioms SymmetryOrder.Controller.Material.Timeline.rate
#print axioms SymmetryOrder.Controller.Material.Timeline.grows
#print axioms SymmetryOrder.Controller.Material.Timeline.strict
#print axioms SymmetryOrder.Controller.Material.Timeline.included
#print axioms SymmetryOrder.Controller.Material.Timeline.project
#print axioms SymmetryOrder.Controller.Material.Wiring.measured
#print axioms SymmetryOrder.Controller.Material.Wiring.cover
#print axioms SymmetryOrder.Controller.Material.Wiring.use
#print axioms SymmetryOrder.Controller.Material.ordered
#print axioms SymmetryOrder.Controller.Material.Installation.field
#print axioms SymmetryOrder.Controller.Material.Installation.mass
#print axioms SymmetryOrder.Controller.Material.Installation.positive
#print axioms SymmetryOrder.Controller.Material.Installation.estimate
#print axioms SymmetryOrder.Controller.Material.Installation.isolated
#print axioms SymmetryOrder.Controller.Material.Installation.strength
#print axioms SymmetryOrder.Controller.Material.Installation.history
