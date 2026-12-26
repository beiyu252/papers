import SymmetryOrder.Gravity.SpinLimit
import SymmetryOrder.Gravity.MetricExamples

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial

/-!
# Two metrics tested with the same gyroscope

Both models have records of full revolutions at all sufficiently large
proper distances. All such records have a common finite limit for one
model and diverge to positive infinity for the other.
-/

open EinsteinInput
variable {G a : ℝ} (ha : 0 < a) (hg : 0 < G)

include ha hg in
theorem spin_examples :
    let F := (Plummer.centralProfile ha hg).clock
    let L := (LogStar.centralProfile ha hg).clock
    conserved F.sample 0 ∧ conserved L.sample 0 ∧
    gyroReport F.sample 0 (a/(16*G)) ∧ (¬ ∃ M, gyroReport L.sample 0 M) ∧
    ∀ (P : Apparatus G) (σ : ℝ → ℝ → ℝ),
      (∃ f, record F.sample 0 P σ f) ∧ (∃ l, record L.sample 0 P σ l) ∧
      (∀ f, record F.sample 0 P σ f → Tendsto f atTop (𝓝 (a/(16*G)))) ∧
      (∀ l, record L.sample 0 P σ l → Tendsto l atTop atTop) := by
  let F := (Plummer.centralProfile ha hg).clock
  let L := (LogStar.centralProfile ha hg).clock
  obtain ⟨_,hf,_,hm,_⟩ := Plummer.finite_metric ha hg
  obtain ⟨_,hl,_,_,hn,_⟩ := LogStar.infinite_metric ha hg
  have hp : 0 < a/(16*G) := by positivity
  have hi := (gyroscope_energy L.sample 0 (fun _ _ _ => rfl)).2.2.2.2.2 hn
  have hM := (gyro_iff F.sample 0 (fun _ _ _ => rfl) hp).mpr (fun t => (hm t).1)
  have he : 0 < (F.sample 0).energy := by
    rw [((gravitational_energy F.sample 0 hf).2.2.2.2.2 0 _ (hm 0).1).2.1]
    exact ENNReal.ofReal_pos.mpr hp
  refine ⟨hf,hl,hM,?_,fun P σ => ⟨records_exist _ _ (fun _ _ _ => rfl) he P σ,
    (hi P σ).1,hM.2 P σ,(hi P σ).2⟩⟩
  rintro ⟨M,⟨P,σ,l,h⟩,hlim⟩
  exact not_tendsto_atTop_of_tendsto_nhds (hlim P σ l h) ((hi P σ).2 l h)

end Radial

end SymmetryOrder

end
