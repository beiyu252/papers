import HybridHistory

/-!
# Symmetry as a restriction on detectors

A mirror reading cannot distinguish two opposite geometric phases.
An arbitrary quantum test in each allowed fibre is still available.
The optimal split is computed from two independent prediction games.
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
variable {X : Set ℝ} (x y : X) (p q : State A)

def atPhase (x : X) (p : State A) : State (X → A) where
  ev := p.ev.comp (Pi.evalAddMonoidHom _ x)
  unit := p.unit
  positive f := p.positive (f x)

theorem eval (b : X → A) : (atPhase x p).ev b = p.ev (b x) := rfl

def atom (f : selfAdjoint (X → A)) (x : X) : selfAdjoint A :=
  ⟨(f:X → A) x,congrFun f.property x⟩

def flat (X : Set ℝ) (b : selfAdjoint A) : selfAdjoint (X → A) :=
  ⟨fun _ => (b:A), funext fun _ => b.property⟩

def criterion (x : X) (A : Type*) [Ring A] [StarRing A] :
    selfAdjoint (X → A) :=
  ⟨fun z => if z = x then 1 else -1,by
    change star (fun z : X => if z = x then (1:A) else -1) = _
    funext z
    simp [apply_ite star]⟩

def line (x : X) (A : Type*) [Ring A] [StarRing A] :
    selfAdjoint (X → A) :=
  ⟨fun z => if |(z:ℝ)| = |(x:ℝ)| then 1 else -1,by
    change star (fun z : X => if |(z:ℝ)| = |(x:ℝ)| then (1:A) else -1) = _
    funext z
    simp [apply_ite star]⟩

theorem win (b : selfAdjoint (X → A)) (u : (b:X → A) x = 1) (v : (b:X → A) y = -1) :
    ((atPhase x p).trial (atPhase y q)).gain b = 1 := by
  change 2 * ((p.ev ((b:X → A) x) - q.ev ((b:X → A) y))/2) -
    (p.ev ((b:X → A) x * (b:X → A) x) + q.ev ((b:X → A) y * (b:X → A) y))/2 = _
  rw [u,v]
  simp [p.unit,q.unit]
  norm_num

theorem full (h : x ≠ y) :
    ((atPhase x p).trial (atPhase y q)).total = 1 := by
  let a := (atPhase x p).trial (atPhase y q)
  apply le_antisymm (a.range ⊤).2
  have e : ((atPhase x p).trial (atPhase y q)).gain (criterion x A) = 1 :=
    win x y p q _ (if_pos rfl) (if_neg (Ne.symm h))
  exact e.ge.trans (a.test ⊤ (show criterion x A ∈ ⊤ from trivial))

theorem free (h : |(x:ℝ)| ≠ |(y:ℝ)|) : S (atPhase x p) (atPhase y q) = 1/2 := by
  let a := (atPhase x p).trial (atPhase y q)
  have e : ((atPhase x p).trial (atPhase y q)).gain (line x A) = 1 :=
    win x y p q _ (if_pos rfl) (if_neg (Ne.symm h))
  have t : line x A ∈ mirror X A := by
    intro u v b
    simp only [line,b]
  have n := a.test (mirror X A) t
  unfold S
  exact congrArg (fun z : ℝ => z/2) (le_antisymm (a.range _).2 (e.ge.trans n))

theorem linked (h : |(x:ℝ)| = |(y:ℝ)|) :
    S (atPhase x p) (atPhase y q) = (p.trial q).total/2 := by
  unfold S
  refine congrArg (fun z : ℝ => z/2) (le_antisymm ?_ ?_)
  · apply Trial.sym_le
    intro b hb
    have e : (b:X → A) x = (b:X → A) y := hb x y h
    have r : ((atPhase x p).trial (atPhase y q)).gain b =
        (p.trial q).gain (atom b x) := by
      change 2 * ((p.ev ((b:X → A) x) - q.ev ((b:X → A) y))/2) -
        (p.ev ((b:X → A) x * (b:X → A) x) + q.ev ((b:X → A) y * (b:X → A) y))/2 = _
      rw [← e]
      rfl
    exact r.trans_le ((p.trial q).universal _)
  · apply Trial.sym_le
    intro b _
    exact ((atPhase x p).trial (atPhase y q)).test (mirror X A)
      (show flat X b ∈ mirror X A from fun _ _ _ => rfl)

theorem equal : (p.trial p).total = 0 := by
  refine le_antisymm (Trial.sym_le _ _ ?_) ((p.trial p).range ⊤).1
  intro b _
  change 2*((p.ev b - p.ev b)/2) -
    (p.ev ((b:A)*b)+p.ev ((b:A)*b))/2 ≤ 0
  linarith [p.quadratic b]

theorem hidden (h : x ≠ y) (e : |(x:ℝ)| = |(y:ℝ)|) :
    S (atPhase x p) (atPhase y p) = 0 ∧ O (atPhase x p) (atPhase y p) = 1/2 := by
  have a := linked x y p p e
  rw [equal,zero_div] at a
  have b := sum (atPhase x p) (atPhase y p)
  rw [a,zero_add,full _ _ _ _ h] at b
  exact ⟨a,b⟩

theorem separate (h : |(x:ℝ)| ≠ |(y:ℝ)|) :
    S (atPhase x p) (atPhase y q) = 1/2 ∧ O (atPhase x p) (atPhase y q) = 0 := by
  have b := sum (atPhase x p) (atPhase y q)
  have a := free x y p q h
  have d : x ≠ y := fun e => h (e ▸ rfl)
  rw [a,full _ _ _ _ d] at b
  exact ⟨a,by linarith⟩

end Hybrid

namespace Hybrid
namespace Family
variable [Nontrivial A] [PartialOrder A] [StarOrderedRing A]
    {u : ℝ} {D : Drive} (Y : Family A u D) (a : 0 ≤ u)

theorem at_output (p : State A) (r : Y.paths) :
    (atPhase (Y.index Y.start r) p).along (Y.transport a) =
      atPhase (Y.index Y.finish r) (p.along (Y.channel a r)) := by
  have ext : ∀ v w : State (Y.labels Y.finish → A), (∀ x, v.ev x = w.ev x) → v = w := by
    rintro ⟨v,_,_⟩ ⟨w,_,_⟩ h
    have e : v = w := AddMonoidHom.ext h
    subst w
    rfl
  apply ext
  intro f
  change p.ev (Y.transport a f (Y.index Y.start r)) =
    p.ev (Y.channel a r (f (Y.index Y.finish r)))
  rw [Y.operation]

theorem exchange (p : State A) (r s : Y.paths)
    (d : r.val.a Y.start ≠ s.val.a Y.start)
    (b : |r.val.a Y.start| = |s.val.a Y.start|)
    (c : |r.val.a Y.finish| ≠ |s.val.a Y.finish|) :
    let x := atPhase (Y.index Y.start r) p
    let y := atPhase (Y.index Y.start s) p
    let f := Y.transport a
    S x y = 0 ∧ O x y = 1/2 ∧
      S (x.along f) (y.along f) = 1/2 ∧ O (x.along f) (y.along f) = 0 := by
  dsimp only
  rw [Y.at_output,Y.at_output]
  have e := hidden (Y.index Y.start r) (Y.index Y.start s) p
    (fun q => d (by rw [← Y.value,← Y.value _ s,q])) (by rw [Y.value,Y.value];exact b)
  exact ⟨e.1,e.2,separate _ _ _ _ (by rw [Y.value,Y.value];exact c)⟩

end Family
end Hybrid

end Moving
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Moving.Hybrid.eval
#print axioms SymmetryOrder.Controller.Moving.Hybrid.win
#print axioms SymmetryOrder.Controller.Moving.Hybrid.full
#print axioms SymmetryOrder.Controller.Moving.Hybrid.free
#print axioms SymmetryOrder.Controller.Moving.Hybrid.linked
#print axioms SymmetryOrder.Controller.Moving.Hybrid.equal
#print axioms SymmetryOrder.Controller.Moving.Hybrid.hidden
#print axioms SymmetryOrder.Controller.Moving.Hybrid.separate
#print axioms SymmetryOrder.Controller.Moving.Hybrid.Family.at_output
#print axioms SymmetryOrder.Controller.Moving.Hybrid.Family.exchange
