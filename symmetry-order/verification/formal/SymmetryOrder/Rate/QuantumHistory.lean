import SymmetryOrder.Rate.QuantumShape
import SymmetryOrder.Rate.Envelope

noncomputable section

namespace SymmetryOrder.Rate.QShape

open Prediction Directions

/-!
# Histories of quantum instruments

In a common history algebra, equality of the length observables is
a stronger condition than equality of their scalar means. The record
can include the complete spatial collar. The apparatus is a fixed
function of the spatial records and their derivatives. Its arguments
do not include a time label, an energy or a conservation equation.
-/

variable {A X J : Type*} [Ring A] [StarRing A] [NormedAddCommGroup X] [NormedSpace ℝ X]

structure Geometry (A X J : Type*) [Ring A] [StarRing A] [NormedAddCommGroup X]
    [NormedSpace ℝ X] where
  state : ℝ → X
  lengths : X → J → selfAdjoint A
  separate : Function.Injective lengths
  filter : X → A
  curvature : X → selfAdjoint A
  radial : X → Tensor A
  velocity : X → X → Tensor A
  rest : ∀ x, velocity x 0 = 0

namespace Geometry
variable (g : Geometry A X J)

def patch (t : ℝ) : Patch A :=
  ⟨g.filter (g.state t),g.curvature (g.state t),g.velocity (g.state t) (deriv g.state t),
    g.radial (g.state t)⟩

def fixed := ∀ t u j, g.lengths (g.state t) j = g.lengths (g.state u) j

theorem frozen (h : g.fixed) (t u : ℝ) :
    g.patch t = g.patch u ∧ (g.patch t).time = 0 := by
  have e : g.state = fun _ => g.state u := funext fun s => g.separate (funext (h s u))
  simp only [patch]
  rw [e]
  simp [g.rest]

end Geometry

variable (p : State A)
    {D E C : Type*} [AddCommGroup D] [AddCommGroup E] [AddCommGroup C]
    [Module ℝ D] [Module ℝ E] [Module ℝ C]
    {P : Experiment D} {Q : Experiment E} {U : ℝ → Experiment C} {z G l : ℝ}

theorem same_data (g : Geometry A X J) (fix : g.fixed) (L : ∀ t, Link P Q (U t))
    (t u l : ℝ) :
    data p (g.patch t) (U t) l = data p (g.patch u) (U u) l := by
  have e : (U t).I = (U u).I := ((L t).transport 0).symm.trans ((L u).transport 0)
  rw [(g.frozen fix t u).1]
  simp only [data,triple,reading,(pair_mean _ _ _).1,e]

variable {ι W : Type*} [LinearOrder ι] (C₀ : W → ι → Option (Geometry A X J))

def profile (G t : ℝ) (w : W) (i : ι) :=
  match C₀ w i with
  | none => 0
  | some g => ordered p G (g.patch t)

variable (L : ∀ t, Link P Q (U t)) (hp : 0 < reference Q z) (hl : l ≠ 0)
    (pos : ∀ w i g, C₀ w i = some g → ∀ t, 0 < weight p (g.patch t).filter)

include L hp hl pos

theorem conservation (fix : ∀ w i g, C₀ w i = some g → g.fixed)
    (S : Set ι) (t u : ℝ) (G : ℝ) :
    profile p C₀ G t = profile p C₀ G u ∧
    low (profile p C₀ G t) S = low (profile p C₀ G u) S := by
  have e : profile p C₀ G t = profile p C₀ G u := by
    funext w i
    unfold profile
    cases he : C₀ w i with
    | none => rfl
    | some g =>
      dsimp only
      have a (v : ℝ) := reconstruction p (L v) hp hl (g.patch v) (pos w i g he v) (tests G _)
      rw [← (a t).2,← (a u).2,← (a t).1,← (a u).1,same_data p g (fix w i g he) L t u l]
  rw [e]
  exact ⟨rfl,rfl⟩

omit pos in
omit [LinearOrder ι] in
theorem change (s r : Patch A) (hs : 0 < weight p s.filter) (hr : 0 < weight p r.filter)
    (t u : ℝ) (G : ℝ) :
    let a := decoder G (reference Q z) l (data p s (U t) l)
    let b := decoder G (reference Q z) l (data p r (U u) l)
    a = ordered p G s ∧ b = ordered p G r ∧
    a - weight p s.filter / weight p r.filter*b =
      weight p s.filter/(2*G)*(factor p s-factor p r) := by
  have x := reconstruction p (L t) hp hl s hs (tests G _)
  have y := reconstruction p (L u) hp hl r hr (tests G _)
  refine ⟨x.1.trans x.2,y.1.trans y.2,?_⟩
  dsimp only
  rw [x.1,y.1,split p s (tests G _),split p r (tests G _)]
  by_cases hg : G = 0
  · simp [hg]
  field_simp

end SymmetryOrder.Rate.QShape
