import SymmetryOrder.Quantum.Majorization

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Probe

/-! # Two sufficient conditions for the supporting inequality in Lemma 1 -/

variable {ι : Type*} [Fintype ι]

theorem positive_gap [Nonempty ι] (x : ι → ℝ) : ∃ g, 0 < g ∧ g ≤ 1 ∧ gap x g := by
  let f := fun ij : ι × ι => if x ij.1 < x ij.2 then x ij.2-x ij.1 else 1
  obtain ⟨p,_,h⟩ := Finset.exists_min_image Finset.univ f Finset.univ_nonempty
  obtain ⟨i⟩ := ‹Nonempty ι›
  have hp : 0 < f p := by unfold f;split <;> linarith
  refine ⟨f p,hp,by simpa [f] using h (i,i) (Finset.mem_univ _),hp.le,?_⟩
  intro i j hij
  simpa [f,hij] using h (i,j) (Finset.mem_univ _)

theorem purity_strict {x z : ι → ℝ} (h : dominates x z) (hne : x ≠ z) :
    sqNorm z < sqNorm x := by
  have h1 := h z (fun _ _ _ hz => hz)
  have h2 : 0 < ∑ i, (x i-z i)^2 := by
    obtain ⟨i,hi⟩ := Function.ne_iff.mp hne
    exact Finset.sum_pos' (fun _ _ => sq_nonneg _) ⟨i,Finset.mem_univ _,sq_pos_of_ne_zero
      (sub_ne_zero.mpr hi)⟩
  have he : sqNorm x - sqNorm z =
      (∑ i, (x i-z i)^2) + 2*∑ i, z i*(x i-z i) := by
    rw [sqNorm,sqNorm,← Finset.sum_sub_distrib,Finset.mul_sum,← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl (fun _ _ => by ring)
  linarith

theorem strict_descent [Nonempty ι] {x z : ι → ℝ} (hx : Prob x) (hz : Prob z)
    {c : ℝ} (hc : 0 ≤ c) (ht : c ≤ 4/3) (hd : dominates x z) (hne : x ≠ z) :
    score c z < score c x := by
  obtain ⟨g,h1,h2,hg⟩ := positive_gap x
  have hp := mul_pos (coeff_bounds hc ht h1 h2).1 (sub_pos.mpr (purity_strict hd hne))
  exact sub_pos.mp (hp.trans_le (majorization hx hz hc ht hg hd))

/-- In the sorted formulation, prefix k has exactly k terms. -/
def atIndex {d : ℕ} (x : Fin d → ℝ) (i : ℕ) := if h : i < d then x ⟨i,h⟩ else 0
def prefixMass {d : ℕ} (x : Fin d → ℝ) (k : ℕ) := ∑ i ∈ Finset.range k, atIndex x i

theorem sorted {d : ℕ} {x z : Fin d → ℝ} (hx : Prob x) (hz : Prob z)
    (ox : Antitone x) (oz : Antitone z)
    (prefixes : ∀ k ≤ d, prefixMass z k ≤ prefixMass x k) :
    dominates x z := by
  intro a ha
  have oa : Antitone a := fun _ _ h => ha _ _ (ox h) (oz h)
  let g := fun i => atIndex x i - atIndex z i
  have e : ∑ i ∈ Finset.range d, g i = 0 := by
    rw [← Fin.sum_univ_eq_sum_range]
    simp [g,atIndex,Finset.sum_sub_distrib,hx.2,hz.2]
  have h := Finset.sum_range_by_parts (atIndex a) g d
  have hn : ∑ i ∈ Finset.range (d-1),
      (atIndex a (i+1)-atIndex a i) * (∑ j ∈ Finset.range (i+1),g j) ≤ 0 := by
    apply Finset.sum_nonpos
    intro i hi
    have hi' := Finset.mem_range.mp hi
    apply mul_nonpos_of_nonpos_of_nonneg
    · have h1 : i+1 < d := by omega
      rw [atIndex,atIndex,dif_pos h1,dif_pos (by omega : i < d)]
      exact sub_nonpos.mpr (oa (Nat.le_succ i))
    · unfold g
      rw [Finset.sum_sub_distrib]
      exact sub_nonneg.mpr (prefixes _ (by omega))
  simp only [smul_eq_mul,e,mul_zero,zero_sub] at h
  have h0 : 0 ≤ ∑ i ∈ Finset.range d, atIndex a i * g i := (neg_nonneg.mpr hn).trans_eq h.symm
  rw [← Fin.sum_univ_eq_sum_range] at h0
  simpa [g,atIndex] using h0

theorem lemma_one {d : ℕ} {x z : Fin d → ℝ} (hx : Prob x) (hz : Prob z)
    (ox : Antitone x) (oz : Antitone z)
    (prefixes : ∀ k ≤ d, prefixMass z k ≤ prefixMass x k)
    {c g : ℝ} (hc : 0 ≤ c) (ht : c ≤ 4/3) (hg : gap x g) :
    coeff c g * (sqNorm x-sqNorm z) ≤ score c x-score c z :=
  majorization hx hz hc ht hg (sorted hx hz ox oz prefixes)

variable [DecidableEq ι]

lemma reorder {T : Matrix ι ι ℝ} (ht : T ∈ doublyStochastic ℝ ι) (σ : Equiv.Perm ι) :
    T.submatrix σ id ∈ doublyStochastic ℝ ι := by
  obtain ⟨h,h1,h2⟩ := mem_doublyStochastic.mp ht
  refine mem_doublyStochastic.mpr ⟨fun _ _ => h _ _,?_,?_⟩
  · exact funext (fun i => congrFun h1 (σ i))
  · funext j
    exact (Equiv.sum_comp σ (fun i => (1:ℝ)*T i j)).trans (congrFun h2 j)

theorem doubly {x z : ι → ℝ} (hx : Prob x) (hz : Prob z)
    {c g : ℝ} (hc : 0 ≤ c) (ht : c ≤ 4/3) (hg : gap x g)
    {T : Matrix ι ι ℝ} (hT : T ∈ doublyStochastic ℝ ι) (he : T *ᵥ x = z) :
    corrected c (coeff c g) z ≤ corrected c (coeff c g) x := by
  obtain ⟨σ,hσ⟩ := Kraus.align x z
  have hp : Prob (z ∘ σ) := ⟨fun _ => hz.1 _,(Equiv.sum_comp σ z).trans hz.2⟩
  have h : dominates x (z ∘ σ) := by
    intro a ha
    simp only [mul_sub,Finset.sum_sub_distrib]
    exact sub_nonneg.mpr (support (reorder hT σ) (by rw [← he]; rfl) a
      (fun _ _ h => ha _ _ h.le (hσ h)))
  have hs : sqNorm (z ∘ σ) = sqNorm z := Equiv.sum_comp σ (fun i => z i^2)
  have hf : score c (z ∘ σ) = score c z := Equiv.sum_comp σ (fun i => f c (z i))
  have hi := majorization hx hp hc ht hg h
  rw [hs,hf] at hi
  unfold corrected
  linarith

end Probe

end SymmetryOrder

end
