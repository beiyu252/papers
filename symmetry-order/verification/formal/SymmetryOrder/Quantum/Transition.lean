import SymmetryOrder.Quantum.Exact

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Kraus

/-! # A doubly stochastic transition fixing a simple spectrum (§5.1) -/

open Probe
variable {ι α : Type*} [Fintype ι] [DecidableEq ι] [Fintype α]

theorem fixed_transition {p : ι → ℝ} (hi : Function.Injective p) {T : Matrix ι ι ℝ}
    (ht : T ∈ doublyStochastic ℝ ι) (he : T *ᵥ p = p) : T = 1 := by
  obtain ⟨hn,hr,hc⟩ := mem_doublyStochastic.mp ht
  have row (i) : ∑ j, T i j = 1 := by simpa [mulVec,dotProduct] using congrFun hr i
  have col (j) : ∑ i, T i j = 1 := by simpa [vecMul,dotProduct] using congrFun hc j
  let cost i j := T i j * (p i-p j)^2
  have nn (i j) : 0 ≤ cost i j := mul_nonneg (hn i j) (sq_nonneg _)
  have step (i) : ∑ j, cost i j = (∑ j, T i j * p j^2) - p i^2 := by
    have h : ∑ j, T i j*p j = p i := congrFun he i
    calc
      _ = ∑ j, (T i j*p j^2 + (p i^2*T i j - 2*p i*(T i j*p j))) := by
        apply Finset.sum_congr rfl; intro j _; unfold cost; ring
      _ = _ := by rw [Finset.sum_add_distrib,Finset.sum_sub_distrib,← Finset.mul_sum,
          ← Finset.mul_sum,row,h];ring
  have total : ∑ i, ∑ j, cost i j = 0 := by
    simp_rw [step]
    rw [Finset.sum_sub_distrib,Finset.sum_comm]
    simp_rw [← Finset.sum_mul,col,one_mul,sub_self]
  have vanish (i j) (hne : i ≠ j) : T i j = 0 := by
    have h := (Finset.sum_eq_zero_iff_of_nonneg
      (fun i _ => Finset.sum_nonneg (fun j _ => nn i j))).mp total i (Finset.mem_univ _)
    have hh := (Finset.sum_eq_zero_iff_of_nonneg (fun j _ => nn i j)).mp h j (Finset.mem_univ _)
    exact (mul_eq_zero.mp hh).resolve_right (pow_ne_zero _ (sub_ne_zero.mpr (hi.ne hne)))
  ext i j
  by_cases h : i = j
  · subst j
    rw [one_apply_eq,← row i,Finset.sum_eq_single i
      (fun j _ hj => vanish i j hj.symm) (by simp)]
  rw [vanish i j h,one_apply_ne h]

theorem align_fixed [Nonempty ι] {p : ι → ℝ} (hp : Prob p) (hi : Function.Injective p)
    {K : α → Mat ι} (tp : TP K) (hu : channel K 1 = 1)
    {c : ℝ} (hc : 0 ≤ c) (ht : c ≤ 4/3)
    (hd : detector c (channel K (diag p)) = detector c (diag p)) :
    ∃ W : Mat ι, Wᴴ*W = 1 ∧ W*Wᴴ = 1 ∧
      channel K (diag p) = W * diag p * Wᴴ ∧ transition (changeBasis K 1 W) = 1 := by
  obtain ⟨y,hy⟩ := spectral (channel_state K tp (spectrum_diagonal hp).state)
  obtain ⟨σ,hσ⟩ := align p y
  have hscore : score c (y ∘ σ) = score c p := by
    rw [← detector_spectrum hc (hy.permute σ),← detector_spectrum hc (spectrum_diagonal hp),hd]
  obtain ⟨hz,W,hw,hw',ho⟩ := hy.permute σ
  have h1 : (1 : Mat ι)ᴴ*1 = 1 := by simp
  have h2 : (1 : Mat ι)*1ᴴ = 1 := by simp
  have hT := transition_doubly _ (changeBasis_tp K tp h1 hw') (changeBasis_uni K hu h2 hw)
  have hm := spectrum_map K hw (V := 1) (x := p) (by simp) ho
  have he := spectral_rigidity hc ht hp hz hT hm hσ hscore
  rw [← he] at hm ho
  exact ⟨W,hw,hw',ho,fixed_transition hi hT hm⟩

omit [Fintype ι] in
lemma branch_diagonal {L : α → Mat ι} (h : transition L = 1) (a : α) :
    L a = Matrix.diagonal (fun i => L a i i) := by
  ext i j
  by_cases e : i = j
  · subst j; simp
  have hz : ∑ b, Complex.normSq (L b i j) = 0 := by
    change transition L i j = _
    rw [h,one_apply_ne e]
  rw [Matrix.diagonal_apply_ne _ e]
  exact Complex.normSq_eq_zero.mp ((Finset.sum_eq_zero_iff_of_nonneg
    (fun b _ => Complex.normSq_nonneg (L b i j))).mp hz a (Finset.mem_univ _))

end Kraus

end SymmetryOrder

end
