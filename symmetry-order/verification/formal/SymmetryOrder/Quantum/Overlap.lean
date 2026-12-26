import SymmetryOrder.Quantum.ThreeInputs

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Kraus

/-! # Purity, relative overlap and the role of fixed reference states, §10 -/

open Probe
variable {ι α : Type*} [Fintype ι] [DecidableEq ι] [Fintype α]

lemma zero_scale (X : Mat ι) : detector 0 X = (trace (X*X)).re := by
  simp [detector]

lemma centered_purity [Nonempty ι] {X : Mat ι} (hx : State X) :
    size (X-mixed ι) = detector 0 X - 1/dim ι := by
  have h : average X = (Fintype.card ι : ℂ)⁻¹ := by rw [average,hx.2,one_div]
  have hs := scalarDist_eq X
  rwa [scalarDist,h,hx.2,map_one,← tr_square (show Xᴴ = X from hx.1.1),
    ← zero_scale] at hs

omit [DecidableEq ι] in
lemma real_overlap {X Y : Mat ι} (hx : Xᴴ = X) (hy : Yᴴ = Y) :
    trace (X*Y) = ((trace (X*Y)).re : ℂ) := by
  have h : conj (trace (X*Y)) = trace (X*Y) := by
    rw [← Complex.star_def,← trace_conjTranspose,conjTranspose_mul,hx,hy,trace_mul_comm]
  apply Complex.ext
  · simp
  · simp [Complex.conj_eq_iff_im.mp h]

def mean (X Y : Mat ι) := ((1/2 : ℝ) : ℂ) • (X+Y)

omit [DecidableEq ι] in
lemma mean_state {X Y : Mat ι} (hx : State X) (hy : State Y) : State (mean X Y) := by
  refine ⟨(hx.1.add hy.1).smul ((RCLike.ofReal_nonneg (K := ℂ)).mpr (show (0:ℝ) ≤ 1/2 by norm_num)),?_⟩
  rw [mean,trace_smul,trace_add,hx.2,hy.2,smul_eq_mul]
  norm_num

theorem eq16 {X Y : Mat ι} (hx : State X) (hy : State Y) :
    trace (X*Y) = ((2*detector 0 (mean X Y) - detector 0 X/2 - detector 0 Y/2 : ℝ) : ℂ) := by
  rw [real_overlap (show Xᴴ = X from hx.1.1) (show Yᴴ = Y from hy.1.1)]
  apply congrArg Complex.ofReal
  simp only [zero_scale,mean,Matrix.smul_mul,Matrix.mul_smul,Matrix.add_mul,Matrix.mul_add,
    trace_smul,trace_add,trace_mul_comm Y X,smul_eq_mul,Complex.mul_re,Complex.add_re,
    Complex.ofReal_im,Complex.ofReal_re]
  ring

lemma relative_overlap {E : Mat ι → Mat ι} (he : CPTP E) (ha : allScales E)
    {X Y : Mat ι} (hx : State X) (hy : State Y) :
    trace (E X * E Y) = trace (X*Y) := by
  have h : mean (E X) (E Y) = E (mean X Y) := by rw [mean,mean,he.2.1,he.1]
  rw [eq16 (he.state hx) (he.state hy),eq16 hx hy,h,ha _ (mean_state hx hy) 0 le_rfl,
    ha _ hx 0 le_rfl,ha _ hy 0 le_rfl]

theorem calibrated {E : Mat ι → Mat ι} (he : CPTP E) {c : ℝ}
    {p : ι → ℝ} (hp : Prob p) (hi : Function.Injective p) (hc : 0 ≤ c) (ht : c ≤ 4/3)
    (h : three p c E) {X : Mat ι} (hx : State X) (T : α → Mat ι)
    (hs : ∀ i, State (T i)) (fixed : ∀ i, E (T i) = T i) (a : ℝ) (b : α → ℝ) :
    let A : Mat ι := (a:ℂ) • (1 : Mat ι) + ∑ i, (b i:ℂ) • T i
    trace (E X * A) = trace (X*A) := by
  haveI : Nonempty ι := by
    by_contra! hempty
    have hh := hp.2
    simp at hh
  obtain ⟨h1,h2⟩ := theorem2 he hp hi hc ht
  have hT (i : α) : trace (E X * T i) = trace (X*T i) := by
    simpa only [fixed] using relative_overlap he (h2.mp (h1.mp h)) hx (hs i)
  simp only [Matrix.mul_add,Matrix.mul_smul,Matrix.mul_one,Matrix.mul_sum,trace_add,trace_smul,
    trace_sum,hT,he.2.2.2]

end Kraus

end SymmetryOrder

end
