import SymmetryOrder.Quantum.HilbertSchmidt

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Kraus

/-! # From spectral loss to the two Kraus-product commutators, Eq. (14) -/

open Probe
variable {ι α : Type*} [Fintype ι] [Fintype α]

def pair (K : α → Mat ι) (a b : α) := (K a)ᴴ * K b
def bracket (X Y : Mat ι) := X*Y-Y*X
def noise (K : α → Mat ι) (X : Mat ι) :=
  ∑ a, ∑ b, size (bracket X (pair K a b))

lemma trace_shift (A B C D : Mat ι) : trace (A*B*C*D) = trace (B*C*D*A) := by
  rw [Matrix.mul_assoc A B C,Matrix.mul_assoc A,trace_mul_comm A]

lemma trace_pairs (K : α → Mat ι) (X Y : Mat ι) :
    ∑ a, ∑ b, trace (pair K a b * X * (pair K a b)ᴴ * Y) =
      trace (channel K Y * channel K X) := by
  unfold channel
  rw [Matrix.sum_mul,Matrix.trace_sum]
  simp only [Matrix.mul_sum,Matrix.trace_sum]
  apply Finset.sum_congr rfl
  intro a _
  apply Finset.sum_congr rfl
  intro b _
  unfold pair
  rw [conjTranspose_mul,conjTranspose_conjTranspose,trace_mul_comm (K a * Y * (K a)ᴴ)]
  simp only [Matrix.mul_assoc]
  rw [trace_mul_comm (K a)ᴴ]
  simp only [Matrix.mul_assoc]

lemma comm_expand {X : Mat ι} (hX : Xᴴ = X) (C : Mat ι) [DecidableEq ι] :
    HS (bracket X C) =
      trace (C*1*Cᴴ*(X*X)) - trace (C*X*Cᴴ*X) - trace (C*X*Cᴴ*X)
        + trace (C*(X*X)*Cᴴ*1) := by
  have e : bracket X C * (bracket X C)ᴴ =
      X*C*Cᴴ*X - X*C*X*Cᴴ - C*X*Cᴴ*X + C*(X*X)*Cᴴ := by
    simp only [bracket,conjTranspose_sub,conjTranspose_mul,hX]
    noncomm_ring
  rw [HS,e,trace_add,trace_sub,trace_sub,trace_shift X C Cᴴ,trace_shift X C X]
  simp only [Matrix.mul_one,Matrix.mul_assoc]

variable [DecidableEq ι]

theorem comm_identity (K : α → Mat ι) {X : Mat ι} (hX : Xᴴ = X) :
    noise K X = 2*((trace (channel K (X*X) * channel K 1)).re - size (channel K X)) := by
  unfold noise size
  simp only [← Complex.re_sum,comm_expand hX,Finset.sum_add_distrib,Finset.sum_sub_distrib,
    trace_pairs]
  rw [HS,channel_adj,hX]
  rw [trace_mul_comm (channel K 1)]
  simp only [Complex.add_re,Complex.sub_re]
  ring

lemma psd_decompose {Y : Mat ι} (hY : Y.PosSemidef) :
    ∃ (x : ι → ℝ) (V : Mat ι), (∀ i, 0 ≤ x i) ∧ Vᴴ*V = 1 ∧ Y = rotate V (diag x) :=
  ⟨hY.1.eigenvalues,hY.1.eigenvectorUnitary,hY.eigenvalues_nonneg,
   hY.1.eigenvectorUnitary.property.1,hY.1.spectral_theorem⟩

omit [DecidableEq ι] in
lemma entry_re_bound {X : Mat ι} {u : ℝ} (hu : 0 ≤ u) (h : size X ≤ u^2) (i : ι) :
    |(X i i).re| ≤ u := by
  apply (sq_le_sq₀ (abs_nonneg _) hu).mp
  rw [sq_abs]
  exact (Finset.single_le_sum (f := fun j => (X j j).re^2)
    (fun _ _ => sq_nonneg _) (Finset.mem_univ i)).trans ((diag_control X).trans h)

lemma trace_estimate {Y Z : Mat ι} (hy : Y.PosSemidef) {u : ℝ}
    (hu : 0 ≤ u) (hz : size Z ≤ u^2) :
    (trace (Y*Z)).re ≤ (trace Y).re*u := by
  obtain ⟨x,V,hn,hV,rfl⟩ := psd_decompose hy
  have hs := size_rotate (V := Vᴴ) (by rw [conjTranspose_conjTranspose,
    Matrix.mul_eq_one_comm.mp hV]) Z
  have hm (i) : ((Vᴴ*Z*V) i i).re ≤ u := by
    have hh := entry_re_bound hu (hs.trans_le hz) i
    rw [rotate,conjTranspose_conjTranspose] at hh
    exact (abs_le.mp hh).2
  rw [rotate,trace_shift,trace_rotate V hV,trace_diag,Complex.ofReal_re,
    Matrix.mul_assoc (diag x) Vᴴ Z,Matrix.mul_assoc (diag x)]
  simp only [Matrix.trace,Matrix.diag_apply,diag,diagonal_mul,Complex.re_sum,Complex.mul_re,
    Complex.ofReal_re,Complex.ofReal_im,zero_mul,sub_zero,Finset.sum_mul]
  exact Finset.sum_le_sum (fun i _ => mul_le_mul_of_nonneg_left (hm i) (hn i))

omit [DecidableEq ι] in
lemma tr_square {X : Mat ι} (h : Xᴴ = X) : (trace (X*X)).re = size X := by
  rw [size,HS,h]

lemma correction {K : α → Mat ι} (tp : TP K) {X : Mat ι} {x : ι → ℝ} (hx : Spectrum X x)
    {u : ℝ} (hu : 0 ≤ u) (hw : size (W K) ≤ u^2) :
    (trace (channel K (X*X)*channel K 1)).re ≤ size X + u := by
  have hX : Xᴴ = X := hx.state.1.1
  have hp : (X*X).PosSemidef := by
    simpa only [hX] using posSemidef_conjTranspose_mul_self X
  have hi := trace_estimate (channel_pos K hp) hu hw
  rw [W,Matrix.mul_sub,Matrix.mul_one,trace_sub,Complex.sub_re,tr_eq K tp,tr_square hX] at hi
  have ht := mul_le_mul_of_nonneg_right
    ((size_spectrum hx).trans_le hx.1.sq_le) hu
  linarith

theorem eq14 [Nonempty ι] {K : α → Mat ι} (tp : TP K)
    {c u ε g : ℝ} (hc : 0 ≤ c) (ht : c ≤ 4/3) {X : Mat ι} {x : ι → ℝ}
    (hx : Spectrum X x) (hg : gap x g) (hp : 0 < g) (hl : g ≤ 1)
    (hu : 0 ≤ u) (hw : size (W K) ≤ u^2) (he : err c K X ≤ ε) :
    noise K X ≤ 2 * budget (coeff c g) ε u := by
  rw [comm_identity K (show Xᴴ = X from hx.state.1.1),budget]
  linarith [correction tp hx hu hw,eq13 tp hc ht hx hg hp hl hu hw he]

end Kraus

end SymmetryOrder

end
