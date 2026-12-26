import SymmetryOrder.Rate.Rigid
import SymmetryOrder.Rate.Variation

noncomputable section

open Set
open scoped ENNReal

namespace SymmetryOrder.Rate.Directions

/-!
# Prescribed sweeps and a least total over a fixed class

Use zero only for a regular limiting cap. The class of allowable
sweeps is part of the specification. The estimates avoid subtraction
of infinite numbers. They include the single-sweep case.
-/

variable {X V : Type*} [MeasurableSpace X] [AddCommGroup V] [Module ℝ V]
    {A B D : Type*} [AddCommGroup A] [AddCommGroup B] [AddCommGroup D]
    [Module ℝ A] [Module ℝ B] [Module ℝ D]
    {P : Experiment A} {Q : Experiment B} {U : ℝ → Experiment D} {z G : ℝ}
    {ι W : Type*} [LinearOrder ι]

def low (m : W → ι → ℝ) (S : Set ι) := ⨅ w, total (m w) S

theorem perturb (f g d : W → ι → ℝ) (S : Set ι)
    (e : ∀ w i, f w i - g w i = d w i) :
    let b := ⨆ w, total (d w) S
    low f S ≤ low g S + b ∧ low g S ≤ low f S + b := by
  dsimp only [low]
  rw [ENNReal.iInf_add,ENNReal.iInf_add]
  have h (w : W) := change (f w) (g w) S
  simp only [e] at h
  constructor
  · refine le_iInf fun w => (iInf_le _ w).trans ?_
    exact (h w).1.trans (add_le_add le_rfl (le_iSup (fun w => total (d w) S) w))
  · refine le_iInf fun w => (iInf_le _ w).trans ?_
    exact (h w).2.trans (add_le_add le_rfl (le_iSup (fun w => total (d w) S) w))

variable (C : W → ι → Option (Rods X V)) (S : Set ι) (F : W → ι → ℝ → Rule)

def actual (t : ℝ) (w : W) (i : ι) :=
  match C w i with
  | none => 0
  | some r => (r.screen t).calibrated (F w i t)

def profile (G t : ℝ) (w : W) (i : ι) :=
  match C w i with
  | none => 0
  | some r => (r.screen t).R/(2*G)*(r.screen t).factor

def delta (G t u : ℝ) (w : W) (i : ι) :=
  match C w i with
  | none => 0
  | some r =>
    let a := r.screen t
    let b := r.screen u
    (a.R/b.R-1)*b.calibrated (F w i u) + a.R/(2*G)*(a.factor-b.factor)

variable (L : ∀ t, Link P Q (U t)) (hp : 0 < reference Q z)
    (cal : ∀ w i r, C w i = some r → ∀ t, Tests G (r.screen t).R (F w i t))
    (loc : ∀ w i r, C w i = some r → r.Local)
    (fixed : ∀ w i r, C w i = some r → r.room.fixed)

include L hp cal

omit [LinearOrder ι] in
theorem history (t : ℝ) : actual C F t = profile C G t := by
  funext w i
  unfold actual profile
  cases e : C w i with
  | none => rfl
  | some r => exact ((r.screen t).local_rule (L t) hp (cal w i r e t)).2.1

theorem relation (t u : ℝ) :
    let E := fun t => low (actual C F t) S
    let b := ⨆ w, total (delta C F G t u w) S
    E t = low (profile C G t) S ∧ E t ≤ E u + b ∧ E u ≤ E t + b := by
  refine ⟨congrArg (fun m => low m S) (history C F L hp cal t),?_⟩
  apply perturb
  intro w i
  unfold actual delta
  cases e : C w i with
  | none => exact sub_zero _
  | some r =>
    dsimp only
    have he := (r.screen u).scale (r.screen t) (cal w i r e u) (cal w i r e t) (L t) hp
    linarith

include loc fixed

theorem constant (t u : ℝ) :
    actual C F t = actual C F u ∧
    (∀ w, total (actual C F t w) S = total (actual C F u w) S) ∧
    low (actual C F t) S = low (actual C F u) S := by
  have a : actual C F t = actual C F u := by
    funext w i
    unfold actual
    cases e : C w i with
    | none => rfl
    | some r => exact r.conservation (loc w i r e) (fixed w i r e) L hp (cal w i r e) t u
  rw [a]
  exact ⟨rfl,fun _ => rfl,rfl⟩

end SymmetryOrder.Rate.Directions
