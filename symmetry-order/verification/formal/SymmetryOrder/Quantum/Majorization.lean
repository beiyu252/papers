import SymmetryOrder.Quantum.Exact

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Probe

/-!
# Lemma 1. Quantitative majorization

The auxiliary path goes from z to x. A polynomial subtracted along the
path integrates the cubic lower bound exactly. The argument works with
ties and also when c = 4/3. For sorted lists we obtain the supporting
inequality by summation by parts below. For a stochastic transition we
obtain the same inequality from the rearrangement inequality.
-/

variable {ι : Type*} [Fintype ι]

def sqNorm (x : ι → ℝ) := ∑ i, x i ^ 2
def gap (x : ι → ℝ) (g : ℝ) := 0 ≤ g ∧ ∀ i j, x i < x j → g ≤ x j - x i
def dominates (x z : ι → ℝ) :=
  ∀ a : ι → ℝ, (∀ i j, x i ≤ x j → z i ≤ z j → a i ≤ a j) →
    0 ≤ ∑ i, a i * (x i-z i)
def mix (x z : ι → ℝ) (t : ℝ) (i : ι) := (1-t)*z i + t*x i
def mu (c : ℝ) := c/(2*(1+c)^2)
def coeff (c g : ℝ) := lower c + c*g^2/(8*(1+c)^2)
def normal (c k u : ℝ) := fp c u-2*k*u
def potential (c k u : ℝ) := f c u - k*u^2
def corrected (c k : ℝ) (x : ι → ℝ) := score c x - k * sqNorm x

lemma coeff_eq (c g : ℝ) : coeff c g = lower c + mu c*g^2/4 := by
  unfold coeff mu
  rw [div_mul_eq_mul_div,div_div,show (8:ℝ)*(1+c)^2 = 2*(1+c)^2*4 by ring]

lemma mu_nonneg {c : ℝ} (hc : 0 ≤ c) : 0 ≤ mu c := by unfold mu;positivity

lemma lower_nonneg {c : ℝ} (hc : 0 ≤ c) (ht : c ≤ 4/3) : 0 ≤ lower c :=
  div_nonneg (mul_nonneg (by positivity) (by linarith)) (sq_nonneg _)

theorem coeff_bounds {c g : ℝ} (hc : 0 ≤ c) (ht : c ≤ 4/3)
    (hg : 0 < g) (h1 : g ≤ 1) : 0 < coeff c g ∧ coeff c g ≤ 1 := by
  constructor
  · rcases hc.eq_or_lt with h|h
    · subst c; norm_num [coeff,lower]
    · exact add_pos_of_nonneg_of_pos (lower_nonneg hc ht) (by positivity)
  · have hg' := mul_le_mul_of_nonneg_left (show g^2 ≤ 1 by nlinarith) hc
    unfold coeff lower
    field_simp
    nlinarith

lemma Prob.pair {w : ι → ℝ} (h : Prob w) {i j : ι} (hij : i ≠ j) : w i+w j ≤ 1 := by
  classical
  have he := Finset.sum_le_sum_of_subset_of_nonneg
    (f := w) (Finset.subset_univ ({i,j} : Finset ι)) (fun k _ _ => h.1 k)
  simpa [hij,h.2] using he

lemma Prob.le_one {w : ι → ℝ} (h : Prob w) (i : ι) : w i ≤ 1 :=
  (Finset.single_le_sum (f := w) (fun j _ => h.1 j) (Finset.mem_univ i)).trans_eq h.2

lemma Prob.sq_le {w : ι → ℝ} (h : Prob w) : sqNorm w ≤ 1 :=
  (Finset.sum_le_sum (s := Finset.univ) (fun i _ =>
    pow_le_of_le_one (h.1 i) (h.le_one i) (by decide : 2 ≠ 0))).trans_eq h.2

lemma Prob.mix {x z : ι → ℝ} (hx : Prob x) (hz : Prob z) {t : ℝ} (ht : t ∈ Icc (0:ℝ) 1) :
    Prob (mix x z t) := by
  refine ⟨fun i => add_nonneg (mul_nonneg (sub_nonneg.mpr ht.2) (hz.1 i))
    (mul_nonneg ht.1 (hx.1 i)),?_⟩
  simp only [Probe.mix,Finset.sum_add_distrib,← Finset.mul_sum,hx.2,hz.2]
  ring

omit [Fintype ι] in
lemma mix_d (x z : ι → ℝ) (i : ι) (t : ℝ) :
    HasDerivAt (fun u => mix x z u i) (x i-z i) t := by
  refine ((((hasDerivAt_id' t).const_sub 1).mul_const (z i)).add
    ((hasDerivAt_id' t).mul_const (x i))).congr_deriv ?_
  ring

lemma potential_d {c : ℝ} (hc : 0 ≤ c) (k u : ℝ) :
    HasDerivAt (potential c k) (normal c k u) u := by
  apply ((detector_derivative hc u).sub (((hasDerivAt_id' u).pow 2).const_mul k)).congr_deriv
  norm_num [normal]
  ring

theorem corrected_d {c : ℝ} (hc : 0 ≤ c) (k : ℝ) (x z : ι → ℝ) (t : ℝ) :
    HasDerivAt (fun u => corrected c k (mix x z u))
      (∑ i, normal c k (mix x z t i)*(x i-z i)) t := by
  simp only [corrected,score,sqNorm,Finset.mul_sum,← Finset.sum_sub_distrib]
  apply HasDerivAt.fun_sum (A := fun i t => potential c k (mix x z t i))
  exact fun i _ => (potential_d hc k _).comp t (mix_d x z i t)

lemma normal_slope {a b c : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hs : a+b ≤ 1)
    (h : b ≤ a) (hc : 0 ≤ c) (ht : c ≤ 4/3) :
    2*mu c*(a-b)^3 ≤ normal c (lower c) a - normal c (lower c) b := by
  have he := mul_le_mul_of_nonneg_left (slope_bound hc ht ha hb hs)
    (mul_nonneg (by norm_num : (0:ℝ) ≤ 2) (sub_nonneg.mpr h))
  rw [← difference hc] at he
  unfold mu normal
  simp only [div_eq_mul_inv] at *
  linarith only [he]

lemma monotonic_normal {x z : ι → ℝ} (hx : Prob x) (hz : Prob z)
    {c g t : ℝ} (hc : 0 ≤ c) (ht : c ≤ 4/3) (hg : gap x g) (hu : t ∈ Icc (0:ℝ) 1)
    {i j : ι} (hij : x i ≤ x j) (hzij : z i ≤ z j) :
    normal c (lower c) (mix x z t i) - 2*mu c*t^3*g^2*x i ≤
    normal c (lower c) (mix x z t j) - 2*mu c*t^3*g^2*x j := by
  by_cases hij' : i = j
  · subst i;exact le_rfl
  have hw := hx.mix hz hu
  have hp := hu.1
  have hm : t*(x j-x i) ≤ mix x z t j - mix x z t i := by
    unfold mix
    linarith [mul_nonneg (sub_nonneg.mpr hu.2) (sub_nonneg.mpr hzij)]
  have hd := mul_nonneg hp (sub_nonneg.mpr hij)
  have h := normal_slope (hw.1 j) (hw.1 i) (hw.pair (Ne.symm hij'))
    (sub_nonneg.mp (hd.trans hm)) hc ht
  have h0 : g^2*(x j-x i) ≤ (x j-x i)^3 := by
    rcases hij.eq_or_lt with h|h
    · simp [h]
    rw [pow_succ (x j-x i) 2]
    exact mul_le_mul_of_nonneg_right (pow_le_pow_left₀ hg.1 (hg.2 _ _ h) _)
      (sub_nonneg.mpr hij)
  have h3 := pow_le_pow_left₀ hd hm 3
  rw [mul_pow] at h3
  have hb := mul_le_mul_of_nonneg_left
    ((mul_le_mul_of_nonneg_left h0 (pow_nonneg hp 3)).trans h3) (mu_nonneg hc)
  linarith

theorem majorization {x z : ι → ℝ} (hx : Prob x) (hz : Prob z)
    {c g : ℝ} (hc : 0 ≤ c) (ht : c ≤ 4/3) (hg : gap x g) (hd : dominates x z) :
    coeff c g * (sqNorm x - sqNorm z) ≤ score c x - score c z := by
  let S := ∑ i, x i * (x i-z i)
  let F := fun t : ℝ => corrected c (lower c) (mix x z t) - mu c*g^2*S/2*t^4
  let d := fun t : ℝ => (∑ i, normal c (lower c) (mix x z t i)*(x i-z i)) -
    mu c*g^2*S/2*(4*t^3)
  have dd (t : ℝ) : HasDerivAt F (d t) t := by
    apply (corrected_d hc _ x z t).sub
    simpa using (((hasDerivAt_id' t).pow 4).const_mul (mu c*g^2*S/2))
  have dn (t : ℝ) (hu : t ∈ Icc (0:ℝ) 1) : 0 ≤ d t := by
    let v := fun i => normal c (lower c) (mix x z t i) - 2*mu c*t^3*g^2*x i
    have h := hd v (fun _ _ h k => monotonic_normal hx hz hc ht hg hu h k)
    simp only [v,sub_mul,Finset.sum_sub_distrib,mul_assoc,← Finset.mul_sum] at h
    unfold d S
    linarith only [h]
  obtain ⟨t,hh,he⟩ := exists_hasDerivAt_eq_slope F d zero_lt_one
    (fun t _ => (dd t).continuousAt.continuousWithinAt) (fun t _ => dd t)
  have hv := dn t ⟨hh.1.le,hh.2.le⟩
  have h0 : mix x z 0 = z := by ext; simp [mix]
  have h1 : mix x z 1 = x := by ext; simp [mix]
  rw [he] at hv
  simp [F,h0,h1,corrected] at hv
  have hs : sqNorm x - sqNorm z ≤ 2*S := by
    unfold S sqNorm
    rw [← Finset.sum_sub_distrib,Finset.mul_sum]
    exact Finset.sum_le_sum fun i _ => by nlinarith [sq_nonneg (x i-z i)]
  have hn := mul_le_mul_of_nonneg_left hs (mul_nonneg (mu_nonneg hc) (sq_nonneg g))
  rw [coeff_eq]
  linarith

end Probe

end SymmetryOrder

end
