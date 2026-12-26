import SymmetryOrder.Rate.Detector
import SymmetryOrder.Rate.Observables
import SymmetryOrder.Prediction.Analyzer

noncomputable section

open Real

namespace SymmetryOrder.Rate.Directions

open Prediction.Analyzer

/-!
# What the reference actually contributes

Both contrasts below are realized by bona fide normalized preparations.
The same six even numbers, at the same dimensionless intrinsic curvature,
do not fix a reading if the reference is missing. Conversely one extra
uncoupled gain at the late time provides a fresh local calibration.
-/

def labels (v : ℝ) (h : |v| ≤ 1) : Experiment Score :=
  observe (prep (by norm_num : |(1:ℝ)| ≤ 1) h)
    (prep (by norm_num : |-(1:ℝ)| ≤ 1) (show |-v| ≤ 1 by rwa [abs_neg]))

theorem size (v : ℝ) (h : |v| ≤ 1) : (labels v h).I = (1+v^2)/4 := by
  change (setup (by norm_num : |(1:ℝ)| ≤ 1) h).total/2 = _
  rw [unrestricted]
  ring

def dyad : Form := (√3,1,1)
def ones : Form := (1,1,1)

theorem sparse {F : Rule} {G R : ℝ} (hg : 0 < G) (hr : 0 < R) (h : Tests G R F) :
    let Q := labels 0 (by norm_num)
    let U := labels 1 (by norm_num)
    Q.I = 1/4 ∧ U.I = 1/2 ∧
    sample Q.even unit = sample U.even dyad ∧ sample Q.even 0 = sample U.even ones ∧
    F 1 (dyad+ones) (dyad-ones) - F 1 (unit+0) (unit-0) = R/(2*G) ∧
    0 < R/(2*G) := by
  dsimp only
  rw [h.resolve,h.resolve]
  have e (v : ℝ) (h : |v| ≤ 1) (x : ℝ) :
      (labels v h).even x = (1+v^2)/4/(1+x^2) := by rw [((labels v h).readings x).1,size]
  norm_num [size,sample,e,dyad,unit,ones,det,Real.sq_sqrt]
  constructor
  · ring
  · positivity

theorem local_reference {D : Type*} [AddCommGroup D] [Module ℝ D]
    (U : Experiment D) (hp : 0 < U.I) (X : Form) :
    reduce (U.even 0) (sample U.even X) = det X := by
  have he : U.even 0 = U.I := by simp [(U.readings _).1]
  simp only [he,reduce,sample,(U.inverse hp _).2.1,det]

end SymmetryOrder.Rate.Directions
