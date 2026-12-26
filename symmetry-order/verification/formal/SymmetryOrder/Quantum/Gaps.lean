import SymmetryOrder.Quantum.Order

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Probe

/-! # The exact adjacent gap convention in §§4–5 and §7 -/

variable {d : ℕ}

def gaps (x : Fin d → ℝ) : Finset ℝ :=
  ((Finset.univ : Finset (Fin d × Fin d)).filter
    (fun ij => ij.1.val+1 = ij.2.val ∧ x ij.2 < x ij.1)).image
      (fun ij => x ij.1 - x ij.2)

def gMin (x : Fin d → ℝ) : ℝ :=
  if h : (gaps x).Nonempty then (gaps x).min' h else 0

lemma mem_gaps {x : Fin d → ℝ} {g : ℝ} : g ∈ gaps x ↔
    ∃ i j : Fin d, (i.val+1 = j.val ∧ x j < x i) ∧ x i-x j = g := by
  simp [gaps,Finset.mem_image]

lemma smaller_adjacent {x : Fin d → ℝ} (hx : Antitone x) {i j : Fin d} (h : x j < x i) :
    ∃ g ∈ gaps x, g ≤ x i-x j := by
  let A := Finset.univ.filter (fun k => x k = x i)
  have hh : A.Nonempty := ⟨i,by simp [A]⟩
  let k := A.max' hh
  have hk : x k = x i := (Finset.mem_filter.mp (A.max'_mem hh)).2
  have hk' : k < j := lt_of_not_ge fun hj => (not_le_of_gt h) (hk ▸ hx hj)
  let l : Fin d := ⟨k.val+1,by omega⟩
  have hkl : k < l := by simp [l,Fin.lt_def]
  have hlj : l ≤ j := hk'
  have hdrop : x l < x k := lt_of_le_of_ne (hx hkl.le) fun he =>
    (not_le_of_gt hkl) (Finset.le_max' A l (by simp [A,he,hk]))
  exact ⟨_,mem_gaps.mpr ⟨k,l,⟨rfl,hdrop⟩,rfl⟩,
    sub_le_sub hk.le (hx hlj)⟩

theorem adjacent_gap {x : Fin d → ℝ} (hx : Antitone x) : gap x (gMin x) := by
  unfold gMin
  split_ifs with h
  · obtain ⟨i,j,⟨_,hij⟩,he⟩ := mem_gaps.mp ((gaps x).min'_mem h)
    refine ⟨he ▸ sub_nonneg.mpr hij.le,fun k l hkl => ?_⟩
    obtain ⟨g,hg,h'⟩ := smaller_adjacent hx hkl
    exact le_trans (Finset.min'_le _ _ hg) h'
  · refine ⟨le_rfl,fun i j hij => sub_nonneg.mpr hij.le⟩

theorem constant_zero (a : ℝ) : gMin (fun _ : Fin d => a) = 0 := by
  simp [gMin,gaps]

theorem strict_gap [Nontrivial (Fin d)] {x : Fin d → ℝ} (hx : StrictAnti x) :
    0 < gMin x ∧ ∀ i j, i ≠ j → gMin x ≤ |x i-x j| := by
  have hs : (gaps x).Nonempty := by
    obtain ⟨i,j,h⟩ := exists_pair_ne (Fin d)
    rcases h.lt_or_gt with h|h
    · obtain ⟨g,hg,_⟩ := smaller_adjacent hx.antitone (hx h)
      exact ⟨g,hg⟩
    · obtain ⟨g,hg,_⟩ := smaller_adjacent hx.antitone (hx h)
      exact ⟨g,hg⟩
  refine ⟨?_,fun i j hij => ?_⟩
  · rw [gMin,dif_pos hs]
    obtain ⟨i,j,⟨_,hlt⟩,he⟩ := mem_gaps.mp ((gaps x).min'_mem hs)
    exact he ▸ sub_pos.mpr hlt
  · rcases (hx.injective.ne hij).lt_or_gt with h|h
    · rw [abs_sub_comm,abs_of_pos (sub_pos.mpr h)]
      exact (adjacent_gap hx.antitone).2 _ _ h
    · rw [abs_of_pos (sub_pos.mpr h)]
      exact (adjacent_gap hx.antitone).2 _ _ h

theorem eq8 {x z : Fin d → ℝ} (hx : Prob x) (hz : Prob z)
    (ox : Antitone x) (oz : Antitone z)
    (prefixes : ∀ k ≤ d, prefixMass z k ≤ prefixMass x k)
    {c : ℝ} (hc : 0 ≤ c) (ht : c ≤ 4/3) :
    coeff c (gMin x) * (sqNorm x-sqNorm z) ≤ score c x-score c z :=
  lemma_one hx hz ox oz prefixes hc ht (adjacent_gap ox)

/-- Paper index 1 is Lean index 0. -/
def ladder (d : ℕ) (i : Fin d) : ℝ :=
  2*((d:ℝ)-i.val)/(d*(d+1:ℝ))

lemma index_sum (d : ℕ) : (∑ i : Fin d, (i.val:ℝ))*2 = d*((d:ℝ)-1) := by
  rw [Finset.sum_fin_eq_sum_range]
  have he : (∑ i ∈ Finset.range d, if _ : i < d then (i:ℝ) else 0) =
      ∑ i ∈ Finset.range d, (i:ℝ) :=
    Finset.sum_congr rfl fun i hi => dif_pos (Finset.mem_range.mp hi)
  simp only [he]
  clear he
  induction d with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ,Nat.cast_succ]
    linarith

theorem ladder_input (hd : 0 < d) : Prob (ladder d) ∧ StrictAnti (ladder d) := by
  have hp : 0 < (d:ℝ) := by exact_mod_cast hd
  refine ⟨⟨fun i => ?_,?_⟩,?_⟩
  · have hi : (i.val:ℝ) < d := by exact_mod_cast i.isLt
    exact div_nonneg (mul_nonneg (by norm_num) (sub_nonneg.mpr hi.le)) (by positivity)
  · unfold ladder
    rw [← Finset.sum_div,← Finset.mul_sum,Finset.sum_sub_distrib,Finset.sum_const,
      Finset.card_univ,Fintype.card_fin,nsmul_eq_mul,div_eq_iff (by positivity)]
    linarith [index_sum d]
  · intro i j hij
    have h : (i.val:ℝ) < j.val := by exact_mod_cast (show i.val < j.val from hij)
    unfold ladder
    exact div_lt_div_of_pos_right (by linarith) (by positivity)

end Probe

end SymmetryOrder

end
