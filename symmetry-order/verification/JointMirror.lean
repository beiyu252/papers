import SelfConsistent

/-!
# One joint experiment for reflection and the apparatus load

The restricted detector is even under reversal of the signed clock
reading and uses the same rule on both arms. Order is an independent
optimization of residual predictions. No definition subtracts one
part from a postulated constant. No decay or eigenstate is required.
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
variable {X : Set ℝ} (p q : State (X → A))

def even (X : Set ℝ) (A : Type*) [Ring A] [StarRing A] :
    AddSubgroup (selfAdjoint (X → A) × selfAdjoint (X → A)) where
  carrier := {w | w.1 ∈ mirror X A ∧ w.2 = w.1}
  zero_mem' := ⟨(mirror X A).zero_mem,rfl⟩
  add_mem' := by
    rintro ⟨u,v⟩ ⟨r,s⟩ ⟨a,b⟩ ⟨c,d⟩
    exact ⟨(mirror X A).add_mem a c,congrArg₂ (· + ·) b d⟩
  neg_mem' := by
    rintro ⟨u,v⟩ ⟨a,b⟩
    exact ⟨(mirror X A).neg_mem a,congrArg Neg.neg b⟩

theorem symmetric {z : selfAdjoint (X → A)} (k : z ∈ mirror X A) (c : ℝ) :
    c • z ∈ mirror X A := by
  intro x y b
  exact congrArg (c • ·) (k x y b)

variable {m : ℝ} (h : 0 ≤ m)
def symmetry := (coupled (observe p q) m h).sym (even X A)
def order := (coupled (observe p q) m h).ord (even X A)

theorem gain (z : selfAdjoint (X → A)) :
    (coupled (observe p q) m h).gain (z,z) * (1+m) =
      (p.trial q).gain ((1+m) • z)/2 := by
  let P := observe p q
  change (2*(P.trial.signal z/2) - (P.trial.cost z+m*P.trial.cost z)/2)*(1+m) =
    (2*P.trial.signal ((1+m) • z)-P.trial.cost ((1+m) • z))/2
  rw [P.linear,P.quadratic]
  ring

theorem contraction : symmetry p q h = S p q/(1+m) := by
  have a : 0 < 1+m := by positivity
  apply le_antisymm
  · apply Trial.sym_le
    rintro ⟨b,c⟩ ⟨e,u⟩
    change c = b at u
    subst c
    rw [le_div_iff₀ a,gain]
    exact div_le_div_of_nonneg_right
      ((p.trial q).test _ (symmetric e _)) (by norm_num)
  · rw [div_le_iff₀ a,S,div_le_iff₀ (by norm_num : (0:ℝ)<2)]
    apply Trial.sym_le
    intro b e
    let z := (1+m)⁻¹ • b
    have f : (z,z) ∈ even X A := ⟨symmetric e _,rfl⟩
    have y := mul_le_mul_of_nonneg_right ((coupled (observe p q) m h).test _ f) a.le
    rw [gain] at y
    dsimp only [z] at y
    rw [smul_smul,mul_inv_cancel₀ a.ne',one_smul] at y
    exact (div_le_iff₀ (by norm_num : (0:ℝ)<2)).mp y

theorem amount : symmetry p q h + order p q h = S p q + O p q := by
  rw [symmetry,order,Trial.decompose,weighted_total,sum]
  rfl

theorem split : symmetry p q h = S p q/(1+m) ∧
    order p q h = O p q + m*S p q/(1+m) := by
  have a := amount p q h
  rw [contraction] at a
  refine ⟨contraction p q h,?_⟩
  have b : S p q/(1+m) + m*S p q/(1+m) = S p q := by
    have : 0 < 1+m := by positivity
    field_simp
  linarith

theorem fibre (x : X) (v w : State A) :
    symmetry (atPhase x v) (atPhase x w) h + order (atPhase x v) (atPhase x w) h =
      (observe v w).I := by
  rw [amount,sum]
  have e : ((atPhase x v).trial (atPhase x w)).total = (v.trial w).total := by
    apply le_antisymm
    · apply Trial.sym_le
      intro b _
      exact (v.trial w).universal (atom b x)
    · apply Trial.sym_le
      intro b _
      exact ((atPhase x v).trial (atPhase x w)).universal (flat X b)
  rw [e]
  rfl

theorem distinct {x y : X} (d : x ≠ y) (v w : State A) :
    symmetry (atPhase x v) (atPhase y w) h + order (atPhase x v) (atPhase y w) h = 1/2 := by
  rw [amount,sum,full _ _ _ _ d]

namespace Family
variable [Nontrivial A] [PartialOrder A] [StarOrderedRing A]
    {u : ℝ} {D : Drive} (Y : Family A u D) (a : 0 ≤ u)

theorem weighted (v w : State (Y.labels Y.start → A)) {k : ℝ} (b : 0 ≤ k) :
    let f := Y.transport a
    symmetry v w h + order v w h =
      symmetry (v.along f) (w.along f) b + order (v.along f) (w.along f) b := by
  rw [amount]
  dsimp only
  rw [amount,Y.conservation a]

def price (r : Y.paths) (n j : ℕ) (C : Bench A) (x l : ℝ) :=
  let U := (Y.rig r).port n j
  Joint.price U.state (C.channel (U.source.arms u).all) x l

theorem nn (r : Y.paths) (n j : ℕ) (C : Bench A) (x l : ℝ) :
    0 ≤ Y.price r n j C x l := Joint.nn ..

theorem measured (v w : State (Y.labels Y.start → A)) (r s : Y.paths) (n j n' j' : ℕ)
    (C E : Bench A) (x l y k : ℝ) :
    let b := Y.nn r n j C x l
    let d := Y.nn s n' j' E y k
    let f := Y.transport a
    symmetry v w b + order v w b =
      symmetry (v.along f) (w.along f) d + order (v.along f) (w.along f) d :=
  Y.weighted _ a v w _

end Family
end Hybrid

end Moving
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Moving.Hybrid.symmetric
#print axioms SymmetryOrder.Controller.Moving.Hybrid.gain
#print axioms SymmetryOrder.Controller.Moving.Hybrid.contraction
#print axioms SymmetryOrder.Controller.Moving.Hybrid.amount
#print axioms SymmetryOrder.Controller.Moving.Hybrid.split
#print axioms SymmetryOrder.Controller.Moving.Hybrid.fibre
#print axioms SymmetryOrder.Controller.Moving.Hybrid.distinct
#print axioms SymmetryOrder.Controller.Moving.Hybrid.Family.weighted
#print axioms SymmetryOrder.Controller.Moving.Hybrid.Family.nn
#print axioms SymmetryOrder.Controller.Moving.Hybrid.Family.measured
