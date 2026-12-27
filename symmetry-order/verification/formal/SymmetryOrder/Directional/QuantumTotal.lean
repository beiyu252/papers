import SymmetryOrder.Directional.Ordered

noncomputable section

namespace SymmetryOrder.Directional.Filtered

open Prediction Rate
open Axes (Six)

open Directions

/-!
# Quantum geometry with a fixed reading rule on the spatial records
-/

variable {A X J : Type*} [Ring A] [StarRing A] [NormedAddCommGroup X] [NormedSpace ℝ X]

structure Instrument (A X J : Type*) [Ring A] [StarRing A] [NormedAddCommGroup X]
    [NormedSpace ℝ X] where
  shape : ℝ → X
  lengths : X → J → selfAdjoint A
  separate : Function.Injective lengths
  filter : X → A
  intrinsic : X → selfAdjoint A
  spatial : X → QShape.Tensor A
  rates : X → X → Six (selfAdjoint A)
  rest : ∀ x, rates x 0 = 0

def Instrument.face (g : Instrument A X J) (t : ℝ) : Face A :=
  ⟨g.filter (g.shape t),g.intrinsic (g.shape t),
    g.rates (g.shape t) (deriv g.shape t),g.spatial (g.shape t)⟩

def Instrument.fixed (g : Instrument A X J) :=
  ∀ t u j, g.lengths (g.shape t) j = g.lengths (g.shape u) j

theorem Instrument.unchanged (g : Instrument A X J) (h : g.fixed) (t u : ℝ) :
    g.face t = g.face u ∧ (g.face t).K = 0 := by
  have e : g.shape = fun _ => g.shape u := funext fun v => g.separate (funext (h v u))
  simp only [face]
  rw [e]
  simp [g.rest]

variable [Algebra ℝ A] [StarModule ℝ A] (ω : State A) {E : Type*} [AddCommGroup E] [Module ℝ E]
    (U : ℝ → Experiment E) {ι W : Type*} [LinearOrder ι] (C : W → ι → Option (Instrument A X J))
    (G i : ℝ) (D : Set ι)

def display (t : ℝ) (w : W) (l : ι) :=
  match C w l with
  | none => 0
  | some g => meter ω G i (U t) (g.face t)

def physical (t : ℝ) (w : W) (l : ι) :=
  match C w l with
  | none => 0
  | some g => QShape.ordered ω G (g.face t).patch

variable (hi : 0 < i) (h : ∀ t, (U t).I = i)
    (pos : ∀ w l g, C w l = some g → ∀ t, 0 < weight ω (g.face t).B)

include hi h pos

omit [LinearOrder ι] in
theorem exact_profile (t : ℝ) : display ω U C G i t = physical ω C G t := by
  funext w l
  unfold display physical
  cases e : C w l with
  | none => rfl
  | some g => exact directly ω _ hi (h t) G _ (pos w l g e t)

def Result (t u : ℝ) :=
  let a := display ω U C G i
  let b := physical ω C G
  let H := ⨆ w, total (fun l => b t w l - b u w l) D
  (∀ v, a v = b v) ∧ low (a t) D ≤ low (a u) D + H ∧ low (a u) D ≤ low (a t) D + H ∧
   ((∀ w l g, C w l = some g → g.fixed) →
    a t = a u ∧ low (a t) D = low (a u) D ∧ low (b t) D = low (b u) D)

theorem both (t u : ℝ) : Result ω U C G i D t u := by
  have e := exact_profile ω U C G i hi h pos
  unfold Result
  dsimp only
  refine ⟨e,?_⟩
  rw [e t,e u]
  have h₁ := perturb (physical ω C G t) (physical ω C G u)
    (fun w l => physical ω C G t w l - physical ω C G u w l) D (fun _ _ => rfl)
  refine ⟨h₁.1,h₁.2,?_⟩
  intro fixed
  have he : physical ω C G t = physical ω C G u := by
    funext w l
    unfold physical
    cases b : C w l with
    | none => rfl
    | some g => dsimp only; rw [(g.unchanged (fixed w l g b) t u).1]
  rw [he]
  exact ⟨rfl,rfl,rfl⟩

end SymmetryOrder.Directional.Filtered
