import SymmetryOrder.Quantum.Errors

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Probe

/-! # Constructive row repair for a column-stochastic matrix (§8.1) -/

variable {ι : Type*} [Fintype ι]

def row (T : Matrix ι ι ℝ) (i : ι) := ∑ j, T i j
def excess (T : Matrix ι ι ℝ) (i : ι) := max (row T i-1) 0
def deficit (T : Matrix ι ι ℝ) (i : ι) := max (1-row T i) 0

structure Stochastic (T : Matrix ι ι ℝ) : Prop where
  nn : ∀ i j, 0 ≤ T i j
  col : ∀ j, ∑ i, T i j = 1

namespace Stochastic
variable {T : Matrix ι ι ℝ} (h : Stochastic T)

include h

lemma maps {x : ι → ℝ} (hx : Prob x) : Prob (T *ᵥ x) := by
  refine ⟨fun i => Finset.sum_nonneg (fun j _ => mul_nonneg (h.nn i j) (hx.1 j)),?_⟩
  simp only [Matrix.mulVec,dotProduct]
  rw [Finset.sum_comm]
  simp only [← Finset.sum_mul,h.col,one_mul,hx.2]

omit h in
lemma balance (T : Matrix ι ι ℝ) (i : ι) : row T i - excess T i + deficit T i = 1 := by
  unfold excess deficit
  rcases le_total (row T i) 1 with hl|hl
  · rw [max_eq_right (sub_nonpos.mpr hl),max_eq_left (sub_nonneg.mpr hl)];ring
  · rw [max_eq_left (sub_nonneg.mpr hl),max_eq_right (sub_nonpos.mpr hl)];ring

lemma totals : ∑ i, excess T i = ∑ i, deficit T i := by
  have hs : ∑ i, row T i = ∑ _i : ι, (1:ℝ) := by
    unfold row
    rw [Finset.sum_comm]
    simp_rw [h.col]
  have hh : ∑ i, (row T i - excess T i + deficit T i) = ∑ _i : ι, (1:ℝ) :=
    Finset.sum_congr rfl (fun i _ => balance T i)
  rw [Finset.sum_add_distrib,Finset.sum_sub_distrib,hs] at hh
  linarith

lemma share [Nonempty ι] : ∃ q, Prob q ∧ ∀ i, q i * (∑ j, excess T j) = deficit T i := by
  let L := ∑ j, deficit T j
  have hn (i) : 0 ≤ deficit T i := le_max_right _ _
  have hp : 0 ≤ L := Finset.sum_nonneg fun i _ => hn i
  rw [h.totals]
  rcases hp.eq_or_lt with he|he
  · refine ⟨uniform ι,uniform_prob ι,fun i => ?_⟩
    have h1 : deficit T i ≤ L := Finset.single_le_sum (fun j _ => hn j) (Finset.mem_univ _)
    change _ * L = _
    rw [← he,mul_zero]
    exact (hn i).antisymm (h1.trans_eq he.symm)
  · refine ⟨fun i => deficit T i/L,⟨fun i => div_nonneg (hn i) hp,?_⟩,
      fun i => div_mul_cancel₀ _ he.ne'⟩
    rw [← Finset.sum_div]
    exact div_self he.ne'

lemma removable :
    ∃ A : Matrix ι ι ℝ, (∀ i j, A i j ∈ Icc 0 (T i j)) ∧ ∀ i, row A i = excess T i := by
  refine ⟨Matrix.of fun i j => excess T i/row T i*T i j,?_,?_⟩
  · intro i j
    have hn : 0 ≤ row T i := Finset.sum_nonneg fun j _ => h.nn i j
    have he : excess T i / row T i ≤ 1 := by
      rcases hn.eq_or_lt with hz|hp
      · rw [← hz,div_zero]; exact zero_le_one
      · exact (div_le_one hp).mpr (max_le (sub_le_self _ zero_le_one) hn)
    exact ⟨mul_nonneg (div_nonneg (le_max_right _ _) hn) (h.nn _ _),
      mul_le_of_le_one_left (h.nn _ _) he⟩
  · intro i
    simp only [row,of_apply,← Finset.mul_sum]
    change excess T i / row T i * row T i = _
    by_cases he : row T i = 0
    · simp [excess,he]
    exact div_mul_cancel₀ _ he

omit h in
lemma weighted_le (Y : Matrix ι ι ℝ) (hn : ∀ i j, 0 ≤ Y i j)
    {x : ι → ℝ} (hx : Prob x) (i : ι) :
    (Y *ᵥ x) i ∈ Icc 0 (row Y i) :=
  ⟨Finset.sum_nonneg fun j _ => mul_nonneg (hn i j) (hx.1 _),
   Finset.sum_le_sum fun j _ => mul_le_of_le_one_right (hn i j) (hx.le_one _)⟩

variable [Nonempty ι] [DecidableEq ι]

theorem repair :
    ∃ U ∈ doublyStochastic ℝ ι, ∀ x, Prob x → ∀ i,
      |(T *ᵥ x) i - (U *ᵥ x) i| ≤ |row T i-1| := by
  obtain ⟨A,hA,ra⟩ := h.removable
  obtain ⟨q,hq,hb⟩ := h.share
  let B := Matrix.of (fun i j => q i * (∑ k, A k j))
  have nn (i j) : 0 ≤ B i j :=
    mul_nonneg (hq.1 i) (Finset.sum_nonneg (fun k _ => (hA k j).1))
  have rb (i) : row B i = deficit T i := by
    simp only [row,B,of_apply,← Finset.mul_sum]
    rw [Finset.sum_comm]
    change q i * (∑ j, row A j) = _
    simp only [ra,hb]
  let U := T-A+B
  refine ⟨U,mem_doublyStochastic_iff_sum.mpr ⟨?_,?_,?_⟩,?_⟩
  · exact fun i j => add_nonneg (sub_nonneg.mpr (hA i j).2) (nn i j)
  · intro i
    simp only [U,Matrix.add_apply,Matrix.sub_apply,Finset.sum_add_distrib,Finset.sum_sub_distrib]
    change row T i - row A i + row B i = _
    rw [ra,rb,balance]
  · intro j
    simp only [U,Matrix.add_apply,Matrix.sub_apply,Finset.sum_add_distrib,Finset.sum_sub_distrib,
      h.col,B,of_apply,← Finset.sum_mul,hq.2,one_mul]
    ring
  · intro x hx i
    have ha := weighted_le A (fun i j => (hA i j).1) hx i
    have hh := weighted_le B nn hx i
    rw [ra] at ha
    rw [rb] at hh
    have h1 : excess T i ≤ |row T i-1| :=
      max_le (le_abs_self _) (abs_nonneg _)
    have h2 : deficit T i ≤ |row T i-1| :=
      max_le (by rw [abs_sub_comm]; exact le_abs_self _) (abs_nonneg _)
    rw [show U = T-A+B from rfl,Matrix.add_mulVec,Matrix.sub_mulVec,Pi.add_apply,Pi.sub_apply]
    exact abs_le.mpr ⟨by linarith [ha.1,hh.2],by linarith [ha.2,hh.1]⟩

theorem drop {x y : ι → ℝ} (hx : Prob x) (he : T *ᵥ x = y)
    {g c ε u : ℝ} (hc : 0 ≤ c) (ht : c ≤ 4/3)
    (hg : gap x g) (hgp : 0 < g) (hg1 : g ≤ 1) (hu : 0 ≤ u)
    (hw : (∑ i, (row T i-1)^2) ≤ u^2)
    (hf : |score c y-score c x| ≤ ε) :
    sqNorm x - sqNorm y ≤ (ε+2*u)/coeff c g := by
  subst y
  obtain ⟨U,hU,hb⟩ := h.repair
  obtain ⟨hn,_,hcol⟩ := mem_doublyStochastic_iff_sum.mp hU
  have hz : Prob (U *ᵥ x) := (Stochastic.mk hn hcol).maps hx
  apply budget_drop hc (coeff_bounds hc ht hgp hg1) (h.maps hx) hz hu _
    (doubly hx hz hc ht hg hU rfl) hf
  exact (Finset.sum_le_sum (fun i _ => by
    simpa only [sq_abs] using pow_le_pow_left₀ (abs_nonneg _) (hb x hx i) 2)).trans hw

end Stochastic

end Probe

end SymmetryOrder

end
