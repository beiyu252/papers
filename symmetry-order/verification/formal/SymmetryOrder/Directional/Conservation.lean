import SymmetryOrder.Directional.Gains
import SymmetryOrder.Directional.Histories
import SymmetryOrder.Directional.Quadratic
import SymmetryOrder.Rate.Anchor

noncomputable section

open Real MeasureTheory
open scoped ENNReal

namespace SymmetryOrder.Directional.Survey

open Prediction Rate
open Axes (Six)

open Rate.Tomography

/-!
# The law for the new physical experiment

Relative to the history, the two optimal gains characterize exactly
the same test as identification. Temporal invariance is a consequence
of the coupling principle plus isolation, not of the algebraic split.
-/

variable {A B : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
    [Ring B] [StarRing B] [Algebra ℝ B] [StarModule ℝ B]

def sum {E : Type*} [AddCommGroup E] [Module ℝ E] (P : Experiment E)
    (K c : Six ℝ) := Axes.S P K c + Axes.O P K c

theorem value {E : Type*} [AddCommGroup E] [Module ℝ E] (P : Experiment E)
    (K c : Six ℝ) : sum P K c = P.I := (Axes.formula P K c).2.2

def Universal (k : B →⋆ₐ[ℝ] A) : Prop :=
  ∀ p q : State A, ∀ K H c d : Six ℝ,
    sum (observe p q) K c = sum (observe (restrictState p k) (restrictState q k)) H d

theorem iff_old (k : B →⋆ₐ[ℝ] A) : Universal k ↔ Test.law k := by
  constructor
  · intro h p q x y
    dsimp only
    rw [Experiment.panel,Experiment.panel]
    simpa only [value] using h p q 0 0 0 0
  · intro h p q K H c d
    rw [value,value]
    simpa only [Experiment.panel] using h p q 0 0

theorem criterion (k : B →⋆ₐ[ℝ] A) (h : bounded A) :
    Universal k ↔ determines k := (iff_old k).trans (Tomography.equivalent k h)

variable (p q : State A) (j : ℝ → B →⋆ₐ[ℝ] A)

def saved (r : ℝ) (H c : Six ℝ) := sum (detector p q j r) H c

theorem transfer (law : ∀ v, Universal (j v)) (r : ℝ) (H c : Six ℝ) :
    ∀ t K d, Axes.S (detector p q j t) K d + Axes.O (detector p q j t) K d = saved p q j r H c :=
  fun t K d => (law t p q 0 K 0 d).symm.trans (law r p q 0 H 0 c)

theorem lit (h : bounded A) (sep : distinguish p q) (law : ∀ v, Universal (j v))
    (r : ℝ) (H c : Six ℝ) : 0 < saved p q j r H c := by
  have ht : sum (observe p q) 0 0 = saved p q j r H c := law r p q 0 H 0 c
  rw [← ht,value]
  exact Tomography.signal p q h sep

section Physical

variable {D E I : Type*} [CStarAlgebra D] [po : PartialOrder D] [so : StarOrderedRing D]
    [Ring E] [StarRing E] [Algebra ℝ E] [StarModule ℝ E] {k : ℝ → E →⋆ₐ[ℝ] D}

include po so

theorem isolate (M : Response.Network k I) (iso : M.isolated) (s : ℝ) :
    Universal (k s) := (criterion _ cstar).2 (M.identifies iso s)

theorem nonlinear (M : Response.Quadratic k I) (iso : ∀ a t, M.port a t = 0) (s : ℝ) :
    Universal (k s) := (criterion _ cstar).2 (M.tomography iso s).1

theorem spin (M : Response.Spin k I) (iso : ∀ t n i, M.port n i t = 0) (s : ℝ) :
    Universal (k s) := isolate M.network iso s

end Physical

end SymmetryOrder.Directional.Survey
