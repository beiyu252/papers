import SymmetryOrder.Directional.EventTest
import Mathlib.MeasureTheory.Constructions.Polish.Basic

noncomputable section

open Set MeasureTheory

namespace SymmetryOrder.Directional

open Prediction Prediction.Classical Rate
open Axes (Six)

/-!
# From measurable snapshots to all probability laws

This is the measure-theoretic step after the dynamics has supplied
injectivity. A label x denotes an entire physical history.
-/

structure View (Ω X I : Type*) [MeasurableSpace Ω] [MeasurableSpace X] where
  snap : I → Ω → X
  observe : ∀ s, Measurable (snap s)
  inject : ∀ s, Function.Injective (snap s)

namespace View

variable {Ω X I : Type*} [MeasurableSpace Ω] [MeasurableSpace X]
    [MeasurableSpace.CountablySeparated X] (M : View Ω X I)
variable [StandardBorelSpace Ω]

theorem embeds (s : I) : MeasurableEmbedding (M.snap s) :=
  (M.observe s).measurableEmbedding (M.inject s)

def current (s : I) : Ω ≃ᵐ range (M.snap s) where
  toFun := rangeFactorization (M.snap s)
  invFun := rangeSplitting (M.snap s)
  left_inv := fun x => M.inject s (apply_rangeSplitting _ (rangeFactorization (M.snap s) x))
  right_inv := fun y => Subtype.ext (apply_rangeSplitting _ y)
  measurable_toFun := (M.embeds s).measurable.subtype_mk
  measurable_invFun := (M.embeds s).measurable_rangeSplitting

theorem reads (s : I) (x : Ω) : (M.current s x).val = M.snap s x := rfl

theorem invert (s : I) (p : Measure Ω) :
    (p.map (M.current s)).map (M.current s).symm = p := by
  rw [Measure.map_map (M.current s).symm.measurable (M.current s).measurable]
  simp

theorem determines (s : I) (p q : Measure Ω) (h : p.map (M.snap s) = q.map (M.snap s)) :
    p = q := by
  ext A hA
  have e := congrArg (fun m : Measure _ => m (M.snap s '' A)) h
  simp only [Measure.map_apply (M.embeds s).measurable ((M.embeds s).measurableSet_image' hA),
    Set.preimage_image_eq _ (M.inject s)] at e
  exact e

variable (p q : Measure Ω) [IsProbabilityMeasure p] [IsProbabilityMeasure q]

def instrument (s : I) : Experiment (selfAdjoint (obs (range (M.snap s)))) := by
  letI : IsProbabilityMeasure (p.map (M.current s)) :=
    Measure.isProbabilityMeasure_map (M.current s).measurable.aemeasurable
  letI : IsProbabilityMeasure (q.map (M.current s)) :=
    Measure.isProbabilityMeasure_map (M.current s).measurable.aemeasurable
  exact Rate.observe (state (p.map (M.current s))) (state (q.map (M.current s)))

theorem history (s : I) (K c : Axes.Six ℝ) :
    Axes.S (M.instrument p q s) K c + Axes.O (M.instrument p q s) K c =
      (Rate.observe (state p) (state q)).I := by
  letI : IsProbabilityMeasure (p.map (M.current s)) :=
    Measure.isProbabilityMeasure_map (M.current s).measurable.aemeasurable
  letI : IsProbabilityMeasure (q.map (M.current s)) :=
    Measure.isProbabilityMeasure_map (M.current s).measurable.aemeasurable
  rw [(Axes.formula _ _ _).2.2]
  have e := Slice.full _ (quadratic (state p) (state q))
    (complete_equiv (state p) (state q) (evolve (M.current s)))
  rw [push,push] at e
  exact congrArg (fun v : ℝ => v/2) e

variable (s : I) (H c : Six ℝ)

def base := Axes.S (M.instrument p q s) H c + Axes.O (M.instrument p q s) H c

theorem equal (v : I) (K d : Six ℝ) :
    Axes.S (M.instrument p q v) K d + Axes.O (M.instrument p q v) K d = M.base p q s H c :=
  (M.history p q v K d).trans (M.history p q s H c).symm

theorem positive (h : p ≠ q) : 0 < M.base p q s H c := by
  rw [base,M.history]
  exact different p q h

end View

end SymmetryOrder.Directional
