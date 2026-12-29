import StressField

/-!
# Recovery without a readable pointer or a clock bias

The field uses the complete anisotropic stress and a local experiment
on the speed of a transverse disturbance. Only the exterior test and
closed contacts enter the definition of isolation. Local boundedness,
finite dependence, a common limiting isomorphism and two-state score
conservation follow for each fixed installation.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false
variable {A : Type*} [CStarAlgebra A]

namespace Elastic
open Real

open Network Material
variable [Nontrivial A] [PartialOrder A] [StarOrderedRing A]

/-- A powered network with prescribed elastic response. -/
structure Machine (A : Type*) [CStarAlgebra A] [Nontrivial A] [PartialOrder A]
    [StarOrderedRing A] (u q : ℝ) where
  B : Medium A q
  W : Wiring
  T : Ticks
  D : Local A
  port : ℕ → ℕ → Contact A u
  material : ∀ n e, B.S (T.stamp n) (W.left e) = sample (port n e)
  rods : ∀ n e, (port n e).cell.volume = (port 0 e).cell.volume
  rate : ℕ → ℕ → ℝ
  clock : ∀ n e, ∃ t ∈ Icc (T.stamp n) (T.stamp (n+1)),
    ∃ x ∈ Icc (W.left e) (W.right e), rate n e = (B.R.slice t).N x
  tick : ∀ i e, (port i e).h = rate i e * T.step i
  area : ℕ → ℕ → Set ℕ
  sits : ∀ i e, area i e ⊆ W.foot e
  matching : ∀ i e j, e ≠ j → Disjoint (area i e) (area i j)
  support : ∀ i e, (port i e).source.B ∈ D.atSites (area i e)
  crosses : ∀ i e U x, x ∈ D.atSites U →
    star (port i e).pulse * x * (port i e).pulse ∉ D.atSites U →
    B.R.flight T i (W.left e) (W.right e) ∨ B.R.flight T i (W.right e) (W.left e)

namespace Machine
variable {u q : ℝ} (L : Machine A u q)

def sealed := L.B.R.capture ∧ ∀ n e, (L.port n e).port = 0

theorem law : L.B.R.fields q := (L.B.R.solve L.B.coupled).1

theorem balance (n e : ℕ) :
    linear (L.port n e).source (L.port n e).state u = 0 := by
  have r := L.B.fitted (L.T.stamp n) (L.W.nn e)
  rw [L.material] at r
  exact r

theorem bound (a : 0 ≤ u) (n e : ℕ) :
    ave (L.port n e).state (sq (L.port n e).source.d)/2 +
      (1+u)*|(L.port n e).source.split (L.port n e).state u| ≤
        (L.port 0 e).cell.volume := by
  have h : 0 ≤ (L.B.S (L.T.stamp n) (L.W.left e)).u := by
    rw [L.material]
    exact a
  have r := L.B.control (L.T.stamp n) (L.W.nn e) h
  rw [L.material] at r
  rw [← L.rods n e]
  exact r

def certificate (e : ℕ) : Pointer.Certificate L.T (fun j => L.port j e) := by
  refine .elastic (fun n => ?_)
  have h := L.B.physical (L.T.stamp n) (L.W.nn e)
  rw [L.material] at h
  exact ⟨_,h⟩

def install : Installation A u q where
  R := L.B.R
  W := L.W
  T := L.T
  D := L.D
  S := L.B.S
  timeGradient := L.B.g
  frame := L.B.c
  tensor := L.B.coupled
  port := L.port
  pointer := L.certificate
  material := L.material
  rods := L.rods
  rate := L.rate
  clock := L.clock
  tick := L.tick
  area := L.area
  sits := L.sits
  matching := L.matching
  support := L.support
  crosses := L.crosses

theorem exponent (h : L.sealed) : 2 ≤ q := L.B.threshold.mp h.1

def net (h : L.sealed) := L.install.network (L.exponent h)

theorem isolated (h : L.sealed) : (L.net h).isolated :=
  L.install.isolated (L.exponent h) h.2

theorem strength (a : 0 ≤ u) (h : L.sealed)
    {S : Set ℕ} (hs : S.Finite) :
    ∃ K : Set ℕ, K.Finite ∧
      (∃ c : ℝ, 0 < c ∧ ∀ i, ∀ e ∈ K, |(L.port i e).frequency| ≤ c ∧
        |(L.port i e).frequency| * L.rate i e ≤ c) ∧
      ∀ {f g}, sees K f → sees K g → ∀ x ∈ L.D.atSites S, ∀ n,
        (L.net h).trace f n x = (L.net h).trace g n x ∧
        ((L.net h).trace f n).symm x = ((L.net h).trace g n).symm x :=
  (L.net h).strength a (L.isolated h) hs

theorem history (a : 0 ≤ u) (h : L.sealed)
    {f : ℕ → ℕ → List ℕ} (hf : exhaustive f) {b : ℕ → ℕ} (hb : Tendsto b atTop atTop) :
    ∃ F : Approx A, (∀ n, F.model n = (L.net h).trace (f n) (b n)) ∧
      F.pull = ((L.net h).system a (L.isolated h)).pull ∧
      Function.Bijective F.pull ∧ determines F.pull ∧ F.preserved :=
  (L.net h).conservation a (L.isolated h) hf hb

theorem past (a : 0 ≤ u) (h : L.sealed) (p r : State A)
    (e : agree ((L.net h).system a (L.isolated h)).pull p r)
    (earlier : A →⋆ₐ[ℝ] A) (x : selfAdjoint A) :
    p.ev (earlier x) = r.ev (earlier x) :=
  (L.net h).past a (L.isolated h) p r e earlier x

theorem strength_at (a : 0 ≤ u) (h : L.sealed) (n e : ℕ) :
    |(L.port n e).frequency| ≤
      ((L.port 0 e).cell.volume - ave (L.port n e).state (sq (L.port n e).source.d)/2)/(1+u) := by
  rw [(L.port n e).zero_input (h.2 n e),le_div_iff₀ (by positivity),mul_comm]
  exact le_sub_iff_add_le'.mpr (L.bound a n e)

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]
    (a : 0 ≤ u) (h : L.sealed) (j : A →⋆ₐ[ℝ] Intrinsic.Exchange.Op E)
    (Q : Bench A) (n e : ℕ) (r l : ℝ)

def reader : Decoder A E where
  u := u
  passive := a
  link := L.net h
  closed := L.isolated h
  interface := j
  bench := Q
  step := n
  edge := e
  weights _ := 1
  bias := r
  gain := l

theorem read (D : Tag.Reading E) :
    (L.reader a h j Q n e r l).signal D = (Network.Port.problem j D.x D.y).I :=
  (L.reader a h j Q n e r l).transmit D

theorem source (D : Tag.Reading E) :
    Network.estimate D.b D.g ((L.reader a h j Q n e r l).signal D) = D.source ↔
      Network.Port.sufficient j D.x D.y :=
  (L.reader a h j Q n e r l).exact_source D

end Machine

end Elastic
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Elastic.Machine.law
#print axioms SymmetryOrder.Controller.Elastic.Machine.balance
#print axioms SymmetryOrder.Controller.Elastic.Machine.bound
#print axioms SymmetryOrder.Controller.Elastic.Machine.exponent
#print axioms SymmetryOrder.Controller.Elastic.Machine.isolated
#print axioms SymmetryOrder.Controller.Elastic.Machine.strength
#print axioms SymmetryOrder.Controller.Elastic.Machine.history
#print axioms SymmetryOrder.Controller.Elastic.Machine.past
#print axioms SymmetryOrder.Controller.Elastic.Machine.strength_at
#print axioms SymmetryOrder.Controller.Elastic.Machine.read
#print axioms SymmetryOrder.Controller.Elastic.Machine.source
