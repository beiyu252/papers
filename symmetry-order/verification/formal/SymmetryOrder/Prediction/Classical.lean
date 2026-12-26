import SymmetryOrder.Prediction.States
import Mathlib.Algebra.Star.Subalgebra
import Mathlib.Algebra.Star.Pi
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Measure.Typeclasses.Probability

noncomputable section

open MeasureTheory Filter

namespace SymmetryOrder.Prediction.Classical

/-!
# Full classical data including gravitational data

X and Y can be different measurable spaces of complete data. No finite
spatial volume, reference measure on all solutions or time group is
used. The probabilities are on preparations. They are not densities of
energy on a spatial hypersurface.
-/

variable (X : Type*) [MeasurableSpace X]

def obs : StarSubalgebra ℝ (X → ℝ) where
  carrier := {f | Measurable f ∧ ∃ c : ℝ, ∀ x, |f x| ≤ c}
  add_mem' := by
    rintro f g ⟨hf,c,hc⟩ ⟨hg,d,hd⟩
    exact ⟨hf.add hg,c+d,fun x => (abs_add_le _ _).trans (add_le_add (hc x) (hd x))⟩
  mul_mem' := by
    rintro f g ⟨hf,c,hc⟩ ⟨hg,d,hd⟩
    refine ⟨hf.mul hg,c*d,fun x => ?_⟩
    rw [Pi.mul_apply,abs_mul]
    exact mul_le_mul (hc x) (hd x) (abs_nonneg _) ((abs_nonneg _).trans (hc x))
  algebraMap_mem' r := ⟨measurable_const,|r|,fun _ => le_rfl⟩
  star_mem' := by
    rintro f ⟨hf,c,hc⟩
    simpa only [star_trivial] using (show Measurable f ∧ ∃ c, ∀ x, |f x| ≤ c from ⟨hf,c,hc⟩)

variable {X} {Y : Type*} [MeasurableSpace Y]

theorem measurable (f : obs X) : Measurable f.val := f.property.1

theorem integrable (μ : Measure X) [IsProbabilityMeasure μ] (f : obs X) :
    Integrable f.val μ := by
  obtain ⟨c,hc⟩ := f.property.2
  apply (integrable_const c).mono' (measurable f).aestronglyMeasurable
  exact Eventually.of_forall fun x => by rw [Real.norm_eq_abs]; exact hc x

def state (μ : Measure X) [IsProbabilityMeasure μ] : State (obs X) where
  ev := {
    toFun := fun f => ∫ x, f.val x ∂μ
    map_zero' := by simp
    map_add' := fun f g => integral_add (integrable μ f) (integrable μ g)
  }
  unit := by
    change (∫ _ : X, (1:ℝ) ∂μ) = 1
    simp
  positive f := by
    apply integral_nonneg
    intro x
    change 0 ≤ star (f.val x) * f.val x
    rw [star_trivial]
    exact mul_self_nonneg _

def pull (e : X ≃ᵐ Y) (f : obs Y) : obs X :=
  ⟨f.val ∘ e, (measurable f).comp e.measurable,by
    obtain ⟨c,hc⟩ := f.property.2
    exact ⟨c,fun x => hc (e x)⟩⟩

def evolve (e : X ≃ᵐ Y) : obs Y ≃⋆+* obs X where
  toFun := pull e
  invFun := pull e.symm
  left_inv f := by
    apply Subtype.ext
    funext y
    change f.val (e (e.symm y)) = f.val y
    rw [e.apply_symm_apply]
  right_inv f := by
    apply Subtype.ext
    funext x
    change f.val (e.symm (e x)) = f.val x
    rw [e.symm_apply_apply]
  map_add' _ _ := rfl
  map_mul' _ _ := rfl
  map_star' _ := rfl

variable (μ ν : Measure X) [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]

theorem push (e : X ≃ᵐ Y) [IsProbabilityMeasure (μ.map e)] :
    (state μ).along (evolve e) = state (μ.map e) := by
  have he : ((state μ).along (evolve e)).ev = (state (μ.map e)).ev := by
    ext f
    exact (integral_map_equiv e f.val).symm
  exact (by
    generalize (state μ).along (evolve e) = p at he ⊢
    generalize state (μ.map e) = q at he ⊢
    cases p; cases q
    simp only [State.mk.injEq]
    exact he)

theorem conservation (e : X ≃ᵐ Y)
    (V : AddSubgroup (selfAdjoint (obs X))) (W : AddSubgroup (selfAdjoint (obs Y))) :
    letI : IsProbabilityMeasure (μ.map e) := Measure.isProbabilityMeasure_map e.measurable.aemeasurable
    letI : IsProbabilityMeasure (ν.map e) := Measure.isProbabilityMeasure_map e.measurable.aemeasurable
    let P := State.trial (state μ) (state ν)
    let Q := State.trial (state (μ.map e)) (state (ν.map e))
    P.sym V + P.ord V = Q.sym W + Q.ord W := by
  letI : IsProbabilityMeasure (μ.map e) := Measure.isProbabilityMeasure_map e.measurable.aemeasurable
  letI : IsProbabilityMeasure (ν.map e) := Measure.isProbabilityMeasure_map e.measurable.aemeasurable
  have h := State.transport (state μ) (state ν) (evolve e) V W
  rw [push,push] at h
  exact h

end SymmetryOrder.Prediction.Classical
