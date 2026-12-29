import DriftingArray

/-!
# A joint theorem with different quantum dynamics on different geometries

The controller runs a single two-output law. One hardware protocol
is specified per realized trajectory. A phase at either end is proved
to label the whole trajectory. The inverse of the limiting transport
is not part of the data. The algebra here is a product star ring
with positive algebraic states, including all finite ensembles.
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


namespace Hybrid
/-- An even rule for a signed classical reading. Only pairs that
are both physically available have to be compared. -/
def mirror (X : Set ℝ) (A : Type*) [Ring A] [StarRing A] :
    AddSubgroup (selfAdjoint (X → A)) where
  carrier := {f | ∀ x y : X, |(x:ℝ)| = |(y:ℝ)| → (f:X → A) x = (f:X → A) y}
  zero_mem' := fun _ _ _ => rfl
  add_mem' := by
    intro f g p q x y e
    change (f:X → A) x + (g:X → A) x = (f:X → A) y + (g:X → A) y
    rw [p x y e,q x y e]
  neg_mem' := by
    intro f p x y e
    exact congrArg Neg.neg (p x y e)

def S {X : Set ℝ} (p q : State (X → A)) := (p.trial q).sym (mirror X A)/2
def O {X : Set ℝ} (p q : State (X → A)) := (p.trial q).ord (mirror X A)/2

theorem sum {X : Set ℝ} (p q : State (X → A)) :
    S p q + O p q = (p.trial q).total/2 := by
  rw [S,O,← add_div,Trial.decompose]

/-- Field samples, contact timing and supports are allowed to depend
on the entire realized geometry. Repeated uses of the same geometry
employ the same protocol. -/
structure Family (A : Type*) [CStarAlgebra A] [Nontrivial A] [PartialOrder A]
    [StarOrderedRing A] (u : ℝ) (D : Drive) where
  T : Ticks
  paths : Set Path
  rig : paths → Rig A u
  times : ∀ r, (rig r).T = T
  realized : ∀ r, (rig r).K.path = r
  control : ∀ r, (rig r).K.station D 0
  sealed : ∀ r, (rig r).closed

namespace Family
variable [Nontrivial A] [PartialOrder A] [StarOrderedRing A]
variable {D : Drive} {u : ℝ} (Y : Family A u D)

def phase (t : ℝ) (r : Y.paths) := (Y.rig r).L.phase t 0
def labels (t : ℝ) := Set.range (Y.phase t)

theorem reads (t : ℝ) (r : Y.paths) : Y.phase t r = r.val.a t := by
  rw [phase,LineField.local_phase]
  exact congrArg (fun f : Path => f.a t) (Y.realized r)

theorem runs (r : Y.paths) : D.operates r.val :=
  (Y.realized r) ▸ (Y.rig r).K.identifies (Y.control r)

theorem unique (t : ℝ) : Function.Injective (Y.phase t) := by
  intro r s e
  rw [Y.reads,Y.reads] at e
  exact Subtype.ext (Drive.same (Y.runs r) (Y.runs s) e)

def index (t : ℝ) : Y.paths ≃ Y.labels t :=
  Equiv.ofInjective _ (Y.unique t)

def start := Y.T.stamp 0
def finish := Y.T.stop

def matchEnds := (Y.index Y.start).symm.trans (Y.index Y.finish)

theorem value (t : ℝ) (r : Y.paths) : (Y.index t r).val = r.val.a t := Y.reads _ _

theorem track (r : Y.paths) :
    Y.matchEnds (Y.index Y.start r) = Y.index Y.finish r := by
  simp [matchEnds]

theorem estimates (a : 0 ≤ u) (r : Y.paths) {E : Set ℕ} (hs : E.Finite) :
    let B := Y.rig r
    ∃ K : Set ℕ, K.Finite ∧
      (∃ c : ℝ, 0 < c ∧ ∀ i, ∀ e ∈ K, |(B.port i e).frequency| ≤ c ∧
        |(B.port i e).frequency| * B.rate i e ≤ c) ∧
      ∀ {f g}, Network.sees K f → Network.sees K g → ∀ x ∈ B.D.atSites E, ∀ n,
        B.array.trace f n x = B.array.trace g n x ∧
        (B.array.trace f n).symm x = (B.array.trace g n).symm x :=
  (Y.rig r).strength a (Y.sealed r) hs

variable (a : 0 ≤ u)

def channel (r : Y.paths) : A ≃⋆+* A :=
  let f := (Y.rig r).array.transport a ((Y.rig r).isolated (Y.sealed r))
  ⟨f.toRingEquiv,fun x => map_star f x⟩

def transport : (Y.labels Y.finish → A) ≃⋆+* (Y.labels Y.start → A) :=
  Prediction.Joint.bundle Y.matchEnds (fun x => Y.channel a ((Y.index Y.start).symm x))

theorem operation (f : Y.labels Y.finish → A) (r : Y.paths) :
    Y.transport a f (Y.index Y.start r) = Y.channel a r (f (Y.index Y.finish r)) := by
  change Y.channel a ((Y.index Y.start).symm (Y.index Y.start r))
    (f (Y.matchEnds (Y.index Y.start r))) = _
  rw [Equiv.symm_apply_apply,Y.track]

theorem inversion (f : Y.labels Y.start → A) (r : Y.paths) :
    (Y.transport a).symm f (Y.index Y.finish r) =
      (Y.channel a r).symm (f (Y.index Y.start r)) := by
  have e := Y.operation a ((Y.transport a).symm f) r
  rw [StarRingEquiv.apply_symm_apply] at e
  conv_rhs => rw [e]
  exact ((Y.channel a r).symm_apply_apply _).symm

/-- Forward and reverse convergence at every realized phase, for
arbitrary coordinated time and space cuts. Uniform convergence over
an unbounded population of phases is not claimed. -/
theorem limit (r : Y.paths) {f : ℕ → ℕ → List ℕ} (hf : Network.exhaustive f)
    {b : ℕ → ℕ} (hb : Tendsto b atTop atTop)
    (g : Y.labels Y.finish → A) (d : Y.labels Y.start → A) :
    let U := fun n => (Y.rig r).array.trace (f n) (b n)
    Tendsto (fun n => U n (g (Y.index Y.finish r))) atTop
      (𝓝 (Y.transport a g (Y.index Y.start r))) ∧
    Tendsto (fun n => (U n).symm (d (Y.index Y.start r))) atTop
      (𝓝 ((Y.transport a).symm d (Y.index Y.finish r))) := by
  rw [Y.operation,Y.inversion]
  have h := (Y.rig r).array.simultaneous a ((Y.rig r).isolated (Y.sealed r)) hf hb
  exact ⟨(h _).1,(h _).2⟩

theorem determines (p q : State (Y.labels Y.start → A))
    (h : ∀ b, (p.along (Y.transport a)).ev b = (q.along (Y.transport a)).ev b) :
    ∀ b, p.ev b = q.ev b := by
  intro b
  have e : p.ev (Y.transport a ((Y.transport a).symm b)) =
      q.ev (Y.transport a ((Y.transport a).symm b)) := h ((Y.transport a).symm b)
  rwa [StarRingEquiv.apply_symm_apply] at e

theorem conservation (p q : State (Y.labels Y.start → A)) :
    S p q + O p q =
      S (p.along (Y.transport a)) (q.along (Y.transport a)) +
      O (p.along (Y.transport a)) (q.along (Y.transport a)) := by
  rw [S,O,S,O,← add_div,← add_div]
  exact congrArg (fun z : ℝ => z/2)
    (State.transport p q (Y.transport a) (mirror _ _) (mirror _ _))

end Family
end Hybrid

end Moving
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Moving.Hybrid.sum
#print axioms SymmetryOrder.Controller.Moving.Hybrid.Family.reads
#print axioms SymmetryOrder.Controller.Moving.Hybrid.Family.runs
#print axioms SymmetryOrder.Controller.Moving.Hybrid.Family.unique
#print axioms SymmetryOrder.Controller.Moving.Hybrid.Family.value
#print axioms SymmetryOrder.Controller.Moving.Hybrid.Family.track
#print axioms SymmetryOrder.Controller.Moving.Hybrid.Family.estimates
#print axioms SymmetryOrder.Controller.Moving.Hybrid.Family.operation
#print axioms SymmetryOrder.Controller.Moving.Hybrid.Family.inversion
#print axioms SymmetryOrder.Controller.Moving.Hybrid.Family.limit
#print axioms SymmetryOrder.Controller.Moving.Hybrid.Family.determines
#print axioms SymmetryOrder.Controller.Moving.Hybrid.Family.conservation
