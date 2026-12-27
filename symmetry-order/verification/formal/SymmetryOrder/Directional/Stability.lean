import SymmetryOrder.Directional.Arrival

noncomputable section

open Filter Set Topology
open scoped Interval

namespace SymmetryOrder.Directional.Response

/-!
# Linear response growth and finite resolution

For m doublings in order, time m/(8C) is available. At the lower
end the experiment need not know any of the higher levels.
-/

variable {I : Type*} {J : Set ℝ} {w : ℕ → ℝ} {d : ℕ → I → ℝ → ℝ}

theorem finite_data (r : Rates w) (e : Estimate J w d) {s t : ℝ}
    (inside : [[s,t]] ⊆ J) (n m : ℕ) (z : Bound d (level (n+m)) s)
    (h : |t-s| ≤ travel w n m) : Bound d (level n) t := by
  induction m generalizing n t with
  | zero =>
    simp [travel] at h
    have he := sub_eq_zero.mp h
    subst t
    exact z
  | succ m ih =>
    rw [add_stage] at h
    obtain ⟨v,hv,h₁,h₂⟩ := split_window (travel_pos r _ _) (step_pos r _).le h
    have h₃ := ih ((uIcc_subset_uIcc left_mem_uIcc hv).trans inside) (n+1)
      (by rwa [show n+1+m = n+(m+1) by omega]) h₁
    exact descend r e (inside hv) (inside right_mem_uIcc)
      ((uIcc_subset_uIcc hv right_mem_uIcc).trans inside) n h₃ h₂

def ceiling (w : ℕ → ℝ) (C : ℝ) := ∀ n : ℕ, w n ≤ C * (n+1)

variable {C : ℝ} (r : Rates w) (hc : 0 < C) (h : ceiling w C)
include r hc h

theorem doubling {n : ℕ} (hn : 0 < n) : 1/(8*C) ≤ travel w n n := by
  have hn' : 0 < (n:ℝ) := by exact_mod_cast hn
  calc
    _ = ∑ _k ∈ Finset.range n, 1/(8*C*n) := by
      rw [Finset.sum_const,Finset.card_range,nsmul_eq_mul]
      field_simp
    _ ≤ _ := by
      apply Finset.sum_le_sum
      intro k hk
      have he : (↑(k+n):ℝ)+1 ≤ 2*n := by
        exact_mod_cast (show k+n+1 ≤ 2*n from by have := Finset.mem_range.mp hk; omega)
      unfold step
      apply one_div_le_one_div_of_le (by have := r.pos (k+n); positivity)
      linarith only [h (k+n),mul_le_mul_of_nonneg_left he hc.le]

theorem divergent : ¬ Summable (step w) := by
  intro hs
  have hj := hs.hasSum.tendsto_sum_nat
  have hp : 0 < 1/(8*C) := by positivity
  obtain ⟨n,hn,he⟩ := ((eventually_gt_atTop (0:ℕ)).and
    (hj.eventually (lt_mem_nhds (sub_lt_self _ hp)))).exists
  have hm := hs.sum_le_tsum (Finset.range (n+n)) (fun i _ => (step_pos r i).le)
  rw [Finset.sum_range_add] at hm
  have hb := doubling r hc h hn
  unfold travel at hb
  simp only [Nat.add_comm n] at hm
  linarith only [he,hm,hb]

theorem resolution (e : Estimate J w d) {s t : ℝ} (inside : [[s,t]] ⊆ J)
    (n m : ℕ) (hn : 0 < n) (z : Bound d (level (n*2^m)) s)
    (ht : |t-s| ≤ m*(1/(8*C))) : Bound d (level n) t := by
  induction m generalizing n t with
  | zero =>
    norm_num at ht z
    have hx := sub_eq_zero.mp ht
    subst t
    exact z
  | succ m ih =>
    rw [Nat.cast_succ,add_mul,one_mul] at ht
    obtain ⟨v,hv,h₁,h₂⟩ := split_window (by positivity) (by positivity) ht
    rw [show n*2^(m+1) = (n+n)*2^m by rw [pow_succ]; ring] at z
    have he := ih ((uIcc_subset_uIcc left_mem_uIcc hv).trans inside) (n+n) (by omega) z h₁
    exact finite_data r e ((uIcc_subset_uIcc hv right_mem_uIcc).trans inside)
      n n he (h₂.trans (doubling r hc h hn))

end SymmetryOrder.Directional.Response
