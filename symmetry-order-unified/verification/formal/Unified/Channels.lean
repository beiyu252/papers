import Unified.Bridge
import Unified.Strict
import SymmetryOrder.Prediction.Rigidity

noncomputable section
namespace Unified
open Finset Matrix SymmetryOrder SymmetryOrder.Kraus SymmetryOrder.Probe
open SymmetryOrder.Prediction.MatrixStates (statistic spectrum_value)
open scoped ComplexOrder

variable {ι : Type} [Fintype ι] [DecidableEq ι] [Nonempty ι]

/-- Quantify over spectral witnesses so neither a preferred eigenbasis
nor an eigenvalue ordering can affect the probe. -/
def entropyPreserved (E : Mat ι → Mat ι) (X : Mat ι) :=
  ∀ p q : ι → ℝ, Spectrum X p → Spectrum (E X) q → bits q = bits p

def entropyProbes (p : ι → ℝ) (E : Mat ι → Mat ι) :=
  entropyPreserved E (mixed ι) ∧ entropyPreserved E (Kraus.diag p) ∧
    entropyPreserved E (plus ι)

omit [DecidableEq ι] [Nonempty ι] in
theorem perm_bits (q : ι → ℝ) (σ : Equiv.Perm ι) :
    bits (q ∘ σ) = bits q := by
  simp only [bits, Function.comp_apply]
  rw [Equiv.sum_comp σ (fun x => q x * Real.log (q x))]

omit [DecidableEq ι] [Nonempty ι] in
theorem perm_gain (q : ι → ℝ) (σ : Equiv.Perm ι) (t : ℝ) :
    gain (q ∘ σ) t = gain q t :=
  Equiv.sum_comp σ (fun i => atom (weight ι) t (q i))

theorem gain_stat {X : Mat ι} {p : ι → ℝ} (h : Spectrum X p) :
    gain p (1/2) = statistic h.state := by
  rw [spectrum_value _ h]
  simp only [gain, half_atom, Prediction.MatrixStates.flatWeight, weight]

omit [DecidableEq ι] in
theorem bits_zero_uniform {p : ι → ℝ} (hp : Prob p) (he : bits p = 0) :
    p = fun _ => weight ι := by
  by_contra h
  obtain ⟨i,hi⟩ := Function.ne_iff.mp h
  have pos (t : ℝ) (ht : t ∈ Set.Ioo (0:ℝ) 1) : 0 < density p t := by
    rw [density_eq p ht]
    refine div_pos ?_ ht.1
    have h0 := ht.1
    have h1 := sub_pos.mpr ht.2
    unfold gain atom
    refine sum_pos' (fun j _ => div_nonneg (by positivity)
      (mix_pos (weight_pos ι) (hp.1 j) ht).le) ⟨i, mem_univ _, ?_⟩
    have hs : 0 < (p i - weight ι)^2 := sq_pos_of_ne_zero (sub_ne_zero.mpr hi)
    exact div_pos (by positivity) (mix_pos (weight_pos ι) (hp.1 i) ht)
  have hd := intervalIntegral.intervalIntegral_pos_of_pos_on
    (integrable_density hp.1) pos zero_lt_one
  rw [← integrate_gain hp.1 hp.2] at he
  exact (div_pos hd (Real.log_pos (by norm_num : (1:ℝ) < 2))).ne he.symm

omit [DecidableEq ι] in
theorem uniform_bits : bits (fun _ : ι => weight ι) = 0 := by
  have hn : (Fintype.card ι : ℝ) ≠ 0 := by positivity
  unfold bits
  rw [sum_const, card_univ, nsmul_eq_mul, ← mul_assoc, weight,
    mul_inv_cancel₀ hn, Real.log_inv]
  ring

variable {α : Type} [Fintype α]

/-- Equality in one prior or in entropy is equivalent under unital
trace-preserving Kraus evolution, for any input and any output ordering. -/
theorem unital_equivalence (K : α → Mat ι) (tp : TP K) (hu : channel K 1 = 1)
    {X : Mat ι} {p q : ι → ℝ} (hp : Spectrum X p) (hq : Spectrum (channel K X) q)
    {t : ℝ} (ht : t ∈ Set.Ioo (0:ℝ) 1) :
    gain q t = gain p t ↔ bits q = bits p := by
  obtain ⟨σ,ho⟩ := align p q
  obtain ⟨h₁,V,hv,hv',ei⟩ := hp
  obtain ⟨h₂,W,hw,hw',eo⟩ := hq.permute σ
  have hT := transition_doubly _ (changeBasis_tp K tp hv hw') (changeBasis_uni K hu hv' hw)
  have h := majorization_iff h₁ h₂ hT (spectrum_map K hw ei eo) ho ht
  rw [← perm_bits q σ, ← perm_gain q σ]
  exact h.1.trans h.2.symm

theorem entropy_white (K : α → Mat ι) (tp : TP K)
    (hw : entropyPreserved (channel K) (mixed ι)) : channel K 1 = 1 := by
  obtain ⟨q,hq⟩ := spectral (channel_state K tp mixed_spectrum.state)
  have eq : bits q = 0 := (hw _ _ mixed_spectrum hq).trans uniform_bits
  have ev := bits_zero_uniform hq.1 eq
  have h₀ : HS (channel K (mixed ι)) = HS (mixed ι) := by
    rw [spectrum_hs hq, spectrum_hs mixed_spectrum, ev]
    rfl
  have hn : (Fintype.card ι : ℂ)⁻¹ ≠ 0 :=
    inv_ne_zero (Nat.cast_ne_zero.mpr Fintype.card_pos.ne')
  exact unital K tp (remove_scale K _ _ hn h₀)

end Unified
