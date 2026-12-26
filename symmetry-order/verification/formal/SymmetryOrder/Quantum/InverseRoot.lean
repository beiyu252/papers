import SymmetryOrder.Quantum.Weights

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Density.Coordinates

/-!
# Constructing the positive inverse square root in §3

The inverse root need not be compact. Its difference from the identity
has a summable spectral expansion even for a nonseparable space.
-/

open Resolution Levels Real

variable {H J : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    (d : Coordinates H) {c : ℝ} (hc : 0 ≤ c)

def factor (c t : ℝ) := (√(1+c*t^2))⁻¹
def loss (c t : ℝ) := 1 - factor c t
def root (c : ℝ) : H →L[ℂ] H := 1 - op d.e (fun i => loss c (d.w i))

include hc

lemma factor_pos (t : ℝ) : 0 < factor c t := by unfold factor; positivity

lemma loss_bounds (t : ℝ) : 0 ≤ loss c t ∧ loss c t ≤ c*t^2 := by
  let u := √(1+c*t^2)
  have h1 : 1 ≤ u := one_le_sqrt.mpr (by nlinarith [mul_nonneg hc (sq_nonneg t)])
  have h2 : u^2 = 1+c*t^2 := sq_sqrt (by positivity)
  have hu : 0 < u := lt_of_lt_of_le one_pos h1
  refine ⟨sub_nonneg.mpr (inv_le_one_of_one_le₀ h1),?_⟩
  change 1 - u⁻¹ ≤ c*t^2
  apply le_of_mul_le_mul_right _ hu
  rw [sub_mul,one_mul,inv_mul_cancel₀ hu.ne']
  exact (show u - 1 ≤ c*t^2 by nlinarith).trans
    (le_mul_of_one_le_right (by positivity) h1)

omit [CompleteSpace H] in
lemma loss_summable : Summable fun i => loss c (d.w i) := by
  have hs := (d.sums (fun x => x^2) (by simp) _).mpr d.ρ.square_sum.hasSum
  exact Summable.of_nonneg_of_le (fun i => (loss_bounds hc _).1)
    (fun i => (loss_bounds hc _).2) (hs.summable.mul_left c)

lemma root_eigen (i : d.s) : d.root c (d.e i) = (factor c (d.w i):ℂ) • d.e i := by
  rw [root,ContinuousLinearMap.sub_apply,ContinuousLinearMap.one_apply,
    eigen d.e.orthonormal (d.loss_summable hc),loss,Complex.ofReal_sub,
    Complex.ofReal_one,sub_smul,one_smul,sub_sub_cancel]

theorem root_positive : (d.root c).IsPositive := by
  rw [ContinuousLinearMap.isPositive_iff_complex]
  intro x
  have hs := diagonal d.e.orthonormal (d.loss_summable hc) x
  let z := fun i => loss c (d.w i)*‖inner ℂ (d.e i) x‖^2
  have hl : ∑' i, z i ≤ ‖x‖^2 := by
    apply hasSum_le _ (Complex.hasSum_ofReal.mp
      (show HasSum (fun i => (z i:ℂ)) ((∑' i, z i:ℝ) : ℂ) by
        rw [Complex.ofReal_tsum,hs.tsum_eq]; exact hs)) (Excitation.parseval x d.e)
    intro i
    unfold z loss
    rw [norm_inner_symm (d.e i) x]
    exact mul_le_of_le_one_left (sq_nonneg _) (sub_le_self _ (factor_pos hc _).le)
  rw [← inner_conj_symm,root,ContinuousLinearMap.sub_apply,
    ContinuousLinearMap.one_apply,inner_sub_right,inner_self_eq_norm_sq_to_K,
    ← hs.tsum_eq,← Complex.ofReal_tsum]
  change (↑(RCLike.re (conj ((‖x‖:ℂ)^2 - ↑(∑' i, z i)))) : ℂ) =
      conj ((‖x‖:ℂ)^2 - ↑(∑' i, z i)) ∧
    0 ≤ RCLike.re (conj ((‖x‖:ℂ)^2 - ↑(∑' i, z i)))
  rw [← Complex.ofReal_pow,← Complex.ofReal_sub,Complex.conj_ofReal,
    RCLike.re_to_complex,Complex.ofReal_re]
  exact ⟨rfl,sub_nonneg.mpr hl⟩

omit hc in
lemma denominator (c : ℝ) (i : d.s) :
    (1 + (c:ℂ) • d.T^2 : H →L[ℂ] H) (d.e i) =
      ((1+c*d.w i^2:ℝ) : ℂ) • d.e i := by
  simp only [T,ContinuousLinearMap.add_apply,ContinuousLinearMap.one_apply,
    ContinuousLinearMap.smul_apply,sq,ContinuousLinearMap.mul_apply,
    eigen d.e.orthonormal d.trace.summable,map_smul,smul_smul,Complex.ofReal_add,
    Complex.ofReal_one,Complex.ofReal_mul,add_smul,one_smul]

lemma factor_identity (t : ℝ) : (1+c*t^2)*factor c t^2 = 1 := by
  rw [factor,inv_pow,sq_sqrt (Probe.denom_pos hc _).le]
  exact mul_inv_cancel₀ (Probe.denom_pos hc _).ne'

theorem root_identity :
    d.root c ^ 2 * (1 + (c:ℂ) • d.T^2) = 1 := by
  apply determine d.e
  intro i
  rw [ContinuousLinearMap.mul_apply,d.denominator,sq,ContinuousLinearMap.mul_apply,
    map_smul,d.root_eigen hc,map_smul,map_smul,d.root_eigen hc,smul_smul,smul_smul,
    ContinuousLinearMap.one_apply]
  rw [mul_assoc,← sq,← Complex.ofReal_pow,← Complex.ofReal_mul,factor_identity hc,Complex.ofReal_one,one_smul]

omit hc in
lemma pos_square {B : H →L[ℂ] H} (hb : B.IsPositive) {r : ℝ} (hr : 0 < r)
    {x : H} (h : B (B x) = (r:ℂ)^2 • x) : B x = (r:ℂ) • x := by
  let z := B x - (r:ℂ) • x
  have he : B z = -(r:ℂ) • z := by
    unfold z
    rw [map_sub,map_smul,h,neg_smul,smul_sub,smul_smul,sq,neg_sub]
  have hn := hb.re_inner_nonneg_right z
  rw [he,inner_smul_right,inner_self_eq_norm_sq_to_K] at hn
  change 0 ≤ (-(r:ℂ) * (‖z‖:ℂ)^2).re at hn
  rw [neg_mul,Complex.neg_re,Complex.re_ofReal_mul,← Complex.ofReal_pow,
    Complex.ofReal_re] at hn
  apply sub_eq_zero.mp
  by_contra hz
  exact (neg_neg_of_pos (mul_pos hr (pow_pos (norm_pos_iff.mpr hz) 2))).not_ge hn

theorem root_unique {B : H →L[ℂ] H} (hb : B.IsPositive)
    (h : B^2 * (1 + (c:ℂ) • d.T^2) = 1) : B = d.root c := by
  apply determine d.e
  intro i
  rw [d.root_eigen hc]
  apply pos_square hb (factor_pos hc _)
  have he := DFunLike.congr_fun h (d.e i)
  rw [ContinuousLinearMap.mul_apply,d.denominator,map_smul,
    ContinuousLinearMap.one_apply] at he
  apply (smul_right_inj
    (Complex.ofReal_ne_zero.mpr (Probe.denom_pos hc (d.w i)).ne')).mp
  rw [smul_smul,← Complex.ofReal_pow,← Complex.ofReal_mul,factor_identity hc,
    Complex.ofReal_one,one_smul]
  exact he

end Density.Coordinates

end SymmetryOrder

end
