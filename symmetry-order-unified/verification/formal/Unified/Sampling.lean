import Unified.Polynomial
import Unified.Integral
import SymmetryOrderLaw.Equivalence

noncomputable section
namespace Unified
open Finset SymmetryOrderLaw Sampling

def shift (a t : ℝ) := a * (1-t) / t

theorem shift_pos {a t : ℝ} (ha : 0 < a) (ht : t ∈ Set.Ioo (0:ℝ) 1) :
    0 < shift a t := div_pos (mul_pos ha (sub_pos.mpr ht.2)) ht.1

theorem shift_inj {a : ℝ} (ha : 0 < a) :
    Set.InjOn (shift a) (Set.Ioo (0:ℝ) 1) := by
  intro t ht u hu e
  have h := (div_eq_div_iff ht.1.ne' hu.1.ne').mp e
  apply mul_left_cancel₀ ha.ne'
  linarith

theorem atom_shift {a t x : ℝ} (ha : 0 < a) (ht : t ∈ Set.Ioo (0:ℝ) 1) (hx : 0 ≤ x) :
    atom a t x = (1-t)*(x - 2*a - shift a t + (shift a t + a)^2 * (1/(x+shift a t))) := by
  have ht0 := ht.1
  have h := add_pos_of_nonneg_of_pos hx (shift_pos ha ht)
  have e : t*x+(1-t)*a = t*(x+shift a t) := by
    unfold shift
    field_simp
  rw [atom, e]
  field_simp
  ring

variable {ι : Type} [Fintype ι] [Nonempty ι]

theorem gain_shift {p : ι → ℝ} (hp : ∀ i, 0 ≤ p i) (hn : ∑ i, p i = 1)
    {t : ℝ} (ht : t ∈ Set.Ioo (0:ℝ) 1) :
    let a := weight ι
    let z := shift a t
    gain p t = (1-t)*(1 - ∑ _i : ι, 2*a - ∑ _i : ι, z +
      (z+a)^2 * ∑ i, 1/(p i+z)) := by
  unfold gain
  simp_rw [fun i => atom_shift (weight_pos ι) ht (hp i)]
  rw [← Finset.mul_sum, sum_add_distrib, sum_sub_distrib, sum_sub_distrib, hn,
    ← Finset.mul_sum, ← Finset.mul_sum]

theorem recover_shift {p q : ι → ℝ} (hp : ∀ i, 0 ≤ p i) (hq : ∀ i, 0 ≤ q i)
    (np : ∑ i, p i = 1) (nq : ∑ i, q i = 1) {t : ℝ} (ht : t ∈ Set.Ioo (0:ℝ) 1)
    (e : gain p t = gain q t) :
    ∑ i, 1/(p i + shift (weight ι) t) = ∑ i, 1/(q i + shift (weight ι) t) := by
  rw [gain_shift hp np ht, gain_shift hq nq ht] at e
  have h := add_pos (shift_pos (weight_pos ι) ht) (weight_pos ι)
  exact mul_left_cancel₀ (pow_ne_zero 2 h.ne')
    (add_left_cancel (mul_left_cancel₀ (sub_pos.mpr ht.2).ne' e))

/-- d-1 distinct priors suffice to identify all multiplicities. -/
theorem finite_test {p q : ι → ℝ} (hp : ∀ i, 0 ≤ p i) (hq : ∀ i, 0 ≤ q i)
    (np : ∑ i, p i = 1) (nq : ∑ i, q i = 1)
    (T : Finset ℝ) (size : T.card + 1 = Fintype.card ι)
    (inside : ∀ t ∈ T, t ∈ Set.Ioo (0:ℝ) 1) :
    (∀ t ∈ T, gain p t = gain q t) ↔
    ∀ a : ℝ, (univ.filter (fun i => p i = a)).card =
      (univ.filter (fun i => q i = a)).card := by
  constructor
  · intro e
    let Z := T.image (shift (weight ι))
    have hc : Z.card + 1 = Fintype.card ι := by
      rw [show Z.card = T.card from card_image_of_injOn
        ((shift_inj (weight_pos ι)).mono (show (T : Set ℝ) ⊆ Set.Ioo 0 1 from
          fun {t} ht => inside t ht)), size]
    apply roots_card
    apply enough_shifts hp hq (np.trans nq.symm) Z hc
    · intro z hz
      obtain ⟨t,ht,rfl⟩ := mem_image.mp hz
      exact shift_pos (weight_pos ι) (inside t ht)
    · intro z hz
      obtain ⟨t,ht,rfl⟩ := mem_image.mp hz
      exact recover_shift hp hq np nq (inside t ht) (e t ht)
  · intro e t _
    exact all_statistics (powers_of_multiplicity p q e) (atom (weight ι) t)

theorem finite_test_bits {p q : ι → ℝ} (hp : ∀ i, 0 ≤ p i) (hq : ∀ i, 0 ≤ q i)
    (np : ∑ i, p i = 1) (nq : ∑ i, q i = 1)
    (T : Finset ℝ) (size : T.card + 1 = Fintype.card ι)
    (inside : ∀ t ∈ T, t ∈ Set.Ioo (0:ℝ) 1) (e : ∀ t ∈ T, gain p t = gain q t) :
    bits p = bits q := by
  have h := (finite_test hp hq np nq T size inside).mp e
  unfold bits
  rw [all_statistics (powers_of_multiplicity p q h) (fun x => x * Real.log x)]

end Unified
