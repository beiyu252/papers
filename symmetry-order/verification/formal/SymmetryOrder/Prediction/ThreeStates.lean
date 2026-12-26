import SymmetryOrder.Prediction.Rigidity
import SymmetryOrder.Quantum.Choi

noncomputable section

open Matrix

namespace SymmetryOrder.Prediction.MatrixStates

open Kraus Probe

/-!
# Three states suffice for the new predictive sum

The second preparation is always the fixed normalized trace; it is
not sent through an unknown channel. The forward implication first
tests the white input, so that unitality is a conclusion.
-/

variable {ι : Type*} [Fintype ι] [DecidableEq ι] [Nonempty ι]

def unchanged (E : Mat ι → Mat ι) (X : Mat ι) :=
  ∀ (h : Kraus.State X) (k : Kraus.State (E X)), statistic k = statistic h

def probes (p : ι → ℝ) (E : Mat ι → Mat ι) :=
  unchanged E (mixed ι) ∧ unchanged E (Kraus.diag p) ∧ unchanged E (plus ι)

theorem criterion {E : Mat ι → Mat ι} (hc : CPTP E)
    {p : ι → ℝ} (hp : Prob p) (hi : Function.Injective p) :
    (probes p E ↔ conjugation E) ∧ (conjugation E ↔ ∀ X, unchanged E X) := by
  have forward : probes p E → conjugation E := by
    obtain ⟨K,tp,rfl⟩ := representation hc
    rintro ⟨hm,hd,hf⟩
    have h₀ := vanishing (channel_state K tp mixed_spectrum.state)
      ((hm mixed_spectrum.state _).trans white_zero)
    have hn : (Fintype.card ι : ℂ)⁻¹ ≠ 0 :=
      inv_ne_zero (Nat.cast_ne_zero.mpr Fintype.card_ne_zero)
    have hu := unital K tp (remove_scale K _ _ hn h₀)
    exact normalized_three_probe K p hi tp h₀
      (purity K tp hu (spectrum_diagonal hp).state (hd _ _))
      (purity K tp hu plus_state (hf _ _))
  have reverse : conjugation E → ∀ X, unchanged E X := by
    rintro ⟨U,hU,hU',he⟩ X hx hy
    exact rotate_value hx hy U hU hU' (he X)
  have sample : (∀ X, unchanged E X) → probes p E :=
    fun h => ⟨h _,h _,h _⟩
  exact ⟨⟨forward,sample ∘ reverse⟩,⟨reverse,forward ∘ sample⟩⟩

theorem physical_readings {X : Mat ι} (hx : Kraus.State X)
    (V : AddSubgroup (selfAdjoint (Mat ι))) :
    let P := single (prepare hx)
    P.sym V + P.ord V = statistic hx ∧
    ∀ p, Spectrum X p → P.sym V + P.ord V = ∑ i, term (flatWeight ι) (p i) := by
  exact ⟨Trial.decompose _ _,fun p hp => (Trial.decompose _ _).trans (spectrum_value hx hp)⟩

end SymmetryOrder.Prediction.MatrixStates
