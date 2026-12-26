import SymmetryOrder.Quantum.Countable

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Excitation

/-!
# The single-mode number distribution, §10.2

Index j starts at zero. Its physical excitation number is 2^(j+1).
All missing occupation numbers receive exactly zero probability.
-/

def occupation (j : ℕ) : ℕ := 2^(j+1)
def weight (j : ℕ) : ℝ := (1/2)^(j+1)
def normalizer (N : ℕ) : ℝ := 1-(1/2)^N
def cut (N j : ℕ) := if j < N then weight j / normalizer N else 0
def law (w : ℕ → ℝ) := Function.extend occupation w 0
def mean (p : ℕ → ℝ) := ∑' n, ENNReal.ofReal (n * p n)

lemma inj : Function.Injective occupation :=
  (pow_right_strictMono₀ (by decide : 1 < (2:ℕ))).injective.comp
    (fun _ _ h => Nat.succ.inj h)

lemma weight_pos (j : ℕ) : 0 < weight j := by unfold weight; positivity
lemma normalizer_pos {N : ℕ} (hn : 0 < N) : 0 < normalizer N :=
  sub_pos.mpr (pow_lt_one₀ (by norm_num) (by norm_num) hn.ne')

lemma sum_cut {N : ℕ} (hn : 0 < N) : HasSum (cut N) 1 := by
  have h : ∑ j ∈ Finset.range N, weight j = normalizer N := by
    simp only [weight,pow_succ,← Finset.sum_mul,normalizer]
    linarith only [geom_sum_mul (1/2:ℝ) N]
  have hf : ∑ j ∈ Finset.range N, cut N j = 1 := by
    calc
      _ = ∑ j ∈ Finset.range N, weight j / normalizer N :=
        Finset.sum_congr rfl fun j hj => if_pos (Finset.mem_range.mp hj)
      _ = 1 := by rw [← Finset.sum_div,h,div_self (normalizer_pos hn).ne']
  exact hf ▸ hasSum_sum_of_ne_finset_zero
    (s := Finset.range N) (f := cut N) (by
      intro j hj
      rw [cut,if_neg (mt Finset.mem_range.mpr hj)])

lemma sum_weight : HasSum weight 1 := by
  have h := (hasSum_geometric_of_lt_one (by norm_num : (0:ℝ) ≤ 1/2)
    (by norm_num)).mul_right (1/2)
  norm_num at h
  unfold weight
  simpa only [pow_succ,one_div] using h

lemma law_nn {w : ℕ → ℝ} (hw : ∀ j, 0 ≤ w j) (n : ℕ) : 0 ≤ law w n := by
  by_cases h : ∃ j, occupation j = n
  · obtain ⟨j,rfl⟩ := h
    rw [law,inj.extend_apply]
    exact hw j
  · rw [law,Function.extend_apply' _ _ _ h]
    exact le_rfl

lemma cut_nn {N : ℕ} (hn : 0 < N) (j : ℕ) : 0 ≤ cut N j := by
  unfold cut
  split
  · exact (div_pos (weight_pos _) (normalizer_pos hn)).le
  · exact le_rfl

theorem sum_law {w : ℕ → ℝ} (hw : HasSum w 1) : HasSum (law w) 1 :=
  (hasSum_extend_zero inj).mpr hw

lemma occupation_weight (j : ℕ) : (occupation j : ℝ) * weight j = 1 := by
  unfold occupation weight
  push_cast
  rw [← mul_pow]
  norm_num

lemma pulled_back (w : ℕ → ℝ) :
    mean (law w) = ∑' j, ENNReal.ofReal (occupation j * w j) := by
  rw [mean,← tsum_extend_zero inj (fun j => ENNReal.ofReal (occupation j * w j))]
  apply tsum_congr
  intro n
  by_cases h : ∃ j, occupation j = n
  · obtain ⟨j,rfl⟩ := h
    rw [law,inj.extend_apply,inj.extend_apply]
  · rw [law,Function.extend_apply' _ _ _ h,Function.extend_apply' _ _ _ h]
    simp

theorem finite_mean {N : ℕ} (hn : 0 < N) :
    mean (law (cut N)) = ENNReal.ofReal (N / normalizer N) := by
  rw [pulled_back,tsum_eq_sum (s := Finset.range N)]
  · have he : (N:ℝ)/normalizer N = ∑ _j ∈ Finset.range N, 1/normalizer N := by
      simp [div_eq_mul_inv]
    rw [he,ENNReal.ofReal_sum_of_nonneg (fun _ _ =>
      div_nonneg zero_le_one (normalizer_pos hn).le)]
    refine Finset.sum_congr rfl fun j hj => ?_
    rw [cut,if_pos (Finset.mem_range.mp hj),← mul_div_assoc,occupation_weight]
  · intro j hj
    rw [cut,if_neg (mt Finset.mem_range.mpr hj),mul_zero,ENNReal.ofReal_zero]

theorem mean_diverges : Tendsto (fun N : ℕ => (N:ℝ)/normalizer N) atTop atTop := by
  refine tendsto_atTop_mono' _ ?_ tendsto_natCast_atTop_atTop
  filter_upwards [eventually_gt_atTop 0] with N hN
  exact le_div_self (by positivity) (normalizer_pos hN) (by unfold normalizer; simp)

theorem infinite_mean : mean (law weight) = ⊤ := by
  rw [pulled_back]
  simp only [occupation_weight,ENNReal.ofReal_one]
  exact ENNReal.tsum_const_eq_top_of_ne_zero one_ne_zero

end Excitation

end SymmetryOrder

end
