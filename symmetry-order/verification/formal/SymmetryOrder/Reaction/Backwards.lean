import SymmetryOrder.Reaction.Defect

noncomputable section

open Set Real

namespace SymmetryOrder.Reaction.Coherent

open Prediction Rate Tomography Joint

/-!
# Recovering the joint preparation after the interaction

The earlier score is transported to a measurable joint score on
the later slice. The prepared states can be correlated initially.
-/

variable {A : Type*} [CStarAlgebra A] {U : A}

def channel (u : U ∈ unitary A) : A →⋆ₐ[ℝ] A where
  toFun x := star U * x * U
  map_zero' := by simp
  map_one' := by rw [mul_one,u.1]
  map_add' := by intro x y; rw [mul_add,add_mul]
  map_mul' := by
    intro x y
    simp only [mul_assoc]
    rw [← mul_assoc U (star U) _,u.2,one_mul]
  commutes' := by
    intro r
    rw [← Algebra.commutes r (star U),mul_assoc,u.1,mul_one]
  map_star' := by intro x; simp [mul_assoc]

def carry (U : A) (X : selfAdjoint A) : selfAdjoint A :=
  ⟨U * (X:A) * star U,by
    change star (U*(X:A)*star U) = _
    rw [star_mul,star_mul,star_star,show star (X:A) = _ from X.property,mul_assoc]⟩

theorem recovery (u : U ∈ unitary A) (X : selfAdjoint A) :
    Test.lift (channel u) (carry U X) = X := by
  ext
  change star U * (U * (X:A) * star U) * U = (X:A)
  rw [← mul_assoc,← mul_assoc,u.1,one_mul,mul_assoc,u.1,mul_one]

theorem history (u : U ∈ unitary A) : Test.law (channel u) := by
  apply (Test.iff_all _).2
  intro p x ε h
  refine ⟨carry U x,?_⟩
  rw [recovery,sub_self]
  simpa [Test.noise] using h

theorem detected (u : U ∈ unitary A) : determines (channel u) :=
  necessary _ (history u)

def compare (u : U ∈ unitary A) (p q : State A) :=
  observe (restrictState p (channel u)) (restrictState q (channel u))

theorem index (u : U ∈ unitary A) (p q : State A) :
    (compare u p q).I = (observe p q).I :=
  ((compare u p q).panel 0).symm.trans
    (((history u p q 0 0).symm).trans ((observe p q).panel 0))

def gains (u : U ∈ unitary A) (p q ω : State A) (C : Channel A) (a l : ℝ) :=
  let z := restrictState ω (channel u)
  S z C (compare u p q) a l + O z C (compare u p q) a l

theorem law (u : U ∈ unitary A) (p q ω : State A) (C : Channel A) (a l : ℝ) :
    gains u p q ω C a l = (observe p q).I :=
  (formulas _ _ _ _ _).2.2.trans (index u p q)

theorem Motion.closed_system {J : Set ℝ} (F : Motion A J) (iso : Flow.closed J F.flux)
    {s t : ℝ} (a : s ∈ J) (b : t ∈ J)
    (p q ω : State A) (C D : Channel A) (x y l m : ℝ) :
    determines (channel (F.both iso b)) ∧
    gains (F.both iso a) p q ω C x l = gains (F.both iso b) p q ω D y m :=
  ⟨detected _,(law _ _ _ _ _ _ _).trans (law _ _ _ _ _ _ _).symm⟩

end SymmetryOrder.Reaction.Coherent
