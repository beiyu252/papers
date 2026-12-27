import SymmetryOrder.Directional.QuantumGain
import SymmetryOrder.Rate.QuantumHistory

noncomputable section

namespace SymmetryOrder.Directional.Filtered

open Prediction Rate
open Axes (Six)

open QShape

/-!
# Measuring the ordered curvature after the area filter

All time and space channels use the same independent reference.
We never replace the mean of a square by the square of a mean.
-/

variable {A E : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
    [AddCommGroup E] [Module ℝ E] (ω : State A)

structure Face (A : Type*) [Ring A] [StarRing A] where
  B : A
  k : selfAdjoint A
  K : Six (selfAdjoint A)
  Z : QShape.Tensor A

def Face.patch (s : Face A) : Patch A := ⟨s.B,s.k,plane s.K,s.Z⟩

omit [Algebra ℝ A] [StarModule ℝ A] in
def spatial (B : A) (P : Experiment E) (Y : Tensor A) :=
  (S ω B P (fun _ => Y.1),S ω B P (fun _ => Y.2.1),S ω B P (fun _ => Y.2.2))

def meter (G i : ℝ) (P : Experiment E) (s : Face A) :=
  weight ω s.B/(2*G) * (QShape.linear ω s.B s.k +
    Directions.reduce i (taps ω s.B P (Axes.read s.K)) -
    Directions.reduce i (spatial ω s.B P s.Z))

theorem reconstruct {i G : ℝ} (P : Experiment E) (hi : 0 < i) (h : P.I = i)
    (s : Face A) (hw : 0 < weight ω s.B)
    {F : Directions.Rule} (f : Directions.Tests G (weight ω s.B) F) :
    meter ω G i P s = calibrated ω F s.patch ∧
    calibrated ω F s.patch = QShape.ordered ω G s.patch := by
  refine ⟨?_,expect ω s.patch hw f⟩
  rw [meter,decode _ _ _ hi h,split ω s.patch f]
  simp only [spatial,Directions.reduce,measure ω s.B P hi h,QShape.factor,Face.patch,diagonal]

theorem directly {i : ℝ} (P : Experiment E) (hi : 0 < i) (h : P.I = i)
    (G : ℝ) (s : Face A) (hw : 0 < weight ω s.B) :
    meter ω G i P s = QShape.ordered ω G s.patch := by
  have a := reconstruct ω P hi h s hw (Directions.tests G _)
  exact a.1.trans a.2

theorem change {i : ℝ} (P Q : Experiment E) (hi : 0 < i) (h : P.I = i) (e : Q.I = i)
    (G : ℝ) (s r : Face A) (hw : 0 < weight ω s.B) (hr : 0 < weight ω r.B) :
    meter ω G i P s - weight ω s.B/weight ω r.B * meter ω G i Q r =
      weight ω s.B/(2*G)*(QShape.factor ω s.patch - QShape.factor ω r.patch) := by
  rw [(reconstruct ω P hi h s hw (Directions.tests G _)).1,
    (reconstruct ω Q hi e r hr (Directions.tests G _)).1,
    split ω s.patch (Directions.tests G (weight ω s.B)),
    split ω r.patch (Directions.tests G (weight ω r.B))]
  change weight ω s.B/(2*G)*_ - _*(weight ω r.B/(2*G)*_) = _
  by_cases hg : G = 0
  · simp [hg]
  field_simp

end SymmetryOrder.Directional.Filtered
