import SymmetryOrder.Quantum.CommutatorGap

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Kraus

/-! # The exact variance identity and the two-probe estimate (15) -/

open Probe
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

def average (C : Mat ι) := trace C / (Fintype.card ι : ℂ)
def scalarDist (C : Mat ι) := size (C - average C • (1 : Mat ι))

lemma size_shift (C : Mat ι) (z : ℂ) :
    size (C-z • (1 : Mat ι)) = size C + dim ι * Complex.normSq z -
      2*(trace C * conj z).re := by
  simp only [size,HS,conjTranspose_sub,conjTranspose_smul,conjTranspose_one,Matrix.mul_sub,
    Matrix.sub_mul,Matrix.mul_smul,Matrix.smul_mul,Matrix.mul_one,Matrix.one_mul,trace_sub,
    trace_smul,trace_one,smul_eq_mul,trace_conjTranspose,Complex.star_def]
  simp only [Complex.sub_re,Complex.sub_im,Complex.mul_re,Complex.mul_im,Complex.conj_re,Complex.conj_im,
    Complex.natCast_re,Complex.natCast_im,Complex.normSq_apply,dim]
  ring

lemma scalarDist_eq [Nonempty ι] (C : Mat ι) :
    scalarDist C = size C - Complex.normSq (trace C) / dim ι := by
  have hp := dim_pos ι
  have he : trace C * conj (average C) = ↑(Complex.normSq (trace C) / dim ι) := by
    rw [average,map_div₀,← mul_div_assoc,Complex.mul_conj,Complex.ofReal_div,dim,
      Complex.ofReal_natCast,map_natCast]
  rw [scalarDist,size_shift,he,Complex.ofReal_re,average,Complex.normSq_div,
    Complex.normSq_natCast]
  change size C + dim ι * (Complex.normSq (trace C)/(dim ι*dim ι)) - _ = _
  field_simp
  ring

lemma diagonal_size (v : ι → ℂ) :
    size (Matrix.diagonal v) = ∑ i, Complex.normSq (v i) := by
  rw [entries]
  simp [Matrix.diagonal_apply,apply_ite Complex.normSq]

lemma split_size (C : Mat ι) :
    size C = size (off C) + size (Matrix.diagonal C.diag) := by
  simp only [entries,← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  by_cases h : i = j <;> simp [off,h]

omit [DecidableEq ι] in
lemma complex_spread (v : ι → ℂ) :
    ∑ i, ∑ j, Complex.normSq (v i-v j) =
      2*dim ι*(∑ i, Complex.normSq (v i))-2*Complex.normSq (∑ i, v i) := by
  simp only [Complex.normSq_apply,Complex.sub_re,Complex.sub_im,Complex.re_sum,
    Complex.im_sum, Finset.sum_add_distrib]
  rw [pair_dot (fun i => (v i).re) (fun i => (v i).re),
    pair_dot (fun i => (v i).im) (fun i => (v i).im)]
  ring

theorem plus_variance [Nonempty ι] (v : ι → ℂ) :
    size (bracket (plus ι) (Matrix.diagonal v)) =
      2/dim ι * scalarDist (Matrix.diagonal v) := by
  have he (i j : ι) : bracket (plus ι) (Matrix.diagonal v) i j =
      -(v i-v j)/(Fintype.card ι:ℂ) := by
    rw [bracket,Matrix.sub_apply,Matrix.mul_diagonal,Matrix.diagonal_mul]
    simp [plus,flat,div_eq_mul_inv]
    ring
  rw [scalarDist_eq,diagonal_size,trace_diagonal,entries]
  simp only [he,Complex.normSq_div,Complex.normSq_neg,Complex.normSq_natCast,
    ← Finset.sum_div,complex_spread]
  have hp := dim_pos ι
  unfold dim at *
  field_simp

theorem eq15 [Nonempty ι] {p : ι → ℝ} {g : ℝ} (hg : 0 < g)
    (sep : ∀ i j, i ≠ j → g ≤ |p i-p j|) (C : Mat ι) :
    scalarDist C ≤ (dim ι+1)/g^2 * size (bracket (diag p) C)
      + dim ι * size (bracket (plus ι) C) := by
  let L := Matrix.diagonal C.diag
  have ht : trace L = trace C := trace_diagonal _
  have hs : scalarDist C = size (off C) + scalarDist L := by
    rw [scalarDist_eq,scalarDist_eq,ht,split_size C,add_sub_assoc]
  have he : bracket (plus ι) L = bracket (plus ι) C - bracket (plus ι) (off C) := by
    simp only [off,bracket,L,Matrix.mul_sub,Matrix.sub_mul]
    abel
  have h := (congrArg size he).trans_le (size_sub _ _)
  unfold L at h
  rw [plus_variance] at h
  have hd := dim_pos ι
  have h' : scalarDist L ≤ dim ι * (size (bracket (plus ι) C) + size (off C)) := by
    have hh := h.trans (mul_le_mul_of_nonneg_left
      (add_le_add le_rfl (state_commutes_contractively plus_state (off C))) (by norm_num))
    rw [div_mul_eq_mul_div,div_le_iff₀ hd] at hh
    unfold L
    linarith
  rw [hs,div_mul_eq_mul_div,mul_div_assoc]
  linarith only [h',mul_le_mul_of_nonneg_left (off_le hg sep C) (by linarith : 0 ≤ dim ι + 1)]

variable {α : Type*} [Fintype α]

def leak (K : α → Mat ι) := ∑ a, ∑ b, scalarDist (pair K a b)

def totalBudget (c d g eu ed ep : ℝ) :=
  (d+1)/g^2 * budget (coeff c g) ed (eta c d eu) +
  d * budget (coeff c 1) ep (eta c d eu)

/-- Estimate the total squared distance of Kraus products from the scalar line. -/
theorem leak_bound [Nontrivial ι] {K : α → Mat ι} (tp : TP K)
    {p : ι → ℝ} (hp : Prob p) {g : ℝ} (hg : 0 < g)
    (sep : ∀ i j, i ≠ j → g ≤ |p i-p j|) {c eu ed ep : ℝ}
    (hc : 0 ≤ c) (ht : c ≤ 4/3)
    (hu : err c K (mixed ι) ≤ eu) (hd : err c K (diag p) ≤ ed)
    (hb : err c K (plus ι) ≤ ep) :
    leak K ≤ 2*totalBudget c (dim ι) g eu ed ep := by
  have hgap : gap p g := by
    refine ⟨hg.le,fun i j hij => ?_⟩
    simpa only [abs_of_pos (sub_pos.mpr hij)] using
      sep j i (fun e => hij.ne (congrArg p e.symm))
  have h1 : g ≤ 1 := by
    obtain ⟨i,j,hi⟩ := exists_pair_ne ι
    exact (sep i j hi).trans (abs_le.mpr
      ⟨by linarith [hp.1 i,hp.le_one j], by linarith [hp.1 j,hp.le_one i]⟩)
  have hw := eq11 hc ht tp hu
  have hu' := eta_nonneg (dim_pos ι).le c eu
  have hd' := eq14 tp hc ht (spectrum_diagonal hp) hgap hg h1 hu' hw hd
  obtain ⟨x,hx⟩ := spectral (plus_state (ι := ι))
  have hb' := eq14 tp hc ht hx (plus_gap hx) zero_lt_one le_rfl hu' hw hb
  have hp' := dim_pos ι
  calc
    leak K ≤ (dim ι+1)/g^2 * noise K (diag p) + dim ι * noise K (plus ι) := by
      simp only [leak,noise,Finset.mul_sum,← Finset.sum_add_distrib]
      exact Finset.sum_le_sum fun _ _ => Finset.sum_le_sum fun _ _ => eq15 hg sep _
    _ ≤ _ := by
      unfold totalBudget
      linarith only [mul_le_mul_of_nonneg_left hd' (by positivity : 0 ≤ (dim ι+1)/g^2),
        mul_le_mul_of_nonneg_left hb' hp'.le]

end Kraus

end SymmetryOrder

end
