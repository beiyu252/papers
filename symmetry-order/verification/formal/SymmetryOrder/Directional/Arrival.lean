import SymmetryOrder.Directional.Threshold

noncomputable section

open Filter Set Topology
open scoped Interval

namespace SymmetryOrder.Directional.Response

/-!
# Summation of the transit-time bounds

No universal propagation speed in space is imposed. The indices may
count the size of a correlation, or the resolution of a test.
-/

variable {I : Type*} {J : Set ℝ} {w : ℕ → ℝ} {d : ℕ → I → ℝ → ℝ}

def travel (w : ℕ → ℝ) (n m : ℕ) := ∑ k ∈ Finset.range m, step w (k+n)

theorem travel_pos (r : Rates w) (n m : ℕ) : 0 ≤ travel w n m :=
  Finset.sum_nonneg fun _ _ => (step_pos r _).le

theorem add_stage (w : ℕ → ℝ) (n m : ℕ) :
    travel w n (m+1) = travel w (n+1) m + step w n := by
  unfold travel
  rw [Finset.sum_range_succ',zero_add]
  congr 1
  apply Finset.sum_congr rfl
  intro i _
  rw [show i+1+n=i+(n+1) by omega]

theorem split_window {s t a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b)
    (h : |t-s| ≤ a+b) : ∃ v ∈ [[s,t]], |v-s| ≤ a ∧ |t-v| ≤ b := by
  by_cases hx : |t-s| ≤ a
  · exact ⟨t,right_mem_uIcc,hx,by simpa only [sub_self,abs_zero]⟩
  rcases le_total s t with he | he
  · rw [abs_of_nonneg (sub_nonneg.2 he)] at h hx
    refine ⟨s+a,mem_uIcc_of_le (by linarith) (by linarith),?_,?_⟩
    · rw [add_sub_cancel_left,abs_of_nonneg ha]
    rw [abs_of_nonneg (by linarith : 0 ≤ t-(s+a))]
    linarith
  · rw [abs_of_nonpos (sub_nonpos.2 he)] at h hx
    refine ⟨s-a,mem_uIcc_of_ge (by linarith) (by linarith),?_,?_⟩
    · rw [abs_of_nonpos (by linarith : s-a-s ≤ 0)]
      linarith
    rw [abs_of_nonpos (by linarith : t-(s-a) ≤ 0)]
    linarith

def Silent (d : ℕ → I → ℝ → ℝ) (s : ℝ) := ∀ n i, d n i s = 0

variable (r : Rates w) (e : Estimate J w d) {s t : ℝ}
    (inside : [[s,t]] ⊆ J) (hz : Silent d s)

include r e inside hz

theorem finite_bound (n m : ℕ) (h : |t-s| ≤ travel w n m) : Bound d (level n) t := by
  induction m generalizing n t with
  | zero =>
    simp [travel] at h
    have he := sub_eq_zero.mp h
    subst t
    intro k i
    rw [hz,abs_zero]
    exact mul_nonneg (level_pos n).le (by positivity)
  | succ m ih =>
    rw [add_stage] at h
    obtain ⟨v,hv,h₁,h₂⟩ := split_window (travel_pos r _ _) (step_pos r _).le h
    have h₃ := ih ((uIcc_subset_uIcc left_mem_uIcc hv).trans inside) (n+1) h₁
    exact descend r e (inside hv) (inside right_mem_uIcc)
      ((uIcc_subset_uIcc hv right_mem_uIcc).trans inside) n h₃ h₂

theorem propagate (h : ¬ Summable (step w)) : Silent d t := by
  have hc (n : ℕ) : Tendsto (travel w n) atTop atTop :=
    (not_summable_iff_tendsto_nat_atTop_of_nonneg (fun k => (step_pos r (k+n)).le)).mp
      (fun hs => h ((summable_nat_add_iff n).mp hs))
  have h₁ (n : ℕ) : Bound d (level n) t := by
    obtain ⟨m,hm⟩ := ((hc n).eventually (eventually_ge_atTop |t-s|)).exists
    exact finite_bound r e inside hz n m hm
  intro k i
  have lim : Tendsto level atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
  have lim' := lim.mul_const ((2:ℝ)^k)
  rw [zero_mul] at lim'
  exact abs_nonpos_iff.mp (ge_of_tendsto lim' (Eventually.of_forall fun n => h₁ n k i))

end SymmetryOrder.Directional.Response
