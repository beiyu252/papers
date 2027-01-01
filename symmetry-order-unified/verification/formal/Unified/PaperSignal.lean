import Unified.SignalIntegral
import Unified.ProbeAmplitude
import Unified.PaperClosure

/-! Explicit bounds in the same torus model, simultaneously on the
algebraic sector and on the von Neumann algebra that it generates. -/
noncomputable section
namespace Unified.Paper
open Set Slab Radiation Torus Coherent FLRW Cosmos Amplify MeasureTheory
open scoped ENNReal

def SignalRange {X : Type*} (E : Errors X) (S : Set X) : Prop :=
  (∀ s ∈ Ioo (0:ℝ) 1, s*(1-s)*(Real.exp (-1)/4) ≤ profile E S s ∧
    profile E S s ≤ s/(3+s)) ∧
  ENNReal.ofReal (Real.exp (-1)/8) ≤ kosaki E S ∧
    kosaki E S ≤ ENNReal.ofReal (Real.log (4/3))

theorem T97 {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    (F : Modes freq) (G : Family width H) (t : ℝ) (ht : t ∈ Icc 0 last) :
    let W := readout F G
    let ω := vector (G.ket 0) (ket_norm G 0)
    let σ := vector (G.ket (position width (ray 0))) (ket_norm G _)
    let E := quantum ω (three_quarters ω σ)
    let S := sector W {Complex.I • (1 : H →L[ℂ] H)} t
    let M := generated (complexSector W t)
    SignalRange E S ∧ SignalRange E M := by
  intro W ω σ E S M
  have bounds : ∀ s ∈ Ioo (0:ℝ) 1, s*(1-s)*(Real.exp (-1)/4) ≤ profile E S s ∧
      profile E S s ≤ s/(3+s) :=
    signal_interval G F width_pos (ray 0) _ ht
  have ok : Calibrated E S := normalized ω (three_quarters ω σ)
    (fun r => S.smul_mem r (sector_one _ _ _))
  have hs := Cosmos.between ok (by positivity : 0 ≤ Real.exp (-1)/4) bounds
  rw [show Real.exp (-1)/4/2 = Real.exp (-1)/8 by ring] at hs
  have eq := same_information (complexSector W t) (pure_test _ (ket_norm G 0))
    (mixed_test _ _ (ket_norm G 0) (ket_norm G (position width (ray 0))))
  have p : EqOn (profile E S) (profile E M) (Ioo 0 1) := eq.1
  have k : kosaki E S = kosaki E M := eq.2.2
  refine ⟨⟨bounds,hs⟩,⟨fun s h => ?_,?_⟩⟩
  · rw [← p h]
    exact bounds _ h
  · rw [← k]
    exact hs

end Unified.Paper
