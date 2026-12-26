import SymmetryOrder.Rate.Observables
import SymmetryOrder.Rate.Readings
import SymmetryOrder.Prediction.Histories
import Mathlib.Algebra.Star.StarAlgHom

noncomputable section

namespace SymmetryOrder.Rate

open Prediction MeasureTheory

/-!
# Observable algebras, unitaries and classical Cauchy data

An algebra of local records maps to physical observables of a common
solution. Its image may have nonzero codimension before completion.
Pullback is required only on the actual pair of preparations.
-/

variable {A B : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
    [Ring B] [StarRing B] [Algebra ℝ B] [StarModule ℝ B]

def restrictState (p : State A) (j : B →⋆ₐ[ℝ] A) : State B where
  ev := p.ev.comp j.toAlgHom.toRingHom.toAddMonoidHom
  unit := by change p.ev (j 1) = 1; rw [map_one,p.unit]
  positive x := by
    change 0 ≤ p.ev (j (star x*x))
    rw [map_mul j,map_star]
    exact p.positive _

def realization (p q : State A) (j : B →⋆ₐ[ℝ] A) :
    Slice (observe p q) (observe (restrictState p j) (restrictState q j)) where
  read x := ⟨j x,by
    change star (j (x:B)) = j x
    rw [← map_star,show star (x:B) = x from x.property]⟩
  mean _ := rfl
  noise b := by
    change (p.ev (j b*j b)+q.ev (j b*j b))/2 =
      (p.ev (j ((b:B)*b))+q.ev (j ((b:B)*b)))/2
    rw [map_mul j]

def equivalent (p q : State A) (e : B ≃⋆+* A) :
    Slice (observe p q) (observe (p.along e) (q.along e)) where
  read := State.score e
  mean _ := rfl
  noise b := by
    change (p.ev (e b*e b)+q.ev (e b*e b))/2 =
      (p.ev (e ((b:B)*b))+q.ev (e ((b:B)*b)))/2
    rw [map_mul e]

theorem complete_equiv (p q : State A) (e : B ≃⋆+* A) :
    (equivalent p q e).dense := by
  apply Slice.exact_data
  intro a
  refine ⟨State.score e.symm a,?_⟩
  apply Subtype.ext
  exact e.apply_symm_apply _

theorem quantum (p q : State A) (u v : unitary A) (x y : ℝ) :
    let P (k : unitary A) :=
      observe (p.along (State.conjugate k)) (q.along (State.conjugate k))
    (P u).even x + (P u).odd x = (P v).even y + (P v).odd y :=
  Slice.conserved _ _ (quadratic p q) (complete_equiv p q (State.conjugate u))
    (complete_equiv p q (State.conjugate v)) 1 x 1 y

open Prediction.Classical

variable {H X Y : Type*} [MeasurableSpace H] [MeasurableSpace X] [MeasurableSpace Y]

theorem classical_data (p q : Measure H) [IsProbabilityMeasure p] [IsProbabilityMeasure q]
    (e : H ≃ᵐ X) (f : H ≃ᵐ Y) (x y : ℝ) :
    letI : IsProbabilityMeasure (p.map e) := Measure.isProbabilityMeasure_map e.measurable.aemeasurable
    letI : IsProbabilityMeasure (q.map e) := Measure.isProbabilityMeasure_map e.measurable.aemeasurable
    letI : IsProbabilityMeasure (p.map f) := Measure.isProbabilityMeasure_map f.measurable.aemeasurable
    letI : IsProbabilityMeasure (q.map f) := Measure.isProbabilityMeasure_map f.measurable.aemeasurable
    let P := observe (state (p.map e)) (state (q.map e))
    let Q := observe (state (p.map f)) (state (q.map f))
    P.even x + P.odd x = Q.even y + Q.odd y := by
  letI : IsProbabilityMeasure (p.map e) := Measure.isProbabilityMeasure_map e.measurable.aemeasurable
  letI : IsProbabilityMeasure (q.map e) := Measure.isProbabilityMeasure_map e.measurable.aemeasurable
  letI : IsProbabilityMeasure (p.map f) := Measure.isProbabilityMeasure_map f.measurable.aemeasurable
  letI : IsProbabilityMeasure (q.map f) := Measure.isProbabilityMeasure_map f.measurable.aemeasurable
  dsimp only
  have he := Slice.conserved _ _ (quadratic (state p) (state q))
    (complete_equiv (state p) (state q) (evolve e))
    (complete_equiv (state p) (state q) (evolve f)) 1 x 1 y
  rwa [push,push,push,push] at he

/-- Erasure still fails for the new detectors, at every rate. -/
theorem erase {D E : Type*} {a b : D} (h : a ≠ b) {read : D → E} (e : read a = read b)
    (x y : ℝ) :
    let P := observe (Point.atPoint a) (Point.atPoint b)
    let Q := observe (Point.atPoint (read a)) (Point.atPoint (read b))
    P.even x + P.odd x = 1/2 ∧ Q.even y + Q.odd y = 0 := by
  dsimp only
  rw [Experiment.panel,Experiment.panel]
  change Point.index a b / 2 = _ ∧ Point.index (read a) (read b) / 2 = _
  rw [Point.distinct h,e,Point.same,zero_div]
  exact ⟨rfl,rfl⟩

end SymmetryOrder.Rate
