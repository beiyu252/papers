import SymmetryOrder.Quantum.Variance

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Kraus

/-!
# Orthogonalization of a family of Kraus operators

We keep the Gram matrix unnormalized, so its trace is the dimension.
-/

open Probe
variable {ι α : Type*} [Fintype ι] [Fintype α]

def gram (K : α → Mat ι) : Mat α := Matrix.of fun a b => trace (pair K a b)
def stack (K : α → Mat ι) : Matrix (ι × ι) α ℂ :=
  Matrix.of fun ij a => K a ij.1 ij.2
def remix (K : α → Mat ι) (V : Mat α) (b : α) : Mat ι :=
  ∑ a, V a b • K a

omit [Fintype α] in
lemma gram_eq (K : α → Mat ι) : gram K = (stack K)ᴴ * stack K := by
  ext a b
  simp only [gram,Matrix.of_apply,pair,Matrix.trace,Matrix.diag_apply,Matrix.mul_apply,
    Matrix.conjTranspose_apply,stack,Fintype.sum_prod_type]
  rw [Finset.sum_comm]

lemma gram_remix (K : α → Mat ι) (V : Mat α) :
    gram (remix K V) = Vᴴ * gram K * V := by
  have hs : stack (remix K V) = stack K * V := by
    ext i a
    simp only [stack,remix,Matrix.of_apply,Matrix.sum_apply,Matrix.smul_apply,
      smul_eq_mul,Matrix.mul_apply,mul_comm]
  rw [gram_eq,hs,conjTranspose_mul,gram_eq]
  simp only [Matrix.mul_assoc]

omit [Fintype α] in
lemma gram_diag (K : α → Mat ι) (a : α) :
    gram K a a = ↑(size (K a)) := by
  rw [← hs_real,HS,gram,Matrix.of_apply,pair,trace_mul_comm]

variable [DecidableEq ι]

lemma gram_trace {K : α → Mat ι} (tp : TP K) :
    trace (gram K) = (dim ι : ℂ) := by
  have h := congrArg Matrix.trace tp
  rw [Matrix.trace_sum,trace_one] at h
  simpa only [gram,pair,Matrix.trace,Matrix.diag_apply,Matrix.of_apply,dim,Complex.ofReal_natCast]
    using h

lemma sizes_sum {K : α → Mat ι} (tp : TP K) : ∑ a, size (K a) = dim ι := by
  apply Complex.ofReal_injective
  rw [Complex.ofReal_sum,← gram_trace tp]
  simp only [Matrix.trace,Matrix.diag_apply,gram_diag]

lemma pair_sum (K : α → Mat ι) :
    ∑ a, ∑ b, size (pair K a b) = size (channel K 1) := by
  have hp : (channel K 1)ᴴ = channel K 1 :=
    (channel_pos K (Matrix.PosSemidef.one)).1
  have h := congrArg Complex.re (trace_pairs K 1 1)
  simp only [Matrix.mul_one,Complex.re_sum] at h
  simpa only [size,HS,hp] using h

theorem leak_identity [Nonempty ι] {K : α → Mat ι} (tp : TP K) :
    leak K - size (W K) = dim ι - size (gram K) / dim ι := by
  have hw : size (W K) = size (channel K 1) - dim ι := by
    have e := size_shift (channel K 1) 1
    simp only [one_smul,tr_eq _ tp,trace_one,map_one,mul_one,Complex.natCast_re,dim] at e
    unfold W dim
    linarith
  simp only [leak,scalarDist_eq,Finset.sum_sub_distrib,← Finset.sum_div,pair_sum,hw]
  rw [entries (gram K)]
  simp only [gram,Matrix.of_apply]
  ring

variable [DecidableEq α]

omit [DecidableEq ι] [Fintype ι] in
lemma mix_sum {V : Mat α} (hv : V * Vᴴ = 1) (F : α → α → Mat ι) :
    ∑ b, ∑ a, ∑ c, (V a b * conj (V c b)) • F a c = ∑ a, F a a := by
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [Finset.sum_comm]
  have h (c : α) : ∑ b, V a b * conj (V c b) = (1 : Mat α) a c := by
    rw [← hv,Matrix.mul_apply]
    simp only [Matrix.conjTranspose_apply,Complex.star_def]
  simp only [← Finset.sum_smul,h]
  simp [Matrix.one_apply,ite_smul]

omit [DecidableEq ι] in
theorem remix_channel (K : α → Mat ι) {V : Mat α} (hv : V * Vᴴ = 1) :
    channel (remix K V) = channel K := by
  funext X
  simp only [channel,remix,conjTranspose_sum,Matrix.sum_mul,Matrix.mul_sum,conjTranspose_smul,
    Matrix.smul_mul,Matrix.mul_smul,Finset.smul_sum,smul_smul,Complex.star_def]
  refine Eq.trans ?_ (mix_sum hv (fun a c => K a * X * (K c)ᴴ))
  refine Finset.sum_congr rfl fun b _ => ?_
  rw [Finset.sum_comm]
  simp only [mul_comm]

theorem remix_tp {K : α → Mat ι} (tp : TP K) {V : Mat α} (hv : V * Vᴴ = 1) :
    TP (remix K V) := by
  unfold TP
  simp only [remix,conjTranspose_sum,Matrix.sum_mul,Matrix.mul_sum,conjTranspose_smul,
    Matrix.smul_mul,Matrix.mul_smul,Finset.smul_sum,smul_smul,Complex.star_def]
  refine Eq.trans ?_ ((mix_sum hv (fun a c => (K c)ᴴ * K a)).trans tp)
  refine Finset.sum_congr rfl fun b _ => ?_
  rw [Finset.sum_comm]

omit [DecidableEq α] in
/-- A distinguished operator in a representation of the very same map. -/
theorem pivot [Nonempty ι] {K : α → Mat ι} (tp : TP K) :
    ∃ (L : α → Mat ι) (a : α), TP L ∧ channel L = channel K ∧
      dim ι - size (L a) ≤ leak K := by
  classical
  have hd := dim_pos ι
  have ha : Nonempty α := by
    by_contra! h
    have hs := sizes_sum tp
    simp at hs
    linarith
  have hg : (gram K).PosSemidef := by
    rw [gram_eq]
    exact posSemidef_conjTranspose_mul_self _
  obtain ⟨x,V,hx,hv,he⟩ := psd_decompose hg
  have hv' := Matrix.mul_eq_one_comm.mp hv
  let L := remix K V
  have hl : TP L := remix_tp tp hv'
  have hs : gram L = diag x := by
    unfold L
    rw [gram_remix,he,rotate,← Matrix.mul_assoc,← Matrix.mul_assoc,hv,Matrix.one_mul,
      Matrix.mul_assoc,hv,Matrix.mul_one]
  have hi (a : α) : size (L a) = x a := by
    apply Complex.ofReal_injective
    rw [← gram_diag,hs,diag,Matrix.diagonal_apply_eq]
  have ht : ∑ a, x a = dim ι := by simpa only [hi] using sizes_sum hl
  obtain ⟨a,_,ha⟩ := Finset.exists_max_image Finset.univ x Finset.univ_nonempty
  have hmax : size (gram K) / dim ι ≤ x a := by
    rw [div_le_iff₀ hd,he,size_rotate hv,size_diag,← ht,Finset.mul_sum,sqNorm]
    exact Finset.sum_le_sum fun i _ =>
      (pow_two (x i)).trans_le (mul_le_mul_of_nonneg_right (ha i (Finset.mem_univ i)) (hx i))
  refine ⟨L,a,hl,remix_channel _ hv',?_⟩
  rw [hi]
  linarith only [hmax,leak_identity tp,size_nonneg (W K)]

end Kraus

end SymmetryOrder

end
