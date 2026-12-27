import SymmetryOrder.Directional.Total
import SymmetryOrder.Directional.OneAxis
import SymmetryOrder.Directional.Transport

noncomputable section

open Real Filter Set Topology
open scoped ENNReal

namespace SymmetryOrder.Directional.Hopf

open Rate Rate.Directions

open Berger
open SymmetryOrder.Directional.Survey (earlier)
open Axes (Six)

/-!
# Two independent readings of a closed, anisotropic vacuum

The first method uses all six directional settings on every leaf.
The second needs a single horizontal channel and the field equations.
Their agreement is a physical test of the calibration and the model.
-/

variable {A : Type*} [AddCommGroup A] [Module ℝ A] (P : Experiment A)

def localReading (G i R y d : ℝ) (s : Six ℝ → ℝ) :=
  R/(2*G) * (Axes.sectional (Axes.reconstruct i s) - det (space R y d))

def survey {W : Type*} (G i a b U V : ℝ) (d : W → ℝ → ℝ) (w : W) (z : ℝ) :=
  localReading G i (R a b z) (twist a b) (d w z)
    (Axes.S P (principal (R a b z) U V))

theorem reconstruct_all {i : ℝ} (hi : 0 < i)
    (same : ∀ K c, Axes.S P K c + Axes.O P K c = i)
    {G R : ℝ} {F : Rule} (test : Tests G R F) (y d U V : ℝ) :
    localReading G i R y d (Axes.S P (principal R U V)) =
      F 0 (time R U V + space R y d) (time R U V - space R y d) := by
  rw [localReading,earlier hi same,← Axes.shear_section,Axes.tangent,mass test,space,determinant]
  simp only [principal,Axes.p0,Axes.p1,Axes.p3,psi]
  ring

theorem two_methods {W : Type*} [Nonempty W] {G i : ℝ} (hi : 0 < i)
    (same : ∀ K c, Axes.S P K c + Axes.O P K c = i)
    (hg : 0 < G) {a b U V : ℝ → ℝ} {N Λ t : ℝ} (e : At a b U V N Λ t)
    (F : W → ℝ → Rule) (d : W → ℝ → ℝ) (f : ∀ w u, Tests G (R (a t) (b t) u) (F w u)) :
    let full := survey P G i (a t) (b t) (U t) (V t) d
    let E := low full (Icc 0 π)
    full = Hopf.profile F d (a t) (b t) (U t) (V t) ∧
    E = ENNReal.ofReal (energy G (a t) (b t) (U t) (V t)) ∧
    E = ENNReal.ofReal (gravity G Λ (a t) (b t)
      (squared i (tap P (a t) (U t) (V t))/(a t)^2)) := by
  have he : P.I = i := (Axes.formula _ _ _).2.2.symm.trans (same 0 0)
  have ha := Hopf.whole hg F d f (U t) (V t)
  dsimp only
  have h₁ : survey P G i (a t) (b t) (U t) (V t) d =
      Hopf.profile F d (a t) (b t) (U t) (V t) :=
    funext fun w => funext fun z => reconstruct_all P hi same (f w z) _ _ _ _
  rw [h₁,measured P e hi he]
  exact ⟨rfl,ha.2,ha.2⟩

end SymmetryOrder.Directional.Hopf
