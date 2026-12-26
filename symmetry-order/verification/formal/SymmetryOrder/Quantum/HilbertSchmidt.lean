import SymmetryOrder.Quantum.Repair

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Kraus

/-! # Matrix estimates for the unital defect and the loss of purity -/

open Probe
variable {ι α : Type*} [Fintype ι] [Fintype α]

def size (X : Mat ι) := (HS X).re

lemma entries (X : Mat ι) :
    size X = ∑ i, ∑ j, Complex.normSq (X i j) := by
  simp only [size,HS,Matrix.trace,Matrix.diag_apply,Matrix.mul_apply,Matrix.conjTranspose_apply,
    Complex.star_def,Complex.mul_conj,Complex.re_sum,Complex.ofReal_re]

lemma size_nonneg (X : Mat ι) : 0 ≤ size X := by
  rw [entries]
  exact Finset.sum_nonneg (fun _ _ => Finset.sum_nonneg (fun _ _ => Complex.normSq_nonneg _))

lemma hs_real (X : Mat ι) : HS X = (size X : ℂ) := by
  rw [entries]
  simp only [HS,Matrix.trace,Matrix.diag_apply,Matrix.mul_apply,Matrix.conjTranspose_apply,
    Complex.star_def,Complex.mul_conj,Complex.ofReal_sum]

lemma size_add_sub (X Y : Mat ι) : size (X+Y) + size (X-Y) = 2*(size X+size Y) := by
  simp only [entries,Matrix.add_apply,Matrix.sub_apply,Complex.normSq_add,
    Complex.normSq_sub,Finset.sum_add_distrib,Finset.sum_sub_distrib]
  ring

lemma size_add (X Y : Mat ι) : size (X+Y) ≤ 2*(size X+size Y) :=
  (le_add_of_nonneg_right (size_nonneg _)).trans_eq (size_add_sub X Y)

lemma size_sub (X Y : Mat ι) : size (X-Y) ≤ 2*(size X+size Y) :=
  (le_add_of_nonneg_left (size_nonneg _)).trans_eq (size_add_sub X Y)

lemma diag_control (X : Mat ι) : (∑ i, (X i i).re^2) ≤ size X := by
  rw [entries]
  apply Finset.sum_le_sum
  intro i _
  have h : (X i i).re ^ 2 ≤ Complex.normSq (X i i) := by
    rw [Complex.normSq_apply]
    nlinarith [sq_nonneg (X i i).im]
  exact h.trans (Finset.single_le_sum (f := fun j => Complex.normSq (X i j))
    (fun _ _ => Complex.normSq_nonneg _) (Finset.mem_univ i))

lemma size_scalar (X : Mat ι) (t : ℂ) :
    size (t • X) = Complex.normSq t * size X := by
  simp only [entries,Matrix.smul_apply,smul_eq_mul,map_mul,Finset.mul_sum]

lemma size_adjoint (X : Mat ι) : size Xᴴ = size X := by
  simp only [entries,conjTranspose_apply,Complex.star_def,Complex.normSq_conj]
  rw [Finset.sum_comm]

lemma linear (K : α → Mat ι) (t : ℂ) (X : Mat ι) :
    channel K (t • X) = t • channel K X := by
  simp only [channel, Matrix.mul_smul, Matrix.smul_mul, Finset.smul_sum]

lemma additive (K : α → Mat ι) (X Y : Mat ι) :
    channel K (X+Y) = channel K X + channel K Y := by
  simp only [channel,Matrix.mul_add,Matrix.add_mul,Finset.sum_add_distrib]

variable [DecidableEq ι]

lemma size_rotate {V : Mat ι} (hV : Vᴴ * V = 1) (X : Mat ι) : size (rotate V X) = size X := by
  exact congrArg Complex.re (conjugation_hs V hV X)

lemma size_diag (x : ι → ℝ) : size (diag x) = sqNorm x := by
  rw [size,HS,diag_adj,diag_mul,trace_diag,Complex.ofReal_re]
  simp [sqNorm,pow_two]

lemma size_spectrum {x : ι → ℝ} {X : Mat ι} (hx : Spectrum X x) :
    size X = sqNorm x :=
  (congrArg Complex.re (spectrum_hs hx)).trans (size_diag _)

lemma size_one : size (1 : Mat ι) = dim ι := by simp [size,HS,dim]

def W (K : α → Mat ι) := channel K 1 - 1
def err (c : ℝ) (K : α → Mat ι) (X : Mat ι) := |detector c (channel K X) - detector c X|

lemma defect_size [Nonempty ι] {K : α → Mat ι}
    {x : ι → ℝ} (hx : Spectrum (channel K (mixed ι)) x) :
    size (W K) = (dim ι)^2 * sqNorm (deviation x) := by
  obtain ⟨_,V,hV,hV',he⟩ := hx
  have hn : (Fintype.card ι : ℂ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  have eu : rotate V (diag (deviation x)) = channel K (mixed ι) - mixed ι := by
    have he' : diag (deviation x) = diag x - mixed ι := by
      ext i j
      by_cases h : i = j <;> simp [diag,deviation,uniform,dim,mixed,h]
    rw [he',rotate,Matrix.mul_sub,Matrix.sub_mul,he]
    simp [mixed,hV']
  have hw : W K = (Fintype.card ι : ℂ) • rotate V (diag (deviation x)) := by
    rw [eu,mixed,linear,smul_sub,smul_smul,mul_inv_cancel₀ hn,one_smul,
      smul_smul,mul_inv_cancel₀ hn,one_smul]
    rfl
  rw [hw,size_scalar,size_rotate hV,size_diag]
  simp [dim,Complex.normSq_apply,pow_two]

theorem eq11 [Nontrivial ι] {c ε : ℝ} (hc : 0 ≤ c) (ht : c ≤ 4/3)
    {K : α → Mat ι} (tp : TP K) (he : err c K (mixed ι) ≤ ε) :
    size (W K) ≤ eta c (dim ι) ε ^ 2 := by
  obtain ⟨x,hx⟩ := spectral (channel_state K tp (mixed_spectrum (ι := ι)).state)
  rw [err,detector_spectrum hc hx,detector_spectrum hc mixed_spectrum] at he
  have h := eta_bound hc ht hx.1 he
  have hp := dim_pos ι
  rw [defect_size hx]
  simpa only [mul_pow,Real.sq_sqrt (sq_nonnegative _)] using
    (pow_le_pow_left₀ (by positivity) h 2)

lemma transition_columns {K : α → Mat ι} (tp : TP K) :
    Stochastic (transition K) := by
  refine ⟨fun _ _ => Finset.sum_nonneg (fun _ _ => Complex.normSq_nonneg _),?_⟩
  intro j
  apply Complex.ofReal_injective
  have h := congrArg (fun M : Mat ι => M j j) tp
  simp only [Matrix.sum_apply,Matrix.mul_apply,conjTranspose_apply,Complex.star_def,one_apply_eq] at h
  simp only [transition,Matrix.of_apply,Complex.ofReal_sum,← Complex.mul_conj,Complex.ofReal_one]
  rw [Finset.sum_comm]
  simpa only [mul_comm] using h

lemma row_defect (K : α → Mat ι) {V U : Mat ι} (hv : V*Vᴴ = 1) (hu : Uᴴ*U = 1) :
    (∑ i, (Probe.row (transition (changeBasis K V U)) i-1)^2) ≤ size (W K) := by
  let T := transition (changeBasis K V U)
  have he (i : ι) : Probe.row T i - 1 = (rotate Uᴴ (W K) i i).re := by
    have eqn := transition_map (changeBasis K V U) (fun _ => (1:ℝ)) i
    rw [diag_one,changeBasis_apply,Matrix.mul_one,hv] at eqn
    have h : ((Probe.row T i) : ℂ) = (Uᴴ*channel K 1*U) i i := by
      simpa [Probe.row,T,Matrix.mulVec,dotProduct] using eqn
    rw [rotate,conjTranspose_conjTranspose,W,Matrix.mul_sub,Matrix.sub_mul,Matrix.mul_one,hu,
      Matrix.sub_apply,one_apply_eq,← h]
    simp
  rw [← size_rotate (V := Uᴴ) (by rw [conjTranspose_conjTranspose,Matrix.mul_eq_one_comm.mp hu])
    (W K)]
  change (∑ i, (Probe.row T i-1)^2) ≤ _
  simp_rw [he]
  exact diag_control _

/-- The full detector-to-purity inequality, including the measured row correction. -/
theorem eq13 [Nonempty ι] {K : α → Mat ι} (tp : TP K)
    {c u ε g : ℝ} (hc : 0 ≤ c) (ht : c ≤ 4/3)
    {X : Mat ι} {x : ι → ℝ} (hx : Spectrum X x)
    (hg : gap x g) (hp : 0 < g) (hl : g ≤ 1)
    (hu : 0 ≤ u) (hw : size (W K) ≤ u^2) (he : err c K X ≤ ε) :
    size X - size (channel K X) ≤ (ε+2*u)/coeff c g := by
  obtain ⟨y,hy⟩ := spectral (channel_state K tp hx.state)
  rw [size_spectrum hx,size_spectrum hy]
  rw [err,detector_spectrum hc hy,detector_spectrum hc hx] at he
  obtain ⟨hx,V,h1,h2,e1⟩ := hx
  obtain ⟨_,U,h3,h4,e2⟩ := hy
  exact (transition_columns (changeBasis_tp K tp h1 h4)).drop hx (spectrum_map K h3 e1 e2)
    hc ht hg hp hl hu ((row_defect K h2 h3).trans hw) he

end Kraus

end SymmetryOrder

end
