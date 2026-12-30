import Unified.Normalize

/-! Linear independence of shifted inverse powers. Different orders
at the same pole are allowed, which matters for the fraction 1/2. -/
noncomputable section
namespace Unified.Settings
open Finset Filter Topology

variable {J : Type} [Fintype J]

theorem inverse_powers {a : J → ℝ} {m : J → ℕ} (ha : ∀ j, 0 < a j)
    (hm : ∀ j, 0 < m j) (uniq : ∀ i j, a i = a j → m i = m j → i = j)
    {δ : ℝ} (hd : 0 < δ) {c : J → ℝ}
    (zero : ∀ x ∈ Set.Ioo (0:ℝ) δ, ∑ j, c j / (x + a j)^(m j) = 0) :
    ∀ j, c j = 0 := by
  classical
  by_contra! bad
  let S := univ.filter (fun j => c j ≠ 0)
  obtain ⟨j,hj⟩ := bad
  obtain ⟨k,hk,lo⟩ := S.exists_min_image a ⟨j,mem_filter.mpr ⟨mem_univ j,hj⟩⟩
  let T := S.filter (fun i => a i = a k)
  obtain ⟨u,hu,top⟩ := T.exists_max_image m ⟨k,mem_filter.mpr ⟨hk,rfl⟩⟩
  obtain ⟨us,eq⟩ := mem_filter.mp hu
  have z (i : J) (hi : i ∈ S) (h : a i = a k) : m i ≤ m u :=
    top i (mem_filter.mpr ⟨hi,h⟩)
  let P (i : J) (x : ℝ) :=
    if a i = a k then c i * (x+a k)^(m u-m i)
    else c i / (x+a i)^(m i) * (x+a k)^(m u)
  let F (x : ℝ) := ∑ i ∈ S, P i x
  have analytic : AnalyticOnNhd ℝ F (Set.Ici (-a k)) := by
    intro x hx
    apply Finset.analyticAt_fun_sum
    intro i hi
    unfold P
    split
    · exact analyticAt_const.mul ((analyticAt_id.fun_add analyticAt_const).fun_pow _)
    · rename_i ne
      have nz : 0 < x + a i := by
        have := lt_of_le_of_ne (lo i hi) (Ne.symm ne)
        change -a k ≤ x at hx
        linarith
      exact (analyticAt_const.fun_div ((analyticAt_id.fun_add analyticAt_const).fun_pow _)
        (pow_ne_zero _ nz.ne')).mul ((analyticAt_id.fun_add analyticAt_const).fun_pow _)
  have he (x : ℝ) (hx : x ∈ Set.Ioo (0:ℝ) δ) : F x = 0 := by
    have hxp := add_pos hx.1 (ha k)
    calc
      _ = ∑ i ∈ S, c i / (x+a i)^(m i) * (x+a k)^(m u) := by
        refine sum_congr rfl fun i hi => ?_
        unfold P
        split
        · rename_i h
          have splitpow : (x+a k)^(m u) = (x+a k)^(m u-m i) * (x+a k)^(m i) := by
            rw [← pow_add,Nat.sub_add_cancel (z i hi h)]
          rw [h,splitpow]
          field_simp
        · rfl
      _ = (∑ i, c i / (x+a i)^(m i)) * (x+a k)^(m u) := by
        rw [← sum_mul]
        congr 1
        apply sum_filter_of_ne
        intro i _ ne h
        exact ne (by rw [h,zero_div])
      _ = 0 := by rw [zero x hx,zero_mul]
  have mid : δ/2 ∈ Set.Ioo (0:ℝ) δ := ⟨half_pos hd,half_lt_self hd⟩
  have mem : δ/2 ∈ Set.Ici (-a k) := le_trans (neg_nonpos.mpr (ha k).le) mid.1.le
  have total := analytic.eqOn_of_preconnected_of_eventuallyEq
    (g:=fun _ => 0) (fun _ _ => analyticAt_const) isPreconnected_Ici mem
    (Filter.eventually_of_mem (isOpen_Ioo.mem_nhds mid) he)
  have value : F (-a k) = 0 := total (Set.left_mem_Ici)
  unfold F at value
  rw [sum_eq_single_of_mem u us] at value
  · simp [P,eq] at value
    exact (mem_filter.mp us).2 value
  · intro i hi ne
    by_cases h : a i = a k
    · have lt := lt_of_le_of_ne (z i hi h) (fun v => ne (uniq i u (h.trans eq.symm) v))
      simp [P,h,zero_pow (show m u-m i ≠ 0 by omega)]
    · simp [P,h,zero_pow (hm u).ne']

end Unified.Settings
