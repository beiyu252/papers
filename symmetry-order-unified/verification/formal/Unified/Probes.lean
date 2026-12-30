import Unified.Channels
import SymmetryOrder.Prediction.ThreeStates

noncomputable section
namespace Unified
open Matrix SymmetryOrder SymmetryOrder.Kraus SymmetryOrder.Probe
open SymmetryOrder.Prediction.MatrixStates (unchanged probes criterion)
open scoped ComplexOrder

variable {ι : Type} [Fintype ι] [DecidableEq ι] [Nonempty ι]

theorem unchanged_iff_entropy {α : Type} [Fintype α] (K : α → Mat ι) (tp : TP K)
    (hu : channel K 1 = 1) (X : Mat ι) :
    unchanged (channel K) X ↔ entropyPreserved (channel K) X := by
  have ht : (1/2 : ℝ) ∈ Set.Ioo (0:ℝ) 1 := by constructor <;> norm_num
  constructor
  · intro h p q hp hq
    apply (unital_equivalence K tp hu hp hq ht).mp
    rw [gain_stat hp, gain_stat hq]
    exact h hp.state hq.state
  · intro h hx hy
    obtain ⟨p,hp⟩ := spectral hx
    obtain ⟨q,hq⟩ := spectral hy
    have e := (unital_equivalence K tp hu hp hq ht).mpr (h p q hp hq)
    rw [gain_stat hp, gain_stat hq] at e
    exact e

/-- The three specified probes certify a common unitary even when
the measured invariant is entropy deficit rather than prediction gain. -/
theorem entropy_criterion {E : Mat ι → Mat ι} (hc : CPTP E)
    {p : ι → ℝ} (hp : Prob p) (hi : Function.Injective p) :
    (entropyProbes p E ↔ probes p E) ∧ (entropyProbes p E ↔ conjugation E) ∧
    (conjugation E ↔ ∀ X, entropyPreserved E X) := by
  obtain ⟨K,tp,rfl⟩ := representation hc
  have orig := criterion hc hp hi
  have forward : entropyProbes p (channel K) → probes p (channel K) := by
    rintro ⟨hw,hd,hf⟩
    have e := unchanged_iff_entropy K tp (entropy_white K tp hw)
    exact ⟨(e _).mpr hw,(e _).mpr hd,(e _).mpr hf⟩
  have back : conjugation (channel K) → ∀ X, entropyPreserved (channel K) X := by
    intro h X
    have hu : channel K 1 = 1 := by
      obtain ⟨U,_,hU',eq⟩ := h
      rw [eq, Matrix.mul_one, hU']
    exact (unchanged_iff_entropy K tp hu X).mp (orig.2.mp h X)
  have sample : (∀ X, entropyPreserved (channel K) X) → entropyProbes p (channel K) :=
    fun h => ⟨h _,h _,h _⟩
  have eq : entropyProbes p (channel K) ↔ probes p (channel K) :=
    ⟨forward,sample ∘ back ∘ orig.1.mp⟩
  exact ⟨eq, eq.trans orig.1, back, orig.1.mp ∘ forward ∘ sample⟩

end Unified
