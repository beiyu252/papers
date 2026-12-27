import SymmetryOrder.Directional.Screen

noncomputable section

open Real MeasureTheory
open scoped ENNReal

namespace SymmetryOrder.Directional.Survey

open Prediction Rate Rate.Directions
open Axes (Six)

/-!
# A complete experiment on any fixed class of sweeps

The first aggregate is obtained from symmetry data. The second uses
directional lengths and their rates. Both coincide with the independently
calibrated aggregate. All variation estimates use extended nonnegative reals.
-/

variable {X V : Type*} [MeasurableSpace X] [AddCommGroup V] [Module ℝ V]
    {A : Type*} [AddCommGroup A] [Module ℝ A]
    {ι W : Type*} [LinearOrder ι]
    (C : W → ι → Option (Rods X V)) (F : W → ι → ℝ → Rule)
    (N : W → ι → ℝ → X → V) (J : Set ι)
    (U : ℝ → Experiment A) {G i : ℝ}

def meter (G i t : ℝ) (w : W) (l : ι) :=
  match C w l with
  | none => 0
  | some r => fromGains (r.screen t) G i (pattern r t (N w l t) (U t))

def geometry (G t : ℝ) (w : W) (l : ι) :=
  match C w l with
  | none => 0
  | some r => fromLengths r t (N w l t) G

variable (hi : 0 < i) (same : ∀ t K c, Axes.S (U t) K c + Axes.O (U t) K c = i)
    (loc : ∀ w l r, C w l = some r → r.Local)
    (cal : ∀ w l r, C w l = some r → ∀ t, Tests G (r.screen t).R (F w l t))

omit [LinearOrder ι] in
theorem readout (hi : 0 < i) (same : ∀ t K c, Axes.S (U t) K c + Axes.O (U t) K c = i)
    (t : ℝ) : meter C N U G i t = geometry C N G t := by
  funext w l
  unfold meter geometry
  cases C w l with
  | none => rfl
  | some r => exact surface r _ _ _ hi (same t)

include loc cal

omit [LinearOrder ι] in
theorem independent (t : ℝ) : geometry C N G t = actual C F t := by
  funext w l
  unfold geometry actual
  cases e : C w l with
  | none => rfl
  | some r => exact gravity r t _ G (loc w l r e) (cal w l r e t)

include hi same

theorem moving (t u : ℝ) :
    let E := fun v => low (meter C N U G i v) J
    let D := ⨆ w, total (fun l => geometry C N G t w l - geometry C N G u w l) J
    E t = low (geometry C N G t) J ∧ E t = low (actual C F t) J ∧
    E t ≤ E u + D ∧ E u ≤ E t + D := by
  dsimp only
  rw [readout C N U hi same t,readout C N U hi same u]
  exact ⟨rfl,congrArg (fun a => low a J) (independent C F N loc cal t),
    perturb _ _ _ _ (fun _ _ => rfl)⟩

set_option maxHeartbeats 600000 in
theorem stationary (f : ∀ w l r, C w l = some r → r.room.fixed) (t u : ℝ) :
    let A := meter C N U G i
    A t = actual C F t ∧ A u = actual C F u ∧
    A t = A u ∧ (∀ w, total (A t w) J = total (A u w) J) ∧
      low (A t) J = low (A u) J ∧ low (actual C F t) J = low (actual C F u) J := by
  have he (v : ℝ) := (readout C N U (G := G) hi same v).trans (independent C F N loc cal v)
  have hg : geometry C N G t = geometry C N G u := by
    funext w l
    unfold geometry
    cases e : C w l with
    | none => rfl
    | some r =>
      have fixed := f w l r e
      unfold fromLengths
      simp_rw [Axes.fixed r fixed,r.same (loc w l r e) fixed t u]
  have hm : meter C N U G i t = meter C N U G i u :=
    (readout C N U hi same t).trans (hg.trans (readout C N U hi same u).symm)
  have ha : actual C F t = actual C F u := (he t).symm.trans (hm.trans (he u))
  refine ⟨he t,he u,hm,?_,?_,?_⟩
  · intro w
    rw [hm]
  · rw [hm]
  · rw [ha]

end SymmetryOrder.Directional.Survey
