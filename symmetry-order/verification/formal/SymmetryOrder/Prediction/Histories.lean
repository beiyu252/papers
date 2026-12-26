import SymmetryOrder.Prediction.Classical

noncomputable section

open MeasureTheory

namespace SymmetryOrder.Prediction

/-!
# Complete data, histories and an exact test of information loss

A Cauchy parametrization is a measurable equivalence with a fixed
space of physical solutions. We make this a hypothesis, not a claim
about arbitrary non-globally-hyperbolic spacetimes. The last test
requires only two solutions and an arbitrary set of observations.
-/

namespace Classical

variable {H X Y : Type*} [MeasurableSpace H] [MeasurableSpace X] [MeasurableSpace Y]

theorem histories (p q : Measure H) [IsProbabilityMeasure p] [IsProbabilityMeasure q]
    (x : H ≃ᵐ X) (y : H ≃ᵐ Y)
    (V : AddSubgroup (selfAdjoint (obs X))) (W : AddSubgroup (selfAdjoint (obs Y))) :
    letI : IsProbabilityMeasure (p.map x) := Measure.isProbabilityMeasure_map x.measurable.aemeasurable
    letI : IsProbabilityMeasure (q.map x) := Measure.isProbabilityMeasure_map x.measurable.aemeasurable
    letI : IsProbabilityMeasure (p.map y) := Measure.isProbabilityMeasure_map y.measurable.aemeasurable
    letI : IsProbabilityMeasure (q.map y) := Measure.isProbabilityMeasure_map y.measurable.aemeasurable
    let P := State.trial (state (p.map x)) (state (q.map x))
    let Q := State.trial (state (p.map y)) (state (q.map y))
    P.sym V + P.ord V = Q.sym W + Q.ord W :=
  (conservation p q x ⊤ V).symm.trans (conservation p q y ⊤ W)

end Classical

namespace Point

variable {X Y : Type*}

def atPoint (x : X) : State (X → ℝ) where
  ev := {
    toFun := fun f => f x
    map_zero' := rfl
    map_add' := fun _ _ => rfl
  }
  unit := rfl
  positive f := by
    change 0 ≤ star (f x) * f x
    rw [star_trivial]
    exact mul_self_nonneg _

def index (x y : X) := (State.trial (atPoint x) (atPoint y)).total

theorem score (x y : X) (f : selfAdjoint (X → ℝ)) :
    (State.trial (atPoint x) (atPoint y)).gain f =
    1 - ((1-f.val x)^2+(1+f.val y)^2)/2 := by
  change 2*((f.val x - f.val y)/2) -
    (f.val x*f.val x+f.val y*f.val y)/2 = _
  ring

theorem same (x : X) : index x x = 0 := by
  unfold index Trial.total
  apply le_antisymm _ (Trial.range _ _).1
  apply Trial.sym_le
  intro f _
  rw [score]
  nlinarith [sq_nonneg (f.val x)]

theorem distinct {x y : X} (h : x ≠ y) : index x y = 1 := by
  classical
  let f : selfAdjoint (X → ℝ) := ⟨fun u => if u = x then 1 else -1,by
    change star (fun u => if u = x then (1:ℝ) else -1) = _
    exact star_trivial _⟩
  apply le_antisymm (Trial.range _ ⊤).2
  apply le_trans _ ((State.trial (atPoint x) (atPoint y)).universal f)
  rw [score]
  norm_num [f,h.symm]

theorem faithful (read : X → Y) :
    (∀ x y, index x y = index (read x) (read y)) ↔ Function.Injective read := by
  constructor
  · intro hc x y he
    by_contra hn
    have h := hc x y
    rw [he,same,distinct hn] at h
    norm_num at h
  · intro hi x y
    by_cases e : x = y
    · rw [e,same,same]
    · rw [distinct e,distinct (hi.ne e)]

/-- Any score of a single point, required to be invariant under every
bijection, is constant. A physical model can restrict the allowed maps. -/
theorem no_single {Z : Type*} (f : X → Z) (h : ∀ e : X ≃ X, ∀ x, f (e x) = f x)
    (x y : X) : f x = f y := by
  classical
  simpa using h (Equiv.swap x y) y

end Point

end SymmetryOrder.Prediction
