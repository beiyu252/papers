import SymmetryOrder.Quantum.Uniform

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Probe

/-!
# Equation (11) including its zero-denominator cases, and the
Lipschitz bound for the corrected detector used in Eq. (13).
-/

open Real

def eta (c d ε : ℝ) :=
  let s := √(ε/aCoeff c d)
  let t := √(√(ε/bCoeff c d))
  d * (if c = 0 then s else if aCoeff c d = 0 then t else min s t)

def budget (k ε u : ℝ) := (ε+2*u)/k + u

lemma eta_nonneg {d : ℝ} (hd : 0 ≤ d) (c ε : ℝ) : 0 ≤ eta c d ε := by
  unfold eta
  dsimp
  split_ifs <;> positivity

lemma a_pos {c d : ℝ} (hc : 0 ≤ c) (ht : c ≤ 4/3) (hd : 2 ≤ d)
    (h : c < 4/3 ∨ 2 < d) : 0 < aCoeff c d := by
  have hd0 : 0 < d := by linarith
  have h1 : 1/2+1/d ≤ 1 := by field_simp;linarith
  have h2 : 0 < 1/2+1/d := by positivity
  rw [a_formula _ _ hc]
  rcases lt_or_eq_of_le ht with he|he
  · have hl : 0 < lower c := by
      exact div_pos (mul_pos (by positivity) (by linarith)) (by positivity)
    exact add_pos_of_pos_of_nonneg hl (div_nonneg (mul_nonneg hc (by nlinarith)) (sq_nonneg _ |>
      mul_nonneg (by norm_num)))
  · have hd' := h.resolve_left (not_lt.mpr he.ge)
    have h3 : 1/2+1/d < 1 := by field_simp; linarith
    have h4 : 0 < 1-(1/2+1/d)^2 := by nlinarith
    have h5 : 0 < c := by linarith
    exact add_pos_of_nonneg_of_pos (lower_nonneg hc ht) (by positivity)

variable {ι : Type*} [Fintype ι]

lemma dim_two (ι : Type*) [Fintype ι] [Nontrivial ι] : 2 ≤ dim ι := by
  unfold dim
  exact_mod_cast (show 2 ≤ Fintype.card ι from Fintype.one_lt_card)

theorem eta_bound [Nontrivial ι] {c ε : ℝ} (hc : 0 ≤ c) (ht : c ≤ 4/3)
    {x : ι → ℝ} (hx : Prob x)
    (he : |score c x-score c (uniform ι)| ≤ ε) :
    dim ι * √(sqNorm (deviation x)) ≤ eta c (dim ι) ε := by
  have h := (le_abs_self _).trans he
  have hd : 1 < dim ι := by linarith [dim_two ι]
  have h1 (ha : 0 < aCoeff c (dim ι)) : √(sqNorm (deviation x)) ≤ √(ε/aCoeff c (dim ι)) :=
    Real.sqrt_le_sqrt ((le_div_iff₀' ha).mpr ((quadratic hc ht hx).trans h))
  have h2 (hp : 0 < c) :
      √(sqNorm (deviation x)) ≤ √(√(ε/bCoeff c (dim ι))) := by
    have hb : 0 < bCoeff c (dim ι) := by
      unfold bCoeff mu
      have := sub_pos.mpr hd
      positivity
    exact Real.sqrt_le_sqrt (Real.le_sqrt_of_sq_le
      ((le_div_iff₀' hb).mpr ((quartic hc ht hx hd).trans h)))
  unfold eta
  dsimp only
  apply mul_le_mul_of_nonneg_left _ (dim_pos ι).le
  split_ifs with h0 ha
  · exact h1 (a_pos hc ht (dim_two ι) (.inl (by linarith)))
  · exact h2 (hc.lt_of_ne (Ne.symm h0))
  · have h3 : c < 4/3 ∨ 2 < dim ι := by
      by_contra! contra
      have h4 := le_antisymm ht contra.1
      have h5 := le_antisymm contra.2 (dim_two ι)
      exact ha (by rw [h4,h5];norm_num [aCoeff,lower,slack,halfLevel,mu])
    exact le_min (h1 (a_pos hc ht (dim_two ι) h3)) (h2 (hc.lt_of_ne (Ne.symm h0)))

lemma normal_abs {c k y : ℝ} (hc : 0 ≤ c) (hk : k ∈ Icc (0:ℝ) 1) (hy : 0 ≤ y) :
    |normal c k y| ≤ 2*y := by
  have h1 : 0 ≤ fp c y := by unfold fp; positivity
  have h2 : fp c y ≤ 2*y := div_le_self (by positivity)
    (one_le_pow₀ (le_add_of_nonneg_right (mul_nonneg hc (sq_nonneg _))))
  unfold normal
  exact abs_le.mpr ⟨by nlinarith [hk.2],by nlinarith [hk.1]⟩

lemma normal_sq {c k : ℝ} (hc : 0 ≤ c) (hk : k ∈ Icc (0:ℝ) 1)
    {w : ι → ℝ} (hw : Prob w) :
    (∑ i, (normal c k (w i))^2) ≤ 4 := by
  have h : ∀ i, (normal c k (w i))^2 ≤ 4*w i^2 := fun i => by
    have he := pow_le_pow_left₀ (abs_nonneg _) (normal_abs hc hk (hw.1 i)) 2
    rw [sq_abs,mul_pow] at he
    linarith
  refine (Finset.sum_le_sum (fun i _ => h i)).trans ?_
  rw [← Finset.mul_sum]
  exact mul_le_of_le_one_right (by norm_num) hw.sq_le

theorem corrected_lip {c k u : ℝ} (hc : 0 ≤ c) (hk : k ∈ Icc (0:ℝ) 1)
    {y z : ι → ℝ} (hy : Prob y) (hz : Prob z) (hu : 0 ≤ u)
    (he : (∑ i, (y i-z i)^2) ≤ u^2) :
    |corrected c k y-corrected c k z| ≤ 2*u := by
  obtain ⟨t,ht,eqn⟩ := exists_hasDerivAt_eq_slope _ _ zero_lt_one
    (fun s _ => (corrected_d hc k y z s).continuousAt.continuousWithinAt)
    (fun s _ => corrected_d hc k y z s)
  have h0 : mix y z 0 = z := funext fun _ => by simp [mix]
  have h1 : mix y z 1 = y := funext fun _ => by simp [mix]
  simp only [h0,h1,sub_zero,div_one] at eqn
  have cs := Finset.sum_mul_sq_le_sq_mul_sq Finset.univ
    (fun i => normal c k (mix y z t i)) (fun i => y i-z i)
  have h2 := normal_sq hc hk (hy.mix hz ⟨ht.1.le,ht.2.le⟩)
  apply (sq_le_sq₀ (abs_nonneg _) (by positivity)).mp
  rw [sq_abs,← eqn]
  exact cs.trans ((mul_le_mul h2 he (Finset.sum_nonneg (fun _ _ => sq_nonneg _))
    (by norm_num)).trans_eq (by ring))

lemma budget_drop {c k u ε : ℝ} (hc : 0 ≤ c) (hk : k ∈ Ioc (0:ℝ) 1)
    {x y z : ι → ℝ} (hy : Prob y) (hz : Prob z) (hu : 0 ≤ u)
    (he : (∑ i, (y i-z i)^2) ≤ u^2) (hcorr : corrected c k z ≤ corrected c k x)
    (hε : |score c y-score c x| ≤ ε) :
    sqNorm x-sqNorm y ≤ (ε+2*u)/k := by
  have h := (abs_le.mp (corrected_lip hc ⟨hk.1.le,hk.2⟩ hy hz hu he)).2
  unfold corrected at h hcorr
  rw [le_div_iff₀ hk.1]
  linarith [(abs_le.mp hε).1]

end Probe

end SymmetryOrder

end
