import SymmetryOrder.Directional.Total
import SymmetryOrder.Directional.RodExperiment

noncomputable section

open Real MeasureTheory
open scoped ENNReal

namespace SymmetryOrder.Directional.Survey

open Prediction Rate Rate.Directions
open Axes (Six)

open Rate.Tomography

/-!
# Actual length derivatives through the whole sweep

This variant takes logarithmic derivatives, the reference length
and the local lapse as the only temporal geometric observations.
The input to the signal function is never a precomputed curvature.
-/

section

variable {X V T ι W : Type*} [MeasurableSpace X] [AddCommGroup V] [Module ℝ V]
    [AddCommGroup T] [Module ℝ T] (C : W → ι → Option (Rods X V))
    (N : W → ι → ℝ → X → V) (U : ℝ → Experiment T)

def direct (G i s : ℝ) (w : W) (l : ι) :=
  match C w l with
  | none => 0
  | some a => fromGains (a.screen s) G i (fun x d =>
      evenMean (U s) (Axes.nn (Axes.sixRates a s x (N w l s x)-d)) 1)

def regular := ∀ w l a, C w l = some a → ∀ s x, Axes.Ready a s x (N w l s x)

theorem equals (h : regular C N) (G i : ℝ) :
    direct C N U G i = meter C N U G i := by
  funext s w l
  unfold direct meter
  cases e : C w l with
  | none => rfl
  | some a =>
    have he (x : X) := Axes.rods a s x _ (h w l a e s x)
    simp only [he]
    rfl

end

variable {X V I A B : Type*} [MeasurableSpace X] [AddCommGroup V] [Module ℝ V]
    [CStarAlgebra A] [po : PartialOrder A] [so : StarOrderedRing A]
    [Ring B] [StarRing B] [Algebra ℝ B] [StarModule ℝ B]
    {j : ℝ → B →⋆ₐ[ℝ] A} (p q : State A) {ι W : Type*} [LinearOrder ι]
    (C : W → ι → Option (Rods X V)) (F : W → ι → ℝ → Rule)
    (N : W → ι → ℝ → X → V) (J : Set ι)
    (G r : ℝ) (H c : Six ℝ) (t u : ℝ)

def Readout (j : ℝ → B →⋆ₐ[ℝ] A) : Prop :=
  let U := detector p q j
  let i := saved p q j r H c
  let A₁ := direct C N U G i
  let E := fun v => low (A₁ v) J
  let D := ⨆ w, total (fun l => geometry C N G t w l - geometry C N G u w l) J
  (∀ s, Universal (j s)) ∧ 0 < i ∧
  (∀ s K d, Axes.S (U s) K d + Axes.O (U s) K d = i) ∧
  (∀ s K, Axes.reconstruct i (Axes.S (U s) K) = K) ∧
  E t = low (geometry C N G t) J ∧ E t = low (actual C F t) J ∧
  E t ≤ E u + D ∧ E u ≤ E t + D ∧
  ((∀ w l a, C w l = some a → a.room.fixed) →
    A₁ t = A₁ u ∧ (∀ w, total (A₁ t w) J = total (A₁ u w) J) ∧
    E t = E u ∧ low (actual C F t) J = low (actual C F u) J)

variable (sep : distinguish p q)
    (loc : ∀ w l a, C w l = some a → a.Local)
    (cal : ∀ w l a, C w l = some a → ∀ s, Tests G (a.screen s).R (F w l s))



include po so sep loc cal in
theorem from_rods (frames : regular C N) (M : Response.Network j I) (iso : M.isolated) :
    Readout p q C F N J G r H c t u j := by
  unfold Readout
  simp only [equals C N _ frames]
  exact closed_system p q C F N J G r H c t u sep loc cal M iso

end SymmetryOrder.Directional.Survey
