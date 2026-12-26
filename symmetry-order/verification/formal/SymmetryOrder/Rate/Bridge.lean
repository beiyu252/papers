import SymmetryOrder.Rate.Scope
import SymmetryOrder.Rate.Envelope

noncomputable section

open Set
open scoped ENNReal

namespace SymmetryOrder.Rate

open Prediction

/-!
# A single entry point from records to directional surface totals

The only assumptions on the detector maps are preservation of
algebra structure and pooled mean-square approximation. Neither a
law for the sum, an isometry between slices, nor constancy of an
energy occurs in the inputs. The independent local and global
prescriptions are visible in the types.
-/

variable {A B : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
    [Ring B] [StarRing B] [Algebra ℝ B] [StarModule ℝ B]
    (p q : State A) (j : ℝ → B →⋆ₐ[ℝ] A)
    (full : ∀ t, Test.complete (Test.pool p q) (j t))

def detector (t : ℝ) := observe (restrictState p (j t)) (restrictState q (j t))

def transport (full : ∀ t, Test.complete (Test.pool p q) (j t)) (r t : ℝ) :
    Link (observe p q) (detector p q j r) (detector p q j t) where
  start := realization p q (j r)
  stop := realization p q (j t)
  cost := quadratic p q
  initially := (Test.pair p q (j r)).mp (full r)
  later := (Test.pair p q (j t)).mp (full t)

open Directions

variable {X V : Type*} [MeasurableSpace X] [AddCommGroup V] [Module ℝ V]
    {ι W : Type*} [LinearOrder ι] (C : W → ι → Option (Rods X V))
    (S : Set ι) (F : W → ι → ℝ → Rule) {r z G : ℝ}
    (hp : 0 < reference (detector p q j r) z)
    (cal : ∀ w i a, C w i = some a → ∀ t, Tests G (a.screen t).R (F w i t))

include full
theorem all_times (r t x y : ℝ) :
    reference (detector p q j r) x = reference (detector p q j t) y :=
  (transport p q j full r t).across x y

include hp cal

theorem whole (loc : ∀ w i a, C w i = some a → a.Local)
    (fixed : ∀ w i a, C w i = some a → a.room.fixed) (t u : ℝ) :
    let E := fun t => low (actual C F t) S
    (∀ t x, reference (detector p q j r) z = reference (detector p q j t) x) ∧
    (∀ w, total (actual C F t w) S = total (actual C F u w) S) ∧ E t = E u := by
  exact ⟨fun t x => all_times p q j full r t z x,
    (Directions.constant C S F (transport p q j full r) hp cal loc fixed t u).2⟩

theorem moving (t u : ℝ) :
    let E := fun t => low (actual C F t) S
    let b := ⨆ w, total (delta C F G t u w) S
    E t = low (profile C G t) S ∧ E t ≤ E u + b ∧ E u ≤ E t + b :=
  relation C S F (transport p q j full r) hp cal t u

end SymmetryOrder.Rate
