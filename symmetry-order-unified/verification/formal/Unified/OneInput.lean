import Unified.Probes
import Mathlib.Analysis.Calculus.Deriv.Inv

/-! Theorem 10, with the row-by-row tangent argument and an explicit
permutation. No prior ordering of the input and output spectra is assumed. -/
noncomputable section
namespace Unified
open Matrix Finset SymmetryOrder SymmetryOrder.Kraus SymmetryOrder.Probe
open scoped ComplexOrder

theorem atom_hasDerivAt {a t y : ℝ} (ha : 0 < a) (ht : t ∈ Set.Ioo (0:ℝ) 1)
    (hy : 0 ≤ y) : HasDerivAt (atom a t) (slope a t y) y := by
  have hd := mix_pos ha hy ht
  have d := ((((hasDerivAt_id' y).sub_const a).pow 2).const_mul (t*(1-t))).div
    (((hasDerivAt_id' y).const_mul t).add_const ((1-t)*a)) hd.ne'
  unfold atom slope
  convert d using 1
  simp only [Pi.pow_apply, Nat.cast_ofNat, Nat.reduceSub, pow_one]
  field_simp
  ring

variable {ι : Type} [Fintype ι] [DecidableEq ι] [Nonempty ι]
variable {p q : ι → ℝ} {T : Matrix ι ι ℝ} {t : ℝ}

omit [Nonempty ι] in
theorem transfer_remainder (p q d : ι → ℝ) (g : ℝ → ℝ)
    (hT : T ∈ doublyStochastic ℝ ι) (hm : T *ᵥ p = q) :
    (∑ i, ∑ j, T i j * (g (p j) - g (q i) - d i * (p j - q i))) =
      (∑ j, g (p j)) - ∑ i, g (q i) := by
  obtain ⟨_,hr,hc⟩ := mem_doublyStochastic_iff_sum.mp hT
  have row (i : ι) : ∑ j, T i j * (p j - q i) = 0 := by
    simp only [mul_sub, sum_sub_distrib]
    rw [← sum_mul, hr, one_mul]
    exact sub_eq_zero.mpr (congrFun hm i)
  have cancel (i : ι) : ∑ j, T i j * (d i * (p j - q i)) = 0 := by
    simp_rw [← mul_assoc, mul_comm (T i _) (d i), mul_assoc]
    rw [← mul_sum, row, mul_zero]
  calc
    _ = ∑ i, ((∑ j, T i j * g (p j)) - g (q i)) := by
      refine sum_congr rfl fun i _ => ?_
      simp_rw [mul_sub _ (g _ - g _), sum_sub_distrib, cancel, sub_zero,
        mul_sub, sum_sub_distrib]
      rw [← sum_mul,hr,one_mul]
    _ = _ := by
      rw [sum_sub_distrib, sum_comm]
      congr 1
      exact sum_congr rfl fun j _ => by rw [← sum_mul,hc,one_mul]

/-- Every nonzero transition connects equal values in the equality case. -/
theorem transition_equality (hp : Prob p) (hq : Prob q) (hT : T ∈ doublyStochastic ℝ ι)
    (hm : T *ᵥ p = q) (ht : t ∈ Set.Ioo (0:ℝ) 1) :
    gain q t = gain p t ↔ ∀ i j, 0 < T i j → p j = q i := by
  let a := weight ι
  let f := atom a t
  let d := fun i => slope a t (q i)
  let R := fun i j => f (p j) - f (q i) - d i * (p j - q i)
  have h₁ := ht.1
  have h₂ := sub_pos.mpr ht.2
  have h₃ : 0 < a := weight_pos ι
  have h (i j : ι) : 0 ≤ R i j ∧ (R i j = 0 ↔ p j = q i) := by
    have hd := mul_pos (mix_pos h₃ (hp.1 j) ht) (pow_pos (mix_pos h₃ (hq.1 i) ht) 2)
    unfold R f d
    rw [remainder h₃ ht (hp.1 j) (hq.1 i)]
    refine ⟨div_nonneg (by positivity) hd.le, ?_⟩
    rw [div_eq_zero_iff, or_iff_left hd.ne', mul_eq_zero,
      or_iff_right (show t * (1-t) * a^2 ≠ 0 by positivity), sq_eq_zero_iff, sub_eq_zero]
  have hn (i j : ι) : 0 ≤ T i j * R i j :=
    mul_nonneg (nonneg_of_mem_doublyStochastic hT) (h i j).1
  have hs : ∑ i, ∑ j, T i j * R i j = gain p t - gain q t :=
    transfer_remainder p q d f hT hm
  rw [eq_comm, ← sub_eq_zero, ← hs]
  constructor
  · intro e i j hij
    have ri := (sum_eq_zero_iff_of_nonneg fun k _ =>
      sum_nonneg fun l _ => hn k l).mp e i (mem_univ i)
    have rj := (sum_eq_zero_iff_of_nonneg fun l _ => hn i l).mp ri j (mem_univ j)
    exact (h i j).2.mp ((mul_eq_zero.mp rj).resolve_left hij.ne')
  · intro e
    refine sum_eq_zero fun i _ => sum_eq_zero fun j _ => ?_
    rcases (show 0 ≤ T i j from nonneg_of_mem_doublyStochastic hT).eq_or_lt with h0 | hpos
    · rw [← h0, zero_mul]
    · rw [(h i j).2.mpr (e i j hpos), mul_zero]

/-- Both scalar equalities are equivalent to equality including every
repeated and zero eigenvalue. Failure is strict in both inequalities. -/
theorem unital_spectrum {E : Mat ι → Mat ι} (hc : CPTP E) (hu : E 1 = 1)
    {X : Mat ι} (hp : Spectrum X p) (hq : Spectrum (E X) q)
    (ht : t ∈ Set.Ioo (0:ℝ) 1) :
    let iso := ∃ σ : Equiv.Perm ι, q ∘ σ = p
    (gain q t = gain p t ↔ iso) ∧ (bits q = bits p ↔ iso) ∧
    (¬iso → gain q t < gain p t ∧ bits q < bits p) := by
  obtain ⟨K,tp,rfl⟩ := representation hc
  obtain ⟨σ,ho⟩ := align p q
  obtain ⟨h₁,V,hv,hv',ei⟩ := hp
  obtain ⟨h₂,W,hw,hw',eo⟩ := hq.permute σ
  have hT := transition_doubly _ (changeBasis_tp K tp hv hw') (changeBasis_uni K hu hv' hw)
  have hs := spectrum_map K hw ei eo
  have h := majorization_iff h₁ h₂ hT hs ho ht
  dsimp only
  refine ⟨⟨fun g => ⟨σ, (h.1.mp ((perm_gain q σ t).trans g)).symm⟩, ?_⟩,
    ⟨fun g => ⟨σ, (h.2.mp ((perm_bits q σ).trans g)).symm⟩, ?_⟩, ?_⟩
  · rintro ⟨π,rfl⟩
    exact (perm_gain q π t).symm
  · rintro ⟨π,rfl⟩
    exact (perm_bits q π).symm
  · intro ne
    have hne : p ≠ q ∘ σ := fun e => ne ⟨σ,e.symm⟩
    rw [← perm_gain q σ, ← perm_bits q σ]
    exact ⟨strict_gain h₁ h₂ hT hs ho hne ht, strict_bits h₁ h₂ hT hs ho hne⟩

end Unified
