import SymmetryOrder.Rate.Ends
import SymmetryOrder.Directional.Screen

noncomputable section

open Real Set MeasureTheory
open scoped ENNReal

namespace SymmetryOrder.Directional.Outer

open Radial Prediction Rate

variable {a G : ℝ} (ha : 0 < a) (hg : 0 < G)

/-!
# A round sphere at rest, using the same saved directional sum

At each radius the receiver gets seven offset gains for the temporal
tensor and one symmetry gain for the isotropic outward rate. The
geometrically calibrated energy is a conclusion, not a detector input.
-/

open Axes (Six)

def meter (G i R : ℝ) (s : Six ℝ → ℝ) (z : ℝ) :=
  R * (1 + Axes.sectional (Axes.reconstruct i s) - squared i z)/(2*G)

variable {A : Type*} [AddCommGroup A] [Module ℝ A] (P : Experiment A) {i : ℝ}

def result (G i : ℝ) (data : EinsteinInput G) :=
  total (fun x => meter G i (radius x) (Axes.S P 0) (P.even (data.q x))) (Ici 0)

theorem local_meter (hi : 0 < i) (same : ∀ K c, Axes.S P K c + Axes.O P K c = i)
    (G R q : ℝ) :
    meter G i R (Axes.S P 0) (P.even q) = R * (1-q^2)/(2*G) := by
  have h : P.I = i := (Axes.formula P 0 0).2.2.symm.trans (same 0 0)
  have hz := (P.inverse (show 0 < P.I by rwa [h]) q).2.1
  rw [h] at hz
  rw [meter,Survey.earlier hi same,hz,← Axes.shear_section,Axes.tangent]
  simp

theorem radial (hi : 0 < i) (same : ∀ K c, Axes.S P K c + Axes.O P K c = i)
    (data : EinsteinInput G) : result P G i data = data.energy := by
  rw [result,EinsteinInput.energy_eq,Data.energy_eq,Data.massEnergy_eq,
    Radial.Slice.energy_identity,← monotone_end]
  have e : (fun x => meter G i (radius x) (Axes.S P 0) (P.even (data.q x))) =
      data.data.spatial.cluster.m := by
    funext x
    exact local_meter P hi same _ _ _
  rw [e]

theorem temporal (same : ∀ K c, Axes.S P K c + Axes.O P K c = i)
    (c : Six ℝ) :
    Axes.S P 0 c = i/(1+Axes.square (-c)) ∧ Axes.O P 0 0 = 0 := by
  have h : P.I = i := (Axes.formula P 0 0).2.2.symm.trans (same 0 0)
  have he : Axes.read (0 : Six ℝ) = 0 := by
    funext j
    fin_cases j <;> simp [Axes.read]
  rw [(Axes.formula _ _ _).1,(Axes.formula _ _ _).2.1]
  simp [Axes.signal,Axes.dist,h,he,Axes.square]

end SymmetryOrder.Directional.Outer
