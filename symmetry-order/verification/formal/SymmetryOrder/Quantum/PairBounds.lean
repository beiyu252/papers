import SymmetryOrder.Quantum.Order

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Probe

/-! # A second slope estimate and the pair sums for §7.1 -/

/-- Keep the slack from the sum of the two coordinates instead of their gap. -/
theorem slack_bound {c x y : ℝ} (hc : 0 ≤ c) (ht : c ≤ 4/3)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (hs : x+y ≤ 1) :
    lower c + c*(1-(x+y)^2)/(2*(1+c)^2) ≤ slope c x y := by
  have hs2 : (x+y)^2 ≤ 1 := by nlinarith
  have hp : 0 ≤ x*y := mul_nonneg hx hy
  have hp4 : x*y ≤ 1/4 := by nlinarith [sq_nonneg (x-y)]
  have hq : x*y*(x^2+x*y+y^2) ≤ 3/16 := by
    nlinarith [mul_le_mul_of_nonneg_left hs2 hp, mul_nonneg (show 0 ≤ 1/4-x*y by linarith)
      (show 0 ≤ 3/4-x*y by linarith)]
  have hb : (1+c/4)*(1-3*c/4) + c*(1-(x+y)^2)/2 ≤ num c x y := by
    unfold num
    nlinarith [mul_le_mul_of_nonneg_left hq (sq_nonneg c),mul_nonneg hc (sq_nonneg (x-y))]
  have hcp : c*(x*y) ≤ 1/3 := by
    nlinarith [mul_le_mul_of_nonneg_left hp4 hc]
  have hd0 : (1+c*x^2)*(1+c*y^2) ≤ 1+c := by
    nlinarith [mul_le_mul_of_nonneg_left hs2 hc,
      mul_nonneg (mul_nonneg hc hp) (show 0 ≤ 2-c*(x*y) by linarith)]
  have dd : den c x y ≤ (1+c)^2 := by
    unfold den
    rw [← mul_pow]
    exact pow_le_pow_left₀ (by positivity) hd0 2
  have h0 : 0 ≤ 1-(x+y)^2 := sub_nonneg.mpr hs2
  have ha : 0 ≤ (1+c/4)*(1-3*c/4) + c*(1-(x+y)^2)/2 :=
    add_nonneg (mul_nonneg (by positivity) (by linarith)) (by positivity)
  have d0 : 0 < den c x y := by unfold den; positivity
  unfold lower slope
  calc
    _ = ((1+c/4)*(1-3*c/4) + c*(1-(x+y)^2)/2)/(1+c)^2 := by
      have hf : 0 < 1 + c := by positivity
      field_simp
    _ ≤ _ := div_le_div₀ (ha.trans hb) hb d0 dd


variable {ι : Type*} [Fintype ι]

def dim (ι : Type*) [Fintype ι] : ℝ := Fintype.card ι
def uniform (ι : Type*) [Fintype ι] : ι → ℝ := fun _ => (dim ι)⁻¹
def deviation (x : ι → ℝ) (i : ι) := x i - uniform ι i

lemma dim_pos (ι : Type*) [Fintype ι] [Nonempty ι] : 0 < dim ι := by
  unfold dim
  exact_mod_cast Fintype.card_pos
lemma uniform_prob (ι : Type*) [Fintype ι] [Nonempty ι] : Prob (uniform ι) := by
  have h := dim_pos ι
  refine ⟨fun i => (inv_nonneg.mpr h.le),?_⟩
  simp only [uniform,Finset.sum_const,Finset.card_univ,nsmul_eq_mul]
  exact mul_inv_cancel₀ h.ne'
lemma centered [Nonempty ι] {x : ι → ℝ} (hx : Prob x) : ∑ i, deviation x i = 0 := by
  simp only [deviation,Finset.sum_sub_distrib,hx.2,(uniform_prob ι).2,sub_self]

lemma sq_nonnegative (x : ι → ℝ) : 0 ≤ sqNorm x := Finset.sum_nonneg fun _ _ => sq_nonneg _

lemma pair_dot (a b : ι → ℝ) :
    ∑ i, ∑ j, (a i-a j)*(b i-b j) =
    2*dim ι*(∑ i, a i*b i) - 2*(∑ i, a i)*(∑ i, b i) := by
  have he (i j : ι) : (a i-a j)*(b i-b j) = a i*b i-a i*b j-b i*a j+a j*b j := by ring
  simp_rw [he,Finset.sum_add_distrib,Finset.sum_sub_distrib]
  simp only [Finset.sum_const,Finset.card_univ,nsmul_eq_mul,← Finset.mul_sum,← Finset.sum_mul,
    dim]
  ring

lemma pair_sq {v : ι → ℝ} (hv : ∑ i, v i = 0) :
    ∑ i, ∑ j, (v i-v j)^2 = 2*dim ι*sqNorm v := by
  simpa only [sqNorm,pow_two,hv,mul_zero,sub_zero] using pair_dot v v

def fourth (v : ι → ℝ) := ∑ i, ∑ j, (v i-v j)^4

theorem fourth_bound {v : ι → ℝ} (hv : ∑ i, v i = 0) (hd : 1 < dim ι) :
    4*dim ι*sqNorm v^2 / (dim ι-1) ≤ fourth v := by
  classical
  let f := fun p : ι × ι => if p.1 = p.2 then (0:ℝ) else 1
  let g := fun p : ι × ι => (v p.1-v p.2)^2
  have h := Finset.sum_mul_sq_le_sq_mul_sq Finset.univ f g
  have h1 : ∑ p, f p*g p = 2*dim ι*sqNorm v := by
    rw [Fintype.sum_prod_type,← pair_sq hv]
    exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by
      by_cases he : i = j <;> simp [f,g,he]
  have h2 : ∑ p, f p^2 = dim ι*(dim ι-1) := by
    rw [Fintype.sum_prod_type]
    have e (i j : ι) : f (i,j)^2 = 1-(if i = j then 1 else 0) := by
      by_cases he : i = j <;> simp [f,he]
    simp_rw [e,Finset.sum_sub_distrib]
    simp [dim]
    ring
  have h3 : ∑ p, g p^2 = fourth v := by
    rw [Fintype.sum_prod_type]
    simp [g,fourth,← pow_mul]
  rw [h1,h2,h3] at h
  rw [div_le_iff₀ (sub_pos.mpr hd)]
  apply le_of_mul_le_mul_left _ (zero_lt_one.trans hd)
  linarith

def pathD (c : ℝ) (x : ι → ℝ) (t : ℝ) :=
  ∑ i, fp c (mix x (uniform ι) t i) * deviation x i

theorem score_d {c : ℝ} (hc : 0 ≤ c) (x : ι → ℝ) (t : ℝ) :
    HasDerivAt (fun u => score c (mix x (uniform ι) u)) (pathD c x t) t := by
  apply HasDerivAt.fun_sum (A := fun i s => f c (mix x (uniform ι) s i))
  exact fun i _ => (detector_derivative hc _).comp t (mix_d x (uniform ι) i t)

lemma pair_d [Nonempty ι] {x : ι → ℝ} (hx : Prob x) {c : ℝ} (hc : 0 ≤ c) (t : ℝ) :
    dim ι * pathD c x t =
      t * ∑ i, ∑ j, (deviation x i-deviation x j)^2 *
        slope c (mix x (uniform ι) t i) (mix x (uniform ι) t j) := by
  have h := pair_dot (fun i => fp c (mix x (uniform ι) t i)) (deviation x)
  rw [centered hx,mul_zero,sub_zero] at h
  have e (i j : ι) : mix x (uniform ι) t i - mix x (uniform ι) t j =
      t * (deviation x i-deviation x j) := by unfold mix deviation uniform;ring
  apply mul_left_cancel₀ (show (2:ℝ) ≠ 0 by norm_num)
  rw [← mul_assoc, pathD,← h]
  simp only [Finset.mul_sum]
  exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by
    rw [difference hc,e]
    ring

end Probe

end SymmetryOrder

end
