import SymmetryOrder.Gravity.PredictionEnergy
import SymmetryOrder.Gravity.MetricExamples
import SymmetryOrder.Gravity.ClosedCounterexample

noncomputable section

open Real Filter Set MeasureTheory
open scoped Topology ENNReal

namespace SymmetryOrder.Radial

open Prediction Prediction.Analyzer

/-!
# Revisiting the original examples with the new gains

A bounded conserved array, even with bounded corrected integrals at
every positive scale, need not yield a finite energy. Measured binary
contrasts can encode the full two original curves on a round closed
space but cannot select a unique extension.
-/

variable {a G : ℝ}

theorem Data.Clock.prediction {D : Data G} (A : D.Clock) :
    EinsteinInput.sameTotals A.sample 0 ∧ EinsteinInput.conclusion A.sample 0 :=
  EinsteinInput.fixed_prediction _ _ (fun _ _ _ => rfl)

theorem finite_prediction (ha : 0 < a) (hg : 0 < G) :
    let A := (Plummer.centralProfile ha hg).clock
    EinsteinInput.sameTotals A.sample 0 ∧
    (∀ t, (A.sample t).reports (a/(16*G)) ∧ 0 < (A.sample t).binding ∧
      a/(16*G) = (A.sample t).inertia.toReal - (A.sample t).binding.toReal) ∧
    (∃! M : ℝ, 0 < M ∧ ∀ t, (A.sample t).reports M) := by
  let A := (Plummer.centralProfile ha hg).clock
  obtain ⟨_,_,_,h,h'⟩ := Plummer.finite_metric ha hg
  obtain ⟨hp,_,_,_,hm⟩ := A.prediction
  exact ⟨hp,fun t => ⟨(h t).1,(h t).2.1,hm t _ (h t).1⟩,h'⟩

theorem infinite_prediction (ha : 0 < a) (hg : 0 < G) :
    let A := (LogStar.centralProfile ha hg).clock
    EinsteinInput.sameTotals A.sample 0 ∧
    (∀ t s x, 0 < s → 0 < x → (A.sample t).experiment s x < 1/2) ∧
    (∃ B : ℝ≥0∞, B < ∞ ∧ ∀ t s, 0 < s → (A.sample t).accumulated s ≤ B) ∧
    (¬ Cluster.tailBound (A.sample 0).sum) ∧
    ∀ t, (A.sample t).energy = ∞ ∧ ¬ ∃ M : ℝ, (A.sample t).reports M := by
  let A := (LogStar.centralProfile ha hg).clock
  obtain ⟨_,_,_,⟨B,hf,hb⟩,h,h'⟩ := LogStar.infinite_metric ha hg
  exact ⟨A.prediction.1,fun t _ _ hs hx => ((A.sample t).decode_local hx hs).2.1,
    ⟨B,hf,fun t s hs => ((A.sample t).accumulate hs).le.trans (hb t s hs)⟩,h,
    fun t => ⟨(h' t).1,(h' t).2.2⟩⟩

theorem empty_meter : info (meter 0 0) = 0 := by
  rw [(channels (x := 0) le_rfl (y := 0) le_rfl).2.2]
  norm_num

/-- A branch using an inner equator may be assigned different positive
multipliers even after the original local records have been recovered. -/
theorem closed_prediction (W : Closed.World) (s : ℝ) :
    let x := phi (s^2*(1/W.a^2))
    decode (info (meter x 0)) = x ∧
    ∃ m n : ℝ, 0 < m ∧ m < n ∧ W.extendsTo m ∧ W.extendsTo n :=
  ⟨memory (phi_nonneg _) (Trial.identical _),W.separated⟩

end SymmetryOrder.Radial
